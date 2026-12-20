/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Laver.AgreementNodeAvoid

/-!
# Pruning to avoid all subsequent decisions

Once avoidance holds on a tail of the successors at each node,
prune below any stronger condition to make it hold at every successor
above the new stem. The property of the pruned tree is definable.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.AgreementNode

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

variable {S U B Z s t x : ZFSet.{u}}

/-- A node passes the pruning test above the stem `u` if its
last step, when taken above `u`, witnesses avoidance. -/
def Pass (M : Set ZFSet.{u}) [TransitiveModel M] (B Z S x u v : ZFSet.{u}) : Prop :=
  ∀ t ∈ S, u ⊆ t → ∀ k ∈ ZFSet.omega, v = snoc t k →
    Decides M B Z S (dom t) v x k

/-- A stronger tree which passes the test at every node above its stem. -/
def Pruned (M : Set ZFSet.{u}) [TransitiveModel M] (B Z S x V : ZFSet.{u}) : Prop :=
  ∃ u ∈ S, ((laverPoset M).Le V S ∧ IsLaverStem V u) ∧
    ∀ v ∈ V, u ⊆ v → Pass M B Z S x u v

/-- The pruning test is definable in both the stem and the node. -/
theorem definable_pass (hB : B ∈ M) (hZ : Z ∈ M) (hS : S ∈ M) (hx : x ∈ M) :
    Definable2 M (Pass M B Z S x) := by
  have h := trans (M := M)
  have hn := nonempty (M := M)
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hd : DefinablePred M (fun ρ ↦ ∃ d ∈ M, d = dom (ρ 1) ∧
      Decides M B Z S d (ρ 3) x (ρ 0)) :=
    DefinablePred.ex ((Delta0Pred.isDom h hn 2 0).and
      (((delta0_decides hB hZ 1 2 6 0 3).spec hx).spec hS)).toDefinable
  have hd' : DefinablePred M (fun ρ ↦ Decides M B Z S (dom (ρ 1)) (ρ 3) x (ρ 0)) := by
    refine hd.of_iff fun _ hρ ↦ ⟨?_, fun he ↦ ⟨_, dom_mem (hρ 1), rfl, he⟩⟩
    rintro ⟨_, _, rfl, he⟩
    exact he
  exact DefinablePred.ball_const h hS ((Delta0Pred.subset h hn 1 0).toDefinable.imp
    (DefinablePred.ball_const h hw ((definable_snoc 1 0 3).imp hd')))

/-- The pruned conditions form a definable class below `S`. -/
theorem definable_pruned (hB : B ∈ M) (hZ : Z ∈ M) (hS : IsLaverTree M S) (hx : x ∈ M) :
    Definable1 M (Pruned M B Z S x) :=
  DefinablePred.bex_const trans hS.1 ((definable2_laver_le_stem hS).and
    (DefinablePred.ball trans 1 ((Delta0Pred.subset trans nonempty 1 0).toDefinable.imp
      ((definable_pass hB hZ hS.1 hx).reindex (fun | 0 => 1 | _ => 0)))))

omit [TransitiveModel M] in
private theorem snoc_last {r k i : ZFSet.{u}} (he : snoc t k = snoc r i) :
    dom t = dom r ∧ k = i := by
  have ha : ZFSet.pair (dom t) k ∈ snoc r i := he ▸ (mem_snoc.mpr (.inl rfl))
  have hb : ZFSet.pair (dom r) i ∈ snoc t k := he.symm ▸ (mem_snoc.mpr (.inl rfl))
  rcases mem_snoc.mp ha with h | h
  · exact ZFSet.pair_inj.mp h
  rcases mem_snoc.mp hb with h' | h'
  · exact ZFSet.pair_inj.mp h'.symm
  exact (ZFSet.mem_asymm (mem_dom.mpr ⟨_, h⟩) (mem_dom.mpr ⟨_, h'⟩)).elim

/-- Every condition below `S` can be pruned once the decisions
avoid `x` at sufficiently large successors at each node of `S`
extending the stem. -/
theorem pruned_dense (hS : IsLaverTree M S) (hs : IsLaverStem S s)
    (hB : B ∈ M) (hZ : Z ∈ M) (hx : x ∈ M)
    (h : ∀ t ∈ S, s ⊆ t → Avoid M B Z S t x) (hu : (laverPoset M).Le U S) :
    ∃ V ∈ laverP M, (laverPoset M).Le V U ∧ Pruned M B Z S x V := by
  obtain ⟨hU, -, hus⟩ := laverPoset_le_iff.mp hu
  obtain ⟨u, hr⟩ := hU.2.2.2
  have hsu := hr.subset_of_tree_subset hS.2.1 hus hs
  have huM := trans hU.1 hr.1
  have hd : Definable1 M (Pass M B Z S x u) := (definable_pass hB hZ hS.1 hx).spec huM
  have hp : Pass M B Z S x u u := by
    intro t _ hut k _ he
    have hmem : ZFSet.pair (dom t) k ∈ u := he.symm ▸ mem_snoc.mpr (.inl rfl)
    exact (ZFSet.mem_irrefl _ (mem_dom.mpr ⟨_, hut hmem⟩)).elim
  obtain ⟨V, hv, hvu, hall⟩ := laver_prune hU hr hd hp fun t ht hut _ N hN ↦ by
    obtain ⟨d, hd, he⟩ := h t (hus ht) (fun _ hm ↦ hut (hsu hm))
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hd
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hN
    obtain ⟨k, hk, hnk, hkt⟩ := hr.2.2 _ ht hut _ (zfNat_mem_omega (max i j))
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    have hl := zfNat_mem_iff.mp hnk
    have hk := zfNat_mem_omega.{u} k
    have hdec := he _ hk (zfNat_subset_iff.mpr (by omega)) _ (hus hkt) rfl
    refine ⟨_, hk, zfNat_mem_iff.mpr (by omega), hkt, ?_⟩
    intro r _ _ l _ eq
    obtain ⟨he, rfl⟩ := snoc_last eq
    rw [← he]
    exact hdec
  exact ⟨V, hv.mem_left, hv, u, hus hr.1, ⟨hv.trans hu, hvu⟩, hall⟩

end TopologyByExample.Forcing.AgreementNode
