/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.Capture
import TopologyByExample.Forcing.Iteration.SmallFamilies

/-!
# Capturing a family of subsets at one stage

Apply the witness argument of Vinicius de Oliveira Rodrigues, *Teoria dos Conjuntos*,
[Theorem 16.4.10](https://vo-rodrigues.github.io/settheory/settheory.pdf#page=478)
to a single relation, as in the section argument in the Mathias iteration.
Its sections recover the whole family in the earlier model, even when some members
of that family are new subsets of a ground set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
The pointwise corollary from `FSRandom.Cichon` was moved here by Codex working under the
direction of Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing.StageCapture

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {G : Set ZFSet.{u}}

/-- A single relation on the old product suffices to recover the whole family. -/
theorem family_code {I B F : ZFSet.{u}} (hi : I ∈ M) (hb : B ∈ M) (hf : F ∈ M)
    (hfb : ∀ f ∈ F, f ⊆ B) (hsize : HasInjectionIn M F I) :
    ∃ E ∈ M, E ⊆ ZFSet.prod I B ∧
      ∀ (N : Set ZFSet.{u}) [TransitiveModel N], I ∈ N → B ∈ N → E ∈ N → F ∈ N := by
  rcases ZFSet.eq_empty_or_nonempty F with rfl | ⟨x, hx⟩
  · exact ⟨∅, empty_mem _, fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ _ _ _ h ↦ h⟩
  obtain ⟨e, he, heF, hes⟩ := hasSurjectionIn_of_hasInjectionIn hf hi hx hsize
  let R (i y : ZFSet.{u}) := ∃ f ∈ F, ZFSet.pair i f ∈ e ∧ y ∈ f
  have hd : Definable2 M R :=
    (Delta0Pred.bex_const trans hf ((Delta0Pred.pair_mem_const trans nonempty he 1 0).and
      (Delta0Pred.mem nonempty 2 0))).toDefinable
  let E := ZFSet.pairSep R I B
  refine ⟨E, pairSep_mem hd hi hb, ?_, ?_⟩
  · intro z hz
    obtain ⟨i, hi', y, hy, h, _⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.mem_prod.mpr ⟨i, hi', y, hy, h⟩
  intro N inst hI hB hE
  have sec {i f : ZFSet.{u}} (hi' : i ∈ I) (hf' : f ∈ F) (hef : ZFSet.pair i f ∈ e)
      (y) (hy : y ∈ B) : y ∈ f ↔ ZFSet.pair i y ∈ E := by
    refine ⟨fun h ↦ ZFSet.mem_pairSep.mpr ⟨i, hi', y, hy, rfl, f, hf', hef, h⟩, fun h ↦ ?_⟩
    obtain ⟨_, _, _, _, hp, g, _, heg, hyg⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    exact (isFunction_of_isFunc heF).2 i g f heg hef ▸ hyg
  refine family_mem_of_sections hI hB hE fun f ↦ ⟨fun h ↦ ?_, ?_⟩
  · obtain ⟨i, hi', he'⟩ := hes f h
    exact ⟨hfb _ h, i, hi', sec hi' h he'⟩
  rintro ⟨h, i, hi', hh⟩
  obtain ⟨g, hg, _⟩ := heF.2 i hi'
  have hgf := (ZFSet.pair_mem_prod.mp (heF.1 hg)).2
  have eq : f = g := by
    ext y
    by_cases hy : y ∈ B
    · exact (hh y hy).trans (sec hi' hgf hg y hy).symm
    exact iff_of_false (fun h' ↦ hy (h h')) (fun h' ↦ hy (hfb g hgf h'))
  exact eq.symm ▸ hgf

/-- Preserving ω₁ and ω₂ suffices for the relation code to have size below ω₂. -/
theorem aleph_code {N : Set ZFSet.{u}} [TransitiveModel N] (hsub : M ⊆ N)
    (h1 : aleph1In N = aleph1In M) (h2 : aleph2In N = aleph2In M)
    {B F : ZFSet.{u}} (hb : B ∈ M) (hb1 : HasInjectionIn M B (aleph1In M))
    (hf : F ∈ N) (hfb : ∀ f ∈ F, f ⊆ B) (hf1 : HasInjectionIn N F (aleph1In N)) :
    ∃ E ∈ N, E ⊆ ZFSet.prod (aleph1In M) B ∧ BoundedMaps N E (aleph2In M) ∧
      ∀ (K : Set ZFSet.{u}) [TransitiveModel K], M ⊆ K → E ∈ K → F ∈ K := by
  have hi : aleph1In M ∈ M := aleph1In_mem
  obtain ⟨E, he, hes, hrec⟩ := family_code (hsub hi) (hsub hb) hf hfb (h1 ▸ hf1)
  refine ⟨E, he, hes, ?_, fun K _ h ↦ hrec K (h hi) (h hb)⟩
  have hd := hasInjectionIn_prod_of_bounds hi isCardinalIn_aleph1In
    (omega_subset_alephNatIn 1) hi hb (hasInjectionIn_refl hi) hb1
  have hei := hasInjectionIn_trans he (hsub (prod_mem hi hb)) (hsub hi)
    (hasInjectionIn_of_subset he hes) (hd.in_larger_model hsub)
  have hr := isRegularCardinalIn_cardSuccIn (M := N) aleph1In_mem
    isCardinalIn_aleph1In (omega_subset_alephNatIn 1)
  rw [← h2]
  exact boundedMaps_of_regular aleph2In_mem hr.1 hr.2 he ⟨_, aleph1In_mem_aleph2In, h1.symm ▸ hei⟩

/-- At length ω₂ a family of at most ℵ₁ subsets of a small ground set occurs early. -/
theorem finiteSupport_family {V : CTM.{u}} {book B F : ZFSet.{u}} (hm : book ∈ V.carrier)
    (hbook : ZFSet.IsFunc (aleph2In V.carrier) (fsNicePreorders V.carrier) book)
    (hg : IsGeneric (fsIterPoset V.carrier book hm hbook (aleph2In V.carrier)
      (ZFSet.mem_insert _ _)) G)
    (hb : B ∈ V.carrier) (hb1 : HasInjectionIn V.carrier B (aleph1In V.carrier))
    (hf : F ∈ (V.extend _ hg).carrier)
    (hfb : F ⊆ powersetIn (V.extend _ hg).carrier B)
    (hf1 : HasInjectionIn (V.extend _ hg).carrier F (aleph1In (V.extend _ hg).carrier)) :
    ∃ β, ∃ hβ : β ∈ aleph2In V.carrier, F ∈ (V.extend _ (fsIter_generic_restrict hm hbook
      (ZFSet.mem_insert _ _) (ZFSet.mem_insert_of_mem _ hβ)
      (isOrdinal_aleph2In.isTransitive _ hβ) hg)).carrier := by
  have hc := fsIter_hasCCC V hm hbook (aleph2In V.carrier) (ZFSet.mem_insert _ _)
  have hs : V.carrier ⊆ (V.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  obtain ⟨E, he, hes, hsmall, hrec⟩ := aleph_code hs (ccc_aleph1In_eq V _ hc hg)
    (ccc_aleph2In_eq V _ hc hg) hb hb1 hf
    (fun _ h ↦ ((mem_powersetIn (hs hb)).mp (hfb h)).2) hf1
  obtain ⟨β, hβ, he'⟩ := finiteSupport hm hbook hg (prod_mem aleph1In_mem hb) he hes hsmall
  have hk := fsIter_generic_restrict hm hbook (ZFSet.mem_insert _ _)
    (ZFSet.mem_insert_of_mem _ hβ) (isOrdinal_aleph2In.isTransitive _ hβ) hg
  exact ⟨β, hβ, hrec (V.extend _ hk).carrier (subset_genericExtension _ hk.one_mem) he'⟩

/-- The same family proof for countable support, given cardinal preservation. -/
theorem countableSupport_family {V : CTM.{u}} (S : CSIterSpec V (aleph2In V.carrier))
    (hg : IsGeneric (csIterPoset V S (ZFSet.mem_insert _ _)) G)
    (h1 : aleph1In (V.extend _ hg).carrier = aleph1In V.carrier)
    (h2 : aleph2In (V.extend _ hg).carrier = aleph2In V.carrier)
    {B F : ZFSet.{u}} (hb : B ∈ V.carrier)
    (hb1 : HasInjectionIn V.carrier B (aleph1In V.carrier))
    (hf : F ∈ (V.extend _ hg).carrier) (hfb : ∀ f ∈ F, f ⊆ B)
    (hf1 : HasInjectionIn (V.extend _ hg).carrier F (aleph1In (V.extend _ hg).carrier)) :
    ∃ β, ∃ hβ : β ∈ aleph2In V.carrier, F ∈ (V.extend _ (csIter_generic_restrict S
      (ZFSet.mem_insert_of_mem _ hβ) (ZFSet.mem_insert _ _)
      (S.κ_ord.isTransitive _ hβ) hg)).carrier := by
  have hs : V.carrier ⊆ (V.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  obtain ⟨E, he, hes, hsmall, hrec⟩ := aleph_code hs h1 h2 hb hb1 hf hfb hf1
  have hr := isRegularCardinalIn_cardSuccIn (M := V.carrier) aleph1In_mem
    isCardinalIn_aleph1In (omega_subset_alephNatIn 1)
  obtain ⟨β, hβ, he'⟩ := countableSupport S hg hr.1 hr.2 (prod_mem aleph1In_mem hb) he hes hsmall
  have hk := csIter_generic_restrict S (ZFSet.mem_insert_of_mem _ hβ)
    (ZFSet.mem_insert _ _) (S.κ_ord.isTransitive _ hβ) hg
  exact ⟨β, hβ, hrec (V.extend _ hk).carrier (subset_genericExtension _ hk.one_mem) he'⟩

end TopologyByExample.Forcing.StageCapture

namespace TopologyByExample.Forcing

/-- Every member of a small family of subsets of a small ground set belongs to one stage.
The stronger `StageCapture.finiteSupport_family` also puts the family itself in that model. -/
theorem fsIter_aleph1_subset_stage (M : CTM.{u}) {book B A : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hBM : B ∈ M.carrier) (hBInj : HasInjectionIn M.carrier B (aleph1In M.carrier))
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G)
    (hAMG : A ∈ (M.extend _ hG).carrier)
    (hASub : A ⊆ TransitiveModel.powersetIn (M.extend _ hG).carrier B)
    (hAInj : HasInjectionIn (M.extend _ hG).carrier A (aleph1In (M.extend _ hG).carrier)) :
    ∃ α, ∃ hα : α ∈ aleph2In M.carrier, ∀ X ∈ A,
      X ∈ (M.extend _ (fsIter_generic_restrict hBookM hBookFunc (ZFSet.mem_insert _ _)
        (ZFSet.mem_insert_of_mem _ hα) (isOrdinal_aleph2In.isTransitive _ hα) hG)).carrier := by
  obtain ⟨α, hα, hA⟩ := StageCapture.finiteSupport_family hBookM hBookFunc hG hBM hBInj
    hAMG hASub hAInj
  exact ⟨α, hα, fun _ h ↦ TransitiveModel.trans hA h⟩

end TopologyByExample.Forcing
