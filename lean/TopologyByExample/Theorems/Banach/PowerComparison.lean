/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Operator.NormedSpace
public import Mathlib.Topology.Algebra.Module.ContinuousLinearMap.PiProd
import Mathlib.Data.Fintype.EquivFin

/-!
# Comparing maps between powers

A coordinate injection gives a split linear surjection between powers
in the opposite direction. For spaces with bounds on embeddings and
dense-range maps this completes the bounds to exact existence criteria
for both kinds of operators, surjections, and isomorphisms.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology Function

namespace TopologyByExample.Banach

variable (𝕜 E : Type*) [NontriviallyNormedField 𝕜] [NormedAddCommGroup E] [NormedSpace 𝕜 E]

/-- Restriction along a coordinate embedding has a bounded linear section. -/
theorem exists_power_retraction {I J : Type*} (e : I ↪ J) :
    ∃ s : (I → E) →L[𝕜] (J → E), ∃ r : (J → E) →L[𝕜] (I → E), LeftInverse r s := by
  classical
  let d (j : J) : (I → E) →L[𝕜] E :=
    if hj : j ∈ Set.range e then ContinuousLinearMap.proj hj.choose else 0
  let s : (I → E) →L[𝕜] (J → E) := ContinuousLinearMap.pi d
  let r : (J → E) →L[𝕜] (I → E) :=
    ContinuousLinearMap.pi fun i ↦ ContinuousLinearMap.proj (e i)
  refine ⟨s, r, fun x ↦ funext fun i ↦ ?_⟩
  have hi : e i ∈ Set.range e := Set.mem_range_self _
  change d (e i) x = x i
  unfold d
  rw [dite_eq_left hi, e.injective hi.choose_spec]
  rfl

/-- Fewer coordinates give a complemented subspace and a quotient. -/
theorem exists_finite_power_retraction {m n : ℕ} (h : m ≤ n) :
    ∃ s : (Fin m → E) →L[𝕜] (Fin n → E), ∃ r : (Fin n → E) →L[𝕜] (Fin m → E),
      LeftInverse r s := exists_power_retraction 𝕜 E (Fin.castLEEmb h)

/-- When embeddings and dense-range operators bound the number of factors,
all four linear comparison questions for finite powers have exact answers. -/
theorem classify_linear_power_maps (h : ∀ m n : ℕ,
    ∀ T : (Fin m → E) →L[𝕜] (Fin n → E), (IsEmbedding T → m ≤ n) ∧ (DenseRange T → n ≤ m))
    (m n : ℕ) :
    let X := Fin m → E
    let Y := Fin n → E
    ((∃ T : X →L[𝕜] Y, IsEmbedding T) ↔ m ≤ n) ∧
      ((∃ T : X →L[𝕜] Y, DenseRange T) ↔ n ≤ m) ∧
      ((∃ T : X →L[𝕜] Y, Surjective T) ↔ n ≤ m) ∧
      (Nonempty (X ≃L[𝕜] Y) ↔ m = n) := by
  have hs (hn : n ≤ m) : ∃ T : (Fin m → E) →L[𝕜] (Fin n → E), Surjective T := by
    obtain ⟨_, r, hr⟩ := exists_finite_power_retraction 𝕜 E hn
    exact ⟨r, hr.surjective⟩
  refine ⟨⟨fun ⟨T, ht⟩ ↦ (h m n T).1 ht, fun hm ↦ ?_⟩,
    ⟨fun ⟨T, ht⟩ ↦ (h m n T).2 ht, fun hn ↦ ?_⟩,
    ⟨fun ⟨T, ht⟩ ↦ (h m n T).2 ht.denseRange, hs⟩, ⟨?_, ?_⟩⟩
  · obtain ⟨s, r, hr⟩ := exists_finite_power_retraction 𝕜 E hm
    exact ⟨s, hr.isEmbedding r.continuous s.continuous⟩
  · obtain ⟨T, ht⟩ := hs hn
    exact ⟨T, ht.denseRange⟩
  · rintro ⟨e⟩
    obtain ⟨hi, hd⟩ := h m n e.toContinuousLinearMap
    exact le_antisymm (hi e.toHomeomorph.isEmbedding) (hd e.surjective.denseRange)
  rintro rfl
  exact ⟨ContinuousLinearEquiv.refl _ _⟩

end TopologyByExample.Banach
