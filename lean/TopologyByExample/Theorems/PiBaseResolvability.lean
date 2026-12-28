/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OmegaResolvable
public import TopologyByExample.Theorems.SigmaLocallyFinitePiBase
import TopologyByExample.Theorems.DomainTheoryCore
import Mathlib.Data.Nat.Pairing

/-!
# Resolvability from a σ-locally finite π-base

Select points in each layer for each of countably many colours.
At each finite stage the points already chosen form a locally
finite set. No separation assumption is needed when every
nonempty open set is infinite.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace SigmaLocallyFinitePiBase

private def Sparse (S : Set X) := ∀ x : X, ∃ V ∈ 𝓝 x, (V ∩ S).Finite

private theorem union {S T : Set X} (hs : Sparse S) (ht : Sparse T) :
    Sparse (S ∪ T) := by
  intro x
  obtain ⟨U, hu, huf⟩ := hs x
  obtain ⟨V, hv, hvf⟩ := ht x
  refine ⟨_, inter_mem hu hv, (huf.union hvf).subset ?_⟩
  rintro y ⟨⟨hy, hy'⟩, hs | ht⟩
  · exact .inl ⟨hy, hs⟩
  exact .inr ⟨hy', ht⟩

private theorem choose_layer (hi : ∀ U : Set X, IsOpen U → U.Nonempty → U.Infinite)
    {B : Set (Set X)} (ho : ∀ U ∈ B, IsOpen U ∧ U.Nonempty)
    (hl : LocallyFinite (fun U : B ↦ U.val)) {S : Set X} (hs : Sparse S) :
    ∃ D : Set X, Sparse D ∧ Disjoint S D ∧ ∀ U ∈ B, (U ∩ D).Nonempty := by
  have step (U : B) : ∃ x ∈ U.val, x ∉ S := by
    obtain ⟨hu, x, hx⟩ := ho _ U.property
    obtain ⟨V, hv, hf⟩ := hs x
    obtain ⟨W, hw, how, hxw⟩ := mem_nhds_iff.mp (inter_mem (hu.mem_nhds hx) hv)
    obtain ⟨y, hy, hn⟩ := (hi W how ⟨x, hxw⟩).exists_notMem_finite hf
    exact ⟨y, (hw hy).1, fun h ↦ hn ⟨(hw hy).2, h⟩⟩
  choose p hp hn using step
  refine ⟨range p, ?_, disjoint_left.mpr ?_, fun U hu ↦ ⟨_, hp ⟨U, hu⟩, mem_range_self _⟩⟩
  · intro x
    obtain ⟨V, hv, hf⟩ := hl x
    refine ⟨V, hv, (hf.image p).subset ?_⟩
    rintro _ ⟨h, U, rfl⟩
    exact ⟨U, ⟨p U, hp U, h⟩, rfl⟩
  rintro _ h ⟨U, rfl⟩
  exact hn U h

/-- For a σ-locally finite π-base, the only obstruction to ω-resolvability
is a finite nonempty open set. -/
theorem omegaResolvable_iff (h : SigmaLocallyFinitePiBase X) :
    OmegaResolvableSpace X ↔ ∀ U : Set X, IsOpen U → U.Nonempty → U.Infinite := by
  refine ⟨fun h _ ↦ h.infinite_open, fun hi ↦ ?_⟩
  obtain ⟨B, hb, hl⟩ := h
  let T := {S : Set X // Sparse S}
  choose D hd hs hit using fun n (s : T) ↦ choose_layer hi
    (fun U hu ↦ hb.1 U (mem_iUnion.mpr ⟨n, hu⟩)) (hl n) s.property
  let step (n : ℕ) (s : T) : T := ⟨s.val ∪ D n.unpair.1 s, union s.property (hd _ _)⟩
  let S : ℕ → T := Nat.rec ⟨∅, fun x ↦ ⟨univ, univ_mem, finite_empty.subset inter_subset_right⟩⟩
    step
  let E (n : ℕ) := D n.unpair.1 (S n)
  have hm : Monotone fun n ↦ (S n).val := monotone_nat_of_le_succ fun _ ↦ subset_union_left
  have he {m n : ℕ} (hmn : m < n) : Disjoint (E m) (E n) := by
    have hsub : E m ⊆ (S (m + 1)).val := subset_union_right
    exact (hs _ _).mono_left (hsub.trans (hm hmn))
  let A (k : ℕ) := ⋃ m, E (Nat.pair m k)
  refine ⟨A, fun k ↦ dense_iff_inter_open.mpr ?_, fun i j hij ↦ disjoint_left.mpr ?_⟩
  · intro U hu hn
    obtain ⟨V, hv, hsub⟩ := hb.2 U hu hn
    obtain ⟨m, hm⟩ := mem_iUnion.mp hv
    have hv' : V ∈ B (Nat.pair m k).unpair.1 := by simpa using hm
    obtain ⟨x, hx, he⟩ := hit _ (S (Nat.pair m k)) _ hv'
    exact ⟨x, hsub hx, mem_iUnion.mpr ⟨m, he⟩⟩
  intro x hx hy
  obtain ⟨m, hxm⟩ := mem_iUnion.mp hx
  obtain ⟨n, hyn⟩ := mem_iUnion.mp hy
  have hne : Nat.pair m i ≠ Nat.pair n j := fun h ↦ hij (Nat.pair_eq_pair.mp h).2
  exact (lt_or_gt_of_ne hne).elim (fun h ↦ disjoint_left.mp (he h) hxm hyn)
    (fun h ↦ disjoint_left.mp (he h) hyn hxm)

/-- A crowded T₀ space with a σ-locally finite π-base is ω-resolvable. -/
theorem omegaResolvable [T0Space X] (h : SigmaLocallyFinitePiBase X)
    (hi : ¬ HasIsolatedPoint X) : OmegaResolvableSpace X := by
  refine h.omegaResolvable_iff.mpr fun U hu hn hf ↦ ?_
  obtain ⟨x, -, hx⟩ := exists_isOpen_singleton_of_isOpen_finite hf hn hu
  exact hi ⟨x, hx⟩

end SigmaLocallyFinitePiBase

/-- A submaximal space with a σ-locally finite π-base has dense isolated points. -/
theorem SubmaximalSpace.denseIsolated_of_sigmaLocallyFinitePiBase
    (h : SubmaximalSpace X) (hb : SigmaLocallyFinitePiBase X) : DenseIsolatedPoints X := by
  refine DenseIsolatedPoints.iff.mpr fun U hu hn ↦ ?_
  by_contra! hi
  have : Nonempty U := hn.to_subtype
  have hp := hb.of_isOpenEmbedding hu.isOpenEmbedding_subtypeVal
  have ho : ¬ HasIsolatedPoint U := by
    rintro ⟨x, hx⟩
    have he := hu.isOpenMap_subtypeVal _ hx
    rw [image_singleton] at he
    exact hi x.val x.property he
  have : TDSpace X := h.tHalf.td
  have : T0Space X := t0Space_of_tdSpace
  exact (hp.omegaResolvable ho).resolvable.not_submaximal (h.of_isEmbedding .subtypeVal)

end TopologyByExample
