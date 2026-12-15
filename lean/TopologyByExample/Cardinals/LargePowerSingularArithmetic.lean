/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.LargePowerSingularSCH
public import TopologyByExample.Cardinals.LargePowerSingularFamily
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Density at the first singular cardinal

Below ℵ_ω every uncountable cardinal is regular. The bounded sequence
argument therefore applies without extra cardinal arithmetic. A
first-countable Hausdorff space of size above the continuum and at most
ℵ_ω has density equal to its cardinality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal Set

namespace TopologyByExample.Cardinals

/-- All countable powers below a cardinal in this range stay below it. -/
theorem countable_power_lt_of_le_alephOmega {μ : Cardinal.{0}} (hc : 𝔠 < μ)
    (hm : μ ≤ aleph.{0} Ordinal.omega0) {κ : Cardinal.{0}} (hk : κ < μ) :
    κ ^ ℵ₀ < μ := by
  rcases le_or_gt κ 𝔠 with h | h
  · exact lt_of_le_of_lt ((power_le_power_right h).trans_eq continuum_power_aleph0) hc
  have hr {ν : Cardinal.{0}} (hn : 𝔠 < ν) (hnk : ν ≤ κ) : ℵ₀ < ν.ord.cof := by
    have hreg : ν.IsRegular := IsRegular.of_not_isSingular (aleph0_le_continuum.trans hn.le)
      (fun hs ↦ (hnk.trans_lt hk).not_ge (hm.trans hs.aleph_omega0_le))
    rw [hreg.cof_ord]
    exact aleph0_lt_continuum.trans hn
  exact lt_of_le_of_lt ((countable_power_le_of_singular h
    (fun _ hn hnk he ↦ ((hr hn hnk).ne' he).elim)).2 (hr h le_rfl)) hk

theorem countable_power_lt_alephOmega (hc : (𝔠 : Cardinal.{0}) < aleph.{0} Ordinal.omega0)
    {κ : Cardinal.{0}} (hk : κ < aleph.{0} Ordinal.omega0) :
    κ ^ ℵ₀ < aleph.{0} Ordinal.omega0 :=
  countable_power_lt_of_le_alephOmega hc le_rfl hk

/-- In this range Pospíšil's bound determines density exactly. -/
theorem density_eq_card_of_le_alephOmega (X : Type) [TopologicalSpace X] [T2Space X]
    (hχ : character X = ℵ₀) (hc : 𝔠 < card X) (hm : card X ≤ aleph.{0} Ordinal.omega0) :
    density X = card X := by
  refine le_antisymm (density_le_card X) (le_of_not_gt fun hd ↦ ?_)
  have hs := card_le_density_pow_character X
  rw [hχ] at hs
  exact (countable_power_lt_of_le_alephOmega hc hm hd).not_ge hs

/-- Simultaneous high splits and the level bounds persist upon restriction. -/
theorem SingularTests.Family.restrict {ν μ : Cardinal.{0}} (f : SingularTests.Family ν)
    (hm : μ ≤ ν) : Nonempty (SingularTests.Family μ) := by
  obtain ⟨S, hS⟩ := le_mk_iff_exists_set.mp (hm.trans_eq f.mk_B.symm)
  let B := Subtype.val '' S
  have hs : B ⊆ f.B := image_subset_iff.mpr (fun b _ ↦ b.property)
  let e : B ↪ f.B := Set.embeddingOfSubset _ _ hs
  refine ⟨f.color, B, (mk_image_eq_of_injOn _ _ Subtype.val_injective.injOn).trans hS, ?_, ?_⟩
  · intro i
    refine le_trans (mk_le_mk_of_subset ?_) (f.prefixes i)
    rintro _ ⟨b, rfl⟩
    exact ⟨e b, rfl⟩
  · intro J _ E hE n
    let g (x : J → B) : J → f.B := fun j ↦ e (x j)
    have hi : Function.Injective g := fun _ _ h ↦ funext (fun j ↦ e.injective (congrFun h j))
    have hlarge : aleph 1 < #(g '' E) := by rwa [mk_image_eq_of_injOn _ _ hi.injOn]
    obtain ⟨_, ⟨x, hx, rfl⟩, _, ⟨y, hy, rfl⟩, hne, hh⟩ := f.rich _ hlarge n
    exact ⟨x, hx, y, hy, fun h ↦ hne (congrArg g h), hh⟩

assert_standard_axioms density_eq_card_of_le_alephOmega
assert_standard_axioms SingularTests.Family.restrict

end TopologyByExample.Cardinals
