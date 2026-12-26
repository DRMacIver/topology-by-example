/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.MetricSpace.PiNat
public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Theorems.TorontoStudyFibres

/-!
# Auxiliary results for spaces built on a tree of finite sequences

* A `T₁` space with a neighbourhood base of clopen sets at each point is completely regular.
* For a function `ζ` from the functions `D → ℕ` to `ℕ` there is `k` such that `{n | ζ n ≤ k}` is
  unbounded at all but finitely many points of `D`.
* Facts about initial segments. A finite sequence is a list with its last term in front, as in
  `PiNat.res`, so initial segments are suffixes.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.TreeTools

/-- A `T₁` space in which each point has arbitrarily small clopen neighbourhoods is Tychonoff. -/
theorem t35Space_of_clopen {X : Type*} [TopologicalSpace X] [T1Space X]
    (h : ∀ x : X, ∀ U, IsOpen U → x ∈ U → ∃ C, IsClopen C ∧ x ∈ C ∧ C ⊆ U) : T35Space X := by
  classical
  have : CompletelyRegularSpace X := ⟨fun x K hK hx => by
    obtain ⟨C, hC, hxC, hCK⟩ := h x Kᶜ hK.isOpen_compl hx
    refine ⟨fun y => if y ∈ C then 0 else 1, ?_, by simp [hxC], fun y hy => ?_⟩
    · refine continuous_const.if (fun a ha => ?_) continuous_const
      have : a ∈ frontier C := ha
      rw [hC.frontier_eq] at this
      exact absurd this (notMem_empty a)
    · have : y ∉ C := fun hyC => hCK hyC hy
      simp [this]⟩
  exact {}

/-- For all but finitely many `d` the values `n d`, for `n` with `ζ n ≤ k`, are unbounded. -/
theorem exists_finite_exceptions {D : Type} (ζ : (D → ℕ) → ℕ) :
    ∃ k, {d | ∃ β, ∀ n, ζ n ≤ k → n d ≤ β}.Finite := by
  by_contra hne
  push Not at hne
  obtain ⟨d, hd, hdk⟩ := TorontoStudy.distinct_choices
    (fun k => {d | ∃ β, ∀ n, ζ n ≤ k → n d ≤ β}) fun k => by
      rw [mk_nat]
      exact Cardinal.infinite_iff.1 (infinite_coe_iff.2 (hne k))
  choose β hβ using hdk
  have h1 := hβ (ζ (Function.extend d (fun k => β k + 1) 0)) _ le_rfl
  rw [hd.extend_apply] at h1
  omega

variable {J : Type*}

theorem eq_of_suffix {s t u : List J} (hs : s <:+ u) (ht : t <:+ u) (h : s.length = t.length) :
    s = t :=
  (List.suffix_of_suffix_length_le hs ht h.le).eq_of_length h

theorem res_suffix (e : ℕ → J) {m n : ℕ} (h : m ≤ n) : PiNat.res e m <:+ PiNat.res e n := by
  induction n, h using Nat.le_induction with
  | base => exact List.suffix_rfl
  | succ n _ ih => exact ih.trans (List.suffix_cons _ _)

theorem eq_res_of_suffix {e : ℕ → J} {s : List J} {n : ℕ} (h : s <:+ PiNat.res e n) :
    s = PiNat.res e s.length := by
  have h1 := h.length_le
  rw [PiNat.res_length] at h1
  exact eq_of_suffix h (res_suffix e h1) (PiNat.res_length e _).symm

theorem suffix_cons_iff {s t : List J} {j : J} : s <:+ j :: t ↔ s = j :: t ∨ s <:+ t :=
  List.suffix_cons_iff

/-- Every node of a tree of finite sequences with a successor function lies on a branch. -/
theorem exists_branch {P : List J → Prop} (h0 : P []) (h : ∀ s, P s → ∃ j, P (j :: s)) :
    ∃ e : ℕ → J, ∀ m, P (PiNat.res e m) := by
  classical
  have : Nonempty J := ⟨(h [] h0).choose⟩
  choose! f hf using h
  let t : ℕ → List J := fun n => Nat.rec [] (fun _ s => f s :: s) n
  have ht : ∀ n, P (t n) := fun n => by
    induction n with
    | zero => exact h0
    | succ n ih => exact hf _ ih
  refine ⟨fun n => f (t n), fun m => ?_⟩
  have : PiNat.res (fun n => f (t n)) m = t m := by
    induction m with
    | zero => rfl
    | succ m ih => rw [PiNat.res_succ, ih]
  rw [this]
  exact ht m

end TopologyByExample.OpenProblems.Resolved.TreeTools
