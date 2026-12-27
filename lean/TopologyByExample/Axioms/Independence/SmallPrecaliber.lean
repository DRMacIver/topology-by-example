/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Ambient.PosetSets
public import TopologyByExample.Forcing.Certificates.Basic
public import TopologyByExample.Forcing.MartinAxiom.AlephOneModel
public import TopologyByExample.Forcing.SmallPrecaliber.Martin
public import TopologyByExample.Forcing.SmallPrecaliber.Souslin
public import TopologyByExample.Theorems.CorsonCcc.Poset

/-!
# The small precaliber principle in the universe, and its independence certificate

Read in the ambient universe `Set.univ : Set ZFSet.{0}`, the small precaliber principle fails
exactly when there is a ccc complex on an uncountable set (`not_smallPrecaliberIn_univ_iff`).
One direction codes the partial order of a precaliber counterexample as a forcing poset in the
universe (`univPosetOfPreorder`); the other reads a forcing poset in the universe as a Lean
preorder (`ForcingPoset.Conditions`).

The principle holds in the library's model of Martin's axiom at `ℵ₁`
(`exists_ctm_smallPrecaliber`) and fails in the constructible model, which has a Souslin tree
(`exists_ctm_not_smallPrecaliber`). This gives `existsCccComplexIndependentOfZFC`: the sentence
`.not smallPrecaliberSentence`, which says exactly `ExistsCccComplex` when read in `ZFSet.{0}`,
holds in one countable transitive model of ZFC and fails in another.

What the bundle certifies is the independence of the set-theoretic sentence; the Lean
proposition `ExistsCccComplex` is linked to it by the faithfulness clause, a theorem about
Lean's own universe of sets.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

open CorsonCcc

/-! ### The small precaliber principle in the universe -/

/-- A ccc complex on an uncountable set refutes the small precaliber principle in the
universe. -/
theorem not_smallPrecaliberIn_univ_of_existsCccComplex (h : ExistsCccComplex) :
    ¬ SmallPrecaliberIn (Set.univ : Set ZFSet.{0}) := by
  obtain ⟨P, _, bot, A, hcard, hA⟩ := exists_precaliberCounterexample_of_existsCccComplex h
  let : OrderBot P := { bot := bot, bot_le := hA.bot_le }
  intro hSPC
  have hCCC : HasCCC (Set.univ : Set ZFSet.{0}) (univPosetOfPreorder P) :=
    hasCCC_univPosetOfPreorder hA.ccc
  have hInj : HasInjectionIn (Set.univ : Set ZFSet.{0}) (univPosetOfPreorder P).P
      (aleph1In (Set.univ : Set ZFSet.{0})) := by
    rw [hasInjectionIn_univ_iff, card_aleph1In_univ, univPosetOfPreorder_P,
      card_preorderConditions]
    exact hcard
  have hMeet : ∀ p ∈ (univPosetOfPreorder P).P, ∀ q ∈ (univPosetOfPreorder P).P,
      (univPosetOfPreorder P).Compat p q →
      ∃ r ∈ (univPosetOfPreorder P).P, (univPosetOfPreorder P).Le r p ∧
        (univPosetOfPreorder P).Le r q ∧ ∀ s ∈ (univPosetOfPreorder P).P,
          (univPosetOfPreorder P).Le s p → (univPosetOfPreorder P).Le s q →
            (univPosetOfPreorder P).Le s r := by
    intro p hp q hq hpq
    obtain ⟨a, rfl⟩ := mem_preorderConditions.mp hp
    obtain ⟨b, rfl⟩ := mem_preorderConditions.mp hq
    obtain ⟨m, ham, hbm, hmin⟩ := hA.exists_weakest a b (univPosetOfPreorder_compat_iff.mp hpq)
    refine ⟨preorderCode m, preorderCode_mem_preorderConditions m,
      univPosetOfPreorder_le_iff.mpr ham, univPosetOfPreorder_le_iff.mpr hbm,
      fun s hs hsa hsb => ?_⟩
    obtain ⟨c, rfl⟩ := mem_preorderConditions.mp hs
    exact univPosetOfPreorder_le_iff.mpr
      (hmin c (univPosetOfPreorder_le_iff.mp hsa) (univPosetOfPreorder_le_iff.mp hsb))
  have hcodeSub : codeSet A ⊆ (univPosetOfPreorder P).P := fun x hx => by
    obtain ⟨a, -, rfl⟩ := mem_codeSet.mp hx
    exact preorderCode_mem_preorderConditions a
  have hAb : ∀ p ∈ (univPosetOfPreorder P).P, ∀ Z ∈ (Set.univ : Set ZFSet.{0}),
      Z ⊆ codeSet A → IsCountableIn (Set.univ : Set ZFSet.{0}) Z →
      ∃ a ∈ codeSet A, a ∉ Z ∧ (univPosetOfPreorder P).Compat a p := by
    intro p hp Z _ hZA hZc
    obtain ⟨b, rfl⟩ := mem_preorderConditions.mp hp
    have hZ'c : {a : P | preorderCode a ∈ Z}.Countable := by
      rw [← Cardinal.le_aleph0_iff_set_countable,
        ← card_eq_mk_preorderCode_preimage fun x hx => hcodeSub (hZA hx)]
      exact isCountableIn_univ_iff.mp hZc
    obtain ⟨a, haA, haZ, hcomp⟩ := hA.exists_compatible b {a : P | preorderCode a ∈ Z}
      (fun a (ha : preorderCode a ∈ Z) => preorderCode_mem_codeSet_iff.mp (hZA ha)) hZ'c
    exact ⟨preorderCode a, preorderCode_mem_codeSet_iff.mpr haA, haZ,
      univPosetOfPreorder_compat_iff.mpr hcomp⟩
  obtain ⟨H, -, hHsub, hHone, hHup, hHdir, Z, -, hZA, hZH, hZnc⟩ :=
    hSPC (univPosetOfPreorder P) hCCC hInj hMeet (codeSet A) (Set.mem_univ _) hcodeSub hAb
  have hZ'c : {a : P | preorderCode a ∈ Z}.Countable := by
    refine hA.countable_of_filter {a : P | preorderCode a ∈ H} hHone (fun a b hba ha => ?_)
      (fun a ha b hb => ?_) _
      (fun a (ha : preorderCode a ∈ Z) => preorderCode_mem_codeSet_iff.mp (hZA ha))
      (fun a (ha : preorderCode a ∈ Z) => (hZH ha : preorderCode a ∈ H))
    · exact hHup (preorderCode a) ha (preorderCode b) (preorderCode_mem_preorderConditions b)
        (univPosetOfPreorder_le_iff.mpr hba)
    · obtain ⟨r, hr, hra, hrb⟩ := hHdir (preorderCode a) ha (preorderCode b) hb
      obtain ⟨c, rfl⟩ := mem_preorderConditions.mp (hHsub hr)
      exact ⟨c, hr, univPosetOfPreorder_le_iff.mp hra, univPosetOfPreorder_le_iff.mp hrb⟩
  apply hZnc
  rw [isCountableIn_univ_iff, card_eq_mk_preorderCode_preimage fun x hx => hcodeSub (hZA hx)]
  exact Cardinal.le_aleph0_iff_set_countable.mpr hZ'c

/-- If the small precaliber principle fails in the universe, there is a ccc complex on an
uncountable set. -/
theorem existsCccComplex_of_not_smallPrecaliberIn_univ
    (h : ¬ SmallPrecaliberIn (Set.univ : Set ZFSet.{0})) : ExistsCccComplex := by
  by_contra hno
  apply h
  intro poset hCCC _ hMeet A _ hAP hAb
  by_contra hfil
  apply hno
  have hPC : IsPrecaliberCounterexample (P := poset.Conditions) ⟨poset.one, poset.one_mem_P⟩
      {a : poset.Conditions | a.val ∈ A} := by
    refine ⟨fun p => poset.le_one p.val p.property,
      fun S hS => ForcingPoset.countable_of_hasCCC_univ hCCC S hS, ?_, ?_, ?_⟩
    · rintro p q ⟨r, hpr, hqr⟩
      obtain ⟨m, hm, hmp, hmq, hmin⟩ :=
        hMeet p.val p.property q.val q.property ⟨r.val, r.property, hpr, hqr⟩
      exact ⟨⟨m, hm⟩, hmp, hmq, fun s hsp hsq => hmin s.val s.property hsp hsq⟩
    · intro p Z hZA hZc
      obtain ⟨a, haA, haZ, r, hr, hra, hrp⟩ := hAb p.val p.property (poset.valSet Z)
        (Set.mem_univ _)
        (fun x hx => by
          obtain ⟨a, ha, rfl⟩ := ForcingPoset.mem_valSet.mp hx
          exact hZA ha)
        (isCountableIn_univ_iff.mpr (ForcingPoset.card_valSet_le_aleph0_iff.mpr hZc))
      exact ⟨⟨a, hAP haA⟩, haA,
        fun hmem => haZ (ForcingPoset.val_mem_valSet_iff.mpr hmem), ⟨r, hr⟩, hra, hrp⟩
    · intro H hbot hlow hdir Z hZA hZH
      by_contra hZnc
      refine hfil ⟨poset.valSet H, Set.mem_univ _, ForcingPoset.valSet_subset H,
        ForcingPoset.val_mem_valSet_iff.mpr hbot, fun p hp q hq hpq => ?_, fun p hp q hq => ?_,
        poset.valSet Z, Set.mem_univ _, fun x hx => ?_, fun x hx => ?_, fun hc => hZnc
          (ForcingPoset.card_valSet_le_aleph0_iff.mp (isCountableIn_univ_iff.mp hc))⟩
      · obtain ⟨a, ha, rfl⟩ := ForcingPoset.mem_valSet.mp hp
        exact ForcingPoset.val_mem_valSet_iff.mpr (hlow (a := a) (b := ⟨q, hq⟩) hpq ha)
      · obtain ⟨a, ha, rfl⟩ := ForcingPoset.mem_valSet.mp hp
        obtain ⟨b, hb, rfl⟩ := ForcingPoset.mem_valSet.mp hq
        obtain ⟨c, hc, hac, hbc⟩ := hdir a ha b hb
        exact ⟨c.val, ForcingPoset.val_mem_valSet_iff.mpr hc, hac, hbc⟩
      · obtain ⟨a, ha, rfl⟩ := ForcingPoset.mem_valSet.mp hx
        exact hZA ha
      · obtain ⟨a, ha, rfl⟩ := ForcingPoset.mem_valSet.mp hx
        exact ForcingPoset.val_mem_valSet_iff.mpr (hZH ha)
  exact hPC.existsCccComplex

/-- In the universe, the small precaliber principle fails iff there is a ccc complex on an
uncountable set. -/
theorem not_smallPrecaliberIn_univ_iff :
    ¬ SmallPrecaliberIn (Set.univ : Set ZFSet.{0}) ↔ ExistsCccComplex :=
  ⟨existsCccComplex_of_not_smallPrecaliberIn_univ, not_smallPrecaliberIn_univ_of_existsCccComplex⟩

/-! ### The certificate -/

/-- The small precaliber principle fails in a countable transitive model of ZFC (the
constructible model, which has a Souslin tree). -/
theorem exists_ctm_not_smallPrecaliber : ∃ M : CTM.{0}, ¬ SmallPrecaliberIn M.carrier :=
  let ⟨M, hM⟩ := exists_ctm_binarySouslinTree.{0}
  ⟨M, not_smallPrecaliberIn_of_existsBinarySouslinTreeIn hM⟩

/-- The small precaliber principle holds in a countable transitive model of ZFC (the library's
model of Martin's axiom at `ℵ₁`). -/
theorem exists_ctm_smallPrecaliber : ∃ M : CTM.{0}, SmallPrecaliberIn M.carrier :=
  let ⟨M, hM⟩ := exists_ctm_martinAxiomAleph1.{0}
  ⟨M, smallPrecaliberIn_of_martinAxiomAleph1In hM⟩

/-- Independence certificate for the sentence `.not smallPrecaliberSentence`: it holds in one
countable transitive model of ZFC (the constructible model) and fails in another (the library's
model of Martin's axiom at `ℵ₁`). Read in the universe `ZFSet.{0}`, the sentence is equivalent
to the existence of a ccc complex on an uncountable set. -/
def existsCccComplexIndependentOfZFC : IndependentOfZFC ExistsCccComplex where
  sentence := .not smallPrecaliberSentence
  isSentence := isSentence_smallPrecaliberSentence
  faithful := (not_congr satisfies_smallPrecaliberSentence_iff).trans not_smallPrecaliberIn_univ_iff
  model :=
    let ⟨M, hM⟩ := exists_ctm_not_smallPrecaliber
    ⟨M, fun hs => hM (satisfies_smallPrecaliberSentence_iff.mp hs)⟩
  model_not :=
    let ⟨M, hM⟩ := exists_ctm_smallPrecaliber
    ⟨M, fun hn => hn (satisfies_smallPrecaliberSentence_iff.mpr hM)⟩

end TopologyByExample.Forcing
