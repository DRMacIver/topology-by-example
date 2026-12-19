/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWFreeMods
public import TopologyByExample.Theorems.CWTorus

/-!
# Marking two exchanged vertices over a topological group

Run a path from the identity to a different element and back while reflecting
the height. The endpoints are exchanged over the same vertex and the middle
level is moved by translation. This works even with a single vertex in the
given cell structure and needs no element of order two.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Topology Set
open scoped unitInterval

namespace TopologyByExample.CWGPrism

open CWComplexes CWManifolds Wild CWFreeMods

private def bump (t : I) : I :=
  ⟨4 * t.val * (1 - t.val), mul_nonneg (mul_nonneg (by norm_num) t.property.1)
    (sub_nonneg.mpr t.property.2), by nlinarith [sq_nonneg (2 * t.val - 1)]⟩

private theorem continuous_bump : Continuous bump := by
  unfold bump
  fun_prop

private theorem bump_zero : bump 0 = 0 := Subtype.ext (by norm_num [bump])

private theorem bump_one : bump 1 = 0 := Subtype.ext (by norm_num [bump])

private theorem bump_mid {t : I} (h : unitInterval.symm t = t) : bump t = 1 := by
  have ht : 1 - t.val = t.val := congrArg Subtype.val h
  apply Subtype.ext
  simp only [bump, show t.val = 1 / 2 by linarith]
  norm_num

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

private def reflect {g : G} (γ : Path 1 g) : G × I ≃ₜ G × I where
  toFun p := (γ (bump p.2) * p.1, unitInterval.symm p.2)
  invFun p := ((γ (bump (unitInterval.symm p.2)))⁻¹ * p.1, unitInterval.symm p.2)
  left_inv p := by simp
  right_inv p := by simp
  continuous_toFun := ((γ.continuous.comp (continuous_bump.comp continuous_snd)).mul
    continuous_fst).prodMk (unitInterval.continuous_symm.comp continuous_snd)
  continuous_invFun := ((γ.continuous.comp (continuous_bump.comp
    (unitInterval.continuous_symm.comp continuous_snd))).inv.mul continuous_fst).prodMk
      (unitInterval.continuous_symm.comp continuous_snd)

private theorem moves {g : G} (hg : g ≠ 1) (γ : Path 1 g) (p : G × I) :
    reflect γ p ≠ p := by
  intro h
  have he : γ (bump p.2) * p.1 = p.1 := congrArg Prod.fst h
  rw [bump_mid (congrArg Prod.snd h), γ.target] at he
  exact hg (mul_right_cancel (he.trans (one_mul _).symm))

attribute [local instance] unitInterval_cwComplexSpace unitInterval_dimAtMostOne
  PolishSpaces.unitInterval_contractible

variable (G) [Nontrivial G] [PathConnectedSpace G] [h : CWComplexSpace G] [CompactSpace G]

/-- A prism over a compact connected nontrivial CW group has the two marked
vertices required for both symmetric and asymmetric attachments. -/
theorem pair : Pair (G × I) := by
  have := h.t2
  have := topologicalGroup_homogeneous G
  let c := Classical.choice h.cw
  let i := Classical.choice (cwComplex_exists_zeroCell c 1)
  obtain ⟨a, j, k, hj, hk⟩ := Prism.markedPair c i i
  obtain ⟨g, hg⟩ := exists_ne (1 : G)
  obtain ⟨γ⟩ := PathConnectedSpace.joined (1 : G) g
  refine ⟨a, j, k, reflect γ, ?_, ?_, moves hg γ, ?_⟩
  · rw [hj, hk]
    simp [reflect, bump_zero]
  · rw [hj, hk]
    simp [reflect, bump_one]
  · rw [hj]
    exact (finiteStabilizerOrbits_of_homogeneous _).prod
      (finiteStabilizerOrbits_of_dimAtMostOne 0)

end TopologyByExample.CWGPrism
