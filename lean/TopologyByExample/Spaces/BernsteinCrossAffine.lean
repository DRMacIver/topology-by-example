/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinCrossCover
public import TopologyByExample.Spaces.BernsteinGroupAffine

/-!
# Rational-affine maps between splitting groups

Delete the exceptional points and collisions and use sigma
connectedness on what remains. A nonzero slope forces the target
rational subspace to contain the whole source subgroup.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace

namespace TopologyByExample.BernsteinCross

open Cardinal CDHBernstein BernsteinGroup

variable {V : Type} [NormedAddCommGroup V] [NormedSpace ℝ V]
  [CompleteSpace V] [Nontrivial V] [SeparableSpace V]

/-- A Bernstein domain in dimension greater than one forces a single
affine formula, allowing the constant case. -/
theorem continuous_affine {X Y : Set V} (hx : Bernstein X) (ho : SplitsAcross X Y)
    (hr : 1 < Module.rank ℝ V) {h : X → Y} (hf : Continuous h) :
    ∃ q : ℚ, ∃ b : V, ∀ x : X, (h x).val = (q : ℝ) • x.val + b := by
  have : PerfectSpace V := perfectSpace_of_module ℝ V
  obtain ⟨B, hb, he⟩ := cover ho hf
  obtain ⟨C, hc, hi⟩ := collisions hb
  let Z := X \ (B ∪ C)
  have hz : Bernstein Z :=
    hx.delete ((le_aleph0_iff_set_countable.mpr (hb.union hc)).trans_lt aleph0_lt_continuum)
  have : Nonempty Z := hz.dense.nonempty.to_subtype
  have : Countable B := hb.to_subtype
  let m := inclusion (show Z ⊆ X from sdiff_subset)
  let g (i : ℚ × B) (x : X) := (i.1 : ℝ) • x.val + i.2.val
  have hg (i) : Continuous (g i) :=
    (continuous_subtypeVal.const_smul _).add continuous_const
  have hh : Continuous (fun x : X ↦ (h x).val) := continuous_subtypeVal.comp hf
  let F (i) := {z : Z | (h (m z)).val = g i (m z)}
  have hF (i) : IsClosed (F i) :=
    (isClosed_eq hh (hg i)).preimage (continuous_inclusion sdiff_subset)
  have hu (z : Z) : ∃! i, z ∈ F i := by
    obtain ⟨q, b, hB, heq⟩ := he (m z) (fun h' ↦ z.property.2 (Or.inl h'))
    refine ⟨(q, ⟨b, hB⟩), heq, fun i hi' ↦ ?_⟩
    exact hi z.val (fun h' ↦ z.property.2 (Or.inr h'))
      ((show (h (m z)).val = g i (m z) from hi').symm.trans heq)
  obtain ⟨i, hi'⟩ := unique_label (sigma hz hr) F hF hu
  have hd : DenseRange m :=
    (denseRange_inclusion_iff _).mpr fun x _ ↦ hz.dense x
  exact ⟨i.1, i.2.val, fun x ↦ hd.induction_on x (isClosed_eq hh (hg i)) hi'⟩

variable {G H : AddSubgroup V}

/-- Evaluation at the origin places the translation in the target subgroup. -/
theorem subgroup_affine (hx : Bernstein (G : Set V)) (ho : SplitsAcross (G : Set V) (H : Set V))
    (hr : 1 < Module.rank ℝ V) {f : G → H} (hf : Continuous f) :
    ∃ q : ℚ, ∃ b ∈ H, ∀ x : G, (f x).val = (q : ℝ) • x.val + b := by
  obtain ⟨q, b, he⟩ := continuous_affine hx ho hr hf
  have h₀ : (f ⟨0, G.zero_mem⟩).val = b := by rw [he]; simp
  exact ⟨q, b, h₀ ▸ (f ⟨0, G.zero_mem⟩).property, he⟩

/-- A nonconstant continuous map would imply inclusion of the two subspaces. -/
theorem subgroup_constant (hx : Bernstein (G : Set V))
    (ho : SplitsAcross (G : Set V) (H : Set V)) (hr : 1 < Module.rank ℝ V)
    (hc : RationalClosed (H : Set V)) (hn : ¬ G ≤ H)
    {f : G → H} (hf : Continuous f) (x y : G) : f x = f y := by
  obtain ⟨q, b, hb, he⟩ := subgroup_affine hx ho hr hf
  by_cases hq : q = 0
  · exact Subtype.ext (by rw [he, he]; simp [hq])
  exfalso
  apply hn
  intro z hz
  have hm := hc q⁻¹ _ (H.sub_mem (f ⟨z, hz⟩).property hb)
  rwa [he, add_sub_cancel_right, Rat.cast_inv, inv_smul_smul₀ (Rat.cast_ne_zero.mpr hq)] at hm

end TopologyByExample.BernsteinCross
