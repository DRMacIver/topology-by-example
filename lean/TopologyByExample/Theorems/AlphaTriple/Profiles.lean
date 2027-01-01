/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTriple.Conditions
public import TopologyByExample.Spaces.SparseTwin003

/-!
# One triple for each exact profile

Use only the full ideal, the finite sets and the dual ideal of a free
ultrafilter. The latter is proper and permits an infinite subunion
of any disjoint sequence by considering the even and odd terms.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Function TallIdeal

namespace TopologyByExample.Alpha.Triple

open Timing

/-- A proper tall ideal accepting an infinite subunion of every disjoint
sequence of its members. -/
theorem proper_subunions :
    ∃ D : Set (Set ℕ), WeakLaw D ∧ D ≠ univ ∧ Tall D ∧ Subunions D Set.Infinite := by
  let p := hyperfilter ℕ
  let D := {s : Set ℕ | s ∉ p}
  refine ⟨D, ⟨?_, ?_, fun hf ↦ hf.notMem_hyperfilter⟩, ?_, ?_, ?_⟩
  · exact fun hs ht hm ↦ ht (mem_of_superset hm hs)
  · exact fun hs ht hm ↦ (Ultrafilter.union_mem_iff.mp hm).elim hs ht
  · intro he
    exact (show univ ∈ D from he.symm ▸ mem_univ _) univ_mem
  · exact fun A ha ↦ exists_infinite_subset_notMem ha p
  intro a _ hd
  let E := range fun n : ℕ ↦ 2 * n
  let O := range fun n : ℕ ↦ 2 * n + 1
  have he : E.Infinite := infinite_range_of_injective fun i j h ↦ by omega
  have ho : O.Infinite := infinite_range_of_injective fun i j h ↦ by omega
  by_cases hm : (⋃ i ∈ E, a i) ∈ p
  · refine ⟨O, ho, fun hn ↦ p.empty_notMem ?_⟩
    apply mem_of_superset (inter_mem hm hn)
    intro z hz
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := mem_iUnion₂.mp hz.1
    obtain ⟨_, ⟨j, rfl⟩, hj⟩ := mem_iUnion₂.mp hz.2
    exact disjoint_left.mp (hd (show 2 * i ≠ 2 * j + 1 by omega)) hi hj
  exact ⟨E, he, hm⟩

private theorem fin_fails : ¬ Subunions fin Set.Infinite := by
  intro h
  obtain ⟨E, he, hm⟩ := h (fun n ↦ {n}) (fun n ↦ finite_singleton n)
    fun _ _ h ↦ disjoint_singleton.mpr h
  exact he ((show (⋃ n ∈ E, {n}).Finite from hm).subset fun n hn ↦
    mem_iUnion₂.mpr ⟨n, hn, rfl⟩)

/-- Each final segment is exactly the set of α-properties compatible
with one nested triple. No cardinal assumption is needed to choose it. -/
theorem profile_triple {P : Kind → Prop} (hp : FinalSegment P) :
    ∃ B H T, Nested B H T ∧ ∀ k, Supports B H T k ↔ P k := by
  obtain ⟨D, hd, nd, td, ud⟩ := proper_subunions
  have hf : WeakLaw fin := ⟨law_fin.lower, law_fin.union, law_fin.finite⟩
  have nf : fin ≠ univ := fun h ↦ law_fin.proper (h.symm ▸ mem_univ _)
  have tf : ¬ Tall fin := fun h ↦ (tall_iff law_fin).mp h (Below.refl _)
  have tu : Tall univ := fun A ha ↦ ⟨A, Subset.rfl, ha, mem_univ _⟩
  have uu : Subunions univ Set.Infinite := fun _ _ _ ↦ ⟨univ, infinite_univ, mem_univ _⟩
  have mu : MeetsInfinitely univ := by
    intro a ha
    exact ⟨univ, mem_univ _, infinite_univ.mono fun n _ ↦ by
      simpa only [mem_ofPred, inter_univ] using (ha n).2⟩
  obtain ⟨h₁, h₂, h₃, h₄⟩ := finalSegment_iff.mp hp
  by_cases h : P .one
  · refine ⟨univ, univ, univ, ⟨full, full, full, Subset.rfl, Subset.rfl⟩, ?_⟩
    intro k
    cases k <;> simp [Supports, tu, uu, mu, h, h₁ h, h₂ (h₁ h),
      h₃ (h₂ (h₁ h)), h₄ (h₃ (h₂ (h₁ h)))]
  by_cases h' : P .half
  · refine ⟨D, univ, univ, ⟨hd, full, full, subset_univ _, Subset.rfl⟩, ?_⟩
    intro k
    cases k <;> simp [Supports, tu, ud, mu, nd, h, h', h₂ h', h₃ (h₂ h'), h₄ (h₃ (h₂ h'))]
  by_cases h'' : P .two
  · refine ⟨fin, univ, univ, ⟨hf, full, full, subset_univ _, Subset.rfl⟩, ?_⟩
    intro k
    cases k <;> simp [Supports, tu, fin_fails, mu, nf, h, h', h'', h₃ h'', h₄ (h₃ h'')]
  by_cases h₃' : P .three
  · refine ⟨fin, D, univ, ⟨hf, hd, full, fun _ h ↦ hd.finite h, subset_univ _⟩, ?_⟩
    intro k
    cases k <;> simp [Supports, tu, td, mu, nf, nd, h, h', h'', h₃', h₄ h₃']
  by_cases h₄' : P .four
  · refine ⟨fin, fin, univ, ⟨hf, hf, full, Subset.rfl, subset_univ _⟩, ?_⟩
    intro k
    cases k <;> simp [Supports, tu, tf, nf, h, h', h'', h₃', h₄']
  refine ⟨fin, fin, fin, ⟨hf, hf, hf, Subset.rfl, Subset.rfl⟩, ?_⟩
  intro k
  cases k <;> simp [Supports, tf, nf, h, h', h'', h₃', h₄']

end TopologyByExample.Alpha.Triple
