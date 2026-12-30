/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.Axioms.Independence.BoundedLocalization
public import TopologyByExample.Forcing.AutomorphismModels.LocalRows
import TopologyByExample.Forcing.AutomorphismModels.Reaching.SilverCohen
import TopologyByExample.Forcing.AutomorphismModels.Silver.Dense
import TopologyByExample.Forcing.SilverModels.Spec
import TopologyByExample.Forcing.BoundedLocalization.Models
import TopologyByExample.Forcing.Principles.Sentences
import all TopologyByExample.Forcing.Principles.TrivialAutomorphisms
import all TopologyByExample.Forcing.AutomorphismModels.LocallyInduced
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.NontrivialRemainders
import TopologyByExample.OpenProblems.Resolved.Helpers.OcaTrivial

/-!
# Somewhere trivial automorphisms of the remainder in the Silver model

The length ω₂ countable support iteration of Silver forcing over CH gives two properties.
Each lifted automorphism on the subsets of ℕ modulo finite sets is induced on an infinite
part by a relation with finite rows. Bounded localisation gives a nontrivial automorphism.
The first assertion follows by reflection to a stage adding a Silver real, using only
the local part of the library's proof for mixed iterations. The second uses the Laver
property of the iteration.

See Shelah and Steprāns, *Somewhere trivial automorphisms*, Theorem 2.2, for the
consistency result in a different model. For the nontrivial automorphism see their
*Non-trivial automorphisms of P(ℕ)/Fin from variants of small dominating number*.

The coding arguments adapt Forcing.Principles.TrivialAutomorphisms and
Forcing.AutomorphismModels.LocallyInduced by Claude (Anthropic's AI model), written
under the direction of David R. MacIver.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Resolved.TbeOp1261

open Set Solutions.OcaTrivial TrivialGluing Forcing TransitiveModel FilterMiller
open TrivialAutomorphisms (st_mem_pow ofFun)
open Forcing.Silver Forcing.ProperIteration Forcing.ProperPreservation
open Forcing.TrivialInPowerRows

/-- Every lifted automorphism has a local representation by a relation with finite rows. -/
@[expose] public def LocalIn (N : Set ZFSet.{0}) [TransitiveModel N] : Prop :=
  ∀ F ∈ N, ZFSet.IsFunc (powersetIn N ZFSet.omega) (powersetIn N ZFSet.omega) F →
    LiftsAut (powersetIn N ZFSet.omega) ZFSet.omega F →
    ∃ b ∈ powersetIn N ZFSet.omega, (¬ ∃ k ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, k ∈ n → n ∉ b) ∧
    ∃ G ∈ N, G ⊆ ZFSet.prod ZFSet.omega ZFSet.omega ∧
      (∀ m ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, k ∈ n → ZFSet.pair m n ∉ G) ∧
      ∀ x ∈ powersetIn N ZFSet.omega, x ⊆ b → ∀ y ∈ powersetIn N ZFSet.omega,
        ZFSet.pair x y ∈ F → ∃ k ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, k ∈ n →
          ((∃ m ∈ x, ZFSet.pair m n ∈ G) ↔ n ∈ y)

private theorem formula : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ (N : Set ZFSet.{0}) [TransitiveModel N], Satisfies N φ ↔ LocalIn N :=
  HasSentence.of_uniform (by unfold LocalIn LiftsAut; uform_auto)

open TrivialAutomorphisms (finite_iff)

private theorem code {N : Set ZFSet.{0}} [TransitiveModel N] {F : ZFSet.{0}}
    {b : Set ℕ} {H : Set (ℕ × ℕ)}
    (hF : ZFSet.IsFunc (powersetIn N ZFSet.omega) (powersetIn N ZFSet.omega) F)
    (hb : Real N b) (hbi : b.Infinite) (hHN : Real N H)
    (hHf : ∀ l, {j | (l, j) ∈ H}.Finite)
    (hH : ∀ d, Real N d → d ⊆ b → TrivialGluing.image H d =* ofFun F d) :
    ∃ b ∈ powersetIn N ZFSet.omega, (¬ ∃ k ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, k ∈ n → n ∉ b) ∧
    ∃ G ∈ N, G ⊆ ZFSet.prod ZFSet.omega ZFSet.omega ∧
      (∀ m ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, k ∈ n → ZFSet.pair m n ∉ G) ∧
      ∀ x ∈ powersetIn N ZFSet.omega, x ⊆ b → ∀ y ∈ powersetIn N ZFSet.omega,
        ZFSet.pair x y ∈ F → ∃ k ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, k ∈ n →
          ((∃ m ∈ x, ZFSet.pair m n ∈ G) ↔ n ∈ y) := by
  have hG : Definable2 N (fun x y ↦ (de ℕ x, de ℕ y) ∈ H) :=
    Term.mem (.prodMk (.ofDef (.var 0)) (.ofDef (.var 1))) (.const hHN)
  have hGm (m n : ℕ) : ZFSet.pair (zfNat m) (zfNat n) ∈
      ZFSet.pairSep (fun x y ↦ (de ℕ x, de ℕ y) ∈ H) ZFSet.omega.{0} ZFSet.omega ↔ (m, n) ∈ H := by
    have hd (n : ℕ) : de ℕ (zfNat.{0} n) = n := nt_zfNat n
    rw [ZFSet.mem_pairSep]
    constructor
    · rintro ⟨a, -, c, -, h1, h2⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
      simpa only [hd] using h2
    · exact fun h1 ↦ ⟨_, zfNat_mem_omega m, _, zfNat_mem_omega n, rfl, by simpa only [hd] using h1⟩
  refine ⟨_, st_mem_pow hb, ?_, _, pairSep_mem hG omega_mem omega_mem,
    fun p hp ↦ ?_, fun m hm ↦ ?_, fun x hx hxb x' _ hxx ↦ ?_⟩
  · intro h
    apply hbi
    have he (n : ℕ) : zfNat.{0} n ∈ st b ↔ n ∈ b := en_mem_st
    simpa only [he, not_not, ofPred_mem_eq] using TrivialGluing.eventually_iff.mp h
  · obtain ⟨a, ha, c, hc, rfl, -⟩ := ZFSet.mem_pairSep.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hc⟩
  · obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    exact TrivialGluing.eventually_iff.mpr (by simpa only [hGm, not_not] using hHf m)
  · have hx' := (mem_powersetIn omega_mem).mp hx
    refine (finite_iff (A := TrivialGluing.image H (rd ℕ x)) (B := rd ℕ x') fun n ↦
      iff_congr ⟨?_, ?_⟩ Iff.rfl).mpr ?_
    · rintro ⟨m, hm, h1⟩
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp (hx'.2 hm)
      exact ⟨m, hm, (hGm m n).mp h1⟩
    · rintro ⟨m, hm, h1⟩
      exact ⟨_, hm, (hGm m n).mpr h1⟩
    · rw [rd_eq_ofFun hF hx'.2 hxx]
      exact hH _ (real_rd hx'.1) fun n hn ↦ en_mem_st.mp (hxb hn)

/-- Bounded localisation together with the existence of finite-row liftings on
some infinite set for all automorphisms of the subsets of ℕ modulo finite sets. -/
@[expose] public def Hypothesis : Prop := SetTheory.BoundedLocalization ∧ LocalIn Set.univ

/-- Both principles hold in the Silver model. -/
public noncomputable def consistent : ConsistentWithZFC Hypothesis where
  sentence := boundedLocalizationSentence.and formula.choose
  isSentence := by
    change max boundedLocalizationSentence.freeBound formula.choose.freeBound = 0
    have hs : boundedLocalizationSentence.freeBound = 0 := boundedLocalizationConsistent.isSentence
    rw [hs, formula.choose_spec.1, max_self]
  faithful := and_congr boundedLocalizationConsistent.faithful (formula.choose_spec.2 Set.univ)
  model := by
    obtain ⟨M, hCH⟩ := exists_ctm_ch_constructible.{0}
    obtain ⟨G, hG, -⟩ := exists_generic M (last (silverSpec M)) (ForcingPoset.one_mem_P _)
    have hAll : AllPic (silverSpec M) := supplies_silver_isPicIn.stage
    have hLv : AllLaver (silverSpec M) := supplies_silver_hasLaverProperty.stage
    refine ⟨M.extend _ hG, (boundedLocalizationSentence_iff _).mpr
        (hLv.boundedLocalizationIn hAll hCH hG), (formula.choose_spec.2 _).mpr ?_⟩
    let N := (M.extend _ hG).carrier
    have := (M.extend _ hG).model
    intro F hFN hF hL
    have hR : Real N (Set.univ : Set ℕ) := by
      change st (Set.univ : Set ℕ) ∈ N
      rw [show st.{0} (Set.univ : Set ℕ) = ZFSet.omega by ext x; simp [st]]
      exact omega_mem
    obtain ⟨b, -, hb, hbi, g, hg, hgf, hi⟩ := exists_inducedOn_last hAll hCH
      (fun γ hγ K hK ↦ (supplies_silver_rowPreserving.stage γ hγ K hK).keepsEscape)
      hG TrivialGluing.reaching_aleph2 (fun ξ hξ _ _ ↦ supplies_silver.stage ξ hξ _ _)
      hFN hF hL hR Set.infinite_univ
    exact code hF hb hbi hg hgf (fun d hd hdb ↦ by rw [image_eq_img]; exact hi d hd hdb)

private theorem induces (h : LocalIn univ) {Φ : Set ℕ → Set ℕ} (hΦ : LiftedAut Φ) :
    ∃ X : Set (ℕ × ℕ), X.Infinite ∧ PartialInj X ∧
      ∀ c, (∀ l ∈ c, ∃ j, (l, j) ∈ X) → TrivialGluing.image X c =* Φ c := by
  have hF := R.isFunc_graph R Φ
  have hL := Forcing.liftsAut_graph.mpr hΦ
  obtain ⟨b, -, hbi, G, -, -, hgf, hi⟩ := h _ (mem_univ _) hF hL
  let a := rd ℕ b
  let g : Set (ℕ × ℕ) := {p | ZFSet.pair (zfNat p.1) (zfNat p.2) ∈ G}
  have hai : a.Infinite := by
    intro hf
    exact hbi (TrivialGluing.eventually_iff.mpr (by simpa only [not_not] using! hf))
  have hgfin (l : ℕ) : {j | (l, j) ∈ g}.Finite := by
    simpa only [not_not] using! TrivialGluing.eventually_iff.mp (hgf _ (zfNat_mem_omega l))
  have hind (c : Set ℕ) (hc : Real univ c) (hca : c ⊆ a) :
      TrivialGluing.image g c =* ofFun (R.graph R Φ) c := by
    have hcb : st.{0} c ⊆ b := by
      intro x hx
      obtain ⟨n, hn, rfl⟩ := mem_st.mp hx
      exact hca hn
    have hh := hi _ (st_mem_pow hc) hcb _ (TrivialGluing.apply_mem hF hc)
      (TrivialGluing.pair_mem hF hc)
    refine (finite_iff fun n ↦ iff_congr ⟨?_, ?_⟩ Iff.rfl).mp hh
    · rintro ⟨m, hm, h1⟩
      obtain ⟨m, hmc, rfl⟩ := mem_st.mp hm
      exact ⟨m, hmc, h1⟩
    · rintro ⟨m, hm, h1⟩
      exact ⟨_, en_mem_st.mpr hm, h1⟩
  obtain ⟨X, -, ⟨hX, hI⟩, -, hinf⟩ := exists_inducesOn_of_rows hF hL
    (mem_univ _) hai (mem_univ _) hgfin hind
  have hsub : {q ∈ X | q.1 ∈ a} ⊆ X := fun _ hq ↦ hq.1
  refine ⟨X, hinf.mono hsub, hX, fun c hc ↦ ?_⟩
  have he (d : Set ℕ) : rd ℕ (R.enc d) = d := Set.ext fun _ ↦ Forcing.mem_R
  have hp : ZFSet.pair (R.enc c) (R.enc (Φ c)) ∈ R.graph R Φ :=
    (R.pair_mem_graph R).mpr rfl
  have e := rd_eq_ofFun hF ((mem_powersetIn omega_mem).mp (R.mem c)).2 hp
  rw [he, he] at e
  rw [e]
  exact hI c (mem_univ _) hc

private theorem somewhere (hl : LocalIn univ) (h : BetaNatRemainder ≃ₜ BetaNatRemainder) :
    ∃ A : Set ℕ, A.Infinite ∧ ∃ φ : ℕ → ℕ, InjOn φ A ∧
      ∀ U : BetaNatRemainder, A ∈ U.val → (h U).val = U.val.map φ := by
  obtain ⟨X, hi, hp, hiX⟩ := induces hl (liftedAut_phiOf h.symm)
  let A := Prod.fst '' X
  have hs : ∀ n ∈ A, ∃ j, (n, j) ∈ X := by
    rintro _ ⟨⟨n, j⟩, hn, rfl⟩
    exact ⟨j, hn⟩
  choose! f hf using hs
  refine ⟨A, hi.image hp.injOn_fst, f, fun n hn m hm he ↦
    (hp _ (hf n hn) _ (hf m hm)).mpr he, fun U hU ↦ Ultrafilter.eq_of_le ?_⟩
  intro s hs
  let c := A ∩ (f ⁻¹' s)
  have hc : c ∈ U.val := Filter.inter_mem hU hs
  have hstar : h U ∈ Solutions.OcaTrivial.star (TrivialGluing.image X c) := by
    rw [Stone.star_eq_star_iff.mpr (hiX c fun n hn ↦ ⟨f n, hf n hn.1⟩), star_phiOf,
      Set.mem_preimage, h.symm_apply_apply]
    exact hc
  apply Filter.mem_of_superset hstar
  rintro j ⟨n, hn, hj⟩
  have e : f n = j := (hp _ (hf n hn.1) _ hj).mp rfl
  exact e ▸ (show f n ∈ s from hn.2)

/-- In the Silver model every autohomeomorphism is somewhere trivial and some are
nontrivial. -/
public theorem disproved (h : Hypothesis) :
    ¬ Opit1SetTheoretic.StepransSomewhereTrivialImpliesAllTrivial := by
  obtain ⟨u, hu⟩ := Solutions.RemainderSlaloms.exists_not_isTrivial_of_boundedLocalization h.1
  exact fun he ↦ hu (he (somewhere h.2) u)


end TopologyByExample.OpenProblems.Resolved.TbeOp1261
