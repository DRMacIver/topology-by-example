/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Book
public import TopologyByExample.Forcing.FilledTowers.Meaning
public import TopologyByExample.Forcing.FilledTowers.Order
import TopologyByExample.Forcing.QSetIteration.Truth

/-!
# Describing the tower forcing over an initial segment

The normal conditions form a set in the ground model. A condition of the
iteration can force a permutation to keep a given collection of promises.

This file was written by Claude (Anthropic's AI model) and extended by Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MixedTower

open TransitiveModel IndependentSplitting Tower

variable {D : Code.{u}} {N : CTM.{u}}

/-- The normal conditions form a set of the ground model. -/
theorem exists_normal_set (ok : D.Ok N.carrier) (B : Book N) :
    ∃ Q ∈ N.carrier, ∀ p ∈ fsDomain N.carrier (aleph2In N.carrier), p ∈ Q ↔ Normal D p := by
  obtain ⟨P, hP, h⟩ := definable_normal ok B.index_top 0
  refine ⟨ZFSet.sep P (fsDomain N.carrier (aleph2In N.carrier)),
    sep_mem_of_definable hP (fsDomain_mem aleph2In_mem), fun p hp ↦ ?_⟩
  rw [ZFSet.mem_sep, and_iff_right hp, h p hp]
  exact ⟨fun ⟨n, _, L, h⟩ ↦ ⟨n, L, h⟩, fun ⟨n, L, h⟩ ↦ ⟨n, n.zero_le, L, h⟩⟩

theorem holds {B : Book N} (ok : D.Ok N.carrier) {α Q G : ZFSet.{u}} (hα : B.Index α)
    {K : Set ZFSet.{u}} (hK : IsGeneric (B.poset hα) K)
    (hQ : ∀ p ∈ fsDomain N.carrier (aleph2In N.carrier), p ∈ Q ↔ Normal D p)
    (hG : ∀ x, x ∈ G ↔ x ∈ K) : Holds (N.extend _ hK).carrier D K G Q := by
  have hs : N.carrier ⊆ (N.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hd {p : ZFSet.{u}} (hp : p ∈ K) : p ∈ fsDomain N.carrier α := hK.subset hp
  exact ⟨hG, fun p hp ↦ (cond_spec hα (hd hp)).1,
    fun p hp ↦ hs ((mem_fsDomain (B.index_mem hα)).mp (hd hp)).1,
    fun p hp ↦ hQ p (Book.domain_mono B.index_top hα (B.index_subset hα) (hd hp)),
    hs ok.X_mem, ok.sub⟩

/-- If the permutation of a stage keeps some promises, a condition in the filter forces this. -/
theorem exists_forces_keeps {B : Book N} (ok : D.Ok N.carrier) {α β L : ZFSet.{u}}
    (hα : B.Index α) {K : Set ZFSet.{u}} (hK : IsGeneric (B.poset hα) K) (hβ : β ∈ N.carrier)
    (hL : L ∈ N.carrier) {k : ℕ} (h : Keeps D K β L k) :
    ∃ u ∈ K, ∀ K', IsGeneric (B.poset hα) K' → u ∈ K' → Keeps D K' β L k := by
  obtain ⟨Q, hQ, hQn⟩ := exists_normal_set ok B
  have hk : zfNat.{u} k ∈ N.carrier := trans omega_mem (zfNat_mem_omega k)
  obtain ⟨E, -, h1, h2⟩ := exists_forcing_relation N (B.poset hα) (names := [])
    (consts := [Q, D.S, ZFSet.omega, L, zfNat k]) keepsF_def (singleton_mem hβ) (by simp) (by
      simp only [List.forall_mem_cons, List.not_mem_nil, false_implies, implies_true, and_true]
      exact ⟨hQ, ok.S_mem, omega_mem, hL, hk⟩)
  have hm (K' : Set ZFSet.{u}) (hK' : IsGeneric (B.poset hα) K') :=
    keepsF_iff (β := β) (k := k)
      (holds (G := ZFSet.sep (· ∈ K') (B.poset hα).P) ok hα hK' hQn fun x ↦
        ZFSet.mem_sep.trans (and_iff_right_of_imp fun h ↦ hK'.subset h))
      (subset_genericExtension _ hK'.one_mem hL)
  have hz : β ∈ ({β} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
  obtain ⟨p, hp, hpE⟩ := (h2 K hK β hz).mp ((hm K hK).mpr h)
  exact ⟨p, hp, fun K' hK' hpK ↦ (hm K' hK').mp (((h1 p β).mp hpE).2.2 K' hK' hpK)⟩

end TopologyByExample.Forcing.MixedTower
