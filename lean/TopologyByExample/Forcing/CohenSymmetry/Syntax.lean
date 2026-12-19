/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CohenSymmetry.Statement

/-!
# First-order sentence for the Cohen two-column hypothesis

We bind the natural numbers, the column labels and the relative power sets
as variables, so that the translation uses no parameters from a particular
model. The remaining tests for individual matrix entries and finite choices
are expressed using the pure formula combinators.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

universe u

namespace TopologyByExample.Forcing.CohenSymmetry

open PureDelta0

private theorem order_def (I O : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ OrderOn (ρ I) (ρ O)) :=
  (ball I (ball (I + 1) ((pair_mem 1 0 (O + 2)).or (pair_mem 0 1 (O + 2))))).and
    ((ball I (ball (I + 1) ((pair_mem 1 0 (O + 2)).imp
      ((pair_mem 0 1 (O + 2)).imp (eq 1 0))))).and
    (ball I (ball (I + 1) (ball (I + 2) ((pair_mem 2 1 (O + 3)).imp
      ((pair_mem 1 0 (O + 3)).imp (pair_mem 2 0 (O + 3))))))))

private theorem injection_def (a b f : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ IsInjection (ρ a) (ρ b) (ρ f)) :=
  (isFunc a b f).and (ball a (ball (a + 1) (ball (b + 2)
    ((pair_mem 2 0 (f + 3)).imp ((pair_mem 1 0 (f + 3)).imp (eq 2 1))))))

private theorem finite_def (w a : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ ∃ n ∈ ρ w, HasBijectionIn T n (ρ a)) :=
  PureFormula.bex w (PureFormula.ex ((injection_def 1 (a + 2) 0).and
    ((isFunc 1 (a + 2) 0).and
      (ball (a + 2) (bex 2 (pair_mem 0 1 2))))).toPureFormula)

private theorem finite_iff (T : Set ZFSet.{u}) (a : ZFSet.{u}) :
    (∃ n ∈ ZFSet.omega, HasBijectionIn T n a) ↔ IsFiniteIn T a := by
  constructor
  · rintro ⟨n, hn, h⟩
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨m, h⟩
  · rintro ⟨m, h⟩
    exact ⟨_, zfNat_mem_omega m, h⟩

private theorem matrix_def (X i c n : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Matrix (ρ X) (ρ i) (ρ c) (ρ n)) := by
  have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ z ∈ ρ X, ∃ u ∈ z, ∃ v ∈ u,
      z = ZFSet.pair (ρ i) v ∧ v = ZFSet.pair (ρ c) (ρ n)) :=
    bex X (bex 0 (bex 0 ((isPair (i + 3) 0 2).and (isPair (c + 3) (n + 3) 0))))
  refine h.of_iff fun ρ ↦ ?_
  constructor
  · rintro ⟨z, hz, _, _, v, _, rfl, rfl⟩
    exact hz
  · intro hm
    let v := ZFSet.pair (ρ c) (ρ n)
    exact ⟨_, hm, {ρ i, v}, ZFSet.mem_pair.mpr (.inr rfl), v,
      ZFSet.mem_pair.mpr (.inr rfl), rfl, rfl⟩

private def BaseAt (w L : ZFSet.{u}) : Prop :=
  (∃ x, x ∈ L) ∧ (∀ x ∈ L, ∃ n ∈ w, n ∈ x) ∧
  ∀ x ∈ L, ∀ y ∈ L, ∃ z ∈ L, z ⊆ x ∧ z ⊆ y

private theorem base_def (w L : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ BaseAt (ρ w) (ρ L)) := by
  have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ x, x ∈ ρ L) :=
    (bex L (eq 0 0)).of_iff fun _ ↦
      ⟨fun ⟨x, hx, _⟩ ↦ ⟨x, hx⟩, fun ⟨x, hx⟩ ↦ ⟨x, hx, rfl⟩⟩
  exact h.and ((ball L (bex (w + 1) (mem 0 1))).and
    (ball L (ball (L + 1) (bex (L + 2) ((subset 0 2).and (subset 0 1))))))

private def CapturesAt (w e o V I O X L : ZFSet.{u}) : Prop :=
  ∀ E ∈ V, (∀ i ∈ I, ∃ j ∈ I, ZFSet.pair i j ∈ O ∧
    ((∀ n ∈ w, Matrix X j e n → n ∈ E) ∨ (∀ n ∈ w, Matrix X j o n → n ∈ E))) → E ∈ L

private theorem captures_def (w e o V I O X L : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      CapturesAt (ρ w) (ρ e) (ρ o) (ρ V) (ρ I) (ρ O) (ρ X) (ρ L)) :=
  ball V ((ball (I + 1) (bex (I + 2) ((pair_mem 1 0 (O + 3)).and
    ((ball (w + 3) ((matrix_def (X + 4) 1 (e + 4) 0).imp (mem 0 3))).or
      (ball (w + 3) ((matrix_def (X + 4) 1 (o + 4) 0).imp (mem 0 3))))))).imp (mem 0 (L + 1)))

private def RealisesAt (T : Set ZFSet.{u}) (w e o V I X f : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc V I f ∧
  ∀ A ∈ T, ∀ B ∈ T, A ⊆ V → B ⊆ V →
    (∃ n ∈ w, HasBijectionIn T n A) → (∃ n ∈ w, HasBijectionIn T n B) →
    (∀ x ∈ A, x ∉ B) → ∃ n ∈ w,
      (∀ x ∈ A, ∀ i ∈ I, ZFSet.pair x i ∈ f → Matrix X i e n) ∧
      (∀ x ∈ B, ∀ i ∈ I, ZFSet.pair x i ∈ f → Matrix X i o n)

private theorem column_def (I X f c S n : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ x ∈ ρ S, ∀ i ∈ ρ I,
      ZFSet.pair x i ∈ ρ f → Matrix (ρ X) i (ρ c) (ρ n)) :=
  ball S (ball (I + 1) ((pair_mem 1 0 (f + 2)).imp
    (matrix_def (X + 2) 0 (c + 2) (n + 2))))

private theorem realises_def (w e o V I X f : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
      RealisesAt T (ρ w) (ρ e) (ρ o) (ρ V) (ρ I) (ρ X) (ρ f)) :=
  (isFunc V I f).toPureFormula.and (PureFormula.all (PureFormula.all
    ((subset 1 (V + 2)).toPureFormula.imp ((subset 0 (V + 2)).toPureFormula.imp
      ((finite_def (w + 2) 1).imp ((finite_def (w + 2) 0).imp
        ((ball 1 (mem 0 1).not).imp (bex (w + 2)
          ((column_def (I + 3) (X + 3) (f + 3) (e + 3) 2 0).and
           (column_def (I + 3) (X + 3) (f + 3) (o + 3) 1 0)))).toPureFormula))))))

private def ColumnsAt (T : Set ZFSet.{u}) (w e o V I O : ZFSet.{u}) : Prop :=
  ∀ X ∈ T, ∀ L ∈ T, BaseAt w L → CapturesAt w e o V I O X L →
    ∃ f ∈ T, RealisesAt T w e o V I X f

private theorem columns_def (w e o V I O : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
      ColumnsAt T (ρ w) (ρ e) (ρ o) (ρ V) (ρ I) (ρ O)) :=
  PureFormula.all (PureFormula.all ((base_def (w + 2) 0).toPureFormula.imp
    ((captures_def (w + 2) (e + 2) (o + 2) (V + 2) (I + 2) (O + 2) 1 0).toPureFormula.imp
      (PureFormula.ex (realises_def (w + 3) (e + 3) (o + 3) (V + 3) (I + 3) 2 0)))))

private theorem columns_iff (T : Set ZFSet.{u}) (V I O : ZFSet.{u}) :
    ColumnsAt T ZFSet.omega ∅ {∅} V I O ↔ TwoColumnsIn T V I O := by
  simp only [ColumnsAt, TwoColumnsIn, RealisesAt, RealisesIn, finite_iff]
  rfl

private def PowerAt (T : Set ZFSet.{u}) (a p : ZFSet.{u}) : Prop :=
  ∀ b ∈ T, b ∈ p ↔ b ⊆ a

private theorem power_def (a p : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ PowerAt T (ρ a) (ρ p)) :=
  PureFormula.all ((mem 0 (p + 1)).iff (subset 0 (a + 1))).toPureFormula

private theorem hasInjection_def (a b : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ HasInjectionIn T (ρ a) (ρ b)) :=
  PureFormula.ex (injection_def (a + 1) (b + 1) 0).toPureFormula

private def CoverAt (T : Set ZFSet.{u}) (V I O D : ZFSet.{u}) : Prop :=
  HasInjectionIn T I V ∧
  (∀ i ∈ I, ∃ U ∈ T, ZFSet.pair i U ∈ D ∧ U ⊆ V ∧
    ∃ W ∈ T, PowerAt T U W ∧ HasInjectionIn T W V) ∧
  (∀ E ∈ V, ∃ i ∈ I, ∀ j ∈ I, ZFSet.pair i j ∈ O →
    ∀ U ∈ T, ZFSet.pair j U ∈ D → E ∈ U)

private theorem cover_def (V I O D : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ CoverAt T (ρ V) (ρ I) (ρ O) (ρ D)) :=
  (hasInjection_def I V).and
    ((PureFormula.ball I (PureFormula.ex ((pair_mem 1 0 (D + 2)).toPureFormula.and
      ((subset 0 (V + 2)).toPureFormula.and
        (PureFormula.ex ((power_def 1 0).and (hasInjection_def 0 (V + 3)))))))).and
      (PureFormula.ball V (PureFormula.bex (I + 1) (PureFormula.ball (I + 2)
        ((pair_mem 1 0 (O + 3)).toPureFormula.imp
          (PureFormula.all ((pair_mem 1 0 (D + 4)).imp (mem 3 0)).toPureFormula))))))

private def Expanded (T : Set ZFSet.{u}) : Prop :=
  ∃ w ∈ T, w = ZFSet.omega ∧ ∃ e ∈ T, e = ∅ ∧ ∃ o ∈ T, o = ({e} : ZFSet.{u}) ∧
    ∃ V ∈ T, PowerAt T w V ∧ ∃ I ∈ T, ∃ O ∈ T, ∃ D ∈ T,
      OrderOn I O ∧ CoverAt T V I O D ∧ ColumnsAt T w e o V I O

private theorem singleton_def (x p : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ρ p = ({ρ x} : ZFSet.{u})) :=
  (isUPair x x p).of_iff fun _ ↦ by rw [ZFSet.pair_eq_singleton]

private theorem expanded_def : PureFormula (fun T : Set ZFSet.{u} ↦ fun _ ↦ Expanded T) :=
  PureFormula.ex ((isOmega 0).toPureFormula.and
    (PureFormula.ex ((isEmpty 0).toPureFormula.and
      (PureFormula.ex ((singleton_def 1 0).toPureFormula.and
        (PureFormula.ex ((power_def 3 0).and
          (PureFormula.ex (PureFormula.ex (PureFormula.ex
            ((order_def 2 1).toPureFormula.and
              ((cover_def 3 2 1 0).and (columns_def 6 5 4 3 2 1)))))))))))))

open TransitiveModel

private theorem bind_power_iff {T : Set ZFSet.{u}} [TransitiveModel T]
    {a : ZFSet.{u}} (ha : a ∈ T) (P : ZFSet.{u} → Prop) :
    (∃ W ∈ T, PowerAt T a W ∧ P W) ↔ P (powersetIn T a) := by
  constructor
  · rintro ⟨W, hw, h, hp⟩
    have eq : W = powersetIn T a := by
      ext b
      rw [mem_powersetIn ha]
      exact ⟨fun hb ↦ ⟨trans hw hb, (h b (trans hw hb)).mp hb⟩,
        fun ⟨hb, hba⟩ ↦ (h b hb).mpr hba⟩
    exact eq ▸ hp
  · intro hp
    exact ⟨_, powersetIn_mem ha, fun b hb ↦ by rw [mem_powersetIn ha, and_iff_right hb], hp⟩

private theorem cover_iff (T : Set ZFSet.{u}) [TransitiveModel T] (V I O D : ZFSet.{u}) :
    CoverAt T V I O D ↔ CoverIn T V I O D := by
  refine and_congr_right fun _ ↦ and_congr ?_ Iff.rfl
  refine forall_congr' fun i ↦ imp_congr_right fun _ ↦ exists_congr fun U ↦
    and_congr_right fun hu ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
  exact bind_power_iff hu (fun W ↦ HasInjectionIn T W V)

private theorem expanded_iff (T : Set ZFSet.{u}) [TransitiveModel T] :
    Expanded T ↔ HypothesisIn T := by
  have hw : ZFSet.omega.{u} ∈ T := omega_mem
  have he := empty_mem T
  have ho := singleton_mem he
  have h : Expanded T ↔ ∃ V ∈ T, PowerAt T ZFSet.omega V ∧ ∃ I ∈ T, ∃ O ∈ T, ∃ D ∈ T,
      OrderOn I O ∧ CoverAt T V I O D ∧ ColumnsAt T ZFSet.omega ∅ {∅} V I O := by
    constructor
    · rintro ⟨_, _, rfl, _, _, rfl, _, _, rfl, h⟩
      exact h
    · exact fun h ↦ ⟨_, hw, rfl, _, he, rfl, _, ho, rfl, h⟩
  rw [h, bind_power_iff hw]
  simp only [cover_iff, columns_iff, HypothesisIn]

/-- A single closed first-order sentence expresses the two-column principle
in every transitive model. -/
public theorem exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ N : Set ZFSet.{0}, ∀ [TransitiveModel N], (Satisfies N φ ↔ HypothesisIn N) := by
  obtain ⟨φ, hφ⟩ := expanded_def.{0}.exists_formula
  refine ⟨_, isSentence_closeAll φ, fun N _ ↦ ?_⟩
  exact (realize_closeAll (nonempty (M := N)) φ.freeBound φ (Expanded N)
    (hφ N trans) (fun _ ↦ ∅) (fun _ ↦ empty_mem N)).trans (expanded_iff N)

end TopologyByExample.Forcing.CohenSymmetry
