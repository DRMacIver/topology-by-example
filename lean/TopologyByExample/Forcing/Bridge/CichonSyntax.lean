/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.CichonInternal
import all TopologyByExample.Forcing.Bridge.AgreementInSyntax
import TopologyByExample.Forcing.Layer007

/-!
# Sentences for category on Cantor space

Bind ω, its successor cardinal, the binary alphabet and the sets of finite and infinite
binary sequences. Membership in a tree body and nowhere density are then bounded tests.
For the Luzin sentence we also bind the intersection with each such body.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

noncomputable section

namespace TopologyByExample.Forcing.CichonSyntax

open PureDelta0 SparseAgreementIn TransitiveModel

private abbrev Z := ZFSet.{0}

private abbrev Body := Set Z → Z → Z → Z → Z → Prop

private def Expanded (E : Body) (M : Set Z) : Prop :=
  ∃ w ∈ M, w = ZFSet.omega ∧ ∃ κ ∈ M, AlephAt M w κ ∧ ∃ b ∈ M, b = zfNat 2 ∧
    ∃ C ∈ M, (∀ f ∈ M, f ∈ C ↔ ZFSet.IsFunc w b f) ∧
    ∃ S ∈ M, (∀ s ∈ M, s ∈ S ↔ ∃ n ∈ w, ZFSet.IsFunc n b s) ∧ E M w κ C S

private def Expressible (E : Body) : Prop :=
  PureFormula fun M ρ ↦ E M (ρ 4) (ρ 3) (ρ 1) (ρ 0)

private theorem expanded_def {E : Body} (hE : Expressible E) :
    PureFormula (fun M _ ↦ Expanded E M) := by
  have hS := (PureFormula.all ((mem 0 1).iff (bex 5 (isFunc 0 4 1))).toPureFormula).and
    (show PureFormula _ from hE)
  have hC := (PureFormula.all ((mem 0 1).iff (isFunc 4 2 0)).toPureFormula).and (PureFormula.ex hS)
  have hb := (isNat 2 0).toPureFormula.and (PureFormula.ex hC)
  exact PureFormula.ex ((isOmega 0).toPureFormula.and
    (PureFormula.ex ((aleph_def 1 0).and (PureFormula.ex hb))))

private theorem expanded_iff (E : Body) (M : Set Z) [TransitiveModel M] :
    Expanded E M ↔ E M ZFSet.omega (aleph1In M) (cantorRealsIn M) rndBinSeqs := by
  have hw : ZFSet.omega ∈ M := omega_mem
  constructor
  · rintro ⟨_, _, rfl, κ, _, ⟨ho, hn, hm⟩, _, _, rfl, C, hc, ec, S, hs, es, h⟩
    have ek : κ = aleph1In M := eq_cardSuccIn_of_char hw ho hn hm
    have eC : C = cantorRealsIn M := by
      ext x
      rw [mem_cantorRealsIn]
      exact ⟨fun hx ↦ ⟨trans hc hx, (ec _ (trans hc hx)).mp hx⟩,
        fun ⟨hx, hf⟩ ↦ (ec _ hx).mpr hf⟩
    have eS : S = rndBinSeqs := by
      ext x
      exact ⟨fun hx ↦ mem_finSeqs.mpr ((es _ (trans hs hx)).mp hx),
        fun hx ↦ (es _ (trans rndBinSeqs_mem hx)).mpr (mem_finSeqs.mp hx)⟩
    rwa [ek, eC, eS] at h
  · intro h
    exact ⟨_, hw, rfl, _, aleph1In_mem, ⟨isOrdinal_cardSuccIn hw, not_hasInjectionIn_cardSuccIn hw,
      fun _ hβ ↦ hasInjectionIn_of_mem_cardSuccIn hw hβ⟩,
      _, trans hw (zfNat_mem_omega 2), rfl, _, cantorRealsIn_mem,
      fun _ hx ↦ by rw [mem_cantorRealsIn, and_iff_right hx],
      _, rndBinSeqs_mem, fun _ _ ↦ mem_finSeqs, h⟩

private theorem closed {E : Body} (hE : Expressible E)
    (P : ∀ M : Set Z, ∀ [TransitiveModel M], Prop)
    (hp : ∀ (M : Set Z) [TransitiveModel M],
      E M ZFSet.omega (aleph1In M) (cantorRealsIn M) rndBinSeqs ↔ P M) :
    ∃ φ : ZFFormula, φ.IsSentence ∧
      ∀ M : Set Z, ∀ [TransitiveModel M], (Satisfies M φ ↔ P M) := by
  obtain ⟨φ, hφ⟩ := (expanded_def hE).exists_formula
  refine ⟨_, isSentence_closeAll φ, fun M _ ↦ ?_⟩
  exact (realize_closeAll (nonempty (M := M)) φ.freeBound φ (Expanded E M)
    (hφ M trans) (fun _ ↦ ∅) (fun _ ↦ empty_mem M)).trans
    ((expanded_iff E M).trans (hp M))

private def Sparse (S T : Z) : Prop :=
  T ⊆ S ∧ ∀ s ∈ S, ∃ t ∈ S, s ⊆ t ∧ t ∉ T

private def Branch (S x T : Z) : Prop := ∀ s ∈ S, s ⊆ x → s ∈ T

private theorem sparse_def (S T : ℕ) :
    PureDelta0 (fun ρ : ℕ → Z ↦ Sparse (ρ S) (ρ T)) :=
  (subset T S).and (ball S (bex (S + 1) ((subset 1 0).and (mem 0 (T + 2)).not)))

private theorem branch_def (S x T : ℕ) :
    PureDelta0 (fun ρ : ℕ → Z ↦ Branch (ρ S) (ρ x) (ρ T)) :=
  ball S ((subset 0 (x + 1)).imp (mem 0 (T + 1)))

private def Covering : Body := fun M _ κ C S ↦
  ∃ F ∈ M, HasInjectionIn M F κ ∧ (∀ T ∈ F, Sparse S T) ∧ ∀ x ∈ C, ∃ T ∈ F, Branch S x T

private theorem covering_def : Expressible Covering :=
  PureFormula.ex ((hasInjection_def 0 4).and
    ((ball 0 (sparse_def 2 0)).and (ball 2 (bex 1 (branch_def 3 1 0)))).toPureFormula)

private def Uniformity : Body := fun M w κ C S ↦
  ∃ X ∈ M, HasInjectionIn M X κ ∧ X ⊆ C ∧
    ∀ F ∈ M, HasInjectionIn M F w → (∀ T ∈ F, Sparse S T) → ∃ x ∈ X, ∀ T ∈ F, ¬Branch S x T

private theorem uniformity_def : Expressible Uniformity :=
  PureFormula.ex ((hasInjection_def 0 4).and ((subset 0 2).toPureFormula.and
    (PureFormula.all ((hasInjection_def 0 6).imp
      ((ball 0 (sparse_def 3 0)).imp (bex 1 (ball 1 (branch_def 4 1 0).not))).toPureFormula))))

private def Luzin : Body := fun M w _ C S ↦
  ∃ L ∈ M, ¬HasInjectionIn M L w ∧ L ⊆ C ∧
    ∀ T ∈ M, Sparse S T →
      ∃ A ∈ M, (A ⊆ L ∧ ∀ x ∈ L, x ∈ A ↔ Branch S x T) ∧ HasInjectionIn M A w

private theorem luzin_def : Expressible Luzin :=
  PureFormula.ex ((hasInjection_def 0 5).not.and ((subset 0 2).toPureFormula.and
    (PureFormula.all ((sparse_def 2 0).toPureFormula.imp (PureFormula.ex
      (((subset 0 2).and (ball 2 ((mem 0 1).iff (branch_def 4 0 2)))).toPureFormula.and
        (hasInjection_def 0 7)))))))

private theorem luzin_iff (M : Set Z) [TransitiveModel M] :
    Luzin M ZFSet.omega (aleph1In M) (cantorRealsIn M) rndBinSeqs ↔ ExistsLuzinSetIn M := by
  refine exists_congr fun L ↦ and_congr_right fun hL ↦ and_congr_right fun _ ↦
    and_congr_right fun _ ↦ forall_congr' fun T ↦ imp_congr_right fun hT ↦
      imp_congr_right fun _ ↦ ?_
  constructor
  · rintro ⟨A, _, ⟨has, ha⟩, h⟩
    have he : ZFSet.sep (fun x ↦ InTreeBody x T) L = A := by
      ext x
      rw [ZFSet.mem_sep]
      exact ⟨fun ⟨hx, hb⟩ ↦ (ha _ hx).mpr hb, fun hx ↦ ⟨has hx, (ha _ (has hx)).mp hx⟩⟩
    rw [he]
    exact h
  exact fun h ↦ ⟨_, sep_inTreeBody_mem hL hT,
    ⟨ZFSet.sep_subset, fun _ hx ↦ ZFSet.mem_sep.trans (and_iff_right hx)⟩, h⟩

end TopologyByExample.Forcing.CichonSyntax

namespace TopologyByExample.Forcing

open CichonSyntax

/-- A closed sentence for a cover by at most ℵ₁ nowhere dense trees. -/
public theorem MeagreCoveringEqAleph1In.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M], (Satisfies M φ ↔ MeagreCoveringEqAleph1In M) :=
  closed covering_def MeagreCoveringEqAleph1In (fun _ ↦ Iff.rfl)

/-- A closed sentence for a nonmeagre set of size at most ℵ₁. -/
public theorem MeagreUniformityEqAleph1In.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M], (Satisfies M φ ↔ MeagreUniformityEqAleph1In M) :=
  closed uniformity_def MeagreUniformityEqAleph1In (fun _ ↦ Iff.rfl)

/-- A closed sentence for the existence of a Luzin set. -/
public theorem ExistsLuzinSetIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M], (Satisfies M φ ↔ ExistsLuzinSetIn M) :=
  closed luzin_def ExistsLuzinSetIn luzin_iff

end TopologyByExample.Forcing
