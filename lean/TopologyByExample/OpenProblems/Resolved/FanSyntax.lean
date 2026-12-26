/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.FanModel

/-!
# A first-order sentence for the reflection principle

The set of natural numbers and its relative power set are bound as variables, so that one closed
sentence expresses the reflection principle in every transitive model.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.OpenProblems.Resolved.FanReflection

open Forcing Forcing.TransitiveModel Forcing.PureDelta0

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

private theorem hasInjection_def (a b : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ HasInjectionIn T (ρ a) (ρ b)) :=
  PureFormula.ex (injection_def (a + 1) (b + 1) 0).toPureFormula

/-- A quadruple belongs to the system, with the pairs bound as variables. -/
private theorem quadruple_def (i k x y t : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    ZFSet.pair (ZFSet.pair (ρ i) (ρ k)) (ZFSet.pair (ρ x) (ρ y)) ∈ ρ t) := by
  have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ z ∈ ρ t, ∃ s ∈ z, ∃ a ∈ s, ∃ b ∈ s,
      z = ZFSet.pair a b ∧ a = ZFSet.pair (ρ i) (ρ k) ∧ b = ZFSet.pair (ρ x) (ρ y)) :=
    bex t (bex 0 (bex 0 (bex 1 ((isPair 1 0 3).and
      ((isPair (i + 4) (k + 4) 1).and (isPair (x + 4) (y + 4) 0))))))
  refine h.of_iff fun ρ ↦ ?_
  constructor
  · rintro ⟨z, hz, _, _, a, _, b, _, rfl, rfl, rfl⟩
    exact hz
  · intro hm
    exact ⟨_, hm, _, ZFSet.mem_pair.mpr (.inr rfl), _, ZFSet.mem_pair.mpr (.inl rfl), _,
      ZFSet.mem_pair.mpr (.inr rfl), rfl, rfl, rfl⟩

private def SeparatesAt (N : Set ZFSet.{u}) (w L T n B Z : ZFSet.{u}) : Prop :=
  (∀ y ∈ L, ∃ F ∈ N, (∃ m ∈ w, HasBijectionIn N m F) ∧ ∀ x ∈ L, ZFSet.pair x y ∈ Z → x ∈ F) ∧
  ∀ i ∈ B, ∃ k ∈ n, ∃ x ∈ L, ∃ y ∈ L,
    ZFSet.pair (ZFSet.pair i k) (ZFSet.pair x y) ∈ T ∧ ZFSet.pair x y ∈ Z

private theorem separates_def (w L T n B Z : ℕ) :
    PureFormula (fun N : Set ZFSet.{u} ↦ fun ρ ↦
      SeparatesAt N (ρ w) (ρ L) (ρ T) (ρ n) (ρ B) (ρ Z)) :=
  (PureFormula.ball L (PureFormula.ex ((finite_def (w + 2) 0).and
    (ball (L + 2) ((pair_mem 0 2 (Z + 3)).imp (mem 0 1))).toPureFormula))).and
    (ball B (bex (n + 1) (bex (L + 2) (bex (L + 3)
      ((quadruple_def 3 2 1 0 (T + 4)).and (pair_mem 1 0 (Z + 4))))))).toPureFormula

private def FunctionAt (w L T : ZFSet.{u}) : Prop :=
  (∀ p ∈ T, ∃ i ∈ L, ∃ k ∈ w, ∃ x ∈ L, ∃ y ∈ L,
    ∃ s ∈ p, ∃ a ∈ s, ∃ b ∈ s, p = ZFSet.pair a b ∧ a = ZFSet.pair i k ∧ b = ZFSet.pair x y) ∧
  ∀ i ∈ L, ∀ k ∈ w, ∃ x ∈ L, ∃ y ∈ L,
    ZFSet.pair (ZFSet.pair i k) (ZFSet.pair x y) ∈ T ∧ ∀ x' ∈ L, ∀ y' ∈ L,
      ZFSet.pair (ZFSet.pair i k) (ZFSet.pair x' y') ∈ T → x' = x ∧ y' = y

private theorem function_def (w L T : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ FunctionAt (ρ w) (ρ L) (ρ T)) :=
  (ball T (bex (L + 1) (bex (w + 2) (bex (L + 3) (bex (L + 4) (bex 4 (bex 0 (bex 1
    ((isPair 1 0 7).and ((isPair 6 5 1).and (isPair 4 3 0)))))))))) ).and
  (ball L (ball (w + 1) (bex (L + 2) (bex (L + 3) ((quadruple_def 3 2 1 0 (T + 4)).and
    (ball (L + 4) (ball (L + 5) ((quadruple_def 5 4 1 0 (T + 6)).imp
      ((eq 1 3).and (eq 0 2))))))))))

private theorem function_iff (L T : ZFSet.{u}) : FunctionAt ZFSet.omega L T ↔
    ZFSet.IsFunc (ZFSet.prod L ZFSet.omega) (ZFSet.prod L L) T := by
  constructor
  · rintro ⟨h1, h2⟩
    have hsub : T ⊆ ZFSet.prod (ZFSet.prod L ZFSet.omega) (ZFSet.prod L L) := by
      intro p hp
      obtain ⟨i, hi, k, hk, x, hx, y, hy, _, _, _, _, _, _, rfl, rfl, rfl⟩ := h1 p hp
      exact ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hk⟩, ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩⟩
    refine ⟨hsub, fun d hd ↦ ?_⟩
    obtain ⟨i, hi, k, hk, rfl⟩ := ZFSet.mem_prod.mp hd
    obtain ⟨x, hx, y, hy, hm, hu⟩ := h2 i hi k hk
    refine ⟨_, hm, fun e he ↦ ?_⟩
    obtain ⟨x', hx', y', hy', rfl⟩ :=
      ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hsub he)).2
    obtain ⟨rfl, rfl⟩ := hu x' hx' y' hy' he
    rfl
  · intro h
    constructor
    · intro p hp
      obtain ⟨_, ha, _, hb, rfl⟩ := ZFSet.mem_prod.mp (h.1 hp)
      obtain ⟨i, hi, k, hk, rfl⟩ := ZFSet.mem_prod.mp ha
      obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hb
      exact ⟨i, hi, k, hk, x, hx, y, hy, _, ZFSet.mem_pair.mpr (.inr rfl), _,
        ZFSet.mem_pair.mpr (.inl rfl), _, ZFSet.mem_pair.mpr (.inr rfl), rfl, rfl, rfl⟩
    · intro i hi k hk
      obtain ⟨e, he, hu⟩ := h.2 _ (ZFSet.pair_mem_prod.mpr ⟨hi, hk⟩)
      obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (h.1 he)).2
      exact ⟨x, hx, y, hy, he, fun x' _ y' _ h' ↦ ZFSet.pair_inj.mp (hu _ h')⟩

private def ReflectAt (N : Set ZFSet.{u}) (w K L : ZFSet.{u}) : Prop :=
  ∀ n ∈ w, ∀ T ∈ N, FunctionAt w L T →
    (∀ B ∈ N, B ⊆ L → HasInjectionIn N B K → ∃ Z ∈ N, SeparatesAt N w L T n B Z) →
    ∃ Z ∈ N, SeparatesAt N w L T n L Z

private theorem reflect_def (w K L : ℕ) :
    PureFormula (fun N : Set ZFSet.{u} ↦ fun ρ ↦ ReflectAt N (ρ w) (ρ K) (ρ L)) :=
  PureFormula.ball w (PureFormula.all ((function_def (w + 2) (L + 2) 0).toPureFormula.imp
    ((PureFormula.all ((subset 0 (L + 3)).toPureFormula.imp ((hasInjection_def 0 (K + 3)).imp
      (PureFormula.ex (separates_def (w + 4) (L + 4) 2 3 1 0))))).imp
      (PureFormula.ex (separates_def (w + 3) (L + 3) 1 2 (L + 3) 0)))))

private theorem reflect_iff (N : Set ZFSet.{u}) (K L : ZFSet.{u}) :
    ReflectAt N ZFSet.omega K L ↔ ReflectIn N K L := by
  simp only [ReflectAt, ReflectIn, SeparatesAt, Separates, finite_iff, function_iff]

private def PowerAt (T : Set ZFSet.{u}) (a p : ZFSet.{u}) : Prop :=
  ∀ b ∈ T, b ∈ p ↔ b ⊆ a

private theorem power_def (a p : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ PowerAt T (ρ a) (ρ p)) :=
  PureFormula.all ((mem 0 (p + 1)).iff (subset 0 (a + 1))).toPureFormula

private def Expanded (N : Set ZFSet.{u}) : Prop :=
  ∃ w ∈ N, w = ZFSet.omega ∧ ∃ V ∈ N, PowerAt N w V ∧ ∃ K ∈ N, ∃ L ∈ N, w ⊆ K ∧
    HasInjectionIn N V L ∧ ¬ HasInjectionIn N V K ∧ ReflectAt N w K L

private theorem expanded_def : PureFormula (fun N : Set ZFSet.{u} ↦ fun _ ↦ Expanded N) :=
  PureFormula.ex ((isOmega 0).toPureFormula.and (PureFormula.ex ((power_def 1 0).and
    (PureFormula.ex (PureFormula.ex ((subset 3 1).toPureFormula.and
      ((hasInjection_def 2 0).and ((hasInjection_def 2 1).not.and (reflect_def 3 1 0)))))))))

private theorem expanded_iff (N : Set ZFSet.{u}) [TransitiveModel N] :
    Expanded N ↔ HypothesisIn N := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  constructor
  · rintro ⟨_, _, rfl, V, hV, hP, K, hK, L, hL, h⟩
    have he : V = powersetIn N ZFSet.omega := by
      ext b
      rw [mem_powersetIn hw]
      exact ⟨fun hb ↦ ⟨trans hV hb, (hP b (trans hV hb)).mp hb⟩, fun ⟨hb, h⟩ ↦ (hP b hb).mpr h⟩
    subst he
    rw [reflect_iff] at h
    exact ⟨K, hK, L, hL, h⟩
  · rintro ⟨K, hK, L, hL, h⟩
    rw [← reflect_iff] at h
    exact ⟨_, hw, rfl, _, powersetIn_mem hw, fun b hb ↦ by rw [mem_powersetIn hw, and_iff_right hb],
      K, hK, L, hL, h⟩

/-- A single closed first-order sentence expresses the reflection principle in every transitive
model. -/
theorem exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ N : Set ZFSet.{0}, ∀ [TransitiveModel N], (Satisfies N φ ↔ HypothesisIn N) := by
  obtain ⟨φ, hφ⟩ := expanded_def.{0}.exists_formula
  refine ⟨_, isSentence_closeAll φ, fun N _ ↦ ?_⟩
  exact (realize_closeAll (nonempty (M := N)) φ.freeBound φ (Expanded N)
    (hφ N trans) (fun _ ↦ ∅) (fun _ ↦ empty_mem N)).trans (expanded_iff N)

end TopologyByExample.OpenProblems.Resolved.FanReflection
