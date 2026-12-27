/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeakMoreSlots
public import Mathlib.Order.Filter.Cofinite
public import Mathlib.Topology.Compactness.Compact

/-!
# Clopen tests on disjoint rows

At one row, no tuple can differ in activity at all its positions.
Across the rows, any one finite change per row gives a compact set
when the centre is included.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct.Switch

namespace Row

variable {D I G : Type} [One G] {L : Set I} (e : D × ℕ ↪ I)

variable (G L) in
/-- All slots before `n` have changed activity in row `d`. -/
def test (d : D) (n : ℕ) : Set (Mixed G L) :=
  {x | ∀ k < n, x ∈ moved G L (e (d, k))}

theorem test_anti (d : D) : Antitone (test G L e d) :=
  fun _ _ h _ hx k hk ↦ hx k (hk.trans_le h)

theorem escapes (x : Mixed G L) (d : D) : ∃ n : ℕ, x ∉ test G L e d n := by
  have hi : Function.Injective (fun k ↦ e (d, k)) :=
    fun _ _ h ↦ congrArg Prod.snd (e.injective h)
  obtain ⟨k, hk⟩ := ((supp_finite x).preimage hi.injOn).infinite_compl.nonempty
  have he : x.val (e (d, k)) = base G L (e (d, k)) := not_ne_iff.mp hk
  exact ⟨k + 1, fun h ↦ h k k.lt_succ_self ((congrArg active he).trans (active_base _ _))⟩

variable (G L) in
/-- Reverse the tests exactly on the first `n` places of row `d`. -/
def point (d : D) (n : ℕ) : Mixed G L :=
  flipped G L ((finite_Iio n).image fun k ↦ e (d, k))

theorem point_moved (d : D) (n : ℕ) (i : I) :
    point G L e d n ∈ moved G L i ↔ ∃ k < n, e (d, k) = i :=
  flipped_moved _

theorem point_test (d : D) (n : ℕ) : point G L e d n ∈ test G L e d n :=
  fun k hk ↦ (point_moved e _ _ _).mpr ⟨k, hk, rfl⟩

variable [TopologicalSpace G]

theorem test_clopen (d : D) (n : ℕ) : IsClopen (test G L e d n) := by
  have he : test G L e d n = ⋂ k ∈ Iio n, moved G L (e (d, k)) := by
    ext
    simp only [test, mem_ofPred_eq, mem_iInter, mem_Iio]
  rw [he]
  exact (finite_Iio n).isClopen_biInter fun _ _ ↦ moved_clopen _

theorem compact_escapes (d : D) {K : Set (Mixed G L)} (hk : IsCompact K) :
    ∀ᶠ n in atTop, K ⊆ (test G L e d n)ᶜ := by
  have hm : Monotone (fun n ↦ (test G L e d n)ᶜ) :=
    fun _ _ h ↦ compl_subset_compl.mpr (test_anti e d h)
  obtain ⟨n, hn⟩ := hk.elim_directed_cover (fun n ↦ (test G L e d n)ᶜ)
    (fun n ↦ (test_clopen e d n).isClosed.isOpen_compl)
    (fun x _ ↦ mem_iUnion.mpr (escapes e x d)) hm.directed_le
  exact (eventually_ge_atTop n).mono fun _ h ↦ hn.trans (hm h)

theorem compact_points (N : D → ℕ) :
    IsCompact (insert (centre G L) (range fun d ↦ point G L e d (N d))) := by
  apply Tendsto.isCompact_insert_range_of_cofinite
  apply tendsto_of_eventually_equal
  intro i
  by_cases h : i ∈ range e
  · obtain ⟨⟨d, k⟩, rfl⟩ := h
    filter_upwards [eventually_cofinite_ne d] with p hp
    exact flipped_out _ (by rintro ⟨j, _, he⟩; exact hp (congrArg Prod.fst (e.injective he)))
  exact Eventually.of_forall fun _ ↦ flipped_out _ (by rintro ⟨k, _, hk⟩; exact h ⟨_, hk⟩)

end Row

end TopologyByExample.WeakProduct.Switch
