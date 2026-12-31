/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoDiamondBlocks
public import TopologyByExample.Spaces.AlphaTwoDiamondMasks

/-!
# A directed system of Boolean charts

A state keeps the active rows, columns and recorded sequences of
cylinders. Extending a state preserves all equalities among old codes.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.Alpha.DiamondGroup

open OrdinalCombinatorics

/-- A recorded sequence covers a given block by one cylinder. -/
def Covers (o : ℕ → Cyl) (M : Chart) (E : Set R) : Prop :=
  ∃ i, ∀ x ∈ block M E, holds (o i) x

theorem Covers.mono {o : ℕ → Cyl} {M : Chart} {E D : Set R}
    (h : Covers o M E) (he : D ⊆ E) : Covers o M D := by
  obtain ⟨i,hi⟩ := h
  exact ⟨i, fun x hx ↦ hi x (block_mono M he hx)⟩

/-- On a rich initial row we can detect arbitrarily late spikes by
characters annihilating the entire block. -/
def Rich (M : Chart) (C : Set J) (E : Set R) (n : ℕ) : Prop :=
  ∀ k, ∃ l ≥ k, ∃ m : Mask, Supports m C ∧
    (∀ x ∈ block M E, m x = 0) ∧ m (spike M n l) ≠ 0

theorem Rich.mono {M : Chart} {C : Set J} {E D : Set R} {n : ℕ}
    (h : Rich M C E n) (he : D ⊆ E) : Rich M C D n := by
  intro k
  obtain ⟨l,hl,m,hm,hk,hx⟩ := h k
  exact ⟨l,hl,m,hm,fun x hu ↦ hk x (block_mono M he hu),hx⟩

/-- A partially filled matrix and its covering commitments. -/
structure State where
  /-- Rows already entered. -/
  rows : Set R
  /-- Columns already entered. -/
  cols : Set J
  /-- The matrix specifying homomorphisms on the active rows and columns. -/
  M : Chart
  /-- Cover selections to preserve in all future extensions. -/
  req : Set (ℕ → Cyl)

/-- Each finite block leaves infinitely many rich initial rows, and
is contained in a single member of each recorded sequence. -/
structure Good (s : State) : Prop where
  baseR : ∀ n, .inl n ∈ s.rows
  baseC : ∀ n k, .inl (n,k) ∈ s.cols
  basis : ∀ n k i j, spike s.M n k (.inl (i,j)) = if n = i ∧ k = j then 1 else 0
  pad : ∀ r ∈ s.rows, ∀ j ∉ s.cols, ∀ p, s.M r j p = 0
  rich : ∀ d : Finset R, ↑d ⊆ s.rows → {n | Rich s.M s.cols d n}.Infinite
  supp : ∀ o ∈ s.req, ∀ i, ↑(o i).1 ⊆ s.cols
  cover : ∀ o ∈ s.req, ∀ d : Finset R, ↑d ⊆ s.rows → Covers o s.M d

/-- Old cells and equalities among all old codes remain intact. -/
structure Ext (s t : State) : Prop where
  rows : s.rows ⊆ t.rows
  cols : s.cols ⊆ t.cols
  req : s.req ⊆ t.req
  same : ∀ r ∈ s.rows, ∀ j ∈ s.cols, ∀ p, s.M r j p = t.M r j p
  rel : ∀ c d, Lives c s.rows → Lives d s.rows → val s.M c = val s.M d →
    val t.M c = val t.M d

instance : Preorder State where
  le := Ext
  le_refl _ := ⟨Subset.rfl, Subset.rfl, Subset.rfl, fun _ _ _ _ _ ↦ rfl, fun _ _ _ _ h ↦ h⟩
  le_trans _ _ _ h k :=
    ⟨h.rows.trans k.rows, h.cols.trans k.cols, h.req.trans k.req, fun r hr j hj p ↦
      (h.same r hr j hj p).trans (k.same r (h.rows hr) j (h.cols hj) p),
      fun c d hc hd he ↦ k.rel _ _ (hc.mono h.rows) (hd.mono h.rows) (h.rel c d hc hd he)⟩

variable {s t : State}

theorem ext_of_le (h : s ≤ t) : Ext s t := h

theorem Good.zero {c : Code} {j : J} (h : Good s) (hc : Lives c s.rows)
    (hj : j ∉ s.cols) : val s.M c j = 0 :=
  val_zero (fun r hr ↦ h.pad r hr j hj) hc

theorem Ext.eqOn {c : Code} (h : Ext s t) (hc : Lives c s.rows) :
    EqOn (val s.M c) (val t.M c) s.cols :=
  fun _ hj ↦ val_congr (fun r hr ↦ h.same r hr _ hj) hc

theorem Ext.spikes (h : Ext s t) (g : Good s) (n l : ℕ) :
    EqOn (spike s.M n l) (spike t.M n l) s.cols :=
  fun j hj ↦ h.same _ (g.baseR n) j hj _

theorem Ext.rich (h : Ext s t) (g : Good s) {E : Set R} (he : E ⊆ s.rows)
    {n : ℕ} (hr : Rich s.M s.cols E n) : Rich t.M t.cols E n := by
  intro k
  obtain ⟨l,hl,m,hm,hk,hx⟩ := hr k
  refine ⟨l,hl,m,hm.mono h.cols,?_,?_⟩
  · rintro _ ⟨c,hc,rfl⟩
    rw [← hm _ _ (h.eqOn (hc.mono he))]
    exact hk _ (val_mem _ hc)
  · rwa [← hm _ _ (h.spikes g n l)]

theorem Ext.cover (h : Ext s t) {o : ℕ → Cyl} (ho : ∀ i, ↑(o i).1 ⊆ s.cols)
    {E : Set R} (he : E ⊆ s.rows) (hc : Covers o s.M E) : Covers o t.M E := by
  obtain ⟨i,hi⟩ := hc
  refine ⟨i,?_⟩
  rintro _ ⟨c,hc,rfl⟩
  exact (holds_congr ((h.eqOn (hc.mono he)).mono (ho i))).mp (hi _ (val_mem _ hc))

end TopologyByExample.Alpha.DiamondGroup
