/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Projection
public import TopologyByExample.Forcing.Cichon.Preparation.Engine

/-!
# Restrictions of a finite-support iteration

The projection to a smaller window forgets labels. On the constant ambient
type of assignments this is the identity on terms, with different orders on
the two sides. Strengthenings on an intersection can be combined without
introducing any extra requirements at coordinates outside the intersection.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Preparation.Engine

open Assignment

variable {I L : Type*} [Zero L] {d : Layout I} {E : Engine d L}
variable {s t v : Window d} {p q r : Assignment I L}

theorem splice_le (h : E.Le (s ⊓ t) p q) : E.Le t (splice s p q) q := by
  refine le_of_test fun i hi => ?_
  by_cases hs : i ∈ s
  · rw [splice_in p q hs]
    have hp : E.Le s (splice s p q) p := le_of_eqOn fun _ hj => splice_in p q hj
    exact RO.mem_of_le (hp.mono (Window.before_le hs)) (h.test (Window.mem_inf.mpr ⟨hs, hi⟩))
  · rw [splice_out p q hs, Step.refl]
    exact RO.mem_top _

theorem splice_le_left (s : Window d) (p q : Assignment I L) :
    E.Le s (splice s p q) p :=
  le_of_eqOn fun _ hi => splice_in p q hi

theorem splice_mono (h : E.Le s p q) : E.Le t (splice s p q) q :=
  splice_le (h.mono inf_le_left)

theorem le_keep (p : Assignment I L) (s : Set I) : E.Le t p (p.keep s) := by
  refine le_of_part fun i _ hi => ?_
  by_cases h : i ∈ s
  · exact (keep_in _ h).symm
  · exact (hi (keep_out _ h)).elim

theorem keep_le (p : Assignment I L) (h : s ≤ t) : E.Le s (p.keep t) p :=
  le_of_eqOn fun _ hi => keep_in _ (h hi)

/-- Strengthen a condition at two windows by combining earlier strengthenings
which are comparable on the intersection. -/
theorem jointly (hp : E.Le s p r) (hq : E.Le t q r) (h : E.Le (s ⊓ t) p q) :
    ∃ z, E.Le v z r ∧ E.Le s z p ∧ E.Le t z q := by
  have h₁ : E.Le s (splice s p q) p := splice_le_left _ _ _
  have h₂ : E.Le t (splice s p q) q := splice_le h
  have h₃ : E.Le (s ⊔ t) (splice s p q) r := le_sup.mpr ⟨h₁.trans hp, h₂.trans hq⟩
  have h₄ : E.Le (s ⊔ t) (splice (↑(s ⊔ t) : Set I) (splice s p q) r) (splice s p q) :=
    splice_le_left _ _ _
  exact ⟨_, splice_mono h₃, (h₄.mono le_sup_left).trans h₁,
    (h₄.mono le_sup_right).trans h₂⟩

variable (E)

/-- The algebra of the subiteration on a window. -/
abbrev Val (s : Window d) := RO (E.Pos s)

/-- The value associated to a condition when only the coordinates in s are observed. -/
def basic (s : Window d) (p : Assignment I L) : E.Val s := RO.principal (E.asPos s p)

/-- Restrict the comparison relation to a smaller window. -/
def restrict (_h : s ≤ t) : E.Pos t → E.Pos s := fun p => p

theorem projection (h : s ≤ t) : RO.IsProjection (E.restrict h) where
  mono := fun _ _ h' => Le.mono h' h
  onto p := ⟨p, rfl⟩
  lift q p hp := ⟨splice s p q, splice_mono hp, splice_le_left _ _ _⟩

/-- The complete embedding induced by inclusion of windows. -/
def emb (h : s ≤ t) : CompleteLatticeHom (E.Val s) (E.Val t) :=
  (E.projection h).pull

theorem emb_injective (h : s ≤ t) : Function.Injective (E.emb h) :=
  (E.projection h).pull_injective

variable {E}

theorem basic_le {a : E.Val s} : E.basic s p ≤ a ↔ E.asPos s p ∈ a :=
  RO.principal_le_iff

theorem Le.basic (h : E.Le s p q) : E.basic s p ≤ E.basic s q :=
  RO.principal_mono h

theorem basic_ne_bot (E : Engine d L) (s : Window d) (p : Assignment I L) : E.basic s p ≠ ⊥ :=
  RO.principal_ne_bot _

theorem exists_basic {a : E.Val s} (ha : a ≠ ⊥) : ∃ p, E.basic s p ≤ a :=
  let ⟨p, hp⟩ := RO.ne_bot_iff.mp ha
  ⟨p, basic_le.mpr hp⟩

theorem basic_emb {a : E.Val s} (h : s ≤ t) :
    E.basic t p ≤ E.emb h a ↔ E.basic s p ≤ a := by
  rw [basic_le, basic_le]
  exact (E.projection h).mem_pull

@[simp]
theorem emb_refl (a : E.Val s) : E.emb le_rfl a = a :=
  RO.ext fun _ => (E.projection le_rfl).mem_pull

theorem emb_emb (h : s ≤ t) (k : t ≤ v) (a : E.Val s) :
    E.emb k (E.emb h a) = E.emb (h.trans k) a := by
  apply RO.ext
  intro p
  exact (E.projection k).mem_pull.trans
    ((E.projection h).mem_pull.trans (E.projection (h.trans k)).mem_pull.symm)

theorem basic_le_emb_basic (E : Engine d L) (h : s ≤ t) (p : Assignment I L) :
    E.basic t p ≤ E.emb h (E.basic s p) :=
  (basic_emb h).mpr le_rfl

/-- Embed the Boolean value of an assignment by dropping its invisible labels. -/
theorem emb_basic (E : Engine d L) (h : s ≤ t) (p : Assignment I L) :
    E.emb h (E.basic s p) = E.basic t (p.keep s) := by
  refine le_antisymm ?_ ((basic_emb h).mpr (keep_le p le_rfl).basic)
  refine RO.le_iff.mpr fun q hq => RO.mem_principal_iff.mpr fun r hr => ?_
  have hqr : E.basic s r ≤ E.basic s p :=
    (basic_emb h).mp (basic_le.mpr (RO.mem_of_le hr hq))
  obtain ⟨z, hzr, hzp⟩ := RO.mem_principal_iff.mp (basic_le.mp hqr) r le_rfl
  refine ⟨_, splice_mono hzr, ?_⟩
  refine le_of_test fun i hi => ?_
  by_cases his : i ∈ s
  · rw [keep_in p his]
    exact ((splice_le_left s z r).trans hzp).test his
  · rw [keep_out p his, Step.weakest]
    exact RO.mem_top _

theorem basic_le_of_dense {a : E.Val s} (h : ∀ q, E.Le s q p → ∃ r, E.Le s r q ∧
    E.basic s r ≤ a) : E.basic s p ≤ a := by
  refine basic_le.mpr (RO.mem_of_dense fun q hq => ?_)
  obtain ⟨r, hr, hra⟩ := h q hq
  exact ⟨r, hr, basic_le.mp hra⟩

theorem basic_iSup {α : Sort*} {f : α → E.Val s} :
    E.basic s p ≤ ⨆ i, f i ↔ ∀ q, E.Le s q p → ∃ r, E.Le s r q ∧ ∃ i, E.basic s r ≤ f i := by
  simp only [basic_le]
  exact RO.mem_iSup

theorem basic_refine {a : E.Val s} (h : E.basic s p ⊓ a ≠ ⊥) :
    ∃ q, E.Le s q p ∧ E.basic s q ≤ a := by
  obtain ⟨q, hq⟩ := RO.ne_bot_iff.mp h
  obtain ⟨r, hr, hrp⟩ := RO.mem_principal_iff.mp (RO.mem_inf.mp hq).1 q le_rfl
  exact ⟨r, hrp, basic_le.mpr (RO.mem_of_le hr (RO.mem_inf.mp hq).2)⟩

theorem basic_drop (h : s ≤ t) (p : Assignment I L) {a : E.Val s}
    (h₁ : E.basic s p ⊓ a ≠ ⊥) : E.basic t p ⊓ E.emb h a ≠ ⊥ := by
  obtain ⟨q, hq, hqa⟩ := basic_refine h₁
  exact fun he => basic_ne_bot E t (splice s q p)
    (bot_unique ((le_inf (Le.basic (splice_mono hq))
      ((basic_emb h).mpr ((splice_le_left s q p).basic.trans hqa))).trans he.le))

end TopologyByExample.Forcing.Preparation.Engine
