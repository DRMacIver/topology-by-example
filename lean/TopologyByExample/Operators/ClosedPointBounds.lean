/-
Copyright (c) 2026 Evgenii Pavlov, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver
-/
module

public import TopologyByExample.Operators.SparseTwin001
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Spaces.PrimeIdealTopology
import Mathlib.Data.Nat.PrimeFin

/-!
# Closed points in hyperconnected spaces

The irredundant-cover argument of HyperconnectedDimension (TinyBundle049)
only requires the selected points to be closed. Here we apply that observation
to closed extensions and to the prime spectrum of the integers.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X]

/-- A hyperconnected collectionwise Hausdorff space has at most one closed point. -/
theorem closed_points_equal [PreirreducibleSpace X] [CollectionwiseHausdorffSpace X]
    {a b : X} (ha : IsClosed ({a} : Set X)) (hb : IsClosed ({b} : Set X)) : a = b := by
  by_contra hn
  let D : Set X := {a, b}
  have hd : IsDiscrete D := by
    rw [isDiscrete_iff_forall_mem_exists_isOpen]
    rintro _ (rfl | h)
    · exact ⟨_, hb.isOpen_compl, by ext x; simp [D]; grind⟩
    · rw [mem_singleton_iff] at h
      subst h
      exact ⟨_, ha.isOpen_compl, by ext x; simp [D]; grind⟩
  obtain ⟨U, ho, hm, hp⟩ := CollectionwiseHausdorffSpace.expand D (ha.union hb) hd
  let i : D := ⟨a, by simp [D]⟩
  let j : D := ⟨b, by simp [D]⟩
  obtain ⟨z, hi, hj⟩ := nonempty_preirreducible_inter (ho i) (ho j) ⟨_, hm i⟩ ⟨_, hm j⟩
  exact (hp (show i ≠ j from fun h ↦ hn (congrArg Subtype.val h))).ne_of_mem hi hj rfl

/-- A family of distinct closed points in a finite-dimensional hyperconnected space is finite. -/
theorem finite_closed_points [PreirreducibleSpace X] [FiniteDimensionalSpace X]
    (f : Y ↪ X) (hf : ∀ y, IsClosed ({f y} : Set X)) : Finite Y := by
  classical
  by_contra! h
  obtain ⟨n, hd⟩ := FiniteDimensionalSpace.out (X := X)
  let e := (Fin.valEmbedding (n := n + 2)).trans ((Infinite.natEmbedding Y).trans f)
  have : Nonempty X := ⟨e 0⟩
  let U := fun i ↦ (e '' ({i}ᶜ : Set (Fin (n + 2))))ᶜ
  have hU (i) : IsOpen (U i) := by
    unfold U
    rw [isOpen_compl_iff, image_eq_iUnion]
    exact (toFinite _).isClosed_biUnion fun j _ ↦ hf _
  have hm (i) : e i ∈ U i := by simp [U]
  have hc : (⋃ i, U i) = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ range e
    · obtain ⟨i, rfl⟩ := hx
      exact mem_iUnion.mpr ⟨i, hm i⟩
    · exact mem_iUnion.mpr ⟨0, fun ⟨i, _, hi⟩ ↦ hx ⟨i, hi⟩⟩
  obtain ⟨V, ho, hs, hv, hord⟩ := hd _ U hU hc
  have hn (i) : (V i).Nonempty := by
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hv.symm ▸ mem_univ (e i) : e i ∈ ⋃ j, V j)
    have : i = j := by
      by_contra hne
      exact hs j hj ⟨i, hne, rfl⟩
    exact ⟨e i, this.symm ▸ hj⟩
  have hi (s : Finset (Fin (n + 2))) : (⋂ i ∈ s, V i).Nonempty := by
    induction s using Finset.induction_on with
    | empty => simp
    | @insert i s _ ih =>
      rw [Finset.set_biInter_insert]
      exact nonempty_preirreducible_inter (ho i)
        (isOpen_biInter_finset fun j _ ↦ ho j) (hn i) ih
  obtain ⟨x, hx⟩ := hi Finset.univ
  have hall : {i | x ∈ V i} = univ :=
    eq_univ_of_forall fun i ↦ mem_iInter₂.mp hx i (Finset.mem_univ i)
  have hbound := hord x
  rw [hall, ncard_univ, Nat.card_fin] at hbound
  omega

namespace ClosedExtension

variable [T1Space X]

private theorem closed_some (x : X) : IsClosed ({some x} : Set (ClosedExtension X)) := by
  simpa using isClosedEmbedding_some.isClosedMap _ (isClosed_singleton (x := x))

/-- The extra point prevents separation of any two distinct closed points. -/
theorem not_collectionwiseHausdorff [Nontrivial X] :
    ¬CollectionwiseHausdorffSpace (ClosedExtension X) := by
  intro h
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  exact hab (some_injective (closed_points_equal (closed_some a) (closed_some b)))

/-- A T₁ space with finite-dimensional closed extension is finite. -/
theorem finite_of_finiteDimensional [FiniteDimensionalSpace (ClosedExtension X)] : Finite X :=
  finite_closed_points ⟨some, some_injective⟩ closed_some

end ClosedExtension

namespace PrimeIdealTopology

private def primeEmbedding : Nat.Primes ↪ PrimeSpectrum ℤ where
  toFun p := ofPrime p.val p.property
  inj' := by
    intro p q h
    have hd {i j : Nat.Primes} (he : ofPrime i.val i.property = ofPrime j.val j.property) :
        j.val ∣ i.val := by
      have hm : (i.val : ℤ) ∈ (ofPrime j.val j.property).asIdeal := he ▸ Ideal.subset_span rfl
      exact Int.natCast_dvd.mp (Ideal.mem_span_singleton.mp hm)
    exact Subtype.ext (Nat.dvd_antisymm (hd h.symm) (hd h))

/-- The prime spectrum of the integers has infinitely many closed points. -/
theorem not_finiteDimensional : ¬FiniteDimensionalSpace (PrimeSpectrum ℤ) := by
  intro h
  have : Finite Nat.Primes :=
    finite_closed_points primeEmbedding fun p ↦ isClosed_singleton_ofPrime _ p.property
  exact _root_.not_finite Nat.Primes

/-- The generic point obstructs separating distinct closed primes. -/
theorem not_collectionwiseHausdorff : ¬CollectionwiseHausdorffSpace (PrimeSpectrum ℤ) := by
  intro h
  obtain ⟨p, q, hpq⟩ := exists_pair_ne Nat.Primes
  exact hpq (primeEmbedding.injective
    (closed_points_equal (isClosed_singleton_ofPrime _ p.property)
      (isClosed_singleton_ofPrime _ q.property)))

end PrimeIdealTopology

end TopologyByExample
