/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverHitting.Tests
public import TopologyByExample.Forcing.AlphaModels.HittingIn
public import TopologyByExample.Forcing.AlphaModels.HittingSubfamilies
import all TopologyByExample.Forcing.Bridge.AgreementInSyntax
import all TopologyByExample.Forcing.Bridge.MillerPrinciplesBridge
import all TopologyByExample.Forcing.Bridge.MillerPrinciplesSyntax
import all TopologyByExample.Forcing.Bridge.SmallHittingBridge

/-!
# A sentence for small hitting subfamilies

The principle that every `ω`-hitting family has a hitting subfamily of size at most `ℵ₁` is given by
one sentence in all transitive models, and in the universe it has its usual meaning.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

namespace TopologyByExample.Forcing

open UniverseCode TransitiveModel Set Alpha

private abbrev V := (univ : Set ZFSet.{0})
private abbrev P := nat.pow

private theorem hittingIn_iff {G : Set (Set ℕ)} :
    HittingIn V (P.subsetCode G) ↔ Hitting G := by
  have tr (A B : Set ℕ) : (∀ m ∈ ZFSet.omega, ∃ i ∈ ZFSet.omega,
      m ∈ i ∧ i ∈ P.enc A ∧ i ∈ P.enc B) ↔ (A ∩ B).Infinite := by
    rw [unbounded_iff]
    have he : {i | nat.enc i ∈ P.enc A ∧ nat.enc i ∈ P.enc B} = A ∩ B := by
      ext i
      exact and_congr nat.enc_mem nat.enc_mem
    rw [he]
  constructor
  · intro h A hA
    obtain ⟨B, hB, hAB⟩ := h (P.enc A) (mem_univ _) (MillerBridge.infinite_iff.mpr hA)
    obtain ⟨B, hB, rfl⟩ := P.mem_subsetCode.mp hB
    exact ⟨B, P.enc_mem.mp hB, (tr A B).mp hAB⟩
  · intro h A _ hA
    obtain ⟨A, rfl⟩ := (nat.pow.mem_iff _).mp (mem_powersetIn_univ.mpr hA.1)
    obtain ⟨B, hB, hAB⟩ := h A (MillerBridge.infinite_iff.mp hA)
    exact ⟨_, P.enc_mem.mpr hB, (tr A B).mpr hAB⟩

/-- In the universe the internal principle is the principle for families of sets of naturals. -/
public theorem SmallHittingSubfamiliesIn.univ_iff :
    SmallHittingSubfamiliesIn (univ : Set ZFSet.{0}) ↔ SmallHittingSubfamilies := by
  have inf (H : Set (Set ℕ)) :
      (∀ B ∈ P.subsetCode H, IsInfiniteSubOmega B) ↔ ∀ B ∈ H, B.Infinite :=
    P.all_subset_iff.trans (forall_congr' fun _ ↦ imp_congr_right fun _ ↦
      MillerBridge.infinite_iff)
  constructor
  · intro h H hi hh
    obtain ⟨G, _, hg, hc, ht⟩ := h _ (mem_univ _) ((inf H).mpr hi) (hitting_iff.mpr hh)
    have hG : G ⊆ powersetIn V ZFSet.omega :=
      fun b hb ↦ mem_powersetIn_univ.mpr (((inf H).mpr hi) _ (hg hb)).1
    obtain ⟨G, rfl⟩ := (P.pow.mem_iff _).mp (mem_powersetIn_univ.mpr hG)
    exact ⟨G, subfamily_iff.mp hg, P.small_iff.mp hc, hittingIn_iff.mp ht⟩
  · intro h H _ hi hh
    have hH : H ⊆ powersetIn V ZFSet.omega := fun b hb ↦ mem_powersetIn_univ.mpr (hi b hb).1
    obtain ⟨H, rfl⟩ := (P.pow.mem_iff _).mp (mem_powersetIn_univ.mpr hH)
    obtain ⟨G, hg, hc, ht⟩ := h H ((inf H).mp hi) (hitting_iff.mp hh)
    exact ⟨_, mem_univ _, subfamily_iff.mpr hg, P.small_iff.mpr hc, hittingIn_iff.mpr ht⟩

namespace HittingSyntax

open PureDelta0 SparseAgreementIn MillerSyntax LaverHitting

private def Hits (M : Set ZFSet.{0}) (w G : ZFSet.{0}) : Prop :=
  ∀ A ∈ M, InfiniteAt w A → ∃ B ∈ G, ∀ m ∈ w, ∃ i ∈ w, m ∈ i ∧ i ∈ A ∧ i ∈ B

private theorem hits_def (w G : ℕ) : PureFormula (fun M ρ ↦ Hits M (ρ w) (ρ G)) :=
  PureFormula.all ((infinite_def (w + 1) 0).toPureFormula.imp
    (bex (G + 1) (ball (w + 2) (bex (w + 3)
      ((mem 1 0).and ((mem 0 3).and (mem 0 2)))))).toPureFormula)

private def Subfamilies : Body.{0} := fun M w κ _ _ _ _ ↦
  ∀ H ∈ M, (∀ B ∈ H, InfiniteAt w B) → HittingAt M w H →
    ∃ G ∈ M, G ⊆ H ∧ HasInjectionIn M G κ ∧ Hits M w G

private theorem subfamilies_def : Expressible Subfamilies :=
  PureFormula.all ((ball 0 (infinite_def 7 0)).toPureFormula.imp
    ((hitting_def 6 0).imp (PureFormula.ex ((subset 0 1).toPureFormula.and
      ((hasInjection_def 0 6).and (hits_def 7 0))))))

end HittingSyntax

/-- One sentence expresses in all transitive models that every `ω`-hitting family has a small
hitting subfamily. -/
public theorem SmallHittingSubfamiliesIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M],
      (Satisfies M φ ↔ SmallHittingSubfamiliesIn M) :=
  MillerSyntax.closed HittingSyntax.subfamilies_def SmallHittingSubfamiliesIn fun _ ↦ Iff.rfl

end TopologyByExample.Forcing
