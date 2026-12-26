/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Separate
public import TopologyByExample.Forcing.Capture.Signs.Small.Pack

/-!
# Finite Boolean tests on labels

An element of the countable core can specify a finite union
of conditions on the separating bits. Such a test can prescribe
any desired values on finitely many distinct labels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Origin

open CaptureVertices CaptureFrame

variable {c : Construction V} {Y L A D T P K q p F e i j k t : ZFSet.{u}}

variable {x y z W v : ZFSet.{u}} {l : ℕ → ZFSet.{u}}

/-- Agreement with the positive bits of a given pattern. -/
def Matches (A b x : ZFSet.{u}) :=
  ∀ i ∈ (unpack b).1, row A i x ↔ i ∈ (unpack b).2

/-- Evaluation of a finite union of patterns. -/
def Paint (A y x : ZFSet.{u}) := ∃ b ∈ y, Matches A b x

theorem paint_test (a : Algebra S B) (ha : A ∈ B) : Binary S B (Paint A) := by
  unfold Paint Matches
  trace_def a [binary_row a ha]

theorem palette (h : Separates S A) (w : Domain W) (hl : ∀ i, l i ∈ S)
    (hi : Function.Injective l) (s : Finset ℕ) (e : ℕ → Bool) :
    ∃ y ∈ W, ∀ i ∈ s, Paint A y (l i) ↔ e i = true := by
  classical
  have hex (i j : ℕ) : ∃ a ∈ ZFSet.omega,
      (row A a (l j) ↔ row A a (l i)) → j = i := by
    by_cases hh : j = i
    · exact ⟨_, zfNat_mem_omega 0, fun _ ↦ hh⟩
    by_contra hn
    exact hh (hi (h _ (hl _) _ (hl _) fun a ha ↦ by
      by_contra h'
      exact hn ⟨_, ha, fun he ↦ (h' he).elim⟩))
  choose d hd he using hex
  let b i := ZFSet.pair (pack (d i) s) (pack (d i) (s.filter (fun k ↦ row A (d i k) (l i))))
  have hb (i) : b i ∈ W := w.pair (pack_mem w fun _ _ ↦ w.nat (hd i _))
    (pack_mem w fun _ _ ↦ w.nat (hd i _))
  have eq (i j) (hj : j ∈ s) : Matches A (b i) (l j) ↔ j = i := by
    simp only [Matches, b, unpack_pair]
    have iff' k (hk : k ∈ s) :
        d i k ∈ pack (d i) (s.filter (fun k ↦ row A (d i k) (l i))) ↔
          row A (d i k) (l i) := by
      refine ⟨fun hm ↦ ?_, fun hh ↦ mem_pack_of_mem _ (Finset.mem_filter.mpr ⟨hk, hh⟩)⟩
      obtain ⟨m, hm, he⟩ := mem_pack.mp hm
      exact he ▸ (Finset.mem_filter.mp hm).2
    constructor
    · intro h'
      exact he i j ((h' _ (mem_pack_of_mem _ hj)).trans (iff' j hj))
    rintro rfl x hx
    obtain ⟨k, hk, rfl⟩ := mem_pack.mp hx
    exact (iff' k hk).symm
  refine ⟨pack b (s.filter fun i ↦ e i), pack_mem w fun _ _ ↦ hb _, fun i hi ↦ ?_⟩
  constructor
  · rintro ⟨z, hz, hh⟩
    obtain ⟨j, hj, rfl⟩ := mem_pack.mp hz
    exact (eq j i hi).mp hh ▸ (Finset.mem_filter.mp hj).2
  exact fun h' ↦ ⟨b i, mem_pack_of_mem _ (Finset.mem_filter.mpr ⟨hi, h'⟩),
    (eq i i hi).mpr rfl⟩

end Origin

end TopologyByExample.Forcing.CaptureSmall
