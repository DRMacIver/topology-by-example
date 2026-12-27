/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpOrdinalSteps
import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Pseudoradiality by truncating rational step functions

For a radially closed family, membership of a given function is forced by
agreement up to a countable ordinal. Truncation at any countable ordinal
has countable range, and truncation at the limit of an increasing sequence
agrees on each function with some earlier truncation. We can therefore
find arbitrarily late truncations preserving the family. On these countable
initial segments, sequential closedness suffices to finish.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CpOrdinalSteps

private abbrev Code (a : OmegaOne) := List (↥(Iic a) × ℚ) × ℚ

private def decode (a : OmegaOne) (p : Code a) : Y :=
  let l := p.1.map fun i ↦ (i.1.val, i.2)
  ⟨⟨eval l p.2, continuous_eval l p.2⟩, ⟨l, p.2, rfl⟩⟩

private theorem restrict_eval (a : OmegaOne) (l : List (OmegaOne × ℚ)) (q : ℚ) :
    ∃ t : List (↥(Iic a) × ℚ), ∀ x, eval (t.map (fun i ↦ (i.1.val, i.2))) q x =
      eval l q (min x a) := by
  induction l with
  | nil => exact ⟨[], fun _ ↦ rfl⟩
  | cons p l ih =>
    obtain ⟨b, r⟩ := p
    obtain ⟨t, ht⟩ := ih
    rcases le_or_gt a b with h | h
    · refine ⟨t, fun x ↦ ?_⟩
      rw [eval, ite_eq_left ((min_le_right x a).trans h), ht]
    · refine ⟨(⟨b, h.le⟩, r) :: t, fun x ↦ ?_⟩
      by_cases hx : x ≤ b
      · simp only [List.map_cons, eval, ite_eq_left hx, ht, min_eq_left (hx.trans h.le)]
      · have hm := lt_min (lt_of_not_ge hx) h
        simp only [List.map_cons, eval, ite_eq_right hx, ite_eq_right hm.not_ge]

private theorem code_exists (a : OmegaOne) (f : Y) :
    ∃ p : Code a, ∀ x, (decode a p).val.val x = f.val.val (min x a) := by
  obtain ⟨l, q, hf⟩ := f.property
  obtain ⟨t, ht⟩ := restrict_eval a l q
  refine ⟨(t, q), fun x ↦ ?_⟩
  rw [hf]
  exact ht x

private def cut (a : OmegaOne) (f : Y) : Y :=
  decode a (code_exists a f).choose

private theorem cut_apply (a : OmegaOne) (f : Y) (x : OmegaOne) :
    (cut a f).val.val x = f.val.val (min x a) :=
  (code_exists a f).choose_spec x

private theorem countable_cut (a : OmegaOne) : (range (cut a)).Countable := by
  have : Countable (↥(Iic a)) := (OmegaOne.countable_Iic a).to_subtype
  refine (countable_range (decode a)).mono ?_
  rintro _ ⟨f, rfl⟩
  exact ⟨(code_exists a f).choose, rfl⟩

private theorem match_eval (b : ℕ → OmegaOne) (d : OmegaOne) (hb : ∀ n, b n ≤ d)
    (ht : Tendsto b atTop (𝓝 d)) (l : List (OmegaOne × ℚ)) (q : ℚ) :
    ∃ n, ∀ x, eval l q (min x d) = eval l q (min x (b n)) := by
  induction l with
  | nil => exact ⟨0, fun _ ↦ rfl⟩
  | cons p l ih =>
    obtain ⟨a, r⟩ := p
    rcases le_or_gt d a with h | h
    · obtain ⟨n, hn⟩ := ih
      refine ⟨n, fun x ↦ ?_⟩
      rw [eval, eval, ite_eq_left ((min_le_right x d).trans h),
        ite_eq_left ((min_le_right x (b n)).trans ((hb n).trans h)), hn]
    · obtain ⟨n, hn⟩ := (ht.eventually (isOpen_Ioi.mem_nhds h)).exists
      have hn' : a < b n := hn
      refine ⟨n, fun x ↦ ?_⟩
      by_cases hx : x ≤ a
      · rw [min_eq_left (hx.trans h.le), min_eq_left (hx.trans hn'.le)]
      · simp only [eval, ite_eq_right (lt_min (lt_of_not_ge hx) h).not_ge,
          ite_eq_right (lt_min (lt_of_not_ge hx) hn').not_ge]

private theorem match_cut (b : ℕ → OmegaOne) (d : OmegaOne) (hb : ∀ n, b n ≤ d)
    (ht : Tendsto b atTop (𝓝 d)) (f : Y) : ∃ n, cut d f = cut (b n) f := by
  obtain ⟨l, q, hf⟩ := f.property
  obtain ⟨n, hn⟩ := match_eval b d hb ht l q
  refine ⟨n, Subtype.ext (Subtype.ext (funext fun x ↦ ?_))⟩
  change (cut d f).val.val x = (cut (b n) f).val.val x
  rw [cut_apply, cut_apply, hf, hn]

private theorem mem_of_net {A : Set Y} (hA : IsRadiallyClosed A) {I : Type} [Nonempty I]
    [LinearOrder I] [WellFoundedLT I] {f : I → Y} (hf : ∀ i, f i ∈ A) {y : Y}
    (h : ∀ x, Tendsto (fun i ↦ (f i).val.val x) atTop (𝓝 (y.val.val x))) : y ∈ A := by
  have hi : IsInducing (Subtype.val : CpSpace OmegaOne → OmegaOne → ℝ) := ⟨rfl⟩
  have ht : Tendsto f atTop (𝓝 y) :=
    tendsto_subtype_rng.mpr (hi.tendsto_nhds_iff.mpr (tendsto_pi_nhds.mpr h))
  obtain ⟨S', h1, h2, h3, h4, h5⟩ := exists_wellOrdered_subset_of_net hf ht
  exact hA S' h1 h2 h3 y h4 h5

private theorem agreement {A : Set Y} (hA : IsRadiallyClosed A) (f : Y) :
    ∃ a : OmegaOne, ∀ g ∈ A, (∀ x ≤ a, g.val.val x = f.val.val x) → f ∈ A := by
  by_contra! h
  choose g hg he hh using h
  apply hh ⊥
  refine mem_of_net hA hg fun x ↦ tendsto_const_nhds.congr' ?_
  filter_upwards [eventually_ge_atTop x] with i hi
  exact (he i x hi).symm

private theorem preserved {A : Set Y} (hA : IsRadiallyClosed A) (a : OmegaOne) :
    ∃ d ≥ a, ∀ f ∈ A, cut d f ∈ A := by
  choose γ hγ using agreement hA
  have step (b : OmegaOne) : ∃ c > b, ∀ f : Y, γ (cut b f) ≤ c := by
    obtain ⟨c, hc⟩ := OmegaOne.bddAbove_of_countable ((countable_cut b).image γ)
    obtain ⟨e, he⟩ := exists_gt b
    exact ⟨max e c, he.trans_le (le_max_left _ _),
      fun f ↦ (hc (mem_image_of_mem γ (mem_range_self f))).trans (le_max_right _ _)⟩
  choose s hs hγs using step
  let b : ℕ → OmegaOne := fun n ↦ Nat.rec a (fun _ x ↦ s x) n
  have hm : StrictMono b := strictMono_nat_of_lt_succ fun n ↦ hs (b n)
  have hbdd := OmegaOne.bddAbove_of_countable (countable_range b)
  let d := ⨆ n, b n
  have hb (n) : b n ≤ d := le_ciSup hbdd n
  refine ⟨d, hb 0, fun f hf ↦ ?_⟩
  obtain ⟨n, hn⟩ := match_cut b d hb (tendsto_atTop_ciSup hm.monotone hbdd) f
  have hle : γ (cut d f) ≤ d := by
    rw [hn]
    exact (hγs (b n) f).trans (hb (n + 1))
  refine hγ (cut d f) f hf fun x hx ↦ ?_
  rw [cut_apply, min_eq_left (hx.trans hle)]

/-- Every radially closed subfamily of the rational step functions is closed. -/
public theorem radial : IsPseudoradialSpace Y := by
  intro A hA
  refine isClosed_of_closure_subset fun f hf ↦ ?_
  obtain ⟨a, ha⟩ := agreement hA f
  obtain ⟨d, hd, hcut⟩ := preserved hA a
  refine ha (cut d f) ?_ fun x hx ↦ ?_
  · have : Countable (↥(Iic d)) := (OmegaOne.countable_Iic d).to_subtype
    let r (g : Y) (x : Iic d) := g.val.val x.val
    have hi : IsInducing (Subtype.val : CpSpace OmegaOne → OmegaOne → ℝ) := ⟨rfl⟩
    have hr : Continuous r := continuous_pi fun x ↦
      (continuous_apply x.val).comp (hi.continuous.comp continuous_subtypeVal)
    obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp (mem_closure_image hr.continuousAt hf)
    choose g hg he using hu
    refine mem_of_net hA (f := fun n ↦ cut d (g n)) (fun n ↦ hcut (g n) (hg n)) fun x ↦ ?_
    have ht' := tendsto_pi_nhds.mp ht (⟨min x d, min_le_right x d⟩ : Iic d)
    simp_rw [cut_apply]
    refine ht'.congr' (Eventually.of_forall fun n ↦ ?_)
    exact congrFun (he n).symm (⟨min x d, min_le_right x d⟩ : Iic d)
  · rw [cut_apply, min_eq_left (hx.trans hd)]

end TopologyByExample.OpenProblems.Resolved.CpOrdinalSteps
