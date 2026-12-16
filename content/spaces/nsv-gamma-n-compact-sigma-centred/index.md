---
name: Nyikos–Soukup–Veličković $\sigma$-centred $\gamma\mathbb{N}$ compactification
construction: base
requires:
- martins-axiom-sigma-centred
- ~ch
- sigma-centred-nsv-tower
conditions:
- condition: nonempty
  status: lean
  lean: TopologyByExample.NsvGammaNCompactSigmaCentred.nonempty
  lean_proof: TopologyByExample.NsvGammaNCompactSigmaCentred.nonempty required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower
- condition: nontrivial
  status: lean
  lean: TopologyByExample.NsvGammaNCompactSigmaCentred.nontrivial
  lean_proof: TopologyByExample.NsvGammaNCompactSigmaCentred.nontrivial required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower
lean:
  type: TopologyByExample.NsvGammaNCompactSigmaCentred.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower
  module: TopologyByExample.Spaces.CompactHausdorffBatch13SuslinNSV
references:
- source: nyikos-soukup-velickovic-1995
  locator: Theorem 0.6 and Lemma 2.1, pp. 14–16
forms:
  subject: the $\sigma$-centred Nyikos–Soukup–Veličković $\gamma\mathbb{N}$ compactification
---
## Definition

Assume [Martin’s axiom for $\sigma$-centred posets](../../axioms/martins-axiom-sigma-centred.md), the negation of [the continuum hypothesis](../../axioms/ch.md), and the [$\sigma$-centred NSV tower principle](../../axioms/sigma-centred-nsv-tower.md), and fix an increasing $\omega_1$-tower $(A_\alpha)_{\alpha < \omega_1}$ on $\mathbb{N}$ such that $P(A, C)$ is $\sigma$-centred for every club $C \subseteq \omega_1$. Form the locally compact Hausdorff space $\gamma\mathbb{N} = \mathbb{N} \sqcup \omega_1$, where points of $\mathbb{N}$ are isolated and a basic neighborhood of $\alpha < \omega_1$ has the form $\{\beta : \gamma < \beta \le \alpha\} \cup (A_\alpha \setminus (A_\gamma \cup F))$ for $\gamma < \alpha$ (or $\gamma = \bot$ with $A_\bot = \emptyset$) and finite $F \subseteq \mathbb{N}$. Take the Alexandroff one-point compactification $\alpha(\gamma\mathbb{N}) = \gamma\mathbb{N} \cup \{\infty\}$.

## Description

This space is [compact](../../properties/compact.md), [Hausdorff](../../properties/t2.md), [separable](../../properties/separable.md), [scattered](../../properties/scattered.md), [zero-dimensional](../../properties/zero-dimensional.md), [completely normal](../../properties/completely-normal.md), [radial](../../properties/radial.md), of [cardinality at most continuum](../../properties/cardinality-at-most-c.md), and of [weight at most continuum](../../properties/weight-at-most-c.md), while failing [countable tightness](../../properties/countable-tightness.md), [hereditary separability](../../properties/hereditarily-separable.md), and [hereditary paracompactness](../../properties/hereditarily-paracompact.md).
