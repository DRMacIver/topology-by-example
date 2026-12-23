/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.EfimovSplitting.FreeTower
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.PrincipleRules
import all TopologyByExample.OpenProblems.Conditional.EfimovSplittingAleph

/-!
# Topological properties of universes: small splitting families and `I`

The principle `SL` says that there is a cardinal `κ` with `𝔰 ≤ κ < 𝔠` and `cf([κ]^ω, ⊆) ≤ κ`. It
refutes the statement `I`. The theorems are the rules of `notes/forcing/universe-principles.yaml`
which mention `SL`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal

namespace TopologyByExample.UniversePrinciple

open CardinalCharacteristics UniverseProperty EfimovSplitting

/-- Some cardinal `κ` with `𝔰 ≤ κ < 𝔠` has a set of at most `κ` countable subsets which is cofinal
in all its countable subsets. -/
@[expose] def SL : Prop :=
  ∃ κ : Cardinal.{0}, splittingNumber ≤ κ ∧ κ < 𝔠 ∧ CofinalCountable κ

/-- Rule `SL => ~I`. -/
theorem SL_imp_not_I (h : SL) : ¬I :=
  have ⟨_, hs, hc, hκ⟩ := h
  not_trilemma hs hκ hc

/-- Rule `D, ~BN => SL`. -/
theorem D_and_not_BN_imp_SL (hd : D) (hb : ¬BN) : SL :=
  ⟨ℵ₁, (D_iff.mp hd).le, aleph_one_le_continuum.lt_of_ne' fun h ↦ hb (BN_iff.mpr h),
    by exact_mod_cast cofinalCountable_aleph 1⟩

/-- Use ℵ₂ itself for the intermediate cardinal when its power is small. -/
theorem S2_and_P2_imp_SL (hs : splittingNumber ≤ ℵ_ 2)
    (hp : (2 : Cardinal.{0}) ^ ℵ_ 2 ≤ 𝔠) : SL :=
  ⟨ℵ_ 2, hs, (cantor _).trans_le hp, by exact_mod_cast cofinalCountable_aleph 2⟩

/-- Rule `BN => ~SL`. -/
theorem BN_imp_not_SL (h : BN) : ¬SL := fun ⟨_, hs, hc, _⟩ ↦
  ((aleph_one_le_splittingNumber.trans hs).trans_lt hc).ne' (BN_iff.mp h)

/-- Rule `C2, ~D => ~SL`. -/
theorem C2_and_not_D_imp_not_SL (h : C2) (hd : ¬D) : ¬SL := fun ⟨κ, hs, hc, _⟩ ↦ by
  have h1 : ℵ₁ < κ := (aleph_one_le_splittingNumber.lt_of_ne' fun h ↦ hd (D_iff.mpr h)).trans_le hs
  rw [h, ← one_add_one_eq_two, ← succ_aleph, Order.lt_succ_iff] at hc
  exact h1.not_ge hc

end TopologyByExample.UniversePrinciple
