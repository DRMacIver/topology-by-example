/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecOrder
public import TopologyByExample.Theorems.StarHausdorff
public import TopologyByExample.Theorems.StarCoverImages

/-!
# Strong star-compactness and closed nonisolated points in nodec spaces

Disjoint open sets cannot each contain a closed nonisolated point.
In a Hausdorff image, an infinite set of values at such points would
have an accumulation point and give disjoint open sets of this kind.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologyByExample.StarCover Function Filter

namespace TopologyByExample.NodecSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- There is no disjoint sequence of open sets each containing a closed
nonisolated point. -/
theorem no_disjoint_closed (h : NodecSpace X) (hs : StronglyStarCompact X)
    (U : ℕ → Set X) (ho : ∀ n, IsOpen (U n)) (hd : Pairwise (Disjoint on U))
    (hp : ∀ n, ∃ x ∈ U n, IsClosed ({x} : Set X) ∧ ¬ IsOpen ({x} : Set X)) : False := by
  choose x hx hc hi using hp
  have inj (p : ℕ → X) (hm : ∀ n, p n ∈ U n) : Injective p := by
    intro i j he
    exact by_contra fun hn ↦ disjoint_left.mp (hd hn) (hm i) (he.symm ▸ hm j)
  have disc : IsDiscrete (range x) := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
    rintro _ ⟨n, rfl⟩
    refine ⟨_, ho n, Subset.antisymm ?_ (singleton_subset_iff.mpr ⟨hx n, mem_range_self n⟩)⟩
    rintro _ ⟨hm, i, rfl⟩
    exact congrArg x (by_contra fun hn ↦ disjoint_left.mp (hd hn) (hx i) hm)
  have closed := h.closed_discrete disc (forall_mem_range.mpr hc) (forall_mem_range.mpr hi)
  obtain ⟨A, ha, he⟩ := PointStar.hit_discrete hs closed disc (inj x hx) mem_range_self U ho hx
  choose p hp hm using he
  exact (infinite_range_of_injective (inj p hm)).not_finite
    ((show A.Finite from ha).subset (range_subset_iff.mpr hp))

/-- A continuous map into a Hausdorff space takes only finitely many values
on the closed nonisolated points of a strongly star-compact nodec space. -/
theorem finite_image_closed [T2Space Y] (h : NodecSpace X) (hs : StronglyStarCompact X)
    {f : X → Y} (hf : Continuous f) :
    (f '' {x | IsClosed ({x} : Set X) ∧ ¬ IsOpen ({x} : Set X)}).Finite := by
  let D := {x : X | IsClosed ({x} : Set X) ∧ ¬ IsOpen ({x} : Set X)}
  let g := rangeFactorization f
  have hg : Continuous g := hf.rangeFactorization
  have hs' : StronglyStarCompact (range f) := PointStar.image hs hg rangeFactorization_surjective
  have := hs'.countablyCompact
  suffices (g '' D).Finite by
    refine (this.image Subtype.val).subset ?_
    rintro _ ⟨x, hx, rfl⟩
    exact ⟨g x, mem_image_of_mem g hx, rfl⟩
  by_contra hn
  obtain ⟨p, -, hp⟩ := CountablyCompactSpace.isCountablyCompact_univ.exists_accPt_of_infinite
    (subset_univ (g '' D)) hn
  let I := {V : Set (range f) // IsOpen V ∧ p ∈ V}
  have step (V : I) : ∃ W : I, ∃ U : Set (range f), W.val ⊆ V.val ∧ U ⊆ V.val ∧
      Disjoint W.val U ∧ IsOpen U ∧ ∃ x ∈ D, g x ∈ U := by
    obtain ⟨y, ⟨hy, x, hx, rfl⟩, hne⟩ := accPt_iff_nhds.mp hp V.val
      (V.property.1.mem_nhds V.property.2)
    obtain ⟨W, U, hw, hu, hpw, hxu, hd⟩ := t2_separation hne.symm
    exact ⟨⟨W ∩ V.val, hw.inter V.property.1, hpw, V.property.2⟩, U ∩ V.val,
      inter_subset_right, inter_subset_right, hd.mono inter_subset_left inter_subset_left,
      hu.inter V.property.1, x, hx, hxu, hy⟩
  choose W U hw hu hd ho x hx hi using step
  let V : ℕ → I := Nat.rec ⟨univ, isOpen_univ, mem_univ _⟩ fun _ ↦ W
  have anti : Antitone fun n ↦ (V n).val := antitone_nat_of_succ_le fun n ↦ hw (V n)
  have disj {n m : ℕ} (hnm : n < m) : Disjoint (U (V n)) (U (V m)) :=
    (hd (V n)).symm.mono_right ((hu _).trans (anti hnm))
  refine h.no_disjoint_closed hs (fun n ↦ g ⁻¹' U (V n)) (fun n ↦ (ho _).preimage hg)
    (fun n m hnm ↦ ?_) (fun n ↦ ⟨x (V n), hi _, hx _⟩)
  exact (hnm.lt_or_gt.elim disj fun e ↦ (disj e).symm).preimage g

end TopologyByExample.NodecSpace
