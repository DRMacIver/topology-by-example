/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Unpredictable.FirstValue
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.RandomGuess.System

/-!
# Involutions of coded sets

An injection of a set `B` into `ω` carries an involution of `B` to an involution of `ω`, which
fixes the numbers which are not codes.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Unpredictable

open TransitiveModel ProperIteration DiamondModels

variable {V : Set ZFSet.{u}} [TransitiveModel V] {B J Θ a b c d x : ZFSet.{u}}

/-- The involution of `ω` given by the involution `Θ` of `B` and the code `J`. -/
@[expose] noncomputable def onCodes (B J Θ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun c d ↦ (∃ a ∈ B, ∃ b ∈ B, ZFSet.pair a c ∈ J ∧ ZFSet.pair b d ∈ J ∧
    ZFSet.pair a b ∈ Θ) ∨ (c = d ∧ ∀ a ∈ B, ZFSet.pair a c ∉ J)) ZFSet.omega ZFSet.omega

theorem onCodes_mem (hB : B ∈ V) (hJ : J ∈ V) (hΘ : Θ ∈ V) : onCodes B J Θ ∈ V := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  exact pairSep_mem (by zfdef) hw hw

section

variable (hJ : IsInjection B ZFSet.omega J) (hΘ : IsInvolution B Θ)

include hJ

/-- Every element of `B` has a code. -/
theorem exists_code (ha : a ∈ B) : ∃ c ∈ ZFSet.omega, ZFSet.pair a c ∈ J := by
  obtain ⟨c, hc, -⟩ := hJ.1.2 a ha
  exact ⟨c, (ZFSet.pair_mem_prod.mp (hJ.1.1 hc)).2, hc⟩

private theorem code_inj (ha : ZFSet.pair a c ∈ J) (hb : ZFSet.pair b c ∈ J) : a = b :=
  have h := ZFSet.pair_mem_prod.mp (hJ.1.1 ha)
  hJ.2 a h.1 b (ZFSet.pair_mem_prod.mp (hJ.1.1 hb)).1 c h.2 ha hb

private theorem code_unique (hc : ZFSet.pair a c ∈ J) (hd : ZFSet.pair a d ∈ J) : c = d :=
  (isFunction_of_isFunc hJ.1).2 _ _ _ hc hd

include hΘ

omit hΘ in
/-- The involution of the codes. -/
theorem pair_mem_onCodes (hac : ZFSet.pair a c ∈ J) : ZFSet.pair c d ∈ onCodes B J Θ ↔
    ∃ b, ZFSet.pair a b ∈ Θ ∧ ZFSet.pair b d ∈ J := by
  have ha := ZFSet.pair_mem_prod.mp (hJ.1.1 hac)
  rw [onCodes, RandomGuess.pair_mem_pairSep]
  constructor
  · rintro ⟨-, -, ⟨a', -, b, -, h1, h2, h3⟩ | ⟨-, h⟩⟩
    · exact ⟨b, code_inj hJ h1 hac ▸ h3, h2⟩
    · exact absurd hac (h a ha.1)
  · rintro ⟨b, hab, hbd⟩
    have hb := ZFSet.pair_mem_prod.mp (hJ.1.1 hbd)
    exact ⟨ha.2, hb.2, .inl ⟨a, ha.1, b, hb.1, hac, hbd, hab⟩⟩

theorem onCodes_isInvolution : IsInvolution ZFSet.omega (onCodes B J Θ) where
  sub z hz := by
    obtain ⟨c, hc, d, hd, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hc, hd⟩
  total c hc := by
    by_cases h : ∃ a ∈ B, ZFSet.pair a c ∈ J
    · obtain ⟨a, ha, hac⟩ := h
      obtain ⟨b, hab⟩ := hΘ.total a ha
      obtain ⟨d, -, hbd⟩ := exists_code hJ (ZFSet.pair_mem_prod.mp (hΘ.sub hab)).2
      exact ⟨d, (pair_mem_onCodes hJ hac).mpr ⟨b, hab, hbd⟩⟩
    · exact ⟨c, RandomGuess.pair_mem_pairSep.mpr ⟨hc, hc, .inr ⟨rfl, fun a ha hac ↦
        h ⟨a, ha, hac⟩⟩⟩⟩
  unique {c d d'} h h' := by
    obtain ⟨-, -, ⟨a, ha, -, -, hac, -⟩ | ⟨rfl, hn⟩⟩ := RandomGuess.pair_mem_pairSep.mp h
    · obtain ⟨b, hab, hbd⟩ := (pair_mem_onCodes hJ hac).mp h
      obtain ⟨b', hab', hbd'⟩ := (pair_mem_onCodes hJ hac).mp h'
      exact code_unique hJ hbd (hΘ.unique hab hab' ▸ hbd')
    · obtain ⟨-, -, ⟨a, ha, -, -, hac, -⟩ | ⟨rfl, -⟩⟩ := RandomGuess.pair_mem_pairSep.mp h'
      exacts [absurd hac (hn a ha), rfl]
  symm {c d} h := by
    obtain ⟨hc, hd, ⟨a, ha, b, hb, hac, hbd, hab⟩ | ⟨rfl, hn⟩⟩ := RandomGuess.pair_mem_pairSep.mp h
    · exact (pair_mem_onCodes hJ hbd).mpr ⟨a, hΘ.symm hab, hac⟩
    · exact h

/-- The codes in the image. -/
theorem code_mem_img (hab : ZFSet.pair a b ∈ Θ) (hac : ZFSet.pair a c ∈ J)
    (hbd : ZFSet.pair b d ∈ J) : d ∈ img base (onBase (onCodes B J Θ)) x ↔ c ∈ x :=
  number_mem_img (onCodes_isInvolution hJ hΘ) ((pair_mem_onCodes hJ hac).mpr ⟨b, hab, hbd⟩)

end

end TopologyByExample.Forcing.Unpredictable
