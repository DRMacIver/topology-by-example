/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.Predict
public import TopologyByExample.Forcing.MillerModels.SlalomFusion
public import TopologyByExample.Forcing.PartitionForcing.Slalom
public import TopologyByExample.Forcing.ProperIteration.ReflectReals
public import TopologyByExample.Forcing.Sequence.Subtrees

/-!
# Guessing sets of naturals which are captured by a slalom along the Miller real

Let `g` be a Miller real over a model `V`. There is a function `d` in `V[g]` with the following
property. Let `x` be a set of naturals, possibly outside `V[g]`, such that some slalom of `V[g]`,
whose width is a function of `V`, captures the restrictions of `x` to `g n`. Then there is a
sequence `a` of sets of naturals in `V` such that every function `b` of `V` satisfies
`b n < d n` and `x ∩ b n = a n ∩ b n` for some `n`.

The function `d` is that of `MillerPredict.exists_predictor`, due to Codex (OpenAI's AI model),
which reduces the statement to finitely many approximations at each node of a condition.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MillerSlalom

open TransitiveModel MillerReflect PartitionForcing

variable {N : Set ZFSet.{u}} [TransitiveModel N] {H : Set ZFSet.{u}} {T v γ : ZFSet.{u}}
  {c : ℕ → ℕ}

/-- A generic condition can be restricted to the nodes compatible with an initial segment of the
Miller real. -/
theorem subtree_mem (hH : IsGeneric (millerPoset N) H) (hT : T ∈ H)
    (hv : v ∈ finSeqs ZFSet.omega) (hsub : v ⊆ val H (millerRealName N)) :
    subtreeAt T v ∈ H := by
  have hTm := mem_millerP.mp (hH.subset hT)
  have hvT := miller_prefix_mem hH hT hv hsub
  have hvN : v ∈ N := trans hTm.1 hvT
  have hsT := hTm.subtree hvT
  have hsN := hsT.1
  have hd : Definable1 N fun S ↦ v ∉ S ∨ S ⊆ subtreeAt T v := by zfdef
  obtain ⟨S, hS, hS', -⟩ := hH.meets_definable_denseBelow hT hd (by
    intro S hS hST
    by_cases h : v ∈ S
    · have hSm := mem_millerP.mp hS
      refine ⟨_, mem_millerP.mpr (hSm.subtree h), millerSubtree_le hSm h, .inr fun w hw ↦ ?_⟩
      obtain ⟨hw, hwv⟩ := ZFSet.mem_sep.mp hw
      exact ZFSet.mem_sep.mpr ⟨(millerPoset_le_iff.mp hST).2.2 hw, hwv⟩
    · exact ⟨S, hS, .refl hS, .inl h⟩)
  have hvS := miller_prefix_mem hH hS hv hsub
  exact hH.upward hS (mem_millerP.mpr hsT) (millerPoset_le_iff.mpr
    ⟨mem_millerP.mp (hH.subset hS), hsT, hS'.resolve_left (not_not_intro hvS)⟩)

/-- The pairs `(n, A)` where `A` is a finite set of sets of naturals with at most as many members
as the value at `n` of the function `γ`. -/
def boundedBy (N : Set ZFSet.{u}) [TransitiveModel N] (γ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun n A ↦ ∃ m ∈ ZFSet.omega, ZFSet.pair n m ∈ γ ∧ HasInjectionIn N A m) ZFSet.omega
    (powersetIn N (powersetIn N ZFSet.omega))

theorem boundedBy_mem (hγ : γ ∈ N) : boundedBy N γ ∈ N := by
  have hd : Definable2 N fun n A ↦
      ∃ m ∈ ZFSet.omega, ZFSet.pair n m ∈ γ ∧ HasInjectionIn N A m := by
    zfdef [definable_hasInjectionIn (V := N)]
  exact pairSep_mem hd omega_mem (powersetIn_mem (powersetIn_mem omega_mem))

/-- The table of the values decided by a name for a set of pairs `(n, A)`. -/
def tableBy (N : Set ZFSet.{u}) [TransitiveModel N] (γ σ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun q r ↦ ∃ p ∈ millerP N, (millerPoset N).Le q p ∧
    ZFSet.pair (check (millerPoset N).one r) p ∈ σ) (millerP N) (boundedBy N γ)

theorem pair_mem_tableBy {σ q r : ZFSet.{u}} : ZFSet.pair q r ∈ tableBy N γ σ ↔
    q ∈ millerP N ∧ r ∈ boundedBy N γ ∧ ∃ p ∈ millerP N, (millerPoset N).Le q p ∧
      ZFSet.pair (check (millerPoset N).one r) p ∈ σ := by
  rw [tableBy, ZFSet.mem_pairSep]
  constructor
  · rintro ⟨a, ha, b, hb, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨ha, hb, h⟩
  · exact fun ⟨h, h', h''⟩ ↦ ⟨_, h, _, h', rfl, h''⟩

theorem isTable_tableBy {σ : ZFSet.{u}} (hγ : Width N c γ) (hσ : σ ∈ N) :
    Table N c (powersetIn N (powersetIn N ZFSet.omega)) (tableBy N γ σ) := by
  have hZ : powersetIn N ZFSet.omega ∈ N := powersetIn_mem omega_mem
  have hP : millerP N ∈ N := millerP_mem
  have hbd {n A : ZFSet.{u}} (h : ZFSet.pair n A ∈ boundedBy N γ) :
      A ∈ powersetIn N (powersetIn N ZFSet.omega) ∧
        ∃ m ∈ ZFSet.omega, ZFSet.pair n m ∈ γ ∧ HasInjectionIn N A m := by
    obtain ⟨a, -, b, hb, he, h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hb, h⟩
  refine ⟨?_, powersetIn_mem hZ, fun p n A h ↦ ?_, fun p q r hqp h ↦ ?_, fun A hA ↦
    ((mem_powersetIn hZ).mp hA).2, fun p n A h ↦ ?_⟩
  · have hd : Definable2 N fun q r ↦ ∃ p ∈ millerP N, (millerPoset N).Le q p ∧
        ZFSet.pair (check (millerPoset N).one r) p ∈ σ := by
      have ho := (millerPoset N).one_mem
      zfdef [definable_le (millerPoset N)]
      exact .app1 ((definable2_check ho).reindex (fun | 0 => 1 | _ => 0))
        (fun x hx ↦ check_mem ho hx) (.var _)
    exact pairSep_mem hd hP (boundedBy_mem hγ.mem)
  · obtain ⟨hp, hr, -⟩ := pair_mem_tableBy.mp h
    exact ⟨hp, (hbd hr).1⟩
  · obtain ⟨-, hr, s, hs, hps, h⟩ := pair_mem_tableBy.mp h
    exact pair_mem_tableBy.mpr ⟨hqp.mem_left, hr, s, hs, hqp.trans hps, h⟩
  · obtain ⟨-, hr, -⟩ := pair_mem_tableBy.mp h
    obtain ⟨hA, m, -, hm, hi⟩ := hbd hr
    have := size_le_of_injection hi
    rwa [hγ.eq hm, size_zfNat] at this

/-- **Guessing along a Miller real.** Sets of naturals whose restrictions to the values of the
Miller real are captured by a slalom, whose width is a function of the ground model, are guessed by
sequences of the ground model. The guessing function does not depend on the width. -/
theorem exists_predictor (V : CTM.{u}) {H : Set ZFSet.{u}}
    (hH : IsGeneric (millerPoset V.carrier) H) :
    ∃ d ∈ omegaFunsIn (V.extend _ hH).carrier, ∀ (x : ZFSet.{u}) (c : ℕ → ℕ) (γ S : ZFSet.{u}),
      Width V.carrier c γ →
      Slim (V.extend _ hH).carrier (powersetIn V.carrier ZFSet.omega) c S →
      (∀ n ∈ ZFSet.omega, ∃ w, ZFSet.pair n w ∈ S ∧
        ∀ j ∈ apply (val H (millerRealName V.carrier)) n, (j ∈ x ↔ j ∈ w)) →
      ∃ a ∈ funsIn V.carrier ZFSet.omega (powersetIn V.carrier ZFSet.omega),
        ∀ b ∈ omegaFunsIn V.carrier, ∃ n ∈ ZFSet.omega, apply b n ∈ apply d n ∧
          ∀ j ∈ apply b n, (j ∈ x ↔ j ∈ apply a n) := by
  obtain ⟨d, hd, hpred⟩ := MillerPredict.exists_predictor V hH
  refine ⟨d, hd, fun x cw γ S hγ hS hx ↦ ?_⟩
  let N := V.carrier
  let K := (V.extend _ hH).carrier
  have : TransitiveModel K := (V.extend _ hH).model
  have hNK : N ⊆ K := subset_genericExtension _ hH.one_mem
  let Z := powersetIn N ZFSet.omega
  have hZ : Z ∈ N := powersetIn_mem omega_mem
  have hZK := hNK hZ
  have hSm := hS.mem
  let row (n : ZFSet.{u}) := ZFSet.sep (fun w ↦ ZFSet.pair n w ∈ S) Z
  have hrow {n w : ZFSet.{u}} : w ∈ row n ↔ ZFSet.pair n w ∈ S :=
    ⟨fun h ↦ (ZFSet.mem_sep.mp h).2, fun h ↦
      ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (hS.sub h)).2, h⟩⟩
  -- the rows of the slalom belong to the ground model
  have hbd (n : ZFSet.{u}) (hn : n ∈ ZFSet.omega) : ZFSet.pair n (row n) ∈ boundedBy N γ := by
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    have he : (row (zfNat n) : Set ZFSet.{u}) = slice S n := Set.ext fun _ ↦ hrow
    have hc : size (row (zfNat n)) ≤ cw n := by
      change (row (zfNat n) : Set ZFSet.{u}).encard ≤ _
      exact he ▸ hS.bound n
    have hf : (row (zfNat n) : Set ZFSet.{u}).Finite := Set.finite_of_encard_le_coe hc
    obtain ⟨A, hA, h⟩ := finite_mem (V := N) hf
      (fun w hw ↦ trans hZ (ZFSet.mem_sep.mp hw).1)
    have hAr : A = row (zfNat n) := ZFSet.ext h
    subst hAr
    have hs := omega_mem (M := N)
    refine ZFSet.mem_pairSep.mpr ⟨_, hn, _, (mem_powersetIn hZ).mpr ⟨hA, ZFSet.sep_subset⟩, rfl,
      _, zfNat_mem_omega (cw n), hγ.val n, ?_⟩
    have hn' : zfNat.{u} (cw n) ∈ N := trans hs (zfNat_mem_omega _)
    exact (hasInjectionIn_iff_size hA hn' (size_zfNat _ ▸ ENat.natCast_ne_top _)).mpr
      (size_zfNat (cw n) ▸ hc)
  let Y := powersetIn N Z
  have hY : Y ∈ N := powersetIn_mem hZ
  have hYK := hNK hY
  have hbK := hNK (boundedBy_mem hγ.mem)
  let U := ZFSet.sep (fun r ↦ ∃ n ∈ ZFSet.omega, ∃ A ∈ Y, r = ZFSet.pair n A ∧
    ∀ w ∈ Z, (w ∈ A ↔ ZFSet.pair n w ∈ S)) (boundedBy N γ)
  have hU : U ∈ K := by
    have hd : Definable1 K fun r ↦ ∃ n ∈ ZFSet.omega, ∃ A ∈ Y, r = ZFSet.pair n A ∧
      ∀ w ∈ Z, (w ∈ A ↔ ZFSet.pair n w ∈ S) := by zfdef
    exact sep_mem_of_definable hd hbK
  have hUr (n) (hn : n ∈ ZFSet.omega) : ZFSet.pair n (row n) ∈ U := by
    have h := hbd n hn
    obtain ⟨n', -, A, hA, he, -⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ZFSet.mem_sep.mpr ⟨h, n, hn, _, hA, rfl, fun w _ ↦ hrow⟩
  have hUe {n A : ZFSet.{u}} (h : ZFSet.pair n A ∈ U) {w : ZFSet.{u}}
      (hw : ZFSet.pair n w ∈ S) : w ∈ A := by
    obtain ⟨-, n', -, A', -, he, h⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact (h w (ZFSet.pair_mem_prod.mp (hS.sub hw)).2).mpr hw
  obtain ⟨σ, hσ, hσU⟩ := exists_code _ hH (boundedBy_mem hγ.mem) hU ZFSet.sep_subset
  have hσN : σ ∈ N := ((mem_codes _ (boundedBy_mem hγ.mem)).mp hσ).1
  let Δ := tableBy N γ σ
  have hΔ : Table N cw Y Δ := isTable_tableBy hγ hσN
  have hΔN := hΔ.mem
  have hdec {q r : ZFSet.{u}} (hq : q ∈ H) (h : ZFSet.pair q r ∈ Δ) : r ∈ U := by
    obtain ⟨-, -, p, hp, hqp, h⟩ := pair_mem_tableBy.mp h
    exact hσU ▸ (bit _ hH.one_mem (boundedBy_mem hγ.mem) hσ).mpr ⟨p, hH.upward hq hp hqp, h⟩
  have hdec' {r : ZFSet.{u}} (hr : r ∈ U) : ∃ q ∈ H, ZFSet.pair q r ∈ Δ := by
    obtain ⟨p, hp, h⟩ := (bit _ hH.one_mem (boundedBy_mem hγ.mem) hσ).mp (hσU ▸ hr)
    exact ⟨p, hp, pair_mem_tableBy.mpr ⟨hH.subset hp, (ZFSet.mem_sep.mp hr).1, p, hH.subset hp,
      .refl (hH.subset hp), h⟩⟩
  -- some condition in the filter forces all rows to be decided
  have hmP : millerP N ∈ N := millerP_mem
  obtain ⟨T₀, hT₀, hdT⟩ : ∃ T ∈ H, Decides N Δ T := by
    let Q (p : ZFSet.{u}) := ∃ n ∈ ZFSet.omega, ∀ q ∈ millerP N, (millerPoset N).Le q p →
      ∀ A ∈ Y, ZFSet.pair q (ZFSet.pair n A) ∉ Δ
    have hQ : Definable1 N Q := by
      have : Definable1 N fun p ↦ ∃ n ∈ ZFSet.omega, ∀ q ∈ millerP N, (millerPoset N).Le q p →
          ∀ A ∈ Y, ZFSet.pair q (ZFSet.pair n A) ∉ Δ := by
        zfdef [definable_le (millerPoset N)]
      exact this
    have hR : Definable1 N fun T ↦ ∀ p ∈ millerP N, (millerPoset N).Le p T → ¬ Q p := by
      zfdef [definable_le (millerPoset N), hQ]
    obtain ⟨T, hT, h, -⟩ := hH.meets_definable_denseBelow hH.one_mem
      (Q := fun T ↦ Q T ∨ ∀ p ∈ millerP N, (millerPoset N).Le p T → ¬ Q p) (hQ.or hR) (by
      intro T hT _
      by_cases h : ∃ p ∈ millerP N, (millerPoset N).Le p T ∧ Q p
      · obtain ⟨p, hp, hpT, hpQ⟩ := h
        exact ⟨p, hp, hpT, .inl hpQ⟩
      · exact ⟨T, hT, .refl hT, .inr fun p hp hpT hpQ ↦ h ⟨p, hp, hpT, hpQ⟩⟩)
    rcases h with ⟨n, hn, h⟩ | h
    · obtain ⟨p, hp, hpr⟩ := hdec' (hUr n hn)
      obtain ⟨q, hq, hqT, hqp⟩ := hH.directed hT hp
      exact (h q (hH.subset hq) hqT _ (hΔ.sub _ _ _ hpr).2 (hΔ.mono _ _ _ hqp hpr)).elim
    · refine ⟨T, hT, fun n hn p hp ↦ ?_⟩
      by_contra hno
      exact h p hp.mem_left hp ⟨n, hn, fun q _ hqp A _ hq ↦ hno ⟨q, hqp, A, hq⟩⟩
  -- some condition in the filter controls all nodes
  have hFS : finSeqs ZFSet.omega.{u} ∈ N := finSeqs_mem_of_mem omega_mem
  obtain ⟨T, hT, hgood, -⟩ := hH.meets_definable_denseBelow
    (Q := fun T ↦ ∀ s ∈ finSeqs ZFSet.omega, Good N Y Δ s T) hT₀
    (DefinablePred.ball_const trans hFS hΔ.definable_good) (fun T _ hTT ↦ by
      obtain ⟨S, hS, h⟩ := hΔ.exists_good (millerPoset_le_iff.mp hTT).1 (hdT.mono hTT)
      exact ⟨S, hS.mem_left, hS, h⟩)
  have hTm := mem_millerP.mp (hH.subset hT)
  obtain ⟨B, hB, hBf, m, hm, hmf, hBm⟩ := hΔ.select hTm.1 hgood
  refine hpred x T hT B hB hBf (fun s hs ↦ (hBm s hs).1) m hm hmf fun s hs _ k hk i hi hg hki ↦ ?_
  have hsF := hTm.2.1 hs
  have hvF := snoc_mem_finSeqs hsF hi
  have hv := miller_prefix_mem hH hT hvF hg
  have hmf' := (mem_omegaFunsIn.mp (apply_mem_codomain hmf hsF)).2
  obtain ⟨hki, c, hc, A, -, hcA, hsub, hAB⟩ := (hBm s hsF).2 i hi k hk _ hv rfl
    ⟨_, hki, pair_apply_mem (isFunction_of_isFunc hmf') ((dom_eq_of_isFunc hmf').symm ▸ hk)⟩
  have hcH : c ∈ H := hH.upward (subtree_mem hH hT hvF hg) hc (millerPoset_le_iff.mpr
    ⟨hTm.subtree hv, mem_millerP.mp hc, fun w hw ↦
      hsub w (ZFSet.mem_sep.mp hw).1 (ZFSet.mem_sep.mp hw).2⟩)
  obtain ⟨w, hwS, hwx⟩ := hx _ (finSeqs_dom_mem_omega hsF)
  have hgi : apply (val H (millerRealName N)) (dom s) = i :=
    apply_eq_of_mem (isFunction_of_isFunc (isFunc_millerReal hH)) (hg (mem_snoc.mpr (.inl rfl)))
  obtain ⟨y, hy, hyw⟩ := hAB w (hUe (hdec hcH hcA) hwS)
  exact ⟨y, hy, fun j hj ↦ (hwx j (hgi.symm ▸ hki hj)).trans (hyw j hj)⟩

end TopologyByExample.Forcing.MillerSlalom
