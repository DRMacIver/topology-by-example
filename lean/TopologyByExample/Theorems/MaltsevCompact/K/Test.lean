/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.FrameInjection

/-!
# Relative K with a pointed coefficient space

A pointed compact coefficient space whose relative groups are killed
by seven gives a family of tests for equivariant maps. Relative
injectivity is preserved by composition and holds at every frame step
with the stated condition on the character.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

variable {G : Type} [Group G] {X Y Z : Base G}

/-- A compact pointed coefficient space yielding seven-torsion relative groups. -/
structure Test (G : Type) [Group G] where
  /-- The coefficient space. -/
  Z : Base G
  /-- The basepoint. -/
  z : Z
  fixed : ∀ g, Z.act g z = z
  killed : ∀ (X : Base G) (a : K₀ (X.prod Z)), pull (Base.sectionAt (Y := Z) X fixed) a = 0 →
    7 • a = 0

namespace Test

variable (T : Test G)

/-- Evaluate at the basepoint. -/
abbrev evaluate (X : Base G) := pull (Base.sectionAt (Y := T.Z) X T.fixed)

/-- Relative injectivity of the map on degree-zero K. -/
def Preserves (f : Base.Map Y X) : Prop :=
  ∀ a : K₀ (X.prod T.Z), T.evaluate X a = 0 → pull (f.across T.Z) a = 0 → a = 0

theorem identity (X : Base G) : T.Preserves (Base.ident X) := by
  intro a _ h
  exact (pull_ident _).symm.trans h

theorem evaluate_pull (f : Base.Map Y X) (a : K₀ (X.prod T.Z)) :
    T.evaluate Y (pull (f.across T.Z) a) = pull f (T.evaluate X a) := by
  unfold evaluate
  rw [← pull_comp, ← pull_comp]
  rfl

theorem Preserves.comp {T : Test G} {f : Base.Map Y X} {g : Base.Map Z Y}
    (hf : T.Preserves f) (hg : T.Preserves g) : T.Preserves (f.comp g) := by
  intro a ha he
  apply hf a ha
  apply hg
  · rw [T.evaluate_pull, ha, map_zero]
  · rw [← pull_comp]
    exact he

theorem sphere_step {χ : G →* Circle} {j n : ℕ} [Finite G] (F : Frame X χ j n)
    (ho : ScalarOrder χ n) (hj : j < n) : T.Preserves F.proj :=
  fun _ hb he ↦ F.product_injective ho hj T.fixed (T.killed X) hb he

end Test

end TopologyByExample.MaltsevCompact.K
