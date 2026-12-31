/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.MetricSpace.Polish
public import TopologyByExample.OpenProblems.QagtPartQ3

/-!
# A dichotomy for continuously parametrized neighborhoods

Remove every basic open set of parameters on which the neighborhoods
have a countable refinement outside the prescribed class. If a closed
remainder survives, the intersections on its basic open sets belong to
the class. Baire category on the remainder shows that these intersections
catch the tails of all convergent sequences.

Compare Hrušák and Shibakov, *Invariant Ideal Axiom and Definable Topology*,
Theorem 11. The continuous parametrization allows the Baire argument in ZFC.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.AnalyticGroups

variable {X : Type} [TopologicalSpace X]

/-- A countable family in the class catches tails of all sequences converging to `x`. -/
def Captures (x : X) (C : Set X → Prop) : Prop :=
  ∃ P : ℕ → Set X, (∀ i, C (P i)) ∧
    ∀ s : ℕ → X, Tendsto s atTop (𝓝 x) → ∃ i, ∀ᶠ n in atTop, s n ∈ P i

/-- A countable local π-network made up of sets outside the class. -/
def Network (x : X) (C : Set X → Prop) : Prop :=
  ∃ P : ℕ → Set X, (∀ i, ¬ C (P i)) ∧ ∀ V ∈ 𝓝 x, ∃ i, P i ⊆ V

/-- The two alternatives are required for each class of sets. -/
def Dichotomy (x : X) : Prop := ∀ C : Set X → Prop, Captures x C ∨ Network x C

namespace Codes

variable {Y : Type} [TopologicalSpace Y] {U : Y → Set X} {C : Set X → Prop}

/-- Countably many sets outside `C` refine the neighborhoods with parameters in `A`. -/
def Small (U : Y → Set X) (C : Set X → Prop) (A : Set Y) : Prop :=
  ∃ R : Set (Set X), R.Countable ∧ (∀ r ∈ R, ¬ C r) ∧ ∀ y ∈ A, ∃ r ∈ R, r ⊆ U y

omit [TopologicalSpace X] in
private theorem small_open [SecondCountableTopology Y] (U : Y → Set X) (C : Set X → Prop) :
    ∃ A : Set Y, IsOpen A ∧ Small U C A ∧
      ∀ B : Set Y, IsOpen B → Small U C B → B ⊆ A := by
  classical
  let D := {B ∈ countableBasis Y | Small U C B}
  have hc : D.Countable := (countable_countableBasis Y).mono fun _ h ↦ h.1
  choose! R hr hp ht using fun B (h : B ∈ D) ↦ h.2
  refine ⟨⋃₀ D, isOpen_sUnion fun B h ↦ isOpen_of_mem_countableBasis h.1,
    ⟨⋃ B ∈ D, R B, hc.biUnion hr, ?_, ?_⟩, ?_⟩
  · intro r h
    obtain ⟨B, hb, hr⟩ := mem_iUnion₂.mp h
    exact hp B hb r hr
  · rintro y ⟨B, hb, hy⟩
    obtain ⟨r, h, hs⟩ := ht B hb y hy
    exact ⟨r, mem_biUnion hb h, hs⟩
  · rintro B ho ⟨R, hr, hp, ht⟩ y hy
    obtain ⟨V, hv, hy, hs⟩ := (isBasis_countableBasis Y).exists_subset_of_mem_open hy ho
    exact mem_sUnion.mpr ⟨V, ⟨hv, R, hr, hp, fun z hz ↦ ht z (hs hz)⟩, hy⟩

private theorem capture_on [PolishSpace Y] [Nonempty Y] {x : X}
    (ht : ∀ y, U y ∈ 𝓝 x) (hc : ∀ z, IsClosed {y | z ∈ U y})
    (hp : ∀ B : Set Y, IsOpen B → B.Nonempty → C {z | ∀ y ∈ B, z ∈ U y}) :
    Captures x C := by
  obtain ⟨y⟩ : Nonempty Y := inferInstance
  obtain ⟨B, hb, -, -⟩ := (isBasis_countableBasis Y).exists_subset_of_mem_open
    (mem_univ y) isOpen_univ
  obtain ⟨F, hf⟩ := (countable_countableBasis Y).exists_eq_range ⟨B, hb⟩
  have hF (i : ℕ) : F i ∈ countableBasis Y := hf.symm ▸ mem_range_self i
  refine ⟨fun i ↦ {z | ∀ y ∈ F i, z ∈ U y},
    fun i ↦ hp _ (isOpen_of_mem_countableBasis (hF i))
      (nonempty_of_mem_countableBasis (hF i)), fun s hs ↦ ?_⟩
  let A (n : ℕ) := ⋂ m ≥ n, {y | s m ∈ U y}
  have ha (n) : IsClosed (A n) := isClosed_iInter fun m ↦ isClosed_iInter fun _ ↦ hc (s m)
  have hu : ⋃ n, A n = univ := by
    refine eq_univ_of_forall fun v ↦ ?_
    obtain ⟨n, hn⟩ := eventually_atTop.1 (hs.eventually (ht v))
    exact mem_iUnion.mpr ⟨n, mem_iInter₂.mpr hn⟩
  obtain ⟨n, v, hv⟩ := nonempty_interior_of_iUnion_of_closed ha hu
  obtain ⟨B, hb, -, hsub⟩ := (isBasis_countableBasis Y).exists_subset_of_mem_open hv
    isOpen_interior
  rw [hf] at hb
  obtain ⟨i, rfl⟩ := hb
  exact ⟨i, (eventually_ge_atTop n).mono fun m hm w hw ↦
    mem_iInter₂.mp (interior_subset (hsub hw)) m hm⟩

/-- Neighborhoods with a Polish parameter and closed membership tests
satisfy the dichotomy. -/
theorem dichotomy [PolishSpace Y] {x : X} (ht : ∀ y, U y ∈ 𝓝 x)
    (hc : ∀ z, IsClosed {y | z ∈ U y}) (hb : ∀ V ∈ 𝓝 x, ∃ y, U y ⊆ V) : Dichotomy x := by
  intro C
  obtain ⟨A, ho, ⟨R, hr, hp, hR⟩, hmax⟩ := small_open U C
  by_cases h : A = univ
  · right
    subst A
    obtain ⟨y, -⟩ := hb univ univ_mem
    obtain ⟨r, h, -⟩ := hR y (mem_univ _)
    obtain ⟨P, rfl⟩ := hr.exists_eq_range ⟨r, h⟩
    refine ⟨P, fun i ↦ hp _ (mem_range_self _), fun V hv ↦ ?_⟩
    obtain ⟨z, hz⟩ := hb V hv
    obtain ⟨_, ⟨i, rfl⟩, hs⟩ := hR z (mem_univ _)
    exact ⟨i, hs.trans hz⟩
  left
  have : Nonempty ↥(Aᶜ : Set Y) := nonempty_coe_sort.mpr (by
    by_contra hn
    exact h (eq_univ_of_forall fun y ↦ Classical.byContradiction fun hy ↦ hn ⟨y, hy⟩))
  have : PolishSpace ↥(Aᶜ : Set Y) := ho.isClosed_compl.polishSpace
  refine capture_on (Y := ↥(Aᶜ : Set Y)) (U := U ∘ Subtype.val)
    (fun y ↦ ht y.val) (fun z ↦ (hc z).preimage continuous_subtypeVal) ?_
  rintro B hob ⟨y, hy⟩
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.mp hob
  by_contra hn
  apply y.property
  apply hmax V hV _ hy
  let T := {z | ∀ w : ↥(Aᶜ : Set Y), w.val ∈ V → z ∈ U w.val}
  refine ⟨insert T R, hr.insert _, forall_mem_insert.mpr ⟨hn, hp⟩, fun z hz ↦ ?_⟩
  by_cases ha : z ∈ A
  · obtain ⟨r, hr, hs⟩ := hR z ha
    exact ⟨r, mem_insert_of_mem T hr, hs⟩
  exact ⟨T, mem_insert _ _, fun _ h ↦ h ⟨z, ha⟩ hz⟩

end Codes

end TopologyByExample.OpenProblems.Resolved.AnalyticGroups
