/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Topology.Algebra.OpenSubgroup
import TopologyByExample.Theorems.CoveringDimCountableSum
import Mathlib.Topology.Algebra.Group.Pointwise
import Mathlib.GroupTheory.Coset.Defs

/-!
# Covering dimension from open subgroups and compact neighbourhoods

Left cosets of an open subgroup are disjoint open copies of it, so their
dimension bounds can be glued without increasing the order of a shrinking.
Within a Lindelöf subgroup we use the closed sum theorem on countably many
translates of a compact neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology TopologicalSpace
open scoped Pointwise

namespace TopologyByExample.LocalGroup

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- A covering dimension bound on an open subgroup holds on the whole group. -/
public theorem coveringDimLe_of_open_subgroup (H : Subgroup G) (ho : IsOpen (H : Set G))
    {d : ℕ} (hd : CoveringDimLe H d) : CoveringDimLe G d := by
  choose r hr using (QuotientGroup.mk_surjective : Function.Surjective
    (QuotientGroup.mk : G → G ⧸ H))
  let e (c : G ⧸ H) (x : H) := r c * x.val
  have he (c) : Continuous (e c) := continuous_const.mul continuous_subtypeVal
  have heo (c) : IsOpenMap (e c) :=
    (Homeomorph.mulLeft (r c)).isOpenMap.comp ho.isOpenMap_subtypeVal
  have heq (c) (x : H) : (e c x : G ⧸ H) = c := by
    apply Eq.trans _ (hr c)
    symm
    apply QuotientGroup.eq.mpr
    simpa only [e, inv_mul_cancel_left] using x.property
  have hsurj (x : G) : ∃ (c : G ⧸ H) (y : H), e c y = x :=
    ⟨x, ⟨_, QuotientGroup.eq.mp (hr x)⟩, mul_inv_cancel_left _ _⟩
  intro m U hU hc
  have hcov (c) : (⋃ i, e c ⁻¹' U i) = univ := by rw [← preimage_iUnion, hc, preimage_univ]
  choose V hv hsub hV hdim using fun c ↦
    hd m _ (fun i ↦ (hU i).preimage (he c)) (hcov c)
  let W (i : Fin m) := ⋃ c, e c '' V c i
  refine ⟨W, fun i ↦ isOpen_iUnion fun c ↦ heo c _ (hv c i),
    fun i ↦ iUnion_subset fun c ↦ image_subset_iff.mpr (hsub c i), ?_, ?_⟩
  · apply eq_univ_of_forall
    intro x
    obtain ⟨c, y, rfl⟩ := hsurj x
    obtain ⟨i, hi⟩ := mem_iUnion.mp (show y ∈ ⋃ i, V c i by rw [hV]; trivial)
    exact mem_iUnion.mpr ⟨i, mem_iUnion.mpr ⟨c, mem_image_of_mem _ hi⟩⟩
  intro x
  obtain ⟨c, y, rfl⟩ := hsurj x
  refine (ncard_le_ncard ?_).trans (hdim c y)
  intro i hi
  obtain ⟨b, z, hz, he'⟩ := mem_iUnion.mp hi
  have hbc : b = c := (heq b z).symm.trans ((congrArg (QuotientGroup.mk (s := H)) he').trans
    (heq c y))
  subst b
  have hzy : z = y := Subtype.ext (mul_left_cancel he')
  exact hzy ▸ hz

/-- A symmetric compact identity neighbourhood generates an open σ-compact subgroup. -/
public theorem exists_sigmaCompact_open_subgroup [LocallyCompactSpace G] [T2Space G] :
    ∃ H : Subgroup G, IsOpen (H : Set G) ∧ SigmaCompactSpace H := by
  obtain ⟨B, hc, hb⟩ := exists_compact_mem_nhds (1 : G)
  let V := B ∩ B⁻¹
  have hv : V ∈ 𝓝 (1 : G) := Filter.inter_mem hb (inv_mem_nhds_one G hb)
  have hs : ∀ x ∈ V, x⁻¹ ∈ V := fun _ h ↦ ⟨h.2, inv_mem_inv.mpr h.1⟩
  have hV : IsCompact V := hc.inter hc.inv
  let H := Subgroup.closure V
  have ho : IsOpen (H : Set G) :=
    H.isOpen_of_mem_nhds (Filter.mem_of_superset hv Subgroup.subset_closure)
  refine ⟨H, ho, isSigmaCompact_iff_sigmaCompactSpace.mp ?_⟩
  have hp (n : ℕ) : IsCompact (V ^ n) ∧ V ^ n ⊆ H := by
    induction n with
    | zero =>
      rw [pow_zero]
      exact ⟨isCompact_singleton, singleton_subset_iff.mpr H.one_mem⟩
    | succ n ih =>
      rw [pow_succ]
      refine ⟨ih.1.mul hV, ?_⟩
      rintro _ ⟨x, hx, y, hy, rfl⟩
      exact H.mul_mem (ih.2 hx) (Subgroup.subset_closure hy)
  have he : (H : Set G) = ⋃ n : ℕ, V ^ n := by
    apply Subset.antisymm _ (iUnion_subset fun n ↦ (hp n).2)
    intro x hx
    apply mem_iUnion.mpr
    induction hx using Subgroup.closure_induction'' with
    | mem y hy => exact ⟨1, by rwa [pow_one]⟩
    | inv_mem y hy => exact ⟨1, by rw [pow_one]; exact hs y hy⟩
    | one => exact ⟨0, by rw [pow_zero]; rfl⟩
    | mul a b _ _ ha hb =>
      obtain ⟨r, hr⟩ := ha
      obtain ⟨s, hs⟩ := hb
      exact ⟨r + s, by rw [pow_add]; exact mul_mem_mul hr hs⟩
  rw [he]
  exact isSigmaCompact_iUnion_of_isCompact _ fun n ↦ (hp n).1

/-- A compact identity neighbourhood bounds the covering dimension of a Lindelöf
Hausdorff group. -/
public theorem coveringDimLe_of_neighbourhood [T2Space G] [LindelofSpace G]
    {X : Set G} (hc : IsCompact X) (hx : X ∈ 𝓝 (1 : G)) {d : ℕ}
    (hd : CoveringDimLe X d) : CoveringDimLe G d := by
  let V (x : G) := Homeomorph.mulLeft x '' interior X
  have ho (x) : IsOpen (V x) := (Homeomorph.mulLeft x).isOpenMap _ isOpen_interior
  have hcov : univ ⊆ ⋃ x, V x := fun x _ ↦
    mem_iUnion.mpr ⟨x, 1, mem_interior_iff_mem_nhds.mpr hx, mul_one x⟩
  obtain ⟨T, ht, hT⟩ := LindelofSpace.isLindelof_univ.elim_countable_subcover V ho hcov
  obtain ⟨x, hxt, _⟩ := mem_iUnion₂.mp (hT (mem_univ 1))
  obtain ⟨g, hg⟩ := ht.exists_eq_range ⟨x, hxt⟩
  let F (n : ℕ) := Homeomorph.mulLeft (g n) '' X
  refine PolishSpaces.coveringDimLe_of_iUnion_isClosed F
    (fun n ↦ (hc.image (Homeomorph.mulLeft (g n)).continuous).isClosed) ?_
    (fun n ↦ Homeomorph.coveringDimLe_of_homeomorph
      ((Homeomorph.mulLeft (g n)).image X) hd)
  apply eq_univ_of_forall
  intro y
  obtain ⟨z, hz, hy⟩ := mem_iUnion₂.mp (hT (mem_univ y))
  rw [hg] at hz
  obtain ⟨n, rfl⟩ := hz
  exact mem_iUnion.mpr ⟨n, image_mono interior_subset hy⟩

end TopologyByExample.LocalGroup
