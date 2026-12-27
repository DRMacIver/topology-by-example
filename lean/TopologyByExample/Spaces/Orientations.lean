/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Bases
public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Data.Finset.Basic
import Mathlib.Tactic.TypeStar

/-!
# The space of finite orientations

Vertices are finite terms. Every vertex points to every other vertex, and may
specify finitely many additional arrows between simpler vertices. Prescribing
a finite set of arrows gives a basic open set. Opposite orientations separate
two points, whereas the closure of a basic open set requires only compatibility
with its prescription.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- Vertices with a supply of names and a constructor to record a finite list of edges. -/
inductive OrientationSpace (α : Type*) where
  /-- A vertex without extra arrows. -/
  | plain (a : α)
  /-- Prefix an edge to a list of extra arrows. -/
  | step (x y tail : OrientationSpace α)

namespace OrientationSpace

variable {α : Type*}

local notation "V" => OrientationSpace α
local notation "E" => (OrientationSpace α × OrientationSpace α)

/-- A finite prescription is consistent if no reverse arrow occurs. -/
def Consistent (s : Finset E) : Prop := ∀ p ∈ s, p.swap ∉ s

open Classical in
/-- The finite list, before checking consistency. -/
noncomputable def raw : V → Finset E
  | plain _ => ∅
  | step x y t => insert (x, y) (raw t)

/-- Depth along the target and tail fields of a term. -/
private def depth : V → ℕ
  | plain _ => 0
  | step _ y t => (max (depth y) (depth t)) + 1

private theorem target_lt (v : V) {p : E} (hp : p ∈ raw v) : depth p.2 < depth v := by
  classical
  induction v with
  | plain => simp [raw] at hp
  | step x y t _ _ ih =>
    rw [raw, Finset.mem_insert] at hp
    rcases hp with rfl | ht
    · exact Nat.lt_succ_of_le (le_max_left _ _)
    · exact Nat.lt_succ_of_le ((ih ht).le.trans (le_max_right _ _))

open Classical in
/-- Keep the finite list only when the arrows are consistent. -/
noncomputable def extra (v : V) : Finset E :=
  if Consistent (raw v) then raw v else ∅

/-- The full record of a vertex. -/
def arrows (v : V) : Set E := {p | (p.1 = v ∧ p.2 ≠ v) ∨ p ∈ extra v}

private theorem target_ne (v : V) {p : E} (hp : p ∈ extra v) : p.2 ≠ v := by
  have h : p ∈ raw v := by
    unfold extra at hp
    split at hp
    · exact hp
    · simp at hp
  exact fun he ↦ (target_lt v h).ne (congrArg depth he)

theorem not_reverse {v : V} {p : E} (hp : p ∈ arrows v) : p.swap ∉ arrows v := by
  rintro (hs | hs) <;> rcases hp with h | h
  · exact h.2 hs.1
  · exact target_ne _ h hs.1
  · exact target_ne _ hs h.1
  · have hc : Consistent (extra v) := by
      unfold extra
      split
      · assumption
      · simp [Consistent]
    exact hc p h hs

/-- Basic open sets prescribe only finitely many arrows. -/
def cylinder (s : Finset E) : Set V := {v | ∀ p ∈ s, p ∈ arrows v}

private theorem raw_surjective [Nonempty α] : Function.Surjective (raw (α := α)) := by
  classical
  intro s
  induction s using Finset.induction_on with
  | empty => exact ⟨plain (Classical.arbitrary α), rfl⟩
  | @insert p s _ ih =>
    obtain ⟨t, rfl⟩ := ih
    exact ⟨step p.1 p.2 t, rfl⟩

theorem cylinder_nonempty [Nonempty α] {s : Finset E} (hs : Consistent s) :
    (cylinder s).Nonempty := by
  obtain ⟨v, rfl⟩ := raw_surjective s
  exact ⟨v, fun p hp ↦ Or.inr (by simpa only [extra, ite_eq_left hs] using hp)⟩

theorem consistent_of_mem {s : Finset E} {v : V} (h : v ∈ cylinder s) : Consistent s :=
  fun p hp he ↦ not_reverse (h p hp) (h _ he)

instance : TopologicalSpace V := generateFrom (range cylinder)

theorem basis : IsTopologicalBasis (range (cylinder (α := α))) := by
  classical
  apply isTopologicalBasis_of_subbasis_of_finiteInter rfl
  refine ⟨⟨∅, by ext; simp [cylinder]⟩, ?_⟩
  rintro _ ⟨s, rfl⟩ _ ⟨t, rfl⟩
  refine ⟨s ∪ t, ?_⟩
  ext
  simp [cylinder, or_imp, forall_and]

theorem isOpen_cylinder (s : Finset E) : IsOpen (cylinder s) :=
  basis.isOpen (mem_range_self _)

theorem exists_cylinder {x : V} {U : Set V} (ho : IsOpen U) (hx : x ∈ U) :
    ∃ s, x ∈ cylinder s ∧ cylinder s ⊆ U := by
  obtain ⟨_, ⟨s, rfl⟩, hs⟩ := basis.mem_nhds_iff.mp (ho.mem_nhds hx)
  exact ⟨s, hs⟩

instance : T2Space V := by
  constructor
  intro x y hne
  refine ⟨cylinder {(x, y)}, cylinder {(y, x)}, isOpen_cylinder _, isOpen_cylinder _,
    ?_, ?_, disjoint_left.mpr ?_⟩
  · intro p hp
    rw [Finset.mem_singleton.mp hp]
    exact Or.inl ⟨rfl, hne.symm⟩
  · intro p hp
    rw [Finset.mem_singleton.mp hp]
    exact Or.inl ⟨rfl, hne⟩
  · intro z hz hz'
    exact not_reverse (hz _ (Finset.mem_singleton_self _))
      (hz' _ (Finset.mem_singleton_self _))

/-- A consistent prescription accumulates at every vertex with no opposing arrow. -/
theorem mem_closure_cylinder [Nonempty α] {x : V} {s : Finset E} (hs : Consistent s)
    (hx : ∀ p ∈ s, p.swap ∉ arrows x) : x ∈ closure (cylinder s) := by
  classical
  refine mem_closure_iff.mpr fun U ho hu ↦ ?_
  obtain ⟨t, ht, hsub⟩ := exists_cylinder ho hu
  have h : Consistent (s ∪ t) := by
    intro p hp hq
    rcases Finset.mem_union.mp hp with hp | hp <;>
      rcases Finset.mem_union.mp hq with hq | hq
    · exact hs _ hp hq
    · exact hx _ hp (ht _ hq)
    · exact hx _ hq (ht _ hp)
    · exact not_reverse (ht _ hp) (ht _ hq)
  obtain ⟨v, hv⟩ := cylinder_nonempty h
  exact ⟨v, hsub (fun p hp ↦ hv p (Finset.mem_union_right _ hp)),
    fun p hp ↦ hv p (Finset.mem_union_left _ hp)⟩

end OrientationSpace

end TopologyByExample
