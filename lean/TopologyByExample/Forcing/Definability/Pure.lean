/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.Omega
public import TopologyByExample.Forcing.Model.Ordinals

/-!
# Predicates defined without parameters

A predicate is `PureDelta0` if one bounded formula without parameters defines it in every transitive
class, and a `PureFormula` if one formula does. The file gives the closure rules for both and forms
the universal closure of a formula.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-- A predicate on assignments `ℕ → ZFSet.{u}` defined by a parameter-free `Δ₀` formula
uniformly over every transitive class `T : Set ZFSet.{u}`. -/
structure PureDelta0 (P : (ℕ → ZFSet.{u}) → Prop) : Prop where
  exists_formula : ∃ φ : ZFFormula, IsDelta0Formula φ ∧
    ∀ (T : Set ZFSet.{u}), IsTransitiveClass T → ∀ (ρ : ℕ → ZFSet.{u}),
      (∀ i, ρ i ∈ T) → (Realize T φ ρ ↔ P ρ)

/-- A predicate on `(T, ρ)` defined by a parameter-free `ZFFormula` uniformly over every
transitive class `T : Set ZFSet.{u}`. -/
structure PureFormula (P : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop) : Prop where
  exists_formula : ∃ φ : ZFFormula,
    ∀ (T : Set ZFSet.{u}), IsTransitiveClass T → ∀ (ρ : ℕ → ZFSet.{u}),
      (∀ i, ρ i ∈ T) → (Realize T φ ρ ↔ P T ρ)

/-- Universal closure of `φ` over its first `k` free variables. -/
def closeAll : ℕ → ZFFormula → ZFFormula
  | 0, φ => φ
  | k + 1, φ => closeAll k (.all φ)

theorem freeBound_closeAll (k : ℕ) (φ : ZFFormula) :
    (closeAll k φ).freeBound = φ.freeBound - k := by
  induction k generalizing φ with
  | zero => simp only [closeAll, tsub_zero]
  | succ k ih =>
    simp only [closeAll, ih, ZFFormula.all, freeBound]
    omega

theorem isSentence_closeAll (φ : ZFFormula) : (closeAll φ.freeBound φ).IsSentence := by
  simp only [IsSentence, freeBound_closeAll, tsub_self]

theorem realize_closeAll {T : Set ZFSet.{u}} (hT : T.Nonempty) (k : ℕ) (φ : ZFFormula)
    (Q : Prop) (h : ∀ ρ, (∀ i, ρ i ∈ T) → (Realize T φ ρ ↔ Q)) :
    ∀ ρ, (∀ i, ρ i ∈ T) → (Realize T (closeAll k φ) ρ ↔ Q) := by
  induction k generalizing φ with
  | zero => exact h
  | succ k ih =>
    apply ih (.all φ)
    intro ρ hρ
    rw [realize_all]
    constructor
    · intro hall
      obtain ⟨c, hc⟩ := hT
      exact (h (envCons c ρ) (fun i => by cases i <;> [exact hc; exact hρ _])).mp (hall c hc)
    · intro hQ x hx
      exact (h (envCons x ρ) (fun i => by cases i <;> [exact hx; exact hρ _])).mpr hQ

namespace PureDelta0

theorem mem (i j : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ρ i ∈ ρ j) :=
  ⟨.mem i j, .mem i j, fun _ _ _ _ => Iff.rfl⟩

theorem eq (i j : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ρ i = ρ j) :=
  ⟨.eq i j, .eq i j, fun _ _ _ _ => Iff.rfl⟩

theorem not {P : (ℕ → ZFSet.{u}) → Prop} (h : PureDelta0 P) :
    PureDelta0 (fun ρ => ¬ P ρ) := by
  obtain ⟨φ, hd, hφ⟩ := h
  exact ⟨.not φ, .not hd, fun T hT ρ hρ => not_congr (hφ T hT ρ hρ)⟩

theorem and {P Q : (ℕ → ZFSet.{u}) → Prop} (hP : PureDelta0 P) (hQ : PureDelta0 Q) :
    PureDelta0 (fun ρ => P ρ ∧ Q ρ) := by
  obtain ⟨φ, hd1, hφ⟩ := hP
  obtain ⟨ψ, hd2, hψ⟩ := hQ
  exact ⟨.and φ ψ, .and hd1 hd2, fun T hT ρ hρ => and_congr (hφ T hT ρ hρ) (hψ T hT ρ hρ)⟩

theorem or {P Q : (ℕ → ZFSet.{u}) → Prop} (hP : PureDelta0 P) (hQ : PureDelta0 Q) :
    PureDelta0 (fun ρ => P ρ ∨ Q ρ) := by
  obtain ⟨φ, hd1, hφ⟩ := hP
  obtain ⟨ψ, hd2, hψ⟩ := hQ
  exact ⟨φ.or ψ, .not (.and (.not hd1) (.not hd2)), fun T hT ρ hρ => by
    rw [realize_or, hφ T hT ρ hρ, hψ T hT ρ hρ]⟩

theorem imp {P Q : (ℕ → ZFSet.{u}) → Prop} (hP : PureDelta0 P) (hQ : PureDelta0 Q) :
    PureDelta0 (fun ρ => P ρ → Q ρ) := by
  obtain ⟨φ, hd1, hφ⟩ := hP
  obtain ⟨ψ, hd2, hψ⟩ := hQ
  exact ⟨φ.imp ψ, .not (.and hd1 (.not hd2)), fun T hT ρ hρ => by
    rw [realize_imp, hφ T hT ρ hρ, hψ T hT ρ hρ]⟩

theorem of_iff {P Q : (ℕ → ZFSet.{u}) → Prop} (hP : PureDelta0 P) (h : ∀ ρ, P ρ ↔ Q ρ) :
    PureDelta0 Q := by
  obtain ⟨φ, hd, hφ⟩ := hP
  exact ⟨φ, hd, fun T hT ρ hρ => (hφ T hT ρ hρ).trans (h ρ)⟩

theorem iff {P Q : (ℕ → ZFSet.{u}) → Prop} (hP : PureDelta0 P) (hQ : PureDelta0 Q) :
    PureDelta0 (fun ρ => P ρ ↔ Q ρ) :=
  ((hP.imp hQ).and (hQ.imp hP)).of_iff fun _ => iff_def.symm

theorem reindex {P : (ℕ → ZFSet.{u}) → Prop} (hP : PureDelta0 P) (f : ℕ → ℕ) :
    PureDelta0 (fun ρ => P (ρ ∘ f)) := by
  obtain ⟨φ, hd, hφ⟩ := hP
  have hre : ∀ {ψ} (h : IsDelta0Formula ψ) (g : ℕ → ℕ), IsDelta0Formula (ψ.reindex g) := by
    intro ψ h; induction h with
    | mem i j => intro g; exact .mem (g i) (g j)
    | eq i j => intro g; exact .eq (g i) (g j)
    | not _ ih => intro g; exact .not (ih g)
    | and _ _ ih1 ih2 => intro g; exact .and (ih1 g) (ih2 g)
    | bex k _ ih => intro g; exact .bex (g k) (ih (liftMap g))
  exact ⟨φ.reindex f, hre hd f, fun T hT ρ hρ => by
    rw [realize_reindex]; exact hφ T hT (ρ ∘ f) (fun i => hρ (f i))⟩

theorem bex (k : ℕ) {P : (ℕ → ZFSet.{u}) → Prop} (hP : PureDelta0 P) :
    PureDelta0 (fun ρ => ∃ x ∈ ρ k, P (envCons x ρ)) := by
  obtain ⟨φ, hd, hφ⟩ := hP
  refine ⟨ZFFormula.bex k φ, .bex k hd, fun T hT ρ hρ => ?_⟩
  rw [realize_bex_of_transitive hT (hρ k)]
  refine exists_congr fun x => and_congr_right fun hx => hφ T hT (envCons x ρ) ?_
  intro i; cases i with
  | zero => exact hT (hρ k) hx
  | succ i => exact hρ i

theorem ball (k : ℕ) {P : (ℕ → ZFSet.{u}) → Prop} (hP : PureDelta0 P) :
    PureDelta0 (fun ρ => ∀ x ∈ ρ k, P (envCons x ρ)) := by
  obtain ⟨φ, hd, hφ⟩ := hP
  refine ⟨ZFFormula.ball k φ, .not (.bex k (.not hd)), fun T hT ρ hρ => ?_⟩
  rw [realize_ball_of_transitive hT (hρ k)]
  refine forall_congr' fun x => imp_congr_right fun hx => hφ T hT (envCons x ρ) ?_
  intro i; cases i with
  | zero => exact hT (hρ k) hx
  | succ i => exact hρ i

theorem toPureFormula {P : (ℕ → ZFSet.{u}) → Prop} (h : PureDelta0 P) :
    PureFormula (fun _ ρ => P ρ) := by
  obtain ⟨φ, _, hφ⟩ := h
  exact ⟨φ, hφ⟩

theorem subset (i j : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ρ i ⊆ ρ j) :=
  ⟨ZFFormula.subset i j, isDelta0_subset i j,
    fun _ hT _ hρ => realize_subset hT (hρ i)⟩

theorem isEmpty (i : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ρ i = ∅) :=
  ⟨ZFFormula.isEmpty i, isDelta0_isEmpty i,
    fun _ hT _ hρ => realize_isEmpty hT (hρ i)⟩

theorem isUPair (x y u : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ρ u = ({ρ x, ρ y} : ZFSet.{u})) :=
  ⟨ZFFormula.isUPair x y u, isDelta0_isUPair x y u,
    fun _ hT _ hρ => realize_isUPair hT (hρ u)⟩

theorem isPair (x y p : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ρ p = ZFSet.pair (ρ x) (ρ y)) :=
  ⟨ZFFormula.isPair x y p, isDelta0_isPair x y p,
    fun _ hT _ hρ => realize_isPair hT (hρ p)⟩

theorem isSucc (x y : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ρ y = insert (ρ x) (ρ x)) :=
  ⟨ZFFormula.isSucc x y, isDelta0_isSucc x y,
    fun _ hT _ hρ => realize_isSucc hT (hρ x) (hρ y)⟩

theorem isOrdinal (i : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ZFSet.IsOrdinal (ρ i)) :=
  ⟨ZFFormula.isOrdinal i, isDelta0_isOrdinal i,
    fun _ hT _ hρ => realize_isOrdinal hT (hρ i)⟩

theorem isFunc (a b f : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ZFSet.IsFunc (ρ a) (ρ b) (ρ f)) :=
  ⟨ZFFormula.isFunc a b f, isDelta0_isFunc a b f,
    fun _ hT _ hρ => realize_isFunc hT (hρ a) (hρ b) (hρ f)⟩

theorem isOmega (w : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ρ w = ZFSet.omega) :=
  ⟨ZFFormula.isOmega w, isDelta0_isOmega w,
    fun _ hT _ hρ => realize_isOmega_iff hT (hρ w)⟩

theorem pair_mem (x y r : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ZFSet.pair (ρ x) (ρ y) ∈ ρ r) :=
  (bex r (isPair (x + 1) (y + 1) 0)).of_iff fun _ =>
    ⟨fun ⟨_, hp, heq⟩ => heq ▸ hp, fun h => ⟨_, h, rfl⟩⟩

theorem isNat (n : ℕ) (i : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ρ i = zfNat.{u} n) := by
  induction n generalizing i with
  | zero => exact isEmpty i
  | succ n ih =>
    have h := bex i ((ih 0).and (isSucc 0 (i + 1)))
    exact h.of_iff fun ρ => by
      constructor
      · rintro ⟨x, _, rfl, heq⟩; exact heq
      · intro heq; exact ⟨zfNat n, heq ▸ ZFSet.mem_insert _ _, rfl, heq⟩

theorem isLimitOrdinal (i : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => IsLimitOrdinal (ρ i)) := by
  have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.IsOrdinal (ρ i) ∧ ρ i ≠ ∅ ∧ ∀ β ∈ ρ i, ∃ γ ∈ ρ i, γ = insert β β) :=
    (isOrdinal i).and (((isEmpty i).not).and (ball i (bex (i + 1) (isSucc 1 0))))
  exact h.of_iff fun ρ => and_congr_right fun _ => and_congr_right fun _ =>
    forall_congr' fun β => imp_congr_right fun _ =>
      ⟨fun ⟨γ, hγ, heq⟩ => heq ▸ hγ, fun h => ⟨insert β β, h, rfl⟩⟩

theorem isUnion (x y u : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ρ u = ρ x ∪ ρ y) := by
  have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ z ∈ ρ u, z ∈ ρ x ∨ z ∈ ρ y) ∧ (∀ z ∈ ρ x, z ∈ ρ u) ∧ (∀ z ∈ ρ y, z ∈ ρ u)) :=
    (ball u ((mem 0 (x + 1)).or (mem 0 (y + 1)))).and
      ((ball x (mem 0 (u + 1))).and (ball y (mem 0 (u + 1))))
  exact h.of_iff fun ρ => by
    constructor
    · rintro ⟨h1, h2, h3⟩; ext z; rw [ZFSet.mem_union]
      exact ⟨h1 z, fun h => h.elim (h2 z) (h3 z)⟩
    · intro heq; rw [heq]
      exact ⟨fun _ hz => ZFSet.mem_union.mp hz, fun _ hz => ZFSet.mem_union.mpr (Or.inl hz),
        fun _ hz => ZFSet.mem_union.mpr (Or.inr hz)⟩

theorem isSUnion (x u : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ρ u = ZFSet.sUnion (ρ x)) := by
  have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ z ∈ ρ u, ∃ w ∈ ρ x, z ∈ w) ∧ (∀ w ∈ ρ x, ∀ z ∈ w, z ∈ ρ u)) :=
    (ball u (bex (x + 1) (mem 1 0))).and (ball x (ball 0 (mem 0 (u + 2))))
  exact h.of_iff fun ρ => by
    constructor
    · rintro ⟨h1, h2⟩; ext z; rw [ZFSet.mem_sUnion]
      exact ⟨h1 z, fun ⟨w, hw, hzw⟩ => h2 w hw z hzw⟩
    · intro heq; rw [heq]
      exact ⟨fun _ hz => ZFSet.mem_sUnion.mp hz,
        fun w hw z hzw => ZFSet.mem_sUnion.mpr ⟨w, hw, hzw⟩⟩

theorem isInsert (x y u : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ρ u = insert (ρ x) (ρ y)) := by
  have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ z ∈ ρ u, z = ρ x ∨ z ∈ ρ y) ∧ ρ x ∈ ρ u ∧ (∀ z ∈ ρ y, z ∈ ρ u)) :=
    (ball u ((eq 0 (x + 1)).or (mem 0 (y + 1)))).and
      ((mem x u).and (ball y (mem 0 (u + 1))))
  exact h.of_iff fun ρ => by
    constructor
    · rintro ⟨h1, h2, h3⟩; ext z; rw [ZFSet.mem_insert_iff]
      exact ⟨h1 z, fun h => h.elim (fun h => h ▸ h2) (h3 z)⟩
    · intro heq; rw [heq]
      exact ⟨fun _ hz => ZFSet.mem_insert_iff.mp hz, ZFSet.mem_insert _ _,
        fun _ hz => ZFSet.mem_insert_of_mem _ hz⟩

end PureDelta0

namespace PureFormula

theorem not {P : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (h : PureFormula P) :
    PureFormula (fun T ρ => ¬ P T ρ) := by
  obtain ⟨φ, hφ⟩ := h
  exact ⟨.not φ, fun T hT ρ hρ => not_congr (hφ T hT ρ hρ)⟩

theorem and {P Q : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hP : PureFormula P) (hQ : PureFormula Q) :
    PureFormula (fun T ρ => P T ρ ∧ Q T ρ) := by
  obtain ⟨φ, hφ⟩ := hP; obtain ⟨ψ, hψ⟩ := hQ
  exact ⟨.and φ ψ, fun T hT ρ hρ => and_congr (hφ T hT ρ hρ) (hψ T hT ρ hρ)⟩

theorem or {P Q : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hP : PureFormula P) (hQ : PureFormula Q) :
    PureFormula (fun T ρ => P T ρ ∨ Q T ρ) := by
  obtain ⟨φ, hφ⟩ := hP; obtain ⟨ψ, hψ⟩ := hQ
  exact ⟨φ.or ψ, fun T hT ρ hρ => by rw [realize_or, hφ T hT ρ hρ, hψ T hT ρ hρ]⟩

theorem imp {P Q : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hP : PureFormula P) (hQ : PureFormula Q) :
    PureFormula (fun T ρ => P T ρ → Q T ρ) := by
  obtain ⟨φ, hφ⟩ := hP; obtain ⟨ψ, hψ⟩ := hQ
  exact ⟨φ.imp ψ, fun T hT ρ hρ => by rw [realize_imp, hφ T hT ρ hρ, hψ T hT ρ hρ]⟩

theorem iff {P Q : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hP : PureFormula P) (hQ : PureFormula Q) :
    PureFormula (fun T ρ => P T ρ ↔ Q T ρ) := by
  obtain ⟨φ, hφ⟩ := hP; obtain ⟨ψ, hψ⟩ := hQ
  exact ⟨φ.iff ψ, fun T hT ρ hρ => by rw [realize_iff, hφ T hT ρ hρ, hψ T hT ρ hρ]⟩

theorem of_iff {P Q : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hP : PureFormula P)
    (h : ∀ T, IsTransitiveClass T → ∀ ρ, (∀ i, ρ i ∈ T) → (P T ρ ↔ Q T ρ)) :
    PureFormula Q := by
  obtain ⟨φ, hφ⟩ := hP
  exact ⟨φ, fun T hT ρ hρ => (hφ T hT ρ hρ).trans (h T hT ρ hρ)⟩

theorem reindex {P : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hP : PureFormula P) (f : ℕ → ℕ) :
    PureFormula (fun T ρ => P T (ρ ∘ f)) := by
  obtain ⟨φ, hφ⟩ := hP
  exact ⟨φ.reindex f, fun T hT ρ hρ => by
    rw [realize_reindex]; exact hφ T hT (ρ ∘ f) (fun i => hρ (f i))⟩

theorem ex {P : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hP : PureFormula P) :
    PureFormula (fun T ρ => ∃ x ∈ T, P T (envCons x ρ)) := by
  obtain ⟨φ, hφ⟩ := hP
  refine ⟨.ex φ, fun T hT ρ hρ => ?_⟩
  rw [realize_ex]
  refine exists_congr fun x => and_congr_right fun hx => hφ T hT (envCons x ρ) ?_
  intro i; cases i <;> [exact hx; exact hρ _]

theorem all {P : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hP : PureFormula P) :
    PureFormula (fun T ρ => ∀ x ∈ T, P T (envCons x ρ)) := by
  obtain ⟨φ, hφ⟩ := hP
  refine ⟨.all φ, fun T hT ρ hρ => ?_⟩
  rw [realize_all]
  refine forall_congr' fun x => imp_congr_right fun hx => hφ T hT (envCons x ρ) ?_
  intro i; cases i <;> [exact hx; exact hρ _]

theorem bex (k : ℕ) {P : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hP : PureFormula P) :
    PureFormula (fun T ρ => ∃ x ∈ ρ k, P T (envCons x ρ)) := by
  obtain ⟨φ, hφ⟩ := hP
  refine ⟨ZFFormula.bex k φ, fun T hT ρ hρ => ?_⟩
  rw [realize_bex_of_transitive hT (hρ k)]
  refine exists_congr fun x => and_congr_right fun hx => hφ T hT (envCons x ρ) ?_
  intro i; cases i <;> [exact hT (hρ k) hx; exact hρ _]

theorem ball (k : ℕ) {P : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hP : PureFormula P) :
    PureFormula (fun T ρ => ∀ x ∈ ρ k, P T (envCons x ρ)) := by
  obtain ⟨φ, hφ⟩ := hP
  refine ⟨ZFFormula.ball k φ, fun T hT ρ hρ => ?_⟩
  rw [realize_ball_of_transitive hT (hρ k)]
  refine forall_congr' fun x => imp_congr_right fun hx => hφ T hT (envCons x ρ) ?_
  intro i; cases i <;> [exact hT (hρ k) hx; exact hρ _]

end PureFormula

end TopologyByExample.Forcing
