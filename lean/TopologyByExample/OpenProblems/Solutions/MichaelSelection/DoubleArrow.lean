/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
import TopologyByExample.Spaces.DoubleArrow
import Mathlib.Topology.ContinuousMap.Bounded.Normed

/-!
# A nonseparable obstruction to continuous selection in the kernel of a functional

The Banach space of continuous functions on the double arrow has no weak-star-to-norm
continuous choice of a nonzero vector in the kernel of each nonzero functional.
Parametrize a small part of its dual by differences of evaluations plus a multiple of a
third evaluation. This parameter space is separable. The selected functions therefore agree
at some pair of distinct points, since countably many real functions cannot separate a
nonmetrizable compact space. Perturbing the difference at that pair forces its selected
function to vanish at every point.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public noncomputable section

open Set Topology TopologicalSpace Function BoundedContinuousFunction

namespace TopologyByExample.OpenProblems.Solutions.MichaelSelection

private abbrev K := DoubleArrow
private abbrev B := K →ᵇ ℝ
private abbrev L := B →L[ℝ] ℝ

private theorem separates {a b : K} (h : a ≠ b) : ∃ g : B, g a ≠ g b := by
  obtain ⟨f,hf,hne⟩ := separatesPoints_continuous_of_t35Space h
  exact ⟨mkOfCompact ⟨f,hf⟩,hne⟩

private theorem equal_pair {J : Type} [Countable J] (g : J → B) :
    ∃ a b : K, a ≠ b ∧ ∀ j, g j a = g j b := by
  by_contra! hn
  let e (x : K) (j : J) := g j x
  have hi : Injective e := by
    intro x y h
    by_contra hxy
    obtain ⟨j,hj⟩ := hn x y hxy
    exact hj (congrFun h j)
  have hc : Continuous e := continuous_pi fun j ↦ (g j).continuous
  exact DoubleArrow.not_metrizableSpace (hc.isClosedEmbedding hi).isEmbedding.metrizableSpace

private theorem infiniteDim : Opit1GeneralContinuaAlgCp.IsInfiniteDimRealSpace B := by
  classical
  intro F
  obtain ⟨a,b,hab,he⟩ := equal_pair (fun v : F ↦ v.val)
  obtain ⟨g,hg⟩ := separates hab
  refine ⟨g, fun c h ↦ hg ?_⟩
  rw [h]
  change (evalCLM ℝ a) _ = (evalCLM ℝ b) _
  simp [map_sum, he]

private abbrev Pair := {q : K × K // q.1 ≠ q.2}
private abbrev Param := Pair × K × ℝ

private def evalDiff (p : Param) : L :=
  evalCLM ℝ p.1.val.1 - evalCLM ℝ p.1.val.2 + p.2.2 • evalCLM ℝ p.2.1

private theorem evalDiff_apply (p : Param) (g : B) :
    evalDiff p g = g p.1.val.1 - g p.1.val.2 + p.2.2 * g p.2.1 := rfl

private theorem evalDiff_ne (p : Param) : evalDiff p ≠ 0 := by
  intro h
  have ht := DFunLike.congr_fun h (1 : B)
  simp [evalDiff_apply] at ht
  obtain ⟨g,hg⟩ := separates p.1.property
  have h' := DFunLike.congr_fun h g
  rw [evalDiff_apply] at h'
  simp only [ht, zero_mul, add_zero, zero_apply] at h'
  exact hg (sub_eq_zero.mp h')

private abbrev weak : TopologicalSpace L := ⨅ b : B, induced (fun u : L ↦ u b) inferInstance

private theorem continuous_diff : @Continuous Param L _ weak evalDiff := by
  apply continuous_iInf_rng.mpr
  intro b
  apply continuous_induced_rng.mpr
  change Continuous (fun p : Param ↦ b p.1.val.1 - b p.1.val.2 + p.2.2 * b p.2.1)
  fun_prop

/-- The unqualified weak-star assertion in the 1990 Remark 3.9 has a counterexample. -/
theorem negative_as_printed :
    ¬ Opit1GeneralContinuaAlgCp.MichaelWeakStarNormNonzeroAnnihilatorSelection := by
  intro H
  obtain ⟨f,hf,hval⟩ := H B inferInstance infiniteDim
  let : TopologicalSpace L := weak
  let F (p : Param) : B := f ⟨evalDiff p, evalDiff_ne p⟩
  have hF : Continuous F := hf.comp (continuous_diff.subtype_mk _)
  have hsep : ∃ a b : K, a ≠ b := by
    obtain ⟨a,b,hab,-⟩ := equal_pair (fun _ : Unit ↦ (0 : B))
    exact ⟨a,b,hab⟩
  obtain ⟨a₀,b₀,h₀⟩ := hsep
  let : Nonempty Pair := ⟨⟨(a₀,b₀),h₀⟩⟩
  let : SeparableSpace Pair :=
    (isOpen_ne_fun continuous_fst continuous_snd).isOpenEmbedding_subtypeVal.separableSpace
  let s := denseSeq Param
  obtain ⟨a,b,hab,hagree⟩ := equal_pair fun n ↦ F (s n)
  have he (p : Param) : F p a = F p b := by
    exact congrFun ((denseRange_denseSeq Param).equalizer
      ((evalCLM ℝ a).continuous.comp hF) ((evalCLM ℝ b).continuous.comp hF) (funext hagree)) p
  let q : Pair := ⟨(a,b),hab⟩
  let v (z : K) (t : ℝ) : Param := (q,z,t)
  have hzero (z : K) : F (v z 0) z = 0 := by
    have hc : Continuous (fun t ↦ F (v z t) z) :=
      (evalCLM ℝ z).continuous.comp (hF.comp (continuous_const.prodMk
        (continuous_const.prodMk continuous_id)))
    have eq (t : ℝ) (ht : t ≠ 0) : F (v z t) z = 0 := by
      have h := (hval ⟨evalDiff (v z t),evalDiff_ne _⟩).2
      change F (v z t) a - F (v z t) b + t * F (v z t) z = 0 at h
      rw [he, sub_self, zero_add] at h
      exact (mul_eq_zero.mp h).resolve_left ht
    exact (isClosed_eq hc continuous_const).closure_subset_iff.mpr
      (show ({0}ᶜ : Set ℝ) ⊆ {t | F (v z t) z = 0} from fun t ht ↦ eq t ht)
      (by simp : (0 : ℝ) ∈ closure ({0}ᶜ : Set ℝ))
  apply (hval ⟨evalDiff (v a 0), evalDiff_ne _⟩).1
  ext z
  have hz : evalDiff (v a 0) = evalDiff (v z 0) := by simp [evalDiff,v]
  change f ⟨evalDiff (v a 0),_⟩ z = 0
  simpa only [F, ← hz] using hzero z

end TopologyByExample.OpenProblems.Solutions.MichaelSelection
