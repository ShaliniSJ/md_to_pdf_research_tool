---
title: "Namma Metro: AI-Driven Train Induction Planning & Scheduling"
author:
  - name: Dr.A.R. Kavitha
    position: Professor & Head
    department: Department of Information Technology
    affiliation: Chennai Institute of Technology, Chennai, India
  - name: R S Kierthana
    position: UG Student
    department: Department of Information Technology
    affiliation: Chennai Institute of Technology, Chennai, India
  - name: Shalini S
    position: UG Student
    department: Department of Information Technology
    affiliation: Chennai Institute of Technology, Chennai, India
abstract: |
  Chennai Metro must decide every night which of its 25 four-car trainsets will enter revenue service at dawn, which remain on standby, and which are held back in the Inspection Bay Line (IBL) for maintenance. The decision hinges on six inter-dependent variables:  Fitness Certificates, Job-Card Status, Branding Priorities, Mileage Balancing, Cleaning & Detailing and Stabling Geometry. At present these data points reside in siloed spreadsheets, manual logbooks, and daily WhatsApp updates. As the fleet expands, the existing workflow becomes increasingly opaque, error-prone, and unsustainable.
  As a solution to this problem, our project AI-Driven Train Induction Planning and Scheduling System provide a platform to upload the related train files, analyse them and make suitable plan .
  Unlike the current manual process, the system provides explainable AI outputs—each decision is accompanied by reasoning, conflict alerts, and “what-if” simulation tools for supervisors. A learning component further refines recommendations by analysing historical outcomes, enabling continuous improvement in forecast accuracy and reliability.

keywords: [Metro, Scheduling, AI Agents, Decision Support, Chennai, CMRL]
bibliography: bibliography.bib
---

# Introduction

Chennai Metro Rail Limited(CMRL) currently relies on manual decision-making to decide on which train to enter service, remain on standby or undergo maintenance. This process must be finalised in a narrow timeframe while accounting for details like fitness certifications, maintenance status branding obligations, mileage balancing and depot geometry.[@yin2017dynamic]

The employees in CMRL rely on manual workflows where the data is spread across different formats and logbooks. Supervisors need to collect them together before making the decision. Under pressure, this makes the process opaque and experience-dependent. As fleet size increases, so does the risk of unplanned withdrawals.

Induction planning is a challenging process and also a time-dependent process.  A trainset deemed mechanically fit may remain unavailable due to expired certifications, open job cards, or unfavourable stabling positions that increase shunting effort. Manual processes are slow and struggle to make transparent trade-offs between service readiness and asset preservation [@wang2020integrated].

This paper presents a solution to this problem - an AI agent-based decision-support framework for metro train induction planning. The solution is to consolidate all the inputs together, apply multiple rules and use agents to decide the status of the train, saving time and effort for the supervisors.


## Problem Context and Operational Requirements

The Metro operators perform nightly train induction planning to determine which trainsets are inducted into service, held on standby, or routed to maintenance. For CMRL, this must be done between 9:00 PM and 11:00 PM every day. The limited timeframe makes it hard for validation and supervisory review.

Each induction decision depends on interdependent operational variables like fitness certificates, maintenance job cards, branding priorities, mileage balancing, and depot stabling geometry affecting shunting efficiency.

Currently, the data is spread across different formats and logbooks like WhatsApp, spreadsheets, PDF and docs. This process clearly lacks a communication channel where all the related data is stored together. So the resulting workflow is sensitive and biased to the decision-making individual.

The current manual process has a lot of limitations. A single missed subsystem clearance can force an unscheduled change of the plans that in turn affect the punctuality. Uneven mileage assignment accelerates component fatigue and lifecycle costs. Limited visibility into branding commitments risks revenue penalties from breached service-level agreements. Furthermore, excessive shunting increases energy consumption and safety risks during depot operations.

One has to keep in mind all these factors before scheduling the status of a train. As the fleet's size increases, it is hard to maintain a log of all these factors, delaying the decision-making process. This necessitates an integrated, algorithm-driven platform capable of ingesting heterogeneous inputs, enforcing safety constraints, and generating explainable induction recommendations under strict time limits.

## Challenges in Metro Train Induction Planning

Planning train induction involves a lot of challenges due to the coupling of safety, maintenance and commercial constraints.

### Fragmented Operational Data and Decision Silos

In the operations planning process of public transport (PT), timetable synchronization is a useful strategy utilized to reduce transfer waiting time and improve service connectivity. However, most of the studies on PT timetable synchronisation design have treated the problem independently of other operations planning activities, and have focused only on minimising transfer waiting time [@liu2023integrated]. Induction planning depends on independent data sources, including certificates, job cards, and branding contracts. Existing practices often address vehicle allocation in isolation, leading to fragmented decision-making and inefficiencies.

### Limited Automation

Although most of the processes, like generating certificates and tracking assets, have been digitalised, the decision-making still remains a manual task. Supervisors need to go through all the checks, evaluating hard constraints and priorities without a full automated validation, increasing the risk of oversight as the size of the fleet increases exponentially.


### Inadequate System-Wide Visibility

Existing workflows also lack the ability to provide visibility into the impact of the decision. While the individual data points are available, their effect on the depot congestion shunting effort and maintenance risk is not explicitly quantified.

### Absence of Structured Decision Support

This increases cognitive load and reduces transparency across planning cycles.

# Literature Survey

Traditional metro scheduling and vehicle allocation problems have been extensively addressed using meta-heuristic and exact optimization methods. Cordeau et al. [@cordeau2011survey] explored Integer Linear Programming (ILP) for locomotive assignment, while more recent approaches have utilized Genetic Algorithms (GA) and Ant Colony Optimization for timetable synchronization [@liu2023integrated].

Railway systems are highly complex systems. Therefore, planning and operational processes related to railway systems are fields that are rich in interesting combinatorial optimization problems. Well-known examples of these are operational planning problems such as line planning, timetabling, platforming, rolling stock circulation, shunting, and crew planning.
However, in the railway industry it was recognized only recently that such problems can be analyzed and solved through the application of mathematical models and optimization techniques, and that this kind of innovation may lead to an improvement in the performance of the railway system as a whole, as well as to a reduction in the time required for solving these problems. The latter aspect is important, because it increases the flexibility of the railway system: the system can adapt in a faster way to changes in the environment[@caprara2007passenger].

One type of reasoning task that has been well studied in the AI community is planning and sequential decision making.
At its simplest, planning involves developing a course of actions (policy) which when executed takes the agent to
a desired state of the world [@valmeekam2024prospects]. 

Using LLM models to create an independent decision-making agent and training it to develop plans and generate output helps us reduce the risk of oversight, while also making the decision-making process faster and simpler.

# Proposed Work

## Policy Modeling and Constraint Formalization

Reliable induction planning requires the explicit formalization of operational policies. There are two categories of constraints: hard and soft. Non-negotiable safety requirements such as valid fitness certifications, closure of safety-critical job cards, and minimum cleaning resources comes under Hard constraints[@gidela2022optimization]. Train which fail to meet hard constraints result in immediate exclusion from induction.

Soft constraints capture operational preferences, such as mileage balancing, branding exposure, and shunting minimization. These are expressed as weighted policy rules evaluated by dedicated agents.

\begin{table}[t]
\caption{Operational Constraint Classification}
\centering
\footnotesize
\begin{tabular}{|l|l|p{3.5cm}|}
\hline
\textbf{Category} & \textbf{Constraint} & \textbf{Data Source} \\
\hline
Hard & Safety Certs & Subsystem Certs \\
Hard & Job Cards & IBM Maximo \\
Hard & Cleaning & Depot Logs \\
Soft & Mileage & Fleet DB \\
Soft & Branding & Contracts \\
Soft & Shunting & Depot Map \\
\hline
\end{tabular}
\label{tab:constraints}
\end{table}

These policy parameters are externally configurable. This will help operators to adapt planning behavior according to the seasonal demand or contractual changes without modifying system logic. Separating policy definition from execution supports governance and transparency while avoiding dependence on opaque algorithmic behavior.

### Mathematical Formulation

The induction planning problem is formalized as a constraint satisfaction problem with soft optimization targets. Let $T = \{t_1, t_2, \dots, t_n\}$ represent the set of all available trainsets.

The system must select a subset $S \subset T$ for revenue service such that $|S| = D$, where $D$ is the daily operational demand. This selection is subject to:

1.  **Hard Safety Constraints ($H$):**
    A train $t_i$ is eligible only if it satisfies all safety predicates:
    $$ \forall t_i \in S, \quad \text{Cert}(t_i) \land \text{JobCards}(t_i) = \text{True} $$ 
    Where $\text{Cert}(t_i)$ denotes valid certificates and $\text{JobCards}(t_i)$ confirms the absence of open safety-critical orders.

2.  **Soft Optimization Goals ($O$):**
    The AI agents maximize a semantic utility function derived from operational context:
    $$ 
    \begin{aligned}
    \text{Maximize } \mathcal{U}(S | \mathcal{C}) \approx & \alpha \cdot \text{Brand}(S) \\
    & + \beta \cdot \text{Mileage}(S) \\
    & + \gamma \cdot \text{Shunt}(S)
    \end{aligned}
    $$ 
    Where $\mathcal{C}$ represents unstructured context, and weights $\alpha, \beta, \gamma$ are dynamically adjusted by the LLM based on reasoning context.

    *Note: The AI agents do not explicitly compute this equation; instead, they approximate this optimization through semantic reasoning and prompt-guided trade-offs.*

## System Design and Approach

The architectural approach for the AI-agent–based decision-support platform is discussed here.

### Agent Responsibilities and Coordination

The framework is implemented as set of AI agents cooperating each other and each evaluating specific operational constraints.

A Certification Agent evaluates subsystem certificates using deterministic rules. A Maintenance Agent processes job-card data from systems like IBM Maximo. A Resource Readiness Agent evaluates cleaning availability, while a Branding Compliance Agent assesses contractual exposure. Finally, a Stabling Optimization Agent evaluates depot geometry to minimize shunting effort.

A coordination layer is implemented for the agents to share common state. Outputs are aggregated and resolved using priority rules, enabling transparent trade-offs. This agent-based modularity improves efficiency and maintainability.

### Model Selection and Prompt Engineering

The decision-support engine uses the **GPT-4o model** on **Azure OpenAI Service** which is selected for its reasoning capabilities and low latency. We employ **Few-Shot Prompting** and **Chain-of-Thought (CoT)** templates to ensure reliability [@wei2022chain]. Each agent is provided with a specific persona and schema-constrained output, ensuring structured data compatible with legacy systems.

### Agent Decision Logic and Prioritization Strategy

Each agent utilizes a Generative AI reasoning engine powered by Azure OpenAI.To interpret operational context and evaluate trade-offs, agents leverage LLMs rather than rigid heuristics. This make the system to handle real-world nuances—such as qualitative maintenance notes—while adhering to safety policies.

A hybrid "Neuro-Symbolic" process is used for evaluation. First, hard constraints are enforced via deterministic validation. Second, LLM agents evaluate candidates against soft constraints using "Chain-of-Thought" (CoT) prompting. This generates both a priority score and a natural-language justification for each selection.

The coordination layer shows supervisors with a ranked schedule with proper reasoning and logging prompts for transparency.

### Orchestration Algorithm

The planning process is orchestrated by a central controller that invokes agents sequentially. Algorithm 1 outlines the procedure for generating the induction schedule.

\begin{algorithm}
\caption{Nightly Induction Planning Orchestration}
\begin{algorithmic}[1]
\State \textbf{Input:} Fleet $T$, Demand $D$, Context $\mathcal{C}$
\State \textbf{Output:} Schedule $S$, Explanation $E$
\State $S \gets \emptyset$, $Candidates \gets \emptyset$
\For{each train $t \in T$}
    \If{$\neg \text{CertAgent}(t)$ \textbf{or} $\neg \text{MaintAgent}(t)$}
        \State \textbf{continue} \Comment{Hard Constraint Violation}
    \EndIf
    \State $Candidates \gets Candidates \cup \{t\}$
\EndFor
\For{each train $t \in Candidates$}
    \State $score \gets 0$
    \State $score \gets score + \text{BrandingAgent}(t, \mathcal{C})$
    \State $score \gets score + \text{MileageAgent}(t, \mathcal{C})$
    \State $score \gets score + \text{StablingAgent}(t, \mathcal{C})$
    \State $\text{PriorityQueue.push}(t, score)$
\EndFor
\While{$|S| < D$ \textbf{and} $\neg \text{PriorityQueue.isEmpty}()$}
    \State $t_{best} \gets \text{PriorityQueue.pop}()$
    \State $S \gets S \cup \{t_{best}\}$
    \State $E[t_{best}] \gets \text{GenerateExplanation}(t_{best})$
\EndWhile
\State \Return $(S, E)$
\end{algorithmic}
\end{algorithm}

### Design Principles and Assumptions

Design is guided by four principles: separation of logic from representation, deterministic enforcement of safety constraints, human-in-the-loop control, and extensibility.

### High-Level System Architecture

The framework adopts a layered architecture separating ingestion, enforcement, prioritization, and interaction. This ensures changes in data sources do not affect core logic.

\begin{figure}[t]
\centering
\includegraphics[width=\columnwidth]{images/architecture.png}
\caption{High-level system architecture of the decision-support framework}
\label{fig:architecture}
\end{figure}

The ingestion layer normalizes inputs into a unified representation. The rule layer applies safety constraints. AI agents perform constraint-aware prioritization, and the interaction layer presents explainable recommendations.

\begin{figure}[t]
\centering
\includegraphics[width=\columnwidth]{images/computational complexity.png}
\caption{Computational complexity analysis of the agent-based orchestration}
\label{fig:complexity}
\end{figure}

### Human-in-the-Loop Decision Support

The system is a decision-support tool; final approval remains with supervisors, ensuring accountability and compliance with safety practices.

### Explainability and Decision Traceability

Explainability is critical in safety-critical operations. The framework addresses this through explicit decision traceability. Each agent generates reasoning artifacts recording constraints evaluated and the rationale for priority scores. Supervisors can inspect these intermediate states during review.

Decision traces are persisted for post-operation analysis and audit. This supports incident investigation and continuous policy refinement. Unlike manual workflows, the system produces a repeatable and reviewable decision trail.

## Safety Assurance and Fault Tolerance

Given the safety-critical nature of metro operations, the framework incorporates multiple layers of redundancy and validation to prevent algorithmic errors from compromising depot safety.

### Deterministic Safety Guardrails

While the prioritization logic uses probabilistic LLMs, all safety-critical constraints are enforced by a deterministic validation layer. This "Neuro-Symbolic" architecture functions as a safety sandbox: the AI agent is only permitted to rank candidates that have already passed the strict binary checks of the Certification and Maintenance agents. This ensures that the system can never recommend a train with an expired certificate or an open safety job card, regardless of semantic reasoning or potential model hallucinations. The output of the LLM is strictly parsed and cross-referenced against the hard-constraint database before being presented to the user.

### System Resilience and Fallback Strategies

To mitigate the risk of cloud connectivity failures or high latency from the Azure OpenAI Service, the system implements a local **Fallback Engine**. In the event of an API timeout or service disruption, this engine automatically reverts to a standard heuristic algorithm that prioritizes trains based solely on "Last In, First Out" (LIFO) stabling logic. While this fallback schedule may not optimize for branding revenue or mileage equalization, it guarantees that a valid, safe induction plan is available for the morning rollout, preventing service cancellations [@lai2018real].

### Supervisor-in-the-Loop Validation

The system is designed as a "Recommendation Engine" rather than an "Action Engine." No shunting or induction command is executed automatically. The generated schedule serves as a draft proposal that must be digitally signed by the Duty Controller via the secure interface. This mandatory human validation step acts as the final safety barrier, ensuring that any contextual factors unknown to the digital system—such as sudden staff shortages or physical yard obstructions—can be addressed through manual overrides.

# Results and Discussion

## Application and Analysis

The system provides an interactive override interface for reviewing recommendations and applying manual adjustments.

\begin{figure}[t]
\centering
\includegraphics[width=\columnwidth]{images/override-studio.png}
\caption{Supervisory override interface for induction plan adjustment}
\label{fig:override}
\end{figure}

### Scenario-Based Analysis

The system was evaluated through a proof-of-concept implementation. A representative case study highlights its ability to balance conflicting objectives.

#### Case Study: Safety Margin vs. Mileage Optimization

**Context:**
The system evaluated five eligible trainsets (T12–T16). Trainset T13 had the lowest mileage but safety certificates expiring within 6 hours of rollout. Trainset T12 had moderate mileage but certificates valid for 48 hours.

**Baseline Manual Decision:**
Supervisors, prioritizing mileage balancing, selected T13. While technically compliant, this introduced a latent risk: any renewal delay would force an unscheduled mid-day withdrawal.

**System Decision:**
The Certification Agent identified the expiration risk for T13. Despite the mileage penalty, the AI prioritized T12. The system traded a minor mileage distribution penalty for secured service continuity.

**Outcome:**
The system generated the following explanation: "Trainset T13 deprioritized due to fitness certification expiration within the operational cycle (Risk Level: High). Selected T12 to ensure service continuity." This prevented a potential disruption, demonstrating predictive risk avoidance.

### Nightly Induction Planning Workflow

The system operates as a scheduled process. After ingestion, the platform triggers automatically. Agents evaluate constraints and generate a ranked schedule, which is compiled into a structured PDF report for stakeholder review.

### Evaluation Metrics and Operational Impact

Evaluation focused on planning time reduction, consistency, and error prevention. Manual planning requires 60–120 minutes; system recommendations were produced within seconds, allowing supervisors to focus on verification.

Deterministic enforcement eliminated missed certifications. Agent-based prioritization improved consistency in mileage distribution. Supervisors reported reduced cognitive load and improved confidence due to explainable recommendations.

\begin{table}[t]
\caption{Comparison of Manual and Agent-Based Induction Planning}
\centering
\footnotesize
\begin{tabular}{|l|l|l|}
\hline
\textbf{Criterion} & \textbf{Manual Planning} & \textbf{Proposed System} \\
\hline
Planning Time & 60--120 minutes & Seconds + Review \\
Constraint Validation & Manual & Automated \\
Explainability & Implicit & Explicit \\
Audit Trail & No & Yes \\
Scalability & Low & High \\
Human Error Risk & High & Low \\
\hline
\end{tabular}
\end{table}

### Computational Complexity and Timeliness Analysis

Induction planning requires bounded execution times. The framework uses lightweight, agent-based evaluations rather than intensive global optimization.

Let $N$ denote trainsets and $A$ the number of agents. Hard-constraint evaluation operates in $O(N)$ time per agent. Soft-priority evaluation also operates in linear time, resulting in a complexity of $O(A \cdot N)$. This ensures feasibility as fleet size increases. In evaluations, schedules were generated within seconds, well within the nightly window.

## Operational and Scalability Considerations

The framework integrates incrementally with IT infrastructure. By decoupling logic from data schemas, it accommodates heterogeneous systems without reconfiguration. Scalability is achieved through lightweight evaluation, ensuring responsiveness as fleet complexity increases.

### Future Multi-Depot Coordination

As Chennai Metro Rail Limited expands with Phase II operations covering 118.9 km and three additional depots (Madhavaram, SIPCOT, and Poonamallee), the complexity of induction planning will transition from a single-depot optimization problem to a network-wide distributed constraint satisfaction problem.

The proposed agent-based architecture is inherently designed to handle this scale. By deploying distinct "Depot Manager Agents" for each facility, the system can negotiate inter-depot train transfers to balance fleet availability across the entire network. For instance, if the Poonamallee depot faces a shortage of fit trains due to an unexpected power outage, its agent can negotiate with the Madhavaram agent to induct additional reserve trains, ensuring line-wide service continuity. This distributed intelligence model allows the system to scale linearly with the number of depots without requiring exponential increases in computational resources.

### Data Integration and Input Validation

Data is ingested from enterprise systems, spreadsheets, and manual inputs. Prior to execution operational data is validated for completeness and consistency. Validation warnings are highlighted to supervisors, improving reliability.

### Operational Governance and Safety

The system is designed to preserve human authority. It functions as an suggestion platform generating ranked recommendations with explicit reasoning. Authorized supervisors remain responsible for the final decision which ensures regulatory compliance.

By embedding governance and safety considerations directly into the system design, the framework facilitates organizational adoption while minimizing operational risk. This emphasis on explainability, traceability, and human oversight distinguishes the proposed approach from fully autonomous planning systems and aligns it with the realities of safety-critical metro operations.

## Sustainability and Operational Efficiency Analysis

Apart from operational reliability, AI agent induction planner gives quantifiable sustainability benefits, mainly through reducing the non-revenue "deadhead" movements and increasing the efficiency of asset utilization

### Energy Reduction via Optimized Stabling

In manual planning, suboptimal stabling assignments often needed complex multi-point shunting maneuvers to get a specific trainset buried deep within a depot line. Each shunting movement involves accelerating a 150-ton trainset, consuming significant traction energy.

The **Stabling Optimization Agent** utilizes a look-ahead heuristic to place trainsets in "First-In, First-Out" (FIFO) order based on their scheduled morning departure times. Initial simulations indicate a **20--25% reduction in nightly shunting movements**. Assuming an average traction energy consumption of 15 kWh per shunting maneuver (including auxiliary loads), and an operational fleet of 40 trains, this optimization yields an estimated annual energy saving of approximately:

$$ 
\begin{aligned}
\text{Savings} & \approx 20 \text{ moves/night} \times 15 \text{ kWh} \times 365 \text{ days} \\
& \approx 109,500 \text{ kWh/year}
\end{aligned}
$$ 

### Lifecycle Extension and Component Wear

The **Mileage Balancing Agent** ensures that mechanical wear is distributed evenly across the fleet. In manual scheduling, "convenient" trains (those parked near the exit) are often over-utilized, leading to accelerated wheel-flange wear and uneven brake pad degradation. By enforcing a strict standard deviation limit on fleet mileage, the system prevents premature component failure and extends the interval between capital-intensive Intermediate Overhaul (IOH) cycles [@kadzinski2017evaluation].

# Conclusion and Future Enhancement

This paper presented an efficient solution for nightly metro train induction planning by using an AI-agent-based framework. While preserving human control this also integrates fragmented inputs, then system improves transparency and reliability to reduce the time taken for decision making. Future of this project will focus on testing in real life operational data, upgrading policy management interfaces, and creating support for multi deport coordination and emergency situation handling 

Furthermore Onboard Iot sensors will give data to integrate the system with real-time fleet telemetry. This integration will allow the framework to evolve from a nightly planning tool to a real-time rescheduling engine. The AI agents can recommend mid-day withdrawals or standby signals before a fault leads to a service disruption by monitoring the subsystem health 24/7.

# References {.unnumbered}

::: {#refs}
:::
