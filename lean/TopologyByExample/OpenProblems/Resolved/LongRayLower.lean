/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.HomeomorphismObstructions
public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import TopologyByExample.Theorems.SpaceProperties.OpenLongRayHomeo
import Mathlib.Topology.Order.UpperLowerSetTopology

/-!
# The lower set topology on the open long ray

The homeomorphisms are the order automorphisms, so homogeneity and the fixed points of
homeomorphisms are inherited from the open long ray with its order topology. A set is dense exactly
when it is coinitial. One countable coinitial set has a greatest element and another has none, so
the space is not countable dense homogeneous. The compact-open sets of maps are closed under passing
to smaller maps, while inverses reverse the comparison with the identity, so inversion is not
continuous.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster.
-/

open Set Topology TopologicalSpace
open TopologyByExample.SpaceProperties.OpenLongRayHomeo

namespace TopologyByExample.OpenProblems.Resolved.LongRayLower

private abbrev X := WithLowerSet OpenLongRay

private theorem specializes_iff {a b : X} : a ⤳ b ↔ a ≤ b :=
  Topology.IsLowerSet.specializes_iff_le

private theorem le_iff (h : X ≃ₜ X) {a b : X} : h a ≤ h b ↔ a ≤ b := by
  rw [← specializes_iff, ← specializes_iff]
  exact h.isInducing.specializes_iff

private noncomputable def toOrderIso (h : X ≃ₜ X) : OpenLongRay ≃o OpenLongRay where
  toEquiv := (WithLowerSet.toLowerSet.trans h.toEquiv).trans WithLowerSet.ofLowerSet
  map_rel_iff' := le_iff h

private noncomputable def ofOrderIso (e : OpenLongRay ≃o OpenLongRay) : X ≃ₜ X :=
  let g := (WithLowerSet.ofLowerSetOrderIso.trans e).trans WithLowerSet.toLowerSetOrderIso
  ⟨g.toEquiv, Topology.IsLowerSet.monotone_iff_continuous.mp g.monotone,
    Topology.IsLowerSet.monotone_iff_continuous.mp g.symm.monotone⟩

private theorem ofOrderIso_apply (e : OpenLongRay ≃o OpenLongRay) (a : OpenLongRay) :
    ofOrderIso e (WithLowerSet.toLowerSet a) = WithLowerSet.toLowerSet (e a) := rfl

private theorem exists_iso (a b : OpenLongRay) : ∃ e : OpenLongRay ≃o OpenLongRay, e a = b := by
  obtain ⟨h, hab⟩ := homogeneous_openLongRay.out a b
  have hm : StrictMono h := by
    rcases h.continuous.strictMono_of_inj h.injective with hm | hr
    · exact hm
    exfalso
    obtain ⟨u, hu⟩ := OpenLongRay.bddAbove_of_countable (countable_range (h ∘ OpenLongRay.r))
    obtain ⟨n, hn⟩ := OpenLongRay.exists_r_lt (h.symm u)
    exact ((h.apply_symm_apply u) ▸ hr hn : u < h (OpenLongRay.r n)).not_ge
      (hu (mem_range_self n))
  exact ⟨⟨h.toEquiv, hm.le_iff_le⟩, hab⟩

private instance : T0Space X := by
  refine ⟨fun a b hab ↦ ?_⟩
  exact le_antisymm (α := OpenLongRay) (specializes_iff.1 hab.specializes)
    (specializes_iff.1 hab.symm.specializes)

private theorem not_t1 : ¬ T1Space X := by
  intro ht
  obtain ⟨a, b, hab⟩ := exists_pair_lt OpenLongRay
  have h : WithLowerSet.toLowerSet a ⤳ WithLowerSet.toLowerSet b := specializes_iff.2 hab.le
  exact hab.ne (WithLowerSet.toLowerSet.injective h.eq)

private instance : HomeomorphismFixedPointProperty X := by
  refine ⟨fun h ↦ ?_⟩
  obtain ⟨a, ha⟩ := hfpp_openLongRay.out (toOrderIso h).toHomeomorph
  exact ⟨WithLowerSet.toLowerSet a, ha⟩

private instance : HomogeneousSpace X := by
  refine ⟨fun a b ↦ ?_⟩
  obtain ⟨e, he⟩ := exists_iso (WithLowerSet.ofLowerSet a) (WithLowerSet.ofLowerSet b)
  exact ⟨ofOrderIso e, he⟩

private theorem not_bihomogeneous : ¬ BihomogeneousSpace X := by
  intro hb
  apply not_bihomogeneous_openLongRay
  refine ⟨fun a b ↦ ?_⟩
  obtain ⟨h, ha, hb⟩ := hb.out (WithLowerSet.toLowerSet a) (WithLowerSet.toLowerSet b)
  exact ⟨(toOrderIso h).toHomeomorph, ha, hb⟩

private theorem dense_of_range_r {D : Set X}
    (h : ∀ n, WithLowerSet.toLowerSet (OpenLongRay.r n) ∈ D) : Dense D := by
  intro x
  rw [mem_closure_iff]
  intro U hU hx
  obtain ⟨n, hn⟩ := OpenLongRay.exists_r_lt (WithLowerSet.ofLowerSet x)
  exact ⟨_, Topology.IsLowerSet.isOpen_iff_isLowerSet.1 hU (b := WithLowerSet.toLowerSet _)
    (show WithLowerSet.toLowerSet (OpenLongRay.r n) ≤ x from hn.le) hx, h n⟩

private theorem not_cdh : ¬ CountableDenseHomogeneousSpace X := by
  intro hc
  let R : Set X := range fun n ↦ WithLowerSet.toLowerSet (OpenLongRay.r n)
  obtain ⟨s, hs, hs0⟩ : ∃ s : ℕ → OpenLongRay, StrictMono s ∧ OpenLongRay.r 0 < s 0 := by
    obtain ⟨b, hb⟩ := exists_gt (OpenLongRay.r 0)
    obtain ⟨s, hs, hs0⟩ := Nat.exists_strictMono' b
    exact ⟨s, hs, hs0 ▸ hb⟩
  let S : Set X := range fun n ↦ WithLowerSet.toLowerSet (s n)
  obtain ⟨h, hh⟩ := hc.out R (R ∪ S) (countable_range _)
    (dense_of_range_r fun n ↦ mem_range_self n) ((countable_range _).union (countable_range _))
    (dense_of_range_r fun n ↦ .inl (mem_range_self n))
  have hR : ∀ x ∈ R, x ≤ WithLowerSet.toLowerSet (OpenLongRay.r 0) := by
    rintro _ ⟨n, rfl⟩
    exact OpenLongRay.r_strictAnti.antitone (Nat.zero_le n)
  have htop : ∀ x ∈ R ∪ S, x ≤ h (WithLowerSet.toLowerSet (OpenLongRay.r 0)) := by
    rw [← hh]
    rintro _ ⟨x, hx, rfl⟩
    exact (le_iff h).2 (hR x hx)
  have hmem : h (WithLowerSet.toLowerSet (OpenLongRay.r 0)) ∈ R ∪ S :=
    hh ▸ mem_image_of_mem h ⟨0, rfl⟩
  rcases hmem with hr | ⟨n, hn⟩
  · have h1 := htop _ (.inr ⟨0, rfl⟩)
    exact absurd (le_trans (α := OpenLongRay) h1 (hR _ hr)) hs0.not_ge
  · have h1 := htop _ (.inr ⟨n + 1, rfl⟩)
    rw [← hn] at h1
    exact absurd h1 (hs (Nat.lt_succ_self n)).not_ge

/-- Below any automorphism there is one that is below the identity as well. -/
private noncomputable def shrink (e : OpenLongRay ≃o OpenLongRay) : OpenLongRay ≃o OpenLongRay where
  toFun x := min x (e x)
  invFun y := max y (e.symm y)
  left_inv x := by
    change max (min x (e x)) (e.symm (min x (e x))) = x
    rcases le_total x (e x) with h | h
    · rw [min_eq_left h, max_eq_left]
      simpa using e.symm.monotone h
    · rw [min_eq_right h, e.symm_apply_apply, max_eq_right h]
  right_inv y := by
    change min (max y (e.symm y)) (e (max y (e.symm y))) = y
    rcases le_total y (e.symm y) with h | h
    · rw [max_eq_right h, e.apply_symm_apply, min_eq_right h]
    · rw [max_eq_left h, min_eq_left]
      simpa using e.monotone h
  map_rel_iff' {x y} := by
    have hm : StrictMono fun x ↦ min x (e x) := fun a b hab ↦ min_lt_min hab (e.strictMono hab)
    exact hm.le_iff_le

private theorem not_compactOpen : ¬ CompactOpenHomeoGroup X := by
  intro hC
  obtain ⟨b, a, hab⟩ := exists_pair_lt OpenLongRay
  obtain ⟨e, he⟩ := exists_iso a b
  let g : X ≃ₜ X := ofOrderIso (shrink e)
  have hg : ∀ z, g z ≤ z := fun z ↦ min_le_left (WithLowerSet.ofLowerSet z) _
  have hga : shrink e a < a := (min_le_right a (e a)).trans_lt (he ▸ hab)
  let aU : X := WithLowerSet.toLowerSet a
  let V : Set C(X, X) := {f | MapsTo f {aU} (Iic aU)}
  have hV : IsOpen V := ContinuousMap.isOpen_setOfPred_mapsTo isCompact_singleton
    (Topology.IsLowerSet.isOpen_iff_isLowerSet.2 (IsLowerSet.Iic aU))
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  have hW : IsOpen ((fun f : X ≃ₜ X ↦ f.symm.toContinuousMap) ⁻¹' V) :=
    hV.preimage (continuous_induced_dom.comp hC.continuous_symm)
  have hrefl : Homeomorph.refl X ∈ (fun f : X ≃ₜ X ↦ f.symm.toContinuousMap) ⁻¹' V := by
    rintro z rfl
    exact le_refl aU
  obtain ⟨W, hWo, hWe⟩ := isOpen_induced_iff.mp hW
  have hW1 : (Homeomorph.refl X).toContinuousMap ∈ W := by
    rwa [← Set.mem_preimage, hWe]
  have hgW : g.toContinuousMap ∈ W := by
    rw [ContinuousMap.compactOpen_eq] at hWo
    have hbasis := isTopologicalBasis_of_subbasis (s := Set.image2
      (fun (K : Set X) (U : Set X) ↦ {f : C(X, X) | MapsTo f K U})
      {K | IsCompact K} {U | IsOpen U}) rfl
    obtain ⟨_, ⟨S, ⟨-, hS⟩, rfl⟩, h1, h2⟩ := hbasis.isOpen_iff.1 hWo _ hW1
    refine h2 fun s hs ↦ ?_
    have h3 := h1 s hs
    obtain ⟨K, -, U, hU, rfl⟩ := hS hs
    intro z hz
    exact (Topology.IsLowerSet.isOpen_iff_isLowerSet.1 hU) (hg z) (h3 hz)
  have hgV : g ∈ (fun f : X ≃ₜ X ↦ f.symm.toContinuousMap) ⁻¹' V := by rwa [← hWe]
  have h1 : g.symm aU ≤ aU := hgV (mem_singleton aU)
  have h2 : (shrink e).symm a ≤ a := h1
  have h3 : a ≤ shrink e a := by simpa using (shrink e).monotone h2
  exact hga.not_ge h3

/-- **TBE-OP-11657.** There is a homogeneous T₀ space, not T₁, all of whose homeomorphisms have
fixed points, that is not countable dense homogeneous. -/
public theorem op11657 : FrontierMined.HomeomorphismObstructionRowMUA11657 :=
  ⟨X, inferInstance, inferInstance, inferInstance, inferInstance, not_cdh, not_t1⟩

/-- **TBE-OP-11533.** There is a homogeneous T₀ space all of whose homeomorphisms have fixed
points, that is neither bihomogeneous nor countable dense homogeneous, and whose homeomorphism
group is not a topological group in the compact-open topology. -/
public theorem op11533 : FrontierMined.HomeomorphismObstructionRowMUA11533 :=
  ⟨X, inferInstance, inferInstance, not_compactOpen, inferInstance, not_bihomogeneous,
    inferInstance, not_cdh⟩

end TopologyByExample.OpenProblems.Resolved.LongRayLower
