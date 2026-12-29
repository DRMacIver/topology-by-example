/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AlphaModels.HittingIn
public import TopologyByExample.Forcing.AlphaModels.HittingSubfamilies
import TopologyByExample.Forcing.Principles.BoundingContinuum
import TopologyByExample.Forcing.Principles.Sentences
import TopologyByExample.Forcing.Principles.SmallHitting

/-!
# Sentences for small hitting subfamilies

We give two bounds for the size of hitting subfamilies of `ω`-hitting families, at most `ℵ₁` and
strictly less than the bounding number. Each principle is given by one sentence in all transitive
models, and in the universe it has its usual meaning.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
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
    rw [unbounded_omega_iff]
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

open Cardinal CardinalCharacteristics

private theorem hitting_subfamilies_iff {p : ZFSet.{0} → Prop} {q : Cardinal.{0} → Prop}
    (hp : ∀ G : Set (Set ℕ), p (P.subsetCode G) ↔ q (#G)) :
    (∀ H ∈ V, (∀ B ∈ H, IsInfiniteSubOmega B) → OmegaHittingIn V H →
      ∃ G ∈ V, G ⊆ H ∧ p G ∧ HittingIn V G) ↔
    (∀ H : Set (Set ℕ), (∀ B ∈ H, B.Infinite) → OmegaHitting H →
      ∃ G ⊆ H, q (#G) ∧ Hitting G) := by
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
    exact ⟨G, subfamily_iff.mp hg, (hp G).mp hc, hittingIn_iff.mp ht⟩
  · intro h H _ hi hh
    have hH : H ⊆ powersetIn V ZFSet.omega := fun b hb ↦ mem_powersetIn_univ.mpr (hi b hb).1
    obtain ⟨H, rfl⟩ := (P.pow.mem_iff _).mp (mem_powersetIn_univ.mpr hH)
    obtain ⟨G, hg, hc, ht⟩ := h H ((inf H).mp hi) (hitting_iff.mp hh)
    exact ⟨_, mem_univ _, subfamily_iff.mpr hg, (hp G).mpr hc, hittingIn_iff.mpr ht⟩

/-- In the universe the internal principle is the principle for families of sets of naturals. -/
public theorem SmallHittingSubfamiliesIn.univ_iff :
    SmallHittingSubfamiliesIn (univ : Set ZFSet.{0}) ↔ SmallHittingSubfamilies :=
  hitting_subfamilies_iff (p := fun G ↦ HasInjectionIn V G (aleph1In V))
    (q := fun c ↦ c ≤ ℵ₁) fun _ ↦ P.small_iff

/-- One sentence expresses in all transitive models that every `ω`-hitting family has a small
hitting subfamily. -/
public theorem SmallHittingSubfamiliesIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M],
      (Satisfies M φ ↔ SmallHittingSubfamiliesIn M) :=
  HasSentence.of_uniform (by
    unfold SmallHittingSubfamiliesIn OmegaHittingIn HittingIn; uform_auto)

/-- In the universe, a hitting subfamily is required to have cardinality below `𝔟`. -/
public theorem HittingBelowBoundingIn.univ_iff :
    HittingBelowBoundingIn (univ : Set ZFSet.{0}) ↔ HittingBelowBounding := by
  refine hitting_subfamilies_iff (p := BelowBoundingIn V) (q := fun c ↦ c < boundingNumber) ?_
  intro G
  unfold BelowBoundingIn V
  rw [forall_unboundedIn_univ_iff]
  simp only [hasInjectionIn_univ_iff, card_codeNatFunFamily, P.card_subsetCode, not_le]
  constructor
  · intro h
    obtain ⟨F, hf, hc⟩ := exists_unbounded_cardinal_eq
    exact (h F hf).trans_eq hc
  · exact fun h _ hf ↦ h.trans_le hf.boundingNumber_le

/-- One sentence expresses the existence of hitting subfamilies below `𝔟`. -/
public theorem HittingBelowBoundingIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M],
      (Satisfies M φ ↔ HittingBelowBoundingIn M) :=
  HasSentence.of_uniform (by
    unfold HittingBelowBoundingIn OmegaHittingIn HittingIn BelowBoundingIn IsUnboundedIn
    uform_auto)

end TopologyByExample.Forcing
