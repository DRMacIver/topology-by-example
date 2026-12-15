/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GoodManifoldPart05
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
public import TopologyByExample.Theorems.HomeomorphismGroupBoost
public import TopologyByExample.Theorems.BrownMonotoneExtension
public import TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.CutPoints
public import Mathlib.Analysis.Convex.Contractible
public import Mathlib.Analysis.SpecialFunctions.Exp
public import Mathlib.Topology.Algebra.Module.FiniteDimension
import all TopologyByExample.Theorems.EuclideanCharts
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# Open planar stages of Good's Dowker manifold

Open stages provide coordinates, strongly locally homogeneous neighbourhoods and
contractions of compact sets. The singular chain argument generalises the one
for the Warsaw circle in this library.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A sphere map has compact range, so it can be contracted in the chosen subspace. -/
theorem LocalHomotopy.weakContractible_of_compact_subsets
    (h : ∀ K : Set X, IsCompact K → ∃ U : Set X, K ⊆ U ∧ ContractibleSpace U) :
    LocalHomotopy.WeakContractible X := by
  obtain ⟨U, -, hu⟩ := h ∅ isCompact_empty
  refine ⟨Nonempty.map (Subtype.val : U → X) inferInstance, fun _ f ↦ ?_⟩
  obtain ⟨V, hv, hw⟩ := h (range f) (isCompact_range f.continuous)
  let g : C(_, V) := ⟨fun x ↦ ⟨f x, hv (mem_range_self x)⟩,
    f.continuous.subtype_mk fun x ↦ hv (mem_range_self x)⟩
  let i : C(V, X) := ⟨Subtype.val, continuous_subtypeVal⟩
  exact ((id_nullhomotopic V).comp_left g).comp_right i

open CategoryTheory Convexity in
/-- Each positive-dimensional cycle has compact support in the space, and already
bounds in a contractible subspace containing this support. -/
theorem AcyclicSpace.of_compact_subsets
    (h : ∀ K : Set X, IsCompact K → ∃ U : Set X, K ⊆ U ∧ ContractibleSpace U) :
    AcyclicSpace X := by
  classical
  refine ⟨⟨(LocalHomotopy.weakContractible_of_compact_subsets h).1, fun x y ↦ ?_⟩, fun n hn ↦ ?_⟩
  · obtain ⟨S, hs, hc⟩ := h {x, y} (isCompact_singleton.insert x)
    exact (PathConnectedSpace.joined (⟨x, hs (by simp)⟩ : S) ⟨y, hs (by simp)⟩).map
      continuous_subtypeVal
  cases n with
  | zero => omega
  | succ m =>
    let K := concreteSingularChainComplex ℤ X
    let eH : SingularHomology ℤ X (m + 1) ≅
        (K.sc (m + 1)).moduleCatLeftHomologyData.H :=
      (singularHomologyIsoConcrete ℤ X (m + 1)) ≪≫
        (K.sc (m + 1)).moduleCatHomologyIso
    suffices hsub : Subsingleton (K.sc (m + 1)).moduleCatLeftHomologyData.H from
      eH.toLinearEquiv.toEquiv.subsingleton
    refine subsingleton_of_forall_eq 0 fun x ↦ ?_
    refine Submodule.Quotient.induction_on _ x fun a ↦ ?_
    let c : ConcreteChain ℤ X (m + 1) := a.val
    have hc : IsCompact (⋃ s ∈ c.support, range s) :=
      c.support.finite_toSet.isCompact_biUnion fun s _ ↦ isCompact_range s.continuous
    obtain ⟨U, hU, hu⟩ := h _ hc
    let ι : C(U, X) := ⟨Subtype.val, continuous_subtypeVal⟩
    have hmem : ∀ s ∈ c.support, ∀ t, s t ∈ U := fun s hs t ↦
      hU (mem_iUnion₂.mpr ⟨s, hs, mem_range_self t⟩)
    let liftSimplex : ∀ s, s ∈ c.support →
        C(StdSimplex ℝ (Fin (m + 2)), U) :=
      fun s hs ↦ ⟨fun t ↦ ⟨s t, hmem s hs t⟩, s.continuous.subtype_mk (hmem s hs)⟩
    let c' : ConcreteChain ℤ U (m + 1) :=
      ∑ s ∈ c.support.attach,
        Finsupp.single (liftSimplex s.val s.property) (c s.val)
    have hmap_c' : concreteMapChain ℤ ι (m + 1) c' = c := by
      simp only [c', map_sum, concreteMapChain_single]
      have hcomp : ∀ s : {x // x ∈ c.support},
          ι.comp (liftSimplex s.val s.property) = s.val := fun s ↦
        ContinuousMap.ext fun _ ↦ rfl
      simp_rw [hcomp]
      rw [Finset.sum_attach c.support (fun s ↦ Finsupp.single s (c s))]
      exact Finsupp.sum_single c
    let L := concreteSingularChainComplex ℤ U
    let φ : L ⟶ K := concreteSingularChainMap ℤ ι
    have hφ_inj : ∀ k, Function.Injective (φ.f k) := fun k ↦
      Finsupp.mapDomain_injective fun s₁ s₂ h ↦
        ContinuousMap.ext fun t ↦ Subtype.ext (ContinuousMap.congr_fun h t)
    have hc'_ker : (L.sc (m + 1)).g c' = 0 := by
      let q := (ComplexShape.down ℕ).next (m + 1)
      apply hφ_inj q
      rw [map_zero]
      have hcomm := congrArg (fun f : L.X (m + 1) ⟶ K.X q ↦ f c') (φ.comm (m + 1) q)
      change (L.d (m + 1) q ≫ φ.f q) c' = 0
      rw [← hcomm]
      change (K.sc (m + 1)).g ((φ.f (m + 1)) c') = 0
      have hEq : (φ.f (m + 1)) c' = a.val := hmap_c'
      rw [hEq]
      exact a.property
    have _ : Subsingleton (SingularHomology ℤ U (m + 1)) :=
      contractible_singularHomology_subsingleton ℤ (Nat.succ_pos m)
    let eL : SingularHomology ℤ U (m + 1) ≅
        (L.sc (m + 1)).moduleCatLeftHomologyData.H :=
      (singularHomologyIsoConcrete ℤ U (m + 1)) ≪≫
        (L.sc (m + 1)).moduleCatHomologyIso
    have hsubL : Subsingleton (L.sc (m + 1)).moduleCatLeftHomologyData.H :=
      eL.toLinearEquiv.toEquiv.symm.subsingleton
    have hq0 : (Submodule.Quotient.mk ⟨c', hc'_ker⟩ :
        (L.sc (m + 1)).moduleCatLeftHomologyData.H) = 0 :=
      hsubL.elim _ _
    rw [Submodule.Quotient.mk_eq_zero] at hq0
    obtain ⟨w', hw'⟩ := hq0
    have hw'_val : (L.sc (m + 1)).f w' = c' := congrArg Subtype.val hw'
    rw [Submodule.Quotient.mk_eq_zero]
    let p := (ComplexShape.down ℕ).prev (m + 1)
    refine ⟨(φ.f p) w', Subtype.ext ?_⟩
    change (K.d p (m + 1)) ((φ.f p) w') = a.val
    have hcomm := congrArg (fun f : L.X p ⟶ K.X (m + 1) ↦ f w') (φ.comm p (m + 1))
    change (φ.f p ≫ K.d p (m + 1)) w' = a.val
    rw [hcomm]
    change (φ.f (m + 1)) ((L.sc (m + 1)).f w') = a.val
    rw [hw'_val]
    exact hmap_c'


namespace LocalModels

private theorem half_model {x : X} {n : ℕ} (h : ModelAt false x n) : ModelAt true x n := by
  cases n with
  | zero => exact h
  | succ n =>
    let e : (Fin (n + 1) → ℝ) ≃L[ℝ] ((Fin n → ℝ) × ℝ) :=
      ContinuousLinearEquiv.ofFinrankEq (by simp [Module.finrank_prod])
    have hi := IsOpenEmbedding.inclusion (Ioi_subset_Ici_self (a := (0 : ℝ)))
      (isOpen_Ioi.preimage continuous_subtypeVal)
    have he := IsOpenEmbedding.id (X := Fin n → ℝ) |>.prodMap
      (hi.comp Real.expOrderIso.toHomeomorph.isOpenEmbedding)
    obtain ⟨c, hx⟩ := At.change (show At x (Fin (n + 1) → ℝ) from h) e.toHomeomorph
    exact ⟨c.trans (he.toOpenPartialHomeomorph _), by simpa using hx⟩

/-- Open Euclidean charts can be taken in the interior of the half-space. -/
theorem half_fixed_of_fixed (h : Fixed false X) : Fixed true X := by
  obtain ⟨n, hn⟩ := h.out
  exact ⟨n, fun x ↦ half_model (hn x)⟩

/-- The change of coordinates can be made separately at each point. -/
theorem half_variable_of_variable (h : Variable false X) : Variable true X := by
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨n, hn⟩ := h.out x
  exact ⟨n, half_model hn⟩

private theorem contractible_of_convex {Y E : Type*} [TopologicalSpace Y] [NormedAddCommGroup E]
    [NormedSpace ℝ E] {f : Y → E} (hf : IsEmbedding f) (hc : Convex ℝ (range f)) :
    LocalHomotopy.LocalContractible Y := by
  intro y U hu
  rw [hf.isInducing.nhds_eq_comap] at hu
  obtain ⟨V, hv, hs⟩ := mem_comap.mp hu
  obtain ⟨r, hr, hb⟩ := Metric.mem_nhds_iff.mp hv
  let S := f ⁻¹' Metric.ball (f y) r
  have ho : IsOpen S := Metric.isOpen_ball.preimage hf.continuous
  have hy : y ∈ S := Metric.mem_ball_self hr
  refine ⟨S, ho.mem_nhds hy, ho, (preimage_mono hb).trans hs,
    (Homeomorph.contractibleSpace_iff (hf.homeomorphImage S)).mpr ?_⟩
  refine Convex.contractibleSpace ?_ ⟨_, mem_image_of_mem _ hy⟩
  unfold S
  rw [image_preimage_eq_inter_range]
  exact (convex_ball _ _).inter hc

/-- A half-space chart restricts to contractible relatively open balls. -/
theorem localContractible_of_half (h : Variable true X) :
    LocalHomotopy.LocalContractible X := by
  have aux {Y : Type} [TopologicalSpace Y] {x : X} (hx : At x Y)
      (ch : LocalHomotopy.LocalContractible Y) :
      ∀ U ∈ 𝓝 x, ∃ S ∈ 𝓝 x, IsOpen S ∧ S ⊆ U ∧ ContractibleSpace S := by
    intro U hu
    obtain ⟨e, he⟩ := hx
    have hy := e.map_source he
    have hh : e.symm ⁻¹' U ∈ 𝓝 (e x) := by
      rw [← mem_map, e.symm.map_nhds_eq hy, e.left_inv he]
      exact hu
    obtain ⟨S, hs, ho, ht, hc⟩ := ch _ _ (inter_mem (e.open_target.mem_nhds hy) hh)
    have hm := image_mem_map (m := e.symm) hs
    rw [e.symm.map_nhds_eq hy, e.left_inv he] at hm
    have ht' := ht.trans inter_subset_left
    exact ⟨_, hm, e.isOpen_image_symm_of_subset_target ho ht',
      image_subset_iff.mpr (ht.trans inter_subset_right),
      (Homeomorph.contractibleSpace_iff
        (e.symm.homeomorphOfImageSubsetSource ht' rfl)).mp hc⟩
  intro x
  obtain ⟨n, hn⟩ := h.out x
  cases n with
  | zero =>
    exact aux (show At x (Fin 0 → ℝ) from hn)
      (contractible_of_convex IsEmbedding.id (by rw [range_id]; exact convex_univ))
  | succ n =>
    apply aux (show At x ((Fin n → ℝ) × Ici (0 : ℝ)) from hn)
    apply contractible_of_convex (IsEmbedding.id.prodMap IsEmbedding.subtypeVal)
    rw [range_prodMap, range_id, Subtype.range_coe]
    exact convex_univ.prod (convex_Ici _)

end LocalModels

open BrownMonotone in
/-- Strong local homogeneity passes from an open cover to a regular space. -/
theorem StronglyLocallyHomogeneousSpace.of_open_cover [RegularSpace X]
    (h : ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ StronglyLocallyHomogeneousSpace U) :
    StronglyLocallyHomogeneousSpace X := by
  refine ⟨fun x W hw hx ↦ ?_⟩
  obtain ⟨U, hu, hxu, hU⟩ := h x
  obtain ⟨K, hk, hc, hs⟩ := exists_mem_nhds_isClosed_subset
    ((hu.inter hw).mem_nhds ⟨hxu, hx⟩)
  obtain ⟨V, hv, hxv, hvk, hh⟩ := hU.out ⟨x, hxu⟩ (Subtype.val ⁻¹' interior K)
    (isOpen_interior.preimage continuous_subtypeVal) (mem_interior_iff_mem_nhds.mpr hk)
  have hv' : Subtype.val '' V ⊆ K := image_subset_iff.mpr
    (hvk.trans (preimage_mono interior_subset))
  refine ⟨_, hu.isOpenEmbedding_subtypeVal.isOpenMap V hv, mem_image_of_mem _ hxv,
    hv'.trans (hs.trans inter_subset_right), ?_⟩
  rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
  obtain ⟨e, he, he'⟩ := hh _ ha _ hb
  have hf (y : U) (hy : y.val ∉ K) : e y = y :=
    he' y (fun hm ↦ hy (hv' (mem_image_of_mem _ hm)))
  refine ⟨extendHomeomorph hu hc (hs.trans inter_subset_left) e hf, ?_, fun z hz ↦ ?_⟩
  · simp only [extendHomeomorph_apply_mem, he]
  by_cases hzu : z ∈ U
  · refine (extendEquiv_apply_mem e (⟨z, hzu⟩ : U)).trans ?_
    exact congrArg Subtype.val (he' _ (fun hm ↦ hz (mem_image_of_mem _ hm)))
  exact extendEquiv_apply_notMem e hzu

namespace GoodManifold

open OrdinalCombinatorics

variable (h : ClubGuessingStar)

private abbrev stages := constructedStages (Classical.choice h) stationaryLevels

/-- Each compact subset lies in one of the open copies of the plane. -/
theorem compact_in_plane (K : Set (Space h)) (hk : IsCompact K) :
    ∃ U : Set (Space h), IsOpen U ∧ K ⊆ U ∧ Nonempty (U ≃ₜ (ℝ × ℝ)) := by
  let D := (stages h).unionData
  let U := fun a ↦ range (D.inclusion a)
  have hm : Monotone U := by
    rintro a b hab x ⟨y, rfl⟩
    exact ⟨D.transition hab y, rfl⟩
  have hs : K ⊆ ⋃ a, U a := fun x _ ↦ by
    obtain ⟨a, y, rfl⟩ := D.exists_stage x
    exact mem_iUnion.mpr ⟨a, mem_range_self y⟩
  have ho : ∀ a, IsOpen (U a) := fun a ↦ (D.isOpenEmbedding_inclusion a).isOpen_range
  obtain ⟨a, ha⟩ := hk.elim_directed_cover U ho hs hm.directed_le
  exact ⟨U a, ho a, ha, ⟨(D.isOpenEmbedding_inclusion a).isEmbedding.toHomeomorph.symm.trans
    ((stages h).planeChart a)⟩⟩

private theorem in_contractible (K : Set (Space h)) (hk : IsCompact K) :
    ∃ U : Set (Space h), K ⊆ U ∧ ContractibleSpace U := by
  obtain ⟨U, -, hs, ⟨e⟩⟩ := compact_in_plane h K hk
  exact ⟨U, hs, (Homeomorph.contractibleSpace_iff e).mpr inferInstance⟩

/-- All sphere maps contract in open plane stages. -/
theorem weakContractible : LocalHomotopy.WeakContractible (Space h) :=
  LocalHomotopy.weakContractible_of_compact_subsets (in_contractible h)

/-- Every positive-dimensional cycle bounds in a plane stage. -/
theorem acyclic : AcyclicSpace (Space h) :=
  AcyclicSpace.of_compact_subsets (in_contractible h)

/-- Plane stages are charts of dimension two. -/
theorem charts : LocalModels.Fixed false (Space h) := by
  refine ⟨2, fun x ↦ ?_⟩
  obtain ⟨U, ho, hx, ⟨e⟩⟩ := (stages h).locallyEuclidean x
  have he := (LocalModels.self (⟨x, hx⟩ : U)).change
    (e.trans _root_.Homeomorph.finTwoArrow.symm)
  exact he.push ho.isOpenEmbedding_subtypeVal

/-- The plane stages give strong local homogeneity. -/
theorem stronglyLocal : StronglyLocallyHomogeneousSpace (Space h) := by
  apply StronglyLocallyHomogeneousSpace.of_open_cover
  intro x
  obtain ⟨U, ho, hx, ⟨e⟩⟩ := (stages h).locallyEuclidean x
  exact ⟨U, ho, hx, (Homeomorph.stronglyLocallyHomogeneousSpace_iff e).mpr HomeoGroups.plane_slh⟩

/-- Any two points after deletion are in a common punctured plane stage. -/
theorem no_cut_point : ¬HasCutPoint (Space h) := by
  intro hp
  obtain ⟨p, hpc⟩ := hp.exists_point
  apply hpc
  apply isPreconnected_of_forall_pair
  intro x hx y hy
  obtain ⟨U, -, hs, ⟨e⟩⟩ := compact_in_plane h {p, x, y}
    (isCompact_singleton.insert x |>.insert p)
  let q : U := ⟨p, hs (by simp)⟩
  have hc : IsPreconnected ({q}ᶜ : Set U) := by
    apply e.isPreconnected_image.mp
    rw [e.image_compl, image_singleton]
    exact (Plane.isPathConnected_compl_singleton _).isConnected.isPreconnected
  refine ⟨_, ?_, ?_, ?_, hc.image Subtype.val continuous_subtypeVal.continuousOn⟩
  · rintro _ ⟨z, hz, rfl⟩ he
    exact hz (Subtype.ext he)
  · exact ⟨⟨x, hs (by simp)⟩, fun he ↦ hx (congrArg Subtype.val he), rfl⟩
  · exact ⟨⟨y, hs (by simp)⟩, fun he ↦ hy (congrArg Subtype.val he), rfl⟩

end GoodManifold

end TopologyByExample
