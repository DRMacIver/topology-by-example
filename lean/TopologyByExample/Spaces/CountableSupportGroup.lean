/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Data.Nat.Nth
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Topology.Instances.ZMod
public import Mathlib.Topology.Sequences

/-!
# A sequentially compact non-sequential topological group

In the product group `ℝ → ZMod 2` consider the subgroup `H` of functions that are constant off a
countable set.

* `H` is sequentially compact: a sequence has a subsequence whose terms are all eventually equal
  to the same constant `c`; the exceptional sets of the subsequence lie in a countable set `S`,
  on which the countable product `S → ZMod 2` is compact metrizable, so a further subsequence
  converges there, and off `S` it is constantly `c`.
* The functions of countable support form a sequentially closed subset of `H` (the support of a
  pointwise limit lies in the union of the supports) whose closure contains the constant
  function `1`, so `H` is not sequential.

The declarations are in the namespace `TopologyByExample.CountableSupportGroup`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.CountableSupportGroup

/-- Functions `ℝ → ZMod 2` that are constant off a countable set. -/
def H : AddSubgroup (ℝ → ZMod 2) where
  carrier := {f | ∃ c : ZMod 2, {x | f x ≠ c}.Countable}
  zero_mem' := ⟨0, by simp⟩
  add_mem' := by
    rintro f g ⟨c, hc⟩ ⟨d, hd⟩
    refine ⟨c + d, (hc.union hd).mono fun x hx ↦ ?_⟩
    by_contra h
    simp only [mem_union, mem_ofPred_eq, not_or, not_not] at h
    exact hx (by simp [h.1, h.2])
  neg_mem' := by
    rintro f ⟨c, hc⟩
    exact ⟨-c, hc.mono fun x hx ↦ fun h ↦ hx (by simpa using congrArg Neg.neg h)⟩

theorem tendsto_H {u : ℕ → H} {g : H} :
    Tendsto u atTop (𝓝 g) ↔
      ∀ x, Tendsto (fun n ↦ (u n : ℝ → ZMod 2) x) atTop (𝓝 ((g : ℝ → ZMod 2) x)) := by
  rw [nhds_subtype, tendsto_comap_iff, tendsto_pi_nhds]
  rfl

theorem eventually_eq_of_tendsto {u : ℕ → ZMod 2} {a : ZMod 2} (h : Tendsto u atTop (𝓝 a)) :
    ∀ᶠ n in atTop, u n = a :=
  h ((isOpen_discrete {a}).mem_nhds rfl)

instance : SeqCompactSpace H := by
  refine ⟨fun u _ ↦ ?_⟩
  choose c hc using fun n ↦ (u n).property
  obtain ⟨c₀, hinf⟩ := Finite.exists_infinite_fiber c
  have hinf' : (c ⁻¹' {c₀}).Infinite := infinite_coe_iff.1 hinf
  set ψ := Nat.nth (· ∈ c ⁻¹' {c₀})
  have hψ : StrictMono ψ := Nat.nth_strictMono hinf'
  have hcψ : ∀ n, c (ψ n) = c₀ := fun n ↦ Nat.nth_mem_of_infinite hinf' n
  set S := ⋃ n, {x | (u (ψ n) : ℝ → ZMod 2) x ≠ c (ψ n)}
  have hS : S.Countable := countable_iUnion fun n ↦ hc (ψ n)
  have := hS.to_subtype
  obtain ⟨a, φ, hφ, ha⟩ := SeqCompactSpace.tendsto_subseq
    fun n (x : S) ↦ (u (ψ n) : ℝ → ZMod 2) x
  classical
  let g : ℝ → ZMod 2 := fun x ↦ if h : x ∈ S then a ⟨x, h⟩ else c₀
  have hg : g ∈ H := ⟨c₀, hS.mono fun x hx ↦ by
    by_contra h
    exact hx (by simp [g, h])⟩
  refine ⟨⟨g, hg⟩, trivial, ψ ∘ φ, hψ.comp hφ, tendsto_H.2 fun x ↦ ?_⟩
  by_cases hx : x ∈ S
  · have := tendsto_pi_nhds.1 ha ⟨x, hx⟩
    simpa [g, hx] using this
  · have hconst : ∀ n, (u (ψ (φ n)) : ℝ → ZMod 2) x = c₀ := fun n ↦ by
      by_contra h
      exact hx (mem_iUnion.2 ⟨φ n, by simpa [hcψ] using h⟩)
    have hgx : g x = c₀ := by simp [g, hx]
    change Tendsto (fun n ↦ (u (ψ (φ n)) : ℝ → ZMod 2) x) atTop (𝓝 (g x))
    simp only [hconst, hgx]
    exact tendsto_const_nhds

/-- The constant function `1`, an element of `H`. -/
def one : H := ⟨fun _ ↦ 1, ⟨1, by simp⟩⟩

/-- The elements of `H` with countable support. -/
def C : Set H := {f | {x | (f : ℝ → ZMod 2) x ≠ 0}.Countable}

theorem isSeqClosed_C : IsSeqClosed C := by
  intro u p hu hp
  refine (countable_iUnion hu).mono fun x hx ↦ ?_
  obtain ⟨n, hn⟩ := (eventually_eq_of_tendsto (tendsto_H.1 hp x)).exists
  exact mem_iUnion.2 ⟨n, by simpa [hn] using hx⟩

theorem one_notMem_C : one ∉ C := by
  intro h
  refine Cardinal.not_countable_real (h.mono fun x _ ↦ ?_)
  simp [one]

theorem one_mem_closure_C : one ∈ closure C := by
  classical
  rw [mem_closure_iff]
  intro o ho hone
  obtain ⟨t, ht, rfl⟩ := isOpen_induced_iff.1 ho
  obtain ⟨I, w, hw, hIt⟩ := isOpen_pi_iff.1 ht _ hone
  let f : ℝ → ZMod 2 := fun x ↦ if x ∈ I then 1 else 0
  have hfin : {x | f x ≠ 0}.Countable := I.countable_toSet.mono fun x hx ↦ by
    by_contra h
    exact hx (by simp [f, show x ∉ I from h])
  refine ⟨⟨f, 0, hfin⟩, hIt fun x hx ↦ ?_, hfin⟩
  have : f x = 1 := by simp [f, Finset.mem_coe.1 hx]
  change f x ∈ w x
  rw [this]
  exact (hw x hx).2

theorem not_sequentialSpace : ¬SequentialSpace H := fun _ ↦
  one_notMem_C (isSeqClosed_C.isClosed.closure_subset one_mem_closure_C)

end TopologyByExample.CountableSupportGroup
