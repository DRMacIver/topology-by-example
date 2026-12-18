/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Layer006

/-!
# Gödel's Constructible Universe `L`: Basic Hierarchy and Satisfaction

This file develops the foundational infrastructure for Gödel's constructible universe `L`
inside `ZFSet.{u}`:

1. **Parameter-free formula combinators** (`PureDelta0`, `PureFormula`) for building concrete
   `ZFFormula`s whose semantics are uniform across every transitive class `T`.
2. **Formula coding** (`codeFormula`, `codedFormulas`, `formDepth`, `formOrder`) together with
   their `Δ₀` characterizations (`IsFormationSeq`, `IsCodedFormulas`, `IsFormDepth`, `IsFormOrder`)
   and absoluteness for transitive classes containing `ω` and closed under pairing and union.
3. **Internal Tarski satisfaction and definable powerset** (`finSeqs`, `consFinSeq`, `satRel`,
   `defPowerset`, `defPowersetOrder`) together with their `Δ₀` characterizations and uniqueness.
4. **The constructible hierarchy** (`lStage`, `lOrder`, `constructibleClass`) and their core
   transitivity, rank, and canonical well-ordering end-extension properties.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-! ### Parameter-free `Δ₀` and first-order formula combinators -/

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

/-! ### Coding `ZFFormula` into `ZFSet.{u}` -/

/-- Encode a `ZFFormula` as a hereditarily finite `ZFSet.{u}` using tags `0..4`. -/
def codeFormula : ZFFormula → ZFSet.{u}
  | .mem i j => ZFSet.pair (zfNat 0) (ZFSet.pair (zfNat i) (zfNat j))
  | .eq i j => ZFSet.pair (zfNat 1) (ZFSet.pair (zfNat i) (zfNat j))
  | .not φ => ZFSet.pair (zfNat 2) (codeFormula φ)
  | .and φ ψ => ZFSet.pair (zfNat 3) (ZFSet.pair (codeFormula φ) (codeFormula ψ))
  | .ex φ => ZFSet.pair (zfNat 4) (codeFormula φ)

theorem zfNat_mem_zfNat_iff (m n : ℕ) : zfNat.{u} m ∈ zfNat.{u} n ↔ m < n := by
  induction n with
  | zero => simp only [zfNat, ZFSet.notMem_empty, not_lt_zero]
  | succ n ih =>
    simp only [zfNat, ZFSet.mem_insert_iff, ih, Nat.lt_succ_iff, le_iff_eq_or_lt]
    constructor
    · rintro (h | h)
      · exact Or.inl (zfNat_injective h)
      · exact Or.inr h
    · rintro (rfl | h)
      · exact Or.inl rfl
      · exact Or.inr h

theorem zfNat_ne_of_ne {m n : ℕ} (h : m ≠ n) : zfNat.{u} m ≠ zfNat.{u} n :=
  fun heq => h (zfNat_injective heq)

theorem codeFormula_injective : Function.Injective (codeFormula.{u}) := by
  intro φ
  induction φ with
  | mem i j =>
    intro ψ h; cases ψ with
    | mem i' j' =>
      have h1 := (ZFSet.pair_inj.mp h).2
      have h2 := ZFSet.pair_inj.mp h1
      rw [zfNat_injective h2.1, zfNat_injective h2.2]
    | _ => exact (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h).1).elim
  | eq i j =>
    intro ψ h; cases ψ with
    | eq i' j' =>
      have h1 := (ZFSet.pair_inj.mp h).2
      have h2 := ZFSet.pair_inj.mp h1
      rw [zfNat_injective h2.1, zfNat_injective h2.2]
    | _ => exact (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h).1).elim
  | not φ ih =>
    intro ψ h; cases ψ with
    | not ψ => exact congrArg ZFFormula.not (ih (ZFSet.pair_inj.mp h).2)
    | _ => exact (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h).1).elim
  | and φ₁ φ₂ ih₁ ih₂ =>
    intro ψ h; cases ψ with
    | and ψ₁ ψ₂ =>
      have h2 := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp h).2
      rw [ih₁ h2.1, ih₂ h2.2]
    | _ => exact (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h).1).elim
  | ex φ ih =>
    intro ψ h; cases ψ with
    | ex ψ => exact congrArg ZFFormula.ex (ih (ZFSet.pair_inj.mp h).2)
    | _ => exact (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h).1).elim

/-- The set of all coded `ZFFormula`s inside `ZFSet.{u}`. -/
def codedFormulas : ZFSet.{u} :=
  ZFSet.range (codeFormula.{u})

theorem mem_codedFormulas {x : ZFSet.{u}} :
    x ∈ codedFormulas.{u} ↔ ∃ φ : ZFFormula, codeFormula.{u} φ = x :=
  ZFSet.mem_range

theorem codeFormula_mem_codedFormulas (φ : ZFFormula) :
    codeFormula.{u} φ ∈ codedFormulas.{u} :=
  mem_codedFormulas.mpr ⟨φ, rfl⟩

/-- Syntactic depth of a `ZFFormula`. -/
def formDepthNat : ZFFormula → ℕ
  | .mem _ _ => 0
  | .eq _ _ => 0
  | .not φ => formDepthNat φ + 1
  | .and φ ψ => max (formDepthNat φ) (formDepthNat ψ) + 1
  | .ex φ => formDepthNat φ + 1

/-- Function `codedFormulas → ω` assigning each coded formula its syntactic depth. -/
def formDepth : ZFSet.{u} :=
  ZFSet.range (fun φ : ZFFormula => ZFSet.pair (codeFormula.{u} φ) (zfNat.{u} (formDepthNat φ)))

theorem mem_formDepth {p : ZFSet.{u}} :
    p ∈ formDepth.{u} ↔ ∃ φ : ZFFormula,
      p = ZFSet.pair (codeFormula.{u} φ) (zfNat.{u} (formDepthNat φ)) := by
  simp only [formDepth, ZFSet.mem_range, eq_comm]

theorem pair_mem_formDepth {φ : ZFFormula} {d : ZFSet.{u}} :
    ZFSet.pair (codeFormula.{u} φ) d ∈ formDepth.{u} ↔ d = zfNat.{u} (formDepthNat φ) := by
  rw [mem_formDepth]
  constructor
  · rintro ⟨ψ, hp⟩
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hp
    rw [← codeFormula_injective h1] at h2
    exact h2
  · rintro rfl; exact ⟨φ, rfl⟩

/-- Canonical tag number `0..4` of a `ZFFormula`. -/
def formTag : ZFFormula → ℕ
  | .mem _ _ => 0
  | .eq _ _ => 1
  | .not _ => 2
  | .and _ _ => 3
  | .ex _ => 4

/-- Structural tie-breaker order on `ZFFormula` (used only between formulas of equal depth). -/
def formSubLt : ZFFormula → ZFFormula → Prop
  | .mem i₁ j₁, .mem i₂ j₂ => i₁ < i₂ ∨ (i₁ = i₂ ∧ j₁ < j₂)
  | .eq i₁ j₁, .eq i₂ j₂ => i₁ < i₂ ∨ (i₁ = i₂ ∧ j₁ < j₂)
  | .not φ₁, .not φ₂ => formDepthNat φ₁ < formDepthNat φ₂ ∨
      (formDepthNat φ₁ = formDepthNat φ₂ ∧ formSubLt φ₁ φ₂)
  | .and φ₁ ψ₁, .and φ₂ ψ₂ =>
      (formDepthNat φ₁ < formDepthNat φ₂ ∨
        (formDepthNat φ₁ = formDepthNat φ₂ ∧ formSubLt φ₁ φ₂)) ∨
      (φ₁ = φ₂ ∧ (formDepthNat ψ₁ < formDepthNat ψ₂ ∨
        (formDepthNat ψ₁ = formDepthNat ψ₂ ∧ formSubLt ψ₁ ψ₂)))
  | .ex φ₁, .ex φ₂ => formDepthNat φ₁ < formDepthNat φ₂ ∨
      (formDepthNat φ₁ = formDepthNat φ₂ ∧ formSubLt φ₁ φ₂)
  | φ, ψ => formTag φ < formTag ψ

/-- Canonical strict total well-ordering on `ZFFormula`: compare syntactic depth first, then
`formSubLt`. -/
def formLt (φ ψ : ZFFormula) : Prop :=
  formDepthNat φ < formDepthNat ψ ∨ (formDepthNat φ = formDepthNat ψ ∧ formSubLt φ ψ)

theorem formLt_irrefl (φ : ZFFormula) : ¬ formLt φ φ := by
  induction φ with
  | mem i j => simp only [formLt, lt_self_iff_false, formSubLt, and_false, or_self,
      not_false_eq_true]
  | eq i j => simp only [formLt, lt_self_iff_false, formSubLt, and_false, or_self,
      not_false_eq_true]
  | not φ ih =>
    rintro (h | ⟨_, h⟩)
    · exact Nat.lt_irrefl _ h
    · exact ih h
  | and φ ψ ih₁ ih₂ =>
    rintro (h | ⟨_, h⟩)
    · exact Nat.lt_irrefl _ h
    · rcases h with h1 | ⟨_, h2⟩
      · exact ih₁ h1
      · exact ih₂ h2
  | ex φ ih =>
    rintro (h | ⟨_, h⟩)
    · exact Nat.lt_irrefl _ h
    · exact ih h

theorem formLt_trans {φ ψ χ : ZFFormula} (h1 : formLt φ ψ) (h2 : formLt ψ χ) :
    formLt φ χ := by
  have hAux : ∀ n, ∀ φ ψ χ, formDepthNat φ ≤ n → formLt φ ψ → formLt ψ χ → formLt φ χ := by
    intro n; induction n with
    | zero =>
      intro φ ψ χ hφ h1 h2
      rcases h1 with hd1 | ⟨heq1, hs1⟩ <;> rcases h2 with hd2 | ⟨heq2, hs2⟩
      · exact Or.inl (lt_trans hd1 hd2)
      · exact Or.inl (heq2 ▸ hd1)
      · exact Or.inl (heq1.symm ▸ hd2)
      · right; refine ⟨heq1.trans heq2, ?_⟩
        cases φ <;> cases ψ <;> cases χ <;>
          simp only [formDepthNat, Nat.le_zero, Nat.add_eq_zero_iff, one_ne_zero,
            and_false] at hφ heq1 heq2
        all_goals simp only [formSubLt, formTag] at hs1 hs2 ⊢; omega
    | succ n ih =>
      intro φ ψ χ hφ h1 h2
      rcases h1 with hd1 | ⟨heq1, hs1⟩ <;> rcases h2 with hd2 | ⟨heq2, hs2⟩
      · exact Or.inl (lt_trans hd1 hd2)
      · exact Or.inl (heq2 ▸ hd1)
      · exact Or.inl (heq1.symm ▸ hd2)
      · right; refine ⟨heq1.trans heq2, ?_⟩
        cases φ <;> cases ψ <;> cases χ
        all_goals
          try (simp only [formSubLt, formTag] at hs1 hs2 ⊢; omega)
        · exact ih _ _ _ (by simp only [formDepthNat, add_le_add_iff_right] at hφ; omega) hs1 hs2
        · rcases hs1 with h1' | ⟨rfl, h1'⟩ <;> rcases hs2 with h2' | ⟨rfl, h2'⟩
          · exact Or.inl (ih _ _ _ (by simp [formDepthNat] at hφ; omega) h1' h2')
          · exact Or.inl h1'
          · exact Or.inl h2'
          · exact Or.inr ⟨rfl, ih _ _ _ (by simp [formDepthNat] at hφ; omega) h1' h2'⟩
        · exact ih _ _ _ (by simp only [formDepthNat, add_le_add_iff_right] at hφ; omega) hs1 hs2
  exact hAux (formDepthNat φ) φ ψ χ le_rfl h1 h2

theorem formLt_trichotomous (φ ψ : ZFFormula) :
    formLt φ ψ ∨ φ = ψ ∨ formLt ψ φ := by
  have hAux : ∀ d, ∀ φ ψ, formDepthNat φ = d → formLt φ ψ ∨ φ = ψ ∨ formLt ψ φ := by
    intro d
    refine Nat.strong_induction_on d fun d ih φ ψ hφd => ?_
    by_cases hd : formDepthNat φ = formDepthNat ψ
    · have hTag : ∀ a b : ZFFormula, formDepthNat a = formDepthNat b →
          formTag a < formTag b → formLt a b := fun a b hab ht => by
        right; refine ⟨hab, ?_⟩
        cases a <;> cases b <;> simp [formTag, formSubLt] at ht ⊢
      by_cases ht : formTag φ = formTag ψ
      · cases φ with
        | mem i₁ j₁ =>
          cases ψ with
          | mem i₂ j₂ =>
            rcases lt_trichotomy i₁ i₂ with hi | rfl | hi
            · exact Or.inl (Or.inr ⟨hd, Or.inl hi⟩)
            · rcases lt_trichotomy j₁ j₂ with hj | rfl | hj
              · exact Or.inl (Or.inr ⟨hd, Or.inr ⟨rfl, hj⟩⟩)
              · exact Or.inr (Or.inl rfl)
              · exact Or.inr (Or.inr (Or.inr ⟨hd.symm, Or.inr ⟨rfl, hj⟩⟩))
            · exact Or.inr (Or.inr (Or.inr ⟨hd.symm, Or.inl hi⟩))
          | _ => simp [formTag] at ht
        | eq i₁ j₁ =>
          cases ψ with
          | eq i₂ j₂ =>
            rcases lt_trichotomy i₁ i₂ with hi | rfl | hi
            · exact Or.inl (Or.inr ⟨hd, Or.inl hi⟩)
            · rcases lt_trichotomy j₁ j₂ with hj | rfl | hj
              · exact Or.inl (Or.inr ⟨hd, Or.inr ⟨rfl, hj⟩⟩)
              · exact Or.inr (Or.inl rfl)
              · exact Or.inr (Or.inr (Or.inr ⟨hd.symm, Or.inr ⟨rfl, hj⟩⟩))
            · exact Or.inr (Or.inr (Or.inr ⟨hd.symm, Or.inl hi⟩))
          | _ => simp [formTag] at ht
        | not φ₁ =>
          cases ψ with
          | not ψ₁ =>
            rcases ih _ (by simp only [formDepthNat] at hφd; omega) φ₁ ψ₁ rfl with h | rfl | h
            · exact Or.inl (Or.inr ⟨hd, h⟩)
            · exact Or.inr (Or.inl rfl)
            · exact Or.inr (Or.inr (Or.inr ⟨hd.symm, h⟩))
          | _ => simp [formTag] at ht
        | and φ₁ φ₂ =>
          cases ψ with
          | and ψ₁ ψ₂ =>
            rcases ih _ (by simp only [formDepthNat] at hφd; omega) φ₁ ψ₁ rfl with h | rfl | h
            · exact Or.inl (Or.inr ⟨hd, Or.inl h⟩)
            · rcases ih _ (by simp only [formDepthNat] at hφd; omega) φ₂ ψ₂ rfl with h' | rfl | h'
              · exact Or.inl (Or.inr ⟨hd, Or.inr ⟨rfl, h'⟩⟩)
              · exact Or.inr (Or.inl rfl)
              · exact Or.inr (Or.inr (Or.inr ⟨hd.symm, Or.inr ⟨rfl, h'⟩⟩))
            · exact Or.inr (Or.inr (Or.inr ⟨hd.symm, Or.inl h⟩))
          | _ => simp [formTag] at ht
        | ex φ₁ =>
          cases ψ with
          | ex ψ₁ =>
            rcases ih _ (by simp only [formDepthNat] at hφd; omega) φ₁ ψ₁ rfl with h | rfl | h
            · exact Or.inl (Or.inr ⟨hd, h⟩)
            · exact Or.inr (Or.inl rfl)
            · exact Or.inr (Or.inr (Or.inr ⟨hd.symm, h⟩))
          | _ => simp [formTag] at ht
      · rcases lt_or_gt_of_ne ht with h | h
        · exact Or.inl (hTag φ ψ hd h)
        · exact Or.inr (Or.inr (hTag ψ φ hd.symm h))
    · rcases lt_or_gt_of_ne hd with h | h
      · exact Or.inl (Or.inl h)
      · exact Or.inr (Or.inr (Or.inl h))
  exact hAux (formDepthNat φ) φ ψ rfl

theorem wellFounded_formLt : WellFounded formLt := by
  have hAcc : ∀ d, ∀ φ, formDepthNat φ = d → Acc formLt φ := by
    intro d
    refine Nat.strong_induction_on d fun d ih => ?_
    -- Within a fixed depth `d`, induct on `formTag` (and on `ℕ × ℕ` for tags 0, 1).
    have hSub : ∀ t, ∀ φ, formDepthNat φ = d → formTag φ = t → Acc formLt φ := by
      intro t
      refine Nat.strong_induction_on t fun t iht => ?_
      intro φ hφd hφt
      cases φ with
      | mem i j =>
        have hIJ : ∀ p : ℕ × ℕ, Acc (Prod.Lex (· < ·) (· < ·)) p :=
          (WellFounded.prod_lex wellFounded_lt wellFounded_lt).apply
        have hMem : ∀ p : ℕ × ℕ, Acc formLt (.mem p.1 p.2) := fun p =>
          (hIJ p).rec fun ⟨i', j'⟩ _ ihp =>
            Acc.intro _ fun ψ hψ => by
              rcases hψ with hd | ⟨_, hs⟩
              · simp only [formDepthNat, not_lt_zero] at hd
              · cases ψ with
                | mem i'' j'' =>
                  exact ihp (i'', j'') (by
                    rcases hs with h1 | ⟨rfl, h2⟩
                    · exact Prod.Lex.left _ _ h1
                    · exact Prod.Lex.right _ h2)
                | _ => simp [formSubLt, formTag] at hs
        exact hMem (i, j)
      | eq i j =>
        have hIJ : ∀ p : ℕ × ℕ, Acc (Prod.Lex (· < ·) (· < ·)) p :=
          (WellFounded.prod_lex wellFounded_lt wellFounded_lt).apply
        have hEq : ∀ p : ℕ × ℕ, Acc formLt (.eq p.1 p.2) := fun p =>
          (hIJ p).rec fun ⟨i', j'⟩ _ ihp =>
            Acc.intro _ fun ψ hψ => by
              rcases hψ with hd | ⟨heq, hs⟩
              · simp only [formDepthNat, not_lt_zero] at hd
              · cases ψ with
                | mem i'' j'' =>
                  exact iht 0 (by simp only [formTag] at hφt; omega) (.mem i'' j'')
                    (by simpa only [formDepthNat] using hφd) rfl
                | eq i'' j'' =>
                  exact ihp (i'', j'') (by
                    rcases hs with h1 | ⟨rfl, h2⟩
                    · exact Prod.Lex.left _ _ h1
                    · exact Prod.Lex.right _ h2)
                | _ => simp [formSubLt, formTag] at hs
        exact hEq (i, j)
      | not φ₁ =>
        have h1 : Acc formLt φ₁ := ih _ (by simp only [formDepthNat] at hφd; omega) _ rfl
        have hNot : ∀ x, Acc formLt x → formDepthNat x + 1 = d → Acc formLt (.not x) := by
          intro x hx; induction hx with
          | intro x _ ihx =>
            intro hxd
            refine Acc.intro _ fun ψ hψ => ?_
            rcases hψ with hd | ⟨heq, hs⟩
            · exact ih _ (by simp only [formDepthNat, Order.lt_add_one_iff] at hd hxd; omega) _ rfl
            · by_cases htag : formTag ψ = 2
              · cases ψ with
                | not ψ₁ =>
                  exact ihx ψ₁ hs (by simp [formDepthNat] at heq hxd; omega)
                | _ => simp [formTag] at htag
              · have hlt : formTag ψ < 2 := by
                  cases ψ <;> simp [formSubLt, formTag] at htag hs ⊢
                exact iht (formTag ψ) (by simp only [formTag] at hφt; omega) ψ
                  (heq.trans hxd) rfl
        exact hNot φ₁ h1 hφd
      | and φ₁ φ₂ =>
        have h1 : Acc formLt φ₁ := ih _ (by simp only [formDepthNat] at hφd; omega) _ rfl
        have h2 : Acc formLt φ₂ := ih _ (by simp only [formDepthNat] at hφd; omega) _ rfl
        have hAnd : ∀ x, Acc formLt x → ∀ y, Acc formLt y →
            max (formDepthNat x) (formDepthNat y) + 1 = d → Acc formLt (.and x y) := by
          intro x hx; induction hx with
          | intro x _ ihx =>
            intro y hy; induction hy with
            | intro y _ ihy =>
              intro hxyd
              refine Acc.intro _ fun ψ hψ => ?_
              rcases hψ with hd | ⟨heq, hs⟩
              · exact ih _ (by simp [formDepthNat] at hd hxyd; omega) _ rfl
              · by_cases htag : formTag ψ = 3
                · cases ψ with
                  | and ψ₁ ψ₂ =>
                    rcases hs with hL | ⟨rfl, hR⟩
                    · have hψ₂ : Acc formLt ψ₂ :=
                        ih _ (by simp [formDepthNat] at heq hxyd; omega) _ rfl
                      exact ihx ψ₁ hL ψ₂ hψ₂ (by simp [formDepthNat] at heq hxyd; omega)
                    · exact ihy ψ₂ hR (by simp [formDepthNat] at heq hxyd; omega)
                  | _ => simp [formTag] at htag
                · have hlt : formTag ψ < 3 := by
                    cases ψ <;> simp [formSubLt, formTag] at htag hs ⊢
                  exact iht (formTag ψ) (by simp only [formTag] at hφt; omega) ψ
                    (heq.trans hxyd) rfl
        exact hAnd φ₁ h1 φ₂ h2 hφd
      | ex φ₁ =>
        have h1 : Acc formLt φ₁ := ih _ (by simp only [formDepthNat] at hφd; omega) _ rfl
        have hEx : ∀ x, Acc formLt x → formDepthNat x + 1 = d → Acc formLt (.ex x) := by
          intro x hx; induction hx with
          | intro x _ ihx =>
            intro hxd
            refine Acc.intro _ fun ψ hψ => ?_
            rcases hψ with hd | ⟨heq, hs⟩
            · exact ih _ (by simp only [formDepthNat, Order.lt_add_one_iff] at hd hxd; omega) _ rfl
            · by_cases htag : formTag ψ = 4
              · cases ψ with
                | ex ψ₁ =>
                  exact ihx ψ₁ hs (by simp [formDepthNat] at heq hxd; omega)
                | _ => simp [formTag] at htag
              · have hlt : formTag ψ < 4 := by
                  cases ψ <;> simp [formSubLt, formTag] at htag hs ⊢
                exact iht (formTag ψ) (by simp only [formTag] at hφt; omega) ψ
                  (heq.trans hxd) rfl
        exact hEx φ₁ h1 hφd
    intro φ hφ; exact hSub (formTag φ) φ hφ rfl
  exact ⟨fun φ => hAcc (formDepthNat φ) φ rfl⟩

/-- The canonical strict well-ordering `formOrder ⊆ codedFormulas × codedFormulas`. -/
def formOrder : ZFSet.{u} :=
  ZFSet.pairSep (fun x y => ∃ φ ψ : ZFFormula,
    x = codeFormula.{u} φ ∧ y = codeFormula.{u} ψ ∧ formLt φ ψ)
    codedFormulas.{u} codedFormulas.{u}

theorem pair_mem_formOrder {φ ψ : ZFFormula} :
    ZFSet.pair (codeFormula.{u} φ) (codeFormula.{u} ψ) ∈ formOrder.{u} ↔ formLt φ ψ := by
  rw [formOrder, ZFSet.mem_pairSep]
  constructor
  · rintro ⟨x, _, y, _, hpair, φ', ψ', h1, h2, hlt⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
    rw [codeFormula_injective h1, codeFormula_injective h2]; exact hlt
  · intro hlt
    exact ⟨_, codeFormula_mem_codedFormulas φ, _, codeFormula_mem_codedFormulas ψ, rfl,
      φ, ψ, rfl, rfl, hlt⟩

/-! ### `Δ₀` characterizations of `codedFormulas`, `formDepth`, and `formOrder` -/

/-- `g` is a finite formation sequence ending at `x` (over `w = ω`). -/
def IsFormationSeq (w g x : ZFSet.{u}) : Prop :=
  ∃ k ∈ w, ZFSet.IsFunc (insert k k) (ran g) g ∧
    ZFSet.pair k x ∈ g ∧
    ∀ m ∈ insert k k, ∀ y ∈ ran g, ZFSet.pair m y ∈ g →
      (∃ i ∈ w, ∃ j ∈ w,
        y = ZFSet.pair (zfNat 0) (ZFSet.pair i j) ∨
        y = ZFSet.pair (zfNat 1) (ZFSet.pair i j)) ∨
      (∃ m₁ ∈ m, ∃ y₁ ∈ ran g, ZFSet.pair m₁ y₁ ∈ g ∧
        (y = ZFSet.pair (zfNat 2) y₁ ∨ y = ZFSet.pair (zfNat 4) y₁)) ∨
      (∃ m₁ ∈ m, ∃ m₂ ∈ m, ∃ y₁ ∈ ran g, ∃ y₂ ∈ ran g,
        ZFSet.pair m₁ y₁ ∈ g ∧ ZFSet.pair m₂ y₂ ∈ g ∧
        y = ZFSet.pair (zfNat 3) (ZFSet.pair y₁ y₂))

/-- Helper: any finite transitive-class closure under `∅`, `upair`, `sUnion` contains every
`zfNat n` and every finite set of its elements. -/
theorem zfNat_mem_of_omega_mem {T : Set ZFSet.{u}} (hT : IsTransitiveClass T)
    (hW : ZFSet.omega.{u} ∈ T) (n : ℕ) : zfNat.{u} n ∈ T :=
  hT hW (zfNat_mem_omega n)

theorem singleton_mem_of_closed {T : Set ZFSet.{u}}
    (hUp : ∀ x ∈ T, ∀ y ∈ T, ({x, y} : ZFSet.{u}) ∈ T)
    {x : ZFSet.{u}} (hx : x ∈ T) : ({x} : ZFSet.{u}) ∈ T := by
  simpa only [ZFSet.pair_eq_singleton] using hUp x hx x hx

theorem pair_mem_of_closed {T : Set ZFSet.{u}}
    (hUp : ∀ x ∈ T, ∀ y ∈ T, ({x, y} : ZFSet.{u}) ∈ T)
    {x y : ZFSet.{u}} (hx : x ∈ T) (hy : y ∈ T) : ZFSet.pair x y ∈ T :=
  hUp _ (singleton_mem_of_closed hUp hx) _ (hUp _ hx _ hy)

theorem insert_mem_of_closed {T : Set ZFSet.{u}}
    (hUp : ∀ x ∈ T, ∀ y ∈ T, ({x, y} : ZFSet.{u}) ∈ T)
    (hUn : ∀ x ∈ T, ZFSet.sUnion x ∈ T)
    {x y : ZFSet.{u}} (hx : x ∈ T) (hy : y ∈ T) : insert x y ∈ T := by
  rw [ZFSet.insert_eq, ← ZFSet.sUnion_pair]
  exact hUn _ (hUp _ (singleton_mem_of_closed hUp hx) _ hy)

/-- Every `codeFormula φ` has a formation sequence lying inside any transitive class `T`
containing `ω` and closed under `upair` and `sUnion`. -/
theorem exists_formationSeq_in {T : Set ZFSet.{u}} (hT : IsTransitiveClass T)
    (hW : ZFSet.omega.{u} ∈ T)
    (hUp : ∀ x ∈ T, ∀ y ∈ T, ({x, y} : ZFSet.{u}) ∈ T)
    (hUn : ∀ x ∈ T, ZFSet.sUnion x ∈ T)
    (φ : ZFFormula) :
    ∃ g ∈ T, IsFormationSeq ZFSet.omega g (codeFormula.{u} φ) := by
  have hEmpty : (∅ : ZFSet.{u}) ∈ T := zfNat_mem_of_omega_mem hT hW 0
  have hNat : ∀ n : ℕ, zfNat.{u} n ∈ T := zfNat_mem_of_omega_mem hT hW
  have hPair : ∀ {a b}, a ∈ T → b ∈ T → ZFSet.pair a b ∈ T := fun ha hb =>
    pair_mem_of_closed hUp ha hb
  have hIns : ∀ {a b}, a ∈ T → b ∈ T → insert a b ∈ T := fun ha hb =>
    insert_mem_of_closed hUp hUn ha hb
  -- Build a list `l : List ZFSet.{u}` of coded subformulas ending in `codeFormula φ`, then turn
  -- it into a function on `zfNat l.length`.
  have hBuild : ∀ ψ : ZFFormula, ∃ (k : ℕ) (f : ℕ → ZFSet.{u}),
      f k = codeFormula.{u} ψ ∧
      (∀ m ≤ k, f m ∈ T) ∧
      (∀ m ≤ k,
        (∃ i j : ℕ, f m = ZFSet.pair (zfNat 0) (ZFSet.pair (zfNat i) (zfNat j)) ∨
          f m = ZFSet.pair (zfNat 1) (ZFSet.pair (zfNat i) (zfNat j))) ∨
        (∃ m₁ < m, f m = ZFSet.pair (zfNat 2) (f m₁) ∨
          f m = ZFSet.pair (zfNat 4) (f m₁)) ∨
        (∃ m₁ < m, ∃ m₂ < m, f m = ZFSet.pair (zfNat 3) (ZFSet.pair (f m₁) (f m₂)))) := by
    intro ψ; induction ψ with
    | mem i j =>
      refine ⟨0, fun _ => codeFormula (.mem i j), rfl,
        fun _ _ => hPair (hNat 0) (hPair (hNat i) (hNat j)),
        fun _ _ => Or.inl ⟨i, j, Or.inl rfl⟩⟩
    | eq i j =>
      refine ⟨0, fun _ => codeFormula (.eq i j), rfl,
        fun _ _ => hPair (hNat 1) (hPair (hNat i) (hNat j)),
        fun _ _ => Or.inl ⟨i, j, Or.inr rfl⟩⟩
    | not ψ ih =>
      obtain ⟨k, f, hfk, hfT, hfStep⟩ := ih
      let f' : ℕ → ZFSet.{u} := fun m => if m ≤ k then f m else ZFSet.pair (zfNat 2) (f k)
      refine ⟨k + 1, f', by simp [f', hfk]; rfl, fun m hm => ?_, fun m hm => ?_⟩
      · dsimp only [f']; split_ifs with h
        · exact hfT m h
        · exact hPair (hNat 2) (hfT k le_rfl)
      · by_cases h : m ≤ k
        · have hf'eq : ∀ r ≤ k, f' r = f r := fun r hr => by simp only [hr, ↓reduceIte, f']
          rw [hf'eq m h]
          rcases hfStep m h with h0 | ⟨m₁, hm₁, h1⟩ | ⟨m₁, hm₁, m₂, hm₂, h2⟩
          · exact Or.inl h0
          · exact Or.inr (Or.inl ⟨m₁, hm₁, by rw [hf'eq m₁ (by omega)]; exact h1⟩)
          · exact Or.inr (Or.inr ⟨m₁, hm₁, m₂, hm₂, by
              rw [hf'eq m₁ (by omega), hf'eq m₂ (by omega)]; exact h2⟩)
        · have hmk : m = k + 1 := by omega
          subst hmk
          exact Or.inr (Or.inl ⟨k, Nat.lt_succ_self k, Or.inl (by simp [f'])⟩)
    | ex ψ ih =>
      obtain ⟨k, f, hfk, hfT, hfStep⟩ := ih
      let f' : ℕ → ZFSet.{u} := fun m => if m ≤ k then f m else ZFSet.pair (zfNat 4) (f k)
      refine ⟨k + 1, f', by simp [f', hfk]; rfl, fun m hm => ?_, fun m hm => ?_⟩
      · dsimp only [f']; split_ifs with h
        · exact hfT m h
        · exact hPair (hNat 4) (hfT k le_rfl)
      · by_cases h : m ≤ k
        · have hf'eq : ∀ r ≤ k, f' r = f r := fun r hr => by simp only [hr, ↓reduceIte, f']
          rw [hf'eq m h]
          rcases hfStep m h with h0 | ⟨m₁, hm₁, h1⟩ | ⟨m₁, hm₁, m₂, hm₂, h2⟩
          · exact Or.inl h0
          · exact Or.inr (Or.inl ⟨m₁, hm₁, by rw [hf'eq m₁ (by omega)]; exact h1⟩)
          · exact Or.inr (Or.inr ⟨m₁, hm₁, m₂, hm₂, by
              rw [hf'eq m₁ (by omega), hf'eq m₂ (by omega)]; exact h2⟩)
        · have hmk : m = k + 1 := by omega
          subst hmk
          exact Or.inr (Or.inl ⟨k, Nat.lt_succ_self k, Or.inr (by simp [f'])⟩)
    | and ψ₁ ψ₂ ih₁ ih₂ =>
      obtain ⟨k₁, f₁, hf₁k, hf₁T, hf₁Step⟩ := ih₁
      obtain ⟨k₂, f₂, hf₂k, hf₂T, hf₂Step⟩ := ih₂
      let k := k₁ + 1 + k₂ + 1
      let f' : ℕ → ZFSet.{u} := fun m =>
        if m ≤ k₁ then f₁ m
        else if m ≤ k₁ + 1 + k₂ then f₂ (m - (k₁ + 1))
        else ZFSet.pair (zfNat 3) (ZFSet.pair (f₁ k₁) (f₂ k₂))
      refine ⟨k, f', by
          have h1 : ¬ k ≤ k₁ := by omega
          have h2 : ¬ k ≤ k₁ + 1 + k₂ := by omega
          simp only [hf₁k, hf₂k, h1, ↓reduceIte, h2, f']; rfl,
        fun m _ => ?_, fun m hm => ?_⟩
      · dsimp only [f']; split_ifs with h1 h2
        · exact hf₁T m h1
        · exact hf₂T (m - (k₁ + 1)) (by omega)
        · exact hPair (hNat 3) (hPair (hf₁T k₁ le_rfl) (hf₂T k₂ le_rfl))
      · by_cases h1 : m ≤ k₁
        · have heq : ∀ r ≤ k₁, f' r = f₁ r := fun r hr => by simp only [hr, ↓reduceIte, f']
          rw [heq m h1]
          rcases hf₁Step m h1 with h0 | ⟨m₁, hm₁, hA⟩ | ⟨m₁, hm₁, m₂, hm₂, hB⟩
          · exact Or.inl h0
          · exact Or.inr (Or.inl ⟨m₁, hm₁, by rw [heq m₁ (by omega)]; exact hA⟩)
          · exact Or.inr (Or.inr ⟨m₁, hm₁, m₂, hm₂, by
              rw [heq m₁ (by omega), heq m₂ (by omega)]; exact hB⟩)
        · by_cases h2 : m ≤ k₁ + 1 + k₂
          · have heq2 : ∀ r, r ≤ k₂ → f' (k₁ + 1 + r) = f₂ r := fun r hr => by
              have ha : ¬ k₁ + 1 + r ≤ k₁ := by omega
              have hb : k₁ + 1 + r ≤ k₁ + 1 + k₂ := by omega
              simp only [ha, ↓reduceIte, hb, add_tsub_cancel_left, f']
            have hm' : m = k₁ + 1 + (m - (k₁ + 1)) := by omega
            rw [hm', heq2 (m - (k₁ + 1)) (by omega)]
            rcases hf₂Step (m - (k₁ + 1)) (by omega) with
              h0 | ⟨m₁, hm₁, hA⟩ | ⟨m₁, hm₁, m₂, hm₂, hB⟩
            · exact Or.inl h0
            · refine Or.inr (Or.inl ⟨k₁ + 1 + m₁, by omega, ?_⟩)
              rw [heq2 m₁ (by omega)]; exact hA
            · refine Or.inr (Or.inr ⟨k₁ + 1 + m₁, by omega, k₁ + 1 + m₂, by omega, ?_⟩)
              rw [heq2 m₁ (by omega), heq2 m₂ (by omega)]; exact hB
          · have hmk : m = k := by omega
            subst hmk
            refine Or.inr (Or.inr ⟨k₁, by omega, k₁ + 1 + k₂, by omega, ?_⟩)
            have ha : ¬ k ≤ k₁ := by omega
            have hb : ¬ k ≤ k₁ + 1 + k₂ := by omega
            have hc : ¬ k₁ + 1 + k₂ ≤ k₁ := by omega
            simp only [ha, ↓reduceIte, hb, Std.le_refl, hc, add_tsub_cancel_left, f']
  obtain ⟨k, f, hfk, hfT, hfStep⟩ := hBuild φ
  -- Materialize `g = { ⟨zfNat m, f m⟩ | m ≤ k }` inside `T` by finite induction on `k`.
  let mkG : ℕ → ZFSet.{u} := fun n =>
    Nat.rec ({ZFSet.pair (zfNat 0) (f 0)} : ZFSet.{u})
      (fun m acc => insert (ZFSet.pair (zfNat (m + 1)) (f (m + 1))) acc) n
  have hmkG_mem : ∀ n ≤ k, mkG n ∈ T := by
    intro n; induction n with
    | zero => intro hn; exact singleton_mem_of_closed hUp (hPair (hNat 0) (hfT 0 hn))
    | succ m ih =>
      intro hn
      exact hIns (hPair (hNat (m + 1)) (hfT (m + 1) hn)) (ih (by omega))
  have hmem_mkG : ∀ n p, p ∈ mkG n ↔ ∃ m ≤ n, p = ZFSet.pair (zfNat m) (f m) := by
    intro n; induction n with
    | zero =>
      intro p
      change p ∈ ({ZFSet.pair (zfNat 0) (f 0)} : ZFSet.{u}) ↔ _
      simp only [ZFSet.mem_singleton, Nat.le_zero, exists_eq_left]
    | succ n ih =>
      intro p; simp only [mkG, ZFSet.mem_insert_iff, ih]
      constructor
      · rintro (rfl | ⟨m, hm, rfl⟩)
        · exact ⟨n + 1, le_rfl, rfl⟩
        · exact ⟨m, Nat.le_succ_of_le hm, rfl⟩
      · rintro ⟨m, hm, rfl⟩
        rcases Nat.lt_or_eq_of_le hm with hlt | rfl
        · exact Or.inr ⟨m, Nat.lt_succ_iff.mp hlt, rfl⟩
        · exact Or.inl rfl
  refine ⟨mkG k, hmkG_mem k le_rfl, zfNat k, zfNat_mem_omega k, ⟨?_, ?_⟩, ?_, ?_⟩
  · intro p hp
    obtain ⟨m, hm, rfl⟩ := (hmem_mkG k p).mp hp
    refine ZFSet.pair_mem_prod.mpr ⟨?_, mem_ran.mpr ⟨zfNat m, (hmem_mkG k _).mpr ⟨m, hm, rfl⟩⟩⟩
    exact (zfNat_mem_zfNat_iff m (k + 1)).mpr (by omega)
  · intro x hx
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive.mem_trans hx
      (zfNat_mem_omega (k + 1)))
    have hm : m ≤ k := Nat.lt_succ_iff.mp ((zfNat_mem_zfNat_iff m (k + 1)).mp hx)
    refine ⟨f m, (hmem_mkG k _).mpr ⟨m, hm, rfl⟩, fun y hy => ?_⟩
    obtain ⟨m', _, hp⟩ := (hmem_mkG k _).mp hy
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hp
    rw [← zfNat_injective h1] at h2; exact h2
  · exact (hmem_mkG k _).mpr ⟨k, le_rfl, by rw [hfk]⟩
  · intro m hm y _ hmy
    obtain ⟨m', hm', hp⟩ := (hmem_mkG k _).mp hmy
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    rcases hfStep m' hm' with ⟨i, j, h⟩ | ⟨m₁, hm₁, h⟩ | ⟨m₁, hm₁, m₂, hm₂, h⟩
    · exact Or.inl ⟨zfNat i, zfNat_mem_omega i, zfNat j, zfNat_mem_omega j, h⟩
    · refine Or.inr (Or.inl ⟨zfNat m₁, (zfNat_mem_zfNat_iff m₁ m').mpr hm₁, f m₁,
        mem_ran.mpr ⟨zfNat m₁, (hmem_mkG k _).mpr ⟨m₁, by omega, rfl⟩⟩,
        (hmem_mkG k _).mpr ⟨m₁, by omega, rfl⟩, h⟩)
    · refine Or.inr (Or.inr ⟨zfNat m₁, (zfNat_mem_zfNat_iff m₁ m').mpr hm₁,
        zfNat m₂, (zfNat_mem_zfNat_iff m₂ m').mpr hm₂,
        f m₁, mem_ran.mpr ⟨zfNat m₁, (hmem_mkG k _).mpr ⟨m₁, by omega, rfl⟩⟩,
        f m₂, mem_ran.mpr ⟨zfNat m₂, (hmem_mkG k _).mpr ⟨m₂, by omega, rfl⟩⟩,
        (hmem_mkG k _).mpr ⟨m₁, by omega, rfl⟩,
        (hmem_mkG k _).mpr ⟨m₂, by omega, rfl⟩, h⟩)

/-- Every `x` with a formation sequence `IsFormationSeq ω g x` is `codeFormula φ` for some `φ`. -/
theorem mem_codedFormulas_of_isFormationSeq {g x : ZFSet.{u}}
    (hg : IsFormationSeq ZFSet.omega g x) : x ∈ codedFormulas.{u} := by
  obtain ⟨k, hkw, hgF, hkx, hStep⟩ := hg
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hkw
  have hAll : ∀ m ≤ n, ∀ y, ZFSet.pair (zfNat.{u} m) y ∈ g → y ∈ codedFormulas.{u} := by
    intro m
    refine Nat.strong_induction_on m fun m ih hm y hmy => ?_
    have hmDom : zfNat.{u} m ∈ insert (zfNat.{u} n) (zfNat.{u} n) :=
      (zfNat_mem_zfNat_iff m (n + 1)).mpr (by omega)
    have hyRan : y ∈ ran g := mem_ran.mpr ⟨zfNat m, hmy⟩
    rcases hStep (zfNat m) hmDom y hyRan hmy with
      ⟨i, hiw, j, hjw, h | h⟩ | ⟨m₁, hm₁, y₁, _, hm₁y₁, h | h⟩ |
      ⟨m₁, hm₁, m₂, hm₂, y₁, _, y₂, _, hm₁y₁, hm₂y₂, h⟩
    · obtain ⟨i', rfl⟩ := mem_omega_iff.mp hiw
      obtain ⟨j', rfl⟩ := mem_omega_iff.mp hjw
      exact h ▸ codeFormula_mem_codedFormulas (.mem i' j')
    · obtain ⟨i', rfl⟩ := mem_omega_iff.mp hiw
      obtain ⟨j', rfl⟩ := mem_omega_iff.mp hjw
      exact h ▸ codeFormula_mem_codedFormulas (.eq i' j')
    · obtain ⟨m₁', rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive.mem_trans hm₁ (zfNat_mem_omega m))
      have hm₁lt : m₁' < m := (zfNat_mem_zfNat_iff m₁' m).mp hm₁
      obtain ⟨φ₁, hφ₁⟩ := mem_codedFormulas.mp (ih m₁' hm₁lt (by omega) y₁ hm₁y₁)
      exact h ▸ hφ₁ ▸ codeFormula_mem_codedFormulas (.not φ₁)
    · obtain ⟨m₁', rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive.mem_trans hm₁ (zfNat_mem_omega m))
      have hm₁lt : m₁' < m := (zfNat_mem_zfNat_iff m₁' m).mp hm₁
      obtain ⟨φ₁, hφ₁⟩ := mem_codedFormulas.mp (ih m₁' hm₁lt (by omega) y₁ hm₁y₁)
      exact h ▸ hφ₁ ▸ codeFormula_mem_codedFormulas (.ex φ₁)
    · obtain ⟨m₁', rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive.mem_trans hm₁ (zfNat_mem_omega m))
      obtain ⟨m₂', rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive.mem_trans hm₂ (zfNat_mem_omega m))
      have hm₁lt : m₁' < m := (zfNat_mem_zfNat_iff m₁' m).mp hm₁
      have hm₂lt : m₂' < m := (zfNat_mem_zfNat_iff m₂' m).mp hm₂
      obtain ⟨φ₁, hφ₁⟩ := mem_codedFormulas.mp (ih m₁' hm₁lt (by omega) y₁ hm₁y₁)
      obtain ⟨φ₂, hφ₂⟩ := mem_codedFormulas.mp (ih m₂' hm₂lt (by omega) y₂ hm₂y₂)
      exact h ▸ hφ₁ ▸ hφ₂ ▸ codeFormula_mem_codedFormulas (.and φ₁ φ₂)
  exact hAll n le_rfl x hkx

/-- Characterization of `C = codedFormulas` relative to a transitive class `T` and `w = ω`. -/
def IsCodedFormulas (T : Set ZFSet.{u}) (w C : ZFSet.{u}) : Prop :=
  (∀ i ∈ w, ∀ j ∈ w,
    ZFSet.pair (zfNat 0) (ZFSet.pair i j) ∈ C ∧
    ZFSet.pair (zfNat 1) (ZFSet.pair i j) ∈ C) ∧
  (∀ φ ∈ C, ZFSet.pair (zfNat 2) φ ∈ C ∧ ZFSet.pair (zfNat 4) φ ∈ C) ∧
  (∀ φ ∈ C, ∀ ψ ∈ C, ZFSet.pair (zfNat 3) (ZFSet.pair φ ψ) ∈ C) ∧
  (∀ x ∈ C, ∃ g ∈ T, IsFormationSeq w g x)

theorem isCodedFormulas_iff {T : Set ZFSet.{u}} (hT : IsTransitiveClass T)
    (hW : ZFSet.omega.{u} ∈ T)
    (hUp : ∀ x ∈ T, ∀ y ∈ T, ({x, y} : ZFSet.{u}) ∈ T)
    (hUn : ∀ x ∈ T, ZFSet.sUnion x ∈ T)
    {C : ZFSet.{u}} :
    IsCodedFormulas T ZFSet.omega C ↔ C = codedFormulas.{u} := by
  constructor
  · rintro ⟨hAt, hUn1, hBin, hForm⟩
    ext x
    constructor
    · intro hx
      obtain ⟨g, _, hg⟩ := hForm x hx
      exact mem_codedFormulas_of_isFormationSeq hg
    · intro hx
      obtain ⟨φ, rfl⟩ := mem_codedFormulas.mp hx
      clear hx
      induction φ with
      | mem i j => exact (hAt _ (zfNat_mem_omega i) _ (zfNat_mem_omega j)).1
      | eq i j => exact (hAt _ (zfNat_mem_omega i) _ (zfNat_mem_omega j)).2
      | not φ ih => exact (hUn1 _ ih).1
      | and φ ψ ih₁ ih₂ => exact hBin _ ih₁ _ ih₂
      | ex φ ih => exact (hUn1 _ ih).2
  · rintro rfl
    refine ⟨fun i hi j hj => ?_, fun φ hφ => ?_, fun φ hφ ψ hψ => ?_, fun x hx => ?_⟩
    · obtain ⟨i', rfl⟩ := mem_omega_iff.mp hi
      obtain ⟨j', rfl⟩ := mem_omega_iff.mp hj
      exact ⟨codeFormula_mem_codedFormulas (.mem i' j'), codeFormula_mem_codedFormulas (.eq i' j')⟩
    · obtain ⟨φ', rfl⟩ := mem_codedFormulas.mp hφ
      exact ⟨codeFormula_mem_codedFormulas (.not φ'), codeFormula_mem_codedFormulas (.ex φ')⟩
    · obtain ⟨φ', rfl⟩ := mem_codedFormulas.mp hφ
      obtain ⟨ψ', rfl⟩ := mem_codedFormulas.mp hψ
      exact codeFormula_mem_codedFormulas (.and φ' ψ')
    · obtain ⟨φ', rfl⟩ := mem_codedFormulas.mp hx
      exact exists_formationSeq_in hT hW hUp hUn φ'

/-- `Δ₀` characterization of `D = formDepth` given `w = ω` and `C = codedFormulas`. -/
def IsFormDepth (w C D : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc C w D ∧
  (∀ i ∈ w, ∀ j ∈ w,
    ZFSet.pair (ZFSet.pair (zfNat 0) (ZFSet.pair i j)) (zfNat 0) ∈ D ∧
    ZFSet.pair (ZFSet.pair (zfNat 1) (ZFSet.pair i j)) (zfNat 0) ∈ D) ∧
  (∀ φ ∈ C, ∀ d ∈ w, ZFSet.pair φ d ∈ D →
    ZFSet.pair (ZFSet.pair (zfNat 2) φ) (insert d d) ∈ D ∧
    ZFSet.pair (ZFSet.pair (zfNat 4) φ) (insert d d) ∈ D) ∧
  (∀ φ ∈ C, ∀ ψ ∈ C, ∀ d₁ ∈ w, ∀ d₂ ∈ w,
    ZFSet.pair φ d₁ ∈ D → ZFSet.pair ψ d₂ ∈ D →
    ZFSet.pair (ZFSet.pair (zfNat 3) (ZFSet.pair φ ψ)) (insert (d₁ ∪ d₂) (d₁ ∪ d₂)) ∈ D)

theorem isFormDepth_iff {D : ZFSet.{u}} :
    IsFormDepth ZFSet.omega codedFormulas D ↔ D = formDepth.{u} := by
  have hNatMax : ∀ m n : ℕ, zfNat.{u} m ∪ zfNat.{u} n = zfNat.{u} (max m n) := by
    intro m n
    rcases le_total m n with h | h
    · rw [max_eq_right h]; ext z; rw [ZFSet.mem_union]; constructor
      · rintro (hz | hz)
        · obtain ⟨k, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive.mem_trans hz
            (zfNat_mem_omega m))
          exact (zfNat_mem_zfNat_iff k n).mpr (lt_of_lt_of_le ((zfNat_mem_zfNat_iff k m).mp hz) h)
        · exact hz
      · exact Or.inr
    · rw [max_eq_left h]; ext z; rw [ZFSet.mem_union]; constructor
      · rintro (hz | hz)
        · exact hz
        · obtain ⟨k, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive.mem_trans hz
            (zfNat_mem_omega n))
          exact (zfNat_mem_zfNat_iff k m).mpr (lt_of_lt_of_le ((zfNat_mem_zfNat_iff k n).mp hz) h)
      · exact Or.inl
  constructor
  · rintro ⟨hDF, hAt, hUn, hBin⟩
    have hVal : ∀ φ : ZFFormula,
        ZFSet.pair (codeFormula.{u} φ) (zfNat.{u} (formDepthNat φ)) ∈ D := by
      intro φ; induction φ with
      | mem i j => exact (hAt _ (zfNat_mem_omega i) _ (zfNat_mem_omega j)).1
      | eq i j => exact (hAt _ (zfNat_mem_omega i) _ (zfNat_mem_omega j)).2
      | not φ ih =>
        exact (hUn _ (codeFormula_mem_codedFormulas φ) _ (zfNat_mem_omega _) ih).1
      | ex φ ih =>
        exact (hUn _ (codeFormula_mem_codedFormulas φ) _ (zfNat_mem_omega _) ih).2
      | and φ ψ ih₁ ih₂ =>
        have h := hBin _ (codeFormula_mem_codedFormulas φ) _ (codeFormula_mem_codedFormulas ψ)
          _ (zfNat_mem_omega _) _ (zfNat_mem_omega _) ih₁ ih₂
        rw [hNatMax] at h
        exact h
    ext p
    rw [mem_formDepth]
    constructor
    · intro hp
      obtain ⟨x, hxC, d, _, rfl⟩ := ZFSet.mem_prod.mp (hDF.1 hp)
      obtain ⟨φ, rfl⟩ := mem_codedFormulas.mp hxC
      have hd : d = zfNat (formDepthNat φ) :=
        (isFunction_of_isFunc hDF).2 _ _ _ hp (hVal φ)
      exact ⟨φ, hd ▸ rfl⟩
    · rintro ⟨φ, rfl⟩; exact hVal φ
  · rintro rfl
    refine ⟨⟨fun p hp => ?_, fun x hx => ?_⟩, fun i hi j hj => ?_, fun φ hφ d hd hpd => ?_,
      fun φ hφ ψ hψ d₁ hd₁ d₂ hd₂ h1 h2 => ?_⟩
    · obtain ⟨φ, rfl⟩ := mem_formDepth.mp hp
      exact ZFSet.pair_mem_prod.mpr ⟨codeFormula_mem_codedFormulas φ, zfNat_mem_omega _⟩
    · obtain ⟨φ, rfl⟩ := mem_codedFormulas.mp hx
      exact ⟨zfNat (formDepthNat φ), pair_mem_formDepth.mpr rfl,
        fun y hy => pair_mem_formDepth.mp hy⟩
    · obtain ⟨i', rfl⟩ := mem_omega_iff.mp hi; obtain ⟨j', rfl⟩ := mem_omega_iff.mp hj
      exact ⟨(@pair_mem_formDepth (.mem i' j') (zfNat 0)).mpr rfl,
        (@pair_mem_formDepth (.eq i' j') (zfNat 0)).mpr rfl⟩
    · obtain ⟨φ', rfl⟩ := mem_codedFormulas.mp hφ
      have hdeq : d = zfNat (formDepthNat φ') := pair_mem_formDepth.mp hpd
      subst hdeq
      exact ⟨(@pair_mem_formDepth (.not φ') (zfNat (formDepthNat φ' + 1))).mpr rfl,
        (@pair_mem_formDepth (.ex φ') (zfNat (formDepthNat φ' + 1))).mpr rfl⟩
    · obtain ⟨φ', rfl⟩ := mem_codedFormulas.mp hφ; obtain ⟨ψ', rfl⟩ := mem_codedFormulas.mp hψ
      have h1' := pair_mem_formDepth.mp h1; have h2' := pair_mem_formDepth.mp h2
      subst h1'; subst h2'
      rw [hNatMax]
      exact (@pair_mem_formDepth (.and φ' ψ')
        (zfNat (max (formDepthNat φ') (formDepthNat ψ') + 1))).mpr rfl

/-- `Δ₀` characterization of `O = formOrder` given `w = ω`, `C = codedFormulas`, `D = formDepth`. -/
def IsFormOrder (w C D O : ZFSet.{u}) : Prop :=
  (∀ p ∈ O, ∃ φ ∈ C, ∃ ψ ∈ C, p = ZFSet.pair φ ψ) ∧
  ∀ φ ∈ C, ∀ ψ ∈ C, ∀ d₁ ∈ w, ∀ d₂ ∈ w,
    ZFSet.pair φ d₁ ∈ D → ZFSet.pair ψ d₂ ∈ D →
    (ZFSet.pair φ ψ ∈ O ↔
      d₁ ∈ d₂ ∨ (d₁ = d₂ ∧
        ((∃ t₁ ∈ zfNat 5, ∃ a₁, φ = ZFSet.pair t₁ a₁ ∧
          ∃ t₂ ∈ zfNat 5, ∃ a₂, ψ = ZFSet.pair t₂ a₂ ∧ t₁ ∈ t₂) ∨
         (∃ i₁ ∈ w, ∃ j₁ ∈ w, ∃ i₂ ∈ w, ∃ j₂ ∈ w,
           ((φ = ZFSet.pair (zfNat 0) (ZFSet.pair i₁ j₁) ∧
             ψ = ZFSet.pair (zfNat 0) (ZFSet.pair i₂ j₂)) ∨
            (φ = ZFSet.pair (zfNat 1) (ZFSet.pair i₁ j₁) ∧
             ψ = ZFSet.pair (zfNat 1) (ZFSet.pair i₂ j₂))) ∧
           (i₁ ∈ i₂ ∨ (i₁ = i₂ ∧ j₁ ∈ j₂))) ∨
         (∃ φ' ∈ C, ∃ ψ' ∈ C,
           ((φ = ZFSet.pair (zfNat 2) φ' ∧ ψ = ZFSet.pair (zfNat 2) ψ') ∨
            (φ = ZFSet.pair (zfNat 4) φ' ∧ ψ = ZFSet.pair (zfNat 4) ψ')) ∧
           ZFSet.pair φ' ψ' ∈ O) ∨
         (∃ φ₁ ∈ C, ∃ φ₂ ∈ C, ∃ ψ₁ ∈ C, ∃ ψ₂ ∈ C,
           φ = ZFSet.pair (zfNat 3) (ZFSet.pair φ₁ φ₂) ∧
           ψ = ZFSet.pair (zfNat 3) (ZFSet.pair ψ₁ ψ₂) ∧
           (ZFSet.pair φ₁ ψ₁ ∈ O ∨ (φ₁ = ψ₁ ∧ ZFSet.pair φ₂ ψ₂ ∈ O))))))

theorem isFormOrder_iff {O : ZFSet.{u}} :
    IsFormOrder ZFSet.omega codedFormulas formDepth O ↔ O = formOrder.{u} := by
  have hPairTag : ∀ φ : ZFFormula, ∃ a, codeFormula.{u} φ = ZFSet.pair (zfNat (formTag φ)) a := by
    intro φ; cases φ <;> exact ⟨_, rfl⟩
  have hTagLt5 : ∀ φ : ZFFormula, zfNat.{u} (formTag φ) ∈ zfNat.{u} 5 := fun φ =>
    (zfNat_mem_zfNat_iff _ 5).mpr (by cases φ <;> simp [formTag])
  have hClause : ∀ (R : ZFSet.{u}) (φ ψ : ZFFormula),
      (∀ φ' ψ', formDepthNat φ' < formDepthNat φ →
        (ZFSet.pair (codeFormula.{u} φ') (codeFormula.{u} ψ') ∈ R ↔ formLt φ' ψ')) →
      ((formDepthNat φ < formDepthNat ψ ∨
        (formDepthNat φ = formDepthNat ψ ∧
          ((∃ t₁ ∈ zfNat.{u} 5, ∃ a₁, codeFormula.{u} φ = ZFSet.pair t₁ a₁ ∧
            ∃ t₂ ∈ zfNat.{u} 5, ∃ a₂, codeFormula.{u} ψ = ZFSet.pair t₂ a₂ ∧ t₁ ∈ t₂) ∨
           (∃ i₁ ∈ ZFSet.omega.{u}, ∃ j₁ ∈ ZFSet.omega.{u},
             ∃ i₂ ∈ ZFSet.omega.{u}, ∃ j₂ ∈ ZFSet.omega.{u},
             ((codeFormula.{u} φ = ZFSet.pair (zfNat 0) (ZFSet.pair i₁ j₁) ∧
               codeFormula.{u} ψ = ZFSet.pair (zfNat 0) (ZFSet.pair i₂ j₂)) ∨
              (codeFormula.{u} φ = ZFSet.pair (zfNat 1) (ZFSet.pair i₁ j₁) ∧
               codeFormula.{u} ψ = ZFSet.pair (zfNat 1) (ZFSet.pair i₂ j₂))) ∧
             (i₁ ∈ i₂ ∨ (i₁ = i₂ ∧ j₁ ∈ j₂))) ∨
           (∃ φ' ∈ codedFormulas.{u}, ∃ ψ' ∈ codedFormulas.{u},
             ((codeFormula.{u} φ = ZFSet.pair (zfNat 2) φ' ∧
               codeFormula.{u} ψ = ZFSet.pair (zfNat 2) ψ') ∨
              (codeFormula.{u} φ = ZFSet.pair (zfNat 4) φ' ∧
               codeFormula.{u} ψ = ZFSet.pair (zfNat 4) ψ')) ∧
             ZFSet.pair φ' ψ' ∈ R) ∨
           (∃ φ₁ ∈ codedFormulas.{u}, ∃ φ₂ ∈ codedFormulas.{u},
             ∃ ψ₁ ∈ codedFormulas.{u}, ∃ ψ₂ ∈ codedFormulas.{u},
             codeFormula.{u} φ = ZFSet.pair (zfNat 3) (ZFSet.pair φ₁ φ₂) ∧
             codeFormula.{u} ψ = ZFSet.pair (zfNat 3) (ZFSet.pair ψ₁ ψ₂) ∧
             (ZFSet.pair φ₁ ψ₁ ∈ R ∨ (φ₁ = ψ₁ ∧ ZFSet.pair φ₂ ψ₂ ∈ R)))))) ↔ formLt φ ψ) := by
    intro R φ ψ hIH
    unfold formLt
    apply or_congr_right; apply and_congr_right; intro _
    have hTagIff : (∃ t₁ ∈ zfNat.{u} 5, ∃ a₁, codeFormula.{u} φ = ZFSet.pair t₁ a₁ ∧
        ∃ t₂ ∈ zfNat.{u} 5, ∃ a₂, codeFormula.{u} ψ = ZFSet.pair t₂ a₂ ∧ t₁ ∈ t₂) ↔
        formTag φ < formTag ψ := by
      obtain ⟨a₁, ha₁⟩ := hPairTag φ; obtain ⟨a₂, ha₂⟩ := hPairTag ψ
      constructor
      · rintro ⟨t₁, _, _, h1, t₂, _, _, h2, hlt⟩
        rw [ha₁] at h1; rw [ha₂] at h2
        have ht1 := (ZFSet.pair_inj.mp h1).1; have ht2 := (ZFSet.pair_inj.mp h2).1
        rw [← ht1, ← ht2] at hlt
        exact (zfNat_mem_zfNat_iff _ _).mp hlt
      · intro hlt
        exact ⟨zfNat (formTag φ), hTagLt5 φ, a₁, ha₁, zfNat (formTag ψ), hTagLt5 ψ, a₂, ha₂,
          (zfNat_mem_zfNat_iff _ _).mpr hlt⟩
    rw [hTagIff]
    cases φ <;> cases ψ
    all_goals
      try (
        constructor
        · rintro (h | ⟨_, _, _, _, _, _, _, _, (⟨h1, h2⟩ | ⟨h1, h2⟩), _⟩ |
            ⟨_, _, _, _, (⟨h1, h2⟩ | ⟨h1, h2⟩), _⟩ | ⟨_, _, _, _, _, _, _, _, h1, h2, _⟩)
          · exact h
          · exfalso; first | exact zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h1).1
                           | exact zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h2).1
          · exfalso; first | exact zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h1).1
                           | exact zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h2).1
          · exfalso; first | exact zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h1).1
                           | exact zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h2).1
          · exfalso; first | exact zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h1).1
                           | exact zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h2).1
          · exfalso; first | exact zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h1).1
                           | exact zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h2).1
        · exact Or.inl)
    · -- mem / mem
      simp only [formTag, lt_self_iff_false, false_or, formSubLt]
      constructor
      · rintro (⟨i₁, _, j₁, _, i₂, _, j₂, _, (⟨h1, h2⟩ | ⟨h1, _⟩), hord⟩ |
            ⟨_, _, _, _, (⟨h1, _⟩ | ⟨h1, _⟩), _⟩ | ⟨_, _, _, _, _, _, _, _, h1, _, _⟩)
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp h1).2
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp h2).2
          rcases hord with hlt | ⟨heq, hlt⟩
          · exact Or.inl ((zfNat_mem_zfNat_iff _ _).mp hlt)
          · exact Or.inr ⟨zfNat_injective heq, (zfNat_mem_zfNat_iff _ _).mp hlt⟩
        · exact (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h1).1).elim
        · exact (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h1).1).elim
        · exact (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h1).1).elim
        · exact (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h1).1).elim
      · intro hord
        refine Or.inl ⟨_, zfNat_mem_omega _, _, zfNat_mem_omega _, _, zfNat_mem_omega _,
          _, zfNat_mem_omega _, Or.inl ⟨rfl, rfl⟩, ?_⟩
        rcases hord with hlt | ⟨rfl, hlt⟩
        · exact Or.inl ((zfNat_mem_zfNat_iff _ _).mpr hlt)
        · exact Or.inr ⟨rfl, (zfNat_mem_zfNat_iff _ _).mpr hlt⟩
    · -- eq / eq
      simp only [formTag, lt_self_iff_false, false_or, formSubLt]
      constructor
      · rintro (⟨i₁, _, j₁, _, i₂, _, j₂, _, (⟨h1, _⟩ | ⟨h1, h2⟩), hord⟩ |
            ⟨_, _, _, _, (⟨h1, _⟩ | ⟨h1, _⟩), _⟩ | ⟨_, _, _, _, _, _, _, _, h1, _, _⟩)
        · exact (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h1).1).elim
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp h1).2
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp h2).2
          rcases hord with hlt | ⟨heq, hlt⟩
          · exact Or.inl ((zfNat_mem_zfNat_iff _ _).mp hlt)
          · exact Or.inr ⟨zfNat_injective heq, (zfNat_mem_zfNat_iff _ _).mp hlt⟩
        · exact (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h1).1).elim
        · exact (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h1).1).elim
        · exact (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h1).1).elim
      · intro hord
        refine Or.inl ⟨_, zfNat_mem_omega _, _, zfNat_mem_omega _, _, zfNat_mem_omega _,
          _, zfNat_mem_omega _, Or.inr ⟨rfl, rfl⟩, ?_⟩
        rcases hord with hlt | ⟨rfl, hlt⟩
        · exact Or.inl ((zfNat_mem_zfNat_iff _ _).mpr hlt)
        · exact Or.inr ⟨rfl, (zfNat_mem_zfNat_iff _ _).mpr hlt⟩
    · -- not / not
      simp only [formTag, lt_self_iff_false, false_or, formSubLt]
      constructor
      · rintro (⟨_, _, _, _, _, _, _, _, (⟨h1, _⟩ | ⟨h1, _⟩), _⟩ |
            ⟨φ', _, ψ', _, (⟨h1, h2⟩ | ⟨h1, _⟩), hmem⟩ | ⟨_, _, _, _, _, _, _, _, h1, _, _⟩)
        · exact (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h1).1).elim
        · exact (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h1).1).elim
        · have h1' := (ZFSet.pair_inj.mp h1).2; have h2' := (ZFSet.pair_inj.mp h2).2
          rw [← h1', ← h2'] at hmem
          exact (hIH _ _ (by simp [formDepthNat])).mp hmem
        · exact (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h1).1).elim
        · exact (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h1).1).elim
      · intro hlt
        exact Or.inr (Or.inl ⟨_, codeFormula_mem_codedFormulas _,
          _, codeFormula_mem_codedFormulas _, Or.inl ⟨rfl, rfl⟩,
          (hIH _ _ (by simp only [formDepthNat, lt_add_iff_pos_right, Order.lt_one_iff])).mpr hlt⟩)
    · -- and / and
      simp only [formTag, lt_self_iff_false, false_or, formSubLt]
      constructor
      · rintro (⟨_, _, _, _, _, _, _, _, (⟨h1, _⟩ | ⟨h1, _⟩), _⟩ |
            ⟨_, _, _, _, (⟨h1, _⟩ | ⟨h1, _⟩), _⟩ |
            ⟨φ₁, _, φ₂, _, ψ₁, _, ψ₂, _, h1, h2, hord⟩)
        · exact (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h1).1).elim
        · exact (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h1).1).elim
        · exact (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h1).1).elim
        · exact (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h1).1).elim
        · obtain ⟨h1a, h1b⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp h1).2
          obtain ⟨h2a, h2b⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp h2).2
          rw [← h1a, ← h1b, ← h2a, ← h2b] at hord
          rcases hord with hL | ⟨heq, hR⟩
          · exact Or.inl ((hIH _ _ (by dsimp only [formDepthNat]; omega)).mp hL)
          · exact Or.inr ⟨codeFormula_injective heq,
              (hIH _ _ (by dsimp only [formDepthNat]; omega)).mp hR⟩
      · intro hord
        refine Or.inr (Or.inr ⟨_, codeFormula_mem_codedFormulas _,
          _, codeFormula_mem_codedFormulas _, _, codeFormula_mem_codedFormulas _,
          _, codeFormula_mem_codedFormulas _, rfl, rfl, ?_⟩)
        rcases hord with hL | ⟨rfl, hR⟩
        · exact Or.inl ((hIH _ _ (by dsimp only [formDepthNat]; omega)).mpr hL)
        · exact Or.inr ⟨rfl, (hIH _ _ (by dsimp only [formDepthNat]; omega)).mpr hR⟩
    · -- ex / ex
      simp only [formTag, lt_self_iff_false, false_or, formSubLt]
      constructor
      · rintro (⟨_, _, _, _, _, _, _, _, (⟨h1, _⟩ | ⟨h1, _⟩), _⟩ |
            ⟨φ', _, ψ', _, (⟨h1, _⟩ | ⟨h1, h2⟩), hmem⟩ | ⟨_, _, _, _, _, _, _, _, h1, _, _⟩)
        · exact (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h1).1).elim
        · exact (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h1).1).elim
        · exact (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h1).1).elim
        · have h1' := (ZFSet.pair_inj.mp h1).2; have h2' := (ZFSet.pair_inj.mp h2).2
          rw [← h1', ← h2'] at hmem
          exact (hIH _ _ (by simp [formDepthNat])).mp hmem
        · exact (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h1).1).elim
      · intro hlt
        exact Or.inr (Or.inl ⟨_, codeFormula_mem_codedFormulas _,
          _, codeFormula_mem_codedFormulas _, Or.inr ⟨rfl, rfl⟩,
          (hIH _ _ (by simp only [formDepthNat, lt_add_iff_pos_right, Order.lt_one_iff])).mpr hlt⟩)
  constructor
  · rintro ⟨hSub, hRel⟩
    have hPair : ∀ d, ∀ φ ψ : ZFFormula, formDepthNat φ = d →
        (ZFSet.pair (codeFormula.{u} φ) (codeFormula.{u} ψ) ∈ O ↔ formLt φ ψ) := by
      intro d
      refine Nat.strong_induction_on d fun d ih φ ψ hφd => ?_
      have h := hRel _ (codeFormula_mem_codedFormulas φ) _ (codeFormula_mem_codedFormulas ψ)
        _ (zfNat_mem_omega _) _ (zfNat_mem_omega _)
        (pair_mem_formDepth.mpr rfl) (pair_mem_formDepth.mpr rfl)
      rw [h, zfNat_mem_zfNat_iff, zfNat_injective.eq_iff]
      exact hClause O φ ψ fun φ' ψ' hlt => ih _ (hφd ▸ hlt) φ' ψ' rfl
    ext p
    constructor
    · intro hp
      obtain ⟨x, hxC, y, hyC, rfl⟩ := hSub p hp
      obtain ⟨φ, rfl⟩ := mem_codedFormulas.mp hxC
      obtain ⟨ψ, rfl⟩ := mem_codedFormulas.mp hyC
      exact pair_mem_formOrder.mpr ((hPair _ φ ψ rfl).mp hp)
    · intro hp
      obtain ⟨x, hxC, y, hyC, rfl, _⟩ := ZFSet.mem_pairSep.mp hp
      obtain ⟨φ, rfl⟩ := mem_codedFormulas.mp hxC
      obtain ⟨ψ, rfl⟩ := mem_codedFormulas.mp hyC
      exact (hPair _ φ ψ rfl).mpr (pair_mem_formOrder.mp hp)
  · rintro rfl
    refine ⟨fun p hp => ?_, fun x hx y hy d₁ _ d₂ _ h1 h2 => ?_⟩
    · obtain ⟨x, hx, y, hy, rfl, _⟩ := ZFSet.mem_pairSep.mp hp
      exact ⟨x, hx, y, hy, rfl⟩
    · obtain ⟨φ, rfl⟩ := mem_codedFormulas.mp hx
      obtain ⟨ψ, rfl⟩ := mem_codedFormulas.mp hy
      have h1' := pair_mem_formDepth.mp h1; have h2' := pair_mem_formDepth.mp h2
      subst h1'; subst h2'
      rw [pair_mem_formOrder, zfNat_mem_zfNat_iff, zfNat_injective.eq_iff]
      exact (hClause formOrder φ ψ fun _ _ _ => pair_mem_formOrder).symm

/-! ### Finite Sequences and Internal Tarski Satisfaction -/

/-- The set of all finite sequences (functions `zfNat n → A` for `n ∈ ω`) with entries in `A`. -/
def finSeqs (A : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun s => ∃ n ∈ ZFSet.omega.{u}, ZFSet.IsFunc n A s)
    (ZFSet.prod ZFSet.omega.{u} A).powerset

theorem mem_finSeqs {A s : ZFSet.{u}} :
    s ∈ finSeqs A ↔ ∃ n ∈ ZFSet.omega.{u}, ZFSet.IsFunc n A s := by
  rw [finSeqs, ZFSet.mem_sep, ZFSet.mem_powerset]
  refine ⟨And.right, fun ⟨n, hn, hF⟩ => ⟨fun p hp => ?_, n, hn, hF⟩⟩
  obtain ⟨k, hk, a, ha, rfl⟩ := ZFSet.mem_prod.mp (hF.1 hp)
  exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive.mem_trans hk hn, ha⟩

/-- Total assignment `ℕ → ZFSet.{u}` determined by a finite sequence `s` (padding with `∅`). -/
def envOfFinSeq (s : ZFSet.{u}) : ℕ → ZFSet.{u} :=
  open Classical in
  fun i => if zfNat.{u} i ∈ dom s then apply s (zfNat.{u} i) else ∅

/-- Prepend `x` at index `0` to a finite sequence `s : n → A`, shifting existing entries by `1`. -/
def consFinSeq (x s : ZFSet.{u}) : ZFSet.{u} :=
  insert (ZFSet.pair (zfNat.{u} 0) x)
    (ZFSet.sep (fun p => ∃ k ∈ dom s, ∃ v ∈ ran s,
        ZFSet.pair k v ∈ s ∧ p = ZFSet.pair (insert k k) v)
      (ZFSet.prod ZFSet.omega.{u} (ran s)))

theorem mem_consFinSeq {x s p : ZFSet.{u}} (hs : ∃ n ∈ ZFSet.omega.{u}, ZFSet.IsFunc n (ran s) s) :
    p ∈ consFinSeq x s ↔ p = ZFSet.pair (zfNat.{u} 0) x ∨
      ∃ k v, ZFSet.pair k v ∈ s ∧ p = ZFSet.pair (insert k k) v := by
  rw [consFinSeq, ZFSet.mem_insert_iff, ZFSet.mem_sep]
  refine or_congr_right ⟨fun ⟨_, k, _, v, _, hkv, hp⟩ => ⟨k, v, hkv, hp⟩, ?_⟩
  rintro ⟨k, v, hkv, rfl⟩
  obtain ⟨n, hn, hF⟩ := hs
  obtain ⟨k', hk'n, v', hv', hp⟩ := ZFSet.mem_prod.mp (hF.1 hkv)
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
  have hkw : k ∈ ZFSet.omega.{u} := isOrdinal_omega.isTransitive.mem_trans hk'n hn
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hkw
  refine ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega (m + 1), mem_ran.mpr ⟨zfNat m, hkv⟩⟩,
    zfNat m, mem_dom.mpr ⟨v, hkv⟩, v, mem_ran.mpr ⟨zfNat m, hkv⟩, hkv, rfl⟩

/-- `Δ₀` predicate: `s'` is the result of prepending `x` to `s` (for `s : n → A`). -/
def IsConsFinSeq (w A x s s' : ZFSet.{u}) : Prop :=
  ∃ n ∈ w, ZFSet.IsFunc n A s ∧ ZFSet.IsFunc (insert n n) A s' ∧
    ZFSet.pair (zfNat.{u} 0) x ∈ s' ∧
    ∀ k ∈ n, ∀ v ∈ A, ZFSet.pair k v ∈ s → ZFSet.pair (insert k k) v ∈ s'

theorem consFinSeq_isConsFinSeq {A x s : ZFSet.{u}} (hx : x ∈ A)
    {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) (hsF : ZFSet.IsFunc n A s) :
    IsConsFinSeq ZFSet.omega A x s (consFinSeq x s) := by
  have hsRan : ZFSet.IsFunc n (ran s) s :=
    ⟨fun p hp => let ⟨k, hk, v, _, heq⟩ := ZFSet.mem_prod.mp (hsF.1 hp);
       heq ▸ ZFSet.pair_mem_prod.mpr ⟨hk, mem_ran.mpr ⟨k, heq ▸ hp⟩⟩, hsF.2⟩
  have hmem := fun p => mem_consFinSeq (x := x) (p := p) ⟨n, hn, hsRan⟩
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
  refine ⟨zfNat m, zfNat_mem_omega m, hsF, ⟨fun p hp => ?_, fun j hj => ?_⟩,
    (hmem _).mpr (Or.inl rfl), fun k hk v _ hkv => (hmem _).mpr (Or.inr ⟨k, v, hkv, rfl⟩)⟩
  · rcases (hmem p).mp hp with rfl | ⟨k, v, hkv, rfl⟩
    · exact ZFSet.pair_mem_prod.mpr
        ⟨(zfNat_mem_zfNat_iff 0 (m + 1)).mpr (Nat.zero_lt_succ m), hx⟩
    · obtain ⟨k', hk', v', hv', hp'⟩ := ZFSet.mem_prod.mp (hsF.1 hkv)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
      obtain ⟨r, rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive.mem_trans hk' (zfNat_mem_omega m))
      have hr : r < m := (zfNat_mem_zfNat_iff r m).mp hk'
      exact ZFSet.pair_mem_prod.mpr
        ⟨(zfNat_mem_zfNat_iff (r + 1) (m + 1)).mpr (Nat.succ_lt_succ hr), hv'⟩
  · obtain ⟨r, rfl⟩ := mem_omega_iff.mp
      (isOrdinal_omega.isTransitive.mem_trans hj (zfNat_mem_omega (m + 1)))
    have hr : r < m + 1 := (zfNat_mem_zfNat_iff r (m + 1)).mp hj
    cases r with
    | zero =>
      refine ⟨x, (hmem _).mpr (Or.inl rfl), fun y hy => ?_⟩
      rcases (hmem _).mp hy with hp | ⟨k, v, _, hp⟩
      · exact (ZFSet.pair_inj.mp hp).2
      · exfalso
        have h0 : (∅ : ZFSet.{u}) = insert k k := (ZFSet.pair_inj.mp hp).1
        exact ZFSet.notMem_empty k (h0 ▸ ZFSet.mem_insert k k)
    | succ r =>
      have hrm : zfNat.{u} r ∈ zfNat.{u} m := (zfNat_mem_zfNat_iff r m).mpr (by omega)
      obtain ⟨v, hrv, huniq⟩ := hsF.2 (zfNat r) hrm
      refine ⟨v, (hmem _).mpr (Or.inr ⟨zfNat r, v, hrv, rfl⟩), fun y hy => ?_⟩
      rcases (hmem _).mp hy with hp | ⟨k, v', hkv', hp⟩
      · exfalso
        exact zfNat_ne_of_ne (Nat.succ_ne_zero r) (ZFSet.pair_inj.mp hp).1
      · obtain ⟨hk, rfl⟩ := ZFSet.pair_inj.mp hp
        obtain ⟨k', hk'm, _, _, hp'⟩ := ZFSet.mem_prod.mp (hsF.1 hkv')
        obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hp'
        obtain ⟨j', rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive.mem_trans hk'm (zfNat_mem_omega m))
        have hjeq : j' = r := Nat.succ.inj (zfNat_injective hk).symm
        exact huniq y (hjeq ▸ hkv')

theorem isConsFinSeq_unique {A x s s' : ZFSet.{u}}
    (h : IsConsFinSeq ZFSet.omega A x s s') : s' = consFinSeq x s := by
  obtain ⟨n, hn, hsF, hs'F, h0, hsucc⟩ := h
  have hxA : x ∈ A := (ZFSet.pair_mem_prod.mp (hs'F.1 h0)).2
  have hc := consFinSeq_isConsFinSeq hxA hn hsF
  obtain ⟨w, _, hwF, hcF, hc0, hcsucc⟩ := hc
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
  have hweq : w = zfNat m := (dom_eq_of_isFunc hwF).symm.trans (dom_eq_of_isFunc hsF)
  subst hweq
  ext p
  constructor
  · intro hp
    obtain ⟨j, hj, v, _, rfl⟩ := ZFSet.mem_prod.mp (hs'F.1 hp)
    obtain ⟨r, rfl⟩ := mem_omega_iff.mp
      (isOrdinal_omega.isTransitive.mem_trans hj (zfNat_mem_omega (m + 1)))
    cases r with
    | zero =>
      have hv : v = x := (isFunction_of_isFunc hs'F).2 _ _ _ hp h0
      exact hv ▸ hc0
    | succ r =>
      have hrm : zfNat.{u} r ∈ zfNat.{u} m :=
        (zfNat_mem_zfNat_iff r m).mpr (Nat.lt_of_succ_lt_succ ((zfNat_mem_zfNat_iff _ _).mp hj))
      obtain ⟨w, hrw, _⟩ := hsF.2 (zfNat r) hrm
      have hwA : w ∈ A := (ZFSet.pair_mem_prod.mp (hsF.1 hrw)).2
      have hvw : v = w := (isFunction_of_isFunc hs'F).2 _ _ _ hp (hsucc _ hrm _ hwA hrw)
      exact hvw ▸ hcsucc _ hrm _ hwA hrw
  · intro hp
    obtain ⟨j, hj, v, _, rfl⟩ := ZFSet.mem_prod.mp (hcF.1 hp)
    obtain ⟨r, rfl⟩ := mem_omega_iff.mp
      (isOrdinal_omega.isTransitive.mem_trans hj (zfNat_mem_omega (m + 1)))
    cases r with
    | zero =>
      have hv : v = x := (isFunction_of_isFunc hcF).2 _ _ _ hp hc0
      exact hv ▸ h0
    | succ r =>
      have hrm : zfNat.{u} r ∈ zfNat.{u} m :=
        (zfNat_mem_zfNat_iff r m).mpr (Nat.lt_of_succ_lt_succ ((zfNat_mem_zfNat_iff _ _).mp hj))
      obtain ⟨w, hrw, _⟩ := hsF.2 (zfNat r) hrm
      have hwA : w ∈ A := (ZFSet.pair_mem_prod.mp (hsF.1 hrw)).2
      have hvw : v = w := (isFunction_of_isFunc hcF).2 _ _ _ hp (hcsucc _ hrm _ hwA hrw)
      exact hvw ▸ hsucc _ hrm _ hwA hrw

theorem consFinSeq_mem_finSeqs {A x s : ZFSet.{u}} (hx : x ∈ A) (hs : s ∈ finSeqs A) :
    consFinSeq x s ∈ finSeqs A := by
  obtain ⟨n, hn, hsF⟩ := mem_finSeqs.mp hs
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨w, _, hwF, hcF, _, _⟩ := consFinSeq_isConsFinSeq hx (zfNat_mem_omega m) hsF
  have hweq : w = zfNat m := (dom_eq_of_isFunc hwF).symm.trans (dom_eq_of_isFunc hsF)
  subst hweq
  exact mem_finSeqs.mpr ⟨zfNat (m + 1), zfNat_mem_omega (m + 1), hcF⟩

theorem envOfFinSeq_consFinSeq {A x s : ZFSet.{u}} (hx : x ∈ A)
    {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) (hsF : ZFSet.IsFunc n A s) :
    envOfFinSeq (consFinSeq x s) = envCons x (envOfFinSeq s) := by
  obtain ⟨w, _, hwF, hcF, hc0, hcsucc⟩ := consFinSeq_isConsFinSeq hx hn hsF
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
  have hweq : w = zfNat m := (dom_eq_of_isFunc hwF).symm.trans (dom_eq_of_isFunc hsF)
  subst hweq
  have hdomS : dom s = zfNat m := dom_eq_of_isFunc hsF
  have hdomC : dom (consFinSeq x s) = zfNat (m + 1) := dom_eq_of_isFunc hcF
  funext i
  cases i with
  | zero =>
    unfold envOfFinSeq
    rw [envCons_zero, hdomC]
    have h0m : zfNat.{u} 0 ∈ zfNat.{u} (m + 1) :=
      (zfNat_mem_zfNat_iff 0 (m + 1)).mpr (Nat.zero_lt_succ m)
    split_ifs
    exact apply_eq_of_mem (isFunction_of_isFunc hcF) hc0
  | succ i =>
    unfold envOfFinSeq
    rw [envCons_succ, hdomC, hdomS]
    by_cases hi : i < m
    · have hi1 : zfNat.{u} i ∈ zfNat.{u} m := (zfNat_mem_zfNat_iff i m).mpr hi
      have hi2 : zfNat.{u} (i + 1) ∈ zfNat.{u} (m + 1) :=
        (zfNat_mem_zfNat_iff (i + 1) (m + 1)).mpr (Nat.succ_lt_succ hi)
      split_ifs
      have hpair : ZFSet.pair (zfNat i) (apply s (zfNat i)) ∈ s :=
        pair_apply_mem (isFunction_of_isFunc hsF) (hdomS.symm ▸ hi1)
      have hvA : apply s (zfNat i) ∈ A := (ZFSet.pair_mem_prod.mp (hsF.1 hpair)).2
      exact apply_eq_of_mem (isFunction_of_isFunc hcF) (hcsucc _ hi1 _ hvA hpair)
    · have hi1 : zfNat.{u} i ∉ zfNat.{u} m := fun h => hi ((zfNat_mem_zfNat_iff i m).mp h)
      have hi2 : zfNat.{u} (i + 1) ∉ zfNat.{u} (m + 1) := fun h =>
        hi (Nat.lt_of_succ_lt_succ ((zfNat_mem_zfNat_iff (i + 1) (m + 1)).mp h))
      split_ifs
      rfl

/-- `Δ₀` characterization of `F = finSeqs A` (relative to `w = ω`). -/
def IsFinSeqs (w A F : ZFSet.{u}) : Prop :=
  (∀ s ∈ F, ∃ n ∈ w, ZFSet.IsFunc n A s) ∧
  (∅ : ZFSet.{u}) ∈ F ∧
  ∀ s ∈ F, ∀ n ∈ w, ZFSet.IsFunc n A s → ∀ a ∈ A,
    insert (ZFSet.pair n a) s ∈ F

theorem isFinSeqs_iff {A F : ZFSet.{u}} :
    IsFinSeqs ZFSet.omega A F ↔ F = finSeqs A := by
  constructor
  · rintro ⟨hSub, hEmpty, hStep⟩
    have hAll : ∀ (n : ℕ) (s : ZFSet.{u}), ZFSet.IsFunc (zfNat.{u} n) A s → s ∈ F := by
      intro n; induction n with
      | zero =>
        intro s hsF
        have hs0 : s = ∅ := by
          ext p; simp only [ZFSet.notMem_empty, iff_false]
          intro hp
          obtain ⟨k, hk, _, _, _⟩ := ZFSet.mem_prod.mp (hsF.1 hp)
          exact ZFSet.notMem_empty k hk
        exact hs0 ▸ hEmpty
      | succ n ih =>
        intro s hsF
        let s' := restrict s (zfNat.{u} n)
        have hsub : zfNat.{u} n ⊆ zfNat.{u} (n + 1) := fun k hk => ZFSet.mem_insert_of_mem _ hk
        have hs'F : ZFSet.IsFunc (zfNat.{u} n) A s' := by
          refine ⟨fun p hp => ?_, fun k hk => ?_⟩
          · obtain ⟨hps, k, hkn, v, rfl⟩ := mem_restrict.mp hp
            exact ZFSet.pair_mem_prod.mpr ⟨hkn, (ZFSet.pair_mem_prod.mp (hsF.1 hps)).2⟩
          · obtain ⟨v, hkv, huniq⟩ := hsF.2 k (hsub hk)
            refine ⟨v, mem_restrict.mpr ⟨hkv, k, hk, v, rfl⟩,
              fun w hw => huniq w (mem_restrict.mp hw).1⟩
        obtain ⟨a, hna, _⟩ := hsF.2 (zfNat.{u} n) (ZFSet.mem_insert _ _)
        have haA : a ∈ A := (ZFSet.pair_mem_prod.mp (hsF.1 hna)).2
        have hSeq : s = insert (ZFSet.pair (zfNat.{u} n) a) s' := by
          ext p; rw [ZFSet.mem_insert_iff, mem_restrict]
          constructor
          · intro hp
            obtain ⟨k, hk, v, _, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hp)
            rcases ZFSet.mem_insert_iff.mp hk with rfl | hkn
            · exact Or.inl (congrArg (ZFSet.pair _) ((isFunction_of_isFunc hsF).2 _ _ _ hp hna))
            · exact Or.inr ⟨hp, k, hkn, v, rfl⟩
          · rintro (rfl | ⟨hp, _⟩)
            · exact hna
            · exact hp
        rw [hSeq]
        exact hStep s' (ih s' hs'F) (zfNat n) (zfNat_mem_omega n) hs'F a haA
    ext s; rw [mem_finSeqs]
    constructor
    · exact hSub s
    · rintro ⟨n, hnw, hsF⟩
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hnw
      exact hAll m s hsF
  · rintro rfl
    refine ⟨fun s hs => mem_finSeqs.mp hs,
      mem_finSeqs.mpr ⟨zfNat 0, zfNat_mem_omega 0,
        ⟨fun _ hp => (ZFSet.notMem_empty _ hp).elim, fun _ hx => (ZFSet.notMem_empty _ hx).elim⟩⟩,
      fun s _ n hnw hsF a ha => ?_⟩
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hnw
    refine mem_finSeqs.mpr ⟨zfNat (m + 1), zfNat_mem_omega (m + 1),
      ⟨fun p hp => ?_, fun k hk => ?_⟩⟩
    · rcases ZFSet.mem_insert_iff.mp hp with rfl | hps
      · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, ha⟩
      · obtain ⟨k, hkm, v, hvA, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hps)
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hkm, hvA⟩
    · rcases ZFSet.mem_insert_iff.mp hk with rfl | hkm
      · refine ⟨a, ZFSet.mem_insert _ _, fun v hv => ?_⟩
        rcases ZFSet.mem_insert_iff.mp hv with hp | hps
        · exact (ZFSet.pair_inj.mp hp).2
        · exfalso
          exact ZFSet.mem_irrefl _ (ZFSet.pair_mem_prod.mp (hsF.1 hps)).1
      · obtain ⟨v, hkv, huniq⟩ := hsF.2 k hkm
        refine ⟨v, ZFSet.mem_insert_of_mem _ hkv, fun w hw => ?_⟩
        rcases ZFSet.mem_insert_iff.mp hw with hp | hps
        · exfalso
          exact ZFSet.mem_irrefl _ ((ZFSet.pair_inj.mp hp).1 ▸ hkm)
        · exact huniq w hps

/-- Internal Tarski satisfaction relation `satRel A ⊆ codedFormulas × finSeqs A`. -/
def satRel (A : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun c s => ∃ φ : ZFFormula,
      c = codeFormula.{u} φ ∧ Realize { x : ZFSet.{u} | x ∈ A } φ (envOfFinSeq s))
    codedFormulas.{u} (finSeqs A)

theorem pair_mem_satRel {A s : ZFSet.{u}} {φ : ZFFormula} (hs : s ∈ finSeqs A) :
    ZFSet.pair (codeFormula.{u} φ) s ∈ satRel A ↔
      Realize { x : ZFSet.{u} | x ∈ A } φ (envOfFinSeq s) := by
  rw [satRel, ZFSet.mem_pairSep]
  constructor
  · rintro ⟨c, _, s', _, hp, φ', rfl, hreal⟩
    obtain ⟨h1, rfl⟩ := ZFSet.pair_inj.mp hp
    rw [codeFormula_injective h1]; exact hreal
  · intro hreal
    exact ⟨codeFormula φ, codeFormula_mem_codedFormulas φ, s, hs, rfl, φ, rfl, hreal⟩

/-- `Δ₀` evaluation predicate `v = evalAt s i` (given `s : n → A`). -/
def IsEvalAt (n s i v : ZFSet.{u}) : Prop :=
  (i ∈ n ∧ ZFSet.pair i v ∈ s) ∨ (i ∉ n ∧ v = ∅)

theorem isEvalAt_iff {A n s : ZFSet.{u}} (hsF : ZFSet.IsFunc n A s) (i : ℕ) (v : ZFSet.{u}) :
    IsEvalAt n s (zfNat.{u} i) v ↔ v = envOfFinSeq s i := by
  have hdom : dom s = n := dom_eq_of_isFunc hsF
  unfold IsEvalAt envOfFinSeq
  rw [hdom]
  by_cases hi : zfNat.{u} i ∈ n
  · simp only [hi, true_and, not_true_eq_false, false_and, or_false, ↓reduceIte]
    constructor
    · intro hp; exact (apply_eq_of_mem (isFunction_of_isFunc hsF) hp).symm
    · rintro rfl; exact pair_apply_mem (isFunction_of_isFunc hsF) (hdom.symm ▸ hi)
  · simp only [hi, false_and, not_false_eq_true, true_and, false_or, ↓reduceIte]

/-- `Δ₀` characterization of `S = satRel A` given `w = ω`, `F = finSeqs A`, `C = codedFormulas`. -/
def IsSatRel (w A F C S : ZFSet.{u}) : Prop :=
  (∀ p ∈ S, ∃ φ ∈ C, ∃ s ∈ F, p = ZFSet.pair φ s) ∧
  (∀ s ∈ F, ∀ n ∈ w, ZFSet.IsFunc n A s →
    (∀ i ∈ w, ∀ j ∈ w,
      (ZFSet.pair (ZFSet.pair (zfNat 0) (ZFSet.pair i j)) s ∈ S ↔
        ∃ v₁ ∈ insert ∅ A, ∃ v₂ ∈ insert ∅ A,
          IsEvalAt n s i v₁ ∧ IsEvalAt n s j v₂ ∧ v₁ ∈ v₂) ∧
      (ZFSet.pair (ZFSet.pair (zfNat 1) (ZFSet.pair i j)) s ∈ S ↔
        ∃ v₁ ∈ insert ∅ A, ∃ v₂ ∈ insert ∅ A,
          IsEvalAt n s i v₁ ∧ IsEvalAt n s j v₂ ∧ v₁ = v₂)) ∧
    (∀ φ ∈ C,
      (ZFSet.pair (ZFSet.pair (zfNat 2) φ) s ∈ S ↔ ZFSet.pair φ s ∉ S) ∧
      (ZFSet.pair (ZFSet.pair (zfNat 4) φ) s ∈ S ↔
        ∃ x ∈ A, ∃ s' ∈ F, IsConsFinSeq w A x s s' ∧ ZFSet.pair φ s' ∈ S)) ∧
    (∀ φ ∈ C, ∀ ψ ∈ C,
      (ZFSet.pair (ZFSet.pair (zfNat 3) (ZFSet.pair φ ψ)) s ∈ S ↔
        ZFSet.pair φ s ∈ S ∧ ZFSet.pair ψ s ∈ S)))

theorem isSatRel_iff {A S : ZFSet.{u}} :
    IsSatRel ZFSet.omega A (finSeqs A) codedFormulas S ↔ S = satRel A := by
  have hEvalMem : ∀ {n s}, ZFSet.IsFunc n A s → ∀ i : ℕ, envOfFinSeq s i ∈ insert ∅ A := by
    intro n s hsF i
    unfold envOfFinSeq
    split_ifs with h
    · exact ZFSet.mem_insert_of_mem _ (apply_mem_codomain hsF (dom_eq_of_isFunc hsF ▸ h))
    · exact ZFSet.mem_insert _ _
  constructor
  · rintro ⟨hSub, hClauses⟩
    have hInd : ∀ φ : ZFFormula, ∀ s ∈ finSeqs A,
        ZFSet.pair (codeFormula.{u} φ) s ∈ S ↔
          Realize { x : ZFSet.{u} | x ∈ A } φ (envOfFinSeq s) := by
      intro φ; induction φ with
      | mem i j =>
        intro s hs
        obtain ⟨n, hnw, hsF⟩ := mem_finSeqs.mp hs
        rw [codeFormula, ((hClauses s hs n hnw hsF).1 _ (zfNat_mem_omega i) _
          (zfNat_mem_omega j)).1, realize_mem]
        constructor
        · rintro ⟨v₁, _, v₂, _, h1, h2, hlt⟩
          rw [(isEvalAt_iff hsF i v₁).mp h1, (isEvalAt_iff hsF j v₂).mp h2] at hlt; exact hlt
        · intro hlt
          exact ⟨envOfFinSeq s i, hEvalMem hsF i, envOfFinSeq s j, hEvalMem hsF j,
            (isEvalAt_iff hsF i _).mpr rfl, (isEvalAt_iff hsF j _).mpr rfl, hlt⟩
      | eq i j =>
        intro s hs
        obtain ⟨n, hnw, hsF⟩ := mem_finSeqs.mp hs
        rw [codeFormula, ((hClauses s hs n hnw hsF).1 _ (zfNat_mem_omega i) _
          (zfNat_mem_omega j)).2, realize_eq]
        constructor
        · rintro ⟨v₁, _, v₂, _, h1, h2, heq⟩
          rw [(isEvalAt_iff hsF i v₁).mp h1, (isEvalAt_iff hsF j v₂).mp h2] at heq; exact heq
        · intro heq
          exact ⟨envOfFinSeq s i, hEvalMem hsF i, envOfFinSeq s j, hEvalMem hsF j,
            (isEvalAt_iff hsF i _).mpr rfl, (isEvalAt_iff hsF j _).mpr rfl, heq⟩
      | not φ ih =>
        intro s hs
        obtain ⟨n, hnw, hsF⟩ := mem_finSeqs.mp hs
        rw [codeFormula, ((hClauses s hs n hnw hsF).2.1 _ (codeFormula_mem_codedFormulas φ)).1,
          realize_not, ih s hs]
      | and φ ψ ih₁ ih₂ =>
        intro s hs
        obtain ⟨n, hnw, hsF⟩ := mem_finSeqs.mp hs
        rw [codeFormula, (hClauses s hs n hnw hsF).2.2 _ (codeFormula_mem_codedFormulas φ) _
          (codeFormula_mem_codedFormulas ψ), realize_and, ih₁ s hs, ih₂ s hs]
      | ex φ ih =>
        intro s hs
        obtain ⟨n, hnw, hsF⟩ := mem_finSeqs.mp hs
        rw [codeFormula, ((hClauses s hs n hnw hsF).2.1 _ (codeFormula_mem_codedFormulas φ)).2,
          realize_ex]
        constructor
        · rintro ⟨x, hxA, s', hs'F, hcons, hmem⟩
          refine ⟨x, hxA, ?_⟩
          have hs'eq : s' = consFinSeq x s := isConsFinSeq_unique hcons
          rw [hs'eq] at hmem hs'F
          have hreal := (ih _ hs'F).mp hmem
          rwa [envOfFinSeq_consFinSeq hxA hnw hsF] at hreal
        · rintro ⟨x, hxA, hreal⟩
          have hcons := consFinSeq_isConsFinSeq hxA hnw hsF
          have hcMem : consFinSeq x s ∈ finSeqs A := consFinSeq_mem_finSeqs hxA hs
          refine ⟨x, hxA, consFinSeq x s, hcMem, hcons, (ih _ hcMem).mpr ?_⟩
          rwa [envOfFinSeq_consFinSeq hxA hnw hsF]
    ext p
    constructor
    · intro hp
      obtain ⟨c, hcC, s, hsF, rfl⟩ := hSub p hp
      obtain ⟨φ, rfl⟩ := mem_codedFormulas.mp hcC
      exact (pair_mem_satRel hsF).mpr ((hInd φ s hsF).mp hp)
    · intro hp
      obtain ⟨c, hcC, s, hsF, rfl, _⟩ := ZFSet.mem_pairSep.mp hp
      obtain ⟨φ, rfl⟩ := mem_codedFormulas.mp hcC
      exact (hInd φ s hsF).mpr ((pair_mem_satRel hsF).mp hp)
  · rintro rfl
    refine ⟨fun p hp => ?_, fun s hs n hnw hsF => ⟨fun i hi j hj => ?_, fun c hc => ?_,
      fun c₁ hc₁ c₂ hc₂ => ?_⟩⟩
    · obtain ⟨c, hc, s, hs, rfl, _⟩ := ZFSet.mem_pairSep.mp hp
      exact ⟨c, hc, s, hs, rfl⟩
    · obtain ⟨i', rfl⟩ := mem_omega_iff.mp hi; obtain ⟨j', rfl⟩ := mem_omega_iff.mp hj
      refine ⟨?_, ?_⟩
      · change ZFSet.pair (codeFormula (.mem i' j')) s ∈ satRel A ↔ _
        rw [pair_mem_satRel hs, realize_mem]
        constructor
        · intro hlt
          exact ⟨envOfFinSeq s i', hEvalMem hsF i', envOfFinSeq s j', hEvalMem hsF j',
            (isEvalAt_iff hsF i' _).mpr rfl, (isEvalAt_iff hsF j' _).mpr rfl, hlt⟩
        · rintro ⟨v₁, _, v₂, _, h1, h2, hlt⟩
          rw [(isEvalAt_iff hsF i' v₁).mp h1, (isEvalAt_iff hsF j' v₂).mp h2] at hlt; exact hlt
      · change ZFSet.pair (codeFormula (.eq i' j')) s ∈ satRel A ↔ _
        rw [pair_mem_satRel hs, realize_eq]
        constructor
        · intro heq
          exact ⟨envOfFinSeq s i', hEvalMem hsF i', envOfFinSeq s j', hEvalMem hsF j',
            (isEvalAt_iff hsF i' _).mpr rfl, (isEvalAt_iff hsF j' _).mpr rfl, heq⟩
        · rintro ⟨v₁, _, v₂, _, h1, h2, heq⟩
          rw [(isEvalAt_iff hsF i' v₁).mp h1, (isEvalAt_iff hsF j' v₂).mp h2] at heq; exact heq
    · obtain ⟨φ, rfl⟩ := mem_codedFormulas.mp hc
      refine ⟨?_, ?_⟩
      · change ZFSet.pair (codeFormula (.not φ)) s ∈ satRel A ↔ _
        rw [pair_mem_satRel hs, pair_mem_satRel hs, realize_not]
      · change ZFSet.pair (codeFormula (.ex φ)) s ∈ satRel A ↔ _
        rw [pair_mem_satRel hs, realize_ex]
        constructor
        · rintro ⟨x, hxA, hreal⟩
          have hcons := consFinSeq_isConsFinSeq hxA hnw hsF
          have hcMem : consFinSeq x s ∈ finSeqs A := consFinSeq_mem_finSeqs hxA hs
          refine ⟨x, hxA, consFinSeq x s, hcMem, hcons, (pair_mem_satRel hcMem).mpr ?_⟩
          rwa [envOfFinSeq_consFinSeq hxA hnw hsF]
        · rintro ⟨x, hxA, s', hs'F, hcons, hmem⟩
          have hs'eq : s' = consFinSeq x s := isConsFinSeq_unique hcons
          rw [hs'eq] at hmem hs'F
          refine ⟨x, hxA, ?_⟩
          have hreal := (pair_mem_satRel hs'F).mp hmem
          rwa [envOfFinSeq_consFinSeq hxA hnw hsF] at hreal
    · obtain ⟨φ, rfl⟩ := mem_codedFormulas.mp hc₁
      obtain ⟨ψ, rfl⟩ := mem_codedFormulas.mp hc₂
      change ZFSet.pair (codeFormula (.and φ ψ)) s ∈ satRel A ↔ _
      rw [pair_mem_satRel hs, pair_mem_satRel hs, pair_mem_satRel hs, realize_and]

/-! ### Definable Powerset `defPowerset A` and Canonical Well-Order `defPowersetOrder A R` -/

/-- The definable powerset `Def(A)`: subsets of `A` definable over `(A, ∈)` with parameters in
`A`. -/
def defPowerset (A : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun y => ∃ φ : ZFFormula, ∃ s ∈ finSeqs A,
      ∀ x ∈ A, x ∈ y ↔ Realize { z : ZFSet.{u} | z ∈ A } φ (envCons x (envOfFinSeq s)))
    A.powerset

theorem mem_defPowerset {A y : ZFSet.{u}} :
    y ∈ defPowerset A ↔ y ⊆ A ∧ ∃ φ : ZFFormula, ∃ s ∈ finSeqs A,
      ∀ x ∈ A, x ∈ y ↔ Realize { z : ZFSet.{u} | z ∈ A } φ (envCons x (envOfFinSeq s)) := by
  rw [defPowerset, ZFSet.mem_sep, ZFSet.mem_powerset]

/-- `Δ₀` relation: `(φ, s)` defines `y` over `(A, ∈)` using `F = finSeqs A`, `S = satRel A`. -/
def DefinesIn (w A F S y φ s : ZFSet.{u}) : Prop :=
  y ⊆ A ∧ ∀ x ∈ A, x ∈ y ↔ ∃ s' ∈ F, IsConsFinSeq w A x s s' ∧ ZFSet.pair φ s' ∈ S

theorem definesIn_iff {A y s : ZFSet.{u}} {φ : ZFFormula} (hs : s ∈ finSeqs A) :
    DefinesIn ZFSet.omega A (finSeqs A) (satRel A) y (codeFormula.{u} φ) s ↔
      y ⊆ A ∧ ∀ x ∈ A, x ∈ y ↔
        Realize { z : ZFSet.{u} | z ∈ A } φ (envCons x (envOfFinSeq s)) := by
  obtain ⟨n, hnw, hsF⟩ := mem_finSeqs.mp hs
  refine and_congr_right fun _ => forall_congr' fun x => imp_congr_right fun hxA =>
    iff_congr Iff.rfl ?_
  constructor
  · rintro ⟨s', hs'F, hcons, hmem⟩
    have hs'eq : s' = consFinSeq x s := isConsFinSeq_unique hcons
    rw [hs'eq] at hmem hs'F
    have hreal := (pair_mem_satRel hs'F).mp hmem
    rwa [envOfFinSeq_consFinSeq hxA hnw hsF] at hreal
  · intro hreal
    have hcons := consFinSeq_isConsFinSeq hxA hnw hsF
    have hcMem : consFinSeq x s ∈ finSeqs A := consFinSeq_mem_finSeqs hxA hs
    refine ⟨consFinSeq x s, hcMem, hcons, (pair_mem_satRel hcMem).mpr ?_⟩
    rwa [envOfFinSeq_consFinSeq hxA hnw hsF]

/-- `Δ₀` characterization of `D = defPowerset A`. -/
def IsDefPowerset (w A F C S D : ZFSet.{u}) : Prop :=
  (∀ y ∈ D, ∃ φ ∈ C, ∃ s ∈ F, DefinesIn w A F S y φ s) ∧
  ∀ φ ∈ C, ∀ s ∈ F, ∃ y ∈ D, DefinesIn w A F S y φ s

theorem isDefPowerset_iff {A D : ZFSet.{u}} :
    IsDefPowerset ZFSet.omega A (finSeqs A) codedFormulas (satRel A) D ↔ D = defPowerset A := by
  constructor
  · rintro ⟨hSub, hEx⟩
    ext y; rw [mem_defPowerset]
    constructor
    · intro hyD
      obtain ⟨c, hcC, s, hsF, hdef⟩ := hSub y hyD
      obtain ⟨φ, rfl⟩ := mem_codedFormulas.mp hcC
      obtain ⟨hyA, hspec⟩ := (definesIn_iff hsF).mp hdef
      exact ⟨hyA, φ, s, hsF, hspec⟩
    · rintro ⟨hyA, φ, s, hsF, hspec⟩
      obtain ⟨y', hy'D, hdef'⟩ := hEx _ (codeFormula_mem_codedFormulas φ) s hsF
      obtain ⟨hy'A, hspec'⟩ := (definesIn_iff hsF).mp hdef'
      have heq : y = y' := ZFSet.ext fun x =>
        ⟨fun hx => (hspec' x (hyA hx)).mpr ((hspec x (hyA hx)).mp hx),
         fun hx => (hspec x (hy'A hx)).mpr ((hspec' x (hy'A hx)).mp hx)⟩
      exact heq ▸ hy'D
  · rintro rfl
    refine ⟨fun y hy => ?_, fun c hc s hs => ?_⟩
    · obtain ⟨hyA, φ, s, hsF, hspec⟩ := mem_defPowerset.mp hy
      exact ⟨codeFormula φ, codeFormula_mem_codedFormulas φ, s, hsF,
        (definesIn_iff hsF).mpr ⟨hyA, hspec⟩⟩
    · obtain ⟨φ, rfl⟩ := mem_codedFormulas.mp hc
      let y := ZFSet.sep (fun x => Realize { z : ZFSet.{u} | z ∈ A } φ
        (envCons x (envOfFinSeq s))) A
      refine ⟨y, mem_defPowerset.mpr ⟨ZFSet.sep_subset, φ, s, hs, fun x hx => ?_⟩,
        (definesIn_iff hs).mpr ⟨ZFSet.sep_subset, fun x hx => ?_⟩⟩
      · simp only [SetLike.setOfPred_mem_eq, ZFSet.mem_sep, hx, true_and, y]
      · simp only [SetLike.setOfPred_mem_eq, ZFSet.mem_sep, hx, true_and, y]

/-- Strict total well-ordering of a set `A` by a binary relation `R ⊆ A × A`. -/
def IsStrictWellOrder (A R : ZFSet.{u}) : Prop :=
  R ⊆ ZFSet.prod A A ∧
  (∀ x ∈ A, ZFSet.pair x x ∉ R) ∧
  (∀ x ∈ A, ∀ y ∈ A, ∀ z ∈ A, ZFSet.pair x y ∈ R → ZFSet.pair y z ∈ R → ZFSet.pair x z ∈ R) ∧
  (∀ x ∈ A, ∀ y ∈ A, ZFSet.pair x y ∈ R ∨ x = y ∨ ZFSet.pair y x ∈ R) ∧
  WellFounded (fun x y : { z : ZFSet.{u} // z ∈ A } => ZFSet.pair x.val y.val ∈ R)

/-- `Δ₀` lexicographic order on finite sequences `finSeqs A` induced by `(A, R)`. -/
def LexFinSeqLt (w A R s₁ s₂ : ZFSet.{u}) : Prop :=
  ∃ n₁ ∈ w, ∃ n₂ ∈ w, ZFSet.IsFunc n₁ A s₁ ∧ ZFSet.IsFunc n₂ A s₂ ∧
    (n₁ ∈ n₂ ∨ (n₁ = n₂ ∧ ∃ k ∈ n₁,
      (∀ j ∈ k, ∀ v ∈ A, ZFSet.pair j v ∈ s₁ → ZFSet.pair j v ∈ s₂) ∧
      ∃ v₁ ∈ A, ∃ v₂ ∈ A, ZFSet.pair k v₁ ∈ s₁ ∧ ZFSet.pair k v₂ ∈ s₂ ∧ ZFSet.pair v₁ v₂ ∈ R))

theorem lexFinSeqLt_irrefl {A R s : ZFSet.{u}} (hR : IsStrictWellOrder A R) :
    ¬ LexFinSeqLt ZFSet.omega A R s s := by
  rintro ⟨n₁, _, n₂, _, hF1, hF2, hlt | ⟨_, k, _, _, v₁, hv₁A, v₂, _, h1, h2, hv12⟩⟩
  · have heq : n₁ = n₂ := (dom_eq_of_isFunc hF1).symm.trans (dom_eq_of_isFunc hF2)
    exact ZFSet.mem_irrefl _ (heq ▸ hlt)
  · have hv : v₁ = v₂ := (isFunction_of_isFunc hF1).2 k v₁ v₂ h1 h2
    exact hR.2.1 v₁ hv₁A (hv ▸ hv12)

theorem lexFinSeqLt_trans {A R s₁ s₂ s₃ : ZFSet.{u}} (hR : IsStrictWellOrder A R)
    (h12 : LexFinSeqLt ZFSet.omega A R s₁ s₂) (h23 : LexFinSeqLt ZFSet.omega A R s₂ s₃) :
    LexFinSeqLt ZFSet.omega A R s₁ s₃ := by
  obtain ⟨n₁, hn₁, n₂, hn₂, hF1, hF2, hord1⟩ := h12
  obtain ⟨n₂', _, n₃, hn₃, hF2', hF3, hord2⟩ := h23
  have hn2eq : n₂' = n₂ := (dom_eq_of_isFunc hF2').symm.trans (dom_eq_of_isFunc hF2)
  subst hn2eq
  refine ⟨n₁, hn₁, n₃, hn₃, hF1, hF3, ?_⟩
  rcases hord1 with hlt1 | ⟨rfl, k₁, hk₁, heq1, a₁, ha₁, b₁, hb₁, h1a, h2b, hab⟩
  · rcases hord2 with hlt2 | ⟨rfl, _⟩
    · exact Or.inl ((isOrdinal_omega.mem hn₃).isTransitive.mem_trans hlt1 hlt2)
    · exact Or.inl hlt1
  · rcases hord2 with hlt2 | ⟨rfl, k₂, hk₂, heq2, a₂, ha₂, c₂, hc₂, h2a, h3c, hac⟩
    · exact Or.inl hlt2
    · right; refine ⟨rfl, ?_⟩
      rcases ZFSet.IsOrdinal.mem_trichotomous
          ((isOrdinal_omega.mem hn₁).mem hk₁) ((isOrdinal_omega.mem hn₁).mem hk₂) with
          hklt | rfl | hkgt
      · refine ⟨k₁, hk₁, fun j hj v hv h1v => heq2 j
            (((isOrdinal_omega.mem hn₁).mem hk₂).isTransitive.mem_trans hj hklt)
            v hv (heq1 j hj v hv h1v),
          a₁, ha₁, b₁, hb₁, h1a, heq2 k₁ hklt b₁ hb₁ h2b, hab⟩
      · have hba : b₁ = a₂ := (isFunction_of_isFunc hF2).2 k₁ b₁ a₂ h2b h2a
        refine ⟨k₁, hk₁, fun j hj v hv h1v => heq2 j hj v hv (heq1 j hj v hv h1v),
          a₁, ha₁, c₂, hc₂, h1a, h3c, hR.2.2.1 a₁ ha₁ b₁ hb₁ c₂ hc₂ hab (hba ▸ hac)⟩
      · have h1a₂ : ZFSet.pair k₂ a₂ ∈ s₁ := by
          obtain ⟨v, hv, _⟩ := hF1.2 k₂ hk₂
          have hvA : v ∈ A := (ZFSet.pair_mem_prod.mp (hF1.1 hv)).2
          have hv2 := heq1 k₂ hkgt v hvA hv
          have hveq : v = a₂ := (isFunction_of_isFunc hF2).2 k₂ v a₂ hv2 h2a
          exact hveq ▸ hv
        refine ⟨k₂, hk₂, fun j hj v hv h1v => heq2 j hj v hv
            (heq1 j (((isOrdinal_omega.mem hn₁).mem hk₁).isTransitive.mem_trans hj hkgt)
              v hv h1v),
          a₂, ha₂, c₂, hc₂, h1a₂, h3c, hac⟩

theorem lexFinSeqLt_trichotomous {A R s₁ s₂ : ZFSet.{u}} (hR : IsStrictWellOrder A R)
    (hs₁ : s₁ ∈ finSeqs A) (hs₂ : s₂ ∈ finSeqs A) :
    LexFinSeqLt ZFSet.omega A R s₁ s₂ ∨ s₁ = s₂ ∨ LexFinSeqLt ZFSet.omega A R s₂ s₁ := by
  obtain ⟨n₁, hn₁, hF1⟩ := mem_finSeqs.mp hs₁
  obtain ⟨n₂, hn₂, hF2⟩ := mem_finSeqs.mp hs₂
  rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hn₁) (isOrdinal_omega.mem hn₂) with
    hlt | rfl | hgt
  · exact Or.inl ⟨n₁, hn₁, n₂, hn₂, hF1, hF2, Or.inl hlt⟩
  · by_cases hEq : ∀ j ∈ n₁, apply s₁ j = apply s₂ j
    · right; left
      ext p; constructor
      · intro hp
        obtain ⟨k, hk, v, _, rfl⟩ := ZFSet.mem_prod.mp (hF1.1 hp)
        have hv : v = apply s₁ k := (apply_eq_of_mem (isFunction_of_isFunc hF1) hp).symm
        rw [hv, hEq k hk]
        exact pair_apply_mem (isFunction_of_isFunc hF2) ((dom_eq_of_isFunc hF2).symm ▸ hk)
      · intro hp
        obtain ⟨k, hk, v, _, rfl⟩ := ZFSet.mem_prod.mp (hF2.1 hp)
        have hv : v = apply s₂ k := (apply_eq_of_mem (isFunction_of_isFunc hF2) hp).symm
        rw [hv, ← hEq k hk]
        exact pair_apply_mem (isFunction_of_isFunc hF1) ((dom_eq_of_isFunc hF1).symm ▸ hk)
    · classical
      obtain ⟨j, hjm, hne⟩ : ∃ j ∈ n₁, apply s₁ j ≠ apply s₂ j := by
        by_contra hall; exact hEq fun j hj => by_contra fun hne => hall ⟨j, hj, hne⟩
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn₁
      have hex : ∃ r : ℕ, r < m ∧ apply s₁ (zfNat.{u} r) ≠ apply s₂ (zfNat.{u} r) := by
        obtain ⟨r, rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive.mem_trans hjm (zfNat_mem_omega m))
        exact ⟨r, (zfNat_mem_zfNat_iff r m).mp hjm, hne⟩
      let r := Nat.find hex
      have hr : r < m ∧ apply s₁ (zfNat.{u} r) ≠ apply s₂ (zfNat.{u} r) := Nat.find_spec hex
      have hrmin : ∀ j < r, apply s₁ (zfNat.{u} j) = apply s₂ (zfNat.{u} j) := fun j hj => by
        by_contra hne; exact Nat.find_min hex hj ⟨lt_trans hj hr.1, hne⟩
      have hrm : zfNat.{u} r ∈ zfNat.{u} m := (zfNat_mem_zfNat_iff r m).mpr hr.1
      have hv1A : apply s₁ (zfNat.{u} r) ∈ A := apply_mem_codomain hF1 hrm
      have hv2A : apply s₂ (zfNat.{u} r) ∈ A := apply_mem_codomain hF2 hrm
      have hp1 : ZFSet.pair (zfNat.{u} r) (apply s₁ (zfNat.{u} r)) ∈ s₁ :=
        pair_apply_mem (isFunction_of_isFunc hF1) ((dom_eq_of_isFunc hF1).symm ▸ hrm)
      have hp2 : ZFSet.pair (zfNat.{u} r) (apply s₂ (zfNat.{u} r)) ∈ s₂ :=
        pair_apply_mem (isFunction_of_isFunc hF2) ((dom_eq_of_isFunc hF2).symm ▸ hrm)
      rcases hR.2.2.2.1 _ hv1A _ hv2A with hlt | heq | hgt
      · refine Or.inl ⟨zfNat m, zfNat_mem_omega m, zfNat m, zfNat_mem_omega m, hF1, hF2,
          Or.inr ⟨rfl, zfNat r, hrm, fun j hj v _ h1 => ?_, _, hv1A, _, hv2A, hp1, hp2, hlt⟩⟩
        obtain ⟨j', rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive.mem_trans hj (zfNat_mem_omega r))
        have hjm : zfNat.{u} j' ∈ zfNat.{u} m :=
          (zfNat_mem_zfNat_iff j' m).mpr (lt_trans ((zfNat_mem_zfNat_iff j' r).mp hj) hr.1)
        have hv : v = apply s₁ (zfNat j') := (apply_eq_of_mem (isFunction_of_isFunc hF1) h1).symm
        rw [hv, hrmin j' ((zfNat_mem_zfNat_iff j' r).mp hj)]
        exact pair_apply_mem (isFunction_of_isFunc hF2) ((dom_eq_of_isFunc hF2).symm ▸ hjm)
      · exact (hr.2 heq).elim
      · refine Or.inr (Or.inr ⟨zfNat m, zfNat_mem_omega m, zfNat m, zfNat_mem_omega m, hF2, hF1,
          Or.inr ⟨rfl, zfNat r, hrm, fun j hj v _ h2 => ?_, _, hv2A, _, hv1A, hp2, hp1, hgt⟩⟩)
        obtain ⟨j', rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive.mem_trans hj (zfNat_mem_omega r))
        have hjm : zfNat.{u} j' ∈ zfNat.{u} m :=
          (zfNat_mem_zfNat_iff j' m).mpr (lt_trans ((zfNat_mem_zfNat_iff j' r).mp hj) hr.1)
        have hv : v = apply s₂ (zfNat j') := (apply_eq_of_mem (isFunction_of_isFunc hF2) h2).symm
        rw [hv, ← hrmin j' ((zfNat_mem_zfNat_iff j' r).mp hj)]
        exact pair_apply_mem (isFunction_of_isFunc hF1) ((dom_eq_of_isFunc hF1).symm ▸ hjm)
  · exact Or.inr (Or.inr ⟨n₂, hn₂, n₁, hn₁, hF2, hF1, Or.inl hgt⟩)

theorem wellFounded_lexFinSeqLt {A R : ZFSet.{u}} (hR : IsStrictWellOrder A R) :
    WellFounded (fun s₁ s₂ : { s : ZFSet.{u} // s ∈ finSeqs A } =>
      LexFinSeqLt ZFSet.omega A R s₁.val s₂.val) := by
  let Lt := fun s₁ s₂ : { s : ZFSet.{u} // s ∈ finSeqs A } =>
    LexFinSeqLt ZFSet.omega A R s₁.val s₂.val
  have hLen : ∀ n : ℕ, ∀ s : { s : ZFSet.{u} // s ∈ finSeqs A },
      ZFSet.IsFunc (zfNat.{u} n) A s.val → Acc Lt s := by
    intro n
    refine Nat.strong_induction_on n fun n ih => ?_
    cases n with
    | zero =>
      intro s hsF
      refine Acc.intro s fun t ht => ?_
      obtain ⟨n₁, _, n₂, _, _, hF2, hlt | ⟨rfl, k, hk, _⟩⟩ := ht
      · have hn2 : n₂ = zfNat.{u} 0 := (dom_eq_of_isFunc hF2).symm.trans (dom_eq_of_isFunc hsF)
        exact (ZFSet.notMem_empty _ (hn2 ▸ hlt)).elim
      · have hn1 : n₁ = zfNat.{u} 0 := (dom_eq_of_isFunc hF2).symm.trans (dom_eq_of_isFunc hsF)
        exact (ZFSet.notMem_empty _ (hn1 ▸ hk)).elim
    | succ n =>
      let shiftDown : ZFSet.{u} → ZFSet.{u} := fun s =>
        ZFSet.sep (fun p => ∃ j ∈ zfNat.{u} n, ∃ v ∈ A,
            ZFSet.pair (insert j j) v ∈ s ∧ p = ZFSet.pair j v)
          (ZFSet.prod (zfNat.{u} n) A)
      have hShiftF : ∀ s, ZFSet.IsFunc (zfNat.{u} (n + 1)) A s →
          ZFSet.IsFunc (zfNat.{u} n) A (shiftDown s) := by
        intro s hsF
        refine ⟨fun p hp => (ZFSet.mem_sep.mp hp).1, fun j hj => ?_⟩
        obtain ⟨r, rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive.mem_trans hj (zfNat_mem_omega n))
        have hr1 : zfNat.{u} (r + 1) ∈ zfNat.{u} (n + 1) :=
          (zfNat_mem_zfNat_iff (r + 1) (n + 1)).mpr
            (Nat.succ_lt_succ ((zfNat_mem_zfNat_iff r n).mp hj))
        obtain ⟨v, hrv, huniq⟩ := hsF.2 _ hr1
        have hvA : v ∈ A := (ZFSet.pair_mem_prod.mp (hsF.1 hrv)).2
        refine ⟨v, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hj, hvA⟩, zfNat r, hj, v, hvA,
          hrv, rfl⟩, fun w hw => ?_⟩
        obtain ⟨_, j', _, v', _, h', hp⟩ := ZFSet.mem_sep.mp hw
        obtain ⟨hjeq, rfl⟩ := ZFSet.pair_inj.mp hp
        subst hjeq; exact huniq w h'
      have hSubWF : WellFounded (fun u v : { u : ZFSet.{u} // ZFSet.IsFunc (zfNat.{u} n) A u } =>
          Lt ⟨u.val, mem_finSeqs.mpr ⟨zfNat n, zfNat_mem_omega n, u.property⟩⟩
             ⟨v.val, mem_finSeqs.mpr ⟨zfNat n, zfNat_mem_omega n, v.property⟩⟩) := by
        refine ⟨fun u => ?_⟩
        have hAcc := ih n (Nat.lt_succ_self n)
          ⟨u.val, mem_finSeqs.mpr ⟨zfNat n, zfNat_mem_omega n, u.property⟩⟩ u.property
        have hPull : ∀ t : { s : ZFSet.{u} // s ∈ finSeqs A }, Acc Lt t →
            ∀ v : { u : ZFSet.{u} // ZFSet.IsFunc (zfNat.{u} n) A u }, v.val = t.val →
              Acc (fun u v : { u : ZFSet.{u} // ZFSet.IsFunc (zfNat.{u} n) A u } =>
                Lt ⟨u.val, mem_finSeqs.mpr ⟨zfNat n, zfNat_mem_omega n, u.property⟩⟩
                   ⟨v.val, mem_finSeqs.mpr ⟨zfNat n, zfNat_mem_omega n, v.property⟩⟩) v := by
          intro t ht; induction ht with
          | intro t _ iht =>
            intro v hvt
            refine Acc.intro v fun w hw => iht ⟨w.val, mem_finSeqs.mpr
              ⟨zfNat n, zfNat_mem_omega n, w.property⟩⟩ (by
                change LexFinSeqLt ZFSet.omega A R w.val t.val
                rw [← hvt]; exact hw) w rfl
        exact hPull _ hAcc u rfl
      have hWFprod := WellFounded.prod_lex hR.2.2.2.2 hSubWF
      have hStep : ∀ (p : { a : ZFSet.{u} // a ∈ A } ×
            { u : ZFSet.{u} // ZFSet.IsFunc (zfNat.{u} n) A u }),
          ∀ s : { s : ZFSet.{u} // s ∈ finSeqs A },
            ∀ hsF : ZFSet.IsFunc (zfNat.{u} (n + 1)) A s.val,
            apply s.val (zfNat.{u} 0) = p.1.val → shiftDown s.val = p.2.val → Acc Lt s := by
        intro p
        refine WellFounded.induction
          (C := fun p : { a : ZFSet.{u} // a ∈ A } ×
            { u : ZFSet.{u} // ZFSet.IsFunc (zfNat.{u} n) A u } =>
            ∀ s : { s : ZFSet.{u} // s ∈ finSeqs A },
              ZFSet.IsFunc (zfNat.{u} (n + 1)) A s.val →
              apply s.val (zfNat.{u} 0) = p.1.val → shiftDown s.val = p.2.val → Acc Lt s)
          hWFprod p fun p ihp s hsF h0 hsh => ?_
        refine Acc.intro s fun t ht => ?_
        obtain ⟨n₁, hn₁, n₂, _, hF1, hF2, hlt | ⟨rfl, k, hk, heq, v₁, hv₁A, v₂, hv₂A,
          h1, h2, hv12⟩⟩ := ht
        · have hn2 : n₂ = zfNat.{u} (n + 1) :=
            (dom_eq_of_isFunc hF2).symm.trans (dom_eq_of_isFunc hsF)
          subst hn2
          obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn₁
          exact ih m ((zfNat_mem_zfNat_iff m (n + 1)).mp hlt) t hF1
        · have hn1 : n₁ = zfNat.{u} (n + 1) :=
            (dom_eq_of_isFunc hF2).symm.trans (dom_eq_of_isFunc hsF)
          subst hn1
          obtain ⟨r, rfl⟩ := mem_omega_iff.mp
            (isOrdinal_omega.isTransitive.mem_trans hk (zfNat_mem_omega (n + 1)))
          have h0in : zfNat.{u} 0 ∈ zfNat.{u} (n + 1) :=
            (zfNat_mem_zfNat_iff 0 (n + 1)).mpr (Nat.zero_lt_succ n)
          have ht0A : apply t.val (zfNat.{u} 0) ∈ A := apply_mem_codomain hF1 h0in
          cases r with
          | zero =>
            have ht0eq : apply t.val (zfNat.{u} 0) = v₁ :=
              apply_eq_of_mem (isFunction_of_isFunc hF1) h1
            have hs0eq : apply s.val (zfNat.{u} 0) = v₂ :=
              apply_eq_of_mem (isFunction_of_isFunc hsF) h2
            exact ihp (⟨apply t.val (zfNat 0), ht0A⟩, ⟨shiftDown t.val, hShiftF t.val hF1⟩)
              (Prod.Lex.left _ _ (by
                change ZFSet.pair (apply t.val (zfNat 0)) p.1.val ∈ R
                rw [ht0eq, ← h0, hs0eq]; exact hv12))
              t hF1 rfl rfl
          | succ r =>
            have h0lt : zfNat.{u} 0 ∈ zfNat.{u} (r + 1) :=
              (zfNat_mem_zfNat_iff 0 (r + 1)).mpr (Nat.zero_lt_succ r)
            have ht0s : apply t.val (zfNat.{u} 0) = apply s.val (zfNat.{u} 0) := by
              have hpairT : ZFSet.pair (zfNat.{u} 0) (apply t.val (zfNat.{u} 0)) ∈ t.val :=
                pair_apply_mem (isFunction_of_isFunc hF1) ((dom_eq_of_isFunc hF1).symm ▸ h0in)
              exact (apply_eq_of_mem (isFunction_of_isFunc hsF) (heq _ h0lt _ ht0A hpairT)).symm
            have hSubLt : LexFinSeqLt ZFSet.omega A R (shiftDown t.val) (shiftDown s.val) := by
              have hrn : zfNat.{u} r ∈ zfNat.{u} n :=
                (zfNat_mem_zfNat_iff r n).mpr
                  (Nat.lt_of_succ_lt_succ ((zfNat_mem_zfNat_iff (r + 1) (n + 1)).mp hk))
              refine ⟨zfNat n, zfNat_mem_omega n, zfNat n, zfNat_mem_omega n,
                hShiftF t.val hF1, hShiftF s.val hsF,
                Or.inr ⟨rfl, zfNat r, hrn, fun j hj v hv hjt => ?_, v₁, hv₁A, v₂, hv₂A, ?_, ?_,
                  hv12⟩⟩
              · obtain ⟨_, j', hj', v', hv', h1', hp⟩ := ZFSet.mem_sep.mp hjt
                obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
                obtain ⟨q, rfl⟩ := mem_omega_iff.mp
                  (isOrdinal_omega.isTransitive.mem_trans hj (zfNat_mem_omega r))
                have hqlt : zfNat.{u} (q + 1) ∈ zfNat.{u} (r + 1) :=
                  (zfNat_mem_zfNat_iff (q + 1) (r + 1)).mpr
                    (Nat.succ_lt_succ ((zfNat_mem_zfNat_iff q r).mp hj))
                exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hj', hv'⟩, zfNat q, hj',
                  v, hv', heq _ hqlt v hv' h1', rfl⟩
              · exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hrn, hv₁A⟩, zfNat r, hrn,
                  v₁, hv₁A, h1, rfl⟩
              · exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hrn, hv₂A⟩, zfNat r, hrn,
                  v₂, hv₂A, h2, rfl⟩
            have hValEq : (⟨apply t.val (zfNat 0), ht0A⟩ : { a : ZFSet.{u} // a ∈ A }) = p.1 :=
              Subtype.ext (ht0s.trans h0)
            have hLex : Prod.Lex
                (fun x y : { a : ZFSet.{u} // a ∈ A } => ZFSet.pair x.val y.val ∈ R)
                (fun u v : { u : ZFSet.{u} // ZFSet.IsFunc (zfNat.{u} n) A u } =>
                  Lt ⟨u.val, mem_finSeqs.mpr ⟨zfNat n, zfNat_mem_omega n, u.property⟩⟩
                     ⟨v.val, mem_finSeqs.mpr ⟨zfNat n, zfNat_mem_omega n, v.property⟩⟩)
                (⟨apply t.val (zfNat 0), ht0A⟩, ⟨shiftDown t.val, hShiftF t.val hF1⟩) p := by
              rw [hValEq]
              exact Prod.Lex.right _ (by
                change LexFinSeqLt ZFSet.omega A R (shiftDown t.val) p.2.val
                rw [← hsh]; exact hSubLt)
            exact ihp _ hLex t hF1 rfl rfl
      intro s hsF
      have h0in : zfNat.{u} 0 ∈ zfNat.{u} (n + 1) :=
        (zfNat_mem_zfNat_iff 0 (n + 1)).mpr (Nat.zero_lt_succ n)
      exact hStep (⟨apply s.val (zfNat 0), apply_mem_codomain hsF h0in⟩,
        ⟨shiftDown s.val, hShiftF s.val hsF⟩) s hsF rfl rfl
  refine ⟨fun s => ?_⟩
  obtain ⟨n, hnw, hsF⟩ := mem_finSeqs.mp s.property
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hnw
  exact hLen m s hsF

/-- `Δ₀` combined order on `(φ, s) ∈ C × F`: compare `φ` via `O`, then `s` via `LexFinSeqLt`. -/
def CodePairLt (w A O R φ₁ s₁ φ₂ s₂ : ZFSet.{u}) : Prop :=
  ZFSet.pair φ₁ φ₂ ∈ O ∨ (φ₁ = φ₂ ∧ LexFinSeqLt w A R s₁ s₂)

/-- `Δ₀` predicate: `(φ, s)` is the `(O, LexFinSeqLt)`-least pair in `C × F` defining `y`
over `A`. -/
def IsLeastDef (w A F C S O R y φ s : ZFSet.{u}) : Prop :=
  φ ∈ C ∧ s ∈ F ∧ DefinesIn w A F S y φ s ∧
  ∀ φ' ∈ C, ∀ s' ∈ F, DefinesIn w A F S y φ' s' → ¬ CodePairLt w A O R φ' s' φ s

/-- Canonical well-order on `defPowerset A` end-extending `R` on `A`. -/
def defPowersetOrder (A R : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun y₁ y₂ =>
      (y₁ ∈ A ∧ y₂ ∈ A ∧ ZFSet.pair y₁ y₂ ∈ R) ∨
      (y₁ ∈ A ∧ y₂ ∉ A) ∨
      (y₁ ∉ A ∧ y₂ ∉ A ∧
        ∃ φ₁ ∈ codedFormulas.{u}, ∃ s₁ ∈ finSeqs A,
        ∃ φ₂ ∈ codedFormulas.{u}, ∃ s₂ ∈ finSeqs A,
          IsLeastDef ZFSet.omega A (finSeqs A) codedFormulas (satRel A) formOrder R y₁ φ₁ s₁ ∧
          IsLeastDef ZFSet.omega A (finSeqs A) codedFormulas (satRel A) formOrder R y₂ φ₂ s₂ ∧
          CodePairLt ZFSet.omega A formOrder R φ₁ s₁ φ₂ s₂))
    (defPowerset A) (defPowerset A)

/-- `Δ₀` characterization of `R' = defPowersetOrder A R`. -/
def IsDefPowersetOrder (w A F C S O R D R' : ZFSet.{u}) : Prop :=
  (∀ p ∈ R', ∃ y₁ ∈ D, ∃ y₂ ∈ D, p = ZFSet.pair y₁ y₂) ∧
  ∀ y₁ ∈ D, ∀ y₂ ∈ D, ZFSet.pair y₁ y₂ ∈ R' ↔
    (y₁ ∈ A ∧ y₂ ∈ A ∧ ZFSet.pair y₁ y₂ ∈ R) ∨
    (y₁ ∈ A ∧ y₂ ∉ A) ∨
    (y₁ ∉ A ∧ y₂ ∉ A ∧
      ∃ φ₁ ∈ C, ∃ s₁ ∈ F, ∃ φ₂ ∈ C, ∃ s₂ ∈ F,
        IsLeastDef w A F C S O R y₁ φ₁ s₁ ∧
        IsLeastDef w A F C S O R y₂ φ₂ s₂ ∧
        CodePairLt w A O R φ₁ s₁ φ₂ s₂)

theorem isDefPowersetOrder_iff {A R R' : ZFSet.{u}} :
    IsDefPowersetOrder ZFSet.omega A (finSeqs A) codedFormulas (satRel A) formOrder R
      (defPowerset A) R' ↔ R' = defPowersetOrder A R := by
  constructor
  · rintro ⟨hSub, hRel⟩
    ext p; constructor
    · intro hp
      obtain ⟨y₁, hy₁, y₂, hy₂, rfl⟩ := hSub p hp
      exact ZFSet.mem_pairSep.mpr ⟨y₁, hy₁, y₂, hy₂, rfl, (hRel y₁ hy₁ y₂ hy₂).mp hp⟩
    · intro hp
      obtain ⟨y₁, hy₁, y₂, hy₂, rfl, hcond⟩ := ZFSet.mem_pairSep.mp hp
      exact (hRel y₁ hy₁ y₂ hy₂).mpr hcond
  · rintro rfl
    refine ⟨fun p hp => ?_, fun y₁ hy₁ y₂ hy₂ => ?_⟩
    · obtain ⟨y₁, hy₁, y₂, hy₂, rfl, _⟩ := ZFSet.mem_pairSep.mp hp
      exact ⟨y₁, hy₁, y₂, hy₂, rfl⟩
    · rw [defPowersetOrder, ZFSet.mem_pairSep]
      constructor
      · rintro ⟨a, _, b, _, hp, hcond⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact hcond
      · intro hcond; exact ⟨y₁, hy₁, y₂, hy₂, rfl, hcond⟩

/-- Every `y ∈ defPowerset A` has a unique `(formOrder, LexFinSeqLt)`-least defining pair `(φ, s)`
when `R` is a strict well-order on `A`. -/
theorem exists_unique_isLeastDef {A R y : ZFSet.{u}} (hR : IsStrictWellOrder A R)
    (hy : y ∈ defPowerset A) :
    ∃ φ ∈ codedFormulas.{u}, ∃ s ∈ finSeqs A,
      IsLeastDef ZFSet.omega A (finSeqs A) codedFormulas (satRel A) formOrder R y φ s := by
  let P := ZFFormula × { s : ZFSet.{u} // s ∈ finSeqs A }
  let PLt : P → P → Prop := Prod.Lex formLt (fun s₁ s₂ => LexFinSeqLt ZFSet.omega A R s₁.val s₂.val)
  have hWF : WellFounded PLt := WellFounded.prod_lex wellFounded_formLt (wellFounded_lexFinSeqLt hR)
  let S : Set P :=
    { p | DefinesIn ZFSet.omega A (finSeqs A) (satRel A) y (codeFormula p.1) p.2.val }
  obtain ⟨hyA, φ₀, s₀, hs₀, hspec₀⟩ := mem_defPowerset.mp hy
  have hSne : S.Nonempty := ⟨(φ₀, ⟨s₀, hs₀⟩), (definesIn_iff hs₀).mpr ⟨hyA, hspec₀⟩⟩
  let m := WellFounded.min hWF S hSne
  have hmS : m ∈ S := WellFounded.min_mem hWF S hSne
  refine ⟨codeFormula m.1, codeFormula_mem_codedFormulas m.1, m.2.val, m.2.property,
    codeFormula_mem_codedFormulas m.1, m.2.property, hmS, fun c' hc' s' hs' hdef' hlt => ?_⟩
  obtain ⟨φ', rfl⟩ := mem_codedFormulas.mp hc'
  have hPLt : PLt (φ', ⟨s', hs'⟩) m := by
    rcases hlt with hO | ⟨heq, hLex⟩
    · exact Prod.Lex.left _ _ (pair_mem_formOrder.mp hO)
    · have hφeq : φ' = m.1 := codeFormula_injective heq
      rw [hφeq]; exact Prod.Lex.right _ hLex
  exact WellFounded.not_lt_min hWF S (show (φ', ⟨s', hs'⟩) ∈ S from hdef') hPLt

/-- If `R` is a strict total well-order on `A`, then `defPowersetOrder A R` is a strict total
well-order on `defPowerset A` that end-extends `R`. -/
theorem isStrictWellOrder_defPowersetOrder {A R : ZFSet.{u}} (hR : IsStrictWellOrder A R) :
    IsStrictWellOrder (defPowerset A) (defPowersetOrder A R) := by
  have hCodeIrrefl : ∀ φ ∈ codedFormulas.{u}, ∀ s ∈ finSeqs A,
      ¬ CodePairLt ZFSet.omega A formOrder R φ s φ s := by
    intro c hc s _ h
    obtain ⟨φ, rfl⟩ := mem_codedFormulas.mp hc
    rcases h with hO | ⟨_, hLex⟩
    · exact formLt_irrefl φ (pair_mem_formOrder.mp hO)
    · exact lexFinSeqLt_irrefl hR hLex
  have hCodeTrans : ∀ φ₁ ∈ codedFormulas.{u}, ∀ s₁ ∈ finSeqs A,
      ∀ φ₂ ∈ codedFormulas.{u}, ∀ s₂ ∈ finSeqs A,
      ∀ φ₃ ∈ codedFormulas.{u}, ∀ s₃ ∈ finSeqs A,
      CodePairLt ZFSet.omega A formOrder R φ₁ s₁ φ₂ s₂ →
      CodePairLt ZFSet.omega A formOrder R φ₂ s₂ φ₃ s₃ →
      CodePairLt ZFSet.omega A formOrder R φ₁ s₁ φ₃ s₃ := by
    intro c₁ hc₁ s₁ _ c₂ hc₂ s₂ _ c₃ hc₃ s₃ _ h12 h23
    obtain ⟨φ₁, rfl⟩ := mem_codedFormulas.mp hc₁
    obtain ⟨φ₂, rfl⟩ := mem_codedFormulas.mp hc₂
    obtain ⟨φ₃, rfl⟩ := mem_codedFormulas.mp hc₃
    rcases h12 with hO1 | ⟨heq1, hL1⟩ <;> rcases h23 with hO2 | ⟨heq2, hL2⟩
    · exact Or.inl (pair_mem_formOrder.mpr
        (formLt_trans (pair_mem_formOrder.mp hO1) (pair_mem_formOrder.mp hO2)))
    · rw [← heq2]; exact Or.inl hO1
    · rw [heq1]; exact Or.inl hO2
    · exact Or.inr ⟨heq1.trans heq2, lexFinSeqLt_trans hR hL1 hL2⟩
  have hCodeTrich : ∀ φ₁ ∈ codedFormulas.{u}, ∀ s₁ ∈ finSeqs A,
      ∀ φ₂ ∈ codedFormulas.{u}, ∀ s₂ ∈ finSeqs A,
      CodePairLt ZFSet.omega A formOrder R φ₁ s₁ φ₂ s₂ ∨
      (φ₁ = φ₂ ∧ s₁ = s₂) ∨
      CodePairLt ZFSet.omega A formOrder R φ₂ s₂ φ₁ s₁ := by
    intro c₁ hc₁ s₁ hs₁ c₂ hc₂ s₂ hs₂
    obtain ⟨φ₁, rfl⟩ := mem_codedFormulas.mp hc₁
    obtain ⟨φ₂, rfl⟩ := mem_codedFormulas.mp hc₂
    rcases formLt_trichotomous φ₁ φ₂ with hlt | rfl | hgt
    · exact Or.inl (Or.inl (pair_mem_formOrder.mpr hlt))
    · rcases lexFinSeqLt_trichotomous hR hs₁ hs₂ with hl | rfl | hg
      · exact Or.inl (Or.inr ⟨rfl, hl⟩)
      · exact Or.inr (Or.inl ⟨rfl, rfl⟩)
      · exact Or.inr (Or.inr (Or.inr ⟨rfl, hg⟩))
    · exact Or.inr (Or.inr (Or.inl (pair_mem_formOrder.mpr hgt)))
  have hLeastUniq : ∀ {y φ₁ s₁ φ₂ s₂},
      IsLeastDef ZFSet.omega A (finSeqs A) codedFormulas (satRel A) formOrder R y φ₁ s₁ →
      IsLeastDef ZFSet.omega A (finSeqs A) codedFormulas (satRel A) formOrder R y φ₂ s₂ →
      φ₁ = φ₂ ∧ s₁ = s₂ := by
    intro y φ₁ s₁ φ₂ s₂ h1 h2
    rcases hCodeTrich φ₁ h1.1 s₁ h1.2.1 φ₂ h2.1 s₂ h2.2.1 with hlt | heq | hgt
    · exact (h2.2.2.2 φ₁ h1.1 s₁ h1.2.1 h1.2.2.1 hlt).elim
    · exact heq
    · exact (h1.2.2.2 φ₂ h2.1 s₂ h2.2.1 h2.2.2.1 hgt).elim
  have hPairMem : ∀ {y₁ y₂}, y₁ ∈ defPowerset A → y₂ ∈ defPowerset A →
      (ZFSet.pair y₁ y₂ ∈ defPowersetOrder A R ↔
        (y₁ ∈ A ∧ y₂ ∈ A ∧ ZFSet.pair y₁ y₂ ∈ R) ∨
        (y₁ ∈ A ∧ y₂ ∉ A) ∨
        (y₁ ∉ A ∧ y₂ ∉ A ∧
          ∃ φ₁ ∈ codedFormulas.{u}, ∃ s₁ ∈ finSeqs A,
          ∃ φ₂ ∈ codedFormulas.{u}, ∃ s₂ ∈ finSeqs A,
            IsLeastDef ZFSet.omega A (finSeqs A) codedFormulas (satRel A) formOrder R y₁ φ₁ s₁ ∧
            IsLeastDef ZFSet.omega A (finSeqs A) codedFormulas (satRel A) formOrder R y₂ φ₂ s₂ ∧
            CodePairLt ZFSet.omega A formOrder R φ₁ s₁ φ₂ s₂)) :=
    fun hy₁ hy₂ => (isDefPowersetOrder_iff.mpr rfl).2 _ hy₁ _ hy₂
  refine ⟨fun p hp => ?_, fun x hx hxx => ?_, fun x hx y hy z hz hxy hyz => ?_,
    fun x hx y hy => ?_, ?_⟩
  · obtain ⟨y₁, hy₁, y₂, hy₂, rfl, _⟩ := ZFSet.mem_pairSep.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨hy₁, hy₂⟩
  · rcases (hPairMem hx hx).mp hxx with ⟨hxA, _, hRxx⟩ | ⟨hxA, hnxA⟩ |
      ⟨_, _, φ₁, hφ₁, s₁, hs₁, φ₂, _, s₂, _, hL1, hL2, hlt⟩
    · exact hR.2.1 x hxA hRxx
    · exact hnxA hxA
    · obtain ⟨rfl, rfl⟩ := hLeastUniq hL1 hL2
      exact hCodeIrrefl φ₁ hφ₁ s₁ hs₁ hlt
  · rw [hPairMem hx hz]
    rcases (hPairMem hx hy).mp hxy with ⟨hxA, hyA, hRxy⟩ | ⟨hxA, hnyA⟩ |
      ⟨hnxA, hnyA, φ₁, hφ₁, s₁, hs₁, φ₂, hφ₂, s₂, hs₂, hL1, hL2, hlt1⟩
    · rcases (hPairMem hy hz).mp hyz with ⟨_, hzA, hRyz⟩ | ⟨_, hnzA⟩ | ⟨hnyA', _⟩
      · exact Or.inl ⟨hxA, hzA, hR.2.2.1 x hxA y hyA z hzA hRxy hRyz⟩
      · exact Or.inr (Or.inl ⟨hxA, hnzA⟩)
      · exact (hnyA' hyA).elim
    · rcases (hPairMem hy hz).mp hyz with ⟨hyA', _⟩ | ⟨hyA', _⟩ | ⟨_, hnzA, _⟩
      · exact (hnyA hyA').elim
      · exact (hnyA hyA').elim
      · exact Or.inr (Or.inl ⟨hxA, hnzA⟩)
    · rcases (hPairMem hy hz).mp hyz with ⟨hyA', _⟩ | ⟨hyA', _⟩ |
        ⟨_, hnzA, φ₂', _, s₂', _, φ₃, hφ₃, s₃, hs₃, hL2', hL3, hlt2⟩
      · exact (hnyA hyA').elim
      · exact (hnyA hyA').elim
      · obtain ⟨rfl, rfl⟩ := hLeastUniq hL2 hL2'
        exact Or.inr (Or.inr ⟨hnxA, hnzA, φ₁, hφ₁, s₁, hs₁, φ₃, hφ₃, s₃, hs₃, hL1, hL3,
          hCodeTrans φ₁ hφ₁ s₁ hs₁ φ₂ hφ₂ s₂ hs₂ φ₃ hφ₃ s₃ hs₃ hlt1 hlt2⟩)
  · by_cases hxA : x ∈ A <;> by_cases hyA : y ∈ A
    · rcases hR.2.2.2.1 x hxA y hyA with hlt | heq | hgt
      · exact Or.inl ((hPairMem hx hy).mpr (Or.inl ⟨hxA, hyA, hlt⟩))
      · exact Or.inr (Or.inl heq)
      · exact Or.inr (Or.inr ((hPairMem hy hx).mpr (Or.inl ⟨hyA, hxA, hgt⟩)))
    · exact Or.inl ((hPairMem hx hy).mpr (Or.inr (Or.inl ⟨hxA, hyA⟩)))
    · exact Or.inr (Or.inr ((hPairMem hy hx).mpr (Or.inr (Or.inl ⟨hyA, hxA⟩))))
    · obtain ⟨φ₁, hφ₁, s₁, hs₁, hL1⟩ := exists_unique_isLeastDef hR hx
      obtain ⟨φ₂, hφ₂, s₂, hs₂, hL2⟩ := exists_unique_isLeastDef hR hy
      rcases hCodeTrich φ₁ hφ₁ s₁ hs₁ φ₂ hφ₂ s₂ hs₂ with hlt | ⟨rfl, rfl⟩ | hgt
      · exact Or.inl ((hPairMem hx hy).mpr (Or.inr (Or.inr ⟨hxA, hyA, φ₁, hφ₁, s₁, hs₁,
          φ₂, hφ₂, s₂, hs₂, hL1, hL2, hlt⟩)))
      · right; left
        exact ZFSet.ext fun z =>
          ⟨fun hz => (hL2.2.2.1.2 z (hL1.2.2.1.1 hz)).mpr ((hL1.2.2.1.2 z (hL1.2.2.1.1 hz)).mp hz),
           fun hz => (hL1.2.2.1.2 z (hL2.2.2.1.1 hz)).mpr ((hL2.2.2.1.2 z (hL2.2.2.1.1 hz)).mp hz)⟩
      · exact Or.inr (Or.inr ((hPairMem hy hx).mpr (Or.inr (Or.inr ⟨hyA, hxA, φ₂, hφ₂, s₂, hs₂,
          φ₁, hφ₁, s₁, hs₁, hL2, hL1, hgt⟩))))
  · -- Well-foundedness: first all elements of `A` are accessible (from `hR.2.2.2.2`),
    -- then all elements of `defPowerset A \ A` are accessible via `Prod.Lex formLt lexFinSeqLt`.
    let LtD := fun x y : { z : ZFSet.{u} // z ∈ defPowerset A } =>
      ZFSet.pair x.val y.val ∈ defPowersetOrder A R
    have hAccA : ∀ a : { z : ZFSet.{u} // z ∈ A },
        ∀ x : { z : ZFSet.{u} // z ∈ defPowerset A }, x.val = a.val → Acc LtD x := by
      intro a
      refine WellFounded.induction
        (C := fun a : { z : ZFSet.{u} // z ∈ A } =>
          ∀ x : { z : ZFSet.{u} // z ∈ defPowerset A }, x.val = a.val → Acc LtD x)
        hR.2.2.2.2 a fun a iha x hxa => ?_
      refine Acc.intro x fun y hyx => ?_
      have hyx' := (hPairMem y.property x.property).mp hyx
      rw [hxa] at hyx'
      rcases hyx' with ⟨hyA, _, hRya⟩ | ⟨_, hna⟩ | ⟨_, hna, _⟩
      · exact iha ⟨y.val, hyA⟩ hRya y rfl
      · exact (hna a.property).elim
      · exact (hna a.property).elim
    let P := ZFFormula × { s : ZFSet.{u} // s ∈ finSeqs A }
    let PLt : P → P → Prop := Prod.Lex formLt
      (fun s₁ s₂ => LexFinSeqLt ZFSet.omega A R s₁.val s₂.val)
    have hWFP : WellFounded PLt :=
      WellFounded.prod_lex wellFounded_formLt (wellFounded_lexFinSeqLt hR)
    have hAccNew : ∀ p : P, ∀ x : { z : ZFSet.{u} // z ∈ defPowerset A },
        x.val ∉ A →
        IsLeastDef ZFSet.omega A (finSeqs A) codedFormulas (satRel A) formOrder R x.val
          (codeFormula p.1) p.2.val →
        Acc LtD x := by
      intro p
      refine WellFounded.induction
        (C := fun p : P => ∀ x : { z : ZFSet.{u} // z ∈ defPowerset A },
          x.val ∉ A →
          IsLeastDef ZFSet.omega A (finSeqs A) codedFormulas (satRel A) formOrder R x.val
            (codeFormula p.1) p.2.val →
          Acc LtD x)
        hWFP p fun p ihp x hnxA hLx => ?_
      refine Acc.intro x fun y hyx => ?_
      rcases (hPairMem y.property x.property).mp hyx with ⟨_, hxA, _⟩ | ⟨hyA, _⟩ |
        ⟨hnyA, _, φ₁, hφ₁, s₁, hs₁, φ₂, _, s₂, _, hLy, hLx', hlt⟩
      · exact (hnxA hxA).elim
      · exact hAccA ⟨y.val, hyA⟩ y rfl
      · obtain ⟨rfl, rfl⟩ := hLeastUniq hLx hLx'
        obtain ⟨ψ, rfl⟩ := mem_codedFormulas.mp hφ₁
        have hPLt : PLt (ψ, ⟨s₁, hs₁⟩) p := by
          rcases hlt with hO | ⟨heq, hLex⟩
          · exact Prod.Lex.left _ _ (pair_mem_formOrder.mp hO)
          · have hψ : ψ = p.1 := codeFormula_injective heq
            rw [hψ]; exact Prod.Lex.right _ hLex
        exact ihp (ψ, ⟨s₁, hs₁⟩) hPLt y hnyA hLy
    refine ⟨fun x => ?_⟩
    by_cases hxA : x.val ∈ A
    · exact hAccA ⟨x.val, hxA⟩ x rfl
    · obtain ⟨c, hc, s, hs, hLx⟩ := exists_unique_isLeastDef hR x.property
      obtain ⟨φ, rfl⟩ := mem_codedFormulas.mp hc
      exact hAccNew (φ, ⟨s, hs⟩) x hxA hLx

/-! ### Gödel's Constructible Hierarchy `lStage`, `lOrder`, and `constructibleClass` -/

theorem toZFSet_rank_self (α : Ordinal.{u}) : α.toZFSet.rank = α := by
  have h1 : α.toZFSet.rank.toZFSet = α.toZFSet := (ZFSet.isOrdinal_toZFSet α).toZFSet_rank_eq
  rcases lt_trichotomy α.toZFSet.rank α with hlt | heq | hgt
  · exact (ZFSet.mem_irrefl _ (h1 ▸ Ordinal.toZFSet_mem_toZFSet_iff.mpr hlt)).elim
  · exact heq
  · exact (ZFSet.mem_irrefl _ (by
      have hm := Ordinal.toZFSet_mem_toZFSet_iff.mpr hgt; rwa [h1] at hm)).elim

/-- Simultaneous transfinite recursion defining `(lStage α, lOrder α)` for all ordinals `α`. -/
def lPair (α : Ordinal.{u}) : ZFSet.{u} × ZFSet.{u} :=
  open Classical in
  if α = 0 then (∅, ∅)
  else if hS : ∃ β : Ordinal.{u}, α = Order.succ β then
    let p := lPair hS.choose
    (defPowerset p.1, defPowersetOrder p.1 p.2)
  else
    (ZFSet.sUnion (ZFSet.range fun x : α.toZFSet => (lPair x.val.rank).1),
     ZFSet.sUnion (ZFSet.range fun x : α.toZFSet => (lPair x.val.rank).2))
termination_by α
decreasing_by
  · calc hS.choose < Order.succ hS.choose := Order.lt_succ _
      _ = α := hS.choose_spec.symm
  · calc x.val.rank < α.toZFSet.rank := ZFSet.rank_lt_of_mem x.property
      _ = α := toZFSet_rank_self α
  · calc x.val.rank < α.toZFSet.rank := ZFSet.rank_lt_of_mem x.property
      _ = α := toZFSet_rank_self α

/-- The `α`-th stage `L_α` of Gödel's constructible hierarchy. -/
def lStage (α : Ordinal.{u}) : ZFSet.{u} := (lPair α).1

/-- The canonical well-ordering `<_L` restricted to `L_α`. -/
def lOrder (α : Ordinal.{u}) : ZFSet.{u} := (lPair α).2

/-- Gödel's constructible universe `L = ⋃_α L_α` as a subclass of `ZFSet.{u}`. -/
def constructibleClass : Set ZFSet.{u} := { x : ZFSet.{u} | ∃ α : Ordinal.{u}, x ∈ lStage α }

theorem lStage_zero : lStage.{u} 0 = ∅ := by
  unfold lStage; rw [lPair]; simp only [↓reduceIte]

theorem lOrder_zero : lOrder.{u} 0 = ∅ := by
  unfold lOrder; rw [lPair]; simp only [↓reduceIte]

theorem lPair_succ (α : Ordinal.{u}) :
    lPair (Order.succ α) = (defPowerset (lStage α), defPowersetOrder (lStage α) (lOrder α)) := by
  rw [lPair]
  have hne : Order.succ α ≠ 0 := ne_of_gt (Order.bot_lt_succ α)
  have hex : ∃ β : Ordinal.{u}, Order.succ α = Order.succ β := ⟨α, rfl⟩
  simp only [hne, ↓reduceDIte, hex]
  have hEq : hex.choose = α := Order.succ_injective hex.choose_spec.symm
  rw [hEq]; rfl

theorem lStage_succ (α : Ordinal.{u}) : lStage (Order.succ α) = defPowerset (lStage α) :=
  congrArg Prod.fst (lPair_succ α)

theorem lOrder_succ (α : Ordinal.{u}) :
    lOrder (Order.succ α) = defPowersetOrder (lStage α) (lOrder α) :=
  congrArg Prod.snd (lPair_succ α)

theorem lStage_limit {lam : Ordinal.{u}} (h0 : lam ≠ 0) (hns : ∀ β, lam ≠ Order.succ β) :
    lStage lam = ZFSet.sUnion (ZFSet.range fun x : lam.toZFSet => lStage x.val.rank) := by
  unfold lStage; rw [lPair]
  have hnotS : ¬ ∃ β : Ordinal.{u}, lam = Order.succ β := fun ⟨β, h⟩ => hns β h
  simp only [h0, hnotS, ↓reduceIte, ↓reduceDIte]

theorem lOrder_limit {lam : Ordinal.{u}} (h0 : lam ≠ 0) (hns : ∀ β, lam ≠ Order.succ β) :
    lOrder lam = ZFSet.sUnion (ZFSet.range fun x : lam.toZFSet => lOrder x.val.rank) := by
  unfold lOrder; rw [lPair]
  have hnotS : ¬ ∃ β : Ordinal.{u}, lam = Order.succ β := fun ⟨β, h⟩ => hns β h
  simp only [h0, hnotS, ↓reduceIte, ↓reduceDIte]

theorem mem_lStage_limit {lam : Ordinal.{u}} (h0 : lam ≠ 0) (hns : ∀ β, lam ≠ Order.succ β)
    {x : ZFSet.{u}} : x ∈ lStage lam ↔ ∃ β < lam, x ∈ lStage β := by
  rw [lStage_limit h0 hns, ZFSet.mem_sUnion]
  constructor
  · rintro ⟨s, hs, hxs⟩
    obtain ⟨⟨y, hy⟩, rfl⟩ := ZFSet.mem_range.mp hs
    exact ⟨y.rank, (toZFSet_rank_self lam) ▸ ZFSet.rank_lt_of_mem hy, hxs⟩
  · rintro ⟨β, hβ, hx⟩
    have hmem : β.toZFSet ∈ lam.toZFSet := Ordinal.toZFSet_mem_toZFSet_iff.mpr hβ
    refine ⟨lStage β.toZFSet.rank, ZFSet.mem_range.mpr ⟨⟨β.toZFSet, hmem⟩, rfl⟩, ?_⟩
    rwa [toZFSet_rank_self]

theorem mem_lOrder_limit {lam : Ordinal.{u}} (h0 : lam ≠ 0) (hns : ∀ β, lam ≠ Order.succ β)
    {p : ZFSet.{u}} : p ∈ lOrder lam ↔ ∃ β < lam, p ∈ lOrder β := by
  rw [lOrder_limit h0 hns, ZFSet.mem_sUnion]
  constructor
  · rintro ⟨s, hs, hps⟩
    obtain ⟨⟨y, hy⟩, rfl⟩ := ZFSet.mem_range.mp hs
    exact ⟨y.rank, (toZFSet_rank_self lam) ▸ ZFSet.rank_lt_of_mem hy, hps⟩
  · rintro ⟨β, hβ, hp⟩
    have hmem : β.toZFSet ∈ lam.toZFSet := Ordinal.toZFSet_mem_toZFSet_iff.mpr hβ
    refine ⟨lOrder β.toZFSet.rank, ZFSet.mem_range.mpr ⟨⟨β.toZFSet, hmem⟩, rfl⟩, ?_⟩
    rwa [toZFSet_rank_self]

/-- Helper: constructing a finite sequence of length `k` from a list of elements of `A`. -/
theorem exists_finSeq_of_list {A : ZFSet.{u}} (l : List ZFSet.{u}) (hl : ∀ x ∈ l, x ∈ A) :
    ∃ s ∈ finSeqs A, ∀ i : ℕ, envOfFinSeq s i = l.getD i ∅ := by
  induction l with
  | nil =>
    refine ⟨∅, mem_finSeqs.mpr ⟨zfNat 0, zfNat_mem_omega 0,
      ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ h => (ZFSet.notMem_empty _ h).elim⟩⟩,
      fun i => ?_⟩
    unfold envOfFinSeq
    have hdom0 : dom (∅ : ZFSet.{u}) = ∅ := by
      ext z; simp only [mem_dom, ZFSet.notMem_empty, exists_const]
    rw [hdom0]; simp only [ZFSet.notMem_empty, ↓reduceIte, List.getD_eq_getElem?_getD,
        List.length_nil, not_lt_zero, not_false_eq_true, getElem?_neg, Option.getD_none]
  | cons a t ih =>
    obtain ⟨s, hs, hspec⟩ := ih (fun x hx => hl x (List.mem_cons_of_mem a hx))
    have haA : a ∈ A := hl a (List.mem_cons_self ..)
    obtain ⟨n, hn, hsF⟩ := mem_finSeqs.mp hs
    refine ⟨consFinSeq a s, consFinSeq_mem_finSeqs haA hs, fun i => ?_⟩
    rw [envOfFinSeq_consFinSeq haA hn hsF]
    cases i with
    | zero => rfl
    | succ i => simp only [envCons_succ, hspec i, List.getD_eq_getElem?_getD,
        List.getElem?_cons_succ]

/-- Convenience helper: if a subset `y ⊆ A` is defined by a `ZFFormula` `φ` with finitely many
parameters `l` in `A`, then `y ∈ defPowerset A`. -/
theorem mem_defPowerset_of_list {A y : ZFSet.{u}} (hyA : y ⊆ A) (φ : ZFFormula)
    (l : List ZFSet.{u}) (hl : ∀ p ∈ l, p ∈ A)
    (hspec : ∀ x ∈ A, x ∈ y ↔ Realize { z : ZFSet.{u} | z ∈ A } φ (envCons x (envOfList l))) :
    y ∈ defPowerset A := by
  obtain ⟨s, hs, hsEq⟩ := exists_finSeq_of_list l hl
  have hfunEq : envOfFinSeq s = envOfList l := funext hsEq
  rw [mem_defPowerset]
  exact ⟨hyA, φ, s, hs, fun x hx => by rw [hfunEq]; exact hspec x hx⟩

/-- Every element `a` of a transitive set `A` belongs to `defPowerset A` (defined by `v₀ ∈ v₁`). -/
theorem subset_defPowerset_of_transitive {A : ZFSet.{u}} (hA : ZFSet.IsTransitive A) :
    A ⊆ defPowerset A := fun a ha =>
  mem_defPowerset_of_list (hA a ha) (.mem 0 1) [a] (by simpa using ha) fun x _ => Iff.rfl

/-- `A` itself always belongs to `defPowerset A` (defined by `v₀ = v₀`). -/
theorem self_mem_defPowerset (A : ZFSet.{u}) : A ∈ defPowerset A :=
  mem_defPowerset_of_list (fun _ h => h) (.eq 0 0) [] (by simp) fun _ hx => by simp [hx]

/-- `defPowerset A` is transitive whenever `A` is transitive. -/
theorem isTransitive_defPowerset {A : ZFSet.{u}} (hA : ZFSet.IsTransitive A) :
    ZFSet.IsTransitive (defPowerset A) := fun _ hy _ hxy =>
  subset_defPowerset_of_transitive hA ((mem_defPowerset.mp hy).1 hxy)

/-- Every stage `lStage α` is transitive, and `β ≤ α → lStage β ⊆ lStage α`. -/
theorem isTransitive_lStage (α : Ordinal.{u}) : ZFSet.IsTransitive (lStage α) := by
  refine WellFounded.induction (C := fun α : Ordinal.{u} => ZFSet.IsTransitive (lStage α))
    (wellFounded_lt (α := Ordinal.{u})) α fun α ih => ?_
  by_cases h0 : α = 0
  · subst h0; rw [lStage_zero]; intro _ h; exact (ZFSet.notMem_empty _ h).elim
  · by_cases hS : ∃ β, α = Order.succ β
    · obtain ⟨β, rfl⟩ := hS
      rw [lStage_succ]
      exact isTransitive_defPowerset (ih β (Order.lt_succ β))
    · intro x hx _ hyx
      have hns : ∀ β, α ≠ Order.succ β := fun β h => hS ⟨β, h⟩
      obtain ⟨β, hβ, hxβ⟩ := (mem_lStage_limit h0 hns).mp hx
      exact (mem_lStage_limit h0 hns).mpr ⟨β, hβ, ih β hβ x hxβ hyx⟩

theorem lStage_mono {β α : Ordinal.{u}} (h : β ≤ α) : lStage β ⊆ lStage α := by
  have hAcc : ∀ γ : Ordinal.{u}, ∀ δ ≤ γ, lStage δ ⊆ lStage γ := fun γ =>
    WellFounded.induction (C := fun γ : Ordinal.{u} => ∀ δ ≤ γ, lStage δ ⊆ lStage γ)
      (wellFounded_lt (α := Ordinal.{u})) γ fun γ ih δ hδγ => by
        rcases lt_or_eq_of_le hδγ with hlt | rfl
        · by_cases h0 : γ = 0
          · subst h0; exact (not_lt_bot hlt).elim
          · by_cases hS : ∃ η, γ = Order.succ η
            · obtain ⟨η, rfl⟩ := hS
              rw [lStage_succ]
              have hle : δ ≤ η := Order.lt_succ_iff.mp hlt
              exact fun x hx =>
                subset_defPowerset_of_transitive (isTransitive_lStage η)
                  (ih η (Order.lt_succ η) δ hle hx)
            · have hns : ∀ η, γ ≠ Order.succ η := fun η h => hS ⟨η, h⟩
              exact fun x hx => (mem_lStage_limit h0 hns).mpr ⟨δ, hlt, hx⟩
        · exact fun _ hx => hx
  exact hAcc α β h

theorem lStage_mem_lStage_succ (α : Ordinal.{u}) : lStage α ∈ lStage (Order.succ α) := by
  rw [lStage_succ]; exact self_mem_defPowerset (lStage α)

theorem lStage_mem_of_lt {β α : Ordinal.{u}} (h : β < α) : lStage β ∈ lStage α :=
  lStage_mono (Order.succ_le_of_lt h) (lStage_mem_lStage_succ β)

/-- `constructibleClass` is a transitive class. -/
theorem isTransitiveClass_constructibleClass : IsTransitiveClass constructibleClass.{u} := by
  rintro x y ⟨α, hx⟩ hyx
  exact ⟨α, isTransitive_lStage α x hx hyx⟩

/-- Every stage `lStage α` has von Neumann rank `α`. -/
theorem rank_lStage (α : Ordinal.{u}) : (lStage α).rank = α := by
  refine WellFounded.induction (C := fun α : Ordinal.{u} => (lStage α).rank = α)
    (wellFounded_lt (α := Ordinal.{u})) α fun α ih => ?_
  by_cases h0 : α = 0
  · subst h0; rw [lStage_zero]; simp only [ZFSet.rank_empty]
  · by_cases hS : ∃ β, α = Order.succ β
    · obtain ⟨β, rfl⟩ := hS
      apply le_antisymm
      · rw [ZFSet.rank_le_iff]
        intro y hy
        rw [lStage_succ] at hy
        have hsub : y ⊆ lStage β := (mem_defPowerset.mp hy).1
        have hle : y.rank ≤ (lStage β).rank := by
          rw [ZFSet.rank_le_iff]; intro z hz; exact ZFSet.rank_lt_of_mem (hsub hz)
        rw [ih β (Order.lt_succ β)] at hle
        exact Order.lt_succ_of_le hle
      · rw [Order.succ_le_iff]
        have h := ZFSet.rank_lt_of_mem (lStage_mem_lStage_succ β)
        rwa [ih β (Order.lt_succ β)] at h
    · have hns : ∀ β, α ≠ Order.succ β := fun β h => hS ⟨β, h⟩
      apply le_antisymm
      · rw [ZFSet.rank_le_iff]
        intro y hy
        obtain ⟨β, hβ, hyβ⟩ := (mem_lStage_limit h0 hns).mp hy
        exact lt_trans (ih β hβ ▸ ZFSet.rank_lt_of_mem hyβ) hβ
      · by_contra hlt
        have h1 : (lStage α).rank < α := lt_of_not_ge hlt
        have h2 : lStage (lStage α).rank ∈ lStage α := lStage_mem_of_lt h1
        have h3 := ZFSet.rank_lt_of_mem h2
        rw [ih _ h1] at h3
        exact lt_irrefl _ h3

/-- Every ordinal `α.toZFSet` belongs to `lStage (Order.succ α)`. -/
theorem toZFSet_mem_lStage_succ (α : Ordinal.{u}) : α.toZFSet ∈ lStage (Order.succ α) := by
  refine WellFounded.induction
    (C := fun α : Ordinal.{u} => α.toZFSet ∈ lStage (Order.succ α))
    (wellFounded_lt (α := Ordinal.{u})) α fun α ih => ?_
  rw [lStage_succ]
  have hsub : α.toZFSet ⊆ lStage α := fun x hx => by
    have hlt : x.rank < α := (toZFSet_rank_self α) ▸ ZFSet.rank_lt_of_mem hx
    have hOrd := (ZFSet.isOrdinal_toZFSet α).mem hx
    rw [← hOrd.toZFSet_rank_eq]
    exact lStage_mono (Order.succ_le_of_lt hlt) (ih x.rank hlt)
  refine mem_defPowerset_of_list hsub (ZFFormula.isOrdinal 0) [] (by simp) fun x hx => ?_
  rw [realize_isOrdinal (M := { z : ZFSet.{u} | z ∈ lStage α })
    (fun _ _ ha hb => isTransitive_lStage α _ ha hb) hx, envCons_zero]
  constructor
  · intro hmem; exact (ZFSet.isOrdinal_toZFSet α).mem hmem
  · intro hOrd
    have hlt : x.rank < α := (rank_lStage α) ▸ ZFSet.rank_lt_of_mem hx
    rw [← hOrd.toZFSet_rank_eq]
    exact Ordinal.toZFSet_mem_toZFSet_iff.mpr hlt

theorem toZFSet_mem_lStage_of_lt {β α : Ordinal.{u}} (h : β < α) : β.toZFSet ∈ lStage α :=
  lStage_mono (Order.succ_le_of_lt h) (toZFSet_mem_lStage_succ β)

/-- Every finite subset of `lStage α` belongs to `lStage (Order.succ α)`. -/
theorem empty_mem_lStage_succ (α : Ordinal.{u}) : (∅ : ZFSet.{u}) ∈ lStage (Order.succ α) := by
  rw [lStage_succ]
  exact mem_defPowerset_of_list (ZFSet.empty_subset _) (.not (.eq 0 0)) [] (by simp) fun x _ => by
    simp only [ZFSet.notMem_empty, SetLike.setOfPred_mem_eq, realize_not, realize_eq, envCons_zero,
        not_true_eq_false]

theorem upair_mem_lStage_succ {α : Ordinal.{u}} {x y : ZFSet.{u}}
    (hx : x ∈ lStage α) (hy : y ∈ lStage α) : ({x, y} : ZFSet.{u}) ∈ lStage (Order.succ α) := by
  rw [lStage_succ]
  refine mem_defPowerset_of_list (fun z hz => by
      rcases ZFSet.mem_pair.mp hz with rfl | rfl <;> assumption)
    ((ZFFormula.eq 0 1).or (ZFFormula.eq 0 2)) [x, y]
    (by intro p hp; simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
        rcases hp with rfl | rfl <;> assumption)
    fun z _ => by simp only [ZFSet.mem_insert_iff, ZFSet.mem_singleton, SetLike.setOfPred_mem_eq,
        envOfList_cons, realize_or, realize_eq, envCons_zero, envCons_succ]

theorem singleton_mem_lStage_succ {α : Ordinal.{u}} {x : ZFSet.{u}} (hx : x ∈ lStage α) :
    ({x} : ZFSet.{u}) ∈ lStage (Order.succ α) := by
  simpa only [Order.succ_eq_add_one, ZFSet.pair_eq_singleton] using upair_mem_lStage_succ hx hx

theorem pair_mem_lStage_add_two {α : Ordinal.{u}} {x y : ZFSet.{u}}
    (hx : x ∈ lStage α) (hy : y ∈ lStage α) :
    ZFSet.pair x y ∈ lStage (Order.succ (Order.succ α)) :=
  upair_mem_lStage_succ (singleton_mem_lStage_succ hx) (upair_mem_lStage_succ hx hy)

theorem sUnion_mem_lStage_succ {α : Ordinal.{u}} {x : ZFSet.{u}} (hx : x ∈ lStage α) :
    ZFSet.sUnion x ∈ lStage (Order.succ α) := by
  rw [lStage_succ]
  have hsub : ZFSet.sUnion x ⊆ lStage α := fun z hz => by
    obtain ⟨w, hwx, hzw⟩ := ZFSet.mem_sUnion.mp hz
    exact isTransitive_lStage α _ (isTransitive_lStage α _ hx hwx) hzw
  refine mem_defPowerset_of_list hsub (ZFFormula.bex 1 (.mem 1 0)) [x]
    (by simpa only [List.mem_cons, List.not_mem_nil, or_false, forall_eq] using hx) fun z _ => ?_
  rw [realize_bex_of_transitive (M := { z : ZFSet.{u} | z ∈ lStage α })
    (fun _ _ ha hb => isTransitive_lStage α _ ha hb)
    (by simpa [envOfList] using hx)]
  simp only [ZFSet.mem_sUnion, envOfList_cons, envCons_succ, envCons_zero,
      SetLike.setOfPred_mem_eq, realize_mem]

theorem union_mem_lStage_add_two {α : Ordinal.{u}} {x y : ZFSet.{u}}
    (hx : x ∈ lStage α) (hy : y ∈ lStage α) :
    x ∪ y ∈ lStage (Order.succ (Order.succ α)) := by
  rw [← ZFSet.sUnion_pair]
  exact sUnion_mem_lStage_succ (upair_mem_lStage_succ hx hy)

theorem insert_mem_lStage_succ {α : Ordinal.{u}} {x y : ZFSet.{u}}
    (hx : x ∈ lStage α) (hy : y ∈ lStage α) :
    insert x y ∈ lStage (Order.succ α) := by
  rw [lStage_succ]
  have hsub : insert x y ⊆ lStage α := fun z hz => by
    rcases ZFSet.mem_insert_iff.mp hz with rfl | hzy
    · exact hx
    · exact isTransitive_lStage α _ hy hzy
  refine mem_defPowerset_of_list hsub ((ZFFormula.eq 0 1).or (.mem 0 2)) [x, y]
    (by intro p hp; simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
        rcases hp with rfl | rfl <;> assumption)
    fun z _ => by simp only [ZFSet.mem_insert_iff, SetLike.setOfPred_mem_eq, envOfList_cons,
        realize_or, realize_eq, envCons_zero, envCons_succ, realize_mem]

/-- `lOrder α` is a strict total well-ordering of `lStage α`, end-extending `lOrder β` for
`β < α`. -/
theorem lOrder_props (α : Ordinal.{u}) :
    IsStrictWellOrder (lStage α) (lOrder α) ∧
    ∀ β < α, (∀ p ∈ lOrder β, p ∈ lOrder α) ∧
      ∀ x ∈ lStage α, ∀ y ∈ lStage β, ZFSet.pair x y ∈ lOrder α →
        x ∈ lStage β ∧ ZFSet.pair x y ∈ lOrder β := by
  refine WellFounded.induction
    (C := fun α : Ordinal.{u} =>
      IsStrictWellOrder (lStage α) (lOrder α) ∧
      ∀ β < α, (∀ p ∈ lOrder β, p ∈ lOrder α) ∧
        ∀ x ∈ lStage α, ∀ y ∈ lStage β, ZFSet.pair x y ∈ lOrder α →
          x ∈ lStage β ∧ ZFSet.pair x y ∈ lOrder β)
    (wellFounded_lt (α := Ordinal.{u})) α fun α ih => ?_
  by_cases h0 : α = 0
  · subst h0
    refine ⟨⟨by rw [lOrder_zero]; exact ZFSet.empty_subset _,
      fun x hx => (ZFSet.notMem_empty _ (lStage_zero ▸ hx)).elim,
      fun x hx => (ZFSet.notMem_empty _ (lStage_zero ▸ hx)).elim,
      fun x hx => (ZFSet.notMem_empty _ (lStage_zero ▸ hx)).elim,
      ⟨fun x => by
        let v := x.val; have hv : v ∈ lStage 0 := x.property
        rw [lStage_zero] at hv; exact (ZFSet.notMem_empty _ hv).elim⟩⟩,
      fun β hβ => (not_lt_bot hβ).elim⟩
  · by_cases hS : ∃ γ, α = Order.succ γ
    · obtain ⟨γ, rfl⟩ := hS
      obtain ⟨hWOγ, hEndγ⟩ := ih γ (Order.lt_succ γ)
      have hWOsucc : IsStrictWellOrder (lStage (Order.succ γ)) (lOrder (Order.succ γ)) := by
        rw [lStage_succ, lOrder_succ]
        exact isStrictWellOrder_defPowersetOrder hWOγ
      have hStepEnd : (∀ p ∈ lOrder γ, p ∈ lOrder (Order.succ γ)) ∧
          ∀ x ∈ lStage (Order.succ γ), ∀ y ∈ lStage γ,
            ZFSet.pair x y ∈ lOrder (Order.succ γ) → x ∈ lStage γ ∧ ZFSet.pair x y ∈ lOrder γ := by
        have hRel := (isDefPowersetOrder_iff (A := lStage γ) (R := lOrder γ)).mpr rfl |>.2
        constructor
        · intro p hp
          obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hWOγ.1 hp)
          rw [lOrder_succ]
          exact (hRel x (subset_defPowerset_of_transitive (isTransitive_lStage γ) hx)
            y (subset_defPowerset_of_transitive (isTransitive_lStage γ) hy)).mpr
            (Or.inl ⟨hx, hy, hp⟩)
        · intro x hx y hy hxy
          rw [lStage_succ] at hx; rw [lOrder_succ] at hxy
          rcases (hRel x hx y (subset_defPowerset_of_transitive (isTransitive_lStage γ) hy)).mp hxy
            with ⟨hxγ, _, hR⟩ | ⟨_, hny⟩ | ⟨_, hny, _⟩
          · exact ⟨hxγ, hR⟩
          · exact (hny hy).elim
          · exact (hny hy).elim
      refine ⟨hWOsucc, fun β hβ => ?_⟩
      rcases lt_or_eq_of_le (Order.lt_succ_iff.mp hβ) with hlt | rfl
      · obtain ⟨hSub, hEnd⟩ := hEndγ β hlt
        exact ⟨fun p hp => hStepEnd.1 p (hSub p hp), fun x hx y hy hxy =>
          let ⟨hxγ, hxyγ⟩ := hStepEnd.2 x hx y (lStage_mono (le_of_lt hlt) hy) hxy
          hEnd x hxγ y hy hxyγ⟩
      · exact hStepEnd
    · have hns : ∀ γ, α ≠ Order.succ γ := fun γ h => hS ⟨γ, h⟩
      have hEnd : ∀ β < α, (∀ p ∈ lOrder β, p ∈ lOrder α) ∧
          ∀ x ∈ lStage α, ∀ y ∈ lStage β, ZFSet.pair x y ∈ lOrder α →
            x ∈ lStage β ∧ ZFSet.pair x y ∈ lOrder β := by
        intro β hβ
        refine ⟨fun p hp => (mem_lOrder_limit h0 hns).mpr ⟨β, hβ, hp⟩, fun x _ y hy hxy => ?_⟩
        obtain ⟨γ, hγ, hxyγ⟩ := (mem_lOrder_limit h0 hns).mp hxy
        rcases le_total γ β with hle | hle
        · rcases lt_or_eq_of_le hle with hlt | rfl
          · have hxγ : x ∈ lStage γ := (ZFSet.pair_mem_prod.mp ((ih γ hγ).1.1 hxyγ)).1
            exact ⟨lStage_mono (le_of_lt hlt) hxγ, ((ih β hβ).2 γ hlt).1 _ hxyγ⟩
          · exact ⟨(ZFSet.pair_mem_prod.mp ((ih γ hγ).1.1 hxyγ)).1, hxyγ⟩
        · rcases lt_or_eq_of_le hle with hlt | rfl
          · have hxγ : x ∈ lStage γ := (ZFSet.pair_mem_prod.mp ((ih γ hγ).1.1 hxyγ)).1
            exact ((ih γ hγ).2 β hlt).2 x hxγ y hy hxyγ
          · exact ⟨(ZFSet.pair_mem_prod.mp ((ih β hβ).1.1 hxyγ)).1, hxyγ⟩
      refine ⟨⟨fun p hp => ?_, fun x hx hxx => ?_, fun x hx y hy z hz hxy hyz => ?_,
        fun x hx y hy => ?_, ?_⟩, hEnd⟩
      · obtain ⟨β, hβ, hpβ⟩ := (mem_lOrder_limit h0 hns).mp hp
        obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp ((ih β hβ).1.1 hpβ)
        exact ZFSet.pair_mem_prod.mpr
          ⟨(mem_lStage_limit h0 hns).mpr ⟨β, hβ, hx⟩, (mem_lStage_limit h0 hns).mpr ⟨β, hβ, hy⟩⟩
      · obtain ⟨β, hβ, hxβ⟩ := (mem_lStage_limit h0 hns).mp hx
        exact (ih β hβ).1.2.1 x hxβ ((hEnd β hβ).2 x hx x hxβ hxx).2
      · obtain ⟨β₁, hβ₁, hx₁⟩ := (mem_lStage_limit h0 hns).mp hx
        obtain ⟨β₂, hβ₂, hy₂⟩ := (mem_lStage_limit h0 hns).mp hy
        obtain ⟨β₃, hβ₃, hz₃⟩ := (mem_lStage_limit h0 hns).mp hz
        let β := max (max β₁ β₂) β₃
        have hβ : β < α := max_lt (max_lt hβ₁ hβ₂) hβ₃
        have hxβ : x ∈ lStage β := lStage_mono (le_trans (le_max_left _ _) (le_max_left _ _)) hx₁
        have hyβ : y ∈ lStage β := lStage_mono (le_trans (le_max_right _ _) (le_max_left _ _)) hy₂
        have hzβ : z ∈ lStage β := lStage_mono (le_max_right _ _) hz₃
        exact (hEnd β hβ).1 _ ((ih β hβ).1.2.2.1 x hxβ y hyβ z hzβ
          ((hEnd β hβ).2 x hx y hyβ hxy).2 ((hEnd β hβ).2 y hy z hzβ hyz).2)
      · obtain ⟨β₁, hβ₁, hx₁⟩ := (mem_lStage_limit h0 hns).mp hx
        obtain ⟨β₂, hβ₂, hy₂⟩ := (mem_lStage_limit h0 hns).mp hy
        let β := max β₁ β₂
        have hβ : β < α := max_lt hβ₁ hβ₂
        have hxβ : x ∈ lStage β := lStage_mono (le_max_left _ _) hx₁
        have hyβ : y ∈ lStage β := lStage_mono (le_max_right _ _) hy₂
        rcases (ih β hβ).1.2.2.2.1 x hxβ y hyβ with hlt | heq | hgt
        · exact Or.inl ((hEnd β hβ).1 _ hlt)
        · exact Or.inr (Or.inl heq)
        · exact Or.inr (Or.inr ((hEnd β hβ).1 _ hgt))
      · refine ⟨fun x => ?_⟩
        obtain ⟨β, hβ, hxβ⟩ := (mem_lStage_limit h0 hns).mp x.property
        have hAcc : ∀ a : { z : ZFSet.{u} // z ∈ lStage β },
            ∀ u : { z : ZFSet.{u} // z ∈ lStage α }, u.val = a.val →
              Acc (fun p q : { z : ZFSet.{u} // z ∈ lStage α } =>
                ZFSet.pair p.val q.val ∈ lOrder α) u := by
          intro a
          refine WellFounded.induction
            (C := fun a : { z : ZFSet.{u} // z ∈ lStage β } =>
              ∀ u : { z : ZFSet.{u} // z ∈ lStage α }, u.val = a.val →
                Acc (fun p q : { z : ZFSet.{u} // z ∈ lStage α } =>
                  ZFSet.pair p.val q.val ∈ lOrder α) u)
            (ih β hβ).1.2.2.2.2 a fun a iha u hua => ?_
          refine Acc.intro u fun v hvu => ?_
          have ⟨hvβ, hvuβ⟩ := (hEnd β hβ).2 v.val v.property a.val a.property (hua ▸ hvu)
          exact iha ⟨v.val, hvβ⟩ hvuβ v rfl
        exact hAcc ⟨x.val, hxβ⟩ x rfl

theorem isStrictWellOrder_lOrder (α : Ordinal.{u}) :
    IsStrictWellOrder (lStage α) (lOrder α) :=
  (lOrder_props α).1

theorem lOrder_end_extension {β α : Ordinal.{u}} (h : β < α) :
    (∀ p ∈ lOrder β, p ∈ lOrder α) ∧
    ∀ x ∈ lStage α, ∀ y ∈ lStage β, ZFSet.pair x y ∈ lOrder α →
      x ∈ lStage β ∧ ZFSet.pair x y ∈ lOrder β :=
  (lOrder_props α).2 β h

end TopologyByExample.Forcing
