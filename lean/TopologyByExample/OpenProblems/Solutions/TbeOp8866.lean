/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.RectangleIVT

/-!
# A sequentially compact group that is not Fréchet–Urysohn (TBE-OP-8866)

In the group `(ℤ/2)^ℝ` with the product topology, let `H` be the subgroup of vectors that are
constant outside a countable set.

* `H` is sequentially compact: given a sequence, infinitely many terms share the same value `b`
  off their countable exceptional sets; on the countable union `C` of these exceptional sets a
  further subsequence converges (the cube `(ℤ/2)^C` is compact metrizable), and the limit, extended
  by `b` off `C`, lies in `H` and is the coordinatewise limit of the subsequence.
* `H` is not Fréchet–Urysohn: the constant vector `1` lies in the closure of the finitely
  supported vectors, but a sequence of finitely supported vectors vanishes off a countable set of
  coordinates, so it cannot converge to `1`.

This settles TBE-OP-8866 positively.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter Function TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8866

/-- In `ℤ/2` every element is its own negative. -/
theorem neg_fin2 (a : Fin 2) : -a = a := by fin_cases a <;> decide

/-- The vectors that are constant outside a countable set. -/
def H : AddSubgroup (ℝ → Fin 2) where
  carrier := {x | ∃ b : Fin 2, {i | x i ≠ b}.Countable}
  zero_mem' := ⟨0, by simp⟩
  add_mem' := by
    rintro x y ⟨b, hb⟩ ⟨c, hc⟩
    refine ⟨b + c, (hb.union hc).mono fun i hi ↦ ?_⟩
    by_contra h
    simp only [mem_union, mem_ofPred_eq, not_or, not_not] at h
    exact hi (by simp [h.1, h.2])
  neg_mem' := by
    rintro x ⟨b, hb⟩
    exact ⟨b, by simpa [neg_fin2] using hb⟩

/-- Basic neighbourhoods in `H` are determined by finitely many coordinates. -/
theorem exists_finset_of_isOpen {U : Set H} (hU : IsOpen U) {h : H} (hh : h ∈ U) :
    ∃ D : Finset ℝ, ∀ g : H, (∀ i ∈ D, g.val i = h.val i) → g ∈ U := by
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hU
  obtain ⟨D, u, hu, hsub⟩ := isOpen_pi_iff.1 hV h.val hh
  refine ⟨D, fun g hg ↦ hsub fun i hi ↦ ?_⟩
  rw [hg i hi]
  exact (hu i hi).2

/-- `H` is sequentially compact. -/
theorem seqCompactSpace : SeqCompactSpace H := by
  refine ⟨fun u _ ↦ ?_⟩
  classical
  choose b E using fun n ↦ (show ∃ b : Fin 2, {i | (u n).val i ≠ b}.Countable from
    (u n).property)
  have : Infinite ℕ := inferInstance
  obtain ⟨c, hc⟩ := Finite.exists_infinite_fiber b
  obtain ⟨ψ, hψ, hψc⟩ := extraction_of_frequently_atTop
    (Nat.frequently_atTop_iff_infinite.2 (Set.infinite_coe_iff.1 hc))
  set C : Set ℝ := ⋃ n, {i | (u n).val i ≠ b n}
  have hC : C.Countable := countable_iUnion fun n ↦ E n
  have : Countable C := hC.to_subtype
  let v : ℕ → C → Fin 2 := fun k i ↦ (u (ψ k)).val i
  obtain ⟨yl, φ, hφ, hlim⟩ := CompactSpace.tendsto_subseq v
  let a : ℝ → Fin 2 := fun i ↦ if hi : i ∈ C then yl ⟨i, hi⟩ else c
  have haH : a ∈ H := ⟨c, hC.mono fun i hi ↦ by
    by_contra hiC
    exact hi (by simp [a, hiC])⟩
  refine ⟨⟨a, haH⟩, mem_univ _, ψ ∘ φ, hψ.comp hφ, ?_⟩
  rw [tendsto_subtype_rng]
  refine tendsto_pi_nhds.2 fun i ↦ ?_
  by_cases hi : i ∈ C
  · have := (tendsto_pi_nhds.1 hlim) ⟨i, hi⟩
    simpa [a, hi, v] using this
  · have hval : ∀ k, (u ((ψ ∘ φ) k)).val i = a i := fun k ↦ by
      have h1 : (u (ψ (φ k))).val i = b (ψ (φ k)) := by
        by_contra h
        exact hi (mem_iUnion.2 ⟨ψ (φ k), h⟩)
      have h2 : b (ψ (φ k)) = c := hψc (φ k)
      simp [a, hi, h1, h2]
    simp only [comp_apply] at hval ⊢
    simp only [hval]
    exact tendsto_const_nhds

/-- The constant vector `1`. -/
def one : H := ⟨fun _ ↦ 1, ⟨1, by simp⟩⟩

/-- `H` is not Fréchet–Urysohn. -/
theorem not_frechetUrysohnSpace : ¬ FrechetUrysohnSpace H := by
  intro hFU
  classical
  set A : Set H := {x | {i | x.val i ≠ 0}.Finite}
  have hcl : one ∈ closure A := by
    rw [mem_closure_iff]
    intro U hU hone
    obtain ⟨D, hD⟩ := exists_finset_of_isOpen hU hone
    let z : ℝ → Fin 2 := fun i ↦ if i ∈ D then 1 else 0
    have hzf : {i | z i ≠ 0}.Finite := D.finite_toSet.subset fun i hi ↦ by
      by_contra h; exact hi (by simp [z, show i ∉ D from h])
    have hzH : z ∈ H := ⟨0, hzf.countable⟩
    exact ⟨⟨z, hzH⟩, hD _ fun i hi ↦ by simp [z, hi, one], hzf⟩
  obtain ⟨s, hsA, hs⟩ := FrechetUrysohnSpace.closure_subset_seqClosure A hcl
  have hS : (⋃ n, {i | (s n).val i ≠ 0}).Countable :=
    countable_iUnion fun n ↦ (hsA n).countable
  obtain ⟨i, hi⟩ : ∃ i, i ∉ ⋃ n, {i | (s n).val i ≠ 0} := by
    by_contra h
    push Not at h
    exact Cardinal.not_countable_real (hS.mono fun i _ ↦ h i)
  have hti : Tendsto (fun n ↦ (s n).val i) atTop (𝓝 (one.val i)) :=
    ((continuous_apply i).comp continuous_subtypeVal).continuousAt.tendsto.comp hs
  rw [nhds_discrete, tendsto_pure] at hti
  obtain ⟨n, hn⟩ := hti.exists
  have h0 : (s n).val i = 0 := by
    by_contra h
    exact hi (mem_iUnion.2 ⟨n, h⟩)
  rw [h0] at hn
  exact absurd hn (by simp [one])

/-- TBE-OP-8866 holds: there is a sequentially compact topological group that is not
Fréchet–Urysohn. -/
theorem curated100Frontier8866 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8866 :=
  ⟨Multiplicative H, inferInstance, ⟨inferInstance, inferInstance⟩, seqCompactSpace,
    not_frechetUrysohnSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8866
