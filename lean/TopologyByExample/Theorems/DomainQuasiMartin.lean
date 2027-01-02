/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainQuasiCompactOpen
public import TopologyByExample.Theorems.DomainQuasiMAPredecessors
import TopologyByExample.Theorems.FirstCountableScottSobriety
import TopologyByExample.Theorems.SparseTwin047
import TopologyByExample.Theorems.SparseTwin051
import TopologyByExample.Theorems.DomainTheoryCore

/-!
# Convergent play from countable approximations on families of size ℵ₁

A local countable basis along a subset reflects to families indexed by
the first uncountable ordinal. Apply this to the minimal points of compact
sets of countable outer character. It suffices to approximate any such
family from below by countably many points in each open neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology Set Filter TopologicalSpace

namespace TopologyByExample.QuasiMartin

variable {X : Type*} [TopologicalSpace X]

/-- A compact neighbourhood may be chosen with a countable family
of open sets refining every neighbourhood of the compact set. -/
theorem compact_neighbourhood [LocallyCompactSpace X] [WellFilteredSpace X]
    {U : Set X} (ho : IsOpen U) {x : X} (hx : x ∈ U) :
    ∃ K : Set X, K ∈ 𝓝 x ∧ IsCompact K ∧ K ⊆ U ∧ ∃ V : ℕ → Set X,
      (∀ n, IsOpen (V n) ∧ K ⊆ V n) ∧
      ∀ W : Set X, IsOpen W → K ⊆ W → ∃ n, V n ⊆ W := by
  obtain ⟨P, hp, hxP, hpu⟩ := exists_compact_subset ho hx
  let D := {V : Set X // IsOpen V ∧ P ⊆ V}
  have step (V : D) : ∃ L : Set X,
      IsCompact L ∧ IsSaturated L ∧ P ⊆ interior L ∧ L ⊆ V.val := by
    obtain ⟨A, ha, hpa, hav⟩ := exists_compact_between hp V.property.1 V.property.2
    exact ⟨saturation A, IsCompact.saturation ha, isSaturated_saturation _,
      hpa.trans (interior_mono (subset_saturation _)), fun _ hy ↦ hy _ ⟨V.property.1, hav⟩⟩
  choose L hl hsat hsub hle using step
  let B : ℕ → D := Nat.rec ⟨U, ho, hpu⟩ fun _ V ↦ ⟨interior (L V), isOpen_interior, hsub V⟩
  let C := L ∘ B
  have anti : Antitone C := antitone_nat_of_succ_le fun n ↦
    (hle (B (n + 1))).trans (show interior (C n) ⊆ C n from interior_subset)
  have hd : DirectedOn (· ⊇ ·) (range C) := by
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩
    exact ⟨_, mem_range_self (max i j), anti (le_max_left _ _), anti (le_max_right _ _)⟩
  have hc : ∀ A ∈ range C, IsCompact A ∧ IsSaturated A :=
    forall_mem_range.mpr fun n ↦ ⟨hl (B n), hsat _⟩
  have hk := (isCompact_and_isSaturated_sInter_of_wellFiltered
    (range_nonempty C) hd hc).1
  have hkB (n : ℕ) : ⋂₀ range C ⊆ (B n).val :=
    (sInter_subset_of_mem (mem_range_self n)).trans (hle (B n))
  refine ⟨_, mem_of_superset (mem_interior_iff_mem_nhds.mp hxP) ?_, hk, hkB 0,
    fun n ↦ (B n).val, fun n ↦ ⟨(B n).property.1, hkB n⟩, fun W hw hkw ↦ ?_⟩
  · exact subset_sInter fun A ha ↦ by
      obtain ⟨n, rfl⟩ := ha
      exact (hsub (B n)).trans interior_subset
  · obtain ⟨_, ⟨n, rfl⟩, hn⟩ := WellFilteredSpace.exists_subset_of_sInter_subset _
      (range_nonempty C) hd hc W hw hkw
    exact ⟨n + 1, interior_subset.trans hn⟩

variable [FirstCountableTopology X]

/-- If every family of ℵ₁ points in a subset has a countable family of
ambient local bases, then a single countable family works on the subset. -/
theorem reflect_bases (S : Set X)
    (h : ∀ a : OmegaOne → X, (∀ i, a i ∈ S) → ∃ T : Set (Set X), T.Countable ∧
      ∀ i, ∀ U ∈ 𝓝 (a i), ∃ V ∈ T, V ∈ 𝓝 (a i) ∧ V ⊆ U) :
    ∃ T : Set (Set X), T.Countable ∧ ∀ x ∈ S, ∀ U ∈ 𝓝 x, ∃ V ∈ T, V ∈ 𝓝 x ∧ V ⊆ U := by
  classical
  obtain ⟨B, ho, hm, -, hb⟩ :=
    FirstCountableWellFilteredSober.exists_open_antitone_basis (X := X)
  by_contra! hn
  have pick (i : OmegaOne) (t : ∀ j, j < i → X × Set X) :
      ∃ p : X × Set X, p.1 ∈ S ∧ p.2 ∈ 𝓝 p.1 ∧
        ∀ j (hj : j < i) (n : ℕ), p.1 ∈ B (t j hj).1 n → ¬ B (t j hj).1 n ⊆ p.2 := by
    have : Countable (Iio i) := (OmegaOne.countable_Iio i).to_subtype
    let C (j : Iio i) := B (t j.val j.property).1
    obtain ⟨x, hx, U, hu, hU⟩ := hn (⋃ j : Iio i, range (C j))
      (countable_iUnion fun j ↦ countable_range _)
    exact ⟨(x, U), hx, hu, fun j hj n hxn ↦
      hU _ (mem_iUnion.mpr ⟨⟨j, hj⟩, mem_range_self n⟩) ((ho _ _).mem_nhds hxn)⟩
  choose f hf hu hmiss using pick
  let p := wellFounded_lt.fix (C := fun _ ↦ X × Set X) f
  have hp (i : OmegaOne) : p i = f i (fun j _ ↦ p j) := wellFounded_lt.fix_eq f i
  obtain ⟨T, ht, hbase⟩ := h (fun i ↦ (p i).1) (fun i ↦ by rw [hp i]; exact hf _ _)
  have colours (i : OmegaOne) :
      ∃ c : T × T, (p i).1 ∈ c.1.val ∧ c.2.val ⊆ (p i).2 ∧
        ∃ n, c.1.val ⊆ B (p i).1 n ∧ B (p i).1 n ⊆ c.2.val := by
    obtain ⟨V, hv, hv', hs⟩ := hbase i (p i).2 (by rw [hp i]; exact hu _ _)
    obtain ⟨n, hn⟩ := hb _ _ hv'
    obtain ⟨W, hw, hw', hs'⟩ := hbase i _ ((ho _ n).mem_nhds (hm _ _))
    exact ⟨(⟨W, hw⟩, ⟨V, hv⟩), mem_of_mem_nhds hw', hs, n, hs', hn⟩
  choose c hc hsub ht' using colours
  have distinct {i j : OmegaOne} (hij : i < j) (he : c i = c j) : False := by
    obtain ⟨n, hn, hs⟩ := ht' i
    rw [he] at hn hs
    have hnot : (p j).1 ∈ B (p i).1 n → ¬ B (p i).1 n ⊆ (p j).2 := by
      rw [hp j]
      exact hmiss j (fun k _ ↦ p k) i hij n
    exact hnot (hn (hc j)) (hs.trans (hsub j))
  have hinj : Function.Injective c := by
    intro i j he
    exact le_antisymm (le_of_not_gt fun hj ↦ distinct hj he.symm)
      (le_of_not_gt fun hi ↦ distinct hi he)
  have : Countable T := ht.to_subtype
  exact not_countable_univ (α := OmegaOne)
    (countable_of_injective_of_countable_image hinj.injOn (to_countable _))

/-- To obtain ambient bases at the minimal points of a compact set of
countable outer character, it suffices to cover any family of ℵ₁ points
from below in each open neighbourhood by a countable set. -/
theorem minimal_bases {K : Set X} (V : ℕ → Set X)
    (hv : ∀ n, IsOpen (V n) ∧ K ⊆ V n)
    (hb : ∀ W : Set X, IsOpen W → K ⊆ W → ∃ n, V n ⊆ W)
    (hp : ∀ U : Set X, IsOpen U → K ⊆ U → ∀ a : OmegaOne → X, (∀ i, a i ∈ K) →
      ∃ C : Set X, C.Countable ∧ C ⊆ U ∧ ∀ i, a i ∈ saturation C) :
    ∃ T : Set (Set X), T.Countable ∧ ∀ x ∈ K, (∀ y ∈ K, SpecLE y x → y = x) →
      ∀ U ∈ 𝓝 x, ∃ W ∈ T, W ∈ 𝓝 x ∧ W ⊆ U := by
  let M := {x ∈ K | ∀ y ∈ K, SpecLE y x → y = x}
  suffices ∃ T : Set (Set X), T.Countable ∧
      ∀ x ∈ M, ∀ U ∈ 𝓝 x, ∃ W ∈ T, W ∈ 𝓝 x ∧ W ⊆ U by
    obtain ⟨T, ht, h⟩ := this
    exact ⟨T, ht, fun x hx hmin ↦ h x ⟨hx, hmin⟩⟩
  apply reflect_bases
  intro a ha
  choose C hc hs hsup using fun n ↦ hp _ (hv n).1 (hv n).2 a (fun i ↦ (ha i).1)
  let D := ⋃ n, C n
  have : Countable D := (countable_iUnion hc).to_subtype
  obtain ⟨B, ho, hm, -, hbase⟩ :=
    FirstCountableWellFilteredSober.exists_open_antitone_basis (X := X)
  refine ⟨⋃ d : D, range (B d.val), countable_iUnion fun d ↦ countable_range _,
    fun i U hu ↦ ?_⟩
  let W := interior U ∪ (closure {a i})ᶜ
  have hkw : K ⊆ W := by
    intro x hx
    by_cases h : SpecLE x (a i)
    · exact .inl ((ha i).2 x hx h ▸ mem_interior_iff_mem_nhds.mpr hu)
    exact .inr h
  obtain ⟨n, hn⟩ := hb W (isOpen_interior.union isClosed_closure.isOpen_compl) hkw
  obtain ⟨d, hd, hda⟩ := mem_saturation_iff.mp (hsup n i)
  have hdU : d ∈ interior U := (hn (hs n hd)).resolve_right fun h ↦ h hda
  obtain ⟨m, hm'⟩ := hbase d U (mem_interior_iff_mem_nhds.mp hdU)
  exact ⟨B d m, mem_iUnion.mpr ⟨⟨d, mem_iUnion.mpr ⟨n, hd⟩⟩, mem_range_self _⟩,
    (specLE_iff_specializes.mp hda) ((ho d m).mem_nhds (hm d m)), hm'⟩

/-- A countable cover from below on families of size ℵ₁ suffices for
a convergent strategy in a first-countable locally compact sober space. -/
theorem convergent_of_countable_predecessors [LocallyCompactSpace X] [SoberSpace X]
    (hp : ∀ {K U : Set X}, IsCompact K → IsOpen U → K ⊆ U →
      ∀ a : OmegaOne → X, (∀ i, a i ∈ K) →
        ∃ C : Set X, C.Countable ∧ C ⊆ U ∧ ∀ i, a i ∈ saturation C) :
    ConvergentlyStronglyChoquetSpace X := by
  have : WellFilteredSpace X := wellFilteredSpace_of_soberSpace
  apply ConvergentlyStronglyChoquetSpace.of_countable_tests
  intro U ho x hx
  obtain ⟨K, hxk, hk, hs, V, hv, hb⟩ := compact_neighbourhood ho hx
  obtain ⟨T, ht, hbase⟩ := minimal_bases V hv hb (fun _ ↦ hp hk)
  have hmin (y) (hy : y ∈ K) := SecondScott.exists_minimal_below hk hy
  obtain ⟨d, hd, -, hm⟩ := hmin x (mem_of_mem_nhds hxk)
  obtain ⟨A, hA, -⟩ := hbase d hd hm _ univ_mem
  obtain ⟨t, he⟩ := ht.exists_eq_range ⟨A, hA⟩
  refine ⟨K, hxk, hk, t, fun y hy ↦ ?_⟩
  obtain ⟨f, hf, hfy, hmf⟩ := hmin y hy
  refine ⟨f, hs hf, fun W hw ↦ ?_⟩
  obtain ⟨B, hB, hB', hBW⟩ := hbase f hf hmf W hw
  obtain ⟨n, rfl⟩ := (show B ∈ range t from he ▸ hB)
  exact ⟨n, (specLE_iff_specializes.mp hfy) hB', hBW⟩

variable [LocallyCompactSpace X] [ScottTopologySpace X]

/-- Under Martin's axiom at ℵ₁, a first-countable locally compact
sober space equipped with its Scott topology admits convergent play. -/
theorem convergentlyStronglyChoquet [SoberSpace X]
    (hma : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    ConvergentlyStronglyChoquetSpace X :=
  convergent_of_countable_predecessors fun hk ho hs ↦ countable_predecessors hma hk ho hs

/-- In the first-countable locally compact Scott setting the d-space
condition already gives sobriety. -/
theorem convergentlyStronglyChoquet_of_dSpace [DSpace X]
    (hma : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    ConvergentlyStronglyChoquetSpace X := by
  have := FirstCountableScott.soberSpace (X := X)
  exact convergentlyStronglyChoquet hma

end TopologyByExample.QuasiMartin
