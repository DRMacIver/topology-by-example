/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointFan
public import TopologyByExample.Theorems.AlphaProperties

/-!
# Adjoining several points to a discrete set

An ideal at each added point specifies which subsets of the discrete
part a neighbourhood may omit. The new points can be omitted from
one another's neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.FiniteEnds

variable {ι : Type} (I : ι → IdealPoint.System ℕ)

/-- The isolated points and the points specified by the ideals. -/
def Space (_I : ι → IdealPoint.System ℕ) : Type := ℕ ⊕ ι

/-- An isolated point. -/
def point (n : ℕ) : Space I := Sum.inl n

/-- An added point. -/
def tip (i : ι) : Space I := Sum.inr i

instance : Nonempty (Space I) := ⟨point I 0⟩
instance : Nontrivial (Space I) := ⟨point I 0, point I 1, fun h ↦
  zero_ne_one (Sum.inl.inj h)⟩
instance [Countable ι] : Countable (Space I) := inferInstanceAs (Countable (ℕ ⊕ ι))

theorem point_injective : Injective (point I) := fun _ _ h ↦ Sum.inl.inj h

theorem tip_injective : Injective (tip I) := fun _ _ h ↦ Sum.inr.inj h

@[simp] theorem point_ne_tip (n : ℕ) (i : ι) : point I n ≠ tip I i :=
  fun h ↦ by cases h

instance : TopologicalSpace (Space I) where
  IsOpen U := ∀ i, tip I i ∈ U → (I i).Small {n | point I n ∉ U}
  isOpen_univ i _ := by simpa using (I i).empty
  isOpen_inter U V hu hv i h := (I i).mono (fun _ hn ↦ not_and_or.mp hn)
    ((I i).union (hu i h.1) (hv i h.2))
  isOpen_sUnion S hs i h := by
    obtain ⟨U, hu, hx⟩ := mem_sUnion.mp h
    apply (I i).mono _ (hs U hu i hx)
    exact fun _ hn hm ↦ hn (mem_sUnion.mpr ⟨U, hu, hm⟩)

theorem isOpen_iff (U : Set (Space I)) :
    IsOpen U ↔ ∀ i, tip I i ∈ U → (I i).Small {n | point I n ∉ U} := Iff.rfl

theorem isOpen_point (n : ℕ) : IsOpen ({point I n} : Set (Space I)) :=
  (isOpen_iff I _).mpr fun i h ↦ (point_ne_tip I n i (Eq.symm h)).elim

instance : T1Space (Space I) where
  t1 x := by
    rw [← isOpen_compl_iff, isOpen_iff]
    intro i _
    cases x with
    | inl n =>
      exact (I i).mono (fun _ h ↦ point_injective I (not_not.mp h)) ((I i).single n)
    | inr j =>
      exact (I i).mono (fun n h ↦ (point_ne_tip I n j (not_not.mp h)).elim) (I i).empty

/-- Omit all other added points and the indicated small set. -/
theorem basic (i : ι) {B : Set ℕ} (h : (I i).Small B) :
    IsOpen (insert (tip I i) (point I '' Bᶜ)) := by
  apply (isOpen_iff I _).mpr
  rintro j (he | ⟨n, -, he⟩)
  · obtain rfl := tip_injective I he
    exact (I j).mono (fun n hn ↦ not_not.mp fun h' ↦ hn (.inr ⟨n, h', rfl⟩)) h
  exact (point_ne_tip I n j he).elim

/-- The trace of a set accumulates at a point not in the set exactly
when the trace lies outside the corresponding ideal. -/
theorem adheres {i : ι} {A : Set (Space I)} (hx : tip I i ∉ A) :
    tip I i ∈ closure A ↔ ¬ (I i).Small (point I ⁻¹' A) := by
  constructor
  · intro hc h
    obtain ⟨_, (he | ⟨n, hn, rfl⟩), ha⟩ := mem_closure_iff.mp hc _
      (basic I i h) (mem_insert _ _)
    · exact hx (he ▸ ha)
    exact hn ha
  intro hn
  refine mem_closure_iff.mpr fun U hu ht ↦ ?_
  by_contra he
  apply hn
  apply (I i).mono _ ((isOpen_iff I _).mp hu i ht)
  exact fun n h h' ↦ he ⟨point I n, h', h⟩

/-- A set is orthogonal to the ideal when it meets each small set finitely. -/
def polar (J : IdealPoint.System ℕ) (A : Set ℕ) : Prop :=
  ∀ B, J.Small B → (A ∩ B).Finite

/-- The finite remainder after covering the added points gives compactness. -/
theorem compact [Finite ι] (h : ∀ A, (∀ i, (I i).Small A) → (A : Set ℕ).Finite) :
    CompactSpace (Space I) := by
  classical
  constructor
  refine isCompact_iff_finite_subcover.mpr fun U ho hc ↦ ?_
  choose f hf using fun i ↦ mem_iUnion.mp (hc (mem_univ (tip I i)))
  choose g hg using fun n ↦ mem_iUnion.mp (hc (mem_univ (point I n)))
  let A := {n | ∀ i, point I n ∉ U (f i)}
  have ha : A.Finite := h A fun i ↦ (I i).mono (fun _ hn ↦ hn i)
    ((isOpen_iff I _).mp (ho _) i (hf i))
  have hb := (finite_range f).union (ha.image g)
  refine ⟨hb.toFinset, fun x _ ↦ mem_iUnion₂.mpr ?_⟩
  simp only [Set.Finite.mem_toFinset]
  cases x with
  | inr i => exact ⟨f i, Or.inl (mem_range_self i), hf i⟩
  | inl n =>
    by_cases hn : n ∈ A
    · exact ⟨g n, Or.inr (mem_image_of_mem g hn), hg n⟩
    obtain ⟨i, hi⟩ := not_forall.mp hn
    exact ⟨f i, Or.inl (mem_range_self i), not_not.mp hi⟩

end TopologyByExample.FiniteEnds
