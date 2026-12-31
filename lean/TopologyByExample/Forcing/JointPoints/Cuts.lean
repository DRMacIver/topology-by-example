/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointPoints.Extensions

/-!
# Separating the initial segment from the tail

For each coordinate there are arbitrarily long conditions at which one pair of
far sets separates all entries so far from all entries added later. This makes
it possible to read free sequences directly from the generic filter.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Joint

open TransitiveModel TreePoset FarRelationRows

variable {V L : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel L]
  {I J i p q t α β : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- The pair `t` separates the entries before and after the cut `len p`. -/
def Cut (i P le p t : ZFSet.{u}) :=
  i ∈ active p ∧ ∀ q ∈ P, ZFSet.pair q p ∈ le → ∀ α ∈ len q,
    (α ∈ len p → Has i (apply (seq q) α) (fst t)) ∧
    (α ∉ len p → Has i (apply (seq q) α) (snd t))

theorem def_cut {P le : ZFSet.{u}} (hi : i ∈ V) (hp : P ∈ V) (hl : le ∈ V) :
    Definable2 V (Cut i P le) := by
  have ha : DefTerm V fun ρ ↦ active (ρ 0) := .app1 def_active (fun _ ↦ active_mem) (.var 0)
  have hn (n : ℕ) : DefTerm V fun ρ ↦ len (ρ n) := .app1 def_len (fun _ ↦ len_mem) (.var n)
  have hs : DefTerm V fun ρ ↦ seq (ρ 1) := .app1 def_seq (fun _ ↦ seq_mem) (.var 1)
  exact .and (.mem' (.const hi) ha) (.ball' (.const hp)
    (.imp (.mem' (.pair (.var 0) (.var 1)) (.const hl)) (.ball' (hn 0)
      (.and (.imp (.mem' (.var 0) (hn 2)) (definable_has.app (.const hi)
        (.apply hs (.var 0)) (defTerm_fst (.var 3))))
        (.imp (.not (.mem' (.var 0) (hn 2))) (definable_has.app (.const hi)
          (.apply hs (.var 0)) (defTerm_snd (.var 3))))))))

namespace Ideal

variable (H : Ideal V I J)
include H

theorem dense_cut (hi : i ∈ I) (hβ : β ∈ aleph1In V) (hp : p ∈ H.poset.P) :
    ∃ q ∈ H.poset.P, H.poset.Le q p ∧ β ∈ len q ∧
      ∃ t ∈ rel i, Cut i H.poset.P H.poset.le q t := by
  obtain ⟨p', h', hia, -⟩ := H.activate (H.cond_iff.mp hp) hi
  obtain ⟨hp', -, -⟩ := H.le_iff.mp h'
  obtain ⟨δ, hδ, hl, hb⟩ := exists_mem_aleph1In_above hp'.ord hβ
  obtain ⟨r, hr, hlen⟩ := H.extend hp' hδ hl
  obtain ⟨hr', -, hrp⟩ := H.le_iff.mp hr
  obtain ⟨U, hu, hs, A, hA, B, hB, hf, h, hn⟩ := H.separate hi (hr'.small i hi)
  have hv := singleton_mem_finSubsetsIn H.mem hi
  have huJ := H.small hi ((mem_basis H.mem).mpr ⟨_, hv, hu⟩) hs
  obtain ⟨q, hq, hiq, he, hU⟩ := H.add_commit hr' hv huJ hu
  obtain ⟨hq', -, hqr⟩ := H.le_iff.mp hq
  refine ⟨q, H.cond_iff.mpr hq', hq.trans (hr.trans h'), by rwa [he, hlen], ZFSet.pair A B,
    hf, hiq (ZFSet.mem_singleton.mpr rfl), fun s _ hsq α hα ↦ ?_⟩
  obtain ⟨hs', -, hsq⟩ := H.le_iff.mp hsq
  rw [fst_pair, snd_pair]
  refine ⟨fun hαq ↦ ?_, fun hαq ↦ hn _ (hs'.point hα) (hsq.avoids U hU α hα hαq)⟩
  have hαr : α ∈ len r := he ▸ hαq
  have hr₁ := h _ ((in_range hr'.func).mpr ⟨α, hαr, rfl⟩)
  have heq := (hsq.trans hqr hs' hq' hr').agree α hαr i (hrp.coords hia)
  unfold Has at *
  rwa [← heq]

theorem generic_cut (hG : IsGeneric H.poset G) (hi : i ∈ I) (hβ : β ∈ aleph1In V) :
    ∃ p ∈ G, β ∈ len p ∧ ∃ t ∈ rel i, Cut i H.poset.P H.poset.le p t := by
  have hd := def_cut (trans H.mem hi) H.poset.P_mem H.poset.le_mem
  have hf : Definable1 V fun p ↦ β ∈ len p ∧ ∃ t ∈ rel i, Cut i H.poset.P H.poset.le p t :=
    .and (.mem' (.const (trans aleph1In_mem hβ)) (.app1 def_len (fun _ ↦ len_mem) (.var 0)))
      (.bex' (.const (H.far hi).rel_mem) (hd.app (.var 1) (.var 0)))
  obtain ⟨p, hp, h, -⟩ := hG.meets_definable_denseBelow hG.one_mem hf
    fun _ hp _ ↦ H.dense_cut hi hβ hp
  exact ⟨p, hp, h⟩

theorem cut_entry (hG : IsGeneric H.poset G) (hp : p ∈ G) (hq : q ∈ G)
    (h : Cut i H.poset.P H.poset.le p t) (hi : i ∈ active q) (hα : α ∈ len q) :
    (α ∈ len p → Has i (apply (seq q) α) (fst t)) ∧
      (α ∉ len p → Has i (apply (seq q) α) (snd t)) := by
  obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hp hq
  have h' := (H.le_iff.mp hrq).2.2
  have he := h'.agree α hα i hi
  have h := h.2 r (hG.subset hr) hrp α (h'.length hα)
  unfold Has at *
  rwa [he]

end Ideal

end TopologyByExample.Forcing.CompactPoints.Joint
