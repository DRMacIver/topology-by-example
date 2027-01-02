/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.GroundStep
import TopologyByExample.Forcing.Model.ChoiceRecursion
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Countable extensions of partial isomorphisms

A maximal collection of compatible pairs with a prescribed countable set
of possible inputs is itself countable. A missing input would contradict
maximality by the one-point extension property.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Memory

open Forcing Forcing.TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : Memory V}

variable {X S f g R : ZFSet.{u}}

theorem Match.dom_cnt (h : Match V X f) (hX : X ∈ V) : IsCountableIn V (dom f) := by
  have he : dom f = ran (rev X f) := ZFSet.ext fun _ ↦
    mem_dom.trans (Iff.trans (exists_congr fun _ ↦ h.rev_pair.symm) mem_ran.symm)
  rw [he]
  exact (h.reverse hX).ran_cnt

/-- Obtain a maximal partial permutation preserving a given relation and respecting
a definable condition on single pairs. -/
theorem Match.maximal (h : Match V X f) (hX : X ∈ V)
    (hS : S ∈ cntSubsetsIn V X)
    {Q : ZFSet.{u} → ZFSet.{u} → Prop} (hd : Definable2 V Q)
    (hq : ∀ {x y}, ZFSet.pair x y ∈ f → Q x y)
    (hR : R ∈ V) (hir : ∀ x, ZFSet.pair x x ∉ R)
    (hr : ∀ {x y a b}, ZFSet.pair x y ∈ f → ZFSet.pair a b ∈ f →
      (ZFSet.pair y b ∈ R ↔ ZFSet.pair x a ∈ R)) :
    ∃ e, f ⊆ e ∧ Match V X e ∧ (∀ {x y}, ZFSet.pair x y ∈ e → Q x y) ∧
      (∀ {x y a b}, ZFSet.pair x y ∈ e → ZFSet.pair a b ∈ e →
        (ZFSet.pair y b ∈ R ↔ ZFSet.pair x a ∈ R)) ∧
      ∀ x ∈ S, ∀ y ∈ X, Q x y →
        (∀ {a b}, ZFSet.pair a b ∈ e → (x = a ↔ y = b) ∧
          (ZFSet.pair y b ∈ R ↔ ZFSet.pair x a ∈ R) ∧
          (ZFSet.pair b y ∈ R ↔ ZFSet.pair a x ∈ R)) → ZFSet.pair x y ∈ e := by
  obtain ⟨hSv, hSs, hSc⟩ := (mem_cntSubsetsIn hX).mp hS
  let B := S ∪ dom f
  have hB : B ∈ V := union_mem hSv (dom_mem h.mem)
  have hBc := isCountableIn_union hSv (dom_mem h.mem) hSc (h.dom_cnt hX)
  have hBs : B ⊆ X := by
    intro x hx
    rcases ZFSet.mem_union.mp hx with hx' | hx'
    · exact hSs hx'
    obtain ⟨y, hy⟩ := mem_dom.mp hx'
    exact (h.bounds hy).1
  let A := ZFSet.pairSep Q B X
  have hA : A ∈ V := pairSep_mem hd hB hX
  let C (p q : ZFSet.{u}) := ∃ x ∈ X, ∃ y ∈ X, ∃ a ∈ X, ∃ b ∈ X,
    p = ZFSet.pair x y ∧ q = ZFSet.pair a b ∧ (x = a ↔ y = b) ∧
      (ZFSet.pair y b ∈ R ↔ ZFSet.pair x a ∈ R) ∧ (ZFSet.pair b y ∈ R ↔ ZFSet.pair a x ∈ R)
  have hdC : Definable2 V C := by unfold C; zfdef
  have hsC : ∀ p q, C p q → C q p := by
    rintro _ _ ⟨x, hx, y, hy, a, ha, b, hb, rfl, rfl, he, h1, h2⟩
    exact ⟨a, ha, b, hb, x, hx, y, hy, rfl, rfl, eq_comm.trans (he.trans eq_comm), h2, h1⟩
  have hfa : f ⊆ A := by
    intro z hz
    obtain ⟨x, -, y, hy, rfl⟩ := ZFSet.mem_prod.mp (h.sub hz)
    exact pair_mem_pairSep.mpr ⟨ZFSet.mem_union.mpr (.inr (mem_dom.mpr ⟨y, hz⟩)), hy, hq hz⟩
  have hfc : ∀ p ∈ f, ∀ q ∈ f, p ≠ q → C p q := by
    intro p hp q hq' _
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (h.sub hp)
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (h.sub hq')
    exact ⟨x, hx, y, hy, a, ha, b, hb, rfl, rfl, h.eq hp hq', hr hp hq', hr hq' hp⟩
  obtain ⟨e, he, hfe, hea, hec, hmax⟩ := exists_maximal_pairwise hA h.mem hdC hsC hfa hfc
  have hed : ∀ {x y a b}, ZFSet.pair x y ∈ e → ZFSet.pair a b ∈ e →
      (x = a ↔ y = b) ∧ (ZFSet.pair y b ∈ R ↔ ZFSet.pair x a ∈ R) := by
    intro x y a b hp hq'
    by_cases hh : ZFSet.pair x y = ZFSet.pair a b
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hh
      exact ⟨iff_of_true rfl rfl, iff_of_false (hir _) (hir _)⟩
    obtain ⟨_, -, _, -, _, -, _, -, h1, h2, h3, h4, -⟩ := hec _ hp _ hq' hh
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    exact ⟨h3, h4⟩
  have hc : IsCountableIn V e := by
    refine SouslinPair.countable_of_relation he hB hBc
      (R := fun p x ↦ ∃ y ∈ X, p = ZFSet.pair x y) (by zfdef) (fun p hp ↦ ?_) ?_
    · obtain ⟨x, hx, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp (hea hp)
      exact ⟨x, hx, y, hy, rfl⟩
    rintro _ hp _ hq' _ - ⟨y, -, rfl⟩ ⟨b, -, rfl⟩
    exact ZFSet.pair_inj.mpr ⟨rfl, (hed hp hq').1.mp rfl⟩
  refine ⟨e, hfe, ⟨he, ?_, hc, fun hp hq' ↦ (hed hp hq').1⟩,
    fun hp ↦ (pair_mem_pairSep.mp (hea hp)).2.2, fun hp hq' ↦ (hed hp hq').2, ?_⟩
  · intro p hp
    obtain ⟨x, hx, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp (hea hp)
    exact ZFSet.pair_mem_prod.mpr ⟨hBs hx, hy⟩
  intro x hx y hy hxy hrel
  have hx' : x ∈ B := ZFSet.mem_union.mpr (.inl hx)
  rcases hmax _ (pair_mem_pairSep.mpr ⟨hx', hy, hxy⟩) with hp | ⟨q, hq', hnot⟩
  · exact hp
  obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp (hea hq')
  exact (hnot ⟨x, hBs hx', y, hy, a, hBs ha, b, hb, rfl, rfl, hrel hq'⟩).elim

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Memory
