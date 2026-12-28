---
property: pseudonormal
value: false
status: lean
lean: TopologyByExample.FiniteLevels.Point.not_pseudo
lean_proof: 'TopologyByExample.FiniteLevels.Point.not_pseudo h_positive h_several'
when: [several, positive]
---
Fix a set $a$ of size $k-1$ and write $v_i=a\cup\{i\}$ for
$i\notin a$. Every subset of the vertices $v_i$ is closed.
Indeed any other point of size at least $k$ has a neighbourhood
requiring all its elements and missing that subset. For fixed
$i$, every neighbourhood of $v_i$ contains $a\cup\{i,j\}$ for
all but finitely many $j$.

Choose countably infinitely many vertices. If $U$ is open and
contains them, all but countably many of the remaining vertices
belong to $\overline U$. To see this, take $j$ outside the union
of the finite exceptional sets for the chosen $i$. Then every
neighbourhood of $v_j$ contains $a\cup\{i,j\}$ for some chosen
$i$, hence meets $U$. This rules out disjoint open neighbourhoods
of the chosen vertices and the remaining ones. $\blacksquare$
