---
name: Baire property of a Bernstein extension
kind: transfer
operator: bernstein-extension
conditions: [arg2.nonempty]
clauses:
  - [~result.baire, arg2.baire]
  - [~arg2.baire, result.baire]
status: lean
lean: TopologyByExample.BernsteinExtension.baireSpace_iff
lean_proof: >-
  ⟨TopologyByExample.BernsteinExtension.baireSpace_iff.mp, TopologyByExample.BernsteinExtension.baireSpace_iff.mpr⟩
---
## Statement

If $N$ is nonempty, then the [Bernstein extension](../operators/bernstein-extension.md) $\mathcal B(X,N)$ is a [Baire space](../properties/baire.md) if and only if $N$ is.

## Proof

*If the extension is a Baire space.* A copy $N_j$ is a clopen subspace. Let $G_0,G_1,\dots$ be dense open subsets of $N_j$. Adding
the complement of $N_j$ to each of them gives dense open subsets of the extension. Their intersection is dense and has the trace
$\bigcap_nG_n$ on the open set $N_j$. So this trace is dense in $N_j$.

*If $N$ is a Baire space.* Let $G_0,G_1,\dots$ be dense open subsets of the extension, and let $U$ be a nonempty open set. If $U$
contains a point of $X$, it contains a whole shared copy. So $U$ meets some copy $N_j$. The traces $G_n\cap N_j$ are dense and open
in $N_j$, so $U\cap N_j$ meets their intersection. $\blacksquare$
