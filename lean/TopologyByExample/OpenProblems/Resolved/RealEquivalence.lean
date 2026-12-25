/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.TkachukCpVol4
import TopologyByExample.OpenProblems.Resolved.Hats
import TopologyByExample.OpenProblems.Resolved.KOmega
import Mathlib.Tactic

/-!
# A space which is `u`-equivalent to the line and is not a `k`-space

The function space of the line is uniformly homeomorphic to its product with the space of the
families on a countable set which tend to zero in each row. The latter space is uniformly
homeomorphic to the function space of a countable space with one nonisolated point which is not a
`k`-space. So the disjoint sum of the line and this countable space is `u`-equivalent to the
line, but it is not a `k`-space.

This answers a question of Arhangel'skii from Tkachuk's problem book in the negative.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.RealEquivalence

open PointFilterSpace SparseBlocks Hats

/-- The row of a member of the index set; the additional member belongs to the row `0`. -/
private def row : Option Idx → ℕ
  | none => 0
  | some p => p.2.1

private theorem nullRows_iff {k : Option Idx → ℝ} :
    NullRows row k ↔ Tendsto (fun p ↦ k (some p)) fan (𝓝 0) := by
  refine ⟨fun h ↦ Metric.tendsto_nhds.2 fun ε hε ↦ mem_fan.2 fun m ↦ ?_, fun h n ε hε ↦ ?_⟩
  · have h1 := (h m (ε / 2) (by positivity)).preimage (Option.some_injective Idx).injOn
    obtain ⟨T, hT⟩ := (h1.image Sigma.fst).bddAbove
    filter_upwards [eventually_gt_atTop T] with t ht hm i
    rw [dist_zero_right, Real.norm_eq_abs]
    by_contra hc
    exact (hT ⟨⟨t, ⟨m, hm⟩, i⟩, ⟨rfl, by linarith [not_lt.1 hc]⟩, rfl⟩).not_gt ht
  · obtain ⟨T, hT⟩ := eventually_atTop.1 (mem_fan.1 (Metric.tendsto_nhds.1 h ε hε) n)
    refine ((finite_singleton none).union ((KOmega.finite_blocks T).image some)).subset ?_
    rintro (_ | ⟨t, m, i⟩) ⟨h1, h2⟩
    · exact .inl rfl
    · refine .inr ⟨_, ?_, rfl⟩
      by_contra hc
      have hc : ¬ t ≤ T := hc
      obtain rfl : m.val = n := h1
      have h3 : dist (k (some ⟨t, m, i⟩)) 0 < ε := hT t (not_le.1 hc).le m.isLt i
      rw [dist_zero_right, Real.norm_eq_abs] at h3
      exact h3.not_gt h2

/-- Functions on the space of the sparse filter as families. -/
private noncomputable def toFam (g : Pt sparse → ℝ) : Option Idx → ℝ
  | none => g infty
  | some p => fanEquiv (fun a ↦ g (pt a) - g infty) p

private noncomputable def ofFam (k : Option Idx → ℝ) (x : Pt sparse) : ℝ :=
  match (x : Option Idx) with
  | none => k none
  | some p => k none + fanEquiv.symm (fun a ↦ k (some a)) p

private theorem ofFam_toFam (g : Pt sparse → ℝ) : ofFam (toFam g) = g := by
  funext x
  rcases cases x with rfl | ⟨p, rfl⟩
  · rfl
  · change g infty + fanEquiv.symm (fanEquiv fun a ↦ g (pt a) - g infty) p = g (pt p)
    rw [Equiv.symm_apply_apply, add_sub_cancel]

private theorem toFam_ofFam (k : Option Idx → ℝ) : toFam (ofFam k) = k := by
  funext x
  rcases x with _ | p
  · rfl
  · have h : (fun a : Idx ↦ ofFam k (pt a) - ofFam k infty) =
        fanEquiv.symm fun a ↦ k (some a) := funext fun a ↦ add_sub_cancel_left _ _
    change fanEquiv (fun a ↦ ofFam k (pt a) - ofFam k infty) p = k (some p)
    rw [h, Equiv.apply_symm_apply]

private theorem continuous_iff_toFam {g : Pt sparse → ℝ} :
    Continuous g ↔ NullRows row (toFam g) := by
  rw [nullRows_iff, continuous_iff]
  refine Iff.trans ?_ (tendsto_fanEquiv (x := fun a ↦ g (pt a) - g infty)).symm
  exact tendsto_sub_nhds_zero_iff.symm

private theorem uniformContinuous_proj {S : Type} (s : S) :
    UniformContinuous fun u : S → ℝ ↦ u s := Pi.uniformContinuous_proj (fun _ : S ↦ ℝ) s

/-- The equivalence of the function spaces of the disjoint sum and the line. -/
private theorem uEquivalent_real : TkachukCpVol4.AreUEquivalent (ℝ ⊕ Pt sparse) ℝ := by
  obtain ⟨Ψ, hΨ, hΨ', hc⟩ := exists_absorb row
  let Θ : (ℝ ⊕ Pt sparse → ℝ) ≃ (ℝ ⊕ Option Idx → ℝ) :=
    ⟨fun u ↦ Sum.elim (u ∘ Sum.inl) (toFam (u ∘ Sum.inr)),
      fun u ↦ Sum.elim (u ∘ Sum.inl) (ofFam (u ∘ Sum.inr)), fun u ↦ by
        simp only [Sum.elim_comp_inl, Sum.elim_comp_inr, ofFam_toFam, Sum.elim_comp_inl_inr],
      fun u ↦ by
        simp only [Sum.elim_comp_inl, Sum.elim_comp_inr, toFam_ofFam, Sum.elim_comp_inl_inr]⟩
  have hΘ : UniformContinuous Θ := by
    refine uniformContinuous_pi.2 fun x ↦ ?_
    rcases x with x | _ | p
    · exact uniformContinuous_proj _
    · exact uniformContinuous_proj _
    · refine (uniformContinuous_proj p).comp (uniformContinuous_fanEquiv.comp ?_)
      exact uniformContinuous_pi.2 fun a ↦
        (uniformContinuous_proj _).sub (uniformContinuous_proj _)
  have hΘ' : UniformContinuous Θ.symm := by
    refine uniformContinuous_pi.2 fun x ↦ ?_
    rcases x with x | x
    · exact uniformContinuous_proj _
    · rcases cases x with rfl | ⟨p, rfl⟩
      · exact uniformContinuous_proj (Sum.inr none)
      · refine (uniformContinuous_proj (Sum.inr none)).add
          ((uniformContinuous_proj p).comp (uniformContinuous_fanEquiv_symm.comp ?_))
        exact uniformContinuous_pi.2 fun a ↦ uniformContinuous_proj _
  refine uEquivalent (Θ.trans Ψ) (hΨ.comp hΘ) (hΘ'.comp hΨ') fun u ↦ ?_
  change Continuous (Ψ (Θ u)) ↔ _
  rw [hc, continuous_sum_dom, continuous_iff_toFam]
  exact Iff.rfl

private theorem isKSpace_of_sum {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [T2Space Y] (h : IsKSpace (X ⊕ Y)) : IsKSpace Y := by
  intro C hC
  refine (IsClosedEmbedding.inr (X := X) (Y := Y)).isClosed_iff_image_isClosed.2 ?_
  refine h _ fun K hK ↦ ?_
  have h1 : IsCompact (Sum.inr ⁻¹' K : Set Y) := IsClosedEmbedding.inr.isCompact_preimage hK
  have h2 : IsClosed ((Sum.inr ⁻¹' K : Set Y) ∩ C) := by
    rw [← Subtype.image_preimage_coe]
    exact h1.isClosed.isClosedEmbedding_subtypeVal.isClosedMap _ (hC _ h1)
  have h3 : (Subtype.val : K → X ⊕ Y) ⁻¹' (Sum.inr '' C) =
      Subtype.val ⁻¹' (Sum.inr '' ((Sum.inr ⁻¹' K : Set Y) ∩ C)) := by
    ext ⟨x, hx⟩
    constructor
    · rintro ⟨y, hy, hyx⟩
      have hyx : Sum.inr y = x := hyx
      subst hyx
      exact ⟨y, ⟨hx, hy⟩, rfl⟩
    · rintro ⟨y, hy, hyx⟩
      exact ⟨y, hy.2, hyx⟩
  rw [h3]
  exact (IsClosedEmbedding.inr.isClosedMap _ h2).preimage continuous_subtypeVal

/-- **TBE-OP-3548**, negative answer. -/
theorem op3548 : ¬ TkachukCpVol4.UEquivToRealIsKOmega := by
  intro h
  have := t35Space KOmega.sparse_le_cofinite
  have ht : T35Space (ℝ ⊕ Pt sparse) := ⟨⟩
  exact KOmega.not_isKSpace_sparse
    (isKSpace_of_sum (h (ℝ ⊕ Pt sparse) ht uEquivalent_real).2)

end TopologyByExample.OpenProblems.Resolved.RealEquivalence

end
