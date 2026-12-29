/-
Copyright (c) 2026 Vadim, Deklan Webster, David R. MacIver, Vinicius de Oliveira Rodrigues,
Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vadim, Deklan Webster, David R. MacIver, Vinicius de Oliveira Rodrigues, Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Resolved.HomogeneousCompacta
public import TopologyByExample.OpenProblems.QagtPartQ2
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.RecentProgress3Part1
public import TopologyByExample.OpenProblems.Resolved.UniversalFactor
public import TopologyByExample.OpenProblems.Resolved.HomeoCosets
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import Mathlib.Order.Filter.Ultrafilter.Cardinality
public import Mathlib.Topology.Instances.Shrink

/-!
# Further consequences of homogeneous compact extensions

Applications of the zero-dimensional homogeneous product theorem to ultrafilter
spaces, ordinal and one-point compactifications, retracts, universal factors,
and compact coset spaces. The compact-open group argument uses HomeoCosets.
The auxiliary proofs for ultrafilter extremal disconnectedness, the ordinal
clopen basis, the discrete Stone–Čech homeomorphism and the countable π-base
are adapted from WeaklyPointFinite, LeafBundle009, Katowice, DisjointLimits,
and QagtPartQ2Part05, respectively; original authors are credited above.

This file was written by ChatGPT (OpenAI's GPT-6.2 model) working under the
direction of Vadim.
-/

open Set Filter Function Topology TopologicalSpace Cardinal
open TopologyByExample.HomogeneousExtension TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.PearlTopologyProceedings2
public noncomputable section
namespace TopologyByExample.OpenProblems.Resolved.HomogeneousCompactaConsequences

private theorem ultrafilter_zeroDim (X : Type) : ZeroDimensionalSpace (Ultrafilter X) :=
  ZeroDimensionalSpace.of_isTopologicalBasis (by
    rintro U ⟨A, rfl⟩
    exact ⟨ultrafilter_isClosed_basic A, ultrafilter_isOpen_basic A⟩) ultrafilterBasis_is_basis

private theorem ultrafilter_extremallyDisconnected (D : Type) :
    ExtremallyDisconnected (Ultrafilter D) := by
  refine ⟨fun U hU ↦ ?_⟩
  have h : closure U = {u : Ultrafilter D | {a | pure a ∈ U} ∈ u} := by
    refine Subset.antisymm (closure_minimal (fun u hu ↦ ?_) (ultrafilter_isClosed_basic _))
      fun u hu ↦ ?_
    · exact u.tendsto_pure_self.eventually_mem (hU.mem_nhds hu)
    · exact mem_closure_of_tendsto u.tendsto_pure_self hu
  rw [h]
  exact ultrafilter_isOpen_basic _

private theorem ultrafilter_infinite : Infinite (Ultrafilter ℕ) :=
  Infinite.of_injective pure Ultrafilter.pure_injective

private def ultrafilterStoneCechNat : Ultrafilter ℕ ≃ₜ StoneCech ℕ := by
  let f := Ultrafilter.extend (stoneCechUnit : ℕ → StoneCech ℕ)
  let hp : Continuous (pure : ℕ → Ultrafilter ℕ) := continuous_of_discreteTopology
  let g := stoneCechExtend hp
  have hf : Continuous f := continuous_ultrafilter_extend _
  have hg : Continuous g := continuous_stoneCechExtend hp
  have hleft : g ∘ f = id := by
    apply (hg.comp hf).ext_on (denseRange_pure : DenseRange (pure : ℕ → Ultrafilter ℕ))
      continuous_id
    rintro _ ⟨x, rfl⟩
    simp [f, g]
  have hright : f ∘ g = id := by
    apply stoneCech_hom_ext (hf.comp hg) continuous_id
    funext x
    simp [f, g]
  exact ⟨⟨f, g, congr_fun hleft, congr_fun hright⟩, hf, hg⟩

private theorem ordinal_zeroDim : ZeroDimensionalSpace Ordinal.{0} := by
  apply ZeroDimensionalSpace.of_isTopologicalBasis (u := {s : Set Ordinal.{0} | IsClopen s})
    (fun _ h ↦ h)
  apply isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ IsClopen.isOpen hs)
  intro x U hx ho
  by_cases h : IsMin x
  · exact ⟨{x}, ⟨isClosed_singleton, SuccOrder.isOpen_singleton_of_isMin h⟩,
      rfl, singleton_subset_iff.mpr hx⟩
  obtain ⟨y, hy, hu⟩ := exists_Ioc_subset_of_mem_nhds (ho.mem_nhds hx) (not_isMin_iff.mp h)
  refine ⟨Ioc y x, ?_, ⟨hy, le_rfl⟩, hu⟩
  rw [← Ioi_inter_Iic]
  exact (show IsClopen (Ioi y) from
    ⟨isOpen_compl_iff.mp (by simpa using (SuccOrder.isOpen_Iic (a := y))), isOpen_Ioi⟩).inter
    ⟨isClosed_Iic, SuccOrder.isOpen_Iic⟩

private abbrev O : Type 1 := ↥(Set.Iic (Ordinal.omega 1 : Ordinal.{0}))

private theorem ordinal_interval_compact : CompactSpace O :=
  isCompact_iff_compactSpace.mp (Icc_bot (a := Ordinal.omega 1) ▸ isCompact_Icc)

private theorem ordinal_interval_zeroDim : ZeroDimensionalSpace O := by
  let : ZeroDimensionalSpace Ordinal.{0} := ordinal_zeroDim
  exact zeroDimensionalSpace_of_isInducing IsInducing.subtypeVal

private theorem zeroDim_cover (X : Type) [TopologicalSpace X] [Nonempty X]
    [CompactSpace X] [T2Space X] :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (f : Y → X),
      CompactSpace Y ∧ T2Space Y ∧ ZeroDimensionalSpace Y ∧
      IsHomogeneousSpace Y ∧ Continuous f ∧ Surjective f := by
  let : ZeroDimensionalSpace (Ultrafilter X) := ultrafilter_zeroDim X
  obtain ⟨Y, tY, hn, hc, ht, hz, hh⟩ := exists_homogeneous_product (Ultrafilter X)
  let : TopologicalSpace Y := tY
  let : Nonempty Y := hn
  let : CompactSpace Y := hc
  let : T2Space Y := ht
  let : ZeroDimensionalSpace Y := hz
  let f : Ultrafilter X × Y → X := Ultrafilter.extend (id : X → X) ∘ Prod.fst
  refine ⟨Ultrafilter X × Y, inferInstance, f, inferInstance, inferInstance,
    zeroDimensionalSpace_prod_iff.mpr ⟨inferInstance, hz⟩, hh,
    (continuous_ultrafilter_extend id).comp continuous_fst, ?_⟩
  intro x
  exact ⟨(pure x, Classical.choice hn), ultrafilter_extend_pure id x⟩

/-- TBE-OP-0282: βℕ has a homogeneous compact cofactor. -/
theorem op0282_proved : QagtPartQ1.ArhangelskiiBetaNatHomogeneousProduct := by
  let : ZeroDimensionalSpace (StoneCech ℕ) :=
    (Homeomorph.zeroDimensionalSpace_iff ultrafilterStoneCechNat).mp (ultrafilter_zeroDim ℕ)
  exact HomogeneousCompacta.op0400_proved (StoneCech ℕ) inferInstance inferInstance
    inferInstance inferInstance

private def ordinalShrinkHomeomorph : Shrink.{0} O ≃ₜ O :=
  (Shrink.homeomorph O).symm

/-- TBE-OP-0408: the compact ordinal interval has a homogeneous compact cofactor. -/
theorem op0408_proved : QagtPartQ1.ArhangelskiiOmegaOnePlusOneHomogeneousProduct := by
  let : Nonempty O := ⟨⟨Ordinal.omega 1, Set.mem_Iic.mpr le_rfl⟩⟩
  let : CompactSpace O := ordinal_interval_compact
  let : ZeroDimensionalSpace O := ordinal_interval_zeroDim
  let d := ordinalShrinkHomeomorph
  let : Nonempty (Shrink.{0} O) := d.surjective.nonempty
  let : CompactSpace (Shrink.{0} O) := d.symm.compactSpace
  let : T2Space (Shrink.{0} O) := d.isEmbedding.t2Space
  let : ZeroDimensionalSpace (Shrink.{0} O) := (Homeomorph.zeroDimensionalSpace_iff d).mpr
    ordinal_interval_zeroDim
  obtain ⟨Y, t, hn, hc, ht, hh⟩ := HomogeneousCompacta.op0400_proved (Shrink.{0} O)
    inferInstance inferInstance inferInstance inferInstance
  let : TopologicalSpace Y := t
  let e := d.prodCongr (Homeomorph.refl Y)
  refine ⟨Y, t, hn, hc, ht, fun x y ↦ ?_⟩
  obtain ⟨h, he⟩ := hh (e.symm x) (e.symm y)
  exact ⟨e.symm.trans (h.trans e), by simp [he]⟩

/-- TBE-OP-0410: the compact ordinal interval is a homogeneous compact image. -/
theorem op0410_proved : QagtPartQ2.ArhangelskiiOmegaOneSuccImageOfHomogeneous := by
  let : Nonempty O := ⟨⟨Ordinal.omega 1, Set.mem_Iic.mpr le_rfl⟩⟩
  let : CompactSpace O := ordinal_interval_compact
  let d := ordinalShrinkHomeomorph
  let : Nonempty (Shrink.{0} O) := d.surjective.nonempty
  let : CompactSpace (Shrink.{0} O) := d.symm.compactSpace
  let : T2Space (Shrink.{0} O) := d.isEmbedding.t2Space
  obtain ⟨H, t, hc, ht, hh, f, hf, hs⟩ := HomogeneousCompacta.op0072_proved
    (Shrink.{0} O) inferInstance inferInstance inferInstance
  exact ⟨H, t, d ∘ f, hc, ht, hh, d.continuous.comp hf, d.surjective.comp hs⟩

/-- TBE-OP-0603: a discrete one-point compactification has a homogeneous compact cofactor. -/
theorem op0603_proved : QagtPartQ1.ArhangelskiiAlexandroffCompactificationHomogeneousProduct := by
  intro D _ hd _
  exact HomogeneousCompacta.op0400_proved (OnePoint D) inferInstance inferInstance
    inferInstance inferInstance

/-- TBE-OP-0604: an infinite extremally disconnected compactum is a homogeneous product factor. -/
theorem op0604_proved : QagtPartQ1.ArhangelskiiExtremallyDisconnectedCompactHomogeneousProduct := by
  obtain ⟨Y, t, hn, hc, ht, hh⟩ := HomogeneousCompacta.op0400_proved (Ultrafilter ℕ)
    inferInstance inferInstance inferInstance (ultrafilter_zeroDim ℕ)
  exact ⟨Ultrafilter ℕ, Y, inferInstance, t, ultrafilter_infinite, inferInstance,
    inferInstance, ultrafilter_extremallyDisconnected ℕ, hn, hc, ht, hh⟩

/-- TBE-OP-0605: the cellularity restriction is unnecessary. -/
theorem op0605_proved : QagtPartQ2.ArhangelskiiCompactCellularityLeCImageOfHomogeneous := by
  intro X _ hn hc ht _
  obtain ⟨H, t, k, s, hh, f, hf, hs⟩ := HomogeneousCompacta.op0072_proved X hc ht hn
  exact ⟨H, t, f, k, s, hh, hf, hs⟩

/-- TBE-OP-0609: a discrete compactification above the continuum has such a cofactor. -/
theorem op0609_proved : RecentProgress3Part1.AlexandroffAboveContinuumProductHomogeneous := by
  let D := (Order.succ Cardinal.continuum.{0}).out
  let : TopologicalSpace D := ⊥
  let : DiscreteTopology D := ⟨rfl⟩
  have hD : Cardinal.continuum.{0} < #D := by
    rw [show #D = Order.succ Cardinal.continuum.{0} from mk_out _]
    exact Order.lt_succ _
  have hn : ¬ Countable D := fun h ↦
    (aleph0_le_continuum.trans_lt hD).not_ge (mk_le_aleph0_iff.mpr h)
  obtain ⟨Y, t, n, c, s, hh⟩ := op0603_proved D inferInstance hn
  exact ⟨D, inferInstance, Y, t, inferInstance, hD, n, c, s, hh⟩

/-- TBE-OP-0778: nonempty zero-dimensional compacta are retracts of homogeneous compacta. -/
theorem op0778_proved : CompactaAndHomogeneity.VanMillEveryZdCompactumRetractOfHomogeneous := by
  intro X _ hc ht hn hz
  obtain ⟨Y, t, n, c, s, hh⟩ := HomogeneousCompacta.op0400_proved X hn hc ht hz
  let : TopologicalSpace Y := t
  let y : Y := Classical.choice n
  exact ⟨X × Y, inferInstance, inferInstance, inferInstance, hh, (fun x ↦ (x, y)),
    Prod.fst, isEmbedding_prodMkLeft y, continuous_fst, fun _ ↦ rfl⟩

/-- TBE-OP-0582: βℕ is an infinite compact F-space which is a homogeneous compact retract. -/
theorem op0582_proved : Opit1GeneralContinuaAlgCp.KunenCompactFSpaceRetractOfHomogeneous := by
  let : ExtremallyDisconnected (Ultrafilter ℕ) := ultrafilter_extremallyDisconnected ℕ
  obtain ⟨Y, t, hc, ht, hh, i, r, hi, hr, he⟩ := op0778_proved
    (Ultrafilter ℕ) inferInstance inferInstance inferInstance (ultrafilter_zeroDim ℕ)
  exact ⟨Ultrafilter ℕ, Y, inferInstance, t, ultrafilter_infinite, inferInstance,
    inferInstance, CompactHausdorff.extremallyDisconnected_fSpace, hc, ht, hh, i, r, hi, hr, he⟩

/-- TBE-OP-1023: arbitrary nonempty compacta are zero-dimensional homogeneous compact images. -/
theorem op1023_proved : QagtPartQ2.ArhangelskiiHomogeneousCompactImageOfZeroDimHomogeneous := by
  intro X _ hn hc ht _
  exact zeroDim_cover X

/-- TBE-OP-1335: βℕ is an infinite compact F-space which is a homogeneous compact factor. -/
theorem op1335_proved : CompactaAndHomogeneity.KunenCompactFSpaceFactorOfHomogeneous := by
  let : ExtremallyDisconnected (Ultrafilter ℕ) := ultrafilter_extremallyDisconnected ℕ
  obtain ⟨Y, t, n, hc, ht, hh⟩ := HomogeneousCompacta.op0400_proved (Ultrafilter ℕ)
    inferInstance inferInstance inferInstance (ultrafilter_zeroDim ℕ)
  exact ⟨Ultrafilter ℕ, Y, inferInstance, t, inferInstance, inferInstance, ultrafilter_infinite,
    CompactHausdorff.extremallyDisconnected_fSpace, hc, ht, n, hh⟩

private theorem betaNat_piWeight : topPiWeight (Ultrafilter ℕ) ≤ ℵ₀ := by
  let P := range fun n : ℕ ↦ ({pure n} : Set (Ultrafilter ℕ))
  have hsing (n : ℕ) : IsOpen ({pure n} : Set (Ultrafilter ℕ)) := by
    convert ultrafilter_isOpen_basic {n} using 1
    ext u
    refine ⟨fun h ↦ mem_singleton_iff.1 h ▸ Ultrafilter.mem_pure.2 rfl, fun h ↦ ?_⟩
    exact Ultrafilter.eq_of_le (by simpa using h)
  refine (show topPiWeight (Ultrafilter ℕ) ≤ #P from csInf_le' ?_).trans
    (mk_range_le.trans_eq mk_nat)
  refine ⟨P, ?_, ?_, rfl⟩
  · rintro _ ⟨n, rfl⟩
    exact ⟨hsing n, singleton_nonempty _⟩
  · intro V hV hne
    obtain ⟨n, hn⟩ := denseRange_pure.exists_mem_open hV hne
    exact ⟨_, ⟨n, rfl⟩, singleton_subset_iff.mpr hn⟩

/-- TBE-OP-1355: βℕ contradicts the proposed obstruction by π-weight. -/
theorem op1355_disproved :
    ¬ ArhangelskiiS17CompactMappingOntoLargePiWeightRatioNonhomogeneous := by
  intro h
  have hsize : (2 : Cardinal.{0}) ^ topPiWeight (Ultrafilter ℕ) < #(Ultrafilter ℕ) := by
    rw [mk_ultrafilter_of_infinite, mk_nat, two_power_aleph0]
    exact (power_le_power_left two_ne_zero betaNat_piWeight).trans_lt (by
      rw [two_power_aleph0]
      exact cantor _)
  obtain ⟨H, t, hc, ht, hh, f, hf, hs⟩ := HomogeneousCompacta.op0072_proved
    (Ultrafilter ℕ) inferInstance inferInstance inferInstance
  exact h H (Ultrafilter ℕ) f hc ht inferInstance inferInstance hsize hf hs hh

private theorem local_swap {X : Type} [TopologicalSpace X] [T2Space X]
    [ZeroDimensionalSpace X] (hh : IsHomogeneousSpace X)
    {U : Set X} (hU : IsOpen U) {x y : X} (hx : x ∈ U) (hy : y ∈ U) :
    ∃ e : X ≃ₜ X, e x = y ∧ ∀ z, z ∉ U → e z = z := by
  classical
  by_cases he : x = y
  · exact ⟨Homeomorph.refl X, he, fun _ _ ↦ rfl⟩
  obtain ⟨V, W, hV, hW, hxV, hyW, hd⟩ := t2_separation he
  obtain ⟨f, hf⟩ := hh x y
  obtain ⟨A, hA, hxA, hsub⟩ := exists_isClopen_mem_of_isOpen
    ((hU.inter hV).inter ((hU.inter hW).preimage f.continuous))
    ⟨⟨hx, hxV⟩, by rw [mem_preimage, hf]; exact ⟨hy, hyW⟩⟩
  let B := f.symm ⁻¹' A
  have hB : IsClopen B := hA.preimage f.symm.continuous
  have hAB : Disjoint A B := by
    refine disjoint_left.mpr fun z hzA hzB ↦ ?_
    have hzW := (hsub hzB).2.2
    change f (f.symm z) ∈ W at hzW
    rw [f.apply_symm_apply] at hzW
    exact disjoint_left.mp hd (hsub hzA).1.2 hzW
  let g : X → X := A.piecewise f (B.piecewise f.symm id)
  have hg : Involutive g := by
    intro z
    by_cases hzA : z ∈ A
    · have hfB : f z ∈ B := by simpa [B] using hzA
      have hfA : f z ∉ A := fun h ↦ disjoint_left.mp hAB h hfB
      simp [g, hzA, hfB, hfA]
    · by_cases hzB : z ∈ B
      · have hsA : f.symm z ∈ A := hzB
        simp [g, hzA, hzB, hsA]
      · simp [g, hzA, hzB]
  have hgc : Continuous g := by
    apply f.continuous.piecewise (by simp [hA.frontier_eq])
    exact f.symm.continuous.piecewise (by simp [hB.frontier_eq]) continuous_id
  let e : X ≃ₜ X := ⟨⟨g, g, hg, hg⟩, hgc, hgc⟩
  refine ⟨e, ?_, fun z hz ↦ ?_⟩
  · change g x = y
    simpa [g, hxA] using hf
  · have hzA : z ∉ A := fun h ↦ hz (hsub h).1.1
    have hzB : z ∉ B := fun h ↦ hz (by
      have h' := (hsub h).2.1
      change f (f.symm z) ∈ U at h'
      simpa using h')
    change g z = z
    simp [g, hzA, hzB]

/-- A nonempty zero-dimensional homogeneous compact Hausdorff space is a coset space. -/
theorem compact_coset_of_zeroDim {X : Type} [TopologicalSpace X] [Nonempty X]
    [CompactSpace X] [T2Space X] [ZeroDimensionalSpace X] (hh : IsHomogeneousSpace X) :
    QagtPartQ2.IsCompactCosetSpace X := by
  let x := Classical.choice (inferInstance : Nonempty X)
  have hs (E : Set (X × X)) (hE : IsOpen E) (hd : ∀ z, (z, z) ∈ E) :
      ∀ᶠ y in 𝓝 x, ∃ h : X ≃ₜ X, h x = y ∧ ∀ z, (z, h z) ∈ E := by
    obtain ⟨V, W, hV, hW, hxV, hxW, hVW⟩ := isOpen_prod_iff.mp hE x x (hd x)
    filter_upwards [(hV.inter hW).mem_nhds ⟨hxV, hxW⟩] with y hy
    obtain ⟨e, he, hfix⟩ := local_swap hh (hV.inter hW) ⟨hxV, hxW⟩ hy
    refine ⟨e, he, fun z ↦ ?_⟩
    by_cases hz : z ∈ V ∩ W
    · have heU : e z ∈ V ∩ W := by
        by_contra hn
        have heq : e z = z := e.injective (hfix (e z) hn)
        exact hn (by simpa [heq] using hz)
      exact hVW ⟨hz.1, heU.2⟩
    · rw [hfix z hz]
      exact hd z
  obtain ⟨G, gG, tG, K, hg, ht, hk, q, hq, ho, hsur, he⟩ :=
    HomeoCosets.exists_coset hh x hs
  exact ⟨inferInstance, inferInstance, G, gG, tG, K, q, hg, ht, hk,
    ho.isQuotientMap hq hsur, he⟩

/-- TBE-OP-1359: all nonempty compacta are continuous images of compact coset spaces. -/
theorem op1359_proved : QagtPartQ2.ArhangelskiiEveryCompactumImageOfCosetSpace := by
  intro X _ hn hc ht
  obtain ⟨Y, t, f, k, s, z, hh, hf, hsur⟩ := zeroDim_cover X
  let : TopologicalSpace Y := t
  let : Nonempty Y := hsur.nonempty
  exact ⟨Y, t, f, compact_coset_of_zeroDim hh, hf, hsur⟩

/-- TBE-OP-1360: the homogeneous case follows from the general coset-image theorem. -/
theorem op1360_proved : QagtPartQ2.ArhangelskiiHomogeneousCompactImageOfCosetSpace :=
  fun X _ hn hc ht _ ↦ op1359_proved X hn hc ht

/-- TBE-OP-1797: a universal homogeneous compact factor for weight at most aleph one. -/
theorem op1797_proved :
    RecentProgress3Part1.ZeroDimHomogeneousCompactUniversalProductFactorAlephOne := by
  have h : QagtPartQ1.ArhangelskiiEveryZeroDimCompactHasHomogeneousProduct := by
    intro X _ hn hc ht hz
    exact exists_homogeneous_product X
  exact (KunenUniversal.universal_iff_individual.mpr h) (aleph 1) aleph0_lt_aleph_one

end TopologyByExample.OpenProblems.Resolved.HomogeneousCompactaConsequences
