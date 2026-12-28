/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CohenBranchBinary
public import TopologyByExample.OpenProblems.Resolved.CohenCompacta.Decode

public import TopologyByExample.OpenProblems.CompactProfiles
public import TopologyByExample.Theorems.CompactHausdorffTransfers
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Operators.Product

/-!
# A zero-dimensional product in the Cohen model

Katětov's deleted-product argument uses a countable set with a limit
point outside it. The second factor is separable and uncountable, so
a countable dense set suffices. Apply this to two binary branch factors.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CohenProducts

open CompactHausdorff TopologicalSpace CompactProfiles Forcing.SmallSplitting

/-- Katětov's argument with a countable dense set. -/
theorem katetov {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [CompactSpace X] [T2Space X] [T2Space Y] [HereditarilySeparableSpace Y]
    (hx : #X = 𝔠) (hy : #Y = 𝔠) (hs : ¬ HasNontrivialConvergentSequence X) :
    ¬ CompletelyNormalSpace (X × Y) := by
  intro h
  have := HereditarilySeparableSpace.out (Set.univ : Set Y)
  obtain ⟨D, hD, _, hd⟩ := exists_countable_dense_subset (Set.univ : Set Y)
  obtain ⟨y, hy'⟩ : ∃ y, y ∉ D := by
    by_contra! he
    have : Countable Y := countable_univ_iff.mp (hD.mono fun y _ ↦ he y)
    exact aleph0_lt_continuum.not_ge (hy ▸ (mk_le_aleph0 (α := Y)))
  have : Nonempty Y := ⟨y⟩
  have : Countable D := hD.to_subtype
  have := completelyNormalSpace_of_completelyNormalSpace_prod_left (X := X) (Y := Y)
  have : PerfectlyNormalSpace X := by
    refine { closed_gdelta := fun F hF ↦ ?_ }
    have ha : Disjoint (closure (Fᶜ ×ˢ {y})) (F ×ˢ D) := by
      rw [closure_prod_eq, closure_singleton]
      exact disjoint_left.mpr fun _ h₁ h₂ ↦ hy' ((mem_singleton_iff.mp h₁.2) ▸ h₂.2)
    have hb : Disjoint (Fᶜ ×ˢ {y}) (closure (F ×ˢ D)) := by
      rw [closure_prod_eq, hF.closure_eq]
      exact disjoint_left.mpr fun _ h₁ h₂ ↦ h₁.1 h₂.1
    obtain ⟨U, V, hu, hv, hU, hV, hdis⟩ := separatedNhds_iff_disjoint.mpr (completely_normal ha hb)
    have he : F = ⋂ d : D, {x | (x, d.val) ∈ V} := by
      ext x
      rw [mem_iInter]
      refine ⟨fun h d ↦ hV ⟨h, d.property⟩, fun hh ↦ by_contra fun hn ↦ ?_⟩
      obtain ⟨d, hdU, hdD⟩ := mem_closure_iff.mp (hd (mem_univ y))
        _ (hu.preimage (continuous_const.prodMk continuous_id : Continuous (fun z ↦ (x, z))))
        (hU ⟨hn, rfl⟩)
      exact disjoint_left.mp hdis hdU (hh ⟨d, hdD⟩)
    rw [he]
    exact .iInter_of_isOpen fun d ↦ hv.preimage
      (continuous_id.prodMk (continuous_const (y := d.val)))
  have := firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace (X := X)
  have := finite_of_seqCompact_not_hasNontrivialConvergentSequence hs
  exact aleph0_lt_continuum.not_ge (hx ▸ (mk_le_aleph0 (α := X)))

/-- Properties common to the binary and interval products. -/
theorem profile {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (hx : #X = 𝔠) (hy : #Y = 𝔠) (cx : CompactSpace X) (cy : CompactSpace Y)
    (tx : T2Space X) (ty : T2Space Y) (nx : ¬ HasNontrivialConvergentSequence X)
    (ny : ¬ HasNontrivialConvergentSequence Y) (sy : HereditarilySeparableSpace Y) :
    CompactSpace (X × Y) ∧ T2Space (X × Y) ∧ #(X × Y) ≤ 𝔠 ∧
      ¬ HasNontrivialConvergentSequence (X × Y) ∧ ¬ CompletelyNormalSpace (X × Y) := by
  have : Nonempty X := mk_ne_zero_iff.mp (by rw [hx]; exact continuum_ne_zero)
  have : Nonempty Y := mk_ne_zero_iff.mp (by rw [hy]; exact continuum_ne_zero)
  refine ⟨inferInstance, inferInstance, ?_, fun h ↦
    (hasNontrivialConvergentSequence_prod_iff.mp h).elim nx ny, katetov hx hy nx⟩
  rw [mk_prod, lift_id, lift_id, hx, hy]
  exact mul_le_of_le aleph0_le_continuum le_rfl le_rfl

private theorem zero_prod {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y] : ZeroDimensionalSpace (X × Y) :=
  inferInstance

open BinarySplitting

/-- TBE-OP-5929. The two binary factors have a hereditarily separable
product which fails complete normality. -/
theorem op5929 (h : CohenHypothesis) : CompactProfile0011011000100000001010000000 := by
  obtain ⟨hc, S, hs⟩ := realHypothesis h
  have hb : #Branch = 𝔠 := card_branch.trans hc
  obtain ⟨s⟩ := scheduled Binary.values hb.le
  obtain ⟨f, hf⟩ := rich (B := tree Binary.values s (· = ·)) s rfl hc
    (stem_size Binary.values hb.le) hb.le (Binary.data.causal s) S hs
  let V (b) := Binary.factor s b (f b)
  have ht (b) : @T2Space Branch (V b).top := by
    let _ := (V b).top
    exact (Binary.dye (f b)).chart.embedding.t2Space
  have hz (b) : @ZeroDimensionalSpace Branch (V b).top := by
    let _ := (V b).top
    exact zeroDimensionalSpace_of_isInducing (Binary.dye (f b)).chart.embedding.isInducing
  obtain ⟨cp, tp, hm, hn, hd⟩ := @profile Branch Branch (V false).top (V true).top hb hb
    (Binary.dye (f false)).chart.compact (Binary.dye (f true)).chart.compact
    (ht false) (ht true) (single_noSeq V hf false) (single_noSeq V hf true)
    (single_hs V hf true)
  refine ⟨Branch × Branch, topology V, cp, tp, hm, hn, hd, product_hs V hf ?_,
    @zero_prod Branch Branch (V false).top (V true).top (hz false) (hz true)⟩
  intro b
  let _ := (V b).top
  have := ht b
  infer_instance

end TopologyByExample.OpenProblems.Resolved.CohenProducts
