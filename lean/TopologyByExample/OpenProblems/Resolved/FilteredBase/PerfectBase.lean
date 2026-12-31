/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Theorems.BasisMultiplicityCompact
import Mathlib.Tactic

/-!
# Perfect images of spaces with point-countable bases

The images of basic open sets form a point-countable cover. Around
each point, arbitrarily small neighbourhoods can be covered by finitely
many of its members all containing the point. We give a direct proof
of the corresponding point-countable base criterion, as in Burke and
Michael, *On certain point-countable covers*, Theorem 6.1.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.ProfilePerfectBase

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private abbrev Small (P : Set (Set Y)) :=
  ∀ y, ∀ V : Set Y, IsOpen V → y ∈ V → ∃ F : Finset (Set Y),
    (∀ U ∈ F, U ∈ P ∧ y ∈ U) ∧ y ∈ interior (⋃₀ (F : Set (Set Y))) ∧
      ⋃₀ (F : Set (Set Y)) ⊆ V

private def Covers (A : Set Y) (F : Finset (Set Y)) :=
  A ⊆ interior (⋃₀ (F : Set (Set Y)))

variable {P : Set (Set Y)}

/-- For any partial cover which is insufficient, fix countably many candidates
for one of the additional members of a completion. -/
private theorem candidates (hs : Small P) (hc : ∀ y, {U ∈ P | y ∈ U}.Countable)
    {A : Set Y} {G : Finset (Set Y)} (hg : ¬ Covers A G) :
    ∃ C : Set (Set Y), C.Countable ∧
      ∀ F : Finset (Set Y), (∀ U ∈ F, U ∈ P) → Covers A F →
        ∃ U ∈ C, U ∈ F ∧ U ∉ G := by
  classical
  obtain ⟨y, hy, hn⟩ := not_subset.mp hg
  let S := {H : Finset (Set Y) |
    (∀ U ∈ H, U ∈ P ∧ y ∈ U) ∧ y ∈ interior (⋃₀ (H : Set (Set Y)))}
  have hS : S.Countable := by
    refine ((countable_ofPred_finite_subset (hc y)).preimage
      (f := fun H : Finset (Set Y) ↦ (H : Set (Set Y))) Finset.coe_injective).mono ?_
    intro H h
    exact ⟨H.finite_toSet, fun _ hu ↦ h.1 _ hu⟩
  have exists_point (H : S) : ∃ x ∈ ⋃₀ (H.val : Set (Set Y)), x ∉ ⋃₀ (G : Set (Set Y)) :=
    not_subset.mp fun h ↦ hn (interior_mono h H.property.2)
  choose x hx hno using exists_point
  have := hS.to_subtype
  refine ⟨⋃ H : S, {U ∈ P | x H ∈ U}, countable_iUnion fun _ ↦ hc _, fun F hF hf ↦ ?_⟩
  obtain ⟨H, hp, hi, hu⟩ := hs y _ isOpen_interior (hf hy)
  let T : S := ⟨H, hp, hi⟩
  obtain ⟨U, hm, hxU⟩ := mem_sUnion.mp (interior_subset (hu (hx T)))
  exact ⟨U, mem_iUnion.mpr ⟨T, hF _ hm, hxU⟩, hm, fun h ↦ hno T (mem_sUnion.mpr ⟨U, h, hxU⟩)⟩

private theorem countable_minimal (hs : Small P) (hc : ∀ y, {U ∈ P | y ∈ U}.Countable)
    (A : Set Y) : {F : Finset (Set Y) | (∀ U ∈ F, U ∈ P) ∧ Minimal (Covers A) F}.Countable := by
  classical
  let D (G : Finset (Set Y)) (n : ℕ) :=
    {F : Finset (Set Y) | (∀ U ∈ F, U ∈ P) ∧ Minimal (Covers A) F ∧ G ⊆ F ∧
      F.card ≤ G.card + n}
  have step (n : ℕ) (G : Finset (Set Y)) : (D G n).Countable := by
    induction n generalizing G with
    | zero =>
      refine (countable_singleton G).mono fun F h ↦ ?_
      exact (Finset.eq_of_subset_of_card_le h.2.2.1 h.2.2.2).symm
    | succ n ih =>
      by_cases hg : Covers A G
      · refine (countable_singleton G).mono fun F h ↦ ?_
        exact Finset.Subset.antisymm (h.2.1.2 hg h.2.2.1) h.2.2.1
      obtain ⟨C, hC, hw⟩ := candidates hs hc hg
      refine (hC.biUnion (t := fun U _ ↦ D (insert U G) n) fun _ _ ↦ ih _).mono ?_
      rintro F ⟨hF, hm, hG, hn⟩
      obtain ⟨U, hu, hf, hnot⟩ := hw F hF hm.prop
      refine mem_iUnion₂.mpr ⟨U, hu, hF, hm, Finset.insert_subset hf hG, ?_⟩
      rw [Finset.card_insert_of_notMem hnot]
      omega
  refine (countable_iUnion fun n ↦ step n ∅).mono fun F h ↦ ?_
  exact mem_iUnion.mpr ⟨F.card, h.1, h.2, Finset.empty_subset _, by simp⟩

private theorem criterion (hs : Small P) (hc : ∀ y, {U ∈ P | y ∈ U}.Countable) :
    HasPointCountableBase Y := by
  classical
  let W (F : Finset (Set Y)) := interior (⋃₀ {U ∈ P | Minimal (Covers U) F})
  let B := {F : Finset (Set Y) | ∀ U ∈ F, U ∈ P}
  refine ⟨W '' B, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, ?_⟩
  · rintro _ ⟨F, _, rfl⟩
    exact isOpen_interior
  · intro y V hy hv
    obtain ⟨L, hl, hyl, hvl⟩ := hs y V hv hy
    let T := L.powerset.filter (Covers {y})
    have ht : L ∈ T := Finset.mem_filter.mpr
      ⟨Finset.mem_powerset.mpr (Finset.Subset.refl L), singleton_subset_iff.mpr hyl⟩
    obtain ⟨F, hf, hm⟩ := Finset.exists_minimal (show T.Nonempty from ⟨L, ht⟩)
    obtain ⟨hfl, hcov⟩ := Finset.mem_filter.mp hf
    have hsub := Finset.mem_powerset.mp hfl
    refine ⟨W F, ⟨F, fun U hu ↦ (hl U (hsub hu)).1, rfl⟩, ?_, ?_⟩
    · obtain ⟨H, hp, hi, hu⟩ := hs y _ isOpen_interior (hcov (mem_singleton _))
      refine interior_mono (sUnion_mono fun U hU ↦ ?_) hi
      refine ⟨(hp U hU).1, (subset_sUnion_of_mem hU).trans hu, fun G hG hGF ↦ hm ?_ hGF⟩
      exact Finset.mem_filter.mpr ⟨Finset.mem_powerset.mpr (Finset.Subset.trans hGF hsub),
        singleton_subset_iff.mpr (hG (hp U hU).2)⟩
    refine interior_subset.trans (sUnion_subset fun U hU ↦ ?_)
    exact hU.2.prop.trans (interior_subset.trans ((sUnion_mono hsub).trans hvl))
  intro y
  refine (((hc y).biUnion fun U _ ↦ countable_minimal hs hc U).image W).mono ?_
  rintro _ ⟨⟨F, hf, rfl⟩, hy⟩
  obtain ⟨U, ⟨hu, hm⟩, hyu⟩ := mem_sUnion.mp (interior_subset hy)
  exact ⟨F, mem_iUnion₂.mpr ⟨U, ⟨hu, hyu⟩, hf, hm⟩, rfl⟩


/-- A compact subset of a T₁ space meets only countably many members
of any given point-countable base. -/
public theorem countable_meeting [T1Space X] {B : Set (Set X)} (hb : IsTopologicalBasis B)
    (hc : ∀ x, {U ∈ B | x ∈ U}.Countable) {K : Set X} (hk : IsCompact K) :
    {U ∈ B | (K ∩ U).Nonempty}.Countable := by
  classical
  refine (countable_iUnion (BasisMultiplicity.countable_essential hc K)).mono ?_
  rintro U ⟨hu, p, hp, hpu⟩
  let C := {V ∈ B | p ∉ V}
  have hcov : K \ U ⊆ ⋃ V : C, (V : Set X) := by
    intro x hx
    have hn : x ∈ ({p} : Set X)ᶜ := fun h ↦ hx.2 ((show x = p from h).symm ▸ hpu)
    obtain ⟨V, hv, hxv, hv'⟩ := hb.exists_subset_of_mem_open hn isOpen_compl_singleton
    exact mem_iUnion.mpr ⟨⟨V, hv, fun hpv ↦ hv' hpv rfl⟩, hxv⟩
  obtain ⟨F, hf⟩ := (hk.diff (hb.isOpen hu)).elim_finite_subcover _
    (fun V : C ↦ hb.isOpen V.property.1) hcov
  let G := insert U (F.image Subtype.val)
  refine mem_iUnion.mpr ⟨G.card, G, le_rfl, ?_, ?_, Finset.mem_insert_self _ _, p, hp, ?_⟩
  · intro V hv
    rcases Finset.mem_insert.mp hv with rfl | hv
    · exact hu
    obtain ⟨W, _, rfl⟩ := Finset.mem_image.mp hv
    exact W.property.1
  · intro x hx
    by_cases h : x ∈ U
    · exact ⟨U, Finset.mem_insert_self _ _, h⟩
    obtain ⟨V, hv, hxv⟩ := mem_iUnion₂.mp (hf ⟨hx, h⟩)
    exact ⟨_, Finset.mem_insert_of_mem (Finset.mem_image_of_mem _ hv), hxv⟩
  intro V hv hpv
  rcases Finset.mem_insert.mp hv with e | hv
  · exact e
  obtain ⟨W, _, rfl⟩ := Finset.mem_image.mp hv
  exact (W.property.2 hpv).elim


/-- Perfect maps preserve point-countable bases when the source is T₁. -/
public theorem perfect [T1Space X] {f : X → Y} (hf : IsPerfectMap f)
    (h : HasPointCountableBase X) : HasPointCountableBase Y := by
  classical
  obtain ⟨B, hb, hc⟩ := h
  refine criterion (P := Set.image f '' B) ?_ ?_
  · intro y V hv hy
    let K := f ⁻¹' {y}
    let C := {U ∈ B | (K ∩ U).Nonempty ∧ U ⊆ f ⁻¹' V}
    have hcov : K ⊆ ⋃ U : C, (U : Set X) := by
      intro x hx
      have hm : x ∈ f ⁻¹' V := show f x ∈ V from (show f x = y from hx).symm ▸ hy
      obtain ⟨U, hu, hxu, hs⟩ := hb.exists_subset_of_mem_open hm (hv.preimage hf.1)
      exact mem_iUnion.mpr ⟨⟨U, hu, ⟨x, hx, hxu⟩, hs⟩, hxu⟩
    obtain ⟨F, hF⟩ := (hf.2.2.2 y).elim_finite_subcover _ (fun U : C ↦ hb.isOpen U.property.1) hcov
    let W := ⋃ U ∈ F, (U.val : Set X)
    have ho : IsOpen W := isOpen_biUnion fun U _ ↦ hb.isOpen U.property.1
    refine ⟨F.image fun U ↦ f '' U.val, ?_, ?_, ?_⟩
    · intro U hu
      obtain ⟨D, _, rfl⟩ := Finset.mem_image.mp hu
      obtain ⟨x, hx, hxD⟩ := D.property.2.1
      exact ⟨mem_image_of_mem _ D.property.1, x, hxD, hx⟩
    · refine mem_interior_iff_mem_nhds.mpr
        (Filter.mem_of_superset ((hf.2.1 _ ho.isClosed_compl).isOpen_compl.mem_nhds ?_) ?_)
      · rintro ⟨x, hx, hxy⟩
        exact hx (hF hxy)
      intro z hz
      obtain ⟨x, rfl⟩ := hf.2.2.1 z
      have hw : x ∈ W := by_contra fun hx ↦ hz ⟨x, hx, rfl⟩
      obtain ⟨U, hu, hxu⟩ := mem_iUnion₂.mp hw
      exact mem_sUnion.mpr ⟨_, Finset.mem_image_of_mem _ hu, mem_image_of_mem _ hxu⟩
    refine sUnion_subset fun U hu ↦ ?_
    obtain ⟨D, _, rfl⟩ := Finset.mem_image.mp hu
    exact image_subset_iff.mpr D.property.2.2
  intro y
  refine ((countable_meeting hb hc (hf.2.2.2 y)).image (Set.image f)).mono ?_
  rintro _ ⟨⟨U, hu, rfl⟩, x, hx, he⟩
  exact ⟨U, ⟨hu, x, he, hx⟩, rfl⟩

assert_standard_axioms countable_meeting
assert_standard_axioms perfect

end TopologyByExample.OpenProblems.Resolved.ProfilePerfectBase
