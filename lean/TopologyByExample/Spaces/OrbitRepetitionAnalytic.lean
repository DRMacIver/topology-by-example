/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrbitRepetition
public import TopologyByExample.Theorems.CompactlyAnalyticGroupable
import Mathlib.Topology.MetricSpace.Polish

/-!
# K-analytic repetition spaces

A discrete pair of indices witnesses each visit to a closed piece of an
orbit. The whole sequence of choices belongs to a Polish space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrbitRepetition

/-- Every orbit is a countable union of closed sets. -/
def FsigmaOrbits (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ q : Orbit X, IsGδ ((orbit ⁻¹' {q} : Set X)ᶜ)

variable {X : Type*} [TopologicalSpace X]

theorem FsigmaOrbits.pieces (h : FsigmaOrbits X) (q : Orbit X) :
    ∃ f : ℕ → Set X, (∀ n, IsClosed (f n)) ∧ ∀ x, orbit x = q ↔ ∃ n, x ∈ f n := by
  obtain ⟨u, hu, he⟩ := (h q).eq_iInter_nat
  refine ⟨fun n ↦ (u n)ᶜ, fun n ↦ (hu n).isClosed_compl, fun x ↦ ?_⟩
  have he' : orbit ⁻¹' {q} = ⋃ n, (u n)ᶜ := by
    rw [← compl_iInter, ← he, compl_compl]
  change x ∈ orbit ⁻¹' {q} ↔ _
  rw [he', mem_iUnion]

/-- Compact factors with countably many Fσ orbits give K-analytic repetition spaces. -/
theorem compactlyAnalytic [CompactSpace X] [Countable (Orbit X)] (h : FsigmaOrbits X) :
    CompactlyAnalytic (Space X) := by
  choose F hF he using h.pieces
  let S := Orbit X × ℕ → ℕ × ℕ
  let E : Set (S × (ℕ → X)) :=
    {p | ∀ a : Orbit X × ℕ, p.2 (a.2 + (p.1 a).1 + 1) ∈ F a.1 (p.1 a).2}
  have hc : IsClosed E := by
    let D (a : Orbit X × ℕ) (b : ℕ × ℕ) : Set (S × (ℕ → X)) :=
      ((fun p ↦ p.1 a) ⁻¹' {b})ᶜ ∪ (fun p ↦ p.2 (a.2 + b.1 + 1)) ⁻¹' F a.1 b.2
    have hd : E = ⋂ a, ⋂ b, D a b := by
      ext p
      simp only [E, mem_ofPred_eq, D, mem_iInter, mem_union, mem_compl_iff, mem_preimage,
        mem_singleton_iff]
      exact ⟨fun hp a b ↦ or_iff_not_imp_left.mpr fun hn ↦ by
        rw [← not_not.mp hn]
        exact hp a, fun hp a ↦ (hp a (p.1 a)).resolve_left (not_not.mpr rfl)⟩
    rw [hd]
    exact isClosed_iInter fun a ↦ isClosed_iInter fun b ↦
      ((isOpen_discrete _).preimage ((continuous_apply a).comp continuous_fst)).isClosed_compl.union
        ((hF _ _).preimage ((continuous_apply _).comp continuous_snd))
  have hs : CompactlyAnalytic S := .of_polish ⟨inferInstance, inferInstance⟩
  have ht : CompactlyAnalytic (ℕ → X) := .of_sigmaCompact
  have ha : CompactlyAnalytic E :=
    (hs.prod ht).of_isClosedEmbedding hc.isClosedEmbedding_subtypeVal
  have hr (p : E) : Repeats p.val.2 := by
    intro q
    refine infinite_iff_exists_gt.mpr fun n ↦ ?_
    let b := p.val.1 (q, n)
    exact ⟨n + b.1 + 1, (he q _).mpr ⟨b.2, p.property (q, n)⟩, by omega⟩
  let f : E → Space X := fun p ↦ ⟨p.val.2, hr p⟩
  refine ha.image (p := f) (continuous_subtypeVal.snd.subtype_mk _) fun x ↦ ?_
  have hw (a : Orbit X × ℕ) :
      ∃ b : ℕ × ℕ, x.val (a.2 + b.1 + 1) ∈ F a.1 b.2 := by
    obtain ⟨i, hi, hlt⟩ := infinite_iff_exists_gt.mp (x.property a.1) a.2
    obtain ⟨k, hk⟩ := (he _ _).mp hi
    refine ⟨(i - a.2 - 1, k), ?_⟩
    dsimp
    rwa [show a.2 + (i - a.2 - 1) + 1 = i by omega]
  choose s hs' using hw
  exact ⟨⟨(s, x.val), hs'⟩, rfl⟩

end TopologyByExample.OrbitRepetition
