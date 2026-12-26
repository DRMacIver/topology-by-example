---
name: The Baire property is preserved by the Souslin operation
kind: general
status: lean
lean: TopologyByExample.baireMeasurableSet_souslinOperation
---
## Statement

Let $I$ be a countable set and let $A_s\subseteq X$ have the
[Baire property](baire-property-hull.md) in a space $X$ for every
finite sequence $s$ in $I$, including the empty sequence. Then the
*Souslin operation*
$$
\mathcal A(A)=\bigcup_{z\in I^{\mathbb N}}\bigcap_{n\in\mathbb N} A_{z\upharpoonright n}
$$
also gives a set with the Baire property. Here $z\upharpoonright n$ is
the sequence of the first $n$ entries of $z$.

## Proof

For each $s$ let $D_s$ be the union in the formula restricted to branches
$z$ extending $s$. Choose a [hull](baire-property-hull.md) $H_s$ of $D_s$
with the Baire property. Writing $s^\frown i$ for $s$ followed by $i$,
we have
$$
D_s\subseteq A_s\cap\bigcup_{i\in I}H_{s^\frown i}.
$$
The right hand side has the Baire property. Indeed, replacing the sets
by open sets changes this expression by at most a countable union of
meagre sets. The part of $H_s$ outside it is therefore meagre by the
choice of hull.

There are only countably many finite sequences. Discard the union of all
these meagre exceptions. Any remaining point of $H_\emptyset$ belongs to
$A_\emptyset$ and to a successor hull. Repeating the argument constructs
a branch along which the point belongs to every $A_{z\upharpoonright n}$.
If $I$ is empty, no point of the root hull remains. Thus $\mathcal A(A)$
lies in $H_\emptyset$ and differs from it by a meagre set. $\blacksquare$
