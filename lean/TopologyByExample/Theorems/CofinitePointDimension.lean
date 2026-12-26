/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CofinitePoint
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.CompactTestSequences
import Mathlib.Topology.NatEmbedding

/-!
# Covering dimension and compact tests after adjoining one cofinite point

In an open cover a member containing the extra point misses just finitely
many points. In a Hausdorff base space those points admit pairwise disjoint
neighbourhoods. The extra point is also detected by compact Hausdorff tests,
since any infinite part of the base contains an infinite discrete subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.CofinitePoint

variable {X : Type*} [TopologicalSpace X] [T2Space X]

/-- Adjoining a cofinite point to a Hausdorff space gives covering dimension
at most one. -/
theorem dimAtMostOne : DimAtMostOneSpace (CofinitePoint X) := by
  classical
  constructor
  intro m U ho hc
  choose j hj using fun x : CofinitePoint X ↦
    mem_iUnion.mp (show x ∈ ⋃ i, U i by rw [hc]; exact mem_univ _)
  let k := j point
  let F := base ⁻¹' (U k)ᶜ
  have hf : F.Finite := ((ho k).2 (hj point)).preimage base_injective.injOn
  obtain ⟨W, hw, hd⟩ := hf.t2_separation
  let V (i : Fin m) := U i ∩ (if i = k then univ else
    ⋃ x ∈ F, ⋃ _ : j (base x) = i, base '' W x)
  refine ⟨V, ?_, fun i ↦ inter_subset_left, ?_, ?_⟩
  · intro i
    apply (ho i).inter
    split
    · exact isOpen_univ
    exact isOpen_biUnion fun x _ ↦ isOpen_iUnion fun _ ↦ openEmbedding.isOpenMap _ (hw x).2
  · apply eq_univ_of_forall
    intro z
    by_cases h : z ∈ U k
    · exact mem_iUnion.mpr ⟨k, h, by simp⟩
    cases z with
    | point => exact (h (hj point)).elim
    | base x =>
      have hn : j (base x) ≠ k := fun e ↦ h (e ▸ hj (base x))
      refine mem_iUnion.mpr ⟨j (base x), hj _, ?_⟩
      rw [ite_eq_right hn]
      exact mem_iUnion₂.mpr ⟨x, h, mem_iUnion.mpr ⟨rfl, mem_image_of_mem _ (hw x).1⟩⟩
  intro z
  let T := {i | z ∈ V i ∧ i ≠ k}
  have hsmall : T.Subsingleton := by
    rintro i ⟨⟨-, hi⟩, hin⟩ l ⟨⟨-, hl⟩, hln⟩
    rw [ite_eq_right hin] at hi
    rw [ite_eq_right hln] at hl
    obtain ⟨x, hx, h₁⟩ := mem_iUnion₂.mp hi
    obtain ⟨hxi, a, ha, rfl⟩ := mem_iUnion.mp h₁
    obtain ⟨y, hy, h₂⟩ := mem_iUnion₂.mp hl
    obtain ⟨hyl, b, hb, he⟩ := mem_iUnion.mp h₂
    have hxy : x = y := by
      by_contra hne
      exact disjoint_left.mp (hd hx hy hne) ha (base_injective he ▸ hb)
    exact hxi.symm.trans (hxy.symm ▸ hyl)
  have hsub : {i | z ∈ V i} ⊆ insert k T := fun i hi ↦
    (eq_or_ne i k).imp_right (fun h ↦ ⟨hi, h⟩)
  exact (ncard_mono hsub).trans ((ncard_insert_le _ _).trans
    (Nat.add_le_add_right (ncard_le_one_iff_subsingleton.mpr hsmall) _))

/-- If a subset passes all compact Hausdorff tests and omits the new
point, it is finite. -/
theorem finite_of_tests {A : Set (CofinitePoint X)}
    (h : ∀ K : Set (CofinitePoint X), IsCompact K → T2Space K →
      IsClosed ((Subtype.val : K → CofinitePoint X) ⁻¹' A)) (hp : point ∉ A) :
    A.Finite := by
  have : T1Space (CofinitePoint X) := t1Space_iff.mpr inferInstance
  let B := base ⁻¹' A
  by_cases hb : B.Finite
  · apply (hb.image base).subset
    rintro (_ | x) hx
    · exact (hp hx).elim
    exact ⟨x, hx, rfl⟩
  have : Infinite B := Set.infinite_coe_iff.mpr hb
  obtain ⟨e, he⟩ := exists_topology_isEmbedding_nat B
  let s : ℕ → CofinitePoint X := fun n ↦ base (e n).val
  have hs : IsEmbedding s := openEmbedding.isEmbedding.comp (IsEmbedding.subtypeVal.comp he)
  have ht : Tendsto s atTop (𝓝 point) := by
    rw [← Nat.cofinite_eq_atTop]
    exact hs.injective.tendsto_cofinite.mono_right cofinite_le
  exfalso
  apply hp
  refine CompactTests.mem_of_tendsto_of_tests h ht (fun n ↦ (e n).property) ?_
  intro n
  obtain ⟨U, ho, hu⟩ := hs.isInducing.isOpen_iff.mp (isOpen_discrete {n})
  have hm : s n ∈ U := show n ∈ s ⁻¹' U by rw [hu]; rfl
  refine ⟨U, ho.mem_nhds hm, ?_⟩
  filter_upwards [eventually_gt_atTop n] with k hk h
  exact hk.ne' (show k ∈ ({n} : Set ℕ) from hu ▸ (show k ∈ s ⁻¹' U from h))

/-- Compact Hausdorff subspaces detect closed sets after adjoining a cofinite
point to any Hausdorff space in which compact subspaces detect closed sets. -/
theorem kThree [CompactlyCoherentSpace X] : CompactTests.KThree (CofinitePoint X) := by
  constructor
  intro A h
  apply isOpen_compl_iff.mp
  refine ⟨?_, fun hp ↦ by simpa using finite_of_tests h hp⟩
  rw [preimage_compl, isOpen_compl_iff, CompactlyCoherentSpace.isClosed_iff]
  intro K hk
  let e := (openEmbedding (X := X)).isEmbedding
  exact (h _ (hk.image e.continuous) (e.homeomorphImage K).t2Space).preimage
    (e.homeomorphImage K).continuous

end TopologyByExample.CofinitePoint
