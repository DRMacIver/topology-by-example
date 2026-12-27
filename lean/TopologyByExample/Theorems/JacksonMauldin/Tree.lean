/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DescriptiveSetTheory.KondoUniformization
public import Mathlib.Data.List.Infix
public import Mathlib.Logic.Encodable.Basic

/-!
# Cantor codes for prefix-closed trees

Use a single Cantor point both to code the finite tests on a tree and
to provide the binary argument tested at its nodes. Testing the tail
leaves the first digit unrestricted, so a branch can be started at
any prescribed first index.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.JacksonMauldin

open DescriptiveSetTheory

/-- A finite sequence of natural numbers. -/
abbrev Word := List ℕ

/-- The initial word of length `n`. -/
def initial {α : Type} (x : ℕ → α) (n : ℕ) := List.ofFn fun i : Fin n ↦ x i

@[simp] theorem initial_length {α : Type} (x : ℕ → α) (n : ℕ) :
    (initial x n).length = n := by simp [initial]

@[simp] theorem initial_zero {α : Type} (x : ℕ → α) : initial x 0 = [] := by simp [initial]

theorem initial_succ {α : Type} (x : ℕ → α) (n : ℕ) :
    initial x (n + 1) = initial x n ++ [x n] := by
  rw [initial, List.ofFn_succ', List.concat_eq_append]
  rfl

theorem initial_cons {α : Type} (x : ℕ → α) (n : ℕ) :
    initial x (n + 1) = x 0 :: initial (fun k ↦ x (k + 1)) n := by
  rw [initial, List.ofFn_succ]
  rfl

/-- A binary test on a natural word and its paired binary prefix. -/
def test (z : Cantor) (u : Word) :=
  z (Encodable.encode (u, initial z u.length)) = true

/-- The prefix closure condition on a word. -/
def accepted (z : Cantor) (u : Word) : Prop := ∀ k ≤ u.length, test z (u.take k)

/-- The tree after adding an unrestricted first digit. -/
def tree (z : Cantor) (u : Word) : Prop := accepted z (u.drop 1)

/-- Points for which the associated tree has no infinite path. -/
def good : Set Cantor := {z | WellFounded (ChildRel (tree z))}

theorem accepted_prefix {z : Cantor} {u v : Word} (hp : u <+: v) (h : accepted z v) :
    accepted z u := by
  obtain ⟨w, rfl⟩ := hp
  intro k hk
  simpa only [List.take_append_of_le_length hk] using h k (by simp; omega)

theorem tree_prefix {z : Cantor} {u v : Word} (hp : u <+: v) (h : tree z v) :
    tree z u :=
  accepted_prefix (hp.drop 1) h

theorem test_open (u : Word) : IsOpen {z | test z u} := by
  apply isOpen_iff_mem_nhds.mpr
  intro z hz
  have he : ∀ᶠ y : Cantor in 𝓝 z, initial y u.length = initial z u.length := by
    have hf : Continuous (fun x : Cantor ↦ fun i : Fin u.length ↦ x i) :=
      continuous_pi fun i ↦ continuous_apply i.val
    have ha := ((isOpen_discrete {(fun i : Fin u.length ↦ z i)}).preimage hf).eventually_mem
      (show z ∈ _ from rfl)
    filter_upwards [ha] with y hy
    exact congrArg List.ofFn
      (show (fun i : Fin u.length ↦ y i) = (fun i : Fin u.length ↦ z i) from hy)
  let i := Encodable.encode (u, initial z u.length)
  have hf : Continuous (fun y : Cantor ↦ y i) := continuous_apply i
  have ho : IsOpen {y : Cantor | y i = true} :=
    (isOpen_discrete ({true} : Set Bool)).preimage hf
  have h := ho.eventually_mem (show z ∈ {y : Cantor | y i = true} from hz)
  filter_upwards [he, h] with y hy hy'
  unfold test
  rw [hy]
  exact hy'

theorem tree_open (u : Word) : IsOpen {z | tree z u} := by
  convert (finite_Iic (u.drop 1).length).isOpen_biInter
    (f := fun n ↦ {z | test z ((u.drop 1).take n)}) (fun _ _ ↦ test_open _) using 1
  ext z
  simp only [mem_ofPred_eq, mem_iInter, mem_Iic]
  rfl

end TopologyByExample.JacksonMauldin
