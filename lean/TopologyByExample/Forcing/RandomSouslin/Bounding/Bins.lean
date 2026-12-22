/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomSouslin.Unrelated
public import TopologyByExample.Forcing.CanjarIteration.Definable
import all TopologyByExample.Forcing.RandomSouslin.Unbounded
import all TopologyByExample.Forcing.QSetIteration.Bookkeeping

/-!
# Definability of approximate measures

Let a poset of a model be represented by sets of positive measure. The measure of the union of a
regular set of conditions, rounded to a multiple of `1 / K`, is a definable function of the
parameters of the regular set. So each relation between finitely many such values is definable.

A partition of an unbounded set of countable ordinals by finitely many parameters from a countable
set has an unbounded piece.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.Forcing

open TransitiveModel MeasureTheory CanjarIteration

section Definable

variable {N : Set ZFSet.{u}}

/-- A definable property of terms is definable. -/
theorem Definable1.app_term {Q : ZFSet.{u} → Prop} (hQ : Definable1 N Q)
    {t : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : Term N t) : DefinablePred N (fun ρ ↦ Q (t ρ)) :=
  Term.subst (Q := fun x _ ↦ Q x) ht (hQ.of_iff fun _ _ ↦ Iff.rfl)

/-- A definable relation between terms is definable. -/
theorem Definable2.app_term {Q : ZFSet.{u} → ZFSet.{u} → Prop} (hQ : Definable2 N Q)
    {t s : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : Term N t) (hs : Term N s) :
    DefinablePred N (fun ρ ↦ Q (t ρ) (s ρ)) :=
  Term.subst (Q := fun x ρ ↦ Q x (s ρ)) ht (Term.subst (Q := fun y ρ ↦ Q (ρ 0) y) (hs.lift 1)
    ((hQ.reindex (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl))

/-- A definable ternary relation between terms is definable. -/
theorem Definable3.app_term {Q : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hQ : Definable3 N Q)
    {t s r : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : Term N t) (hs : Term N s) (hr : Term N r) :
    DefinablePred N (fun ρ ↦ Q (t ρ) (s ρ) (r ρ)) :=
  Term.subst (Q := fun x ρ ↦ Q x (s ρ) (r ρ)) ht
    (Term.subst (Q := fun y ρ ↦ Q (ρ 0) y (r (fun i ↦ ρ (i + 1)))) (hs.lift 1)
      (Term.subst (Q := fun z ρ ↦ Q (ρ 1) (ρ 0) z) (hr.lift 2)
        ((hQ.reindex (fun | 0 => 2 | 1 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl)))

/-- Membership in the range of a term is definable. -/
theorem definable_inRan [TransitiveModel N] {t s : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : Term N t)
    (hs : Term N s) : DefinablePred N (fun ρ ↦ t ρ ∈ ran (s ρ)) := by
  have h : Definable2 N (fun x s ↦ x ∈ ran s) :=
    ((PureDelta0.bex_ran 1 (PureDelta0.eq 0 1)).of_iff (Q := fun ρ : ℕ → ZFSet.{u} ↦
      ρ 0 ∈ ran (ρ 1)) fun ρ ↦ ⟨fun ⟨x, hx, h⟩ ↦ (show x = ρ 0 from h) ▸ hx,
        fun h ↦ ⟨_, h, rfl⟩⟩).toDefinablePred
  exact h.app_term ht hs

/-- Quantification over the range of a term keeps definability. -/
theorem definable_ballRan [TransitiveModel N] {s : (ℕ → ZFSet.{u}) → ZFSet.{u}} (hs : Term N s)
    {Q : ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hQ : DefinablePred N (fun ρ ↦ Q (ρ 0) (fun i ↦ ρ (i + 1)))) :
    DefinablePred N (fun ρ ↦ ∀ x ∈ ran (s ρ), Q x ρ) :=
  (definable_all (Q := fun x ρ ↦ x ∈ ran (s ρ) → Q x ρ)
    (definable_imp (definable_inRan (.var 0) (hs.lift 1)) hQ)).of_iff fun ρ hρ ↦
      ⟨fun h x hx ↦ h x (trans (ran_mem (hs.mem ρ hρ)) hx) hx, fun h x _ hx ↦ h x hx⟩

/-- Existential quantification over the range of a term keeps definability. -/
theorem definable_bexRan [TransitiveModel N] {s : (ℕ → ZFSet.{u}) → ZFSet.{u}} (hs : Term N s)
    {Q : ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hQ : DefinablePred N (fun ρ ↦ Q (ρ 0) (fun i ↦ ρ (i + 1)))) :
    DefinablePred N (fun ρ ↦ ∃ x ∈ ran (s ρ), Q x ρ) :=
  (definable_ballRan (Q := fun x ρ ↦ ¬ Q x ρ) hs hQ.not).not.of_iff fun ρ _ ↦ by simp

/-- A proposition without variables is definable. -/
theorem definable_prop [TransitiveModel N] (p : Prop) : DefinablePred N (fun _ ↦ p) := by
  by_cases h : p
  · exact ((Term.var (N := N) 0).eq (.var 0)).of_iff fun _ _ ↦ by simp [h]
  · exact ((Term.var (N := N) 0).eq (.var 0)).not.of_iff fun _ _ ↦ by simp [h]

/-- Finite disjunctions of definable predicates are definable. -/
theorem definable_finset_ex [TransitiveModel N] {α : Type*} (F : Finset α)
    {Q : α → (ℕ → ZFSet.{u}) → Prop} (hQ : ∀ a ∈ F, DefinablePred N (Q a)) :
    DefinablePred N (fun ρ ↦ ∃ a ∈ F, Q a ρ) := by
  induction F using Finset.cons_induction with
  | empty => exact (definable_prop False).of_iff fun _ _ ↦ by simp
  | cons a F _ ih =>
    exact ((hQ a (Finset.mem_cons_self _ _)).or
      (ih fun b hb ↦ hQ b (Finset.mem_cons_of_mem hb))).of_iff fun _ _ ↦ by simp

/-- Finite conjunctions of definable predicates are definable. -/
theorem definable_finset_all [TransitiveModel N] {α : Type*} (F : Finset α)
    {Q : α → (ℕ → ZFSet.{u}) → Prop} (hQ : ∀ a ∈ F, DefinablePred N (Q a)) :
    DefinablePred N (fun ρ ↦ ∀ a ∈ F, Q a ρ) :=
  (definable_finset_ex F fun a ha ↦ (hQ a ha).not).not.of_iff fun _ _ ↦ by simp

/-- Every relation between finitely many bounded natural numbers with definable values is
definable. -/
theorem definable_of_bins [TransitiveModel N] {ι : Type*} [Finite ι] {K : ℕ}
    (G : ι → (ℕ → ZFSet.{u}) → ℕ) (hK : ∀ i ρ, G i ρ ≤ K)
    (hG : ∀ i j, DefinablePred N (fun ρ ↦ j < G i ρ)) (Φ : (ι → ℕ) → Prop) :
    DefinablePred N (fun ρ ↦ Φ (fun i ↦ G i ρ)) := by
  classical
  have := Fintype.ofFinite ι
  have heq (i : ι) (j : ℕ) : DefinablePred N (fun ρ ↦ G i ρ = j) := by
    rcases j with _ | j
    · exact (hG i 0).not.of_iff fun _ _ ↦ by omega
    · exact ((hG i j).and (hG i (j + 1)).not).of_iff fun _ _ ↦ by omega
  refine (definable_finset_ex (Finset.univ.filter fun v : ι → Fin (K + 1) ↦ Φ fun i ↦ v i)
    (Q := fun v ρ ↦ ∀ i ∈ Finset.univ, G i ρ = v i) fun v _ ↦
      definable_finset_all _ fun i _ ↦ heq i (v i)).of_iff fun ρ _ ↦ ?_
  constructor
  · rintro ⟨v, hv, h⟩
    rw [show (fun i ↦ G i ρ) = fun i ↦ (v i : ℕ) from funext fun i ↦ h i (Finset.mem_univ i)]
    exact (Finset.mem_filter.mp hv).2
  · exact fun h ↦ ⟨fun i ↦ ⟨G i ρ, Nat.lt_succ_of_le (hK i ρ)⟩, by simpa using h, by simp⟩

end Definable

section Vector

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- If each member of an unbounded set satisfies a condition with some finite sequence of
parameters from a countable set, then for some fixed parameters unboundedly many do. -/
theorem IsCofinalAleph1In.exists_fibre_vector {C : ZFSet.{u}} (hC : C ∈ M)
    (hCc : IsCountableIn M C) (n : ℕ) {Φ : (ℕ → ZFSet.{u}) → Prop} (hΦ : DefinablePred M Φ)
    (hn : ∀ ρ ρ', (∀ i ≤ n, ρ i = ρ' i) → Φ ρ → Φ ρ') {J : ZFSet.{u}}
    (hJ : IsCofinalAleph1In M J) (hJM : J ∈ M) (hJs : J ⊆ aleph1In M)
    (h : ∀ ξ ∈ J, ∃ v : ℕ → ZFSet.{u}, (∀ k, v k ∈ C) ∧ Φ (envCons ξ v)) :
    ∃ v : ℕ → ZFSet.{u}, (∀ k, v k ∈ C) ∧
      IsCofinalAleph1In M (ZFSet.sep (fun ξ ↦ Φ (envCons ξ v)) J) ∧
      ZFSet.sep (fun ξ ↦ Φ (envCons ξ v)) J ∈ M := by
  have hsep (Φ : (ℕ → ZFSet.{u}) → Prop) (hΦ : DefinablePred M Φ) (v : ℕ → ZFSet.{u})
      (hv : ∀ k, v k ∈ C) : ZFSet.sep (fun ξ ↦ Φ (envCons ξ v)) J ∈ M := by
    refine sep_mem_of_definable ((DefinablePred.spec_tail hΦ 1 (ν := v)
      fun i ↦ trans hC (hv i)).of_iff fun ρ _ ↦ iff_of_eq (congrArg Φ (funext fun i ↦ ?_))) hJM
    rcases i with _ | i <;> simp [envCons]
  suffices hs : ∃ v : ℕ → ZFSet.{u}, (∀ k, v k ∈ C) ∧
      IsCofinalAleph1In M (ZFSet.sep (fun ξ ↦ Φ (envCons ξ v)) J) by
    obtain ⟨v, hv, h⟩ := hs
    exact ⟨v, hv, h, hsep Φ hΦ v hv⟩
  induction n generalizing Φ with
  | zero =>
    obtain ⟨ξ, hξ, -⟩ := hJ _ omega_mem_aleph1In
    obtain ⟨v, hv, -⟩ := h ξ hξ
    refine ⟨v, hv, hJ.mono fun ξ hξ ↦ ZFSet.mem_sep.mpr ⟨hξ, ?_⟩⟩
    obtain ⟨w, -, hw⟩ := h ξ hξ
    refine hn _ _ (fun i hi ↦ ?_) hw
    obtain rfl := Nat.le_zero.mp hi
    rfl
  | succ n ih =>
    let up (ρ : ℕ → ZFSet.{u}) (c : ZFSet.{u}) (i : ℕ) := if i = n + 1 then c else ρ i
    have hΦ' : DefinablePred M (fun ρ ↦ ∃ c ∈ C, Φ (up ρ c)) := by
      refine (DefinablePred.bex_const trans hC (hΦ.reindex
        (fun i ↦ if i = n + 1 then 0 else i + 1))).of_iff fun ρ _ ↦
          exists_congr fun c ↦ and_congr_right fun _ ↦ iff_of_eq (congrArg Φ (funext fun i ↦ ?_))
      by_cases hi : i = n + 1 <;> simp [up, hi, envCons]
    obtain ⟨v, hv, hu⟩ := ih hΦ' (fun ρ ρ' hρ ⟨c, hc, h⟩ ↦ ⟨c, hc, hn _ _ (fun i hi ↦ by
      by_cases hi' : i = n + 1
      · simp [up, hi']
      · simp only [up, hi', ite_false]
        exact hρ i (by omega)) h⟩) fun ξ hξ ↦ by
        obtain ⟨v, hv, h⟩ := h ξ hξ
        refine ⟨v, hv, v n, hv n, ?_⟩
        refine (iff_of_eq (congrArg Φ (funext fun i ↦ ?_))).mp h
        by_cases hi : i = n + 1
        · subst hi; simp [up, envCons]
        · simp [up, hi]
    have hd : Definable2 M (fun ξ c ↦ Φ (up (envCons ξ v) c)) := by
      have h1 := (DefinablePred.spec_tail (hΦ.reindex
        (fun i ↦ if i = 0 then 0 else if i = n + 1 then 1 else i + 1)) 2 (ν := v)
          fun i ↦ trans hC (hv i))
      refine h1.of_iff fun ρ _ ↦ iff_of_eq (congrArg Φ (funext fun i ↦ ?_))
      rcases i with _ | i
      · simp [up, envCons]
      · by_cases hi : i = n
        · simp [up, hi]
        · simp [up, hi, envCons]
    obtain ⟨c, hc, hcu⟩ := hu.exists_fibre (hsep _ hΦ' v hv) (fun _ h ↦ hJs (ZFSet.sep_subset h))
      hC hCc hd fun ξ hξ ↦ (ZFSet.mem_sep.mp hξ).2
    refine ⟨fun i ↦ if i = n then c else v i, fun k ↦ by
      by_cases hk : k = n <;> simp [hk, hc, hv], hcu.mono fun ξ hξ ↦ ?_⟩
    obtain ⟨h1, h2⟩ := ZFSet.mem_sep.mp hξ
    refine ZFSet.mem_sep.mpr ⟨ZFSet.sep_subset h1, ?_⟩
    refine (iff_of_eq (congrArg Φ (funext fun i ↦ ?_))).mp h2
    rcases i with _ | i
    · simp [up, envCons]
    · by_cases hi : i = n <;> simp [up, hi, envCons]

end Vector

namespace MeasureRep

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} (m : MeasureRep.{u, v} M.carrier P)

/-- The measure of the union of the sets represented by the members of a regular set. -/
@[expose] def prob (S : ZFSet.{u} → Prop) : ℝ := m.μ.real (m.event S)

include m

/-- The weakest condition represents a set of measure one. -/
theorem measure_one : m.μ.real (m.c P.one) = 1 := by
  refine le_antisymm measureReal_le_one
    (le_of_forall_pos_lt_add fun ε hε ↦ ?_)
  obtain ⟨Q, hQ, h⟩ := m.exhaust {P.one} (singleton_mem P.one_mem)
    (fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ P.one_mem_P)
    ⟨fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ P.one_mem_P, fun p hp q hq hne ↦
      (hne ((ZFSet.mem_singleton.mp hp).trans (ZFSet.mem_singleton.mp hq).symm)).elim⟩
    (fun p hp ↦ ⟨_, ZFSet.mem_singleton.mpr rfl, p, hp, .refl hp, P.le_one p hp⟩) ε hε
  have h1 : (⋃ q ∈ Q, m.c q) ⊆ m.c P.one :=
    Set.iUnion₂_subset fun q hq ↦ (ZFSet.mem_singleton.mp (hQ q hq) ▸ subset_rfl)
  have h2 := (measureReal_mono (μ := m.μ) (Set.compl_subset_compl.mpr h1)).trans_lt h
  rw [measureReal_compl (m.meas _ P.one_mem_P)] at h2
  simp only [probReal_univ] at h2
  linarith

/-- The union of a regular set lies in the set of the weakest condition. -/
theorem event_subset_one (S : ZFSet.{u} → Prop) : m.event S ⊆ m.c P.one :=
  Set.iUnion₂_subset fun q hq ↦ m.mono _ _ (P.le_one q hq.1)

/-- The measure of a regular set exceeds a rational number if one of its members does. -/
theorem lt_prob_iff {S : ZFSet.{u} → Prop} (hS : IsRegularSet P S) {K j : ℕ} :
    (j : ℝ) < K * m.prob S ↔ ∃ p ∈ P.P, S p ∧ (j : ℝ) < K * m.μ.real (m.c p) := by
  have he : m.c P.one ∩ m.event S = m.event S := Set.inter_eq_right.mpr (m.event_subset_one S)
  constructor
  · intro h
    have hj : (0 : ℝ) ≤ j := Nat.cast_nonneg _
    have hK : (0 : ℝ) < K := by
      by_contra hK
      have : (K : ℝ) = 0 := le_antisymm (not_lt.mp hK) (Nat.cast_nonneg _)
      rw [this, zero_mul] at h
      linarith
    have h0 : 0 < m.prob S := pos_of_mul_pos_right (hj.trans_lt h) hK.le
    obtain ⟨r, hr, hrS, hε⟩ := m.exists_approx hS P.one_mem_P (by rwa [he]) (ε := m.prob S - j / K)
      (by rw [sub_pos, div_lt_iff₀ hK]; linarith)
    rw [he] at hε
    refine ⟨r, hr.mem_left, hrS, ?_⟩
    have h1 : m.prob S ≤ m.μ.real (m.c r) + m.μ.real (m.event S \ m.c r) := by
      refine (measureReal_mono fun x hx ↦ ?_).trans (measureReal_union_le _ _)
      by_cases hxr : x ∈ m.c r
      · exact .inl hxr
      · exact .inr ⟨hx, hxr⟩
    have h2 : (j : ℝ) / K < m.μ.real (m.c r) := by linarith
    rwa [div_lt_iff₀ hK, mul_comm] at h2
  · rintro ⟨p, hp, hpS, h⟩
    refine h.trans_le (mul_le_mul_of_nonneg_left ?_ (Nat.cast_nonneg _))
    exact measureReal_mono (m.subset_event hp hpS)

omit m in
/-- The measure of a regular set, rounded up to a multiple of `1 / K`. -/
@[expose] noncomputable def bin (m : MeasureRep.{u, v} M.carrier P) (K : ℕ)
    (S : ZFSet.{u} → Prop) : ℕ := ⌈K * m.prob S⌉₊

/-- Measures are at most one. -/
theorem prob_le_one (S : ZFSet.{u} → Prop) : m.prob S ≤ 1 := measureReal_le_one

/-- Measures are nonnegative. -/
theorem prob_nonneg (S : ZFSet.{u} → Prop) : 0 ≤ m.prob S := measureReal_nonneg

/-- The rounded value is bounded. -/
theorem bin_le (K : ℕ) (S : ZFSet.{u} → Prop) : m.bin K S ≤ K :=
  Nat.ceil_le.mpr (mul_le_of_le_one_right (Nat.cast_nonneg _) (m.prob_le_one S))

/-- The rounded value is close to the measure. -/
theorem le_bin (K : ℕ) (S : ZFSet.{u} → Prop) : K * m.prob S ≤ m.bin K S := Nat.le_ceil _

/-- The rounded value is close to the measure. -/
theorem bin_lt (K : ℕ) (S : ZFSet.{u} → Prop) : (m.bin K S : ℝ) < K * m.prob S + 1 :=
  Nat.ceil_lt_add_one (mul_nonneg (Nat.cast_nonneg _) (m.prob_nonneg S))

/-- Every relation between the rounded measures of finitely many definable regular sets is
definable. -/
theorem definable_bins {ι : Type*} [Finite ι] (K : ℕ)
    (S : ι → (ℕ → ZFSet.{u}) → ZFSet.{u} → Prop)
    (hreg : ∀ i ρ, (∀ k, ρ k ∈ M.carrier) → IsRegularSet P (S i ρ))
    (hS : ∀ i, DefinablePred M.carrier (fun ρ ↦ S i (fun k ↦ ρ (k + 1)) (ρ 0)))
    (Φ : (ι → ℕ) → Prop) : DefinablePred M.carrier (fun ρ ↦ Φ (fun i ↦ m.bin K (S i ρ))) := by
  refine definable_of_bins (fun i ρ ↦ m.bin K (S i ρ)) (fun i ρ ↦ m.bin_le K _) (fun i j ↦ ?_) Φ
  have hP := P.P_mem
  have h1 := P.one_mem
  have hle : Definable1 M.carrier (fun p ↦ ¬ (p ∈ P.P ∧ P.one ∈ P.P ∧
      (K : ℝ) * m.μ.real (m.c p) ≤ j * m.μ.real (m.c P.one))) :=
    (Definable2.app_term (m.definable_le K j) (.var 0) (.const h1)).not
  refine (Term.bex (Q := fun p ρ ↦ S i ρ p ∧ ¬ (p ∈ P.P ∧ P.one ∈ P.P ∧
    (K : ℝ) * m.μ.real (m.c p) ≤ j * m.μ.real (m.c P.one))) (.const hP)
      ((hS i).and hle)).of_iff fun ρ hρ ↦ ?_
  rw [bin, Nat.lt_ceil, m.lt_prob_iff (hreg i ρ hρ)]
  refine exists_congr fun p ↦ and_congr_right fun hp ↦ and_congr_right fun _ ↦ ?_
  simp [hp, P.one_mem_P, m.measure_one]

end MeasureRep

end TopologyByExample.Forcing
