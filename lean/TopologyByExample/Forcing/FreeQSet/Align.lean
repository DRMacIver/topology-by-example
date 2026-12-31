/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeQSet.Step
public import TopologyByExample.Forcing.FreeQSet.Sync
import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Matching conditions in the finite support iteration

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u v

namespace TopologyByExample.Forcing.FreeQSet

open TransitiveModel Elementary

variable {M : CTM.{u}} {B : Book M} {α β R e T A θ K δ ξ m i t : ZFSet.{u}}
  {ι : Type v} {G : ι → Set ZFSet.{u}} {c : ι → Bool} {p q : ι → ZFSet.{u}}

open Book

/-- Read a column of a tuple of conditions. Missing entries count as the top element. -/
@[expose] def column (p : ι → ZFSet.{u}) (β : ZFSet.{u}) (i : ι) := apply (p i) β

/-- Take the earlier part of each condition. -/
@[expose] def earlier (p : ι → ZFSet.{u}) (β : ZFSet.{u}) (i : ι) := restrict (p i) β

/-- Attach a column at a successor step. -/
@[expose] def append (p : ι → ZFSet.{u}) (β : ZFSet.{u}) (x : ι → ZFSet.{u})
    (i : ι) := insert (ZFSet.pair β (x i)) (p i)

/-- Each positive coordinate in the submodel has a common visible part
decided by the earlier conditions. -/
@[expose] def Decided (B : Book M) (T A K : ZFSet.{u}) (p : ι → ZFSet.{u}) : Prop :=
  ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, ∅ ∈ β → β ∈ K →
    ∃ t, ∀ i, Shows B T A (K ∩ aleph1In M.carrier) hβ (earlier p β i) (column p β i) t

/-- At zero use the two families of Cohen rows. Later, match only the visible parts. -/
structure Aligned (B : Book M) (e T A K ξ m : ZFSet.{u}) (c : ι → Bool)
    (p : ι → ZFSet.{u}) : Prop where
  sync : Sync M e (K ∩ aleph1In M.carrier) ξ m c (column p ∅)
  later : Decided B T A K p

theorem Aligned.reindex (ha : Aligned B e T A K ξ m c p) {κ : Type v} (f : κ → ι) :
    Aligned B e T A K ξ m (c ∘ f) (p ∘ f) := by
  refine ⟨ha.sync.reindex f, fun β hβ hpos hb ↦ ?_⟩
  obtain ⟨t, ht⟩ := ha.later β hβ hpos hb
  exact ⟨t, fun i ↦ ht (f i)⟩

theorem label_mem (hα : B.Index α) {a : ZFSet.{u}} (hp : a ∈ fsDomain M.carrier α)
    (β : ZFSet.{u}) : apply a β ∈ aleph1In M.carrier := by
  by_cases hd : β ∈ dom a
  · exact (dom_apply hα hp hd).1
  rw [apply_eq_empty_of_notMem_dom hd]
  exact omega_subset_aleph1In ZFSet.omega_zero

theorem missing (hα : B.Index α) {a : ZFSet.{u}} (hp : a ∈ fsDomain M.carrier α)
    (hβ : β ∉ α) : apply a β = ∅ := by
  refine apply_eq_empty_of_notMem_dom fun hd ↦ ?_
  exact hβ (pair_mem_condition hα hp (dom_apply hα hp hd).2).1

theorem column_earlier {γ : ZFSet.{u}} (hα : B.Index α)
    (hp : ∀ i, p i ∈ fsDomain M.carrier α) (hγ : γ ∈ β) :
    column (earlier p β) γ = column p γ := by
  funext i
  unfold column earlier
  by_cases hd : γ ∈ dom (p i)
  · exact apply_restrict ((mem_fsDomain (B.index_mem hα)).mp (hp i)).2.2.1 hd hγ
  rw [apply_eq_empty_of_notMem_dom hd, apply_eq_empty_of_notMem_dom]
  rw [dom_restrict]
  exact fun h ↦ hd (ZFSet.mem_inter.mp h).1

theorem earlier_earlier {γ : ZFSet.{u}} (p : ι → ZFSet.{u}) (hs : γ ⊆ β) :
    earlier (earlier p β) γ = earlier p γ :=
  funext fun _ ↦ restrict_restrict_of_subset hs

theorem Aligned.initial (ha : Aligned B e T A K ξ m c p) (h : Names B T A)
    (hα : B.Index α) (hβ : B.Index β) (hpos : ∅ ∈ β) (hs : β ⊆ α)
    (hp : ∀ i, p i ∈ fsDomain M.carrier α) :
    Aligned B e T A K ξ m c (earlier p β) := by
  refine ⟨by rw [column_earlier hα hp hpos]; exact ha.sync, fun γ hγ hg hk ↦ ?_⟩
  by_cases hgb : γ ∈ β
  · rw [column_earlier hα hp hgb, earlier_earlier p (B.subset_of_mem hβ hgb)]
    exact ha.later _ hγ hg hk
  refine ⟨∅, fun i G hG _ ↦ ?_⟩
  rw [column, earlier, missing hβ (restrict_mem_domain hα hβ hs (hp i)) hgb]
  exact ((h.entry _ hγ hg).2.2 G hG).zero

variable {x : ι → ZFSet.{u}}

theorem append_mem (B : Book M) (hβ : β ∈ aleph2In M.carrier)
    (hp : ∀ i, p i ∈ fsDomain M.carrier β) (hx : ∀ i, x i ∈ aleph1In M.carrier)
    (i : ι) : append p β x i ∈ fsDomain M.carrier (insert β β) :=
  B.insert_mem_domain hβ (hp i) (hx i)

theorem column_append (B : Book M) (hβ : β ∈ aleph2In M.carrier)
    (hp : ∀ i, p i ∈ fsDomain M.carrier β) (hx : ∀ i, x i ∈ aleph1In M.carrier) :
    column (append p β x) β = x :=
  funext fun i ↦ (pair_mem_condition (B.index_succ hβ) (append_mem B hβ hp hx i)
    (ZFSet.mem_insert _ _)).2.2.2

theorem earlier_append (B : Book M) (hβ : β ∈ aleph2In M.carrier)
    (hp : ∀ i, p i ∈ fsDomain M.carrier β) (hx : ∀ i, x i ∈ aleph1In M.carrier) :
    earlier (append p β x) β = p :=
  funext fun i ↦ B.restrict_insert hβ (hp i) (hx i) (append_mem B hβ hp hx i)

theorem Decided.attach (ha : Decided B T A K p) (h : Names B T A)
    (hβ : β ∈ aleph2In M.carrier) (hp : ∀ i, p i ∈ fsDomain M.carrier β)
    (hx : ∀ i, x i ∈ aleph1In M.carrier) (hv : ∅ ∈ β → β ∈ K → ∃ t, ∀ i,
      Shows B T A (K ∩ aleph1In M.carrier) hβ (p i) (x i) t) :
    Decided B T A K (append p β x) := by
  have hm := append_mem B hβ hp hx
  have he := earlier_append B hβ hp hx
  intro γ hγ hg hk
  by_cases hgb : γ ∈ insert β β
  · rcases ZFSet.mem_insert_iff.mp hgb with rfl | hgb
    · rw [he, column_append B hβ hp hx]
      exact hv hg hk
    rw [← column_earlier (B.index_succ hβ) hm hgb,
      ← earlier_earlier _ (B.subset_of_mem (B.index_lt hβ) hgb), he]
    exact ha _ hγ hg hk
  refine ⟨∅, fun i G hG _ ↦ ?_⟩
  rw [column, missing (B.index_succ hβ) (hm i) hgb]
  exact ((h.entry _ hγ hg).2.2 G hG).zero

theorem Aligned.attach (ha : Aligned B e T A K ξ m c p) (h : Names B T A)
    (hβ : β ∈ aleph2In M.carrier) (hpos : ∅ ∈ β) (hp : ∀ i, p i ∈ fsDomain M.carrier β)
    (hx : ∀ i, x i ∈ aleph1In M.carrier) (hv : β ∈ K → ∃ t, ∀ i,
      Shows B T A (K ∩ aleph1In M.carrier) hβ (p i) (x i) t) :
    Aligned B e T A K ξ m c (append p β x) := by
  refine ⟨?_, ha.later.attach h hβ hp hx fun _ ↦ hv⟩
  rw [← column_earlier (B.index_succ hβ) (append_mem B hβ hp hx) hpos,
    earlier_append B hβ hp hx]
  exact ha.sync

end TopologyByExample.Forcing.FreeQSet
