/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Bridge.MillerPrinciplesSyntax
public import TopologyByExample.Forcing.JointProfiles.StrongPPoint
public import TopologyByExample.Forcing.LindelofCones.Syntax
public import TopologyByExample.Forcing.PPoint.Basic
public import TopologyByExample.Forcing.PPoint.Chain
import TopologyByExample.Forcing.Bridge.AgreementInSyntax
import TopologyByExample.Forcing.Bridge.MillerPrinciplesBridge

/-!
# Strong P-points in transitive models

A strong P-point of a transitive model is an ultrafilter of the model each of whose subfamilies of
size at most `ℵ₁` in the model has a pseudointersection in the ultrafilter. A single closed sentence
says in every transitive model that there is none. Its interpretation in the universe is the
corresponding statement about ultrafilters on the natural numbers.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel
open MillerBridge (R U)

/-- A strong P-point of the model `M`: a nonprincipal ultrafilter such that every subfamily in `M`
of size at most `ℵ₁` has a pseudointersection in the ultrafilter. -/
@[expose] public def IsStrongPPointIn (M : Set ZFSet.{u}) [TransitiveModel M] (U : ZFSet.{u}) :
    Prop :=
  IsPPointIn M U ∧ ∀ C ∈ M, C ⊆ U → HasInjectionIn M C (aleph1In M) →
    ∃ Y ∈ U, ∀ A ∈ C, AlmostSubset Y A

/-- The model `M` has no strong P-point. -/
@[expose] public def NoStrongPPointIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ U, ¬ IsStrongPPointIn M U

namespace NoStrongPPointIn

/-- The defining properties of a strong P-point in a form given by a formula. -/
@[expose] public def Strong (M : Set ZFSet.{u}) (w κ U : ZFSet.{u}) : Prop :=
  ((∀ A ∈ U, MillerSyntax.InfiniteAt w A) ∧
    ∀ A ∈ U, ∀ B ∈ U, ∃ C ∈ U, C ⊆ A ∧ C ⊆ B) ∧
  (∀ B ∈ M, B ⊆ w → ((∀ A ∈ U, A ⊆ B → B ∈ U) ∧ (B ∈ U ∨ ∃ A ∈ U, ∀ n ∈ A, n ∉ B))) ∧
  ∀ C ∈ M, C ⊆ U → HasInjectionIn M C κ →
    ∃ Y ∈ U, ∀ A ∈ C, ∃ N ∈ w, ∀ n ∈ Y, N ∈ n → n ∈ A

public theorem strong_iff {M : Set ZFSet.{u}} [TransitiveModel M] {U : ZFSet.{u}} (hU : U ∈ M) :
    Strong M ZFSet.omega (aleph1In M) U ↔ IsStrongPPointIn M U := by
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  constructor
  · rintro ⟨⟨h1, h2⟩, h3, h4⟩
    have hs {A} (hA : A ∈ U) : A ⊆ ZFSet.omega := (h1 A hA).1
    refine ⟨⟨hU, fun A hA ↦ h1 A hA, fun A B hA hB hBω hAB ↦ (h3 B hB hBω).1 A hA hAB,
      fun A B hA hB ↦ ?_, fun A hA hAω ↦ ?_, fun C hC hCU hc ↦ h4 C hC hCU ?_⟩, h4⟩
    · obtain ⟨C, hC, hCA, hCB⟩ := h2 A hA B hB
      exact (h3 _ (inter_mem (trans hU hA) (trans hU hB))
        fun n hn ↦ hs hA (ZFSet.mem_inter.mp hn).1).1 C hC fun n hn ↦
          ZFSet.mem_inter.mpr ⟨hCA hn, hCB hn⟩
    · refine (h3 A hA hAω).2.imp id ?_
      rintro ⟨B, hB, hBA⟩
      exact (h3 _ (sdiff_mem hω hA) fun n hn ↦ (ZFSet.mem_sdiff.mp hn).1).1 B hB fun n hn ↦
        ZFSet.mem_sdiff.mpr ⟨hs hB hn, hBA n hn⟩
    · exact hasInjectionIn_trans hC omega_mem aleph1In_mem hc
        (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)
  · rintro ⟨h, h4⟩
    refine ⟨⟨fun A hA ↦ h.infinite hA, fun A hA B hB ↦ ⟨_, h.inter hA hB,
      fun n hn ↦ (ZFSet.mem_inter.mp hn).1, fun n hn ↦ (ZFSet.mem_inter.mp hn).2⟩⟩,
      fun B hB hBω ↦ ⟨fun A hA hAB ↦ h.upward hA hB hBω hAB, (h.dichotomy hB hBω).imp id
        fun h' ↦ ⟨_, h', fun n hn ↦ (ZFSet.mem_sdiff.mp hn).2⟩⟩, h4⟩

section Syntax

open PureDelta0 SparseAgreementIn MillerSyntax

public theorem strong_def (w κ U : ℕ) :
    PureFormula (fun (M : Set ZFSet.{u}) ρ ↦ Strong M (ρ w) (ρ κ) (ρ U)) :=
  .and (((ball U (infinite_def (w + 1) 0)).and
    (ball U (ball (U + 1) (bex (U + 2) ((subset 0 2).and (subset 0 1)))))).toPureFormula) (.and
    (.all ((subset 0 (w + 1)).toPureFormula.imp (((ball (U + 1) ((subset 0 1).imp
      (mem 1 (U + 2)))).and ((mem 0 (U + 1)).or
        (bex (U + 1) (ball 0 (mem 0 2).not)))).toPureFormula)))
    (.all ((subset 0 (U + 1)).toPureFormula.imp ((PureFormula.hasInjectionIn 0 (κ + 1)).imp
      ((bex (U + 1) (ball 1 (bex (w + 3) (ball 2 ((mem 1 0).imp (mem 0 2)))))).toPureFormula)))))

private def NoStrong : Body.{0} := fun M w κ _ _ _ _ ↦ ∀ U ∈ M, ¬ Strong M w κ U

private theorem noStrong_def : Expressible NoStrong :=
  PureFormula.all (strong_def 6 5 0).not

end Syntax

section Bridge

open UniverseCode Set Cardinal CardinalCharacteristics

private abbrev V := (univ : Set ZFSet.{0})

private theorem almost_iff {A B : Set ℕ} :
    AlmostSubset (R.enc A) (R.enc B) ↔ (A \ B).Finite := by
  rw [MillerBridge.almost_iff]
  constructor
  · rintro ⟨k, hk⟩
    exact (finite_lt_nat k).subset fun n hn ↦ not_le.mp fun h ↦ hn.2 (hk n hn.1 h)
  · intro h
    obtain ⟨k, hk⟩ := h.bddAbove
    exact ⟨k + 1, fun n hn hkn ↦ by_contra fun h' ↦ by
      have := hk ⟨hn, h'⟩
      omega⟩

private theorem enc_inter {A B : Set ℕ} : R.enc A ∩ R.enc B = R.enc (A ∩ B) := by
  ext z
  rw [ZFSet.mem_inter]
  constructor
  · rintro ⟨h, h'⟩
    obtain ⟨n, hn, rfl⟩ := nat.mem_subsetCode.mp h
    exact nat.enc_mem.mpr ⟨hn, nat.enc_mem.mp h'⟩
  · intro h
    obtain ⟨n, hn, rfl⟩ := nat.mem_subsetCode.mp h
    exact ⟨nat.enc_mem.mpr hn.1, nat.enc_mem.mpr hn.2⟩

private theorem enc_compl {A : Set ℕ} : ZFSet.omega \ R.enc A = R.enc Aᶜ := by
  ext z
  rw [ZFSet.mem_sdiff]
  constructor
  · rintro ⟨h, h'⟩
    obtain ⟨n, rfl⟩ := (nat.mem_iff _).mp h
    exact nat.enc_mem.mpr fun hn ↦ h' (nat.enc_mem.mpr hn)
  · intro h
    obtain ⟨n, hn, rfl⟩ := nat.mem_subsetCode.mp h
    exact ⟨nat.mem n, fun h' ↦ hn (nat.enc_mem.mp h')⟩

private theorem exists_enc {A : ZFSet.{0}} (h : A ⊆ ZFSet.omega) : ∃ B : Set ℕ, R.enc B = A :=
  (R.mem_iff _).mp (mem_powersetIn_univ.mpr h)

/-- In the universe, the principle says that there is no strong P-point on the natural numbers. -/
public theorem univ_iff : NoStrongPPointIn (univ : Set ZFSet.{0}) ↔ NoStrongPPoint := by
  constructor
  · intro h U hinf
    by_contra! hno
    have hstrong : ∀ C ∈ V, C ⊆ R.subsetCode {A | A ∈ U} → HasInjectionIn V C (aleph1In V) →
        ∃ Y ∈ R.subsetCode {A | A ∈ U}, ∀ A ∈ C, AlmostSubset Y A := by
      intro C _ hC hc
      obtain ⟨S, rfl⟩ := (R.pow.mem_iff _).mp (mem_powersetIn_univ.mpr fun A hA ↦
        let ⟨B, _, he⟩ := R.mem_subsetCode.mp (hC hA)
        he ▸ R.mem B)
      obtain ⟨A, hA, hAS⟩ := hno S (fun B hB ↦ R.enc_mem.mp (hC (R.enc_mem.mpr hB)))
        (R.small_iff.mp hc)
      exact ⟨_, R.enc_mem.mpr hA, R.all_subset_iff.mpr fun B hB ↦
        almost_iff.mpr (almostSubset_iff.mp (hAS B hB))⟩
    refine h (R.subsetCode {A | A ∈ U}) ⟨⟨mem_univ _, ?_, ?_, ?_, ?_, fun C hC hCU hc ↦
      hstrong C hC hCU ?_⟩, hstrong⟩
    · exact R.all_subset_iff.mpr fun A hA ↦ MillerBridge.infinite_iff.mpr (hinf A hA)
    · intro A B hA _ hB hAB
      obtain ⟨A, ha, rfl⟩ := R.mem_subsetCode.mp hA
      obtain ⟨B, rfl⟩ := exists_enc hB
      exact R.enc_mem.mpr (U.sets_of_superset ha (MillerBridge.subset_iff.mp hAB))
    · intro A B hA hB
      obtain ⟨A, ha, rfl⟩ := R.mem_subsetCode.mp hA
      obtain ⟨B, hb, rfl⟩ := R.mem_subsetCode.mp hB
      exact enc_inter ▸ R.enc_mem.mpr (U.inter_sets ha hb)
    · intro A _ hA
      obtain ⟨A, rfl⟩ := exists_enc hA
      rw [enc_compl]
      exact (U.mem_or_compl_mem A).imp R.enc_mem.mpr R.enc_mem.mpr
    · exact hasInjectionIn_trans hC omega_mem aleph1In_mem hc
        (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)
  · rintro h U ⟨hU, hs⟩
    obtain ⟨S, rfl⟩ := (R.pow.mem_iff _).mp (mem_powersetIn_univ.mpr fun A hA ↦
      mem_powersetIn_univ.mpr (hU.subset hA))
    have hinf {A : Set ℕ} (hA : A ∈ S) : A.Infinite :=
      MillerBridge.infinite_iff.mp (hU.infinite (R.enc_mem.mpr hA))
    have hinter {A B : Set ℕ} (hA : A ∈ S) (hB : B ∈ S) : A ∩ B ∈ S :=
      R.enc_mem.mp (enc_inter ▸ hU.inter (R.enc_mem.mpr hA) (R.enc_mem.mpr hB))
    let F : Filter ℕ :=
      { sets := S
        univ_sets := by
          refine R.enc_mem.mp ?_
          have he : R.enc Set.univ = ZFSet.omega := by
            ext z
            refine nat.mem_subsetCode.trans ((exists_congr fun n ↦ ?_).trans (nat.mem_iff _).symm)
            exact and_iff_right (mem_univ n)
          exact (congrArg (· ∈ R.subsetCode S) he).mpr hU.omega_mem
        sets_of_superset := fun {A B} hA hAB ↦ R.enc_mem.mp (hU.upward (R.enc_mem.mpr hA)
          (mem_univ _) (mem_powersetIn_univ.mp (R.mem B)) (MillerBridge.subset_iff.mpr hAB))
        inter_sets := hinter }
    let W : Ultrafilter ℕ := Ultrafilter.ofComplNotMemIff F fun A ↦ by
      refine ⟨fun hA ↦ ?_, fun hA hA' ↦ hinf (hinter hA hA') ?_⟩
      · have := hU.dichotomy (mem_univ (R.enc A)) (mem_powersetIn_univ.mp (R.mem A))
        rw [enc_compl] at this
        exact R.enc_mem.mp (this.resolve_right fun h' ↦ hA (R.enc_mem.mp h'))
      · rw [inter_compl_self]
        exact finite_empty
    obtain ⟨C, hC, hc, hn⟩ := h W fun A hA ↦ hinf hA
    obtain ⟨Y, hY, hYC⟩ := hs (R.subsetCode C) (mem_univ _) (fun B hB ↦ by
      obtain ⟨B, hb, rfl⟩ := R.mem_subsetCode.mp hB
      exact R.enc_mem.mpr (hC B hb)) (R.small_iff.mpr hc)
    obtain ⟨Y, hy, rfl⟩ := R.mem_subsetCode.mp hY
    obtain ⟨B, hB, hYB⟩ := hn Y hy
    exact hYB (almostSubset_iff.mpr (almost_iff.mp (hYC _ (R.enc_mem.mpr hB))))

end Bridge

/-- A closed sentence says in every transitive model that there is no strong P-point. -/
public theorem exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M], (Satisfies M φ ↔ NoStrongPPointIn M) :=
  MillerSyntax.closed noStrong_def NoStrongPPointIn fun _ ↦
    ⟨fun h U hU ↦ h U hU.1.mem ((strong_iff hU.1.mem).mpr hU),
      fun h U hU hs ↦ h U ((strong_iff hU).mp hs)⟩

end NoStrongPPointIn

end TopologyByExample.Forcing
