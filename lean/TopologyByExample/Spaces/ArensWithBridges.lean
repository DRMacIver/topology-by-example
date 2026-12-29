/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SparseTwin006
public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.RadialMore
import TopologyByExample.Theorems.Develop

/-!
# Arens space with bridges

An isolated hub belongs to every neighbourhood of each nonisolated point.
A bridge below each grid point links it to the hub, forcing continuous real
functions to be constant. A point with cofinite neighbourhoods gives compactness.
The original Arens space survives as a subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology Function

namespace TopologyByExample.ArensWithBridges

/-- Arens space extended by an isolated hub, a bridge for each grid point and an end. -/
inductive Space
  | old (x : ArensSpace)
  | hub
  | bridge (m n : ℕ)
  | endpoint

open Space

instance : Nontrivial Space := ⟨hub, endpoint, by simp⟩

instance : Countable Space := by
  let f : ArensSpace ⊕ ((ℕ × ℕ) ⊕ Bool) → Space :=
    Sum.elim old (Sum.elim (fun a ↦ bridge a.1 a.2) (fun b ↦ if b then hub else endpoint))
  refine (show Surjective f from ?_).countable
  intro x
  cases x with
  | old x => exact ⟨.inl x, rfl⟩
  | hub => exact ⟨.inr (.inr true), rfl⟩
  | bridge m n => exact ⟨.inr (.inl (m, n)), rfl⟩
  | endpoint => exact ⟨.inr (.inr false), rfl⟩

/-- Points other than the hub and grid. -/
def attached : Space → Prop
  | old (.pt _ _) | hub => False
  | _ => True

instance : TopologicalSpace Space where
  IsOpen U := IsOpen (old ⁻¹' U) ∧ (∀ x ∈ U, attached x → hub ∈ U) ∧
    (∀ m n, bridge m n ∈ U → old (.pt m n) ∈ U) ∧ (endpoint ∈ U → U ∈ cofinite)
  isOpen_univ := ⟨isOpen_univ, fun _ _ _ ↦ trivial, fun _ _ _ ↦ trivial, fun _ ↦ univ_mem⟩
  isOpen_inter U V hu hv :=
    ⟨hu.1.inter hv.1, fun x hx ha ↦ ⟨hu.2.1 x hx.1 ha, hv.2.1 x hx.2 ha⟩,
      fun m n h ↦ ⟨hu.2.2.1 m n h.1, hv.2.2.1 m n h.2⟩,
      fun h ↦ inter_mem (hu.2.2.2 h.1) (hv.2.2.2 h.2)⟩
  isOpen_sUnion S hs := by
    refine ⟨?_, ?_, ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs U hu).1
    · rintro x ⟨U, hu, hx⟩ ha
      exact ⟨U, hu, (hs U hu).2.1 x hx ha⟩
    · rintro m n ⟨U, hu, h⟩
      exact ⟨U, hu, (hs U hu).2.2.1 m n h⟩
    · rintro ⟨U, hu, h⟩
      exact mem_of_superset ((hs U hu).2.2.2 h) (subset_sUnion_of_mem hu)

/-- A member of any open cover containing the end has finite complement. -/
theorem compactSpace : CompactSpace Space := by
  classical
  constructor
  refine isCompact_of_finite_subcover fun U ho hc ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (mem_univ endpoint))
  have hf : (U i)ᶜ.Finite := (ho i).2.2.2 hi
  obtain ⟨F, hF⟩ := hf.isCompact.elim_finite_subcover U ho ((subset_univ _).trans hc)
  refine ⟨insert i F, fun z _ ↦ ?_⟩
  by_cases hz : z ∈ U i
  · exact mem_biUnion (Finset.mem_insert_self _ _) hz
  obtain ⟨j, hj, hj'⟩ := mem_iUnion₂.mp (hF hz)
  exact mem_biUnion (Finset.mem_insert_of_mem hj) hj'

/-- The open sets of the original Arens space lift by adjoining the hub. -/
theorem embedding : IsEmbedding old := by
  refine ⟨⟨?_⟩, fun _ _ h ↦ Space.old.inj h⟩
  ext U
  change IsOpen U ↔ ∃ V : Set Space, IsOpen V ∧ old ⁻¹' V = U
  constructor
  · intro hU
    have h : old ⁻¹' insert hub (old '' U) = U := by ext x; simp
    refine ⟨_, ⟨h.symm ▸ hU, fun _ _ _ ↦ Or.inl rfl, ?_, ?_⟩, h⟩
    · simp
    · simp
  · rintro ⟨V, hV, rfl⟩
    exact hV.1

/-- The embedded Arens space obstructs the Fréchet–Urysohn property. -/
theorem not_frechetUrysohnSpace : ¬ FrechetUrysohnSpace Space :=
  fun _ ↦ ArensSpace.not_frechetUrysohnSpace embedding.isInducing.frechetUrysohnSpace

private theorem hub_open : IsOpen ({hub} : Set Space) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · have h : old ⁻¹' ({hub} : Set Space) = ∅ := by ext; simp
    rw [h]
    exact isOpen_empty
  · exact fun _ _ _ ↦ rfl
  · simp
  · simp

private theorem isolated {x : Space} (hx : ¬ attached x) : IsOpen ({x} : Set Space) := by
  cases x with
  | hub => exact hub_open
  | old x =>
    cases x with
    | pt m n =>
      refine ⟨?_, ?_, ?_, ?_⟩
      · rw [← image_singleton, preimage_image_eq _ embedding.injective]
        exact ArensSpace.isOpen_singleton_pt m n
      · rintro _ rfl h
        contradiction
      · simp
      · simp
    | _ => exact (hx trivial).elim
  | _ => exact (hx trivial).elim

/-- Every nonempty open set meets the grid or contains the hub. -/
theorem denseIsolated : DenseIsolatedPoints Space := by
  refine DenseIsolatedPoints.iff.mpr ?_
  rintro U hU ⟨x, hx⟩
  by_cases h : attached x
  · exact ⟨hub, hU.2.1 x hx h, hub_open⟩
  exact ⟨x, hx, isolated h⟩

/-- Each point other than the hub and grid points is closed. -/
theorem tHalf : THalfSpace Space := by
  have : Develop.Symmetrizable ArensSpace := Develop.arens
  have : T1Space ArensSpace := Develop.t1
  intro x
  by_cases h : attached x
  · right
    rw [← isOpen_compl_iff]
    refine ⟨?_, fun _ _ _ ↦ ?_, fun m n _ ↦ ?_,
      fun _ ↦ (finite_singleton x).compl_mem_cofinite⟩
    · rw [preimage_compl]
      exact ((subsingleton_singleton.preimage embedding.injective).isClosed).isOpen_compl
    · rintro rfl
      exact h
    · rintro rfl
      exact h
  exact Or.inl (isolated h)

/-- The hub and each grid point specialize to their common bridge. -/
theorem stronglyConnected : StronglyConnectedSpace Space := by
  constructor
  intro f x y
  have aux : ∀ a, attached a → f hub = f a := by
    intro a ha
    have h : hub ⤳ a := specializes_iff_forall_open.mpr fun _ ho hx ↦ ho.2.1 a hx ha
    exact (h.map f.continuous).eq
  have h (a : Space) : f hub = f a := by
    cases a with
    | hub => rfl
    | old z =>
      cases z with
      | pt m n =>
        have hs : old (.pt m n) ⤳ bridge m n :=
          specializes_iff_forall_open.mpr fun _ ho hx ↦ ho.2.2.1 m n hx
        exact (aux (bridge m n) trivial).trans (hs.map f.continuous).eq.symm
      | _ => exact aux _ trivial
    | _ => exact aux _ trivial
  exact (h x).symm.trans (h y)

private def tests (B : ArensSpace → ℕ → Set ArensSpace) (e : Space → ℕ) :
    Space → ℕ → Set Space
  | old x, n => (old '' B x n) ∪ {a | attached (old x) ∧ a = hub}
  | hub, _ => {hub}
  | bridge i j, _ => {bridge i j, old (.pt i j), hub}
  | endpoint, n => {a | a = endpoint ∨ a = hub ∨ n ≤ e a}

/-- Augment the old weak base and use cofinite tails at the end. -/
theorem weak : RadialMore.Weak Space := by
  have : Develop.Symmetrizable ArensSpace := Develop.arens
  obtain ⟨B, hr, ha, ho⟩ := RadialMore.weak_symm.out (X := ArensSpace)
  obtain ⟨e, he⟩ := Countable.exists_injective_nat Space
  refine ⟨tests B e, ?_, ?_, fun U ↦ ⟨?_, ?_⟩⟩
  · intro a n
    cases a with
    | old x => exact Or.inl (mem_image_of_mem old (hr x n))
    | hub => exact rfl
    | _ => exact Or.inl rfl
  · intro a i j h
    cases a with
    | old x => exact union_subset_union (image_mono (ha x h)) Subset.rfl
    | endpoint =>
      rintro y (hy | hy | hy)
      · exact Or.inl hy
      · exact Or.inr (Or.inl hy)
      · exact Or.inr (Or.inr (h.trans hy))
    | _ => exact Subset.rfl
  · intro hU a h
    cases a with
    | old x =>
      obtain ⟨n, hn⟩ := (ho _).mp hU.1 x h
      refine ⟨n, union_subset (image_subset_iff.mpr hn) ?_⟩
      rintro _ ⟨hx, rfl⟩
      exact hU.2.1 _ h hx
    | hub => exact ⟨0, singleton_subset_iff.mpr h⟩
    | bridge i j =>
      exact ⟨0, insert_subset h (insert_subset (hU.2.2.1 i j h)
        (singleton_subset_iff.mpr (hU.2.1 (bridge i j) h trivial)))⟩
    | endpoint =>
      obtain ⟨n, hn⟩ := ((mem_cofinite.mp (hU.2.2.2 h)).image e).bddAbove
      refine ⟨n + 1, ?_⟩
      rintro y (rfl | rfl | hy)
      · exact h
      · exact hU.2.1 endpoint h trivial
      · exact by_contra fun h' ↦ not_lt_of_ge (hn (mem_image_of_mem e h')) hy
  · intro h
    refine ⟨(ho _).mpr ?_, ?_, ?_, ?_⟩
    · intro x hx
      obtain ⟨n, hn⟩ := h (old x) hx
      exact ⟨n, fun _ hy ↦ hn (Or.inl (mem_image_of_mem old hy))⟩
    · intro a hx h'
      obtain ⟨n, hn⟩ := h a hx
      cases a with
      | old x => exact hn (Or.inr ⟨h', rfl⟩)
      | hub => exact hx
      | bridge i j => exact hn (Or.inr (Or.inr rfl))
      | endpoint => exact hn (Or.inr (Or.inl rfl))
    · intro i j hx
      obtain ⟨n, hn⟩ := h (bridge i j) hx
      exact hn (Or.inr (Or.inl rfl))
    · intro hx
      obtain ⟨n, hn⟩ := h endpoint hx
      refine mem_cofinite.mpr (((finite_Iio n).preimage he.injOn).subset ?_)
      intro y hy
      exact lt_of_not_ge fun h' ↦ hy (hn (Or.inr (Or.inr h')))

end TopologyByExample.ArensWithBridges
