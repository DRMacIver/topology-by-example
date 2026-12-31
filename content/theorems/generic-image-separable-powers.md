---
name: 'Hereditary separability from an injection into a generic set'
kind: general
concerns:
  properties: [hereditarily-separable, second-countable]
  operators: [product]
status: lean
lean: TopologyByExample.BooleanLuzin.hereditarilySeparable_power
---
## Statement

Let $A$ be second countable and let $e:X\to A$ be an injection into
the range of a sequence [generic in finite powers](dense-generic-sequences.md).
Assume that for each $x\in U$ with $U$ open in $X$, some open
$V\subseteq A$ satisfies $e(x)\in\overline V$ and $e^{-1}(V)\subseteq U$.
Then every finite power of $X$ is
[hereditarily separable](../properties/hereditarily-separable.md).

## Proof

Induct on the power $m$, starting with the one-point space $X^0$.
The coordinatewise map $p:X^m\to A^m$ satisfies the same condition
by taking products of neighbourhoods. For $T\subseteq X^m$, choose
a countable $D\subseteq T$ whose image is dense in $p(T)$, using
second countability of $A^m$. Put $F=\overline{p(D)}$.

Every $t\in T$ with $p(t)\in\operatorname{int}F$ lies in
$\overline D$. Indeed, for an open neighbourhood $U$ of $t$ take
$V$ as in the hypothesis for $p$. Then
$V\cap\operatorname{int}F$ is nonempty and open, so meets $p(D)$.
Thus $U$ meets $D$.

All remaining points project into the nowhere dense boundary of $F$.
By [residual avoidance for tuples](generic-image-exceptions.md)
they lie on countably many coordinate slices and diagonals. Each
slice or diagonal is homeomorphic to $X^{m-1}$ by deleting the
fixed or repeated coordinate. Add to $D$ a countable dense subset
of the intersection of $T$ with each such set, using the induction
hypothesis. The resulting set is countable and dense in $T$. $\blacksquare$
