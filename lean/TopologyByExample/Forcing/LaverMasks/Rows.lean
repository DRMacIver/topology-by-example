/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverMasks.Limits
public import TopologyByExample.Forcing.PartitionForcing.Width
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Limits of finite lists

Choose one label from each nonempty list and thin out to make the
chosen labels converge. Removing them decreases the width. Induction
gives a finite set of possible limits for the original lists.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing
namespace LaverMasks

open TransitiveModel

open Hechler PartitionForcing

variable {M : Set ZFSet.{u}} [TransitiveModel M] {C S A : ZFSet.{u}}

private theorem removing {a i : ZFSet.{u}} {n : ℕ}
    (ha : size a ≤ (↑(n + 1) : ℕ∞)) (hi : ∀ j ∈ a, i ∈ a) :
    size (a \ {i}) ≤ (n : ℕ∞) := by
  rcases ZFSet.eq_empty_or_nonempty a with rfl | ⟨j, hj⟩
  · simp [size]
  unfold size at ha ⊢
  have he : {j | j ∈ a \ {i}} = {j | j ∈ a} \ {i} := by
    ext b
    simp
  rw [he]
  have h := Set.encard_sdiff_singleton_add_one (show i ∈ {j | j ∈ a} from hi j hj)
  rw [← h] at ha
  push_cast at ha
  exact (ENat.add_le_add_iff_right ENat.one_ne_top).mp ha

private theorem thin_lists (hc : C ∈ M) (n : ℕ)
    (hs : S ∈ M) (hi : IsInfiniteSubOmega S) (ha : A ∈ M)
    (hsu : ∀ k ∈ S, apply A k ⊆ ZFSet.omega)
    (hw : ∀ k ∈ S, size (apply A k) ≤ (n : ℕ∞)) :
    ∃ R ∈ M, R ⊆ S ∧ IsInfiniteSubOmega R ∧
      ∃ U ∈ finSubsetsIn M (powersetIn M ZFSet.omega),
        ∀ m ∈ ZFSet.omega, ∃ N ∈ ZFSet.omega, ∀ k ∈ R, N ⊆ k →
          ∀ i ∈ apply A k, ∃ u ∈ U, Close C i u m := by
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  have hP := powersetIn_mem hω
  induction n generalizing S A with
  | zero =>
    refine ⟨S, hs, fun _ h ↦ h, hi, _, empty_mem_finSubsetsIn hP,
      fun _ _ ↦ ⟨_, ZFSet.omega_zero, fun k hk _ i hi ↦ ?_⟩⟩
    have he := hw _ hk
    simp only [size, Nat.cast_zero, nonpos_iff_eq_zero, Set.encard_eq_zero] at he
    exact (Set.notMem_empty i (he ▸ (show i ∈ {i | i ∈ apply A k} from hi))).elim
  | succ n ih =>
    let P (k i : ZFSet.{u}) := ∀ j ∈ apply A k, i ∈ apply A k
    have hd : Definable2 M P := by unfold P; zfdef
    obtain ⟨f, hf, -, hp⟩ := exists_selector_of_definable hs hω hd fun k hk ↦ by
      rcases ZFSet.eq_empty_or_nonempty (apply A k) with h | ⟨i, hi⟩
      · exact ⟨_, ZFSet.omega_zero, fun j hj ↦ (ZFSet.notMem_empty j (h ▸ hj)).elim⟩
      exact ⟨i, hsu k hk hi, fun _ _ ↦ hi⟩
    obtain ⟨R, hR, hrs, hir, u, hu, ht⟩ := convergent hc hs hi hf
    have hd' : Definable2 M (fun k B ↦ B = apply A k \ {apply f k}) := by
      have hd : Definable2 M (fun k B ↦ ∀ i ∈ M, i ∈ B ↔ i ∈ apply A k ∧ i ≠ apply f k) := by
        zfdef
      refine hd.of_iff fun ρ hρ ↦ ⟨fun h ↦ ZFSet.ext fun i ↦ ?_, ?_⟩
      · rw [ZFSet.mem_sdiff, ZFSet.mem_singleton]
        exact ⟨fun hi ↦ (h i (trans (hρ 1) hi)).mp hi, fun hi ↦
          (h i (trans (apply_mem ha (hρ 0)) hi.1)).mpr hi⟩
      intro h i _
      rw [h, ZFSet.mem_sdiff, ZFSet.mem_singleton]
    obtain ⟨B, hB, -, he⟩ := exists_selector_of_definable hR hP hd' fun k hk ↦ by
      have hb : apply A k \ {apply f k} ∈ M := by
        have := trans hR hk
        exact sdiff_mem (apply_mem ha this) (singleton_mem (apply_mem hf this))
      exact ⟨_, (mem_powersetIn hω).mpr ⟨hb, fun _ h ↦
        hsu _ (hrs hk) (ZFSet.mem_sdiff.mp h).1⟩, rfl⟩
    obtain ⟨Q, hQ, hqr, hq, U, hU, he'⟩ := ih hR hir hB (fun k hk ↦ by
      rw [he k hk]
      exact fun _ h ↦ hsu _ (hrs hk) (ZFSet.mem_sdiff.mp h).1) (fun k hk ↦ by
      rw [he k hk]
      exact removing (hw k (hrs hk)) (hp k (hrs hk)))
    refine ⟨Q, hQ, fun _ h ↦ hrs (hqr h), hq, _, insert_mem_finSubsetsIn hP hu hU,
      fun m hm ↦ ?_⟩
    obtain ⟨N, hN, h₁⟩ := ht _ hm
    obtain ⟨L, hL, h₂⟩ := he' _ hm
    refine ⟨_, union_mem_omega hN hL, fun k hk hle i hi ↦ ?_⟩
    by_cases h : i = apply f k
    · exact ⟨u, ZFSet.mem_insert _ _, h.symm ▸ h₁ k (hqr hk) (fun _ hx ↦
        hle (ZFSet.mem_union.mpr (.inl hx)))⟩
    have hb : i ∈ apply B k := by
      rw [he k (hqr hk)]
      exact ZFSet.mem_sdiff.mpr ⟨hi, fun hh ↦ h (ZFSet.mem_singleton.mp hh)⟩
    obtain ⟨v, hv, hv'⟩ := h₂ k hk (fun _ hx ↦ hle (ZFSet.mem_union.mpr (.inr hx))) _ hb
    exact ⟨v, ZFSet.mem_insert_of_mem _ hv, hv'⟩

/-- Thin out the successors to a convergent sequence of lists of codes. -/
theorem convergent_lists (hc : C ∈ M) (hs : S ∈ M) (hi : IsInfiniteSubOmega S)
    (ha : A ∈ M) (haf : ZFSet.IsFunc S (powersetIn M ZFSet.omega) A)
    {b : ZFSet.{u}} (hb : b ∈ ZFSet.omega) (hw : ∀ k ∈ S, HasInjectionIn M (apply A k) b) :
    ∃ R ∈ M, R ⊆ S ∧ IsInfiniteSubOmega R ∧
      ∃ U ∈ finSubsetsIn M (powersetIn M ZFSet.omega),
        ∀ m ∈ ZFSet.omega, ∃ N ∈ ZFSet.omega, ∀ k ∈ R, N ⊆ k →
          ∀ i ∈ apply A k, ∃ u ∈ U, Close C i u m := by
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hb
  exact thin_lists hc n hs hi ha (fun _ hk ↦
    ((mem_powersetIn omega_mem).mp (apply_mem_codomain haf hk)).2)
    fun k hk ↦ (size_le_of_injection (hw k hk)).trans (size_zfNat _).le

end LaverMasks

end TopologyByExample.Forcing
