/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarClosedSets
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Topology.Separation.Regular

/-!
# Closed discrete subsets of regular star-compact spaces

For each possible finite selection, a large closed discrete set supplies
a point whose only covering neighbourhood misses the selected members.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology Order
open Cardinal hiding univ

namespace TopologyByExample.StarCover.StarCompact

variable {X : Type*} [TopologicalSpace X] [RegularSpace X] {D : Set X}

/-- In a regular space the family form of star-compactness bounds
the cardinality of any infinite closed discrete subset strictly. -/
theorem strict_bound (h : StarCompact X) (hc : IsClosed D) (hd : IsDiscrete D)
    (hi : D.Infinite) : #D < #X := by
  by_contra! hx
  have : Infinite D := hi.to_subtype
  have : Infinite X := Infinite.of_injective (Subtype.val : D → X) Subtype.val_injective
  have hle : #(Finset X × ℕ) ≤ #D := by
    simpa only [mk_prod, mk_nat, lift_uzero, lift_aleph0, mk_finset_of_infinite,
      mk_mul_aleph0_eq] using hx
  obtain ⟨e⟩ := hle
  let f := Subtype.val ∘ e
  have hf : Injective f := Subtype.val_injective.comp e.injective
  have hn (x : X) : (D \ {x})ᶜ ∈ 𝓝 x :=
    (isClosed_of_subset_discrete_closed sdiff_subset hd hc).isOpen_compl.mem_nhds
      (fun h ↦ h.2 rfl)
  choose V hv hsub using fun x ↦ (hasBasis_opens_closure x).mem_iff.mp (hn x)
  let F (x : X) := {y ∈ ((invFun f x).1 : Set X) | x ∈ D ∧ y ≠ x}
  let W (x : X) := V x ∩ ⋂ y ∈ F x, (closure (V y))ᶜ
  have ho (x) : IsOpen (W x) := by
    have hfin : (F x).Finite := (invFun f x).1.finite_toSet.subset fun _ hy ↦ hy.1
    exact (hv x).2.inter (hfin.isOpen_biInter fun _ _ ↦ isClosed_closure.isOpen_compl)
  have hm (x) : x ∈ W x :=
    ⟨(hv x).1, mem_iInter₂.mpr fun y hy hh ↦ hsub y hh ⟨hy.2.1, Ne.symm hy.2.2⟩⟩
  obtain ⟨A, ha, hit⟩ := FamilyStar.elim (b := .finite) h W ho fun x ↦ ⟨x, hm x⟩
  have hfin : A.Finite := ha
  have hinf := infinite_range_of_injective (f := fun n : ℕ ↦ f (hfin.toFinset, n))
    (fun _ _ h ↦ (Prod.mk.inj (hf h)).2)
  obtain ⟨_, ⟨n, rfl⟩, hn⟩ := hinf.exists_notMem_finite hfin
  let d := f (hfin.toFinset, n)
  have hd' : d ∈ D := (e _).property
  obtain ⟨x, hx, y, hy, z, hz, hz'⟩ := hit d
  have he : d = x := by
    by_contra hne
    exact hsub x (subset_closure hx.1) ⟨hd', hne⟩
  subst x
  have hyf : y ∈ F d := by
    refine ⟨?_, hd', fun he ↦ hn (show d ∈ A from he ▸ hy)⟩
    rw [show invFun f d = (hfin.toFinset, n) from leftInverse_invFun hf _]
    exact hfin.mem_toFinset.mpr hy
  exact mem_iInter₂.mp hz.2 y hyf (subset_closure hz'.1)

/-- At cardinality aleph one all closed discrete sets are countable. -/
theorem countableExtent (h : StarCompact X) (hx : #X = ℵ₁) :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  refine countableExtent_iff.mpr fun D hc hd ↦ by_contra fun hu ↦ ?_
  have hi : D.Infinite := fun hf ↦ hu hf.countable
  exact hu (le_aleph0_iff_set_countable.mp
    (lt_aleph_one_iff.mp ((h.strict_bound hc hd hi).trans_eq hx)))

/-- At size at most continuum, a closed discrete set of size continuum is impossible. -/
theorem no_closedDiscreteContinuum (h : StarCompact X) (hx : #X ≤ 𝔠) :
    ¬ ∃ D : Set X, IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D := by
  rintro ⟨D, hc, hd, he⟩
  have hi : D.Infinite := aleph0_le_mk_set.mp (aleph0_le_continuum.trans he)
  exact (h.strict_bound hc hd hi).not_ge (hx.trans he)

end TopologyByExample.StarCover.StarCompact
