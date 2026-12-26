/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Spectral.Prespectral
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.SpecializationContractions

/-!
# Descending two-spheres

At level `n` the point `p` and a second point `r n` lie below a four-point
circle. The marked lower vertex of this circle lies below every later
circle. Every neighbourhood of `p` contains all the circles and a tail of
the second points. These tails and the principal upper sets away from `p`
give a countable basis of compact open sets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.DescendingSpheres

/-- The limit point, an increasing chain, and two pairs of vertices per level.
The first Boolean distinguishes the upper pair from the lower pair. -/
inductive Point
  | p
  | r (n : ℕ)
  | vertex (n : ℕ) (upper side : Bool)

open Point

instance : Countable Point := by
  let code : Point → Unit ⊕ ℕ ⊕ ℕ × Bool × Bool
    | p => .inl ()
    | r n => .inr (.inl n)
    | vertex n a b => .inr (.inr (n, a, b))
  exact Function.Injective.countable (f := code) (by
    rintro (_ | _ | _) (_ | _ | _) <;> simp [code])

instance : Nontrivial Point := ⟨p, r 0, by simp⟩

/-- The specialisation order. Only the first lower vertex of a circle
lies below points of later circles. -/
def below : Point → Point → Prop
  | p, r _ => False
  | p, _ => True
  | r i, r j | r i, vertex j _ _ => i ≤ j
  | vertex i a b, vertex j c d =>
    (i = j ∧ ((a = c ∧ b = d) ∨ (a = false ∧ c = true))) ∨
      (i < j ∧ a = false ∧ b = false)
  | _, _ => False

variable {x y z : Point}

theorem below_refl (x : Point) : below x x := by cases x <;> simp [below]

theorem below_trans (h : below x y) (g : below y z) : below x z := by
  cases x <;> cases y <;> cases z <;> simp [below] at * <;> grind

private theorem below_antisymm (h : below x y) (g : below y x) : x = y := by
  cases x <;> cases y <;> simp [below] at * <;> grind

instance : TopologicalSpace Point where
  IsOpen U := (∀ x ∈ U, ∀ y, below x y → y ∈ U) ∧ (p ∈ U → ∃ n, r n ∈ U)
  isOpen_univ := ⟨fun _ _ _ _ ↦ trivial, fun _ ↦ ⟨0, trivial⟩⟩
  isOpen_inter U V hu hv := by
    refine ⟨fun _ hx _ h ↦ ⟨hu.1 _ hx.1 _ h, hv.1 _ hx.2 _ h⟩, fun hs ↦ ?_⟩
    obtain ⟨n, hn⟩ := hu.2 hs.1
    obtain ⟨m, hm⟩ := hv.2 hs.2
    exact ⟨max n m, hu.1 _ hn _ (le_max_left _ _), hv.1 _ hm _ (le_max_right _ _)⟩
  isOpen_sUnion S hs := by
    refine ⟨fun _ ⟨u, hu, hx⟩ _ h ↦ ⟨u, hu, (hs u hu).1 _ hx _ h⟩, ?_⟩
    rintro ⟨u, hu, hx⟩
    obtain ⟨n, hn⟩ := (hs u hu).2 hx
    exact ⟨n, u, hu, hn⟩

/-- The complement of each principal lower set is open. -/
theorem specializes_iff : y ⤳ x ↔ below x y := by
  rw [specializes_iff_forall_open]
  refine ⟨fun h ↦ ?_, fun g _ ho hx ↦ ho.1 _ hx _ g⟩
  have ho : IsOpen {z | ¬below z y} := by
    refine ⟨fun _ ha _ hab hby ↦ ha (below_trans hab hby), fun hs ↦ ?_⟩
    cases y with
    | r n => exact ⟨n + 1, Nat.not_succ_le_self n⟩
    | _ => exact (hs trivial).elim
  by_contra hn
  exact h _ ho hn (below_refl y)

instance : T0Space Point := (t0Space_iff_inseparable _).mpr fun _ _ h ↦
  below_antisymm (specializes_iff.mp h.symm.specializes) (specializes_iff.mp h.specializes)

/-- Delete the first `n` points of the ascending chain. -/
def tail (n : ℕ) : Set Point := {x | ∀ i, x = r i → n ≤ i}

theorem p_mem (n : ℕ) : p ∈ tail n := by simp [tail]

theorem tail_upper {n : ℕ} (hx : x ∈ tail n) (h : below x y) : y ∈ tail n := by
  intro i hi
  subst y
  cases x with
  | r j => exact (hx j rfl).trans h
  | _ => contradiction

theorem tail_open (n : ℕ) : IsOpen (tail n) :=
  ⟨fun _ hx _ h ↦ tail_upper hx h, fun _ ↦ ⟨n, by simp [tail]⟩⟩

theorem tail_sub {U : Set Point} (hu : U ∈ 𝓝 p) : ∃ n, tail n ⊆ U := by
  obtain ⟨V, hv, ho, hp⟩ := mem_nhds_iff.mp hu
  obtain ⟨n, hn⟩ := ho.2 hp
  refine ⟨n, fun x hx ↦ hv ?_⟩
  cases x with
  | r i => exact ho.1 _ hn _ (hx i rfl)
  | _ => exact ho.1 _ hp _ trivial

/-- Any cover of the tail is reduced to the members at `p` and `r n`. -/
theorem tail_compact (n : ℕ) : IsCompact (tail n) := by
  classical
  refine isCompact_iff_finite_subcover.mpr fun U hu hcov ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (p_mem n))
  obtain ⟨j, hj⟩ := mem_iUnion.mp (hcov (show r n ∈ tail n by simp [tail]))
  refine ⟨{i, j}, fun x hx ↦ ?_⟩
  cases x with
  | r k => exact mem_biUnion (by simp : j ∈ ({i, j} : Finset _)) ((hu j).1 _ hj _ (hx k rfl))
  | _ => exact mem_biUnion (by simp : i ∈ ({i, j} : Finset _)) ((hu i).1 _ hi _ trivial)

/-- The whole space is the first tail. -/
theorem compact : CompactSpace Point := by
  have h : tail 0 = univ := eq_univ_of_forall fun _ _ _ ↦ Nat.zero_le _
  exact ⟨h ▸ tail_compact 0⟩

/-- The principal upper set at a point. -/
def cone (x : Point) : Set Point := {y | below x y}

theorem cone_open (hx : x ≠ p) : IsOpen (cone x) := by
  refine ⟨fun _ hy _ h ↦ below_trans hy h, fun hp ↦ ?_⟩
  cases x <;> contradiction

theorem cone_sub {U : Set Point} (hu : U ∈ 𝓝 x) : cone x ⊆ U :=
  fun _ hy ↦ mem_of_mem_nhds (specializes_iff.mpr hy hu)

/-- A principal upper set contracts to its least point. -/
theorem cone_contractible (x : Point) : ContractibleSpace (cone x) :=
  SpecializationContractions.contractible_of_extremum ⟨x, below_refl x⟩
    (.inl fun y ↦ (subtype_specializes_iff _ _).mpr (specializes_iff.mpr y.property))

private theorem cone_compact (x : Point) : IsCompact (cone x) := by
  refine isCompact_iff_finite_subcover.mpr fun U hu hcov ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (show x ∈ cone x from below_refl x))
  exact ⟨{i}, fun _ hy ↦ mem_biUnion (Finset.mem_singleton_self i) ((hu i).1 _ hi _ hy)⟩

private def basic := range tail ∪ cone '' {p}ᶜ

private theorem basis : IsTopologicalBasis basic := by
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · rintro _ (⟨n, rfl⟩ | ⟨x, hx, rfl⟩)
    · exact tail_open n
    exact cone_open hx
  intro x U hx hu
  by_cases he : x = p
  · subst x
    obtain ⟨n, hn⟩ := tail_sub (hu.mem_nhds hx)
    exact ⟨_, .inl ⟨n, rfl⟩, p_mem n, hn⟩
  exact ⟨_, .inr ⟨x, he, rfl⟩, below_refl x, cone_sub (hu.mem_nhds hx)⟩

/-- There are only countably many tails and principal upper sets. -/
theorem secondCountable : SecondCountableTopology Point :=
  basis.secondCountableTopology ((countable_range tail).union (to_countable _ |>.image cone))

/-- Every basic open set is compact. -/
theorem prespectral : PrespectralSpace Point := by
  apply PrespectralSpace.of_isTopologicalBasis basis
  rintro _ (⟨n, rfl⟩ | ⟨x, _, rfl⟩)
  · exact tail_compact n
  exact cone_compact x

end TopologyByExample.DescendingSpheres
