/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TreeLike.TreeCoverOfRefinement
public import TopologyByExample.OpenProblems.Solutions.TreeLike.TreeLikeLimit
public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2

/-!
# The natural extension of a self-map

For a continuous self-map `f` of a space `X`, the *natural extension* `natExt f` is the inverse
limit of the constant inverse sequence `X ← X ← X ← ⋯` with every bonding map `f`, and the *shift*
`(x 0, x 1, …) ↦ (f (x 0), x 0, x 1, …)` is a self-homeomorphism of it, with inverse
`(x 0, x 1, …) ↦ (x 1, x 2, …)` (`shift`). The coordinate `0` of the `n`-th iterate of the shift is
`f^[n]` of the coordinate `0` (`proj_zero_iterate_shift`), so a periodic point of the shift
gives a periodic point of `f`. If `X` is a tree-like continuum and `f` is surjective, the natural
extension is again a tree-like continuum (`treeLike_natExt`), by the inverse-limit theorem
`treeLike_limit`.

Consequently a surjective self-map of a tree-like continuum without periodic points yields a
self-homeomorphism of a tree-like continuum without periodic points, and hence negative answers to
the self-map and homeomorphism forms of Edwards's periodic-point question and to the
Cook–Ingram–Lelek periodic-point problem (`PeriodicPoint.not_all_three_of_surjective_ppf`). The same
shift device, credited there to Fugate and Mohler, turns maps into homeomorphisms in P. Minc,
*A periodic point free homeomorphism of a tree-like continuum*, Trans. Amer. Math. Soc. 348 (1996),
Definition 2.8, where these questions are answered negatively. This file is a conditional
reduction: it constructs no map without periodic points, and none of the three questions is
settled here.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologicalSpace TopologyByExample.SequentialInverseLimit

namespace TopologyByExample.TreeLike

variable {X : Type*} [TopologicalSpace X] (f : C(X, X))

/-- The constant inverse sequence `X ← X ← ⋯` with every bonding map `f`. -/
abbrev constSys : ∀ n : ℕ, C((fun _ : ℕ ↦ X) (n + 1), (fun _ : ℕ ↦ X) n) := fun _ ↦ f

/-- The natural extension of `f`: the inverse limit of `X ← X ← ⋯` with every bonding map `f`. -/
abbrev natExt : Type _ := Limit (X := fun _ : ℕ ↦ X) (constSys f)

/-- The coordinate projections of the natural extension. -/
abbrev proj (n : ℕ) : C(natExt f, X) := projection (X := fun _ : ℕ ↦ X) (constSys f) n

/-- Consecutive coordinates of a point of the natural extension are related by `f`. -/
theorem proj_succ (n : ℕ) (x : natExt f) : f (proj f (n + 1) x) = proj f n x :=
  bonding_projection (X := fun _ : ℕ ↦ X) (constSys f) n x

/-- The coordinate maps of the shift: `f` of coordinate `0`, then coordinate `n` at `n + 1`. -/
def shiftCoord : ∀ _ : ℕ, C(natExt f, X)
  | 0 => f.comp (proj f 0)
  | n + 1 => proj f n

/-- The shift `(x 0, x 1, …) ↦ (f (x 0), x 0, x 1, …)` of the natural extension. -/
def shiftMap : C(natExt f, natExt f) :=
  lift (X := fun _ : ℕ ↦ X) (constSys f) (shiftCoord f) fun n x ↦ by
    cases n with
    | zero => rfl
    | succ n => exact proj_succ f n x

/-- The inverse shift `(x 0, x 1, …) ↦ (x 1, x 2, …)` of the natural extension. -/
def unshiftMap : C(natExt f, natExt f) :=
  lift (X := fun _ : ℕ ↦ X) (constSys f) (fun n ↦ proj f (n + 1)) fun n x ↦
    proj_succ f (n + 1) x

/-- The shift is a self-homeomorphism of the natural extension. -/
def shift : natExt f ≃ₜ natExt f where
  toFun := shiftMap f
  invFun := unshiftMap f
  left_inv x := Subtype.ext (funext fun _ ↦ rfl)
  right_inv x := Subtype.ext (funext fun n ↦ by
    cases n with
    | zero => exact x.property 0
    | succ n => rfl)
  continuous_toFun := (shiftMap f).continuous
  continuous_invFun := (unshiftMap f).continuous

/-- The coordinate `0` of the shift. -/
@[simp] theorem proj_zero_shift (x : natExt f) :
    proj f 0 (shift f x) = f (proj f 0 x) := rfl

/-- The coordinate `0` of the `n`-th iterate of the shift is `f^[n]` of the coordinate `0`. -/
theorem proj_zero_iterate_shift (n : ℕ) (x : natExt f) :
    proj f 0 ((⇑(shift f))^[n] x) = (⇑f)^[n] (proj f 0 x) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [Function.iterate_succ_apply', Function.iterate_succ_apply', proj_zero_shift, ih]

/-- A periodic point of the shift projects to a periodic point of `f`. -/
theorem iterate_eq_of_iterate_shift_eq {n : ℕ} {x : natExt f} (h : (⇑(shift f))^[n] x = x) :
    (⇑f)^[n] (proj f 0 x) = proj f 0 x := by
  rw [← proj_zero_iterate_shift, h]

/-- The natural extension of a surjective self-map of a tree-like continuum is a tree-like
continuum (in the unfolded form of the catalogue predicate). -/
theorem treeLike_natExt
    (hX : ((Nontrivial X ∧ CompactSpace X ∧ ConnectedSpace X ∧ T2Space X) ∧ MetrizableSpace X) ∧
      HasTreeRefinements X)
    (hf : Function.Surjective f) :
    ((Nontrivial (natExt f) ∧ CompactSpace (natExt f) ∧ ConnectedSpace (natExt f) ∧
      T2Space (natExt f)) ∧ MetrizableSpace (natExt f)) ∧ HasTreeRefinements (natExt f) := by
  obtain ⟨⟨⟨hnt, hc, hconn, ht2⟩, hm⟩, htr⟩ := hX
  exact treeLike_limit (X := fun _ : ℕ ↦ X) (constSys f) (fun _ ↦ hf)
    (fun _ ↦ hasTreeCovers_of_hasTreeRefinements htr)
    ((surjective_projection (X := fun _ : ℕ ↦ X) (constSys f) (fun _ ↦ hf) 0).nontrivial)

namespace PeriodicPoint

open TopologyByExample.OpenProblems

/-- If some tree-like continuum carries a continuous surjection without periodic points, then not
every self-homeomorphism of a tree-like continuum has a periodic point: the shift of the natural
extension is a counterexample. -/
theorem not_homeo_of_surjective_ppf
    (h : ∃ (X : Type) (_ : TopologicalSpace X) (f : X → X),
      Opit1GeneralContinuaAlgCp.IsTreeLikeContinuum X ∧ Continuous f ∧ Function.Surjective f ∧
        ∀ n, 0 < n → ∀ x, f^[n] x ≠ x) :
    ¬ PearlTopologyProceedings2.Lewis35EdwardsTreeLikeHomeoHasPeriodicPoint := by
  obtain ⟨X, _, f, hX, hfc, hfs, hper⟩ := h
  intro H
  let F : C(X, X) := ⟨f, hfc⟩
  obtain ⟨n, x, hn, hx⟩ := H (natExt F) (shift F) (treeLike_natExt F hX hfs)
  exact hper n hn _ (iterate_eq_of_iterate_shift_eq F hx)

/-- A negative answer to the homeomorphism form of Edwards's question gives a negative answer to
the self-map form. -/
theorem not_selfMap_of_not_homeo
    (h : ¬ PearlTopologyProceedings2.Lewis35EdwardsTreeLikeHomeoHasPeriodicPoint) :
    ¬ PearlTopologyProceedings2.Lewis35EdwardsTreeLikeSelfMapHasPeriodicPoint :=
  fun H ↦ h fun X _ g hX ↦ H X g hX g.continuous

/-- A negative answer to the homeomorphism form of Edwards's question gives a negative answer to
the Cook–Ingram–Lelek periodic-point problem. -/
theorem not_cookIngramLelek_of_not_homeo
    (h : ¬ PearlTopologyProceedings2.Lewis35EdwardsTreeLikeHomeoHasPeriodicPoint) :
    ¬ Opit1GeneralContinuaAlgCp.CookIngramLelekTreeLikePeriodicPoint := by
  intro H
  apply h
  intro X _ g hX
  obtain ⟨x, n, hn, hx⟩ := H X hX g g.continuous
  exact ⟨n, x, hn, hx⟩

/-- A continuous surjection without periodic points on a tree-like continuum gives negative
answers to all three catalogue forms of the periodic-point question for tree-like continua. -/
theorem not_all_three_of_surjective_ppf
    (h : ∃ (X : Type) (_ : TopologicalSpace X) (f : X → X),
      Opit1GeneralContinuaAlgCp.IsTreeLikeContinuum X ∧ Continuous f ∧ Function.Surjective f ∧
        ∀ n, 0 < n → ∀ x, f^[n] x ≠ x) :
    ¬ PearlTopologyProceedings2.Lewis35EdwardsTreeLikeHomeoHasPeriodicPoint ∧
      ¬ PearlTopologyProceedings2.Lewis35EdwardsTreeLikeSelfMapHasPeriodicPoint ∧
      ¬ Opit1GeneralContinuaAlgCp.CookIngramLelekTreeLikePeriodicPoint :=
  have h' := not_homeo_of_surjective_ppf h
  ⟨h', not_selfMap_of_not_homeo h', not_cookIngramLelek_of_not_homeo h'⟩

end PeriodicPoint

end TopologyByExample.TreeLike
