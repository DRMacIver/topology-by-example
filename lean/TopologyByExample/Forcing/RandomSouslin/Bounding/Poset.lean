/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomSouslin.Bounding.Residual
import TopologyByExample.Forcing.Constructible.Axioms
import TopologyByExample.Forcing.Layer028
import TopologyByExample.Forcing.Sacks.Luzin
import all TopologyByExample.Forcing.RandomSouslin.Unbounded
import TopologyByExample.Forcing.PartitionForcing.Width

/-!
# Finite sets of points with thresholds

Let a condition `p₀` force a relation on `ω₁` to be a Souslin relation. The conditions of the poset
defined here are the finite sequences of pairs of a point `a` and a rational threshold `t ≥ 1 / 2`
such that, with probability greater than `t` given `p₀`, no point of the sequence is related to
`a`. They are ordered by inclusion of ranges.

Two conditions are compatible if and only if the union of their ranges satisfies the same
inequalities. The set of conditions and the comparison of thresholds are definable in the model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.Forcing

open TransitiveModel MeasureTheory CanjarIteration
open PartitionForcing (definable_hasInjectionIn)

section Fractions

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- A product of terms is a term. -/
theorem termProd {t s : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : Term N t) (hs : Term N s) :
    Term N (fun ρ ↦ ZFSet.prod (t ρ) (s ρ)) := by
  refine Term.map₂ (f := ZFSet.prod) ?_ (fun x hx y hy ↦ prod_mem hx hy) ht hs
  have h : DefinablePred N (fun ρ ↦ (∀ z ∈ ρ 0, ∃ a ∈ ρ 1, ∃ b ∈ ρ 2, z = ZFSet.pair a b) ∧
      ∀ a ∈ ρ 1, ∀ b ∈ ρ 2, ZFSet.pair a b ∈ ρ 0) := by
    definable_terms
  refine h.of_iff fun ρ _ ↦ ⟨fun ⟨h1, h2⟩ ↦ ZFSet.ext fun z ↦
    ⟨fun hz ↦ ZFSet.mem_prod.mpr (h1 z hz), fun hz ↦ ?_⟩, fun h ↦ ?_⟩
  · obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
    exact h2 a ha b hb
  · rw [h]
    exact ⟨fun z hz ↦ ZFSet.mem_prod.mp hz, fun a ha b hb ↦ ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩⟩

private theorem prod_zfNat (a b : ℕ) : {z | z ∈ ZFSet.prod (zfNat.{u} a) (zfNat b)} =
    (fun p : ℕ × ℕ ↦ ZFSet.pair (zfNat.{u} p.1) (zfNat p.2)) ''
      (Finset.range a ×ˢ Finset.range b : Finset (ℕ × ℕ)) := by
  ext z
  constructor
  · intro h
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp h
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive.mem_trans hx
      (zfNat_mem_omega a))
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive.mem_trans hy
      (zfNat_mem_omega b))
    exact ⟨(i, j), by simpa using ⟨(zfNat_mem_zfNat_iff i a).mp hx,
      (zfNat_mem_zfNat_iff j b).mp hy⟩, rfl⟩
  · rintro ⟨⟨i, j⟩, h, rfl⟩
    have h : i < a ∧ j < b := by simpa using h
    exact ZFSet.pair_mem_prod.mpr
      ⟨(zfNat_mem_zfNat_iff i a).mpr h.1, (zfNat_mem_zfNat_iff j b).mpr h.2⟩

private theorem ncard_prod_zfNat (a b : ℕ) :
    {z | z ∈ ZFSet.prod (zfNat.{u} a) (zfNat b)}.ncard = a * b := by
  rw [prod_zfNat, Set.ncard_image_of_injective, Set.ncard_coe_finset, Finset.card_product,
    Finset.card_range, Finset.card_range]
  rintro ⟨i, j⟩ ⟨i', j'⟩ h
  obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp h
  exact Prod.ext (zfNat_injective h1) (zfNat_injective h2)

/-- Products of natural numbers are compared by injections in the model. -/
private theorem hasInjectionIn_prod_iff (a b c d : ℕ) :
    HasInjectionIn N (ZFSet.prod (zfNat.{u} a) (zfNat b)) (ZFSet.prod (zfNat c) (zfNat d)) ↔
      a * b ≤ c * d := by
  classical
  have hn (k : ℕ) : zfNat.{u} k ∈ N := trans omega_mem (zfNat_mem_omega k)
  have hA := prod_mem (hn a) (hn b)
  have hB := prod_mem (hn c) (hn d)
  have hfin (a b : ℕ) : {z | z ∈ ZFSet.prod (zfNat.{u} a) (zfNat b)}.Finite := by
    rw [prod_zfNat]
    exact (Finset.finite_toSet _).image _
  rw [← ncard_prod_zfNat.{u} a b, ← ncard_prod_zfNat.{u} c d]
  constructor
  · rintro ⟨f, -, hf, hi⟩
    have hp {x : ZFSet.{u}} (hx : x ∈ ZFSet.prod (zfNat.{u} a) (zfNat b)) :
        ZFSet.pair x (apply f x) ∈ f :=
      pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hx)
    refine Set.ncard_le_ncard_of_injOn (apply f) (fun x hx ↦ apply_mem_codomain hf hx)
      (fun x hx y hy he ↦ ?_) (hfin c d)
    exact hi x hx y hy _ (apply_mem_codomain hf hx) (hp hx) (he ▸ hp hy)
  · intro h
    obtain ⟨g, hg, hi⟩ := (hfin a b).exists_injOn_of_encard_le (t := {z | z ∈
      ZFSet.prod (zfNat.{u} c) (zfNat d)}) (by
        rw [← (hfin a b).cast_ncard_eq, ← (hfin c d).cast_ncard_eq]
        exact_mod_cast h)
    have hs (F : Finset ZFSet.{u}) (hF : ∀ x ∈ F, x ∈ N) : ∃ f ∈ N, ∀ x, x ∈ f ↔ x ∈ F := by
      induction F using Finset.cons_induction with
      | empty => exact ⟨∅, empty_mem N, by simp⟩
      | cons x F _ ih =>
        obtain ⟨f, hf, h⟩ := ih fun y hy ↦ hF y (Finset.mem_cons_of_mem hy)
        exact ⟨insert x f, insert_mem (hF x (Finset.mem_cons_self _ _)) hf, by simp [h]⟩
    obtain ⟨f, hf, hm⟩ := hs ((hfin a b).toFinset.image fun x ↦ ZFSet.pair x (g x)) fun y hy ↦ by
      obtain ⟨x, hx, rfl⟩ := Finset.mem_image.mp hy
      have hx := (hfin a b).mem_toFinset.mp hx
      exact pair_mem (trans hA hx) (trans hB (hg hx))
    have hp {x y : ZFSet.{u}} : ZFSet.pair x y ∈ f ↔
        x ∈ ZFSet.prod (zfNat.{u} a) (zfNat b) ∧ y = g x := by
      rw [hm, Finset.mem_image]
      constructor
      · rintro ⟨z, hz, he⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact ⟨(hfin a b).mem_toFinset.mp hz, rfl⟩
      · rintro ⟨hx, rfl⟩
        exact ⟨x, (hfin a b).mem_toFinset.mpr hx, rfl⟩
    refine ⟨f, hf, ⟨fun z hz ↦ ?_, fun x hx ↦ ⟨g x, hp.mpr ⟨hx, rfl⟩, fun y hy ↦ (hp.mp hy).2⟩⟩,
      fun x hx y hy z _ h₁ h₂ ↦ hi hx hy ((hp.mp h₁).2.symm.trans (hp.mp h₂).2)⟩
    obtain ⟨x, hx, rfl⟩ := Finset.mem_image.mp ((hm z).mp hz)
    have hx := (hfin a b).mem_toFinset.mp hx
    exact ZFSet.pair_mem_prod.mpr ⟨hx, hg hx⟩

/-- The fraction `t = i / j` is smaller than the fraction `t' = i' / j'`. -/
def FracLt (N : Set ZFSet.{u}) (t t' : ZFSet.{u}) : Prop :=
  ∃ i ∈ ZFSet.omega, ∃ j ∈ ZFSet.omega, ∃ i' ∈ ZFSet.omega, ∃ j' ∈ ZFSet.omega,
    t = ZFSet.pair i j ∧ t' = ZFSet.pair i' j' ∧
      ¬ HasInjectionIn N (ZFSet.prod i' j) (ZFSet.prod i j')

/-- The order of fractions is definable. -/
theorem definable2_fracLt : Definable2 N (FracLt N) := by
  have hi := definable_hasInjectionIn (V := N)
  refine Term.bex (Q := fun i ρ ↦ ∃ j ∈ ZFSet.omega, ∃ i' ∈ ZFSet.omega, ∃ j' ∈ ZFSet.omega,
    ρ 0 = ZFSet.pair i j ∧ ρ 1 = ZFSet.pair i' j' ∧
      ¬ HasInjectionIn N (ZFSet.prod i' j) (ZFSet.prod i j')) (.const omega_mem) ?_
  refine Term.bex (Q := fun j ρ ↦ ∃ i' ∈ ZFSet.omega, ∃ j' ∈ ZFSet.omega,
    ρ 1 = ZFSet.pair (ρ 0) j ∧ ρ 2 = ZFSet.pair i' j' ∧
      ¬ HasInjectionIn N (ZFSet.prod i' j) (ZFSet.prod (ρ 0) j')) (.const omega_mem) ?_
  refine Term.bex (Q := fun i' ρ ↦ ∃ j' ∈ ZFSet.omega,
    ρ 2 = ZFSet.pair (ρ 1) (ρ 0) ∧ ρ 3 = ZFSet.pair i' j' ∧
      ¬ HasInjectionIn N (ZFSet.prod i' (ρ 0)) (ZFSet.prod (ρ 1) j')) (.const omega_mem) ?_
  refine Term.bex (Q := fun j' ρ ↦
    ρ 3 = ZFSet.pair (ρ 2) (ρ 1) ∧ ρ 4 = ZFSet.pair (ρ 0) j' ∧
      ¬ HasInjectionIn N (ZFSet.prod (ρ 0) (ρ 1)) (ZFSet.prod (ρ 2) j')) (.const omega_mem) ?_
  exact definable_and (Term.eq (.var 4) (.pair (.var 3) (.var 2))) (definable_and
    (Term.eq (.var 5) (.pair (.var 1) (.var 0)))
    (hi.app_term (termProd (.var 1) (.var 2)) (termProd (.var 3) (.var 0))).not)

/-- The order of fractions has its usual meaning. -/
theorem fracLt_iff {i j i' j' : ℕ} : FracLt N (ZFSet.pair (zfNat i) (zfNat j))
    (ZFSet.pair (zfNat i') (zfNat j')) ↔ i * j' < i' * j := by
  constructor
  · rintro ⟨_, -, _, -, _, -, _, -, h, h', hn⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h'
    rwa [hasInjectionIn_prod_iff, not_le] at hn
  · exact fun h ↦ ⟨_, zfNat_mem_omega _, _, zfNat_mem_omega _, _, zfNat_mem_omega _, _,
      zfNat_mem_omega _, rfl, rfl, by rwa [hasInjectionIn_prod_iff, not_le]⟩

end Fractions

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} (m : MeasureRep.{u, v} M.carrier P)
  {p₀ E : ZFSet.{u}}

/-- Pairs of points and fractions. -/
@[expose] noncomputable def pointPairs (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.prod (aleph1In M) (ZFSet.prod ZFSet.omega ZFSet.omega)

/-- The set of pairs of points and fractions belongs to the model. -/
theorem pointPairs_mem : pointPairs M.carrier ∈ M.carrier :=
  prod_mem aleph1In_mem (prod_mem omega_mem omega_mem)

/-- The measure of the part of `p₀` where no member of `A` is related to `a`. -/
@[expose] def res (p₀ E : ZFSet.{u}) (A : Finset ZFSet.{u}) (a : ZFSet.{u}) : ℝ :=
  m.μ.real (m.c p₀ \ ⋃ b ∈ A, m.event (Rel E b a))

/-- The residual measure decreases when points are added. -/
theorem res_anti {A B : Finset ZFSet.{u}} (h : A ⊆ B) (a : ZFSet.{u}) :
    res m p₀ E B a ≤ res m p₀ E A a :=
  measureReal_mono (Set.sdiff_subset_sdiff_right (Set.biUnion_subset_biUnion_left h))

/-- The condition `p` has more than the proportion `t` of the measure of `p₀`. -/
private def Above (p₀ t p : ZFSet.{u}) : Prop :=
  ∃ i ∈ ZFSet.omega, ∃ j ∈ ZFSet.omega, t = ZFSet.pair i j ∧ ¬ (p ∈ P.P ∧ p₀ ∈ P.P ∧
    ∃ a b : ℕ, j = zfNat a ∧ i = zfNat b ∧
      (a : ℝ) * m.μ.real (m.c p) ≤ (1 : ℕ) * b * m.μ.real (m.c p₀))

/-- The fraction `t` is at least one half. -/
private def Valid (p₀ t : ZFSet.{u}) : Prop :=
  ∃ i ∈ ZFSet.omega, ∃ j ∈ ZFSet.omega, t = ZFSet.pair i j ∧ (p₀ ∈ P.P ∧ p₀ ∈ P.P ∧
    ∃ a b : ℕ, j = zfNat a ∧ i = zfNat b ∧
      (a : ℝ) * m.μ.real (m.c p₀) ≤ (2 : ℕ) * b * m.μ.real (m.c p₀))

/-- With probability greater than `t`, no point of `s` is related to `a`. -/
private def Exceeds (p₀ E s a t : ZFSet.{u}) : Prop :=
  ∃ p ∈ P.P, P.Le p p₀ ∧ Above m p₀ t p ∧ ∀ y ∈ ran s, ∀ b ∈ aleph1In M.carrier,
    ∀ t' ∈ ZFSet.prod ZFSet.omega ZFSet.omega, y = ZFSet.pair b t' → Perp P (Rel E b a) p

/-- The conditions of the poset of points with thresholds. -/
def Adm (p₀ E s : ZFSet.{u}) : Prop :=
  s ∈ finSeqs (pointPairs M.carrier) ∧ ∀ x ∈ ran s, ∀ a ∈ aleph1In M.carrier,
    ∀ t ∈ ZFSet.prod ZFSet.omega ZFSet.omega, x = ZFSet.pair a t →
      Valid m p₀ t ∧ Exceeds m p₀ E s a t

section Definable

private theorem definable_above (hp₀ : p₀ ∈ P.P) : Definable2 M.carrier (Above m p₀) := by
  have hp₀M := M.model.trans P.P_mem hp₀
  have hc : DefinablePred M.carrier (fun ρ ↦ ρ 2 ∈ P.P ∧ p₀ ∈ P.P ∧
      ∃ a b : ℕ, ρ 0 = zfNat a ∧ ρ 1 = zfNat b ∧
        (a : ℝ) * m.μ.real (m.c (ρ 2)) ≤ (1 : ℕ) * b * m.μ.real (m.c p₀)) :=
    (((m.compare 1).reindex (fun | 0 => 3 | 1 => 0 | 2 => 1 | _ => 2)).spec hp₀M).of_iff
      fun _ _ ↦ Iff.rfl
  refine Term.bex (Q := fun i ρ ↦ ∃ j ∈ ZFSet.omega, ρ 0 = ZFSet.pair i j ∧ ¬ (ρ 1 ∈ P.P ∧
    p₀ ∈ P.P ∧ ∃ a b : ℕ, j = zfNat a ∧ i = zfNat b ∧
      (a : ℝ) * m.μ.real (m.c (ρ 1)) ≤ (1 : ℕ) * b * m.μ.real (m.c p₀))) (.const omega_mem) ?_
  refine Term.bex (Q := fun j ρ ↦ ρ 1 = ZFSet.pair (ρ 0) j ∧ ¬ (ρ 2 ∈ P.P ∧
    p₀ ∈ P.P ∧ ∃ a b : ℕ, j = zfNat a ∧ ρ 0 = zfNat b ∧
      (a : ℝ) * m.μ.real (m.c (ρ 2)) ≤ (1 : ℕ) * b * m.μ.real (m.c p₀))) (.const omega_mem) ?_
  exact definable_and (Term.eq (.var 2) (.pair (.var 1) (.var 0)))
    ((hc.reindex (fun | 0 => 0 | 1 => 1 | _ => 3)).of_iff fun _ _ ↦ Iff.rfl).not

private theorem definable_valid (hp₀ : p₀ ∈ P.P) : Definable1 M.carrier (Valid m p₀) := by
  have hp₀M := M.model.trans P.P_mem hp₀
  have hc : DefinablePred M.carrier (fun ρ ↦ p₀ ∈ P.P ∧ p₀ ∈ P.P ∧
      ∃ a b : ℕ, ρ 0 = zfNat a ∧ ρ 1 = zfNat b ∧
        (a : ℝ) * m.μ.real (m.c p₀) ≤ (2 : ℕ) * b * m.μ.real (m.c p₀)) :=
    (((m.compare 2).reindex (fun | 0 => 0 | 1 => 0 | 2 => 1 | _ => 2)).spec hp₀M).of_iff
      fun _ _ ↦ Iff.rfl
  refine Term.bex (Q := fun i ρ ↦ ∃ j ∈ ZFSet.omega, ρ 0 = ZFSet.pair i j ∧ (p₀ ∈ P.P ∧
    p₀ ∈ P.P ∧ ∃ a b : ℕ, j = zfNat a ∧ i = zfNat b ∧
      (a : ℝ) * m.μ.real (m.c p₀) ≤ (2 : ℕ) * b * m.μ.real (m.c p₀))) (.const omega_mem) ?_
  refine Term.bex (Q := fun j ρ ↦ ρ 1 = ZFSet.pair (ρ 0) j ∧ (p₀ ∈ P.P ∧
    p₀ ∈ P.P ∧ ∃ a b : ℕ, j = zfNat a ∧ ρ 0 = zfNat b ∧
      (a : ℝ) * m.μ.real (m.c p₀) ≤ (2 : ℕ) * b * m.μ.real (m.c p₀))) (.const omega_mem) ?_
  exact definable_and (Term.eq (.var 2) (.pair (.var 1) (.var 0)))
    (hc.of_iff fun _ _ ↦ Iff.rfl)

private theorem definable_exceeds (hE : E ∈ M.carrier) (hp₀ : p₀ ∈ P.P) :
    Definable3 M.carrier (Exceeds m p₀ E) := by
  have hp₀M := M.model.trans P.P_mem hp₀
  have hPP := P.P_mem
  have hle : Definable2 M.carrier P.Le := (P.delta0_le 0 1).toDefinable
  have hww : ZFSet.prod ZFSet.omega ZFSet.omega ∈ M.carrier := prod_mem omega_mem omega_mem
  have hperp : Definable3 M.carrier (fun a b p ↦ Perp P (Rel E b a) p) :=
    ((definable_perp (P := P) (S := fun ρ p ↦ Rel E (ρ 1) (ρ 0) p)
      (definable_rel hE (.var 2) (.var 1) (.var 0))).reindex
        (fun | 0 => 2 | 1 => 0 | _ => 1)).of_iff fun _ _ ↦ Iff.rfl
  refine Term.bex (Q := fun p ρ ↦ P.Le p p₀ ∧ Above m p₀ (ρ 2) p ∧ ∀ y ∈ ran (ρ 0),
    ∀ b ∈ aleph1In M.carrier, ∀ t' ∈ ZFSet.prod ZFSet.omega ZFSet.omega, y = ZFSet.pair b t' →
      Perp P (Rel E b (ρ 1)) p) (.const hPP) (definable_and (hle.app_term (.var 0) (.const hp₀M))
        (definable_and ((definable_above m hp₀).app_term (.var 3) (.var 0)) (definable_ballRan
          (Q := fun y ρ ↦ ∀ b ∈ aleph1In M.carrier, ∀ t' ∈ ZFSet.prod ZFSet.omega ZFSet.omega,
            y = ZFSet.pair b t' → Perp P (Rel E b (ρ 2)) (ρ 0)) (.var 1) ?_)))
  refine Term.ball (Q := fun b ρ ↦ ∀ t' ∈ ZFSet.prod ZFSet.omega ZFSet.omega,
    ρ 0 = ZFSet.pair b t' → Perp P (Rel E b (ρ 3)) (ρ 1)) (.const aleph1In_mem) ?_
  refine Term.ball (Q := fun t' ρ ↦ ρ 1 = ZFSet.pair (ρ 0) t' → Perp P (Rel E (ρ 0) (ρ 4)) (ρ 2))
    (.const hww) ?_
  exact definable_imp (Term.eq (.var 2) (.pair (.var 1) (.var 0)))
    (hperp.app_term (.var 5) (.var 1) (.var 3))

/-- The set of conditions is definable in the model. -/
theorem definable1_adm (hE : E ∈ M.carrier) (hp₀ : p₀ ∈ P.P) :
    Definable1 M.carrier (Adm m p₀ E) := by
  have hF : finSeqs (pointPairs M.carrier) ∈ M.carrier := finSeqs_mem_of_mem pointPairs_mem
  have hww : ZFSet.prod ZFSet.omega ZFSet.omega ∈ M.carrier := prod_mem omega_mem omega_mem
  refine definable_and (Term.in_ (.var 0) (.const hF)) (definable_ballRan
    (Q := fun x ρ ↦ ∀ a ∈ aleph1In M.carrier, ∀ t ∈ ZFSet.prod ZFSet.omega ZFSet.omega,
      x = ZFSet.pair a t → Valid m p₀ t ∧ Exceeds m p₀ E (ρ 0) a t) (.var 0) ?_)
  refine Term.ball (Q := fun a ρ ↦ ∀ t ∈ ZFSet.prod ZFSet.omega ZFSet.omega,
    ρ 0 = ZFSet.pair a t → Valid m p₀ t ∧ Exceeds m p₀ E (ρ 1) a t) (.const aleph1In_mem) ?_
  refine Term.ball (Q := fun t ρ ↦ ρ 1 = ZFSet.pair (ρ 0) t → Valid m p₀ t ∧
    Exceeds m p₀ E (ρ 2) (ρ 0) t) (.const hww) ?_
  exact definable_imp (Term.eq (.var 2) (.pair (.var 1) (.var 0))) (definable_and
    ((definable_valid m hp₀).app_term (.var 0))
    ((definable_exceeds m hE hp₀).app_term (.var 3) (.var 1) (.var 0)))

end Definable

section Points

/-- The points of a finite sequence of pairs. -/
noncomputable def pts (s : ZFSet.{u}) : Finset ZFSet.{u} :=
  open Classical in
  if h : {a | ∃ t, ZFSet.pair a t ∈ ran s}.Finite then h.toFinset else ∅

/-- The points of a finite sequence are the first coordinates of its terms. -/
theorem mem_pts {A s a : ZFSet.{u}} (hs : s ∈ finSeqs A) :
    a ∈ pts s ↔ ∃ t, ZFSet.pair a t ∈ ran s := by
  classical
  have hf : {a | ∃ t, ZFSet.pair a t ∈ ran s}.Finite := by
    have h1 := finite_ran_of_mem_finSeqs hs
    have h2 := h1.preimage (f := fun p : ZFSet.{u} × ZFSet.{u} ↦ ZFSet.pair p.1 p.2)
      fun p _ q _ h ↦ Prod.ext (ZFSet.pair_inj.mp h).1 (ZFSet.pair_inj.mp h).2
    refine (h2.image Prod.fst).subset ?_
    rintro a ⟨t, ht⟩
    exact ⟨(a, t), ht, rfl⟩
  rw [pts, dite_eq_left hf, Set.Finite.mem_toFinset]
  rfl

/-- The terms of a finite sequence belong to the set. -/
theorem mem_of_mem_ran_finSeqs {A s x : ZFSet.{u}} (hs : s ∈ finSeqs A) (hx : x ∈ ran s) :
    x ∈ A := by
  obtain ⟨_, -, hf⟩ := mem_finSeqs.mp hs
  obtain ⟨i, hi⟩ := mem_ran.mp hx
  exact (ZFSet.pair_mem_prod.mp (hf.1 hi)).2

private theorem exceeds_iff (h₀ : IsForcedRelation M P p₀ E) {s a : ZFSet.{u}}
    (hs : s ∈ finSeqs (pointPairs M.carrier)) {i j : ℕ} :
    Exceeds m p₀ E s a (ZFSet.pair (zfNat i) (zfNat j)) ↔
      (i : ℝ) * m.μ.real (m.c p₀) < j * res m p₀ E (pts s) a := by
  have hab (p : ZFSet.{u}) (hp : p ∈ P.P) : Above m p₀ (ZFSet.pair (zfNat i) (zfNat j)) p ↔
      (i : ℝ) * m.μ.real (m.c p₀) < j * m.μ.real (m.c p) := by
    constructor
    · rintro ⟨_, -, _, -, h, hn⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
      by_contra hle
      exact hn ⟨hp, h₀.mem_P, j, i, rfl, rfl, by simpa using hle⟩
    · refine fun h ↦ ⟨_, zfNat_mem_omega _, _, zfNat_mem_omega _, rfl, ?_⟩
      rintro ⟨-, -, a, b, ha, hb, hle⟩
      obtain rfl := zfNat_injective ha
      obtain rfl := zfNat_injective hb
      rw [Nat.cast_one, one_mul] at hle
      linarith
  have hperp (p : ZFSet.{u}) : (∀ y ∈ ran s, ∀ b ∈ aleph1In M.carrier,
      ∀ t' ∈ ZFSet.prod ZFSet.omega ZFSet.omega, y = ZFSet.pair b t' → Perp P (Rel E b a) p) ↔
        ∀ b ∈ pts s, Perp P (Rel E b a) p := by
    constructor
    · intro h b hb
      obtain ⟨t, ht⟩ := (mem_pts hs).mp hb
      obtain ⟨h1, h2⟩ := ZFSet.pair_mem_prod.mp (mem_of_mem_ran_finSeqs hs ht)
      exact h _ ht b h1 t h2 rfl
    · rintro h _ hy b _ t' _ rfl
      exact h b ((mem_pts hs).mpr ⟨t', hy⟩)
  constructor
  · rintro ⟨p, hp, hpp, h1, h2⟩
    rw [hperp] at h2
    refine ((hab p hp).mp h1).trans_le (mul_le_mul_of_nonneg_left ?_ (Nat.cast_nonneg _))
    have h0 : m.μ.real (⋃ b ∈ pts s, m.c p ∩ m.event (Rel E b a)) = 0 :=
      le_antisymm ((measureReal_biUnion_finset_le _ _).trans (Finset.sum_nonpos fun b hb ↦
        (m.null_inter_event (h₀.regular _) (h2 b hb)).le)) measureReal_nonneg
    refine (measureReal_mono (s₂ := (m.c p₀ \ ⋃ b ∈ pts s, m.event (Rel E b a)) ∪
      ⋃ b ∈ pts s, m.c p ∩ m.event (Rel E b a)) (fun x hx ↦ ?_) (measure_ne_top _ _)).trans
        ((measureReal_union_le _ _).trans (by rw [h0, add_zero]; rfl))
    by_cases hxb : x ∈ ⋃ b ∈ pts s, m.event (Rel E b a)
    · obtain ⟨b, hb, hxb⟩ := Set.mem_iUnion₂.mp hxb
      exact .inr (Set.mem_iUnion₂.mpr ⟨b, hb, hx, hxb⟩)
    · exact .inl ⟨m.mono _ _ hpp hx, hxb⟩
  · intro h
    have hj : (0 : ℝ) < j := by
      by_contra hj
      have : (j : ℝ) = 0 := le_antisymm (not_lt.mp hj) (Nat.cast_nonneg _)
      rw [this, zero_mul] at h
      exact absurd h (not_lt.mpr (by positivity))
    obtain ⟨p, hp, h1, h2⟩ := m.exists_le_perp (S := fun b ↦ Rel E b a)
      (fun b ↦ h₀.regular _) (pts s) h₀.mem_P (t := i * m.μ.real (m.c p₀) / j) (by positivity)
        (by rw [div_lt_iff₀ hj, mul_comm _ (j : ℝ)]; exact h)
    refine ⟨p, hp.mem_left, hp, (hab p hp.mem_left).mpr ?_, (hperp p).mpr h1⟩
    rwa [div_lt_iff₀ hj, mul_comm _ (j : ℝ)] at h2

private theorem valid_iff (hp₀ : p₀ ∈ P.P) {i j : ℕ} :
    Valid m p₀ (ZFSet.pair (zfNat i) (zfNat j)) ↔ j ≤ 2 * i := by
  have hμ := m.pos p₀ hp₀
  constructor
  · rintro ⟨_, -, _, -, h, -, -, a, b, ha, hb, hle⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    obtain rfl := zfNat_injective ha
    obtain rfl := zfNat_injective hb
    have := le_of_mul_le_mul_right hle hμ
    exact_mod_cast this
  · refine fun h ↦ ⟨_, zfNat_mem_omega _, _, zfNat_mem_omega _, rfl, hp₀, hp₀, j, i, rfl, rfl,
      mul_le_mul_of_nonneg_right (by exact_mod_cast h) hμ.le⟩

/-- A finite sequence is a condition if and only if all thresholds are at least one half and
smaller than the residual proportion for the points of the sequence. -/
theorem adm_iff (h₀ : IsForcedRelation M P p₀ E) {s : ZFSet.{u}} :
    Adm m p₀ E s ↔ s ∈ finSeqs (pointPairs M.carrier) ∧ ∀ a, ∀ i j : ℕ,
      ZFSet.pair a (ZFSet.pair (zfNat i) (zfNat j)) ∈ ran s → j ≤ 2 * i ∧
        (i : ℝ) * m.μ.real (m.c p₀) < j * res m p₀ E (pts s) a := by
  refine and_congr_right fun hs ↦ ⟨fun h a i j ha ↦ ?_, ?_⟩
  · obtain ⟨h1, h2⟩ := ZFSet.pair_mem_prod.mp (mem_of_mem_ran_finSeqs hs ha)
    obtain ⟨h3, h4⟩ := h _ ha a h1 _ h2 rfl
    exact ⟨(valid_iff m h₀.mem_P).mp h3, (exceeds_iff m h₀ hs).mp h4⟩
  · rintro h _ hx a ha t ht rfl
    obtain ⟨_, hi, _, hj, rfl⟩ := ZFSet.mem_prod.mp ht
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    obtain ⟨h1, h2⟩ := h a i j hx
    exact ⟨(valid_iff m h₀.mem_P).mpr h1, (exceeds_iff m h₀ hs).mpr h2⟩

end Points

end TopologyByExample.Forcing
