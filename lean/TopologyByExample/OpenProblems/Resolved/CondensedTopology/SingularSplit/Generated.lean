/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Closure
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The evaluated promise family admits tail bounds

The least table gives a name for a family of promises in every generic
extension. Every name for any member may be used in the tail operation,
including names which do not themselves occur in the table.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Promises

open Forcing Forcing.TransitiveModel Filter

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}
  (A : Symmetries P) {G : Set ZFSet.{u}} {p B K L : ZFSet.{u}}

/-- A single member of the generic witnessing the entire tail. -/
theorem common (hG : IsGeneric P G) (hp : p ∈ G) :
    ∃ r ∈ G, P.Le r p ∧ ∀ᶠ n in atTop, P.Le r (apply (A.move n).fn p) := by
  let D (r : ZFSet.{u}) := ∃ m ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, m ∈ j →
    P.Le r (apply (apply A.code j) p)
  have hpM := trans P.P_mem (hG.subset hp)
  have hc := A.mem
  have hw : ZFSet.omega ∈ M.carrier := omega_mem
  have hd : Definable1 M.carrier D := by unfold D; zfdef [definable_le P]
  obtain ⟨r, hr, ⟨m, hm, ht⟩, he⟩ := hG.meets_definable_denseBelow hp hd (by
    intro q hq hqp
    obtain ⟨r, hr, ht⟩ := A.lower q hq
    obtain ⟨m, hm⟩ := eventually_atTop.1 ht
    refine ⟨r, hr.mem_left, hr, _, zfNat_mem_omega m, fun j hj h ↦ ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.1 hj
    rw [A.at_nat]
    exact (hm n (zfNat_mem_iff.1 h).le).trans (((A.move n).le_iff _ hq _ (hG.subset hp)).1 hqp))
  obtain ⟨k, rfl⟩ := mem_omega_iff.1 hm
  refine ⟨r, hr, he, ?_⟩
  filter_upwards [eventually_gt_atTop k] with n hn
  have h := ht _ (zfNat_mem_omega n) (zfNat_mem_iff.2 hn)
  rwa [A.at_nat] at h

theorem val_mem (hG : IsGeneric P G) (hB : B ∈ M.carrier) :
    val G (generated A B) ∈ (M.extend P hG).carrier :=
  ⟨_, generated_mem A hB, generated_name A B, rfl⟩

theorem contains (hB : B ⊆ bound P) (G : Set ZFSet.{u}) : val G B ⊆ val G (generated A B) := by
  intro K hK
  obtain ⟨σ, p, hp, hg, rfl⟩ := mem_val.1 hK
  exact mem_val.2 ⟨_, _, seeds A hB hp, hg, rfl⟩

theorem closed_union (hG : IsGeneric P G) (hK : K ∈ val G (generated A B))
    (hL : L ∈ val G (generated A B)) : K ∪ L ∈ val G (generated A B) := by
  obtain ⟨σ, p, hp, hpg, rfl⟩ := mem_val.1 hK
  obtain ⟨τ, q, hq, hqg, rfl⟩ := mem_val.1 hL
  obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hpg hqg
  exact mem_val.2 ⟨_, r, merge A hp hq hrp hrq, hr, val_union G σ τ⟩

/-- The ground construction supplies the closure hypothesis on each
factor in every generic extension. -/
theorem closed_tails (hG : IsGeneric P G) (B : ZFSet.{u}) :
    ClosedUnderTails A G (val G (generated A B)) := by
  intro ν hm hn hv m
  obtain ⟨σ, p, hs, hp, he⟩ := mem_val.1 hv
  have hσ := ((mem_generated A).1 hs).1.1
  have ht := A.eventually_eq hG (trans (pool_mem P) hσ) (name hσ) hm hn he
  obtain ⟨r, hr, hrp, hu⟩ := common A hG hp
  obtain ⟨k, hk⟩ := eventually_atTop.1 ((hu.and ht).and (eventually_ge_atTop m))
  have hf := add_tail A hs hrp k fun n h ↦ (hk n h.le).1.1
  refine ⟨k + 1, (hk k le_rfl).2.trans (Nat.le_succ _), _,
    mem_val.2 ⟨_, r, hf, hr, rfl⟩, fun x ↦ ?_⟩
  rw [val_tail A G hσ, he]
  refine or_congr Iff.rfl (exists_congr fun n ↦ ?_)
  exact and_congr_right fun h ↦ by rw [(hk n h.le).1.2]

theorem absorbs (hG : IsGeneric P G) (hB : B ∈ M.carrier) :
    Absorbs A G (Factor.poset (val_mem A hG hB)) :=
  Factor.absorbs A hG _ (closed_tails A hG B)

assert_standard_axioms absorbs

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Promises
