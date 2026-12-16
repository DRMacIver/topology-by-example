/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.Submetrizable
public import Mathlib.Topology.Metrizable.Uniformity

/-!
# Submetrization from diagonal neighbourhoods

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.DiagonalMetric

variable {X : Type*} [τ : TopologicalSpace X]

omit τ in
private theorem metric (u : UniformSpace X) (hc : (uniformity X).IsCountablyGenerated)
    (ht : ∀ x y : X, (∀ r ∈ uniformity X, (x, y) ∈ r) → x = y) :
    @MetrizableSpace X u.toTopologicalSpace := by
  have : @T0Space X u.toTopologicalSpace := t0Space_iff_uniformity.mpr ht
  exact UniformSpace.metrizableSpace

/-- Square roots of diagonal neighbourhoods produce a countably based separating uniformity. -/
theorem submetrizable [StronglyCollectionwiseNormalSpace X] (hg : IsGδ (diagonal X)) :
    SubmetrizableSpace X := by
  classical
  obtain ⟨G, ho, he⟩ := hg.eq_iInter_nat
  let D := {R : Set (X × X) // DiagonalNeighbourhood fun x y ↦ (x, y) ∈ R}
  have step (n : ℕ) (R : D) : ∃ S : D, S.val ⊆ R.val ∧ S.val ⊆ G n ∧
      (∀ x y, (x, y) ∈ S.val → (y, x) ∈ S.val) ∧
      ∀ x y z, (x, y) ∈ S.val → (y, z) ∈ S.val → (x, z) ∈ R.val := by
    obtain ⟨T, ht, hs⟩ := StronglyCollectionwiseNormalSpace.root _ R.property
    let P (x y : X) := (x, y) ∈ R.val ∧ (x, y) ∈ G n ∧ T x y
    refine ⟨⟨{p | P p.1 p.2 ∧ P p.2 p.1}, ?_⟩, fun _ h ↦ h.1.1, fun _ h ↦ h.1.2.1,
      fun _ _ h ↦ ⟨h.2, h.1⟩, fun x y z h k ↦ hs x y z h.1.2.2 k.1.2.2⟩
    intro x
    obtain ⟨U, hu, hx, hr⟩ := R.property x
    obtain ⟨V, hv, hV, hT⟩ := ht x
    have hxg : (x, x) ∈ G n := mem_iInter.mp (he ▸ (show (x, x) ∈ diagonal X from rfl)) n
    obtain ⟨a, ha, b, hb, hab⟩ := mem_nhds_prod_iff.mp ((ho n).mem_nhds hxg)
    obtain ⟨W, hw, hwo, hxw⟩ := mem_nhds_iff.mp (inter_mem ha hb)
    refine ⟨U ∩ V ∩ W, (hu.inter hv).inter hwo, ⟨⟨hx, hV⟩, hxw⟩, ?_⟩
    have hp : ∀ y ∈ U ∩ V ∩ W, ∀ z ∈ U ∩ V ∩ W, P y z :=
      fun y hy z hz ↦ ⟨hr y hy.1.1 z hz.1.1, hab ⟨(hw hy.2).1, (hw hz.2).2⟩,
        hT y hy.1.2 z hz.1.2⟩
    exact fun y hy z hz ↦ ⟨hp y hy z hz, hp z hz y hy⟩
  choose f hf hG hsym hcomp using step
  let R : ℕ → D := Nat.rec ⟨univ, fun _ ↦
    ⟨univ, isOpen_univ, trivial, fun _ _ _ _ ↦ trivial⟩⟩ f
  let B (n : ℕ) := (R n).val
  have hm : Antitone B := antitone_nat_of_succ_le fun n ↦ hf n (R n)
  let L := ⨅ n, 𝓟 (B n)
  have hb : L.HasBasis (fun _ ↦ True) B := hasBasis_iInf_principal hm.directed_ge
  let u : UniformSpace X := UniformSpace.ofCore
    { uniformity := L
      refl := by
        refine principal_le_iff.mpr fun s h ↦ ?_
        obtain ⟨n, _, hn⟩ := hb.mem_iff.mp h
        rintro ⟨x, y⟩ (rfl : x = y)
        obtain ⟨_, _, hx, hr⟩ := (R n).property x
        exact hn (hr x hx x hx)
      symm := by
        intro s h
        obtain ⟨n, _, hn⟩ := hb.mem_iff.mp h
        exact hb.mem_iff.mpr ⟨n + 1, trivial, fun p hp ↦
          hn (hf n (R n) (hsym n (R n) p.1 p.2 hp))⟩
      comp := by
        intro s h
        obtain ⟨n, _, hn⟩ := hb.mem_iff.mp h
        rw [mem_lift'_sets (fun _ _ h ↦ SetRel.comp_subset_comp h h)]
        refine ⟨B (n + 1), hb.mem_iff.mpr ⟨n + 1, trivial, subset_rfl⟩, ?_⟩
        rintro ⟨x, z⟩ ⟨y, hxy, hyz⟩
        exact hn (hcomp n (R n) x y z hxy hyz) }
  refine ⟨u.toTopologicalSpace, (le_iff_nhds _ _).mpr ?_, metric u hb.isCountablyGenerated ?_⟩
  · intro x
    have hn : @nhds X u.toTopologicalSpace x = comap (Prod.mk x) L := by
      let := u
      rw [nhds_eq_comap_uniformity]
      rfl
    rw [hn]
    intro s hs
    obtain ⟨t, ht, hts⟩ := mem_comap.mp hs
    obtain ⟨n, _, hnt⟩ := hb.mem_iff.mp ht
    obtain ⟨V, hv, hx, hV⟩ := (R n).property x
    exact mem_of_superset (hv.mem_nhds hx) fun y hy ↦ hts (hnt (hV x hx y hy))
  · intro x y h
    change (x, y) ∈ diagonal X
    rw [he]
    exact mem_iInter.mpr fun n ↦ hG n (R n)
      (h (B (n + 1)) (hb.mem_iff.mpr ⟨n + 1, trivial, subset_rfl⟩))

end TopologyByExample.DiagonalMetric
