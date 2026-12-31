/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoDiamondStationary
public import TopologyByExample.Spaces.AlphaTwoDiamondTags

/-!
# Appending the new columns and their zero sets

A legal family of columns extends the chart without changing old code
equalities. Their zero cylinders cover old blocks and are recorded so
that each future block will still be contained in one of them.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.Alpha.DiamondGroup

open OrdinalCombinatorics

/-- Extend the matrix on the reserved coordinates and register their zero sets. -/
def appendCols (s : State) (a : I) (C : Columns) : State := by
  classical
  exact { s with
    cols := s.cols ∪ range (fresh a)
    req := insert (avoid a) s.req
    M := fun r j ↦ match j with
      | .inl _ => s.M r j
      | .inr (b,i) => if b = a then C i r else s.M r j }

variable {s : State} {a : I} {C : Columns}

theorem appendCols_old (s : State) (C : Columns) {j : J} (hj : j ∉ range (fresh a))
    (r : R) : (appendCols s a C).M r j = s.M r j := by
  classical
  rcases j with j | ⟨b,i⟩
  · rfl
  · have h : b ≠ a := by rintro rfl; exact hj ⟨i,rfl⟩
    simp [appendCols,h]

theorem appendCols_read (s : State) (a : I) (C : Columns) (c : Code) (i : ℕ) :
    val (appendCols s a C).M c (fresh a i) = read C i c := by
  classical
  induction c with
  | nil => rfl
  | cons z c ih =>
    obtain ⟨r,p⟩ := z
    rw [val_cons, Pi.add_apply, ih, row_apply, read]
    simp [appendCols,fresh]

theorem appendCols_ext (ha : ∀ i, fresh a i ∉ s.cols) (h : Legal s C) :
    Ext s (appendCols s a C) := by
  refine ⟨Subset.rfl,subset_union_left,subset_insert ..,?_,?_⟩
  · intro r _ j hj p
    have hn : j ∉ range (fresh a) := by rintro ⟨i,rfl⟩; exact ha i hj
    rw [appendCols_old _ _ hn]
  · intro c d hc hd he
    ext j
    by_cases hj : j ∈ range (fresh a)
    · obtain ⟨i,rfl⟩ := hj
      rw [appendCols_read, appendCols_read]
      exact h.rel i _ _ hc hd he
    · have hs : ∀ r ∈ s.rows, ∀ p, (appendCols s a C).M r j p = s.M r j p :=
        fun r _ p ↦ congrArg (fun f : P →ₜ+ F ↦ f p) (appendCols_old s C hj r)
      rw [val_congr hs hc, val_congr hs hd, he]

theorem fresh_mem (s : State) (a : I) (C : Columns) (i : ℕ) :
    fresh a i ∈ (appendCols s a C).cols := .inr ⟨i,rfl⟩

theorem appendCols_good (g : Good s) (ha : ∀ i, fresh a i ∉ s.cols) (h : Legal s C) :
    Good (appendCols s a C) := by
  have e := appendCols_ext ha h
  refine ⟨g.baseR,fun n k ↦ e.cols (g.baseC n k),?_,?_,?_,?_,?_⟩
  · intro n k i j
    exact ((e.spikes g n k) (g.baseC i j)).symm.trans (g.basis ..)
  · intro r hr j hj p
    rw [appendCols_old _ _ (show j ∉ range (fresh a) from fun h ↦ hj (.inr h))]
    exact g.pad r hr j (fun h ↦ hj (e.cols h)) p
  · intro d hd
    exact (g.rich d hd).mono fun _ hr ↦ e.rich g hd hr
  · intro o ho i
    rcases (show o ∈ insert (avoid a) s.req from ho) with rfl | ho
    · intro j hj
      have he : j = fresh a i := Finset.mem_singleton.mp hj
      rw [he]
      exact fresh_mem _ _ _ _
    · exact (g.supp _ ho i).trans e.cols
  · intro o ho d hd
    rcases (show o ∈ insert (avoid a) s.req from ho) with rfl | ho
    · obtain ⟨i,hi⟩ := h.zero d hd
      refine ⟨i,?_⟩
      rintro _ ⟨c,hc,rfl⟩
      exact (appendCols_read ..).trans (hi _ hc)
    · exact e.cover (g.supp _ ho) hd (g.cover _ ho _ hd)

end TopologyByExample.Alpha.DiamondGroup
