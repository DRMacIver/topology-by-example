---
name: Two ranges with full sumset
order: 1
status: lean
lean: TopologyByExample.MichaelModification.exists_sum
axioms: [ch]
---
## Statement

Assume the [continuum hypothesis](../../../axioms/ch.md). In the
product $X=\mathbb Z^{\mathbb N}$ of discrete spaces there are sets
$A,B$ with $A+B=X$, each the range of a sequence satisfying the
[tail condition](../../../families/michael-modifications/index.md)
in all finite powers.

## Proof

*Taking sections.* If $U$ is comeagre in $X^{m+1}$, then for
comeagre many $x\in X$ the section
$U_x=\{v\in X^m:(x,v)\in U\}$ is comeagre in $X^m$. Indeed $U$
contains a countable intersection of dense open sets. For each
such set $H$ and each nonempty member $V$ of a countable base of
$X^m$, the projection onto $X$ of $H\cap(X\times V)$ is dense open.
Intersecting these countably many projections gives a comeagre
set of points $x$ for which every $H_x$ is dense open.

*Choosing the two sequences.* Enumerate $X$ as
$(z_\alpha)_{\alpha<\omega_1}$. For each $m$ list the complements of
all closed nowhere dense sets of $X^m$ as
$(G_{m,\alpha})_{\alpha<\omega_1}$, allowing repetitions. These lists
exist since each finite power has a countable base and
$|X|=\mathfrak c=\aleph_1$.

At stage $\alpha$ consider all the comeagre sets recorded at earlier
stages. There are only countably many. For each of positive arity
require that its sections at both $x_\alpha$ and $y_\alpha$ be
comeagre. The set $T$ of points giving all these comeagre sections
is comeagre by the preceding argument. Choose
$$
x_\alpha\in T\cap(z_\alpha-T),\qquad y_\alpha=z_\alpha-x_\alpha.
$$
The intersection is nonempty since $X$ is a nonempty complete
metrizable space and $x\mapsto z_\alpha-x$ is a homeomorphism.
Record the resulting sections and all the $G_{m,\alpha}$, still
only countably many sets.

*Checking the tails.* Each recorded set of arity $m$ contains every
tuple of $m$ terms taken from either sequence at strictly increasing
later stages. Indeed, taking the first term leaves a section recorded
at that stage. Repeating this gives a comeagre subset of $X^0$, which
must contain the unique empty tuple. Every comeagre subset of $X^m$
contains a countable intersection of sets $G_{m,\alpha}$. The stages
when these are recorded are bounded below $\omega_1$, giving the
required tail. Finally $x_\alpha+y_\alpha=z_\alpha$ gives the full
sumset of the ranges. $\blacksquare$
