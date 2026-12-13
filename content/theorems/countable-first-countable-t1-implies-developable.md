---
name: 'Countable first-countable $T_1$ spaces are developable'
kind: implication
hypotheses: [countable, first-countable, t1]
conclusion: developable
status: lean
lean: TopologyByExample.Develop.countable
---
## Statement

Countable first-countable $T_1$ spaces are developable.

## Proof

Combining the local bases gives a countable base. Each open set is a
countable union of closed singletons. For each basic open set $U$ and each closed piece $F$ in a countable
closed cover of $U$, use the open cover $\{U,X\setminus F\}$. The star
of each point of $F$ is $U$. Enumerating these covers gives a development. $\blacksquare$
