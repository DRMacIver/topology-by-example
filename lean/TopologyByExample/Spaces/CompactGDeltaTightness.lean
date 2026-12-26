/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InitialChains
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.SeparationMore
import Mathlib.Topology.NoetherianSpace
import Mathlib.Tactic.TypeStar

/-!
# A compact Gδ space of uncountable tightness from a nonseparable one

Give the natural numbers the cofinite topology and add a point to their product
with the original space. A neighbourhood of the new point can miss finitely many
levels and all fibres above the closure of a countable set. Each level is closed,
so the Gδ property passes to the enlarged space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample.NonseparableTip

/-- A product with the cofinite naturals, with one additional point. -/
inductive Space (X : Type*)
  /-- The new point. -/
  | tip
  /-- A point of the original product. -/
  | pt (p : X × CofiniteTopology ℕ)

open Space

variable {X : Type*} [TopologicalSpace X]

/-- The point at the tip may avoid finitely many levels and the fibres over
the closure of a countable set. -/
instance : TopologicalSpace (Space X) where
  IsOpen U := IsOpen (pt ⁻¹' U) ∧ (tip ∈ U →
    ∃ A : Set X, A.Countable ∧ ∃ F : Set (CofiniteTopology ℕ), F.Finite ∧
      ∀ x ∉ closure A, ∀ n ∉ F, pt (x, n) ∈ U)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦
    ⟨∅, countable_empty, ∅, finite_empty, fun _ _ _ _ ↦ trivial⟩⟩
  isOpen_inter U V hu hv := by
    refine ⟨hu.1.inter hv.1, fun h ↦ ?_⟩
    obtain ⟨A, ha, F, hf, hu⟩ := hu.2 h.1
    obtain ⟨B, hb, G, hg, hv⟩ := hv.2 h.2
    refine ⟨A ∪ B, ha.union hb, F ∪ G, hf.union hg, fun x hx n hn ↦ ?_⟩
    rw [closure_union] at hx
    exact ⟨hu x (fun h ↦ hx (.inl h)) n (fun h ↦ hn (.inl h)),
      hv x (fun h ↦ hx (.inr h)) n (fun h ↦ hn (.inr h))⟩
  isOpen_sUnion S hS := by
    constructor
    · rw [sUnion_eq_biUnion, preimage_iUnion₂]
      exact isOpen_biUnion fun U h ↦ (hS U h).1
    rintro ⟨U, hu, ht⟩
    obtain ⟨A, ha, F, hf, h⟩ := (hS U hu).2 ht
    exact ⟨A, ha, F, hf, fun x hx n hn ↦ mem_sUnion_of_mem (h x hx n hn) hu⟩

private theorem continuous_pt : Continuous (pt : X × CofiniteTopology ℕ → Space X) :=
  continuous_def.mpr fun _ h ↦ h.1

/-- The product is compact, and adjoining one point preserves compactness. -/
instance compactSpace [CompactSpace X] : CompactSpace (Space X) where
  isCompact_univ := by
    have he : (univ : Set (Space X)) = insert tip (range pt) := by
      ext x
      cases x with
      | tip => exact iff_of_true trivial (mem_insert _ _)
      | pt y => exact iff_of_true trivial (.inr (mem_range_self y))
    rw [he]
    exact (isCompact_range continuous_pt).insert _

private def row (n : CofiniteTopology ℕ) (V : Set X) : Set (Space X) :=
  {z | ∀ x, z = pt (x, n) → x ∈ V}

private theorem isOpen_row (n : CofiniteTopology ℕ) {V : Set X} (h : IsOpen V) :
    IsOpen (row n V) := by
  refine ⟨?_, fun _ ↦ ⟨∅, countable_empty, {n}, finite_singleton _, ?_⟩⟩
  · have he : pt ⁻¹' row n V = Prod.fst ⁻¹' V ∪ Prod.snd ⁻¹' {n}ᶜ := by
      ext ⟨x, m⟩
      by_cases hm : m = n <;> simp [row, hm]
    rw [he]
    exact (h.preimage continuous_fst).union (isClosed_singleton.isOpen_compl.preimage
      continuous_snd)
  intro x _ m hm y e
  exact (hm (congrArg Prod.snd (pt.inj e))).elim

instance : Nonempty (Space X) := ⟨tip⟩

private theorem isOpen_compl_tip : IsOpen ({tip}ᶜ : Set (Space X)) := by
  refine ⟨?_, fun h ↦ (h rfl).elim⟩
  rw [show (pt ⁻¹' {tip}ᶜ : Set (X × CofiniteTopology ℕ)) = univ by ext; simp]
  exact isOpen_univ

instance [T1Space X] : T1Space (Space X) where
  t1 z := by
    apply isOpen_compl_iff.mp
    cases z with
    | tip => exact isOpen_compl_tip
    | pt p =>
      obtain ⟨x, n⟩ := p
      have e : ({pt (x, n)}ᶜ : Set (Space X)) = row n {x}ᶜ := by
        ext z
        constructor
        · intro h y he hy
          obtain rfl := mem_singleton_iff.mp hy
          exact h he
        exact fun h hz ↦ h x hz rfl
      rw [e]
      exact isOpen_row _ isOpen_compl_singleton

/-- A closed set is a Gδ on each level. The complement of the tip is open,
so one can impose the value at the tip separately. -/
instance gdeltaSpace [GDeltaSpace X] : GDeltaSpace (Space X) where
  out s hs := by
    have hc (n : CofiniteTopology ℕ) : IsClosed ((fun x ↦ pt (x, n)) ⁻¹' s) :=
      hs.preimage (continuous_pt.comp (continuous_id.prodMk continuous_const))
    choose U ho hu using fun n ↦ (GDeltaSpace.out (hc n)).eq_iInter_nat
    have hi : IsGδ (insert tip s) := by
      have he : insert tip s = ⋂ n, ⋂ i, row n (U n i) := by
        ext z
        cases z with
        | tip => simp [row]
        | pt p =>
          rcases p with ⟨x, m⟩
          have H : pt (x, m) ∈ s ↔ ∀ i, x ∈ U m i :=
            (Set.ext_iff.mp (hu m) x).trans mem_iInter
          simp [row, H]
      rw [he]
      exact IsGδ.iInter fun n ↦ IsGδ.iInter_of_isOpen fun i ↦ isOpen_row n (ho n i)
    by_cases h : tip ∈ s
    · rwa [insert_eq_of_mem h] at hi
    have he : insert tip s ∩ {tip}ᶜ = s := by
      ext x
      by_cases hx : x = tip
      · simp [hx, h]
      simp [hx]
    exact he ▸ hi.inter isOpen_compl_tip.isGδ

/-- The product accumulates at the tip, but each countable subset of the product
projects into a countable set whose closure can be avoided. -/
theorem not_countablyTight (h : ¬SeparableSpace X) : ¬CountablyTightSpace (Space X) := by
  intro hc
  have ht : (tip : Space X) ∈ closure (range pt) := by
    refine mem_closure_iff.mpr fun U hu hm ↦ ?_
    obtain ⟨A, ha, F, hf, he⟩ := hu.2 hm
    have hn : ¬Dense A := fun hd ↦ h ⟨A, ha, hd⟩
    obtain ⟨x, hx⟩ := not_forall.mp hn
    obtain ⟨n, hn⟩ := hf.exists_notMem
    exact ⟨pt (x, n), he x hx n hn, mem_range_self _⟩
  obtain ⟨C, hC, hct, htC⟩ := hc.out _ _ ht
  let A := Prod.fst '' (pt ⁻¹' C)
  have hi : Function.Injective (pt : X × CofiniteTopology ℕ → Space X) := fun _ _ ↦ pt.inj
  have ha : A.Countable := (hct.preimage hi).image _
  let V : Set (Space X) := (pt '' (Prod.fst ⁻¹' closure A))ᶜ
  have hv : IsOpen V := by
    refine ⟨?_, fun _ ↦ ⟨A, ha, ∅, finite_empty, fun x hx n _ ↦ ?_⟩⟩
    · unfold V
      rw [preimage_compl, preimage_image_eq _ hi]
      exact (isClosed_closure.preimage continuous_fst).isOpen_compl
    rintro ⟨p, hp, he⟩
    obtain rfl := hi he
    exact hx hp
  obtain ⟨z, hz, he⟩ := mem_closure_iff.mp htC V hv (by simp [V])
  obtain ⟨p, rfl⟩ := hC he
  exact hz ⟨p, subset_closure (mem_image_of_mem Prod.fst he), rfl⟩

end TopologyByExample.NonseparableTip
