/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaJoins.Refinements
import all TopologyByExample.Theorems.UniverseProperties.TowerlessCompactum
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Uniform preservation of overlap tests under common refinements

Fewer than 𝔥 tall ideals have tall intersection. The exact ideal
formula allows extra topologies satisfying α₁ up to the bound 𝔟.
The same argument applies to every restriction on overlaps stable
under taking subsequences.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha

open CardinalCharacteristics

open TallIdeal

variable {I : Type} {X : Type*} [TopologicalSpace X] {x : X} {s : ℕ → Set X}
    {T : I → TopologicalSpace X}

/-- The infinite members of any tall row ideal form a dense open
family for almost inclusion. -/
theorem rowIdeal.dense {q : Portion} (hs : Rows x s) (ht : Tall (rowIdeal q x s)) :
    DenseOpenFamily {J | J.Infinite ∧ J ∈ rowIdeal q x s} := by
  refine ⟨fun _ h ↦ h.1, ?_, ?_⟩
  · rintro J ⟨-, hj⟩ K hk hkj
    exact ⟨hk, lower (fun _ h ↦ or_iff_not_imp_left.mpr fun h' ↦ ⟨h, h'⟩)
      (union hj (finite hs (almostSubset_iff.mp hkj)))⟩
  intro J hj
  obtain ⟨K, hk, hi, hK⟩ := ht J hj
  exact ⟨K, ⟨hi, hK⟩, hk⟩

/-- At a common array, concurrence of the tallness conditions below
𝔥 suffices. Individual α₁ conditions are exempt from the 𝔥 bound. -/
theorem JointConvergence.tall (h : JointConvergence x T) (hi : #I < boundingNumber)
    (hh : #{i | ¬@Selects X (T i) .one x} < distributivityNumber)
    (hs : Rows x s) (ht : ∀ i, Tall (@rowIdeal X (T i) .cofinite x s)) :
    Tall (rowIdeal .cofinite x s) := by
  let L := {i | ¬@Selects X (T i) .one x}
  let G (i : L) := {J | J.Infinite ∧ J ∈ @rowIdeal X (T i) .cofinite x s}
  have hg (i : L) : DenseOpenFamily (G i) := by
    have hr := h.rows hs i
    let := T i
    exact rowIdeal.dense hr (ht i)
  intro J hj
  obtain ⟨K, ⟨hK, hk⟩, hks⟩ := (denseOpenFamily_iInter hh hg).2.2 J hj
  refine ⟨K, hks, hK, ?_⟩
  rw [h.cofinite hi (fun n ↦ (hs n).1)]
  refine mem_iInter.mpr fun i ↦ ?_
  by_cases hi : i ∈ L
  · exact (hk ⟨i, hi⟩).2
  have ho : @Selects X (T i) .one x := not_not.mp hi
  obtain ⟨A, -, -, -, ha, hc⟩ := ho s (h.rows hs i) (by simp)
  exact ⟨A, ha, fun n _ ↦ hc n⟩

/-- Joint convergence preserves α₁.₅ below 𝔥, allowing up to
fewer than 𝔟 extra systems with α₁. -/
theorem JointConvergence.half (h : JointConvergence x T) (hi : #I < boundingNumber)
    (hh : #{i | ¬@Selects X (T i) .one x} < distributivityNumber)
    (ht : ∀ i, @Selects X (T i) .half x) : Selects .half x := by
  apply half_iff_tall.mpr
  intro s hs hd
  exact h.tall hi hh hs fun i ↦
    (@half_iff_tall X (T i) x).mp (ht i) s (h.rows hs i) hd

/-- Every cofinite overlap test stable under taking subsequences
has the same preservation bounds. -/
theorem JointConvergence.halfFor (h : JointConvergence x T) (hi : #I < boundingNumber)
    (hh : #{i | ¬@Selects X (T i) .one x} < distributivityNumber)
    {P : (ℕ → Set X) → Prop}
    (hp : ∀ s, P s → ∀ b : ℕ → ℕ, Injective b → P (s ∘ b))
    (ht : ∀ i, @HalfFor X (T i) x P) : HalfFor x P := by
  apply (halfFor_iff_tall hp).mpr
  intro s hs hd
  refine h.tall hi hh hs fun i ↦ ?_
  have hr := h.rows hs i
  let := T i
  exact (halfFor_iff_tall hp).mp (ht i) s hr hd

end TopologyByExample.Alpha
