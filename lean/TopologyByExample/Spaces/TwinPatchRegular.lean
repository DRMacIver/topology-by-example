/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwinPatchLists
public import Mathlib.Data.Nat.Pairing

/-!
# Failure of the regular diagonal test

Code all rows of every proposed open diagonal neighbourhood on
the countable list. Each selected left term can test sufficiently late
terms on both sides.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwinPatches.Carrier

open Set Filter Topology

variable (D : Carrier)

theorem not_regular_diagonal (h : D.system.Rich) :
    ¬∃ U : ℕ → Set (D.Space × D.Space),
      (∀ n, IsOpen (U n) ∧ Set.diagonal D.Space ⊆ U n) ∧
      (⋂ n, closure (U n)) = Set.diagonal D.Space := by
  classical
  rintro ⟨U, hu, he⟩
  obtain ⟨f, hf⟩ := D.lists h
  let c := fun i k : ℕ ↦ decide ((f k.unpair.2, f i) ∈ U k.unpair.1)
  obtain ⟨x, y, i, j, t, hn, hi, hj, ht, hs⟩ := hf c
  suffices (x, y) ∈ ⋂ n, closure (U n) by
    rw [he] at this
    exact hn this
  refine mem_iInter.mpr fun n ↦ mem_closure_iff.mpr fun V hv hp ↦ ?_
  obtain ⟨A, B, ha, hb, hx, hy, hv'⟩ := isOpen_prod_iff.mp hv x y hp
  obtain ⟨R, S, hr, hS, hx', hx'', hu'⟩ := isOpen_prod_iff.mp (hu n).1 x x ((hu n).2 rfl)
  obtain ⟨m, hm, hm'⟩ :=
    ((hi.eventually (ha.mem_nhds hx)).and (hi.eventually (hr.mem_nhds hx'))).exists
  let r := Nat.pair n (i m)
  have hc : {z : Code | z r = t r} ∈ 𝓝 t :=
    mem_of_superset ((cyl_clopen t (r + 1)).2.mem_nhds (PiNat.self_mem_cylinder _ _))
      (fun _ hz ↦ hz r r.lt_succ_self)
  obtain ⟨l, ⟨hl, hl'⟩, hl₁, hl₂⟩ :=
    (((hi.eventually (hS.mem_nhds hx'')).and (hj.eventually (hb.mem_nhds hy))).and
      ((ht.eventually hc).and (hs.eventually hc))).exists
  have eq : c (j l) r = c (i l) r :=
    (show c (j l) r = t r from hl₂).trans (show c (i l) r = t r from hl₁).symm
  simp only [c, r, Nat.unpair_pair] at eq
  have h₀ : (f (i m), f (i l)) ∈ U n := hu' ⟨hm', hl⟩
  exact ⟨(f (i m), f (j l)), hv' ⟨hm, hl'⟩, of_decide_eq_true
    (eq.trans (decide_eq_true h₀))⟩

end TopologyByExample.TwinPatches.Carrier
