/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Exception.Rows
import TopologyByExample.Forcing.Cardinals.FiniteSubsets
import TopologyByExample.Forcing.Model.ChoiceRecursion
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Countable sparse subsets escaping the exceptions

Choose a path outside the rows already represented. Each finite set of
previous choices lies inside one exception, which contains every row it
meets. Hence a further choice is possible at every step.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {G D f x : ZFSet.{u}}

private theorem finite_cover {s : Set ZFSet.{u}} (hf : s.Finite)
    (hs : ∀ x ∈ s, x ∈ branches V) : ∃ J ∈ exceptions V, ∀ x ∈ s, x ∈ J := by
  induction s, hf using Set.Finite.induction_on with
  | empty =>
    obtain ⟨J, hJ⟩ := exists_exception (V := V)
    exact ⟨J, hJ, fun _ hx ↦ hx.elim⟩
  | @insert p s _ _ ih =>
    obtain ⟨J, hJ, hp⟩ := mem_exception (hs p (Set.mem_insert p s))
    obtain ⟨K, hK, hu⟩ := ih fun x hx ↦ hs x (Set.mem_insert_of_mem p hx)
    obtain ⟨L, hL, h₁, h₂⟩ := exceptions_union hJ hK
    refine ⟨L, hL, ?_⟩
    rintro _ (rfl | hx)
    · exact h₁ hp
    exact h₂ (hu _ hx)

private def Fresh (V : Set ZFSet.{u}) [TransitiveModel V] (D x : ZFSet.{u}) : Prop :=
  x ∉ D ∧ ∀ p ∈ branches V, ∀ i ∈ ZFSet.omega, i ≠ ∅ →
    Segment p (aleph1In V) i x → ∀ y ∈ D, ¬Segment p (aleph1In V) i y

private theorem exists_fresh (hs : G ⊆ branches V) (hn : ∀ J ∈ exceptions V, ¬ G ⊆ J)
    (hd : D ⊆ G) (hf : {x | x ∈ D}.Finite) : ∃ x ∈ G, Fresh V D x := by
  obtain ⟨J, hJ, hu⟩ := finite_cover hf fun _ hx ↦ hs (hd hx)
  obtain ⟨x, hx, hne⟩ : ∃ x ∈ G, x ∉ J := by
    by_contra! h
    exact hn _ hJ fun _ hx ↦ h _ hx
  obtain ⟨Y, -, rfl⟩ := mem_exceptions.mp hJ
  exact ⟨x, hx, fun h ↦ hne (hu _ h), fun _ hp _ hi hi' hx' _ hy hy' ↦
    hne (Segment.same_exception hp hi hi' hy' hx' (hu _ hy))⟩

private theorem sparse_range (h : ZFSet.IsFunc ZFSet.omega G f)
    (hs : ∀ n ∈ ZFSet.omega, Fresh V (ran (restrict f n)) (apply f n)) :
    Sparse V (ran f) ∧ {x | x ∈ ran f}.Infinite := by
  have ha (m n) (hm : m ∈ ZFSet.omega) (hmn : m ∈ n) :
      apply f m ∈ ran (restrict f n) :=
    mem_ran.mpr ⟨m, pair_mem_restrict.mpr ⟨pair_apply_mem_of_isFunc h hm, hmn⟩⟩
  constructor
  · intro p hp i hi hn x hx y hy hx' hy'
    obtain ⟨m, hm⟩ := mem_ran.mp hx
    obtain ⟨n, hn'⟩ := mem_ran.mp hy
    have hm' := (ZFSet.pair_mem_prod.mp (h.1 hm)).1
    have hn'' := (ZFSet.pair_mem_prod.mp (h.1 hn')).1
    have he := apply_eq_of_mem (isFunction_of_isFunc h) hm
    have he' := apply_eq_of_mem (isFunction_of_isFunc h) hn'
    subst x y
    rcases (isOrdinal_omega.mem hm').mem_trichotomous (isOrdinal_omega.mem hn'')
      with hmn | rfl | hnm
    · exact ((hs n hn'').2 p hp i hi hn hy' _ (ha _ _ hm' hmn) hx').elim
    · rfl
    · exact ((hs m hm').2 p hp i hi hn hx' _ (ha _ _ hn'' hnm) hy').elim
  · have hne (m n : ℕ) (hlt : m < n) : apply f (zfNat m) ≠ apply f (zfNat n) :=
      fun e ↦ (hs _ (zfNat_mem_omega n)).1
        (e ▸ ha _ _ (zfNat_mem_omega m) (zfNat_mem_iff.mpr hlt))
    have hi : Function.Injective (fun n ↦ apply f (zfNat n)) := by
      intro m n he
      rcases lt_trichotomy m n with hlt | he' | hgt
      exacts [(hne m n hlt he).elim, he', (hne n m hgt he.symm).elim]
    refine (Set.infinite_range_of_injective hi).mono ?_
    rintro _ ⟨n, rfl⟩
    exact apply_mem_ran_of_isFunc h (zfNat_mem_omega n)

/-- A set escaping the exceptions has a countable sparse subset still escaping them. -/
theorem exists_sparse (hG : G ∈ V) (hs : G ⊆ branches V) (hn : ∀ J ∈ exceptions V, ¬ G ⊆ J) :
    ∃ D ∈ V, D ⊆ G ∧ IsCountableIn V D ∧ ¬ IsFiniteIn V D ∧ Sparse V D ∧
      ∀ J ∈ exceptions V, ¬ D ⊆ J := by
  have hb := branches_mem (V := V)
  have hw := omega_mem (M := V)
  have ho := aleph1In_mem (M := V)
  obtain ⟨x, hx, -⟩ := exists_fresh hs hn (ZFSet.empty_subset G)
    (isFiniteIn_empty (M := V)).finite
  obtain ⟨f, hf, hstep⟩ := exists_ord_seq_of_step hw isOrdinal_omega hG hx
    (Step := fun _ r y ↦ Fresh V (ran r) y) (by unfold Fresh Segment mark; zfdef)
    fun n hnm r hr hrf _ ↦ by
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hnm
      exact exists_fresh hs hn (ran_subset_of_isFunc hrf)
        (isFiniteIn_ran_of_finSeq hr hrf).finite
  obtain ⟨hfV, hfn⟩ := (mem_funsIn hw hG).mp hf
  obtain ⟨hsp, hinf⟩ := sparse_range hfn hstep
  exact ⟨ran f, ran_mem hfV, ran_subset_of_isFunc hfn, isCountableIn_ran_of_isFunc_omega hfV hfn,
    fun he ↦ hinf he.finite, hsp, fun _ hJ hd ↦ hinf (hsp.finite_of_exception hJ hd)⟩

end TopologyByExample.Forcing.Tracked
