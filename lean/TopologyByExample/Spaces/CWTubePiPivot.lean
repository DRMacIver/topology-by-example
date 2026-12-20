/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWTubeBase
public import TopologyByExample.Spaces.CWTubePiPath
import Mathlib.Data.Set.Card

/-!
# A path from a disjoint face pair to a section

Choose a vertex of the second face, shrink to its singleton, adjoin a fixed
ghost, and then shrink to the ghost singleton. The resulting path class is
independent of the choice. Indeed one may keep two chosen vertices in the
intermediate faces, since with four ghosts every triple is a dual face.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWTube

open CategoryTheory Set Topology Topology.WithUpperSet Arrows

variable {V : Type} (K : Complex V)

/-- First projection, using the upper topologies on both orders. -/
def projection : C(WithUpperSet (Pairs K), WithUpperSet (Faces K)) :=
  ⟨fun x ↦ toUpperSet (fst K (ofUpperSet x)),
    Topology.IsUpperSet.monotone_iff_continuous.mp (fst K).monotone⟩

namespace Pivot

/-- The original order on the set equipped with its upper topology. -/
local instance upperPartial (A : Type) [PartialOrder A] : PartialOrder (WithUpperSet A) :=
  inferInstanceAs (PartialOrder A)

variable (hg : Ghosts K 4)

/-- Fix a single ghost once and for all. -/
def ghost : V := hg.choose 0

theorem ghost_out {s : Set V} (hs : K.face s) : ghost K hg ∉ s :=
  fun h ↦ hg.choose_spec 0 (K.lower (singleton_subset_iff.mpr h) hs)

include hg in
theorem three (i j k : V) : K.dual.face {i, j, k} := by
  have h : ({i, j, k} : Set V).ncard < (range hg.choose).ncard := by
    rw [ncard_range_of_injective hg.choose.injective, Nat.card_fin]
    have hi := ncard_insert_le i ({j, k} : Set V)
    have hj := ncard_insert_le j ({k} : Set V)
    rw [ncard_singleton] at hj
    omega
  obtain ⟨_, ⟨a, rfl⟩, ha⟩ := exists_mem_notMem_of_ncard_lt_ncard h
  exact fun hs ↦ hg.choose_spec a (K.lower (singleton_subset_iff.mpr ha) hs)

theorem one : K.dual.face {ghost K hg} :=
  K.dual.lower (singleton_subset_iff.mpr (mem_insert _ _))
    (three K hg (ghost K hg) (ghost K hg) (ghost K hg))

/-- Fill in the second coordinate by the ghost singleton. -/
def sectionMap : C(WithUpperSet (Faces K), WithUpperSet (Pairs K)) where
  toFun x := toUpperSet ⟨((ofUpperSet x).val, {ghost K hg}), (ofUpperSet x).property.1,
    singleton_nonempty _, disjoint_singleton_right.mpr (ghost_out K hg (ofUpperSet x).property.2),
    (ofUpperSet x).property.2, one K hg⟩
  continuous_toFun := by
    apply Topology.IsUpperSet.monotone_iff_continuous.mp
    intro x y h
    exact And.intro h (le_refl ({ghost K hg} : Set V))

/-- The endomorphism replacing the second face by the ghost singleton. -/
def replace : C(WithUpperSet (Pairs K), WithUpperSet (Pairs K)) :=
  (sectionMap K hg).comp (projection K)

theorem replace_mono : Monotone (replace K hg) :=
  fun _ _ h ↦ ⟨h.1, le_rfl⟩

variable {K} (x : WithUpperSet (Pairs K)) {s : Set V}

/-- The available labels for the second face. -/
abbrev labels := (ofUpperSet x).val.2

/-- Keep just the chosen nonempty subset of labels. -/
def small (hs : s.Nonempty) (h : s ⊆ labels x) : WithUpperSet (Pairs K) :=
  toUpperSet ⟨((ofUpperSet x).val.1, s), (ofUpperSet x).property.1, hs,
    Disjoint.mono_right h (ofUpperSet x).property.2.2.1, (ofUpperSet x).property.2.2.2.1,
    K.dual.lower h (ofUpperSet x).property.2.2.2.2⟩

/-- Keep the chosen subset together with the fixed ghost. -/
def large (h : s ⊆ labels x) (hd : K.dual.face (insert (ghost K hg) s)) :
    WithUpperSet (Pairs K) :=
  toUpperSet ⟨((ofUpperSet x).val.1, insert (ghost K hg) s), (ofUpperSet x).property.1,
    insert_nonempty _ _, disjoint_insert_right.mpr
      ⟨ghost_out K hg (ofUpperSet x).property.2.2.2.1,
       Disjoint.mono_right h (ofUpperSet x).property.2.2.1⟩,
    (ofUpperSet x).property.2.2.2.1, hd⟩

/-- The path going down to the chosen subset and then across to the section. -/
def detour (hs : s.Nonempty) (h : s ⊆ labels x)
    (hd : K.dual.face (insert (ghost K hg) s)) :
    FundamentalGroupoid.mk x ⟶ FundamentalGroupoid.mk (replace K hg x) :=
  zig (u := small x hs h) (v := large hg x h hd)
    ⟨le_rfl, h⟩ ⟨le_rfl, subset_insert _ _⟩ ⟨le_rfl, singleton_subset_iff.mpr (mem_insert _ _)⟩

variable {x}

theorem detour_square {y : WithUpperSet (Pairs K)} {t : Set V}
    (hs : s.Nonempty) (h : s ⊆ labels x) (hd : K.dual.face (insert (ghost K hg) s))
    (ht : t.Nonempty) (k : t ⊆ labels y) (kd : K.dual.face (insert (ghost K hg) t))
    (hxy : x ≤ y) (hst : s ⊆ t) :
    up hxy ≫ detour hg y ht k kd =
      detour hg x hs h hd ≫ up (replace_mono K hg hxy) :=
  zig_square (u := small x hs h) (v := large hg x h hd)
    (u' := small y ht k) (v' := large hg y k kd)
    _ _ _ _ _ _ hxy ⟨hxy.1, hst⟩ ⟨hxy.1, insert_subset_insert hst⟩ (replace_mono K hg hxy)

theorem two (i : V) : K.dual.face {ghost K hg, i} :=
  K.dual.lower (insert_subset_insert (singleton_subset_iff.mpr (mem_insert _ _)))
    (three K hg (ghost K hg) i i)

/-- Start the detour with a single label. -/
def via {i : V} (h : i ∈ labels x) :
    FundamentalGroupoid.mk x ⟶ FundamentalGroupoid.mk (replace K hg x) :=
  detour hg x (singleton_nonempty i) (singleton_subset_iff.mpr h) (two hg i)

theorem via_eq {i j : V} (hi : i ∈ labels x) (hj : j ∈ labels x) :
    via hg hi = via hg hj := by
  have sub : ({i, j} : Set V) ⊆ labels x :=
    insert_subset hi (singleton_subset_iff.mpr hj)
  have hi' := detour_square hg (singleton_nonempty i) (singleton_subset_iff.mpr hi)
    (two hg i) (insert_nonempty _ _) sub (three K hg _ _ _) (le_refl x)
    (singleton_subset_iff.mpr (mem_insert i _))
  have hj' := detour_square hg (singleton_nonempty j) (singleton_subset_iff.mpr hj)
    (two hg j) (insert_nonempty _ _) sub (three K hg _ _ _) (le_refl x)
    (singleton_subset_iff.mpr (mem_insert_of_mem _ rfl))
  rw [up_refl, up_refl, Category.id_comp, Category.comp_id] at hi' hj'
  exact hi'.symm.trans hj'

/-- Each pair is joined to its image on the section. -/
def move (x : WithUpperSet (Pairs K)) :
    FundamentalGroupoid.mk x ⟶ FundamentalGroupoid.mk (replace K hg x) :=
  via hg (ofUpperSet x).property.2.1.choose_spec

theorem move_natural {y : WithUpperSet (Pairs K)} (hxy : x ≤ y) :
    up hxy ≫ move hg y = move hg x ≫ up (replace_mono K hg hxy) := by
  obtain ⟨i, hi⟩ := (ofUpperSet x).property.2.1
  have hi' : i ∈ labels y := hxy.2 hi
  unfold move
  rw [via_eq hg _ hi', via_eq hg _ hi]
  exact detour_square hg _ _ _ _ _ _ hxy Subset.rfl

end Pivot

end TopologyByExample.CWTube
