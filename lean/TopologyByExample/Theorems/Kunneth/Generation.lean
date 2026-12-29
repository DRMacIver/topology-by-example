/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Kunneth.Splitting

/-!
# Generating homology by cross products

For spaces with projective homology, every class in the product
is represented by a sum of tensors of projected chains of the
appropriate total degree.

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

variable (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]
  [∀ n, Module.Projective 𝕜 (SingularHomology 𝕜 X n)]
  [∀ n, Module.Projective 𝕜 (SingularHomology 𝕜 Y n)]

/-- Send a tensor chain to homology by projecting to cycles first. -/
def assemble (n : ℕ) : V (SX X × SX Y) →ₗ[𝕜] SingularHomology 𝕜 (X × Y) n :=
  ((readClass (X × Y) n).comp (cyclesMap (forward X Y))).comp (project X Y)

theorem assemble_tens (i j : ℕ) (x : ConcreteChain 𝕜 X i) (y : ConcreteChain 𝕜 Y j) :
    assemble X Y (i + j) (tens (incl X i x) (incl Y j y)) =
      gradedCross X Y i j ((splitting X).p i x) ((splitting Y).p j y) := by
  unfold assemble
  rw [LinearMap.comp_apply, project_tens]
  exact cross_representative X Y i j _ _

theorem assemble_cycle (n : ℕ) (z : Cycles (tensor (sing X) (sing Y))) :
    assemble X Y n z.val = readClass (X × Y) n (cyclesMap (forward X Y) z) := by
  have h := (projection X Y).dh z.val
  rw [show (tensor (sing X) (sing Y)).d z.val = 0 from z.property, map_zero, add_zero] at h
  symm
  apply readClass_congr (X × Y) n _ (cyclesMap (forward X Y) (project X Y z.val))
    (w := (forward X Y).app ((projection X Y).h z.val))
  rw [(forward X Y).d, h, map_sub]
  rfl

/-- Every class comes from a homogeneous tensor chain of the same degree. -/
theorem assemble_surjective (n : ℕ) (z : SingularHomology 𝕜 (X × Y) n) :
    ∃ w ∈ G (tensor (sing X) (sing Y)).g n, assemble X Y n w = z := by
  obtain ⟨c, rfl⟩ := onto (X × Y) n z
  let x := includeCycle (X × Y) n c
  let y := cyclesMap (reverse X Y) x
  refine ⟨y.val, (reverse X Y).g (incl_mem _ n c.val), ?_⟩
  rw [assemble_cycle]
  obtain ⟨w, hw⟩ := forward_reverse X Y (x := x.val) x.property
  exact (readClass_congr _ n _ x hw).trans (readClass_include _ _ c)

/-- Cross products generate integral homology if both factors have
projective homology, and likewise over any commutative coefficient ring. -/
theorem generated_by_cross (S : ∀ n, Submodule 𝕜 (SingularHomology 𝕜 (X × Y) n))
    (hs : ∀ i j x y, gradedCross X Y i j x y ∈ S (i + j)) (n : ℕ) :
    ⊤ ≤ S n := by
  intro z _
  obtain ⟨w, hw, rfl⟩ := assemble_surjective X Y n z
  refine glin hw (by simp) (fun a b ha hb ↦ ?_) (fun r a ha ↦ ?_) ?_
  · rw [map_add]
    exact (S n).add_mem ha hb
  · rw [map_smul]
    exact (S n).smul_mem _ ha
  · rintro ⟨⟨i, x⟩, ⟨j, y⟩⟩ hn
    change i + j = n at hn
    subst n
    rw [← tens_e, ← incl_e, ← incl_e, assemble_tens]
    exact hs _ _ _ _

end TopologyByExample.Kunneth
