/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.LiphamComplexity.Rows

/-!
# Common answers in finite families of cuts

A pattern of answers attained on a nonempty open set must be compatible
with infinitely many marks. Just four searches already prevent a realization
of the row records from the covering argument.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace MeasureTheory

namespace TopologyByExample.LiphamComplexity

variable {X : Type*} [TopologicalSpace X]

/-- Infinitely many marks are compatible with any nonconstant pattern witnessed
by a finite intersection of open sides. A mark is compatible if no opposite
side contains it. -/
theorem infinite_compatible [T1Space X] [Nontrivial X]
    (hx : ∀ F : Set X, F.Finite → IsPreconnected Fᶜ)
    {D : Set X} {I : Type*} [Finite I] {U V : I → Set X}
    (hu : ∀ i, IsOpen (U i)) (hv : ∀ i, IsOpen (V i)) (hd : ∀ i, Disjoint (U i) (V i))
    (hc : ∀ i, Dᶜ ⊆ U i ∪ V i)
    (hp : (⋂ i, U i).Nonempty) (hn : (⋃ i, V i).Nonempty) :
    (D \ ⋃ i, V i).Infinite := by
  intro hf
  have : PreconnectedSpace X := ⟨by simpa using hx ∅ finite_empty⟩
  have ht : Dense (D \ ⋃ i, V i)ᶜ := by
    rw [dense_iff_inter_open]
    intro W hw hne
    by_contra h
    have hw' : W.Finite := hf.subset fun x he ↦
      Classical.byContradiction fun hn ↦ h ⟨x, he, hn⟩
    have he := (show IsClopen W from ⟨hw'.isClosed, hw⟩).eq_univ hne
    have hfin : (univ : Set X).Finite := he ▸ hw'
    have : Finite X := finite_univ_iff.mp hfin
    obtain ⟨x, y, hxy⟩ := exists_pair_ne X
    have hs : IsClopen ({x} : Set X) := ⟨isClosed_singleton, isOpen_discrete _⟩
    exact hxy (mem_singleton_iff.mp (hs.eq_univ (singleton_nonempty x) ▸ mem_univ y :
      y ∈ ({x} : Set X))).symm
  have ho := isOpen_iInter_of_finite hu
  have ho' := isOpen_iUnion hv
  obtain ⟨x, hx', hx''⟩ := ht.exists_mem_open ho hp
  obtain ⟨y, hy', hy''⟩ := ht.exists_mem_open ho' hn
  have hsub : (D \ ⋃ i, V i)ᶜ ⊆ (⋂ i, U i) ∪ ⋃ i, V i := by
    intro t h
    refine or_iff_not_imp_right.mpr fun h' ↦ mem_iInter.mpr fun i ↦ ?_
    exact (hc i (show t ∈ Dᶜ from fun ht ↦ h ⟨ht, h'⟩)).resolve_right
      (fun he ↦ h' (mem_iUnion.mpr ⟨i, he⟩))
  obtain ⟨z, -, hz, hz'⟩ := hx _ hf _ _ ho ho' hsub ⟨x, hx', hx''⟩ ⟨y, hy', hy''⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp hz'
  exact disjoint_left.mp (hd i) (mem_iInter.mp hz i) hi

namespace Rows

/-- Realize every search with exactly one hit in each row. Only answers
strictly before or strictly after the hit are specified. -/
structure Realization (d : ℕ → ℕ → X) where
  /-- Left sides. -/
  left : (ℕ → ℕ) → Set X
  /-- Right sides. -/
  right : (ℕ → ℕ) → Set X
  /-- Open left sides. -/
  open_left : ∀ s, IsOpen (left s)
  /-- Open right sides. -/
  open_right : ∀ s, IsOpen (right s)
  /-- A point cannot be on both sides. -/
  disjoint : ∀ s, Disjoint (left s) (right s)
  /-- Only marks can be omitted. -/
  cover : ∀ s, (range (Function.uncurry d))ᶜ ⊆ left s ∪ right s
  /-- The answer before the hit is left. -/
  before : ∀ s m n, n < s m → d m n ∈ left s
  /-- The answer after the hit is right. -/
  after : ∀ s m n, s m < n → d m n ∈ right s

private def search (a b : Bool) (m : ℕ) : ℕ :=
  if m = 0 then (if a then 2 else 0) else (if b then 1 else 0)

/-- The row scan cannot be realized even without joint continuity, already
by comparing the four searches with two choices in each of two regions. -/
theorem no_realization [T1Space X] [Nontrivial X]
    (hx : ∀ F : Set X, F.Finite → IsPreconnected Fᶜ) (d : ℕ → ℕ → X) :
    IsEmpty (Realization d) := by
  constructor
  intro r
  let U (i : Bool × Bool) := if i.1 then r.left (search true i.2) else r.right (search false i.2)
  let V (i : Bool × Bool) := if i.1 then r.right (search true i.2) else r.left (search false i.2)
  have hu : ∀ i, IsOpen (U i) := by
    rintro ⟨_ | _, b⟩
    · exact r.open_right _
    · exact r.open_left _
  have hv : ∀ i, IsOpen (V i) := by
    rintro ⟨_ | _, b⟩
    · exact r.open_left _
    · exact r.open_right _
  have hd : ∀ i, Disjoint (U i) (V i) := by
    rintro ⟨_ | _, b⟩
    · exact (r.disjoint _).symm
    · exact r.disjoint _
  have hc : ∀ i, (range (Function.uncurry d))ᶜ ⊆ U i ∪ V i := by
    rintro ⟨_ | _, b⟩
    · rw [union_comm]
      exact r.cover _
    · exact r.cover _
  have hp : (⋂ i, U i).Nonempty := by
    refine ⟨d 0 1, mem_iInter.mpr ?_⟩
    rintro ⟨_ | _, b⟩
    · exact r.after (search false b) 0 1 (by decide +revert)
    · exact r.before (search true b) 0 1 (by decide +revert)
  have hn : (⋃ i, V i).Nonempty :=
    ⟨d 0 3, mem_iUnion.mpr ⟨(true, false), r.after (search true false) 0 3 (by decide)⟩⟩
  refine infinite_compatible hx hu hv hd hc hp hn (((finite_Iic 2).image (d 0)).subset ?_)
  rintro x ⟨⟨⟨m, n⟩, rfl⟩, h⟩
  by_cases hm : m = 0
  · subst m
    refine ⟨n, (show n ≤ 2 from le_of_not_gt fun h' ↦ h ?_), rfl⟩
    exact mem_iUnion.mpr ⟨(true, false), r.after (search true false) 0 n h'⟩
  exfalso
  apply h
  rcases n with _ | n
  · exact mem_iUnion.mpr ⟨(false, true), r.before (search false true) m 0 (by simp [search, hm])⟩
  · exact mem_iUnion.mpr ⟨(true, false), r.after (search true false) m (n + 1)
      (by simp [search, hm])⟩

end Rows
end TopologyByExample.LiphamComplexity
