/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Iteration.Mixing

/-!
# The countable chain condition for coherent countable supports

Conditions whose prefixes in the base are compatible and whose patterns agree at common stages are
compatible. The countable chain condition for pairs of a condition in the base and a pattern
therefore gives the countable chain condition at every cut, also for pairs of a condition below the
cut and a pattern above it. By induction all cuts of an iteration are posets with this property.

The construction follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EightModels

open TransitiveModel

namespace GuideData

variable {M : Set ZFSet.{u}} [TransitiveModel M] {D : GuideData M} {i j k p q s t : ZFSet.{u}}

theorem Fits.unique (h : D.Fits p s) (h' : D.Fits p t) (hs : s ∈ D.T) (ht : t ∈ D.T) : s = t :=
  ext_pairs (D.patterns.isFunction s hs).1 (D.patterns.isFunction t ht).1
    fun j g ↦ (h j g).trans (h' j g).symm

theorem Fits.dom_subset (h : D.Fits p t) (hj : j ∈ dom t) : j ∈ dom p := by
  obtain ⟨g, hg⟩ := mem_dom.mp hj
  obtain ⟨-, x, hx⟩ := (h j g).mp hg
  exact dom_of_mem hx

/-- The union of the pattern of a condition below `k` with a pattern above `k`. -/
theorem union_fits (hp : p ∈ D.conds k) (hs : s ∈ D.T) (hf : D.Fits p s) (ht : t ∈ D.T)
    (htk : ∀ j ∈ dom t, j ∉ k) : s ∪ t ∈ D.T :=
  D.patterns.union s hs t ht (isFunction_union (D.patterns.isFunction s hs)
    (D.patterns.isFunction t ht) fun _ _ _ h h' ↦
      (htk _ (dom_of_mem h') ((D.mem_conds.mp hp).2 (hf.dom_subset (dom_of_mem h)))).elim)

private theorem code_unique (h : D.Good k) (hk : D.Cut k) (hb : D.b ⊆ k) {A : ZFSet.{u}}
    (hA : ∀ a ∈ A, ∃ p ∈ D.conds k, ∃ t ∈ D.T, (∀ j ∈ dom t, j ∉ k) ∧ a = ZFSet.pair p t)
    (hc : ∀ p t p' t', ZFSet.pair p t ∈ A → ZFSet.pair p' t' ∈ A →
      (∃ r ∈ D.conds k, D.Le r p ∧ D.Le r p') → IsFunction (t ∪ t') →
        ZFSet.pair p t = ZFSet.pair p' t') {p t s p' t' s' r : ZFSet.{u}}
    (ha : ZFSet.pair p t ∈ A) (ha' : ZFSet.pair p' t' ∈ A) (hs : s ∈ D.T) (hs' : s' ∈ D.T)
    (hf : D.Fits p s) (hf' : D.Fits p' s') (hr : r ∈ D.conds D.b)
    (h₁ : D.Le r (restrict p D.b)) (h₂ : D.Le r (restrict p' D.b))
    (hfn : IsFunction ((s ∪ t) ∪ (s' ∪ t'))) : ZFSet.pair p t = ZFSet.pair p' t' := by
  obtain ⟨_, hp, _, ht, htk, he⟩ := hA _ ha
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  obtain ⟨_, hp', _, ht', htk', he⟩ := hA _ ha'
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  have hu := D.patterns.union _ (union_fits hp hs hf ht htk) _ (union_fits hp' hs' hf' ht' htk') hfn
  obtain ⟨r', hr', -, -, h₃, h₄⟩ := h.amalgamate hk (fun _ h ↦ h) hb D.b_mem D.b_ord hp hp' hr h₁ h₂
    hu ((along_of_fits h hp hf).mono_pattern fun _ h ↦ ZFSet.mem_union.mpr (.inl
      (ZFSet.mem_union.mpr (.inl h))))
    ((along_of_fits h hp' hf').mono_pattern fun _ h ↦ ZFSet.mem_union.mpr (.inr
      (ZFSet.mem_union.mpr (.inl h))))
  refine hc _ _ _ _ ha ha' ⟨r', hr', h₃, h₄⟩ (isFunction_mono hfn fun z hz ↦ ?_)
  simp only [ZFSet.mem_union] at hz ⊢
  tauto

/-- **The countable chain condition at a cut.** It follows from the countable chain condition of
the base together with the patterns. -/
theorem Good.tailCCC (h : D.Good k) (hk : D.Cut k) (hb : D.b ⊆ k) (hT : D.TailCCC D.b) :
    D.TailCCC k := by
  intro A hAM hA hc
  have hbM := D.b_mem
  have hC := D.conds_mem hk.mem
  have hTM := D.patterns.mem
  let R (z a : ZFSet.{u}) : Prop := ∃ p ∈ D.conds k, ∃ t ∈ D.T, ∃ s ∈ D.T, D.Fits p s ∧
    a = ZFSet.pair p t ∧ z = ZFSet.pair (restrict p D.b) (s ∪ t)
  have hR : Definable2 M R := by
    unfold R
    refine DefinablePred.bex' (DefTerm.const hC) (DefinablePred.bex' (DefTerm.const hTM)
      (DefinablePred.bex' (DefTerm.const hTM) (.and ?_ (.and ?_ ?_))))
    · exact D.definable_fits.app (.var 2) (.var 0)
    · exact .eq' (.var 4) (.pair (.var 2) (.var 1))
    · exact .eq' (.var 3) (.pair (.restrict (.var 2) (.const hbM))
        (EightModels.DefTerm.union (.var 0) (.var 1)))
  have hCb := D.conds_mem hbM
  let B := ZFSet.sep (fun z ↦ ∃ a ∈ A, R z a) (ZFSet.prod (D.conds D.b) D.T)
  have hB : B ∈ M := sep_mem_of_definable (by zfdef [hR]) (prod_mem hCb hTM)
  have hself {p : ZFSet.{u}} (hp : p ∈ D.conds k) : restrict p D.b ∈ D.conds D.b ∧
      D.Le (restrict p D.b) (restrict p D.b) :=
    have := restrict_mem_conds (D.mem_conds.mp hp).1 hbM
    ⟨this, (h.refl hk hp).restrict D.b_ord⟩
  have hBc : IsCountableIn M B := by
    refine hT B hB (fun z hz ↦ ?_) fun x u x' u' hx hx' ⟨r, hr, h₁, h₂⟩ hfn ↦ ?_
    · obtain ⟨hz, -⟩ := ZFSet.mem_sep.mp hz
      obtain ⟨x, hx, u, hu, rfl⟩ := ZFSet.mem_prod.mp hz
      exact ⟨x, hx, u, hu, fun j hj ↦
        (ZFSet.mem_sdiff.mp (D.patterns.dom_subset u hu hj)).2, rfl⟩
    · obtain ⟨-, a, ha, p, hp, t, ht, s, hs, hf, rfl, he⟩ := ZFSet.mem_sep.mp hx
      obtain ⟨-, a', ha', p', hp', t', ht', s', hs', hf', rfl, he'⟩ := ZFSet.mem_sep.mp hx'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp
        (code_unique h hk hb hA hc ha ha' hs hs' hf hf' hr h₁ h₂ hfn)
      rw [hf.unique hf' hs hs']
  refine countable_of_rel hB hAM hBc hR (fun a ha ↦ ?_) ?_
  · obtain ⟨p, hp, t, ht, htk, rfl⟩ := hA a ha
    obtain ⟨s, hs, hf⟩ := (D.mem_conds.mp hp).1.fits
    have hR' : R (ZFSet.pair (restrict p D.b) (s ∪ t)) (ZFSet.pair p t) :=
      ⟨p, hp, t, ht, s, hs, hf, rfl, rfl⟩
    exact ⟨_, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨(hself hp).1,
      union_fits hp hs hf ht htk⟩, _, ha, hR'⟩, hR'⟩
  · rintro z - a ha a' ha' ⟨p, hp, t, ht, s, hs, hf, rfl, rfl⟩
      ⟨p', hp', t', ht', s', hs', hf', rfl, he⟩
    obtain ⟨he₁, he₂⟩ := ZFSet.pair_inj.mp he
    obtain ⟨_, _, _, _, htk, he⟩ := hA _ ha
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    refine code_unique h hk hb hA hc ha ha' hs hs' hf hf' (hself hp).1 (hself hp).2
      (he₁ ▸ (hself hp).2) ?_
    rw [← he₂]
    exact isFunction_mono (D.patterns.isFunction _ (union_fits hp hs hf ht htk)) fun z hz ↦
      (ZFSet.mem_union.mp hz).elim id id

theorem empty_mem_patterns : ∅ ∈ D.T :=
  let ⟨t, ht⟩ := D.patterns.nonempty
  D.patterns.subset t ht _ (empty_mem M) (ZFSet.empty_subset _)

/-- The conditions below a cut satisfy the countable chain condition. -/
theorem TailCCC.hasCCC (h : D.TailCCC k) {Q : ForcingPoset M} (hQ : D.IsStage k Q) :
    HasCCC M Q := by
  intro A hA ha
  have h0 : ({∅} : ZFSet.{u}) ∈ M := singleton_mem (empty_mem M)
  have hP := prod_mem hA h0
  have hm {p t : ZFSet.{u}} : ZFSet.pair p t ∈ ZFSet.prod A {∅} ↔ p ∈ A ∧ t = ∅ := by
    rw [ZFSet.pair_mem_prod, ZFSet.mem_singleton]
  have hc : IsCountableIn M (ZFSet.prod A {∅}) := by
    refine h _ hP (fun a h' ↦ ?_) fun p t p' t' h₁ h₂ ⟨r, hr, h₃, h₄⟩ _ ↦ ?_
    · obtain ⟨p, hp, t, ht, rfl⟩ := ZFSet.mem_prod.mp h'
      obtain rfl := ZFSet.mem_singleton.mp ht
      refine ⟨p, hQ.P_eq ▸ ha.1 hp, ∅, empty_mem_patterns, fun j hj ↦ ?_, rfl⟩
      obtain ⟨y, hy⟩ := mem_dom.mp hj
      exact (ZFSet.notMem_empty _ hy).elim
    · obtain ⟨hp, rfl⟩ := hm.mp h₁
      obtain ⟨hp', rfl⟩ := hm.mp h₂
      by_contra hne
      refine ha.2 p hp p' hp' (fun he ↦ hne (by rw [he])) ⟨r, hQ.P_eq ▸ hr, ?_, ?_⟩
      · exact (hQ.le_iff _ _).mpr ⟨hr, hQ.P_eq ▸ ha.1 hp, h₃⟩
      · exact (hQ.le_iff _ _).mpr ⟨hr, hQ.P_eq ▸ ha.1 hp', h₄⟩
  refine countable_of_rel hP hA hc (R := fun z p ↦ z = ZFSet.pair p ∅) ?_
    (fun p hp ↦ ⟨_, hm.mpr ⟨hp, rfl⟩, rfl⟩) fun z _ p _ p' _ h h' ↦
      (ZFSet.pair_inj.mp (h.symm.trans h')).1
  exact .eq' (.var 0) (.pair (.var 1) (.const (empty_mem M)))

theorem base_subset (hj : ZFSet.IsOrdinal j) (h : j ∉ D.b) : D.b ⊆ j := by
  rcases ZFSet.IsOrdinal.mem_trichotomous D.b_ord hj with h' | h' | h'
  · exact hj.isTransitive _ h'
  · exact h' ▸ fun _ hx ↦ hx
  · exact (h h').elim

/-- **All cuts of an iteration are good.** -/
theorem IsIteration.good (hD : D.IsIteration) (hk : D.Cut k) : D.Good k := by
  induction k using ZFSet.inductionOn with
  | h k ih =>
    intro j hj
    have hjc := hk.of_mem hj
    have hg := ih j hj hjc
    obtain ⟨Q, hQ, -⟩ := hg.exists_stage hjc
    have hjκ := hk.subset hj
    by_cases hjb : j ∈ D.b
    · exact ⟨Q, hQ, hD.base j hjκ hjb Q hQ, fun h ↦ (h hjb).elim⟩
    · have hI := hD.step j hjκ hjb Q hQ
        ((hg.tailCCC hjc (base_subset hjc.ord hjb) hD.chain).hasCCC hQ)
      exact ⟨Q, hQ, hI.toEntryOrder, fun _ ↦ hI⟩

end GuideData

end TopologyByExample.Forcing.EightModels

end
