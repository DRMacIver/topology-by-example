/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.LettersFilter
public import TopologyByExample.Forcing.Capture.Signs.Small.Relations

/-!
# Coding a measurable list of configurations

Restrict the graph of a single-valued test to the prescribed domain.
The resulting array is itself a test.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Germ

open CaptureVertices Partition

variable {A E P U r w c f g h x y z t v k a d η : ZFSet.{u}}

variable {G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} {l : ZFSet.{u}}

/-- An array realizing a prescribed listing. -/
theorem array_of_listing (a : Algebra S B) (hω : ZFSet.omega ∈ B) (h : Listing S B G) :
    ∃ f, Array S B f ∧ ∀ x ∈ S, ∀ l ∈ ZFSet.omega, G x l (atLetter f x l) := by
  let T (z : ZFSet.{u}) := ∃ x ∈ S, ∃ l ∈ ZFSet.omega, ∃ y ∈ S,
    z = ZFSet.pair (ZFSet.pair x l) y ∧ G x l y
  have ht : Unary S B T := by unfold T; trace_def a [h.test]
  let f := ZFSet.sep T S
  have hf : f ∈ B := ht.test
  have hsub : f ⊆ ZFSet.prod (ZFSet.prod S ZFSet.omega) S := by
    intro z hz
    obtain ⟨x, hx, i, hi, y, hy, rfl, -⟩ := (ZFSet.mem_sep.mp hz).2
    exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hi⟩, hy⟩
  have hiff x (hx : x ∈ S) l (hl : l ∈ ZFSet.omega) y :
      row f (ZFSet.pair x l) y ↔ y ∈ S ∧ G x l y := by
    constructor
    · intro h'
      obtain ⟨x', -, i, -, y', hy, he, hm⟩ := (ZFSet.mem_sep.mp h').2
      obtain ⟨he', rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
      exact ⟨hy, hm⟩
    · rintro ⟨hy, hm⟩
      exact ZFSet.mem_sep.mpr ⟨a.pair (a.pair hx (a.nat hl)) hy, x, hx, l, hl, y, hy, rfl, hm⟩
  have haf : Array S B f := by
    refine ⟨hf, hsub, fun p hp ↦ ?_⟩
    obtain ⟨x, hx, l, hl, rfl⟩ := ZFSet.mem_prod.mp hp
    obtain ⟨y, hy, he⟩ := h.unique x hx l hl
    exact ⟨_, (hiff x hx l hl _).mpr hy, fun z h ↦ he _ ((hiff x hx l hl _).mp h)⟩
  exact ⟨f, haf, fun x hx l hl ↦ ((hiff x hx l hl _).mp ((haf.at_iff hx hl).mpr rfl)).2⟩

/-- The function from natural numbers read from an array at one parameter. -/
def seq (f t : ZFSet.{u}) (n : ℕ) := atLetter f t (zfNat n)

/-- The values of a sequence belong to the configuration space. -/
theorem Array.seq_mem (hf : Array S B f) (ht : t ∈ S) (n : ℕ) :
    seq f t n ∈ S := hf.name ht (zfNat_mem_omega n)

/-- The position is the first one listing the indicated item. -/
def First (f t i x : ZFSet.{u}) : Prop :=
  row f (ZFSet.pair t i) x ∧ ∀ j ∈ i, ¬ row f (ZFSet.pair t j) x

/-- Every listed item has a first occurrence. -/
theorem first_of_seq (hf : Array S B f) (ht : t ∈ S) (hx : x ∈ Set.range (seq f t)) :
    ∃ n : ℕ, First f t (zfNat n) x := by
  classical
  have he : ∃ n, seq f t n = x := hx
  refine ⟨Nat.find he, (hf.at_iff ht (zfNat_mem_omega _)).mpr (Nat.find_spec he), ?_⟩
  intro j hj h
  have hjω := isOrdinal_omega.isTransitive _ (zfNat_mem_omega _) hj
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hjω
  exact Nat.find_min he (zfNat_mem_iff.mp hj) ((hf.at_iff ht hjω).mp h)

/-- The first occurrence is unique. -/
theorem First.unique {i j : ZFSet.{u}} (hi : i ∈ ZFSet.omega) (hj : j ∈ ZFSet.omega)
    (p : First f t i x) (q : First f t j x) : i = j := by
  rcases (isOrdinal_omega.mem hi).mem_trichotomous (isOrdinal_omega.mem hj) with h | h | h
  · exact (q.2 _ h p.1).elim
  · exact h
  exact (p.2 _ h q.1).elim

end Germ

end TopologyByExample.Forcing.CaptureSmall
