/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Zorn
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Algebra.IsUniformGroup.Basic
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.Sober
public import Mathlib.Topology.Spectral.Prespectral
public import TopologyByExample.Theorems.PointGames

/-!
# `TopologyByExample.Theorems.SparseTwin052`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.CompactOpenBasisChoquet
section _Consolidated_001

/-!
# Quasi-sober spaces with a base of compact open sets are strongly Choquet

In a quasi-sober space a decreasing sequence of nonempty compact open sets has a common point
(a generic point of a minimal closed set meeting all of them). Answering every move of the strong
Choquet game with a compact open neighbourhood of the marked point inside the marked
neighbourhood therefore wins.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.SatM

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A decreasing sequence of nonempty compact open sets in a quasi-sober space has a common
point. -/
theorem exists_mem_iInter_of_antitone [QuasiSober X] {V : ℕ → Set X} (hV : Antitone V)
    (ho : ∀ n, IsOpen (V n)) (hc : ∀ n, IsCompact (V n)) (hn : ∀ n, (V n).Nonempty) :
    ∃ x, ∀ n, x ∈ V n := by
  let S : Set (Set X) := {F | IsClosed F ∧ ∀ n, (F ∩ V n).Nonempty}
  obtain ⟨F, hF⟩ : ∃ F, Minimal (· ∈ S) F := by
    refine zorn_superset S fun c hcS hch ↦ ?_
    rcases c.eq_empty_or_nonempty with rfl | hne
    · exact ⟨univ, ⟨isClosed_univ, fun n ↦ by simpa using hn n⟩, by simp⟩
    refine ⟨⋂₀ c, ⟨isClosed_sInter fun F hF ↦ (hcS hF).1, fun n ↦ ?_⟩,
      fun F hF ↦ sInter_subset_of_mem hF⟩
    have : Nonempty c := hne.to_subtype
    have : CompactSpace (V n) := isCompact_iff_compactSpace.1 (hc n)
    let t : c → Set (V n) := fun F ↦ Subtype.val ⁻¹' (F : Set X)
    have hdir : Directed (· ⊇ ·) t := by
      intro F G
      rcases hch.total F.property G.property with h | h
      · exact ⟨F, subset_rfl, fun x hx ↦ h hx⟩
      · exact ⟨G, fun x hx ↦ h hx, subset_rfl⟩
    obtain ⟨⟨x, hxV⟩, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed t
      hdir (fun F ↦ by
        obtain ⟨y, hy, hyV⟩ := (hcS F.property).2 n
        exact ⟨⟨y, hyV⟩, hy⟩)
      (fun F ↦ (((hcS F.property).1).preimage continuous_subtypeVal).isCompact)
      (fun F ↦ ((hcS F.property).1).preimage continuous_subtypeVal)
    refine ⟨x, mem_sInter.2 fun G hG ↦ ?_, hxV⟩
    exact mem_iInter.1 hx ⟨G, hG⟩
  obtain ⟨hFc, hFn⟩ := hF.prop
  have hirr : IsIrreducible F := by
    refine ⟨?_, ?_⟩
    · obtain ⟨x, hx, -⟩ := hFn 0
      exact ⟨x, hx⟩
    · intro u v hu hv ⟨a, haF, hau⟩ ⟨b, hbF, hbv⟩
      by_contra hno
      rw [not_nonempty_iff_eq_empty] at hno
      have hmin {G : Set X} (hG : G ∈ S) (hGF : G ⊆ F) : F ⊆ G := hF.2 hG hGF
      have h1 : ∃ m, F ∩ uᶜ ∩ V m = ∅ := by
        by_contra hx
        push Not at hx
        have := hmin ⟨hFc.inter hu.isClosed_compl, hx⟩ inter_subset_left haF
        exact this.2 hau
      have h2 : ∃ m, F ∩ vᶜ ∩ V m = ∅ := by
        by_contra hx
        push Not at hx
        have := hmin ⟨hFc.inter hv.isClosed_compl, hx⟩ inter_subset_left hbF
        exact this.2 hbv
      obtain ⟨m₁, hm₁⟩ := h1
      obtain ⟨m₂, hm₂⟩ := h2
      obtain ⟨y, hyF, hyV⟩ := hFn (max m₁ m₂)
      have hy1 : y ∈ V m₁ := hV (le_max_left _ _) hyV
      have hy2 : y ∈ V m₂ := hV (le_max_right _ _) hyV
      by_cases hyu : y ∈ u
      · by_cases hyv : y ∈ v
        · exact (eq_empty_iff_forall_notMem.1 hno) y ⟨hyF, hyu, hyv⟩
        · exact (eq_empty_iff_forall_notMem.1 hm₂) y ⟨⟨hyF, hyv⟩, hy2⟩
      · exact (eq_empty_iff_forall_notMem.1 hm₁) y ⟨⟨hyF, hyu⟩, hy1⟩
  obtain ⟨x, hx⟩ := QuasiSober.sober hirr hFc
  refine ⟨x, fun n ↦ ?_⟩
  obtain ⟨y, hyF, hyV⟩ := hFn n
  rw [← hx.def] at hyF
  obtain ⟨z, hzV, hz⟩ := mem_closure_iff.1 hyF (V n) (ho n) hyV
  rwa [mem_singleton_iff.1 hz] at hzV

/-- A quasi-sober space with a base of compact open sets is strongly Choquet. -/
theorem stronglyChoquetSpace_of_prespectral_quasiSober [PrespectralSpace X] [QuasiSober X] :
    StronglyChoquetSpace X := by
  have hex : ∀ p : X × Set X, ∃ W : Set X, p.2 ∈ 𝓝 p.1 →
      IsOpen W ∧ IsCompact W ∧ p.1 ∈ W ∧ W ⊆ p.2 := by
    intro p
    by_cases hp : p.2 ∈ 𝓝 p.1
    · obtain ⟨W, ⟨hWo, hWc⟩, hxW, hWp⟩ :=
        (PrespectralSpace.isTopologicalBasis (X := X)).mem_nhds_iff.1 hp
      exact ⟨W, fun _ ↦ ⟨hWo, hWc, hxW, hWp⟩⟩
    · exact ⟨∅, fun h ↦ (hp h).elim⟩
  choose W hW using hex
  refine ⟨fun _ _ p ↦ W p, fun n t p hp ↦ ?_, fun p hp hr ↦ ?_⟩
  · obtain ⟨ho, -, hx, hs⟩ := hW p hp
    exact ⟨ho.mem_nhds hx, hs⟩
  · have hmono : Antitone fun n ↦ W (p n) := by
      refine antitone_nat_of_succ_le fun n ↦ ?_
      exact ((hW (p (n + 1)) (hp (n + 1))).2.2.2).trans (hr n)
    obtain ⟨x, hx⟩ := exists_mem_iInter_of_antitone hmono (fun n ↦ (hW _ (hp n)).1)
      (fun n ↦ (hW _ (hp n)).2.1) (fun n ↦ ⟨(p n).1, (hW _ (hp n)).2.2.1⟩)
    exact ⟨x, fun n ↦ (hW _ (hp n)).2.2.2 (hx n)⟩

end TopologyByExample.SatM

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.WGroupEmbeddings
section _Consolidated_002

/-!
# Separable subspaces of topological `W`-groups

A separable subspace of a topological group which is a `W`-space is pseudometrizable.
The subgroup generated by a countable dense subset is countable, so it is first countable at the
identity; its closure is then first countable at the identity as well, hence a pseudometrizable
topological group.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology Set Filter TopologicalSpace Pointwise

namespace TopologyByExample.SatD

universe u

/-- The subgroup generated by a countable set is countable. -/
theorem countable_closure_subgroup {G : Type*} [Group G] {S : Set G} (hS : S.Countable) :
    (Subgroup.closure S : Set G).Countable := by
  have hT : (S ∪ (fun x ↦ x⁻¹) '' S).Countable := hS.union (hS.image _)
  have := hT.to_subtype
  refine (countable_range fun l : List ↥(S ∪ (fun x ↦ x⁻¹) '' S) ↦ (l.map Subtype.val).prod).mono ?_
  intro x hx
  have hx' : x ∈ Submonoid.closure (S ∪ S⁻¹) := by
    rw [← Subgroup.closure_toSubmonoid]
    exact hx
  obtain ⟨l, hl, rfl⟩ := Submonoid.exists_list_of_mem_closure hx'
  have hl' : ∀ y ∈ l, y ∈ S ∪ (fun x ↦ x⁻¹) '' S := by
    intro y hy
    rcases hl y hy with h | h
    · exact Or.inl h
    · exact Or.inr ⟨y⁻¹, h, inv_inv y⟩
  refine ⟨l.attach.map fun y ↦ ⟨y.val, hl' y.val y.property⟩, ?_⟩
  simp [List.map_map, Function.comp_def]

section Group

variable {G : Type*} [TopologicalSpace G] [Group G] [IsTopologicalGroup G]

/-- If a dense subgroup `H` of a topological group `K` is first countable at the identity
(its neighbourhood filter at `1` within `H` is countably generated), so is the closure of `H`. -/
theorem isCountablyGenerated_nhds_one_closure (H : Subgroup G)
    (h : (𝓝[(H : Set G)] (1 : G)).IsCountablyGenerated) :
    (𝓝 (1 : H.topologicalClosure)).IsCountablyGenerated := by
  obtain ⟨A, hA⟩ := (𝓝[(H : Set G)] (1 : G)).exists_antitone_basis
  have hb : (𝓝 (1 : H.topologicalClosure)).HasBasis (fun _ : ℕ ↦ True)
      (fun n ↦ Subtype.val ⁻¹' closure (A n)) := by
    rw [hasBasis_iff]
    intro t
    constructor
    · intro ht
      rw [nhds_subtype] at ht
      obtain ⟨U, hU, hUt⟩ := ht
      obtain ⟨W, hW, hWc, hWU⟩ := exists_mem_nhds_isClosed_subset hU
      obtain ⟨n, hn⟩ := hA.mem_iff.mp (mem_nhdsWithin_of_mem_nhds hW)
      exact ⟨n, trivial, (preimage_mono ((closure_minimal hn hWc).trans hWU)).trans hUt⟩
    · rintro ⟨n, -, hn⟩
      refine mem_of_superset ?_ hn
      obtain ⟨V, hVo, hV, hVA⟩ := mem_nhdsWithin.mp (hA.mem n)
      refine mem_of_superset ((hVo.preimage continuous_subtypeVal).mem_nhds hV) ?_
      intro k hk
      have hkc : (k : G) ∈ closure (H : Set G) := k.property
      exact closure_mono hVA (hVo.inter_closure ⟨hk, hkc⟩)
  exact hb.isCountablyGenerated

end Group

/-- **Separable subspaces of topological `W`-groups are pseudometrizable.** -/
theorem embedsInWGroup_separable_pseudoMetrizable {X : Type u} [TopologicalSpace X]
    [EmbedsInWGroup X] [SeparableSpace X] : PseudoMetrizableSpace X := by
  obtain ⟨G, tG, hG, hW, e, he⟩ := EmbedsInWGroup.out (X := X)
  obtain ⟨g, htg⟩ := hG.out
  let : Group G := g
  have : IsTopologicalGroup G := htg
  obtain ⟨D, hDc, hDd⟩ := TopologicalSpace.exists_countable_dense X
  let H : Subgroup G := Subgroup.closure (e '' D)
  have hHc : (H : Set G).Countable := countable_closure_subgroup (hDc.image e)
  have h1 : (𝓝[(H : Set G)] (1 : G)).IsCountablyGenerated :=
    WSpace.countably_generated (1 : G) H hHc
  have h2 := isCountablyGenerated_nhds_one_closure H h1
  let : UniformSpace H.topologicalClosure := IsTopologicalGroup.rightUniformSpace _
  have h3 : (uniformity H.topologicalClosure).IsCountablyGenerated := by
    change (Filter.comap (fun p : H.topologicalClosure × H.topologicalClosure ↦ p.2 * p.1⁻¹)
      (𝓝 (1 : H.topologicalClosure))).IsCountablyGenerated
    infer_instance
  have : PseudoMetrizableSpace H.topologicalClosure := UniformSpace.pseudoMetrizableSpace
  have hmem : ∀ x, e x ∈ H.topologicalClosure := fun x ↦ by
    have : e x ∈ closure (e '' D) := he.continuous.range_subset_closure_image_dense hDd
      (mem_range_self x)
    exact closure_mono (Subgroup.subset_closure : e '' D ⊆ H) this
  let f : X → H.topologicalClosure := fun x ↦ ⟨e x, hmem x⟩
  have hf : IsEmbedding f :=
    IsEmbedding.of_comp (he.continuous.subtype_mk hmem) continuous_subtypeVal he
  exact hf.isInducing.pseudoMetrizableSpace

end TopologyByExample.SatD

end
end _Consolidated_002
