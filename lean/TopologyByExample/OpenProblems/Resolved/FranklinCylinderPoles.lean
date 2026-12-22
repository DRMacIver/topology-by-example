/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import TopologyByExample.Spaces.FranklinRajagopalan
import TopologyByExample.Theorems.SparseTwin009

/-!
# A separable countably compact Hausdorff space without Urysohn separation

Adjoin two points to the cylinder on the Franklin–Rajagopalan space. Neighbourhoods
of the new points must contain opposite halves of the interval outside a compact
part of the base. Their closures therefore meet at the midpoint of a common fibre.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.FranklinCylinderPoles

private abbrev Y := FranklinRajagopalan
private abbrev Cylinder := Y × unitInterval

private inductive X
  | pole (b : Bool)
  | point (x : Cylinder)

private noncomputable def mid : unitInterval := ⟨1 / 2, by norm_num⟩
private noncomputable def side : Bool → Set unitInterval
  | false => Iio mid
  | true => Ioi mid

private theorem meet (b : Bool) : mid ∈ closure (side b) := by
  cases b
  · have h : (Iio mid).Nonempty := ⟨0, show (0 : ℝ) < 1 / 2 by norm_num⟩
    rw [side, closure_Iio' h]
    exact le_rfl
  · have h : (Ioi mid).Nonempty := ⟨1, show (1 : ℝ) / 2 < 1 by norm_num⟩
    rw [side, closure_Ioi' h]
    exact le_rfl

private noncomputable def tail (b : Bool) (K : Set Y) : Set Cylinder := Kᶜ ×ˢ side b

private instance : TopologicalSpace X where
  IsOpen U := IsOpen (X.point ⁻¹' U) ∧
    ∀ b, X.pole b ∈ U → ∃ K : Set Y, IsCompact K ∧ tail b K ⊆ X.point ⁻¹' U
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ ⟨∅, isCompact_empty, subset_univ _⟩⟩
  isOpen_inter U V hu hv := by
    refine ⟨hu.1.inter hv.1, fun b hb ↦ ?_⟩
    obtain ⟨K, hk, hku⟩ := hu.2 b hb.1
    obtain ⟨L, hl, hlv⟩ := hv.2 b hb.2
    refine ⟨K ∪ L, hk.union hl, fun z hz ↦ ?_⟩
    exact ⟨hku ⟨fun h ↦ hz.1 (Or.inl h), hz.2⟩, hlv ⟨fun h ↦ hz.1 (Or.inr h), hz.2⟩⟩
  isOpen_sUnion S h := by
    refine ⟨?_, fun b hb ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (h U hu).1
    obtain ⟨U, hu, hbu⟩ := mem_sUnion.mp hb
    obtain ⟨K, hk, hku⟩ := (h U hu).2 b hbu
    exact ⟨K, hk, hku.trans (preimage_mono (subset_sUnion_of_mem hu))⟩

private theorem point_cont : Continuous X.point := continuous_def.mpr fun _ h ↦ h.1

private theorem point_inj : Function.Injective X.point := fun _ _ h ↦ X.point.inj h

private theorem point_open : IsOpenMap X.point := by
  intro U hu
  refine ⟨by rwa [point_inj.preimage_image], ?_⟩
  rintro b ⟨x, _, h⟩
  cases h

private noncomputable def cap (b : Bool) (K : Set Y) := insert (X.pole b) (X.point '' tail b K)

private theorem cap_open (b : Bool) {K : Set Y} (hk : IsCompact K) : IsOpen (cap b K) := by
  have ht : X.point ⁻¹' cap b K = tail b K := by
    ext x
    simp [cap]
  have ho : IsOpen (side b) := by cases b <;> [exact isOpen_Iio; exact isOpen_Ioi]
  refine ⟨ht.symm ▸ hk.isClosed.isOpen_compl.prod ho, fun c hc ↦ ?_⟩
  rcases hc with h | ⟨x, _, h⟩
  · cases h
    exact ⟨K, hk, ht.ge⟩
  · cases h

private theorem pole_point (b : Bool) (x : Cylinder) :
    ∃ U V, IsOpen U ∧ IsOpen V ∧ X.pole b ∈ U ∧ X.point x ∈ V ∧ Disjoint U V := by
  obtain ⟨K, hk, hn⟩ := exists_compact_mem_nhds x.1
  refine ⟨cap b K, X.point '' (interior K ×ˢ univ), cap_open b hk,
    point_open _ (isOpen_interior.prod isOpen_univ), mem_insert _ _,
    mem_image_of_mem _ ⟨mem_interior_iff_mem_nhds.mpr hn, trivial⟩, disjoint_left.mpr ?_⟩
  rintro _ h ⟨z, hz, rfl⟩
  rcases h with h | ⟨y, hy, h⟩
  · cases h
  · cases point_inj h
    exact hy.1 (interior_subset hz.1)

private theorem hausdorff : T2Space X := by
  constructor
  rintro (a | x) (b | y) h
  · refine ⟨_, _, cap_open a isCompact_empty, cap_open b isCompact_empty, mem_insert _ _,
      mem_insert _ _, disjoint_left.mpr ?_⟩
    rintro z (ha | ⟨u, hu, rfl⟩) (hb | ⟨v, hv, e⟩)
    · exact h (ha.symm.trans hb)
    · cases ha.symm.trans e.symm
    · cases hb
    · cases point_inj e
      cases a <;> cases b
      · exact h rfl
      · exact lt_asymm hu.2 hv.2
      · exact lt_asymm hv.2 hu.2
      · exact h rfl
  · exact pole_point a y
  · obtain ⟨U, V, hu, hv, hb, hx, hd⟩ := pole_point b x
    exact ⟨V, U, hv, hu, hx, hb, hd.symm⟩
  · obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation
      (show x ≠ y from fun e ↦ h (congrArg _ e))
    exact ⟨_, _, point_open _ hu, point_open _ hv, mem_image_of_mem _ hx,
      mem_image_of_mem _ hy, (disjoint_image_iff point_inj).mpr hd⟩

private theorem far {b : Bool} {U : Set X} (hu : U ∈ 𝓝 (X.pole b)) :
    ∃ K : Set Y, IsCompact K ∧ ∀ y ∉ K, X.point (y, mid) ∈ closure U := by
  obtain ⟨G, hg, ho, hb⟩ := mem_nhds_iff.mp hu
  obtain ⟨K, hk, hs⟩ := ho.2 b hb
  refine ⟨K, hk, fun y hy ↦ ?_⟩
  have hc : Continuous (fun t : unitInterval ↦ X.point (y, t)) :=
    point_cont.comp (continuous_const.prodMk continuous_id)
  have ha : side b ⊆ (fun t : unitInterval ↦ X.point (y, t)) ⁻¹' closure U :=
    fun t ht ↦ subset_closure (hg (hs ⟨hy, ht⟩))
  exact closure_minimal ha (isClosed_closure.preimage hc) (meet b)

private theorem failure : ¬ T25Space X := by
  intro h
  obtain ⟨U, hu, V, hv, hd⟩ :=
    exists_nhds_disjoint_closure (x := X.pole true) (y := X.pole false) (by simp)
  obtain ⟨K, hk, hU⟩ := far hu
  obtain ⟨L, hl, hV⟩ := far hv
  have hn : ¬ univ ⊆ K ∪ L := fun he ↦ FranklinRajagopalan.not_compactSpace
    (isCompact_univ_iff.mp ((hk.union hl).of_isClosed_subset isClosed_univ he))
  obtain ⟨y, -, hy⟩ := not_subset.mp hn
  exact disjoint_left.mp hd (hU y fun e ↦ hy (Or.inl e)) (hV y fun e ↦ hy (Or.inr e))

/-- TBE-OP-11679. The two extra poles obstruct Urysohn separation. -/
public theorem op11679 : FrontierMined.GeneralObstructionRowMUA11679 := by
  have cover : (univ : Set X) = range X.point ∪ range X.pole := by
    symm
    apply eq_univ_of_forall
    rintro (b | x)
    · exact Or.inr (mem_range_self _)
    · exact Or.inl (mem_range_self _)
  refine ⟨X, inferInstance, hausdorff, failure, isSeparable_univ_iff.mp ?_, ⟨?_⟩⟩
  · rw [cover]
    exact (isSeparable_range point_cont).union (finite_range _).isSeparable
  · rw [cover, ← image_univ]
    exact (CountablyCompactSpace.isCountablyCompact_univ.image point_cont).union
      (finite_range _).isCompact.isCountablyCompact

end TopologyByExample.OpenProblems.Resolved.FranklinCylinderPoles
