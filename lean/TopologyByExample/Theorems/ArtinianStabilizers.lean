/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Spaces.CarvalhoRodriguesDowker
import TopologyByExample.Theorems.ArtinianInjective
import TopologyByExample.Theorems.ExceptionalClosedPoints
import TopologyByExample.Theorems.StabilizerEvaluation
public import Mathlib.Topology.JacobsonSpace

/-!
# One exceptional point in an Artinian space

A homeomorphism transposing two indistinguishable points must move
any point with trivial stabilizer. Away from such a point we can use
the T₀ condition. This controls the minimal opens and the closed
specializations.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.PointStabilizers

variable {X : Type*} [TopologicalSpace X]

/-- The complement of a point with trivial stabilizer is T₀. -/
theorem eq_of_away {p : X} (hp : Function.Injective (fun e : X ≃ₜ X ↦ e p))
    (a b : X) (ha : a ∉ ({p} : Set X)) (hb : b ∉ ({p} : Set X)) (h : Inseparable a b) :
    a = b := by
  classical
  have he : RigidT0.swapHomeomorph h = Homeomorph.refl X :=
    hp (Equiv.swap_apply_of_ne_of_ne (Ne.symm ha) (Ne.symm hb))
  exact (congrArg (fun e : X ≃ₜ X ↦ e a) he).symm.trans (Equiv.swap_apply_left a b)

/-- If there are no isolated points, every nonempty open set contains
the point with trivial stabilizer. -/
theorem specializes_all [ArtinianSpace X] {p : X}
    (hp : Function.Injective (fun e : X ≃ₜ X ↦ e p))
    (hi : ¬ HasIsolatedPoint X) (x : X) : p ⤳ x := by
  refine specializes_iff_forall_open.mpr fun U ho hx ↦ ?_
  obtain ⟨V, hsub, hv, ⟨y, hy⟩, ht⟩ := ArtinianSpace.exists_open_indiscrete ho ⟨x, hx⟩
  by_contra hn
  have he : V = {y} := by
    have away (z : V) : z.val ∉ ({p} : Set X) :=
      fun hz ↦ hn ((show z.val = p from hz) ▸ hsub z.property)
    refine Subset.antisymm (fun z hz ↦ ?_) (singleton_subset_iff.mpr hy)
    exact eq_of_away hp _ _ (away ⟨z, hz⟩) (away ⟨y, hy⟩)
      ((indiscrete_iff_forall_inseparable.mp ht ⟨z, hz⟩ ⟨y, hy⟩).map continuous_subtypeVal)
  exact hi ⟨y, he ▸ hv⟩

/-- An Artinian space with a trivial point stabilizer and no isolated point
has a generic point. -/
theorem generic [ArtinianSpace X]
    (h : ¬ ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X)
    (hi : ¬ HasIsolatedPoint X) : HasGenericPoint X := by
  obtain ⟨p, hp⟩ := exists_injective_eval h
  exact ⟨p, specializes_all hp hi⟩

variable [CompactSpace X]

/-- Every point specializes to the exceptional point or to a closed point. -/
theorem alternatives {p : X} (hp : Function.Injective (fun e : X ≃ₜ X ↦ e p)) (x : X) :
    x ⤳ p ∨ ∃ y ∈ closedPoints X, x ⤳ y := by
  obtain ⟨y, hy, hc | he⟩ :=
    ExceptionalClosedPoints.test (eq_of_away hp) x isClosed_closure.isCompact
  · exact Or.inr ⟨y, hc, specializes_iff_mem_closure.mpr hy⟩
  · obtain rfl : y = p := he
    exact Or.inl (specializes_iff_mem_closure.mpr hy)

/-- If a compact space has no closed point, a point with trivial stabilizer is focal. -/
theorem focal (h : ¬ ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X)
    (hc : ¬ HasClosedPoint X) : HasFocalPoint X := by
  obtain ⟨p, hp⟩ := exists_injective_eval h
  exact ⟨p, fun x ↦ (alternatives hp x).resolve_right fun ⟨y, hy, _⟩ ↦ hc ⟨y, hy⟩⟩

/-- If every point specializes to a closed point, compactness makes a
finite set of closed points sufficient for every neighbourhood assignment. -/
theorem discreteKernel (h : ∀ x : X, ∃ y ∈ closedPoints X, x ⤳ y) : VanDouwenDSpace X := by
  intro N hn
  let S := closedPoints X
  have hc : univ ⊆ ⋃ y : S, N y := by
    intro x _
    obtain ⟨y, hy, hxy⟩ := h x
    exact mem_iUnion.mpr ⟨⟨y, hy⟩, hxy.mem_open (hn y).2 (hn y).1⟩
  obtain ⟨F, hf⟩ := isCompact_univ.elim_finite_subcover
    (fun y : S ↦ N y.val) (fun y ↦ (hn y).2) hc
  let D := Subtype.val '' (F : Set S)
  have hD : D ⊆ S := image_subset_iff.mpr fun x _ ↦ x.property
  have hd : D.Finite := F.finite_toSet.image _
  have hdc : IsClosed D := by
    rw [← biUnion_of_singleton D]
    exact hd.isClosed_biUnion fun x hx ↦ hD hx
  refine ⟨D, hdc, hd.isDiscrete_of_subset_closedPoints hD, eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨p, hp, hx⟩ := mem_iUnion₂.mp (hf (mem_univ x))
  exact mem_iUnion₂.mpr ⟨p.val, mem_image_of_mem _ hp, hx⟩

/-- A generic point with trivial stabilizer can be replaced by any closed
specialization in the test for a discrete kernel. -/
theorem vanDouwen [HasClosedPoint X] [ArtinianSpace X]
    (h : ¬ ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X)
    (hi : ¬ HasIsolatedPoint X) : VanDouwenDSpace X := by
  obtain ⟨p, hp⟩ := exists_injective_eval h
  obtain ⟨y, hy⟩ := HasClosedPoint.exists_isClosed (X := X)
  apply discreteKernel
  intro x
  exact (alternatives hp x).elim
    (fun hxp ↦ ⟨y, hy, hxp.trans (specializes_all hp hi y)⟩) id

omit [CompactSpace X] in
/-- In a collectionwise Hausdorff space a point has at most one closed
specialization. -/
theorem unique_closed [CollectionwiseHausdorffSpace X] {x y z : X}
    (hy : y ∈ closedPoints X) (hz : z ∈ closedPoints X) (hxy : x ⤳ y) (hxz : x ⤳ z) :
    y = z := by
  let D : Set X := {y, z}
  have hd : D ⊆ closedPoints X := insert_subset hy (singleton_subset_iff.mpr hz)
  have hc : IsClosed D := IsClosed.union hy hz
  obtain ⟨U, ho, hu, hdis⟩ := CollectionwiseHausdorffSpace.expand D hc
    ((finite_singleton z).insert y |>.isDiscrete_of_subset_closedPoints hd)
  let i : D := ⟨y, Or.inl rfl⟩
  let j : D := ⟨z, Or.inr rfl⟩
  by_contra hne
  have hij : i ≠ j := fun he ↦ hne (congrArg Subtype.val he)
  exact disjoint_left.mp (hdis hij) (hxy.mem_open (ho i) (hu i)) (hxz.mem_open (ho j) (hu j))

/-- With one exceptional point it suffices to add one set to a disjoint family
of open kernels of closed points. -/
theorem dimension [AlexandrovDiscrete X] [CollectionwiseHausdorffSpace X]
    (h : ¬ ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X) :
    DimAtMostOneSpace X := by
  classical
  obtain ⟨p, hp⟩ := exists_injective_eval h
  refine ⟨fun m U ho hc ↦ ?_⟩
  have hh (x : X) : ∃ i, x ∈ U i := mem_iUnion.mp (hc.symm ▸ mem_univ x)
  choose f hf using hh
  let S (i : Fin m) := {y ∈ closedPoints X | f y = i} ∪ {y | y = p ∧ f y = i}
  let V (i : Fin m) := ⋃ y ∈ S i, nhdsKer ({y} : Set X)
  refine ⟨V, fun i ↦ isOpen_biUnion fun _ _ ↦ isOpen_nhdsKer, ?_, ?_, fun x ↦ ?_⟩
  · intro i x hx
    obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp hx
    have he : f y = i := hy.elim And.right And.right
    exact (mem_nhdsKer_singleton.mp hxy).mem_open (ho i) (he ▸ hf y)
  · apply eq_univ_of_forall
    intro x
    have cover (y : X) (hy : y ∈ S (f y)) (hxy : x ⤳ y) : x ∈ ⋃ i, V i :=
      mem_iUnion.mpr ⟨f y, mem_iUnion₂.mpr ⟨y, hy, mem_nhdsKer_singleton.mpr hxy⟩⟩
    rcases alternatives hp x with hxp | ⟨y, hy, hxy⟩
    · exact cover p (Or.inr ⟨rfl, rfl⟩) hxp
    · exact cover y (Or.inl ⟨hy, rfl⟩) hxy
  · let A := {i | ∃ y ∈ closedPoints X, x ⤳ y ∧ f y = i}
    have hA : A.Subsingleton := by
      rintro i ⟨y, hy, hxy, rfl⟩ j ⟨z, hz, hxz, rfl⟩
      exact congrArg f (unique_closed hy hz hxy hxz)
    have sub : {i | x ∈ V i} ⊆ insert (f p) A := by
      intro i hi
      obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp hi
      rcases hy with ⟨hy, hf⟩ | ⟨rfl, hf⟩
      · exact Or.inr ⟨y, hy, mem_nhdsKer_singleton.mp hxy, hf⟩
      · exact Or.inl hf.symm
    exact (ncard_le_ncard sub).trans ((ncard_insert_le _ _).trans
      (Nat.add_le_add_right (ncard_le_one_iff_subsingleton.mpr hA) 1))

end TopologyByExample.PointStabilizers
