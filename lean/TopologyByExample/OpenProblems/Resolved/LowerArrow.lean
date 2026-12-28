/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
import TopologyByExample.Spaces.DoubleArrow

/-!
# A Vietoris selection without a clopen π-base

Declare the lower copy of the double arrow space open. Each nonempty closed set still has
a least point, and taking the least point gives a continuous Vietoris selection. The open
lower copy contains no nonempty clopen subset, since its nonempty open subsets have no
least point. This answers TBE-OP-1613 in the negative.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.LowerArrow

open DoubleArrow

private structure X where
  val : DoubleArrow

private def L : Set X := {p | ∃ x hx, p.val = lower x hx}

private instance : TopologicalSpace X :=
  generateFrom ({U | ∃ V : Set DoubleArrow, IsOpen V ∧ U = X.val ⁻¹' V} ∪ {L})

private theorem continuous_val : Continuous X.val :=
  continuous_def.mpr fun V hV ↦ GenerateOpen.basic _ (.inl ⟨V, hV, rfl⟩)

private theorem open_L : IsOpen L := GenerateOpen.basic _ (.inr rfl)

private theorem val_injective : Function.Injective X.val := by
  rintro ⟨p⟩ ⟨q⟩ he
  exact congrArg X.mk he

/-- At an upper point the neighbourhoods are unchanged. At a lower point one may
intersect the old neighbourhoods with the lower copy. -/
private theorem window {U : Set X} (ho : IsOpen U) {p : X} (hp : p ∈ U) :
    ∃ V : Set DoubleArrow, IsOpen V ∧ p.val ∈ V ∧
      ∀ q : X, q.val ∈ V → (p ∈ L → q ∈ L) → q ∈ U := by
  have h : GenerateOpen _ U := ho
  clear ho
  revert hp
  induction h with
  | basic _ hs =>
    rcases hs with ⟨V, hV, rfl⟩ | rfl
    · exact fun hp ↦ ⟨V, hV, hp, fun _ h _ ↦ h⟩
    · exact fun hp ↦ ⟨univ, isOpen_univ, trivial, fun _ _ h ↦ h hp⟩
  | univ => exact fun _ ↦ ⟨univ, isOpen_univ, trivial, fun _ _ _ ↦ trivial⟩
  | inter _ _ _ _ ih₁ ih₂ =>
    intro hp
    obtain ⟨V, hv, hV, he⟩ := ih₁ hp.1
    obtain ⟨W, hw, hW, hf⟩ := ih₂ hp.2
    exact ⟨V ∩ W, hv.inter hw, ⟨hV, hW⟩, fun q hq h ↦ ⟨he q hq.1 h, hf q hq.2 h⟩⟩
  | sUnion _ _ ih =>
    rintro ⟨V, hV, hp⟩
    obtain ⟨W, hw, hW, he⟩ := ih V hV hp
    exact ⟨W, hw, hW, fun q hq h ↦ ⟨V, hV, he q hq h⟩⟩

private theorem lower_cut {p : X} (hp : p ∈ L) : IsOpen (Iic p.val) := by
  obtain ⟨x, hx, he⟩ := hp
  rw [he]
  rcases (unitInterval.le_one' (t := x)).lt_or_eq with h | rfl
  · rw [← (lower_covBy_upper (hx := hx) (hx' := h)).Iio_eq]
    exact isOpen_Iio
  · have he : Iic (lower 1 hx) = univ :=
      eq_univ_of_forall fun p ↦ p.property.2
    rw [he]
    exact isOpen_univ

private theorem least (F : VietorisHyperspace X) :
    ∃ p ∈ F.val, ∀ q ∈ F.val, p.val ≤ q.val := by
  obtain ⟨x, hx, hm⟩ := isClosed_closure.isCompact.exists_isLeast
    (F.property.2.image X.val).closure
  have hmin (q : X) (hq : q ∈ F.val) : x ≤ q.val :=
    hm (subset_closure (mem_image_of_mem _ hq))
  suffices h : X.mk x ∈ F.val from ⟨_, h, hmin⟩
  by_cases hl : X.mk x ∈ L
  · obtain ⟨_, hle, q, hq, rfl⟩ :=
      mem_closure_iff.mp hx _ (lower_cut hl) (show x ≤ x from le_rfl)
    exact (congrArg X.mk (le_antisymm hle (hmin q hq))) ▸ hq
  by_contra hn
  obtain ⟨V, hv, hxV, hs⟩ := window F.property.1.isOpen_compl hn
  obtain ⟨_, hV, q, hq, rfl⟩ := mem_closure_iff.mp hx V hv hxV
  exact hs q hV (fun h ↦ (hl h).elim) hq

private theorem hit {U : Set X} (h : IsOpen U) :
    IsOpen {F : VietorisHyperspace X | (F.val ∩ U).Nonempty} :=
  GenerateOpen.basic _ (.inr ⟨U, h, rfl⟩)

private theorem inside {U : Set X} (h : IsOpen U) :
    IsOpen {F : VietorisHyperspace X | F.val ⊆ U} :=
  GenerateOpen.basic _ (.inl ⟨U, h, rfl⟩)

private theorem selection : Opit2Ch01To17.HasVietorisSelection X := by
  choose s hs hmin using least
  have hc : Continuous (X.val ∘ s) := by
    refine OrderTopology.continuous_iff.mpr fun a ↦ ⟨?_, ?_⟩
    · have he : (X.val ∘ s) ⁻¹' Ioi a =
          {F : VietorisHyperspace X | F.val ⊆ X.val ⁻¹' Ioi a} := by
        ext F
        exact ⟨fun h q hq ↦ lt_of_lt_of_le h (hmin F q hq), fun h ↦ h (hs F)⟩
      rw [he]
      exact inside (isOpen_Ioi.preimage continuous_val)
    · have he : (X.val ∘ s) ⁻¹' Iio a =
          {F : VietorisHyperspace X | (F.val ∩ X.val ⁻¹' Iio a).Nonempty} := by
        ext F
        exact ⟨fun h ↦ ⟨_, hs F, h⟩, fun ⟨q, hq, h⟩ ↦ lt_of_le_of_lt (hmin F q hq) h⟩
      rw [he]
      exact hit (isOpen_Iio.preimage continuous_val)
  refine ⟨s, continuous_generateFrom_iff.mpr ?_, hs⟩
  rintro _ (⟨V, hv, rfl⟩ | rfl)
  · exact hv.preimage hc
  refine isOpen_iff_mem_nhds.mpr fun F hF ↦ ?_
  have h₁ : IsOpen {K : VietorisHyperspace X |
      (K.val ∩ X.val ⁻¹' Iic (s F).val).Nonempty} := hit ((lower_cut hF).preimage continuous_val)
  have h₂ : IsOpen {K : VietorisHyperspace X | K.val ⊆ L ∪ X.val ⁻¹' Ioi (s F).val} :=
    inside (open_L.union (isOpen_Ioi.preimage continuous_val))
  have hK : F.val ⊆ L ∪ X.val ⁻¹' Ioi (s F).val := by
    intro q hq
    rcases (hmin F q hq).eq_or_lt with he | h
    · exact Or.inl (val_injective he ▸ hF)
    · exact Or.inr h
  refine Filter.mem_of_superset ((h₁.inter h₂).mem_nhds
    ⟨⟨s F, hs F, le_refl (s F).val⟩, hK⟩) ?_
  rintro K ⟨⟨q, hq, hle⟩, hsub⟩
  exact (hsub (hs K)).resolve_right (not_lt_of_ge ((hmin K q hq).trans hle))

private theorem smaller {U : Set X} (ho : IsOpen U) {p : X} (hp : p ∈ U)
    (hl : p ∈ L) : ∃ q ∈ U, q.val < p.val := by
  obtain ⟨V, hv, hxV, hs⟩ := window ho hp
  obtain ⟨x, hx, he⟩ := hl
  rw [he] at hxV ⊢
  obtain ⟨a, ha, hav⟩ := exists_Ioc_subset_of_mem_nhds (hv.mem_nhds hxV)
    ⟨upper 0 zero_lt_one, upper_lt_lower.mpr hx⟩
  have hap : proj a < x := by
    induction a using DoubleArrow.induction with
    | lower _ _ => exact lower_lt_lower.mp ha
    | upper _ _ => exact upper_lt_lower.mp ha
  obtain ⟨z, haz, hzx⟩ := exists_between hap
  have hz : 0 < z := lt_of_le_of_lt unitInterval.nonneg' haz
  have hz' : lower z hz < lower x hx := lower_lt_lower.mpr hzx
  exact ⟨⟨lower z hz⟩, hs _ (hav ⟨lt_of_proj_lt haz, hz'.le⟩)
    (fun _ ↦ ⟨z, hz, rfl⟩), hz'⟩

/-- The refined double arrow refutes the clopen π-base assertion TBE-OP-1613. -/
public theorem not_op1613 :
    ¬ Opit2Ch01To17.GutevNoguraTotallyDisconnectedVietorisSelectionClopenPiBase := by
  have : Infinite DoubleArrow := Infinite.of_surjective proj surjective_proj
  have hi : Infinite X := Infinite.of_surjective X.val (fun x ↦ ⟨⟨x⟩, rfl⟩)
  intro h
  obtain ⟨U, hu, hn, hs⟩ := h X hi (T2Space.of_injective_continuous val_injective continuous_val)
    (totallyDisconnectedSpace_of_injective continuous_val val_injective) selection L open_L
    ⟨⟨lower 1 zero_lt_one⟩, 1, zero_lt_one, rfl⟩
  obtain ⟨p, hp, hm⟩ := least ⟨U, hu.isClosed, hn⟩
  obtain ⟨q, hq, hlt⟩ := smaller hu.isOpen hp (hs hp)
  exact hlt.not_ge (hm q hq)

end TopologyByExample.OpenProblems.Resolved.LowerArrow
