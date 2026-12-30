/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RigidTraces.Shells
public import TopologyByExample.Theorems.RigidTraces.Codes
import Mathlib.Data.Nat.Pairing

/-!
# A partition of Baire space into countable dense pieces

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.RigidTraces

open Cardinal hiding univ

/-- Branches agree off a finite set. -/
def tails : Setoid Branch where
  r x y := x =ᶠ[atTop] y
  iseqv := ⟨fun _ ↦ EventuallyEq.rfl, fun h ↦ h.symm, fun h k ↦ h.trans k⟩

/-- The eventual equality classes. -/
abbrev Index := Quotient tails

/-- The eventual equality class of a branch. -/
def label (x : Branch) : Index := Quotient.mk tails x

/-- The branches in one eventual equality class. -/
def fibre (i : Index) : Set Branch := {x | label x = i}

theorem out_mem (i : Index) : i.out ∈ fibre i := Quotient.out_eq _

private def repeatBranch (x : Branch) : Branch := fun n ↦ x n.unpair.1

/-- Continuum many classes. Repeat each coordinate infinitely often
so that distinct branches cannot become eventually equal. -/
theorem classes_card : #Index = 𝔠 := by
  have hi : Injective (label ∘ repeatBranch) := by
    intro x y h
    have he : repeatBranch x =ᶠ[atTop] repeatBranch y := Quotient.exact h
    obtain ⟨n, hn⟩ := eventually_atTop.mp he
    funext k
    simpa [repeatBranch] using hn (Nat.pair k n) (Nat.right_le_pair k n)
  exact le_antisymm (mk_quotient_le.trans_eq mk_branch) (mk_branch.ge.trans (mk_le_of_injective hi))

private def fill (i : Index) (n : ℕ) (a : Fin n → ℕ) : Branch :=
  fun k ↦ if h : k < n then a ⟨k, h⟩ else i.out k

theorem countable_fibre (i : Index) : (fibre i).Countable := by
  refine (countable_iUnion fun n ↦ countable_range (fill i n)).mono ?_
  intro x hx
  have he : x =ᶠ[atTop] i.out := Quotient.exact
    ((show label x = i from hx).trans (Quotient.out_eq _).symm)
  obtain ⟨n, hn⟩ := eventually_atTop.mp he
  refine mem_iUnion.mpr ⟨n, fun j ↦ x j.val, funext fun k ↦ ?_⟩
  unfold fill
  split
  · rfl
  exact (hn k (by omega)).symm

theorem dense_fibre (i : Index) : Dense (fibre i) := by
  refine dense_iff_inter_open.mpr ?_
  rintro U ho ⟨x, hx⟩
  obtain ⟨n, hn⟩ := cyl_basis (ho.mem_nhds hx)
  let a : Fin n → ℕ := fun k ↦ x k.val
  have he : fill i n a =ᶠ[atTop] i.out := by
    filter_upwards [Ici_mem_atTop n] with k hk
    simp [fill, not_lt.mpr (show n ≤ k from hk)]
  exact ⟨fill i n a, hn (PiNat.mem_cylinder_iff.mpr fun k hk ↦ by simp [fill, a, hk]),
    (show label (fill i n a) = label i.out from Quotient.sound he).trans (out_mem i)⟩

instance : Uncountable Index := by
  exact aleph0_lt_mk_iff.mp (aleph0_lt_continuum.trans_eq classes_card.symm)

end TopologyByExample.RigidTraces
