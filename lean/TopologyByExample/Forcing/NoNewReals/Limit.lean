/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.Run
public import TopologyByExample.Forcing.NoNewReals.Step

/-!
# Uniform extension of filters at limit stages

Uniform extensions of filters to a limit stage are the unions of sequences of uniform extensions to
earlier stages. Both the sequence of filters and, for each suitable lower bound, the sequence of its
extensions are constructed inside of the model.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.NoNewReals

open TransitiveModel CSIter PPointLimit TreePoset

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {θ θ₀ K N X T n a b c c' d f g g' o p p' q r s t v w x y ξ : ZFSet.{u}}

/-- The set `w` is a dense set of conditions of the stage `a`. -/
@[expose] def DenseAt (S : CSIterSpec M κ) (a w : ZFSet.{u}) : Prop :=
  (∀ x ∈ w, x ∈ (full S).P ∧ dom x ⊆ a) ∧
    ∀ x ∈ (full S).P, dom x ⊆ a → ∃ d ∈ w, (full S).Le d x

/-- Conditions with restriction in a filter can be extended into dense sets. -/
theorem Filt.exists_below (hg : Filt S K b g) (hK : Params S o θ K) (hb : b ∈ K)
    (hbκ : b ∈ insert κ κ) (hba : b ⊆ a) (hw : w ∈ K) (hd : DenseAt S a w) (hpK : p ∈ K)
    (hp : p ∈ (full S).P) (hpa : dom p ⊆ a) (hpg : restrict p b ∈ g)
    (hq : ∃ q ∈ (full S).P, dom q ⊆ b ∧ LB S q g) :
    ∃ p' ∈ K, p' ∈ w ∧ (full S).Le p' p ∧ restrict p' b ∈ g := by
  let D := ZFSet.sep (fun s ↦ dom s ⊆ b ∧ ((∃ d ∈ w, ZFSet.pair d p ∈ (full S).le ∧
    s = restrict d b) ∨ ∀ y ∈ (full S).P, dom y ⊆ b → ZFSet.pair y s ∈ (full S).le →
      ¬ ZFSet.pair y (restrict p b) ∈ (full S).le)) (full S).P
  have hD : D ∈ K := by
    have hR : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ dom (ρ 0) ⊆ ρ 1 ∧ ((∃ d ∈ ρ 2,
        ZFSet.pair d (ρ 3) ∈ ρ 4 ∧ ρ 0 = restrict d (ρ 1)) ∨ ∀ y ∈ ρ 5, dom y ⊆ ρ 1 →
          ZFSet.pair y (ρ 0) ∈ ρ 4 → ¬ ZFSet.pair y (restrict (ρ 3) (ρ 1)) ∈ ρ 4) :=
      (pureDelta0_dom_subset 0 1).and ((PureDelta0.bex 2 ((PureDelta0.pair_mem 0 4 5).and
        (pureDelta0_isRestrict 1 0 2))).or (.ball 5 ((pureDelta0_dom_subset 0 2).imp
          ((PureDelta0.pair_mem 0 1 5).imp (pureDelta0_le_restrict 5 0 4 2).not))))
    exact hK.model.sep hK.P_mem hR [b, w, p, (full S).le, (full S).P]
      (by simp [hb, hw, hpK, hK.le_mem, hK.P_mem]) fun _ _ ↦ Iff.rfl
  obtain ⟨u, hu, hug⟩ := hg.meets D hD (fun x hx ↦
    ⟨(ZFSet.mem_sep.mp hx).1, (ZFSet.mem_sep.mp hx).2.1⟩) fun x hx hxb ↦ by
      by_cases hy : ∃ y ∈ (full S).P, dom y ⊆ b ∧ (full S).Le y x ∧ (full S).Le y (restrict p b)
      · obtain ⟨y, hy, hyb, hyx, hyp⟩ := hy
        obtain ⟨hs, hsb, hsp, hsy⟩ := splice_spec hbκ hp hyb hyp
        obtain ⟨d, hd, hds⟩ := hd.2 _ hs fun x hx ↦ by
          rcases mem_dom_splice.mp hx with h | h
          exacts [hba (hyb h), hpa h.1]
        have := restrict_le_of_dom hbκ (hds.trans hsy) hyb
        exact ⟨restrict d b, ZFSet.mem_sep.mpr ⟨this.mem_left, dom_restrict_subset, .inl
          ⟨d, hd, hds.trans hsp, rfl⟩⟩, this.trans hyx⟩
      · push Not at hy
        exact ⟨x, ZFSet.mem_sep.mpr ⟨hx, hxb, .inr hy⟩, .refl hx⟩
  obtain ⟨-, -, h | h⟩ := ZFSet.mem_sep.mp hu
  · obtain ⟨d, hdK, hdw, hdp, he⟩ := hK.model.witness hw ((PureDelta0.pair_mem 0 1 2).and
      (pureDelta0_isRestrict 3 0 4)) [p, (full S).le, u, b]
        (by simp [hpK, hK.le_mem, (hg.sub u hug).1, hb]) (fun _ _ ↦ Iff.rfl) h
    change u = restrict d b at he
    exact ⟨d, hdK, hdw, hdp, he ▸ hug⟩
  · obtain ⟨q, hq, hqb, hql⟩ := hq
    exact (h q hq hqb (hql u hug) (hql _ hpg)).elim

/-! ### States of the construction -/

/-- States of the construction of the sequence of filters. -/
@[expose] def Good (S : CSIterSpec M κ) (K n a c p g : ZFSet.{u}) : Prop :=
  c ∈ K ∧ c ∈ a ∧ p ∈ K ∧ p ∈ (full S).P ∧ dom p ⊆ a ∧ Filt S K c g ∧ InTower n c g ∧
    restrict p c ∈ g ∧ ∃ q ∈ (full S).P, Suit S n c a g q

/-- The relation between consecutive states. -/
@[expose] def Succ (S : CSIterSpec M κ) (n a w c p g c' p' g' : ZFSet.{u}) : Prop :=
  c ⊆ c' ∧ (full S).Le p' p ∧ Unif S n c c' g g' ∧ (w ∈ a → w ∈ c') ∧ (DenseAt S a w → p' ∈ w)

/-- Keep the trace of the current filter in the specified family. -/
@[expose] def GoodWith (S : CSIterSpec M κ) (K n a c p g T : ZFSet.{u}) : Prop :=
  Good S K n a c p g ∧ g ∈ T

/-- States have successors for each task. -/
theorem CtxWith.exists_succ (h : CtxWith S o θ₀ θ K X n T) (haκ : a ∈ insert κ κ)
    (hlim : ∀ c ∈ a, insert c c ∈ a)
    (hs : ∀ c ∈ K, ∀ c' ∈ K, c ∈ a → c ⊆ c' → c' ∈ a → StepWith S K n c c' T)
    (hg : GoodWith S K n a c p g T) (hw : w ∈ K) :
    ∃ c' p' g', GoodWith S K n a c' p' g' T ∧ Succ S n a w c p g c' p' g' := by
  obtain ⟨hg, hgT⟩ := hg
  obtain ⟨hcK, hca, hpK, hp, hpa, hgF, hgt, hpg, q, hq, hqs⟩ := hg
  have hao := csIter_isOrdinal S haκ
  have haI {c} (hc : c ∈ a) : c ∈ insert κ κ :=
    ZFSet.mem_insert_of_mem _ (stage_subset S haκ hc)
  have hKm := h.base.model
  have hins {x} (hx : x ∈ K) : insert x x ∈ K :=
    elemSubmodel_insert_mem hKm.mem hKm.regular hKm.omega hKm.elem.2.2 hx hx
  obtain ⟨c', hc'K, hc'a, hcc, hwc⟩ : ∃ c' ∈ K, c' ∈ a ∧ c ⊆ c' ∧ (w ∈ a → w ∈ c') := by
    by_cases hwa : w ∈ a
    · rcases (hao.mem hca).mem_trichotomous (hao.mem hwa) with h' | rfl | h'
      · exact ⟨_, hins hw, hlim w hwa, fun x hx ↦ ZFSet.mem_insert_of_mem _
          ((hao.mem hwa).isTransitive _ h' hx), fun _ ↦ ZFSet.mem_insert _ _⟩
      · exact ⟨_, hins hw, hlim _ hwa, fun x hx ↦ ZFSet.mem_insert_of_mem _ hx,
          fun _ ↦ ZFSet.mem_insert _ _⟩
      · exact ⟨c, hcK, hca, fun _ h ↦ h, fun _ ↦ h'⟩
    · exact ⟨c, hcK, hca, fun _ h ↦ h, fun h ↦ (hwa h).elim⟩
  have hca' := hao.isTransitive _ hca
  have hc'a' := hao.isTransitive _ hc'a
  obtain ⟨p', hp'K, hp'P, hp'a, hp'p, hp'g, hp'w⟩ : ∃ p' ∈ K, p' ∈ (full S).P ∧ dom p' ⊆ a ∧
      (full S).Le p' p ∧ restrict p' c ∈ g ∧ (DenseAt S a w → p' ∈ w) := by
    by_cases hd : DenseAt S a w
    · obtain ⟨p', h₁, h₂, h₃, h₄⟩ := hgF.exists_below h.base hcK (haI hca) hca' hw hd hpK hp hpa hpg
        ⟨q, hq, hqs.2.1, hqs.2.2.1⟩
      exact ⟨p', h₁, h₃.mem_left, (hd.1 p' h₂).2, h₃, h₄, fun _ ↦ h₂⟩
    · exact ⟨p, hpK, hp, hpa, .refl hp, hpg, fun h ↦ (hd h).elim⟩
  obtain ⟨g', hg't, hg'T, hg', hpg', hu⟩ := h.pick (hs c hcK c' hc'K hca hcc hc'a) hcK
    (haI hca) hc'K (haI hc'a) hcc hgF hgt hgT (hKm.restrict_mem hp'K hc'K)
    (restrict_mem_P (haI hc'a) hp'P) dom_restrict_subset (by rwa [restrict_restrict_of_subset hcc])
      ⟨q, hqs.mono hc'a'⟩
  obtain ⟨r, hr, -⟩ := h.restore hcK (haI hca) hc'K (haI hc'a) hcc haκ hc'a' hg' hg't hu hqs
  exact ⟨c', p', g', ⟨⟨hc'K, hc'a, hp'K, hp'P, hp'a, hg', hg't, hpg', r, hr.1, hr⟩, hg'T⟩,
    hcc, hp'p, hu, hwc, hp'w⟩

/-- States have successors for each task. -/
theorem Ctx.exists_succ (h : Ctx S o θ₀ θ K X n) (haκ : a ∈ insert κ κ)
    (hlim : ∀ c ∈ a, insert c c ∈ a)
    (hs : ∀ c ∈ K, ∀ c' ∈ K, c ∈ a → c ⊆ c' → c' ∈ a → Step S K n c c') (hg : Good S K n a c p g)
    (hw : w ∈ K) : ∃ c' p' g', Good S K n a c' p' g' ∧ Succ S n a w c p g c' p' g' := by
  have hcκ := ZFSet.mem_insert_of_mem κ (stage_subset S haκ hg.2.1)
  have hgT := h.filter_mem hg.1 hcκ hg.2.2.2.2.2.1 hg.2.2.2.2.2.2.1
  obtain ⟨c', p', g', ⟨hg', -⟩, hu⟩ := h.allowAll.exists_succ haκ hlim
    (fun _ hc _ hc' hca hcc hc'a ↦ h.allow_step (hs _ hc _ hc' hca hcc hc'a)) ⟨hg, hgT⟩ hw
  exact ⟨c', p', g', hg', hu⟩

/-- Ordered triples coding a stage, a condition, and a filter. -/
@[expose] def states (S : CSIterSpec M κ) (K n a : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun x ↦ ∃ u g, x = ZFSet.pair u g ∧ ∃ c p, u = ZFSet.pair c p ∧ Good S K n a c p g)
    (ZFSet.prod (ZFSet.prod K K) (powersetIn M.carrier K))

/-- The successor relation on coded triples. -/
@[expose] def NextState (S : CSIterSpec M κ) (n a w x y : ZFSet.{u}) : Prop :=
  ∃ u g, x = ZFSet.pair u g ∧ ∃ c p, u = ZFSet.pair c p ∧
    ∃ u' g', y = ZFSet.pair u' g' ∧ ∃ c' p', u' = ZFSet.pair c' p' ∧
      Succ S n a w c p g c' p' g'

/-- The set of states. -/
theorem states_mem (hK : K ∈ M.carrier) (hn : n ∈ M.carrier) (ha : a ∈ M.carrier) :
    states S K n a ∈ M.carrier := by
  -- `p = 0`, `c = 1`, `g = 2`, `P = 5`, `le = 6`, `K = 7`, `a = 8`, `n = 9`
  have hR := PureDelta0.bex_pair.{u} 0 (.bex_pair 1 ((PureDelta0.mem 1 7).and
    ((PureDelta0.mem 1 8).and ((PureDelta0.mem 0 7).and ((PureDelta0.mem 0 5).and
      ((pureDelta0_dom_subset 0 8).and ((pureDelta0_filt 5 6 7 1 2).and
        ((PureDelta0.ball_pair_mem 9 ((PureDelta0.eq 1 3).imp (PureDelta0.mem 4 0))).and
          ((PureDelta0.bex 2 (pureDelta0_isRestrict 0 1 2)).and
            (.bex 5 (pureDelta0_suit 6 7 10 2 9 3 0)))))))))))
  refine sep_mem_of_definable ((hR.toDefinable1 (M := M.carrier)
    [(full S).P, (full S).le, K, a, n] (by
      simp [(full S).P_mem, (full S).le_mem, hK, ha, hn])).of_iff fun ρ _ ↦ ?_)
        (prod_mem (prod_mem hK hK) (powersetIn_mem hK))
  refine exists_congr fun u ↦ exists_congr fun g ↦ and_congr_right fun _ ↦ exists_congr fun c ↦
    exists_congr fun p ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
      and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
  refine and_congr filt_iff.symm (and_congr ?_ (and_congr ?_ ?_))
  · exact ⟨fun h N hN ↦ h _ N hN rfl, fun h ξ N hN hξ ↦ h N (by
      change ξ = c at hξ
      exact hξ ▸ hN)⟩
  · exact ⟨fun ⟨_, h, h'⟩ ↦ h' ▸ h, fun h ↦ ⟨_, h, rfl⟩⟩
  · exact Iff.rfl

/-- The relation between states is definable. -/
theorem succ_definable (hn : n ∈ M.carrier) (ha : a ∈ M.carrier) :
    Definable3 M.carrier (NextState S n a) := by
  -- `p' = 0`, `c' = 1`, `g' = 2`, `p = 4`, `c = 5`, `g = 6`, `w = 8`, `P = 11`, `le = 12`,
  -- `a = 13`, `n = 14`
  have hR := PureDelta0.bex_pair.{u} 1 (.bex_pair 1 (.bex_pair 6 (.bex_pair 1
    ((PureDelta0.subset 5 1).and ((PureDelta0.pair_mem 0 4 12).and
      ((pureDelta0_unif 11 12 14 5 1 6 2).and
        (((PureDelta0.mem 8 13).imp (PureDelta0.mem 8 1)).and
          (((PureDelta0.ball 8 ((PureDelta0.mem 0 12).and (pureDelta0_dom_subset 0 14))).and
            (.ball 11 ((pureDelta0_dom_subset 0 14).imp
              (.bex 9 (PureDelta0.pair_mem 0 1 14))))).imp (PureDelta0.mem 0 8)))))))))
  refine (hR.toDefinable3 (M := M.carrier) [(full S).P, (full S).le, a, n] (by
      simp [(full S).P_mem, (full S).le_mem, ha, hn])).of_iff fun ρ _ ↦ ?_
  refine exists_congr fun u ↦ exists_congr fun g ↦ and_congr_right fun _ ↦ exists_congr fun c ↦
    exists_congr fun p ↦ and_congr_right fun _ ↦ exists_congr fun u' ↦ exists_congr fun g' ↦
      and_congr_right fun _ ↦ exists_congr fun c' ↦ exists_congr fun p' ↦ and_congr_right fun _ ↦
        and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr_left' ?_
  exact unifR_iff rfl rfl

/-! ### The sequence of extensions of a condition -/

/-- The sequence of the restored conditions belongs to the model. -/
theorem Ctx.exists_restorations (h : Ctx S o θ₀ θ K X n) (haκ : a ∈ insert κ κ)
    {F : ZFSet.{u}} {c p g : ℕ → ZFSet.{u}} (hF : F ∈ M.carrier)
    (hFm : ∀ z, z ∈ F ↔ ∃ i, z = ZFSet.pair (zfNat i) (ZFSet.pair (ZFSet.pair (c i) (p i)) (g i)))
    (hG : ∀ i, Good S K n a (c i) (p i) (g i)) (hcc : ∀ i, c i ⊆ c (i + 1))
    (hu : ∀ i, Unif S n (c i) (c (i + 1)) (g i) (g (i + 1))) (hq : Suit S n (c 0) a (g 0) q) :
    ∃ R ∈ M.carrier, IsCountableIn M.carrier R ∧ ∃ t : ℕ → ZFSet.{u}, (∀ x, x ∈ R ↔ ∃ i, x = t i) ∧
      (∀ i, Suit S n (c i) a (g i) (t i)) ∧ t 0 = q ∧ ∀ i, restrict (t (i + 1)) (c i) = t i := by
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have haM := csIter_mem_M S haκ
  have hFi {i z} (hz : ZFSet.pair (zfNat i) z ∈ F) :
      z = ZFSet.pair (ZFSet.pair (c i) (p i)) (g i) := by
    obtain ⟨j, hj⟩ := (hFm _).mp hz
    obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp hj
    rw [h₂, zfNat_injective h₁]
  let B := ZFSet.sep (fun x ↦ ∃ k z, ZFSet.pair k z ∈ F ∧ ∃ t ∈ (full S).P, x = ZFSet.pair k t ∧
    ∃ u g, z = ZFSet.pair u g ∧ ∃ c p, u = ZFSet.pair c p ∧ Suit S n c a g t)
      (ZFSet.prod ZFSet.omega (full S).P)
  have hB : B ∈ M.carrier := by
    -- `p = 0`, `c = 1`, `g = 2`, `u = 3`, `t = 4`, `z = 5`, `k = 6`, `x = 7`, `F = 8`, `P = 9`
    have hR := PureDelta0.bex_pair_mem.{u} 1 (.bex 4 ((PureDelta0.isPair 2 0 3).and
      (.bex_pair 1 (.bex_pair 1 (pureDelta0_suit 9 10 11 1 12 2 4)))))
    exact sep_mem_of_definable ((hR.toDefinable1 (M := M.carrier)
      [F, (full S).P, (full S).le, n, a] (by
        simp [hF, (full S).P_mem, (full S).le_mem, h.tower.mem, haM])).of_iff fun _ _ ↦ Iff.rfl)
          (prod_mem hω (full S).P_mem)
  have hBm {x} : x ∈ B ↔ ∃ i t, x = ZFSet.pair (zfNat i) t ∧ Suit S n (c i) a (g i) t := by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, k, z, hz, t, -, rfl, u, g', h₁, c', p', h₂, hs⟩
      obtain ⟨i, hi⟩ := (hFm _).mp hz
      obtain ⟨rfl, h₃⟩ := ZFSet.pair_inj.mp hi
      rw [h₁, h₂] at h₃
      obtain ⟨h₄, rfl⟩ := ZFSet.pair_inj.mp h₃
      obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp h₄
      exact ⟨i, t, rfl, hs⟩
    · rintro ⟨i, t, rfl, hs⟩
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i, hs.1⟩, _, _, (hFm _).mpr ⟨i, rfl⟩, t, hs.1,
        rfl, _, _, rfl, _, _, rfl, hs⟩
  let R (_ x y : ZFSet.{u}) := ∃ k z, ZFSet.pair k z ∈ F ∧ ∃ k₁ t, x = ZFSet.pair k₁ t ∧
    ∃ k' t', y = ZFSet.pair k' t' ∧ k₁ = k ∧ k' = insert k k ∧ ∃ u g, z = ZFSet.pair u g ∧
      ∃ c p, u = ZFSet.pair c p ∧ t = restrict t' c
  have hR : Definable3 M.carrier R := by
    -- after `k z`: `z = 0`, `k = 1`, `x = 3`, `y = 4`; then `t = 0`, `k₁ = 1`, `y = 6`;
    -- then `t' = 0`, `k' = 1`, `t = 2`, `k₁ = 3`, `z = 4`, `k = 5`
    have hR := PureDelta0.bex_pair_mem.{u} 3 (.bex_pair 3 (.bex_pair 6 ((PureDelta0.eq 3 5).and
      ((PureDelta0.isSucc 5 1).and (.bex_pair 4 (.bex_pair 1 (pureDelta0_isRestrict 6 4 1)))))))
    exact (hR.toDefinable3 (M := M.carrier) [F] (by simp [hF])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨f, hf, -, r, v, hran, hrB, hr0, hrR, -⟩ := exists_run hB (hBm.mpr ⟨0, q, rfl, hq⟩)
    (singleton_mem (empty_mem M.carrier)) (isCountableIn_singleton (empty_mem M.carrier))
      (ZFSet.mem_singleton.mpr rfl) hR fun _ _ x hx ↦ by
        obtain ⟨i, t, rfl, hs⟩ := hBm.mp hx
        obtain ⟨hcK, hca, -⟩ := hG i
        obtain ⟨hcK', hca', -, -, -, hg', hgt', -⟩ := hG (i + 1)
        have haI {c} (hc : c ∈ a) : c ∈ insert κ κ :=
          ZFSet.mem_insert_of_mem _ (stage_subset S haκ hc)
        obtain ⟨t', ht', htt⟩ := h.restore hcK (haI hca) hcK' (haI hca') (hcc i) haκ
          ((csIter_isOrdinal S haκ).isTransitive _ hca') hg' hgt' (hu i) hs
        exact ⟨_, hBm.mpr ⟨i + 1, t', rfl, ht'⟩, _, _, (hFm _).mpr ⟨i, rfl⟩, _, _, rfl, _, _, rfl,
          rfl, rfl, _, _, rfl, _, _, rfl, htt.symm⟩
  have key (i : ℕ) : ∃ t, r i = ZFSet.pair (zfNat i) t ∧ Suit S n (c i) a (g i) t := by
    have hi : ∃ t, r i = ZFSet.pair (zfNat i) t := by
      induction i with
      | zero => exact ⟨q, hr0⟩
      | succ i ih =>
        obtain ⟨t, ht⟩ := ih
        obtain ⟨k, z, -, k₁, t₁, h₁, k', t', h₂, rfl, rfl, -⟩ := hrR i
        rw [ht] at h₁
        obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp h₁
        exact ⟨t', h₂⟩
    obtain ⟨t, ht⟩ := hi
    obtain ⟨j, t', h₁, h₂⟩ := hBm.mp (hrB i)
    rw [ht] at h₁
    obtain ⟨h₃, rfl⟩ := ZFSet.pair_inj.mp h₁
    obtain rfl := zfNat_injective h₃
    exact ⟨t, ht, h₂⟩
  choose t ht hts using key
  have hFM := ran_mem hf
  have hfn : IsFunction (ran f) := by
    refine ⟨fun z hz ↦ ?_, fun x y y' hy hy' ↦ ?_⟩
    · obtain ⟨i, rfl⟩ := (hran z).mp hz
      exact ⟨_, _, ht i⟩
    · obtain ⟨i, hi⟩ := (hran _).mp hy
      obtain ⟨j, hj⟩ := (hran _).mp hy'
      rw [ht] at hi hj
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hi
      obtain ⟨hij, rfl⟩ := ZFSet.pair_inj.mp hj
      rw [zfNat_injective hij]
  refine ⟨ran (ran f), ran_mem hFM, countable_ran_of_isFunction hFM hfn (isCountableIn_of_subset
    (dom_mem hFM) hω (fun x hx ↦ ?_) isCountableIn_omega), t, fun x ↦ ?_, hts,
      (ZFSet.pair_inj.mp ((ht 0).symm.trans hr0)).2, fun i ↦ ?_⟩
  · obtain ⟨y, hy⟩ := mem_dom.mp hx
    obtain ⟨i, hi⟩ := (hran _).mp hy
    rw [ht] at hi
    rw [(ZFSet.pair_inj.mp hi).1]
    exact zfNat_mem_omega i
  · rw [mem_ran]
    constructor
    · rintro ⟨y, hy⟩
      obtain ⟨i, hi⟩ := (hran _).mp hy
      rw [ht] at hi
      exact ⟨i, (ZFSet.pair_inj.mp hi).2⟩
    · rintro ⟨i, rfl⟩
      exact ⟨_, (hran _).mpr ⟨i, (ht i).symm⟩⟩
  · obtain ⟨k, z, hz, k₁, t₁, h₁, k', t', h₂, rfl, rfl, u, g', h₃, c', p', h₄, h₅⟩ := hrR i
    rw [ht] at h₁ h₂
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₁
    obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp h₂
    rw [hFi hz, h₄] at h₃
    rw [h₅, (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp h₃).1).1]

/-- Membership of an encoded state is exactly the condition on its components. -/
theorem Ctx.mem_states (h : Ctx S o θ₀ θ K X n) (haκ : a ∈ insert κ κ) :
    ZFSet.pair (ZFSet.pair c p) g ∈ states S K n a ↔ Good S K n a c p g := by
  have hKM := h.base.model.elem.1
  have haI {c} (hc : c ∈ a) : c ∈ insert κ κ :=
    ZFSet.mem_insert_of_mem _ (stage_subset S haκ hc)
  unfold states
  rw [ZFSet.mem_sep]
  constructor
  · rintro ⟨-, u, g', h₁, c', p', rfl, hG⟩
    obtain ⟨h₂, rfl⟩ := ZFSet.pair_inj.mp h₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₂
    exact hG
  · intro hG
    obtain ⟨N, hN⟩ := h.tower.exists_model hG.1 (haI hG.2.1)
    have hgM := (h.params hN).model.trans (hG.2.2.2.2.2.2.1 N hN)
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hG.1, hG.2.2.1⟩,
      (mem_powersetIn hKM).mpr ⟨hgM, fun t ht ↦ (hG.2.2.2.2.2.1.sub t ht).1⟩⟩,
        _, _, rfl, _, _, rfl, hG⟩

theorem state_cases (hx : x ∈ states S K n a) : ∃ c p g, x = ZFSet.pair (ZFSet.pair c p) g := by
  obtain ⟨-, u, g', rfl, c', p', rfl, -⟩ := ZFSet.mem_sep.mp hx
  exact ⟨_, _, _, rfl⟩

/-- The limit filter on K generated by the conditions of an encoded run. -/
@[expose] def Generated (S : CSIterSpec M κ) (K a : ZFSet.{u}) (r : ℕ → ZFSet.{u})
    (gl : ZFSet.{u}) : Prop :=
  ∀ t, t ∈ gl ↔ t ∈ K ∧ dom t ⊆ a ∧
    ∃ i c p g, r i = ZFSet.pair (ZFSet.pair c p) g ∧ (full S).Le p t

/-- Splice the lower bounds for a run and identify the filter they extend. -/
theorem Ctx.finish_run (h : Ctx S o θ₀ θ K X n) (haκ : a ∈ insert κ κ)
    {F : ZFSet.{u}} {r v : ℕ → ZFSet.{u}} (hF : F ∈ M.carrier)
    (hFm : ∀ z, z ∈ F ↔ ∃ i, z = ZFSet.pair (zfNat i) (r i))
    (hrA : ∀ i, r i ∈ states S K n a) (hr0 : r 0 = ZFSet.pair (ZFSet.pair b p) g)
    (hrR : ∀ i, NextState S n a (v i) (r i) (r (i + 1)))
    (hv : ∀ w ∈ K, ∀ N, ∃ i > N, v i = w) :
    ∃ gl ∈ M.carrier, Generated S K a r gl ∧ Filt S K a gl ∧ p ∈ gl ∧ Unif S n b a g gl := by
  have hKm := h.base.model
  have hKM := hKm.elem.1
  have haM := csIter_mem_M S haκ
  have haI {c} (hc : c ∈ a) : c ∈ insert κ κ :=
    ZFSet.mem_insert_of_mem _ (stage_subset S haκ hc)
  have h₀ := (h.mem_states haκ).mp (hr0 ▸ hrA 0)
  obtain ⟨-, -, hpK, hp, hpa, -⟩ := h₀
  choose cs ps gs hr using fun i ↦ state_cases (hrA i)
  have hG (i) : Good S K n a (cs i) (ps i) (gs i) :=
    (h.mem_states haκ).mp (hr i ▸ hrA i)
  have hsucc (i) : Succ S n a (v i) (cs i) (ps i) (gs i) (cs (i + 1)) (ps (i + 1))
      (gs (i + 1)) := by
    obtain ⟨u, g₁, h₁, c, p, h₂, u', g', h₃, c', p', h₄, hs⟩ := hrR i
    rw [hr, h₂] at h₁
    rw [hr, h₄] at h₃
    obtain ⟨e₁, rfl⟩ := ZFSet.pair_inj.mp h₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e₁
    obtain ⟨e₃, rfl⟩ := ZFSet.pair_inj.mp h₃
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e₃
    exact hs
  rw [hr] at hr0
  obtain ⟨hr0, hg0⟩ := ZFSet.pair_inj.mp hr0
  obtain ⟨hc0, hp0⟩ := ZFSet.pair_inj.mp hr0
  have hFm' (z) : z ∈ F ↔ ∃ i, z = ZFSet.pair (zfNat i)
      (ZFSet.pair (ZFSet.pair (cs i) (ps i)) (gs i)) := by
    rw [hFm]
    exact exists_congr fun i ↦ by rw [hr]
  let gl := ZFSet.sep (fun t ↦ dom t ⊆ a ∧ ∃ k z, ZFSet.pair k z ∈ F ∧ ∃ u g, z = ZFSet.pair u g ∧
    ∃ c p, u = ZFSet.pair c p ∧ ZFSet.pair p t ∈ (full S).le) K
  have hglM : gl ∈ M.carrier := by
    -- `p = 0`, `c = 1`, `g = 2`, `u = 3`, `z = 4`, `k = 5`, `t = 6`, `a = 7`, `F = 8`, `le = 9`
    have hR := (pureDelta0_dom_subset.{u} 0 1).and (.bex_pair_mem 2 (.bex_pair 0 (.bex_pair 1
      (PureDelta0.pair_mem 0 6 9))))
    exact sep_mem_of_definable ((hR.toDefinable1 (M := M.carrier) [a, F, (full S).le] (by
      simp [haM, hF, (full S).le_mem])).of_iff fun _ _ ↦ Iff.rfl) hKM
  have hgl {t} : t ∈ gl ↔ t ∈ K ∧ dom t ⊆ a ∧ ∃ i, (full S).Le (ps i) t := by
    rw [ZFSet.mem_sep]
    refine and_congr_right fun _ ↦ and_congr_right fun _ ↦ ⟨?_, ?_⟩
    · rintro ⟨k, z, hz, u, g', h₁, c, p, h₂, hp⟩
      obtain ⟨i, hi⟩ := (hFm' _).mp hz
      obtain ⟨-, h₃⟩ := ZFSet.pair_inj.mp hi
      rw [h₁, h₂] at h₃
      obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp h₃).1
      exact ⟨i, hp⟩
    · rintro ⟨i, hi⟩
      exact ⟨_, _, (hFm' _).mpr ⟨i, rfl⟩, _, _, rfl, _, _, rfl, hi⟩
  have hgen : Generated S K a r gl := by
    intro t
    rw [hgl]
    refine and_congr_right fun _ ↦ and_congr_right fun _ ↦ ⟨?_, ?_⟩
    · rintro ⟨i, hi⟩
      exact ⟨i, _, _, _, hr i, hi⟩
    · rintro ⟨i, c, p, g, hi, ht⟩
      have he := (ZFSet.pair_inj.mp ((hr i).symm.trans hi)).1
      obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨i, ht⟩
  refine ⟨gl, hglM, hgen, ⟨fun t ht ↦ ?_, fun t ht t' ht' hta hle ↦ ?_, fun D hD hDs hDd ↦ ?_⟩,
    hgl.mpr ⟨hpK, hpa, 0, by rw [hp0]; exact .refl hp⟩, fun q _ hq ↦ ?_⟩
  · obtain ⟨h₁, h₂, i, hi⟩ := hgl.mp ht
    exact ⟨h₁, hi.mem_right, h₂⟩
  · obtain ⟨h₁, h₂, i, hi⟩ := hgl.mp ht
    exact hgl.mpr ⟨ht', hta, i, hi.trans hle⟩
  · obtain ⟨i, -, hi⟩ := hv D hD 0
    have hpD := (hsucc i).2.2.2.2 (by rw [hi]; exact ⟨hDs, hDd⟩)
    rw [hi] at hpD
    obtain ⟨-, -, hpK, hp, hpa, -⟩ := hG (i + 1)
    exact ⟨_, hpD, hgl.mpr ⟨hpK, hpa, i + 1, .refl hp⟩⟩
  rw [← hc0, ← hg0] at hq
  obtain ⟨R, hR, hRc, t, hRt, hts, ht0, htt⟩ := h.exists_restorations haκ hF hFm' hG
    (fun i ↦ (hsucc i).1) (fun i ↦ (hsucc i).2.2.1) hq
  have hsp (i) := splice_spec (haI (hG i).2.1) (hG i).2.2.2.1 (hts i).2.1
    ((hts i).2.2.1 _ (hG i).2.2.2.2.2.2.2.1)
  let Q (i : ℕ) := splice (t i) (cs i) (ps i)
  have h₁ (i) : (full S).Le (Q (i + 1)) (Q i) := by
    refine le_splice (haI (hG i).2.1) ((hts i).2.2.1 _ (hG i).2.2.2.2.2.2.2.1) (hts i).2.1
      ((hsp (i + 1)).2.2.1.trans (hsucc i).2.1) ?_
    rw [← restrict_restrict_of_subset (hsucc i).1, (hsp (i + 1)).2.1, htt]
    exact .refl (hts i).1
  have h₂ (i) : restrict (Q (i + 1)) (cs i) = restrict (Q i) (cs i) := by
    rw [← restrict_restrict_of_subset (hsucc i).1, (hsp (i + 1)).2.1, htt, (hsp i).2.1]
  have h₃ (i) (x) (hx : x ∈ dom (Q i)) : ∃ m, x ∈ cs m := by
    rcases mem_dom_splice.mp hx with h' | h'
    · exact ⟨i, (hts i).2.1 h'⟩
    · have hxK := dom_subset_model hKm (hG i).2.2.2.1 (hG i).2.2.1 h'.1
      obtain ⟨j, -, hj⟩ := hv x hxK 0
      exact ⟨j + 1, hj ▸ (hsucc j).2.2.2.1 (by rw [hj]; exact (hG i).2.2.2.2.1 h'.1)⟩
  obtain ⟨r, hrP, hrq, hrb, hrd⟩ := exists_glue (q := Q) (b := cs) hR hRc
    (fun x ↦ (hRt x).trans (exists_congr fun i ↦ by rw [(hsp i).2.1])) (fun i ↦ haI (hG i).2.1)
      (fun i ↦ (hsucc i).1) h₁ h₂ h₃
  refine ⟨r, hrP, fun x hx ↦ ?_, ?_, fun u hu ↦ ?_⟩
  · obtain ⟨i, hi⟩ := hrd x hx
    rcases mem_dom_splice.mp hi with h' | h'
    exacts [(csIter_isOrdinal S haκ).isTransitive _ (hG i).2.1 ((hts i).2.1 h'),
      (hG i).2.2.2.2.1 h'.1]
  · rw [← hc0, hrb, (hsp 0).2.1, ht0]
  · obtain ⟨-, -, i, hi⟩ := hgl.mp hu
    exact ((hrq i).trans (hsp i).2.2.1).trans hi

/-- **Limit stages.** -/
theorem Ctx.step_limit (h : Ctx S o θ₀ θ K X n) (haκ : a ∈ insert κ κ)
    (hlim : ∀ c ∈ a, insert c c ∈ a)
    (hs : ∀ c ∈ K, ∀ c' ∈ K, c ∈ a → c ⊆ c' → c' ∈ a → Step S K n c c') (hb : b ∈ K) (hba : b ∈ a) :
    Step S K n b a := by
  intro g hg hgt p hpK hp hpa hpg ⟨q, hq⟩
  have hKm := h.base.model
  have hKM := hKm.elem.1
  have haM := csIter_mem_M S haκ
  have hA : states S K n a ∈ M.carrier := states_mem hKM h.tower.mem haM
  obtain ⟨F, hF, r, v, hFm, hrA, hr0, hrR, hv⟩ := exists_graph_run hA
    ((h.mem_states haκ).mpr ⟨hb, hba, hpK, hp, hpa, hg, hgt, hpg, q, hq.1, hq⟩) hKM hKm.elem.2.1 hb
      (succ_definable (S := S) h.tower.mem haM) fun w hw x hx ↦ by
        obtain ⟨c, p, g, rfl⟩ := state_cases hx
        obtain ⟨c', p', g', h₁, h₂⟩ := h.exists_succ haκ hlim hs
          ((h.mem_states haκ).mp hx) hw
        exact ⟨_, (h.mem_states haκ).mpr h₁, _, _, rfl, _, _, rfl, _, _, rfl, _, _, rfl, h₂⟩
  obtain ⟨gl, hm, -, hgl⟩ := h.finish_run haκ hF hFm hrA hr0 hrR hv
  exact ⟨gl, hm, hgl⟩

end TopologyByExample.Forcing.NoNewReals
