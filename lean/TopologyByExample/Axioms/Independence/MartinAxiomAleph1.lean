/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Axioms.Independence.BinarySouslinTree
public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.Forcing.Ambient.Poset
public import TopologyByExample.Forcing.CountablyClosed.LargePower
public import TopologyByExample.Forcing.MartinAxiom.Formulas
public import TopologyByExample.Forcing.MartinAxiom.Models
public import TopologyByExample.Forcing.MartinAxiom.Sentences
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Axioms.Independence.MartinAxiomAleph1`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Axioms.MartinsAxiomSmallPosets
section _Consolidated_001

/-!
# Martin's axiom for small posets

`MartinsAxiomKappa κ` quantifies over every nonempty ccc preorder `P : Type`. This file proves
the classical reduction to small posets: for an infinite cardinal `κ`, it suffices to find
generic filters for ccc preorders of cardinality at most `κ` that have a least (weakest)
element, and for families of at most `κ` cofinal (dense) sets
(`martinsAxiomKappa_iff_small_orderBot`).

The proof closes a single condition under countably many rounds of two kinds of witnesses: for
each dense set `d` of the family, a map sending every condition to an extension in `d`, and a
map sending every compatible pair to a common extension. The resulting subset `Q` has
cardinality at most `κ`, the traces of the dense sets are cofinal in `Q`, and two elements of `Q`
are compatible in `Q` iff they are compatible in `P`, so `Q` is ccc. Adjoining a least element
to `Q` preserves the chain condition. A filter on the result meeting the traces generates a
filter on `P` meeting the dense sets.

The file also shows that `MartinsAxiomKappa κ` applies to preorders in any universe that are
`Small.{0}` (`MartinsAxiomKappa.exists_genericFilter_of_small`).

## Main results

* `ccc_withBot`: adjoining a least element preserves the countable chain condition.
* `MartinsAxiomKappa.exists_genericFilter_of_small`: Martin's axiom for small preorders in any
  universe.
* `martinsAxiomKappa_of_small_orderBot`, `martinsAxiomKappa_iff_small_orderBot`: the reduction to
  small preorders with a least element.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

universe u

open Set Cardinal

namespace TopologyByExample.SetTheory

/-! ### Transport along order isomorphisms -/

section Transport

variable {α β : Type*} [Preorder α] [Preorder β]

/-- Compatibility is invariant under order isomorphisms. -/
theorem compatible_orderIso_iff (e : α ≃o β) {p q : α} :
    Compatible (e p) (e q) ↔ Compatible p q := by
  constructor
  · rintro ⟨r, hp, hq⟩
    exact ⟨e.symm r, e.le_symm_apply.2 hp, e.le_symm_apply.2 hq⟩
  · rintro ⟨r, hp, hq⟩
    exact ⟨e r, e.le_iff_le.2 hp, e.le_iff_le.2 hq⟩

/-- The countable chain condition is invariant under order isomorphisms. -/
theorem CCC.of_orderIso (e : α ≃o β) (h : CCC β) : CCC α := by
  intro A hA
  have hB : IsForcingAntichain (e '' A) := by
    rintro _ ⟨p, hp, rfl⟩ _ ⟨q, hq, rfl⟩ hne hc
    exact hA p hp q hq (fun h => hne (h ▸ rfl)) ((compatible_orderIso_iff e).1 hc)
  have := (h _ hB).preimage e.injective
  rwa [e.injective.preimage_image] at this

end Transport

/-- **Martin's axiom for small preorders in any universe.** If `MA(κ)` holds, then every
nonempty ccc preorder that is `Small.{0}` has a filter meeting any family of at most `κ` cofinal
sets. -/
theorem MartinsAxiomKappa.exists_genericFilter_of_small {κ : Cardinal.{0}}
    (h : MartinsAxiomKappa κ) (α : Type u) [Preorder α] [Small.{0} α] [Nonempty α]
    (hccc : CCC α) (D : Set (Set α)) (hD : ∀ d ∈ D, IsCofinal d)
    (hDκ : #D ≤ Cardinal.lift.{u} κ) : ∃ G : Set α, IsGenericFilter D G := by
  let β := Shrink.{0} α
  let _ : Preorder β := Preorder.lift (equivShrink α).symm
  let e : β ≃o α := { toEquiv := (equivShrink α).symm, map_rel_iff' := Iff.rfl }
  have : Nonempty β := ⟨equivShrink α (Classical.arbitrary α)⟩
  let D' : Set (Set β) := (fun d => e ⁻¹' d) '' D
  have hD' : ∀ d' ∈ D', IsCofinal d' := by
    rintro _ ⟨d, hd, rfl⟩ b
    obtain ⟨y, hy, hby⟩ := hD d hd (e b)
    exact ⟨e.symm y, by simpa using hy, e.le_symm_apply.2 hby⟩
  have hcard : #D' ≤ κ := by
    have h1 := Cardinal.mk_image_le_lift (f := fun d : Set α => e ⁻¹' d) (s := D)
    rw [Cardinal.lift_uzero] at h1
    exact Cardinal.lift_le.{u}.1 (h1.trans hDκ)
  obtain ⟨G', ⟨⟨g₀, hg₀⟩, hdir, hlow⟩, hmeet⟩ :=
    (martinsAxiomKappa_iff_cofinal κ).1 h β (hccc.of_orderIso e) D' hD' hcard
  refine ⟨e '' G', ⟨⟨e g₀, mem_image_of_mem _ hg₀⟩, ?_, ?_⟩, ?_⟩
  · rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
    obtain ⟨z, hz, hxz, hyz⟩ := hdir x hx y hy
    exact ⟨e z, mem_image_of_mem _ hz, e.le_iff_le.2 hxz, e.le_iff_le.2 hyz⟩
  · rintro _ b hba ⟨x, hx, rfl⟩
    exact ⟨e.symm b, hlow (e.symm_apply_le.2 hba) hx, e.apply_symm_apply b⟩
  · intro d hd
    obtain ⟨x, hxG, hxd⟩ := hmeet _ (mem_image_of_mem _ hd)
    exact ⟨e x, mem_image_of_mem _ hxG, hxd⟩

/-! ### Adjoining a least element -/

/-- Adjoining a least element preserves the countable chain condition. -/
theorem ccc_withBot {α : Type*} [Preorder α] (h : CCC α) : CCC (WithBot α) := by
  intro A hA
  let A' : Set α := {a | (a : WithBot α) ∈ A}
  have hA' : IsForcingAntichain A' := by
    intro p hp q hq hne ⟨r, hpr, hqr⟩
    exact hA _ hp _ hq (fun h => hne (WithBot.coe_injective h))
      ⟨r, WithBot.coe_le_coe.2 hpr, WithBot.coe_le_coe.2 hqr⟩
  refine ((h A' hA').image (fun a : α => (a : WithBot α))).insert ⊥ |>.mono ?_
  intro x hx
  induction x using WithBot.recBotCoe with
  | bot => exact mem_insert _ _
  | coe a => exact mem_insert_of_mem _ ⟨a, hx, rfl⟩

/-! ### Closure under witness maps -/

section Closure

variable {P : Type}

/-- One round of closure of `S` under the unary maps in `W` and the binary map `ub`. -/
def witnessClosureStep (W : Set (P → P)) (ub : P → P → P) (S : Set P) : Set P :=
  S ∪ image2 (fun w x => w x) W S ∪ image2 ub S S

/-- The closure of `S` under the unary maps in `W` and the binary map `ub`: the union of
countably many rounds of `witnessClosureStep`. -/
def witnessClosure (W : Set (P → P)) (ub : P → P → P) (S : Set P) : Set P :=
  ⋃ n : ℕ, (witnessClosureStep W ub)^[n] S

variable {W : Set (P → P)} {ub : P → P → P} {S : Set P}

/-- A closure round contains the set it starts from. -/
theorem subset_witnessClosureStep (T : Set P) : T ⊆ witnessClosureStep W ub T :=
  subset_union_left.trans subset_union_left

/-- The rounds of the closure increase. -/
theorem monotone_witnessClosure_iterate :
    Monotone fun n : ℕ => (witnessClosureStep W ub)^[n] S := by
  refine monotone_nat_of_le_succ fun n => ?_
  rw [Function.iterate_succ_apply']
  exact subset_witnessClosureStep _

/-- The closure contains the set it starts from. -/
theorem subset_witnessClosure : S ⊆ witnessClosure W ub S :=
  subset_iUnion_of_subset 0 subset_rfl

/-- The closure is closed under the unary maps in `W`. -/
theorem apply_mem_witnessClosure {w : P → P} (hw : w ∈ W) {x : P}
    (hx : x ∈ witnessClosure W ub S) : w x ∈ witnessClosure W ub S := by
  obtain ⟨n, hn⟩ := mem_iUnion.1 hx
  refine mem_iUnion.2 ⟨n + 1, ?_⟩
  rw [Function.iterate_succ_apply']
  exact Or.inl (Or.inr (mem_image2_of_mem hw hn))

/-- The closure is closed under the binary map `ub`. -/
theorem ub_mem_witnessClosure {x y : P} (hx : x ∈ witnessClosure W ub S)
    (hy : y ∈ witnessClosure W ub S) : ub x y ∈ witnessClosure W ub S := by
  obtain ⟨n, hn⟩ := mem_iUnion.1 hx
  obtain ⟨m, hm⟩ := mem_iUnion.1 hy
  refine mem_iUnion.2 ⟨max n m + 1, ?_⟩
  rw [Function.iterate_succ_apply']
  exact Or.inr (mem_image2_of_mem (monotone_witnessClosure_iterate (le_max_left n m) hn)
    (monotone_witnessClosure_iterate (le_max_right n m) hm))

/-- For an infinite `κ`, the closure of a set of cardinality at most `κ` under at most `κ`
unary maps and one binary map has cardinality at most `κ`. -/
theorem mk_witnessClosure_le {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) (hW : #W ≤ κ) (hS : #S ≤ κ) :
    #(witnessClosure W ub S) ≤ κ := by
  have hstep : ∀ n, #((witnessClosureStep W ub)^[n] S) ≤ κ := by
    intro n
    induction n with
    | zero => exact hS
    | succ n ih =>
      rw [Function.iterate_succ_apply']
      refine (mk_union_le _ _).trans (add_le_of_le hκ ((mk_union_le _ _).trans
        (add_le_of_le hκ ih (mk_image2_le.trans (mul_le_of_le hκ hW ih)))) ?_)
      exact mk_image2_le.trans (mul_le_of_le hκ ih ih)
  refine (mk_iUnion_le _).trans (mul_le_of_le hκ (by rw [mk_nat]; exact hκ) ?_)
  exact ciSup_le' hstep

end Closure

/-! ### The reduction -/

/-- **Reduction of Martin's axiom to small posets.** For an infinite cardinal `κ`, if every ccc
preorder of cardinality at most `κ` with a least element has a filter meeting any family of at
most `κ` cofinal sets, then `MA(κ)` holds. -/
theorem martinsAxiomKappa_of_small_orderBot {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ)
    (h : ∀ (P : Type) [Preorder P] [OrderBot P], #P ≤ κ → CCC P → ∀ D : Set (Set P),
      (∀ d ∈ D, IsCofinal d) → #D ≤ κ → ∃ G : Set P, IsGenericFilter D G) :
    MartinsAxiomKappa κ := by
  classical
  rw [martinsAxiomKappa_iff_cofinal]
  intro P _ _ hccc D hD hDκ
  obtain ⟨p₀⟩ := (inferInstance : Nonempty P)
  choose w hw using hD
  let ub : P → P → P := fun p q => if hc : Compatible p q then hc.choose else p
  have hub : ∀ p q, Compatible p q → p ≤ ub p q ∧ q ≤ ub p q := by
    intro p q hc
    simpa only [ub, hc, dite_true] using hc.choose_spec
  let W : Set (P → P) := range fun d : D => w d.val d.property
  let Qs : Set P := witnessClosure W ub {p₀}
  have hp₀ : p₀ ∈ Qs := subset_witnessClosure (mem_singleton p₀)
  have hwQ : ∀ d (hd : d ∈ D) x, x ∈ Qs → w d hd x ∈ Qs := fun d hd x hx =>
    apply_mem_witnessClosure (show w d hd ∈ W from ⟨⟨d, hd⟩, rfl⟩) hx
  have hQκ : #Qs ≤ κ := by
    refine mk_witnessClosure_le hκ (mk_range_le.trans ?_) ?_
    · exact hDκ
    · rw [mk_singleton]; exact one_le_aleph0.trans hκ
  -- `Q` is ccc: compatibility in `P` of elements of `Q` is witnessed in `Q`.
  let Q := ↥Qs
  have hQccc : CCC Q := by
    intro A hA
    have hB : IsForcingAntichain (Subtype.val '' A) := by
      rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩ hne hc
      refine hA a ha b hb (fun h => hne (h ▸ rfl))
        ⟨⟨ub a b, ub_mem_witnessClosure a.property b.property⟩, ?_⟩
      exact hub _ _ hc
    have := (hccc _ hB).preimage (Subtype.val_injective (p := (· ∈ Qs)))
    rwa [Subtype.val_injective.preimage_image] at this
  let R := WithBot Q
  let ι : Q → R := fun q => (q : WithBot Q)
  have hι : ∀ a b : Q, ι a ≤ ι b ↔ a ≤ b := fun _ _ => WithBot.coe_le_coe
  let q₀ : Q := ⟨p₀, hp₀⟩
  let C : Set R := range ι
  let T : Set P → Set R := fun d => ι '' {q : Q | q.val ∈ d}
  let E : Set (Set R) := insert C (T '' D)
  have hE : ∀ e ∈ E, IsCofinal e := by
    rintro e (rfl | ⟨d, hd, rfl⟩) x
    · induction x using WithBot.recBotCoe with
      | bot => exact ⟨ι q₀, mem_range_self _, bot_le⟩
      | coe q => exact ⟨ι q, mem_range_self _, le_rfl⟩
    · induction x using WithBot.recBotCoe with
      | bot => exact ⟨ι ⟨w d hd p₀, hwQ d hd p₀ hp₀⟩, ⟨_, (hw d hd p₀).1, rfl⟩, bot_le⟩
      | coe q =>
        exact ⟨ι ⟨w d hd q.val, hwQ d hd q.val q.property⟩, ⟨_, (hw d hd q.val).1, rfl⟩,
          WithBot.coe_le_coe.2 (hw d hd q.val).2⟩
  have hEκ : #E ≤ κ :=
    mk_insert_le.trans (add_le_of_le hκ (mk_image_le.trans hDκ) (one_le_aleph0.trans hκ))
  have hRκ : #R ≤ κ := by
    change #(Option Q) ≤ κ
    rw [mk_option]
    exact add_le_of_le hκ hQκ (one_le_aleph0.trans hκ)
  obtain ⟨G', ⟨-, hdir, -⟩, hmeet⟩ := h R hRκ (ccc_withBot hQccc) E hE hEκ
  refine ⟨{p | ∃ q : Q, ι q ∈ G' ∧ p ≤ q.val}, ⟨?_, ?_, ?_⟩, ?_⟩
  · obtain ⟨x, hxG, q, rfl⟩ := hmeet C (mem_insert _ _)
    exact ⟨q.val, q, hxG, le_rfl⟩
  · rintro p₁ ⟨q₁, hq₁, hpq₁⟩ p₂ ⟨q₂, hq₂, hpq₂⟩
    obtain ⟨z, hz, h₁, h₂⟩ := hdir _ hq₁ _ hq₂
    induction z using WithBot.recBotCoe with
    | bot => exact absurd h₁ (WithBot.not_coe_le_bot _)
    | coe r =>
      exact ⟨r.val, ⟨r, hz, le_rfl⟩, hpq₁.trans ((hι _ _).1 h₁),
        hpq₂.trans ((hι _ _).1 h₂)⟩
  · rintro a b hba ⟨q, hq, haq⟩
    exact ⟨q, hq, hba.trans haq⟩
  · intro d hd
    obtain ⟨x, hxG, q, hqd, rfl⟩ := hmeet (T d) (mem_insert_of_mem _ ⟨d, hd, rfl⟩)
    exact ⟨q.val, ⟨q, hxG, le_rfl⟩, hqd⟩

/-- **Martin's axiom from small posets.** For an infinite cardinal `κ`, `MA(κ)` holds iff every
ccc preorder of cardinality at most `κ` with a least element has a filter meeting any family of
at most `κ` cofinal sets. -/
theorem martinsAxiomKappa_iff_small_orderBot {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) :
    MartinsAxiomKappa κ ↔
      ∀ (P : Type) [Preorder P] [OrderBot P], #P ≤ κ → CCC P → ∀ D : Set (Set P),
        (∀ d ∈ D, IsCofinal d) → #D ≤ κ → ∃ G : Set P, IsGenericFilter D G := by
  refine ⟨fun h P _ _ _ hccc D hD hDκ => ?_, martinsAxiomKappa_of_small_orderBot hκ⟩
  have : Nonempty P := ⟨⊥⟩
  exact (martinsAxiomKappa_iff_cofinal κ).1 h P hccc D hD hDκ

end TopologyByExample.SetTheory

end
end _Consolidated_001

-- Source: TopologyByExample.Axioms.Independence.MartinAxiomAleph1
section _Consolidated_002

/-!
# Martin's axiom at `ℵ₁`: faithfulness and independence

The forcing library expresses Martin's axiom at `ℵ₁` by the first-order sentence
`martinAxiomAleph1Sentence`, equivalent in every transitive model `M` to the internal statement
`MartinAxiomAleph1In M`: every ccc forcing poset of size at most `ℵ₁` in `M`, with a weakest
condition, has a filter in `M` meeting any family in `M` of at most `ℵ₁` dense sets. Elsewhere
Martin's axiom at `ℵ₁` is the Lean proposition
`TopologyByExample.SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)`, which quantifies over every
nonempty ccc preorder `P : Type` and every family of at most `ℵ₁` open dense sets.

The two statements differ in their posets (size at most `ℵ₁` with a weakest element against
arbitrary size), in their order convention (smaller against larger is stronger), and in their
dense sets (dense against open dense). This file proves that they agree in the ambient universe:
`MartinAxiomAleph1In (Set.univ : Set ZFSet.{0})` holds iff `MartinsAxiomKappa (Cardinal.aleph 1)`
(`martinAxiomAleph1In_univ_iff`). One direction codes a small Lean preorder with a least element
as a forcing poset in the universe (`univPosetOfPreorder`) and uses the reduction of Martin's
axiom to small posets (`martinsAxiomKappa_of_small_orderBot`); the other reads a forcing poset
in the universe as a Lean preorder (`ForcingPoset.Conditions`).

With the library's models this gives `martinAxiomAleph1IndependentOfZFC`: the sentence
`martinAxiomAleph1Sentence`, which says exactly `MartinsAxiomKappa (Cardinal.aleph 1)` when read
in `ZFSet.{0}`, is independent of ZFC. It holds in the model of the finite-support ccc iteration
and fails in the constructible model, where the continuum hypothesis holds.

What these bundles certify is the independence of the set-theoretic sentence. They do not
certify the independence of any statement proved in Lean from `MartinsAxiomKappa
(Cardinal.aleph 1)`: such a proof is a theorem of Lean's type theory, not a derivation from ZFC.

## Main results

* `martinAxiomAleph1In_univ_iff`, `satisfies_martinAxiomAleph1Sentence_univ_iff`.
* `martinAxiomAleph1IndependentOfZFC`.
* `maNotCHConsistentWithZFC`, `maModel4ConsistentWithZFC`, `notMAModel1ConsistentWithZFC`:
  joint certificates with the continuum hypothesis, diamond and club-guessing-star.
* `not_ch_of_martinsAxiomKappa_aleph1`, `not_clubGuessingStar_of_martinsAxiomKappa_aleph1`,
  `not_existsBinarySouslinTree_of_martinsAxiomKappa_aleph1`: library theorems valid in every
  transitive model, specialised to the universe.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open scoped Cardinal Ordinal

namespace TopologyByExample.Forcing

open SetTheory OrdinalCombinatorics

/-! ### Faithfulness -/

/-- The internal Martin's axiom at `ℵ₁` in the universe, applied to the forcing poset coded by a
small Lean preorder with a least element, gives a generic filter on the preorder. -/
theorem exists_genericFilter_of_martinAxiomAleph1In_univ
    (hMA : MartinAxiomAleph1In (Set.univ : Set ZFSet.{0})) (P : Type) [Preorder P] [OrderBot P]
    (hPκ : #P ≤ Cardinal.aleph 1) (hccc : CCC P) (D : Set (Set P))
    (hD : ∀ d ∈ D, IsCofinal d) (hDκ : #D ≤ Cardinal.aleph 1) :
    ∃ G : Set P, IsGenericFilter D G := by
  have hCCC : HasCCC (Set.univ : Set ZFSet.{0}) (univPosetOfPreorder P) :=
    hasCCC_univPosetOfPreorder fun A hA => hccc A hA
  have hPinj : HasInjectionIn (Set.univ : Set ZFSet.{0}) (univPosetOfPreorder P).P
      (aleph1In (Set.univ : Set ZFSet.{0})) := by
    rw [hasInjectionIn_univ_iff, card_aleph1In_univ, univPosetOfPreorder_P,
      card_preorderConditions]
    exact hPκ
  have h𝒟inj : HasInjectionIn (Set.univ : Set ZFSet.{0}) (codeFamily D)
      (aleph1In (Set.univ : Set ZFSet.{0})) := by
    rw [hasInjectionIn_univ_iff, card_aleph1In_univ]
    exact (card_codeFamily_le D).trans hDκ
  have hdense : ∀ X ∈ codeFamily D, (univPosetOfPreorder P).IsDense X := by
    intro X hX
    obtain ⟨d, hd, rfl⟩ := mem_codeFamily.mp hX
    exact isDense_codeSet (hD d hd)
  obtain ⟨H, -, hHP, hone, hup, hdir, hmeet⟩ :=
    hMA (univPosetOfPreorder P) hCCC hPinj (codeFamily D) (Set.mem_univ _) h𝒟inj hdense
  refine ⟨{a | preorderCode a ∈ H}, ⟨⟨⊥, hone⟩, ?_, ?_⟩, ?_⟩
  · intro a ha b hb
    obtain ⟨r, hrH, hra, hrb⟩ := hdir (preorderCode a) ha (preorderCode b) hb
    obtain ⟨r', rfl⟩ := mem_preorderConditions.mp (hHP hrH)
    exact ⟨r', hrH, univPosetOfPreorder_le_iff.mp hra, univPosetOfPreorder_le_iff.mp hrb⟩
  · intro a b hba ha
    exact hup _ ha _ (preorderCode_mem_preorderConditions b) (univPosetOfPreorder_le_iff.mpr hba)
  · intro d hd
    obtain ⟨p, hpH, hpd⟩ := hmeet _ (mem_codeFamily.mpr ⟨d, hd, rfl⟩)
    obtain ⟨a, ha, rfl⟩ := mem_codeSet.mp hpd
    exact ⟨a, hpH, ha⟩

/-- `MartinsAxiomKappa (Cardinal.aleph 1)` gives the internal Martin's axiom at `ℵ₁` in the
universe. -/
theorem martinAxiomAleph1In_univ_of_martinsAxiomKappa (hMA : MartinsAxiomKappa (Cardinal.aleph 1)) :
    MartinAxiomAleph1In (Set.univ : Set ZFSet.{0}) := by
  intro poset hCCC _ 𝒟 _ h𝒟inj hdense
  have : Nonempty poset.Conditions := ⟨⟨poset.one, poset.one_mem_P⟩⟩
  let D : Set (Set poset.Conditions) :=
    (fun X : ZFSet.{0} => {a : poset.Conditions | a.val ∈ X}) '' (𝒟 : Set ZFSet.{0})
  have hD : ∀ d ∈ D, IsCofinal d := by
    rintro _ ⟨X, hX, rfl⟩ a
    obtain ⟨q, hq, hqa⟩ := hdense X hX a.val a.property
    exact ⟨⟨q, hqa.mem_left⟩, hq, hqa⟩
  have hDκ : #D ≤ Cardinal.lift.{1, 0} (Cardinal.aleph 1) := by
    refine Cardinal.mk_image_le.trans ?_
    have h1 : #((𝒟 : Set ZFSet.{0})) = Cardinal.lift.{1, 0} (ZFSet.card 𝒟) :=
      ZFSet.cardinalMk_coe_sort
    rw [h1, Cardinal.lift_le]
    rw [hasInjectionIn_univ_iff, card_aleph1In_univ] at h𝒟inj
    exact h𝒟inj
  obtain ⟨G, ⟨⟨g, hg⟩, hdir, hlow⟩, hmeet⟩ :=
    hMA.exists_genericFilter_of_small poset.Conditions
      (fun A hA => ForcingPoset.countable_of_hasCCC_univ hCCC A hA) D hD hDκ
  have hone : (⟨poset.one, poset.one_mem_P⟩ : poset.Conditions) ∈ G :=
    hlow (poset.le_one g.val g.property) hg
  refine ⟨ZFSet.sep (fun x => ∃ hx : x ∈ poset.P, (⟨x, hx⟩ : poset.Conditions) ∈ G) poset.P,
    Set.mem_univ _, ZFSet.sep_subset, ZFSet.mem_sep.mpr ⟨poset.one_mem_P, _, hone⟩, ?_, ?_, ?_⟩
  · intro p hp q hq hpq
    obtain ⟨-, hpP, hpG⟩ := ZFSet.mem_sep.mp hp
    exact ZFSet.mem_sep.mpr ⟨hq, hq, hlow (a := ⟨p, hpP⟩) (b := ⟨q, hq⟩) hpq hpG⟩
  · intro p hp q hq
    obtain ⟨-, hpP, hpG⟩ := ZFSet.mem_sep.mp hp
    obtain ⟨-, hqP, hqG⟩ := ZFSet.mem_sep.mp hq
    obtain ⟨z, hzG, hpz, hqz⟩ := hdir _ hpG _ hqG
    exact ⟨z.val, ZFSet.mem_sep.mpr ⟨z.property, z.property, hzG⟩, hpz, hqz⟩
  · intro X hX
    obtain ⟨a, haG, haX⟩ := hmeet _ ⟨X, hX, rfl⟩
    exact ⟨a.val, ZFSet.mem_sep.mpr ⟨a.property, a.property, haG⟩, haX⟩

/-- Martin's axiom at `ℵ₁` computed in the universe `ZFSet.{0}` is
`TopologyByExample.SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)`. -/
theorem martinAxiomAleph1In_univ_iff :
    MartinAxiomAleph1In (Set.univ : Set ZFSet.{0}) ↔ MartinsAxiomKappa (Cardinal.aleph 1) :=
  ⟨fun h => martinsAxiomKappa_of_small_orderBot (Cardinal.aleph0_le_aleph 1)
      fun P _ _ hPκ hccc D hD hDκ => exists_genericFilter_of_martinAxiomAleph1In_univ h P hPκ hccc D
        hD hDκ,
    martinAxiomAleph1In_univ_of_martinsAxiomKappa⟩

/-- The sentence `martinAxiomAleph1Sentence`, read in the universe `ZFSet.{0}`, says
`MartinsAxiomKappa (Cardinal.aleph 1)`. -/
theorem satisfies_martinAxiomAleph1Sentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) martinAxiomAleph1Sentence ↔
      MartinsAxiomKappa (Cardinal.aleph 1) :=
  satisfies_martinAxiomAleph1Sentence_iff.trans martinAxiomAleph1In_univ_iff

/-! ### Independence -/

/-- The constructible model, where the continuum hypothesis holds, refutes Martin's axiom at
`ℵ₁`. -/
theorem exists_ctm_not_martinAxiomAleph1 : ∃ M : CTM.{0}, ¬ MartinAxiomAleph1In M.carrier := by
  obtain ⟨M, hCH, -⟩ := exists_ctm_constructible_profile.{0}
  exact ⟨M, chIn_implies_not_martinAxiomAleph1In hCH⟩

/-- The sentence `martinAxiomAleph1Sentence`, which in the universe `ZFSet.{0}` says
`MartinsAxiomKappa (Cardinal.aleph 1)`, is independent of ZFC. -/
def martinAxiomAleph1IndependentOfZFC :
    IndependentOfZFC (MartinsAxiomKappa (Cardinal.aleph 1)) where
  sentence := martinAxiomAleph1Sentence
  isSentence := isSentence_martinAxiomAleph1Sentence
  faithful := satisfies_martinAxiomAleph1Sentence_univ_iff
  model := let ⟨M, h⟩ := exists_ctm_martinAxiomAleph1.{0}
    ⟨M, satisfies_martinAxiomAleph1Sentence_iff.mpr h⟩
  model_not := let ⟨M, h⟩ := exists_ctm_not_martinAxiomAleph1
    ⟨M, fun hs => h (satisfies_martinAxiomAleph1Sentence_iff.mp hs)⟩

/-! ### Joint certificates -/

/-- A model of Martin's axiom for `ℵ₁` with `𝔠 = ℵ₂` satisfies the sentence for Martin's axiom
at `ℵ₁` and refutes the sentences for the continuum hypothesis, diamond and club-guessing-star. -/
theorem exists_ctm_ma_not_ch_not_diamond_not_clubGuessingStar :
    ∃ M : CTM.{0}, Satisfies M.carrier martinAxiomAleph1Sentence ∧
      ¬ Satisfies M.carrier chSentence ∧ ¬ Satisfies M.carrier diamondSentence ∧
      ¬ Satisfies M.carrier clubGuessingStarSentence := by
  obtain ⟨M, hCH, _, _, _, _, _, _, _, _, hD, _, hC, hMA⟩ :=
    exists_ctm_ma_aleph1_profile.{0}
  exact ⟨M, satisfies_martinAxiomAleph1Sentence_iff.mpr hMA,
    fun hs => hCH (satisfies_chSentence_iff.mp hs),
    fun hs => hD (satisfies_diamondSentence_iff.mp hs),
    fun hs => hC (satisfies_clubGuessingStarSentence_iff.mp hs)⟩

/-- The constructible model refutes the sentence for Martin's axiom at `ℵ₁` and satisfies the
sentences for the continuum hypothesis, diamond and club-guessing-star. -/
theorem exists_ctm_not_ma_ch_diamond_clubGuessingStar :
    ∃ M : CTM.{0}, ¬ Satisfies M.carrier martinAxiomAleph1Sentence ∧
      Satisfies M.carrier chSentence ∧ Satisfies M.carrier diamondSentence ∧
      Satisfies M.carrier clubGuessingStarSentence := by
  obtain ⟨M, hCH, _, _, _, _, _, _, _, _, hD, _, hC, _⟩ := exists_ctm_constructible_profile.{0}
  exact ⟨M, fun hs => chIn_implies_not_martinAxiomAleph1In hCH
      (satisfies_martinAxiomAleph1Sentence_iff.mp hs),
    satisfies_chSentence_iff.mpr hCH, satisfies_diamondSentence_iff.mpr hD,
    satisfies_clubGuessingStarSentence_iff.mpr hC⟩

/-- The conjunction of the sentences for Martin's axiom at `ℵ₁` and for the negation of the
continuum hypothesis, which in the universe `ZFSet.{0}` says
`MartinsAxiomKappa (Cardinal.aleph 1) ∧ ¬ 𝔠 = ℵ₁`, holds in a countable transitive model of
ZFC. -/
def maNotCHConsistentWithZFC :
    ConsistentWithZFC
      (MartinsAxiomKappa (Cardinal.aleph 1) ∧ ¬ Cardinal.continuum.{0} = Cardinal.aleph 1) :=
  martinAxiomAleph1IndependentOfZFC.toConsistentWithZFC.and chIndependentOfZFC.consistentNot
    (let ⟨M, hMA, hCH, _⟩ := exists_ctm_ma_not_ch_not_diamond_not_clubGuessingStar; ⟨M, hMA, hCH⟩)

/-- The conjunction of the sentences for Martin's axiom at `ℵ₁` and for the negations of the
continuum hypothesis, diamond and club-guessing-star, which in the universe `ZFSet.{0}` says
`MartinsAxiomKappa (Cardinal.aleph 1) ∧ ¬ 𝔠 = ℵ₁ ∧ ¬ Diamond ∧ ¬ ClubGuessingStar`, holds in a
countable transitive model of ZFC (a model of Martin's axiom for `ℵ₁` with `𝔠 = ℵ₂`). -/
def maModel4ConsistentWithZFC :
    ConsistentWithZFC
      (MartinsAxiomKappa (Cardinal.aleph 1) ∧
        (¬ Cardinal.continuum.{0} = Cardinal.aleph 1 ∧ ¬ Diamond ∧ ¬ ClubGuessingStar)) :=
  martinAxiomAleph1IndependentOfZFC.toConsistentWithZFC.and model4ConsistentWithZFC
    (by
      obtain ⟨M, hMA, hCH, hD, hC⟩ := exists_ctm_ma_not_ch_not_diamond_not_clubGuessingStar
      exact ⟨M, hMA, hCH, hD, hC⟩)

/-- The conjunction of the sentences for the negation of Martin's axiom at `ℵ₁` and for the
continuum hypothesis, diamond and club-guessing-star, which in the universe `ZFSet.{0}` says
`¬ MartinsAxiomKappa (Cardinal.aleph 1) ∧ 𝔠 = ℵ₁ ∧ Diamond ∧ ClubGuessingStar`, holds in a
countable transitive model of ZFC (the constructible model). -/
def notMAModel1ConsistentWithZFC :
    ConsistentWithZFC
      (¬ MartinsAxiomKappa (Cardinal.aleph 1) ∧
        (Cardinal.continuum.{0} = Cardinal.aleph 1 ∧ Diamond ∧ ClubGuessingStar)) :=
  martinAxiomAleph1IndependentOfZFC.consistentNot.and model1ConsistentWithZFC
    (by
      obtain ⟨M, hMA, hCH, hD, hC⟩ := exists_ctm_not_ma_ch_diamond_clubGuessingStar
      exact ⟨M, hMA, hCH, hD, hC⟩)

/-! ### Library theorems specialised to the universe -/

/-- Martin's axiom at `ℵ₁` refutes the continuum hypothesis: the library's theorem
`chIn_implies_not_martinAxiomAleph1In`, valid in every transitive model, read in the universe
`ZFSet.{0}`. -/
theorem not_ch_of_martinsAxiomKappa_aleph1 (h : MartinsAxiomKappa (Cardinal.aleph 1)) :
    ¬ Cardinal.continuum.{0} = Cardinal.aleph 1 := fun hCH =>
  chIn_implies_not_martinAxiomAleph1In (chIn_univ_iff.mpr hCH) (martinAxiomAleph1In_univ_iff.mpr h)

/-- Martin's axiom at `ℵ₁` refutes club-guessing-star: the library's theorem
`martinAxiomAleph1In_implies_not_clubGuessingStarIn`, valid in every transitive model, read in
the universe `ZFSet.{0}`. -/
theorem not_clubGuessingStar_of_martinsAxiomKappa_aleph1
    (h : MartinsAxiomKappa (Cardinal.aleph 1)) : ¬ ClubGuessingStar := fun hC =>
  martinAxiomAleph1In_implies_not_clubGuessingStarIn (martinAxiomAleph1In_univ_iff.mpr h)
    (clubGuessingStarIn_univ_iff.mpr hC)

/-- Martin's axiom at `ℵ₁` refutes the existence of a normal binary Souslin tree: the library's
theorem `martinAxiomAleph1In_implies_not_existsBinarySouslinTreeIn`, valid in every transitive
model, read in the universe `ZFSet.{0}`. -/
theorem not_existsBinarySouslinTree_of_martinsAxiomKappa_aleph1
    (h : MartinsAxiomKappa (Cardinal.aleph 1)) : ¬ SuslinLine.ExistsBinarySouslinTree :=
  fun hS => martinAxiomAleph1In_implies_not_existsBinarySouslinTreeIn
    (martinAxiomAleph1In_univ_iff.mpr h) (existsBinarySouslinTreeIn_univ_iff.mpr hS)

end TopologyByExample.Forcing

end
end _Consolidated_002
