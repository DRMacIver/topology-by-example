---
value: true
status: lean
lean: TopologyByExample.SatSD.OmegaTimesOmegaOneInfinityPoint.proximalSpace
---
Use the uniformity with base the sets $E_{F,G} = \Delta \cup N_{F,G}^2$, where $N_{F,G} = \{\infty\} \cup \{(n, \alpha) : n \notin F,\ \alpha \notin G\}$; these satisfy $E \circ E = E$ and $E_{F,G} \cap E_{F',G'} \supseteq E_{F \cup F', G \cup G'}$, and the uniformity induces the topology. In round $n$, given the previous points $x_0, \dots, x_{n-1}$, the first player plays $E_{F_n, G_n}$ where $F_n = \{0, \dots, n\}$ together with the first coordinates of the $x_k$, and $G_n$ is the set of second coordinates of the $x_k$. If at some round $x_n \notin N_{F_n,G_n}$, then the next point equals $x_n$, and since the sets $N_{F_n,G_n}$ decrease the play is constant from then on, so it converges. Otherwise every $x_n$ is $\infty$ or has first coordinate greater than $n$ and second coordinate different from those of all earlier points. Hence for finite $F, G$ all but finitely many terms lie in $N_{F,G}$, and the play converges to $\infty$. $\blacksquare$
