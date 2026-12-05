/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteBiconnectedCantorHomeomorphAtoms

/-!
# Extending finite clopen correspondences relative to a compact matching

The atomwise construction gives one matched clopen cut while preserving the
entire prescribed compact partial matching. This is the clopen step in the
relative countable back-and-forth construction.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace
open TopologyByExample.ClopenPatterns

namespace TopologyByExample.Conj5CantorHomeomorph

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [CompactSpace X] [CompactSpace Y] [T2Space Y]
  [ZeroDimensionalSpace Y] [PerfectSpace Y]

/-- A prescribed clopen cut extends a finite pattern equivalence and its compact partial map. -/
theorem exists_matching_clopen_relative [Finite ι]
    {A : ι → Clopens X} {B : ι → Clopens Y} (h : SamePatterns A B)
    {K : Set (X × Y)} (hKc : IsCompact K) (hKi : Set.InjOn Prod.snd K)
    (hKn : IsNowhereDense (Prod.snd '' K))
    (hKs : ∀ p ∈ K, signature A p.1 = signature B p.2) (U : Clopens X) :
    ∃ V : Clopens Y,
      (∀ s : Finset (ι × Bool),
        ((cell A s ∩ (U : Set X)).Nonempty ↔ (cell B s ∩ (V : Set Y)).Nonempty) ∧
        ((cell A s ∩ (U : Set X)ᶜ).Nonempty ↔ (cell B s ∩ (V : Set Y)ᶜ).Nonempty)) ∧
      ∀ p ∈ K, p.1 ∈ U ↔ p.2 ∈ V := by
  classical
  choose V hVB hVp hVn hVK using exists_atom_split h hKc hKi hKn hKs U
  let W : Clopens Y := ⟨⋃ t, (V t : Set Y), isClopen_iUnion_of_finite fun t ↦ (V t).isClopen⟩
  have hWV (y : Y) : y ∈ W ↔ y ∈ V (signature B y) := by
    constructor
    · intro hy
      obtain ⟨t, ht⟩ := mem_iUnion.mp hy
      have he : signature B y = t := hVB t ht
      exact he.symm ▸ ht
    · intro hy
      exact mem_iUnion.mpr ⟨signature B y, hy⟩
  refine ⟨W, ?_, ?_⟩
  · intro s
    constructor
    · constructor
      · rintro ⟨x, hx, hxU⟩
        obtain ⟨y, hy⟩ := (hVp (signature A x)).mpr ⟨x, rfl, hxU⟩
        have hsig : signature A x = signature B y := (hVB _ hy).symm
        exact ⟨y, (mem_cell_of_signature_eq hsig s).mp hx,
          mem_iUnion.mpr ⟨signature A x, hy⟩⟩
      · rintro ⟨y, hy, hyW⟩
        obtain ⟨x, hxt, hxU⟩ := (hVp (signature B y)).mp ⟨y, (hWV y).mp hyW⟩
        exact ⟨x, (mem_cell_of_signature_eq hxt s).mpr hy, hxU⟩
    · constructor
      · rintro ⟨x, hx, hxU⟩
        obtain ⟨y, hyt, hyV⟩ := (hVn (signature A x)).mpr ⟨x, rfl, hxU⟩
        refine ⟨y, (mem_cell_of_signature_eq hyt.symm s).mp hx, ?_⟩
        intro hyW
        exact hyV (hyt ▸ (hWV y).mp hyW)
      · rintro ⟨y, hy, hyW⟩
        have hyV : y ∉ V (signature B y) := fun h ↦ hyW ((hWV y).mpr h)
        obtain ⟨x, hxt, hxU⟩ := (hVn (signature B y)).mp ⟨y, rfl, hyV⟩
        exact ⟨x, (mem_cell_of_signature_eq hxt s).mpr hy, hxU⟩
  · intro p hp
    rw [hWV, ← hKs p hp]
    exact hVK (signature A p.1) p hp rfl

/-- Every paired clopen agrees at every pair of a prescribed partial matching. -/
def Respects (R : Set (Clopens X × Clopens Y)) (K : Set (X × Y)) : Prop :=
  ∀ C ∈ R, ∀ p ∈ K, p.1 ∈ C.1 ↔ p.2 ∈ C.2

omit [CompactSpace X] [CompactSpace Y] [T2Space Y]
  [ZeroDimensionalSpace Y] [PerfectSpace Y] in
/-- Agreement on paired clopens gives agreement on their complete signatures. -/
theorem Respects.signature {R : Set (Clopens X × Clopens Y)} {K : Set (X × Y)}
    (h : Respects R K) {p : X × Y} (hp : p ∈ K) :
    signature (fun i : R ↦ i.val.1) p.1 = signature (fun i : R ↦ i.val.2) p.2 := by
  classical
  funext i
  exact decide_eq_decide.mpr (h i.val i.property p hp)

/-- A finite clopen correspondence extends on the left while retaining its compact partial map. -/
theorem extend_left_relative {R : Set (Clopens X × Clopens Y)}
    (hR : Corresponds R) (hRf : R.Finite) {K : Set (X × Y)}
    (hKc : IsCompact K) (hKi : Set.InjOn Prod.snd K)
    (hKn : IsNowhereDense (Prod.snd '' K)) (hRK : Respects R K) (U : Clopens X) :
    ∃ V : Clopens Y, Corresponds (insert (U, V) R) ∧ Respects (insert (U, V) R) K := by
  let : Finite R := hRf.to_subtype
  obtain ⟨V, hV, hVK⟩ := exists_matching_clopen_relative hR.samePatterns hKc hKi hKn
    (fun _ hp ↦ hRK.signature hp) U
  refine ⟨V, hR.insert_of_matching hV, ?_⟩
  intro C hC p hp
  rcases mem_insert_iff.mp hC with rfl | hC
  · exact hVK p hp
  · exact hRK C hC p hp

end TopologyByExample.Conj5CantorHomeomorph
