/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import Mathlib.Data.Finset.Basic
public import Mathlib.Data.Finset.Sort
public import Mathlib.Order.Interval.Finset.Fin
public import Mathlib.Order.MinMax
public import Mathlib.Order.Monotone.Basic
public import Mathlib.Order.WithBot
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.SetTheory.Ordinal.Arithmetic
public import VaughtConjecture.AmalgamationPlan.Part01

/-!
# `VaughtConjecture.Knight.Part01`

Consolidated from 14 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: VaughtConjecture.Knight.DuplicationPlan
section _Consolidated_001

/-! # One-point duplication of an arbitrary support plan

Duplicate a pivot whose deletion is visible. The two coatoms carry the old
plan and its renamed copy; their overlap is identified literally. Folding
the new point back to the pivot is injective on every proper visible face.
Unlike a generic plan extension, this retains the exact geometry needed by
a definitional row extension. No semantic or lifting assertion is made here.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.DuplicationPlan

open AmalgamationPlan

variable {ι : Type*} [DecidableEq ι]

def old : ι ↪ Option ι := ⟨some, Option.some_injective _⟩

/-- Rename the pivot to the fresh point, fixing every other point. -/
def rename (v : ι) (a : ι) : Option ι := if a = v then none else some a

def fold (v : ι) (a : Option ι) : ι := a.getD v

omit [DecidableEq ι] in
@[simp] theorem old_apply (a : ι) : old a = some a := rfl
omit [DecidableEq ι] in
@[simp] theorem fold_old (v a : ι) : fold v (old a) = a := rfl
omit [DecidableEq ι] in
@[simp] theorem fold_none (v : ι) : fold v none = v := rfl
@[simp] theorem rename_self (v : ι) : rename v v = none := by simp [rename]
@[simp] theorem fold_rename (v a : ι) : fold v (rename v a) = a := by
  by_cases h : a = v <;> simp [rename, h, fold]

def renamed (v : ι) : ι ↪ Option ι :=
  ⟨rename v, fun a b h => by simpa using congrArg (fold v) h⟩

@[simp] theorem renamed_apply (v a : ι) : renamed v a = rename v a := rfl

theorem renamed_eq_old {v a : ι} (h : a ≠ v) : renamed v a = old a := by
  simp [rename, h]

@[simp] theorem none_mem_renamed (v : ι) (B : Finset ι) :
    none ∈ B.image (renamed v) ↔ v ∈ B := by
  simp only [Finset.mem_image]
  constructor
  · rintro ⟨a, ha, he⟩
    have hav : a = v := by simpa using congrArg (fold v) he
    simpa [hav] using ha
  · intro hv
    exact ⟨v, hv, rename_self v⟩

@[simp] theorem none_notMem_old (B : Finset ι) : none ∉ B.image old := by
  simp [old]

theorem image_renamed_of_notMem {v : ι} {B : Finset ι} (h : v ∉ B) :
    B.image (renamed v) = B.image old := by
  apply Finset.image_congr
  intro a ha
  exact renamed_eq_old (fun he => h (he ▸ ha))

@[simp] theorem image_fold_old (v : ι) (B : Finset ι) :
    (B.image old).image (fold v) = B := by
  simp [Finset.image_image, Function.comp_def, fold]

@[simp] theorem image_fold_renamed (v : ι) (B : Finset ι) :
    (B.image (renamed v)).image (fold v) = B := by
  simp [Finset.image_image, Function.comp_def]

def domain (A : Finset ι) : Finset (Option ι) := insert none (A.image old)

def plan (v : ι) (A : Finset ι) (P : Finset (Finset ι)) :
    Finset (Finset (Option ι)) :=
  P.image (Finset.image old) ∪ P.image (Finset.image (renamed v)) ∪ {domain A}

@[simp] theorem erase_none (A : Finset ι) : (domain A).erase none = A.image old := by
  simp [domain]

theorem erase_old (A : Finset ι) {v : ι} (hv : v ∈ A) :
    (domain A).erase (old v) = A.image (renamed v) := by
  have hr : A.image (renamed v) = insert none ((A.erase v).image old) := by
    conv_lhs => rw [← Finset.insert_erase hv, Finset.image_insert]
    rw [show renamed v v = none from rename_self v,
      image_renamed_of_notMem (Finset.notMem_erase v A)]
  rw [hr, domain, Finset.erase_insert_of_ne (by simp [old]),
    Finset.image_erase old.injective]

theorem overlap (A : Finset ι) (v : ι) :
    ((domain A).erase none).erase (old v) = (A.erase v).image old := by
  rw [erase_none, Finset.image_erase old.injective]

/-- The two embedded plans have exactly the same restriction to the overlap. -/
theorem overlap_agreement (A : Finset ι) (P : Finset (Finset ι)) (v : ι) :
    P.image (Finset.image old) ∩ ((A.erase v).image old).powerset =
      P.image (Finset.image (renamed v)) ∩ ((A.erase v).image old).powerset := by
  ext S
  simp only [Finset.mem_inter, Finset.mem_powerset]
  constructor
  · rintro ⟨hS, hsub⟩
    obtain ⟨B, hB, rfl⟩ := Finset.mem_image.mp hS
    have hvB : v ∉ B := by
      intro hvB
      have hm := hsub (Finset.mem_image.mpr ⟨v, hvB, rfl⟩)
      obtain ⟨a, ha, he⟩ := Finset.mem_image.mp hm
      exact Finset.notMem_erase v A (old.injective he ▸ ha)
    exact ⟨Finset.mem_image.mpr ⟨B, hB, image_renamed_of_notMem hvB⟩, hsub⟩
  · rintro ⟨hS, hsub⟩
    obtain ⟨B, hB, rfl⟩ := Finset.mem_image.mp hS
    have hvB : v ∉ B := fun h => none_notMem_old _ (hsub ((none_mem_renamed v B).mpr h))
    exact ⟨Finset.mem_image.mpr ⟨B, hB, (image_renamed_of_notMem hvB).symm⟩, hsub⟩

/-- The exact duplicated plan, not just an unspecified amalgamation plan. -/
theorem isPlan {A : Finset ι} {P : Finset (Finset ι)} (hP : Plan.IsPlan A P)
    {v : ι} (hv : v ∈ A) (hface : A.erase v ∈ P) :
    Plan.IsPlan (domain A) (plan v A P) := by
  have hQ : Plan.IsPlan ((domain A).erase none) (P.image (Finset.image old)) := by
    rw [erase_none]
    exact Plan.isPlan_image old hP
  have hR : Plan.IsPlan ((domain A).erase (old v))
      (P.image (Finset.image (renamed v))) := by
    rw [erase_old A hv]
    exact Plan.isPlan_image (renamed v) hP
  apply Plan.IsPlan.step (A := domain A) (a := none) (b := old v)
    (Finset.mem_insert_self _ _) (Finset.mem_insert_of_mem (Finset.mem_image.mpr ⟨v, hv, rfl⟩))
    (by simp) hQ hR
  · rw [overlap]
    exact ⟨Finset.mem_image.mpr ⟨A.erase v, hface, rfl⟩,
      Finset.mem_image.mpr ⟨A.erase v, hface,
        image_renamed_of_notMem (Finset.notMem_erase v A)⟩⟩
  · rw [overlap]
    exact overlap_agreement A P v
  · rfl

theorem old_face_mem {A : Finset ι} {P : Finset (Finset ι)} (hP : Plan.IsPlan A P)
    (v : ι) : A.image old ∈ plan v A P := by
  apply Finset.mem_union_left
  apply Finset.mem_union_left
  exact Finset.mem_image.mpr ⟨A, hP.domain_mem, rfl⟩

/-- No additional old face becomes visible. -/
theorem old_face_iff (v : ι) (A : Finset ι) (P : Finset (Finset ι)) (B : Finset ι) :
    B.image old ∈ plan v A P ↔ B ∈ P := by
  constructor
  · intro h
    simp only [plan, Finset.mem_union, Finset.mem_singleton] at h
    rcases h with (h | h) | h
    · obtain ⟨C, hC, he⟩ := Finset.mem_image.mp h
      have hCB := congrArg (Finset.image (fold v)) he
      simpa using (show C = B by simpa using hCB) ▸ hC
    · obtain ⟨C, hC, he⟩ := Finset.mem_image.mp h
      have hCB := congrArg (Finset.image (fold v)) he
      simpa using (show C = B by simpa using hCB) ▸ hC
    · exact (none_notMem_old B (h ▸ Finset.mem_insert_self none (A.image old))).elim
  · intro hB
    exact Finset.mem_union_left _ (Finset.mem_union_left _ (Finset.mem_image.mpr ⟨B, hB, rfl⟩))

theorem fold_mem {v : ι} {A : Finset ι} {P : Finset (Finset ι)}
    {B : Finset (Option ι)} (hB : B ∈ plan v A P) (hne : B ≠ domain A) :
    B.image (fold v) ∈ P := by
  simp only [plan, Finset.mem_union, Finset.mem_singleton] at hB
  rcases hB with (hB | hB) | hB
  · obtain ⟨C, hC, rfl⟩ := Finset.mem_image.mp hB
    simpa using hC
  · obtain ⟨C, hC, rfl⟩ := Finset.mem_image.mp hB
    simpa using hC
  · exact (hne hB).elim

private theorem fold_injOn_image (v : ι) (B : Finset ι) (e : ι ↪ Option ι)
    (he : ∀ a, fold v (e a) = a) : Set.InjOn (fold v) ↑(B.image e) := by
  intro x hx y hy hxy
  obtain ⟨a, _, rfl⟩ := Finset.mem_image.mp hx
  obtain ⟨b, _, rfl⟩ := Finset.mem_image.mp hy
  rw [he, he] at hxy
  exact congrArg e hxy

/-- Every proper visible scope has a bijective fold onto an old visible scope. -/
theorem fold_injOn {v : ι} {A : Finset ι} {P : Finset (Finset ι)}
    {B : Finset (Option ι)} (hB : B ∈ plan v A P) (hne : B ≠ domain A) :
    Set.InjOn (fold v) ↑B := by
  simp only [plan, Finset.mem_union, Finset.mem_singleton] at hB
  rcases hB with (hB | hB) | hB
  · obtain ⟨C, _, rfl⟩ := Finset.mem_image.mp hB
    exact fold_injOn_image v C old (fold_old v)
  · obtain ⟨C, _, rfl⟩ := Finset.mem_image.mp hB
    exact fold_injOn_image v C (renamed v) (fold_rename v)
  · exact (hne hB).elim

theorem card_fold {v : ι} {A : Finset ι} {P : Finset (Finset ι)}
    {B : Finset (Option ι)} (hB : B ∈ plan v A P) (hne : B ≠ domain A) :
    (B.image (fold v)).card = B.card :=
  Finset.card_image_iff.mpr (fold_injOn hB hne)

theorem fold_domain {A : Finset ι} {v : ι} (hv : v ∈ A) :
    (domain A).image (fold v) = A := by
  simp [domain, hv]

/-- Every nonempty plan supplies a pivot; it is not extra geometric data. -/
theorem exists_pivot {A : Finset ι} {P : Finset (Finset ι)}
    (hP : Plan.IsPlan A P) (hne : A.Nonempty) : ∃ v ∈ A, A.erase v ∈ P := by
  cases hP with
  | empty => exact (Finset.not_nonempty_empty hne).elim
  | singleton a => exact ⟨a, by simp, by simp⟩
  | @step A a b Q R P ha hb hab hQ hR hmem hre hPeq =>
    subst P
    exact ⟨a, ha, Finset.mem_union_left _ (Finset.mem_union_left _ hQ.domain_mem)⟩

end VaughtConjecture.Knight.DuplicationPlan

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.Value
section _Consolidated_002

/-! # Knight's ordinal labels: finite/limit parts, visibility replacement, truncation

Ported from Knight-VC `KnightVC/Basic.lean` (`ExtOrd`) and `KnightVC/OrdinalOps.lean`
@ f7c7847d (plus `IsNonSuccessor` from `PaperProtoFiber.lean`); `lemma_2_2_4` is renamed
`extVisibilityReplace_self_iff`.  The canonical block levels `blockLevel` are new.

The **label** of a cell (Knight, Def. 2.2.1) is a point of the extended ordinal line
`{-∞} ∪ Ordinal ∪ {∞}`: the bottom label `-∞`, an ordinal, or the top label `∞`.  Here this is
`ExtOrd := WithBot (WithTop Ordinal.{0})` with `⊥ = -∞`, `⊤ = ∞`, and `ExtOrd.ofOrd α` the
ordinal `α`.  The ordinal universe is fixed at `Ordinal.{0}`, as in Knight-VC: the labels of
the finite stage types are countable-ordinal data (every stage `α < ω₁` is an `Ordinal.{0}`),
and a universe-polymorphic variant can be added later if a consumer needs it.

The paper's idiosyncratic ordinal operations (Defs. 2.2.1–2.2.4) all rest on the unique
decomposition `α = μ + n` of an ordinal into a **limit part** `μ` (zero or a limit) and a
**finite part** `n < ω`:

* `limitPart α := ω * (α / ω)`, `finitePart α` = the natural number `α % ω`, with
  `decomposition : limitPart α + finitePart α = α`;
* `ordinalReplace α m := limitPart α + m` (Def. 2.2.2) replaces the finite part by `m`;
* `visibilityReplace α K m` (Def. 2.2.3) replaces it only when `finitePart α < K` (the
  visibility threshold `K`), and `extVisibilityReplace` lifts this to labels, fixing `⊥`
  and `⊤`; `extVisibilityReplace_self_iff` is Lemma 2.2.4 (self-visibility);
* `truncExt α` is the (strict) vertical truncation of a label at stage `α` (Def. 3.1.2):
  ordinals `≥ α` become the top label, ordinals `< α` are kept.  Its calculus
  (`truncExt_compose`, `truncExt_truncExt`, `truncExt_mono`, `truncExt_id_of_bound`,
  …) is what the vertical `reduce` of the Knight `TypeTower` instance (`Knight.Reduction`)
  is built from; `truncExt_evr_comm` records that truncation commutes with visibility
  replacement at every limit stage.  Knight-VC's non-strict truncation (which keeps the
  boundary label `ofOrd α`, and does not commute with visibility replacement there) is not
  used (decision #84; its comparison copy `legacyTruncExt` was retired with #88 (2/2));
* `IsNonSuccessor` (zero or a limit) and the canonical block levels
  `blockLevel ξ := ω + ω * ξ` (the ω-blocks of `docs/TERMINOLOGY.md`).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

/-- The extended ordinal line `{-∞} ∪ Ordinal ∪ {∞}` of labels (Knight, Def. 2.2.1):
`⊥` is the bottom label `-∞`, `⊤` is the top label `∞`, and `ExtOrd.ofOrd α` is the ordinal
`α`.  Fixed at `Ordinal.{0}` (see the module docstring). -/
abbrev ExtOrd : Type 1 := WithBot (WithTop Ordinal.{0})

namespace ExtOrd

/-- Embed an ordinal into the extended ordinal line as an ordinal label. -/
def ofOrd (α : Ordinal.{0}) : ExtOrd := ((α : WithTop Ordinal.{0}) : ExtOrd)

@[simp] theorem ofOrd_ne_bot (α : Ordinal.{0}) : ofOrd α ≠ (⊥ : ExtOrd) :=
  WithBot.coe_ne_bot

@[simp] theorem ofOrd_ne_top (α : Ordinal.{0}) : ofOrd α ≠ (⊤ : ExtOrd) :=
  fun h => WithTop.coe_ne_top (WithBot.coe_injective h)

@[simp] theorem ofOrd_inj {α β : Ordinal.{0}} : ofOrd α = ofOrd β ↔ α = β := by
  simp [ofOrd]

@[simp] theorem ofOrd_le_ofOrd {α β : Ordinal.{0}} : ofOrd α ≤ ofOrd β ↔ α ≤ β := by
  simp [ofOrd]

@[simp] theorem ofOrd_lt_ofOrd {α β : Ordinal.{0}} : ofOrd α < ofOrd β ↔ α < β := by
  simp [ofOrd]

@[simp] theorem bot_lt_ofOrd (α : Ordinal.{0}) : (⊥ : ExtOrd) < ofOrd α :=
  WithBot.bot_lt_coe _

@[simp] theorem ofOrd_lt_top (α : Ordinal.{0}) : ofOrd α < (⊤ : ExtOrd) :=
  WithBot.coe_lt_coe.mpr (WithTop.coe_lt_top α)

@[simp] theorem not_top_le_ofOrd (α : Ordinal.{0}) : ¬ (⊤ : ExtOrd) ≤ ofOrd α :=
  not_le_of_gt (ofOrd_lt_top α)

@[simp] theorem not_ofOrd_le_bot (α : Ordinal.{0}) : ¬ ofOrd α ≤ (⊥ : ExtOrd) :=
  not_le_of_gt (bot_lt_ofOrd α)

/-- Every label is the bottom label, the top label, or an ordinal label. -/
theorem cases (x : ExtOrd) : x = ⊥ ∨ x = ⊤ ∨ ∃ α : Ordinal.{0}, x = ofOrd α := by
  induction x using WithBot.recBotCoe with
  | bot => exact Or.inl rfl
  | coe y =>
    induction y using WithTop.recTopCoe with
    | top => exact Or.inr (Or.inl rfl)
    | coe α => exact Or.inr (Or.inr ⟨α, rfl⟩)

end ExtOrd

namespace Value

open Ordinal ExtOrd

/-! ### Limit and finite parts -/

/-- The limit part `μ` in the decomposition `α = μ + n` (`n < ω`), defined as `ω * (α / ω)`
by the ordinal division algorithm. -/
noncomputable def limitPart (α : Ordinal.{0}) : Ordinal.{0} :=
  Ordinal.omega0 * (α / Ordinal.omega0)

/-- The finite part `n` in the decomposition `α = μ + n`, the natural number `α % ω`. -/
noncomputable def finitePart (α : Ordinal.{0}) : ℕ :=
  (Ordinal.lt_omega0.mp (Ordinal.mod_lt α Ordinal.omega0_ne_zero)).choose

/-- The residue `α % ω` is the finite part, as an ordinal. -/
theorem finitePart_spec (α : Ordinal.{0}) :
    (α % Ordinal.omega0 : Ordinal) = ↑(finitePart α) :=
  (Ordinal.lt_omega0.mp (Ordinal.mod_lt α Ordinal.omega0_ne_zero)).choose_spec

/-- The fundamental decomposition `α = limitPart α + finitePart α`. -/
theorem decomposition (α : Ordinal.{0}) : limitPart α + ↑(finitePart α) = α := by
  rw [limitPart, ← finitePart_spec]
  exact Ordinal.div_add_mod α Ordinal.omega0

/-- `limitPart` is monotone. -/
theorem limitPart_mono {γ δ : Ordinal.{0}} (h : γ ≤ δ) : limitPart γ ≤ limitPart δ :=
  mul_le_mul_right (Ordinal.div_le_left h _) _

/-- `limitPart δ ≤ δ`. -/
theorem limitPart_le (δ : Ordinal.{0}) : limitPart δ ≤ δ :=
  Ordinal.mul_div_le δ Ordinal.omega0

/-- A limit ordinal `α ≤ δ` lies below the limit part of `δ`: `α = ω * k` for some `k`, and
`ω * k ≤ δ` forces `k ≤ δ / ω`. -/
theorem succLimit_le_limitPart {α δ : Ordinal.{0}}
    (hα : Order.IsSuccLimit α) (h : α ≤ δ) :
    α ≤ limitPart δ := by
  unfold limitPart
  obtain ⟨k, rfl⟩ : Ordinal.omega0 ∣ α :=
    Ordinal.isSuccPrelimit_iff_omega0_dvd.mp hα.isSuccPrelimit
  exact mul_le_mul_right ((Ordinal.mul_le_iff_le_div Ordinal.omega0_ne_zero).mp h) Ordinal.omega0

/-- The finite part of `limitPart ξ + i` is `i`: `(ω * q + i) % ω = i % ω = i`. -/
theorem finitePart_limitPart_add_nat (ξ : Ordinal.{0}) (i : ℕ) :
    finitePart (limitPart ξ + i) = i := by
  have h := finitePart_spec (limitPart ξ + i)
  rw [limitPart, Ordinal.mul_add_mod_self, Ordinal.mod_eq_of_lt (Ordinal.natCast_lt_omega0 i)] at h
  exact_mod_cast h.symm

/-- The limit part of `limitPart ξ + i` is `limitPart ξ`: `(ω * q + i) / ω = q + i / ω = q`. -/
theorem limitPart_limitPart_add_nat (ξ : Ordinal.{0}) (i : ℕ) :
    limitPart (limitPart ξ + i) = limitPart ξ := by
  have h := decomposition (limitPart ξ + i)
  rw [finitePart_limitPart_add_nat] at h
  exact (Ordinal.add_right_cancel i).mp h

/-! ### Replacement of the finite part and visibility replacement -/

/-- Replace the finite part of `α` by `m` (Knight, Def. 2.2.2). -/
noncomputable def ordinalReplace (α : Ordinal.{0}) (m : ℕ) : Ordinal.{0} :=
  limitPart α + m

/-- Visibility replacement (Knight, Def. 2.2.3): if the finite part of `α` is below the
visibility threshold `K`, replace it by `m`; otherwise leave `α` unchanged. -/
noncomputable def visibilityReplace (α : Ordinal.{0}) (K m : ℕ) : Ordinal.{0} :=
  if finitePart α < K then ordinalReplace α m else α

/-- Visibility replacement on labels (Knight, Def. 2.2.1 together with Def. 2.2.3): the
bottom and top labels are fixed, and an ordinal label is replaced by `visibilityReplace`. -/
noncomputable def extVisibilityReplace (γ : ExtOrd) (K m : ℕ) : ExtOrd :=
  match γ with
  | ⊥ => ⊥
  | some ⊤ => ⊤
  | some (some α) => ExtOrd.ofOrd (visibilityReplace α K m)

@[simp] theorem extVisibilityReplace_bot (K m : ℕ) :
    extVisibilityReplace ⊥ K m = ⊥ := rfl

@[simp] theorem extVisibilityReplace_top (K m : ℕ) :
    extVisibilityReplace ⊤ K m = ⊤ := rfl

@[simp] theorem extVisibilityReplace_ofOrd (α : Ordinal.{0}) (K m : ℕ) :
    extVisibilityReplace (ofOrd α) K m = ofOrd (visibilityReplace α K m) := rfl

/-- `α` is a `K`-times successor: its finite part is exactly `K`.  (Ported for the record —
Knight-VC's original skeleton of Lemma 2.2.4 was stated with this predicate, which is the
wrong characterisation; see `extVisibilityReplace_self_iff`.  Currently unused.) -/
def IsKTimesSucc (α : Ordinal.{0}) (K : ℕ) : Prop := finitePart α = K

/-- `visibilityReplace α K K = α` iff `K ≤ finitePart α`, i.e. iff the visibility threshold
does not trigger.  (If it triggers, the finite part becomes `K ≠ finitePart α`, and ordinal
addition cancels on the left.) -/
theorem visibilityReplace_self_iff (α : Ordinal.{0}) (K : ℕ) :
    visibilityReplace α K K = α ↔ K ≤ finitePart α := by
  unfold visibilityReplace
  split_ifs with hlt
  · refine ⟨fun h => ?_, fun hge => absurd hlt (not_lt.mpr hge)⟩
    exfalso
    have key : limitPart α + ↑K = limitPart α + ↑(finitePart α) :=
      h.trans (decomposition α).symm
    have h2 : K = finitePart α := by exact_mod_cast add_left_cancel key
    omega
  · exact ⟨fun _ => not_lt.mp hlt, fun _ => rfl⟩

/-- Self-visibility (Knight, Lemma 2.2.4): a label `γ` satisfies `γ = γ ⊔⁺_K K` iff it is the
bottom label, the top label, or an ordinal whose finite part is at least `K`.

Knight-VC's original skeleton stated the ordinal case as `finitePart α = K`
(`IsKTimesSucc`); the correct characterisation is `K ≤ finitePart α`: for `K ≤ finitePart α`
the replacement is a no-op, and for `finitePart α < K` it changes the finite part to `K`,
which never gives back `α` (left cancellation of ordinal addition).  Knight-VC's name was
`lemma_2_2_4`. -/
theorem extVisibilityReplace_self_iff (γ : ExtOrd) (K : ℕ) :
    extVisibilityReplace γ K K = γ ↔
      (γ = (⊥ : ExtOrd) ∨ γ = (⊤ : ExtOrd) ∨
        ∃ α : Ordinal.{0}, γ = ofOrd α ∧ K ≤ finitePart α) := by
  rcases ExtOrd.cases γ with rfl | rfl | ⟨α, rfl⟩
  · simp
  · simp
  · simp [visibilityReplace_self_iff]

/-- Self-visibility at threshold `k` implies self-visibility at every `k' ≤ k`. -/
theorem extVisReplace_self_of_le {v : ExtOrd} {k k' : ℕ}
    (h : extVisibilityReplace v k k = v) (hle : k' ≤ k) :
    extVisibilityReplace v k' k' = v := by
  rw [extVisibilityReplace_self_iff] at h ⊢
  rcases h with rfl | rfl | ⟨α, rfl, hfp⟩
  · exact Or.inl rfl
  · exact Or.inr (Or.inl rfl)
  · exact Or.inr (Or.inr ⟨α, rfl, hle.trans hfp⟩)

/-- For a limit ordinal `α`, visibility replacement of an ordinal `≥ α` stays `≥ α`:
`limitPart δ ≥ α`, so `ordinalReplace δ i = limitPart δ + i ≥ α`. -/
theorem visReplace_ge_of_ge_limit {α : Ordinal.{0}}
    (hα : Order.IsSuccLimit α)
    {δ : Ordinal.{0}} (hδ : α ≤ δ) (k i : ℕ) :
    α ≤ visibilityReplace δ k i := by
  unfold visibilityReplace
  split_ifs with hfp
  · exact le_trans (succLimit_le_limitPart hα hδ) le_self_add
  · exact hδ

/-- For a limit ordinal `α`, visibility replacement of an ordinal `< α` stays `< α`
(`β < α → β + 1 < α`, iterated finitely often). -/
theorem visReplace_lt_of_lt_limit {α : Ordinal.{0}}
    (hα : Order.IsSuccLimit α)
    {δ : Ordinal.{0}} (hδ : δ < α) (k i : ℕ) :
    visibilityReplace δ k i < α := by
  unfold visibilityReplace
  split_ifs with hfp
  · unfold ordinalReplace
    have hlp_lt : limitPart δ < α := lt_of_le_of_lt (limitPart_le δ) hδ
    induction i with
    | zero => simpa using hlp_lt
    | succ n ih =>
      rw [Nat.cast_succ, ← add_assoc]
      exact hα.succ_lt ih
  · exact hδ

/-- For a limit ordinal `α`, visibility replacement on labels preserves `ofOrd α ≤ ·`
(`visReplace_ge_of_ge_limit` on ordinal labels; `⊤` is fixed). -/
theorem extVisReplace_ge_of_ge_limit {α : Ordinal.{0}} (hα : Order.IsSuccLimit α)
    {x : ExtOrd} (hx : ofOrd α ≤ x) (k i : ℕ) :
    ofOrd α ≤ extVisibilityReplace x k i := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨δ, rfl⟩
  · exact absurd hx (not_ofOrd_le_bot α)
  · exact le_top
  · rw [extVisibilityReplace_ofOrd, ofOrd_le_ofOrd]
    exact visReplace_ge_of_ge_limit hα (ofOrd_le_ofOrd.mp hx) k i

/-- For a limit ordinal `α`, visibility replacement on labels preserves `· < ofOrd α`
(`visReplace_lt_of_lt_limit` on ordinal labels; `⊥` is fixed). -/
theorem extVisReplace_lt_of_lt_limit {α : Ordinal.{0}} (hα : Order.IsSuccLimit α)
    {x : ExtOrd} (hx : x < ofOrd α) (k i : ℕ) :
    extVisibilityReplace x k i < ofOrd α := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨δ, rfl⟩
  · exact bot_lt_ofOrd α
  · exact absurd hx (not_lt.mpr le_top)
  · rw [extVisibilityReplace_ofOrd, ofOrd_lt_ofOrd]
    exact visReplace_lt_of_lt_limit hα (ofOrd_lt_ofOrd.mp hx) k i

/-- Visibility replacement stays `≤ δ` when `γ ≤ δ`, `δ` is self-visible at `k`, and the
replacement value is `≤ k`. -/
theorem visReplace_le_of_le_selfVis {γ δ : Ordinal.{0}} {k i : ℕ}
    (hγδ : γ ≤ δ) (hδ_sv : k ≤ finitePart δ) (hi : i ≤ k) :
    visibilityReplace γ k i ≤ δ := by
  unfold visibilityReplace
  split_ifs with h
  · unfold ordinalReplace
    have hi' : (i : Ordinal) ≤ (k : Ordinal) := by exact_mod_cast hi
    have hk' : (k : Ordinal) ≤ (finitePart δ : Ordinal) := by exact_mod_cast hδ_sv
    calc limitPart γ + (i : Ordinal)
        ≤ limitPart δ + (k : Ordinal) := add_le_add (limitPart_mono hγδ) hi'
      _ ≤ limitPart δ + (finitePart δ : Ordinal) := add_le_add_right hk' (limitPart δ)
      _ = δ := decomposition δ
  · exact hγδ

/-- `extVisibilityReplace` stays `≤ ofOrd δ` when `x ≤ ofOrd γ`, `γ ≤ δ`, `δ` is self-visible
at `k`, and the replacement value is `≤ k`. -/
theorem extVisReplace_le_of_le {γ δ : Ordinal.{0}} {k i : ℕ} {x : ExtOrd}
    (hx : x ≤ ofOrd γ) (hγδ : γ ≤ δ) (hδ_sv : k ≤ finitePart δ) (hi : i ≤ k) :
    extVisibilityReplace x k i ≤ ofOrd δ := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨β, rfl⟩
  · exact bot_le
  · exact absurd hx (not_top_le_ofOrd γ)
  · rw [extVisibilityReplace_ofOrd, ofOrd_le_ofOrd]
    exact visReplace_le_of_le_selfVis ((ofOrd_le_ofOrd.mp hx).trans hγδ) hδ_sv hi

/-! ### Vertical truncation of labels -/

/-- Vertical truncation of a label at stage `α` (the pointwise content of Knight's reduction
map, Def. 3.1.2, on a single cell): ordinal labels `≥ α` become the top label `⊤`; ordinal
labels `< α`, and `⊥`, `⊤`, are kept.  This is the **strict** truncation (decision #84): the
boundary label `ofOrd α` is sent to `⊤`, so the labels of a stage-`α` type are `< ofOrd α` or
`⊤` (`truncExt_bound`), and truncation commutes with visibility replacement at every limit
stage without a boundary side condition (`truncExt_evr_comm`); Knight-VC's non-strict variant
(`β ≤ α` kept) fails there. -/
noncomputable def truncExt (α : Ordinal.{0}) (γ : ExtOrd) : ExtOrd :=
  match γ with
  | ⊥ => ⊥
  | some ⊤ => ⊤
  | some (some β) => if β < α then ExtOrd.ofOrd β else ⊤

@[simp] theorem truncExt_bot (α : Ordinal.{0}) : truncExt α ⊥ = ⊥ := rfl

@[simp] theorem truncExt_top (α : Ordinal.{0}) : truncExt α ⊤ = ⊤ := rfl

theorem truncExt_ofOrd (α β : Ordinal.{0}) :
    truncExt α (ofOrd β) = if β < α then ofOrd β else ⊤ := rfl

@[simp] theorem truncExt_ofOrd_of_lt {α β : Ordinal.{0}} (h : β < α) :
    truncExt α (ofOrd β) = ofOrd β := by
  rw [truncExt_ofOrd, ite_eq_left h]

@[simp] theorem truncExt_ofOrd_of_le {α β : Ordinal.{0}} (h : α ≤ β) :
    truncExt α (ofOrd β) = ⊤ := by
  rw [truncExt_ofOrd, ite_eq_right (not_lt_of_ge h)]

/-- A truncated label is `< ofOrd α` or the top label (the label bound of a stage-`α` type;
note `⊥ < ofOrd α`). -/
theorem truncExt_bound (α : Ordinal.{0}) (γ : ExtOrd) :
    truncExt α γ < ofOrd α ∨ truncExt α γ = (⊤ : ExtOrd) := by
  rcases ExtOrd.cases γ with rfl | rfl | ⟨β, rfl⟩
  · exact Or.inl (bot_lt_ofOrd α)
  · exact Or.inr rfl
  · rcases lt_or_ge β α with h | h
    · exact Or.inl (by simp [h])
    · exact Or.inr (truncExt_ofOrd_of_le h)

/-- `truncExt α` is the identity on labels `< ofOrd α`. -/
theorem truncExt_id_of_lt {α : Ordinal.{0}} {x : ExtOrd} (hx : x < ofOrd α) :
    truncExt α x = x := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨β, rfl⟩
  · rfl
  · exact absurd hx (not_lt.mpr le_top)
  · exact truncExt_ofOrd_of_lt (ofOrd_lt_ofOrd.mp hx)

/-- `truncExt α` is the identity on labels already bounded at stage `α`
(`x < ofOrd α ∨ x = ⊤`, the label bound of a stage-`α` type); together with
`truncExt_bound` this is the reflexivity law of vertical reduction. -/
theorem truncExt_id_of_bound {α : Ordinal.{0}} {x : ExtOrd}
    (h : x < ofOrd α ∨ x = ⊤) : truncExt α x = x := by
  rcases h with hlt | rfl
  · exact truncExt_id_of_lt hlt
  · rfl

/-- Labels `≥ ofOrd α` (the boundary label included) truncate to the top label. -/
theorem truncExt_eq_top_of_ge {α : Ordinal.{0}} {x : ExtOrd} (hx : ofOrd α ≤ x) :
    truncExt α x = ⊤ := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨β, rfl⟩
  · exact absurd hx (not_ofOrd_le_bot α)
  · rfl
  · exact truncExt_ofOrd_of_le (ofOrd_le_ofOrd.mp hx)

/-- A label truncates to the top label iff it is `≥ ofOrd α`. -/
theorem truncExt_eq_top_iff {α : Ordinal.{0}} {x : ExtOrd} :
    truncExt α x = ⊤ ↔ ofOrd α ≤ x := by
  refine ⟨fun h => ?_, truncExt_eq_top_of_ge⟩
  rcases ExtOrd.cases x with rfl | rfl | ⟨β, rfl⟩
  · exact absurd h bot_ne_top
  · exact le_top
  · rcases lt_or_ge β α with hβα | hβα
    · rw [truncExt_ofOrd_of_lt hβα] at h
      exact absurd h (ofOrd_ne_top β)
    · exact ofOrd_le_ofOrd.mpr hβα

/-- `truncExt α` is inflationary: `x ≤ truncExt α x`. -/
theorem truncExt_le_self (α : Ordinal.{0}) (x : ExtOrd) : x ≤ truncExt α x := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨β, rfl⟩
  · exact bot_le
  · exact le_rfl
  · rcases lt_or_ge β α with hβ | hβ
    · rw [truncExt_ofOrd_of_lt hβ]
    · rw [truncExt_ofOrd_of_le hβ]; exact le_top

/-- `truncExt α` is monotone. -/
theorem truncExt_mono (α : Ordinal.{0}) : Monotone (truncExt α) := by
  intro x y hxy
  rcases ExtOrd.cases x with rfl | rfl | ⟨β, rfl⟩
  · exact bot_le
  · rw [top_le_iff.mp hxy]
  · rcases lt_or_ge β α with hβ | hβ
    · rw [truncExt_ofOrd_of_lt hβ]
      exact hxy.trans (truncExt_le_self α y)
    · rw [truncExt_ofOrd_of_le hβ,
        truncExt_eq_top_of_ge ((ofOrd_le_ofOrd.mpr hβ).trans hxy)]

/-- Self-visibility is preserved by truncation: an ordinal label `< α` is unchanged, and one
`≥ α` becomes `⊤`, which is self-visible. -/
theorem truncExt_preserves_selfVis (α : Ordinal.{0}) (γ : ExtOrd) (K : ℕ)
    (h : extVisibilityReplace γ K K = γ) :
    extVisibilityReplace (truncExt α γ) K K = truncExt α γ := by
  rcases ExtOrd.cases γ with rfl | rfl | ⟨β, rfl⟩
  · rfl
  · rfl
  · rcases lt_or_ge β α with hβ | hβ
    · rwa [truncExt_ofOrd_of_lt hβ]
    · rw [truncExt_ofOrd_of_le hβ, extVisibilityReplace_top]

/-- `truncExt α` distributes over `min`. -/
theorem truncExt_min (α : Ordinal.{0}) (x y : ExtOrd) :
    truncExt α (min x y) = min (truncExt α x) (truncExt α y) := by
  rcases le_total x y with hle | hle
  · rw [min_eq_left hle, min_eq_left (truncExt_mono α hle)]
  · rw [min_eq_right hle, min_eq_right (truncExt_mono α hle)]

/-- Truncations compose: for `γ ≤ α`, truncating at `γ` after truncating at `α` is truncating
at `γ` (the transitivity law of vertical reduction). -/
theorem truncExt_compose {γ α : Ordinal.{0}} (hle : γ ≤ α) (x : ExtOrd) :
    truncExt γ (truncExt α x) = truncExt γ x := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨β, rfl⟩
  · rfl
  · rfl
  · rcases lt_or_ge β α with hβα | hβα
    · rw [truncExt_ofOrd_of_lt hβα]
    · rw [truncExt_ofOrd_of_le hβα, truncExt_top, truncExt_ofOrd_of_le (hle.trans hβα)]

/-- Truncation is idempotent. -/
theorem truncExt_truncExt (α : Ordinal.{0}) (x : ExtOrd) :
    truncExt α (truncExt α x) = truncExt α x :=
  truncExt_compose le_rfl x

/-- For an inflationary monotone `σ`, `truncExt α ∘ σ ∘ truncExt α = truncExt α ∘ σ`. -/
theorem truncExt_comp_infl {α : Ordinal.{0}} {σ : ExtOrd → ExtOrd}
    (hσ_mono : Monotone σ) (hσ_infl : ∀ x, x ≤ σ x) (x : ExtOrd) :
    truncExt α (σ (truncExt α x)) = truncExt α (σ x) := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨β, rfl⟩
  · rfl
  · rfl
  · rcases lt_or_ge β α with hβα | hβα
    · rw [truncExt_ofOrd_of_lt hβα]
    · rw [truncExt_ofOrd_of_le hβα]
      have h1 : ofOrd α ≤ σ (ofOrd β) := (ofOrd_le_ofOrd.mpr hβα).trans (hσ_infl _)
      rw [truncExt_eq_top_of_ge (h1.trans (hσ_mono le_top)), truncExt_eq_top_of_ge h1]

/-- Truncation preserves and reflects the bottom label. -/
theorem truncExt_eq_bot_iff {α : Ordinal.{0}} {x : ExtOrd} :
    truncExt α x = ⊥ ↔ x = ⊥ := by
  refine ⟨fun h => ?_, fun h => by rw [h, truncExt_bot]⟩
  rcases ExtOrd.cases x with rfl | rfl | ⟨β, rfl⟩
  · rfl
  · exact absurd h top_ne_bot
  · rcases lt_or_ge β α with hβα | hβα
    · rw [truncExt_ofOrd_of_lt hβα] at h
      exact absurd h (ofOrd_ne_bot β)
    · rw [truncExt_ofOrd_of_le hβα] at h
      exact absurd h top_ne_bot

/-- Truncation commutes with visibility replacement at every limit stage `α`, for every label
and every threshold and replacement value (Knight, Def. 2.3.9(5) for the reduction map):
`truncExt α (evr x k i) = evr (truncExt α x) k i`.  For an ordinal label `δ < α` the
replacement stays `< α` (`visReplace_lt_of_lt_limit`) and both sides are the replacement; for
`δ ≥ α` it stays `≥ α` (`visReplace_ge_of_ge_limit`) and both sides are `⊤`.  (With
Knight-VC's non-strict truncation `T`, keeping `ofOrd α`, this fails at the boundary label,
e.g. `α = ω`, `k = i = 1`: `T ω (evr (ofOrd ω) 1 1) = ⊤` but
`evr (T ω (ofOrd ω)) 1 1 = ofOrd (ω + 1)`; that was the reason for decision #84.) -/
theorem truncExt_evr_comm {α : Ordinal.{0}} (hα : Order.IsSuccLimit α)
    (x : ExtOrd) (k i : ℕ) :
    truncExt α (extVisibilityReplace x k i) =
    extVisibilityReplace (truncExt α x) k i := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨δ, rfl⟩
  · rfl
  · rfl
  · rcases lt_or_ge δ α with hδ | hδ
    · rw [truncExt_ofOrd_of_lt hδ, extVisibilityReplace_ofOrd,
        truncExt_ofOrd_of_lt (visReplace_lt_of_lt_limit hα hδ k i)]
    · rw [truncExt_ofOrd_of_le hδ, extVisibilityReplace_ofOrd,
        truncExt_ofOrd_of_le (visReplace_ge_of_ge_limit hα hδ k i), extVisibilityReplace_top]

/-! ### Non-successor stages and canonical block levels -/

/-- A non-successor ordinal: zero or a limit.  Knight's Def. 3.2.1(4)(b) quantifies over
"non-successor `γ` with `0 ≤ γ < α`", which includes `γ = 0`, excluded by Mathlib's
`Order.IsSuccLimit` (`Ordinal.not_isSuccLimit_zero`). -/
def IsNonSuccessor (γ : Ordinal.{0}) : Prop := γ = 0 ∨ Order.IsSuccLimit γ

/-- For ordinals, "non-successor" is exactly Mathlib's `Order.IsSuccPrelimit`. -/
theorem isNonSuccessor_iff_isSuccPrelimit {γ : Ordinal.{0}} :
    IsNonSuccessor γ ↔ Order.IsSuccPrelimit γ := by
  unfold IsNonSuccessor
  rw [Ordinal.isSuccLimit_iff]
  constructor
  · rintro (rfl | ⟨-, h⟩)
    · exact Order.isSuccPrelimit_bot
    · exact h
  · intro h
    by_cases h0 : γ = 0
    · exact Or.inl h0
    · exact Or.inr ⟨h0, h⟩

/-- The canonical block levels `ω + ω * ξ` (the ω-blocks of `docs/TERMINOLOGY.md`): block `ξ`
is the step from `blockLevel ξ` to `blockLevel (ξ + 1) = blockLevel ξ + ω`. -/
noncomputable def blockLevel (ξ : Ordinal.{0}) : Ordinal.{0} :=
  Ordinal.omega0 + Ordinal.omega0 * ξ

theorem blockLevel_succ (ξ : Ordinal.{0}) :
    blockLevel (Order.succ ξ) = blockLevel ξ + Ordinal.omega0 := by
  unfold blockLevel
  rw [Ordinal.mul_succ, add_assoc]

theorem blockLevel_strictMono : StrictMono blockLevel := by
  intro ξ η h
  unfold blockLevel
  exact add_lt_add_right ((Ordinal.isNormal_mul_right Ordinal.omega0_pos).strictMono h) _

theorem blockLevel_lt_blockLevel {ξ η : Ordinal.{0}} (h : ξ < η) :
    blockLevel ξ < blockLevel η :=
  blockLevel_strictMono h

@[simp] theorem blockLevel_zero : blockLevel 0 = Ordinal.omega0 := by
  simp [blockLevel]

/-- Every canonical block level is a limit ordinal. -/
theorem isSuccLimit_blockLevel (ξ : Ordinal.{0}) : Order.IsSuccLimit (blockLevel ξ) := by
  unfold blockLevel
  rw [Ordinal.isSuccLimit_iff, Ordinal.isSuccPrelimit_iff_omega0_dvd]
  exact ⟨(Ordinal.omega0_pos.trans_le le_self_add).ne',
    (Ordinal.dvd_add_iff dvd_rfl).mpr (dvd_mul_right _ _)⟩

end Value

end VaughtConjecture.Knight

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.CapObservation
section _Consolidated_003

/-! # Finite-cut observations

Capping at an ordinal and strict truncation record exactly the same information:
the literal value below the cutoff, and one common value at or above it. Their
kernels coincide (`min_eq_min_iff_truncExt_eq`). Observing a lower cutoff commutes
with higher truncation, so capped agreement is both preserved and reflected by
stage reduction.

These are scalar order identities, including cutoff zero. No visibility, limit
stage or lawfulness premise is used. In particular, this file does **not** assert
that a section capped at an arbitrary cutoff remains lawful.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.Value
open ExtOrd

/-- Truncation does not change an observation at or below its cutoff. -/
theorem min_truncExt_of_le {α : Ordinal.{0}} {γ : ExtOrd}
    (hγ : γ ≤ ofOrd α) (x : ExtOrd) :
    min (truncExt α x) γ = min x γ := by
  rcases lt_or_ge x (ofOrd α) with hx | hx
  · rw [truncExt_id_of_lt hx]
  · rw [truncExt_eq_top_of_ge hx, min_eq_right le_top, min_eq_right (hγ.trans hx)]

/-- Capping and strict truncation have the same equality kernel. -/
theorem min_eq_min_iff_truncExt_eq {α : Ordinal.{0}} {x y : ExtOrd} :
    min x (ofOrd α) = min y (ofOrd α) ↔ truncExt α x = truncExt α y := by
  constructor
  · intro h
    have h' := congrArg (truncExt α) h
    simpa only [truncExt_min, truncExt_ofOrd_of_le le_rfl, min_eq_left le_top] using h'
  · intro h
    simpa only [min_truncExt_of_le le_rfl] using congrArg (fun z => min z (ofOrd α)) h

/-- A higher stage truncation preserves and reflects every lower cap equality. -/
theorem min_truncExt_eq_iff {α : Ordinal.{0}} {γ x y : ExtOrd}
    (hγ : γ ≤ ofOrd α) :
    min (truncExt α x) γ = min (truncExt α y) γ ↔ min x γ = min y γ := by
  rw [min_truncExt_of_le hγ, min_truncExt_of_le hγ]

/-- An observation descends to every lower ordinal cutoff. -/
theorem truncExt_eq_of_le {α β : Ordinal.{0}} {x y : ExtOrd}
    (hαβ : α ≤ β) (h : truncExt β x = truncExt β y) :
    truncExt α x = truncExt α y := by
  simpa only [truncExt_compose hαβ] using congrArg (truncExt α) h

end VaughtConjecture.Knight.Value

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.Cell
section _Consolidated_004

/-! # Knight's cell schemes: cells, scopes, grades

Ported from Knight-VC `KnightVC/Semantics.lean` @ f7c7847d (`Sem.GradedLe`, `Sem.Domain`,
`Sem.Domain.arity`, `Sem.Domain.restrict`) and `KnightVC/TypeSpaceCountable.lean`
(`countable_Iic_ordinal`, `countable_boundedExtOrd`, `countable_SemDomain`,
`finite_domRestrict`), with Knight-VC's `Domain` renamed `CellScheme`, `arity` renamed
`grade`, and `restrict` renamed `below` (see `docs/TERMINOLOGY.md`: *domain* is reserved for
the carrier of a model, *arity* for tuples and characteristic arity).

A **cell scheme** on a finite set `A` (Knight's "domain" `D` of a type, Defs. 2.4.*/2.5.*) is
a support plan `P` on `A` together with a finite family of **cells**, each cell carrying a
**scope** (a visible face `B ∈ P`, the finite subset the cell sees) and a **grade**
`0 < j ≤ |B|` (Knight's "arity" of the cell), i.e. a point of the graded plan `P̂`
(`Plan.gradedPlan`).  The cells are indexed canonically by `Fin card`, so that two schemes with
the same plan, size and cell data are definitionally equal; `Cell D` is that index type.

* `GradedLe X Y` is the product preorder on graded indices, `X.1 ⊆ Y.1 ∧ X.2 ≤ Y.2`
  (cf. Def. 2.5.1);
* `D.below BJ` is the **lower set** of cells whose graded index lies below `BJ` (Knight-VC's
  `restrict`; this is not a face restriction of the scheme — that lives in the type space,
  see `docs/DESIGN.md` §4).  It is finite, and the **semantic row** of a cell `Sig` is a
  labelling of `D.below (D.cell Sig)` (`Knight.Semantics`).

Countability (the inputs to `Countable (S α n)` for countable `α`, Knight-VC
`countable_S`, assembled in `Knight.Type`): the cell schemes over `Fin n` form a
countable type (`CellScheme.countable_fin`), and the labels bounded at a countable stage `α`,
`{x : ExtOrd // x ≤ ofOrd α ∨ x = ⊤}`, form a countable set (`ExtOrd.countable_bounded`, via
`Ordinal.countable_Iic_of_card_le_aleph0`), as do the strictly bounded labels
`{x : ExtOrd // x < ofOrd α ∨ x = ⊤}` of the stage types (`ExtOrd.countable_bounded_lt`).

**Face restriction** (the scheme part of Knight-VC's `typeMap`, which inlines it; Knight,
Def. 3.1.5): for a scheme `D` on `Fin n` and an injection `f : Fin m ↪ Fin n` whose range is a
visible face (`hr`), `D.restrictFace f hr` is the scheme on `Fin m` whose plan is the pullback
plan `{C ⊆ Fin m | f[C] ∈ D.plan}` (`Plan.pullbackPlan`) and whose cells are the cells of `D`
**visible through `f`** (scope inside the range of `f`, `D.visibleCells f`), each with its scope
pulled back along `f` and its grade kept (`D.pullCell f`), enumerated in increasing order
(`Finset.orderEmbOfFin`, so that the restriction is canonical).  The enumeration is the cell map
`CellScheme.restrictFace.toCell : Cell (D.restrictFace f hr) ↪o Cell D`; the graded preorder is
reflected (`gradedLe_restrictFace_iff`), so rows transport (`Knight.Semantics`).  The laws of
restriction (`Knight.Type`: `typeMap_refl`, `typeMap_trans`) all reduce to one fact,
`restrictFace.toCell_cast_eq_of_emb`: any strictly monotone enumeration of exactly the visible
cells is `toCell` up to `Fin.cast`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open VaughtConjecture.AmalgamationPlan
open scoped Cardinal

variable {ι : Type*}

/-- The product preorder on graded indices `(B, j)` (cf. Knight, Def. 2.5.1): `X ≤ Y` iff the
scope of `X` is contained in that of `Y` and the grade of `X` is at most that of `Y`. -/
def GradedLe (X Y : Finset ι × ℕ) : Prop :=
  X.1 ⊆ Y.1 ∧ X.2 ≤ Y.2

theorem GradedLe.refl (X : Finset ι × ℕ) : GradedLe X X :=
  ⟨Finset.Subset.refl _, le_rfl⟩

theorem GradedLe.trans {X Y Z : Finset ι × ℕ} (hXY : GradedLe X Y) (hYZ : GradedLe Y Z) :
    GradedLe X Z :=
  ⟨hXY.1.trans hYZ.1, hXY.2.trans hYZ.2⟩

variable [DecidableEq ι]

/-- A **cell scheme** on the finite set `A` (Knight's "domain" of a type, Defs. 2.4.*/2.5.*):
a support plan `plan` on `A` and `card` cells, the `d`-th cell having graded index
`cell d = (scope, grade)` in the graded plan `P̂`.  The cells are indexed by `Fin card`, so
schemes with the same `plan`, `card` and `cell` are definitionally equal. -/
structure CellScheme (A : Finset ι) where
  /-- The support plan of the scheme. -/
  plan : Finset (Finset ι)
  /-- `plan` is a support plan on `A`. -/
  isPlan : Plan.IsPlan A plan
  /-- The number of cells. -/
  card : ℕ
  /-- The graded index (scope, grade) of each cell. -/
  cell : Fin card → (Finset ι × ℕ)
  /-- Every cell's graded index lies in the graded plan `P̂`. -/
  cell_mem : ∀ d : Fin card, cell d ∈ Plan.gradedPlan plan

/-- The cells of a scheme `D`: the canonical index type `Fin D.card`. -/
abbrev Cell {A : Finset ι} (D : CellScheme A) : Type := Fin D.card

namespace CellScheme

variable {A : Finset ι} (D : CellScheme A)

/-- The **scope** of a cell: the visible face it sees. -/
def scope (d : Cell D) : Finset ι := (D.cell d).1

/-- The **grade** of a cell (Knight's "arity" of the cell): its graded index `j`. -/
def grade (d : Cell D) : ℕ := (D.cell d).2

@[simp] theorem cell_eq (d : Cell D) : D.cell d = (D.scope d, D.grade d) := rfl

/-- The scope of a cell is a visible face of the plan. -/
theorem scope_mem_plan (d : Cell D) : D.scope d ∈ D.plan :=
  (Plan.mem_gradedPlan.mp (D.cell_mem d)).1

/-- The grade of a cell is positive. -/
theorem grade_pos (d : Cell D) : 0 < D.grade d :=
  (Plan.mem_gradedPlan.mp (D.cell_mem d)).2.1

/-- The grade of a cell is at most the size of its scope. -/
theorem grade_le_card_scope (d : Cell D) : D.grade d ≤ (D.scope d).card :=
  (Plan.mem_gradedPlan.mp (D.cell_mem d)).2.2

/-- The lower set of cells whose graded index lies below `BJ` (Knight-VC's `restrict`;
Def. 2.5.2 style).  This is a lower set in the graded preorder `GradedLe`, not a face
restriction of the scheme.  The semantic row of a cell `Sig` lives on `D.below (D.cell Sig)`. -/
def below (BJ : Finset ι × ℕ) : Type :=
  { d : Cell D // GradedLe (D.cell d) BJ }

/-- `D.below BJ` is finite: a subtype of the finite index type `Cell D`.  (Stated explicitly
because `below` is not reducible.) -/
instance finite_below (BJ : Finset ι × ℕ) : Finite (D.below BJ) := by
  unfold below
  exact Subtype.finite

/-- The cell schemes over `Fin n` form a countable type: all data fields are `Finset`/`ℕ`
data (`isPlan` and `cell_mem` are proofs), so the scheme injects into
`Finset (Finset (Fin n)) × Σ c, (Fin c → Finset (Fin n) × ℕ)`. -/
instance countable_fin (n : ℕ) :
    Countable (CellScheme (ι := Fin n) (Finset.univ : Finset (Fin n))) := by
  let f : CellScheme (ι := Fin n) (Finset.univ : Finset (Fin n)) →
      Finset (Finset (Fin n)) × (Σ c : ℕ, Fin c → (Finset (Fin n) × ℕ)) :=
    fun d => (d.plan, ⟨d.card, d.cell⟩)
  have hinj : Function.Injective f := by
    rintro ⟨p1, ip1, c1, cl1, cm1⟩ ⟨p2, ip2, c2, cl2, cm2⟩ h
    simp only [f, Prod.mk.injEq, Sigma.mk.injEq] at h
    obtain ⟨hp, hc, hcl⟩ := h
    subst hp; subst hc
    simp only [heq_eq_eq] at hcl
    subst hcl
    rfl
  exact hinj.countable

end CellScheme

/-! ### Countability of bounded labels -/

/-- Ordinals `≤ α` form a countable set when `α.card ≤ ℵ₀`: `Set.Iic α ⊆ Set.Iio (α + 1)` and
`#(Set.Iio (α + 1)) = lift (α + 1).card ≤ ℵ₀` (`Cardinal.mk_Iio_ordinal`). -/
theorem Ordinal.countable_Iic_of_card_le_aleph0 {α : Ordinal.{0}} (hα : α.card ≤ ℵ₀) :
    (Set.Iic α).Countable := by
  rw [← Set.countable_coe_iff, ← Cardinal.mk_le_aleph0_iff]
  have hsucc : (Order.succ α).card ≤ ℵ₀ := by
    rw [Order.succ_eq_add_one, Ordinal.card_add, Ordinal.card_one]
    exact Cardinal.add_le_aleph0.mpr ⟨hα, Cardinal.one_le_aleph0⟩
  calc #(Set.Iic α) ≤ #(Set.Iio (Order.succ α)) :=
        Cardinal.mk_le_mk_of_subset
          (fun β hβ => Set.mem_Iio.mpr (Order.lt_succ_iff.mpr (Set.mem_Iic.mp hβ)))
    _ = Cardinal.lift.{1} (Order.succ α).card := Ordinal.cardinalMk_Iio _
    _ ≤ ℵ₀ := by rw [Cardinal.lift_le_aleph0]; exact hsucc

/-- The labels non-strictly bounded at a countable stage `α` (`x ≤ ofOrd α ∨ x = ⊤`) form a
countable type: they lie in `{⊤, ⊥} ∪ ofOrd '' Set.Iic α`.  (The stage types use the strict
bound, `ExtOrd.countable_bounded_lt` below.) -/
theorem ExtOrd.countable_bounded {α : Ordinal.{0}} (hα : α.card ≤ ℵ₀) :
    Countable {x : ExtOrd // x ≤ ExtOrd.ofOrd α ∨ x = ⊤} := by
  have key : {x : ExtOrd | x ≤ ExtOrd.ofOrd α ∨ x = ⊤}
      ⊆ insert ⊤ (insert ⊥ (ExtOrd.ofOrd '' Set.Iic α)) := by
    rintro x (hle | htop)
    · rcases ExtOrd.cases x with rfl | rfl | ⟨β, rfl⟩
      · exact Set.mem_insert_of_mem _ (Set.mem_insert _ _)
      · exact Set.mem_insert _ _
      · exact Set.mem_insert_of_mem _
          (Set.mem_insert_of_mem _ ⟨β, ExtOrd.ofOrd_le_ofOrd.mp hle, rfl⟩)
    · exact Set.mem_insert_iff.mpr (Or.inl htop)
  have hc : (insert (⊤ : ExtOrd) (insert ⊥ (ExtOrd.ofOrd '' Set.Iic α))).Countable :=
    (((Ordinal.countable_Iic_of_card_le_aleph0 hα).image _).insert _).insert _
  exact (hc.mono key).to_subtype

/-- The labels **strictly** bounded at a countable stage `α` (`x < ofOrd α ∨ x = ⊤`, the label
bound of a stage-`α` type under the strict convention of #84) form a countable type: they
inject into the non-strictly bounded labels of `ExtOrd.countable_bounded`. -/
theorem ExtOrd.countable_bounded_lt {α : Ordinal.{0}} (hα : α.card ≤ ℵ₀) :
    Countable {x : ExtOrd // x < ExtOrd.ofOrd α ∨ x = ⊤} := by
  have := ExtOrd.countable_bounded hα
  exact Function.Injective.countable
    (f := fun x : {x : ExtOrd // x < ExtOrd.ofOrd α ∨ x = ⊤} =>
      (⟨x.1, x.2.imp le_of_lt id⟩ : {x : ExtOrd // x ≤ ExtOrd.ofOrd α ∨ x = ⊤}))
    fun _ _ h => Subtype.ext (Subtype.mk.inj h)

/-! ### Face restriction of a cell scheme -/

namespace CellScheme

variable {m n : ℕ} (D : CellScheme (ι := Fin n) Finset.univ) (f : Fin m ↪ Fin n)

/-- The cells of `D` **visible through** `f`: those whose scope lies in the range of `f`. -/
def visibleCells : Finset (Cell D) :=
  Finset.univ.filter (fun d => D.scope d ⊆ Finset.univ.image f)

theorem mem_visibleCells {d : Cell D} :
    d ∈ D.visibleCells f ↔ D.scope d ⊆ Finset.univ.image f := by
  simp [visibleCells]

/-- The graded index of a cell of `D` pulled back along `f`: the preimage of its scope under
`f`, with the same grade. -/
def pullCell (d : Cell D) : Finset (Fin m) × ℕ :=
  (Finset.univ.filter (fun i => f i ∈ D.scope d), D.grade d)

/-- The pulled-back graded index depends only on the graded index of the cell. -/
theorem pullCell_congr {a b : Cell D} (h : D.cell a = D.cell b) :
    D.pullCell f a = D.pullCell f b := by
  have hs : D.scope a = D.scope b := congrArg Prod.fst h
  have hg : D.grade a = D.grade b := congrArg Prod.snd h
  unfold pullCell
  rw [hs, hg]

/-- The pulled-back scope maps back onto the original scope when the latter is visible. -/
theorem image_pullCell_fst {d : Cell D} (hd : D.scope d ⊆ Finset.univ.image f) :
    (D.pullCell f d).1.image f = D.scope d := by
  ext x
  simp only [pullCell, Finset.mem_image, Finset.mem_filter, Finset.mem_univ, true_and]
  refine ⟨fun ⟨i, hi, hix⟩ => hix ▸ hi, fun hx => ?_⟩
  obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp (hd hx)
  exact ⟨i, hx, rfl⟩

theorem card_pullCell_fst {d : Cell D} (hd : D.scope d ⊆ Finset.univ.image f) :
    (D.pullCell f d).1.card = (D.scope d).card := by
  rw [← Finset.card_image_of_injective _ f.injective, image_pullCell_fst D f hd]

/-- The graded preorder is reflected by pulling back visible cells. -/
theorem gradedLe_pullCell_iff {a b : Cell D} (ha : D.scope a ⊆ Finset.univ.image f) :
    GradedLe (D.pullCell f a) (D.pullCell f b) ↔ GradedLe (D.cell a) (D.cell b) := by
  simp only [GradedLe, pullCell, cell_eq]
  refine and_congr_left' ⟨fun h x hx => ?_, fun h i hi => ?_⟩
  · obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp (ha hx)
    exact (Finset.mem_filter.mp (h (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hx⟩))).2
  · exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, h (Finset.mem_filter.mp hi).2⟩

/-- The **face restriction** of a cell scheme along `f : Fin m ↪ Fin n` whose range is a
visible face (Knight, Def. 3.1.5; the scheme part of Knight-VC `typeMap`): the pullback plan
`{C ⊆ Fin m | f[C] ∈ D.plan}`, and the cells of `D` visible through `f`, pulled back along `f`
and enumerated in increasing order. -/
noncomputable def restrictFace (hr : Finset.univ.image f ∈ D.plan) :
    CellScheme (ι := Fin m) Finset.univ where
  plan := (Finset.univ : Finset (Fin m)).powerset.filter (fun C => C.image f ∈ D.plan)
  isPlan := Plan.pullback_isPlan_fin f D.isPlan hr
  card := (D.visibleCells f).card
  cell i := D.pullCell f ((D.visibleCells f).orderEmbOfFin rfl i)
  cell_mem i := by
    have hvis := (D.mem_visibleCells f).mp ((D.visibleCells f).orderEmbOfFin_mem rfl i)
    refine Plan.mem_gradedPlan.mpr ⟨?_, D.grade_pos _, ?_⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_powerset.mpr (Finset.subset_univ _),
        by rw [image_pullCell_fst D f hvis]; exact D.scope_mem_plan _⟩
    · rw [card_pullCell_fst D f hvis]; exact D.grade_le_card_scope _

variable (hr : Finset.univ.image f ∈ D.plan)

theorem restrictFace_plan :
    (D.restrictFace f hr).plan =
      (Finset.univ : Finset (Fin m)).powerset.filter (fun C => C.image f ∈ D.plan) := rfl

/-- The plan of the restriction is the (defined) pullback plan. -/
theorem pullbackPlan_eq_restrictFace_plan :
    Plan.pullbackPlan f D.plan = some (D.restrictFace f hr).plan :=
  Plan.pullbackPlan_eq_some f hr

/-- Membership in the restricted plan: a face of `Fin m` is visible iff its image is. -/
theorem mem_restrictFace_plan {C : Finset (Fin m)} :
    C ∈ (D.restrictFace f hr).plan ↔ C.image f ∈ D.plan := by
  simp [restrictFace_plan]

theorem card_restrictFace : (D.restrictFace f hr).card = (D.visibleCells f).card := rfl

namespace restrictFace

/-- The cell map of a face restriction: the `i`-th cell of `D.restrictFace f hr` is the `i`-th
visible cell of `D` in increasing order (Knight-VC: `canonEquivFin` of the visible subtype). -/
noncomputable def toCell : Cell (D.restrictFace f hr) ↪o Cell D :=
  (D.visibleCells f).orderEmbOfFin (D.card_restrictFace f hr).symm

theorem scope_toCell_subset (i : Cell (D.restrictFace f hr)) :
    D.scope (toCell D f hr i) ⊆ Finset.univ.image f :=
  (D.mem_visibleCells f).mp ((D.visibleCells f).orderEmbOfFin_mem _ i)

theorem toCell_strictMono : StrictMono (toCell D f hr) := (toCell D f hr).strictMono

theorem toCell_injective : Function.Injective (toCell D f hr) := (toCell D f hr).injective

/-- Every visible cell of `D` is hit by the cell map. -/
theorem exists_toCell_eq {d : Cell D} (hd : D.scope d ⊆ Finset.univ.image f) :
    ∃ i, toCell D f hr i = d := by
  have hmem : d ∈ Set.range (toCell D f hr) := by
    rw [toCell, Finset.range_orderEmbOfFin]; exact (D.mem_visibleCells f).mpr hd
  exact hmem

theorem cell_eq (i : Cell (D.restrictFace f hr)) :
    (D.restrictFace f hr).cell i = D.pullCell f (toCell D f hr i) := rfl

@[simp] theorem scope_restrictFace (i : Cell (D.restrictFace f hr)) :
    (D.restrictFace f hr).scope i =
      Finset.univ.filter (fun j => f j ∈ D.scope (toCell D f hr i)) := rfl

@[simp] theorem grade_restrictFace (i : Cell (D.restrictFace f hr)) :
    (D.restrictFace f hr).grade i = D.grade (toCell D f hr i) := rfl

/-- The image under `f` of a restricted scope is the original scope. -/
theorem image_scope_restrictFace (i : Cell (D.restrictFace f hr)) :
    ((D.restrictFace f hr).scope i).image f = D.scope (toCell D f hr i) :=
  image_pullCell_fst D f (scope_toCell_subset D f hr i)

/-- The graded preorder of the restriction is the graded preorder of `D` on the visible
cells. -/
theorem gradedLe_restrictFace_iff {i j : Cell (D.restrictFace f hr)} :
    GradedLe ((D.restrictFace f hr).cell i) ((D.restrictFace f hr).cell j) ↔
      GradedLe (D.cell (toCell D f hr i)) (D.cell (toCell D f hr j)) :=
  gradedLe_pullCell_iff D f (scope_toCell_subset D f hr i)

/-- Knight-VC `gradedLe_pullback_to_orig`. -/
theorem gradedLe_of_restrictFace {i j : Cell (D.restrictFace f hr)}
    (h : GradedLe ((D.restrictFace f hr).cell i) ((D.restrictFace f hr).cell j)) :
    GradedLe (D.cell (toCell D f hr i)) (D.cell (toCell D f hr j)) :=
  (gradedLe_restrictFace_iff D f hr).mp h

/-- Transport of the lower set below a restricted cell `Sig` into the lower set below
`toCell Sig` in `D` (the index map of the semantic rows). -/
noncomputable def belowMap (Sig : Cell (D.restrictFace f hr)) :
    (D.restrictFace f hr).below ((D.restrictFace f hr).cell Sig) →
      D.below (D.cell (toCell D f hr Sig)) :=
  fun d => ⟨toCell D f hr d.1, gradedLe_of_restrictFace D f hr d.2⟩

@[simp] theorem belowMap_val (Sig : Cell (D.restrictFace f hr))
    (d : (D.restrictFace f hr).below ((D.restrictFace f hr).cell Sig)) :
    (belowMap D f hr Sig d).1 = toCell D f hr d.1 := rfl

/-! The canonical enumeration is determined by its range: any strictly monotone `e : Fin k → Cell D`
whose range is exactly the visible cells is `toCell` up to `Fin.cast`.  This is the one fact
behind the restriction laws. -/

section Emb

variable {k : ℕ} {e : Fin k → Cell D}

theorem visibleCells_eq_image_of_emb (hvis : ∀ c, D.scope (e c) ⊆ Finset.univ.image f)
    (hsurj : ∀ d, D.scope d ⊆ Finset.univ.image f → ∃ c, e c = d) :
    D.visibleCells f = Finset.univ.image e := by
  ext d
  rw [mem_visibleCells, Finset.mem_image]
  exact ⟨fun hd => (hsurj d hd).imp fun c hc => ⟨Finset.mem_univ _, hc⟩,
    fun ⟨c, _, hc⟩ => hc ▸ hvis c⟩

theorem card_restrictFace_of_emb (he : StrictMono e)
    (hvis : ∀ c, D.scope (e c) ⊆ Finset.univ.image f)
    (hsurj : ∀ d, D.scope d ⊆ Finset.univ.image f → ∃ c, e c = d) :
    (D.restrictFace f hr).card = k := by
  rw [card_restrictFace, visibleCells_eq_image_of_emb D f hvis hsurj,
    Finset.card_image_of_injective _ he.injective, Finset.card_univ, Fintype.card_fin]

theorem toCell_cast_eq_of_emb (he : StrictMono e)
    (hvis : ∀ c, D.scope (e c) ⊆ Finset.univ.image f)
    (hk : (D.restrictFace f hr).card = k) (c : Fin k) :
    toCell D f hr (Fin.cast hk.symm c) = e c := by
  have hk' : (D.visibleCells f).card = k := hk
  rw [Finset.orderEmbOfFin_unique hk' (fun c => (D.mem_visibleCells f).mpr (hvis c)) he, toCell,
    Finset.orderEmbOfFin_eq_orderEmbOfFin_iff, Fin.val_cast]

end Emb

end restrictFace

end CellScheme

end VaughtConjecture.Knight

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.AmalgamatedBoundaryPlan
section _Consolidated_005

/-! # Uniform geometry of a binary support-plan step

Every proper graded pair belongs entirely to one inherited face. The proof
uses the common restriction, not a finite enumeration of scopes or grades.
Every nontrivial support plan admits the input data used here.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.AmalgamatedBoundaryPlan

open AmalgamationPlan

variable {ι : Type*} [DecidableEq ι]

structure Step (A : Finset ι) where
  a : ι
  b : ι
  ha : a ∈ A
  hb : b ∈ A
  different : a ≠ b
  left : Finset (Finset ι)
  right : Finset (Finset ι)
  left_plan : Plan.IsPlan (A.erase a) left
  right_plan : Plan.IsPlan (A.erase b) right
  common_left : (A.erase a).erase b ∈ left
  common_right : (A.erase a).erase b ∈ right
  common : Plan.restrictPlan left ((A.erase a).erase b) =
    Plan.restrictPlan right ((A.erase a).erase b)

variable {A : Finset ι} (s : Step A)

def Step.plan : Finset (Finset ι) := s.left ∪ s.right ∪ {A}

theorem isPlan : Plan.IsPlan A s.plan :=
  Plan.IsPlan.step s.ha s.hb s.different s.left_plan s.right_plan
    ⟨s.common_left, s.common_right⟩ s.common rfl

private theorem restrict_union {A B C : Finset ι} {Q R : Finset (Finset ι)}
    (hQ : Plan.IsPlan B Q) (hR : Plan.IsPlan C R) (hne : ¬ A ⊆ B)
    (hcommon : Plan.restrictPlan Q (B ∩ C) = Plan.restrictPlan R (B ∩ C)) :
    Plan.restrictPlan (Q ∪ R ∪ {A}) B = Q := by
  ext S
  simp only [Plan.restrictPlan, Finset.mem_inter, Finset.mem_union,
    Finset.mem_singleton, Finset.mem_powerset]
  constructor
  · rintro ⟨(hS | hS) | rfl, hSB⟩
    · exact hS
    · have hc : S ∈ Plan.restrictPlan R (B ∩ C) :=
        Finset.mem_inter.mpr ⟨hS, Finset.mem_powerset.mpr
          (Finset.subset_inter hSB (hR.subset_of_mem hS))⟩
      rw [← hcommon] at hc
      exact (Finset.mem_inter.mp hc).1
    · exact False.elim (hne hSB)
  · intro hS
    exact ⟨Or.inl (Or.inl hS), hQ.subset_of_mem hS⟩

theorem erased_inter : A.erase s.a ∩ A.erase s.b = (A.erase s.a).erase s.b := by
  ext x
  simp only [Finset.mem_inter, Finset.mem_erase]
  tauto

theorem restrict_left : Plan.restrictPlan s.plan (A.erase s.a) = s.left := by
  apply restrict_union s.left_plan s.right_plan
  · intro h
    exact Finset.notMem_erase s.a A (h s.ha)
  · rw [erased_inter]
    exact s.common

theorem restrict_right : Plan.restrictPlan s.plan (A.erase s.b) = s.right := by
  have h := restrict_union s.right_plan s.left_plan (A := A) (by
    intro h
    exact Finset.notMem_erase s.b A (h s.hb))
  have hc : Plan.restrictPlan s.right (A.erase s.b ∩ A.erase s.a) =
      Plan.restrictPlan s.left (A.erase s.b ∩ A.erase s.a) := by
    rw [Finset.inter_comm, erased_inter]
    exact s.common.symm
  simpa only [Step.plan, Finset.union_comm s.right s.left] using h hc

theorem proper_index_cover {BJ : Finset ι × ℕ}
    (hBJ : BJ ∈ Plan.gradedPlan s.plan) (hB : BJ.1 ≠ A) :
    BJ ∈ Plan.gradedPlan s.left ∨ BJ ∈ Plan.gradedPlan s.right := by
  obtain ⟨hmem, hpos, hcard⟩ := Plan.mem_gradedPlan.mp hBJ
  rcases Finset.mem_union.mp hmem with hmem | hmem
  · rcases Finset.mem_union.mp hmem with hmem | hmem
    · exact Or.inl (Plan.mem_gradedPlan.mpr ⟨hmem, hpos, hcard⟩)
    · exact Or.inr (Plan.mem_gradedPlan.mpr ⟨hmem, hpos, hcard⟩)
  · exact False.elim (hB (Finset.mem_singleton.mp hmem))

/-- A proper target and every graded source below it lie in the same old face. -/
theorem proper_pair_cover {CI BJ : Finset ι × ℕ}
    (hCI : CI ∈ Plan.gradedPlan s.plan) (hBJ : BJ ∈ Plan.gradedPlan s.plan)
    (h : GradedLe CI BJ) (hB : BJ.1 ≠ A) :
    (CI ∈ Plan.gradedPlan s.left ∧ BJ ∈ Plan.gradedPlan s.left) ∨
      (CI ∈ Plan.gradedPlan s.right ∧ BJ ∈ Plan.gradedPlan s.right) := by
  have hC := Plan.mem_gradedPlan.mp hCI
  rcases proper_index_cover s hBJ hB with hl | hr
  · refine Or.inl ⟨Plan.mem_gradedPlan.mpr ⟨?_, hC.2⟩, hl⟩
    have hc : CI.1 ∈ Plan.restrictPlan s.plan (A.erase s.a) :=
      Finset.mem_inter.mpr ⟨hC.1, Finset.mem_powerset.mpr
        (h.1.trans (s.left_plan.subset_of_mem (Plan.mem_gradedPlan.mp hl).1))⟩
    rwa [restrict_left] at hc
  · refine Or.inr ⟨Plan.mem_gradedPlan.mpr ⟨?_, hC.2⟩, hr⟩
    have hc : CI.1 ∈ Plan.restrictPlan s.plan (A.erase s.b) :=
      Finset.mem_inter.mpr ⟨hC.1, Finset.mem_powerset.mpr
        (h.1.trans (s.right_plan.subset_of_mem (Plan.mem_gradedPlan.mp hr).1))⟩
    rwa [restrict_right] at hc

/-- The uniform step data are available for every nontrivial support plan. -/
theorem exists_step {P : Finset (Finset ι)} (hP : Plan.IsPlan A P) (hA : 2 ≤ A.card) :
    ∃ s : Step A, s.plan = P := by
  cases hP with
  | empty => simp at hA
  | singleton x => simp at hA
  | step ha hb hab hQ hR hmem heq hP =>
    exact ⟨⟨_, _, ha, hb, hab, _, _, hQ, hR, hmem.1, hmem.2, heq⟩, hP.symm⟩

end VaughtConjecture.Knight.AmalgamatedBoundaryPlan

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.SuccLimitBandArithmetic
section _Consolidated_006

/-! # Ordinal bands below a successor limit

The ordinal arithmetic used by model reduction and finite restricted composition,
with no stage-type, model or receiving imports.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Value

/-- Below a limit ordinal `α`, the band `[γ, γ + ω)` of any `γ < α` lies below `α`: write
`γ = limitPart γ + finitePart γ`, so `γ + ω = limitPart γ + ω`, and `limitPart γ < α` are both
multiples of `ω`. -/
theorem add_omega0_le_of_lt_isSuccLimit {γ α : Ordinal.{0}} (hα : Order.IsSuccLimit α)
    (h : γ < α) : γ + Ordinal.omega0 ≤ α := by
  obtain ⟨k, rfl⟩ : Ordinal.omega0 ∣ α :=
    Ordinal.isSuccPrelimit_iff_omega0_dvd.mp hα.isSuccPrelimit
  have h1 : limitPart γ < Ordinal.omega0 * k := (limitPart_le γ).trans_lt h
  rw [← decomposition γ, add_assoc, Ordinal.natCast_add_omega0, limitPart, ← Ordinal.mul_succ]
  exact mul_le_mul_right
    (Order.succ_le_of_lt ((mul_lt_mul_iff_right₀ Ordinal.omega0_pos).mp h1)) _

end VaughtConjecture.Knight

end

end _Consolidated_006

-- Source: VaughtConjecture.Knight.Transform
section _Consolidated_007

/-! # Knight's transformation calculus on labelled cells

Ported from Knight-VC `KnightVC/Transforms.lean` @ f7c7847d, with Knight-VC's `arity`
renamed `grade` (the grade function `D → ℕ` of a family of cells; see `docs/TERMINOLOGY.md`).

A family of cells `D` with grades `grade : D → ℕ` carries labellings `p : D → ExtOrd`
(Knight, Defs. 2.3.*):

* `IsOrderly grade p` (Def. 2.3.4): every label is self-visible at the grade of its cell,
  `p d = p d ⊔⁺_{grade d} grade d`;
* `IsGradeSuppression grade p q g` (Def. 2.3.5): `q` is `p` capped by an antitone, self-visible
  suppressor `g` evaluated at the grade of each cell;
* `TransformsTo grade p q` (Def. 2.3.9, the directed approximation `p ⇒ q`): there are a
  suppressor `g` and a "shifter" `σ : ExtOrd → ExtOrd` (fixing `⊥`, monotone, and commuting
  with visibility replacement `⊔⁺_k i`, `i ≤ k`, on labels `α` with `σ α ≤ g k`) with
  `q d = min (σ (p d)) (g (grade d))`;
* `Equivalent grade p q` is `p ⇒ q ∧ q ⇒ p` (the two-sided relation, analogous to Def. 2.3.2's
  `⇔_K` for `⇒_K`; the paper does not name it separately).

## Fidelity status

`TransformsTo` is the **faithful** transcription of Def. 2.3.9 (and `Equivalent` its two-sided
form); these are the only relations in the repository (#85).  Knight-VC's relation — the shifter
additionally **inflationary** (`∀ x, x ≤ σ x`) and clause 5 **guarded** by `g k ≠ ⊤` — was kept
here transitionally (as `LegacyTransformsTo`) while faithful closure under vertical reduction was
blocked, because the stage-type instance then truncated labels *and* rows and the transport
needed inflationarity (`truncExt_comp_infl`); it was **retired** (#88 (2/2), #89) once the
faithful closure with the semantics fixed landed (`TransformsTo.truncExt_target`).  The paper
argues Lemma 3.1.3 through transitivity of `⇒` (Lemma 2.3.14), whose printed composite witness
`(min (h, τ ∘ g), τ ∘ σ)` is refuted at the equality orbit (Knight-VC
`docs/paper/formalization-discrepancies.md`, Section 2.3 / item 5); the reduction half of
Lemma 3.1.3 with the rows kept is nevertheless available, by a direct witness and without
transitivity (`TransformsTo.truncExt_target`, #89; see its docstring).

Facts.  `TransformsTo` is reflexive (`TransformsTo.refl`, witnesses `σ = id`, `g = ⊤`),
pulls back along any reindexing of the cells (`TransformsTo.reindex`), every labelling
transforms to its truncation at a limit stage (`TransformsTo.truncExt_self`, witnesses
`σ = truncExt α`, `g = ⊤`, by `truncExt_evr_comm`), and `⇒` is closed under strict truncation
of the target at a limit stage, source fixed (`TransformsTo.truncExt_target`, witnesses
`truncExt α ∘ g`, `truncExt α ∘ σ`). General existential transitivity is false:
`SharpWitnessCompositionControls.not_transitive` proves a counterexample. Restricted
post-composition remains available in `RestrictedComposition.lean`; the counterexample
does not invalidate those guarded statements.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

namespace Transform

open Value ExtOrd

section

variable {D : Type*} (grade : D → ℕ)

/-- Orderliness (Knight, Def. 2.3.4): each label of `p` is self-visible at the grade of its
cell, `p d = extVisibilityReplace (p d) (grade d) (grade d)`. -/
def IsOrderly (p : D → ExtOrd) : Prop :=
  ∀ d : D, p d = extVisibilityReplace (p d) (grade d) (grade d)

/-- Grade suppression (Knight, Def. 2.3.5): `q d = min (p d) (g (grade d))` for an antitone,
self-visible suppressor `g : ℕ → ExtOrd` (`g n` is self-visible at threshold `n`). -/
def IsGradeSuppression (p q : D → ExtOrd) (g : ℕ → ExtOrd) : Prop :=
  (∀ n m : ℕ, n < m → g m ≤ g n) ∧
  (∀ n : ℕ, g n = extVisibilityReplace (g n) n n) ∧
  (∀ d : D, q d = min (p d) (g (grade d)))

/-- The transformation relation `p ⇒ q` (Knight, Def. 2.3.9, verbatim): there are a
suppressor `g : ℕ → ExtOrd` and a shifter `σ : ExtOrd → ExtOrd` with

1. `g` antitone: `n < m → g m ≤ g n`;
2. `g` self-visible: `g n = g n ⊔⁺_n n`;
3. `σ ⊥ = ⊥`;
4. `σ` monotone;
5. for all `α` and `k` with `σ α ≤ g k` and all `i ≤ k`, `σ (α ⊔⁺_k i) = σ α ⊔⁺_k i`;

such that `q d = min (σ (p d)) (g (grade d))` for every cell `d`.  (No inflationarity of `σ`
and no guard on clause 5, unlike Knight-VC's relation; see the module docstring.) -/
def TransformsTo (p q : D → ExtOrd) : Prop :=
  ∃ (g : ℕ → ExtOrd) (σ : ExtOrd → ExtOrd),
    (∀ n m : ℕ, n < m → g m ≤ g n) ∧
    (∀ n : ℕ, g n = extVisibilityReplace (g n) n n) ∧
    (σ (⊥ : ExtOrd) = ⊥) ∧
    Monotone σ ∧
    (∀ (α : ExtOrd) (k : ℕ),
        σ α ≤ g k →
        ∀ i : ℕ, i ≤ k →
          σ (extVisibilityReplace α k i) = extVisibilityReplace (σ α) k i) ∧
    (∀ d : D, q d = min (σ (p d)) (g (grade d)))

/-- Two-sided transformation `p ⇔ q`: `p ⇒ q` and `q ⇒ p` (analogous to Def. 2.3.2's `⇔_K`). -/
def Equivalent (p q : D → ExtOrd) : Prop :=
  TransformsTo grade p q ∧ TransformsTo grade q p

end

variable {D : Type*} {grade : D → ℕ}

/-! ### The faithful relation -/

/-- Reflexivity: every labelling transforms to itself, with witnesses `σ = id` and `g = ⊤`
(clause 5 holds for `id` trivially). -/
theorem TransformsTo.refl (p : D → ExtOrd) : TransformsTo grade p p :=
  ⟨fun _ => ⊤, id,
    fun _ _ _ => le_refl ⊤,
    fun _ => rfl,
    rfl,
    monotone_id,
    fun _ _ _ _ _ => rfl,
    fun d => (min_top_right (p d)).symm⟩

/-- Reindexing: a transformation on cells `D` pulls back along any map `φ : D' → D` of cell
families (same witnesses `g`, `σ`; used to transport locality along face restriction). -/
theorem TransformsTo.reindex {D' : Type*} {p q : D → ExtOrd} (h : TransformsTo grade p q)
    (φ : D' → D) : TransformsTo (grade ∘ φ) (p ∘ φ) (q ∘ φ) := by
  obtain ⟨g, σ, hg_dec, hg_vis, hσ_bot, hσ_mono, hσ_vis, hσ_eq⟩ := h
  exact ⟨g, σ, hg_dec, hg_vis, hσ_bot, hσ_mono, hσ_vis, fun d => hσ_eq (φ d)⟩

/-- Every labelling transforms to its vertical truncation at a limit stage `α`:
`p ⇒ truncExt α ∘ p`, with witnesses `σ = truncExt α` and `g = ⊤` (clause 5 is
`truncExt_evr_comm`).  This is the reduction map as a transformation; the paper combines it
with transitivity (Lemma 2.3.14) to keep the rows under reduction (Lemma 3.1.3). -/
theorem TransformsTo.truncExt_self {α : Ordinal.{0}} (hα : Order.IsSuccLimit α)
    (p : D → ExtOrd) : TransformsTo grade p (truncExt α ∘ p) :=
  ⟨fun _ => ⊤, truncExt α,
    fun _ _ _ => le_refl ⊤,
    fun _ => rfl,
    rfl,
    truncExt_mono α,
    fun x k _ i _ => truncExt_evr_comm hα x k i,
    fun _ => (min_top_right _).symm⟩

/-- **Faithful closure under strict truncation of the target, source fixed** (the reduction
half of Lemma 3.1.3, proved directly at a limit stage `α`, without transitivity): if `p ⇒ q`
then `p ⇒ truncExt α ∘ q`, with the truncated witnesses `(truncExt α ∘ g, truncExt α ∘ σ)`.

Clause 5 for the truncated witnesses, given `truncExt α (σ x) ≤ truncExt α (g k)` and `i ≤ k`:
the right-hand side is `truncExt α (evr (σ x) k i)` (`truncExt_evr_comm`).  If `σ x ≤ g k`
the original clause applies.  Otherwise `g k < σ x`, so the two truncations coincide and are
`⊤` (if they were `< ofOrd α` both labels would be fixed and equal), i.e. `ofOrd α ≤ g k` and
`ofOrd α ≤ σ x`.  The right-hand side is then `⊤` (`extVisReplace_ge_of_ge_limit`), and the
left-hand side is `⊤` once `ofOrd α ≤ σ (evr x k i)`: clear if `evr x k i ≥ x` (monotonicity
of `σ`; this covers `x = ⊤`, the untriggered case `k ≤ finitePart ξ`, and `i ≥ finitePart ξ`),
and otherwise `x = ofOrd ξ` with `i < finitePart ξ =: m < k`, `y := evr x k i =
ofOrd (limitPart ξ + i)` satisfies `evr y k m = x`; if `σ y < ofOrd α ≤ g k`, the original
clause at `y` gives `σ x = evr (σ y) k m < ofOrd α` (`extVisReplace_lt_of_lt_limit`), a
contradiction.  This is exactly the case Knight-VC's guard `g k ≠ ⊤` excludes (there
`truncExt α (g k) = ⊤` makes the clause vacuous), which is why the route needed the faithful
relation. -/
theorem TransformsTo.truncExt_target {α : Ordinal.{0}} (hα : Order.IsSuccLimit α)
    {p q : D → ExtOrd} (h : TransformsTo grade p q) :
    TransformsTo grade p (truncExt α ∘ q) := by
  obtain ⟨g, σ, hg_dec, hg_vis, hσ_bot, hσ_mono, hσ_vis, hσ_eq⟩ := h
  refine ⟨truncExt α ∘ g, truncExt α ∘ σ,
    fun n m h => truncExt_mono α (hg_dec n m h),
    fun k => (truncExt_preserves_selfVis α _ _ (hg_vis k).symm).symm,
    by rw [Function.comp_apply, hσ_bot]; rfl,
    fun x y hxy => truncExt_mono α (hσ_mono hxy),
    ?_,
    fun d => by simp only [Function.comp_apply]; rw [hσ_eq d, truncExt_min]⟩
  intro x k hle i hi
  simp only [Function.comp_apply] at hle ⊢
  rw [← truncExt_evr_comm hα (σ x) k i]
  by_cases hxk : σ x ≤ g k
  · -- the original clause applies
    rw [hσ_vis x k hxk i hi]
  -- `g k < σ x`: both truncations are `⊤`
  have hlt : g k < σ x := not_le.mp hxk
  have htop : truncExt α (g k) = ⊤ := by
    have heq : truncExt α (g k) = truncExt α (σ x) :=
      le_antisymm (truncExt_mono α hlt.le) hle
    rcases truncExt_bound α (g k) with hb | hb
    · exfalso
      have hgk : truncExt α (g k) = g k :=
        truncExt_id_of_lt ((truncExt_le_self α (g k)).trans_lt hb)
      have hσx : truncExt α (σ x) = σ x :=
        truncExt_id_of_lt ((truncExt_le_self α (σ x)).trans_lt (heq ▸ hb))
      exact hlt.ne (by rw [← hgk, heq, hσx])
    · exact hb
  have hαg : ofOrd α ≤ g k := truncExt_eq_top_iff.mp htop
  have hασ : ofOrd α ≤ σ x := hαg.trans hlt.le
  rw [truncExt_eq_top_of_ge (extVisReplace_ge_of_ge_limit hα hασ k i)]
  apply truncExt_eq_top_of_ge
  -- it remains to see `ofOrd α ≤ σ (evr x k i)`
  rcases ExtOrd.cases x with rfl | rfl | ⟨ξ, rfl⟩
  · exact absurd (hσ_bot ▸ hlt) (not_lt_bot)
  · simpa [extVisibilityReplace_top] using hασ
  rw [extVisibilityReplace_ofOrd]
  unfold visibilityReplace
  split_ifs with hfp
  · unfold ordinalReplace
    rcases le_or_gt (finitePart ξ) i with hmi | him
    · -- `i ≥ finitePart ξ`: the replaced label dominates `x`
      have hxy : ofOrd ξ ≤ ofOrd (limitPart ξ + i) := by
        rw [ofOrd_le_ofOrd]
        calc ξ = limitPart ξ + (finitePart ξ : Ordinal) := (decomposition ξ).symm
          _ ≤ limitPart ξ + (i : Ordinal) :=
              add_le_add_right (Nat.cast_le.mpr hmi : (finitePart ξ : Ordinal) ≤ i) _
      exact hασ.trans (hσ_mono hxy)
    · -- `i < finitePart ξ < k`: replacing back at `finitePart ξ` recovers `x`
      by_contra hcon
      have hσy_lt : σ (ofOrd (limitPart ξ + i)) < ofOrd α := not_le.mp hcon
      have hback : extVisibilityReplace (ofOrd (limitPart ξ + i)) k (finitePart ξ) = ofOrd ξ := by
        rw [extVisibilityReplace_ofOrd, visibilityReplace,
          ite_eq_left (by rw [finitePart_limitPart_add_nat]; exact him.trans hfp),
          ordinalReplace, limitPart_limitPart_add_nat, decomposition]
      have hclause := hσ_vis (ofOrd (limitPart ξ + i)) k (hσy_lt.le.trans hαg)
        (finitePart ξ) hfp.le
      rw [hback] at hclause
      exact absurd (hclause ▸ hασ)
        (not_le.mpr (extVisReplace_lt_of_lt_limit hα hσy_lt k (finitePart ξ)))
  · exact hασ

/-- `Equivalent` is reflexive. -/
theorem Equivalent.refl (p : D → ExtOrd) : Equivalent grade p p :=
  ⟨TransformsTo.refl p, TransformsTo.refl p⟩

/-- Every labelling transforms to the constantly-`−∞` labelling (witnesses `σ ≡ ⊥`, `g ≡ ⊤`;
clause 5 is `⊥ = ⊥`). -/
theorem TransformsTo.to_bot {X : Type*} {grade : X → ℕ} (p : X → ExtOrd) :
    TransformsTo grade p (fun _ => ⊥) :=
  ⟨fun _ => ⊤, fun _ => ⊥,
    fun _ _ _ => le_refl ⊤,
    fun _ => rfl,
    rfl,
    monotone_const,
    fun _ _ _ _ _ => (extVisibilityReplace_bot _ _).symm,
    fun _ => (min_eq_left bot_le).symm⟩

end Transform

end VaughtConjecture.Knight

end

end _Consolidated_007

-- Source: VaughtConjecture.Knight.Semantics
section _Consolidated_008

/-! # Knight's semantic rows, respect of semantics, and consistent semantics

Ported from Knight-VC `KnightVC/Semantics.lean` @ f7c7847d (`Sem.Semantics`,
`Sem.Semantics.ext`, `Sem.RespectsSemantics`), over the cell schemes of `Knight.Cell`
(Knight-VC's `Domain`, here `CellScheme`; `arity` is `grade`), and extended by the clauses of
Knight's Defs. 2.5.4 and 2.5.12 that Knight-VC left out.

A **semantics** on a cell scheme `D` (Knight, Def. 2.5.3, lightweight version) assigns to each
cell `Sig` its **semantic row** `E Sig`: a labelling of the lower set `D.below (D.cell Sig)` of
cells below `Sig` in the graded preorder, orderly at the grades of those cells.  Knight calls
`Sig` the controlling cell and the row `E(Σ)` its local entailment profile.

A labelling `p : Cell D → ExtOrd` **respects** a semantics `sem` (Def. 2.5.4) when

* `p` is orderly (Def. 2.5.4 presupposes it);
* **locality** (clause 1): for every cell `Sig`, the semantic row `sem.E Sig` transforms
  (`Transform.TransformsTo`, Def. 2.3.9) to the labelling `d ↦ min (p d) (p Sig)` of the cells
  below `Sig` — Knight's `E(Σ) ⇒ (p ↾ D⟨B,j⟩) ∧ p(Σ)`, with `∧ γ` the pointwise cap at `γ`
  and the grade function the restriction of `D.grade`;
* **availability** (clause 2): if `C ⊆ B`, `Σ ∈ D^{C,i}` and `D^{B,i} ≠ ∅`, there is
  `Ξ ∈ D^{B,i}` with `p Ξ ≥ p Σ`.  Encoded with a witness of non-emptiness: for cells
  `Sig Xi₀` with `D.scope Sig ⊆ D.scope Xi₀` and `D.grade Sig = D.grade Xi₀` (so `Xi₀` shows
  `D^{scope Xi₀, grade Sig} ≠ ∅`), there is a cell `Xi` with `D.cell Xi = D.cell Xi₀` and
  `p Sig ≤ p Xi`.

A semantics is **consistent** (Def. 2.5.12, `Semantics.IsConsistent`) when every row `E Σ`,
as a labelling of `D⟨B,j⟩ = D.below (D.cell Σ)`, respects the restricted semantics `E⟨B,j⟩`
of `D⟨B,j⟩`.  The restricted scheme has cells `D.below BJ` and, for each such cell `Sig'`, the
row `E Sig'` on `D⟨B,j⟩⟨Sig'⟩ = D.below (D.cell Sig')` (a subset of `D.below BJ` by
`GradedLe.trans`); respect of it by a labelling of `D.below BJ` is spelled out as
`RespectsSemanticsBelow sem BJ r` (the same three clauses, read on the lower set), so that
`IsConsistent` is literally "every row respects the restricted semantics".

## Fidelity status

`RespectsSemantics` (all clauses of Def. 2.5.4, with the faithful `TransformsTo`) and
`Semantics.IsConsistent` (Def. 2.5.12) are the notions in use (#85); Knight-VC's predicate
(orderliness and locality only, with Knight-VC's guarded, inflationary relation) was kept here
transitionally (as `LegacyRespectsSemantics`) and **retired** with #88 (2/2)/#89: the stage types
(`Knight.Type`) carry the faithful `RespectsSemantics` of the associated semantics
(`Knight.SemScheme`), and vertical reduction transports it **with the semantics fixed**
(`RespectsSemantics.truncate`, at a limit stage, via `TransformsTo.truncExt_target`), which is
the paper's reading of Lemma 3.1.3 (rows kept).  No lemmas about `IsConsistent` are proved yet.

**Transport along face restriction** (`CellScheme.restrictFace`, the scheme part of Knight-VC's
`typeMap`): the rows of `D` restrict to rows of `D.restrictFace f hr` by reading each row at the
underlying visible cell (`Semantics.restrictFace`, via `restrictFace.belowMap`), and respect of
semantics transports to the restricted labelling `p ∘ toCell` (`RespectsSemantics.restrictFace`,
used by `Knight.Type.typeMap`; locality by `TransformsTo.reindex`, availability by lifting the
witness along `toCell`).  `Semantics.E_congr` is the congruence lemma for rows at
propositionally equal indices (Knight-VC `sem_E_congr`).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform

variable {ι : Type*} [DecidableEq ι] {A : Finset ι}

/-- A semantics on a cell scheme `D` (Knight, Def. 2.5.3, lightweight version): for each cell
`Sig`, the **semantic row** `E Sig` is a labelling of the cells below `Sig`, orderly at their
grades. -/
structure Semantics (D : CellScheme A) where
  /-- The semantic row of each cell, a labelling of the cells below it. -/
  E : (Sig : Cell D) → (D.below (D.cell Sig) → ExtOrd)
  /-- Each semantic row is orderly at the grades of its cells. -/
  orderly : ∀ Sig : Cell D,
    IsOrderly (fun d : D.below (D.cell Sig) => D.grade d.1) (E Sig)

variable {D : CellScheme A}

/-- Extensionality: two semantics on the same scheme are equal when their rows agree
(`orderly` is a proof). -/
@[ext]
theorem Semantics.ext {s₁ s₂ : Semantics D} (h_E : s₁.E = s₂.E) : s₁ = s₂ := by
  obtain ⟨E₁, _⟩ := s₁
  obtain ⟨E₂, _⟩ := s₂
  subst h_E; rfl

/-- A labelling `p` of the cells **respects** the semantics `sem` (Knight, Def. 2.5.4, all
clauses): `p` is orderly; **locality** — for every cell `Sig` the semantic row `sem.E Sig`
transforms (Def. 2.3.9) to the labelling `d ↦ min (p d) (p Sig)` of the cells below `Sig`;
**availability** — whenever `Sig` and `Xi₀` are cells with `D.scope Sig ⊆ D.scope Xi₀` and the
same grade (so `Xi₀` witnesses that `D^{scope Xi₀, grade Sig}` is non-empty), some cell `Xi`
with the graded index of `Xi₀` has `p Sig ≤ p Xi`. -/
structure RespectsSemantics (sem : Semantics D) (p : Cell D → ExtOrd) : Prop where
  /-- `p` is orderly on the whole scheme. -/
  orderly : IsOrderly D.grade p
  /-- Locality (Def. 2.5.4(1)): each semantic row transforms to `p` below `Sig`, capped by
  `p Sig`. -/
  locality :
    ∀ Sig : Cell D,
      TransformsTo (fun d : D.below (D.cell Sig) => D.grade d.1)
        (sem.E Sig)
        (fun d => min (p d.1) (p Sig))
  /-- Availability (Def. 2.5.4(2)): a label at scope `C` and grade `i` is dominated by a label
  at every larger scope `B ⊇ C` (in the plan) at which grade `i` occurs. -/
  availability :
    ∀ Sig Xi₀ : Cell D, D.scope Sig ⊆ D.scope Xi₀ → D.grade Sig = D.grade Xi₀ →
      ∃ Xi : Cell D, D.cell Xi = D.cell Xi₀ ∧ p Sig ≤ p Xi

/-- The identically bottom labelling respects every semantics. -/
theorem RespectsSemantics.bot {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
    (sem : Semantics D) : RespectsSemantics sem (fun _ => ⊥) where
  orderly _ := (Value.extVisibilityReplace_bot _ _).symm
  locality c := TransformsTo.to_bot (sem.E c)
  availability _ Xi₀ _ _ := ⟨Xi₀, rfl, le_rfl⟩

/-! ### Restricted semantics and consistent semantics -/

/-- The row of `sem` at a cell `Sig` of the lower set `D.below BJ` has domain
`D.below (D.cell Sig)`, which embeds in `D.below BJ` (`GradedLe.trans`): this is the
restricted scheme's own "below" of `Sig`, `D⟨B,j⟩⟨Sig⟩ = D⟨Sig⟩`. -/
def CellScheme.below.incl {BJ : Finset ι × ℕ} (Sig : D.below BJ)
    (d : D.below (D.cell Sig.1)) : D.below BJ :=
  ⟨d.1, d.2.trans Sig.2⟩

/-- A labelling `r` of the lower set `D.below BJ` respects the **restricted semantics**
`E⟨B,j⟩` of `D⟨B,j⟩` (Knight, Def. 2.5.4 applied to the restricted scheme `D⟨B,j⟩`, whose
cells are `D.below BJ` and whose rows are the rows of `sem` at those cells): `r` is orderly
at the grades; locality — for each `Sig` below `BJ`, the row `sem.E Sig` transforms to
`d ↦ min (r d) (r Sig)` on `D.below (D.cell Sig)`; availability within `D.below BJ`. -/
structure RespectsSemanticsBelow (sem : Semantics D) (BJ : Finset ι × ℕ)
    (r : D.below BJ → ExtOrd) : Prop where
  /-- `r` is orderly on the lower set. -/
  orderly : IsOrderly (fun d : D.below BJ => D.grade d.1) r
  /-- Locality in the restricted scheme. -/
  locality :
    ∀ Sig : D.below BJ,
      TransformsTo (fun d : D.below (D.cell Sig.1) => D.grade d.1)
        (sem.E Sig.1)
        (fun d => min (r (CellScheme.below.incl Sig d)) (r Sig))
  /-- Availability in the restricted scheme. -/
  availability :
    ∀ Sig Xi₀ : D.below BJ, D.scope Sig.1 ⊆ D.scope Xi₀.1 → D.grade Sig.1 = D.grade Xi₀.1 →
      ∃ Xi : D.below BJ, D.cell Xi.1 = D.cell Xi₀.1 ∧ r Sig ≤ r Xi

/-- A labelling respecting the semantics of the whole scheme (Def. 2.5.4) respects the
restricted semantics `E⟨B,j⟩` on every lower set (the converse of
`RespectsSemanticsBelow.toRespects`, with no hypothesis on `BJ`): locality and orderliness
are read off the underlying cells, and the availability witness — which has the graded index of
`Xi₀` — lies in the lower set. -/
theorem RespectsSemantics.toBelow {sem : Semantics D} {p : Cell D → ExtOrd}
    (h : RespectsSemantics sem p) (BJ : Finset ι × ℕ) :
    RespectsSemanticsBelow sem BJ (fun d => p d.1) where
  orderly d := h.orderly d.1
  locality Sig := h.locality Sig.1
  availability Sig Xi₀ hs hg := by
    obtain ⟨Xi, hc, hle⟩ := h.availability Sig.1 Xi₀.1 hs hg
    exact ⟨⟨Xi, hc ▸ Xi₀.2⟩, hc, hle⟩

/-- A labelling of a lower set containing every cell respects the semantics (Def. 2.5.4) as a
labelling of the whole scheme when it respects the restricted semantics `E⟨B,j⟩`
(`RespectsSemanticsBelow`).  This is the case `D⟨A,|A|⟩ = D` used by Prop. 4.3.24. -/
theorem RespectsSemanticsBelow.toRespects {sem : Semantics D} {BJ : Finset ι × ℕ}
    {r : D.below BJ → ExtOrd} (h : RespectsSemanticsBelow sem BJ r)
    (hall : ∀ d : Cell D, GradedLe (D.cell d) BJ) :
    RespectsSemantics sem (fun d => r ⟨d, hall d⟩) where
  orderly d := h.orderly ⟨d, hall d⟩
  locality Sig := h.locality ⟨Sig, hall Sig⟩
  availability Sig Xi₀ hs hg := by
    obtain ⟨Xi, hc, hle⟩ := h.availability ⟨Sig, hall Sig⟩ ⟨Xi₀, hall Xi₀⟩ hs hg
    exact ⟨Xi.1, hc, hle⟩

/-- The all-bottom labelling is lawful on every lower set of any semantics. -/
theorem RespectsSemanticsBelow.bot (sem : Semantics D) (BJ : Finset ι × ℕ) :
    RespectsSemanticsBelow sem BJ (fun _ => ⊥) :=
  (RespectsSemantics.bot sem).toBelow BJ

/-- A bottom diagonal forces a bottom label, regardless of the other rows. -/
theorem RespectsSemanticsBelow.eq_bot_of_diagonal {sem : Semantics D} {BJ : Finset ι × ℕ}
    {r : D.below BJ → ExtOrd} (h : RespectsSemanticsBelow sem BJ r) (c : D.below BJ)
    (hc : sem.E c.1 ⟨c.1, GradedLe.refl _⟩ = ⊥) : r c = ⊥ := by
  obtain ⟨g, σ, _, _, hbot, _, _, heq⟩ := h.locality c
  have hread := heq ⟨c.1, GradedLe.refl _⟩
  change min (r c) (r c) = min (σ (sem.E c.1 ⟨c.1, GradedLe.refl _⟩)) _ at hread
  simpa only [min_self, hc, hbot, min_eq_left bot_le] using hread

/-- The whole-scheme form of bottom-diagonal rigidity. -/
theorem RespectsSemantics.eq_bot_of_diagonal {sem : Semantics D} {p : Cell D → ExtOrd}
    (h : RespectsSemantics sem p) (c : Cell D)
    (hc : sem.E c ⟨c, GradedLe.refl _⟩ = ⊥) : p c = ⊥ :=
  (h.toBelow (D.cell c)).eq_bot_of_diagonal ⟨c, GradedLe.refl _⟩ hc

/-- A semantics is **consistent** (Knight, Def. 2.5.12): for every cell `Sig` with graded
index `(B, j)`, the row `E Sig`, a labelling of `D⟨B,j⟩ = D.below (D.cell Sig)`, respects the
restricted semantics `E⟨B,j⟩` (`RespectsSemanticsBelow`).  (Orderliness of the row is already
`sem.orderly Sig`.) -/
def Semantics.IsConsistent (sem : Semantics D) : Prop :=
  ∀ Sig : Cell D, RespectsSemanticsBelow sem (D.cell Sig) (sem.E Sig)

/-- Two values of a semantic row at propositionally equal indices are equal (Knight-VC
`sem_E_congr`; the index of `E` is dependent, so this is stated with both equalities). -/
theorem Semantics.E_congr (sem : Semantics D) {a b : Cell D} (hab : a = b) {c d : Cell D}
    {hc : GradedLe (D.cell c) (D.cell a)} {hd : GradedLe (D.cell d) (D.cell b)} (hcd : c = d) :
    sem.E a ⟨c, hc⟩ = sem.E b ⟨d, hd⟩ := by
  subst hab; subst hcd; rfl

/-! ### Transport along vertical truncation (semantics fixed) -/

/-- Faithful respect of semantics is preserved by the strict vertical truncation of the
labelling at a limit stage `α`, **with the semantics fixed** (the reduction half of
Lemma 3.1.3, rows kept as in the paper): if `p` respects `sem` then so does `truncExt α ∘ p`.
Orderliness is `truncExt_preserves_selfVis`; locality is `TransformsTo.truncExt_target`
(the truncated labelling below `Sig` capped at the truncated `p Sig` is the truncation of the
capped labelling, `truncExt_min`); availability is monotonicity of `truncExt α`. -/
theorem RespectsSemantics.truncate {sem : Semantics D} {p : Cell D → ExtOrd}
    {α : Ordinal.{0}} (hα : Order.IsSuccLimit α) (h : RespectsSemantics sem p) :
    RespectsSemantics sem (Value.truncExt α ∘ p) where
  orderly d := (Value.truncExt_preserves_selfVis α (p d) (D.grade d) (h.orderly d).symm).symm
  locality Sig := by
    have key := (h.locality Sig).truncExt_target hα
    have heq : Value.truncExt α ∘ (fun d : D.below (D.cell Sig) => min (p d.1) (p Sig)) =
        fun d => min ((Value.truncExt α ∘ p) d.1) ((Value.truncExt α ∘ p) Sig) := by
      funext d
      simp only [Function.comp_apply, Value.truncExt_min]
    rwa [heq] at key
  availability Sig Xi₀ hscope hgrade := by
    obtain ⟨Xi, hcell, hle⟩ := h.availability Sig Xi₀ hscope hgrade
    exact ⟨Xi, hcell, Value.truncExt_mono α hle⟩

/-! ### Transport along face restriction -/

section RestrictFace

open CellScheme.restrictFace (toCell belowMap)

variable {m n : ℕ} {D : CellScheme (ι := Fin n) Finset.univ} {f : Fin m ↪ Fin n}
  {hr : Finset.univ.image f ∈ D.plan}

/-- The rows of `D` restricted to the face `f`: the row of a restricted cell `Sig` is the row
of its underlying cell `toCell Sig`, read at the underlying cells (Knight, Def. 3.1.5; the
row part of Knight-VC `typeMap`). -/
noncomputable def Semantics.restrictFace (sem : Semantics D) (f : Fin m ↪ Fin n)
    (hr : Finset.univ.image f ∈ D.plan) : Semantics (D.restrictFace f hr) where
  E Sig d := sem.E (toCell D f hr Sig) (belowMap D f hr Sig d)
  orderly Sig d := sem.orderly (toCell D f hr Sig) (belowMap D f hr Sig d)

@[simp] theorem Semantics.restrictFace_E (sem : Semantics D) (Sig : Cell (D.restrictFace f hr))
    (d : (D.restrictFace f hr).below ((D.restrictFace f hr).cell Sig)) :
    (sem.restrictFace f hr).E Sig d = sem.E (toCell D f hr Sig) (belowMap D f hr Sig d) := rfl

/-- Faithful respect of semantics (Def. 2.5.4, both clauses) transports along face
restriction: the restricted labelling `p ∘ toCell` respects the restricted rows.  Locality is
`TransformsTo.reindex` along `belowMap`; availability lifts the witness: the scopes of
restricted cells are the `f`-preimages of the scopes of the underlying cells, so an inclusion of
restricted scopes is an inclusion of the underlying scopes, the paper's witness `Xi` has the
graded index of the underlying cell of `Xi₀`, hence is visible, hence is `toCell` of a restricted
cell (`exists_toCell_eq`), whose pulled-back index is that of `Xi₀` (`pullCell_congr`). -/
theorem RespectsSemantics.restrictFace {sem : Semantics D} {p : Cell D → ExtOrd}
    (h : RespectsSemantics sem p) (f : Fin m ↪ Fin n) (hr : Finset.univ.image f ∈ D.plan) :
    RespectsSemantics (sem.restrictFace f hr) (fun i => p (toCell D f hr i)) where
  orderly i := h.orderly (toCell D f hr i)
  locality Sig := (h.locality (toCell D f hr Sig)).reindex (belowMap D f hr Sig)
  availability Sig Xi₀ hscope hgrade := by
    have hscope' : D.scope (toCell D f hr Sig) ⊆ D.scope (toCell D f hr Xi₀) := by
      rw [← CellScheme.restrictFace.image_scope_restrictFace D f hr Sig,
        ← CellScheme.restrictFace.image_scope_restrictFace D f hr Xi₀]
      exact Finset.image_subset_image hscope
    obtain ⟨Xi', hcell, hle⟩ :=
      h.availability (toCell D f hr Sig) (toCell D f hr Xi₀) hscope' hgrade
    have hvis : D.scope Xi' ⊆ Finset.univ.image f := by
      change (D.cell Xi').1 ⊆ _
      rw [hcell]
      exact CellScheme.restrictFace.scope_toCell_subset D f hr Xi₀
    obtain ⟨Xi, rfl⟩ := CellScheme.restrictFace.exists_toCell_eq D f hr hvis
    exact ⟨Xi, CellScheme.pullCell_congr D f hcell, hle⟩

end RestrictFace

end VaughtConjecture.Knight

end

end _Consolidated_008

-- Source: VaughtConjecture.Knight.AddFullScope
section _Consolidated_009

/-! # Adding full-scope cells to a scheme, with rows

A family of full-scope controllers is added to a base scheme `D₀` on `A` whose cells all have
proper scope: `addFull D₀ level` has the old cells (indices `Fin.castAdd`) followed by one cell per
`j : Fin N` at the graded index `(A, level j)` (indices `Fin.natAdd`), on the same plan.  The
lower set of an old cell is the old lower set (`belowOld`), and the lower set of a new cell of
level `k` is the old cells of grade `≤ k` together with the new cells of level `≤ k`
(`belowNew`).  `addFullSem` carries the base rows on the old cells and prescribed rows on the new
cells; the base rows stay consistent (`respects_old`, through the generic transport of respect
along an index- and row-preserving equivalence of lower sets,
`RespectsSemanticsBelow.of_lowerEquiv`).

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open AmalgamationPlan Transform Value

variable {ι : Type*} [DecidableEq ι] {A : Finset ι}

/-! ## Transport of respect along an equivalence of lower sets -/

/-- **Transport of respect** between two schemes: an equivalence of lower sets preserving graded
indices, with compatible equivalences of the lower sets of each cell preserving indices,
inclusions and rows, transports respecting labellings. -/
theorem RespectsSemanticsBelow.of_lowerEquiv {D D' : CellScheme A} {sem : Semantics D}
    {sem' : Semantics D'} {BJ BJ' : Finset ι × ℕ} (e : D.below BJ ≃ D'.below BJ')
    (hcell : ∀ d, D'.cell (e d).1 = D.cell d.1)
    (rowEquiv : ∀ Sig : D.below BJ, D.below (D.cell Sig.1) ≃ D'.below (D'.cell (e Sig).1))
    (hrow_cell : ∀ Sig d, D'.cell (rowEquiv Sig d).1 = D.cell d.1)
    (hrow_incl : ∀ Sig d, CellScheme.below.incl (e Sig) (rowEquiv Sig d) =
      e (CellScheme.below.incl Sig d))
    (hrows : ∀ Sig d, sem'.E (e Sig).1 (rowEquiv Sig d) = sem.E Sig.1 d)
    {r : D.below BJ → ExtOrd} (hr : RespectsSemanticsBelow sem BJ r) :
    RespectsSemanticsBelow sem' BJ' (fun d' => r (e.symm d')) where
  orderly d' := by
    have h := hr.orderly (e.symm d')
    dsimp only at h ⊢
    unfold CellScheme.grade at h ⊢
    rw [← hcell (e.symm d'), Equiv.apply_symm_apply] at h
    exact h
  locality Sig' := by
    obtain ⟨Sig, rfl⟩ := e.surjective Sig'
    obtain ⟨g, σ, hanti, hsv, hbot, hmono, h5, heq⟩ := hr.locality Sig
    refine ⟨g, σ, hanti, hsv, hbot, hmono, h5, fun d' => ?_⟩
    have h := heq ((rowEquiv Sig).symm d')
    dsimp only at h ⊢
    have hd : rowEquiv Sig ((rowEquiv Sig).symm d') = d' := Equiv.apply_symm_apply _ _
    have hincl : e.symm (CellScheme.below.incl (e Sig) d') =
        CellScheme.below.incl Sig ((rowEquiv Sig).symm d') := by
      have := hrow_incl Sig ((rowEquiv Sig).symm d')
      rw [hd] at this
      rw [this, Equiv.symm_apply_apply]
    have hgr : D'.grade d'.1 = D.grade ((rowEquiv Sig).symm d').1 := by
      unfold CellScheme.grade
      rw [← hrow_cell Sig ((rowEquiv Sig).symm d'), hd]
    have hE : sem'.E (e Sig).1 d' = sem.E Sig.1 ((rowEquiv Sig).symm d') := by
      rw [← hrows Sig ((rowEquiv Sig).symm d'), hd]
    rw [hincl, Equiv.symm_apply_apply, hE, hgr]
    exact h
  availability Sig' Xi₀' hscope hgrade := by
    obtain ⟨Sig, rfl⟩ := e.surjective Sig'
    obtain ⟨Xi₀, rfl⟩ := e.surjective Xi₀'
    obtain ⟨Xi, hXi, hle⟩ := hr.availability Sig Xi₀
      (by unfold CellScheme.scope at hscope ⊢; rw [hcell, hcell] at hscope; exact hscope)
      (by unfold CellScheme.grade at hgrade ⊢; rw [hcell, hcell] at hgrade; exact hgrade)
    refine ⟨e Xi, by rw [hcell, hcell, hXi], ?_⟩
    rw [Equiv.symm_apply_apply, Equiv.symm_apply_apply]
    exact hle

/-! ## The scheme -/

namespace CellScheme

section Scheme

variable (D₀ : CellScheme A) {N : ℕ} (level : Fin N → ℕ)
  (hlevel : ∀ j, (A, level j) ∈ Plan.gradedPlan D₀.plan)

/-- **Adding full-scope cells**: the old cells (indices `Fin.castAdd`) followed by one cell per
`j : Fin N` at the graded index `(A, level j)` (indices `Fin.natAdd`), on the same plan. -/
noncomputable def addFull : CellScheme A where
  plan := D₀.plan
  isPlan := D₀.isPlan
  card := D₀.card + N
  cell := Fin.append D₀.cell fun j => (A, level j)
  cell_mem i := by
    induction i using Fin.addCases with
    | left i => rw [Fin.append_left]; exact D₀.cell_mem i
    | right j => rw [Fin.append_right]; exact hlevel _

end Scheme

namespace addFull

variable {D₀ : CellScheme A} {N : ℕ} {level : Fin N → ℕ}
  (hlevel : ∀ j, (A, level j) ∈ Plan.gradedPlan D₀.plan)

/-- An old cell. -/
def old (i : Cell D₀) : Cell (addFull D₀ level hlevel) := Fin.castAdd N i

/-- A new cell. -/
def new (j : Fin N) : Cell (addFull D₀ level hlevel) := Fin.natAdd D₀.card j

@[simp] theorem cell_old (i : Cell D₀) :
    (addFull D₀ level hlevel).cell (old hlevel i) = D₀.cell i :=
  Fin.append_left D₀.cell (fun j => (A, level j)) i

@[simp] theorem cell_new (j : Fin N) :
    (addFull D₀ level hlevel).cell (new hlevel j) = (A, level j) :=
  Fin.append_right D₀.cell (fun j => (A, level j)) j

theorem scope_old (i : Cell D₀) : (addFull D₀ level hlevel).scope (old hlevel i) = D₀.scope i :=
  congrArg Prod.fst (cell_old hlevel i)

theorem grade_old (i : Cell D₀) : (addFull D₀ level hlevel).grade (old hlevel i) = D₀.grade i :=
  congrArg Prod.snd (cell_old hlevel i)

theorem scope_new (j : Fin N) : (addFull D₀ level hlevel).scope (new hlevel j) = A :=
  congrArg Prod.fst (cell_new hlevel j)

theorem grade_new (j : Fin N) : (addFull D₀ level hlevel).grade (new hlevel j) = level j :=
  congrArg Prod.snd (cell_new hlevel j)

theorem old_injective : Function.Injective (old hlevel) :=
  fun a b h => Fin.ext (by simpa [old] using congrArg Fin.val h)

theorem new_injective : Function.Injective (new hlevel) :=
  fun a b h => Fin.ext (by simpa [new] using congrArg Fin.val h)

theorem old_ne_new (i : Cell D₀) (j : Fin N) : old hlevel i ≠ new hlevel j := by
  intro h
  have := congrArg Fin.val h
  simp [old, new] at this
  omega

/-- Every cell is old or new. -/
theorem cases (d : Cell (addFull D₀ level hlevel)) :
    (∃ i, d = old hlevel i) ∨ ∃ j, d = new hlevel j := by
  induction d using Fin.addCases with
  | left i => exact Or.inl ⟨i, rfl⟩
  | right j => exact Or.inr ⟨j, rfl⟩

/-- Below an old cell, every cell is old (all base cells have proper scope). -/
theorem exists_old_of_le (hproper : ∀ i : Cell D₀, D₀.scope i ≠ A) {i : Cell D₀}
    {d : Cell (addFull D₀ level hlevel)}
    (hd : GradedLe ((addFull D₀ level hlevel).cell d)
      ((addFull D₀ level hlevel).cell (old hlevel i))) :
    ∃ j, d = old hlevel j := by
  rcases cases hlevel d with ⟨j, rfl⟩ | ⟨j, rfl⟩
  · exact ⟨j, rfl⟩
  · exfalso
    apply hproper i
    have h := hd.1
    rw [cell_new, cell_old] at h
    exact le_antisymm (D₀.isPlan.subset_of_mem (D₀.scope_mem_plan i)) h

variable (hproper : ∀ i : Cell D₀, D₀.scope i ≠ A)

/-- **The lower set of an old cell** is the old lower set. -/
noncomputable def belowOld (i : Cell D₀) :
    D₀.below (D₀.cell i) ≃
      (addFull D₀ level hlevel).below ((addFull D₀ level hlevel).cell (old hlevel i)) :=
  Equiv.ofBijective (fun d => ⟨old hlevel d.1, by rw [cell_old, cell_old]; exact d.2⟩)
    ⟨fun a b h => Subtype.ext (old_injective hlevel (congrArg Subtype.val h)), fun e => by
      obtain ⟨j, hj⟩ := exists_old_of_le hlevel hproper e.2
      refine ⟨⟨j, ?_⟩, Subtype.ext hj.symm⟩
      have := e.2
      rw [hj, cell_old, cell_old] at this
      exact this⟩

@[simp] theorem belowOld_val (i : Cell D₀) (d : D₀.below (D₀.cell i)) :
    (belowOld hlevel hproper i d).1 = old hlevel d.1 := rfl

/-- The old cells of grade at most `k` and the new cells of level at most `k`. -/
abbrev LowerOf (lv : Fin N → ℕ) (k : ℕ) : Type _ :=
  {d : Cell D₀ // D₀.grade d ≤ k} ⊕ {j : Fin N // lv j ≤ k}

/-- The cells of the lower set of a new cell, from the sum. -/
def newLower (j : Fin N) :
    LowerOf (D₀ := D₀) level (level j) →
      (addFull D₀ level hlevel).below ((addFull D₀ level hlevel).cell (new hlevel j))
  | Sum.inl d => ⟨old hlevel d.1, by
      rw [cell_old, cell_new]
      exact ⟨D₀.isPlan.subset_of_mem (D₀.scope_mem_plan d.1), d.2⟩⟩
  | Sum.inr j' => ⟨new hlevel j'.1, by rw [cell_new, cell_new]; exact ⟨subset_rfl, j'.2⟩⟩

/-- **The lower set of a new cell** of level `k`: the old cells of grade `≤ k` and the new cells of
level `≤ k`. -/
noncomputable def belowNew (j : Fin N) :
    LowerOf (D₀ := D₀) level (level j) ≃
      (addFull D₀ level hlevel).below ((addFull D₀ level hlevel).cell (new hlevel j)) :=
  Equiv.ofBijective (newLower hlevel j)
    ⟨by
      rintro (a | a) (b | b) h
      · exact congrArg Sum.inl (Subtype.ext (old_injective hlevel (congrArg Subtype.val h)))
      · exact absurd (congrArg Subtype.val h) (old_ne_new hlevel _ _)
      · exact absurd (congrArg Subtype.val h).symm (old_ne_new hlevel _ _)
      · exact congrArg Sum.inr (Subtype.ext (new_injective hlevel (congrArg Subtype.val h))),
     fun e => by
      rcases cases hlevel e.1 with ⟨i, hi⟩ | ⟨j', hj'⟩
      · refine ⟨Sum.inl ⟨i, ?_⟩, Subtype.ext hi.symm⟩
        have := e.2.2
        rw [hi, cell_old, cell_new] at this
        exact this
      · refine ⟨Sum.inr ⟨j', ?_⟩, Subtype.ext hj'.symm⟩
        have := e.2.2
        rw [hj', cell_new, cell_new] at this
        exact this⟩

@[simp] theorem belowNew_inl (j : Fin N) (d : {d : Cell D₀ // D₀.grade d ≤ level j}) :
    (belowNew hlevel j (Sum.inl d)).1 = old hlevel d.1 := rfl

@[simp] theorem belowNew_inr (j : Fin N) (j' : {j' : Fin N // level j' ≤ level j}) :
    (belowNew hlevel j (Sum.inr j')).1 = new hlevel j'.1 := rfl

/-- The inverse of `belowOld` on an old cell. -/
theorem belowOld_symm (i b : Cell D₀) (hb : GradedLe (D₀.cell b) (D₀.cell i))
    (h : GradedLe ((addFull D₀ level hlevel).cell (old hlevel b))
      ((addFull D₀ level hlevel).cell (old hlevel i))) :
    (belowOld hlevel hproper i).symm ⟨old hlevel b, h⟩ = ⟨b, hb⟩ :=
  (belowOld hlevel hproper i).symm_apply_eq.mpr (Subtype.ext rfl)

/-- The inverse of `belowNew` on an old cell. -/
theorem belowNew_symm_old (j : Fin N) (b : Cell D₀) (hb : D₀.grade b ≤ level j)
    (h : GradedLe ((addFull D₀ level hlevel).cell (old hlevel b))
      ((addFull D₀ level hlevel).cell (new hlevel j))) :
    (belowNew hlevel j).symm ⟨old hlevel b, h⟩ = Sum.inl ⟨b, hb⟩ :=
  (belowNew hlevel j).symm_apply_eq.mpr (Subtype.ext rfl)

/-- The inverse of `belowNew` on a new cell. -/
theorem belowNew_symm_new (j j' : Fin N) (hj' : level j' ≤ level j)
    (h : GradedLe ((addFull D₀ level hlevel).cell (new hlevel j'))
      ((addFull D₀ level hlevel).cell (new hlevel j))) :
    (belowNew hlevel j).symm ⟨new hlevel j', h⟩ = Sum.inr ⟨j', hj'⟩ :=
  (belowNew hlevel j).symm_apply_eq.mpr (Subtype.ext rfl)

/-- The grade of a cell of the lower set of a new cell, on the sum. -/
def lowerGrade (lv : Fin N → ℕ) (k : ℕ) (x : LowerOf (D₀ := D₀) lv k) : ℕ :=
  Sum.elim (fun d => D₀.grade d.1) (fun j' => lv j'.1) x

theorem grade_belowNew (j : Fin N) (x : LowerOf (D₀ := D₀) level (level j)) :
    (addFull D₀ level hlevel).grade (belowNew hlevel j x).1 = lowerGrade level _ x := by
  rcases x with d | j'
  · rw [belowNew_inl]; exact grade_old hlevel d.1
  · rw [belowNew_inr]; exact grade_new hlevel j'.1

/-! ## The semantics -/

section Sem

variable (sem₀ : Semantics D₀)
  (newRow : (j : Fin N) → LowerOf (D₀ := D₀) level (level j) → ExtOrd)
  (hnew_orderly : ∀ j, IsOrderly (lowerGrade level (level j)) (newRow j))

/-- The rows: the base rows on old cells, the prescribed rows on new cells. -/
noncomputable def rowFun (Sig : Cell (addFull D₀ level hlevel)) :
    (addFull D₀ level hlevel).below ((addFull D₀ level hlevel).cell Sig) → ExtOrd :=
  Fin.addCases (motive := fun Sig =>
      (addFull D₀ level hlevel).below ((addFull D₀ level hlevel).cell Sig) → ExtOrd)
    (fun i d => sem₀.E i ((belowOld hlevel hproper i).symm d))
    (fun j d => newRow j ((belowNew hlevel j).symm d)) Sig

theorem rowFun_old (i : Cell D₀) :
    rowFun hlevel hproper sem₀ newRow (old hlevel i) =
      fun d : (addFull D₀ level hlevel).below ((addFull D₀ level hlevel).cell (old hlevel i)) =>
        sem₀.E i ((belowOld hlevel hproper i).symm d) :=
  by unfold rowFun old; exact Fin.addCases_left i

theorem rowFun_new (j : Fin N) :
    rowFun hlevel hproper sem₀ newRow (new hlevel j) =
      fun d : (addFull D₀ level hlevel).below ((addFull D₀ level hlevel).cell (new hlevel j)) =>
        newRow j ((belowNew hlevel j).symm d) :=
  by unfold rowFun new; exact Fin.addCases_right j

include hnew_orderly in
/-- The semantics on the extended scheme. -/
noncomputable def addFullSem : Semantics (addFull D₀ level hlevel) where
  E := rowFun hlevel hproper sem₀ newRow
  orderly Sig := by
    rcases cases hlevel Sig with ⟨i, rfl⟩ | ⟨j, rfl⟩
    · intro d
      rw [rowFun_old]
      have h := sem₀.orderly i ((belowOld hlevel hproper i).symm d)
      dsimp only at h ⊢
      have hg : (addFull D₀ level hlevel).grade d.1 =
          D₀.grade ((belowOld hlevel hproper i).symm d).1 := by
        conv_lhs => rw [← Equiv.apply_symm_apply (belowOld hlevel hproper i) d]
        rw [belowOld_val]
        exact grade_old hlevel _
      rw [hg]
      exact h
    · intro d
      rw [rowFun_new]
      have h := hnew_orderly j ((belowNew hlevel j).symm d)
      dsimp only at h ⊢
      have hg : (addFull D₀ level hlevel).grade d.1 =
          lowerGrade level (level j) ((belowNew hlevel j).symm d) := by
        conv_lhs => rw [← Equiv.apply_symm_apply (belowNew hlevel j) d]
        exact grade_belowNew hlevel j _
      rw [hg]
      exact h

theorem addFullSem_E_old (i : Cell D₀) (d) :
    (addFullSem hlevel hproper sem₀ newRow hnew_orderly).E (old hlevel i) d =
      sem₀.E i ((belowOld hlevel hproper i).symm d) := by
  change rowFun hlevel hproper sem₀ newRow (old hlevel i) d = _
  rw [rowFun_old]

theorem addFullSem_E_old_apply (i : Cell D₀) (d : D₀.below (D₀.cell i)) :
    (addFullSem hlevel hproper sem₀ newRow hnew_orderly).E (old hlevel i)
      (belowOld hlevel hproper i d) = sem₀.E i d := by
  rw [addFullSem_E_old, Equiv.symm_apply_apply]

theorem addFullSem_E_new (j : Fin N) (d) :
    (addFullSem hlevel hproper sem₀ newRow hnew_orderly).E (new hlevel j) d =
      newRow j ((belowNew hlevel j).symm d) := by
  change rowFun hlevel hproper sem₀ newRow (new hlevel j) d = _
  rw [rowFun_new]

theorem addFullSem_E_new_apply (j : Fin N) (x) :
    (addFullSem hlevel hproper sem₀ newRow hnew_orderly).E (new hlevel j) (belowNew hlevel j x) =
      newRow j x := by
  rw [addFullSem_E_new, Equiv.symm_apply_apply]

/-- **The base rows stay consistent.** -/
theorem respects_old (hcons : sem₀.IsConsistent) (i : Cell D₀) :
    RespectsSemanticsBelow (addFullSem hlevel hproper sem₀ newRow hnew_orderly)
      ((addFull D₀ level hlevel).cell (old hlevel i))
      ((addFullSem hlevel hproper sem₀ newRow hnew_orderly).E (old hlevel i)) := by
  have key := RespectsSemanticsBelow.of_lowerEquiv (sem := sem₀)
    (sem' := addFullSem hlevel hproper sem₀ newRow hnew_orderly) (belowOld hlevel hproper i)
    (fun d => cell_old hlevel d.1) (fun Sig => belowOld hlevel hproper Sig.1)
    (fun Sig d => cell_old hlevel d.1) (fun Sig d => Subtype.ext rfl)
    (fun Sig d => addFullSem_E_old_apply hlevel hproper sem₀ newRow hnew_orderly Sig.1 d) (hcons i)
  convert key using 1
  funext d
  exact addFullSem_E_old hlevel hproper sem₀ newRow hnew_orderly i d

end Sem

end addFull

end CellScheme

end VaughtConjecture.Knight

end

end _Consolidated_009

-- Source: VaughtConjecture.Knight.GradeSplice
section _Consolidated_010

/-! # Splicing a lawful lower section into a bounded upper tail

Only semantic lawfulness and cap agreement enter this operation. It does not
construct a lower section, change rows, or require a decoding witness.
The restoration module retains the original names and adds its raising-map
application.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GradeTailRestoration
open Transform Value ExtOrd
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable {sem : Semantics D} {BJ : Finset ι × ℕ} {j : ℕ}

def lowerIncl (hj : j ≤ BJ.2) (d : D.below (BJ.1, j)) : D.below BJ :=
  ⟨d.1, d.2.trans ⟨Finset.Subset.refl _, hj⟩⟩

def splice (u : D.below BJ → ExtOrd) (v : D.below (BJ.1, j) → ExtOrd)
    (d : D.below BJ) : ExtOrd :=
  if h : D.grade d.1 ≤ j then v ⟨d.1, d.2.1, h⟩ else u d

theorem splice_low (u : D.below BJ → ExtOrd) (v : D.below (BJ.1, j) → ExtOrd)
    (d : D.below BJ) (h : D.grade d.1 ≤ j) :
    splice u v d = v ⟨d.1, d.2.1, h⟩ := dite_eq_left h

theorem splice_high (u : D.below BJ → ExtOrd) (v : D.below (BJ.1, j) → ExtOrd)
    (d : D.below BJ) (h : ¬ D.grade d.1 ≤ j) : splice u v d = u d := dite_eq_right h

/-- Equality at the restoration cap preserves every smaller cap, without
any visibility or source-shortness assumption. -/
theorem cap_below {x y M γ : ExtOrd} (h : min x M = min y M) (hγ : γ ≤ M) :
    min x γ = min y γ := by
  have hh := congrArg (fun z => min z γ) h
  simpa only [min_assoc, min_eq_right hγ] using hh

theorem splice_cap (hj : j ≤ BJ.2) {u : D.below BJ → ExtOrd}
    {v : D.below (BJ.1, j) → ExtOrd} {M : ExtOrd}
    (hag : ∀ d, min (v d) M = min (u (lowerIncl hj d)) M) :
    ∀ d, min (splice u v d) M = min (u d) M := by
  intro d
  by_cases h : D.grade d.1 ≤ j
  · rw [splice_low u v d h]
    exact hag ⟨d.1, d.2.1, h⟩
  · rw [splice_high u v d h]

/-- An actual lower lift can be installed without changing any upper locality
target. Availability stays inside the actual target: witnesses have the same
grade as the requester, and therefore stay on the same side of the splice. -/
theorem splice_respects (hj : j ≤ BJ.2) {u : D.below BJ → ExtOrd}
    {v : D.below (BJ.1, j) → ExtOrd} {M : ExtOrd}
    (hu : RespectsSemanticsBelow sem BJ u)
    (hv : RespectsSemanticsBelow sem (BJ.1, j) v)
    (hbound : ∀ d, j < D.grade d.1 → u d ≤ M)
    (hag : ∀ d, min (v d) M = min (u (lowerIncl hj d)) M) :
    RespectsSemanticsBelow sem BJ (splice u v) where
  orderly d := by
    by_cases h : D.grade d.1 ≤ j
    · rw [splice_low u v d h]
      exact hv.orderly ⟨d.1, d.2.1, h⟩
    · rw [splice_high u v d h]
      exact hu.orderly d
  locality c := by
    by_cases h : D.grade c.1 ≤ j
    · have he : (fun d : D.below (D.cell c.1) =>
          min (splice u v (CellScheme.below.incl c d)) (splice u v c)) =
          (fun d => min (v (CellScheme.below.incl (⟨c.1, c.2.1, h⟩ :
            D.below (BJ.1, j)) d)) (v ⟨c.1, c.2.1, h⟩)) := by
        funext d
        rw [splice_low u v c h,
          splice_low u v (CellScheme.below.incl c d) (d.2.2.trans h)]
        rfl
      rw [he]
      exact hv.locality ⟨c.1, c.2.1, h⟩
    · have he : (fun d : D.below (D.cell c.1) =>
          min (splice u v (CellScheme.below.incl c d)) (splice u v c)) =
          (fun d => min (u (CellScheme.below.incl c d)) (u c)) := by
        funext d
        rw [splice_high u v c h]
        exact cap_below (splice_cap hj hag _) (hbound c (not_le.mp h))
      rw [he]
      exact hu.locality c
  availability d c hs hg := by
    by_cases h : D.grade d.1 ≤ j
    · have hc : D.grade c.1 ≤ j := hg ▸ h
      obtain ⟨w, hw, hdw⟩ := hv.availability ⟨d.1, d.2.1, h⟩ ⟨c.1, c.2.1, hc⟩ hs hg
      refine ⟨lowerIncl hj w, hw, ?_⟩
      rw [splice_low u v d h, splice_low u v (lowerIncl hj w) w.2.2]
      exact hdw
    · obtain ⟨w, hw, hdw⟩ := hu.availability d c hs hg
      have hwj : ¬ D.grade w.1 ≤ j := by
        have hwg := congrArg Prod.snd hw
        change D.grade w.1 = D.grade c.1 at hwg
        simpa only [hwg, ← hg] using h
      refine ⟨w, hw, ?_⟩
      rw [splice_high u v d h, splice_high u v w hwj]
      exact hdw

end
end VaughtConjecture.Knight.GradeTailRestoration

end

end _Consolidated_010

-- Source: VaughtConjecture.Knight.SemScheme
section _Consolidated_011

/-! # Knight's domains with their associated semantics: bountiful, complete, coded

Knight's Def. 2.6.1 (a *domain* on `P̂`) is a finite set of cells
`⟨B, j, P↾B, D, E, ⌜Ξ⌝⟩` from which the semantics `E` is **recoverable** (the coding described
after Def. 2.6.2, Prop. 2.6.3(2)); Knight-VC's `Sem.Domain` kept cells bare and the semantics a
free field, so
"associated semantics" became a model-relative `Prop` there and §2.6 was never formalized
(KVC-d11).  The faithful, coding-free rendering (#88) is to let the **scheme own its rows**:

* `Semantics.IsBountiful` (Def. 2.5.14), `CellScheme.IsComplete` (Def. 2.5.15) and
  `Semantics.IsCoded` (the coding convention of Lemma 2.5.13) are the three properties of
  the associated semantics;
* `SemScheme n` is a *domain with its associated semantics* (Def. 2.6.1) in record form: a
  cell scheme over `Fin n` together with coded, consistent, bountiful rows, the scheme
  complete.  Association is by representation, not by the paper's coding theorem: a cell is
  carried *dependently* with its scheme (`Cell D` is indexed by `D : SemScheme n`), so the pair
  `(D, Ξ)` determines `E`; a bare cell index does **not** decode its scheme.  This replaces
  Prop. 2.6.3(2) by a representation change rather than proving it literally, and there is no
  separate `D_A`.  The codes `⌜Ξ⌝` are therefore unnecessary.  The disjointness clause
  Prop. 2.6.3(6) (cells of two domains are disjoint outside their overlap) is *inapplicable* to
  indexed cell types — literal intersection of `Cell D` and `Cell D'` has no meaning — and its
  mathematical role (well-defined unions of domains) must be discharged by explicit overlap /
  amalgamation maps when amalgams are constructed (#41);
* `Countable (SemScheme n)` (Prop. 2.6.3(4)) comes from countably many coded schemes — a
  `SemScheme` injects into `Σ D, (Sig : Cell D) → D.below (D.cell Sig) → codedLabels`, with
  `codedLabels = {⊥} ∪ {ofOrd (ω·i + j)}` countable — and **not** from any stage bound;
* `SemScheme.restrictFace` (Prop. 2.6.3(3)/(5), horizontal restriction): the restricted
  scheme is isomorphic to the original on every lower set `below ⟨B,j⟩` with `B ⊆ range f`
  (`CellScheme.restrictFace.belowEquiv`), and all four properties are statements about
  lower sets, so they transport along that isomorphism
  (`RespectsSemanticsBelow.restrictFace` / `.of_restrictFace`).

This is PR 1 of #88; the faithful stage types over `SemScheme` are PR 2.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open VaughtConjecture.AmalgamationPlan

open Transform Value ExtOrd

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}

/-! ### Lower sets: the inclusion along the graded preorder -/

/-- The inclusion of lower sets along the graded preorder: `D.below X ⊆ D.below Y` when
`X ≤ Y` (the paper's `D⟨C,i⟩ ⊆ D⟨B,j⟩` for `⟨C,i⟩ ≤ ⟨B,j⟩`). -/
def CellScheme.below.mono {X Y : Finset ι × ℕ} (h : GradedLe X Y) (d : D.below X) :
    D.below Y :=
  ⟨d.1, d.2.trans h⟩

@[simp] theorem CellScheme.below.mono_val {X Y : Finset ι × ℕ} (h : GradedLe X Y)
    (d : D.below X) : (CellScheme.below.mono (D := D) h d).1 = d.1 := rfl

/-- **Restriction of respect**: a labelling respecting the restricted semantics `E⟨B,j⟩` restricts
along `D⟨C,i⟩ ⊆ D⟨B,j⟩` to one respecting `E⟨C,i⟩`.  Availability restricts because the ambient
witness has exactly the graded index of the request, hence lies in the smaller lower set. -/
theorem RespectsSemanticsBelow.mono {sem : Semantics D} {CI BJ : Finset ι × ℕ} (h : GradedLe CI BJ)
    {q : D.below BJ → ExtOrd} (hq : RespectsSemanticsBelow sem BJ q) :
    RespectsSemanticsBelow sem CI (fun d => q (CellScheme.below.mono h d)) where
  orderly d := hq.orderly (CellScheme.below.mono h d)
  locality d := hq.locality (CellScheme.below.mono h d)
  availability Sig Xi₀ hs hg := by
    obtain ⟨Xi, he, hv⟩ :=
      hq.availability (CellScheme.below.mono h Sig) (CellScheme.below.mono h Xi₀) hs hg
    have hm : GradedLe (D.cell Xi.1) CI := by rw [he]; exact Xi₀.2
    exact ⟨⟨Xi.1, hm⟩, he, hv⟩

/-! ### Bountiful, complete, coded -/

/-- A semantics is **bountiful** (Knight, Def. 2.5.14; stated for a consistent semantics):
whenever `⟨C,i⟩ ≺ ⟨B,j⟩` in `P̂`, `p` is a labelling of `D⟨C,i⟩` respecting `E⟨C,i⟩`, `q` a
labelling of `D⟨B,j⟩` respecting `E⟨B,j⟩`, `γ` a label with `γ = γ ⊔⁺_j j`, and
`(q ∧ γ) ↾ D⟨C,i⟩ = p ∧ γ`, then there is `q'` on `D⟨B,j⟩` respecting `E⟨B,j⟩` with
`q' ∧ γ = q ∧ γ` and `q' ↾ D⟨C,i⟩ = p`.  Here `D⟨B,j⟩ = D.below BJ`, the inclusion is
`below.mono`, respect of `E⟨B,j⟩` is `RespectsSemanticsBelow`, and `∧ γ` is the pointwise
`min · γ`; the pairs range over the graded plan `P̂`. -/
def Semantics.IsBountiful (sem : Semantics D) : Prop :=
  ∀ (CI BJ : Finset ι × ℕ), CI ∈ Plan.gradedPlan D.plan → BJ ∈ Plan.gradedPlan D.plan →
    (h : GradedLe CI BJ) → CI ≠ BJ →
    ∀ (p : D.below CI → ExtOrd) (q : D.below BJ → ExtOrd) (γ : ExtOrd),
      RespectsSemanticsBelow sem CI p → RespectsSemanticsBelow sem BJ q →
      extVisibilityReplace γ BJ.2 BJ.2 = γ →
      (∀ d : D.below CI, min (q (CellScheme.below.mono h d)) γ = min (p d) γ) →
      ∃ q' : D.below BJ → ExtOrd, RespectsSemanticsBelow sem BJ q' ∧
        (∀ d : D.below BJ, min (q' d) γ = min (q d) γ) ∧
        (∀ d : D.below CI, q' (CellScheme.below.mono h d) = p d)

/-- A cell scheme is **complete** (Knight, Def. 2.5.15): every graded pair `⟨B,j⟩ ∈ P̂` is
the graded index of some cell (`D^{B,j} ≠ ∅`). -/
def CellScheme.IsComplete (D : CellScheme A) : Prop :=
  ∀ BJ ∈ Plan.gradedPlan D.plan, ∃ d : Cell D, D.cell d = BJ

/-- A label is **coded at grade `k`** (the coding convention of Knight, Lemma 2.5.13 /
Def. 2.6): it is `⊥` or an ordinal `ω·i + j` with `j ≤ k + 1` (no `⊤`). -/
def ExtOrd.IsCodedLabel (k : ℕ) (x : ExtOrd) : Prop :=
  x = ⊥ ∨ ∃ i j : ℕ, j ≤ k + 1 ∧ x = ofOrd (Ordinal.omega0 * i + j)

/-- The set of all coded labels (at any grade): `⊥` and the ordinals `ω·i + j`. -/
def ExtOrd.codedLabels : Set ExtOrd :=
  insert ⊥ (Set.range fun ij : ℕ × ℕ => ofOrd (Ordinal.omega0 * ij.1 + ij.2))

theorem ExtOrd.codedLabels_countable : ExtOrd.codedLabels.Countable :=
  (Set.countable_range _).insert _

theorem ExtOrd.IsCodedLabel.mem_codedLabels {k : ℕ} {x : ExtOrd} (h : IsCodedLabel k x) :
    x ∈ codedLabels := by
  rcases h with rfl | ⟨i, j, -, rfl⟩
  · exact Set.mem_insert _ _
  · exact Set.mem_insert_of_mem _ ⟨(i, j), rfl⟩

/-- A semantics is **coded** (Knight, Lemma 2.5.13: "if `a(Σ) = k`, the range of `E(Σ)` is
contained in `{−∞} ∪ {ωi + j : i ∈ ω, 0 ≤ j ≤ k+1}`"): every value of the row of a cell `Sig`
is a coded label at the grade of `Sig`. -/
def Semantics.IsCoded (sem : Semantics D) : Prop :=
  ∀ (Sig : Cell D) (d : D.below (D.cell Sig)), ExtOrd.IsCodedLabel (D.grade Sig) (sem.E Sig d)

/-! ### Domains with their associated semantics -/

/-- A *domain with its associated semantics* (Knight, Def. 2.6.1) in record form: a cell
scheme over `Fin n` that **owns its rows** — coded (Lemma 2.5.13), consistent (Def. 2.5.12),
bountiful (Def. 2.5.14), the scheme complete (Def. 2.5.15).  Association is by representation
(the semantics is a field of the scheme, and a cell is carried dependently with its scheme),
not by the paper's literal coding theorem Prop. 2.6.3(2).  Only the empty scheme is constructed
in this file (`emptyType` at arity 0, `Knight.Type`); positive-arity domains (mute domains and
their one-point extension, `SemScheme.nonempty`) are in `Knight.Domain` (#41 (1/3)), amalgams
are not on the runway (#41 PR 2 is the fixed-domain coface experiment; the non-mute domain
producer is #106).  Inhabitants of `S α n` at every arity and limit stage are `StageType.nonempty`
(`Knight.Domain`). -/
structure SemScheme (n : ℕ) where
  /-- The cell scheme. -/
  scheme : CellScheme (ι := Fin n) Finset.univ
  /-- The associated semantics: the rows of the scheme. -/
  rows : Semantics scheme
  /-- The rows are coded (Lemma 2.5.13). -/
  rows_coded : rows.IsCoded
  /-- The rows are consistent (Def. 2.5.12). -/
  consistent : rows.IsConsistent
  /-- The rows are bountiful (Def. 2.5.14). -/
  bountiful : rows.IsBountiful
  /-- The scheme is complete (Def. 2.5.15). -/
  complete : scheme.IsComplete

namespace SemScheme

variable {n : ℕ}

/-- Extensionality: two domains are equal when their schemes and rows agree (`rows` depends
on `scheme`, hence `HEq`); the `Prop` fields follow by proof irrelevance. -/
@[ext]
theorem ext {D₁ D₂ : SemScheme n} (h_scheme : D₁.scheme = D₂.scheme)
    (h_rows : HEq D₁.rows D₂.rows) : D₁ = D₂ := by
  obtain ⟨s₁, r₁, _, _, _, _⟩ := D₁
  obtain ⟨s₂, r₂, _, _, _, _⟩ := D₂
  subst h_scheme
  obtain rfl := eq_of_heq h_rows
  rfl

/-- There are countably many domains with associated semantics (Knight, Prop. 2.6.3(4)):
a domain is its (countable, `CellScheme.countable_fin`) scheme together with finitely many
row values in the countable set of coded labels (`ExtOrd.codedLabels_countable`).  No stage
bound is involved. -/
instance countable : Countable (SemScheme n) := by
  have := ExtOrd.codedLabels_countable.to_subtype
  let g : SemScheme n → Σ D : CellScheme (ι := Fin n) Finset.univ,
      (Sig : Cell D) → D.below (D.cell Sig) → ExtOrd.codedLabels :=
    fun X => ⟨X.scheme, fun Sig d => ⟨X.rows.E Sig d, (X.rows_coded Sig d).mem_codedLabels⟩⟩
  have hinj : Function.Injective g := by
    rintro ⟨s₁, r₁, _, _, _, _⟩ ⟨s₂, r₂, _, _, _, _⟩ h
    obtain rfl : s₁ = s₂ := congrArg Sigma.fst h
    rw [Sigma.mk.injEq, heq_eq_eq] at h
    obtain rfl : r₁ = r₂ := Semantics.ext
      (funext fun Sig => funext fun d => congrArg Subtype.val (congrFun (congrFun h.2 Sig) d))
    rfl
  exact hinj.countable

end SemScheme

/-! ### Transport along face restriction

For `D` a scheme on `Fin n`, `f : Fin m ↪ Fin n` with visible range, and `D' := D.restrictFace
f hr`: a graded pair `BJ' = (B', j)` of `Fin m` pushes forward to `(f[B'], j)`, and the lower
set `D'.below BJ'` is in bijection with `D.below (f[B'], j)` via `toCell` — every cell of `D`
below `(f[B'], j)` has scope inside `f[B'] ⊆ range f`, hence is visible.  Respect of the
restricted semantics transports both ways along this bijection. -/

namespace CellScheme.restrictFace

variable {m n : ℕ} (D : CellScheme (ι := Fin n) Finset.univ) (f : Fin m ↪ Fin n)
  (hr : Finset.univ.image f ∈ D.plan)

/-- The push-forward of a graded pair of `Fin m` along `f`: `(B', j) ↦ (f[B'], j)`. -/
def pushGraded (BJ' : Finset (Fin m) × ℕ) : Finset (Fin n) × ℕ := (BJ'.1.image f, BJ'.2)

theorem pushGraded_injective : Function.Injective (pushGraded f) := by
  rintro ⟨B, j⟩ ⟨C, k⟩ h
  simp only [pushGraded, Prod.mk.injEq] at h
  obtain ⟨hB, rfl⟩ := h
  rw [Finset.image_injective f.injective hB]

theorem gradedLe_pushGraded_iff {X Y : Finset (Fin m) × ℕ} :
    GradedLe (pushGraded f X) (pushGraded f Y) ↔ GradedLe X Y := by
  simp only [GradedLe, pushGraded, Finset.image_subset_image_iff f.injective]

/-- The graded index of a restricted cell pushes forward to that of the underlying cell. -/
theorem pushGraded_cell (i : Cell (D.restrictFace f hr)) :
    pushGraded f ((D.restrictFace f hr).cell i) = D.cell (toCell D f hr i) :=
  Prod.ext (image_scope_restrictFace D f hr i) rfl

/-- Membership in the graded plan of the restriction: `BJ' ∈ P̂'` iff its push-forward is
in `P̂`. -/
theorem mem_gradedPlan_restrictFace {BJ' : Finset (Fin m) × ℕ} :
    BJ' ∈ Plan.gradedPlan (D.restrictFace f hr).plan ↔
      pushGraded f BJ' ∈ Plan.gradedPlan D.plan := by
  simp only [Plan.mem_gradedPlan, Plan.MemGraded, pushGraded, mem_restrictFace_plan,
    Finset.card_image_of_injective _ f.injective]

/-- A restricted cell lies below `BJ'` iff its underlying cell lies below the push-forward
of `BJ'`. -/
theorem gradedLe_cell_pushGraded_iff {BJ' : Finset (Fin m) × ℕ}
    (i : Cell (D.restrictFace f hr)) :
    GradedLe ((D.restrictFace f hr).cell i) BJ' ↔
      GradedLe (D.cell (toCell D f hr i)) (pushGraded f BJ') := by
  rw [← pushGraded_cell, gradedLe_pushGraded_iff]

variable {BJ' : Finset (Fin m) × ℕ} {BJ : Finset (Fin n) × ℕ}

/-- The lower set below `BJ'` in the restriction maps into the lower set below the
push-forward `BJ` of `BJ'` in `D`, by the cell map `toCell` (the general form of `belowMap`;
the target index is any `BJ` propositionally equal to the push-forward, so that `belowMap`
itself is the instance `BJ = D.cell (toCell Sig)`, `pushGraded_cell`). -/
noncomputable def belowMapGraded (hBJ : pushGraded f BJ' = BJ)
    (d : (D.restrictFace f hr).below BJ') : D.below BJ :=
  ⟨toCell D f hr d.1, hBJ ▸ (gradedLe_cell_pushGraded_iff D f hr d.1).mp d.2⟩

@[simp] theorem belowMapGraded_val (hBJ : pushGraded f BJ' = BJ)
    (d : (D.restrictFace f hr).below BJ') :
    (belowMapGraded D f hr hBJ d).1 = toCell D f hr d.1 := rfl

theorem belowMapGraded_injective (hBJ : pushGraded f BJ' = BJ) :
    Function.Injective (belowMapGraded D f hr hBJ) := fun a b h => by
  have h' := congrArg Subtype.val h
  simp only [belowMapGraded_val] at h'
  exact Subtype.ext (toCell_injective D f hr h')

/-- Every cell of `D` below `(f[B'], j)` is visible, hence comes from a restricted cell below
`BJ'`. -/
theorem belowMapGraded_surjective (hBJ : pushGraded f BJ' = BJ) :
    Function.Surjective (belowMapGraded D f hr hBJ) := by
  subst hBJ
  rintro ⟨e, he⟩
  have hvis : D.scope e ⊆ Finset.univ.image f :=
    he.1.trans (Finset.image_subset_image (Finset.subset_univ _))
  obtain ⟨i, rfl⟩ := exists_toCell_eq D f hr hvis
  exact ⟨⟨i, (gradedLe_cell_pushGraded_iff D f hr i).mpr he⟩, rfl⟩

theorem belowMapGraded_bijective (hBJ : pushGraded f BJ' = BJ) :
    Function.Bijective (belowMapGraded D f hr hBJ) :=
  ⟨belowMapGraded_injective D f hr hBJ, belowMapGraded_surjective D f hr hBJ⟩

/-- The lower set below `BJ'` in the restriction is **in bijection** with the lower set
below its push-forward `(f[B'], j)` in `D` (Prop. 2.6.3(3): the restriction is isomorphic to
the original on every `D⟨B,j⟩` with `B ⊆ range f`).  The forward map is `toCell` on
underlying cells; at `BJ = D.cell (toCell Sig)` (`pushGraded_cell`) it is `belowMap`. -/
noncomputable def belowEquiv (hBJ : pushGraded f BJ' = BJ) :
    (D.restrictFace f hr).below BJ' ≃ D.below BJ :=
  Equiv.ofBijective _ (belowMapGraded_bijective D f hr hBJ)

@[simp] theorem belowEquiv_apply_val (hBJ : pushGraded f BJ' = BJ)
    (d : (D.restrictFace f hr).below BJ') :
    (belowEquiv D f hr hBJ d).1 = toCell D f hr d.1 := rfl

/-- `belowMap` is the bijection `belowEquiv` at the index of the underlying cell. -/
theorem belowMap_eq_belowEquiv (Sig : Cell (D.restrictFace f hr)) :
    belowMap D f hr Sig = belowEquiv D f hr (pushGraded_cell D f hr Sig) := rfl

/-- `belowMap` is bijective (the cell-level form of `belowMapGraded_bijective`). -/
theorem belowMap_bijective (Sig : Cell (D.restrictFace f hr)) :
    Function.Bijective (belowMap D f hr Sig) :=
  belowMapGraded_bijective D f hr (pushGraded_cell D f hr Sig)

theorem toCell_belowEquiv_symm_val (hBJ : pushGraded f BJ' = BJ) (e : D.below BJ) :
    toCell D f hr ((belowEquiv D f hr hBJ).symm e).1 = e.1 :=
  congrArg Subtype.val ((belowEquiv D f hr hBJ).apply_symm_apply e)

theorem belowEquiv_symm_mk (hBJ : pushGraded f BJ' = BJ) (c : Cell (D.restrictFace f hr))
    (hc : GradedLe (D.cell (toCell D f hr c)) BJ) :
    (belowEquiv D f hr hBJ).symm ⟨toCell D f hr c, hc⟩ =
      ⟨c, (gradedLe_cell_pushGraded_iff D f hr c).mpr (hBJ ▸ hc)⟩ :=
  (belowEquiv D f hr hBJ).symm_apply_eq.mpr rfl

/-- The bijections commute with the inclusions of lower sets. -/
theorem belowEquiv_mono {X Y : Finset (Fin m) × ℕ} (h : GradedLe X Y)
    (d : (D.restrictFace f hr).below X) :
    belowEquiv D f hr (BJ' := Y) rfl (CellScheme.below.mono h d) =
      CellScheme.below.mono ((gradedLe_pushGraded_iff f).mpr h)
        (belowEquiv D f hr (BJ' := X) rfl d) :=
  rfl

theorem belowEquiv_symm_mono {X Y : Finset (Fin m) × ℕ} (h : GradedLe X Y)
    (e : D.below (pushGraded f X)) :
    (belowEquiv D f hr (BJ' := Y) rfl).symm
        (CellScheme.below.mono ((gradedLe_pushGraded_iff f).mpr h) e) =
      CellScheme.below.mono h ((belowEquiv D f hr (BJ' := X) rfl).symm e) := by
  apply (belowEquiv D f hr (BJ' := Y) rfl).injective
  rw [Equiv.apply_symm_apply, belowEquiv_mono, Equiv.apply_symm_apply]

end CellScheme.restrictFace

section RestrictFace

open CellScheme.restrictFace

variable {m n : ℕ} {D : CellScheme (ι := Fin n) Finset.univ} {f : Fin m ↪ Fin n}
  {hr : Finset.univ.image f ∈ D.plan} {BJ' : Finset (Fin m) × ℕ} {BJ : Finset (Fin n) × ℕ}

/-- Respect of the restricted semantics `E⟨B,j⟩` transports **from `D` to the restriction**
along `belowEquiv`: if `r` on `D.below (f[B'], j)` respects `sem` there, then `r ∘ belowEquiv`
on `D'.below BJ'` respects `sem.restrictFace f hr` there.  Orderliness and locality are read
off the underlying cells (`TransformsTo.reindex` along `belowMap`); the availability witness
is pulled back through the bijection. -/
theorem RespectsSemanticsBelow.restrictFace {sem : Semantics D} (hBJ : pushGraded f BJ' = BJ)
    {r : D.below BJ → ExtOrd} (h : RespectsSemanticsBelow sem BJ r) :
    RespectsSemanticsBelow (sem.restrictFace f hr) BJ' (r ∘ belowEquiv D f hr hBJ) where
  orderly d := h.orderly (belowEquiv D f hr hBJ d)
  locality Sig := (h.locality (belowEquiv D f hr hBJ Sig)).reindex (belowMap D f hr Sig.1)
  availability Sig Xi₀ hscope hgrade := by
    have hscope' : D.scope (toCell D f hr Sig.1) ⊆ D.scope (toCell D f hr Xi₀.1) := by
      rw [← image_scope_restrictFace D f hr Sig.1, ← image_scope_restrictFace D f hr Xi₀.1]
      exact Finset.image_subset_image hscope
    obtain ⟨Xi', hcell, hle⟩ :=
      h.availability (belowEquiv D f hr hBJ Sig) (belowEquiv D f hr hBJ Xi₀) hscope' hgrade
    refine ⟨(belowEquiv D f hr hBJ).symm Xi', ?_, ?_⟩
    · rw [cell_eq, cell_eq]
      apply CellScheme.pullCell_congr
      rw [toCell_belowEquiv_symm_val]
      exact hcell
    · simpa only [Function.comp_apply, Equiv.apply_symm_apply] using hle

/-- Respect of the restricted semantics `E⟨B,j⟩` transports **from the restriction to `D`**
along `belowEquiv`: if `r'` on `D'.below BJ'` respects `sem.restrictFace f hr` there, then
`r' ∘ (belowEquiv).symm` on `D.below (f[B'], j)` respects `sem` there.  Locality at a cell
`Sig = toCell c` of `D` is locality at `c` in the restriction, reindexed along the inverse
bijection `D.below (cell (toCell c)) ≃ D'.below (cell c)`. -/
theorem RespectsSemanticsBelow.of_restrictFace {sem : Semantics D} (hBJ : pushGraded f BJ' = BJ)
    {r' : (D.restrictFace f hr).below BJ' → ExtOrd}
    (h : RespectsSemanticsBelow (sem.restrictFace f hr) BJ' r') :
    RespectsSemanticsBelow sem BJ (r' ∘ (belowEquiv D f hr hBJ).symm) where
  orderly e := by
    simpa only [Function.comp_apply, grade_restrictFace, toCell_belowEquiv_symm_val] using
      h.orderly ((belowEquiv D f hr hBJ).symm e)
  locality := by
    rintro ⟨s, hs⟩
    -- the cell `s` is visible: write it as `toCell c`
    have hvis : D.scope s ⊆ Finset.univ.image f := by
      subst hBJ
      exact hs.1.trans (Finset.image_subset_image (Finset.subset_univ _))
    obtain ⟨c, rfl⟩ := exists_toCell_eq D f hr hvis
    have hcB : GradedLe ((D.restrictFace f hr).cell c) BJ' :=
      (gradedLe_cell_pushGraded_iff D f hr c).mpr (hBJ ▸ hs)
    have hψ : (belowEquiv D f hr hBJ).symm ⟨toCell D f hr c, hs⟩ = ⟨c, hcB⟩ :=
      belowEquiv_symm_mk D f hr hBJ c hs
    -- the inverse bijection below `toCell c`
    set ψc := (belowEquiv D f hr (pushGraded_cell D f hr c)).symm with hψc
    have key := (h.locality ⟨c, hcB⟩).reindex ψc
    have h1 : ((fun d : (D.restrictFace f hr).below ((D.restrictFace f hr).cell c) =>
          (D.restrictFace f hr).grade d.1) ∘ ψc) =
        fun d : D.below (D.cell (toCell D f hr c)) => D.grade d.1 := by
      funext d
      simp only [Function.comp_apply, grade_restrictFace, hψc, toCell_belowEquiv_symm_val]
    have h2 : ((sem.restrictFace f hr).E c ∘ ψc) = sem.E (toCell D f hr c) := by
      funext d
      simp only [Function.comp_apply, Semantics.restrictFace_E, belowMap_eq_belowEquiv, hψc,
        Equiv.apply_symm_apply]
    have h3 : ((fun d => min (r' (CellScheme.below.incl ⟨c, hcB⟩ d)) (r' ⟨c, hcB⟩)) ∘ ψc) =
        fun d : D.below (D.cell (toCell D f hr c)) =>
          min ((r' ∘ (belowEquiv D f hr hBJ).symm)
              (CellScheme.below.incl ⟨toCell D f hr c, hs⟩ d))
            ((r' ∘ (belowEquiv D f hr hBJ).symm) ⟨toCell D f hr c, hs⟩) := by
      funext d
      have e1 : (belowEquiv D f hr hBJ).symm (CellScheme.below.incl ⟨toCell D f hr c, hs⟩ d) =
          CellScheme.below.incl ⟨c, hcB⟩ (ψc d) := by
        apply (belowEquiv D f hr hBJ).injective
        rw [Equiv.apply_symm_apply]
        apply Subtype.ext
        show d.1 = toCell D f hr (ψc d).1
        rw [hψc, toCell_belowEquiv_symm_val]
      show min (r' (CellScheme.below.incl ⟨c, hcB⟩ (ψc d))) (r' ⟨c, hcB⟩) =
        min (r' ((belowEquiv D f hr hBJ).symm (CellScheme.below.incl ⟨toCell D f hr c, hs⟩ d)))
          (r' ((belowEquiv D f hr hBJ).symm ⟨toCell D f hr c, hs⟩))
      rw [e1, hψ]
    rwa [h1, h2, h3] at key
  availability Sig Xi₀ hscope hgrade := by
    have hscope' : (D.restrictFace f hr).scope ((belowEquiv D f hr hBJ).symm Sig).1 ⊆
        (D.restrictFace f hr).scope ((belowEquiv D f hr hBJ).symm Xi₀).1 := by
      intro x hx
      simp only [scope_restrictFace, Finset.mem_filter, Finset.mem_univ, true_and,
        toCell_belowEquiv_symm_val] at hx ⊢
      exact hscope hx
    have hgrade' : (D.restrictFace f hr).grade ((belowEquiv D f hr hBJ).symm Sig).1 =
        (D.restrictFace f hr).grade ((belowEquiv D f hr hBJ).symm Xi₀).1 := by
      simp only [grade_restrictFace, toCell_belowEquiv_symm_val]
      exact hgrade
    obtain ⟨Xi', hcell, hle⟩ := h.availability _ _ hscope' hgrade'
    refine ⟨belowEquiv D f hr hBJ Xi', ?_, ?_⟩
    · rw [belowEquiv_apply_val, ← pushGraded_cell, hcell, pushGraded_cell,
        toCell_belowEquiv_symm_val]
    · simpa only [Function.comp_apply, Equiv.symm_apply_apply] using hle

end RestrictFace

/-! ### Face restriction of a domain with its associated semantics -/

namespace SemScheme

open CellScheme.restrictFace

variable {m n : ℕ}

/-- Horizontal restriction of a domain with its associated semantics to a visible face
(Knight, Prop. 2.6.3(3)/(5); Def. 3.1.5): the face restriction of the scheme with the rows
read at the underlying visible cells (`Semantics.restrictFace`).  Coding is read off the
underlying cells (grades are preserved); completeness lifts a graded pair through
`pushGraded` and `exists_toCell_eq`; consistency and bountifulness are statements about lower
sets and transport along the bijections `belowEquiv`
(`RespectsSemanticsBelow.restrictFace` / `.of_restrictFace`). -/
noncomputable def restrictFace (X : SemScheme n) (f : Fin m ↪ Fin n)
    (hr : Finset.univ.image f ∈ X.scheme.plan) : SemScheme m where
  scheme := X.scheme.restrictFace f hr
  rows := X.rows.restrictFace f hr
  rows_coded Sig d := X.rows_coded (toCell X.scheme f hr Sig) (belowMap X.scheme f hr Sig d)
  consistent Sig :=
    (X.consistent (toCell X.scheme f hr Sig)).restrictFace (pushGraded_cell X.scheme f hr Sig)
  bountiful CI' BJ' hCI' hBJ' h hne p' q' γ hp' hq' hγ hagree := by
    obtain ⟨q₀, hq₀, hq₀γ, hq₀p⟩ := X.bountiful (pushGraded f CI') (pushGraded f BJ')
      ((mem_gradedPlan_restrictFace X.scheme f hr).mp hCI')
      ((mem_gradedPlan_restrictFace X.scheme f hr).mp hBJ')
      ((gradedLe_pushGraded_iff f).mpr h) (fun e => hne (pushGraded_injective f e))
      (p' ∘ (belowEquiv X.scheme f hr rfl).symm) (q' ∘ (belowEquiv X.scheme f hr rfl).symm) γ
      (hp'.of_restrictFace rfl) (hq'.of_restrictFace rfl) hγ
      (fun e => by
        rw [Function.comp_apply, Function.comp_apply, belowEquiv_symm_mono]
        exact hagree _)
    refine ⟨q₀ ∘ belowEquiv X.scheme f hr rfl, hq₀.restrictFace rfl, fun d => ?_, fun d => ?_⟩
    · rw [Function.comp_apply, hq₀γ, Function.comp_apply, Equiv.symm_apply_apply]
    · rw [Function.comp_apply, belowEquiv_mono, hq₀p, Function.comp_apply,
        Equiv.symm_apply_apply]
  complete BJ' hBJ' := by
    obtain ⟨d, hd⟩ := X.complete _ ((mem_gradedPlan_restrictFace X.scheme f hr).mp hBJ')
    have hvis : X.scheme.scope d ⊆ Finset.univ.image f := by
      change (X.scheme.cell d).1 ⊆ _
      rw [hd]
      exact Finset.image_subset_image (Finset.subset_univ _)
    obtain ⟨i, rfl⟩ := exists_toCell_eq X.scheme f hr hvis
    exact ⟨i, pushGraded_injective f ((pushGraded_cell X.scheme f hr i).trans hd)⟩

@[simp] theorem restrictFace_scheme (X : SemScheme n) (f : Fin m ↪ Fin n)
    (hr : Finset.univ.image f ∈ X.scheme.plan) :
    (X.restrictFace f hr).scheme = X.scheme.restrictFace f hr := rfl

@[simp] theorem restrictFace_rows (X : SemScheme n) (f : Fin m ↪ Fin n)
    (hr : Finset.univ.image f ∈ X.scheme.plan) :
    (X.restrictFace f hr).rows = X.rows.restrictFace f hr := rfl

end SemScheme

end VaughtConjecture.Knight

end

end _Consolidated_011

-- Source: VaughtConjecture.Knight.NormalForm
section _Consolidated_012

/-! # Finite coded respecting normal forms: the unconditional kernel (#121 (2/3))

The Lean kernel of the paper theorem `docs/notes/normal-form.md` (#121 PR 1, merged #127):
everything of §§2–4 and §6 that is unconditional — the Cap Lemma, the canonical coded normal
form with faithful two-sided witnesses, the finite coded inventory at the combinatorial level,
the statement of Normalization Closure (NC, #128), and the two compiled refutations (Knight's
2.3.3-style pointwise map; the pushforward composite witness for (NC)).  No lemma below assumes
`NormalizationClosure`; the definition is *stated only* (#128 is blocked-math).

## Contents

* **Step shifters** (`Transform.stepSuppressor`, `Transform.IsStepShifter`): the legality
  pattern of the note's §3, compiled once.  A `K`-step shifter is a monotone, `⊥`-fixing label
  map that preserves self-visibility at thresholds `≤ K`, is affine-or-constant on the sub-`K`
  part of every ω-block, and has a `⊥`-fiber closed under whole blocks.  The clause-5 case
  split of Def. 2.3.9 for the step suppressor `g_K` (`⊤` up to `K`, `⊥` above) is proved once
  (`IsStepShifter.clause5`): thresholds `k ≤ K` by unguarded commutation (affine pieces
  commute, constants are `⊔⁺_k`-fixed), thresholds `k > K` by the `⊥`-fiber block-closure
  (the guard pins `σ α = ⊥`, and `⊔⁺_k` preserves blocks).  Every step shifter is a legal
  transform witness on families of grade `≤ K` (`IsStepShifter.transformsTo`).
* **Cap Lemma** (`Transform.TransformsTo.cap`, note §2 Lemma 2.A; the faithful content of
  Lemmas 2.3.12/2.4.1 for targets): if `p ⇒ q` and `γ` is self-visible at a bound `K` of all
  grades, then `p ⇒ q ∧ γ`, with the direct witness `(min (g, γ)` below `K`, `⊥` above`, σ)`
  — no transitivity.  (The note prints the witness `min (g, γ)`; above `K` its
  self-visibility can fail, so the compiled witness truncates it to `⊥` there — only values
  at grades `≤ K` enter the row equation, and the smaller suppressor only weakens the
  clause-5 guard.)  **Corollary 2.B** (`RespectsSemanticsBelow.cap`, faithful Lemma 2.5.8):
  respect of a restricted semantics is closed under capping at a label self-visible at the
  pair's grade.
* **Canonical coded normal form** (note §3, Lemma 3.A; faithful Lemmas 2.3.3/2.3.15): the
  canonical normalizer `Transform.canonicalNormalizer S K` (`ν_{S,K}`) and decoder
  `Transform.canonicalDecoder S K` (`τ`), both `K`-step shifters, with
  `τ (ν s) = s` on `⊥`, `⊤`, and `S` (`canonicalDecoder_canonicalNormalizer`); hence the
  **NF Lemma** both ways, `TransformsTo.toCanonical : r ⇒ ⌜r⌝_K` and
  `TransformsTo.ofCanonical : ⌜r⌝_K ⇒ r` (`S ⊇ ran r ∩ Ord`), and the two-sided
  `Equivalent.canonical`.  The values of `ν` are coded at the `grade+1` bound
  (`canonicalNormalizer_isCodedLabel`: `⊥` or `ω·u + m` with `m ≤ K+1`), with block indices
  bounded by the number of items, itself at most `S.card` (+1 block for `⊤`)
  (`canonicalNormalizer_blockIdx_le`, `items_card_le`).
* **Finite inventory, combinatorial level** (note §4's counting bound; the faithful content
  of Lemmas 4.3.4/4.3.9/4.3.11 by pure counting): the coded alphabet
  `ExtOrd.codedAlphabet t K` is a `Finset`, canonical forms take values in it
  (`canonicalNormalizer_mem_codedAlphabet`), and the coded labellings of a finite family form
  a finite set (`codedLabellings_finite`), as do the (labelling, cutoff) pairs
  (`codedInventory_finite`).  No scheme extension is built here (`extendMany`, the inventory
  membership conditions, and the completion are #121 PR 3 material, gated on #128).
* **Normalization Closure** (`NormalizationClosure`, note §6 / #128): canonical images of
  respecting labellings respect.  Stated, not proved, not assumed anywhere.
  The existential finite version — respect closed under `ν_{insert 0 S, K}`, hence a finite
  coded respecting representative with exact decoding on any finite lower domain — is proved
  without (NC) in `Knight/PositiveNormalization.lean`
  (`RespectsSemanticsBelow.canonical_insert_zero`, `exists_coded_representative`).
* **Refutations.**  `pointwiseNormalizer_fails_clause5`: Knight's 2.3.3-style pointwise
  normalizer (tracking the singleton `ω+2` at `K = 1` pointwise, `⊥` below, one plateau
  above) is monotone and fixes `⊥` but violates faithful clause 5 under **every** suppressor
  — its `⊥`-fiber splits the block `[ω, ω+ω)` — which is why the canonical normalizer is
  blockwise (`canonicalNormalizer_block_not_bot` shows the repaired value).
  `normalizationClosure_pushforward_fails` (note §6, new): a fully legal Def. 2.3.9 witness
  pair `(g, σ)` whose pushforward composite `(ν ∘ g, ν ∘ σ)` violates clause 5 — the inner
  shifter jumps, inside a `⊔⁺_2`-orbit on which its own guard fails, out of the `ν`-fiber of
  `⊥`.  What is refuted is that *witness*, not (NC) itself: any proof of (NC) needs a
  re-derived witness.

## Fidelity status

All statements are against the faithful `TransformsTo` (Def. 2.3.9 verbatim, no
inflationarity, unguarded clause 5) and `RespectsSemanticsBelow` (Def. 2.5.4 on a lower set).
No transitivity of `⇒` is used or stated (Lemma 2.3.14 is a proof-gap; the printed composite
witness is refuted, KVC-d5): the Cap Lemma and both NF witnesses are direct, in the pattern of
`TransformsTo.truncExt_target` (#89).  See `docs/CONCORDANCE.md` rows 2.3.3, 2.3.12, 2.3.15,
2.5.13 and `docs/notes/normal-form.md` §10.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Value ExtOrd

/-! ### Label arithmetic: ω-blocks and codes -/

namespace Value

/-- Self-visibility at `k` fixes every replacement value, not just `k`:
if `γ = γ ⊔⁺_k k` then `γ = γ ⊔⁺_k i` for every `i`. -/
theorem extVisReplace_eq_self_of_selfVis {v : ExtOrd} {k : ℕ}
    (h : extVisibilityReplace v k k = v) (i : ℕ) : extVisibilityReplace v k i = v := by
  rcases (extVisibilityReplace_self_iff v k).mp h with rfl | rfl | ⟨α, rfl, hfp⟩
  · rfl
  · rfl
  · rw [extVisibilityReplace_ofOrd, visibilityReplace, ite_eq_right (not_lt.mpr hfp)]

/-- The finite part of a natural number is itself. -/
theorem finitePart_natCast (n : ℕ) : finitePart (n : Ordinal.{0}) = n := by
  have h := finitePart_spec (n : Ordinal.{0})
  rw [Ordinal.mod_eq_of_lt (Ordinal.natCast_lt_omega0 n)] at h
  exact_mod_cast h.symm

/-- The limit part of a natural number is zero. -/
theorem limitPart_natCast (n : ℕ) : limitPart (n : Ordinal.{0}) = 0 := by
  unfold limitPart
  rw [Ordinal.div_eq_zero_of_lt (Ordinal.natCast_lt_omega0 n), mul_zero]

/-- `ω * u` is its own limit part. -/
theorem limitPart_omega0_mul (u : Ordinal.{0}) :
    limitPart (Ordinal.omega0 * u) = Ordinal.omega0 * u := by
  unfold limitPart
  rw [Ordinal.mul_div_cancel u Ordinal.omega0_ne_zero]

/-- The limit part of the code `ω * u + m` is `ω * u`. -/
theorem limitPart_code (u : Ordinal.{0}) (m : ℕ) :
    limitPart (Ordinal.omega0 * u + m) = Ordinal.omega0 * u := by
  conv_lhs => rw [← limitPart_omega0_mul u]
  rw [limitPart_limitPart_add_nat, limitPart_omega0_mul]

/-- The finite part of the code `ω * u + m` is `m`. -/
theorem finitePart_code (u : Ordinal.{0}) (m : ℕ) :
    finitePart (Ordinal.omega0 * u + m) = m := by
  conv_lhs => rw [← limitPart_omega0_mul u]
  rw [finitePart_limitPart_add_nat]

/-- An ordinal with finite part `0` is its own limit part. -/
theorem eq_limitPart_of_finitePart_eq_zero {β : Ordinal.{0}} (h : finitePart β = 0) :
    limitPart β = β := by
  have := decomposition β
  rwa [h, Nat.cast_zero, add_zero] at this

/-- A block member `x` lies below the next block level: `x < limitPart x + ω`. -/
theorem lt_limitPart_add_omega0 (x : Ordinal.{0}) : x < limitPart x + Ordinal.omega0 := by
  conv_lhs => rw [← decomposition x]
  exact add_lt_add_right (Ordinal.natCast_lt_omega0 _) _

/-- Distinct limit parts are at least a block apart:
if `limitPart x < limitPart y` then `limitPart x + ω ≤ limitPart y`. -/
theorem limitPart_add_omega0_le {x y : Ordinal.{0}} (h : limitPart x < limitPart y) :
    limitPart x + Ordinal.omega0 ≤ limitPart y := by
  unfold limitPart at *
  have hdiv : x / Ordinal.omega0 < y / Ordinal.omega0 :=
    (Ordinal.isNormal_mul_right Ordinal.omega0_pos).strictMono.lt_iff_lt.mp h
  calc Ordinal.omega0 * (x / Ordinal.omega0) + Ordinal.omega0
      = Ordinal.omega0 * Order.succ (x / Ordinal.omega0) := (Ordinal.mul_succ _ _).symm
    _ ≤ Ordinal.omega0 * (y / Ordinal.omega0) :=
        (Ordinal.isNormal_mul_right Ordinal.omega0_pos).strictMono.monotone
          (Order.succ_le_of_lt hdiv)

/-- Two members of the same block are comparable by their finite parts. -/
theorem le_of_limitPart_eq_of_finitePart_le {x y : Ordinal.{0}}
    (hlim : limitPart x = limitPart y) (hfin : finitePart x ≤ finitePart y) : x ≤ y := by
  conv_lhs => rw [← decomposition x]
  conv_rhs => rw [← decomposition y]
  rw [hlim]
  exact add_le_add_right (Nat.cast_le.mpr hfin : ((finitePart x : ℕ) : Ordinal) ≤ _) _

/-- Strict block comparison: a member of an earlier block is below every member of a later
block. -/
theorem lt_of_limitPart_lt {x y : Ordinal.{0}} (h : limitPart x < limitPart y) : x < y :=
  lt_of_lt_of_le ((lt_limitPart_add_omega0 x).trans_le (limitPart_add_omega0_le h))
    ((limitPart_le y).trans le_rfl)

/-- Code comparison, strict, across blocks: `ω·u + m < ω·v + n` when `u < v`. -/
theorem code_lt_code_of_lt {u v : Ordinal.{0}} (h : u < v) (m n : ℕ) :
    Ordinal.omega0 * u + m < Ordinal.omega0 * v + n := by
  apply lt_of_limitPart_lt
  rw [limitPart_code, limitPart_code]
  exact (Ordinal.isNormal_mul_right Ordinal.omega0_pos).strictMono h

/-- Code comparison, non-strict: `ω·u + m ≤ ω·v + n` when `u ≤ v` and `m ≤ n`. -/
theorem code_le_code {u v : Ordinal.{0}} (h : u ≤ v) {m n : ℕ} (hmn : m ≤ n) :
    Ordinal.omega0 * u + m ≤ Ordinal.omega0 * v + n :=
  add_le_add ((Ordinal.isNormal_mul_right Ordinal.omega0_pos).strictMono.monotone h)
    (Nat.cast_le.mpr hmn : ((m : ℕ) : Ordinal) ≤ _)

/-- Codes are injective in the pair `(u, m)`. -/
theorem code_inj {u v : Ordinal.{0}} {m n : ℕ}
    (h : Ordinal.omega0 * u + m = Ordinal.omega0 * v + n) : u = v ∧ m = n := by
  have hlim : Ordinal.omega0 * u = Ordinal.omega0 * v := by
    have := congrArg limitPart h
    rwa [limitPart_code, limitPart_code] at this
  have hfin : m = n := by
    have := congrArg finitePart h
    rwa [finitePart_code, finitePart_code] at this
  exact ⟨(Ordinal.isNormal_mul_right Ordinal.omega0_pos).strictMono.injective hlim, hfin⟩

/-- `min` preserves self-visibility (a `min` of two self-visible labels is one of them). -/
theorem extVisReplace_min_self {x y : ExtOrd} {k : ℕ}
    (hx : extVisibilityReplace x k k = x) (hy : extVisibilityReplace y k k = y) :
    extVisibilityReplace (min x y) k k = min x y := by
  rcases min_cases x y with ⟨hm, -⟩ | ⟨hm, -⟩ <;> rw [hm] <;> assumption

end Value

namespace Transform

/-! ### The step suppressor and step shifters -/

/-- The **step suppressor** `g_K` (note §3): `⊤` at thresholds `≤ K`, `⊥` above. -/
def stepSuppressor (K : ℕ) : ℕ → ExtOrd := fun k => if k ≤ K then ⊤ else ⊥

@[simp] theorem stepSuppressor_of_le {K k : ℕ} (h : k ≤ K) : stepSuppressor K k = ⊤ :=
  ite_eq_left h

@[simp] theorem stepSuppressor_of_gt {K k : ℕ} (h : K < k) : stepSuppressor K k = ⊥ :=
  ite_eq_right (not_le.mpr h)

theorem stepSuppressor_antitone (K : ℕ) :
    ∀ n m : ℕ, n < m → stepSuppressor K m ≤ stepSuppressor K n := by
  intro n m hnm
  unfold stepSuppressor
  split_ifs with hm hn hn
  · exact le_rfl
  · exact absurd ((hnm.le).trans hm) hn
  · exact bot_le
  · exact le_rfl

theorem stepSuppressor_selfVis (K : ℕ) :
    ∀ n : ℕ, stepSuppressor K n = extVisibilityReplace (stepSuppressor K n) n n := by
  intro n
  unfold stepSuppressor
  split_ifs <;> rfl

/-- A **`K`-step shifter** (the legality pattern of the note's §3, shared by the canonical
normalizer and decoder): a label map `σ` that fixes `⊥`, is monotone, preserves
self-visibility at every threshold `≤ K`, is **affine or constant on the sub-`K` part of
every ω-block** (affine onto a block start `β`, or constant at a label self-visible at `K`),
and whose **`⊥`-fiber is closed under whole blocks**.  These five conditions make `(g_K, σ)`
a legal Def. 2.3.9 witness pair (`IsStepShifter.clause5`, `IsStepShifter.transformsTo`). -/
structure IsStepShifter (K : ℕ) (σ : ExtOrd → ExtOrd) : Prop where
  /-- `σ` fixes the bottom label (clause 3). -/
  map_bot : σ ⊥ = ⊥
  /-- `σ` is monotone (clause 4). -/
  mono : Monotone σ
  /-- `σ` preserves self-visibility at every threshold `≤ K`. -/
  selfVis : ∀ (x : ExtOrd) (k : ℕ), k ≤ K → extVisibilityReplace x k k = x →
    extVisibilityReplace (σ x) k k = σ x
  /-- On the sub-`K` part `{limitPart ξ + i : i ≤ K}` of every block, `σ` is affine onto a
  block start (`finitePart β = 0`) or constant at a label self-visible at `K`. -/
  blockwise : ∀ ξ : Ordinal.{0},
    (∃ β : Ordinal.{0}, finitePart β = 0 ∧
      ∀ i : ℕ, i ≤ K → σ (ofOrd (limitPart ξ + i)) = ofOrd (β + i)) ∨
    (∃ c : ExtOrd, extVisibilityReplace c K K = c ∧
      ∀ i : ℕ, i ≤ K → σ (ofOrd (limitPart ξ + i)) = c)
  /-- The `⊥`-fiber of `σ` on ordinals is a union of whole blocks. -/
  bot_blocks : ∀ ξ ζ : Ordinal.{0}, limitPart ξ = limitPart ζ →
    σ (ofOrd ξ) = ⊥ → σ (ofOrd ζ) = ⊥

/-- **The clause-5 case split, compiled once** (note §3): a `K`-step shifter satisfies
clause 5 of Def. 2.3.9 for the step suppressor `g_K`.  For `k ≤ K` the commutation is
**unguarded**: on self-visible labels both sides are fixed (self-visibility is preserved);
on the sub-`K` part of a block, affine pieces commute with `⊔⁺_k i` and constants are
`⊔⁺_k`-fixed.  For `k > K` the guard `σ α ≤ g_K k = ⊥` pins `σ α = ⊥`, and the
`⊔⁺_k`-orbit of `α` stays in `α`'s block, hence in the `⊥`-fiber (block closure). -/
theorem IsStepShifter.clause5 {K : ℕ} {σ : ExtOrd → ExtOrd} (h : IsStepShifter K σ) :
    ∀ (α : ExtOrd) (k : ℕ), σ α ≤ stepSuppressor K k → ∀ i : ℕ, i ≤ k →
      σ (extVisibilityReplace α k i) = extVisibilityReplace (σ α) k i := by
  intro α k hguard i hi
  by_cases hk : k ≤ K
  · -- thresholds `k ≤ K`: unguarded commutation
    rcases ExtOrd.cases α with rfl | rfl | ⟨ξ, rfl⟩
    · rw [extVisibilityReplace_bot, h.map_bot, extVisibilityReplace_bot]
    · rw [extVisibilityReplace_top,
        extVisReplace_eq_self_of_selfVis (h.selfVis ⊤ k hk (extVisibilityReplace_top k k)) i]
    · by_cases hfp : k ≤ finitePart ξ
      · -- self-visible at `k`: both sides fixed
        have hself : extVisibilityReplace (ofOrd ξ) k k = ofOrd ξ :=
          (extVisibilityReplace_self_iff _ k).mpr (Or.inr (Or.inr ⟨ξ, rfl, hfp⟩))
        rw [extVisReplace_eq_self_of_selfVis hself i,
          extVisReplace_eq_self_of_selfVis (h.selfVis _ k hk hself) i]
      · -- inside the sub-`K` part of the block: affine or constant
        rw [not_le] at hfp
        have hrepl : extVisibilityReplace (ofOrd ξ) k i = ofOrd (limitPart ξ + i) := by
          rw [extVisibilityReplace_ofOrd, visibilityReplace, ite_eq_left hfp]; rfl
        have hξ : ofOrd ξ = ofOrd (limitPart ξ + (finitePart ξ : ℕ)) := by
          rw [decomposition]
        rcases h.blockwise ξ with ⟨β, hβ0, haff⟩ | ⟨c, hcvis, hconst⟩
        · have hβ : limitPart β = β := eq_limitPart_of_finitePart_eq_zero hβ0
          rw [hrepl, haff i (hi.trans hk), hξ, haff (finitePart ξ) ((hfp.le).trans hk),
            extVisibilityReplace_ofOrd, visibilityReplace,
            ite_eq_left (by rw [← hβ, finitePart_limitPart_add_nat]; exact hfp),
            ordinalReplace, ← hβ, limitPart_limitPart_add_nat, hβ]
        · rw [hrepl, hconst i (hi.trans hk), hξ, hconst (finitePart ξ) ((hfp.le).trans hk),
            extVisReplace_eq_self_of_selfVis
              (extVisReplace_self_of_le hcvis hk) i]
  · -- thresholds `k > K`: the guard pins `σ α = ⊥`; block closure of the `⊥`-fiber
    rw [stepSuppressor_of_gt (not_le.mp hk)] at hguard
    have hbot : σ α = ⊥ := le_bot_iff.mp hguard
    rw [hbot, extVisibilityReplace_bot]
    rcases ExtOrd.cases α with rfl | rfl | ⟨ξ, rfl⟩
    · rw [extVisibilityReplace_bot, h.map_bot]
    · rw [extVisibilityReplace_top, hbot]
    · rw [extVisibilityReplace_ofOrd]
      unfold visibilityReplace
      split_ifs with hfp
      · exact h.bot_blocks ξ _ (limitPart_limitPart_add_nat ξ i).symm hbot
      · exact hbot

/-- Every `K`-step shifter is a legal transform witness with the step suppressor, on any
family of grades `≤ K`: `p ⇒ σ ∘ p` for **every** labelling `p` (note §3; no hypotheses on
`p`). -/
theorem IsStepShifter.transformsTo {D : Type*} {grade : D → ℕ} {K : ℕ} {σ : ExtOrd → ExtOrd}
    (h : IsStepShifter K σ) (hK : ∀ d, grade d ≤ K) (p : D → ExtOrd) :
    TransformsTo grade p (fun d => σ (p d)) :=
  ⟨stepSuppressor K, σ, stepSuppressor_antitone K, stepSuppressor_selfVis K, h.map_bot,
    h.mono, h.clause5,
    fun d => by rw [stepSuppressor_of_le (hK d), min_top_right]⟩

/-! ### The Cap Lemma -/

/-- **Cap Lemma** (note §2, Lemma 2.A; the faithful Lemmas 2.3.12/2.4.1 for targets): if
`p ⇒ q` with witness `(g, σ)` and `γ` is self-visible at a bound `K` of every grade of the
family, then `p ⇒ q ∧ γ`, with the direct witness `(g', σ)` where `g' k = min (g k) γ` for
`k ≤ K` and `g' k = ⊥` above.  No transitivity: `g'` is antitone; self-visible at `k` because
`min (g k) γ` is `g k` or `γ`, each self-visible at `k ≤ K` (heredity,
`extVisReplace_self_of_le`); clause 5 for the new guard reduces to the old clause 5 since
`g' k ≤ g k` everywhere.  (The note prints the untruncated witness `min (g, γ)`, whose
self-visibility can fail at thresholds `> K`; the truncation to `⊥` there is the faithful
repair and changes no row value, since every grade is `≤ K`.) -/
theorem TransformsTo.cap {D : Type*} {grade : D → ℕ} {p q : D → ExtOrd} {K : ℕ} {γ : ExtOrd}
    (h : TransformsTo grade p q) (hK : ∀ d, grade d ≤ K)
    (hγ : extVisibilityReplace γ K K = γ) :
    TransformsTo grade p (fun d => min (q d) γ) := by
  obtain ⟨g, σ, hg_dec, hg_vis, hσ_bot, hσ_mono, hσ_vis, hσ_eq⟩ := h
  refine ⟨fun k => if k ≤ K then min (g k) γ else ⊥, σ, ?_, ?_, hσ_bot, hσ_mono, ?_, ?_⟩
  · -- antitone
    intro n m hnm
    dsimp only
    split_ifs with hm hn hn
    · exact min_le_min (hg_dec n m hnm) le_rfl
    · exact absurd ((hnm.le).trans hm) hn
    · exact bot_le
    · exact le_rfl
  · -- self-visible
    intro n
    dsimp only
    split_ifs with hn
    · rcases min_cases (g n) γ with ⟨hm, -⟩ | ⟨hm, -⟩ <;> rw [hm]
      · exact hg_vis n
      · exact (extVisReplace_self_of_le hγ hn).symm
    · rfl
  · -- clause 5: the truncated guard implies the original guard
    intro α k hle i hi
    dsimp only at hle
    split_ifs at hle with hk
    · exact hσ_vis α k (hle.trans (min_le_left _ _)) i hi
    · exact hσ_vis α k ((le_bot_iff.mp hle).le.trans bot_le) i hi
  · -- the row equation: `min (σ (p d)) (min (g (grade d)) γ) = min (q d) γ`
    intro d
    dsimp only
    rw [ite_eq_left (hK d), ← min_assoc, ← hσ_eq d]

end Transform

open Transform

/-- **Corollary 2.B** (note §2; the faithful Lemma 2.5.8): if `r` respects the restricted
semantics `E⟨B,j⟩` and `γ` is self-visible at `j`, then the capped labelling `r ∧ γ`
respects it too.  Locality is the Cap Lemma applied to `r`'s locality (all grades below the
pair are `≤ j` by `GradedLe`); availability is monotonicity of `min (·, γ)`; orderliness is
preservation of self-visibility under `min` with heredity of `γ`'s self-visibility. -/
theorem RespectsSemanticsBelow.cap {ι : Type*} [DecidableEq ι] {A : Finset ι}
    {D : CellScheme A} {sem : Semantics D} {BJ : Finset ι × ℕ} {r : D.below BJ → ExtOrd}
    (h : RespectsSemanticsBelow sem BJ r) {γ : ExtOrd}
    (hγ : extVisibilityReplace γ BJ.2 BJ.2 = γ) :
    RespectsSemanticsBelow sem BJ (fun d => min (r d) γ) where
  orderly d :=
    (extVisReplace_min_self (h.orderly d).symm
      (extVisReplace_self_of_le hγ d.2.2)).symm
  locality Sig := by
    have key : TransformsTo (fun d : D.below (D.cell Sig.1) => D.grade d.1) (sem.E Sig.1)
        (fun d => min (min (r (CellScheme.below.incl Sig d)) (r Sig)) γ) :=
      (h.locality Sig).cap (fun d => (d.2.trans Sig.2).2) hγ
    have heq : (fun d : D.below (D.cell Sig.1) =>
        min (min (r (CellScheme.below.incl Sig d)) (r Sig)) γ) =
        fun d => min (min (r (CellScheme.below.incl Sig d)) γ) (min (r Sig) γ) := by
      funext d
      conv_rhs => rw [min_min_min_comm, min_self]
    rw [heq] at key
    exact key
  availability Sig Xi₀ hscope hgrade := by
    obtain ⟨Xi, hcell, hle⟩ := h.availability Sig Xi₀ hscope hgrade
    exact ⟨Xi, hcell, min_le_min hle le_rfl⟩

/-! ### More label arithmetic for the canonical alphabet -/

namespace Value

/-- The limit part has finite part `0`. -/
theorem finitePart_limitPart (x : Ordinal.{0}) : finitePart (limitPart x) = 0 := by
  have h := finitePart_limitPart_add_nat x 0
  rwa [Nat.cast_zero, add_zero] at h

/-- The limit part is idempotent. -/
theorem limitPart_idem (x : Ordinal.{0}) : limitPart (limitPart x) = limitPart x :=
  eq_limitPart_of_finitePart_eq_zero (finitePart_limitPart x)

/-- `ω * u` has finite part `0`. -/
theorem finitePart_omega0_mul (u : Ordinal.{0}) :
    finitePart (Ordinal.omega0 * u) = 0 := by
  conv_lhs => rw [← limitPart_omega0_mul u]
  exact finitePart_limitPart _

@[simp] theorem limitPart_omega0 : limitPart Ordinal.omega0 = Ordinal.omega0 := by
  have := limitPart_omega0_mul 1
  rwa [mul_one] at this

@[simp] theorem finitePart_omega0 : finitePart Ordinal.omega0 = 0 := by
  have := finitePart_omega0_mul 1
  rwa [mul_one] at this

/-- Adding a natural number is inflationary. -/
theorem self_le_add_nat (x : Ordinal.{0}) (i : ℕ) : x ≤ x + i := by
  conv_lhs => rw [← add_zero x]
  exact add_le_add_right (by exact_mod_cast Nat.zero_le i) _

/-- A code with a smaller block index is below the larger block level: `ω·u + m < ω·v` for
`u < v`. -/
theorem code_add_lt_mul {u v : Ordinal.{0}} (h : u < v) (m : ℕ) :
    Ordinal.omega0 * u + m < Ordinal.omega0 * v :=
  calc Ordinal.omega0 * u + (m : Ordinal.{0})
      < Ordinal.omega0 * u + Ordinal.omega0 :=
        add_lt_add_right (Ordinal.natCast_lt_omega0 m) _
    _ = Ordinal.omega0 * Order.succ u := (Ordinal.mul_succ _ _).symm
    _ ≤ Ordinal.omega0 * v :=
        (Ordinal.isNormal_mul_right Ordinal.omega0_pos).strictMono.monotone
          (Order.succ_le_of_lt h)

/-- Within a block, order is finite-part order. -/
theorem finitePart_le_of_le {x y : Ordinal.{0}} (hlim : limitPart x = limitPart y)
    (hxy : x ≤ y) : finitePart x ≤ finitePart y := by
  have h1 : limitPart y + (finitePart x : Ordinal) = x := by rw [← hlim]; exact decomposition x
  have h2 : limitPart y + (finitePart y : Ordinal) = y := decomposition y
  have h3 : limitPart y + (finitePart x : Ordinal) ≤ limitPart y + (finitePart y : Ordinal) := by
    rw [h1, h2]; exact hxy
  exact_mod_cast (add_le_add_iff_left (limitPart y)).mp h3

/-- An ordinal in the half-open block `[limitPart x, limitPart x + ω)` has limit part
`limitPart x`. -/
theorem limitPart_eq_of_mem_block {x q : Ordinal.{0}} (h1 : limitPart x ≤ q)
    (h2 : q < limitPart x + Ordinal.omega0) : limitPart q = limitPart x := by
  refine le_antisymm ?_ ?_
  · by_contra hlt
    rw [not_le] at hlt
    exact absurd ((limitPart_add_omega0_le hlt).trans (limitPart_le q)) (not_le.mpr h2)
  · calc limitPart x = limitPart (limitPart x) := (limitPart_idem x).symm
      _ ≤ limitPart q := limitPart_mono h1

end Value

namespace Transform

/-! ### The canonical alphabet: items and ranks -/

/-- The **items** of the canonical alphabet `ν_{S,K}` (note §3), a finite set of ordinals in
increasing order: for each block meeting `S` at finite parts `≤ K`, an *interval item* at the
block start (the image of `limitPart`); for each `s ∈ S` with finite part `≥ K+1`, a
*singleton item* at `s`.  (The top label `⊤` is always tracked separately, by the extra block
`(items S K).card`; see `canonicalNormalizer`.) -/
noncomputable def items (S : Finset Ordinal.{0}) (K : ℕ) : Finset Ordinal.{0} :=
  (S.filter fun s => finitePart s ≤ K).image limitPart ∪
    S.filter fun s => K + 1 ≤ finitePart s

variable {S : Finset Ordinal.{0}} {K : ℕ}

theorem limitPart_mem_items {s : Ordinal.{0}} (hs : s ∈ S) (hfp : finitePart s ≤ K) :
    limitPart s ∈ items S K :=
  Finset.mem_union_left _ (Finset.mem_image_of_mem _ (Finset.mem_filter.mpr ⟨hs, hfp⟩))

theorem mem_items_of_high {s : Ordinal.{0}} (hs : s ∈ S) (hfp : K + 1 ≤ finitePart s) :
    s ∈ items S K :=
  Finset.mem_union_right _ (Finset.mem_filter.mpr ⟨hs, hfp⟩)

/-- Items are block starts or high singletons. -/
theorem items_fp {p : Ordinal.{0}} (hp : p ∈ items S K) :
    finitePart p = 0 ∨ K + 1 ≤ finitePart p := by
  rcases Finset.mem_union.mp hp with h | h
  · obtain ⟨s, -, rfl⟩ := Finset.mem_image.mp h
    exact Or.inl (finitePart_limitPart s)
  · exact Or.inr (Finset.mem_filter.mp h).2

/-- The item count is at most `S.card` (one interval item per touched block, one singleton
item per high element). -/
theorem items_card_le : (items S K).card ≤ S.card := by
  calc (items S K).card
      ≤ ((S.filter fun s => finitePart s ≤ K).image limitPart).card +
        (S.filter fun s => K + 1 ≤ finitePart s).card := Finset.card_union_le _ _
    _ ≤ (S.filter fun s => finitePart s ≤ K).card +
        (S.filter fun s => K + 1 ≤ finitePart s).card :=
        Nat.add_le_add_right (Finset.card_image_le) _
    _ = S.card := by
        have hcongr : (S.filter fun s => K + 1 ≤ finitePart s) =
            S.filter fun s => ¬ finitePart s ≤ K :=
          Finset.filter_congr fun s _ => by omega
        rw [hcongr]
        exact Finset.card_filter_add_card_filter_not _

/-- The **rank** of `x`: the number of items `≤ x`. -/
noncomputable def rank (S : Finset Ordinal.{0}) (K : ℕ) (x : Ordinal.{0}) : ℕ :=
  ((items S K).filter fun p => p ≤ x).card

theorem rank_mono {x y : Ordinal.{0}} (hxy : x ≤ y) : rank S K x ≤ rank S K y :=
  Finset.card_le_card fun _q hq => Finset.mem_filter.mpr
    ⟨(Finset.mem_filter.mp hq).1, le_trans (Finset.mem_filter.mp hq).2 hxy⟩

theorem rank_le_card (x : Ordinal.{0}) : rank S K x ≤ (items S K).card :=
  Finset.card_le_card (Finset.filter_subset _ _)

theorem rank_eq_zero_iff {x : Ordinal.{0}} :
    rank S K x = 0 ↔ ∀ p ∈ items S K, ¬ p ≤ x := by
  rw [rank, Finset.card_eq_zero, Finset.filter_eq_empty_iff]

theorem rank_pos_of_item {p x : Ordinal.{0}} (hp : p ∈ items S K) (hpx : p ≤ x) :
    1 ≤ rank S K x :=
  Nat.one_le_iff_ne_zero.mpr fun h => (rank_eq_zero_iff.mp h) p hp hpx

/-- Equal ranks of comparable points force equal item sets below them. -/
theorem item_le_of_rank_le {x y p : Ordinal.{0}} (hxy : x ≤ y) (hr : rank S K y ≤ rank S K x)
    (hp : p ∈ items S K) (hpy : p ≤ y) : p ≤ x := by
  have hsub : ((items S K).filter fun p => p ≤ x) ⊆ (items S K).filter fun p => p ≤ y := by
    intro q hq
    rw [Finset.mem_filter] at hq ⊢
    exact ⟨hq.1, le_trans hq.2 hxy⟩
  have heq := Finset.eq_of_subset_of_card_le hsub hr
  have hmem : p ∈ (items S K).filter fun p => p ≤ x := by
    rw [heq, Finset.mem_filter]
    exact ⟨hp, hpy⟩
  exact (Finset.mem_filter.mp hmem).2

/-- Ranks agree when no item separates `x` from `y`. -/
theorem rank_eq_of_forall {x y : Ordinal.{0}} (hxy : x ≤ y)
    (h : ∀ p ∈ items S K, p ≤ y → p ≤ x) : rank S K x = rank S K y := by
  refine le_antisymm (rank_mono hxy) (Finset.card_le_card fun q hq => ?_)
  rw [Finset.mem_filter] at hq ⊢
  exact ⟨hq.1, h q hq.1 hq.2⟩

/-- A new item strictly between `x` and `y` raises the rank. -/
theorem rank_lt_rank_of_item {x y p : Ordinal.{0}} (hxy : x ≤ y) (hp : p ∈ items S K)
    (hpx : x < p) (hpy : p ≤ y) : rank S K x < rank S K y := by
  apply Finset.card_lt_card
  refine ⟨fun q hq => Finset.mem_filter.mpr
    ⟨(Finset.mem_filter.mp hq).1, le_trans (Finset.mem_filter.mp hq).2 hxy⟩, fun hsub => ?_⟩
  have := hsub (Finset.mem_filter.mpr ⟨hp, hpy⟩)
  exact absurd (Finset.mem_filter.mp this).2 (not_le.mpr hpx)

/-- No item lies strictly inside the sub-`K` part of a block: an item `≤ limitPart x + i`
(`i ≤ K`) is already `≤ limitPart x`. -/
theorem item_le_block_of_le {x p : Ordinal.{0}} {i : ℕ} (hp : p ∈ items S K) (hi : i ≤ K)
    (hpy : p ≤ limitPart x + i) : p ≤ limitPart x := by
  by_contra hpx
  rw [not_le] at hpx
  have hblock : limitPart p = limitPart x :=
    limitPart_eq_of_mem_block hpx.le
      (hpy.trans_lt (add_lt_add_right (Ordinal.natCast_lt_omega0 i) _))
  rcases items_fp hp with h0 | hhigh
  · exact absurd ((eq_limitPart_of_finitePart_eq_zero h0).symm.trans hblock) (ne_of_gt hpx)
  · have hpe : p = limitPart x + (finitePart p : Ordinal) := by
      conv_lhs => rw [← decomposition p]
      rw [hblock]
    have hlt : limitPart x + (i : Ordinal) < limitPart x + (finitePart p : Ordinal) :=
      add_lt_add_right (Nat.cast_lt.mpr (lt_of_le_of_lt hi (Nat.lt_of_succ_le hhigh))) _
    rw [← hpe] at hlt
    exact absurd hpy (not_le.mpr hlt)

/-! ### The canonical normalizer -/

/-- Self-visibility of coded values: `ω·u + m` is self-visible at every threshold `≤ m`. -/
theorem code_selfVis {u : Ordinal.{0}} {m k : ℕ} (h : k ≤ m) :
    extVisibilityReplace (ofOrd (Ordinal.omega0 * u + m)) k k
      = ofOrd (Ordinal.omega0 * u + m) :=
  (extVisibilityReplace_self_iff _ _).mpr
    (Or.inr (Or.inr ⟨_, rfl, by rw [finitePart_code]; exact h⟩))

/-- The **canonical normalizer** `ν_{S,K}` (note §3).  On an ordinal `x` with `r := rank x`:

* if `x`'s block contains items, all above `x` — the below-first-item region of a
  singleton-only block — the value is the constant `ω·r + K`, just below the block's first
  item code;
* if `x`'s block starts with an interval item and `finitePart x ≤ K`, the value is the
  **affine** code `ω·(r−1) + finitePart x`;
* if no item is `≤ x` and none shares `x`'s block, the value is `⊥` (the `⊥`-fiber is a
  downward-closed union of whole blocks — the load-bearing design point);
* otherwise the value is the **plateau** `ω·(r−1) + (K+1)` of the greatest item `≤ x`.

`⊥ ↦ ⊥`, and `⊤` is always tracked by the extra top block `ω·(items S K).card`. -/
noncomputable def canonicalNormalizer (S : Finset Ordinal.{0}) (K : ℕ) : ExtOrd → ExtOrd
  | ⊥ => ⊥
  | some ⊤ => ofOrd (Ordinal.omega0 * (items S K).card + ((K + 1 : ℕ) : Ordinal))
  | some (some x) =>
    if (∃ p ∈ items S K, limitPart p = limitPart x) ∧
        ∀ p ∈ items S K, limitPart p = limitPart x → x < p then
      ofOrd (Ordinal.omega0 * rank S K x + K)
    else if limitPart x ∈ items S K ∧ finitePart x ≤ K then
      ofOrd (Ordinal.omega0 * (rank S K x - 1 : ℕ) + finitePart x)
    else if rank S K x = 0 then ⊥
    else ofOrd (Ordinal.omega0 * (rank S K x - 1 : ℕ) + ((K + 1 : ℕ) : Ordinal))

@[simp] theorem canonicalNormalizer_bot : canonicalNormalizer S K ⊥ = ⊥ := rfl

@[simp] theorem canonicalNormalizer_top :
    canonicalNormalizer S K ⊤ = ofOrd (Ordinal.omega0 * (items S K).card + ((K + 1 : ℕ)
        : Ordinal)) := rfl

theorem canonicalNormalizer_ofOrd (x : Ordinal.{0}) :
    canonicalNormalizer S K (ofOrd x) =
      if (∃ p ∈ items S K, limitPart p = limitPart x) ∧
          ∀ p ∈ items S K, limitPart p = limitPart x → x < p then
        ofOrd (Ordinal.omega0 * rank S K x + K)
      else if limitPart x ∈ items S K ∧ finitePart x ≤ K then
        ofOrd (Ordinal.omega0 * (rank S K x - 1 : ℕ) + finitePart x)
      else if rank S K x = 0 then ⊥
      else ofOrd (Ordinal.omega0 * (rank S K x - 1 : ℕ) + ((K + 1 : ℕ) : Ordinal)) := rfl

/-- The **`3b` branch** (below-first-item region of a block with items): constant
`ω·rank + K`. -/
theorem canonicalNormalizer_3b {x : Ordinal.{0}}
    (h1 : ∃ p ∈ items S K, limitPart p = limitPart x)
    (h2 : ∀ p ∈ items S K, limitPart p = limitPart x → x < p) :
    canonicalNormalizer S K (ofOrd x) = ofOrd (Ordinal.omega0 * rank S K x + K) := by
  rw [canonicalNormalizer_ofOrd, ite_eq_left ⟨h1, h2⟩]

/-- The **affine branch**: on the sub-`K` part of an interval-item block, `ν` shifts the
block affinely to code block `rank − 1`. -/
theorem canonicalNormalizer_affine {x : Ordinal.{0}} (hmem : limitPart x ∈ items S K)
    (hfp : finitePart x ≤ K) :
    canonicalNormalizer S K (ofOrd x)
      = ofOrd (Ordinal.omega0 * (rank S K x - 1 : ℕ) + finitePart x) := by
  have hno3b : ¬ ((∃ p ∈ items S K, limitPart p = limitPart x) ∧
      ∀ p ∈ items S K, limitPart p = limitPart x → x < p) := by
    rintro ⟨-, hall⟩
    exact absurd (hall (limitPart x) hmem (limitPart_idem x)) (not_lt.mpr (limitPart_le x))
  rw [canonicalNormalizer_ofOrd, ite_eq_right hno3b, ite_eq_left ⟨hmem, hfp⟩]

/-- The **plateau branch**: the code of the greatest item `≤ x`, at offset `K+1`. -/
theorem canonicalNormalizer_plateau {x : Ordinal.{0}}
    (h3b : ¬ ((∃ p ∈ items S K, limitPart p = limitPart x) ∧
        ∀ p ∈ items S K, limitPart p = limitPart x → x < p))
    (haff : ¬ (limitPart x ∈ items S K ∧ finitePart x ≤ K)) (h0 : rank S K x ≠ 0) :
    canonicalNormalizer S K (ofOrd x)
      = ofOrd (Ordinal.omega0 * (rank S K x - 1 : ℕ) + ((K + 1 : ℕ) : Ordinal)) := by
  rw [canonicalNormalizer_ofOrd, ite_eq_right h3b, ite_eq_right haff, ite_eq_right h0]

/-- The **`⊥` branch**: blocks entirely below every item. -/
theorem canonicalNormalizer_of_rank_zero {x : Ordinal.{0}}
    (hb : ¬ ∃ p ∈ items S K, limitPart p = limitPart x) (h0 : rank S K x = 0) :
    canonicalNormalizer S K (ofOrd x) = ⊥ := by
  have haff : ¬ (limitPart x ∈ items S K ∧ finitePart x ≤ K) := by
    rintro ⟨hm, -⟩
    exact hb ⟨limitPart x, hm, limitPart_idem x⟩
  rw [canonicalNormalizer_ofOrd, ite_eq_right (fun hc => hb hc.1), ite_eq_right haff,
    ite_eq_left h0]

/-- **`⊥`-fiber characterization**: `ν` sends an ordinal to `⊥` exactly when no item is
`≤ x` and no item shares `x`'s block.  In particular the `⊥`-fiber is a downward-closed
union of whole blocks. -/
theorem canonicalNormalizer_eq_bot_iff {x : Ordinal.{0}} :
    canonicalNormalizer S K (ofOrd x) = ⊥ ↔
      rank S K x = 0 ∧ ¬ ∃ p ∈ items S K, limitPart p = limitPart x := by
  constructor
  · intro h
    by_cases hb : ∃ p ∈ items S K, limitPart p = limitPart x
    · exfalso
      by_cases hall : ∀ p ∈ items S K, limitPart p = limitPart x → x < p
      · rw [canonicalNormalizer_3b hb hall] at h
        exact ofOrd_ne_bot _ h
      · simp only [not_forall, not_lt, exists_prop] at hall
        obtain ⟨p, hp, hlim, hpx⟩ := hall
        have h0 : rank S K x ≠ 0 := Nat.one_le_iff_ne_zero.mp (rank_pos_of_item hp hpx)
        by_cases haff : limitPart x ∈ items S K ∧ finitePart x ≤ K
        · rw [canonicalNormalizer_affine haff.1 haff.2] at h
          exact ofOrd_ne_bot _ h
        · rw [canonicalNormalizer_plateau
            (fun hc => absurd (hc.2 p hp hlim) (not_lt.mpr hpx)) haff h0] at h
          exact ofOrd_ne_bot _ h
    · by_cases h0 : rank S K x = 0
      · exact ⟨h0, hb⟩
      · rw [canonicalNormalizer_plateau (fun hc => hb hc.1)
          (fun hc => hb ⟨limitPart x, hc.1, limitPart_idem x⟩) h0] at h
        exact absurd h (ofOrd_ne_bot _)
  · rintro ⟨h0, hb⟩
    exact canonicalNormalizer_of_rank_zero hb h0

/-- **The `grade+1` coding bound** (note §3, §7.3): every value of `ν_{S,K}` is a coded
label at bound `K` — `⊥` or `ω·u + m` with `m ≤ K+1` — for **every** input label. -/
theorem canonicalNormalizer_isCodedLabel (x : ExtOrd) :
    ExtOrd.IsCodedLabel K (canonicalNormalizer S K x) := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨ξ, rfl⟩
  · exact Or.inl rfl
  · exact Or.inr ⟨(items S K).card, K + 1, le_rfl, rfl⟩
  · rw [canonicalNormalizer_ofOrd]
    split_ifs with h1 h2 h3
    · exact Or.inr ⟨rank S K ξ, K, Nat.le_succ K, rfl⟩
    · exact Or.inr ⟨rank S K ξ - 1, finitePart ξ, le_trans h2.2 (Nat.le_succ K), rfl⟩
    · exact Or.inl rfl
    · exact Or.inr ⟨rank S K ξ - 1, K + 1, le_rfl, rfl⟩

/-- **The block bound** (note §3): the block indices of `ν_{S,K}` form an initial segment of
length at most `(items S K).card + 1 ≤ S.card + 1`. -/
theorem canonicalNormalizer_blockIdx_le (x : ExtOrd) :
    canonicalNormalizer S K x = ⊥ ∨ ∃ u m : ℕ, u ≤ (items S K).card ∧ m ≤ K + 1 ∧
      canonicalNormalizer S K x = ofOrd (Ordinal.omega0 * u + m) := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨ξ, rfl⟩
  · exact Or.inl rfl
  · exact Or.inr ⟨(items S K).card, K + 1, le_rfl, le_rfl, rfl⟩
  · rw [canonicalNormalizer_ofOrd]
    split_ifs with h1 h2 h3
    · exact Or.inr ⟨rank S K ξ, K, rank_le_card ξ, Nat.le_succ K, rfl⟩
    · exact Or.inr ⟨rank S K ξ - 1, finitePart ξ,
        le_trans (Nat.sub_le _ 1) (rank_le_card ξ), le_trans h2.2 (Nat.le_succ K), rfl⟩
    · exact Or.inl rfl
    · exact Or.inr ⟨rank S K ξ - 1, K + 1,
        le_trans (Nat.sub_le _ 1) (rank_le_card ξ), le_rfl, rfl⟩

/-- Every value of `ν_{S,K}` is at most the top code (the value of `⊤`). -/
theorem canonicalNormalizer_le_top (x : ExtOrd) :
    canonicalNormalizer S K x ≤ canonicalNormalizer S K ⊤ := by
  rw [canonicalNormalizer_top]
  rcases ExtOrd.cases x with rfl | rfl | ⟨ξ, rfl⟩
  · exact bot_le
  · exact le_rfl
  · rw [canonicalNormalizer_ofOrd]
    split_ifs with h1 h2 h3
    · have h : ((rank S K ξ : ℕ) : Ordinal) ≤ ((items S K).card : Ordinal) :=
        Nat.cast_le.mpr (rank_le_card ξ)
      exact ofOrd_le_ofOrd.mpr (code_le_code h (Nat.le_succ K))
    · have h : ((rank S K ξ - 1 : ℕ) : Ordinal) ≤ ((items S K).card : Ordinal) :=
        Nat.cast_le.mpr (le_trans (Nat.sub_le _ 1) (rank_le_card ξ))
      exact ofOrd_le_ofOrd.mpr (code_le_code h (le_trans h2.2 (Nat.le_succ K)))
    · exact bot_le
    · have h : ((rank S K ξ - 1 : ℕ) : Ordinal) ≤ ((items S K).card : Ordinal) :=
        Nat.cast_le.mpr (le_trans (Nat.sub_le _ 1) (rank_le_card ξ))
      exact ofOrd_le_ofOrd.mpr (code_le_code h le_rfl)

/-! ### Monotonicity of the canonical normalizer -/

/-- A member of an earlier block is below every later block level and its members. -/
private theorem item_le_of_block_lt {p x y : Ordinal.{0}} (hplim : limitPart p = limitPart x)
    (hlxy : limitPart x < limitPart y) : p ≤ y :=
  le_of_lt (lt_of_lt_of_le (lt_of_lt_of_le (hplim ▸ lt_limitPart_add_omega0 p)
    (limitPart_add_omega0_le hlxy)) (limitPart_le y))

/-- Lower bound: at positive rank, every value of `ν` is at least the base of code block
`rank − 1`. -/
private theorem le_canonicalNormalizer_ofOrd {y : Ordinal.{0}} (h0 : rank S K y ≠ 0) :
    ofOrd (Ordinal.omega0 * (rank S K y - 1 : ℕ)) ≤ canonicalNormalizer S K (ofOrd y) := by
  by_cases h1 : (∃ p ∈ items S K, limitPart p = limitPart y) ∧
      ∀ p ∈ items S K, limitPart p = limitPart y → y < p
  · rw [canonicalNormalizer_3b h1.1 h1.2]
    exact ofOrd_le_ofOrd.mpr (le_trans ((Ordinal.isNormal_mul_right
      Ordinal.omega0_pos).strictMono.monotone (Nat.cast_le.mpr (Nat.sub_le _ 1)))
      (self_le_add_nat _ K))
  · by_cases h2 : limitPart y ∈ items S K ∧ finitePart y ≤ K
    · rw [canonicalNormalizer_affine h2.1 h2.2]
      exact ofOrd_le_ofOrd.mpr (self_le_add_nat _ _)
    · rw [canonicalNormalizer_plateau h1 h2 h0]
      exact ofOrd_le_ofOrd.mpr (self_le_add_nat _ _)

private theorem mono_3b {x y : Ordinal.{0}} (hxy : x ≤ y)
    (h1 : ∃ p ∈ items S K, limitPart p = limitPart x)
    (h2 : ∀ p ∈ items S K, limitPart p = limitPart x → x < p) :
    canonicalNormalizer S K (ofOrd x) ≤ canonicalNormalizer S K (ofOrd y) := by
  obtain ⟨p₀, hp₀, hp₀lim⟩ := h1
  rw [canonicalNormalizer_3b ⟨p₀, hp₀, hp₀lim⟩ h2]
  by_cases hsame : limitPart y = limitPart x
  · by_cases hall : ∀ p ∈ items S K, limitPart p = limitPart y → y < p
    · -- `y` is still below every item of the (shared) block: equal rank, equal value
      have hrank : rank S K x = rank S K y := by
        refine rank_eq_of_forall hxy fun p hp hpy => ?_
        by_cases hpl : limitPart p = limitPart x
        · exact absurd hpy (not_le.mpr (hall p hp (hpl.trans hsame.symm)))
        · refine le_of_lt (lt_of_limitPart_lt ?_)
          exact lt_of_le_of_ne (hsame ▸ limitPart_mono hpy) hpl
      rw [canonicalNormalizer_3b ⟨p₀, hp₀, hp₀lim.trans hsame.symm⟩ hall, hrank]
    · -- some item of the shared block is `≤ y`: `y` is on the plateau, one rank up
      simp only [not_forall, not_lt] at hall
      obtain ⟨p₁, hp₁, hl₁, hp₁y⟩ := hall
      have hx₁ : x < p₁ := h2 p₁ hp₁ (hl₁.trans hsame)
      have hry : rank S K x < rank S K y := rank_lt_rank_of_item hxy hp₁ hx₁ hp₁y
      have h0y : rank S K y ≠ 0 := Nat.one_le_iff_ne_zero.mp (rank_pos_of_item hp₁ hp₁y)
      have haffy : ¬ (limitPart y ∈ items S K ∧ finitePart y ≤ K) := by
        rintro ⟨hm, -⟩
        have hxl : x < limitPart y := h2 (limitPart y) hm (by rw [limitPart_idem]; exact hsame)
        have hly : limitPart y ≤ x := by rw [hsame]; exact limitPart_le x
        exact absurd (lt_of_lt_of_le hxl hly) (lt_irrefl x)
      have h3by : ¬ ((∃ p ∈ items S K, limitPart p = limitPart y) ∧
          ∀ p ∈ items S K, limitPart p = limitPart y → y < p) :=
        fun hc => absurd (hc.2 p₁ hp₁ hl₁) (not_lt.mpr hp₁y)
      rw [canonicalNormalizer_plateau h3by haffy h0y]
      exact ofOrd_le_ofOrd.mpr
        (code_le_code (Nat.cast_le.mpr (by omega)) (Nat.le_succ K))
  · -- `y` is in a later block; `p₀ ≤ y`, so the rank strictly increases
    have hlxy : limitPart x < limitPart y :=
      lt_of_le_of_ne (limitPart_mono hxy) fun h => hsame h.symm
    have hp₀y : p₀ ≤ y := item_le_of_block_lt hp₀lim hlxy
    have hry : rank S K x < rank S K y :=
      rank_lt_rank_of_item hxy hp₀ (h2 p₀ hp₀ hp₀lim) hp₀y
    rcases Nat.lt_or_ge (rank S K x + 1) (rank S K y) with hgap | hgap
    · -- rank gap `≥ 2`: chain through the base of code block `rank y − 1`
      have h0y : rank S K y ≠ 0 := by omega
      refine le_trans ?_ (le_canonicalNormalizer_ofOrd h0y)
      refine ofOrd_le_ofOrd.mpr (le_of_lt (code_add_lt_mul ?_ K))
      exact_mod_cast (by omega : rank S K x < rank S K y - 1)
    · -- adjacent ranks: `y` cannot be affine (that would need two new items)
      have hryx : rank S K y = rank S K x + 1 := by omega
      by_cases hally : ∀ p ∈ items S K, limitPart p = limitPart y → y < p
      · by_cases hby : ∃ p ∈ items S K, limitPart p = limitPart y
        · rw [canonicalNormalizer_3b hby hally]
          exact ofOrd_le_ofOrd.mpr (code_le_code (Nat.cast_le.mpr hry.le) le_rfl)
        · have h0y : rank S K y ≠ 0 := Nat.one_le_iff_ne_zero.mp (rank_pos_of_item hp₀ hp₀y)
          rw [canonicalNormalizer_plateau (fun hc => hby hc.1)
            (fun hc => hby ⟨limitPart y, hc.1, limitPart_idem y⟩) h0y]
          exact ofOrd_le_ofOrd.mpr
            (code_le_code (Nat.cast_le.mpr (by omega)) (Nat.le_succ K))
      · simp only [not_forall, not_lt] at hally
        obtain ⟨p₁, hp₁, hl₁, hp₁y⟩ := hally
        have h0y : rank S K y ≠ 0 := Nat.one_le_iff_ne_zero.mp (rank_pos_of_item hp₁ hp₁y)
        have h3by : ¬ ((∃ p ∈ items S K, limitPart p = limitPart y) ∧
            ∀ p ∈ items S K, limitPart p = limitPart y → y < p) :=
          fun hc => absurd (hc.2 p₁ hp₁ hl₁) (not_lt.mpr hp₁y)
        by_cases haffy : limitPart y ∈ items S K ∧ finitePart y ≤ K
        · exfalso
          have hx₀ : x < p₀ := h2 p₀ hp₀ hp₀lim
          have hstep1 : rank S K x < rank S K p₀ :=
            rank_lt_rank_of_item hx₀.le hp₀ hx₀ le_rfl
          have hp₀lt : p₀ < limitPart y :=
            lt_of_lt_of_le (hp₀lim ▸ lt_limitPart_add_omega0 p₀)
              (limitPart_add_omega0_le hlxy)
          have hstep2 : rank S K p₀ < rank S K y :=
            rank_lt_rank_of_item hp₀y haffy.1 hp₀lt (limitPart_le y)
          omega
        · rw [canonicalNormalizer_plateau h3by haffy h0y]
          exact ofOrd_le_ofOrd.mpr
            (code_le_code (Nat.cast_le.mpr (by omega)) (Nat.le_succ K))

private theorem mono_affine {x y : Ordinal.{0}} (hxy : x ≤ y)
    (hmem : limitPart x ∈ items S K) (hfp : finitePart x ≤ K) :
    canonicalNormalizer S K (ofOrd x) ≤ canonicalNormalizer S K (ofOrd y) := by
  rw [canonicalNormalizer_affine hmem hfp]
  have hrx0 : rank S K x ≠ 0 :=
    Nat.one_le_iff_ne_zero.mp (rank_pos_of_item hmem (limitPart_le x))
  by_cases hsame : limitPart y = limitPart x
  · have hfxy : finitePart x ≤ finitePart y := finitePart_le_of_le hsame.symm hxy
    by_cases hfpy : finitePart y ≤ K
    · -- `y` affine in the same block, same rank
      have hmemy : limitPart y ∈ items S K := by rwa [hsame]
      rw [canonicalNormalizer_affine hmemy hfpy]
      have hrank : rank S K x = rank S K y := by
        refine rank_eq_of_forall hxy fun p hp hpy => ?_
        have hp' : p ≤ limitPart y := item_le_block_of_le hp hfpy (by rwa [decomposition])
        rw [hsame] at hp'
        exact le_trans hp' (limitPart_le x)
      rw [hrank]
      exact ofOrd_le_ofOrd.mpr (code_le_code le_rfl hfxy)
    · -- `y` above the affine part of the block: plateau
      rw [not_le] at hfpy
      have hmy : limitPart y ∈ items S K := by rwa [hsame]
      have h0y : rank S K y ≠ 0 :=
        Nat.one_le_iff_ne_zero.mp (rank_pos_of_item hmy (limitPart_le y))
      have h3by : ¬ ((∃ p ∈ items S K, limitPart p = limitPart y) ∧
          ∀ p ∈ items S K, limitPart p = limitPart y → y < p) := by
        rintro ⟨-, hall⟩
        exact absurd (hall (limitPart y) hmy (limitPart_idem y))
          (not_lt.mpr (limitPart_le y))
      rw [canonicalNormalizer_plateau h3by (fun hc => absurd hc.2 (not_le.mpr hfpy)) h0y]
      exact ofOrd_le_ofOrd.mpr (code_le_code
        (Nat.cast_le.mpr (Nat.sub_le_sub_right (rank_mono hxy) 1))
        (hfp.trans (Nat.le_succ K)))
  · -- later block
    have hlxy : limitPart x < limitPart y :=
      lt_of_le_of_ne (limitPart_mono hxy) fun h => hsame h.symm
    rcases Nat.lt_or_ge (rank S K x) (rank S K y) with hlt | hge
    · have h0y : rank S K y ≠ 0 := by omega
      refine le_trans ?_ (le_canonicalNormalizer_ofOrd h0y)
      have hstep : ((rank S K x - 1 : ℕ) : Ordinal) < ((rank S K x : ℕ) : Ordinal) := by
        exact_mod_cast Nat.sub_lt (Nat.pos_of_ne_zero hrx0) one_pos
      have hmul : Ordinal.omega0 * ((rank S K x : ℕ) : Ordinal) ≤
          Ordinal.omega0 * ((rank S K y - 1 : ℕ) : Ordinal) :=
        (Ordinal.isNormal_mul_right Ordinal.omega0_pos).strictMono.monotone
          (Nat.cast_le.mpr (by omega))
      exact ofOrd_le_ofOrd.mpr
        (le_of_lt (lt_of_lt_of_le (code_add_lt_mul hstep (finitePart x)) hmul))
    · have hreq : rank S K y = rank S K x := le_antisymm hge (rank_mono hxy)
      by_cases hally : ∀ p ∈ items S K, limitPart p = limitPart y → y < p
      · by_cases hby : ∃ p ∈ items S K, limitPart p = limitPart y
        · rw [canonicalNormalizer_3b hby hally]
          refine ofOrd_le_ofOrd.mpr (le_trans (le_of_lt
            (code_add_lt_mul ?_ (finitePart x))) (self_le_add_nat _ K))
          exact_mod_cast (by omega : rank S K x - 1 < rank S K y)
        · have h0y : rank S K y ≠ 0 := by omega
          rw [canonicalNormalizer_plateau (fun hc => hby hc.1)
            (fun hc => hby ⟨limitPart y, hc.1, limitPart_idem y⟩) h0y]
          exact ofOrd_le_ofOrd.mpr (code_le_code (Nat.cast_le.mpr (by omega))
            (hfp.trans (Nat.le_succ K)))
      · simp only [not_forall, not_lt] at hally
        obtain ⟨p₁, hp₁, hl₁, hp₁y⟩ := hally
        have h0y : rank S K y ≠ 0 := Nat.one_le_iff_ne_zero.mp (rank_pos_of_item hp₁ hp₁y)
        have h3by : ¬ ((∃ p ∈ items S K, limitPart p = limitPart y) ∧
            ∀ p ∈ items S K, limitPart p = limitPart y → y < p) :=
          fun hc => absurd (hc.2 p₁ hp₁ hl₁) (not_lt.mpr hp₁y)
        by_cases haffy : limitPart y ∈ items S K ∧ finitePart y ≤ K
        · exfalso
          have hxly : x < limitPart y :=
            lt_of_lt_of_le (lt_limitPart_add_omega0 x) (limitPart_add_omega0_le hlxy)
          have := rank_lt_rank_of_item hxy haffy.1 hxly (limitPart_le y)
          omega
        · rw [canonicalNormalizer_plateau h3by haffy h0y]
          exact ofOrd_le_ofOrd.mpr (code_le_code (Nat.cast_le.mpr (by omega))
            (hfp.trans (Nat.le_succ K)))

private theorem mono_plateau {x y : Ordinal.{0}} (hxy : x ≤ y)
    (h3b : ¬ ((∃ p ∈ items S K, limitPart p = limitPart x) ∧
        ∀ p ∈ items S K, limitPart p = limitPart x → x < p))
    (haff : ¬ (limitPart x ∈ items S K ∧ finitePart x ≤ K)) (h0 : rank S K x ≠ 0) :
    canonicalNormalizer S K (ofOrd x) ≤ canonicalNormalizer S K (ofOrd y) := by
  rw [canonicalNormalizer_plateau h3b haff h0]
  rcases Nat.lt_or_ge (rank S K x) (rank S K y) with hlt | hge
  · have h0y : rank S K y ≠ 0 := by omega
    refine le_trans ?_ (le_canonicalNormalizer_ofOrd h0y)
    have hstep : ((rank S K x - 1 : ℕ) : Ordinal) < ((rank S K x : ℕ) : Ordinal) := by
      exact_mod_cast Nat.sub_lt (Nat.pos_of_ne_zero h0) one_pos
    have hmul : Ordinal.omega0 * ((rank S K x : ℕ) : Ordinal) ≤
        Ordinal.omega0 * ((rank S K y - 1 : ℕ) : Ordinal) :=
      (Ordinal.isNormal_mul_right Ordinal.omega0_pos).strictMono.monotone
        (Nat.cast_le.mpr (by omega))
    exact ofOrd_le_ofOrd.mpr
      (le_of_lt (lt_of_lt_of_le (code_add_lt_mul hstep (K + 1)) hmul))
  · have hreq : rank S K y = rank S K x := le_antisymm hge (rank_mono hxy)
    by_cases hally : ∀ p ∈ items S K, limitPart p = limitPart y → y < p
    · by_cases hby : ∃ p ∈ items S K, limitPart p = limitPart y
      · rw [canonicalNormalizer_3b hby hally]
        refine ofOrd_le_ofOrd.mpr (le_trans (le_of_lt
          (code_add_lt_mul ?_ (K + 1))) (self_le_add_nat _ K))
        exact_mod_cast (by omega : rank S K x - 1 < rank S K y)
      · have h0y : rank S K y ≠ 0 := by omega
        rw [canonicalNormalizer_plateau (fun hc => hby hc.1)
          (fun hc => hby ⟨limitPart y, hc.1, limitPart_idem y⟩) h0y]
        exact ofOrd_le_ofOrd.mpr (code_le_code (Nat.cast_le.mpr (by omega)) le_rfl)
    · simp only [not_forall, not_lt] at hally
      obtain ⟨p₁, hp₁, hl₁, hp₁y⟩ := hally
      have h0y : rank S K y ≠ 0 := Nat.one_le_iff_ne_zero.mp (rank_pos_of_item hp₁ hp₁y)
      have h3by : ¬ ((∃ p ∈ items S K, limitPart p = limitPart y) ∧
          ∀ p ∈ items S K, limitPart p = limitPart y → y < p) :=
        fun hc => absurd (hc.2 p₁ hp₁ hl₁) (not_lt.mpr hp₁y)
      by_cases haffy : limitPart y ∈ items S K ∧ finitePart y ≤ K
      · exfalso
        by_cases hsame : limitPart y = limitPart x
        · have hf : finitePart x ≤ finitePart y := finitePart_le_of_le hsame.symm hxy
          exact haff ⟨by rw [← hsame]; exact haffy.1, le_trans hf haffy.2⟩
        · have hlxy : limitPart x < limitPart y :=
            lt_of_le_of_ne (limitPart_mono hxy) fun h => hsame h.symm
          have hxly : x < limitPart y :=
            lt_of_lt_of_le (lt_limitPart_add_omega0 x) (limitPart_add_omega0_le hlxy)
          have := rank_lt_rank_of_item hxy haffy.1 hxly (limitPart_le y)
          omega
      · rw [canonicalNormalizer_plateau h3by haffy h0y]
        exact ofOrd_le_ofOrd.mpr (code_le_code (Nat.cast_le.mpr (by omega)) le_rfl)

/-- **The canonical normalizer is monotone** (clause 4 of Def. 2.3.9 for `ν_{S,K}`). -/
theorem canonicalNormalizer_mono : Monotone (canonicalNormalizer S K) := by
  intro a b hab
  rcases ExtOrd.cases a with rfl | rfl | ⟨x, rfl⟩
  · rw [canonicalNormalizer_bot]
    exact bot_le
  · rw [top_le_iff.mp hab]
  · rcases ExtOrd.cases b with rfl | rfl | ⟨y, rfl⟩
    · exact absurd hab (not_ofOrd_le_bot x)
    · exact canonicalNormalizer_le_top _
    · have hxy : x ≤ y := ofOrd_le_ofOrd.mp hab
      by_cases h3b : (∃ p ∈ items S K, limitPart p = limitPart x) ∧
          ∀ p ∈ items S K, limitPart p = limitPart x → x < p
      · exact mono_3b hxy h3b.1 h3b.2
      · by_cases haff : limitPart x ∈ items S K ∧ finitePart x ≤ K
        · exact mono_affine hxy haff.1 haff.2
        · by_cases h0 : rank S K x = 0
          · have hb : ¬ ∃ p ∈ items S K, limitPart p = limitPart x := by
              intro hex
              refine h3b ⟨hex, fun p hp hpl => ?_⟩
              by_contra hle
              rw [not_lt] at hle
              exact absurd (rank_pos_of_item hp hle) (by omega)
            rw [canonicalNormalizer_of_rank_zero hb h0]
            exact bot_le
          · exact mono_plateau hxy h3b haff h0

/-! ### The canonical decoder: item enumeration -/

/-- The natural number represented by an ordinal `< ω` (junk above). -/
noncomputable def ordToNat (o : Ordinal.{0}) : ℕ := Cardinal.toNat o.card

@[simp] theorem ordToNat_natCast (n : ℕ) : ordToNat (n : Ordinal.{0}) = n := by
  rw [ordToNat, Ordinal.card_nat, Cardinal.toNat_natCast]

theorem ordToNat_cast_eq {o : Ordinal.{0}} (h : o < Ordinal.omega0) :
    ((ordToNat o : ℕ) : Ordinal.{0}) = o := by
  obtain ⟨n, rfl⟩ := Ordinal.lt_omega0.mp h
  rw [ordToNat_natCast]

/-- The index of an item: the number of items strictly below it. -/
noncomputable def idx (S : Finset Ordinal.{0}) (K : ℕ) (p : Ordinal.{0}) : ℕ :=
  ((items S K).filter fun q => q < p).card

theorem idx_lt_card {p : Ordinal.{0}} (hp : p ∈ items S K) :
    idx S K p < (items S K).card :=
  Finset.card_lt_card ⟨Finset.filter_subset _ _, fun hsub =>
    absurd (Finset.mem_filter.mp (hsub hp)).2 (lt_irrefl p)⟩

theorem idx_lt_idx {p q : Ordinal.{0}} (hp : p ∈ items S K) (hpq : p < q) :
    idx S K p < idx S K q := by
  apply Finset.card_lt_card
  constructor
  · intro r hr
    rw [Finset.mem_filter] at hr ⊢
    exact ⟨hr.1, lt_trans hr.2 hpq⟩
  · intro hsub
    exact absurd (Finset.mem_filter.mp (hsub (Finset.mem_filter.mpr ⟨hp, hpq⟩))).2
      (lt_irrefl p)

theorem item_eq_of_idx_eq {p q : Ordinal.{0}} (hp : p ∈ items S K) (hq : q ∈ items S K)
    (h : idx S K p = idx S K q) : p = q := by
  rcases lt_trichotomy p q with hlt | heq | hgt
  · exact absurd h (Nat.ne_of_lt (idx_lt_idx hp hlt))
  · exact heq
  · exact absurd h.symm (Nat.ne_of_lt (idx_lt_idx hq hgt))

/-- The rank of an item is its index plus one. -/
theorem rank_item {p : Ordinal.{0}} (hp : p ∈ items S K) :
    rank S K p = idx S K p + 1 := by
  rw [rank, idx]
  have hins : ((items S K).filter fun q => q ≤ p) =
      insert p ((items S K).filter fun q => q < p) := by
    ext q
    simp only [Finset.mem_filter, Finset.mem_insert]
    constructor
    · rintro ⟨hq, hqp⟩
      rcases lt_or_eq_of_le hqp with h | h
      · exact Or.inr ⟨hq, h⟩
      · exact Or.inl h
    · rintro (rfl | ⟨hq, hqp⟩)
      · exact ⟨hp, le_rfl⟩
      · exact ⟨hq, le_of_lt hqp⟩
  rw [hins]
  exact Finset.card_insert_of_notMem fun hmem =>
    absurd (Finset.mem_filter.mp hmem).2 (lt_irrefl p)

/-- The `u`-th item in increasing order (junk `0` beyond the item count). -/
noncomputable def itemOfIdx (S : Finset Ordinal.{0}) (K : ℕ) (u : ℕ) : Ordinal.{0} :=
  if h : u < (items S K).card then (items S K).orderEmbOfFin rfl ⟨u, h⟩ else 0

theorem itemOfIdx_mem {u : ℕ} (h : u < (items S K).card) : itemOfIdx S K u ∈ items S K := by
  rw [itemOfIdx, dite_eq_left h]
  exact Finset.orderEmbOfFin_mem _ _ _

/-- The enumeration inverts the index: the `u`-th item has index `u`. -/
theorem idx_itemOfIdx {u : ℕ} (h : u < (items S K).card) :
    idx S K (itemOfIdx S K u) = u := by
  rw [itemOfIdx, dite_eq_left h]
  set e := (items S K).orderEmbOfFin rfl with he
  have himg : ((items S K).filter fun q => q < e ⟨u, h⟩) =
      (Finset.Iio (⟨u, h⟩ : Fin (items S K).card)).image e := by
    ext q
    constructor
    · intro hq'
      rw [Finset.mem_filter] at hq'
      obtain ⟨hq, hlt⟩ := hq'
      have hqr : q ∈ Set.range e := by
        rw [he, Finset.range_orderEmbOfFin]
        exact hq
      obtain ⟨j, rfl⟩ := hqr
      exact Finset.mem_image.mpr
        ⟨j, Finset.mem_Iio.mpr (e.strictMono.lt_iff_lt.mp hlt), rfl⟩
    · intro hq'
      obtain ⟨j, hj, rfl⟩ := Finset.mem_image.mp hq'
      rw [Finset.mem_Iio] at hj
      exact Finset.mem_filter.mpr ⟨Finset.orderEmbOfFin_mem _ _ _, e.strictMono hj⟩
  rw [idx, himg, Finset.card_image_of_injective _ e.injective, Fin.card_Iio]

/-- The index inverts the enumeration on items. -/
theorem itemOfIdx_idx {p : Ordinal.{0}} (hp : p ∈ items S K) :
    itemOfIdx S K (idx S K p) = p :=
  item_eq_of_idx_eq (itemOfIdx_mem (idx_lt_card hp)) hp (idx_itemOfIdx (idx_lt_card hp))

/-! ### The canonical decoder -/

/-- The sub-`K+1` value of a singleton code block: just below the item and above every
earlier item — `max (limitPart p + K) (the greatest item < p)`. -/
noncomputable def decoderLow (S : Finset Ordinal.{0}) (K : ℕ) (p : Ordinal.{0}) :
    Ordinal.{0} :=
  max (limitPart p + K) (((items S K).filter fun q => q < p).sup id)

theorem le_decoderLow_left (p : Ordinal.{0}) :
    limitPart p + (K : Ordinal) ≤ decoderLow S K p := le_max_left _ _

theorem item_le_decoderLow {q p : Ordinal.{0}} (hq : q ∈ items S K) (hqp : q < p) :
    q ≤ decoderLow S K p := by
  refine le_trans ?_ (le_max_right _ _)
  have hmem : q ∈ (items S K).filter fun r => r < p := by
    rw [Finset.mem_filter]
    exact ⟨hq, hqp⟩
  exact Finset.le_sup (f := id) hmem

theorem decoderLow_lt {p : Ordinal.{0}} (hp : K + 1 ≤ finitePart p) :
    decoderLow S K p < p := by
  have hp0 : (0 : Ordinal.{0}) < p := by
    have h0 : finitePart (0 : Ordinal.{0}) = 0 := by
      have := finitePart_natCast 0
      rwa [Nat.cast_zero] at this
    refine lt_of_le_of_ne (by rw [← Ordinal.bot_eq_zero]; exact bot_le) fun h => ?_
    rw [← h, h0] at hp
    omega
  rw [decoderLow, max_lt_iff]
  constructor
  · conv_rhs => rw [← decomposition p]
    exact add_lt_add_right (Nat.cast_lt.mpr (Nat.lt_of_succ_le hp)) _
  · rw [Finset.sup_lt_iff (by rw [Ordinal.bot_eq_zero]; exact hp0)]
    intro q hq
    exact (Finset.mem_filter.mp hq).2

theorem le_finitePart_decoderLow (p : Ordinal.{0}) :
    K ≤ finitePart (decoderLow S K p) := by
  rw [decoderLow]
  rcases max_cases (limitPart p + (K : Ordinal))
    (((items S K).filter fun q => q < p).sup id) with ⟨hm, -⟩ | ⟨hm, hlt⟩
  · rw [hm, finitePart_limitPart_add_nat]
  · rw [hm]
    have hne : ((items S K).filter fun q => q < p).Nonempty := by
      rcases Finset.eq_empty_or_nonempty ((items S K).filter fun q => q < p) with he | hne
      · rw [he, Finset.sup_empty, Ordinal.bot_eq_zero] at hlt
        exact absurd hlt (by rw [not_lt, ← Ordinal.bot_eq_zero]; exact bot_le)
      · exact hne
    obtain ⟨q, hqmem, hsup⟩ := Finset.exists_mem_eq_sup _ hne id
    rw [Finset.mem_filter] at hqmem
    rw [hsup, id_eq]
    have hqgt : limitPart p + (K : Ordinal) < q := by
      rw [hsup, id_eq] at hlt
      exact hlt
    have hqlim : limitPart q = limitPart p :=
      limitPart_eq_of_mem_block
        (le_trans (self_le_add_nat _ K) (le_of_lt hqgt))
        (lt_trans hqmem.2 (lt_limitPart_add_omega0 p))
    rcases items_fp hqmem.1 with h0 | hhigh
    · exfalso
      have hq_eq : q = limitPart p := (eq_limitPart_of_finitePart_eq_zero h0).symm.trans hqlim
      have hle : q ≤ limitPart p + (K : Ordinal) := by
        rw [hq_eq]
        exact self_le_add_nat _ K
      exact absurd hqgt (not_lt.mpr hle)
    · omega

/-- The item owning the code block of `y`. -/
noncomputable def blockItem (S : Finset Ordinal.{0}) (K : ℕ) (y : Ordinal.{0}) :
    Ordinal.{0} :=
  itemOfIdx S K (ordToNat (y / Ordinal.omega0))

/-- The **canonical decoder** `τ_{S,K}` (note §3), the mirror map on the code side: on the
code block of an item `p` — every block below `ω·(items S K).card` is one — it is affine back
onto `[p, p+K]` when `p` is an interval item (constant `p + K` on the plateau), and for a
singleton item it sends offset `≥ K+1` to `p` and the sub-`K+1` part to the constant
`decoderLow p`; everything at or beyond the top block decodes to `⊤`. -/
noncomputable def canonicalDecoder (S : Finset Ordinal.{0}) (K : ℕ) : ExtOrd → ExtOrd
  | ⊥ => ⊥
  | some ⊤ => ⊤
  | some (some y) =>
    if y < Ordinal.omega0 * (items S K).card then
      if finitePart (blockItem S K y) = 0 then
        ofOrd (blockItem S K y + min (finitePart y) K)
      else if finitePart y ≤ K then ofOrd (decoderLow S K (blockItem S K y))
      else ofOrd (blockItem S K y)
    else ⊤

@[simp] theorem canonicalDecoder_bot : canonicalDecoder S K ⊥ = ⊥ := rfl

@[simp] theorem canonicalDecoder_top : canonicalDecoder S K ⊤ = ⊤ := rfl

theorem canonicalDecoder_ofOrd (y : Ordinal.{0}) :
    canonicalDecoder S K (ofOrd y) =
      if y < Ordinal.omega0 * (items S K).card then
        if finitePart (blockItem S K y) = 0 then
          ofOrd (blockItem S K y + min (finitePart y) K)
        else if finitePart y ≤ K then ofOrd (decoderLow S K (blockItem S K y))
        else ofOrd (blockItem S K y)
      else ⊤ := rfl

theorem canonicalDecoder_topRegion {y : Ordinal.{0}}
    (hy : ¬ y < Ordinal.omega0 * (items S K).card) :
    canonicalDecoder S K (ofOrd y) = ⊤ := by
  rw [canonicalDecoder_ofOrd, ite_eq_right hy]

theorem canonicalDecoder_interval {y : Ordinal.{0}}
    (hy : y < Ordinal.omega0 * (items S K).card) (h0 : finitePart (blockItem S K y) = 0) :
    canonicalDecoder S K (ofOrd y) = ofOrd (blockItem S K y + min (finitePart y) K) := by
  rw [canonicalDecoder_ofOrd, ite_eq_left hy, ite_eq_left h0]

theorem canonicalDecoder_singLow {y : Ordinal.{0}}
    (hy : y < Ordinal.omega0 * (items S K).card) (h0 : ¬ finitePart (blockItem S K y) = 0)
    (hfp : finitePart y ≤ K) :
    canonicalDecoder S K (ofOrd y) = ofOrd (decoderLow S K (blockItem S K y)) := by
  rw [canonicalDecoder_ofOrd, ite_eq_left hy, ite_eq_right h0, ite_eq_left hfp]

theorem canonicalDecoder_singHigh {y : Ordinal.{0}}
    (hy : y < Ordinal.omega0 * (items S K).card) (h0 : ¬ finitePart (blockItem S K y) = 0)
    (hfp : ¬ finitePart y ≤ K) :
    canonicalDecoder S K (ofOrd y) = ofOrd (blockItem S K y) := by
  rw [canonicalDecoder_ofOrd, ite_eq_left hy, ite_eq_right h0, ite_eq_right hfp]

/-- The code division computation: `(ω·u + m) / ω = u`. -/
theorem code_div_omega0 (u : Ordinal.{0}) (m : ℕ) :
    (Ordinal.omega0 * u + m) / Ordinal.omega0 = u := by
  rw [Ordinal.mul_add_div _ Ordinal.omega0_ne_zero,
    Ordinal.div_eq_zero_of_lt (Ordinal.natCast_lt_omega0 m), add_zero]

@[simp] theorem blockItem_code (u m : ℕ) :
    blockItem S K (Ordinal.omega0 * u + m) = itemOfIdx S K u := by
  rw [blockItem, code_div_omega0, ordToNat_natCast]

/-- In the decoding region the block index is a genuine item index, and the block level of
`y` is the corresponding code block. -/
theorem blockIdx_lt {y : Ordinal.{0}} (hy : y < Ordinal.omega0 * (items S K).card) :
    ordToNat (y / Ordinal.omega0) < (items S K).card ∧
      limitPart y = Ordinal.omega0 * (ordToNat (y / Ordinal.omega0) : ℕ) := by
  have hdiv : y / Ordinal.omega0 < ((items S K).card : Ordinal) :=
    (Ordinal.lt_mul_iff_div_lt Ordinal.omega0_ne_zero).mp hy
  have hcast : ((ordToNat (y / Ordinal.omega0) : ℕ) : Ordinal) = y / Ordinal.omega0 :=
    ordToNat_cast_eq (lt_trans hdiv (Ordinal.natCast_lt_omega0 _))
  constructor
  · rw [← hcast] at hdiv
    exact_mod_cast hdiv
  · rw [hcast]
    rfl

/-! ### The canonical normalizer is a step shifter -/

/-- **`ν_{S,K}` is a `K`-step shifter** (note §3): with the step suppressor `g_K` it is a
legal Def. 2.3.9 witness — the clause-5 case split is `IsStepShifter.clause5`. -/
theorem isStepShifter_canonicalNormalizer :
    IsStepShifter K (canonicalNormalizer S K) where
  map_bot := rfl
  mono := canonicalNormalizer_mono
  selfVis := by
    intro x k hk hx
    rcases ExtOrd.cases x with rfl | rfl | ⟨ξ, rfl⟩
    · rfl
    · rw [canonicalNormalizer_top]
      exact code_selfVis (hk.trans (Nat.le_succ K))
    · have hfp : k ≤ finitePart ξ := by
        rcases (extVisibilityReplace_self_iff _ _).mp hx with h | h | ⟨α, hα, hα_fp⟩
        · exact absurd h (ofOrd_ne_bot ξ)
        · exact absurd h (ofOrd_ne_top ξ)
        · rw [ofOrd_inj.mp hα]
          exact hα_fp
      rw [canonicalNormalizer_ofOrd]
      split_ifs with h1 h2 h3
      · exact code_selfVis hk
      · exact code_selfVis hfp
      · rfl
      · exact code_selfVis (hk.trans (Nat.le_succ K))
  blockwise := by
    intro ξ
    by_cases hmem : limitPart ξ ∈ items S K
    · -- interval-item block: affine onto code block `rank − 1`
      left
      refine ⟨Ordinal.omega0 * (rank S K (limitPart ξ) - 1 : ℕ),
        finitePart_omega0_mul _, ?_⟩
      intro i hi
      have hlim : limitPart (limitPart ξ + (i : ℕ)) = limitPart ξ :=
        limitPart_limitPart_add_nat ξ i
      have hfpi : finitePart (limitPart ξ + (i : ℕ)) = i := finitePart_limitPart_add_nat ξ i
      have hmem' : limitPart (limitPart ξ + (i : ℕ)) ∈ items S K := by
        rw [hlim]
        exact hmem
      rw [canonicalNormalizer_affine hmem' (by rw [hfpi]; exact hi)]
      have hrk : rank S K (limitPart ξ) = rank S K (limitPart ξ + (i : ℕ)) :=
        rank_eq_of_forall (self_le_add_nat _ i) fun q hq hqy => item_le_block_of_le hq hi hqy
      rw [← hrk, hfpi]
    · by_cases hblock : ∃ p ∈ items S K, limitPart p = limitPart ξ
      · -- singleton-only block: constant `ω·rank + K` below its first item
        right
        refine ⟨ofOrd (Ordinal.omega0 * rank S K (limitPart ξ) + K), code_selfVis le_rfl, ?_⟩
        intro i hi
        obtain ⟨p, hp, hplim⟩ := hblock
        have hlim : limitPart (limitPart ξ + (i : ℕ)) = limitPart ξ :=
          limitPart_limitPart_add_nat ξ i
        have h2 : ∀ q ∈ items S K, limitPart q = limitPart (limitPart ξ + (i : ℕ)) →
            limitPart ξ + (i : ℕ) < q := by
          intro q hq hql
          rw [hlim] at hql
          rcases items_fp hq with h0 | hhigh
          · exfalso
            apply hmem
            have hq_eq : q = limitPart ξ := by
              rw [← hql]
              exact (eq_limitPart_of_finitePart_eq_zero h0).symm
            rw [← hq_eq]
            exact hq
          · have hq_eq : q = limitPart ξ + (finitePart q : Ordinal) := by
              conv_lhs => rw [← decomposition q]
              rw [hql]
            rw [hq_eq]
            exact add_lt_add_right (Nat.cast_lt.mpr (by omega)) _
        rw [canonicalNormalizer_3b ⟨p, hp, by rw [hlim]; exact hplim⟩ h2]
        have hrk : rank S K (limitPart ξ) = rank S K (limitPart ξ + (i : ℕ)) :=
          rank_eq_of_forall (self_le_add_nat _ i) fun q hq hqy => item_le_block_of_le hq hi hqy
        rw [← hrk]
      · by_cases h0 : rank S K (limitPart ξ) = 0
        · -- block entirely below every item: constant `⊥`
          right
          refine ⟨⊥, extVisibilityReplace_bot K K, ?_⟩
          intro i hi
          have hlim : limitPart (limitPart ξ + (i : ℕ)) = limitPart ξ :=
            limitPart_limitPart_add_nat ξ i
          have hrk : rank S K (limitPart ξ) = rank S K (limitPart ξ + (i : ℕ)) :=
            rank_eq_of_forall (self_le_add_nat _ i) fun q hq hqy =>
              item_le_block_of_le hq hi hqy
          refine canonicalNormalizer_of_rank_zero ?_ (by rw [← hrk]; exact h0)
          rintro ⟨q, hq, hql⟩
          exact hblock ⟨q, hq, hql.trans hlim⟩
        · -- item-free block above some item: constant plateau
          right
          refine ⟨ofOrd (Ordinal.omega0 * (rank S K (limitPart ξ) - 1 : ℕ) +
            ((K + 1 : ℕ) : Ordinal)), code_selfVis (Nat.le_succ K), ?_⟩
          intro i hi
          have hlim : limitPart (limitPart ξ + (i : ℕ)) = limitPart ξ :=
            limitPart_limitPart_add_nat ξ i
          have hrk : rank S K (limitPart ξ) = rank S K (limitPart ξ + (i : ℕ)) :=
            rank_eq_of_forall (self_le_add_nat _ i) fun q hq hqy =>
              item_le_block_of_le hq hi hqy
          rw [canonicalNormalizer_plateau ?_ ?_ ?_, ← hrk]
          · rintro ⟨⟨q, hq, hql⟩, -⟩
            exact hblock ⟨q, hq, hql.trans hlim⟩
          · rintro ⟨hm, -⟩
            rw [hlim] at hm
            exact hmem hm
          · rw [← hrk]
            exact h0
  bot_blocks := by
    intro ξ ζ hlim hbot
    rw [canonicalNormalizer_eq_bot_iff] at hbot ⊢
    obtain ⟨h0, hb⟩ := hbot
    constructor
    · rw [rank_eq_zero_iff] at h0 ⊢
      intro p hp hpz
      by_cases hpl : limitPart p = limitPart ζ
      · exact hb ⟨p, hp, hpl.trans hlim.symm⟩
      · refine h0 p hp (le_of_lt (lt_of_limitPart_lt ?_))
        rw [hlim]
        exact lt_of_le_of_ne (limitPart_mono hpz) hpl
    · rintro ⟨p, hp, hpl⟩
      exact hb ⟨p, hp, hpl.trans hlim.symm⟩

/-! ### The canonical decoder is a step shifter -/

theorem itemOfIdx_lt {u v : ℕ} (hv : v < (items S K).card) (huv : u < v) :
    itemOfIdx S K u < itemOfIdx S K v := by
  rw [itemOfIdx, itemOfIdx, dite_eq_left (lt_trans huv hv), dite_eq_left hv]
  exact ((items S K).orderEmbOfFin rfl).strictMono (Fin.mk_lt_mk.mpr huv)

theorem div_omega0_eq_of_limitPart_eq {x y : Ordinal.{0}} (h : limitPart x = limitPart y) :
    x / Ordinal.omega0 = y / Ordinal.omega0 := by
  unfold limitPart at h
  exact (Ordinal.isNormal_mul_right Ordinal.omega0_pos).strictMono.injective h

/-- **The canonical decoder is monotone** (clause 4 of Def. 2.3.9 for `τ_{S,K}`). -/
theorem canonicalDecoder_mono : Monotone (canonicalDecoder S K) := by
  intro a b hab
  rcases ExtOrd.cases a with rfl | rfl | ⟨y, rfl⟩
  · rw [canonicalDecoder_bot]
    exact bot_le
  · rw [top_le_iff.mp hab]
  · rcases ExtOrd.cases b with rfl | rfl | ⟨y', rfl⟩
    · exact absurd hab (not_ofOrd_le_bot y)
    · rw [canonicalDecoder_top]
      exact le_top
    · have hyy : y ≤ y' := ofOrd_le_ofOrd.mp hab
      by_cases hy' : y' < Ordinal.omega0 * (items S K).card
      case neg =>
        rw [canonicalDecoder_topRegion hy']
        exact le_top
      have hy : y < Ordinal.omega0 * (items S K).card := lt_of_le_of_lt hyy hy'
      obtain ⟨hu, hlimy⟩ := blockIdx_lt hy
      obtain ⟨hu', hlimy'⟩ := blockIdx_lt hy'
      have hpmem : blockItem S K y ∈ items S K := itemOfIdx_mem hu
      have hp'mem : blockItem S K y' ∈ items S K := itemOfIdx_mem hu'
      have hfp_high : ¬ finitePart (blockItem S K y) = 0 → K + 1 ≤ finitePart
          (blockItem S K y) := by
        intro h0
        rcases items_fp hpmem with hz | hh
        · exact absurd hz h0
        · exact hh
      have hfp'_high : ¬ finitePart (blockItem S K y') = 0 →
          K + 1 ≤ finitePart (blockItem S K y') := by
        intro h0
        rcases items_fp hp'mem with hz | hh
        · exact absurd hz h0
        · exact hh
      have huu : ordToNat (y / Ordinal.omega0) ≤ ordToNat (y' / Ordinal.omega0) := by
        have hmul : Ordinal.omega0 * ((ordToNat (y / Ordinal.omega0) : ℕ) : Ordinal) ≤
            Ordinal.omega0 * ((ordToNat (y' / Ordinal.omega0) : ℕ) : Ordinal) := by
          rw [← hlimy, ← hlimy']
          exact limitPart_mono hyy
        exact Nat.cast_le.mp
          ((Ordinal.isNormal_mul_right Ordinal.omega0_pos).strictMono.le_iff_le.mp hmul)
      rcases Nat.lt_or_ge (ordToNat (y / Ordinal.omega0)) (ordToNat (y' / Ordinal.omega0))
        with hlt | hge
      · -- distinct code blocks: chain through `hi(p) ≤ lo(p')`
        have hpp' : blockItem S K y < blockItem S K y' := itemOfIdx_lt hu' hlt
        have hhi : canonicalDecoder S K (ofOrd y) ≤
            ofOrd (if finitePart (blockItem S K y) = 0
              then blockItem S K y + (K : Ordinal) else blockItem S K y) := by
          by_cases h0 : finitePart (blockItem S K y) = 0
          · rw [canonicalDecoder_interval hy h0, ite_eq_left h0]
            exact ofOrd_le_ofOrd.mpr
              (add_le_add_right (Nat.cast_le.mpr (min_le_right _ _)) _)
          · rw [ite_eq_right h0]
            by_cases hfp : finitePart y ≤ K
            · rw [canonicalDecoder_singLow hy h0 hfp]
              exact ofOrd_le_ofOrd.mpr (le_of_lt (decoderLow_lt (hfp_high h0)))
            · rw [canonicalDecoder_singHigh hy h0 hfp]
        have hlo : ofOrd (if finitePart (blockItem S K y') = 0 then blockItem S K y'
            else decoderLow S K (blockItem S K y')) ≤ canonicalDecoder S K (ofOrd y') := by
          by_cases h0' : finitePart (blockItem S K y') = 0
          · rw [canonicalDecoder_interval hy' h0', ite_eq_left h0']
            exact ofOrd_le_ofOrd.mpr (self_le_add_nat _ _)
          · rw [ite_eq_right h0']
            by_cases hfp' : finitePart y' ≤ K
            · rw [canonicalDecoder_singLow hy' h0' hfp']
            · rw [canonicalDecoder_singHigh hy' h0' hfp']
              exact ofOrd_le_ofOrd.mpr (le_of_lt (decoderLow_lt (hfp'_high h0')))
        refine le_trans hhi (le_trans (ofOrd_le_ofOrd.mpr ?_) hlo)
        by_cases h0 : finitePart (blockItem S K y) = 0
        · rw [ite_eq_left h0]
          have hplim : limitPart (blockItem S K y) = blockItem S K y :=
            eq_limitPart_of_finitePart_eq_zero h0
          by_cases h0' : finitePart (blockItem S K y') = 0
          · rw [ite_eq_left h0']
            have hplim' : limitPart (blockItem S K y') = blockItem S K y' :=
              eq_limitPart_of_finitePart_eq_zero h0'
            have hll : limitPart (blockItem S K y) < limitPart (blockItem S K y') := by
              rw [hplim, hplim']
              exact hpp'
            have hstep := limitPart_add_omega0_le hll
            rw [hplim, hplim'] at hstep
            exact le_of_lt (lt_of_lt_of_le
              (add_lt_add_right (Ordinal.natCast_lt_omega0 K) _) hstep)
          · rw [ite_eq_right h0']
            refine le_trans ?_ (le_decoderLow_left _)
            have hlp : blockItem S K y ≤ limitPart (blockItem S K y') := by
              rw [← hplim]
              exact limitPart_mono hpp'.le
            exact add_le_add hlp le_rfl
        · rw [ite_eq_right h0]
          by_cases h0' : finitePart (blockItem S K y') = 0
          · rw [ite_eq_left h0']
            exact hpp'.le
          · rw [ite_eq_right h0']
            exact item_le_decoderLow hpmem hpp'
      · -- the same code block
        have hueq : ordToNat (y / Ordinal.omega0) = ordToNat (y' / Ordinal.omega0) :=
          le_antisymm huu hge
        have hpe : blockItem S K y = blockItem S K y' := by
          rw [blockItem, blockItem, hueq]
        have hlimeq : limitPart y = limitPart y' := by
          rw [hlimy, hlimy', hueq]
        have hfyy : finitePart y ≤ finitePart y' := finitePart_le_of_le hlimeq hyy
        by_cases h0 : finitePart (blockItem S K y) = 0
        · rw [canonicalDecoder_interval hy h0,
            canonicalDecoder_interval hy' (by rw [← hpe]; exact h0), ← hpe]
          exact ofOrd_le_ofOrd.mpr
            (add_le_add_right (Nat.cast_le.mpr (min_le_min hfyy le_rfl)) _)
        · by_cases hfp : finitePart y ≤ K
          · by_cases hfp' : finitePart y' ≤ K
            · rw [canonicalDecoder_singLow hy h0 hfp,
                canonicalDecoder_singLow hy' (by rw [← hpe]; exact h0) hfp', ← hpe]
            · rw [canonicalDecoder_singLow hy h0 hfp,
                canonicalDecoder_singHigh hy' (by rw [← hpe]; exact h0) hfp', ← hpe]
              exact ofOrd_le_ofOrd.mpr (le_of_lt (decoderLow_lt (hfp_high h0)))
          · have hfp' : ¬ finitePart y' ≤ K := fun h => hfp (le_trans hfyy h)
            rw [canonicalDecoder_singHigh hy h0 hfp,
              canonicalDecoder_singHigh hy' (by rw [← hpe]; exact h0) hfp', hpe]

/-- **`τ_{S,K}` is a `K`-step shifter** (note §3): the code side has the same block geometry
with exactly one item per block, so the same case split applies. -/
theorem isStepShifter_canonicalDecoder :
    IsStepShifter K (canonicalDecoder S K) where
  map_bot := rfl
  mono := canonicalDecoder_mono
  selfVis := by
    intro x k hk hx
    rcases ExtOrd.cases x with rfl | rfl | ⟨y, rfl⟩
    · rfl
    · rfl
    · have hfp : k ≤ finitePart y := by
        rcases (extVisibilityReplace_self_iff _ _).mp hx with h | h | ⟨α, hα, hα_fp⟩
        · exact absurd h (ofOrd_ne_bot y)
        · exact absurd h (ofOrd_ne_top y)
        · rw [ofOrd_inj.mp hα]
          exact hα_fp
      by_cases hy : y < Ordinal.omega0 * (items S K).card
      case neg =>
        rw [canonicalDecoder_topRegion hy]
        rfl
      obtain ⟨hu, -⟩ := blockIdx_lt hy
      have hpmem : blockItem S K y ∈ items S K := itemOfIdx_mem hu
      by_cases h0 : finitePart (blockItem S K y) = 0
      · rw [canonicalDecoder_interval hy h0]
        refine (extVisibilityReplace_self_iff _ _).mpr (Or.inr (Or.inr ⟨_, rfl, ?_⟩))
        have hplim : limitPart (blockItem S K y) = blockItem S K y :=
          eq_limitPart_of_finitePart_eq_zero h0
        rw [show blockItem S K y + ((min (finitePart y) K : ℕ) : Ordinal) =
            limitPart (blockItem S K y) + ((min (finitePart y) K : ℕ) : Ordinal) by
          rw [hplim], finitePart_limitPart_add_nat]
        exact le_min hfp hk
      · by_cases hfpy : finitePart y ≤ K
        · rw [canonicalDecoder_singLow hy h0 hfpy]
          refine (extVisibilityReplace_self_iff _ _).mpr (Or.inr (Or.inr ⟨_, rfl, ?_⟩))
          exact le_trans hk (le_finitePart_decoderLow _)
        · rw [canonicalDecoder_singHigh hy h0 hfpy]
          refine (extVisibilityReplace_self_iff _ _).mpr (Or.inr (Or.inr ⟨_, rfl, ?_⟩))
          rcases items_fp hpmem with hz | hh
          · exact absurd hz h0
          · omega
  blockwise := by
    intro ξ
    by_cases hy : limitPart ξ < Ordinal.omega0 * (items S K).card
    case neg =>
      right
      refine ⟨⊤, extVisibilityReplace_top K K, ?_⟩
      intro i _hi
      refine canonicalDecoder_topRegion ?_
      rw [not_lt] at hy ⊢
      exact le_trans hy (self_le_add_nat _ i)
    · obtain ⟨hu, -⟩ := blockIdx_lt hy
      have hyi : ∀ i : ℕ, limitPart ξ + (i : Ordinal) < Ordinal.omega0 * (items S K).card := by
        intro i
        refine lt_of_lt_of_le (add_lt_add_right (Ordinal.natCast_lt_omega0 i) _) ?_
        have h1 : limitPart (limitPart ξ) <
            limitPart (Ordinal.omega0 * ((items S K).card : Ordinal)) := by
          rw [limitPart_idem, limitPart_omega0_mul]
          exact hy
        have h2 := limitPart_add_omega0_le h1
        rw [limitPart_idem, limitPart_omega0_mul] at h2
        exact h2
      have hblockItem : ∀ i : ℕ,
          blockItem S K (limitPart ξ + (i : ℕ)) = blockItem S K (limitPart ξ) := by
        intro i
        rw [blockItem, blockItem, div_omega0_eq_of_limitPart_eq
          ((limitPart_limitPart_add_nat ξ i).trans (limitPart_idem ξ).symm)]
      by_cases h0 : finitePart (blockItem S K (limitPart ξ)) = 0
      · left
        refine ⟨blockItem S K (limitPart ξ), h0, ?_⟩
        intro i hi
        have hfpi : finitePart (limitPart ξ + (i : ℕ)) = i := finitePart_limitPart_add_nat ξ i
        rw [canonicalDecoder_interval (hyi i) (by rw [hblockItem i]; exact h0),
          hblockItem i, hfpi, min_eq_left hi]
      · right
        refine ⟨ofOrd (decoderLow S K (blockItem S K (limitPart ξ))), ?_, ?_⟩
        · exact (extVisibilityReplace_self_iff _ _).mpr
            (Or.inr (Or.inr ⟨_, rfl, le_finitePart_decoderLow _⟩))
        · intro i hi
          have hfpi : finitePart (limitPart ξ + (i : ℕ)) = i := finitePart_limitPart_add_nat ξ i
          rw [canonicalDecoder_singLow (hyi i) (by rw [hblockItem i]; exact h0)
            (by rw [hfpi]; exact hi), hblockItem i]
  bot_blocks := by
    intro ξ ζ _hlim hbot
    exfalso
    by_cases hy : ξ < Ordinal.omega0 * (items S K).card
    · by_cases h0 : finitePart (blockItem S K ξ) = 0
      · rw [canonicalDecoder_interval hy h0] at hbot
        exact ofOrd_ne_bot _ hbot
      · by_cases hfp : finitePart ξ ≤ K
        · rw [canonicalDecoder_singLow hy h0 hfp] at hbot
          exact ofOrd_ne_bot _ hbot
        · rw [canonicalDecoder_singHigh hy h0 hfp] at hbot
          exact ofOrd_ne_bot _ hbot
    · rw [canonicalDecoder_topRegion hy] at hbot
      exact top_ne_bot hbot

/-! ### The retraction: decoding inverts encoding on tracked labels -/

/-- `τ_{S,K} ∘ ν_{S,K}` is the identity on `⊥`, `⊤`, and the tracked ordinals `S`. -/
theorem canonicalDecoder_canonicalNormalizer {x : ExtOrd}
    (hx : x = ⊥ ∨ x = ⊤ ∨ ∃ s ∈ S, x = ofOrd s) :
    canonicalDecoder S K (canonicalNormalizer S K x) = x := by
  rcases hx with rfl | rfl | ⟨s, hs, rfl⟩
  · rfl
  · rw [canonicalNormalizer_top]
    refine canonicalDecoder_topRegion ?_
    rw [not_lt]
    exact self_le_add_nat _ _
  · by_cases hfp : finitePart s ≤ K
    · -- interval-item block: the affine code decodes affinely
      have hmem : limitPart s ∈ items S K := limitPart_mem_items hs hfp
      have hrk : rank S K s = idx S K (limitPart s) + 1 := by
        have h1 : rank S K (limitPart s) = rank S K s :=
          rank_eq_of_forall (limitPart_le s) fun p hp hpy =>
            item_le_block_of_le hp hfp (by rwa [decomposition])
        rw [← h1, rank_item hmem]
      rw [canonicalNormalizer_affine hmem hfp]
      have hidx : rank S K s - 1 = idx S K (limitPart s) := by omega
      rw [hidx]
      have hylt : Ordinal.omega0 * (idx S K (limitPart s) : Ordinal) + (finitePart s : Ordinal)
          < Ordinal.omega0 * ((items S K).card : Ordinal) :=
        code_add_lt_mul (Nat.cast_lt.mpr (idx_lt_card hmem)) _
      have hbi : blockItem S K
          (Ordinal.omega0 * (idx S K (limitPart s) : Ordinal) + (finitePart s : Ordinal))
          = limitPart s := by
        rw [blockItem_code, itemOfIdx_idx hmem]
      rw [canonicalDecoder_interval hylt (by rw [hbi]; exact finitePart_limitPart s), hbi,
        finitePart_code, min_eq_left hfp, decomposition]
    · -- singleton item: the plateau code decodes to the item itself
      rw [not_le] at hfp
      have hmem : s ∈ items S K := mem_items_of_high hs (by omega)
      have h3b : ¬ ((∃ p ∈ items S K, limitPart p = limitPart s) ∧
          ∀ p ∈ items S K, limitPart p = limitPart s → s < p) := by
        rintro ⟨-, hall⟩
        exact absurd (hall s hmem rfl) (lt_irrefl s)
      have haff : ¬ (limitPart s ∈ items S K ∧ finitePart s ≤ K) := by
        rintro ⟨-, h⟩
        omega
      have h0 : rank S K s ≠ 0 := Nat.one_le_iff_ne_zero.mp (rank_pos_of_item hmem le_rfl)
      rw [canonicalNormalizer_plateau h3b haff h0]
      have hidx : rank S K s - 1 = idx S K s := by
        rw [rank_item hmem]
        omega
      rw [hidx]
      have hylt : Ordinal.omega0 * (idx S K s : Ordinal) + ((K + 1 : ℕ) : Ordinal)
          < Ordinal.omega0 * ((items S K).card : Ordinal) :=
        code_add_lt_mul (Nat.cast_lt.mpr (idx_lt_card hmem)) _
      have hbi : blockItem S K
          (Ordinal.omega0 * (idx S K s : Ordinal) + ((K + 1 : ℕ) : Ordinal)) = s := by
        rw [blockItem_code, itemOfIdx_idx hmem]
      have h0' : ¬ finitePart (blockItem S K
          (Ordinal.omega0 * (idx S K s : Ordinal) + ((K + 1 : ℕ) : Ordinal))) = 0 := by
        rw [hbi]
        omega
      have hfp' : ¬ finitePart
          (Ordinal.omega0 * (idx S K s : Ordinal) + ((K + 1 : ℕ) : Ordinal)) ≤ K := by
        rw [finitePart_code]
        omega
      rw [canonicalDecoder_singHigh hylt h0' hfp', hbi]

/-! ### The NF Lemma (note §3, Lemma 3.A; faithful Lemmas 2.3.3/2.3.15) -/

/-- **Encoding half of the NF Lemma**: every labelling of a family of grades `≤ K`
transforms onto its canonical coded form, `r ⇒ ⌜r⌝_K = ν_{S,K} ∘ r`, with the direct witness
`(g_K, ν_{S,K})` — for every `S`, with no hypotheses on `r`.  The clause-5 case split
(`k ≤ K` unguarded commutation; `k > K` the `⊥`-fiber block-closure) is
`IsStepShifter.clause5`. -/
theorem TransformsTo.toCanonical {D : Type*} {grade : D → ℕ} {K : ℕ}
    (hK : ∀ d, grade d ≤ K) (S : Finset Ordinal.{0}) (r : D → ExtOrd) :
    TransformsTo grade r (fun d => canonicalNormalizer S K (r d)) :=
  isStepShifter_canonicalNormalizer.transformsTo hK r

/-- **Decoding half of the NF Lemma**: the canonical coded form transforms back,
`⌜r⌝_K ⇒ r`, with the direct witness `(g_K, τ_{S,K})`, provided `S` tracks the ordinal range
of `r` (`S ⊇ ran r ∩ Ord`).  No transitivity anywhere. -/
theorem TransformsTo.ofCanonical {D : Type*} {grade : D → ℕ} {K : ℕ}
    (hK : ∀ d, grade d ≤ K) {S : Finset Ordinal.{0}} {r : D → ExtOrd}
    (hS : ∀ (d : D) (s : Ordinal.{0}), r d = ofOrd s → s ∈ S) :
    TransformsTo grade (fun d => canonicalNormalizer S K (r d)) r := by
  have key : TransformsTo grade (fun d => canonicalNormalizer S K (r d))
      (fun d => canonicalDecoder S K (canonicalNormalizer S K (r d))) :=
    isStepShifter_canonicalDecoder.transformsTo hK _
  have heq : (fun d => canonicalDecoder S K (canonicalNormalizer S K (r d))) = r := by
    funext d
    refine canonicalDecoder_canonicalNormalizer ?_
    rcases ExtOrd.cases (r d) with h | h | ⟨t, h⟩
    · exact Or.inl h
    · exact Or.inr (Or.inl h)
    · exact Or.inr (Or.inr ⟨t, hS d t h, h⟩)
  rwa [heq] at key

/-- The **NF Lemma, two-sided**: `r ⇔ ⌜r⌝_K` (note §3, Lemma 3.A). -/
theorem Equivalent.canonical {D : Type*} {grade : D → ℕ} {K : ℕ}
    (hK : ∀ d, grade d ≤ K) {S : Finset Ordinal.{0}} {r : D → ExtOrd}
    (hS : ∀ (d : D) (s : Ordinal.{0}), r d = ofOrd s → s ∈ S) :
    Equivalent grade r (fun d => canonicalNormalizer S K (r d)) :=
  ⟨TransformsTo.toCanonical hK S r, TransformsTo.ofCanonical hK hS⟩

/-- The canonical form of an orderly labelling is orderly (`ν_{S,K}` preserves
self-visibility at every threshold `≤ K`). -/
theorem IsOrderly.canonical {D : Type*} {grade : D → ℕ} {K : ℕ} (hK : ∀ d, grade d ≤ K)
    (S : Finset Ordinal.{0}) {r : D → ExtOrd} (hr : IsOrderly grade r) :
    IsOrderly grade (fun d => canonicalNormalizer S K (r d)) :=
  fun d =>
    (isStepShifter_canonicalNormalizer.selfVis (r d) (grade d) (hK d) (hr d).symm).symm

end Transform

/-! ### The finite coded inventory, combinatorial level (note §4) -/

namespace ExtOrd

/-- The **coded alphabet** at block bound `t` and grade bound `K` (note §§3–4): `⊥` together
with the codes `ω·u + m`, `u ≤ t`, `m ≤ K+1` — a `Finset`. -/
noncomputable def codedAlphabet (t K : ℕ) : Finset ExtOrd :=
  insert ⊥ ((Finset.range (t + 1) ×ˢ Finset.range (K + 2)).image
    fun um => ofOrd (Ordinal.omega0 * um.1 + um.2))

theorem mem_codedAlphabet_iff {t K : ℕ} {x : ExtOrd} :
    x ∈ codedAlphabet t K ↔
      x = ⊥ ∨ ∃ u m : ℕ, u ≤ t ∧ m ≤ K + 1 ∧ x = ofOrd (Ordinal.omega0 * u + m) := by
  simp only [codedAlphabet, Finset.mem_insert, Finset.mem_image, Finset.mem_product,
    Finset.mem_range]
  constructor
  · rintro (h | ⟨⟨u, m⟩, ⟨hu, hm⟩, rfl⟩)
    · exact Or.inl h
    · exact Or.inr ⟨u, m, by omega, by omega, rfl⟩
  · rintro (h | ⟨u, m, hu, hm, rfl⟩)
    · exact Or.inl h
    · exact Or.inr ⟨⟨u, m⟩, ⟨by omega, by omega⟩, rfl⟩

/-- Every coded-alphabet value is a coded label at grade bound `K` (`ExtOrd.IsCodedLabel`,
the `grade+1` convention of Lemma 2.5.13). -/
theorem isCodedLabel_of_mem_codedAlphabet {t K : ℕ} {x : ExtOrd}
    (h : x ∈ codedAlphabet t K) : IsCodedLabel K x := by
  rcases mem_codedAlphabet_iff.mp h with h | ⟨u, m, -, hm, rfl⟩
  · exact Or.inl h
  · exact Or.inr ⟨u, m, hm, rfl⟩

/-- **The finite inventory at the combinatorial level** (note §4; the counting content of
Lemmas 4.3.4/4.3.9/4.3.11): over a finite family, the labellings with values in the coded
alphabet form a finite set. -/
theorem codedLabellings_finite (D : Type*) [Finite D] (t K : ℕ) :
    {F : D → ExtOrd | ∀ d, F d ∈ codedAlphabet t K}.Finite := by
  have h : {F : D → ExtOrd | ∀ d, F d ∈ codedAlphabet t K} =
      Set.pi Set.univ fun _ : D => (codedAlphabet t K : Set ExtOrd) := by
    ext F
    simp [Set.mem_pi]
  rw [h]
  exact Set.Finite.pi fun _ => (codedAlphabet t K).finite_toSet

/-- The (coded labelling, coded cutoff) pairs over a finite family form a finite set — the
shape of the per-pair inventory `I_{B,j}` (note §4), one cell per pair.  (The inventory
membership *conditions* and the scheme extension are #121 PR 3, gated on #128.) -/
theorem codedInventory_finite (D : Type*) [Finite D] (t K : ℕ) :
    {Fc : (D → ExtOrd) × ExtOrd | (∀ d, Fc.1 d ∈ codedAlphabet t K) ∧
      Fc.2 ∈ codedAlphabet t K}.Finite := by
  refine Set.Finite.subset
    (Set.Finite.prod (codedLabellings_finite D t K) (codedAlphabet t K).finite_toSet) ?_
  rintro ⟨F, c⟩ ⟨h1, h2⟩
  exact ⟨h1, h2⟩

end ExtOrd

namespace Transform

variable {S : Finset Ordinal.{0}} {K : ℕ}

/-- Canonical forms take values in the coded alphabet at block bound `≥ S.card` (note §4):
the inventory of canonical forms is finite. -/
theorem canonicalNormalizer_mem_codedAlphabet {t : ℕ} (ht : S.card ≤ t) (x : ExtOrd) :
    canonicalNormalizer S K x ∈ ExtOrd.codedAlphabet t K := by
  rw [ExtOrd.mem_codedAlphabet_iff]
  rcases canonicalNormalizer_blockIdx_le x with h | ⟨u, m, hu, hm, h⟩
  · exact Or.inl h
  · exact Or.inr ⟨u, m, le_trans hu (le_trans items_card_le ht), hm, h⟩

end Transform

open Transform in
/-- **Normalization Closure (NC)** — note §6 / issue #128, verbatim: the canonical image of
a respecting labelling respects.  Quantified over a graded family (a lower set `D.below BJ`
of a cell scheme — finite, since `Cell D` is a `Fin`), a semantics, a labelling `r`
respecting it (`RespectsSemanticsBelow`), a grade bound `K` for the family, and the
canonical normalizer `ν_{S,K}` for any `S ⊇ ran r ∩ Ord`.

**Stated only — not proved, not assumed anywhere in this repository** (blocked-math, #128).
Known: `r ⇒ ν∘r` and `ν∘r ⇒ r` hold unconditionally (`TransformsTo.toCanonical`,
`TransformsTo.ofCanonical`), so (NC) is one instance of existential `⇒`-transitivity, which
is open (Lemma 2.3.14's printed composite witness is refuted, KVC-d5); the pushforward
composite witness for (NC) itself is refuted below
(`normalizationClosure_pushforward_fails`), so any proof requires a re-derived witness. -/
def NormalizationClosure : Prop :=
  ∀ (ι : Type) [DecidableEq ι] (A : Finset ι) (D : CellScheme A) (sem : Semantics D)
    (BJ : Finset ι × ℕ) (r : D.below BJ → ExtOrd) (K : ℕ) (S : Finset Ordinal.{0}),
    (∀ d : D.below BJ, D.grade d.1 ≤ K) →
    RespectsSemanticsBelow sem BJ r →
    (∀ (d : D.below BJ) (s : Ordinal.{0}), r d = ExtOrd.ofOrd s → s ∈ S) →
    RespectsSemanticsBelow sem BJ fun d => canonicalNormalizer S K (r d)

namespace Transform

/-! ### Compiled refutations (note §3 and §6) -/

section Refutations

private theorem two_le_cast : ((2 : ℕ) : Ordinal.{0}) = 2 := by
  rw [Nat.cast_ofNat]

private theorem fp_omega_add_two : finitePart (Ordinal.omega0 + 2) = 2 := by
  have h := finitePart_limitPart_add_nat Ordinal.omega0 2
  rwa [limitPart_omega0, two_le_cast] at h

private theorem lim_omega_add_two : limitPart (Ordinal.omega0 + 2) = Ordinal.omega0 := by
  have h := limitPart_limitPart_add_nat Ordinal.omega0 2
  rwa [limitPart_omega0, two_le_cast] at h

private theorem omega_lt_add_two : (Ordinal.omega0 : Ordinal.{0}) < Ordinal.omega0 + 2 := by
  conv_lhs => rw [← add_zero Ordinal.omega0]
  exact add_lt_add_right (show (0 : Ordinal.{0}) < 2 from by
    exact_mod_cast (by omega : (0 : ℕ) < 2)) _

private theorem omega_le_add_two : (Ordinal.omega0 : Ordinal.{0}) ≤ Ordinal.omega0 + 2 :=
  le_of_lt omega_lt_add_two

private theorem items_example :
    items {Ordinal.omega0 + 2} 1 = {Ordinal.omega0 + 2} := by
  rw [items, Finset.filter_singleton, Finset.filter_singleton,
    ite_eq_right (by rw [fp_omega_add_two]; omega),
    ite_eq_left (by rw [fp_omega_add_two]), Finset.image_empty, Finset.empty_union]

/-- `ν_{{ω+2},1}` is `⊥` on every ordinal below `ω` (all of `[0, ω)` is below every item, in
an item-free block). -/
private theorem nu_bot_small {z : Ordinal.{0}} (hz : z < Ordinal.omega0) :
    canonicalNormalizer {Ordinal.omega0 + 2} 1 (ofOrd z) = ⊥ := by
  refine canonicalNormalizer_of_rank_zero ?_ ?_
  · rintro ⟨p, hp, hpl⟩
    rw [items_example, Finset.mem_singleton] at hp
    subst hp
    rw [lim_omega_add_two] at hpl
    exact absurd hpl (ne_of_gt (lt_of_le_of_lt (limitPart_le z) hz))
  · rw [rank, items_example, Finset.filter_singleton,
      ite_eq_right (by rw [not_le]; exact lt_of_lt_of_le hz omega_le_add_two),
      Finset.card_empty]

/-- `ν_{{ω+2},1}` sends the tracked singleton `ω+2` to its plateau code `2`. -/
private theorem nu_omega_add_two :
    canonicalNormalizer {Ordinal.omega0 + 2} 1 (ofOrd (Ordinal.omega0 + 2)) = ofOrd 2 := by
  have hmem : Ordinal.omega0 + 2 ∈ items {Ordinal.omega0 + 2} 1 := by
    rw [items_example]
    exact Finset.mem_singleton_self _
  have h3b : ¬ ((∃ p ∈ items {Ordinal.omega0 + 2} 1,
      limitPart p = limitPart (Ordinal.omega0 + 2)) ∧
      ∀ p ∈ items {Ordinal.omega0 + 2} 1,
        limitPart p = limitPart (Ordinal.omega0 + 2) → Ordinal.omega0 + 2 < p) := by
    rintro ⟨-, hall⟩
    exact absurd (hall _ hmem rfl) (lt_irrefl _)
  have haff : ¬ (limitPart (Ordinal.omega0 + 2) ∈ items {Ordinal.omega0 + 2} 1 ∧
      finitePart (Ordinal.omega0 + 2) ≤ 1) := by
    rintro ⟨-, hf⟩
    rw [fp_omega_add_two] at hf
    omega
  have h0 : rank {Ordinal.omega0 + 2} 1 (Ordinal.omega0 + 2) ≠ 0 :=
    Nat.one_le_iff_ne_zero.mp (rank_pos_of_item hmem le_rfl)
  rw [canonicalNormalizer_plateau h3b haff h0]
  have hrk : rank {Ordinal.omega0 + 2} 1 (Ordinal.omega0 + 2) = 1 := by
    rw [rank_item hmem, idx, items_example, Finset.filter_singleton,
      ite_eq_right (lt_irrefl _), Finset.card_empty]
  rw [hrk]
  have h11 : (1 : ℕ) - 1 = 0 := rfl
  have h12 : (1 : ℕ) + 1 = 2 := rfl
  rw [h11, h12, Nat.cast_zero, mul_zero, zero_add, two_le_cast]

/-- **The blockwise repair at the counterexample** (note §3): where the pointwise map put
`⊥`, the canonical normalizer keeps the block of `ω` out of the `⊥`-fiber —
`ν_{{ω+2},1}(ω) = ω·0 + K = 1`, the below-first-item constant of the singleton-only block. -/
theorem canonicalNormalizer_block_not_bot :
    canonicalNormalizer {Ordinal.omega0 + 2} 1 (ofOrd Ordinal.omega0) = ofOrd 1 := by
  have h1 : ∃ p ∈ items {Ordinal.omega0 + 2} 1, limitPart p = limitPart Ordinal.omega0 := by
    refine ⟨Ordinal.omega0 + 2, ?_, ?_⟩
    · rw [items_example]
      exact Finset.mem_singleton_self _
    · rw [lim_omega_add_two, limitPart_omega0]
  have h2 : ∀ p ∈ items {Ordinal.omega0 + 2} 1,
      limitPart p = limitPart Ordinal.omega0 → Ordinal.omega0 < p := by
    intro p hp _hpl
    rw [items_example, Finset.mem_singleton] at hp
    subst hp
    exact omega_lt_add_two
  have hrk : rank {Ordinal.omega0 + 2} 1 Ordinal.omega0 = 0 := by
    rw [rank, items_example, Finset.filter_singleton,
      ite_eq_right (not_le.mpr omega_lt_add_two), Finset.card_empty]
  rw [canonicalNormalizer_3b h1 h2, hrk, Nat.cast_zero, mul_zero, zero_add, Nat.cast_one]

/-- Knight's Lemma 2.3.3-style **pointwise** normalizer for `ran r = {ω+2}` at `K = 1`:
everything below the tracked singleton to `⊥`, the singleton to its code `2`, everything
above to the plateau `3`.  It tracks the singleton pointwise instead of blockwise, so its
`⊥`-fiber cuts through the block `[ω, ω+ω)`. -/
noncomputable def pointwiseNormalizer : ExtOrd → ExtOrd := fun x =>
  if x < ofOrd (Ordinal.omega0 + 2) then ⊥
  else if x = ofOrd (Ordinal.omega0 + 2) then ofOrd 2
  else ofOrd 3

/-- **Counterexample to the 2.3.3-style pointwise map** (note §3): the pointwise normalizer
fixes `⊥` and is monotone, but violates faithful clause 5 of Def. 2.3.9 under **every**
suppressor `g`: at `α = ω`, `k = i = 3` the guard `ν₀(ω) = ⊥ ≤ g 3` holds unconditionally,
yet `ν₀(ω ⊔⁺₃ 3) = ν₀(ω+3) = 3 ≠ ⊥ = ν₀(ω) ⊔⁺₃ 3`.  Its `⊥`-fiber is not block-closed —
exactly the failure the blockwise design of `canonicalNormalizer` repairs
(`canonicalNormalizer_block_not_bot`). -/
theorem pointwiseNormalizer_fails_clause5 :
    pointwiseNormalizer ⊥ = ⊥ ∧ Monotone pointwiseNormalizer ∧
      ∀ g : ℕ → ExtOrd, ¬ ∀ (α : ExtOrd) (k : ℕ), pointwiseNormalizer α ≤ g k →
        ∀ i : ℕ, i ≤ k → pointwiseNormalizer (extVisibilityReplace α k i) =
          extVisibilityReplace (pointwiseNormalizer α) k i := by
  refine ⟨?_, ?_, ?_⟩
  · unfold pointwiseNormalizer
    rw [ite_eq_left (bot_lt_ofOrd _)]
  · intro x y hxy
    unfold pointwiseNormalizer
    by_cases hx : x < ofOrd (Ordinal.omega0 + 2)
    · rw [ite_eq_left hx]
      exact bot_le
    · have hy : ¬ y < ofOrd (Ordinal.omega0 + 2) := fun h =>
        hx (lt_of_le_of_lt hxy h)
      rw [ite_eq_right hx, ite_eq_right hy]
      by_cases hxeq : x = ofOrd (Ordinal.omega0 + 2)
      · rw [ite_eq_left hxeq]
        by_cases hyeq : y = ofOrd (Ordinal.omega0 + 2)
        · rw [ite_eq_left hyeq]
        · rw [ite_eq_right hyeq]
          exact ofOrd_le_ofOrd.mpr (show (2 : Ordinal.{0}) ≤ 3 from by
            exact_mod_cast (by omega : (2 : ℕ) ≤ 3))
      · have hyeq : ¬ y = ofOrd (Ordinal.omega0 + 2) := by
          intro h
          have hxgt : ofOrd (Ordinal.omega0 + 2) < x :=
            lt_of_le_of_ne (not_lt.mp hx) (Ne.symm hxeq)
          rw [← h] at hxgt
          exact absurd hxy (not_le.mpr hxgt)
        rw [ite_eq_right hxeq, ite_eq_right hyeq]
  · intro g h
    have hguard : pointwiseNormalizer (ofOrd Ordinal.omega0) = ⊥ := by
      unfold pointwiseNormalizer
      rw [ite_eq_left (ofOrd_lt_ofOrd.mpr omega_lt_add_two)]
    have hev : extVisibilityReplace (ofOrd Ordinal.omega0) 3 3 =
        ofOrd (Ordinal.omega0 + 3) := by
      rw [extVisibilityReplace_ofOrd, visibilityReplace,
        ite_eq_left (by rw [finitePart_omega0]; omega), ordinalReplace, limitPart_omega0,
        Nat.cast_ofNat]
    have key := h (ofOrd Ordinal.omega0) 3 (by rw [hguard]; exact bot_le) 3 le_rfl
    rw [hev, hguard, extVisibilityReplace_bot] at key
    have hval : pointwiseNormalizer (ofOrd (Ordinal.omega0 + 3)) = ofOrd 3 := by
      have h23 : (Ordinal.omega0 + 2) < Ordinal.omega0 + 3 :=
        add_lt_add_right (show (2 : Ordinal.{0}) < 3 from by
          exact_mod_cast (by omega : (2 : ℕ) < 3)) _
      unfold pointwiseNormalizer
      rw [ite_eq_right (by rw [not_lt]; exact ofOrd_le_ofOrd.mpr (le_of_lt h23)),
        ite_eq_right (fun heq => absurd (ofOrd_inj.mp heq) (ne_of_gt h23))]
    rw [hval] at key
    exact ofOrd_ne_bot _ key

/-- The inner suppressor of the pushforward counterexample (note §6): `5` up to threshold
`5`, `⊥` above. -/
noncomputable def pushforwardSuppressor : ℕ → ExtOrd := fun k =>
  if k ≤ 5 then ofOrd 5 else ⊥

/-- The inner shifter of the pushforward counterexample (note §6): `⊥ ↦ ⊥`; the interval
`(⊥, ω]` to `7`; ordinals above `ω` to `ω+2`; `⊤ ↦ ⊤`.  Every clause-5 guard fails
(`7 ≰ 5`), so the pair `(pushforwardSuppressor, pushforwardShifter)` is a fully legal
Def. 2.3.9 witness pair. -/
noncomputable def pushforwardShifter : ExtOrd → ExtOrd := fun x =>
  if x = ⊥ then ⊥
  else if x ≤ ofOrd Ordinal.omega0 then ofOrd 7
  else if x = ⊤ then ⊤
  else ofOrd (Ordinal.omega0 + 2)

private theorem five_lt_omega : (5 : Ordinal.{0}) < Ordinal.omega0 := by
  have := Ordinal.natCast_lt_omega0 5
  rwa [Nat.cast_ofNat] at this

private theorem seven_lt_omega : (7 : Ordinal.{0}) < Ordinal.omega0 := by
  have := Ordinal.natCast_lt_omega0 7
  rwa [Nat.cast_ofNat] at this

private theorem fp_five : finitePart (5 : Ordinal.{0}) = 5 := by
  have := finitePart_natCast 5
  rwa [Nat.cast_ofNat] at this

/-- **The pushforward composite witness for (NC) is refuted** (note §6, new): the pair
`(g, σ) = (pushforwardSuppressor, pushforwardShifter)` satisfies **all five** clauses of
Def. 2.3.9 (first conjunct), yet its pushforward along the canonical normalizer
`ν = ν_{{ω+2},1}` — the candidate composite witness `(ν ∘ g, ν ∘ σ)` for (NC) — violates
clause 5 (second conjunct): at `α = ω`, `k = 2`, `i = 1` the composite guard
`ν(σ(ω)) = ν(7) = ⊥ ≤ ν(g 2)` holds, but
`ν(σ(ω ⊔⁺₂ 1)) = ν(σ(ω+1)) = ν(ω+2) = 2 ≠ ⊥ = ν(σ(ω)) ⊔⁺₂ 1`: the legal inner shifter
jumps, inside a `⊔⁺₂`-orbit on which its own guard fails, out of the `ν`-fiber of `⊥`.

What is refuted is **that witness**, not (NC) itself: any proof of (NC) needs a re-derived
witness (note §6; issue #128). -/
theorem normalizationClosure_pushforward_fails :
    ((∀ n m : ℕ, n < m → pushforwardSuppressor m ≤ pushforwardSuppressor n) ∧
      (∀ n : ℕ, pushforwardSuppressor n =
        extVisibilityReplace (pushforwardSuppressor n) n n) ∧
      pushforwardShifter ⊥ = ⊥ ∧ Monotone pushforwardShifter ∧
      (∀ (α : ExtOrd) (k : ℕ), pushforwardShifter α ≤ pushforwardSuppressor k →
        ∀ i : ℕ, i ≤ k → pushforwardShifter (extVisibilityReplace α k i) =
          extVisibilityReplace (pushforwardShifter α) k i)) ∧
    (canonicalNormalizer {Ordinal.omega0 + 2} 1 (pushforwardShifter (ofOrd Ordinal.omega0)) ≤
        canonicalNormalizer {Ordinal.omega0 + 2} 1 (pushforwardSuppressor 2) ∧
      canonicalNormalizer {Ordinal.omega0 + 2} 1
          (pushforwardShifter (extVisibilityReplace (ofOrd Ordinal.omega0) 2 1)) ≠
        extVisibilityReplace (canonicalNormalizer {Ordinal.omega0 + 2} 1
          (pushforwardShifter (ofOrd Ordinal.omega0))) 2 1) := by
  have hσω : pushforwardShifter (ofOrd Ordinal.omega0) = ofOrd 7 := by
    unfold pushforwardShifter
    rw [ite_eq_right (ofOrd_ne_bot _), ite_eq_left le_rfl]
  have hg2 : pushforwardSuppressor 2 = ofOrd 5 := by
    unfold pushforwardSuppressor
    rw [ite_eq_left (by omega)]
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ?_, ?_⟩
  · -- antitone
    intro n m hnm
    unfold pushforwardSuppressor
    split_ifs with hm hn hn
    · exact le_rfl
    · exact absurd ((le_of_lt hnm).trans hm) hn
    · exact bot_le
    · exact le_rfl
  · -- self-visible
    intro n
    unfold pushforwardSuppressor
    split_ifs with hn
    · exact ((extVisibilityReplace_self_iff _ _).mpr
        (Or.inr (Or.inr ⟨5, rfl, by rw [fp_five]; omega⟩))).symm
    · rfl
  · -- `σ ⊥ = ⊥`
    unfold pushforwardShifter
    rw [ite_eq_left rfl]
  · -- monotone
    intro x y hxy
    unfold pushforwardShifter
    by_cases hxb : x = ⊥
    · rw [ite_eq_left hxb]
      exact bot_le
    · have hyb : ¬ y = ⊥ := by
        intro h
        rw [h, le_bot_iff] at hxy
        exact hxb hxy
      rw [ite_eq_right hxb, ite_eq_right hyb]
      by_cases hxω : x ≤ ofOrd Ordinal.omega0
      · rw [ite_eq_left hxω]
        by_cases hyω : y ≤ ofOrd Ordinal.omega0
        · rw [ite_eq_left hyω]
        · rw [ite_eq_right hyω]
          by_cases hyT : y = ⊤
          · rw [ite_eq_left hyT]
            exact le_top
          · rw [ite_eq_right hyT]
            exact ofOrd_le_ofOrd.mpr (le_of_lt (lt_of_lt_of_le seven_lt_omega
              omega_le_add_two))
      · have hyω : ¬ y ≤ ofOrd Ordinal.omega0 := fun h => hxω (le_trans hxy h)
        rw [ite_eq_right hxω, ite_eq_right hyω]
        by_cases hxT : x = ⊤
        · have hyT : y = ⊤ := by
            rw [hxT] at hxy
            exact top_le_iff.mp hxy
          rw [ite_eq_left hxT, ite_eq_left hyT]
        · rw [ite_eq_right hxT]
          by_cases hyT : y = ⊤
          · rw [ite_eq_left hyT]
            exact le_top
          · rw [ite_eq_right hyT]
  · -- clause 5 of the inner pair: every guard pins `σ α = ⊥`, i.e. `α = ⊥`
    intro α k hguard i hi
    have h5 : pushforwardShifter α ≤ ofOrd 5 := by
      refine le_trans hguard ?_
      unfold pushforwardSuppressor
      split_ifs
      · exact le_rfl
      · exact bot_le
    have hbot : pushforwardShifter α = ⊥ := by
      unfold pushforwardShifter at h5 ⊢
      split_ifs at h5 ⊢ with h1 h2 h3
      · rfl
      · exact absurd h5 (not_le.mpr (ofOrd_lt_ofOrd.mpr (show (5 : Ordinal.{0}) < 7 from by
          exact_mod_cast (by omega : (5 : ℕ) < 7))))
      · exact absurd h5 (not_top_le_ofOrd 5)
      · exact absurd h5 (not_le.mpr (ofOrd_lt_ofOrd.mpr
          (lt_of_lt_of_le five_lt_omega omega_le_add_two)))
    have hα : α = ⊥ := by
      by_contra hne
      unfold pushforwardShifter at hbot
      rw [ite_eq_right hne] at hbot
      split_ifs at hbot with h2 h3
      · exact ofOrd_ne_bot _ hbot
      · exact top_ne_bot hbot
      · exact ofOrd_ne_bot _ hbot
    subst hα
    rw [extVisibilityReplace_bot, hbot, extVisibilityReplace_bot]
  · -- the composite guard holds: both sides are `⊥`
    rw [hσω, hg2, nu_bot_small seven_lt_omega, nu_bot_small five_lt_omega]
  · -- but the composite commutation fails
    have hev : extVisibilityReplace (ofOrd Ordinal.omega0) 2 1 =
        ofOrd (Ordinal.omega0 + 1) := by
      rw [extVisibilityReplace_ofOrd, visibilityReplace,
        ite_eq_left (by rw [finitePart_omega0]; omega), ordinalReplace, limitPart_omega0,
        Nat.cast_one]
    have hσω1 : pushforwardShifter (ofOrd (Ordinal.omega0 + 1)) =
        ofOrd (Ordinal.omega0 + 2) := by
      have hω1 : Ordinal.omega0 < Ordinal.omega0 + 1 := by
        conv_lhs => rw [← add_zero Ordinal.omega0]
        exact add_lt_add_right zero_lt_one _
      unfold pushforwardShifter
      rw [ite_eq_right (ofOrd_ne_bot _),
        ite_eq_right (by rw [not_le]; exact ofOrd_lt_ofOrd.mpr hω1),
        ite_eq_right (ofOrd_ne_top _)]
    rw [hev, hσω1, nu_omega_add_two, hσω, nu_bot_small seven_lt_omega,
      extVisibilityReplace_bot]
    exact ofOrd_ne_bot _

end Refutations

end Transform

end VaughtConjecture.Knight

end

end _Consolidated_012

-- Source: VaughtConjecture.Knight.Type
section _Consolidated_013

/-! # Knight's stage types and horizontal restriction

Ported from Knight-VC `KnightVC/TypeSpace.lean` @ f7c7847d (`TypeSpace`, `S`, `TypeSpace.ext`,
`subsingleton_S0`, `emptyType`, `typeMap`, `typeMap_isSome_of_mem`, `typeMap_id`,
`typeMap_eq_some_of_emb`, `typeMap_comp`, `IsFaceClosed`, `isFaceClosed_iff_plan`,
`not_isFaceClosed_of_arity_ge_three`) and `KnightVC/TypeSpaceCountable.lean` (`countable_S`),
with Knight-VC's `TypeSpace n α` renamed `StageType α n`, its fields renamed to the vocabulary
of `docs/TERMINOLOGY.md` (`dom` → `scheme`, `p` → `label`, `bound` → `label_bound`), the scheme
restriction that Knight-VC inlines into `typeMap` factored out as `CellScheme.restrictFace`
(`Knight.Cell`) / `SemScheme.restrictFace` (`Knight.SemScheme`), and — the content of #88 —
Knight-VC's free, stage-bounded semantic rows (`sem`, `sem_bound`) replaced by the
**associated semantics** of the scheme (`SemScheme`, Def. 2.6.1).

A **stage type** of stage `α` on `n`-tuples (Knight, Def. 3.1.1) is a domain with its
associated semantics on `Fin n` (`SemScheme n`: a cell scheme owning its coded, consistent,
bountiful rows, the scheme complete) together with a labelling `p` of its cells, with every
label **strictly** bounded at stage `α` (`p(Ξ) ∈ {-∞} ∪ α ∪ {∞}`, i.e. `< ofOrd α` or `⊤`)
and `p` respecting the associated semantics in the faithful sense of Def. 2.5.4
(`RespectsSemantics`, locality and availability).  `S α n` is the type of stage types: this
**is** the paper's `S^α_A` (for `A = Fin n`) in record form — Def. 3.1.1 with Def. 2.6.1's
associated semantics, the paper's set-theoretic coding `⌜Ξ⌝` replaced by the scheme owning its
rows (`SemScheme`).  There is no separate row bound and no separate row field: the rows are
`t.scheme.rows`, they are stage-independent, and they are **fixed** under vertical reduction
(`Knight.Reduction`, Def. 3.1.2).  In the paper the stages `α` are limit ordinals (Def. 3.1.1
"α a limit ordinal"); `S α n` is defined for every ordinal, but the `TypeTower` instance
(`Knight.Tower.knightTower`) is indexed by the limit stages, since the faithful transport of
respect under reduction (`RespectsSemantics.truncate`, #89) needs `Order.IsSuccLimit α`.
`S α n` is countable for countable `α` (`countable_S`: countably many domains with associated
semantics, `SemScheme.countable`, times countably many strictly bounded labellings — Prop. 3.1.4
from Prop. 2.6.3(4), not from any row bound), and `S α 0` is a subsingleton.

**Horizontal restriction** (Def. 3.1.5): `typeMap f : S α n → Option (S α m)` restricts a stage
type along `f : Fin m ↪ Fin n`; it is `some (t.restrictFace f hr)` when the range of `f` is a
visible face of the plan (`hr`), and `none` otherwise — partiality is the mathematics, not an
API defect (`docs/DESIGN.md` §4).  `t.restrictFace f hr` is the face restriction of the domain
with its associated semantics (`SemScheme.restrictFace`, Prop. 2.6.3(3)) and the labels of the
visible cells; respect transports faithfully (`RespectsSemantics.restrictFace`, Lemma 2.5.5).
Its laws are the identity law `typeMap_refl` and the conditional composition law `typeMap_trans`
(`typeMap g t = some u → typeMap f u = typeMap (f.trans g) t`); both are instances of the
single characterisation `typeMap_eq_some_of_emb` (Knight-VC's theorem of the same name): a
stage type is the `f`-restriction of `t` as soon as some strictly monotone enumeration of
exactly the `f`-visible cells of `t` matches its plan, cells, labels and rows.  No type of
arity `≥ 3` is face-closed (`not_isFaceClosed_of_arity_ge_three`), since a plan on three or
more points is never the full powerset.

Knight-VC's preservation lemmas `typeMap_bandAwareControlled`, `typeMap_semBounded`,
`typeMap_bandSelfVisible`, `typeMap_semTopImpliesMinTop`, `typeMap_noTop` belong to later
consumers (band control, the one-point transfer) and are not ported here; each is immediate
from `typeMap_eq_some` and the definition of `StageType.restrictFace` (labels and rows are
read off the original type).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open VaughtConjecture.AmalgamationPlan

open CellScheme.restrictFace (toCell belowMap)

/-- A **stage type** of stage `α` on `n`-tuples — the paper's `S^α_A` in record form (Knight,
Def. 3.1.1 with the associated semantics of Def. 2.6.1; Knight-VC `TypeSpace`): a domain with
its associated semantics on `Fin n` (`SemScheme n`) and a labelling of its cells, **strictly**
bounded at stage `α` (`< ofOrd α` or `⊤`, the paper's `{-∞} ∪ α ∪ {∞}`, matching the strict
`truncExt`, #84), respecting the associated semantics in the faithful sense of Def. 2.5.4.
The rows are `scheme.rows`: stage-independent, and fixed under reduction.  The paper's stages
are limit ordinals; the tower is indexed by them (`Knight.Tower`). -/
structure StageType (α : Ordinal.{0}) (n : ℕ) where
  /-- The domain with its associated semantics (Def. 2.6.1): the cell scheme (Knight's
  "domain" of the type) owning its rows. -/
  scheme : SemScheme n
  /-- The label of each cell. -/
  label : Cell scheme.scheme → ExtOrd
  /-- Labels are strictly bounded at stage `α`: in `{-∞} ∪ α ∪ {∞}` (Def. 3.1.1). -/
  label_bound : ∀ d : Cell scheme.scheme, label d < ExtOrd.ofOrd α ∨ label d = ⊤
  /-- The labelling respects the associated semantics (Def. 2.5.4, faithful: orderliness,
  locality, availability). -/
  respects : RespectsSemantics scheme.rows label

/-- `S α n`: the stage types of stage `α` on `n`-tuples, Knight's `S^α_n`; see `StageType`. -/
abbrev S (α : Ordinal.{0}) (n : ℕ) := StageType α n

namespace StageType

variable {α : Ordinal.{0}} {m n : ℕ}

/-- Extensionality: two stage types are equal when their domains and labellings agree (`label`
depends on `scheme`, hence `HEq`); the `Prop` fields follow by proof irrelevance. -/
@[ext]
theorem ext {t₁ t₂ : S α n} (h_scheme : t₁.scheme = t₂.scheme)
    (h_label : HEq t₁.label t₂.label) : t₁ = t₂ := by
  obtain ⟨d₁, p₁, _, _⟩ := t₁
  obtain ⟨d₂, p₂, _, _⟩ := t₂
  subst h_scheme
  obtain rfl := eq_of_heq h_label
  rfl

/-- Equality of stage types from their components, with the cells of `t₂` transported along
`Fin.cast` (Knight-VC `typeSpace_eq_of_components`): this avoids `HEq` when the schemes are
only propositionally equal.  The rows are components of the domain (`scheme.rows`). -/
theorem ext_of_components {t₁ t₂ : S α n}
    (h_plan : t₁.scheme.scheme.plan = t₂.scheme.scheme.plan)
    (h_card : t₁.scheme.scheme.card = t₂.scheme.scheme.card)
    (h_cell : ∀ i, t₁.scheme.scheme.cell (Fin.cast h_card.symm i) = t₂.scheme.scheme.cell i)
    (h_label : ∀ i, t₁.label (Fin.cast h_card.symm i) = t₂.label i)
    (h_row : ∀ (Sig : Cell t₂.scheme.scheme)
      (d : t₂.scheme.scheme.below (t₂.scheme.scheme.cell Sig)),
      t₁.scheme.rows.E (Fin.cast h_card.symm Sig)
        ⟨Fin.cast h_card.symm d.1, by rw [h_cell d.1, h_cell Sig]; exact d.2⟩ =
      t₂.scheme.rows.E Sig d) :
    t₁ = t₂ := by
  obtain ⟨⟨⟨P₁, ip₁, c₁, cl₁, cm₁⟩, s₁, _, _, _, _⟩, p₁, b₁, r₁⟩ := t₁
  obtain ⟨⟨⟨P₂, ip₂, c₂, cl₂, cm₂⟩, s₂, _, _, _, _⟩, p₂, b₂, r₂⟩ := t₂
  dsimp only at h_plan h_card h_cell h_label h_row
  subst h_plan h_card
  simp only [Fin.cast_eq_self] at h_cell h_label h_row
  obtain rfl := funext h_cell
  obtain rfl : s₁ = s₂ := Semantics.ext (funext fun Sig => funext fun d => h_row Sig d)
  exact ext rfl (heq_of_eq (funext h_label))

/-! ### The stage types on `0`-tuples -/

/-- The graded plan over `Fin 0` is empty: there is no face of positive size. -/
private theorem gradedPlan_fin0_eq_empty (P : Finset (Finset (Fin 0))) :
    Plan.gradedPlan P = ∅ := by
  ext ⟨B, j⟩
  simp only [Plan.mem_gradedPlan, Plan.MemGraded, Finset.notMem_empty, iff_false, not_and,
    not_le]
  intro _ hj
  simpa [Finset.eq_empty_of_forall_notMem (fun x : Fin 0 => x.elim0) (s := B)] using hj

/-- A scheme over `Fin 0` has no cells. -/
private theorem card_eq_zero_of_fin0 (D : CellScheme (ι := Fin 0) Finset.univ) : D.card = 0 := by
  by_contra h
  have := D.cell_mem ⟨0, Nat.pos_of_ne_zero h⟩
  rw [gradedPlan_fin0_eq_empty] at this
  exact Finset.notMem_empty _ this

/-- The only plan on `Fin 0` is `{∅}`. -/
private theorem plan_eq_of_fin0 {P : Finset (Finset (Fin 0))}
    (h : Plan.IsPlan (Finset.univ : Finset (Fin 0)) P) : P = {∅} := by
  have huniv : (Finset.univ : Finset (Fin 0)) = ∅ :=
    Finset.eq_empty_of_forall_notMem (fun x => x.elim0)
  rw [huniv] at h
  ext B
  simp only [Finset.mem_singleton]
  exact ⟨fun hB => Finset.subset_empty.mp (h.subset_of_mem hB), fun hB => hB ▸ h.empty_mem⟩

/-- There is at most one stage type on `0`-tuples at each stage: the scheme has no cells and
the plan is `{∅}`. -/
instance subsingleton_zero : Subsingleton (S α 0) := by
  constructor
  rintro ⟨⟨⟨P₁, ip₁, c₁, cl₁, cm₁⟩, s₁, _, _, _, _⟩, p₁, _, _⟩
    ⟨⟨⟨P₂, ip₂, c₂, cl₂, cm₂⟩, s₂, _, _, _, _⟩, p₂, _, _⟩
  have h1 : c₁ = 0 := card_eq_zero_of_fin0 ⟨P₁, ip₁, c₁, cl₁, cm₁⟩
  have h2 : c₂ = 0 := card_eq_zero_of_fin0 ⟨P₂, ip₂, c₂, cl₂, cm₂⟩
  subst h1 h2
  obtain rfl : P₁ = P₂ := (plan_eq_of_fin0 ip₁).trans (plan_eq_of_fin0 ip₂).symm
  obtain rfl : cl₁ = cl₂ := funext fun d => d.elim0
  obtain rfl : s₁ = s₂ := Semantics.ext (funext fun d => d.elim0)
  obtain rfl : p₁ = p₂ := funext fun d => d.elim0
  rfl

/-! ### The empty type and countability -/

/-- The empty domain with its associated semantics on `Fin 0`: the canonical plan `{∅}` and
no cells.  Coding, consistency and bountifulness are vacuous (no cells); completeness is
vacuous because the graded plan over `Fin 0` is empty (`j ≤ |∅| = 0 < j`).  For `n ≥ 1` a
complete scheme must have cells, so there is no empty `SemScheme n`. -/
noncomputable def emptySemScheme : SemScheme 0 where
  scheme :=
    { plan := Plan.canonicalPlan (Finset.univ : Finset (Fin 0))
      isPlan := Plan.isPlan_canonicalPlan _
      card := 0
      cell := fun d => d.elim0
      cell_mem := fun d => d.elim0 }
  rows := { E := fun Sig => Sig.elim0, orderly := fun Sig => Sig.elim0 }
  rows_coded Sig := Sig.elim0
  consistent Sig := Sig.elim0
  bountiful _ BJ _ _ _ _ _ _ _ _ _ _ _ :=
    ⟨fun d => d.1.elim0, ⟨fun d => d.1.elim0, fun d => d.1.elim0, fun d _ _ _ => d.1.elim0⟩,
      fun d => d.1.elim0, fun d => d.1.elim0⟩
  complete BJ hBJ := by
    rw [gradedPlan_fin0_eq_empty] at hBJ
    exact absurd hBJ (Finset.notMem_empty _)

/-- The empty stage type on `0`-tuples at any stage: the empty domain, no labels (the unique
element of `S α 0`, `subsingleton_zero`). -/
noncomputable def emptyType : S α 0 where
  scheme := emptySemScheme
  label := fun d => d.elim0
  label_bound := fun d => d.elim0
  respects :=
    { orderly := fun d => d.elim0, locality := fun Sig => Sig.elim0,
      availability := fun Sig => Sig.elim0 }

/-- `S α n` is countable when `α` is countable (Knight, Prop. 3.1.4): a stage type is its
domain with associated semantics — countably many (`SemScheme.countable`, Prop. 2.6.3(4), from
countably many coded schemes) — together with finitely many labels in the countable set of
labels strictly bounded at `α` (`ExtOrd.countable_bounded_lt`).  No row bound is involved. -/
theorem countable_S (hα : α.card ≤ Cardinal.aleph0) (n : ℕ) : Countable (S α n) := by
  have := ExtOrd.countable_bounded_lt hα
  let B := {x : ExtOrd // x < ExtOrd.ofOrd α ∨ x = ⊤}
  let g : S α n → Σ X : SemScheme n, (Cell X.scheme → B) :=
    fun t => ⟨t.scheme, fun i => ⟨t.label i, t.label_bound i⟩⟩
  have hinj : Function.Injective g := by
    rintro ⟨d₁, p₁, _, _⟩ ⟨d₂, p₂, _, _⟩ h
    obtain rfl : d₁ = d₂ := congrArg Sigma.fst h
    rw [Sigma.mk.injEq, heq_eq_eq] at h
    obtain rfl : p₁ = p₂ := funext fun i => congrArg Subtype.val (congrFun h.2 i)
    rfl
  exact hinj.countable

/-! ### Horizontal restriction -/

/-- The restriction of a stage type to a visible face (Knight, Def. 3.1.5; the `some` branch
of Knight-VC `typeMap`): the face restriction of the domain with its associated semantics
(`SemScheme.restrictFace`: the restricted scheme, the rows read at the underlying visible
cells) and the labels of the visible cells; respect transports faithfully
(`RespectsSemantics.restrictFace`). -/
noncomputable def restrictFace (t : S α n) (f : Fin m ↪ Fin n)
    (hr : Finset.univ.image f ∈ t.scheme.scheme.plan) : S α m where
  scheme := t.scheme.restrictFace f hr
  label i := t.label (toCell t.scheme.scheme f hr i)
  label_bound i := t.label_bound (toCell t.scheme.scheme f hr i)
  respects := t.respects.restrictFace f hr

@[simp] theorem restrictFace_scheme (t : S α n) (f : Fin m ↪ Fin n)
    (hr : Finset.univ.image f ∈ t.scheme.scheme.plan) :
    (t.restrictFace f hr).scheme = t.scheme.restrictFace f hr := rfl

@[simp] theorem restrictFace_label (t : S α n) (f : Fin m ↪ Fin n)
    (hr : Finset.univ.image f ∈ t.scheme.scheme.plan)
    (i : Cell (t.scheme.scheme.restrictFace f hr)) :
    (t.restrictFace f hr).label i = t.label (toCell t.scheme.scheme f hr i) := rfl

@[simp] theorem restrictFace_rows_E (t : S α n) (f : Fin m ↪ Fin n)
    (hr : Finset.univ.image f ∈ t.scheme.scheme.plan)
    (Sig : Cell (t.scheme.scheme.restrictFace f hr))
    (d : (t.scheme.scheme.restrictFace f hr).below
      ((t.scheme.scheme.restrictFace f hr).cell Sig)) :
    (t.restrictFace f hr).scheme.rows.E Sig d =
      t.scheme.rows.E (toCell t.scheme.scheme f hr Sig) (belowMap t.scheme.scheme f hr Sig d) :=
  rfl

end StageType

open StageType

variable {α : Ordinal.{0}} {k m n : ℕ}

/-- **Horizontal restriction** `S^α f` (Knight, Def. 3.1.5; Knight-VC `typeMap`): the partial
restriction of a stage type along `f : Fin m ↪ Fin n`, defined exactly when the range of `f` is
a visible face of its plan.  This is the `pull` of the Knight `TypeTower` instance. -/
noncomputable def typeMap (f : Fin m ↪ Fin n) (t : S α n) : Option (S α m) :=
  if hr : Finset.univ.image f ∈ t.scheme.scheme.plan then some (t.restrictFace f hr) else none

theorem typeMap_eq_some (f : Fin m ↪ Fin n) (t : S α n)
    (hr : Finset.univ.image f ∈ t.scheme.scheme.plan) :
    typeMap f t = some (t.restrictFace f hr) :=
  dite_eq_left hr

theorem typeMap_eq_none (f : Fin m ↪ Fin n) (t : S α n)
    (hr : Finset.univ.image f ∉ t.scheme.scheme.plan) : typeMap f t = none :=
  dite_eq_right hr

/-- `typeMap f t` is defined exactly when the range of `f` is a visible face of the plan. -/
theorem typeMap_isSome_iff (f : Fin m ↪ Fin n) (t : S α n) :
    (typeMap f t).isSome ↔ Finset.univ.image f ∈ t.scheme.scheme.plan := by
  by_cases hr : Finset.univ.image f ∈ t.scheme.scheme.plan
  · simp [typeMap_eq_some f t hr, hr]
  · simp [typeMap_eq_none f t hr, hr]

theorem typeMap_isSome_of_mem (f : Fin m ↪ Fin n) (t : S α n)
    (hr : Finset.univ.image f ∈ t.scheme.scheme.plan) : (typeMap f t).isSome :=
  (typeMap_isSome_iff f t).mpr hr

/-- The characterisation of restriction (Knight-VC `typeMap_eq_some_of_emb`): `q` is the
`f`-restriction of `t` as soon as a strictly monotone `emb` enumerates exactly the `f`-visible
cells of `t` and the plan, cells, labels and rows of `q` are those of `t` read through `emb`.
The identity and composition laws below are instances. -/
theorem typeMap_eq_some_of_emb (f : Fin m ↪ Fin n) (t : S α n) (q : S α m)
    (hr : Finset.univ.image f ∈ t.scheme.scheme.plan)
    (emb : Cell q.scheme.scheme → Cell t.scheme.scheme) (emb_mono : StrictMono emb)
    (emb_visible : ∀ c, t.scheme.scheme.scope (emb c) ⊆ Finset.univ.image f)
    (visible_emb : ∀ d, t.scheme.scheme.scope d ⊆ Finset.univ.image f → ∃ c, emb c = d)
    (hplan : (t.scheme.scheme.restrictFace f hr).plan = q.scheme.scheme.plan)
    (hcell : ∀ c, t.scheme.scheme.pullCell f (emb c) = q.scheme.scheme.cell c)
    (hlabel : ∀ c, t.label (emb c) = q.label c)
    (hrow : ∀ (Sig : Cell q.scheme.scheme) (d : q.scheme.scheme.below (q.scheme.scheme.cell Sig))
      (d' : t.scheme.scheme.below (t.scheme.scheme.cell (emb Sig))),
      d'.1 = emb d.1 → t.scheme.rows.E (emb Sig) d' = q.scheme.rows.E Sig d) :
    typeMap f t = some q := by
  rw [typeMap_eq_some f t hr]
  congr 1
  have hcard : (t.restrictFace f hr).scheme.scheme.card = q.scheme.scheme.card :=
    CellScheme.restrictFace.card_restrictFace_of_emb t.scheme.scheme f hr emb_mono emb_visible
      visible_emb
  have hei : ∀ c, toCell t.scheme.scheme f hr (Fin.cast hcard.symm c) = emb c :=
    CellScheme.restrictFace.toCell_cast_eq_of_emb t.scheme.scheme f hr emb_mono emb_visible hcard
  refine ext_of_components hplan hcard (fun c => ?_) (fun c => ?_) (fun Sig d => ?_)
  · change t.scheme.scheme.pullCell f (toCell t.scheme.scheme f hr (Fin.cast hcard.symm c)) = _
    rw [hei c]; exact hcell c
  · change t.label (toCell t.scheme.scheme f hr (Fin.cast hcard.symm c)) = _
    rw [hei c]; exact hlabel c
  · have hgl : GradedLe (t.scheme.scheme.cell (emb d.1)) (t.scheme.scheme.cell (emb Sig)) :=
      (CellScheme.gradedLe_pullCell_iff t.scheme.scheme f (emb_visible d.1)).mp
        (by rw [hcell d.1, hcell Sig]; exact d.2)
    exact (t.scheme.rows.E_congr (hei Sig) (hei d.1)).trans (hrow Sig d ⟨emb d.1, hgl⟩ rfl)

/-- The identity law of restriction (Knight-VC `typeMap_id`): every face of `Fin n` visible
through the identity is visible, and the restriction along the identity is the type itself. -/
theorem typeMap_refl (t : S α n) : typeMap (Function.Embedding.refl (Fin n)) t = some t := by
  have hrng : Finset.univ.image (Function.Embedding.refl (Fin n)) = Finset.univ := by
    simp [Function.Embedding.coe_refl]
  have hr : Finset.univ.image (Function.Embedding.refl (Fin n)) ∈ t.scheme.scheme.plan := by
    rw [hrng]; exact t.scheme.scheme.isPlan.domain_mem
  refine typeMap_eq_some_of_emb _ t t hr id strictMono_id
    (fun c => by rw [hrng]; exact Finset.subset_univ _) (fun d _ => ⟨d, rfl⟩) ?_ ?_ (fun _ => rfl)
    (fun Sig d d' hd => congrArg _ (Subtype.ext hd))
  · exact Option.some_injective _
      ((CellScheme.pullbackPlan_eq_restrictFace_plan _ _ hr).symm.trans
        (Plan.pullbackPlan_refl t.scheme.scheme.isPlan))
  · intro c
    refine Prod.ext ?_ rfl
    ext i
    simp [CellScheme.pullCell]

/-- **Conditional composition** of restrictions (Knight-VC `typeMap_comp`; Knight, Lemma 3.1.6
style): if restricting `t` along `g` is defined and gives `u`, then restricting `u` further
along `f` agrees — including definedness — with restricting `t` along the composite
`f.trans g`.  Nothing is asserted when the intermediate face is invisible; this is the
`pull_trans` law of `TypeTower`. -/
theorem typeMap_trans (f : Fin k ↪ Fin m) (g : Fin m ↪ Fin n) (t : S α n) (u : S α m)
    (hu : typeMap g t = some u) : typeMap f u = typeMap (f.trans g) t := by
  have hg : Finset.univ.image g ∈ t.scheme.scheme.plan :=
    (typeMap_isSome_iff g t).mp (by rw [hu]; rfl)
  rw [typeMap_eq_some g t hg, Option.some.injEq] at hu
  subst hu
  have hguard : Finset.univ.image f ∈ (t.scheme.scheme.restrictFace g hg).plan ↔
      Finset.univ.image (f.trans g) ∈ t.scheme.scheme.plan := by
    rw [CellScheme.mem_restrictFace_plan, Finset.image_image]; rfl
  by_cases hfg : Finset.univ.image (f.trans g) ∈ t.scheme.scheme.plan
  · have hf : Finset.univ.image f ∈ (t.scheme.scheme.restrictFace g hg).plan := hguard.mpr hfg
    rw [typeMap_eq_some f _ hf]
    symm
    refine typeMap_eq_some_of_emb (f.trans g) t _ hfg
      (fun c => toCell t.scheme.scheme g hg (toCell (t.scheme.scheme.restrictFace g hg) f hf c))
      ((CellScheme.restrictFace.toCell_strictMono _ _ _).comp
        (CellScheme.restrictFace.toCell_strictMono _ _ _))
      ?_ ?_ ?_ ?_ (fun _ => rfl) ?_
    · -- the composite enumeration lands in the `f.trans g`-visible cells
      intro c x hx
      obtain ⟨y, -, rfl⟩ := Finset.mem_image.mp
        (CellScheme.restrictFace.scope_toCell_subset t.scheme.scheme g hg
          (toCell (t.scheme.scheme.restrictFace g hg) f hf c) hx)
      have hy : y ∈ (t.scheme.scheme.restrictFace g hg).scope
          (toCell (t.scheme.scheme.restrictFace g hg) f hf c) :=
        Finset.mem_filter.mpr ⟨Finset.mem_univ _, hx⟩
      obtain ⟨z, -, rfl⟩ := Finset.mem_image.mp
        (CellScheme.restrictFace.scope_toCell_subset (t.scheme.scheme.restrictFace g hg) f hf c
          hy)
      exact Finset.mem_image.mpr ⟨z, Finset.mem_univ _, rfl⟩
    · -- and exhausts them
      intro d hd
      have hdg : t.scheme.scheme.scope d ⊆ Finset.univ.image g := fun x hx => by
        obtain ⟨z, -, rfl⟩ := Finset.mem_image.mp (hd hx)
        exact Finset.mem_image.mpr ⟨f z, Finset.mem_univ _, rfl⟩
      obtain ⟨c₁, rfl⟩ := CellScheme.restrictFace.exists_toCell_eq t.scheme.scheme g hg hdg
      have hc₁ : (t.scheme.scheme.restrictFace g hg).scope c₁ ⊆ Finset.univ.image f :=
        fun y hy => by
          obtain ⟨z, -, hz⟩ := Finset.mem_image.mp (hd (Finset.mem_filter.mp hy).2)
          exact Finset.mem_image.mpr ⟨z, Finset.mem_univ _, g.injective hz⟩
      obtain ⟨c, rfl⟩ :=
        CellScheme.restrictFace.exists_toCell_eq (t.scheme.scheme.restrictFace g hg) f hf hc₁
      exact ⟨c, rfl⟩
    · -- plans: conditional composition of pullback plans
      exact Option.some_injective _
        ((CellScheme.pullbackPlan_eq_restrictFace_plan _ _ hfg).symm.trans
          ((Plan.pullbackPlan_trans f g
            (CellScheme.pullbackPlan_eq_restrictFace_plan t.scheme.scheme g hg)).symm.trans
            (CellScheme.pullbackPlan_eq_restrictFace_plan (t.scheme.scheme.restrictFace g hg) f
              hf)))
    · -- cells: pulling back twice is pulling back along the composite
      intro c
      change _ = (t.scheme.scheme.restrictFace g hg).pullCell f
        (toCell (t.scheme.scheme.restrictFace g hg) f hf c)
      refine Prod.ext ?_ rfl
      ext j
      simp [CellScheme.pullCell]
    · -- rows
      intro Sig d d' hd
      exact t.scheme.rows.E_congr rfl hd
  · have hf : Finset.univ.image f ∉ (t.scheme.scheme.restrictFace g hg).plan :=
      fun h => hfg (hguard.mp h)
    rw [typeMap_eq_none f _ hf, typeMap_eq_none _ t hfg]

/-! ### Face closure -/

/-- A stage type is **face-closed** if its restriction along every injection is defined
(Knight-VC `IsFaceClosed`). -/
def IsFaceClosed (t : S α n) : Prop :=
  ∀ (m : ℕ) (f : Fin m ↪ Fin n), (typeMap f t).isSome

/-- Face closure says exactly that every face of `Fin n` is visible. -/
theorem isFaceClosed_iff_plan (t : S α n) :
    IsFaceClosed t ↔
      ∀ (m : ℕ) (f : Fin m ↪ Fin n), Finset.univ.image f ∈ t.scheme.scheme.plan :=
  forall₂_congr fun _ f => typeMap_isSome_iff f t

/-- No stage type of arity `≥ 3` is face-closed: a plan on three or more points is never the
full powerset (`Plan.isPlan_ne_powerset`), yet face closure forces every subset to be visible.
(Knight-VC `not_isFaceClosed_of_arity_ge_three`.) -/
theorem not_isFaceClosed_of_arity_ge_three (hn : 3 ≤ n) (t : S α n) : ¬ IsFaceClosed t := by
  intro hfc
  have hplan := (isFaceClosed_iff_plan t).mp hfc
  have hfull : t.scheme.scheme.plan = (Finset.univ : Finset (Fin n)).powerset := by
    ext B
    refine ⟨fun hB => Finset.mem_powerset.mpr (t.scheme.scheme.isPlan.subset_of_mem hB),
      fun _ => ?_⟩
    have himg : (Finset.univ : Finset (Fin B.card)).image (B.orderEmbOfFin rfl).toEmbedding = B :=
      by simp
    rw [← himg]
    exact hplan _ _
  exact Plan.isPlan_ne_powerset (by rw [Finset.card_univ, Fintype.card_fin]; exact hn)
    t.scheme.scheme.isPlan hfull

end VaughtConjecture.Knight

end

end _Consolidated_013

-- Source: VaughtConjecture.Knight.FiniteRowReadback
section _Consolidated_014

/-! # Finite row readback at top-labelled cells

Elementary locality readback shared by lawful provisional lifts and the
arbitrary-ordinal ratchet, before provisional or model definitions.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight

open Value ExtOrd

namespace StageType

variable {α : Ordinal.{0}} {n : ℕ}

/-- Locality of the labelling (Def. 2.5.4(1)): the row of an `∞`-cell `Θ` at an `∞`-cell
below it is not `-∞` (else the transform could not reach the label `∞`). -/
theorem row_ne_bot_of_label_top (p : S α n) {Θ : Cell p.scheme.scheme}
    (hΘ : p.label Θ = ⊤) (Sg : p.scheme.scheme.below (p.scheme.scheme.cell Θ))
    (hSg : p.label Sg.1 = ⊤) : p.scheme.rows.E Θ Sg ≠ ⊥ := by
  obtain ⟨g, σ, -, -, hσbot, -, -, hloc⟩ := p.respects.locality Θ
  have h : min (p.label Sg.1) (p.label Θ) =
      min (σ (p.scheme.rows.E Θ Sg)) (g (p.scheme.scheme.grade Sg.1)) := hloc Sg
  rw [hSg, hΘ, min_self] at h
  intro hbot
  rw [hbot, hσbot] at h
  exact absurd h.symm (by simp)

end StageType

end VaughtConjecture.Knight

end

end _Consolidated_014
