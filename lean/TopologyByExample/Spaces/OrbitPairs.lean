/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.EuclideanCharts
import all TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PseudoProperties

/-!
# Discrete charts and orbit sizes

Door spaces have at most three orbits. Two topologies on a countable
array illustrate how unbounded sizes of smallest open neighbourhoods
give infinitely many orbits, even with a partition topology or finite
Cantor–Bendixson rank.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

section Charts

variable {X : Type*} [TopologicalSpace X] [DiscreteTopology X]

/-- In the discrete topology every point is its own zero-dimensional chart. -/
theorem LocalModels.discrete : LocalModels.Fixed false X := by
  refine ⟨0, fun x ↦ ?_⟩
  let f : (Fin 0 → ℝ) → X := fun _ ↦ x
  have hf : IsOpenEmbedding f := .of_continuous_injective_isOpenMap
    continuous_const (fun _ _ _ ↦ Subsingleton.elim _ _) (fun _ _ ↦ isOpen_discrete _)
  exact (LocalModels.self (0 : Fin 0 → ℝ)).push hf

/-- A countable discrete space is a manifold. -/
theorem LocalModels.discrete_manifold [Countable X] : LocalModels.Manifold false X :=
  LocalModels.manifold LocalModels.discrete

end Charts

section Door

variable {X : Type*} [TopologicalSpace X] [DoorSpace X]

private theorem door_exchange {x y : X}
    (ho : IsOpen {x} ↔ IsOpen {y}) (hc : IsClosed {x} ↔ IsClosed {y})
    {U : Set X} (hu : IsOpen U) (hx : x ∈ U) (hy : y ∉ U) :
    IsOpen ((U \ {x}) ∪ {y}) := by
  rcases DoorSpace.out ((U \ {x}) ∪ {y}) with h | h
  · exact h
  have h₁ : U ∩ ((U \ {x}) ∪ {y})ᶜ = {x} := by
    ext z
    simp only [mem_inter_iff, mem_compl_iff, mem_union, mem_sdiff, mem_singleton_iff]
    grind
  have h₂ : U ∪ ((U \ {x}) ∪ {y})ᶜ = {y}ᶜ := by
    ext z
    simp only [mem_compl_iff, mem_union, mem_sdiff, mem_singleton_iff]
    grind
  have ox := ho.mp (h₁ ▸ hu.inter h.isOpen_compl)
  have cy := hc.mpr (isOpen_compl_iff.mp (h₂ ▸ hu.union h.isOpen_compl))
  exact (hu.sdiff cy).union ox

open Classical in
/-- Points with the same singleton status can be transposed by a homeomorphism. -/
theorem DoorSpace.swap {x y : X}
    (ho : IsOpen {x} ↔ IsOpen {y}) (hc : IsClosed {x} ↔ IsClosed {y}) :
    Continuous (Equiv.swap x y) := by
  apply continuous_def.mpr
  intro U hu
  by_cases hx : x ∈ U <;> by_cases hy : y ∈ U
  · convert hu using 1
    ext z
    simp only [mem_preimage, Equiv.swap_apply_def]
    split_ifs <;> grind
  · convert door_exchange ho hc hu hx hy using 1
    ext z
    simp only [mem_preimage, Equiv.swap_apply_def, mem_union, mem_sdiff, mem_singleton_iff]
    split_ifs <;> grind
  · convert door_exchange ho.symm hc.symm hu hy hx using 1
    ext z
    simp only [mem_preimage, Equiv.swap_apply_def, mem_union, mem_sdiff, mem_singleton_iff]
    split_ifs <;> grind
  · convert hu using 1
    ext z
    simp only [mem_preimage, Equiv.swap_apply_def]
    split_ifs <;> grind

/-- A finite set of representatives is obtained from singleton status. -/
theorem DoorSpace.finite_orbits : FinitelyManyOrbitsSpace X := by
  classical
  let f : X → Prop × Prop := fun x ↦ (IsOpen {x}, IsClosed {x})
  choose a ha using fun t : range f ↦ t.property
  refine finitelyManyOrbitsSpace_iff_exists_finite_set.mpr ⟨range a, finite_range _, fun x ↦ ?_⟩
  let t : range f := ⟨f x, x, rfl⟩
  have he : f (a t) = f x := ha t
  have hc := DoorSpace.swap (Iff.of_eq (congrArg Prod.fst he))
    (Iff.of_eq (congrArg Prod.snd he))
  let h : X ≃ₜ X := ⟨Equiv.swap (a t) x, hc, hc⟩
  exact ⟨a t, ⟨t, rfl⟩, h, Equiv.swap_apply_left _ _⟩

end Door

namespace OrbitArray

/-- Each row has one more point than the preceding one. -/
structure Point (s : Bool) where
  /-- The row index. -/
  row : ℕ
  /-- A position in the row. -/
  slot : Fin (row + 1)

variable {s : Bool}

instance : TopologicalSpace (Point s) where
  IsOpen U := ∀ x ∈ U, s = false ∨ x.slot = 0 → ∀ y : Point s, y.row = x.row → y ∈ U
  isOpen_univ := by simp
  isOpen_inter _ _ hU hV x hx h y e := ⟨hU x hx.1 h y e, hV x hx.2 h y e⟩
  isOpen_sUnion _ hU x hx h y e := by
    obtain ⟨V, hV, hv⟩ := hx
    exact ⟨V, hV, hU V hV x hv h y e⟩

/-- The point in slot zero. -/
def centre (n : ℕ) : Point s := ⟨n, 0⟩

instance : Nontrivial (Point s) :=
  ⟨centre 0, centre 1, fun h ↦ Nat.zero_ne_one (congrArg Point.row h)⟩

instance : Countable (Point s) := by
  apply Function.Injective.countable (f := fun x : Point s ↦ (x.row, x.slot.val))
  rintro ⟨m, i⟩ ⟨n, j⟩ e
  obtain ⟨rfl, e'⟩ := Prod.mk.inj e
  exact congrArg (Point.mk m) (Fin.ext e')

/-- With the indiscrete topology on each row, every open set is closed. -/
theorem partition : PartitionTopologySpace (Point false) := by
  refine ⟨fun U hu ↦ isOpen_compl_iff.mp ?_⟩
  intro x hx _ y he hy
  exact hx (hu y hy (.inl rfl) x he.symm)

private theorem row_open (n : ℕ) : IsOpen {x : Point s | x.row = n} :=
  fun _ hx _ _ e ↦ e.trans hx

private theorem derived_centre {x : Point true}
    (hx : x ∈ cbDerivedSet (univ : Set (Point true))) : x.slot = 0 := by
  by_contra hn
  have ho : IsOpen {x} := by
    rintro _ rfl h
    exact (hn (h.resolve_left (by decide))).elim
  obtain ⟨y, hy, _, hy'⟩ := mem_closure_iff.mp hx.2 _ ho rfl
  exact hy' hy

private theorem eq_centre {x : Point true}
    (hx : x ∈ cbDerivedSet (univ : Set (Point true))) : x = centre x.row := by
  obtain ⟨n, i⟩ := x
  exact congrArg (Point.mk n) (derived_centre hx)

/-- With the star topology, the second Cantor–Bendixson derivative is empty. -/
theorem rank : FiniteCantorBendixsonRankSpace (Point true) := by
  refine ⟨2, eq_empty_of_forall_notMem fun x hx ↦ ?_⟩
  change x ∈ cbDerivedSet (cbDerivedSet univ) at hx
  obtain ⟨y, hy, hy', hy''⟩ := mem_closure_iff.mp hx.2 _ (row_open x.row) rfl
  exact hy'' ((eq_centre hy').trans ((congrArg centre hy).trans (eq_centre hx.1).symm))

private def kernel (x : Point s) := {y | ∀ U : Set (Point s), IsOpen U → x ∈ U → y ∈ U}

private theorem kernel_eq (n : ℕ) :
    kernel (centre n : Point s) = range (Point.mk (s := s) n) := by
  ext y
  constructor
  · intro h
    have he : y.row = n := h _ (row_open n) rfl
    subst n
    exact ⟨y.slot, rfl⟩
  · rintro ⟨i, rfl⟩ U hu hx
    exact hu _ hx (.inr rfl) _ rfl

private theorem kernel_invariant (h : Point s ≃ₜ Point s) (x : Point s) :
    (kernel (h x)).ncard = (kernel x).ncard := by
  have hm (f : Point s ≃ₜ Point s) (z : Point s) : MapsTo f (kernel z) (kernel (f z)) :=
    fun _ hy _ hu ↦ hy _ (hu.preimage f.continuous)
  have he : h '' kernel x = kernel (h x) := by
    refine Subset.antisymm (hm h x).image_subset ?_
    intro y hy
    exact ⟨h.symm y, by simpa using hm h.symm (h x) hy, h.apply_symm_apply y⟩
  rw [← he, ncard_image_of_injective _ h.injective]

/-- In either topology the unbounded sizes of the smallest neighbourhoods force
infinitely many homeomorphism orbits. -/
theorem infinite_orbits : ¬FinitelyManyOrbitsSpace (Point s) := by
  intro h
  obtain ⟨S, hs, he⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp h
  obtain ⟨n, hn⟩ := (hs.image fun x ↦ (kernel x).ncard).bddAbove
  obtain ⟨x, hx, f, hf⟩ := he (centre n)
  have hm : (kernel x).ncard ≤ n := hn ⟨x, hx, rfl⟩
  have hi : Function.Injective (Point.mk (s := s) n) := by
    intro i j e
    exact eq_of_heq (Point.mk.inj e).2
  rw [← kernel_invariant f, hf, kernel_eq, ncard_range_of_injective hi, Nat.card_fin] at hm
  exact Nat.not_succ_le_self n hm

end OrbitArray

end TopologyByExample
