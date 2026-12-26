/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Bridge.MillerPrinciples
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PPoint.Chain
import TopologyByExample.Forcing.Examples.CountablyClosedPart1
import all TopologyByExample.Forcing.Examples.CountablyClosedPart1

/-!
# Miller grouping when the tower number is large

If `𝔱 > ℵ₁` in a transitive model, then Miller grouping holds there. Each of the `ℵ₁` given
families contains, for every infinite set `X`, a member which meets `X` in an infinite set. So one
can build an almost decreasing sequence of length `ω₁` whose terms are contained in members of the
successive families. As the sequence is not a tower, it has an infinite pseudo-intersection.

The recursion is adapted from the proof of
`splittingNumberEqAleph1In_implies_towerNumberEqAleph1In`, written by Gemini (Google's AI model)
under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- A family satisfying the interval condition has, for each infinite set, a member which meets it
in an infinite set. -/
private theorem exists_infinite_inter {d X : ZFSet.{u}} (hX : X ∈ M) (hXi : IsInfiniteSubOmega X)
    (hd : ∀ f ∈ omegaFunsIn M, ∃ a ∈ d, ∀ k ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega,
      k ⊆ n ∧ ∀ i ∈ ZFSet.omega, n ⊆ i → i ⊆ apply f n → i ∈ a) :
    ∃ a ∈ d, IsInfiniteSubOmega (X ∩ a) := by
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  obtain ⟨f, hf, hff, hfX⟩ := exists_selector_of_definable (P := fun n i ↦ i ∈ X ∧ n ∈ i) hω hω
    (by zfdef) fun n hn ↦ by
      obtain ⟨i, hi, hni⟩ := hXi.2 n hn
      exact ⟨i, hXi.1 hi, hi, hni⟩
  obtain ⟨a, ha, h⟩ := hd f (mem_omegaFunsIn.mpr ⟨hf, hff⟩)
  refine ⟨a, ha, fun i hi ↦ hXi.1 (ZFSet.mem_inter.mp hi).1, fun k hk ↦ ?_⟩
  obtain ⟨n, hn, hkn, hna⟩ := h k hk
  obtain ⟨hiX, hni⟩ := hfX n hn
  have hiω := hXi.1 hiX
  refine ⟨apply f n, ZFSet.mem_inter.mpr ⟨hiX, hna _ hiω ?_ fun _ h ↦ h⟩, ?_⟩
  · exact (isOrdinal_omega.mem hiω).isTransitive _ hni
  · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨i, hi⟩ := mem_omega_iff.mp hiω
    rw [hi] at hni ⊢
    exact zfNat_mem_iff.mpr ((zfNat_subset_iff.mp hkn).trans_lt (zfNat_mem_iff.mp hni))

/-- **If `𝔱 > ℵ₁` in a transitive model, then Miller grouping holds there.** -/
theorem millerGroupingIn_of_not_towerNumberEqAleph1In (ht : ¬ TowerNumberEqAleph1In M) :
    MillerGroupingIn M := by
  intro D hD hD1 hDi
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have ho := isOrdinal_aleph1In (M := M)
  let R := powersetIn M ZFSet.omega.{u}
  have hR : R ∈ M := powersetIn_mem hω
  have hωR : ZFSet.omega ∈ R := (mem_powersetIn hω).mpr ⟨hω, fun _ h ↦ h⟩
  have hωi : IsInfiniteSubOmega ZFSet.omega.{u} :=
    ⟨fun _ h ↦ h, fun N hN ↦ ⟨insert N N, ZFSet.omega_succ hN, ZFSet.mem_insert _ _⟩⟩
  by_cases hne : ∃ d, d ∈ D
  swap
  · exact ⟨_, hω, hωi, fun d hd ↦ (hne ⟨d, hd⟩).elim⟩
  obtain ⟨d₀, hd₀⟩ := hne
  obtain ⟨e, he, hef, hes⟩ := hasSurjectionIn_of_hasInjectionIn hD h1 hd₀ hD1
  have hinf := definable1_infiniteSubOmega (M := M)
  have halm := definable2_almostSubset (M := M)
  obtain ⟨T, hT, hstep⟩ := exists_ord_seq_of_step
    (Step := fun α r y ↦ IsInfiniteSubOmega y ∧ (∃ d ∈ D, ZFSet.pair α d ∈ e ∧ ∃ a ∈ d, y ⊆ a) ∧
      ∀ β ∈ α, ∀ a ∈ R, ZFSet.pair β a ∈ r → AlmostSubset y a ∧ ¬ AlmostSubset a y)
    h1 ho hR hωR (by zfdef [hinf, halm]) fun α hα r hr hrf hprev ↦ by
      have hαo := ho.mem hα
      have hpair {β : ZFSet.{u}} (hβ : β ∈ α) : ZFSet.pair β (apply r β) ∈ r :=
        pair_apply_mem (isFunction_of_isFunc hrf) ((dom_eq_of_isFunc hrf).symm ▸ hβ)
      obtain ⟨X, hX, hXi, hXr⟩ : ∃ X ∈ R, IsInfiniteSubOmega X ∧
          ∀ β ∈ α, AlmostSubset X (apply r β) := by
        by_contra! hno
        refine not_isCountableIn_of_isTowerIn (trans h1 hα) hr ⟨hαo, hrf,
          fun β hβ ↦ (hprev β hβ).1, fun γ hγ β hβ hγβ ↦ (hprev β hβ).2.2 γ hγβ _
            (apply_mem_codomain hrf hγ) (mem_restrict.mpr ⟨hpair hγ, γ, hγβ, _, rfl⟩), hno⟩
          (isCountableIn_of_mem_aleph1In hα)
      have hXM := trans hR hX
      have hed := apply_mem_codomain hef hα
      obtain ⟨a, ha, hai⟩ := exists_infinite_inter hXM hXi (hDi _ hed).2
      have haM := trans (trans hD hed) ha
      obtain ⟨Y, hY, hYs, hYi, hYd⟩ := exists_split_of_isInfiniteSubOmega (inter_mem hXM haM) hai
      have hYX : Y ⊆ X := fun i hi ↦ (ZFSet.mem_inter.mp (hYs hi)).1
      refine ⟨Y, hY, hYi, ⟨_, hed, pair_apply_mem (isFunction_of_isFunc hef)
        ((dom_eq_of_isFunc hef).symm ▸ hα), a, ha, fun i hi ↦ (ZFSet.mem_inter.mp (hYs hi)).2⟩,
        fun β hβ c _ hc ↦ ?_⟩
      obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hrf) hc
      refine ⟨(AlmostSubset.of_subset hYX).trans (hXr β hβ) hYi.1, fun h ↦ ?_⟩
      obtain ⟨N, hN, hNY⟩ := (hXr β hβ).trans h hXi.1
      obtain ⟨i, hi, hNi⟩ := hYd.2 N hN
      obtain ⟨hiX, hiY⟩ := ZFSet.mem_sdiff.mp hi
      exact hiY (hNY i (ZFSet.mem_inter.mp hiX).1 hNi)
  obtain ⟨hTM, hTf⟩ := (mem_funsIn h1 hR).mp hT
  have hpair {β : ZFSet.{u}} (hβ : β ∈ aleph1In M) : ZFSet.pair β (apply T β) ∈ T :=
    pair_apply_mem (isFunction_of_isFunc hTf) ((dom_eq_of_isFunc hTf).symm ▸ hβ)
  obtain ⟨S, hS, hSi, hST⟩ : ∃ S ∈ R, IsInfiniteSubOmega S ∧
      ∀ α ∈ aleph1In M, AlmostSubset S (apply T α) := by
    by_contra! hno
    exact ht ⟨T, hTM, ho, hTf, fun α hα ↦ (hstep α hα).1, fun α hα β hβ hαβ ↦
      (hstep β hβ).2.2 α hαβ _ (apply_mem_codomain hTf hα)
        (mem_restrict.mpr ⟨hpair hα, α, hαβ, _, rfl⟩), hno⟩
  refine ⟨S, trans hR hS, hSi, fun d hd ↦ ?_⟩
  obtain ⟨α, hα, hαd⟩ := hes d hd
  obtain ⟨-, ⟨d', -, hd', a, ha, hTa⟩, -⟩ := hstep α hα
  obtain rfl := (isFunction_of_isFunc hef).2 α d d' hαd hd'
  exact ⟨a, ha, (hST α hα).trans (.of_subset hTa) hSi.1⟩

end TopologyByExample.Forcing
