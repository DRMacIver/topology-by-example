/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.Theorems.CompactSequenceClosure

/-!
# Convergent sequences in compact completely normal spaces that need not be `T₁`

Assume that every compact completely normal Hausdorff space is sequentially compact, which holds
in a model of the Proper Forcing Axiom. Then every infinite compact subset of a completely normal
space contains an injective convergent sequence, also when points need not be closed.

Let `K` be compact and normal. The closure of each point `x` contains exactly one minimal nonempty
closed set. Choose one point in each such set, and let `c x` be the point chosen for `x`. The map
`c` is continuous and its range is a compact Hausdorff space. If a fibre of `c` is infinite, then
each sequence in it converges to its image. Otherwise the range is infinite and has an injective
convergent sequence.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.ClosedPoints

/-- A compact normal space retracts onto a compact Hausdorff subspace so that each point specializes
to its image. -/
private theorem exists_retraction (K : Type) [TopologicalSpace K] [CompactSpace K] [NormalSpace K] :
    ∃ c : K → K, Continuous c ∧ T2Space (range c) ∧ ∀ x, c x ∈ closure {x} := by
  classical
  have hex (x : K) := isClosed_closure.exists_minimal_nonempty_closed_subset
    (S := closure {x}) ⟨x, subset_closure rfl⟩
  choose M hMx hne hMc hmin using hex
  let c (x : K) : K := (hne x).some
  have hc (x) : c x ∈ M x := (hne x).some_mem
  have hcx (x) : c x ∈ closure {x} := hMx x (hc x)
  have hceq {x y} (h : M x = M y) : c x = c y := by
    have : ∀ (S S' : Set K) (h : S.Nonempty) (h' : S'.Nonempty), S = S' → h.some = h'.some := by
      rintro S _ h h' rfl
      rfl
    exact this _ _ _ _ h
  have hopen {U : Set K} (hU : IsOpen U) {x} (h : c x ∈ U) : x ∈ U := by
    obtain ⟨y, hy, rfl⟩ := mem_closure_iff.mp (hcx x) U hU h
    exact hy
  refine ⟨c, continuous_def.mpr fun W hW ↦ isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_, ⟨?_⟩, hcx⟩
  · have hd : Disjoint (M y) Wᶜ := by
      rw [disjoint_iff_inter_eq_empty, ← not_nonempty_iff_eq_empty]
      intro hn
      have := hmin y _ inter_subset_left hn ((hMc y).inter hW.isClosed_compl)
      exact (this.symm ▸ hc y : c y ∈ M y ∩ Wᶜ).2 hy
    obtain ⟨U, V, hU, hV, hMU, hWV, hUV⟩ := normal_separation (hMc y) hW.isClosed_compl hd
    refine mem_of_superset (hU.mem_nhds (hopen hU (hMU (hc y)))) fun x hx ↦ ?_
    by_contra hn
    exact disjoint_left.mp hUV hx (hopen hV (hWV hn))
  · rintro ⟨_, x, rfl⟩ ⟨_, y, rfl⟩ hxy
    have hd : Disjoint (M x) (M y) := by
      rw [disjoint_iff_inter_eq_empty, ← not_nonempty_iff_eq_empty]
      intro hn
      have h1 := hmin x _ inter_subset_left hn ((hMc x).inter (hMc y))
      have h2 := hmin y _ inter_subset_right hn ((hMc x).inter (hMc y))
      exact hxy (Subtype.ext (hceq (h1.symm.trans h2)))
    obtain ⟨U, V, hU, hV, hxU, hyV, hUV⟩ := normal_separation (hMc x) (hMc y) hd
    exact ⟨Subtype.val ⁻¹' U, Subtype.val ⁻¹' V, hU.preimage continuous_subtypeVal,
      hV.preimage continuous_subtypeVal, hxU (hc x), hyV (hc y), hUV.preimage _⟩

/-- In a model of the Proper Forcing Axiom every completely normal space without injective
convergent sequences has only finite compact subsets. -/
public theorem op9572_not_of_pfa (h : SetTheory.PFA ∧ towerNumber = 𝔠 ∧ SetTheory.OCAAleph1) :
    ¬ FrontierMined.Curated100Frontier9572 := by
  rintro ⟨X, _, _, ha, hs⟩
  refine ha ⟨fun K hK ↦ by_contra fun hinf ↦ hs ?_⟩
  have := isCompact_iff_compactSpace.mp hK
  have : Infinite K := infinite_coe_iff.mpr hinf
  suffices HasNontrivialConvergentSequence K by
    obtain ⟨f, x, hf, hx⟩ := this.out
    exact ⟨fun n ↦ f n, x, Subtype.val_injective.comp hf,
      (continuous_subtypeVal.tendsto x).comp hx⟩
  obtain ⟨c, hc, _, hcx⟩ := exists_retraction K
  by_cases hfib : ∀ p, (c ⁻¹' {p}).Finite
  · have hr : (range c).Infinite := fun hf ↦ by
      have := hf.preimage' (f := c) fun p _ ↦ hfib p
      rw [preimage_range] at this
      exact infinite_univ this
    have : Infinite (range c) := hr.to_subtype
    have : CompactSpace (range c) := isCompact_iff_compactSpace.mp (isCompact_range hc)
    have := CompactHausdorff.seqCompact_of_pfa_tower_coloring (X := range c) h.1 h.2.1 h.2.2
    let u : ℕ ↪ range c := Infinite.natEmbedding _
    obtain ⟨x, φ, hφ, hx⟩ := SeqCompactSpace.tendsto_subseq u
    exact ⟨fun n ↦ u (φ n), x, Subtype.val_injective.comp (u.injective.comp hφ.injective),
      (continuous_subtypeVal.tendsto x).comp hx⟩
  · push Not at hfib
    obtain ⟨p, hp⟩ := hfib
    refine ⟨fun n ↦ hp.natEmbedding _ n, p,
      Subtype.val_injective.comp (hp.natEmbedding _).injective, ?_⟩
    refine tendsto_nhds.mpr fun U hU hpU ↦ Eventually.of_forall fun n ↦ ?_
    have hn : c (hp.natEmbedding _ n) = p := (hp.natEmbedding _ n).property
    obtain ⟨y, hy, rfl⟩ := mem_closure_iff.mp (hcx (hp.natEmbedding _ n)) U hU (hn.symm ▸ hpU)
    exact hy

end TopologyByExample.OpenProblems.Resolved.ClosedPoints
