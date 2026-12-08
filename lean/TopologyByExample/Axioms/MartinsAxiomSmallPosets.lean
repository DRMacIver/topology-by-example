/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.SetTheoryFoundation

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
David R. MacIver, who reviews it and is responsible for it.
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
