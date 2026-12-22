---
value: true
status: lean
lean: TopologyByExample.FewMapsLimits.countableMaps
---
Let $f$ be a continuous self-map. Each block has hyperconnected
image, so if that image meets a clopen positive block it is contained
in that block. Otherwise it lies in $B_0\cup\{q\}$, a disjoint sum
since each of the two parts is relatively open. Thus the
[classification of maps between blocks](results/blocks.md) gives
only two possibilities on each block. The restriction is constant
or fixes the block pointwise.

Suppose infinitely many positive blocks are sent to constants.
List those values in increasing order of the block indices. The
resulting sequence converges to both $f(p)$ and $f(q)$, since the
preimage of a neighbourhood of either point meets every sufficiently
late block. Every convergent sequence here is eventually equal to
its limit. Indeed an infinite range would give an
[injective convergent subsequence](has-nontrivial-convergent-sequence.md),
and a finite range allows all the other values to be excluded by
[the $T_1$ property](t1.md). Thus $f(p)=f(q)=z$ and eventually all
the constant restrictions have value $z$.

In that case only finitely many positive blocks can be fixed
pointwise. If $z$ lies in a positive block, its preimage must meet
every sufficiently late block. If $z\in B_0$, take an open set
containing all of $B_0$, omitting $q$ and omitting point $1$ and
its children in every positive block. Such a set is large at every
point of each positive block except $1$. Its preimage contains $q$,
so must be large at $1$ in every sufficiently late block. Those
blocks cannot be fixed pointwise. For $z=q$ use instead the open
set containing $q$, missing $B_0$ and omitting point $0$ and its
children in every positive block.

Consequently the restrictions eventually are all identities or all
constant with a common value. There are only countably many choices
for this tail, the finitely many remaining restrictions and $f(q)$.
$\blacksquare$
