/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Kunneth.Cross

/-!
# Naturality of the singular cross product

The chain equation on product maps descends to the homology classes
of products. No choice of cycle representatives occurs in the result.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.Kunneth

open CWComplexes.Hopf

universe u

set_option linter.concreteInstances false

variable [ChainCoefficients]

open CWComplexes.Hopf.Splitting

variable {X Y X' Y' : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  [TopologicalSpace X'] [TopologicalSpace Y']

theorem map_include (f : C(X, X')) (n : ℕ) (x : Z X n) :
    ∃ y : Z X' n, includeCycle X' n y = cyclesMap (singMap f) (includeCycle X n x) ∧
      q X' n y = singularHomologyMap 𝕜 f n (q X n x) := by
  obtain ⟨y, hy, hq⟩ := map_cycle X f n x
  refine ⟨y, Subtype.ext ?_, hq⟩
  change incl X' n y.val = (singMap f).app (incl X n x.val)
  rw [singMap_incl, hy]

theorem map_readClass (f : C(X, X')) (n : ℕ) (z : Cycles (sing X))
    (hz : z.val ∈ G (sing X).g n) :
    singularHomologyMap 𝕜 f n (readClass X n z) =
      readClass X' n (cyclesMap (singMap f) z) := by
  obtain ⟨y, hy, hq⟩ := map_include f n (projectCycle X n z)
  rw [include_project X n z hz] at hy
  rw [← hy, readClass_include, hq]
  rfl

theorem cyclesMap_tensor (f : C(X, X')) (g : C(Y, Y'))
    (x : Cycles (sing X)) (y : Cycles (sing Y)) :
    cyclesMap (singMap (f.prodMap g)) (cyclesMap (forward X Y) (tensorCycle x y)) =
      cyclesMap (forward X' Y')
        (tensorCycle (cyclesMap (singMap f) x) (cyclesMap (singMap g) y)) :=
  Subtype.ext (forward_map X Y f g x.val y.val).symm

/-- The singular cross product is natural in both arguments. -/
theorem gradedCross_natural (f : C(X, X')) (g : C(Y, Y')) (i j : ℕ)
    (x : SingularHomology 𝕜 X i) (y : SingularHomology 𝕜 Y j) :
    singularHomologyMap 𝕜 (f.prodMap g) (i + j) (gradedCross X Y i j x y) =
      gradedCross X' Y' i j (singularHomologyMap 𝕜 f i x) (singularHomologyMap 𝕜 g j y) := by
  obtain ⟨u, rfl⟩ := onto X i x
  obtain ⟨v, rfl⟩ := onto Y j y
  obtain ⟨u', hu, he⟩ := map_include f i u
  obtain ⟨v', hv, hg⟩ := map_include g j v
  rw [← he, ← hg, gradedCross_apply, gradedCross_apply, hu, hv]
  let z := cyclesMap (forward X Y) (tensorCycle (includeCycle X i u) (includeCycle Y j v))
  have hz : z.val ∈ G (sing (X × Y)).g (i + j) :=
    (forward X Y).g (tens_mem _ _ (incl_mem X i u.val) (incl_mem Y j v.val))
  exact (map_readClass (f.prodMap g) (i + j) z hz).trans
    (congrArg (readClass (X' × Y') (i + j)) (cyclesMap_tensor f g _ _))

end TopologyByExample.Kunneth
