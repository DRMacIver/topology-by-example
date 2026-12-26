/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.Basic
public import Mathlib.Topology.DiscreteSubset
public import Mathlib.Topology.Compactness.Compact
import Mathlib.Tactic.TypeStar

/-!
# The cross topology

A set is open when its trace on each coordinate line is open. For T₁ factors,
a compact set must lie in finitely many lines. See Karlova and Mykhaylyuk,
*Cross-topology and Lebesgue triples*, Propositions 2.1–2.4.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CrossTopology

/-- The Cartesian product with openness tested separately in each coordinate. -/
@[ext] structure Space (X Y : Type*) where
  /-- The column label. -/
  fst : X
  /-- The row label. -/
  snd : Y

variable {X Y : Type*}

/-- The parametrisation of a column. -/
def col (x : X) (y : Y) : Space X Y := ⟨x, y⟩

/-- The parametrisation of a row. -/
def row (y : Y) (x : X) : Space X Y := ⟨x, y⟩

/-- The union of the columns in one set of labels and the rows in another. -/
def lines (a : Set X) (b : Set Y) : Set (Space X Y) := {p | p.fst ∈ a ∨ p.snd ∈ b}

/-- A set supported by finitely many lines. -/
def Bounded (K : Set (Space X Y)) : Prop :=
  ∃ (a : Set X) (b : Set Y), a.Finite ∧ b.Finite ∧ K ⊆ lines a b

variable [TopologicalSpace X] [TopologicalSpace Y]

instance : TopologicalSpace (Space X Y) where
  IsOpen U := (∀ x, IsOpen (col x ⁻¹' U)) ∧ ∀ y, IsOpen (row y ⁻¹' U)
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, fun _ ↦ isOpen_univ⟩
  isOpen_inter _ _ h g :=
    ⟨fun x ↦ (h.1 x).inter (g.1 x), fun y ↦ (h.2 y).inter (g.2 y)⟩
  isOpen_sUnion s hs := by
    constructor <;> intro x <;> rw [preimage_sUnion]
    · exact isOpen_biUnion fun U h ↦ (hs U h).1 x
    · exact isOpen_biUnion fun U h ↦ (hs U h).2 x

/-- The defining tests for openness. -/
theorem isOpen_iff {U : Set (Space X Y)} :
    IsOpen U ↔ (∀ x, IsOpen (col x ⁻¹' U)) ∧ ∀ y, IsOpen (row y ⁻¹' U) := Iff.rfl

/-- The corresponding tests for closedness. -/
theorem isClosed_iff {K : Set (Space X Y)} :
    IsClosed K ↔ (∀ x, IsClosed (col x ⁻¹' K)) ∧ ∀ y, IsClosed (row y ⁻¹' K) := by
  simp only [← isOpen_compl_iff, isOpen_iff, preimage_compl]

/-- Each column is continuous. -/
theorem continuous_col (x : X) : Continuous (col x : Y → Space X Y) :=
  continuous_def.mpr fun _ h ↦ (isOpen_iff.mp h).1 x

/-- Each row is continuous. -/
theorem continuous_row (y : Y) : Continuous (row y : X → Space X Y) :=
  continuous_def.mpr fun _ h ↦ (isOpen_iff.mp h).2 y

/-- A map out of the cross topology is continuous exactly when it is separately continuous. -/
theorem continuous_iff {Z : Type*} [TopologicalSpace Z] {f : Space X Y → Z} :
    Continuous f ↔ (∀ x, Continuous (f ∘ col x)) ∧ ∀ y, Continuous (f ∘ row y) :=
  ⟨fun h ↦ ⟨fun x ↦ h.comp (continuous_col x), fun y ↦ h.comp (continuous_row y)⟩,
    fun h ↦ continuous_def.mpr fun _ hu ↦
      isOpen_iff.mpr ⟨fun x ↦ hu.preimage (h.1 x), fun y ↦ hu.preimage (h.2 y)⟩⟩

/-- Projecting to the column label is continuous. -/
theorem continuous_fst : Continuous (Space.fst : Space X Y → X) :=
  continuous_iff.mpr ⟨fun _ ↦ continuous_const, fun _ ↦ continuous_id⟩

/-- Projecting to the row label is continuous. -/
theorem continuous_snd : Continuous (Space.snd : Space X Y → Y) :=
  continuous_iff.mpr ⟨fun _ ↦ continuous_id, fun _ ↦ continuous_const⟩

/-- On finitely many lines compactness follows from compactness on each line. -/
theorem Bounded.isCompact {K : Set (Space X Y)} (h : Bounded K)
    (hc : ∀ x, IsCompact (col x ⁻¹' K)) (hr : ∀ y, IsCompact (row y ⁻¹' K)) :
    IsCompact K := by
  obtain ⟨a, b, ha, hb, h⟩ := h
  have he : K = (⋃ x ∈ a, col x '' (col x ⁻¹' K)) ∪ (⋃ y ∈ b, row y '' (row y ⁻¹' K)) := by
    ext p
    constructor
    · intro hp
      rcases h hp with hx | hy
      · exact .inl (mem_iUnion₂.mpr ⟨p.fst, hx, p.snd, hp, rfl⟩)
      · exact .inr (mem_iUnion₂.mpr ⟨p.snd, hy, p.fst, hp, rfl⟩)
    · rintro (hp | hp)
      · obtain ⟨x, _, ht⟩ := mem_iUnion₂.mp hp
        exact image_preimage_subset (col x) K ht
      · obtain ⟨y, _, ht⟩ := mem_iUnion₂.mp hp
        exact image_preimage_subset (row y) K ht
  rw [he]
  exact (ha.isCompact_biUnion fun x _ ↦ (hc x).image (continuous_col x)).union
    (hb.isCompact_biUnion fun y _ ↦ (hr y).image (continuous_row y))

variable [T1Space X] [T1Space Y]

/-- Any set with both projections injective is closed. -/
theorem isClosed_of_injOn {K : Set (Space X Y)}
    (hf : InjOn Space.fst K) (hs : InjOn Space.snd K) : IsClosed K := by
  apply isClosed_iff.mpr
  constructor
  · intro x
    have h : (col x ⁻¹' K).Subsingleton :=
      fun _ ha _ hb ↦ congrArg Space.snd (hf ha hb rfl)
    exact h.finite.isClosed
  · intro y
    have h : (row y ⁻¹' K).Subsingleton :=
      fun _ ha _ hb ↦ congrArg Space.fst (hs ha hb rfl)
    exact h.finite.isClosed

instance : T1Space (Space X Y) :=
  ⟨fun _ ↦ isClosed_of_injOn (subsingleton_singleton.injOn _) (subsingleton_singleton.injOn _)⟩

/-- A matching is closed discrete. -/
theorem matching {I : Type*} {u : I → Space X Y}
    (hf : Injective (Space.fst ∘ u)) (hs : Injective (Space.snd ∘ u)) :
    IsClosed (range u) ∧ IsDiscrete (range u) := by
  have h₁ : InjOn Space.fst (range u) := by
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ he
    exact congrArg u (hf he)
  have h₂ : InjOn Space.snd (range u) := by
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ he
    exact congrArg u (hs he)
  refine ⟨isClosed_of_injOn h₁ h₂, isDiscrete_iff_forall_mem_exists_isClosed.mpr ?_⟩
  intro t ht
  exact ⟨t, isClosed_of_injOn (h₁.mono ht) (h₂.mono ht), inter_eq_self_of_subset_left ht⟩

/-- If finitely many lines never suffice, successive choices give an infinite matching. -/
theorem bounded_of_isCompact {K : Set (Space X Y)} (hk : IsCompact K) : Bounded K := by
  classical
  by_contra hn
  have step (s : Finset (Space X Y)) (_ : ∀ p ∈ s, p ∈ K) :
      ∃ q ∈ K, ∀ p ∈ s, p.fst ≠ q.fst ∧ p.snd ≠ q.snd := by
    have h : ¬K ⊆ lines (Space.fst '' (s : Set (Space X Y)))
        (Space.snd '' (s : Set (Space X Y))) :=
      fun h ↦ hn ⟨_, _, s.finite_toSet.image Space.fst, s.finite_toSet.image Space.snd, h⟩
    obtain ⟨q, hq, he⟩ := not_subset.mp h
    exact ⟨q, hq, fun p hp ↦ ⟨fun e ↦ he (.inl ⟨p, hp, e⟩),
      fun e ↦ he (.inr ⟨p, hp, e⟩)⟩⟩
  obtain ⟨u, hu, hm⟩ := exists_seq_of_forall_finset_exists (· ∈ K)
    (fun p q ↦ p.fst ≠ q.fst ∧ p.snd ≠ q.snd) step
  have hf : Injective (Space.fst ∘ u) := by
    intro i j he
    exact le_antisymm (le_of_not_gt fun h ↦ (hm j i h).1 he.symm)
      (le_of_not_gt fun h ↦ (hm i j h).1 he)
  have hs : Injective (Space.snd ∘ u) := by
    intro i j he
    exact le_antisymm (le_of_not_gt fun h ↦ (hm j i h).2 he.symm)
      (le_of_not_gt fun h ↦ (hm i j h).2 he)
  obtain ⟨hc, hd⟩ := matching hf hs
  exact (infinite_range_of_injective (hf.of_comp)) ((hk.of_isClosed_subset hc
    (range_subset_iff.mpr hu)).finite hd)

/-- For T₁ factors, compactness in the product and support on finitely many lines are
together equivalent to compactness in the cross topology. -/
theorem isCompact_iff {K : Set (Space X Y)} :
    IsCompact K ↔ IsCompact ((fun p : Space X Y ↦ (p.fst, p.snd)) '' K) ∧ Bounded K := by
  refine ⟨fun h ↦ ⟨h.image (continuous_fst.prodMk continuous_snd), bounded_of_isCompact h⟩, ?_⟩
  rintro ⟨hk, hb⟩
  apply hb.isCompact
  · intro x
    let S := (fun p : Space X Y ↦ (p.fst, p.snd)) '' K
    have he : col x ⁻¹' K = Prod.snd '' (S ∩ Prod.fst ⁻¹' {x}) := by
      ext y
      refine ⟨fun h ↦ ⟨(x, y), ⟨⟨col x y, h, rfl⟩, rfl⟩, rfl⟩, ?_⟩
      rintro ⟨_, ⟨⟨⟨u, v⟩, h, rfl⟩, hu⟩, rfl⟩
      change u = x at hu
      subst u
      exact h
    rw [he]
    exact (hk.inter_right (isClosed_singleton.preimage _root_.continuous_fst)).image
      _root_.continuous_snd
  · intro y
    let S := (fun p : Space X Y ↦ (p.fst, p.snd)) '' K
    have he : row y ⁻¹' K = Prod.fst '' (S ∩ Prod.snd ⁻¹' {y}) := by
      ext x
      refine ⟨fun h ↦ ⟨(x, y), ⟨⟨row y x, h, rfl⟩, rfl⟩, rfl⟩, ?_⟩
      rintro ⟨_, ⟨⟨⟨u, v⟩, h, rfl⟩, hv⟩, rfl⟩
      change v = y at hv
      subst v
      exact h
    rw [he]
    exact (hk.inter_right (isClosed_singleton.preimage _root_.continuous_snd)).image
      _root_.continuous_fst

end TopologyByExample.CrossTopology
