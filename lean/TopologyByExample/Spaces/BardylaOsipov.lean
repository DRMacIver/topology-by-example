/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BardylaOsipov
public import TopologyByExample.Theorems.GridProperties

/-!
# The regular κ-bounded Bardyla–Osipov space

For κ = ℵ₀ this is an infinite ω-bounded regular T₁ space on which
all continuous real-valued functions are constant.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

noncomputable section

open Cardinal

namespace TopologyByExample.BardylaOsipov

open Cardinals

variable (κ : Cardinal.{0})

/-- The κ-bounded space built from the deleted plank and its double Jones space.
Finite bounds use the countable case. -/
def Space : Type := (construction (le_max_right κ ℵ₀)).carrier

instance : TopologicalSpace (Space κ) := (construction (le_max_right κ ℵ₀)).topology

instance : Infinite (Space κ) := (construction (le_max_right κ ℵ₀)).infinite

instance : RegularSpace (Space κ) := (construction (le_max_right κ ℵ₀)).regular

instance : T1Space (Space κ) := (construction (le_max_right κ ℵ₀)).t1

/-- Closures of subsets of cardinality at most κ are compact. -/
theorem kappaBounded : KappaBounded κ (Space κ) :=
  fun s hs ↦ (construction (le_max_right κ ℵ₀)).bounded s (hs.trans (le_max_left _ _))

/-- In particular all countable subsets have compact closure. -/
theorem omegaBounded (s : Set (Space κ)) (hs : s.Countable) : IsCompact (closure s) :=
  (construction (le_max_right κ ℵ₀)).bounded s
    ((le_aleph0_iff_set_countable.2 hs).trans (le_max_right _ _))

instance : CountablyCompactSpace (Space κ) :=
  KappaBounded.countablyCompactSpace (le_max_right κ ℵ₀)
    (construction (le_max_right κ ℵ₀)).bounded

/-- Every continuous map into a T₁ space of pseudocharacter at most κ
takes the same value at any two points. -/
theorem apply_eq_apply {R : Type} [TopologicalSpace R] [T1Space R]
    (hR : pseudocharacter R ≤ max κ ℵ₀) (f : Space κ → R) (hf : Continuous f)
    (x y : Space κ) : f x = f y :=
  (construction (le_max_right κ ℵ₀)).constant R hR f hf x y

/-- On the countably bounded example all continuous maps to T₁ spaces of
countable pseudocharacter are constant. -/
theorem countable_apply_eq_apply {R : Type} [TopologicalSpace R] [T1Space R]
    (hR : pseudocharacter R ≤ ℵ₀) (f : Space ℵ₀ → R) (hf : Continuous f)
    (x y : Space ℵ₀) : f x = f y :=
  apply_eq_apply ℵ₀ (hR.trans (le_max_left _ _)) f hf x y

instance : StronglyConnectedSpace (Space κ) where
  apply_eq_apply f := apply_eq_apply κ
    ((pseudocharacter_eq_aleph0_iff.2 fun _ ↦ isClosed_singleton.isGδ).trans_le
      (le_max_right _ _)) f f.continuous

/-- The list space already contains at least two points. -/
theorem not_subsingleton : ¬ Subsingleton (Space κ) := not_subsingleton_iff_nontrivial.mpr
  inferInstance

end TopologyByExample.BardylaOsipov

end
