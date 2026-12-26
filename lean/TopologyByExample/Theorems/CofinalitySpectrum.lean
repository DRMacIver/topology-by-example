/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CofinalitySpectrum.Critical

/-!
# The cofinality spectrum theorem

For the distinguished orders in a cofinality spectrum problem, the set of pairs of cut
cofinalities whose sum is smaller than the treetop cardinal is empty. The proof uses the
two-sorted families of points and words in the expanded model. Pseudofiniteness is required
only for the reduct to these sorts with the order, projections, length and evaluation.
The distinguished orders here are nontrivial as in Convention 2.6.

See Malliaris and Shelah, *Cofinality spectrum theorems in model theory, set theory
and general topology*, Definitions 2.3 and 2.8–2.10 and Theorem 9.1.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.CofinalitySpectrum

universe u v

open Set Cardinal

variable {A : Type v} [Nonempty A] {X : A → Type u} [∀ a, LinearOrder (X a)]
  [∀ a, BoundedOrder (X a)] {M : Language X}

/-- Interpolate any two separated sets, each of size less than the treetop cardinal. -/
theorem interpolation (h : M.ESTT) (a : A) : Below (X a) M.treetop :=
  interpolate_all X (h.hasTrees (fun _ hk ↦ h.treetop_least.2 hk)) a

/-- The cofinality spectrum theorem of Malliaris and Shelah. -/
theorem spectrum_empty (h : M.ESTT) : cuts X M.treetop = ∅ :=
  cuts_empty X (h.hasTrees (fun _ hk ↦ h.treetop_least.2 hk))

/-- The sum of the cofinalities of any cut bounds the treetop cardinal from above. -/
theorem treetop_le_cut (h : M.ESTT) {a : A} {κ μ : Cardinal.{u}}
    (hc : HasCut (X a) κ μ) : M.treetop ≤ κ + μ := by
  by_contra! hlt
  have hm : (κ, μ) ∈ cuts X M.treetop := ⟨hlt, a, hc⟩
  rw [spectrum_empty h] at hm
  exact hm

end TopologyByExample.CofinalitySpectrum
