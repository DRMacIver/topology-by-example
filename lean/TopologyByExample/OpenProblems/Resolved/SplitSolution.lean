/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.OpenProblems.Resolved.SplitSquare
import TopologyByExample.Theorems.LeafBundle025
import TopologyByExample.Theorems.CollectionwiseNormal

/-!
# A nonmetrizable compactum with hereditarily collectionwise normal square

E. K. van Douwen asked whether every compact Hausdorff space with hereditarily collectionwise
normal square is metrizable. Under the continuum hypothesis the answer is negative: G. Gruenhage
constructed a nonmetrizable compact Hausdorff space whose square is hereditarily normal and
hereditarily separable (see G. Gruenhage and P. J. Nyikos, *Normality in X² for compact X*,
Trans. Amer. Math. Soc. 340 (1993) 563–586). The space used here is obtained from the Cantor set by
splitting the points of a Luzin sequence for pairs into two points each. Its square is completely
normal and has no uncountable discrete subspace, so all subspaces of the square are collectionwise
normal.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.SplitCantor

/-- Under the continuum hypothesis there is a splitting. -/
theorem nonempty_splitting (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) : Nonempty Splitting := by
  obtain ⟨D, hDc, hD⟩ := exists_countable_dense Q
  obtain ⟨x, hinj, hxD, hx⟩ := exists_luzin hCH hDc
  obtain ⟨C, hC, hCd, hCa⟩ := exists_splitting (x := x) hCH hDc hD hxD
  exact ⟨{ x := x, inj := hinj, luzin := hx, C := C, splits := hC, acc := hCa
           dense := fun β i k ↦ by
            obtain ⟨q, hq, h⟩ := hCd β i k
            exact ⟨q, fun γ hγ ↦ hxD γ (hγ ▸ hq), h⟩ }⟩

/-- **TBE-OP-0213, consistency of a negative answer.** Under the continuum hypothesis there is a
compact Hausdorff space which is not metrizable, although all subspaces of its square are
collectionwise normal. -/
theorem op0213_of_ch : (𝔠 : Cardinal.{0}) = ℵ₁ →
    ¬PearlTopologyProceedings1.PearlC19CompactHereditarilyCwnSquareMetrizable := by
  intro hCH h
  obtain ⟨S⟩ := nonempty_splitting hCH
  have hm : MetrizableSpace S.Space := h S.Space inferInstance inferInstance fun Y ι F hF hd ↦ by
    have : CountableSpread Y := countableSpread_of_embedding Topology.IsEmbedding.subtypeVal
    have : CollectionwiseNormalSpace Y := collectionwiseNormal_of_countableSpread
    obtain ⟨U, hU, hFU, hp⟩ := CollectionwiseNormalSpace.disjoint_open_expansion F hF hd
    exact ⟨U, fun i ↦ ⟨hU i, hFU i⟩, hp⟩
  let := metrizableSpaceMetric S.Space
  exact Splitting.not_secondCountable (S := S) inferInstance

end TopologyByExample.OpenProblems.Resolved.SplitCantor
