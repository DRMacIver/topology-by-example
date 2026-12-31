/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartShrinking.Cover
public import TopologyByExample.Spaces.OmegaOne

/-!
# Shrinking by successive disjoint choices

For a cover of a regular space by ℵ₁ compact sets, any ambient
shrinking on the countable multiplicity locus extends to a shrinking
of the cover. No countable paracompactness is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartShrinking

/-- Pick countable sets in ω₁ steps with each element used at most
once, assuming every countable set can be avoided at every step. -/
theorem disjoint_choices {Y : Type*} (P : OmegaOne → Set Y → Prop)
    (h : ∀ a B, B.Countable → ∃ A, A.Countable ∧ Disjoint A B ∧ P a A) :
    ∃ A : OmegaOne → Set Y, (∀ a, P a (A a)) ∧ ∀ y, {a | y ∈ A a}.Subsingleton := by
  let C := {B : Set Y // B.Countable}
  have ex (a : OmegaOne) (v : Iio a → C) :
      ∃ A : C, Disjoint A.val (⋃ b, (v b).val) ∧ P a A.val := by
    let : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
    obtain ⟨A, ha, hd, hp⟩ := h a _ (countable_iUnion fun b ↦ (v b).property)
    exact ⟨⟨A, ha⟩, hd, hp⟩
  choose step hd hp using ex
  let A : OmegaOne → C := wellFounded_lt.fix fun a old ↦ step a (fun b ↦ old b b.property)
  have he (a) : A a = step a (fun b ↦ A b.val) := wellFounded_lt.fix_eq _ a
  have hn (y : Y) (a b) (ha : y ∈ (A a).val) (hb : y ∈ (A b).val) (hab : a < b) :
      False := by
    rw [he b] at hb
    exact disjoint_left.mp (hd _ _) hb (mem_iUnion.mpr ⟨⟨a, hab⟩, ha⟩)
  refine ⟨fun a ↦ (A a).val, fun a ↦ ?_, fun y a ha b hb ↦ ?_⟩
  · change P a (A a).val
    rw [he a]
    exact hp a _
  exact le_antisymm (le_of_not_gt (hn y b a hb ha)) (le_of_not_gt (hn y a b ha hb))

variable {X : Type*} [TopologicalSpace X] {U : Set (Set X)}

/-- Over a compact set one can shrink a finite subfamily by regularity. -/
theorem finite_shrink [RegularSpace X] {K : Set X} (hk : IsCompact K)
    (ho : ∀ u ∈ U, IsOpen u) (hc : K ⊆ ⋃₀ U) :
    ∃ A ⊆ U, A.Finite ∧ ShrinksOn A K := by
  let B := {v : Set X | IsOpen v ∧ ∃ u ∈ U, closure v ⊆ u}
  have hb : K ⊆ ⋃ v ∈ B, v := by
    intro x hx
    obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp (hc hx)
    obtain ⟨F, hf, hfc, hfu⟩ := exists_mem_nhds_isClosed_subset ((ho u hu).mem_nhds hxu)
    exact mem_iUnion₂.mpr ⟨interior F,
      ⟨isOpen_interior, u, hu, (closure_minimal interior_subset hfc).trans hfu⟩,
      mem_interior_iff_mem_nhds.mpr hf⟩
  obtain ⟨J, hj, hf, he⟩ := hk.elim_finite_subcover_image (b := B) (c := id)
    (fun _ h ↦ h.1) hb
  choose! f hfu hfs using fun v (hv : v ∈ J) ↦ (hj hv).2
  have ha : f '' J ⊆ U := image_subset_iff.mpr fun v hv ↦ hfu v hv
  refine ⟨f '' J, ha, hf.image f,
    fun u ↦ ⋃ v ∈ {v ∈ J | f v = u}, v, fun u _ ↦ ⟨?_, ?_⟩, fun x hx ↦ ?_⟩
  · exact isOpen_biUnion fun v hv ↦ (hj hv.1).1
  · rw [(hf.sep (fun v ↦ f v = u)).closure_biUnion]
    refine iUnion₂_subset fun v hv ↦ ?_
    rw [← hv.2]
    exact hfs v hv.1
  · obtain ⟨v, hv, hxv⟩ := mem_iUnion₂.mp (he hx)
    exact ⟨f v, mem_image_of_mem _ hv, mem_iUnion₂.mpr ⟨v, ⟨hv, rfl⟩, hxv⟩⟩

/-- With ℵ₁ compact pieces, a shrinking over the countable multiplicity
locus suffices for a shrinking of the entire open cover. -/
theorem extend_shrinking [RegularSpace X] (K : OmegaOne → Set X)
    (hk : ∀ a, IsCompact (K a)) (he : ∀ x, ∃ a, x ∈ K a)
    (ho : ∀ u ∈ U, IsOpen u) (hs : ShrinksOn U (low U)) : ShrinksOn U univ := by
  obtain ⟨V, hv, hz⟩ := hs
  let D := (⋃ u ∈ U, V u)ᶜ
  have hd : IsClosed D := (isOpen_biUnion fun u hu ↦ (hv u hu).1).isClosed_compl
  have ex (a : OmegaOne) (B : Set (Set X)) (hb : B.Countable) :
      ∃ A, A.Countable ∧ Disjoint A B ∧ (A ⊆ U ∧ ShrinksOn A (K a ∩ D)) := by
    have hc : K a ∩ D ⊆ ⋃₀ (U \ B) := by
      rintro x ⟨_, hx⟩
      by_contra hn
      have hl : x ∈ low U := by
        refine hb.mono ?_
        rintro u ⟨hu, hxu⟩
        exact by_contra fun h ↦ hn (mem_sUnion.mpr ⟨u, ⟨hu, h⟩, hxu⟩)
      obtain ⟨u, hu, hxu⟩ := hz x hl
      exact hx (mem_iUnion₂.mpr ⟨u, hu, hxu⟩)
    obtain ⟨A, ha, hf, hs⟩ := finite_shrink (U := U \ B) ((hk a).inter_right hd)
      (fun _ h ↦ ho _ h.1) hc
    exact ⟨A, hf.countable, disjoint_left.mpr fun _ h ↦ (ha h).2, fun _ h ↦ (ha h).1, hs⟩
  obtain ⟨A, ha, hf⟩ := disjoint_choices _ ex
  choose W hw hc using fun a ↦ (ha a).2
  refine ⟨fun u ↦ V u ∪ ⋃ a ∈ {a | u ∈ A a}, W a u, fun u hu ↦ ⟨?_, ?_⟩,
    fun x _ ↦ ?_⟩
  · exact (hv u hu).1.union (isOpen_biUnion fun a h ↦ (hw a u h).1)
  · rw [closure_union, (hf u).finite.closure_biUnion]
    exact union_subset (hv u hu).2 (iUnion₂_subset fun a h ↦ (hw a u h).2)
  · by_cases hx : x ∈ D
    · obtain ⟨a, ha'⟩ := he x
      obtain ⟨u, hu, hx⟩ := hc a x ⟨ha', hx⟩
      exact ⟨u, (ha a).1 hu, Or.inr (mem_iUnion₂.mpr ⟨a, hu, hx⟩)⟩
    obtain ⟨u, hu, hx⟩ := mem_iUnion₂.mp (notMem_compl_iff.mp hx)
    exact ⟨u, hu, Or.inl hx⟩

/-- For a countably tight normal Hausdorff space covered by ℵ₁ compact
sets the only obstruction is the induced point-countable cover on a
closed subspace. -/
theorem reduction [NormalSpace X] [T1Space X] [CountablyTightSpace X]
    (K : OmegaOne → Set X) (hk : ∀ a, IsCompact (K a)) (he : ∀ x, ∃ a, x ∈ K a)
    (ho : ∀ u ∈ U, IsOpen u) :
    ShrinksOn U univ ↔
      ∃ W : Set X → Set (low U),
        (∀ u ∈ U, IsOpen (W u) ∧ closure (W u) ⊆ Subtype.val ⁻¹' u) ∧
        ∀ x : low U, ∃ u ∈ U, x ∈ W u := by
  rw [← shrinksOn_iff ho (isClosed_low ho)]
  exact ⟨fun ⟨W, hw, hc⟩ ↦ ⟨W, hw, fun x _ ↦ hc x (mem_univ x)⟩,
    extend_shrinking K hk he ho⟩

end TopologyByExample.ChartShrinking
