/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.NormalCodeProbe
public import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# Connected fibres of successive coordinate projections

Work on the full set of input functions. The output at each coordinate depends on
the inputs up to that coordinate and varies continuously in the last input. The
finite neighbourhoods also admit prescribed inputs in place of outputs. This gives
open projections. At limits an increasing sequence of initial segments suffices.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Resolved.CodedSpaces

/-- Real parameters for each free input. -/
abbrev Param := Idx → ℝ

/-- An observation depending on the past and continuous in its last parameter. -/
structure Observer where
  /-- Output of the system. -/
  out : Param → Idx → ℝ
  /-- Causality. -/
  past : ∀ p q i, EqOn p q (Iic i) → out p i = out q i
  /-- One-coordinate continuity. -/
  cont : ∀ p i, Continuous (fun t => out (update p i t) i)

namespace Observer

variable (o : Observer)

/-- A finite neighbourhood certificate using only coordinates in D. Each condition
can be met either by the output or by setting one input to a prescribed value. -/
def OpenAt (D : Set Idx) (A : Set Param) : Prop :=
  ∀ p ∈ A, ∃ T : Set Idx, T.Finite ∧ T ⊆ D ∧ ∃ U : Idx → Set ℝ, ∃ v : Param,
    (∀ i ∈ T, IsOpen (U i) ∧ o.out p i ∈ U i) ∧
    ∀ q, (∀ i ∈ T, o.out q i ∈ U i ∨ q i = v i) → q ∈ A

/-- Projection to S, regarded as a set of full functions. -/
def proj (S : Set Idx) (A : Set Param) := {p | ∃ q ∈ A, EqOn p q S}

variable {o} {D S : Set Idx} {A B : Set Param}

/-- Projection to an initial segment preserves the finite neighbourhood condition. -/
theorem OpenAt.project (h : o.OpenAt D A) (hs : IsLowerSet S) :
    o.OpenAt (D ∩ S) (proj S A) := by
  classical
  rintro p ⟨p', hp, he⟩
  obtain ⟨T, ht, hd, U, v, hu, hg⟩ := h p' hp
  refine ⟨T ∩ S, ht.inter_of_left _, inter_subset_inter hd Subset.rfl, U, v, ?_, ?_⟩
  · intro i hi
    rw [o.past p p' i (he.mono fun _ hj => hs hj hi.2)]
    exact hu i hi.1
  · intro q hq
    let r : Param := fun i => if i ∈ S then q i else v i
    have hr : EqOn q r S := fun i hi => (ite_eq_left hi).symm
    refine ⟨r, hg r ?_, hr⟩
    intro i hi
    by_cases hm : i ∈ S
    · rw [← o.past q r i (hr.mono fun _ hj => hs hj hm), ← hr hm]
      exact hq i ⟨hi, hm⟩
    · exact Or.inr (ite_eq_right hm)

/-- Agreement on an initial segment containing the support preserves membership. -/
theorem OpenAt.fixed (h : o.OpenAt D A) (hs : IsLowerSet S) (hd : D ⊆ S)
    {p q : Param} (hp : p ∈ A) (he : EqOn p q S) : q ∈ A := by
  obtain ⟨T, _, ht, U, v, hu, hg⟩ := h p hp
  apply hg
  intro i hi
  left
  rw [← o.past p q i (he.mono fun _ hj => hs hj (hd (ht hi)))]
  exact (hu i hi).2

/-- Varying only the last input gives an open subset of the real line. -/
theorem OpenAt.line (h : o.OpenAt D A) (i : Idx) (hi : D ⊆ Iic i) (p : Param) :
    IsOpen {t | update p i t ∈ A} := by
  rw [isOpen_iff_forall_mem_open]
  intro t hm
  obtain ⟨T, _, ht, U, v, hu, hg⟩ := h _ hm
  by_cases he : i ∈ T
  · refine ⟨_, ?_, (hu i he).1.preimage (o.cont p i), (hu i he).2⟩
    intro r hr
    apply hg
    intro j hj
    left
    rcases (show j ≤ i from hi (ht hj)).eq_or_lt with rfl | hlt
    · exact hr
    · rw [← o.past (update p i t) (update p i r) j (by
        intro k hk
        have e := (lt_of_le_of_lt (show k ≤ j from hk) hlt).ne
        rw [update_of_ne e, update_of_ne e])]
      exact (hu j hj).2
  · refine ⟨univ, ?_, isOpen_univ, mem_univ _⟩
    intro r _
    apply hg
    intro j hj
    have hlt := lt_of_le_of_ne (show j ≤ i from hi (ht hj)) (fun e => he (e ▸ hj))
    left
    rw [← o.past (update p i t) (update p i r) j (by
      intro k hk
      have e := (lt_of_le_of_lt (show k ≤ j from hk) hlt).ne
      rw [update_of_ne e, update_of_ne e])]
    exact (hu j hj).2

/-- Connectedness of the fibres above every prescribed initial segment. -/
def Join (o : Observer) (D : Set Idx) : Prop :=
  ∀ A B, o.OpenAt D A → o.OpenAt D B → (∀ p, p ∈ A ∨ p ∈ B) →
    ∀ S, IsLowerSet S → ∀ x ∈ A, ∀ y ∈ B, EqOn x y S →
      ∃ z ∈ A ∩ B, EqOn x z S

private theorem cover_proj (h : ∀ p, p ∈ A ∨ p ∈ B) (S : Set Idx) (p : Param) :
    p ∈ proj S A ∨ p ∈ proj S B :=
  (h p).imp (fun ha => ⟨p, ha, eqOn_refl _ _⟩) (fun hb => ⟨p, hb, eqOn_refl _ _⟩)

/-- Extend connectedness of the fibres by one coordinate. -/
theorem successor (i : Idx) (hi : D ⊆ Iic i) (h : o.Join (D ∩ Iio i)) : o.Join D := by
  intro A B ha hb hc S hs x hx y hy he
  by_cases hm : i ∈ S
  · exact ⟨y, ⟨ha.fixed hs (hi.trans (fun _ hj => hs hj hm)) hx he, hy⟩, he⟩
  have hsub : S ⊆ Iio i := fun j hj => lt_of_not_ge fun h => hm (hs h hj)
  obtain ⟨p, ⟨⟨u, hu, heu⟩, ⟨v, hv, hev⟩⟩, hp⟩ :=
    h _ _ (ha.project (IsLowerSet.Iio i)) (hb.project (IsLowerSet.Iio i)) (cover_proj hc _)
      S hs x ⟨x, hx, eqOn_refl _ _⟩ y ⟨y, hy, eqOn_refl _ _⟩ he
  have lift (q : Param) (e : EqOn p q (Iio i)) : EqOn q (update p i (q i)) (Iic i) := by
    intro j hj
    rcases (show j ≤ i from hj).eq_or_lt with rfl | hlt
    · rw [update_self]
    · rw [update_of_ne hlt.ne, e hlt]
  obtain ⟨t, _, ht⟩ := isPreconnected_univ _ _ (ha.line i hi p) (hb.line i hi p)
    (fun t _ => hc _) ⟨u i, trivial, ha.fixed (IsLowerSet.Iic i) hi hu (lift u heu)⟩
      ⟨v i, trivial, hb.fixed (IsLowerSet.Iic i) hi hv (lift v hev)⟩
  exact ⟨update p i t, ht,
    hp.trans (fun _ hj => (update_of_ne (show _ < i from hsub hj).ne _ _).symm)⟩

private theorem OpenAt.eventual (h : o.OpenAt D A) (L : ℕ → Set Idx)
    (hl : ∀ n, IsLowerSet (L n)) (mono : Monotone L) (hd : D ⊆ ⋃ n, L n)
    {p : Param} (hp : p ∈ A) : ∃ n, ∀ q, EqOn p q (L n) → q ∈ A := by
  obtain ⟨T, ht, hT, U, v, hu, hg⟩ := h p hp
  have hsub := hT.trans hd
  rw [← ht.coe_toFinset] at hsub
  obtain ⟨n, hn⟩ := mono.directed_le.exists_mem_subset_of_finset_subset_biUnion hsub
  rw [ht.coe_toFinset] at hn
  refine ⟨n, fun q hq => hg q fun i hi => Or.inl ?_⟩
  rw [← o.past p q i (hq.mono fun _ hj => hl n hj (hn hi))]
  exact (hu i hi).2

private theorem follow (L : ℕ → Set Idx) (mono : Monotone L) (P : ℕ → Set Param)
    (step : ∀ n p, p ∈ P n → ∃ q ∈ P (n + 1), EqOn p q (L n))
    {x : Param} (hx : x ∈ P 0) :
    ∃ p : Param, EqOn x p (L 0) ∧ ∀ n, ∃ q ∈ P n, EqOn p q (L n) := by
  classical
  let next (n : ℕ) (p : P n) : P (n + 1) :=
    ⟨(step n p p.property).choose, (step n p p.property).choose_spec.1⟩
  let f : ∀ n, P n := Nat.rec (motive := fun n => ↥(P n)) ⟨x, hx⟩ next
  have hs (n : ℕ) : EqOn (f n).val (f (n + 1)).val (L n) :=
    (step n _ (f n).property).choose_spec.2
  have he {m n : ℕ} (h : m ≤ n) : EqOn (f m).val (f n).val (L m) := by
    induction n, h using Nat.le_induction with
    | base => exact eqOn_refl _ _
    | succ n h ih => exact ih.trans ((hs n).mono (mono h))
  let p : Param := fun i => if h : ∃ n, i ∈ L n then (f h.choose).val i else 0
  have hag (n : ℕ) : EqOn p (f n).val (L n) := by
    intro i hi
    have h : ∃ m, i ∈ L m := ⟨n, hi⟩
    simp only [p, dite_eq_left h]
    rcases le_total h.choose n with e | e
    · exact he e h.choose_spec
    · exact (he e hi).symm
  exact ⟨p, (hag 0).symm, fun n => ⟨_, (f n).property, hag n⟩⟩

/-- At a countable limit, extend the common prefix through successively more coordinates.
A finite neighbourhood of the resulting point is decided at a finite step. -/
theorem limit (hc : D.Countable) (h : ∀ i ∈ D, o.Join (D ∩ Iic i)) : o.Join D := by
  classical
  intro A B ha hb hab S hs x hx y hy he
  have : Nonempty Idx := ⟨b (Classical.arbitrary Pt)⟩
  obtain ⟨f, hf⟩ := countable_iff_exists_subset_range.mp hc
  let L (n : ℕ) := S ∪ {j | ∃ m < n, f m ∈ D ∧ j ≤ f m}
  have hl (n) : IsLowerSet (L n) := by
    rintro j k e (hj | ⟨m, hm, hd, hj⟩)
    · exact Or.inl (hs e hj)
    · exact Or.inr ⟨m, hm, hd, e.trans hj⟩
  have mono : Monotone L := by
    rintro n k hnk j (hj | ⟨m, hm, hd, hj⟩)
    · exact Or.inl hj
    · exact Or.inr ⟨m, hm.trans_le hnk, hd, hj⟩
  have h0 : L 0 = S := by simp [L]
  have hd : D ⊆ ⋃ n, L n := by
    intro i hi
    obtain ⟨m, rfl⟩ := hf hi
    exact mem_iUnion.mpr ⟨m + 1, Or.inr ⟨m, Nat.lt_succ_self m, hi, le_rfl⟩⟩
  let P (n : ℕ) := proj (L n) A ∩ proj (L n) B
  have hp : x ∈ P 0 := by
    unfold P
    rw [h0]
    exact ⟨⟨x, hx, eqOn_refl _ _⟩, y, hy, he⟩
  have step (n : ℕ) (p : Param) (hm : p ∈ P n) : ∃ q ∈ P (n + 1), EqOn p q (L n) := by
    obtain ⟨⟨u, hu, hpu⟩, ⟨v, hv, hpv⟩⟩ := hm
    have hnew (j) (hj : j ∈ L (n + 1)) : j ∈ L n ∨ (f n ∈ D ∧ j ≤ f n) := by
      rcases hj with h' | ⟨m, hm, hm', hj⟩
      · exact Or.inl (Or.inl h')
      rcases (Nat.lt_succ_iff.mp hm).eq_or_lt with rfl | h'
      · exact Or.inr ⟨hm', hj⟩
      · exact Or.inl (Or.inr ⟨m, h', hm', hj⟩)
    by_cases hn : f n ∈ D ∧ f n ∉ L n
    · have hsub : L n ⊆ Iic (f n) :=
        fun _ hj => le_of_not_ge fun e => hn.2 (hl n e hj)
      have ht : L (n + 1) ⊆ Iic (f n) :=
        fun j hj => (hnew j hj).elim (fun h' => hsub h') And.right
      obtain ⟨q, ⟨⟨u', hu', he'⟩, ⟨v', hv', he''⟩⟩, heq⟩ :=
        h (f n) hn.1 _ _ (ha.project (IsLowerSet.Iic _)) (hb.project (IsLowerSet.Iic _))
          (cover_proj hab _) _ (hl n) u ⟨u, hu, eqOn_refl _ _⟩
          v ⟨v, hv, eqOn_refl _ _⟩ (hpu.symm.trans hpv)
      exact ⟨q, ⟨⟨u', hu', he'.mono ht⟩, v', hv', he''.mono ht⟩, hpu.trans heq⟩
    · have ht : L (n + 1) ⊆ L n := by
        intro j hj
        rcases hnew j hj with h' | ⟨h', e⟩
        · exact h'
        · exact hl n e (by_contra fun h'' => hn ⟨h', h''⟩)
      exact ⟨p, ⟨⟨u, hu, hpu.mono ht⟩, v, hv, hpv.mono ht⟩, eqOn_refl _ _⟩
  obtain ⟨p, heq, hmem⟩ := follow L mono P step hp
  rw [h0] at heq
  rcases hab p with h' | h'
  · obtain ⟨n, hn⟩ := ha.eventual L hl mono hd h'
    obtain ⟨_, ⟨_, v, hv, hv'⟩, he'⟩ := hmem n
    have e := he'.trans hv'
    exact ⟨v, ⟨hn _ e, hv⟩, heq.trans (e.mono subset_union_left)⟩
  · obtain ⟨n, hn⟩ := hb.eventual L hl mono hd h'
    obtain ⟨_, ⟨⟨u, hu, hu'⟩, _⟩, he'⟩ := hmem n
    have e := he'.trans hu'
    exact ⟨u, ⟨hu, hn _ e⟩, heq.trans (e.mono subset_union_left)⟩

/-- All the countably supported stages have connected fibres. -/
theorem join (o : Observer) (hc : D.Countable) : o.Join D := by
  apply limit hc
  intro i
  induction i using WellFoundedLT.induction with
  | ind i ih =>
    intro _
    apply successor i inter_subset_right
    apply limit (hc.mono (inter_subset_left.trans inter_subset_left))
    rintro j ⟨⟨hj, _⟩, hji⟩
    have e : (D ∩ Iic i ∩ Iio i) ∩ Iic j = D ∩ Iic j := by
      ext k
      refine ⟨fun h => ⟨h.1.1.1, h.2⟩, fun h => ?_⟩
      have hlt := lt_of_le_of_lt (show k ≤ j from h.2) (show j < i from hji)
      exact ⟨⟨⟨h.1, hlt.le⟩, hlt⟩, h.2⟩
    rw [e]
    exact ih j hji hj

end Observer
end TopologyByExample.OpenProblems.Resolved.CodedSpaces
