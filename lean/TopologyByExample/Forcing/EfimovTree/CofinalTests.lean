/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.EfimovTree.Tests
import TopologyByExample.Forcing.SouslinExtension.Basic

/-!
# Unbounded finite tests at a stationary index

Close an index `u` under the operation of finding a test above a prescribed ordinal.
Then we can avoid all predecessors with low numbers at `u` by a test lying below `u`.
All points of this test have high level at `u`, regardless of the branch.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CccPrecaliber IndependentSplitting

variable {N T : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel T]
  {𝒦 A I : ZFSet.{u}}

/-- Some index of any stationary set has tests below it above every given finite set. -/
theorem Sorted.IsUnbounded.exists_index (h : Sorted.IsUnbounded N 𝒦)
    (h1 : aleph1In T = aleph1In N) (hK : 𝒦 ∈ T) (hs : IsStationaryIn T A) :
    ∃ u ∈ A, ∀ J : Set ZFSet.{u}, J.Finite → (∀ q ∈ J, q ∈ u) →
      ∃ L ∈ 𝒦, L ⊆ u ∧ ∀ q ∈ L, ∀ x ∈ J, q ∉ insert x x := by
  obtain ⟨C, hC, hCc, hCm⟩ := exists_club_closed (M := T)
    (R := fun γ β ↦ ∃ L ∈ 𝒦, (∀ q ∈ L, q ∈ β) ∧ ∀ q ∈ L, q ∉ γ) (by tvdef) fun γ hγ ↦ by
      obtain ⟨L, hL, hLγ⟩ := h.exists_above γ (h1 ▸ hγ)
      have hf := h.subset hL
      obtain ⟨β, hβ, hb⟩ := exists_aleph1In_above_finite (M := N)
        (finite_of_mem_finSubsetsIn aleph1In_mem hf)
        fun _ hq ↦ subset_of_mem_finSubsetsIn aleph1In_mem hf hq
      exact ⟨β, h1.symm ▸ hβ, L, hL, hb, hLγ⟩
  obtain ⟨u, hu, huC⟩ := hs.2 C hC hCc
  have ho := isOrdinal_aleph1In.mem (hs.1 hu)
  obtain ⟨h₀, hlim⟩ := hCm u huC
  refine ⟨u, hu, fun J hJ hJu ↦ ?_⟩
  obtain ⟨γ, hγ, hb⟩ := exists_bound_finite ho h₀
    (fun x hx ↦ let ⟨β, hβ, hxβ, _⟩ := hlim x hx; ⟨β, hβ, hxβ⟩) hJ hJu
  obtain ⟨β, hβ, -, β', hβ', L, hL, hLb, hLγ⟩ := hlim γ hγ
  refine ⟨L, hL, fun q hq ↦ ho.isTransitive _ (ho.isTransitive _ hβ hβ') (hLb q hq),
    fun q hq x hx hqx ↦ hLγ q hq ?_⟩
  rcases ZFSet.mem_insert_iff.mp hqx with rfl | hqx
  exacts [hb _ hx, (ho.mem hγ).isTransitive _ (hb _ hx) hqx]

namespace EfimovTree

/-- In a test beyond the low-numbered predecessors every place has high level. -/
theorem IsNumbering.exists_high (hI : IsNumbering (aleph1In N) I)
    (h : Sorted.IsUnbounded N 𝒦) (h1 : aleph1In T = aleph1In N)
    (hK : 𝒦 ∈ T) (hs : IsStationaryIn T A) :
    ∃ u ∈ A, ∀ C s, ∀ k ∈ ZFSet.omega.{u}, ∃ L ∈ 𝒦, L ⊆ u ∧ ∀ q ∈ L,
      ∃ n ∈ ZFSet.omega.{u}, k ∈ n ∧ LevelAt I C s u q n := by
  obtain ⟨u, hu, htests⟩ := h.exists_index h1 hK hs
  have huO : u ∈ aleph1In N := h1 ▸ hs.1 hu
  refine ⟨u, hu, fun C s k hk ↦ ?_⟩
  obtain ⟨L, hL, hLu, havoid⟩ := htests _ (hI.finite_le huO hk) (fun _ h ↦ h.1)
  refine ⟨L, hL, hLu, fun q hq ↦ ?_⟩
  obtain ⟨n, hn, hl⟩ := hI.exists_levelAt (C := C) (s := s) huO (hLu hq)
  refine ⟨n, hn, ?_, hl⟩
  obtain ⟨x, hx, ht, hsep, -⟩ := hl
  refine ((isOrdinal_omega.mem hk).mem_trichotomous (isOrdinal_omega.mem hn)).resolve_right
    fun h ↦ havoid q hq x ⟨hx, n, ZFSet.mem_insert_iff.mpr (h.imp_left Eq.symm), ht⟩
      (ZFSet.mem_insert_iff.mpr (hsep.imp Eq.symm And.left))

end EfimovTree

end TopologyByExample.Forcing
