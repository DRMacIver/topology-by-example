/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianStemProduct
public import TopologyByExample.Theorems.ArtinianAttachmentModels
public import TopologyByExample.Theorems.ArtinianProductDimension
public import Mathlib.Topology.JacobsonSpace
public import Mathlib.Topology.ExtremallyDisconnected
import TopologyByExample.Theorems.ArtinianMarkedInfinite
import TopologyByExample.Theorems.CutMore
import Mathlib.Tactic.TypeStar

/-!
# Invariant marks on products

A long initial chain makes the generic point of each vertical line
recognisable. Over closed points of the first factor these generic
points are a finite invariant antichain with disjoint closures.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.ChainAttachment

variable {F Y : Type*} [TopologicalSpace F] [TopologicalSpace Y]

/-- The restriction of a homeomorphism to the closed points. -/
@[expose] def closedPerm (e : F ≃ₜ F) : Equiv.Perm (closedPoints F) where
  toFun x := ⟨e x, by
    rw [mem_closedPoints_iff, ← image_singleton]
    exact e.isClosedMap _ x.property⟩
  invFun x := ⟨e.symm x, by
    rw [mem_closedPoints_iff, ← image_singleton]
    exact e.symm.isClosedMap _ x.property⟩
  left_inv _ := Subtype.ext (e.symm_apply_apply _)
  right_inv _ := Subtype.ext (e.apply_symm_apply _)

/-- The mark over a closed point is the point with second coordinate $b$. -/
@[expose] def mark (b : Y) (i : closedPoints F) : F × Y := (i.val, b)

/-- Distinct marks are incomparable in the specialisation order. -/
theorem marks_incomparable (b : Y) (i j : closedPoints F)
    (h : mark b i ⤳ mark b j) : i = j :=
  Subtype.ext (show j.val = i.val from
    (specializes_prod.mp h).1.mem_closed i.property (mem_singleton _)).symm

/-- The closure of a mark at the generic level is its vertical line. -/
theorem mark_closure {b : Y} (hb : ∀ y, b ⤳ y) (i : closedPoints F) (z : F × Y) :
    z ∈ closure {mark b i} ↔ z.1 = i.val := by
  rw [← specializes_iff_mem_closure, specializes_prod]
  exact ⟨fun h ↦ h.1.mem_closed i.property (mem_singleton _), fun h ↦
    ⟨h.symm ▸ specializes_rfl, hb _⟩⟩

/-- Different marks have disjoint closures. -/
theorem marks_disjoint {b : Y} (hb : ∀ y, b ⤳ y) :
    Pairwise fun i j : closedPoints F ↦ Disjoint (closure {mark b i}) (closure {mark b j}) :=
  fun i j h ↦ disjoint_left.mpr fun z hi hj ↦ h
    (Subtype.ext (((mark_closure hb i z).mp hi).symm.trans ((mark_closure hb j z).mp hj)))

/-- With an ultraconnected second factor the marked closures are ultraconnected. -/
theorem marks_ultra [UltraconnectedSpace Y] {b : Y} (hb : ∀ y, b ⤳ y)
    (i : closedPoints F) : UltraconnectedSpace (closure {mark b i}) := by
  refine ultraconnectedSpace_iff_exists_specializes.mpr fun x y ↦ ?_
  obtain ⟨z, hx, hy⟩ := UltraconnectedSpace.exists_specializes x.val.2 y.val.2
  refine ⟨⟨(i.val, z), (mark_closure hb _ _).mpr rfl⟩, ?_, ?_⟩
  · exact (subtype_specializes_iff _ _).mpr (specializes_prod.mpr
      ⟨(mark_closure hb _ _ |>.mp x.property) ▸ specializes_rfl, hx⟩)
  exact (subtype_specializes_iff _ _).mpr (specializes_prod.mpr
    ⟨(mark_closure hb _ _ |>.mp y.property) ▸ specializes_rfl, hy⟩)

/-- Closed points of any Artinian space are finite in number. -/
theorem finite_closed [ArtinianSpace F] : Finite (closedPoints F) :=
  ((MarkedFibres.InfiniteBase.finite_ends F).subset fun _ h ↦ Or.inr h).to_subtype

/-- Products of two nontrivial spaces have no cut points. -/
theorem product_no_cut [Nontrivial F] [Nontrivial Y] : ¬HasCutPoint (F × Y) := by
  intro h
  rcases subsingleton_factor_of_hasCutPoint h with h | h
  · exact false_of_nontrivial_of_subsingleton F
  exact false_of_nontrivial_of_subsingleton Y

/-- Projection of closed product points to the second factor. -/
theorem product_no_closed (hn : ¬HasClosedPoint Y) : ¬HasClosedPoint (F × Y) := by
  intro _
  obtain ⟨⟨x, y⟩, hc⟩ := HasClosedPoint.exists_isClosed (X := F × Y)
  refine hn ⟨y, ?_⟩
  rw [show ({y} : Set Y) = (Prod.mk x) ⁻¹' {(x, y)} by ext; simp]
  exact hc.preimage (continuous_const.prodMk continuous_id)

/-- Nonempty finite T₀ spaces supply a closed point. -/
theorem finite_closed_nonempty [Finite F] [T0Space F] [Nonempty F] :
    Nonempty (closedPoints F) := by
  obtain ⟨x, _, hc⟩ := MarkedFibres.closed_above (Classical.arbitrary F)
  exact ⟨x, hc⟩

/-- When the product has closed points, take all of them as marks. -/
theorem closed_product_nonempty [Finite F] [T0Space F] [Nonempty F] [HasClosedPoint Y] :
    Nonempty (closedPoints (F × Y)) := by
  obtain ⟨x⟩ := finite_closed_nonempty (F := F)
  obtain ⟨y, hy⟩ := HasClosedPoint.exists_isClosed (X := Y)
  refine ⟨(x.val, y), ?_⟩
  rw [mem_closedPoints_iff, ← singleton_prod_singleton]
  exact (show IsClosed {x.val} from x.property).prod hy

open RigidChainProduct

variable [Finite F] [T0Space F] [T0Space Y]

/-- Every symmetry of the product permutes the chosen marks. -/
theorem marks_permuted (h : InitialChain Y (Nat.card F)) {b : Y} (hb : ∀ y, b ⤳ y)
    (e : F × Y ≃ₜ F × Y) :
    ∃ s : Equiv.Perm (closedPoints F), ∀ i, e (mark b i) = mark b (s i) := by
  have hl : PreservesLines F Y := h.preserves
  refine ⟨closedPerm (baseOfLines hl e b), fun i ↦ Prod.ext rfl ?_⟩
  let g := fibreOfLines hl e i.val b
  have hs : g b ⤳ b := by simpa using (hb (g.symm b)).map g.continuous
  exact (hs.antisymm (hb _)).eq

omit [T0Space F] [T0Space Y] in
/-- A long initial chain gives a distinct nonclosed specialisation of
every isolated point of the product. -/
theorem isolated_specialisation [Nonempty F] (h : InitialChain Y (Nat.card F))
    (x : F × Y) (hx : IsOpen {x}) :
    ∃ z, x ⤳ z ∧ x ≠ z ∧ ¬IsClosed {z} := by
  obtain ⟨f, hf, hall⟩ := h
  have hc : 0 < Nat.card F := Nat.card_pos
  let u : Fin (Nat.card F + 2) := ⟨1, by omega⟩
  let v : Fin (Nat.card F + 2) := ⟨2, by omega⟩
  have hb : f 0 ⤳ x.2 := by
    rcases hall x.2 with ⟨i, he⟩ | h'
    · exact he ▸ (hf 0 i).mpr (Fin.zero_le _)
    exact h' _
  have he : (x.1, f 0) = x := (specializes_prod.mpr
    ⟨specializes_rfl, hb⟩).mem_open hx (mem_singleton _)
  have hin : Function.Injective f := fun i j hij ↦ le_antisymm
    ((hf i j).mp (hij ▸ specializes_rfl)) ((hf j i).mp (hij ▸ specializes_rfl))
  refine ⟨(x.1, f u), specializes_prod.mpr ⟨specializes_rfl, ?_⟩, ?_, fun hs ↦ ?_⟩
  · rw [← show f 0 = x.2 from congrArg Prod.snd he]
    exact (hf 0 u).mpr (Fin.zero_le _)
  · intro he'
    exact (show (0 : Fin (Nat.card F + 2)) ≠ u by simp [u])
      (hin (congrArg Prod.snd (he.trans he')))
  have hz : (x.1, f v) = (x.1, f u) :=
    (specializes_prod.mpr ⟨specializes_rfl, (hf u v).mpr (by exact Nat.le_succ 1)⟩).mem_closed hs
      (mem_singleton _)
  exact (show v ≠ u by simp [u, v, Fin.ext_iff]) (hin (congrArg Prod.snd hz))

/-- In an extremally disconnected attachment, each mark is isolated. -/
theorem isolated_mark {X ι : Type*} [TopologicalSpace X] [AlexandrovDiscrete X] [T0Space X]
    {a : ι → X} {n : ℕ} {m : Fin (n + 1)} [ExtremallyDisconnected (ChainAttachment a m)]
    (i : ι) : IsOpen ({a i} : Set X) := by
  have he : (arm i : _ → ChainAttachment a m) '' Iic 0 = {arm i 0} := by
    rw [show Iic (0 : Fin (n + 1)) = {0} by ext; simp, image_singleton]
  have ho : IsOpen ({arm i 0} : Set (ChainAttachment a m)) := he ▸ open_segment i 0
  have hl := ExtremallyDisconnected.open_closure _ ho
  apply isOpen_iff_forall_specializes.mpr
  rintro x _ hx rfl
  have hs : (arm i 0 : ChainAttachment a m) ⤳ old x :=
    specializes_iff_mem_closure.mpr ((old_spec.mpr hx).mem_open hl
      (specializes_iff_mem_closure.mp (below i (Fin.zero_le m))))
  exact (hx.antisymm (across.mp hs).2).eq

/-- A continuous map to a discrete space with a generic point in each fibre
gives extremal disconnectedness. -/
theorem ed_of_generic_fibres {X Z : Type*} [TopologicalSpace X] [TopologicalSpace Z]
    [DiscreteTopology Z] (f : X → Z) (hf : Continuous f) (u : Z → X)
    (hu : ∀ x, u (f x) ⤳ x) : ExtremallyDisconnected X := by
  refine ⟨fun U ho ↦ ?_⟩
  have he : closure U = f ⁻¹' (u ⁻¹' U) := by
    ext x
    constructor
    · intro hx
      obtain ⟨y, hy, ht⟩ := mem_closure_iff.mp hx _ ((isOpen_discrete {f x}).preimage hf) rfl
      have h : f y = f x := hy
      exact show u (f x) ∈ U from h ▸ (hu y).mem_open ho ht
    exact fun hx ↦ (hu x).mem_closed isClosed_closure (subset_closure hx)
  rw [he]
  exact (isOpen_discrete _).preimage hf

/-- Attaching full chains below marks preserves normality. -/
theorem normal_iff {X ι : Type*} [TopologicalSpace X]
    {a : ι → X} {n : ℕ} {m : Fin (n + 1)} (hm : m = ⊤) :
    NormalSpace (ChainAttachment a m) ↔ NormalSpace X := by
  refine ⟨fun _ ↦ (old_closed (a := a) (m := m)).normalSpace, fun h ↦ ⟨?_⟩⟩
  intro S T hs ht hd
  have he := h.normal _ _ (hs.preimage old_closed.continuous)
    (ht.preimage old_closed.continuous) (hd.preimage old)
  exact (he.preimage continuous_project).mono (fun z hz ↦ (spec_project hm z).mem_closed hs hz)
    (fun z hz ↦ (spec_project hm z).mem_closed ht hz)

/-- The product attachment at marks over closed points is extremally
disconnected precisely for a discrete first factor. -/
theorem ed_mark_iff {b : Y} (hb : ∀ y, b ⤳ y) [ArtinianSpace Y]
    {n : ℕ} {m : Fin (n + 1)} :
    ExtremallyDisconnected (ChainAttachment (mark (F := F) b) m) ↔ DiscreteTopology F := by
  constructor
  · intro h
    have := ArtinianSpace.alexandrov (X := Y)
    refine discreteTopology_iff_isOpen_singleton.mpr fun x ↦ ?_
    obtain ⟨z, hs, hc⟩ := MarkedFibres.closed_above x
    have ho := isolated_mark (a := mark (F := F) b) (m := m) ⟨z, hc⟩
    have he : (x, b) = (z, b) := (specializes_prod.mpr
      ⟨hs, specializes_rfl⟩).mem_open ho (mem_singleton _)
    rw [show x = z from congrArg Prod.fst he]
    have he' : ({z} : Set F) = (fun t ↦ (t, b)) ⁻¹' {mark b (⟨z, hc⟩ : closedPoints F)} := by
      ext; simp [mark]
    rw [he']
    exact ho.preimage (continuous_id.prodMk continuous_const)
  intro _
  let g (x : F) : closedPoints F := ⟨x, isClosed_discrete _⟩
  refine ed_of_generic_fibres (Prod.fst ∘ project) (continuous_fst.comp continuous_project)
    (fun x ↦ arm (g x) 0) ?_
  rintro (⟨x, y⟩ | ⟨i, j⟩)
  · exact across.mpr ⟨Fin.zero_le _, specializes_prod.mpr ⟨specializes_rfl, hb y⟩⟩
  exact arm_spec.mpr ⟨Subtype.ext rfl, Fin.zero_le _⟩

end TopologyByExample.ChainAttachment
