/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GapFilterCH
public import TopologyByExample.Theorems.SparseTwin009
import Mathlib.Order.Filter.Finite
import TopologyByExample.Theorems.GapFilterIntervals

/-!
# Finite selections from a family of generators with few exceptions

For a given sequence of positive families, find a countable increasing
sequence of endpoint bounds. Each bound takes care of all finite
intersections among the generators exceptional for the preceding bound.
Every fixed finite set of generators eventually has the same exceptional
part. The other generators contain the required intervals simultaneously
on a filter-large set of indices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Cardinal

namespace TopologyByExample.GapFilter

open CardinalCharacteristics

/-- Finite selections from each positive family suffice to meet every filter member. -/
def Menger (F : Filter ℕ) : Prop :=
  ∀ P : ℕ → Set (Finset ℕ), (∀ n, ∀ A ∈ F, ∃ s ∈ P n, (s : Set ℕ) ⊆ A) →
    ∃ R : ℕ → Set (Finset ℕ), (∀ n, R n ⊆ P n ∧ (R n).Finite) ∧
      ∀ A ∈ F, ∃ n, ∃ s ∈ R n, (s : Set ℕ) ⊆ A

private abbrev System := ℕ → Set (Finset ℕ)

/-- The generators not containing the full interval on a filter-large set of indices. -/
private def bad (U : Filter ℕ) (A : Set (Set ℕ)) (h : ℕ → ℕ) :=
  {a ∈ A | {n : ℕ | Set.Icc n (h n) ⊆ a} ∉ U}

private theorem bad_mono (U : Filter ℕ) (A : Set (Set ℕ)) :
    Monotone (bad U A) := by
  intro h g hh a ha
  refine ⟨ha.1, fun hg ↦ ha.2 (mem_of_superset hg ?_)⟩
  exact fun n hn ↦ (Icc_subset_Icc_right (hh n)).trans hn

private theorem bad_small {U : Filter ℕ} {A : Set (Set ℕ)}
    (h : ∀ f : ℕ → ℕ, #{a : A | {n : ℕ | Set.Icc n (f n) ⊆ a.val} ∉ U} < boundingNumber)
    (f : ℕ → ℕ) : #(bad U A f) < boundingNumber := by
  let Q := {a : A | {n : ℕ | Set.Icc n (f n) ⊆ a.val} ∉ U}
  have hs : bad U A f ⊆ Subtype.val '' Q :=
    fun a ha ↦ ⟨⟨a, ha.1⟩, ha.2, rfl⟩
  exact (mk_le_mk_of_subset hs).trans_lt (mk_image_le.trans_lt (h f))

/-- For each finite subfamily, eventually the indicated interval contains a witness
inside every generator in that subfamily. -/
private def Bounds (P : System) (E : Set (Set ℕ)) (h : ℕ → ℕ) : Prop :=
  ∀ T ⊆ E, T.Finite → ∀ᶠ n in atTop, ∃ s ∈ P n, (s : Set ℕ) ⊆ (⋂₀ T) ∩ Icc n (h n)

private theorem card_finite_subsets (E : Set (Set ℕ)) (he : #E < boundingNumber) :
    #(Finset E) < boundingNumber := by
  by_cases hi : Finite E
  · let : Finite (Finset E) :=
      Finite.of_injective (fun s : Finset E ↦ (s : Set E)) Finset.coe_injective
    exact (lt_aleph0_of_finite _).trans aleph0_lt_boundingNumber
  · let : Infinite E := not_finite_iff_infinite.mp hi
    rwa [mk_finset_of_infinite]

/-- Below the bounding number, all finite intersections can be handled eventually. -/
private theorem small_bounds {A : Set (Set ℕ)} {P : System}
    (hp : ∀ n, ∀ D ∈ Filter.generate A ⊓ Filter.cofinite, ∃ s ∈ P n, (s : Set ℕ) ⊆ D)
    {E : Set (Set ℕ)} (hea : E ⊆ A) (he : #E < boundingNumber) (g : ℕ → ℕ) :
    ∃ h : ℕ → ℕ, g ≤ h ∧ Bounds P E h := by
  classical
  let T (t : Finset E) := Subtype.val '' (t : Set E)
  have hT (t : Finset E) : ⋂₀ T t ∈ Filter.generate A := by
    refine (Filter.sInter_mem (t.finite_toSet.image _)).mpr ?_
    rintro _ ⟨a, -, rfl⟩
    exact Filter.GenerateSets.basic (hea a.property)
  have hcof (n : ℕ) : Ici n ∈ Filter.cofinite := by
    rw [Nat.cofinite_eq_atTop]
    exact Ici_mem_atTop _
  choose s hs hsub using fun (t : Finset E) n ↦ hp n _ (inter_mem_inf (hT t) (hcof n))
  let b (t : Finset E) (n : ℕ) := (s t n).sup id
  obtain ⟨f, hf⟩ := isEventuallyBounded_of_cardinal_lt (F := range b)
    (mk_range_le.trans_lt (card_finite_subsets E he))
  refine ⟨g ⊔ f, le_sup_left, ?_⟩
  intro R hr hfin
  have hs' : ((Subtype.val : E → Set ℕ) ⁻¹' R).Finite :=
    hfin.preimage Subtype.val_injective.injOn
  let t := hs'.toFinset
  have htr : T t = R := by
    simp only [T, t, Set.Finite.coe_toFinset, Subtype.image_preimage_coe, inter_eq_right.mpr hr]
  filter_upwards [hf (b t) (mem_range_self t)] with n hn
  refine ⟨s t n, hs t n, fun x hx ↦ ?_⟩
  obtain ⟨h₁, h₂⟩ := hsub t n hx
  rw [htr] at h₁
  have hle : x ≤ b t n := Finset.le_sup (f := id) hx
  exact ⟨h₁, h₂, (hle.trans hn).trans (le_sup_right (a := g n))⟩

/-- Any fixed finite family stabilises along an increasing sequence of exceptional sets. -/
private theorem stabilise {A : Set (Set ℕ)} (hA : A.Finite) {E : ℕ → Set (Set ℕ)}
    (hE : Monotone E) : ∃ j, ∀ a ∈ A, a ∈ E (j + 1) → a ∈ E j := by
  suffices ∀ᶠ j : ℕ in atTop, ∀ a ∈ A, a ∈ E (j + 1) → a ∈ E j from this.exists
  apply (eventually_all_finite hA).mpr
  intro a _
  by_cases h : ∃ j, a ∈ E j
  · obtain ⟨i, hi⟩ := h
    filter_upwards [eventually_ge_atTop i] with j hj
    exact fun _ ↦ hE hj hi
  · exact Eventually.of_forall fun j hj ↦ (h ⟨j + 1, hj⟩).elim

private theorem finite_choices (P : System) (h : ℕ → ℕ) (n : ℕ) :
    {s ∈ P n | (s : Set ℕ) ⊆ Icc n (h n)}.Finite := by
  refine ((finite_Icc n (h n)).finite_subsets.preimage
    (Finset.coe_injective.injOn)).subset ?_
  exact fun _ hs ↦ hs.2

/-- If the exceptional generators always form a small family, finite selections suffice. -/
private theorem menger_of_few_bad {U : Filter ℕ} [U.NeBot] (hu : U ≤ Filter.cofinite)
    {A : Set (Set ℕ)} (hb : ∀ f : ℕ → ℕ, #(bad U A f) < boundingNumber) :
    Menger (Filter.generate A ⊓ Filter.cofinite) := by
  classical
  intro P hp
  have htop : U ≤ atTop := hu.trans_eq Nat.cofinite_eq_atTop
  choose step hle hstep using fun f ↦ small_bounds (E := bad U A f) hp (fun _ h ↦ h.1) (hb f) f
  let g : ℕ → ℕ → ℕ := Nat.rec id fun _ f ↦ step f
  have hg (i : ℕ) : g (i + 1) = step (g i) := rfl
  have hm : Monotone g := monotone_nat_of_le_succ fun i ↦ hle (g i)
  obtain ⟨H, hH⟩ := exists_bound_sequence g
  refine ⟨fun n ↦ {s ∈ P n | (s : Set ℕ) ⊆ Icc n (H n)},
    fun n ↦ ⟨fun _ h ↦ h.1, finite_choices P H n⟩, ?_⟩
  intro D hD
  obtain ⟨B, hB, C, hC, rfl⟩ := mem_inf_iff.mp hD
  obtain ⟨T, ht, hfin, htb⟩ := mem_generate_iff.mp hB
  obtain ⟨m, hmC⟩ := mem_atTop_sets.mp (show C ∈ atTop from
    Nat.cofinite_eq_atTop ▸ hC)
  obtain ⟨j, hj⟩ := stabilise hfin ((bad_mono U A).comp hm)
  let E := bad U A (g j)
  have hi : Bounds P E (g (j + 1)) := by rw [hg]; exact hstep (g j)
  have hearly := hi (T ∩ E) inter_subset_right (hfin.inter_of_left _)
  have hlate : ∀ᶠ n in U, ∀ a ∈ T \ E, Icc n (g (j + 1) n) ⊆ a := by
    apply (eventually_all_finite hfin.sdiff).mpr
    rintro a ⟨ha, he⟩
    by_contra h
    exact he (hj a ha ⟨ht ha, h⟩)
  obtain ⟨n, ⟨s, hs, hsub⟩, hl, hn, hmn⟩ :=
    ((hearly.filter_mono htop).and (hlate.and
      (((hH (j + 1)).filter_mono htop).and ((eventually_ge_atTop m).filter_mono htop)))).exists
  refine ⟨n, s, ⟨hs, fun x hx ↦ ⟨(hsub hx).2.1, (hsub hx).2.2.trans hn⟩⟩, ?_⟩
  intro x hx
  obtain ⟨h₁, h₂⟩ := hsub hx
  refine ⟨htb ?_, hmC x (hmn.trans h₂.1)⟩
  intro a ha
  by_cases hae : a ∈ E
  · exact h₁ a ⟨ha, hae⟩
  · exact hl a ⟨ha, hae⟩ h₂

/-- When the bounding and dominating numbers coincide, a proper free filter
has both prescribed gaps and the finite selection property. -/
theorem exists_menger_filter (hbd : boundingNumber = dominatingNumber) :
    ∃ F : Filter ℕ, CofiniteBasis F ∧ Gaps F ∧ Menger F := by
  obtain ⟨U, A, hU, hu, ha, hsmall, hg⟩ := exists_generators hbd
  have hgen : U ≤ Filter.generate A :=
    le_generate_iff.mpr fun _ h ↦ ha _ h
  refine ⟨Filter.generate A ⊓ Filter.cofinite,
    ⟨hU.mono (le_inf hgen hu), inf_le_right⟩, ?_, menger_of_few_bad hu (bad_small hsmall)⟩
  intro f
  obtain ⟨a, ha, hgap⟩ := hg f
  exact ⟨a, mem_inf_of_left (Filter.GenerateSets.basic ha), hgap⟩

end TopologyByExample.GapFilter
