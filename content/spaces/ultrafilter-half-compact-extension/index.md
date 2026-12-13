---
name: "Half-compactified free ultrafilter topology on ℕ"
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: instance
    lean_proof: "inferInstance"
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.UltrafilterHalfCompactExtension.nontrivial
    lean_proof: "TopologyByExample.UltrafilterHalfCompactExtension.nontrivial"
lean:
  type: TopologyByExample.UltrafilterHalfCompactExtension
  module: TopologyByExample.Spaces.LiphamLocallyConnectedWitnesses
forms:
  subject: the half-compactified free ultrafilter topology on $\mathbb{N}$
---
## Definition

Let $F$ be a free ultrafilter on $\mathbb{N}$, fix $E \in F$ with infinite complement, and partition $\mathbb{N} \setminus E = A \sqcup B$ into two disjoint infinite sets. Adjoin a point $\infty$ to form $X = \mathbb{N} \sqcup \{\infty\}$, where $U \subseteq X$ is open if and only if $U = \emptyset$, or else $U \cap \mathbb{N} \in F$ and whenever $\infty \in U$, the set $A \setminus U$ is finite.

## Description

Because $X$ is [countable](countable.md), it is separable, Lindelöf, and $\sigma$-compact. It is [T₁](t1.md), [not Hausdorff](t2.md), [locally connected](locally-connected.md), [biconnected](biconnected.md), and has [no dispersion point](has-dispersion-point.md). Leaving $B$ unconstrained at $\infty$ ensures that $X$ is [not compact](compact.md), while every open neighbourhood of $\infty$ contains an infinite compact subset inside $A \cup \{\infty\}$ whereas every compact subset of $\mathbb{N}$ is finite, making $X$ [not homogeneous](homogeneous.md).
