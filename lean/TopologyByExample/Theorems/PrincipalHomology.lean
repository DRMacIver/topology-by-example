/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrincipalComparison
public import TopologyByExample.Theorems.HomologyIsoLocal
import TopologyByExample.Theorems.FiniteHomologyKernel

/-!
# A homology comparison over arbitrary Alexandrov spaces

For a map to an Alexandrov space it suffices that the inverse image of
each principal open be contractible. In each degree first establish
surjectivity, then injectivity. The two Mayer–Vietoris comparisons need
only the earlier conclusions on the intersection. Compact support
reduces both steps to open subspaces with finite principal covers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function CategoryTheory

namespace TopologyByExample.PrincipalComparison

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  (R : Type) [CommRing R] (n : ℕ)

private theorem onto_compact (f : C(X, Y))
    (h : ∀ K : Set Y, IsCompact K → ∃ S : Set Y, K ⊆ S ∧
      Surjective (singularHomologyMap R (mvRestriction f (mapsTo_preimage f S)) n)) :
    Surjective (singularHomologyMap R f n) := by
  intro v
  obtain ⟨A, tA, -, hA, -, i, w, hw⟩ := compact_metrizable_homology_support n v
  obtain ⟨S, hs, ha⟩ := h _ (isCompact_range i.continuous)
  let j : C(A, S) := ⟨_, i.continuous.subtype_mk fun x ↦ hs (mem_range_self x)⟩
  obtain ⟨z, hz⟩ := ha (singularHomologyMap R j n w)
  have he : f.comp (.subtypeVal (f ⁻¹' S)) = (ContinuousMap.subtypeVal S).comp
      (mvRestriction f (mapsTo_preimage f S)) := rfl
  refine ⟨singularHomologyMap R (.subtypeVal (f ⁻¹' S)) n z, ?_⟩
  rw [← ConcreteCategory.comp_apply, ← singularHomologyMap_comp, he, singularHomologyMap_comp,
    ConcreteCategory.comp_apply, hz, ← ConcreteCategory.comp_apply, ← singularHomologyMap_comp]
  exact hw

private theorem one_one_compact (f : C(X, Y))
    (h : ∀ K : Set Y, IsCompact K → ∃ S : Set Y, K ⊆ S ∧
      Injective (singularHomologyMap R (mvRestriction f (mapsTo_preimage f S)) n)) :
    Injective (singularHomologyMap R f n) := by
  rw [injective_iff_map_eq_zero]
  intro v hv
  obtain ⟨A, B, tA, tB, -, -, hA, hB, -, -, i, j, r, w, hr, hw, hz⟩ :=
    finite_homology_diagram f n v
  obtain ⟨S, hs, ha⟩ := h _ (isCompact_range j.continuous)
  let k : C(B, S) := ⟨_, j.continuous.subtype_mk fun x ↦ hs (mem_range_self x)⟩
  have hi (x) : i x ∈ f ⁻¹' S :=
    hs ⟨r x, congrArg (fun g : C(A, Y) ↦ g x) hr⟩
  let l : C(A, f ⁻¹' S) := ⟨_, i.continuous.subtype_mk hi⟩
  have he : (mvRestriction f (mapsTo_preimage f S)).comp l = k.comp r :=
    ContinuousMap.ext fun x ↦ Subtype.ext (congrArg (fun g : C(A, Y) ↦ g x) hr).symm
  have hl : singularHomologyMap R l n w = 0 := by
    apply ha
    rw [map_zero, ← ConcreteCategory.comp_apply, ← singularHomologyMap_comp, he,
      singularHomologyMap_comp, ConcreteCategory.comp_apply, hz.mp hv, map_zero]
  rw [← hw, show i = (ContinuousMap.subtypeVal _).comp l from rfl, singularHomologyMap_comp,
    ConcreteCategory.comp_apply, hl, map_zero]

private theorem empty_bijective [IsEmpty Y] (f : C(X, Y)) :
    Bijective (singularHomologyMap R f n) := by
  have : IsEmpty X := ⟨fun x ↦ isEmptyElim (f x)⟩
  have := isEmpty_singularHomology_subsingleton (X := X) R n
  have := isEmpty_singularHomology_subsingleton (X := Y) R n
  exact ⟨fun _ _ _ ↦ Subsingleton.elim _ _, fun _ ↦ ⟨0, Subsingleton.elim _ _⟩⟩

private theorem contractible_bijective [ContractibleSpace X] [ContractibleSpace Y] (f : C(X, Y)) :
    Bijective (singularHomologyMap R f n) := by
  have := CWComplexes.contractible_acyclic (X := X)
  have := CWComplexes.contractible_acyclic (X := Y)
  exact HomologyIso.of_acyclic R f n

private theorem compare : ∀ {A B : Type u} [TopologicalSpace A] [TopologicalSpace B]
    [AlexandrovDiscrete B] (f : C(A, B)), Fibres f → Bijective (singularHomologyMap R f n) := by
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    have onto : ∀ {A B : Type u} [TopologicalSpace A] [TopologicalSpace B]
        [AlexandrovDiscrete B] (f : C(A, B)), Fibres f →
          Surjective (singularHomologyMap R f n) := by
      intro A B _ _ _ f hf
      refine induction (fun g ↦ Surjective (singularHomologyMap R g n))
        (fun g ↦ (empty_bijective R n g).2) (fun g ↦ (contractible_bijective R n g).2)
        ?_ (fun g ↦ onto_compact R n g) f hf
      intro C D _ _ _ g hg S T hs ht hd ha hb
      let a := mapsTo_preimage g S
      let b := mapsTo_preimage g T
      have hu := hs.preimage g.continuous
      have hv := ht.preimage g.continuous
      have hc : g ⁻¹' S ∪ g ⁻¹' T = univ := by rw [← preimage_union, hd, preimage_univ]
      cases n with
      | zero =>
        intro z
        obtain ⟨⟨x, y⟩, hxy⟩ := mayerVietoris_surjective_zero R hs ht hd z
        obtain ⟨u, rfl⟩ := ha x
        obtain ⟨t, rfl⟩ := hb y
        refine ⟨mayerVietorisOut R _ _ 0 (u, t), ?_⟩
        rw [mayerVietorisOut_naturality R g a b]
        exact hxy
      | succ m =>
        exact mayerVietoris_surjective R g a b hu hv hc hs ht hd m ha hb
          (ih m (Nat.lt_succ_self _) _ (restrict hg hs)).1
          (ih m (Nat.lt_succ_self _) _ (restrict hg ht)).1
          (ih m (Nat.lt_succ_self _) _ (restrict hg (hs.inter ht))).2
    intro A B _ _ _ f hf
    refine ⟨induction (fun g ↦ Injective (singularHomologyMap R g n))
      (fun g ↦ (empty_bijective R n g).1) (fun g ↦ (contractible_bijective R n g).1)
      ?_ (fun g ↦ one_one_compact R n g) f hf, onto f hf⟩
    intro C D _ _ _ g hg S T hs ht hd ha hb
    let a := mapsTo_preimage g S
    let b := mapsTo_preimage g T
    have hu := hs.preimage g.continuous
    have hv := ht.preimage g.continuous
    have hc : g ⁻¹' S ∪ g ⁻¹' T = univ := by rw [← preimage_union, hd, preimage_univ]
    have hi := onto _ (restrict hg (hs.inter ht))
    cases n with
    | zero =>
      rw [injective_iff_map_eq_zero]
      intro z hz
      obtain ⟨v, rfl⟩ := mayerVietoris_surjective_zero R hu hv hc z
      rw [mayerVietorisOut_naturality R g a b] at hz
      obtain ⟨w, hw⟩ := (mayerVietoris_exact_mid R hs ht hd 0 _).mp hz
      obtain ⟨x, rfl⟩ := hi w
      have hw := (mayerVietorisIn_naturality R g a b 0 x).trans hw
      refine (mayerVietoris_exact_mid R hu hv hc 0 _).mpr ⟨x, ?_⟩
      exact Prod.ext (ha (congrArg Prod.fst hw)) (hb (congrArg Prod.snd hw))
    | succ m =>
      exact mayerVietoris_injective R g a b hu hv hc hs ht hd m ha hb
        (ih m (Nat.lt_succ_self _) _ (restrict hg (hs.inter ht))).1 hi

/-- A map with contractible preimages of principal opens in an Alexandrov
space induces isomorphisms in every degree of singular homology. -/
theorem homologyIso [AlexandrovDiscrete Y] (f : C(X, Y)) (h : Fibres f) :
    HomologyIso R f := fun n ↦ compare R n f h

end TopologyByExample.PrincipalComparison
