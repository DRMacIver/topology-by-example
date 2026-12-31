/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverMasks.Slots
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Common bounds from a finite number of tables

Combine finitely many tables by taking unions row by row. At every
node the slots marked as containing members of the given
family share an integer in the prescribed set. Choose a precision beyond
one such integer and all the bounds for the other slots.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing
namespace LaverMasks

open TransitiveModel

variable {M W : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel W]
  {x d A B H D f c t : ZFSet.{u}}

omit [TransitiveModel M] in
private theorem Along.mono (h : Along M d x A)
    (hsub : ∀ t ∈ finSeqs ZFSet.omega, apply A t ⊆ apply B t) : Along M d x B := by
  intro f hf hff
  obtain ⟨N, hN, hn⟩ := h f hf hff
  refine ⟨N, hN, fun n hi hle ↦ ?_⟩
  obtain ⟨ht, hd, hm, u, hu, he⟩ := hn n hi hle
  exact ⟨ht, hd, hm, u, hsub _ ht hu, he⟩

theorem common_table {E : Set ZFSet.{u}} (he : E.Finite)
    (ha : ∀ x ∈ E, ∃ A ∈ Tables M, Along M d x A) :
    ∃ B ∈ Tables M, ∀ x ∈ E, Along M d x B := by
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  have hi := finSeqs_mem_of_mem hω
  have hp := powersetIn_mem hω
  have hf := finSubsetsIn_mem hp
  induction E, he using Set.Finite.induction_on with
  | empty =>
    obtain ⟨B, hb, hbf, -⟩ := exists_selector_of_definable hi hf
      (P := fun _ _ ↦ True) (by zfdef) fun _ _ ↦ ⟨_, empty_mem_finSubsetsIn hp, trivial⟩
    exact ⟨B, mem_tables.mpr ⟨hb, hbf⟩, fun x hx ↦ (Set.notMem_empty x hx).elim⟩
  | @insert x E _ _ ih =>
    obtain ⟨A, hA, hx⟩ := ha x (Set.mem_insert _ _)
    obtain ⟨B, hB, hE⟩ := ih fun y hy ↦ ha y (Set.mem_insert_of_mem _ hy)
    obtain ⟨hA', hAf⟩ := mem_tables.mp hA
    obtain ⟨hB', hBf⟩ := mem_tables.mp hB
    have hd : Definable2 M (fun t U ↦ U = apply A t ∪ apply B t) := by zfdef
    obtain ⟨D, hD, hDf, he⟩ := exists_selector_of_definable hi hf hd fun t ht ↦
      ⟨_, union_mem_finSubsetsIn hp (apply_mem_codomain hAf ht)
        (apply_mem_codomain hBf ht), rfl⟩
    refine ⟨D, mem_tables.mpr ⟨hD, hDf⟩, fun y hy ↦ ?_⟩
    rcases Set.mem_insert_iff.mp hy with rfl | hy
    · exact hx.mono fun t ht _ h ↦ (he t ht).symm ▸ ZFSet.mem_union.mpr (.inl h)
    exact (hE y hy).mono fun t ht _ h ↦ (he t ht).symm ▸ ZFSet.mem_union.mpr (.inr h)

/-- One common integer in all the marked slots, below one precision. -/
def Sufficient (D A c f t m : ZFSet.{u}) : Prop :=
  ∃ j ∈ m, ZFSet.pair (dom t) j ∈ D ∧ ∀ u ∈ apply A t,
    apply f (apply c (ZFSet.pair t u)) ⊆ m ∧
      (apply f (apply c (ZFSet.pair t u)) = ∅ → j ∈ u)

private theorem common_number (hh : H ∈ W) (hctr : Meets W H D)
    {U n : ZFSet.{u}} (hU : {u | u ∈ U}.Finite) (hn : n ∈ ZFSet.omega)
    (P : ZFSet.{u} → Prop) (hP : ∀ u ∈ U, P u → ∃ x ∈ H, x ⊆ u) :
    ∃ j ∈ ZFSet.omega, ZFSet.pair n j ∈ D ∧ ∀ u ∈ U, P u → j ∈ u := by
  let Y := {u ∈ U | P u}
  have hy : Y.Finite := hU.subset fun _ h ↦ h.1
  choose! a ha he using fun u (hu : u ∈ Y) ↦ hP u hu.1 hu.2
  obtain ⟨F, hF, hf⟩ := exists_mem_finSubsetsIn hh (hy.image a) (by
    rintro _ ⟨u, hu, rfl⟩
    exact ha u hu)
  obtain ⟨j, hj, hn', h⟩ := hctr F hF n hn
  exact ⟨j, hj, hn', fun u hu hp ↦ he u ⟨hu, hp⟩
    (h _ ((hf _).mpr ⟨u, ⟨hu, hp⟩, rfl⟩))⟩

/-- Simultaneously choose precisions for every node, using only parameters
of the earlier model. -/
theorem precisions (hh : H ∈ W) (hD : D ∈ M) (hctr : Meets W H D) (ha : A ∈ Tables M)
    (hc : c ∈ M) (hf : f ∈ omegaFunsIn M)
    (hp : ∀ t ∈ finSeqs ZFSet.omega, ∀ u ∈ apply A t,
      apply c (ZFSet.pair t u) ∈ ZFSet.omega ∧
        (apply f (apply c (ZFSet.pair t u)) = ∅ → ∃ x ∈ H, x ⊆ u)) :
    ∃ g ∈ M, ZFSet.IsFunc (finSeqs ZFSet.omega) ZFSet.omega g ∧
      ∀ t ∈ finSeqs ZFSet.omega, Sufficient D A c f t (apply g t) := by
  obtain ⟨hA, haf⟩ := mem_tables.mp ha
  obtain ⟨hf', hff⟩ := mem_omegaFunsIn.mp hf
  have hd : Definable2 M (Sufficient D A c f) := by unfold Sufficient; zfdef
  refine exists_selector_of_definable (finSeqs_mem_of_mem omega_mem) omega_mem hd fun t ht ↦ ?_
  have hs := finite_of_mem_finSubsetsIn (powersetIn_mem omega_mem) (apply_mem_codomain haf ht)
  let b (u : ZFSet.{u}) := apply f (apply c (ZFSet.pair t u))
  obtain ⟨j, hj, hnj, he⟩ := common_number hh hctr hs (finSeqs_dom_mem_omega ht)
    (fun u ↦ b u = ∅) fun u hu ↦ (hp t ht u hu).2
  obtain ⟨m, hm, h⟩ := exists_omega_bound_finite ((hs.image b).insert j) (by
    rintro i hi
    rcases Set.mem_insert_iff.mp hi with rfl | ⟨u, hu, rfl⟩
    · exact hj
    exact apply_mem_codomain hff (hp _ ht u hu).1)
  exact ⟨m, hm, j, h j (Set.mem_insert _ _), hnj, fun u hu ↦
    ⟨(isOrdinal_omega.mem hm).isTransitive _ (h _ (Set.mem_insert_of_mem _
      (Set.mem_image_of_mem b hu))), he _ hu⟩⟩

end LaverMasks

end TopologyByExample.Forcing
