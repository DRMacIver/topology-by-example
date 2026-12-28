/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteDiscreteSubspaces
public import TopologyByExample.Theorems.BasisMultiplicityOrder

/-!
# Counting point-finite families of open sets

For each finite multiplicity, picking one point for each incidence pattern gives
a discrete subspace. If all such subspaces are finite, every point-finite family
of open sets is countable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace NoInfiniteDiscreteSubspace

variable [h : NoInfiniteDiscreteSubspace X]

/-- A point-finite family of open sets is countable if all discrete subspaces are finite. -/
theorem countable_family {B : Set (Set X)} (ho : ∀ U ∈ B, IsOpen U)
    (hf : ∀ x, {U ∈ B | x ∈ U}.Finite) : B.Countable := by
  let I (x : X) := {U ∈ B | x ∈ U}
  let P (n : ℕ) := {s ∈ range I | s.ncard = n}
  have hp (n : ℕ) : (P n).Finite := by
    choose f he using fun s : P n ↦ s.property.1
    have hi : Injective f := fun a b hab ↦ Subtype.ext <|
      (he a).symm.trans ((congrArg I hab).trans (he b))
    have hd : IsDiscrete (range f) := by
      apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
      rintro _ ⟨a, rfl⟩
      refine ⟨⋂₀ I (f a), (hf (f a)).isOpen_sInter (fun U hu ↦ ho U hu.1),
        Subset.antisymm ?_ (singleton_subset_iff.mpr ⟨fun _ hu ↦ hu.2, mem_range_self a⟩)⟩
      rintro _ ⟨hx, b, rfl⟩
      have hs : I (f a) ⊆ I (f b) := fun U hu ↦ ⟨hu.1, hx U hu⟩
      have hr : (I (f b)).ncard ≤ (I (f a)).ncard := by
        rw [he a, he b, a.property.2, b.property.2]
      have hab : a = b := Subtype.ext <|
        (he a).symm.trans ((eq_of_subset_of_ncard_le hs hr (hf (f b))).trans (he b))
      exact congrArg f hab.symm
    exact Set.finite_coe_iff.mp ((finite_range_iff hi).mp (h.out _ hd))
  have hr : (range I).Countable := (countable_iUnion fun n ↦ (hp n).countable).mono
    fun s hs ↦ mem_iUnion.mpr ⟨s.ncard, show s ∈ P s.ncard from ⟨hs, rfl⟩⟩
  refine ((hr.sUnion fun s hs ↦ ?_).insert ∅).mono ?_
  · obtain ⟨x, rfl⟩ := hs
    exact (hf x).countable
  intro U hu
  rcases U.eq_empty_or_nonempty with he | ⟨x, hx⟩
  · exact Or.inl he
  exact Or.inr (mem_sUnion.mpr ⟨I x, mem_range_self x, hu, hx⟩)

/-- In the absence of infinite discrete subspaces a σ-point-finite base is countable. -/
theorem secondCountable (hb : HasSigmaPointFiniteBase X) : SecondCountableTopology X := by
  obtain ⟨B, ho, hf⟩ := hb
  exact ho.secondCountableTopology (countable_iUnion fun n ↦
    countable_family (fun _ hu ↦ ho.isOpen (mem_iUnion_of_mem n hu)) (hf n))

/-- A strict specialisation chain would give a strictly decreasing sequence of ranks. -/
theorem noetherian_of_pointFinite (hb : HasPointFiniteBase X) : NoetherianSpace X := by
  by_contra hn
  obtain ⟨g, hg⟩ := exists_specializes_chain hn
  obtain ⟨r, hr⟩ := hb.exists_rank
  obtain ⟨i, hi⟩ := Nat.sInf_mem (range_nonempty (r ∘ g))
  have hs := (hr (g (i + 1)) (g i) (hg i (i + 1) i.lt_succ_self).1.mem_closure).2
  exact (hg i (i + 1) i.lt_succ_self).2
    (specLE_iff_specializes.mp (hs (hi.le.trans (Nat.sInf_le (mem_range_self (i + 1))))))

end NoInfiniteDiscreteSubspace

/-- All open sets are finite unions from a countable base. -/
theorem countablyManyOpenSets_of_noetherian [NoetherianSpace X] [SecondCountableTopology X] :
    CountablyManyOpenSets X := by
  classical
  let B := countableBasis X
  have : Countable B := (countable_countableBasis X).to_subtype
  let f : Finset B → Opens X := fun s ↦ ⟨⋃ b ∈ s, (b : Set X),
    isOpen_biUnion fun b _ ↦ isOpen_of_mem_countableBasis b.property⟩
  apply Surjective.countable (f := f)
  intro U
  let I := {b : B // (b : Set X) ⊆ U}
  have hcov : (U : Set X) ⊆ ⋃ b : I, (b.val : Set X) := by
    intro x hx
    obtain ⟨A, ha, hxA, hs⟩ := (isBasis_countableBasis X).exists_subset_of_mem_open hx U.isOpen
    exact mem_iUnion.mpr ⟨⟨⟨A, ha⟩, hs⟩, hxA⟩
  obtain ⟨s, hs⟩ := (NoetherianSpace.isCompact (U : Set X)).elim_finite_subcover _
    (fun b : I ↦ isOpen_of_mem_countableBasis b.val.property) hcov
  refine ⟨s.image Subtype.val, SetLike.coe_injective (Subset.antisymm ?_ (hs.trans ?_))⟩
  · refine iUnion₂_subset fun b h ↦ ?_
    obtain ⟨a, -, rfl⟩ := Finset.mem_image.mp h
    exact a.property
  exact iUnion₂_subset fun b h ↦ subset_biUnion_of_mem (Finset.mem_image_of_mem _ h)

end TopologyByExample
