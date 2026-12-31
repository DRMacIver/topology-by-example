/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomEscape.Evaluation
public import TopologyByExample.Forcing.RandomEscape.Total
import TopologyByExample.Forcing.FSRandom.TreeSpec
import TopologyByExample.Forcing.RandomEscape.Transfer

/-!
# Symmetry of the iteration order

At any stage where the relation preserves order it also transports
generic filters. Thus at a later stage we can test inclusions of
effective trees using the corresponding earlier filters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomEscape

open TransitiveModel CohenSymmetry

namespace Change

variable {M : CTM.{u}} {c : Change M} {α i p q p' q' x y x' y' : ZFSet.{u}}

/-- Order preservation for all choices of corresponding conditions. -/
def Preserves (c : Change M) (α : ZFSet.{u}) :=
  ∀ ⦃p p' q q'⦄, c.Links p p' → c.Links q q' → ZFSet.pair p q ∈ fsIterLe M.carrier c.book α →
    ZFSet.pair p' q' ∈ fsIterLe M.carrier c.book α

theorem Preserves.generic (ho : c.Preserves α) (ha : Stage M α) {G : Set ZFSet.{u}}
    (hg : IsGeneric (c.poset ha) G) :
    ∃ H, IsGeneric (c.poset ha) H ∧ c.Correspond α G H :=
  transfer (c.poset ha) c.rel_mem (fun _ _ _ _ h ↦ Links.symm h) (c.total ha)
    (fun _ _ _ _ _ _ _ _ hp hq h ↦ ho hp hq h) hg

private theorem step (hi : i ∈ aleph2In M.carrier) (ho : c.Preserves i)
    (hp : p ∈ fsDomain M.carrier i) (hl : c.Links p p')
    (hx : x ∈ aleph1In M.carrier) (hx' : x' ∈ aleph1In M.carrier) (ht : c.Twin i x x')
    (hy : y ∈ aleph1In M.carrier) (hy' : y' ∈ aleph1In M.carrier) (hu : c.Twin i y y')
    (h : FSNameMem (fsDomain M.carrier i) (fsIterLe M.carrier c.book i) (apply c.book i) p x y) :
    FSNameMem (fsDomain M.carrier i) (fsIterLe M.carrier c.book i) (apply c.book i) p' x' y' := by
  have ha : Stage M i := ZFSet.mem_insert_of_mem _ hi
  have hp' := hl.stage ha hp
  have hs := c.stage i hi
  have h := (fsRndEffSub_iff_forall_generic M c.book_mem c.func hi hs.2.2.1 hp hx hy).mp
    ((hs.2.2.2.2 p hp x hx y hy).mp h)
  apply (hs.2.2.2.2 p' hp' x' hx' y' hy').mpr
  apply (fsRndEffSub_iff_forall_generic M c.book_mem c.func hi hs.2.2.1 hp' hx' hy').mpr
  intro G hg hpg s hst
  obtain ⟨H, hh, hc⟩ := ho.generic ha hg
  have hs' := (fsRndEffTree_isPrunedTree _ _ _).1.1 hst
  exact (hu.symm.eff hi hy' hy hg hh hc hs').mpr
    (h H hh ((hc p' hp' p hp hl.symm).mp hpg) ((ht.symm.eff hi hx' hx hg hh hc hs').mp hst))

private theorem labels (ha : Stage M α) (h : c.Links p q) (hp : p ∈ fsDomain M.carrier α)
    (hi : i ∈ dom p) :
    apply p i ∈ aleph1In M.carrier ∧ apply q i ∈ aleph1In M.carrier ∧
      c.Twin i (apply p i) (apply q i) := by
  obtain ⟨_, hs, hf, _⟩ := (mem_fsDomain ha.mem).mp hp
  obtain ⟨_, hs', hf', _⟩ := (mem_fsDomain ha.mem).mp (h.stage ha hp)
  have hx := pair_apply_mem hf hi
  have hy := pair_apply_mem hf' (show i ∈ dom q by rwa [← h.dom_eq])
  exact ⟨(ZFSet.pair_mem_prod.mp (hs hx)).2, (ZFSet.pair_mem_prod.mp (hs' hy)).2, h.twin hx hy⟩

theorem order (c : Change M) (ha : Stage M α) : c.Preserves α := by
  revert ha
  refine ZFSet.mem_wf.induction (C := fun α ↦ Stage M α → c.Preserves α) α
    fun α ih ha p p' q q' hl hk hpq ↦ ?_
  obtain ⟨hp, hq, hd, h⟩ := (mem_fsIterLe_iff ha.sub ha.mem).mp hpq
  apply (mem_fsIterLe_iff ha.sub ha.mem).mpr
  refine ⟨hl.stage ha hp, hk.stage ha hq, by rwa [← hk.dom_eq, ← hl.dom_eq], ?_⟩
  intro i hi hg
  rw [← hk.dom_eq] at hi
  have hiα := ((mem_fsDomain_iff_dom_subset ha.mem aleph2In_mem ha.sub).mp hq).2 hi
  have hi' := ha.earlier hiα
  obtain ⟨hx, hx', ht⟩ := labels ha hl hp (hd hi)
  obtain ⟨hy, hy', hu⟩ := labels ha hk hq hi
  exact step (ha.sub hiα) (ih i hiα hi')
    (restrict_mem_fsDomain ha.mem hi'.mem (ha.ord.isTransitive _ hiα) hp)
    (hl.restrict_to hi') hx hx' ht hy hy' hu (h _ hi hg)

theorem le (c : Change M) (hl : c.Links p p') (hk : c.Links q q')
    (h : ZFSet.pair p q ∈ fsIterLe M.carrier c.book (aleph2In M.carrier)) :
    ZFSet.pair p' q' ∈ fsIterLe M.carrier c.book (aleph2In M.carrier) :=
  c.order (ZFSet.mem_insert _ _) hl hk h

end Change

end TopologyByExample.Forcing.RandomEscape
