/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomSouslin.Tree
import Mathlib.Algebra.BigOperators.Field
import all TopologyByExample.Forcing.RandomSouslin.Unbounded

/-!
# Large values of a forced Souslin relation

Let a poset be represented by sets of positive measure, and let a condition `p₀` force a relation
on `ω₁` to be a Souslin relation. Let `f` and `g` be functions on `ω₁` in the model, with `f`
tending to infinity on an unbounded set `J`, and let `U` be a uniform ultrafilter in the model.
It is impossible that for each `ξ` in `J` and `U`-almost all `η` the relation of `f ξ` and `g η`
is forced by a condition of measure bounded below.

Otherwise a density argument gives for each `ξ` in `J` a condition `q` such that for each stronger
`q'` and `U`-almost all `η` a fixed proportion of `q'` forces the relation. A generic filter
contains such conditions for unboundedly many `ξ`. So some condition forces that many of the
points `f ξ` are pairwise unrelated, and for some `η` a fixed proportion of it forces each of them
to be related to `g η`. These parts are disjoint, since the predecessors of `g η` are related.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.Forcing

open TransitiveModel MeasureTheory

/-- Of uncountably many indexed conditions of a ccc poset uncountably many are compatible with
each condition below some fixed one. -/
theorem HasCCC.exists_below_cofinal {M : Set ZFSet.{u}} [TransitiveModel M] {P : ForcingPoset M}
    (hP : HasCCC M P) {Z : ZFSet.{u}} (hZ : Z ∈ M)
    (hu : ∀ γ ∈ aleph1In M, ∃ ξ ∈ aleph1In M, ∃ p ∈ P.P, γ ∈ ξ ∧ ZFSet.pair ξ p ∈ Z) :
    ∃ q ∈ P.P, ∀ r, P.Le r q → ∀ γ ∈ aleph1In M, ∃ ξ ∈ aleph1In M, γ ∈ ξ ∧
      ∃ p ∈ P.P, ZFSet.pair ξ p ∈ Z ∧ ∃ s, P.Le s r ∧ P.Le s p := by
  let w := aleph1In M
  have hw : w ∈ M := aleph1In_mem
  -- `T q γ`: no condition with index above `γ` is compatible with `q`
  let T (q γ : ZFSet.{u}) := ∀ ξ ∈ w, γ ∈ ξ → ∀ p ∈ P.P, ZFSet.pair ξ p ∈ Z → ∀ r ∈ P.P,
    ZFSet.pair r q ∈ P.le → ¬ ZFSet.pair r p ∈ P.le
  have hTd : Definable2 M T := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ ξ ∈ ρ 2, ρ 1 ∈ ξ → ∀ p ∈ ρ 3,
        ZFSet.pair ξ p ∈ ρ 4 → ∀ r ∈ ρ 3, ZFSet.pair r (ρ 0) ∈ ρ 5 →
          ¬ ZFSet.pair r p ∈ ρ 5) :=
      PureDelta0.ball 2 ((PureDelta0.mem 2 0).imp (PureDelta0.ball 4
        ((PureDelta0.pair_mem 1 0 6).imp (PureDelta0.ball 5 ((PureDelta0.pair_mem 0 3 8).imp
          (PureDelta0.pair_mem 0 1 8).not)))))
    exact (h.toDefinable2 (M := M) [w, P.P, Z, P.le]
      (by simp [hw, hZ, P.P_mem, P.le_mem])).of_iff fun _ _ ↦ Iff.rfl
  let D := ZFSet.sep (fun q ↦ ∃ γ ∈ w, T q γ) P.P
  have hD : D ∈ M := sep_mem_of_definable
    ((DefinablePred.bex_const trans hw (hTd.reindex (fun | 0 => 1 | _ => 0))).of_iff
      fun _ _ ↦ Iff.rfl) P.P_mem
  by_contra hno
  push Not at hno
  have hden (q : ZFSet.{u}) (hq : q ∈ P.P) : ∃ r ∈ P.P, P.Le r q ∧ r ∈ D := by
    obtain ⟨r, hrq, γ, hγ, h⟩ := hno q hq
    exact ⟨r, hrq.mem_left, hrq, ZFSet.mem_sep.mpr ⟨hrq.mem_left, γ, hγ,
      fun ξ hξ hγξ p hp hpZ s _ hsr hsp ↦ h ξ hξ hγξ p hp hpZ s hsr hsp⟩⟩
  obtain ⟨A, hA, hAD, hmax⟩ := exists_max_antichain_in_subset P hD ZFSet.sep_subset
  obtain ⟨hAM, ha⟩ := (mem_antichainsIn P).mp hA
  obtain ⟨α, hα, hb⟩ := exists_countable_bound hAM (hP A hAM ha) hTd fun a h ↦
    (ZFSet.mem_sep.mp (hAD h)).2
  obtain ⟨ξ, hξ, p, hp, hαξ, hpZ⟩ := hu α hα
  obtain ⟨r, hr, hrp, hrD⟩ := hden p hp
  obtain ⟨a, haA, s, hs, hsr, hsa⟩ := hmax r hrD
  obtain ⟨γ, hγ, hT⟩ := hb a haA
  exact hT ξ hξ (mem_aleph1In_trans hξ hγ hαξ) p hp hpZ s hs hsa (P.le_trans hsr hrp)

namespace MeasureRep

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} (m : MeasureRep.{u, v} M.carrier P)
include m

/-- Comparison of fixed multiples of the measures of two conditions is definable. -/
theorem definable_le (A B : ℕ) : Definable2 M.carrier (fun p q ↦ p ∈ P.P ∧ q ∈ P.P ∧
    (A : ℝ) * m.μ.real (m.c p) ≤ B * m.μ.real (m.c q)) := by
  have hn (n : ℕ) : zfNat.{u} n ∈ M.carrier := trans omega_mem (zfNat_mem_omega n)
  have h := (((m.compare B).reindex (fun | 0 => 2 | 1 => 3 | 2 => 0 | n => 1)).spec
    (hn A)).spec (hn 1)
  refine h.of_iff fun ρ _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
  constructor
  · rintro ⟨a, b, ha, hb, h⟩
    obtain rfl := zfNat_injective ha
    obtain rfl := zfNat_injective hb
    simpa using h
  · exact fun h ↦ ⟨A, 1, rfl, rfl, by simpa using h⟩

/-- Finitely many regular sets can be avoided below a condition with little loss of measure. -/
theorem exists_le_perp {ι : Type*} {S : ι → ZFSet.{u} → Prop} (hS : ∀ i, IsRegularSet P (S i))
    (Z : Finset ι) {p : ZFSet.{u}} (hp : p ∈ P.P) {t : ℝ} (ht : 0 ≤ t)
    (h : t < m.μ.real (m.c p \ ⋃ i ∈ Z, m.event (S i))) :
    ∃ q, P.Le q p ∧ (∀ i ∈ Z, Perp P (S i) q) ∧ t < m.μ.real (m.c q) := by
  induction Z using Finset.cons_induction generalizing p with
  | empty => exact ⟨p, .refl hp, by simp, by simpa using h⟩
  | cons i Z hi ih =>
    let B := ⋃ i ∈ Z, m.event (S i)
    have he : m.c p \ ⋃ j ∈ Finset.cons i Z hi, m.event (S j) = (m.c p \ m.event (S i)) \ B := by
      ext x
      simp only [B, Finset.mem_cons, Set.mem_sdiff, Set.mem_iUnion, not_exists]
      constructor
      · exact fun ⟨h1, h2⟩ ↦ ⟨⟨h1, h2 i (.inl rfl)⟩, fun j hj ↦ h2 j (.inr hj)⟩
      · rintro ⟨⟨h1, h2⟩, h3⟩
        exact ⟨h1, fun j hj ↦ hj.elim (fun h ↦ h ▸ h2) (h3 j)⟩
    rw [he] at h
    have h0 : 0 < m.μ.real (m.c p \ m.event (S i)) :=
      ht.trans_lt (h.trans_le (measureReal_mono Set.sdiff_subset))
    obtain ⟨r, hrp, hr, hε⟩ := m.exists_approx_perp (hS i) hp h0 (sub_pos.mpr h)
    have h1 : t < m.μ.real (m.c r \ B) := by
      have : m.μ.real ((m.c p \ m.event (S i)) \ B) ≤ m.μ.real (m.c r \ B) +
          m.μ.real ((m.c p \ m.event (S i)) \ m.c r) := by
        refine (measureReal_mono fun x hx ↦ ?_).trans (measureReal_union_le _ _)
        by_cases hxr : x ∈ m.c r
        · exact .inl ⟨hxr, hx.2⟩
        · exact .inr ⟨hx.1, hxr⟩
      linarith
    obtain ⟨q, hqr, hq, h⟩ := ih hrp.mem_left h1
    refine ⟨q, hqr.trans hrp, fun j hj ↦ ?_, h⟩
    rcases Finset.mem_cons.mp hj with rfl | hj
    · exact (hS j).perp.down _ _ hqr hr
    · exact hq j hj

/-- A regular set meeting a condition in measure `t > 0` has a member below the condition of
measure above `t / 2`. -/
theorem exists_le_half {S : ZFSet.{u} → Prop} (hS : IsRegularSet P S) {p : ZFSet.{u}}
    (hp : p ∈ P.P) (h : 0 < m.μ.real (m.c p ∩ m.event S)) :
    ∃ r, P.Le r p ∧ S r ∧ m.μ.real (m.c p ∩ m.event S) / 2 < m.μ.real (m.c r) := by
  obtain ⟨r, hrp, hr, hε⟩ := m.exists_approx hS hp h (half_pos h)
  refine ⟨r, hrp, hr, ?_⟩
  have : m.μ.real (m.c p ∩ m.event S) ≤ m.μ.real (m.c r) +
      m.μ.real ((m.c p ∩ m.event S) \ m.c r) := by
    refine (measureReal_mono fun x hx ↦ ?_).trans (measureReal_union_le _ _)
    by_cases hxr : x ∈ m.c r
    · exact .inl hxr
    · exact .inr ⟨hx, hxr⟩
  linarith

/-- The measures of almost disjoint subsets of a set add up to at most its measure. -/
theorem sum_le {ι : Type*} (F : Finset ι) (d : ι → ZFSet.{u}) (hd : ∀ i ∈ F, d i ∈ P.P)
    (h : ∀ i ∈ F, ∀ j ∈ F, i ≠ j → m.μ.real (m.c (d i) ∩ m.c (d j)) = 0) {T : Set m.X}
    (hT : ∀ i ∈ F, m.c (d i) ⊆ T) : ∑ i ∈ F, m.μ.real (m.c (d i)) ≤ m.μ.real T := by
  rw [← measureReal_biUnion_finset₀ (fun i hi j hj hij ↦
    (measureReal_eq_zero_iff).mp (h i hi j hj hij))
    (fun i hi ↦ (m.meas _ (hd i hi)).nullMeasurableSet)]
  exact measureReal_mono (Set.iUnion₂_subset hT)

end MeasureRep

/-- The condition `p₀` forces a relation, decided by the set `E` of the model, to be a Souslin
relation on `ω₁`. -/
structure IsForcedRelation (M : CTM.{u}) (P : ForcingPoset M.carrier) (p₀ E : ZFSet.{u}) :
    Prop where
  /-- The condition belongs to the poset. -/
  mem_P : p₀ ∈ P.P
  /-- The name belongs to the model. -/
  mem : E ∈ M.carrier
  /-- The conditions forcing a given pair into the relation form a regular set. -/
  regular : ∀ z, IsRegularSet P fun p ↦ ZFSet.pair p z ∈ E
  /-- The condition forces that the relation is a Souslin relation. -/
  souslin : ∀ G (hG : IsGeneric P G), p₀ ∈ G → IsSouslinRelation (M.extend P hG).carrier
    (fun a b ↦ ∃ p ∈ G, ZFSet.pair p (ZFSet.pair a b) ∈ E)

section Cross

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} (m : MeasureRep.{u, v} M.carrier P)
  {p₀ E f g J U : ZFSet.{u}}

/-- The condition `p` forces the relation of `f ξ` and `g η`. -/
private def Cr (W E f g p ξ η : ZFSet.{u}) : Prop :=
  ∃ z ∈ ZFSet.prod W W, ZFSet.pair p z ∈ E ∧ ∃ a ∈ W, ∃ b ∈ W, z = ZFSet.pair a b ∧
    ZFSet.pair ξ a ∈ f ∧ ZFSet.pair η b ∈ g

private theorem definable3_cr {W : ZFSet.{u}} (hW : W ∈ M.carrier) (hE : E ∈ M.carrier)
    (hf : f ∈ M.carrier) (hg : g ∈ M.carrier) : Definable3 M.carrier (Cr W E f g) := by
  have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ z ∈ ρ 3, ZFSet.pair (ρ 0) z ∈ ρ 4 ∧
      ∃ a ∈ ρ 5, ∃ b ∈ ρ 5, z = ZFSet.pair a b ∧ ZFSet.pair (ρ 1) a ∈ ρ 6 ∧
        ZFSet.pair (ρ 2) b ∈ ρ 7) :=
    PureDelta0.bex 3 ((PureDelta0.pair_mem 1 0 5).and (PureDelta0.bex 6 (PureDelta0.bex 7
      ((PureDelta0.isPair 1 0 2).and ((PureDelta0.pair_mem 4 1 9).and
        (PureDelta0.pair_mem 5 0 10))))))
  exact (h.toDefinable3 (M := M.carrier) [ZFSet.prod W W, E, W, f, g]
    (by simp [prod_mem hW hW, hE, hW, hf, hg])).of_iff fun _ _ ↦ Iff.rfl

private theorem cr_iff {W : ZFSet.{u}} (hf : ZFSet.IsFunc W W f) (hg : ZFSet.IsFunc W W g)
    {p ξ η : ZFSet.{u}} (hξ : ξ ∈ W) (hη : η ∈ W) :
    Cr W E f g p ξ η ↔ ZFSet.pair p (ZFSet.pair (apply f ξ) (apply g η)) ∈ E := by
  have h1 := pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hξ)
  have h2 := pair_apply_mem (isFunction_of_isFunc hg) ((dom_eq_of_isFunc hg).symm ▸ hη)
  have h3 := (ZFSet.pair_mem_prod.mp (hf.1 h1)).2
  have h4 := (ZFSet.pair_mem_prod.mp (hg.1 h2)).2
  constructor
  · rintro ⟨_, -, h, a, -, b, -, rfl, ha, hb⟩
    rwa [apply_eq_of_mem (isFunction_of_isFunc hf) ha,
      apply_eq_of_mem (isFunction_of_isFunc hg) hb]
  · exact fun h ↦ ⟨_, ZFSet.pair_mem_prod.mpr ⟨h3, h4⟩, h, _, h3, _, h4, rfl, h1, h2⟩

/-- A proportion `1 / R` of `q` forces the relation of `f ξ` and `g η`. -/
private def Part (E f g : ZFSet.{u}) (R : ℕ) (q ξ η : ZFSet.{u}) : Prop :=
  ∃ r ∈ P.P, P.Le r q ∧ Cr (aleph1In M.carrier) E f g r ξ η ∧
    q ∈ P.P ∧ r ∈ P.P ∧ ((1 : ℕ) : ℝ) * m.μ.real (m.c q) ≤ R * m.μ.real (m.c r)

/-- A proportion `1 / R` of `q` forces the relation of `f ξ` and `g η` for almost all `η`. -/
private def Most (E f g U : ZFSet.{u}) (R : ℕ) (q ξ : ZFSet.{u}) : Prop :=
  ∃ V ∈ U, ∀ η ∈ V, Part m E f g R q ξ η

private theorem definable3_part (hE : E ∈ M.carrier) (hf : f ∈ M.carrier) (hg : g ∈ M.carrier)
    (R : ℕ) : Definable3 M.carrier (Part m E f g R) :=
  (DefinablePred.bex_const trans P.P_mem ((P.delta0_le 0 1).toDefinable.and
    (((definable3_cr aleph1In_mem hE hf hg).reindex (fun | 0 => 0 | 1 => 2 | _ => 3)).and
      ((m.definable_le 1 R).reindex (fun | 0 => 1 | _ => 0))))).of_iff fun _ _ ↦ Iff.rfl

private theorem definable2_most (hE : E ∈ M.carrier) (hf : f ∈ M.carrier) (hg : g ∈ M.carrier)
    (hU : U ∈ M.carrier) (R : ℕ) : Definable2 M.carrier (Most m E f g U R) :=
  (DefinablePred.bex_const trans hU (DefinablePred.ball trans 0
    ((definable3_part m hE hf hg R).reindex (fun | 0 => 2 | 1 => 3 | _ => 0)))).of_iff
      fun _ _ ↦ Iff.rfl

/-- A proportion `1 / R` of each condition below `q ≤ p₀` forces the relation of `f ξ` and `g η`
for almost all `η`. -/
private def Hered (p₀ E f g U : ZFSet.{u}) (R : ℕ) (ξ q : ZFSet.{u}) : Prop :=
  P.Le q p₀ ∧ ∀ q' ∈ P.P, P.Le q' q → Most m E f g U R q' ξ

private theorem exists_hered (h₀ : IsForcedRelation M P p₀ E) (hf : f ∈ M.carrier)
    (hff : ZFSet.IsFunc (aleph1In M.carrier) (aleph1In M.carrier) f) (hg : g ∈ M.carrier)
    (hgf : ZFSet.IsFunc (aleph1In M.carrier) (aleph1In M.carrier) g)
    (hU : IsUniformUltrafilterIn M.carrier U) {R R' : ℕ}
    (hR : R * 2 < R' * m.μ.real (m.c p₀)) {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In M.carrier)
    (h : Most m E f g U R p₀ ξ) : ∃ q, Hered m p₀ E f g U R' ξ q := by
  classical
  by_contra hno
  simp only [Hered, not_exists, not_and] at hno
  push Not at hno
  have hξM : ξ ∈ M.carrier := M.model.trans aleph1In_mem hξ
  have hpos := m.pos p₀ h₀.mem_P
  have hR' : (0 : ℝ) < R' := by
    by_contra h
    have : (R' : ℝ) = 0 := le_antisymm (not_lt.mp h) (Nat.cast_nonneg _)
    rw [this, zero_mul] at hR
    exact absurd hR (not_lt.mpr (by positivity))
  let D (q : ZFSet.{u}) := (¬ P.Compat q p₀) ∨ (P.Le q p₀ ∧ ¬ Most m E f g U R' q ξ)
  have hD : Definable1 M.carrier D := by
    have hp₀M := M.model.trans P.P_mem h₀.mem_P
    have h1 : Definable1 M.carrier (fun q ↦ P.Compat q p₀) :=
      ((P.delta0_compat 1 0).toDefinable.spec hp₀M).of_iff fun _ _ ↦ Iff.rfl
    have h2 : Definable1 M.carrier (fun q ↦ P.Le q p₀) :=
      ((P.delta0_le 1 0).toDefinable.spec hp₀M).of_iff fun _ _ ↦ Iff.rfl
    have h3 : Definable1 M.carrier (fun q ↦ Most m E f g U R' q ξ) :=
      (((definable2_most m h₀.mem hf hg hU.mem R').reindex (fun | 0 => 1 | _ => 0)).spec
        hξM).of_iff fun _ _ ↦ Iff.rfl
    exact (h1.not.or (h2.and h3.not)).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨Q, hQ, hQd, hε⟩ := m.exhaust_dense hD (fun p hp ↦ by
    by_cases hc : P.Compat p p₀
    · obtain ⟨r, -, hrp, hr₀⟩ := hc
      obtain ⟨q, -, hqr, hq⟩ := hno r hr₀
      exact ⟨q, hqr.trans hrp, .inr ⟨hqr.trans hr₀, hq⟩⟩
    · exact ⟨p, .refl hp, .inl hc⟩) (one_div_pos.mpr hR')
  -- `N q`: the points `η` for which a proportion of `q` does not force the relation
  let N (q : ZFSet.{u}) := ZFSet.sep (fun η ↦ ¬ Part m E f g R' q ξ η) (aleph1In M.carrier)
  let Q₁ := Q.filter fun q ↦ ¬ Most m E f g U R' q ξ
  have hN (q : ZFSet.{u}) (hq : q ∈ Q₁) : N q ∈ U := by
    obtain ⟨hq, hm⟩ := Finset.mem_filter.mp hq
    have hd : Definable1 M.carrier (fun η ↦ Part m E f g R' q ξ η) :=
      (((definable3_part m h₀.mem hf hg R').spec
        (M.model.trans P.P_mem (hQ q hq).1)).spec hξM).of_iff fun _ _ ↦ Iff.rfl
    refine (hU.ultra (N q) (sep_mem_of_definable (hd.not.of_iff fun _ _ ↦ Iff.rfl) aleph1In_mem)
      ZFSet.sep_subset).resolve_right fun h ↦ hm ⟨_, h, fun η hη ↦ ?_⟩
    obtain ⟨hη, hη'⟩ := ZFSet.mem_sdiff.mp hη
    by_contra hp
    exact hη' (ZFSet.mem_sep.mpr ⟨hη, hp⟩)
  obtain ⟨V, hV, hVp⟩ := h
  obtain ⟨η, hη, -, hηF⟩ := hU.exists_common (insert V (Q₁.image N)) id (fun A hA ↦ by
    rcases Finset.mem_insert.mp hA with rfl | hA
    · exact hV
    · obtain ⟨q, hq, rfl⟩ := Finset.mem_image.mp hA
      exact hN q hq) omega_mem_aleph1In
  obtain ⟨r, hr, hr₀, hrc, -, -, hrm⟩ := hVp η (hηF V (Finset.mem_insert_self _ _))
  have hrE := (cr_iff hff hgf hξ hη).mp hrc
  -- each `q` in `Q` meets `r` in a small part of `q`
  have hsmall (q : ZFSet.{u}) (hq : q ∈ Q) :
      m.μ.real (m.c r ∩ m.c q) ≤ m.μ.real (m.c q) / R' := by
    by_cases h0 : 0 < m.μ.real (m.c r ∩ m.c q)
    swap
    · exact (not_lt.mp h0).trans (div_nonneg measureReal_nonneg hR'.le)
    obtain ⟨t, htr, htq, ht⟩ := m.inter r hr q (hQ q hq).1 h0
    have hq₁ : q ∈ Q₁ := by
      refine Finset.mem_filter.mpr ⟨hq, ?_⟩
      rcases (hQ q hq).2 with h | h
      · exact (h ⟨t, htr.mem_left, htq, htr.trans hr₀⟩).elim
      · exact h.2
    have hp := (ZFSet.mem_sep.mp (show η ∈ N q from hηF (N q)
      (Finset.mem_insert_of_mem (Finset.mem_image_of_mem _ hq₁)))).2
    rw [← ht, le_div_iff₀ hR', mul_comm]
    by_contra h
    refine hp ⟨t, htr.mem_left, htq, (cr_iff hff hgf hξ hη).mpr ((h₀.regular _).down _ _ htr hrE),
      (hQ q hq).1, htr.mem_left, ?_⟩
    rw [Nat.cast_one, one_mul]
    exact (not_le.mp h).le
  have hle : m.μ.real (m.c r) ≤ 1 / R' + 1 / R' := by
    calc _ ≤ m.μ.real ((⋃ q ∈ Q, m.c q)ᶜ ∪ ⋃ q ∈ Q, m.c r ∩ m.c q) := by
          refine measureReal_mono (fun x hx ↦ ?_) (measure_ne_top _ _)
          by_cases hxQ : x ∈ ⋃ q ∈ Q, m.c q
          · obtain ⟨q, hq, hxq⟩ := Set.mem_iUnion₂.mp hxQ
            exact .inr (Set.mem_iUnion₂.mpr ⟨q, hq, hx, hxq⟩)
          · exact .inl hxQ
      _ ≤ _ := measureReal_union_le _ _
      _ ≤ 1 / R' + ∑ q ∈ Q, m.μ.real (m.c r ∩ m.c q) :=
        add_le_add hε.le (measureReal_biUnion_finset_le _ _)
      _ ≤ 1 / R' + ∑ q ∈ Q, m.μ.real (m.c q) / R' := by
        gcongr with q hq
        exact hsmall q hq
      _ ≤ _ := by
        rw [← Finset.sum_div]
        gcongr
        refine (m.sum_le Q id (fun q hq ↦ (hQ q hq).1) hQd (T := Set.univ)
          fun _ _ ↦ Set.subset_univ _).trans ?_
        simp
  rw [Nat.cast_one, one_mul] at hrm
  have h1 : R' * m.μ.real (m.c p₀) ≤ R' * (R * m.μ.real (m.c r)) :=
    mul_le_mul_of_nonneg_left hrm hR'.le
  have h2 : R' * m.μ.real (m.c r) ≤ 2 := by
    calc _ ≤ (R' : ℝ) * (1 / R' + 1 / R') := mul_le_mul_of_nonneg_left hle hR'.le
      _ = 2 := by field_simp; norm_num
  have h3 : (R : ℝ) * (R' * m.μ.real (m.c r)) ≤ R * 2 := by gcongr
  linarith

/-- The relation of `f ξ` and `g η` cannot have measure bounded below for almost all pairs. -/
theorem IsForcedRelation.false_of_large (h₀ : IsForcedRelation M P p₀ E)
    (hP : HasCCC M.carrier P) (hf : f ∈ M.carrier)
    (hff : ZFSet.IsFunc (aleph1In M.carrier) (aleph1In M.carrier) f) (hg : g ∈ M.carrier)
    (hgf : ZFSet.IsFunc (aleph1In M.carrier) (aleph1In M.carrier) g)
    (hU : IsUniformUltrafilterIn M.carrier U) (hJ : J ∈ M.carrier)
    (hJs : J ⊆ aleph1In M.carrier) (hJu : IsCofinalAleph1In M.carrier J)
    (hfJ : ∀ γ ∈ aleph1In M.carrier, ∃ δ ∈ aleph1In M.carrier, ∀ ξ ∈ J, δ ∈ ξ → γ ∈ apply f ξ)
    (R : ℕ) (h : ∀ ξ ∈ J, ∃ V ∈ U, ∀ η ∈ V, ∃ r, P.Le r p₀ ∧
      ZFSet.pair r (ZFSet.pair (apply f ξ) (apply g η)) ∈ E ∧
        m.μ.real (m.c p₀) ≤ R * m.μ.real (m.c r)) : False := by
  classical
  let W := aleph1In M.carrier
  have hW : W ∈ M.carrier := aleph1In_mem
  have hfi := isFunction_of_isFunc hff
  have hpos := m.pos p₀ h₀.mem_P
  obtain ⟨R', hR'⟩ := exists_nat_gt (R * 2 / m.μ.real (m.c p₀))
  rw [div_lt_iff₀ hpos] at hR'
  have hZ₁ (ξ : ZFSet.{u}) (hξ : ξ ∈ J) : ∃ q, Hered m p₀ E f g U R' ξ q := by
    obtain ⟨V, hV, h⟩ := h ξ hξ
    refine exists_hered m h₀ hf hff hg hgf hU hR' (hJs hξ) ⟨V, hV, fun η hη ↦ ?_⟩
    obtain ⟨r, hr₀, hr, hm⟩ := h η hη
    exact ⟨r, hr₀.mem_left, hr₀, (cr_iff hff hgf (hJs hξ) (hU.subset V hV hη)).mpr hr, h₀.mem_P,
      hr₀.mem_left, by rwa [Nat.cast_one, one_mul]⟩
  have hHd : Definable2 M.carrier (Hered m p₀ E f g U R') := by
    have h1 : Definable2 M.carrier (fun _ q ↦ P.Le q p₀) :=
      ((P.delta0_le 2 0).toDefinable.spec (M.model.trans P.P_mem h₀.mem_P)).of_iff
        fun _ _ ↦ Iff.rfl
    exact (h1.and (DefinablePred.ball_const trans P.P_mem ((P.delta0_le 0 2).toDefinable.imp
      ((definable2_most m h₀.mem hf hg hU.mem R').reindex (fun | 0 => 0 | _ => 1))))).of_iff
        fun _ _ ↦ Iff.rfl
  let Z := ZFSet.pairSep (Hered m p₀ E f g U R') J P.P
  have hZ : Z ∈ M.carrier := pairSep_mem hHd hJ P.P_mem
  have hZm {ξ q : ZFSet.{u}} : ZFSet.pair ξ q ∈ Z ↔ ξ ∈ J ∧ q ∈ P.P ∧ Hered m p₀ E f g U R' ξ q :=
    pair_mem_pairSep
  have hZd {ξ q r : ZFSet.{u}} (h : ZFSet.pair ξ q ∈ Z) (hr : P.Le r q) : ZFSet.pair ξ r ∈ Z := by
    obtain ⟨h1, -, h2, h3⟩ := hZm.mp h
    exact hZm.mpr ⟨h1, hr.mem_left, hr.trans h2, fun q' hq' h ↦ h3 q' hq' (h.trans hr)⟩
  obtain ⟨q₀, hq₀, hbelow⟩ := hP.exists_below_cofinal hZ fun γ hγ ↦ by
    obtain ⟨ξ, hξ, hγξ⟩ := hJu γ hγ
    obtain ⟨q, hq⟩ := hZ₁ ξ hξ
    exact ⟨ξ, hJs hξ, q, hq.1.mem_left, hγξ, hZm.mpr ⟨hξ, hq.1.mem_left, hq⟩⟩
  obtain ⟨ξ₀, _, _, p, _, hpZ, q₁, hq₁₀, hq₁p⟩ :=
    hbelow q₀ (.refl hq₀) _ omega_mem_aleph1In
  have hq₁ : P.Le q₁ p₀ := hq₁p.trans (hZm.mp hpZ).2.2.1
  obtain ⟨G, hG, hqG⟩ := exists_generic M P hq₁.mem_left
  have hG₀ := hG.upward hqG h₀.mem_P hq₁
  have hcof (γ : ZFSet.{u}) (hγ : γ ∈ W) : ∃ q ∈ G, ∃ ξ ∈ J, γ ∈ ξ ∧ ZFSet.pair ξ q ∈ Z := by
    have hd : Definable1 M.carrier (fun q ↦ ∃ ξ ∈ J, γ ∈ ξ ∧ ZFSet.pair ξ q ∈ Z) := by
      have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ ξ ∈ ρ 1, ρ 2 ∈ ξ ∧
          ZFSet.pair ξ (ρ 0) ∈ ρ 3) :=
        PureDelta0.bex 1 ((PureDelta0.mem 3 0).and (PureDelta0.pair_mem 0 1 4))
      exact (h.toDefinable1 (M := M.carrier) [J, γ, Z]
        (by simp [hJ, hZ, M.model.trans hW hγ])).of_iff fun _ _ ↦ Iff.rfl
    obtain ⟨q, hq, h, -⟩ := hG.meets_definable_denseBelow hqG hd fun r _ hr ↦ by
      obtain ⟨ξ, -, hγξ, p, -, hpZ, s, hsr, hsp⟩ := hbelow r (hr.trans hq₁₀) γ hγ
      exact ⟨s, hsr.mem_left, hsr, ξ, (hZm.mp hpZ).1, hγξ, hZd hpZ hsp⟩
    exact ⟨q, hq, h⟩
  -- the values of `f` at the points with a condition in the generic filter
  let N := (M.extend P hG).carrier
  have hsub : M.carrier ⊆ N := subset_genericExtension P hG.one_mem
  have hgen : genericSet P G ∈ N := genericSet_mem_genericExtension P hG.toIsFilter
  let Y := ZFSet.sep (fun ζ ↦ ∃ ξ ∈ J, ZFSet.pair ξ ζ ∈ f ∧ ∃ q ∈ genericSet P G,
    ZFSet.pair ξ q ∈ Z) W
  have hY : Y ∈ N := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ ξ ∈ ρ 1, ZFSet.pair ξ (ρ 0) ∈ ρ 2 ∧
        ∃ q ∈ ρ 3, ZFSet.pair ξ q ∈ ρ 4) :=
      PureDelta0.bex 1 ((PureDelta0.pair_mem 0 1 3).and (PureDelta0.bex 4
        (PureDelta0.pair_mem 1 0 6)))
    exact sep_mem_of_definable ((h.toDefinable1 (M := N) [J, f, genericSet P G, Z]
      (by simp [hsub hJ, hsub hf, hsub hZ, hgen])).of_iff fun _ _ ↦ Iff.rfl) (hsub hW)
  have hw : aleph1In N = W := ccc_aleph1In_eq M P hP hG
  have hYu : IsCofinalAleph1In N Y := by
    intro γ hγ
    rw [hw] at hγ
    obtain ⟨δ, hδ, h⟩ := hfJ γ hγ
    obtain ⟨q, hq, ξ, hξ, hδξ, hqZ⟩ := hcof δ hδ
    have hp := pair_apply_mem hfi ((dom_eq_of_isFunc hff).symm ▸ hJs hξ)
    exact ⟨_, ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (hff.1 hp)).2, ξ, hξ, hp, q,
      (mem_genericSet hG.subset).mpr hq, hqZ⟩, h ξ hξ hδξ⟩
  obtain ⟨a, haY, ha⟩ := (h₀.souslin G hG hG₀).exists_seq Y hY
    (hw.symm ▸ ZFSet.sep_subset) hYu (R' + 1)
  have hex (i : ℕ) : ∃ ξ q, i < R' + 1 → ξ ∈ J ∧ apply f ξ = a i ∧ q ∈ G ∧ ZFSet.pair ξ q ∈ Z := by
    by_cases hi : i < R' + 1
    · obtain ⟨-, ξ, hξ, hξa, q, hq, h⟩ := ZFSet.mem_sep.mp (haY i hi)
      exact ⟨ξ, q, fun _ ↦ ⟨hξ, apply_eq_of_mem hfi hξa, (mem_genericSet hG.subset).mp hq, h⟩⟩
    · exact ⟨∅, ∅, fun h ↦ (hi h).elim⟩
  choose x d hx using hex
  -- one condition in `G` below all of these which forces the points to be unrelated
  have hfin (F : Finset (ℕ × ℕ)) (hF : ∀ i ∈ F, i.1 < i.2 ∧ i.2 < R' + 1) : ∃ q ∈ G,
      P.Le q p₀ ∧ ∀ i ∈ F, P.Le q (d i.1) ∧ P.Le q (d i.2) ∧
        ∀ r, P.Le r q → ZFSet.pair r (ZFSet.pair (a i.1) (a i.2)) ∉ E := by
    induction F using Finset.cons_induction with
    | empty => exact ⟨q₁, hqG, hq₁, by simp⟩
    | cons i F _ ih =>
      obtain ⟨q, hq, hq₀, h⟩ := ih fun j hj ↦ hF j (Finset.mem_cons_of_mem hj)
      obtain ⟨h1, h2⟩ := hF i (Finset.mem_cons_self _ _)
      have hreg := h₀.regular (ZFSet.pair (a i.1) (a i.2))
      obtain ⟨t, ht, hdt, -⟩ := hG.meets_definable_denseBelow hG.one_mem
        (Q := fun p ↦ ZFSet.pair p (ZFSet.pair (a i.1) (a i.2)) ∈ E ∨
          Perp P (fun p ↦ ZFSet.pair p (ZFSet.pair (a i.1) (a i.2)) ∈ E) p)
        ((hreg.definable.or hreg.perp.definable).of_iff fun _ _ ↦ Iff.rfl) fun q hq _ ↦ by
          by_cases h : ∃ r ∈ P.P, P.Le r q ∧ ZFSet.pair r (ZFSet.pair (a i.1) (a i.2)) ∈ E
          · obtain ⟨r, hr, hrq, h⟩ := h
            exact ⟨r, hr, hrq, .inl h⟩
          · push Not at h
            exact ⟨q, hq, .refl hq, .inr ⟨hq, h⟩⟩
      have hdt := hdt.resolve_left fun h ↦ (ha _ _ h1 h2).2 ⟨t, ht, h⟩
      obtain ⟨q₂, hq₂, h3, h4⟩ := hG.directed hq ht
      obtain ⟨q₃, hq₃, h5, h6⟩ := hG.directed (hx i.1 (by omega)).2.2.1 (hx i.2 h2).2.2.1
      obtain ⟨q₄, hq₄, h7, h8⟩ := hG.directed hq₂ hq₃
      refine ⟨q₄, hq₄, P.le_trans h7 (P.le_trans h3 hq₀), fun j hj ↦ ?_⟩
      rcases Finset.mem_cons.mp hj with rfl | hj
      · exact ⟨P.le_trans h8 h5, P.le_trans h8 h6, fun r hr ↦
          hdt.2 r hr.mem_left (hr.trans (P.le_trans h7 h4))⟩
      · obtain ⟨k1, k2, k3⟩ := h j hj
        have hle : P.Le q₄ q := P.le_trans h7 h3
        exact ⟨hle.trans k1, hle.trans k2, fun r hr ↦ k3 r (hr.trans hle)⟩
  obtain ⟨q₂, hq₂, hq₂₀, hq₂F⟩ := hfin ((Finset.range (R' + 1) ×ˢ Finset.range (R' + 1)).filter
    fun i ↦ i.1 < i.2) fun i hi ↦ by
      simp only [Finset.mem_filter, Finset.mem_product, Finset.mem_range] at hi
      exact ⟨hi.2, hi.1.2⟩
  obtain ⟨q, hq, hqq₂, hqd⟩ : ∃ q ∈ G, P.Le q q₂ ∧ ∀ i < R' + 1, P.Le q (d i) := by
    have (n : ℕ) (hn : n ≤ R' + 1) : ∃ q ∈ G, P.Le q q₂ ∧ ∀ i < n, P.Le q (d i) := by
      induction n with
      | zero => exact ⟨q₂, hq₂, .refl (hG.subset hq₂), by simp⟩
      | succ n ih =>
        obtain ⟨q, hq, h1, h2⟩ := ih (by omega)
        obtain ⟨r, hr, h3, h4⟩ := hG.directed hq (hx n (by omega)).2.2.1
        refine ⟨r, hr, P.le_trans h3 h1, fun i hi ↦ ?_⟩
        rcases Nat.lt_succ_iff_lt_or_eq.mp hi with h | rfl
        · exact P.le_trans h3 (h2 i h)
        · exact h4
    exact this _ le_rfl
  have hqP := hG.subset hq
  have hmost (i : ℕ) : ∃ V, i < R' + 1 → V ∈ U ∧ ∀ η ∈ V, Part m E f g R' q (x i) η := by
    by_cases hi : i < R' + 1
    · obtain ⟨V, hV⟩ := (hZm.mp (hx i hi).2.2.2).2.2.2 q hqP (hqd i hi)
      exact ⟨V, fun _ ↦ hV⟩
    · exact ⟨∅, fun h ↦ (hi h).elim⟩
  choose V hV using hmost
  obtain ⟨η, hη, -, hηV⟩ := hU.exists_common (Finset.range (R' + 1)) V
    (fun i hi ↦ (hV i (Finset.mem_range.mp hi)).1) omega_mem_aleph1In
  have hpart (i : ℕ) : ∃ r, i < R' + 1 → P.Le r q ∧
      ZFSet.pair r (ZFSet.pair (a i) (apply g η)) ∈ E ∧
      m.μ.real (m.c q) ≤ R' * m.μ.real (m.c r) := by
    by_cases hi : i < R' + 1
    · obtain ⟨r, -, hrq, hr, -, -, hm⟩ := (hV i hi).2 η (hηV i (Finset.mem_range.mpr hi))
      rw [cr_iff hff hgf (hJs (hx i hi).1) hη, (hx i hi).2.1] at hr
      exact ⟨r, fun _ ↦ ⟨hrq, hr, by rwa [Nat.cast_one, one_mul] at hm⟩⟩
    · exact ⟨∅, fun h ↦ (hi h).elim⟩
  choose r hr using hpart
  have hnull (i j : ℕ) (hij : i < j) (hj : j < R' + 1) :
      m.μ.real (m.c (r i) ∩ m.c (r j)) = 0 := by
    have hi : i < R' + 1 := by omega
    refine m.null_of_not_compat (hr i hi).1.mem_left (hr j hj).1.mem_left ?_
    rintro ⟨s, hs, hsi, hsj⟩
    obtain ⟨H, hH, hsH⟩ := exists_generic M P hs
    have hsq : P.Le s q := hsi.trans (hr i hi).1
    have hrel := (h₀.souslin H hH (hH.upward hsH h₀.mem_P
      ((hsq.trans hqq₂).trans hq₂₀))).linear _ _ _ (ha i j hij hj).1
        ⟨s, hsH, (h₀.regular _).down _ _ hsi (hr i hi).2.1⟩
        ⟨s, hsH, (h₀.regular _).down _ _ hsj (hr j hj).2.1⟩
    obtain ⟨t, ht, htE⟩ := hrel
    obtain ⟨k, -, hks, hkt⟩ := hH.directed hsH ht
    have hF : (i, j) ∈ (Finset.range (R' + 1) ×ˢ Finset.range (R' + 1)).filter
        fun i ↦ i.1 < i.2 := by
      simp only [Finset.mem_filter, Finset.mem_product, Finset.mem_range]
      exact ⟨⟨hi, hj⟩, hij⟩
    exact (hq₂F _ hF).2.2 k (P.le_trans hks (hsq.trans hqq₂)) ((h₀.regular _).down _ _ hkt htE)
  have hsum : ∑ i ∈ Finset.range (R' + 1), m.μ.real (m.c (r i)) ≤ m.μ.real (m.c q) := by
    refine m.sum_le _ r (fun i hi ↦ (hr i (Finset.mem_range.mp hi)).1.mem_left)
      (fun i hi j hj hij ↦ ?_) fun i hi ↦ m.mono _ _ (hr i (Finset.mem_range.mp hi)).1
    rcases Nat.lt_or_gt_of_ne hij with h | h
    · exact hnull i j h (Finset.mem_range.mp hj)
    · rw [Set.inter_comm]
      exact hnull j i h (Finset.mem_range.mp hi)
  have hqpos := m.pos q hqP
  have h1 : (R' + 1) * m.μ.real (m.c q) ≤ R' * m.μ.real (m.c q) := by
    calc _ = ∑ i ∈ Finset.range (R' + 1), m.μ.real (m.c q) := by simp
      _ ≤ ∑ i ∈ Finset.range (R' + 1), R' * m.μ.real (m.c (r i)) :=
        Finset.sum_le_sum fun i hi ↦ (hr i (Finset.mem_range.mp hi)).2.2
      _ = R' * ∑ i ∈ Finset.range (R' + 1), m.μ.real (m.c (r i)) := by rw [Finset.mul_sum]
      _ ≤ _ := by gcongr
  linarith

end Cross

end TopologyByExample.Forcing
