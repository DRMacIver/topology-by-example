/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UniformSpikes

/-!
# Homeomorphisms of a uniform hedgehog

Permute the arms and apply either of two transformations to heights.
For continuity at a pole the two transformations must agree there,
sending the pole to another collapsed level. The same neighbourhood
of the pole then controls both transformations.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Equiv unitInterval

namespace TopologyByExample.UniformSpikes

open Filter

variable (J : Type) (s : Bool)

/-- A permutation of the arms and two compatible changes of height. -/
structure Change where
  /-- Where each arm is sent. -/
  perm : Perm J
  /-- Which height map to use on each source arm. -/
  choose : J → Bool
  /-- The two reparametrisations of the interval. -/
  level : Bool → I ≃ₜ I
  compatible : ∀ b t, width s (level b t) = 0 ↔ width s t = 0
  agree : ∀ b c t, width s t = 0 → level b t = level c t

namespace Change

variable {J s} (a : Change J s)

/-- The inverse action uses the original choice on the preimage arm. -/
def reverse : Change J s where
  perm := a.perm.symm
  choose j := a.choose (a.perm.symm j)
  level b := (a.level b).symm
  compatible b t := by
    rw [← a.compatible b ((a.level b).symm t), Homeomorph.apply_symm_apply]
  agree b c t ht := by
    apply (a.level c).injective
    have hm : width s ((a.level b).symm t) = 0 := by
      rw [← a.compatible b ((a.level b).symm t), Homeomorph.apply_symm_apply, ht]
    rw [a.agree c b _ hm, Homeomorph.apply_symm_apply, Homeomorph.apply_symm_apply]

/-- Act using a representative of a point. -/
def move (x : Space J s) : Space J s :=
  let i := Classical.choose (exists_arm J s x)
  arm J s (a.perm i) (a.level (a.choose i) (height J s x))

theorem move_arm (j : J) (t : I) :
    a.move (arm J s j t) = arm J s (a.perm j) (a.level (a.choose j) t) := by
  let i := Classical.choose (exists_arm J s (arm J s j t))
  have : ∃ u, arm J s i u = arm J s j t := Classical.choose_spec (exists_arm J s _)
  obtain ⟨u, hu⟩ := this
  have ht : u = t := congrArg (height J s) hu
  subst u
  change arm J s (a.perm i) (a.level (a.choose i) t) = _
  by_cases hw : width s t = 0
  · rw [a.agree _ (a.choose j) _ hw]
    exact collapse J s _ _ ((a.compatible _ _).mpr hw)
  rw [show i = j from slice_injective J s hw hu]

theorem continuous_move : Continuous a.move := by
  rw [continuous_iff_continuousAt]
  intro x
  obtain ⟨j, t, rfl⟩ := exists_arm J s x
  by_cases hw : width s t = 0
  · intro K hk
    rw [a.move_arm] at hk
    have hu := uniform_pole J s (a.perm j) ((a.compatible _ _).mpr hw) hk
    have hev : ∀ᶠ u in 𝓝 t, ∀ b : Bool, ∀ i, arm J s i (a.level b u) ∈ K := by
      refine eventually_all.mpr fun b ↦ ?_
      rw [a.agree (a.choose j) b t hw] at hu
      exact (a.level b).continuous.continuousAt.eventually hu
    have hf : ∀ᶠ y in 𝓝 (arm J s j t), ∀ b : Bool, ∀ i,
        arm J s i (a.level b (height J s y)) ∈ K :=
      ((continuous_height J s).continuousAt (x := arm J s j t)).eventually hev
    exact hf.mono fun y hy ↦ hy _ _
  let f := (arm J s (a.perm j)) ∘ (a.level (a.choose j)) ∘ (height J s)
  have hc : Continuous f := (continuous_arm J s _).comp
    ((a.level _).continuous.comp (continuous_height J s))
  apply hc.continuousAt.congr
  filter_upwards [(open_strip J s j).mem_nhds ((mem_strip _ _ _ _ _).mpr ⟨rfl, hw⟩)]
    with y hy
  rw [← arm_of_mem J s hy, a.move_arm]
  rfl

theorem inverse : LeftInverse a.reverse.move a.move := by
  intro x
  obtain ⟨j, t, rfl⟩ := exists_arm J s x
  rw [a.move_arm, a.reverse.move_arm]
  simp [reverse]

/-- The induced homeomorphism. -/
def act : Space J s ≃ₜ Space J s where
  toFun := a.move
  invFun := a.reverse.move
  left_inv := a.inverse
  right_inv x := by
    obtain ⟨j, t, rfl⟩ := exists_arm J s x
    rw [a.reverse.move_arm, a.move_arm]
    simp [reverse]
  continuous_toFun := a.continuous_move
  continuous_invFun := a.reverse.continuous_move

theorem act_arm (j : J) (t : I) :
    a.act (arm J s j t) = arm J s (a.perm j) (a.level (a.choose j) t) := a.move_arm j t

end Change

theorem compatible (e : I ≃ₜ I) (h0 : e 0 = 0) (h1 : e 1 = 1) (t : I) :
    width s (e t) = 0 ↔ width s t = 0 := by
  rw [width_zero, width_zero, ← h0, ← h1, e.injective.eq_iff, e.injective.eq_iff, h0, h1]

/-- Simultaneous height change with an arbitrary permutation. -/
def transform (p : Perm J) (e : I ≃ₜ I) (h0 : e 0 = 0) (h1 : e 1 = 1) : Change J s where
  perm := p
  choose _ := false
  level _ := e
  compatible _ := compatible s e h0 h1
  agree _ _ _ _ := rfl

open Classical in
/-- Change heights on a single arm. -/
def single (i : J) (e : I ≃ₜ I) (h0 : e 0 = 0) (h1 : e 1 = 1) : Change J s where
  perm := .refl _
  choose j := decide (j = i)
  level b := if b then e else Homeomorph.refl _
  compatible b t := by
    cases b
    · exact Iff.rfl
    exact compatible s e h0 h1 t
  agree b c t ht := by
    rcases (width_zero _ _).mp ht with rfl | ⟨-, rfl⟩ <;>
      cases b <;> cases c <;> simp [h0, h1]

theorem single_arm (i : J) (e : I ≃ₜ I) (h0 : e 0 = 0) (h1 : e 1 = 1) (t : I) :
    (single J s i e h0 h1).act (arm J s i t) = arm J s i (e t) := by
  simp [Change.act_arm, single]

theorem single_else {i j : J} (hi : j ≠ i) (e : I ≃ₜ I) (h0 : e 0 = 0) (h1 : e 1 = 1) (t : I) :
    (single J s i e h0 h1).act (arm J s j t) = arm J s j t := by
  simp [Change.act_arm, single, hi]

end TopologyByExample.UniformSpikes
