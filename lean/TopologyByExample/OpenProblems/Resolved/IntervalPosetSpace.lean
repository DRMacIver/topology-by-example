/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.HomeomorphismObstructions
import TopologyByExample.OpenProblems.Resolved.IntervalPoset
import Mathlib.Topology.Order.UpperLowerSetTopology

/-!
# The lower set topology on the intervals of the open long ray

The space of all intervals of the open long ray, ordered by inclusion, has the lower sets as its
open sets. Its homeomorphisms are the automorphisms of the order, and these are induced by the
automorphisms of the ray. So the space is homogeneous, and each homeomorphism has a fixed point.
The stabiliser of an interval is open in the compact-open topology, since it is determined by three
inequalities. This makes composition and inversion continuous. A homeomorphism that moves an
interval to a smaller one cannot be the identity outside the least neighbourhood of the interval,
so the space is not strongly locally homogeneous.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.IntervalPosetSpace

open IntervalPoset

private abbrev X := WithLowerSet Arc

private theorem specializes_iff {a b : X} : a ⤳ b ↔ a ≤ b :=
  Topology.IsLowerSet.specializes_iff_le

private theorem le_iff (h : X ≃ₜ X) {a b : X} : h a ≤ h b ↔ a ≤ b := by
  rw [← specializes_iff, ← specializes_iff]
  exact h.isInducing.specializes_iff

private def toOrderIso (h : X ≃ₜ X) : Arc ≃o Arc where
  toEquiv := (WithLowerSet.toLowerSet.trans h.toEquiv).trans WithLowerSet.ofLowerSet
  map_rel_iff' := le_iff h

private def ofOrderIso (e : Arc ≃o Arc) : X ≃ₜ X :=
  let g := (WithLowerSet.ofLowerSetOrderIso.trans e).trans WithLowerSet.toLowerSetOrderIso
  ⟨g.toEquiv, Topology.IsLowerSet.monotone_iff_continuous.mp g.monotone,
    Topology.IsLowerSet.monotone_iff_continuous.mp g.symm.monotone⟩

private theorem isOpen_Iic (a : X) : IsOpen (Iic a) :=
  Topology.IsLowerSet.isOpen_iff_isLowerSet.2 (IsLowerSet.Iic a)

private theorem mem_of_le {U : Set X} (hU : IsOpen U) {a b : X} (h : a ≤ b) (hb : b ∈ U) :
    a ∈ U := Topology.IsLowerSet.isOpen_iff_isLowerSet.1 hU h hb

private theorem exists_smaller (a : X) : ∃ b : X, b < a := by
  let A : Arc := WithLowerSet.ofLowerSet a
  obtain ⟨c, h1, h2⟩ := exists_between A.lt
  have h : (⟨A.left, c, h1⟩ : Arc) ≤ A := ⟨le_rfl, h2.le⟩
  have hne : (⟨A.left, c, h1⟩ : Arc) ≠ A := fun he ↦ h2.ne (congrArg Arc.right he)
  exact ⟨WithLowerSet.toLowerSet ⟨A.left, c, h1⟩, lt_of_le_of_ne (α := Arc) h hne⟩

private theorem t0Space : T0Space X :=
  ⟨fun _ _ hab ↦ le_antisymm (α := Arc) (specializes_iff.1 hab.specializes)
    (specializes_iff.1 hab.symm.specializes)⟩

private theorem exists_point : Nonempty X := by
  obtain ⟨a, b, hab⟩ := exists_pair_lt OpenLongRay
  exact ⟨WithLowerSet.toLowerSet ⟨a, b, hab⟩⟩

private theorem not_t1Space : ¬T1Space X := by
  intro ht
  obtain ⟨a⟩ := exists_point
  obtain ⟨b, hb⟩ := exists_smaller a
  exact hb.ne (specializes_iff.2 hb.le).eq

private theorem homogeneousSpace : HomogeneousSpace X := by
  refine ⟨fun a b ↦ ?_⟩
  obtain ⟨e, he⟩ := exists_lift_eq (WithLowerSet.ofLowerSet a) (WithLowerSet.ofLowerSet b)
  exact ⟨ofOrderIso (lift e), he⟩

private theorem fixedPoint : HomeomorphismFixedPointProperty X := by
  refine ⟨fun h ↦ ?_⟩
  obtain ⟨a, ha⟩ := IntervalPoset.exists_apply_eq (toOrderIso h)
  exact ⟨WithLowerSet.toLowerSet a, ha⟩

private theorem not_slh : ¬StronglyLocallyHomogeneousSpace X := by
  intro h
  obtain ⟨a⟩ := exists_point
  obtain ⟨b, hb⟩ := exists_smaller a
  obtain ⟨U, hU, haU, hUa, hmove⟩ := h.out a (Iic a) (isOpen_Iic a) (mem_Iic.2 le_rfl)
  obtain ⟨f, hf, hfix⟩ := hmove a haU b (mem_of_le hU hb.le haU)
  have h1 : f.symm a ∈ U := by
    by_contra h2
    have h3 := hfix _ h2
    rw [f.apply_symm_apply] at h3
    exact h2 (h3 ▸ haU)
  have h4 := (le_iff f).2 (hUa h1)
  rw [f.apply_symm_apply, hf] at h4
  exact hb.not_ge h4

section CompactOpen

attribute [local instance] compactOpenHomeoTopology

private theorem isOpen_le (a b : X) : IsOpen {f : X ≃ₜ X | f a ≤ b} := by
  have h1 : IsOpen {f : C(X, X) | MapsTo f {a} (Iic b)} :=
    ContinuousMap.isOpen_setOfPred_mapsTo isCompact_singleton (isOpen_Iic b)
  have h2 : IsOpen (Homeomorph.toContinuousMap ⁻¹' {f : C(X, X) | MapsTo f {a} (Iic b)}) :=
    h1.preimage continuous_induced_dom
  convert! h2 using 1
  ext f
  exact (singleton_subset_iff (s := f ⁻¹' Iic b)).symm

private theorem eventually_eq (f : X ≃ₜ X) (a : X) : ∀ᶠ g in 𝓝 f, g a = f a := by
  obtain ⟨B, C, hBC⟩ := exists_test (WithLowerSet.ofLowerSet a)
  let b : X := WithLowerSet.toLowerSet B
  let c : X := WithLowerSet.toLowerSet C
  have h (x : X) : ∀ᶠ g in 𝓝 f, g x ≤ f x := (isOpen_le x (f x)).mem_nhds (le_refl (f x))
  filter_upwards [h a, h b, h c] with g ha hb hc
  have key {x : X} (hx : g x ≤ f x) : (g.trans f.symm) x ≤ x := by
    have := (le_iff f.symm).2 hx
    rwa [f.symm_apply_apply] at this
  have h1 : (g.trans f.symm) a = a :=
    hBC (toOrderIso (g.trans f.symm)) (key ha) (key hb) (key hc)
  exact f.symm_apply_eq.1 h1

/-- A map into the homeomorphisms is continuous if the images of points are locally constant. -/
private theorem continuous_of_eventually {T : Type} [TopologicalSpace T] {F : T → X ≃ₜ X}
    (h : ∀ t a, ∀ᶠ s in 𝓝 t, F s a = F t a) : Continuous F := by
  refine continuous_induced_rng.2 (ContinuousMap.continuous_compactOpen.2 fun K hK U hU ↦ ?_)
  rw [isOpen_iff_mem_nhds]
  intro t ht
  obtain ⟨s, hsK, hs⟩ := hK.elim_nhds_subcover (fun a ↦ Iic a)
    fun a _ ↦ (isOpen_Iic a).mem_nhds (mem_Iic.2 le_rfl)
  filter_upwards [(Filter.eventually_all_finset s).2 fun a _ ↦ h t a] with r hr
  intro x hx
  obtain ⟨a, ha, hxa⟩ := mem_iUnion₂.1 (hs hx)
  have h1 : F r x ≤ F r a := (le_iff (F r)).2 hxa
  rw [hr a ha] at h1
  exact mem_of_le hU h1 (ht (hsK a ha))

private theorem compactOpen : CompactOpenHomeoGroup X := by
  constructor
  · refine continuous_of_eventually fun p a ↦ ?_
    have h1 : ∀ᶠ q in 𝓝 p, q.1 a = p.1 a := continuous_fst.continuousAt (eventually_eq p.1 a)
    have h2 : ∀ᶠ q in 𝓝 p, q.2 (p.1 a) = p.2 (p.1 a) :=
      continuous_snd.continuousAt (eventually_eq p.2 (p.1 a))
    filter_upwards [h1, h2] with q h1 h2
    exact (congrArg q.2 h1).trans h2
  · refine continuous_of_eventually fun f a ↦ ?_
    filter_upwards [eventually_eq f (f.symm a)] with g hg
    rw [f.apply_symm_apply] at hg
    exact g.symm_apply_eq.2 hg.symm

end CompactOpen

/-- **TBE-OP-11562**: some homogeneous space satisfies T₀ and not T₁, each of its homeomorphisms
has a fixed point, the homeomorphisms form a topological group in the compact-open topology, and
the space is not strongly locally homogeneous. -/
theorem op11562 : FrontierMined.HomeomorphismObstructionRowMUA11562 :=
  ⟨X, inferInstance, t0Space, compactOpen, homogeneousSpace, fixedPoint, not_slh, not_t1Space⟩

end TopologyByExample.OpenProblems.Resolved.IntervalPosetSpace
