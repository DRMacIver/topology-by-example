/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Topology.ExtremallyDisconnected
public import Mathlib.Topology.Connected.LocallyConnected
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# An extremally disconnected homogeneous space that is not locally connected

Fix a free ultrafilter `𝒰` on `ℕ`. On the set of all sequences `x : ℕ → Bool`, write `flip n x`
for the sequence `x` with its `n`-th term changed. A set `U` is declared open when every `x ∈ U`
has `flip n x ∈ U` for `𝒰`-many `n`.

* Every closure of an open set `U` is open: if `x` lies in the closure of `U` but not in `U` and
  `flip n x` lies outside the closure for `𝒰`-many `n`, then `x` together with the complement of
  the closure is an open set containing `x` and missing `U`.
* Adding a fixed sequence termwise modulo `2` commutes with every `flip n`, so it is a
  homeomorphism; these maps act transitively.
* The set of sequences with a prescribed `k`-th term is clopen, since `flip n` changes the `k`-th
  term only for `n = k`. So the space is totally separated, and no point is isolated because
  `flip n x ≠ x`. A locally connected totally disconnected space is discrete, so the space is not
  locally connected.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.FlipUltrafilterSequences

/-- Sequences of booleans, to carry the ultrafilter topology. -/
def Space : Type := ℕ → Bool

/-- The sequence `x` with its `n`-th term changed. -/
def flip (n : ℕ) (x : Space) : Space := fun k ↦ if k = n then !x k else x k

/-- The ultrafilter topology: `U` is open when every point of `U` has `𝒰`-many flips in `U`. -/
instance : TopologicalSpace Space where
  IsOpen U := ∀ x ∈ U, {n | flip n x ∈ U} ∈ hyperfilter ℕ
  isOpen_univ _ _ := univ_mem' fun _ ↦ mem_univ _
  isOpen_inter U V hU hV x hx :=
    mem_of_superset (inter_mem (hU x hx.1) (hV x hx.2)) fun _ hn ↦ hn
  isOpen_sUnion S hS x hx := by
    obtain ⟨U, hUS, hxU⟩ := hx
    exact mem_of_superset (hS U hUS x hxU) fun _ hn ↦ ⟨U, hUS, hn⟩

/-- The open sets are the sets in which every point has `𝒰`-many flips. -/
theorem isOpen_iff {U : Set Space} :
    IsOpen U ↔ ∀ x ∈ U, {n | flip n x ∈ U} ∈ hyperfilter ℕ := Iff.rfl

/-- Flipping the `n`-th term negates it. -/
theorem flip_apply_self (n : ℕ) (x : Space) : flip n x n = !x n := ite_eq_left rfl

/-- Flipping the `n`-th term leaves the other terms unchanged. -/
theorem flip_apply_of_ne {n k : ℕ} (h : k ≠ n) (x : Space) : flip n x k = x k := ite_eq_right h

/-- Flipping a term changes the sequence. -/
theorem flip_ne (n : ℕ) (x : Space) : flip n x ≠ x := fun h ↦ by
  have := congrFun h n
  rw [flip_apply_self] at this
  cases hx : x n <;> simp_all

/-- The space is extremally disconnected. -/
instance : ExtremallyDisconnected Space where
  open_closure U hU := by
    intro x hx
    by_contra h
    have hA : {n | flip n x ∈ (closure U)ᶜ} ∈ hyperfilter ℕ :=
      (Ultrafilter.compl_mem_iff_notMem).2 h
    by_cases hxU : x ∈ U
    · exact h (mem_of_superset (isOpen_iff.1 hU x hxU) fun n hn ↦ subset_closure hn)
    · have hV : IsOpen (insert x (closure U)ᶜ) := by
        intro y hy
        rcases hy with rfl | hy
        · exact mem_of_superset hA fun n hn ↦ Or.inr hn
        · exact mem_of_superset (isOpen_iff.1 isClosed_closure.isOpen_compl y hy)
            fun n hn ↦ Or.inr hn
      obtain ⟨z, hz, hzU⟩ := mem_closure_iff.1 hx _ hV (mem_insert x _)
      rcases hz with rfl | hz
      · exact hxU hzU
      · exact hz (subset_closure hzU)

/-- Termwise addition modulo `2` of a fixed sequence. -/
def translateFun (h x : Space) : Space := fun k ↦ xor (x k) (h k)

/-- Termwise addition commutes with flips. -/
theorem translateFun_flip (h : Space) (n : ℕ) (x : Space) :
    translateFun h (flip n x) = flip n (translateFun h x) := by
  funext k
  by_cases hk : k = n
  · subst hk
    simp only [translateFun, flip_apply_self]
    cases x k <;> cases h k <;> rfl
  · simp only [translateFun, flip_apply_of_ne hk]

/-- Termwise addition of a fixed sequence is an involution. -/
theorem translateFun_involutive (h : Space) : Function.Involutive (translateFun h) := by
  intro x
  funext k
  simp [translateFun]

/-- Termwise addition of a fixed sequence is continuous. -/
theorem continuous_translateFun (h : Space) : Continuous (translateFun h) := by
  refine continuous_def.2 fun U hU x hx ↦ ?_
  refine mem_of_superset (isOpen_iff.1 hU _ hx) fun n hn ↦ ?_
  change translateFun h (flip n x) ∈ U
  rw [translateFun_flip]
  exact hn

/-- Termwise addition modulo `2` of a fixed sequence, as a homeomorphism. -/
def translate (h : Space) : Space ≃ₜ Space where
  toFun := translateFun h
  invFun := translateFun h
  left_inv := translateFun_involutive h
  right_inv := translateFun_involutive h
  continuous_toFun := continuous_translateFun h
  continuous_invFun := continuous_translateFun h

/-- The homeomorphism `translate h` is termwise addition of `h`. -/
theorem translate_apply (h x : Space) : translate h x = translateFun h x := rfl

/-- The translations act transitively, so the space is homogeneous. -/
instance : TopologyByExample.HomogeneousSpace Space where
  out x y := ⟨translate (translateFun x y), by
    rw [translate_apply]
    funext k
    simp only [translateFun]
    cases x k <;> cases y k <;> rfl⟩

/-- The sequences with a prescribed `k`-th term form an open set. -/
theorem isOpen_setOf_apply_eq (k : ℕ) (b : Bool) : IsOpen {x : Space | x k = b} := by
  intro x hx
  refine mem_of_superset (compl_mem_hyperfilter_of_finite (finite_singleton k)) fun n hn ↦ ?_
  change flip n x k = b
  rw [flip_apply_of_ne (Ne.symm hn)]
  exact hx

/-- The sequences with a prescribed `k`-th term form a clopen set. -/
theorem isClopen_setOf_apply_eq (k : ℕ) (b : Bool) : IsClopen {x : Space | x k = b} := by
  refine ⟨⟨?_⟩, isOpen_setOf_apply_eq k b⟩
  have : {x : Space | x k = b}ᶜ = {x : Space | x k = !b} := by
    ext x
    cases b <;> simp
  rw [this]
  exact isOpen_setOf_apply_eq k (!b)

/-- Two distinct sequences are separated by a clopen coordinate set. -/
instance : TotallySeparatedSpace Space := by
  refine totallySeparatedSpace_iff_exists_isClopen.2 fun x y hxy ↦ ?_
  obtain ⟨k, hk⟩ : ∃ k, x k ≠ y k := by
    by_contra h
    push Not at h
    exact hxy (funext h)
  exact ⟨{z : Space | z k = x k}, isClopen_setOf_apply_eq k (x k), rfl, fun h ↦ hk h.symm⟩

/-- No point is isolated. -/
theorem not_isOpen_singleton (x : Space) : ¬ IsOpen ({x} : Set Space) := by
  intro h
  have h1 := isOpen_iff.1 h x rfl
  have h2 : {n | flip n x ∈ ({x} : Set Space)} = ∅ :=
    eq_empty_of_forall_notMem fun n hn ↦ flip_ne n x hn
  rw [h2] at h1
  exact (hyperfilter ℕ).empty_notMem h1

/-- The constant sequence `false`. -/
def zero : Space := fun _ ↦ false

/-- The space is not locally connected: otherwise components would be open, hence points. -/
theorem not_locallyConnectedSpace : ¬ LocallyConnectedSpace Space := by
  intro _
  have h : IsOpen (connectedComponent zero) := isOpen_connectedComponent
  rw [connectedComponent_eq_singleton] at h
  exact not_isOpen_singleton _ h

end TopologyByExample.FlipUltrafilterSequences
