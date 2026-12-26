---
name: Weak contractibility of finite support extensions
kind: transfer
operator: finite-support-extension
clauses:
  - [~arg1.zero-dimensional, ~arg1.t1, result.weakly-contractible]
status: lean
lean: TopologyByExample.FiniteSupportExtension.weakContractible
lean_proof: >-
  fun hz ht ↦ by let := hz; let := ht; exact TopologyByExample.FiniteSupportExtension.weakContractible
---
## Statement

If $X$ is [zero-dimensional](../properties/zero-dimensional.md) and
[$T_1$](../properties/t1.md), its [finite support extension](../operators/finite-support-extension.md)
$F(X)$ is [weakly contractible](../properties/weakly-contractible.md).

## Proof

The vertex $v_\varnothing$ ensures nonemptiness, even if $X$ is empty.
Write $F_A$ for the subspace consisting of $X$ and all vertices with
support contained in a finite set $A$. Every compact set lies in such a
subspace since it [meets only finitely many vertices](finite-support-extension-compact-subsets.md).

Any connected set in $F_A$ containing an original point $x\notin A$
is a singleton. Indeed, given any other point $y$ in $F_A$, choose a
clopen neighbourhood of $x$ in $X$ avoiding both $A$ and the support
of $y$. Its original copy and the open set of points with support
disjoint from it separate $x$ and $y$ within $F_A$.

Now let $K$ be a compact connected subset of $F(X)$, contained in $F_A$.
If $K$ contains an original point outside $A$, it is a singleton.
Otherwise its original points lie in $A$ and its vertices are indexed by
subsets of $A$. In both cases $K$ is finite.
Every continuous map from a positive-dimensional sphere has finite image by
this observation, and the zero-sphere is finite already. All points
of the image specialise to one vertex, indexed by the union of their
supports. The map is therefore homotopic to the constant map at this
vertex. Indeed, use the given map at times $t<1$ and the constant map at time $1$. Every open set containing the vertex contains the image of the given map, so this homotopy is continuous. $\blacksquare$
