/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrbitRestrictions
import all TopologyByExample.Theorems.OrbitRestrictions
import all TopologyByExample.Theorems.LeafBundle027
import all TopologyByExample.Theorems.NetworkMultiplicity

/-!
# Counting translates using sequential closure

Sets whose points cannot be separated by disjoint open neighbourhoods
give codes for images of orbit representatives. Taking all limits of
selections from a sequence of such sets preserves the separation condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.OrbitRestrictions

variable {X : Type*} [TopologicalSpace X] [SequentialSpace X]

private def linked (S : Set X) : Prop :=
  ∀ U V : Set X, IsOpen U → IsOpen V → (U ∩ S).Nonempty → (V ∩ S).Nonempty →
    (U ∩ V).Nonempty

private def limits (s : ℕ → {A : Set X // linked A}) : {A : Set X // linked A} :=
  ⟨{x | ∃ u : ℕ → X, (∀ n, u n ∈ (s n).val) ∧ Tendsto u atTop (𝓝 x)}, by
    rintro U V hu hv ⟨x, hx, u, he, ht⟩ ⟨y, hy, v, hf, hs⟩
    obtain ⟨n, hn, hm⟩ := ((ht.eventually (hu.mem_nhds hx)).and
      (hs.eventually (hv.mem_nhds hy))).exists
    exact (s n).property U V hu hv ⟨_, hn, he n⟩ ⟨_, hm, hf n⟩⟩

/-- A sequential space of density at most continuum is covered by at most
continuum many sets, each meeting no two disjoint open sets. -/
theorem cover_of_sequential (hd : Cardinals.density X ≤ 𝔠) :
    ∃ C : Set (Set X), #C ≤ 𝔠 ∧ ⋃₀ C = Set.univ ∧
      ∀ A ∈ C, ∀ U V : Set X, IsOpen U → IsOpen V → (U ∩ A).Nonempty →
        (V ∩ A).Nonempty → (U ∩ V).Nonempty := by
  obtain ⟨D, hD, hc⟩ := Cardinals.exists_dense_mk_le_density X
  let sing (d : D) : {A : Set X // linked A} :=
    ⟨{d.val}, by
      rintro U V _ _ ⟨x, hx, he⟩ ⟨y, hy, hf⟩
      rw [mem_singleton_iff] at he hf
      exact ⟨d.val, he ▸ hx, hf ▸ hy⟩⟩
  obtain ⟨F, hsub, hsize, hclosed⟩ := PiBounds.close_countable (range sing)
    (mk_range_le.trans (hc.trans hd)) (fun s _ ↦ limits s)
  let C := Subtype.val '' F
  refine ⟨C, mk_image_le.trans hsize, ?_, ?_⟩
  · have hcl : IsClosed (⋃₀ C) := by
      apply SequentialSpace.isClosed_of_seq
      intro u x hu ht
      have step (n : ℕ) : ∃ A ∈ F, u n ∈ A.val := by
        obtain ⟨_, ⟨A, hA, rfl⟩, he⟩ := mem_sUnion.mp (hu n)
        exact ⟨A, hA, he⟩
      choose s hf he using step
      exact mem_sUnion.mpr ⟨_, ⟨limits s, hclosed s hf (fun _ ↦ (0, 0)), rfl⟩, u, he, ht⟩
    refine hcl.closure_eq.symm.trans (hD.mono ?_).closure_eq
    intro x hx
    exact mem_sUnion.mpr ⟨_, ⟨sing ⟨x, hx⟩, hsub (mem_range_self _), rfl⟩, rfl⟩
  · rintro _ ⟨A, _, rfl⟩
    exact A.property

variable [SemiregularSpace X] [AbelianHomeomorphismGroup X]

/-- Countably many orbits suffice for the sequential cardinality bound. -/
theorem sequential_countable [Countable (Quotient (homeoOrbitSetoid X))]
    (hd : Cardinals.density X ≤ 𝔠) : #X ≤ 𝔠 := by
  classical
  rcases isEmpty_or_nonempty X with he | he
  · exact mk_le_aleph0.trans aleph0_le_continuum
  obtain ⟨C, hc, hcov, hlink⟩ := cover_of_sequential hd
  let Q := Quotient (homeoOrbitSetoid X)
  let q := Quotient.mk (homeoOrbitSetoid X)
  have : Nonempty Q := ⟨q (Classical.arbitrary X)⟩
  obtain ⟨e, he⟩ := exists_surjective_nat Q
  have pick (x : X) : ∃ A : C, x ∈ A.val := by
    obtain ⟨A, hA, hx⟩ := mem_sUnion.mp (hcov.symm ▸ mem_univ x : x ∈ ⋃₀ C)
    exact ⟨⟨A, hA⟩, hx⟩
  choose c hmem using pick
  let code (f : X ≃ₜ X) := fun n ↦ c (f (e n).out)
  have meet (f g : X ≃ₜ X) (heq : code f = code g) (U : Set X) (hu : IsOpen U)
      (hne : U.Nonempty) : (f '' U ∩ g '' U).Nonempty := by
    obtain ⟨x, hx⟩ := hne
    obtain ⟨n, hn⟩ := he (q x)
    obtain ⟨t, ht⟩ := Quotient.exact ((Quotient.out_eq (e n)).trans hn)
    have move (a : X ≃ₜ X) : a (e n).out ∈ t ⁻¹' (a '' U) := by
      refine ⟨x, hx, ?_⟩
      simpa only [Homeomorph.trans_apply, ht] using
        congrArg (fun u : X ≃ₜ X ↦ u (e n).out) (AbelianHomeomorphismGroup.out t a)
    obtain ⟨y, hy, hy'⟩ := hlink _ (code g n).property _ _
      ((f.isOpenMap _ hu).preimage t.continuous) ((g.isOpenMap _ hu).preimage t.continuous)
      ⟨_, move f, by rw [← heq]; exact hmem _⟩ ⟨_, move g, hmem _⟩
    exact ⟨t y, hy, hy'⟩
  refine le_trans (b := #Q * 𝔠) ?_
    ((mul_le_mul' (mk_le_aleph0.trans aleph0_le_continuum) le_rfl).trans_eq continuum_mul_self)
  apply mk_le_mk_mul_of_mk_preimage_le q
  intro a
  choose f hf using fun y : (q ⁻¹' {a}) ↦ Quotient.exact
    ((Quotient.out_eq a).trans (show q y.val = a from y.property).symm)
  refine le_trans (b := #(ℕ → C) * 𝔠) ?_
    ((mul_le_mul' (PiBounds.seq_size hc) le_rfl).trans_eq continuum_mul_self)
  apply mk_le_mk_mul_of_mk_preimage_le (code ∘ f)
  intro u
  refine le_trans (b := ℵ₀) (le_aleph0_iff_set_countable.mpr ?_) aleph0_le_continuum
  rcases ((code ∘ f) ⁻¹' {u}).eq_empty_or_nonempty with h | ⟨y, hy⟩
  · rw [h]
    exact countable_empty
  refine ((NetworkMultiplicity.abelian y.val).preimage Subtype.val_injective).mono ?_
  intro z hz
  have heq := (show code (f z) = u from hz).trans (show code (f y) = u from hy).symm
  have hi : Inseparable (f z a.out) (f y a.out) :=
    inseparable_iff_forall_isOpen.mpr fun _ ho ↦
      ⟨mem_of_intersections (meet _ _ heq) ho, mem_of_intersections (meet _ _ heq.symm) ho⟩
  rw [hf, hf] at hi
  exact hi

/-- A sequential semiregular space with commuting homeomorphisms and finitely
many orbits has size at most continuum if its density is at most continuum. -/
theorem sequential [FinitelyManyOrbitsSpace X] (hd : Cardinals.density X ≤ 𝔠) :
    #X ≤ 𝔠 := by
  have := FinitelyManyOrbitsSpace.out (X := X)
  exact sequential_countable hd

end TopologyByExample.OrbitRestrictions
