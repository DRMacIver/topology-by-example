/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.Keep
public import TopologyByExample.Forcing.JointProfiles.StrongPPointInternal
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Layer015
import all TopologyByExample.Forcing.Bridge.MillerPrinciplesSyntax
import all TopologyByExample.Forcing.Bridge.AgreementInSyntax
import all TopologyByExample.Forcing.SouslinFree.Countable.Family
import all TopologyByExample.Forcing.JointProfiles.StrongPPointInternal

/-!
# Forcings which add no reals and strong P-points

Suppose that a poset adds no reals and preserves `ω₁`. A strong P-point of the extension is
decided by a condition if the poset has at most `ℵ₁` elements. Then it is a strong P-point of the
ground model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- A strong P-point of an extension with the same reals which belongs to the smaller model is a
strong P-point there. -/
theorem IsStrongPPointIn.down {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]
    (h : SameReals M N) {U : ZFSet.{u}} (hU : U ∈ M) (hN : IsStrongPPointIn N U) :
    IsStrongPPointIn M U := by
  have hup {C : ZFSet.{u}} (hc : HasInjectionIn M C (aleph1In M)) :
      HasInjectionIn N C (aleph1In N) := by
    obtain ⟨e, he, hi⟩ := hc
    exact h.aleph1.symm ▸ ⟨e, h.subset he, hi⟩
  obtain ⟨hP, hs⟩ := hN
  have hs' : ∀ C ∈ M, C ⊆ U → HasInjectionIn M C (aleph1In M) →
      ∃ Y ∈ U, ∀ A ∈ C, AlmostSubset Y A := fun C hC hCU hc ↦ hs C (h.subset hC) hCU (hup hc)
  refine ⟨⟨hU, hP.infinite, fun A B hA hB ↦ hP.upward hA (h.subset hB), hP.inter,
    fun A hA ↦ hP.dichotomy (h.subset hA), fun C hC hCU hc ↦ hs' C hC hCU ?_⟩, hs'⟩
  exact hasInjectionIn_trans hC omega_mem aleph1In_mem hc
    (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)

/-- A P-point contains with a set all subsets of `ω` in the model which almost contain it. -/
theorem IsPPointIn.mono_almost {M : Set ZFSet.{u}} [TransitiveModel M] {U A B : ZFSet.{u}}
    (hU : IsPPointIn M U) (hA : A ∈ U) (hB : B ∈ M) (hBω : B ⊆ ZFSet.omega)
    (hAB : AlmostSubset A B) : B ∈ U := by
  refine (hU.dichotomy hB hBω).resolve_right fun h ↦ ?_
  obtain ⟨n, hn, hnB⟩ := hAB
  obtain ⟨k, hk, hnk⟩ := (hU.infinite (hU.inter hA h)).2 n hn
  obtain ⟨hkA, hk⟩ := ZFSet.mem_inter.mp hk
  exact (ZFSet.mem_sdiff.mp hk).2 (hnB k hkA hnk)

namespace StrongPPoint

/-- A name for a strong P-point, with the table `F` of the conditions forcing a set of naturals of
the ground model into it. -/
structure Named (M : CTM.{u}) (P : ForcingPoset M.carrier) (τ F p : ZFSet.{u}) : Prop where
  table : F ∈ M.carrier
  sub : ∀ ⦃q B⦄, ZFSet.pair q B ∈ F → q ∈ P.P ∧ B ∈ powersetIn M.carrier ZFSet.omega
  iff : ∀ ⦃q B⦄, q ∈ P.P → B ∈ powersetIn M.carrier ZFSet.omega →
    (ZFSet.pair q B ∈ F ↔ ∀ K, IsGeneric P K → q ∈ K → B ∈ val K τ)
  truth : ∀ ⦃K⦄, IsGeneric P K → ∀ B ∈ powersetIn M.carrier ZFSet.omega,
    (B ∈ val K τ ↔ ∃ q ∈ K, ZFSet.pair q B ∈ F)
  cond : p ∈ P.P
  strong : ∀ ⦃K⦄ (hK : IsGeneric P K), p ∈ K → IsStrongPPointIn (M.extend P hK).carrier (val K τ)

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}

/-- A strong P-point of a generic extension with the same `ω₁` has a name as above. -/
theorem exists_named (h1 : ∀ K (hK : IsGeneric P K),
    aleph1In (M.extend P hK).carrier = aleph1In M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric P G) {U : ZFSet.{u}} (hU : IsStrongPPointIn (M.extend P hG).carrier U) :
    ∃ τ F, ∃ p ∈ G, val G τ = U ∧ Named M P τ F p := by
  obtain ⟨τ, hτ, hn, rfl⟩ := hU.1.mem
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have ha : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hP := powersetIn_mem hω
  let ρ : ℕ → ZFSet.{u} := fun
    | 0 => check P.one ZFSet.omega
    | 1 => check P.one (aleph1In M.carrier)
    | _ => τ
  obtain ⟨p, hpG, hp⟩ := RowHitting.exists_forces hG
    (NoStrongPPointIn.strong_def 0 1 2) (ρ := ρ)
    (fun | 0 => check_mem P.one_mem hω | 1 => check_mem P.one_mem ha | _ + 2 => hτ)
    (fun | 0 => isName_check P.one_mem_P _ | 1 => isName_check P.one_mem_P _ | _ + 2 => hn) (by
      change NoStrongPPointIn.Strong _ (val G (check P.one ZFSet.omega))
        (val G (check P.one (aleph1In M.carrier))) (val G τ)
      rw [val_check hG.one_mem, val_check hG.one_mem, ← h1 G hG]
      exact (NoStrongPPointIn.strong_iff hU.1.mem).mpr hU)
  let R (q B : ZFSet.{u}) := ForcesMem P q (check P.one B) τ
  have hR : Definable2 M.carrier R := by
    have hd : DefinablePred M.carrier (fun ρ ↦ ∃ σ ∈ M.carrier, σ = check P.one (ρ 1) ∧
        ForcesMem P (ρ 0) σ τ) :=
      DefinablePred.ex (((definable2_check P.one_mem).reindex (fun | 0 => 2 | _ => 0)).and
        (((definable3_forcesMem P).reindex (fun | 0 => 2 | 1 => 1 | _ => 0)).spec hτ))
    refine hd.of_iff fun ρ hρ ↦ ⟨?_, fun h ↦ ⟨_, check_mem P.one_mem (hρ 1), rfl, h⟩⟩
    rintro ⟨_, _, rfl, h⟩
    exact h
  have hF {q B : ZFSet.{u}} : ZFSet.pair q B ∈ ZFSet.pairSep R P.P
      (powersetIn M.carrier ZFSet.omega) ↔
        q ∈ P.P ∧ B ∈ powersetIn M.carrier ZFSet.omega ∧ R q B := by
    rw [ZFSet.mem_pairSep]
    refine ⟨?_, fun ⟨hn, hi, hr⟩ ↦ ⟨q, hn, B, hi, rfl, hr⟩⟩
    rintro ⟨x, hx, y, hy, heq, hr⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    exact ⟨hx, hy, hr⟩
  refine ⟨τ, ZFSet.pairSep R P.P (powersetIn M.carrier ZFSet.omega), p, hpG, rfl,
    pairSep_mem hR P.P_mem hP, fun q B h ↦ ⟨(hF.mp h).1, (hF.mp h).2.1⟩, fun q B hq hB ↦ ?_,
    fun K hK B hB ↦ ?_, hG.subset hpG, fun K hK hpK ↦ ?_⟩
  · rw [hF, and_iff_right hq, and_iff_right hB]
    refine (forcesMem_iff_forall_generic M P hq (check_mem P.one_mem (trans hP hB)) hτ
      (isName_check P.one_mem_P _) hn).trans ?_
    refine forall_congr' fun K ↦ forall_congr' fun hK ↦ imp_congr_right fun _ ↦ ?_
    rw [val_check hK.one_mem]
  · have ht := truth_mem hK (check_mem P.one_mem (trans hP hB)) hτ (isName_check P.one_mem_P B) hn
    rw [val_check hK.one_mem] at ht
    refine ht.trans (exists_congr fun q ↦ and_congr_right fun hq ↦ ?_)
    exact ⟨fun h ↦ hF.mpr ⟨hK.subset hq, hB, h⟩, fun h ↦ (hF.mp h).2.2⟩
  · have h := hp K hK hpK
    change NoStrongPPointIn.Strong _ (val K (check P.one ZFSet.omega))
      (val K (check P.one (aleph1In M.carrier))) (val K τ) at h
    rw [val_check hK.one_mem, val_check hK.one_mem, ← h1 K hK] at h
    have hm : val K τ ∈ (M.extend P hK).carrier := ⟨τ, hτ, hn, rfl⟩
    exact (NoStrongPPointIn.strong_iff hm).mp h

/-- The sets of naturals forced into the ultrafilter by one condition. -/
noncomputable def part (F q : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun B ↦ ZFSet.pair q B ∈ F) (ran F)

theorem mem_part {F q B : ZFSet.{u}} : B ∈ part F q ↔ ZFSet.pair q B ∈ F := by
  rw [part, ZFSet.mem_sep]
  exact ⟨And.right, fun h ↦ ⟨mem_ran.mpr ⟨q, h⟩, h⟩⟩

namespace Named

variable {τ F p q r B : ZFSet.{u}} (h : Named M P τ F p)

include h

theorem mono (hB : ZFSet.pair q B ∈ F) (hr : P.Le r q) : ZFSet.pair r B ∈ F := by
  obtain ⟨hq, hB'⟩ := h.sub hB
  exact (h.iff hr.mem_left hB').mpr fun K hK hrK ↦
    (h.iff hq hB').mp hB K hK (hK.upward hrK hq hr)

theorem part_mem (hq : q ∈ P.P) : part F q ∈ M.carrier :=
  sep_mem_of_definable (((Delta0Pred.pair_mem_const trans nonempty h.table 0 1).toDefinable.spec
    (trans P.P_mem hq)).of_iff fun _ _ ↦ by simp only [envCons_zero, envCons_succ])
    (ran_mem h.table)

/-- A condition which decides the whole ultrafilter gives a strong P-point of the ground model. -/
theorem of_decided (hs : ∀ K (hK : IsGeneric P K), SameReals M.carrier (M.extend P hK).carrier)
    (hq : P.Le q p)
    (hd : ∀ B ∈ powersetIn M.carrier ZFSet.omega, ZFSet.pair q B ∈ F ∨
      ZFSet.pair q (ZFSet.omega \ B) ∈ F)
    (hP : ∀ K (hK : IsGeneric P K), powersetIn (M.extend P hK).carrier ZFSet.omega =
      powersetIn M.carrier ZFSet.omega) : IsStrongPPointIn M.carrier (part F q) := by
  obtain ⟨K, hK, hqK⟩ := exists_generic M P hq.mem_left
  have hU := h.strong hK (hK.upward hqK h.cond hq)
  have he : val K τ = part F q := by
    ext B
    rw [mem_part]
    refine ⟨fun hB ↦ ?_, fun hB ↦ (h.iff hq.mem_left (h.sub hB).2).mp hB K hK hqK⟩
    have hBP : B ∈ powersetIn M.carrier ZFSet.omega :=
      hP K hK ▸ (mem_powersetIn omega_mem).mpr ⟨hU.1.mem_model hB, hU.1.subset hB⟩
    refine (hd B hBP).resolve_right fun h' ↦ ?_
    have := (h.iff hq.mem_left (h.sub h').2).mp h' K hK hqK
    obtain ⟨n, hn, hn'⟩ := hU.1.inter_nonempty hB this
    exact (ZFSet.mem_sdiff.mp hn').2 hn
  exact IsStrongPPointIn.down (hs K hK) (h.part_mem hq.mem_left) (he ▸ hU)

end Named

end StrongPPoint

open StrongPPoint in
/-- A poset with at most `ℵ₁` elements which adds no reals and preserves `ω₁` adds no strong
P-point to a model without one. -/
theorem NoStrongPPointIn.extend_small {M : CTM.{u}} {P : ForcingPoset M.carrier}
    (hM : NoStrongPPointIn M.carrier)
    (hs : ∀ K (hK : IsGeneric P K), SameReals M.carrier (M.extend P hK).carrier)
    (hω : ∀ K (hK : IsGeneric P K), powersetIn (M.extend P hK).carrier ZFSet.omega =
      powersetIn M.carrier ZFSet.omega)
    (hP : HasInjectionIn M.carrier P.P (aleph1In M.carrier)) {G : Set ZFSet.{u}}
    (hG : IsGeneric P G) : NoStrongPPointIn (M.extend P hG).carrier := by
  intro U hU
  obtain ⟨τ, F, p, hp, rfl, h⟩ := exists_named (fun K hK ↦ (hs K hK).aleph1) hG hU
  let N := (M.extend P hG).carrier
  have hMN : M.carrier ⊆ N := subset_genericExtension P hG.one_mem
  have hUP : val G τ ⊆ powersetIn M.carrier ZFSet.omega := fun B hB ↦
    hω G hG ▸ (mem_powersetIn omega_mem).mpr ⟨hU.1.mem_model hB, hU.1.subset hB⟩
  -- Some condition forces all members of the ultrafilter.
  obtain ⟨q, hqG, hqp, hq⟩ : ∃ q ∈ G, P.Le q p ∧ ∀ B ∈ val G τ, ZFSet.pair q B ∈ F := by
    by_contra! hno
    let g₀ := val G (gDot P.P P.one)
    have hg₀ : g₀ ∈ N := ⟨_, gDot_mem P, isName_gDot P.one_mem_P, rfl⟩
    let I := ZFSet.sep (fun q ↦ ZFSet.pair q p ∈ P.le) g₀
    have hI : I ∈ N := sep_mem_of_definable (((Delta0Pred.pair_mem_const trans nonempty
      (hMN P.le_mem) 1 0).toDefinable.spec (hMN (trans P.P_mem h.cond))).of_iff
        fun _ _ ↦ by simp only [envCons_zero, envCons_succ]) hg₀
    have hIm {q : ZFSet.{u}} : q ∈ I ↔ q ∈ G ∧ P.Le q p := by
      refine ZFSet.mem_sep.trans (and_congr_left fun _ ↦ ?_)
      rw [show g₀ = _ from val_gDot hG.toIsFilter, mem_genericSet hG.subset]
    have hIP : I ⊆ P.P := fun q hq ↦ hG.subset (hIm.mp hq).1
    have hQ : Definable2 N (fun q B ↦ ZFSet.pair q B ∉ F) :=
      (Delta0Pred.pair_mem_const trans nonempty (hMN h.table) 0 1).toDefinable.not
    obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable hI hU.1.mem hQ fun q hq ↦
      hno q (hIm.mp hq).1 (hIm.mp hq).2
    have hpair {q} (hq : q ∈ I) := pair_apply_mem (isFunction_of_isFunc hgf)
      ((dom_eq_of_isFunc hgf).symm ▸ hq)
    obtain ⟨Y, hY, hYC⟩ := hU.2 (ran g) (ran_mem hg) (fun B hB ↦ by
      obtain ⟨q, hq⟩ := mem_ran.mp hB
      exact (ZFSet.pair_mem_prod.mp (hgf.1 hq)).2) (by
      have h1 : aleph1In N = aleph1In M.carrier := (hs G hG).aleph1
      have hsurj : HasSurjectionIn N I (ran g) := by
        refine ⟨g, hg, ⟨fun z hz ↦ ?_, hgf.2⟩, fun y hy ↦ ?_⟩
        · obtain ⟨x, hx, y, -, rfl⟩ := ZFSet.mem_prod.mp (hgf.1 hz)
          exact ZFSet.pair_mem_prod.mpr ⟨hx, mem_ran.mpr ⟨x, hz⟩⟩
        · obtain ⟨x, h⟩ := mem_ran.mp hy
          exact ⟨x, (ZFSet.pair_mem_prod.mp (hgf.1 h)).1, h⟩
      obtain ⟨e, he, hi⟩ := hP
      refine hasInjectionIn_trans (ran_mem hg) hI aleph1In_mem
        (hasInjectionIn_of_hasSurjectionIn (ran_mem hg) hI hsurj) ?_
      exact hasInjectionIn_trans hI (hMN P.P_mem) aleph1In_mem (hasInjectionIn_of_subset hI hIP)
        (h1 ▸ ⟨e, hMN he, hi⟩))
    obtain ⟨r, hrG, hr⟩ := (h.truth hG Y (hUP hY)).mp hY
    obtain ⟨q, hqG, hqr, hqp⟩ := hG.directed hrG hp
    have hqI := hIm.mpr ⟨hqG, hqp⟩
    refine hgs q hqI ((h.iff hqp.mem_left (hUP (apply_mem_codomain hgf hqI))).mpr fun K hK hqK ↦ ?_)
    have hUK := h.strong hK (hK.upward hqK h.cond hqp)
    have hBM := (mem_powersetIn omega_mem).mp (hUP (apply_mem_codomain hgf hqI))
    exact hUK.1.mono_almost ((h.iff hqp.mem_left (hUP hY)).mp (h.mono hr hqr) K hK hqK)
      (subset_genericExtension P hK.one_mem hBM.1) hBM.2 (hYC _ (mem_ran.mpr ⟨q, hpair hqI⟩))
  refine hM _ (h.of_decided hs hqp (fun B hB ↦ ?_) hω)
  have hB' := (mem_powersetIn omega_mem).mp hB
  exact (hU.1.dichotomy (hMN hB'.1) hB'.2).imp (hq _) (hq _)

/-- Forcing with a Souslin tree adds no strong P-point to a model without one. -/
theorem NoStrongPPointIn.souslinTree {M : CTM.{u}} (hM : NoStrongPPointIn M.carrier)
    {S : ZFSet.{u}} (hS : S ∈ M.carrier) (hT : IsBinarySouslinTreeIn M.carrier S)
    {G : Set ZFSet.{u}} (hG : IsGeneric (b3SouslinTreePoset S hS hT) G) :
    NoStrongPPointIn (M.extend _ hG).carrier :=
  hM.extend_small (fun _ hK ↦ sameReals_souslinTree M hS hT hK)
    (fun _ hK ↦ souslinTree_powersetIn_omega_eq M hS hT hK) (souslinTree_empty_and_inj hS hT).2 hG

end TopologyByExample.Forcing
