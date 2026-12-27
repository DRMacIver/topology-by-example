/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.QObstacles
public import TopologyByExample.Forcing.CreatureQSet.Thin
import Mathlib.Order.Filter.Finite

/-!
# Reducing positivity to a countable family of requests

Close a countable ordinal under the bounds on the exceptional indices.
For any finite prescription, its part inside the ordinal is one of the
requests. At sufficiently high levels the corresponding chosen piece
can be thinned to meet the rest of the prescription.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Capture

open TransitiveModel

open Trace CreatureQSet CreatureQSet.Params PartitionForcing
open Filter (atTop)

namespace Coding

variable {M V : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V]
  {S X B Y a δ z q i j l d e O : ZFSet.{u}} {D : Params M}
  {R T U : ZFSet.{u} → Prop}

variable {w H p α ξ : ZFSet.{u}}

/-- The bound on the exceptional indices can be recognized in the model. -/
theorem safe_def (hmv : M ⊆ V) (D : Params M) (hs : S ∈ V) (hy : Y ∈ V) (he : e ∈ V)
    (hH : H ∈ V) : Definable2 V (Safe V D S Y e H) := by
  have h1 := hmv (aleph1In_mem (M := M))
  have hω := omega_mem (M := V)
  have ho := b3FinSubsetsIn_mem hω
  have hp := pool_mem (V := V)
  have hE := hmv D.E_mem
  unfold Safe Chosen first OptionAt row
  zfdef [accept_def hmv D hy]

/-- A countable ordinal closed under bounds for all its finite subsets. -/
structure Closed (V : Set ZFSet.{u}) [TransitiveModel V] (D : Params M)
    (S Y e H δ : ZFSet.{u}) : Prop where
  /-- This ordinal is countable. -/
  count : δ ∈ aleph1In M
  /-- It contains suitable bounds. -/
  safe : ∀ a, Small δ a → ∃ ξ ∈ δ, Safe V D S Y e H a ξ

/-- One countable ordinal works for every parameter of the test. -/
theorem exists_closed (hmv : M ⊆ V) (F : Frame V S X B) (hs : Stored V S B)
    (hl : Localizes M V S B) (hv : D.Valid V) (hy : Y ∈ V) (he : e ∈ V)
    (hi : IsInjection (pool V) ZFSet.omega e) (hH : H ∈ B) :
    ∃ δ, Closed V D S Y e H δ := by
  have h1 := hmv (aleph1In_mem (M := M))
  have hA := b3FinSubsetsIn_mem h1
  have hΞ := pairSep_mem (safe_def hmv D hs.domain hy he (trans hs.tests hH)) hA h1
  have h0 : ∅ ∈ aleph1In V :=
    isOrdinal_aleph1In.isTransitive _ omega_mem_aleph1In (zfNat_mem_omega 0)
  obtain ⟨δ, hδ, -, h⟩ := exists_height hA hΞ h0 (by
    intro a ha
    obtain ⟨ξ, hξ, hh⟩ := safe_bound hmv F hs hl hv hy he hi hH (trans hA ha)
    exact ⟨ξ, hv.aleph1.symm ▸ hξ, pair_mem_pairSep.mpr ⟨ha, hξ, hh⟩⟩)
  rw [hv.aleph1] at hδ
  refine ⟨δ, hδ, fun a ha ↦ ?_⟩
  obtain ⟨ξ, hξ, hh⟩ := h a ((fin_iff h1).mpr ⟨ha.1, fun _ hx ↦
    isOrdinal_aleph1In.isTransitive _ hδ (ha.2 hx)⟩) ha.1 ha.2
  exact ⟨ξ, hξ, (pair_mem_pairSep.mp hh).2.2⟩

/-- The choices for a finite prescription restricted to the countable ordinal
are eventually compatible with all members of the prescription separately. -/
theorem Closed.late (hc : Closed V D S Y e H δ) (ha : Small (aleph1In M) a) (hz : z ∈ S) :
    ∀ᶠ j in atTop, ∀ q O, Chosen V D Y e H (a ∩ δ) z q (ZFSet.pair (zfNat j) O) →
      ∀ α ∈ a, ∃ d ∈ nums O, D.Right Y α j d := by
  classical
  have hh : Small δ (a ∩ δ) := ⟨ha.1.subset fun _ h ↦ (ZFSet.mem_inter.mp h).1,
    fun _ h ↦ (ZFSet.mem_inter.mp h).2⟩
  obtain ⟨ξ, hξ, hs⟩ := hc.safe _ hh
  have hα (α) (ha' : α ∈ a) : ∀ᶠ j in atTop, ∀ q O,
      Chosen V D Y e H (a ∩ δ) z q (ZFSet.pair (zfNat j) O) →
        ∃ d ∈ nums O, D.Right Y α j d := by
    by_cases hd : α ∈ δ
    · refine .of_forall fun j q O hw ↦ ?_
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hw.1.1
      obtain ⟨-, -, hg, hr⟩ := piece_iff.mp hw.piece.2.2
      obtain ⟨d, h⟩ := hg.nonempty
      exact ⟨d, h, hr d h _ (ZFSet.mem_inter.mpr ⟨ha', hd⟩)⟩
    have hα := ha.2 ha'
    have hξα : ξ ⊆ α := by
      have hξδ := (isOrdinal_aleph1In.mem hc.count).isTransitive _ hξ
      rcases (isOrdinal_aleph1In.mem hα).mem_trichotomous (isOrdinal_aleph1In.mem hc.count)
        with h | h | h
      · exact (hd h).elim
      · exact h.symm ▸ hξδ
      · exact fun _ hx ↦ (isOrdinal_aleph1In.mem hα).isTransitive _ h (hξδ hx)
    obtain ⟨k, hk, h⟩ := hs α hα hξα z hz
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    filter_upwards [Filter.eventually_ge_atTop k] with j hj
    intro q O hw
    obtain ⟨d, hd, hr⟩ := h _ (zfNat_mem_omega j) (zfNat_subset_iff.mpr hj)
      q hw.1.1 O hw.piece.2.1 hw
    obtain ⟨d, rfl⟩ := mem_omega_iff.mp (((fin_iff omega_mem).mp hw.piece.2.1).2 hd)
    exact ⟨d, hd, hr⟩
  obtain ⟨b, hb⟩ := ha.1.exists_finset_coe
  have hba {α : ZFSet.{u}} : α ∈ b ↔ α ∈ a := by rw [← Finset.mem_coe, hb]; rfl
  have ht := (Filter.eventually_all_finset b (l := atTop) (p := fun α j ↦ ∀ q O,
    Chosen V D Y e H (a ∩ δ) z q (ZFSet.pair (zfNat j) O) →
      ∃ d ∈ nums O, D.Right Y α j d)).mpr fun α h ↦ hα α (hba.mp h)
  exact ht.mono fun j hj q O hw α ha ↦ hj α (hba.mpr ha) q O hw

/-- Any set containing sufficiently late samples for each prescription from
the countable ordinal is large. The threshold may depend on the prescription. -/
theorem Closed.large (hc : Closed V D S Y e H δ) (hz : z ∈ S)
    (ht : ∀ a, Small δ a → ∀ᶠ n in atTop, ∃ j O,
      Chosen V D Y e H a z (zfNat n) (ZFSet.pair (zfNat j) O) ∧
        ∀ d ∈ nums O, R (letter j d)) : Large D Y R := by
  intro a ha m k
  have hh : Small δ (a ∩ δ) := ⟨ha.1.subset fun _ h ↦ (ZFSet.mem_inter.mp h).1,
    fun _ h ↦ (ZFSet.mem_inter.mp h).2⟩
  obtain ⟨r, hr⟩ := Filter.eventually_atTop.mp ((hc.late ha hz).and (prescribe D Y ha))
  obtain ⟨n, ⟨j, O, hw, ht⟩, hn⟩ :=
    ((ht _ hh).and (Filter.eventually_ge_atTop (max (max r k) (m + 2)))).exists
  obtain ⟨hj, -, hg, -⟩ := piece_iff.mp hw.piece.2.2
  obtain ⟨h₁, h₂⟩ := hr j (by omega)
  obtain ⟨A, hs, hb, hr⟩ := h₂ m _ (hg.mono (by omega)) (h₁ _ _ hw)
  exact ⟨j, by omega, A, hb, fun d hd ↦ ⟨ht d (hs hd), hr d hd⟩⟩

/-- There is a chosen piece whenever the extra test can be met on a large piece. -/
theorem exists_choice (hi : IsInjection (pool V) ZFSet.omega e) {k n : ℕ}
    {A : Set ℕ} (hn : n ≤ k) (hg : D.BigAt k n A)
    (hr : ∀ d ∈ A, ∀ α ∈ a, D.Right Y α k d)
    (ht : ∀ O ∈ b3FinSubsetsIn V ZFSet.omega, nums O = A →
      row H z (ZFSet.pair (zfNat n) (ZFSet.pair (zfNat k) O))) :
    ∃ j O, Chosen V D Y e H a z (zfNat n) (ZFSet.pair (zfNat j) O) := by
  obtain ⟨O, ho, hs, rfl⟩ := encode V hg
  have ha : Accept V D Y a (zfNat n) (ZFSet.pair (zfNat k) O) :=
    ⟨zfNat_mem_omega _, ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega k, ho⟩,
      _, zfNat_mem_omega k, O, ho, rfl, piece_iff.mpr ⟨hn, hs, hg, hr⟩⟩
  obtain ⟨w, hw⟩ := choose hi ha (ht _ ho rfl)
  obtain ⟨j, hj, O, -, rfl⟩ := ZFSet.mem_prod.mp hw.1.2.1
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
  exact ⟨j, O, hw⟩

end Coding

end TopologyByExample.Forcing.Capture
