/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteWeak
public import TopologyByExample.Theorems.ComponentHomology
import all TopologyByExample.Theorems.WeakSphere

/-!
# Homotopy and homology of Hausdorff spaces without simple closed curves

Every path component is weakly contractible. A based cube of positive
dimension lies in the path component of its base point, so its contraction
there gives a contraction in the whole space. This also implies vanishing
of positive singular homology, even when the path components are not open.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set
open scoped unitInterval

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A weakly contractible path component has trivial positive homotopy
groups even when the based cubes are taken in the ambient space. -/
theorem LocalHomotopy.subsingleton_homotopyGroup_of_weak_pathComponent {x : X}
    (h : LocalHomotopy.WeakContractible (pathComponent x)) (n : ℕ) (hn : 0 < n) :
    Subsingleton (HomotopyGroup.Pi n X x) := by
  have : NeZero n := ⟨hn.ne'⟩
  let y : pathComponent x := ⟨x, mem_pathComponent_self x⟩
  let i : C(pathComponent x, X) := ⟨Subtype.val, continuous_subtypeVal⟩
  have trivial (p : GenLoop (Fin n) X x) : GenLoop.Homotopic p GenLoop.const := by
    have hv (t : Fin n → I) : p.val t ∈ pathComponent x := by
      have : PathConnectedSpace I := isPathConnected_iff_pathConnectedSpace.mp
        ((convex_Icc (0 : ℝ) 1).isPathConnected (nonempty_Icc.mpr zero_le_one))
      exact (isPathConnected_range p.val.continuous).subset_pathComponent
        ⟨0, p.property _ ⟨0, Or.inl rfl⟩⟩ (mem_range_self t)
    let q : GenLoop (Fin n) (pathComponent x) y :=
      ⟨⟨fun t ↦ ⟨p.val t, hv t⟩, p.val.continuous.subtype_mk _⟩,
        fun t ht ↦ Subtype.ext (p.property t ht)⟩
    exact ContinuousMap.HomotopicRel.comp_continuousMap (LocalHomotopy.based h y n q) i
  exact ⟨fun a b ↦ Quotient.inductionOn₂ a b fun p q ↦
    Quotient.sound ((trivial p).trans (trivial q).symm)⟩

namespace NoSimpleClosedCurve

variable [T2Space X] (h : NoSimpleClosedCurve X)

include h

/-- Each path component of a Hausdorff space without a circle is weakly contractible. -/
theorem weakContractible_pathComponent (x : X) :
    LocalHomotopy.WeakContractible (pathComponent x) := by
  have : PathConnectedSpace (pathComponent x) :=
    isPathConnected_iff_pathConnectedSpace.mp isPathConnected_pathComponent
  let i : C(pathComponent x, X) := ⟨Subtype.val, continuous_subtypeVal⟩
  exact PolishSpaces.weakContractible_of_no_circle fun e he ↦
    h (i.comp e) (Subtype.val_injective.comp he)

/-- All positive homotopy groups vanish. -/
theorem subsingleton_homotopyGroup (x : X) (n : ℕ) (hn : 0 < n) :
    Subsingleton (HomotopyGroup.Pi n X x) :=
  LocalHomotopy.subsingleton_homotopyGroup_of_weak_pathComponent
    (h.weakContractible_pathComponent x) n hn

/-- The fundamental group at each base point is trivial. -/
theorem subsingleton_fundamentalGroup (x : X) : Subsingleton (FundamentalGroup X x) := by
  have := h.subsingleton_homotopyGroup x 1 one_pos
  exact (HomotopyGroup.pi1EquivFundamentalGroup (x := x)).symm.injective.subsingleton

/-- The fundamental groups are finite. -/
theorem finiteFundamentalGroup : FiniteFundamentalGroupSpace X :=
  ⟨fun x ↦ by have := h.subsingleton_fundamentalGroup x; infer_instance⟩

/-- The fundamental groups are torsion-free. -/
theorem torsionFreeFundamentalGroup : TorsionFreeFundamentalGroupSpace X :=
  ⟨fun x _ _ _ _ ↦ (h.subsingleton_fundamentalGroup x).elim _ _⟩

/-- A Hausdorff space with no simple closed curve is aspherical. -/
theorem aspherical : AsphericalSpace X :=
  ⟨fun x n hn ↦ h.subsingleton_homotopyGroup x n (by omega)⟩

/-- Positive singular homology vanishes over any commutative ring. -/
theorem subsingleton_singularHomology (R : Type) [CommRing R] (n : ℕ) :
    Subsingleton (SingularHomology R X (n + 1)) :=
  ComponentHomology.vanishing h.subsingleton_homotopyGroup R n

/-- The first integral homology group vanishes. -/
theorem trivialFirstHomology : TrivialFirstHomologySpace X :=
  ⟨h.subsingleton_singularHomology ℤ 0⟩

/-- All integral homology groups are torsion-free. -/
theorem torsionFreeHomology : TorsionFreeHomologySpace X := by
  have := h.aspherical
  have := h.finiteFundamentalGroup
  have := h.torsionFreeFundamentalGroup
  exact ComponentHomology.torsionFree

end NoSimpleClosedCurve

end TopologyByExample
