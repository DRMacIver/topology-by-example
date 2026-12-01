/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrdinalEndpoints
public import TopologyByExample.Spaces.RudinTopology
public import Mathlib.Topology.DenseEmbedding

/-!
# The unrestricted space in Rudin's Section IV

The coordinate bounds and half-open boxes are those of the original Dowker
space. Only the per-point finite bound on coordinate cofinalities is removed.
The original space embeds densely via the unchanged coordinate function.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped Cardinal Ordinal
open TopologyByExample.RudinDowker

namespace TopologyByExample.RudinRealcompactification

/-- The original bounded coordinate functions with all cofinalities uncountable. -/
@[ext] structure Space where
  /-- The same coordinate function as in Rudin's original construction. -/
  coord : Ambient
  /-- Every coordinate has uncountable cofinality, without a finite uniform bound. -/
  cofinalities : ∀ n : ℕ, ℵ₀ < (ordinal (coord n)).cof

/-- The natural inclusion of the original Dowker space. -/
def inclusion (x : RudinDowker.Space) : Space :=
  ⟨x.coord, RudinDowker.uncountable_cofinality x⟩

/-- The original point is recovered from its coordinates after inclusion. -/
theorem inclusion_injective : Function.Injective inclusion := by
  intro x y h
  exact RudinDowker.Space.ext (congrArg Space.coord h)

instance : Nonempty Space := ⟨inclusion constantOmegaOne⟩

/-- Every coordinate of an unrestricted point is strictly positive. -/
theorem zero_lt_coord (x : Space) (n : ℕ) : zero n < x.coord n := by
  rw [← ordinal_lt_ordinal, zero, ordinal_coordinate]
  apply pos_iff_ne_zero.2
  intro h
  have hc := x.cofinalities n
  simp [h] at hc

/-- A half-open box in the unrestricted space. -/
def box (lower upper : Ambient) : Set Space :=
  {x | ∀ n, lower n < x.coord n ∧ x.coord n ≤ upper n}

/-- The family of all coordinatewise half-open boxes. -/
def boxes : Set (Set Space) := {U | ∃ lower upper, U = box lower upper}

instance : TopologicalSpace Space := generateFrom boxes

/-- Every defining box is open. -/
theorem isOpen_box (lower upper : Ambient) : IsOpen (box lower upper) :=
  isOpen_generateFrom_of_mem ⟨lower, upper, rfl⟩

/-- The zero lower bound and a point itself define a neighbourhood of that point. -/
theorem mem_box_zero_self (x : Space) : x ∈ box zero x.coord :=
  fun n ↦ ⟨zero_lt_coord x n, le_rfl⟩

/-- The full unrestricted space is a defining box. -/
theorem univ_mem_boxes : univ ∈ boxes := by
  refine ⟨zero, top, ?_⟩
  ext x
  simp only [mem_univ, true_iff, box, mem_ofPred_eq]
  intro n
  refine ⟨zero_lt_coord x n, ?_⟩
  rw [← ordinal_le_ordinal, top, ordinal_coordinate]
  exact ordinal_le _

/-- Intersect boxes by taking maxima of lower bounds and minima of upper bounds. -/
theorem inter_mem_boxes {U V : Set Space} (hU : U ∈ boxes) (hV : V ∈ boxes) :
    U ∩ V ∈ boxes := by
  obtain ⟨l, u, rfl⟩ := hU
  obtain ⟨l', u', rfl⟩ := hV
  refine ⟨fun n ↦ max (l n) (l' n), fun n ↦ min (u n) (u' n), ?_⟩
  ext x
  simp only [box, mem_inter_iff, mem_ofPred_eq, max_lt_iff, le_min_iff]
  constructor
  · rintro ⟨h, h'⟩ n
    exact ⟨⟨(h n).1, (h' n).1⟩, (h n).2, (h' n).2⟩
  · intro h
    exact ⟨fun n ↦ ⟨(h n).1.1, (h n).2.1⟩, fun n ↦ ⟨(h n).1.2, (h n).2.2⟩⟩

/-- The defining boxes form a topological basis. -/
theorem basis : IsTopologicalBasis boxes := by
  simpa only [insert_eq_of_mem univ_mem_boxes] using
    isTopologicalBasis_of_subbasis_of_inter (r := boxes) rfl
      (fun _ hU _ hV ↦ inter_mem_boxes hU hV)

/-- An open neighbourhood contains a box with the point as upper endpoint. -/
theorem exists_box_self_subset {x : Space} {U : Set Space} (hU : IsOpen U) (hx : x ∈ U) :
    ∃ lower : Ambient, x ∈ box lower x.coord ∧ box lower x.coord ⊆ U := by
  obtain ⟨V, ⟨l, u, rfl⟩, hxV, hVU⟩ := basis.exists_subset_of_mem_open hx hU
  refine ⟨l, fun n ↦ ⟨(hxV n).1, le_rfl⟩, ?_⟩
  intro y hy
  exact hVU (fun n ↦ ⟨(hy n).1, (hy n).2.trans (hxV n).2⟩)

/-- Taking the preimage of a box recovers exactly the original box. -/
theorem preimage_box (lower upper : Ambient) :
    inclusion ⁻¹' box lower upper = RudinDowker.box lower upper := rfl

/-- The topology on the original space is the induced unrestricted topology. -/
theorem isEmbedding_inclusion : IsEmbedding inclusion := by
  refine ⟨⟨?_⟩, inclusion_injective⟩
  change generateFrom RudinDowker.boxes = (generateFrom boxes).induced inclusion
  rw [induced_generateFrom_eq]
  congr 1
  ext U
  constructor
  · rintro ⟨l, u, rfl⟩
    exact ⟨box l u, ⟨l, u, rfl⟩, rfl⟩
  · rintro ⟨V, ⟨l, u, rfl⟩, rfl⟩
    exact ⟨l, u, rfl⟩

/-- Every nonempty self-bounded box contains a point of the original space. -/
theorem exists_original_in_box (x : Space) (lower : Ambient)
    (h : ∀ n, lower n < x.coord n) : ∃ y : RudinDowker.Space, inclusion y ∈ box lower x.coord := by
  let b : ℕ → Ordinal.{0} := fun n ↦ ordinal (lower n) + ω₁
  have hb (n : ℕ) : b n ≤ ordinal (x.coord n) :=
    add_omegaOne_le_of_uncountable_cofinality (ordinal_lt_ordinal.2 (h n)) (x.cofinalities n)
  let y : RudinDowker.Space := {
    coord := fun n ↦ coordinate n (b n) ((hb n).trans (ordinal_le _))
    cofinalities := by
      refine ⟨2, fun n ↦ ?_⟩
      simp only [ordinal_coordinate, b, Ordinal.cof_add _ (Ordinal.omega_pos _).ne',
        Cardinal.cof_omega_one]
      exact ⟨Cardinal.aleph0_lt_aleph_one, Cardinal.aleph.strictMono (by norm_num)⟩ }
  refine ⟨y, fun n ↦ ⟨?_, ?_⟩⟩
  · apply ordinal_lt_ordinal.1
    change ordinal (lower n) < ordinal (coordinate n (b n) ((hb n).trans (ordinal_le _)))
    rw [ordinal_coordinate]
    exact lt_add_of_pos_right _ (Ordinal.omega_pos _)
  · apply ordinal_le_ordinal.1
    change ordinal (coordinate n (b n) ((hb n).trans (ordinal_le _))) ≤ ordinal (x.coord n)
    simpa only [ordinal_coordinate] using hb n

/-- The original Rudin space is dense in the unrestricted space. -/
theorem denseRange_inclusion : DenseRange inclusion := by
  change Dense (range inclusion)
  rw [dense_iff_inter_open]
  intro U hU hne
  obtain ⟨x, hx⟩ := hne
  obtain ⟨l, hxl, hlU⟩ := exists_box_self_subset hU hx
  obtain ⟨y, hy⟩ := exists_original_in_box x l (fun n ↦ (hxl n).1)
  exact ⟨inclusion y, hlU hy, mem_range_self y⟩

/-- The original inclusion is a dense embedding. -/
theorem isDenseEmbedding_inclusion : IsDenseEmbedding inclusion :=
  ⟨⟨isEmbedding_inclusion.isInducing, denseRange_inclusion⟩, inclusion_injective⟩

end TopologyByExample.RudinRealcompactification
