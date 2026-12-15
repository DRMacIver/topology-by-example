/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.LargePowerSingularBad
public import TopologyByExample.Forcing.Examples.LargePowerSingularCohen
public import TopologyByExample.Forcing.Examples.LargePowerSingularDecode
public import TopologyByExample.Forcing.Examples.LargePowerSingularSelect
public import TopologyByExample.Forcing.Examples.LargePowerSingularSplit
import TopologyByExample.Forcing.Examples.ModelProfiles
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Richness with Cohen labels after countably closed forcing

In the ground model take all possible tuples forced to appear with a
Cohen label below one condition forcing badness. Code each witness by a
condition in a larger countably closed Cohen order. Compatible codes give
a simultaneous split, so codes for distinct tuples are incompatible. The
chain condition bounds the whole ground set of possible tuples.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

open ZFSet (pair prod omega)

variable {V : Set ZFSet.{u}} [TransitiveModel V]

private def Witness (D : ForcingPoset V) (p₀ τ x q p : ZFSet.{u}) : Prop :=
  D.Le p p₀ ∧ ForcesMem D p (check D.one (pair x q)) τ

private theorem witness_def (D : ForcingPoset V) {p₀ τ : ZFSet.{u}}
    (hp : p₀ ∈ D.P) (hτ : τ ∈ V) (x q p : ℕ) :
    DefinablePred V (fun ρ ↦ Witness D p₀ τ (ρ x) (ρ q) (ρ p)) := by
  have ht := TransitiveModel.trans (M := V)
  have hn := TransitiveModel.nonempty (M := V)
  have hl : DefinablePred V (fun ρ ↦ D.Le (ρ p) p₀) :=
    ((Delta0Pred.pair_mem_const ht hn D.le_mem (p+1) 0).spec (ht D.P_mem hp)).toDefinable
  have hx : DefinablePred V (fun ρ ↦ ∃ z ∈ V, z = pair (ρ x) (ρ q) ∧
      ForcesMem D (ρ p) (check D.one z) τ) :=
    DefinablePred.ex ((Delta0Pred.isPair ht hn (x+1) (q+1) 0).toDefinable.and
      ((labelled_definable D hτ).reindex (fun | 0 => p+1 | _ => 0)))
  refine hl.and (hx.of_iff fun ρ hρ ↦ ?_)
  exact ⟨fun ⟨_, _, he, hf⟩ ↦ he ▸ hf,
    fun hf ↦ ⟨_, TransitiveModel.pair_mem (hρ x) (hρ q), rfl, hf⟩⟩

/-- Arbitrarily many branches and any set of Cohen labels are allowed. -/
theorem richWith_generic (M : CTM.{u}) (hch : CHIn M.carrier)
    {A K C : ZFSet.{u}} (ha : A ∈ M.carrier) (hk : K ∈ M.carrier)
    (hc : C ∈ M.carrier)
    (hcof : ∀ N ∈ omega, ∀ β ∈ aleph1In M.carrier,
      ∃ γ ∈ aleph1In M.carrier, β ∈ γ ∧ pair γ N ∈ C)
    {G : Set ZFSet.{u}} (hg : IsGeneric (addOmega1Poset M.carrier A ha) G) :
    let D := addOmega1Poset M.carrier A ha
    let Q := cohenPoset M.carrier K hk
    let H := aleph1In M.carrier
    RichWith (M.extend D hg).carrier A H (val G (bitsName D (prod A H))) C Q.P Q.le := by
  intro D Q H n hn N hN S hs hsub hbad
  let E := (M.extend D hg).carrier
  have hME : M.carrier ⊆ E := subset_genericExtension D hg.one_mem
  have ht := TransitiveModel.trans (M := M.carrier)
  have hnm := ht TransitiveModel.omega_mem hn
  have hNm := ht TransitiveModel.omega_mem hN
  have hsE := hs
  obtain ⟨τ, hτ, hname, rfl⟩ := hs
  obtain ⟨p₀, hp₀, hforce⟩ := force_bad M D hg aleph1In_mem
    (bitsName_mem D (TransitiveModel.prod_mem ha aleph1In_mem))
    (isName_bitsName D _) hc Q.P_mem Q.le_mem hNm hnm hτ hname hbad
  have hpD : p₀ ∈ D.P := hg.subset hp₀
  let U := TransitiveModel.funsIn M.carrier n A
  have hu : U ∈ M.carrier := TransitiveModel.funsIn_mem hnm ha
  let X := ZFSet.sep (fun x ↦ ∃ q ∈ Q.P, ∃ p ∈ D.P, Witness D p₀ τ x q p) U
  have hdef : Definable1 M.carrier (fun x ↦ ∃ q ∈ Q.P, ∃ p ∈ D.P, Witness D p₀ τ x q p) :=
    DefinablePred.bex_const ht Q.P_mem (DefinablePred.bex_const ht D.P_mem
      (witness_def D hpD hτ 2 1 0))
  have hX : X ∈ M.carrier := TransitiveModel.sep_mem_of_definable hdef hu
  let R (x d : ZFSet.{u}) := ∃ q ∈ Q.P, ∃ p ∈ D.P, Witness D p₀ τ x q p ∧
    ∃ W ∈ M.carrier, Records A W x p q d
  have hr : Definable2 M.carrier R :=
    DefinablePred.bex_const ht Q.P_mem (DefinablePred.bex_const ht D.P_mem
      ((witness_def D hpD hτ 2 1 0).and (DefinablePred.ex (records_def ha 0 3 1 2 4))))
  let F := addOmega1Poset M.carrier _ (labels_mem (ambient_mem ha hk))
  have hcode : ∀ x ∈ X, ∃ d ∈ F.P, R x d := by
    intro x hx
    obtain ⟨hxu, q, hq, p, hp, hw⟩ := ZFSet.mem_sep.mp hx
    obtain ⟨d, hd, hrec⟩ := exists_records ha hk hn hxu hp hq
    exact ⟨d, hd, q, hq, p, hp, hw, hrec⟩
  have hread {x q p : ZFSet.{u}} (hx : x ∈ U) (hq : q ∈ Q.P)
      (hw : Witness D p₀ τ x q p) {J : Set ZFSet.{u}} (hj : IsGeneric D J) (hp : p ∈ J) :
      pair x q ∈ val J τ := by
    have hm := TransitiveModel.pair_mem (ht hu hx) (ht Q.P_mem hq)
    have h := (truth_mem hj (check_mem D.one_mem hm) hτ (isName_check D.one_mem_P _)
      hname).mpr ⟨_, hp, hw.2⟩
    rwa [val_check hj.one_mem] at h
  have hbound : HasInjectionIn M.carrier X H := by
    refine bound_by_cc F (addOmega1Poset_aleph2_cc_of_ch hch _) hX hr hcode ?_
    rintro x hx y hy d _ e _ ⟨q, hq, p, hp, hw, W, _, hd⟩
      ⟨q', hq', p', hp', hw', W', _, he⟩ hcomp
    have hxu : x ∈ U := (ZFSet.mem_sep.mp hx).1
    have hyu : y ∈ U := (ZFSet.mem_sep.mp hy).1
    obtain ⟨hal, hag⟩ := aligned_of_compat ha hk (labels_mem (ambient_mem ha hk))
      ((TransitiveModel.mem_funsIn hnm ha).mp hxu).2
      ((TransitiveModel.mem_funsIn hnm ha).mp hyu).2 hp hp' hq hq' hd he hcomp
    obtain ⟨r, hr, hrp, hrp', hm⟩ := split_aligned ha (hcof N hN) hn hxu hyu hp hp' hal
    obtain ⟨J, hj, hrj⟩ := exists_generic M D hr
    have hpj := hj.upward hrj hp hrp
    have hpj' := hj.upward hrj hp' hrp'
    exact hforce J hj (hj.upward hpj hpD hw.1) x q hq (hread hxu hq hw hj hpj)
      y q' hq' (hread hyu hq' hw' hj hpj') (cohenPoset_union_compat hk hq hq' hag)
      (hm J hj hrj)
  refine hasInjectionIn_trans (dom_mem hsE) (hME hX) (hME aleph1In_mem)
    (hasInjectionIn_of_subset (dom_mem hsE) ?_) (hbound.in_larger_model hME)
  intro x hx
  obtain ⟨q, hq⟩ := mem_dom.mp hx
  obtain ⟨hxE, hqQ⟩ := ZFSet.pair_mem_prod.mp (hsub hq)
  obtain ⟨hxe, hfun⟩ := (TransitiveModel.mem_funsIn (hME hnm) (hME ha)).mp hxE
  have hxm := tuple_ground hn ha hxe hfun
  have hpair := TransitiveModel.pair_mem hxm (ht Q.P_mem hqQ)
  have hv : val G (check D.one (pair x q)) ∈ val G τ := by rwa [val_check hg.one_mem]
  obtain ⟨s, hsg, hf⟩ := (truth_mem hg (check_mem D.one_mem hpair) hτ
    (isName_check D.one_mem_P _) hname).mp hv
  obtain ⟨p, hp, hps, hp₀'⟩ := hg.compat hsg hp₀
  exact ZFSet.mem_sep.mpr ⟨(TransitiveModel.mem_funsIn hnm ha).mpr ⟨hxm, hfun⟩,
    q, hqQ, p, hp, hp₀', hf.mono hps⟩

assert_standard_axioms richWith_generic

end TopologyByExample.Forcing.Singular
