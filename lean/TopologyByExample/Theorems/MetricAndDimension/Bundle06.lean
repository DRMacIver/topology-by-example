/-
Copyright (c) 2026 David R. MacIver, Evgenii Pavlov, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Evgenii Pavlov, Deklan Webster
-/
module

public import Mathlib.Analysis.Real.Cardinality
import Mathlib.Geometry.Manifold.Instances.Sphere
import Mathlib.Topology.MetricSpace.HausdorffDistance
public import Mathlib.Topology.OpenPartialHomeomorph.Constructions
public import Mathlib.Topology.UniformSpace.Cauchy
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.General.Bundle05
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle02
public import TopologyByExample.Spaces.Polish.Bundle12
public import TopologyByExample.Spaces.RealAndMetric.Bundle04
public import TopologyByExample.Spaces.RealAndMetric.Bundle03
public import TopologyByExample.Spaces.General.Bundle04
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Spaces.CWComplexes.Bundle01
public import TopologyByExample.Spaces.Polish.Bundle14
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle01
import TopologyByExample.Theorems.Compactness.Bundle04
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.General.Bundle05
public import TopologyByExample.Theorems.General.Bundle07
public import TopologyByExample.Theorems.General.Bundle10
public import TopologyByExample.Theorems.General.Bundle14
public import TopologyByExample.Theorems.General.Bundle15
public import TopologyByExample.Theorems.General.Bundle18
import all TopologyByExample.Theorems.General.Bundle18
public import TopologyByExample.Theorems.General.Bundle19
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.HomeomorphismGroups.Bundle01
public import TopologyByExample.Theorems.HomeomorphismGroups.Bundle04
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.MetricAndDimension.Bundle02
public import TopologyByExample.Theorems.MetricAndDimension.Bundle04
public import TopologyByExample.Theorems.MetricAndDimension.Bundle05
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle04
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle06
public import TopologyByExample.Theorems.Polish.Bundle16
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SetTheoretic.Bundle03

/-!
# `TopologyByExample.Theorems.MetricAndDimension.Bundle06`

Consolidated from 8 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.DieudonneRealcompact
section _Consolidated_001

/-!
# Dieudonné completeness of fully `T₄` spaces, and related implications

A fully `T₄` `R₀` space is Dieudonné complete: the open covers generate a compatible uniformity,
complete because of point-star refinements. Consequently paracompact Hausdorff spaces are Dieudonné
complete. Hereditarily realcompact spaces are strongly KC, and completely regular basically
disconnected spaces are zero-dimensional.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology Set Filter

namespace TopologyByExample.SatC

universe u

variable {X : Type u} [TopologicalSpace X]

/-- The entourage of an open cover: pairs of points lying in a common member. -/
def entourage (V : Set (Set X)) : Set (X × X) := {p | ∃ v ∈ V, p.1 ∈ v ∧ p.2 ∈ v}

/-- The open covers of a space. -/
structure OpenCover (X : Type u) [TopologicalSpace X] : Type u where
  /-- The members of the cover. -/
  sets : Set (Set X)
  /-- The members are open. -/
  isOpen : ∀ v ∈ sets, IsOpen v
  /-- The members cover the space. -/
  sUnion_eq : ⋃₀ sets = univ

/-- There is always an open cover. -/
instance : Nonempty (OpenCover X) := ⟨⟨{univ}, by simp, by simp⟩⟩

/-- The uniformity of open covers of a fully `T₄` space. -/
noncomputable def coverFilter (X : Type u) [TopologicalSpace X] : Filter (X × X) :=
  ⨅ V : OpenCover X, 𝓟 (entourage V.sets)

/-- Membership in the cover filter: some cover has its entourage inside. -/
theorem mem_coverFilter {t : Set (X × X)} :
    t ∈ coverFilter X ↔ ∃ V : OpenCover X, entourage V.sets ⊆ t := by
  have hd : Directed (· ≥ ·) fun V : OpenCover X ↦ 𝓟 (entourage V.sets) := by
    intro V W
    refine ⟨⟨{u | ∃ v ∈ V.sets, ∃ w ∈ W.sets, u = v ∩ w}, ?_, ?_⟩, ?_, ?_⟩
    · rintro u ⟨v, hv, w, hw, rfl⟩
      exact (V.isOpen v hv).inter (W.isOpen w hw)
    · ext x
      have hx := V.sUnion_eq
      have hy := W.sUnion_eq
      have hx' : x ∈ ⋃₀ V.sets := hx ▸ mem_univ x
      have hy' : x ∈ ⋃₀ W.sets := hy ▸ mem_univ x
      obtain ⟨v, hv, hxv⟩ := hx'
      obtain ⟨w, hw, hxw⟩ := hy'
      simp only [mem_sUnion, mem_univ, iff_true]
      exact ⟨v ∩ w, ⟨v, hv, w, hw, rfl⟩, hxv, hxw⟩
    · refine principal_mono.mpr ?_
      rintro p ⟨u, ⟨v, hv, w, hw, rfl⟩, h1, h2⟩
      exact ⟨v, hv, h1.1, h2.1⟩
    · refine principal_mono.mpr ?_
      rintro p ⟨u, ⟨v, hv, w, hw, rfl⟩, h1, h2⟩
      exact ⟨w, hw, h1.2, h2.2⟩
  rw [coverFilter, mem_iInf_of_directed hd]
  simp [mem_principal]

/-- Entourages contain the diagonal. -/
theorem entourage_refl (V : OpenCover X) (x : X) : (x, x) ∈ entourage V.sets := by
  have : x ∈ ⋃₀ V.sets := V.sUnion_eq ▸ mem_univ x
  obtain ⟨v, hv, hx⟩ := this
  exact ⟨v, hv, hx, hx⟩

/-- Entourages are symmetric. -/
theorem entourage_symm (V : OpenCover X) {p : X × X} (h : p ∈ entourage V.sets) :
    p.swap ∈ entourage V.sets := by
  obtain ⟨v, hv, h1, h2⟩ := h
  exact ⟨v, hv, h2, h1⟩

/-- The uniform structure of a fully `T₄` space. -/
@[instance_reducible]
noncomputable def coverUniformSpace [FullyT4Space X] : UniformSpace X :=
  UniformSpace.ofCore
    { uniformity := coverFilter X
      refl := by
        refine principal_le_iff.mpr fun t ht ↦ ?_
        obtain ⟨V, hV⟩ := mem_coverFilter.mp ht
        rintro ⟨x, y⟩ (rfl : x = y)
        exact hV (entourage_refl V x)
      symm := by
        intro t ht
        obtain ⟨V, hV⟩ := mem_coverFilter.mp ht
        refine mem_coverFilter.mpr ⟨V, fun p hp ↦ hV (entourage_symm V hp)⟩
      comp := by
        intro t ht
        obtain ⟨V, hV⟩ := mem_coverFilter.mp ht
        obtain ⟨W, hWo, hW, hstar⟩ := FullyT4Space.pointStar_refinement V.sets V.isOpen V.sUnion_eq
        rw [mem_lift'_sets (fun _ _ h ↦ SetRel.comp_subset_comp h h)]
        refine ⟨entourage W, mem_coverFilter.mpr ⟨⟨W, hWo, hW⟩, subset_rfl⟩, ?_⟩
        rintro ⟨x, z⟩ hxz
        obtain ⟨y, ⟨w1, hw1, hx, hy⟩, ⟨w2, hw2, hy', hz⟩⟩ := hxz
        obtain ⟨u, hu, hsub⟩ := hstar y
        exact hV ⟨u, hu, hsub w1 hw1 hy hx, hsub w2 hw2 hy' hz⟩ }

/-- Neighbourhoods in the cover uniformity. -/
theorem nhds_coverUniformSpace [FullyT4Space X] (x : X) :
    @nhds X coverUniformSpace.toTopologicalSpace x = comap (Prod.mk x) (coverFilter X) := by
  let := (coverUniformSpace (X := X))
  rw [nhds_eq_comap_uniformity]
  rfl

/-- The open-cover uniformity of a fully `T₄` `R₀` space induces the topology. -/
theorem toTopologicalSpace_coverUniformSpace [FullyT4Space X] [R0Space X] :
    (coverUniformSpace (X := X)).toTopologicalSpace = ‹TopologicalSpace X› := by
  refine TopologicalSpace.ext_nhds fun x ↦ ?_
  rw [nhds_coverUniformSpace]
  ext s
  rw [mem_comap]
  constructor
  · rintro ⟨t, ht, hts⟩
    obtain ⟨V, hV⟩ := mem_coverFilter.mp ht
    have hopen : IsOpen (⋃₀ {v ∈ V.sets | x ∈ v}) :=
      isOpen_sUnion fun v hv ↦ V.isOpen v hv.1
    have hxmem : x ∈ ⋃₀ {v ∈ V.sets | x ∈ v} := by
      have : x ∈ ⋃₀ V.sets := V.sUnion_eq ▸ mem_univ x
      obtain ⟨v, hv, hxv⟩ := this
      exact ⟨v, ⟨hv, hxv⟩, hxv⟩
    refine mem_of_superset (hopen.mem_nhds hxmem) fun y hy ↦ hts ?_
    obtain ⟨v, ⟨hv, hxv⟩, hyv⟩ := hy
    exact hV ⟨v, hv, hxv, hyv⟩
  · intro hs
    obtain ⟨U, hUs, hUo, hxU⟩ := mem_nhds_iff.mp hs
    let C : OpenCover X :=
      ⟨{U, (closure {x})ᶜ}, by
        rintro v (rfl | rfl)
        · exact hUo
        · exact isClosed_closure.isOpen_compl, by
        ext y
        simp only [mem_sUnion, mem_insert_iff, mem_singleton_iff, mem_univ, iff_true]
        by_cases hy : y ∈ U
        · exact ⟨U, Or.inl rfl, hy⟩
        · refine ⟨(closure {x})ᶜ, Or.inr rfl, fun hcl ↦ hy ?_⟩
          have : x ⤳ y := specializes_iff_mem_closure.mpr hcl
          exact this.symm.mem_open hUo hxU⟩
    obtain ⟨W, hWo, hW, hstar⟩ := FullyT4Space.pointStar_refinement C.sets C.isOpen C.sUnion_eq
    refine ⟨entourage W, mem_coverFilter.mpr ⟨⟨W, hWo, hW⟩, subset_rfl⟩, ?_⟩
    intro y ⟨w, hw, hxw, hyw⟩
    obtain ⟨u, hu, hsub⟩ := hstar x
    have hxu : x ∈ u := hsub w hw hxw hxw
    have hyu : y ∈ u := hsub w hw hxw hyw
    rcases hu with rfl | rfl
    · exact hUs hyu
    · exact absurd (subset_closure rfl) hxu

/-- A fully `T₄` `R₀` space is Dieudonné complete. -/
theorem dieudonneComplete_of_fullyT4_r0 [FullyT4Space X] [R0Space X] :
    DieudonneCompleteSpace X := by
  have heq := toTopologicalSpace_coverUniformSpace (X := X)
  refine ⟨⟨coverUniformSpace, heq, ?_⟩⟩
  let u : UniformSpace X := coverUniformSpace
  refine ⟨fun {F} hF ↦ ?_⟩
  rw [heq]
  by_contra hno
  push Not at hno
  have hcl : ∀ x : X, ¬ ClusterPt x F := fun x hx ↦ by
    have h1 : @ClusterPt X u.toTopologicalSpace x F := by rwa [heq]
    have := @le_nhds_of_cauchy_adhp X u F x hF h1
    rw [heq] at this
    exact hno x this
  have hex : ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ ∃ A ∈ F, Disjoint U A := fun x ↦ by
    have hd := hcl x
    rw [clusterPt_iff_not_disjoint, not_not, Filter.disjoint_iff] at hd
    obtain ⟨s, hs, A, hA, hsA⟩ := hd
    obtain ⟨U, hUs, hUo, hxU⟩ := mem_nhds_iff.mp hs
    exact ⟨U, hUo, hxU, A, hA, hsA.mono_left hUs⟩
  choose U hUo hxU A hA hdisj using hex
  obtain ⟨W, hWo, hW, hstar⟩ := FullyT4Space.pointStar_refinement (range U)
    (by rintro _ ⟨x, rfl⟩; exact hUo x)
    (by ext x; simp only [mem_sUnion, mem_range, mem_univ, iff_true]; exact ⟨U x, ⟨x, rfl⟩, hxU x⟩)
  have hD : entourage W ∈ coverFilter X := mem_coverFilter.mpr ⟨⟨W, hWo, hW⟩, subset_rfl⟩
  obtain ⟨B, hB, hBB⟩ := mem_prod_self_iff.mp (hF.2 hD)
  obtain ⟨b, hb⟩ := (hF.1.nonempty_of_mem hB)
  obtain ⟨u', ⟨x, rfl⟩, hsub⟩ := hstar b
  have hBU : B ⊆ U x := fun y hy ↦ by
    obtain ⟨w, hw, hbw, hyw⟩ := hBB (show (b, y) ∈ B ×ˢ B from ⟨hb, hy⟩)
    exact hsub w hw hbw hyw
  have hne : (B ∩ A x).Nonempty := hF.1.nonempty_of_mem (inter_mem hB (hA x))
  obtain ⟨z, hzB, hzA⟩ := hne
  exact Set.disjoint_left.mp (hdisj x) (hBU hzB) hzA

/-- Paracompact Hausdorff spaces are Dieudonné complete. -/
theorem dieudonneComplete_of_paracompact_t2 [ParacompactSpace X] [T2Space X] :
    DieudonneCompleteSpace X := by
  have : FullyT4Space X := fullyT4Space_of_normalSpace_of_paracompactSpace
  exact dieudonneComplete_of_fullyT4_r0

/-- Hereditarily realcompact spaces are strongly KC. -/
theorem stronglyKC_of_hereditarilyRealcompact [HereditarilyRealcompactSpace X] :
    StronglyKCSpace X := by
  have : RealcompactSpace X := realcompact_of_hereditary
  refine ⟨fun A hA ↦ ?_⟩
  have : CountablyCompactSpace A := isCountablyCompact_iff_countablyCompactSpace.mp hA
  have : RealcompactSpace A := HereditarilyRealcompactSpace.out A
  have : CompactSpace A := RealcompactSpace.compactSpace
  exact (isCompact_iff_compactSpace.mpr this).isClosed

/-- Completely regular basically disconnected spaces are zero-dimensional. -/
theorem zeroDimensional_of_basicallyDisconnected [BasicallyDisconnectedSpace X]
    [CompletelyRegularSpace X] : ZeroDimensionalSpace X := by
  refine ZeroDimensionalSpace.of_hasBasis fun x ↦
    ⟨Set X, fun V ↦ IsClopen V ∧ x ∈ V, id, fun _ h ↦ h.1, ⟨fun s ↦ ?_⟩⟩
  refine ⟨fun hs ↦ ?_, fun ⟨_, h, hv⟩ ↦ mem_of_superset (h.1.isOpen.mem_nhds h.2) hv⟩
  obtain ⟨U, hus, hu, hx⟩ := mem_nhds_iff.mp hs
  obtain ⟨f, hf, h0, h1⟩ := completelyRegularSpace_iff_isOpen.mp
    (inferInstance : CompletelyRegularSpace X) x U hu hx
  let g : X → ℝ := fun y ↦ f y
  have hg : Continuous g := continuous_subtypeVal.comp hf
  let C : Set X := {y | g y < 1 / 2}
  have hC : ZeroSets.IsZeroSet Cᶜ := by
    refine ⟨fun y ↦ max (1 / 2 - g y) 0, (continuous_const.sub hg).max continuous_const, ?_⟩
    ext y
    simp [C, not_lt]
  have hclopen : IsClopen (closure C) :=
    ⟨isClosed_closure, BasicallyDisconnectedSpace.out C hC⟩
  refine ⟨closure C, ⟨hclopen, subset_closure ?_⟩, ?_⟩
  · have : g x = 0 := congrArg Subtype.val h0
    change g x < 1 / 2
    rw [this]; norm_num
  · have hcl : closure C ⊆ {y | g y ≤ 1 / 2} :=
      closure_minimal (fun y (hy : g y < 1 / 2) ↦ le_of_lt hy) (isClosed_le hg continuous_const)
    intro y hy
    apply hus
    by_contra hn
    have : g y = 1 := congrArg Subtype.val (h1 hn)
    have h2 : g y ≤ 1 / 2 := hcl hy
    linarith

end TopologyByExample.SatC

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.DoorDimension
section _Consolidated_002

/-!
# Door spaces and measurable cardinals

Nonempty open sets consisting entirely of nonisolated points generate
an ultrafilter if there are any such sets. Failure of countable dimension
forces this ultrafilter to be free and countably complete.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology

namespace TopologyByExample.DoorSpace

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Below the first measurable cardinal a door space is a countable union
of discrete subspaces. -/
theorem countableDimensional_of_below [DoorSpace X] [h : BelowMeasurable X] :
    CountableDimensionalSpace X := by
  classical
  let D := {x : X | ¬ IsOpen ({x} : Set X)}
  let large (S : Set X) := ∃ U, IsOpen U ∧ U.Nonempty ∧ U ⊆ D ∧ U ⊆ S
  have closed {S : Set X} (hs : ¬large S) {A : Set X} (ha : A ⊆ D ∩ S) : IsClosed A := by
    rcases A.eq_empty_or_nonempty with rfl | hne
    · exact isClosed_empty
    exact (DoorSpace.out A).resolve_left fun ho ↦
      hs ⟨A, ho, hne, ha.trans inter_subset_left, ha.trans inter_subset_right⟩
  have cover (A : ℕ → Set X) (ha : ∀ n, ¬large (A n)) (hc : D ⊆ ⋃ n, A n) :
      CountableDimensionalSpace X := by
    let Z : ℕ → Set X
      | 0 => Dᶜ
      | n + 1 => D ∩ A n
    refine ⟨Z, eq_univ_of_forall fun x ↦ ?_, fun n ↦ ?_⟩
    · by_cases hx : x ∈ D
      · obtain ⟨n, hn⟩ := mem_iUnion.mp (hc hx)
        exact mem_iUnion.mpr ⟨n+1, show x ∈ D ∩ A n from ⟨hx, hn⟩⟩
      exact mem_iUnion.mpr ⟨0, hx⟩
    have hd : IsDiscrete (Z n) := by
      cases n with
      | zero =>
        refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
          ⟨{x}, not_not.mp hx, inter_eq_left.mpr (singleton_subset_iff.mpr hx)⟩
      | succ n =>
        exact isDiscrete_iff_forall_mem_exists_isClosed.mpr fun S hs ↦
          ⟨S, closed (ha n) hs, inter_eq_self_of_subset_left hs⟩
    have := isDiscrete_iff_discreteTopology.mp hd
    infer_instance
  by_contra hn
  have hu : large univ := by
    by_contra he
    exact hn (cover (fun _ ↦ univ) (fun _ ↦ he) (fun x _ ↦ mem_iUnion.mpr ⟨0, mem_univ x⟩))
  have hinter {S T : Set X} (hs : large S) (ht : large T) : large (S ∩ T) := by
    obtain ⟨U, ho, ⟨x, hx⟩, hd, hu⟩ := hs
    obtain ⟨V, hv, ⟨y, hy⟩, hd', ht'⟩ := ht
    refine ⟨U ∩ V, ho.inter hv, ?_, inter_subset_left.trans hd, inter_subset_inter hu ht'⟩
    exact not_disjoint_iff_nonempty_inter.mp (not_separated (hd hx) (hd' hy) ho hv hx hy)
  let F : Filter X :=
    { sets := {S | large S}
      univ_sets := hu
      sets_of_superset := by
        rintro _ _ ⟨U, ho, he, hd, hs⟩ hst
        exact ⟨U, ho, he, hd, hs.trans hst⟩
      inter_sets := hinter }
  have hf (S : Set X) : Sᶜ ∉ F ↔ S ∈ F := by
    change ¬ large Sᶜ ↔ large S
    constructor
    · intro hc
      obtain ⟨U, ho, he, hd, -⟩ := hu
      have hs : IsClosed (D ∩ Sᶜ) := closed hc subset_rfl
      have hu' : (U \ (D ∩ Sᶜ)).Nonempty := by
        rw [sdiff_nonempty]
        exact fun hsub ↦ hc ⟨U, ho, he, hd, hsub.trans inter_subset_right⟩
      exact ⟨_, ho.sdiff hs, hu', sdiff_subset.trans hd,
        fun _ hx ↦ by_contra fun he ↦ hx.2 ⟨hd hx.1, he⟩⟩
    intro hs hc
    obtain ⟨U, -, ⟨x, hx⟩, -, hsub⟩ := hinter hs hc
    exact (hsub hx).2 (hsub hx).1
  let v := Ultrafilter.ofComplNotMemIff F hf
  have hi : CountableInterFilter (v : Filter X) := by
    constructor
    intro S hs hm
    rcases S.eq_empty_or_nonempty with rfl | hne
    · simp
    obtain ⟨f, rfl⟩ := hs.exists_eq_range hne
    rw [sInter_range]
    by_contra hc
    let A : ℕ → Set X
      | 0 => ⋂ n, f n
      | n+1 => (f n)ᶜ
    apply hn
    apply cover A
    · rintro (_ | n)
      · exact hc
      exact (hf (f n)).mpr (hm _ (mem_range_self n))
    intro x _
    by_cases hx : ∀ n, x ∈ f n
    · exact mem_iUnion.mpr ⟨0, mem_iInter.mpr hx⟩
    obtain ⟨n, hn⟩ := not_forall.mp hx
    exact mem_iUnion.mpr ⟨n+1, hn⟩
  obtain ⟨x, hx⟩ := h.out v hi
  obtain ⟨U, ho, ⟨y, hy⟩, hd, hs⟩ := (show large {x} from hx)
  have he : U = {x} := Subset.antisymm hs (singleton_subset_iff.mpr (hs hy ▸ hy))
  exact hd hy (by rw [show y = x from hs hy, ← he]; exact ho)

@[instance_reducible]
private def topology {A : Type u} (v : Ultrafilter A) : TopologicalSpace A where
  IsOpen S := S ∈ v ∨ S = ∅
  isOpen_univ := Or.inl univ_mem
  isOpen_inter S T := by
    rintro (hs | rfl) (ht | rfl)
    exacts [Or.inl (inter_mem hs ht), Or.inr (inter_empty _), Or.inr (empty_inter _),
      Or.inr (empty_inter _)]
  isOpen_sUnion S hs := by
    by_cases h : ∃ s ∈ S, s ∈ v
    · obtain ⟨s, hs, hv⟩ := h
      exact Or.inl (mem_of_superset hv (subset_sUnion_of_mem hs))
    exact Or.inr (sUnion_eq_empty.mpr fun s hm ↦ (hs s hm).resolve_left fun hv ↦ h ⟨s, hm, hv⟩)

/-- The free countably complete ultrafilter topology is a door topology
with no countable cover by zero-dimensional subspaces. -/
theorem exists_not_countableDimensional_iff :
    (∃ (X : Type u) (_ : TopologicalSpace X), DoorSpace X ∧ ¬CountableDimensionalSpace X) ↔
      ∃ A : Type u, BelowMeasurable.MeasurableSize A := by
  rw [← BelowMeasurable.exists_not_below_iff]
  constructor
  · rintro ⟨X, t, hd, hn⟩
    exact ⟨X, fun h ↦ hn countableDimensional_of_below⟩
  rintro ⟨A, ha⟩
  have hex : ∃ v : Ultrafilter A, CountableInterFilter (v : Filter A) ∧ ∀ x, {x} ∉ v := by
    by_contra! h
    exact ha ⟨h⟩
  obtain ⟨v, hv, hf⟩ := hex
  let : TopologicalSpace A := topology v
  have hm {U : Set A} (ho : IsOpen U) (he : U.Nonempty) : U ∈ v :=
    (show U ∈ v ∨ U = ∅ from ho).resolve_right he.ne_empty
  have : Nonempty A := (Ultrafilter.nonempty_of_mem (univ_mem : univ ∈ v)).to_subtype.map
    Subtype.val
  have : T1Space A :=
    ⟨fun x ↦ isOpen_compl_iff.mp (Or.inl (Ultrafilter.compl_mem_iff_notMem.mpr (hf x)))⟩
  have : PreirreducibleSpace A := by
    refine ⟨fun U V hu hV he he' ↦ ?_⟩
    rw [univ_inter] at he he' ⊢
    exact Ultrafilter.nonempty_of_mem (inter_mem (hm hu he) (hm hV he'))
  have : BaireSpace A := by
    refine ⟨fun f ho hd ↦ dense_iff_inter_open.mpr fun U hu he ↦ ?_⟩
    have hi : (⋂ n, f n) ∈ (v : Filter A) :=
      countable_iInter_mem.mpr fun n ↦ hm (ho n) (hd n).nonempty
    exact Ultrafilter.nonempty_of_mem (inter_mem (hm hu he) hi)
  refine ⟨A, topology v, ⟨fun s ↦ ?_⟩, fun hd ↦ ?_⟩
  · exact (v.mem_or_compl_mem s).imp (fun hs ↦ Or.inl hs)
      (fun hs ↦ isOpen_compl_iff.mp (Or.inl hs))
  have := subsingleton_of_baire_preirreducible_t1_countableDimensional (X := A)
  let x := Classical.arbitrary A
  exact hf x (by rw [show ({x} : Set A) = univ from
    eq_univ_of_forall fun _ ↦ Subsingleton.elim _ _]; exact univ_mem)

end TopologyByExample.DoorSpace

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.EuclideanCharts
section _Consolidated_003

/-!
# Local Euclidean models

We distinguish charts of a fixed dimension from charts whose dimensions may depend
on the point. Dimension zero is allowed, including in the boundary case.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.LocalModels

/-- A chart at a point with values in an open subset of the model. -/
def At {X : Type*} [TopologicalSpace X] (x : X) (M : Type*) [TopologicalSpace M] : Prop :=
  ∃ e : OpenPartialHomeomorph X M, x ∈ e.source

/-- Every point admits a chart. -/
class Charts (X M : Type*) [TopologicalSpace X] [TopologicalSpace M] : Prop where
  /-- Local coordinates. -/
  out : ∀ x : X, At x M

variable {X Y M N : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [TopologicalSpace M] [TopologicalSpace N]

/-- Change the target of a chart. -/
theorem At.change {x : X} (h : At x M) (f : M ≃ₜ N) : At x N := by
  obtain ⟨e, he⟩ := h
  exact ⟨e.transHomeomorph f, he⟩

/-- Carry a chart across a homeomorphism. -/
theorem At.map {x : X} (h : At x M) (f : X ≃ₜ Y) : At (f x) M := by
  obtain ⟨e, he⟩ := h
  exact ⟨f.symm.toOpenPartialHomeomorph.trans e, by simpa using he⟩

/-- Restrict the domain to an open subspace. -/
theorem At.pull {x : X} {f : X → Y} (hf : IsOpenEmbedding f) (h : At (f x) M) : At x M := by
  have : Nonempty X := ⟨x⟩
  obtain ⟨e, he⟩ := h
  exact ⟨(hf.toOpenPartialHomeomorph f).trans e, by simpa using he⟩

/-- Push the chart forward into an open subspace. -/
theorem At.push {x : X} {f : X → Y} (h : At x M) (hf : IsOpenEmbedding f) : At (f x) M := by
  have : Nonempty X := ⟨x⟩
  obtain ⟨e, he⟩ := h
  refine ⟨(hf.toOpenPartialHomeomorph f).symm.trans e, ?_⟩
  rw [OpenPartialHomeomorph.trans_source]
  exact ⟨by simp, by simpa only [mem_preimage, hf.toOpenPartialHomeomorph_left_inv] using he⟩

/-- Product coordinates. -/
theorem At.prod {x : X} {y : Y} (hx : At x M) (hy : At y N) : At (x, y) (M × N) := by
  obtain ⟨e, he⟩ := hx
  obtain ⟨f, hf⟩ := hy
  exact ⟨e.prod f, he, hf⟩

/-- The identity gives a chart on a model. -/
theorem self (x : X) : At x X := ⟨OpenPartialHomeomorph.refl X, mem_univ _⟩

/-- Invariance of a fixed local model. -/
theorem charts_iff (e : X ≃ₜ Y) : Charts X M ↔ Charts Y M := by
  constructor
  · exact fun h ↦ ⟨fun y ↦ by simpa using (h.out (e.symm y)).map e⟩
  · exact fun h ↦ ⟨fun x ↦ by simpa using (h.out (e x)).map e.symm⟩

/-- A model in dimension n, with or without boundary. -/
def ModelAt (boundary : Bool) (x : X) (n : ℕ) : Prop :=
  if boundary then
    match n with
    | 0 => At x (Fin 0 → ℝ)
    | k + 1 => At x ((Fin k → ℝ) × Ici (0 : ℝ))
  else At x (Fin n → ℝ)

/-- Allow the dimension to vary with the point. -/
class Variable (boundary : Bool) (X : Type*) [TopologicalSpace X] : Prop where
  /-- The chart and its dimension. -/
  out : ∀ x : X, ∃ n, ModelAt boundary x n

/-- One dimension suffices for every chart. -/
class Fixed (boundary : Bool) (X : Type*) [TopologicalSpace X] : Prop where
  /-- A common dimension. -/
  out : ∃ n, ∀ x : X, ModelAt boundary x n

/-- A topological manifold, allowing boundary when specified. -/
def Manifold (boundary : Bool) (X : Type*) [TopologicalSpace X] : Prop :=
  Fixed boundary X ∧ T2Space X ∧ SecondCountableTopology X

variable {b : Bool}

private theorem map_model (e : X ≃ₜ Y) {x : X} {n : ℕ} (h : ModelAt b x n) :
    ModelAt b (e x) n := by
  cases b <;> cases n <;> simp only [ModelAt, Bool.false_eq_true, ↓reduceIte] at h ⊢ <;>
    exact h.map e

private theorem var_map (e : X ≃ₜ Y) (h : Variable b X) : Variable b Y := by
  constructor
  intro y
  obtain ⟨x, rfl⟩ := e.surjective y
  obtain ⟨n, hn⟩ := h.out x
  exact ⟨n, map_model e hn⟩

private theorem fixed_map (e : X ≃ₜ Y) (h : Fixed b X) : Fixed b Y := by
  obtain ⟨n, hn⟩ := h.out
  refine ⟨n, fun y ↦ ?_⟩
  obtain ⟨x, rfl⟩ := e.surjective y
  exact map_model e (hn x)

/-- Homeomorphisms preserve local charts of varying dimensions. -/
theorem variable_iff (e : X ≃ₜ Y) : Variable b X ↔ Variable b Y :=
  ⟨var_map e, var_map e.symm⟩

/-- Homeomorphisms preserve a common chart dimension. -/
theorem fixed_iff (e : X ≃ₜ Y) : Fixed b X ↔ Fixed b Y :=
  ⟨fixed_map e, fixed_map e.symm⟩

/-- Manifold conditions are invariant. -/
theorem manifold_iff (e : X ≃ₜ Y) : Manifold b X ↔ Manifold b Y :=
  and_congr (fixed_iff e)
    (and_congr (Homeomorph.t2Space_iff e) (Homeomorph.secondCountableTopology_iff e))

/-- A common chart dimension is sufficient pointwise. -/
theorem Fixed.variable (h : Fixed b X) : Variable b X := by
  obtain ⟨n, hn⟩ := h.out
  exact ⟨fun x ↦ ⟨n, hn x⟩⟩

private theorem local_metric [MetrizableSpace M] {x : X} (h : At x M) :
    ∃ s ∈ 𝓝 x, MetrizableSpace s := by
  obtain ⟨e, he⟩ := h
  exact ⟨_, e.open_source.mem_nhds he, e.toHomeomorphSourceTarget.isEmbedding.metrizableSpace⟩

/-- All the models are metrizable. -/
theorem Variable.local_metric_space (h : Variable b X) : LocallyMetrizableSpace X := by
  constructor
  intro x
  obtain ⟨n, hn⟩ := h.out x
  cases b <;> cases n <;> simp only [ModelAt, Bool.false_eq_true, ↓reduceIte] at hn <;>
    exact local_metric hn

/-- Real charts are one-dimensional. -/
theorem real_fixed (h : Charts X ℝ) : Fixed false X :=
  ⟨1, fun x ↦ (h.out x).change (_root_.Homeomorph.funUnique (Fin 1) ℝ).symm⟩

/-- The real line has a global chart. -/
theorem line : Charts ℝ ℝ := ⟨self⟩

/-- The plane has two real coordinates. -/
theorem plane : Fixed false (ℝ × ℝ) :=
  ⟨2, fun x ↦ (self x).change _root_.Homeomorph.finTwoArrow.symm⟩

/-- Two factors with line charts give a common dimension of two. -/
theorem prod_line (hx : Charts X ℝ) (hy : Charts Y ℝ) : Fixed false (X × Y) :=
  ⟨2, fun p ↦ ((hx.out p.1).prod (hy.out p.2)).change _root_.Homeomorph.finTwoArrow.symm⟩

/-- Replacing a point by several origins preserves any local model on a T₁ space. -/
theorem origins [T1Space X] {p : X} {I : Type*} (h : Charts X M) :
    Charts (WithOrigins X p I) M := by
  constructor
  intro y
  obtain ⟨⟨i, x⟩, rfl⟩ := Quotient.exists_rep y
  exact (h.out x).push (WithOrigins.isOpenEmbedding_chart i)

/-- The sheets of a line with several origins are line charts. -/
theorem line_origins {I : Type*} : Charts (WithOrigins ℝ 0 I) ℝ :=
  origins line

/-- Each point has its own real chart. -/
theorem everywhere : Charts EverywhereDoubledLine ℝ := by
  constructor
  intro x
  simpa using (self (EverywhereDoubledLine.coord x)).push
    (EverywhereDoubledLine.isOpenEmbedding_chart x)

/-- Manifold conditions assemble from the three defining properties. -/
theorem manifold (h : Fixed b X) [T2Space X] [SecondCountableTopology X] :
    Manifold b X := ⟨h, inferInstance, inferInstance⟩

/-- A manifold has a fixed chart dimension. -/
theorem dimension (h : Manifold b X) : Fixed b X := h.1

/-- A manifold is Hausdorff. -/
theorem hausdorff (h : Manifold b X) : T2Space X := h.2.1

/-- A manifold has a countable base. -/
theorem countable_base (h : Manifold b X) : SecondCountableTopology X := h.2.2

/-- The closed half-line is the boundary model in dimension one. -/
theorem half_fixed (h : Charts X (Ici (0 : ℝ))) : Fixed true X :=
  ⟨1, fun x ↦ (h.out x).change
    (_root_.Homeomorph.uniqueProd (Fin 0 → ℝ) (Ici (0 : ℝ))).symm⟩

/-- Products with a closed half-line chart. -/
theorem prod_half (hx : Charts X ℝ) (hy : Charts Y (Ici (0 : ℝ))) :
    Fixed true (X × Y) :=
  ⟨2, fun p ↦ ((hx.out p.1).change (_root_.Homeomorph.funUnique (Fin 1) ℝ).symm).prod
    (hy.out p.2)⟩

/-- The half-open interval is a copy of the whole model. -/
theorem half_open : Charts (Ico (0 : ℝ) 1) (Ici (0 : ℝ)) :=
  ⟨fun x ↦ (self x).change HalfOpenInterval.homeomorphIci⟩

private theorem from_charts [ChartedSpace M X] (x : X) : At x M :=
  ⟨chartAt M x, mem_chart_source M x⟩

private noncomputable def coords (n : ℕ) :
    EuclideanSpace ℝ (Fin n) ≃ₜ (Fin n → ℝ) :=
  (PiLp.continuousLinearEquiv 2 ℝ (fun _ : Fin n ↦ ℝ)).toHomeomorph

/-- Stereographic coordinates on the sphere. -/
theorem sphere : Fixed false (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
  ⟨2, fun x ↦ (from_charts (M := EuclideanSpace ℝ (Fin 2)) x).change (coords 2)⟩

/-- Stereographic coordinates on the circle. -/
theorem circle : Charts Circle ℝ := by
  apply (charts_iff Circle.sphereHomeomorph).mp
  exact ⟨fun x ↦ (from_charts (M := EuclideanSpace ℝ (Fin 1)) x).change
    ((coords 1).trans (_root_.Homeomorph.funUnique (Fin 1) ℝ))⟩

/-- Each sheet is an open copy of the circle. -/
theorem circle_origins : Charts CircleTwoOrigins ℝ := origins circle

open CWManifolds in
/-- Translate the standard affine chart using homogeneity. -/
theorem projective : Fixed false RealProjectivePlane := by
  let e := rp2OpenUHomeomorph.trans (coords 2)
  let p := e.symm 0
  have hp := ((self p).change e).push isOpen_rp2OpenU.isOpenEmbedding_subtypeVal
  refine ⟨2, fun x ↦ ?_⟩
  obtain ⟨f, hf⟩ := realProjectivePlane_homogeneous.out p.val x
  rw [← hf]
  exact hp.map f

/-- A singleton has dimension zero. -/
theorem point : Fixed false Unit :=
  ⟨0, fun x ↦ (self x).change (_root_.Homeomorph.homeomorphOfUnique _ _)⟩

/-- The two summands need not have the same dimension. -/
theorem sum (hx : Variable b X) (hy : Variable b Y) : Variable b (X ⊕ Y) := by
  constructor
  rintro (x | y)
  · obtain ⟨n, hn⟩ := hx.out x
    refine ⟨n, ?_⟩
    cases b <;> cases n <;> simp only [ModelAt, Bool.false_eq_true, ↓reduceIte] at hn ⊢ <;>
      exact hn.push .inl
  · obtain ⟨n, hn⟩ := hy.out y
    refine ⟨n, ?_⟩
    cases b <;> cases n <;> simp only [ModelAt, Bool.false_eq_true, ↓reduceIte] at hn ⊢ <;>
      exact hn.push .inr

private theorem interval_chart {L : Type*} [LinearOrder L] [TopologicalSpace L]
    [OrderTopology L] {a x c : L} (hx : x ∈ Ioo a c)
    (e : Icc a c ≃o Icc (0 : ℝ) 1) : At x ℝ := by
  have : Fact (a ≤ c) := ⟨(hx.1.trans hx.2).le⟩
  have : Fact ((0 : ℝ) ≤ 1) := ⟨zero_le_one⟩
  let i (z : Ioo a c) : Icc a c := ⟨z, z.property.1.le, z.property.2.le⟩
  let f (z : Ioo a c) : Ioo (0 : ℝ) 1 :=
    ⟨e (i z), by
      have hl := e.strictMono (show ⊥ < i z from z.property.1)
      have hr := e.strictMono (show i z < ⊤ from z.property.2)
      rw [e.map_bot] at hl
      rw [e.map_top] at hr
      exact ⟨hl, hr⟩⟩
  have hm : StrictMono f := fun _ _ h ↦ e.strictMono h
  have hs : Function.Surjective f := by
    intro y
    let t : Icc (0 : ℝ) 1 := ⟨y, y.property.1.le, y.property.2.le⟩
    have hl := e.symm.strictMono (show ⊥ < t from y.property.1)
    have hr := e.symm.strictMono (show t < ⊤ from y.property.2)
    rw [e.symm.map_bot] at hl
    rw [e.symm.map_top] at hr
    refine ⟨⟨(e.symm t).val, hl, hr⟩, Subtype.ext ?_⟩
    exact congrArg (fun z : Icc (0 : ℝ) 1 ↦ z.val) (e.apply_symm_apply t)
  let g := (hm.orderIsoOfSurjective f hs).toHomeomorph
  let z : Ioo a c := ⟨x, hx⟩
  have hz := At.pull (x := g z) isOpen_Ioo.isOpenEmbedding_subtypeVal (self (g z).val)
  have h : At z ℝ := by simpa using hz.map g.symm
  exact h.push isOpen_Ioo.isOpenEmbedding_subtypeVal

/-- Around every point choose an interval with countable dense order. -/
theorem long_line : Charts LongLine ℝ := by
  constructor
  intro x
  obtain ⟨a, ha⟩ := exists_lt x
  obtain ⟨c, hc⟩ := exists_gt x
  obtain ⟨_, hd, hd'⟩ := LongLine.exists_countable_dense a c
  obtain ⟨e⟩ := nonempty_orderIso_Icc_of_countable_dense (ha.trans hc) hd hd'
  exact interval_chart ⟨ha, hc⟩ e

/-- The open long ray is open in the long line. -/
theorem open_long_ray : Charts OpenLongRay ℝ :=
  ⟨fun x ↦ At.pull (x := x) LongLine.isOpenEmbedding_ofOpenLongRay (long_line.out _)⟩

private theorem half_at {x : unitInterval} (hx : x < 1) : At x (Ici (0 : ℝ)) := by
  let f (p : Iio (1 : unitInterval)) : Ico (0 : ℝ) 1 := ⟨p.val, p.val.property.1, p.property⟩
  have hm : StrictMono f := fun _ _ h ↦ h
  have hs : Function.Surjective f := fun p ↦
    ⟨⟨⟨p, p.property.1, p.property.2.le⟩, p.property.2⟩, rfl⟩
  let e := (hm.orderIsoOfSurjective f hs).toHomeomorph
  exact ((self (⟨x, hx⟩ : Iio (1 : unitInterval))).change
    (e.trans HalfOpenInterval.homeomorphIci)).push isOpen_Iio.isOpenEmbedding_subtypeVal

/-- Reversing the interval supplies a chart at its right endpoint. -/
theorem interval : Charts unitInterval (Ici (0 : ℝ)) := by
  constructor
  intro x
  rcases (show x ≤ 1 from x.property.2).eq_or_lt with rfl | hx
  · have h := (half_at (show (0 : unitInterval) < 1 from zero_lt_one)).map
      unitInterval.symmHomeomorph
    simpa using h
  · exact half_at hx

/-- Each sheet is a copy of the unit interval. -/
theorem telophase : Charts Telophase (Ici (0 : ℝ)) := origins interval

/-- Initial open segments of the long ray are half-open real intervals. -/
theorem long_ray : Charts LongRay (Ici (0 : ℝ)) := by
  constructor
  intro x
  obtain ⟨c, hc⟩ := exists_gt x
  obtain ⟨_, hd, hd'⟩ := LongRay.exists_countable_dense ⊥ c
  obtain ⟨e⟩ := nonempty_orderIso_Icc_of_countable_dense (bot_le.trans_lt hc) hd hd'
  have : Fact ((⊥ : LongRay) ≤ c) := ⟨bot_le⟩
  have : Fact ((0 : ℝ) ≤ 1) := ⟨zero_le_one⟩
  let i (z : Iio c) : Icc (⊥ : LongRay) c := ⟨z, bot_le, z.property.le⟩
  let f (z : Iio c) : Ico (0 : ℝ) 1 :=
    ⟨e (i z), (e (i z)).property.1, by
      have hr := e.strictMono (show i z < ⊤ from z.property)
      rw [e.map_top] at hr
      exact hr⟩
  have hm : StrictMono f := fun _ _ h ↦ e.strictMono h
  have hs : Function.Surjective f := by
    intro y
    let t : Icc (0 : ℝ) 1 := ⟨y, y.property.1, y.property.2.le⟩
    have hr := e.symm.strictMono (show t < ⊤ from y.property.2)
    rw [e.symm.map_top] at hr
    refine ⟨⟨(e.symm t).val, hr⟩, Subtype.ext ?_⟩
    exact congrArg (fun z : Icc (0 : ℝ) 1 ↦ z.val) (e.apply_symm_apply t)
  let g := (hm.orderIsoOfSurjective f hs).toHomeomorph
  exact ((self (⟨x, hc⟩ : Iio c)).change
    (g.trans HalfOpenInterval.homeomorphIci)).push isOpen_Iio.isOpenEmbedding_subtypeVal

end TopologyByExample.LocalModels

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.IncidenceRealisation
section _Consolidated_004

/-!
# Shared facts for realising profiles with incidence spaces

Products reflect failures of the Hausdorff property and of compactness to
their factors. A uniquely homogeneous product with an uncountable factor has
uncountably many homeomorphisms. A nondiscrete separable uniquely homogeneous
space is not countable dense homogeneous, while a space with a nonseparable
factor is countable dense homogeneous vacuously.

For incidence spaces we record the presentation of the homeomorphisms of the
cofinite block topology with no extra points, the torsion of the Boolean
model, an element of the cyclic model different from its inverse, and
cardinality instances for the spaces involved.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample.HomeoGroups

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- A product with a nonempty second factor is not Hausdorff when its first factor is not. -/
theorem not_t2Space_prod_of_left [Nonempty Y] (h : ¬ T2Space X) : ¬ T2Space (X × Y) := by
  intro ht
  obtain ⟨y⟩ := ‹Nonempty Y›
  exact h (isEmbedding_prodMkLeft y).t2Space

/-- A product with a nonempty first factor is not Hausdorff when its second factor is not. -/
theorem not_t2Space_prod_of_right [Nonempty X] (h : ¬ T2Space Y) : ¬ T2Space (X × Y) := by
  intro ht
  obtain ⟨x⟩ := ‹Nonempty X›
  exact h (isEmbedding_prodMkRight x).t2Space

/-- A product with a nonempty second factor is not compact when its first factor is not. -/
theorem not_compactSpace_prod_of_left [Nonempty Y] (h : ¬ CompactSpace X) :
    ¬ CompactSpace (X × Y) := by
  intro hc
  obtain ⟨y⟩ := ‹Nonempty Y›
  have he : Prod.fst '' (univ : Set (X × Y)) = univ :=
    eq_univ_of_forall fun x ↦ ⟨(x, y), trivial, rfl⟩
  exact h ⟨he ▸ isCompact_univ.image continuous_fst⟩

/-- A product with a nonempty first factor is not compact when its second factor is not. -/
theorem not_compactSpace_prod_of_right [Nonempty X] (h : ¬ CompactSpace Y) :
    ¬ CompactSpace (X × Y) := by
  intro hc
  obtain ⟨x⟩ := ‹Nonempty X›
  have he : Prod.snd '' (univ : Set (X × Y)) = univ :=
    eq_univ_of_forall fun y ↦ ⟨(x, y), trivial, rfl⟩
  exact h ⟨he ▸ isCompact_univ.image continuous_snd⟩

/-- A uniquely homogeneous product with an uncountable first factor has uncountably many
homeomorphisms. -/
theorem not_countableHomeomorphismGroup_prod [Uncountable X] [Nonempty Y]
    [UniquelyHomogeneousSpace (X × Y)] : ¬ CountableHomeomorphismGroup (X × Y) := by
  intro hc
  have := hc.out
  obtain ⟨p⟩ := (inferInstance : Nonempty (X × Y))
  have hs : Function.Surjective (fun f : X × Y ≃ₜ X × Y ↦ (f p).1) := by
    intro x
    obtain ⟨f, hf, _⟩ := UniquelyHomogeneousSpace.out p (x, p.2)
    exact ⟨f, congrArg Prod.fst hf⟩
  exact not_countable hs.countable

/-- A separable uniquely homogeneous space that is not Hausdorff is not countable dense
homogeneous. -/
theorem not_cdh_of_separable_of_not_t2 {Z : Type} [TopologicalSpace Z]
    [UniquelyHomogeneousSpace Z] (ht : ¬ T2Space Z) [SeparableSpace Z] :
    ¬ CountableDenseHomogeneousSpace Z := by
  intro _
  have : DiscreteTopology Z := separable_cdh_uniquelyHomogeneous_discrete
  exact ht inferInstance

/-- A product whose first factor is not separable has no countable dense subset, so it is
countable dense homogeneous vacuously. -/
theorem cdh_prod_of_not_separable_left [Nonempty Y] (hs : ¬ SeparableSpace X) :
    CountableDenseHomogeneousSpace (X × Y) := by
  constructor
  intro D _ hc hd _ _
  have : SeparableSpace (X × Y) := ⟨D, hc, hd⟩
  obtain ⟨y⟩ := ‹Nonempty Y›
  have hf : Function.Surjective (Prod.fst : X × Y → X) := fun x ↦ ⟨(x, y), rfl⟩
  exact (hs (hf.denseRange.separableSpace continuous_fst)).elim

end TopologyByExample.HomeoGroups

namespace TopologyByExample.Spaces.Incidence

/-- Every element of the Boolean model has order dividing two. -/
theorem boolean_torsion (g : boolean.G) : ∃ n : ℕ, 0 < n ∧ g ^ n = 1 :=
  ⟨2, by decide, by rw [sq]; simpa only [boolean_inv g] using inv_mul_cancel g⟩

/-- The cyclic model has an element different from its inverse. -/
theorem cyclic_exists_inv_ne : ∃ a : cyclic.G, a⁻¹ ≠ a := by
  obtain ⟨g, hg⟩ := cyclic_order
  exact ⟨g, fun he ↦ hg 2 (by decide) (by rw [sq]; simpa only [he] using inv_mul_cancel g)⟩

namespace Model

/-- The homeomorphisms of the cofinite block topology, presented as translations with no
extra points. -/
def coreAction (M : Model) : M.TranslationAction (Fin 0) M.Y where
  core := id
  extra := Fin.elim0
  core_inj := Function.injective_id
  extra_inj := fun i ↦ Fin.elim0 i
  cases y := .inl ⟨y, rfl⟩
  lift f _ := f
  lift_core _ _ _ := rfl
  lift_extra _ _ i := Fin.elim0 i
  exists_lift e := ⟨e, 1, rfl⟩

/-- The cofinite block space of a model is infinite. -/
instance infinite_Y (M : Model) : Infinite M.Y := inferInstanceAs (Infinite M.X)

/-- The ultrafilter block space with no extra points is countable. -/
instance countable_W_zero (M : Model) : Countable (M.W (Fin 0)) := by
  have h : Function.Surjective (M.coreW (Fin 0)) := by
    intro z
    rcases M.casesW (Fin 0) z with ⟨y, rfl⟩ | ⟨i, _⟩
    · exact ⟨y, rfl⟩
    exact Fin.elim0 i
  exact h.countable

/-- Every homeomorphism of the cofinite block space is a left translation. -/
theorem leftY_surjective (M : Model) : Function.Surjective M.leftY := by
  intro f
  obtain ⟨a, ha⟩ := M.shiftY f
  exact ⟨a, Homeomorph.ext fun x ↦ (ha x).symm⟩

/-- The cofinite block space has countably many homeomorphisms. -/
theorem countableHomeomorphismGroup_Y (M : Model) : CountableHomeomorphismGroup M.Y :=
  ⟨M.leftY_surjective.countable⟩

/-- The cofinite block space is not countable dense homogeneous. -/
theorem not_cdh_Y (M : Model) : ¬ CountableDenseHomogeneousSpace M.Y := by
  have := M.sharpY
  exact HomeoGroups.not_cdh_of_separable_of_not_t2 M.notT2Y

/-- The homeomorphism group of the cofinite block space is torsion when the group is. -/
theorem torsion_Y (M : Model) (h : ∀ g : M.G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1) :
    TorsionHomeomorphismGroup M.Y := by
  constructor
  intro f
  obtain ⟨a, rfl⟩ := M.leftY_surjective f
  exact (torsion M.sharp h).out (left M.S a)

/-- The homeomorphism group of the cofinite block space is abelian when the group is. -/
theorem abelian_Y (M : Model) (h : ∀ a b : M.G, a * b = b * a) :
    AbelianHomeomorphismGroup M.Y := by
  constructor
  intro f g
  obtain ⟨a, rfl⟩ := M.leftY_surjective f
  obtain ⟨b, rfl⟩ := M.leftY_surjective g
  exact Homeomorph.ext fun x ↦ DFunLike.congr_fun ((M.comm h).out (left M.S a) (left M.S b)) x

/-- The ultrafilter block space with no extra points is not countable dense homogeneous. -/
theorem not_cdh_W_zero (M : Model) : ¬ CountableDenseHomogeneousSpace (M.W (Fin 0)) := by
  have := (M.actionW (Fin 0)).sharp
  exact HomeoGroups.not_cdh_of_separable_of_not_t2 (M.notT2W (Fin 0))

end Model

end TopologyByExample.Spaces.Incidence

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.LiphamSeedProfiles
section _Consolidated_005

/-!
# Seed profile completions for Lipham spaces

Completes the 19-property Lipham-space profiles of `UltrafilterTopology (Filter.hyperfilter ℕ)`
(homogeneous) and `CompactUltrafilterTopology` (not first countable, not homogeneous).

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- Having no dispersion point is invariant under homeomorphism. -/
theorem Homeomorph.not_hasDispersionPoint_iff {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] (e : X ≃ₜ Y) :
    ¬ HasDispersionPoint X ↔ ¬ HasDispersionPoint Y :=
  not_congr (Homeomorph.hasDispersionPoint_iff e)

end TopologyByExample

namespace TopologyByExample.LiphamSpaces

/-- Any transposition of two points in the free ultrafilter topology preserves the ultrafilter
and is therefore an autohomeomorphism. Hence the space is homogeneous. -/
theorem freeUltrafilter_homogeneous :
    HomogeneousSpace (UltrafilterTopology (Filter.hyperfilter ℕ)) := by
  classical
  refine ⟨fun x y ↦ ?_⟩
  let e : UltrafilterTopology (Filter.hyperfilter ℕ) ≃
      UltrafilterTopology (Filter.hyperfilter ℕ) := Equiv.swap x y
  have hmem : ∀ s : Set (UltrafilterTopology (Filter.hyperfilter ℕ)),
      s ∈ UltrafilterTopology.filter (Filter.hyperfilter ℕ) →
        e ⁻¹' s ∈ UltrafilterTopology.filter (Filter.hyperfilter ℕ) := by
    intro s hs
    have hcof : ({x, y}ᶜ : Set (UltrafilterTopology (Filter.hyperfilter ℕ))) ∈
        UltrafilterTopology.filter (Filter.hyperfilter ℕ) := by
      have hfin : ({x, y} : Set (UltrafilterTopology (Filter.hyperfilter ℕ))).Finite :=
        (finite_singleton x).union (finite_singleton y)
      exact (UltrafilterTopology.filter (Filter.hyperfilter ℕ)).compl_mem_iff_notMem.mpr
        (UltrafilterTopology.notMem_filter_of_finite hyperfilter_le_cofinite hfin)
    refine Filter.mem_of_superset (Filter.inter_mem hs hcof) fun z ⟨hzs, hzc⟩ ↦ ?_
    have hzx : z ≠ x := fun h ↦ hzc (by simp [h])
    have hzy : z ≠ y := fun h ↦ hzc (by simp [h])
    change e z ∈ s
    simpa [e, Equiv.swap_apply_of_ne_of_ne hzx hzy] using hzs
  have hcont : Continuous e := by
    rw [continuous_def]
    rintro s (hs | rfl)
    · exact Or.inl (hmem s hs)
    · exact Or.inr rfl
  refine ⟨{ e with
    continuous_toFun := hcont
    continuous_invFun := by simpa [e, Equiv.symm_swap] using hcont }, Equiv.swap_apply_left x y⟩

/-- The compactified free ultrafilter topology on `ℕ` is not homogeneous: every open neighbourhood
of `∞` has finite complement, whereas `0` admits an open neighbourhood with infinite complement. -/
theorem compactUltrafilter_not_homogeneous :
    ¬ HomogeneousSpace CompactUltrafilterTopology := by
  intro hhom
  obtain ⟨h, h0⟩ := hhom.out CompactUltrafilterTopology.infty (CompactUltrafilterTopology.nat 0)
  -- Split ℕ into even and odd; one of them lies in hyperfilter ℕ, so its complement is infinite.
  let evens : Set ℕ := {n | Even n}
  have hev_inf : evens.Infinite :=
    Set.infinite_of_injective_forall_mem (f := fun k : ℕ ↦ 2 * k)
      (fun a b hab ↦ by dsimp at hab; omega) (fun k ↦ ⟨k, by omega⟩)
  have hodd_inf : evensᶜ.Infinite :=
    Set.infinite_of_injective_forall_mem (f := fun k : ℕ ↦ 2 * k + 1)
      (fun a b hab ↦ by dsimp at hab; omega) (fun k ⟨m, hm⟩ ↦ by omega)
  have hA : ∃ A : Set ℕ, A ∈ (hyperfilter ℕ : Filter ℕ) ∧ (A ∪ {0})ᶜ.Infinite := by
    rcases (hyperfilter ℕ).mem_or_compl_mem evens with hmem | hmem
    · refine ⟨evens, hmem, hodd_inf.sdiff (finite_singleton 0) |>.mono fun n hn h ↦ ?_⟩
      rcases h with he | rfl
      · exact hn.1 he
      · exact hn.2 rfl
    · refine ⟨evensᶜ, hmem, hev_inf.sdiff (finite_singleton 0) |>.mono fun n hn h ↦ ?_⟩
      rcases h with ho | rfl
      · exact ho hn.1
      · exact hn.2 rfl
  obtain ⟨A, hA_mem, hA_compl_inf⟩ := hA
  let U : Set CompactUltrafilterTopology := CompactUltrafilterTopology.nat '' (A ∪ {0})
  have hU_open : IsOpen U := by
    right
    refine ⟨Filter.mem_of_superset hA_mem fun n hn ↦ ⟨n, Or.inl hn, rfl⟩, fun hinf ↦ ?_⟩
    obtain ⟨n, _, hn⟩ := hinf
    exact (CompactUltrafilterTopology.nat_ne_infty n hn).elim
  have h0U : CompactUltrafilterTopology.nat 0 ∈ U := ⟨0, Or.inr rfl, rfl⟩
  have hpre_open : IsOpen (h ⁻¹' U) := hU_open.preimage h.continuous
  have hinf_pre : CompactUltrafilterTopology.infty ∈ h ⁻¹' U := by
    change h CompactUltrafilterTopology.infty ∈ U
    rw [h0]
    exact h0U
  rcases hpre_open with hemp | ⟨_, hfin_nat⟩
  · exact (Set.eq_empty_iff_forall_notMem.mp hemp _ hinf_pre).elim
  · have hfin_pre : (h ⁻¹' U)ᶜ.Finite := by
      have hsub : (h ⁻¹' U)ᶜ ⊆
          CompactUltrafilterTopology.nat ''
            {n | CompactUltrafilterTopology.nat n ∉ h ⁻¹' U} := by
        intro x hx
        rcases x with ⟨_ | n⟩
        · exact (hx hinf_pre).elim
        · exact ⟨n, hx, rfl⟩
      exact ((hfin_nat hinf_pre).image CompactUltrafilterTopology.nat).subset hsub
    have hfin_U : Uᶜ.Finite := by
      have heq : Uᶜ = h '' (h ⁻¹' U)ᶜ := by
        ext z
        constructor
        · intro hz
          exact ⟨h.symm z, by simpa using hz, h.apply_symm_apply z⟩
        · rintro ⟨w, hw, rfl⟩
          exact hw
      rw [heq]
      exact hfin_pre.image h
    have hnat_inf : (CompactUltrafilterTopology.nat '' (A ∪ {0})ᶜ).Infinite :=
      hA_compl_inf.image CompactUltrafilterTopology.nat_injective.injOn
    have hsub2 : CompactUltrafilterTopology.nat '' (A ∪ {0})ᶜ ⊆ Uᶜ := by
      rintro _ ⟨n, hn, rfl⟩ ⟨m, hm, hnm⟩
      exact hn (CompactUltrafilterTopology.nat_injective hnm ▸ hm)
    exact hnat_inf (hfin_U.subset hsub2)

/-- The free ultrafilter topology on `ℕ` does not have a countably generated neighbourhood filter
at `0`. -/
private theorem freeUltrafilter_not_nhds_countablyGenerated :
    ¬ (𝓝 ((UltrafilterTopology.equivNat (Filter.hyperfilter ℕ)).symm 0)).IsCountablyGenerated := by
  intro hcg
  let e := UltrafilterTopology.equivNat (Filter.hyperfilter ℕ)
  obtain ⟨u, hu_basis, hu_anti⟩ := Filter.exists_antitone_basis (𝓝 (e.symm 0))
  have hex : ∀ k : ℕ, ∃ m : ℕ, k < m ∧ e.symm m ∈ u k := by
    intro k
    have huk : u k ∈ UltrafilterTopology.filter (Filter.hyperfilter ℕ) := by
      obtain ⟨V, hVu, hVopen, h0V⟩ := mem_nhds_iff.mp (hu_basis.mem_of_mem trivial)
      exact Filter.mem_of_superset (UltrafilterTopology.mem_filter_of_isOpen hVopen ⟨_, h0V⟩) hVu
    have hfin : (e.symm '' Set.Iic k).Finite := (Set.finite_Iic k).image e.symm
    have hne : (u k \ e.symm '' Set.Iic k).Nonempty := by
      by_contra hempty
      rw [Set.not_nonempty_iff_eq_empty, Set.sdiff_eq_empty] at hempty
      exact UltrafilterTopology.notMem_filter_of_finite hyperfilter_le_cofinite
        (hfin.subset hempty) huk
    obtain ⟨x, hxu, hxnot⟩ := hne
    refine ⟨e x, ?_, by simpa using hxu⟩
    by_contra hle
    exact hxnot ⟨e x, Nat.le_of_not_lt hle, by simp⟩
  choose seq hseq_gt hseq_mem using hex
  have hrange_inf : (Set.range seq).Infinite := by
    apply Set.infinite_of_not_bddAbove
    rintro ⟨B, hB⟩
    have h1 := hB ⟨B, rfl⟩
    exact not_lt_of_ge h1 (hseq_gt B)
  have htend : Tendsto (fun k ↦ e.symm (seq k)) atTop (𝓝 (e.symm 0)) := by
    rw [hu_basis.tendsto_right_iff]
    intro k _
    filter_upwards [Filter.eventually_ge_atTop k] with j hj
    exact hu_anti hj (hseq_mem j)
  have hcomp : IsCompact (insert (e.symm 0) (Set.range (fun k ↦ e.symm (seq k)))) :=
    htend.isCompact_insert_range
  have hfin : (insert (e.symm 0) (Set.range (fun k ↦ e.symm (seq k)))).Finite :=
    UltrafilterTopology.anticompactSpace_hyperfilter.finite_of_isCompact _ hcomp
  have hfin_range : (Set.range seq).Finite := by
    have hsub : Set.range seq ⊆ e '' insert (e.symm 0) (Set.range (fun k ↦ e.symm (seq k))) := by
      rintro _ ⟨k, rfl⟩
      exact ⟨e.symm (seq k), Or.inr ⟨k, rfl⟩, by simp⟩
    exact (hfin.image e).subset hsub
  exact hrange_inf hfin_range

/-- The compactified free ultrafilter topology on `ℕ` is not first countable: the open subspace
`ℕ` is homeomorphic to the free ultrafilter topology, which is not first countable. -/
theorem compactUltrafilter_not_firstCountable :
    ¬ FirstCountableTopology CompactUltrafilterTopology := by
  intro hfc
  let f : UltrafilterTopology (Filter.hyperfilter ℕ) → CompactUltrafilterTopology :=
    fun n ↦ CompactUltrafilterTopology.nat ((UltrafilterTopology.equivNat _) n)
  have hf_ind : Topology.IsInducing f := by
    rw [Topology.isInducing_iff]
    ext s
    constructor
    · rintro (hs | rfl)
      · refine ⟨CompactUltrafilterTopology.nat '' ((UltrafilterTopology.equivNat _) '' s), ?_, ?_⟩
        · right
          refine ⟨Filter.mem_of_superset (UltrafilterTopology.mem_filter.mp hs) fun n hn ↦
            ⟨n, ⟨(UltrafilterTopology.equivNat _).symm n, hn, by simp⟩, rfl⟩, fun hinf ↦ ?_⟩
          obtain ⟨n, _, hn⟩ := hinf
          exact (CompactUltrafilterTopology.nat_ne_infty n hn).elim
        · ext x
          simp only [mem_preimage, f]
          constructor
          · rintro ⟨n, ⟨y, hy, rfl⟩, hEq⟩
            have hyx := CompactUltrafilterTopology.nat_injective hEq
            exact ((UltrafilterTopology.equivNat _).injective hyx) ▸ hy
          · intro hx
            exact ⟨_, ⟨x, hx, rfl⟩, rfl⟩
      · exact ⟨∅, isOpen_empty, rfl⟩
    · rintro ⟨U, hU, rfl⟩
      rcases hU with rfl | ⟨hU_mem, _⟩
      · exact Or.inr rfl
      · exact Or.inl (UltrafilterTopology.mem_filter.mpr hU_mem)
  have : FirstCountableTopology (UltrafilterTopology (Filter.hyperfilter ℕ)) :=
    hf_ind.firstCountableTopology
  exact freeUltrafilter_not_nhds_countablyGenerated
    (FirstCountableTopology.nhds_generated_countable _)

open T1NonLocallyConnectedBiconnected in
/-- The `nat` inclusion of the free ultrafilter topology into `UltrafilterDoubledRationals` is
inducing. -/
private theorem isInducing_ultrafilterDoubledRationals_nat :
    Topology.IsInducing
      (fun x : UltrafilterTopology (Filter.hyperfilter ℕ) ↦
        (UltrafilterDoubleSpace.nat ((UltrafilterTopology.equivNat _) x) :
          UltrafilterDoubledRationals)) := by
  rw [Topology.isInducing_iff]
  ext s
  constructor
  · rintro (hs | rfl)
    · refine ⟨UltrafilterDoubleSpace.nat '' ((UltrafilterTopology.equivNat _) '' s), ?_, ?_⟩
      · refine ⟨Or.inl ?_, ?_, fun q hq ↦ ?_⟩
        · have heq : UltrafilterDoubleSpace.nat ⁻¹'
              (UltrafilterDoubleSpace.nat '' ((UltrafilterTopology.equivNat _) '' s) :
                Set UltrafilterDoubledRationals) = (UltrafilterTopology.equivNat _) '' s := by
            ext n
            simp
          rw [heq]
          exact Filter.mem_of_superset (UltrafilterTopology.mem_filter.mp hs) fun n hn ↦
            ⟨(UltrafilterTopology.equivNat _).symm n, hn, by simp⟩
        · have heq : UltrafilterDoubleSpace.base ⁻¹'
              (UltrafilterDoubleSpace.nat '' ((UltrafilterTopology.equivNat _) '' s) :
                Set UltrafilterDoubledRationals) = ∅ := by
            ext q
            simp
          rw [heq]
          exact isOpen_empty
        · simp at hq
      · ext x
        simp only [mem_preimage]
        constructor
        · rintro ⟨n, ⟨y, hy, rfl⟩, hEq⟩
          have hyx : y = x := (UltrafilterTopology.equivNat _).injective (by cases hEq; rfl)
          exact hyx ▸ hy
        · intro hx
          exact ⟨_, ⟨x, hx, rfl⟩, rfl⟩
    · exact ⟨∅, isOpen_empty, rfl⟩
  · rintro ⟨U, hU, rfl⟩
    rcases hU.1 with hmem | hemp
    · exact Or.inl (UltrafilterTopology.mem_filter.mpr hmem)
    · exact Or.inr (by
        ext x
        change UltrafilterDoubleSpace.nat ((UltrafilterTopology.equivNat _) x) ∈ U ↔ False
        have : (UltrafilterTopology.equivNat _) x ∈
            (UltrafilterDoubleSpace.nat (U := ℚ)) ⁻¹' U ↔ False := by
          rw [hemp]
          simp
        exact this)

open T1NonLocallyConnectedBiconnected in
/-- The ultrafilter-attached doubled rationals is not first countable: the open subspace `ℕ`
carries the free ultrafilter topology. -/
theorem ultrafilterDoubledRationals_not_firstCountable :
    ¬ FirstCountableTopology UltrafilterDoubledRationals := by
  intro hfc
  have : FirstCountableTopology (UltrafilterTopology (Filter.hyperfilter ℕ)) :=
    isInducing_ultrafilterDoubledRationals_nat.firstCountableTopology
  exact freeUltrafilter_not_nhds_countablyGenerated
    (FirstCountableTopology.nhds_generated_countable _)

open T1NonLocallyConnectedBiconnected in
/-- The ultrafilter-attached doubled rationals is not homogeneous: `base 0` has a countably
generated neighbourhood filter (via the open copy of `ℚ`), whereas `nat 0` does not. -/
theorem ultrafilterDoubledRationals_not_homogeneous :
    ¬ HomogeneousSpace UltrafilterDoubledRationals := by
  intro hhom
  obtain ⟨h, h0⟩ := hhom.out
    (UltrafilterDoubleSpace.nat 0 : UltrafilterDoubledRationals)
    (UltrafilterDoubleSpace.base 0 : UltrafilterDoubledRationals)
  have hbase_emb : Topology.IsOpenEmbedding (UltrafilterDoubleSpace.base (U := ℚ)) := by
    refine Topology.IsOpenEmbedding.of_continuous_injective_isOpenMap ?_
      (fun _ _ h ↦ by cases h; rfl) ?_
    · rw [continuous_def]
      exact fun O hO ↦ hO.2.1
    · intro W hW
      refine ⟨Or.inr (by ext n; simp), ?_, fun q hq ↦ by simp at hq⟩
      have : UltrafilterDoubleSpace.base ⁻¹' (UltrafilterDoubleSpace.base '' W) = W := by
        ext q; simp
      rw [this]
      exact hW
  have :
      (𝓝 (UltrafilterDoubleSpace.base 0 : UltrafilterDoubledRationals)).IsCountablyGenerated := by
    rw [← hbase_emb.map_nhds_eq 0]
    infer_instance
  have : (𝓝 (UltrafilterDoubleSpace.nat 0 : UltrafilterDoubledRationals)).IsCountablyGenerated := by
    have hmap : Filter.map h.symm
        (𝓝 (UltrafilterDoubleSpace.base 0 : UltrafilterDoubledRationals)) =
        𝓝 (UltrafilterDoubleSpace.nat 0 : UltrafilterDoubledRationals) := by
      rw [← h0, h.symm.map_nhds_eq, h.symm_apply_apply]
    rw [← hmap]
    infer_instance
  have hcg_uf :
      (𝓝 ((UltrafilterTopology.equivNat (Filter.hyperfilter ℕ)).symm 0)).IsCountablyGenerated := by
    rw [isInducing_ultrafilterDoubledRationals_nat.nhds_eq_comap]
    simp only [Equiv.apply_symm_apply]
    infer_instance
  exact freeUltrafilter_not_nhds_countablyGenerated hcg_uf

/-- Under CH, the complete metric dispersion-free biconnected space is not homogeneous: non-core
points in a piece admit separable open neighbourhoods (inside the Polish seed), whereas any
obstructing core point meets uncountably many disjoint open piece bulks in every neighbourhood. -/
theorem completeMetricBiconnected_not_homogeneous
    (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ HomogeneousSpace (CompleteMetricBiconnected.Space hCH) := by
  classical
  intro hhom
  open Conj5Complete MetricAmalgam Conj5ThinSeed in
  -- Pick a non-constant colouring χ of Core to obtain an obstructing parametrization Q.
  have hinfCore : Infinite (Conj5Complete.Core) := inferInstance
  obtain ⟨k₀, k₁, hk01⟩ := exists_pair_ne Conj5Complete.Core
  let χ : Conj5Complete.Core → Bool := fun k ↦ decide (k = k₀)
  have hχ : ∃ k ∉ (∅ : Set Conj5Complete.Core), ∃ l ∉ (∅ : Set Conj5Complete.Core), χ k ≠ χ l :=
    ⟨k₀, id, k₁, id, by simp [χ, Ne.symm hk01]⟩
  obtain ⟨Q, hQ⟩ :=
    exists_obstructing_piece hCH actualStripData (∅ : Set Conj5Complete.Core) finite_empty χ hχ
  -- At least one core port k of piece (Q, 0) lies in the closure of the non-port bulk of (Q, 0).
  let i₀ : Conj5Complete.Copies hCH := (Q, (0 : ℝ))
  have hlim : ∃ k : Conj5Complete.Core,
      ∀ ε : ℝ, 0 < ε → ∃ x : Conj5Complete.Piece hCH i₀,
        x ∉ Set.range (Conj5Complete.port hCH i₀) ∧
          dist x (Conj5Complete.port hCH i₀ k) < ε := by
    by_contra! hall
    -- If every port of i₀ had a ball disjoint from non-ports, each port would be isolated in Piece.
    let f : ↥((Conj5Complete.port hCH i₀ '' (∅ : Set Conj5Complete.Core))ᶜ) → Bool :=
      fun x ↦ if h : ∃ k, Conj5Complete.port hCH i₀ k = x.val then χ h.choose else false
    have hf_cont : Continuous f := by
      rw [continuous_iff_continuousAt]
      intro x
      by_cases hx : ∃ k, Conj5Complete.port hCH i₀ k = x.val
      · obtain ⟨k, hk⟩ := hx
        obtain ⟨ε, hε, hball⟩ := hall k
        have hmin : 0 < min ε 1 := lt_min hε zero_lt_one
        have hev : ∀ᶠ y in 𝓝 x, y = x := by
          have hball_open :
              IsOpen ((Subtype.val : ↥((Conj5Complete.port hCH i₀ '' (∅ : Set Conj5Complete.Core))ᶜ)
                → Conj5Complete.Piece hCH i₀) ⁻¹' Metric.ball x.val (min ε 1)) :=
            Metric.isOpen_ball.preimage continuous_subtypeVal
          filter_upwards [hball_open.mem_nhds (Metric.mem_ball_self hmin)] with y hy
          have hy_lt : dist y.val (Conj5Complete.port hCH i₀ k) < ε := by
            rw [hk]
            exact lt_of_lt_of_le (Metric.mem_ball.mp hy) (min_le_left _ _)
          have hy_mem : y.val ∈ Set.range (Conj5Complete.port hCH i₀) := by
            by_contra hnot
            exact not_lt_of_ge (hball y.val hnot) hy_lt
          obtain ⟨l, hl⟩ := hy_mem
          have hkl : l = k := by
            by_contra hne
            have hd1 : dist (Conj5Complete.port hCH i₀ l) (Conj5Complete.port hCH i₀ k) = 1 := by
              rw [(Conj5Complete.isometry_port hCH i₀).dist_eq]
              change (if l = k then (0 : ℝ) else 1) = 1
              simp [hne]
            have hd_lt1 : dist y.val (Conj5Complete.port hCH i₀ k) < 1 := by
              rw [hk]
              exact lt_of_lt_of_le (Metric.mem_ball.mp hy) (min_le_right _ _)
            rw [← hl, hd1] at hd_lt1
            exact lt_irrefl _ hd_lt1
          exact Subtype.ext (hl.symm.trans (hkl ▸ hk))
        exact (continuousAt_const (y := f x)).congr (hev.mono fun y hy ↦ by simp [hy])
      · -- x is outside range (port hCH i₀), which is closed (isometric image of complete Core).
        have hclosed : IsClosed (Set.range (Conj5Complete.port hCH i₀)) :=
          (Conj5Complete.isometry_port hCH i₀).isClosedEmbedding.isClosed_range
        have hopen : IsOpen
            ((Subtype.val : ↥((Conj5Complete.port hCH i₀ '' (∅ : Set Conj5Complete.Core))ᶜ) →
              Conj5Complete.Piece hCH i₀) ⁻¹'
            (Set.range (Conj5Complete.port hCH i₀))ᶜ) :=
          hclosed.isOpen_compl.preimage continuous_subtypeVal
        have hev : ∀ᶠ y in 𝓝 x, f y = false := by
          filter_upwards [hopen.mem_nhds hx] with y hy
          exact dite_eq_right fun h ↦ hy h
        exact continuousAt_const.congr (hev.mono fun y hy ↦ hy.symm)
    have hf_agree : ∀ k : ↥((∅ : Set Conj5Complete.Core)ᶜ),
        f (MetricAmalgam.puncturedPort (Conj5Complete.port hCH) (Conj5Complete.isometry_port hCH)
          i₀ ∅ k) = χ k := by
      intro k
      have hex : ∃ l, Conj5Complete.port hCH i₀ l = Conj5Complete.port hCH i₀ k.val := ⟨k.val, rfl⟩
      change (if h : ∃ l, Conj5Complete.port hCH i₀ l = Conj5Complete.port hCH i₀ k.val then
        χ h.choose else false) = χ k.val
      rw [dite_eq_left hex]
      exact congrArg χ ((Conj5Complete.isometry_port hCH i₀).injective hex.choose_spec)
    exact hQ f hf_cont hf_agree
  obtain ⟨k, hk_lim⟩ := hlim
  -- Pick a non-port point x₀ in the Polish seed of piece i₀.
  obtain ⟨y₀, hy₀⟩ := actualStripData.exists_nonport
  let x₀ : Conj5Complete.Piece hCH i₀ := Conj5CompletePieces.inclusion Q y₀
  have hx₀ : x₀ ∉ Set.range (Conj5Complete.port hCH i₀) :=
    Conj5CompletePieces.inclusion_notMem_range_port Q hy₀
  let c : CompleteMetricBiconnected.Space hCH :=
    MetricAmalgam.core (Conj5Complete.port hCH) (Conj5Complete.isometry_port hCH) k
  let z₀ : CompleteMetricBiconnected.Space hCH :=
    MetricAmalgam.ofPiece (Conj5Complete.port hCH) (Conj5Complete.isometry_port hCH) i₀ x₀
  -- Homogeneity gives an autohomeomorphism sending c to z₀.
  obtain ⟨h, hc⟩ := hhom.out c z₀
  -- The open neighbourhood V = bulk i₀ ∩ ofPiece i₀ '' range UnitSum.inl of z₀ is separable!
  let V₀ : Set (Conj5Complete.Piece hCH i₀) :=
    Set.range (UnitSum.inl : Conj5CompletePieces.Normalized Q → Conj5Complete.Piece hCH i₀) \
      Set.range (Conj5Complete.port hCH i₀)
  let V : Set (CompleteMetricBiconnected.Space hCH) :=
    MetricAmalgam.ofPiece (Conj5Complete.port hCH) (Conj5Complete.isometry_port hCH) i₀ '' V₀
  have hV_open : IsOpen V := by
    have hbulk_open : IsOpen (Set.range (MetricAmalgam.ofPiece (Conj5Complete.port hCH)
        (Conj5Complete.isometry_port hCH) i₀) \
        Set.range (MetricAmalgam.core (Conj5Complete.port hCH)
          (Conj5Complete.isometry_port hCH))) :=
      MetricAmalgam.isOpen_bulk (Conj5Complete.port hCH) (Conj5Complete.isometry_port hCH) i₀
    rw [Metric.isOpen_iff]
    rintro _ ⟨x, ⟨⟨u, rfl⟩, hxnot⟩, rfl⟩
    have hmem_bulk : MetricAmalgam.ofPiece (Conj5Complete.port hCH)
        (Conj5Complete.isometry_port hCH) i₀ (UnitSum.inl u) ∈
        Set.range (MetricAmalgam.ofPiece (Conj5Complete.port hCH)
          (Conj5Complete.isometry_port hCH) i₀) \
        Set.range (MetricAmalgam.core (Conj5Complete.port hCH)
          (Conj5Complete.isometry_port hCH)) := by
      refine ⟨⟨_, rfl⟩, ?_⟩
      rintro ⟨l, hl⟩
      rw [MetricAmalgam.core_eq_ofPiece _ _ i₀ l] at hl
      exact hxnot ⟨l, (MetricAmalgam.isometry_ofPiece _ _ i₀).injective hl⟩
    obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.mp hbulk_open _ hmem_bulk
    refine ⟨min r 1, lt_min hr zero_lt_one, fun w hw ↦ ?_⟩
    have hw_bulk := hball (lt_of_lt_of_le (Metric.mem_ball.mp hw) (min_le_left _ _))
    obtain ⟨⟨x', rfl⟩, hx'nc⟩ := hw_bulk
    have hd1 : dist x' (UnitSum.inl u) < 1 := by
      have := lt_of_lt_of_le (Metric.mem_ball.mp hw) (min_le_right _ _)
      rwa [(MetricAmalgam.isometry_ofPiece _ _ i₀).dist_eq] at this
    rcases x' with ⟨v | d⟩
    · refine ⟨UnitSum.inl v, ⟨⟨v, rfl⟩, ?_⟩, rfl⟩
      rintro ⟨l, hl⟩
      exact hx'nc ⟨l, by rw [MetricAmalgam.core_eq_ofPiece _ _ i₀ l, hl]; rfl⟩
    · have hd_eq :
          dist ({ val := Sum.inr d } : Conj5Complete.Piece hCH i₀) (UnitSum.inl u) = 1 := by
        rw [dist_comm]
        exact UnitSum.dist_inl_inr (X := Conj5CompletePieces.Normalized Q) u d
      rw [hd_eq] at hd1
      exact (lt_irrefl _ hd1).elim
  have hz₀V : z₀ ∈ V :=
    ⟨x₀, ⟨⟨(Conj5CompletePieces.normalizedHomeomorph Q).symm y₀, rfl⟩, hx₀⟩, rfl⟩
  -- V embeds isometrically into `Normalized Q`, which is second countable (Polish).
  have hV_sep : SeparableSpace V := by
    have hpol : PolishSpace actualStripData.Space := inferInstance
    have hnorm_sc : SecondCountableTopology (Conj5CompletePieces.Normalized Q) :=
      (Conj5CompletePieces.normalizedHomeomorph Q).isInducing.secondCountableTopology
    let g : Conj5CompletePieces.Normalized Q → CompleteMetricBiconnected.Space hCH :=
      fun u ↦ MetricAmalgam.ofPiece (Conj5Complete.port hCH) (Conj5Complete.isometry_port hCH)
        i₀ (UnitSum.inl u)
    have hg_iso : Isometry g :=
      (MetricAmalgam.isometry_ofPiece _ _ i₀).comp
        (UnitSum.isometry_inl (fun _ _ ↦ BoundedMetric.dist_le_one _ _))
    have hsub : ∀ w : V, ∃ u : Conj5CompletePieces.Normalized Q, g u = w.val := by
      rintro ⟨_, _, ⟨⟨u, rfl⟩, _⟩, rfl⟩
      exact ⟨u, rfl⟩
    let emb : V → Conj5CompletePieces.Normalized Q := fun w ↦ (hsub w).choose
    have hemb_iso : Isometry emb := by
      rw [isometry_iff_dist_eq]
      intro a b
      rw [← hg_iso.dist_eq, (hsub a).choose_spec, (hsub b).choose_spec]
      rfl
    have : SecondCountableTopology V :=
      @Topology.IsInducing.secondCountableTopology _ _ _ _ _ hnorm_sc
        hemb_iso.isUniformInducing.isInducing
    infer_instance
  -- Pull back V along h to get a separable open neighbourhood U = h ⁻¹' V of c.
  let U : Set (CompleteMetricBiconnected.Space hCH) := h ⁻¹' V
  have hU_open : IsOpen U := hV_open.preimage h.continuous
  have hcU : c ∈ U := by change h c ∈ V; rw [hc]; exact hz₀V
  have : SeparableSpace U := by
    let eU : U ≃ₜ V :=
      { toFun := fun w ↦ ⟨h w.val, w.property⟩
        invFun := fun w ↦ ⟨h.symm w.val, by change h (h.symm w.val) ∈ V; simp [w.property]⟩
        left_inv := fun w ↦ Subtype.ext (h.symm_apply_apply w.val)
        right_inv := fun w ↦ Subtype.ext (h.apply_symm_apply w.val)
        continuous_toFun := (h.continuous.comp continuous_subtypeVal).subtype_mk fun w ↦ w.property
        continuous_invFun := (h.symm.continuous.comp continuous_subtypeVal).subtype_mk fun w ↦ by
          change h (h.symm w.val) ∈ V
          simp [w.property] }
    exact eU.symm.surjective.denseRange.separableSpace eU.symm.continuous
  -- Yet U contains an open ball B(c, ε) that meets bulk (Q, r) for every r : ℝ!
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hU_open c hcU
  obtain ⟨x_near, hx_near_not, hx_near_dist⟩ := hk_lim ε hε
  let W (r : ℝ) : Set U :=
    (Subtype.val : U → CompleteMetricBiconnected.Space hCH) ⁻¹'
      (Set.range (MetricAmalgam.ofPiece (Conj5Complete.port hCH)
        (Conj5Complete.isometry_port hCH) (Q, r)) \
      Set.range (MetricAmalgam.core (Conj5Complete.port hCH)
        (Conj5Complete.isometry_port hCH)))
  have hW_open : ∀ r : ℝ, IsOpen (W r) := fun r ↦
    (MetricAmalgam.isOpen_bulk (Conj5Complete.port hCH) (Conj5Complete.isometry_port hCH)
      (Q, r)).preimage continuous_subtypeVal
  have hW_ne : ∀ r : ℝ, (W r).Nonempty := by
    intro r
    let w : CompleteMetricBiconnected.Space hCH :=
      MetricAmalgam.ofPiece (Conj5Complete.port hCH) (Conj5Complete.isometry_port hCH) (Q, r) x_near
    have hw_in_ball : w ∈ Metric.ball c ε := by
      rw [Metric.mem_ball]
      change dist (MetricAmalgam.ofPiece (Conj5Complete.port hCH)
        (Conj5Complete.isometry_port hCH) (Q, r) x_near)
        (MetricAmalgam.core (Conj5Complete.port hCH) (Conj5Complete.isometry_port hCH) k) < ε
      rw [MetricAmalgam.core_eq_ofPiece _ _ (Q, r) k,
        (MetricAmalgam.isometry_ofPiece _ _ (Q, r)).dist_eq]
      exact hx_near_dist
    refine ⟨⟨w, hball hw_in_ball⟩, ⟨⟨x_near, rfl⟩, ?_⟩⟩
    rintro ⟨l, hl⟩
    rw [MetricAmalgam.core_eq_ofPiece _ _ (Q, r) l] at hl
    exact hx_near_not ⟨l, (MetricAmalgam.isometry_ofPiece _ _ (Q, r)).injective hl⟩
  have hW_disj : Pairwise (fun r₁ r₂ : ℝ ↦ Disjoint (W r₁) (W r₂)) := by
    intro r₁ r₂ hne
    have hcop : ((Q, r₁) : Conj5Complete.Copies hCH) ≠ (Q, r₂) := fun h ↦ hne (congrArg Prod.snd h)
    exact (MetricAmalgam.pairwise_disjoint_bulk (Conj5Complete.port hCH)
      (Conj5Complete.isometry_port hCH) hcop).preimage Subtype.val
  have hR_cnt : Countable ℝ := hW_disj.countable_of_isOpen_disjoint hW_open hW_ne
  exact not_countable hR_cnt

end TopologyByExample.LiphamSpaces

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.MetricRealcompactness
section _Consolidated_006

/-!
# Realcompactness of metrizable spaces below the first measurable cardinal

The metrizable case of the Katětov–Shirota theorem follows by using a σ-discrete
basis. See also Garrido and Meroño, *The Samuel realcompactification of a metric
space*, §5, for the realcompactness criterion in the absence of measurable cardinals.

A real-convergent ultrafilter on a metrizable space selects a closed subset of a member of
every countable open cover. Applying this to a σ-discrete basis reduces the question of
convergence to countable completeness of an ultrafilter on the set of basis elements.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Filter Set TopologicalSpace Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {F : Ultrafilter X}

/-- The image of a real-convergent ultrafilter under a continuous map into a metric space
cannot converge to a point outside the image, by taking reciprocal distance to that point. -/
private theorem RealConvergent.mem_range_of_tendsto (hF : RealConvergent (F : Filter X))
    {Y : Type*} [TopologicalSpace Y] [MetrizableSpace Y] {f : X → Y} {y : Y}
    (hf : Continuous f) (h : Tendsto f (F : Filter X) (𝓝 y)) : y ∈ range f := by
  let := metrizableSpaceMetric Y
  by_contra hn
  have hd : ∀ x, dist (f x) y ≠ 0 := fun x ↦ dist_ne_zero.mpr fun he ↦ hn ⟨x, he⟩
  have ht : Tendsto (fun x ↦ dist (f x) y) (F : Filter X) (𝓝 0) := by
    simpa only [dist_self] using h.dist (tendsto_const_nhds (x := y))
  obtain ⟨z, hz⟩ := hF ⟨fun x ↦ (dist (f x) y)⁻¹, (hf.dist continuous_const).inv₀ hd⟩
  have hzero := ht.mul hz
  change Tendsto (fun x ↦ dist (f x) y * (dist (f x) y)⁻¹) _ _ at hzero
  simp only [mul_inv_cancel₀ (hd _), zero_mul] at hzero
  exact one_ne_zero (tendsto_nhds_unique tendsto_const_nhds hzero)

variable [MetrizableSpace X]

/-- In a countable open cover, some member contains a closed member of any given
real-convergent ultrafilter. -/
theorem RealConvergent.exists_closed_of_countable_cover (hF : RealConvergent (F : Filter X))
    {ι : Type*} [Countable ι] (W : ι → Set X) (ho : ∀ i, IsOpen (W i))
    (hc : ∀ x, ∃ i, x ∈ W i) : ∃ i D, IsClosed D ∧ D ∈ F ∧ D ⊆ W i := by
  classical
  let := metrizableSpaceMetric X
  by_cases hall : ∃ i, W i = univ
  · obtain ⟨i, hi⟩ := hall
    exact ⟨i, univ, isClosed_univ, univ_mem, hi.ge⟩
  have hne (i : ι) : (W i)ᶜ.Nonempty := nonempty_compl.mpr fun h ↦ hall ⟨i, h⟩
  let f (i : ι) : C(X, ℝ) :=
    ⟨fun x ↦ Metric.infDist x (W i)ᶜ, Metric.continuous_infDist_pt _⟩
  have hpos (i : ι) (x : X) : x ∈ W i ↔ 0 < f i x := by
    simpa [f] using (ho i).isClosed_compl.notMem_iff_infDist_pos (x := x) (hne i)
  choose z hz using fun i ↦ hF (f i)
  obtain ⟨x, hx⟩ := hF.mem_range_of_tendsto (continuous_pi fun i ↦ (f i).continuous)
    (tendsto_pi_nhds.mpr hz)
  obtain ⟨i, hi⟩ := hc x
  have ha : 0 < z i := (congrFun hx i) ▸ (hpos i x).mp hi
  refine ⟨i, f i ⁻¹' Ici (z i / 2), isClosed_Ici.preimage (f i).continuous,
    hz i (Ici_mem_nhds (half_lt_self ha)), fun y hy ↦ ?_⟩
  exact (hpos i y).mpr ((half_pos ha).trans_le hy)

/-- A map locally constant on a closed member of the ultrafilter pushes it to a
countably complete ultrafilter. -/
private theorem RealConvergent.countableInterFilter_map (hF : RealConvergent (F : Filter X))
    {Y : Type*} (g : X → Y) {D : Set X} (hD : D ∈ F)
    (ho : ∀ s : Set Y, IsOpen (Dᶜ ∪ g ⁻¹' s)) :
    CountableInterFilter (F.map g : Filter Y) := by
  classical
  constructor
  intro S hS hm
  have : Countable S := hS
  let V : Option S → Set Y
    | none => ⋂₀ S
    | some s => (s.val)ᶜ
  have hc (x : X) : ∃ i, x ∈ Dᶜ ∪ g ⁻¹' V i := by
    by_cases hx : g x ∈ ⋂₀ S
    · exact ⟨none, Or.inr hx⟩
    · rw [mem_sInter] at hx
      push Not at hx
      obtain ⟨s, hs, hxs⟩ := hx
      exact ⟨some ⟨s, hs⟩, Or.inr hxs⟩
  obtain ⟨i, A, -, hA, hsub⟩ := hF.exists_closed_of_countable_cover
    (fun i ↦ Dᶜ ∪ g ⁻¹' V i) (fun i ↦ ho (V i)) hc
  have hv : V i ∈ F.map g := Ultrafilter.mem_map.mpr
    (mem_of_superset (inter_mem hA hD) fun _ hx ↦ (hsub hx.1).resolve_left (not_not.mpr hx.2))
  cases i with
  | none => exact hv
  | some s => exact (Ultrafilter.compl_mem_iff_notMem.mp hv (hm s s.property)).elim

/-- A metrizable space of cardinality below every measurable cardinal is realcompact. -/
theorem realcompactSpace_of_metrizable_of_belowMeasurable (hX : BelowMeasurable X) :
    RealcompactSpace X := by
  classical
  refine RealcompactSpace.of_real_ultrafilters fun F hF ↦ ?_
  by_contra! hn
  obtain ⟨B, hb, hd⟩ := (sigmaDiscreteBase_of_metrizableSpace (X := X)).exists_basis
  let W (n : ℕ) := ⋃ b ∈ B n, ⋃ (_ : b ∉ F), b
  have ho (n : ℕ) : IsOpen (W n) :=
    isOpen_iUnion fun b ↦ isOpen_iUnion fun h ↦ isOpen_iUnion fun _ ↦
      hb.isOpen (mem_iUnion.mpr ⟨n, h⟩)
  have hc (x : X) : ∃ n, x ∈ W n := by
    have h := hn x
    rw [le_nhds_iff] at h
    push Not at h
    obtain ⟨U, hxU, hu, hU⟩ := h
    obtain ⟨b, hB, hxb, hsub⟩ := hb.mem_nhds_iff.mp (hu.mem_nhds hxU)
    obtain ⟨n, hbn⟩ := mem_iUnion.mp hB
    exact ⟨n, mem_iUnion₂.mpr ⟨b, hbn, mem_iUnion.mpr ⟨fun h ↦ hU (mem_of_superset h hsub),
      hxb⟩⟩⟩
  obtain ⟨n, D, hDc, hD, hDW⟩ := hF.exists_closed_of_countable_cover W ho hc
  let g (x : X) := ⋃ b ∈ B n, ⋃ (_ : x ∈ b), b
  have hg {b : Set X} (hbn : b ∈ B n) {x : X} (hx : x ∈ b) : g x = b := by
    apply Subset.antisymm
    · intro y hy
      obtain ⟨a, han, ha⟩ := mem_iUnion₂.mp hy
      obtain ⟨hxa, hya⟩ := mem_iUnion.mp ha
      have he : (⟨a, han⟩ : B n) = ⟨b, hbn⟩ := by
        by_contra hne
        exact disjoint_left.mp ((hd n).pairwiseDisjoint hne) hxa hx
      have hab : a = b := congrArg Subtype.val he
      exact hab ▸ hya
    · exact fun _ hy ↦ mem_iUnion₂.mpr ⟨b, hbn, mem_iUnion.mpr ⟨hx, hy⟩⟩
  have hop (s : Set (Set X)) : IsOpen (Dᶜ ∪ g ⁻¹' s) := by
    rw [isOpen_iff_mem_nhds]
    intro x hx
    by_cases hxD : x ∈ D
    · obtain ⟨b, hbn, h⟩ := mem_iUnion₂.mp (hDW hxD)
      obtain ⟨-, hxb⟩ := mem_iUnion.mp h
      have hs : g x ∈ s := hx.resolve_left (not_not.mpr hxD)
      rw [hg hbn hxb] at hs
      refine mem_of_superset ((hb.isOpen (mem_iUnion.mpr ⟨n, hbn⟩)).mem_nhds hxb) ?_
      exact fun _ hy ↦ Or.inr (show g _ ∈ s by rwa [hg hbn hy])
    · exact mem_of_superset (hDc.isOpen_compl.mem_nhds hxD) subset_union_left
  obtain ⟨b, hbF⟩ := hX.powerset.out _ (hF.countableInterFilter_map g hD hop)
  have hlarge : D ∩ g ⁻¹' {b} ∈ F := inter_mem hD (Ultrafilter.mem_map.mp hbF)
  have hcell (x : X) (hx : x ∈ D ∩ g ⁻¹' {b}) : x ∈ b ∧ b ∉ F := by
    obtain ⟨a, han, ha⟩ := mem_iUnion₂.mp (hDW hx.1)
    obtain ⟨haF, hxa⟩ := mem_iUnion.mp ha
    have hab : a = b := (hg han hxa).symm.trans hx.2
    exact hab ▸ ⟨hxa, haF⟩
  obtain ⟨x, hx⟩ := F.neBot'.nonempty_of_mem hlarge
  exact (hcell x hx).2 (mem_of_superset hlarge fun y hy ↦ (hcell y hy).1)

end TopologyByExample

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.ErdosFamilyCompleteness
section _Consolidated_007

/-!
# Completeness, cardinality and realcompactness of Erdős stars

An Erdős star identifies the points at infinity of copies of the complete Erdős
dispersion space, one copy for each element of `I × Bool`. The metric collapse
preserves completeness for an arbitrary complete label space, with no separability
assumption on the labels. With at least continuum many labels the star has exactly
as many points as its label space, and when the labels have cardinality below every
measurable cardinal the star is realcompact.

## Main results

* `ErdosFamily.completeSpace`: the star over a complete label space is complete.
* `ErdosFamily.isCompletelyMetrizableSpace_of_completeSpace`: hence completely metrizable.
* `ErdosFamily.mk_eq`: `#(ErdosFamily.Space I) = #I` when `𝔠 ≤ #I`.
* `ErdosFamily.realcompactSpace`: the star is realcompact when `I` is below measurable.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Cardinal TopologicalSpace

namespace TopologyByExample.ErdosFamily

attribute [local instance high] boolMetric

/-- The uniformity from the complete metric used in the Erdős star. -/
local instance (priority := high) boolUniformSpace : UniformSpace Bool :=
  boolMetric.toUniformSpace

local instance : CompleteSpace Bool := complete_completelyMetrizableMetric _

variable (I : Type) [MetricSpace I] [CompleteSpace I] [Nonempty I]

/-- Identifying the entire fibre over infinity preserves metric completeness. -/
theorem completeSpace : CompleteSpace (Space I) :=
  ClosedSetMetricCollapse.completeSpace (locus I)
    ⟨(CompleteErdosInfinity.point, Classical.arbitrary I, false), rfl⟩

/-- The star over a complete label space is completely metrizable. -/
theorem isCompletelyMetrizableSpace_of_completeSpace : IsCompletelyMetrizableSpace (Space I) := by
  let : CompleteSpace (Space I) := completeSpace I
  infer_instance

omit [CompleteSpace I] [Nonempty I] in
/-- The star has at most as many points as `I × Bool × 𝔠`. -/
theorem mk_le : #(Space I) ≤ #I * 2 * 𝔠 := by
  let f : (I × Bool) × CompleteErdosInfinity → Space I := fun p ↦ branch p.1 p.2
  have hf : Function.Surjective f := by
    intro y
    obtain ⟨z, x, h⟩ := exists_branch y
    exact ⟨(z, x), h⟩
  have he : #CompleteErdosInfinity = 𝔠 := CompleteErdosInfinity.cardinalityContinuum
  refine (mk_le_of_surjective hf).trans_eq ?_
  simp [mk_prod, he]

/-- With at least continuum many labels, a star has the cardinality of its label space. -/
theorem mk_eq (hI : 𝔠 ≤ #I) : #(Space I) = #I := by
  refine le_antisymm ?_ (mk_le_of_injective (closed_label (X := I)).injective)
  have hi := aleph0_le_continuum.trans hI
  refine (mk_le I).trans ?_
  have hi' : #I * 2 ≤ #I :=
    (mul_le_mul' le_rfl (ofNat_le_aleph0.trans hi)).trans_eq (mul_eq_self hi)
  exact (mul_le_mul' hi' hI).trans_eq (mul_eq_self hi)

/-- An Erdős star over a complete label space of cardinality below every measurable
cardinal is realcompact. -/
theorem realcompactSpace (hI : BelowMeasurable I) : RealcompactSpace (Space I) := by
  have := isCompletelyMetrizableSpace_of_completeSpace I
  have := metrizableSpace_of_isCompletelyMetrizableSpace (X := Space I)
  refine realcompactSpace_of_metrizable_of_belowMeasurable ?_
  by_cases hc : 𝔠 ≤ #I
  · exact BelowMeasurable.of_le (mk_eq I hc).le hI
  · refine BelowMeasurable.two_continuum ?_
    push Not at hc
    have hle : #I * 2 * 𝔠 ≤ 𝔠 := by
      have h2 : #I * 2 ≤ 𝔠 :=
        (mul_le_mul' hc.le ofNat_le_aleph0).trans
          ((mul_le_mul' le_rfl aleph0_le_continuum).trans_eq (mul_eq_self aleph0_le_continuum))
      exact (mul_le_mul' h2 le_rfl).trans_eq (mul_eq_self aleph0_le_continuum)
    exact ((mk_le I).trans hle).trans (cantor 𝔠).le

end TopologyByExample.ErdosFamily

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.UncountableIncidenceRealisation
section _Consolidated_008

/-!
# Uncountable uniquely homogeneous products with incidence spaces

Take the product of a compact uncountable Boolean incidence space X with
a countable hyperconnected uniquely homogeneous T₁ space Y. Every proper
closed subset of X is countable. The horizontal fibres are therefore
intrinsically defined and every homeomorphism splits. The product keeps
the compactness, commutativity, torsion and bihomogeneity of Y, while its
homeomorphism group becomes uncountable.

The separable choice of X gives a separable nondiscrete space. Sharp
transitivity rules out countable dense homogeneity in that case. With
the chain topology on X there is no countable dense subset, so countable
dense homogeneity holds vacuously. Either choice may therefore be made.

The incidence spaces of a model, with the compact, cofinite block and
ultrafilter block topologies, are all admissible second factors.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample.Spaces.Incidence

open HomeoGroups

/-- There is a uniquely homogeneous, non-Hausdorff T₁ space with uncountably many
homeomorphisms, sharing with `Y` compactness, commutativity and torsion of the
homeomorphism group and bihomogeneity, whose homeomorphism group has continuous operations
in the compact-open topology whenever that topology is discrete on the homeomorphisms of
`Y`, and fails to when `Y` has only finite compact subsets and its own group fails to; it is
countable dense homogeneous exactly when `p` holds. -/
def UncountableProductProfile (Y : Type) [TopologicalSpace Y] (p : Prop) : Prop :=
  ∃ (Z : Type) (_ : TopologicalSpace Z), UniquelyHomogeneousSpace Z ∧
    (CompactSpace Z ↔ CompactSpace Y) ∧ ¬ T2Space Z ∧ T1Space Z ∧
    ¬ CountableHomeomorphismGroup Z ∧
    (AbelianHomeomorphismGroup Z ↔ AbelianHomeomorphismGroup Y) ∧
    (TorsionHomeomorphismGroup Z ↔ TorsionHomeomorphismGroup Y) ∧
    (BihomogeneousSpace Z ↔ BihomogeneousSpace Y) ∧
    (@DiscreteTopology (Y ≃ₜ Y) (compactOpenHomeoTopology Y) → CompactOpenHomeoGroup Z) ∧
    ((∀ K : Set Y, IsCompact K → K.Finite) → ¬ CompactOpenHomeoGroup Y →
      ¬ CompactOpenHomeoGroup Z) ∧
    (CountableDenseHomogeneousSpace Z ↔ p)

variable {Y : Type} [TopologicalSpace Y] [Nonempty Y]

/-- A split product with a Noetherian, uniquely homogeneous, bihomogeneous first factor whose
homeomorphism group is abelian and torsion realises the profile of the second factor, with
countable dense homogeneity equivalent to nonseparability of the first factor. -/
theorem uncountableProductProfile_of_splits {X : Type} [TopologicalSpace X] [Uncountable X]
    [T1Space Y] [Countable Y] [UniquelyHomogeneousSpace Y]
    [NoetherianSpace X] [T1Space X] [UniquelyHomogeneousSpace X]
    [BihomogeneousSpace X] [AbelianHomeomorphismGroup X] [TorsionHomeomorphismGroup X]
    (h : SplitsProduct X Y) (hn : ¬ T2Space X) :
    UncountableProductProfile Y (¬ SeparableSpace X) := by
  have := h.sharp
  have ht := not_t2Space_prod_of_left (Y := Y) hn
  refine ⟨X × Y, inferInstance, h.sharp, ⟨fun hc ↦ ?_, fun _ ↦ inferInstance⟩,
    ht, inferInstance, not_countableHomeomorphismGroup_prod, h.abelian_iff, h.torsion_iff,
    h.bihomogeneous_iff, h.discrete discrete_of_noetherian_uniquelyHomogeneous,
    fun hk hn ↦ notCog_prod_of_finite_compacts hk hn, ?_, cdh_prod_of_not_separable_left⟩
  · by_contra hy
    exact not_compactSpace_prod_of_right (X := X) hy hc
  · intro hd hs
    exact not_cdh_of_separable_of_not_t2 ht hd

/-- Every countable, hyperconnected, uniquely homogeneous T₁ space realises the uncountable
product profile, with countable dense homogeneity prescribed arbitrarily. -/
theorem uncountableProductProfile (Y : Type) [TopologicalSpace Y] [Nonempty Y] [T1Space Y]
    [Countable Y] [PreirreducibleSpace Y] [UniquelyHomogeneousSpace Y] (p : Prop) :
    UncountableProductProfile Y p := by
  by_cases hp : p
  · have he : p = (¬ SeparableSpace OmegaFactor.X) :=
      propext (iff_of_true hp (AxisChain.notSeparable Axes.Omega.chain))
    rw [he]
    exact uncountableProductProfile_of_splits (OmegaFactor.split Y)
      (AxisChain.notT2Y Axes.Omega.chain)
  have he : p = (¬ SeparableSpace BooleanFactor.X) :=
    propext (iff_of_false hp (fun h ↦ h inferInstance))
  rw [he]
  exact uncountableProductProfile_of_splits (BooleanFactor.split Y) (AxisCompact.notT2Y Axes.data)

namespace Model

/-- The compact incidence space of a model realises the uncountable product profile. -/
theorem uncountableProductProfile_X (M : Model) (p : Prop) : UncountableProductProfile M.X p := by
  have := hyperconnected M.labels M.fc
  have := unique M.sharp
  exact uncountableProductProfile M.X p

/-- The cofinite block space of a model realises the uncountable product profile. -/
theorem uncountableProductProfile_Y (M : Model) (p : Prop) : UncountableProductProfile M.Y p := by
  have := M.sharpY
  exact uncountableProductProfile M.Y p

/-- The ultrafilter block space of a model realises the uncountable product profile. -/
theorem uncountableProductProfile_W (M : Model) (p : Prop) :
    UncountableProductProfile (M.W (Fin 0)) p := by
  have := M.hyperconnectedW (Fin 0)
  have := (M.actionW (Fin 0)).sharp
  exact uncountableProductProfile (M.W (Fin 0)) p

/-- The compact incidence space of a model is compact. -/
theorem compactSpace_X (M : Model) : CompactSpace M.X := by
  have : NoetherianSpace M.X := noetherian
  infer_instance

/-- The compact-open topology on the homeomorphisms of the compact incidence space of a model
is discrete. -/
theorem discrete_homeomorph_X (M : Model) :
    @DiscreteTopology (M.X ≃ₜ M.X) (compactOpenHomeoTopology M.X) := by
  have : NoetherianSpace M.X := noetherian
  have := unique M.sharp
  exact discrete_of_noetherian_uniquelyHomogeneous

end Model

end TopologyByExample.Spaces.Incidence

end

end _Consolidated_008
