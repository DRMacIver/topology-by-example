/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.PowerMatrix
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.Topology.MetricSpace.Pseudo.Basic

/-!
# A dimension obstruction for embeddings of finite powers

Assume a family of coordinates is diagonal for every operator apart
from countably many exceptions. Suppose also that a set is separable
exactly when only countably many coordinates are nonzero on it. For an
embedding, any vector whose image vanishes on the common good coordinates
must lie in a separable subspace. Outside its coordinate support a kernel
vector of the corresponding scalar matrix would contradict this fact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.BanachCK

/-- Biorthogonal vectors and the support criterion for separability
force the reverse inequality for embeddings. -/
theorem card_le_of_isEmbedding_power {𝕜 E A I J : Type*} [NontriviallyNormedField 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E] [Fintype I] [Fintype J]
    (u : A → E →L[𝕜] 𝕜) (ha : ¬Countable A)
    (hu : ∀ a, ∃ z, u a z = 1 ∧ ∀ b, b ≠ a → u b z = 0)
    (hs : ∀ S : Set E, IsSeparable S ↔ {a : A | ∃ x ∈ S, u a x ≠ 0}.Countable)
    (hd : ∀ T : E →L[𝕜] E, ∃ C : Set A, C.Countable ∧
      ∀ a ∉ C, ∃ c : 𝕜, ∀ x, u a (T x) = c * u a x)
    (T : (I → E) →L[𝕜] (J → E)) (ht : IsEmbedding T) :
    Fintype.card I ≤ Fintype.card J := by
  obtain ⟨C, hc, he⟩ := exists_matrix_at_coordinates u hd T
  let S := {x : E | ∀ a ∉ C, u a x = 0}
  have hS : IsSeparable S := (hs S).mpr (hc.mono (by
    rintro a ⟨x, hx, h⟩
    exact by_contra fun hn ↦ h (hx a hn)))
  let U := T ⁻¹' {y : J → E | ∀ j, y j ∈ S}
  have hU : IsSeparable U := ht.isSeparable_preimage (isSeparable_pi fun _ ↦ hS)
  let D (i : I) := {a : A | ∃ y ∈ (fun x : I → E ↦ x i) '' U, u a y ≠ 0}
  have hD (i : I) : (D i).Countable := (hs _).mp (hU.image (continuous_apply i))
  obtain ⟨a, h⟩ : ∃ a, a ∉ C ∪ ⋃ i, D i := by
    by_contra! h
    exact ha (countable_univ_iff.mp ((hc.union (countable_iUnion hD)).mono fun x _ ↦ h x))
  obtain ⟨M, hm⟩ := he a (fun hx ↦ h (Or.inl hx))
  obtain ⟨z, hz, hz'⟩ := hu a
  have hi : Injective M := by
    refine (injective_iff_map_eq_zero M).mpr fun v hv ↦ ?_
    let x : I → E := fun i ↦ v i • z
    have hvx : u a ∘ x = v := funext fun i ↦ by simp [x, hz]
    have hx : x ∈ U := by
      intro j b hb
      have hzero : u b ∘ T x = 0 := by
        by_cases hba : b = a
        · subst b
          rw [hm, hvx, hv]
        obtain ⟨N, hn⟩ := he b hb
        have hb' : u b ∘ x = 0 := funext fun i ↦ by simp [x, hz' b hba]
        rw [hn, hb', map_zero]
      exact congrFun hzero j
    funext i
    by_contra hne
    exact h (Or.inr (mem_iUnion.mpr ⟨i, x i, ⟨x, hx, rfl⟩,
      fun heq ↦ hne ((congrFun hvx i).symm.trans heq)⟩))
  simpa only [Module.finrank_pi] using LinearMap.finrank_le_finrank_of_injective hi

end TopologyByExample.BanachCK
