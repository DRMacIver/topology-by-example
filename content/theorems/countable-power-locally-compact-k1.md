---
name: 'Compact coherence of countable powers of locally compact spaces'
kind: transfer
operator: countable-power
clauses:
  - [~arg1.locally-compact, result.k1-space]
status: lean
lean: TopologyByExample.Alpha.CompactProducts.coherent_pi
lean_proof: >-
  fun _ ↦ TopologyByExample.Alpha.CompactProducts.coherent_pi (Y := fun _ : ℕ ↦ X)
---
## Statement

The [countable power](../operators/countable-power.md) of a
[locally compact](../properties/locally-compact.md) space is a
[$k_1$-space](../properties/k1-space.md). No separation axiom is needed.

## Proof

We prove the result for a countable product $\prod_i X_i$ of locally
compact spaces. Suppose $A$ is relatively closed on each compact
subspace and $x\in\overline A\setminus A$. Choose compact
neighbourhoods $K_i$ of $x_i$. Their product is compact, so there
is an open neighbourhood $W$ of $x$ with $W\cap\prod_i K_i$
disjoint from $A$. Take a basic open neighbourhood of $x$ inside
$W$ and shrink the finitely many restricted $K_i$ to compact
neighbourhoods inside the indicated open sets. This gives compact
neighbourhoods $B_i$ with $\prod_i B_i$ disjoint from $A$.

Take increasing finite sets $F_n$ exhausting the coordinates and
$a_n\in A$ with $a_n(i)\in B_i$ on $F_n$.
An [ultrafilter](../glossary/filter-and-ultrafilter.md) on $\mathbb{N}$ containing all tails gives a limit
$z_i\in B_i$ in each coordinate by compactness. Thus $(a_n)$ has
ultrafilter limit $z\in\prod_i B_i$. Enlarge each $B_i$ by the
finitely many exceptional values $a_n(i)$ outside it. The product
of the enlarged sets is compact and contains every $a_n$ as well
as $z$. Relative closedness gives $z\in A$, a contradiction.
$\blacksquare$
