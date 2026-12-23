/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Iteration.Events

/-!
# Stages which choose a letter

The iterand whose entries are letters, with equality as the order, is an iterand with guides. At
stages of this kind a condition can be extended by every pattern which agrees with it. Hence the
restriction to these stages is a projection.

The order of conditions below a cut depends only on the entries and patterns below this cut.

The construction follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EightModels

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The iterand which only chooses an element of `S`. -/
theorem isIterand_letters (Q : ForcingPoset M) (S : Set ZFSet.{u}) :
    IsIterand Q (fun e ↦ ∃ g ∈ S, e = ZFSet.pair g ∅) (fun _ e' e ↦ e' = e) where
  refl _ _ _ _ := rfl
  trans _ _ _ _ _ h₁ h₂ := h₁.trans h₂
  mono _ _ _ _ _ h := h
  entry := fun e ⟨g, _, h⟩ ↦ ⟨g, ∅, h⟩
  inter := by
    rintro g x y ⟨g₁, hg₁, h₁⟩ ⟨g₂, -, h₂⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₁
    obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp h₂
    exact ⟨∅, ⟨g, hg₁, rfl⟩, fun _ _ ↦ ⟨rfl, rfl⟩⟩
  mix := by
    intro g A _ ⟨a, ha⟩ _ f _ _ hfd hfe
    have key {a y : ZFSet.{u}} (h : ZFSet.pair a y ∈ f) : g ∈ S ∧ y = ZFSet.pair g ∅ := by
      obtain ⟨z, rfl, g₁, hg₁, h₁⟩ := hfe a y h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₁
      exact ⟨hg₁, rfl⟩
    obtain ⟨y, hy⟩ := mem_dom.mp (hfd ▸ ha)
    exact ⟨∅, ⟨g, (key hy).1, rfl⟩, fun a y h ↦ ⟨(key h).2.symm, (key h).2⟩⟩
  pure := by
    rintro g ⟨x, g₁, hg₁, h₁⟩ U -
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₁
    refine ⟨∅, ⟨g, hg₁, rfl⟩, fun p hp ↦ ?_⟩
    by_cases h : ∃ q r, Q.Le q p ∧ Q.Le q r ∧ ZFSet.pair r (ZFSet.pair g ∅) ∈ U
    · obtain ⟨q, r, hq, hr, hU⟩ := h
      refine ⟨q, hq, .inl ?_⟩
      rintro q' e' hq' he' rfl
      exact ⟨q', _, r, _, Q.le_refl q' (ZFSet.pair_mem_prod.mp (Q.le_subset hq')).1, he', rfl, hU,
        Q.le_trans hq' hr, rfl⟩
    · refine ⟨p, Q.le_refl p hp, .inr ?_⟩
      rintro q' e' r e hq' - rfl hU hr rfl
      exact h ⟨q', r, hq', hr, hU⟩

namespace GuideData

variable {D D' : GuideData M} {k p q t : ZFSet.{u}}

/-- A condition can be extended by a pattern of letters which agrees with it at common stages. The
extension does not change the condition below the first new stage. -/
theorem exists_extend_letters (hg : D.Good D.κ) (hp : p ∈ D.conds k) (ht : t ∈ D.T)
    (htk : dom t ⊆ k) (htl : ∀ j g, ZFSet.pair j g ∈ t → D.Ent j (ZFSet.pair g ∅))
    (hpt : ∀ j g h x, ZFSet.pair j g ∈ t → ZFSet.pair j (ZFSet.pair h x) ∈ p → h = g) :
    ∃ q ∈ D.conds k, D.Le q p ∧ (∀ j g, ZFSet.pair j g ∈ t → ∃ x,
        ZFSet.pair j (ZFSet.pair g x) ∈ q) ∧
      ∀ i, (∀ j ∈ dom t, j ∉ i) → restrict q i = restrict p i := by
  have hc := cond_of_mem hp
  have hpM := hc.mem
  have htM := D.patterns_mem ht
  have htf := D.patterns.isFunction t ht
  have hE := D.E_mem
  let N := ZFSet.pairSep (fun j e ↦ j ∉ dom p ∧ ∃ g ∈ M, e = ZFSet.pair g ∅ ∧ ZFSet.pair j g ∈ t)
    (dom t) (ran D.E)
  have h0 := empty_mem M
  have hN : N ∈ M := pairSep_mem (by zfdef) (dom_mem htM) (ran_mem hE)
  have hNi {j e : ZFSet.{u}} : ZFSet.pair j e ∈ N ↔ j ∉ dom p ∧ ∃ g, e = ZFSet.pair g ∅ ∧
      ZFSet.pair j g ∈ t := by
    refine pair_mem_pairSep_iff.trans ⟨fun h ↦ ⟨h.2.2.1, ?_⟩, fun ⟨h, g, he, hj⟩ ↦
      ⟨dom_of_mem hj, mem_ran.mpr ⟨j, he ▸ htl j g hj⟩, h, g,
        (of_pair_mem (TransitiveModel.trans htM hj)).2, he, hj⟩⟩
    obtain ⟨g, -, h⟩ := h.2.2.2
    exact ⟨g, h⟩
  have hNe : ∀ z ∈ N, ∃ j e, z = ZFSet.pair j e := fun z hz ↦ by
    obtain ⟨j, -, e, -, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ⟨j, e, rfl⟩
  have hNf : IsFunction N := ⟨hNe, fun j e e' h h' ↦ by
    obtain ⟨-, g, rfl, hj⟩ := hNi.mp h
    obtain ⟨-, g', rfl, hj'⟩ := hNi.mp h'
    rw [htf.2 _ _ _ hj hj']⟩
  have hNd : dom N ⊆ dom t := fun j hj ↦ by
    obtain ⟨e, he⟩ := mem_dom.mp hj
    obtain ⟨-, g, -, h⟩ := hNi.mp he
    exact dom_of_mem h
  have hqf : IsFunction (p ∪ N) := isFunction_union hc.isFunction hNf fun j e e' h h' ↦
    ((hNi.mp h').1 (dom_of_mem h)).elim
  have hqk : dom (p ∪ N) ⊆ k := fun j hj ↦ by
    rw [dom_union, ZFSet.mem_union] at hj
    exact hj.elim ((D.mem_conds.mp hp).2 ·) fun h ↦ htk (hNd h)
  have hqκ : dom (p ∪ N) ⊆ D.κ := fun j hj ↦ by
    rw [dom_union, ZFSet.mem_union] at hj
    exact hj.elim (hc.dom_subset ·) fun h ↦
      (ZFSet.mem_sdiff.mp (D.patterns.dom_subset t ht (hNd h))).1
  obtain ⟨u, hu, huf⟩ := hc.fits
  have hut : u ∪ t ∈ D.T := D.patterns.union u hu t ht
    (isFunction_union (D.patterns.isFunction u hu) htf fun j g h hg hh ↦ by
      obtain ⟨-, x, hx⟩ := (huf j g).mp hg
      exact hpt j h g x hh hx)
  have hnew (j g : ZFSet.{u}) (h : ZFSet.pair j g ∈ t) :
      ∃ x, ZFSet.pair j (ZFSet.pair g x) ∈ p ∪ N := by
    by_cases hj : j ∈ dom p
    · obtain ⟨h', hh'⟩ := mem_dom.mp (show j ∈ dom u from by
        obtain ⟨e, he⟩ := mem_dom.mp hj
        obtain ⟨h', x, rfl, hx⟩ := along_of_fits hg hc.mem_conds huf j e he
          (ZFSet.mem_sdiff.mp (D.patterns.dom_subset t ht (dom_of_mem h))).2
        exact dom_of_mem hx)
      obtain ⟨-, x, hx⟩ := (huf j h').mp hh'
      obtain rfl := hpt j g h' x h hx
      exact ⟨x, ZFSet.mem_union.mpr (.inl hx)⟩
    · exact ⟨∅, ZFSet.mem_union.mpr (.inr (hNi.mpr ⟨hj, g, rfl, h⟩))⟩
  have hq : p ∪ N ∈ D.conds k := by
    refine D.mem_conds.mpr ⟨⟨union_mem hpM hN, fun z hz ↦ ?_, hqf, hqκ, ?_, u ∪ t, hut,
      fun j g ↦ ?_⟩, hqk⟩
    · rcases ZFSet.mem_union.mp hz with hz | hz
      · exact hc.subset hz
      · obtain ⟨j, e, rfl⟩ := hNe z hz
        obtain ⟨-, g, rfl, h⟩ := hNi.mp hz
        exact htl j g h
    · rw [dom_union]
      exact isCountableIn_union (dom_mem hpM) (dom_mem hN) hc.countable
        (isCountableIn_of_subset (dom_mem hN) (dom_mem htM) hNd (D.patterns.countable t ht))
    · constructor
      · intro h
        rcases ZFSet.mem_union.mp h with h | h
        · obtain ⟨hj, x, hx⟩ := (huf j g).mp h
          exact ⟨hj, x, ZFSet.mem_union.mpr (.inl hx)⟩
        · exact ⟨(ZFSet.mem_sdiff.mp (D.patterns.dom_subset t ht (dom_of_mem h))).2, hnew j g h⟩
      · rintro ⟨hj, x, hx⟩
        rcases ZFSet.mem_union.mp hx with hx | hx
        · exact ZFSet.mem_union.mpr (.inl ((huf j g).mpr ⟨hj, x, hx⟩))
        · obtain ⟨-, g', he, h⟩ := hNi.mp hx
          exact ZFSet.mem_union.mpr (.inr ((ZFSet.pair_inj.mp he).1 ▸ h))
  refine ⟨p ∪ N, hq, (hg.le_refl (cond_of_mem hq)).of_subset fun _ h ↦ ZFSet.mem_union.mpr (.inl h),
    hnew, fun i hi ↦ ext_pairs (fun z hz ↦ hqf.1 z (restrict_subset hz))
      (fun z hz ↦ hc.isFunction.1 z (restrict_subset hz)) fun j e ↦ ?_⟩
  simp only [pair_mem_restrict, ZFSet.mem_union]
  exact ⟨fun ⟨h, hj⟩ ↦ ⟨h.resolve_right fun h ↦ hi j (hNd (dom_of_mem h)) hj, hj⟩,
    fun ⟨h, hj⟩ ↦ ⟨.inl h, hj⟩⟩

/-! ### Locality -/

/-- Two iterations agree below the cut `k`. -/
structure Agree (D D' : GuideData M) (k : ZFSet.{u}) : Prop where
  base : D.b = D'.b
  left : k ⊆ D.κ
  right : k ⊆ D'.κ
  patterns : ∀ t, dom t ⊆ k → (t ∈ D.T ↔ t ∈ D'.T)
  ent : ∀ j ∈ k, ∀ e, D.Ent j e ↔ D'.Ent j e
  rel : ∀ j ∈ k, ∀ p e' e, D.Rel j p e' e ↔ D'.Rel j p e' e

namespace Agree

theorem symm (h : Agree D D' k) : Agree D' D k :=
  ⟨h.base.symm, h.right, h.left, fun t ht ↦ (h.patterns t ht).symm,
    fun j hj e ↦ (h.ent j hj e).symm, fun j hj p e' e ↦ (h.rel j hj p e' e).symm⟩

private theorem conds_subset (h : Agree D D' k) : D.conds k ⊆ D'.conds k := by
  intro p hp
  obtain ⟨hc, hk⟩ := D.mem_conds.mp hp
  obtain ⟨t, ht, hf⟩ := hc.fits
  refine D'.mem_conds.mpr ⟨⟨hc.mem, fun z hz ↦ ?_, hc.isFunction, hk.trans h.right, hc.countable, t,
    (h.patterns t fun _ hj ↦ hk (hf.dom_subset hj)).mp ht, fun j g ↦ h.base ▸ hf j g⟩, hk⟩
  obtain ⟨j, e, rfl⟩ := hc.isFunction.1 z hz
  exact (h.ent j (hk (dom_of_mem hz)) e).mp (hc.subset hz)

/-- Iterations which agree below a cut have the same conditions there. -/
theorem conds_eq (h : Agree D D' k) : D.conds k = D'.conds k :=
  ZFSet.ext fun _ ↦ ⟨(h.conds_subset ·), (h.symm.conds_subset ·)⟩

/-- Iterations which agree below a cut have the same order there. -/
theorem le_iff (h : Agree D D' k) (hp : p ∈ D.conds k) : D.Le q p ↔ D'.Le q p := by
  refine forall₃_congr fun j e he ↦ exists_congr fun e' ↦ and_congr_right fun _ ↦ ?_
  exact h.rel j ((D.mem_conds.mp hp).2 (dom_of_mem he)) _ _ _

end Agree

end GuideData

end TopologyByExample.Forcing.EightModels

end
