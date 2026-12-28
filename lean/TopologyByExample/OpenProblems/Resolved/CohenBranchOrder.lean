/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.IntervalBranches.Closure

/-!
# A common order for two splitting trees

Order nodes by the first enumerated branch containing them, breaking ties
by height. Each node then has fewer than continuum many predecessors.
At a node we may choose splitting rows simultaneously for that many
relations, provided each is determined by earlier choices.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CohenProducts

/-- The time of a split, with an entire branch allowed at each index. -/
abbrev Time := (𝔠 : Cardinal.{0}).ord.ToType ×ₗ OmegaOne

/-- The times of all nodes in both trees. -/
structure Schedule {X N : Type} (path : X → OmegaOne → N) where
  /-- Distinct nodes, even in different trees, have distinct times. -/
  time : Bool × N ↪ Time
  /-- Ancestors come first. -/
  earlier : ∀ b x i j, i < j → time (b, path x i) < time (b, path x j)

variable {X N : Type}

/-- Enumerate both sets of branches together. -/
theorem schedule {path : X → OmegaOne → N} (hX : #X ≤ 𝔠)
    (onto : ∀ t, ∃ x i, path x i = t)
    (ht : ∀ x y i j, path x i = path y j → i = j)
    (down : ∀ x y i j, path x i = path y i → j < i → path x j = path y j) :
    Nonempty (Schedule path) := by
  let I := (𝔠 : Cardinal.{0}).ord.ToType
  have hI : #(Bool × X) ≤ #I := by
    rw [mk_prod, lift_id, lift_id, show #I = 𝔠 from mk_ord_toType _]
    exact mul_le_of_le aleph0_le_continuum (mk_le_aleph0.trans aleph0_le_continuum) hX
  obtain ⟨e⟩ := (le_def _ _).mp hI
  choose y l hy using onto
  have hl (x : X) (i : OmegaOne) : l (path x i) = i := ht _ _ _ _ (hy _)
  let A (p : Bool × N) := {a | ∃ x, e (p.1, x) = a ∧ path x (l p.2) = p.2}
  have ha (p : Bool × N) : (A p).Nonempty := ⟨_, y p.2, rfl, hy _⟩
  let r (p : Bool × N) := wellFounded_lt.min (A p) (ha p)
  have hr (p : Bool × N) : r p ∈ A p := wellFounded_lt.min_mem _ _
  let f (p : Bool × N) : Time := toLex (r p, l p.2)
  have hf : Injective f := by
    rintro ⟨b, t⟩ ⟨c, u⟩ he
    obtain ⟨he₁, he₂⟩ := Prod.mk.inj (congrArg ofLex he)
    obtain ⟨x, hx, hxt⟩ := hr (b, t)
    obtain ⟨z, hz, hzu⟩ := hr (c, u)
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj (e.injective (hx.trans (he₁.trans hz.symm)) :
      (b, x) = (c, z))
    exact Prod.ext rfl (hxt.symm.trans ((congrArg (path x) he₂).trans hzu))
  refine ⟨⟨⟨f, hf⟩, fun b x i j hij ↦ ?_⟩⟩
  have hle : r (b, path x i) ≤ r (b, path x j) := by
    obtain ⟨z, hz, hz'⟩ := hr (b, path x j)
    apply WellFoundedLT.min_le
    refine ⟨z, hz, ?_⟩
    change path z (l (path x j)) = path x j at hz'
    rw [hl] at hz'
    exact (congrArg (path z) (hl x i)).trans (down z x j i hz' hij)
  apply Prod.Lex.toLex_lt_toLex.mpr
  exact hle.lt_or_eq.imp_right fun he ↦ ⟨he, by simpa only [hl] using hij⟩

/-- Each initial segment is small even without assuming regularity of the continuum. -/
theorem small_time (hc : (2 : Cardinal.{0}) ^ ℵ₁ = 𝔠) (a : Time) : #(Iio a) < 𝔠 := by
  let I := (𝔠 : Cardinal.{0}).ord.ToType
  have hI : #I = 𝔠 := mk_ord_toType _
  have : NoMaxOrder I := Cardinal.noMaxOrder aleph0_le_continuum
  obtain ⟨b, hb⟩ := exists_gt (ofLex a).1
  have hlt : #(Iio b) < 𝔠 := (mk_Iio_lt b (by rw [hI, Ordinal.type_toType])).trans_eq hI
  have hΩ : #OmegaOne < 𝔠 := by
    change #((Ordinal.omega 1 : Ordinal.{0}).ToType) < 𝔠
    rw [mk_toType, Ordinal.card_omega]
    exact (cantor _).trans_eq hc
  have hf (p : Iio a) : (ofLex p.val).1 < b := by
    rcases Prod.Lex.lt_iff.mp p.property with h | ⟨h, _⟩
    · exact h.trans hb
    · exact h.trans_lt hb
  let f (p : Iio a) : Iio b × OmegaOne := (⟨_, hf p⟩, (ofLex p.val).2)
  have hinj : Injective f := by
    intro p q he
    exact Subtype.ext (ofLex.injective (Prod.ext
      (congrArg Subtype.val (Prod.mk.inj he).1) (Prod.mk.inj he).2))
  apply (mk_le_of_injective hinj).trans_lt
  rw [mk_prod, lift_id, lift_id]
  exact mul_lt_of_lt aleph0_le_continuum hlt hΩ

end TopologyByExample.OpenProblems.Resolved.CohenProducts
