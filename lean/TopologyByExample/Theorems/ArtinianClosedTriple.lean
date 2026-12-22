/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianAttachmentSeparation
public import TopologyByExample.Theorems.ArtinianInflationSeparation
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Tactic.TypeStar

/-!
# A pair of closed points with a common generisation and a third closed point

In a space of indiscrete fibres, retaining the first pair witnesses
failure of collectionwise Hausdorffness. Enlarging the third fibre
prevents closed discrete kernels. The configuration passes through
closed embeddings.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample

/-- Three distinct closed points, two with a common generisation. -/
@[expose] def ClosedTriple (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ b c d z : X, IsClosed ({b} : Set X) ∧ IsClosed ({c} : Set X) ∧
    IsClosed ({d} : Set X) ∧ b ≠ c ∧ b ≠ d ∧ c ≠ d ∧ z ⤳ b ∧ z ⤳ c

namespace ClosedTriple

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Closed embeddings preserve the configuration. -/
theorem map (h : ClosedTriple X) {f : X → Y} (hf : IsClosedEmbedding f) :
    ClosedTriple Y := by
  obtain ⟨b, c, d, z, hb, hc, hd, hbc, hbd, hcd, hzb, hzc⟩ := h
  have cl (x : X) (hx : IsClosed ({x} : Set X)) : IsClosed ({f x} : Set Y) := by
    rw [← image_singleton]
    exact hf.isClosedMap _ hx
  exact ⟨_, _, _, _, cl b hb, cl c hc, cl d hd, hf.injective.ne hbc,
    hf.injective.ne hbd, hf.injective.ne hcd, hzb.map hf.continuous, hzc.map hf.continuous⟩

/-- The triple survives any chain attachment. -/
theorem attachment (h : ClosedTriple X) {ι : Type*} {a : ι → X} {n : ℕ}
    {m : Fin (n + 1)} : ClosedTriple (ChainAttachment a m) :=
  h.map ChainAttachment.old_closed

/-- A closed first coordinate gives a copy of the triple in the product. -/
theorem prod [HasClosedPoint Y] (h : ClosedTriple X) : ClosedTriple (Y × X) := by
  obtain ⟨y, hy⟩ := HasClosedPoint.exists_isClosed (X := Y)
  apply h.map (f := Prod.mk y)
  refine ⟨.of_comp (continuous_const.prodMk continuous_id) continuous_snd IsEmbedding.id, ?_⟩
  have hr : range (Prod.mk y : X → Y × X) = Prod.fst ⁻¹' {y} := by
    ext ⟨z, x⟩
    simp [eq_comm]
  rw [hr]
  exact hy.preimage continuous_fst

/-- Two distinct closed points exist whenever collectionwise Hausdorffness fails. -/
theorem pair [ArtinianSpace X] (h : ¬CollectionwiseHausdorffSpace X) :
    ∃ b c : X, IsClosed ({b} : Set X) ∧ IsClosed ({c} : Set X) ∧ b ≠ c := by
  have hi : IndiscreteFibres (fun _ ↦ 1) (id : X → X) :=
    ⟨IsInducing.id, surjective_id, fun z ↦ mk_singleton z⟩
  by_contra! he
  exact h (hi.collectionwiseHausdorff_iff.mpr fun _ y z _ _ hy _ hz _ ↦ he y z hy hz)

/-- If each point specialises to one of two given points, every cover
can be thinned to at most two of its members. -/
theorem dimension_of_pair (b c : X) (h : ∀ x : X, x ⤳ b ∨ x ⤳ c) :
    DimAtMostOneSpace X := by
  classical
  refine ⟨fun m U ho hc ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (show b ∈ ⋃ k, U k by rw [hc]; exact mem_univ _)
  obtain ⟨j, hj⟩ := mem_iUnion.mp (show c ∈ ⋃ k, U k by rw [hc]; exact mem_univ _)
  let V (k : Fin m) := if k = i ∨ k = j then U k else ∅
  refine ⟨V, fun k ↦ ?_, fun k ↦ ?_, eq_univ_of_forall fun x ↦ ?_, fun x ↦ ?_⟩
  · unfold V
    split <;> [exact ho k; exact isOpen_empty]
  · unfold V
    split <;> [exact subset_rfl; exact empty_subset _]
  · apply mem_iUnion.mpr
    rcases h x with hx | hx
    · exact ⟨i, by simpa [V] using hx.mem_open (ho i) hi⟩
    exact ⟨j, by simpa [V] using hx.mem_open (ho j) hj⟩
  have hs : {k | x ∈ V k} ⊆ ({i, j} : Set (Fin m)) := by
    intro k hk
    by_contra hn
    simp only [mem_insert_iff, mem_singleton_iff] at hn
    simp [V, hn] at hk
  exact (ncard_le_ncard hs).trans (by simpa using ncard_insert_le i ({j} : Set (Fin m)))

/-- A compact space with a generic point and dimension above one
has at least three closed points in the T₀ case. -/
theorem of_dimension [T0Space X] [CompactSpace X] [HasGenericPoint X]
    (hd : ¬DimAtMostOneSpace X) : ClosedTriple X := by
  have exists_closed (x : X) : ∃ y : X, x ⤳ y ∧ IsClosed ({y} : Set X) := by
    obtain ⟨y, hy, hc⟩ := (isClosed_closure (s := {x})).exists_closed_singleton
      ⟨x, subset_closure (mem_singleton _)⟩
    exact ⟨y, specializes_iff_mem_closure.mpr hy, hc⟩
  have extra (b c : X) : ∃ d : X, IsClosed ({d} : Set X) ∧ b ≠ d ∧ c ≠ d := by
    by_contra! hs
    apply hd
    apply dimension_of_pair b c
    intro x
    obtain ⟨d, hxd, hd'⟩ := exists_closed x
    by_cases he : b = d
    · exact Or.inl (he.symm ▸ hxd)
    exact Or.inr ((hs d hd' he).symm ▸ hxd)
  obtain ⟨z, hz⟩ := HasGenericPoint.out (X := X)
  obtain ⟨b, -, hb⟩ := exists_closed z
  obtain ⟨c, hc, hbc, -⟩ := extra b b
  obtain ⟨d, hd', hbd, hcd⟩ := extra b c
  exact ⟨b, c, d, z, hb, hc, hd', hbc, hbd, hcd, hz _, hz _⟩

end ClosedTriple

end TopologyByExample
