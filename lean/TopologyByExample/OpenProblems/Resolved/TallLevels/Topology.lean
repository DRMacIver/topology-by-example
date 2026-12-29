/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.TallLevels.Transfer
import Mathlib.Tactic

/-!
# Topology from principal ideals

Use a disjoint family of copies of the order. Neighbourhoods
within one copy are obtained from a principal ideal by deleting
finitely many proper principal subideals. The meet property makes
all the principal ideals clopen.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.TallLevels

open Set Filter Topology
open Cardinal hiding univ

namespace System

variable {o : Ordinal.{0}}

/-- A point of a sum of copies of the system R. -/
@[ext] structure Pt (R : System o) (L : Type) where
  /-- Index of the copy. -/
  label : L
  /-- Position within the copy. -/
  pos : o.ToType

namespace Pt

variable {R : System o} {L : Type} {x y z : R.Pt L}

/-- The points preceding x in its copy, including x itself. -/
def cone (x : R.Pt L) : Set (R.Pt L) := {y | y.label = x.label ∧ R.le y.pos x.pos}

theorem self (x : R.Pt L) : x ∈ cone x := ⟨rfl, R.refl _⟩

theorem below (h : x ∈ cone y) : x.pos ≤ y.pos := R.ord h.2

theorem lt (h : x ∈ cone y) (hne : x ≠ y) : x.pos < y.pos :=
  lt_of_le_of_ne (below h) fun e ↦ hne (Pt.ext h.1 e)

theorem sub (h : x ∈ cone y) : cone x ⊆ cone y :=
  fun _ e ↦ ⟨e.1.trans h.1, R.trans e.2 h.2⟩

theorem meet (hx : z ∈ cone x) (hy : z ∈ cone y) :
    ∃ b ∈ cone x, b ∈ cone y ∧ ∀ w ∈ cone x, w ∈ cone y → w ∈ cone b := by
  obtain ⟨a, ha, hb, he⟩ := R.meet hx.2 hy.2
  exact ⟨⟨x.label, a⟩, ⟨rfl, ha⟩, ⟨hx.1.symm.trans hy.1, hb⟩,
    fun w h₁ h₂ ↦ ⟨h₁.1, he w.pos h₁.2 h₂.2⟩⟩

instance : TopologicalSpace (R.Pt L) where
  IsOpen U := ∀ x ∈ U, ∃ F : Set (R.Pt L), F.Finite ∧ F ⊆ cone x \ {x} ∧
    ∀ z ∈ cone x, (∀ t ∈ F, z ∉ cone t) → z ∈ U
  isOpen_univ x _ := ⟨∅, finite_empty, empty_subset _, fun _ _ _ ↦ trivial⟩
  isOpen_inter U V h₁ h₂ x hx := by
    obtain ⟨F, hf, hs, he⟩ := h₁ x hx.1
    obtain ⟨G, hg, ht, he'⟩ := h₂ x hx.2
    exact ⟨F ∪ G, hf.union hg, union_subset hs ht, fun z hz h ↦
      ⟨he z hz (fun t hv ↦ h t (Or.inl hv)), he' z hz (fun t hv ↦ h t (Or.inr hv))⟩⟩
  isOpen_sUnion U h x hx := by
    obtain ⟨V, hv, hx⟩ := mem_sUnion.mp hx
    obtain ⟨F, hf, hs, he⟩ := h V hv x hx
    exact ⟨F, hf, hs, fun z hz e ↦ mem_sUnion.mpr ⟨V, hv, he z hz e⟩⟩

theorem open_cone (x : R.Pt L) : IsOpen (cone x) :=
  fun _ h ↦ ⟨∅, finite_empty, empty_subset _, fun _ hz _ ↦ sub h hz⟩

theorem open_compl (x : R.Pt L) : IsOpen (cone x)ᶜ := by
  intro y hy
  by_cases h : (cone y ∩ cone x).Nonempty
  · obtain ⟨_, h₁, h₂⟩ := h
    obtain ⟨b, hb, hb', he⟩ := meet h₁ h₂
    exact ⟨{b}, finite_singleton _, singleton_subset_iff.mpr ⟨hb, fun e ↦
      hy (mem_singleton_iff.mp e ▸ hb')⟩, fun w hw h' hv ↦ h' b (mem_singleton _) (he w hw hv)⟩
  exact ⟨∅, finite_empty, empty_subset _, fun z hz _ hz' ↦ h ⟨z, hz, hz'⟩⟩

instance : T2Space (R.Pt L) where
  t2 x y h := by
    by_cases e : x ∈ cone y
    · exact ⟨cone x, (cone x)ᶜ, open_cone x, open_compl x, self x,
        fun h' ↦ (lt e h).not_ge (below h'), disjoint_compl_right⟩
    exact ⟨(cone y)ᶜ, cone y, open_compl y, open_cone y, e, self y, disjoint_compl_left⟩

theorem compact (x : R.Pt L) : IsCompact (cone x) := by
  classical
  suffices ∀ a : o.ToType, ∀ t : R.Pt L, t.pos = a → IsCompact (cone t) from this _ x rfl
  intro a
  induction a using WellFoundedLT.induction with
  | ind a ih =>
    intro t ht
    refine isCompact_iff_finite_subcover.mpr ?_
    intro ι U hu hc
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (self t))
    obtain ⟨F, hf, hs, he⟩ := hu i t hi
    have hk : IsCompact (⋃ z ∈ F, cone z) := hf.isCompact_biUnion fun z hz ↦
      ih z.pos (ht ▸ lt (hs hz).1 (hs hz).2) z rfl
    obtain ⟨S, hS⟩ := hk.elim_finite_subcover U hu (iUnion₂_subset fun _ hz ↦
      (sub (hs hz).1).trans hc)
    refine ⟨insert i S, fun z hz ↦ ?_⟩
    by_cases e : ∃ v ∈ F, z ∈ cone v
    · obtain ⟨v, hv, hzv⟩ := e
      obtain ⟨j, hj, ej⟩ := mem_iUnion₂.mp (hS (mem_iUnion₂.mpr ⟨v, hv, hzv⟩))
      exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, ej⟩
    exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, he z hz
      (fun v hv h' ↦ e ⟨v, hv, h'⟩)⟩

instance : WeaklyLocallyCompactSpace (R.Pt L) where
  exists_compact_mem_nhds x := ⟨cone x, compact x, (open_cone x).mem_nhds (self x)⟩

instance : ScatteredSpace (R.Pt L) where
  eq_empty_of_preperfect s hs := by
    suffices ∀ a : o.ToType, ∀ x ∈ s, x.pos = a → False from
      eq_empty_of_forall_notMem fun x hx ↦ this _ x hx rfl
    intro a
    induction a using WellFoundedLT.induction with
    | ind a ih =>
      intro x hx e
      obtain ⟨y, ⟨hy, hy'⟩, hne⟩ :=
        preperfect_iff_nhds.mp hs x hx _ ((open_cone x).mem_nhds (self x))
      exact ih _ (e ▸ lt hy hne) y hy' rfl

end Pt

end System

end TopologyByExample.OpenProblems.Resolved.TallLevels
