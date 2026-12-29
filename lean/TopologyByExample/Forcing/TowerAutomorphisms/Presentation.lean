/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FormulaMeta.Lib
public import TopologyByExample.Forcing.MixedIteration.Order
public import TopologyByExample.Forcing.TowerAutomorphisms.Meaning
public import TopologyByExample.Forcing.TowerAutomorphisms.Order
import TopologyByExample.Forcing.FormulaMeta.Parameters
import TopologyByExample.Forcing.QSetIteration.Truth

/-!
# Scheduling orders for a tower of permutations

The order of the tower forcing at each stage is defined by one formula from the generic filter, so
it suffices to specify the eligible earlier stages. If the permutation of a stage keeps some
promises in a generic extension, then a condition in the generic filter forces this.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tower.Presentation

open TransitiveModel FSFrame

variable {D : Presentation.{u}} {N : CTM.{u}}

/-- Parameters needed to read the tower orders in a generic extension. -/
structure Valid (D : Presentation.{u}) (N : CTM.{u}) : Prop where
  S_mem : D.S ∈ N.carrier
  E_mem : D.E ∈ N.carrier
  X_mem : D.X ∈ N.carrier
  sub : ∀ β a x, ZFSet.pair β (ZFSet.pair a x) ∈ D.E → x ∈ ZFSet.sUnion D.X
  promise : ∀ β ∈ aleph2In N.carrier, ∀ a ∈ aleph1In N.carrier, ∀ x ∈ D.pr β a,
    ∃ ζ ν, x = ZFSet.pair ζ ν
  normal_set : ∀ _ : Book N, ∃ Q ∈ N.carrier,
    ∀ p ∈ fsDomain N.carrier (aleph2In N.carrier), p ∈ Q ↔ D.normal p

private theorem holds {B : Book N} (ok : D.Valid N) {α Q G : ZFSet.{u}} (hα : B.Index α)
    {K : Set ZFSet.{u}} (hK : IsGeneric (B.poset hα) K)
    (hQ : ∀ p ∈ fsDomain N.carrier (aleph2In N.carrier), p ∈ Q ↔ D.normal p)
    (hG : ∀ x, x ∈ G ↔ x ∈ K) : Holds (N.extend _ hK).carrier D K G Q := by
  have hs : N.carrier ⊆ (N.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hd {p : ZFSet.{u}} (hp : p ∈ K) : p ∈ fsDomain N.carrier α := hK.subset hp
  exact ⟨hG, fun p hp ↦ (cond_spec hα (hd hp)).1,
    fun p hp ↦ hs ((mem_fsDomain (B.index_mem hα)).mp (hd hp)).1,
    fun p hp ↦ hQ p (Book.domain_mono B.index_top hα (B.index_subset hα) (hd hp)),
    hs ok.X_mem, ok.sub⟩

/-- Use the tower order at stage `β` with `I c β` as the set of earlier tower stages. -/
theorem Valid.followable (ok : D.Valid N) {c : ZFSet.{u}} (hc : c ∈ N.carrier)
    (I : ZFSet.{u} → ZFSet.{u} → ZFSet.{u})
    (hi : CaptureFormula.Term fun _ _ ρ ↦ I (ρ 0) (ρ 1)) :
    Book.Rule.Followable (M := N) fun B _ F β hβ ↦
      ∀ K, IsGeneric (B.poset (B.index_lt hβ)) K →
        ∀ a ∈ aleph1In N.carrier, ∀ b ∈ aleph1In N.carrier,
          ZFSet.pair a b ∈ B.listed (B.index_lt hβ) F K ↔ D.Rel K (I c β) β a b := by
  obtain ⟨raw, hr, hrf⟩ := Book.exists_list N
  obtain ⟨Q, hQ, hq⟩ := ok.normal_set ⟨raw, hr, hrf⟩
  have hp := pair_mem hQ (pair_mem ok.S_mem (pair_mem ok.E_mem hc))
  refine (Book.followable_order hp (fun V _ p β G _ ↦
    RelF V G (pairFst p) (pairFst (pairSnd p)) (pairFst (pairSnd (pairSnd p)))
      ZFSet.omega (I (pairSnd (pairSnd (pairSnd p))) β) β) ?_).congr fun B _ _ F _ β hβ ↦ ?_
  · have h := FormulaMeta.pureFormula_toUniform relF_def.{u}
    unfold pairFst pairSnd
    uform_auto [h, hi]
  simp only [pairFst_pair, pairSnd_pair]
  refine forall₂_congr fun G hg ↦ forall₂_congr fun i hi ↦ forall₂_congr fun j hj ↦ ?_
  exact iff_congr Iff.rfl <| relF_iff (holds ok (B.index_lt hβ) hg hq fun _ ↦
    mem_genericSet hg.subset) (ok.promise β hβ i hi) (ok.promise β hβ j hj)

/-- If the permutation of a stage keeps some promises, a condition in the filter forces this. -/
theorem Valid.exists_forces_keeps {B : Book N} (ok : D.Valid N) {α β L : ZFSet.{u}}
    (hα : B.Index α) {K : Set ZFSet.{u}} (hK : IsGeneric (B.poset hα) K) (hβ : β ∈ N.carrier)
    (hL : L ∈ N.carrier) {k : ℕ} (h : Keeps D K β L k) :
    ∃ u ∈ K, ∀ K', IsGeneric (B.poset hα) K' → u ∈ K' → Keeps D K' β L k := by
  obtain ⟨Q, hQ, hQn⟩ := ok.normal_set B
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

end TopologyByExample.Forcing.Tower.Presentation
