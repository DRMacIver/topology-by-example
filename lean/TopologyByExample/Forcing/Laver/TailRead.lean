/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Laver.TailSuccess
public import TopologyByExample.Forcing.Laver.ExtractTable

/-!
# Reading a bounded slalom in an initial extension

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TailLocalization

attribute [local instance] laverTreeIteration

variable (N : CTM.{u}) {δ : ZFSet.{u}}
  (hδ : δ ∈ insert (aleph2In N.carrier) (aleph2In N.carrier))
  {G : Set ZFSet.{u}} {σ τ q w : ZFSet.{u}}

private def Table (σ τ q w n s A : ZFSet.{u}) : Prop :=
  (csIterPoset N (laverIterSpec N) hδ).Le s (restrict q δ) ∧
    ∃ b ∈ ZFSet.omega, ZFSet.pair n b ∈ w ∧
      ListAt N hδ σ τ n b s (csIterConcat s δ q) A

private theorem table_def (hq : q ∈ N.carrier) (hw : w ∈ N.carrier)
    (hL : DefinablePred N.carrier (fun ρ =>
      ListAt N hδ σ τ (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4))) :
    Definable3 N.carrier (Table N hδ σ τ q w) := by
  let S := laverIterSpec N
  let Q := csIterPoset N S hδ
  have ht := N.model.trans
  have hn := TransitiveModel.nonempty (M := N.carrier)
  have hδM := csIter_mem_M S hδ
  have hω : ZFSet.omega ∈ N.carrier := TransitiveModel.omega_mem
  have hprefix := ((Q.delta0_le 2 0).spec (restrict_mem hq hδM)).toDefinable
  have hlist := hL.reindex (fun | 0 => 4 | 1 => 1 | 2 => 5 | 3 => 0 | _ => 6)
  have h := ((DefinablePred.bex_const ht hω
    ((Delta0Pred.pair_mem_const ht hn hw 3 0).toDefinable.and
      (DefinablePred.ex ((TreeIterPrefix.concat_formula 5 2 3 0).toPureFormula.toDefinablePred.and
        hlist)))).spec hδM).spec hq
  refine (hprefix.and h).of_iff fun ρ hρ => ?_
  simp only [Function.comp_apply, envCons_zero, envCons_succ, Table]
  refine and_congr_right fun _ => ?_
  constructor
  · rintro ⟨b, hb, hbw, _, _, rfl, he⟩
    exact ⟨b, hb, hbw, he⟩
  · rintro ⟨b, hb, hbw, he⟩
    exact ⟨b, hb, hbw, _, csIterConcat_mem_M (hρ 1) hδM hq, rfl, he⟩

private theorem not_silent (hG : IsGeneric (laverIterPoset N) G)
    (hs : σ ∈ N.carrier) (hsn : IsName (csIterPoset N (laverIterSpec N) hδ).P σ)
    (hf : ZFSet.IsFunc ZFSet.omega ZFSet.omega (val (laverStageGeneric N hδ G) σ))
    {n s : ZFSet.{u}} (hn : n ∈ ZFSet.omega) (hsK : s ∈ laverStageGeneric N hδ G) :
    ¬ Silent N hδ σ n s := by
  have hK := laverStageGeneric_isGeneric N hδ hG
  have hval := apply_mem_codomain hf hn
  have hpr := pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hn)
  obtain ⟨t, htK, he⟩ := (value_iff hK hs hsn hn hval).mp hpr
  obtain ⟨r, hr, hrs, hrt⟩ := hK.directed hsK htK
  exact fun h => h ⟨r, hK.subset hr, hrs, _, hval, he.mono hrt⟩

private theorem table_total (hG : IsGeneric (laverIterPoset N) G)
    (hs : σ ∈ N.carrier) (hsn : IsName (csIterPoset N (laverIterSpec N) hδ).P σ)
    (hf : ZFSet.IsFunc ZFSet.omega ZFSet.omega (val (laverStageGeneric N hδ G) σ))
    (hq : q ∈ G) (hw : w ∈ omegaFunsIn N.carrier)
    (hd : ∀ n ∈ ZFSet.omega, TreePrefixDense N hδ (Success N hδ σ τ) n (apply w n) q)
    (hD : Definable3 N.carrier (Success N hδ σ τ)) (n) (hn : n ∈ ZFSet.omega) :
    ∃ s ∈ laverStageGeneric N hδ G, ∃ A ∈ TransitiveModel.powersetIn N.carrier ZFSet.omega,
      Table N hδ σ τ q w n s A := by
  let S := laverIterSpec N
  have hβ : aleph2In N.carrier ∈ insert (aleph2In N.carrier) (aleph2In N.carrier) :=
    ZFSet.mem_insert _ _
  have hω : ZFSet.omega ∈ N.carrier := TransitiveModel.omega_mem
  have hwF := (mem_omegaFunsIn.mp hw).2
  have hb := apply_mem_codomain hwF hn
  obtain ⟨s, hsK, hsq, _, hsucc⟩ := (hd n hn).meet hD (N.model.trans hω hn)
    (N.model.trans hω hb) hG hq
  have hres := (csIterConcat_props S hδ hβ (csIter_subset_kappa S hδ)
    hsK.1 (hG.subset hq) hsq).2.1
  unfold Success at hsucc
  rw [hres] at hsucc
  rcases hsucc with hsilent | ⟨A, ha, hlist⟩
  · exact (not_silent N hδ hG hs hsn hf hn hsK hsilent).elim
  have hsub : A ⊆ ZFSet.omega := by
    obtain ⟨m, hm, _, hsm, _⟩ := hlist
    intro a h
    rcases ZFSet.mem_insert_iff.mp (hsm h) with rfl | h'
    · exact hm
    exact isOrdinal_omega.isTransitive.mem_trans h' hm
  exact ⟨s, hsK, A, (TransitiveModel.mem_powersetIn hω).mpr ⟨ha, hsub⟩, hsq,
    _, hb, pair_apply_mem (isFunction_of_isFunc hwF) ((dom_eq_of_isFunc hwF).symm ▸ hn), hlist⟩

/-- Read a slalom in the initial extension from a condition witnessing prefix density
for each coordinate. A name need only be a function in the actual generic extension. -/
theorem read (hG : IsGeneric (laverIterPoset N) G) {σ τ q w : ZFSet.{u}}
    (hs : σ ∈ N.carrier) (ht : τ ∈ N.carrier)
    (hsn : IsName (csIterPoset N (laverIterSpec N) hδ).P σ)
    (htn : IsName (laverIterPoset N).P τ)
    (hf : ZFSet.IsFunc ZFSet.omega ZFSet.omega (val (laverStageGeneric N hδ G) σ))
    (hg : ZFSet.IsFunc ZFSet.omega ZFSet.omega (val G τ))
    (hq : q ∈ G) (hw : w ∈ omegaFunsIn N.carrier)
    (hd : ∀ n ∈ ZFSet.omega, TreePrefixDense N hδ (Success N hδ σ τ) n (apply w n) q) :
    let Nδ := N.extend (csIterPoset N (laverIterSpec N) hδ) (laverStageGeneric_isGeneric N hδ hG)
    let f := val (laverStageGeneric N hδ G) σ
    let g := val G τ
    ∃ A ∈ Nδ.carrier, IsFunction A ∧ dom A = ZFSet.omega ∧
      ∀ n ∈ ZFSet.omega, apply A n ⊆ insert (apply f n) (apply f n) ∧
        HasInjectionIn Nδ.carrier (apply A n) (apply w n) ∧
        (apply g n ⊆ apply f n → apply g n ∈ apply A n) := by
  let Q := csIterPoset N (laverIterSpec N) hδ
  have hK := laverStageGeneric_isGeneric N hδ hG
  have hqM := N.model.trans (laverIterPoset N).P_mem (hG.subset hq)
  have hR := table_def N hδ hqM (mem_omegaFunsIn.mp hw).1 (listAt_def N hδ hs ht)
  obtain ⟨A, hAN, hAF, hdom, hall⟩ := initial_slalom N Q hK hR
    (table_total N hδ hG hs hsn hf hq hw hd (success_def N hδ hs ht))
  refine ⟨A, hAN, hAF, hdom, fun n hn => ?_⟩
  obtain ⟨s, hsK, ha, hsq, b, _, hbw, m, hm, hsv, hsub, ⟨i, hi, hι⟩, hsmall⟩ := hall n hn
  have haM := ((TransitiveModel.mem_powersetIn TransitiveModel.omega_mem).mp ha).1
  have huG := treeIter_concat_mem N hδ hG hq hsK hsq
  have hval := (value_iff hK hs hsn hn hm).mpr ⟨_, hsK, hsv⟩
  have heq := apply_eq_of_mem (isFunction_of_isFunc hf) hval
  have hbeq := apply_eq_of_mem (isFunction_of_isFunc (mem_omegaFunsIn.mp hw).2) hbw
  rw [heq, hbeq]
  exact ⟨hsub, ⟨i, subset_genericExtension Q hK.one_mem hi, hι⟩,
    Small.read hG ht htn hg huG hn hm haM hsub hsmall⟩

end TopologyByExample.Forcing.TailLocalization
