/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MarkedTree.Club.Bounds
public import TopologyByExample.Forcing.MarkedTree.Club.Poset

/-!
# Dense requirements for the marked club

One can always select a higher successor. A missing limit height can be blocked
from becoming a limit point. At any ready height, starting the commitment
sufficiently late avoids all the existing selections.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MarkedTree.Club

open TransitiveModel

variable {κ T Y S p d e i b : ZFSet.{u}}

theorem Cond.block (hp : Cond κ T S p) (hκ : ZFSet.IsOrdinal κ) (hb : b ∈ κ) (hi : i ∈ b)
    (h : ∀ ⦃z⦄, ZFSet.pair z z ∈ p → i ∈ z → b ∈ z) :
    Cond κ T S (insert (ZFSet.pair i b) p) := by
  have hn : i ≠ b := fun he ↦ ZFSet.mem_irrefl _ (he ▸ hi)
  have hr : b ∉ i := ZFSet.mem_asymm hi
  exact hp.add (hκ.isTransitive _ hb hi) hb hn
    ⟨fun he ↦ (hn he).elim, fun h' ↦ (hr h').elim⟩
    fun _ hz ↦ ⟨fun _ ↦ h hz, fun h' ↦ (hr h').elim⟩

/-- The set of selected heights below a bound is finite. -/
theorem Cond.selected (hp : Cond κ T S p) (e : ZFSet.{u}) :
    {d | ZFSet.pair d d ∈ p ∧ d ∈ e}.Finite :=
  (finite_dom hp.fin).subset fun _ h ↦ mem_dom.mpr ⟨_, h.1⟩

theorem unbounded (hκ : IsLimitOrdinal κ) (hp : Cond κ T (target κ Y) p) (hd : d ∈ κ) :
    ∃ b ∈ κ, d ∈ b ∧ Cond κ T (target κ Y) (insert (ZFSet.pair b b) p) := by
  obtain ⟨a, ha, hs⟩ := bound_pairs hκ hp.fin hp.sub
  have hf : ({a, d} : Set ZFSet.{u}).Finite := (Set.finite_singleton _).insert _
  obtain ⟨b, hb, ht⟩ := bound hκ hf fun z hz ↦ by
    rcases Set.mem_insert_iff.mp hz with rfl | hz
    · exact ha
    rw [Set.mem_singleton_iff.mp hz]
    exact hd
  have hab := ht a (by simp)
  have hb' := hκ.2.2 _ hb
  refine ⟨_, hb', ZFSet.mem_insert_of_mem _ (ht d (by simp)), hp.hit hb' ?_ ?_⟩
  · intro h
    exact (ZFSet.mem_irrefl _ ((mem_target.mp h).1.2.2.2 _ (ZFSet.mem_insert _ _))).elim
  intro x y hxy
  obtain ⟨hx, hy⟩ := ZFSet.pair_mem_prod.mp (hs hxy)
  exact permits_higher (hκ.1.mem hb')
    (ZFSet.mem_insert_of_mem _ ((hκ.1.mem hb).isTransitive _ hab hx))
    (ZFSet.mem_insert_of_mem _ ((hκ.1.mem hb).isTransitive _ hab hy)) (hp.admits hxy)

theorem blocked (hκ : ZFSet.IsOrdinal κ) (hp : Cond κ T S p) (hd : d ∈ κ)
    (hl : IsLimitOrdinal d) (hn : ZFSet.pair d d ∉ p) :
    ∃ i ∈ d, Cond κ T S (insert (ZFSet.pair i d) p) := by
  obtain ⟨i, hi, hs⟩ := bound hl (hp.selected d) fun _ hz ↦ hz.2
  refine ⟨i, hi, hp.block hκ hd hi fun z hz hiz ↦ ?_⟩
  rcases hl.1.mem_trichotomous (hκ.mem (hp.coords hz).1) with h | rfl | h
  · exact h
  · exact (hn hz).elim
  · exact (ZFSet.mem_asymm hiz (hs z ⟨hz, h⟩)).elim

theorem commit (hκ : ZFSet.IsOrdinal κ) (ht : Labels κ T) (hp : Cond κ T S p)
    (he : e ∈ κ) (hl : IsLimitOrdinal e) (hr : Ready T S e) :
    ∃ k ∈ ZFSet.omega, Cond κ T S (insert (ZFSet.pair e k) p) := by
  have hf := (hp.selected e).image (apply (apply T e))
  obtain ⟨k, hk, hs⟩ := bound isLimitOrdinal_omega hf fun z hz ↦ by
    obtain ⟨d, hd, rfl⟩ := hz
    exact (ZFSet.pair_mem_prod.mp ((ht.2.2 e he).1.1
      (pair_apply_mem_of_isFunc (ht.2.2 e he).1 hd.2))).2
  have hke := omega_subset hl hk
  refine ⟨_, hk, hp.add he (hκ.isTransitive _ he hke)
    (fun h ↦ ZFSet.mem_irrefl _ (h ▸ hke)) ⟨fun _ _ ↦ hr, fun _ ↦ ⟨hk, hr⟩⟩ ?_⟩
  intro d hd
  refine ⟨fun h ↦ (ZFSet.mem_asymm h hke).elim, fun _ i hi n hn hnk hm hid ↦ ?_⟩
  obtain ⟨a, ha, hS, hia, hsub⟩ := hr.2 i hi
  refine ⟨a, ha, hS, hia, hsub, ?_⟩
  rcases hl.1.mem_trichotomous (hκ.mem (hp.coords hd).1) with h | rfl | h
  · exact (hκ.mem (hp.coords hd).1).isTransitive _ h ha
  · exact ha
  · have hv := hs _ ⟨d, ⟨hd, h⟩, rfl⟩
    exact (hnk ((isOrdinal_omega.mem hk).isTransitive _ hv (mark_bound ht he h hn hm hid))).elim

end TopologyByExample.Forcing.MarkedTree.Club
