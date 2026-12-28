/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver
-/
module

public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Order.Filter.Cofinite
public import Mathlib.Data.Nat.Pairing
import Mathlib.Tactic

/-!
# A family of Fubini-closed ideals on labelled binary trees

Pair trees by making them the children of a new root. In addition
to closure under the matrix rule of TBE-OP-0738, start with all sets
whose leftmost leaf labels are small for a given ultrafilter at each
fixed left depth. This permits recovering the ultrafilter.

The matrix induction adapts the proof of TBE-OP-0738 written by Codex
under the direction of Evgenii Pavlov. This file was written by Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Function

namespace TopologyByExample.OpenProblems.Resolved.ProfileTree

/-- Finite binary trees labelled at their leaves. -/
inductive T
  | leaf (a : ℕ)
  | node (l r : T)

instance : Infinite T := Infinite.of_injective T.leaf fun _ _ ↦ T.leaf.inj

private def code : T → ℕ
  | .leaf a => Nat.pair 0 a
  | .node x y => Nat.pair (code x + 1) (code y)

instance : Countable T := by
  refine ⟨code, ?_⟩
  intro x y h
  induction x generalizing y with
  | leaf a => cases y <;> simp_all [code]
  | node x z hx hz =>
    cases y with
    | leaf b => simp [code] at h
    | node u v =>
      simp only [code, Nat.pair_eq_pair, Nat.add_right_cancel_iff] at h
      exact congrArg₂ T.node (hx h.1) (hz h.2)

/-- The distance from the root to the leftmost leaf. -/
def depth : T → ℕ
  | .leaf _ => 0
  | .node x _ => depth x + 1

/-- The label of the leftmost leaf. -/
def label : T → ℕ
  | .leaf a => a
  | .node x _ => label x

/-- The row at the given left child. -/
def row (A : Set T) (x : T) : Set T := T.node x ⁻¹' A

/-- A set of trees is a seed if almost all labels are absent at each
individual left depth. -/
def Seed (p : Ultrafilter ℕ) (A : Set T) : Prop :=
  ∀ d, ∀ᶠ a in (p : Filter ℕ), ∀ x ∈ A, depth x = d → label x ≠ a

/-- Close the seeds under the matrix rule. -/
inductive Small (p : Ultrafilter ℕ) : Set T → Prop
  | seed {A} (h : Seed p A) : Small p A
  | matrix {A E} (he : Small p E) (h : ∀ i ∉ E, Small p (row A i)) : Small p A

variable {p : Ultrafilter ℕ} {A B : Set T}

theorem Seed.mono (h : Seed p A) (hs : B ⊆ A) : Seed p B :=
  fun d ↦ (h d).mono fun _ ha x hx ↦ ha x (hs hx)

theorem Seed.union (h : Seed p A) (hb : Seed p B) : Seed p (A ∪ B) :=
  fun d ↦ ((h d).and (hb d)).mono fun _ ha x hx ↦
    hx.elim (fun h ↦ ha.1 x h) (fun h ↦ ha.2 x h)

theorem Seed.rows (h : Seed p A) : Seed p {i | (row A i).Nonempty} := by
  intro d
  filter_upwards [h (d + 1)] with a ha x hx he
  obtain ⟨y, hy⟩ := hx
  exact ha (.node x y) hy (congrArg Nat.succ he)

theorem Small.empty : Small p ∅ := .seed fun _ ↦
  Eventually.of_forall fun _ _ h ↦ h.elim

theorem Small.missing (h : Small p A) : ∃ x, x ∉ A := by
  induction h with
  | seed h =>
    obtain ⟨a, ha⟩ := (h 0).exists
    exact ⟨.leaf a, fun hx ↦ ha _ hx rfl rfl⟩
  | matrix _ _ ih ir =>
    obtain ⟨x, hx⟩ := ih
    obtain ⟨y, hy⟩ := ir x hx
    exact ⟨.node x y, hy⟩

theorem large_univ : ¬ Small p univ := fun h ↦
  let ⟨x, hx⟩ := h.missing
  hx (mem_univ x)

theorem Small.mono (h : Small p A) (hs : B ⊆ A) : Small p B := by
  induction h generalizing B with
  | seed h => exact .seed (h.mono hs)
  | matrix he _ _ ir => exact .matrix he fun i hi ↦ ir i hi (preimage_mono hs)

theorem Small.union_seed (h : Small p A) (hb : Seed p B) : Small p (A ∪ B) := by
  induction h generalizing B with
  | seed h => exact .seed (h.union hb)
  | matrix _ h ih _ =>
    refine .matrix (ih hb.rows) fun i hi ↦ (h i (fun h ↦ hi (.inl h))).mono ?_
    intro j hj
    exact hj.resolve_right fun hh ↦ hi (.inr ⟨j, hh⟩)

theorem Small.union (h : Small p A) (hb : Small p B) : Small p (A ∪ B) := by
  induction h generalizing B with
  | seed h => rw [union_comm]; exact hb.union_seed h
  | matrix he hr ih ir =>
    cases hb with
    | seed h => exact (Small.matrix he hr).union_seed h
    | matrix hf hs =>
      exact .matrix (ih hf) fun i hi ↦
        ir i (fun hh ↦ hi (.inl hh)) (hs i (fun hh ↦ hi (.inr hh)))

theorem bounded (d : ℕ) : Small p {x | depth x ≤ d} := by
  induction d with
  | zero =>
    refine .matrix Small.empty fun i _ ↦ Small.empty.mono ?_
    intro j hj
    exact Nat.not_succ_le_zero _ hj
  | succ d ih =>
    refine .matrix ih fun i hi ↦ Small.empty.mono ?_
    intro j hj
    exact hi (Nat.le_of_succ_le_succ hj)

theorem finite (h : A.Finite) : Small p A := by
  obtain ⟨n, hn⟩ := (h.image depth).bddAbove
  exact (bounded n).mono fun x hx ↦ hn (mem_image_of_mem _ hx)

theorem rows_iff : Small p A ↔ Small p {i | ¬ Small p (row A i)} := by
  constructor
  · intro h
    cases h with
    | seed h =>
      refine (Small.seed h.rows).mono fun i hi ↦ ?_
      by_contra hn
      exact hi (Small.empty.mono (subset_empty_iff.mpr (not_nonempty_iff_eq_empty.mp hn)))
    | matrix he hr =>
      exact he.mono fun i hi ↦ by_contra fun hh ↦ hi (hr i hh)
  · intro h
    exact .matrix h fun i hi ↦ not_not.mp hi

theorem label_small {C : Set ℕ} (h : C ∉ p) : Small p (label ⁻¹' C) := by
  apply Small.seed
  intro d
  filter_upwards [show Cᶜ ∈ (p : Filter ℕ) from Ultrafilter.compl_mem_iff_notMem.mpr h]
    with a ha x hx _ he
  exact ha (he ▸ (show label x ∈ C from hx))

end TopologyByExample.OpenProblems.Resolved.ProfileTree
