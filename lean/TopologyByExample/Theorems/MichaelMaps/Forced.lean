/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MichaelMaps.Perturb
public import Mathlib.Order.Filter.AtTopBot.Tendsto

/-!
# A height forced by odd-digit perturbations

Consider a closed part of the graph projecting onto all binary sequences.
At points with finite support and no positive isolated height in that part,
turn on a late odd digit. The only remaining height is zero, so the
original point must have height zero as well.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.MichaelMaps

open scoped OnePoint

variable {L : Set (Bits × Height)}

/-- No positive isolated height of the given graph occurs at this point. -/
def avoidsRows (L : Set (Bits × Height)) (x : Bits) : Prop :=
  ∀ i : ℕ, (x, ((i + 1 : ℕ) : Height)) ∉ L

/-- A finite-support point in the plane with no positive isolated height. -/
def core (L : Set (Bits × Height)) : Set Bits :=
  {x | x ∈ plane ∧ x ∉ frequent ∧ avoidsRows L x}

theorem isClosed_height (hl : IsClosed L) (z : Height) :
    IsClosed {x : Bits | (x, z) ∈ L} :=
  hl.preimage (continuous_id.prodMk continuous_const)

theorem core_nonempty (hs : L ⊆ exampleGraph) : (core L).Nonempty := by
  let x : Bits := fun _ ↦ false
  refine ⟨x, fun _ ↦ Bool.false_ne_true, fun hx ↦ ?_, fun i hi ↦ ?_⟩
  · obtain ⟨_, _, he⟩ := hx 0
    exact Bool.false_ne_true he
  · obtain ⟨_, _, _, _, he⟩ := at_height.mp (hs hi)
    exact Bool.false_ne_true he

/-- At a point of the core, all sufficiently late single-digit changes
continue to avoid every positive isolated height. -/
theorem turn_avoids (hl : IsClosed L) (hs : L ⊆ exampleGraph)
    {x : Bits} (hx : x ∈ core L) :
    ∀ᶠ n in atTop, avoidsRows L (turn x n) := by
  obtain ⟨N, hn⟩ := uniform_bound hx.2.1
  have h : ∀ᶠ n in atTop, ∀ i ∈ Iic N, (turn x n, ((i + 1 : ℕ) : Height)) ∉ L :=
    (eventually_all_finite (finite_Iic _)).mpr fun i _ ↦
      (tendsto_turn x).eventually ((isClosed_height hl _).isOpen_compl.eventually_mem
        (hx.2.2 i))
  filter_upwards [h] with n ht
  exact fun i hi ↦ ht i (hn _ _ (at_height.mp (hs hi)).2) hi

theorem zero_forced (hl : IsClosed L) (hs : L ⊆ exampleGraph) (hc : Prod.fst '' L = univ) :
    core L ⊆ {x | (x, ((0 : ℕ) : Height)) ∈ L} := by
  intro x hx
  have ht : Tendsto (fun n : ℕ ↦ 2 * n + 1) atTop atTop :=
    tendsto_atTop_mono (f := id) (by intro n; simp; omega) tendsto_id
  apply (isClosed_height hl _).mem_of_tendsto ((tendsto_turn x).comp ht)
  filter_upwards [ht.eventually (turn_avoids hl hs hx)] with n hn
  let y := turn x (2 * n + 1)
  have he : ∃ z, (y, z) ∈ L := by
    obtain ⟨⟨u, z⟩, hu, hy⟩ := hc.symm.subset (mem_univ y)
    exact ⟨z, (show u = y from hy) ▸ hu⟩
  rcases OnePoint.exists.mp he with h | ⟨k, hk⟩
  · exact (turn_odd x n (at_limit.mp (hs h))).elim
  · cases k with
    | zero => exact hk
    | succ i => exact (hn i hk).elim

end TopologyByExample.MichaelMaps
