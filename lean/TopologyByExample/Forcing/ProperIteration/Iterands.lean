/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperIteration.Alternate
public import TopologyByExample.Forcing.Mathias.Spec
public import TopologyByExample.Forcing.Miller.Proper
public import TopologyByExample.Forcing.Sacks.Spec
import TopologyByExample.Forcing.Mathias.Real
import TopologyByExample.Forcing.Miller.Real
import TopologyByExample.Forcing.Boolean.Inclusion
import TopologyByExample.Forcing.Sacks.ThinTrees
import TopologyByExample.Forcing.Boolean.Equality

/-!
# Laver, Miller, Sacks and Mathias forcing as iterands

These posets are proper, and their conditions are sets of finite sequences of natural numbers. So
they satisfy the isomorphism condition. They also add reals. Hence each of them can be alternated
with another iterand which satisfies the isomorphism condition.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ProperIteration

open TransitiveModel

variable {M : CTM.{u}}

/-- A proper poset whose conditions are sets of finite sequences of natural numbers satisfies the
isomorphism condition. -/
theorem isPicIn_of_finSeqs {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
    (hQ : IsProperIn V Q) (h : ∀ p ∈ Q.P, p ⊆ finSeqs ZFSet.omega) : IsPicIn V Q := by
  have h1 : aleph1In V ∈ V := aleph1In_mem
  have hc : IsCardinalIn V (aleph1In V) := isCardinalIn_aleph1In
  exact isPicIn_of_countable hQ fun p hp ↦ subset_mem_heredCardLtIn_of_mem h1 hc
    (trans Q.P_mem hp) (finSeqs_mem_heredCardLtIn h1 isRegularCardinalIn_aleph1In
      omega_mem_aleph1In (omega_mem_heredCardLtIn h1 hc omega_mem_aleph1In)) (h p hp)

/-- A poset which adds a function from `ω` to `ω` adds a subset of `ω`. -/
theorem addsReal_of_function {N : CTM.{u}} {Q : ForcingPoset N.carrier}
    (h : ∀ H (hH : IsGeneric Q H), ∃ g ∈ (N.extend Q hH).carrier,
      ZFSet.IsFunc ZFSet.omega ZFSet.omega g ∧ g ∉ N.carrier) : AddsReal N Q := by
  intro H hH
  obtain ⟨g, hg, hgf, hgn⟩ := h H hH
  have hs : N.carrier ⊆ (N.extend Q hH).carrier := subset_genericExtension Q hH.one_mem
  have hw : ZFSet.omega.{u} ∈ N.carrier := omega_mem
  have hww := prod_mem hw hw
  obtain ⟨c, hc, hcf, hci⟩ := hasInjectionIn_omega_prod_omega (M := N.carrier)
  let x := ZFSet.sep (fun n ↦ ∃ z ∈ g, ZFSet.pair z n ∈ c) ZFSet.omega
  refine ⟨x, sep_mem_of_definable (((PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 3)).toDefinable1
    (M := (N.extend Q hH).carrier) [g, c] (by simp [hg, hs hc])).of_iff fun _ _ ↦ Iff.rfl)
    omega_mem, ZFSet.sep_subset, fun hx ↦ hgn ?_⟩
  have he : g = ZFSet.sep (fun z ↦ ∃ n ∈ x, ZFSet.pair z n ∈ c)
      (ZFSet.prod ZFSet.omega ZFSet.omega) := by
    ext z
    rw [ZFSet.mem_sep]
    constructor
    · intro hz
      obtain ⟨n, hn, -⟩ := hcf.2 z (hgf.1 hz)
      exact ⟨hgf.1 hz, n, ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (hcf.1 hn)).2, z, hz, hn⟩, hn⟩
    · rintro ⟨hz, n, hn, hzn⟩
      obtain ⟨hnw, z', hz', hzn'⟩ := ZFSet.mem_sep.mp hn
      exact hci z hz z' (hgf.1 hz') n hnw hzn hzn' ▸ hz'
  rw [he]
  exact sep_mem_of_definable (((PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 3)).toDefinable1
    (M := N.carrier) [x, c] (by simp [hx, hc])).of_iff fun _ _ ↦ Iff.rfl) hww

/-- The Laver iterand is Laver forcing. -/
theorem supplies_laver : Supplies (laverIterSpec M) fun N Q ↦ Q = laverPoset N.carrier := by
  intro β _ P ho Q h₁ h₂ h₃ K hK
  exact ForcingPoset.ext_fields ((Q.eval_P hK).trans (h₁ ▸ val_laverStageQP M P ho hK))
    ((Q.eval_le hK).trans (h₂ ▸ val_laverStageQle M P ho hK))
    ((Q.eval_one hK).trans (h₃ ▸ val_check (ho ▸ hK.one_mem) _))

/-- The Miller iterand is Miller forcing. -/
theorem supplies_miller : Supplies (millerIterSpec M) fun N Q ↦ Q = millerPoset N.carrier := by
  intro β _ P ho Q h₁ h₂ h₃ K hK
  exact ForcingPoset.ext_fields ((Q.eval_P hK).trans (h₁ ▸ val_millerStageQP M P ho hK))
    ((Q.eval_le hK).trans (h₂ ▸ val_millerStageQle M P ho hK))
    ((Q.eval_one hK).trans (h₃ ▸ val_check (ho ▸ hK.one_mem) _))

/-- The Sacks iterand is Sacks forcing. -/
theorem supplies_sacks : Supplies (sacksIterSpec M) fun N Q ↦ Q = sacksPoset N.carrier := by
  intro β _ P ho Q h₁ h₂ h₃ K hK
  exact ForcingPoset.ext_fields ((Q.eval_P hK).trans (h₁ ▸ val_sacksStageQP M P ho hK))
    ((Q.eval_le hK).trans (h₂ ▸ val_sacksStageQle M P ho hK))
    ((Q.eval_one hK).trans (h₃ ▸ val_check (ho ▸ hK.one_mem) _))

/-- The Mathias iterand is Mathias forcing. -/
theorem supplies_mathias :
    Supplies (mathiasIterSpec M) fun N Q ↦ Q = mathiasPoset N.carrier := by
  intro β _ P ho Q h₁ h₂ h₃ K hK
  exact ForcingPoset.ext_fields ((Q.eval_P hK).trans (h₁ ▸ val_mathiasStageQP M P ho hK))
    ((Q.eval_le hK).trans (h₂ ▸ val_mathiasStageQle M P ho hK))
    ((Q.eval_one hK).trans (h₃ ▸ val_check (ho ▸ hK.one_mem) _))

section Pic

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- Laver forcing satisfies the isomorphism condition. -/
theorem isPicIn_laver : IsPicIn V (laverPoset V) :=
  isPicIn_of_finSeqs laverPoset_isProper fun _ h ↦ (mem_laverP.mp h).2.1

/-- Miller forcing satisfies the isomorphism condition. -/
theorem isPicIn_miller : IsPicIn V (millerPoset V) :=
  isPicIn_of_finSeqs millerPoset_isProper fun _ h ↦ (mem_millerP.mp h).2.1

/-- Sacks forcing satisfies the isomorphism condition. -/
theorem isPicIn_sacks : IsPicIn V (sacksPoset V) :=
  isPicIn_of_finSeqs sacksPoset_isProper fun _ h ↦ (mem_sacksP.mp h).subset_finSeqs

/-- Mathias forcing satisfies the isomorphism condition. -/
theorem isPicIn_mathias : IsPicIn V (mathiasPoset V) :=
  isPicIn_of_finSeqs mathiasPoset_isProper fun _ h ↦ by
    obtain ⟨s, A, -, rfl⟩ := mem_mathiasP.mp h
    exact ZFSet.sep_subset

end Pic

/-- The iterands of the Laver iteration satisfy the isomorphism condition. -/
theorem allPic_laver : AllPic (laverIterSpec M) :=
  (supplies_laver.mono (Φ := fun N Q ↦ Q = laverPoset N.carrier)
    (Ψ := fun N Q ↦ IsPicIn N.carrier Q) fun _ _ h ↦ h ▸ isPicIn_laver).stage

/-- The iterands of the Mathias iteration satisfy the isomorphism condition. -/
theorem allPic_mathias : AllPic (mathiasIterSpec M) :=
  (supplies_mathias.mono (Φ := fun N Q ↦ Q = mathiasPoset N.carrier)
    (Ψ := fun N Q ↦ IsPicIn N.carrier Q) fun _ _ h ↦ h ▸ isPicIn_mathias).stage

/-- The iterands of the Miller iteration satisfy the isomorphism condition. -/
theorem allPic_miller : AllPic (millerIterSpec M) :=
  (supplies_miller.mono (Φ := fun N Q ↦ Q = millerPoset N.carrier)
    (Ψ := fun N Q ↦ IsPicIn N.carrier Q) fun _ _ h ↦ h ▸ isPicIn_miller).stage

/-- The iterands of the Sacks iteration satisfy the isomorphism condition. -/
theorem allPic_sacks : AllPic (sacksIterSpec M) :=
  (supplies_sacks.mono (Φ := fun N Q ↦ Q = sacksPoset N.carrier)
    (Ψ := fun N Q ↦ IsPicIn N.carrier Q) fun _ _ h ↦ h ▸ isPicIn_sacks).stage

variable (N : CTM.{u})

/-- Laver forcing adds a real. -/
theorem addsReal_laver : AddsReal N (laverPoset N.carrier) :=
  addsReal_of_function fun _ hH ↦ by
    obtain ⟨h, hf⟩ := mem_omegaFunsIn.mp (laverReal_mem_omegaFunsIn N hH)
    exact ⟨_, h, hf, laverReal_not_mem_ground N hH⟩

/-- Miller forcing adds a real. -/
theorem addsReal_miller : AddsReal N (millerPoset N.carrier) :=
  addsReal_of_function fun _ hH ↦ ⟨_, ⟨_, millerRealName_mem _, isName_millerRealName _, rfl⟩,
    isFunc_millerReal hH, millerReal_not_mem_ground hH⟩

/-- Sacks forcing adds a real. -/
theorem addsReal_sacks : AddsReal N (sacksPoset N.carrier) :=
  addsReal_of_function fun _ hH ↦ by
    obtain ⟨y, hy, hf, hn⟩ := sacks_exists_new_point N hH
    refine ⟨y, hy, ⟨fun z hz ↦ ?_, hf.2⟩, hn⟩
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨ha, isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hb⟩

/-- Mathias forcing adds a real. -/
theorem addsReal_mathias : AddsReal N (mathiasPoset N.carrier) :=
  addsReal_of_function fun _ hH ↦ by
    obtain ⟨h, hf⟩ := mem_omegaFunsIn.mp (Mathias.real_mem_omegaFunsIn N hH)
    refine ⟨_, h, hf, fun hn ↦ ?_⟩
    obtain ⟨m, hm, hd⟩ := Mathias.real_dominates hH (mem_omegaFunsIn.mpr ⟨hn, hf⟩)
    exact ZFSet.mem_irrefl _ (hd m hm fun _ h ↦ h)

/-- The Laver, Miller, Sacks and Mathias iterands satisfy the isomorphism condition and add
reals. So `alternate_spec` applies to each of them. -/
theorem supplies_real {A : CSIterSpec M (aleph2In M.carrier)}
    (hA : A = laverIterSpec M ∨ A = millerIterSpec M ∨ A = sacksIterSpec M ∨
      A = mathiasIterSpec M) :
    (Supplies A fun N Q ↦ IsPicIn N.carrier Q) ∧ Supplies A AddsReal := by
  rcases hA with rfl | rfl | rfl | rfl
  · exact ⟨supplies_laver.mono fun _ _ h ↦ h ▸ isPicIn_laver,
      supplies_laver.mono fun N _ h ↦ h ▸ addsReal_laver N⟩
  · exact ⟨supplies_miller.mono fun _ _ h ↦ h ▸ isPicIn_miller,
      supplies_miller.mono fun N _ h ↦ h ▸ addsReal_miller N⟩
  · exact ⟨supplies_sacks.mono fun _ _ h ↦ h ▸ isPicIn_sacks,
      supplies_sacks.mono fun N _ h ↦ h ▸ addsReal_sacks N⟩
  · exact ⟨supplies_mathias.mono fun _ _ h ↦ h ▸ isPicIn_mathias,
      supplies_mathias.mono fun N _ h ↦ h ▸ addsReal_mathias N⟩

end TopologyByExample.Forcing.ProperIteration
