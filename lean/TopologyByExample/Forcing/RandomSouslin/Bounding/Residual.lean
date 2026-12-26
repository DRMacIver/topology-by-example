/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomSouslin.Bounding.Types
import TopologyByExample.Forcing.Constructible.Axioms
import TopologyByExample.Forcing.Internal.HTheta
import TopologyByExample.Forcing.Layer028
import TopologyByExample.Forcing.RandomSouslin.Unbounded

/-!
# Homogeneous residual measures

Let a condition `p₀` of a ccc poset represented by sets of positive measure force a relation on
`ω₁` to be a transitive Souslin relation. Let `b ξ` be points above the countable ordinal `γ` and
`L ξ` regular sets below `p₀`, for `ξ` in an unbounded set. For each positive error there is an
unbounded set of `ξ` for which the measure of the part of `L ξ` where no member of `A` is related
to `b ξ` is almost independent of `ξ`, uniformly for all finite subsets `A` of `γ`.

For a finite set `I` of points and unboundedly many `ξ`, up to a small error `b ξ` has the same
predecessors below `γ` as some member of `I`. This divides `L ξ` into finitely many parts, one for
each `i` in `I`, on which `b ξ` may be replaced by `i`. The homogeneity of families of events
applies to each part.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.Forcing

open TransitiveModel MeasureTheory CanjarIteration

/-- The measure of a set is the sum of the measures of its parts in the first of finitely many
sets, and of the part outside them. -/
private theorem measure_eq_sum_first {X : Type*} [MeasurableSpace X] (μ : Measure X)
    [IsProbabilityMeasure μ] (I : Finset ZFSet.{u}) (hI : ∀ i ∈ I, i.IsOrdinal)
    [DecidablePred fun p : ZFSet.{u} × ZFSet.{u} ↦ p.1 ∈ p.2]
    (T : ZFSet.{u} → Set X) (hT : ∀ i ∈ I, MeasurableSet (T i)) {E : Set X} (hE : MeasurableSet E) :
    μ.real E = ∑ i ∈ I, μ.real ((E ∩ T i) \ ⋃ j ∈ I.filter fun j ↦ (j, i).1 ∈ (j, i).2, T j) +
      μ.real (E \ ⋃ i ∈ I, T i) := by
  let D (i : ZFSet.{u}) := (E ∩ T i) \ ⋃ j ∈ I.filter fun j ↦ (j, i).1 ∈ (j, i).2, T j
  have hD (i : ZFSet.{u}) (hi : i ∈ I) : MeasurableSet (D i) :=
    (hE.inter (hT i hi)).diff (Finset.measurableSet_biUnion _ fun j hj ↦
      hT j (Finset.mem_filter.mp hj).1)
  have hdisj : Set.PairwiseDisjoint (I : Set ZFSet.{u}) D := by
    intro i hi j hj hne
    refine Set.disjoint_left.mpr fun x hx hy ↦ ?_
    rcases (hI i hi).mem_trichotomous (hI j hj) with h | h | h
    · exact hy.2 (Set.mem_iUnion₂.mpr ⟨i, Finset.mem_filter.mpr ⟨hi, h⟩, hx.1.2⟩)
    · exact hne h
    · exact hx.2 (Set.mem_iUnion₂.mpr ⟨j, Finset.mem_filter.mpr ⟨hj, h⟩, hy.1.2⟩)
  have hU : (⋃ i ∈ I, D i) = E ∩ ⋃ i ∈ I, T i := by
    ext x
    constructor
    · intro hx
      obtain ⟨i, hi, hx⟩ := Set.mem_iUnion₂.mp hx
      exact ⟨hx.1.1, Set.mem_iUnion₂.mpr ⟨i, hi, hx.1.2⟩⟩
    · rintro ⟨hxE, hx⟩
      obtain ⟨i, hi, hxi⟩ := Set.mem_iUnion₂.mp hx
      obtain ⟨j, ⟨hj, hxj⟩, hmin⟩ := ZFSet.mem_wf.has_min {i | i ∈ I ∧ x ∈ T i} ⟨i, hi, hxi⟩
      refine Set.mem_iUnion₂.mpr ⟨j, hj, ⟨hxE, hxj⟩, fun h ↦ ?_⟩
      obtain ⟨k, hk, hxk⟩ := Set.mem_iUnion₂.mp h
      obtain ⟨hk, hkj⟩ := Finset.mem_filter.mp hk
      exact hmin k ⟨hk, hxk⟩ hkj
  have hTU : MeasurableSet (⋃ i ∈ I, T i) := Finset.measurableSet_biUnion _ hT
  rw [← measureReal_inter_add_sdiff (μ := μ) (s := E) hTU, ← hU,
    measureReal_biUnion_finset hdisj hD]

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} (m : MeasureRep.{u, v} M.carrier P)
  {p₀ E γ : ZFSet.{u}}
include m

/-- Where two points have the same predecessors below `γ`, they are related to the same smaller
points. -/
private theorem same_inter (hr : ∀ z, IsRegularSet P fun p ↦ ZFSet.pair p z ∈ E)
    (hE : E ∈ M.carrier) (hγ : γ ∈ M.carrier) {i b a : ZFSet.{u}} (hi : i ∈ M.carrier)
    (hb : b ∈ M.carrier) (ha : a ∈ γ) :
    (m.event (Same P E γ i b) ∩ m.event (Rel E a i) : Set m.X) =ᵐ[m.μ]
      (m.event (Same P E γ i b) ∩ m.event (Rel E a b) : Set m.X) := by
  have h := isRegularSet_same hE hr hγ hi hb
  refine (m.event_and h (hr _)).symm.trans (.trans (.of_eq ?_) (m.event_and h (hr _)))
  refine congrArg m.event (funext fun p ↦ propext (and_congr_right fun hp ↦ ?_))
  exact hp.2 p hp.1 (.refl hp.1) a ha

/-- For unboundedly many `ξ`, finitely many points have the possible predecessors of `b ξ`, up to a
small error. -/
private theorem exists_finite_types (h₀ : IsForcedTransitive M P p₀ E) (hP : HasCCC M.carrier P)
    {L : ZFSet.{u} → ZFSet.{u} → Prop} (hL : Definable2 M.carrier L)
    (hLr : ∀ ξ ∈ M.carrier, IsRegularSet P (L ξ))
    (hL₀ : ∀ ξ ∈ M.carrier, m.μ.real (m.event (L ξ) \ m.c p₀) = 0) {h J : ZFSet.{u}}
    (hh : h ∈ M.carrier) (hJ : J ∈ M.carrier) (hJs : J ⊆ aleph1In M.carrier)
    (hJu : IsCofinalAleph1In M.carrier J) (hγ : γ ∈ aleph1In M.carrier)
    (hhW : ∀ ξ ∈ J, apply h ξ ∈ aleph1In M.carrier) (hhγ : ∀ ξ ∈ J, γ ∈ apply h ξ)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ I : Finset ZFSet.{u}, (∀ i ∈ I, i ∈ aleph1In M.carrier) ∧ ∃ K ∈ M.carrier, K ⊆ J ∧
      IsCofinalAleph1In M.carrier K ∧ ∀ ξ ∈ K,
        m.μ.real (m.event (L ξ) \ ⋃ i ∈ I, m.event (Same P E γ i (apply h ξ))) ≤ ε := by
  classical
  have hγM := M.model.trans aleph1In_mem hγ
  have hE := h₀.mem
  obtain ⟨I, hI, hIc, hIs, hcov⟩ := h₀.exists_types hP hγ
  have hfI := finSeqs_mem_of_mem hI
  have hfIc : IsCountableIn M.carrier (finSeqs I) :=
    hasInjectionIn_trans hfI (finSeqs_mem_of_mem omega_mem) omega_mem
      (hasInjectionIn_finSeqs_map hI omega_mem hIc) isCountableIn_finSeqs_omega
  obtain ⟨n, hn⟩ := exists_nat_gt (1 / ε)
  have hn0 : (0 : ℝ) < n := (by positivity : 0 < 1 / ε).trans hn
  let F (ξ i : ZFSet.{u}) := Same P E γ i (apply h ξ)
  have hFd (ξ : ZFSet.{u}) (hξ : ξ ∈ M.carrier) : Definable2 M.carrier (F ξ) :=
    definable_same hE hγM (.var 0) (DefTerm.apply (.const hh) (.const hξ)) (.var 1)
  have hFr (ξ : ZFSet.{u}) (hξ : ξ ∈ M.carrier) (i : ZFSet.{u}) (hi : i ∈ M.carrier) :
      IsRegularSet P (F ξ i) := isRegularSet_same hE h₀.regular hγM hi (apply_mem hh hξ)
  let T (ξ t p : ZFSet.{u}) := L ξ p ∧ ∀ i ∈ ran t, Perp P (F ξ i) p
  have hT (ξ : ZFSet.{u}) (hξ : ξ ∈ M.carrier) (t : ZFSet.{u}) (ht : t ∈ finSeqs I) :
      m.prob (T ξ t) = m.μ.real (m.event (L ξ) \
        ⋃ i ∈ (finite_ran_of_mem_finSeqs ht).toFinset, m.event (F ξ i)) := by
    have h := (m.event_avoid (hLr ξ hξ) (finite_ran_of_mem_finSeqs ht).toFinset
      (F := F ξ) fun i hi ↦ hFr ξ hξ i (trans (ran_mem (trans hfI ht)) (by simpa using hi))).2
    rw [← measureReal_congr h, MeasureRep.prob]
    simp [T]
  have hd : Definable2 M.carrier (fun ξ t ↦ m.bin n (T ξ t) ≤ 1) := by
    refine m.definable_bins (ι := Unit) n (fun _ ρ ↦ T (ρ 0) (ρ 1)) (fun _ ρ hρ ↦
      (hLr _ (hρ 0)).avoid (hFd _ (hρ 0)) (hFr _ (hρ 0)) (hρ 1)) (fun _ ↦ DefinablePred.and
        (hL.app (.var 1) (.var 0)) (DefinablePred.ball' (P := fun i ρ ↦
          Perp P (F (ρ 1) i) (ρ 0)) (DefTerm.ran (.var 2)) ?_)) fun v ↦ v () ≤ 1
    have h1 : Definable3 M.carrier (fun ξ i p ↦ Perp P (F ξ i) p) :=
      ((definable_perp (P := P) (S := fun ρ p ↦ F (ρ 0) (ρ 1) p) (definable_same hE hγM (.var 2)
        (DefTerm.apply (.const hh) (.var 1)) (.var 0))).reindex
          (fun | 0 => 2 | 1 => 0 | _ => 1)).of_iff fun _ _ ↦ Iff.rfl
    exact h1.app (.var 2) (.var 0) (.var 1)
  obtain ⟨t, ht, hu⟩ := hJu.exists_fibre hJ hJs hfI hfIc hd fun ξ hξ ↦ by
    have hξM := M.model.trans hJ hξ
    have hp₀M := M.model.trans P.P_mem h₀.mem_P
    have hc : Definable2 M.carrier P.Compat := (P.delta0_compat 0 1).toDefinable
    let D (p : ZFSet.{u}) := (∃ i ∈ I, F ξ i p) ∨ ¬ P.Compat p p₀
    have hD : Definable1 M.carrier D :=
      DefinablePred.or (DefinablePred.bex' (P := fun i ρ ↦ F ξ i (ρ 0)) (.const hI)
        ((hFd ξ hξM).app (.var 0) (.var 1))) (hc.app (.var 0) (.const hp₀M)).not
    obtain ⟨Q, hQ, -, hQε⟩ := m.exhaust_dense hD (fun p hp ↦ by
      by_cases hpc : P.Compat p p₀
      · obtain ⟨r, -, hrp, hr₀⟩ := hpc
        obtain ⟨i, hi, q, hq, hs⟩ := hcov _ (hhW ξ hξ) (hhγ ξ hξ) r hr₀
        exact ⟨q, hq.trans hrp, .inl ⟨i, hi, hs⟩⟩
      · exact ⟨p, .refl hp, .inr hpc⟩) (one_div_pos.mpr hn0)
    have hex (q : ZFSet.{u}) : ∃ i, (∃ i ∈ I, F ξ i q) → i ∈ I ∧ F ξ i q := by
      by_cases h : ∃ i ∈ I, F ξ i q
      · obtain ⟨i, hi⟩ := h
        exact ⟨i, fun _ ↦ hi⟩
      · exact ⟨∅, fun h' ↦ (h h').elim⟩
    choose f hf using hex
    obtain ⟨t, ht, htr⟩ := exists_finSeq_ran (A := I) ((Q.filter fun q ↦ ∃ i ∈ I, F ξ i q).image f)
      fun i hi ↦ by
        obtain ⟨q, hq, rfl⟩ := Finset.mem_image.mp hi
        exact (hf q (Finset.mem_filter.mp hq).2).1
    refine ⟨t, ht, Nat.ceil_le.mpr ?_⟩
    rw [hT ξ hξM t ht]
    have h1 : m.μ.real (m.event (L ξ) \
        ⋃ i ∈ (finite_ran_of_mem_finSeqs ht).toFinset, m.event (F ξ i)) ≤ 1 / n := by
      have hn : m.μ.real (⋃ q ∈ Q.filter fun q ↦ ¬ P.Compat q p₀, m.c q ∩ m.c p₀) = 0 := by
        refine le_antisymm ((measureReal_biUnion_finset_le _ _).trans
          (Finset.sum_nonpos fun q hq ↦ ?_)) measureReal_nonneg
        obtain ⟨hq, hqc⟩ := Finset.mem_filter.mp hq
        exact (m.null_of_not_compat (hQ q hq).1 h₀.mem_P hqc).le
      refine (measureReal_mono (s₂ := (⋃ q ∈ Q, m.c q)ᶜ ∪ ((m.event (L ξ) \ m.c p₀) ∪
        ⋃ q ∈ Q.filter fun q ↦ ¬ P.Compat q p₀, m.c q ∩ m.c p₀)) (fun x hx ↦ ?_)
          (measure_ne_top _ _)).trans ((measureReal_union_le _ _).trans
            ((add_le_add hQε.le (measureReal_union_le _ _)).trans (by
              rw [hL₀ ξ hξM, hn, add_zero, add_zero])))
      by_cases hxQ : x ∈ ⋃ q ∈ Q, m.c q
      · obtain ⟨q, hq, hxq⟩ := Set.mem_iUnion₂.mp hxQ
        by_cases hx₀ : x ∈ m.c p₀
        · refine .inr (.inr (Set.mem_iUnion₂.mpr ⟨q, Finset.mem_filter.mpr ⟨hq, ?_⟩, hxq, hx₀⟩))
          refine (hQ q hq).2.resolve_left fun h ↦ hx.2 (Set.mem_iUnion₂.mpr ⟨f q, ?_, ?_⟩)
          · simpa [htr] using ⟨q, ⟨hq, h⟩, rfl⟩
          · exact m.subset_event (hQ q hq).1 (hf q h).2 hxq
        · exact .inr (.inl ⟨hx.1, hx₀⟩)
      · exact .inl hxQ
    calc _ ≤ (n : ℝ) * (1 / n) := by gcongr
      _ = _ := by rw [mul_one_div_cancel hn0.ne', Nat.cast_one]
  have htM := trans hfI ht
  refine ⟨(finite_ran_of_mem_finSeqs ht).toFinset, fun i hi ↦ ?_, _,
    sep_mem' hJ (hd.app (.var 0) (.const htM)), ZFSet.sep_subset, hu, fun ξ hξ ↦ ?_⟩
  · obtain ⟨_, -, hf⟩ := mem_finSeqs.mp ht
    obtain ⟨k, hk⟩ := mem_ran.mp (show i ∈ ran t by simpa using hi)
    exact hIs (ZFSet.pair_mem_prod.mp (hf.1 hk)).2
  · obtain ⟨hξ, h1⟩ := ZFSet.mem_sep.mp hξ
    have h2 := Nat.ceil_le.mp h1
    rw [hT ξ (M.model.trans hJ hξ) t ht, Nat.cast_one] at h2
    have h3 : 1 < n * ε := by rwa [div_lt_iff₀ hε] at hn
    exact le_of_mul_le_mul_left (h2.trans h3.le) hn0

/-- The measure of the part of `L ξ` where no member of `A` is related to `b ξ` is almost
independent of `ξ` in some unbounded set, for all finite sets `A` of ordinals below `γ`. -/
theorem IsForcedTransitive.exists_homogeneous_residual (h₀ : IsForcedTransitive M P p₀ E)
    (hP : HasCCC M.carrier P) {L : ZFSet.{u} → ZFSet.{u} → Prop} (hL : Definable2 M.carrier L)
    (hLr : ∀ ξ ∈ M.carrier, IsRegularSet P (L ξ))
    (hL₀ : ∀ ξ ∈ M.carrier, m.μ.real (m.event (L ξ) \ m.c p₀) = 0) {h J : ZFSet.{u}}
    (hh : h ∈ M.carrier) (hJ : J ∈ M.carrier) (hJs : J ⊆ aleph1In M.carrier)
    (hJu : IsCofinalAleph1In M.carrier J) (hγ : γ ∈ aleph1In M.carrier)
    (hhW : ∀ ξ ∈ J, apply h ξ ∈ aleph1In M.carrier) (hhγ : ∀ ξ ∈ J, γ ∈ apply h ξ)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ K ∈ M.carrier, K ⊆ J ∧ IsCofinalAleph1In M.carrier K ∧ ∀ ξ ∈ K, ∀ η ∈ K,
      ∀ A : Finset ZFSet.{u}, (∀ a ∈ A, a ∈ γ) →
        |m.μ.real (m.event (L ξ) \ ⋃ a ∈ A, m.event (Rel E a (apply h ξ))) -
          m.μ.real (m.event (L η) \ ⋃ a ∈ A, m.event (Rel E a (apply h η)))| ≤ ε := by
  classical
  have hγM := M.model.trans aleph1In_mem hγ
  have hE := h₀.mem
  obtain ⟨I, hI, K₀, hK₀, hK₀J, hK₀u, hK₀ε⟩ := exists_finite_types m h₀ hP hL hLr hL₀ hh hJ hJs hJu
    hγ hhW hhγ (half_pos hε)
  have hIM (i : ZFSet.{u}) (hi : i ∈ I) : i ∈ M.carrier := M.model.trans aleph1In_mem (hI i hi)
  let T (ξ i : ZFSet.{u}) := Same P E γ i (apply h ξ)
  have hTr (ξ : ZFSet.{u}) (hξ : ξ ∈ M.carrier) (i : ZFSet.{u}) (hi : i ∈ M.carrier) :
      IsRegularSet P (T ξ i) := isRegularSet_same hE h₀.regular hγM hi (apply_mem hh hξ)
  have hTd (ξ : ZFSet.{u}) (hξ : ξ ∈ M.carrier) : Definable2 M.carrier (T ξ) :=
    definable_same hE hγM (.var 0) (DefTerm.apply (.const hh) (.const hξ)) (.var 1)
  have hTd3 : Definable3 M.carrier (fun ξ i p ↦ Perp P (T ξ i) p) :=
    ((definable_perp (P := P) (S := fun ρ p ↦ T (ρ 0) (ρ 1) p) (definable_same hE hγM (.var 2)
      (DefTerm.apply (.const hh) (.var 1)) (.var 0))).reindex
        (fun | 0 => 2 | 1 => 0 | _ => 1)).of_iff fun _ _ ↦ Iff.rfl
  let B (ξ i : ZFSet.{u}) : Set m.X := (m.event (L ξ) ∩ m.event (T ξ i)) \
    ⋃ j ∈ I.filter fun j ↦ (j, i).1 ∈ (j, i).2, m.event (T ξ j)
  let V (ξ : ZFSet.{u}) (A : Finset ZFSet.{u}) : Set m.X :=
    ⋃ a ∈ A, m.event (Rel E a (apply h ξ))
  let δ := ε / (2 * (I.card + 1))
  have hδ : 0 < δ := by positivity
  -- homogeneity of each part
  have hpart (I' : Finset ZFSet.{u}) (hI' : I' ⊆ I) : ∃ K ∈ M.carrier, K ⊆ K₀ ∧
      IsCofinalAleph1In M.carrier K ∧ ∀ i ∈ I', ∀ ξ ∈ K, ∀ η ∈ K, ∀ A : Finset ZFSet.{u},
        (∀ a ∈ A, a ∈ γ) → |m.μ.real (B ξ i \ V ξ A) - m.μ.real (B η i \ V η A)| ≤ δ := by
    induction I' using Finset.cons_induction with
    | empty => exact ⟨K₀, hK₀, fun _ h ↦ h, hK₀u, by simp⟩
    | cons i I' _ ih =>
      obtain ⟨K, hK, hKK, hKu, hKh⟩ := ih fun j hj ↦ hI' (Finset.mem_cons_of_mem hj)
      have hi := hI' (Finset.mem_cons_self _ _)
      have hiM := hIM i hi
      obtain ⟨s, hs, hsr⟩ := exists_finSeq_ran (A := aleph1In M.carrier)
        (I.filter fun j ↦ (j, i).1 ∈ (j, i).2) fun j hj ↦ hI j (Finset.mem_filter.mp hj).1
      have hsM := trans (finSeqs_mem_of_mem aleph1In_mem) hs
      let S (ξ p : ZFSet.{u}) := (L ξ p ∧ T ξ i p) ∧ ∀ j ∈ ran s, Perp P (T ξ j) p
      have hSd : Definable2 M.carrier S :=
        DefinablePred.and (DefinablePred.and hL (definable_same hE hγM (.const hiM)
          (DefTerm.apply (.const hh) (.var 0)) (.var 1)))
          (DefinablePred.ball' (P := fun j ρ ↦ Perp P (T (ρ 0) j) (ρ 1)) (DefTerm.ran (.const hsM))
            (hTd3.app (.var 1) (.var 0) (.var 2)))
      have hSr (ξ : ZFSet.{u}) (hξ : ξ ∈ M.carrier) : IsRegularSet P (S ξ) :=
        ((hLr ξ hξ).and (hTr ξ hξ i hiM)).avoid (hTd ξ hξ) (hTr ξ hξ) hsM
      have hSB (ξ : ZFSet.{u}) (hξ : ξ ∈ M.carrier) : m.event (S ξ) =ᵐ[m.μ] B ξ i := by
        have h1 := (m.event_avoid ((hLr ξ hξ).and (hTr ξ hξ i hiM))
          (I.filter fun j ↦ (j, i).1 ∈ (j, i).2) (F := T ξ) fun j hj ↦
            hTr ξ hξ j (hIM j (Finset.mem_filter.mp hj).1)).2
        have h2 : S ξ = fun p ↦ (L ξ p ∧ T ξ i p) ∧
            ∀ j ∈ I.filter fun j ↦ (j, i).1 ∈ (j, i).2, Perp P (T ξ j) p := by
          ext p
          simp only [S, hsr]
        rw [h2]
        exact h1.trans ((m.event_and (hLr ξ hξ) (hTr ξ hξ i hiM)).diff (.refl _ _))
      obtain ⟨K', hK', hKK', hKu', hKh'⟩ := m.exists_homogeneous hP hSd hSr
        (F := fun a p ↦ Rel E a i p) (definable_rel hE (.var 0) (.const hiM) (.var 1))
        (fun a _ ↦ h₀.regular _) hγM (isCountableIn_of_mem_aleph1In hγ) hK
        (fun _ h ↦ hJs (hK₀J (hKK h))) hKu hδ
      refine ⟨K', hK', fun _ h ↦ hKK (hKK' h), hKu', fun j hj ξ hξ η hη A hA ↦ ?_⟩
      rcases Finset.mem_cons.mp hj with rfl | hj
      · have hval (ξ : ZFSet.{u}) (hξ : ξ ∈ K') : m.μ.real (B ξ j \ V ξ A) =
            m.μ.real (m.event (S ξ) \ ⋃ a ∈ A, m.event (fun p ↦ Rel E a j p)) := by
          have hξM := M.model.trans hK' hξ
          refine measureReal_congr (.trans ?_ ((hSB ξ hξM).symm.diff (.refl _ _)))
          -- on the part of `j` the points `j` and `b ξ` are related to the same points
          have h1 (a : ZFSet.{u}) (ha : a ∈ A) := same_inter m h₀.regular hE hγM hiM
            (apply_mem hh hξM) (hA a ha)
          have h2 : ∀ᵐ x ∂m.μ, ∀ a ∈ A, (x ∈ m.event (T ξ j) ∩ m.event (Rel E a j) ↔
              x ∈ m.event (T ξ j) ∩ m.event (Rel E a (apply h ξ))) :=
            (Finset.eventually_all A).mpr fun a ha ↦ (h1 a ha).mem_iff
          filter_upwards [h2] with x hx
          refine and_congr_right fun hxB ↦ not_congr ?_
          change (x ∈ ⋃ a ∈ A, _) ↔ (x ∈ ⋃ a ∈ A, _)
          simp only [Set.mem_iUnion, exists_prop]
          exact exists_congr fun a ↦ and_congr_right fun ha ↦ ⟨fun h ↦
            ((hx a ha).mpr ⟨hxB.1.2, h⟩).2, fun h ↦ ((hx a ha).mp ⟨hxB.1.2, h⟩).2⟩
        rw [hval ξ hξ, hval η hη]
        exact hKh' ξ hξ η hη A hA
      · exact hKh j hj ξ (hKK' hξ) η (hKK' hη) A hA
  obtain ⟨K, hK, hKK, hKu, hKh⟩ := hpart I subset_rfl
  refine ⟨K, hK, fun _ h ↦ hK₀J (hKK h), hKu, fun ξ hξ η hη A hA ↦ ?_⟩
  have hsum (ξ : ZFSet.{u}) : m.μ.real (m.event (L ξ) \ V ξ A) =
      ∑ i ∈ I, m.μ.real (B ξ i \ V ξ A) +
        m.μ.real ((m.event (L ξ) \ V ξ A) \ ⋃ i ∈ I, m.event (T ξ i)) := by
    rw [measure_eq_sum_first m.μ I (fun i hi ↦ isOrdinal_aleph1In.mem (hI i hi))
      (fun i ↦ m.event (T ξ i)) (fun i _ ↦ m.measurableSet_event _)
      ((m.measurableSet_event (L ξ)).diff (Finset.measurableSet_biUnion _ fun a _ ↦
        m.measurableSet_event _))]
    congr 1
    refine Finset.sum_congr rfl fun i _ ↦ congrArg m.μ.real ?_
    ext x
    simp only [B, V, Set.mem_sdiff, Set.mem_inter_iff]
    tauto
  have hrest (ξ : ZFSet.{u}) (hξ : ξ ∈ K) :
      m.μ.real ((m.event (L ξ) \ V ξ A) \ ⋃ i ∈ I, m.event (T ξ i)) ≤ ε / 2 :=
    (measureReal_mono (Set.sdiff_subset_sdiff_left Set.sdiff_subset)).trans (hK₀ε ξ (hKK hξ))
  have h1 : |∑ i ∈ I, m.μ.real (B ξ i \ V ξ A) - ∑ i ∈ I, m.μ.real (B η i \ V η A)| ≤ ε / 2 := by
    rw [← Finset.sum_sub_distrib]
    refine (Finset.abs_sum_le_sum_abs _ _).trans
      ((Finset.sum_le_card_nsmul _ _ _ fun i hi ↦ hKh i hi ξ hξ η hη A hA).trans ?_)
    rw [nsmul_eq_mul, mul_div_assoc', div_le_div_iff₀ (by positivity) (by positivity)]
    nlinarith
  have h2 := hrest ξ hξ
  have h3 := hrest η hη
  have h4 : 0 ≤ m.μ.real ((m.event (L ξ) \ V ξ A) \ ⋃ i ∈ I, m.event (T ξ i)) :=
    measureReal_nonneg
  have h5 : 0 ≤ m.μ.real ((m.event (L η) \ V η A) \ ⋃ i ∈ I, m.event (T η i)) :=
    measureReal_nonneg
  change |m.μ.real (m.event (L ξ) \ V ξ A) - m.μ.real (m.event (L η) \ V η A)| ≤ ε
  rw [hsum ξ, hsum η]
  rw [abs_le] at h1 ⊢
  constructor <;> linarith [h1.1, h1.2]

end TopologyByExample.Forcing
