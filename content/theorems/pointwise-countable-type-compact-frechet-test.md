---
name: 'Testing Fréchet–Urysohn on compact subspaces of a $k_1$-space of pointwise countable type'
kind: general
concerns:
  properties: [pointwise-countable-type, k1-space, compact, frechet-urysohn]
status: lean
lean: TopologyByExample.Alpha.frechet_of_pointwise_compact
---
## Statement

Let $X$ be a [$k_1$-space](../properties/k1-space.md) of
[pointwise countable type](../properties/pointwise-countable-type.md).
If every [compact](../properties/compact.md) subspace of $X$ is
[Fréchet–Urysohn](../properties/frechet-urysohn.md), so is $X$.

## Proof

Given $A\subseteq X$, let $S$ consist of the limits of sequences from
$A$. We show that $S$ is sequentially closed. Take $x_i\in S$ converging
to $x$ and a compact set $K$ through $x$ with a decreasing base $(B_n)$
of open neighbourhoods.

Choose $i_n\ge n$ with $x_{i_n}\in B_n$. Some sequence from $A$
converges to $x_{i_n}$. Discarding its initial terms leaves a sequence
in $A\cap B_n$. Together with its limit it forms a compact set
$L_n\subseteq B_n$. The set
$$
C=K\cup\bigcup_n L_n
$$
is compact. Given any cover of $C$ by ambient open sets, finitely many
cover $K$ and hence their union contains some $B_N$. Only the finitely
many compact sets $L_n$ with $n<N$ remain to be covered.

Each $x_{i_n}$ lies in the closure of $A\cap C$ in $C$. Since
$x_{i_n}\to x$, the same holds for $x$. Fréchet selection in $C$ now
puts $x$ in $S$.

Thus $S$ meets each compact subspace in a sequentially closed subset,
which is closed there by the hypothesis. By the $k_1$ condition $S$
is closed in $X$. Since $A\subseteq S$, this gives $\overline A\subseteq S$.
$\blacksquare$
