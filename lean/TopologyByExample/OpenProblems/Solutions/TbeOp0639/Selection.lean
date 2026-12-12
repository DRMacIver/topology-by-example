/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0639.Space
public import TopologyByExample.OpenProblems.Solutions.TbeOp1454

/-!
# Closed selections on the space of a bounding scale

To approximate a fixed function on tuples of levels we allow the extra coordinate
`⊤` to denote the end of the well-order. Near that end a single approximation
may suffice. Otherwise we select a family of approximations whose intervals of
transition from small to large errors are strictly separated. The column limits
rule out accumulation along a cofinal set of indices.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology Order
open TopologyByExample.CardinalCharacteristics

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0639

open X TbeOp1454

local instance : T2Space (CpSpace X) :=
  inferInstanceAs (T2Space {f : X → ℝ // Continuous f})

/-- Absolute error with respect to a given function. -/
def err (z f : CpSpace X) (x : X) := |f.val x - z.val x|

theorem err_continuous (z f : CpSpace X) : Continuous (err z f) :=
  (f.property.sub z.property).abs

theorem eval_continuous (z : CpSpace X) (x : X) : Continuous (fun f => err z f x) :=
  ((continuous_cpEval x).sub continuous_const).abs

/-- Thin the indices so that each lies above the bounds attached to all earlier ones. -/
theorem separated_indices (a : Index) (b : Index → Index) :
    ∃ s : Index → Index, (∀ i, a < s i) ∧ (∀ i, i ≤ s i) ∧
      ∀ i j, i < j → b (s i) < s j := by
  have hex (i : Index) (p : Iio i → Index) :
      ∃ x, a < x ∧ i ≤ x ∧ ∀ j : Iio i, b (p j) < x := by
    obtain ⟨y, hy⟩ := bound (cardinal_initial_boundingIndex i) (b ∘ p)
    exact ⟨max (succ a) (max i y), (lt_succ a).trans_le (le_max_left _ _),
      (le_max_left _ _).trans (le_max_right _ _),
      fun j => (hy j).trans_le ((le_max_right _ _).trans (le_max_right _ _))⟩
  let s : Index → Index :=
    wellFounded_lt.fix fun i old => (hex i fun j => old j.val j.property).choose
  have h (i) : a < s i ∧ i ≤ s i ∧ ∀ j : Iio i, b (s j) < s i := by
    have he : s i = (hex i fun j => s j).choose := by
      unfold s
      rw [WellFounded.fix_eq]
    rw [he]
    exact (hex i _).choose_spec
  exact ⟨s, fun i => (h i).1, fun i => (h i).2.1, fun i j hij => (h j).2.2 ⟨i, hij⟩⟩

variable {z : CpSpace X} {r t : ℝ}

/-- If the error is large at late column limits, it cannot stay small on an ordinal tail. -/
theorem exists_large {g : CpSpace X} (hrt : r < t) (a : Index)
    (hh : ∀ᶠ n in atTop, t ≤ err z g (tip n)) :
    ∃ i, a < i ∧ r < err z g (level i) := by
  by_contra! hc
  obtain ⟨d, hrd, hdt⟩ := exists_between hrt
  have ho : IsOpen {x | err z g x < d} := isOpen_lt (err_continuous _ _) continuous_const
  have ht := tips_in_closure ho ((eventually_gt_atTop a).mono fun i hi => (hc i hi).trans_lt hrd)
  obtain ⟨n, hn, hn'⟩ := (ht.and hh).exists
  have hle : err z g (tip n) ≤ d := closure_minimal
    (fun {_} hx => le_of_lt hx) (isClosed_le (err_continuous _ _) continuous_const) hn
  exact hdt.not_ge (hn'.trans hle)

/-- Each separated family is closed. At a putative limit, find the first level after
`a` at which the error exceeds `r`. Testing there and just below leaves at most one choice. -/
theorem closed_range (hrt : r < t) {a : Index} {m : ℕ} {s b : Index → Index}
    (hs : ∀ i, a < s i) (hb : ∀ i j, i < j → b i < s j)
    (f : Index → CpSpace X)
    (hlo : ∀ i j, a < j → j ≤ s i → err z (f i) (level j) < r)
    (hhi : ∀ i j, b i < j → t ≤ err z (f i) (level j))
    (htip : ∀ i n, m ≤ n → t ≤ err z (f i) (tip n)) : IsClosed (range f) := by
  apply isClosed_of_closure_subset
  intro g hg
  have ht : ∀ᶠ n in atTop, t ≤ err z g (tip n) := by
    filter_upwards [eventually_ge_atTop m] with n hn
    refine closure_minimal ?_ (isClosed_le continuous_const (eval_continuous z (tip n))) hg
    rintro _ ⟨i, rfl⟩
    exact htip i n hn
  let S := {j | a < j ∧ r < err z g (level j)}
  have hS : S.Nonempty := exists_large hrt a ht
  let j := wellFounded_lt.min S hS
  obtain ⟨haj, hj⟩ := (show j ∈ S from wellFounded_lt.min_mem S hS)
  obtain ⟨l, hlj, hl⟩ := exists_Ioc_subset_of_mem_nhds
    ((isOpen_lt continuous_const ((err_continuous z g).comp level_continuous)).mem_nhds hj)
    ⟨a, haj⟩
  have hle (u) (hu : a < u) (huj : u < j) : err z g (level u) ≤ r :=
    not_lt.mp fun he => wellFounded_lt.not_lt_min S ⟨hu, he⟩ huj
  have hbound (u) (hu : a < u) (huj : u < j) : u ≤ l :=
    not_lt.mp fun h => (hle u hu huj).not_gt (hl ⟨h, huj.le⟩)
  have hj' : succ a < j := by
    apply lt_of_le_of_ne (succ_le_iff.mpr haj)
    rintro he
    have hlo' : err z g (level (succ a)) ≤ r := by
      refine closure_minimal ?_ (isClosed_le (eval_continuous z _) continuous_const) hg
      rintro _ ⟨i, rfl⟩
      exact (hlo i _ (lt_succ _) (succ_le_iff.mpr (hs i))).le
    exact hj.not_ge (he ▸ hlo')
  have hal := (lt_succ a).trans_le (hbound _ (lt_succ a) hj')
  let U := {u | r < err z u (level j)} ∩ {u | err z u (level l) < t}
  have ho : IsOpen U := (isOpen_lt continuous_const (eval_continuous z _)).inter
    (isOpen_lt (eval_continuous z _) continuous_const)
  have hu : g ∈ U := ⟨hj, (hle l hal hlj).trans_lt hrt⟩
  have hnear (i) (hi : f i ∈ U) : s i ≤ l ∧ l ≤ b i := by
    have hsj : s i < j := not_le.mp fun he => hi.1.not_ge (hlo i j haj he).le
    exact ⟨hbound _ (hs i) hsj, not_lt.mp fun h => hi.2.not_ge (hhi i _ h)⟩
  obtain ⟨_, hi, i, rfl⟩ := mem_closure_iff.1 hg U ho hu
  have hsub : range f ∩ U ⊆ {f i} := by
    rintro _ ⟨⟨k, rfl⟩, hk⟩
    rcases lt_trichotomy i k with h | rfl | h
    · exact ((hb _ _ h).not_ge ((hnear k hk).1.trans (hnear i hi).2)).elim
    · exact rfl
    exact ((hb _ _ h).not_ge ((hnear i hi).1.trans (hnear k hk).2)).elim
  have he : g ∈ ({f i} : Set (CpSpace X)) := closure_minimal hsub isClosed_singleton
    (ho.closure_inter ⟨hg, hu⟩)
  exact ⟨i, (mem_singleton_iff.mp he).symm⟩

/-- A closed choice covering arbitrary finite sets from a fixed part and a tail. -/
theorem closed_selection {P : Set (CpSpace X)} (hrt : r < t) {a : Index} {m : ℕ}
    (h : ∀ i : Index, ∃ f ∈ P,
      (∀ j, a < j → j ≤ i → err z f (level j) < r) ∧
      (∀ᶠ j in atTop, t ≤ err z f (level j)) ∧
      ∀ n, m ≤ n → t ≤ err z f (tip n)) :
    ∃ B ⊆ P, IsClosed B ∧
      ∀ i : Index, ∃ f ∈ B, ∀ j, a < j → j ≤ i → err z f (level j) < r := by
  choose f hf hlo hhi ht using h
  choose b hb using fun i => eventually_atTop.mp (hhi i)
  obtain ⟨s, hs, his, hsep⟩ := separated_indices a b
  refine ⟨range (f ∘ s), range_subset_iff.mpr (fun i => hf _), ?_, ?_⟩
  · exact closed_range hrt hs (b := b ∘ s) (m := m) hsep _ (fun i => hlo _)
      (fun i j h => hb _ j h.le) (fun i => ht _)
  exact fun i => ⟨f (s i), mem_range_self (f := f ∘ s) i,
    fun j haj hji => hlo _ _ haj (hji.trans (his i))⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0639
