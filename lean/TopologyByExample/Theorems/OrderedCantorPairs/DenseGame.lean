/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PointGames
import all TopologyByExample.Theorems.PointGames
import all TopologyByExample.Theorems.ChoquetGDelta

/-!
# The strong Choquet game on Gδ-dense subspaces

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OrderedCantorPairs

open LuzinResolution.Choquet

variable {X : Type*} [TopologicalSpace X]

/-- Every subset meeting all nonempty ambient Gδ sets inherits the
strong Choquet property. The ambient strategy is simulated by lifting
relative moves and feeding it the interior of each previous reply. -/
theorem strong_dense [h : StronglyChoquetSpace X] {S : Set X}
    (hs : ∀ D : Set X, IsGδ D → D.Nonempty → (S ∩ D).Nonempty) :
    StronglyChoquetSpace S := by
  classical
  obtain ⟨W, hw, win⟩ := h.out
  let O := fun _ : ℕ ↦ (univ : Set X)
  let V := fun n t p ↦ interior (W n t p)
  let R (n : ℕ) (t : Fin n → S × Set S) (p : S × Set S) :=
    (Subtype.val : S → X) ⁻¹' V n (history O V n t) (move O V n (history O V n t) p)
  have hm (n) (t : Fin n → S × Set S) (p : S × Set S) (hp : p.2 ∈ 𝓝 p.1)
      (hr : previous V n (history O V n t) ∈ 𝓝 p.1.val) :
      (move O V n (history O V n t) p).2 ∈ 𝓝 p.1.val := by
    refine inter_mem (inter_mem ?_ univ_mem) hr
    rw [nhds_subtype] at hp
    obtain ⟨U, hU, hsub⟩ := mem_comap.mp hp
    exact mem_of_superset hU fun x hx hx' ↦ hsub (show (⟨x, hx'⟩ : S).val ∈ U from hx)
  refine ⟨fun n t p ↦ if previous V n (history O V n t) ∈ 𝓝 p.1.val then R n t p else p.2,
    fun n t p hp ↦ ?_, fun p hp hn ↦ ?_⟩
  · beta_reduce
    split_ifs with hr
    · obtain ⟨h₁, h₂⟩ := hw n (history O V n t) (move O V n (history O V n t) p)
        (hm n t p hp hr)
      exact ⟨continuous_subtypeVal.continuousAt.preimage_mem_nhds (interior_mem_nhds.mpr h₁),
        fun x hx ↦ (h₂ (interior_subset hx)).1.1 x.property⟩
    exact ⟨hp, Subset.rfl⟩
  let q (n : ℕ) := move O V n (history O V n (past p n)) (p n)
  have hq (n) : history O V n (past p n) = past q n := past_history O V p n
  have hr (n) : previous V n (history O V n (past p n)) ∈ 𝓝 (p n).1.val := by
    induction n with
    | zero => exact univ_mem
    | succ n ih =>
      have hx := hn n (mem_of_mem_nhds (hp (n + 1)))
      beta_reduce at hx
      rw [ite_eq_left ih] at hx
      have hx' : (p (n + 1)).1.val ∈ V n (history O V n (past p n)) (q n) := hx
      rw [hq] at hx' ⊢
      exact isOpen_interior.mem_nhds hx'
  have hlegal : ∀ n, (q n).2 ∈ 𝓝 (q n).1 := fun n ↦ hm n _ _ (hp n) (hr n)
  let D := fun n ↦ V n (past q n) (q n)
  have hnext (n : ℕ) : (q (n + 1)).2 ⊆ D n := by
    intro y hy
    have : y ∈ previous V (n + 1) (history O V (n + 1) (past p (n + 1))) := hy.2
    rw [hq] at this
    exact this
  obtain ⟨y, hy⟩ := win q hlegal fun n ↦ (hnext n).trans interior_subset
  obtain ⟨z, hz, hz'⟩ := hs (⋂ n, D n) (IsGδ.iInter_of_isOpen fun _ ↦ isOpen_interior)
    ⟨y, mem_iInter.mpr fun n ↦ hnext n (hy _)⟩
  exact ⟨⟨z, hz⟩, fun n ↦ ((hw n _ _ (hlegal n)).2
    (interior_subset (mem_iInter.mp hz' n))).1.1 hz⟩

end TopologyByExample.OrderedCantorPairs
