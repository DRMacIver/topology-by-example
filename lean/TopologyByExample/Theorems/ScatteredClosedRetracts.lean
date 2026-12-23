/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.Disconnectedness

/-!
# Closed retracts in scattered locally compact spaces

A scattered locally compact space all of whose retracts are closed is Hausdorff.
Otherwise there are inseparable points `a` and `b` and an open set `E` with `b` in its closure,
such that the map fixing `E` and sending every other point to `a` is continuous.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ScatteredRetracts

variable {X : Type*} [TopologicalSpace X]

/-- An isolated point of a nonempty subset of a scattered space. -/
private theorem isolated [ScatteredSpace X] {S : Set X} (h : S.Nonempty) :
    ∃ x ∈ S, ∃ U, IsOpen U ∧ x ∈ U ∧ U ∩ S ⊆ {x} := by
  obtain ⟨x, hx, U, hu, hs⟩ := scatteredSpace_iff_exists_isolated.mp ‹_› S h
  obtain ⟨V, hv, ho, hxv⟩ := mem_nhds_iff.mp hu
  exact ⟨x, hx, V, ho, hxv, (inter_subset_inter_left _ hv).trans hs⟩

/-- In an open Hausdorff part of a scattered locally compact space, points have
arbitrarily small compact open neighbourhoods. -/
private theorem compact_open [ScatteredSpace X] [LocallyCompactSpace X] [T1Space X] {U W : Set X}
    (ho : IsOpen U) (hs : ∀ x ∈ U, ∀ y ∈ U, x ≠ y → Disjoint (𝓝 x) (𝓝 y))
    {b : X} (hb : b ∈ U) (hw : W ∈ 𝓝 b) :
    ∃ V, IsOpen V ∧ IsCompact V ∧ b ∈ V ∧ V ⊆ U ∩ W := by
  have : LocallyCompactSpace U := ho.locallyCompactSpace
  have : T2Space U := t2Space_iff_disjoint_nhds.mpr fun x y h ↦ by
    change Disjoint (𝓝 x) (𝓝 y)
    rw [nhds_subtype, nhds_subtype]
    exact Filter.disjoint_comap (hs x x.property y y.property
      (Subtype.val_injective.ne h))
  have : ScatteredSpace U := by
    refine scatteredSpace_iff_exists_isolated.mpr fun S hS ↦ ?_
    obtain ⟨_, ⟨x, hx, rfl⟩, V, hv, hxv, hm⟩ := isolated (hS.image Subtype.val)
    refine ⟨x, hx, Subtype.val ⁻¹' V, (hv.preimage continuous_subtypeVal).mem_nhds hxv, ?_⟩
    exact fun y hy ↦ Subtype.ext (hm ⟨hy.1, mem_image_of_mem _ hy.2⟩)
  obtain ⟨L, hl, hlw, hlc⟩ := LocallyCompactSpace.local_compact_nhds (⟨b, hb⟩ : U)
    (Subtype.val ⁻¹' W) (continuous_subtypeVal.continuousAt.preimage_mem_nhds hw)
  obtain ⟨V, hv, hbv, hvl⟩ :=
    (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mp
      (inferInstance : ZeroDimensionalSpace U)).mem_nhds_iff.mp hl
  refine ⟨Subtype.val '' V, ho.isOpenMap_subtypeVal _ hv.isOpen,
    (hlc.of_isClosed_subset hv.isClosed hvl).image continuous_subtypeVal,
    mem_image_of_mem _ hbv, ?_⟩
  rintro _ ⟨x, hx, rfl⟩
  exact ⟨x.property, hlw (hvl hx)⟩

/-- A scattered locally compact space with closed retracts is Hausdorff. -/
theorem t2Space [ScatteredSpace X] [LocallyCompactSpace X] [ClosedRetracts X] : T2Space X := by
  classical
  have := t1_of_closedRetracts (X := X)
  by_contra hn
  let M : Set X := {x | ∃ y, x ≠ y ∧ ¬ Disjoint (𝓝 x) (𝓝 y)}
  have hM : M.Nonempty := by
    rw [t2Space_iff_disjoint_nhds] at hn
    unfold Pairwise at hn
    push Not at hn
    obtain ⟨x, y, h, hd⟩ := hn
    exact ⟨x, y, h, hd⟩
  -- Away from `b`, the neighbourhood `U` consists of points separated from all others.
  obtain ⟨b, ⟨a₀, hba, hd₀⟩, U, hu, hbu, hiso⟩ := isolated hM
  have sep {x y} (hx : x ∈ U) (hxb : x ≠ b) (h : x ≠ y) : Disjoint (𝓝 x) (𝓝 y) := by
    by_contra hd
    exact hxb (hiso ⟨hx, y, h, hd⟩)
  let N : Set X := {y | b ≠ y ∧ ¬ Disjoint (𝓝 b) (𝓝 y)}
  obtain ⟨a, ⟨hab, had⟩, O, hO, haO, hON⟩ := isolated (S := N) ⟨a₀, hba, hd₀⟩
  obtain ⟨K, hk, hkO, hkc⟩ := LocallyCompactSpace.local_compact_nhds a (O \ {b})
    ((hO.sdiff isClosed_singleton).mem_nhds ⟨haO, hab.symm⟩)
  have hbK : b ∉ K := fun h ↦ (hkO h).2 rfl
  have haK : a ∈ interior K := mem_interior_iff_mem_nhds.mpr hk
  -- Compact parts of `K` missing `a` are separated from `b`.
  have away {W : Set X} (hw : IsOpen W) (ha : a ∈ W) : Disjoint (𝓝ˢ (K \ W)) (𝓝 b) := by
    refine (hkc.diff hw).disjoint_nhdsSet_left.mpr fun x hx ↦ ?_
    by_contra hd
    have hxa := hON ⟨(hkO hx.1).1, fun e ↦ hbK (e ▸ hx.1), fun h ↦ hd h.symm⟩
    exact hx.2 (mem_singleton_iff.mp hxa ▸ ha)
  obtain ⟨P, hP, Q, hQ, hPQ⟩ := Filter.disjoint_iff.mp (away isOpen_interior haK)
  obtain ⟨V, hv, hvc, hbv, hvs⟩ := compact_open hu
    (fun x hx y hy h ↦ if e : x = b then (sep hy (e ▸ h.symm) h.symm).symm else sep hx e h)
    hbu hQ
  have hvK : V ∩ K = V ∩ interior K := by
    refine subset_antisymm (fun x hx ↦ ⟨hx.1, ?_⟩) (inter_subset_inter_right _ interior_subset)
    by_contra hi
    exact hPQ.ne_of_mem (subset_of_mem_nhdsSet hP ⟨hx.2, hi⟩) (hvs hx.1).2 rfl
  have hE : IsOpen (V ∩ K) := hvK ▸ hv.inter isOpen_interior
  -- The part of `V ∩ K` outside a neighbourhood of `a` is closed.
  have closed {W : Set X} (hw : IsOpen W) (ha : a ∈ W) : IsClosed ((V ∩ K) \ W) := by
    obtain ⟨P, hP, Q, hQ, hPQ⟩ := Filter.disjoint_iff.mp (away hw ha)
    have he : (V ∩ K) \ W = (V \ interior Q) \ interior (K \ W)ᶜ := by
      ext x
      constructor
      · rintro ⟨⟨hxv, hxk⟩, hxw⟩
        exact ⟨⟨hxv, fun h ↦ hPQ.ne_of_mem (subset_of_mem_nhdsSet hP ⟨hxk, hxw⟩)
          (interior_subset h) rfl⟩, fun h ↦ interior_subset h ⟨hxk, hxw⟩⟩
      rintro ⟨⟨hxv, hxq⟩, hx⟩
      by_contra hn
      have hxk : x ∉ K \ W := fun h ↦ hn ⟨⟨hxv, h.1⟩, h.2⟩
      have hxb : x ≠ b := by
        rintro rfl
        exact hxq (mem_interior_iff_mem_nhds.mpr hQ)
      have hd : Disjoint (𝓝ˢ (K \ W)) (𝓝 x) :=
        (hkc.diff hw).disjoint_nhdsSet_left.mpr fun y hy ↦
          (sep (hvs hxv).1 hxb fun e ↦ hxk (e ▸ hy)).symm
      obtain ⟨S, hS, T, hT, hST⟩ := Filter.disjoint_iff.mp hd
      exact hx (mem_interior_iff_mem_nhds.mpr (mem_of_superset hT
        fun y hy h ↦ hST.ne_of_mem (subset_of_mem_nhdsSet hS h) hy rfl))
    have hc : IsCompact ((V ∩ K) \ W) := he ▸ (hvc.diff isOpen_interior).diff isOpen_interior
    refine isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_)
    have hd : Disjoint (𝓝ˢ ((V ∩ K) \ W)) (𝓝 y) :=
      hc.disjoint_nhdsSet_left.mpr fun x hx ↦
        sep (hvs hx.1.1).1 (fun e ↦ hbK (e ▸ hx.1.2)) fun e ↦ hy (e ▸ hx)
    obtain ⟨S, hS, T, hT, hST⟩ := Filter.disjoint_iff.mp hd
    exact mem_of_superset hT fun z hz h ↦ hST.ne_of_mem (subset_of_mem_nhdsSet hS h) hz rfl
  let r : X → X := fun x ↦ if x ∈ V ∩ K then x else a
  have hin {x} (hx : x ∈ V ∩ K) : r x = x := ite_eq_left hx
  have hout {x} (hx : x ∉ V ∩ K) : r x = a := ite_eq_right hx
  have hr : Continuous r := by
    refine continuous_def.mpr fun W hw ↦ ?_
    have hs : r ⁻¹' W = {x | x ∈ V ∩ K ∧ x ∈ W ∨ x ∉ V ∩ K ∧ a ∈ W} := by
      ext x
      by_cases hx : x ∈ V ∩ K
      · simp only [mem_preimage, hin hx, mem_ofPred_eq, hx, true_and, not_true, false_and, or_false]
      · simp only [mem_preimage, hout hx, mem_ofPred_eq, hx, not_false_iff, true_and, false_and,
          false_or]
    rw [hs]
    by_cases ha : a ∈ W
    · convert (closed hw ha).isOpen_compl using 1
      ext x
      simp only [mem_ofPred_eq, mem_compl_iff, Set.mem_sdiff, ha]
      tauto
    · convert hE.inter hw using 1
      ext x
      simp only [mem_ofPred_eq, mem_inter_iff, ha, and_false, or_false]
  have hc : IsClosed (insert a (V ∩ K)) := by
    refine ClosedRetracts.out _ r hr (fun x ↦ ?_) fun x hx ↦ ?_
    · by_cases hx : x ∈ V ∩ K
      · exact Or.inr ((hin hx).symm ▸ hx)
      · exact Or.inl (hout hx)
    · rcases hx with rfl | hx
      · exact ite_self _
      · exact hin hx
  have hb : b ∈ closure (insert a (V ∩ K)) := by
    refine mem_closure_iff_nhds.mpr fun G hG ↦ ?_
    by_contra he
    refine had (Filter.disjoint_iff.mpr
      ⟨G ∩ V, inter_mem hG (hv.mem_nhds hbv), K, hk, disjoint_left.mpr fun x hx hxk ↦ ?_⟩)
    exact he ⟨x, hx.1, Or.inr ⟨hx.2, hxk⟩⟩
  rw [hc.closure_eq] at hb
  exact hb.elim hab fun h ↦ hbK h.2

end TopologyByExample.ScatteredRetracts
