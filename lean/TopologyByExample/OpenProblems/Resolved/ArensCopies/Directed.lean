/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.SparseTwin087
import all TopologyByExample.Theorems.SymmetrizableSize
import Mathlib.Tactic

/-!
# Directed families approaching a point of a symmetrizable space

Under CH a decreasing family indexed by Baire space under eventual
domination cannot approach a point while missing that point, unless
some member is empty. A counterexample would give a right-separated
sequence converging to the point along the first uncountable ordinal.
A cofinal subsequence has a common ball level for its separating opens
and is therefore closed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology TopologicalSpace Function Filter
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.ArensCopies

open Develop RearrangementNumber

variable {X : Type} [TopologicalSpace X]

private theorem uniform (n : OmegaOne → ℕ) :
    ∃ k, ∀ i, ∃ j > i, n j = k := by
  by_contra! h
  choose a ha using h
  refine not_countable_univ (α := OmegaOne)
    ((countable_iUnion fun k ↦ OmegaOne.countable_Iic (a k)).mono fun i _ ↦ ?_)
  exact mem_iUnion.mpr ⟨n i, mem_Iic.mpr (le_of_not_gt fun h ↦ ha (n i) i h rfl)⟩

omit [TopologicalSpace X] in
private theorem choose_points (ch : Cardinal.continuum.{0} = ℵ₁)
    (E : (ℕ → ℕ) → Set X) (he : ∀ b, (E b).Nonempty)
    (hm : ∀ b d, EventuallyLE b d → E d ⊆ E b) (g : X → ℕ → ℕ) :
    ∃ u : OmegaOne → X, (∀ i, ∃ b, u i ∈ E b) ∧ (∀ i j, i < j → u j ∈ E (g (u i))) ∧
      ∀ d, ∃ j, ∀ i > j, u i ∈ E d := by
  classical
  have hc : #(ℕ → ℕ) = #OmegaOne := by
    change #(ℕ → ℕ) = #(Ordinal.omega 1 : Ordinal.{0}).ToType
    rw [← Cardinal.power_def, Cardinal.mk_nat, Cardinal.aleph0_power_aleph0,
      ch, Cardinal.mk_toType, Ordinal.card_omega]
  obtain ⟨e⟩ := Cardinal.eq.mp hc.symm
  have step (a : OmegaOne) (old : ∀ i, i < a → X) :
      ∃ y, (∃ b, y ∈ E b) ∧ ∀ i (hi : i < a), y ∈ E (e i) ∧ y ∈ E (g (old i hi)) := by
    have : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
    let f (i : Iio a) := g (old i i.property)
    obtain ⟨b, hb⟩ := exists_eventually_bounds_of_countable
      (((OmegaOne.countable_Iio a).image e).union (countable_range f))
    obtain ⟨y, hy⟩ := he b
    refine ⟨y, ⟨b, hy⟩, fun i hi ↦ ⟨hm _ b (hb _ (.inl (mem_image_of_mem e hi))) hy, ?_⟩⟩
    exact hm _ b (hb _ (.inr (mem_range_self (f := f) ⟨i, hi⟩))) hy
  choose F hF using step
  let u : OmegaOne → X := wellFounded_lt.fix F
  have hu (a : OmegaOne) (i : OmegaOne) (hi : i < a) :
      u a ∈ E (e i) ∧ u a ∈ E (g (u i)) := by
    rw [show u a = F a (fun i _ ↦ u i) from WellFounded.fix_eq _ _ _]
    exact (hF a _).2 i hi
  refine ⟨u, fun a ↦ ?_, fun i j hij ↦ (hu j i hij).2, fun d ↦ ?_⟩
  · rw [show u a = F a (fun i _ ↦ u i) from WellFounded.fix_eq _ _ _]
    exact (hF a _).1
  obtain ⟨i, rfl⟩ := e.surjective d
  exact ⟨i, fun j hj ↦ (hu j i hj).1⟩

/-- An eventually decreasing family missing its limit point must vanish. -/
public theorem vanishing [T2Space X] [Symmetrizable X]
    (ch : Cardinal.continuum.{0} = ℵ₁) (x : X)
    (E : (ℕ → ℕ) → Set X) (hm : ∀ b d, EventuallyLE b d → E d ⊆ E b)
    (hx : ∀ b, x ∉ E b) (hn : ∀ U ∈ 𝓝 x, ∃ b, E b ⊆ U) :
    ∃ b, E b = ∅ := by
  classical
  by_contra! h
  obtain ⟨D, _, hs, ha, hd, ho⟩ := Symmetrizable.out (X := X)
  have sep (y : X) : ∃ (U : Set X) (n : ℕ) (g : ℕ → ℕ), IsOpen U ∧
      D n y ⊆ U ∧ (y ≠ x → Disjoint U (E g)) := by
    by_cases he : y = x
    · exact ⟨univ, 0, 0, isOpen_univ, subset_univ _, fun h ↦ (h he).elim⟩
    obtain ⟨U, V, hu, hv, hy, hx, hdis⟩ := t2_separation he
    obtain ⟨n, hd⟩ := (ho _).mp hu y hy
    obtain ⟨b, hb⟩ := hn V (hv.mem_nhds hx)
    exact ⟨U, n, b, hu, hd, fun _ ↦ hdis.mono_right hb⟩
  choose U n g hu hd' hg using sep
  obtain ⟨u, hw, he, ht⟩ := choose_points ch E h hm g
  obtain ⟨k, hk⟩ := uniform (n ∘ u)
  let A := {i | n (u i) = k}
  let f (i : A) := u i
  have hne (i : OmegaOne) : u i ≠ x := by
    obtain ⟨b, hb⟩ := hw i
    exact fun hi ↦ hx b (hi ▸ hb)
  have hclosed : IsClosed (range f) := by
    refine Develop.closed_range_of_uniform_balls hs ha hd ho k f
      (fun i ↦ U (u i)) (fun i ↦ hu _) (fun i ↦ ?_) ?_
    · rw [← i.property]
      exact hd' _
    intro i j hij hj
    exact Set.disjoint_left.mp (hg _ (hne i)) hj (he _ _ hij)
  have hm : x ∈ (range f)ᶜ := by
    rintro ⟨i, hi⟩
    exact hne i hi
  obtain ⟨b, hb⟩ := hn _ (hclosed.isOpen_compl.mem_nhds hm)
  obtain ⟨j, hj⟩ := ht b
  obtain ⟨i, hi, heq⟩ := hk j
  exact hb (hj i hi) (mem_range_self (f := f) ⟨i, heq⟩)

end TopologyByExample.OpenProblems.Resolved.ArensCopies
