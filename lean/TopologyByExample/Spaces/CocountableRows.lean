/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.VolterraSpaces
public import TopologyByExample.Theorems.ClosedRetracts
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Analysis.Real.Cardinality
import Mathlib.Tactic.TypeStar

/-!
# The topology of cocountable tails of rows

A nonempty open set contains every sufficiently late row up to countably
many exceptions. Countable sets are closed and the even and odd rows
give two disjoint dense Gδ sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Cardinal

namespace TopologyByExample.CocountableRows

section Large

variable {X : Type*} {f : ℕ → ℝ → X} {U V : Set X}

/-- A set containing all sufficiently late rows outside countably many columns. -/
def Large (f : ℕ → ℝ → X) (U : Set X) : Prop :=
  ∃ n : ℕ, ∃ E : Set ℝ, E.Countable ∧ ∀ i ≥ n, ∀ x ∉ E, f i x ∈ U

/-- The whole space is large. -/
theorem Large.univ : Large f Set.univ :=
  ⟨0, ∅, countable_empty, fun _ _ _ _ ↦ trivial⟩

/-- Largeness passes to supersets. -/
theorem Large.mono (h : Large f U) (hs : U ⊆ V) : Large f V := by
  obtain ⟨n, E, he, h⟩ := h
  exact ⟨n, E, he, fun i hi x hx ↦ hs (h i hi x hx)⟩

/-- Large sets are closed under binary intersections. -/
theorem Large.inter (h : Large f U) (k : Large f V) : Large f (U ∩ V) := by
  obtain ⟨n, E, he, h⟩ := h
  obtain ⟨m, F, hf, k⟩ := k
  exact ⟨max n m, E ∪ F, he.union hf, fun i hi x hx ↦
    ⟨h i ((le_max_left _ _).trans hi) x (fun h ↦ hx (.inl h)),
      k i ((le_max_right _ _).trans hi) x (fun h ↦ hx (.inr h))⟩⟩

/-- Some whole tail of a column belongs to a large set. -/
theorem Large.column (h : Large f U) : ∃ n : ℕ, ∃ x : ℝ, ∀ i ≥ n, f i x ∈ U := by
  obtain ⟨n, E, he, h⟩ := h
  have hx : ∃ x, x ∉ E := by
    by_contra! hn
    exact not_countable_univ (he.mono fun x _ ↦ hn x)
  obtain ⟨x, hx⟩ := hx
  exact ⟨n, x, fun i hi ↦ h i hi x hx⟩

/-- Complements of countable sets are large when rows have distinct labels. -/
theorem Large.compl_of_countable (g : X → ℝ) (hg : ∀ n x, g (f n x) = x) (hu : U.Countable) :
    Large f Uᶜ := by
  refine ⟨0, _, hu.image g, fun n _ x hx h ↦ ?_⟩
  exact hx ⟨_, h, hg n x⟩

end Large

/-- One copy of the continuum in each row. -/
structure Space where
  /-- The row number. -/
  row : ℕ
  /-- The column label. -/
  label : ℝ

open Space

instance : Nontrivial Space := ⟨mk 0 0, mk 1 0, by simp⟩

instance : TopologicalSpace Space where
  IsOpen U := U.Nonempty → Large mk U
  isOpen_univ _ := .univ
  isOpen_inter _ _ hu hv h := (hu (h.mono inter_subset_left)).inter (hv (h.mono inter_subset_right))
  isOpen_sUnion S hs := by
    rintro ⟨x, U, hu, hx⟩
    exact (hs _ hu ⟨x, hx⟩).mono (subset_sUnion_of_mem hu)

/-- The whole space has cardinality continuum. -/
theorem cardinality : #Space = 𝔠 := by
  let e : Space ≃ ℕ × ℝ := ⟨fun z ↦ (z.row, z.label), fun p ↦ mk p.1 p.2,
    fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [mk_congr e, mk_prod, lift_id, lift_id, mk_nat, mk_real, aleph0_mul_continuum]

/-- Nonempty open sets intersect in a large set. -/
theorem hyperconnected : PreirreducibleSpace Space where
  isPreirreducible_univ _ _ hu hv hn hm := by
    obtain ⟨n, x, hx⟩ := ((hu (hn.mono inter_subset_right)).inter
      (hv (hm.mono inter_subset_right))).column
    exact ⟨_, trivial, hx n le_rfl⟩

/-- Each countable set is closed. -/
theorem countableSetsClosed : CountableSetsClosed Space := by
  refine ⟨fun A ha ↦ isOpen_compl_iff.mp ?_⟩
  exact fun _ ↦ Large.compl_of_countable label (fun _ _ ↦ rfl) ha

/-- Every nowhere dense set is closed. -/
theorem nodec : NodecSpace Space := by
  intro A ha
  rw [← isOpen_compl_iff]
  have hd : Dense (closure A)ᶜ := interior_eq_empty_iff_dense_compl.mp ha
  exact fun _ ↦ ((show IsOpen (closure A)ᶜ from isClosed_closure.isOpen_compl) hd.nonempty).mono
    (compl_subset_compl.mpr subset_closure)

private theorem open_avoid (i : ℕ) : IsOpen {z : Space | z.row ≠ i} := by
  refine fun _ ↦ ⟨i + 1, ∅, countable_empty, fun j hj x _ ↦ ?_⟩
  exact Nat.ne_of_gt hj

/-- A row is closed discrete of cardinality continuum. -/
theorem closedDiscreteContinuum :
    ∃ s : Set Space, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  let s := {z : Space | z.row = 0}
  refine ⟨s, isOpen_compl_iff.mp (open_avoid 0), ?_, ?_⟩
  · refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
      ⟨insert x sᶜ, fun _ ↦ (open_avoid 0 (show sᶜ.Nonempty from
        ⟨mk 1 0, by decide⟩)).mono (subset_insert _ _), ?_⟩
    ext y
    simp only [mem_inter_iff, mem_insert_iff, mem_compl_iff, mem_singleton_iff]
    grind
  rw [← mk_real]
  exact mk_le_of_injective (f := fun x : ℝ ↦ (⟨mk 0 x, rfl⟩ : s))
    fun _ _ h ↦ congrArg (fun z : s ↦ z.val.label) h

/-- Even and odd rows give disjoint dense Gδ sets. -/
theorem not_weaklyVolterra : ¬ WeaklyVolterraSpace Space := by
  let A (k : ℕ) := ⋂ i : ℕ, {z : Space | z.row ≠ 2 * i + k}
  have hg (k : ℕ) : IsGδ (A k) := IsGδ.iInter_of_isOpen fun _ ↦ open_avoid _
  have hd (k : ℕ) (hk : k ≤ 1) : Dense (A k) := by
    refine dense_iff_inter_open.mpr fun U hu hn ↦ ?_
    obtain ⟨n, x, hx⟩ := (hu hn).column
    refine ⟨_, hx (2 * n + 1 - k) (by omega), mem_iInter.mpr fun i ↦ ?_⟩
    change 2 * n + 1 - k ≠ 2 * i + k
    omega
  intro h
  obtain ⟨z, h₀, h₁⟩ := h _ _ (hd 0 (by decide)) (hg 0) (hd 1 (by decide)) (hg 1)
  have he : z.row ≠ 2 * (z.row / 2) + 0 := mem_iInter.mp h₀ (z.row / 2)
  have ho : z.row ≠ 2 * (z.row / 2) + 1 := mem_iInter.mp h₁ (z.row / 2)
  omega

end TopologyByExample.CocountableRows
