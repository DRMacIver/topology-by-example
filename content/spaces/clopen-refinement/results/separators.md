---
name: Clopen separation of two kinds of pairs
order: 3
status: lean
lean: TopologyByExample.ClopenRefinement.separators
---
## Statement

For any infinite $L$, suppose $A,B\subseteq X$ satisfy one of the following conditions.

* They are separated, meaning $\overline A\cap B=A\cap\overline B=\emptyset$.
* They are disjoint and both are nowhere dense, meaning that both closures
  have empty interior.

There is a clopen set containing $A$ and missing $B$.

## Proof

*Bounding the stages.* A family of at most $\kappa$ ordinals in $J$
has an upper bound in $J$. Indeed, otherwise $\mathcal P(L)$ could be
covered by $\kappa$ families of size less than $2^\kappa$, by indexing its
elements by $J$ and taking initial segments. Partition $L$ into $\kappa$
pieces of size $\kappa$, one per family. On each piece choose a subset
which is not the trace there of any member of the corresponding family.
The union of these choices belongs to none of the families.

*Recognising the pair.* Each open set in the final topology is already open
from some stage onwards. Choose one basic neighbourhood inside it at each
of its points. Each neighbourhood uses finitely many stages. As $|X|=\kappa$,
all these stages have a common bound, and there is a later stage in $J$.
In particular, $X\setminus\overline A$ and $X\setminus\overline B$, formed
in the final topology, are eventually open. From then on the closures of
$A$ and $B$ agree with their final closures. If a closure has empty interior
in the final topology, it also has empty interior in the coarser stage topology.

*The cut.* Choose a subsequent occurrence $j$ of $(A,B)$ in the schedule.
Take interiors and closures at this stage. For a separated pair,
$A\setminus\operatorname{int}\overline B=A$, and
$\overline{\operatorname{int}\overline A}\subseteq\overline A$ misses
$B$. For a disjoint nowhere dense pair, the first term of $S_j$ is empty
and the second is $A$. In both cases the last term misses $B$, so $S_j$
is the required clopen set. $\blacksquare$
