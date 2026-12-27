/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.CrossingStep
public import TopologyByExample.Theorems.CellLike.LoopedResolution
public import TopologyByExample.Theorems.CellLike.CellSphere

/-!
# Stages of the cohomology test

At stage i the space carries a map from the sphere, a basis
over the current image algebra, and a realization with the
same kernel as the differential after i loopings. Record the
compatibility of one step with the free resolution.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Adams

open Generators

variable {m i : ℕ}

/-- The i-th diagonal free system. -/
abbrev diagonal (m i : ℕ) := system m i i

/-- The generators to be killed at this step. -/
abbrev source (m i : ℕ) := system m i (i + 1)

theorem source_starts (m i : ℕ) : (source m i).Starts (m + 1) := by
  have h := starts m i (i + 1)
  rwa [show m + (i + 1) - i = m + 1 by omega] at h

theorem diagonal_starts (m i : ℕ) : (diagonal m i).Starts m := by
  have h := starts m i i
  rwa [Nat.add_sub_cancel] at h

theorem boundary_zero (m i n : ℕ) (x : (system m i (i + 2)).V n) :
    (incoming m i i).atDegree n ((incoming m i (i + 1)).atDegree n x) = 0 := by
  rw [← Map.comp_at]
  exact congrArg (fun u ↦ u.atDegree n x) ((stage m i).consecutive (i + 1))

/-- A single stage with its inductive invariants. -/
structure Floor (m i : ℕ) where
  /-- The stage. -/
  space : SSet.{0}
  finite : FiniteLevels space
  /-- The reference map from the sphere. -/
  k : Sphere m ⟶ space
  /-- Operations on the classes defining the next extension. -/
  A : (source m i).Values space
  /-- Basis over the current image algebra. -/
  W : Family space (Finset Unit)
  base : (W.pull k).Basis
  free : A.FreeOver W
  kernel : A.Kernel (incoming m i i)

/-- Agreement of the next realization with the given differential over the product. -/
structure Agrees {S B E : SSet.{0}} {P R : Generators} {k : S ⟶ B} {f : E ⟶ B}
    {A : P.Values B} (C : Crossing f A k) (D : R.loop.Values E) (v : R.Map P) : Prop where
  along : ∀ n x, act C.rho (D.val n x) =
    act (snd S P.loop.space) (P.loop.universal.val n (v.loop.atDegree n x))

theorem step {S B E : SSet.{0}} {P Q R : Generators} {k : S ⟶ B} {f : E ⟶ B}
    {A : P.Values B} {I : Type*} {W : Family B I} {u : P.Map Q} {v : R.Map P}
    (C : Crossing f A k) (hp : P.Starts 2) (hu : A.Kernel u)
    (hc : ∀ n x, u.atDegree n (v.atDegree n x) = 0) (hx : ∀ n, Fills v u n)
    (ha : A.FreeOver W) (hw : (W.pull k).Basis) (hf : W.LocallyFinite) (s : Simplex 0 ⟶ S) :
    ∃ D : R.loop.Values E, D.Kernel v.loop ∧ D.FreeOver (W.pull f) ∧ Agrees C D v := by
  obtain ⟨D, hd, hf', he⟩ := C.next (v := v) hp hu hc hx ha hw hf s
  exact ⟨D, hd, hf', ⟨he⟩⟩

/-- Compatibility of the principal extension with the next stage. -/
structure Bond (X : Floor m i) (Y : Floor m (i + 1)) where
  /-- Forget the last coordinate. -/
  map : Y.space ⟶ X.space
  /-- The extension and the chosen product over the sphere. -/
  extension : Crossing map X.A X.k
  lift : Y.k = extension.nextMap
  along : Agrees extension Y.A (incoming m i (i + 1))

theorem Floor.exists_bond (hm : 0 < m) (X : Floor m i) :
    ∃ Y : Floor m (i + 1), Nonempty (Bond X Y) := by
  obtain ⟨E, f, ⟨C⟩⟩ := Crossing.exists_extension (source_starts m i) X.A X.k
  have hp : (source m i).Starts 2 :=
    fun j ↦ (Nat.succ_le_succ hm).trans (source_starts m i j)
  have hf := (X.W.locallyFinite_iff).mpr (FiniteDegrees.of_finite _)
  obtain ⟨D, hd, hf', he⟩ := step (v := incoming m i (i + 1)) C hp X.kernel
    (boundary_zero m i) (fill m i) X.free X.base hf (Sphere.point m)
  let Y : Floor m (i + 1) :=
    ⟨E, C.finite X.finite, C.nextMap, D, X.W.pull f, C.base_next X.base, hf', hd⟩
  exact ⟨Y, ⟨⟨f, C, rfl, he⟩⟩⟩

end Adams

end TopologyByExample.CellLike
