/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.Axioms
public import TopologyByExample.Forcing.Model.PairingNaturals

/-!
# The continuum hypothesis and the cardinals `𝔟` and `𝔱`

In a transitive model every tower has uncountable length. The continuum hypothesis implies `𝔟 = ℵ₁`
and `𝔱 = 𝔠`.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- `CH` implies `𝔟 = ℵ₁` (because `ω^ω` itself has size `ℵ₁` and is unbounded). -/
theorem chIn_implies_boundingNumberEqAleph1In (hCH : CHIn M) : BoundingNumberEqAleph1In M := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPowW : TransitiveModel.powersetIn M ZFSet.omega ∈ M := TransitiveModel.powersetIn_mem hW
  -- Embed `ω^ω` into `𝒫^M(ω)` using `pairNat : ω × ω ↪ ω`.
  obtain ⟨p, hpM, hpInj⟩ := hasInjectionIn_omega_prod_omega (M := M)
  let codeOf : ZFSet.{u} → ZFSet.{u} := fun f =>
    ZFSet.sep (fun k => ∃ z ∈ f, ZFSet.pair z k ∈ p) ZFSet.omega
  have hCodeMem : ∀ f ∈ omegaFunsIn M, codeOf f ∈ M := fun f hf => by
    have hfM := hTrans omegaFunsIn_mem hf
    have hP : Definable1 M (fun k => ∃ z ∈ f, ZFSet.pair z k ∈ p) :=
      (Delta0Pred.bex_const hTrans hfM (Delta0Pred.pair_mem_const hTrans hNe hpM 0 1)).toDefinable
    exact TransitiveModel.sep_mem_of_definable hP hW
  have hCodeDef : Definable2 M (fun f c => c = codeOf f) := by
    have h1 : Delta0Pred M (fun ρ =>
        (∀ k ∈ ρ 1, k ∈ ZFSet.omega ∧ ∃ z ∈ ρ 0, ZFSet.pair z k ∈ p) ∧
        (∀ k ∈ ZFSet.omega, (∃ z ∈ ρ 0, ZFSet.pair z k ∈ p) → k ∈ ρ 1)) :=
      (Delta0Pred.ball hTrans 1
        ((Delta0Pred.mem_const hW 0).and
          (Delta0Pred.bex hTrans 1 (Delta0Pred.pair_mem_const hTrans hNe hpM 0 1)))).and
      (Delta0Pred.ball_const hTrans hW
        ((Delta0Pred.bex hTrans 1 (Delta0Pred.pair_mem_const hTrans hNe hpM 0 1)).imp
          (Delta0Pred.mem hNe 0 2)))
    refine h1.toDefinable.of_iff fun ρ _ => ?_
    constructor
    · rintro ⟨hf, hb⟩; ext k; rw [ZFSet.mem_sep]
      exact ⟨hf k, fun ⟨h1, h2⟩ => hb k h1 h2⟩
    · intro heq; rw [heq]
      exact ⟨fun k hk => ZFSet.mem_sep.mp hk, fun k h1 h2 => ZFSet.mem_sep.mpr ⟨h1, h2⟩⟩
  obtain ⟨e, heM, heFn, hedom, heapp⟩ := mkFuncIn_mem omegaFunsIn_mem hCodeMem hCodeDef
  have hFunsInj : HasInjectionIn M (omegaFunsIn M) (TransitiveModel.powersetIn M ZFSet.omega) := by
    refine ⟨e, heM, ⟨fun z hz => ?_, fun f hf => ?_⟩, fun f₁ hf₁ f₂ hf₂ c _ h1 h2 => ?_⟩
    · obtain ⟨f, c, rfl⟩ := heFn.1 z hz
      have hf : f ∈ omegaFunsIn M := hedom ▸ mem_dom.mpr ⟨c, hz⟩
      have hc : c = codeOf f := (apply_eq_of_mem heFn hz).symm.trans (heapp f hf)
      exact ZFSet.pair_mem_prod.mpr ⟨hf, (TransitiveModel.mem_powersetIn hW).mpr
        ⟨hc ▸ hCodeMem f hf, hc ▸ ZFSet.sep_subset⟩⟩
    · obtain ⟨c, hc⟩ := mem_dom.mp (hedom.symm ▸ hf)
      exact ⟨c, hc, fun c' hc' => heFn.2 f c' c hc' hc⟩
    · have hc1 : c = codeOf f₁ := (apply_eq_of_mem heFn h1).symm.trans (heapp f₁ hf₁)
      have hc2 : c = codeOf f₂ := (apply_eq_of_mem heFn h2).symm.trans (heapp f₂ hf₂)
      have hEq : codeOf f₁ = codeOf f₂ := hc1.symm.trans hc2
      have hf1sub := (mem_omegaFunsIn.mp hf₁).2.1
      have hf2sub := (mem_omegaFunsIn.mp hf₂).2.1
      ext z
      constructor
      · intro hz1
        have hzP : z ∈ ZFSet.prod ZFSet.omega ZFSet.omega := hf1sub hz1
        obtain ⟨k, hzk, _⟩ := hpInj.1.2 z hzP
        have hkw : k ∈ ZFSet.omega := (ZFSet.pair_mem_prod.mp (hpInj.1.1 hzk)).2
        have hmem : k ∈ codeOf f₁ := ZFSet.mem_sep.mpr ⟨hkw, z, hz1, hzk⟩
        rw [hEq, ZFSet.mem_sep] at hmem
        obtain ⟨_, z', hz'2, hz'k⟩ := hmem
        exact (hpInj.2 z hzP z' (hf2sub hz'2) k hkw hzk hz'k) ▸ hz'2
      · intro hz2
        have hzP : z ∈ ZFSet.prod ZFSet.omega ZFSet.omega := hf2sub hz2
        obtain ⟨k, hzk, _⟩ := hpInj.1.2 z hzP
        have hkw : k ∈ ZFSet.omega := (ZFSet.pair_mem_prod.mp (hpInj.1.1 hzk)).2
        have hmem : k ∈ codeOf f₂ := ZFSet.mem_sep.mpr ⟨hkw, z, hz2, hzk⟩
        rw [← hEq, ZFSet.mem_sep] at hmem
        obtain ⟨_, z', hz'1, hz'k⟩ := hmem
        exact (hpInj.2 z hzP z' (hf1sub hz'1) k hkw hzk hz'k) ▸ hz'1
  refine ⟨omegaFunsIn M, omegaFunsIn_mem,
    hasInjectionIn_trans omegaFunsIn_mem hPowW aleph1In_mem hFunsInj hCH, fun _ h => h,
    fun g hg => ?_⟩
  -- For any `g ∈ ω^ω`, `f(n) = g(n) + 1` is not eventually `≤ g`.
  obtain ⟨hgM, hgFunc⟩ := mem_omegaFunsIn.mp hg
  let f := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega,
      ZFSet.pair n m ∈ g ∧ pr = ZFSet.pair n (insert m m)) (ZFSet.prod ZFSet.omega ZFSet.omega)
  have hfM : f ∈ M := by
    have hP : Definable1 M (fun pr => ∃ n ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega,
        ZFSet.pair n m ∈ g ∧ ∃ s ∈ ZFSet.omega, s = insert m m ∧ pr = ZFSet.pair n s) :=
      (Delta0Pred.bex_const hTrans hW (Delta0Pred.bex_const hTrans hW
        ((Delta0Pred.pair_mem_const hTrans hNe hgM 1 0).and
          (Delta0Pred.bex_const hTrans hW
            ((Delta0Pred.isSucc hTrans hNe 1 0).and
              (Delta0Pred.isPair hTrans hNe 2 0 3)))))).toDefinable
    have hP' : Definable1 M (fun pr => ∃ n ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega,
        ZFSet.pair n m ∈ g ∧ pr = ZFSet.pair n (insert m m)) := by
      refine hP.of_iff fun ρ _ => exists_congr fun n => and_congr_right fun _ =>
        exists_congr fun m => and_congr_right fun hm => and_congr_right fun _ => ?_
      exact ⟨fun ⟨s, _, hs, hp⟩ => hs ▸ hp, fun hp => ⟨insert m m, ZFSet.omega_succ hm, rfl, hp⟩⟩
    exact TransitiveModel.sep_mem_of_definable hP' (TransitiveModel.prod_mem hW hW)
  have hfmem : ∀ n s, ZFSet.pair n s ∈ f ↔
      n ∈ ZFSet.omega ∧ s ∈ ZFSet.omega ∧
      ∃ m ∈ ZFSet.omega, ZFSet.pair n m ∈ g ∧ s = insert m m := by
    intro n s; simp only [f, ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨⟨hn, hs⟩, n', _, m, hm, hnm, hp⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ⟨hn, hs, m, hm, hnm, rfl⟩
    · rintro ⟨hn, hs, m, hm, hnm, rfl⟩
      exact ⟨⟨hn, hs⟩, n, hn, m, hm, hnm, rfl⟩
  have hfFunc : ZFSet.IsFunc ZFSet.omega ZFSet.omega f := by
    refine ⟨ZFSet.sep_subset, fun n hn => ?_⟩
    obtain ⟨m, hnm, huniq⟩ := hgFunc.2 n hn
    have hm : m ∈ ZFSet.omega := (ZFSet.pair_mem_prod.mp (hgFunc.1 hnm)).2
    refine ⟨insert m m, (hfmem _ _).mpr ⟨hn, ZFSet.omega_succ hm, m, hm, hnm, rfl⟩, fun s hs => ?_⟩
    obtain ⟨_, _, m', _, hnm', rfl⟩ := (hfmem _ _).mp hs
    rw [huniq m' hnm']
  refine ⟨f, mem_omegaFunsIn.mpr ⟨hfM, hfFunc⟩, fun ⟨N, hN, hle⟩ => ?_⟩
  have hsub := hle N hN (fun _ h => h)
  obtain ⟨m, hNm, _⟩ := hgFunc.2 N hN
  have hm : m ∈ ZFSet.omega := (ZFSet.pair_mem_prod.mp (hgFunc.1 hNm)).2
  have hgN : apply g N = m := apply_eq_of_mem (isFunction_of_isFunc hgFunc) hNm
  have hfN : apply f N = insert m m :=
    apply_eq_of_mem (isFunction_of_isFunc hfFunc)
      ((hfmem _ _).mpr ⟨hN, ZFSet.omega_succ hm, m, hm, hNm, rfl⟩)
  rw [hfN, hgN] at hsub
  exact ZFSet.mem_irrefl m (hsub (ZFSet.mem_insert m m))

/-- Helper for `not_isCountableIn_of_isTowerIn`: given an injection `e : κ ↪ ω` and a tower `T`
of length `κ`, for any `n, B ∈ ω` there exists `x ∈ ω` above `B` belonging to `T(α)` for all
`α ∈ κ` with `e(α) ⊆ n`. -/
private theorem tower_step_bound {κ T e : ZFSet.{u}}
    (hT : IsTowerIn M κ T) (heInj : IsInjection κ ZFSet.omega e)
    {n B : ZFSet.{u}} (hn : n ∈ ZFSet.omega) (hB : B ∈ ZFSet.omega) :
    ∃ x ∈ ZFSet.omega, B ∈ x ∧ ∀ α ∈ κ, apply e α ⊆ n → x ∈ apply T α := by
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
  have hmax : ∀ m : ℕ, (∀ α ∈ κ, ¬ (apply e α ⊆ zfNat.{u} m)) ∨
      ∃ α₀ ∈ κ, apply e α₀ ⊆ zfNat.{u} m ∧
        ∀ α ∈ κ, apply e α ⊆ zfNat.{u} m → α = α₀ ∨ α ∈ α₀ := by
    intro m
    induction m with
    | zero =>
      by_cases hex : ∃ α ∈ κ, apply e α = ∅
      · right
        obtain ⟨α₀, hα₀, he₀⟩ := hex
        refine ⟨α₀, hα₀, he₀ ▸ fun _ h => h, fun α hα hsub => Or.inl ?_⟩
        have heα : apply e α = ∅ := by
          ext z; simp only [ZFSet.notMem_empty, iff_false]
          exact fun h => ZFSet.notMem_empty _ (hsub h)
        exact heInj.apply_inj hα hα₀ (heα.trans he₀.symm)
      · left
        intro α hα hsub
        apply hex
        refine ⟨α, hα, ?_⟩
        ext z; simp only [ZFSet.notMem_empty, iff_false]
        exact fun h => ZFSet.notMem_empty _ (hsub h)
    | succ m ih =>
      have hiff : ∀ α ∈ κ, apply e α ⊆ zfNat.{u} (m + 1) ↔
          apply e α ⊆ zfNat.{u} m ∨ apply e α = zfNat.{u} (m + 1) := by
        intro α hα
        have hmem : apply e α ∈ ZFSet.omega := apply_mem_codomain heInj.1 hα
        obtain ⟨j, hj⟩ := mem_omega_iff.mp hmem
        rw [hj]
        constructor
        · intro hsub
          have hle : j ≤ m + 1 := by
            by_contra hgt
            exact ZFSet.mem_irrefl _ (hsub (zfNat_mem_iff.mpr (by omega : m + 1 < j)))
          rcases Nat.lt_or_eq_of_le hle with hlt | rfl
          · left; intro z hz
            obtain ⟨r, rfl⟩ := mem_omega_iff.mp
              (isOrdinal_omega.isTransitive.mem_trans hz (zfNat_mem_omega j))
            exact zfNat_mem_iff.mpr (by have := zfNat_mem_iff.mp hz; omega)
          · right; rfl
        · rintro (hsub | heq)
          · exact fun z hz => ZFSet.mem_insert_of_mem _ (hsub hz)
          · rw [heq]
      by_cases hex : ∃ α ∈ κ, apply e α = zfNat.{u} (m + 1)
      · right
        obtain ⟨α₁, hα₁, he₁⟩ := hex
        rcases ih with hnone | ⟨α₀, hα₀, he₀, hmax₀⟩
        · refine ⟨α₁, hα₁, he₁ ▸ fun _ h => h, fun α hα hsub => Or.inl ?_⟩
          rcases (hiff α hα).mp hsub with hprev | heq
          · exact (hnone α hα hprev).elim
          · exact heInj.apply_inj hα hα₁ (heq.trans he₁.symm)
        · rcases ZFSet.IsOrdinal.mem_trichotomous (hT.1.mem hα₀) (hT.1.mem hα₁) with
            hlt | rfl | hgt
          · refine ⟨α₁, hα₁, he₁ ▸ fun _ h => h, fun α hα hsub => ?_⟩
            rcases (hiff α hα).mp hsub with hprev | heq
            · rcases hmax₀ α hα hprev with rfl | hαlt
              · exact Or.inr hlt
              · exact Or.inr ((hT.1.mem hα₁).isTransitive.mem_trans hαlt hlt)
            · exact Or.inl (heInj.apply_inj hα hα₁ (heq.trans he₁.symm))
          · refine ⟨α₀, hα₀, fun z hz => ZFSet.mem_insert_of_mem _ (he₀ hz), fun α hα hsub => ?_⟩
            rcases (hiff α hα).mp hsub with hprev | heq
            · exact hmax₀ α hα hprev
            · exact Or.inl (heInj.apply_inj hα hα₀ (heq.trans he₁.symm))
          · refine ⟨α₀, hα₀, fun z hz => ZFSet.mem_insert_of_mem _ (he₀ hz), fun α hα hsub => ?_⟩
            rcases (hiff α hα).mp hsub with hprev | heq
            · exact hmax₀ α hα hprev
            · rw [heInj.apply_inj hα hα₁ (heq.trans he₁.symm)]; exact Or.inr hgt
      · rcases ih with hnone | ⟨α₀, hα₀, he₀, hmax₀⟩
        · left; intro α hα hsub
          rcases (hiff α hα).mp hsub with hprev | heq
          · exact hnone α hα hprev
          · exact hex ⟨α, hα, heq⟩
        · right
          refine ⟨α₀, hα₀, fun z hz => ZFSet.mem_insert_of_mem _ (he₀ hz), fun α hα hsub => ?_⟩
          rcases (hiff α hα).mp hsub with hprev | heq
          · exact hmax₀ α hα hprev
          · exact (hex ⟨α, hα, heq⟩).elim
  rcases hmax k with hnone | ⟨α₀, hα₀, _, hmax₀⟩
  · exact ⟨insert B B, ZFSet.omega_succ hB, ZFSet.mem_insert B B,
      fun α hα hsub => (hnone α hα hsub).elim⟩
  · have hthresh : ∀ m : ℕ, ∃ N ∈ ZFSet.omega,
        ∀ α ∈ κ, apply e α ⊆ zfNat.{u} m → (α = α₀ ∨ α ∈ α₀) →
          ∀ x ∈ apply T α₀, N ∈ x → x ∈ apply T α := by
      intro m
      induction m with
      | zero =>
        by_cases hex : ∃ α ∈ κ, apply e α = ∅ ∧ (α = α₀ ∨ α ∈ α₀)
        · obtain ⟨α, hα, heα, hle⟩ := hex
          rcases hle with rfl | hlt
          · refine ⟨∅, ZFSet.omega_zero, fun α' hα' hsub _ x hx _ => ?_⟩
            have he' : apply e α' = ∅ := by
              ext z; simp only [ZFSet.notMem_empty, iff_false]
              exact fun h => ZFSet.notMem_empty _ (hsub h)
            rwa [heInj.apply_inj hα' hα (he'.trans heα.symm)]
          · obtain ⟨N, hN, hsub⟩ := (hT.2.2.2.1 α hα α₀ hα₀ hlt).1
            refine ⟨N, hN, fun α' hα' hsub' _ x hx hNx => ?_⟩
            have he' : apply e α' = ∅ := by
              ext z; simp only [ZFSet.notMem_empty, iff_false]
              exact fun h => ZFSet.notMem_empty _ (hsub' h)
            rw [heInj.apply_inj hα' hα (he'.trans heα.symm)]
            exact hsub x hx hNx
        · refine ⟨∅, ZFSet.omega_zero, fun α hα hsub hle _ _ _ => ?_⟩
          have heα : apply e α = ∅ := by
            ext z; simp only [ZFSet.notMem_empty, iff_false]
            exact fun h => ZFSet.notMem_empty _ (hsub h)
          exact (hex ⟨α, hα, heα, hle⟩).elim
      | succ m ih =>
        obtain ⟨N₁, hN₁, h1⟩ := ih
        by_cases hex : ∃ α ∈ κ, apply e α = zfNat.{u} (m + 1) ∧ (α = α₀ ∨ α ∈ α₀)
        · obtain ⟨α, hα, heα, hle⟩ := hex
          have hN2 : ∃ N₂ ∈ ZFSet.omega, ∀ x ∈ apply T α₀, N₂ ∈ x → x ∈ apply T α := by
            rcases hle with rfl | hlt
            · exact ⟨∅, ZFSet.omega_zero, fun _ hx _ => hx⟩
            · exact (hT.2.2.2.1 α hα α₀ hα₀ hlt).1
          obtain ⟨N₂, hN₂, h2⟩ := hN2
          obtain ⟨n₁, rfl⟩ := mem_omega_iff.mp hN₁
          obtain ⟨n₂, rfl⟩ := mem_omega_iff.mp hN₂
          refine ⟨zfNat.{u} (max n₁ n₂), zfNat_mem_omega _, fun α' hα' hsub hle' x hx hNx => ?_⟩
          obtain ⟨j, hj⟩ := mem_omega_iff.mp (apply_mem_codomain heInj.1 hα')
          have hjle : j ≤ m + 1 := by
            by_contra hgt
            exact ZFSet.mem_irrefl _ (hsub (hj ▸ zfNat_mem_iff.mpr (by omega : m + 1 < j)))
          obtain ⟨k', rfl⟩ := mem_omega_iff.mp ((hT.2.2.1 α₀ hα₀).1 hx)
          have hk'gt : max n₁ n₂ < k' := zfNat_mem_iff.mp hNx
          rcases Nat.lt_or_eq_of_le hjle with hlt | rfl
          · have hsub' : apply e α' ⊆ zfNat.{u} m := by
              rw [hj]; intro z hz
              obtain ⟨r, rfl⟩ := mem_omega_iff.mp
                (isOrdinal_omega.isTransitive.mem_trans hz (zfNat_mem_omega j))
              exact zfNat_mem_iff.mpr (by have := zfNat_mem_iff.mp hz; omega)
            exact h1 α' hα' hsub' hle' _ hx (zfNat_mem_iff.mpr (by omega))
          · rw [heInj.apply_inj hα' hα (hj.trans heα.symm)]
            exact h2 _ hx (zfNat_mem_iff.mpr (by omega))
        · refine ⟨N₁, hN₁, fun α' hα' hsub hle' x hx hNx => ?_⟩
          obtain ⟨j, hj⟩ := mem_omega_iff.mp (apply_mem_codomain heInj.1 hα')
          have hjle : j ≤ m + 1 := by
            by_contra hgt
            exact ZFSet.mem_irrefl _ (hsub (hj ▸ zfNat_mem_iff.mpr (by omega : m + 1 < j)))
          rcases Nat.lt_or_eq_of_le hjle with hlt | rfl
          · have hsub' : apply e α' ⊆ zfNat.{u} m := by
              rw [hj]; intro z hz
              obtain ⟨r, rfl⟩ := mem_omega_iff.mp
                (isOrdinal_omega.isTransitive.mem_trans hz (zfNat_mem_omega j))
              exact zfNat_mem_iff.mpr (by have := zfNat_mem_iff.mp hz; omega)
            exact h1 α' hα' hsub' hle' x hx hNx
          · exact (hex ⟨α', hα', hj, hle'⟩).elim
    obtain ⟨N, hN, hNspec⟩ := hthresh k
    obtain ⟨n₁, rfl⟩ := mem_omega_iff.mp hN
    obtain ⟨b₁, rfl⟩ := mem_omega_iff.mp hB
    obtain ⟨x, hxT, hxx⟩ := (hT.2.2.1 α₀ hα₀).2 (zfNat.{u} (max n₁ b₁)) (zfNat_mem_omega _)
    have hxw : x ∈ ZFSet.omega := (hT.2.2.1 α₀ hα₀).1 hxT
    obtain ⟨xv, rfl⟩ := mem_omega_iff.mp hxw
    have hxv : max n₁ b₁ < xv := zfNat_mem_iff.mp hxx
    exact ⟨zfNat.{u} xv, hxw, zfNat_mem_iff.mpr (by omega), fun α hα hsub =>
      hNspec α hα hsub (hmax₀ α hα hsub) _ hxT (zfNat_mem_iff.mpr (by omega))⟩

private def towerPickStep (M : Set ZFSet.{u}) [TransitiveModel M]
    (κ T e n r : ZFSet.{u}) : ZFSet.{u} :=
  open Classical in
  let P : ZFSet.{u} → Prop := fun x =>
    x ∈ ZFSet.omega ∧ (∀ y ∈ ran r, y ∈ x) ∧
    (∀ α ∈ κ, ∀ m ∈ ZFSet.omega, ZFSet.pair α m ∈ e → m ⊆ n →
      ∀ a ∈ TransitiveModel.powersetIn M ZFSet.omega, ZFSet.pair α a ∈ T → x ∈ a)
  if h : ∃ x, P x then
    let S : Set Ordinal.{u} := { γ | ∃ x, P x ∧ γ = x.rank }
    have hSne : S.Nonempty := let ⟨x, hx⟩ := h; ⟨x.rank, x, hx, rfl⟩
    (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) S hSne).toZFSet
  else ∅

private theorem definable3_towerPickStep {κ T e : ZFSet.{u}}
    (hκM : κ ∈ M) (hTM : T ∈ M) (heM : e ∈ M) :
    Definable3 M (fun n r x => x = towerPickStep M κ T e n r) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPowW : TransitiveModel.powersetIn M ZFSet.omega ∈ M := TransitiveModel.powersetIn_mem hW
  have hPpred : Delta0Pred M (fun ρ =>
      ρ 0 ∈ ZFSet.omega ∧
      (∀ p ∈ ρ 2, ∀ u ∈ p, ∀ y ∈ u, (∃ v ∈ p, ∃ k ∈ v, p = ZFSet.pair k y) → y ∈ ρ 0) ∧
      (∀ α ∈ κ, ∀ m ∈ ZFSet.omega, ZFSet.pair α m ∈ e → m ⊆ ρ 1 →
        ∀ a ∈ TransitiveModel.powersetIn M ZFSet.omega, ZFSet.pair α a ∈ T → ρ 0 ∈ a)) :=
    (Delta0Pred.mem_const hW 0).and
      ((Delta0Pred.ball hTrans 2 (Delta0Pred.ball hTrans 0 (Delta0Pred.ball hTrans 0
        ((Delta0Pred.bex hTrans 2 (Delta0Pred.bex hTrans 0
          (Delta0Pred.isPair hTrans hNe 0 2 4))).imp (Delta0Pred.mem hNe 0 3))))).and
       (Delta0Pred.ball_const hTrans hκM (Delta0Pred.ball_const hTrans hW
         ((Delta0Pred.pair_mem_const hTrans hNe heM 1 0).imp
           ((Delta0Pred.subset hTrans hNe 0 3).imp
             (Delta0Pred.ball_const hTrans hPowW
               ((Delta0Pred.pair_mem_const hTrans hNe hTM 2 0).imp
                 (Delta0Pred.mem hNe 3 0))))))))
  have hPpred_iff : ∀ n r x,
      (x ∈ ZFSet.omega ∧
       (∀ p ∈ r, ∀ u ∈ p, ∀ y ∈ u, (∃ v ∈ p, ∃ k ∈ v, p = ZFSet.pair k y) → y ∈ x) ∧
       (∀ α ∈ κ, ∀ m ∈ ZFSet.omega, ZFSet.pair α m ∈ e → m ⊆ n →
         ∀ a ∈ TransitiveModel.powersetIn M ZFSet.omega, ZFSet.pair α a ∈ T → x ∈ a)) ↔
      (x ∈ ZFSet.omega ∧ (∀ y ∈ ran r, y ∈ x) ∧
       (∀ α ∈ κ, ∀ m ∈ ZFSet.omega, ZFSet.pair α m ∈ e → m ⊆ n →
         ∀ a ∈ TransitiveModel.powersetIn M ZFSet.omega, ZFSet.pair α a ∈ T → x ∈ a)) := by
    intro n r x
    refine and_congr_right fun _ => and_congr_left fun _ => ?_
    constructor
    · intro h y hy
      obtain ⟨k, hky⟩ := mem_ran.mp hy
      exact h (ZFSet.pair k y) hky {k, y} (ZFSet.mem_pair.mpr (Or.inr rfl)) y
        (ZFSet.mem_pair.mpr (Or.inr rfl))
        ⟨{k}, ZFSet.mem_pair.mpr (Or.inl rfl), k, ZFSet.mem_singleton.mpr rfl, rfl⟩
    · intro h p hpr _ _ y _ ⟨_, _, k, _, hpeq⟩
      exact h y (mem_ran.mpr ⟨k, hpeq ▸ hpr⟩)
  have hMin : Delta0Pred M (fun ρ =>
      ((ρ 2 ∈ ZFSet.omega ∧
        (∀ p ∈ ρ 1, ∀ u ∈ p, ∀ y ∈ u, (∃ v ∈ p, ∃ k ∈ v, p = ZFSet.pair k y) → y ∈ ρ 2) ∧
        (∀ α ∈ κ, ∀ m ∈ ZFSet.omega, ZFSet.pair α m ∈ e → m ⊆ ρ 0 →
          ∀ a ∈ TransitiveModel.powersetIn M ZFSet.omega, ZFSet.pair α a ∈ T → ρ 2 ∈ a)) ∧
       ∀ z ∈ ρ 2, ¬ (z ∈ ZFSet.omega ∧
        (∀ p ∈ ρ 1, ∀ u ∈ p, ∀ y ∈ u, (∃ v ∈ p, ∃ k ∈ v, p = ZFSet.pair k y) → y ∈ z) ∧
        (∀ α ∈ κ, ∀ m ∈ ZFSet.omega, ZFSet.pair α m ∈ e → m ⊆ ρ 0 →
          ∀ a ∈ TransitiveModel.powersetIn M ZFSet.omega, ZFSet.pair α a ∈ T → z ∈ a))) ∨
      ((∀ z ∈ ZFSet.omega, ¬ (z ∈ ZFSet.omega ∧
        (∀ p ∈ ρ 1, ∀ u ∈ p, ∀ y ∈ u, (∃ v ∈ p, ∃ k ∈ v, p = ZFSet.pair k y) → y ∈ z) ∧
        (∀ α ∈ κ, ∀ m ∈ ZFSet.omega, ZFSet.pair α m ∈ e → m ⊆ ρ 0 →
          ∀ a ∈ TransitiveModel.powersetIn M ZFSet.omega, ZFSet.pair α a ∈ T → z ∈ a))) ∧
       ρ 2 = ∅)) :=
    (((hPpred.reindex (fun | 0 => 2 | 1 => 0 | 2 => 1 | n => n)).and
      (Delta0Pred.ball hTrans 2
        (hPpred.reindex (fun | 0 => 0 | 1 => 1 | 2 => 2 | n => n)).not)).or
     ((Delta0Pred.ball_const hTrans hW
        (hPpred.reindex (fun | 0 => 0 | 1 => 1 | 2 => 2 | n => n)).not).and
      (Delta0Pred.isEmpty hTrans hNe 2))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine hMin.toDefinable.of_iff fun ρ _ => ?_
  simp only [hPpred_iff]
  unfold towerPickStep
  dsimp only
  split_ifs with h
  · let S : Set Ordinal.{u} :=
      { γ | ∃ x, (x ∈ ZFSet.omega ∧ (∀ y ∈ ran (ρ 1), y ∈ x) ∧
        (∀ α ∈ κ, ∀ m ∈ ZFSet.omega, ZFSet.pair α m ∈ e → m ⊆ ρ 0 →
          ∀ a ∈ TransitiveModel.powersetIn M ZFSet.omega, ZFSet.pair α a ∈ T → x ∈ a)) ∧
        γ = x.rank }
    have hSne : S.Nonempty := let ⟨x, hx⟩ := h; ⟨x.rank, x, hx, rfl⟩
    obtain ⟨x₀, hx₀P, hx₀r⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
    have hmin_eq : (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) S hSne).toZFSet = x₀ := by
      rw [hx₀r, (isOrdinal_omega.mem hx₀P.1).toZFSet_rank_eq]
    rw [hmin_eq]
    constructor
    · rintro (⟨hP2, hlt2⟩ | ⟨hno, _⟩)
      · rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hP2.1)
          (isOrdinal_omega.mem hx₀P.1) with hlt | heq | hgt
        · exfalso
          exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
            ⟨ρ 2, hP2, rfl⟩ (hx₀r ▸ ZFSet.rank_lt_of_mem hlt)
        · exact heq
        · exact (hlt2 x₀ hgt hx₀P).elim
      · exact (hno x₀ hx₀P.1 hx₀P).elim
    · intro heq
      rw [heq]
      left
      refine ⟨hx₀P, fun z hz hPz => ?_⟩
      exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        ⟨z, hPz, rfl⟩ (hx₀r ▸ ZFSet.rank_lt_of_mem hz)
  · constructor
    · rintro (⟨hP2, _⟩ | ⟨_, heq⟩)
      · exact (h ⟨ρ 2, hP2⟩).elim
      · exact heq
    · intro heq
      right
      exact ⟨fun z _ hPz => h ⟨z, hPz⟩, heq⟩

/-- Every tower in `M` has uncountable length: if `IsTowerIn M κ T`, then `¬ IsCountableIn M κ`. -/
theorem not_isCountableIn_of_isTowerIn {κ T : ZFSet.{u}} (hκM : κ ∈ M) (hTM : T ∈ M)
    (hT : IsTowerIn M κ T) : ¬ IsCountableIn M κ := by
  intro ⟨e, heM, heInj⟩
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  let pickStep := towerPickStep M κ T e
  let seq := wfRecGraph pickStep ZFSet.omega
  have hGM : ∀ n ∈ M, ∀ r ∈ M, pickStep n r ∈ M := by
    intro n _ r _
    dsimp only [pickStep, towerPickStep]
    split_ifs with h
    · let S : Set Ordinal.{u} :=
        { γ | ∃ x, (x ∈ ZFSet.omega ∧ (∀ y ∈ ran r, y ∈ x) ∧
          (∀ α ∈ κ, ∀ m ∈ ZFSet.omega, ZFSet.pair α m ∈ e → m ⊆ n →
            ∀ a ∈ TransitiveModel.powersetIn M ZFSet.omega, ZFSet.pair α a ∈ T → x ∈ a)) ∧
          γ = x.rank }
      have hSne : S.Nonempty := let ⟨x, hx⟩ := h; ⟨x.rank, x, hx, rfl⟩
      obtain ⟨x₀, hx₀P, hx₀r⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
      have hminEq : (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) S hSne).toZFSet = x₀ := by
        rw [hx₀r, (isOrdinal_omega.mem hx₀P.1).toZFSet_rank_eq]
      change (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) S hSne).toZFSet ∈ M
      rw [hminEq]
      exact hTrans hW hx₀P.1
    · exact TransitiveModel.empty_mem M
  have hseqM : seq ∈ M := by
    obtain ⟨f, hfM, haf, hdom⟩ :=
      exists_wfRecApprox_mem hGM (definable3_towerPickStep hκM hTM heM) hW
    have heq : seq = restrict f ZFSet.omega := by
      ext p; dsimp only [seq]; rw [mem_wfRecGraph, mem_restrict]
      constructor
      · rintro ⟨n, hn, rfl⟩
        have hnd := haf.2.1.mem_trans hn hdom
        exact ⟨haf.apply_eq hnd ▸ pair_apply_mem haf.1 hnd, n, hn, wfRec pickStep n, rfl⟩
      · rintro ⟨hpf, n, hn, w, rfl⟩
        have hnd := haf.2.1.mem_trans hn hdom
        have hweq : w = wfRec pickStep n :=
          (apply_eq_of_mem haf.1 hpf).symm.trans (haf.apply_eq hnd)
        exact ⟨n, hn, hweq ▸ rfl⟩
    rw [heq]; exact restrict_mem hfM hW
  have hseqFn : IsFunction seq := by
    refine ⟨fun p hp => ?_, fun a b₁ b₂ h1 h2 => ?_⟩
    · obtain ⟨n, _, rfl⟩ := mem_wfRecGraph.mp hp; exact ⟨n, _, rfl⟩
    · obtain ⟨n₁, _, h1⟩ := mem_wfRecGraph.mp h1
      obtain ⟨n₂, _, h2⟩ := mem_wfRecGraph.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
      rfl
  have hseqDom : dom seq = ZFSet.omega := by
    ext n; rw [mem_dom]
    constructor
    · rintro ⟨y, hy⟩
      obtain ⟨n', hn', hpair⟩ := mem_wfRecGraph.mp hy
      exact (ZFSet.pair_inj.mp hpair).1 ▸ hn'
    · intro hn; exact ⟨wfRec pickStep n, mem_wfRecGraph.mpr ⟨n, hn, rfl⟩⟩
  have hseqApp : ∀ n : ℕ, apply seq (zfNat.{u} n) = wfRec pickStep (zfNat.{u} n) := fun n =>
    apply_eq_of_mem hseqFn (mem_wfRecGraph.mpr ⟨zfNat.{u} n, zfNat_mem_omega n, rfl⟩)
  have hseqProps : ∀ n : ℕ,
      apply seq (zfNat.{u} n) ∈ ZFSet.omega ∧
      (∀ k < n, apply seq (zfNat.{u} k) ∈ apply seq (zfNat.{u} n)) ∧
      (∀ α ∈ κ, apply e α ⊆ zfNat.{u} n → apply seq (zfNat.{u} n) ∈ apply T α) := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      have hB : ∃ B ∈ ZFSet.omega, ∀ y ∈ ran (wfRecGraph pickStep (zfNat.{u} n)), y ∈ B := by
        cases n with
        | zero =>
          refine ⟨∅, ZFSet.omega_zero, fun y hy => ?_⟩
          obtain ⟨k, hky⟩ := mem_ran.mp hy
          obtain ⟨k', hk', _⟩ := mem_wfRecGraph.mp hky
          exact (ZFSet.notMem_empty _ hk').elim
        | succ m =>
          have hm := ih m (Nat.lt_succ_self m)
          refine ⟨insert (apply seq (zfNat.{u} m)) (apply seq (zfNat.{u} m)),
            ZFSet.omega_succ hm.1, fun y hy => ?_⟩
          obtain ⟨k, hky⟩ := mem_ran.mp hy
          obtain ⟨k', hk', hpair⟩ := mem_wfRecGraph.mp hky
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
          obtain ⟨j, rfl⟩ := mem_omega_iff.mp
            (isOrdinal_omega.isTransitive.mem_trans hk' (zfNat_mem_omega (m + 1)))
          rw [← hseqApp j]
          rcases Nat.lt_succ_iff_lt_or_eq.mp (zfNat_mem_iff.mp hk') with hlt | rfl
          · exact ZFSet.mem_insert_of_mem _ (hm.2.1 j hlt)
          · exact ZFSet.mem_insert _ _
      obtain ⟨B, hBw, hBgt⟩ := hB
      obtain ⟨x₀, hx₀w, hx₀B, hx₀T⟩ := tower_step_bound hT heInj (zfNat_mem_omega n) hBw
      have hex : ∃ x, x ∈ ZFSet.omega ∧ (∀ y ∈ ran (wfRecGraph pickStep (zfNat.{u} n)), y ∈ x) ∧
          (∀ α ∈ κ, ∀ m ∈ ZFSet.omega, ZFSet.pair α m ∈ e → m ⊆ zfNat.{u} n →
            ∀ a ∈ TransitiveModel.powersetIn M ZFSet.omega, ZFSet.pair α a ∈ T → x ∈ a) := by
        refine ⟨x₀, hx₀w, fun y hy =>
            (isOrdinal_omega.mem hx₀w).isTransitive.mem_trans (hBgt y hy) hx₀B,
          fun α hα m _ hαm hmn a _ hαa => ?_⟩
        have hmeq : apply e α = m := apply_eq_of_mem (isFunction_of_isFunc heInj.1) hαm
        have haeq : apply T α = a := apply_eq_of_mem (isFunction_of_isFunc hT.2.1) hαa
        rw [← haeq]; exact hx₀T α hα (hmeq ▸ hmn)
      rw [hseqApp n, wfRec_eq]
      dsimp only [pickStep, towerPickStep]
      split_ifs with hcond
      swap
      · exact (hcond hex).elim
      let S : Set Ordinal.{u} :=
        { γ | ∃ x, (x ∈ ZFSet.omega ∧ (∀ y ∈ ran (wfRecGraph pickStep (zfNat.{u} n)), y ∈ x) ∧
          (∀ α ∈ κ, ∀ m ∈ ZFSet.omega, ZFSet.pair α m ∈ e → m ⊆ zfNat.{u} n →
            ∀ a ∈ TransitiveModel.powersetIn M ZFSet.omega, ZFSet.pair α a ∈ T → x ∈ a)) ∧
          γ = x.rank }
      have hSne : S.Nonempty := let ⟨x, hx⟩ := hcond; ⟨x.rank, x, hx, rfl⟩
      obtain ⟨x, hxP, hxr⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
      have hminEq : (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) S hSne).toZFSet = x := by
        rw [hxr, (isOrdinal_omega.mem hxP.1).toZFSet_rank_eq]
      rw [hminEq]
      refine ⟨hxP.1, fun k hkn => ?_, fun α hα hsub => ?_⟩
      · rw [hseqApp k]
        exact hxP.2.1 _ (mem_ran.mpr ⟨zfNat.{u} k,
          mem_wfRecGraph.mpr ⟨zfNat.{u} k, zfNat_mem_iff.mpr hkn, rfl⟩⟩)
      · exact hxP.2.2 α hα (apply e α) (apply_mem_codomain heInj.1 hα)
          (pair_apply_mem (isFunction_of_isFunc heInj.1) ((dom_eq_of_isFunc heInj.1).symm ▸ hα))
          hsub (apply T α) (apply_mem_codomain hT.2.1 hα)
          (pair_apply_mem (isFunction_of_isFunc hT.2.1) ((dom_eq_of_isFunc hT.2.1).symm ▸ hα))
  have hranSub : ran seq ⊆ ZFSet.omega := by
    intro x hx
    obtain ⟨w, hwx⟩ := mem_ran.mp hx
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (hseqDom ▸ mem_dom.mpr ⟨x, hwx⟩)
    rw [← apply_eq_of_mem hseqFn hwx]
    exact (hseqProps n).1
  have hranInf : IsInfiniteSubOmega (ran seq) := by
    refine ⟨hranSub, fun N hN => ?_⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hN
    have hge : ∀ n : ℕ, zfNat.{u} n ⊆ apply seq (zfNat.{u} n) := by
      intro n
      induction n with
      | zero => exact ZFSet.empty_subset _
      | succ n ih =>
        intro z hz
        have hlt := (hseqProps (n + 1)).2.1 n (Nat.lt_succ_self n)
        rcases ZFSet.mem_insert_iff.mp hz with rfl | hzn
        · have hord := isOrdinal_omega.mem (hseqProps (n + 1)).1
          have hordn := isOrdinal_omega.mem (hseqProps n).1
          rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem (zfNat_mem_omega n)) hordn
            with h1 | heq | h2
          · exact hord.isTransitive.mem_trans h1 hlt
          · rwa [heq]
          · exact (ZFSet.mem_irrefl _ (ih h2)).elim
        · exact (isOrdinal_omega.mem (hseqProps (n + 1)).1).isTransitive.mem_trans (ih hzn) hlt
    refine ⟨apply seq (zfNat.{u} (k + 1)),
      mem_ran.mpr ⟨zfNat.{u} (k + 1), pair_apply_mem hseqFn (hseqDom ▸ zfNat_mem_omega (k + 1))⟩,
      hge (k + 1) (ZFSet.mem_insert _ _)⟩
  obtain ⟨α, hακ, hnotSub⟩ := hT.2.2.2.2 (ran seq)
    ((TransitiveModel.mem_powersetIn hW).mpr ⟨ran_mem hseqM, hranSub⟩) hranInf
  apply hnotSub
  obtain ⟨m, hm⟩ := mem_omega_iff.mp (apply_mem_codomain heInj.1 hακ)
  refine ⟨apply seq (zfNat.{u} m), (hseqProps m).1, fun x hx hgt => ?_⟩
  obtain ⟨w, hwx⟩ := mem_ran.mp hx
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp (hseqDom ▸ mem_dom.mpr ⟨x, hwx⟩)
  have hxeq : x = apply seq (zfNat.{u} n) := (apply_eq_of_mem hseqFn hwx).symm
  rw [hxeq] at hgt ⊢
  have hmn : m < n := by
    by_contra hle
    rcases Nat.lt_or_eq_of_le (Nat.not_lt.mp hle) with hlt | rfl
    · exact ZFSet.mem_asymm hgt ((hseqProps m).2.1 n hlt)
    · exact ZFSet.mem_irrefl _ hgt
  refine (hseqProps n).2.2 α hακ ?_
  rw [hm]
  intro z hz
  obtain ⟨r, rfl⟩ := mem_omega_iff.mp
    (isOrdinal_omega.isTransitive.mem_trans hz (zfNat_mem_omega m))
  exact zfNat_mem_iff.mpr (by have := zfNat_mem_iff.mp hz; omega)

/-- `CH` implies `𝔱 = 𝔠` (every tower has length `≥ ω₁ = 𝔠`). -/
theorem chIn_implies_towerNumberEqContinuumIn (hCH : CHIn M) : TowerNumberEqContinuumIn M := by
  intro κ hκM hκOrd ⟨T, hTM, hT⟩
  have hunc : ¬ IsCountableIn M κ := not_isCountableIn_of_isTowerIn hκM hTM hT
  have h1sub : aleph1In M ⊆ κ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In (M := M)) hκOrd with hlt | rfl | hgt
    · exact hκOrd.isTransitive _ hlt
    · exact fun _ h => h
    · exact (hunc (isCountableIn_of_mem_aleph1In hgt)).elim
  exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
    aleph1In_mem hκM hCH (hasInjectionIn_of_subset aleph1In_mem h1sub)

end TopologyByExample.Forcing
