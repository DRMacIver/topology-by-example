/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.JoinCoord
public import TopologyByExample.OpenProblems.Resolved.JoinRaise
import Mathlib.Tactic

/-!
# The suspension as a quotient of a product

The join of the space of two points with `L` is the quotient of the product of `L` and the unit
interval in which the two ends are collapsed. Maps of the product which are constant on the ends
define maps of the join. If a closed set in `L` contracts in `L`, then the quotient map is
homotopic, by maps constant on the ends, to a map which is constant on the product of the closed
set and the interval.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology TopologicalSpace unitInterval

namespace TopologyByExample.OpenProblems.Resolved.SuspCoord

open QagtPartQ1 ClosedUnions NbhdExtensor JoinRaise JoinCoord

variable {L Y : Type} [TopologicalSpace L] [TopologicalSpace Y]

/-- The coordinate in the suspension. -/
public noncomputable def ht (b : Bool) (t : I) : I :=
  if b then ⟨1 - (t : ℝ) / 2, by
    have := t.property.1; have := t.property.2; constructor <;> linarith⟩
  else ⟨(t : ℝ) / 2, by have := t.property.1; have := t.property.2; constructor <;> linarith⟩

theorem continuous_ht : Continuous fun p : Bool × I ↦ ht p.1 p.2 := by
  refine continuous_prod_of_discrete_left.2 fun b ↦ ?_
  cases b
  · exact Continuous.subtype_mk (by fun_prop) _
  · exact Continuous.subtype_mk (by fun_prop) _

theorem ht_false_zero : ht false 0 = 0 := Subtype.ext (by simp [ht])
theorem ht_true_zero : ht true 0 = 1 := Subtype.ext (by simp [ht])
theorem ht_one (b b' : Bool) : ht b 1 = ht b' 1 := by
  cases b <;> cases b' <;> simp [ht] <;> norm_num

/-- Maps of the product which are constant on the ends define maps of the join. -/
public theorem exists_descend {R : L × I → Y} (hR : Continuous R)
    (h0 : ∀ l l', R (l, 0) = R (l', 0)) (h1 : ∀ l l', R (l, 1) = R (l', 1)) :
    ∃ D : TopJoin Bool L → Y, Continuous D ∧ ∀ b l t, D (mk b l t) = R (l, ht b t) := by
  refine ⟨Quot.lift (fun p ↦ R (p.2.1, ht p.1 p.2.2)) ?_, ?_, fun _ _ _ ↦ rfl⟩
  · rintro ⟨b, l, t⟩ ⟨b', l', t'⟩ (⟨h, h', h''⟩ | ⟨h, h', h''⟩)
    · dsimp only at h h' h'' ⊢
      subst h h' h''
      cases b
      · rw [ht_false_zero]
        exact h0 _ _
      · rw [ht_true_zero]
        exact h1 _ _
    · dsimp only at h h' h'' ⊢
      subst h h' h''
      rw [ht_one b b']
  · exact isQuotientMap_mk.continuous_iff.2 (hR.comp
      (continuous_snd.fst.prodMk (continuous_ht.comp (continuous_fst.prodMk continuous_snd.snd))))

/-- The quotient map. -/
public noncomputable def quo (p : L × I) : TopJoin Bool L :=
  if (p.2 : ℝ) ≤ 1 / 2 then mk false p.1 (projIcc 0 1 zero_le_one (2 * (p.2 : ℝ)))
  else mk true p.1 (projIcc 0 1 zero_le_one (2 - 2 * (p.2 : ℝ)))

public theorem continuous_quo : Continuous (quo : L × I → TopJoin Bool L) := by
  refine Continuous.if_le ?_ ?_ (by fun_prop) continuous_const fun p hp ↦ ?_
  · exact continuous_mk.comp (continuous_const.prodMk (continuous_fst.prodMk
      ((continuous_projIcc (h := zero_le_one)).comp (by fun_prop))))
  · exact continuous_mk.comp (continuous_const.prodMk (continuous_fst.prodMk
      ((continuous_projIcc (h := zero_le_one)).comp (by fun_prop))))
  · rw [hp, projIcc_of_right_le _ (by norm_num), projIcc_of_right_le _ (by norm_num)]
    exact mk_one _ _ _

omit [TopologicalSpace L] in
public theorem quo_ht (b : Bool) (l : L) (t : I) : quo (l, ht b t) = mk b l t := by
  have h0 := t.property.1
  have h1 := t.property.2
  cases b
  · have h : ((ht false t : I) : ℝ) = t / 2 := rfl
    have h2 : (2 * ((ht false t : I) : ℝ)) = t := by rw [h]; ring
    refine (ite_eq_left (by change ((ht false t : I) : ℝ) ≤ _; rw [h]; linarith)).trans ?_
    change mk false l (projIcc 0 1 zero_le_one (2 * ((ht false t : I) : ℝ))) = _
    rw [h2, projIcc_val]
  · have h : ((ht true t : I) : ℝ) = 1 - t / 2 := rfl
    have h2 : (2 - 2 * ((ht true t : I) : ℝ)) = t := by rw [h]; ring
    by_cases h3 : (t : ℝ) = 1
    · obtain rfl : t = 1 := Subtype.ext h3
      rw [ht_one true false]
      have h4 : ((ht false 1 : I) : ℝ) = 1 / 2 := rfl
      refine (ite_eq_left h4.le).trans ?_
      change mk false l (projIcc 0 1 zero_le_one (2 * ((ht false 1 : I) : ℝ))) = _
      rw [projIcc_of_right_le _ (by rw [h4]; norm_num)]
      exact mk_one _ _ _
    · have h5 := lt_of_le_of_ne h1 h3
      refine (ite_eq_right (by change ¬ ((ht true t : I) : ℝ) ≤ _; rw [h]; linarith)).trans ?_
      change mk true l (projIcc 0 1 zero_le_one (2 - 2 * ((ht true t : I) : ℝ))) = _
      rw [h2, projIcc_val]

omit [TopologicalSpace L] in
public theorem quo_zero (l l' : L) : quo (l, 0) = quo (l', 0) := by
  rw [← ht_false_zero, quo_ht, quo_ht]
  exact mk_zero _ _ _

omit [TopologicalSpace L] in
public theorem quo_one (l l' : L) : quo (l, 1) = quo (l', 1) := by
  rw [← ht_true_zero, quo_ht, quo_ht]
  exact mk_zero _ _ _

/-- The homotopy extension property, with the homotopy. -/
theorem exists_homotopy [CompactSpace L] [MetrizableSpace L] (hY : NbhdExt Y) {F : Set L}
    (hF : IsClosed F) {H : L × I → Y} (hH : ContinuousOn H (F ×ˢ univ)) {G : L → Y}
    (hG : Continuous G) (h0 : ∀ x ∈ F, H (x, 0) = G x) :
    ∃ H' : L × I → Y, Continuous H' ∧ (∀ x, H' (x, 0) = G x) ∧
      ∀ x ∈ F, ∀ t, H' (x, t) = H (x, t) := by
  classical
  let f : L × I → Y := fun p ↦ if p.2 = 0 then G p.1 else H p
  have hfF : EqOn f H (F ×ˢ univ) := fun p hp ↦ by
    by_cases h : p.2 = 0
    · obtain ⟨x, t⟩ := p
      obtain rfl : t = 0 := h
      exact (ite_eq_left rfl).trans (h0 x hp.1).symm
    · exact ite_eq_right h
  have hf1 : EqOn f (fun p ↦ G p.1) (univ ×ˢ {0}) := fun p hp ↦ ite_eq_left hp.2
  have hA1 : IsClosed (F ×ˢ univ : Set (L × I)) := hF.prod isClosed_univ
  have hA2 : IsClosed (univ ×ˢ {0} : Set (L × I)) := isClosed_univ.prod isClosed_singleton
  have hf := (hH.congr hfF).union_of_isClosed
    ((hG.comp continuous_fst).continuousOn.congr hf1) hA1 hA2
  obtain ⟨H', hH', hH'f⟩ := exists_extension_of_homotopy hY (hA1.union hA2)
    (H := fun q : (L × I) × I ↦ f (q.1.1, q.1.2 * σ q.2)) (G := fun p : L × I ↦ G p.1) (by
      refine hf.comp (by fun_prop) ?_
      rintro ⟨⟨x, t⟩, s⟩ ⟨h | h, -⟩
      · exact Or.inl ⟨h.1, mem_univ _⟩
      · refine Or.inr ⟨mem_univ _, ?_⟩
        have ht : t = 0 := h.2
        simp [ht]) (hG.comp continuous_fst) (by
      rintro ⟨x, t⟩ -
      exact ite_eq_left (by simp))
  have h1 : ∀ p, p ∈ F ×ˢ univ ∪ univ ×ˢ {0} → H' p = f p := fun p hp ↦ by
    have := hH'f p hp
    simpa using this
  refine ⟨H', hH', fun x ↦ (h1 (x, 0) (Or.inr ⟨mem_univ _, rfl⟩)).trans (ite_eq_left rfl),
    fun x hx t ↦ ?_⟩
  exact (h1 _ (Or.inl ⟨hx, mem_univ _⟩)).trans (hfF ⟨hx, mem_univ _⟩)

/-- The first half of the unit interval, stretched. -/
noncomputable def p₁ (r : I) : I := projIcc 0 1 zero_le_one (2 * (r : ℝ))

/-- The second half of the unit interval, stretched and reversed. -/
noncomputable def p₂ (r : I) : I := projIcc 0 1 zero_le_one (2 - 2 * (r : ℝ))

/-- The quotient map is homotopic to a map which collapses a contractible set. -/
public theorem exists_collapse [CompactSpace L] [MetrizableSpace L]
    (hM : NbhdExt (TopJoin Bool L)) {A : Set L} (hA : IsClosed A) (v : L) {c : L × I → L}
    (hc : ContinuousOn c (A ×ˢ univ)) (hc0 : ∀ x ∈ A, c (x, 0) = x) (hc1 : ∀ x ∈ A, c (x, 1) = v) :
    ∃ H : (L × I) × I → TopJoin Bool L, Continuous H ∧ (∀ p, H (p, 0) = quo p) ∧
      (∀ l l' r, H ((l, 0), r) = H ((l', 0), r)) ∧ (∀ l l' r, H ((l, 1), r) = H ((l', 1), r)) ∧
      (∀ l, H ((l, 0), 1) = quo (v, 0)) ∧ (∀ l, H ((l, 1), 1) = quo (v, 0)) ∧
      ∀ l ∈ A, ∀ s, H ((l, s), 1) = quo (v, 0) := by
  classical
  have hp₁ : Continuous p₁ := (continuous_projIcc (h := zero_le_one)).comp (by fun_prop)
  have hp₂ : Continuous p₂ := (continuous_projIcc (h := zero_le_one)).comp (by fun_prop)
  have h10 : p₁ 0 = 0 := projIcc_of_le_left _ (by simp)
  have h11 : p₁ 1 = 1 := projIcc_of_right_le _ (by simp)
  have h20 : p₂ 0 = 1 := projIcc_of_right_le _ (by simp)
  have h21 : p₂ 1 = 0 := projIcc_of_le_left _ (by simp)
  have h12 : ∀ r, p₁ r = 1 ∨ p₂ r = 1 := fun r ↦
    (le_total (1 / 2 : ℝ) r).imp (fun h ↦ projIcc_of_right_le _ (by linarith))
      fun h ↦ projIcc_of_right_le _ (by linarith)
  let K : (L × I) × I → TopJoin Bool L := fun q ↦
    if q.1.1 ∈ A then quo (c (q.1.1, p₁ q.2), p₂ q.2 * q.1.2) else quo (v, p₂ q.2 * q.1.2)
  let E : Set (L × I) := {p | p.2 = 0 ∨ p.2 = 1}
  have hE : IsClosed E := (isClosed_eq continuous_snd continuous_const).union
    (isClosed_eq continuous_snd continuous_const)
  have hK1 : EqOn K (fun q ↦ quo (c (q.1.1, p₁ q.2), p₂ q.2 * q.1.2))
      ((Prod.fst ⁻¹' A) ×ˢ univ) := fun q hq ↦ ite_eq_left hq.1
  have hK2 : EqOn K (fun q ↦ quo (v, p₂ q.2 * q.1.2)) (E ×ˢ univ) := by
    rintro ⟨⟨l, s⟩, r⟩ ⟨hs, -⟩
    by_cases hl : l ∈ A
    · refine (ite_eq_left hl).trans ?_
      change quo (c (l, p₁ r), p₂ r * s) = quo (v, p₂ r * s)
      rcases hs with rfl | rfl
      · rw [mul_zero]
        exact quo_zero _ _
      · rw [mul_one]
        rcases h12 r with h | h
        · rw [h, hc1 l hl]
        · rw [h]
          exact quo_one _ _
    · exact ite_eq_right hl
  have hK : ContinuousOn K ((Prod.fst ⁻¹' A ∪ E) ×ˢ univ) := by
    rw [union_prod]
    refine ContinuousOn.union_of_isClosed (ContinuousOn.congr ?_ hK1)
      (ContinuousOn.congr ?_ hK2) ((hA.preimage continuous_fst).prod isClosed_univ)
      (hE.prod isClosed_univ)
    · refine continuous_quo.comp_continuousOn (ContinuousOn.prodMk (hc.comp (by fun_prop) ?_)
        (by fun_prop))
      exact fun q hq ↦ ⟨hq.1, mem_univ _⟩
    · exact (continuous_quo.comp (by fun_prop)).continuousOn
  obtain ⟨H, hH, hH0, hHK⟩ := exists_homotopy hM ((hA.preimage continuous_fst).union hE) hK
    continuous_quo fun p hp ↦ by
      by_cases hl : p.1 ∈ A
      · refine (ite_eq_left hl).trans ?_
        change quo (c (p.1, p₁ 0), p₂ 0 * p.2) = quo p
        rw [h10, h20, hc0 _ hl, one_mul]
      · refine (ite_eq_right hl).trans ?_
        change quo (v, p₂ 0 * p.2) = quo p
        rw [h20, one_mul]
        obtain ⟨l, s⟩ := p
        rcases hp with hp | rfl | rfl
        exacts [(hl hp).elim, quo_zero _ _, quo_one _ _]
  have hE0 : ∀ l r, H ((l, 0), r) = quo (v, 0) := fun l r ↦ by
    rw [hHK _ (Or.inr (Or.inl rfl)) r, hK2 ⟨Or.inl rfl, mem_univ _⟩]
    simp
  have hE1 : ∀ l r, H ((l, 1), r) = quo (v, p₂ r) := fun l r ↦ by
    rw [hHK _ (Or.inr (Or.inr rfl)) r, hK2 ⟨Or.inr rfl, mem_univ _⟩]
    simp
  refine ⟨H, hH, hH0, fun l l' r ↦ (hE0 l r).trans (hE0 l' r).symm,
    fun l l' r ↦ (hE1 l r).trans (hE1 l' r).symm, fun l ↦ hE0 l 1, fun l ↦ ?_, fun l hl s ↦ ?_⟩
  · rw [hE1, h21]
  · rw [hHK _ (Or.inl hl),
      hK1 (show ((l, s), (1 : I)) ∈ (Prod.fst ⁻¹' A) ×ˢ univ from ⟨hl, mem_univ _⟩)]
    change quo (c (l, p₁ 1), p₂ 1 * s) = _
    rw [h11, h21, hc1 l hl, zero_mul]

end TopologyByExample.OpenProblems.Resolved.SuspCoord
