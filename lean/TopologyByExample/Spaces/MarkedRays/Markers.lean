/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.MarkedRays.Rays

/-!
# Marking comparable rays with finite sets

For each pair of comparable rays and pair of basic open sets choose two triples
with a common target in the second set and four private points in the first.
An injective assignment of heights ensures that each private point determines its triple.

This file was written by Codex (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Rays

/-- The positive real heights. -/
public abbrev A := Ioi (0 : ℝ)

private abbrev Basic := ↥(countableBasis A)

private theorem basic_infinite (s : Basic) : s.val.Infinite := by
  obtain ⟨x, hx⟩ := nonempty_of_mem_countableBasis s.property
  exact infinite_of_mem_nhds x ((isOpen_of_mem_countableBasis s.property).mem_nhds hx)

private theorem assign {α : Type} [Countable α] (B : α → Basic) :
    ∃ f : α → A, Function.Injective f ∧ ∀ i, f i ∈ (B i).val := by
  classical
  obtain ⟨e, he⟩ := Countable.exists_injective_nat α
  let R (i j : α) := e i < e j
  have hw : WellFounded R := (measure e).wf
  have chooseFresh (i : α) (f : ∀ j, R j i → A) :
      ∃ x ∈ (B i).val, ∀ j (h : R j i), x ≠ f j h := by
    let s := e ⁻¹' Iio (e i)
    have hs : s.Finite := (finite_Iio _).preimage he.injOn
    let _ := hs.fintype
    obtain ⟨x, hx, h⟩ := (basic_infinite (B i)).exists_notMem_finite
      (finite_range fun j : s ↦ f j.val j.property)
    exact ⟨x, hx, fun j hj h' ↦ h ⟨⟨j, hj⟩, h'.symm⟩⟩
  choose F hF hne using chooseFresh
  let f := hw.fix F
  have hf (i) : f i = F i (fun j _ ↦ f j) := hw.fix_eq F i
  have hdiff (i j) (h : R i j) : f j ≠ f i := by
    rw [hf j]
    exact hne j _ i h
  refine ⟨f, ?_, fun i ↦ by rw [hf]; exact hF i _⟩
  intro i j h
  rcases lt_trichotomy (e i) (e j) with hlt | heq | hgt
  · exact (hdiff i j hlt h.symm).elim
  · exact he heq
  · exact (hdiff j i hgt h).elim

variable {ι : Type} [PartialOrder ι]

private abbrev Request (ι : Type) [PartialOrder ι] :=
  {p : ι × ι // p.1 ≤ p.2 ∨ p.2 ≤ p.1} × Basic × Basic

/-- One of the two markers attached to an ordered pair of basic open sets. -/
public def M (ι : Type) [PartialOrder ι] := Request ι × Bool

public instance [Finite ι] : Countable (M ι) := by
  unfold M
  infer_instance

private abbrev Slot (ι : Type) [PartialOrder ι] := Request ι ⊕ (M ι × Bool)

private noncomputable def destination : Slot ι → Basic
  | .inl p => p.2.2
  | .inr (m, _) => m.1.2.1

open Classical in
/-- The lower index of the two rays used by a marker. -/
public noncomputable def low (m : M ι) : ι :=
  if m.1.1.val.1 ≤ m.1.1.val.2 then m.1.1.val.1 else m.1.1.val.2

variable [Finite ι]

private noncomputable def height : Slot ι → A := (assign destination).choose

private theorem height_inj : Function.Injective (height (ι := ι)) :=
  (assign destination).choose_spec.1

private theorem height_mem (s : Slot ι) : height s ∈ (destination s).val :=
  (assign destination).choose_spec.2 s

private noncomputable def target (p : Request ι) : Y ι := ⟨p.1.val.2, height (.inl p)⟩

private noncomputable def corner (m : M ι) (b : Bool) : Y ι :=
  ⟨m.1.1.val.1, height (.inr (m, b))⟩

/-- Two private points of the first ray and a shared point of the second ray. -/
public noncomputable def points (m : M ι) : Set (Y ι) := insert (target m.1) (range (corner m))

/-- Each marker consists of finitely many points. -/
public theorem points_finite (m : M ι) : (points m).Finite :=
  (finite_range _).insert _

private theorem corner_unique (m t : M ι) (b : Bool) (h : corner m b ∈ points t) : t = m := by
  rcases h with h | ⟨c, hc⟩
  · have he : (Sum.inr (m, b) : Slot ι) = .inl t.1 := height_inj (congrArg Y.ht h)
    contradiction
  · have he : (Sum.inr (t, c) : Slot ι) = .inr (m, b) := height_inj (congrArg Y.ht hc)
    exact (Prod.mk.inj (Sum.inr.inj he)).1

/-- A marker determines its points uniquely even under containment. -/
public theorem points_unique {m t : M ι} (h : points m ⊆ points t) : t = m :=
  corner_unique m t false (h (Or.inr (mem_range_self false)))

private theorem corners_ne (m : M ι) : corner m false ≠ corner m true := by
  intro h
  have he : (Sum.inr (m, false) : Slot ι) = .inr (m, true) := height_inj (congrArg Y.ht h)
  simp at he

/-- The private points of a marker are distinct. -/
public theorem points_nontrivial (m : M ι) : (points m).Nontrivial :=
  nontrivial_of_mem_mem_ne (Or.inr (mem_range_self false)) (Or.inr (mem_range_self true))
    (corners_ne m)

/-- Every point of a marker lies on or above its lower ray. -/
public theorem low_le (m : M ι) (y : Y ι) (hy : y ∈ points m) : low m ≤ y.tag := by
  rcases hy with rfl | ⟨b, rfl⟩
  · change low m ≤ m.1.1.val.2
    unfold low
    split <;> first | assumption | exact le_rfl
  · change low m ≤ m.1.1.val.1
    unfold low
    split
    · exact le_rfl
    · exact m.1.1.property.resolve_left (by assumption)

private theorem basic_inside (U : Set A) (hu : IsOpen U) (hne : U.Nonempty) :
    ∃ B : Basic, B.val ⊆ U := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨B, hb, _, h⟩ := (isBasis_countableBasis A).mem_nhds_iff.mp (hu.mem_nhds hx)
  exact ⟨⟨B, hb⟩, h⟩

/-- Inside the first open set we can identify two markers whose only common point
belongs to the second open set. -/
public theorem anchors (i j : ι) (h : i ≤ j ∨ j ≤ i) (U V : Set A)
    (hu : IsOpen U) (hne : U.Nonempty) (hv : IsOpen V) (hnv : V.Nonempty) :
    ∃ r ∈ V, ∃ m n : M ι,
      ((points m ∩ (Y.mk i '' U)).Nontrivial ∧
        ∀ t : M ι, points m ∩ (Y.mk i '' U) ⊆ points t → t = m) ∧
      ((points n ∩ (Y.mk i '' U)).Nontrivial ∧
        ∀ t : M ι, points n ∩ (Y.mk i '' U) ⊆ points t → t = n) ∧
      points m ∩ points n = {Y.mk j r} := by
  obtain ⟨B, hb⟩ := basic_inside U hu hne
  obtain ⟨C, hc⟩ := basic_inside V hv hnv
  let p : Request ι := (⟨(i, j), h⟩, B, C)
  let m : Bool → M ι := fun b ↦ (p, b)
  have hm (a b : Bool) : corner (m a) b ∈ points (m a) ∩ (Y.mk i '' U) :=
    ⟨Or.inr (mem_range_self b), _, hb (height_mem (.inr (m a, b))), rfl⟩
  have hs (a : Bool) : (points (m a) ∩ (Y.mk i '' U)).Nontrivial ∧
      ∀ t : M ι, points (m a) ∩ (Y.mk i '' U) ⊆ points t → t = m a :=
    ⟨nontrivial_of_mem_mem_ne (hm a false) (hm a true) (corners_ne _),
      fun t ht ↦ corner_unique _ _ _ (ht (hm a false))⟩
  refine ⟨height (.inl p), hc (height_mem (.inl p)), m false, m true, hs false, hs true, ?_⟩
  apply subset_antisymm
  · rintro y ⟨hy, hy'⟩
    rcases hy with rfl | ⟨b, rfl⟩
    · exact rfl
    · have he := corner_unique (m false) (m true) b hy'
      have hne : true = false := congrArg Prod.snd he
      contradiction
  · exact singleton_subset_iff.mpr ⟨Or.inl rfl, Or.inl rfl⟩

end TopologyByExample.Rays
