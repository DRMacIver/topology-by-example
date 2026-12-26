/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Run

/-!
# The limit of a run

Each task is met above every entry that appears in the limit.
This allows a single promise to be protected separately at countably
many nodes. Additional entries may be inserted at the limit.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreePromises

open TransitiveModel ProperIteration ENS

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S : System V}
  {θ K L h U p q a b t w : ZFSet.{u}}
  {W : ZFSet.{u}} {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} {z : ZFSet.{u}}

/-- A task is attained between a paired condition contained in the limit and
a bound covering the limit. An arbitrary entry may be required to have
already appeared by this stage. -/
def Attains (S : System V) (K h U z : ZFSet.{u})
    (R : ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ x, ∃ p ∈ side S K, ∃ a ∈ U, both h p ⊆ z ∧ z ⊆ a ∧
    (x ∈ z → x ∈ both h p) ∧ R p a

namespace Frame

variable (B : Frame S θ K L h U)

include B

/-- The union and its guarantees, before applying the admission tests. -/
theorem fuse (T : Tasks S K h U W R) (hp : p ∈ side S K) :
    ∃ z ∈ V, IsCountableIn V z ∧ z ⊆ S.base ∧ p ⊆ z ∧
      ∀ i ∈ W, Attains S K h U z (R i) := by
  obtain ⟨P, A, I, z, hv, hs, he, hz, hc, ha, hb, ht, hw⟩ := B.run T hp
  have grow (i j : ℕ) (hij : i ≤ j) : both h (P i) ⊆ both h (P j) := by
    induction j, hij using Nat.le_induction with
    | base => exact fun _ hx ↦ hx
    | succ j _ ih => exact fun _ hx ↦ B.grow (hc j) (hc (j + 1)) (ht j).1 (ih hx)
  have shrink (i j : ℕ) (hij : i ≤ j) : A j ⊆ A i := by
    induction j, hij using Nat.le_induction with
    | base => exact fun _ hx ↦ hx
    | succ j _ ih => exact fun _ hx ↦ ih ((ht j).2.1 hx)
  have inside (i : ℕ) : z ⊆ A i := by
    intro x hx
    obtain ⟨j, hj⟩ := (he x).mp hx
    rcases le_total i j with hij | hji
    · exact shrink i j hij (hb j hj)
    exact hb i (grow j i hji hj)
  have hK := B.iso.left
  have hL := B.iso.right
  refine ⟨z, hv, isCountableIn_of_subset hv (union_mem hK.1 hL.1) hs
    (isCountableIn_union hK.1 hL.1 hK.2.1 hL.2.1), ?_, ?_, ?_⟩
  · intro x hx
    obtain ⟨n, hn⟩ := (he x).mp hx
    obtain ⟨hk, hq⟩ := ZFSet.mem_inter.mp (hc n)
    have hi : apply h (P n) ∈ S.poset.P := B.fixed ▸ (B.iso.mem_iff hk B.left).mp hq
    exact (ZFSet.mem_union.mp hn).elim (fun h ↦ (S.mem_conds.mp hq).2.1 h)
      (fun h ↦ (S.mem_conds.mp hi).2.1 h)
  · intro x hx
    exact (he x).mpr ⟨0, ZFSet.mem_union.mpr (.inl (hz.symm ▸ hx))⟩
  intro i hi x
  obtain ⟨m, hm⟩ : ∃ m, x ∈ z → x ∈ both h (P m) := by
    by_cases hx : x ∈ z
    · obtain ⟨m, hm⟩ := (he x).mp hx
      exact ⟨m, fun _ ↦ hm⟩
    exact ⟨0, fun h ↦ (hx h).elim⟩
  obtain ⟨n, hn, rfl⟩ := hw i hi m
  exact ⟨_, hc (n + 1), _, ha (n + 1), fun y hy ↦ (he y).mpr ⟨_, hy⟩, inside _,
    fun hx ↦ grow m (n + 1) (by omega) (hm hx), (ht n).2.2⟩

/-- Meeting the dense tasks suffices for paired total genericity of every
admissible extension of the union. -/
theorem paired (hq : q ∈ S.poset.P) (hs : z ⊆ q)
    (hm : ∀ D ∈ K, D ⊆ S.poset.P → S.poset.IsDense D →
      Attains S K h U z (fun p _ ↦ p ∈ D)) : PairedMaster S.poset K h q := by
  intro D hd hsub hden
  obtain ⟨p, hp, -, -, hb, -, -, he⟩ := hm D hd hsub hden ∅
  obtain ⟨hk, hc⟩ := ZFSet.mem_inter.mp hp
  have hi : apply h p ∈ S.poset.P := B.fixed ▸ (B.iso.mem_iff hk B.left).mp hc
  exact ⟨p, he, hk, S.le_iff.mpr ⟨hq, hc, fun _ hx ↦ hs (hb (ZFSet.mem_union.mpr (.inl hx)))⟩,
    S.le_iff.mpr ⟨hq, hi, fun _ hx ↦ hs (hb (ZFSet.mem_union.mpr (.inr hx)))⟩⟩

end Frame

end TopologyByExample.Forcing.TreePromises
