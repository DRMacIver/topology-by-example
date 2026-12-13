/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedJKLM
public import TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness
public import TopologyByExample.Spaces.KModifiedHewittCorkscrew

/-!
# TBE-OP-5641: K-modified Hewitt corkscrew is not countably compact

Choosing one ordinary point `⟨⟨⟨r, 0, Niemytzki.axisPt 0⟩⟩⟩` per corkscrew index `r : ℝ` gives a
continuum-sized subset of `KModifiedHewittCorkscrew.Base` all of whose subsets are closed in
`Base`. Because `KModifiedHewittCorkscrew.Space` carries a finer topology (`continuous_toBase`),
all subsets of this set remain closed in `Space`, obstructing countable compactness. This is a
short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5641

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness

/-- Canonical injection of `ℝ` into `KModifiedHewittCorkscrew.Space` picking one ordinary point
per corkscrew copy. -/
def axisSample (r : ℝ) : KModifiedHewittCorkscrew.Space :=
  ⟨⟨⟨r, 0, Niemytzki.axisPt 0⟩⟩⟩

/-- `axisSample` is injective. -/
theorem axisSample_injective : Function.Injective axisSample := fun _ _ h ↦
  congrArg (fun x : KModifiedHewittCorkscrew.Space ↦ x.toBase.toPoint.index) h

/-- Every subset of `range axisSample` is closed in `KModifiedHewittCorkscrew.Space`. -/
theorem isClosed_of_subset_range_axisSample {T : Set KModifiedHewittCorkscrew.Space}
    (hT : T ⊆ range axisSample) : IsClosed T := by
  have hbase_cl : IsClosed (KModifiedHewittCorkscrew.Space.toBase '' T) := by
    rw [HewittCondensedBernsteinNiemytzki.isClosed_iff]
    intro i
    have hsub : HewittCondensedBernsteinNiemytzki.copy KModifiedHewittCorkscrew.attachOffSeq i ⁻¹'
        (KModifiedHewittCorkscrew.Space.toBase '' T) ⊆
        {DoubleJones.Space.neg, DoubleJones.Space.pos,
          DoubleJones.Space.point 0 (Niemytzki.axisPt 0)} := by
      intro t ht
      cases t with
      | neg => exact Or.inl rfl
      | pos => exact Or.inr (Or.inl rfl)
      | point k y =>
        obtain ⟨x, hxT, hx⟩ := ht
        obtain ⟨r, rfl⟩ := hT hxT
        have hp : (⟨r, 0, Niemytzki.axisPt 0⟩ : HewittCondensedBernsteinNiemytzki.Point) =
            ⟨i, k, y⟩ := congrArg HewittCondensedBernsteinNiemytzki.Condensed.toPoint hx
        have hk : (0 : ℤ) = k := congrArg HewittCondensedBernsteinNiemytzki.Point.level hp
        have hy : Niemytzki.axisPt 0 = y :=
          congrArg HewittCondensedBernsteinNiemytzki.Point.coord hp
        exact Or.inr (Or.inr (by subst hk hy; rfl))
    exact (((Set.finite_singleton _).insert _).insert _).subset hsub |>.isClosed
  have hpre : T = KModifiedHewittCorkscrew.Space.toBase ⁻¹'
      (KModifiedHewittCorkscrew.Space.toBase '' T) :=
    (preimage_image_eq T fun _ _ h ↦ KModifiedHewittCorkscrew.Space.ext h).symm
  rw [hpre]
  exact hbase_cl.preimage KModifiedHewittCorkscrew.continuous_toBase

/-- TBE-OP-5641: `KModifiedHewittCorkscrew.Space` is not countably compact. -/
theorem disproved : ¬ FrontierMined.PartialMatchKModifiedHewittCorkscrewHasCountablyCompact := by
  intro h
  have : CountablyCompactSpace KModifiedHewittCorkscrew.Space := h
  have hfin : (range axisSample).Finite :=
    finite_of_forall_isClosed fun _ hT ↦ isClosed_of_subset_range_axisSample hT
  exact Set.infinite_range_of_injective axisSample_injective hfin

end TopologyByExample.OpenProblems.Solutions.TbeOp5641
