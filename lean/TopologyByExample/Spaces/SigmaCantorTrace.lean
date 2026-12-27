/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SigmaCantorTrace.Basic
public import TopologyByExample.Cardinals.StarExpansion
public import TopologyByExample.Cardinals.StarInequalities
import Mathlib.Tactic.TypeStar

/-!
# Star-covering obstructions in a refined Cantor cube

The expansion of a continuum-sized set by point-countably many
open neighbourhoods gives a sharp lower bound on weak extent.
The whole remainder is closed discrete and has size 2 to the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Topology TopologicalSpace

namespace TopologyByExample.SigmaCantorTrace

open TraceRefinement Cardinals

private def label (b : M) (i : ℝ) : Space :=
  ⟨fun r ↦ if r = i + 1 then 1 else b⟩

private theorem label_away {b : M} (hb : b ≠ 1) (i : ℝ) : (label b i).val ∉ D := by
  intro h
  have hm : (Function.mulSupport (label b i).val).Countable := h
  refine not_countable_univ ((hm.union (countable_singleton (i + 1))).mono ?_)
  intro x _
  by_cases hx : x = i + 1
  · exact Or.inr hx
  exact Or.inl (show (label b i).val x ≠ 1 by simpa only [label, ite_eq_right hx])

private theorem label_injective {b : M} (hb : b ≠ 1) : Function.Injective (label b) := by
  intro i j hij
  by_contra hn
  have he : i + 1 ≠ j + 1 := fun h ↦ hn (add_right_cancel h)
  have hf := congrArg (fun x ↦ x.val (i + 1)) hij
  exact hb (by simpa only [label, ite_true, ite_eq_right he] using hf.symm)

private def patch (b : M) (i : ℝ) : Set Space :=
  insert (label b i) (val ⁻¹' ({x : ℝ → M | x i ≠ 1} ∩ D))

private theorem open_patch {b : M} (hb : b ≠ 1) (i : ℝ) : IsOpen (patch b i) := by
  refine isOpen_basic _ ?_ ?_
  · exact isClosed_singleton.isOpen_compl.preimage (continuous_apply i)
  have h : i ≠ i + 1 := fun he ↦ one_ne_zero (add_left_cancel (he.symm.trans (add_zero i).symm))
  exact show (label b i).val i ≠ 1 by simpa only [label, ite_eq_right h]

private theorem label_patch {b : M} (hb : b ≠ 1) (i j : ℝ) :
    label b i ∈ patch b j ↔ i = j := by
  constructor
  · rintro (h | h)
    · exact label_injective hb h
    · exact (label_away hb i h.2).elim
  rintro rfl
  exact mem_insert _ _

private theorem countable_patch {b : M} (hb : b ≠ 1) (x : Space) :
    {i | x ∈ patch b i}.Countable := by
  by_cases hx : x.val ∈ D
  · have hc : (Function.mulSupport x.val).Countable := hx
    refine hc.mono fun i hi ↦ ?_
    rcases hi with rfl | h
    · exact (label_away hb i hx).elim
    · exact h.1
  refine ((countable_singleton x).preimage (label_injective hb)).mono fun i hi ↦ ?_
  rcases hi with h | h
  · exact h.symm
  · exact (hx h.2).elim

/-- One open cover needs continuum many points for a full star. -/
theorem continuum_le_weakExtent : 𝔠 ≤ weakExtent Space := by
  obtain ⟨b, hb⟩ := exists_ne (1 : M)
  have hc : IsClosed (range (label b)) := by
    refine isClosed_of_subset_remainder ?_
    rintro _ ⟨i, rfl⟩
    exact label_away hb i
  rw [← mk_real]
  exact mk_le_weakExtent_of_markers (label b) hc (patch b) (open_patch hb)
    (label_patch hb) (fun x ↦ (countable_patch hb x).le_aleph0.trans (aleph0_le_weakExtent _))

/-- The original Σ-product has size continuum. -/
theorem mk_core : #D = 𝔠 := SigmaPowers.card_continuum mk_real

/-- The dense Σ-product supplies the upper bound. -/
theorem density_le : density Space ≤ 𝔠 := by
  have hm : #(range (core : D → Space)) ≤ 𝔠 := mk_range_le.trans_eq mk_core
  exact (density_le_of_dense dense).trans (max_le aleph0_le_continuum hm)

/-- The density of the refined cube. -/
theorem density_eq : density Space = 𝔠 :=
  le_antisymm density_le (continuum_le_weakExtent.trans (weakExtent_le_density _))

/-- The weak extent of the refined cube. -/
theorem weakExtent_eq : weakExtent Space = 𝔠 :=
  le_antisymm ((weakExtent_le_density _).trans_eq density_eq) continuum_le_weakExtent

/-- The refined cube is not strongly star-Lindelöf. -/
theorem not_stronglyStarLindelof : ¬ StarCover.StronglyStarLindelof Space := by
  rw [← weakExtent_eq_aleph0_iff, weakExtent_eq]
  exact ne_of_gt aleph0_lt_continuum

private theorem mk_M : #M = 2 := by
  rw [mk_fintype, Fintype.card_congr Multiplicative.toAdd, ZMod.card]
  rfl

/-- The refined cube has the same cardinality as the ordinary cube. -/
theorem cardinality : #Space = 2 ^ 𝔠 := by
  have he : #Space = #(ℝ → M) := mk_congr ⟨val, mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [he, mk_arrow, lift_id, lift_id, mk_M, mk_real]

/-- The remainder has size 2 to the continuum and is closed discrete. -/
theorem remainder :
    ∃ s : Set Space, IsClosed s ∧ IsDiscrete s ∧ #s = 2 ^ 𝔠 := by
  refine ⟨(val ⁻¹' D)ᶜ, isClosed_of_subset_remainder (fun _ h ↦ h), isDiscrete_remainder, ?_⟩
  have hm : #(val ⁻¹' D : Set Space) ≤ 𝔠 :=
    (mk_le_of_injective (f := fun x : (val ⁻¹' D : Set Space) ↦ (⟨_, x.property⟩ : D))
      (fun _ _ h ↦ Subtype.ext (val_injective (congrArg Subtype.val h)))).trans_eq mk_core
  obtain ⟨b, hb⟩ := exists_ne (1 : M)
  have : Infinite Space := Infinite.of_injective (label b) (label_injective hb)
  rw [mk_compl_of_infinite _ (hm.trans_lt ((cantor _).trans_eq cardinality.symm)), cardinality]

/-- The extent of the refined cube. -/
theorem extent_eq : extent Space = 2 ^ 𝔠 := by
  obtain ⟨s, hc, hd, he⟩ := remainder
  refine le_antisymm ?_ (he.symm.le.trans (mk_le_extent hc hd))
  apply (extent_le_iff (aleph0_le_continuum.trans (cantor _).le)).mpr
  exact fun t _ _ ↦ (mk_set_le t).trans_eq cardinality

/-- At a point of the remainder, a basic open set adds just that point to a trace on
the dense core. The number of these choices bounds the weight. -/
theorem weight_eq : weight Space = 2 ^ 𝔠 := by
  refine le_antisymm ?_ (extent_eq.ge.trans ((extent_le_lindelofDegree _).trans
    ((lindelofDegree_le_networkWeight _).trans (networkWeight_le_weight _))))
  have hp : ℵ₀ ≤ (2 : Cardinal.{0}) ^ 𝔠 := aleph0_le_continuum.trans (cantor _).le
  let f (p : Space × Set D) : Set Space := insert p.1 (val ⁻¹' (Subtype.val '' p.2))
  let B := {V ∈ range f | IsOpen V}
  refine (weight_le_iff hp).mpr ⟨B, ?_, ?_⟩
  · refine isTopologicalBasis_of_isOpen_of_nhds (fun _ hv ↦ hv.2) ?_
    intro x W hx ho
    obtain ⟨U, hu, hxu, hsub⟩ := ho x hx
    refine ⟨_, ⟨?_, isOpen_basic x hu hxu⟩, mem_insert _ _, insert_subset hx hsub⟩
    refine ⟨(x, Subtype.val ⁻¹' U), ?_⟩
    simp only [f, image_preimage_eq_inter_range, Subtype.range_val]
  · have h : B ⊆ range f := fun _ hv ↦ hv.1
    refine (mk_le_mk_of_subset h).trans (mk_range_le.trans ?_)
    rw [mk_prod, mk_set, cardinality, mk_core, lift_id, mul_eq_self hp]

/-- A closed discrete set of size at least continuum. -/
theorem closedDiscrete :
    ∃ s : Set Space, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  obtain ⟨s, hc, hd, he⟩ := remainder
  exact ⟨s, hc, hd, (cantor _).le.trans_eq he.symm⟩

end TopologyByExample.SigmaCantorTrace
