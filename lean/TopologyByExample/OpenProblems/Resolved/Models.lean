/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SetClosingOff
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Topology.ContinuousMap.Basic
public import Mathlib.Topology.UrysohnsLemma

/-!
# Retractions given by closed sets of points and functions

Let `X` be a compact Hausdorff space. We consider sets `N` of points of `X` and continuous functions
on `X` which are closed under a countable-valued finitary operation: the points in `N` approximate
the values of finitely many functions in `N` at any point of `X`, and any two points in `N` are
separated by a function in `N`. If moreover the functions in `N` separate the closure of the set of
points in `N`, then there is a retraction of `X` onto this closure which preserves the values of the
functions in `N`. This replaces elementary submodels.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.Models

open ClosingOff

variable {X : Type} [TopologicalSpace X]

/-- The points in `N`. -/
def pts (N : Set (X ⊕ C(X, ℝ))) : Set X := {x | Sum.inl x ∈ N}

/-- The functions in `N`. -/
def fns (N : Set (X ⊕ C(X, ℝ))) : Set C(X, ℝ) := {g | Sum.inr g ∈ N}

/-- The functions in `N` separate the points of the closure of the set of points in `N`. -/
def Good (N : Set (X ⊕ C(X, ℝ))) : Prop :=
  ∀ x ∈ closure (pts N), ∀ y ∈ closure (pts N), (∀ g ∈ fns N, g x = g y) → x = y

theorem pts_mono {N N' : Set (X ⊕ C(X, ℝ))} (h : N ⊆ N') : pts N ⊆ pts N' := fun _ hx ↦ h hx

theorem fns_mono {N N' : Set (X ⊕ C(X, ℝ))} (h : N ⊆ N') : fns N ⊆ fns N' := fun _ hx ↦ h hx

theorem exists_countable_dense (E : Finset (X ⊕ C(X, ℝ))) : ∃ D : Set X, D.Countable ∧
    ∀ x, ∀ ε > 0, ∃ d ∈ D, ∀ g, Sum.inr g ∈ E → |g d - g x| < ε := by
  rcases isEmpty_or_nonempty X with hX | hX
  · exact ⟨∅, countable_empty, fun x ↦ hX.elim x⟩
  let f : X → (E → ℝ) := fun x s ↦ Sum.elim (fun _ ↦ 0) (fun g ↦ g x) s.val
  obtain ⟨c, hcs, hcc, hcd⟩ := (TopologicalSpace.IsSeparable.of_separableSpace
    (range f)).exists_countable_dense_subset
  choose! g hg using fun y (hy : y ∈ range f) ↦ hy
  refine ⟨g '' c, hcc.image g, fun x ε hε ↦ ?_⟩
  obtain ⟨y, hy, hxy⟩ := Metric.mem_closure_iff.1 (hcd (mem_range_self x)) ε hε
  refine ⟨g y, mem_image_of_mem g hy, fun t ht ↦ ?_⟩
  have h1 := (dist_pi_lt_iff hε).1 hxy ⟨_, ht⟩
  rw [← hg y (hcs hy), dist_comm, Real.dist_eq] at h1
  exact h1

/-- A continuous function which separates two different points. -/
noncomputable def sepFn (a b : X) : C(X, ℝ) :=
  open Classical in
  if h : ∃ g : C(X, ℝ), g a ≠ g b then h.choose else 0

theorem sepFn_ne [CompactSpace X] [T2Space X] {a b : X} (h : a ≠ b) :
    sepFn a b a ≠ sepFn a b b := by
  have hex : ∃ g : C(X, ℝ), g a ≠ g b := by
    obtain ⟨f, h0, h1, -⟩ := exists_continuous_zero_one_of_isClosed
      (isClosed_singleton (x := a)) (isClosed_singleton (x := b)) (by simpa using h)
    exact ⟨f, by simp [h0 rfl, h1 rfl]⟩
  rw [sepFn, dite_eq_left hex]
  exact hex.choose_spec

variable [CompactSpace X]

/-- The operation under which models are closed. -/
noncomputable def op (P : Finset (X ⊕ C(X, ℝ))) : Set (X ⊕ C(X, ℝ)) :=
  Sum.inl '' (exists_countable_dense P).choose ∪
    ⋃ p ∈ (P : Set (X ⊕ C(X, ℝ))) ×ˢ (P : Set (X ⊕ C(X, ℝ))),
      {s | ∃ a b, p = (Sum.inl a, Sum.inl b) ∧ s = Sum.inr (sepFn a b)}

omit [CompactSpace X] in
theorem countable_op (P : Finset (X ⊕ C(X, ℝ))) : (op P).Countable := by
  refine ((exists_countable_dense P).choose_spec.1.image _).union
    (Countable.biUnion (P.countable_toSet.prod P.countable_toSet) fun p _ ↦ ?_)
  refine Set.Subsingleton.countable ?_
  rintro _ ⟨a, b, rfl, rfl⟩ _ ⟨a', b', h, rfl⟩
  simp only [Prod.mk.injEq, Sum.inl.injEq] at h
  rw [h.1, h.2]

/-- Two different points of a closed set are separated by one of its functions. -/
theorem exists_fn_ne [T2Space X] {N : Set (X ⊕ C(X, ℝ))} (hN : Closed op N) {a b : X}
    (ha : a ∈ pts N) (hb : b ∈ pts N) (h : a ≠ b) : ∃ g ∈ fns N, g a ≠ g b := by
  classical
  refine ⟨sepFn a b, hN {Sum.inl a, Sum.inl b} ?_ (Or.inr ?_), sepFn_ne h⟩
  · simp only [Finset.coe_insert, Finset.coe_singleton, insert_subset_iff, singleton_subset_iff]
    exact ⟨ha, hb⟩
  · exact mem_iUnion₂.2 ⟨(Sum.inl a, Sum.inl b), by simp, a, b, rfl, rfl⟩

/-- The value of the retraction. -/
theorem exists_retract {N : Set (X ⊕ C(X, ℝ))} (hN : Closed op N) (x : X) :
    ∃ y ∈ closure (pts N), ∀ g ∈ fns N, g y = g x := by
  classical
  let C : fns N × ℕ → Set X := fun s ↦ {y | |s.1.val y - s.1.val x| ≤ 1 / ((s.2 : ℝ) + 1)}
  have hC (s) : IsClosed (C s) :=
    isClosed_le ((s.1.val.continuous.sub continuous_const).abs) continuous_const
  obtain ⟨y, hy, hyC⟩ := isClosed_closure.isCompact.inter_iInter_nonempty C hC
    (s := closure (pts N)) fun u ↦ by
      obtain ⟨K, hK⟩ := (u.image Prod.snd).bddAbove
      let E : Finset (X ⊕ C(X, ℝ)) := u.image fun s ↦ Sum.inr s.1.val
      obtain ⟨a, ha, h⟩ := (exists_countable_dense E).choose_spec.2 x (1 / ((K : ℝ) + 1))
        (by positivity)
      have hE : (E : Set (X ⊕ C(X, ℝ))) ⊆ N := by
        intro t ht
        obtain ⟨s, -, rfl⟩ := Finset.mem_image.1 ht
        exact s.1.property
      refine ⟨a, subset_closure (hN E hE (Or.inl (mem_image_of_mem _ ha))),
        mem_iInter₂.2 fun s hs ↦ ?_⟩
      refine (h _ (Finset.mem_image_of_mem _ hs)).le.trans ?_
      have : s.2 ≤ K := hK (Finset.mem_image_of_mem _ hs)
      exact Nat.one_div_le_one_div this
  refine ⟨y, hy, fun g hg ↦ ?_⟩
  have h (n : ℕ) : |g y - g x| ≤ 1 / ((n : ℝ) + 1) := mem_iInter.1 hyC (⟨g, hg⟩, n)
  have h0 := ge_of_tendsto' (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)) h
  exact sub_eq_zero.1 (abs_nonpos_iff.1 h0)

/-- A model: a closed set which separates the closure of its points. -/
structure IsModel (N : Set (X ⊕ C(X, ℝ))) : Prop where
  closed : Closed op N
  good : Good N

open Classical in
/-- The retraction onto the closure of the points of `N`; the identity if `N` is not closed. -/
noncomputable def ret (N : Set (X ⊕ C(X, ℝ))) (x : X) : X :=
  if h : Closed op N then (exists_retract h x).choose else x

variable {N N' : Set (X ⊕ C(X, ℝ))}

theorem ret_mem (hN : IsModel N) (x : X) : ret N x ∈ closure (pts N) := by
  rw [ret, dite_eq_left hN.closed]
  exact (exists_retract hN.closed x).choose_spec.1

theorem fn_ret (hN : IsModel N) {g : C(X, ℝ)} (hg : g ∈ fns N) (x : X) : g (ret N x) = g x := by
  rw [ret, dite_eq_left hN.closed]
  exact (exists_retract hN.closed x).choose_spec.2 g hg

/-- Characterization of the retraction. -/
theorem ret_eq (hN : IsModel N) {x y : X} (hy : y ∈ closure (pts N))
    (h : ∀ g ∈ fns N, g y = g x) : ret N x = y :=
  hN.good _ (ret_mem hN x) _ hy fun g hg ↦ by rw [fn_ret hN hg, h g hg]

theorem ret_of_mem (hN : IsModel N) {x : X} (hx : x ∈ closure (pts N)) : ret N x = x :=
  ret_eq hN hx fun _ _ ↦ rfl

theorem ret_ret_of_subset (hN : IsModel N) (hN' : IsModel N') (h : N ⊆ N') (x : X) :
    ret N (ret N' x) = ret N x :=
  ret_eq hN (ret_mem hN x) fun g hg ↦ by rw [fn_ret hN hg, fn_ret hN' (fns_mono h hg)]

theorem ret_ret_of_superset (hN : IsModel N) (hN' : IsModel N') (h : N ⊆ N') (x : X) :
    ret N' (ret N x) = ret N x :=
  ret_of_mem hN' (closure_mono (pts_mono h) (ret_mem hN x))

theorem continuous_ret (hN : IsModel N) : Continuous (ret N) := by
  let e : closure (pts N) → (fns N → ℝ) := fun y g ↦ g.val y
  have he : Continuous e := continuous_pi fun g ↦ g.val.continuous.comp continuous_subtypeVal
  have hinj : Function.Injective e := fun y z h ↦ Subtype.ext
    (hN.good _ y.property _ z.property fun g hg ↦ congrFun h ⟨g, hg⟩)
  have : CompactSpace (closure (pts N)) :=
    isCompact_iff_compactSpace.1 isClosed_closure.isCompact
  let r : X → closure (pts N) := fun x ↦ ⟨ret N x, ret_mem hN x⟩
  have hr : Continuous r := by
    rw [(he.isClosedEmbedding hinj).isInducing.continuous_iff]
    refine continuous_pi fun g ↦ ?_
    exact g.val.continuous.congr fun x ↦ (fn_ret hN g.property x).symm
  exact continuous_subtypeVal.comp hr

end TopologyByExample.OpenProblems.Resolved.Models

end
