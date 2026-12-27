/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Frame

/-!
# Disks and spheres in a frame complement

The kernel of the splitting projection varies continuously enough for its
closed disk and sphere to be compact invariant subspaces. We use any fixed
norm, as the sphere will later be normalized for the Hermitian norm.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

open Metric
open scoped OnePoint

variable {G : Type} [Group G] {X Y Z : Base G}

namespace Frame

variable {χ : G →* Circle} {j n : ℕ} (F : Frame X χ j n)

/-- The closed unit disk bundle in the kernel of the left inverse. -/
abbrev D : Base G where
  carrier := {t : X × Vec n // F.p t.1 t.2 = 0 ∧ ‖t.2‖ ≤ 1}
  compact := by
    apply (isCompact_iff_compactSpace (s := {t : X × Vec n | F.p t.1 t.2 = 0 ∧ ‖t.2‖ ≤ 1})).mp
    refine ((isCompact_univ (X := X)).prod (isCompact_closedBall (0 : Vec n) 1)).of_isClosed_subset
      ((isClosed_eq F.cont_p continuous_const).inter
        (isClosed_le continuous_snd.norm continuous_const)) ?_
    exact fun t ht ↦ ⟨mem_univ _, mem_closedBall_zero_iff.mpr ht.2⟩
  act g t := ⟨(X.act g t.val.1, (χ g : ℂ) • t.val.2),
    (F.equiv_p g _ _).trans t.property.1, by simpa [norm_smul] using t.property.2⟩
  cont g := ((X.cont g |>.comp continuous_subtypeVal.fst).prodMk
    ((continuous_const (y := (χ g : ℂ))).smul continuous_subtypeVal.snd)).subtype_mk _
  unit t := Subtype.ext (Prod.ext (X.unit _) (by simp))
  mul g h t := Subtype.ext (Prod.ext (X.mul _ _ _) (by simp [mul_smul]))

/-- The sphere in the kernel of the splitting projection. -/
abbrev spherePiece : Base.Piece F.D where
  s := {t | ‖t.val.2‖ = 1}
  closed := isClosed_eq continuous_subtypeVal.snd.norm continuous_const
  stable g t h := by
    change ‖(χ g : ℂ) • t.val.2‖ = 1
    simpa [norm_smul] using (show ‖t.val.2‖ = 1 from h)

/-- Sphere bundle of the frame complement. -/
abbrev S := F.spherePiece.space

/-- Projection to the base of the disk bundle. -/
abbrev projection : Base.Map F.D X :=
  ⟨fun t ↦ t.val.1, continuous_subtypeVal.fst, fun _ _ ↦ rfl⟩

/-- Projection to the base of the sphere bundle. -/
abbrev proj : Base.Map F.S X := F.projection.comp F.spherePiece.incl

/-- Zero section of the disk bundle. -/
def sectionZero : Base.Map X F.D where
  toFun x := ⟨(x, 0), map_zero _, by simp⟩
  cont := (continuous_id.prodMk continuous_const).subtype_mk _
  equiv g x := Subtype.ext <| Prod.ext rfl (smul_zero (χ g : ℂ)).symm

end Frame

end TopologyByExample.MaltsevCompact.K
