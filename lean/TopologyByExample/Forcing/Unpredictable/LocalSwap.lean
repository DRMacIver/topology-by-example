/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.SouslinFree
public import TopologyByExample.Forcing.MillerModels.IterationGrouping
public import TopologyByExample.Forcing.Unpredictable.LastStep
public import TopologyByExample.Forcing.Unpredictable.GenericSwap
import TopologyByExample.Forcing.Constructible.Condensation
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Automorphisms of dense open sets of conditions

An automorphism of order two of a dense open set of conditions acts on the generic filters. We use
this for iterands without a suitable automorphism of the whole poset, and we show that the
unpredictability principle holds in the final models of the corresponding iterations.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Unpredictable

open TransitiveModel ProperIteration CoherentNormality UniverseProfile

/-! ### Several parameters in one -/

private theorem exists_packed_succ (n : ℕ) :
    ∀ {F : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}, PureFormula F → ∀ env : ℕ → ZFSet.{u},
      (∀ i, n + 1 ≤ i → env i = env (n + 1)) →
      ∃ (T : Set ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (c : ZFSet.{u}),
        (PureFormula fun V ρ ↦ T V (ρ 0) (ρ 1) (ρ 2)) ∧
        (∀ V : Set ZFSet.{u}, TransitiveModel V → (∀ i, env i ∈ V) → c ∈ V) ∧
        ∀ V x y, T V x y c ↔ F V (envCons x (envCons y env)) := by
  induction n with
  | zero =>
    intro F hF env henv
    refine ⟨fun V x y c ↦ ∃ a b, c = ZFSet.pair a b ∧ F V (envCons x (envCons y (envCons a
      fun _ ↦ b))), ZFSet.pair (env 0) (env 1), ?_, fun V _ h ↦ pair_mem (h 0) (h 1),
      fun V x y ↦ ?_⟩
    · refine (PureFormula.bex_pair 2 (hF.reindex
        (fun | 0 => 2 | 1 => 3 | 2 => 1 | _ => 0))).of_iff fun V _ ρ _ ↦ ?_
      refine exists_congr fun a ↦ exists_congr fun b ↦ and_congr_right fun _ ↦ ?_
      apply Iff.of_eq
      apply congrArg
      funext i
      rcases i with _ | _ | _ | i <;> rfl
    · have h : (envCons (env 0) fun _ ↦ env 1) = env := by
        funext i
        rcases i with _ | i
        exacts [rfl, (henv (i + 1) (by omega)).symm]
      constructor
      · rintro ⟨a, b, he, h'⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        rwa [h] at h'
      · exact fun h' ↦ ⟨_, _, rfl, by rwa [h]⟩
  | succ n ih =>
    intro F hF env henv
    let env' : ℕ → ZFSet.{u} := envCons (ZFSet.pair (env 0) (env 1)) fun i ↦ env (i + 2)
    have hF' : PureFormula fun V ρ ↦ ∃ a b, ρ 2 = ZFSet.pair a b ∧
        F V (envCons (ρ 0) (envCons (ρ 1) (envCons a (envCons b fun i ↦ ρ (i + 3))))) := by
      refine (PureFormula.bex_pair 2 (hF.reindex
        (fun | 0 => 2 | 1 => 3 | 2 => 1 | 3 => 0 | i + 4 => i + 5))).of_iff fun V _ ρ _ ↦ ?_
      refine exists_congr fun a ↦ exists_congr fun b ↦ and_congr_right fun _ ↦ ?_
      apply Iff.of_eq
      apply congrArg
      funext i
      rcases i with _ | _ | _ | _ | i <;> rfl
    obtain ⟨T, c, h1, h2, h3⟩ := ih hF' env' fun i hi ↦ by
      rcases i with _ | i
      · omega
      · exact (henv (i + 2) (by omega)).trans (henv (n + 2) (by omega)).symm
    refine ⟨T, c, h1, fun V hV h ↦ h2 V hV fun i ↦ ?_, fun V x y ↦ (h3 V x y).trans ?_⟩
    · rcases i with _ | i
      exacts [pair_mem (h 0) (h 1), h _]
    · have h : (envCons (env 0) (envCons (env 1) fun i ↦ env (i + 2))) = env := by
        funext i
        rcases i with _ | _ | i <;> rfl
      constructor
      · rintro ⟨a, b, he, h'⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        rw [← h]
        exact h'
      · intro h'
        refine ⟨_, _, rfl, ?_⟩
        rw [← h] at h'
        exact h'

/-- Finitely many parameters of a formula can be replaced by one. -/
theorem exists_packed {F : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hF : PureFormula F) (n : ℕ)
    (env : ℕ → ZFSet.{u}) (henv : ∀ i, n ≤ i → env i = env n) :
    ∃ (T : Set ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (c : ZFSet.{u}),
      (PureFormula fun V ρ ↦ T V (ρ 0) (ρ 1) (ρ 2)) ∧
      (∀ V : Set ZFSet.{u}, TransitiveModel V → (∀ i, env i ∈ V) → c ∈ V) ∧
      ∀ V x y, T V x y c ↔ F V (envCons x (envCons y env)) :=
  exists_packed_succ n hF env fun i hi ↦ (henv i (by omega)).trans (henv (n + 1) (by omega)).symm

/-! ### Automorphisms of dense open sets -/

/-- **An automorphism of order two of a dense open set of conditions gives an involution of the
generic filters.** The relation `T` says that `p` is weaker than the image of `q`. -/
theorem hasSwap_of_local {N : CTM.{u}} {Q : ForcingPoset N.carrier}
    {T : Set ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hT : PureFormula fun V ρ ↦ T V (ρ 0) (ρ 1) (ρ 2)) {c e : ZFSet.{u}} (hc : c ∈ N.carrier)
    (D : Set ZFSet.{u}) (f : ZFSet.{u} → ZFSet.{u}) (hP : ∀ p ∈ D, p ∈ Q.P)
    (hd : ∀ p ∈ Q.P, ∃ q ∈ D, Q.Le q p) (ho : ∀ p ∈ D, ∀ q, Q.Le q p → q ∈ D)
    (hf : ∀ p ∈ D, f p ∈ D ∧ f (f p) = p)
    (hfl : ∀ p ∈ D, ∀ q ∈ D, Q.Le p q → Q.Le (f p) (f q))
    (hTf : ∀ p ∈ Q.P, ∀ q ∈ Q.P, T N.carrier p q c ↔ q ∈ D ∧ Q.Le (f q) p)
    (he : e ∈ Q.P) (hi : ∀ q ∈ D, Q.Le q e → Q.Incompat (f q) e) : HasSwap T c e N Q := by
  have := N.model
  have hR : Definable2 N.carrier fun q p ↦ T N.carrier q p c :=
    ((hT.toDefinablePred (M := N.carrier)).reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).spec hc
  have hQM := Q.P_mem
  have hTD {q : ZFSet.{u}} (hq : q ∈ Q.P) : q ∈ D ↔ ∃ p ∈ Q.P, T N.carrier p q c := by
    constructor
    · intro h
      have h1 := hP _ (hf q h).1
      exact ⟨f q, h1, (hTf _ h1 _ hq).mpr ⟨h, .refl h1⟩⟩
    · rintro ⟨p, hp, h⟩
      exact ((hTf _ hp _ hq).mp h).1
  have hmeet {H : Set ZFSet.{u}} (hH : IsGeneric Q H) {p : ZFSet.{u}} (hp : p ∈ H) :
      ∃ q ∈ H, q ∈ D ∧ Q.Le q p := by
    have hD' : ZFSet.sep (fun q ↦ ∃ p ∈ Q.P, T N.carrier p q c) Q.P ∈ N.carrier :=
      sep_mem_of_definable (by zfdef [hR]) hQM
    obtain ⟨q, hq, hqD⟩ := hH.meets_dense _ hD' fun p hp ↦ by
      obtain ⟨q, hq, hqp⟩ := hd p hp
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hP q hq, (hTD (hP q hq)).mp hq⟩, hqp⟩
    have hqD := (hTD (hH.subset hq)).mpr (ZFSet.mem_sep.mp hqD).2
    obtain ⟨r, hr, hrq, hrp⟩ := hH.directed hq hp
    exact ⟨r, hr, ho q hqD r hrq, hrp⟩
  have hmem {H : Set ZFSet.{u}} (hH : IsGeneric Q H) {p : ZFSet.{u}} :
      p ∈ moved T c N Q H ↔ p ∈ Q.P ∧ ∃ q ∈ H, q ∈ D ∧ Q.Le (f q) p :=
    and_congr_right fun hp ↦ exists_congr fun q ↦ and_congr_right fun hq ↦
      hTf p hp q (hH.subset hq)
  have hgen {H : Set ZFSet.{u}} (hH : IsGeneric Q H) : IsGeneric Q (moved T c N Q H) := by
    refine ⟨⟨fun p hp ↦ hp.1, ?_, fun p q hp hq h ↦ ?_, fun p q hp hq ↦ ?_⟩, fun E hE hEd ↦ ?_⟩
    · obtain ⟨q, hq, hqD, -⟩ := hmeet hH hH.one_mem
      exact (hmem hH).mpr ⟨Q.one_mem_P, q, hq, hqD, Q.le_one _ (hP _ (hf q hqD).1)⟩
    · obtain ⟨-, r, hr, hrD, hrp⟩ := (hmem hH).mp hp
      exact (hmem hH).mpr ⟨hq, r, hr, hrD, hrp.trans h⟩
    · obtain ⟨-, r, hr, hrD, hrp⟩ := (hmem hH).mp hp
      obtain ⟨-, s, hs, hsD, hsq⟩ := (hmem hH).mp hq
      obtain ⟨t, ht, htr, hts⟩ := hH.directed hr hs
      have htD := ho r hrD t htr
      have h1 := hP _ (hf t htD).1
      exact ⟨f t, (hmem hH).mpr ⟨h1, t, ht, htD, .refl h1⟩, (hfl t htD r hrD htr).trans hrp,
        (hfl t htD s hsD hts).trans hsq⟩
    · have hE' : ZFSet.sep (fun q ↦ ∃ p ∈ E, p ∈ Q.P ∧ T N.carrier p q c) Q.P ∈ N.carrier :=
        sep_mem_of_definable (by zfdef [hR]) hQM
      obtain ⟨q, hq, hqE⟩ := hH.meets_dense _ hE' fun p hp ↦ by
        obtain ⟨p', hp', hpp⟩ := hd p hp
        have hfp := hf p' hp'
        obtain ⟨d, hdE, hdp⟩ := hEd _ (hP _ hfp.1)
        have hdD := ho _ hfp.1 d hdp
        have hfd := hf d hdD
        have h := hfl d hdD _ hfp.1 hdp
        rw [hfp.2] at h
        refine ⟨f d, ZFSet.mem_sep.mpr ⟨hP _ hfd.1, d, hdE, hP d hdD,
          (hTf d (hP d hdD) _ (hP _ hfd.1)).mpr ⟨hfd.1, ?_⟩⟩, h.trans hpp⟩
        rw [hfd.2]
        exact .refl (hP d hdD)
      obtain ⟨hqP, p, hp, hpP, h⟩ := ZFSet.mem_sep.mp hqE
      exact ⟨p, ⟨hpP, q, hq, h⟩, hp⟩
  refine ⟨he, fun H hH ↦ ⟨hgen hH, fun p hp ↦ ?_, fun heH heM ↦ ?_⟩⟩
  · obtain ⟨hpP, q, hq, hqD, hqp⟩ := (hmem (hgen hH)).mp hp
    obtain ⟨-, r, hr, hrD, hrq⟩ := (hmem hH).mp hq
    have h := hfl _ (hf r hrD).1 q hqD hrq
    rw [(hf r hrD).2] at h
    exact hH.upward hr hpP (h.trans hqp)
  · obtain ⟨q, hq, hqD, hqe⟩ := hmeet hH heH
    have h1 := hP _ (hf q hqD).1
    exact hi q hqD hqe ((hgen hH).toIsFilter.compat
      ((hmem hH).mpr ⟨h1, q, hq, hqD, .refl h1⟩) heM)

/-! ### Joint theorems -/

/-- An iterand which is determined by the model gives an invariant iteration. -/
theorem IsDetermined.invariant_souslinFree {M : CTM.{u}} {A : CSIterSpec M (aleph2In M.carrier)}
    (h : IsDetermined A) : Invariant (souslinFree A) ∅ :=
  invariant_mix (evens_mem A.κ_mem) h (isDetermined_treePoset _ _) ∅

/-- **Joint theorems from iterations.** Let a model with the profile `v` come from an iteration
which alternates an iterand with the poset destroying Souslin trees. If the iterands are determined
by the model and have definable involutions of the generic filters at limit stages, then the model
satisfies the unpredictability principle. -/
theorem exists_unpredictable_of_hasSwap {v : UniverseProfile}
    {A : ∀ M : CTM.{u}, CSIterSpec M (aleph2In M.carrier)}
    (h : ∃ (M : CTM.{u}) (G : Set ZFSet.{u}) (hG : IsGeneric (csIterPoset M (souslinFree (A M))
        (ZFSet.mem_insert _ _)) G) (N : CTM.{u}), IsGround M.carrier true ∧
      ContinuumEqAleph2In (M.extend _ hG).carrier ∧ LastStep (M.extend _ hG) N ∧
        v.Holds N.carrier)
    (hA : ∀ M, Supplies (A M) fun N Q ↦ IsPicIn N.carrier Q) (hAr : ∀ M, Supplies (A M) AddsReal)
    (hd : ∀ M, Invariant (souslinFree (A M)) ∅)
    (hi : ∀ M : CTM.{u}, ∃ (T : Set ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
      (c e : ZFSet.{u}), (PureFormula fun V ρ ↦ T V (ρ 0) (ρ 1) (ρ 2)) ∧ c ∈ M.carrier ∧
        e ∈ M.carrier ∧ AtLimits (souslinFree (A M)) (HasSwap T c e)) :
    ∃ N : CTM.{u}, v.Holds N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier := by
  obtain ⟨M, G, hG, N, hM, hC, hN, hv⟩ := h
  obtain ⟨-, -, hS, -⟩ := souslinFree_spec hM.ch (hM.large rfl) (hA M) (hAr M) hG
  obtain ⟨T, c, e, hT, hc, he, h⟩ := hi M
  obtain ⟨Z, hZ⟩ := exists_swapSystem_of_hasSwap (S := souslinFree (A M)) hT hc he
    isLimitOrdinal_aleph2In.2.2 fun d hd hd0 hdl K hK ↦
      h d hd ⟨isOrdinal_aleph2In.mem hd, hd0, hdl⟩ K hK
  exact ⟨N, hv, hN.continuumEqAleph2In hC, hN.unpredictabilityPrincipleIn hS
    (unpredictabilityPrinciple (allPic_souslinFree (hA M)) hM.ch (hd M) hZ hG)⟩

end TopologyByExample.Forcing.Unpredictable
