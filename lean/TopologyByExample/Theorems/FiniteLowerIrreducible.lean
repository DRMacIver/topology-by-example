/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteLowerTransfers
public import Mathlib.Topology.NoetherianSpace

/-!
# Closed irreducible families of finite sets

The nonempty closed subsets of a space index the closed irreducible subsets of
its finite lower hyperspace. A generic point generates the corresponding closed
set by taking the closure of its finitely many elements.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.FiniteLower

variable {X : Type*}

/-- The family of all nonempty finite subsets of a set. -/
def inside (C : Set X) : Set (FiniteLower X) :=
  {A | (A.val : Set X) ⊆ C}

/-- Recover the original set by taking the singleton preimage. -/
theorem preimage_inside (C : Set X) : one ⁻¹' inside C = C := by
  ext x
  simp only [mem_preimage, inside, mem_ofPred_eq, one, Finset.coe_singleton,
    singleton_subset_iff]

variable [TopologicalSpace X]

/-- A closed set gives a closed family. -/
theorem isClosed_inside {C : Set X} (hc : IsClosed C) : IsClosed (inside C) := by
  have he : inside C = (hit Cᶜ)ᶜ := by
    ext A
    exact ⟨fun h ⟨_, hx, hn⟩ ↦ hn (h hx),
      fun h x hx ↦ by_contra fun hn ↦ h ⟨x, hx, hn⟩⟩
  rw [he]
  exact (open_hit hc.isOpen_compl).isClosed_compl

/-- The family of finite subsets of a nonempty set is irreducible. -/
theorem isIrreducible_inside {C : Set X} (hc : C.Nonempty) : IsIrreducible (inside C) := by
  classical
  obtain ⟨x, hx⟩ := hc
  refine ⟨⟨one x, show x ∈ one ⁻¹' inside C by rwa [preimage_inside]⟩, ?_⟩
  rintro U V hu hv ⟨A, ha, huA⟩ ⟨B, hb, hvB⟩
  refine ⟨join (A, B), ?_,
    specLE_iff_forall_isOpen.mp (upward Finset.subset_union_left) U hu huA,
    specLE_iff_forall_isOpen.mp (upward Finset.subset_union_right) V hv hvB⟩
  exact fun y hy ↦ (Finset.mem_union.mp hy).elim (fun h ↦ ha h) (fun h ↦ hb h)

/-- The diagonal on an irreducible closed family forces closure under union. -/
theorem join_mem {S : Set (FiniteLower X)} (hs : IsClosed S) (hi : IsIrreducible S)
    {A B : FiniteLower X} (ha : A ∈ S) (hb : B ∈ S) : join (A, B) ∈ S := by
  classical
  by_contra he
  obtain ⟨U, V, hu, huA, hv, hvB, hsub⟩ :=
    mem_nhds_prod_iff'.mp ((hs.isOpen_compl.preimage cont_join).mem_nhds
      (show (A, B) ∈ join ⁻¹' Sᶜ from he))
  obtain ⟨D, hd, hdU, hdV⟩ := hi.2 U V hu hv ⟨A, ha, huA⟩ ⟨B, hb, hvB⟩
  have heq : join (D, D) = D := FiniteLower.ext (Finset.union_self _)
  exact hsub (show (D, D) ∈ U ×ˢ V from ⟨hdU, hdV⟩) (heq.symm ▸ hd)

/-- Every closed irreducible family consists of the nonempty finite subsets of its
singleton preimage. -/
theorem eq_inside {S : Set (FiniteLower X)} (hs : IsClosed S) (hi : IsIrreducible S) :
    S = inside (one ⁻¹' S) := by
  classical
  have down {A B : FiniteLower X} (h : A.val ⊆ B.val) (hb : B ∈ S) : A ∈ S :=
    (specLE_iff_specializes.mp (upward h)).mem_closed hs hb
  refine Subset.antisymm (fun A ha x hx ↦ down (A := one x)
    (Finset.singleton_subset_iff.mpr hx) ha) ?_
  have upper (F : Finset X) (h : (F : Set X) ⊆ one ⁻¹' S) :
      ∃ B ∈ S, F ⊆ B.val := by
    induction F using Finset.induction_on with
    | empty =>
      obtain ⟨A, ha⟩ := hi.1
      exact ⟨A, ha, Finset.empty_subset _⟩
    | @insert x F _ ih =>
      rw [Finset.coe_insert, insert_subset_iff] at h
      obtain ⟨A, ha, hA⟩ := ih h.2
      refine ⟨join (one x, A), join_mem hs hi h.1 ha, ?_⟩
      exact Finset.insert_subset (Finset.mem_union_left _ (Finset.mem_singleton_self _))
        (hA.trans Finset.subset_union_right)
  intro A ha
  obtain ⟨B, hb, h⟩ := upper A.val ha
  exact down h hb

/-- The singleton preimage is nonempty for an irreducible closed family. -/
theorem nonempty_preimage_one {S : Set (FiniteLower X)} (hs : IsClosed S)
    (hi : IsIrreducible S) : (one ⁻¹' S).Nonempty := by
  obtain ⟨A, ha⟩ := hi.1
  obtain ⟨x, hx⟩ := A.ne
  rw [eq_inside hs hi] at ha
  exact ⟨x, ha hx⟩

/-- Closure of a singleton in the hyperspace. -/
theorem closure_singleton_eq_inside (A : FiniteLower X) :
    closure {A} = inside (closure (A.val : Set X)) := by
  have he := eq_inside (S := closure {A}) isClosed_closure
    (isIrreducible_iff_closure.mpr isIrreducible_singleton)
  refine Subset.antisymm
    (closure_minimal (singleton_subset_iff.mpr subset_closure)
      (isClosed_inside isClosed_closure)) ?_
  have ha : A ∈ inside (one ⁻¹' closure {A}) := he ▸ subset_closure (mem_singleton A)
  have hb := closure_minimal (show (A.val : Set X) ⊆ one ⁻¹' closure {A} from ha)
    (isClosed_closure.preimage cont_one)
  rw [he]
  exact fun _ h ↦ h.trans hb

/-- Generic points of an irreducible closed family are finite generating sets. -/
theorem isGenericPoint_inside_iff (A : FiniteLower X) (C : Set X) :
    IsGenericPoint A (inside C) ↔ closure (A.val : Set X) = C := by
  rw [isGenericPoint_def, closure_singleton_eq_inside]
  exact (Function.LeftInverse.injective preimage_inside).eq_iff

/-- Criterion for quasi-sobriety of the finite lower hyperspace. -/
theorem quasiSober_iff :
    QuasiSober (FiniteLower X) ↔
      ∀ C : Set X, IsClosed C → C.Nonempty → ∃ A : FiniteLower X, closure (A.val : Set X) = C := by
  constructor
  · intro h C hc hn
    obtain ⟨A, ha⟩ := h.sober (isIrreducible_inside hn) (isClosed_inside hc)
    exact ⟨A, (isGenericPoint_inside_iff _ _).mp ha⟩
  intro h
  refine ⟨fun {S} hi hs ↦ ?_⟩
  obtain ⟨A, ha⟩ := h _ (hs.preimage cont_one) (nonempty_preimage_one hs hi)
  rw [eq_inside hs hi]
  exact ⟨A, (isGenericPoint_inside_iff _ _).mpr ha⟩

/-- Quasi-sobriety of the hyperspace implies quasi-sobriety of the base. -/
theorem quasiSober_of_finiteLower [h : QuasiSober (FiniteLower X)] : QuasiSober X where
  sober {C} hi hc := by
    classical
    obtain ⟨A, ha⟩ := quasiSober_iff.mp h C hc hi.1
    let f (x : X) := closure ({x} : Set X)
    have hf : ∀ Z ∈ A.val.image f, IsClosed Z := by
      intro Z hZ
      obtain ⟨x, _, rfl⟩ := Finset.mem_image.mp hZ
      exact isClosed_closure
    have hu : C ⊆ ⋃₀ ((A.val.image f : Finset (Set X)) : Set (Set X)) := by
      rw [← ha]
      refine closure_minimal ?_ ((A.val.image f).finite_toSet.isClosed_sUnion hf)
      exact fun x hx ↦ ⟨f x, Finset.mem_image_of_mem _ hx, subset_closure rfl⟩
    obtain ⟨Z, hZ, hz⟩ := isIrreducible_iff_sUnion_isClosed.mp hi _ hf hu
    obtain ⟨x, hx, rfl⟩ := Finset.mem_image.mp hZ
    have hsub : (A.val : Set X) ⊆ C := ha ▸ subset_closure
    exact ⟨x, Subset.antisymm (closure_minimal (singleton_subset_iff.mpr (hsub hx)) hc) hz⟩

/-- A Noetherian quasi-sober space has quasi-sober finite lower hyperspace. -/
theorem quasiSober_of_noetherian [NoetherianSpace X] [QuasiSober X] :
    QuasiSober (FiniteLower X) := by
  classical
  apply quasiSober_iff.mpr
  intro C hc hn
  obtain ⟨S, hf, hs, hi, he⟩ :=
    NoetherianSpace.exists_finite_set_isClosed_irreducible hc
  have : Nonempty X := hn.to_type
  choose! x hx using fun Z hZ ↦ QuasiSober.sober (hi Z hZ) (hs Z hZ)
  have hab : (x '' S).Nonempty := by
    obtain ⟨y, hy⟩ := hn
    obtain ⟨Z, hZ, _⟩ := mem_sUnion.mp (he ▸ hy)
    exact ⟨x Z, mem_image_of_mem _ hZ⟩
  have hfin := hf.image x
  refine ⟨⟨hfin.toFinset, hfin.toFinset_nonempty.mpr hab⟩, ?_⟩
  change closure (hfin.toFinset : Set X) = C
  rw [hfin.coe_toFinset]
  refine Subset.antisymm (closure_minimal ?_ hc) ?_
  · rintro _ ⟨Z, hZ, rfl⟩
    rw [he]
    exact ⟨Z, hZ, (hx Z hZ).mem⟩
  rw [he]
  apply sUnion_subset
  intro Z hZ
  rw [← (hx Z hZ).def]
  exact closure_mono (singleton_subset_iff.mpr (mem_image_of_mem x hZ))

/-- The finite lower hyperspace is sober precisely for finite T₁ spaces. -/
theorem soberSpace_iff : SoberSpace (FiniteLower X) ↔ T1Space X ∧ Finite X := by
  constructor
  · intro h
    have : T1Space X := t1Space_of_t0Space
    refine ⟨this, not_infinite_iff_finite.mp fun hi ↦ ?_⟩
    obtain ⟨A, ha⟩ := quasiSober_iff.mp h.toQuasiSober univ isClosed_univ univ_nonempty
    obtain ⟨x, hx⟩ := A.val.exists_notMem
    rw [A.val.finite_toSet.isClosed.closure_eq] at ha
    exact hx (show x ∈ (A.val : Set X) from ha.symm ▸ mem_univ _)
  rintro ⟨_, _⟩
  have : QuasiSober (FiniteLower X) := by
    apply quasiSober_iff.mpr
    intro C hc hn
    have hf := C.toFinite
    refine ⟨⟨hf.toFinset, hf.toFinset_nonempty.mpr hn⟩, ?_⟩
    change closure (hf.toFinset : Set X) = C
    rw [hf.coe_toFinset, hc.closure_eq]
  exact {}

end TopologyByExample.FiniteLower
