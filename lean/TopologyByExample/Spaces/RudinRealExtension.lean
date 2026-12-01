/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinRealcompactTopology
public import TopologyByExample.Spaces.RudinSeparationCone

/-!
# Extension of real functions to the unrestricted Rudin space

The original space is a P-space, so continuous real functions are locally
constant. The previously proved pair-free cone theorem makes each such function
constant on a box below every unrestricted endpoint. These constants agree on
overlapping boxes and give the unique continuous extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped Cardinal Ordinal
open TopologyByExample.RudinDowker

namespace TopologyByExample.RudinRealcompactification

/-- A real-valued continuous function is constant on a cone below each new endpoint. -/
theorem exists_constant_cone (f : C(RudinDowker.Space, ℝ)) (x : Space) :
    ∃ lower : Ambient, ∃ c : ℝ, (∀ n, lower n < x.coord n) ∧
      ∀ y ∈ RudinDowker.box lower x.coord, f y = c := by
  have hlocal (y : RudinDowker.Space) :
      ∃ U : Set RudinDowker.Space, IsOpen U ∧ y ∈ U ∧
        ∀ a ∈ U, ∀ b ∈ U, ¬(f a ≠ f b) := by
    refine ⟨f ⁻¹' {f y}, PSpace.isOpen_fiber f.continuous (f y), rfl, ?_⟩
    intro a ha b hb
    exact not_not.2 (ha.trans hb.symm)
  obtain ⟨l, hl, hfree⟩ := RudinDowker.exists_pair_free_cone x.coord x.cofinalities
    (fun a b ↦ f a ≠ f b) hlocal
  obtain ⟨y, hy⟩ := exists_original_in_box x l hl
  refine ⟨l, f y, hl, ?_⟩
  intro z hz
  exact not_not.1 (hfree z y (fun n ↦ (hz n).2) (fun n ↦ (hy n).2)
    (fun n ↦ (hz n).1) (fun n ↦ (hy n).1))

/-- A chosen lower bound on a constant cone. -/
def extensionLower (f : C(RudinDowker.Space, ℝ)) (x : Space) : Ambient :=
  (exists_constant_cone f x).choose

/-- The value forced by the original function near an unrestricted endpoint. -/
def extensionValue (f : C(RudinDowker.Space, ℝ)) (x : Space) : ℝ :=
  (exists_constant_cone f x).choose_spec.choose

/-- The chosen cone has a strict lower bound and the stated constant value. -/
theorem extension_spec (f : C(RudinDowker.Space, ℝ)) (x : Space) :
    (∀ n, extensionLower f x n < x.coord n) ∧
      ∀ y ∈ RudinDowker.box (extensionLower f x) x.coord, f y = extensionValue f x :=
  (exists_constant_cone f x).choose_spec.choose_spec

/-- The extended value is locally constant on its chosen unrestricted box. -/
theorem extensionValue_eq_of_mem_box (f : C(RudinDowker.Space, ℝ)) {x y : Space}
    (hy : y ∈ box (extensionLower f x) x.coord) : extensionValue f y = extensionValue f x := by
  let l : Ambient := fun n ↦ max (extensionLower f x n) (extensionLower f y n)
  obtain ⟨z, hz⟩ := exists_original_in_box y l
    (fun n ↦ max_lt (hy n).1 ((extension_spec f y).1 n))
  have hzy : z ∈ RudinDowker.box (extensionLower f y) y.coord :=
    fun n ↦ ⟨(le_max_right _ _).trans_lt (hz n).1, (hz n).2⟩
  have hzx : z ∈ RudinDowker.box (extensionLower f x) x.coord :=
    fun n ↦ ⟨(le_max_left _ _).trans_lt (hz n).1, ((hz n).2).trans (hy n).2⟩
  exact ((extension_spec f y).2 z hzy).symm.trans ((extension_spec f x).2 z hzx)

/-- The forced real-valued extension is continuous. -/
theorem continuous_extensionValue (f : C(RudinDowker.Space, ℝ)) :
    Continuous (extensionValue f) := by
  rw [continuous_iff_continuousAt]
  intro x
  have hnb : box (extensionLower f x) x.coord ∈ 𝓝 x :=
    (isOpen_box _ _).mem_nhds (fun n ↦ ⟨(extension_spec f x).1 n, le_rfl⟩)
  have he : extensionValue f =ᶠ[𝓝 x] fun _ ↦ extensionValue f x :=
    mem_of_superset hnb fun _ hy ↦ extensionValue_eq_of_mem_box f hy
  exact tendsto_const_nhds.congr' he.symm

/-- The continuous extension as a bundled map. -/
def realExtension (f : C(RudinDowker.Space, ℝ)) : C(Space, ℝ) :=
  ⟨extensionValue f, continuous_extensionValue f⟩

/-- Restriction of the extension is the given function. -/
theorem realExtension_inclusion (f : C(RudinDowker.Space, ℝ)) (x : RudinDowker.Space) :
    realExtension f (inclusion x) = f x := by
  exact ((extension_spec f (inclusion x)).2 x
    (fun n ↦ ⟨(extension_spec f (inclusion x)).1 n, le_rfl⟩)).symm

/-- The original space is C-embedded in the unrestricted space. -/
theorem exists_real_extension (f : C(RudinDowker.Space, ℝ)) :
    ∃ g : C(Space, ℝ), ∀ x, g (inclusion x) = f x :=
  ⟨realExtension f, realExtension_inclusion f⟩

/-- Density makes each real-valued continuous extension unique. -/
theorem real_extension_unique (f : C(RudinDowker.Space, ℝ)) (g : C(Space, ℝ))
    (hg : ∀ x, g (inclusion x) = f x) : g = realExtension f := by
  apply ContinuousMap.coe_injective
  exact denseRange_inclusion.equalizer g.continuous (realExtension f).continuous
    (funext fun x ↦ (hg x).trans (realExtension_inclusion f x).symm)

end TopologyByExample.RudinRealcompactification
