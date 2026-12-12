/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Operators.WedgeAt
public import TopologyByExample.Spaces.CWManifoldLandmarks
import TopologyByExample.Theorems.CompactParacompactTransfers
import TopologyByExample.Theorems.PolishSpacesAtlasV3

/-!
# CW structures on wedges at vertices

The one-point union of two Hausdorff CW complexes along zero-cells has a CW structure.
The two copies of the vertex give a single zero-cell of the union.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Function Set Topology Metric

universe u

namespace TopologyByExample

namespace WedgeAt

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- Homeomorphisms of the summands preserving the specified basepoints give a homeomorphism
of the wedges. -/
def congrHomeomorph {X' Y' : Type u} [TopologicalSpace X'] [TopologicalSpace Y']
    {x : X} {y : Y} {x' : X'} {y' : Y'} (f : X ≃ₜ X') (g : Y ≃ₜ Y')
    (hf : f x = x') (hg : g y = y') : WedgeAt X Y x y ≃ₜ WedgeAt X' Y' x' y' := by
  have h : (inl (x₀ := x') (y₀ := y') ∘ f) x = (inr ∘ g) y := by simp [hf, hg]
  have h' : (inl (x₀ := x) (y₀ := y) ∘ f.symm) x' = (inr ∘ g.symm) y' := by
    simp [← hf, ← hg]
  refine
    { toFun := paste (inl ∘ f) (inr ∘ g)
      invFun := paste (inl ∘ f.symm) (inr ∘ g.symm)
      left_inv := ?_
      right_inv := ?_
      continuous_toFun := continuous_paste (continuous_inl.comp f.continuous)
        (continuous_inr.comp g.continuous) h
      continuous_invFun := continuous_paste (continuous_inl.comp f.symm.continuous)
        (continuous_inr.comp g.symm.continuous) h' }
  · intro z
    have hz : z ∈ range (inl (x₀ := x) (y₀ := y)) ∪ range inr := by
      rw [range_inl_union_range_inr]; trivial
    rcases hz with ⟨a, rfl⟩ | ⟨b, rfl⟩
    · simp
    · simp [paste_inr _ _ h, paste_inr _ _ h']
  · intro z
    have hz : z ∈ range (inl (x₀ := x') (y₀ := y')) ∪ range inr := by
      rw [range_inl_union_range_inr]; trivial
    rcases hz with ⟨a, rfl⟩ | ⟨b, rfl⟩
    · simp
    · simp [paste_inr _ _ h, paste_inr _ _ h']

private def liftCWMap {A B C : Type*} (e : PartialEquiv A B) (i : B → C) (r : C → B)
    (hr : LeftInverse r i) : PartialEquiv A C where
  toFun := i ∘ e
  invFun := e.symm ∘ r
  source := e.source
  target := i '' e.target
  map_source' := fun a ha ↦ ⟨e a, e.map_source ha, rfl⟩
  map_target' := by
    rintro _ ⟨b, hb, rfl⟩
    dsimp only [comp_apply]
    rw [hr b]
    exact e.map_target hb
  left_inv' := fun a ha ↦ by
    dsimp only [comp_apply]
    rw [hr, e.left_inv ha]
  right_inv' := by
    rintro _ ⟨b, hb, rfl⟩
    dsimp only [comp_apply]
    rw [hr, e.right_inv hb]

variable (cx : CWComplex (univ : Set X)) (cy : CWComplex (univ : Set Y))
variable (ix : cx.cell 0) (iy : cy.cell 0)

private abbrev CWWedge := WedgeAt X Y (cx.map 0 ix 0) (cy.map 0 iy 0)

private abbrev wedgeCell (n : ℕ) :=
  cx.cell n ⊕ {j : cy.cell n // (⟨n, j⟩ : Σ m, cy.cell m) ≠ ⟨0, iy⟩}

private def wedgeMap (n : ℕ) : wedgeCell cx cy iy n → PartialEquiv (Fin n → ℝ)
    (CWWedge cx cy ix iy)
  | .inl i => liftCWMap (cx.map n i) inl retractLeft retractLeft_inl
  | .inr j => liftCWMap (cy.map n j.val) inr retractRight retractRight_inr

private def rightWedgeIndex (n : ℕ) (j : cy.cell n) : wedgeCell cx cy iy n := by
  classical
  by_cases h : (⟨n, j⟩ : Σ m, cy.cell m) = ⟨0, iy⟩
  · have hn : n = 0 := congrArg Sigma.fst h
    subst n
    exact .inl ix
  · exact .inr ⟨j, h⟩

private theorem wedgeMap_left (n : ℕ) (i : cx.cell n) (w : Fin n → ℝ) :
    wedgeMap cx cy ix iy n (.inl i) w = inl (cx.map n i w) :=
  rfl

private theorem wedgeMap_right (n : ℕ) (j : cy.cell n) (w : Fin n → ℝ) :
    wedgeMap cx cy ix iy n (rightWedgeIndex cx cy ix iy n j) w = inr (cy.map n j w) := by
  classical
  unfold rightWedgeIndex
  split
  · rename_i h
    obtain ⟨rfl, hj⟩ := Sigma.mk.inj_iff.mp h
    obtain rfl : j = iy := eq_of_heq hj
    obtain rfl : w = 0 := Subsingleton.elim _ _
    exact inl_base.trans inr_base.symm
  · rfl

private theorem cwWedgeDisjoint :
    (univ : Set (Σ n, wedgeCell cx cy iy n)).PairwiseDisjoint
      (fun ni ↦ wedgeMap cx cy ix iy ni.1 ni.2 '' ball 0 1) := by
  have rightBaseNotMem : ∀ n (j : {j : cy.cell n // (⟨n, j⟩ : Σ m, cy.cell m) ≠ ⟨0, iy⟩}),
      cy.map 0 iy 0 ∉ cy.map n j.val '' ball 0 1 := by
    intro n j hj
    have hd := cy.pairwiseDisjoint' (mem_univ (⟨n, j.val⟩ : Σ m, cy.cell m))
      (mem_univ (⟨0, iy⟩ : Σ m, cy.cell m)) j.property
    exact Set.disjoint_left.mp hd hj ⟨0, mem_ball_self zero_lt_one, rfl⟩
  rintro ⟨n, i | i⟩ _ ⟨m, j | j⟩ _ hne
  · change Disjoint ((inl ∘ cx.map n i) '' ball 0 1) ((inl ∘ cx.map m j) '' ball 0 1)
    have hd := cx.pairwiseDisjoint' (mem_univ (⟨n, i⟩ : Σ m, cx.cell m))
      (mem_univ (⟨m, j⟩ : Σ m, cx.cell m)) (by
        intro h
        obtain ⟨rfl, hij⟩ := Sigma.mk.inj_iff.mp h
        obtain rfl : i = j := eq_of_heq hij
        exact hne rfl)
    rw [Set.disjoint_left]
    rintro _ ⟨a, ha, rfl⟩ ⟨b, hb, h⟩
    exact Set.disjoint_left.mp hd ⟨a, ha, rfl⟩ ⟨b, hb, inl_injective h⟩
  · change Disjoint ((inl ∘ cx.map n i) '' ball 0 1) ((inr ∘ cy.map m j.val) '' ball 0 1)
    rw [Set.disjoint_left]
    rintro _ ⟨a, _, rfl⟩ ⟨b, hb, h⟩
    exact rightBaseNotMem m j ⟨b, hb, (inl_eq_inr_iff.mp h.symm).2⟩
  · change Disjoint ((inr ∘ cy.map n i.val) '' ball 0 1) ((inl ∘ cx.map m j) '' ball 0 1)
    rw [disjoint_comm, Set.disjoint_left]
    rintro _ ⟨a, _, rfl⟩ ⟨b, hb, h⟩
    exact rightBaseNotMem n i ⟨b, hb, (inl_eq_inr_iff.mp h.symm).2⟩
  · have hd := cy.pairwiseDisjoint' (mem_univ (⟨n, i.val⟩ : Σ m, cy.cell m))
      (mem_univ (⟨m, j.val⟩ : Σ m, cy.cell m)) (by
        intro h
        obtain ⟨rfl, hij⟩ := Sigma.mk.inj_iff.mp h
        obtain rfl : i = j := Subtype.ext (eq_of_heq hij)
        exact hne rfl)
    change Disjoint ((inr ∘ cy.map n i.val) '' ball 0 1)
      ((inr ∘ cy.map m j.val) '' ball 0 1)
    rw [Set.disjoint_left]
    rintro _ ⟨a, ha, rfl⟩ ⟨b, hb, h⟩
    exact Set.disjoint_left.mp hd ⟨a, ha, rfl⟩ ⟨b, hb, inr_injective h⟩

private theorem liftCWMapsTo {X' Z : Type*} [TopologicalSpace X']
    (c : CWComplex (univ : Set X')) (D : ℕ → Type*) (f : ∀ n, D n → (Fin n → ℝ) → Z)
    (k : ∀ n, c.cell n → D n) (g : X' → Z)
    (heq : ∀ n i w, f n (k n i) w = g (c.map n i w)) (n : ℕ) (i : c.cell n) :
    ∃ K : Π m, Finset (D m),
      MapsTo (g ∘ c.map n i) (sphere 0 1)
        (⋃ (m < n) (j ∈ K m), f m j '' closedBall 0 1) := by
  classical
  obtain ⟨J, hJ⟩ := c.mapsTo' n i
  refine ⟨fun m ↦ (J m).image (k m), fun w hw ↦ ?_⟩
  obtain ⟨m, hmn, j, hj, v, hv, h⟩ := by
    simpa only [mem_iUnion, exists_prop, mem_image] using hJ hw
  simpa only [mem_iUnion, exists_prop, mem_image] using
    (show ∃ m, m < n ∧ ∃ j ∈ (J m).image (k m), ∃ v ∈ closedBall 0 1,
        f m j v = (g ∘ c.map n i) w from
      ⟨m, hmn, k m j, Finset.mem_image_of_mem _ hj, v, hv,
        (heq _ _ _).trans (congrArg g h)⟩)

private theorem isClosed_inter_cell_of_isClosed_lift {X' Z : Type*}
    [TopologicalSpace X'] [TopologicalSpace Z] (g : X' → Z) (hg : Continuous g)
    (hi : Injective g) (A : Set Z) (B : Set X') (hc : IsClosed (A ∩ g '' B)) :
    IsClosed ((g ⁻¹' A) ∩ B) := by
  simpa only [preimage_inter, hi.preimage_image] using hc.preimage hg

/-- Gluing Hausdorff CW complexes at chosen zero-cells gives a CW complex. -/
theorem cwComplexSpace_of_zeroCells [T2Space X] [T2Space Y] :
    CWComplexSpace (WedgeAt X Y (cx.map 0 ix 0) (cy.map 0 iy 0)) := by
  have : T2Space (CWWedge cx cy ix iy) :=
    (t2Space_iff isClosed_singleton isClosed_singleton).2 ⟨inferInstance, inferInstance⟩
  refine ⟨inferInstance, ⟨{
    cell := wedgeCell cx cy iy
    map := wedgeMap cx cy ix iy
    source_eq := ?_
    continuousOn := ?_
    continuousOn_symm := ?_
    pairwiseDisjoint' := cwWedgeDisjoint cx cy ix iy
    mapsTo' := ?_
    closed' := ?_
    union' := ?_ }⟩⟩
  · rintro n (i | j)
    · exact cx.source_eq n i
    · exact cy.source_eq n j.val
  · rintro n (i | j)
    · exact continuous_inl.comp_continuousOn (cx.continuousOn n i)
    · exact continuous_inr.comp_continuousOn (cy.continuousOn n j.val)
  · rintro n (i | j)
    · exact (cx.continuousOn_symm n i).comp continuous_retractLeft.continuousOn
        (fun _ ⟨x, hx, h⟩ ↦ h ▸ (show retractLeft (inl x) ∈ _ from
          (retractLeft_inl x).symm ▸ hx))
    · exact (cy.continuousOn_symm n j.val).comp continuous_retractRight.continuousOn
        (fun _ ⟨y, hy, h⟩ ↦ h ▸ (show retractRight (inr y) ∈ _ from
          (retractRight_inr y).symm ▸ hy))
  · rintro n (i | j)
    · exact liftCWMapsTo cx (wedgeCell cx cy iy) (fun n c ↦ wedgeMap cx cy ix iy n c)
        (fun _ ↦ Sum.inl) inl (wedgeMap_left cx cy ix iy) n i
    · exact liftCWMapsTo cy (wedgeCell cx cy iy) (fun n c ↦ wedgeMap cx cy ix iy n c)
        (rightWedgeIndex cx cy ix iy) inr (wedgeMap_right cx cy ix iy) n j.val
  · intro A _ hA
    rw [isClosed_iff]
    constructor
    · refine cx.closed' _ (subset_univ _) (fun n i ↦ ?_)
      apply isClosed_inter_cell_of_isClosed_lift inl continuous_inl inl_injective
      rw [image_image]
      exact hA n (.inl i)
    · refine cy.closed' _ (subset_univ _) (fun n j ↦ ?_)
      apply isClosed_inter_cell_of_isClosed_lift inr continuous_inr inr_injective
      have hmap : ⇑(wedgeMap cx cy ix iy n (rightWedgeIndex cx cy ix iy n j)) =
          (fun w ↦ inr (cy.map n j w)) := funext (wedgeMap_right cx cy ix iy n j)
      rw [image_image, ← hmap]
      exact hA n (rightWedgeIndex cx cy ix iy n j)
  · apply eq_univ_of_forall
    intro z
    have hz : z ∈ range (inl (x₀ := cx.map 0 ix 0) (y₀ := cy.map 0 iy 0)) ∪ range inr := by
      rw [range_inl_union_range_inr]; trivial
    rcases hz with ⟨x, rfl⟩ | ⟨y, rfl⟩
    · have hx : x ∈ ⋃ (n : ℕ) (i : cx.cell n), cx.map n i '' closedBall 0 1 := by
        rw [cx.union']; trivial
      obtain ⟨n, i, w, hw, rfl⟩ := by simpa only [mem_iUnion, mem_image] using hx
      exact mem_iUnion₂.mpr ⟨n, .inl i, w, hw, rfl⟩
    · have hy : y ∈ ⋃ (n : ℕ) (j : cy.cell n), cy.map n j '' closedBall 0 1 := by
        rw [cy.union']; trivial
      obtain ⟨n, j, w, hw, rfl⟩ := by simpa only [mem_iUnion, mem_image] using hy
      exact mem_iUnion₂.mpr ⟨n, rightWedgeIndex cx cy ix iy n j, w, hw,
        wedgeMap_right cx cy ix iy n j w⟩

end WedgeAt

namespace CWManifolds

/-- Two projective planes joined at a point form a CW complex. -/
theorem realProjectivePlaneWedge_cwComplexSpace (x y : RealProjectivePlane) :
    CWComplexSpace (WedgeAt RealProjectivePlane RealProjectivePlane x y) := by
  have : T2Space RealProjectivePlane := RealProjectivePlane.t2Space
  let c := cwComplexOfAntipodalQuotient (n := 2) RealProjectivePlane.ofSphere
    RealProjectivePlane.continuous_ofSphere RealProjectivePlane.surjective_ofSphere
    RealProjectivePlane.ofSphere_eq_iff
  let i : c.cell 0 := PLift.up (Nat.zero_le 2)
  let p := c.map 0 i 0
  obtain ⟨f, hf⟩ := realProjectivePlane_homogeneous.out p x
  obtain ⟨g, hg⟩ := realProjectivePlane_homogeneous.out p y
  have : CWComplexSpace (WedgeAt RealProjectivePlane RealProjectivePlane p p) :=
    WedgeAt.cwComplexSpace_of_zeroCells c c i i
  exact cwComplexSpace_of_homeomorph (WedgeAt.congrHomeomorph f g hf hg)

/-- Two projective planes joined at a point form a compact space. -/
theorem realProjectivePlaneWedge_compactSpace (x y : RealProjectivePlane) :
    CompactSpace (WedgeAt RealProjectivePlane RealProjectivePlane x y) :=
  WedgeAt.compactSpace_iff.2 ⟨RealProjectivePlane.compactSpace, RealProjectivePlane.compactSpace⟩

/-- Two projective planes joined at a point form a path-connected space. -/
theorem realProjectivePlaneWedge_pathConnectedSpace (x y : RealProjectivePlane) :
    PathConnectedSpace (WedgeAt RealProjectivePlane RealProjectivePlane x y) :=
  ⟨inferInstance, (WedgeAt.pathPreconnectedSpace_iff.2
    ⟨RealProjectivePlane.pathPreconnectedSpace, RealProjectivePlane.pathPreconnectedSpace⟩).joined⟩

/-- Two projective planes joined at a point have the fixed-point property. -/
theorem realProjectivePlaneWedge_fixedPointProperty (x y : RealProjectivePlane) :
    FixedPointProperty (WedgeAt RealProjectivePlane RealProjectivePlane x y) :=
  PolishSpaces.wedgeAt_fixedPointProperty_iff.2
    ⟨PolishSpaces.realProjectivePlane_fixedPointProperty,
      PolishSpaces.realProjectivePlane_fixedPointProperty⟩

end CWManifolds

end TopologyByExample
