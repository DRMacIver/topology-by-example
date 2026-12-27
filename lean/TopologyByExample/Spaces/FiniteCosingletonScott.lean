/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.VolterraSpaces
public import TopologyByExample.Theorems.GenericPoints

/-!
# Finite sets and complements of singletons

The inclusion order on this countable subspace of the power set of ℕ
has a Scott basis of principal upper sets of finite sets. The two
parities of the missing coordinate yield disjoint dense Gδ sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.FiniteCosingletonScott

/-- A finite subset of the naturals or the complement of a singleton. -/
@[ext]
structure Space where
  /-- The subset ordered by inclusion. -/
  val : Set ℕ
  /-- Only finite subsets and complements of singletons are included. -/
  property : val.Finite ∨ ∃ n, val = {n}ᶜ

private def small (F : Set ℕ) (hf : F.Finite) : Space := ⟨F, .inl hf⟩

private def large (n : ℕ) : Space := ⟨{n}ᶜ, .inr ⟨n, rfl⟩⟩

instance : Nontrivial Space :=
  ⟨small ∅ finite_empty, large 0, fun h ↦
    (show 1 ∉ (small ∅ finite_empty).val from notMem_empty 1)
      (h.symm ▸ (show 1 ∈ (large 0).val from Nat.one_ne_zero))⟩

/-- There are only countably many points. -/
theorem countable : Countable Space := by
  have h : {F : Set ℕ | F.Finite ∨ ∃ n, F = {n}ᶜ}.Countable := by
    refine (Set.Countable.ofPred_finite.union (countable_range
      (fun n : ℕ ↦ ({n}ᶜ : Set ℕ)))).mono ?_
    rintro F (hf | ⟨n, rfl⟩)
    · exact .inl hf
    exact .inr (mem_range_self _)
  exact countable_univ_iff.mp ((h.preimage (f := Space.val)
    (fun _ _ he ↦ Space.ext he)).mono fun x _ ↦ x.property)

/-- All points containing a given set of indices. -/
def cone (F : Set ℕ) : Set Space := {x | F ⊆ x.val}

instance : TopologicalSpace Space where
  IsOpen U := ∀ x ∈ U, ∃ F : Set ℕ, F.Finite ∧ F ⊆ x.val ∧ cone F ⊆ U
  isOpen_univ _ _ := ⟨∅, finite_empty, empty_subset _, subset_univ _⟩
  isOpen_inter U V hu hv x hx := by
    obtain ⟨F, hf, hfx, hs⟩ := hu x hx.1
    obtain ⟨G, hg, hgx, ht⟩ := hv x hx.2
    exact ⟨F ∪ G, hf.union hg, union_subset hfx hgx, fun _ h ↦
      ⟨hs (subset_union_left.trans h), ht (subset_union_right.trans h)⟩⟩
  isOpen_sUnion S ho x hx := by
    obtain ⟨U, hu, hx⟩ := hx
    obtain ⟨F, hf, hfx, hs⟩ := ho U hu x hx
    exact ⟨F, hf, hfx, hs.trans (subset_sUnion_of_mem hu)⟩

private theorem isOpen_cone {F : Set ℕ} (hf : F.Finite) : IsOpen (cone F) :=
  fun _ hx ↦ ⟨F, hf, hx, Subset.rfl⟩

/-- The specialisation order is inclusion. -/
theorem specLE_iff {x y : Space} : SpecLE x y ↔ x.val ⊆ y.val := by
  rw [specLE_iff_forall_isOpen]
  constructor
  · intro h n hn
    exact singleton_subset_iff.mp
      (h _ (isOpen_cone (finite_singleton n)) (singleton_subset_iff.mpr hn))
  intro h U hu hx
  obtain ⟨F, _, hfx, hs⟩ := hu x hx
  exact hs (hfx.trans h)

/-- Inclusion is antisymmetric. -/
theorem t0 : T0Space Space :=
  (t0Space_iff_inseparable Space).mpr fun _ _ h ↦ Space.ext
    (Subset.antisymm (specLE_iff.mp (specLE_iff_specializes.mpr h.symm.specializes))
      (specLE_iff.mp (specLE_iff_specializes.mpr h.specializes)))

/-- Every point specialises to the empty set. -/
theorem focal : HasFocalPoint Space :=
  ⟨small ∅ finite_empty, fun _ ↦ specLE_iff_specializes.mp (specLE_iff.mpr (empty_subset _))⟩

/-- The cones of finite subsets are open principal upper sets. -/
theorem bSpace : BSpace Space where
  exists_open_saturation U hu x hx := by
    obtain ⟨F, hf, hfx, hs⟩ := hu x hx
    have he : saturation ({small F hf} : Set Space) = cone F := by
      rw [saturation_singleton_eq]
      exact Set.ext fun _ ↦ specLE_iff
    refine ⟨small F hf, hs Subset.rfl, ?_⟩
    rw [he]
    exact ⟨isOpen_cone hf, hfx⟩

private theorem exists_mem_of_lub {D : Set Space} {s : Space} (hs : IsSpecLUB D s) {n : ℕ}
    (hn : n ∈ s.val) : ∃ d ∈ D, n ∈ d.val := by
  by_contra! h
  have hub (d : Space) (hd : d ∈ D) : SpecLE d (large n) := by
    refine specLE_iff.mpr ?_
    rintro k hk (he : k = n)
    exact h d hd (he ▸ hk)
  exact (show n ∉ (large n).val from fun h ↦ h rfl) (specLE_iff.mp (hs.2 _ hub) hn)

private theorem finite_below {D : Set Space} (hn : D.Nonempty) (hd : DirectedOn SpecLE D)
    {s : Space} (hs : IsSpecLUB D s) {F : Set ℕ} (hf : F.Finite) (hfx : F ⊆ s.val) :
    ∃ d ∈ D, F ⊆ d.val := by
  induction F, hf using Set.Finite.induction_on with
  | empty =>
    obtain ⟨d, hm⟩ := hn
    exact ⟨d, hm, empty_subset _⟩
  | @insert i F _ _ ih =>
    obtain ⟨d, h, he⟩ := ih ((subset_insert _ _).trans hfx)
    obtain ⟨e, he', hi⟩ := exists_mem_of_lub hs (hfx (mem_insert i F))
    obtain ⟨u, hu, hd', hu'⟩ := hd d h e he'
    exact ⟨u, hu, insert_subset (specLE_iff.mp hu' hi) (he.trans (specLE_iff.mp hd'))⟩

/-- Open sets are exactly the Scott-open sets of the inclusion order. -/
theorem scott : ScottTopologySpace Space where
  isOpen_iff_isScottOpenSpec U := by
    constructor
    · intro hu
      refine ⟨IsOpen.isSaturated hu, fun D hn hd s hs hx ↦ ?_⟩
      obtain ⟨F, hf, hfx, h⟩ := hu s hx
      obtain ⟨d, hD, hsub⟩ := finite_below hn hd hs hf hfx
      exact ⟨d, hD, h hsub⟩
    rintro ⟨hs, h⟩ x hx
    let D := {d : Space | d.val.Finite ∧ d.val ⊆ x.val}
    have hn : D.Nonempty := ⟨small ∅ finite_empty, finite_empty, empty_subset _⟩
    have hd : DirectedOn SpecLE D := by
      rintro a ⟨ha, ax⟩ b ⟨hb, bx⟩
      exact ⟨small _ (ha.union hb), ⟨ha.union hb, union_subset ax bx⟩,
        specLE_iff.mpr subset_union_left, specLE_iff.mpr subset_union_right⟩
    have hl : IsSpecLUB D x := by
      refine ⟨fun _ hd ↦ specLE_iff.mpr hd.2, fun y hy ↦ specLE_iff.mpr fun n hn ↦ ?_⟩
      exact singleton_subset_iff.mp (specLE_iff.mp (hy (small _ (finite_singleton n))
        ⟨finite_singleton _, singleton_subset_iff.mpr hn⟩))
    obtain ⟨d, ⟨hf, hdx⟩, hdu⟩ := h D hn hd x hl hx
    exact ⟨d.val, hf, hdx, fun y hy ↦
      isSaturated_iff_forall_specLE.mp hs _ hdu y (specLE_iff.mpr hy)⟩

private theorem proper (x : Space) : ∃ n : ℕ, n ∉ x.val := by
  rcases x.property with hf | ⟨n, hn⟩
  · exact hf.exists_notMem
  exact ⟨n, by simp [hn]⟩

/-- Containing all odds and containing all evens are disjoint dense Gδ conditions. -/
theorem not_weaklyVolterra : ¬ WeaklyVolterraSpace Space := by
  let A (k : ℕ) := ⋂ i : ℕ, cone {2 * i + k}
  have hg (k : ℕ) : IsGδ (A k) := IsGδ.iInter_of_isOpen fun _ ↦
    isOpen_cone (finite_singleton _)
  have hd (k : ℕ) (hk : k ≤ 1) : Dense (A k) := by
    refine dense_iff_inter_open.mpr ?_
    rintro U hu ⟨x, hx⟩
    obtain ⟨F, hf, _, hs⟩ := hu x hx
    have hinj : Function.Injective (fun i : ℕ ↦ 2 * i + 1 - k) := by
      intro i j h
      change 2 * i + 1 - k = 2 * j + 1 - k at h
      omega
    obtain ⟨i, hi⟩ := (hf.preimage hinj.injOn).exists_notMem
    refine ⟨large (2 * i + 1 - k), hs ?_, mem_iInter.mpr fun j ↦ ?_⟩
    · rintro n hn (he : n = 2 * i + 1 - k)
      exact hi (show 2 * i + 1 - k ∈ F from he ▸ hn)
    exact singleton_subset_iff.mpr (show 2 * j + k ≠ 2 * i + 1 - k by omega)
  intro h
  obtain ⟨x, he, ho⟩ := h _ _ (hd 0 (by decide)) (hg 0) (hd 1 (by decide)) (hg 1)
  obtain ⟨n, hn⟩ := proper x
  rcases (show n = 2 * (n / 2) + 0 ∨ n = 2 * (n / 2) + 1 by omega) with h | h
  · exact hn (h.symm ▸ singleton_subset_iff.mp (mem_iInter.mp he (n / 2)))
  exact hn (h.symm ▸ singleton_subset_iff.mp (mem_iInter.mp ho (n / 2)))

end TopologyByExample.FiniteCosingletonScott
