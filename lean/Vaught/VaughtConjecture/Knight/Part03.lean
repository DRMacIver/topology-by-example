/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import InfinitaryLogic.Descriptive.Part03
public import InfinitaryLogic.Lomega1omega.All
public import Mathlib.Logic.Equiv.Fin.Basic
public import Mathlib.Order.Lattice.Nat
public import VaughtConjecture.Approximation.All
public import VaughtConjecture.Core.All
public import VaughtConjecture.Knight.Part01
public import VaughtConjecture.Knight.Part02
public import VaughtConjecture.Spectrum.All

/-!
# `VaughtConjecture.Knight.Part03`

Consolidated from 19 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: VaughtConjecture.Knight.LimitOfChain
section _Consolidated_001

/-! # Limits of coherent chains under strict reduction (#46 bounded probe)

The bounded strict-reduction limit probe of #46.  The rebuild's reduction (`Knight/Reduction`)
fixes the scheme and all rows and strictly truncates the finitely many labels (`truncExt α`:
ordinals `≥ α` become `⊤`, ordinals `< α` are kept).  For a coherent chain this forces
**finite-stage stabilization**: a cell label that is ever not `⊤` is strictly below its stage
bound, hence literally constant from there on (`ExtOrd.IsTruncChain.eq_of_ne_top`); schemes are
finite, so past a single index (`stabIndex`) the whole chain of types is constant modulo the
stage bound.  The probe's decisive observation is that "modulo the stage bound" is a triviality
here: a stage type strictly bounded at `γ` **is** a stage type at every `δ ≥ γ`
(`StageType.castLE` — same scheme, same labels, same `respects` proof; only the strict bound
weakens), and reduction of such a lift is again a lift (`reduceType_castLE`,
by `truncExt_id_of_bound`).  So the limit of a coherent chain is `castLE` of one sufficiently
high stage, its `RespectsSemantics` proof is **definitionally** the proof at that stage
(`limitOfChain_label` is `rfl`), and no semantic inverse-limit argument occurs anywhere.
**The #46 stop condition does not fire.**

Contents:

* `StageType.castLE` and its laws (`reduceType_castLE`: reduction of a lift is a lift);
* `ExtOrd.IsTruncChain` / `ExtOrd.limitOfTruncChain` — the limit of a coherent label chain
  (the eventual constant if the chain is ever not `⊤`, else `⊤`), with the exact reduct
  equation `truncExt (c i) (lim v) = v i` and the strict bound at every upper stage;
* `StageType.IsReduceChain` / `StageType.limitOfChain` — the limit of a coherent chain of
  stage types at an upper bound `δ` of the stages, with `reduceType_limitOfChain`
  (**reductions equal the chain entries**) and cofinal-reduction injectivity
  (`eq_of_forall_reduceType_eq`: the limit is canonical when the stages are cofinal in `δ` —
  finite label arithmetic, unrelated to uniqueness of prolongations, which stays avoided);
* `KnightRealization.IsReductChain` / `KnightRealization.limitOfChain` — the fixed-carrier
  limit of a coherent chain of realizations under literal reduct equations (the shape every
  certified link normalizes to, `prolongsToIn_isModelClass_iff_on` via `IsModel.map`), with
  `reduct_limitOfChain`: lower reducts of the limit **equal** the chain entries;
* modelhood at the limit (`IsModel.limitOfChain`): if every chain entry is a model and the
  stages are cofinal in `δ`, the limit is a model of `S^δ`.  Every clause of Def. 3.2.1 is a
  bounded request — it mentions one tuple and finitely many cells — so it is served by
  choosing one sufficiently high stage and transporting the witness: consistency and the
  request families ride on the reduct equations plus `truncExt` arithmetic
  (`truncExt_eq_bot_iff` for the `−∞`-pattern, `γ + ω ≤ c i` for uniformity,
  inflationarity for dominance); cofinality supplies the stage for the ordinal-parameter
  clauses and for the `−∞`-pattern's label-fixing stage.

Only ω-indexed chains are treated: the #46 outer limit is a *countable*-cofinal assembly, and
every countable `LimitStage` has cofinality `ω`, so an ω-subchain always exists; the bounded probe
does not need a general chain index.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Value ExtOrd TypeTower

universe w

/-! ### Stage weakening of stage types -/

namespace StageType

variable {α β γ : Ordinal.{0}} {n : ℕ}

/-- **Stage weakening**: a stage type strictly bounded at `α` is literally one at every
`β ≥ α` — same scheme, same labels, same respect proof; only the strict label bound weakens.
(Not a section of anything by fiat: `reduceType_castLE` proves reduction undoes it.) -/
def castLE (h : α ≤ β) (t : S α n) : S β n where
  scheme := t.scheme
  label := t.label
  label_bound d := (t.label_bound d).imp (fun hlt => hlt.trans_le (ofOrd_le_ofOrd.mpr h)) id
  respects := t.respects

@[simp] theorem castLE_scheme (h : α ≤ β) (t : S α n) : (castLE h t).scheme = t.scheme := rfl

@[simp] theorem castLE_label (h : α ≤ β) (t : S α n) (d : Cell t.scheme.scheme) :
    (castLE h t).label d = t.label d := rfl

theorem castLE_refl (t : S α n) : castLE le_rfl t = t := rfl

theorem castLE_castLE (h₁ : α ≤ β) (h₂ : β ≤ γ) (t : S α n) :
    castLE h₂ (castLE h₁ t) = castLE (h₁.trans h₂) t := rfl

/-- **Reduction undoes stage weakening**: reducing the lift of `t : S α n` to any intermediate
limit stage `β` with `α ≤ β ≤ γ` is again the lift of `t` — the labels are already strictly
bounded at `α` (`truncExt_id_of_bound`).  At `β = α` this is a one-sided inverse:
`reduceType ∘ castLE = id`. -/
theorem reduceType_castLE (hβ : Order.IsSuccLimit β) (hαβ : α ≤ β) (hαγ : α ≤ γ)
    (hβγ : β ≤ γ) (t : S α n) :
    reduceType hβ hβγ (castLE hαγ t) = castLE hαβ t :=
  StageType.ext rfl (heq_of_eq (funext fun d =>
    truncExt_id_of_bound ((t.label_bound d).imp
      (fun hlt => hlt.trans_le (ofOrd_le_ofOrd.mpr hαβ)) id)))

end StageType

/-! ### Cell transport calculus -/

/-- Cell transports compose (`Fin.cast` composition; the proofs are irrelevant). -/
theorem SemScheme.castCell_castCell {n : ℕ} {X Y Z : SemScheme n} (h₁ : X = Y) (h₂ : Y = Z)
    (d : Cell X.scheme) :
    SemScheme.castCell h₂ (SemScheme.castCell h₁ d) = SemScheme.castCell (h₁.trans h₂) d := by
  subst h₁ h₂; rfl

/-- Cell transport does not depend on the equality proof. -/
theorem SemScheme.castCell_irrel {n : ℕ} {X Y : SemScheme n} (h h' : X = Y)
    (d : Cell X.scheme) : SemScheme.castCell h d = SemScheme.castCell h' d := rfl

namespace StageType

variable {α : Ordinal.{0}} {n : ℕ}

/-- Reading a stage-type equality at one cell (the pointwise inverse of
`ext_of_scheme_label`). -/
theorem label_congr {t₁ t₂ : S α n} (h : t₁ = t₂) (d : Cell t₁.scheme.scheme) :
    t₁.label d = t₂.label (SemScheme.castCell (congrArg StageType.scheme h) d) := by
  subst h; rfl

/-- `HEq`-free extensionality: two stage types are equal when their schemes are equal and
their labels agree across the cell transport. -/
theorem ext_of_scheme_label {t₁ t₂ : S α n} (hs : t₁.scheme = t₂.scheme)
    (hl : ∀ d : Cell t₁.scheme.scheme, t₁.label d = t₂.label (SemScheme.castCell hs d)) :
    t₁ = t₂ := by
  obtain ⟨X₁, l₁, b₁, r₁⟩ := t₁
  obtain ⟨X₂, l₂, b₂, r₂⟩ := t₂
  revert hl
  change X₁ = X₂ at hs
  subst hs
  intro hl
  exact StageType.ext rfl (heq_of_eq (funext fun d => hl d))

end StageType

/-! ### Limits of coherent label chains -/

namespace ExtOrd

/-- **Coherence of a label chain** along the stage sequence `c` under strict truncation
(Def. 3.1.2 at a single cell): every entry is the truncation of every later entry. -/
def IsTruncChain (c : ℕ → Ordinal.{0}) (v : ℕ → ExtOrd) : Prop :=
  ∀ ⦃i j : ℕ⦄, i ≤ j → v i = truncExt (c i) (v j)

open Classical in
/-- **The limit of a coherent label chain**: the eventual constant value if the chain is ever
not `⊤` (`IsTruncChain.eq_of_ne_top`: such a value never changes again), and `⊤` otherwise. -/
noncomputable def limitOfTruncChain (v : ℕ → ExtOrd) : ExtOrd :=
  if h : ∃ i, v i ≠ ⊤ then v h.choose else ⊤

variable {c : ℕ → Ordinal.{0}} {v : ℕ → ExtOrd}

/-- Each entry of a coherent chain satisfies the strict bound of its own stage (coherence at
`i = j` is `v i = truncExt (c i) (v i)`). -/
theorem IsTruncChain.self_bound (hv : IsTruncChain c v) (i : ℕ) :
    v i < ofOrd (c i) ∨ v i = ⊤ := by
  have h := hv (le_refl i)
  rw [h]
  exact truncExt_bound (c i) (v i)

/-- **Finite-stage stabilization at one cell**: an entry that is not `⊤` is strictly below its
stage bound, so strict truncation fixes it — every later entry equals it. -/
theorem IsTruncChain.eq_of_ne_top (hv : IsTruncChain c v) {i j : ℕ} (hij : i ≤ j)
    (hi : v i ≠ ⊤) : v j = v i := by
  have h := hv hij
  have hlt : v j < ofOrd (c i) := by
    by_contra hle
    exact hi (h.trans (truncExt_eq_top_of_ge (not_lt.mp hle)))
  rw [h, truncExt_id_of_lt hlt]

theorem limitOfTruncChain_eq_of_ne_top (hv : IsTruncChain c v) {i : ℕ} (hi : v i ≠ ⊤) :
    limitOfTruncChain v = v i := by
  have hex : ∃ j, v j ≠ ⊤ := ⟨i, hi⟩
  simp only [limitOfTruncChain, dite_eq_left hex]
  rcases le_total hex.choose i with h | h
  · exact (hv.eq_of_ne_top h hex.choose_spec).symm
  · exact hv.eq_of_ne_top h hi

/-- **The limit truncates back to every stage**: the exact reduct equation at one cell. -/
theorem IsTruncChain.truncExt_limitOfTruncChain (hc : Monotone c) (hv : IsTruncChain c v)
    (i : ℕ) : truncExt (c i) (limitOfTruncChain v) = v i := by
  by_cases hex : ∃ j, v j ≠ ⊤
  · obtain ⟨j, hj⟩ := hex
    rw [limitOfTruncChain_eq_of_ne_top hv hj]
    rcases le_total i j with hij | hji
    · exact (hv hij).symm
    · have hji_eq : v i = v j := hv.eq_of_ne_top hji hj
      have hlt : v j < ofOrd (c j) := (hv.self_bound j).resolve_right hj
      rw [hji_eq, truncExt_id_of_lt (hlt.trans_le (ofOrd_le_ofOrd.mpr (hc hji)))]
  · have hall : ∀ j, v j = ⊤ := by push Not at hex; exact hex
    simp only [limitOfTruncChain, dite_eq_right hex, truncExt_top]
    exact (hall i).symm

/-- The limit label is strictly bounded at every upper bound of the stages. -/
theorem IsTruncChain.limitOfTruncChain_bound (hv : IsTruncChain c v) {δ : Ordinal.{0}}
    (hδ : ∀ i, c i ≤ δ) :
    limitOfTruncChain v < ofOrd δ ∨ limitOfTruncChain v = ⊤ := by
  by_cases hex : ∃ j, v j ≠ ⊤
  · obtain ⟨j, hj⟩ := hex
    rw [limitOfTruncChain_eq_of_ne_top hv hj]
    exact Or.inl (((hv.self_bound j).resolve_right hj).trans_le (ofOrd_le_ofOrd.mpr (hδ j)))
  · simp only [limitOfTruncChain, dite_eq_right hex]
    exact Or.inr trivial

/-- **Cofinal truncation-injectivity**: two labels strictly bounded at `δ` with equal
truncations at stages cofinal in `δ` are equal.  Finite label arithmetic, not an
inverse-limit argument. -/
theorem eq_of_forall_truncExt_eq {x y : ExtOrd} {δ : Ordinal.{0}} {c : ℕ → Ordinal.{0}}
    (hcof : ∀ γ : Ordinal.{0}, γ < δ → ∃ i, γ < c i)
    (hx : x < ofOrd δ ∨ x = ⊤) (hy : y < ofOrd δ ∨ y = ⊤)
    (h : ∀ i, truncExt (c i) x = truncExt (c i) y) : x = y := by
  have key : ∀ {z : ExtOrd}, z < ofOrd δ → ∃ i, z < ofOrd (c i) := by
    intro z hz
    rcases ExtOrd.cases z with rfl | rfl | ⟨β, rfl⟩
    · exact ⟨0, bot_lt_ofOrd _⟩
    · exact absurd hz (not_lt.mpr le_top)
    · obtain ⟨i, hi⟩ := hcof β (ofOrd_lt_ofOrd.mp hz)
      exact ⟨i, ofOrd_lt_ofOrd.mpr hi⟩
  rcases hx with hx | rfl
  · obtain ⟨i, hi⟩ := key hx
    have hxi := h i
    rw [truncExt_id_of_lt hi] at hxi
    rcases lt_or_ge y (ofOrd (c i)) with hyi | hyi
    · rwa [truncExt_id_of_lt hyi] at hxi
    · rw [truncExt_eq_top_of_ge hyi] at hxi
      exact absurd (hxi ▸ hi) not_top_lt
  · rcases hy with hy | rfl
    · obtain ⟨i, hi⟩ := key hy
      have hyi := h i
      rw [truncExt_top, truncExt_id_of_lt hi] at hyi
      exact hyi
    · rfl

end ExtOrd

/-! ### Limits of coherent chains of stage types -/

namespace StageType

variable {n : ℕ} {c : ℕ → LimitStage}

/-- A monotone sequence of limit stages, read at the underlying ordinals. -/
theorem stage_le (hc : Monotone c) {i j : ℕ} (h : i ≤ j) : (c i).1 ≤ (c j).1 := hc h

variable {p : ∀ i, S (c i).1 n} {hc : Monotone c}

/-- **Coherence of a chain of stage types under strict reduction** along the monotone limit
stages `c`: every entry is the vertical reduction of every later entry (Knight's
`S^{ι_{α,β}}`-compatibility, Def. 5.1.1 shape). -/
def IsReduceChain (hc : Monotone c) (p : ∀ i, S (c i).1 n) : Prop :=
  ∀ ⦃i j : ℕ⦄ (h : i ≤ j), reduceType (c i).2 (stage_le hc h) (p j) = p i

/-- Reduction fixes schemes, so the schemes of a coherent chain are all equal. -/
theorem IsReduceChain.scheme_eq (hp : IsReduceChain hc p) {i j : ℕ} (h : i ≤ j) :
    (p j).scheme = (p i).scheme :=
  congrArg StageType.scheme (hp h)

/-- A cell of the base entry, transported to stage `i` of the chain. -/
noncomputable def IsReduceChain.cell (hp : IsReduceChain hc p) (i : ℕ)
    (d : Cell (p 0).scheme.scheme) : Cell (p i).scheme.scheme :=
  SemScheme.castCell (hp.scheme_eq (Nat.zero_le i)).symm d

/-- The label chain of one transported cell is a coherent label chain. -/
theorem IsReduceChain.isTruncChain (hp : IsReduceChain hc p) (d : Cell (p 0).scheme.scheme) :
    ExtOrd.IsTruncChain (fun i => (c i).1) (fun i => (p i).label (hp.cell i d)) := by
  intro i j hij
  exact (label_congr (hp hij) (hp.cell j d)).symm

open Classical in
/-- A stage index past which every cell's label chain has stabilised: for each of the finitely
many cells, an index witnessing a non-`⊤` value if there is one (the chain is constant from
there on), joined over the cells. -/
noncomputable def IsReduceChain.stabIndex (hp : IsReduceChain hc p) : ℕ :=
  Finset.univ.sup fun d : Cell (p 0).scheme.scheme =>
    if h : ∃ i, (p i).label (hp.cell i d) ≠ ⊤ then h.choose else 0

/-- Past `stabIndex`, every cell's label agrees with its value at `stabIndex`. -/
theorem IsReduceChain.label_stab (hp : IsReduceChain hc p) (d : Cell (p 0).scheme.scheme)
    {j : ℕ} (hj : hp.stabIndex ≤ j) :
    (p j).label (hp.cell j d) = (p hp.stabIndex).label (hp.cell hp.stabIndex d) := by
  classical
  have hvc := hp.isTruncChain d
  by_cases hex : ∃ i, (p i).label (hp.cell i d) ≠ ⊤
  · have hle : hex.choose ≤ hp.stabIndex := by
      refine le_trans ?_ (Finset.le_sup (f := fun d : Cell (p 0).scheme.scheme =>
        if h : ∃ i, (p i).label (hp.cell i d) ≠ ⊤ then h.choose else 0) (Finset.mem_univ d))
      rw [dite_eq_left hex]
    have h1 := hvc.eq_of_ne_top hle hex.choose_spec
    have h2 := hvc.eq_of_ne_top (hle.trans hj) hex.choose_spec
    exact h2.trans h1.symm
  · push Not at hex
    rw [hex j, hex hp.stabIndex]

/-- **Finite-stage stabilization**: past `stabIndex`, the chain is literally constant modulo
stage weakening. -/
theorem IsReduceChain.eq_castLE_stab (hp : IsReduceChain hc p) {j : ℕ}
    (hj : hp.stabIndex ≤ j) :
    p j = castLE (stage_le hc hj) (p hp.stabIndex) := by
  refine ext_of_scheme_label (hp.scheme_eq hj) fun d => ?_
  exact hp.label_stab (SemScheme.castCell (hp.scheme_eq (Nat.zero_le j)) d) hj

/-- **The limit of a coherent chain of stage types** at an upper bound `δ` of the stages: the
stabilized entry, stage-weakened to `δ`.  Its scheme, labels and — decisively — its
`RespectsSemantics` proof are **literally** those of the sufficiently high stage
`p stabIndex` (`limitOfChain_scheme`, `limitOfChain_label` are `rfl`): respect is inherited
by finite-stage stabilization, and the #46 stop condition does not fire. -/
noncomputable def limitOfChain (hp : IsReduceChain hc p) (δ : LimitStage)
    (hδ : ∀ i, c i ≤ δ) : S δ.1 n :=
  castLE (hδ hp.stabIndex) (p hp.stabIndex)

theorem limitOfChain_def (hp : IsReduceChain hc p) (δ : LimitStage) (hδ : ∀ i, c i ≤ δ) :
    limitOfChain hp δ hδ = castLE (hδ hp.stabIndex) (p hp.stabIndex) := rfl

@[simp] theorem limitOfChain_scheme (hp : IsReduceChain hc p) (δ : LimitStage)
    (hδ : ∀ i, c i ≤ δ) : (limitOfChain hp δ hδ).scheme = (p hp.stabIndex).scheme := rfl

@[simp] theorem limitOfChain_label (hp : IsReduceChain hc p) (δ : LimitStage)
    (hδ : ∀ i, c i ≤ δ) (d : Cell (p hp.stabIndex).scheme.scheme) :
    (limitOfChain hp δ hδ).label d = (p hp.stabIndex).label d := rfl

/-- **Lower reductions of the limit equal the chain entries** — the acceptance equation
("reductions equal stages"). -/
theorem reduceType_limitOfChain (hp : IsReduceChain hc p) (δ : LimitStage)
    (hδ : ∀ i, c i ≤ δ) (i : ℕ) :
    reduceType (c i).2 (hδ i) (limitOfChain hp δ hδ) = p i := by
  rcases le_total i hp.stabIndex with hii | hii
  · calc reduceType (c i).2 (hδ i) (limitOfChain hp δ hδ)
        = reduceType (c i).2 (stage_le hc hii) (p hp.stabIndex) := rfl
      _ = p i := hp hii
  · rw [hp.eq_castLE_stab hii, limitOfChain_def]
    exact reduceType_castLE (c i).2 (stage_le hc hii) (hδ hp.stabIndex) (hδ i)
      (p hp.stabIndex)

/-- The limit's scheme equals the scheme of every chain entry. -/
theorem limitOfChain_scheme_eq (hp : IsReduceChain hc p) (δ : LimitStage)
    (hδ : ∀ i, c i ≤ δ) (i : ℕ) : (limitOfChain hp δ hδ).scheme = (p i).scheme :=
  congrArg StageType.scheme (reduceType_limitOfChain hp δ hδ i)

/-- A stage of the sequence past which strict truncation fixes every label of a stage-`δ`
type: finitely many cells, and cofinality supplies a stage above each non-`⊤` label. -/
theorem exists_truncExt_label_id (hc : Monotone c) {δ : LimitStage}
    (hcof : ∀ γ : Ordinal.{0}, γ < δ.1 → ∃ i, γ < (c i).1) (q : S δ.1 n) :
    ∃ i₀ : ℕ, ∀ d : Cell q.scheme.scheme, truncExt (c i₀).1 (q.label d) = q.label d := by
  classical
  choose g hg using fun d : Cell q.scheme.scheme =>
    show ∃ i, q.label d = ⊤ ∨ q.label d < ofOrd (c i).1 from by
      rcases q.label_bound d with hlt | htop
      · rcases ExtOrd.cases (q.label d) with hbot | htop' | ⟨β, hβ⟩
        · exact ⟨0, Or.inr (by rw [hbot]; exact bot_lt_ofOrd _)⟩
        · exact ⟨0, Or.inl htop'⟩
        · obtain ⟨i, hi⟩ := hcof β (by rw [hβ] at hlt; exact ofOrd_lt_ofOrd.mp hlt)
          exact ⟨i, Or.inr (by rw [hβ]; exact ofOrd_lt_ofOrd.mpr hi)⟩
      · exact ⟨0, Or.inl htop⟩
  refine ⟨Finset.univ.sup g, fun d => ?_⟩
  rcases hg d with htop | hlt
  · rw [htop, truncExt_top]
  · exact truncExt_id_of_lt (hlt.trans_le (ofOrd_le_ofOrd.mpr
      (stage_le hc (Finset.le_sup (Finset.mem_univ d)))))

/-- **Cofinal-reduction injectivity**: two stage-`δ` types with equal reductions at a chain of
stages cofinal in `δ` are equal (schemes are fixed by reduction; labels by
`ExtOrd.eq_of_forall_truncExt_eq`).  This makes the limit canonical under cofinality.  It is
finite label arithmetic — in particular *not* Knight's uniqueness of expansions (Lemma 5.5.2),
which stays avoided. -/
theorem eq_of_forall_reduceType_eq {δ : LimitStage} {q₁ q₂ : S δ.1 n}
    (hδ : ∀ i, c i ≤ δ) (hcof : ∀ γ : Ordinal.{0}, γ < δ.1 → ∃ i, γ < (c i).1)
    (h : ∀ i, reduceType (c i).2 (hδ i) q₁ = reduceType (c i).2 (hδ i) q₂) : q₁ = q₂ := by
  have hs0 := congrArg StageType.scheme (h 0)
  have hs : q₁.scheme = q₂.scheme := hs0
  refine ext_of_scheme_label hs fun d => ?_
  refine ExtOrd.eq_of_forall_truncExt_eq (c := fun i => (c i).1) hcof (q₁.label_bound d)
    (q₂.label_bound (SemScheme.castCell hs d)) fun i => ?_
  have hli := label_congr (h i) d
  exact hli

end StageType

/-! ### Limits of coherent fixed-carrier chains of realizations -/

namespace KnightRealization

variable {M : Type w} {c : ℕ → LimitStage} {hc : Monotone c}

/-- **A coherent fixed-carrier chain of realizations** under literal reduct equations: every
entry is the reduct of every later entry, on one carrier `M`.  This is the shape every chain
of certified links normalizes to (`prolongsToIn_isModelClass_iff_on`, via `IsModel.map`). -/
def IsReductChain (hc : Monotone c) (R : ∀ i, KnightRealization (c i) M) : Prop :=
  ∀ ⦃i j : ℕ⦄ (h : i ≤ j), (R j).reduct (hc h) = R i

variable {R : ∀ i, KnightRealization (c i) M}

theorem IsReductChain.eval_eq (hR : IsReductChain hc R) {i j : ℕ} (h : i ≤ j) {n : ℕ}
    (t : Fin n ↪ M) :
    (R i).eval t = ((R j).eval t).map (reduceType (c i).2 (StageType.stage_le hc h)) := by
  rw [← hR h]; rfl

/-- Definedness is constant along a coherent chain. -/
theorem IsReductChain.exists_eval_eq_some_iff (hR : IsReductChain hc R) {n : ℕ}
    (t : Fin n ↪ M) (i j : ℕ) :
    (∃ q, (R i).eval t = some q) ↔ (∃ q, (R j).eval t = some q) := by
  have key : ∀ {a b : ℕ}, a ≤ b → (∃ q, (R b).eval t = some q) →
      ∃ q, (R a).eval t = some q := by
    intro a b hab h
    obtain ⟨q, hq⟩ := h
    exact ⟨reduceType (c a).2 (StageType.stage_le hc hab) q,
      by rw [hR.eval_eq hab t, hq]; rfl⟩
  have key2 : ∀ {a b : ℕ}, a ≤ b → (∃ q, (R a).eval t = some q) →
      ∃ q, (R b).eval t = some q := by
    intro a b hab h
    obtain ⟨q, hq⟩ := h
    have heq := hR.eval_eq hab t
    rw [hq] at heq
    cases hcase : (R b).eval t with
    | none => rw [hcase] at heq; exact absurd heq (Option.some_ne_none q)
    | some r => exact ⟨r, rfl⟩
  rcases le_total i j with h | h
  · exact ⟨key2 h, key h⟩
  · exact ⟨key h, key2 h⟩

theorem IsReductChain.forall_exists_of_eval_eq_some (hR : IsReductChain hc R) {n : ℕ}
    {t : Fin n ↪ M} {i : ℕ} {q : S (c i).1 n} (hq : (R i).eval t = some q) :
    ∀ j, ∃ q', (R j).eval t = some q' :=
  fun j => (hR.exists_eval_eq_some_iff t i j).mp ⟨q, hq⟩

/-- The stage-type chain of one everywhere-defined tuple is a coherent chain. -/
theorem IsReductChain.isReduceChain_choose (hR : IsReductChain hc R) {n : ℕ}
    {t : Fin n ↪ M} (ht : ∀ i, ∃ q : S (c i).1 n, (R i).eval t = some q) :
    StageType.IsReduceChain hc fun i => (ht i).choose := by
  intro i j hij
  have h := hR.eval_eq hij t
  rw [(ht i).choose_spec, (ht j).choose_spec, Option.map_some] at h
  exact (Option.some_inj.mp h).symm

open Classical in
/-- **The limit of a coherent fixed-carrier chain of realizations**: on each tuple, `none` if
the chain is (equivalently: anywhere) undefined there, else the limit of the stage-type chain
of its labels (`StageType.limitOfChain`). -/
noncomputable def limitOfChain (hc : Monotone c) (R : ∀ i, KnightRealization (c i) M)
    (hR : IsReductChain hc R) (δ : LimitStage) (hδ : ∀ i, c i ≤ δ) :
    KnightRealization δ M where
  eval {n} t :=
    if ht : ∀ i, ∃ q : S (c i).1 n, (R i).eval t = some q then
      some (StageType.limitOfChain (hR.isReduceChain_choose ht) δ hδ)
    else none

theorem limitOfChain_eval_pos (hR : IsReductChain hc R) (δ : LimitStage)
    (hδ : ∀ i, c i ≤ δ) {n : ℕ} {t : Fin n ↪ M}
    (ht : ∀ i, ∃ q : S (c i).1 n, (R i).eval t = some q) :
    (limitOfChain hc R hR δ hδ).eval t
      = some (StageType.limitOfChain (hR.isReduceChain_choose ht) δ hδ) :=
  dite_eq_left ht

theorem limitOfChain_eval_neg (hR : IsReductChain hc R) (δ : LimitStage)
    (hδ : ∀ i, c i ≤ δ) {n : ℕ} {t : Fin n ↪ M}
    (ht : ¬ ∀ i, ∃ q : S (c i).1 n, (R i).eval t = some q) :
    (limitOfChain hc R hR δ hδ).eval t = none :=
  dite_eq_right ht

/-- **Lower reducts of the limit equal the chain entries literally** — the acceptance test of
the probe ("the union is a model; reductions equal stages", equation half). -/
theorem reduct_limitOfChain (hR : IsReductChain hc R) (δ : LimitStage)
    (hδ : ∀ i, c i ≤ δ) (i : ℕ) :
    (limitOfChain hc R hR δ hδ).reduct (hδ i) = R i := by
  refine Realization.ext fun {n} t => ?_
  rw [Realization.reduct_eval]
  by_cases ht : ∀ j, ∃ q : S (c j).1 n, (R j).eval t = some q
  · rw [limitOfChain_eval_pos hR δ hδ ht, (ht i).choose_spec]
    exact congrArg some (StageType.reduceType_limitOfChain (hR.isReduceChain_choose ht) δ hδ i)
  · rw [limitOfChain_eval_neg hR δ hδ ht]
    push Not at ht
    obtain ⟨j, hj⟩ := ht
    cases hcase : (R i).eval t with
    | none => rfl
    | some q =>
      exact absurd ((hR.exists_eval_eq_some_iff t i j).mp ⟨q, hcase⟩) (not_exists.mpr hj)

/-- Elimination for a label of the limit: the tuple is everywhere defined and the label is the
stage-type limit of its chain. -/
theorem IsReductChain.exists_eq_limit (hR : IsReductChain hc R) {δ : LimitStage}
    {hδ : ∀ i, c i ≤ δ} {n : ℕ} {t : Fin n ↪ M} {p : S δ.1 n}
    (hp' : (limitOfChain hc R hR δ hδ).eval t = some p) :
    ∃ ht : ∀ j, ∃ q : S (c j).1 n, (R j).eval t = some q,
      p = StageType.limitOfChain (hR.isReduceChain_choose ht) δ hδ := by
  by_cases ht : ∀ j, ∃ q : S (c j).1 n, (R j).eval t = some q
  · rw [limitOfChain_eval_pos hR δ hδ ht] at hp'
    exact ⟨ht, (Option.some_inj.mp hp').symm⟩
  · rw [limitOfChain_eval_neg hR δ hδ ht] at hp'
    exact absurd hp'.symm (Option.some_ne_none p)

/-! ### Def. 3.2.1 at the limit, clause by clause -/

/-- **Exact parent consistency passes to the limit** (clause (2)): on a visible face the two
labels have equal reductions at every stage — the chain's consistency plus
`typeMap_reduceType_comm` — hence are equal by cofinal-reduction injectivity; on an invisible
face both sides are undefined (visibility reads the scheme, which the whole chain shares). -/
theorem IsReductChain.isExactParentConsistent_limit (hR : IsReductChain hc R)
    (hcons : ∀ i, (R i).IsExactParentConsistent) (δ : LimitStage) (hδ : ∀ i, c i ≤ δ)
    (hcof : ∀ γ : Ordinal.{0}, γ < δ.1 → ∃ i, γ < (c i).1) :
    (limitOfChain hc R hR δ hδ).IsExactParentConsistent := by
  intro m n t q f hq
  obtain ⟨ht, rfl⟩ := hR.exists_eq_limit hq
  set L := StageType.limitOfChain (hR.isReduceChain_choose ht) δ hδ with hLdef
  change (limitOfChain hc R hR δ hδ).eval (f.trans t) = typeMap f L
  by_cases hvis : Finset.univ.image f ∈ L.scheme.scheme.plan
  · -- the face is visible at every stage
    have hvis_j : ∀ j, Finset.univ.image f ∈ ((ht j).choose).scheme.scheme.plan := fun j =>
      StageType.limitOfChain_scheme_eq (hR.isReduceChain_choose ht) δ hδ j ▸ hvis
    have htf : ∀ j, ∃ q' : S (c j).1 m, (R j).eval (f.trans t) = some q' := by
      intro j
      refine ⟨((ht j).choose).restrictFace f (hvis_j j), ?_⟩
      rw [hcons j t _ f (ht j).choose_spec]
      exact typeMap_eq_some f _ (hvis_j j)
    rw [limitOfChain_eval_pos hR δ hδ htf, typeMap_eq_some f L hvis]
    refine congrArg some (StageType.eq_of_forall_reduceType_eq hδ hcof fun i => ?_)
    rw [StageType.reduceType_limitOfChain (hR.isReduceChain_choose htf) δ hδ i]
    -- compute the reduction of the restriction through `typeMap_reduceType_comm`
    have h1 := typeMap_reduceType_comm (c i).2 (hδ i) f L
    rw [StageType.reduceType_limitOfChain (hR.isReduceChain_choose ht) δ hδ i,
      typeMap_eq_some f L hvis, Option.map_some] at h1
    have h4 : (htf i).choose = ((ht i).choose).restrictFace f (hvis_j i) := by
      have hcomb := ((htf i).choose_spec).symm.trans (hcons i t _ f (ht i).choose_spec)
      exact Option.some_inj.mp (hcomb.trans (typeMap_eq_some f _ (hvis_j i)))
    rw [h4]
    exact Option.some_inj.mp ((typeMap_eq_some f _ (hvis_j i)).symm.trans h1)
  · -- the face is invisible at every stage
    rw [typeMap_eq_none f L hvis]
    refine limitOfChain_eval_neg hR δ hδ fun hall => ?_
    obtain ⟨q0, hq0⟩ := hall 0
    have h0 := hcons 0 t _ f (ht 0).choose_spec
    rw [hq0] at h0
    have hvis0 : Finset.univ.image f ∈ ((ht 0).choose).scheme.scheme.plan := by
      by_contra hno
      exact Option.some_ne_none q0 (h0.trans (typeMap_eq_none f _ hno))
    exact hvis
      ((StageType.limitOfChain_scheme_eq (hR.isReduceChain_choose ht) δ hδ 0).symm ▸ hvis0)

/-- **Initial-segment covering passes to the limit** (clause (3)): the covering witness of any
one stage is everywhere defined, hence defined at the limit. -/
theorem IsReductChain.isInitialSegmentCovering_limit (hR : IsReductChain hc R)
    (hcov : (R 0).IsInitialSegmentCovering) (δ : LimitStage) (hδ : ∀ i, c i ≤ δ) :
    (limitOfChain hc R hR δ hδ).IsInitialSegmentCovering := by
  intro n t
  obtain ⟨k, s, hst, hsome⟩ := hcov t
  obtain ⟨q, hq⟩ := Option.isSome_iff_exists.mp hsome
  refine ⟨k, s, hst, ?_⟩
  rw [limitOfChain_eval_pos hR δ hδ (hR.forall_exists_of_eval_eq_some hq)]
  rfl

/-- **Realized families lift to the limit**: a witness for the tuple `t` at one stage `i`
of the chain is everywhere defined; the limit label of the extended tuple reduces at stage `i`
to the stage-`i` witness, so any family closed under "reduction lands in `U`" is realized at
the limit.  The coface condition is exact parent consistency of the limit. -/
theorem IsReductChain.realizesSome_limit (hR : IsReductChain hc R) {δ : LimitStage}
    {hδ : ∀ i, c i ≤ δ}
    (hcons : (limitOfChain hc R hR δ hδ).IsExactParentConsistent)
    {n : ℕ} {t : Fin n ↪ M} {p : S δ.1 n}
    (hpt : (limitOfChain hc R hR δ hδ).eval t = some p) (i : ℕ)
    {U : Set (S (c i).1 (n + 1))} {U' : Set (S δ.1 (n + 1))}
    (hU : ∀ q' : S δ.1 (n + 1), reduceType (c i).2 (hδ i) q' ∈ U → q' ∈ U')
    (h : (R i).RealizesSome t (reduceType (c i).2 (hδ i) p) U) :
    RealizesSome (limitOfChain hc R hR δ hδ) t p U' := by
  obtain ⟨y, hy, q, hqU, hqc, hq⟩ := h
  have hts : ∀ j, ∃ q', (R j).eval (snoc t y hy) = some q' :=
    hR.forall_exists_of_eval_eq_some hq
  have hq' : (limitOfChain hc R hR δ hδ).eval (snoc t y hy)
      = some (StageType.limitOfChain (hR.isReduceChain_choose hts) δ hδ) :=
    limitOfChain_eval_pos hR δ hδ hts
  have hred : reduceType (c i).2 (hδ i)
      (StageType.limitOfChain (hR.isReduceChain_choose hts) δ hδ) = q := by
    rw [StageType.reduceType_limitOfChain (hR.isReduceChain_choose hts) δ hδ i]
    exact Option.some_inj.mp ((hts i).choose_spec.symm.trans hq)
  refine ⟨y, hy, StageType.limitOfChain (hR.isReduceChain_choose hts) δ hδ,
    hU _ (by rw [hred]; exact hqU), ?_, hq'⟩
  exact isCoface_of_consistent hcons hpt hq'

/-- **Modelhood passes to the limit of a coherent chain of models** whose stages are cofinal
in `δ`: every clause of Def. 3.2.1 is a bounded request — one tuple, finitely many cells, at
most one ordinal parameter — served by choosing a sufficiently high stage of the chain and
transporting its witness up.  Uniformity and dominance pick a stage above `γ` (cofinality);
the `−∞`-pattern picks a stage fixing every label of the source type
(`exists_truncExt_label_id`) so the pattern source transfers verbatim, and reduction
preserves and reflects `⊥` (`truncExt_eq_bot_iff`); generalised saturation is scheme-only and
uses stage `0`. -/
theorem IsModel.limitOfChain (hc : Monotone c) {R : ∀ i, KnightRealization (c i) M}
    (hR : IsReductChain hc R) (hmod : ∀ i, (R i).IsModel) (δ : LimitStage)
    (hδ : ∀ i, c i ≤ δ) (hcof : ∀ γ : Ordinal.{0}, γ < δ.1 → ∃ i, γ < (c i).1) :
    IsModel (KnightRealization.limitOfChain hc R hR δ hδ) := by
  have hcons : (KnightRealization.limitOfChain hc R hR δ hδ).IsExactParentConsistent :=
    hR.isExactParentConsistent_limit (fun i => (hmod i).consistent) δ hδ hcof
  refine ⟨(hmod 0).nonempty, hcons,
    hR.isInitialSegmentCovering_limit (hmod 0).covering δ hδ, ?_, ?_, ?_, ?_⟩
  · -- (4)(a)(i) generalised saturation: scheme-only request, served at stage 0
    intro n t p hp' D hD
    obtain ⟨ht, rfl⟩ := hR.exists_eq_limit hp'
    set L := StageType.limitOfChain (hR.isReduceChain_choose ht) δ hδ with hLdef
    have hred := StageType.reduceType_limitOfChain (hR.isReduceChain_choose ht) δ hδ 0
    have heval : (R 0).eval t = some (reduceType (c 0).2 (hδ 0) L) := by
      rw [hred]; exact (ht 0).choose_spec
    have hD0 : ExtendsDomain (reduceType (c 0).2 (hδ 0) L) D := ⟨hD.visible, hD.restrict⟩
    exact hR.realizesSome_limit hcons (limitOfChain_eval_pos hR δ hδ ht) 0
      (fun q' hq' => hq') ((hmod 0).genSat t _ heval D hD0)
  · -- (4)(a)(ii) prescribed `−∞`-pattern: served at a label-fixing stage
    intro n t p hp' D hD q' hq' hext
    obtain ⟨ht, rfl⟩ := hR.exists_eq_limit hp'
    set L := StageType.limitOfChain (hR.isReduceChain_choose ht) δ hδ with hLdef
    obtain ⟨i₀, hi₀⟩ := StageType.exists_truncExt_label_id hc hcof L
    have hred := StageType.reduceType_limitOfChain (hR.isReduceChain_choose ht) δ hδ i₀
    have heval : (R i₀).eval t = some (reduceType (c i₀).2 (hδ i₀) L) := by
      rw [hred]; exact (ht i₀).choose_spec
    have hD0 : ExtendsDomain (reduceType (c i₀).2 (hδ i₀) L) D := ⟨hD.visible, hD.restrict⟩
    have hext0 : ∀ d, q' (hD0.cellOf d) = (reduceType (c i₀).2 (hδ i₀) L).label d := by
      intro d
      change q' (hD0.cellOf d) = truncExt (c i₀).1 (L.label d)
      rw [hi₀ d]
      exact hext d
    refine hR.realizesSome_limit hcons (limitOfChain_eval_pos hR δ hδ ht) i₀ ?_
      ((hmod i₀).bottomPattern t _ heval D hD0 q' hq' hext0)
    rintro q'' ⟨hsch, hpat⟩
    refine ⟨hsch, fun Θ => ?_⟩
    exact truncExt_eq_bot_iff.symm.trans (hpat Θ)
  · -- (4)(b) uniformity: served at a stage above `γ`, where the band `[γ, γ+ω)` is fixed
    intro n t p hp' γ hγ hγδ
    obtain ⟨ht, rfl⟩ := hR.exists_eq_limit hp'
    set L := StageType.limitOfChain (hR.isReduceChain_choose ht) δ hδ with hLdef
    obtain ⟨i₁, hi₁⟩ := hcof γ hγδ
    have hred := StageType.reduceType_limitOfChain (hR.isReduceChain_choose ht) δ hδ i₁
    have heval : (R i₁).eval t = some (reduceType (c i₁).2 (hδ i₁) L) := by
      rw [hred]; exact (ht i₁).choose_spec
    refine hR.realizesSome_limit hcons (limitOfChain_eval_pos hR δ hδ ht) i₁ ?_
      ((hmod i₁).uniformity t _ heval γ hγ hi₁)
    rintro q'' ⟨Sig, h1, h2⟩
    have h1' : ofOrd γ ≤ truncExt (c i₁).1 (q''.label Sig) := h1
    have h2' : truncExt (c i₁).1 (q''.label Sig) < ofOrd (γ + Ordinal.omega0) := h2
    have hne : truncExt (c i₁).1 (q''.label Sig) ≠ ⊤ := ne_top_of_lt h2'
    have hlt : q''.label Sig < ofOrd (c i₁).1 := by
      by_contra hle
      exact hne (truncExt_eq_top_of_ge (not_lt.mp hle))
    rw [truncExt_id_of_lt hlt] at h1' h2'
    exact ⟨Sig, h1', h2'⟩
  · -- (4)(c) high-grade dominance: served at a stage above `γ`; truncation only raises labels
    intro n t p hp' γ hγδ
    obtain ⟨ht, rfl⟩ := hR.exists_eq_limit hp'
    set L := StageType.limitOfChain (hR.isReduceChain_choose ht) δ hδ with hLdef
    obtain ⟨i₁, hi₁⟩ := hcof γ hγδ
    have hred := StageType.reduceType_limitOfChain (hR.isReduceChain_choose ht) δ hδ i₁
    have heval : (R i₁).eval t = some (reduceType (c i₁).2 (hδ i₁) L) := by
      rw [hred]; exact (ht i₁).choose_spec
    refine hR.realizesSome_limit hcons (limitOfChain_eval_pos hR δ hδ ht) i₁ ?_
      ((hmod i₁).highGradeDominance t _ heval γ hi₁)
    rintro q'' ⟨Sig, hg, hl⟩
    refine ⟨Sig, hg, ?_⟩
    have hl' : ofOrd γ < truncExt (c i₁).1 (q''.label Sig) := hl
    rcases lt_or_ge (q''.label Sig) (ofOrd (c i₁).1) with hlt | hge
    · rwa [truncExt_id_of_lt hlt] at hl'
    · exact lt_of_lt_of_le (ofOrd_lt_ofOrd.mpr hi₁) hge

end KnightRealization

end VaughtConjecture.Knight

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.Rank
section _Consolidated_002

/-! # Knight's stopping rank along the canonical block levels

The Knight façade of `Approximation/Rank.lean` (issue #70): the generic intrinsic
prolongability-through-a-block predicate and stopping rank, instantiated at

* the tower `knightTower` over the limit stages;
* the target class `C := IsModel` (Def. 3.2.1; `KnightRealization.IsModelClass`) — the rank
  measures **certified** prolongation through actual models (`ProlongsToIn IsModel`,
  `ProlongsToClassIn IsModel`, #111), never raw `ProlongsTo`;
* the schedule `blockStage ξ := ⟨blockLevel ξ, _⟩ : LimitStage`, the canonical block levels
  `ω + ω·ξ` of `Knight/Value.lean` (monotone — indeed strictly — by `blockLevel_strictMono`).

Reduct-closure of the target class is the strict model-reduction theorem `IsModel.reduct`
(#101/#112, `Knight/ReductModel.lean`), proved for arbitrary models, so downward closure of
`KnightRealization.ProlongsThroughBlock` is **unconditional** (`prolongsThroughBlock_mono`) —
no receipt, no selected history.

**Endpoint convention** (the `ξ = 0` sanity lemma `prolongsThroughBlock_zero_iff`,
`not_prolongsThroughBlock_zero_iff`): block `ξ` has *terminal level* `blockLevel ξ` and *failed
target* `blockLevel (ξ + 1) = blockLevel ξ + ω`; sources are models of `S^ω`, i.e. live at
`blockStage 0` (`blockStage_zero : blockStage 0 = ⟨ω, _⟩`), and
`¬ ProlongsThroughBlock R 0 ↔ NoProlongationToIn IsModel (blockStage 0 ≤ blockStage 1)` — from
`ω` to `ω + ω` (`blockStage_one_toOrdinal`) — is Knight-VC's `FailsAtAlphaOmega` at `α = ω`.

**Guard.**  `stopRank` is `sInf` of the failure set, so `sInf ∅ = 0`: it is a genuine first
failed block only under `HasFailure` (`stopRank_mem`, `prolongsThroughBlock_iff_lt_stopRank`,
`stopRank_eq_zero_iff`).  `HasFailure` is **termination** (a failure exists); the counting
kernel additionally needs `stopRank R < ω₁` (totality).  That every model of `S^ω` has a
countable failure — both facts — is the theorem of the history / linked-stop layer (#30/#31),
not assumed here.
`stopLevel R := blockLevel (stopRank R)` is the *terminal* level of the stopping block
(TERMINOLOGY: stopping index / stopping level), not the failed target.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower Value

universe w

namespace KnightRealization

variable {M : Type w}

/-- The model class is closed under reduction (`IsModel.reduct`, #101/#112): the reduct-closure
hypothesis of the generic layer, discharged once for Knight. -/
theorem isModelClass_reduct {δ δ' : LimitStage} (h : δ ≤ δ') {N : Type w}
    (R' : KnightRealization δ' N) (hR' : IsModelClass R') : IsModelClass (R'.reduct h) :=
  hR'.reduct h

/-! ### Prolongation through a block -/

/-- A model of `S^ω` (a realization at `blockStage 0`) **prolongs through block `ξ`**: it
prolongs, through actual models, to the failed target `blockStage (ξ + 1)` of block `ξ`
(terminal level `blockStage ξ`).  Intrinsic — defined from `ProlongsToIn IsModel`, not from a
selected history. -/
def ProlongsThroughBlock (R : KnightRealization (blockStage 0) M) (ξ : Ordinal.{0}) : Prop :=
  Realization.ProlongsThroughBlock IsModelClass blockStage blockStage_mono R ξ

theorem prolongsThroughBlock_iff (R : KnightRealization (blockStage 0) M) (ξ : Ordinal.{0})
    (h : blockStage 0 ≤ blockStage (ξ + 1)) :
    R.ProlongsThroughBlock ξ ↔ R.ProlongsToIn IsModelClass h := Iff.rfl

/-- **Endpoint sanity lemma**: through block `0` means certified prolongation from the terminal
level `blockStage 0` (`= ω`) to the failed target `blockStage 1` (`= ω + ω`). -/
theorem prolongsThroughBlock_zero_iff (R : KnightRealization (blockStage 0) M) :
    R.ProlongsThroughBlock 0 ↔
      R.ProlongsToIn IsModelClass (blockStage_mono (zero_le : (0 : Ordinal.{0}) ≤ 1)) :=
  Realization.prolongsThroughBlock_zero_iff R

/-- **Knight-VC's `FailsAtAlphaOmega` at `α = ω`**: failure at block `0` is no model prolongation
from `ω` to `ω + ω`. -/
theorem not_prolongsThroughBlock_zero_iff (R : KnightRealization (blockStage 0) M) :
    ¬ R.ProlongsThroughBlock 0 ↔
      R.NoProlongationToIn IsModelClass (blockStage_mono (zero_le : (0 : Ordinal.{0}) ≤ 1)) :=
  Realization.not_prolongsThroughBlock_zero_iff R

/-- **Unconditional downward closure** (reduct-closure of `IsModel` is `IsModel.reduct`). -/
theorem prolongsThroughBlock_mono {R : KnightRealization (blockStage 0) M}
    {ξ η : Ordinal.{0}} (hηξ : η ≤ ξ) (h : R.ProlongsThroughBlock ξ) :
    R.ProlongsThroughBlock η :=
  Realization.ProlongsThroughBlock.mono isModelClass_reduct hηξ h

theorem not_prolongsThroughBlock_of_le {R : KnightRealization (blockStage 0) M}
    {ξ η : Ordinal.{0}} (hηξ : η ≤ ξ) (h : ¬ R.ProlongsThroughBlock η) :
    ¬ R.ProlongsThroughBlock ξ :=
  fun h' => h (prolongsThroughBlock_mono hηξ h')

theorem IsIso.prolongsThroughBlock_iff {N : Type w} {R : KnightRealization (blockStage 0) M}
    {R₂ : KnightRealization (blockStage 0) N} {e : M ≃ N} (hi : R.IsIso R₂ e)
    (ξ : Ordinal.{0}) : R.ProlongsThroughBlock ξ ↔ R₂.ProlongsThroughBlock ξ :=
  Realization.IsIso.prolongsThroughBlock_iff hi ξ

theorem prolongsThroughBlock_iff_of_iso {N : Type w} {R : KnightRealization (blockStage 0) M}
    {R₂ : KnightRealization (blockStage 0) N} (h : Nonempty (R.Iso R₂)) (ξ : Ordinal.{0}) :
    R.ProlongsThroughBlock ξ ↔ R₂.ProlongsThroughBlock ξ :=
  Realization.prolongsThroughBlock_iff_of_iso h ξ

/-- Prolongation through block `ξ` of an **isomorphism class of stage-`ω` realizations with
model-certified prolongation targets** (lift of the certified `ProlongsToClassIn IsModel`;
`IsModelClass` constrains the target, not the source — the quotient contains all stage-`ω`
realizations; restricting/transporting to `knightModelSetoid` and the sentence-model quotient
is #77). -/
def ProlongsThroughBlockClass (q : Quotient (Realization.isoSetoid knightTower (blockStage 0) M))
    (ξ : Ordinal.{0}) : Prop :=
  Realization.ProlongsThroughBlockClass IsModelClass blockStage blockStage_mono q ξ

@[simp]
theorem prolongsThroughBlockClass_mk (R : KnightRealization (blockStage 0) M) (ξ : Ordinal.{0}) :
    ProlongsThroughBlockClass (Quotient.mk _ R) ξ ↔ R.ProlongsThroughBlock ξ := Iff.rfl

theorem ProlongsThroughBlockClass.mono
    {q : Quotient (Realization.isoSetoid knightTower (blockStage 0) M)} {ξ η : Ordinal.{0}}
    (hηξ : η ≤ ξ) (h : ProlongsThroughBlockClass q ξ) : ProlongsThroughBlockClass q η :=
  Realization.ProlongsThroughBlockClass.mono isModelClass_reduct hηξ h

/-! ### The stopping rank -/

/-- `R` **has a failure**: some block is not prolonged through.  Totality (every model of `S^ω`
has a failure below `ω₁`) is #30/#31's theorem. -/
def HasFailure (R : KnightRealization (blockStage 0) M) : Prop :=
  Realization.HasFailure IsModelClass blockStage blockStage_mono R

/-- The **stopping rank** (stopping index) of a model of `S^ω`: the least block it does not
prolong through, `sInf {ξ | ¬ R.ProlongsThroughBlock ξ}`.  Caveat: `sInf ∅ = 0`, so without
`HasFailure` the value `0` carries no information; under `HasFailure` it is the first failed
block (`stopRank_mem`, `prolongsThroughBlock_iff_lt_stopRank`).  Its terminal level is
`stopLevel R = blockLevel (stopRank R)`; its failed target is `blockLevel (stopRank R + 1)`. -/
noncomputable def stopRank (R : KnightRealization (blockStage 0) M) : Ordinal.{0} :=
  Realization.stopRank IsModelClass blockStage blockStage_mono R

/-- The **stopping level**: the terminal level `ω + ω · stopRank R` of the stopping block (where
a terminal witness lives), not the failed target `stopLevel R + ω`. -/
noncomputable def stopLevel (R : KnightRealization (blockStage 0) M) : Ordinal.{0} :=
  blockLevel (stopRank R)

theorem stopLevel_def (R : KnightRealization (blockStage 0) M) :
    stopLevel R = Ordinal.omega0 + Ordinal.omega0 * stopRank R := rfl

theorem stopRank_le_of_not {R : KnightRealization (blockStage 0) M} {ξ : Ordinal.{0}}
    (h : ¬ R.ProlongsThroughBlock ξ) : stopRank R ≤ ξ :=
  Realization.stopRank_le_of_not h

/-- Under `HasFailure`, `R` fails at its stopping rank. -/
theorem stopRank_mem {R : KnightRealization (blockStage 0) M} (h : HasFailure R) :
    ¬ R.ProlongsThroughBlock (stopRank R) :=
  Realization.stopRank_mem h

theorem prolongsThroughBlock_of_lt_stopRank {R : KnightRealization (blockStage 0) M}
    {ξ : Ordinal.{0}} (h : ξ < stopRank R) : R.ProlongsThroughBlock ξ :=
  Realization.prolongsThroughBlock_of_lt_stopRank h

/-- **First-failure characterisation** under `HasFailure` (downward closure is unconditional). -/
theorem prolongsThroughBlock_iff_lt_stopRank {R : KnightRealization (blockStage 0) M}
    (hR : HasFailure R) (ξ : Ordinal.{0}) : R.ProlongsThroughBlock ξ ↔ ξ < stopRank R :=
  Realization.prolongsThroughBlock_iff_lt_stopRank isModelClass_reduct hR ξ

theorem not_prolongsThroughBlock_iff_stopRank_le {R : KnightRealization (blockStage 0) M}
    (hR : HasFailure R) (ξ : Ordinal.{0}) : ¬ R.ProlongsThroughBlock ξ ↔ stopRank R ≤ ξ :=
  Realization.not_prolongsThroughBlock_iff_stopRank_le isModelClass_reduct hR ξ

/-- Under `HasFailure`, rank `0` is failure at block `0`: no model prolongation from `ω` to
`ω + ω` (`FailsAtAlphaOmega`). -/
theorem stopRank_eq_zero_iff {R : KnightRealization (blockStage 0) M} (hR : HasFailure R) :
    stopRank R = 0 ↔ ¬ R.ProlongsThroughBlock 0 :=
  Realization.stopRank_eq_zero_iff hR

theorem stopRank_eq_zero_of_not_hasFailure {R : KnightRealization (blockStage 0) M}
    (h : ¬ HasFailure R) : stopRank R = 0 :=
  Realization.stopRank_eq_zero_of_not_hasFailure h

theorem HasFailure.of_stopRank_pos {R : KnightRealization (blockStage 0) M}
    (h : 0 < stopRank R) : HasFailure R :=
  Realization.HasFailure.of_stopRank_pos h

/-! ### Isomorphism invariance and the class rank -/

theorem IsIso.hasFailure_iff {N : Type w} {R : KnightRealization (blockStage 0) M}
    {R₂ : KnightRealization (blockStage 0) N} {e : M ≃ N} (hi : R.IsIso R₂ e) :
    HasFailure R ↔ HasFailure R₂ :=
  Realization.IsIso.hasFailure_iff hi

/-- **The stopping rank is an isomorphism invariant** (unconditional). -/
theorem IsIso.stopRank_eq {N : Type w} {R : KnightRealization (blockStage 0) M}
    {R₂ : KnightRealization (blockStage 0) N} {e : M ≃ N} (hi : R.IsIso R₂ e) :
    stopRank R = stopRank R₂ :=
  Realization.IsIso.stopRank_eq hi

theorem stopRank_eq_of_iso {N : Type w} {R : KnightRealization (blockStage 0) M}
    {R₂ : KnightRealization (blockStage 0) N} (h : Nonempty (R.Iso R₂)) :
    stopRank R = stopRank R₂ :=
  Realization.stopRank_eq_of_iso h

theorem stopLevel_eq_of_iso {N : Type w} {R : KnightRealization (blockStage 0) M}
    {R₂ : KnightRealization (blockStage 0) N} (h : Nonempty (R.Iso R₂)) :
    stopLevel R = stopLevel R₂ :=
  congrArg blockLevel (stopRank_eq_of_iso h)

/-- Termination (`HasFailure`) on isomorphism classes of stage-`ω` realizations with
model-certified prolongation targets. -/
def HasFailureClass (q : Quotient (Realization.isoSetoid knightTower (blockStage 0) M)) : Prop :=
  Realization.HasFailureClass IsModelClass blockStage blockStage_mono q

@[simp]
theorem hasFailureClass_mk (R : KnightRealization (blockStage 0) M) :
    HasFailureClass (Quotient.mk _ R) ↔ HasFailure R := Iff.rfl

/-- The **stopping rank of an isomorphism class of stage-`ω` realizations with model-certified
prolongation targets** — the rank the counting kernel consumes once the `stopRank < ω₁` bound
(totality) and countable fibres are supplied (#30/#31; #77 transports the `< ω₁` theorem, not
merely `HasFailure`). -/
noncomputable def stopRankClass
    (q : Quotient (Realization.isoSetoid knightTower (blockStage 0) M)) : Ordinal.{0} :=
  Realization.stopRankClass IsModelClass blockStage blockStage_mono q

@[simp]
theorem stopRankClass_mk (R : KnightRealization (blockStage 0) M) :
    stopRankClass (Quotient.mk _ R) = stopRank R := rfl

theorem prolongsThroughBlockClass_iff_lt_stopRankClass
    {q : Quotient (Realization.isoSetoid knightTower (blockStage 0) M)} (hq : HasFailureClass q)
    (ξ : Ordinal.{0}) : ProlongsThroughBlockClass q ξ ↔ ξ < stopRankClass q :=
  Realization.prolongsThroughBlockClass_iff_lt_stopRankClass isModelClass_reduct hq ξ

end KnightRealization

end VaughtConjecture.Knight

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.BlockGeometry
section _Consolidated_003

/-! # Block geometry: compatibility import

The elementary schedule and comparison lemmas live in `BlockStages`. This old
entry point also reexports `Rank`, preserving its historical import interface.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/
@[expose] public section

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.CofinalEnumeration
section _Consolidated_004

/-! # Cofinal enumeration of countable limits

The `ℕ`-indexed cofinal-sequence machinery for countable limit ordinals — enumeration below
`ω₁`, running maxima, cofinality, and its descent to block levels.  Extracted from
`LimitRankSupply.lean` so that the rank spine (intrinsic termination, the canonical stop
witness, the canonical tower) can assemble countable limits without the receipt cone.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower

universe w

/-! ### An `ℕ`-indexed cofinal sequence in a countable limit ordinal -/

/-- **Enumeration of a countable ordinal**: below `ω₁`, the ordinals `< γ` are the range
of an `ℕ`-indexed sequence (surjective enumeration of `Set.Iio γ`; countable choice
only). -/
theorem exists_nat_enum_lt {γ : Ordinal.{0}} (hγ₁ : γ < (Cardinal.aleph 1).ord)
    (h0 : 0 < γ) :
    ∃ g : ℕ → Ordinal.{0}, (∀ n, g n < γ) ∧ ∀ ξ, ξ < γ → ∃ n, g n = ξ := by
  have hcard : γ.card ≤ Cardinal.aleph0 :=
    Cardinal.lt_aleph_one_iff.mp (Cardinal.lt_ord.mp hγ₁)
  have hmk : Cardinal.mk (Set.Iio γ) ≤ Cardinal.aleph0 := by
    rw [Ordinal.cardinalMk_Iio]
    exact Cardinal.lift_le_aleph0.mpr hcard
  have : Countable (Set.Iio γ) := Cardinal.mk_le_aleph0_iff.mp hmk
  have : Nonempty (Set.Iio γ) := ⟨⟨0, h0⟩⟩
  obtain ⟨f, hf⟩ := exists_surjective_nat (Set.Iio γ)
  refine ⟨fun n => (f n).1, fun n => (f n).2, fun ξ hξ => ?_⟩
  obtain ⟨n, hn⟩ := hf ⟨ξ, hξ⟩
  exact ⟨n, congrArg Subtype.val hn⟩

/-- The running-maxima cofinal sequence over an enumeration `g`, with DEFINITIONAL base
`β` (`cofSeq β g 0` reduces to `β`, so the recursion state at index `0` is the base
model with no stage transport — the `succLadder`/`omegaLadder` discipline of
`Knight/ReceiptSupply.lean`). -/
noncomputable def cofSeq (β : Ordinal.{0}) (g : ℕ → Ordinal.{0}) : ℕ → Ordinal.{0}
  | 0 => β
  | n + 1 => max (cofSeq β g n) (g n)

theorem cofSeq_le_succ (β : Ordinal.{0}) (g : ℕ → Ordinal.{0}) (n : ℕ) :
    cofSeq β g n ≤ cofSeq β g (n + 1) :=
  le_max_left _ _

theorem cofSeq_monotone (β : Ordinal.{0}) (g : ℕ → Ordinal.{0}) :
    Monotone (cofSeq β g) :=
  monotone_nat_of_le_succ (cofSeq_le_succ β g)

theorem le_cofSeq (β : Ordinal.{0}) (g : ℕ → Ordinal.{0}) (n : ℕ) : β ≤ cofSeq β g n :=
  cofSeq_monotone β g (Nat.zero_le n)

theorem cofSeq_lt {β γ : Ordinal.{0}} (hβ : β < γ) {g : ℕ → Ordinal.{0}}
    (hg : ∀ n, g n < γ) (n : ℕ) : cofSeq β g n < γ := by
  induction n with
  | zero => exact hβ
  | succ n ih => exact max_lt ih (hg n)

/-- **Cofinality of the running maxima in a limit**: every `ξ < γ` is strictly below
some `cofSeq β g n` — the successor `ξ + 1` is again `< γ` (limit), hence enumerated,
hence dominated by the next running maximum. -/
theorem lt_cofSeq {β γ : Ordinal.{0}} (hlim : Order.IsSuccLimit γ)
    {g : ℕ → Ordinal.{0}} (hg : ∀ ξ, ξ < γ → ∃ n, g n = ξ) {ξ : Ordinal.{0}}
    (hξ : ξ < γ) : ∃ n, ξ < cofSeq β g n := by
  have hξ1 : ξ + 1 < γ := by
    have := hlim.succ_lt hξ
    rwa [Order.succ_eq_add_one] at this
  obtain ⟨n, hn⟩ := hg (ξ + 1) hξ1
  exact ⟨n + 1, lt_of_lt_of_le (lt_add_one ξ) (hn ▸ le_max_right (cofSeq β g n) (g n))⟩

/-- **Cofinality descends to the block levels**: the levels `blockLevel ξ = ω + ω·ξ` of
a sequence cofinal in the limit `γ` are cofinal in `blockLevel γ` (the computation of
`exists_add_mul_natCast_lt`, at an arbitrary cofinal family). -/
theorem exists_lt_blockStage_of_cofinal {γ : Ordinal.{0}} (hlim : Order.IsSuccLimit γ)
    {c : ℕ → Ordinal.{0}} (hcof : ∀ ξ, ξ < γ → ∃ n, ξ < c n) {ξ' : Ordinal.{0}}
    (hξ' : ξ' < (blockStage γ).1) : ∃ n, ξ' < (blockStage (c n)).1 := by
  by_cases h0 : ξ' < Ordinal.omega0
  · exact ⟨0, h0.trans_le (le_add_right le_rfl)⟩
  · rw [not_lt] at h0
    have hsub : Ordinal.omega0 + (ξ' - Ordinal.omega0) = ξ' :=
      Ordinal.add_sub_cancel_of_le h0
    have hlt : ξ' - Ordinal.omega0 < Ordinal.omega0 * γ := by
      rw [← hsub] at hξ'
      exact (add_lt_add_iff_left _).mp hξ'
    obtain ⟨x, hx, hltx⟩ := (Ordinal.lt_mul_iff_of_isSuccLimit hlim).mp hlt
    obtain ⟨n, hn⟩ := hcof x hx
    refine ⟨n, ?_⟩
    rw [← hsub]
    exact (add_lt_add_iff_left _).mpr (hltx.trans_le (mul_le_mul_right hn.le Ordinal.omega0))

end VaughtConjecture.Knight

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.ModelBookkeeping
section _Consolidated_005

/-! # Automatic model bookkeeping: limit determination, empty evaluation, the zero-band cell

Three facts every consumer of the terminal interface can take for free:

* `KnightRealization.eq_of_forall_reduct_eq` — realizations at a limit stage are determined
  by their reducts along any countable cofinal chain (the realization-level wrapper of
  `StageType.eq_of_forall_reduceType_eq`; the block-indexed form is
  `eq_of_reduct_eq_of_forall_lt` in `ExpansionRigidity`);
* `KnightRealization.exists_eval_empty_at` — every model at any stage labels the empty tuple
  (stage-generic; the adapter the pair-local terminal-code draft needs at the empty root);
* `IsModel.exists_realized_zeroBand_cell` — every block-stage model realizes a cell whose
  label lies in the zero band `[0, ω)`: core clause (3) of the finite-core classification is
  automatic from Uniformity at `0`.

Construction-private (not root-exported).  Reviewer probe (2026-09-03), graduated.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower KnightRealization

namespace KnightRealization

variable {M : Type*} {c : ℕ → LimitStage} {δ : LimitStage}

/-- Realizations at a limit are determined by their reducts along any countable cofinal
chain.  This is the realization-level wrapper needed by an expansion-rigidity induction. -/
theorem eq_of_forall_reduct_eq (hδ : ∀ i, c i ≤ δ)
    (hcof : ∀ γ : Ordinal.{0}, γ < δ.1 → ∃ i, γ < (c i).1)
    {R₁ R₂ : KnightRealization δ M}
    (h : ∀ i, R₁.reduct (hδ i) = R₂.reduct (hδ i)) : R₁ = R₂ := by
  refine Realization.ext fun {n} t => ?_
  cases h₁ : R₁.eval t with
  | none =>
      cases h₂ : R₂.eval t with
      | none => rfl
      | some q₂ =>
          have he := congrArg (fun R : KnightRealization (c 0) M => R.eval t) (h 0)
          simp only [Realization.reduct_eval, h₁, h₂, Option.map_none,
            Option.map_some] at he
          cases he
  | some q₁ =>
      cases h₂ : R₂.eval t with
      | none =>
          have he := congrArg (fun R : KnightRealization (c 0) M => R.eval t) (h 0)
          simp only [Realization.reduct_eval, h₁, h₂, Option.map_none,
            Option.map_some] at he
          cases he
      | some q₂ =>
          have heq : ∀ i, reduceType (c i).2 (hδ i) q₁ =
              reduceType (c i).2 (hδ i) q₂ := by
            intro i
            have he := congrArg (fun R : KnightRealization (c i) M => R.eval t) (h i)
            simp only [Realization.reduct_eval, h₁, h₂, Option.map_some,
              Option.some.injEq] at he
            change reduceType (c i).2 (hδ i) q₁ = reduceType (c i).2 (hδ i) q₂ at he
            exact he
          exact congrArg some (StageType.eq_of_forall_reduceType_eq hδ hcof heq)

end KnightRealization

namespace KnightRealization

variable {rho : Ordinal.{0}} {M : Type*}

/-- Core clause (3) is automatic for every block-stage model: Uniformity at the
zero band supplies an actually realized cell with finite ordinal value. -/
theorem IsModel.exists_realized_zeroBand_cell
    {R : KnightRealization (blockStage rho) M} (hR : R.IsModel) :
    ∃ (n : ℕ) (t : Fin n ↪ M) (q : S (blockStage rho).1 n)
      (d : Cell q.scheme.scheme),
      R.eval t = some q ∧ q.label d ∈ band 0 := by
  have hpos : (0 : Ordinal.{0}) < (blockStage rho).1 :=
    Ordinal.omega0_pos.trans_le
      (by simpa [blockStage_zero] using
        (show (blockStage 0).1 ≤ (blockStage rho).1 from blockStage_zero_le rho))
  obtain ⟨s, hs⟩ := hR.exists_slot_mem_band 0 (Or.inl rfl) hpos
  rcases s with ⟨n, t, d⟩
  change slotValue (R.eval t) d ∈ band 0 at hs
  generalize he : R.eval t = o at d hs
  cases o with
  | none =>
      exact d.elim
  | some q =>
      exact ⟨n, t, q, d, he, hs⟩

end KnightRealization

end VaughtConjecture.Knight

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.RootedPotentialIso
section _Consolidated_006

/-! # Root-preserving isomorphisms from potential isomorphisms

For a member pair `(a, b)` of a potential isomorphism `P`, the tails `(c, d)` such that
`(a ⧺ c, b ⧺ d) ∈ P` form a potential isomorphism in the original language. The pinned
library's `PotentialIso.countable_toEquiv_graph` returns an isomorphism whose every graph pair
occurs in one of these tails. For a root coordinate `a i`, its occurrence in a tail is equal
to the corresponding root coordinate in the concatenated tuple; atomic equality forces its
image to be `b i`. No named predicates or expanded structures are needed.

Roots are arbitrary tuples, so repeated coordinates and the empty root require no separate
construction. The root must belong to the given family; this does not assert extension of
an arbitrary finite partial isomorphism.

This module carries no chart-chain vocabulary: the fair-chain adapters stay in
`Knight/RootedKarp.lean`, and the direct selected-chart consumer
(`Knight/SelectedCommonCharts.lean`) imports this module without the chain module.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open FirstOrder Language Structure TypeTower

universe u v w w'

/-! ## Rooted tail families in the original language -/

section Generic

variable {L : Language.{u, v}} [L.IsRelational]
variable {M : Type w} {N : Type w'} [L.Structure M] [L.Structure N]

/-- The potential isomorphism rooted at a member pair `(a, b)`, in the original language:
the tails whose concatenation with the root belongs to the family. No closure of the original
family under restrictions or reindexing is assumed. -/
noncomputable def rootedPotentialIso (P : PotentialIso L M N) {k : ℕ} {a : Fin k → M}
    {b : Fin k → N} (hab : (⟨k, a, b⟩ : Σ n : ℕ, (Fin n → M) × (Fin n → N)) ∈ P.family) :
    PotentialIso L M N :=
  PotentialIso.ofExtensionFamily
    (fun n c d => (⟨k + n, Fin.append a c, Fin.append b d⟩ :
      Σ n : ℕ, (Fin n → M) × (Fin n → N)) ∈ P.family)
    (by rw [Fin.append_elim0, Fin.append_elim0]; exact hab)
    (fun h => by
      simpa only [Function.comp_def, Fin.append_right] using
        (P.compatible _ h).relabel (Fin.natAdd k))
    (fun h m => by
      obtain ⟨n', hn'⟩ := P.forth _ h m
      exact ⟨n', by rw [Fin.append_snoc, Fin.append_snoc]; exact hn'⟩)
    (fun h n' => by
      obtain ⟨m, hm⟩ := P.back _ h n'
      exact ⟨m, by rw [Fin.append_snoc, Fin.append_snoc]; exact hm⟩)

/-- **Root-preserving countable back-and-forth.** On countable carriers, a potential
isomorphism yields an isomorphism extending any member pair literally. The graph specification
is applied to the rooted tail family, not directly to the original unrooted family. -/
theorem exists_equiv_of_mem {M N : Type w} [L.Structure M] [L.Structure N]
    [Countable M] [Countable N] (P : PotentialIso L M N) {k : ℕ} {a : Fin k → M}
    {b : Fin k → N} (hab : (⟨k, a, b⟩ : Σ n : ℕ, (Fin n → M) × (Fin n → N)) ∈ P.family) :
    ∃ e : M ≃[L] N, ∀ i, e (a i) = b i := by
  obtain ⟨e, he⟩ := (rootedPotentialIso P hab).countable_toEquiv_graph
  refine ⟨e, fun i => ?_⟩
  obtain ⟨p, hp, j, hj, hj'⟩ := he (a i)
  have hmem : (⟨k + p.1, Fin.append a p.2.1, Fin.append b p.2.2⟩ :
      Σ n : ℕ, (Fin n → M) × (Fin n → N)) ∈ P.family := hp
  have heq := P.compatible _ hmem (.eq (Fin.natAdd k j) (Fin.castAdd p.1 i))
  simp only [AtomicIdx.holds, Fin.append_right, Fin.append_left] at heq
  exact hj'.symm.trans (heq.mp hj)

end Generic

/-! ## The Knight-level consumers -/

section Knight

variable {α : LimitStage} {M N : Type w}
variable {R : KnightRealization α M} {R' : KnightRealization α N}

/-- The Karp bridge, root-preserving: on countable carriers a potential isomorphism of the stage
chart structures yields a realization isomorphism extending any member pair. -/
theorem exists_iso_of_potentialIso_mem [Countable M] [Countable N]
    (P : @PotentialIso (stageLang α) (stageLang.isRelational α) M N
      (stageStructureOf R) (stageStructureOf R'))
    {k : ℕ} {a : Fin k → M} {b : Fin k → N}
    (hab : (⟨k, a, b⟩ : Σ n : ℕ, (Fin n → M) × (Fin n → N)) ∈
      @PotentialIso.family (stageLang α) _ M N (stageStructureOf R) (stageStructureOf R') P) :
    ∃ e : R.Iso R', ∀ i, e.1 (a i) = b i := by
  let instM : (stageLang α).Structure M := stageStructureOf R
  let instN : (stageLang α).Structure N := stageStructureOf R'
  obtain ⟨e, he⟩ := exists_equiv_of_mem P hab
  exact ⟨⟨e.toEquiv, isIsoOfStageStructureEquiv e⟩, he⟩

/-- On countable carriers, a common-chart family with empty pair and one-point forth/back yields
a realization isomorphism extending any member pair. -/
theorem exists_iso_of_commonCharts_mem [Countable M] [Countable N]
    (hR : R.IsExactParentConsistent) (hR' : R'.IsExactParentConsistent)
    (family : Set (Σ n : ℕ, (Fin n → M) × (Fin n → N)))
    (empty_mem : (⟨0, Fin.elim0, Fin.elim0⟩ : Σ n : ℕ, (Fin n → M) × (Fin n → N)) ∈ family)
    (commonChart : ∀ x ∈ family, HasCommonChart R R' x.2.1 x.2.2)
    (forth : ∀ x ∈ family, ∀ m : M,
      ∃ n' : N, (⟨x.1 + 1, Fin.snoc x.2.1 m, Fin.snoc x.2.2 n'⟩ :
        Σ n : ℕ, (Fin n → M) × (Fin n → N)) ∈ family)
    (back : ∀ x ∈ family, ∀ n' : N,
      ∃ m : M, (⟨x.1 + 1, Fin.snoc x.2.1 m, Fin.snoc x.2.2 n'⟩ :
        Σ n : ℕ, (Fin n → M) × (Fin n → N)) ∈ family)
    {k : ℕ} {a : Fin k → M} {b : Fin k → N}
    (hab : (⟨k, a, b⟩ : Σ n : ℕ, (Fin n → M) × (Fin n → N)) ∈ family) :
    ∃ e : R.Iso R', ∀ i, e.1 (a i) = b i :=
  exists_iso_of_potentialIso_mem
    (potentialIsoOfCommonCharts hR hR' family empty_mem commonChart forth back) hab

end Knight

end VaughtConjecture.Knight

end

end _Consolidated_006

-- Source: VaughtConjecture.Knight.RoundedMeetCarrier
section _Consolidated_007

/-! # The finite carrier for a rounded-meet one-point extension

Use the duplicated plan, copy every old cell at every fresh visible scope
with the same folded scope, and add the grade-`K` term and a mute apex.
The old cells occur first and their face restriction is literally unchanged.
Multiplicity at old indices is retained. Completeness is proved from old
completeness, not assumed of the new carrier.

This file constructs geometry and occurrences only. The intended rows are
described by `RoundedMeetRow`; their installation and whole-scheme legality
remain separate obligations.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.RoundedMeetCarrier

open AmalgamationPlan

variable {n : ℕ}

def pointMap : Option (Fin n) ↪ Fin (n + 1) := finSuccEquivLast.symm.toEmbedding

@[simp] theorem pointMap_some (a : Fin n) : pointMap (some a) = Fin.castSuccEmb a :=
  finSuccEquivLast_symm_some a

@[simp] theorem pointMap_none : pointMap (none : Option (Fin n)) = Fin.last n :=
  finSuccEquivLast_symm_none

def fold (v : Fin n) (a : Fin (n + 1)) : Fin n :=
  DuplicationPlan.fold v (finSuccEquivLast a)

@[simp] theorem fold_pointMap (v : Fin n) (a : Option (Fin n)) :
    fold v (pointMap a) = DuplicationPlan.fold v a := by
  simp [fold, pointMap]

@[simp] theorem fold_castSucc (v a : Fin n) : fold v (Fin.castSuccEmb a) = a := by
  change DuplicationPlan.fold v (finSuccEquivLast (Fin.castSucc a)) = a
  simp [DuplicationPlan.fold]

def plan (v : Fin n) (P : Finset (Finset (Fin n))) : Finset (Finset (Fin (n + 1))) :=
  (DuplicationPlan.plan v Finset.univ P).image (Finset.image pointMap)

theorem domain_eq_univ : DuplicationPlan.domain (Finset.univ : Finset (Fin n)) = Finset.univ := by
  ext a
  cases a <;> simp [DuplicationPlan.domain, DuplicationPlan.old]

theorem pointMap_domain :
    (DuplicationPlan.domain (Finset.univ : Finset (Fin n))).image pointMap = Finset.univ := by
  rw [domain_eq_univ]
  exact Finset.image_univ_of_surjective finSuccEquivLast.symm.surjective

theorem isPlan {P : Finset (Finset (Fin n))} (hP : Plan.IsPlan Finset.univ P)
    (v : Fin n) (hv : Finset.univ.erase v ∈ P) : Plan.IsPlan Finset.univ (plan v P) := by
  have h := Plan.isPlan_image pointMap (DuplicationPlan.isPlan hP (Finset.mem_univ v) hv)
  rw [pointMap_domain] at h
  exact h

theorem image_old (B : Finset (Fin n)) :
    (B.image DuplicationPlan.old).image pointMap = B.image Fin.castSuccEmb := by
  simp [Finset.image_image, Function.comp_def]

theorem old_face_iff (v : Fin n) (P : Finset (Finset (Fin n))) (B : Finset (Fin n)) :
    B.image Fin.castSuccEmb ∈ plan v P ↔ B ∈ P := by
  rw [← image_old]
  constructor
  · intro h
    obtain ⟨S, hS, he⟩ := Finset.mem_image.mp h
    have he' := Finset.image_injective pointMap.injective he
    exact (DuplicationPlan.old_face_iff v Finset.univ P B).mp (he' ▸ hS)
  · intro h
    exact Finset.mem_image.mpr ⟨B.image DuplicationPlan.old,
      (DuplicationPlan.old_face_iff v Finset.univ P B).mpr h, rfl⟩

@[simp] theorem image_fold_pointMap (v : Fin n) (S : Finset (Option (Fin n))) :
    (S.image pointMap).image (fold v) = S.image (DuplicationPlan.fold v) := by
  simp [Finset.image_image, Function.comp_def]

theorem fold_univ (v : Fin n) : (Finset.univ : Finset (Fin (n + 1))).image (fold v) =
    Finset.univ := by
  rw [← pointMap_domain, image_fold_pointMap]
  exact DuplicationPlan.fold_domain (Finset.mem_univ v)

theorem fold_mem {P : Finset (Finset (Fin n))} (hP : Plan.IsPlan Finset.univ P)
    {v : Fin n} {B : Finset (Fin (n + 1))} (hB : B ∈ plan v P) : B.image (fold v) ∈ P := by
  by_cases hfull : B = Finset.univ
  · rw [hfull, fold_univ]
    exact hP.domain_mem
  · obtain ⟨S, hS, rfl⟩ := Finset.mem_image.mp hB
    rw [image_fold_pointMap]
    apply DuplicationPlan.fold_mem hS
    intro he
    exact hfull (he ▸ pointMap_domain)

theorem card_fold {P : Finset (Finset (Fin n))} {v : Fin n}
    {B : Finset (Fin (n + 1))} (hB : B ∈ plan v P) (hne : B ≠ Finset.univ) :
    (B.image (fold v)).card = B.card := by
  obtain ⟨S, hS, rfl⟩ := Finset.mem_image.mp hB
  have hS' : S ≠ DuplicationPlan.domain Finset.univ := fun he => hne (he ▸ pointMap_domain)
  rw [image_fold_pointMap, DuplicationPlan.card_fold hS hS',
    Finset.card_image_of_injective _ pointMap.injective]

variable (C : CellScheme (ι := Fin n) Finset.univ) (v : Fin n)
  (hv : Finset.univ.erase v ∈ C.plan) (K : ℕ) (hK0 : 0 < K) (hKn : K ≤ n)

def newFaces : Finset (Finset (Fin (n + 1))) := (plan v C.plan).filter (Fin.last n ∈ ·)

/-- One copy for each old cell, not just one representative per graded index. -/
abbrev Copy := {p : ↥(newFaces C v) × Cell C // C.scope p.2 = p.1.1.image (fold v)}

/-- `false` names the rounded-meet owner, `true` the mute highest-grade apex. -/
abbrev New := Copy C v ⊕ Bool

noncomputable def newCell : New C v → Finset (Fin (n + 1)) × ℕ
  | .inl p => (p.1.1.1, C.grade p.1.2)
  | .inr false => (Finset.univ, K)
  | .inr true => (Finset.univ, n + 1)

include hv hK0 hKn in
theorem newCell_mem (x : New C v) : newCell C v K x ∈ Plan.gradedPlan (plan v C.plan) := by
  rcases x with p | (_ | _)
  · apply Plan.mem_gradedPlan.mpr
    refine ⟨(Finset.mem_filter.mp p.1.1.2).1, C.grade_pos _, ?_⟩
    have h := C.grade_le_card_scope p.1.2
    rw [p.2] at h
    exact h.trans Finset.card_image_le
  · exact Plan.mem_gradedPlan.mpr ⟨(isPlan C.isPlan v hv).domain_mem, hK0,
      by simpa [newCell] using hKn.trans (Nat.le_succ n)⟩
  · exact Plan.mem_gradedPlan.mpr ⟨(isPlan C.isPlan v hv).domain_mem,
      Nat.zero_lt_succ _, by simp [newCell]⟩

theorem newCell_last (x : New C v) : Fin.last n ∈ (newCell C v K x).1 := by
  rcases x with p | (_ | _)
  · exact (Finset.mem_filter.mp p.1.1.2).2
  · exact Finset.mem_univ _
  · exact Finset.mem_univ _

noncomputable def scheme : CellScheme (ι := Fin (n + 1)) Finset.univ :=
  CellScheme.extendOneWith C (plan v C.plan) (isPlan C.isPlan v hv)
    (old_face_iff v C.plan) (newCell C v K) (newCell_mem C v hv K hK0 hKn)

theorem complete (hC : C.IsComplete) : (scheme C v hv K hK0 hKn).IsComplete := by
  apply CellScheme.IsComplete.extendOneWith hC
  rintro ⟨B, j⟩ hBJ hlast
  obtain ⟨hB, hj0, hjB⟩ := Plan.mem_gradedPlan.mp hBJ
  have hnew : B ∈ newFaces C v := Finset.mem_filter.mpr ⟨hB, hlast⟩
  by_cases hapex : B = Finset.univ ∧ j = n + 1
  · exact ⟨.inr true, by rw [hapex.1, hapex.2]; rfl⟩
  · have hjfold : j ≤ (B.image (fold v)).card := by
      by_cases hfull : B = Finset.univ
      · rw [hfull, fold_univ, Finset.card_univ, Fintype.card_fin]
        have hjne : j ≠ n + 1 := fun he => hapex ⟨hfull, he⟩
        rw [hfull, Finset.card_univ, Fintype.card_fin] at hjB
        omega
      · rw [card_fold hB hfull]
        exact hjB
    obtain ⟨c, hc⟩ := hC (B.image (fold v), j)
      (Plan.mem_gradedPlan.mpr ⟨fold_mem C.isPlan hB, hj0, hjfold⟩)
    refine ⟨.inl ⟨(⟨B, hnew⟩, c), congrArg Prod.fst hc⟩, ?_⟩
    change (B, C.grade c) = (B, j)
    have hg : C.grade c = j := congrArg Prod.snd hc
    rw [hg]

theorem old_visible : Finset.univ.image Fin.castSuccEmb ∈ (scheme C v hv K hK0 hKn).plan :=
  CellScheme.extendOneWith_visible

/-- The old cell scheme survives as a literal initial face, with its original ordering. -/
theorem restrict_old : (scheme C v hv K hK0 hKn).restrictFace Fin.castSuccEmb
    (old_visible C v hv K hK0 hKn) = C :=
  CellScheme.restrictFace_extendOneWith (newCell_last C v K)

def oldCell (c : Cell C) : Cell (scheme C v hv K hK0 hKn) :=
  Fin.castAdd (Fintype.card (New C v)) c

noncomputable def addedCell (x : New C v) : Cell (scheme C v hv K hK0 hKn) :=
  Fin.natAdd C.card ((Fintype.equivFin (New C v)) x)

@[simp] theorem oldCell_index (c : Cell C) :
    (scheme C v hv K hK0 hKn).cell (oldCell C v hv K hK0 hKn c) =
      ((C.scope c).image Fin.castSuccEmb, C.grade c) :=
  CellScheme.extendOneWith_cell_castAdd c

@[simp] theorem addedCell_index (x : New C v) :
    (scheme C v hv K hK0 hKn).cell (addedCell C v hv K hK0 hKn x) = newCell C v K x := by
  unfold addedCell scheme
  rw [CellScheme.extendOneWith_cell_natAdd, Equiv.symm_apply_apply]

theorem oldCell_injective : Function.Injective (oldCell C v hv K hK0 hKn) := by
  intro a b h
  have hval := congrArg Fin.val h
  exact Fin.ext hval

theorem addedCell_injective : Function.Injective (addedCell C v hv K hK0 hKn) := by
  intro a b h
  apply (Fintype.equivFin (New C v)).injective
  apply Fin.ext
  exact Nat.add_left_cancel (congrArg Fin.val h)

theorem oldCell_ne_added (c : Cell C) (x : New C v) :
    oldCell C v hv K hK0 hKn c ≠ addedCell C v hv K hK0 hKn x := by
  apply Fin.ne_of_val_ne
  simp only [oldCell, addedCell, Fin.val_castAdd, Fin.val_natAdd]
  have := c.isLt
  omega

/-- The new full-scope term cell. Its semantic value will be forced, not freely chosen. -/
noncomputable def term : Cell (scheme C v hv K hK0 hKn) :=
  addedCell C v hv K hK0 hKn (.inr false)

noncomputable def apex : Cell (scheme C v hv K hK0 hKn) :=
  addedCell C v hv K hK0 hKn (.inr true)

@[simp] theorem term_index : (scheme C v hv K hK0 hKn).cell (term C v hv K hK0 hKn) =
    (Finset.univ, K) := addedCell_index C v hv K hK0 hKn (.inr false)

@[simp] theorem apex_index : (scheme C v hv K hK0 hKn).cell (apex C v hv K hK0 hKn) =
    (Finset.univ, n + 1) := addedCell_index C v hv K hK0 hKn (.inr true)

include hK0 hKn in
/-- No nonempty old plan needs a supplied pivot for the complete carrier construction. -/
theorem exists_complete_carrier (hC : C.IsComplete) :
    ∃ (E : CellScheme (ι := Fin (n + 1)) Finset.univ)
      (hface : Finset.univ.image Fin.castSuccEmb ∈ E.plan),
      E.IsComplete ∧ E.restrictFace Fin.castSuccEmb hface = C ∧
      ∃ ρ z : Cell E, E.cell ρ = (Finset.univ, K) ∧ E.cell z = (Finset.univ, n + 1) := by
  have hn : 0 < n := hK0.trans_le hKn
  obtain ⟨w, _, hw⟩ := DuplicationPlan.exists_pivot C.isPlan
    (show (Finset.univ : Finset (Fin n)).Nonempty from ⟨⟨0, hn⟩, Finset.mem_univ _⟩)
  exact ⟨scheme C w hw K hK0 hKn, old_visible C w hw K hK0 hKn,
    complete C w hw K hK0 hKn hC, restrict_old C w hw K hK0 hKn,
    term C w hw K hK0 hKn, apex C w hw K hK0 hKn,
    term_index C w hw K hK0 hKn, apex_index C w hw K hK0 hKn⟩

end VaughtConjecture.Knight.RoundedMeetCarrier

end

end _Consolidated_007

-- Source: VaughtConjecture.Knight.SelectedCommonCharts
section _Consolidated_008

/-! # Root-preserving classification from selected good charts

Given a predicate `Good` on common source charts, one good seed, and the restricted one-step
supply (`RestrictedCommonChartStepSupply Good`), a tuple pair is *selected* when it is read from
one good containing chart along an arbitrary coordinate selection:

  `(a, b)` is selected iff `a = c.tuple₁ ∘ σ` and `b = c.tuple₂ ∘ σ` for a good chart `c`.

* `selectedChartFamily` — the selected pairs; a selection may repeat or omit coordinates, and
  its image need not be a visible face;
* `selectedChartFamily_empty_mem` / `selectedChartFamily_commonChart` — the empty selection from
  any good chart, and the containing chart as the common-chart certificate of every member;
* `selectedChartFamily_forth` / `selectedChartFamily_back` — one restricted supply step at the
  good containing chart `c` gives a good chart `c'`, an embedding `e`, and a coordinate `j` of
  the requested point; the enlarged pair is selected by `snoc (e ∘ σ) j`;
* `exists_iso_of_selectedCommonCharts` — the family is a potential isomorphism containing the
  seed (identity selection), so the rooted consumer (`exists_iso_of_commonCharts_mem`) gives an
  isomorphism carrying the seed's first tuple onto its second coordinatewise.
* `restrictedCommonChartStepSupply_true` — unrestricted supply is the case where every chart is
  good.

`Good` need not be closed under subtuples or faces: the good *containing* chart is kept as the
witness. No fair chain of charts is scheduled before the countable back-and-forth, so countability
is used only once, at the standard isomorphism extraction, and no `Nonempty` carrier hypothesis
is needed. This module imports neither `Knight/CommonChartChain.lean` nor
`Knight/RootedKarp.lean`; the latter keeps the historical chain adapters and the compatibility
signatures.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower

universe w

namespace KnightRealization

variable {M₁ M₂ : Type w}
variable {α : LimitStage}
variable {A₁ : KnightRealization α M₁} {A₂ : KnightRealization α M₂}

/-- The tuple pairs read from one good containing chart along a coordinate selection. The
selection may repeat or omit coordinates, and its image need not be a visible face. -/
def selectedChartFamily (Good : CommonChartNode (A₁ := A₁) (A₂ := A₂) → Prop) :
    Set (Σ n : ℕ, (Fin n → M₁) × (Fin n → M₂)) :=
  {x | ∃ nd, Good nd ∧ ∃ σ : Fin x.1 → Fin nd.arity,
    nd.tuple₁ ∘ σ = x.2.1 ∧ nd.tuple₂ ∘ σ = x.2.2}

/-- A good chart's own tuple pair is selected, by the identity selection. -/
theorem node_mem_selectedChartFamily {Good : CommonChartNode (A₁ := A₁) (A₂ := A₂) → Prop}
    {nd : CommonChartNode (A₁ := A₁) (A₂ := A₂)} (hnd : Good nd) :
    (⟨nd.arity, ⇑nd.tuple₁, ⇑nd.tuple₂⟩ : Σ n : ℕ, (Fin n → M₁) × (Fin n → M₂)) ∈
      selectedChartFamily Good :=
  ⟨nd, hnd, id, rfl, rfl⟩

/-- The empty pair is selected from any good chart, by the empty selection. -/
theorem selectedChartFamily_empty_mem
    {Good : CommonChartNode (A₁ := A₁) (A₂ := A₂) → Prop}
    {nd : CommonChartNode (A₁ := A₁) (A₂ := A₂)} (hnd : Good nd) :
    (⟨0, Fin.elim0, Fin.elim0⟩ : Σ n : ℕ, (Fin n → M₁) × (Fin n → M₂)) ∈
      selectedChartFamily Good :=
  ⟨nd, hnd, Fin.elim0, funext fun i => i.elim0, funext fun i => i.elim0⟩

/-- Every selected pair is certified by the common chart containing it. -/
theorem selectedChartFamily_commonChart
    (Good : CommonChartNode (A₁ := A₁) (A₂ := A₂) → Prop) :
    ∀ x ∈ selectedChartFamily Good, HasCommonChart A₁ A₂ x.2.1 x.2.2 := by
  rintro x ⟨nd, -, σ, hσ₁, hσ₂⟩
  exact ⟨nd.arity, nd.tuple₁, nd.tuple₂, σ, nd.type, nd.eval₁, nd.eval₂, hσ₁, hσ₂⟩

/-- One good extension of a containing chart selects the pair enlarged by any coordinate of the
next chart: the old selection is pushed forward along the extension embedding. -/
theorem snoc_mem_selectedChartFamily {Good : CommonChartNode (A₁ := A₁) (A₂ := A₂) → Prop}
    {x : Σ n : ℕ, (Fin n → M₁) × (Fin n → M₂)} {nd : CommonChartNode (A₁ := A₁) (A₂ := A₂)}
    {z : M₁ ⊕ M₂} (d : GoodCommonChartExtension Good nd z) {σ : Fin x.1 → Fin nd.arity}
    (hσ₁ : nd.tuple₁ ∘ σ = x.2.1) (hσ₂ : nd.tuple₂ ∘ σ = x.2.2)
    (j : Fin d.extension.next.arity) :
    (⟨x.1 + 1, Fin.snoc x.2.1 (d.extension.next.tuple₁ j),
      Fin.snoc x.2.2 (d.extension.next.tuple₂ j)⟩ :
        Σ n : ℕ, (Fin n → M₁) × (Fin n → M₂)) ∈ selectedChartFamily Good := by
  refine ⟨d.extension.next, d.good_next, Fin.snoc (d.extension.emb ∘ σ) j, ?_, ?_⟩
  · rw [Fin.comp_snoc, ← hσ₁, ← d.extension.trans₁]
    rfl
  · rw [Fin.comp_snoc, ← hσ₂, ← d.extension.trans₂]
    rfl

/-- Forth: the restricted supply at the good containing chart absorbs the requested point. -/
theorem selectedChartFamily_forth {Good : CommonChartNode (A₁ := A₁) (A₂ := A₂) → Prop}
    (supply : RestrictedCommonChartStepSupply (A₁ := A₁) (A₂ := A₂) Good) :
    ∀ x ∈ selectedChartFamily Good, ∀ m : M₁, ∃ n' : M₂,
      (⟨x.1 + 1, Fin.snoc x.2.1 m, Fin.snoc x.2.2 n'⟩ :
        Σ n : ℕ, (Fin n → M₁) × (Fin n → M₂)) ∈ selectedChartFamily Good := by
  rintro x ⟨nd, hnd, σ, hσ₁, hσ₂⟩ m
  obtain ⟨d⟩ := supply nd hnd (Sum.inl m)
  obtain ⟨j, hj⟩ := d.extension.serves_left m rfl
  rw [← hj]
  exact ⟨_, snoc_mem_selectedChartFamily d hσ₁ hσ₂ j⟩

/-- Back: the restricted supply at the good containing chart absorbs the requested point. -/
theorem selectedChartFamily_back {Good : CommonChartNode (A₁ := A₁) (A₂ := A₂) → Prop}
    (supply : RestrictedCommonChartStepSupply (A₁ := A₁) (A₂ := A₂) Good) :
    ∀ x ∈ selectedChartFamily Good, ∀ n' : M₂, ∃ m : M₁,
      (⟨x.1 + 1, Fin.snoc x.2.1 m, Fin.snoc x.2.2 n'⟩ :
        Σ n : ℕ, (Fin n → M₁) × (Fin n → M₂)) ∈ selectedChartFamily Good := by
  rintro x ⟨nd, hnd, σ, hσ₁, hσ₂⟩ n'
  obtain ⟨d⟩ := supply nd hnd (Sum.inr n')
  obtain ⟨j, hj⟩ := d.extension.serves_right n' rfl
  rw [← hj]
  exact ⟨_, snoc_mem_selectedChartFamily d hσ₁ hσ₂ j⟩

/-- Unrestricted one-step supply is restricted supply for the predicate selecting every chart. -/
theorem restrictedCommonChartStepSupply_true
    (supply : CommonChartStepSupply (A₁ := A₁) (A₂ := A₂)) :
    RestrictedCommonChartStepSupply (A₁ := A₁) (A₂ := A₂) fun _ => True :=
  fun nd _ z => (supply nd z).map fun d => ⟨d, trivial⟩

/-- **The direct root-preserving consumer.** On countable carriers, one good seed and the
restricted one-step supply give an isomorphism extending the seed's tuple correspondence
literally. The selected family is already a potential isomorphism, so no fair chain of charts
is built; `Good` need not be closed under restrictions, and the carriers may be empty. -/
theorem exists_iso_of_selectedCommonCharts [Countable M₁] [Countable M₂]
    (hA₁ : A₁.IsExactParentConsistent) (hA₂ : A₂.IsExactParentConsistent)
    (Good : CommonChartNode (A₁ := A₁) (A₂ := A₂) → Prop)
    (seed : CommonChartNode (A₁ := A₁) (A₂ := A₂))
    (seed_good : Good seed)
    (supply : RestrictedCommonChartStepSupply (A₁ := A₁) (A₂ := A₂) Good) :
    ∃ e : A₁.Iso A₂, ∀ i, e.1 (seed.tuple₁ i) = seed.tuple₂ i :=
  exists_iso_of_commonCharts_mem hA₁ hA₂ (selectedChartFamily Good)
    (selectedChartFamily_empty_mem seed_good) (selectedChartFamily_commonChart Good)
    (selectedChartFamily_forth supply) (selectedChartFamily_back supply)
    (node_mem_selectedChartFamily seed_good)

end KnightRealization

end VaughtConjecture.Knight

end

end _Consolidated_008

-- Source: VaughtConjecture.Knight.Sentence
section _Consolidated_009

/-! # Knight's sentence `T` in `L_{ω₁,ω}` (Def. 3.3.1–3.3.4), via `InfinitaryLogic`

Knight, §3.3: the language `L` (Def. 3.3.1) has, for each `n`, one `n`-ary relation symbol
`P_p` per stage-`ω` type `p ∈ S^ω_n`; the sentence `T` (Def. 3.3.3) says that the relations
`P_p` describe a model of `S^ω` (Def. 3.2.1, `Knight.Model`): the tuples carry at most one
type, types are consistent under restriction, every tuple extends to a typed one, and the four
existential-closure families are served.  Prop. 3.3.5 (the countable models of `T` correspond to
the countable models of `S^ω`): the sentence-side half — the two directions of the
correspondence between `L`-structures and `KnightRealization`s, clause by clause — is here; the
isomorphism-class bookkeeping is `Knight/Correspondence.lean` (#43).

**Language** (`knightLang : Language.{0, 1}`): relational, `Relations n := S ω n` (stage `ω`,
`omegaStage : LimitStage`), no function symbols; countable (`countable_S_omega`, Prop. 3.1.4
at `ω`), as `InfinitaryLogic`'s `StructureSpace` requires.

**Enumeration.**  `L_{ω₁,ω}` conjunctions and disjunctions over the countable parameter spaces
of Def. 3.3.3 — arities, stage-`ω` types `S ω n`, embeddings `Fin m ↪ Fin n`, domains
`SemScheme (n+1)`, ordinals below `ω` — are `einf`/`esup` (`InfinitaryLogic`) along the
enumeration `Encodable.ofCountable` of the (countable) index type: `cinf`/`csup` below, with
`realize_cinf`/`realize_csup`.  This replaces Knight-VC's `IFormula` constructors
`forallType`/`existsType` over relation symbols (`PORTING.md`).  Clause (a)(ii) is parameterized
in the paper by a labelling `q' : D → {−∞} ∪ Ord ∪ {∞}` — **uncountably** many — but the
family it requests, `BottomPatternFamily D q'`, depends on `q'` only through its `−∞`-pattern
on the finitely many cells of `D^{≤n}`; so the clause is written as a countable conjunction
over the **patterns** `π : D^{≤n} → Bool` for which some faithful `q'` extending `p` has pattern
`π` (`BottomPatternParam p`, `IsPatternOf`), a faithful re-encoding of the paper's
parameterization (`realize_bottomPatternClause` is stated in the paper's `q'` form).

**The sentence.**  One definition per clause — `nonemptyClause` (the carrier is nonempty, Def.
3.2.1's standing convention), `arityClause` (Def. 3.2.1(1): `P_p` holds only on injective
tuples), `consistencyClause` (Def. 3.2.1(2), exact: `P_p(x̄) → (P_q(x̄∘f) ⇔ S^ω f (p) = q)`; at
`f = id` this is "at most one type per tuple"), `coveringClause` (Def. 3.2.1(3), initial
segment), and the four existential-closure clauses `genSatClause`, `bottomPatternClause`,
`uniformityClause`, `highGradeDominanceClause` (Def. 3.2.1(4)(a)(i), (a)(ii), (b), (c)), all
instances of one shape `ecClause`: `∀ x̄, P_p(x̄) → ⋀_{params} ⋁_{q ∈ U, q a coface of p} ∃ y,
P_q(x̄⌢y)` — and `knightSentence`, their conjunction.

**Realization lemmas.**  Each clause has `realize_<clause>`, the semantic condition on an
`L`-structure `M` (`Holds p xs` is `P_p(x̄)`); `IsKnightModel M` bundles the eight conditions,
and `realize_knightSentence_iff : M ⊨ω knightSentence ↔ IsKnightModel M`.  The correspondence
shape: `toRealization M : KnightRealization omegaStage M` (the type of a tuple is the relation
holding on it) with `IsKnightModel.isModel_toRealization`, and `structureOf R : knightLang.Structure
M` for a realization `R` with `IsModel.isKnightModel`; both round-trip
(`toRealization_structureOf_eval`, `holds_structureOf_toRealization`).  Hence every countable
model of `T` is (the structure of) a model of `S^ω` and conversely; the isomorphism-class
bookkeeping (`isoSetoid`, `codeModel`, `AllCodedIsoClasses`) is `Knight/Correspondence.lean` (#43).

**No finite models.**  `hasNoFiniteModels_knightSentence : HasNoFiniteModels knightSentence`:
a structure realizing `T` is a model of `S^ω`, and every model is infinite
(`KnightRealization.IsModel.infinite_carrier`: covering labels the empty tuple and
existential closure
(4)(c) at `γ = 0` adds a fresh point to every labelled tuple) — no domain construction (#41)
is involved.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open FirstOrder Language Structure TypeTower
open scoped Lomega1omega

universe u w

/-! ### Stage `ω` and the language -/

/-- The limit stage `ω`: Knight's sentence describes the models of `S^ω` (Def. 3.3.3). -/
def omegaStage : LimitStage := ⟨Ordinal.omega0, Ordinal.isSuccLimit_omega0⟩

@[simp] theorem omegaStage_toOrdinal : omegaStage.1 = Ordinal.omega0 := rfl

/-- Every limit stage lies above `ω`: the theory's language is a reduct of every chart
language. -/
theorem omegaStage_le (α : LimitStage) : omegaStage ≤ α :=
  Ordinal.omega0_le_of_isSuccLimit α.2

/-- The stage-`ω` types are countable (Prop. 3.1.4 at `ω`: `ω` is a countable ordinal). -/
instance countable_S_omega (n : ℕ) : Countable (S Ordinal.omega0 n) :=
  StageType.countable_S Ordinal.card_omega0.le n

/-- **Knight's language** `L` (Def. 3.3.1): relational, with one `n`-ary relation symbol `P_p`
per stage-`ω` type `p ∈ S^ω_n`, and no function symbols.  `S ω n : Type 1`, so the language
lives in `Language.{0, 1}`.  This is (definitionally) the `α = ω` case of the stage chart
language (`stageLang`, `Knight/ChartLanguage.lean`, #137). -/
def knightLang : Language.{0, 1} := stageLang omegaStage

instance knightLang.isRelational : knightLang.IsRelational :=
  stageLang.isRelational omegaStage

/-- The language is countable (as `InfinitaryLogic`'s coding space requires). -/
instance knightLang.countable_relations : Countable (Σ l, knightLang.Relations l) :=
  inferInstanceAs (Countable (Σ l, S Ordinal.omega0 l))

/-- `P_p(x̄)` holds in the `L`-structure `M`. -/
abbrev Holds {M : Type w} [knightLang.Structure M] {n : ℕ} (p : S Ordinal.omega0 n)
    (xs : Fin n → M) : Prop :=
  RelMap (L := knightLang) (n := n) p xs

/-! ### Formulas: countable connectives along the enumeration, atoms, tuples -/

/-- Formulas of `L` with `n` bound-variable slots and no free variables. -/
abbrev KnightFormula (n : ℕ) := knightLang.BoundedFormulaω Empty n

/-- Countable conjunction `⋀_{i : ι}` over a countable index type, as `einf` along the
enumeration `Encodable.ofCountable ι`. -/
noncomputable def cinf {n : ℕ} {ι : Type u} [Countable ι] (φs : ι → KnightFormula n) :
    KnightFormula n :=
  BoundedFormulaω.einfWith (Encodable.ofCountable ι) φs

/-- Countable disjunction `⋁_{i : ι}` over a countable index type, as `esup` along the
enumeration `Encodable.ofCountable ι`. -/
noncomputable def csup {n : ℕ} {ι : Type u} [Countable ι] (φs : ι → KnightFormula n) :
    KnightFormula n :=
  BoundedFormulaω.esupWith (Encodable.ofCountable ι) φs

/-- The atomic formula `P_p(x_{f 0}, …, x_{f (m-1)})` on the bound variables. -/
def atom {m n : ℕ} (p : S Ordinal.omega0 m) (f : Fin m → Fin n) : KnightFormula n :=
  BoundedFormulaω.rel (L := knightLang) (l := m) p fun i => Term.var (Sum.inr (f i))

/-- `⋀_{i ≠ j} x_i ≠ x_j`: the bound variables are pairwise distinct. -/
noncomputable def distinct (n : ℕ) : KnightFormula n :=
  cinf fun ij : {ij : Fin n × Fin n // ij.1 ≠ ij.2} =>
    ∼ω (BoundedFormulaω.equal (Term.var (Sum.inr ij.1.1)) (Term.var (Sum.inr ij.1.2)))

/-- `∃ y₀ … y_{k-1}`: existential quantification over the last `k` bound variables. -/
def exsFrom {n : ℕ} : ∀ k : ℕ, KnightFormula (n + k) → KnightFormula n
  | 0, φ => φ
  | k + 1, φ => exsFrom k (BoundedFormulaω.ex φ)

section Realize

variable {M : Type w} [knightLang.Structure M] {n : ℕ} {v : Empty → M} {xs : Fin n → M}

@[simp] theorem realize_cinf {ι : Type u} [Countable ι] (φs : ι → KnightFormula n) :
    (cinf φs).Realize v xs ↔ ∀ i, (φs i).Realize v xs :=
  BoundedFormulaω.realize_einfWith _ φs

@[simp] theorem realize_csup {ι : Type u} [Countable ι] (φs : ι → KnightFormula n) :
    (csup φs).Realize v xs ↔ ∃ i, (φs i).Realize v xs :=
  BoundedFormulaω.realize_esupWith _ φs

@[simp] theorem realize_atom {m : ℕ} (p : S Ordinal.omega0 m) (f : Fin m → Fin n) :
    (atom p f).Realize v xs ↔ Holds p (xs ∘ f) :=
  Iff.rfl

@[simp] theorem realize_distinct :
    (distinct n).Realize v xs ↔ Function.Injective xs := by
  simp only [distinct, realize_cinf, BoundedFormulaω.realize_not, BoundedFormulaω.realize_equal,
    Term.realize_var, Sum.elim_inr, Subtype.forall, Prod.forall]
  exact ⟨fun h i j hij => by_contra fun hne => h i j hne hij, fun h i j hne hij => hne (h hij)⟩

/-- Realization of the universal closure of all bound variables (Mathlib's `alls`) at the
empty tuple. -/
theorem realize_alls (φ : KnightFormula n) :
    BoundedFormulaω.Realize φ.alls v Fin.elim0 ↔ ∀ ys : Fin n → M, φ.Realize v ys :=
  BoundedFormulaInf.realize_alls

@[simp] theorem realize_exsFrom (k : ℕ) (φ : KnightFormula (n + k)) :
    (exsFrom k φ).Realize v xs ↔ ∃ ys : Fin k → M, φ.Realize v (Fin.append xs ys) := by
  induction k with
  | zero =>
    simp only [exsFrom]
    constructor
    · intro h
      refine ⟨Fin.elim0, ?_⟩
      have : Fin.append xs Fin.elim0 = xs := by
        funext i
        rw [Fin.append_elim0]
        rfl
      rwa [this]
    · rintro ⟨ys, h⟩
      have : Fin.append xs ys = xs := by
        funext i
        rw [Subsingleton.elim ys Fin.elim0, Fin.append_elim0]
        rfl
      rwa [this] at h
  | succ k ih =>
    simp only [exsFrom, ih, BoundedFormulaω.realize_ex]
    constructor
    · rintro ⟨ys, y, h⟩
      exact ⟨Fin.snoc ys y, by rwa [Fin.append_snoc]⟩
    · rintro ⟨ys, h⟩
      exact ⟨Fin.init ys, ys (Fin.last k), by rwa [← Fin.append_snoc, Fin.snoc_init_self]⟩

end Realize

/-! ### The clauses of `T` (Def. 3.3.3) -/

/-- The carrier is nonempty (`∃ x, ⊤`): the standing convention "a model with domain `M`"
(`KnightRealization.IsModel.nonempty`). -/
def nonemptyClause : knightLang.Sentenceω :=
  BoundedFormulaω.ex (⊤ : KnightFormula 1)

/-- **Arity** (Def. 3.2.1(1)): `∀ x̄, P_p(x̄) → ⋀_{i ≠ j} x_i ≠ x_j` — a type is carried only by
injective tuples (in a `KnightRealization` this is automatic from the encoding). -/
noncomputable def arityClause : knightLang.Sentenceω :=
  cinf fun n : ℕ => cinf fun p : S Ordinal.omega0 n => (atom p id ⟹ω distinct n).alls

open Classical in
/-- **Consistency** (Def. 3.2.1(2), exact): for all `n`, `p ∈ S^ω_n`, `f : m ↪ n` and
`q ∈ S^ω_m`, `∀ x̄, P_p(x̄) → (P_q(x̄∘f) ⇔ [S^ω f (p) = q])`: the type of the face `x̄∘f` is
exactly the partial restriction of the type of `x̄` — `P_q(x̄∘f)` when `typeMap f p = some q`,
`¬ P_{q'}(x̄∘f)` for every other `q'` (in particular for every `q'` when the face is invisible,
`typeMap f p = none`).  At `f = id` (`typeMap_refl`) this is "at most one type per tuple"
(`IsKnightModel.unique`). -/
noncomputable def consistencyClause : knightLang.Sentenceω :=
  cinf fun n : ℕ => cinf fun p : S Ordinal.omega0 n => cinf fun mf : Σ m : ℕ, Fin m ↪ Fin n =>
    cinf fun q : S Ordinal.omega0 mf.1 =>
      (atom p id ⟹ω
        (if typeMap mf.2 p = some q then atom q mf.2 else ∼ω (atom q mf.2))).alls

/-- **Covering** (Def. 3.2.1(3), initial segment): `∀ x̄ injective, ⋁_k ∃ ȳ ⋁_{p ∈ S^ω_{n+k}}
P_p(x̄⌢ȳ)`. -/
noncomputable def coveringClause : knightLang.Sentenceω :=
  cinf fun n : ℕ =>
    (distinct n ⟹ω
      csup fun k : ℕ => exsFrom k (csup fun p : S Ordinal.omega0 (n + k) => atom p id)).alls

/-- The request `⋁_{q ∈ U, q a coface of p} ∃ y, P_q(x̄⌢y)` (the conclusion of Def. 3.2.1(4)
for the family `U ⊆ (S^ω ι_{n,n+1})⁻¹(p)`). -/
noncomputable def requestFormula {n : ℕ} (p : S Ordinal.omega0 n)
    (U : Set (S Ordinal.omega0 (n + 1))) : KnightFormula n :=
  csup fun q : {q : S Ordinal.omega0 (n + 1) // q ∈ U ∧ IsCoface p q} =>
    BoundedFormulaω.ex (atom q.1 id)

/-- The common shape of the four **existential-closure** clauses (Def. 3.2.1(4)): for a countable
parameter space `Param n p` and families `U n p a`, `⋀_n ⋀_p ∀ x̄, P_p(x̄) → ⋀_{a : Param n p}
⋁_{q ∈ U n p a, coface of p} ∃ y, P_q(x̄⌢y)`. -/
noncomputable def ecClause (Param : ∀ n : ℕ, S Ordinal.omega0 n → Type u)
    [∀ n p, Countable (Param n p)]
    (U : ∀ (n : ℕ) (p : S Ordinal.omega0 n), Param n p → Set (S Ordinal.omega0 (n + 1))) :
    knightLang.Sentenceω :=
  cinf fun n : ℕ => cinf fun p : S Ordinal.omega0 n =>
    (atom p id ⟹ω cinf fun a : Param n p => requestFormula p (U n p a)).alls

/-- **(a)(i) Generalised saturation**: parameters `D` a domain on `n+1` with `D⟨n,n⟩ = dom p`
(`ExtendsDomain`), family `GenSatFamily D`. -/
noncomputable def genSatClause : knightLang.Sentenceω :=
  ecClause (fun n p => {D : SemScheme (n + 1) // ExtendsDomain p D})
    (fun _ _ D => GenSatFamily D.1)

/-- A `−∞`-pattern on `D^{≤ n} = D⟨A, n⟩` (the cells of grade `≤ n`). -/
abbrev BotPattern {n : ℕ} (D : SemScheme (n + 1)) : Type :=
  D.scheme.below (Finset.univ, n) → Bool

/-- The cofaces with domain `D` and `−∞`-pattern `π` on `D^{≤ n}`. -/
def PatternFamily {n : ℕ} (D : SemScheme (n + 1)) (π : BotPattern D) :
    Set (S Ordinal.omega0 (n + 1)) :=
  {q | ∃ h : q.scheme = D, ∀ Θ : D.scheme.below (Finset.univ, n),
    q.label (SemScheme.castCell h.symm Θ.1) = ⊥ ↔ π Θ = true}

/-- `BottomPatternFamily D q'` depends on `q'` only through its `−∞`-pattern. -/
theorem bottomPatternFamily_eq_patternFamily {n : ℕ} {D : SemScheme (n + 1)}
    (q' : Cell D.scheme → ExtOrd) (π : BotPattern D) (hπ : ∀ Θ, q' Θ.1 = ⊥ ↔ π Θ = true) :
    BottomPatternFamily (α := Ordinal.omega0) D q' = PatternFamily D π := by
  ext q
  simp only [BottomPatternFamily, PatternFamily, Set.mem_ofPred_eq, hπ]

/-- `π` is the `−∞`-pattern of some labelling `q'` of `D` respecting the semantics of `D`
(faithfully, no stage bound) and extending `p` along the initial face — the paper's parameter
of Def. 3.2.1(4)(a)(ii), seen through its pattern. -/
def IsPatternOf {n : ℕ} (p : S Ordinal.omega0 n) (D : SemScheme (n + 1)) (π : BotPattern D) :
    Prop :=
  ∃ hD : ExtendsDomain p D, ∃ q' : Cell D.scheme → ExtOrd,
    RespectsSemantics D.rows q' ∧ (∀ d, q' (hD.cellOf d) = p.label d) ∧
      ∀ Θ, (q' Θ.1 = ⊥ ↔ π Θ = true)

/-- The parameter space of clause (a)(ii) as written here: domains `D` extending `dom p` with
a `−∞`-pattern realized by some faithful `q'` extending `p`.  Countable (finitely many patterns
per domain, countably many domains) — the paper's parameter `q'` ranges over uncountably many
labellings, but only its pattern matters (`bottomPatternFamily_eq_patternFamily`). -/
def BottomPatternParam {n : ℕ} (p : S Ordinal.omega0 n) : Type 1 :=
  {Dπ : Σ D : SemScheme (n + 1), BotPattern D // IsPatternOf p Dπ.1 Dπ.2}

instance {n : ℕ} (p : S Ordinal.omega0 n) : Countable (BottomPatternParam p) := by
  unfold BottomPatternParam
  infer_instance

/-- **(a)(ii) Prescribed `−∞`-pattern**: parameters `(D, π)` with `π` the pattern of a faithful
`q'` extending `p`, family `PatternFamily D π = BottomPatternFamily D q'`. -/
noncomputable def bottomPatternClause : knightLang.Sentenceω :=
  ecClause (fun _ p => BottomPatternParam p) (fun _ _ Dπ => PatternFamily Dπ.1.1 Dπ.1.2)

/-- **(b) Uniformity**: parameters the non-successor ordinals `γ < ω` (i.e. `γ = 0`, indexed by
`{k : ℕ // IsNonSuccessor k}` — every `γ < ω` is a natural number), family
`UniformityFamily γ`. -/
noncomputable def uniformityClause : knightLang.Sentenceω :=
  ecClause (fun _ _ => {k : ℕ // Value.IsNonSuccessor (k : Ordinal.{0})})
    (fun _ _ k => UniformityFamily (k.1 : Ordinal.{0}))

/-- **(c) High-grade dominance**: parameters `γ < ω` (indexed by `ℕ`), family
`HighGradeDominanceFamily γ`. -/
noncomputable def highGradeDominanceClause : knightLang.Sentenceω :=
  ecClause (fun _ _ => ℕ) (fun _ _ k => HighGradeDominanceFamily (k : Ordinal.{0}))

/-- **Knight's sentence `T`** (Def. 3.3.3): the conjunction of the clauses. -/
noncomputable def knightSentence : knightLang.Sentenceω :=
  nonemptyClause ⊓ arityClause ⊓ consistencyClause ⊓ coveringClause ⊓ genSatClause ⊓
    bottomPatternClause ⊓ uniformityClause ⊓ highGradeDominanceClause

/-- The class of countable models of `T` in the coding space (the object whose isomorphism
classes `Spectrum.natModelSpectrum` counts). -/
noncomputable example : Set (StructureSpace knightLang) := ModelsOf knightSentence

/-! ### Clause-wise realization -/

section Realize

variable {M : Type w} [knightLang.Structure M]

/-- The semantic form of the request `requestFormula p U` over the tuple `xs`: some `y` and some
`q ∈ U`, a coface of `p`, with `P_q(xs⌢y)` (the structure-side `RealizesSome`). -/
def RelRealizesSome {n : ℕ} (xs : Fin n → M) (p : S Ordinal.omega0 n)
    (U : Set (S Ordinal.omega0 (n + 1))) : Prop :=
  ∃ (y : M) (q : S Ordinal.omega0 (n + 1)), q ∈ U ∧ IsCoface p q ∧ Holds q (Fin.snoc xs y)

variable {n : ℕ} {v : Empty → M} {xs : Fin n → M}

@[simp] theorem realize_requestFormula (p : S Ordinal.omega0 n)
    (U : Set (S Ordinal.omega0 (n + 1))) :
    (requestFormula p U).Realize v xs ↔ RelRealizesSome xs p U := by
  simp only [requestFormula, realize_csup, BoundedFormulaω.realize_ex, realize_atom,
    Function.comp_id, RelRealizesSome]
  constructor
  · rintro ⟨⟨q, hU, hc⟩, y, hy⟩
    exact ⟨y, q, hU, hc, hy⟩
  · rintro ⟨y, q, hU, hc, hy⟩
    exact ⟨⟨q, hU, hc⟩, y, hy⟩

variable (M)

theorem realize_nonemptyClause : nonemptyClause.Realize M ↔ Nonempty M := by
  simp only [nonemptyClause, Sentenceω.realize_def, BoundedFormulaω.realize_ex,
    BoundedFormulaω.realize_top]
  exact ⟨fun ⟨x, _⟩ => ⟨x⟩, fun ⟨x⟩ => ⟨x, trivial⟩⟩

theorem realize_arityClause :
    arityClause.Realize M ↔
      ∀ {n : ℕ} (p : S Ordinal.omega0 n) (xs : Fin n → M), Holds p xs → Function.Injective xs := by
  simp only [arityClause, Sentenceω.realize_def, realize_cinf, realize_alls,
    BoundedFormulaω.realize_imp, realize_atom, Function.comp_id, realize_distinct]

theorem realize_consistencyClause :
    consistencyClause.Realize M ↔
      ∀ {n : ℕ} (p : S Ordinal.omega0 n) (xs : Fin n → M), Holds p xs →
        ∀ {m : ℕ} (f : Fin m ↪ Fin n) (q : S Ordinal.omega0 m),
          Holds q (xs ∘ f) ↔ typeMap f p = some q := by
  simp only [consistencyClause, Sentenceω.realize_def, realize_cinf, realize_alls,
    BoundedFormulaω.realize_imp, realize_atom, Function.comp_id, Sigma.forall]
  refine forall_congr' fun n => forall_congr' fun p => ?_
  constructor
  · intro h xs hp m f q
    have := h m f q xs hp
    split_ifs at this with hc
    · exact ⟨fun _ => hc, fun _ => this⟩
    · rw [BoundedFormulaω.realize_not, realize_atom] at this
      exact ⟨fun h' => absurd h' this, fun h' => absurd h' hc⟩
  · intro h m f q xs hp
    split_ifs with hc
    · exact (h xs hp f q).mpr hc
    · rw [BoundedFormulaω.realize_not, realize_atom]
      exact fun h' => hc ((h xs hp f q).mp h')

theorem realize_coveringClause :
    coveringClause.Realize M ↔
      ∀ {n : ℕ} (xs : Fin n → M), Function.Injective xs →
        ∃ (k : ℕ) (ys : Fin k → M) (p : S Ordinal.omega0 (n + k)), Holds p (Fin.append xs ys) := by
  simp only [coveringClause, Sentenceω.realize_def, realize_cinf, realize_alls,
    BoundedFormulaω.realize_imp, realize_distinct, realize_csup, realize_exsFrom, realize_atom,
    Function.comp_id]

theorem realize_ecClause (Param : ∀ n : ℕ, S Ordinal.omega0 n → Type u)
    [∀ n p, Countable (Param n p)]
    (U : ∀ (n : ℕ) (p : S Ordinal.omega0 n), Param n p → Set (S Ordinal.omega0 (n + 1))) :
    (ecClause Param U).Realize M ↔
      ∀ {n : ℕ} (p : S Ordinal.omega0 n) (xs : Fin n → M), Holds p xs →
        ∀ a : Param n p, RelRealizesSome xs p (U n p a) := by
  simp only [ecClause, Sentenceω.realize_def, realize_cinf, realize_alls,
    BoundedFormulaω.realize_imp, realize_atom, Function.comp_id, realize_requestFormula]

theorem realize_genSatClause :
    genSatClause.Realize M ↔
      ∀ {n : ℕ} (p : S Ordinal.omega0 n) (xs : Fin n → M), Holds p xs →
        ∀ D : SemScheme (n + 1), ExtendsDomain p D → RelRealizesSome xs p (GenSatFamily D) := by
  rw [genSatClause, realize_ecClause]
  constructor
  · intro h n p xs hp D hD
    exact h p xs hp ⟨D, hD⟩
  · intro h n p xs hp D
    exact h p xs hp D.1 D.2

/-- Clause (a)(ii), realized, in the **paper's parameterization** by the labelling `q'`: the
pattern encoding is transparent. -/
theorem realize_bottomPatternClause :
    bottomPatternClause.Realize M ↔
      ∀ {n : ℕ} (p : S Ordinal.omega0 n) (xs : Fin n → M), Holds p xs →
        ∀ (D : SemScheme (n + 1)) (hD : ExtendsDomain p D) (q' : Cell D.scheme → ExtOrd),
          RespectsSemantics D.rows q' → (∀ d, q' (hD.cellOf d) = p.label d) →
          RelRealizesSome xs p (BottomPatternFamily D q') := by
  rw [bottomPatternClause, realize_ecClause]
  constructor
  · intro h n p xs hp D hD q' hq' hext
    classical
    have := h p xs hp ⟨⟨D, fun Θ => decide (q' Θ.1 = ⊥)⟩, hD, q', hq', hext,
      fun Θ => decide_eq_true_iff.symm⟩
    rwa [bottomPatternFamily_eq_patternFamily q' _ (fun Θ => decide_eq_true_iff.symm)]
  · rintro h n p xs hp ⟨⟨D, π⟩, hD, q', hq', hext, hπ⟩
    rw [← bottomPatternFamily_eq_patternFamily q' π hπ]
    exact h p xs hp D hD q' hq' hext

theorem realize_uniformityClause :
    uniformityClause.Realize M ↔
      ∀ {n : ℕ} (p : S Ordinal.omega0 n) (xs : Fin n → M), Holds p xs →
        ∀ γ : Ordinal.{0}, Value.IsNonSuccessor γ → γ < Ordinal.omega0 →
          RelRealizesSome xs p (UniformityFamily γ) := by
  rw [uniformityClause, realize_ecClause]
  constructor
  · intro h n p xs hp γ hγ hlt
    obtain ⟨k, rfl⟩ := Ordinal.lt_omega0.mp hlt
    exact h p xs hp ⟨k, hγ⟩
  · rintro h n p xs hp ⟨k, hk⟩
    exact h p xs hp k hk (Ordinal.natCast_lt_omega0 k)

theorem realize_highGradeDominanceClause :
    highGradeDominanceClause.Realize M ↔
      ∀ {n : ℕ} (p : S Ordinal.omega0 n) (xs : Fin n → M), Holds p xs →
        ∀ γ : Ordinal.{0}, γ < Ordinal.omega0 →
          RelRealizesSome xs p (HighGradeDominanceFamily γ) := by
  rw [highGradeDominanceClause, realize_ecClause]
  constructor
  · intro h n p xs hp γ hlt
    obtain ⟨k, rfl⟩ := Ordinal.lt_omega0.mp hlt
    exact h p xs hp k
  · intro h n p xs hp k
    exact h p xs hp k (Ordinal.natCast_lt_omega0 k)

/-- The semantic content of `T` on an `L`-structure `M`: the eight clauses, realized.  This is
the structure-side counterpart of `KnightRealization.IsModel` (the two correspond:
`IsKnightModel.isModel_toRealization`, `IsModel.isKnightModel`). -/
structure IsKnightModel : Prop where
  /-- The carrier is nonempty. -/
  nonempty : Nonempty M
  /-- Clause (1): a type is carried only by injective tuples. -/
  arity : ∀ {n : ℕ} (p : S Ordinal.omega0 n) (xs : Fin n → M), Holds p xs →
    Function.Injective xs
  /-- Clause (2), exact: the type of a face is the partial restriction. -/
  consistent : ∀ {n : ℕ} (p : S Ordinal.omega0 n) (xs : Fin n → M), Holds p xs →
    ∀ {m : ℕ} (f : Fin m ↪ Fin n) (q : S Ordinal.omega0 m),
      Holds q (xs ∘ f) ↔ typeMap f p = some q
  /-- Clause (3): every injective tuple is an initial segment of a typed one. -/
  covering : ∀ {n : ℕ} (xs : Fin n → M), Function.Injective xs →
    ∃ (k : ℕ) (ys : Fin k → M) (p : S Ordinal.omega0 (n + k)), Holds p (Fin.append xs ys)
  /-- Clause (4)(a)(i). -/
  genSat : ∀ {n : ℕ} (p : S Ordinal.omega0 n) (xs : Fin n → M), Holds p xs →
    ∀ D : SemScheme (n + 1), ExtendsDomain p D → RelRealizesSome xs p (GenSatFamily D)
  /-- Clause (4)(a)(ii), in the paper's parameterization. -/
  bottomPattern : ∀ {n : ℕ} (p : S Ordinal.omega0 n) (xs : Fin n → M), Holds p xs →
    ∀ (D : SemScheme (n + 1)) (hD : ExtendsDomain p D) (q' : Cell D.scheme → ExtOrd),
      RespectsSemantics D.rows q' → (∀ d, q' (hD.cellOf d) = p.label d) →
      RelRealizesSome xs p (BottomPatternFamily D q')
  /-- Clause (4)(b). -/
  uniformity : ∀ {n : ℕ} (p : S Ordinal.omega0 n) (xs : Fin n → M), Holds p xs →
    ∀ γ : Ordinal.{0}, Value.IsNonSuccessor γ → γ < Ordinal.omega0 →
      RelRealizesSome xs p (UniformityFamily γ)
  /-- Clause (4)(c). -/
  highGradeDominance : ∀ {n : ℕ} (p : S Ordinal.omega0 n) (xs : Fin n → M), Holds p xs →
    ∀ γ : Ordinal.{0}, γ < Ordinal.omega0 → RelRealizesSome xs p (HighGradeDominanceFamily γ)

/-- **Realization of `T`**: `M ⊨ T` iff the eight clauses hold in `M`. -/
theorem realize_knightSentence_iff : knightSentence.Realize M ↔ IsKnightModel M := by
  have h : knightSentence.Realize M ↔
      nonemptyClause.Realize M ∧ arityClause.Realize M ∧ consistencyClause.Realize M ∧
        coveringClause.Realize M ∧ genSatClause.Realize M ∧ bottomPatternClause.Realize M ∧
          uniformityClause.Realize M ∧ highGradeDominanceClause.Realize M := by
    simp only [knightSentence, Sentenceω.realize_def, BoundedFormulaω.realize_inf, and_assoc]
  rw [h, realize_nonemptyClause, realize_arityClause, realize_consistencyClause,
    realize_coveringClause, realize_genSatClause, realize_bottomPatternClause,
    realize_uniformityClause, realize_highGradeDominanceClause]
  exact ⟨fun ⟨h₁, h₂, h₃, h₄, h₅, h₆, h₇, h₈⟩ => ⟨h₁, h₂, h₃, h₄, h₅, h₆, h₇, h₈⟩,
    fun ⟨h₁, h₂, h₃, h₄, h₅, h₆, h₇, h₈⟩ => ⟨h₁, h₂, h₃, h₄, h₅, h₆, h₇, h₈⟩⟩

variable {M}

/-- At most one type per tuple: the instance `f = id` of the consistency clause. -/
theorem IsKnightModel.unique (h : IsKnightModel M) {n : ℕ} {p p' : S Ordinal.omega0 n}
    {xs : Fin n → M} (hp : Holds p xs) (hp' : Holds p' xs) : p' = p := by
  have := (h.consistent p xs hp (Function.Embedding.refl (Fin n)) p').mp
    (by simpa only [Function.Embedding.coe_refl, Function.comp_id] using hp')
  rw [typeMap_refl, Option.some.injEq] at this
  exact this.symm

end Realize

/-! ### From structures to realizations and back -/

section Correspondence

variable (M : Type w) [knightLang.Structure M]

open Classical in
/-- The Knight realization of an `L`-structure: the type of an injective tuple is the type `p`
with `P_p(x̄)`, if any (chosen; unique under the consistency clause,
`toRealization_eval_eq_some_iff`). -/
noncomputable def toRealization : KnightRealization omegaStage M where
  eval {n} t := if h : ∃ p : S Ordinal.omega0 n, Holds p ⇑t then some h.choose else none

variable {M}

theorem toRealization_eval_eq_none_iff {n : ℕ} (t : Fin n ↪ M) :
    (toRealization M).eval t = none ↔ ∀ p : S Ordinal.omega0 n, ¬ Holds p ⇑t := by
  dsimp only [toRealization]
  split_ifs with h
  · simp only [false_iff, not_forall, not_not]
    exact h
  · simpa using h

theorem toRealization_eval_isSome_iff {n : ℕ} (t : Fin n ↪ M) :
    ((toRealization M).eval t).isSome ↔ ∃ p : S Ordinal.omega0 n, Holds p ⇑t := by
  simp only [← Option.ne_none_iff_isSome, Ne, toRealization_eval_eq_none_iff, not_forall, not_not]

/-- Under "at most one type per tuple", the type of `t` is the `p` with `P_p(t)`. -/
theorem toRealization_eval_eq_some_iff
    (hu : ∀ {n : ℕ} {p p' : S Ordinal.omega0 n} {xs : Fin n → M}, Holds p xs → Holds p' xs →
      p' = p)
    {n : ℕ} (t : Fin n ↪ M) (p : S Ordinal.omega0 n) :
    (toRealization M).eval t = some p ↔ Holds p ⇑t := by
  dsimp only [toRealization]
  split_ifs with h
  · exact ⟨fun hp => Option.some.inj hp ▸ h.choose_spec,
      fun hp => congrArg some (hu hp h.choose_spec)⟩
  · exact ⟨fun hp => hp.elim, fun hp => h ⟨p, hp⟩⟩

/-- Under the clauses of `T`, the type of `t` in `toRealization M` is the `p` with `P_p(t)`. -/
theorem IsKnightModel.eval_eq_some_iff (h : IsKnightModel M) {n : ℕ} (t : Fin n ↪ M)
    (p : S Ordinal.omega0 n) : (toRealization M).eval t = some p ↔ Holds p ⇑t :=
  toRealization_eval_eq_some_iff (fun hp hp' => h.unique hp hp') t p

omit [knightLang.Structure M] in
/-- A point off an injective `snoc` is off the tuple. -/
theorem notMem_range_of_injective_snoc {n : ℕ} {t : Fin n → M} {y : M}
    (h : Function.Injective (Fin.snoc t y : Fin (n + 1) → M)) : y ∉ Set.range t := by
  rintro ⟨i, hi⟩
  have : (Fin.snoc t y : Fin (n + 1) → M) (Fin.castSucc i) =
      (Fin.snoc t y : Fin (n + 1) → M) (Fin.last n) := by
    simp only [Fin.snoc_castSucc, Fin.snoc_last, hi]
  exact (Fin.castSucc_lt_last i).ne (h this)

/-- The structure-side request transfers to the realization (given arity and uniqueness). -/
theorem RelRealizesSome.toRealization (h : IsKnightModel M) {n : ℕ} (t : Fin n ↪ M)
    (p : S Ordinal.omega0 n) {U : Set (S Ordinal.omega0 (n + 1))} (hr : RelRealizesSome ⇑t p U) :
    (toRealization M).RealizesSome t p U := by
  obtain ⟨y, q, hU, hc, hq⟩ := hr
  have hy : y ∉ Set.range t := notMem_range_of_injective_snoc (h.arity q _ hq)
  exact ⟨y, hy, q, hU, hc, (h.eval_eq_some_iff (snoc t y hy) q).mpr hq⟩

/-- **Structures satisfying `T` are models of `S^ω`** (Prop. 3.3.5, one direction, on the
realization `toRealization M`). -/
theorem IsKnightModel.isModel_toRealization (h : IsKnightModel M) :
    (toRealization M).IsModel where
  nonempty := h.nonempty
  consistent := by
    intro m n t q f hq
    change S Ordinal.omega0 n at q
    have hcons := h.consistent q t ((h.eval_eq_some_iff t q).mp hq) f
    change (toRealization M).eval (f.trans t) = typeMap f q
    cases htm : typeMap f q with
    | none =>
      refine (toRealization_eval_eq_none_iff _).mpr fun q' hq' => ?_
      have := (hcons q').mp (by rwa [Function.Embedding.coe_trans] at hq')
      rw [htm] at this
      exact Option.some_ne_none _ this.symm
    | some q' =>
      refine (h.eval_eq_some_iff _ q').mpr ?_
      rw [Function.Embedding.coe_trans]
      exact (hcons q').mpr htm
  covering := by
    intro n t
    obtain ⟨k, ys, p, hp⟩ := h.covering ⇑t t.injective
    refine ⟨k, ⟨Fin.append t ys, h.arity p _ hp⟩, ?_, ?_⟩
    · ext i
      simp only [Function.Embedding.trans_apply, Function.Embedding.coeFn_mk, Fin.castAddEmb_apply,
        Fin.append_left]
    · exact (toRealization_eval_isSome_iff _).mpr ⟨p, hp⟩
  genSat := fun t p hp D hD =>
    (h.genSat p ⇑t ((h.eval_eq_some_iff t p).mp hp) D hD).toRealization h t p
  bottomPattern := fun t p hp D hD q' hq' hext =>
    (h.bottomPattern p ⇑t ((h.eval_eq_some_iff t p).mp hp) D hD q' hq' hext).toRealization h t p
  uniformity := fun t p hp γ hγ hlt =>
    (h.uniformity p ⇑t ((h.eval_eq_some_iff t p).mp hp) γ hγ hlt).toRealization h t p
  highGradeDominance := fun t p hp γ hlt =>
    (h.highGradeDominance p ⇑t ((h.eval_eq_some_iff t p).mp hp) γ hlt).toRealization h t p

end Correspondence

section StructureOf

variable {M : Type w}

/-- The `L`-structure of a Knight realization at stage `ω`: `P_p(x̄)` iff `x̄` is injective and
`R(x̄) = p` — (definitionally) the `α = ω` case of the stage chart structure (`stageStructureOf`,
`Knight/ChartLanguage.lean`, #137). -/
@[instance_reducible] noncomputable def structureOf (R : KnightRealization omegaStage M) :
    knightLang.Structure M :=
  stageStructureOf R

theorem holds_structureOf (R : KnightRealization omegaStage M) {n : ℕ}
    (p : S Ordinal.omega0 n) (xs : Fin n → M) :
    @Holds M (structureOf R) n p xs ↔ ∃ h : Function.Injective xs, R.eval ⟨xs, h⟩ = some p :=
  Iff.rfl

theorem holds_structureOf_of_eval (R : KnightRealization omegaStage M) {n : ℕ}
    {p : S Ordinal.omega0 n} {t : Fin n ↪ M} (ht : R.eval t = some p) :
    @Holds M (structureOf R) n p ⇑t :=
  ⟨t.injective, ht⟩

/-- The realization-side request transfers to the structure. -/
theorem KnightRealization.RealizesSome.relRealizesSome {R : KnightRealization omegaStage M}
    {n : ℕ} {t : Fin n ↪ M} {p : S Ordinal.omega0 n} {U : Set (S Ordinal.omega0 (n + 1))}
    (hr : R.RealizesSome t p U) : @RelRealizesSome M (structureOf R) n ⇑t p U := by
  obtain ⟨y, hy, q, hU, hc, hq⟩ := hr
  exact ⟨y, q, hU, hc, holds_structureOf_of_eval R hq⟩

/-- **Models of `S^ω` satisfy `T`** (Prop. 3.3.5, the other direction, on the structure
`structureOf R`). -/
theorem KnightRealization.IsModel.isKnightModel {R : KnightRealization omegaStage M}
    (hR : R.IsModel) : @IsKnightModel M (structureOf R) := by
  let _ : knightLang.Structure M := structureOf R
  refine ⟨hR.nonempty, fun _ _ ⟨h, _⟩ => h, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- consistency
    rintro n p xs ⟨hinj, hp⟩ m f q
    have hcons : R.eval (f.trans ⟨xs, hinj⟩) = typeMap f p := hR.consistent ⟨xs, hinj⟩ p f hp
    constructor
    · rintro ⟨_, hq⟩
      exact hcons.symm.trans hq
    · intro hq
      exact ⟨hinj.comp f.injective, hcons.trans hq⟩
  · -- covering
    intro n xs hinj
    obtain ⟨k, s, hs, hsome⟩ := hR.covering ⟨xs, hinj⟩
    obtain ⟨p, hp⟩ := Option.isSome_iff_exists.mp hsome
    refine ⟨k, fun j => s (Fin.natAdd n j), p, ?_⟩
    have heq : Fin.append xs (fun j => s (Fin.natAdd n j)) = ⇑s := by
      funext i
      refine Fin.addCases (fun i => ?_) (fun j => ?_) i
      · rw [Fin.append_left]
        exact (congrArg (fun g : Fin n ↪ M => g i) hs).symm
      · rw [Fin.append_right]
    rw [heq]
    exact holds_structureOf_of_eval R hp
  · -- (a)(i)
    intro n p xs hp D hD
    exact (hR.genSat ⟨xs, hp.1⟩ p hp.2 D hD).relRealizesSome
  · -- (a)(ii)
    intro n p xs hp D hD q' hq' hext
    exact (hR.bottomPattern ⟨xs, hp.1⟩ p hp.2 D hD q' hq' hext).relRealizesSome
  · -- (b)
    intro n p xs hp γ hγ hlt
    exact (hR.uniformity ⟨xs, hp.1⟩ p hp.2 γ hγ hlt).relRealizesSome
  · -- (c)
    intro n p xs hp γ hlt
    exact (hR.highGradeDominance ⟨xs, hp.1⟩ p hp.2 γ hlt).relRealizesSome

/-- Models of `S^ω` satisfy `T`, stated on the sentence. -/
theorem KnightRealization.IsModel.realize_knightSentence {R : KnightRealization omegaStage M}
    (hR : R.IsModel) : @Sentenceω.Realize knightLang knightSentence M (structureOf R) :=
  (@realize_knightSentence_iff M (structureOf R)).mpr hR.isKnightModel

/-- Round trip on realizations: the realization of the structure of `R` is `R`. -/
theorem toRealization_structureOf_eval (R : KnightRealization omegaStage M) {n : ℕ}
    (t : Fin n ↪ M) : (@toRealization M (structureOf R)).eval t = R.eval t := by
  let _ : knightLang.Structure M := structureOf R
  cases hR : R.eval t with
  | none =>
    refine (toRealization_eval_eq_none_iff t).mpr fun p hp => ?_
    obtain ⟨_, hp⟩ := hp
    have hp' : R.eval t = some p := hp
    rw [hR] at hp'
    exact Option.some_ne_none _ hp'.symm
  | some p =>
    refine (toRealization_eval_eq_some_iff ?_ t p).mpr ⟨t.injective, hR⟩
    rintro n p p' xs ⟨h, hp⟩ ⟨_, hp'⟩
    exact Option.some_injective _ (hp'.symm.trans hp)

end StructureOf

section RoundTrip

variable {M : Type w} [knightLang.Structure M]

/-- Structures satisfying `T` are models of `S^ω`, stated on the sentence. -/
theorem isModel_toRealization_of_realize (h : knightSentence.Realize M) :
    (toRealization M).IsModel :=
  ((realize_knightSentence_iff M).mp h).isModel_toRealization

/-- Round trip on structures: under `T`, the structure of the realization of `M` has the same
relations as `M`. -/
theorem holds_structureOf_toRealization (h : IsKnightModel M) {n : ℕ}
    (p : S Ordinal.omega0 n) (xs : Fin n → M) :
    @Holds M (structureOf (toRealization M)) n p xs ↔ Holds p xs := by
  rw [holds_structureOf]
  constructor
  · rintro ⟨hinj, hp⟩
    exact (h.eval_eq_some_iff _ p).mp hp
  · intro hp
    exact ⟨h.arity p xs hp, (h.eval_eq_some_iff ⟨xs, h.arity p xs hp⟩ p).mpr hp⟩

/-- **`T` has no finite models** (Prop. 3.3.5's finiteness side, `Spectrum.HasNoFiniteModels`):
a structure realizing `knightSentence` is a model of `S^ω` (`isModel_toRealization_of_realize`),
and every model of `S^α` is infinite (`IsModel.infinite_carrier`: covering plus existential closure
supply fresh points).  No domain construction (#41) is needed. -/
theorem hasNoFiniteModels_knightSentence : Spectrum.HasNoFiniteModels knightSentence := by
  intro n
  rw [Set.eq_empty_iff_forall_notMem]
  intro c hc
  let : knightLang.Structure (Fin n) := StructureSpaceOn.toStructure c
  have h : knightSentence.Realize (Fin n) := hc
  have := (isModel_toRealization_of_realize h).infinite_carrier
  exact not_finite (Fin n)

end RoundTrip

end VaughtConjecture.Knight

end

end _Consolidated_009

-- Source: VaughtConjecture.Knight.Correspondence
section _Consolidated_010

/-! # Prop. 3.3.5: countable models of `T` ↔ countable models of `S^ω`, up to isomorphism

`Knight/Sentence.lean` gives the **pointwise** correspondence between `L`-structures satisfying
Knight's sentence `T` (`knightSentence`) and models of `S^ω` (`KnightRealization.IsModel`):
`toRealization M` / `structureOf R`, both directions, with round trips.  This file does the
**isomorphism-class bookkeeping**, so that the count `Spectrum.natModelSpectrum knightSentence`
(`I(T, ℵ₀)`, isomorphism classes of coded `ℕ`-models of `T`, `InfinitaryLogic`'s `isoSetoid`)
is the number of models of `S^ω` on the carrier `ℕ` up to isomorphism.

**Isomorphism of realizations.**  Generic: `TypeTower.Realization.IsIso R R' e` (`e : M ≃ N`
transports labels, `R'.eval (t.trans e) = R.eval t`), `Realization.Iso`, and the ambient setoid
`Realization.isoSetoid T α M` (`TypeTower/Basic.lean`).  Here `knightModelSetoid` is its pullback
to the `ℕ`-carrier models of `S^ω`, `KnightNatModel := {R : KnightRealization omegaStage ℕ //
R.IsModel}`.

**Transfer.**  An `L`-isomorphism `e : M ≃[knightLang] N` of structures satisfying `T` is an
isomorphism `toRealization M ≅ toRealization N` (`IsKnightModel.isIso_toRealization`); conversely
an isomorphism of realizations `R ≅ R'` is an `L`-isomorphism `structureOf R ≃[knightLang]
structureOf R'` (`IsIso.structureOfEquiv`), and an `L`-isomorphism of the structures of two
models is an isomorphism of the models (`IsIso.of_structureOf`).

**The bijection.**  `isoClassEquiv : Quotient (isoSetoid knightSentence) ≃ Quotient
knightModelSetoid`, built from `realizationOfCode` (decode, then `toRealization`) and
`codeOfModel` (`structureOf`, then `ofStructure`), each respecting isomorphism, inverse to each
other up to isomorphism by the round trips of `Knight/Sentence.lean`.  Hence
`natModelSpectrum_knightSentence : natModelSpectrum knightSentence = #(Quotient knightModelSetoid)`
(both sides in `Cardinal.{1}`: `knightLang : Language.{0, 1}`, so `StructureSpace knightLang :
Type 1`, and `S ω n : Type 1`, so `KnightRealization omegaStage ℕ : Type 1` — no lifts), and, with
`hasNoFiniteModels_knightSentence`, `allCountableSpectrum_knightSentence : allCountableSpectrum
knightSentence = natModelSpectrum knightSentence` (all carrier tiers agree with the `ℕ` tier).

**All tiers, by `codeModel`.**  For a countable model `R` of `S^ω` on any carrier,
`IsModel.codedClass hR := codeModel hR.realize_knightSentence : AllCodedIsoClasses knightSentence`;
isomorphic models have the same class (`codedClass_eq_of_iso`), models with the same class are
isomorphic (`iso_of_codedClass_eq`), and every class arises (`codedClass_surjective`).

The only structure-coding bridge not in `InfinitaryLogic` is `ofStructureEquiv`: an `L`-structure
on `ℕ` is `L`-isomorphic (by the identity) to the decoding of its own code — stated here
generically in `L` (candidate for `StructureSpace.ofStructure` in `InfinitaryLogic`).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open FirstOrder Language Structure TypeTower Spectrum Cardinal
open scoped Lomega1omega

universe u v w w'

/-! ### Coding bridge: a structure on `ℕ` and the decoding of its code -/

section Coding

variable {L : Language.{u, v}} [L.IsRelational]

/-- An `L`-structure on `ℕ` is `L`-isomorphic, by the identity, to the decoding of its code
(`StructureSpace.ofStructure`): relation-wise the two agree (`toStructure_ofStructure`). -/
def ofStructureEquiv (inst : L.Structure ℕ) :
    @Language.Equiv L ℕ ℕ inst (StructureSpace.ofStructure inst).toStructure :=
  @Language.Equiv.mk L ℕ ℕ inst (StructureSpace.ofStructure inst).toStructure (Equiv.refl ℕ)
    (fun f => isEmptyElim f) (fun R xs => StructureSpace.toStructure_ofStructure inst R xs)

/-- A sentence holds in the decoding of the code of a structure on `ℕ` iff it holds in the
structure. -/
theorem realize_toStructure_ofStructure (inst : L.Structure ℕ) (φ : L.Sentenceω) :
    @Sentenceω.Realize L φ ℕ (StructureSpace.ofStructure inst).toStructure ↔
      @Sentenceω.Realize L φ ℕ inst :=
  (@LomegaEquiv.of_equiv L ℕ ℕ inst (StructureSpace.ofStructure inst).toStructure
    (ofStructureEquiv inst) φ).symm

end Coding

/-! ### Isomorphism transfer between structures and realizations -/

section Transfer

variable {M : Type w} {N : Type w'}

/-- **Structures to realizations.**  An `L`-isomorphism of structures satisfying (the
uniqueness clause of) `T` is an isomorphism of their realizations. -/
theorem IsKnightModel.isIso_toRealization {instM : knightLang.Structure M}
    {instN : knightLang.Structure N} (hM : IsKnightModel M) (hN : IsKnightModel N)
    (e : M ≃[knightLang] N) :
    (toRealization M).IsIso (toRealization N) e.toEquiv := by
  intro n t
  have key : ∀ p : S Ordinal.omega0 n,
      Holds p ⇑(t.trans e.toEquiv.toEmbedding) ↔ Holds p ⇑t := fun p =>
    StrongHomClass.map_rel e p ⇑t
  cases h : (toRealization M).eval t with
  | none =>
    rw [toRealization_eval_eq_none_iff] at h ⊢
    exact fun p hp => h p ((key p).mp hp)
  | some p =>
    exact (hN.eval_eq_some_iff _ p).mpr ((key p).mpr ((hM.eval_eq_some_iff t p).mp h))

/-- **Realizations to structures.**  An isomorphism of realizations is an `L`-isomorphism of
their structures (no model hypothesis needed). -/
def KnightRealization.IsIso.structureOfEquiv {R : KnightRealization omegaStage M}
    {R' : KnightRealization omegaStage N} {e : M ≃ N} (h : R.IsIso R' e) :
    @Language.Equiv knightLang M N (structureOf R) (structureOf R') :=
  @Language.Equiv.mk knightLang M N (structureOf R) (structureOf R') e (fun f => isEmptyElim f)
    fun {n} p xs => by
      change (∃ hi : Function.Injective (⇑e ∘ xs), R'.eval ⟨⇑e ∘ xs, hi⟩ = some p) ↔
        ∃ hi : Function.Injective xs, R.eval ⟨xs, hi⟩ = some p
      constructor
      · rintro ⟨hi, hp⟩
        exact ⟨hi.of_comp, (h ⟨xs, hi.of_comp⟩).symm.trans hp⟩
      · rintro ⟨hi, hp⟩
        exact ⟨e.injective.comp hi, (h ⟨xs, hi⟩).trans hp⟩

/-- **Structures of models to models.**  An `L`-isomorphism between the structures of two
models of `S^ω` is an isomorphism of the models (through the round trip
`toRealization_structureOf_eval`). -/
theorem KnightRealization.IsIso.of_structureOf {R : KnightRealization omegaStage M}
    {R' : KnightRealization omegaStage N} (hR : R.IsModel) (hR' : R'.IsModel)
    (e : @Language.Equiv knightLang M N (structureOf R) (structureOf R')) :
    R.IsIso R' (@Language.Equiv.toEquiv knightLang M N (structureOf R) (structureOf R') e) := by
  intro n t
  have h := (IsKnightModel.isIso_toRealization hR.isKnightModel hR'.isKnightModel e) t
  rwa [toRealization_structureOf_eval, toRealization_structureOf_eval] at h

/-- Under `T`, the structure of the realization of `M` is `L`-isomorphic to `M` by the identity
(`holds_structureOf_toRealization`). -/
def IsKnightModel.structureOfToRealizationEquiv {inst : knightLang.Structure M}
    (h : IsKnightModel M) :
    @Language.Equiv knightLang M M (structureOf (toRealization M)) inst :=
  @Language.Equiv.mk knightLang M M (structureOf (toRealization M)) inst (Equiv.refl M)
    (fun f => isEmptyElim f) fun p xs => (holds_structureOf_toRealization h p xs).symm

end Transfer

/-! ### `ℕ`-carrier models of `S^ω` up to isomorphism, and the bijection with `I(T, ℵ₀)` -/

/-- The models of `S^ω` on the carrier `ℕ`. -/
abbrev KnightNatModel : Type 1 := {R : KnightRealization omegaStage ℕ // R.IsModel}

/-- **Models of `S^ω` on `ℕ` up to isomorphism**: the ambient `Realization.isoSetoid` pulled
back to the models. -/
noncomputable def knightModelSetoid : Setoid KnightNatModel :=
  (Realization.isoSetoid knightTower omegaStage ℕ).comap Subtype.val

theorem knightModelSetoid_r_iff {R R' : KnightNatModel} :
    knightModelSetoid.r R R' ↔ Nonempty (R.1.Iso R'.1) := Iff.rfl

/-- A coded `ℕ`-model of `T` decodes to a structure satisfying the clauses of `T`. -/
theorem isKnightModel_of_mem (c : ModelsOf knightSentence) :
    @IsKnightModel ℕ c.1.toStructure :=
  (@realize_knightSentence_iff ℕ c.1.toStructure).mp c.2

/-- Decode a coded `ℕ`-model of `T` and take its realization: a model of `S^ω` on `ℕ`. -/
noncomputable def realizationOfCode (c : ModelsOf knightSentence) : KnightNatModel :=
  ⟨@toRealization ℕ c.1.toStructure, @isModel_toRealization_of_realize ℕ c.1.toStructure c.2⟩

/-- The structure of a model of `S^ω` on `ℕ`, coded: a coded `ℕ`-model of `T`. -/
noncomputable def codeOfModel (R : KnightNatModel) : ModelsOf knightSentence :=
  ⟨StructureSpace.ofStructure (structureOf R.1),
    (realize_toStructure_ofStructure (structureOf R.1) knightSentence).mpr
      R.2.realize_knightSentence⟩

theorem codeOfModel_val (R : KnightNatModel) :
    (codeOfModel R).1 = StructureSpace.ofStructure (structureOf R.1) := rfl

/-- The decoded structure of the code of an `ℕ`-model of `S^ω` (isomorphic to `structureOf R.1`
by the identity, `ofStructureEquiv`). -/
noncomputable abbrev codeStructure (R : KnightNatModel) : knightLang.Structure ℕ :=
  (StructureSpace.ofStructure (structureOf R.1)).toStructure

/-- `realizationOfCode` respects isomorphism. -/
theorem realizationOfCode_rel {c₁ c₂ : ModelsOf knightSentence}
    (h : (isoSetoid knightSentence).r c₁ c₂) :
    knightModelSetoid.r (realizationOfCode c₁) (realizationOfCode c₂) := by
  obtain ⟨e⟩ := isoSetoid_r_iff.mp h
  exact ⟨⟨@Language.Equiv.toEquiv knightLang ℕ ℕ c₁.1.toStructure c₂.1.toStructure e,
    (isKnightModel_of_mem c₁).isIso_toRealization (isKnightModel_of_mem c₂) e⟩⟩

/-- `codeOfModel` respects isomorphism. -/
theorem codeOfModel_rel {R R' : KnightNatModel} (h : knightModelSetoid.r R R') :
    (isoSetoid knightSentence).r (codeOfModel R) (codeOfModel R') := by
  obtain ⟨⟨e, he⟩⟩ := h
  refine isoSetoid_r_iff.mpr ⟨?_⟩
  -- code R ≃ structureOf R ≃ structureOf R' ≃ code R'
  exact @Language.Equiv.comp knightLang ℕ ℕ (codeStructure R) (structureOf R'.1) ℕ
    (codeStructure R') (ofStructureEquiv (structureOf R'.1))
    (@Language.Equiv.comp knightLang ℕ ℕ (codeStructure R) (structureOf R.1) ℕ
      (structureOf R'.1) (KnightRealization.IsIso.structureOfEquiv he)
      (@Language.Equiv.symm knightLang ℕ ℕ (structureOf R.1) (codeStructure R)
        (ofStructureEquiv (structureOf R.1))))

/-- Isomorphism classes of coded `ℕ`-models of `T` to isomorphism classes of `ℕ`-models of
`S^ω`. -/
noncomputable def classOfCode :
    Quotient (isoSetoid knightSentence) → Quotient knightModelSetoid :=
  Quotient.map realizationOfCode fun _ _ h => realizationOfCode_rel h

/-- Isomorphism classes of `ℕ`-models of `S^ω` to isomorphism classes of coded `ℕ`-models of
`T`. -/
noncomputable def classOfModel :
    Quotient knightModelSetoid → Quotient (isoSetoid knightSentence) :=
  Quotient.map codeOfModel fun _ _ h => codeOfModel_rel h

/-- **Prop. 3.3.5, isomorphism classes**: the countable (`ℕ`-carrier) models of `T` up to
isomorphism are in bijection with the models of `S^ω` on `ℕ` up to isomorphism. -/
noncomputable def isoClassEquiv :
    Quotient (isoSetoid knightSentence) ≃ Quotient knightModelSetoid where
  toFun := classOfCode
  invFun := classOfModel
  left_inv := by
    refine Quotient.ind fun c => Quotient.sound ?_
    refine isoSetoid_r_iff.mpr ⟨?_⟩
    -- code (structureOf (toRealization c)) ≃ structureOf (toRealization c) ≃ c
    exact @Language.Equiv.comp knightLang ℕ ℕ (codeStructure (realizationOfCode c))
      (structureOf (@toRealization ℕ c.1.toStructure)) ℕ c.1.toStructure
      (isKnightModel_of_mem c).structureOfToRealizationEquiv
      (@Language.Equiv.symm knightLang ℕ ℕ (structureOf (@toRealization ℕ c.1.toStructure))
        (codeStructure (realizationOfCode c)) (ofStructureEquiv _))
  right_inv := by
    refine Quotient.ind fun R => Quotient.sound ?_
    refine ⟨⟨Equiv.refl ℕ, fun t => ?_⟩⟩
    -- toRealization (code (structureOf R)) ≅ toRealization (structureOf R) = R
    have h := (IsKnightModel.isIso_toRealization (isKnightModel_of_mem (codeOfModel R))
      R.2.isKnightModel
      (@Language.Equiv.symm knightLang ℕ ℕ (structureOf R.1) (codeStructure R)
        (ofStructureEquiv _))) t
    rw [toRealization_structureOf_eval] at h
    exact h

/-- **`I(T, ℵ₀)` is the number of models of `S^ω` on `ℕ` up to isomorphism** (the transfer
#61 consumes).  Both sides live in `Cardinal.{1}` (`knightLang : Language.{0, 1}`;
`S ω n : Type 1`); no universe lifts are involved. -/
theorem natModelSpectrum_knightSentence :
    natModelSpectrum knightSentence = #(Quotient knightModelSetoid) :=
  mk_congr isoClassEquiv

/-- **All carrier tiers agree with the `ℕ` tier**: `T` has no finite models
(`hasNoFiniteModels_knightSentence`), so `allCountableSpectrum_eq_natModelSpectrum` applies. -/
theorem allCountableSpectrum_knightSentence :
    allCountableSpectrum knightSentence = natModelSpectrum knightSentence :=
  allCountableSpectrum_eq_natModelSpectrum hasNoFiniteModels_knightSentence

/-- The all-tier count is the number of models of `S^ω` on `ℕ` up to isomorphism. -/
theorem allCountableSpectrum_knightSentence_eq_mk :
    allCountableSpectrum knightSentence = #(Quotient knightModelSetoid) :=
  allCountableSpectrum_knightSentence.trans natModelSpectrum_knightSentence

/-! ### All countable carriers, through `codeModel` -/

section Coded

variable {M N : Type} [Countable M] [Countable N]

/-- The coded isomorphism class (`AllCodedIsoClasses knightSentence`) of a countable model of
`S^ω`: `codeModel` of its structure. -/
noncomputable def KnightRealization.IsModel.codedClass {R : KnightRealization omegaStage M}
    (hR : R.IsModel) : AllCodedIsoClasses knightSentence :=
  @codeModel knightLang _ knightSentence M (structureOf R) _ hR.realize_knightSentence

/-- Isomorphic countable models of `S^ω` have the same coded class. -/
theorem KnightRealization.IsModel.codedClass_eq_of_iso {R : KnightRealization omegaStage M}
    {R' : KnightRealization omegaStage N} (hR : R.IsModel) (hR' : R'.IsModel) {e : M ≃ N}
    (h : R.IsIso R' e) : hR.codedClass = hR'.codedClass :=
  @codeModel_eq_of_iso knightLang _ knightSentence M N (structureOf R) (structureOf R') _ _
    hR.realize_knightSentence hR'.realize_knightSentence
    (KnightRealization.IsIso.structureOfEquiv h)

/-- Countable models of `S^ω` with the same coded class are isomorphic. -/
theorem KnightRealization.IsModel.iso_of_codedClass_eq {R : KnightRealization omegaStage M}
    {R' : KnightRealization omegaStage N} (hR : R.IsModel) (hR' : R'.IsModel)
    (h : hR.codedClass = hR'.codedClass) : Nonempty (R.Iso R') := by
  obtain ⟨e⟩ := @iso_of_codeModel_eq knightLang _ knightSentence M N (structureOf R)
    (structureOf R') _ _ hR.realize_knightSentence hR'.realize_knightSentence h
  exact ⟨⟨@Language.Equiv.toEquiv knightLang M N (structureOf R) (structureOf R') e,
    KnightRealization.IsIso.of_structureOf hR hR' e⟩⟩

/-- **Every coded isomorphism class of countable models of `T` arises** from a countable model
of `S^ω`. -/
theorem KnightRealization.IsModel.codedClass_surjective (q : AllCodedIsoClasses knightSentence) :
    ∃ (M : Type) (_ : Countable M) (R : KnightRealization omegaStage M) (hR : R.IsModel),
      hR.codedClass = q := by
  obtain ⟨M, inst, hcount, hφ, rfl⟩ := codeModel_surjective q
  refine ⟨M, hcount, @toRealization M inst, @isModel_toRealization_of_realize M inst hφ, ?_⟩
  exact @codeModel_eq_of_iso knightLang _ knightSentence M M
    (structureOf (@toRealization M inst)) inst _ _ _ hφ
    ((@realize_knightSentence_iff M inst).mp hφ).structureOfToRealizationEquiv

end Coded

end VaughtConjecture.Knight

end

end _Consolidated_010

-- Source: VaughtConjecture.Knight.ClassTruth
section _Consolidated_011

/-! # Infinitary truth on actual model classes

Satisfaction descends to isomorphism classes through the sentence/model
correspondence alone. No receiving, terminal classification or stopping-rank
theorem enters. The historical namespace is retained for compatibility.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.StoppingRankFiltration
open TypeTower FirstOrder Language

/-- These are the isomorphism classes counted by Knight's sentence, via
`isoClassEquiv`; no second equivalence relation is introduced. -/
abbrev Classes := Quotient knightModelSetoid

/-- Infinitary truth descends to isomorphism classes by ordinary isomorphism
invariance of satisfaction. -/
def realizes (φ : knightLang.Sentenceω) : Classes → Prop :=
  Quotient.lift (fun R : KnightNatModel =>
    @Sentenceω.Realize knightLang φ ℕ (structureOf R.1)) (by
      intro R S h
      obtain ⟨e⟩ := knightModelSetoid_r_iff.mp h
      exact propext (@LomegaEquiv.of_equiv knightLang ℕ ℕ
        (structureOf R.1) (structureOf S.1)
        (KnightRealization.IsIso.structureOfEquiv e.2) φ))

@[simp] theorem realizes_mk (φ : knightLang.Sentenceω) (R : KnightNatModel) :
    realizes φ (Quotient.mk knightModelSetoid R) ↔
      @Sentenceω.Realize knightLang φ ℕ (structureOf R.1) := Iff.rfl

end VaughtConjecture.Knight.StoppingRankFiltration

end

end _Consolidated_011

-- Source: VaughtConjecture.Knight.ClassPresentation
section _Consolidated_012

/-! # The class quotient as a presentation of the coded models

`InfinitaryLogic`'s descriptive theorems for a countable relational language take a
**presentation** of the isomorphism classes: a map `classOf` from codes to a type `Q`,
surjective and constant on isomorphic codes, with a truth predicate on `Q` that reads back as
satisfaction on codes.  The counted class quotient `Classes` is such a presentation of the coded
models of `knightSentence`:

* `modelClass c` is the class of the coded model `c` (`isoClassEquiv` after `Quotient.mk`);
* `modelClass_surjective`, `modelClass_eq_of_iso`: the presentation laws;
* `realizes_modelClass`: class truth is satisfaction on the code.

Countability of classes and countability of codes remain distinct: `Q` carries no measurable
structure, and no measurable section of `modelClass` is chosen.  These are the actual
satisfaction equations consumed by the sentence-split, observable-constancy and
Scott-definability applications.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.StoppingRankFiltration

open FirstOrder Language

/-- The canonical class of a coded model.  No measurability of this map is asserted. -/
noncomputable def modelClass (c : ModelsOf knightSentence) : Classes :=
  isoClassEquiv (Quotient.mk (isoSetoid knightSentence) c)

theorem modelClass_surjective : Function.Surjective modelClass := by
  intro q
  obtain ⟨c, hc⟩ := Quotient.mk_surjective (isoClassEquiv.symm q)
  exact ⟨c, by rw [modelClass, hc, Equiv.apply_symm_apply]⟩

/-- Isomorphic codes have the same class. -/
theorem modelClass_eq_of_iso {c d : ModelsOf knightSentence}
    (h : (structureIsoSetoid knightLang).r c.1 d.1) : modelClass c = modelClass d :=
  congrArg isoClassEquiv (Quotient.sound (isoSetoid_r_iff.mpr h))

/-- **Class truth is satisfaction on the code.** -/
theorem realizes_modelClass (φ : knightLang.Sentenceω) (c : ModelsOf knightSentence) :
    realizes φ (modelClass c) ↔ c.1 ∈ ModelsOf φ := by
  change @Sentenceω.Realize knightLang φ ℕ (structureOf (realizationOfCode c).1) ↔ _
  exact (@LomegaEquiv.of_equiv knightLang ℕ ℕ
    (structureOf (realizationOfCode c).1) c.1.toStructure
    (isKnightModel_of_mem c).structureOfToRealizationEquiv φ).trans
    (FirstOrder.Language.SmallVocabulary.mem_modelsOf_iff_realize knightLang c.1 φ).symm

end VaughtConjecture.Knight.StoppingRankFiltration

end

end _Consolidated_012

-- Source: VaughtConjecture.Knight.ClassScottDefinitions
section _Consolidated_013

/-! # Scott sentences define every countable set of classes

This is the ordinary Scott-sentence argument through the sentence/model
correspondence. It uses no receiving, classification or rank analysis. In
particular countable disjunction includes empty and finite sets, and it asserts
neither effective enumeration nor a measurable choice of Scott sentences.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.StoppingRankFiltration
open FirstOrder Language

/-- Truth respects ordinary infinitary negation on the class quotient. -/
theorem realizes_not (φ : knightLang.Sentenceω) (q : Classes) :
    realizes φ.not q ↔ ¬ realizes φ q := by
  refine Quotient.inductionOn q fun R => ?_
  let := structureOf R.1
  exact BoundedFormulaω.realize_not φ

/-- Truth respects countable disjunction, including the empty disjunction. -/
theorem realizes_esup {ι : Type*} [Encodable ι] (φ : ι → knightLang.Sentenceω)
    (q : Classes) : realizes (BoundedFormulaω.esup φ) q ↔ ∃ i, realizes (φ i) q := by
  refine Quotient.inductionOn q fun R => ?_
  let := structureOf R.1
  exact BoundedFormulaω.realize_esup φ

/-- Ordinary Scott sentences isolate each class among the actual Knight models
(`InfinitaryLogic`'s `isolatedPresentation_of_surjective` on the class presentation).
This does not assign an effective or measurable Scott sentence to classes. -/
theorem exists_isolating_sentence (q : Classes) :
    ∃ φ : knightLang.Sentenceω, ∀ s : Classes, realizes φ s ↔ s = q :=
  isolatedPresentation_of_surjective (fun c : ModelsOf knightSentence => c.1) modelClass
    modelClass_surjective (fun _ _ h => modelClass_eq_of_iso h) realizes realizes_modelClass q

/-- Every countable class set is sentence-definable, by the standard Scott
sentence disjunction (`InfinitaryLogic`'s `exists_sentence_of_countable_of_presentation`).
The set may be empty. -/
theorem exists_sentence_of_countable {S : Set Classes} (hS : S.Countable) :
    ∃ φ : knightLang.Sentenceω, ∀ q : Classes, realizes φ q ↔ q ∈ S :=
  exists_sentence_of_countable_of_presentation (fun c : ModelsOf knightSentence => c.1)
    modelClass modelClass_surjective (fun _ _ h => modelClass_eq_of_iso h) realizes
    realizes_modelClass hS

end VaughtConjecture.Knight.StoppingRankFiltration

end

end _Consolidated_013

-- Source: VaughtConjecture.Knight.SpectrumAssembly
section _Consolidated_014

/-! # Conditional spectrum assembly for Knight's sentence (#61)

The final-assembly façade: everything between the open construction items and
`natModelSpectrum knightSentence = ℵ₁` is glue, and this module compiles all of it.

* `knightNatStopRank` — the intrinsic stopping rank on the actual quotient counted by
  the sentence, `Quotient knightModelSetoid`: descend
  `R ↦ stopRank R.atBlockZero` along `stopRank_eq_of_iso` (rank transport across
  isomorphism, `Iso.reduct`).
* `natModelSpectrum_knightSentence_eq_aleph_one_of_code_and_stopRank` — the
  **conditional** final theorem: an injective receipt code on the quotient (the #47/#57
  lane), pointwise totality `knightNatStopRank < ω₁` (the #30/#47 classification lane),
  and cofinality of the stopping ranks in `ω₁` (the #58 lane,
  `Knight/RankCofinality.lean`) give `natModelSpectrum knightSentence = ℵ₁`, via the
  compiled hybrid kernel (`mk_eq_aleph_one_of_code_and_cofinal`, applied through its
  pair-code instantiation `mk_eq_aleph_one_of_pair_code_and_cofinal`) and the
  correspondence `natModelSpectrum_knightSentence`.
* `natModelSpectrum_knightSentence_eq_aleph_one_of_code_and_modelwise_stopRank` — the
  modelwise façade: the rank hypotheses may be supplied directly on concrete
  `KnightNatModel`s; quotient transport is entirely automatic, so the #30/#58 results
  never need to be stated on quotients.

**CONDITIONAL.**  The hypotheses of both final theorems are exactly the open items of
the canonical remaining chain (docs/STATUS.md): the injective (failure level, cutoff)
receipt code (#47/#57), totality of the stopping rank below `ω₁` (#30/#47 +
classification), and rank cofinality's own inputs (#42 model existence + termination,
see `Knight/RankCofinality.lean`).  This module is assembly, not a claim of
completion: it certifies that no hidden correspondence, transport, or universe
obligation remains between those items and the exact spectrum.

**Provenance.**  Extracted from the user's finish-line probe
(`/tmp/VaughtFinishLineProbe.lean`, 2026-08-26, independently typechecked); the
trace-boundary probes of that file are out of scope here.

Construction-private: not exported from the root module (`TopProduction` precedent) —
conditional assembly stays out of the root cone until its hypotheses are discharged.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower Spectrum Cardinal

theorem blockStage_zero_le_omegaStage : blockStage 0 ≤ omegaStage := by
  rw [blockStage_zero]
  exact le_rfl

/-- The source-stage presentation used by `KnightNatModel`, recast at `blockStage 0`
(the stage of the rank layer, equal to `omegaStage` by `blockStage_zero`). -/
noncomputable def KnightNatModel.atBlockZero (R : KnightNatModel) :
    KnightRealization (blockStage 0) ℕ :=
  R.1.reduct blockStage_zero_le_omegaStage

/-- Rank transport across isomorphism, in the form the quotient descent needs:
isomorphic models have isomorphic block-zero recasts (`Iso.reduct`). -/
theorem KnightNatModel.iso_atBlockZero {R R' : KnightNatModel}
    (hi : Nonempty (R.1.Iso R'.1)) : Nonempty (R.atBlockZero.Iso R'.atBlockZero) := by
  obtain ⟨i⟩ := hi
  exact ⟨i.reduct blockStage_zero_le_omegaStage⟩

/-- **The intrinsic stopping rank on the actual quotient counted by the sentence**:
`stopRank ∘ atBlockZero` descends to `Quotient knightModelSetoid` along
`stopRank_eq_of_iso`. -/
noncomputable def knightNatStopRank : Quotient knightModelSetoid → Ordinal.{0} :=
  Quotient.lift
    (fun R : KnightNatModel =>
      KnightRealization.stopRank R.atBlockZero)
    (fun R R' h => by
      have hi : Nonempty (R.1.Iso R'.1) := knightModelSetoid_r_iff.mp h
      have hi' : Nonempty (R.atBlockZero.Iso R'.atBlockZero) :=
        KnightNatModel.iso_atBlockZero hi
      exact KnightRealization.stopRank_eq_of_iso hi')

@[simp] theorem knightNatStopRank_mk (R : KnightNatModel) :
    knightNatStopRank (Quotient.mk knightModelSetoid R) =
      KnightRealization.stopRank R.atBlockZero := rfl

/-- **Conditional final theorem** (#61 assembly; hypotheses are the open #47/#57, #30/#47,
and #58 items — see the module docstring): an injective receipt code on the quotient,
pointwise `knightNatStopRank < ω₁`, and cofinal stopping ranks give the exact spectrum
`natModelSpectrum knightSentence = ℵ₁`, via `natModelSpectrum_knightSentence` and the
hybrid kernel `mk_eq_aleph_one_of_pair_code_and_cofinal`.  No further glue obligation
remains. -/
theorem natModelSpectrum_knightSentence_eq_aleph_one_of_code_and_stopRank
    (code : Quotient knightModelSetoid →
      { δ : Ordinal.{0} // δ < (aleph 1).ord } × ℕ)
    (hinj : Function.Injective code)
    (hlt : ∀ q, knightNatStopRank q < (aleph 1).ord)
    (hcof : ∀ δ < (aleph 1).ord, ∃ q, δ < knightNatStopRank q) :
    Spectrum.natModelSpectrum knightSentence = aleph 1 := by
  rw [natModelSpectrum_knightSentence]
  exact Spectrum.mk_eq_aleph_one_of_pair_code_and_cofinal code hinj
    knightNatStopRank hlt hcof

/-- **Modelwise façade** for the conditional final theorem (#61; same open hypotheses):
the rank hypotheses may be supplied directly on concrete `KnightNatModel`s — as the
#30 totality and #58 cofinality lanes naturally produce them — with quotient transport
entirely automatic. -/
theorem natModelSpectrum_knightSentence_eq_aleph_one_of_code_and_modelwise_stopRank
    (code : Quotient knightModelSetoid →
      { δ : Ordinal.{0} // δ < (aleph 1).ord } × ℕ)
    (hinj : Function.Injective code)
    (hlt : ∀ R : KnightNatModel,
      KnightRealization.stopRank R.atBlockZero < (aleph 1).ord)
    (hcof : ∀ δ < (aleph 1).ord, ∃ R : KnightNatModel,
      δ < KnightRealization.stopRank R.atBlockZero) :
    Spectrum.natModelSpectrum knightSentence = aleph 1 := by
  apply natModelSpectrum_knightSentence_eq_aleph_one_of_code_and_stopRank code hinj
  · intro q
    refine Quotient.inductionOn q ?_
    exact hlt
  · intro δ hδ
    obtain ⟨R, hR⟩ := hcof δ hδ
    exact ⟨Quotient.mk knightModelSetoid R, hR⟩

end VaughtConjecture.Knight

end

end _Consolidated_014

-- Source: VaughtConjecture.Knight.Terminal
section _Consolidated_015

/-! # Terminal invariants: provisional values, characteristic arity, anchors, hollowness

The invariants Knight reads off a model at (what will be) its stopping level (#48; parent #9):

* **provisional values** `p⁺` (Def. 5.3.1): for a stage type `p ∈ S^α_n`, the guess — made from
  `p` alone — at what an expansion to `S^{α+ω}` could assign to each cell labelled `∞`
  (`StageType.someProvisionalValue`, with the paper's `K^p` as `StageType.topGrade`);
* **stabilized values** (Def. 5.3.9, graph form): the value `M⁺(Ξ)` — `γ` if the provisional
  values of (the images of) `Ξ` are `γ` on a dominating set of labelled extensions, `∞`
  otherwise (`KnightRealization.StabilizesTo`, `HasStableValue`);
* **characteristic arity** (Def. 5.4.1): `K ∈ ω ∪ {∞}` with `α + K` the supremum of all
  stabilized values, `∞` if no finite `K` works (`KnightRealization.IsCharacteristicArity`
  in `IsLUB` form, `characteristicArity : ℕ∞`);
* **anchor at infinity** and **hollowness** (Def. 5.4.2): a cell minimal at infinity for the
  semantic rows of all high-grade `∞`-cells over all extensions
  (`KnightRealization.IsInfinityAnchor`, `HasInfinityAnchor`); `M` is **hollow** iff no anchor
  at infinity exists (`KnightRealization.IsHollow`).

All of it is proved isomorphism-invariant (the acceptance test of #48), through the single
bundled transport `IsIso.terminalProfile_eq` — see *One datum, one profile* below.

## Paper fidelity (the guardrails of #48)

These are transcriptions of Knight's §5.3–§5.4, **not** Knight-VC's cash-outs:

* `characteristicArity` is Def. 5.4.1 (supremum of the stabilized provisional values), **not**
  Knight-VC's `charArity` (the *distinguishing* arity: the supremum of arities at which tuples
  agreeing on proper faces receive different types) — banned identification 2 of
  `docs/TERMINOLOGY.md`.
* `IsHollow` is Def. 5.4.2 (no anchor at infinity), **not** orbit homogeneity (Knight-VC's
  `IsHollow`, since renamed `IsOrbitHomogeneous` there) — banned identification 1.  Orbit
  homogeneity and distinguishing arity are *not defined in this module at all* (`docs/DESIGN.md`
  §7: diagnostics only, never terminal invariants).
* `someProvisionalValue` is **cell-dependent**, as in Def. 5.3.1 — clause 2.(a) caps at `α + K^p`
  with `K^p` computed from `p`, clause 2.(b) reads the band index off the semantic row of a
  full-scope `∞`-cell of grade `K^p`.  Knight-VC's `topLiftType` applied a uniform cap
  (KVC-d3, sibling-only); that reroute is not re-imported.

Deviations / readings, recorded (`docs/CONCORDANCE.md` §5.3–§5.4):

* Def. 5.3.1 leaves clause 2 without a value when neither subclause applies; here the
  definition falls back to `⊤`, and `StageType.exists_provisionalBand` proves the fallback
  **unreachable** (clause 2 is total: availability of Def. 2.5.4(2) plus completeness of
  Def. 2.5.15 produce a full-scope `∞`-cell of grade `K^p` whose row decides `Ξ`), so
  `someProvisionalValue` never takes the value `⊤` (`someProvisionalValue_ne_top`) and is bounded by
  `α + K^p` (`someProvisionalValue_le`) — the paper's `p⁺(Ξ) ∈ {-∞} ∪ (α + ω) `.
* Lemma 5.3.2 (the band index is independent of the witnessing cell `Θ`) is a consistency
  theorem the paper needs for well-definedness; here the definition selects the **least** band
  index, so it is deterministic without that lemma, which can be proved later (#51)
  as `ProvisionalBand p Ξ i → ProvisionalBand p Ξ j → i = j` under `¬ ProvisionalCap`.
* Def. 5.3.9's "dominating (equivalently coinitial) set of finite subsets `A`" is transcribed
  on tuples: every tuple `s` admits a labelled common extension of `s` and the base tuple on
  which the transported provisional value is `γ` (`StabilizesTo`).  The equivalence of the
  dominating and coinitial readings (Cor. 5.3.8, via amalgamation) is a model theorem, not part
  of the definition.  Uniqueness of the stabilized value needs directedness of labelled
  extensions, i.e. the model axioms — a §5.3 lemma for #51, not assumed here.
* Def. 5.4.2's anchor is required to satisfy `p(∞̃) = ∞` (`IsInfinityAnchor.label_top`).  The
  printed definition does not state this clause, but it is implicit in the notation `∞̃`, in the
  surrounding Uniformity discussion (the candidate values are the `M⁺(Ξ)` of cells with
  `M(Ξ) = ∞`), and in the proof of Lemma 5.5.1 (which reads `M⁺(∞̃) ∈ [α, α+ω) ∪ {∞}`,
  excluding `M⁺(∞̃) < α` without comment).
* Def. 5.4.2 is framed "suppose `M` is a model of `S^α` of characteristic arity `K`,
  `0 < K ≤ ∞`"; the predicates here are stated for every Knight realization, and the framing
  hypothesis belongs to the consumers (the prolongation-or-defect split, #52).

## One datum, one profile (review requirement on #48)

Every invariant of this module is computed from **one level-owned datum**: the realization
`R : KnightRealization α M` itself (once histories land — #30/#31 — the terminal witness at the
stopping level `blockLevel (stopRank R)`, `Knight/Rank.lean`).  No invariant chooses its own
witness: `StabilizesTo`, `IsCharacteristicArity` and `IsInfinityAnchor` are intrinsic `∀`/`∃`
statements over the labelled tuples of the same `R`.  The derived invariants are bundled in a
single record, `TerminalProfile`, produced by the single function
`KnightRealization.terminalProfile`; characteristic arity and hollowness are its projections,
and isomorphism transport is proved **once**, for the profile
(`IsIso.terminalProfile_eq`, `terminalProfile_eq_of_iso`), with
`characteristicArity_eq_of_iso` and `isHollow_iff_of_iso` inherited as projections.  Knight-VC's
literal branch showed that independently chosen witnesses for the three terminal invariants are
a coherence trap; this module keeps a single source of truth.  **Core data** (finite cores,
Def. 7.3.1 — banned identification 3: a finite core is not a root type) belongs to §7; its
eventual shared owner is the **linked stop / terminal realization** (#31), not this record —
no promise is made that a chosen core becomes another `TerminalProfile` field.  `TerminalCode`
(#57) encodes the *classified branch*, built from this profile together with the core
information owned by the linked stop; whatever owns the core, it must be derived from the
shared datum, never an independently chosen witness.

## Review boundary: no canonical expansion is assumed

Knight's **literal** invariants are defined without silently assuming a canonical expansion:

* the definitions are functions of an **explicitly supplied level-owned datum** — the
  realization `R` (the terminal witness, once the block-step/history layer #30/#51 supplies
  it); nothing here presupposes that an expansion `M⁺` exists, is unique, or is canonical;
* no invariant is obtained by a noncanonical choice: `someProvisionalValue` is a deterministic
  rule on `p`'s own rows (`Classical` enters only as *decidability of the defining
  propositions*, never as a `Classical.choice`-selected witness; the branch value is uniquely
  characterized — cap, else the least band index), `characteristicArity` reads the unique `K`
  of `IsCharacteristicArity` (`IsCharacteristicArity.unique`), and Def. 5.3.9 enters only as
  a **graph** (`HasStableValue`), never as a chosen function;
* **deferred obligations (named, not proved here, no surrogate proved instead)**:
  1. *stabilized-value functionality* — for models, `HasStableValue` is single-valued
     (directedness of labelled extensions; Lemma 5.3.7 / Cor. 5.3.8) — **proved**:
     `HasStableValue.unique` (`Knight/ProvisionalRatchet.lean`);
  2. *band-index independence* (Lemma 5.3.2: the clause 2.(b) index does not depend on the
     witnessing `Θ`) — a consistency theorem, **proved**: `ProvisionalBand.unique`,
     `IsProvisionalValue.unique` (`Knight/ProvisionalUniqueness.lean`; the definition does
     not need it: the least index is selected);
  3. *witness-choice independence of the terminal profile* — **removed from the promised
     obligations** (review 2026-08-24): under selected-code fibre counting (#57 chooses one
     representative, stop witness, branch datum and code per class, and proves only that equal
     selected codes give isomorphic sources), no independence theorem is needed; the profile
     describes the one supplied realization.  Universal expansion uniqueness (Lemma 5.5.2)
     remains a mainline cut.

## What awaits histories (#30/#31)

Nothing here depends on the stopping rank: the invariants are defined at every limit stage,
which is exactly the paper's setting (Defs. 5.4.1/5.4.2 are stated for models of `S^α`).  The
*terminal* reading — the profile of the terminal witness at `stopLevel R` — needs the selected
history/linked-stop layer to produce that witness; the classifier (#53/#57) will consume
`terminalProfile` of linked stops.  The expansion operator `M⁺` as a stage-type family
(Def. 5.3.9 as an *object*, Lemma 5.3.10) stays proof-internal (#51,
`docs/CONCORDANCE.md` §5.3); this module only defines its value graph.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower Value ExtOrd VaughtConjecture.AmalgamationPlan
open CellScheme.restrictFace (toCell)

universe w w'

/-! ### Transport of cells along a restriction

`typeMap f q = some p` exhibits `p` as the `f`-restriction of `q`; the paper treats the domain
of `p` as a literal subset of the domain of `q`, and `mapCell` is that inclusion in the indexed
encoding: the cell of `q` underlying a cell of `p` (`toCell` after transporting along the
restriction equation).  Labels and grades are preserved (`label_mapCell`, `grade_mapCell`) —
the encoded form of Def. 3.2.5 ("`M(Ξ)` is the value taken by `p(Ξ)` for all relevant `p`"). -/

namespace StageType

variable {α : Ordinal.{0}} {m n : ℕ}

/-- If `typeMap f q = some p`, the range of `f` is a visible face of the plan of `q`. -/
theorem visible_of_typeMap_eq_some {q : S α n} {p : S α m} {f : Fin m ↪ Fin n}
    (h : typeMap f q = some p) : Finset.univ.image f ∈ q.scheme.scheme.plan :=
  (typeMap_isSome_iff f q).mp (by rw [h]; rfl)

/-- If `typeMap f q = some p`, then `p` is the face restriction of `q` along `f`. -/
theorem restrictFace_eq_of_typeMap_eq_some {q : S α n} {p : S α m} {f : Fin m ↪ Fin n}
    (h : typeMap f q = some p) : q.restrictFace f (visible_of_typeMap_eq_some h) = p := by
  have h' := typeMap_eq_some f q (visible_of_typeMap_eq_some h)
  rw [h'] at h
  exact Option.some_injective _ h

/-- The cell of `q` underlying a cell of its restriction `p` (the paper's `Ξ ∈ dom p ⊆ dom q`):
transport along the restriction equation, then the cell map `toCell` of the face
restriction. -/
noncomputable def mapCell {q : S α n} {p : S α m} {f : Fin m ↪ Fin n}
    (h : typeMap f q = some p) (Xi : Cell p.scheme.scheme) : Cell q.scheme.scheme :=
  toCell q.scheme.scheme f (visible_of_typeMap_eq_some h)
    (SemScheme.castCell (congrArg StageType.scheme (restrictFace_eq_of_typeMap_eq_some h).symm)
      Xi)

/-- The label of the underlying cell is the label of the restricted cell (Def. 3.2.5: the
cells of `dom p` carry the same values in `q`). -/
theorem label_mapCell {q : S α n} {p : S α m} {f : Fin m ↪ Fin n}
    (h : typeMap f q = some p) (Xi : Cell p.scheme.scheme) :
    q.label (mapCell h Xi) = p.label Xi := by
  obtain ⟨hr, rfl⟩ : ∃ hr, q.restrictFace f hr = p :=
    ⟨visible_of_typeMap_eq_some h, restrictFace_eq_of_typeMap_eq_some h⟩
  rfl

/-- The grade of the underlying cell is the grade of the restricted cell. -/
theorem grade_mapCell {q : S α n} {p : S α m} {f : Fin m ↪ Fin n}
    (h : typeMap f q = some p) (Xi : Cell p.scheme.scheme) :
    q.scheme.scheme.grade (mapCell h Xi) = p.scheme.scheme.grade Xi := by
  obtain ⟨hr, rfl⟩ : ∃ hr, q.restrictFace f hr = p :=
    ⟨visible_of_typeMap_eq_some h, restrictFace_eq_of_typeMap_eq_some h⟩
  rfl

/-! ### The top grade `K^p` and the provisional values `p⁺` (Def. 5.3.1)

For `p ∈ S^α_n` the information relevant to expanding beyond `α` is: which cells carry `∞`,
and the semantic rows of the full-scope `∞`-cells of maximal grade.  `K^p` is that maximal
grade; `p⁺(Ξ)` is the value in `[α, α + K^p]` that the rows force, if any. -/

/-- The grades of full-scope cells labelled `∞`: the set whose supremum is the paper's `K^p`
(Def. 5.3.1 clause 2: "`K^p` is the greatest natural number such that for some
`Θ ∈ D^{A,K^p}`, `p(Θ) = ∞`"). -/
def topGrades (p : S α n) : Set ℕ :=
  {k | ∃ Θ : Cell p.scheme.scheme, p.scheme.scheme.scope Θ = Finset.univ ∧
    p.scheme.scheme.grade Θ = k ∧ p.label Θ = ⊤}

theorem topGrades_bddAbove (p : S α n) : BddAbove p.topGrades := by
  refine ⟨n, fun k hk => ?_⟩
  obtain ⟨Θ, hsc, rfl, -⟩ := hk
  have h1 := p.scheme.scheme.grade_le_card_scope Θ
  rw [hsc] at h1
  simpa using h1

/-- The paper's `K^p` (Def. 5.3.1): the greatest grade of a full-scope `∞`-cell (`0` when
there is none — under clause 2 the set is nonempty, `grade_mem_topGrades`). -/
noncomputable def topGrade (p : S α n) : ℕ := sSup p.topGrades

/-- If any cell of `p` is labelled `∞`, some full-scope cell of the same grade is labelled `∞`
(availability, Def. 2.5.4(2), against the full-scope cell of that grade provided by
completeness, Def. 2.5.15) — so the defining set of `K^p` is nonempty whenever clause 2 of
Def. 5.3.1 applies. -/
theorem grade_mem_topGrades {p : S α n} {Xi : Cell p.scheme.scheme} (hXi : p.label Xi = ⊤) :
    p.scheme.scheme.grade Xi ∈ p.topGrades := by
  have hmem : ((Finset.univ : Finset (Fin n)), p.scheme.scheme.grade Xi) ∈
      Plan.gradedPlan p.scheme.scheme.plan := by
    refine Plan.mem_gradedPlan.mpr
      ⟨p.scheme.scheme.isPlan.domain_mem, p.scheme.scheme.grade_pos Xi, ?_⟩
    have h1 := p.scheme.scheme.grade_le_card_scope Xi
    exact h1.trans (Finset.card_le_card (Finset.subset_univ _))
  obtain ⟨d, hd⟩ := p.scheme.complete _ hmem
  have hd' := Prod.ext_iff.mp hd
  have hscope : p.scheme.scheme.scope Xi ⊆ p.scheme.scheme.scope d := by
    rw [show p.scheme.scheme.scope d = Finset.univ from hd'.1]
    exact Finset.subset_univ _
  have hgrade : p.scheme.scheme.grade Xi = p.scheme.scheme.grade d := hd'.2.symm
  obtain ⟨Xi', hcell, hle⟩ := p.respects.availability Xi d hscope hgrade
  have hXi' := Prod.ext_iff.mp (hcell.trans hd)
  refine ⟨Xi', hXi'.1, hXi'.2, ?_⟩
  rw [hXi] at hle
  exact top_le_iff.mp hle

/-- Clause 2.(a) of Def. 5.3.1: some full-scope `∞`-cell `Θ` of grade `K^p` sees, below
itself, an `∞`-cell `Σ` with `E(Θ)(Σ) ⊔⁺_{K^p} K^p ≤ E(Θ)(Ξ)` — the evidence in `p` that
`M⁺(Ξ)` is at least `α + K^p`.  Then `p⁺(Ξ) = α + K^p`. -/
def ProvisionalCap (p : S α n) (Xi : Cell p.scheme.scheme) : Prop :=
  ∃ (Θ : Cell p.scheme.scheme)
    (hXi : GradedLe (p.scheme.scheme.cell Xi) (p.scheme.scheme.cell Θ))
    (Sig : p.scheme.scheme.below (p.scheme.scheme.cell Θ)),
    p.scheme.scheme.scope Θ = Finset.univ ∧ p.scheme.scheme.grade Θ = p.topGrade ∧
    p.label Θ = ⊤ ∧ p.label Sig.1 = ⊤ ∧
    extVisibilityReplace (p.scheme.rows.E Θ Sig) p.topGrade p.topGrade ≤
      p.scheme.rows.E Θ ⟨Xi, hXi⟩

/-- Clause 2.(b) of Def. 5.3.1: some full-scope `∞`-cell `Θ` of grade `K^p` has
`E(Θ)(Ξ) = E(Θ)(Ξ) ⊔⁺_{K^p} i` — the row pins the value `α + i`.  Then `p⁺(Ξ) = α + i`.
(Independence of `i` from `Θ` is Lemma 5.3.2, a consistency theorem — not needed here:
`someProvisionalValue` selects the least band index, and under `¬ ProvisionalCap` every witness
forces `i < K^p`, `ProvisionalBand.lt_topGrade`.) -/
def ProvisionalBand (p : S α n) (Xi : Cell p.scheme.scheme) (i : ℕ) : Prop :=
  ∃ (Θ : Cell p.scheme.scheme)
    (hXi : GradedLe (p.scheme.scheme.cell Xi) (p.scheme.scheme.cell Θ)),
    p.scheme.scheme.scope Θ = Finset.univ ∧ p.scheme.scheme.grade Θ = p.topGrade ∧
    p.label Θ = ⊤ ∧
    p.scheme.rows.E Θ ⟨Xi, hXi⟩ =
      extVisibilityReplace (p.scheme.rows.E Θ ⟨Xi, hXi⟩) p.topGrade i

/-- **A provisional value `p⁺(Ξ)`** (Def. 5.3.1, cell-dependent — not Knight-VC's uniform
`topLiftType` cap, KVC-d3): clause 1 keeps the label when it is not `∞`; clause 2.(a) caps at
`α + K^p`; clause 2.(b) reads the **least** band index off a witnessing row.  The final `⊤`
branch is unreachable (`exists_provisionalBand`, `someProvisionalValue_ne_top`): the paper leaves
clause 2 partial and the totality is availability + completeness.

This function is a **witness/chooser**, not the primary interface: the API works with the
relation `IsProvisionalValue` (Def. 5.3.1 as a graph), and this chooser only discharges its
totality (`isProvisionalValue_someProvisionalValue`).  Band-index independence (Lemma 5.3.2,
`ProvisionalBand.unique` in `Knight/ProvisionalUniqueness.lean`) makes the relation
single-valued, so the chooser computes *the* value (`isProvisionalValue_iff`). -/
noncomputable def someProvisionalValue (p : S α n) (Xi : Cell p.scheme.scheme) : ExtOrd :=
  open Classical in
  if p.label Xi = ⊤ then
    if p.ProvisionalCap Xi then ofOrd (α + p.topGrade)
    else if h : ∃ i, p.ProvisionalBand Xi i then ofOrd (α + Nat.find h)
    else ⊤
  else p.label Xi

theorem someProvisionalValue_of_ne_top {p : S α n} {Xi : Cell p.scheme.scheme}
    (h : p.label Xi ≠ ⊤) : p.someProvisionalValue Xi = p.label Xi := by
  unfold someProvisionalValue
  rw [ite_eq_right h]

theorem someProvisionalValue_of_cap {p : S α n} {Xi : Cell p.scheme.scheme}
    (htop : p.label Xi = ⊤) (hcap : p.ProvisionalCap Xi) :
    p.someProvisionalValue Xi = ofOrd (α + p.topGrade) := by
  unfold someProvisionalValue
  rw [ite_eq_left htop, ite_eq_left hcap]

/-- **Clause 2 of Def. 5.3.1 is total**: if `p(Ξ) = ∞` and clause 2.(a) does not apply, some
band witnesses clause 2.(b).  Proof: `K^p ∈ topGrades` (`grade_mem_topGrades` at `Ξ` plus
`Nat.sSup_mem`) provides a full-scope `∞`-cell `Θ` of grade `K^p` with `Ξ` below it; the row
value `E(Θ)(Ξ)` cannot be `-∞`, `∞`, or self-visible at `K^p` (each would fire clause 2.(a)
with `Σ := Ξ`), so it is an ordinal with finite part `< K^p`, and that finite part is the
band. -/
theorem exists_provisionalBand {p : S α n} {Xi : Cell p.scheme.scheme}
    (htop : p.label Xi = ⊤) (hcap : ¬ p.ProvisionalCap Xi) :
    ∃ i, p.ProvisionalBand Xi i := by
  have hmem := grade_mem_topGrades htop
  have hbdd := p.topGrades_bddAbove
  have hK : p.topGrade ∈ p.topGrades := Nat.sSup_mem ⟨_, hmem⟩ hbdd
  obtain ⟨Θ, hsc, hgr, hΘtop⟩ := hK
  have hXile : p.scheme.scheme.grade Xi ≤ p.topGrade := le_csSup hbdd hmem
  have hXimem : GradedLe (p.scheme.scheme.cell Xi) (p.scheme.scheme.cell Θ) := by
    refine ⟨?_, ?_⟩
    · change p.scheme.scheme.scope Xi ⊆ p.scheme.scheme.scope Θ
      rw [hsc]
      exact Finset.subset_univ _
    · change p.scheme.scheme.grade Xi ≤ p.scheme.scheme.grade Θ
      rw [hgr]
      exact hXile
  have hnotself :
      extVisibilityReplace (p.scheme.rows.E Θ ⟨Xi, hXimem⟩) p.topGrade p.topGrade ≠
        p.scheme.rows.E Θ ⟨Xi, hXimem⟩ := fun hself =>
    hcap ⟨Θ, hXimem, ⟨Xi, hXimem⟩, hsc, hgr, hΘtop, htop, le_of_eq hself⟩
  rcases ExtOrd.cases (p.scheme.rows.E Θ ⟨Xi, hXimem⟩) with hbot | htop' | ⟨β, hβ⟩
  · rw [hbot] at hnotself
    exact absurd rfl hnotself
  · rw [htop'] at hnotself
    exact absurd rfl hnotself
  · rw [hβ, extVisibilityReplace_ofOrd] at hnotself
    have hfp : finitePart β < p.topGrade := by
      by_contra hge
      exact hnotself (congrArg ofOrd ((visibilityReplace_self_iff β _).mpr (not_lt.mp hge)))
    refine ⟨finitePart β, Θ, hXimem, hsc, hgr, hΘtop, ?_⟩
    have hvr : visibilityReplace β p.topGrade (finitePart β) = β := by
      unfold visibilityReplace ordinalReplace
      rw [ite_eq_left hfp]
      exact decomposition β
    rw [hβ, extVisibilityReplace_ofOrd, hvr]

/-- Under `¬` clause 2.(a), every band index is `< K^p` (it is the finite part of an ordinal
row value that is not self-visible at `K^p`). -/
theorem ProvisionalBand.lt_topGrade {p : S α n} {Xi : Cell p.scheme.scheme} {i : ℕ}
    (h : p.ProvisionalBand Xi i) (htop : p.label Xi = ⊤) (hcap : ¬ p.ProvisionalCap Xi) :
    i < p.topGrade := by
  obtain ⟨Θ, hXimem, hsc, hgr, hΘtop, heq⟩ := h
  have hnotself :
      extVisibilityReplace (p.scheme.rows.E Θ ⟨Xi, hXimem⟩) p.topGrade p.topGrade ≠
        p.scheme.rows.E Θ ⟨Xi, hXimem⟩ := fun hself =>
    hcap ⟨Θ, hXimem, ⟨Xi, hXimem⟩, hsc, hgr, hΘtop, htop, le_of_eq hself⟩
  rcases ExtOrd.cases (p.scheme.rows.E Θ ⟨Xi, hXimem⟩) with hbot | htop' | ⟨β, hβ⟩
  · rw [hbot] at hnotself
    exact absurd rfl hnotself
  · rw [htop'] at hnotself
    exact absurd rfl hnotself
  · rw [hβ, extVisibilityReplace_ofOrd] at hnotself heq
    have hfp : finitePart β < p.topGrade := by
      by_contra hge
      exact hnotself (congrArg ofOrd ((visibilityReplace_self_iff β _).mpr (not_lt.mp hge)))
    have hβeq : β = limitPart β + (i : Ordinal) := by
      have h0 := ofOrd_inj.mp heq
      unfold visibilityReplace ordinalReplace at h0
      rwa [ite_eq_left hfp] at h0
    have hcast : (i : Ordinal.{0}) = (finitePart β : Ordinal.{0}) :=
      add_left_cancel (hβeq.symm.trans (decomposition β).symm)
    have : i = finitePart β := by exact_mod_cast hcast
    omega

/-- The band branch of `someProvisionalValue`: when `p(Ξ) = ∞` and clause 2.(a) fails, the value
is `α + i` for a band index `i < K^p`. -/
theorem someProvisionalValue_of_band {p : S α n} {Xi : Cell p.scheme.scheme}
    (htop : p.label Xi = ⊤) (hcap : ¬ p.ProvisionalCap Xi) :
    ∃ i, p.ProvisionalBand Xi i ∧ i < p.topGrade ∧
      p.someProvisionalValue Xi = ofOrd (α + i) := by
  have hex := exists_provisionalBand htop hcap
  classical
  refine ⟨Nat.find hex, Nat.find_spec hex,
    (Nat.find_spec hex).lt_topGrade htop hcap, ?_⟩
  unfold someProvisionalValue
  rw [ite_eq_left htop, ite_eq_right hcap, dite_eq_left hex]

/-- **Def. 5.3.1 as a graph — the primary interface**: `v` is a provisional value of the cell
`Ξ` in `p`.  Clause 1 (`p(Ξ) < ∞`): `v = p(Ξ)`; clause 2.(a): `v = α + K^p`; clause 2.(b):
`v = α + i` for **some** band index `i`.  Stated relationally so that no noncanonical
selection enters the API: Lemma 5.3.2 (band-index independence of the witnessing `Θ`, a
consistency theorem, `ProvisionalBand.unique` in `Knight/ProvisionalUniqueness.lean`) makes the
relation single-valued (`IsProvisionalValue.unique`); `someProvisionalValue` (the least band
index) is a witness of totality (`isProvisionalValue_someProvisionalValue`) and computes the
unique value (`isProvisionalValue_iff`), but is not part of the primary interface. -/
def IsProvisionalValue (p : S α n) (Xi : Cell p.scheme.scheme) (v : ExtOrd) : Prop :=
  (p.label Xi ≠ ⊤ ∧ v = p.label Xi) ∨
  (p.label Xi = ⊤ ∧ p.ProvisionalCap Xi ∧ v = ofOrd (α + p.topGrade)) ∨
  (p.label Xi = ⊤ ∧ ¬ p.ProvisionalCap Xi ∧
    ∃ i, p.ProvisionalBand Xi i ∧ v = ofOrd (α + i))

/-- The chooser realizes the relation (totality witness; the choice — least band index — is
canonical only in the sense of being deterministic, and is not exposed by the relational
interface). -/
theorem isProvisionalValue_someProvisionalValue (p : S α n) (Xi : Cell p.scheme.scheme) :
    p.IsProvisionalValue Xi (p.someProvisionalValue Xi) := by
  by_cases htop : p.label Xi = ⊤
  · by_cases hcap : p.ProvisionalCap Xi
    · exact Or.inr (Or.inl ⟨htop, hcap, someProvisionalValue_of_cap htop hcap⟩)
    · obtain ⟨i, hband, -, hval⟩ := someProvisionalValue_of_band htop hcap
      exact Or.inr (Or.inr ⟨htop, hcap, i, hband, hval⟩)
  · exact Or.inl ⟨htop, someProvisionalValue_of_ne_top htop⟩

/-- Def. 5.3.1 is total: every cell has a provisional value. -/
theorem exists_isProvisionalValue (p : S α n) (Xi : Cell p.scheme.scheme) :
    ∃ v, p.IsProvisionalValue Xi v :=
  ⟨_, isProvisionalValue_someProvisionalValue p Xi⟩

/-- No provisional value is `∞` — the paper's codomain `{-∞} ∪ [0, α + ω)` of Def. 5.3.1. -/
theorem IsProvisionalValue.ne_top {p : S α n} {Xi : Cell p.scheme.scheme} {v : ExtOrd}
    (h : p.IsProvisionalValue Xi v) : v ≠ ⊤ := by
  rcases h with ⟨hne, rfl⟩ | ⟨-, -, rfl⟩ | ⟨-, -, i, -, rfl⟩
  · exact hne
  · exact ofOrd_ne_top _
  · exact ofOrd_ne_top _

/-- Every provisional value is `≤ α + K^p` (the conservative-estimate reading after
Def. 5.3.1). -/
theorem IsProvisionalValue.le {p : S α n} {Xi : Cell p.scheme.scheme} {v : ExtOrd}
    (h : p.IsProvisionalValue Xi v) : v ≤ ofOrd (α + p.topGrade) := by
  rcases h with ⟨hne, rfl⟩ | ⟨-, -, rfl⟩ | ⟨htop, hcap, i, hband, rfl⟩
  · rcases p.label_bound Xi with hlt | htop'
    · refine le_of_lt (hlt.trans_le (ofOrd_le_ofOrd.mpr ?_))
      simp
    · exact absurd htop' hne
  · exact le_rfl
  · rw [ofOrd_le_ofOrd]
    have hcast : (i : Ordinal.{0}) < (p.topGrade : Ordinal.{0}) := by
      exact_mod_cast hband.lt_topGrade htop hcap
    exact add_le_add (le_refl α) hcast.le

/-- `p⁺` never takes the value `∞` — the paper's codomain `{-∞} ∪ [0, α + ω)` of Def. 5.3.1
(clause 2 is total, `exists_provisionalBand`). -/
theorem someProvisionalValue_ne_top (p : S α n) (Xi : Cell p.scheme.scheme) :
    p.someProvisionalValue Xi ≠ ⊤ := by
  by_cases htop : p.label Xi = ⊤
  · by_cases hcap : p.ProvisionalCap Xi
    · rw [someProvisionalValue_of_cap htop hcap]
      exact ofOrd_ne_top _
    · obtain ⟨i, -, -, hval⟩ := someProvisionalValue_of_band htop hcap
      rw [hval]
      exact ofOrd_ne_top _
  · rw [someProvisionalValue_of_ne_top htop]
    exact htop

/-- `p⁺(Ξ) ≤ α + K^p` (the conservative-estimate reading after Def. 5.3.1). -/
theorem someProvisionalValue_le (p : S α n) (Xi : Cell p.scheme.scheme) :
    p.someProvisionalValue Xi ≤ ofOrd (α + p.topGrade) := by
  by_cases htop : p.label Xi = ⊤
  · by_cases hcap : p.ProvisionalCap Xi
    · rw [someProvisionalValue_of_cap htop hcap]
    · obtain ⟨i, -, hlt, hval⟩ := someProvisionalValue_of_band htop hcap
      rw [hval, ofOrd_le_ofOrd]
      have hcast : (i : Ordinal.{0}) < (p.topGrade : Ordinal.{0}) := by exact_mod_cast hlt
      exact add_le_add (le_refl α) hcast.le
  · rw [someProvisionalValue_of_ne_top htop]
    rcases p.label_bound Xi with hlt | htop'
    · refine le_of_lt (hlt.trans_le (ofOrd_le_ofOrd.mpr ?_))
      simp
    · exact absurd htop' htop

end StageType

/-! ### Stabilized values (Def. 5.3.9, graph form) and the terminal invariants -/

namespace KnightRealization

open StageType

variable {α : LimitStage} {M : Type w}

/-- **Def. 5.3.9, dominating form**: the provisional values of (the images of) the cell `Ξ` of
`p` — intended as the type of `R` at `t` — stabilize to `γ` on a dominating set of labelled
tuples: every tuple `s` admits a labelled common extension `u` of `s` and `t` whose type gives
the underlying cell of `Ξ` the provisional value `γ` (relationally, `IsProvisionalValue` — no
chooser is consulted; once Lemma 5.3.2 lands at #51 the relation is the function graph).
The paper's "dominating (equivalently
coinitial, Cor. 5.3.8) set of finite subsets `A` of `M`" — the equivalence and the uniqueness
of `γ` are model theorems (directedness of labelled extensions), for #51, not definitional
here. -/
def StabilizesTo (R : KnightRealization α M) {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n)
    (Xi : Cell p.scheme.scheme) (γ : ExtOrd) : Prop :=
  ∀ {m : ℕ} (s : Fin m ↪ M),
    ∃ (m' : ℕ) (u : Fin m' ↪ M) (g : Fin m ↪ Fin m') (f : Fin n ↪ Fin m')
      (q : S α.1 m') (hpq : typeMap f q = some p),
      R.eval u = some q ∧ g.trans u = s ∧ f.trans u = t ∧
      q.IsProvisionalValue (mapCell hpq Xi) γ

/-- **The value `M⁺(Ξ)` as a graph** (Def. 5.3.9): `M⁺(Ξ) = γ` iff either `γ < α + ω` and the
provisional values stabilize to `γ`, or `γ = ∞` and no value below `α + ω` stabilizes.  Total
by construction; functional only under the model axioms (see `StabilizesTo`). -/
def HasStableValue (R : KnightRealization α M) {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n)
    (Xi : Cell p.scheme.scheme) (γ : ExtOrd) : Prop :=
  (γ < ofOrd (α.1 + Ordinal.omega0) ∧ R.StabilizesTo t p Xi γ) ∨
  (γ = ⊤ ∧ ∀ δ : ExtOrd, δ < ofOrd (α.1 + Ordinal.omega0) → ¬ R.StabilizesTo t p Xi δ)

/-- The stabilized values realized in `R`: all values `M⁺(Ξ)`, over all cells `Ξ` of all
realized types (the index set of the supremum in Def. 5.4.1). -/
def stableSpectrum (R : KnightRealization α M) : Set ExtOrd :=
  {γ | ∃ (n : ℕ) (t : Fin n ↪ M) (p : S α.1 n), R.eval t = some p ∧
    ∃ Xi : Cell p.scheme.scheme, R.HasStableValue t p Xi γ}

/-! ### Characteristic arity (Def. 5.4.1) -/

/-- **Def. 5.4.1, fixed `K`**: `α + K` is the supremum of all stabilized values `M⁺(Ξ)`
(`IsLUB`: no completeness of `ExtOrd` is invoked, and "is the supremum" is read as "is the
least upper bound", not "is attained").  This is **not** Knight-VC's `charArity`
(distinguishing arity) — banned identification 2. -/
def IsCharacteristicArity (R : KnightRealization α M) (K : ℕ) : Prop :=
  IsLUB R.stableSpectrum (ofOrd (α.1 + K))

theorem IsCharacteristicArity.unique {R : KnightRealization α M} {K K' : ℕ}
    (h : R.IsCharacteristicArity K) (h' : R.IsCharacteristicArity K') : K = K' := by
  have hα : α.1 + (K : Ordinal.{0}) = α.1 + (K' : Ordinal.{0}) :=
    ofOrd_inj.mp (IsLUB.unique h h')
  exact_mod_cast add_left_cancel hα

/-- **The characteristic arity** `K ∈ ω ∪ {∞}` of `R` (Def. 5.4.1): the finite `K` with
`α + K` the supremum of the stabilized values, and `∞` when there is none.

**† provisional** (`docs/TERMINOLOGY.md`): a faithful transcription of Def. 5.4.1, but not
presented as settled until stabilized-value functionality (#51) and occurrence/witness-choice
independence (#31/#47/#57) are proved. -/
noncomputable def characteristicArity (R : KnightRealization α M) : ℕ∞ :=
  open Classical in
  if h : ∃ K : ℕ, R.IsCharacteristicArity K then (Nat.find h : ℕ∞) else ⊤

theorem characteristicArity_eq_coe {R : KnightRealization α M} {K : ℕ}
    (h : R.IsCharacteristicArity K) : R.characteristicArity = K := by
  classical
  have hex : ∃ K : ℕ, R.IsCharacteristicArity K := ⟨K, h⟩
  unfold characteristicArity
  rw [dite_eq_left hex]
  have hfind : Nat.find hex = K := IsCharacteristicArity.unique (Nat.find_spec hex) h
  rw [hfind]

theorem characteristicArity_eq_top {R : KnightRealization α M}
    (h : ∀ K : ℕ, ¬ R.IsCharacteristicArity K) : R.characteristicArity = ⊤ := by
  unfold characteristicArity
  rw [dite_eq_right (by rintro ⟨K, hK⟩; exact h K hK)]

/-! ### Anchors at infinity and hollowness (Def. 5.4.2) -/

/-- **Def. 5.4.2**: the cell `∞̃ := Xi` of `p` — intended as the type of `R` at `t` — is an
**anchor at infinity with threshold `K'`**, "minimal at infinity": it is labelled `∞` (implicit
in the paper's `∞̃`, see the module docstring), and in the type `q` of every labelled tuple
extending `t`, for every `∞`-cell `Θ` of grade `≥ K'` and every `∞`-cell `Σ` below `Θ`,

`E(Θ)(Σ) ⊔⁺_{K'} K' ≥ E(Θ)(∞̃)`, strictly when the grade of `Θ` exceeds `K'`.

(`M(Θ) = ∞` is read as the label of `Θ`, Def. 3.2.5: labels are preserved by restriction,
`label_mapCell`.) -/
def IsInfinityAnchor (R : KnightRealization α M) {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n)
    (Xi : Cell p.scheme.scheme) (K' : ℕ) : Prop :=
  p.label Xi = ⊤ ∧
  ∀ {m : ℕ} (s : Fin m ↪ M) (f : Fin n ↪ Fin m) (q : S α.1 m),
    f.trans s = t → R.eval s = some q →
    ∀ (hpq : typeMap f q = some p) (Θ : Cell q.scheme.scheme),
      K' ≤ q.scheme.scheme.grade Θ → q.label Θ = ⊤ →
      ∀ Sig : q.scheme.scheme.below (q.scheme.scheme.cell Θ), q.label Sig.1 = ⊤ →
      ∀ hXi : GradedLe (q.scheme.scheme.cell (mapCell hpq Xi)) (q.scheme.scheme.cell Θ),
        q.scheme.rows.E Θ ⟨mapCell hpq Xi, hXi⟩ ≤
          extVisibilityReplace (q.scheme.rows.E Θ Sig) K' K' ∧
        (K' < q.scheme.scheme.grade Θ →
          q.scheme.rows.E Θ ⟨mapCell hpq Xi, hXi⟩ <
            extVisibilityReplace (q.scheme.rows.E Θ Sig) K' K')

/-- The anchor is at infinity: `p(∞̃) = ∞`. -/
theorem IsInfinityAnchor.label_top {R : KnightRealization α M} {n : ℕ} {t : Fin n ↪ M}
    {p : S α.1 n} {Xi : Cell p.scheme.scheme} {K' : ℕ}
    (h : R.IsInfinityAnchor t p Xi K') : p.label Xi = ⊤ := h.1

/-- `R` has an **anchor at infinity** (Def. 5.4.2): some cell of some realized type is minimal
at infinity at some threshold. -/
def HasInfinityAnchor (R : KnightRealization α M) : Prop :=
  ∃ (n : ℕ) (t : Fin n ↪ M) (p : S α.1 n), R.eval t = some p ∧
    ∃ (Xi : Cell p.scheme.scheme) (K' : ℕ), R.IsInfinityAnchor t p Xi K'

/-- **Hollowness** (Def. 5.4.2): `R` is hollow iff it has no anchor at infinity.  The paper
frames the definition for models of characteristic arity `K` with `0 < K ≤ ∞`; the framing
hypothesis belongs to the consumers (#52).  This is **not** orbit homogeneity (Knight-VC's
`IsHollow`, renamed `IsOrbitHomogeneous` there) — banned identification 1; orbit homogeneity
is deliberately not defined in this module. -/
def IsHollow (R : KnightRealization α M) : Prop := ¬ R.HasInfinityAnchor

/-! ### The terminal profile: one datum, one record

All terminal invariants are derived from the single level-owned datum `R` (no independently
chosen witnesses), and bundled in one record so that downstream consumers receive them
together; isomorphism transport is proved once, for the profile.  Core data (Def. 7.3.1, §7)
is owned by the linked stop / terminal realization (#31); `TerminalCode` (#57) encodes the
classified branch from this profile together with that core information. -/

/-- The **terminal profile** of a realization: its characteristic arity (Def. 5.4.1) and its
hollowness (Def. 5.4.2), derived together from the one underlying realization.  `TerminalCode`
(#57) encodes the *classified branch*: it is built from this profile together with the core
information owned by the linked stop / terminal realization (#31) — no promise that a chosen
core becomes a further field here. -/
structure TerminalProfile : Type where
  /-- The characteristic arity `K ∈ ω ∪ {∞}` (Def. 5.4.1). -/
  charArity : ℕ∞
  /-- Hollowness (Def. 5.4.2): no anchor at infinity. -/
  hollow : Prop

/-- The terminal profile of `R`: the single function producing all terminal invariants of the
one datum `R`. -/
noncomputable def terminalProfile (R : KnightRealization α M) : TerminalProfile :=
  { charArity := R.characteristicArity
    hollow := R.IsHollow }

@[simp] theorem terminalProfile_charArity (R : KnightRealization α M) :
    R.terminalProfile.charArity = R.characteristicArity := rfl

@[simp] theorem terminalProfile_hollow (R : KnightRealization α M) :
    R.terminalProfile.hollow = R.IsHollow := rfl

/-! ### Isomorphism transport (the acceptance test of #48)

An isomorphism `e : M ≃ N` of realizations moves labelled tuples bijectively and preserves
labels *on the nose* (`Realization.IsIso`), so every invariant of this module — each an
intrinsic statement over the labelled tuples of the one datum — transports.  The bundled
transport is `IsIso.terminalProfile_eq`; the invariant-level statements are its projections. -/

section Iso

variable {N : Type w'} {R : KnightRealization α M} {R₂ : KnightRealization α N} {e : M ≃ N}

private theorem trans_symm_trans {m : ℕ} (e : M ≃ N) (s : Fin m ↪ N) :
    (s.trans e.symm.toEmbedding).trans e.toEmbedding = s := by
  ext i
  simp

private theorem trans_trans_symm {m : ℕ} (e : M ≃ N) (s : Fin m ↪ M) :
    (s.trans e.toEmbedding).trans e.symm.toEmbedding = s := by
  ext i
  simp

theorem IsIso.stabilizesTo_iff (hi : Realization.IsIso R R₂ e) {n : ℕ} (t : Fin n ↪ M)
    (p : S α.1 n) (Xi : Cell p.scheme.scheme) (γ : ExtOrd) :
    R.StabilizesTo t p Xi γ ↔ R₂.StabilizesTo (t.trans e.toEmbedding) p Xi γ := by
  constructor
  · intro H m s
    obtain ⟨m', u, g, f, q, hpq, hq, hgu, hfu, hval⟩ := H (s.trans e.symm.toEmbedding)
    refine ⟨m', u.trans e.toEmbedding, g, f, q, hpq, (hi u).trans hq, ?_, ?_, hval⟩
    · rw [← Function.Embedding.trans_assoc, hgu, trans_symm_trans]
    · rw [← Function.Embedding.trans_assoc, hfu]
  · intro H m s
    obtain ⟨m', u, g, f, q, hpq, hq, hgu, hfu, hval⟩ := H (s.trans e.toEmbedding)
    refine ⟨m', u.trans e.symm.toEmbedding, g, f, q, hpq, ?_, ?_, ?_, hval⟩
    · have h := hi (u.trans e.symm.toEmbedding)
      rw [trans_symm_trans] at h
      exact h.symm.trans hq
    · rw [← Function.Embedding.trans_assoc, hgu, trans_trans_symm]
    · rw [← Function.Embedding.trans_assoc, hfu, trans_trans_symm]

theorem IsIso.hasStableValue_iff (hi : Realization.IsIso R R₂ e) {n : ℕ} (t : Fin n ↪ M)
    (p : S α.1 n) (Xi : Cell p.scheme.scheme) (γ : ExtOrd) :
    R.HasStableValue t p Xi γ ↔ R₂.HasStableValue (t.trans e.toEmbedding) p Xi γ := by
  unfold HasStableValue
  simp only [IsIso.stabilizesTo_iff hi]

theorem IsIso.stableSpectrum_eq (hi : Realization.IsIso R R₂ e) :
    R.stableSpectrum = R₂.stableSpectrum := by
  ext γ
  constructor
  · rintro ⟨n, t, p, hp, Xi, hM⟩
    exact ⟨n, t.trans e.toEmbedding, p, (hi t).trans hp, Xi,
      (IsIso.hasStableValue_iff hi t p Xi γ).mp hM⟩
  · rintro ⟨n, t, p, hp, Xi, hM⟩
    have hp' : R.eval (t.trans e.symm.toEmbedding) = some p := by
      have h := hi (t.trans e.symm.toEmbedding)
      rw [trans_symm_trans] at h
      exact h.symm.trans hp
    have hM' := IsIso.hasStableValue_iff hi (t.trans e.symm.toEmbedding) p Xi γ
    rw [trans_symm_trans] at hM'
    exact ⟨n, t.trans e.symm.toEmbedding, p, hp', Xi, hM'.mpr hM⟩

theorem IsIso.isCharacteristicArity_iff (hi : Realization.IsIso R R₂ e) (K : ℕ) :
    R.IsCharacteristicArity K ↔ R₂.IsCharacteristicArity K := by
  unfold IsCharacteristicArity
  rw [IsIso.stableSpectrum_eq hi]

theorem IsIso.characteristicArity_eq (hi : Realization.IsIso R R₂ e) :
    R.characteristicArity = R₂.characteristicArity := by
  by_cases h : ∃ K : ℕ, R.IsCharacteristicArity K
  · obtain ⟨K, hK⟩ := h
    rw [characteristicArity_eq_coe hK,
      characteristicArity_eq_coe ((IsIso.isCharacteristicArity_iff hi K).mp hK)]
  · rw [characteristicArity_eq_top (fun K hK => h ⟨K, hK⟩),
      characteristicArity_eq_top
        (fun K hK => h ⟨K, (IsIso.isCharacteristicArity_iff hi K).mpr hK⟩)]

theorem IsInfinityAnchor.of_isIso (hi : Realization.IsIso R R₂ e) {n : ℕ} {t : Fin n ↪ M}
    {p : S α.1 n} {Xi : Cell p.scheme.scheme} {K' : ℕ} (h : R.IsInfinityAnchor t p Xi K') :
    R₂.IsInfinityAnchor (t.trans e.toEmbedding) p Xi K' := by
  refine ⟨h.1, fun s f q hfs hq hpq Θ hgr hΘ Sig hSig hXi => ?_⟩
  have hfs' : f.trans (s.trans e.symm.toEmbedding) = t := by
    rw [← Function.Embedding.trans_assoc, hfs, trans_trans_symm]
  have hq' : R.eval (s.trans e.symm.toEmbedding) = some q := by
    have h' := hi (s.trans e.symm.toEmbedding)
    rw [trans_symm_trans] at h'
    exact h'.symm.trans hq
  exact h.2 (s.trans e.symm.toEmbedding) f q hfs' hq' hpq Θ hgr hΘ Sig hSig hXi

theorem IsIso.isInfinityAnchor_iff (hi : Realization.IsIso R R₂ e) {n : ℕ} (t : Fin n ↪ M)
    (p : S α.1 n) (Xi : Cell p.scheme.scheme) (K' : ℕ) :
    R.IsInfinityAnchor t p Xi K' ↔ R₂.IsInfinityAnchor (t.trans e.toEmbedding) p Xi K' := by
  refine ⟨IsInfinityAnchor.of_isIso hi, fun h => ?_⟩
  have h' := IsInfinityAnchor.of_isIso (Realization.IsIso.symm hi) h
  rwa [trans_trans_symm] at h'

theorem IsIso.hasInfinityAnchor_iff (hi : Realization.IsIso R R₂ e) :
    R.HasInfinityAnchor ↔ R₂.HasInfinityAnchor := by
  constructor
  · rintro ⟨n, t, p, hp, Xi, K', hA⟩
    exact ⟨n, t.trans e.toEmbedding, p, (hi t).trans hp, Xi, K',
      IsInfinityAnchor.of_isIso hi hA⟩
  · rintro ⟨n, t, p, hp, Xi, K', hA⟩
    have hp' : R.eval (t.trans e.symm.toEmbedding) = some p := by
      have h := hi (t.trans e.symm.toEmbedding)
      rw [trans_symm_trans] at h
      exact h.symm.trans hp
    have hA' := IsInfinityAnchor.of_isIso (Realization.IsIso.symm hi) hA
    exact ⟨n, t.trans e.symm.toEmbedding, p, hp', Xi, K', hA'⟩

theorem IsIso.isHollow_iff (hi : Realization.IsIso R R₂ e) : R.IsHollow ↔ R₂.IsHollow :=
  not_congr (IsIso.hasInfinityAnchor_iff hi)

/-- **The bundled transport**: the terminal profile is constant on isomorphism classes.  This
is the theorem proved once for the single datum; the invariant-level transports below are its
projections. -/
theorem IsIso.terminalProfile_eq (hi : Realization.IsIso R R₂ e) :
    R.terminalProfile = R₂.terminalProfile := by
  unfold terminalProfile
  rw [IsIso.characteristicArity_eq hi]
  congr 1
  exact propext (IsIso.isHollow_iff hi)

/-- The terminal profile is an isomorphism invariant. -/
theorem terminalProfile_eq_of_iso {R : KnightRealization α M} {R₂ : KnightRealization α N}
    (h : Nonempty (R.Iso R₂)) : R.terminalProfile = R₂.terminalProfile :=
  let ⟨i⟩ := h
  IsIso.terminalProfile_eq i.2

/-- **Characteristic arity is an isomorphism invariant** (projection of
`terminalProfile_eq_of_iso`). -/
theorem characteristicArity_eq_of_iso {R : KnightRealization α M}
    {R₂ : KnightRealization α N} (h : Nonempty (R.Iso R₂)) :
    R.characteristicArity = R₂.characteristicArity :=
  congrArg TerminalProfile.charArity (terminalProfile_eq_of_iso h)

/-- **Hollowness is an isomorphism invariant** (projection of `terminalProfile_eq_of_iso`). -/
theorem isHollow_iff_of_iso {R : KnightRealization α M} {R₂ : KnightRealization α N}
    (h : Nonempty (R.Iso R₂)) : R.IsHollow ↔ R₂.IsHollow :=
  iff_of_eq (congrArg TerminalProfile.hollow (terminalProfile_eq_of_iso h))

end Iso

end KnightRealization

end VaughtConjecture.Knight

end

end _Consolidated_015

-- Source: VaughtConjecture.Knight.ActualOccurrence
section _Consolidated_016

/-! # Literal restriction of actual occurrences

Coordinate geometry and exact parent consistency restrict an already realized
extension to any named subroot. This does not realize a chosen labelling, assert
readback, or use covering or any existential model clause. Literal face identities
separately identify the restricted scheme and its installed occurrence map.

The hollow, stable and ordinary receiving applications share this transport;
their lawful-row constructions, realization mechanisms and readback proofs remain
separate. Historical names for the coordinate geometry are preserved.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight
open TypeTower KnightRealization StageType

/-- The last coordinate is not a cast-successor. -/
theorem last_not_mem_range_trans_castSuccEmb {n m : ℕ} (e : Fin n ↪ Fin m) :
    Fin.last m ∉ Set.range (e.trans Fin.castSuccEmb) := by
  rintro ⟨i, hi⟩
  exact (Fin.castSucc_lt_last (e i)).ne hi

/-- The one-point extension of a coordinate embedding: the new point goes to the new point. -/
def onePointProj {n m : ℕ} (e : Fin n ↪ Fin m) : Fin (n + 1) ↪ Fin (m + 1) :=
  snoc (e.trans Fin.castSuccEmb) (Fin.last m) (last_not_mem_range_trans_castSuccEmb e)

@[simp] theorem onePointProj_castSucc {n m : ℕ} (e : Fin n ↪ Fin m) (i : Fin n) :
    onePointProj e (Fin.castSucc i) = Fin.castSucc (e i) :=
  snoc_apply_castSucc _ _ _ i

@[simp] theorem onePointProj_last {n m : ℕ} (e : Fin n ↪ Fin m) :
    onePointProj e (Fin.last n) = Fin.last m :=
  snoc_apply_last _ _ _

namespace StageType

/-- Restrict to a literal semantic face and identify every installed occurrence.
No assertion about the restricted labels is an input. -/
theorem exists_restriction_with_map {α : Ordinal.{0}} {m n : ℕ}
    {E : SemScheme n} {P : SemScheme m} (f : Fin m ↪ Fin n)
    (hv : Finset.univ.image f ∈ E.scheme.plan) (he : E.restrictFace f hv = P)
    (occ : Cell P.scheme → Cell E.scheme)
    (hocc : ∀ d, CellScheme.restrictFace.toCell E.scheme f hv
      (SemScheme.castCell he.symm d) = occ d)
    {r : S α n} (hr : r.scheme = E) :
    ∃ s : S α m, ∃ hs : typeMap f r = some s, ∃ hp : s.scheme = P,
      ∀ d, mapCell hs (SemScheme.castCell hp.symm d) = SemScheme.castCell hr.symm (occ d) := by
  obtain ⟨Er, v, hb, hlaw⟩ := r
  dsimp only at hr
  subst Er
  let r : S α n := ⟨E, v, hb, hlaw⟩
  exact ⟨r.restrictFace f hv, typeMap_eq_some _ _ hv, he, hocc⟩

end StageType

namespace KnightRealization
universe w
variable {M : Type w} {m n : ℕ}

/-- Concatenating along a restricted tuple is restricting along `onePointProj e`. -/
theorem onePointProj_trans_snoc (e : Fin m ↪ Fin n) (t : Fin n ↪ M) (y : M)
    (hy : y ∉ Set.range t) (hy' : y ∉ Set.range (e.trans t)) :
    (onePointProj e).trans (snoc t y hy) = snoc (e.trans t) y hy' := by
  ext i
  induction i using Fin.lastCases with
  | last => simp
  | cast j => simp

/-- Keep the actual witness point while restricting its occurrence to a named
subroot. The tuple equation is exported for later stable-value transport. -/
theorem restrict_actual_extension {α : LimitStage} {W : KnightRealization α M}
    (hW : W.IsExactParentConsistent) (e : Fin m ↪ Fin n)
    {u : Fin n ↪ M} {t : Fin m ↪ M} (ht : e.trans u = t)
    {y : M} (hy : y ∉ Set.range u) {r : S α.1 (n + 1)} {s : S α.1 (m + 1)}
    (hr : W.eval (snoc u y hy) = some r) (hs : typeMap (onePointProj e) r = some s) :
    ∃ hyRoot : y ∉ Set.range t,
      (onePointProj e).trans (snoc u y hy) = snoc t y hyRoot ∧
      W.eval (snoc t y hyRoot) = some s := by
  subst t
  have hyRoot : y ∉ Set.range (e.trans u) := fun ⟨i, hi⟩ => hy ⟨e i, hi⟩
  have he := onePointProj_trans_snoc e u y hy hyRoot
  refine ⟨hyRoot, he, ?_⟩
  rw [← he, hW (snoc u y hy) r (onePointProj e) hr]
  exact hs

end KnightRealization
end VaughtConjecture.Knight

end

end _Consolidated_016

-- Source: VaughtConjecture.Knight.ActualLabelling
section _Consolidated_017

/-! # Lawful, restriction-compatible labels on actual occurrences

The evaluator is not a model and need not have stage-bounded values. Its two
laws concern only actual occurrences of the original realization. In particular,
realizing a legal scheme in that realization does not realize chosen labels.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.KnightRealization
open TypeTower StageType Value ExtOrd
universe w
variable {M : Type w} {α : LimitStage} (W : KnightRealization α M)

/-- An evaluator of actual finite occurrences, with lawful rows and literal face
compatibility. No saturation, modelhood or stage bound is required of the evaluator. -/
structure ActualLabelling where
  label : {n : ℕ} → (Fin n ↪ M) → (p : S α.1 n) → Cell p.scheme.scheme → ExtOrd
  lawful : ∀ {n : ℕ} {u : Fin n ↪ M} {p : S α.1 n}, W.eval u = some p →
    RespectsSemantics p.scheme.rows (label u p)
  mapCell : ∀ {n m : ℕ} {u : Fin n ↪ M} {p : S α.1 n}
    {v : Fin m ↪ M} {q : S α.1 m} (_hv : W.eval v = some q)
    {f : Fin n ↪ Fin m} (_hfu : f.trans v = u) (hpq : typeMap f q = some p)
    (d : Cell p.scheme.scheme), label v q (StageType.mapCell hpq d) = label u p d

/-- The original labels are an evaluator without any model hypothesis. -/
def actualLabelling : W.ActualLabelling where
  label _ p := p.label
  lawful := by intro n u p _; exact p.respects
  mapCell := by intro n m u p v q _ f _ hpq d; exact StageType.label_mapCell hpq d

end VaughtConjecture.Knight.KnightRealization

end

end _Consolidated_017

-- Source: VaughtConjecture.Knight.Directedness
section _Consolidated_018

/-! # Model-internal directedness of labelled covers (#51 (1/3); §5.3)

Boundary 1 of #51: the ambient order theory of Knight's §5.3 cover arguments, stated for an
**arbitrary supplied model** (`IsModel` as a consumed hypothesis — no #121/#106/#42
construction machinery; that independence is exactly what this boundary tests).

The paper's Def. 5.3.9 and Lemma 5.3.10 quantify over "the finite subsets `A` of `M`" with
their labels `M(A)`, ordered by inclusion (Def. 3.2.8).  The rebuilt form of that index set is
the **labelled-cover poset** `KnightRealization.LabelledExt`: the labelled injective tuples of
the one realization `R`, preordered by *"is a visible face of, with the labels restricting
exactly"* — the same common-extension shape `StabilizesTo` (Def. 5.3.9, `Knight/Terminal.lean`)
already quantifies with.  Four results, one per headline of the boundary:

1. **Directedness** (`directed_labelledExt`, from the absorption lemma
   `exists_labelledExt_le`): any two labelled covers of a model have a common labelled
   extension.  The proof is *concatenate, cover, restrict*: concatenate the two tuples
   (`exists_common_tuple`, pure combinatorics of injective tuples), cover the concatenation by
   a labelled tuple (clause (3), `IsInitialSegmentCovering`), and read both labels back off the
   covering label by exact consistency (clause (2), `IsExactParentConsistent`).

2. **Dominating → coinitial upgrade** (`IsDominating.isCoinitial`,
   `isCoinitial_iff_isDominating` — the Cor. 5.3.8 shape).  A set of covers is **dominating**
   (`IsDominating`) when every labelled cover has a member above it — for a model this is
   exactly Def. 5.3.9's "dominating set of finite subsets", quantifying over arbitrary tuples
   (`isDominating_iff`); it is **coinitial** (`IsCoinitial`) when above every labelled
   cover it contains a whole principal tail.  Dominating does *not* imply coinitial in a
   directed preorder; the upgrade consumes the **Lemma 5.3.7 ratchet** in poset form
   (`IsRatcheted`: once the property is lost above a member it never returns — the "stays
   fixed or jumps to `≥ α + K^q`, irreversibly" content of the ratchet).  Instantiating
   `IsRatcheted` for the provisional-value sets `stableSet` *is* Lemma 5.3.7 proper
   (provisional-value row arithmetic over given types), deferred to the later boundaries of
   #51; the bridge `stabilizesTo_iff_isDominating` already identifies Def. 5.3.9's
   dominating form with poset domination of `stableSet`.

3. **Finite intersections of coinitial tails are coinitial** (`isCoinitial_biInter`,
   `isCoinitial_biInter_tail`; binary form `IsCoinitial.inter`).  Coinitial sets are
   closed under finite intersection — the filter fact behind Lemma 5.3.10's "sufficiently
   large cover" (one stabilization/escape tail per cell of the finite `dom p`, then one cover
   in the intersection); dominating sets are **not** so closed, which is why the Cor. 5.3.8
   upgrade is load-bearing.  Directedness enters through `isCoinitial_tail`: the
   principal tails themselves are coinitial, so the tails of a model generate a filter.

4. **Top-grade growth** (`StageType.topGrade_le_of_typeMap_eq_some`, `growthSet`,
   `HasTopGradeGrowth`, `HasTopGradeGrowth.isCoinitial_growthSet`).  `K^p` (`topGrade`,
   Def. 5.3.1) is weakly increasing along the cover order: exact restriction preserves the
   `∞`-label and the grade of a top cell into the bigger type, and availability
   (Def. 2.5.4(2)) + completeness (Def. 2.5.15) produce a full-scope `∞`-cell of the same
   grade there (`grade_mem_topGrades`).  Hence the growth sets `{q : K < K^q}` are upward
   closed, upward-closed sets are ratcheted for free (`isRatcheted_of_upwardClosed`), and the
   **growth branch** of Lemma 5.3.10's dichotomy — for every `K` the growth set is dominating
   (`HasTopGradeGrowth`, mirroring `StabilizesTo`'s dominating form;
   `hasTopGradeGrowth_iff` is the tuple-quantified reading) — upgrades to: *every
   sufficiently large cover has top grade `> K`* (the growth sets are coinitial).

## Cor. 5.3.8 without amalgamation

The printed Cor. 5.3.8 cites "amalgamation" for the dominating ↔ coinitial equivalence.  Here
the equivalence is **model-internal**: directedness of the labelled covers comes from clauses
(2) and (3) of Def. 3.2.1 alone (concatenate, cover, restrict), and the upgrade itself is pure
order theory over that poset.  No §4.3 completion, no `ExtendsDomain`, no #106 producer, and
no S-level amalgamation (Cor. 4.3.22 → 4.3.19) is touched (`docs/CONCORDANCE.md` §5.3).

## The falsification test of #51 — outcome

**The construction needs NO named-coface realization service — covering and exact consistency
suffice.**  Boundary 1 had to decide whether covering, consistency, the realized request
families, and `StabilizesTo` prove existence of the required sufficiently large labelled cover
without such a service; they do, and less was needed: every theorem in this module consumes
only clause (2) (exact consistency) and clause (3) (initial-segment covering) — each
realization-facing lemma is **stated with exactly those minimal hypotheses**
(`IsExactParentConsistent`, `IsInitialSegmentCovering`; covering alone for
`nonempty_labelledExt`), and the full-`IsModel` signatures are kept only as one-line
convenience wrappers delegating to the cores; the
four existential-closure clauses of `IsModel` are never consulted, no coface is manufactured,
and no realization service (named or otherwise) appears.  The "sufficiently large cover" of
Lemma 5.3.10 is a member of a finite intersection of coinitial sets over the model's **own**
labelled covers (headline 3), whose coinitiality is supplied by headlines 2 and 4.  The one
remaining §5.3 obligation feeding this route — that the provisional-value sets `stableSet` are
ratcheted (Lemma 5.3.7) — is a statement about *given* stage types under `typeMap` and exact
consistency, not about any extension producer; it is deferred to #51's later boundaries, not
to a serviced object.

Guardrails honoured: the `∨`-branching of prolongation stays classical control flow (no
`P ∨ ¬P` theorem is a milestone here); no exact-coface service; no global transitivity of `⇒`
(`TransformsTo` is not mentioned); no new fields on `SemScheme` or `IsModel`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower

universe w

/-! ### Concatenation of injective tuples

The combinatorial half of "concatenate, cover, restrict": two injective tuples embed jointly
into a single injective tuple, the first as its initial segment (`t` first, then the points of
`s` not on `t`).  Pure `Fin`/`Finset` bookkeeping; no realization is involved. -/

/-- Any two injective tuples `t`, `s` on `M` jointly embed into one injective tuple: `t` is an
initial segment, and `s` embeds via `g`. -/
theorem exists_common_tuple {M : Type w} {n m : ℕ} (t : Fin n ↪ M) (s : Fin m ↪ M) :
    ∃ (k : ℕ) (w : Fin (n + k) ↪ M) (g : Fin m ↪ Fin (n + k)),
      (Fin.castAddEmb k).trans w = t ∧ g.trans w = s := by
  classical
  set B : Finset M := Finset.univ.image s \ Finset.univ.image t with hBdef
  have hBt : ∀ b ∈ B, b ∉ Set.range t := by
    rintro b hb ⟨j, hj⟩
    exact (Finset.mem_sdiff.mp hb).2 (Finset.mem_image.mpr ⟨j, Finset.mem_univ _, hj⟩)
  let e : Fin B.card → M := fun j => (B.equivFin.symm j : M)
  have he : Function.Injective e := fun i j hij =>
    B.equivFin.symm.injective (Subtype.coe_injective hij)
  have hte : ∀ (a : Fin n) (b : Fin B.card), t a ≠ e b := by
    intro a b hab
    exact hBt _ (B.equivFin.symm b).2 ⟨a, hab⟩
  have hwinj : Function.Injective (Fin.append (⇑t) e) := by
    intro i j hij
    induction i using Fin.addCases with
    | left i₁ =>
      induction j using Fin.addCases with
      | left j₁ =>
        rw [Fin.append_left, Fin.append_left] at hij
        exact congrArg (Fin.castAdd B.card) (t.injective hij)
      | right j₁ =>
        rw [Fin.append_left, Fin.append_right] at hij
        exact absurd hij (hte i₁ j₁)
    | right i₁ =>
      induction j using Fin.addCases with
      | left j₁ =>
        rw [Fin.append_right, Fin.append_left] at hij
        exact absurd hij.symm (hte j₁ i₁)
      | right j₁ =>
        rw [Fin.append_right, Fin.append_right] at hij
        exact congrArg (Fin.natAdd n) (he hij)
  let w : Fin (n + B.card) ↪ M := ⟨Fin.append (⇑t) e, hwinj⟩
  have hw_left : ∀ j : Fin n, w (Fin.castAdd B.card j) = t j := fun j =>
    Fin.append_left (⇑t) e j
  have hw_right : ∀ j : Fin B.card, w (Fin.natAdd n j) = e j := fun j =>
    Fin.append_right (⇑t) e j
  have hmem : ∀ i : Fin m, (¬ ∃ j, t j = s i) → s i ∈ B := by
    intro i hi
    refine Finset.mem_sdiff.mpr ⟨Finset.mem_image.mpr ⟨i, Finset.mem_univ _, rfl⟩, ?_⟩
    intro hmem'
    obtain ⟨j, -, hj⟩ := Finset.mem_image.mp hmem'
    exact hi ⟨j, hj⟩
  obtain ⟨g0, hg0⟩ : ∃ g0 : Fin m → Fin (n + B.card), ∀ i, w (g0 i) = s i := by
    refine ⟨fun i => if h : ∃ j, t j = s i then Fin.castAdd B.card h.choose
      else Fin.natAdd n (B.equivFin ⟨s i, hmem i h⟩), fun i => ?_⟩
    dsimp only
    by_cases h : ∃ j, t j = s i
    · rw [dite_eq_left h, hw_left]
      exact h.choose_spec
    · rw [dite_eq_right h, hw_right]
      exact congrArg Subtype.val (B.equivFin.symm_apply_apply _)
  refine ⟨B.card, w, ⟨g0, fun i j hij => s.injective (by rw [← hg0 i, ← hg0 j, hij])⟩, ?_, ?_⟩
  · ext j
    simp only [Function.Embedding.trans_apply, Fin.castAddEmb_apply]
    exact hw_left j
  · ext i
    exact hg0 i

/-! ### `K^p` is weakly increasing along exact restriction -/

namespace StageType

variable {α : Ordinal.{0}} {m n : ℕ}

/-- **`K^p` is weakly increasing along inclusion of covers** (the monotonicity behind
Lemma 5.3.10's dichotomy): if `p` is the exact restriction of `q`, then `K^p ≤ K^q`.  Exact
restriction preserves the `∞`-label and the grade of a witnessing top cell
(`label_mapCell`, `grade_mapCell`), and availability (Def. 2.5.4(2)) + completeness
(Def. 2.5.15) then produce a full-scope `∞`-cell of the same grade in `q`
(`grade_mem_topGrades`). -/
theorem topGrade_le_of_typeMap_eq_some {q : S α n} {p : S α m} {f : Fin m ↪ Fin n}
    (h : typeMap f q = some p) : p.topGrade ≤ q.topGrade := by
  by_cases hne : p.topGrades.Nonempty
  · obtain ⟨Θ, hsc, hgr, htop⟩ : p.topGrade ∈ p.topGrades :=
      Nat.sSup_mem hne p.topGrades_bddAbove
    have hmem : p.topGrade ∈ q.topGrades := by
      have hlab : q.label (mapCell h Θ) = ⊤ := by rw [label_mapCell h Θ, htop]
      have hmem' := grade_mem_topGrades hlab
      rwa [grade_mapCell h Θ, hgr] at hmem'
    exact le_csSup q.topGrades_bddAbove hmem
  · rw [Set.not_nonempty_iff_eq_empty] at hne
    unfold topGrade
    rw [hne]
    simp [csSup_empty]

end StageType

/-! ### The labelled-cover poset -/

namespace KnightRealization

open StageType

variable {α : LimitStage} {M : Type w}

/-- A **labelled cover** of the realization `R`: an injective tuple together with its label
(the rebuilt form of Def. 3.2.8's "finite subset `A ∈ dom [M]` with its type `M(A)`" — on
tuples, as everywhere in this library). -/
structure LabelledExt (R : KnightRealization α M) where
  /-- The arity of the cover. -/
  arity : ℕ
  /-- The underlying injective tuple. -/
  tuple : Fin arity ↪ M
  /-- The label (stage type) the realization assigns to the tuple. -/
  type : S α.1 arity
  /-- The tuple is labelled, by `type`. -/
  eval_eq : R.eval tuple = some type

namespace LabelledExt

variable {R : KnightRealization α M}

/-- The order of the labelled-cover poset: `x ≤ y` iff the tuple of `x` is a **visible face**
of the tuple of `y` **with the labels restricting exactly** — some embedding carries `x`'s
tuple onto a sub-tuple of `y`'s and `typeMap` along it carries `y`'s label onto `x`'s.  This
is the paper's inclusion of labelled finite subsets, and the common-extension shape
`StabilizesTo` quantifies with.  A preorder, not a partial order: mutually comparable covers
are permutations of one another, not equal. -/
instance : Preorder (LabelledExt R) where
  le x y := ∃ f : Fin x.arity ↪ Fin y.arity,
    f.trans y.tuple = x.tuple ∧ typeMap f y.type = some x.type
  le_refl x := ⟨Function.Embedding.refl _, Function.Embedding.refl_trans _, typeMap_refl _⟩
  le_trans x y z := by
    rintro ⟨f, hft, hfp⟩ ⟨g, hgt, hgp⟩
    refine ⟨f.trans g, ?_, ?_⟩
    · rw [Function.Embedding.trans_assoc, hgt, hft]
    · rw [← typeMap_trans f g z.type y.type hgp]
      exact hfp

theorem le_def {x y : LabelledExt R} :
    x ≤ y ↔ ∃ f : Fin x.arity ↪ Fin y.arity,
      f.trans y.tuple = x.tuple ∧ typeMap f y.type = some x.type := Iff.rfl

/-- `K^p` is weakly increasing along the labelled-cover order. -/
theorem topGrade_mono {x y : LabelledExt R} (h : x ≤ y) :
    x.type.topGrade ≤ y.type.topGrade := by
  obtain ⟨f, -, hpq⟩ := h
  exact topGrade_le_of_typeMap_eq_some hpq

/-- The principal **tail** above a labelled cover: all labelled covers extending it. -/
def tail (x : LabelledExt R) : Set (LabelledExt R) := {y | x ≤ y}

@[simp] theorem mem_tail {x y : LabelledExt R} : y ∈ x.tail ↔ x ≤ y := Iff.rfl

end LabelledExt

variable {R : KnightRealization α M}

/-! ### Directedness: covering + consistency give common larger labelled covers -/

/-- **Absorption** (minimal hypotheses — clauses (2) and (3) suffice): above any labelled
cover there is a labelled cover containing any prescribed tuple.  *Concatenate*
(`exists_common_tuple`), *cover* (clause (3)), *restrict* (clause (2)).  No
existential-closure clause is consulted, and no coface is manufactured: the larger cover is
one of the realization's own. -/
theorem exists_labelledExt_le (hcons : R.IsExactParentConsistent)
    (hcov : R.IsInitialSegmentCovering) (x : R.LabelledExt) {m : ℕ} (s : Fin m ↪ M) :
    ∃ y : R.LabelledExt, x ≤ y ∧ ∃ g : Fin m ↪ Fin y.arity, g.trans y.tuple = s := by
  obtain ⟨k, w, g0, hwt, hws⟩ := exists_common_tuple x.tuple s
  obtain ⟨k', u, hu, husome⟩ := hcov w
  obtain ⟨q, hq⟩ := Option.isSome_iff_exists.mp husome
  have htuple : ((Fin.castAddEmb k).trans (Fin.castAddEmb k')).trans u = x.tuple := by
    rw [Function.Embedding.trans_assoc, hu]
    exact hwt
  have htype : typeMap ((Fin.castAddEmb k).trans (Fin.castAddEmb k')) q = some x.type := by
    have h := hcons u q ((Fin.castAddEmb k).trans (Fin.castAddEmb k')) hq
    rw [htuple, x.eval_eq] at h
    exact h.symm
  refine ⟨⟨_, u, q, hq⟩, ⟨(Fin.castAddEmb k).trans (Fin.castAddEmb k'), htuple, htype⟩,
    g0.trans (Fin.castAddEmb k'), ?_⟩
  rw [Function.Embedding.trans_assoc, hu]
  exact hws

/-- Convenience wrapper of `exists_labelledExt_le` for a full model. -/
theorem IsModel.exists_labelledExt_le (hR : R.IsModel) (x : R.LabelledExt) {m : ℕ}
    (s : Fin m ↪ M) :
    ∃ y : R.LabelledExt, x ≤ y ∧ ∃ g : Fin m ↪ Fin y.arity, g.trans y.tuple = s :=
  KnightRealization.exists_labelledExt_le hR.consistent hR.covering x s

/-- **Headline 1 — model-internal directedness** (minimal hypotheses — clauses (2) and (3)
suffice): any two labelled covers have a common labelled extension.  Cor. 5.3.8's printed
"amalgamation" citation is replaced by this theorem; no §4.3, no `ExtendsDomain`, no
producer. -/
theorem directed_labelledExt (hcons : R.IsExactParentConsistent)
    (hcov : R.IsInitialSegmentCovering) (x y : R.LabelledExt) :
    ∃ z : R.LabelledExt, x ≤ z ∧ y ≤ z := by
  obtain ⟨z, hxz, g, hg⟩ := exists_labelledExt_le hcons hcov x y.tuple
  refine ⟨z, hxz, g, hg, ?_⟩
  have h := hcons z.tuple z.type g z.eval_eq
  rw [hg, y.eval_eq] at h
  exact h.symm

/-- Convenience wrapper of `directed_labelledExt` for a full model. -/
theorem IsModel.directed_labelledExt (hR : R.IsModel) (x y : R.LabelledExt) :
    ∃ z : R.LabelledExt, x ≤ z ∧ y ≤ z :=
  KnightRealization.directed_labelledExt hR.consistent hR.covering x y

/-- A covering realization has labelled covers (clause (3) alone suffices: it labels an
extension of the empty tuple). -/
theorem nonempty_labelledExt (hcov : R.IsInitialSegmentCovering) : Nonempty R.LabelledExt := by
  obtain ⟨k, u, -, husome⟩ := hcov (Function.Embedding.ofIsEmpty : Fin 0 ↪ M)
  obtain ⟨q, hq⟩ := Option.isSome_iff_exists.mp husome
  exact ⟨⟨_, u, q, hq⟩⟩

/-- Convenience wrapper of `nonempty_labelledExt` for a full model. -/
theorem IsModel.nonempty_labelledExt (hR : R.IsModel) : Nonempty R.LabelledExt :=
  KnightRealization.nonempty_labelledExt hR.covering

/-! ### Dominating and coinitial sets of covers (Def. 5.3.9 / Cor. 5.3.8 vocabulary) -/

/-- A set of labelled covers is **dominating** when every labelled cover has a member above it
(Def. 5.3.9's "dominating set"; for a model this quantification over labelled covers agrees
with quantification over arbitrary tuples, `isDominating_iff` — the form
`StabilizesTo` uses). -/
def IsDominating (D : Set R.LabelledExt) : Prop :=
  ∀ x : R.LabelledExt, ∃ y ∈ D, x ≤ y

/-- A set of labelled covers is **coinitial** when above every labelled cover it contains a
whole principal tail (Cor. 5.3.8's "coinitial set"): every cover has an extension past which
*all* covers are members.  Unlike dominating sets, coinitial sets are closed under finite
intersection (`IsCoinitial.inter`) — they form a filter with the tails
(`isCoinitial_tail`). -/
def IsCoinitial (D : Set R.LabelledExt) : Prop :=
  ∀ x : R.LabelledExt, ∃ y, x ≤ y ∧ y.tail ⊆ D

/-- The actual cover order supplies Mathlib's directed-order interface. -/
theorem labelledExt_isDirectedOrder (hcons : R.IsExactParentConsistent)
    (hcov : R.IsInitialSegmentCovering) : IsDirectedOrder R.LabelledExt :=
  ⟨directed_labelledExt hcons hcov⟩

/-- Knight's coinitial tails are precisely eventual properties of the cover filter. -/
theorem isCoinitial_iff_eventually (hcons : R.IsExactParentConsistent)
    (hcov : R.IsInitialSegmentCovering) (D : Set R.LabelledExt) :
    IsCoinitial D ↔ ∀ᶠ x in Filter.atTop, x ∈ D := by
  let := nonempty_labelledExt hcov
  let := labelledExt_isDirectedOrder hcons hcov
  constructor
  · intro h
    obtain ⟨y, _, hy⟩ := h (Classical.arbitrary R.LabelledExt)
    exact Filter.eventually_atTop.mpr ⟨y, hy⟩
  · intro h x
    obtain ⟨y, hy⟩ := Filter.eventually_atTop.mp h
    obtain ⟨z, hxz, hyz⟩ := exists_ge_ge x y
    exact ⟨z, hxz, fun w hw => hy w (hyz.trans hw)⟩

/-- Knight's domination is frequent membership in the same filter, not eventual membership. -/
theorem isDominating_iff_frequently (hcons : R.IsExactParentConsistent)
    (hcov : R.IsInitialSegmentCovering) (D : Set R.LabelledExt) :
    IsDominating D ↔ ∃ᶠ x in Filter.atTop, x ∈ D := by
  let := nonempty_labelledExt hcov
  let := labelledExt_isDirectedOrder hcons hcov
  rw [Filter.frequently_atTop]
  exact forall_congr' fun x => exists_congr fun y => and_comm

/-- A coinitial set is dominating (the trivial half of Cor. 5.3.8). -/
theorem IsCoinitial.isDominating {D : Set R.LabelledExt} (hD : IsCoinitial D) :
    IsDominating D := fun x => by
  obtain ⟨y, hxy, hy⟩ := hD x
  exact ⟨y, hy (le_refl y), hxy⟩

/-- Domination over labelled covers is domination over **arbitrary tuples** — the
quantification `StabilizesTo` (Def. 5.3.9) uses (minimal hypotheses — clauses (2) and (3)
suffice).  Forward: absorb the tuple into a labelled cover (covering) and dominate it;
backward: apply to the cover's own tuple and read the label back (consistency). -/
theorem isDominating_iff (hcons : R.IsExactParentConsistent)
    (hcov : R.IsInitialSegmentCovering) {D : Set R.LabelledExt} :
    IsDominating D ↔
      ∀ {m : ℕ} (s : Fin m ↪ M), ∃ y ∈ D, ∃ g : Fin m ↪ Fin y.arity, g.trans y.tuple = s := by
  constructor
  · intro hD m s
    obtain ⟨k, u, hu, husome⟩ := hcov s
    obtain ⟨q, hq⟩ := Option.isSome_iff_exists.mp husome
    obtain ⟨y, hyD, f, hf, -⟩ := hD ⟨_, u, q, hq⟩
    have hf' : f.trans y.tuple = u := hf
    refine ⟨y, hyD, (Fin.castAddEmb k).trans f, ?_⟩
    rw [Function.Embedding.trans_assoc, hf']
    exact hu
  · intro h x
    obtain ⟨y, hyD, g, hg⟩ := h x.tuple
    refine ⟨y, hyD, g, hg, ?_⟩
    have h' := hcons y.tuple y.type g y.eval_eq
    rw [hg, x.eval_eq] at h'
    exact h'.symm

/-- Convenience wrapper of `isDominating_iff` for a full model. -/
theorem IsModel.isDominating_iff (hR : R.IsModel) {D : Set R.LabelledExt} :
    IsDominating D ↔
      ∀ {m : ℕ} (s : Fin m ↪ M), ∃ y ∈ D, ∃ g : Fin m ↪ Fin y.arity, g.trans y.tuple = s :=
  KnightRealization.isDominating_iff hR.consistent hR.covering

/-- The poset form of the **Lemma 5.3.7 ratchet**: once membership is lost above a member, it
never returns.  (Lemma 5.3.7's "on a larger cover the provisional value stays fixed or jumps
to `≥ α + K^q`, irreversibly", stripped to the consequence Cor. 5.3.8 consumes.  Instantiating
this for the provisional-value sets `stableSet` is Lemma 5.3.7 proper — provisional-value row
arithmetic over given types, one of #51's later boundaries.) -/
def IsRatcheted (D : Set R.LabelledExt) : Prop :=
  ∀ ⦃x⦄, x ∈ D → ∀ ⦃y⦄, x ≤ y → y ∉ D → ∀ ⦃z⦄, y ≤ z → z ∉ D

/-- An upward-closed set is (vacuously) ratcheted. -/
theorem isRatcheted_of_upwardClosed {D : Set R.LabelledExt}
    (h : ∀ ⦃x y : R.LabelledExt⦄, x ≤ y → x ∈ D → y ∈ D) : IsRatcheted D :=
  fun _ hx _ hxy hy => absurd (h hxy hx) hy

/-- **Headline 2 — the dominating → coinitial upgrade** (the substantive half of Cor. 5.3.8):
a dominating, ratcheted set of covers is coinitial.  Above any cover pick a member `y`; if
some `z ≥ y` were outside, the ratchet would keep every cover above `z` outside — but the set
dominates a cover above `z`.  Pure order theory over the poset of headline 1; the model enters
through domination (Def. 5.3.9) and, later, through the ratchet instance (Lemma 5.3.7). -/
theorem IsDominating.isCoinitial {D : Set R.LabelledExt} (hD : IsDominating D)
    (hr : IsRatcheted D) : IsCoinitial D := by
  intro x
  obtain ⟨y, hyD, hxy⟩ := hD x
  refine ⟨y, hxy, fun z hz => ?_⟩
  by_contra hzD
  obtain ⟨w, hwD, hzw⟩ := hD z
  exact hr hyD hz hzD hzw hwD

/-- **Cor. 5.3.8** (both halves, over the ratchet): a ratcheted set of covers is coinitial iff
it is dominating.  Proved from model-internal directedness vocabulary alone — the printed
"amalgamation" citation is not used (`directed_labelledExt` supplies everything the
surrounding filter arguments need). -/
theorem isCoinitial_iff_isDominating {D : Set R.LabelledExt} (hr : IsRatcheted D) :
    IsCoinitial D ↔ IsDominating D :=
  ⟨IsCoinitial.isDominating, fun hD => hD.isCoinitial hr⟩

/-! ### Finite intersections of coinitial tails -/

/-- Coinitial sets are closed under (binary) intersection: pass to a tail for the first set,
then a further tail for the second. -/
theorem IsCoinitial.inter {D E : Set R.LabelledExt} (hD : IsCoinitial D)
    (hE : IsCoinitial E) : IsCoinitial (D ∩ E) := by
  intro x
  obtain ⟨y, hxy, hyD⟩ := hD x
  obtain ⟨z, hyz, hzE⟩ := hE y
  exact ⟨z, hxy.trans hyz, fun w hw => ⟨hyD (hyz.trans hw), hzE hw⟩⟩

theorem isCoinitial_univ : IsCoinitial (Set.univ : Set R.LabelledExt) :=
  fun x => ⟨x, le_refl x, fun _ _ => Set.mem_univ _⟩

/-- Coinitial sets are closed under **finite** intersection (the filter fact of Cor. 5.3.8
that Lemma 5.3.10's "sufficiently large cover" selection needs — one coinitial set per cell of
the finite `dom p`; dominating sets are not so closed). -/
theorem isCoinitial_biInter {ι : Type*} (s : Finset ι) {D : ι → Set R.LabelledExt} :
    (∀ i ∈ s, IsCoinitial (D i)) → IsCoinitial (⋂ i ∈ s, D i) := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    intro _
    simpa using isCoinitial_univ
  | @insert a s ha ih =>
    intro h
    rw [Finset.set_biInter_insert]
    exact (h a (Finset.mem_insert_self a s)).inter
      (ih fun i hi => h i (Finset.mem_insert_of_mem hi))

/-- Every principal tail is coinitial (minimal hypotheses — clauses (2) and (3) suffice; this
is where headline 1's directedness enters: the common extension of the base point and any
cover starts a tail inside the given tail).  With `IsCoinitial.inter`, the tails of the
labelled covers generate a filter. -/
theorem isCoinitial_tail (hcons : R.IsExactParentConsistent)
    (hcov : R.IsInitialSegmentCovering) (x : R.LabelledExt) : IsCoinitial x.tail := by
  intro y
  obtain ⟨z, hxz, hyz⟩ := directed_labelledExt hcons hcov x y
  exact ⟨z, hyz, fun w hw => hxz.trans hw⟩

/-- Convenience wrapper of `isCoinitial_tail` for a full model. -/
theorem IsModel.isCoinitial_tail (hR : R.IsModel) (x : R.LabelledExt) :
    IsCoinitial x.tail :=
  KnightRealization.isCoinitial_tail hR.consistent hR.covering x

/-- **Headline 3 — finite intersections of coinitial tails are coinitial** (minimal
hypotheses — clauses (2) and (3) suffice). -/
theorem isCoinitial_biInter_tail (hcons : R.IsExactParentConsistent)
    (hcov : R.IsInitialSegmentCovering) {ι : Type*} (s : Finset ι)
    (x : ι → R.LabelledExt) : IsCoinitial (⋂ i ∈ s, (x i).tail) :=
  isCoinitial_biInter s fun i _ => isCoinitial_tail hcons hcov (x i)

/-- Convenience wrapper of `isCoinitial_biInter_tail` for a full model. -/
theorem IsModel.isCoinitial_biInter_tail (hR : R.IsModel) {ι : Type*} (s : Finset ι)
    (x : ι → R.LabelledExt) : IsCoinitial (⋂ i ∈ s, (x i).tail) :=
  KnightRealization.isCoinitial_biInter_tail hR.consistent hR.covering s x

/-! ### The stabilization sets of Def. 5.3.9 on the poset -/

/-- The **stabilization set** of a cell: the labelled covers extending `x` on which the
transported cell has provisional value `γ` (relationally, `IsProvisionalValue` — no chooser).
This is Def. 5.3.9's value set as a subset of the labelled-cover poset; `StabilizesTo` says
exactly that it is dominating (`stabilizesTo_iff_isDominating`).  Every member lies
above `x` by construction. -/
def stableSet (x : R.LabelledExt) (Xi : Cell x.type.scheme.scheme) (γ : ExtOrd) :
    Set R.LabelledExt :=
  {y | ∃ (f : Fin x.arity ↪ Fin y.arity) (_ : f.trans y.tuple = x.tuple)
    (hpq : typeMap f y.type = some x.type),
    y.type.IsProvisionalValue (mapCell hpq Xi) γ}

/-- **Def. 5.3.9's dominating form is poset domination** (minimal hypotheses — clauses (2)
and (3) suffice): the provisional values of `Ξ` stabilize to `γ` over `x` (`StabilizesTo`,
quantifying over arbitrary tuples) iff the stabilization set is dominating in the
labelled-cover poset.  This pins the ambient poset of the §5.3 arguments once: the coinitial
upgrade (headline 2) and tail intersections (headline 3) then apply to these sets as soon as
the Lemma 5.3.7 ratchet instance lands. -/
theorem stabilizesTo_iff_isDominating (hcons : R.IsExactParentConsistent)
    (hcov : R.IsInitialSegmentCovering) (x : R.LabelledExt)
    (Xi : Cell x.type.scheme.scheme) (γ : ExtOrd) :
    R.StabilizesTo x.tuple x.type Xi γ ↔ IsDominating (stableSet x Xi γ) := by
  constructor
  · intro H x'
    obtain ⟨m', u, g, f, q, hpq, hq, hgu, hfu, hval⟩ := H x'.tuple
    refine ⟨⟨_, u, q, hq⟩, ⟨f, hfu, hpq, hval⟩, g, hgu, ?_⟩
    have h := hcons u q g hq
    rw [hgu, x'.eval_eq] at h
    exact h.symm
  · intro hD m s
    obtain ⟨k, u₀, hu₀, husome⟩ := hcov s
    obtain ⟨q₀, hq₀⟩ := Option.isSome_iff_exists.mp husome
    obtain ⟨z, hzD, e, he, -⟩ := hD ⟨_, u₀, q₀, hq₀⟩
    have he' : e.trans z.tuple = u₀ := he
    obtain ⟨f, hf, hpq, hval⟩ := hzD
    refine ⟨z.arity, z.tuple, (Fin.castAddEmb k).trans e, f, z.type, hpq, z.eval_eq, ?_,
      hf, hval⟩
    rw [Function.Embedding.trans_assoc, he']
    exact hu₀

/-- Convenience wrapper of `stabilizesTo_iff_isDominating` for a full model. -/
theorem IsModel.stabilizesTo_iff_isDominating (hR : R.IsModel) (x : R.LabelledExt)
    (Xi : Cell x.type.scheme.scheme) (γ : ExtOrd) :
    R.StabilizesTo x.tuple x.type Xi γ ↔ IsDominating (stableSet x Xi γ) :=
  KnightRealization.stabilizesTo_iff_isDominating hR.consistent hR.covering x Xi γ

/-! ### Top-grade growth -/

/-- The **growth set** at threshold `K`: the labelled covers whose label has top grade
(Def. 5.3.1's `K^p`) strictly above `K`.  Upward closed by `topGrade_mono`. -/
def growthSet (R : KnightRealization α M) (K : ℕ) : Set R.LabelledExt :=
  {y | K < y.type.topGrade}

theorem growthSet_upwardClosed {K : ℕ} :
    ∀ ⦃x y : R.LabelledExt⦄, x ≤ y → x ∈ R.growthSet K → y ∈ R.growthSet K :=
  fun _ _ h hx => lt_of_lt_of_le hx (LabelledExt.topGrade_mono h)

/-- The **growth branch** of Lemma 5.3.10's dichotomy, in dominating form (mirroring
`StabilizesTo`): for every `K` there are dominating covers of top grade `> K`.  The
alternative branch — `K^q` eventually constant — is Case 1 of Lemma 5.3.10 (no second witness
needed); the split between them is classical control flow in the consumer (#51 boundary 3),
never a theorem-milestone here. -/
def HasTopGradeGrowth (R : KnightRealization α M) : Prop :=
  ∀ K : ℕ, IsDominating (R.growthSet K)

/-- **Headline 4 — sufficiently large covers exhibit top-grade growth**: under the growth
branch, the growth sets are not merely dominating but **coinitial** — above every labelled
cover there is a cover past which *every* labelled cover has top grade `> K`.  The upgrade is
free of any ratchet hypothesis: monotonicity of `K^p` (`topGrade_le_of_typeMap_eq_some`) makes
the growth sets upward closed, and upward-closed dominating sets are coinitial.  This is what
Lemma 5.3.10(2b) intersects with the stabilization tails to select its larger cover and its
strictly-higher-grade full-scope `∞`-cell. -/
theorem HasTopGradeGrowth.isCoinitial_growthSet (h : R.HasTopGradeGrowth) (K : ℕ) :
    IsCoinitial (R.growthSet K) :=
  (h K).isCoinitial (isRatcheted_of_upwardClosed growthSet_upwardClosed)

/-- The tuple-quantified reading of the growth branch (the recon's Lean shape: "for every `K`,
every tuple has a labelled common extension `u` with type `q` and `K < K^q`"; minimal
hypotheses — clauses (2) and (3) suffice). -/
theorem hasTopGradeGrowth_iff (hcons : R.IsExactParentConsistent)
    (hcov : R.IsInitialSegmentCovering) :
    R.HasTopGradeGrowth ↔
      ∀ (K : ℕ) {m : ℕ} (s : Fin m ↪ M),
        ∃ (m' : ℕ) (u : Fin m' ↪ M) (g : Fin m ↪ Fin m') (q : S α.1 m'),
          R.eval u = some q ∧ g.trans u = s ∧ K < q.topGrade := by
  constructor
  · intro h K m s
    obtain ⟨y, hyK, g, hg⟩ := ((isDominating_iff hcons hcov).mp (h K)) s
    exact ⟨y.arity, y.tuple, g, y.type, y.eval_eq, hg, hyK⟩
  · intro h K
    refine (isDominating_iff hcons hcov).mpr fun {m} s => ?_
    obtain ⟨m', u, g, q, hq, hgu, hK⟩ := h K s
    exact ⟨⟨_, u, q, hq⟩, hK, g, hgu⟩

/-- Convenience wrapper of `hasTopGradeGrowth_iff` for a full model. -/
theorem IsModel.hasTopGradeGrowth_iff (hR : R.IsModel) :
    R.HasTopGradeGrowth ↔
      ∀ (K : ℕ) {m : ℕ} (s : Fin m ↪ M),
        ∃ (m' : ℕ) (u : Fin m' ↪ M) (g : Fin m ↪ Fin m') (q : S α.1 m'),
          R.eval u = some q ∧ g.trans u = s ∧ K < q.topGrade :=
  KnightRealization.hasTopGradeGrowth_iff hR.consistent hR.covering

end KnightRealization

end VaughtConjecture.Knight

end

end _Consolidated_018

-- Source: VaughtConjecture.Knight.ExtensionSets
section _Consolidated_019

/-! # Extension sets over a tuple: syntactic, realized, reduced

Three different sets of one-point extensions of a stage type `p : S α n` are in play, and the
Scott-process reading of the tower (Larson, Def. 3.1) must not identify them:

* the **syntactic coface fibre** `cofaceSet p = {q | IsCoface p q}`: every same-stage type
  restricting to `p` along the initial face, with no model in sight;
* the extensions **actually realized** over a tuple `t` in a realization `R`,
  `R.realizedExt t = {q | ∃ y ∉ range t, R (t⌢y) = some q}`;
* the **lower-stage extensions obtained by reducing higher-stage cofaces**,
  `reducedExt h p = reduceType '' cofaceSet p`, for `p` at the higher stage.

Laws proved here, unconditionally or under exact parent consistency / modelhood only:

* realized extensions are cofaces (`realizedExt_subset_cofaceSet`), and Knight's
  `RealizesSome` is nonemptiness of `realizedExt ∩ U` (`realizesSome_iff`);
* restriction along a coordinate embedding `e`, through `onePointProj e`, for each of the
  three sets (`cofaceSet_restrict`, `realizedExt_restrict`, `reducedExt_restrict`);
* reduction: the reduct realizes exactly the reductions of what `R` realizes
  (`realizedExt_reduct`, an equality), reduced cofaces are cofaces of the reduced type
  (`reducedExt_subset_cofaceSet`), and what a reduct realizes over `t` is the reduction of a
  higher-stage coface of the label of `t` (`realizedExt_reduct_subset_reducedExt`);
* class-wide eligibility: `eligible α p` is the set of extensions realized over some tuple of
  type `p` in some model; `eligible_subset_cofaceSet`, `realizedExt_subset_eligible`, and
  reduction maps eligible to eligible (`reduceType_mem_eligible`, via `IsModel.reduct`).

**What is not proved: the lifting clause.**  Larson's coherence condition (2b) for a Scott
process reads, for `α < β`, `E(V_{α+1,β} φ) ⊆ V_{α,β}[{ψ ∈ Φ^{n+1}_β | H(ψ, i_n) = φ}]`: every
extension asserted at the lower stage by the reduction of `φ` is the reduction of a
higher-stage coface of `φ`.  Its analogue here is `LiftingLaw h`:
`eligible α (reduceType p) ⊆ reducedExt h p` for every `p` at the higher stage, with the
realized strengthening `RealizedLiftingLaw h` (the lift is realized over the given tuple).
Nothing in this file supplies either: the tower's existential clauses (`genSat`,
`bottomPattern`, uniformity, dominance) assert realization of *some* member of prescribed
families only, and the converse inclusion `reducedExt ⊆ eligible` is likewise not asserted.
`RealizedLiftingLaw` is the form a cross-stage back-and-forth argument should consume directly:
it speaks only of tuples realized in a model.  `LiftingLaw` is its type-level shadow; passing
from one to the other (`LiftingLaw.of_realized`) needs every type to be realized in some model,
which is **not** to be added as a hypothesis merely to reach the all-types interface.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

universe w

variable {n : ℕ}

/-! ### The syntactic coface fibre -/

section Syntactic

variable {α : Ordinal.{0}}

/-- The syntactic coface fibre of `p`, as a set: every same-stage type restricting to `p` along
the initial face `Fin.castSuccEmb`. -/
def cofaceSet (p : S α n) : Set (S α (n + 1)) := {q | IsCoface p q}

@[simp] theorem mem_cofaceSet {p : S α n} {q : S α (n + 1)} :
    q ∈ cofaceSet p ↔ IsCoface p q := Iff.rfl

/-- The initial face of `onePointProj e` is `e` followed by the initial face. -/
theorem castSuccEmb_trans_onePointProj {m : ℕ} (e : Fin m ↪ Fin n) :
    Fin.castSuccEmb.trans (onePointProj e) = e.trans Fin.castSuccEmb :=
  Function.Embedding.ext fun i => onePointProj_castSucc e i

/-- **Restriction of cofaces**: a coface of `p` restricts along `onePointProj e`, when the face
is visible, to a coface of the restriction of `p` along `e`. -/
theorem cofaceSet_restrict {m : ℕ} (e : Fin m ↪ Fin n) {p : S α n} {p₀ : S α m}
    (hp : typeMap e p = some p₀) {q : S α (n + 1)} (hq : q ∈ cofaceSet p) {q₀ : S α (m + 1)}
    (hq₀ : typeMap (onePointProj e) q = some q₀) : q₀ ∈ cofaceSet p₀ := by
  have h1 : typeMap Fin.castSuccEmb q₀ = typeMap (Fin.castSuccEmb.trans (onePointProj e)) q :=
    typeMap_trans _ _ q q₀ hq₀
  have h3 : typeMap e p = typeMap (e.trans Fin.castSuccEmb) q := typeMap_trans e _ q p hq
  change typeMap Fin.castSuccEmb q₀ = some p₀
  rw [h1, castSuccEmb_trans_onePointProj, ← h3, hp]

end Syntactic

/-! ### Lower-stage extensions obtained by reducing higher-stage cofaces -/

section Reduced

variable {α β : LimitStage}

/-- The extensions of the reduced type obtained by **reducing higher-stage cofaces**: the image
under `reduceType` of the coface fibre of `p` at the higher stage `β`. -/
noncomputable def reducedExt (h : α ≤ β) (p : S β.1 n) : Set (S α.1 (n + 1)) :=
  reduceType α.2 h '' cofaceSet p

/-- Reduced cofaces are cofaces of the reduced type (reduction commutes with restriction). -/
theorem reducedExt_subset_cofaceSet (h : α ≤ β) (p : S β.1 n) :
    reducedExt h p ⊆ cofaceSet (reduceType α.2 h p) := by
  rintro _ ⟨q, hq, rfl⟩
  change typeMap Fin.castSuccEmb (reduceType α.2 h q) = some (reduceType α.2 h p)
  rw [typeMap_reduceType_comm α.2 h, mem_cofaceSet.mp hq]
  rfl

/-- **Restriction of reduced extensions** along `onePointProj e`, when the face is visible. -/
theorem reducedExt_restrict (h : α ≤ β) {m : ℕ} (e : Fin m ↪ Fin n) {p : S β.1 n}
    {p₀ : S β.1 m} (hp : typeMap e p = some p₀) {q' : S α.1 (n + 1)} (hq' : q' ∈ reducedExt h p)
    {r : S α.1 (m + 1)} (hr : typeMap (onePointProj e) q' = some r) : r ∈ reducedExt h p₀ := by
  obtain ⟨q, hq, rfl⟩ := hq'
  rw [typeMap_reduceType_comm α.2 h] at hr
  rcases hq₀ : typeMap (onePointProj e) q with _ | q₀
  · rw [hq₀] at hr
    cases hr
  · rw [hq₀, Option.map_some, Option.some.injEq] at hr
    exact ⟨q₀, cofaceSet_restrict e hp hq hq₀, hr⟩

end Reduced

/-! ### Extensions actually realized over a tuple -/

namespace KnightRealization

variable {M : Type w} {α β : LimitStage}

/-- The extensions **actually realized** over `t` in `R`: the labels of the concatenations
`t⌢y`, `y` off `t`. -/
def realizedExt (R : KnightRealization α M) (t : Fin n ↪ M) : Set (S α.1 (n + 1)) :=
  {q | ∃ (y : M) (hy : y ∉ Set.range t), R.eval (snoc t y hy) = some q}

variable {R : KnightRealization α M} {t : Fin n ↪ M} {p : S α.1 n}

/-- Under exact parent consistency, realized extensions of a labelled tuple are cofaces of its
label. -/
theorem realizedExt_subset_cofaceSet (hR : R.IsExactParentConsistent) (hp : R.eval t = some p) :
    R.realizedExt t ⊆ cofaceSet p := by
  rintro q ⟨y, hy, hq⟩
  exact isCoface_of_consistent hR hp hq

/-- Knight's `RealizesSome` is nonemptiness of the realized coface set within `U`
(unconditional form). -/
theorem realizesSome_iff_nonempty (U : Set (S α.1 (n + 1))) :
    R.RealizesSome t p U ↔ (R.realizedExt t ∩ cofaceSet p ∩ U).Nonempty := by
  constructor
  · rintro ⟨y, hy, q, hU, hc, hq⟩
    exact ⟨q, ⟨⟨y, hy, hq⟩, hc⟩, hU⟩
  · rintro ⟨q, ⟨⟨y, hy, hq⟩, hc⟩, hU⟩
    exact ⟨y, hy, q, hU, hc, hq⟩

/-- Under exact parent consistency the coface condition is redundant: `RealizesSome` is
nonemptiness of `realizedExt ∩ U`. -/
theorem realizesSome_iff (hR : R.IsExactParentConsistent) (hp : R.eval t = some p)
    (U : Set (S α.1 (n + 1))) : R.RealizesSome t p U ↔ (R.realizedExt t ∩ U).Nonempty := by
  rw [realizesSome_iff_nonempty]
  constructor
  · rintro ⟨q, ⟨hq, -⟩, hU⟩
    exact ⟨q, hq, hU⟩
  · rintro ⟨q, hq, hU⟩
    exact ⟨q, ⟨hq, realizedExt_subset_cofaceSet hR hp hq⟩, hU⟩

/-- **Restriction of realized extensions**: under exact parent consistency, a realized extension
of `t` restricts along `onePointProj e`, when the face is visible, to a realized extension of
`e.trans t` (by the same witness point). -/
theorem realizedExt_restrict (hR : R.IsExactParentConsistent) {m : ℕ} (e : Fin m ↪ Fin n)
    (t : Fin n ↪ M) {q : S α.1 (n + 1)} (hq : q ∈ R.realizedExt t) {q₀ : S α.1 (m + 1)}
    (hq₀ : typeMap (onePointProj e) q = some q₀) : q₀ ∈ R.realizedExt (e.trans t) := by
  obtain ⟨y, hy, hq⟩ := hq
  obtain ⟨hy', _, heval⟩ := restrict_actual_extension hR e rfl hy hq hq₀
  exact ⟨y, hy', heval⟩

/-- **Reduction of realized extensions** (an equality): the reduct realizes over `t` exactly the
reductions of what `R` realizes over `t`. -/
theorem realizedExt_reduct (h : α ≤ β) (R : KnightRealization β M) (t : Fin n ↪ M) :
    KnightRealization.realizedExt (R.reduct h) t = reduceType α.2 h '' R.realizedExt t := by
  ext q'
  constructor
  · rintro ⟨y, hy, hq'⟩
    rw [TypeTower.Realization.reduct_eval] at hq'
    rcases hq : R.eval (snoc t y hy) with _ | q
    · rw [hq] at hq'
      cases hq'
    · rw [hq, Option.map_some] at hq'
      exact ⟨q, ⟨y, hy, hq⟩, Option.some_injective _ hq'⟩
  · rintro ⟨q, ⟨y, hy, hq⟩, rfl⟩
    exact ⟨y, hy, by rw [TypeTower.Realization.reduct_eval, hq]; rfl⟩

/-- What a reduct realizes over a labelled tuple is the reduction of a higher-stage coface of
the label (exact parent consistency at the higher stage). -/
theorem realizedExt_reduct_subset_reducedExt (h : α ≤ β) {R : KnightRealization β M}
    (hR : R.IsExactParentConsistent) {t : Fin n ↪ M} {p : S β.1 n} (hp : R.eval t = some p) :
    KnightRealization.realizedExt (R.reduct h) t ⊆ reducedExt h p := by
  rw [realizedExt_reduct]
  exact Set.image_mono (realizedExt_subset_cofaceSet hR hp)

end KnightRealization

/-! ### Class-wide eligibility and the unsupplied lifting clause -/

section Eligible

variable {α β : LimitStage}

/-- **Eligible extensions** of `p`: the extensions realized over some tuple of type `p` in some
model of `S^α` (carriers in `Type w`; countable models live in `Type`).  This is the
model-theoretic extension set, as opposed to the syntactic fibre `cofaceSet p`; nothing here
identifies the two. -/
def eligible (α : LimitStage) (p : S α.1 n) : Set (S α.1 (n + 1)) :=
  {q | ∃ (M : Type w) (R : KnightRealization α M) (t : Fin n ↪ M),
    R.IsModel ∧ R.eval t = some p ∧ q ∈ R.realizedExt t}

/-- Eligible extensions are cofaces. -/
theorem eligible_subset_cofaceSet (p : S α.1 n) : eligible.{w} α p ⊆ cofaceSet p := by
  rintro q ⟨M, R, t, hR, hp, hq⟩
  exact KnightRealization.realizedExt_subset_cofaceSet hR.consistent hp hq

/-- What a model realizes over a tuple of type `p` is eligible for `p`. -/
theorem KnightRealization.realizedExt_subset_eligible {M : Type w} {R : KnightRealization α M}
    (hR : R.IsModel) {t : Fin n ↪ M} {p : S α.1 n} (hp : R.eval t = some p) :
    R.realizedExt t ⊆ eligible.{w} α p :=
  fun _ hq => ⟨M, R, t, hR, hp, hq⟩

/-- **Reduction preserves eligibility**: the reduction of an eligible extension of `p` is an
eligible extension of the reduction of `p` (the reduct of a model is a model). -/
theorem reduceType_mem_eligible (h : α ≤ β) {p : S β.1 n} {q : S β.1 (n + 1)}
    (hq : q ∈ eligible.{w} β p) : reduceType α.2 h q ∈ eligible.{w} α (reduceType α.2 h p) := by
  obtain ⟨M, R, t, hR, hp, hq⟩ := hq
  refine ⟨M, R.reduct h, t, hR.reduct h, ?_, ?_⟩
  · rw [TypeTower.Realization.reduct_eval, hp]
    rfl
  · rw [KnightRealization.realizedExt_reduct]
    exact ⟨q, hq, rfl⟩

/-- Eligible extensions of a reduced type that are reductions of higher-stage cofaces: the
inclusion `reducedExt h p ∩ eligible α (reduceType p) ⊆ eligible` is trivial; the substantive
question is the **lifting clause** below. -/
theorem eligible_reduceType_subset_cofaceSet (h : α ≤ β) (p : S β.1 n) :
    eligible.{w} α (reduceType α.2 h p) ⊆ cofaceSet (reduceType α.2 h p) :=
  eligible_subset_cofaceSet _

/-- **The lifting clause (analogue of Larson's coherence condition (2b)), not supplied.**
Every eligible extension of the reduction of `p` is the reduction of a higher-stage coface of
`p`.  This is the existence clause a cross-stage back-and-forth argument must consume: nothing
in the tower's existential clauses supplies it, and it is stated here only so that its use is
visible. -/
def LiftingLaw (h : α ≤ β) : Prop :=
  ∀ {n : ℕ} (p : S β.1 n), eligible.{w} α (reduceType α.2 h p) ⊆ reducedExt h p

/-- The lifting clause, unfolded: for every eligible lower-stage extension `q'` of the reduced
type there is a higher-stage coface `q` of `p` reducing to `q'`. -/
theorem liftingLaw_iff (h : α ≤ β) :
    LiftingLaw.{w} h ↔ ∀ {n : ℕ} (p : S β.1 n) (q' : S α.1 (n + 1)),
      q' ∈ eligible.{w} α (reduceType α.2 h p) →
        ∃ q : S β.1 (n + 1), IsCoface p q ∧ reduceType α.2 h q = q' := by
  constructor
  · intro H n p q' hq'
    obtain ⟨q, hq, rfl⟩ := H p hq'
    exact ⟨q, hq, rfl⟩
  · intro H n p q' hq'
    obtain ⟨q, hq, rfl⟩ := H p q' hq'
    exact ⟨q, hq, rfl⟩

/-- **The realized lifting clause, not supplied**: the lift is realized over the given tuple.
For every model `R` at the higher stage and every tuple `t` of type `p`, every eligible
extension of the reduced type is realized over `t` by the reduct.  Strictly stronger than
`LiftingLaw` (`LiftingLaw.of_realized`). -/
def RealizedLiftingLaw (h : α ≤ β) : Prop :=
  ∀ {M : Type w} {R : KnightRealization β M}, R.IsModel → ∀ {n : ℕ} {t : Fin n ↪ M}
    {p : S β.1 n}, R.eval t = some p →
      eligible.{w} α (reduceType α.2 h p) ⊆ KnightRealization.realizedExt (R.reduct h) t

/-- The realized lifting clause implies the lifting clause, provided the type `p` is realized in
some model at the higher stage.  Consumers should use `RealizedLiftingLaw` directly rather than
assume this realizability to pass through `LiftingLaw`. -/
theorem LiftingLaw.of_realized (h : α ≤ β) (H : RealizedLiftingLaw.{w} h)
    (hreal : ∀ {n : ℕ} (p : S β.1 n), ∃ (M : Type w) (R : KnightRealization β M)
      (t : Fin n ↪ M), R.IsModel ∧ R.eval t = some p) : LiftingLaw.{w} h := by
  intro n p
  obtain ⟨M, R, t, hR, hp⟩ := hreal p
  exact (H hR hp).trans (KnightRealization.realizedExt_reduct_subset_reducedExt h hR.consistent hp)

end Eligible

end VaughtConjecture.Knight

end

end _Consolidated_019
