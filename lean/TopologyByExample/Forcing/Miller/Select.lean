/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.Graft
public import TopologyByExample.Forcing.Miller.Sequence

/-!
# Choosing grafts to meet a Miller antichain

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

variable {n T I F A B v : ZFSet.{u}}

/-- A family of attainable refinements at the selected sites can be
chosen inside the model. -/
theorem MillerSites.select (h : MillerSites n T I) (hT : IsMillerTree M T)
    (hi : I ∈ M) {Q : ZFSet.{u} → Prop} (hd : Definable1 M Q)
    (he : ∀ v ∈ I, ∃ V, (millerPoset M).Le V (millerSubtree T v) ∧ Q V) :
    ∃ F, MillerGraft M n T I F ∧ ∀ v ∈ I, Q (apply F v) := by
  let R (v V : ZFSet.{u}) := V ⊆ T ∧ (∀ x ∈ V, x ⊆ v ∨ v ⊆ x) ∧ Q V
  have hr : Definable2 M R :=
    ((PureDelta0.subset 2 0).toDefinablePred.spec hT.1).and
      ((PureDelta0.ball 1 ((PureDelta0.subset 0 1).or
        (PureDelta0.subset 1 0))).toDefinablePred.and (hd.reindex (fun _ ↦ 1)))
  have hw : ∀ v ∈ I, ∃ V ∈ millerP M, R v V := by
    intro v hv
    obtain ⟨V, hl, hq⟩ := he v hv
    have hs := (millerPoset_le_iff.mp hl).2.2
    exact ⟨V, hl.mem_left, fun _ hx ↦ (ZFSet.mem_sep.mp (hs hx)).1,
      fun _ hx ↦ (ZFSet.mem_sep.mp (hs hx)).2, hq⟩
  obtain ⟨F, hf, hfunc, hv⟩ := exists_selector_of_definable hi millerP_mem hr hw
  refine ⟨F, ⟨hT, h, hf, hfunc, fun v hm ↦ ?_⟩, fun v hm ↦ (hv v hm).2.2⟩
  exact millerPoset_le_iff.mpr ⟨mem_millerP.mp (apply_mem_codomain hfunc hm),
    hT.subtree (h.site v hm).1,
    fun x hx ↦ ZFSet.mem_sep.mpr ⟨(hv v hm).1 hx, (hv v hm).2.1 x hx⟩⟩

/-- A compatible antichain member at a site is accepted if it is in B.
A refinement into it rules out every other member. -/
def MillerAccept (M : Set ZFSet.{u}) [TransitiveModel M] (A B V : ZFSet.{u}) : Prop :=
  ∀ a ∈ A, (millerPoset M).Compat V a → (millerPoset M).Le V a ∧ a ∈ B

theorem definable_millerAccept (hA : A ∈ M) (hB : B ∈ M) :
    Definable1 M (MillerAccept M A B) :=
  DefinablePred.ball_const trans hA (((millerPoset M).delta0_compat 1 0).toDefinable.imp
    (((millerPoset M).delta0_le 1 0).toDefinable.and (DefinablePred.mem_const hB 0)))

theorem MillerSites.accept (h : MillerSites n T I) (hT : IsMillerTree M T) (hi : I ∈ M)
    (hA : A ∈ M) (ha : (millerPoset M).IsAntichain A)
    (hB : B ∈ M) (hs : B ⊆ A)
    (hw : ∀ v ∈ I, (∃ a ∈ A, (millerPoset M).Compat (millerSubtree T v) a) →
      ∃ b ∈ B, (millerPoset M).Compat (millerSubtree T v) b) :
    ∃ F, MillerGraft M n T I F ∧ ∀ v ∈ I, MillerAccept M A B (apply F v) := by
  apply h.select hT hi (definable_millerAccept hA hB)
  intro v hv
  by_cases he : ∃ a ∈ A, (millerPoset M).Compat (millerSubtree T v) a
  · obtain ⟨b, hb, V, hm, hl, hlb⟩ := hw v hv he
    refine ⟨V, hl, fun a h' hc ↦ ?_⟩
    have he : a = b := by
      obtain ⟨W, hw', hWV, hWa⟩ := hc
      exact Classical.byContradiction fun hne ↦ ha.2 a h' b (hs hb) hne
        ⟨W, hw', hWa, hWV.trans hlb⟩
    exact he.symm ▸ ⟨hlb, hb⟩
  exact ⟨_, .refl (mem_millerP.mpr (hT.subtree (h.site v hv).1)),
    fun a ha' hc ↦ (he ⟨a, ha', hc⟩).elim⟩

theorem MillerGraft.compat_piece (h : MillerGraft M n T I F) (hn : n ∈ ZFSet.omega)
    {a : ZFSet.{u}} (hc : (millerPoset M).Compat (ZFSet.sUnion (ran F)) a) :
    ∃ v ∈ I, (millerPoset M).Compat (apply F v) a := by
  obtain ⟨R, -, hr, hra⟩ := hc
  obtain ⟨v, hv, W, hw, hwr, hwv⟩ := h.predense hn hr
  exact ⟨v, hv, W, hw, hwv, hwr.trans hra⟩

end TopologyByExample.Forcing
