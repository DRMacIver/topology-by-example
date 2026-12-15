/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.FiniteSupportExtension
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import TopologyByExample.Theorems.Category
import TopologyByExample.Theorems.HomotopyMoreCross
import TopologyByExample.Theorems.PolishSpacesCore

/-!
# Two paths in a finite support extension

An open copy of the real line supplies a path between two points, while the vertex on
the pair supplies another. A compact homotopy meets only finitely many vertices, so
a cut of the real interval outside all their supports separates the two paths.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.FiniteSupportExtension

/-- The separated-overlap obstruction needs an open cover only of the homotopy image. -/
private theorem obstruct_on {X : Type*} [TopologicalSpace X] {x y : X} {p q : Path x y}
    (H : p.Homotopy q) {U V L R : Set X} (hu : IsOpen U) (hv : IsOpen V)
    (hl : IsOpen L) (hr : IsOpen R) (hc : Set.range H ⊆ U ∪ V)
    (hd : Disjoint L R) (hs : U ∩ V ⊆ L ∪ R) (hx : x ∈ L) (hy : y ∈ R)
    (hp : ∀ t, p t ∈ U) (hq : ∀ t, q t ∈ V) : False := by
  let S := U ∪ V
  let a : S := ⟨x, .inl (p.source ▸ hp 0)⟩
  let b : S := ⟨y, .inl (p.target ▸ hp 1)⟩
  let u : Path a b := ⟨⟨fun t ↦ ⟨p t, .inl (hp t)⟩, p.continuous.subtype_mk _⟩,
    Subtype.ext p.source, Subtype.ext p.target⟩
  let v : Path a b := ⟨⟨fun t ↦ ⟨q t, .inr (hq t)⟩, q.continuous.subtype_mk _⟩,
    Subtype.ext q.source, Subtype.ext q.target⟩
  have h : u.Homotopic v := ⟨{
    toFun := fun z ↦ ⟨H z, hc (mem_range_self _)⟩
    continuous_toFun := H.continuous.subtype_mk _
    map_zero_left := fun t ↦ Subtype.ext (H.map_zero_left t)
    map_one_left := fun t ↦ Subtype.ext (H.map_one_left t)
    prop' := fun s t ht ↦ Subtype.ext (H.prop' s t ht) }⟩
  exact HomotopyMore.obstruct (hu.preimage continuous_subtypeVal)
    (hv.preimage continuous_subtypeVal) (hl.preimage continuous_subtypeVal)
    (hr.preimage continuous_subtypeVal) (fun z ↦ z.property) (hd.preimage Subtype.val)
    (fun _ hz ↦ hs hz) hx hy u v hp hq h

variable {Y : Type*} [TopologicalSpace Y]

/-- Any two original points can be joined through the vertex supported by the pair. -/
private theorem joined_pair [DecidableEq Y] (a b : Y) :
    JoinedIn {x : FiniteSupportExtension Y | support x ⊆ {a, b}} (base a) (base b) := by
  let F : Finset Y := {a, b}
  have ha : support (base a) ⊆ F := by simp [F]
  have hb : support (base b) ⊆ F := by simp [F]
  have hF : support (vertex F) ⊆ F := Finset.Subset.refl _
  exact ((specializes_vertex ha).joinedIn ha hF).trans
    ((specializes_vertex hb).joinedIn hb hF).symm

/-- With an open copy of the real line in a T₁ space, its extension is not simply connected. -/
theorem not_simplyConnected_of_real [T1Space Y] {f : ℝ → Y} (hf : IsOpenEmbedding f) :
    ¬ SimplyConnectedSpace (FiniteSupportExtension Y) := by
  classical
  intro h
  let i := base ∘ f
  have hi : IsOpenEmbedding i := isOpenEmbedding_base.comp hf
  obtain ⟨p, hp⟩ := (isPathConnected_range hi.continuous).joinedIn (i 0) (mem_range_self _)
    (i 1) (mem_range_self _)
  obtain ⟨q, hq⟩ := joined_pair (f 0) (f 1)
  obtain ⟨H⟩ := SimplyConnectedSpace.paths_homotopic p q
  obtain ⟨A, hA⟩ := exists_chart (isCompact_range H.continuous)
  have inj := hf.isEmbedding.injective
  obtain ⟨t, ⟨ht, ht'⟩, hmiss⟩ := (Ioo_infinite (zero_lt_one : (0 : ℝ) < 1)).exists_notMem_finite
    (A.finite_toSet.preimage inj.injOn)
  let B := ({f t} : Set Y)ᶜ
  refine obstruct_on H hi.isOpen_range
    (isOpen_support_subset (U := B) isClosed_singleton.isOpen_compl)
    (hi.isOpenMap _ isOpen_Iio) (hi.isOpenMap _ isOpen_Ioi) ?_ ?_ ?_
    ⟨0, ht, rfl⟩ ⟨1, ht', rfl⟩ hp ?_
  · rintro (y | F) hz
    · by_cases he : y = f t
      · exact .inl ⟨t, by simp [i, he]⟩
      · exact .inr (by simp [B, Ne.symm he])
    · right
      rintro y hy he
      obtain rfl : y = f t := he
      exact hmiss (vertex_mem_chart.mp (hA hz) hy)
  · apply disjoint_left.mpr
    rintro _ ⟨r, hr, rfl⟩ ⟨s, hs, he⟩
    exact lt_asymm ((hi.isEmbedding.injective he).symm ▸ hr : s < t) hs
  · rintro _ ⟨⟨r, rfl⟩, hr⟩
    have hn : r ≠ t := by
      rintro rfl
      exact hr (show f r ∈ (support (i r) : Set Y) by simp [i]) rfl
    exact hn.lt_or_gt.imp (fun h ↦ ⟨r, h, rfl⟩) (fun h ↦ ⟨r, h, rfl⟩)
  · intro u y hy he
    obtain rfl : y = f t := he
    have hm : f t ∈ ({f 0, f 1} : Finset Y) := hq u hy
    simp [inj.eq_iff, ht.ne', ht'.ne] at hm

/-- The finite support extension of the real line is not simply connected. -/
theorem not_simplyConnected_real : ¬ SimplyConnectedSpace (FiniteSupportExtension ℝ) :=
  not_simplyConnected_of_real IsOpenEmbedding.id

/-- The extension of the real line contains a compact copy of the unit interval. -/
theorem not_anticompact_real : ¬ AnticompactSpace (FiniteSupportExtension ℝ) := by
  intro h
  exact ((Icc_infinite (zero_lt_one : (0 : ℝ) < 1)).image
    isOpenEmbedding_base.isEmbedding.injective.injOn)
    (h.finite_of_isCompact _ (isCompact_Icc.image continuous_base))

/-! ## Consequences of the empty vertex -/

instance : HasIsolatedPoint (FiniteSupportExtension Y) :=
  ⟨vertex ∅, isOpen_empty_vertex⟩

/-- The empty vertex prevents the extension from being meagre. -/
theorem not_meagre : ¬ IsMeagre (univ : Set (FiniteSupportExtension Y)) :=
  not_isMeagre_univ_of_hasIsolatedPoint

/-- An injective path cannot start at the isolated vertex. -/
theorem not_injectivelyPathConnected [Nonempty Y] : ¬ InjectivelyPathConnectedSpace
    (FiniteSupportExtension Y) := by
  intro h
  obtain ⟨p, hi⟩ := h.exists_injective_path (vertex ∅) (base (Classical.arbitrary Y)) (by simp)
  have ho : IsOpen ({0} : Set I) := by
    have he : p ⁻¹' {vertex ∅} = {0} := by
      ext t
      exact ⟨fun ht ↦ hi ((mem_singleton_iff.mp ht).trans p.source.symm),
        fun ht ↦ (mem_singleton_iff.mp ht) ▸ p.source⟩
    rw [← he]
    exact isOpen_empty_vertex.preimage p.continuous
  have hcl : IsClopen ({0} : Set I) := ⟨isClosed_singleton, ho⟩
  have h₁ : (1 : I) ∈ ({0} : Set I) := hcl.eq_univ (singleton_nonempty _) ▸ mem_univ _
  exact one_ne_zero h₁

/-- A nonempty original space yields a nondiscrete extension with an isolated point. -/
theorem not_homogeneous [Nonempty Y] : ¬ HomogeneousSpace (FiniteSupportExtension Y) := by
  intro h
  have : DiscreteTopology (FiniteSupportExtension Y) :=
    PolishSpaces.homogeneous_hasIsolatedPoint_discrete
  exact not_t1 (Y := Y) inferInstance

/-- A dense subset of the original space together with the empty vertex is dense. -/
theorem dense_insert_empty_vertex {D : Set Y} (hd : Dense D) :
    Dense (insert (vertex ∅) (base '' D)) := by
  apply dense_iff_inter_open.mpr
  rintro U ho ⟨y | F, hy⟩
  · obtain ⟨z, hz, hz'⟩ := dense_iff_inter_open.mp hd (base ⁻¹' U) (isOpen_iff.mp ho).1 ⟨y, hy⟩
    exact ⟨base z, hz, mem_insert_of_mem _ (mem_image_of_mem _ hz')⟩
  · exact ⟨vertex ∅, (isOpen_iff.mp ho).2 F hy _ (by simp), mem_insert _ _⟩

/-- In a T₁ original space, no other point specialises to an original point. -/
theorem eq_of_specializes_base [T1Space Y] {x : FiniteSupportExtension Y} {y : Y}
    (h : x ⤳ base y) : x = base y := by
  obtain ⟨z, rfl⟩ := specializes_iff_forall_open.mp h (range base)
    isOpenEmbedding_base.isOpen_range (mem_range_self _)
  exact congrArg base (isOpenEmbedding_base.isEmbedding.isInducing.specializes_iff.mp h).eq

/-- Adjoining a nonempty vertex to a countable dense set can introduce a pair of
distinct comparable points for the first time. -/
theorem not_cdh [Nonempty Y] [T1Space Y] [TopologicalSpace.SeparableSpace Y] :
    ¬ CountableDenseHomogeneousSpace (FiniteSupportExtension Y) := by
  intro h
  obtain ⟨D, hc, hd⟩ := TopologicalSpace.exists_countable_dense Y
  let E := insert (vertex ∅) (base '' D)
  have hE : E.Countable := (hc.image base).insert _
  have hD : Dense E := dense_insert_empty_vertex hd
  let y := Classical.arbitrary Y
  obtain ⟨e, he⟩ := h.out E (insert (vertex {y}) E) hE hD (hE.insert _)
    (hD.mono (subset_insert _ _))
  obtain ⟨x, hx, hxy⟩ : vertex {y} ∈ e '' E := he.symm ▸ mem_insert _ _
  have hv : vertex (∅ : Finset Y) ⤳ vertex {y} := specializes_vertex (by simp)
  have hs : e.symm (vertex ∅) ⤳ x := by
    rw [← hxy] at hv
    simpa using hv.map e.symm.continuous
  have heq : e.symm (vertex ∅) = x := by
    rcases hx with hx | ⟨z, _, rfl⟩
    · subst x
      exact specializes_iff_forall_open.mp hs _ isOpen_empty_vertex rfl
    · exact eq_of_specializes_base hs
  have : vertex (∅ : Finset Y) = vertex {y} := by rw [← hxy, ← heq, e.apply_symm_apply]
  exact (Finset.singleton_nonempty y).ne_empty (vertex.inj this.symm)

/-- The extension of the real line is not countable dense homogeneous. -/
theorem not_cdh_real : ¬ CountableDenseHomogeneousSpace (FiniteSupportExtension ℝ) := not_cdh

end TopologyByExample.FiniteSupportExtension
