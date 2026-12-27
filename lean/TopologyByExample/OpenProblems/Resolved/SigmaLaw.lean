/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.SigmaBad
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

/-!
# Obstruction to a group structure on the Dieudonné completion

The extension problem in the catalogue also has a version asking about
the group law on the Dieudonné completion. Here we verify that stronger
conclusion directly. The compact closure argument follows Deklan Webster's
`NarrowNotPT.op0234`. We use the sequential compactness theorem for Σ-products
from Lucas Wiman and Deklan Webster’s module `SigmaProduct`.

This file was written by Codex (OpenAI's GPT-6 model) under the direction
of Evgenii Pavlov.
-/

open Set Topology
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

namespace TopologyByExample.OpenProblems.Resolved.Amplifier

/-- A sequentially compact set has compact closure in a Dieudonné complete space. -/
public theorem compact_closure {M : Type} [TopologicalSpace M]
    (h : IsDieudonneCompleteSpace M) {I : Type} (f : S I → M)
    (hf : Continuous f) : IsCompact (closure (range f)) := by
  obtain ⟨u, rfl, hu⟩ := h
  have hs : IsSeqCompact (range f) := by
    rw [← image_univ]
    exact isSeqCompact_univ.image hf.seqContinuous
  exact hs.totallyBounded.closure.isCompact_of_isClosed isClosed_closure

/-- The square fails the group-law formulation of the PT property as well. -/
public theorem not_pt {G I : Type} [Group G] [TopologicalSpace G] (h : Bad G I) :
    ¬ IsPTGroup ((G × S I) × (G × S I)) := by
  classical
  obtain ⟨A, ha, hout, hin⟩ := h
  let f := A.indicator (fun _ ↦ (1 : ℝ))
  have hf : Continuous f := ha.continuous_indicator continuous_const
  rintro ⟨-, -, M, _, _, φ, _, _, -, hc, hφ, -, hd⟩
  obtain ⟨d, hd1, hd0, -, -, hde⟩ := hd (fun g h ↦ |f g - f h|)
    (((hf.comp continuous_fst).sub (hf.comp continuous_snd)).abs)
    (fun x ↦ by simp) (fun x y ↦ abs_sub_comm _ _) (fun x y z ↦ abs_sub_le _ _ _)
  let k (s : S I) := φ ((1, s), (1, 1))
  have hk : Continuous k :=
    hφ.continuous.comp ((continuous_const.prodMk continuous_id).prodMk continuous_const)
  let W : Set (M × M) := {p | d p.1 (p.1 * p.2) < 1}
  have hw : IsOpen W := isOpen_lt
    (hd1.comp (continuous_fst.prodMk (continuous_fst.mul continuous_snd))) continuous_const
  have hs : closure (range k) ×ˢ ({1} : Set M) ⊆ W := by
    rintro ⟨m, n⟩ ⟨-, hn⟩
    change n = 1 at hn
    change d m (m * n) < 1
    rw [hn, mul_one, hd0]
    exact zero_lt_one
  obtain ⟨U, V, -, hv, hU, hV, hsub⟩ := generalized_tube_lemma
    (compact_closure hc k hk) isCompact_singleton hw hs
  have h1 : φ ⁻¹' V ∈ 𝓝 1 := (hv.preimage hφ.continuous).mem_nhds
    (show φ 1 ∈ V by rw [map_one]; exact hV (mem_singleton _))
  obtain ⟨g, hg, s, hsg⟩ := hin _ h1
  have hlt : d (k s) (k s * φ g) < 1 :=
    hsub (show (k s, φ g) ∈ U ×ˢ V from
      ⟨hU (subset_closure (mem_range_self s)), hg⟩)
  unfold k at hlt
  rw [← map_mul, hde] at hlt
  simp [f, Set.indicator_of_notMem (hout s), Set.indicator_of_mem hsg] at hlt

end TopologyByExample.OpenProblems.Resolved.Amplifier
