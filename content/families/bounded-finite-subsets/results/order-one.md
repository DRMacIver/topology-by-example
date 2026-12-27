---
name: 'The size threshold for subparacompactness'
order: 6
status: lean
lean: TopologyByExample.FiniteLevels.Point.order_one
---
## Statement

If $0<k<n$, then $B_{k,n}(D)$ is subparacompact if and only if
$|D|\le\aleph_1$.

## Proof

*Trimming a clopen cover.* Suppose $|D|\le\aleph_1$.
For each point $s$ choose a basic clopen neighbourhood $V_s$
inside some member of the given open cover, requiring all elements
of $s$. Each point $t$ belongs to only finitely many $V_s$,
since $s$ must be a subset of $t$. Well-order the indices with
countable initial segments, using the [cardinality bound](sizes.md).
For each $s$, exhaust the predecessors of $s$ by an increasing
sequence of finite sets $F_m(s)$. At stage $m$ use
$$
   V_s\setminus\bigcup_{u\in F_m(s)} V_u .
$$
These sets are clopen. For any $t$, the first $V_s$ containing $t$
retains it at every stage. Each of the finitely many later sets
containing $t$ eventually loses it. Hence $t$ has order one in
some refinement.

*An obstruction above $\aleph_1$.* Cover the space by the stars
of its $k$-element sets. Fix a set $a$ of size $k-1$ and write
$v_i=a\cup\{i\}$ for $i$ outside $a$. For each of countably many
open refinements, choose a member containing each $v_i$. It is
contained in the star of $v_i$ and contains $a\cup\{i,j\}$ for
all but finitely many $j$. Let $E_i$ collect the countably many
possible exceptions over all the refinements.

Take $\aleph_1$ indices $i$. Since $|D|>\aleph_1$, there is a
further $j$ outside all their $E_i$. Some chosen $i$ avoids $E_j$.
Now $a\cup\{i,j\}$ belongs at each stage to both chosen sets.
They are distinct since neither contains the other's vertex.
Thus no stage has order one there. $\blacksquare$
