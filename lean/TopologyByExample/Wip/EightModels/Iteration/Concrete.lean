/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Iteration.PureTruth
public import TopologyByExample.Wip.EightModels.Iteration.StageOperation
import TopologyByExample.Wip.EightModels.Iteration.ChoiceRecursion

/-!
# The iteration of tree posets with chosen ultrafilters

Let `R` be a definable relation between a stage, a poset and a name for an ultrafilter. We construct
an iteration with coherent countable supports. At every stage outside the base for which there is a
name satisfying `R`, the iterand is the poset of trees guided by an ultrafilter with such a name. At
the other stages the iterand chooses a letter.

If the name is determined by `R` at the stages below `i`, then the iteration below `i` depends only
on `R` and on the patterns below `i`.

The construction follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EightModels

open TransitiveModel TopologyByExample.EightModels.Trees Hechler

/-- The order of entries can be restricted to conditions and entries. -/
theorem IsIterand.restrict {M : Set ZFSet.{u}} [TransitiveModel M] {Q : ForcingPoset M}
    {Ent : ZFSet.{u} → Prop} {Rel : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (h : IsIterand Q Ent Rel) (hE : ∀ p e' e, Rel p e' e → Ent e' → Ent e) :
    IsIterand Q Ent fun p e' e ↦ p ∈ Q.P ∧ Ent e' ∧ Ent e ∧ Rel p e' e where
  refl p hp e he := ⟨hp, he, he, h.refl p hp e he⟩
  trans p hp e₁ e₂ e₃ h₁ h₂ := ⟨hp, h₁.2.1, h₂.2.2.1, h.trans p hp _ _ _ h₁.2.2.2 h₂.2.2.2⟩
  mono p q e' e hq h' := ⟨(ZFSet.pair_mem_prod.mp (Q.le_subset hq)).1, h'.2.1, h'.2.2.1,
    h.mono p q e' e hq h'.2.2.2⟩
  entry := h.entry
  inter g x y hx hy := by
    obtain ⟨z, hz, h'⟩ := h.inter g x y hx hy
    exact ⟨z, hz, fun p hp ↦ ⟨⟨hp, hz, hx, (h' p hp).1⟩, hp, hz, hy, (h' p hp).2⟩⟩
  mix g A hA hne hanti f hf hff hfd hfe := by
    obtain ⟨x, hx, h'⟩ := h.mix g A hA hne hanti f hf hff hfd hfe
    refine ⟨x, hx, fun a y hay ↦ ?_⟩
    have ha : a ∈ Q.P := hanti.1 (hfd ▸ mem_dom.mpr ⟨y, hay⟩)
    obtain ⟨z, rfl, hz⟩ := hfe a y hay
    exact ⟨⟨ha, hx, hz, (h' a _ hay).1⟩, ha, hz, hx, (h' a _ hay).2⟩
  pure g hg U hU := by
    obtain ⟨x, hx, h'⟩ := h.pure g hg U hU
    refine ⟨x, hx, fun p hp ↦ ?_⟩
    obtain ⟨q, hq, h₁⟩ := h' p hp
    refine ⟨q, hq, h₁.imp (fun h₁ q' e' hq' he' hr ↦ ?_) fun h₁ q' e' r e hq' he' hr hU hqr hre ↦
      h₁ q' e' r e hq' he' hr.2.2.2 hU hqr hre.2.2.2⟩
    obtain ⟨q'', e'', r, e, h₂, h₃, h₄, h₅, h₆, h₇⟩ := h₁ q' e' hq' he' hr.2.2.2
    have hq'' := (ZFSet.pair_mem_prod.mp (Q.le_subset h₂)).1
    exact ⟨q'', e'', r, e, h₂, h₃, ⟨hq'', h₃, he', h₄⟩, h₅, h₆, hq'', h₃, hE _ _ _ h₇ h₃, h₇⟩

variable {M : CTM.{u}}

/-- The set `K` names an ultrafilter over `Q` and is suitable for the stage `j`. -/
structure IsTreeName (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (j : ZFSet.{u})
    (Q : ForcingPoset M.carrier) (K : ZFSet.{u}) : Prop where
  names : NamesUltrafilter Q K
  nice : Frame.IsNice M.carrier Q.P K
  suitable : R j (ZFSet.pair Q.P Q.le) K

/-- The iteration `D` has the data of `F`, and its iterands are chosen by the relation `R`. -/
structure Follows (D : GuideData M.carrier) (F : Frame M.carrier)
    (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  length : D.κ = F.κ
  base : D.b = F.b
  patterns : D.T = F.T
  /-- At the stages in the base the iterand is the poset `Z`. -/
  low : ∀ j ∈ D.κ, j ∈ D.b → ∀ Q, D.IsStage j Q → (∀ e, D.Ent j e ↔ e ∈ F.Z.P) ∧
    ∀ p e' e, D.Rel j p e' e ↔ p ∈ Q.P ∧ F.Z.Le e' e
  /-- At the other stages the iterand consists of trees or of letters. -/
  high : ∀ j ∈ D.κ, j ∉ D.b → ∀ Q, D.IsStage j Q →
    (∃ K, IsTreeName R j Q K ∧ (∀ e, D.Ent j e ↔ Entry M.carrier Q.P Q.le K e) ∧
      ∀ p e' e, D.Rel j p e' e ↔ EntryLe M.carrier Q.P Q.le K p e' e) ∨
    ((∀ K, ¬ IsTreeName R j Q K) ∧ (∀ e, D.Ent j e ↔ ∃ g ∈ FS.{u}, e = ZFSet.pair g ∅) ∧
      ∀ p e' e, D.Rel j p e' e ↔ p ∈ Q.P ∧ (∃ g ∈ FS.{u}, e' = ZFSet.pair g ∅) ∧ e' = e)

/-! ### The chain condition for the base -/

/-- The value at `0` of a condition, or the weakest condition of `Z`. -/
private def IsLow (F : Frame M.carrier) (p z : ZFSet.{u}) : Prop :=
  ZFSet.pair ∅ z ∈ p ∨ p = ∅ ∧ z = F.Z.one

/-- If the product of `Z` with the patterns satisfies the countable chain condition, then so does
the product of the conditions in a base with at most one stage with the patterns. -/
private theorem tailCCC_base {F : Frame M.carrier} (hb : F.b ⊆ {∅}) (hκ : F.b ⊆ F.κ)
    (hZ : ∀ X ∈ M.carrier, X ⊆ ZFSet.prod F.Z.P F.T → (∀ z t z' t', ZFSet.pair z t ∈ X →
      ZFSet.pair z' t' ∈ X → F.Z.Compat z z' → IsFunction (t ∪ t') →
        ZFSet.pair z t = ZFSet.pair z' t') → IsCountableIn M.carrier X)
    {D : GuideData M.carrier} (hDκ : D.κ = F.κ) (hDb : D.b = F.b) (hDT : D.T = F.T)
    (hE : ∀ j ∈ D.b, ∀ e, D.Ent j e ↔ e ∈ F.Z.P)
    (hR : ∀ j ∈ D.b, ∀ p ∈ D.conds j, ∀ e' e, D.Rel j p e' e ↔ F.Z.Le e' e) :
    D.TailCCC D.b := by
  have h0b {j : ZFSet.{u}} (hj : j ∈ D.b) : j = ∅ := ZFSet.mem_singleton.mp (hb (hDb ▸ hj))
  have h0 : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem _
  have h1 := F.Z.one_mem
  have hbM := D.b_mem
  have hCb := D.conds_mem hbM
  have hTM := D.patterns.mem
  have hZM := F.Z.P_mem
  have hd {p i e : ZFSet.{u}} (hp : p ∈ D.conds D.b) (he : ZFSet.pair i e ∈ p) :
      i = ∅ ∧ ∅ ∈ D.b ∧ e ∈ F.Z.P := by
    have hp' := D.mem_conds.mp hp
    have hi := hp'.2 (GuideData.dom_of_mem he)
    obtain rfl := h0b hi
    exact ⟨rfl, hi, (hE _ hi e).mp (hp'.1.subset he)⟩
  have hlow {p : ZFSet.{u}} (hp : p ∈ D.conds D.b) : ∃ z ∈ F.Z.P, IsLow F p z := by
    rcases ZFSet.eq_empty_or_nonempty p with rfl | ⟨x, hx⟩
    · exact ⟨_, F.Z.one_mem_P, .inr ⟨rfl, rfl⟩⟩
    · obtain ⟨i, e, rfl⟩ := (GuideData.cond_of_mem hp).isFunction.1 x hx
      obtain ⟨rfl, -, he⟩ := hd hp hx
      exact ⟨e, he, .inl hx⟩
  have hempty : (∅ : ZFSet.{u}) ∈ D.conds D.b := GuideData.empty_mem_conds
  have hleE {q : ZFSet.{u}} : D.Le q ∅ := fun _ _ h ↦ (ZFSet.notMem_empty _ h).elim
  -- compatible values give compatible conditions
  have hcompat {p p' z z' : ZFSet.{u}} (hp : p ∈ D.conds D.b) (hp' : p' ∈ D.conds D.b)
      (hz : IsLow F p z) (hz' : IsLow F p' z') (hc : F.Z.Compat z z') :
      ∃ r ∈ D.conds D.b, D.Le r p ∧ D.Le r p' := by
    by_cases h : p = ∅ ∧ p' = ∅
    · obtain ⟨rfl, rfl⟩ := h
      exact ⟨∅, hempty, hleE, hleE⟩
    have hb0 : ∅ ∈ D.b := by
      by_contra hb0
      have key {p : ZFSet.{u}} (hp : p ∈ D.conds D.b) : p = ∅ := by
        rcases ZFSet.eq_empty_or_nonempty p with rfl | ⟨x, hx⟩
        · rfl
        · obtain ⟨i, e, rfl⟩ := (GuideData.cond_of_mem hp).isFunction.1 x hx
          exact (hb0 (hd hp hx).2.1).elim
      exact h ⟨key hp, key hp'⟩
    obtain ⟨w, hw, hwz, hwz'⟩ := hc
    have hwM := trans hZM hw
    have hm {a e : ZFSet.{u}} (h : ZFSet.pair a e ∈ ({ZFSet.pair ∅ w} : ZFSet.{u})) :
        a = ∅ ∧ e = w := ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h)
    have hdom : dom ({ZFSet.pair ∅ w} : ZFSet.{u}) = {∅} := by
      ext a
      rw [mem_dom, ZFSet.mem_singleton]
      exact ⟨fun ⟨e, h⟩ ↦ (hm h).1, fun h ↦ ⟨w, ZFSet.mem_singleton.mpr (by rw [h])⟩⟩
    have hsub : ({∅} : ZFSet.{u}) ⊆ D.b := fun a ha ↦ ZFSet.mem_singleton.mp ha ▸ hb0
    have hbκ : D.b ⊆ D.κ := by rw [hDb, hDκ]; exact hκ
    have hr : ({ZFSet.pair ∅ w} : ZFSet.{u}) ∈ D.conds D.b := by
      refine D.mem_conds.mpr ⟨⟨singleton_mem (pair_mem h0 hwM), fun z hz ↦ ?_, ⟨fun z hz ↦
        ⟨_, _, ZFSet.mem_singleton.mp hz⟩, fun a x y hx hy ↦ (hm hx).2.trans (hm hy).2.symm⟩,
          hdom ▸ hsub.trans hbκ, hdom ▸ isCountableIn_singleton h0, ∅,
            GuideData.empty_mem_patterns, fun j g ↦ ⟨fun h ↦ (ZFSet.notMem_empty _ h).elim,
              fun ⟨hj, x, hx⟩ ↦ (hj ((hm hx).1 ▸ hb0)).elim⟩⟩, hdom ▸ hsub⟩
      obtain rfl := ZFSet.mem_singleton.mp hz
      exact (hE _ hb0 w).mpr hw
    have key {p z : ZFSet.{u}} (hp : p ∈ D.conds D.b) (hz : IsLow F p z) (hwz : F.Z.Le w z) :
        D.Le {ZFSet.pair ∅ w} p := by
      rcases hz with hz | ⟨rfl, -⟩
      · intro i e he
        obtain ⟨rfl, -, -⟩ := hd hp he
        obtain rfl := (GuideData.cond_of_mem hp).isFunction.2 _ _ _ hz he
        exact ⟨w, ZFSet.mem_singleton.mpr rfl, (hR _ hb0 _ (GuideData.restrict_mem_conds
          (GuideData.cond_of_mem hr) h0) _ _).mpr hwz⟩
      · exact hleE
    exact ⟨_, hr, key hp hz hwz, key hp' hz' hwz'⟩
  intro A hA hAe hAc
  have hAi {p t : ZFSet.{u}} (h : ZFSet.pair p t ∈ A) : p ∈ D.conds D.b ∧ t ∈ D.T := by
    obtain ⟨p', hp, t', ht, -, he⟩ := hAe _ h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hp, ht⟩
  have hlowd : Definable2 M.carrier (IsLow F) := by
    unfold IsLow
    zfdef
  let X := ZFSet.pairSep (fun z t ↦ ∃ p ∈ D.conds D.b, ZFSet.pair p t ∈ A ∧ IsLow F p z) F.Z.P D.T
  have hX : X ∈ M.carrier := pairSep_mem (by zfdef [hlowd]) hZM hTM
  have hXi {z t : ZFSet.{u}} : ZFSet.pair z t ∈ X ↔ z ∈ F.Z.P ∧ t ∈ D.T ∧
      ∃ p ∈ D.conds D.b, ZFSet.pair p t ∈ A ∧ IsLow F p z := pair_mem_pairSep_iff
  have hXc := hZ X hX (fun x hx ↦ by
      obtain ⟨z, hz, t, ht, rfl, -⟩ := ZFSet.mem_pairSep.mp hx
      exact ZFSet.pair_mem_prod.mpr ⟨hz, hDT ▸ ht⟩) fun z t z' t' h h' hc hf ↦ by
    obtain ⟨-, -, p, hp, hpt, hz⟩ := hXi.mp h
    obtain ⟨-, -, p', hp', hpt', hz'⟩ := hXi.mp h'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hAc p t p' t' hpt hpt' (hcompat hp hp' hz hz' hc) hf)
    rcases hz with hz | ⟨rfl, rfl⟩ <;> rcases hz' with hz' | ⟨h₃, rfl⟩
    · rw [(GuideData.cond_of_mem hp).isFunction.2 _ _ _ hz hz']
    · exact (ZFSet.notMem_empty _ (h₃ ▸ hz)).elim
    · exact (ZFSet.notMem_empty _ hz').elim
    · rfl
  refine countable_of_rel hX hA hXc (R := fun x a ↦ ∃ z ∈ M.carrier, ∃ p ∈ M.carrier,
    ∃ t ∈ M.carrier, x = ZFSet.pair z t ∧ a = ZFSet.pair p t ∧ IsLow F p z) (by zfdef [hlowd])
      (fun a ha ↦ ?_) ?_
  · obtain ⟨p, hp, t, ht, -, rfl⟩ := hAe a ha
    obtain ⟨z, hz, hl⟩ := hlow hp
    exact ⟨_, hXi.mpr ⟨hz, ht, p, hp, ha, hl⟩, z, trans hZM hz, p, trans hCb hp, t, trans hTM ht,
      rfl, rfl, hl⟩
  · rintro x hx a ha a' ha' ⟨z, -, p, -, t, -, rfl, rfl, hl⟩ ⟨z', -, p', -, t', -, he, rfl, hl'⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    refine hAc p t p' t ha ha' (hcompat (hAi ha).1 (hAi ha').1 hl hl' ?_) ?_
    · have hz := (hXi.mp hx).1
      exact ⟨z, hz, F.Z.le_refl z hz, F.Z.le_refl z hz⟩
    · have ht := D.patterns.isFunction t (hAi ha).2
      refine isFunction_mono ht fun x hx ↦ (ZFSet.mem_union.mp hx).elim id id

/-! ### Existence -/

/-- **The iteration exists.** The base has at most one stage. The only hypothesis about the patterns
beyond the ones in the frame is the countable chain condition for their product with `Z`. -/
theorem Frame.exists_iteration (F : Frame M.carrier) (hb : F.b ⊆ {∅}) (hκ : F.b ⊆ F.κ)
    {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable3 M.carrier R)
    (hZ : ∀ X ∈ M.carrier, X ⊆ ZFSet.prod F.Z.P F.T → (∀ z t z' t', ZFSet.pair z t ∈ X →
      ZFSet.pair z' t' ∈ X → F.Z.Compat z z' → IsFunction (t ∪ t') →
        ZFSet.pair z t = ZFSet.pair z' t') → IsCountableIn M.carrier X) :
    ∃ D : GuideData M.carrier, Follows D F R ∧ D.IsIteration := by
  obtain ⟨C, hC, -, hCs⟩ := exists_recursive_choice F.κ_mem F.κ_ord
    (fun j hj C hC ↦ F.codes_mem hj hC) F.definable_codes (F.definable_step hR) fun j hj C hC ↦
      F.exists_step R (trans F.κ_mem hj) hC
  let D := F.data C hC
  have hcode : D.IsCodedBy C := F.data_isCodedBy hC
  have hj {j : ZFSet.{u}} (hj : j ∈ F.κ) : ∃ v ∈ M.carrier,
      F.CodesStage R j (D.conds j) (F.ord C j) v ∧ ∀ x, ZFSet.pair j x ∈ C ↔ x ∈ v := by
    obtain ⟨v, hv, h, hv'⟩ := hCs j hj
    have hjM := trans F.κ_mem hj
    have hC' := restrict_mem hC hjM
    have hjκ : j ⊆ F.κ := F.κ_ord.isTransitive _ hj
    have hag : GuideData.Agree (F.data (Forcing.restrict C j) hC') D j :=
      (F.data_isCodedBy hC').agree hcode rfl hjκ hjκ (fun _ _ ↦ .rfl)
        (restrict_restrict' fun _ h ↦ h)
    have hc : F.cond (Forcing.restrict C j) j = D.conds j := by
      rw [F.cond_eq hC', hag.conds_eq]
    have ho : F.ord (Forcing.restrict C j) j = F.ord C j := by
      refine ext_pairs (fun z hz ↦ ?_) (fun z hz ↦ ?_) fun q p ↦ ?_
      · obtain ⟨q, p, h⟩ := F.exists_pair_of_mem_ord hz
        exact ⟨q, p, h⟩
      · obtain ⟨q, p, h⟩ := F.exists_pair_of_mem_ord hz
        exact ⟨q, p, h⟩
      · rw [F.mem_ord hC', F.mem_ord hC, hc, F.cond_eq hC]
        refine and_congr_right fun _ ↦ and_congr_right fun hp ↦ ?_
        rw [← hag.conds_eq] at hp
        exact hag.le_iff hp
    rw [Frame.Step, hc, ho] at h
    exact ⟨v, hv, h, hv'⟩
  have hQ {j : ZFSet.{u}} {Q : ForcingPoset M.carrier} (h : D.IsStage j Q) : F.ord C j = Q.le := by
    refine ext_pairs (fun z hz ↦ ?_) (fun z hz ↦ ?_) fun q p ↦ ?_
    · exact F.exists_pair_of_mem_ord hz
    · obtain ⟨q, -, p, -, rfl⟩ := ZFSet.mem_prod.mp (Q.le_subset hz)
      exact ⟨q, p, rfl⟩
    · rw [F.mem_ord hC, F.cond_eq hC]
      exact (h.le_iff q p).symm
  have hent {j e : ZFSet.{u}} (h : j ∈ F.κ) : D.Ent j e ↔
      ZFSet.pair j (ZFSet.pair (zfNat 0) e) ∈ C := hcode.ent j h e
  have hrel {j p e' e : ZFSet.{u}} (h : j ∈ F.κ) : D.Rel j p e' e ↔
      ZFSet.pair j (ZFSet.pair (zfNat 1) (ZFSet.pair p (ZFSet.pair e' e))) ∈ C :=
    hcode.rel j h p e' e
  have hn (n : ℕ) : zfNat.{u} n ∈ M.carrier := Frame.nat_mem n
  have hne {m n : ℕ} (h : m ≠ n) {x y : ZFSet.{u}} :
      ZFSet.pair (zfNat m) x ≠ ZFSet.pair (zfNat n) y := fun h' ↦
    h (zfNat_injective (ZFSet.pair_inj.mp h').1)
  have hmem {v n x : ZFSet.{u}} (hv : v ∈ M.carrier) (h : ZFSet.pair n x ∈ v) :
      ZFSet.pair n x ∈ M.carrier := trans hv h
  have h0 : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem _
  have hF : FS.{u} ∈ M.carrier := FS_mem
  -- the three kinds of stages
  have hlow {j : ZFSet.{u}} (hjκ : j ∈ F.κ) (hjb : j ∈ F.b) : (∀ e, D.Ent j e ↔ e ∈ F.Z.P) ∧
      ∀ p e' e, D.Rel j p e' e ↔ p ∈ D.conds j ∧ F.Z.Le e' e := by
    obtain ⟨v, hv, hs, hvC⟩ := hj hjκ
    have hs : Frame.CodesPoset M.carrier F.Z.P F.Z.le (D.conds j) v :=
      hs.elim (·.2) fun h ↦ (h.1 hjb).elim
    refine ⟨fun e ↦ ?_, fun p e' e ↦ ?_⟩
    · rw [hent hjκ, hvC]
      constructor
      · intro h
        rcases (hs _ (hmem hv h)).mp h with ⟨z, hz, h⟩ | ⟨_, _, _, _, _, _, h, -⟩
        · exact (ZFSet.pair_inj.mp h).2 ▸ hz
        · exact (hne zero_ne_one h).elim
      · exact fun h ↦ (hs _ (pair_mem (hn 0) (trans F.Z.P_mem h))).mpr (.inl ⟨e, h, rfl⟩)
    · rw [hrel hjκ, hvC]
      constructor
      · intro h
        rcases (hs _ (hmem hv h)).mp h with ⟨z, hz, h⟩ | ⟨_, hp, _, _, _, _, h, hl⟩
        · exact (hne one_ne_zero h).elim
        · obtain ⟨rfl, h₃⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp h).2
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₃
          exact ⟨hp, hl⟩
      · rintro ⟨hp, hl⟩
        obtain ⟨he', he⟩ := ZFSet.pair_mem_prod.mp (F.Z.le_subset hl)
        exact (hs _ (pair_mem (hn 1) (pair_mem (GuideData.cond_of_mem hp).mem
          (pair_mem (trans F.Z.P_mem he') (trans F.Z.P_mem he))))).mpr
            (.inr ⟨p, hp, e', he', e, he, rfl, hl⟩)
  have hhigh {j : ZFSet.{u}} (hjκ : j ∈ F.κ) (hjb : j ∉ F.b) :
      (∃ K ∈ M.carrier, Frame.IsChoice M.carrier R j (D.conds j) (F.ord C j) K ∧
        (∀ e, D.Ent j e ↔ Entry M.carrier (D.conds j) (F.ord C j) K e) ∧
        ∀ p e' e, D.Rel j p e' e ↔ EntryLe M.carrier (D.conds j) (F.ord C j) K p e' e) ∨
      ((¬ ∃ K ∈ M.carrier, Frame.IsChoice M.carrier R j (D.conds j) (F.ord C j) K) ∧
        (∀ e, D.Ent j e ↔ ∃ g ∈ FS.{u}, e = ZFSet.pair g ∅) ∧
        ∀ p e' e, D.Rel j p e' e ↔ p ∈ D.conds j ∧ (∃ g ∈ FS.{u}, e' = ZFSet.pair g ∅) ∧
          e' = e) := by
    obtain ⟨v, hv, hs, hvC⟩ := hj hjκ
    have hs := (hs.resolve_left fun h ↦ hjb h.1).2
    have hEM {K e : ZFSet.{u}} (h : Entry M.carrier (D.conds j) (F.ord C j) K e) :
        e ∈ M.carrier := by
      obtain ⟨s, hs, x, hx, rfl, -⟩ := h
      exact pair_mem (trans hF hs) hx
    refine hs.imp (fun ⟨K, hK, hc, hs⟩ ↦ ⟨K, hK, hc, fun e ↦ ?_, fun p e' e ↦ ?_⟩)
      fun ⟨hc, hs⟩ ↦ ⟨hc, fun e ↦ ?_, fun p e' e ↦ ?_⟩
    · rw [hent hjκ, hvC]
      constructor
      · intro h
        rcases (hs _ (hmem hv h)).mp h with ⟨z, -, h, hz⟩ | ⟨_, -, _, -, _, -, h, -⟩ | h
        · exact (ZFSet.pair_inj.mp h).2 ▸ hz
        · exact (hne zero_ne_one h).elim
        · exact (hne (by decide) h).elim
      · exact fun h ↦ (hs _ (pair_mem (hn 0) (hEM h))).mpr (.inl ⟨e, hEM h, rfl, h⟩)
    · rw [hrel hjκ, hvC]
      constructor
      · intro h
        rcases (hs _ (hmem hv h)).mp h with ⟨z, -, h, hz⟩ | ⟨_, -, _, -, _, -, h, hl⟩ | h
        · exact (hne one_ne_zero h).elim
        · obtain ⟨rfl, h₃⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp h).2
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₃
          exact hl
        · exact (hne (by decide) h).elim
      · intro h
        have hp := (GuideData.cond_of_mem h.1).mem
        have he' := hEM h.2.1
        have he := hEM h.2.2.1
        exact (hs _ (pair_mem (hn 1) (pair_mem hp (pair_mem he' he)))).mpr
          (.inr (.inl ⟨p, hp, e', he', e, he, rfl, h⟩))
    · rw [hent hjκ, hvC]
      constructor
      · intro h
        rcases (hs _ (hmem hv h)).mp h with ⟨g, hg, h⟩ | ⟨_, _, _, _, h⟩
        · exact ⟨g, hg, (ZFSet.pair_inj.mp h).2⟩
        · exact (hne zero_ne_one h).elim
      · rintro ⟨g, hg, rfl⟩
        exact (hs _ (pair_mem (hn 0) (pair_mem (trans hF hg) h0))).mpr (.inl ⟨g, hg, rfl⟩)
    · rw [hrel hjκ, hvC]
      constructor
      · intro h
        rcases (hs _ (hmem hv h)).mp h with ⟨g, hg, h⟩ | ⟨_, hp, g, hg, h⟩
        · exact (hne one_ne_zero h).elim
        · obtain ⟨rfl, h₃⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp h).2
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₃
          exact ⟨hp, ⟨g, hg, rfl⟩, rfl⟩
      · rintro ⟨hp, ⟨g, hg, rfl⟩, rfl⟩
        have hgM := pair_mem (trans hF hg) h0
        exact (hs _ (pair_mem (hn 1) (pair_mem (GuideData.cond_of_mem hp).mem
          (pair_mem hgM hgM)))).mpr (.inr ⟨p, hp, g, hg, rfl⟩)
  have hfol : Follows D F R := by
    refine ⟨rfl, rfl, rfl, fun j hjκ hjb Q hs ↦ ?_, fun j hjκ hjb Q hs ↦ ?_⟩
    · rw [hs.P_eq]
      exact hlow hjκ hjb
    · have h := hhigh hjκ hjb
      rw [← hs.P_eq, hQ hs] at h
      refine h.imp (fun ⟨K, hK, hc, h⟩ ↦ ⟨K, ⟨hc.2.1.names hK, hc.1, hc.2.2⟩, h⟩)
        fun ⟨hc, h⟩ ↦ ⟨fun K hK ↦ hc ⟨K, hK.names.1, hK.nice,
          (ultraName_iff hK.names.1).mpr hK.names, hK.suitable⟩, h⟩
  refine ⟨D, hfol, ?_, ?_, ?_, ?_, ?_⟩
  · intro j hjκ hjb Q hs
    obtain ⟨h₁, h₂⟩ := hfol.low j hjκ hjb Q hs
    refine ⟨fun p hp e he ↦ (h₂ _ _ _).mpr ⟨hp, F.Z.le_refl e ((h₁ e).mp he)⟩,
      fun p hp e₁ e₂ e₃ h h' ↦ (h₂ _ _ _).mpr ⟨hp, ((h₂ _ _ _).mp h).2.trans ((h₂ _ _ _).mp h').2⟩,
      fun p q e' e hq h ↦ (h₂ _ _ _).mpr ⟨(ZFSet.pair_mem_prod.mp (Q.le_subset hq)).1,
        ((h₂ _ _ _).mp h).2⟩⟩
  · intro j hjκ hjb Q hs _
    rcases hfol.high j hjκ hjb Q hs with ⟨K, hK, h₁, h₂⟩ | ⟨-, h₁, h₂⟩
    · rw [show D.Ent j = _ from funext fun e ↦ propext (h₁ e),
        show D.Rel j = _ from funext fun p ↦ funext fun e' ↦ funext fun e ↦ propext (h₂ p e' e)]
      exact isIterand_treePoset hK.names
    · rw [show D.Ent j = _ from funext fun e ↦ propext (h₁ e),
        show D.Rel j = _ from funext fun p ↦ funext fun e' ↦ funext fun e ↦ propext (h₂ p e' e)]
      convert (isIterand_letters Q {g | g ∈ FS.{u}}).restrict fun p e' e h h' ↦ h ▸ h' using 5
      constructor
      · rintro ⟨h, rfl⟩
        exact ⟨h, h, rfl⟩
      · exact fun h ↦ ⟨h.1, h.2.2⟩
  · intro t ht j g hjg
    obtain ⟨hjκ, hjb⟩ := ZFSet.mem_sdiff.mp (F.patterns.dom_subset t ht (GuideData.dom_of_mem hjg))
    have hg := F.value t ht j g hjg
    refine ⟨∅, ?_⟩
    rcases hhigh hjκ hjb with ⟨K, hK, hc, h₁, -⟩ | ⟨-, h₁, -⟩
    · refine (h₁ _).mpr ⟨g, hg, ∅, h0, rfl, fun z hz ↦ (ZFSet.notMem_empty _ hz).elim,
        fun u hu p hp ↦ ?_⟩
      obtain ⟨q, hq, hqp, c, hcM, hqc, -⟩ := hc.2.1.ultra ∅ h0 p hp
      exact ⟨q, hq, hqp, c, hcM, hqc, fun _ _ _ _ _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
    · exact (h₁ _).mpr ⟨g, hg, rfl⟩
  · intro j hjκ hjb g x hgx
    refine F.single j hjκ hjb g ?_
    rcases hhigh hjκ hjb with ⟨K, hK, hc, h₁, -⟩ | ⟨-, h₁, -⟩
    · obtain ⟨s, hs, x', -, he, -⟩ := (h₁ _).mp hgx
      exact (ZFSet.pair_inj.mp he).1 ▸ hs
    · obtain ⟨s, hs, he⟩ := (h₁ _).mp hgx
      exact (ZFSet.pair_inj.mp he).1 ▸ hs
  · exact tailCCC_base hb hκ hZ rfl rfl rfl (fun j hjb ↦ (hlow (hκ hjb) hjb).1)
      fun j hjb p hp e' e ↦ ((hlow (hκ hjb) hjb).2 p e' e).trans (and_iff_right hp)

/-! ### Locality -/

/-- Two iterations agree below `i` if the patterns and the relations agree there, and if the
relation determines the names below `i`. -/
theorem Follows.agree {D D' : GuideData M.carrier} {F F' : Frame M.carrier}
    {R R' : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (h : Follows D F R) (h' : Follows D' F' R')
    (hD : D.IsIteration) {i : ZFSet.{u}} (hi : ZFSet.IsOrdinal i) (hκ : i ⊆ D.κ) (hκ' : i ⊆ D'.κ)
    (hb : F.b = F'.b) (hZ : F.Z = F'.Z) (hT : ∀ t, dom t ⊆ i → (t ∈ F.T ↔ t ∈ F'.T))
    (hR : ∀ j ∈ i, ∀ X K, R j X K ↔ R' j X K)
    (hu : ∀ j ∈ i, ∀ Q : ForcingPoset M.carrier, D.IsStage j Q → ∀ K K', IsTreeName R j Q K →
      IsTreeName R j Q K' → K = K') : GuideData.Agree D D' i := by
  have hDb : D.b = D'.b := h.base.trans (hb.trans h'.base.symm)
  have key : ∀ j, j ∈ i → (∀ e, D.Ent j e ↔ D'.Ent j e) ∧
      ∀ p e' e, D.Rel j p e' e ↔ D'.Rel j p e' e := by
    intro j
    induction j using ZFSet.inductionOn with
    | h j ih =>
      intro hj
      have hji : j ⊆ i := hi.isTransitive _ hj
      have hag : GuideData.Agree D D' j := by
        refine ⟨hDb, hji.trans hκ, hji.trans hκ', fun t ht ↦ ?_, fun l hl ↦ (ih l hl (hji hl)).1,
          fun l hl ↦ (ih l hl (hji hl)).2⟩
        rw [h.patterns, h'.patterns]
        exact hT t (ht.trans hji)
      have hjc := D.cut_top.of_mem (hκ hj)
      obtain ⟨Q, hQ, -⟩ := (hD.good hjc).exists_stage hjc
      have hQ' : D'.IsStage j Q := by
        refine ⟨hQ.P_eq.trans hag.conds_eq, fun q p ↦ (hQ.le_iff q p).trans ?_⟩
        rw [hag.conds_eq]
        refine and_congr_right fun _ ↦ and_congr_right fun hp ↦ ?_
        rw [← hag.conds_eq] at hp
        exact hag.le_iff hp
      have hN {K : ZFSet.{u}} : IsTreeName R j Q K ↔ IsTreeName R' j Q K :=
        ⟨fun h ↦ ⟨h.names, h.nice, (hR j hj _ _).mp h.suitable⟩,
          fun h ↦ ⟨h.names, h.nice, (hR j hj _ _).mpr h.suitable⟩⟩
      by_cases hjb : j ∈ D.b
      · obtain ⟨h₁, h₂⟩ := h.low j (hκ hj) hjb Q hQ
        obtain ⟨h₁', h₂'⟩ := h'.low j (hκ' hj) (hDb ▸ hjb) Q hQ'
        rw [← hZ] at h₁' h₂'
        exact ⟨fun e ↦ (h₁ e).trans (h₁' e).symm, fun p e' e ↦ (h₂ p e' e).trans (h₂' p e' e).symm⟩
      · rcases h.high j (hκ hj) hjb Q hQ with ⟨K, hK, h₁, h₂⟩ | ⟨hK, h₁, h₂⟩ <;>
          rcases h'.high j (hκ' hj) (hDb ▸ hjb) Q hQ' with ⟨K', hK', h₁', h₂'⟩ | ⟨hK', h₁', h₂'⟩
        · obtain rfl := hu j hj Q hQ K K' hK (hN.mpr hK')
          exact ⟨fun e ↦ (h₁ e).trans (h₁' e).symm,
            fun p e' e ↦ (h₂ p e' e).trans (h₂' p e' e).symm⟩
        · exact (hK' K (hN.mp hK)).elim
        · exact (hK K' (hN.mpr hK')).elim
        · exact ⟨fun e ↦ (h₁ e).trans (h₁' e).symm,
            fun p e' e ↦ (h₂ p e' e).trans (h₂' p e' e).symm⟩
  refine ⟨hDb, hκ, hκ', fun t ht ↦ ?_, fun j hj ↦ (key j hj).1, fun j hj ↦ (key j hj).2⟩
  rw [h.patterns, h'.patterns]
  exact hT t ht

end TopologyByExample.Forcing.EightModels

end
