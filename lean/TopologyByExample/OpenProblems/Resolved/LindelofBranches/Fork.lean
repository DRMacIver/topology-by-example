/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.EntangledSet
public import Mathlib.Topology.Compactness.Lindelof

/-!
# Splitting closed relations on pairs of Cantor labels

Think of a label as a branch together with a comparison profile. A set of pairs of labels
is thin if countably many branches meet every pair in at least one coordinate. A nonthin
closed set splits into two nonthin closed subsets separated in both branch coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.LindelofBranches

open TopologicalSpace

/-- Infinite binary strings. -/
abbrev Bits := ℕ → Bool

/-- The branch and comparison profile of a point. -/
abbrev Label := Bits × Bits

/-- Pairs of labels. -/
abbrev Frame := Label × Label

/-- Countably many branches meet every pair in at least one coordinate. -/
def Thin (s : Set Frame) : Prop :=
  ∃ D : Set Bits, D.Countable ∧ ∀ p ∈ s, p.1.1 ∈ D ∨ p.2.1 ∈ D

variable {s t : Set Frame}

/-- Thinness is hereditary. -/
theorem Thin.mono (h : Thin s) (ht : t ⊆ s) : Thin t := by
  obtain ⟨D, hD, ha⟩ := h
  exact ⟨D, hD, fun p hp => ha p (ht hp)⟩

/-- Countably many thin pieces make a thin set. -/
theorem thin_union {ι : Type} (I : Set ι) (hc : I.Countable) (F : ι → Set Frame)
    (h : ∀ i ∈ I, Thin (F i)) : Thin (⋃ i ∈ I, F i) := by
  choose! D hd ha using h
  refine ⟨⋃ i ∈ I, D i, hc.biUnion hd, ?_⟩
  intro p hp
  obtain ⟨i, hi, hpi⟩ := mem_iUnion₂.mp hp
  exact (ha i hi p hpi).imp (mem_biUnion hi) (mem_biUnion hi)

/-- Every nonthin set has a point of local nonthinness avoiding prescribed branches. -/
theorem thick_at (h : ¬ Thin s) (D : Set Bits) (hd : D.Countable) :
    ∃ p ∈ s, p.1.1 ∉ D ∧ p.2.1 ∉ D ∧
      ∀ U : Set Frame, IsOpen U → p ∈ U → ¬ Thin (s ∩ U) := by
  let A := {p ∈ s | p.1.1 ∉ D ∧ p.2.1 ∉ D}
  by_contra hg
  have key : ∀ p : A, ∃ U : Set Frame, IsOpen U ∧ p.val ∈ U ∧ Thin (s ∩ U) := by
    intro p
    by_contra h'
    exact hg ⟨p, p.property.1, p.property.2.1, p.property.2.2, fun U ho hp ht =>
      h' ⟨U, ho, hp, ht⟩⟩
  choose U ho hu ht using key
  obtain ⟨I, hc, hi⟩ := isOpen_iUnion_countable U ho
  obtain ⟨E, he, ha⟩ := thin_union I hc (fun i => s ∩ U i) fun i _ => ht i
  refine h ⟨D ∪ E, hd.union he, fun p hp => ?_⟩
  by_cases hx : p.1.1 ∈ D
  · exact Or.inl (Or.inl hx)
  by_cases hy : p.2.1 ∈ D
  · exact Or.inr (Or.inl hy)
  let q : A := ⟨p, hp, hx, hy⟩
  have hp' : p ∈ ⋃ i ∈ I, U i := hi.symm ▸ mem_iUnion.mpr ⟨q, hu q⟩
  obtain ⟨i, hi, hpi⟩ := mem_iUnion₂.mp hp'
  exact (ha p (mem_iUnion₂.mpr ⟨i, hi, hp, hpi⟩)).imp Or.inr Or.inr

/-- A closed relation with uncountable covering number by rows and columns. -/
abbrev Thick := {F : Closeds Frame // ¬Thin F}

/-- The underlying subset of the label square. -/
def Thick.carrier (F : Thick) : Set Frame := F.val

/-- The underlying set is inhabited. -/
theorem Thick.nonempty (F : Thick) : F.carrier.Nonempty := by
  obtain ⟨p, hp, _⟩ := thick_at F.property ∅ countable_empty
  exact ⟨p, hp⟩

/-- Binary splitting within a relation, with separation in each branch coordinate. -/
theorem Thick.split (F : Thick) :
    ∃ G : Bool → Thick, (∀ b, (G b).carrier ⊆ F.carrier) ∧
      ∀ p ∈ (G false).carrier, ∀ q ∈ (G true).carrier,
        p.1.1 ≠ q.1.1 ∧ p.2.1 ≠ q.2.1 := by
  obtain ⟨x, _, _, _, tx⟩ := thick_at F.property ∅ countable_empty
  obtain ⟨y, _, hn, hm, ty⟩ := thick_at F.property {x.1.1, x.2.1}
    ((countable_singleton _).insert _)
  obtain ⟨i, hi⟩ := Function.ne_iff.mp (show y.1.1 ≠ x.1.1 from fun h => hn (Or.inl h))
  obtain ⟨j, hj⟩ := Function.ne_iff.mp (show y.2.1 ≠ x.2.1 from fun h => hm (Or.inr h))
  let U (z : Frame) : Set Frame := {p | p.1.1 i = z.1.1 i ∧ p.2.1 j = z.2.1 j}
  have hc (z : Frame) : IsClopen (U z) := by
    have h (b : Bool) : IsClopen ({b} : Set Bool) := ⟨isClosed_singleton, isOpen_discrete _⟩
    exact ((h (z.1.1 i)).preimage ((continuous_apply i).comp
      (continuous_fst.comp continuous_fst))).inter
      ((h (z.2.1 j)).preimage ((continuous_apply j).comp
        (continuous_fst.comp continuous_snd)))
  let L : Thick := ⟨⟨F.carrier ∩ U x, F.val.isClosed.inter (hc x).isClosed⟩,
    tx _ (hc x).isOpen ⟨rfl, rfl⟩⟩
  let R : Thick := ⟨⟨F.carrier ∩ U y, F.val.isClosed.inter (hc y).isClosed⟩,
    ty _ (hc y).isOpen ⟨rfl, rfl⟩⟩
  refine ⟨fun b => if b then R else L, ?_, ?_⟩
  · intro b
    cases b <;> exact inter_subset_left
  · intro p hp q hq
    have hpx : p ∈ U x := hp.2
    have hqy : q ∈ U y := hq.2
    exact ⟨fun e => hi (hqy.1.symm.trans ((congrFun e.symm i).trans hpx.1)),
      fun e => hj (hqy.2.symm.trans ((congrFun e.symm j).trans hpx.2))⟩

end TopologyByExample.OpenProblems.Resolved.LindelofBranches
