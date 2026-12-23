/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilterMiller.Spec
public import TopologyByExample.Forcing.FilterMiller.SouslinFree.PPoints
import TopologyByExample.Forcing.FilterMiller.Real
import TopologyByExample.Forcing.ProperIteration.Iterands
import all TopologyByExample.Forcing.Examples.CountablyClosedPart1

/-!
# The forcing with big families as an iterand

The forcing with big families satisfies the isomorphism condition, adds a set of natural numbers
which the ground model does not split, and preserves P-points. We record these facts for the iterand
of a countable support iteration.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FilterMiller

open TransitiveModel ProperIteration PPointLimit

variable {N M : CTM.{u}}

/-- The forcing with big families satisfies the isomorphism condition. -/
theorem isPicIn_fmPoset {V : Set ZFSet.{u}} [TransitiveModel V] : IsPicIn V (fmPoset V) :=
  isPicIn_of_finSeqs fmPoset_isProper fun _ h ↦ by
    obtain ⟨p, -, -, -, rfl⟩ := mem_P_iff.mp h
    exact cd_subset p

/-- The generic real is an infinite set which the ground model does not split. -/
theorem addsUnsplit_fmPoset : AddsUnsplit N (fmPoset N.carrier) := by
  intro H hH
  refine ⟨st (realSet H), realSet_mem hH, ⟨st_subset _, fun m hm ↦ ?_⟩, fun Z hZ ⟨h2, h3⟩ ↦ ?_⟩
  · obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨a, ha, hma⟩ := realSet_infinite hH (m + 1)
    exact ⟨zfNat a, mem_st.mpr ⟨a, ha, rfl⟩, zfNat_mem_iff.mpr hma⟩
  obtain ⟨m, h | h⟩ := realSet_unsplit hH (real_rd (α := ℕ) hZ)
  · obtain ⟨x, hx, hmx⟩ := h3.2 _ (zfNat_mem_omega m)
    obtain ⟨hx, hxZ⟩ := ZFSet.mem_sdiff.mp hx
    obtain ⟨a, ha, rfl⟩ := mem_st.mp hx
    exact hxZ (h a ha (zfNat_mem_iff.mp hmx).le)
  · obtain ⟨x, hx, hmx⟩ := h2.2 _ (zfNat_mem_omega m)
    obtain ⟨hx, hxZ⟩ := ZFSet.mem_inter.mp hx
    obtain ⟨a, ha, rfl⟩ := mem_st.mp hx
    exact h a ha (zfNat_mem_iff.mp hmx).le hxZ

/-- An infinite set which the ground model does not split is not in the ground model. -/
theorem _root_.TopologyByExample.Forcing.ProperIteration.AddsUnsplit.addsReal
    {Q : ForcingPoset N.carrier} (h : AddsUnsplit N Q) : AddsReal N Q := by
  intro H hH
  obtain ⟨A, hA, hi, hn⟩ := h H hH
  refine ⟨A, hA, hi.1, fun hAN ↦ ?_⟩
  obtain ⟨S, hS, hSA, h1, h2⟩ := exists_split_of_isInfiniteSubOmega hAN hi
  have he : A ∩ S = S := ZFSet.ext fun z ↦
    ⟨fun hz ↦ (ZFSet.mem_inter.mp hz).2, fun hz ↦ ZFSet.mem_inter.mpr ⟨hSA hz, hz⟩⟩
  exact hn S (trans (powersetIn_mem omega_mem) hS) ⟨he.symm ▸ h1, h2⟩

/-- The forcing with big families preserves P-points. -/
theorem preservesPPoints_fmPoset : PreservesPPoints N (fmPoset N.carrier) :=
  fun _ hu _ hH ↦ generates_of_decisions hu (fun _ _ h _ hx ↦ decisions hu h hx) hH

private theorem poset_ext {V : Set ZFSet.{u}} [TransitiveModel V] {Q Q' : ForcingPoset V}
    (h₁ : Q.P = Q'.P) (h₂ : Q.le = Q'.le) (h₃ : Q.one = Q'.one) : Q = Q' := by
  cases Q; cases Q'
  simp only at h₁ h₂ h₃
  subst h₁ h₂ h₃
  rfl

/-- The iterand is the forcing with big families. -/
theorem supplies_fmPoset : Supplies (iterSpec M) fun N Q ↦ Q = fmPoset N.carrier := by
  intro β _ P ho Q h₁ h₂ h₃ K hK
  exact poset_ext ((Q.eval_P hK).trans (h₁ ▸ val_stageQP M P ho hK))
    ((Q.eval_le hK).trans (h₂ ▸ val_stageQle M P ho hK))
    ((Q.eval_one hK).trans (h₃ ▸ val_check (ho ▸ hK.one_mem) _))

/-- The iterand satisfies the isomorphism condition. -/
theorem supplies_isPicIn : Supplies (iterSpec M) fun N Q ↦ IsPicIn N.carrier Q :=
  supplies_fmPoset.mono fun _ _ h ↦ h ▸ isPicIn_fmPoset

/-- The iterand adds an unsplit set. -/
theorem supplies_addsUnsplit : Supplies (iterSpec M) AddsUnsplit :=
  supplies_fmPoset.mono fun _ _ h ↦ h ▸ addsUnsplit_fmPoset

/-- The iterand preserves P-points. -/
theorem supplies_preservesPPoints : Supplies (iterSpec M) PreservesPPoints :=
  supplies_fmPoset.mono fun _ _ h ↦ h ▸ preservesPPoints_fmPoset

end TopologyByExample.Forcing.FilterMiller
