/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.CompletelyBaire
public import TopologyByExample.Theorems.SeparationMore
import all TopologyByExample.Theorems.PointGames

/-!
# Strong Choquet strategies on Gδ subspaces

Simulate an ambient play, narrowing the marked neighbourhood at
each inning to the next open set defining the subspace. In particular,
every closed subspace is Baire if all closed sets are Gδ.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

namespace Choquet

section Simulation

variable {X : Type*} {S : Set X} (O : ℕ → Set X)
  (V : (n : ℕ) → (Fin n → X × Set X) → X × Set X → Set X)

/-- Last ambient reply, with no restriction at the opening. -/
private def previous : (n : ℕ) → (Fin n → X × Set X) → Set X
  | 0, _ => univ
  | n + 1, t => V n (t ∘ Fin.castSucc) (t (Fin.last n))

/-- At inning n, ensure any common point will belong to O n. -/
private def move (n : ℕ) (t : Fin n → X × Set X) (p : S × Set S) : X × Set X :=
  (p.1.val, {x | ∀ h : x ∈ S, (⟨x, h⟩ : S) ∈ p.2} ∩ O n ∩ previous V n t)

/-- Reconstruct the ambient marked moves from the relative moves. -/
private def history : (n : ℕ) → (Fin n → S × Set S) → Fin n → X × Set X
  | 0, _ => Fin.elim0
  | n + 1, t => Fin.snoc (α := fun _ ↦ X × Set X) (history n (t ∘ Fin.castSucc))
      (move O V n (history n (t ∘ Fin.castSucc)) (t (Fin.last n)))

private theorem past_history (p : ℕ → S × Set S) (n : ℕ) :
    history O V n (past p n) =
      past (fun j ↦ move O V j (history O V j (past p j)) (p j)) n := by
  induction n with
  | zero => exact funext fun j ↦ j.elim0
  | succ n ih =>
    have hc : past p (n + 1) ∘ Fin.castSucc = past p n := rfl
    funext j
    refine Fin.lastCases ?_ (fun i ↦ ?_) j
    · simp only [history, Fin.snoc_last, hc]
      rfl
    · simp only [history, Fin.snoc_castSucc, hc]
      rw [ih]
      rfl

end Simulation

variable {X : Type*} [TopologicalSpace X]

/-- Strong Choquet is inherited by arbitrary Gδ subspaces. -/
theorem subspace [h : StronglyChoquetSpace X] {S : Set X} (hs : IsGδ S) :
    StronglyChoquetSpace S := by
  classical
  obtain ⟨O, ho, he⟩ := isGδ_iff_eq_iInter_nat.mp hs
  obtain ⟨V, hv, hw⟩ := h.out
  let R (n : ℕ) (t : Fin n → S × Set S) (p : S × Set S) :=
    (Subtype.val : S → X) ⁻¹' interior
      (V n (history O V n t) (move O V n (history O V n t) p))
  have hm (n) (t : Fin n → S × Set S) (p : S × Set S) (hp : p.2 ∈ 𝓝 p.1)
      (hr : previous V n (history O V n t) ∈ 𝓝 p.1.val) :
      (move O V n (history O V n t) p).2 ∈ 𝓝 p.1.val := by
    refine inter_mem (inter_mem ?_ ((ho n).mem_nhds ?_)) hr
    · rw [nhds_subtype] at hp
      obtain ⟨W, hW, hsub⟩ := mem_comap.mp hp
      exact mem_of_superset hW fun x hx hx' ↦ hsub (show (⟨x, hx'⟩ : S).val ∈ W from hx)
    exact mem_iInter.mp (he ▸ p.1.property : p.1.val ∈ ⋂ n, O n) n
  refine ⟨fun n t p ↦ if previous V n (history O V n t) ∈ 𝓝 p.1.val then R n t p else p.2,
    fun n t p hp ↦ ?_, fun p hp hn ↦ ?_⟩
  · beta_reduce
    split_ifs with hr
    · obtain ⟨h₁, h₂⟩ := hv n (history O V n t) (move O V n (history O V n t) p)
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
      have hx' : (p (n + 1)).1.val ∈ interior (V n (history O V n (past p n)) (q n)) := hx
      rw [hq] at hx' ⊢
      exact mem_interior_iff_mem_nhds.mp hx'
  obtain ⟨y, hy⟩ := hw q (fun n ↦ hm n _ _ (hp n) (hr n)) fun n y hy ↦ by
    have : y ∈ previous V (n + 1) (history O V (n + 1) (past p (n + 1))) := hy.2
    rw [hq] at this
    exact this
  have hy' : y ∈ S := he.symm ▸ mem_iInter.mpr fun n ↦ (hy n).1.2
  exact ⟨⟨y, hy'⟩, fun n ↦ (hy n).1.1 hy'⟩

/-- No separation axiom is needed. -/
theorem completely_baire [GDeltaSpace X] [StronglyChoquetSpace X] :
    CompletelyBaire X := by
  intro F hf
  have := subspace (GDeltaSpace.out hf)
  exact StronglyChoquetSpace.baire

end Choquet

end TopologyByExample.LuzinResolution
