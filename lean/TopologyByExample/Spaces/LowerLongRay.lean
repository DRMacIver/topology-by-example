/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.LowerSetHomeomorphisms
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SpaceProperties.OpenLongRayHomeo
import TopologyByExample.Theorems.CountableChainSpaces

/-!
# The lower set topology on the open long ray

The homeomorphisms are the order automorphisms, so homogeneity and the fixed points of
homeomorphisms are inherited from the open long ray with its order topology. A set is dense exactly
when it is coinitial. One countable coinitial set has a greatest element and another has none, so
the space is not countable dense homogeneous. The open sets form a chain, and a homogeneous space
of this kind has no continuous compact-open group operations.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster.

Reorganised as a library module by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open TopologyByExample.SpaceProperties.OpenLongRayHomeo

namespace TopologyByExample

/-- The open long ray with the lower sets as its open sets. -/
@[expose] def LowerLongRay : Type := WithLowerSet OpenLongRay

namespace LowerLongRay

open LowerSetHomeo

/-- The open sets are the lower sets. -/
instance : TopologicalSpace LowerLongRay := inferInstanceAs (TopologicalSpace (WithLowerSet _))

/-- The space has two points. -/
instance nontrivial : Nontrivial LowerLongRay := inferInstanceAs (Nontrivial OpenLongRay)

/-- The space is T₀. -/
instance t0Space : T0Space LowerLongRay := LowerSetHomeo.t0Space (P := OpenLongRay)

/-- Intersections of lower sets are lower sets. -/
instance alexandrovDiscrete : AlexandrovDiscrete LowerLongRay :=
  inferInstanceAs (AlexandrovDiscrete (WithLowerSet OpenLongRay))

/-- The open sets form a chain, so all subsets are connected. -/
instance hereditarilyConnectedSpace : HereditarilyConnectedSpace LowerLongRay :=
  hereditarilyConnectedSpace_iff_isChain_isOpen.2 fun _ hs _ ht _ ↦
    (Topology.IsLowerSet.isOpen_iff_isLowerSet (α := WithLowerSet OpenLongRay) |>.1 hs).total
      (α := OpenLongRay) (Topology.IsLowerSet.isOpen_iff_isLowerSet
        (α := WithLowerSet OpenLongRay) |>.1 ht)

/-- No point is closed. -/
theorem not_t1Space : ¬T1Space LowerLongRay := by
  obtain ⟨a, b, hab⟩ := exists_pair_lt OpenLongRay
  exact LowerSetHomeo.not_t1Space hab

/-- The ray has no greatest element, so the space is not compact. -/
theorem not_compactSpace : ¬CompactSpace LowerLongRay :=
  LowerSetHomeo.not_compactSpace (P := OpenLongRay)

/-- An order automorphism takes any given point of the open long ray to any other one. -/
theorem exists_orderIso (a b : OpenLongRay) : ∃ e : OpenLongRay ≃o OpenLongRay, e a = b := by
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

/-- The automorphisms of the ray act transitively. -/
instance homogeneousSpace : HomogeneousSpace LowerLongRay := by
  refine ⟨fun a b ↦ ?_⟩
  obtain ⟨e, he⟩ := exists_orderIso a b
  exact ⟨ofOrderIso e, he⟩

/-- Every homeomorphism is an automorphism of the ray, and these have fixed points. -/
instance homeomorphismFixedPointProperty : HomeomorphismFixedPointProperty LowerLongRay := by
  refine ⟨fun h ↦ ?_⟩
  obtain ⟨a, ha⟩ := hfpp_openLongRay.out (toOrderIso (P := OpenLongRay) h).toHomeomorph
  exact ⟨a, ha⟩

/-- No homeomorphism exchanges two points, since it preserves the order. -/
theorem not_bihomogeneousSpace : ¬BihomogeneousSpace LowerLongRay := by
  intro hb
  apply not_bihomogeneous_openLongRay
  refine ⟨fun a b ↦ ?_⟩
  obtain ⟨h, ha, hb⟩ := hb.out a b
  exact ⟨(toOrderIso (P := OpenLongRay) h).toHomeomorph, ha, hb⟩

/-- Some countable dense set has a greatest element and another one has none. -/
theorem not_countableDenseHomogeneousSpace : ¬CountableDenseHomogeneousSpace LowerLongRay := by
  intro hc
  let R : Set (WithLowerSet OpenLongRay) := range fun n ↦ WithLowerSet.toLowerSet (OpenLongRay.r n)
  obtain ⟨s, hs, hs0⟩ : ∃ s : ℕ → OpenLongRay, StrictMono s ∧ OpenLongRay.r 0 < s 0 := by
    obtain ⟨b, hb⟩ := exists_gt (OpenLongRay.r 0)
    obtain ⟨s, hs, hs0⟩ := Nat.exists_strictMono' b
    exact ⟨s, hs, hs0 ▸ hb⟩
  let S : Set (WithLowerSet OpenLongRay) := range fun n ↦ WithLowerSet.toLowerSet (s n)
  have hdense : Dense R := dense_of_forall_exists_le fun a ↦ by
    obtain ⟨n, hn⟩ := OpenLongRay.exists_r_lt (WithLowerSet.ofLowerSet a)
    exact ⟨_, mem_range_self n, hn.le⟩
  obtain ⟨h, hh⟩ : ∃ h : WithLowerSet OpenLongRay ≃ₜ WithLowerSet OpenLongRay, h '' R = R ∪ S :=
    hc.out R (R ∪ S) (countable_range _) hdense ((countable_range _).union (countable_range _))
      (hdense.mono subset_union_left)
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

/-- Some homeomorphism moves a point and the space is hereditarily connected, so composition or
inversion is discontinuous in the compact-open topology. -/
theorem not_compactOpenHomeoGroup : ¬CompactOpenHomeoGroup LowerLongRay := by
  intro _
  have hr : RigidSpace LowerLongRay := rigidSpace_of_compactOpenHomeoGroup
  obtain ⟨a, b, hab⟩ := exists_pair_ne LowerLongRay
  obtain ⟨h, hh⟩ := HomogeneousSpace.out a b
  exact hab (by rw [← hh, hr.out h]; rfl)

end LowerLongRay

end TopologyByExample
