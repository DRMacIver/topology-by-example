/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
public import TopologyByExample.OpenProblems.Solutions.TbeOp0442.Interface

/-!
# Cardinal bounds from discrete sets and open neighbourhoods

A singleton cover bounds the spread by the hereditary Lindelöf degree.
For the upper bound, recursively choosing uncovered points would give
a right-separated sequence of length `ω₂`.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0442
open DowkerAlephTwo
noncomputable section

variable {Y Z : Type} [TopologicalSpace Y] [TopologicalSpace Z]

private def CoverBound (Y : Type) [TopologicalSpace Y] (κ : Cardinal) : Prop :=
  ∀ U : Set (Set Y), (∀ u ∈ U, IsOpen u) → ⋃₀ U = Set.univ →
    ∃ V ⊆ U, #V ≤ κ ∧ ⋃₀ V = Set.univ

private theorem coverBound_mk (Y : Type) [TopologicalSpace Y] : CoverBound Y #Y := by
  intro U _ hU
  choose f hf hx using sUnion_eq_univ_iff.mp hU
  exact ⟨range f, range_subset_iff.mpr hf, mk_range_le,
    sUnion_eq_univ_iff.mpr fun x ↦ ⟨f x, mem_range_self x, hx x⟩⟩

private theorem discrete_le (D : Set Y) (hd : IsDiscrete D) : #D ≤ topLindelofDegree D := by
  have : DiscreteTopology D := isDiscrete_iff_discreteTopology.mp hd
  change #D ≤ sInf {κ | CoverBound D κ}
  refine le_csInf ⟨_, coverBound_mk D⟩ fun κ hκ ↦ ?_
  let U := range (fun x : D ↦ ({x} : Set D))
  have hc : ⋃₀ U = Set.univ :=
    sUnion_eq_univ_iff.mpr fun x ↦ ⟨{x}, mem_range_self x, rfl⟩
  obtain ⟨V, hv, hle, he⟩ := hκ U (fun _ _ ↦ isOpen_discrete _) hc
  have hsingle (x : D) : {x} ∈ V := by
    obtain ⟨u, hu, hx⟩ := sUnion_eq_univ_iff.mp he x
    obtain ⟨y, rfl⟩ := hv hu
    rw [show x = y from hx]
    exact hu
  let e : D → V := fun x ↦ ⟨{x}, hsingle x⟩
  have hi : Function.Injective e := fun _ _ h ↦ singleton_injective (congrArg Subtype.val h)
  exact (mk_le_of_injective hi).trans hle

/-- Spread is bounded by hereditary Lindelöf degree, also for empty or finite spaces. -/
theorem spread_le_hL : topSpread Y ≤ topHereditaryLindelof Y := by
  have hb : BddAbove (range (fun D : Set Y ↦ topLindelofDegree D)) := by
    refine ⟨#Y, ?_⟩
    rintro _ ⟨D, rfl⟩
    exact (show topLindelofDegree D ≤ #D from csInf_le' (coverBound_mk D)).trans
      (mk_set_le _)
  refine csSup_le' ?_
  rintro _ ⟨D, hd, rfl⟩
  exact (discrete_le D hd).trans (le_ciSup hb D)

/-- An embedded discrete family witnesses a lower bound on spread. -/
theorem le_spread (D : Set Y) (hd : IsDiscrete D) : #D ≤ topSpread Y := by
  refine le_csSup ⟨#Y, ?_⟩ ⟨D, hd, rfl⟩
  rintro _ ⟨s, -, rfl⟩
  exact mk_set_le _

/-- Transport the lower bound on spread through a homeomorphism. -/
theorem spread_le_of_homeomorph (h : Y ≃ₜ Z) : topSpread Y ≤ topSpread Z := by
  refine csSup_le' ?_
  rintro _ ⟨s, hs, rfl⟩
  let e : s → h '' s := fun x ↦ ⟨h x.val, mem_image_of_mem _ x.property⟩
  have hi : Function.Injective e := fun _ _ he ↦
    Subtype.ext (h.injective (congrArg Subtype.val he))
  exact (mk_le_of_injective hi).trans (le_spread _ (hs.image h.isInducing))

/-- No sequence of points with open neighbourhoods of length `ω₂` is
right-separated. -/
def Hit (Y : Type) [TopologicalSpace Y] : Prop :=
  ∀ (f : Omega2 → Y) (U : Omega2 → Set Y), (∀ i, IsOpen (U i)) → (∀ i, f i ∈ U i) →
    ∃ i j, i < j ∧ f j ∈ U i

/-- The absence of long right-separated sequences bounds the hereditary
Lindelöf degree. -/
theorem hL_le_of_hit (hh : Hit Y) : topHereditaryLindelof Y ≤ ℵ₁ := by
  refine ciSup_le' fun D ↦ csInf_le' ?_
  intro U ho hc
  choose u hu hx using sUnion_eq_univ_iff.mp hc
  choose V hv he using fun x ↦ isOpen_induced_iff.mp (ho (u x) (hu x))
  by_contra hn
  have next (i : Omega2) (g : ∀ j, j < i → D) :
      ∃ x : D, ∀ j (h : j < i), x ∉ u (g j h) := by
    by_contra! ha
    let v := fun j : Iio i ↦ u (g j.val j.property)
    refine hn ⟨range v, range_subset_iff.mpr fun j ↦ hu _, mk_range_le.trans (mk_Iio_le _),
      sUnion_eq_univ_iff.mpr fun x ↦ ?_⟩
    obtain ⟨j, hj, hy⟩ := ha x
    exact ⟨_, mem_range_self (⟨j, hj⟩ : Iio i), hy⟩
  let step (i) (g) := (next i g).choose
  let f : Omega2 → D := wellFounded_lt.fix step
  obtain ⟨i, j, hij, ht⟩ := hh (fun i ↦ (f i).val) (fun i ↦ V (f i)) (fun i ↦ hv _)
    (fun i ↦ show f i ∈ Subtype.val ⁻¹' V (f i) by rw [he]; exact hx _)
  have ht' : f j ∈ u (f i) := by rw [← he]; exact ht
  have eq : f j = step j (fun k _ ↦ f k) := wellFounded_lt.fix_eq step j
  rw [eq] at ht'
  exact (next j (fun k _ ↦ f k)).choose_spec i hij ht'

end

end TopologyByExample.OpenProblems.Solutions.TbeOp0442
