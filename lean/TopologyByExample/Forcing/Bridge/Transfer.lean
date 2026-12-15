/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Mostowski

/-!
# Transfer from countable transitive models to the universe

If a sentence of the language of set theory holds in every countable transitive model of ZFC
(`CTM.{u}`), then it holds in the universe `Set.univ : Set ZFSet.{u}`. This is the classical
argument: a countable elementary substructure `S ⪯ ZFSet.{u}` (downward Löwenheim–Skolem) has a
Mostowski collapse that is a countable transitive model, and the collapse preserves satisfaction of
every formula (`realize_mostowskiCollapse_image`), so the sentence holds in the collapse if and only
if it holds in `S`, if and only if it holds in the universe.

## Main results

* `satisfies_univ_of_forall_ctm`: if every `CTM.{u}` satisfies `φ`, so does `Set.univ`.
* `satisfies_univ_imp_of_forall_ctm`: if every `CTM.{u}` satisfies `φ → ψ`, then `Set.univ`
  satisfying `φ` gives `Set.univ` satisfying `ψ`.

The only assumption on the universe is the one in the definition of `CTM`: the models are the
`TransitiveModel`s of the framework. Nothing is assumed about `Set.univ` beyond its being
`ZFSet.{u}`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open FirstOrder FirstOrder.Language ZFFormula
open scoped Cardinal

private theorem natToZF_injective' : Function.Injective natToZF.{u} := by
  intro m n h
  have hr : (natToZF.{u} m).rank = (natToZF.{u} n).rank := congrArg ZFSet.rank h
  have hrank : ∀ k : ℕ, (natToZF.{u} k).rank = (k : Ordinal.{u}) := by
    intro k
    induction k with
    | zero => simp [natToZF]
    | succ k ih =>
      simp only [natToZF, ZFSet.rank_insert, ih, Order.succ_eq_add_one, Nat.cast_add, Nat.cast_one]
      exact max_eq_left le_self_add
  rw [hrank m, hrank n] at hr
  exact Nat.cast_injective hr

/-- Downward Löwenheim–Skolem for `ZFSet.{u}` in the language `setLang`: there is a countable
elementary substructure. -/
theorem exists_countable_elementarySubstructure :
    ∃ S : setLang.ElementarySubstructure ZFSet.{u}, (S : Set ZFSet.{u}).Countable := by
  have hinf : Infinite ZFSet.{u} := Infinite.of_injective natToZF.{u} natToZF_injective'
  have h1 : Cardinal.aleph0 ≤ (Cardinal.aleph0 : Cardinal.{0}) := le_rfl
  have h2 : Cardinal.lift.{0} #(∅ : Set ZFSet.{u}) ≤
      Cardinal.lift.{u + 1} (Cardinal.aleph0 : Cardinal.{0}) := by
    simp
  have h3 : Cardinal.lift.{0} setLang.card ≤
      Cardinal.lift.{0} (Cardinal.aleph0 : Cardinal.{0}) := by
    simpa using setLang_card_le_aleph0
  have h4 : Cardinal.lift.{u + 1} (Cardinal.aleph0 : Cardinal.{0}) ≤
      Cardinal.lift.{0} #ZFSet.{u} := by
    simp
  obtain ⟨S, -, hcard⟩ :=
    FirstOrder.Language.exists_elementarySubstructure_card_eq
      (L := setLang) (M := ZFSet.{u}) ∅ Cardinal.aleph0 h1 h2 h3 h4
  refine ⟨S, ?_⟩
  have hmk : #S = Cardinal.aleph0 := by
    simpa using hcard
  exact Cardinal.le_aleph0_iff_set_countable.mp hmk.le

/-- For a sentence `φ`, the Mostowski collapse of an elementary substructure `S ⪯ ZFSet.{u}`
satisfies `φ` if and only if the universe does. -/
theorem satisfies_mostowskiCollapse_image_iff
    (S : setLang.ElementarySubstructure ZFSet.{u}) {φ : ZFFormula} (hφ : φ.IsSentence) :
    Satisfies (mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u})) φ ↔
      Satisfies (Set.univ : Set ZFSet.{u}) φ := by
  obtain ⟨e, heS⟩ : (S : Set ZFSet.{u}).Nonempty :=
    ⟨(Classical.arbitrary S).val, (Classical.arbitrary S).property⟩
  have hρS : ∀ _ : ℕ, e ∈ (S : Set ZFSet.{u}) := fun _ => heS
  have hext := isExtensionalIn_elementarySubstructure S
  set π := mostowskiCollapse (S : Set ZFSet.{u}) with hπ
  have h1 := realize_mostowskiCollapse_image hext φ (fun _ => e) hρS
  have h2 := realize_elementarySubstructure_iff S φ (fun _ => e) hρS
  have h3 := realize_of_isSentence (M := (Set.univ : Set ZFSet.{u})) hφ (fun _ : ℕ => e)
  have h4 := realize_of_isSentence
    (M := mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u})) hφ (π ∘ fun _ : ℕ => e)
  exact h4.symm.trans (h1.trans (h2.trans h3))

/-- **Transfer.** A sentence satisfied by every countable transitive model of ZFC in `ZFSet.{u}`
is satisfied by the universe `Set.univ : Set ZFSet.{u}`. -/
theorem satisfies_univ_of_forall_ctm {φ : ZFFormula} (hφ : φ.IsSentence)
    (h : ∀ M : CTM.{u}, Satisfies M.carrier φ) : Satisfies (Set.univ : Set ZFSet.{u}) φ := by
  obtain ⟨S, hS⟩ := exists_countable_elementarySubstructure.{u}
  have hM : TransitiveModel (mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u})) :=
    transitiveModel_mostowskiCollapse_elementarySubstructure S
  exact (satisfies_mostowskiCollapse_image_iff S hφ).mp
    (h ⟨mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u}), hS.image _⟩)

/-- Consequence for implications: if every countable transitive model satisfies `φ → ψ`, then
`ψ` holds in the universe whenever `φ` does. -/
theorem satisfies_univ_imp_of_forall_ctm {φ ψ : ZFFormula} (hφ : φ.IsSentence)
    (hψ : ψ.IsSentence) (h : ∀ M : CTM.{u}, Satisfies M.carrier φ → Satisfies M.carrier ψ)
    (hu : Satisfies (Set.univ : Set ZFSet.{u}) φ) : Satisfies (Set.univ : Set ZFSet.{u}) ψ := by
  obtain ⟨S, hS⟩ := exists_countable_elementarySubstructure.{u}
  have hM : TransitiveModel (mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u})) :=
    transitiveModel_mostowskiCollapse_elementarySubstructure S
  exact (satisfies_mostowskiCollapse_image_iff S hψ).mp
    (h ⟨mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u}), hS.image _⟩
      ((satisfies_mostowskiCollapse_image_iff S hφ).mpr hu))

end TopologyByExample.Forcing
