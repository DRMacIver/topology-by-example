/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.CatchStep
public import TopologyByExample.Forcing.FreeTower.Schedule
import TopologyByExample.Forcing.HereditaryRows.CopyLabels
import TopologyByExample.Forcing.SouslinFree.Ground

/-!
# Preserving catching at both the tower and the free set stages

With the empty set as the only label, labelled catching just says that the rows
of every unbounded set cover a member of the family. Use this special case of
the labelled successor theorems for the two different orders.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeTower

open TransitiveModel MixedTower

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {B : Book M}
  {A β r E : ZFSet.{u}} {D : Code.{u}} {G : Set ZFSet.{u}}

/-- An unlabelled catching relation works with a single label. -/
theorem labelled (h : Catches (aleph1In V) r E V) :
    CatchesLabelled (aleph1In V) {∅} ZFSet.omega r E V := by
  intro Y hy hs hu
  obtain ⟨η, y, hη, -⟩ := hu ∅ (omega_subset_aleph1In ZFSet.omega_zero)
  obtain ⟨e, he, hh⟩ := h (dom Y) (dom_mem hy) (fun _ h ↦ by
    obtain ⟨y, hy⟩ := mem_dom.mp h
    exact (ZFSet.pair_mem_prod.mp (hs hy)).1) fun β hβ ↦ by
      obtain ⟨ξ, y, hy, hβξ⟩ := hu β hβ
      exact ⟨ξ, mem_dom.mpr ⟨y, hy⟩, hβξ⟩
  refine ⟨η, y, hη, e, he, fun _ _ _ i hi ↦ ?_⟩
  obtain ⟨ξ, hξ, hr⟩ := hh i hi
  obtain ⟨z, hz⟩ := mem_dom.mp hξ
  refine ⟨ξ, z, hz, hr, ?_⟩
  obtain rfl := ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp (hs hz)).2
  exact fun _ _ ↦ ZFSet.notMem_empty _

theorem countable_questions : IsCountableIn V
    (ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega) :=
  isCountableIn_prod (prod_mem omega_mem omega_mem) omega_mem
    (isCountableIn_prod omega_mem omega_mem isCountableIn_omega isCountableIn_omega)
    isCountableIn_omega

/-- The joint successor step for a family of subsets of pairs of natural numbers. -/
theorem catches_step (ok : D.Ok M.carrier) (hd : D.Full M.carrier) (ht : MixedTower.IsTower D B)
    (hr : r ∈ M.carrier) (he : E ∈ M.carrier)
    (hei : ∀ e ∈ E, e ⊆ ZFSet.prod ZFSet.omega ZFSet.omega)
    (hs : Spined M.carrier (aleph1In M.carrier) (ZFSet.prod ZFSet.omega ZFSet.omega) r E)
    (hβ : β ∈ aleph2In M.carrier) (hg : B.Good β) (hf : β ∉ D.T → Uses B (rule A) hβ)
    (ih : ∀ γ, ∀ hγ : B.Index γ, γ ⊆ β → ∀ K, ∀ hK : IsGeneric (B.poset hγ) K,
      CatchesLabelled (aleph1In M.carrier) {∅} ZFSet.omega r E (M.extend _ hK).carrier)
    (hG : IsGeneric (B.poset (B.index_succ hβ)) G) :
    CatchesLabelled (aleph1In M.carrier) {∅} ZFSet.omega r E (M.extend _ hG).carrier := by
  have hz := singleton_mem (empty_mem M.carrier)
  have hw := omega_mem (M := M.carrier)
  have hb : ∀ n ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega, n ⊆ k :=
    fun n hn ↦ ⟨n, hn, fun _ h ↦ h⟩
  have hdiff : ∀ y ∈ ({∅} : ZFSet.{u}), ∀ k ∈ ZFSet.omega, k \ y ∈ ZFSet.omega := by
    intro y hy k hk
    obtain rfl := ZFSet.mem_singleton.mp hy
    rwa [show k \ (∅ : ZFSet.{u}) = k from ZFSet.ext fun _ ↦ ZFSet.mem_sdiff.trans
      (and_iff_left (ZFSet.notMem_empty _))]
  by_cases hn : β ∈ D.T
  · exact catchesLabelled_tower_succ ok hd ht hβ hn hz hw hb hdiff hr he hs ih hG
  have hi := B.index_lt hβ
  have hk := Book.res_generic (B.index_succ hβ) hi (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hG
  have hm : M.carrier ⊆ (M.extend _ hk).carrier := subset_genericExtension _ hk.one_mem
  obtain ⟨_, -, hu⟩ := hf hn
  obtain ⟨S, -, hS, -, e, hem, hc⟩ := hu _ hk
  have hp := hs.mono hm
  have ha := ih β hi (fun _ h ↦ h) _ hk
  refine Book.catchesLabelled_succ hz hw hβ hg hG hk (hm hr) (hm he) ?_
  rw [← B.aleph1_stage hi hk] at hp ha ⊢
  exact hc.keepsLabels hS (B.listed_mem hi (B.name_mem hβ) hk) hem (hm hz) (hm hw)
    (prod_mem omega_mem omega_mem) countable_questions hb hdiff hei (hm hr) hp ha

end TopologyByExample.Forcing.FreeTower
