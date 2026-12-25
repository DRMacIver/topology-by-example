/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.LinearAlgebra.LinearIndependent.Lemmas
public import Mathlib.SetTheory.Cardinal.Continuum
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.SetTheory.Cardinal.Finsupp
import Mathlib.SetTheory.Ordinal.Basic

/-!
# Independent choices from families of size continuum

Given at most continuum many families, each indexed injectively by a set of size continuum in
countably many vector spaces over a countable field, one can choose a member of every family so
that the chosen vectors are linearly independent. Vectors attached to some of the families can be
kept outside the span of the chosen ones at the same time.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Cardinal
open scoped Cardinal

namespace TopologyByExample.SharpGraphs

variable {F : Type} [Field F]

private theorem mk_span_le [Countable F] {M : Type} [AddCommGroup M] [Module F M] (s : Set M) :
    #(Submodule.span F s) ≤ max #s ℵ₀ := by
  classical
  have h1 : #(Submodule.span F s) ≤ #(s →₀ F) := by
    refine mk_le_of_surjective (f := fun c : s →₀ F ↦
      (⟨Finsupp.linearCombination F Subtype.val c,
        Finsupp.mem_span_iff_linearCombination _ _ _ |>.mpr ⟨c, rfl⟩⟩ : Submodule.span F s)) ?_
    rintro ⟨x, hx⟩
    obtain ⟨c, hc⟩ := (Finsupp.mem_span_iff_linearCombination _ _ _).mp hx
    exact ⟨c, Subtype.ext hc⟩
  have h2 : #(s →₀ F) ≤ #(Finset ((s × F) ⊕ ℕ)) := by
    refine mk_le_of_injective (f := fun c : s →₀ F ↦ c.graph.map Embedding.inl) fun a b h ↦ ?_
    exact Finsupp.graph_injective _ _ (Finset.map_injective _ h)
  refine h1.trans (h2.trans ?_)
  rw [mk_finset_of_infinite, mk_sum, lift_id, lift_id, mk_nat, mk_prod, lift_id, lift_id]
  refine add_le_of_le (le_max_right _ _) ?_ (le_max_right _ _)
  exact mul_le_of_le (le_max_right _ _) (le_max_left _ _) ((mk_le_aleph0).trans (le_max_right _ _))

/-- Vectors outside the span of an independent family and of their predecessors extend it to an
independent family. -/
theorem linearIndependent_sum_of_notMem {M A J : Type} [AddCommGroup M] [Module F M]
    [LinearOrder J] {a : A → M} (ha : LinearIndependent F a) (w : J → M)
    (h : ∀ j, w j ∉ Submodule.span F (range a ∪ w '' Iio j)) :
    LinearIndependent F (Sum.elim a w) := by
  classical
  let N := Submodule.span F (range a)
  have hq : LinearIndependent F (Submodule.Quotient.mk (p := N) ∘ w) := by
    rw [linearIndependent_iff']
    intro s g hg
    by_contra! hn
    obtain ⟨i, hi, hgi⟩ := hn
    let s' := s.filter fun i ↦ g i ≠ 0
    have hs' : s'.Nonempty := ⟨i, Finset.mem_filter.mpr ⟨hi, hgi⟩⟩
    let m := s'.max' hs'
    have hm := s'.max'_mem hs'
    have hm' := Finset.mem_filter.mp hm
    have hsum : ∑ i ∈ s', g i • (Submodule.Quotient.mk (p := N) ∘ w) i = 0 := by
      rw [← hg]
      refine Finset.sum_filter_of_ne fun i _ h ↦ ?_
      rintro h0
      exact h (by rw [h0, zero_smul])
    have hmem : ∑ i ∈ s', g i • w i ∈ N := by
      rw [← Submodule.Quotient.mk_eq_zero, ← hsum, ← Submodule.mkQ_apply, map_sum]
      exact Finset.sum_congr rfl fun i _ ↦ by simp
    apply h m
    rw [Submodule.span_union]
    rw [← Finset.add_sum_erase _ _ hm] at hmem
    have hrest : ∑ i ∈ s'.erase m, g i • w i ∈ Submodule.span F (w '' Iio m) :=
      Submodule.sum_mem _ fun i hi ↦ Submodule.smul_mem _ _ (Submodule.subset_span
        ⟨i, lt_of_le_of_ne (Finset.le_max' _ _ (Finset.mem_of_mem_erase hi))
          (Finset.ne_of_mem_erase hi), rfl⟩)
    have : g m • w m ∈ N ⊔ Submodule.span F (w '' Iio m) := by
      have := Submodule.sub_mem _ (Submodule.mem_sup_left (T := Submodule.span F (w '' Iio m))
        hmem) (Submodule.mem_sup_right (S := N) hrest)
      rwa [add_sub_cancel_right] at this
    exact (Submodule.smul_mem_iff _ hm'.2).mp this
  exact LinearIndependent.sumElim_of_quotient (M' := N) (linearIndependent_span ha) w hq

/-- Simultaneous independent choice. Every request is a family indexed by a set of size
continuum, injective in each coordinate. The chosen vectors extend the prescribed independent
seeds to an independent family, and the additional vector `y` of a request which concerns the
coordinate `k` stays outside the span of the seeds and of all chosen vectors. -/
theorem exists_independent_choice [Countable F] {K T Rq : Type} [Countable K] {V : K → Type}
    [∀ k, AddCommGroup (V k)] [∀ k, Module F (V k)] {A : K → Type} [∀ k, Countable (A k)]
    (hT : #T = 𝔠) (hR : #Rq ≤ 𝔠) (a : ∀ k, A k → V k) (ha : ∀ k, LinearIndependent F (a k))
    (φ : Rq → ∀ k, T → V k) (hφ : ∀ r k, Injective (φ r k)) (κ : Rq → Option K)
    (y : Rq → ∀ k, T → V k)
    (hy : ∀ r k, κ r = some k → ∀ t : F, Injective fun z ↦ y r k z - t • φ r k z) :
    ∃ (J : Type) (r : J → Rq) (z : J → T), Surjective r ∧
      (∀ k, LinearIndependent F (Sum.elim (a k) fun j ↦ φ (r j) k (z j))) ∧
      ∀ j k, κ (r j) = some k → y (r j) k (z j) ∉
        Submodule.span F (range (a k) ∪ range fun i ↦ φ (r i) k (z i)) := by
  classical
  rcases isEmpty_or_nonempty Rq with hem | hne
  · exact ⟨Rq, id, fun r ↦ (hem.false r).elim, surjective_id,
      fun k ↦ by
        have := (ha k)
        have e : (Sum.elim (a k) fun j : Rq ↦ φ j k ((fun r ↦ (hem.false r).elim : Rq → T) j)) =
            a k ∘ Equiv.sumEmpty (A k) Rq := by
          ext (i | i)
          · rfl
          · exact (hem.false i).elim
        exact e ▸ this.comp _ (Equiv.injective _), fun r ↦ (hem.false r).elim⟩
  let J := Rq × T
  have hJ : #J = 𝔠 := by
    rw [mk_prod, lift_id, lift_id, hT]
    exact mul_eq_right aleph0_le_continuum hR (mk_ne_zero Rq)
  obtain ⟨ord, wf, ho⟩ := Cardinal.exists_ord_eq_type_lt J
  have hJ (i : J) : #(Iio i) < 𝔠 := (mk_Iio_lt i ho).trans_eq hJ
  let r : J → Rq := Prod.fst
  -- the vectors produced before stage `i`
  let S (i : J) (z : ∀ j, j < i → T) (k : K) : Set (V k) :=
    range (a k) ∪ ((range fun j : Iio i ↦ φ (r j) k (z j.val j.property)) ∪
      range fun j : Iio i ↦ y (r j) k (z j.val j.property))
  have step (i : J) (z : ∀ j, j < i → T) : ∃ t : T, ∀ k,
      φ (r i) k t ∉ Submodule.span F (S i z k) ∧ (κ (r i) = some k → ∀ c : F,
        y (r i) k t - c • φ (r i) k t ∉ Submodule.span F (S i z k)) := by
    by_contra! hn
    have hS (k) : #(Submodule.span F (S i z k)) < 𝔠 := by
      refine (mk_span_le _).trans_lt (max_lt ?_ aleph0_lt_continuum)
      refine (mk_union_le _ _).trans_lt (add_lt_of_lt aleph0_le_continuum
        (((countable_range _).le_aleph0).trans_lt aleph0_lt_continuum)
        ((mk_union_le _ _).trans_lt (add_lt_of_lt aleph0_le_continuum ?_ ?_)))
      · exact mk_range_le.trans_lt (hJ i)
      · exact mk_range_le.trans_lt (hJ i)
    let B (q : K ⊕ K × F) : Set T := match q with
      | .inl k => φ (r i) k ⁻¹' Submodule.span F (S i z k)
      | .inr (k, c) => if κ (r i) = some k then
          (fun t ↦ y (r i) k t - c • φ (r i) k t) ⁻¹' Submodule.span F (S i z k) else ∅
    have hB (q) : #(B q) < 𝔠 := by
      match q with
      | .inl k => exact (mk_preimage_of_injective _ _ (hφ _ _)).trans_lt (hS k)
      | .inr (k, c) =>
        change #(if κ (r i) = some k then _ else ∅ : Set T) < 𝔠
        split_ifs with h
        · exact (mk_preimage_of_injective _ _ (hy _ _ h c)).trans_lt (hS k)
        · simpa using (aleph0_pos.trans aleph0_lt_continuum)
    have hcover : (univ : Set T) ⊆ ⋃ q, B q := by
      intro t _
      obtain ⟨k, hk⟩ := hn t
      by_cases h : φ (r i) k t ∈ Submodule.span F (S i z k)
      · exact mem_iUnion.mpr ⟨.inl k, h⟩
      obtain ⟨h1, c, h2⟩ := hk h
      refine mem_iUnion.mpr ⟨.inr (k, c), ?_⟩
      change t ∈ (if κ (r i) = some k then _ else ∅ : Set T)
      rw [ite_eq_left h1]
      exact h2
    have : #(⋃ q, B q) < 𝔠 := by
      refine mk_iUnion_le_sum_mk.trans_lt ((sum_lt_prod _ (fun _ ↦ 𝔠) hB).trans_le ?_)
      rw [prod_const, lift_id, lift_id]
      exact (power_le_power_left continuum_ne_zero mk_le_aleph0).trans_eq
        continuum_power_aleph0
    exact this.not_ge (hT.ge.trans (mk_univ.ge.trans (mk_le_mk_of_subset hcover)))
  let z : J → T := wf.fix fun i z ↦ (step i z).choose
  have hz (i : J) := (step i fun j _ ↦ z j).choose_spec
  have hzeq (i : J) : z i = (step i fun j _ ↦ z j).choose := wf.fix_eq _ i
  simp_rw [← hzeq] at hz
  refine ⟨J, r, z, fun q ↦ ⟨(q, (mk_ne_zero_iff.mp (hT ▸ continuum_ne_zero)).some), rfl⟩, ?_⟩
  -- all vectors that concern the coordinate `k`, in the order of their choice
  let Q (k : K) := {p : J ×ₗ Bool // (ofLex p).2 = true → κ (r (ofLex p).1) = some k}
  let w (k : K) (p : Q k) : V k :=
    if (ofLex p.val).2 then y (r (ofLex p.val).1) k (z (ofLex p.val).1)
    else φ (r (ofLex p.val).1) k (z (ofLex p.val).1)
  have hw (k : K) : LinearIndependent F (Sum.elim (a k) (w k)) := by
    refine linearIndependent_sum_of_notMem (ha k) _ ?_
    rintro ⟨p, hp⟩
    obtain ⟨⟨i, b⟩, rfl⟩ := toLex.surjective p
    have prev (q : Q k) (hq : (ofLex q.val).1 < i) : w k q ∈ S i (fun j _ ↦ z j) k := by
      unfold w
      split_ifs
      · exact .inr (.inr ⟨⟨_, hq⟩, rfl⟩)
      · exact .inr (.inl ⟨⟨_, hq⟩, rfl⟩)
    cases b with
    | false =>
      refine fun h ↦ (hz i k).1 (Submodule.span_mono ?_ h)
      rintro v (hv | ⟨⟨q, hq'⟩, hq, rfl⟩)
      · exact .inl hv
      refine prev _ ?_
      rcases Prod.Lex.lt_iff.mp hq with h | ⟨-, h⟩
      · exact h
      · exact (not_lt_bot (α := Bool) h).elim
    | true =>
      intro h
      have h' : y (r i) k (z i) ∈
          Submodule.span F (insert (φ (r i) k (z i)) (S i (fun j _ ↦ z j) k)) := by
        refine Submodule.span_mono ?_ h
        rintro v (hv | ⟨⟨q, hq'⟩, hq, rfl⟩)
        · exact .inr (.inl hv)
        rcases Prod.Lex.lt_iff.mp hq with h | ⟨h, h2⟩
        · exact .inr (prev _ h)
        · left
          have h2' : (ofLex q).2 = false := (Bool.lt_iff.mp h2).1
          have h3 : (ofLex q).1 = i := h
          unfold w
          rw [ite_eq_right (by simp [h2'])]
          simp only [h3]
      obtain ⟨c, v, hv, he⟩ := Submodule.mem_span_insert.mp h'
      refine (hz i k).2 (hp rfl) c ?_
      rw [he, add_sub_cancel_left]
      exact hv
  let e (k : K) : A k ⊕ J → A k ⊕ Q k := Sum.map id fun j ↦ ⟨toLex (j, false), by simp⟩
  have he (k) : Injective (e k) := Injective.sumMap injective_id fun i j h ↦
    congrArg (fun q : Q k ↦ (ofLex q.val).1) h
  have hwe (k) : Sum.elim (a k) (w k) ∘ e k = Sum.elim (a k) fun j ↦ φ (r j) k (z j) := by
    ext (i | i) <;> simp [e, w]
  refine ⟨fun k ↦ hwe k ▸ (hw k).comp _ (he k), fun j k hj h ↦ ?_⟩
  let p : Q k := ⟨toLex (j, true), fun _ ↦ hj⟩
  have hp : Sum.elim (a k) (w k) (.inr p) = y (r j) k (z j) := by simp [w, p]
  refine (hw k).notMem_span_image (s := range (e k)) (x := .inr p) ?_ ?_
  · rintro ⟨i | i, hi⟩
    · exact Sum.inl_ne_inr hi
    · exact Bool.false_ne_true (congrArg (fun q : Q k ↦ (ofLex q.val).2) (Sum.inr_injective hi))
  · rw [hp, ← range_comp, hwe, Sum.elim_range]
    exact h

end TopologyByExample.SharpGraphs
