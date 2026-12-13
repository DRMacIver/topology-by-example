/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.ExtremallyDisconnected
public import TopologyByExample.OpenProblems.FrontierMined.NamedRS
public import TopologyByExample.Theorems.Disconnectedness

/-!
# The scattered product of an interval and the countable ordinals

The base level is discrete and open. Every sequence has a subsequence converging at a
level above all its terms. Compact subsets have horizontal projections with empty interior.
The last assertion also applies to the extension by a natural tail.

OpenAI Codex (GPT-6) wrote this formalization under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open TopologyByExample.ScatteredOmegaOneInterval
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.ScatteredIntervalProperties

/-- The isolated bottom points must all occur in every dense set. -/
theorem not_separable : ¬ PartialMatchScatteredOmegaOneIntervalHasSeparable := by
  rintro ⟨D, hD, hdense⟩
  have covers (t : unitInterval) : (⟨t, ⊥⟩ : ScatteredOmegaOneInterval) ∈ D := by
    have hopen := isOpen_singleton_union_lt t ⊥
    simp only [not_lt_bot, ofPred_false, union_empty] at hopen
    obtain ⟨p, hpD, hp⟩ := hdense.exists_mem_open hopen (singleton_nonempty _)
    simpa [mem_singleton_iff.mp hp] using hpD
  have hall : ScatteredOmegaOneInterval.coord '' D = univ :=
    eq_univ_of_forall fun t ↦ ⟨_, covers t, rfl⟩
  have count := hD.image ScatteredOmegaOneInterval.coord
  rw [hall, countable_univ_iff, ← Cardinal.mk_le_aleph0_iff, Cardinal.mk_unitInterval] at count
  exact Cardinal.aleph0_lt_continuum.not_ge count

/-- Extract a convergent horizontal subsequence and lift its limit above all levels. -/
theorem sequentially_compact : PartialMatchScatteredOmegaOneIntervalHasSequentiallyCompact := by
  constructor
  intro x _
  obtain ⟨t, φ, hφ, ht⟩ := SeqCompactSpace.tendsto_subseq fun n ↦ (x n).coord
  obtain ⟨α, hα⟩ := OmegaOne.bddAbove_of_countable (countable_range fun n ↦ (x n).level)
  refine ⟨⟨t, Order.succ α⟩, mem_univ _, φ, hφ, tendsto_nhds.mpr ?_⟩
  intro U hU hpoint
  obtain ⟨V, hV, htV, hVU⟩ :=
    (isOpen_iff.mp hU).2 t _ hpoint (bot_le.trans_lt (Order.lt_succ α))
  have hnear : ∀ᶠ n in atTop, (x (φ n)).coord ∈ V := ht (hV.mem_nhds htV)
  exact hnear.mono fun n hn ↦
    hVU _ hn _ ((hα (mem_range_self (φ n))).trans_lt (Order.lt_succ α))

/-- A continuous image of a compact subset of a scattered space cannot contain a
nonempty open subset of the unit interval. -/
private theorem no_open_image {X : Type} [TopologicalSpace X] [ScatteredSpace X]
    {K : Set X} (hK : IsCompact K) {f : X → unitInterval} (hf : Continuous f)
    {V : Set unitInterval} (hV : IsOpen V) (hne : V.Nonempty) (hsub : V ⊆ f '' K) : False := by
  classical
  let P := closure V
  have hP : P ⊆ f '' K := closure_minimal hsub (hK.image hf).isClosed
  let D := K ∩ f ⁻¹' P
  have : CompactSpace D :=
    isCompact_iff_compactSpace.mp (hK.inter_right (isClosed_closure.preimage hf))
  let g : D → P := fun d ↦ ⟨f d, d.property.2⟩
  have hg : Continuous g := (hf.comp continuous_subtypeVal).subtype_mk _
  have hsurj : Function.Surjective g := by
    intro p
    obtain ⟨x, hx, hxp⟩ := hP p.property
    exact ⟨⟨x, hx, show f x ∈ P from hxp.symm ▸ p.property⟩, Subtype.ext hxp⟩
  obtain ⟨E, hcompact, honto, hminimal⟩ := exists_compact_surjective_zorn_subset hg hsurj
  let : CompactSpace E := hcompact
  let j : E → X := fun e ↦ e.val.val
  have hj : Function.Injective j := Subtype.val_injective.comp Subtype.val_injective
  have : ScatteredSpace E := ScatteredSpace.of_injective hj (continuous_subtypeVal.comp
    continuous_subtypeVal)
  obtain ⟨v,hv⟩ := hne
  have hp : (⟨v, subset_closure hv⟩ : P) ∈ g '' E := honto ▸ mem_univ _
  obtain ⟨d,hd,-⟩ := hp
  obtain ⟨e, -, U, hU, hiso⟩ := scatteredSpace_iff_exists_isolated.mp
    ‹ScatteredSpace E› univ ⟨⟨d,hd⟩, trivial⟩
  have he : IsOpen ({e} : Set E) := by
    apply isOpen_iff_mem_nhds.mpr
    rintro _ rfl
    exact mem_of_superset hU (fun _ hz ↦ hiso ⟨hz, trivial⟩)
  let C : Set E := {e}ᶜ
  have hC : IsClosed C := he.isClosed_compl
  let fE := E.domRestrict g
  have hfE : Continuous fE := hg.comp continuous_subtypeVal
  have hshort : fE '' C ≠ univ := hminimal C (by simp [C]) hC
  obtain ⟨p, hp⟩ := (ne_univ_iff_exists_notMem _).mp hshort
  let L := (fun z : E ↦ (fE z).val) '' C
  have hL : IsClosed L := (hC.isCompact.image (continuous_subtypeVal.comp hfE)).isClosed
  have hpL : p.val ∉ L := by
    rintro ⟨z, hz, hzv⟩
    exact hp ⟨z, hz, Subtype.ext hzv⟩
  have only (q : unitInterval) (hq : q ∈ P) (hout : q ∉ L) : q = (fE e).val := by
    obtain ⟨d', hd', heq⟩ : (⟨q,hq⟩ : P) ∈ g '' E := honto ▸ trivial
    let z : E := ⟨d',hd'⟩
    have hvq : (fE z).val = q := congrArg Subtype.val heq
    have hz : z = e := by
      by_contra h
      exact hout ⟨z,h,hvq⟩
    exact hvq.symm.trans (congrArg (fun a : E ↦ (fE a).val) hz)
  obtain ⟨w, hwL, hwV⟩ := mem_closure_iff.mp p.property Lᶜ hL.isOpen_compl hpL
  obtain ⟨w', ⟨hw'L, hw'V⟩, hne'⟩ := preperfect_iff_nhds.mp hV.preperfect w hwV
    Lᶜ (hL.isOpen_compl.mem_nhds hwL)
  exact hne' ((only _ (subset_closure hw'V) hw'L).trans (only _ (subset_closure hwV) hwL).symm)

/-- A neighborhood at the first successor level projects onto a horizontal neighborhood. -/
theorem not_weakly_locally_compact :
    ¬ PartialMatchScatteredOmegaOneIntervalHasWeaklyLocallyCompact := by
  intro h
  let : WeaklyLocallyCompactSpace ScatteredOmegaOneInterval := h
  let : ScatteredSpace ScatteredOmegaOneInterval := ScatteredOmegaOneInterval.scatteredSpace
  let α : OmegaOne := Order.succ ⊥
  have hα : ⊥ < α := Order.lt_succ _
  obtain ⟨K, hK, hnh⟩ := exists_compact_mem_nhds (⟨0, α⟩ : ScatteredOmegaOneInterval)
  obtain ⟨U, hUK, hU, hx⟩ := mem_nhds_iff.mp hnh
  obtain ⟨V, hV, hzero, hVU⟩ := (isOpen_iff.mp hU).2 0 α hx hα
  exact no_open_image hK continuous_coord hV ⟨0,hzero⟩ fun t ht ↦
    ⟨⟨t,⊥⟩, hUK (hVU t ht ⊥ hα), rfl⟩

/-- Every neighborhood of the first tail point projects onto a neighborhood of zero. -/
theorem tail_not_weakly_locally_compact :
    ¬ PartialMatchScatteredOmegaOneNatTailHasWeaklyLocallyCompact := by
  intro h
  let : WeaklyLocallyCompactSpace ScatteredOmegaOneNatTail := h
  let : ScatteredSpace ScatteredOmegaOneNatTail := ScatteredOmegaOneNatTail.scatteredSpace
  obtain ⟨K, hK, hnh⟩ := exists_compact_mem_nhds (ScatteredOmegaOneNatTail.tail 0)
  obtain ⟨U, hUK, hU, hx⟩ := mem_nhds_iff.mp hnh
  obtain ⟨V, hV, hzero, hVU⟩ := (ScatteredOmegaOneNatTail.isOpen_iff.mp hU).2.2 0 hx
  exact no_open_image hK ScatteredOmegaOneNatTail.continuous_proj hV ⟨0,hzero⟩ fun t ht ↦
    ⟨.base ⟨t,⊥⟩, hUK (hVU t ht ⊥), rfl⟩

end TopologyByExample.OpenProblems.Solutions.ScatteredIntervalProperties
