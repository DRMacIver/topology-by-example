/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryProperties
public import Mathlib.Topology.Spectral.Prespectral
public import Mathlib.Topology.QuasiSeparated
public import Mathlib.Basic.Countable.Basic
import Mathlib.Tactic.TypeStar

/-!
# Chains with incidence prescribed by a space of tests

Each chain converges to its tip. Neighbourhoods of the foot contain the tip, hence a
tail of the chain and an associated open set of tests. A common root lies below every
point except the feet. Finite binary words provide one choice of tests.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.ScottIncidence

/-- Finite binary words. -/
abbrev Word := Σ n : ℕ, Fin n → Bool

/-- The initial segment of length `n`. -/
def initial (i : ℕ → Bool) (n : ℕ) : Word := ⟨n, fun k ↦ i k⟩

/-- Distinct branches share only finitely many initial segments. -/
theorem finite_shared {i j : ℕ → Bool} (h : i ≠ j) :
    (range (initial i) ∩ range (initial j)).Finite := by
  obtain ⟨k, hk⟩ := Function.ne_iff.mp h
  refine ((finite_Iic k).image (initial i)).subset ?_
  rintro _ ⟨⟨n, rfl⟩, m, he⟩
  have hm : m = n := congrArg Sigma.fst he
  subst m
  refine ⟨n, mem_Iic.mpr (le_of_not_gt fun hn ↦ hk ?_), rfl⟩
  have e : (fun a : Fin n ↦ j a) = (fun a : Fin n ↦ i a) := eq_of_heq (Sigma.mk.inj he).2
  exact congrFun e.symm ⟨k, hn⟩

/-- Incidence between branches and tests. Each test avoids the tails at some common level. -/
structure Pattern (I T : Type) [TopologicalSpace T] where
  /-- Tests above a given level of the specified branch. -/
  tail : I → ℕ → Set T
  /-- Moving up a branch can only discard tests. -/
  antitone : ∀ i, Antitone (tail i)
  /-- Each tail of tests is open. -/
  isOpen : ∀ i n, IsOpen (tail i n)
  /-- Every test misses every branch at some level. -/
  bounded : ∀ t : T, ∃ n : ℕ, ∀ i, t ∉ tail i n

variable {I T : Type} [TopologicalSpace T]

/-- A common root, a foot and an increasing chain below each tip, and a space of tests. -/
inductive Point (P : Pattern I T)
  | root
  | foot (i : I)
  | step (i : I) (n : ℕ)
  | tip (i : I)
  | test (t : T)

open Point

namespace Pattern

variable (P : Pattern I T)

instance : Nonempty (Point P) := ⟨root⟩

instance [Nonempty I] : Nontrivial (Point P) :=
  ⟨root, foot (Classical.arbitrary I), by simp⟩

/-- The least open neighbourhood of the root. -/
def core : Set (Point P) := {x | ∀ i, x ≠ foot i}

/-- The least open neighbourhood of a point on the chain. -/
def arm (i : I) (n : ℕ) : Set (Point P) := {x | match x with
  | root | foot _ => False
  | step j k => j = i ∧ n ≤ k
  | tip j => j = i
  | test t => t ∈ P.tail i n}

/-- At the foot of a branch a basic neighbourhood also contains a tail of the chain. -/
def branch (i : I) (n : ℕ) : Set (Point P) := insert (foot i) (P.arm i n)

theorem step_mem (i : I) (n : ℕ) : step i n ∈ P.arm i n := And.intro rfl le_rfl

theorem tip_mem (i : I) (n : ℕ) : tip i ∈ P.arm i n := rfl

theorem arm_antitone (i : I) : Antitone (P.arm i) := by
  intro n m h x hx
  cases x with
  | step j k => exact And.intro hx.1 (h.trans hx.2)
  | test t => exact P.antitone i h hx
  | _ => exact hx

theorem arm_subset_core (i : I) (n : ℕ) : P.arm i n ⊆ P.core := by
  rintro _ hx j rfl
  exact hx

instance : TopologicalSpace (Point P) where
  IsOpen U := IsOpen (test ⁻¹' U) ∧ (root ∈ U → P.core ⊆ U) ∧
    (∀ i, foot i ∈ U → tip i ∈ U) ∧ (∀ i, tip i ∈ U → ∃ n, step i n ∈ U) ∧
    (∀ i n, step i n ∈ U → P.arm i n ⊆ U)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ subset_univ _, fun _ _ ↦ trivial,
    fun _ _ ↦ ⟨0, trivial⟩, fun _ _ _ ↦ subset_univ _⟩
  isOpen_inter U V hu hv := by
    refine ⟨hu.1.inter hv.1, fun h ↦ subset_inter (hu.2.1 h.1) (hv.2.1 h.2),
      fun i h ↦ ⟨hu.2.2.1 i h.1, hv.2.2.1 i h.2⟩, fun i h ↦ ?_,
      fun i n h ↦ subset_inter (hu.2.2.2.2 i n h.1) (hv.2.2.2.2 i n h.2)⟩
    obtain ⟨n, hn⟩ := hu.2.2.2.1 i h.1
    obtain ⟨m, hm⟩ := hv.2.2.2.1 i h.2
    exact ⟨max n m, hu.2.2.2.2 i n hn (And.intro rfl (le_max_left _ _)),
      hv.2.2.2.2 i m hm (And.intro rfl (le_max_right _ _))⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun ⟨U, hu, h⟩ ↦ ((hS U hu).2.1 h).trans (subset_sUnion_of_mem hu),
      fun i ⟨U, hu, h⟩ ↦ ⟨U, hu, (hS U hu).2.2.1 i h⟩, fun i ⟨U, hu, h⟩ ↦ ?_,
      fun i n ⟨U, hu, h⟩ ↦ ((hS U hu).2.2.2.2 i n h).trans (subset_sUnion_of_mem hu)⟩
    · rw [sUnion_eq_biUnion, preimage_iUnion]
      exact isOpen_iUnion fun U ↦ by
        rw [preimage_iUnion]
        exact isOpen_iUnion fun hu ↦ (hS U hu).1
    obtain ⟨n, hn⟩ := (hS U hu).2.2.2.1 i h
    exact ⟨n, U, hu, hn⟩

theorem open_core : IsOpen P.core := by
  refine ⟨?_, fun _ ↦ Subset.rfl, fun i h ↦ (h i rfl).elim,
    fun i _ ↦ ⟨0, by simp [core]⟩, fun i n _ ↦ P.arm_subset_core i n⟩
  convert isOpen_univ (X := T) using 1
  ext
  simp [core]

theorem open_arm (i : I) (n : ℕ) : IsOpen (P.arm i n) := by
  refine ⟨P.isOpen i n, fun h ↦ False.elim h, fun _ h ↦ False.elim h, ?_, ?_⟩
  · intro j h
    exact ⟨n, And.intro h le_rfl⟩
  intro j m h
  have hji : j = i := h.1
  subst j
  exact P.arm_antitone i h.2

theorem open_branch (i : I) (n : ℕ) : IsOpen (P.branch i n) := by
  have ho := P.open_arm i n
  refine ⟨?_, fun h ↦ by simp [branch, arm] at h, ?_, ?_, ?_⟩
  · convert P.isOpen i n using 1
    ext
    simp [branch, arm]
  · intro j h
    have hj : j = i := by simpa [branch, arm] using h
    exact Or.inr hj
  · rintro j (h | h)
    · cases h
    exact ⟨n, Or.inr (And.intro h le_rfl)⟩
  · rintro j m (h | h)
    · cases h
    exact (ho.2.2.2.2 j m h).trans (subset_insert _ _)

theorem test_openEmbedding : IsOpenEmbedding (test : T → Point P) := by
  refine .of_continuous_injective_isOpenMap ⟨fun _ h ↦ h.1⟩ (fun _ _ h ↦ test.inj h) ?_
  intro U hu
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · rwa [preimage_image_eq _ (fun _ _ h ↦ test.inj h)]
  all_goals simp

theorem branch_subset {U : Set (Point P)} (ho : IsOpen U) (i : I) (hi : foot i ∈ U) :
    ∃ n, P.branch i n ⊆ U := by
  obtain ⟨n, hn⟩ := ho.2.2.2.1 i (ho.2.2.1 i hi)
  exact ⟨n, insert_subset hi (ho.2.2.2.2 i n hn)⟩

private theorem compact_principal {x : Point P} {V : Set (Point P)}
    (hx : x ∈ V) (h : ∀ U : Set (Point P), IsOpen U → x ∈ U → V ⊆ U) : IsCompact V := by
  refine isCompact_of_finite_subcover fun U ho hc ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc hx)
  exact ⟨{i}, (h _ (ho i) hi).trans (subset_biUnion_of_mem (Finset.mem_singleton_self i))⟩

theorem compact_core : IsCompact P.core :=
  compact_principal P (x := root) (by simp [core]) fun _ ho ↦ ho.2.1

theorem compact_arm (i : I) (n : ℕ) : IsCompact (P.arm i n) :=
  compact_principal P (P.step_mem i n) fun _ ho ↦ ho.2.2.2.2 i n

private inductive Kind (I T : Type) [TopologicalSpace T]
  | base
  | level (i : I) (n : ℕ)
  | foot (i : I) (n : ℕ)
  | check (K : Set T) (_ : IsOpen K) (_ : IsCompact K)

private def region : Kind I T → Set (Point P)
  | .base => P.core
  | .level i n => P.arm i n
  | .foot i n => P.branch i n
  | .check K _ _ => test '' K

private theorem region_open : ∀ k, IsOpen (P.region k)
  | .base => P.open_core
  | .level i n => P.open_arm i n
  | .foot i n => P.open_branch i n
  | .check K ho _ => P.test_openEmbedding.isOpenMap K ho

private theorem region_compact : ∀ k, IsCompact (P.region k)
  | .base => P.compact_core
  | .level i n => P.compact_arm i n
  | .foot i n => (P.compact_arm i n).insert _
  | .check _ _ hc => hc.image P.test_openEmbedding.continuous

private theorem basis [PrespectralSpace T] : IsTopologicalBasis (range P.region) := by
  apply isTopologicalBasis_of_isOpen_of_nhds (forall_mem_range.mpr P.region_open)
  intro x U hx hu
  cases x with
  | root => exact ⟨_, ⟨.base, rfl⟩, by simp [region, core], hu.2.1 hx⟩
  | foot i =>
    obtain ⟨n, hn⟩ := P.branch_subset hu i hx
    exact ⟨_, ⟨.foot i n, rfl⟩, Or.inl rfl, hn⟩
  | step i n => exact ⟨_, ⟨.level i n, rfl⟩, P.step_mem i n, hu.2.2.2.2 i n hx⟩
  | tip i =>
    obtain ⟨n, hn⟩ := hu.2.2.2.1 i hx
    exact ⟨_, ⟨.level i n, rfl⟩, P.tip_mem i n, hu.2.2.2.2 i n hn⟩
  | test t =>
    obtain ⟨K, ⟨hK, hc⟩, ht, hs⟩ :=
      PrespectralSpace.isTopologicalBasis.exists_subset_of_mem_open (a := t) hx hu.1
    exact ⟨_, ⟨.check K hK hc, rfl⟩, mem_image_of_mem test ht, image_subset_iff.mpr hs⟩

/-- The test space supplies the remaining compact basic neighbourhoods. -/
theorem prespectral [PrespectralSpace T] : PrespectralSpace (Point P) :=
  PrespectralSpace.of_isTopologicalBasis' P.basis P.region_compact

private theorem compact_arm_inter
    (h : ∀ i j, i ≠ j → ∀ n m, IsCompact (P.tail i n ∩ P.tail j m))
    (i j : I) (n m : ℕ) : IsCompact (P.arm i n ∩ P.arm j m) := by
  by_cases hij : i = j
  · subst j
    rcases le_total n m with hnm | hmn
    · rw [inter_eq_right.mpr (P.arm_antitone i hnm)]
      exact P.compact_arm i m
    rw [inter_eq_left.mpr (P.arm_antitone i hmn)]
    exact P.compact_arm i n
  have he : P.arm i n ∩ P.arm j m = test '' (P.tail i n ∩ P.tail j m) := by
    ext x
    cases x <;> simp [arm]
    all_goals grind
  rw [he]
  exact (h i j hij n m).image P.test_openEmbedding.continuous

private theorem compact_insert_inter {U V : Set (Point P)}
    (h : IsCompact (U ∩ V)) (x : Point P) : IsCompact (insert x U ∩ V) := by
  by_cases hx : x ∈ V
  · rw [insert_inter_of_mem hx]
    exact h.insert _
  rwa [insert_inter_of_notMem hx]

/-- Pairwise compact intersections of the compact basic open sets suffice for
quasi-separatedness, even when the sets of tests attached to single levels are large. -/
theorem quasiSeparated [PrespectralSpace T] [QuasiSeparatedSpace T]
    (h₁ : ∀ i j, i ≠ j → ∀ n m, IsCompact (P.tail i n ∩ P.tail j m))
    (h₂ : ∀ i n, ∀ K : Set T, IsOpen K → IsCompact K → IsCompact (P.tail i n ∩ K)) :
    QuasiSeparatedSpace (Point P) := by
  have check (k) (K : Set T) (ho : IsOpen K) (hc : IsCompact K) :
      IsCompact (P.region k ∩ test '' K) := by
    rw [← image_preimage_inter]
    apply IsCompact.image _ P.test_openEmbedding.continuous
    cases k with
    | base => simpa [region, core, Set.preimage] using hc
    | level i n => exact h₂ i n K ho hc
    | foot i n => simpa [region, branch, arm, Set.preimage] using h₂ i n K ho hc
    | check L hL hcL =>
      simp only [region, preimage_image_eq _ P.test_openEmbedding.injective]
      exact QuasiSeparatedSpace.inter_isCompact L K hL hcL ho hc
  have base (k) : IsCompact (P.region k ∩ P.core) := by
    cases k with
    | base => simpa [region] using P.compact_core
    | level i n =>
      rw [region, inter_eq_left.mpr (P.arm_subset_core i n)]
      exact P.compact_arm i n
    | foot i n =>
      apply P.compact_insert_inter _ (foot i)
      rw [inter_eq_left.mpr (P.arm_subset_core i n)]
      exact P.compact_arm i n
    | check K ho hc =>
      rw [inter_comm]
      exact check .base K ho hc
  have level (k) (i : I) (n : ℕ) : IsCompact (P.region k ∩ P.arm i n) := by
    cases k with
    | base =>
      rw [inter_comm]
      exact base (.level i n)
    | level j m => exact P.compact_arm_inter h₁ j i m n
    | foot j m => exact P.compact_insert_inter (P.compact_arm_inter h₁ j i m n) _
    | check K ho hc =>
      rw [inter_comm]
      exact check (.level i n) K ho hc
  apply QuasiSeparatedSpace.of_isTopologicalBasis P.basis
  intro k l
  cases l with
  | base => exact base k
  | level i n => exact level k i n
  | foot i n =>
    rw [inter_comm]
    exact P.compact_insert_inter (by rw [inter_comm]; exact level k i n) _
  | check K ho hc => exact check k K ho hc

end Pattern

end TopologyByExample.ScottIncidence
