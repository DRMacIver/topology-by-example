/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TreeLike.PeriodicPointFree.MincInstance
public import TopologyByExample.OpenProblems.Solutions.TreeLike.PeriodicPointFree.TreeMaps
public import TopologyByExample.OpenProblems.Solutions.TreeLike.PeriodicPointFree.TopTools

/-!
# A tree-like continuum with a self-map without periodic points

The continuum `Xm` of `MincInstance` is tree-like: the maps `σt k` onto finite trees descend to
`Xm` (they respect the identifications made by `Φ`, `Φ_eq_iff`), are surjective, each determines
the previous one, and together they separate the points of `Xm`; so `Xm` has tree covers
(`hasTreeCovers_of_separating`). Its self-map `fm` has no periodic points (`fm_no_periodic`).
This answers negatively three catalogue questions: whether every self-map of a tree-like
continuum has a periodic point (TBE-OP-0122 and TBE-OP-2075), and whether every homeomorphism of
one does (TBE-OP-2518, through the natural extension of `fm` restricted to its eventual image,
`not_all_three_of_ppf`).

These questions were answered negatively by P. Minc, *A periodic point free homeomorphism of a
tree-like continuum*, Trans. Amer. Math. Soc. 348 (1996), no. 4, 1487-1519, Theorem 5.32, whose
introduction cites them (pp. 1487-1493 and the final propositions were read directly). That
construction is not formalized here: its building blocks are quoted from P. Minc, *A tree-like
continuum admitting fixed point free maps with arbitrarily small trajectories*, Topology Appl. 46
(1992), 99-106, a modification of D. P. Bellamy, *A tree-like continuum without the fixed-point
property*, Houston J. Math. 6 (1980), 1-13, and neither of those papers was obtained. The proof
here follows instead the plan of the construction in P. Minc, *A weakly chainable tree-like
continuum without the fixed point property*, Trans. Amer. Math. Soc. 351 (1999), no. 3,
1109-1121, §§2-4 (read in full), which gives, for each `j`, a map with no periodic points of
period at most `j`. The bonds of varying degree of the base, the fibre (the itinerary space `Hm`
with its maps `rm` and `wm`, which replace ingredients quoted there from the 1992 paper), the
parametrisation of the space without quotients and the simplified tree maps are the agents' own;
they make the map free of periodic points of every period. They are not claimed as new and have
not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

namespace TopologyByExample.TreeLike.PeriodicPointFree

open TopologyByExample.OpenProblems

/-- The map `σt k`, read on the fibre type `Hm`. -/
def σm (k : ℕ) : C(Hm × unitInterval × A, tmT k) := σt k

/-- The map `σm k` respects the identifications made by `Φ`. -/
theorem σm_respects (k : ℕ) (p p' : Hm × unitInterval × A) (h : Φ wm p = Φ wm p') :
    σm k p = σm k p' := by
  obtain ⟨z, s, a⟩ := p
  obtain ⟨z', s', a'⟩ := p'
  rcases (Φ_eq_iff wm).mp h with h | ⟨hs, hs', hd⟩ | ⟨hs, hs', hz, -, he, ha, hw⟩
  · rw [h]
  · exact σt_eq_of_dEnd k hs hs' hd
  · exact σt_eq_of_eEnd k hs hs' hz he ha hw

/-- The tree map `σt k` descended to `Xm`. -/
def σX (k : ℕ) : C(Xm, tmT k) := descend wm (σm k) (σm_respects k)

/-- `σX k` is `σt k` read through `Φ`. -/
theorem σX_Φx (k : ℕ) (p : Hm × unitInterval × A) : σX k (Φx wm p) = σt k p :=
  descend_Φx wm (σm k) (σm_respects k) p

/-- The continuum `Xm` has tree covers. -/
theorem hasTreeCovers_Xm : HasTreeCovers Xm := by
  refine hasTreeCovers_of_separating σX (fun k y ↦ ?_) (fun k x x' h ↦ ?_) (fun x x' hne ↦ ?_)
    tmT_hasTreeCovers
  · obtain ⟨p, rfl⟩ := σt_surjective k y
    exact ⟨Φx wm p, σX_Φx k p⟩
  · obtain ⟨p, rfl⟩ := Φx_surjective wm x
    obtain ⟨p', rfl⟩ := Φx_surjective wm x'
    rw [σX_Φx, σX_Φx] at h ⊢
    exact σt_mono h
  · obtain ⟨⟨z, s, a⟩, rfl⟩ := Φx_surjective wm x
    obtain ⟨⟨z', s', a'⟩, rfl⟩ := Φx_surjective wm x'
    by_contra hall
    push Not at hall
    refine hne ((Φx_eq_iff wm).mpr ((Φ_eq_iff wm).mpr (σt_sep fun k ↦ ?_)))
    exact (σX_Φx k _).symm.trans ((hall k).trans (σX_Φx k _))

/-- The continuum `Xm` is a tree-like continuum. -/
theorem isTreeLikeContinuum_Xm : Opit1GeneralContinuaAlgCp.IsTreeLikeContinuum Xm :=
  isTreeLikeContinuum_of_hasTreeCovers hasTreeCovers_Xm

/-- The three periodic-point questions all have negative answers. -/
theorem not_periodicPoint_questions :
    ¬ PearlTopologyProceedings2.Lewis35EdwardsTreeLikeHomeoHasPeriodicPoint ∧
      ¬ PearlTopologyProceedings2.Lewis35EdwardsTreeLikeSelfMapHasPeriodicPoint ∧
      ¬ Opit1GeneralContinuaAlgCp.CookIngramLelekTreeLikePeriodicPoint :=
  not_all_three_of_ppf isTreeLikeContinuum_Xm fm fm_no_periodic

/-- TBE-OP-0122: not every self-map of a tree-like continuum has a periodic point. -/
theorem not_cookIngramLelekTreeLikePeriodicPoint :
    ¬ Opit1GeneralContinuaAlgCp.CookIngramLelekTreeLikePeriodicPoint :=
  not_periodicPoint_questions.2.2

/-- TBE-OP-2075: not every self-map of a tree-like continuum has a periodic point. -/
theorem not_lewis35EdwardsTreeLikeSelfMapHasPeriodicPoint :
    ¬ PearlTopologyProceedings2.Lewis35EdwardsTreeLikeSelfMapHasPeriodicPoint :=
  not_periodicPoint_questions.2.1

/-- TBE-OP-2518: not every homeomorphism of a tree-like continuum has a periodic point. -/
theorem not_lewis35EdwardsTreeLikeHomeoHasPeriodicPoint :
    ¬ PearlTopologyProceedings2.Lewis35EdwardsTreeLikeHomeoHasPeriodicPoint :=
  not_periodicPoint_questions.1

end TopologyByExample.TreeLike.PeriodicPointFree
