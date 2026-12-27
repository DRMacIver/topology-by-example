/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedGluing.Crossing
import TopologyByExample.Theorems.InjectiveChoice
import Mathlib.Tactic.Linarith

/-!
# Splitting a complete row of midpoints

A row wholly above the boundary cuts the seed when all its midpoints
are removed. The midpoints are closed discrete. Splitting their
coordinates into two dense families retains generic-ray constancy
after removing either one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.ConnectedGluing

open Conj5ThinSeed

/-- Every dense family in a perfect second-countable T₁ space splits
into two dense subfamilies. -/
theorem split_dense {Y I : Type*} [TopologicalSpace Y] [T1Space Y] [PerfectSpace Y]
    [SecondCountableTopology Y] {g : I → Y} (hg : DenseRange g) :
    ∃ S : Set I, Dense (g '' S) ∧ Dense (g '' Sᶜ) := by
  obtain ⟨B, hc, he, hb⟩ := exists_countable_basis Y
  have := hc.to_subtype
  have hi (u : B) : (g ⁻¹' u.val).Infinite := by
    intro hf
    have hn : u.val.Nonempty := ne_empty_iff_nonempty.mp fun h ↦ he (h ▸ u.property)
    obtain ⟨y, ⟨⟨i, rfl⟩, hy⟩, hyu⟩ :=
      (hg.sdiff_finite (hf.image g)).exists_mem_open (hb.isOpen u.property) hn
    exact hy ⟨i, hyu, rfl⟩
  obtain ⟨f, hf, hm⟩ := exists_injective_choice_of_countable
    (fun p : B × Bool ↦ g ⁻¹' p.1.val) (fun p ↦ hi p.1)
  refine ⟨range (fun u ↦ f (u, true)), hb.dense_iff.mpr ?_, hb.dense_iff.mpr ?_⟩
  · intro U hu _
    let u : B := ⟨U, hu⟩
    exact ⟨_, hm (u, true), _, ⟨u, rfl⟩, rfl⟩
  · intro U hu _
    let u : B := ⟨U, hu⟩
    refine ⟨_, hm (u, false), _, ?_, rfl⟩
    rintro ⟨w, h⟩
    exact Bool.false_ne_true (congrArg Prod.snd (hf h)).symm

/-- A row whose lower endpoint is above the boundary at every coordinate. -/
structure HighRow (d : StripData) where
  /-- The row index. -/
  n : ℕ
  /-- Strict vertical separation. -/
  high : ∀ c, d.upper 0 c < d.lower n c

namespace HighRow

variable {d : StripData}

/-- Vertical density and uniformly bounded oscillation supply a high row. -/
theorem exists_row (d : StripData) : Nonempty (HighRow d) := by
  let x := d.coordinate (0, 0)
  obtain ⟨n, t, ht, hrow⟩ := d.vertical_dense x (d.upper 0 x + 3) (d.upper 0 x + 4)
    (by linarith)
  refine ⟨⟨n, fun c ↦ ?_⟩⟩
  have h₁ : dist (d.upper 0 c) (d.upper 0 x) ≤ 1 :=
    d.vertical_bound 0 (c, _) ⟨d.lower_le_upper 0 c, le_rfl⟩
      (x, _) ⟨d.lower_le_upper 0 x, le_rfl⟩
  have h₂ : dist t (d.lower n c) ≤ 1 :=
    d.vertical_bound n (x, t) hrow (c, _) ⟨le_rfl, d.lower_le_upper n c⟩
  rw [Real.dist_eq] at h₁ h₂
  linarith [ht.1, (le_abs_self _).trans h₁, (le_abs_self _).trans h₂]

variable (r : HighRow d)

/-- A high row is internal. -/
theorem internal : r.n ≠ 0 := by
  intro h
  have hp := r.high (d.coordinate (0, 0))
  rw [h] at hp
  exact hp.not_ge (d.lower_le_upper _ _)

/-- The midpoints of the row viewed as points of the thin seed. -/
def mid (k : ℕ) : d.Space :=
  ⟨d.port (r.n, k), internal_midpoint r.internal
    ((r.high _).trans (d.lower_lt_midpoint (r.n, k)))⟩

/-- The midpoints do not lie among the boundary ports. -/
theorem mid_not_boundary (k : ℕ) : r.mid k ∉ range d.boundaryPort := by
  rintro ⟨l, he⟩
  have hc : d.coordinate (0, l) = d.coordinate (r.n, k) := congrArg d.projection he
  exact r.internal (congrArg Prod.fst (d.coordinate_injective hc).symm)

private theorem mid_range : range r.mid = Subtype.val ⁻¹' d.ports r.n := by
  ext x
  constructor
  · rintro ⟨k, rfl⟩
    exact ⟨k, rfl⟩
  · rintro ⟨k, hk⟩
    exact ⟨k, Subtype.ext hk⟩

/-- All midpoints of a high row together form a discrete subset. -/
theorem discrete : IsDiscrete (range r.mid) := by
  rw [r.mid_range]
  exact (d.isDiscrete_ports r.n).preimage continuous_subtypeVal.continuousOn Subtype.val_injective

/-- The midpoint set is closed in the thin seed. -/
theorem closed : IsClosed (range r.mid) := by
  have he : range r.mid = Subtype.val ⁻¹' d.row r.n := by
    ext x
    constructor
    · rintro ⟨k, rfl⟩
      exact d.port_mem_row (r.n, k)
    · intro hx
      rw [r.mid_range]
      exact d.mem_ports_of_mem_strip_row (d.thin_subset_strip x.property) hx
  rw [he]
  exact (d.compact_band r.n).isClosed.preimage continuous_subtypeVal

/-- The open part of the seed above the high row. -/
def above : Set d.Space := {x | d.upper r.n x.val.1 < x.val.2}

/-- Points of the seed above or on the high row. -/
def fromRow : Set d.Space := {x | d.lower r.n x.val.1 ≤ x.val.2}

/-- The strict upper region is open. -/
theorem open_above : IsOpen r.above := by
  have h := (d.upper_semicontinuous r.n).IsClosed_hypograph.isOpen_compl
  have ho : IsOpen {p : Ambient | d.upper r.n p.1 < p.2} := by
    simpa only [compl_ofPred, not_le] using h
  exact ho.preimage continuous_subtypeVal

/-- The weak upper region is closed. -/
theorem closed_fromRow : IsClosed r.fromRow :=
  (d.lower_semicontinuous r.n).isClosed_epigraph.preimage continuous_subtypeVal

/-- Strict and weak upper regions differ exactly at the midpoints. -/
theorem above_iff (x : d.Space) :
    x ∈ r.above ↔ x ∈ r.fromRow ∧ x ∉ range r.mid := by
  constructor
  · intro hx
    refine ⟨(d.lower_le_upper _ _).trans (le_of_lt hx), ?_⟩
    rintro ⟨k, rfl⟩
    exact (d.midpoint_lt_upper (r.n, k)).not_ge (le_of_lt hx)
  · rintro ⟨hx, hs⟩
    by_contra hn
    apply hs
    rw [r.mid_range]
    exact d.mem_ports_of_mem_strip_row (d.thin_subset_strip x.property)
      ⟨hx, le_of_not_gt hn⟩

/-- The high row and all higher points avoid the boundary ports. -/
theorem boundary_below (k : ℕ) : d.boundaryPort k ∉ r.fromRow :=
  fun h ↦ ((d.midpoint_lt_upper (0, k)).trans (r.high _)).not_ge h

/-- There are points strictly above the selected row. -/
theorem nonempty_above : r.above.Nonempty := by
  have : Nonempty Horizontal := ⟨d.coordinate (0, 0)⟩
  obtain ⟨c, hc⟩ := (d.dense_genericCoordinates countable_empty).nonempty
  obtain ⟨t, ht, htc⟩ := (d.dense_generic_fiber hc).exists_mem_open
    isOpen_Ioi (show (Ioi (d.upper r.n c)).Nonempty from nonempty_Ioi)
  have ht0 : d.upper 0 c < t :=
    ((r.high c).trans_le (d.lower_le_upper _ _)).trans htc
  exact ⟨⟨(c, t), (d.genericPoints_subset (F := ∅) ⟨ht, ht0, hc⟩).1⟩, htc⟩

/-- Removing a family of midpoints from a high row. -/
def removed (S : Set ℕ) : Set Ambient := (fun k ↦ d.port (r.n, k)) '' S

/-- Each removal here is countable. -/
theorem countable_removed (S : Set ℕ) : (r.removed S).Countable := S.to_countable.image _

/-- A midpoint is removed exactly when its index belongs to the chosen set. -/
theorem mem_removed (S : Set ℕ) (n k : ℕ) :
    d.port (n, k) ∈ r.removed S ↔ n = r.n ∧ k ∈ S := by
  constructor
  · rintro ⟨l, hl, he⟩
    have h : (r.n, l) = (n, k) := d.coordinate_injective (congrArg Prod.fst he)
    cases h
    exact ⟨rfl, hl⟩
  · rintro ⟨rfl, hk⟩
    exact ⟨k, hk, rfl⟩

private theorem survives {S : Set ℕ} (hd : Dense ((fun k ↦ d.coordinate (r.n, k)) '' Sᶜ)) :
    Survives d (r.removed S) := by
  intro n _ U hu hn
  by_cases h : n = r.n
  · subst n
    obtain ⟨_, ⟨k, hk, rfl⟩, hx⟩ := hd.exists_mem_open hu hn
    exact ⟨k, hx, fun e ↦ hk ((r.mem_removed _ _ _).mp e).2⟩
  · obtain ⟨k, hk⟩ := (d.dense_coordinate n).exists_mem_open hu hn
    exact ⟨k, hk, fun e ↦ h ((r.mem_removed _ _ _).mp e).1⟩

/-- A midpoint partition for which either separate deletion permits crossing. -/
theorem halves : ∃ S : Set ℕ, Survives d (r.removed S) ∧ Survives d (r.removed Sᶜ) := by
  have : PerfectSpace Horizontal := Conj5CantorCenters.cantor_perfectSpace
  obtain ⟨S, hS, hT⟩ := split_dense (d.dense_coordinate r.n)
  exact ⟨S, r.survives hT, r.survives (by rwa [compl_compl])⟩

end HighRow

end TopologyByExample.ConnectedGluing
