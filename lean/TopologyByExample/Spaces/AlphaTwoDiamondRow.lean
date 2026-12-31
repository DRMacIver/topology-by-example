/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoDiamondSelect

/-!
# Appending the compact row of selected sums

The selected terms now occur as images of unit vectors. Every new
finite block lies inside the sum of an old block and this compact row.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.Alpha.DiamondGroup

open OrdinalCombinatorics

variable {s : State} {A : ℕ → Set X} {r : R}

/-- Adjoin the new sum map as a single row. -/
def appendRow (u : Selection s A) (r : R) : State := by
  classical
  exact { s with
    rows := insert r s.rows
    M := fun t j ↦ if t = r then entry u.y u.h j else s.M t j }

theorem appendRow_cell (u : Selection s A) (hr : r ∉ s.rows) {t : R} (ht : t ∈ s.rows)
    (j : J) : (appendRow u r).M t j = s.M t j := by
  classical
  have h : t ≠ r := fun he ↦ hr (he ▸ ht)
  simp [appendRow, h]

theorem appendRow_new (u : Selection s A) (r : R) (p : P) :
    row (appendRow u r).M r p = fun j ↦ entry u.y u.h j p := by
  classical
  ext j
  simp [appendRow]

theorem appendRow_unit (u : Selection s A) (r : R) (i : ℕ) :
    row (appendRow u r).M r (unit i) = u.y i := by
  rw [appendRow_new]
  exact funext fun j ↦ entry_unit u.h j i

theorem appendRow_val (u : Selection s A) (hr : r ∉ s.rows) {c : Code}
    (hc : Lives c s.rows) : val (appendRow u r).M c = val s.M c :=
  funext fun j ↦ val_congr (fun _ ht p ↦ congrArg (fun f : P →ₜ+ F ↦ f p)
    (appendRow_cell u hr ht j)) hc

theorem appendRow_ext (u : Selection s A) (hr : r ∉ s.rows) : Ext s (appendRow u r) := by
  refine ⟨subset_insert ..,Subset.rfl,Subset.rfl,?_,?_⟩
  · intro t ht j _ p
    rw [appendRow_cell u hr ht]
  · intro c d hc hd he
    rwa [appendRow_val u hr hc, appendRow_val u hr hd]

theorem appendRow_decomp (u : Selection s A) (hr : r ∉ s.rows)
    {e : Finset R} (he : ↑e ⊆ (appendRow u r).rows) :
    ∃ d : Finset R, ↑d ⊆ s.rows ∧ ∀ x ∈ block (appendRow u r).M e,
      ∃ p : P, ∃ z ∈ block s.M d, (fun j ↦ entry u.y u.h j p) + z = x := by
  classical
  have hd : ↑(e.erase r) ⊆ s.rows := by
    intro t ht
    obtain ⟨hn,h⟩ := Finset.mem_erase.mp ht
    exact (show t ∈ insert r s.rows from he h).resolve_left hn
  refine ⟨e.erase r,hd,?_⟩
  intro x hx
  have hs : ↑e ⊆ insert r (↑(e.erase r) : Set R) := by
    intro t ht
    exact or_iff_not_imp_left.mpr fun h ↦ Finset.mem_erase.mpr ⟨h,ht⟩
  obtain ⟨p,z,hz,he⟩ := (mem_block_insert ..).mp (block_mono _ hs hx)
  obtain ⟨c,hc,rfl⟩ := hz
  rw [appendRow_new, appendRow_val u hr (hc.mono hd)] at he
  exact ⟨p,_,val_mem _ hc,he⟩

theorem appendRow_good (u : Selection s A) (hr : r ∉ s.rows) (g : Good s) :
    Good (appendRow u r) := by
  have h := appendRow_ext u hr
  refine ⟨fun n ↦ h.rows (g.baseR n),g.baseC,?_,?_,?_,g.supp,?_⟩
  · intro n k i j
    exact ((h.spikes g n k) (g.baseC i j)).symm.trans (g.basis ..)
  · intro t ht j hj p
    rcases (show t ∈ insert r s.rows from ht) with rfl | ht
    · change row (appendRow u t).M t p j = 0
      rw [appendRow_new]
      refine entry_zero u.h j (fun i ↦ ?_) p
      obtain ⟨c,hc,he⟩ := u.old i
      rw [← he]
      exact g.zero hc hj
    · rw [appendRow_cell u hr ht]
      exact g.pad _ ht _ hj _
  · intro e he
    obtain ⟨d,hd,hx⟩ := appendRow_decomp u hr he
    refine (g.rich d hd).mono ?_
    intro n hn k
    obtain ⟨l,hl,m,hm,hk,hy,hp⟩ := u.rich _ hd _ hn k
    refine ⟨l,hl,m,hm,?_,?_⟩
    · intro x h
      obtain ⟨p,z,hz,rfl⟩ := hx x h
      rw [map_add, hp, hk _ hz, zero_add]
    · rwa [← hm _ _ (h.spikes g n l)]
  · intro o ho e he
    obtain ⟨d,hd,hx⟩ := appendRow_decomp u hr he
    obtain ⟨i,hi⟩ := u.cover o ho _ hd
    refine ⟨i,fun x h ↦ ?_⟩
    obtain ⟨p,z,hz,rfl⟩ := hx x h
    exact hi p z hz

end TopologyByExample.Alpha.DiamondGroup
