/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Topology.Sequences
import TopologyByExample.Theorems.LeafBundle027
import TopologyByExample.Theorems.TinyBundle012

/-!
# Coarsening a space along a closed subset

Let `K` be a closed subset of a first countable Hausdorff space `Z`. A set is open in the coarser
topology if it is open in `Z` and, unless it is disjoint from `K`, contains all points of `K`
outside of a compact set.

Convergence in `Z` can be recovered from the coarser topology if `K` has at least two points: a
sequence converges in `Z` if and only if it converges in the coarser topology and no subsequence has
another limit. So the coarser space is rigid if `Z` is rigid. It is locally arc connected if `Z` is
locally path connected and the complements of compact sets in `K` are path connected. If `K` is not
compact, then the coarser space is neither sober nor well-filtered.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.CompactCoarsening

variable {Z : Type} [TopologicalSpace Z]

/-- The points of `Z`. -/
structure Coarse (K : Set Z) where
  /-- The point of `Z`. -/
  val : Z

variable {K : Set Z}

omit [TopologicalSpace Z] in
theorem mk_injective : Function.Injective (Coarse.mk : Z → Coarse K) :=
  fun _ _ h ↦ congrArg Coarse.val h

variable [hK : Fact (IsClosed K)]

instance : TopologicalSpace (Coarse K) where
  IsOpen U := IsOpen (Coarse.mk ⁻¹' U : Set Z) ∧
    ((K ∩ Coarse.mk ⁻¹' U).Nonempty → IsCompact (K \ Coarse.mk ⁻¹' U))
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ by simp⟩
  isOpen_inter U V hU hV := ⟨hU.1.inter hV.1, fun ⟨x, hx, hxU, hxV⟩ ↦ by
    rw [preimage_inter, sdiff_inter]
    exact (hU.2 ⟨x, hx, hxU⟩).union (hV.2 ⟨x, hx, hxV⟩)⟩
  isOpen_sUnion S hS := by
    have h1 : IsOpen (Coarse.mk ⁻¹' ⋃₀ S : Set Z) := by
      rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1
    refine ⟨h1, fun ⟨x, hx, U, hU, hxU⟩ ↦ ?_⟩
    exact ((hS U hU).2 ⟨x, hx, hxU⟩).of_isClosed_subset (hK.out.sdiff h1)
      (sdiff_subset_sdiff_right (preimage_mono (subset_sUnion_of_mem hU)))

theorem isOpen_iff {U : Set (Coarse K)} : IsOpen U ↔ IsOpen (Coarse.mk ⁻¹' U : Set Z) ∧
    ((K ∩ Coarse.mk ⁻¹' U).Nonempty → IsCompact (K \ Coarse.mk ⁻¹' U)) := Iff.rfl

theorem continuous_mk : Continuous (Coarse.mk : Z → Coarse K) :=
  continuous_def.mpr fun _ hU ↦ hU.1

/-- Closed sets of `Z` that meet `K` in a compact set are closed. -/
theorem isClosed_image {C : Set Z} (hC : IsClosed C) (h : IsCompact (K ∩ C)) :
    IsClosed (Coarse.mk '' C : Set (Coarse K)) := by
  refine isOpen_compl_iff.mp (isOpen_iff.mpr ?_)
  rw [preimage_compl, preimage_image_eq _ mk_injective]
  refine ⟨hC.isOpen_compl, fun _ ↦ ?_⟩
  rwa [sdiff_compl]

/-- Compact sets of `Z` are closed. -/
theorem isClosed_image_of_isCompact [T2Space Z] {C : Set Z} (hC : IsCompact C) :
    IsClosed (Coarse.mk '' C : Set (Coarse K)) :=
  isClosed_image hC.isClosed (hC.inter_left hK.out)

instance [T2Space Z] : T1Space (Coarse K) := ⟨fun x ↦ by
  have h := isClosed_image_of_isCompact (K := K) (isCompact_singleton (x := x.val))
  rwa [image_singleton] at h⟩

/-! ### Convergence -/

/-- A sequence that converges in `Z` has no other limit. -/
theorem limit_unique [T2Space Z] {u : ℕ → Z} {x : Z} (hu : Tendsto u atTop (𝓝 x)) {φ : ℕ → ℕ}
    (hφ : Tendsto φ atTop atTop) {y : Coarse K}
    (hy : Tendsto (fun n ↦ (Coarse.mk (u (φ n)) : Coarse K)) atTop (𝓝 y)) : y = ⟨x⟩ := by
  by_contra hne
  obtain ⟨O, O', hO, -, hxO, hyO', hd⟩ :=
    t2_separation (show x ≠ y.val from fun h ↦ hne (congrArg Coarse.mk h.symm))
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hu.eventually (hO.mem_nhds hxO))
  have h1 : IsCompact (insert x (range fun n ↦ u (n + N))) :=
    ((tendsto_add_atTop_iff_nat N).mpr hu).isCompact_insert_range
  have h2 : y ∉ (Coarse.mk '' insert x (range fun n ↦ u (n + N)) : Set (Coarse K)) := by
    rintro ⟨z, hz, rfl⟩
    refine disjoint_left.mp hd ?_ hyO'
    rcases hz with rfl | ⟨n, rfl⟩
    · exact hxO
    · exact hN _ (Nat.le_add_left _ _)
  obtain ⟨n, hn, hn'⟩ := ((hy.eventually
    ((isClosed_image_of_isCompact (K := K) h1).isOpen_compl.mem_nhds h2)).and
      (hφ.eventually_ge_atTop N)).exists
  refine hn ⟨_, .inr ⟨φ n - N, ?_⟩, rfl⟩
  change u (φ n - N + N) = _
  rw [Nat.sub_add_cancel hn']

/-- A sequence in `K` without cluster points in `Z` converges to all points of `K`. -/
theorem tendsto_of_not_cluster {w : ℕ → Z} (hw : ∀ n, w n ∈ K)
    (hc : ∀ x, ¬ MapClusterPt x atTop w) {y : Z} (hy : y ∈ K) :
    Tendsto (fun n ↦ (Coarse.mk (w n) : Coarse K)) atTop (𝓝 ⟨y⟩) := by
  refine tendsto_nhds.mpr fun U hU hyU ↦ ?_
  have h1 := (isOpen_iff.mp hU).2 ⟨y, hy, hyU⟩
  by_contra h2
  have h3 : ∃ᶠ n in atTop, w n ∈ K \ Coarse.mk ⁻¹' U :=
    (not_eventually.mp h2).mono fun n hn ↦ ⟨hw n, hn⟩
  obtain ⟨x, -, hx⟩ := h1.exists_mapClusterPt_of_frequently h3
  exact hc x hx

theorem isClosed_range_of_not_cluster [T1Space Z] {w : ℕ → Z}
    (hc : ∀ x, ¬ MapClusterPt x atTop w) (N : ℕ) : IsClosed (range fun n ↦ w (n + N)) := by
  have h1 : LocallyFinite fun n ↦ ({w (n + N)} : Set Z) := by
    intro x
    have h2 := hc x
    rw [mapClusterPt_iff_frequently] at h2
    push Not at h2
    obtain ⟨U, hU, h3⟩ := h2
    obtain ⟨M, hM⟩ := eventually_atTop.mp h3
    refine ⟨U, hU, (finite_Iio M).subset fun n ⟨z, hz, hzU⟩ ↦ ?_⟩
    rw [mem_singleton_iff.mp hz] at hzU
    exact not_le.mp fun h ↦ hM (n + N) (h.trans (Nat.le_add_right _ _)) hzU
  have h4 := h1.isClosed_iUnion fun n ↦ isClosed_singleton
  rwa [iUnion_singleton_eq_range] at h4

/-- Convergence in `Z` can be recognized in the coarser topology. -/
theorem tendsto_of_unique [T2Space Z] [FirstCountableTopology Z] (hK2 : K.Nontrivial)
    {v : ℕ → Z} {y : Z} (hv : Tendsto (fun n ↦ (Coarse.mk (v n) : Coarse K)) atTop (𝓝 ⟨y⟩))
    (huniq : ∀ φ : ℕ → ℕ, Tendsto φ atTop atTop → ∀ y' : Coarse K,
      Tendsto (fun n ↦ (Coarse.mk (v (φ n)) : Coarse K)) atTop (𝓝 y') → y' = ⟨y⟩) :
    Tendsto v atTop (𝓝 y) := by
  refine tendsto_nhds.mpr fun W hW hyW ↦ ?_
  by_contra h
  obtain ⟨φ, hφ, hφW⟩ := extraction_of_frequently_atTop (not_eventually.mp h)
  let w := v ∘ φ
  have hw : ∀ x, ¬ MapClusterPt x atTop w := by
    intro x hx
    obtain ⟨ψ, hψ, hx'⟩ := hx.tendsto_subseq
    have h1 := huniq (φ ∘ ψ) (hφ.comp hψ).tendsto_atTop ⟨x⟩ ((continuous_mk.tendsto x).comp hx')
    obtain rfl : x = y := congrArg Coarse.val h1
    obtain ⟨n, hn⟩ := (hx'.eventually (hW.mem_nhds hyW)).exists
    exact hφW _ hn
  by_cases hf : ∃ᶠ n in atTop, w n ∈ K
  · obtain ⟨ψ, hψ, hψK⟩ := extraction_of_frequently_atTop hf
    have h1 (y') (hy' : y' ∈ K) : y' = y := by
      refine congrArg Coarse.val (huniq (φ ∘ ψ) (hφ.comp hψ).tendsto_atTop ⟨y'⟩ ?_)
      exact tendsto_of_not_cluster hψK
        (fun x hx ↦ hw x (hx.of_comp hψ.tendsto_atTop)) hy'
    obtain ⟨a, ha, b, hb, hab⟩ := hK2
    exact hab ((h1 a ha).trans (h1 b hb).symm)
  · obtain ⟨N, hN⟩ := eventually_atTop.mp (not_frequently.mp hf)
    have h1 : IsClosed (Coarse.mk '' range (fun n ↦ w (n + N)) : Set (Coarse K)) := by
      refine isClosed_image (isClosed_range_of_not_cluster hw N) ?_
      convert isCompact_empty
      refine eq_empty_of_forall_notMem ?_
      rintro _ ⟨hx, n, rfl⟩
      exact hN _ (Nat.le_add_left _ _) hx
    have h2 : (⟨y⟩ : Coarse K) ∉ (Coarse.mk '' range (fun n ↦ w (n + N)) : Set (Coarse K)) := by
      rintro ⟨_, ⟨n, rfl⟩, hn⟩
      have h3 : v (φ (n + N)) = y := congrArg Coarse.val hn
      exact hφW (n + N) (h3.symm ▸ hyW)
    obtain ⟨n, hn⟩ := (((tendsto_add_atTop_iff_nat N).mpr (hv.comp hφ.tendsto_atTop)).eventually
      (h1.isOpen_compl.mem_nhds h2)).exists
    exact hn ⟨_, ⟨n, rfl⟩, rfl⟩

/-- The coarser space of a rigid space is rigid. -/
theorem rigidSpace [T2Space Z] [FirstCountableTopology Z] (hK2 : K.Nontrivial)
    (hZ : TopologyByExample.RigidSpace Z) : TopologyByExample.RigidSpace (Coarse K) := by
  have hcont (h : Coarse K ≃ₜ Coarse K) : Continuous fun x : Z ↦ (h ⟨x⟩).val := by
    refine continuous_iff_seqContinuous.mpr fun u x hu ↦ ?_
    refine tendsto_of_unique hK2 ((h.continuous.tendsto _).comp
      ((continuous_mk.tendsto x).comp hu)) fun φ hφ y hy ↦ ?_
    have h1 := limit_unique hu hφ (y := h.symm y)
      (((h.symm.continuous.tendsto y).comp hy).congr fun n ↦ h.symm_apply_apply _)
    exact h.symm_apply_eq.mp h1
  refine ⟨fun h ↦ Homeomorph.ext fun x ↦ ?_⟩
  let e : Z ≃ₜ Z :=
    { toFun := fun x ↦ (h ⟨x⟩).val
      invFun := fun x ↦ (h.symm ⟨x⟩).val
      left_inv := fun x ↦ congrArg Coarse.val (h.symm_apply_apply ⟨x⟩)
      right_inv := fun x ↦ congrArg Coarse.val (h.apply_symm_apply ⟨x⟩)
      continuous_toFun := hcont h
      continuous_invFun := hcont h.symm }
  exact congrArg Coarse.mk (congrArg (fun f : Z ≃ₜ Z ↦ f x.val) (hZ.out e))

/-! ### Arcs -/

/-- Local arc connectedness. -/
theorem locallyArcConnectedSpace [T2Space Z] [LocallyPathConnectedSpace Z]
    (hj : ∀ F ⊆ K, IsCompact F → ∀ x ∈ K \ F, ∀ y ∈ K \ F, JoinedIn (K \ F) x y) :
    LocallyArcConnectedSpace (Coarse K) := by
  refine ⟨fun x U hU hxU ↦ ?_⟩
  obtain ⟨V, hVo, hV, hxV, hVU⟩ : ∃ V : Set Z, IsOpen (Coarse.val ⁻¹' V : Set (Coarse K)) ∧
      IsPathConnected V ∧ x.val ∈ V ∧ V ⊆ Coarse.mk ⁻¹' U := by
    by_cases hxK : x.val ∈ K
    · refine ⟨pathComponentIn (Coarse.mk ⁻¹' U) x.val, ⟨hU.1.pathComponentIn _, fun _ ↦ ?_⟩,
        isPathConnected_pathComponentIn hxU, mem_pathComponentIn_self hxU,
        pathComponentIn_subset⟩
      have hF := (isOpen_iff.mp hU).2 ⟨_, hxK, hxU⟩
      convert hF using 1
      refine (sdiff_subset_sdiff_right pathComponentIn_subset).antisymm' fun y hy ↦
        ⟨hy.1, fun h ↦ ?_⟩
      refine hy.2 ((hj _ sdiff_subset hF x.val ⟨hxK, fun h ↦ h.2 hxU⟩ y
        ⟨hy.1, fun h' ↦ h'.2 h⟩).mono fun z hz ↦ ?_)
      by_contra h'
      exact hz.2 ⟨hz.1, h'⟩
    · have h1 : x.val ∈ Coarse.mk ⁻¹' U ∩ Kᶜ := ⟨hxU, hxK⟩
      refine ⟨pathComponentIn (Coarse.mk ⁻¹' U ∩ Kᶜ) x.val,
        ⟨(hU.1.inter hK.out.isOpen_compl).pathComponentIn _, fun ⟨y, hy, hy'⟩ ↦ ?_⟩,
        isPathConnected_pathComponentIn h1, mem_pathComponentIn_self h1,
        pathComponentIn_subset.trans inter_subset_left⟩
      exact absurd hy (pathComponentIn_subset hy').2
  refine ⟨_, hVo, hxV, fun y hy ↦ hVU hy, ⟨fun a b hab ↦ ?_⟩⟩
  have : PathConnectedSpace V := isPathConnected_iff_pathConnectedSpace.mp hV
  have : WeakHausdorffSpace V := by
    constructor
    intro _ _ _ _ f hf
    exact (isCompact_range hf).isClosed
  have h1 : ArcConnectedSpace V := embedded_of_weak
  obtain ⟨p, hp⟩ := h1.exists_arc ⟨a.val.val, a.property⟩ ⟨b.val.val, b.property⟩ fun h ↦
    hab (Subtype.ext (congrArg Coarse.mk (congrArg Subtype.val h)))
  let f : unitInterval → Coarse K := fun t ↦ ⟨(p t).val⟩
  have hf0 : Continuous fun t ↦ (p t).val := continuous_subtypeVal.comp p.continuous
  have hf : IsClosedEmbedding f := by
    refine .of_continuous_injective_isClosedMap (continuous_mk.comp hf0)
      (mk_injective.comp (Subtype.val_injective.comp hp.injective)) fun C hC ↦ ?_
    have h2 := isClosed_image_of_isCompact (K := K) (hC.isCompact.image hf0)
    rwa [image_image] at h2
  let g : unitInterval → (Coarse.val ⁻¹' V : Set (Coarse K)) := fun t ↦ ⟨f t, (p t).property⟩
  have hg : Continuous g := hf.continuous.subtype_mk _
  refine ⟨⟨⟨g, hg⟩, ?_, ?_⟩, .of_comp hg continuous_subtypeVal hf.isEmbedding⟩
  · exact Subtype.ext (congrArg (fun z : V ↦ (⟨z.val⟩ : Coarse K)) p.source)
  · exact Subtype.ext (congrArg (fun z : V ↦ (⟨z.val⟩ : Coarse K)) p.target)

/-! ### Irreducible sets and filtered intersections -/

/-- The coarser space is not sober. -/
theorem not_soberSpace [T2Space Z] (hKc : ¬ IsCompact K) :
    ¬ TopologyByExample.SoberSpace (Coarse K) := by
  intro h
  have hne : K.Nonempty := by
    by_contra h
    exact hKc (not_nonempty_iff_eq_empty.mp h ▸ isCompact_empty)
  have h1 : IsClosed (Coarse.val ⁻¹' K : Set (Coarse K)) := by
    refine isOpen_compl_iff.mp (isOpen_iff.mpr ⟨hK.out.isOpen_compl, fun ⟨x, hx, hx'⟩ ↦ ?_⟩)
    exact absurd hx hx'
  have h2 : IsIrreducible (Coarse.val ⁻¹' K : Set (Coarse K)) := by
    refine ⟨⟨⟨hne.some⟩, hne.some_mem⟩, fun U V hU hV ⟨x, hx, hxU⟩ ⟨y, hy, hyV⟩ ↦ ?_⟩
    · by_contra hn
      refine hKc ((((isOpen_iff.mp hU).2 ⟨_, hx, hxU⟩).union
        ((isOpen_iff.mp hV).2 ⟨_, hy, hyV⟩)).of_isClosed_subset hK.out fun z hz ↦ ?_)
      by_cases hzU : (⟨z⟩ : Coarse K) ∈ U
      · exact .inr ⟨hz, fun hzV ↦ hn ⟨⟨z⟩, hz, hzU, hzV⟩⟩
      · exact .inl ⟨hz, hzU⟩
  obtain ⟨g, hg⟩ := h.toQuasiSober.sober h2 h1
  have h3 : ({g} : Set (Coarse K)) = Coarse.val ⁻¹' K := by
    rw [← hg.def, isClosed_singleton.closure_eq]
  refine hKc ((isCompact_singleton (x := g.val)).of_isClosed_subset hK.out fun z hz ↦ ?_)
  exact congrArg Coarse.val (h3.symm.subset (show (⟨z⟩ : Coarse K) ∈ Coarse.val ⁻¹' K from hz))

/-- The coarser space is not well-filtered. -/
theorem not_wellFilteredSpace [T2Space Z] {w : ℕ → Z} (hw : ∀ n, w n ∈ K)
    (hc : ∀ x, ¬ MapClusterPt x atTop w) :
    ¬ TopologyByExample.WellFilteredSpace (Coarse K) := by
  intro h
  let A (n : ℕ) : Set (Coarse K) := range fun m ↦ ⟨w (m + n)⟩
  have hA : ∃ C ∈ range A, C ⊆ ∅ := by
    refine h.exists_subset_of_sInter_subset _ (range_nonempty A) ?_ ?_ ∅ isOpen_empty ?_
    · refine directedOn_range.mpr fun m n ↦ ⟨m + n, ?_, ?_⟩
      · rintro _ ⟨k, rfl⟩
        exact ⟨k + n, congrArg (fun i ↦ (⟨w i⟩ : Coarse K)) (by omega)⟩
      · rintro _ ⟨k, rfl⟩
        exact ⟨k + m, congrArg (fun i ↦ (⟨w i⟩ : Coarse K)) (by omega)⟩
    · rintro _ ⟨n, rfl⟩
      refine ⟨?_, SpaceProperties.CofinitePowerCoherent.isSaturated_of_t1 _⟩
      have h1 := ((tendsto_add_atTop_iff_nat n).mpr
        (tendsto_of_not_cluster hw hc (hw n))).isCompact_insert_range
      have h2 : (⟨w n⟩ : Coarse K) ∈ A n :=
        ⟨0, congrArg (fun i ↦ (⟨w i⟩ : Coarse K)) (Nat.zero_add n)⟩
      exact insert_eq_of_mem h2 ▸ h1
    · intro x hx
      refine hc x.val (mapClusterPt_iff_frequently.mpr fun U hU ↦ ?_)
      refine frequently_atTop.mpr fun n ↦ ?_
      obtain ⟨m, hm⟩ := mem_sInter.mp hx _ ⟨n, rfl⟩
      refine ⟨m + n, Nat.le_add_left _ _, ?_⟩
      rw [show w (m + n) = x.val from congrArg Coarse.val hm]
      exact mem_of_mem_nhds hU
  obtain ⟨_, ⟨n, rfl⟩, hn⟩ := hA
  exact hn ⟨0, rfl⟩

end TopologyByExample.OpenProblems.Resolved.CompactCoarsening
