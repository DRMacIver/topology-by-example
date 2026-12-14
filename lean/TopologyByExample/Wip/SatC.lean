/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.UniformSpace.Cauchy
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.CozeroComplements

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
theorem nhds_coverUniformSpace [FullyT4Space X] [R0Space X] (x : X) :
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
