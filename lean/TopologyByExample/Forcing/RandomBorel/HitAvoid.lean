/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Laver.AgreementNodeAvoid
public import TopologyByExample.Forcing.RandomBorel.HitThin

/-!
# Avoiding a hit relation at the nodes of a Laver tree

Conditions of Laver forcing decide lists of values for the coordinate given by the next entry of the
generic real. We define what it means that the lists at the large successors of a node contain no
value which hits `x`. If this holds at all nodes, then below each condition some condition has this
property at all successors above its stem.

The arguments adapt those for families of functions written by Codex (OpenAI's AI model) under the
direction of David R. MacIver. This file was written by Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.LaverHits

open TransitiveModel AgreementNode

variable {M : Set ZFSet.{u}} [TransitiveModel M]

variable {H X T S U s t x B Z C : ZFSet.{u}}

/-- The subtree at an immediate successor is contained in a deciding
condition whose list contains no value which hits `x` at `k`. -/
def Decides (M : Set ZFSet.{u}) [TransitiveModel M] (H B Z V n u x k : ZFSet.{u}) : Prop :=
  ∃ W ∈ laverP M, laverSubtree V u ⊆ W ∧ ∃ a ∈ B,
    ZFSet.pair n (ZFSet.pair W (ZFSet.pair k a)) ∈ Z ∧
      ∀ i ∈ ZFSet.omega, Hits H n x k i → i ∉ a

/-- At every sufficiently large immediate successor of `t` retained
in `V`, no value on the decided list hits `x`. -/
def Avoid (M : Set ZFSet.{u}) [TransitiveModel M] (H B Z V t x : ZFSet.{u}) : Prop :=
  ∃ N ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, N ⊆ k → ∀ u ∈ V, u = snoc t k →
    Decides M H B Z V (dom t) u x k

/-- Existence of a decision witnessing a miss at a specified successor. -/
theorem delta0_decides (hH : H ∈ M) (hB : B ∈ M) (hZ : Z ∈ M) (V n u x k : ℕ) :
    Delta0Pred M fun ρ ↦ Decides M H B Z (ρ V) (ρ n) (ρ u) (ρ x) (ρ k) := by
  have h := trans (M := M)
  have hn := nonempty (M := M)
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  exact Delta0Pred.bex_const h laverP_mem
    ((delta0_subtree (V + 1) (u + 1) 0).and (Delta0Pred.bex_const h hB
      ((delta0_decision hZ (n + 2) 1 (k + 2) 0).and (Delta0Pred.ball_const h hw
        ((delta0_decision hH (n + 3) (x + 3) (k + 3) 0).imp (Delta0Pred.mem hn 0 1).not)))))

/-- Definability with the condition, node and branch all varying. -/
theorem definable_avoid (hH : H ∈ M) (hB : B ∈ M) (hZ : Z ∈ M) (V t x : ℕ) :
    DefinablePred M fun ρ ↦ Avoid M H B Z (ρ V) (ρ t) (ρ x) := by
  have h := trans (M := M)
  have hn := nonempty (M := M)
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hd : DefinablePred M (fun ρ ↦ ∃ d ∈ M, d = dom (ρ t) ∧
      ∃ N ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, N ⊆ k →
      ∀ u ∈ ρ V, u = snoc (ρ t) k → Decides M H B Z (ρ V) d u (ρ x) k) :=
    DefinablePred.ex ((Delta0Pred.isDom h hn (t + 1) 0).toDefinable.and
      (DefinablePred.bex_const h hw (DefinablePred.ball_const h hw
        ((Delta0Pred.subset h hn 1 0).toDefinable.imp (DefinablePred.ball h (V + 3)
          ((definable_snoc (t + 4) 1 0).imp
            (delta0_decides hH hB hZ (V + 4) 3 0 (x + 4) 1).toDefinable))))))
  refine hd.of_iff fun _ hρ ↦ ⟨?_, fun he ↦ ⟨_, dom_mem (hρ t), rfl, he⟩⟩
  rintro ⟨_, _, rfl, he⟩
  exact he
/-- A node passes the pruning test above the stem `u` if its
last step, when taken above `u`, witnesses avoidance. -/
def Pass (M : Set ZFSet.{u}) [TransitiveModel M] (H B Z S x u v : ZFSet.{u}) : Prop :=
  ∀ t ∈ S, u ⊆ t → ∀ k ∈ ZFSet.omega, v = snoc t k →
    Decides M H B Z S (dom t) v x k

/-- A stronger tree which passes the test at every node above its stem. -/
def Pruned (M : Set ZFSet.{u}) [TransitiveModel M] (H B Z S x V : ZFSet.{u}) : Prop :=
  ∃ u ∈ S, ((laverPoset M).Le V S ∧ IsLaverStem V u) ∧
    ∀ v ∈ V, u ⊆ v → Pass M H B Z S x u v

/-- The pruning test is definable in both the stem and the node. -/
theorem definable_pass (hH : H ∈ M) (hB : B ∈ M) (hZ : Z ∈ M) (hS : S ∈ M) (hx : x ∈ M) :
    Definable2 M (Pass M H B Z S x) := by
  have h := trans (M := M)
  have hn := nonempty (M := M)
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hd : DefinablePred M (fun ρ ↦ ∃ d ∈ M, d = dom (ρ 1) ∧
      Decides M H B Z S d (ρ 3) x (ρ 0)) :=
    DefinablePred.ex ((Delta0Pred.isDom h hn 2 0).and
      (((delta0_decides hH hB hZ 1 2 6 0 3).spec hx).spec hS)).toDefinable
  have hd' : DefinablePred M (fun ρ ↦ Decides M H B Z S (dom (ρ 1)) (ρ 3) x (ρ 0)) := by
    refine hd.of_iff fun _ hρ ↦ ⟨?_, fun he ↦ ⟨_, dom_mem (hρ 1), rfl, he⟩⟩
    rintro ⟨_, _, rfl, he⟩
    exact he
  exact DefinablePred.ball_const h hS ((Delta0Pred.subset h hn 1 0).toDefinable.imp
    (DefinablePred.ball_const h hw ((definable_snoc 1 0 3).imp hd')))

/-- The pruned conditions form a definable class below `S`. -/
theorem definable_pruned (hH : H ∈ M) (hB : B ∈ M) (hZ : Z ∈ M) (hS : IsLaverTree M S)
    (hx : x ∈ M) : Definable1 M (Pruned M H B Z S x) :=
  DefinablePred.bex_const trans hS.1 ((definable2_laver_le_stem hS).and
    (DefinablePred.ball trans 1 ((Delta0Pred.subset trans nonempty 1 0).toDefinable.imp
      ((definable_pass hH hB hZ hS.1 hx).reindex (fun | 0 => 1 | _ => 0)))))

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
    (hH : H ∈ M) (hB : B ∈ M) (hZ : Z ∈ M) (hx : x ∈ M)
    (h : ∀ t ∈ S, s ⊆ t → Avoid M H B Z S t x) (hu : (laverPoset M).Le U S) :
    ∃ V ∈ laverP M, (laverPoset M).Le V U ∧ Pruned M H B Z S x V := by
  obtain ⟨hU, -, hus⟩ := laverPoset_le_iff.mp hu
  obtain ⟨u, hr⟩ := hU.2.2.2
  have hsu := hr.subset_of_tree_subset hS.2.1 hus hs
  have huM := trans hU.1 hr.1
  have hd : Definable1 M (Pass M H B Z S x u) := (definable_pass hH hB hZ hS.1 hx).spec huM
  have hp : Pass M H B Z S x u u := by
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

end TopologyByExample.Forcing.LaverHits
