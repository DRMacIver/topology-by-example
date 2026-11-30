---
name: A regular open set containing one origin contains them all
status: lean
lean: TopologyByExample.LineWithOrigins.origin_mem_of_isRegularOpen
order: 3
---
## Statement

Let $V$ be a regular open set, that is, an open set equal to the interior of its closure. If $V$
contains an origin $0_i$, it contains every origin $0_j$.

## Proof

Since $V$ is open and contains $0_i$, it contains $\{0_i\} \cup \{x : 0 < |x| < \varepsilon\}$ for
some $\varepsilon > 0$. The set $W = \{0_j\} \cup \{x : 0 < |x| < \varepsilon\}$ is open. It lies
in $\overline{V}$: its points other than $0_j$ lie in $V$, and $0_j \in \overline{V}$ since
[the closure of a neighbourhood of an origin contains every origin](closure-contains-all-origins.md).
So $0_j \in W \subseteq \operatorname{int} \overline{V} = V$. $\blacksquare$
