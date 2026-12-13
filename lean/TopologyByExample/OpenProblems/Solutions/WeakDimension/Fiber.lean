/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.WeakDimension.Screening

/-!
# Disjoint selections over a C-space

Divide the given covers into infinitely many infinite blocks. On each fiber, solve
each block separately and extend the selections over an open neighborhood of the
fiber. Closedness gives a corresponding neighborhood downstairs. Apply property C
to the resulting covers of the base, then paste the selections in each block over
the disjoint pieces.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.CoverTests

open RecentProgress3Part1

universe u v w

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
  {ι : ℕ → Type w} {U : ∀ n, ι n → Set X}

/-- A selection on a subspace yields ambient selections covering that subspace. -/
theorem ambient_selections [MetrizableSpace X] (hu : Rows U) {S : Set X}
    (hs : Screens fun n i ↦ (Subtype.val : S → X) ⁻¹' U n i) :
    ∃ V : ∀ n, ι n → Set X, (∀ n i, IsOpen (V n i) ∧ V n i ⊆ U n i) ∧
      (∀ n, Pairwise fun i j ↦ Disjoint (V n i) (V n j)) ∧ ∀ x ∈ S, ∃ n i, x ∈ V n i := by
  obtain ⟨W, hw, hd, hc⟩ := hs
  choose V hv hdis using fun n ↦ extend_row (hu n).1 (W n) (hw n) (hd n)
  refine ⟨V, fun n i ↦ ⟨(hv n i).1, (hv n i).2.1⟩, hdis, fun x hx ↦ ?_⟩
  obtain ⟨n, i, hi⟩ := hc ⟨x, hx⟩
  exact ⟨n, i, (hv n i).2.2 hi⟩

/-- Localize selections near each fiber of a closed map. -/
theorem local_selections [MetrizableSpace X] {f : X → Y} (hf : IsClosedMap f)
    (hu : Rows U) (y : Y)
    (hs : Screens fun n i ↦ (Subtype.val : ↥(f ⁻¹' {y}) → X) ⁻¹' U n i) :
    ∃ (O : Set Y) (V : ∀ n, ι n → Set X), IsOpen O ∧ y ∈ O ∧
      (∀ n i, IsOpen (V n i) ∧ V n i ⊆ U n i) ∧
      (∀ n, Pairwise fun i j ↦ Disjoint (V n i) (V n j)) ∧
      ∀ x, f x ∈ O → ∃ n i, x ∈ V n i := by
  obtain ⟨V, hv, hd, hc⟩ := ambient_selections hu hs
  let D := ⋃ n, ⋃ i, V n i
  have hD : IsOpen D := isOpen_iUnion fun n ↦ isOpen_iUnion fun i ↦ (hv n i).1
  refine ⟨(f '' Dᶜ)ᶜ, V, (hf _ hD.isClosed_compl).isOpen_compl, ?_, hv, hd, fun x hx ↦ ?_⟩
  · rintro ⟨x, hx, rfl⟩
    exact hx (mem_iUnion₂.mpr (hc x rfl))
  · exact mem_iUnion₂.mp (show x ∈ D from by_contra fun h ↦ hx ⟨x, h, rfl⟩)

/-- Pasting selections over disjoint open sets preserves disjointness in each row. -/
theorem paste_row {I : Type w} {A : Type v} {P : I → Set X} (O : A → Set X)
    (ho : ∀ a, IsOpen (O a)) (hd : Pairwise fun a b ↦ Disjoint (O a) (O b))
    (V : A → I → Set X) (hv : ∀ a i, IsOpen (V a i) ∧ V a i ⊆ P i)
    (hs : ∀ a, Pairwise fun i j ↦ Disjoint (V a i) (V a j)) :
    (∀ i, IsOpen (⋃ a, O a ∩ V a i) ∧ (⋃ a, O a ∩ V a i) ⊆ P i) ∧
      Pairwise fun i j ↦ Disjoint (⋃ a, O a ∩ V a i) (⋃ a, O a ∩ V a j) := by
  refine ⟨fun i ↦ ⟨isOpen_iUnion fun a ↦ (ho a).inter (hv a i).1,
    iUnion_subset fun a ↦ inter_subset_right.trans (hv a i).2⟩, ?_⟩
  intro i j hij
  refine disjoint_left.mpr fun x hi hj ↦ ?_
  obtain ⟨a, ha, hxa⟩ := mem_iUnion.mp hi
  obtain ⟨b, hb, hxb⟩ := mem_iUnion.mp hj
  by_cases h : a = b
  · subst b
    exact disjoint_left.mp (hs a hij) hxa hxb
  · exact disjoint_left.mp (hd h) ha hb

/-- Assemble one selection from the countably many blocks above a C-space. -/
theorem screens_of_closed_map [MetrizableSpace X] {f : X → Y} (hf : Continuous f)
    (hcl : IsClosedMap f) (hy : IsCSpace Y) (hu : Rows U)
    (hs : ∀ r (y : Y), Screens fun n i ↦
      (Subtype.val : ↥(f ⁻¹' {y}) → X) ⁻¹' U (Nat.pair r n) i) : Screens U := by
  let e := Nat.pairEquiv
  choose O V ho hmem hv hd hc using fun r y ↦
    local_selections hcl (U := fun n ↦ U (Nat.pair r n)) (fun n ↦ hu _) y (hs r y)
  obtain ⟨T, ht, ht', hcov⟩ := screens_of_propertyC hy (U := O)
    (fun r ↦ ⟨ho r, fun y ↦ ⟨y, hmem r y⟩⟩)
  let W (p : ℕ × ℕ) (i : ι (e p)) := ⋃ y, (f ⁻¹' T p.1 y) ∩ V p.1 y p.2 i
  have hW (p : ℕ × ℕ) : (∀ i, IsOpen (W p i) ∧ W p i ⊆ U (e p) i) ∧
      Pairwise fun i j ↦ Disjoint (W p i) (W p j) :=
    paste_row _ (fun y ↦ (ht p.1 y).1.preimage hf)
      (fun _ _ h ↦ Disjoint.preimage f (ht' p.1 h))
      (fun y ↦ V p.1 y p.2) (fun y ↦ hv p.1 y p.2) (fun y ↦ hd p.1 y p.2)
  refine ⟨Equiv.piCongrLeft (fun n ↦ ι n → Set X) e W, ?_, ?_, fun x ↦ ?_⟩
  · intro n
    obtain ⟨p, rfl⟩ := e.surjective n
    rw [Equiv.piCongrLeft_apply_apply]
    exact (hW p).1
  · intro n
    obtain ⟨p, rfl⟩ := e.surjective n
    rw [Equiv.piCongrLeft_apply_apply]
    exact (hW p).2
  · obtain ⟨r, y, hy⟩ := hcov (f x)
    obtain ⟨n, i, hi⟩ := hc r y x ((ht r y).2 hy)
    refine ⟨e (r, n), i, ?_⟩
    rw [Equiv.piCongrLeft_apply_apply]
    exact mem_iUnion.mpr ⟨y, hy, hi⟩

/-- A closed continuous map of metrizable domain with a C-space as base and C-spaces
as fibers has a C-space as domain. -/
theorem propertyC_of_closed_map [MetrizableSpace X] {f : X → Y} (hf : Continuous f)
    (hcl : IsClosedMap f) (hy : IsCSpace Y) (hs : ∀ y, IsCSpace ↥(f ⁻¹' {y})) :
    IsCSpace X := by
  refine propertyC_of_screens fun U hu ↦ screens_of_closed_map hf hcl hy hu fun r y ↦
    screens_of_propertyC (hs y) fun n ↦ ?_
  exact ⟨fun i ↦ ((hu _).1 i).preimage continuous_subtypeVal, fun x ↦ (hu _).2 x.val⟩

end TopologyByExample.OpenProblems.CoverTests
