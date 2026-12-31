---
name: 'Clopen Lindelöf hulls in spaces whose one-point compactification is a W-space'
kind: general
concerns:
  properties: [locally-relatively-compact, locally-separable, w-space, lindelof]
  operators: [one-point-compactification]
status: lean
lean: TopologyByExample.WSpace.clopen_hulls
---
## Statement

Suppose $X$ is [locally relatively compact](../properties/locally-relatively-compact.md)
and [locally separable](../properties/locally-separable.md), and its
[one-point compactification](../operators/one-point-compactification.md)
is a [$W$-space](../properties/w-space.md). There is a monotone
choice of clopen supersets $T(A)\supseteq A$ for all $A\subseteq X$
such that $T(A)$ is [Lindelöf](../properties/lindelof.md)
when $A$ is countable, and
$$T(A)=\bigcup_{F\subseteq A,\ F\text{ finite}}T(F).$$

## Proof

For each [compact set $K(t)$](one-point-w-space-compact-moves.md)
from the strategy, choose a countable set $E(t)$ with
$K(t)\subseteq\operatorname{int}\overline{E(t)}$. This is possible
by covering $K(t)$ with finitely many interiors of separable
neighbourhoods and taking the union of their countable dense sets.

Starting from $A$, repeatedly adjoin all $E(t)$ for which the entries
of $t$ are already present. Let $H(A)$ be the union of the resulting
sets over the first $\omega$ stages. Every finite history in $H(A)$
appears at a finite stage, so its associated set is included too.
The construction is monotone. Each element requires only finitely
many original generators, by induction over the stages.

Put $T(A)=\overline{H(A)}$. If $A$ is countable then so is $H(A)$,
since there are only countably many histories at each stage.
Thus $T(A)$ is [Lindelöf](one-point-w-space-separable-lindelof.md).

For each $x\in T(A)$, some $K(t)$ contains $x$ with $t$ drawn
from $H(A)$. Take a finite $F\subseteq A$ generating all the entries
of $t$. Then $E(t)\subseteq H(F)$ and
$$x\in\operatorname{int}\overline{E(t)}
\subseteq\operatorname{int}T(F)\subseteq T(A).$$
This proves both openness and the displayed equality. $\blacksquare$
