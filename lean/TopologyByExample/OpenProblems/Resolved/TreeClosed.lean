/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TreePoset
public import TopologyByExample.Forcing.Boolean.Label.Choice
public import TopologyByExample.Forcing.Preservation.Closed
import TopologyByExample.Forcing.Cardinals.Unions
import TopologyByExample.Forcing.NoNewReals.Chain

/-!
# Limits of sequences of approximations

The union of a descending sequence of countable approximations to a tree of subsets of `ω₁` is an
approximation which extends all of them, and it has no new indices. Hence the poset is countably
closed.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

universe u

namespace TopologyByExample.OpenProblems.Resolved.LuzinTree

open Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ : ZFSet.{u}}

/-- The union of a countable set of countable ordinals is a countable ordinal. -/
theorem sUnion_mem_aleph1In {S : ZFSet.{u}} (hS : S ∈ M) (hs : S ⊆ aleph1In M)
    (hc : IsCountableIn M S) : ZFSet.sUnion S ∈ aleph1In M := by
  have h1 := aleph1In_mem (M := M)
  have hu := TransitiveModel.sUnion_mem hS
  have ho : ZFSet.IsOrdinal (ZFSet.sUnion S) :=
    isOrdinal_sUnion fun α hα ↦ isOrdinal_aleph1In.mem (hs hα)
  have huc : IsCountableIn M (ZFSet.sUnion S) :=
    isCountableIn_sUnion_of_isCountableIn hS hc fun α hα ↦ isCountableIn_of_mem_aleph1In (hs hα)
  rcases ZFSet.IsOrdinal.mem_trichotomous ho (isOrdinal_aleph1In (M := M)) with h | h | h
  · exact h
  · exact (not_isCountableIn_aleph1In (h ▸ huc)).elim
  · exact (not_isCountableIn_aleph1In (isCountableIn_of_subset h1 hu
      (fun _ hz ↦ ho.isTransitive.mem_trans hz h) huc)).elim

/-- A descending sequence of conditions has a lower bound without new indices. -/
theorem exists_limit (hκ : κ ∈ M) (h0 : ∅ ∈ κ) {f : ZFSet.{u}} (hf : f ∈ M)
    (hF : ZFSet.IsFunc ZFSet.omega (treePoset M κ hκ h0).P f)
    (hd : ∀ k : ℕ, (treePoset M κ hκ h0).Le (apply f (zfNat (k + 1))) (apply f (zfNat k))) :
    ∃ A δ s, IsCond M κ A δ s ∧ (∀ k : ℕ, (treePoset M κ hκ h0).Le (tr A δ s) (apply f (zfNat k))) ∧
      ∀ a ∈ A, ∃ k : ℕ, ∃ A' δ' s', apply f (zfNat k) = tr A' δ' s' ∧ a ∈ A' := by
  have hw : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  choose A δ s he hc using fun k : ℕ ↦
    exists_of_mem_P hκ h0 (apply_mem_codomain hF (zfNat_mem_omega k))
  have hp (k : ℕ) (z : ZFSet.{u}) : ZFSet.pair (zfNat k) z ∈ f ↔ z = tr (A k) (δ k) (s k) := by
    rw [← he k]
    refine ⟨fun h ↦ (apply_eq_of_mem (isFunction_of_isFunc hF) h).symm, fun h ↦ h ▸
      pair_apply_mem (isFunction_of_isFunc hF) ((dom_eq_of_isFunc hF).symm ▸ zfNat_mem_omega k)⟩
  have hle (m n : ℕ) (hmn : m ≤ n) : Ext (A n) (δ n) (s n) (A m) (δ m) (s m) := by
    induction n, hmn using Nat.le_induction with
    | base => exact .refl _ _ _
    | succ n _ ih =>
      have h := hd n
      rw [he, he] at h
      exact ((le_iff hκ h0).mp h).2.2.trans ih
  obtain ⟨B₁, hB₁, hB₁c, hB₁m⟩ := NoNewReals.exists_countable_image (V := M) (A := ZFSet.omega)
    (P := fun n y ↦ ∃ d ∈ M, ∃ t ∈ M, ZFSet.pair n (tr y d t) ∈ f) (by unfold tr; zfdef) hw
    isCountableIn_omega fun n hn ↦ by
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
      refine ⟨A k, ⟨(hc k).mem hκ, δ k, (hc k).height_mem, s k, (hc k).2.2.2.1, (hp k _).mpr rfl⟩,
        fun y ⟨_, d, _, t, _, h⟩ ↦ (tr_inj.mp ((hp k _).mp h)).1⟩
  obtain ⟨B₂, hB₂, hB₂c, hB₂m⟩ := NoNewReals.exists_countable_image (V := M) (A := ZFSet.omega)
    (P := fun n y ↦ ∃ d ∈ M, ∃ t ∈ M, ZFSet.pair n (tr d y t) ∈ f) (by unfold tr; zfdef) hw
    isCountableIn_omega fun n hn ↦ by
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
      refine ⟨δ k, ⟨(hc k).height_mem, A k, (hc k).mem hκ, s k, (hc k).2.2.2.1, (hp k _).mpr rfl⟩,
        fun y ⟨_, d, _, t, _, h⟩ ↦ (tr_inj.mp ((hp k _).mp h)).2.1⟩
  obtain ⟨B₃, hB₃, -, hB₃m⟩ := NoNewReals.exists_countable_image (V := M) (A := ZFSet.omega)
    (P := fun n y ↦ ∃ d ∈ M, ∃ t ∈ M, ZFSet.pair n (tr d t y) ∈ f) (by unfold tr; zfdef) hw
    isCountableIn_omega fun n hn ↦ by
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
      refine ⟨s k, ⟨(hc k).2.2.2.1, A k, (hc k).mem hκ, δ k, (hc k).height_mem, (hp k _).mpr rfl⟩,
        fun y ⟨_, d, _, t, _, h⟩ ↦ (tr_inj.mp ((hp k _).mp h)).2.2⟩
  have hA (y) : y ∈ B₁ ↔ ∃ k, y = A k := by
    rw [hB₁m]
    constructor
    · rintro ⟨-, n, hn, d, -, t, -, h⟩
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
      exact ⟨k, (tr_inj.mp ((hp k _).mp h)).1⟩
    · rintro ⟨k, rfl⟩
      exact ⟨(hc k).mem hκ, _, zfNat_mem_omega k, δ k, (hc k).height_mem, s k, (hc k).2.2.2.1,
        (hp k _).mpr rfl⟩
  have hδ (y) : y ∈ B₂ ↔ ∃ k, y = δ k := by
    rw [hB₂m]
    constructor
    · rintro ⟨-, n, hn, d, -, t, -, h⟩
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
      exact ⟨k, (tr_inj.mp ((hp k _).mp h)).2.1⟩
    · rintro ⟨k, rfl⟩
      exact ⟨(hc k).height_mem, _, zfNat_mem_omega k, A k, (hc k).mem hκ, s k, (hc k).2.2.2.1,
        (hp k _).mpr rfl⟩
  have hs (y) : y ∈ B₃ ↔ ∃ k, y = s k := by
    rw [hB₃m]
    constructor
    · rintro ⟨-, n, hn, d, -, t, -, h⟩
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
      exact ⟨k, (tr_inj.mp ((hp k _).mp h)).2.2⟩
    · rintro ⟨k, rfl⟩
      exact ⟨(hc k).2.2.2.1, _, zfNat_mem_omega k, A k, (hc k).mem hκ, δ k, (hc k).height_mem,
        (hp k _).mpr rfl⟩
  have mA (a) : a ∈ ZFSet.sUnion B₁ ↔ ∃ k, a ∈ A k := by
    simp only [ZFSet.mem_sUnion, hA]
    exact ⟨fun ⟨_, ⟨k, h⟩, h'⟩ ↦ ⟨k, h ▸ h'⟩, fun ⟨k, h⟩ ↦ ⟨_, ⟨k, rfl⟩, h⟩⟩
  have mδ (a) : a ∈ ZFSet.sUnion B₂ ↔ ∃ k, a ∈ δ k := by
    simp only [ZFSet.mem_sUnion, hδ]
    exact ⟨fun ⟨_, ⟨k, h⟩, h'⟩ ↦ ⟨k, h ▸ h'⟩, fun ⟨k, h⟩ ↦ ⟨_, ⟨k, rfl⟩, h⟩⟩
  have ms (a) : a ∈ ZFSet.sUnion B₃ ↔ ∃ k, a ∈ s k := by
    simp only [ZFSet.mem_sUnion, hs]
    exact ⟨fun ⟨_, ⟨k, h⟩, h'⟩ ↦ ⟨k, h ▸ h'⟩, fun ⟨k, h⟩ ↦ ⟨_, ⟨k, rfl⟩, h⟩⟩
  have hrow (n : ℕ) (a) (ha : a ∈ A n) (ξ) (hξ : ξ ∈ δ n) :
      ZFSet.pair a ξ ∈ ZFSet.sUnion B₃ ↔ ZFSet.pair a ξ ∈ s n := by
    rw [ms]
    refine ⟨fun ⟨m, hm⟩ ↦ ?_, fun h ↦ ⟨n, h⟩⟩
    obtain ⟨ha', hξ'⟩ := (hc m).pair_mem hm
    exact ((hle n _ (le_max_left n m)).2.2.1 a ha ξ hξ).mp
      (((hle m _ (le_max_right n m)).2.2.1 a ha' ξ hξ').mpr hm)
  have hcond : IsCond M κ (ZFSet.sUnion B₁) (ZFSet.sUnion B₂) (ZFSet.sUnion B₃) := by
    refine ⟨(mem_cntSubsetsIn hκ).mpr ⟨TransitiveModel.sUnion_mem hB₁, fun a ha ↦ ?_,
      isCountableIn_sUnion_of_isCountableIn hB₁ hB₁c fun y hy ↦ ?_⟩, (mA _).mpr ⟨0, (hc 0).2.1⟩,
      sUnion_mem_aleph1In hB₂ (fun y hy ↦ ?_) hB₂c, TransitiveModel.sUnion_mem hB₃,
      fun z hz ↦ ?_⟩
    · obtain ⟨k, hk⟩ := (mA a).mp ha
      exact (hc k).sub hκ hk
    · obtain ⟨k, rfl⟩ := (hA y).mp hy
      exact (hc k).countable hκ
    · obtain ⟨k, rfl⟩ := (hδ y).mp hy
      exact (hc k).2.2.1
    · obtain ⟨k, hk⟩ := (ms z).mp hz
      obtain ⟨a, ha, ξ, hξ, rfl⟩ := (hc k).2.2.2.2 z hk
      exact ⟨a, (mA a).mpr ⟨k, ha⟩, ξ, (mδ ξ).mpr ⟨k, hξ⟩, rfl⟩
  refine ⟨_, _, _, hcond, fun n ↦ ?_, fun a ha ↦ ?_⟩
  · rw [he n]
    refine (le_iff hκ h0).mpr ⟨hcond, hc n, fun a ha ↦ (mA a).mpr ⟨n, ha⟩,
      fun a ha ↦ (mδ a).mpr ⟨n, ha⟩, hrow n, fun b hb ↦ ?_⟩
    obtain ⟨m, hm⟩ := (mA b).mp hb
    have hn := hle n _ (le_max_left n m)
    obtain ⟨a, ha, h⟩ := hn.2.2.2 b ((hle m _ (le_max_right n m)).1 hm)
    refine ⟨a, ha, fun ξ hξ ↦ ?_⟩
    rw [hrow _ a (hn.1 ha) ξ (hn.2.1 hξ),
      hrow _ b ((hle m _ (le_max_right n m)).1 hm) ξ (hn.2.1 hξ)]
    exact h ξ hξ
  · obtain ⟨k, hk⟩ := (mA a).mp ha
    exact ⟨k, _, _, _, he k, hk⟩

/-- The poset of approximations is countably closed. -/
theorem isCountablyClosedIn_treePoset (hκ : κ ∈ M) (h0 : ∅ ∈ κ) :
    IsCountablyClosedIn M (treePoset M κ hκ h0) := by
  rw [isCountablyClosedIn_iff_isSigmaClosed]
  intro f hf hF hd
  obtain ⟨A, δ, s, hc, hle, -⟩ := exists_limit hκ h0 hf hF hd
  exact ⟨_, (mem_P hκ h0).mpr hc, hle⟩

end TopologyByExample.OpenProblems.Resolved.LuzinTree
