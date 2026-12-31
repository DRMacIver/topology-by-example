/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaBreaks
public import TopologyByExample.Theorems.PolishSpacesProperties
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Sequential closure in topological groups with the fourth α-property

Translating the rows of a double sequence to the identity gives a
diagonal selection along an infinite set of rows. This suffices for
idempotence of sequential closure, without any separation assumption.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology Function

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X]

/-- In an α₄ space one may select from a subsequence of arbitrary convergent
sequences, allowing repetitions and even rows with finite range. -/
theorem sequence_diagonal [Space .four X] {x : X} {s : ℕ → ℕ → X}
    (hs : ∀ n, Tendsto (s n) atTop (𝓝 x)) :
    ∃ i j : ℕ → ℕ, StrictMono i ∧ Tendsto (fun n ↦ s (i n) (j n)) atTop (𝓝 x) := by
  by_cases h : ∃ᶠ n in atTop, (range (s n)).Finite
  · obtain ⟨i, hi, hf⟩ := extraction_of_frequently_atTop h
    have ex (n) : ∃ j, s (i n) j ⤳ x := by
      have hc : IsClosed (⋃ y ∈ range (s (i n)), closure ({y} : Set X)) :=
        (hf n).isClosed_biUnion fun _ _ ↦ isClosed_closure
      obtain ⟨_, ⟨j, rfl⟩, hx⟩ := mem_iUnion₂.mp (hc.mem_of_tendsto (hs (i n))
        (Eventually.of_forall fun j ↦ mem_iUnion₂.mpr ⟨_, mem_range_self j, subset_closure rfl⟩))
      exact ⟨j, specializes_iff_mem_closure.mpr hx⟩
    choose j hj using ex
    exact ⟨i, j, hi, tendsto_nhds.mpr fun _ ho hx ↦
      Eventually.of_forall fun n ↦ (hj n).mem_open ho hx⟩
  obtain ⟨i, hi, hf⟩ := extraction_of_frequently_atTop (not_frequently.mp h).frequently
  have hr : Rows x (fun n ↦ range (s (i n))) := by
    refine fun n ↦ ⟨countable_range _, hf n, fun U hu ↦ ?_⟩
    have hv : (s (i n) ⁻¹' U)ᶜ.Finite := mem_cofinite.mp (by
      rw [Nat.cofinite_eq_atTop]
      exact hs (i n) hu)
    exact (hv.image (s (i n))).subset (by rintro _ ⟨⟨k, rfl⟩, hk⟩; exact ⟨k, hk, rfl⟩)
  obtain ⟨t, ht, hd, hsub⟩ := splitRows hr
  obtain ⟨A, -, -, -, ha, hhit⟩ := Space.out (k := .four) x t ht (by simp)
  change {n | (t n ∩ A).Nonempty}.Infinite at hhit
  obtain ⟨k, hk, hm⟩ := extraction_of_frequently_atTop (Nat.frequently_atTop_iff_infinite.mpr hhit)
  have ex (n) : ∃ j, s (i (k n)) j ∈ t (k n) ∩ A := by
    obtain ⟨y, hy⟩ := hm n
    obtain ⟨j, rfl⟩ := hsub _ hy.1
    exact ⟨j, hy⟩
  choose j hj using ex
  let g (n) := s (i (k n)) (j n)
  have hg : Injective g := by
    intro m n he
    by_contra hne
    apply disjoint_left.mp (hd (hk.injective.ne hne)) (hj m).1
    change g m ∈ t (k n)
    rw [he]
    exact (hj n).1
  refine ⟨i ∘ k, j, hi.comp hk, show Tendsto g atTop (𝓝 x) from ?_⟩
  intro U hu
  rw [← Nat.cofinite_eq_atTop]
  exact mem_cofinite.mpr (((ha U hu).preimage hg.injOn).subset fun n hn ↦ ⟨(hj n).2, hn⟩)

/-- In a topological group with α₄ the sequential closure of any set
is already sequentially closed. -/
theorem isSeqClosed_seqClosure_of_group [AdmitsTopologicalGroupStructure X]
    [Space .four X] (A : Set X) : IsSeqClosed (seqClosure A) := by
  obtain ⟨g, hg⟩ := AdmitsTopologicalGroupStructure.out (X := X)
  intro p x hp hx
  choose s hs ht using hp
  have hd (n) : Tendsto (fun j ↦ s n j / p n) atTop (𝓝 1) := by
    simpa using ((ht n).div' (tendsto_const_nhds (x := p n)))
  obtain ⟨i, j, hi, hj⟩ := sequence_diagonal hd
  refine ⟨fun n ↦ s (i n) (j n), fun n ↦ hs _ _, ?_⟩
  simpa using hj.mul (hx.comp hi.tendsto_atTop)

/-- Every sequential α₄ topological group is Fréchet–Urysohn. -/
theorem frechet_of_group [AdmitsTopologicalGroupStructure X] [SequentialSpace X]
    [Space .four X] : FrechetUrysohnSpace X :=
  ⟨fun A _ h ↦ closure_minimal subset_seqClosure (isSeqClosed_seqClosure_of_group A).isClosed h⟩

end TopologyByExample.Alpha
