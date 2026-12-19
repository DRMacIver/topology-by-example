---
name: Well-based $R_0$ spaces with open path components are first countable
kind: implication
hypotheses: [well-based, r0, open-path-components]
conclusion: first-countable
status: lean
lean: TopologyByExample.RadialMore.WellBased.firstCountable_of_openPathComponents
---
## Statement

Every [well-based](../properties/well-based.md) [$R_0$](../properties/r0.md)
space with [open path components](../properties/open-path-components.md)
is [first countable](../properties/first-countable.md).

## Proof

Fix $x$. By $R_0$, the set $F=\overline{\{x\}}$ consists of the points
with exactly the same neighbourhoods as $x$. It is the intersection of
all neighbourhoods of $x$. If $F$ contains the path component of $x$,
it is itself a neighbourhood, hence a least one.

Otherwise take a path $p$ from $x$ to a point outside $F$. The inverse
image $p^{-1}(F)$ is a nonempty proper closed subset of $[0,1]$, so
has a boundary point $t$. Choose a sequence $t_n$ in its complement
converging to $t$. Then $p(t_n)$ converges to $p(t)\in F$, hence to $x$.

For each $n$ choose a member $B_n$ of the well-ordered decreasing
neighbourhood base at $x$ omitting $p(t_n)$. Every member $B$ of the
base contains some $p(t_n)$. Since $B$ and $B_n$ are comparable by
inclusion, $B_n\subseteq B$. Thus the sets $B_n$ form a countable
neighbourhood base at $x$. $\blacksquare$
