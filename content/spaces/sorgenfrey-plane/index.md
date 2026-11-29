---
name: Sorgenfrey plane
aliases: [Sorgenfrey's half-open square topology]
cross_ids:
  steen-seebach: [84]
  pi-base: S000076
construction:
  operator: product
  args: [sorgenfrey-line, sorgenfrey-line]
lean:
  type: TopologyByExample.SorgenfreyLine × TopologyByExample.SorgenfreyLine
  module: TopologyByExample.Spaces.SorgenfreyPlane
---
## Definition

The product $\mathbb{S} \times \mathbb{S}$ of two copies of the
[Sorgenfrey line](../sorgenfrey-line/index.md). A base is formed by the
half-open squares $[a, b) \times [c, d)$.

## Description

The standard example showing that a product of two Lindelöf spaces need not be
Lindelöf (and that a product of two normal spaces need not be normal). First
countability, separability and the Hausdorff property come from the line by
the product theorems. The plane is not Lindelöf, and so neither second
countable nor metrizable.

Each antidiagonal $\{(x, y) : x + y = c\}$ is closed and discrete of
cardinality $\mathfrak{c}$, so the plane is not Lindelöf. It is not normal
either. The plane is separable ($\mathbb{Q} \times \mathbb{Q}$ is dense), and in
a separable normal space $X$ every closed discrete set $D$ satisfies
$2^{|D|} \le \mathfrak{c}$ (Jones' lemma): for each $A \subseteq D$ the sets $A$
and $D \setminus A$ are disjoint and closed, so normality gives an open
$U_A \supseteq A$ whose closure misses $D \setminus A$; for a countable dense
set $Q$, the map $A \mapsto U_A \cap Q$ is injective, since if $a \in A \setminus B$
then the nonempty open set $U_A \setminus \overline{U_B}$ contains $a$ and
hence a point of $Q$ in $U_A$ but not in $U_B$. As $2^{\mathfrak{c}} > \mathfrak{c}$,
a closed discrete set of cardinality $\mathfrak{c}$ cannot occur in a separable
normal space.
