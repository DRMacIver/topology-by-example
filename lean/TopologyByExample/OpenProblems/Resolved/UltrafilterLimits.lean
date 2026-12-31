/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.AllUltrafilters
public import TopologyByExample.Theorems.DeltaReal

/-!
# Lower limits and ultrafilter limits of sets

A lower limit lies in every free ultrafilter limit of the sequence,
in the sense of inclusion. Apply the δ property to the downward closure
of a family stable under ultrafilter limits.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.UltrafilterLimits

open TopologicalSpace

open SelectionPrinciples SpmAndArxivSurveys

/-- The δ property implies the ultrafilter variant for every free ultrafilter. -/
theorem delta_limit {X : Type} [TopologicalSpace X] (h : GerlitsNagyDelta X)
    (p : Ultrafilter ℕ) (hp : (p : Filter ℕ) ≤ cofinite) (U : Set (Set X))
    (hu : U ∈ omegaCovers X) (V : Set (Set X)) (hv : U ⊆ V)
    (hlim : ∀ f : ℕ → Set X, (∀ n, f n ∈ V) →
      {x | {n | x ∈ f n} ∈ (p : Filter ℕ)} ∈ V) : univ ∈ V := by
  let D := {A : Set X | ∃ B ∈ V, A ⊆ B}
  have hd : U ⊆ D := fun A ha ↦ ⟨A, hv ha, Subset.rfl⟩
  obtain ⟨B, hb, hs⟩ := h U hu D hd (by
    intro f hf
    choose g hg he using hf
    refine ⟨_, hlim g hg, fun x hx ↦ ?_⟩
    obtain ⟨m, hm⟩ := mem_iUnion.mp hx
    apply hp
    rw [Nat.cofinite_eq_atTop]
    exact eventually_atTop.mpr ⟨m, fun n hn ↦ he n (mem_iInter.mp hm ⟨n, hn⟩)⟩)
  exact univ_subset_iff.mp hs ▸ hb

/-- TBE-OP-3757 fails under CH. The δ-set without the γ-property
cannot have the γ property for every free ultrafilter. -/
theorem not_all_gamma (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    ¬ TsabanForAllPDeltaPImpliesGammaP := by
  obtain ⟨X, hd, hn⟩ := DeltaExample.exists_real hCH
  exact fun h ↦ hn (AllUltrafilters.op2635 hCH X (h X (delta_limit hd)))

end TopologyByExample.OpenProblems.Resolved.UltrafilterLimits
