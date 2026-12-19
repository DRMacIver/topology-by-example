/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.Refinements
import Mathlib.Topology.LocallyConstant.Basic
import Mathlib.Topology.Maps.Proper.Basic

/-!
# Products of compact weakly infinite-dimensional spaces with zero-dimensional spaces

Choose separating open sets for the traces of the closed pairs on each compact fibre.
Finitely many of the chosen pairs cover the fibre, and their separations are valid on a
common neighbourhood in the base. A disjoint open refinement lets us keep these finitely
many choices together. For each remaining index, use a separate disjoint refinement to
choose a valid separation. All choices are locally constant in the base.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set TopologicalSpace

namespace TopologyByExample.PolishSpaces

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem locally_constant_choice [ZeroDimensionalSpace Y] [LindelofSpace Y]
    (W : Y → Set Y) (ho : ∀ y, IsOpen (W y)) (hm : ∀ y, y ∈ W y) :
    ∃ k : Y → Y, IsLocallyConstant k ∧ ∀ y, y ∈ W (k y) := by
  have hc : ⋃₀ range W = univ :=
    eq_univ_of_forall fun y ↦ mem_sUnion.mpr ⟨W y, mem_range_self _, hm y⟩
  obtain ⟨V, hv, hd⟩ := (ultra_of_zero_lindelof (X := Y)).refineCover (range W)
    (by
      rintro _ ⟨y, rfl⟩
      exact ho y) hc
  choose P hp hmem using Refinements.member (hv 0).cover
  have sub (v : V 0) : ∃ y : Y, (v : Set Y) ⊆ W y := by
    obtain ⟨_, ⟨y, rfl⟩, h⟩ := (hv 0).refines _ v.property
    exact ⟨y, h⟩
  choose label hl using sub
  let f (y : Y) : V 0 := ⟨P y, hp y⟩
  refine ⟨label ∘ f, IsLocallyConstant.comp ?_ label, fun y ↦ hl (f y) (hmem y)⟩
  refine (IsLocallyConstant.iff_exists_open _).mpr fun y ↦
    ⟨P y, (hv 0).isOpen _ (hp y), hmem y, fun z hz ↦ Subtype.ext ?_⟩
  exact hd z ⟨hp z, hmem z⟩ ⟨hp y, hz⟩

/-- Choose locally constant labels for each index, keeping all the designated finite
choices together on each piece of a common refinement. -/
private theorem coordinated_choices [ZeroDimensionalSpace Y] [LindelofSpace Y]
    (W : Y → ℕ → Set Y) (ho : ∀ y n, IsOpen (W y n)) (hm : ∀ y n, y ∈ W y n)
    (s : Y → Finset ℕ) :
    ∃ (k : Y → Y) (i : ℕ → Y → Y), (∀ n, IsLocallyConstant (i n)) ∧
      (∀ n y, y ∈ W (i n y) n) ∧ ∀ y, ∀ n ∈ s (k y), i n y = k y := by
  obtain ⟨k, hk, hmem⟩ := locally_constant_choice (fun y ↦ ⋂ n ∈ s y, W y n)
    (fun y ↦ isOpen_biInter_finset fun n _ ↦ ho y n)
    (fun y ↦ mem_iInter₂.mpr fun n _ ↦ hm y n)
  choose j hj hjmem using fun n ↦ locally_constant_choice (fun y ↦ W y n)
    (fun y ↦ ho y n) (fun y ↦ hm y n)
  let i (n : ℕ) (y : Y) := if n ∈ s (k y) then k y else j n y
  refine ⟨k, i, fun n ↦ hk.comp₂ (hj n) (fun a b ↦ if n ∈ s a then a else b), ?_,
    fun y n hn ↦ ite_eq_left hn⟩
  intro n y
  by_cases hn : n ∈ s (k y)
  · rw [show i n y = k y from ite_eq_left hn]
    exact mem_iInter₂.mp (hmem y) n hn
  rw [show i n y = j n y from ite_eq_right hn]
  exact hjmem n y

private theorem isOpen_fibre_subset [CompactSpace X] {A : Set (X × Y)} {U : Set X}
    (ha : IsClosed A) (hu : IsOpen U) :
    IsOpen {y : Y | (fun x ↦ (x, y)) ⁻¹' A ⊆ U} := by
  have he : {y : Y | (fun x ↦ (x, y)) ⁻¹' A ⊆ U} =
      (Prod.snd '' (A ∩ Prod.fst ⁻¹' Uᶜ))ᶜ := by
    ext y
    constructor
    · rintro h ⟨⟨x, z⟩, ⟨hx, hn⟩, he⟩
      change z = y at he
      subst z
      exact hn (h hx)
    intro h x hx
    by_contra hn
    exact h ⟨(x, y), ⟨hx, hn⟩, rfl⟩
  rw [he]
  exact (isClosedMap_snd_of_compactSpace _
    (ha.inter (hu.isClosed_compl.preimage continuous_fst))).isOpen_compl

private theorem isOpen_locally_constant_sections {k : Y → Y} (hk : IsLocallyConstant k)
    (U : Y → Set X) (hu : ∀ y, IsOpen (U y)) :
    IsOpen {p : X × Y | p.1 ∈ U (k p.2)} := by
  apply isOpen_iff_forall_mem_open.mpr
  rintro ⟨x, y⟩ hx
  refine ⟨_, ?_, (hu (k y)).prod (hk.isOpen_fiber (k y)), hx, rfl⟩
  rintro ⟨a, b⟩ ⟨ha, hb⟩
  change a ∈ U (k b)
  exact (show k b = k y from hb).symm ▸ ha

private theorem fibre_separators [CompactSpace X] [WeaklyInfiniteDimensionalSpace X]
    {A B : ℕ → Set (X × Y)}
    (h : ∀ n, IsClosed (A n) ∧ IsClosed (B n) ∧ Disjoint (A n) (B n)) (y : Y) :
    ∃ (U V : ℕ → Set X) (s : Finset ℕ),
      (∀ n, IsOpen (U n) ∧ IsOpen (V n) ∧ Disjoint (U n) (V n) ∧
        (fun x ↦ (x, y)) ⁻¹' A n ⊆ U n ∧ (fun x ↦ (x, y)) ⁻¹' B n ⊆ V n) ∧
      ∀ x, ∃ n ∈ s, x ∈ U n ∪ V n := by
  let f (x : X) := (x, y)
  have hf : Continuous f := continuous_id.prodMk continuous_const
  obtain ⟨L, hL, he⟩ := WeaklyInfiniteDimensionalSpace.out
    (fun n ↦ f ⁻¹' A n) (fun n ↦ f ⁻¹' B n)
    (fun n ↦ ⟨(h n).1.preimage hf, (h n).2.1.preimage hf, (h n).2.2.preimage f⟩)
  choose U V hu hv hd ha hb huv using fun n ↦ (hL n).2
  have hc : univ ⊆ ⋃ n, U n ∪ V n := by
    simp only [huv, ← compl_iInter, he, compl_empty, subset_refl]
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover (fun n ↦ U n ∪ V n)
    (fun n ↦ (hu n).union (hv n)) hc
  refine ⟨U, V, s, fun n ↦ ⟨hu n, hv n, hd n, ha n, hb n⟩, fun x ↦ ?_⟩
  obtain ⟨n, hn, hx⟩ := mem_iUnion₂.mp (hs (mem_univ x))
  exact ⟨n, hn, hx⟩

/-- The product of a compact weakly infinite-dimensional space with a zero-dimensional
Lindelöf space is weakly infinite-dimensional. -/
public theorem weaklyInfiniteDimensional_prod_zeroDimensional
    [CompactSpace X] [WeaklyInfiniteDimensionalSpace X] [ZeroDimensionalSpace Y]
    [LindelofSpace Y] : WeaklyInfiniteDimensionalSpace (X × Y) := by
  constructor
  intro A B h
  choose U V s huv hcov using fibre_separators h
  -- At each index the choices on a fibre still work on neighbouring fibres.
  let W (y : Y) (n : ℕ) := {z : Y | (fun x ↦ (x, z)) ⁻¹' A n ⊆ U y n} ∩
    {z : Y | (fun x ↦ (x, z)) ⁻¹' B n ⊆ V y n}
  have ho (y : Y) (n : ℕ) : IsOpen (W y n) :=
    (isOpen_fibre_subset (h n).1 (huv y n).1).inter
      (isOpen_fibre_subset (h n).2.1 (huv y n).2.1)
  obtain ⟨k, i, hi, hm, he⟩ := coordinated_choices W ho (fun y n ↦ (huv y n).2.2.2) s
  let P (n : ℕ) := {p : X × Y | p.1 ∈ U (i n p.2) n}
  let Q (n : ℕ) := {p : X × Y | p.1 ∈ V (i n p.2) n}
  refine ⟨fun n ↦ (P n ∪ Q n)ᶜ, fun n ↦ ?_, ?_⟩
  · have hp : IsOpen (P n) :=
      isOpen_locally_constant_sections (hi n) (fun y ↦ U y n) fun y ↦ (huv y n).1
    have hq : IsOpen (Q n) :=
      isOpen_locally_constant_sections (hi n) (fun y ↦ V y n) fun y ↦ (huv y n).2.1
    exact ⟨(hp.union hq).isClosed_compl, P n, Q n, hp, hq,
      disjoint_left.mpr fun p hp' hq' ↦ disjoint_left.mp (huv (i n p.2) n).2.2.1 hp' hq',
      fun p ha ↦ (hm n p.2).1 ha, fun p hb ↦ (hm n p.2).2 hb, (compl_compl _).symm⟩
  -- At the finitely many covering indices the same fibre supplied all choices.
  apply eq_empty_iff_forall_notMem.mpr
  rintro ⟨x, y⟩ hx
  obtain ⟨n, hn, hxy⟩ := hcov (k y) x
  apply mem_iInter.mp hx n
  change x ∈ U (i n y) n ∪ V (i n y) n
  rwa [he y n hn]

end TopologyByExample.PolishSpaces
