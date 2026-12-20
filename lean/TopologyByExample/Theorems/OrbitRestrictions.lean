/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AbelianExceptionalPoints
public import TopologyByExample.Theorems.LeafBundle027
public import TopologyByExample.Cardinals.Inequalities

/-!
# Counting translates of local π-bases

In an abelian homeomorphism group, intersections of the images of local
π-base elements at orbit representatives give intersections for every
nonempty open set. Semiregularity then detects the action on distinguishable
points. An orbit containing two indistinguishable points is just that pair.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.OrbitRestrictions

variable {X : Type*} [TopologicalSpace X] [SemiregularSpace X]

private theorem mem_of_intersections {f g : X ≃ₜ X}
    (h : ∀ U : Set X, IsOpen U → U.Nonempty → (f '' U ∩ g '' U).Nonempty)
    {x : X} {W : Set X} (ho : IsOpen W) (hx : f x ∈ W) : g x ∈ W := by
  obtain ⟨V, hv, hxv, hs⟩ := SemiregularSpace.isTopologicalBasis.exists_subset_of_mem_open hx ho
  have hr : IsRegularOpen V := hv
  have hopen := hr.isOpen.preimage f.continuous
  have hsub : g '' (f ⁻¹' V) ⊆ closure V := by
    rintro _ ⟨y, hy, rfl⟩
    by_contra hn
    obtain ⟨z, ⟨a, ha, rfl⟩, b, hb, he⟩ := h (f ⁻¹' V ∩ g ⁻¹' (closure V)ᶜ)
      (hopen.inter (isClosed_closure.isOpen_compl.preimage g.continuous)) ⟨y, hy, hn⟩
    exact hb.2 (he.symm ▸ (subset_closure ha.1 : f a ∈ closure V))
  apply hs
  rw [← isRegularOpen_iff.mp hr]
  exact interior_maximal hsub (g.isOpenMap _ hopen) (mem_image_of_mem g hxv)

variable [AbelianHomeomorphismGroup X] [CountablePiCharacter X]

private theorem codes [Nonempty X] [Countable (Quotient (homeoOrbitSetoid X))]
    {D : Set X} (hd : Dense D) :
    ∃ c : (X ≃ₜ X) → ℕ → D, ∀ f g, c f = c g → ∀ x, Inseparable (f x) (g x) := by
  let Q := Quotient (homeoOrbitSetoid X)
  have : Nonempty Q := ⟨Quotient.mk (homeoOrbitSetoid X) (Classical.arbitrary X)⟩
  obtain ⟨e, he⟩ := exists_surjective_nat (Q × ℕ)
  choose B hb using fun q : Q ↦ PiBounds.local_family q.out
  let A := fun n ↦ B (e n).1 (e n).2
  have pick (f : X ≃ₜ X) (n : ℕ) : ∃ d : D, d.val ∈ f '' A n := by
    obtain ⟨ho, hn⟩ := (hb (e n).1).1 _ (mem_range_self (e n).2)
    obtain ⟨d, h, hd'⟩ := hd.inter_open_nonempty _ (f.isOpenMap _ ho) (hn.image f)
    exact ⟨⟨d, hd'⟩, h⟩
  choose c hc using pick
  have meet (f g : X ≃ₜ X) (heq : c f = c g) (U : Set X) (hu : IsOpen U)
      (hne : U.Nonempty) : (f '' U ∩ g '' U).Nonempty := by
    obtain ⟨x, hx⟩ := hne
    let q : Q := Quotient.mk (homeoOrbitSetoid X) x
    obtain ⟨t, ht⟩ := Quotient.exact (Quotient.out_eq q)
    obtain ⟨_, ⟨k, rfl⟩, hs⟩ := (hb q).2 _ (hu.preimage t.continuous)
      (show t q.out ∈ U from ht.symm ▸ hx)
    obtain ⟨n, hn⟩ := he (q, k)
    have hsub : A n ⊆ t ⁻¹' U := by simpa only [A, hn] using hs
    have move (a : X ≃ₜ X) : t (c a n).val ∈ a '' U := by
      obtain ⟨y, hy, hy'⟩ := hc a n
      refine ⟨t y, hsub hy, ?_⟩
      rw [← hy']
      exact congrArg (fun u : X ≃ₜ X ↦ u y) (AbelianHomeomorphismGroup.out t a)
    exact ⟨_, move f, by rw [heq]; exact move g⟩
  refine ⟨c, fun f g heq x ↦ inseparable_iff_forall_isOpen.mpr fun W ho ↦ ?_⟩
  exact ⟨mem_of_intersections (meet f g heq) ho, mem_of_intersections (meet g f heq.symm) ho⟩

/-- Countably many orbits suffice for the continuum bound, without a separation axiom
beyond semiregularity. -/
theorem card_bound_countable [Countable (Quotient (homeoOrbitSetoid X))]
    (hd : Cardinals.density X ≤ 𝔠) : #X ≤ 𝔠 := by
  rcases isEmpty_or_nonempty X with he | he
  · exact mk_le_aleph0.trans aleph0_le_continuum
  obtain ⟨D, hD, hc⟩ := Cardinals.exists_dense_mk_le_density X
  obtain ⟨c, hcode⟩ := codes hD
  let q := Quotient.mk (homeoOrbitSetoid X)
  refine le_trans (b := #(Quotient (homeoOrbitSetoid X)) * 𝔠) ?_
    ((mul_le_mul' (mk_le_aleph0.trans aleph0_le_continuum) le_rfl).trans_eq continuum_mul_self)
  apply mk_le_mk_mul_of_mk_preimage_le q
  intro a
  choose f hf using fun y : (q ⁻¹' {a}) ↦ Quotient.exact
    ((Quotient.out_eq a).trans (show q y.val = a from y.property).symm)
  refine le_trans (b := #(ℕ → D) * 𝔠) ?_
    ((mul_le_mul' (PiBounds.seq_size (hc.trans hd)) le_rfl).trans_eq continuum_mul_self)
  apply mk_le_mk_mul_of_mk_preimage_le (c ∘ f)
  intro u
  refine le_trans (b := ℵ₀) (le_aleph0_iff_set_countable.mpr ?_) aleph0_le_continuum
  let F := (c ∘ f) ⁻¹' {u}
  rcases F.subsingleton_or_nontrivial with h | ⟨x, hx, y, hy, hne⟩
  · exact h.countable
  have hi : Inseparable x.val y.val := by
    have hc' : c (f x) = c (f y) := (show c (f x) = u from hx).trans
      (show c (f y) = u from hy).symm
    simpa only [hf] using hcode _ _ hc' a.out
  have hsub : F ⊆ Subtype.val ⁻¹' ({x.val, y.val} : Set X) := by
    intro z _
    change z.val ∈ ({x.val, y.val} : Set X)
    rw [← AbelianExceptionalPoints.orbit_eq_pair (fun e ↦ hne (Subtype.ext e.symm)) hi]
    exact Quotient.exact ((show q x.val = a from x.property).trans
      (show q z.val = a from z.property).symm)
  exact (((finite_singleton y.val).insert x.val).preimage
    Subtype.val_injective.injOn).countable.mono hsub

/-- A semiregular space of countable π-character and density at most the continuum
has size at most the continuum if its homeomorphism group is abelian with finitely
many orbits. -/
theorem card_bound [FinitelyManyOrbitsSpace X] (hd : Cardinals.density X ≤ 𝔠) :
    #X ≤ 𝔠 := by
  have := FinitelyManyOrbitsSpace.out (X := X)
  exact card_bound_countable hd

end TopologyByExample.OrbitRestrictions
