/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.ReR

public section

/-! # The end of Part B, XIX: `PartB'` from `Deliver`; the hypothesis structures of ReI-ReR can be satisfied

`Pce` for the pieces of the example `Toy.exists_side`; `Nst` and `Stp` for round disks; `Lv` and `Lm` for the identity and one parameter.

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open MLC.Cusp MLC.PBw

noncomputable section
namespace MLC.Re
open MLC.HC MLC.FinOrb MLC.Rd MLC.Gehr
open MLC.Btt (Rb)
open NoWanderingDomains

/-- **the final step of Part B**: only `Deliver` is left -/
theorem partB'_of_deliver (hD : Deliver) : PartB' := partB'_of end_holds hD

variable {c : ℂ} {n : ℕ → ℕ} {l b : ℕ} {Q : Cmb} {r Λ R C δ₀ : ℝ}

/-- `Nst` for one disk in one disk -/
example : Nst (A := Unit) (M := Unit) (fun _ => ()) 2 2 (fun _ => Homeomorph.refl ℂ) fun _ => scl 8 (by norm_num) (Homeomorph.refl ℂ) :=
  ⟨by norm_num, le_rfl, fun a b h => absurd (Subsingleton.elim a b) h, fun a b h => absurd (Subsingleton.elim a b) h, fun _ z hz => by
    rw [scl_norm (by norm_num)] at hz; simp only [Homeomorph.refl_apply] at hz ⊢; linarith⟩

/-- `Lv` for the identity and depth `0` -/
example (hc : c ∈ M) (S : Side c n l Q r Λ R C δ₀) (hQ : Q.Ok n l b δ₀) (hr : 1 < r) (hΛ : r ≤ Λ) (j : ℕ) : Lv S S 2 j (Homeomorph.refl ℂ) :=
  ⟨fun i _ z _ => by simp, fun z _ => ⟨univ, mem_univ _, Str.of_hol isOpen_univ differentiableOn_id (injOn_id _)⟩, fun _ _ _ => rfl, fun κ hκ => by
    obtain ⟨h1, -, -, h2, -⟩ := nu_fac hc S hQ hr hΛ j κ hκ
    exact lnd_refl h1 fun t ht => (h2 t (Ico_subset_Icc_self ht)).2⟩

end MLC.Re
