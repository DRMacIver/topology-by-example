/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.Theorems.SequentialOrbitCodes
public import TopologyByExample.Theorems.SeparationMore

/-!
# Cardinality from regular open separation of orbits

For commuting homeomorphisms, two ways of counting distinguishable images of
orbit representatives use only separation by regular open sets. We also give
the common reduction to a bound for families of homeomorphisms.

The translate and coding arguments adapt David R. MacIver's proofs in
OrbitRestrictions and SequentialOrbitCodes.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.OrbitRestrictions

universe u

variable {X : Type u} [TopologicalSpace X]

private def MeetImages (f g : X ≃ₜ X) : Prop :=
  ∀ U : Set X, IsOpen U → U.Nonempty → (f '' U ∩ g '' U).Nonempty

private theorem eq_of_meet [SemiHausdorffSpace X] {f g : X ≃ₜ X}
    (h : MeetImages f g) (x : X) : f x = g x := by
  by_contra hn
  obtain ⟨V, hr, hx, hg⟩ := SemiHausdorffSpace.out hn
  have ho := hr.isOpen.preimage f.continuous
  have hs : g '' (f ⁻¹' V) ⊆ closure V := by
    rintro _ ⟨y, hy, rfl⟩
    by_contra hno
    obtain ⟨_, ⟨a, ha, rfl⟩, b, hb, he⟩ := h (f ⁻¹' V ∩ g ⁻¹' (closure V)ᶜ)
      (ho.inter (isClosed_closure.isOpen_compl.preimage g.continuous)) ⟨y, hy, hno⟩
    exact hb.2 (he.symm ▸ (subset_closure ha.1 : f a ∈ closure V))
  apply hg
  rw [← isRegularOpen_iff.mp hr]
  exact interior_maximal hs (g.isOpenMap _ ho) (mem_image_of_mem g hx)

variable [AbelianHomeomorphismGroup X] [FinitelyManyOrbitsSpace X]

private theorem total_of_meet
    (hsep : ∀ f g : X ≃ₜ X, MeetImages f g → ∀ x, Inseparable (f x) (g x))
    (bound : ∀ (I : Type u) (e : I → X ≃ₜ X),
      (∀ i j, MeetImages (e i) (e j) → i = j) → #I ≤ 𝔠) : #X ≤ 𝔠 := by
  have := FinitelyManyOrbitsSpace.out (X := X)
  let q := Quotient.mk (homeoOrbitSetoid X)
  refine le_trans (b := #(Quotient (homeoOrbitSetoid X)) * 𝔠) ?_
    ((mul_le_mul' (mk_le_aleph0.trans aleph0_le_continuum) le_rfl).trans_eq continuum_mul_self)
  apply mk_le_mk_mul_of_mk_preimage_le q
  intro a
  let S := q ⁻¹' {a}
  choose f hf using fun y : S ↦ Quotient.exact
    ((Quotient.out_eq a).trans (show q y.val = a from y.property).symm)
  by_cases h : ∃ x y : S, x ≠ y ∧ Inseparable x.val y.val
  · obtain ⟨x, y, hne, hi⟩ := h
    have hs : S ⊆ {x.val, y.val} := by
      intro z hz
      rw [← AbelianExceptionalPoints.orbit_eq_pair (fun e ↦ hne (Subtype.ext e.symm)) hi]
      exact Quotient.exact ((show q x.val = a from x.property).trans (show q z = a from hz).symm)
    exact (le_aleph0_iff_set_countable.mpr
      (((finite_singleton y.val).insert x.val).subset hs).countable).trans aleph0_le_continuum
  apply bound S f
  intro x y hm
  by_contra hn
  exact h ⟨x, y, hn, by simpa only [hf] using hsep _ _ hm a.out⟩

private theorem translates [Nonempty X] [CountablePiCharacter X] :
    ∃ B : ℕ → Set X, (∀ n, IsOpen (B n) ∧ (B n).Nonempty) ∧
      ∀ f g : X ≃ₜ X, (∀ n, (f '' B n ∩ g '' B n).Nonempty) → MeetImages f g := by
  have := FinitelyManyOrbitsSpace.out (X := X)
  let Q := Quotient (homeoOrbitSetoid X)
  have : Nonempty Q := ⟨Quotient.mk (homeoOrbitSetoid X) (Classical.arbitrary X)⟩
  obtain ⟨e, he⟩ := exists_surjective_nat (Q × ℕ)
  choose B hb using fun q : Q ↦ PiBounds.local_family q.out
  let A := fun n ↦ B (e n).1 (e n).2
  refine ⟨A, fun n ↦ (hb (e n).1).1 _ (mem_range_self (e n).2), ?_⟩
  intro f g hm U hu hne
  obtain ⟨x, hx⟩ := hne
  let q : Q := Quotient.mk (homeoOrbitSetoid X) x
  obtain ⟨t, ht⟩ := Quotient.exact (Quotient.out_eq q)
  obtain ⟨_, ⟨k, rfl⟩, hs⟩ := (hb q).2 _ (hu.preimage t.continuous)
    (show t q.out ∈ U from ht.symm ▸ hx)
  obtain ⟨n, hn⟩ := he (q, k)
  have hsub : A n ⊆ t ⁻¹' U := by simpa only [A, hn] using hs
  obtain ⟨z, hz, hz'⟩ := hm n
  have move (a : X ≃ₜ X) (ha : z ∈ a '' A n) : t z ∈ a '' U := by
    obtain ⟨y, hy, rfl⟩ := ha
    exact ⟨t y, hsub hy, congrArg (fun u : X ≃ₜ X ↦ u y) (AbelianHomeomorphismGroup.out t a)⟩
  exact ⟨_, move f hz, move g hz'⟩

variable [SemiHausdorffSpace X]

/-- In semi-Hausdorff spaces with finitely many orbits and commuting homeomorphisms,
a small dense set and countable π-character bound cardinality. -/
theorem semi_pi [CountablePiCharacter X] (hd : Cardinals.density X ≤ 𝔠) : #X ≤ 𝔠 := by
  rcases isEmpty_or_nonempty X with he | he
  · exact mk_le_aleph0.trans aleph0_le_continuum
  obtain ⟨B, hb, hm⟩ := translates (X := X)
  obtain ⟨D, hD, hc⟩ := Cardinals.exists_dense_mk_le_density X
  apply total_of_meet (fun _ _ h x ↦ by rw [eq_of_meet h x])
  intro I e hi
  have pick (i : I) (n : ℕ) : ∃ d : D, d.val ∈ e i '' B n := by
    obtain ⟨d, h, hd'⟩ := hD.inter_open_nonempty _ ((e i).isOpenMap _ (hb n).1)
      ((hb n).2.image (e i))
    exact ⟨⟨d, hd'⟩, h⟩
  choose c hmem using pick
  refine (mk_le_of_injective (f := c) ?_).trans (PiBounds.seq_size (hc.trans hd))
  intro i j heq
  exact hi _ _ (hm _ _ fun n ↦ ⟨_, hmem i n, by rw [heq]; exact hmem j n⟩)

/-- Sequentiality can replace countable π-character in the semi-Hausdorff bound. -/
theorem semi_sequential [SequentialSpace X] (hd : Cardinals.density X ≤ 𝔠) : #X ≤ 𝔠 := by
  rcases isEmpty_or_nonempty X with he | he
  · exact mk_le_aleph0.trans aleph0_le_continuum
  have := FinitelyManyOrbitsSpace.out (X := X)
  obtain ⟨C, hc, hcov, hlink⟩ := cover_of_sequential hd
  let Q := Quotient (homeoOrbitSetoid X)
  let q := Quotient.mk (homeoOrbitSetoid X)
  have : Nonempty Q := ⟨q (Classical.arbitrary X)⟩
  obtain ⟨e, he⟩ := exists_surjective_nat Q
  have pick (x : X) : ∃ A : C, x ∈ A.val := by
    obtain ⟨A, hA, hx⟩ := mem_sUnion.mp (hcov.symm ▸ mem_univ x : x ∈ ⋃₀ C)
    exact ⟨⟨A, hA⟩, hx⟩
  choose c hmem using pick
  apply total_of_meet (fun _ _ h x ↦ by rw [eq_of_meet h x])
  intro I f hi
  let code (i : I) := fun n ↦ c (f i (e n).out)
  refine (mk_le_of_injective (f := code) ?_).trans (PiBounds.seq_size hc)
  intro i j heq
  apply hi
  intro U hu hne
  obtain ⟨x, hx⟩ := hne
  obtain ⟨n, hn⟩ := he (q x)
  obtain ⟨t, ht⟩ := Quotient.exact ((Quotient.out_eq (e n)).trans hn)
  have move (a : X ≃ₜ X) : a (e n).out ∈ t ⁻¹' (a '' U) := by
    refine ⟨x, hx, ?_⟩
    simpa only [Homeomorph.trans_apply, ht] using
      congrArg (fun u : X ≃ₜ X ↦ u (e n).out) (AbelianHomeomorphismGroup.out t a)
  obtain ⟨y, hy, hy'⟩ := hlink _ (code j n).property _ _
    (((f i).isOpenMap _ hu).preimage t.continuous) (((f j).isOpenMap _ hu).preimage t.continuous)
    ⟨_, move _, by rw [← heq]; exact hmem _⟩ ⟨_, move _, hmem _⟩
  exact ⟨t y, hy, hy'⟩

end TopologyByExample.OrbitRestrictions
