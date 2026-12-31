/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsCountable
public import TopologyByExample.Theorems.FrechetAlpha
public import TopologyByExample.Theorems.AlphaGroupSelection

/-!
# Testing Fréchet–Urysohn selection on finite subproducts

At stage n choose a sequence from the nth set that converges on the first
n coordinates. Fill the remaining coordinates with those of the target.
An α₄ diagonal still converges when the original coordinates are restored.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.Alpha

variable {I : Type*} [Countable I] {Y : I → Type*} [∀ i, TopologicalSpace (Y i)]

/-- If a countable product has α₄ and its finite subproducts are Fréchet–Urysohn,
then the product is strongly Fréchet–Urysohn. -/
theorem strong_of_finite_subproducts (h : Space .four (∀ i, Y i))
    (hf : ∀ J : Set I, J.Finite → FrechetUrysohnSpace (∀ i : J, Y i)) :
    StronglyFrechetUrysohn (∀ i, Y i) := by
  intro A x hd hx
  obtain ⟨c, hc⟩ := Countable.exists_injective_nat I
  let J (n : ℕ) := c ⁻¹' Iic n
  let proj (n : ℕ) (y : ∀ i, Y i) (i : J n) := y i
  have ha (n) : ∃ u : ℕ → ∀ i, Y i, (∀ k, u k ∈ A n) ∧
      Tendsto (proj n ∘ u) atTop (𝓝 (proj n x)) := by
    have hp : Continuous (proj n) := continuous_pi fun i ↦ continuous_apply i.val
    have hy := mem_closure_image hp.continuousAt (hx n)
    obtain ⟨v, hv, ht⟩ := (hf (J n) ((finite_Iic n).preimage hc.injOn)).closure_subset_seqClosure
      _ hy
    choose u hu he using hv
    exact ⟨u, hu, (show proj n ∘ u = v from funext he).symm ▸ ht⟩
  choose u hu ht using ha
  let v (n k : ℕ) (i : I) := if c i ≤ n then u n k i else x i
  have hv (n) : Tendsto (v n) atTop (𝓝 x) := by
    refine tendsto_pi_nhds.mpr fun i ↦ ?_
    by_cases hi : c i ≤ n
    · simpa only [v, ite_eq_left hi, proj, Function.comp_apply] using
        tendsto_pi_nhds.mp (ht n) ⟨i, hi⟩
    simp only [v, ite_eq_right hi]
    exact tendsto_const_nhds
  obtain ⟨r, s, hr, hs⟩ := sequence_diagonal hv
  refine StronglyFrechetUrysohn.reindex hd (u := fun n ↦ u (r n) (s n)) hr.tendsto_atTop
    (tendsto_pi_nhds.mpr fun i ↦ ?_) (fun _ ↦ hu _ _)
  exact (tendsto_pi_nhds.mp hs i).congr' ((hr.tendsto_atTop.eventually_ge_atTop (c i)).mono
    fun n hn ↦ ite_eq_left hn)

/-- Countably many α₃ factors with Fréchet–Urysohn finite subproducts suffice. -/
theorem strong_pi_three (h : ∀ i, Space .three (Y i))
    (hf : ∀ J : Set I, J.Finite → FrechetUrysohnSpace (∀ i : J, Y i)) :
    StronglyFrechetUrysohn (∀ i, Y i) :=
  strong_of_finite_subproducts (three_four (three_pi h)) hf

/-- One factor may have only α₄. -/
theorem strong_pi_except (j : I) (hj : Space .four (Y j))
    (h : ∀ i, i ≠ j → Space .three (Y i))
    (hf : ∀ J : Set I, J.Finite → FrechetUrysohnSpace (∀ i : J, Y i)) :
    StronglyFrechetUrysohn (∀ i, Y i) := by
  classical
  apply strong_of_finite_subproducts _ hf
  refine (space_iff ((Homeomorph.piSplitAt j Y).trans (Homeomorph.prodComm _ _))).mpr ?_
  exact three_pi_four_prod (fun i ↦ h i i.property) hj

/-- Countable products with strictly Fréchet–Urysohn finite subproducts
are strictly Fréchet–Urysohn. -/
theorem strict_of_finite_subproducts
    (hf : ∀ J : Set I, J.Finite → StrictlyFrechetUrysohn (∀ i : J, Y i)) :
    StrictlyFrechetUrysohn (∀ i, Y i) := by
  have ha (i : I) : Space .two (Y i) :=
    (space_iff (Homeomorph.piUnique fun j : ({i} : Set I) ↦ Y j)).mp
      (hf {i} (finite_singleton _)).alphaTwo
  have := two_pi ha
  have := (strong_pi_three (fun i ↦ two_three (ha i))
    (fun J hJ ↦ (hf J hJ).strong.frechet)).frechet
  exact StrictlyFrechetUrysohn.of_alphaTwo

end TopologyByExample.Alpha
