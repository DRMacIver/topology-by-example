/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.TinyBundle034
import Mathlib.Tactic.TypeStar

/-!
# Remaining transfer theorems for open and closed extensions

Proves the remaining preservation, reflection, and anti-transfer theorems for
`TopologyByExample.OpenExtension` and `TopologyByExample.ClosedExtension`, together with
counterexample lemmas for non-transfers.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-! ### Open extension transfers -/

namespace OpenExtension

/-- The open extension of a countably tight space has countable tightness. -/
theorem countablyTightSpace [CountablyTightSpace X] :
    CountablyTightSpace (OpenExtension X) where
  out A z hz := by
    cases z with
    | point =>
      have hne : A.Nonempty := by
        by_contra h
        rw [not_nonempty_iff_eq_empty] at h
        simp only [h, isClosed_empty, IsClosed.closure_eq, mem_empty_iff_false] at hz
      obtain ⟨a, ha⟩ := hne
      exact ⟨{a}, singleton_subset_iff.2 ha, countable_singleton a,
        point_mem_closure (singleton_nonempty a)⟩
    | coe x =>
      have hx : x ∈ closure (some ⁻¹' A) := by
        rw [mem_closure_iff]
        intro U hU hxU
        obtain ⟨y, hyU, hyA⟩ := mem_closure_iff.1 hz (some '' U) (isOpen_image_some hU)
          ⟨x, hxU, rfl⟩
        rcases hyU with ⟨x', hx'U, rfl⟩
        exact ⟨x', hx'U, hyA⟩
      obtain ⟨C, hCA, hCc, hxC⟩ := CountablyTightSpace.out (some ⁻¹' A) x hx
      refine ⟨some '' C, image_subset_iff.2 hCA, hCc.image _, ?_⟩
      exact image_closure_subset_closure_image continuous_some ⟨x, hxC, rfl⟩

/-- If the open extension of `X` has countable tightness, then so does `X`. -/
theorem countablyTightSpace_of_openExtension [CountablyTightSpace (OpenExtension X)] :
    CountablyTightSpace X where
  out A x hx := by
    have hcl : (x : OpenExtension X) ∈ closure (some '' A) :=
      image_closure_subset_closure_image continuous_some ⟨x, hx, rfl⟩
    obtain ⟨C, hCA, hCc, hxC⟩ := CountablyTightSpace.out (some '' A) (x : OpenExtension X) hcl
    refine ⟨some ⁻¹' C, ?_, hCc.preimage some_injective, ?_⟩
    · intro a ha
      have : (a : OpenExtension X) ∈ some '' A := hCA ha
      rcases this with ⟨a', ha', h⟩
      exact some_injective h ▸ ha'
    · rw [mem_closure_iff]
      intro U hU hxU
      obtain ⟨y, hyU, hyC⟩ := mem_closure_iff.1 hxC (some '' U) (isOpen_image_some hU)
        ⟨x, hxU, rfl⟩
      rcases hyU with ⟨x', hx'U, rfl⟩
      exact ⟨x', hx'U, hyC⟩

/-- An open extension has countable tightness iff the base space does. -/
theorem countablyTightSpace_iff :
    CountablyTightSpace (OpenExtension X) ↔ CountablyTightSpace X :=
  ⟨fun _ ↦ countablyTightSpace_of_openExtension, fun _ ↦ countablyTightSpace⟩

/-- The open extension of a Fréchet–Urysohn space is Fréchet–Urysohn. -/
theorem frechetUrysohnSpace [FrechetUrysohnSpace X] :
    FrechetUrysohnSpace (OpenExtension X) where
  closure_subset_seqClosure A z hz := by
    cases z with
    | point =>
      have hne : A.Nonempty := by
        by_contra h
        rw [not_nonempty_iff_eq_empty] at h
        simp only [h, isClosed_empty, IsClosed.closure_eq, mem_empty_iff_false] at hz
      obtain ⟨a, ha⟩ := hne
      exact ⟨fun _ ↦ a, fun _ ↦ ha, tendsto_nhds_point _ _⟩
    | coe x =>
      have hx : x ∈ closure (some ⁻¹' A) := by
        rw [mem_closure_iff]
        intro U hU hxU
        obtain ⟨y, hyU, hyA⟩ := mem_closure_iff.1 hz (some '' U) (isOpen_image_some hU)
          ⟨x, hxU, rfl⟩
        rcases hyU with ⟨x', hx'U, rfl⟩
        exact ⟨x', hx'U, hyA⟩
      obtain ⟨u, huA, hux⟩ := FrechetUrysohnSpace.closure_subset_seqClosure (some ⁻¹' A) hx
      exact ⟨some ∘ u, huA, (continuous_some.tendsto x).comp hux⟩

/-- The open extension of a space with a countable dispersion set has a countable dispersion set. -/
theorem hasCountableDispersionSet [HasCountableDispersionSet X] :
    HasCountableDispersionSet (OpenExtension X) where
  exists_set := by
    obtain ⟨D, hDc, hDtd⟩ := HasCountableDispersionSet.exists_set (X := X)
    refine ⟨insert point (some '' D), (hDc.image _).insert _, ?_⟩
    intro s hs hsp
    have hs_sub : s ⊆ some '' Dᶜ := by
      intro z hz
      have hzn : z ∉ insert point (some '' D) := hs hz
      cases z with
      | point => exact (hzn (mem_insert _ _)).elim
      | coe x =>
        refine ⟨x, fun hxD ↦ hzn (mem_insert_of_mem _ ⟨x, hxD, rfl⟩), rfl⟩
    have hpre_sub : some ⁻¹' s ⊆ Dᶜ := by
      intro x hx
      rcases hs_sub hx with ⟨x', hx', heq⟩
      exact some_injective heq ▸ hx'
    have hpre_conn : IsPreconnected (some ⁻¹' s) := by
      have himg : some '' (some ⁻¹' s) = s :=
        image_some_preimage_some fun hp ↦ hs hp (mem_insert _ _)
      have h' : IsPreconnected (some '' (some ⁻¹' s)) := himg.symm ▸ hsp
      exact isEmbedding_some.isInducing.isPreconnected_image.1 h'
    have hsub : (some ⁻¹' s).Subsingleton := hDtd (some ⁻¹' s) hpre_sub hpre_conn
    intro a ha b hb
    rcases hs_sub ha with ⟨x, _, rfl⟩
    rcases hs_sub hb with ⟨y, _, rfl⟩
    exact congrArg some (hsub ha hb)

/-- If the open extension of `X` has a countable dispersion set, then so does `X`. -/
theorem hasCountableDispersionSet_of_openExtension [HasCountableDispersionSet (OpenExtension X)] :
    HasCountableDispersionSet X where
  exists_set := by
    obtain ⟨D, hDc, hDtd⟩ := HasCountableDispersionSet.exists_set (X := OpenExtension X)
    refine ⟨some ⁻¹' D, hDc.preimage some_injective, ?_⟩
    intro s hs hsp
    have himg_sub : some '' s ⊆ Dᶜ := by
      rintro _ ⟨x, hx, rfl⟩
      exact hs hx
    have hsub : (some '' s).Subsingleton :=
      hDtd (some '' s) himg_sub (hsp.image _ continuous_some.continuousOn)
    intro x hx y hy
    exact some_injective (hsub ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩)

/-- An open extension has a countable dispersion set iff the base space does. -/
theorem hasCountableDispersionSet_iff :
    HasCountableDispersionSet (OpenExtension X) ↔ HasCountableDispersionSet X :=
  ⟨fun _ ↦ hasCountableDispersionSet_of_openExtension, fun _ ↦ hasCountableDispersionSet⟩

/-- The open extension of a sequential space is sequential. -/
theorem sequentialSpace [SequentialSpace X] : SequentialSpace (OpenExtension X) where
  isClosed_of_seq s hs := by
    rw [isClosed_iff]
    refine ⟨SequentialSpace.isClosed_of_seq (some ⁻¹' s) ?_, ?_⟩
    · intro u x hu hux
      exact hs hu ((continuous_some.tendsto x).comp hux)
    · rintro ⟨a, ha⟩
      exact hs (fun _ ↦ ha) (tendsto_nhds_point _ _)

/-- If the open extension of `X` is sequential, then so is `X`. -/
theorem sequentialSpace_of_openExtension [SequentialSpace (OpenExtension X)] :
    SequentialSpace X where
  isClosed_of_seq F hF := by
    have hS : IsSeqClosed (insert point (some '' F) : Set (OpenExtension X)) := by
      intro u z hu huz
      cases z with
      | point => exact mem_insert _ _
      | coe x =>
        have hev : ∀ᶠ n in atTop, u n ∈ range (some : X → OpenExtension X) :=
          huz.eventually (isOpen_range_some.mem_nhds ⟨x, rfl⟩)
        obtain ⟨N, hN⟩ := eventually_atTop.1 hev
        have hv : ∀ n, ∃ y ∈ F, u (n + N) = some y := by
          intro n
          obtain ⟨y, hy⟩ := hN (n + N) (Nat.le_add_left N n)
          have hmem := hu (n + N)
          rw [← hy] at hmem
          rcases hmem with hpt | ⟨y', hy', heq⟩
          · exact (some_ne_point y hpt).elim
          · exact ⟨y', hy', hy.symm.trans (congrArg some (some_injective heq).symm)⟩
        choose v hvF hveq using hv
        have hshift : Tendsto (some ∘ v) atTop (𝓝 (x : OpenExtension X)) := by
          have : some ∘ v = fun n ↦ u (n + N) := funext fun n ↦ (hveq n).symm
          rw [this]
          exact huz.comp (tendsto_add_atTop_nat N)
        have hvx : Tendsto v atTop (𝓝 x) :=
          isEmbedding_some.tendsto_nhds_iff.2 hshift
        exact mem_insert_of_mem _ ⟨x, hF hvF hvx, rfl⟩
    have hcl : IsClosed (insert point (some '' F) : Set (OpenExtension X)) :=
      SequentialSpace.isClosed_of_seq _ hS
    have hpre : some ⁻¹' (insert point (some '' F) : Set (OpenExtension X)) = F := by
      ext x; simp only [mem_preimage, mem_insert_iff, some_ne_point, mem_image, some_inj,
          exists_eq_right, false_or]
    rw [← hpre]
    exact (isClosed_iff.1 hcl).1

/-- An open extension is sequential iff the base space is. -/
theorem sequentialSpace_iff : SequentialSpace (OpenExtension X) ↔ SequentialSpace X :=
  ⟨fun _ ↦ sequentialSpace_of_openExtension, fun _ ↦ sequentialSpace⟩

/-- The open extension of a nonempty space is never sequentially discrete: any constant sequence
from `X` converges to the added point. -/
theorem not_sequentiallyDiscreteSpace [Nonempty X] :
    ¬ SequentiallyDiscreteSpace (OpenExtension X) := by
  intro h
  obtain ⟨x⟩ := ‹Nonempty X›
  have hev := h.eventually_eq_of_tendsto (fun _ : ℕ ↦ (x : OpenExtension X)) point
    (tendsto_nhds_point _ _)
  obtain ⟨n, hn⟩ := hev.exists
  exact some_ne_point x hn

/-- An open extension has a σ-locally finite base iff the base space is second countable. -/
theorem sigmaLocallyFiniteBase_iff :
    SigmaLocallyFiniteBase (OpenExtension X) ↔ SecondCountableTopology X := by
  constructor
  · intro h
    obtain ⟨B, hB, hBf⟩ := h.exists_basis
    have hfin : ∀ n, {b : B n | (b : Set (OpenExtension X)).Nonempty}.Finite := by
      intro n
      obtain ⟨t, ht, hft⟩ := hBf n point
      have htu : t = univ := mem_nhds_point.1 ht
      simpa only [htu, subset_univ, inf_of_le_left] using hft
    have hcnt : (⋃ n, {U ∈ B n | U.Nonempty}).Countable := by
      refine countable_iUnion fun n ↦ ?_
      have hsub : {U ∈ B n | U.Nonempty} =
          Subtype.val '' {b : B n | (b : Set (OpenExtension X)).Nonempty} := by
        ext U
        simp only [mem_ofPred_eq, mem_image, and_comm, Subtype.exists, exists_and_left,
            exists_prop, exists_eq_left]
      rw [hsub]
      exact (hfin n).countable.image _
    have hbasis : IsTopologicalBasis (⋃ n, {U ∈ B n | U.Nonempty}) := by
      refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
      · intro U hU
        obtain ⟨n, hUn, -⟩ := mem_iUnion.1 hU
        exact hB.isOpen (mem_iUnion.2 ⟨n, hUn⟩)
      · intro z U hzU hUo
        obtain ⟨V, hVB, hzV, hVU⟩ := hB.exists_subset_of_mem_open hzU hUo
        obtain ⟨n, hVn⟩ := mem_iUnion.1 hVB
        exact ⟨V, mem_iUnion.2 ⟨n, hVn, ⟨z, hzV⟩⟩, hzV, hVU⟩
    have : SecondCountableTopology (OpenExtension X) :=
      hbasis.secondCountableTopology hcnt
    exact secondCountableTopology_iff.1 this
  · intro _
    have : SecondCountableTopology (OpenExtension X) := secondCountableTopology_iff.2 ‹_›
    exact inferInstance

end OpenExtension

/-! ### Closed extension transfers -/

namespace ClosedExtension

/-- A closed extension is anticompact iff the base space is. -/
theorem anticompactSpace_iff :
    AnticompactSpace (ClosedExtension X) ↔ AnticompactSpace X := by
  constructor
  · intro h
    refine ⟨fun s hs ↦ ?_⟩
    have hfin : (some '' s : Set (ClosedExtension X)).Finite :=
      h.finite_of_isCompact _ (hs.image continuous_some)
    exact hfin.of_finite_image some_injective.injOn
  · intro h
    refine ⟨fun K hK ↦ ?_⟩
    have hK_pre : IsCompact (some ⁻¹' K) := by
      refine isCompact_of_finite_subcover fun {ι} U hUo hU ↦ ?_
      by_cases hι : IsEmpty ι
      · refine ⟨∅, ?_⟩
        intro x hx
        have := hU hx
        simp only [iUnion_of_empty, mem_empty_iff_false] at this
      · rw [not_isEmpty_iff] at hι
        have hcov : K ⊆ ⋃ i, insert point (some '' U i) := by
          intro z hz
          cases z with
          | point =>
            obtain ⟨i₀⟩ := hι
            exact mem_iUnion.2 ⟨i₀, mem_insert _ _⟩
          | coe x =>
            obtain ⟨i, hi⟩ := mem_iUnion.1 (hU hz)
            exact mem_iUnion.2 ⟨i, mem_insert_of_mem _ ⟨x, hi, rfl⟩⟩
        obtain ⟨t, ht⟩ := hK.elim_finite_subcover (fun i ↦ insert point (some '' U i))
          (fun i ↦ isOpen_insert_point_image (hUo i)) hcov
        refine ⟨t, fun x hx ↦ ?_⟩
        have hmem := ht hx
        simp only [mem_iUnion, mem_insert_iff, some_ne_point, false_or, mem_image,
          some_inj, exists_eq_right] at hmem ⊢
        exact hmem
    have hfin : (some ⁻¹' K).Finite := h.finite_of_isCompact _ hK_pre
    have hsub : K ⊆ insert point (some '' (some ⁻¹' K)) := by
      intro z hz
      cases z with
      | point => exact mem_insert _ _
      | coe x => exact mem_insert_of_mem _ ⟨x, hz, rfl⟩
    exact ((hfin.image some).insert point).subset hsub

/-- The closed extension of a nonempty space is never sequentially discrete: the constant sequence
at the added point converges to every point of `X`. -/
theorem not_sequentiallyDiscreteSpace [Nonempty X] :
    ¬ SequentiallyDiscreteSpace (ClosedExtension X) := by
  intro h
  obtain ⟨x⟩ := ‹Nonempty X›
  have htend : Tendsto (fun _ : ℕ ↦ (point : ClosedExtension X))
      atTop (𝓝 (x : ClosedExtension X)) := by
    rw [tendsto_nhds]
    intro U hUo hxU
    exact Eventually.of_forall fun _ ↦ point_mem_of_isOpen hUo ⟨x, hxU⟩
  have hev := h.eventually_eq_of_tendsto (fun _ : ℕ ↦ point) x htend
  obtain ⟨n, hn⟩ := hev.exists
  exact point_ne_some x hn

/-- A closed extension has a σ-locally finite base iff the base space is second countable. -/
theorem sigmaLocallyFiniteBase_iff :
    SigmaLocallyFiniteBase (ClosedExtension X) ↔ SecondCountableTopology X := by
  constructor
  · intro h
    obtain ⟨B, hB, hBf⟩ := h.exists_basis
    have hfin : ∀ n, {b : B n | (b : Set (ClosedExtension X)).Nonempty}.Finite := by
      intro n
      obtain ⟨t, ht, hft⟩ := hBf n point
      have hpt : point ∈ t := mem_of_mem_nhds ht
      refine hft.subset fun b hb ↦ ?_
      have hbo : IsOpen (b : Set (ClosedExtension X)) :=
        hB.isOpen (mem_iUnion.2 ⟨n, b.property⟩)
      exact ⟨point, point_mem_of_isOpen hbo hb, hpt⟩
    have hcnt : (⋃ n, {U ∈ B n | U.Nonempty}).Countable := by
      refine countable_iUnion fun n ↦ ?_
      have hsub : {U ∈ B n | U.Nonempty} =
          Subtype.val '' {b : B n | (b : Set (ClosedExtension X)).Nonempty} := by
        ext U
        simp only [mem_ofPred_eq, mem_image, and_comm, Subtype.exists, exists_and_left,
            exists_prop, exists_eq_left]
      rw [hsub]
      exact (hfin n).countable.image _
    have hbasis : IsTopologicalBasis (⋃ n, {U ∈ B n | U.Nonempty}) := by
      refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
      · intro U hU
        obtain ⟨n, hUn, -⟩ := mem_iUnion.1 hU
        exact hB.isOpen (mem_iUnion.2 ⟨n, hUn⟩)
      · intro z U hzU hUo
        obtain ⟨V, hVB, hzV, hVU⟩ := hB.exists_subset_of_mem_open hzU hUo
        obtain ⟨n, hVn⟩ := mem_iUnion.1 hVB
        exact ⟨V, mem_iUnion.2 ⟨n, hVn, ⟨z, hzV⟩⟩, hzV, hVU⟩
    have : SecondCountableTopology (ClosedExtension X) :=
      hbasis.secondCountableTopology hcnt
    exact secondCountableTopology_iff.1 this
  · intro _
    have : SecondCountableTopology (ClosedExtension X) := secondCountableTopology_iff.2 ‹_›
    exact inferInstance

/-- A closed extension is metacompact iff the base space is compact. -/
theorem metacompactSpace_iff :
    MetacompactSpace (ClosedExtension X) ↔ CompactSpace X := by
  constructor
  · intro _
    have : CompactSpace (ClosedExtension X) := compactSpace_of_metacompact
    exact compactSpace_iff.1 this
  · intro _
    have : CompactSpace (ClosedExtension X) := compactSpace_iff.2 ‹_›
    exact inferInstance

/-- A closed extension is paracompact iff the base space is compact. -/
theorem paracompactSpace_iff :
    ParacompactSpace (ClosedExtension X) ↔ CompactSpace X := by
  constructor
  · intro _
    exact metacompactSpace_iff.1 inferInstance
  · intro _
    have : CompactSpace (ClosedExtension X) := compactSpace_iff.2 ‹_›
    exact inferInstance

private theorem finite_subcover_of_countablyCompact [CountablyCompactSpace (ClosedExtension X)]
    (U : Set (Set (ClosedExtension X))) (hUc : U.Countable) (hUo : ∀ u ∈ U, IsOpen u)
    (hU : ⋃₀ U = univ) : ∃ V ⊆ U, V.Finite ∧ ⋃₀ V = univ := by
  have hUne : U.Nonempty := by
    by_contra h
    rw [not_nonempty_iff_eq_empty] at h
    have : (point : ClosedExtension X) ∈ ⋃₀ U := hU ▸ mem_univ _
    simp only [h, sUnion_empty, mem_empty_iff_false] at this
  obtain ⟨f, hf⟩ := hUc.exists_eq_range hUne
  have hfo : ∀ n, IsOpen (f n) := fun n ↦ hUo (f n) (hf ▸ mem_range_self n)
  have hfcov : (univ : Set (ClosedExtension X)) ⊆ ⋃ n, f n := by
    rw [← sUnion_range, ← hf, hU]
  obtain ⟨I, hIf, hIcov⟩ := (isCountablyCompact_iff_countable_open_cover'.1
    CountablyCompactSpace.isCountablyCompact_univ) f hfo hfcov
  refine ⟨f '' I, ?_, hIf.image f, eq_univ_of_univ_subset ?_⟩
  · rintro _ ⟨n, _, rfl⟩
    exact hf ▸ mem_range_self n
  · intro z hz
    obtain ⟨n, hn, hzn⟩ := mem_iUnion₂.1 (hIcov hz)
    exact mem_sUnion.2 ⟨f n, mem_image_of_mem f hn, hzn⟩

/-- A closed extension is countably metacompact iff the base space is countably compact. -/
theorem countablyMetacompactSpace_iff :
    CountablyMetacompactSpace (ClosedExtension X) ↔ CountablyCompactSpace X := by
  constructor
  · intro _
    have : CountablyCompactSpace (ClosedExtension X) :=
      countablyCompactSpace_of_countablyMetacompact_of_dense_point point
        (fun _ ho hn ↦ point_mem_of_isOpen ho hn)
    exact countablyCompactSpace_iff.1 this
  · intro _
    have : CountablyCompactSpace (ClosedExtension X) := countablyCompactSpace_iff.2 ‹_›
    refine ⟨fun U hUc hUo hU ↦ ?_⟩
    obtain ⟨V, hVU, hVf, hVcov⟩ := finite_subcover_of_countablyCompact U hUc hUo hU
    have : Finite V := hVf.to_subtype
    refine ⟨V, fun v hv ↦ hUo v (hVU hv), hVcov,
      fun _ ↦ Set.toFinite _, fun v hv ↦ ⟨v, hVU hv, subset_rfl⟩⟩

/-- A closed extension is countably paracompact iff the base space is countably compact. -/
theorem countablyParacompactSpace_iff :
    CountablyParacompactSpace (ClosedExtension X) ↔ CountablyCompactSpace X := by
  constructor
  · intro _
    exact countablyMetacompactSpace_iff.1 inferInstance
  · intro _
    have : CountablyCompactSpace (ClosedExtension X) := countablyCompactSpace_iff.2 ‹_›
    refine ⟨fun U hUc hUo hU ↦ ?_⟩
    obtain ⟨V, hVU, hVf, hVcov⟩ := finite_subcover_of_countablyCompact U hUc hUo hU
    have : Finite V := hVf.to_subtype
    refine ⟨V, fun v hv ↦ hUo v (hVU hv), hVcov,
      locallyFinite_of_finite _, fun v hv ↦ ⟨v, hVU hv, subset_rfl⟩⟩

/-- If the closed extension of `X` has countable tightness, then so does `X`. -/
theorem countablyTightSpace_of_closedExtension [CountablyTightSpace (ClosedExtension X)] :
    CountablyTightSpace X where
  out A x hx := by
    have hcl : (x : ClosedExtension X) ∈ closure (some '' A) :=
      image_closure_subset_closure_image continuous_some ⟨x, hx, rfl⟩
    obtain ⟨C, hCA, hCc, hxC⟩ := CountablyTightSpace.out (some '' A) (x : ClosedExtension X) hcl
    refine ⟨some ⁻¹' C, ?_, hCc.preimage some_injective, ?_⟩
    · intro a ha
      rcases hCA ha with ⟨a', ha', heq⟩
      exact some_injective heq ▸ ha'
    · rw [mem_closure_iff]
      intro U hU hxU
      obtain ⟨y, hyU, hyC⟩ := mem_closure_iff.1 hxC (insert point (some '' U))
        (isOpen_insert_point_image hU) (mem_insert_of_mem _ ⟨x, hxU, rfl⟩)
      rcases hCA hyC with ⟨a', _, rfl⟩
      rcases hyU with hpt | ⟨x', hx'U, heq⟩
      · exact (some_ne_point a' hpt).elim
      · exact ⟨x', hx'U, some_injective heq ▸ hyC⟩

/-- If the closed extension of `X` is Fréchet–Urysohn, then so is `X`. -/
theorem frechetUrysohnSpace_of_closedExtension [FrechetUrysohnSpace (ClosedExtension X)] :
    FrechetUrysohnSpace X where
  closure_subset_seqClosure A x hx := by
    have hcl : (x : ClosedExtension X) ∈ closure (some '' A) :=
      image_closure_subset_closure_image continuous_some ⟨x, hx, rfl⟩
    obtain ⟨u, huA, hux⟩ := FrechetUrysohnSpace.closure_subset_seqClosure (some '' A) hcl
    have hv : ∀ n, ∃ a ∈ A, some a = u n := fun n ↦ huA n
    choose v hvA hveq using hv
    refine ⟨v, hvA, ?_⟩
    rw [isEmbedding_some.tendsto_nhds_iff]
    have : some ∘ v = u := funext hveq
    rwa [this]

/-- If the closed extension of `X` has a countable dispersion set, then so does `X`. -/
theorem hasCountableDispersionSet_of_closedExtension
    [HasCountableDispersionSet (ClosedExtension X)] :
    HasCountableDispersionSet X where
  exists_set := by
    obtain ⟨D, hDc, hDtd⟩ := HasCountableDispersionSet.exists_set (X := ClosedExtension X)
    refine ⟨some ⁻¹' D, hDc.preimage some_injective, ?_⟩
    intro s hs hsp
    have himg_sub : some '' s ⊆ Dᶜ := by
      rintro _ ⟨x, hx, rfl⟩
      exact hs hx
    have hsub : (some '' s).Subsingleton :=
      hDtd (some '' s) himg_sub (hsp.image _ continuous_some.continuousOn)
    intro x hx y hy
    exact some_injective (hsub ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩)

/-- If the closed extension of `X` is limit-point compact, then so is `X`. -/
theorem limitPointCompact_of_closedExtension
    (h : ∀ s : Set (ClosedExtension X), s.Infinite → ∃ z, AccPt z (𝓟 s)) :
    ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  intro s hs
  obtain ⟨z, hz⟩ := h (some '' s) (hs.image some_injective.injOn)
  cases z with
  | point =>
    rw [accPt_iff_nhds] at hz
    obtain ⟨y, hy, _⟩ := hz {point} (isOpen_singleton_point.mem_nhds rfl)
    rcases hy.2 with ⟨x, _, rfl⟩
    exact (some_ne_point x hy.1).elim
  | coe x =>
    refine ⟨x, accPt_iff_nhds.2 fun U hU ↦ ?_⟩
    rw [accPt_iff_nhds] at hz
    have hU' : insert point (some '' U) ∈ 𝓝 (x : ClosedExtension X) :=
      mem_nhds_some.2 ⟨by simpa using hU, mem_insert _ _⟩
    obtain ⟨y, ⟨hyU, hys⟩, hne⟩ := hz _ hU'
    rcases hys with ⟨a, has, rfl⟩
    rcases hyU with hpt | ⟨b, hbU, heq⟩
    · exact (some_ne_point a hpt).elim
    · exact ⟨a, ⟨some_injective heq ▸ hbU, has⟩, fun hax ↦ hne (congrArg some hax)⟩

/-- If the closed extension of `X` is sequential, then so is `X`. -/
theorem sequentialSpace_of_closedExtension [SequentialSpace (ClosedExtension X)] :
    SequentialSpace X where
  isClosed_of_seq F hF := by
    have hS : IsSeqClosed (some '' F : Set (ClosedExtension X)) := by
      intro u z hu huz
      cases z with
      | point =>
        have hev : ∀ᶠ n in atTop, u n ∈ ({point} : Set (ClosedExtension X)) :=
          huz.eventually (isOpen_singleton_point.mem_nhds rfl)
        obtain ⟨n, hn⟩ := hev.exists
        rcases hu n with ⟨x, _, hxu⟩
        exact (some_ne_point x (hxu.trans hn)).elim
      | coe x =>
        have hv : ∀ n, ∃ y ∈ F, some y = u n := fun n ↦ hu n
        choose v hvF hveq using hv
        have hvx : Tendsto v atTop (𝓝 x) := by
          rw [isEmbedding_some.tendsto_nhds_iff]
          have : some ∘ v = u := funext hveq
          rwa [this]
        exact ⟨x, hF hvF hvx, rfl⟩
    have hcl : IsClosed (some '' F : Set (ClosedExtension X)) :=
      SequentialSpace.isClosed_of_seq _ hS
    have hpre : some ⁻¹' (some '' F : Set (ClosedExtension X)) = F := preimage_some_image_some F
    rw [← hpre]
    exact hcl.preimage continuous_some

end ClosedExtension

/-! ### Counterexample lemmas -/

/-- Any subset of an open extension containing the added point is preconnected. -/
theorem OpenExtension.isPreconnected_of_point_mem {s : Set (OpenExtension X)}
    (hp : point ∈ s) : IsPreconnected s := by
  intro u v hu hv hsub ⟨a, has, hau⟩ ⟨b, hbs, hbv⟩
  rcases hsub hp with hpu | hpv
  · rw [eq_univ_of_isOpen_of_point_mem hu hpu]
    exact ⟨b, hbs, mem_univ b, hbv⟩
  · rw [eq_univ_of_isOpen_of_point_mem hv hpv]
    exact ⟨a, has, hau, mem_univ a⟩

/-- Any subset of a closed extension containing the added point is preconnected. -/
theorem ClosedExtension.isPreconnected_of_point_mem {s : Set (ClosedExtension X)}
    (hp : point ∈ s) : IsPreconnected s := by
  intro u v hu hv _ ⟨a, has, hau⟩ ⟨b, hbs, hbv⟩
  exact ⟨point, hp, point_mem_of_isOpen hu ⟨a, hau⟩, point_mem_of_isOpen hv ⟨b, hbv⟩⟩

private theorem isPreconnected_indiscrete (s : Set (WithTopology (Fin 3) ⊤)) :
    IsPreconnected s :=
  isPreconnected_iff_preconnectedSpace.mpr inferInstance

/-- The open extension of the three-point indiscrete space is not biconnected. -/
theorem not_biconnectedSpace_openExtension_indiscreteThree :
    ¬ BiconnectedSpace (OpenExtension (WithTopology (Fin 3) ⊤)) := by
  intro h
  let p0 : WithTopology (Fin 3) ⊤ := (WithTopology.equiv (Fin 3) ⊤).symm 0
  let p1 : WithTopology (Fin 3) ⊤ := (WithTopology.equiv (Fin 3) ⊤).symm 1
  let p2 : WithTopology (Fin 3) ⊤ := (WithTopology.equiv (Fin 3) ⊤).symm 2
  let s : Set (OpenExtension (WithTopology (Fin 3) ⊤)) :=
    {OpenExtension.some p0, OpenExtension.some p1}
  let t : Set (OpenExtension (WithTopology (Fin 3) ⊤)) :=
    {OpenExtension.some p2, OpenExtension.point}
  have hs : IsPreconnected s := by
    have : s = OpenExtension.some '' ({p0, p1} : Set (WithTopology (Fin 3) ⊤)) := by
      ext z; simp only [mem_insert_iff, mem_singleton_iff, image_insert_eq, image_singleton, s]
    rw [this]
    exact (isPreconnected_indiscrete _).image _ OpenExtension.continuous_some.continuousOn
  have ht : IsPreconnected t := OpenExtension.isPreconnected_of_point_mem (by simp [t])
  have hdisj : Disjoint s t := by
    rw [Set.disjoint_left]
    intro z hzs hzt
    rcases hzs with rfl | rfl <;> rcases hzt with h1 | h2
    · exact (by decide : (0 : Fin 3) ≠ 2)
        ((WithTopology.equiv (Fin 3) ⊤).symm.injective (OpenExtension.some_injective h1))
    · exact OpenExtension.some_ne_point _ h2
    · exact (by decide : (1 : Fin 3) ≠ 2)
        ((WithTopology.equiv (Fin 3) ⊤).symm.injective (OpenExtension.some_injective h1))
    · exact OpenExtension.some_ne_point _ h2
  have hunion : s ∪ t = univ := by
    ext z
    simp only [mem_union, mem_univ, iff_true, s, t, mem_insert_iff, mem_singleton_iff]
    cases z with
    | point => right; right; rfl
    | coe x =>
      have hx : (WithTopology.equiv (Fin 3) ⊤) x = 0 ∨ (WithTopology.equiv (Fin 3) ⊤) x = 1 ∨
          (WithTopology.equiv (Fin 3) ⊤) x = 2 := by
        generalize (WithTopology.equiv (Fin 3) ⊤) x = k
        fin_cases k <;> simp
      rcases hx with h0 | h1 | h2
      · left; left
        exact congrArg OpenExtension.some
          ((WithTopology.equiv (Fin 3) ⊤).injective (by simpa [p0] using h0))
      · left; right
        exact congrArg OpenExtension.some
          ((WithTopology.equiv (Fin 3) ⊤).injective (by simpa [p1] using h1))
      · right; left
        exact congrArg OpenExtension.some
          ((WithTopology.equiv (Fin 3) ⊤).injective (by simpa [p2] using h2))
  rcases h.partition_subsingleton s t hs ht hdisj hunion with hs1 | ht1
  · have := hs1 (by simp [s] : OpenExtension.some p0 ∈ s)
      (by simp [s] : OpenExtension.some p1 ∈ s)
    exact (by decide : (0 : Fin 3) ≠ 1)
      ((WithTopology.equiv (Fin 3) ⊤).symm.injective (OpenExtension.some_injective this))
  · have := ht1 (by simp [t] : OpenExtension.some p2 ∈ t)
      (by simp [t] : OpenExtension.point ∈ t)
    exact OpenExtension.some_ne_point _ this

/-- The closed extension of the three-point indiscrete space is not biconnected. -/
theorem not_biconnectedSpace_closedExtension_indiscreteThree :
    ¬ BiconnectedSpace (ClosedExtension (WithTopology (Fin 3) ⊤)) := by
  intro h
  let p0 : WithTopology (Fin 3) ⊤ := (WithTopology.equiv (Fin 3) ⊤).symm 0
  let p1 : WithTopology (Fin 3) ⊤ := (WithTopology.equiv (Fin 3) ⊤).symm 1
  let p2 : WithTopology (Fin 3) ⊤ := (WithTopology.equiv (Fin 3) ⊤).symm 2
  let s : Set (ClosedExtension (WithTopology (Fin 3) ⊤)) :=
    {ClosedExtension.some p0, ClosedExtension.some p1}
  let t : Set (ClosedExtension (WithTopology (Fin 3) ⊤)) :=
    {ClosedExtension.some p2, ClosedExtension.point}
  have hs : IsPreconnected s := by
    have : s = ClosedExtension.some '' ({p0, p1} : Set (WithTopology (Fin 3) ⊤)) := by
      ext z; simp only [mem_insert_iff, mem_singleton_iff, image_insert_eq, image_singleton, s]
    rw [this]
    exact (isPreconnected_indiscrete _).image _ ClosedExtension.continuous_some.continuousOn
  have ht : IsPreconnected t := ClosedExtension.isPreconnected_of_point_mem (by simp [t])
  have hdisj : Disjoint s t := by
    rw [Set.disjoint_left]
    intro z hzs hzt
    rcases hzs with rfl | rfl <;> rcases hzt with h1 | h2
    · exact (by decide : (0 : Fin 3) ≠ 2)
        ((WithTopology.equiv (Fin 3) ⊤).symm.injective (ClosedExtension.some_injective h1))
    · exact ClosedExtension.some_ne_point _ h2
    · exact (by decide : (1 : Fin 3) ≠ 2)
        ((WithTopology.equiv (Fin 3) ⊤).symm.injective (ClosedExtension.some_injective h1))
    · exact ClosedExtension.some_ne_point _ h2
  have hunion : s ∪ t = univ := by
    ext z
    simp only [mem_union, mem_univ, iff_true, s, t, mem_insert_iff, mem_singleton_iff]
    cases z with
    | point => right; right; rfl
    | coe x =>
      have hx : (WithTopology.equiv (Fin 3) ⊤) x = 0 ∨ (WithTopology.equiv (Fin 3) ⊤) x = 1 ∨
          (WithTopology.equiv (Fin 3) ⊤) x = 2 := by
        generalize (WithTopology.equiv (Fin 3) ⊤) x = k
        fin_cases k <;> simp
      rcases hx with h0 | h1 | h2
      · left; left
        exact congrArg ClosedExtension.some
          ((WithTopology.equiv (Fin 3) ⊤).injective (by simpa [p0] using h0))
      · left; right
        exact congrArg ClosedExtension.some
          ((WithTopology.equiv (Fin 3) ⊤).injective (by simpa [p1] using h1))
      · right; left
        exact congrArg ClosedExtension.some
          ((WithTopology.equiv (Fin 3) ⊤).injective (by simpa [p2] using h2))
  rcases h.partition_subsingleton s t hs ht hdisj hunion with hs1 | ht1
  · have := hs1 (by simp [s] : ClosedExtension.some p0 ∈ s)
      (by simp [s] : ClosedExtension.some p1 ∈ s)
    exact (by decide : (0 : Fin 3) ≠ 1)
      ((WithTopology.equiv (Fin 3) ⊤).symm.injective (ClosedExtension.some_injective this))
  · have := ht1 (by simp [t] : ClosedExtension.some p2 ∈ t)
      (by simp [t] : ClosedExtension.point ∈ t)
    exact ClosedExtension.some_ne_point _ this

private noncomputable def crossArc (c1 c2 : ℝ → ℝ ⊕ ℝ)
    (hc1 : Continuous c1) (hc2 : Continuous c2)
    (hi1 : Function.Injective c1) (hi2 : Function.Injective c2)
    (hdisj : ∀ a b, c1 a ≠ c2 b) (rx ry : ℝ) :
    { p : Path (OpenExtension.some (c1 rx)) (OpenExtension.some (c2 ry)) //
      Function.Injective p } := by
  classical
  let half : ℝ := (1 : ℝ) / 2
  let f : unitInterval → OpenExtension (ℝ ⊕ ℝ) := fun t ↦
    if (t : ℝ) < half then OpenExtension.some (c1 (rx + (t : ℝ)))
    else if (t : ℝ) = half then OpenExtension.point
    else OpenExtension.some (c2 (ry + (1 - (t : ℝ))))
  have hf_cont : Continuous f := by
    rw [continuous_def]
    intro U hU
    by_cases hp : OpenExtension.point ∈ U
    · rw [OpenExtension.eq_univ_of_isOpen_of_point_mem hU hp]
      simp only [preimage_univ, isOpen_univ]
    · have heq : f ⁻¹' U =
          ({t : unitInterval | (t : ℝ) < half} ∩
            (fun t : unitInterval ↦ OpenExtension.some (c1 (rx + (t : ℝ)))) ⁻¹' U) ∪
          ({t : unitInterval | half < (t : ℝ)} ∩
            (fun t : unitInterval ↦ OpenExtension.some (c2 (ry + (1 - (t : ℝ))))) ⁻¹' U) := by
        ext t
        rcases lt_trichotomy (t : ℝ) half with hlt | heq' | hgt
        · have hne : ¬ half < (t : ℝ) := not_lt_of_gt hlt
          simp only [mem_preimage, hlt, ↓reduceIte, mem_union, mem_inter_iff, mem_ofPred_eq,
              true_and, hne, false_and, or_false, f]
        · simp only [mem_preimage, heq', lt_self_iff_false, ↓reduceIte, hp, mem_union,
            mem_inter_iff, mem_ofPred_eq, false_and, or_self, f]
        · have h1 : ¬ (t : ℝ) < half := not_lt_of_gt hgt
          have h2 : (t : ℝ) ≠ half := ne_of_gt hgt
          simp only [mem_preimage, h1, ↓reduceIte, h2, mem_union, mem_inter_iff, mem_ofPred_eq,
              false_and, hgt, true_and, false_or, f]
      rw [heq]
      have h1 : IsOpen {t : unitInterval | (t : ℝ) < half} :=
        isOpen_lt continuous_subtypeVal continuous_const
      have h2 : IsOpen {t : unitInterval | half < (t : ℝ)} :=
        isOpen_lt continuous_const continuous_subtypeVal
      have h3 : Continuous (fun t : unitInterval ↦ OpenExtension.some (c1 (rx + (t : ℝ)))) :=
        OpenExtension.continuous_some.comp (hc1.comp (continuous_const.add continuous_subtypeVal))
      have h4 : Continuous (fun t : unitInterval ↦ OpenExtension.some (c2 (ry + (1 - (t : ℝ))))) :=
        OpenExtension.continuous_some.comp
          (hc2.comp (continuous_const.add (continuous_const.sub continuous_subtypeVal)))
      exact (h1.inter (hU.preimage h3)).union (h2.inter (hU.preimage h4))
  have hf_inj : Function.Injective f := by
    intro s t h
    rcases lt_trichotomy (s : ℝ) half with hs1 | hs2 | hs3 <;>
      rcases lt_trichotomy (t : ℝ) half with ht1 | ht2 | ht3
    · simp only [f, hs1, ht1, ↓reduceIte] at h
      have := hi1 (OpenExtension.some_injective h)
      exact Subtype.ext (by linarith)
    · simp only [hs1, ↓reduceIte, ht2, lt_self_iff_false, OpenExtension.some_ne_point, f] at h
    · have ht1' : ¬ (t : ℝ) < half := not_lt_of_gt ht3
      have ht2' : (t : ℝ) ≠ half := ne_of_gt ht3
      simp only [f, hs1, ht1', ht2', ↓reduceIte] at h
      exact (hdisj _ _ (OpenExtension.some_injective h)).elim
    · simp only [hs2, lt_self_iff_false, ↓reduceIte, ht1, OpenExtension.point_ne_some, f] at h
    · exact Subtype.ext (hs2.trans ht2.symm)
    · have ht1' : ¬ (t : ℝ) < half := not_lt_of_gt ht3
      have ht2' : (t : ℝ) ≠ half := ne_of_gt ht3
      simp only [hs2, lt_self_iff_false, ↓reduceIte, ht1', ht2', OpenExtension.point_ne_some,
          f] at h
    · have hs1' : ¬ (s : ℝ) < half := not_lt_of_gt hs3
      have hs2' : (s : ℝ) ≠ half := ne_of_gt hs3
      simp only [f, hs1', hs2', ht1, ↓reduceIte] at h
      exact (hdisj _ _ (OpenExtension.some_injective h).symm).elim
    · have hs1' : ¬ (s : ℝ) < half := not_lt_of_gt hs3
      have hs2' : (s : ℝ) ≠ half := ne_of_gt hs3
      simp only [hs1', ↓reduceIte, hs2', ht2, lt_self_iff_false, OpenExtension.some_ne_point,
          f] at h
    · have hs1' : ¬ (s : ℝ) < half := not_lt_of_gt hs3
      have hs2' : (s : ℝ) ≠ half := ne_of_gt hs3
      have ht1' : ¬ (t : ℝ) < half := not_lt_of_gt ht3
      have ht2' : (t : ℝ) ≠ half := ne_of_gt ht3
      simp only [f, hs1', hs2', ht1', ht2', ↓reduceIte] at h
      have := hi2 (OpenExtension.some_injective h)
      exact Subtype.ext (by linarith)
  refine ⟨⟨⟨f, hf_cont⟩, ?_, ?_⟩, hf_inj⟩
  · simp only [one_div, Icc.coe_zero, inv_pos, Nat.ofNat_pos, ↓reduceIte, add_zero, f, half]
  · simp only [one_div, Icc.coe_one, one_eq_inv, OfNat.ofNat_ne_one, ↓reduceIte, sub_self,
      add_zero, ite_eq_right_iff, OpenExtension.some_inj, f, half]
    norm_num

/-- The open extension of `ℝ ⊕ ℝ` (the punctured open interval) is injectively path connected. -/
theorem injectivelyPathConnectedSpace_openExtension_realSum :
    InjectivelyPathConnectedSpace (OpenExtension (ℝ ⊕ ℝ)) := by
  classical
  have hreal_arc : ∀ x y : ℝ, x ≠ y → ∃ p : Path x y, Function.Injective p := by
    intro x y hxy
    refine ⟨⟨⟨fun t : unitInterval ↦ (1 - (t : ℝ)) * x + (t : ℝ) * y, by fun_prop⟩,
      by simp, by simp⟩, ?_⟩
    intro s t h
    change (1 - (s : ℝ)) * x + (s : ℝ) * y = (1 - (t : ℝ)) * x + (t : ℝ) * y at h
    have h' : ((s : ℝ) - (t : ℝ)) * (y - x) = 0 := by linarith
    have hyx : y - x ≠ 0 := sub_ne_zero.2 hxy.symm
    have hst : (s : ℝ) = (t : ℝ) := sub_eq_zero.1 ((mul_eq_zero.1 h').resolve_right hyx)
    exact Subtype.ext hst
  have hto_point : ∀ x : ℝ ⊕ ℝ, ∃ p : Path (OpenExtension.some x) OpenExtension.point,
      Function.Injective p := by
    intro x
    let g : unitInterval → ℝ ⊕ ℝ :=
      match x with
      | Sum.inl r => fun t ↦ Sum.inl (r + (t : ℝ))
      | Sum.inr r => fun t ↦ Sum.inr (r + (t : ℝ))
    have hg_cont : Continuous g := by
      cases x <;> dsimp [g] <;> fun_prop
    have hg_inj : Function.Injective g := by
      cases x with
      | inl r =>
        intro s t h
        have := Sum.inl.inj h
        exact Subtype.ext (by linarith)
      | inr r =>
        intro s t h
        have := Sum.inr.inj h
        exact Subtype.ext (by linarith)
    let f : unitInterval → OpenExtension (ℝ ⊕ ℝ) :=
      fun t ↦ if t = 1 then OpenExtension.point else OpenExtension.some (g t)
    have hf_cont : Continuous f := by
      rw [continuous_def]
      intro U hU
      by_cases hp : OpenExtension.point ∈ U
      · rw [OpenExtension.eq_univ_of_isOpen_of_point_mem hU hp]
        simp only [preimage_univ, isOpen_univ]
      · have heq : f ⁻¹' U = ({1} : Set unitInterval)ᶜ ∩ (OpenExtension.some ∘ g) ⁻¹' U := by
          ext t
          by_cases ht : t = 1 <;> simp [f, ht, hp]
        rw [heq]
        exact isClosed_singleton.isOpen_compl.inter
          (hU.preimage (OpenExtension.continuous_some.comp hg_cont))
    have hf_inj : Function.Injective f := by
      intro s t h
      by_cases hs : s = 1 <;> by_cases ht : t = 1
      · exact hs.trans ht.symm
      · simp only [hs, ↓reduceIte, ht, OpenExtension.point_ne_some, f] at h
      · simp only [hs, ↓reduceIte, ht, OpenExtension.some_ne_point, f] at h
      · simp only [f, hs, ht, ↓reduceIte] at h
        exact hg_inj (OpenExtension.some_injective h)
    refine ⟨⟨⟨f, hf_cont⟩, ?_, ?_⟩, hf_inj⟩
    · have h01 : (0 : unitInterval) ≠ 1 := by simp only [ne_eq, zero_ne_one, not_false_eq_true]
      cases x <;> simp [f, g, h01]
    · simp only [↓reduceIte, f]
  refine ⟨fun a b hab ↦ ?_⟩
  cases a with
  | point =>
    cases b with
    | point => exact (hab rfl).elim
    | coe y =>
      obtain ⟨p, hp⟩ := hto_point y
      exact ⟨p.symm, hp.comp unitInterval.symm_bijective.injective⟩
  | coe x =>
    cases b with
    | point => exact hto_point x
    | coe y =>
      cases x with
      | inl rx =>
        cases y with
        | inl ry =>
          have hne : rx ≠ ry := fun h ↦ hab (by rw [h])
          obtain ⟨p, hp⟩ := hreal_arc rx ry hne
          exact ⟨p.map (OpenExtension.continuous_some.comp continuous_inl),
            (OpenExtension.some_injective.comp Sum.inl_injective).comp hp⟩
        | inr ry =>
          obtain ⟨p, hp⟩ := crossArc Sum.inl Sum.inr continuous_inl continuous_inr
            Sum.inl_injective Sum.inr_injective (fun _ _ ↦ Sum.inl_ne_inr) rx ry
          exact ⟨p, hp⟩
      | inr rx =>
        cases y with
        | inl ry =>
          obtain ⟨p, hp⟩ := crossArc Sum.inr Sum.inl continuous_inr continuous_inl
            Sum.inr_injective Sum.inl_injective (fun _ _ ↦ Sum.inr_ne_inl) rx ry
          exact ⟨p, hp⟩
        | inr ry =>
          have hne : rx ≠ ry := fun h ↦ hab (by rw [h])
          obtain ⟨p, hp⟩ := hreal_arc rx ry hne
          exact ⟨p.map (OpenExtension.continuous_some.comp continuous_inr),
            (OpenExtension.some_injective.comp Sum.inr_injective).comp hp⟩

end TopologyByExample
