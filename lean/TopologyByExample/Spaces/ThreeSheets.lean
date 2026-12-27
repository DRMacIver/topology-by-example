/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.Refinements
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Data.Nat.Pairing

/-!
# Three sheets over a Lindelöf space

An open neighbourhood on either of two outer sheets contains a punctured
neighbourhood on the middle sheet. For an uncountable Lindelöf base this
forces double coverage on the middle sheet, even for a prescribed sequence
of refinements. The construction preserves Rothberger selection and, over
a T₁ base, the property that singletons are Gδ.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

open CoverGames

universe u

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem select_image (hr : Wins .point .one .sequence Y)
    (f : Y → X) (hf : Continuous f) (U : ℕ → Set (Set X)) (hu : ∀ n, Legal .point (U n)) :
    ∃ g : ℕ → Set X, (∀ n, g n ∈ U n) ∧ ∀ y, ∃ n, f y ∈ g n := by
  let V (n : ℕ) := (fun s ↦ f ⁻¹' s) '' U n
  have hv (n : ℕ) : Legal .point (V n) := by
    refine ⟨(hu n).1.image _, ?_, fun h ↦ (h rfl).elim, ?_⟩
    · rintro _ ⟨s, hs, rfl⟩
      exact ((hu n).2.1 s hs).preimage hf
    rintro _ ⟨y, rfl⟩
    obtain ⟨s, hs, hfy⟩ := (hu n).2.2.2 {f y} ⟨_, rfl⟩
    exact ⟨_, mem_image_of_mem _ hs, singleton_subset_iff.mpr (hfy (mem_singleton _))⟩
  obtain ⟨F, _, hF⟩ := hr.out
  obtain ⟨hs, hc⟩ := hF V hv
  have h (n : ℕ) : ∃ s ∈ U n, F V n = {f ⁻¹' s} := by
    obtain ⟨t, ht⟩ := (hs n).2
    obtain ⟨s, hs, rfl⟩ := (hs n).1 (ht.symm ▸ mem_singleton t)
    exact ⟨s, hs, ht⟩
  choose g hg he using h
  refine ⟨g, hg, fun y ↦ ?_⟩
  obtain ⟨t, ht, hyt⟩ := hc {y} ⟨y, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp ht
  rw [he n, mem_singleton_iff] at hn
  subst t
  exact ⟨n, hyt (mem_singleton y)⟩

/-- A countable family of continuous images of a Rothberger space has
Rothberger union. Give each image its own infinite set of innings. -/
theorem CoverGames.Wins.rothberger_of_images (hr : Wins .point .one .sequence Y)
    {ι : Type*} [Countable ι] [Nonempty ι] (f : ι → Y → X)
    (hf : ∀ i, Continuous (f i)) (hc : ∀ x, ∃ i y, f i y = x) :
    Wins .point .one .sequence X := by
  classical
  obtain ⟨e, he⟩ := exists_surjective_nat ι
  have select (U : ℕ → Set (Set X)) (hu : ∀ n, Legal .point (U n)) :
      ∃ g : ℕ → Set X, (∀ n, g n ∈ U n) ∧ ∀ x, ∃ n, x ∈ g n := by
    choose g hg hs using fun m : ℕ ↦ select_image hr (f (e m)) (hf _)
      (fun n ↦ U (m.pair n)) (fun _ ↦ hu _)
    refine ⟨fun n ↦ g n.unpair.1 n.unpair.2, fun n ↦ ?_, fun x ↦ ?_⟩
    · simpa only [Nat.pair_unpair] using hg n.unpair.1 n.unpair.2
    obtain ⟨i, y, rfl⟩ := hc x
    obtain ⟨m, rfl⟩ := he i
    obtain ⟨n, hn⟩ := hs m y
    exact ⟨m.pair n, by simpa only [Nat.unpair_pair] using hn⟩
  choose! g hg hs using select
  refine ⟨fun U n ↦ {g U n}, fun U V _ he ↦ ?_, fun U hu ↦ ?_⟩
  · rw [show U = V from funext fun i ↦ he i trivial]
  refine ⟨fun n ↦ ⟨singleton_subset_iff.mpr (hg U hu n), _, rfl⟩, ?_⟩
  rintro _ ⟨x, rfl⟩
  obtain ⟨n, hn⟩ := hs U hu x
  exact ⟨_, mem_iUnion.mpr ⟨n, rfl⟩, singleton_subset_iff.mpr hn⟩

/-- Two outer sheets indexed by the booleans, and one middle sheet. -/
structure ThreeSheets (Y : Type u) where
  /-- The point in the base. -/
  base : Y
  /-- The middle sheet has label none. -/
  sheet : Option Bool

namespace ThreeSheets

/-- Near any point, openness on its own sheet is accompanied by openness
away from the centre on the middle sheet. -/
instance : TopologicalSpace (ThreeSheets Y) where
  IsOpen S := ∀ y d, mk y d ∈ S → ∃ U : Set Y, IsOpen U ∧ y ∈ U ∧
    (∀ z ∈ U, mk z d ∈ S) ∧ ∀ z ∈ U, z ≠ y → mk z none ∈ S
  isOpen_univ := fun _ _ _ ↦
    ⟨univ, isOpen_univ, trivial, fun _ _ ↦ trivial, fun _ _ _ ↦ trivial⟩
  isOpen_inter S T hs ht y d h := by
    obtain ⟨U, hu, hy, h₁, h₂⟩ := hs y d h.1
    obtain ⟨V, hv, hz, h₃, h₄⟩ := ht y d h.2
    exact ⟨U ∩ V, hu.inter hv, ⟨hy, hz⟩, fun z h ↦ ⟨h₁ z h.1, h₃ z h.2⟩,
      fun z h hn ↦ ⟨h₂ z h.1 hn, h₄ z h.2 hn⟩⟩
  isOpen_sUnion S hs y d h := by
    obtain ⟨T, ht, hy⟩ := mem_sUnion.mp h
    obtain ⟨U, hu, hy', h₁, h₂⟩ := hs T ht y d hy
    exact ⟨U, hu, hy', fun z h ↦ mem_sUnion.mpr ⟨T, ht, h₁ z h⟩,
      fun z h hn ↦ mem_sUnion.mpr ⟨T, ht, h₂ z h hn⟩⟩

/-- Each individual sheet is a continuous image of the base. -/
theorem continuous_sheet (d : Option Bool) : Continuous (fun y : Y ↦ mk y d) := by
  apply continuous_def.mpr
  intro S hs
  apply isOpen_iff_mem_nhds.mpr
  intro y hy
  obtain ⟨U, hu, hyu, hsub, _⟩ := hs y d hy
  exact Filter.mem_of_superset (hu.mem_nhds hyu) fun z hz ↦ hsub z hz

/-- Three sheets over a Rothberger space form a Rothberger space. -/
theorem rothberger (hr : Wins .point .one .sequence Y) :
    Wins .point .one .sequence (ThreeSheets Y) :=
  hr.rothberger_of_images (fun d y ↦ mk y d) continuous_sheet fun x ↦ ⟨x.sheet, x.base, rfl⟩

/-- Three sheets over a Lindelöf space form a Lindelöf space. -/
theorem lindelofSpace [LindelofSpace Y] : LindelofSpace (ThreeSheets Y) := by
  refine ⟨?_⟩
  have he : (univ : Set (ThreeSheets Y)) = ⋃ d, range (fun y : Y ↦ mk y d) := by
    symm
    exact eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x.sheet, x.base, rfl⟩
  rw [he]
  exact isLindelof_iUnion fun d ↦ isLindelof_range (continuous_sheet d)

/-- Delete the other two points over the centre from a full inverse image. -/
private def test (x : ThreeSheets Y) (U : Set Y) : Set (ThreeSheets Y) :=
  {z | z.base ∈ U ∧ (z.base = x.base → z = x)}

private theorem isOpen_test [T1Space Y] (x : ThreeSheets Y) {U : Set Y}
    (hu : IsOpen U) : IsOpen (test x U) := by
  intro y d hy
  change y ∈ U ∧ (y = x.base → mk y d = x) at hy
  by_cases he : y = x.base
  · refine ⟨U, hu, hy.1, fun z hz ↦ ⟨hz, fun h ↦ ?_⟩, fun z hz hn ↦ ?_⟩
    · exact (congrArg (fun w ↦ mk w d) (h.trans he.symm)).trans (hy.2 he)
    exact ⟨hz, fun h ↦ (hn (h.trans he.symm)).elim⟩
  exact ⟨U \ {x.base}, hu.sdiff isClosed_singleton, ⟨hy.1, he⟩,
    fun _ h ↦ ⟨h.1, fun e ↦ (h.2 e).elim⟩, fun _ h _ ↦ ⟨h.1, fun e ↦ (h.2 e).elim⟩⟩

/-- Countable pseudocharacter passes to the three sheets. -/
theorem gdelta_points [T1Space Y] (hg : ∀ y : Y, IsGδ ({y} : Set Y))
    (x : ThreeSheets Y) : IsGδ ({x} : Set (ThreeSheets Y)) := by
  obtain ⟨U, hu, he⟩ := (hg x.base).eq_iInter_nat
  refine isGδ_iff_eq_iInter_nat.mpr ⟨fun n ↦ test x (U n), fun n ↦ isOpen_test x (hu n),
    Subset.antisymm (singleton_subset_iff.mpr ?_) ?_⟩
  · have hx : x.base ∈ ⋂ n, U n := he ▸ mem_singleton _
    exact mem_iInter.mpr fun n ↦ ⟨mem_iInter.mp hx n, fun _ ↦ rfl⟩
  intro y hy
  have h : y.base ∈ ⋂ n, U n := mem_iInter.mpr fun n ↦ (mem_iInter.mp hy n).1
  rw [← he, mem_singleton_iff] at h
  exact (mem_iInter.mp hy 0).2 h

private def side (b : Bool) : Set (ThreeSheets Y) :=
  {x | x.sheet = some b ∨ x.sheet = none}

private theorem isOpen_side (b : Bool) : IsOpen (side (Y := Y) b) :=
  fun _ _ h ↦ ⟨univ, isOpen_univ, trivial, fun _ _ ↦ h, fun _ _ _ ↦ Or.inr rfl⟩

omit [TopologicalSpace Y] in
private theorem side_cover : ⋃₀ range (side (Y := Y)) = univ := by
  refine eq_univ_of_forall fun x ↦ ?_
  rcases x with ⟨y, _ | b⟩
  · exact mem_sUnion.mpr ⟨_, mem_range_self false, Or.inr rfl⟩
  exact mem_sUnion.mpr ⟨_, mem_range_self b, Or.inl rfl⟩

/-- For each outer sheet and each open cover, only countably many points can
fail to share a cover member with the middle point over the same base point. -/
private theorem shared [LindelofSpace Y] [Nonempty Y] {V : Set (Set (ThreeSheets Y))}
    (ho : ∀ v ∈ V, IsOpen v) (hc : ⋃₀ V = univ) (b : Bool) :
    ∃ s : Set Y, s.Countable ∧ ∀ y ∉ s, ∃ v ∈ V, mk y (some b) ∈ v ∧ mk y none ∈ v := by
  choose v hv hy using fun y ↦ Refinements.member hc (mk y (some b))
  choose U hu hx hd hm using fun y ↦ ho _ (hv y) y (some b) (hy y)
  obtain ⟨p, hp⟩ := isLindelof_univ.indexed_countable_subcover U hu
    (fun y _ ↦ mem_iUnion.mpr ⟨y, hx y⟩)
  refine ⟨range p, countable_range _, fun y hn ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hp (mem_univ y))
  exact ⟨v (p i), hv _, hd _ y hi, hm _ y hi fun h ↦ hn ⟨i, h.symm⟩⟩

/-- For an uncountable Lindelöf base no sequence of refinements of the two
sides reaches order one at every point of the middle sheet. -/
theorem not_subparacompactSpace [LindelofSpace Y] [Uncountable Y] :
    ¬ SubparacompactSpace (ThreeSheets Y) := by
  intro h
  obtain ⟨V, hv, hone⟩ := h.refineCover (range side) (forall_mem_range.mpr isOpen_side)
    side_cover
  choose s hs hshare using fun n ↦ shared (hv n).isOpen (hv n).cover
  have he : ∃ y : Y, y ∉ ⋃ n, ⋃ b, s n b := by
    by_contra! hn
    exact not_countable_univ ((countable_iUnion fun n ↦ countable_iUnion (hs n)).mono
      fun y _ ↦ hn y)
  obtain ⟨y, hy⟩ := he
  obtain ⟨n, hn⟩ := hone (mk y none)
  have hboth (b : Bool) := hshare n b y fun h ↦ hy (mem_iUnion₂.mpr ⟨n, b, h⟩)
  obtain ⟨v, hv', hyv, hmv⟩ := hboth false
  obtain ⟨w, hw, hyw, hmw⟩ := hboth true
  have hev : v = w := hn ⟨hv', hmv⟩ ⟨hw, hmw⟩
  subst w
  obtain ⟨_, ⟨b, rfl⟩, hsub⟩ := (hv n).refines v hv'
  cases b
  · simpa [side] using hsub hyw
  · simpa [side] using hsub hyv

end ThreeSheets

end TopologyByExample
