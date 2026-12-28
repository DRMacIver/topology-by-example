/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendroidHelly

/-!
# Intersections of images in a dendroid

For any collection of maps from a compact connected space to a dendroid,
testing for an intersection of all ranges reduces to testing pairs.
If two ranges are disjoint, a whole nondegenerate arc occurs in every
point track of any homotopy joining the maps. In particular, an empty
kernel of steadiness forces a common nondegenerate arc in all orbits
under self-maps homotopic to the identity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.Dendroids

open scoped unitInterval
open ContinuousMap

variable {X : Type} [TopologicalSpace X] {Y : Type*} [TopologicalSpace Y]
  {F : Set C(Y, X)}

/-- The points belonging to the image of every map in the collection. -/
def commonImage (F : Set C(Y, X)) : Set X :=
  {x | ∀ f ∈ F, x ∈ range f}

/-- Points of a space that remain in the image throughout every deformation
of the identity. -/
def kernel (X : Type*) [TopologicalSpace X] : Set X :=
  {x | ∀ f : C(X, X), (ContinuousMap.id X).Homotopic f → x ∈ range f}

/-- All values attainable at a point by deforming the identity. -/
def orbit (x : X) : Set X :=
  {y | ∃ f : C(X, X), (ContinuousMap.id X).Homotopic f ∧ f x = y}

variable (hX : Dendroid X)

section Ranges

variable [CompactSpace Y] [ConnectedSpace Y]

include hX

/-- An arbitrary collection of maps of a compact connected space into a
dendroid has a common image point if and only if any two ranges intersect. -/
theorem commonImage_nonempty :
    (commonImage F).Nonempty ↔ ∀ f ∈ F, ∀ g ∈ F, (range f ∩ range g).Nonempty := by
  refine ⟨fun ⟨x, hx⟩ f hf g hg => ⟨x, hx f hf, hx g hg⟩, fun h => ?_⟩
  have : T2Space X := hX.1.1.2.2.2
  let R := (fun f : C(Y, X) => range f) '' F
  have hcl : ∀ A ∈ R, IsClosed A := by
    rintro _ ⟨f, -, rfl⟩
    exact (isCompact_range f.continuous).isClosed
  have hc : ∀ A ∈ R, ArcConvex A := by
    rintro _ ⟨f, -, rfl⟩
    exact arcConvex_of_compact (isCompact_range f.continuous) (isPreconnected_range f.continuous)
  have hi : ∀ A ∈ R, ∀ B ∈ R, (A ∩ B).Nonempty := by
    rintro _ ⟨f, hf, rfl⟩ _ ⟨g, hg, rfl⟩
    exact h f hf g hg
  obtain ⟨x, hx⟩ := helly hX hcl hc hi
  exact ⟨x, fun f hf => mem_sInter.mp hx _ ⟨f, hf, rfl⟩⟩

/-- When nonempty, the intersection of the ranges is a subcontinuum. -/
theorem commonImage_continuum (hn : (commonImage F).Nonempty) :
    IsCompact (commonImage F) ∧ IsPathConnected (commonImage F) := by
  have : CompactSpace X := hX.1.1.2.1
  have : T2Space X := hX.1.1.2.2.2
  have he : commonImage F = ⋂ f ∈ F, range f := by ext; simp [commonImage]
  refine ⟨?_, (pathConnected_iff hX).mpr ⟨hn, ?_⟩⟩
  · rw [he]
    exact (isClosed_biInter fun f _ => (isCompact_range f.continuous).isClosed).isCompact
  intro x y hx hy z hz f hf
  exact arcConvex_of_compact (isCompact_range f.continuous)
    (isPreconnected_range f.continuous) (hx f hf) (hy f hf) hz

/-- Failure of the intersection property has two witnesses with disjoint images. -/
theorem disjoint_of_empty (he : commonImage F = ∅) :
    ∃ f ∈ F, ∃ g ∈ F, Disjoint (range f) (range g) := by
  by_contra! hn
  obtain ⟨x, hx⟩ := (commonImage_nonempty hX).mpr fun f hf g hg =>
    Set.not_disjoint_iff_nonempty_inter.mp (hn f hf g hg)
  rw [he] at hx
  exact hx

/-- Two maps with disjoint ranges in a dendroid admit a common nondegenerate
arc in every point track of every homotopy from one map to the other. -/
theorem common_track {f g : C(Y, X)} (hd : Disjoint (range f) (range g)) :
    ∃ p q : X, p ≠ q ∧ ∀ (H : Homotopy f g) (y : Y),
      hull p q ⊆ range (fun t : I => H (t, y)) := by
  have : T2Space X := hX.1.1.2.2.2
  have hf := (isCompact_range f.continuous).isClosed
  have hg := (isCompact_range g.continuous).isClosed
  obtain ⟨y₀⟩ := (inferInstance : Nonempty Y)
  have hx := mem_range_self (f := ⇑f) y₀
  have hy := mem_range_self (f := ⇑g) y₀
  obtain ⟨p, hp, hpn⟩ := between_closed hX hf hg hd hx hy
  have hpd : Disjoint (range f) (range g ∪ {p}) :=
    Set.disjoint_union_right.mpr ⟨hd, disjoint_singleton_right.mpr fun h => hpn (.inl h)⟩
  obtain ⟨q, hq, hqn⟩ := between_closed hX hf (hg.union isClosed_singleton) hpd hx (.inl hy)
  refine ⟨p, q, fun he => hqn (.inr (.inr he.symm)), fun H y => ?_⟩
  have ht : Continuous fun t : I => H (t, y) :=
    H.continuous.comp (continuous_id.prodMk continuous_const)
  have hc := common_part hX (arcConvex_of_compact (isCompact_range f.continuous)
    (isPreconnected_range f.continuous)) (arcConvex_of_compact (isCompact_range g.continuous)
    (isPreconnected_range g.continuous)) hx hy (mem_range_self y) (mem_range_self y)
  refine (hull_sub hX (hc ⟨hp, hpn⟩) (hc ⟨hq, fun h =>
    hqn (h.imp_right Or.inl)⟩)).trans ?_
  exact hull_subset (isCompact_range ht).isClosed (isPreconnected_range ht)
    ⟨0, H.apply_zero y⟩ ⟨1, H.apply_one y⟩

end Ranges

/-- A point occurring in all value sets of a deformation class can be replaced
by any point it can itself reach by a deformation. -/
theorem orbit_subset {p q : X} (h : q ∈ orbit p) : orbit q ⊆ orbit p := by
  obtain ⟨f, hf, rfl⟩ := h
  rintro _ ⟨g, hg, rfl⟩
  exact ⟨g.comp f, hg.comp hf, rfl⟩

/-- Every time slice of a homotopy belongs to the class of its initial map. -/
theorem homotopic_slice {f g : C(Y, X)} (H : Homotopy f g) (t : I) :
    f.Homotopic (H.curry t) := by
  refine ⟨⟨⟨fun p => H (t * p.1, p.2), ?_⟩, ?_, ?_⟩⟩
  · exact H.continuous.comp ((continuous_const.mul continuous_fst).prodMk continuous_snd)
  · intro x
    change H (t * 0, x) = _
    rw [mul_zero, H.apply_zero]
  · intro x
    change H (t * 1, x) = _
    rw [mul_one]
    rfl

include hX

/-- The kernel of steadiness is nonempty precisely when every two
deformations of the identity have intersecting final images. -/
theorem kernel_nonempty :
    (kernel X).Nonempty ↔ ∀ f g : C(X, X), (ContinuousMap.id X).Homotopic f →
      (ContinuousMap.id X).Homotopic g → (range f ∩ range g).Nonempty := by
  have : CompactSpace X := hX.1.1.2.1
  have : ConnectedSpace X := hX.1.1.2.2.1
  exact (commonImage_nonempty hX (F := {f | (ContinuousMap.id X).Homotopic f})).trans
    ⟨fun h f g hf hg => h f hf g hg, fun h f hf g hg => h f g hf hg⟩

/-- A nonempty kernel of steadiness is a compact arcwise connected set. -/
theorem kernel_continuum (hn : (kernel X).Nonempty) :
    IsCompact (kernel X) ∧ IsPathConnected (kernel X) := by
  have : CompactSpace X := hX.1.1.2.1
  have : ConnectedSpace X := hX.1.1.2.2.1
  exact commonImage_continuum hX (F := {f | (ContinuousMap.id X).Homotopic f}) hn

/-- An empty kernel forces a nondegenerate arc reachable from *every*
point by deformations of the identity. -/
theorem common_orbit_arc (he : kernel X = ∅) :
    ∃ p q : X, p ≠ q ∧ ∀ x : X, hull p q ⊆ orbit x := by
  have : CompactSpace X := hX.1.1.2.1
  have : ConnectedSpace X := hX.1.1.2.2.1
  obtain ⟨f, hf, g, hg, hd⟩ := disjoint_of_empty hX
    (F := {f | (ContinuousMap.id X).Homotopic f}) he
  change (ContinuousMap.id X).Homotopic f at hf
  obtain ⟨H⟩ := hf.symm.trans hg
  obtain ⟨p, q, hpq, h⟩ := common_track hX hd
  refine ⟨p, q, hpq, fun x y hy => ?_⟩
  obtain ⟨t, ht⟩ := h H x hy
  exact ⟨H.curry t, hf.trans (homotopic_slice H t), ht⟩

/-- With empty kernel there is a least nonempty subset invariant under
every deformation of the identity. It is the orbit of each of its points
and contains a nondegenerate arc. -/
theorem least_invariant (he : kernel X = ∅) :
    ∃ K : Set X, K.Nontrivial ∧ (∀ x ∈ K, orbit x = K) ∧
      ∀ A : Set X, A.Nonempty → (∀ x ∈ A, orbit x ⊆ A) → K ⊆ A := by
  obtain ⟨p, q, hpq, h⟩ := common_orbit_arc hX he
  refine ⟨orbit p, ⟨p, h p (left_mem p q), q, h p (right_mem p q), hpq⟩,
    fun x hx => (orbit_subset hx).antisymm (orbit_subset (h x (left_mem p q))), ?_⟩
  rintro A ⟨x, hx⟩ ha
  exact ha p (ha x hx (h x (left_mem p q)))

end TopologyByExample.Dendroids
