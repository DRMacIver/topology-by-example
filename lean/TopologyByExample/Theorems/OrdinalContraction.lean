/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne

/-!
# Compact sections indexed by the countable ordinals

We use closed sets meeting arbitrarily high sections. Any countable decreasing
family of such closed sets still has this property. This supplies the refinement
steps for the homotopy obstruction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OrdinalContraction

variable {X : Type*} [TopologicalSpace X]

/-- An increasing union of compact sets, each clopen in the union. The last condition
says that the filtration never exhausts the union at a countable stage. -/
structure Tower (X : Type*) [TopologicalSpace X] where
  /-- Compact sections. -/
  part : OmegaOne → Set X
  /-- The sections are compact. -/
  compact : ∀ i, IsCompact (part i)
  /-- The sections increase. -/
  mono : Monotone part
  /-- Each section misses the closure of its relative complement. -/
  sep : ∀ i, Disjoint (part i) (closure ((⋃ j, part j) \ part i))
  /-- There are points above each level. -/
  more : ∀ i, ∃ j, ∃ x ∈ part j, x ∉ part i

namespace Tower

variable (T : Tower X)

/-- The union of the sections. -/
def base : Set X := ⋃ i, T.part i

/-- Closed tail at a cut. -/
def tail (i : OmegaOne) : Set X := closure (T.base \ T.part i)

theorem part_subset (i : OmegaOne) : T.part i ⊆ T.base := subset_iUnion T.part i

theorem tail_closed (i : OmegaOne) : IsClosed (T.tail i) := isClosed_closure

theorem mem_tail {x : X} (hx : x ∈ T.base) {i : OmegaOne} (h : x ∉ T.part i) :
    x ∈ T.tail i := subset_closure ⟨hx, h⟩

theorem tail_not_mem {x : X} {i : OmegaOne} (hx : x ∈ T.tail i) : x ∉ T.part i :=
  fun h ↦ disjoint_left.1 (T.sep i) h hx

/-- Unboundedness is tested only on the union, ignoring possible extra limit points. -/
def Large (Z : Set X) : Prop :=
  ∀ i, ∃ x ∈ Z, x ∈ T.base ∧ x ∉ T.part i

/-- A closed set meeting arbitrarily late sections outside each previous section. -/
structure Stage where
  /-- The set being retained. -/
  set : Set X
  /-- The retained set is closed. -/
  closed : IsClosed set
  /-- The retained set is still unbounded in the filtration. -/
  large : T.Large set

/-- Start with all points. -/
def full : T.Stage where
  set := univ
  closed := isClosed_univ
  large i := by
    obtain ⟨j, x, hx, hx'⟩ := T.more i
    exact ⟨x, mem_univ x, T.part_subset j hx, hx'⟩

variable {T} (Z : T.Stage)

/-- Discard an initial section. -/
def Stage.cut (i : OmegaOne) : T.Stage where
  set := Z.set ∩ T.tail i
  closed := Z.closed.inter (T.tail_closed i)
  large j := by
    obtain ⟨x, hx, hx', h⟩ := Z.large (max i j)
    exact ⟨x, ⟨hx, T.mem_tail hx' fun e ↦ h (T.mono (le_max_left _ _) e)⟩, hx',
      fun e ↦ h (T.mono (le_max_right _ _) e)⟩

theorem not_large_iff {D : Set X} : ¬ T.Large D ↔ ∃ i, ∀ x ∈ D, x ∈ T.base → x ∈ T.part i := by
  simp [Large]

theorem large_of_cover (D : ℕ → Set X)
    (h : ∀ x ∈ Z.set, x ∈ T.base → ∃ n, x ∈ D n) : ∃ n, T.Large (Z.set ∩ D n) := by
  by_contra! hn
  choose i hi using fun n ↦ not_large_iff.mp (hn n)
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range i)
  obtain ⟨x, hx, hx', hxb⟩ := Z.large b
  obtain ⟨n, hn⟩ := h x hx hx'
  exact hxb (T.mono (hb (mem_range_self n)) (hi n x ⟨hx, hn⟩ hx'))

variable [T2Space X]

/-- Countably many decreasing refinements can be made at once. -/
theorem Stage.inter {ι : Type*} [LinearOrder ι] [Countable ι] (Y : ι → T.Stage)
    (hY : Antitone fun i ↦ (Y i).set) (hsub : ∀ i, (Y i).set ⊆ Z.set) :
    ∃ W : T.Stage, W.set ⊆ Z.set ∧ ∀ i, W.set ⊆ (Y i).set := by
  cases isEmpty_or_nonempty ι with
  | inl he => exact ⟨Z, Subset.rfl, isEmptyElim⟩
  | inr he =>
    let i₀ := Classical.choice he
    refine ⟨⟨⋂ i, (Y i).set, isClosed_iInter fun i ↦ (Y i).closed, ?_⟩,
      (iInter_subset _ i₀).trans (hsub i₀), fun i ↦ iInter_subset _ i⟩
    intro a
    choose x hx hbase hnot using fun i ↦ (Y i).large a
    choose j hj using fun i ↦ mem_iUnion.mp (hbase i)
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range j)
    let D := fun i ↦ T.part b ∩ (T.tail a ∩ (Y i).set)
    have hc (i : ι) : IsCompact (D i) :=
      (T.compact b).inter_right ((T.tail_closed a).inter (Y i).closed)
    have hd : Antitone D := fun _ _ h ↦
      inter_subset_inter_right _ (inter_subset_inter_right _ (hY h))
    have hn (i : ι) : (D i).Nonempty :=
      ⟨x i, T.mono (hb (mem_range_self i)) (hj i), T.mem_tail (hbase i) (hnot i), hx i⟩
    obtain ⟨y, hy⟩ :=
      IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed D
        (fun i k ↦ ⟨max i k, hd (le_max_left _ _), hd (le_max_right _ _)⟩)
        hn hc fun i ↦ (hc i).isClosed
    have hm := mem_iInter.mp hy i₀
    exact ⟨y, mem_iInter.mpr fun i ↦ (mem_iInter.mp hy i).2.2, T.part_subset b hm.1,
      T.tail_not_mem hm.2.1⟩

/-- Make countably many choices of closed unbounded subsets in succession. -/
theorem Stage.refine (P : ℕ → Set X → Prop)
    (hP : ∀ n (Y : T.Stage), Y.set ⊆ Z.set →
      ∃ W : T.Stage, W.set ⊆ Y.set ∧ P n W.set) :
    ∃ W : T.Stage, W.set ⊆ Z.set ∧ ∀ n, ∃ V ⊇ W.set, P n V := by
  let S := {Y : T.Stage // Y.set ⊆ Z.set}
  have step (n : ℕ) (Y : S) : ∃ W : S, W.val.set ⊆ Y.val.set ∧ P n W.val.set := by
    obtain ⟨W, hW, hp⟩ := hP n Y.val Y.property
    exact ⟨⟨W, hW.trans Y.property⟩, hW, hp⟩
  choose f hf hp using step
  let V : ℕ → S := Nat.rec ⟨Z, Subset.rfl⟩ f
  have hv : Antitone fun n ↦ (V n).val.set := antitone_nat_of_succ_le fun n ↦ hf n (V n)
  obtain ⟨W, hW, hs⟩ := Z.inter (fun n ↦ (V n).val) hv fun n ↦ (V n).property
  exact ⟨W, hW, fun n ↦ ⟨_, hs (n + 1), hp n (V n)⟩⟩

end Tower

end TopologyByExample.OrdinalContraction
