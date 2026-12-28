/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.Forcing.Ambient.Poset

/-!
# Filters for preorders and filters for posets of sets

Forcing axioms for posets of sets in the universe of sets are translated into forcing axioms for
preorders, one poset at a time and for a fixed bound on the number of dense sets.

* `codeIso`: a preorder with a least element is isomorphic to the conditions of its poset of codes.
* `exists_isGenericFilter_of_univ`: filters for the poset of codes of a preorder with a least
  element give filters for the preorder.
* `exists_small_orderIso`: the conditions of a poset of sets are isomorphic to a small preorder.
* `exists_filter_univ_of_orderIso`: filters for that preorder give filters for the poset.

This file was written by Antigravity (Google's AI model), Codex (OpenAI's AI model) and Claude
(Anthropic's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

open Cardinal

namespace TopologyByExample.Forcing

open SetTheory

/-- A set of size at most `ℵ₁` has an injection into the first uncountable cardinal. -/
theorem hasInjectionIn_univ_aleph1In {a : ZFSet.{0}} (h : ZFSet.card a ≤ ℵ₁) :
    HasInjectionIn (Set.univ : Set ZFSet.{0}) a (aleph1In (Set.univ : Set ZFSet.{0})) := by
  rwa [hasInjectionIn_univ_iff, card_aleph1In_univ]

/-- Coding a Lean preorder as a forcing poset is reversible. In the
library's `Conditions` convention, larger is stronger on both sides. -/
@[expose] noncomputable def codeIso (P : Type u) [Preorder P] [OrderBot P] :
    P ≃o (univPosetOfPreorder P).Conditions where
  toEquiv := Equiv.ofBijective (fun a => ⟨preorderCode a, preorderCode_mem_preorderConditions _⟩)
    ⟨fun _ _ h => preorderCode_injective (congrArg Subtype.val h), by
      rintro ⟨p, hp⟩
      obtain ⟨a, rfl⟩ := mem_preorderConditions.mp hp
      exact ⟨a, rfl⟩⟩
  map_rel_iff' := by
    intro a b
    exact univPosetOfPreorder_le_iff (a := b) (b := a)

/-- Filters for the poset of codes of `P` with a least element give filters for `P`. -/
theorem exists_isGenericFilter_of_univ {P : Type} [Preorder P] [hPne : Nonempty P]
    {D : Set (Set P)} (hD : ∀ d ∈ D, IsCofinal d)
    (h : ∀ 𝒟 : ZFSet.{0}, ZFSet.card 𝒟 ≤ #D →
      (∀ X ∈ 𝒟, (univPosetOfPreorder (WithBot P)).IsDense X) →
        ∃ H ∈ (Set.univ : Set ZFSet.{0}), H ⊆ (univPosetOfPreorder (WithBot P)).P ∧
          (univPosetOfPreorder (WithBot P)).one ∈ H ∧
          (∀ p ∈ H, ∀ q ∈ (univPosetOfPreorder (WithBot P)).P,
            (univPosetOfPreorder (WithBot P)).Le p q → q ∈ H) ∧
          (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, (univPosetOfPreorder (WithBot P)).Le r p ∧
            (univPosetOfPreorder (WithBot P)).Le r q) ∧ ∀ X ∈ 𝒟, ∃ p ∈ H, p ∈ X) :
    ∃ G : Set P, IsGenericFilter D G := by
  have ⟨p₀⟩ := hPne
  by_cases hDempty : D = ∅
  · refine ⟨{q | q ≤ p₀}, ⟨⟨p₀, le_rfl⟩, fun a ha b hb => ⟨p₀, le_rfl, ha, hb⟩,
      fun a b hba ha => hba.trans ha⟩, fun d hd => (hDempty ▸ hd).elim⟩
  · let D' : Set (Set (WithBot P)) := (fun d : Set P => ((↑) : P → WithBot P) '' d) '' D
    have hD'cof : ∀ d' ∈ D', IsCofinal d' := by
      rintro _ ⟨d, hdD, rfl⟩ x
      cases x with
      | bot =>
        obtain ⟨q, hqd, _⟩ := hD d hdD p₀
        exact ⟨(q : WithBot P), ⟨q, hqd, rfl⟩, bot_le⟩
      | coe a =>
        obtain ⟨q, hqd, haq⟩ := hD d hdD a
        exact ⟨(q : WithBot P), ⟨q, hqd, rfl⟩, WithBot.coe_le_coe.mpr haq⟩
    let poset := univPosetOfPreorder (WithBot P)
    have hDense : ∀ X ∈ codeFamily D', poset.IsDense X := by
      intro X hX
      obtain ⟨d', hd', rfl⟩ := mem_codeFamily.mp hX
      exact isDense_codeSet (hD'cof d' hd')
    obtain ⟨H, -, hHP, _, hup, hdir, hmeet⟩ :=
      h (codeFamily D') ((card_codeFamily_le D').trans Cardinal.mk_image_le) hDense
    let G : Set P := {a | preorderCode (a : WithBot P) ∈ H}
    refine ⟨G, ⟨?_, ?_, ?_⟩, fun d hdD => ?_⟩
    · obtain ⟨d₀, hd₀D⟩ := Set.ne_empty_iff_nonempty.mp hDempty
      obtain ⟨x, hxH, hxd₀⟩ := hmeet _ (mem_codeFamily.mpr ⟨_, ⟨d₀, hd₀D, rfl⟩, rfl⟩)
      obtain ⟨_, ⟨a, _, rfl⟩, rfl⟩ := mem_codeSet.mp hxd₀
      exact ⟨a, hxH⟩
    · intro a ha b hb
      obtain ⟨r, hrH, hra, hrb⟩ :=
        hdir (preorderCode (a : WithBot P)) ha (preorderCode (b : WithBot P)) hb
      obtain ⟨z, rfl⟩ := mem_preorderConditions.mp (hHP hrH)
      cases z with
      | bot =>
        exact (WithBot.not_coe_le_bot a (univPosetOfPreorder_le_iff.mp hra)).elim
      | coe c =>
        exact ⟨c, hrH, WithBot.coe_le_coe.mp (univPosetOfPreorder_le_iff.mp hra),
          WithBot.coe_le_coe.mp (univPosetOfPreorder_le_iff.mp hrb)⟩
    · intro a b hba ha
      exact hup _ ha _ (preorderCode_mem_preorderConditions (b : WithBot P))
        (univPosetOfPreorder_le_iff.mpr (WithBot.coe_le_coe.mpr hba))
    · obtain ⟨x, hxH, hxd⟩ := hmeet _ (mem_codeFamily.mpr ⟨_, ⟨d, hdD, rfl⟩, rfl⟩)
      obtain ⟨_, ⟨a, had, rfl⟩, rfl⟩ := mem_codeSet.mp hxd
      exact ⟨a, hxH, had⟩

/-- The conditions of a poset of sets are isomorphic to a small preorder. -/
theorem exists_small_orderIso (Q : ForcingPoset (Set.univ : Set ZFSet.{0})) :
    ∃ (S : Type) (_ : Preorder S), Nonempty S ∧ Nonempty (Q.Conditions ≃o S) := by
  let e : Q.Conditions ≃ Shrink.{0} Q.Conditions := equivShrink Q.Conditions
  let : Preorder (Shrink.{0} Q.Conditions) := Preorder.lift e.symm
  refine ⟨_, this, ⟨e ⟨Q.one, Q.one_mem_P⟩⟩, ⟨{ toEquiv := e, map_rel_iff' := ?_ }⟩⟩
  intro a b
  change e.symm (e a) ≤ e.symm (e b) ↔ a ≤ b
  rw [e.symm_apply_apply, e.symm_apply_apply]

/-- Filters for a type isomorphic to the conditions of a poset of sets give filters for the
poset. -/
theorem exists_filter_univ_of_orderIso {Q : ForcingPoset (Set.univ : Set ZFSet.{0})} {S : Type}
    [Preorder S] (E : Q.Conditions ≃o S) {𝒟 : ZFSet.{0}} (hDense : ∀ X ∈ 𝒟, Q.IsDense X)
    (h : ∀ D : Set (Set S), (∀ d ∈ D, IsCofinal d) → #D ≤ ZFSet.card 𝒟 →
      ∃ G : Set S, IsGenericFilter D G) :
    ∃ H ∈ (Set.univ : Set ZFSet.{0}), H ⊆ Q.P ∧ Q.one ∈ H ∧
      (∀ p ∈ H, ∀ q ∈ Q.P, Q.Le p q → q ∈ H) ∧
        (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, Q.Le r p ∧ Q.Le r q) ∧ ∀ X ∈ 𝒟, ∃ p ∈ H, p ∈ X := by
  let mkC (x : ZFSet.{0}) (hx : x ∈ Q.P) : Q.Conditions := ⟨x, hx⟩
  let toSet (X : ZFSet.{0}) : Set S :=
    {x | (E.symm x).val ∈ X}
  let D : Set (Set S) := toSet '' (𝒟 : Set ZFSet.{0})
  have hD_cof : ∀ d ∈ D, IsCofinal d := by
    rintro _ ⟨X, hX𝒟, rfl⟩ x
    obtain ⟨q, hqX, hqLe⟩ := hDense X hX𝒟 (E.symm x).val (E.symm x).property
    refine ⟨E (mkC q hqLe.mem_left), ?_, ?_⟩
    · change (E.symm (E (mkC q hqLe.mem_left))).val ∈ X
      rw [E.symm_apply_apply]
      exact hqX
    · refine E.symm.le_iff_le.mp ?_
      rw [E.symm_apply_apply]
      exact hqLe
  have hD_card : #D ≤ ZFSet.card 𝒟 := by
    have hle : Cardinal.lift.{1, 0} #D ≤ #((𝒟 : Set ZFSet.{0})) := by
      simpa [D] using Cardinal.mk_image_le_lift (f := toSet) (s := (𝒟 : Set ZFSet.{0}))
    have hcard : #((𝒟 : Set ZFSet.{0})) = Cardinal.lift.{1, 0} (ZFSet.card 𝒟) :=
      ZFSet.cardinalMk_coe_sort
    exact Cardinal.lift_le.mp (hle.trans_eq hcard)
  obtain ⟨G, ⟨⟨g, hg⟩, hdir, hlow⟩, hmeet⟩ :=
    h D hD_cof hD_card
  have hone : E (mkC Q.one Q.one_mem_P) ∈ G := by
    have hle : E (mkC Q.one Q.one_mem_P) ≤ g := by
      refine E.symm.le_iff_le.mp ?_
      rw [E.symm_apply_apply]
      exact Q.le_one (E.symm g).val (E.symm g).property
    exact hlow hle hg
  refine ⟨ZFSet.sep (fun x => ∃ hx : x ∈ Q.P, E (mkC x hx) ∈ G) Q.P,
    Set.mem_univ _, ZFSet.sep_subset, ZFSet.mem_sep.mpr ⟨Q.one_mem_P, _, hone⟩, ?_, ?_, ?_⟩
  · intro p hp q hq hpq
    obtain ⟨-, hpP, hpG⟩ := ZFSet.mem_sep.mp hp
    have hle : E (mkC q hq) ≤ E (mkC p hpP) := by
      refine E.symm.le_iff_le.mp ?_
      rw [E.symm_apply_apply, E.symm_apply_apply]
      exact hpq
    exact ZFSet.mem_sep.mpr ⟨hq, hq, hlow hle hpG⟩
  · intro p hp q hq
    obtain ⟨-, hpP, hpG⟩ := ZFSet.mem_sep.mp hp
    obtain ⟨-, hqP, hqG⟩ := ZFSet.mem_sep.mp hq
    obtain ⟨z, hzG, hpz, hqz⟩ := hdir _ hpG _ hqG
    refine ⟨(E.symm z).val, ZFSet.mem_sep.mpr ⟨(E.symm z).property, (E.symm z).property, ?_⟩,
      ?_, ?_⟩
    · have hmk : mkC (E.symm z).val (E.symm z).property = E.symm z := rfl
      rw [hmk, E.apply_symm_apply]
      exact hzG
    · have h1 : E.symm (E (mkC p hpP)) ≤ E.symm z := E.symm.le_iff_le.mpr hpz
      rw [E.symm_apply_apply] at h1
      exact h1
    · have h2 : E.symm (E (mkC q hqP)) ≤ E.symm z := E.symm.le_iff_le.mpr hqz
      rw [E.symm_apply_apply] at h2
      exact h2
  · intro X hX
    obtain ⟨x, hxG, hxX⟩ := hmeet (toSet X) ⟨X, hX, rfl⟩
    have hmk : mkC (E.symm x).val (E.symm x).property = E.symm x := rfl
    refine ⟨(E.symm x).val,
      ZFSet.mem_sep.mpr ⟨(E.symm x).property, (E.symm x).property, ?_⟩, hxX⟩
    rw [hmk, E.apply_symm_apply]
    exact hxG

end TopologyByExample.Forcing
