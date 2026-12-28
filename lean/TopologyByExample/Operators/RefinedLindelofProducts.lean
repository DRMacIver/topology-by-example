/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CocountableRefinement
public import TopologyByExample.Theorems.LindelofPowers
public import TopologyByExample.Theorems.SmallClasses
import all TopologyByExample.Theorems.CoverGames

/-!
# Cocountable refinement in products

Removing countably many points from open sets in one factor preserves
Lindelöfness of the product. This applies to any finite number of factors,
with an arbitrary space in the remaining coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample

open CoverGames

namespace CocountableRefinement

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A countable subcover by original rectangles leaves at most countably many
vertical slices uncovered after the deletions. -/
theorem prod_lindelof [LindelofSpace (X × Y)] :
    LindelofSpace (CocountableRefinement X × Y) := by
  refine ⟨isLindelof_of_countable_subcover ?_⟩
  intro ι W ho hc
  choose i hi using fun z ↦ mem_iUnion.mp (hc (mem_univ z))
  choose A V ha hv hza hzv hs using fun z : CocountableRefinement X × Y ↦
    isOpen_prod_iff.mp (ho (i z)) z.1 z.2 (hi z)
  choose U hu C hC hz hsub using fun z ↦ isOpen_iff.mp (ha z) _ (hza z)
  have hcov : (univ : Set (X × Y)) ⊆ ⋃ z, U z ×ˢ V z :=
    fun p _ ↦ mem_iUnion.mpr ⟨(ofOrig p.1, p.2), (hz _).1, hzv _⟩
  obtain ⟨s, hsc, hsu⟩ := isLindelof_univ.elim_countable_subcover _
    (fun z ↦ (hu z).prod (hv z)) hcov
  let D := ⋃ z ∈ s, C z
  have hd : D.Countable := hsc.biUnion fun z _ ↦ hC z
  let L (x : X) := range (fun y : Y ↦ (ofOrig x, y))
  have hl (x : X) : IsLindelof (L x) := by
    have : LindelofSpace Y := .of_continuous_surjective
      (f := Prod.snd (α := X)) continuous_snd fun y ↦ ⟨(x, y), rfl⟩
    exact isLindelof_range (continuous_const.prodMk continuous_id)
  obtain ⟨t, ht, htu⟩ := (hd.isLindelof_biUnion (f := L) fun x _ ↦ hl x).elim_countable_subcover
    W ho ((subset_univ _).trans hc)
  refine ⟨(i '' s) ∪ t, (hsc.image _).union ht, fun z _ ↦ ?_⟩
  by_cases he : z.1.val ∈ D
  · obtain ⟨j, hj, hm⟩ := mem_iUnion₂.mp
      (htu (mem_iUnion₂.mpr ⟨z.1.val, he, show z ∈ L z.1.val from ⟨z.2, rfl⟩⟩))
    exact mem_iUnion₂.mpr ⟨j, Or.inr hj, hm⟩
  obtain ⟨b, hb, hx, hy⟩ := mem_iUnion₂.mp (hsu (mem_univ (z.1.val, z.2)))
  exact mem_iUnion₂.mpr ⟨i b, Or.inl (mem_image_of_mem i hb), hs b
    ⟨hsub b _ ⟨hx, fun h ↦ he (mem_iUnion₂.mpr ⟨b, hb, h⟩)⟩, hy⟩⟩

/-- The refinement in one factor does not change Lindelöfness of the product. -/
theorem prod_iff : LindelofSpace (CocountableRefinement X × Y) ↔ LindelofSpace (X × Y) :=
  ⟨fun _ ↦ .of_continuous_surjective (continuous_toOrig.prodMap continuous_id)
    (toOrig_surjective.prodMap surjective_id), fun _ ↦ prod_lindelof⟩

/-- Productive Lindelöfness is invariant under cocountable refinement. -/
theorem productively_iff :
    ProductivelyLindelof (CocountableRefinement X) ↔ ProductivelyLindelof X :=
  ⟨fun h Y _ hl ↦ prod_iff.mp (h Y hl), fun h Y _ hl ↦ prod_iff.mpr (h Y hl)⟩

/-- The square remains Lindelöf when both coordinates are refined. -/
theorem square_iff : LindelofSquare (CocountableRefinement X) ↔ LindelofSquare X := by
  refine ⟨fun h ↦ h.image continuous_toOrig toOrig_surjective, fun h ↦ ?_⟩
  have : LindelofSpace (CocountableRefinement X × X) := prod_iff.mpr h
  have : LindelofSpace (X × CocountableRefinement X) :=
    .of_continuous_surjective continuous_swap Prod.swap_surjective
  exact prod_lindelof

universe u

/-- Refine any finite number of copies of one factor in a Lindelöf product. -/
theorem lindelof_fin_prod {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (n : ℕ) (h : LindelofSpace ((Fin n → X) × Y)) :
    LindelofSpace ((Fin n → CocountableRefinement X) × Y) := by
  induction n generalizing Y with
  | zero =>
    refine .of_continuous_surjective
      (f := fun p : (Fin 0 → X) × Y ↦ ((Fin.elim0 : Fin 0 → CocountableRefinement X), p.2))
      (continuous_const.prodMk continuous_snd) ?_
    exact fun p ↦ ⟨(Fin.elim0, p.2), Prod.ext (Subsingleton.elim _ _) rfl⟩
  | succ n ih =>
    have hx : LindelofSpace ((Fin n → X) × (X × Y)) := by
      refine .of_continuous_surjective (f := fun p : (Fin (n + 1) → X) × Y ↦
        ((fun i : Fin n ↦ p.1 i.succ), p.1 0, p.2)) ?_ ?_
      · exact (continuous_pi fun i ↦ (continuous_apply i.succ).comp continuous_fst).prodMk
          (((continuous_apply 0).comp continuous_fst).prodMk continuous_snd)
      exact fun p ↦ ⟨(Fin.cons p.2.1 p.1, p.2.2), by simp⟩
    have := ih hx
    have hm : LindelofSpace (X × ((Fin n → CocountableRefinement X) × Y)) :=
      .of_continuous_surjective
        (f := fun p : (Fin n → CocountableRefinement X) × (X × Y) ↦ (p.2.1, p.1, p.2.2))
        (continuous_snd.fst.prodMk (continuous_fst.prodMk continuous_snd.snd))
        fun p ↦ ⟨(p.2.1, p.1, p.2.2), rfl⟩
    have := prod_lindelof (X := X) (Y := (Fin n → CocountableRefinement X) × Y)
    refine .of_continuous_surjective (f := fun p : CocountableRefinement X ×
      ((Fin n → CocountableRefinement X) × Y) ↦ (Fin.cons p.1 p.2.1, p.2.2)) ?_ ?_
    · exact (Continuous.finCons (A := fun _ : Fin (n + 1) ↦ CocountableRefinement X)
        continuous_fst continuous_snd.fst).prodMk continuous_snd.snd
    exact fun p ↦ ⟨(p.1 0, Fin.tail p.1, p.2), Prod.ext (Fin.cons_self_tail p.1) rfl⟩

/-- All finite powers are Lindelöf before refinement exactly when they are afterwards. -/
theorem omega_iff {X : Type u} [TopologicalSpace X] :
    CountableSubcover .omega (CocountableRefinement X) ↔ CountableSubcover .omega X := by
  rw [countableSubcover_omega_iff_lindelof_fin, countableSubcover_omega_iff_lindelof_fin]
  constructor
  · intro h n
    have := h n
    exact .of_continuous_surjective
      (f := fun z : Fin n → CocountableRefinement X ↦ fun i ↦ toOrig (z i))
      (continuous_pi fun i ↦ continuous_toOrig.comp (continuous_apply i))
      (fun z ↦ ⟨ofOrig ∘ z, rfl⟩)
  intro h n
  have := h n
  have hu : LindelofSpace ((Fin n → X) × PUnit.{u+1}) :=
    .of_continuous_surjective (f := fun z : Fin n → X ↦ (z, PUnit.unit))
      (continuous_id.prodMk continuous_const) fun z ↦ ⟨z.1, rfl⟩
  have := lindelof_fin_prod _ hu
  exact .of_continuous_surjective (f := Prod.fst (β := PUnit.{u+1}))
    continuous_fst fun z ↦ ⟨(z, PUnit.unit), rfl⟩

/-- Reflection of Lindelöfness of countable powers by the continuous identity. -/
theorem powerfully (h : PowerfullyLindelof (CocountableRefinement X)) :
    PowerfullyLindelof X :=
  h.image continuous_toOrig toOrig_surjective

end CocountableRefinement

/-- If every compact set is finite, k-covers and ω-covers coincide. -/
theorem CoverGames.countableSubcover_compact_of_anticompact {X : Type*} [TopologicalSpace X]
    [AnticompactSpace X] (h : CountableSubcover .omega X) : CountableSubcover .compact X := by
  constructor
  intro U hu
  have hl : Legal .omega U := ⟨hu.1, hu.2.1, fun _ ↦ hu.2.2.1 (by intro h; cases h),
    fun s hs ↦ hu.2.2.2 s (Set.Finite.isCompact hs)⟩
  obtain ⟨V, hv, hc, he⟩ := h.out U hl
  exact ⟨V, hv, hc, fun s hs ↦ he s (AnticompactSpace.finite_of_isCompact s hs)⟩

end TopologyByExample
