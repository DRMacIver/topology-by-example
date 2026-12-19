/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MengerProduct
public import TopologyByExample.Theorems.TinyBundle002
public import Mathlib.MeasureTheory.Constructions.BorelSpace.Basic
import TopologyByExample.Theorems.CpFanIndexed
import TopologyByExample.Theorems.OmegaLindelofPowers
import all TopologyByExample.Theorems.CoverGames

/-!
# Borel ω-selection on images and countable unions

A single Borel map to a countable power of the two-point space records
the membership tests for any sequence of countable Borel ω-covers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace
open scoped MeasureTheory

namespace TopologyByExample.SelectionPrinciples

open CoverGames

/-- The countable ω-covers by Borel sets. -/
@[expose] def borelOmegaCovers (X : Type*) [TopologicalSpace X] : Set (Set (Set X)) :=
  {U | IsOmegaCover U ∧ U.Countable ∧ ∀ u ∈ U, MeasurableSet[borel X] u}

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

omit [TopologicalSpace X] in
private theorem mk_omega {U : Set (Set X)} (hn : univ ∉ U)
    (hc : ∀ s : Set X, s.Finite → ∃ u ∈ U, s ⊆ u) : IsOmegaCover U := by
  obtain ⟨u, hu, _⟩ := hc ∅ finite_empty
  refine ⟨⟨⟨u, hu⟩, fun x ↦ ?_, hn⟩, fun F ↦ hc _ F.finite_toSet⟩
  obtain ⟨v, hv, hs⟩ := hc {x} (finite_singleton x)
  exact ⟨v, hv, hs (mem_singleton x)⟩

/-- Finite selection from countable Borel ω-covers makes second-countable
Borel images ω-Menger. -/
theorem SFinite.omega_of_borel_surjective
    (h : SFinite (borelOmegaCovers X) (borelOmegaCovers X))
    [SecondCountableTopology Y] {f : X → Y}
    (hf : Measurable[borel X, borel Y] f) (hs : Function.Surjective f) :
    Wins .omega .fin .sequence Y := by
  classical
  apply Wins.of_selections
  intro U hu
  have hl : CountableSubcover .omega Y :=
    countableSubcover_omega_iff_lindelof_fin.mpr fun _ ↦ inferInstance
  choose V hv ht hc using fun n ↦ hl.out _ (hu n)
  have hb (n : ℕ) : preimage f '' V n ∈ borelOmegaCovers X := by
    refine ⟨mk_omega ?_ ?_, (ht n).image _, ?_⟩
    · rintro ⟨v, hV, he⟩
      have he' : v = univ := by
        rw [← hs.image_preimage v, he, image_univ, hs.range_eq]
      exact (hu n).2.2.1 (by nofun) (he' ▸ hv n hV)
    · intro s hS
      obtain ⟨v, hV, hvs⟩ := hc n _ (hS.image f)
      exact ⟨_, mem_image_of_mem _ hV, image_subset_iff.mp hvs⟩
    rintro _ ⟨v, hV, rfl⟩
    exact hf (MeasurableSpace.GenerateMeasurable.basic _ ((hu n).2.1 _ (hv n hV)))
  obtain ⟨F, hF, hw⟩ := h _ hb
  refine ⟨fun n ↦ image f '' (F n : Set (Set X)), fun n ↦
    ⟨?_, (F n).finite_toSet.image _⟩, fun s hS ↦ ?_⟩
  · rintro _ ⟨u, hU, rfl⟩
    obtain ⟨v, hV, rfl⟩ := hF n hU
    rw [hs.image_preimage]
    exact hv n hV
  change s.Finite at hS
  let g := Function.surjInv hs
  have hfin := hS.image g
  obtain ⟨u, hu', hsu⟩ := hw.1.finite_subset hfin.toFinset
  rw [hfin.coe_toFinset] at hsu
  obtain ⟨n, hn⟩ := mem_iUnion.mp hu'
  exact ⟨_, mem_iUnion.mpr ⟨n, mem_image_of_mem _ hn⟩, fun y hy ↦
    ⟨g y, hsu (mem_image_of_mem g hy), Function.surjInv_eq hs y⟩⟩

/-- Borel ω-selection can be tested on the images of Borel maps to one
countable power of the two-point space. -/
theorem sFinite_borelOmega_iff :
    SFinite (borelOmegaCovers X) (borelOmegaCovers X) ↔
      ∀ f : X → (ℕ × ℕ → Bool), Measurable[borel X, borel _] f →
        Wins .omega .fin .sequence (range f) := by
  classical
  let _ : MeasurableSpace X := borel X
  constructor
  · intro h f hf
    apply h.omega_of_borel_surjective (f := rangeFactorization f) _ rangeFactorization_surjective
    rw [← BorelSpace.measurable_eq (α := ℕ × ℕ → Bool)] at hf
    rw [← BorelSpace.measurable_eq (α := range f)]
    exact hf.subtype_mk
  intro h U hu
  choose V hv using fun n ↦ (hu n).2.1.exists_eq_range (hu n).1.nonempty
  have hV (n i : ℕ) : V n i ∈ U n := by rw [hv]; exact mem_range_self i
  let f (x : X) (p : ℕ × ℕ) : Bool := if x ∈ V p.1 p.2 then true else false
  have hf : Measurable[borel X, borel _] f := by
    rw [← BorelSpace.measurable_eq (α := ℕ × ℕ → Bool)]
    exact Measurable.of_eval (f := f) fun (p : ℕ × ℕ) ↦
      Measurable.ite ((hu p.1).2.2 _ (hV p.1 p.2)) measurable_const measurable_const
  let W (n i : ℕ) := {y : range f | y.val (n, i) = true}
  have hw (n i : ℕ) : IsOpen (W n i) := by
    have ho : Continuous (fun y : range f ↦ y.val (n, i)) :=
      (continuous_apply (n, i)).comp continuous_subtypeVal
    exact (isOpen_discrete ({true} : Set Bool)).preimage ho
  have hm (n i : ℕ) (x : X) : rangeFactorization f x ∈ W n i ↔ x ∈ V n i := by
    change f x (n, i) = true ↔ _
    simp [f]
  have hc (n : ℕ) (s : Set (range f)) (hs : s.Finite) : ∃ i, s ⊆ W n i := by
    let g := Function.surjInv (rangeFactorization_surjective (f := f))
    have hfin := hs.image g
    obtain ⟨u, hU, hsu⟩ := (hu n).1.finite_subset hfin.toFinset
    rw [hv n] at hU
    rw [hfin.coe_toFinset] at hsu
    obtain ⟨i, rfl⟩ := hU
    refine ⟨i, fun y hy ↦ ?_⟩
    have hx := (hm n i (g y)).mpr (hsu (mem_image_of_mem g hy))
    rwa [show rangeFactorization f (g y) = y from Function.surjInv_eq _ y] at hx
  obtain ⟨I, hi, hI⟩ := (h f hf).select_omega_indexed W hw hc
  change ∀ n, (I n).Finite at hi
  let F (n : ℕ) := ((hi n).image (V n)).toFinset
  have hF (n : ℕ) : (F n : Set (Set X)) ⊆ U n := by
    simp only [F, Finite.coe_toFinset]
    exact image_subset_iff.mpr fun i _ ↦ hV n i
  refine ⟨F, hF, mk_omega ?_ ?_, countable_iUnion fun n ↦ (F n).countable_toSet, ?_⟩
  · intro he
    obtain ⟨n, hn⟩ := mem_iUnion.mp he
    exact (hu n).1.not_univ (hF n hn)
  · intro s hs
    obtain ⟨n, i, hi', hsub⟩ := hI _ (hs.image (rangeFactorization f))
    refine ⟨_, mem_iUnion.mpr ⟨n, ?_⟩,
      fun x hx ↦ (hm n i x).mp (hsub (mem_image_of_mem _ hx))⟩
    exact ((hi n).image (V n)).mem_toFinset.mpr (mem_image_of_mem _ hi')
  intro u hu'
  obtain ⟨n, hn⟩ := mem_iUnion.mp hu'
  exact (hu n).2.2 _ (hF n hn)

end TopologyByExample.SelectionPrinciples

namespace TopologyByExample.CoverGames.MengerProductive

open SelectionPrinciples

variable {X : Type} [TopologicalSpace X]

/-- Menger productivity implies countable additivity of finite selection
from countable Borel ω-covers. -/
theorem borelOmega_iUnion (hp : MengerProductive) {ι : Type*} [Countable ι] (A : ι → Set X)
    (h : ∀ i, SFinite (borelOmegaCovers (A i)) (borelOmegaCovers (A i))) :
    SFinite (borelOmegaCovers ↥(⋃ i, A i)) (borelOmegaCovers ↥(⋃ i, A i)) := by
  refine sFinite_borelOmega_iff.mpr fun f hf ↦ ?_
  let g (i : ι) := f ∘ inclusion (subset_iUnion A i)
  have he : range f = ⋃ i, range (g i) := by
    apply Subset.antisymm
    · rintro _ ⟨x, rfl⟩
      obtain ⟨i, hi⟩ := mem_iUnion.mp x.property
      exact mem_iUnion.mpr ⟨i, ⟨x.val, hi⟩, rfl⟩
    exact iUnion_subset fun i ↦ range_comp_subset_range _ _
  rw [he]
  exact hp.omega_iUnion _ fun i ↦ hp.omega_iff.mp
    (sFinite_borelOmega_iff.mp (h i) (g i) (hf.comp (continuous_inclusion _).borel_measurable))

/-- In particular finite Borel ω-selection is additive under Menger productivity. -/
theorem borelOmega_union (hp : MengerProductive) {A B : Set X}
    (ha : SFinite (borelOmegaCovers A) (borelOmegaCovers A))
    (hb : SFinite (borelOmegaCovers B) (borelOmegaCovers B)) :
    SFinite (borelOmegaCovers ↥(A ∪ B)) (borelOmegaCovers ↥(A ∪ B)) := by
  let C (i : Bool) := if i then A else B
  have he : A ∪ B = ⋃ i, C i := by
    ext x
    simp [C, Bool.exists_bool, or_comm]
  rw [he]
  apply hp.borelOmega_iUnion
  rintro (_ | _)
  · exact hb
  exact ha

end TopologyByExample.CoverGames.MengerProductive
