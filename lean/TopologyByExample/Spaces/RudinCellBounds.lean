/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinSeparationCone

/-!
# Coordinate suprema and clopen coordinate cuts

Every subset has a bounded coordinatewise supremum. For a nonempty subset its
coordinates are limit ordinals, so a coordinate of countable cofinality admits a
countable cofinal sequence below it. Clopen coordinate cuts give the disjoint
refinements used in the collectionwise-normality construction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped Cardinal Ordinal

namespace TopologyByExample.RudinDowker

/-- The coordinatewise ordinal supremum of a subset. -/
def upperOrdinal (U : Set Space) (k : ℕ) : Ordinal.{0} := ⨆ x : U, ordinal (x.val.coord k)

/-- The supremum stays below the prescribed coordinate bound. -/
theorem upperOrdinal_le (U : Set Space) (k : ℕ) : upperOrdinal U k ≤ Ordinal.omega (k + 1) :=
  Ordinal.iSup_le fun _ ↦ ordinal_le _

/-- The ambient coordinate function of suprema. -/
def upper (U : Set Space) : Ambient :=
  fun k ↦ coordinate k (upperOrdinal U k) (upperOrdinal_le U k)

@[simp]
theorem ordinal_upper (U : Set Space) (k : ℕ) : ordinal (upper U k) = upperOrdinal U k :=
  ordinal_coordinate k (upperOrdinal U k) (upperOrdinal_le U k)

/-- Every point of a subset lies below its coordinatewise supremum. -/
theorem coord_le_upper {U : Set Space} {x : Space} (hx : x ∈ U) (k : ℕ) :
    x.coord k ≤ upper U k := by
  apply ordinal_le_ordinal.1
  rw [ordinal_upper]
  exact Ordinal.le_iSup (fun x : U ↦ ordinal (x.val.coord k)) ⟨x, hx⟩

/-- Coordinatewise suprema respect inclusion. -/
theorem upper_mono {U V : Set Space} (hUV : U ⊆ V) (k : ℕ) : upper U k ≤ upper V k := by
  apply ordinal_le_ordinal.1
  simp only [ordinal_upper, upperOrdinal]
  apply Ordinal.iSup_le
  intro x
  exact Ordinal.le_iSup (fun y : V ↦ ordinal (y.val.coord k)) ⟨x.val, hUV x.property⟩

/-- Any coordinate bound for every point bounds the coordinate supremum. -/
theorem upper_le_of_forall {U : Set Space} {k : ℕ} {a : Coordinate k}
    (h : ∀ x ∈ U, x.coord k ≤ a) : upper U k ≤ a := by
  apply ordinal_le_ordinal.1
  rw [ordinal_upper]
  exact Ordinal.iSup_le fun x ↦ ordinal_le_ordinal.2 (h x.val x.property)

/-- Every coordinate supremum of a nonempty subset is a limit ordinal. -/
theorem isSuccLimit_upperOrdinal {U : Set Space} (hU : U.Nonempty) (k : ℕ) :
    Order.IsSuccLimit (upperOrdinal U k) := by
  rw [Ordinal.isSuccLimit_iff, Order.isSuccPrelimit_iff_succ_lt]
  constructor
  · obtain ⟨x, hx⟩ := hU
    have hp : 0 < ordinal (x.coord k) := by
      simpa only [zero, ordinal_coordinate] using ordinal_lt_ordinal.2 (zero_lt_coord x k)
    exact (hp.trans_le (Ordinal.le_iSup (fun x : U ↦ ordinal (x.val.coord k)) ⟨x, hx⟩)).ne'
  · intro a ha
    obtain ⟨x, hx⟩ := Ordinal.lt_iSup_iff.1 ha
    have hl : Order.IsSuccLimit (ordinal (x.val.coord k)) :=
      Ordinal.one_lt_cof_iff.1 (Cardinal.one_lt_aleph0.trans (uncountable_cofinality x.val k))
    exact (hl.succ_lt hx).trans_le (Ordinal.le_iSup (fun x : U ↦ ordinal (x.val.coord k)) x)

/-- A coordinate supremum of a nonempty subset has at least countable cofinality. -/
theorem aleph0_le_cof_upper {U : Set Space} (hU : U.Nonempty) (k : ℕ) :
    ℵ₀ ≤ (ordinal (upper U k)).cof := by
  rw [ordinal_upper, Ordinal.aleph0_le_cof_iff, Ordinal.one_lt_cof_iff]
  exact isSuccLimit_upperOrdinal hU k

/-- An ordinal of countable cofinality has a countable cofinal sequence below it. -/
theorem exists_nat_cofinal_of_cof_eq_aleph0 {a : Ordinal.{0}} (ha : a.cof = ℵ₀) :
    ∃ f : ℕ → Ordinal.{0}, (∀ n, f n < a) ∧ ∀ b < a, ∃ n, b ≤ f n := by
  obtain ⟨f, hf⟩ := Ordinal.exists_isFundamentalSeq (o := a) (a := ω)
    (by rw [ha, Cardinal.ord_aleph0])
  let g : ℕ → Ordinal := fun n ↦ (f ⟨n, Ordinal.natCast_lt_omega0 n⟩).val
  refine ⟨g, fun n ↦ (f ⟨n, Ordinal.natCast_lt_omega0 n⟩).property, ?_⟩
  intro b hb
  obtain ⟨_, ⟨i, rfl⟩, hi⟩ := hf.isCofinal_range ⟨b, hb⟩
  obtain ⟨n, hn⟩ := Ordinal.lt_omega0.1 i.property
  refine ⟨n, ?_⟩
  have he : i = ⟨n, Ordinal.natCast_lt_omega0 n⟩ := Subtype.ext hn
  change b ≤ (f i).val at hi
  rw [he] at hi
  exact hi

/-- Bounding one coordinate defines a clopen subset. -/
theorem isClopen_coordinate_le (k : ℕ) (a : Coordinate k) :
    IsClopen {x : Space | x.coord k ≤ a} := by
  classical
  have he : {x : Space | x.coord k ≤ a} = box zero (Function.update top k a) := by
    ext x
    constructor
    · intro hx j
      change x.coord k ≤ a at hx
      refine ⟨zero_lt_coord x j, ?_⟩
      by_cases hj : j = k
      · subst j
        simpa only [Function.update_self] using hx
      · rw [Function.update_of_ne hj]
        apply ordinal_le_ordinal.1
        simpa only [top, ordinal_coordinate] using ordinal_le (x.coord j)
    · intro hx
      change x.coord k ≤ a
      simpa only [Function.update_self] using (hx k).2
  rw [he]
  exact isClopen_box _ _

/-- Points with the same weak-coordinate-cut pattern as a given point. -/
def coordinatePattern (f : Ambient) (x : Space) : Set Space :=
  {y | ∀ k, y.coord k ≤ f k ↔ x.coord k ≤ f k}

/-- Coordinate-cut pattern cells are open, using the P-space property. -/
theorem isOpen_coordinatePattern (f : Ambient) (x : Space) : IsOpen (coordinatePattern f x) := by
  classical
  have he : coordinatePattern f x = ⋂ k,
      if x.coord k ≤ f k then {y : Space | y.coord k ≤ f k}
        else {y : Space | y.coord k ≤ f k}ᶜ := by
    ext y
    simp only [coordinatePattern, mem_ofPred_eq, mem_iInter]
    apply forall_congr'
    intro k
    by_cases hk : x.coord k ≤ f k <;> simp [hk]
  rw [he]
  apply PSpace.isOpen_iInter
  intro k
  split_ifs
  · exact (isClopen_coordinate_le _ _).isOpen
  · exact (isClopen_coordinate_le _ _).isClosed.isOpen_compl

/-- Each point belongs to its own pattern cell. -/
theorem mem_coordinatePattern (f : Ambient) (x : Space) : x ∈ coordinatePattern f x :=
  fun _ ↦ Iff.rfl

/-- Coordinate pattern cells are equal or disjoint. -/
theorem coordinatePattern_eq_or_disjoint (f : Ambient) (x y : Space) :
    coordinatePattern f x = coordinatePattern f y ∨
      Disjoint (coordinatePattern f x) (coordinatePattern f y) := by
  by_cases h : (coordinatePattern f x ∩ coordinatePattern f y).Nonempty
  · obtain ⟨z, hz, hz'⟩ := h
    left
    ext w
    constructor
    · intro hw k
      exact (hw k).trans ((hz k).symm.trans (hz' k))
    · intro hw k
      exact (hw k).trans ((hz' k).symm.trans (hz k))
  · right
    exact disjoint_iff_inter_eq_empty.2 (not_nonempty_iff_eq_empty.1 h)

end TopologyByExample.RudinDowker
