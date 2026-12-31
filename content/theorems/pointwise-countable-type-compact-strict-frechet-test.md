---
name: 'Testing strict Fréchet selection on compact subspaces of a $k_1$-space of pointwise countable type'
kind: general
concerns:
  properties: [pointwise-countable-type, k1-space, compact, strictly-frechet-urysohn]
status: lean
lean: TopologyByExample.Alpha.strict_of_pointwise_compact
---
## Statement

Let $X$ be a [$k_1$-space](../properties/k1-space.md) of
[pointwise countable type](../properties/pointwise-countable-type.md).
If every [compact](../properties/compact.md) subspace is
[strictly Fréchet–Urysohn](../properties/strictly-frechet-urysohn.md),
so is $X$.

## Proof

Taking a constant sequence of sets gives ordinary Fréchet–Urysohn
selection on each compact subspace and hence
[on $X$](pointwise-countable-type-compact-frechet-test.md).

Fix $x\in\bigcap_n\overline{A_n}$. Take a compact set $K$ through
$x$ and a decreasing open neighbourhood base $B_n$ of $K$. For each
$n$ take a sequence in $A_n$ converging to $x$. Remove an initial
segment so the remaining terms lie in $B_n$. The remaining terms
together with $x$ form a compact set $L_n\subseteq B_n$.

Now $C=K\cup\bigcup_n L_n$ is compact. Finitely many members of any
open cover suffice on $K$ and their union contains some $B_N$, so
only finitely many compact pieces remain to be covered. Each
$A_n\cap C$ still has $x$ in its closure in $C$. Strict Fréchet
selection in $C$ gives a sequence $a_n\in A_n\cap C$ converging
to $x$ in $C$, hence in $X$. $\blacksquare$
