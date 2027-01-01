/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import Mathlib.MeasureTheory.Constructions.Polish.Basic
public import Mathlib.Topology.MetricSpace.PiNat
import Mathlib.Tactic.Choose

/-!
# Countable ranks for a coanalytic family

This proof adapts the private rank construction in `OpenProblems/Resolved/TbeOp2034`,
written by Codex under the direction of Deklan Webster. We use only the countable
ordinals and closed schemes and make no imports from the catalogue.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set MeasureTheory PiNat

namespace TopologyByExample.LiphamComplexity
namespace Rank

variable {Y : Type*} (F : List ℕ → Set Y)

private noncomputable def failsAt : OmegaOne → List ℕ → Set Y :=
  wellFounded_lt.fix (C := fun _ : OmegaOne ↦ List ℕ → Set Y) fun α rec s ↦
    (F s)ᶜ ∪ ⋂ k : ℕ, ⋃ β : Iio α, rec β.val β.property (k :: s)

private theorem unfold_failsAt (α : OmegaOne) (s : List ℕ) :
    failsAt F α s = (F s)ᶜ ∪ ⋂ k : ℕ, ⋃ β : Iio α, failsAt F β.val (k :: s) := by
  unfold failsAt
  rw [WellFounded.fix_eq]

private theorem measurable_failsAt [MeasurableSpace Y] (hf : ∀ s, MeasurableSet (F s))
    (α : OmegaOne) (s : List ℕ) : MeasurableSet (failsAt F α s) := by
  induction α using WellFoundedLT.induction generalizing s with
  | ind α ih =>
    have : Countable (Iio α) := OmegaOne.countable_Iio α
    rw [unfold_failsAt]
    exact (hf s).compl.union (MeasurableSet.iInter fun k ↦
      MeasurableSet.iUnion fun β ↦ ih _ β.property (k :: s))

private theorem survives_iff (y : Y) :
    (∀ α, y ∉ failsAt F α []) ↔ ∃ z : ℕ → ℕ, ∀ n, y ∈ F (res z n) := by
  constructor
  · intro h
    let T (s : List ℕ) := ∀ α, y ∉ failsAt F α s
    have step (s) (hs : T s) : ∃ k, T (k :: s) := by
      by_contra hbad
      unfold T at hbad
      push Not at hbad
      choose b hb using hbad
      obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable (countable_range b)
      obtain ⟨δ, hδ⟩ := exists_gt γ
      apply hs δ
      rw [unfold_failsAt]
      exact Or.inr (mem_iInter.mpr fun k ↦ mem_iUnion.mpr
        ⟨⟨b k, (hγ (mem_range_self k)).trans_lt hδ⟩, hb k⟩)
    choose! child hc using step
    let q : ℕ → List ℕ := Nat.rec [] (fun _ s ↦ child s :: s)
    let z (n : ℕ) := child (q n)
    have hq (n : ℕ) : res z n = q n ∧ T (q n) := by
      induction n with
      | zero => exact ⟨rfl, h⟩
      | succ n ih =>
        refine ⟨?_, hc _ ih.2⟩
        rw [res_succ, ih.1]
    refine ⟨z, fun n ↦ ?_⟩
    rw [(hq n).1]
    exact of_not_not fun hn ↦ (hq n).2 ⊥ (by rw [unfold_failsAt]; exact Or.inl hn)
  · rintro ⟨z, hz⟩
    suffices ∀ α n, y ∉ failsAt F α (res z n) from fun α ↦ this α 0
    intro α
    induction α using WellFoundedLT.induction with
    | ind α ih =>
      intro n
      rw [unfold_failsAt]
      rintro (hn | hn)
      · exact hn (hz n)
      obtain ⟨β, hb⟩ := mem_iUnion.mp (mem_iInter.mp hn (z n))
      exact ih β.val β.property (n + 1) (by rwa [res_succ])

/-- A coanalytic subset of a Polish space is covered exactly by a family of analytic
subsets indexed by the countable ordinals. -/
theorem cover [TopologicalSpace Y] [PolishSpace Y] {S : Set Y} (hs : AnalyticSet Sᶜ) :
    ∃ A : OmegaOne → Set Y, (∀ α, AnalyticSet (A α)) ∧ ⋃ α, A α = S := by
  borelize Y
  obtain ⟨P, _, _, g, hg, he⟩ := analyticSet_iff_exists_polishSpace_range.mp hs
  rcases isEmpty_or_nonempty P with hp | hp
  · rw [range_eq_empty] at he
    refine ⟨fun _ ↦ univ, fun _ ↦ isClosed_univ.analyticSet, ?_⟩
    rw [iUnion_const, ← compl_compl S, ← he, compl_empty]
  obtain ⟨p, hpc, hps⟩ := PolishSpace.exists_nat_nat_continuous_surjective P
  let f := g ∘ p
  have hf : Continuous f := hg.comp hpc
  have hr : range f = Sᶜ := (hps.range_comp g).trans he
  let F (s : List ℕ) := closure (f '' {u | res u s.length = s})
  refine ⟨fun α ↦ failsAt F α [], fun α ↦
    (measurable_failsAt F (fun _ ↦ isClosed_closure.measurableSet) α []).analyticSet, ?_⟩
  apply compl_injective
  ext y
  rw [← hr, mem_compl_iff, mem_iUnion, not_exists, survives_iff]
  constructor
  · rintro ⟨z, hz⟩
    refine ⟨z, ?_⟩
    by_contra h
    obtain ⟨U, V, hu, hv, hzU, hyV, hd⟩ := t2_separation h
    obtain ⟨_, ⟨w, n, rfl⟩, hzw, hsub⟩ :=
      (isTopologicalBasis_cylinders fun _ ↦ ℕ).exists_subset_of_mem_open
        (show z ∈ f ⁻¹' U from hzU) (hu.preimage hf)
    rw [← mem_cylinder_iff_eq.mp hzw, cylinder_eq_res] at hsub
    have hn := hz n
    unfold F at hn
    rw [res_length] at hn
    obtain ⟨x, hx, hx'⟩ := mem_closure_iff.mp hn V hv hyV
    exact disjoint_left.mp hd (image_subset_iff.mpr hsub hx') hx
  · rintro ⟨z, rfl⟩
    exact ⟨z, fun n ↦ subset_closure ⟨z, congrArg (res z) (res_length z n), rfl⟩⟩

end Rank
end TopologyByExample.LiphamComplexity
