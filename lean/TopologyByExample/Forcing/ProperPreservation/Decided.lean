/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperPreservation.Model
public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Forcing.SouslinFree.Countable.Meagre
import TopologyByExample.Forcing.HechlerIteration.Step
import TopologyByExample.Forcing.Internal.Selector

/-!
# Families decided by binary sequences

Suppose that each finite binary sequence decides that certain numbers belong to a set which depends
on a real. If every sequence `s` has a row such that each number in the row is decided by an
extension of `s`, then the sets which belong to the members of a set of reals which is not meagre
catch the rows. This gives families to which the preservation theorems for countable support
iterations apply.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ProperPreservation

open TransitiveModel RowHitting PartitionForcing Hechler

section Decided

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Φ : ZFSet.{u} → ZFSet.{u} → Prop}
  {X x b e : ZFSet.{u}}

/-- The set `b` consists of the numbers which the initial segments of `x` put into it. -/
@[expose] def DecidedBy (Φ : ZFSet.{u} → ZFSet.{u} → Prop) (x b : ZFSet.{u}) : Prop :=
  ∀ i ∈ ZFSet.omega, i ∈ b ↔ ∃ t ∈ rndBinSeqs.{u}, t ⊆ x ∧ Φ t i

/-- The family of the sets which are decided by members of `X`. -/
@[expose] noncomputable def decided (V : Set ZFSet.{u}) [TransitiveModel V]
    (Φ : ZFSet.{u} → ZFSet.{u} → Prop) (X : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun b ↦ ∃ x ∈ X, DecidedBy Φ x b) (powersetIn V ZFSet.omega)

/-- The family belongs to the model. -/
theorem decided_mem (hΦ : Definable2 V Φ) (hX : X ∈ V) : decided V Φ X ∈ V := by
  have hB : rndBinSeqs.{u} ∈ V := rndBinSeqs_mem
  exact sep_mem_of_definable (by unfold DecidedBy; zfdef [hΦ]) (powersetIn_mem omega_mem)

/-- Members of the family are subsets of `ω` decided by a member of `X`. -/
theorem mem_decided : b ∈ decided V Φ X ↔ b ∈ powersetIn V ZFSet.omega ∧ ∃ x ∈ X, DecidedBy Φ x b :=
  ZFSet.mem_sep

/-- The sets decided by the members of a set of reals which is not meagre catch the rows. -/
theorem catches_decided (hΦ : Definable2 V Φ) (hX : X ∈ V) (h : NotMeagreIn V X)
    (hd : ∀ s ∈ rndBinSeqs.{u}, ∃ m ∈ ZFSet.omega.{u}, ∀ i ∈ ZFSet.omega.{u}, ZFSet.pair m i ∈ e →
      ∃ t ∈ rndBinSeqs.{u}, s ⊆ t ∧ Φ t i) :
    CatchesRows V ZFSet.omega e (decided V Φ X) := by
  intro D hD hS
  have hB : rndBinSeqs.{u} ∈ V := rndBinSeqs_mem
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  -- The tree of sequences which decide no number in the set with index `n`.
  let R (n T : ZFSet.{u}) := ∀ t ∈ rndBinSeqs.{u}, t ∈ T ↔
    ∀ i ∈ ZFSet.omega.{u}, Φ t i → ZFSet.pair n i ∉ D
  obtain ⟨f, hf, hfn, hfR⟩ := exists_selector_of_definable hω (powersetIn_mem hB)
    (show Definable2 V R by unfold R; zfdef [hΦ]) fun n hn ↦ by
      have hnV := trans hω hn
      refine ⟨ZFSet.sep (fun t ↦ ∀ i ∈ ZFSet.omega.{u}, Φ t i → ZFSet.pair n i ∉ D) rndBinSeqs,
        (mem_powersetIn hB).mpr ⟨sep_mem_of_definable (by zfdef [hΦ]) hB, ZFSet.sep_subset⟩,
        fun t ht ↦ ?_⟩
      rw [ZFSet.mem_sep]
      exact and_iff_right ht
  have hfun := isFunction_of_isFunc hfn
  obtain ⟨x, hx, hxT⟩ := h (ran f) (ran_mem hf)
    (countable_ran_of_isFunction hf hfun ((dom_eq_of_isFunc hfn).symm ▸ isCountableIn_omega))
    fun T hT ↦ by
      obtain ⟨n, hnT⟩ := mem_ran.mp hT
      obtain ⟨hn, hTB⟩ := ZFSet.pair_mem_prod.mp (hfn.1 hnT)
      have hr := hfR n hn
      rw [apply_eq_of_mem hfun hnT] at hr
      refine ⟨((mem_powersetIn hB).mp hTB).2, fun s hs ↦ ?_⟩
      obtain ⟨m, hm, hsm⟩ := hd s hs
      obtain ⟨i, hi, hie, hiD⟩ := hS n hn m hm
      obtain ⟨t, ht, hst, hti⟩ := hsm i hi hie
      exact ⟨t, ht, hst, fun htT ↦ (hr t ht).mp htT i hi hti hiD⟩
  have hxV := trans hX hx
  refine ⟨ZFSet.sep (fun i ↦ ∃ t ∈ rndBinSeqs.{u}, t ⊆ x ∧ Φ t i) ZFSet.omega,
    mem_decided.mpr ⟨(mem_powersetIn hω).mpr
      ⟨sep_mem_of_definable (by zfdef [hΦ]) hω, ZFSet.sep_subset⟩, x, hx, fun i hi ↦ ?_⟩,
    fun n hn ↦ ?_⟩
  · rw [ZFSet.mem_sep]
    exact and_iff_right hi
  have hnf := pair_apply_mem hfun ((dom_eq_of_isFunc hfn).symm ▸ hn)
  have hnot := hxT _ (mem_ran.mpr ⟨n, hnf⟩)
  unfold InTreeBody at hnot
  push Not at hnot
  obtain ⟨t, ht, htx, htT⟩ := hnot
  rw [hfR n hn t ht] at htT
  push Not at htT
  obtain ⟨i, hi, hti, hiD⟩ := htT
  exact ⟨i, hi, hiD, ZFSet.mem_sep.mpr ⟨hi, t, ht, htx, hti⟩⟩

/-- If each member of `Y` is determined by a member of `X`, then `Y` injects into `X`. -/
theorem hasInjectionIn_of_determined {Y : ZFSet.{u}} {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hY : Y ∈ V) (hX : X ∈ V) (hR : Definable2 V R) (h : ∀ y ∈ Y, ∃ x ∈ X, R y x)
    (hu : ∀ y ∈ Y, ∀ y' ∈ Y, ∀ x ∈ X, R y x → R y' x → y = y') : HasInjectionIn V Y X := by
  obtain ⟨f, hf, hfn, hfR⟩ := exists_selector_of_definable hY hX hR h
  have hfun := isFunction_of_isFunc hfn
  refine ⟨f, hf, hfn, fun y hy y' hy' x hx h1 h2 ↦ hu y hy y' hy' x hx ?_ ?_⟩
  · exact apply_eq_of_mem hfun h1 ▸ hfR y hy
  · exact apply_eq_of_mem hfun h2 ▸ hfR y' hy'

end Decided

/-- A binary sequence can be extended by a constant sequence of any length. -/
theorem exists_constant_extension {s k c : ZFSet.{u}} (hs : s ∈ rndBinSeqs.{u})
    (hk : k ∈ ZFSet.omega.{u}) (hc : c ∈ zfNat.{u} 2) : ∃ t ∈ rndBinSeqs.{u}, s ⊆ t ∧ k ⊆ dom t ∧
      ∀ j ∈ k, j ∉ dom s → ZFSet.pair j c ∈ t := by
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hk
  have hcω := isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hc
  suffices h : ∃ t ∈ rndBinSeqs.{u}, s ⊆ t ∧ zfNat n ⊆ dom t ∧
      (∀ j ∈ dom t, j ∈ dom s ∨ j ∈ zfNat.{u} n) ∧
      ∀ j ∈ zfNat.{u} n, j ∉ dom s → ZFSet.pair j c ∈ t by
    obtain ⟨t, ht, h1, h2, -, h3⟩ := h
    exact ⟨t, ht, h1, h2, h3⟩
  clear hk
  induction n with
  | zero => exact ⟨s, hs, fun _ h ↦ h, ZFSet.empty_subset _, fun _ h ↦ .inl h,
      fun j hj ↦ (ZFSet.notMem_empty _ hj).elim⟩
  | succ n ih =>
    obtain ⟨t, ht, hst, h1, h2, h3⟩ := ih
    have htF := rndBinSeqs_subset_finSeqs ht
    by_cases hn : zfNat n ∈ dom t
    · have hns := (h2 _ hn).resolve_right (ZFSet.mem_irrefl _)
      refine ⟨t, ht, hst, fun j hj ↦ ?_, fun j hj ↦ (h2 j hj).imp_right
        (ZFSet.mem_insert_of_mem _), fun j hj hjs ↦ ?_⟩
      · rcases ZFSet.mem_insert_iff.mp hj with rfl | hj
        exacts [hn, h1 hj]
      · rcases ZFSet.mem_insert_iff.mp hj with rfl | hj
        exacts [(hjs hns).elim, h3 j hj hjs]
    · have hd : dom t = zfNat n := (omega_subset_of_not_mem (zfNat_mem_omega n)
        (finSeqs_dom_mem_omega htF) hn).antisymm h1
      have hd' : dom (snoc t c) = zfNat (n + 1) := by rw [dom_snoc htF hcω, hd]; rfl
      refine ⟨_, snoc_mem_rndBinSeqs ht hc, hst.trans (subset_snoc _ _), hd' ▸ fun _ h ↦ h,
        fun j hj ↦ .inr (hd' ▸ hj), fun j hj hjs ↦ ?_⟩
      rcases ZFSet.mem_insert_iff.mp hj with rfl | hj
      exacts [mem_snoc.mpr (.inl (by rw [hd])), subset_snoc _ _ (h3 j hj hjs)]

section Iteration

variable {M : CTM.{u}} {κ α e F : ZFSet.{u}} {S : CSIterSpec M κ}

/-- Every length is nonempty or zero, so that stage zero exists. -/
theorem zero_mem_stages (S : CSIterSpec M κ) : (∅ : ZFSet.{u}) ∈ insert κ κ := by
  rcases S.κ_ord.mem_trichotomous ZFSet.isOrdinal_empty with h | h | h
  · exact (ZFSet.notMem_empty _ h).elim
  · exact h ▸ ZFSet.mem_insert _ _
  · exact ZFSet.mem_insert_of_mem _ h

/-- A family in the ground model which catches the rows of `e` keeps this property. -/
theorem catchesRows_iterate (hproper : CSIterAllProper M S) (hlim : ∀ γ ∈ κ, insert γ γ ∈ κ)
    (he : e ∈ M.carrier) (hne : NonemptyRows e)
    (hrow : ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (LaverHitting.Successor.stage S hγ) K),
      RowPreservingFor (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK) e)
    (hα : α ∈ insert κ κ) {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M S hα) G)
    (hF : F ∈ M.carrier) (h : CatchesRows M.carrier ZFSet.omega e F) :
    CatchesRows (M.extend _ hG).carrier ZFSet.omega e F := by
  have h0 := zero_mem_stages S
  have hz := extend_zero h0 (csIter_generic_restrict S h0 hα (ZFSet.empty_subset _) hG)
  exact CatchesRows.preserved hproper hlim he hne hrow h0 hα (ZFSet.empty_subset _) hG
    (hz.symm ▸ hF) (hz.symm ▸ h)

/-- Under CH there is a set of `ℵ₁` reals which is not meagre. -/
theorem exists_notMeagre {V : Set ZFSet.{u}} [TransitiveModel V] (hCH : CHIn V) :
    ∃ X ∈ V, HasInjectionIn V X (aleph1In V) ∧ X ⊆ cantorRealsIn V ∧ NotMeagreIn V X :=
  existsLuzinSetIn_implies_meagreUniformityEqAleph1In (chIn_implies_existsLuzinSetIn hCH)

end Iteration

end TopologyByExample.Forcing.ProperPreservation
