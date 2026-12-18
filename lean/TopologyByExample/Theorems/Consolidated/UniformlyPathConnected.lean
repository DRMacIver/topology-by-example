/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Baire.BaireMeasurable
public import Mathlib.Topology.MetricSpace.Sequences
public import TopologyByExample.Theorems.SparseTwin009
import Mathlib.Tactic.TypeStar

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.UniformlyPathConnected`

Consolidated from 5 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: UniformlyPathConnected/AnalyticBaire.lean
section _Consolidated_001

/-!
# Continuous images of Polish spaces have the Baire property

Let `Y` be a second-countable Hausdorff space and `f : P → Y` a continuous map from a Polish
space. We prove that `Set.range f`, and more generally `f '' (U ∩ C)` for `U` open and `C` closed
in `P`, has the property of Baire (`BaireMeasurableSet`). This is the Baire-category half of the
Lusin–Sierpiński theorem that analytic sets have the Baire property (treated in Kechris,
*Classical Descriptive Set Theory*, which was not consulted for this file); the argument below
is the standard one through Baire-property hulls and the Souslin operation, written out here
directly by the agents.

* For `A ⊆ Y`, the set `nonMeagrePoints A` of points every neighbourhood of which meets `A` in a
  non-meagre set is closed, contains no point outside `closure A`, and misses only a meagre part
  of `A` (by second countability). So `A` has a *hull*: a Baire measurable set `H ⊇ A`, contained
  in `closure A`, such that `H \ B` is meagre for every Baire measurable `B ⊇ A`.
* Pull `f` back to a continuous surjection from the Baire space `ℕ → ℕ`. For a finite sequence `s`
  let `A s` be the image of the cylinder of sequences beginning with `s` and `H s` a hull of it.
  Since `A s` is the union of the `A (k :: s)`, each `H s \ ⋃ k, H (k :: s)` is meagre. A point of
  `H []` outside all of these countably many meagre sets determines a branch `x : ℕ → ℕ` with the
  point in the closure of the image of every cylinder around `x`; as `Y` is Hausdorff and `f` is
  continuous, the point is `f x`. Hence `range f` differs from the Baire measurable set `H []` by
  a meagre set.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologicalSpace PiNat

namespace TopologyByExample.OpenProblems.Solutions.UniformlyPathConnected

section Hull

variable {Y : Type*} [TopologicalSpace Y]

/-- If `t ⊆ s` and `s \ t` is meagre, then `s` and `t` agree up to a meagre set. -/
theorem residualEq_of_subset_of_isMeagre {s t : Set Y} (hts : t ⊆ s) (h : IsMeagre (s \ t)) :
    s =ᵇ t := by
  filter_upwards [show (s \ t)ᶜ ∈ residual Y from h] with y hy
  exact ⟨fun hs => by_contra fun ht => hy ⟨hs, ht⟩, fun ht => hts ht⟩

/-- If `s` and `t` agree up to a meagre set, then `s \ t` is meagre. -/
theorem isMeagre_diff_of_residualEq {s t : Set Y} (h : s =ᵇ t) : IsMeagre (s \ t) := by
  unfold IsMeagre
  filter_upwards [h] with y hy
  rintro ⟨hs, ht⟩
  exact ht (hy.1 hs)

/-- The points of `Y` every open neighbourhood of which meets `A` in a non-meagre set. -/
def nonMeagrePoints (A : Set Y) : Set Y :=
  {y | ∀ W : Set Y, IsOpen W → y ∈ W → ¬ IsMeagre (W ∩ A)}

/-- The set `nonMeagrePoints A` is closed. -/
theorem isClosed_nonMeagrePoints (A : Set Y) : IsClosed (nonMeagrePoints A) := by
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro y hy
  simp only [nonMeagrePoints, mem_compl_iff, mem_ofPred_eq, not_forall, not_not] at hy
  obtain ⟨W, hW, hyW, hm⟩ := hy
  exact ⟨W, fun z hz hz' => hz' W hW hz hm, hW, hyW⟩

/-- Every point of `nonMeagrePoints A` lies in the closure of `A`. -/
theorem nonMeagrePoints_subset_closure (A : Set Y) : nonMeagrePoints A ⊆ closure A := by
  intro y hy
  by_contra h
  refine hy (closure A)ᶜ isClosed_closure.isOpen_compl h (IsMeagre.empty.mono ?_)
  rintro z ⟨h1, h2⟩
  exact h1 (subset_closure h2)

/-- In a second-countable space, the points of `A` outside `nonMeagrePoints A` form a meagre
set. -/
theorem isMeagre_diff_nonMeagrePoints [SecondCountableTopology Y] (A : Set Y) :
    IsMeagre (A \ nonMeagrePoints A) := by
  obtain ⟨b, hbc, -, hb⟩ := exists_countable_basis Y
  have hI : {B ∈ b | IsMeagre (B ∩ A)}.Countable := hbc.mono fun B hB => hB.1
  refine (isMeagre_biUnion hI (f := fun B => B ∩ A) fun B hB => hB.2).mono ?_
  rintro y ⟨hyA, hy⟩
  simp only [nonMeagrePoints, mem_ofPred_eq, not_forall, not_not] at hy
  obtain ⟨W, hW, hyW, hm⟩ := hy
  obtain ⟨B, hBb, hyB, hBW⟩ := hb.exists_subset_of_mem_open hyW hW
  exact mem_biUnion (x := B) ⟨hBb, hm.mono (inter_subset_inter_left _ hBW)⟩ ⟨hyB, hyA⟩

/-- In a second-countable space every set `A` has a Baire measurable hull inside its closure:
a Baire measurable `H ⊇ A`, contained in `closure A`, such that `H \ B` is meagre for every
Baire measurable `B ⊇ A`. -/
theorem exists_baireMeasurable_hull [SecondCountableTopology Y] (A : Set Y) :
    ∃ H : Set Y, A ⊆ H ∧ H ⊆ closure A ∧ BaireMeasurableSet H ∧
      ∀ B : Set Y, A ⊆ B → BaireMeasurableSet B → IsMeagre (H \ B) := by
  set D := nonMeagrePoints A with hD
  refine ⟨D ∪ (A \ D), ?_, ?_, ?_, ?_⟩
  · intro y hy
    by_cases h : y ∈ D
    · exact Or.inl h
    · exact Or.inr ⟨hy, h⟩
  · exact union_subset (nonMeagrePoints_subset_closure A) (sdiff_subset.trans subset_closure)
  · exact (isClosed_nonMeagrePoints A).isOpen_compl.baireMeasurableSet.of_compl.union
      (isMeagre_diff_nonMeagrePoints A).baireMeasurableSet
  · intro B hAB hB
    obtain ⟨V, hV, hBV⟩ := hB.residualEq_isOpen
    have h1 : D ⊆ closure V := by
      intro y hy
      by_contra hyV
      refine hy (closure V)ᶜ isClosed_closure.isOpen_compl hyV
        ((isMeagre_diff_of_residualEq hBV).mono ?_)
      rintro z ⟨hz1, hz2⟩
      exact ⟨hAB hz2, fun hzV => hz1 (subset_closure hzV)⟩
    refine (isMeagre_diff_of_residualEq
      ((closure_residualEq hV.isLocallyClosed).trans hBV.symm)).mono ?_
    rintro y ⟨hy | hy, hyB⟩
    · exact ⟨h1 hy, hyB⟩
    · exact absurd (hAB hy.1) hyB

end Hull

section Souslin

variable {Y : Type*} [TopologicalSpace Y]

/-- The image under `h` of the cylinder of sequences whose restriction (as produced by
`PiNat.res`) is the finite sequence `s`. -/
def cylImage (h : (ℕ → ℕ) → Y) (s : List ℕ) : Set Y :=
  h '' {x | res x s.length = s}

omit [TopologicalSpace Y] in
/-- The image of a cylinder is the union of the images of its one-step extensions. -/
theorem cylImage_eq_iUnion (h : (ℕ → ℕ) → Y) (s : List ℕ) :
    cylImage h s = ⋃ k, cylImage h (k :: s) := by
  ext y
  simp only [cylImage, mem_image, mem_iUnion, mem_ofPred_eq, List.length_cons]
  constructor
  · rintro ⟨x, hx, rfl⟩
    exact ⟨x s.length, x, by rw [res_succ, hx], rfl⟩
  · rintro ⟨k, x, hx, rfl⟩
    refine ⟨x, ?_, rfl⟩
    rw [res_succ] at hx
    exact (List.cons_eq_cons.1 hx).2

omit [TopologicalSpace Y] in
/-- The image of the cylinder of the empty sequence is the whole range. -/
theorem cylImage_nil (h : (ℕ → ℕ) → Y) : cylImage h [] = range h := by
  simp only [cylImage, List.length_nil, res_zero, ofPred_true, image_univ]

/-- The range of a continuous map from the Baire space `ℕ → ℕ` to a second-countable Hausdorff
space is Baire measurable. -/
theorem baireMeasurableSet_range_of_baireSpace [T2Space Y] [SecondCountableTopology Y]
    {h : (ℕ → ℕ) → Y} (hh : Continuous h) : BaireMeasurableSet (range h) := by
  choose H hAH hHcl hHB hHmin using fun s : List ℕ => exists_baireMeasurable_hull (cylImage h s)
  let E : List ℕ → Set Y := fun s => H s \ ⋃ k, H (k :: s)
  have hE : ∀ s, IsMeagre (E s) := fun s =>
    hHmin s _ (by rw [cylImage_eq_iUnion]; exact iUnion_mono fun k => hAH _)
      (BaireMeasurableSet.iUnion fun k => hHB _)
  have key : H [] \ ⋃ s, E s ⊆ range h := by
    rintro y ⟨hy0, hyE⟩
    simp only [mem_iUnion, not_exists] at hyE
    have hnext : ∀ s, y ∈ H s → ∃ k, y ∈ H (k :: s) := fun s hs => by
      by_contra hc
      exact hyE s ⟨hs, by simpa using hc⟩
    choose! nxt hnxt using hnext
    let sq : ℕ → List ℕ := fun n => Nat.rec [] (fun _ s => nxt s :: s) n
    have hsq : ∀ n, y ∈ H (sq n) := by
      intro n
      induction n with
      | zero => exact hy0
      | succ n ih => exact hnxt _ ih
    let x : ℕ → ℕ := fun n => nxt (sq n)
    have hres : ∀ n, res x n = sq n := by
      intro n
      induction n with
      | zero => rfl
      | succ n ih => rw [res_succ, ih]
    have hcl : ∀ n, y ∈ closure (h '' cylinder x n) := by
      intro n
      have := hHcl _ (hsq n)
      rwa [← hres n, cylImage, res_length, ← cylinder_eq_res] at this
    refine ⟨x, ?_⟩
    by_contra hne
    obtain ⟨U, V, hU, hV, hxU, hyV, hUV⟩ := t2_separation hne
    obtain ⟨c, ⟨z, m, rfl⟩, hxc, hcU⟩ :=
      (isTopologicalBasis_cylinders fun _ : ℕ => ℕ).exists_subset_of_mem_open
        (show x ∈ h ⁻¹' U from hxU) (hU.preimage hh)
    rw [← mem_cylinder_iff_eq.1 hxc] at hcU
    have hsub : h '' cylinder x m ⊆ Vᶜ := by
      rintro w ⟨u, hu, rfl⟩ hwV
      exact Set.disjoint_left.1 hUV (hcU hu) hwV
    exact closure_minimal hsub hV.isClosed_compl (hcl m) hyV
  have hmeag : IsMeagre (H [] \ range h) := by
    refine (isMeagre_iUnion hE).mono ?_
    rintro y ⟨hy, hyr⟩
    by_contra hc
    exact hyr (key ⟨hy, hc⟩)
  exact (hHB []).congr
    (residualEq_of_subset_of_isMeagre ((cylImage_nil h).symm ▸ hAH []) hmeag)

end Souslin

/-- **Lusin–Sierpiński** (Baire-category form): the range of a continuous map from a Polish
space to a second-countable Hausdorff space has the property of Baire. -/
theorem baireMeasurableSet_range {P Y : Type*} [TopologicalSpace P] [PolishSpace P]
    [TopologicalSpace Y] [T2Space Y] [SecondCountableTopology Y] {f : P → Y}
    (hf : Continuous f) : BaireMeasurableSet (Set.range f) := by
  rcases isEmpty_or_nonempty P with hP | hP
  · rw [range_eq_empty]
    exact IsMeagre.empty.baireMeasurableSet
  · obtain ⟨g, hg, hgs⟩ := PolishSpace.exists_nat_nat_continuous_surjective P
    rw [← hgs.range_comp]
    exact baireMeasurableSet_range_of_baireSpace (hf.comp hg)

/-- The image under a continuous map from a Polish space to a second-countable Hausdorff space of
the intersection of an open set and a closed set has the property of Baire. -/
theorem baireMeasurableSet_image_inter {P Y : Type*} [TopologicalSpace P] [PolishSpace P]
    [TopologicalSpace Y] [T2Space Y] [SecondCountableTopology Y] {f : P → Y}
    (hf : Continuous f) {U C : Set P} (hU : IsOpen U) (hC : IsClosed C) :
    BaireMeasurableSet (f '' (U ∩ C)) := by
  let := upgradeIsCompletelyMetrizable P
  have : PolishSpace (U ∩ C : Set P) := (hU.isGδ.inter hC.isGδ).polishSpace
  rw [image_eq_range]
  exact baireMeasurableSet_range (hf.comp continuous_subtypeVal)

end TopologyByExample.OpenProblems.Solutions.UniformlyPathConnected

end
end _Consolidated_001

-- Source: UniformlyPathConnected/CompactSection.lean
section _Consolidated_002

/-!
# Compact sets mapped onto a compact space

Let `f : E → Y` be a continuous map from a complete metric space onto a compact Hausdorff space,
and let `S ⊆ E` be a set with `f '' S = Y` on which `f` is "open at every point": for `x ∈ S` and
`r > 0`, the image of `ball x r ∩ S` is a neighbourhood of `f x`. Then some compact `K ⊆ closure S`
is still mapped onto `Y` (`exists_isCompact_image_eq_univ`). This is a variant, with `S` not
assumed complete, of a theorem in the article of Chaber and Pol in the *Encyclopedia of General
Topology* (p. 252), quoted as Theorem 1.3 in J. R. Prajs, *Uniformly path connected homogeneous
continua*, Topology Proc. 48 (2016). The Encyclopedia article was not consulted, and Prajs
only quotes the theorem; the variant and its proof are the agents' own and are not claimed to be
new.

Proof: build finite sets `A n ⊆ S` such that the images of the sets `ball a (2⁻ⁿ) ∩ S`, `a ∈ A n`,
cover `Y`, and every point of `A (n + 1)` lies within `2⁻ⁿ` of `A n`. The union of the `A n` is
totally bounded, so its closure `K` is compact. For `y ∈ Y` pick `a n ∈ A n` and `x n` within
`2⁻ⁿ` of `a n` with `f (x n) = y`; a subsequence of `a n` converges in `K`, the corresponding
`x n` converge to the same limit `a`, and `f a = y` by continuity.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Metric Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.UniformlyPathConnected

variable {E Y : Type*} [MetricSpace E] [TopologicalSpace Y]

/-- The covering condition: the images of the sets `ball a r ∩ S`, `a ∈ A`, cover `Y`. -/
def Covers (f : E → Y) (S : Set E) (A : Finset E) (r : ℝ) : Prop :=
  ∀ y : Y, ∃ a ∈ A, ∃ x ∈ ball a r ∩ S, f x = y

/-- One step of the construction: given points `P y ∈ S` over every `y`, finitely many of them
give a cover at any radius. -/
theorem exists_covers_of_section [CompactSpace Y] {f : E → Y} {S : Set E}
    (hopen : ∀ x ∈ S, ∀ r > 0, f '' (ball x r ∩ S) ∈ 𝓝 (f x)) (P : Y → E)
    (hP : ∀ y, P y ∈ S ∧ f (P y) = y) {r : ℝ} (hr : 0 < r) :
    ∃ A : Finset E, (↑A : Set E) ⊆ range P ∧ Covers f S A r := by
  obtain ⟨t, -, ht⟩ := isCompact_univ.elim_nhds_subcover
    (fun y ↦ f '' (ball (P y) r ∩ S)) (fun y _ ↦ by
      simpa [(hP y).2] using hopen (P y) (hP y).1 r hr)
  classical
  refine ⟨t.image P, by simp, fun y ↦ ?_⟩
  obtain ⟨y', hy't, hy⟩ := mem_iUnion₂.1 (ht (mem_univ y))
  obtain ⟨x, hx, rfl⟩ := hy
  exact ⟨P y', Finset.mem_image_of_mem _ hy't, x, hx, rfl⟩

/-- A continuous map from a complete metric space onto a compact Hausdorff space, which maps a set
`S` onto the target and is open at every point of `S` relative to `S`, maps some compact subset
of `closure S` onto the target. -/
theorem exists_isCompact_image_eq_univ {E Y : Type*} [MetricSpace E] [CompleteSpace E]
    [TopologicalSpace Y] [CompactSpace Y] [T2Space Y] {f : E → Y} (hf : Continuous f)
    {S : Set E} (hS : f '' S = Set.univ)
    (hopen : ∀ x ∈ S, ∀ r > 0, f '' (Metric.ball x r ∩ S) ∈ 𝓝 (f x)) :
    ∃ K : Set E, IsCompact K ∧ K ⊆ closure S ∧ f '' K = Set.univ := by
  set r : ℕ → ℝ := fun n ↦ (1 / 2 : ℝ) ^ n with hr_def
  have hr : ∀ n, 0 < r n := fun n ↦ by positivity
  have hr_succ : ∀ n, r (n + 1) = r n / 2 := fun n ↦ by simp [hr_def, pow_succ]; ring
  -- the base step
  have base : ∃ A : Finset E, (↑A : Set E) ⊆ S ∧ Covers f S A (r 0) := by
    have hP : ∀ y : Y, ∃ x, x ∈ S ∧ f x = y := fun y ↦ by
      have : y ∈ f '' S := hS ▸ mem_univ y
      exact this
    choose P hP using hP
    obtain ⟨A, hAP, hA⟩ := exists_covers_of_section hopen P (fun y ↦ hP y) (hr 0)
    exact ⟨A, hAP.trans (range_subset_iff.2 fun y ↦ (hP y).1), hA⟩
  -- the inductive step
  have step : ∀ n (A : Finset E), Covers f S A (r n) → ∃ B : Finset E,
      (↑B : Set E) ⊆ S ∧ Covers f S B (r (n + 1)) ∧ ∀ b ∈ B, ∃ a ∈ A, dist b a < r n := by
    intro n A hA
    choose a ha P hP hfP using hA
    obtain ⟨B, hBP, hB⟩ :=
      exists_covers_of_section hopen P (fun y ↦ ⟨(hP y).2, hfP y⟩) (hr (n + 1))
    refine ⟨B, hBP.trans (range_subset_iff.2 fun y ↦ (hP y).2), hB, fun b hb ↦ ?_⟩
    obtain ⟨y, rfl⟩ := hBP hb
    exact ⟨a y, ha y, (hP y).1⟩
  -- the sequence of finite sets
  let A : (n : ℕ) → {A : Finset E // (↑A : Set E) ⊆ S ∧ Covers f S A (r n)} := fun n ↦
    Nat.rec ⟨base.choose, base.choose_spec⟩
      (fun n A ↦ ⟨(step n A.val A.property.2).choose, (step n A.val A.property.2).choose_spec.1,
        (step n A.val A.property.2).choose_spec.2.1⟩) n
  have hnear : ∀ n, ∀ b ∈ (A (n + 1)).val, ∃ a ∈ (A n).val, dist b a < r n :=
    fun n ↦ (step n (A n).val (A n).property.2).choose_spec.2.2
  -- points of later sets are close to the earlier ones
  have hfar : ∀ N k, ∀ b ∈ (A (N + k)).val, ∃ a ∈ (A N).val,
      dist b a ≤ 2 * r N - 2 * r (N + k) := by
    intro N k
    induction k with
    | zero => exact fun b hb ↦ ⟨b, hb, by simp⟩
    | succ k ih =>
      intro b hb
      obtain ⟨a', ha', hba'⟩ := hnear (N + k) b hb
      obtain ⟨a, ha, ha'a⟩ := ih a' ha'
      refine ⟨a, ha, (dist_triangle b a' a).trans ?_⟩
      rw [← add_assoc, hr_succ]
      linarith
  set T : Set E := ⋃ n, ((A n).val : Set E) with hT
  have hTS : T ⊆ S := iUnion_subset fun n ↦ (A n).property.1
  have hTb : TotallyBounded T := by
    rw [Metric.totallyBounded_iff]
    intro ε hε
    obtain ⟨N, hN⟩ := exists_pow_lt_of_lt_one (show 0 < ε / 2 by positivity)
      (show (1 / 2 : ℝ) < 1 by norm_num)
    refine ⟨⋃ n ∈ Finset.range (N + 1), ((A n).val : Set E),
      (Finset.range (N + 1)).finite_toSet.biUnion fun n _ ↦ (A n).val.finite_toSet, ?_⟩
    rintro b ⟨_, ⟨m, rfl⟩, hb⟩
    rcases le_or_gt m N with hmN | hNm
    · exact mem_iUnion₂.2 ⟨b, mem_iUnion₂.2 ⟨m, Finset.mem_range.2 (by omega), hb⟩,
        mem_ball_self hε⟩
    · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hNm.le
      obtain ⟨a, ha, hba⟩ := hfar N k b hb
      refine mem_iUnion₂.2 ⟨a, mem_iUnion₂.2 ⟨N, Finset.mem_range.2 (by omega), ha⟩, ?_⟩
      rw [mem_ball]
      have := hr (N + k)
      have hrN : r N < ε / 2 := hN
      linarith
  have hK : IsCompact (closure T) := hTb.closure.isCompact_of_isClosed isClosed_closure
  refine ⟨closure T, hK, closure_mono hTS, ?_⟩
  refine eq_univ_of_forall fun y ↦ ?_
  have hcov : ∀ n, ∃ a ∈ (A n).val, ∃ x ∈ ball a (r n) ∩ S, f x = y :=
    fun n ↦ (A n).property.2 y
  choose a ha x hx hfx using hcov
  obtain ⟨c, hcK, φ, hφ, hlim⟩ := hK.tendsto_subseq
    (x := a) fun n ↦ subset_closure (mem_iUnion.2 ⟨n, ha n⟩)
  have hr0 : Tendsto r atTop (𝓝 0) :=
    tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)
  have hxlim : Tendsto (x ∘ φ) atTop (𝓝 c) := by
    refine hlim.congr_dist ?_
    refine squeeze_zero (fun _ ↦ dist_nonneg) (fun k ↦ ?_) (hr0.comp hφ.tendsto_atTop)
    rw [dist_comm]
    exact (mem_ball.1 (hx (φ k)).1).le
  refine ⟨c, hcK, tendsto_nhds_unique ((hf.tendsto c).comp hxlim) ?_⟩
  have : f ∘ x ∘ φ = fun _ ↦ y := funext fun k ↦ hfx (φ k)
  rw [this]
  exact tendsto_const_nhds

end TopologyByExample.OpenProblems.Solutions.UniformlyPathConnected

end
end _Consolidated_002

-- Source: UniformlyPathConnected/PathFamily.lean
section _Consolidated_003

/-!
# Uniformly path connected spaces from compact families of paths

A metric space `X` is uniformly path connected when some family of paths joining every pair of
points is uniformly equicontinuous, in the form used by the catalogue's
`IsUniformlyPathConnected`: for every `ε > 0` there is `n > 0` such that every path of the family
moves less than `ε` on each interval `[k / n, (k + 1) / n]`.

The main result, `upc_of_isCompact_pairs`, says this holds as soon as there are a base point
`x₀` and a compact set `K` of pairs of paths `(p, q)` with `p 0 = x₀` and `p 1 = q 1`, such that
every point of `X` is `q 0` for some pair in `K`. Concatenating `q_x`, the reverse of `p_x`, `p_y`
and the reverse of `q_y` joins `x` to `y`; the family of these concatenations is uniformly
equicontinuous because a compact set of paths is (`exists_modulus_of_isCompact`) and
reversal and concatenation preserve a uniform modulus of continuity, up to constants. This replaces
the last step of the proof of Theorem 2.7 in J. R. Prajs, *Uniformly path connected homogeneous
continua*, Topology Proc. 48 (2016) 299–308, which maps the Cantor fan onto the space and invokes
Kuperberg's characterization of uniform path connectedness; the argument here is the agents' own
and uses standard facts only.

* `pathReverse`, `pathConcat`: reversal and concatenation of paths as continuous maps on the
  unit interval, with their endpoint lemmas.
* `exists_modulus_of_isCompact`: a compact set of paths has a common modulus of continuity.
* `upc_of_isCompact_pairs`: the main result.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open unitInterval Metric Set

namespace TopologyByExample.OpenProblems.Solutions.UniformlyPathConnected

variable {X : Type*} [MetricSpace X]

/-- The reverse of a path: `t ↦ p (1 - t)`. -/
def pathReverse (p : C(I, X)) : C(I, X) :=
  p.comp ⟨σ, continuous_symm⟩

/-- The value of the reverse of a path. -/
@[simp]
theorem pathReverse_apply (p : C(I, X)) (t : I) : pathReverse p t = p (σ t) := rfl

/-- The reverse of a path starts at its end point. -/
theorem pathReverse_zero (p : C(I, X)) : pathReverse p 0 = p 1 := by simp only [pathReverse_apply,
    symm_zero]

/-- The reverse of a path ends at its starting point. -/
theorem pathReverse_one (p : C(I, X)) : pathReverse p 1 = p 0 := by simp only [pathReverse_apply,
    symm_one]

open scoped Classical in
/-- The concatenation of two paths: `p` run at double speed on `[0, 1/2]`, then `q` on `[1/2, 1]`,
when `p 1 = q 0`; it is defined to be `p` otherwise. -/
noncomputable def pathConcat (p q : C(I, X)) : C(I, X) :=
  if h : p 1 = q 0 then
    ((⟨p, rfl, rfl⟩ : Path (p 0) (p 1)).trans (⟨q, h.symm, rfl⟩ : Path (p 1) (q 1))).toContinuousMap
  else p

/-- The value of a concatenation of two paths whose end points match. -/
theorem pathConcat_apply {p q : C(I, X)} (h : p 1 = q 0) (t : I) :
    pathConcat p q t =
      if ht : (t : ℝ) ≤ 1 / 2 then p ⟨2 * t, (mul_pos_mem_iff zero_lt_two).2 ⟨t.property.1, ht⟩⟩
      else q ⟨2 * t - 1, two_mul_sub_one_mem_iff.2 ⟨(not_le.1 ht).le, t.property.2⟩⟩ := by
  rw [pathConcat, dite_eq_left h]
  exact Path.trans_apply _ _ t

/-- A concatenation starts where its first path starts. -/
theorem pathConcat_zero {p q : C(I, X)} (h : p 1 = q 0) : pathConcat p q 0 = p 0 := by
  rw [pathConcat, dite_eq_left h]
  exact Path.source _

/-- A concatenation ends where its second path ends. -/
theorem pathConcat_one {p q : C(I, X)} (h : p 1 = q 0) : pathConcat p q 1 = q 1 := by
  rw [pathConcat, dite_eq_left h]
  exact Path.target _

/-- `f` has modulus of continuity `(ε, δ)`: points closer than `δ` have images within `ε`. -/
def HasModulus (ε δ : ℝ) (f : C(I, X)) : Prop :=
  ∀ s t : I, dist s t < δ → dist (f s) (f t) ≤ ε

/-- Reversal preserves a modulus of continuity. -/
theorem HasModulus.pathReverse {ε δ : ℝ} {p : C(I, X)} (hp : HasModulus ε δ p) :
    HasModulus ε δ (pathReverse p) := by
  intro s t hst
  change dist (p (σ s)) (p (σ t)) ≤ ε
  refine hp _ _ ?_
  rw [Subtype.dist_eq, Real.dist_eq] at hst ⊢
  rw [coe_symm_eq, coe_symm_eq,
    show (1 - (s : ℝ)) - (1 - t) = -((s : ℝ) - t) by ring, abs_neg]
  exact hst

/-- The mixed case of `HasModulus.pathConcat`: `s` in the first half, `t` in the second. -/
theorem dist_pathConcat_mixed {ε δ : ℝ} {p q : C(I, X)} (hp : HasModulus ε δ p)
    (hq : HasModulus ε δ q) (h : p 1 = q 0) (s t : I) (hs : (s : ℝ) ≤ 1 / 2)
    (ht : ¬ (t : ℝ) ≤ 1 / 2) (hst : dist s t < δ / 2) :
    dist (pathConcat p q s) (pathConcat p q t) ≤ 2 * ε := by
  rw [pathConcat_apply h, pathConcat_apply h, dite_eq_left hs, dite_eq_right ht]
  rw [Subtype.dist_eq, Real.dist_eq] at hst
  have hlt : (s : ℝ) < t := by linarith [not_le.1 ht]
  rw [abs_sub_comm, abs_of_pos (by linarith)] at hst
  calc _ ≤ dist (p ⟨2 * s, _⟩) (p 1) + dist (q 0) (q ⟨2 * t - 1, _⟩) := by
          rw [h]; exact dist_triangle _ _ _
    _ ≤ ε + ε := by
          gcongr
          · refine hp _ _ ?_
            rw [Subtype.dist_eq, Real.dist_eq]
            simp only [Icc.coe_one]
            rw [abs_of_nonpos (by linarith)]
            linarith
          · refine hq _ _ ?_
            rw [Subtype.dist_eq, Real.dist_eq]
            simp only [Icc.coe_zero]
            rw [abs_of_nonpos (by linarith [not_le.1 ht])]
            linarith
    _ = 2 * ε := by ring

/-- If two paths with matching end points share the modulus `(ε, δ)`, their concatenation has
modulus `(2 * ε, δ / 2)`. -/
theorem HasModulus.pathConcat {ε δ : ℝ} {p q : C(I, X)} (hp : HasModulus ε δ p)
    (hq : HasModulus ε δ q) (h : p 1 = q 0) (hε : 0 ≤ ε) :
    HasModulus (2 * ε) (δ / 2) (pathConcat p q) := by
  intro s t hst
  by_cases hs : (s : ℝ) ≤ 1 / 2 <;> by_cases ht : (t : ℝ) ≤ 1 / 2
  · rw [pathConcat_apply h, pathConcat_apply h, dite_eq_left hs, dite_eq_left ht]
    refine (hp _ _ ?_).trans (by linarith)
    rw [Subtype.dist_eq, Real.dist_eq] at hst ⊢
    rw [show 2 * (s : ℝ) - 2 * t = 2 * (s - t) by ring, abs_mul, abs_two]
    linarith
  · exact dist_pathConcat_mixed hp hq h s t hs ht hst
  · rw [dist_comm] at hst ⊢
    exact dist_pathConcat_mixed hp hq h t s ht hs hst
  · rw [pathConcat_apply h, pathConcat_apply h, dite_eq_right hs, dite_eq_right ht]
    refine (hq _ _ ?_).trans (by linarith)
    rw [Subtype.dist_eq, Real.dist_eq] at hst ⊢
    rw [show 2 * (s : ℝ) - 1 - (2 * t - 1) = 2 * (s - t) by ring, abs_mul, abs_two]
    linarith

/-- A compact set of paths has a common modulus of continuity. -/
theorem exists_modulus_of_isCompact {L : Set C(I, X)} (hL : IsCompact L) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ > 0, ∀ f ∈ L, HasModulus ε δ f := by
  set Φ : C(I, X) × I × I → ℝ := fun z ↦ dist (z.1 z.2.1) (z.1 z.2.2) with hΦ
  have hΦc : Continuous Φ := by
    have h1 : Continuous fun z : C(I, X) × I × I ↦ z.1 z.2.1 :=
      continuous_eval.comp (continuous_fst.prodMk (continuous_fst.comp continuous_snd))
    have h2 : Continuous fun z : C(I, X) × I × I ↦ z.1 z.2.2 :=
      continuous_eval.comp (continuous_fst.prodMk (continuous_snd.comp continuous_snd))
    exact h1.dist h2
  set D : Set (C(I, X) × I × I) := (fun z : C(I, X) × I ↦ (z.1, z.2, z.2)) '' (L ×ˢ univ)
  have hD : IsCompact D :=
    (hL.prod isCompact_univ).image (by fun_prop)
  have hDU : D ⊆ Φ ⁻¹' Iio ε := by
    rintro _ ⟨z, -, rfl⟩
    simp only [hΦ, mem_preimage, dist_self, mem_Iio, hε]
  obtain ⟨δ, hδ, hsub⟩ := hD.exists_thickening_subset_open (isOpen_Iio.preimage hΦc) hDU
  refine ⟨δ, hδ, fun f hf s t hst ↦ ?_⟩
  have hmem : ((f, s, t) : C(I, X) × I × I) ∈ thickening δ D := by
    rw [mem_thickening_iff]
    refine ⟨(f, s, s), ⟨(f, s), ⟨hf, mem_univ _⟩, rfl⟩, ?_⟩
    simp only [Prod.dist_eq, dist_self]
    simpa only [dist_comm, dist_nonneg, sup_of_le_right] using hst
  exact (hsub hmem).le

/-- A compact set `K` of pairs of paths `(p, q)`, with `p` starting at a fixed point `x₀` and
ending where `q` ends, and with every point of `X` the start of some `q`, gives a uniformly
equicontinuous family of paths joining all pairs of points of `X`, in the form of the catalogue's
`IsUniformlyPathConnected`. -/
theorem upc_of_isCompact_pairs {X : Type*} [MetricSpace X] (x₀ : X)
    (K : Set (C(unitInterval, X) × C(unitInterval, X))) (hK : IsCompact K)
    (hK0 : ∀ z ∈ K, z.1 0 = x₀ ∧ z.1 1 = z.2 1) (hsurj : ∀ x : X, ∃ z ∈ K, z.2 0 = x) :
    ∃ F : Set (C(unitInterval, X)),
      (∀ x y : X, ∃ f ∈ F, f 0 = x ∧ f 1 = y) ∧
      ∀ ε : ℝ, 0 < ε → ∃ n : ℕ, 0 < n ∧ ∀ f ∈ F, ∀ k : Fin n, ∀ s t : unitInterval,
        (k.val : ℝ) / (n : ℝ) ≤ s.val → s.val ≤ ((k.val + 1 : ℕ) : ℝ) / (n : ℝ) →
        (k.val : ℝ) / (n : ℝ) ≤ t.val → t.val ≤ ((k.val + 1 : ℕ) : ℝ) / (n : ℝ) →
        dist (f s) (f t) < ε := by
  -- the path from `x` to `y` built from pairs `z = (p_x, q_x)` and `w = (p_y, q_y)`
  let path : (C(I, X) × C(I, X)) → (C(I, X) × C(I, X)) → C(I, X) := fun z w ↦
    pathConcat (pathConcat z.2 (pathReverse z.1)) (pathConcat w.1 (pathReverse w.2))
  refine ⟨{f | ∃ z ∈ K, ∃ w ∈ K, f = path z w}, ?_, ?_⟩
  · intro x y
    obtain ⟨z, hz, rfl⟩ := hsurj x
    obtain ⟨w, hw, rfl⟩ := hsurj y
    obtain ⟨hz0, hz1⟩ := hK0 z hz
    obtain ⟨hw0, hw1⟩ := hK0 w hw
    have e1 : z.2 1 = pathReverse z.1 0 := by simp only [pathReverse_apply, symm_zero, hz1]
    have e2 : w.1 1 = pathReverse w.2 0 := by simp only [hw1, pathReverse_apply, symm_zero]
    have e3 : pathConcat z.2 (pathReverse z.1) 1 = pathConcat w.1 (pathReverse w.2) 0 := by
      rw [pathConcat_one e1, pathConcat_zero e2]; simp only [pathReverse_apply, symm_one, hz0, hw0]
    refine ⟨path z w, ⟨z, hz, w, hw, rfl⟩, ?_, ?_⟩
    · simp only [path]; rw [pathConcat_zero e3, pathConcat_zero e1]
    · simp only [path]; rw [pathConcat_one e3, pathConcat_one e2]; simp only [pathReverse_apply,
        symm_one]
  · intro ε hε
    set L : Set C(I, X) := Prod.fst '' K ∪ Prod.snd '' K
    have hL : IsCompact L := (hK.image continuous_fst).union (hK.image continuous_snd)
    obtain ⟨δ, hδ, hmod⟩ := exists_modulus_of_isCompact hL (ε := ε / 8) (by positivity)
    obtain ⟨n, hn⟩ := exists_nat_gt (4 / δ)
    have hnpos : (0 : ℝ) < n := lt_trans (by positivity) hn
    refine ⟨n, by exact_mod_cast hnpos, ?_⟩
    rintro f ⟨z, hz, w, hw, rfl⟩ k s t hks hsk hkt htk
    obtain ⟨hz0, hz1⟩ := hK0 z hz
    obtain ⟨hw0, hw1⟩ := hK0 w hw
    have e1 : z.2 1 = pathReverse z.1 0 := by simp only [pathReverse_apply, symm_zero, hz1]
    have e2 : w.1 1 = pathReverse w.2 0 := by simp only [hw1, pathReverse_apply, symm_zero]
    have e3 : pathConcat z.2 (pathReverse z.1) 1 = pathConcat w.1 (pathReverse w.2) 0 := by
      rw [pathConcat_one e1, pathConcat_zero e2]; simp only [pathReverse_apply, symm_one, hz0, hw0]
    have mz1 : HasModulus (ε / 8) δ z.1 := hmod _ (Or.inl ⟨z, hz, rfl⟩)
    have mz2 : HasModulus (ε / 8) δ z.2 := hmod _ (Or.inr ⟨z, hz, rfl⟩)
    have mw1 : HasModulus (ε / 8) δ w.1 := hmod _ (Or.inl ⟨w, hw, rfl⟩)
    have mw2 : HasModulus (ε / 8) δ w.2 := hmod _ (Or.inr ⟨w, hw, rfl⟩)
    have hA := mz2.pathConcat mz1.pathReverse e1 (by positivity)
    have hB := mw1.pathConcat mw2.pathReverse e2 (by positivity)
    have hC := hA.pathConcat hB e3 (by positivity)
    have hst : dist s t < δ / 2 / 2 := by
      rw [Subtype.dist_eq, Real.dist_eq]
      have h1 : |(s : ℝ) - t| ≤ 1 / n := by
        rw [abs_le]
        have : ((k.val + 1 : ℕ) : ℝ) / n = k.val / n + 1 / n := by push_cast; ring
        constructor <;> linarith
      have h2 : 1 / (n : ℝ) < δ / 4 := by
        rw [div_lt_iff₀ hnpos]
        rw [div_lt_iff₀ hδ] at hn
        linarith
      linarith
    have := hC s t hst
    linarith

end TopologyByExample.OpenProblems.Solutions.UniformlyPathConnected

end
end _Consolidated_003

-- Source: UniformlyPathConnected/QuasiInterior.lean
section _Consolidated_004

/-!
# Quasi-interiors and quasi-interior points of maps

For a subset `A` of a topological space `Y`, the *quasi-interior* `qInt A` is the union of all
open sets `U` such that `U \ A` is meagre. It is open, monotone in `A`, and, when `Y` is second
countable, `qInt A \ A` is meagre; when `A` has the property of Baire, `A \ qInt A` is meagre as
well. Homeomorphisms carry quasi-interiors to quasi-interiors.

A map `f : P → Y` is *quasi-interior at `x` relative to `C ⊆ P`* (`IsQIWithin f C x`) if for every
open `U ∋ x` the value `f x` lies in the quasi-interior of `f '' (U ∩ C)`. The notions follow
J. R. Prajs, *Uniformly path connected homogeneous continua*, Topology Proc. 48 (2016) 299–308,
§1, where they are stated for maps defined on a space rather than relative to a subset; working
relative to `C` avoids subtypes.

The main results:

* `exists_isMeagre_of_not_isQIWithin`: if `P` is second countable and the images
  `f '' (U ∩ C)` of open sets have the property of Baire, a single meagre set contains every value
  `f x` at which `f` fails to be quasi-interior relative to `C`;
* `exists_isQIWithin_pair`: the form of Prajs's Theorem 1.2 used later. If the quasi-interiors of
  `f '' (U ∩ C)` and `g '' (V ∩ D)` meet, in a second-countable Baire space, then some common
  value `f x = g y` is attained at points `x ∈ U ∩ C`, `y ∈ V ∩ D` where `f` and `g` are
  quasi-interior;
* `IsQIWithin.transport`: quasi-interiority is carried along a map `ψ` continuous on `C` and a
  homeomorphism `h` of the target with `f' ∘ ψ = h ∘ f` on `C` (this covers Prajs's
  Proposition 2.4).

The proofs of the last three results are the agents' own short Baire-category arguments, not
those of the paper. In particular, Prajs's proof of his Theorem 1.1 rests on Theorem 1.9 of his
*Pseudo-path connected homogeneous continua*, Adv. Math. 273 (2015) 271–286 (which was not read);
`exists_isMeagre_of_not_isQIWithin` makes that theorem unnecessary here. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.UniformlyPathConnected

section QInt

variable {Y Y' : Type*} [TopologicalSpace Y] [TopologicalSpace Y']

/-- The quasi-interior of `A`: the union of the open sets `U` with `U \ A` meagre. -/
def qInt (A : Set Y) : Set Y :=
  ⋃₀ {U | IsOpen U ∧ IsMeagre (U \ A)}

/-- A point lies in the quasi-interior of `A` iff some open `U ∋ y` has `U \ A` meagre. -/
theorem mem_qInt {A : Set Y} {y : Y} :
    y ∈ qInt A ↔ ∃ U, IsOpen U ∧ IsMeagre (U \ A) ∧ y ∈ U := by
  simp only [qInt, mem_sUnion, mem_ofPred_eq, and_assoc]

/-- An open set `U` with `U \ A` meagre lies in the quasi-interior of `A`. -/
theorem subset_qInt {A U : Set Y} (hU : IsOpen U) (hUA : IsMeagre (U \ A)) : U ⊆ qInt A :=
  subset_sUnion_of_mem ⟨hU, hUA⟩

/-- The quasi-interior of a set is open. -/
theorem isOpen_qInt (A : Set Y) : IsOpen (qInt A) :=
  isOpen_sUnion fun _ hU => hU.1

/-- The quasi-interior is monotone. -/
theorem qInt_mono {A B : Set Y} (hAB : A ⊆ B) : qInt A ⊆ qInt B :=
  sUnion_subset_sUnion fun _ hU => ⟨hU.1, hU.2.mono (sdiff_subset_sdiff_right hAB)⟩

/-- The quasi-interior of the whole space is the whole space. -/
theorem qInt_univ : qInt (univ : Set Y) = univ :=
  eq_univ_of_univ_subset (subset_qInt isOpen_univ (by simpa using IsMeagre.empty))

/-- The interior of a set lies in its quasi-interior. -/
theorem interior_subset_qInt (A : Set Y) : interior A ⊆ qInt A :=
  subset_qInt isOpen_interior (by simpa [sdiff_eq_empty.2 interior_subset] using IsMeagre.empty)

/-- In a second-countable space, a set covers its quasi-interior up to a meagre set. -/
theorem isMeagre_qInt_diff [SecondCountableTopology Y] (A : Set Y) : IsMeagre (qInt A \ A) := by
  obtain ⟨b, hbc, -, hb⟩ := exists_countable_basis Y
  refine (isMeagre_biUnion (I := {B ∈ b | IsMeagre (B \ A)}) (hbc.mono (sep_subset _ _))
    (f := fun B => B \ A) fun B hB => hB.2).mono ?_
  rintro y ⟨hy, hyA⟩
  obtain ⟨U, hU, hUA, hyU⟩ := mem_qInt.1 hy
  obtain ⟨B, hBb, hyB, hBU⟩ := hb.exists_subset_of_mem_open hyU hU
  exact mem_biUnion (x := B) ⟨hBb, hUA.mono (sdiff_subset_sdiff_left hBU)⟩ ⟨hyB, hyA⟩

/-- If `s` and `t` agree up to a meagre set, then `s \ t` is meagre. -/
private theorem isMeagre_diff_of_eventuallyEq {s t : Set Y} (h : s =ᵇ t) : IsMeagre (s \ t) := by
  unfold IsMeagre
  filter_upwards [h] with y hy
  rintro ⟨hs, ht⟩
  exact ht (hy.1 hs)

/-- A set with the property of Baire is contained in its quasi-interior up to a meagre set. -/
theorem isMeagre_diff_qInt {A : Set Y} (hA : BaireMeasurableSet A) : IsMeagre (A \ qInt A) := by
  obtain ⟨V, hV, hAV⟩ := hA.residualEq_isOpen
  have hVq : V ⊆ qInt A := subset_qInt hV (isMeagre_diff_of_eventuallyEq hAV.symm)
  exact (isMeagre_diff_of_eventuallyEq hAV).mono (sdiff_subset_sdiff_right hVq)

/-- A homeomorphism maps the quasi-interior of a set into the quasi-interior of its image. -/
private theorem image_qInt_subset (h : Y ≃ₜ Y') (A : Set Y) : h '' qInt A ⊆ qInt (h '' A) := by
  rintro _ ⟨y, hy, rfl⟩
  obtain ⟨U, hU, hUA, hyU⟩ := mem_qInt.1 hy
  refine mem_qInt.2 ⟨h '' U, h.isOpenMap U hU, ?_, mem_image_of_mem h hyU⟩
  rw [← image_sdiff h.injective]
  exact h.isInducing.isMeagre_image hUA

/-- A homeomorphism carries the quasi-interior of a set to the quasi-interior of its image. -/
theorem _root_.Homeomorph.image_qInt (h : Y ≃ₜ Y') (A : Set Y) : h '' qInt A = qInt (h '' A) := by
  refine (image_qInt_subset h A).antisymm ?_
  have h1 := image_qInt_subset h.symm (h '' A)
  have hA : h.symm '' (h '' A) = A := by ext; simp only [mem_image, exists_exists_and_eq_and,
      Homeomorph.symm_apply_apply, exists_eq_right]
  rw [hA] at h1
  calc qInt (h '' A) = h '' (h.symm '' qInt (h '' A)) := (h.image_symm_image _).symm
    _ ⊆ h '' qInt A := image_mono h1

end QInt

section QIWithin

variable {P P' R Y : Type*} [TopologicalSpace P] [TopologicalSpace P'] [TopologicalSpace R]
  [TopologicalSpace Y]

/-- `f` is quasi-interior at `x` relative to `C`: for every open `U ∋ x`, the value `f x` lies
in the quasi-interior of `f '' (U ∩ C)`. -/
def IsQIWithin (f : P → Y) (C : Set P) (x : P) : Prop :=
  ∀ U : Set P, IsOpen U → x ∈ U → f x ∈ qInt (f '' (U ∩ C))

/-- If `P` is second countable and `f` maps relatively open subsets of `C` to sets with the
property of Baire, then the values of `f` at the points of `C` where `f` is not quasi-interior
relative to `C` all lie in one meagre set. -/
theorem exists_isMeagre_of_not_isQIWithin [SecondCountableTopology P] {f : P → Y} {C : Set P}
    (hBP : ∀ U, IsOpen U → BaireMeasurableSet (f '' (U ∩ C))) :
    ∃ M : Set Y, IsMeagre M ∧ ∀ x ∈ C, ¬ IsQIWithin f C x → f x ∈ M := by
  obtain ⟨b, hbc, -, hb⟩ := exists_countable_basis P
  refine ⟨⋃ B ∈ b, (f '' (B ∩ C) \ qInt (f '' (B ∩ C))),
    isMeagre_biUnion hbc fun B hB => isMeagre_diff_qInt (hBP B (hb.isOpen hB)), ?_⟩
  intro x hxC hx
  simp only [IsQIWithin, not_forall] at hx
  obtain ⟨U, hU, hxU, hfx⟩ := hx
  obtain ⟨B, hBb, hxB, hBU⟩ := hb.exists_subset_of_mem_open hxU hU
  refine mem_biUnion hBb ⟨mem_image_of_mem f ⟨hxB, hxC⟩, fun h => hfx ?_⟩
  exact qInt_mono (image_mono (inter_subset_inter_left C hBU)) h

/-- Prajs's Theorem 1.2, in the form used later (the agents' proof): if the quasi-interiors of
`f '' (U ∩ C)` and `g '' (V ∩ D)` meet in a second-countable Baire space, then some common value
`f x = g y` is attained at points `x ∈ U ∩ C` and `y ∈ V ∩ D` at which `f` and `g` are
quasi-interior relative to `C` and `D`. -/
theorem exists_isQIWithin_pair [BaireSpace Y] [SecondCountableTopology Y]
    [SecondCountableTopology P] [SecondCountableTopology R] {f : P → Y} {g : R → Y}
    {C : Set P} {D : Set R}
    (hf : ∀ U, IsOpen U → BaireMeasurableSet (f '' (U ∩ C)))
    (hg : ∀ V, IsOpen V → BaireMeasurableSet (g '' (V ∩ D)))
    {U : Set P} {V : Set R} (_hU : IsOpen U) (_hV : IsOpen V)
    (hne : (qInt (f '' (U ∩ C)) ∩ qInt (g '' (V ∩ D))).Nonempty) :
    ∃ x ∈ U ∩ C, ∃ y ∈ V ∩ D, f x = g y ∧ IsQIWithin f C x ∧ IsQIWithin g D y := by
  obtain ⟨Mf, hMf, hfM⟩ := exists_isMeagre_of_not_isQIWithin hf
  obtain ⟨Mg, hMg, hgM⟩ := exists_isMeagre_of_not_isQIWithin hg
  set Af := f '' (U ∩ C)
  set Ag := g '' (V ∩ D)
  have hE : IsMeagre ((qInt Af \ Af) ∪ Mf ∪ ((qInt Ag \ Ag) ∪ Mg)) :=
    ((isMeagre_qInt_diff Af).union hMf).union ((isMeagre_qInt_diff Ag).union hMg)
  have hW : ¬ IsMeagre (qInt Af ∩ qInt Ag) :=
    not_isMeagre_of_isOpen ((isOpen_qInt _).inter (isOpen_qInt _)) hne
  obtain ⟨z, ⟨hzf, hzg⟩, hzE⟩ :
      ((qInt Af ∩ qInt Ag) \ ((qInt Af \ Af) ∪ Mf ∪ ((qInt Ag \ Ag) ∪ Mg))).Nonempty := by
    by_contra hcon
    rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hcon
    exact hW (hE.mono hcon)
  have hzAf : z ∈ Af := by_contra fun h => hzE (Or.inl (Or.inl ⟨hzf, h⟩))
  have hzAg : z ∈ Ag := by_contra fun h => hzE (Or.inr (Or.inl ⟨hzg, h⟩))
  have hzMf : z ∉ Mf := fun h => hzE (Or.inl (Or.inr h))
  have hzMg : z ∉ Mg := fun h => hzE (Or.inr (Or.inr h))
  obtain ⟨x, hx, rfl⟩ := hzAf
  obtain ⟨y, hy, hxy⟩ := hzAg
  exact ⟨x, hx, y, hy, hxy.symm, Classical.byContradiction fun h => hzMf (hfM x hx.2 h),
    Classical.byContradiction fun h => hzMg (hxy ▸ hgM y hy.2 h)⟩

/-- Quasi-interiority is transported along a map `ψ` continuous on `C` and mapping `C` into `C'`,
and a homeomorphism `h` of the target such that `f' ∘ ψ = h ∘ f` on `C`. -/
theorem IsQIWithin.transport {f : P → Y} {f' : P' → Y} {C : Set P} {C' : Set P'} {ψ : P → P'}
    (hψ : ContinuousOn ψ C) (hmaps : Set.MapsTo ψ C C') (h : Y ≃ₜ Y)
    (hcomm : ∀ r ∈ C, f' (ψ r) = h (f r)) {x : P} (hx : x ∈ C) (hq : IsQIWithin f C x) :
    IsQIWithin f' C' (ψ x) := by
  intro U' hU' hxU'
  obtain ⟨U, hU, hUeq⟩ := continuousOn_iff'.1 hψ U' hU'
  have hxU : x ∈ U := ((hUeq ▸ ⟨hxU', hx⟩ : x ∈ U ∩ C)).1
  have h1 : h (f x) ∈ qInt (h '' (f '' (U ∩ C))) := by
    rw [← h.image_qInt]
    exact mem_image_of_mem h (hq U hU hxU)
  have hsub : h '' (f '' (U ∩ C)) ⊆ f' '' (U' ∩ C') := by
    rintro _ ⟨_, ⟨r, hr, rfl⟩, rfl⟩
    have hr' : r ∈ ψ ⁻¹' U' ∩ C := hUeq ▸ hr
    exact ⟨ψ r, ⟨hr'.1, hmaps hr'.2⟩, hcomm r hr'.2⟩
  rw [hcomm x hx]
  exact qInt_mono hsub h1

end QIWithin

end TopologyByExample.OpenProblems.Solutions.UniformlyPathConnected

end
end _Consolidated_004

-- Source: UniformlyPathConnected/Main.lean
section _Consolidated_005

/-!
# Path connected homogeneous continua are uniformly path connected

This file proves the main result (Theorem 2.7) of J. R. Prajs, *Uniformly path connected
homogeneous continua*, Topology Proc. 48 (2016) 299–308: a compact, homogeneous, path connected
metric space `X` is uniformly path connected, in the form of the catalogue's
`IsUniformlyPathConnected` (a family of paths joining every pair of points, with a common bound on
the oscillation over the intervals `[k/n, (k+1)/n]`).

Paths are elements of `C(I, X)` with the sup metric; `pathsFrom x` is the set of paths starting at
`x`, and the destination of a path `p` is `p 1`.

## Relation to the paper

* `goodPairs x₀` is the set of pairs `(p, q)` with `p` starting at `x₀`, `p 1 = q 1`, and the
  destination map quasi-interior (within the relevant set of paths) at `p` and at `q`. It replaces
  Prajs's set `F^Λ_{x₀}` of paths `p ∗ q⁻¹`: the map `(p, q) ↦ p ∗ q⁻¹` is an isometry for the max
  metric, so we work with the pairs and the destination `(p, q) ↦ q 0`.
* `goodPairs_dest_surjective` replaces Prajs's Propositions 2.1, 2.4 and the surjectivity part of
  Proposition 2.5: we apply our version of his Theorem 1.2 to the destination maps from `x₀` and
  from `x`, with the whole path spaces as the open sets. This argument is the agents' own.
* `goodPairs_dest_nhds` is Prajs's Proposition 2.6, in pair form, following his argument (the
  Effros theorem moves the second path to start at a nearby point; Theorem 1.2 then supplies the
  new pair).
* In place of Prajs's Theorem 1.3 (an open map from a complete space onto a compact space has a
  compact section), which would need his Proposition 2.1, Lemma 2.2, Theorem 2.3 and the
  completeness part of Proposition 2.5, we use a variant (`exists_isCompact_image_eq_univ`) that
  needs openness only at the points of a set, without completeness of the set. In place of the
  Cantor fan and Kuperberg's characterization we use `upc_of_isCompact_pairs`. Both are the
  agents' own arguments.
* Prajs's Theorems 1.1 and 1.2 are replaced by `exists_isQIWithin_pair` (see the docstring of
  `UniformlyPathConnected.QuasiInterior`), with the Baire property of the images of open sets
  supplied by `UniformlyPathConnected.AnalyticBaire`, and the Effros theorem by
  `effros_pointwise`.

Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Metric unitInterval

namespace TopologyByExample.OpenProblems.Solutions.UniformlyPathConnected

variable {X : Type*} [MetricSpace X] [CompactSpace X]

/-- The paths in `X` starting at `x`. -/
def pathsFrom (x : X) : Set C(I, X) := {p | p 0 = x}

/-- The destination `p 1` of a path. -/
def dest (p : C(I, X)) : X := p 1

omit [CompactSpace X] in
/-- The set of paths starting at `x` is closed. -/
theorem isClosed_pathsFrom (x : X) : IsClosed (pathsFrom x) :=
  isClosed_eq (continuous_eval_const 0) continuous_const

omit [CompactSpace X] in
/-- The destination map is continuous. -/
theorem continuous_dest : Continuous (dest : C(I, X) → X) := continuous_eval_const 1

/-- Destinations of an open set of paths from `x` form a set with the Baire property. -/
theorem baireMeasurableSet_dest_image (x : X) (U : Set C(I, X)) (hU : IsOpen U) :
    BaireMeasurableSet (dest '' (U ∩ pathsFrom x)) :=
  baireMeasurableSet_image_inter continuous_dest hU (isClosed_pathsFrom x)

/-- Pairs of paths `(p, q)` from `x₀` and from `q 0` to a common point, at which the destination
maps are quasi-interior. -/
def goodPairs (x₀ : X) : Set (C(I, X) × C(I, X)) :=
  {z | z.1 0 = x₀ ∧ z.1 1 = z.2 1 ∧ IsQIWithin dest (pathsFrom x₀) z.1 ∧
    IsQIWithin dest (pathsFrom (z.2 0)) z.2}

omit [CompactSpace X] in
/-- In a path connected space, every point is the destination of a path from `x`. -/
theorem dest_image_pathsFrom [PathConnectedSpace X] (x : X) :
    dest '' (univ ∩ pathsFrom x) = univ := by
  refine eq_univ_of_forall fun y ↦ ?_
  obtain ⟨γ⟩ := PathConnectedSpace.joined x y
  exact ⟨γ.toContinuousMap, ⟨trivial, γ.source⟩, γ.target⟩

/-- Every point is the starting point of the second path of a good pair. -/
theorem goodPairs_dest_surjective [PathConnectedSpace X] (x₀ x : X) :
    ∃ z ∈ goodPairs x₀, z.2 0 = x := by
  have hne : (qInt (dest '' (univ ∩ pathsFrom x₀)) ∩
      qInt (dest '' (univ ∩ pathsFrom x))).Nonempty := by
    rw [dest_image_pathsFrom, dest_image_pathsFrom, qInt_univ, inter_self]
    exact ⟨x, trivial⟩
  obtain ⟨p, ⟨-, hp⟩, q, ⟨-, hq⟩, hpq, hpQ, hqQ⟩ :=
    exists_isQIWithin_pair (baireMeasurableSet_dest_image x₀)
      (baireMeasurableSet_dest_image x) isOpen_univ isOpen_univ hne
  refine ⟨(p, q), ⟨hp, hpq, hpQ, ?_⟩, hq⟩
  simpa only [show q 0 = x from hq] using hqQ

/-- The destination of the second path is open at every good pair (Prajs, Proposition 2.6). -/
theorem goodPairs_dest_nhds (hX : ∀ x y : X, ∃ h : X ≃ₜ X, h x = y) (x₀ : X)
    {z : C(I, X) × C(I, X)} (hz : z ∈ goodPairs x₀) {ε : ℝ} (hε : 0 < ε) :
    (fun w : C(I, X) × C(I, X) ↦ w.2 0) '' (ball z ε ∩ goodPairs x₀) ∈ 𝓝 (z.2 0) := by
  obtain ⟨p, q⟩ := z
  obtain ⟨hp0, hpq, hpQ, hqQ⟩ := hz
  simp only at hp0 hpq hpQ hqQ ⊢
  set c := q 0 with hc
  have hε2 : 0 < ε / 2 := half_pos hε
  -- the open set `W` of destinations reachable near `p`
  set W := qInt (dest '' (ball p (ε / 2) ∩ pathsFrom x₀)) with hW
  have hpW : q 1 ∈ W := hpq ▸ hpQ _ isOpen_ball (mem_ball_self hε2)
  obtain ⟨η₀, hη₀, hη₀W⟩ := Metric.isOpen_iff.1 (isOpen_qInt _) _ hpW
  set η := min η₀ (ε / 2)
  have hη : 0 < η := lt_min hη₀ hε2
  obtain ⟨δ, hδ, hδh⟩ := effros_pointwise hX c hη
  refine Filter.mem_of_superset (ball_mem_nhds c hδ) fun c' hc' ↦ ?_
  obtain ⟨h, hhc, hhη⟩ := hδh c' (mem_ball.1 hc')
  set r : C(I, X) := h.toContinuousMap.comp q with hr
  have hr0 : r 0 = c' := by simp only [hr, ContinuousMap.comp_apply, ← hc,
      Homeomorph.coe_toContinuousMap, hhc]
  have hrq : dist r q < η := (ContinuousMap.dist_lt_iff hη).2 fun t ↦ hhη (q t)
  have hrW : dest r ∈ W := hη₀W (by
    change dist (h (q 1)) (q 1) < η₀
    exact (hhη (q 1)).trans_le (min_le_left _ _))
  -- quasi-interiority transported by `h`
  have hrQ : IsQIWithin dest (pathsFrom c') r := by
    refine IsQIWithin.transport (f := dest) (C := pathsFrom c)
      (ψ := fun s : C(I, X) ↦ h.toContinuousMap.comp s)
      (ContinuousMap.continuous_postcomp _).continuousOn ?_ h ?_ rfl hqQ
    · intro s hs
      simp only [pathsFrom, mem_ofPred_eq] at hs ⊢
      simp only [ContinuousMap.comp_apply, hs, Homeomorph.coe_toContinuousMap, hhc]
    · intro s _
      rfl
  have hrV : dest r ∈ qInt (dest '' (ball r (ε / 2) ∩ pathsFrom c')) :=
    hrQ _ isOpen_ball (mem_ball_self hε2)
  obtain ⟨p', ⟨hp'U, hp'0⟩, q', ⟨hq'V, hq'0⟩, hp'q', hp'Q, hq'Q⟩ :=
    exists_isQIWithin_pair (baireMeasurableSet_dest_image x₀)
      (baireMeasurableSet_dest_image c') isOpen_ball isOpen_ball ⟨dest r, hrW, hrV⟩
  have hq'0' : q' 0 = c' := hq'0
  refine ⟨(p', q'), ⟨?_, ⟨hp'0, hp'q', hp'Q, by simpa [hq'0'] using hq'Q⟩⟩, hq'0'⟩
  rw [mem_ball, Prod.dist_eq]
  refine max_lt ((mem_ball.1 hp'U).trans (half_lt_self hε)) ?_
  calc dist q' q ≤ dist q' r + dist r q := dist_triangle _ _ _
    _ < ε / 2 + ε / 2 := add_lt_add (mem_ball.1 hq'V) (hrq.trans_le (min_le_right _ _))
    _ = ε := add_halves ε

/-- **Prajs's theorem** (Topology Proc. 48 (2016), Theorem 2.7), in the catalogue's form: a
nonempty compact, homogeneous, path connected metric space is uniformly path connected. -/
theorem uniformlyPathConnected_of_homogeneous {X : Type*} [MetricSpace X] [CompactSpace X]
    [Nonempty X] [PathConnectedSpace X] (hX : ∀ x y : X, ∃ h : X ≃ₜ X, h x = y) :
    ∃ F : Set (C(unitInterval, X)),
      (∀ x y : X, ∃ f ∈ F, f 0 = x ∧ f 1 = y) ∧
      ∀ ε : ℝ, 0 < ε → ∃ n : ℕ, 0 < n ∧ ∀ f ∈ F, ∀ k : Fin n, ∀ s t : unitInterval,
        (k.val : ℝ) / (n : ℝ) ≤ s.val → s.val ≤ ((k.val + 1 : ℕ) : ℝ) / (n : ℝ) →
        (k.val : ℝ) / (n : ℝ) ≤ t.val → t.val ≤ ((k.val + 1 : ℕ) : ℝ) / (n : ℝ) →
        dist (f s) (f t) < ε := by
  obtain ⟨x₀⟩ := ‹Nonempty X›
  have hsurj : (fun w : C(I, X) × C(I, X) ↦ w.2 0) '' goodPairs x₀ = univ :=
    eq_univ_of_forall fun x ↦ (goodPairs_dest_surjective x₀ x).imp fun z hz ↦ hz
  obtain ⟨K, hK, hKS, hKsurj⟩ := exists_isCompact_image_eq_univ
    ((continuous_eval_const 0).comp continuous_snd) hsurj
    fun z hz r hr ↦ goodPairs_dest_nhds hX x₀ hz hr
  have hcl : closure (goodPairs x₀) ⊆ {z : C(I, X) × C(I, X) | z.1 0 = x₀ ∧ z.1 1 = z.2 1} :=
    closure_minimal (fun z hz ↦ ⟨hz.1, hz.2.1⟩)
      ((isClosed_eq ((continuous_eval_const 0).comp continuous_fst) continuous_const).inter
        (isClosed_eq ((continuous_eval_const 1).comp continuous_fst)
          ((continuous_eval_const 1).comp continuous_snd)))
  refine upc_of_isCompact_pairs x₀ K hK (fun z hz ↦ hcl (hKS hz)) fun x ↦ ?_
  obtain ⟨z, hzK, hz⟩ := (hKsurj.symm ▸ mem_univ x : x ∈ _ '' K)
  exact ⟨z, hzK, hz⟩

end TopologyByExample.OpenProblems.Solutions.UniformlyPathConnected

end
end _Consolidated_005
