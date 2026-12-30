/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import Mathlib.Order.Filter.Ultrafilter.Cardinality

/-!
# TBE-OP-8996: no separable countable dense homogeneous space contains `βℕ`

The catalogue asks for a topological space that contains a copy of `βℕ`, is countable dense
homogeneous and is separable. There is none; no separation axiom on the ambient space is needed.
If `f : βℕ → X` is an embedding, `D` is a countable dense subset of `X` and `C` is the set of
principal ultrafilters, choose for each `y ∈ βℕ` an autohomeomorphism `h_y` of `X` carrying
`D ∪ f(C) ∪ {f y}` onto `D`. The pair formed by `h_y ∘ f` on `C` and `h_y (f y)` determines `y`,
so `βℕ` has at most continuum many points, which is false.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.TbeOp8996

open Set Cardinal TopologicalSpace Topology TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined

/-- The catalogue proposition TBE-OP-8996 is false. -/
theorem disproved : ¬ Curated100Frontier8996 := by
  rintro ⟨X, _, hβ, hcdh, hsep⟩
  obtain ⟨f, hf⟩ := hβ.out
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense X
  set C : Set (Ultrafilter ℕ) := range pure with hC
  have hCc : C.Countable := countable_range _
  have hCd : Dense C := denseRange_pure
  have hmove : ∀ y : Ultrafilter ℕ, ∃ h : X ≃ₜ X, h '' (D ∪ f '' C ∪ {f y}) = D := fun y =>
    hcdh.out _ D ((hDc.union (hCc.image f)).union (countable_singleton _))
      (hDd.mono (subset_union_left.trans subset_union_left)) hDc hDd
  choose h hh using hmove
  have hmem : ∀ y, ∀ x ∈ D ∪ f '' C ∪ {f y}, h y x ∈ D := fun y x hx =>
    (hh y).subset (mem_image_of_mem _ hx)
  let code : Ultrafilter ℕ → (C → D) × D := fun y =>
    (fun c => ⟨h y (f c), hmem y _ (Or.inl (Or.inr (mem_image_of_mem f c.property)))⟩,
      ⟨h y (f y), hmem y _ (Or.inr rfl)⟩)
  have hcode : Function.Injective code := by
    intro y z hyz
    have h1 : ∀ c ∈ C, h y (f c) = h z (f c) := fun c hc =>
      congrArg Subtype.val (congrFun (congrArg Prod.fst hyz) ⟨c, hc⟩)
    have h2 : h y (f y) = h z (f z) := congrArg (fun p => (p.2 : X)) hyz
    let g : X ≃ₜ X := (h y).trans (h z).symm
    have hgC : ∀ c ∈ C, g (f c) = f c := fun c hc => by
      simp [g, h1 c hc]
    have hgy : g (f y) = f z := by
      simp [g, h2]
    let S : Set (Ultrafilter ℕ) := insert y C
    have hrange : ∀ s : S, ∃ t, f t = g (f s) := by
      rintro ⟨s, rfl | hs⟩
      · exact ⟨z, hgy.symm⟩
      · exact ⟨s, (hgC s hs).symm⟩
    choose k hk using hrange
    have hkc : Continuous k := by
      rw [hf.isInducing.continuous_iff, show f ∘ k = fun s : S => g (f s) from funext hk]
      exact g.continuous.comp (hf.continuous.comp continuous_subtypeVal)
    have hdense : Dense ((↑) ⁻¹' C : Set S) := by
      rw [Subtype.dense_iff]
      intro s _
      rw [Subtype.image_preimage_coe, inter_eq_right.2 (subset_insert y C)]
      exact hCd s
    have hkval : k = (↑) := by
      refine Continuous.ext_on hdense hkc continuous_subtypeVal fun s hs => ?_
      exact hf.injective ((hk s).trans (hgC _ hs))
    have hky : k ⟨y, mem_insert y C⟩ = y := congrFun hkval _
    have hkz : k ⟨y, mem_insert y C⟩ = z := hf.injective ((hk _).trans hgy)
    exact hky.symm.trans hkz
  have : Countable C := hCc.to_subtype
  have : Countable D := hDc.to_subtype
  have hle : #((C → D) × D) ≤ 𝔠 := by
    have hD : #D ≤ ℵ₀ := mk_le_aleph0
    have hCD : #(C → D) ≤ 𝔠 := by
      rw [← power_def, ← aleph0_power_aleph0]
      have : Nonempty D := ⟨(code (pure 0)).2⟩
      exact (power_le_power_right hD).trans
        (power_le_power_left aleph0_ne_zero mk_le_aleph0)
    rw [mk_prod, lift_id, lift_id]
    exact (mul_le_mul' hCD (hD.trans aleph0_le_continuum)).trans_eq continuum_mul_self
  have hbig : #(Ultrafilter ℕ) ≤ 𝔠 := (mk_le_of_injective hcode).trans hle
  rw [mk_ultrafilter_of_infinite, mk_nat, two_power_aleph0] at hbig
  exact absurd hbig (not_le.2 (cantor 𝔠))

end TopologyByExample.OpenProblems.Resolved.TbeOp8996
