/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RigidTraces.Projection
public import TopologyByExample.Theorems.RigidTraces.Luzin
public import TopologyByExample.Theorems.RigidTraces.Patches
public import TopologyByExample.Theorems.RigidTraces.Meagre
public import TopologyByExample.Theorems.LuzinSets
import TopologyByExample.Theorems.SparseTwin007

/-!
# Classifications in the rigid refinement of Baire space

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.RigidTraces

open BooleanLuzin
open Cardinal hiding univ

theorem control : AvoidsBoundaries direction := fun x _ ↦ direction_remote x

instance : Nonempty Full := ⟨⟨⟨fun _ ↦ 0, trivial⟩⟩⟩

instance : Nontrivial Full := by
  obtain ⟨x, hx⟩ := onto 0
  obtain ⟨y, hy⟩ := onto 1
  exact ⟨x, y, fun h ↦ zero_ne_one (hx.symm.trans ((congrArg project h).trans hy))⟩

theorem cardinality : #Full = 𝔠 :=
  (mk_congr (Equiv.ofBijective project ⟨project_injective, onto⟩)).trans mk_branch

theorem full_rigid : RigidSpace Full := rigid dense_univ

theorem full_nodec : NodecSpace Full := nodec dense_univ

theorem full_pytkeev : PytkeevSpace Full := pytkeev dense_univ

theorem full_extremal : ExtremallyDisconnected Full := extremal dense_univ

theorem full_countable_pi : CountablePiWeight Full := pi_weight dense_univ

theorem full_crowded : ¬ HasIsolatedPoint Full := no_isolated dense_univ

theorem full_submetrizable : SubmetrizableSpace Full := submetrizable

theorem full_strong : StronglyChoquetSpace Full :=
  (strong_space control univ).mpr (by simp only [closure_univ, sdiff_self]; exact IsMeagre.empty)

theorem full_large : ∃ D : Set Full, IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D := large_patch .id

theorem full_not_projectively_menger : ¬ ProjectivelyMenger Full :=
  not_projectively_menger_patch .id

/-- Meagreness agrees with ordinary meagreness in the projection
and with the two discrete covering properties. -/
theorem meagre_tests (A : Set Full) :
    List.TFAE [IsMeagre A, IsMeagre (project '' A),
      SigmaClosedDiscreteSpace A, SigmaDiscreteSpace A] := by
  have : TDSpace Full := THalfSpace.of_t1.td
  have h := sigma_tests full_nodec full_crowded (IsEmbedding.subtypeVal (p := (· ∈ A)))
  rw [Subtype.range_val] at h
  tfae_have 1 ↔ 2 := meagre_iff dense_univ
  tfae_have 1 ↔ 3 := h.out 1 2
  tfae_have 1 ↔ 4 := h.out 1 3
  tfae_finish

/-- Compare the intrinsic strong Choquet condition with the Gδ
condition and a category test on ordinary coordinates. -/
theorem strong_tests (A : Set Full) :
    List.TFAE [StronglyChoquetSpace A, IsGδ A,
      IsMeagre (closure (project '' A) \ project '' A)] := by
  have := refined_gdelta dense_univ
  have := full_strong
  tfae_have 1 ↔ 2 := strong_gdelta full_nodec (diagonal_gdelta direction univ) A
  tfae_have 1 ↔ 3 := by
    have h := strong_iff control (IsEmbedding.subtypeVal (p := (· ∈ A)))
    rwa [range_comp, Subtype.range_val] at h
  tfae_finish

/-- The only normal strongly Choquet subspaces are discrete. -/
theorem normal_strong (A : Set Full) :
    NormalSpace A ∧ StronglyChoquetSpace A ↔ IsDiscrete A := by
  constructor
  · rintro ⟨ha, hs⟩
    have hb := MeasureInterval.property_of_baire (IsInducing.subtypeVal (t := A))
      (diagonal_gdelta direction univ)
    rw [Subtype.range_val] at hb
    have hm := inner_meagre (IsEmbedding.subtypeVal (p := (· ∈ A)))
      Subtype.range_val.symm.subset hb
    have h : IsMeagre (closure (project '' A) \ project '' A) := ((strong_tests A).out 1 3).mp hs
    have h' : IsMeagre (closure (project '' A)) :=
      (h.union ((meagre_iff dense_univ).mp hm)).mono fun x hx ↦
        or_iff_not_imp_right.mpr fun hn ↦ ⟨hx, hn⟩
    exact NodecSpace.iff_discrete.mp full_nodec A ((nowhere_iff dense_univ).mpr
      (interior_eq_empty_iff_dense_compl.mpr (dense_of_mem_residual h')))
  intro hd
  have := hd.to_subtype
  have : TDSpace Full := THalfSpace.of_t1.td
  have := refined_gdelta dense_univ
  have h := full_nodec.closed_of_discrete hd fun x _ hx ↦ full_crowded ⟨x, hx⟩
  exact ⟨inferInstance, ((strong_tests A).out 1 2).mpr (GDeltaSpace.out h)⟩

/-- The Borel Lindelöf subspaces are precisely the countable ones. -/
theorem borel_lindelof (A : Set Full) :
    @MeasurableSet _ (borel Full) A ∧ LindelofSpace A ↔ A.Countable := by
  constructor
  · rintro ⟨hb, hl⟩
    have hm : IsMeagre A := by
      by_contra h
      obtain ⟨D, hd, _, hD, he⟩ := thin_discrete ((borel_nodec full_nodec A).mpr hb) h
      have hi := (lindelof_iff A).mp hl _ ((meagre_iff dense_univ).mp
        (show IsMeagre D from by
          have : TDSpace Full := THalfSpace.of_t1.td
          exact (TDSpace.nowhereDense_of_discrete hD fun x _ hx ↦ full_crowded ⟨x, hx⟩).isMeagre))
      rw [inter_eq_right.mpr (image_mono hd)] at hi
      have hle := le_aleph0_iff_set_countable.mpr
        ((hi.preimage project_injective).mono (subset_preimage_image project D))
      exact aleph0_lt_continuum.not_ge (he.ge.trans hle)
    have hc := (lindelof_iff A).mp hl _ ((meagre_iff dense_univ).mp hm)
    rw [inter_self] at hc
    exact (hc.preimage project_injective).mono (subset_preimage_image project _)
  intro hc
  have hm := (meagre_iff dense_univ).mpr (by
    have : PerfectSpace Branch := perfectSpace_pi_of_infinite
    exact LuzinCH.isMeagre_of_countable (hc.image project))
  exact ⟨(borel_nodec full_nodec _).mp hm.baireMeasurableSet,
    (lindelof_iff A).mpr fun _ _ ↦ (hc.image project).mono inter_subset_left⟩

/-- The existence of an uncountable Lindelöf subspace of this one
fixed space is equivalent to the existence of a Luzin set. -/
theorem exists_lindelof :
    (∃ A : Set Full, ¬ A.Countable ∧ LindelofSpace A) ↔ ∃ L : Set Branch, IsLuzinSet L := by
  constructor
  · rintro ⟨A, hu, hl⟩
    exact ⟨project '' A,
      fun hc ↦ hu ((hc.preimage project_injective).mono (subset_preimage_image project _)),
      (lindelof_iff A).mp hl⟩
  rintro ⟨L, hl⟩
  refine ⟨project ⁻¹' L, fun h ↦ hl.not_countable ?_, (lindelof_iff _).mpr ?_⟩
  · simpa only [image_preimage_eq _ onto] using h.image project
  rw [image_preimage_eq _ onto]
  exact hl.countable_inter

/-- The uncountable Lindelöf subspaces are the lifts of Luzin sets, so one
exists exactly when a Luzin set does. -/
theorem lindelof_luzin :
    (∀ A : Set Full, (¬ A.Countable ∧ LindelofSpace A) ↔ IsLuzinSet (project '' A)) ∧
      ((∃ A : Set Full, ¬ A.Countable ∧ LindelofSpace A) ↔
        ∃ L : Set Branch, IsLuzinSet L) := by
  refine ⟨fun A ↦ ⟨fun h ↦ ⟨fun hc ↦ h.1 ?_, (lindelof_iff A).mp h.2⟩, fun h ↦
    ⟨fun hc ↦ h.not_countable (hc.image project),
      (lindelof_iff A).mpr h.countable_inter⟩⟩, exists_lindelof⟩
  exact (hc.preimage project_injective).mono (subset_preimage_image project A)

end TopologyByExample.RigidTraces
