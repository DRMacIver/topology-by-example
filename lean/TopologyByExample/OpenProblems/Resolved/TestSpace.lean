/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Plank
public import TopologyByExample.OpenProblems.Definitions
import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242
import TopologyByExample.OpenProblems.Resolved.AttachDim
import TopologyByExample.OpenProblems.Resolved.Basic
import TopologyByExample.Theorems.PolishSpacesExamples
import Mathlib.Order.Filter.AtTopBot.ModEq

/-!
# Compacta of covering dimension one and large large inductive dimension

For every `d` there is a compact Hausdorff space of covering dimension at most one whose large
inductive dimension is greater than `d`. The spaces are built by recursion. Attach to the unit
interval infinitely many copies of a compactum `N` at each point, and then attach copies of
`OnePoint ℕ × N` along the convergent sequences of the resulting space. If the complement of two
disjoint open sets `W` and `V` separates the ends of the interval, then it contains a copy of `N`:
either some point of the interval has a neighbourhood that misses both sets, and this neighbourhood
contains a copy of `N`, or there is a point of the interval in the closure of both sets, and then
the limit fibre of some block over a sequence with terms alternately in `W` and `V` lies in the
complement.

That covering and inductive dimension of compacta may differ to this extent is a theorem of
P. Vopěnka (1958).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.Attach

variable (N : Type) [TopologicalSpace N]

/-- The attaching maps of the first step. -/
def constMap (i : unitInterval × ℕ) (_ : N) : unitInterval := i.1

theorem continuous_constMap (i : unitInterval × ℕ) : Continuous (constMap N i) := continuous_const

/-- The interval with infinitely many copies of `N` at each point. -/
abbrev Hairy : Type := Space (constMap N)

/-- The test space obtained from `N`. -/
abbrev Next : Type := Plank (Hairy N) N

variable {N} [CompactSpace N] [T2Space N]

/-- A point of the interval in the closure of an open set is the limit of a sequence in this set. -/
theorem exists_seq {W : Set (Hairy N)} {c : unitInterval}
    (hc : base (constMap N) c ∈ closure W) :
    ∃ a : ℕ → Hairy N, (∀ n, a n ∈ W) ∧ Tendsto a atTop (𝓝 (base (constMap N) c)) := by
  classical
  obtain ⟨O, hO⟩ := (𝓝 c).exists_antitone_basis
  let r : ℕ × Hairy N → ℕ × Hairy N → Prop := fun x y ↦ x.1 < y.1 ∧
    ∀ i, x.2 ∈ range (block (constMap N) i) → y.2 ∉ range (block (constMap N) i)
  obtain ⟨f, hf, hr⟩ := exists_seq_of_forall_finset_exists
    (fun x : ℕ × Hairy N ↦ x.2 ∈ W ∧ proj _ x.2 ∈ O x.1) r (by
      intro s _
      have hC : ∀ x : ℕ × Hairy N, ∃ C : Set (Hairy N), IsClosed C ∧ base (constMap N) c ∉ C ∧
          ∀ i, x.2 ∈ range (block (constMap N) i) → range (block (constMap N) i) ⊆ C := by
        intro x
        by_cases h : ∃ i, x.2 ∈ range (block (constMap N) i)
        · obtain ⟨i, p, hp⟩ := h
          refine ⟨range (block (constMap N) i),
            (isClopen_range_block (continuous_constMap N) i).1, ?_, ?_⟩
          · rintro ⟨q, hq⟩
            exact block_ne_base _ _ _ _ hq
          · rintro j ⟨q, hq⟩
            rw [block_index _ (hq.trans hp.symm)]
        · exact ⟨∅, isClosed_empty, by simp, fun i hi ↦ (h ⟨i, hi⟩).elim⟩
      choose C hC hcC hCi using hC
      let m := s.sup Prod.fst + 1
      have hG : (interior (O m)).Nonempty ∧ c ∈ interior (O m) :=
        have h := mem_interior_iff_mem_nhds.2 (hO.toHasBasis.mem_of_mem trivial : O m ∈ 𝓝 c)
        ⟨⟨c, h⟩, h⟩
      obtain ⟨z, ⟨hz, hzC⟩, hzW⟩ := mem_closure_iff.1 hc
        (proj _ ⁻¹' interior (O m) \ ⋃ x ∈ s, C x)
        ((isOpen_interior.preimage (continuous_proj _)).sdiff
          (isClosed_biUnion_finset fun x _ ↦ hC x))
        ⟨hG.2, fun h ↦ by
          obtain ⟨x, -, hx⟩ := mem_iUnion₂.1 h
          exact hcC x hx⟩
      refine ⟨(m, z), ⟨hzW, interior_subset hz⟩, fun x hx ↦ ⟨?_, fun i hi hi' ↦ ?_⟩⟩
      · exact Nat.lt_succ_of_le (Finset.le_sup (f := Prod.fst) hx)
      · exact hzC (mem_biUnion hx (hCi x i hi hi')))
  have hmono : StrictMono fun n ↦ (f n).1 := fun m n h ↦ (hr m n h).1
  refine ⟨fun n ↦ (f n).2, fun n ↦ (hf n).1, ?_⟩
  rw [tendsto_nhds]
  intro G hG hcG
  obtain ⟨U, E, hU, hcU, hUG, hE⟩ := exists_nhds hG hcG
  obtain ⟨k, -, hk⟩ := hO.toHasBasis.mem_iff.1 (hU.mem_nhds hcU)
  have h1 : ∀ᶠ n in atTop, proj _ (f n).2 ∈ U := by
    filter_upwards [eventually_ge_atTop k] with n hn
    exact hk (hO.antitone (hn.trans (hmono.id_le n)) (hf n).2)
  have h2 : ∀ᶠ n in atTop, ∀ i ∈ E, (f n).2 ∉ range (block (constMap N) i) := by
    rw [eventually_all_finset]
    intro i _
    by_cases h : ∃ n, (f n).2 ∈ range (block (constMap N) i)
    · obtain ⟨n, hn⟩ := h
      filter_upwards [eventually_gt_atTop n] with m hm
      exact (hr n m hm).2 i hn
    · push Not at h
      exact .of_forall h
  filter_upwards [h1, h2] with n hn hn'
  rcases cases _ (f n).2 with ⟨b, hb⟩ | ⟨i, p, hp⟩
  · rw [mem_preimage, hb]
    rw [hb] at hn
    exact hUG b hn
  · rw [mem_preimage, hp]
    rw [hp] at hn
    exact hE i (fun hi ↦ hn' i hi ⟨p, hp.symm⟩) p hn

/-- The complement of two disjoint open sets which contain the two ends of the interval contains a
copy of `N`. -/
theorem exists_copy_of_separation {W V : Set (Next N)} (hW : IsOpen W) (hV : IsOpen V)
    (hWV : Disjoint W V) (h0 : base _ (base _ 0) ∈ W) (h1 : base _ (base _ 1) ∈ V) :
    ∃ e : N → Next N, IsClosedEmbedding e ∧ ∀ y, e y ∉ W ∧ e y ∉ V := by
  have := compactSpace (continuous_constMap N)
  have hW' := hW.preimage (continuous_base (plankMap (Hairy N) N))
  have hV' := hV.preimage (continuous_base (plankMap (Hairy N) N))
  set W' := base (plankMap (Hairy N) N) ⁻¹' W
  set V' := base (plankMap (Hairy N) N) ⁻¹' V
  let b := base (constMap N)
  have hb : Continuous b := continuous_base _
  by_cases hc : ∃ c, b c ∈ closure W' ∧ b c ∈ closure V'
  · obtain ⟨c, hcW, hcV⟩ := hc
    obtain ⟨u, huW, hu⟩ := exists_seq hcW
    obtain ⟨v, hvV, hv⟩ := exists_seq hcV
    let a : ℕ → Hairy N := fun n ↦ if Even n then u n else v n
    have ha : Tendsto a atTop (𝓝 (b c)) := hu.if' hv
    obtain ⟨ξ, hξ⟩ := exists_copy (S := N) ha (W := fun n ↦ if Even n then W else V)
      (fun n ↦ by split_ifs <;> assumption) (fun n ↦ by
        by_cases h : Even n <;> simp only [a, h, ite_true, ite_false]
        · exact huW n
        · exact hvV n)
    let i : Seqs (Hairy N) := (⟨(a, b c), ha⟩, ξ)
    have hcont : ∀ y : N, Continuous fun n : OnePoint ℕ ↦ block (plankMap (Hairy N) N) i (n, y) :=
      fun y ↦ (continuous_block (continuous_plankMap _ _) i).comp (by fun_prop)
    have hlim : ∀ y : N, Tendsto (fun n : ℕ ↦ block (plankMap (Hairy N) N) i ((n : OnePoint ℕ), y))
        atTop (𝓝 (block (plankMap (Hairy N) N) i (OnePoint.infty, y))) := fun y ↦
      ((OnePoint.continuous_iff_from_nat _).1 (hcont y))
    refine ⟨_, isClosedEmbedding_limit i, fun y ↦ ⟨fun hy ↦ ?_, fun hy ↦ ?_⟩⟩
    · obtain ⟨n, hn, hn'⟩ := (((hlim y).eventually (hW.mem_nhds hy)).and_frequently
        (Nat.frequently_odd)).exists
      have h := hξ n y
      rw [ite_eq_right (Nat.not_even_iff_odd.2 hn')] at h
      exact disjoint_left.1 hWV hn h
    · obtain ⟨n, hn, hn'⟩ := (((hlim y).eventually (hV.mem_nhds hy)).and_frequently
        (Nat.frequently_even)).exists
      have h := hξ n y
      rw [ite_eq_left hn'] at h
      exact disjoint_left.1 hWV h hn
  · push Not at hc
    obtain ⟨r, hr⟩ : ∃ r, r ∉ b ⁻¹' closure W' ∪ b ⁻¹' closure V' := by
      by_contra! h
      obtain ⟨x, -, hx, hx'⟩ := isPreconnected_closed_iff.1
        (isPreconnected_univ (α := unitInterval))
        _ _ (isClosed_closure.preimage hb) (isClosed_closure.preimage hb) (fun x _ ↦ h x)
        ⟨0, trivial, subset_closure h0⟩ ⟨1, trivial, subset_closure h1⟩
      exact hc x hx hx'
    obtain ⟨O, E, -, hrO, -, hE⟩ := exists_nhds (G := (closure W' ∪ closure V')ᶜ)
      (isClosed_closure.union isClosed_closure).isOpen_compl (b := r) hr
    obtain ⟨n, hn⟩ := Infinite.exists_notMem_finset (E.image Prod.snd)
    refine ⟨fun y ↦ base _ (block _ (r, n) y), isClosedEmbedding_base.comp
      (isClosedEmbedding_block (continuous_constMap N) _), fun y ↦ ?_⟩
    have := hE (r, n) (fun h ↦ hn (Finset.mem_image_of_mem _ h)) y hrO
    exact ⟨fun h ↦ this (Or.inl (subset_closure h)), fun h ↦ this (Or.inr (subset_closure h))⟩

omit [CompactSpace N] [T2Space N] in
/-- A closed embedding whose values lie in a closed set, as a map into this set. -/
theorem isClosedEmbedding_codRestrict {X : Type} [TopologicalSpace X] {e : N → X}
    (he : IsClosedEmbedding e) {C : Set X} (hC : IsClosed C) (h : ∀ y, e y ∈ C) :
    IsClosedEmbedding fun y ↦ (⟨e y, h y⟩ : C) :=
  (IsClosedEmbedding.of_comp_iff hC.isClosedEmbedding_subtypeVal).1 he

/-- Large inductive dimension is monotone on closed subspaces. -/
theorem largeInductiveDimLe_of_isClosedEmbedding {k : ℕ} : ∀ {X Y : Type} [TopologicalSpace X]
    [TopologicalSpace Y] {e : Y → X}, IsClosedEmbedding e → LargeInductiveDimLe k X →
      LargeInductiveDimLe k Y := by
  induction k with
  | zero =>
    intro X Y _ _ e he h F U hF hU hFU
    obtain ⟨U', hU', rfl⟩ := he.isInducing.isOpen_iff.1 hU
    obtain ⟨V, hV, hFV, hVU, hd⟩ := h (e '' F) U' (he.isClosedMap F hF) hU' (image_subset_iff.2 hFU)
    refine ⟨e ⁻¹' V, hV.preimage he.continuous, image_subset_iff.1 hFV, preimage_mono hVU, ?_⟩
    exact subset_empty_iff.1 ((he.continuous.frontier_preimage_subset V).trans (by simp [hd]))
  | succ k ih =>
    intro X Y _ _ e he h F U hF hU hFU
    obtain ⟨U', hU', rfl⟩ := he.isInducing.isOpen_iff.1 hU
    obtain ⟨V, hV, hFV, hVU, hd⟩ := h (e '' F) U' (he.isClosedMap F hF) hU' (image_subset_iff.2 hFU)
    refine ⟨e ⁻¹' V, hV.preimage he.continuous, image_subset_iff.1 hFV, preimage_mono hVU, ?_⟩
    exact ih (isClosedEmbedding_codRestrict
      (he.comp isClosed_frontier.isClosedEmbedding_subtypeVal) isClosed_frontier
      fun y ↦ he.continuous.frontier_preimage_subset V y.property) hd

theorem not_largeInductiveDimLe_next {d : ℕ} (h : ¬ LargeInductiveDimLe d N) :
    ¬ LargeInductiveDimLe (d + 1) (Next N) := by
  have := compactSpace (continuous_constMap N)
  have := compactSpace (continuous_plankMap (Hairy N) N)
  let p : unitInterval → Next N := fun t ↦ base _ (base _ t)
  have h01 : p 0 ≠ p 1 := fun h ↦ zero_ne_one (base_injective _ (base_injective _ h))
  obtain ⟨U, V, hU, hV, h0U, h1V, hUV⟩ := t2_separation h01
  intro h'
  obtain ⟨W, hW, h0, hWU, hd⟩ := h' {p 0} U isClosed_singleton hU (singleton_subset_iff.2 h0U)
  have h1 : p 1 ∈ (closure W)ᶜ := fun h ↦
    disjoint_left.1 (hUV.closure_left hV) (closure_mono hWU h) h1V
  obtain ⟨e, he, heW⟩ := exists_copy_of_separation hW isClosed_closure.isOpen_compl
    (disjoint_compl_right.mono_left subset_closure) (h0 rfl) h1
  have hef : ∀ y, e y ∈ frontier W := fun y ↦
    ⟨not_not.1 (heW y).2, by rw [hW.interior_eq]; exact (heW y).1⟩
  exact h (largeInductiveDimLe_of_isClosedEmbedding
    (isClosedEmbedding_codRestrict he isClosed_frontier hef) hd)

/-- For every `d` there is a compact Hausdorff space of covering dimension at most one and large
inductive dimension greater than `d`. -/
theorem exists_space (d : ℕ) : ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧
    TopologyByExample.CoveringDimLe X 1 ∧ ¬ LargeInductiveDimLe d X := by
  induction d with
  | zero =>
    refine ⟨unitInterval, inferInstance, inferInstance, inferInstance,
      PolishSpaces.unitInterval_dimAtMostOne.out, fun h ↦ ?_⟩
    obtain ⟨C, hC, h0, h1⟩ := Solutions.TbeOp1242.largeInductiveDimLe_zero_iff.1 h {0} {1}
      isClosed_singleton isClosed_singleton (by simp)
    rcases isClopen_iff.1 hC with rfl | rfl
    · exact (h0 rfl).elim
    · exact disjoint_left.1 h1 (mem_univ 1) rfl
  | succ d ih =>
    obtain ⟨N, _, _, _, hN, hd⟩ := ih
    have := compactSpace (continuous_constMap N)
    exact ⟨Next N, inferInstance, compactSpace (continuous_plankMap (Hairy N) N), inferInstance,
      coveringDimLe_plank (coveringDimLe (continuous_constMap N)
        PolishSpaces.unitInterval_dimAtMostOne.out fun _ ↦ hN) hN,
      not_largeInductiveDimLe_next hd⟩

end TopologyByExample.OpenProblems.Resolved.Attach
