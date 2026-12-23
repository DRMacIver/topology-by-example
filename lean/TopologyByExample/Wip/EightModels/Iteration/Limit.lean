/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Iteration.Steps
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Internal.DependentChoice

/-!
# Pure truth at limits of countable cofinality

Let a countable sequence of cuts converge to `k`. Suppose that below some pair at the first cut no
pair is a witness for rejecting a given event at `k` or its orthogonal complement. Fix one pattern
whose domain contains the stages of countably many countable sets of pairs. Along this pattern we
construct successively conditions at the cuts of the sequence below which there are no witnesses.
Their union is a condition, and has an extension which rejects the event or its complement. The
guides of the extension differ from the fixed pattern at finitely many stages only, so that the
extension yields a witness at a late cut. This is a contradiction.

The construction follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.
The notes use ranks of states instead of the argument by contradiction.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EightModels

open TransitiveModel

section Apply

variable {V : Set ZFSet.{u}} [TransitiveModel V] {t s : (ℕ → ZFSet.{u}) → ZFSet.{u}}

theorem mem_apply_iff {f a z : ZFSet.{u}} :
    z ∈ apply f a ↔ ∃ b, ZFSet.pair a b ∈ f ∧ z ∈ b := by
  unfold apply
  simp only [ZFSet.mem_sUnion, ZFSet.mem_sep]
  exact ⟨fun ⟨b, hb, hz⟩ ↦ ⟨b, hb.2, hz⟩, fun ⟨b, hb, hz⟩ ↦ ⟨b, ⟨mem_ran.mpr ⟨a, hb⟩, hb⟩, hz⟩⟩

/-- Values of functions are definable terms. -/
theorem DefTerm.apply (ht : DefTerm V t) (hs : DefTerm V s) :
    DefTerm V (fun ρ ↦ apply (t ρ) (s ρ)) := by
  refine .app2 (F := fun a b ↦ Forcing.apply a b) ?_ (fun _ ha _ hb ↦ apply_mem ha hb) ht hs
  have h : Definable3 V fun y f a ↦ (∀ z ∈ y, ∃ b ∈ V, ZFSet.pair a b ∈ f ∧ z ∈ b) ∧
      ∀ b ∈ V, ZFSet.pair a b ∈ f → b ⊆ y := by zfdef
  refine h.of_iff fun ρ hρ ↦ ⟨fun h ↦ ZFSet.ext fun z ↦ ?_, fun h ↦ ?_⟩
  · rw [mem_apply_iff]
    refine ⟨fun hz ↦ ?_, fun ⟨b, hb, hz⟩ ↦ h.2 b (of_pair_mem (trans (hρ 1) hb)).2 hb hz⟩
    obtain ⟨b, -, hb⟩ := h.1 z hz
    exact ⟨b, hb⟩
  · refine ⟨fun z hz ↦ ?_, fun b _ hb z hz ↦ ?_⟩
    · rw [h] at hz
      obtain ⟨b, hb, hz⟩ := mem_apply_iff.mp hz
      exact ⟨b, (of_pair_mem (trans (hρ 1) hb)).2, hb, hz⟩
    · rw [h]
      exact mem_apply_iff.mpr ⟨b, hb, hz⟩

/-- The set of conditions below a cut is a definable term. -/
theorem DefTerm.conds (D : GuideData V) (ht : DefTerm V t) : DefTerm V (fun ρ ↦ D.conds (t ρ)) := by
  refine .app1 (F := D.conds) ?_ (fun _ h ↦ D.conds_mem h) ht
  have h : Definable2 V fun y k ↦ (∀ p ∈ y, p ∈ D.conds k) ∧ ∀ p ∈ V, p ∈ D.conds k → p ∈ y :=
    .and (.ball' (.var 0) (D.definable_mem_conds.app (.var 0) (.var 2)))
      (.all' (.imp (D.definable_mem_conds.app (.var 0) (.var 2)) (.mem' (.var 0) (.var 1))))
  refine h.of_iff fun ρ _ ↦ ⟨fun h ↦ ?_, fun h ↦ ⟨fun p hp ↦ h ▸ hp, fun p _ hp ↦ h ▸ hp⟩⟩
  exact ZFSet.ext fun p ↦ ⟨h.1 p, fun hp ↦ h.2 p (GuideData.cond_of_mem hp).mem hp⟩

end Apply

/-- Derive definability of predicates which also contain values of functions. -/
syntax "gadef" term : tactic

macro_rules
| `(tactic| gadef $D) => `(tactic| (
    have hTT := (GuideData.patterns $D).mem
    try unfold Definable1
    try unfold Definable2
    try unfold Definable3
    repeat' ((try beta_reduce); first
      | with_reducible exact DefTerm.var _
      | with_reducible exact DefTerm.const (by assumption)
      | with_reducible exact DefTerm.const TransitiveModel.omega_mem
      | with_reducible refine DefTerm.pair ?_ ?_
      | with_reducible refine DefTerm.succ ?_
      | with_reducible refine DefTerm.dom ?_
      | with_reducible refine Forcing.DefTerm.restrict ?_ ?_
      | with_reducible refine EightModels.DefTerm.above ?_ ?_
      | with_reducible refine EightModels.DefTerm.union ?_ ?_
      | with_reducible refine Definable2.app (GuideData.definable_mem_conds $D) ?_ ?_
      | with_reducible refine Definable2.app (GuideData.definable_le $D) ?_ ?_
      | with_reducible refine Definable2.app (GuideData.definable_fits $D) ?_ ?_
      | with_reducible refine Definable3.app EightModels.definable_along ?_ ?_ ?_
      | with_reducible refine GuideData.definablePred_bex_conds $D ?_ ?_
      | with_reducible refine GuideData.definablePred_ball_conds $D ?_ ?_
      | with_reducible exact DefinablePred.prop' _
      | with_reducible refine DefinablePred.mem' ?_ ?_
      | with_reducible refine DefinablePred.eq' ?_ ?_
      | with_reducible refine DefinablePred.subset' ?_ ?_
      | with_reducible refine DefinablePred.not ?_
      | with_reducible refine DefinablePred.and ?_ ?_
      | with_reducible refine DefinablePred.or ?_ ?_
      | with_reducible refine DefinablePred.ex' ?_
      | with_reducible refine DefinablePred.all' ?_
      | with_reducible refine DefinablePred.bex' ?_ ?_
      | with_reducible refine DefinablePred.ball' ?_ ?_
      | with_reducible refine DefinablePred.imp ?_ ?_
      | with_reducible refine EightModels.DefTerm.apply ?_ ?_
      | with_reducible refine EightModels.DefTerm.conds $D ?_
      | with_reducible refine Definable1.app EightModels.definable_isFunction ?_
      | with_reducible refine Definable1.app definable1_isCountableIn ?_)))

namespace GuideData

variable {M : Set ZFSet.{u}} [TransitiveModel M] {D : GuideData M}
  {i j k p q r s t w U U' X Y A : ZFSet.{u}}

/-- If no pair below `(p, t)` at the cut `i` is a witness for rejecting `U` or its complement at the
cut `k`, then below `(p, t)` there is a condition at the cut `j`, along the pattern, with the same
property. -/
theorem exists_wit_next (hg : D.Good D.κ) (hk : D.Cut k) (hj : D.Cut j) (hi : D.Cut i)
    (hb : D.b ⊆ i) (hij : i ⊆ j) (hjk : j ⊆ k) (hc : D.TailCCC j) (hPT : D.PureTruth i j)
    (hU : U ∈ M) (hX : ∀ p t, ZFSet.pair p t ∈ X → D.Wit j k U p t ∨ D.Wit j k (D.perp k U) p t)
    (hY : ∀ p ∈ D.conds i, ∀ t, D.Tail i t → D.Wit i k U p t ∨ D.Wit i k (D.perp k U) p t →
      ZFSet.pair p t ∈ Y) (hp : p ∈ D.conds i) (ht : D.Tail i t) (hr : D.Rejects i Y p t) :
    ∃ p' ∈ D.conds i, D.Le p' p ∧ ∃ t', D.Tail i t' ∧ t ⊆ t' ∧ D.Wit i j X p' t' := by
  have hU' := perp_mem (D := D) hk.mem hU
  have key {Z : ZFSet.{u}} (hZ : Z ∈ M) (hZU : ∀ p t, D.Wit i k Z p t → D.Wit i k U p t ∨
      D.Wit i k (D.perp k U) p t) {p₀ t₀ : ZFSet.{u}} (hp₀ : p₀ ∈ D.conds i) (ht₀ : D.Tail i t₀)
      (hle : D.Le p₀ p) (htt : t ⊆ t₀) : ∃ p' ∈ D.conds i, D.Le p' p₀ ∧ ∃ t', D.Tail i t' ∧
        t₀ ⊆ t' ∧ D.Wit i j (D.wit j k Z) p' t' := by
    obtain ⟨p₁, hp₁, hle₁, t₁, ht₁, htt₁, h | h⟩ := hPT _ (wit_mem (D := D) hj.mem hk.mem hZ) p₀ hp₀
      t₀ ht₀
    · exact ⟨p₁, hp₁, hle₁, t₁, ht₁, htt₁, h⟩
    · obtain ⟨q, hq, hqp, ha, hrq⟩ := h
      obtain ⟨w, hw, htw, hwit⟩ := exists_wit hg hk (hb.trans hij) hjk hj hc hZ hq
        (Tail.above ht₁.1 hj.mem) hrq
      obtain ⟨w', hw', htw', h⟩ := hwit.glue hij hjk ha ht₁ hw htw
      rw [hqp] at h
      exact (hr p₁ hp₁ (hg.le_trans (cond_of_mem hp₁) (cond_of_mem hp₀) (cond_of_mem hp) hle₁ hle)
        w' hw'.1 hw'.2 (htt.trans (htt₁.trans htw')) ⟨p₁, hp₁, w', hw'.1,
          hY p₁ hp₁ w' hw' (hZU _ _ h), hg.le_refl (cond_of_mem hp₁), fun _ h ↦ h⟩).elim
  obtain ⟨p₁, hp₁, hle₁, t₁, ht₁, htt₁, h₁⟩ := key hU (fun _ _ ↦ .inl) hp ht
    (hg.le_refl (cond_of_mem hp)) fun _ h ↦ h
  obtain ⟨p₂, hp₂, hle₂, t₂, ht₂, htt₂, h₂⟩ := key hU' (fun _ _ ↦ .inr) hp₁ ht₁ hle₁ htt₁
  obtain ⟨q₁, hq₁, hq₁p, ha₁, hr₁⟩ := h₁.mono hg hj hb hij hi hp₂ hle₂ htt₂
  obtain ⟨q₂, hq₂, hq₂p, ha₂, hr₂⟩ := h₂
  have hrf := hg.le_refl (cond_of_mem hp₂)
  obtain ⟨q, hq, hqp, ha, hle₃, hle₄⟩ := (hg.mono hj.subset).amalgamate hj hb hij hi.mem hi.ord hq₁
    hq₂ hp₂ (hq₁p.symm ▸ hrf) (hq₂p.symm ▸ hrf) ht₂.1 ha₁ ha₂
  have hr₁ := hr₁.mono hg (cond_of_mem hq) (cond_of_mem hq₁) hle₃ fun _ h ↦ h
  have hr₂ := hr₂.mono hg (cond_of_mem hq) (cond_of_mem hq₂) hle₄ fun _ h ↦ h
  refine ⟨p₂, hp₂, hg.le_trans (cond_of_mem hp₂) (cond_of_mem hp₁) (cond_of_mem hp) hle₂ hle₁, t₂,
    ht₂, htt₁.trans htt₂, q, hq, hqp, ha, fun c hc hcq w hw hwj htw ⟨r, hr, u, hu, hru, h₃,
      h₄⟩ ↦ ?_⟩
  have hcc := cond_of_mem hc
  have hcf := hg.le_refl hcc
  rcases hX r u hru with h | h
  · exact hr₁ c hc hcq w hw hwj htw ⟨c, hc, w, hw, mem_wit.mpr ⟨hc, ⟨hw, hwj⟩,
      h.mono hg hk (hb.trans hij) hjk hj hc h₃ h₄⟩, hcf, fun _ h ↦ h⟩
  · exact hr₂ c hc hcq w hw hwj htw ⟨c, hc, w, hw, mem_wit.mpr ⟨hc, ⟨hw, hwj⟩,
      h.mono hg hk (hb.trans hij) hjk hj hc h₃ h₄⟩, hcf, fun _ h ↦ h⟩

/-- The function `f` is an increasing sequence of cuts which converges to `k`. -/
structure CutSequence (D : GuideData M) (k f : ZFSet.{u}) : Prop where
  cut : D.Cut k
  mem : f ∈ M
  isFunc : ZFSet.IsFunc ZFSet.omega k f
  mono : ∀ n : ℕ, apply f (zfNat n) ⊆ apply f (zfNat (n + 1))
  cofinal : ∀ ξ ∈ k, ∃ n : ℕ, ξ ∈ apply f (zfNat n)

namespace CutSequence

variable {f W F : ZFSet.{u}} (S : D.CutSequence k f)
include S

theorem apply_mem (n : ℕ) : apply f (zfNat n) ∈ k :=
  apply_mem_codomain S.isFunc (zfNat_mem_omega n)

theorem cut_apply (n : ℕ) : D.Cut (apply f (zfNat n)) := S.cut.of_mem (S.apply_mem n)

theorem subset (n : ℕ) : apply f (zfNat n) ⊆ k := S.cut.ord.isTransitive _ (S.apply_mem n)

theorem monotone {m n : ℕ} (hmn : m ≤ n) : apply f (zfNat m) ⊆ apply f (zfNat n) := by
  induction n, hmn using Nat.le_induction with
  | base => exact fun _ h ↦ h
  | succ n _ ih => exact ih.trans (S.mono n)

/-- The sequence of the sets of pairs with a witness for rejecting `U` or its complement. -/
theorem exists_witnesses (hU : U ∈ M) : ∃ W ∈ M, ∀ (n : ℕ) (p w : ZFSet.{u}),
    ZFSet.pair p w ∈ apply W (zfNat n) ↔ p ∈ D.conds (apply f (zfNat n)) ∧
      D.Tail (apply f (zfNat n)) w ∧ (D.Wit (apply f (zfNat n)) k U p w ∨
        D.Wit (apply f (zfNat n)) k (D.perp k U) p w) := by
  have hω := omega_mem (M := M)
  have hkM := S.cut.mem
  have hf := S.mem
  have hCk := D.conds_mem hkM
  have hTM := D.patterns.mem
  have hPr := prod_mem hCk hTM
  have hU' := perp_mem (D := D) hkM hU
  let G (n p w : ZFSet.{u}) : Prop := p ∈ D.conds (apply f n) ∧ (∀ j ∈ dom w, j ∉ apply f n) ∧
    (D.Wit (apply f n) k U p w ∨ D.Wit (apply f n) k (D.perp k U) p w)
  obtain ⟨W, hW, hWf, hWs⟩ := exists_selector_of_definable (P := fun n X ↦ ∀ p ∈ D.conds k,
      ∀ w ∈ D.T, (ZFSet.pair p w ∈ X → G n p w) ∧ (G n p w → ZFSet.pair p w ∈ X)) hω
    (powersetIn_mem hPr) (by unfold G Wit Rejects Below; gadef D) fun n hn ↦ by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      have hcM : apply f (zfNat n) ∈ M := (S.cut_apply n).mem
      have hcC := D.conds_mem hcM
      refine ⟨ZFSet.pairSep (G (zfNat n)) (D.conds k) D.T, (mem_powersetIn hPr).mpr ⟨pairSep_mem
        (by unfold G Wit Rejects Below; gdef D) hCk hTM, fun z hz ↦ ?_⟩, fun p hp w hw ↦ ?_⟩
      · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
      · rw [pair_mem_pairSep_iff]
        exact ⟨fun h ↦ h.2.2, fun h ↦ ⟨hp, hw, h⟩⟩
  refine ⟨W, hW, fun n p w ↦ ?_⟩
  have hsub := ((mem_powersetIn hPr).mp (apply_mem_codomain hWf (zfNat_mem_omega n))).2
  constructor
  · intro h
    obtain ⟨hp, hw⟩ := ZFSet.pair_mem_prod.mp (hsub h)
    obtain ⟨h₁, h₂, h₃⟩ := (hWs _ (zfNat_mem_omega n) p hp w hw).1 h
    exact ⟨h₁, ⟨hw, h₂⟩, h₃⟩
  · exact fun ⟨h₁, h₂, h₃⟩ ↦ (hWs _ (zfNat_mem_omega n) p (conds_mono (S.subset n) h₁) w h₂.1).2
      ⟨h₁, h₂.2, h₃⟩

/-- Countable predense sets of pairs with a next step, chosen for all cuts of the sequence, and a
countable set which contains their stages. -/
theorem exists_selections (hg : D.Good D.κ) (hc : ∀ n : ℕ, D.TailCCC (apply f (zfNat n)))
    (hW : W ∈ M) : ∃ 𝒜 ∈ M, (∀ n : ℕ, D.Selects (apply f (zfNat n)) (D.wit (apply f (zfNat n))
      (apply f (zfNat (n + 1))) (apply W (zfNat (n + 1)))) (apply 𝒜 (zfNat n))) ∧
    ∃ C ∈ M, C ⊆ D.κ \ D.b ∧ IsCountableIn M C ∧
      ∀ (n : ℕ) (p t : ZFSet.{u}), ZFSet.pair p t ∈ apply 𝒜 (zfNat n) → dom t ⊆ C := by
  have hω := omega_mem (M := M)
  have hkM := S.cut.mem
  have hf := S.mem
  have hCk := D.conds_mem hkM
  have hTM := D.patterns.mem
  have hPr := prod_mem hCk hTM
  let c (n : ℕ) := apply f (zfNat n)
  let Wn (n : ℕ) := apply W (zfNat n)
  have hWM (n : ℕ) : Wn n ∈ M := Forcing.apply_mem hW (trans hω (zfNat_mem_omega n))
  have hsel (n : ℕ) : ∃ A ∈ M, D.Selects (c n) (D.wit (c n) (c (n + 1)) (Wn (n + 1))) A :=
    exists_selects hg (S.cut_apply n).mem (hc n)
      (wit_mem (S.cut_apply n).mem (S.cut_apply (n + 1)).mem (hWM _))
      fun a ha ↦ by
        obtain ⟨p, hp, t, ht, rfl, h, -⟩ := ZFSet.mem_pairSep.mp ha
        exact ⟨p, t, rfl, hp, ht, h⟩
  let P (n A : ZFSet.{u}) : Prop := IsCountableIn M A ∧
    (∀ p ∈ D.conds k, ∀ t ∈ D.T, ZFSet.pair p t ∈ A → p ∈ D.conds (apply f n) ∧
      (∀ j ∈ dom t, j ∉ apply f n) ∧
        D.Wit (apply f n) (apply f (insert n n)) (apply W (insert n n)) p t) ∧
    (∀ p ∈ D.conds k, ∀ t ∈ D.T, ∀ p' ∈ D.conds k, ∀ t' ∈ D.T, ZFSet.pair p t ∈ A →
      ZFSet.pair p' t' ∈ A → (∃ r ∈ D.conds (apply f n), D.Le r p ∧ D.Le r p') →
        IsFunction (t ∪ t') → ZFSet.pair p t = ZFSet.pair p' t') ∧
    ∀ p ∈ D.conds (apply f n), ∀ t ∈ D.T, (∀ j ∈ dom t, j ∉ apply f n) →
      D.Wit (apply f n) (apply f (insert n n)) (apply W (insert n n)) p t →
        ∃ p' ∈ D.conds k, ∃ t' ∈ D.T, ZFSet.pair p' t' ∈ A ∧ ∃ r ∈ D.conds (apply f n), ∃ w ∈ D.T,
          (∀ j ∈ dom w, j ∉ apply f n) ∧ D.Le r p ∧ D.Le r p' ∧ t ⊆ w ∧ t' ⊆ w
  obtain ⟨𝒜, h𝒜, h𝒜f, h𝒜s⟩ := exists_selector_of_definable (P := P) hω (powersetIn_mem hPr)
    (by unfold P Wit Rejects Below; gadef D) fun n hn ↦ by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨A, hA, hAS⟩ := hsel n
      have hAe {p t : ZFSet.{u}} (h : ZFSet.pair p t ∈ A) := mem_wit.mp (hAS.subset h)
      refine ⟨A, (mem_powersetIn hPr).mpr ⟨hA, fun z hz ↦ ?_⟩, hAS.countable, fun p _ t _ h ↦ ?_,
        fun p _ t _ p' _ t' _ ↦ hAS.unique p t p' t', fun p hp t ht htn h ↦ ?_⟩
      · obtain ⟨p, hp, t, ht, rfl, -⟩ := ZFSet.mem_pairSep.mp (hAS.subset hz)
        exact ZFSet.pair_mem_prod.mpr ⟨conds_mono (S.subset n) hp, ht⟩
      · exact ⟨(hAe h).1, (hAe h).2.1.2, (hAe h).2.2⟩
      · obtain ⟨p', t', h₁, r, hr, w, hw, h₂⟩ := hAS.meets p t (mem_wit.mpr ⟨hp, ⟨ht, htn⟩, h⟩)
        exact ⟨p', conds_mono (S.subset n) (hAe h₁).1,
          t', (hAe h₁).2.1.1, h₁, r, hr, w, hw.1, hw.2, h₂⟩
  have h𝒜n (n : ℕ) : D.Selects (c n) (D.wit (c n) (c (n + 1)) (Wn (n + 1)))
      (apply 𝒜 (zfNat n)) := by
    have hsub := ((mem_powersetIn hPr).mp (apply_mem_codomain h𝒜f (zfNat_mem_omega n))).2
    obtain ⟨h₁, h₂, h₃, h₄⟩ := h𝒜s _ (zfNat_mem_omega n)
    refine ⟨fun z hz ↦ ?_, h₁, fun p t p' t' h h' ↦ ?_, fun p t h ↦ ?_⟩
    · obtain ⟨p, hp, t, ht, rfl⟩ := ZFSet.mem_prod.mp (hsub hz)
      obtain ⟨h₅, h₆, h₇⟩ := h₂ p hp t ht hz
      exact mem_wit.mpr ⟨h₅, ⟨ht, h₆⟩, h₇⟩
    · obtain ⟨hp, ht⟩ := ZFSet.pair_mem_prod.mp (hsub h)
      obtain ⟨hp', ht'⟩ := ZFSet.pair_mem_prod.mp (hsub h')
      exact h₃ p hp t ht p' hp' t' ht' h h'
    · obtain ⟨hp, ht, h⟩ := mem_wit.mp h
      obtain ⟨p', -, t', -, h₅, r, hr, w, hw, hw', h₆⟩ := h₄ p hp t ht.1 ht.2 h
      exact ⟨p', t', h₅, r, hr, w, ⟨hw, hw'⟩, h₆⟩
  have hR := ran_mem h𝒜
  have hRe {A : ZFSet.{u}} (hA : A ∈ ran 𝒜) : ∃ n : ℕ, A = apply 𝒜 (zfNat n) := by
    obtain ⟨n, hn⟩ := mem_ran.mp hA
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (h𝒜f.1 hn)).1
    exact ⟨m, (apply_eq_of_mem (isFunction_of_isFunc h𝒜f) hn).symm⟩
  have hRc : IsCountableIn M (ran 𝒜) := countable_of_rel hω hR isCountableIn_omega
    (R := fun n A ↦ ZFSet.pair n A ∈ 𝒜) (by gdef D) (fun A hA ↦ by
      obtain ⟨n, hn⟩ := mem_ran.mp hA
      exact ⟨n, (ZFSet.pair_mem_prod.mp (h𝒜f.1 hn)).1, hn⟩)
    fun _ _ _ _ _ _ h h' ↦ (isFunction_of_isFunc h𝒜f).2 _ _ _ h h'
  obtain ⟨C, hC, hCκ, hCc, hCd⟩ := countable_stages (D := D) (i := ∅) (sUnion_mem hR)
    (isCountableIn_sUnion_of_isCountableIn hR hRc fun A hA ↦ by
      obtain ⟨n, rfl⟩ := hRe hA
      exact (h𝒜n n).countable) fun a ha ↦ by
        obtain ⟨A, hA, ha⟩ := ZFSet.mem_sUnion.mp ha
        obtain ⟨n, rfl⟩ := hRe hA
        obtain ⟨p, -, t, ht, rfl, -⟩ := ZFSet.mem_pairSep.mp ((h𝒜n n).subset ha)
        exact ⟨p, t, rfl, ht, fun j _ ↦ ZFSet.notMem_empty j⟩
  refine ⟨𝒜, h𝒜, h𝒜n, C, hC, hCκ, hCc, fun n p t hpt ↦ hCd p t (ZFSet.mem_sUnion.mpr
    ⟨_, mem_ran.mpr ⟨zfNat n, ?_⟩, hpt⟩)⟩
  exact pair_apply_mem (isFunction_of_isFunc h𝒜f)
    ((dom_eq_of_isFunc h𝒜f).symm ▸ zfNat_mem_omega n)

/-- An increasing sequence of conditions along a pattern has a union. -/
theorem exists_union (hb : D.b ⊆ apply f (zfNat 0)) {h : ZFSet.{u}} (hh : h ∈ D.T) (hF : F ∈ M)
    (hFf : ZFSet.IsFunc ZFSet.omega (D.conds k) F)
    (hq : ∀ n : ℕ, apply F (zfNat n) ∈ D.conds (apply f (zfNat n)))
    (hqs : ∀ n : ℕ, restrict (apply F (zfNat (n + 1))) (apply f (zfNat n)) = apply F (zfNat n) ∧
      Along (apply f (zfNat n)) (apply F (zfNat (n + 1))) h) :
    ∃ v ∈ D.conds k, ∀ n : ℕ, restrict v (apply f (zfNat n)) = apply F (zfNat n) := by
  have hω := omega_mem (M := M)
  let c (n : ℕ) := apply f (zfNat n)
  let q (n : ℕ) := apply F (zfNat n)
  replace hqs (n : ℕ) : restrict (q (n + 1)) (c n) = q n ∧ Along (c n) (q (n + 1)) h := hqs n
  have hqr {m n : ℕ} (hmn : m ≤ n) : restrict (q n) (c m) = q m := by
    induction n, hmn using Nat.le_induction with
    | base =>
      exact restrict_eq_self' (cond_of_mem (hq m)).isFunction (D.mem_conds.mp (hq m)).2
    | succ n hmn ih => rw [← ih, ← (hqs n).1, restrict_restrict' (S.monotone hmn)]
  have hqsub {m n : ℕ} (hmn : m ≤ n) : q m ⊆ q n := hqr hmn ▸ restrict_subset
  have hFR := ran_mem hF
  have hFe {x : ZFSet.{u}} : x ∈ ran F ↔ ∃ n : ℕ, x = q n := by
    constructor
    · intro hx
      obtain ⟨n, hn⟩ := mem_ran.mp hx
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hFf.1 hn)).1
      exact ⟨m, (apply_eq_of_mem (isFunction_of_isFunc hFf) hn).symm⟩
    · rintro ⟨n, rfl⟩
      exact mem_ran.mpr ⟨zfNat n, pair_apply_mem (isFunction_of_isFunc hFf)
        ((dom_eq_of_isFunc hFf).symm ▸ zfNat_mem_omega n)⟩
  let v := ZFSet.sUnion (ran F)
  have hv {z : ZFSet.{u}} : z ∈ v ↔ ∃ n : ℕ, z ∈ q n := by
    refine ZFSet.mem_sUnion.trans ⟨fun ⟨x, hx, hz⟩ ↦ ?_, fun ⟨n, hz⟩ ↦ ⟨_, hFe.mpr ⟨n, rfl⟩, hz⟩⟩
    obtain ⟨n, rfl⟩ := hFe.mp hx
    exact ⟨n, hz⟩
  have hvM : v ∈ M := sUnion_mem hFR
  have hvf : IsFunction v := by
    refine ⟨fun z hz ↦ ?_, fun a b b' hb hb' ↦ ?_⟩
    · obtain ⟨n, hz⟩ := hv.mp hz
      exact (cond_of_mem (hq n)).isFunction.1 z hz
    · obtain ⟨m, hb⟩ := hv.mp hb
      obtain ⟨n, hb'⟩ := hv.mp hb'
      exact (cond_of_mem (hq (max m n))).isFunction.2 a b b' (hqsub (le_max_left m n) hb)
        (hqsub (le_max_right m n) hb')
  have hvr (n : ℕ) : restrict v (c n) = q n := by
    refine ext_pairs (fun z hz ↦ hvf.1 z (restrict_subset hz))
      (cond_of_mem (hq n)).isFunction.1 fun a b ↦ ?_
    rw [pair_mem_restrict, hv]
    constructor
    · rintro ⟨⟨m, hab⟩, ha⟩
      rw [← hqr (le_max_left n m), pair_mem_restrict]
      exact ⟨hqsub (le_max_right n m) hab, ha⟩
    · exact fun hab ↦ ⟨⟨n, hab⟩, (D.mem_conds.mp (hq n)).2 (dom_of_mem hab)⟩
  have hva : Along (c 0) v h := by
    intro a e he ha
    obtain ⟨n, he⟩ := hv.mp he
    induction n with
    | zero => exact (ha ((D.mem_conds.mp (hq 0)).2 (dom_of_mem he))).elim
    | succ n ih =>
      by_cases han : a ∈ c n
      · exact ih ((hqs n).1 ▸ pair_mem_restrict.mpr ⟨he, han⟩)
      · exact (hqs n).2 a e he han
  have hvk : dom v ⊆ k := by
    intro a ha
    obtain ⟨e, he⟩ := mem_dom.mp ha
    obtain ⟨n, he⟩ := hv.mp he
    exact S.subset n ((D.mem_conds.mp (hq n)).2 (dom_of_mem he))
  have hvc : v ∈ D.conds k := by
    refine D.mem_conds.mpr ⟨cond_of_along hb hvM (fun z hz ↦ ?_) hvf (hvk.trans S.cut.subset) ?_
      ((hvr 0).symm ▸ cond_of_mem (hq 0)) hh hva, hvk⟩
    · obtain ⟨n, hz⟩ := hv.mp hz
      exact (cond_of_mem (hq n)).subset hz
    · refine countable_dom_sUnion hFR (countable_of_rel hω hFR isCountableIn_omega
        (R := fun n A ↦ ZFSet.pair n A ∈ F) (by gdef D) (fun A hA ↦ by
          obtain ⟨n, hn⟩ := mem_ran.mp hA
          exact ⟨n, (ZFSet.pair_mem_prod.mp (hFf.1 hn)).1, hn⟩)
        fun _ _ _ _ _ _ h h' ↦ (isFunction_of_isFunc hFf).2 _ _ _ h h') fun x hx ↦ ?_
      obtain ⟨n, rfl⟩ := hFe.mp hx
      exact (cond_of_mem (hq n)).countable
  exact ⟨v, hvc, hvr⟩

end CutSequence

/-- **Pure truth at countable cofinality.** -/
theorem pureTruth_of_sequence (hg : D.Good D.κ) (hb : D.b ⊆ i) {f : ZFSet.{u}}
    (S : D.CutSequence k f) (hf0 : apply f (zfNat 0) = i)
    (hc : ∀ n : ℕ, D.TailCCC (apply f (zfNat n)))
    (hPT : ∀ n : ℕ, D.PureTruth (apply f (zfNat n)) (apply f (zfNat (n + 1)))) :
    D.PureTruth i k := by
  have hk := S.cut
  have hf := S.mem
  have hω := omega_mem (M := M)
  have hkM := hk.mem
  let c (n : ℕ) := apply f (zfNat n)
  have hcut (n : ℕ) : D.Cut (c n) := S.cut_apply n
  have hcs (n : ℕ) : c n ⊆ k := S.subset n
  have hcm {m n : ℕ} (hmn : m ≤ n) : c m ⊆ c n := S.monotone hmn
  have hbc (n : ℕ) : D.b ⊆ c n := (hb.trans (hf0 ▸ fun _ h ↦ h : i ⊆ c 0)).trans (hcm n.zero_le)
  have hCk := D.conds_mem hkM
  intro U hU s hs t ht
  by_contra hcon
  obtain ⟨W, hW, hWn'⟩ := S.exists_witnesses hU
  let Wn (n : ℕ) := apply W (zfNat n)
  have hWn {n : ℕ} {p w : ZFSet.{u}} := hWn' n p w
  have hWM (n : ℕ) : Wn n ∈ M := apply_mem hW (trans hω (zfNat_mem_omega n))
  obtain ⟨𝒜, h𝒜, h𝒜n, C, hC, hCκ, hCc, hCd⟩ := S.exists_selections hg hc hW
  obtain ⟨h, hh, hth, hCh⟩ := D.patterns.cover t ht.1 C hC hCκ hCc
  have hhM := D.patterns_mem hh
  have hhf := D.patterns.isFunction h hh
  -- Conditions along this pattern without witnesses below them.
  have hstep (n : ℕ) (x : ZFSet.{u}) (hx : x ∈ D.conds (c n))
      (hr : D.Rejects (c n) (Wn n) x (above h (c n))) : ∃ y ∈ D.conds (c (n + 1)),
        restrict y (c n) = x ∧ Along (c n) y h ∧
          D.Rejects (c (n + 1)) (Wn (n + 1)) y (above h (c (n + 1))) := by
    refine wit_of_selects hg (hcut (n + 1)) (hbc n) (S.mono n) (hcut n)
      (apply_mem h𝒜 (trans hω (zfNat_mem_omega n))) (h𝒜n n) (hWM _) hh (fun p t hpt ↦ ?_) hx
      fun x' hx' hle w hw hhw ↦ ?_
    · exact (hCd n p t hpt).trans hCh
    · exact exists_wit_next hg hk (hcut (n + 1)) (hcut n) (hbc n) (S.mono n) (hcs _) (hc _) (hPT n)
        hU (fun p t h ↦ (hWn.mp h).2.2) (fun p hp t ht h ↦ hWn.mpr ⟨hp, ht, h⟩) hx' hw
        (hr.mono hg (cond_of_mem hx') (cond_of_mem hx) hle hhw)
  have hstart : D.Rejects (c 0) (Wn 0) s (above h (c 0)) := by
    have hs0 : s ∈ D.conds (c 0) := by
      rw [show c 0 = i from hf0]
      exact hs
    intro p hp hps w hw hwc hhw ⟨r, hr, u, hu, hru, h₁, h₂⟩
    have h₃ := (hWn.mp hru).2.2.imp
      (fun h ↦ h.mono hg hk (hbc 0) (hcs 0) (hcut 0) hp h₁ h₂)
      (fun h ↦ h.mono hg hk (hbc 0) (hcs 0) (hcut 0) hp h₁ h₂)
    have he : c 0 = i := hf0
    rw [he] at hp hwc hhw h₃
    refine hcon ⟨p, hp, hps, w, ⟨hw, hwc⟩, ?_, h₃⟩
    rw [← ht.above_eq]
    exact (above_mono hth).trans hhw
  have hs0 : s ∈ D.conds (c 0) := by
    rw [show c 0 = i from hf0]
    exact hs
  let R (n x y : ZFSet.{u}) : Prop := x ∈ D.conds (apply f n) →
    D.Rejects (apply f n) (apply W n) x (above h (apply f n)) →
      y ∈ D.conds (apply f (insert n n)) ∧ restrict y (apply f n) = x ∧ Along (apply f n) y h ∧
        D.Rejects (apply f (insert n n)) (apply W (insert n n)) y (above h (apply f (insert n n)))
  have hRd : Definable3 M R := by
    unfold R Rejects Below
    gadef D
  obtain ⟨F, hF, hFf, hF0, hFs⟩ := exists_sequence_of_definable hCk (conds_mono (hcs 0) hs0) hRd
    fun n hn x hx ↦ by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      by_cases h₁ : x ∈ D.conds (c n) ∧ D.Rejects (c n) (Wn n) x (above h (c n))
      · obtain ⟨y, hy, h₂⟩ := hstep n x h₁.1 h₁.2
        exact ⟨y, conds_mono (hcs _) hy, fun _ _ ↦ ⟨hy, h₂⟩⟩
      · exact ⟨x, hx, fun h₂ h₃ ↦ (h₁ ⟨h₂, h₃⟩).elim⟩
  let q (n : ℕ) := apply F (zfNat n)
  have hq (n : ℕ) : q n ∈ D.conds (c n) ∧ D.Rejects (c n) (Wn n) (q n) (above h (c n)) := by
    induction n with
    | zero => exact (show q 0 = s from hF0) ▸ ⟨hs0, hstart⟩
    | succ n ih =>
      obtain ⟨h₁, -, -, h₂⟩ := hFs _ (zfNat_mem_omega n) ih.1 ih.2
      exact ⟨h₁, h₂⟩
  have hqs (n : ℕ) : restrict (q (n + 1)) (c n) = q n ∧ Along (c n) (q (n + 1)) h :=
    have h := hFs _ (zfNat_mem_omega n) (hq n).1 (hq n).2
    ⟨h.2.1, h.2.2.1⟩
  -- The union of these conditions.
  obtain ⟨v, hvc, hvr⟩ := S.exists_union (hbc 0) hh hF hFf (fun n ↦ (hq n).1) hqs
  replace hvr (n : ℕ) : restrict v (c n) = q n := hvr n
  -- An extension which decides, and a cut above which its guides are given by the pattern.
  obtain ⟨d, hd, hdv, w, hw, hhw, hdec⟩ := exists_rejects (U := U) hg hvc (Tail.above hh hkM)
  have hdc := cond_of_mem hd
  obtain ⟨u, hu, huf⟩ := hdc.fits
  have huF := D.patterns.isFunction u hu
  have hwF := D.patterns.isFunction w hw.1
  have huk {a : ZFSet.{u}} (ha : a ∈ dom u) : a ∈ k := (D.mem_conds.mp hd).2 (huf.dom_subset ha)
  obtain ⟨n, hn⟩ : ∃ n : ℕ, ∀ a, a ∉ c n → ∀ x y, ZFSet.pair a x ∈ u → ZFSet.pair a y ∈ h →
      x = y := by
    have hfin := D.patterns.coherent u hu h hh
    have hbd : ∀ S' : Set ZFSet.{u}, S'.Finite → (∀ a ∈ S', a ∈ k) →
        ∃ n : ℕ, ∀ a ∈ S', a ∈ c n := by
      intro S' hS
      induction S', hS using Set.Finite.induction_on with
      | empty => exact fun _ ↦ ⟨0, fun a ha ↦ ha.elim⟩
      | @insert a S' _ _ ih =>
        intro hSk
        obtain ⟨m, hm⟩ := ih fun a ha ↦ hSk a (.inr ha)
        obtain ⟨n, hn⟩ := S.cofinal a (hSk a (.inl rfl))
        refine ⟨max m n, fun x hx ↦ ?_⟩
        rcases hx with rfl | hx
        · exact hcm (le_max_right m n) hn
        · exact hcm (le_max_left m n) (hm x hx)
    obtain ⟨n, hn⟩ := hbd _ hfin fun a ⟨x, y, hx, _⟩ ↦ huk (dom_of_mem hx)
    refine ⟨n, fun a ha x y hx hy ↦ ?_⟩
    by_contra hne
    exact ha (hn a ⟨x, y, hx, hy, hne⟩)
  have h₁ := Tail.above hh (hcut n).mem
  have h₂ := Tail.above hu (hcut n).mem
  have h₃ : above h (c n) ∪ above u (c n) ∈ D.T := D.patterns.union _ h₁.1 _ h₂.1
    (isFunction_union (D.patterns.isFunction _ h₁.1) (D.patterns.isFunction _ h₂.1)
      fun a x y hx hy ↦ by
        obtain ⟨hx, ha⟩ := pair_mem_above.mp hx
        exact (hn a ha y x (pair_mem_above.mp hy).1 hx).symm)
  have h₄ : (above h (c n) ∪ above u (c n)) ∪ w ∈ D.T := D.patterns.union _ h₃ _ hw.1
    (isFunction_union (D.patterns.isFunction _ h₃) hwF fun a x y hx hy ↦ by
      have hak := hw.2 a (dom_of_mem hy)
      rcases ZFSet.mem_union.mp hx with hx | hx
      · exact hwF.2 _ _ _ (hhw (pair_mem_above.mpr ⟨(pair_mem_above.mp hx).1, hak⟩)) hy
      · exact (hak (huk (dom_of_mem (pair_mem_above.mp hx).1))).elim)
  have h₅ : D.Tail (c n) ((above h (c n) ∪ above u (c n)) ∪ w) := by
    refine ⟨h₄, fun a ha ↦ ?_⟩
    rw [dom_union, dom_union, ZFSet.mem_union, ZFSet.mem_union] at ha
    rcases ha with (ha | ha) | ha
    · exact h₁.2 a ha
    · exact h₂.2 a ha
    · exact fun h ↦ hw.2 a ha (hcs n h)
  have h₆ := restrict_mem_conds hdc (hcut n).mem
  have h₇ : Along (c n) d ((above h (c n) ∪ above u (c n)) ∪ w) := by
    refine Along.mono_pattern ((along_of_fits (hg.mono hk.subset) hd huf).mono_cut (hbc n)).above
      fun _ h ↦ ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inr h)))
  have h₈ : w ⊆ above ((above h (c n) ∪ above u (c n)) ∪ w) k := by
    conv_lhs => rw [← hw.above_eq]
    exact above_mono fun _ h ↦ ZFSet.mem_union.mpr (.inr h)
  have h₉ {X : ZFSet.{u}} (hr : D.Rejects k X d w) : D.Wit (c n) k X (restrict d (c n))
      ((above h (c n) ∪ above u (c n)) ∪ w) :=
    ⟨d, hd, rfl, h₇, hr.mono hg hdc hdc (hg.le_refl hdc) h₈⟩
  refine (hq n).2 _ h₆ (hvr n ▸ hdv.restrict (hcut n).ord) _ h₅.1 h₅.2
    (fun _ h ↦ ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl h)))) ⟨_, h₆, _, h₅.1,
      hWn.mpr ⟨h₆, h₅, hdec.imp h₉ h₉⟩, hg.le_refl (cond_of_mem h₆), fun _ h ↦ h⟩

end GuideData

end TopologyByExample.Forcing.EightModels

end
