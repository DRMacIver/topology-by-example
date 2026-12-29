/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfileGapWords
import Mathlib.Tactic

/-!
# An open set separated from each jump word

For a triple of terms retain just those ordinals where none is low.
When there are only finitely many such ordinals the three term tests
and vanishing of the retained jump tests form an open condition.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.FreeMoscow

@[expose] public noncomputable section


/-- Ordinals where none of the three terms is low. -/
def exceptional (a b c : Term) : Set OmegaOne :=
  {p | a.1.f p ≤ a.2 ∧ b.1.f p ≤ b.2 ∧ c.1.f p ≤ c.2}

variable {G : Type} [Group G] [TopologicalSpace G] {ι : X → G}

namespace Tests

variable (T : Tests ι)

/-- The union of the open conditions obtained from all eligible triples. -/
def region : Set G :=
  {g | ∃ a b c : Term, (exceptional a b c).Finite ∧
    T.term a g = unitZ ∧ T.term b g = unitZ ∧ T.term c g = unitZ ∧
    ∀ p ∈ exceptional a b c, T.edge p g = 1}

theorem isOpen_region : IsOpen T.region := by
  refine isOpen_iff_mem_nhds.mpr ?_
  rintro g ⟨a, b, c, hf, ha, hb, hc, he⟩
  have ht (d : Term) : ∀ᶠ x in 𝓝 g, T.term d x = T.term d g :=
    (T.ct d).continuousAt (isOpen_discrete {T.term d g} |>.mem_nhds rfl)
  have hp : ∀ᶠ x in 𝓝 g, ∀ p ∈ exceptional a b c, T.edge p x = 1 :=
    (eventually_all_finite hf).mpr fun p h ↦
      (T.ce p).continuousAt (isOpen_discrete {1} |>.mem_nhds (he p h))
  filter_upwards [ht a, ht b, ht c, hp] with x h₁ h₂ h₃ hx
  exact ⟨a, b, c, hf, h₁.trans ha, h₂.trans hb, h₃.trans hc, hx⟩

theorem gap_outside (h : Extends ι) (p : OmegaOne) : gap ι p ∉ closure T.region := by
  have he : ∀ᶠ g in 𝓝 (gap ι p), T.edge p g = unitZ :=
    (T.ce p).continuousAt (isOpen_discrete {unitZ} |>.mem_nhds (T.edge_gap p))
  intro hn
  obtain ⟨g, ⟨hg, hs⟩, a, b, c, _, ha, hb, hc, hf⟩ :=
    mem_closure_iff_nhds.mp hn _ (inter_mem he (T.zero_low h p))
  have hd (d : Term) (hm : T.term d g = unitZ) : d.1.f p ≤ d.2 :=
    le_of_not_gt fun hlt ↦ unit_ne (hm.symm.trans (hs d hlt))
  exact unit_ne (hg.symm.trans (hf p ⟨hd a ha, hd b hb, hd c hc⟩))

theorem inside {a b c : Term} (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c)
    (hf : (exceptional a b c).Finite) :
    word ι a * word ι b * word ι c ∈ T.region := by
  refine ⟨a, b, c, hf, ?_, ?_, ?_, fun p _ ↦ ?_⟩ <;>
    simp [T.term_word, T.edge_word, hab, hac, hbc, hab.symm, hac.symm, hbc.symm]

end Tests

variable [IsTopologicalGroup G]

theorem tendsto_word (hi : Continuous ι) (l : Label) :
    Tendsto (fun n ↦ word ι (l, n)) atTop (𝓝 1) := by
  have hr : Continuous (row l) := continuous_const.prodMk (continuous_const.prodMk continuous_id)
  have ht := (OnePoint.continuous_iff_from_nat _).mp (hi.comp hr)
  have he := ht.mul (tendsto_const_nhds (x := (ι (row l OnePoint.infty))⁻¹))
  simp only [comp_apply, mul_inv_cancel] at he
  exact he

private theorem triple {V : Set G} (hv : V ∈ 𝓝 1) :
    ∃ W ∈ 𝓝 (1 : G), ∀ x ∈ W, ∀ y ∈ W, ∀ z ∈ W, x * y * z ∈ V := by
  have h : ∀ S ∈ 𝓝 (1 : G), ∃ T ∈ 𝓝 (1 : G), ∀ x ∈ T, ∀ y ∈ T, x * y ∈ S := by
    intro S hs
    have hm : {p : G × G | p.1 * p.2 ∈ S} ∈ 𝓝 (1, 1) :=
      continuous_mul.continuousAt.preimage_mem_nhds (by simpa using hs)
    rw [nhds_prod_eq] at hm
    obtain ⟨T, ht, hT⟩ := mem_prod_self_iff.mp hm
    exact ⟨T, ht, fun x hx y hy ↦ @hT (x, y) ⟨hx, hy⟩⟩
  obtain ⟨A, ha, hA⟩ := h _ hv
  obtain ⟨B, hb, hB⟩ := h _ ha
  exact ⟨A ∩ B, inter_mem ha hb, fun x hx y hy z hz ↦ hA _ (hB _ hx.2 _ hy.2) _ hz.1⟩

theorem Tests.one_inside (T : Tests ι) (hi : Continuous ι) : (1 : G) ∈ closure T.region := by
  refine mem_closure_iff_nhds.mpr fun V hv ↦ ?_
  obtain ⟨W, hw, hm⟩ := triple hv
  have h (l : Label) : ∃ n, word ι (l, n) ∈ W := ((tendsto_word hi l).eventually hw).exists
  choose n hn using h
  obtain ⟨f, g, h, hf⟩ := ulam (fun f ↦ n ⟨0, f⟩) (fun f ↦ n ⟨1, f⟩) (fun f ↦ n ⟨2, f⟩)
  exact ⟨_, hm _ (hn ⟨0, f⟩) _ (hn ⟨1, g⟩) _ (hn ⟨2, h⟩),
    T.inside (by simp) (by simp) (by simp) hf⟩

end

end TopologyByExample.OpenProblems.Resolved.FreeMoscow
