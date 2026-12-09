/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TreeLike.PeriodicPointFree.Main

/-!
# The factor space of the small-displacement example

The space and maps of the proof of Theorem 4.2 of P. Minc, *A tree-like continuum admitting
fixed point free maps with arbitrarily small trajectories*, Topology Appl. 46 (1992), 99-106, are
built from a tree-like continuum with a fixed-point-free self-map and a closed nonempty set mapped
into itself by that map (`Product`). The paper uses for this its variants `B_j` of Bellamy's
continuum with the sets `Z_j`. Here the factor is instead the continuum `Xm` with the self-map
`fm` without periodic points formalized for TBE-OP-0122, TBE-OP-2075 and TBE-OP-2518
(`PeriodicPointFree`, whose key ingredients are the agents' own), and the set is `Zm`, the fibre
over the base point, on which `fm` acts by the shift `rm`. This choice of factor is the agents'
own.

The facts recorded for the product construction:
* `fm_ne`: `fm` has no fixed point;
* `isClosed_Zm`, `mapsTo_fm_Zm`, `ζm_mem`: `Zm` is closed, mapped into itself, and contains `ζm`;
* `σX_surjective`, `σX_mono`, `σX_sep`: the tree maps `σX k` are surjective, each determines the
  previous one, and together they separate points (the three facts behind `hasTreeCovers_Xm`);
* `finite_image_σX_Zm`: each `σX k` takes finitely many values on `Zm`, namely base vertices of
  the legs of the first lap, one for each cell.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

namespace TopologyByExample.TreeLike.SmallDisplacement

open TopologyByExample.TreeLike.PeriodicPointFree

/-- The fibre of `Xm` over the base point: the points with parameters `(z, 0, a0)`. -/
def Zm : Set Xm := Set.range fun z : Hm ↦ Φx wm (z, 0, a0)

/-- A chosen point of `Zm`. -/
def ζm : Xm := Φx wm (Classical.arbitrary Hm, 0, a0)

/-- `ζm` lies in `Zm`. -/
theorem ζm_mem : ζm ∈ Zm := ⟨_, rfl⟩

/-- `Zm` is closed. -/
theorem isClosed_Zm : IsClosed Zm :=
  (isCompact_range ((Φx wm).continuous.comp (continuous_id.prodMk continuous_const))).isClosed

/-- `fm` maps `Zm` into itself. -/
theorem mapsTo_fm_Zm : Set.MapsTo fm Zm Zm := by
  rintro _ ⟨z, rfl⟩
  exact ⟨rm z, (fbar_iterate_a0 rm wm rm_wm 1 z).symm⟩

/-- `fm` has no fixed point. -/
theorem fm_ne (x : Xm) : fm x ≠ x := fm_no_periodic 1 one_pos x

/-- The tree maps on `Xm` are surjective. -/
theorem σX_surjective (k : ℕ) : Function.Surjective (σX k) := by
  intro y
  obtain ⟨p, rfl⟩ := σt_surjective k y
  exact ⟨Φx wm p, σX_Φx k p⟩

/-- Each tree map on `Xm` determines the previous one. -/
theorem σX_mono (k : ℕ) (x x' : Xm) (h : σX (k + 1) x = σX (k + 1) x') : σX k x = σX k x' := by
  obtain ⟨p, rfl⟩ := Φx_surjective wm x
  obtain ⟨p', rfl⟩ := Φx_surjective wm x'
  rw [σX_Φx, σX_Φx] at h ⊢
  exact σt_mono h

/-- The tree maps on `Xm` separate points. -/
theorem σX_sep (x x' : Xm) (hne : x ≠ x') : ∃ k, σX k x ≠ σX k x' := by
  obtain ⟨⟨z, s, a⟩, rfl⟩ := Φx_surjective wm x
  obtain ⟨⟨z', s', a'⟩, rfl⟩ := Φx_surjective wm x'
  by_contra hall
  push Not at hall
  refine hne ((Φx_eq_iff wm).mpr ((Φ_eq_iff wm).mpr (σt_sep fun k ↦ ?_)))
  exact (σX_Φx k _).symm.trans ((hall k).trans (σX_Φx k _))

/-- Each tree map takes finitely many values on `Zm`: the value at `(z, 0, a0)` depends only on the
cell of `z`. -/
theorem finite_image_σX_Zm (k : ℕ) : (σX k '' Zm).Finite := by
  refine (Set.finite_range fun c : tmC k ↦ (⟨(tmD k).tmLegPt (tmLap k a0) c
    ((0 : unitInterval) : ℝ), StarChainData.tmLegPt_mem _ _ (0 : unitInterval).property⟩ :
      tmT k)).subset ?_
  rintro _ ⟨_, ⟨z, rfl⟩, rfl⟩
  exact ⟨tmCellOf k z, (σX_Φx k (z, 0, a0)).symm⟩

end TopologyByExample.TreeLike.SmallDisplacement
