/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.Names

/-!
# Mixing names for trees at a fixed stem

A name on each piece of an antichain need only be valid there. Using
the full cone outside these pieces gives a nice name valid everywhere.
The one-piece case represents any tree in any one generic extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

open CapturePatterns

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
variable {A s U a b p T : ZFSet.{u}}

namespace FanName

variable (H : FanName P U)

/-- Mix the names selected by a definable relation on a ground-model antichain. -/
theorem mix_trees (ho : P.one = ∅) (hs : s ∈ finSeqs ZFSet.omega)
    (hA : A ∈ M.carrier) (ha : P.IsAntichain A)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 M.carrier R)
    (he : ∀ p ∈ A, ∃ a, Name P a ∧ R p a)
    (hu : ∀ p ∈ A, ∀ a b, R p a → R p b → a = b)
    (h : ∀ p ∈ A, ∀ a, R p a → ∀ G, ∀ hG : IsGeneric P G, p ∈ G →
      val G a ∈ (H.system hG).poset.P ∧ (H.system hG).Stem (val G a) s) :
    ∃ b ∈ laverNiceB M.carrier P.P P.le, Good M.carrier P.P P.le U s b ∧
      ∀ p ∈ A, ∀ a, R p a → ∀ G, IsGeneric P G → p ∈ G → val G b = val G a := by
  obtain ⟨t, ht, ht'⟩ := H.cone ho hs
  have htn := nice_name ho ht
  have htm := htn.mem
  let S (q a : ZFSet.{u}) := (∃ p ∈ A, P.Le q p ∧ R p a) ∨
    (∀ p ∈ A, P.Incompat q p) ∧ a = t
  have hI : Definable2 M.carrier P.Incompat := (P.delta0_incompat 0 1).toDefinable
  have hS : Definable2 M.carrier S := by unfold S; zfdef [definable_le P, hI, hR]
  obtain ⟨b, hb, hb'⟩ := mix (P := P) hS (fun q hq ↦ by
    by_cases hx : ∃ p ∈ A, P.Compat q p
    · obtain ⟨p, hp, r, -, hrq, hrp⟩ := hx
      obtain ⟨a, han, har⟩ := he p hp
      exact ⟨r, hrq, a, han, .inl ⟨p, hp, hrp, har⟩⟩
    exact ⟨q, .refl hq, t, htn, .inr ⟨fun p hp hc ↦ hx ⟨p, hp, hc⟩, rfl⟩⟩)
  have hgood (G) (hG : IsGeneric P G) :
      val G b ∈ (H.system hG).poset.P ∧ (H.system hG).Stem (val G b) s := by
    obtain ⟨q, hq, a, -, hr, hv⟩ := hb' G hG
    rw [hv]
    rcases hr with ⟨p, hp, hl, har⟩ | ⟨-, rfl⟩
    · exact h p hp a har G hG (hG.upward hq (ha.1 hp) hl)
    exact (good_iff ho H hs htn).mp ht' G hG
  obtain ⟨c, hc, hcg, hcv⟩ := H.normalize ho hs hb hgood
  refine ⟨c, hc, hcg, fun p hp a har G hG hpg ↦ ?_⟩
  obtain ⟨q, hq, d, -, hr, hv⟩ := hb' G hG
  rw [hcv G hG, hv]
  rcases hr with ⟨p', hp', hl, hdr⟩ | ⟨hn, -⟩
  · have hpp : p = p' := by
      by_contra hne
      exact ha.2 p hp p' hp' hne (hG.compat hpg (hG.upward hq (ha.1 hp') hl))
    rw [hu p hp d a (hpp.symm ▸ hdr) har]
  exact (hn p hp (hG.compat hq hpg)).elim

/-- Each actual tree with a specified stem has a name that works with the same stem
in all generic extensions. -/
theorem represent (ho : P.one = ∅) (hG : IsGeneric P G) (ht : T ∈ (H.system hG).poset.P)
    (hs : (H.system hG).Stem T s) :
    ∃ b ∈ laverNiceB M.carrier P.P P.le, Good M.carrier P.P P.le U s b ∧ val G b = T := by
  have ht' := ((H.system hG).mem_poset.mp ht).1
  have hs' := ht'.2.1 hs.1
  obtain ⟨a, ham, han, rfl⟩ := ht'.1
  have ha : Name P a := ⟨ham, han⟩
  have hS := finSeqs_mem_of_mem (omega_mem (M := M.carrier))
  have h0 : (∅ : ZFSet.{u}) ∈ G := ho ▸ hG.one_mem
  have hr := treeTest.truth ha (check_name ho (trans hS hs')) H.toName (check_name ho hS) hG
  rw [val_check h0, val_check h0] at hr
  have htree := (tree_iff (H.toName.value hG) (H.filters G hG) (ha.value hG)).mpr ⟨ht, hs⟩
  obtain ⟨p, hp, hf⟩ := hr.mp htree
  have hp' := hG.subset hp
  have hA : P.IsAntichain {p} := by
    refine ⟨fun _ h ↦ ZFSet.mem_singleton.mp h ▸ hp', ?_⟩
    exact fun _ h _ h' hn ↦ (hn ((ZFSet.mem_singleton.mp h).trans
      (ZFSet.mem_singleton.mp h').symm)).elim
  have hvalid (G') (hg : IsGeneric P G') (hpg : p ∈ G') :
      val G' a ∈ (H.system hg).poset.P ∧ (H.system hg).Stem (val G' a) s := by
    have hh := (treeTest.truth ha (check_name ho (trans hS hs')) H.toName
      (check_name ho hS) hg).mpr ⟨p, hpg, hf⟩
    have h0' : (∅ : ZFSet.{u}) ∈ G' := ho ▸ hg.one_mem
    rw [val_check h0', val_check h0'] at hh
    exact (tree_iff (H.toName.value hg) (H.filters G' hg) (ha.value hg)).mp hh
  obtain ⟨b, hb, hgb, he⟩ := H.mix_trees ho hs' (singleton_mem (trans P.P_mem hp')) hA
    (R := fun _ b ↦ b = a) (by zfdef) (fun _ _ ↦ ⟨a, ha, rfl⟩)
    (fun _ _ _ _ h h' ↦ h.trans h'.symm) (fun q hq b he ↦ by
      rw [ZFSet.mem_singleton.mp hq, he]; exact hvalid)
  exact ⟨b, hb, hgb, he p (ZFSet.mem_singleton.mpr rfl) a rfl G hG hp⟩

end FanName

end TopologyByExample.Forcing.CaptureIteration
