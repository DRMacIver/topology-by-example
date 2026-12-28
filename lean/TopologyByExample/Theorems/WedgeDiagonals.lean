/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.WedgeOfCopies
public import TopologyByExample.Theorems.RegularDiagonalProducts
import TopologyByExample.Theorems.SmallDiagonalPoint
import TopologyByExample.Theorems.DiagonalPowers
import TopologyByExample.Theorems.GDeltaProperties

/-!
# Diagonals of wedges of copies

The projection separates the vertex from the other points. Away from
the vertex the wedge is an open subspace of a product. To test a regular
Gδ diagonal there, add shrinking squares about the vertex to each open set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

namespace RegularGDeltaDiagonal

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

/-- If an open complement has a regular Gδ diagonal and a continuous map into
a space with a regular Gδ diagonal singles out the missing point, so does the extension. -/
theorem of_singleton_fibre {π : Y → X} {p : Y} {a : X} {f : Z → Y}
    (hπ : Continuous π) (hp : π ⁻¹' {a} = {p}) (hf : IsOpenEmbedding f)
    (hr : range f = {p}ᶜ) (hx : RegularGDeltaDiagonal X) (hz : RegularGDeltaDiagonal Z) :
    RegularGDeltaDiagonal Y := by
  have hpt : IsRegularGDelta ({p} : Set Y) := hp ▸ (hx.closedPoints a).preimage hπ
  have heq : IsRegularGDelta (Prod.map π π ⁻¹' diagonal X) :=
    IsRegularGDelta.preimage hx (hπ.prodMap hπ)
  obtain ⟨A, ha, ea⟩ := heq.sequence
  obtain ⟨B, hb, eb⟩ := IsRegularGDelta.sequence hz
  obtain ⟨V, hv, ev⟩ := hpt.sequence
  let g := Prod.map f f
  have hg : IsOpenEmbedding g := hf.prodMap hf
  let U (i : ℕ × ℕ) := (g '' B i.1) ∪ V i.2 ×ˢ V i.2
  have hu (i) : IsOpen (U i) ∧ diagonal Y ⊆ U i := by
    refine ⟨(hg.isOpenMap _ (hb i.1).1).union ((hv i.2).1.prod (hv i.2).1), ?_⟩
    rintro ⟨y, z⟩ (rfl : y = z)
    by_cases hy : y = p
    · exact Or.inr ⟨(hv _).2 hy, (hv _).2 hy⟩
    obtain ⟨x, rfl⟩ := show y ∈ range f by rw [hr]; exact hy
    exact Or.inl ⟨(x, x), (hb _).2 rfl, rfl⟩
  have ho : ∀ W ∈ range A ∪ range U, IsOpen W ∧ diagonal Y ⊆ W := by
    rintro W (⟨n, rfl⟩ | ⟨i, rfl⟩)
    · exact ⟨(ha _).1, fun _ he ↦ (ha _).2 (congrArg π he)⟩
    exact hu i
  refine ⟨_, (countable_range _).union (countable_range _), ho, Subset.antisymm ?_ ?_⟩
  · rintro ⟨y, z⟩ hm
    have he : π y = π z :=
      ea.subset (mem_iInter.mpr fun n ↦ mem_iInter₂.mp hm _ (Or.inl (mem_range_self n)))
    have hiff : y = p ↔ z = p := by
      change y ∈ ({p} : Set Y) ↔ z ∈ ({p} : Set Y)
      rw [← hp, mem_preimage, mem_preimage, he]
    by_cases hy : y = p
    · exact hy.trans (hiff.mp hy).symm
    obtain ⟨k, hk⟩ : ∃ k, y ∉ closure (V k) :=
      not_forall.mp fun h ↦ hy (ev.subset (mem_iInter.mpr h))
    obtain ⟨x, rfl⟩ := show y ∈ range f by rw [hr]; exact hy
    obtain ⟨w, rfl⟩ := show z ∈ range f by rw [hr]; exact mt hiff.mpr hy
    refine congrArg f (show (x, w) ∈ diagonal Z from eb.subset (mem_iInter.mpr fun n ↦ ?_))
    have hc : (f x, f w) ∈ closure (U (n, k)) :=
      mem_iInter₂.mp hm _ (Or.inr (mem_range_self (n, k)))
    simp only [U, closure_union, closure_prod_eq, mem_union, mem_prod] at hc
    rw [hg.isEmbedding.closure_eq_preimage_closure_image]
    exact hc.resolve_right (fun ht ↦ hk ht.1)
  intro y hy
  exact mem_iInter₂.mpr fun W hW ↦ subset_closure ((ho W hW).2 hy)

end RegularGDeltaDiagonal

namespace WedgeOfCopies

open Copies

variable {X L : Type*} [TopologicalSpace X] [TopologicalSpace L]
  [Nontrivial X] [Nonempty L]

omit [Nontrivial X] [Nonempty L] [TopologicalSpace X] [TopologicalSpace L] in
private theorem vertex {x₀ : X} (l : L) :
    (proj x₀ : Copies {x₀} L → X) ⁻¹' {x₀} = {slice x₀ l x₀} :=
  Set.ext fun _ ↦ ⟨fun h ↦ eq_of_proj h rfl, fun h ↦ congrArg (proj x₀) h⟩

omit [Nontrivial X] [Nonempty L] [TopologicalSpace X] [TopologicalSpace L] in
private theorem off_range {x₀ : X} (l : L) :
    range (of : Off x₀ L → Copies {x₀} L) = {slice x₀ l x₀}ᶜ := by
  rw [range_of, preimage_compl, vertex l]

omit [Nontrivial X] [Nonempty L] [TopologicalSpace X] [TopologicalSpace L] in
private theorem fibre_injective {x₀ x : X} (hx : x ≠ x₀) :
    Function.Injective (fibre x₀ x : L → Copies {x₀} L) := by
  intro a b he
  exact congrArg Prod.snd ((mk_eq_iff.mp he).resolve_right fun h ↦ hx h.1)

/-- The regular Gδ diagonal condition is equivalent to that of both factors. -/
theorem regularGDeltaDiagonal_iff :
    RegularGDeltaDiagonal (WedgeOfCopies X L) ↔
      RegularGDeltaDiagonal X ∧ RegularGDeltaDiagonal L := by
  unfold WedgeOfCopies
  rw [base_eq]
  let l := Classical.arbitrary L
  obtain ⟨x, hx⟩ := exists_ne (basePoint X)
  constructor
  · intro h
    exact ⟨h.of_injective (continuous_slice l) (isEmbedding_slice l).injective,
      h.of_injective (continuous_fibre x) (fibre_injective hx)⟩
  rintro ⟨h, k⟩
  have := h.urysohn
  exact RegularGDeltaDiagonal.of_singleton_fibre continuous_proj (vertex l)
    isOpenEmbedding_of (off_range l)
    h ((h.prod k).of_injective continuous_subtypeVal Subtype.val_injective)

/-- Countable closed pseudocharacter is equivalent to that of both factors. -/
theorem closedPseudocharacter_iff :
    CountableClosedPseudocharacter (WedgeOfCopies X L) ↔
      CountableClosedPseudocharacter X ∧ CountableClosedPseudocharacter L := by
  unfold WedgeOfCopies
  rw [base_eq]
  let l := Classical.arbitrary L
  obtain ⟨x, hx⟩ := exists_ne (basePoint X)
  constructor
  · intro h
    exact ⟨h.of_injective (continuous_slice l) (isEmbedding_slice l).injective,
      h.of_injective (continuous_fibre x) (fibre_injective hx)⟩
  rintro ⟨h, k⟩
  have := h.t2
  have hp := (h (basePoint X)).preimage
    (continuous_proj (L := L) (x₀ := basePoint X))
  rw [vertex l] at hp
  exact CountableClosedPseudocharacter.of_open_extension isOpenEmbedding_of (off_range l)
    hp ((h.prod k).of_injective continuous_subtypeVal Subtype.val_injective)

/-- A Gδ diagonal is equivalent to one on each factor. -/
theorem gdeltaDiagonal_iff :
    IsGδ (diagonal (WedgeOfCopies X L)) ↔ IsGδ (diagonal X) ∧ IsGδ (diagonal L) := by
  unfold WedgeOfCopies
  rw [base_eq]
  let l := Classical.arbitrary L
  obtain ⟨x, hx⟩ := exists_ne (basePoint X)
  constructor
  · intro h
    exact ⟨gdeltaDiagonal_of_injective (continuous_slice l) (isEmbedding_slice l).injective h,
      gdeltaDiagonal_of_injective (continuous_fibre x) (fibre_injective hx) h⟩
  rintro ⟨h, k⟩
  have := t1Space_of_gdeltaPoints (gdeltaPoints_of_gdeltaDiagonal h)
  have hp := (gdeltaPoints_of_gdeltaDiagonal h (basePoint X)).preimage
    (continuous_proj (L := L) (x₀ := basePoint X))
  rw [vertex l] at hp
  exact gdeltaDiagonal_of_open_extension isOpenEmbedding_of (off_range l) hp
    (gdeltaDiagonal_of_injective continuous_subtypeVal Subtype.val_injective
      (gdeltaDiagonal_prod h k))

/-- Having Gδ points is equivalent to the same condition on each factor. -/
theorem gdeltaPoints_iff :
    (∀ z : WedgeOfCopies X L, IsGδ ({z} : Set (WedgeOfCopies X L))) ↔
      (∀ x : X, IsGδ ({x} : Set X)) ∧ ∀ l : L, IsGδ ({l} : Set L) := by
  unfold WedgeOfCopies
  rw [base_eq]
  let l := Classical.arbitrary L
  obtain ⟨x, hx⟩ := exists_ne (basePoint X)
  constructor
  · intro h
    exact ⟨gdeltaPoints_of_injective (continuous_slice l) (isEmbedding_slice l).injective h,
      gdeltaPoints_of_injective (continuous_fibre x) (fibre_injective hx) h⟩
  rintro ⟨h, k⟩ z
  have := t1Space_of_gdeltaPoints h
  rcases vertex_or z with hz | ⟨p, rfl⟩
  · have he : z = slice (basePoint X) l (basePoint X) := eq_of_proj hz rfl
    rw [he, ← vertex l]
    exact (h _).preimage continuous_proj
  have hp : IsGδ ({p} : Set (Off (basePoint X) L)) := by
    have he : {p} = Subtype.val ⁻¹' ({p.val.1} ×ˢ {p.val.2} : Set (X × L)) :=
      Set.ext fun _ ↦ ⟨by rintro rfl; exact ⟨rfl, rfl⟩, fun e ↦ Subtype.ext (Prod.ext e.1 e.2)⟩
    rw [he]
    exact (((h _).preimage continuous_fst).inter ((k _).preimage continuous_snd)).preimage
      continuous_subtypeVal
  obtain ⟨U, ho, he⟩ := hp.eq_iInter_nat
  rw [← image_singleton, he, of_injective.injOn.image_iInter_eq]
  exact IsGδ.iInter_of_isOpen fun n ↦ isOpenEmbedding_of.isOpenMap _ (ho n)

end WedgeOfCopies

end TopologyByExample
