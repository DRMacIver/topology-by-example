/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PoincareHomologySphereMinusOpenBall
public import TopologyByExample.Slices.FiniteT0.PromotedCorePart07
public import TopologyByExample.Slices.FiniteT0.Pi1CertificatesPart02

/-!
# Wedge of two acyclic binary icosahedral 2-complexes

Glue two copies of the 77-point binary icosahedral poset `icosahedralCode.Space`
along its maximal point `76`. The resulting 153-point finite poset `WedgePoset`
is an open wedge of two copies of `icosahedralCode.Space`, so it is acyclic and
its fundamental group is the free product `2I * 2I`, which is infinite.
Taking the geometric realization of its order complex yields the wedge `K ∨ K`
of two copies of the acyclic 2-dimensional simplicial complex `K`, with the same
singular homology and fundamental group.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology CategoryTheory
open TopologyByExample.FinitePoset
open TopologyByExample.FinitePoset.Pi1Cert.Examples
open TopologyByExample.PoincareMinusBall

namespace TopologyByExample.WedgeTwoIcosahedral

/-- The 77-point binary icosahedral poset. -/
abbrev BasePoset : Type := icosahedralCode.Space

/-- A maximal point of `BasePoset` (the top label `76`). -/
def basePoint : BasePoset := ⟨76, by decide⟩

/-- `basePoint` is maximal in `BasePoset`. -/
theorem basePoint_isMax {x : BasePoset} (hx : basePoint ≤ x) : x = basePoint := by
  have h1 : 76 ≤ x.val := Code.val_le_of_le hx
  have h2 : x.val < 77 := x.lt
  exact Code.Space.ext (show x.val = 76 by omega)

/-- Two copies of `BasePoset` glued at the maximal point `basePoint`. -/
inductive WedgePoset : Type
  /-- The glued maximal point shared by both copies. -/
  | glue : WedgePoset
  /-- A non-base point in the left copy. -/
  | left (x : BasePoset) (hx : x ≠ basePoint) : WedgePoset
  /-- A non-base point in the right copy. -/
  | right (x : BasePoset) (hx : x ≠ basePoint) : WedgePoset
  deriving DecidableEq

/-- Equivalence identifying `WedgePoset` with a finite sum. -/
def wedgePosetEquiv :
    WedgePoset ≃ Unit ⊕ {x : BasePoset // x ≠ basePoint} ⊕ {x : BasePoset // x ≠ basePoint} where
  toFun
    | .glue => Sum.inl ()
    | .left x hx => Sum.inr (Sum.inl ⟨x, hx⟩)
    | .right x hx => Sum.inr (Sum.inr ⟨x, hx⟩)
  invFun
    | Sum.inl () => .glue
    | Sum.inr (Sum.inl ⟨x, hx⟩) => .left x hx
    | Sum.inr (Sum.inr ⟨x, hx⟩) => .right x hx
  left_inv
    | .glue => rfl
    | .left _ _ => rfl
    | .right _ _ => rfl
  right_inv
    | Sum.inl () => rfl
    | Sum.inr (Sum.inl _) => rfl
    | Sum.inr (Sum.inr _) => rfl

instance : Fintype WedgePoset := Fintype.ofEquiv _ wedgePosetEquiv.symm

instance : Finite WedgePoset := Finite.of_fintype _

/-- The partial order on `WedgePoset`: each copy keeps the order of `BasePoset` with `glue`
playing the role of `basePoint`, and non-glue points from opposite copies are incomparable. -/
def wedgeLE : WedgePoset → WedgePoset → Prop
  | .glue, .glue => True
  | .left x _, .glue => x ≤ basePoint
  | .right x _, .glue => x ≤ basePoint
  | .left x _, .left y _ => x ≤ y
  | .right x _, .right y _ => x ≤ y
  | _, _ => False

instance : PartialOrder WedgePoset where
  le := wedgeLE
  le_refl
    | .glue => trivial
    | .left _ _ => le_rfl
    | .right _ _ => le_rfl
  le_trans
    | .glue, .glue, .glue, _, _ => trivial
    | .left _ _, .glue, .glue, h1, _ => h1
    | .right _ _, .glue, .glue, h1, _ => h1
    | .left _ _, .left _ _, .glue, h1, h2 => le_trans h1 h2
    | .right _ _, .right _ _, .glue, h1, h2 => le_trans h1 h2
    | .left _ _, .left _ _, .left _ _, h1, h2 => le_trans h1 h2
    | .right _ _, .right _ _, .right _ _, h1, h2 => le_trans h1 h2
    | .glue, .glue, .left _ _, _, h2 => False.elim h2
    | .glue, .glue, .right _ _, _, h2 => False.elim h2
    | .left _ _, .glue, .left _ _, _, h2 => False.elim h2
    | .left _ _, .glue, .right _ _, _, h2 => False.elim h2
    | .right _ _, .glue, .left _ _, _, h2 => False.elim h2
    | .right _ _, .glue, .right _ _, _, h2 => False.elim h2
    | .glue, .left _ _, _, h1, _ => False.elim h1
    | .glue, .right _ _, _, h1, _ => False.elim h1
    | .left _ _, .right _ _, _, h1, _ => False.elim h1
    | .right _ _, .left _ _, _, h1, _ => False.elim h1
    | .left _ _, .left _ _, .right _ _, _, h2 => False.elim h2
    | .right _ _, .right _ _, .left _ _, _, h2 => False.elim h2
  le_antisymm
    | .glue, .glue, _, _ => rfl
    | .left _ _, .left _ _, h1, h2 => by congr; exact le_antisymm h1 h2
    | .right _ _, .right _ _, h1, h2 => by congr; exact le_antisymm h1 h2
    | .glue, .left _ _, h1, _ => False.elim h1
    | .glue, .right _ _, h1, _ => False.elim h1
    | .left _ _, .glue, _, h2 => False.elim h2
    | .right _ _, .glue, _, h2 => False.elim h2
    | .left _ _, .right _ _, h1, _ => False.elim h1
    | .right _ _, .left _ _, h1, _ => False.elim h1

/-- The upper-set topology on `WedgePoset`. -/
instance : TopologicalSpace WedgePoset := Topology.upperSet WedgePoset

/-- The open sets of `WedgePoset` are its upper sets. -/
instance : Topology.IsUpperSet WedgePoset := ⟨rfl⟩

/-- `WedgePoset` is T₀. -/
instance : T0Space WedgePoset := by
  refine t0Space_iff_inseparable _ |>.mpr fun x y h ↦ le_antisymm ?_ ?_
  · exact Topology.IsUpperSet.specializes_iff_le.mp h.specializes'
  · exact Topology.IsUpperSet.specializes_iff_le.mp h.specializes

/-- The left copy of `BasePoset` inside `WedgePoset`. -/
def leftSet : Set WedgePoset := {w | ∀ x hx, w ≠ .right x hx}

/-- The right copy of `BasePoset` inside `WedgePoset`. -/
def rightSet : Set WedgePoset := {w | ∀ x hx, w ≠ .left x hx}

private theorem isUpperSet_leftSet : IsUpperSet leftSet := by
  intro a b hab ha x hx hb
  subst hb
  cases a with
  | glue => exact hab
  | left _ _ => exact hab
  | right y hy => exact ha y hy rfl

private theorem isUpperSet_rightSet : IsUpperSet rightSet := by
  intro a b hab ha x hx hb
  subst hb
  cases a with
  | glue => exact hab
  | right _ _ => exact hab
  | left y hy => exact ha y hy rfl

/-- `WedgePoset` is an open wedge of `leftSet` and `rightSet` along `glue`. -/
theorem isOpenWedge : Wedge.IsOpenWedge leftSet rightSet .glue := by
  apply Wedge.isOpenWedge_of_isUpperSet isUpperSet_leftSet isUpperSet_rightSet
  · ext w
    simp only [mem_union, mem_univ, iff_true]
    cases w with
    | glue => exact Or.inl (fun _ _ h ↦ nomatch h)
    | left _ _ => exact Or.inl (fun _ _ h ↦ nomatch h)
    | right _ _ => exact Or.inr (fun _ _ h ↦ nomatch h)
  · ext w
    simp only [mem_inter_iff, mem_singleton_iff]
    constructor
    · rintro ⟨hl, hr⟩
      cases w with
      | glue => rfl
      | left x hx => exact False.elim (hr x hx rfl)
      | right x hx => exact False.elim (hl x hx rfl)
    · rintro rfl
      exact ⟨(fun _ _ h ↦ nomatch h), (fun _ _ h ↦ nomatch h)⟩

/-- Inclusion of `BasePoset` into `WedgePoset` as the left copy. -/
private def leftIncl (x : BasePoset) : leftSet :=
  if h : x = basePoint then ⟨.glue, fun _ _ h' ↦ nomatch h'⟩
  else ⟨.left x h, fun _ _ h' ↦ nomatch h'⟩

/-- Projection of the left copy back to `BasePoset`. -/
private def leftProj : leftSet → BasePoset
  | ⟨.glue, _⟩ => basePoint
  | ⟨.left x _, _⟩ => x
  | ⟨.right x hx, h⟩ => False.elim (h x hx rfl)

private theorem leftIncl_le_iff (a b : BasePoset) : leftIncl a ≤ leftIncl b ↔ a ≤ b := by
  unfold leftIncl
  split_ifs with ha hb hb
  · subst ha; subst hb; exact iff_of_true trivial le_rfl
  · subst ha
    exact iff_of_false id (fun h ↦ hb (basePoint_isMax h))
  · subst hb
    exact Iff.rfl
  · exact Iff.rfl

/-- Homeomorphism between `leftSet` and `BasePoset`. -/
private noncomputable def leftHomeomorph : (leftSet : Set WedgePoset) ≃ₜ BasePoset := by
  have h1 : ∀ w : leftSet, leftIncl (leftProj w) = w := by
    rintro ⟨w, hw⟩
    cases w with
    | glue => simp [leftProj, leftIncl]
    | left x hx => simp [leftProj, leftIncl, hx]
    | right x hx => exact False.elim (hw x hx rfl)
  have h2 : ∀ x : BasePoset, leftProj (leftIncl x) = x := by
    intro x
    unfold leftIncl
    split_ifs with hx
    · exact hx.symm
    · rfl
  have hord : ∀ u v : leftSet, leftProj u ≤ leftProj v ↔ u ≤ v := by
    intro u v
    conv_rhs => rw [← h1 u, ← h1 v]
    exact (leftIncl_le_iff (leftProj u) (leftProj v)).symm
  have hup : Topology.IsUpperSet (leftSet : Set WedgePoset) := by
    refine ⟨TopologicalSpace.ext (funext fun s ↦ propext ?_)⟩
    rw [isOpen_induced_iff]
    constructor
    · rintro ⟨U, hU, rfl⟩ a b hab ha
      exact Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hU hab ha
    · intro hs
      refine ⟨Subtype.val '' s, Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr ?_, ?_⟩
      · rintro _ b hab ⟨a, ha, rfl⟩
        have hb : b ∈ leftSet := isUpperSet_leftSet hab a.property
        exact ⟨⟨b, hb⟩, hs hab ha, rfl⟩
      · ext x
        simp
  exact homeomorphOfOrderEquiv
    { toFun := leftProj
      invFun := leftIncl
      left_inv := h1
      right_inv := h2 }
    hord

/-- Inclusion of `BasePoset` into `WedgePoset` as the right copy. -/
private def rightIncl (x : BasePoset) : rightSet :=
  if h : x = basePoint then ⟨.glue, fun _ _ h' ↦ nomatch h'⟩
  else ⟨.right x h, fun _ _ h' ↦ nomatch h'⟩

/-- Projection of the right copy back to `BasePoset`. -/
private def rightProj : rightSet → BasePoset
  | ⟨.glue, _⟩ => basePoint
  | ⟨.right x _, _⟩ => x
  | ⟨.left x hx, h⟩ => False.elim (h x hx rfl)

private theorem rightIncl_le_iff (a b : BasePoset) : rightIncl a ≤ rightIncl b ↔ a ≤ b := by
  unfold rightIncl
  split_ifs with ha hb hb
  · subst ha; subst hb; exact iff_of_true trivial le_rfl
  · subst ha
    exact iff_of_false id (fun h ↦ hb (basePoint_isMax h))
  · subst hb
    exact Iff.rfl
  · exact Iff.rfl

/-- Homeomorphism between `rightSet` and `BasePoset`. -/
private noncomputable def rightHomeomorph : (rightSet : Set WedgePoset) ≃ₜ BasePoset := by
  have h1 : ∀ w : rightSet, rightIncl (rightProj w) = w := by
    rintro ⟨w, hw⟩
    cases w with
    | glue => simp [rightProj, rightIncl]
    | right x hx => simp [rightProj, rightIncl, hx]
    | left x hx => exact False.elim (hw x hx rfl)
  have h2 : ∀ x : BasePoset, rightProj (rightIncl x) = x := by
    intro x
    unfold rightIncl
    split_ifs with hx
    · exact hx.symm
    · rfl
  have hord : ∀ u v : rightSet, rightProj u ≤ rightProj v ↔ u ≤ v := by
    intro u v
    conv_rhs => rw [← h1 u, ← h1 v]
    exact (rightIncl_le_iff (rightProj u) (rightProj v)).symm
  have hup : Topology.IsUpperSet (rightSet : Set WedgePoset) := by
    refine ⟨TopologicalSpace.ext (funext fun s ↦ propext ?_)⟩
    rw [isOpen_induced_iff]
    constructor
    · rintro ⟨U, hU, rfl⟩ a b hab ha
      exact Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hU hab ha
    · intro hs
      refine ⟨Subtype.val '' s, Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr ?_, ?_⟩
      · rintro _ b hab ⟨a, ha, rfl⟩
        have hb : b ∈ rightSet := isUpperSet_rightSet hab a.property
        exact ⟨⟨b, hb⟩, hs hab ha, rfl⟩
      · ext x
        simp
  exact homeomorphOfOrderEquiv
    { toFun := rightProj
      invFun := rightIncl
      left_inv := h1
      right_inv := h2 }
    hord

private theorem leftSet_pathConnected : PathConnectedSpace leftSet := by
  have := icosahedral_pathConnectedSpace
  exact leftHomeomorph.symm.surjective.pathConnectedSpace leftHomeomorph.symm.continuous

private theorem rightSet_pathConnected : PathConnectedSpace rightSet := by
  have := icosahedral_pathConnectedSpace
  exact rightHomeomorph.symm.surjective.pathConnectedSpace rightHomeomorph.symm.continuous

/-- `WedgePoset` is path connected. -/
instance : PathConnectedSpace WedgePoset := by
  have := leftSet_pathConnected
  have := rightSet_pathConnected
  rw [pathConnectedSpace_iff_univ, ← isOpenWedge.union_eq]
  exact (isPathConnected_iff_pathConnectedSpace.mpr inferInstance).union
    (isPathConnected_iff_pathConnectedSpace.mpr inferInstance)
    ⟨.glue, isOpenWedge.mem_inter⟩

/-- `WedgePoset` is acyclic. -/
theorem wedgePoset_acyclic : AcyclicSpace WedgePoset := by
  have := rightSet_pathConnected
  have hL : AcyclicSpace leftSet :=
    (Homeomorph.acyclicSpace_iff leftHomeomorph).mpr icosahedralCode_acyclic
  have hR : AcyclicSpace rightSet :=
    (Homeomorph.acyclicSpace_iff rightHomeomorph).mpr icosahedralCode_acyclic
  refine ⟨inferInstance, fun n hn ↦ ?_⟩
  have := hR.vanish n hn
  exact (isOpenWedge.homologyRight ℤ hL.vanish n).toEquiv.subsingleton

/-- `WedgePoset` does not have a finite fundamental group (its fundamental group is `2I * 2I`). -/
theorem wedgePoset_not_finiteFundamentalGroup : ¬ FiniteFundamentalGroupSpace WedgePoset := by
  have := leftSet_pathConnected
  have := rightSet_pathConnected
  have hL : ¬ AbelianFundamentalGroupSpace leftSet := fun h ↦
    icosahedralCode_not_abelianFundamentalGroup
      ((Homeomorph.abelianFundamentalGroupSpace_iff leftHomeomorph).mp h)
  have hR : ¬ AbelianFundamentalGroupSpace rightSet := fun h ↦
    icosahedralCode_not_abelianFundamentalGroup
      ((Homeomorph.abelianFundamentalGroupSpace_iff rightHomeomorph).mp h)
  exact isOpenWedge.not_finite_of_nonabelian hL hR

/-- The geometric realization of the order complex of `WedgePoset`: the wedge `K ∨ K` of two
copies of the acyclic binary icosahedral 2-complex `K`. -/
abbrev Space : Type := FiniteT0.OrderRealization WedgePoset

/-- `Space` is path connected. -/
instance : PathConnectedSpace Space :=
  FiniteT0.orderRealization_pathConnected WedgePoset

/-- `Space` is acyclic. -/
theorem acyclic : AcyclicSpace Space := by
  refine ⟨inferInstance, fun n hn ↦ ?_⟩
  have := wedgePoset_acyclic.vanish n hn
  let e := FiniteT0.singularHomologyOrderRealizationEquiv WedgePoset ℤ n
  exact e.toEquiv.subsingleton

/-- The fundamental group of `Space` at any basepoint is isomorphic to the fundamental group
of `WedgePoset` at the corresponding image point. -/
noncomputable def fundamentalGroupMulEquiv (w : Space) :
    FundamentalGroup Space w ≃*
      FundamentalGroup WedgePoset
        (Topology.IsUpperSet.WithUpperSetHomeomorph (α := WedgePoset)
          (@McCord.Realization.comparison WedgePoset
            (specializationOrder WedgePoset)
            (Fintype.ofFinite WedgePoset) w)) := by
  let : PartialOrder WedgePoset := specializationOrder WedgePoset
  let : Fintype WedgePoset := Fintype.ofFinite WedgePoset
  let : Topology.IsUpperSet WedgePoset := FiniteT0.isUpperSet_specializationOrder WedgePoset
  let e := Topology.IsUpperSet.WithUpperSetHomeomorph (α := WedgePoset)
  exact (@McCord.Realization.fundamentalGroupMulEquiv WedgePoset
    (specializationOrder WedgePoset)
    (Fintype.ofFinite WedgePoset) w).trans
    (homeomorphFundamentalGroupMulEquiv e _)

/-- `Space` does not have a finite fundamental group. -/
theorem not_finiteFundamentalGroup : ¬ FiniteFundamentalGroupSpace Space := by
  intro hf
  apply wedgePoset_not_finiteFundamentalGroup
  refine ⟨fun x ↦ ?_⟩
  let : PartialOrder WedgePoset := specializationOrder WedgePoset
  let : Fintype WedgePoset := Fintype.ofFinite WedgePoset
  let : Topology.IsUpperSet WedgePoset := FiniteT0.isUpperSet_specializationOrder WedgePoset
  let e := Topology.IsUpperSet.WithUpperSetHomeomorph (α := WedgePoset)
  obtain ⟨w, hw⟩ := @McCord.Realization.comparison_surjective WedgePoset
    (specializationOrder WedgePoset) (Fintype.ofFinite WedgePoset) (e.symm x)
  have hx : e (@McCord.Realization.comparison WedgePoset
      (specializationOrder WedgePoset) (Fintype.ofFinite WedgePoset) w) = x := by
    rw [hw, e.apply_symm_apply]
  have := hf.out w
  have : Finite (FundamentalGroup WedgePoset
      (e (@McCord.Realization.comparison WedgePoset
        (specializationOrder WedgePoset) (Fintype.ofFinite WedgePoset) w))) :=
    Finite.of_equiv _ (fundamentalGroupMulEquiv w).toEquiv
  exact hx ▸ this

end TopologyByExample.WedgeTwoIcosahedral
