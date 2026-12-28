/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ChainMeasure
import TopologyByExample.OpenProblems.Resolved.TreeHurewicz
import Mathlib.MeasureTheory.MeasurableSpace.Card

/-!
# A tower of couplings

Under the continuum hypothesis we construct a decreasing sequence of couplings of length `ℵ₁`,
together with countable sets of points. At each stage the letters of the coupling, with their finite
changes, and at most two more points form a part of a set `Y`, which is a chain in each column. The
set `X ⊇ Y` contains further points that witness that certain matrices of Borel sets do not consist
of chains of traces. For all other matrices, a selection is made that works for all later points.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter MeasureTheory Cardinal

namespace TopologyByExample.OpenProblems.Resolved.RandomTowers

/-- Two points of a coupling that agree with the letters of the coupling at almost all positions of
each column, but are separated in both directions by infinitely many members of a given set. -/
theorem Coupling.exists_crossing (A : Coupling) {F : Set (ℕ × (ℕ × ℕ))}
    (hF : ∀ n, {p ∈ F | col p.1 = n}.Finite)
    (h : {p ∈ F | Below (A.letter p.1) p.2}.Infinite) :
    ∃ x : ℕ → ℕ → ℕ × ℕ, (∀ r, x r ∈ A.points) ∧
      (∀ r n, ∀ᶠ j in atTop, col j = n → x r j = A.letter j) ∧
      ∀ r < 2, ∀ s < 2, r ≠ s → {p ∈ F | Below (x r p.1) p.2 ∧ ¬Below (x s p.1) p.2}.Infinite := by
  classical
  have h1 (N : ℕ) : ∃ p, (p ∈ F ∧ Below (A.letter p.1) p.2) ∧ N < A.lev p.1 ∧ N < col p.1 := by
    by_contra! hcon
    have hcol (S : Set ℕ) (hS : S.Finite) : {p ∈ F | col p.1 ∈ S}.Finite :=
      (hS.biUnion fun n _ ↦ hF n).subset fun p hp ↦ mem_biUnion hp.2 ⟨hp.1, rfl⟩
    have hlev : {j | A.lev j ≤ N}.Finite := by
      have := A.tendsto.eventually_gt_atTop N
      rw [← Nat.cofinite_eq_atTop] at this
      exact Finite.subset this fun j (hj : A.lev j ≤ N) (hj' : N < A.lev j) ↦
        hj.not_gt hj'
    refine h (((hcol _ (finite_Iic N)).union (hcol _ (hlev.image col))).subset fun p hp ↦ ?_)
    rcases lt_or_ge N (A.lev p.1) with h2 | h2
    · exact .inl ⟨hp.1, hcon p hp h2⟩
    · exact .inr ⟨hp.1, mem_image_of_mem _ h2⟩
  choose g hg hgl hgc using h1
  obtain ⟨φ, hφ, hφl⟩ := strictMono_subseq_of_tendsto_atTop (u := fun N ↦ A.lev (g N).1)
    (tendsto_atTop_mono (fun N ↦ (hgl N).le) tendsto_id)
  let a (i : ℕ) := g (φ i)
  have hinj {i i' : ℕ} (h : A.lev (a i).1 = A.lev (a i').1) : i = i' := hφl.injective h
  choose c hc hcb using fun i ↦ exists_not_below (A.letter (a i).1) (a i).2
    (m := A.lev (a i).1) ((Nat.succ_le_succ (Nat.zero_le _)).trans (hgl (φ i)))
  let E (r l : ℕ) : ℕ × ℕ := if h : ∃ i, i % 2 = r ∧ A.lev (a i).1 = l then c h.choose else 0
  have hE1 (r i : ℕ) (hi : i % 2 = r) : E r (A.lev (a i).1) = c i := by
    have h2 : ∃ i', i' % 2 = r ∧ A.lev (a i').1 = A.lev (a i).1 := ⟨i, hi, rfl⟩
    simp only [E, dite_eq_left h2]
    exact congrArg c (hinj h2.choose_spec.2)
  have hE0 (r i : ℕ) (hi : i % 2 ≠ r) : E r (A.lev (a i).1) = 0 :=
    dite_eq_right fun ⟨i', h2, h3⟩ ↦ hi (hinj h3 ▸ h2)
  have hEmem (r l) : E r l ∈ letters l := by
    by_cases h2 : ∃ i, i % 2 = r ∧ A.lev (a i).1 = l
    · simp only [E, dite_eq_left h2]
      have := hc h2.choose
      rwa [h2.choose_spec.2] at this
    · simp only [E, dite_eq_right h2]
      exact zero_mem_letters l
  refine ⟨fun r j ↦ comp (A.letter j) (E r (A.lev j)),
    fun r ↦ ⟨E r, hEmem r, .of_forall fun _ ↦ rfl⟩, fun r n ↦ ?_, fun r hr s hs hrs ↦ ?_⟩
  · have ha : Tendsto (fun i ↦ (a i).1) atTop atTop := by
      have h2 : Function.Injective fun i ↦ (a i).1 := fun i i' h ↦ hinj (congrArg A.lev h)
      have := h2.tendsto_cofinite
      rwa [Nat.cofinite_eq_atTop] at this
    obtain ⟨I, hI⟩ := eventually_atTop.mp (ha.eventually A.col_eq)
    obtain ⟨B, hB⟩ := ((finite_Iio (max n I)).image fun i ↦ A.lev (a i).1).bddAbove
    filter_upwards [A.pure n, A.col_eq, A.tendsto.eventually_gt_atTop B] with j h2 h3 h4 h5
    have h6 : E r (A.lev j) = 0 := dite_eq_right fun ⟨i, _, hi⟩ ↦ by
      rcases lt_or_ge i (max n I) with h7 | h7
      · exact (hB (mem_image_of_mem _ h7)).not_gt (hi.symm ▸ h4)
      · have h8 := hI i ((le_max_right _ _).trans h7)
        rw [hi] at h8
        have h9 := (h8 (h2 h5)).symm.trans ((h3 (h2 h5)).trans h5)
        have h10 := hgc (φ i)
        have h11 := hφ.le_apply (x := i)
        have h12 := (le_max_left _ _).trans h7
        change φ i < col (a i).1 at h10
        lia
    simp only [h6, comp_zero]
  · refine infinite_of_injective_forall_mem (f := fun k ↦ a (2 * k + s)) (fun k k' h ↦ ?_)
      fun k ↦ ?_
    · have := hinj (congrArg (fun p : ℕ × (ℕ × ℕ) ↦ A.lev p.1) h)
      lia
    · have h2 : (2 * k + s) % 2 = s := by lia
      refine ⟨(hg _).1, ?_, ?_⟩
      · change Below (comp _ (E r (A.lev (a (2 * k + s)).1))) _
        rw [hE0 r _ (by lia), comp_zero]
        exact (hg _).2
      · change ¬Below (comp _ (E s (A.lev (a (2 * k + s)).1))) _
        rw [hE1 s _ h2]
        exact hcb _

/-- Some row of the matrix has a finite trace at a point of the set, or two points of the set have
traces that are not comparable modulo finite sets. -/
@[expose] def IsBroken (U : ℕ → ℕ → Set (ℕ → ℕ × ℕ)) (S : Set (ℕ → ℕ × ℕ)) : Prop :=
  ∃ n, (∃ x ∈ S, {m | x ∈ U n m}.Finite) ∨ ∃ x ∈ S, ∃ y ∈ S,
    ({m | x ∈ U n m} \ {m | y ∈ U n m}).Infinite ∧ ({m | y ∈ U n m} \ {m | x ∈ U n m}).Infinite

/-- The requirements for one stage of the construction. -/
structure Stage {ι : Type*} (U : ℕ → ℕ → Set (ℕ → ℕ × ℕ)) (F : Set (ℕ × (ℕ × ℕ)))
    (prev : ι → Coupling × Set (ℕ → ℕ × ℕ) × Set (ℕ → ℕ × ℕ))
    (s : Coupling × Set (ℕ → ℕ × ℕ) × Set (ℕ → ℕ × ℕ)) : Prop where
  refines : ∀ i, s.1.Refines (prev i).1
  countable : (s.2.1 ∪ s.2.2).Countable
  subset : ∀ i, s.2.1 ∪ s.2.2 ⊆ (prev i).1.points
  selection : IsBroken U ((⋃ i, (prev i).2.1 ∪ (prev i).2.2) ∪ s.2.1) ∨ ∃ f : ℕ → ℕ,
    ∀ x ∈ (⋃ i, (prev i).2.1 ∪ (prev i).2.2) ∪ (s.2.1 ∪ s.2.2) ∪ s.1.points,
      ∀ᶠ n in atTop, x ∈ U n (f n)
  points : s.2.2 ⊆ s.1.points
  agree : ∀ x ∈ s.2.2, ∀ n, ∀ᶠ j in atTop, col j = n → x j = s.1.letter j
  closed : ∀ x : ℕ → ℕ × ℕ, (∀ᶠ j in atTop, x j = s.1.letter j) → x ∈ s.2.2
  crossing : (∀ n, {p ∈ F | col p.1 = n}.Finite) →
    {p ∈ F | Below (s.1.letter p.1) p.2}.Finite ∨ ∃ y ∈ s.2.2, ∃ z ∈ s.2.2,
      {p ∈ F | Below (y p.1) p.2 ∧ ¬Below (z p.1) p.2}.Infinite ∧
        {p ∈ F | Below (z p.1) p.2 ∧ ¬Below (y p.1) p.2}.Infinite

theorem exists_stage {ι : Type*} [Countable ι] {U : ℕ → ℕ → Set (ℕ → ℕ × ℕ)}
    (hU : ∀ n m, MeasurableSet (U n m)) (F : Set (ℕ × (ℕ × ℕ)))
    (prev : ι → Coupling × Set (ℕ → ℕ × ℕ) × Set (ℕ → ℕ × ℕ))
    (hc : ∀ i, ((prev i).2.1 ∪ (prev i).2.2).Countable)
    (hlow : ∃ A : Coupling, ∀ i, A.Refines (prev i).1) : ∃ s, Stage U F prev s := by
  classical
  obtain ⟨A₀, hA₀⟩ := hlow
  set S : Set (ℕ → ℕ × ℕ) := ⋃ i, (prev i).2.1 ∪ (prev i).2.2
  have hS : S.Countable := countable_iUnion hc
  obtain ⟨A, V, hA, hV, hVA, hsel⟩ : ∃ (A : Coupling) (V : Set (ℕ → ℕ × ℕ)), A.Refines A₀ ∧
      V.Countable ∧ V ⊆ A₀.points ∧ (IsBroken U (S ∪ V) ∨ V = ∅ ∧ ∃ f : ℕ → ℕ,
        ∀ x ∈ S ∪ A.points, ∀ᶠ n in atTop, x ∈ U n (f n)) := by
    by_cases hb : IsBroken U (S ∪ A₀.points)
    · have hmem {x} {T : Set (ℕ → ℕ × ℕ)} (hx : x ∈ S ∪ A₀.points) (hxT : x ∈ T) :
          x ∈ S ∪ T ∩ A₀.points := hx.imp id fun h ↦ ⟨hxT, h⟩
      obtain ⟨n, ⟨x, hx, h⟩ | ⟨x, hx, y, hy, h⟩⟩ := hb
      · exact ⟨A₀, {x} ∩ A₀.points, .refl _, (countable_singleton x).mono inter_subset_left,
          inter_subset_right, .inl ⟨n, .inl ⟨x, hmem hx rfl, h⟩⟩⟩
      · exact ⟨A₀, {x, y} ∩ A₀.points, .refl _, (to_countable {x, y}).mono inter_subset_left,
          inter_subset_right, .inl ⟨n, .inr ⟨x, hmem hx (.inl rfl), y, hmem hy (.inr rfl), h⟩⟩⟩
    · simp only [IsBroken, not_exists, not_or, not_and] at hb
      obtain ⟨B, hB, f, hf⟩ := A₀.exists_refines_selection hU hS (fun n x hx ↦ (hb n).1 x hx)
        fun n x hx y hy ↦ by
          by_contra! h
          exact (hb n).2 x hx y hy h.1 h.2
      exact ⟨B, ∅, hB, countable_empty, empty_subset _, .inr ⟨rfl, f, hf⟩⟩
  let W₀ : Set (ℕ → ℕ × ℕ) := {x | ∀ᶠ j in atTop, x j = A.letter j}
  have hW₀c : W₀.Countable := (countable_range fun v ↦ patch v A.letter).mono fun x hx ↦
    exists_patch hx
  have hW₀A : W₀ ⊆ A.points := fun x hx ↦ Coupling.points_congr hx A.letter_mem_points
  have hW₀a : ∀ x ∈ W₀, ∀ n, ∀ᶠ j in atTop, col j = n → x j = A.letter j :=
    fun x hx n ↦ hx.mono fun j hj _ ↦ hj
  obtain ⟨W, hWW, hWc, hWA, hWa, hWF⟩ : ∃ W, W₀ ⊆ W ∧ W.Countable ∧ W ⊆ A.points ∧
      (∀ x ∈ W, ∀ n, ∀ᶠ j in atTop, col j = n → x j = A.letter j) ∧
        ((∀ n, {p ∈ F | col p.1 = n}.Finite) →
          {p ∈ F | Below (A.letter p.1) p.2}.Finite ∨ ∃ y ∈ W, ∃ z ∈ W,
            {p ∈ F | Below (y p.1) p.2 ∧ ¬Below (z p.1) p.2}.Infinite ∧
              {p ∈ F | Below (z p.1) p.2 ∧ ¬Below (y p.1) p.2}.Infinite) := by
    by_cases h : (∀ n, {p ∈ F | col p.1 = n}.Finite) ∧
        {p ∈ F | Below (A.letter p.1) p.2}.Infinite
    · obtain ⟨x, hx, hxa, hxF⟩ := A.exists_crossing h.1 h.2
      refine ⟨W₀ ∪ range x, subset_union_left, hW₀c.union (countable_range x),
        union_subset hW₀A (range_subset_iff.mpr hx), ?_, fun _ ↦ .inr ⟨x 0, .inr ⟨0, rfl⟩, x 1,
          .inr ⟨1, rfl⟩, hxF 0 two_pos 1 one_lt_two zero_ne_one,
            hxF 1 one_lt_two 0 two_pos one_ne_zero⟩⟩
      rintro y (hy | ⟨r, rfl⟩)
      · exact hW₀a y hy
      · exact hxa r
    · exact ⟨W₀, subset_rfl, hW₀c, hW₀A, hW₀a, fun h' ↦
        .inl (not_infinite.mp fun h2 ↦ h ⟨h', h2⟩)⟩
  refine ⟨(A, V, W), fun i ↦ hA.trans (hA₀ i), hV.union hWc, fun i ↦ ?_, ?_, hWA, hWa,
    fun x hx ↦ hWW hx, hWF⟩
  · exact (union_subset hVA (hWA.trans hA.points_subset)).trans (hA₀ i).points_subset
  · refine hsel.imp id ?_
    rintro ⟨rfl, f, hf⟩
    refine ⟨f, fun x hx ↦ hf x ?_⟩
    rcases hx with (hx | hx | hx) | hx
    · exact .inl hx
    · exact hx.elim
    · exact .inr (hWA hx)
    · exact .inr hx

/-- Under the continuum hypothesis there are sets `Y ⊆ X` of sequences of letters such that Borel
matrices with chains of infinite traces on `X` have a selection, while the sets of points below a
letter in the columns, which form chains of traces on `Y`, have no finite selections of this
kind. -/
theorem exists_family (hCH : continuum.{0} = aleph 1) :
    ∃ Y X : Set (ℕ → ℕ × ℕ), Y ⊆ X ∧
      (∀ U : ℕ → ℕ → Set (ℕ → ℕ × ℕ), (∀ n m, MeasurableSet (U n m)) → ¬IsBroken U X →
        ∃ f : ℕ → ℕ, ∀ x ∈ X, ∀ᶠ n in atTop, x ∈ U n (f n)) ∧
      (∀ x ∈ Y, ∀ᶠ j in atTop, x j ∈ letters j) ∧
      (∀ x ∈ Y, ∀ y ∈ Y, (∀ n, ∀ᶠ j in atTop, col j = n → Below (x j) (y j)) ∨
        ∀ n, ∀ᶠ j in atTop, col j = n → Below (y j) (x j)) ∧
      (∃ x ∈ Y, ∀ y : ℕ → ℕ × ℕ, (∀ᶠ j in atTop, y j = x j) → y ∈ Y) ∧
      ∀ F : Set (ℕ × (ℕ × ℕ)), (∀ n, {p ∈ F | col p.1 = n}.Finite) →
        (∃ x ∈ Y, {p ∈ F | Below (x p.1) p.2}.Finite) ∨ ∃ y ∈ Y, ∃ z ∈ Y,
          {p ∈ F | Below (y p.1) p.2 ∧ ¬Below (z p.1) p.2}.Infinite ∧
            {p ∈ F | Below (z p.1) p.2 ∧ ¬Below (y p.1) p.2}.Infinite := by
  classical
  let ι := (ℕ → ℕ → {s : Set (ℕ → ℕ × ℕ) // MeasurableSet s}) × Set (ℕ × (ℕ × ℕ))
  have hι : #ι ≤ continuum := by
    have h1 : #{s : Set (ℕ → ℕ × ℕ) // MeasurableSet s} ≤ continuum := by
      obtain ⟨b, hb, h⟩ :=
        MeasurableSpace.CountablyGenerated.isCountablyGenerated (α := ℕ → ℕ × ℕ)
      rw [h]
      exact MeasurableSpace.cardinal_measurableSet_le_continuum
        (hb.le_aleph0.trans aleph0_le_continuum)
    have h2 {α : Type} (h : #α ≤ continuum) : #(ℕ → α) ≤ continuum := by
      rw [← power_def, mk_nat, ← continuum_power_aleph0]
      exact power_le_power_right h
    rw [mk_prod, lift_id, lift_id]
    refine mul_le_of_le aleph0_le_continuum (h2 (h2 h1)) ?_
    rw [mk_set, ← two_power_aleph0]
    exact power_le_power_left two_ne_zero mk_le_aleph0
  have : Nonempty ι := ⟨(fun _ _ ↦ ⟨∅, .empty⟩, ∅)⟩
  obtain ⟨task, htask⟩ := RichTrees.exists_enumeration hCH hι
  obtain ⟨s, hs⟩ := TowerRecursion.exists_transfinite
    (β := Coupling × Set (ℕ → ℕ × ℕ) × Set (ℕ → ℕ × ℕ)) (fun (a : OmegaOne) prev y ↦
      Stage (fun n m ↦ ((task a).1 n m).val) (task a).2 prev y) fun a prev hprev ↦ by
    have : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
    refine exists_stage (fun n m ↦ ((task a).1 n m).property) _ prev
      (fun b ↦ (hprev b).countable) ?_
    rcases isEmpty_or_nonempty (Iio a) with he | hne
    · exact ⟨default, fun b ↦ isEmptyElim b⟩
    obtain ⟨u, hu, hut⟩ := exists_seq_monotone_tendsto_atTop_atTop (Iio a)
    have hmono {b c : Iio a} (h : b ≤ c) : (prev c).1.Refines (prev b).1 := by
      rcases h.eq_or_lt with rfl | h
      · exact .refl _
      · exact (hprev c).refines ⟨b.val, h⟩
    obtain ⟨D, hD⟩ := Coupling.exists_lower (fun i ↦ (prev (u i)).1) fun i ↦
      hmono (hu (Nat.le_succ i))
    refine ⟨D, fun b ↦ ?_⟩
    obtain ⟨i, hi⟩ := (hut.eventually_ge_atTop b).exists
    exact (hD i).trans (hmono hi)
  have hmono {a b : OmegaOne} (h : a ≤ b) : (s b).1.Refines (s a).1 := by
    rcases h.eq_or_lt with rfl | h
    · exact .refl _
    · exact (hs b).refines ⟨a, h⟩
  have hO : Nonempty OmegaOne := ⟨(htask (Classical.arbitrary ι)).choose⟩
  have hcomp {x y} {a b : OmegaOne} (hx : x ∈ (s a).2.2) (hy : y ∈ (s b).2.2) (h : a ≤ b) (n : ℕ) :
      ∀ᶠ j in atTop, col j = n → Below (x j) (y j) := by
    filter_upwards [(hs a).agree x hx n, (hs b).agree y hy n, (hmono h).below] with j h1 h2 h3 hj
    rw [h1 hj, h2 hj]
    exact h3
  refine ⟨⋃ a, (s a).2.2, ⋃ a, (s a).2.1 ∪ (s a).2.2, iUnion_mono fun a ↦ subset_union_right,
    fun U hU hb ↦ ?_, fun x hx ↦ ?_, fun x hx y hy ↦ ?_, ?_, fun F hF ↦ ?_⟩
  · obtain ⟨a, ha⟩ := htask (fun n m ↦ ⟨U n m, hU n m⟩, ∅)
    have hsub : (⋃ b : Iio a, (s b).2.1 ∪ (s b).2.2) ⊆ ⋃ a, (s a).2.1 ∪ (s a).2.2 :=
      iUnion_subset fun b ↦ subset_iUnion (fun a ↦ (s a).2.1 ∪ (s a).2.2) b.val
    have h1 := (hs a).selection
    rw [ha] at h1
    rcases h1 with h1 | ⟨f, hf⟩
    · refine (hb ?_).elim
      have h2 : (⋃ b : Iio a, (s b).2.1 ∪ (s b).2.2) ∪ (s a).2.1 ⊆ ⋃ a, (s a).2.1 ∪ (s a).2.2 :=
        union_subset hsub (subset_union_left.trans
          (subset_iUnion (fun a ↦ (s a).2.1 ∪ (s a).2.2) a))
      obtain ⟨n, h | h⟩ := h1
      · obtain ⟨x, hx, h⟩ := h
        exact ⟨n, .inl ⟨x, h2 hx, h⟩⟩
      · obtain ⟨x, hx, y, hy, h⟩ := h
        exact ⟨n, .inr ⟨x, h2 hx, y, h2 hy, h⟩⟩
    · refine ⟨f, fun x hx ↦ hf x ?_⟩
      obtain ⟨b, hb⟩ := mem_iUnion.mp hx
      rcases lt_trichotomy b a with h | rfl | h
      · exact .inl (.inl (mem_iUnion.mpr ⟨⟨b, h⟩, hb⟩))
      · exact .inl (.inr hb)
      · exact .inr ((hs b).subset ⟨a, h⟩ hb)
  · obtain ⟨a, ha⟩ := mem_iUnion.mp hx
    exact Coupling.mem_letters_of_mem_points ((hs a).points ha)
  · obtain ⟨a, ha⟩ := mem_iUnion.mp hx
    obtain ⟨b, hb⟩ := mem_iUnion.mp hy
    exact (le_total a b).imp (hcomp ha hb) (hcomp hb ha)
  · refine ⟨(s hO.some).1.letter,
      mem_iUnion.mpr ⟨hO.some, (hs _).closed _ (.of_forall fun _ ↦ rfl)⟩,
      fun y hy ↦ mem_iUnion.mpr ⟨hO.some, (hs _).closed y hy⟩⟩
  · obtain ⟨a, ha⟩ := htask (fun _ _ ↦ ⟨∅, .empty⟩, F)
    have h1 := (hs a).crossing
    rw [ha] at h1
    refine (h1 hF).imp (fun h ↦ ⟨(s a).1.letter, mem_iUnion.mpr ⟨a, (hs a).closed _
      (.of_forall fun _ ↦ rfl)⟩, h⟩) ?_
    rintro ⟨y, hy, z, hz, h⟩
    exact ⟨y, mem_iUnion.mpr ⟨a, hy⟩, z, mem_iUnion.mpr ⟨a, hz⟩, h⟩

end TopologyByExample.OpenProblems.Resolved.RandomTowers
