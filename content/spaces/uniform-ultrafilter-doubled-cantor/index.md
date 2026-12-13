---
name: "Uniform ultrafilter doubled Cantor space"
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.UniformUltrafilterDoubledCantor.instNonempty
    lean_proof: "inferInstance"
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.UniformUltrafilterDoubledCantor.nontrivial
    lean_proof: "TopologyByExample.UniformUltrafilterDoubledCantor.nontrivial"
lean:
  type: TopologyByExample.UniformUltrafilterDoubledCantor
  module: TopologyByExample.Spaces.UniformUltrafilterDoubledCantor
forms:
  subject: the uniform ultrafilter doubled Cantor space
---
## Definition

Let $F$ be the countably incomplete uniform ultrafilter on $\omega_1 \times \mathbb{N}$ extending the cocountable filter and the cofinal tails $\omega_1 \times [n, \infty)$, and let $C = \{0, 1\}^{\mathbb{N}}$ be the Cantor space. Take the disjoint union
$$X = (\omega_1 \times \mathbb{N}) \sqcup C_{\mathrm{base}} \sqcup C_{\mathrm{dup}}.$$
A subset $U \subseteq X$ is open if and only if:
1. whenever $U$ meets $\omega_1 \times \mathbb{N}$, its intersection with $\omega_1 \times \mathbb{N}$ belongs to $F$;
2. $U \cap C_{\mathrm{base}}$ is open in $C$;
3. for every point $c_{\mathrm{dup}} \in U \cap C_{\mathrm{dup}}$, there exists an open neighbourhood $W$ of $c$ in $C$ such that $W_{\mathrm{dup}} \subseteq U$, $(W \setminus \{c\})_{\mathrm{base}} \subseteq U$, and $U \cap (\omega_1 \times \mathbb{N}) \in F$.

## Description

Every nontrivial connected subset meets $\omega_1 \times \mathbb{N}$ in a member of $F$, so the space is [biconnected](biconnected.md) and [not Hausdorff](t2.md). Because $F$ extends the cocountable filter, the space is [T₁](t1.md), [not first countable](first-countable.md), [not separable](separable.md), and has [no countable dispersion set](has-countable-dispersion-set.md) (hence [no dispersion point](has-dispersion-point.md)). The uncountable closed discrete slice $\omega_1 \times \{0\}$ witnesses that the space is [not Lindelöf](lindelof.md), [not paracompact](paracompact.md), and [not $\sigma$-compact](sigma-compact.md), while the cofinal tails witness that it is [not Baire](baire.md). Finally, $C_{\mathrm{base}}$ is an open Hausdorff subspace homeomorphic to the Cantor space, which makes the space both [not locally connected](locally-connected.md) and [not homogeneous](homogeneous.md).
