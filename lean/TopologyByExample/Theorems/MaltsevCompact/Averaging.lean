/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Cosets
public import TopologyByExample.Theorems.MaltsevCompact.Quaternions

/-!
# Averaging a cyclic action on the hyperspace of compact sets

Extend a sphere-valued function from the singletons to a quaternion-valued
function on the entire hyperspace. A finite cyclic average transforms by
the specified left multiplier and is nonzero on every singleton.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact

open Quaternion

variable {G : Type} [TopologicalSpace G] [Group G] [IsTopologicalGroup G]
  {m : ℕ} {c : G} {s : Q}

theorem translate_mul (x y : G) (A : NonemptyCompacts G) :
    translate (x * y) A = translate x (translate y A) := by
  apply NonemptyCompacts.ext
  simp only [translate, NonemptyCompacts.coe_map, image_image, mul_assoc]

theorem translate_singleton (x y : G) : translate x {y} = {x * y} := by
  apply NonemptyCompacts.ext
  simp [translate]

private def avg (m : ℕ) (c : G) (s : Q) (f : NonemptyCompacts G → ℍ)
    (A : NonemptyCompacts G) :=
  ∑ i ∈ Finset.range m, (((s ^ i)⁻¹ : Q) : ℍ) * f (translate (c ^ i) A)

private theorem continuous_avg {f : NonemptyCompacts G → ℍ} (hf : Continuous f) :
    Continuous (avg m c s f) :=
  continuous_finsetSum _ fun _ _ ↦ continuous_const.mul (hf.comp
    (continuous_translate.comp (continuous_const.prodMk continuous_id)))

private theorem avg_rotate (hc : c ^ m = 1) (hs : s ^ m = 1)
    (f : NonemptyCompacts G → ℍ) (A : NonemptyCompacts G) :
    avg m c s f (translate c A) = s * avg m c s f A := by
  let g : ℕ → ℍ := fun i ↦ (((s ^ i)⁻¹ : Q) : ℍ) * f (translate (c ^ i) A)
  have e : g m = g 0 := by simp only [g, hc, hs, pow_zero]
  have hsum : (∑ i ∈ Finset.range m, g (i + 1)) = ∑ i ∈ Finset.range m, g i := by
    apply add_right_cancel (b := g 0)
    rw [← Finset.sum_range_succ', Finset.sum_range_succ, e]
  change _ = s * ∑ i ∈ Finset.range m, g i
  rw [← hsum, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  have h : s * (s ^ (i + 1))⁻¹ = (s ^ i)⁻¹ := by
    rw [pow_succ, mul_inv_rev, mul_inv_cancel_left]
  unfold g
  rw [← translate_mul, ← pow_succ, ← mul_assoc]
  exact congrArg (fun z : Q ↦ (z : ℍ) * f (translate (c ^ (i+1)) A)) h.symm

private theorem avg_singleton {F : G → Q} (he : ∀ w, F (c * w) = s * F w)
    {f : NonemptyCompacts G → ℍ} (hf : ∀ w, f {w} = F w) (x : G) :
    avg m c s f {x} = m • (F x : ℍ) := by
  have h (i : ℕ) : F (c ^ i * x) = s ^ i * F x := by
    induction i with
    | zero => simp
    | succ i ih => rw [pow_succ', mul_assoc, he, ih, ← mul_assoc, ← pow_succ']
  have eq (i : ℕ) : (((s ^ i)⁻¹ : Q) : ℍ) * f (translate (c ^ i) {x}) = F x := by
    rw [translate_singleton, hf, h]
    exact congrArg Subtype.val (inv_mul_cancel_left (s ^ i) (F x))
  simp only [avg, eq, Finset.sum_const, Finset.card_range]

/-- A multiplier-equivariant function on the hyperspace, nonvanishing on singletons. -/
theorem average_extension [CompactSpace G] [T2Space G] (hm : 0 < m)
    (hc : c ^ m = 1) (hs : s ^ m = 1) {F : G → Q} (hf : Continuous F)
    (he : ∀ w, F (c * w) = s * F w) :
    ∃ A : NonemptyCompacts G → ℍ, Continuous A ∧ (∀ x, A {x} ≠ 0) ∧
      ∀ K, A (translate c K) = s * A K := by
  let g : C(G, Fin 4 → ℝ) := ⟨_, quaternionChart.continuous.comp hf.subtypeVal⟩
  obtain ⟨u, hu⟩ := ContinuousMap.exists_extension
    NonemptyCompacts.isClosedEmbedding_singleton g
  let f := quaternionChart.symm ∘ u
  have e (x : G) : f {x} = F x := (congrArg quaternionChart.symm
    (show u {x} = quaternionChart (F x) from DFunLike.congr_fun hu x)).trans
      (quaternionChart.symm_apply_apply (F x))
  refine ⟨avg m c s f, continuous_avg (quaternionChart.symm.continuous.comp u.continuous),
    fun x ↦ ?_, avg_rotate hc hs _⟩
  rw [avg_singleton he e, ← Nat.cast_smul_eq_nsmul ℝ]
  exact smul_ne_zero (Nat.cast_ne_zero.mpr hm.ne') (ne_zero_Q _)

end TopologyByExample.MaltsevCompact
