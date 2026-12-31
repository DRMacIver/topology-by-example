/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverMasks.Common
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Hitting all the prescribed sets eventually

Use the precision chosen for the joint table on a finite subfamily.
Eventually each member agrees with one slot and this slot must be marked
as containing a member of the family. The common number in the marked
slots therefore lies in the given finite intersection
and in the prescribed set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing
namespace LaverMasks

open TransitiveModel

open Hechler ProperPreservation

variable {L M W : Set ZFSet.{u}} [TransitiveModel L] [TransitiveModel M] [TransitiveModel W]
  {H D d E A x : ZFSet.{u}}

private theorem together (he : {x | x ∈ E}.Finite) {P : ZFSet.{u} → ZFSet.{u} → Prop}
    (h : ∀ x ∈ E, ∃ N ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, N ⊆ n → P x n) :
    ∃ N ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, N ⊆ n → ∀ x ∈ E, P x n := by
  choose! b hb ht using h
  obtain ⟨N, hN, he'⟩ := exists_omega_bound_finite (he.image b) (by
    rintro _ ⟨x, hx, rfl⟩
    exact hb x hx)
  exact ⟨N, hN, fun n hn hle x hx ↦ ht x hx n hn fun _ h' ↦ hle
    ((isOrdinal_omega.mem hN).isTransitive _ (he' _ (Set.mem_image_of_mem b hx)) h')⟩

private theorem common_hit (hh : H ∈ W) (hD : D ∈ M) (hctr : Meets W H D)
    (hs : ∀ x ∈ H, x ⊆ ZFSet.omega) (hb : Bounded M H)
    (he : {x | x ∈ E}.Finite) (hne : ∃ x, x ∈ E) (heh : E ⊆ H) (ha : A ∈ Tables M)
    (hal : ∀ x ∈ E, Along M d x A) :
    ∃ N ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, N ⊆ n →
      ∃ j ∈ ZFSet.omega, ZFSet.pair n j ∈ D ∧ j ∈ apply d n ∧ ∀ x ∈ E, j ∈ x := by
  obtain ⟨c, hc, f, hf, hp, hd⟩ := detect_slots hs hb ha
  obtain ⟨g, hg, hgf, hg'⟩ := precisions hh hD hctr ha hc hf hp
  let P (x n : ZFSet.{u}) :=
    let t := restrict d n
    t ∈ finSeqs ZFSet.omega ∧ dom t = n ∧ apply g t ⊆ apply d n ∧
      ∃ u ∈ apply A t, apply f (apply c (ZFSet.pair t u)) = ∅ ∧
        ∀ j ∈ apply g t, j ∈ x ↔ j ∈ u
  have hx (x) (hx : x ∈ E) : ∃ N ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, N ⊆ n → P x n := by
    obtain ⟨N, hN, h⟩ := hal _ hx g hg hgf
    obtain ⟨L, hL, h'⟩ := hd x (heh hx)
    refine ⟨_, union_mem_omega hN hL, fun n hn hle ↦ ?_⟩
    obtain ⟨ht, hn', hm, u, hu, he⟩ := h n hn fun _ h ↦ hle (ZFSet.mem_union.mpr (.inl h))
    refine ⟨ht, hn', hm, u, hu, ?_, he⟩
    apply (h' _ ht (hn'.symm ▸ (show L ⊆ n from
      fun _ h ↦ hle (ZFSet.mem_union.mpr (.inr h)))) u hu).resolve_right
    rintro ⟨j, hj, hjx, hn⟩
    obtain ⟨i, -, -, hw⟩ := hg' _ ht
    exact hn ((he j ((hw _ hu).1 hj)).mp hjx)
  obtain ⟨N, hN, ht⟩ := together he hx
  obtain ⟨y, hy⟩ := hne
  refine ⟨N, hN, fun n hn hle ↦ ?_⟩
  obtain ⟨h₁, h₂, h₃, -⟩ := ht n hn hle y hy
  obtain ⟨j, hj, hnj, hv⟩ := hg' _ h₁
  refine ⟨j, isOrdinal_omega.isTransitive _ (apply_mem_codomain hgf h₁) hj,
    h₂ ▸ hnj, h₃ hj, fun x he ↦ ?_⟩
  obtain ⟨-, -, -, u, hu, h0, hh⟩ := ht n hn hle x he
  exact (hh _ hj).mpr ((hv _ hu).2 h0)

variable (N : CTM.{u}) {G : Set ZFSet.{u}}

private theorem nonempty_intervals (hG : IsGeneric (laverPoset N.carrier) G)
    (hh : H ∈ W) (hD : D ∈ N.carrier) (hctr : Meets W H D) :
    ∃ L ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, L ⊆ n →
      ∃ j ∈ ZFSet.omega, ZFSet.pair n j ∈ D ∧ j ∈ apply (val G (laverRealName N.carrier)) n := by
  have hw : ZFSet.omega.{u} ∈ N.carrier := omega_mem
  have hd : Definable2 N.carrier (fun n i ↦ ∃ j ∈ i, ZFSet.pair n j ∈ D) := by zfdef
  obtain ⟨f, hf, hff, he⟩ := exists_selector_of_definable hw hw hd fun n hn ↦ by
    obtain ⟨j, hj, hd, -⟩ := hctr _ (empty_mem_finSubsetsIn hh) n hn
    exact ⟨_, ZFSet.omega_succ hj, j, ZFSet.mem_insert _ _, hd⟩
  obtain ⟨L, hL, ht⟩ := laverReal_dominates_ground N hG (mem_omegaFunsIn.mpr ⟨hf, hff⟩)
  refine ⟨L, hL, fun n hn hl ↦ ?_⟩
  obtain ⟨j, hj, hD⟩ := he _ hn
  exact ⟨j, isOrdinal_omega.isTransitive _ (apply_mem_codomain hff hn) hj, hD, ht _ hn hl hj⟩

/-- Under reflection of the bounds to the ground model one Laver step
followed by localization supplies the required intervals. -/
theorem hit_after_step (hLN : L ⊆ N.carrier) (hG : IsGeneric (laverPoset N.carrier) G)
    (hle : (N.extend _ hG).carrier ⊆ W) (hloc : Localizes L (N.extend _ hG).carrier W)
    (hh : H ∈ W) (hs : ∀ x ∈ H, x ⊆ ZFSet.omega)
    (hD : D ∈ N.carrier) (hctr : Meets W H D) (hb : Bounded N.carrier H) :
    ∃ d ∈ omegaFunsIn W, Hits W H D d := by
  obtain ⟨hc, hfi⟩ := mem_omegaFunsIn.mp (laverReal_mem_omegaFunsIn N hG)
  refine ⟨_, mem_omegaFunsIn.mpr ⟨hle hc, hfi⟩, fun E hE ↦ ?_⟩
  rcases ZFSet.eq_empty_or_nonempty E with rfl | he
  · obtain ⟨L, hL, he⟩ := nonempty_intervals N hG hh hD hctr
    refine ⟨L, hL, fun n hn hln ↦ ?_⟩
    obtain ⟨j, hj, hnj, he'⟩ := he _ hn hln
    exact ⟨j, hj, hnj, he', fun x hx ↦ (ZFSet.notMem_empty _ hx).elim⟩
  have heh := subset_of_mem_finSubsetsIn hh hE
  have hf := finite_of_mem_finSubsetsIn hh hE
  obtain ⟨C, hC, hi⟩ := isCountableIn_finSubsetsIn_omega (M := N.carrier)
  obtain ⟨A, ha, hal⟩ := common_table hf fun _ h ↦
    table N hLN hG hle hloc hC hi (trans hh (heh h))
  exact common_hit hh hD hctr hs hb hf he heh ha hal

end LaverMasks

end TopologyByExample.Forcing
