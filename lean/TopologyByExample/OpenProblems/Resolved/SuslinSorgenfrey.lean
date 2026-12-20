/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.CompactaAndHomogeneity
public import TopologyByExample.Spaces.CompactSuslinInterval
import TopologyByExample.Cardinals.TinyBundle005
import TopologyByExample.Spaces.CompactHausdorffBatch7ChCorsonVariants
import TopologyByExample.Theorems.CountableSpread
import TopologyByExample.Theorems.Separation
import TopologyByExample.OpenProblems.Resolved.MultiCatLayer067

/-!
# Sorgenfrey subspaces of compact Suslin intervals

A countable set in a compact Suslin interval has metrizable closure. Indeed,
its closure has just countably many gaps by the countable chain condition.
Adding a point in each gap gives countably many cuts separating all pairs in
the closure. Perfect normality turns this into a Gδ diagonal. Since every
Sorgenfrey subspace is separable, one embedded in that interval would be
second countable and hence countable.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Resolved.SuslinSorgenfrey

open Set Cardinal Topology TopologicalSpace SuslinProductCone SuslinLine CompactaAndHomogeneity

variable {X : Type} [LinearOrder X] [TopologicalSpace X] [OrderTopology X] [DenselyOrdered X]
    [CountableSpread X]

private theorem cuts (D : Set X) (hd : D.Countable) :
    ∃ S : Set X, S.Countable ∧ ∀ x y : closure D, x < y → ∃ s ∈ S, x.val < s ∧ s < y.val := by
  let G := {U : Set X | ∃ a b : closure D, U = Ioo a.val b.val ∧
    U.Nonempty ∧ Disjoint U (closure D)}
  have hc : G.Countable := by
    apply ccc_of_countableSpread
    · rintro _ ⟨a, b, rfl, hn, _⟩
      exact ⟨isOpen_Ioo, hn⟩
    rintro _ ⟨a, b, rfl, _, h⟩ _ ⟨c, d, rfl, _, k⟩ hne
    by_contra he
    obtain ⟨p, hp, hq⟩ := not_disjoint_iff.mp he
    apply hne
    have hac : a.val = c.val := by
      rcases lt_trichotomy a.val c.val with hl | heq | hl
      · exact (disjoint_left.mp h ⟨hl, hq.1.trans hp.2⟩ c.property).elim
      · exact heq
      · exact (disjoint_left.mp k ⟨hl, hp.1.trans hq.2⟩ a.property).elim
    have hbd : b.val = d.val := by
      rcases lt_trichotomy b.val d.val with hl | heq | hl
      · exact (disjoint_left.mp k ⟨hq.1.trans hp.2, hl⟩ b.property).elim
      · exact heq
      · exact (disjoint_left.mp h ⟨hp.1.trans hq.2, hl⟩ d.property).elim
    rw [hac, hbd]
  have := hc.to_subtype
  choose f hf using fun U : G ↦ show U.val.Nonempty by
    obtain ⟨_, _, _, hn, _⟩ := U.property
    exact hn
  refine ⟨D ∪ range f, hd.union (countable_range _), fun x y hxy ↦ ?_⟩
  by_cases h : Disjoint (Ioo x.val y.val) (closure D)
  · let U : G := ⟨Ioo x.val y.val, x, y, rfl, nonempty_Ioo.mpr hxy, h⟩
    exact ⟨f U, Or.inr (mem_range_self U), hf U⟩
  obtain ⟨p, hp, hpc⟩ := not_disjoint_iff.mp h
  obtain ⟨z, hz, hzd⟩ := mem_closure_iff.mp hpc _ isOpen_Ioo hp
  exact ⟨z, Or.inl hzd, hz⟩

private theorem metric [CompactSpace X] [PerfectlyNormalSpace X] (D : Set X) (hd : D.Countable) :
    MetrizableSpace (closure D) := by
  have : CompactSpace (closure D) := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  apply CompactHausdorff.compact_t2_gDelta_diagonal_metrizable
  obtain ⟨S, hs, hsep⟩ := cuts D hd
  let R (s : X) := {p : closure D × closure D | s ≤ p.1.val ∨ p.2.val ≤ s}
  have hr (s) : IsGδ (R s) := by
    exact ((PerfectlyNormalSpace.closed_gdelta (isClosed_Ici (a := s))).preimage
      (continuous_subtypeVal.comp continuous_fst)).union
      ((PerfectlyNormalSpace.closed_gdelta (isClosed_Iic (a := s))).preimage
        (continuous_subtypeVal.comp continuous_snd))
  have he : diagonal (closure D) = ⋂ s ∈ S, R s ∩ Prod.swap ⁻¹' R s := by
    ext ⟨x, y⟩
    constructor
    · rintro (h : x = y)
      subst y
      exact mem_iInter₂.mpr fun s _ ↦ ⟨le_total _ _, le_total _ _⟩
    intro hm
    change x = y
    rcases lt_trichotomy x y with hl | he | hl
    · obtain ⟨s, hS, hx, hy⟩ := hsep x y hl
      exact ((mem_iInter₂.mp hm s hS).1.elim hx.not_ge hy.not_ge).elim
    · exact he
    · obtain ⟨s, hS, hy, hx⟩ := hsep y x hl
      exact ((mem_iInter₂.mp hm s hS).2.elim hy.not_ge hx.not_ge).elim
  rw [he]
  exact IsGδ.biInter hs fun s _ ↦ (hr s).inter ((hr s).preimage continuous_swap)

private theorem small [CompactSpace X] [PerfectlyNormalSpace X] {A : Set SorgenfreyLine}
    {e : A → X} (he : IsEmbedding e) : A.Countable := by
  have : SeparableSpace A := Cardinals.sorgenfrey_hereditarilySeparableSpace.out A
  obtain ⟨D, hd, hD⟩ := exists_countable_dense A
  have hmem (x : A) : e x ∈ closure (e '' D) :=
    image_closure_subset_closure_image he.continuous ⟨x, hD x, rfl⟩
  have := metric _ (hd.image e)
  have : CompactSpace (closure (e '' D)) := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  have : SecondCountableTopology A := (he.codRestrict _ hmem).isInducing.secondCountableTopology
  obtain ⟨B, hb, _, hB⟩ := exists_countable_basis A
  have ho (x : A) : IsOpen (Ici x) :=
    (SorgenfreyLine.isOpen_Ici x.val).preimage continuous_subtypeVal
  choose V hv hx hsub using fun x ↦ hB.exists_subset_of_mem_open (self_mem_Ici) (ho x)
  have hi : Function.Injective (fun x ↦ (⟨V x, hv x⟩ : B)) := by
    intro x y h
    have heq : V x = V y := congrArg Subtype.val h
    exact le_antisymm (hsub x (heq.symm ▸ hx y)) (hsub y (heq ▸ hx x))
  have := hb.to_subtype
  exact hi.countable

private theorem spread (h : ExistsBinarySouslinTree) : CountableSpread (Interval h) := by
  have : HereditarilyLindelofSpace (Interval h) :=
    hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
  exact countableSpread_of_hereditarilyLindelof

/-- A compact Suslin interval refutes TBE-OP-1332. -/
public theorem op1332 (h : ExistsBinarySouslinTree) :
    ¬ GruenhageMooreNonmetrizablePerfectCompactumSorgenfrey := by
  intro H
  have := spread h
  have hn : ¬ MetrizableSpace (Interval h) := fun _ ↦ interval_not_separable h inferInstance
  obtain ⟨A, ha, e, he⟩ := H (Interval h) inferInstance inferInstance inferInstance hn
  exact ha (small he)

/-- The same compact Suslin interval refutes TBE-OP-3038. -/
public theorem op3038 (h : ExistsBinarySouslinTree) :
    ¬ GruenhageMooreCountableSpreadSorgenfreyOrCosmic := by
  intro H
  have := spread h
  have hsp : topSpread (Interval h) ≤ ℵ₀ := by
    apply csSup_le'
    rintro _ ⟨D, hd, rfl⟩
    exact le_aleph0_iff_set_countable.mpr (CountableSpread.out D hd)
  rcases H (Interval h) inferInstance inferInstance inferInstance
      (fun _ ↦ interval_not_separable h inferInstance) hsp with ⟨A, ha, e, he⟩ | hc
  · exact ha (small he)
  have := Solutions.TbeOp0179.hereditarilySeparableSpace_of_isCosmicSpace hc
  exact interval_not_separable h CompactHausdorff.hereditarilySeparable_separable

/-- A compact Suslin interval is not an image of the indicated separable product,
giving the negative consistency direction of TBE-OP-0207. -/
public theorem op0207 (h : ExistsBinarySouslinTree) :
    ¬ FremlinPerfectCompactumImageDoubleArrowInterval := by
  intro H
  obtain ⟨f, hf, hs⟩ :=
    H (Interval h) inferInstance inferInstance inferInstance inferInstance
  exact interval_not_separable h (hs.denseRange.separableSpace hf)

end TopologyByExample.OpenProblems.Resolved.SuslinSorgenfrey
