/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartOrdinal.Reflect
public import TopologyByExample.Spaces.GoodManifoldPart01

/-!
# Reflection at countable ordinal cuts

At a point approached by earlier indices, a W-group embedding
forces the topology from the left to agree with the ordinal topology
on a club of indices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartOrdinal

open GoodManifold OrdinalCombinatorics Order

/-- The least countable ordinal. -/
local instance : OrderBot Index := WellFoundedLT.toOrderBot Index

/-- Suprema of bounded sets of countable ordinals. -/
local instance : ConditionallyCompleteLinearOrderBot Index :=
  WellFoundedLT.conditionallyCompleteLinearOrderBot Index

/-- The order topology on the countable ordinals. -/
local instance : TopologicalSpace Index := Preorder.topology Index

local instance : OrderTopology Index := ⟨rfl⟩

private theorem bounded (A : Set Index) (ha : A.Countable) : BddAbove A := by
  obtain ⟨b,hb⟩ := exists_bound_of_countable ha
  exact ⟨b,fun _ hx ↦ (hb hx).le⟩

private theorem to_club {C : Set Index} (hc : IsClosed C) (hu : IsCofinal C) :
    IsClub C where
  dirSupClosed := by
    intro B hBA hB _ a ha
    exact hc.closure_subset (closure_mono hBA (ha.mem_closure hB))
  isCofinal := hu

/-- There is a club of cuts whose earlier segments are invariant
under a prescribed map of the first uncountable ordinal. -/
theorem closure_club (f : Index → Index) :
    ∃ C : Set Index, IsClub C ∧ ∀ c ∈ C, ∀ x < c, f x < c := by
  let g (n : ℕ) (h : Fin n → Index) := if hn : 0 < n then f (h ⟨0,hn⟩) else zero
  have hs (b : Index) : {x | id x < b}.Countable :=
    (countable_coe_iff.mp (inferInstance : Countable (Iio b)))
  obtain ⟨C,hc,hu,he⟩ := ChartWGroup.closed_cofinal_bounds bounded id hs g
  exact ⟨C, to_club hc hu, fun c h x hx ↦ he c h 1 (fun _ ↦ x) (fun _ ↦ hx)⟩

variable {X : Type*} [TopologicalSpace X] {a : Index → X}

/-- Earlier points that accumulate at an ordinal are cofinal
there in every neighbourhood, provided initial segments are closed. -/
theorem left_cluster (ha : Injective a) (hc : ∀ c, IsClosed (a '' Iic c))
    {c : Index} (hp : a c ∈ closure (a '' Iio c)) (b : Index) (hb : b < c) :
    a c ∈ closure (a '' Ioo b c) := by
  have hn : a c ∉ a '' Iic b := by
    rintro ⟨z,hz,h⟩
    exact hb.not_ge ((ha h).symm.trans_le hz)
  refine mem_closure_iff.mpr fun U hu hx ↦ ?_
  obtain ⟨_, ⟨hy,hn'⟩,⟨z,hz,rfl⟩⟩ := mem_closure_iff.mp hp _ (hu.inter
    (hc b).isOpen_compl) ⟨hx,hn⟩
  exact ⟨_,hy,z,⟨lt_of_not_ge fun h ↦ hn' ⟨z,h,rfl⟩,hz⟩,rfl⟩

/-- For an injection into a W-group subspace, a left cluster point
is a left limit at every ordinal cut in one club. -/
theorem ClosedIntersection.club_limit [T1Space X] (h : ClosedIntersection X)
    [EmbedsInWGroup X] (ha : Injective a) :
    ∃ C : Set Index, IsClub C ∧ ∀ c ∈ C, ∀ p : X,
      (∀ b < c, p ∈ closure (a '' Ioo b c)) →
      ∀ U ∈ 𝓝 p, ∃ b < c, ∀ z ∈ Ioo b c, a z ∈ U := by
  have hs (b : Index) : (Iio b).Countable := countable_coe_iff.mp inferInstance
  obtain ⟨C,hd,hu,he⟩ := h.reflect bounded hs ha continuous_id
  exact ⟨C, to_club hd hu, he⟩

/-- At a club of indices the topology on an injectively indexed
sequence in a W-group subspace agrees with the order topology from
below whenever the earlier points accumulate at that index. -/
theorem ClosedIntersection.ordinal [T1Space X] (h : ClosedIntersection X)
    [EmbedsInWGroup X] (ha : Injective a) (hc : ∀ c, IsClosed (a '' Iic c)) :
    ∃ C : Set Index, IsClub C ∧ ∀ c ∈ C, a c ∈ closure (a '' Iio c) →
      ∀ U ∈ 𝓝 (a c), ∃ b < c, ∀ z ∈ Ioo b c, a z ∈ U := by
  obtain ⟨C,hd,he⟩ := h.club_limit ha
  exact ⟨C, hd, fun c h hp ↦ he c h (a c) (left_cluster ha hc hp)⟩

end TopologyByExample.ChartOrdinal
