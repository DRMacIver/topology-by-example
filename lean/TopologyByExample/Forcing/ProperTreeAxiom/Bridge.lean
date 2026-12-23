/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.ProperTreeAxiom.Principle
public import TopologyByExample.Forcing.ProperTreeAxiom.TreeCode
public import TopologyByExample.Forcing.ProperTreeAxiom.Combinatorial
public import TopologyByExample.Axioms.Independence.PFA
import all TopologyByExample.Axioms.Independence.PFA

/-!
# The proper forcing axiom for a Souslin tree in the universe of sets

The statement `ProperTreePrincipleIn`, read in the universe of sets, is the axiom
`SetTheory.ProperTreeAxiom`.

The translation of filters in both directions is taken from the proof of `pfaIn_univ_iff` in
`TopologyByExample.Axioms.Independence.PFA`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal

namespace TopologyByExample.Forcing

open SuslinLine SetTheory

/-- Filters for the poset of codes of `P` with a least element give filters for `P`. -/
theorem exists_isGenericFilter_of_hasFiltersIn {P : Type} [Preorder P] [hPne : Nonempty P]
    (h : HasFiltersIn (Set.univ : Set ZFSet.{0}) (univPosetOfPreorder (WithBot P)))
    (D : Set (Set P)) (hD : ∀ d ∈ D, IsCofinal d) (hDκ : #D ≤ ℵ₁) :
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
    have hD'le : #D' ≤ Cardinal.aleph 1 := Cardinal.mk_image_le.trans hDκ
    let poset := univPosetOfPreorder (WithBot P)
    have hInj : HasInjectionIn (Set.univ : Set ZFSet.{0}) (codeFamily D')
        (aleph1In (Set.univ : Set ZFSet.{0})) := by
      rw [hasInjectionIn_univ_iff, card_aleph1In_univ]
      exact (card_codeFamily_le D').trans hD'le
    have hDense : ∀ X ∈ codeFamily D', poset.IsDense X := by
      intro X hX
      obtain ⟨d', hd', rfl⟩ := mem_codeFamily.mp hX
      exact isDense_codeSet (hD'cof d' hd')
    obtain ⟨H, -, hHP, _, hup, hdir, hmeet⟩ :=
      h (codeFamily D') (Set.mem_univ _) hInj hDense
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

/-- Filters for a type isomorphic to the conditions of a poset of sets give filters for the
poset. -/
theorem hasFiltersIn_univ_of_forall (poset : ForcingPoset (Set.univ : Set ZFSet.{0})) {S : Type}
    [Preorder S] (E : poset.Conditions ≃o S) (h : ∀ D : Set (Set S), (∀ d ∈ D, IsCofinal d) →
      #D ≤ ℵ₁ → ∃ G : Set S, IsGenericFilter D G) :
    HasFiltersIn (Set.univ : Set ZFSet.{0}) poset := by
  intro 𝒟 _ hInj hDense
  rw [hasInjectionIn_univ_iff, card_aleph1In_univ] at hInj
  let mkC (x : ZFSet.{0}) (hx : x ∈ poset.P) : poset.Conditions := ⟨x, hx⟩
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
  have hD_card : #D ≤ Cardinal.aleph 1 := by
    have hle : Cardinal.lift.{1, 0} #D ≤ #((𝒟 : Set ZFSet.{0})) := by
      simpa [D] using Cardinal.mk_image_le_lift (f := toSet) (s := (𝒟 : Set ZFSet.{0}))
    have hcard : #((𝒟 : Set ZFSet.{0})) = Cardinal.lift.{1, 0} (ZFSet.card 𝒟) :=
      ZFSet.cardinalMk_coe_sort
    exact (Cardinal.lift_le.mp (hle.trans_eq hcard)).trans hInj
  obtain ⟨G, ⟨⟨g, hg⟩, hdir, hlow⟩, hmeet⟩ :=
    h D hD_cof hD_card
  have hone : E (mkC poset.one poset.one_mem_P) ∈ G := by
    have hle : E (mkC poset.one poset.one_mem_P) ≤ g := by
      refine E.symm.le_iff_le.mp ?_
      rw [E.symm_apply_apply]
      exact poset.le_one (E.symm g).val (E.symm g).property
    exact hlow hle hg
  refine ⟨ZFSet.sep (fun x => ∃ hx : x ∈ poset.P, E (mkC x hx) ∈ G) poset.P,
    Set.mem_univ _, ZFSet.sep_subset, ZFSet.mem_sep.mpr ⟨poset.one_mem_P, _, hone⟩, ?_, ?_, ?_⟩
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

/-- The two definitions of posets keeping a tree agree. -/
theorem keepsTreeIn_univ_iff {Q : ForcingPoset (Set.univ : Set ZFSet.{0})} {W : ZFSet.{0}}
    {B : BinarySouslinTree} {f : B.Node → ZFSet.{0}} (hf : IsTreeCode B W f) :
    KeepsTreeIn (Set.univ : Set ZFSet.{0}) Q.P Q.le W ↔ KeepsTree B Q.Conditions := by
  have comp {p q : Q.Conditions} : CompatIn Q.P Q.le p.val q.val ↔ Compatible p q :=
    ⟨fun ⟨r, hr, h, h'⟩ ↦ ⟨⟨r, hr⟩, h, h'⟩, fun ⟨r, h, h'⟩ ↦ ⟨r.val, r.property, h, h'⟩⟩
  constructor
  · intro h A hA p
    let A' := ZFSet.sep (fun z ↦ ∃ a ∈ A, z = ZFSet.pair a.1.val (f a.2)) (ZFSet.prod Q.P W)
    have hA' {p : Q.Conditions} {n : B.Node} : ZFSet.pair p.val (f n) ∈ A' ↔ (p, n) ∈ A := by
      rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
      constructor
      · rintro ⟨-, ⟨p', n'⟩, ha, he⟩
        obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp he
        obtain rfl : p = p' := Subtype.ext h1
        obtain rfl := hf.inj _ _ h2
        exact ha
      · exact fun ha ↦ ⟨⟨p.property, hf.mem n⟩, _, ha, rfl⟩
    obtain ⟨q, hq, hqp, C, -, hC, hAC⟩ := h A' (Set.mem_univ _)
      ⟨ZFSet.sep_subset, fun p hp q hq s hs t ht hps hqt hpq hst ↦ by
        obtain ⟨n, rfl⟩ := hf.surj s hs
        obtain ⟨m, rfl⟩ := hf.surj t ht
        rw [← hf.prefix_iff]
        exact hA _ ((hA' (p := ⟨p, hp⟩)).mp hps) _ ((hA' (p := ⟨q, hq⟩)).mp hqt)
          ((comp (p := ⟨p, hp⟩) (q := ⟨q, hq⟩)).mp hpq) fun he ↦ hst (congrArg f he)⟩ p.val
        p.property
    rw [isCountableIn_univ_iff, card_le_aleph0_iff_countable] at hC
    exact ⟨⟨q, hq⟩, hqp, f ⁻¹' C, hC.preimage fun n m he ↦ hf.inj n m he, fun a ha hc ↦
      hAC a.1.val a.1.property (f a.2) (hf.mem _) (hA'.mpr ha) (comp.mpr hc)⟩
  · rintro h A - ⟨-, hA⟩ p hp
    obtain ⟨q, hqp, C, hC, hAC⟩ := h {a | ZFSet.pair a.1.val (f a.2) ∈ A}
      (fun a ha b hb hab hne ↦ by
        rw [hf.prefix_iff]
        exact hA _ a.1.property _ b.1.property _ (hf.mem _) _ (hf.mem _) ha hb (comp.mpr hab)
          fun he ↦ hne (hf.inj _ _ he)) ⟨p, hp⟩
    refine ⟨q.val, q.property, hqp, ZFSet.sep (fun s ↦ ∃ n ∈ C, f n = s) W, Set.mem_univ _, ?_,
      fun r hr s hs hrs hrq ↦ ?_⟩
    · rw [isCountableIn_univ_iff, card_le_aleph0_iff_countable]
      exact (hC.image f).mono fun s hs ↦ (ZFSet.mem_sep.mp hs).2
    · obtain ⟨n, rfl⟩ := hf.surj s hs
      exact ZFSet.mem_sep.mpr ⟨hs, n, hAC (⟨r, hr⟩, n) hrs
        ((comp (p := ⟨r, hr⟩) (q := q)).mp hrq), rfl⟩

/-- **The principle in the universe of sets** is the proper forcing axiom for a Souslin tree. -/
theorem properTreePrincipleIn_univ_iff :
    ProperTreePrincipleIn (Set.univ : Set ZFSet.{0}) ↔ ProperTreeAxiom := by
  rw [properTreeAxiom_iff_cofinal]
  constructor
  · rintro ⟨W, -, hW, h⟩
    obtain ⟨B, f, hf⟩ := exists_isTreeCode_of_isBinarySouslinTreeIn hW
    refine ⟨B, fun P _ _ hP hk D hD hDκ ↦ ?_⟩
    let poset := univPosetOfPreorder (WithBot P)
    let e : WithBot P ≃o poset.Conditions :=
      { toFun := fun a => ⟨preorderCode a, preorderCode_mem_preorderConditions a⟩
        invFun := fun x => (mem_preorderConditions.mp x.property).choose
        left_inv := fun a => preorderCode_injective
          (mem_preorderConditions.mp (preorderCode_mem_preorderConditions a)).choose_spec
        right_inv := fun x => Subtype.ext (mem_preorderConditions.mp x.property).choose_spec
        map_rel_iff' := fun {a b} => univPosetOfPreorder_le_iff }
    have hk' : KeepsTree B (WithBot P) := hk.of_dense WithBot.coeOrderHom fun q ↦ by
      cases q with
      | bot => exact ⟨Classical.arbitrary P, bot_le⟩
      | coe a => exact ⟨a, le_rfl⟩
    exact exists_isGenericFilter_of_hasFiltersIn (h poset
      ((isProperIn_univ_iff_isProper poset).mpr (isProper_of_orderIso e (isProper_withBot hP)))
      ((keepsTreeIn_univ_iff hf).mpr
        (hk'.of_dense e.toOrderEmbedding fun q ↦ ⟨e.symm q, by simp⟩))) D hD hDκ
  · rintro ⟨B, h⟩
    obtain ⟨W, f, hW, hf⟩ := exists_isTreeCode B
    refine ⟨W, Set.mem_univ _, hW, fun Q hQ hk ↦ ?_⟩
    let e : Q.Conditions ≃ Shrink.{0} Q.Conditions := equivShrink Q.Conditions
    let : Preorder (Shrink.{0} Q.Conditions) := Preorder.lift e.symm
    let E : Q.Conditions ≃o Shrink.{0} Q.Conditions :=
      { toEquiv := e
        map_rel_iff' := by
          intro a b
          change e.symm (e a) ≤ e.symm (e b) ↔ a ≤ b
          rw [e.symm_apply_apply, e.symm_apply_apply] }
    have : Nonempty (Shrink.{0} Q.Conditions) := ⟨e ⟨Q.one, Q.one_mem_P⟩⟩
    exact hasFiltersIn_univ_of_forall Q E (h _
      (isProper_of_orderIso E ((isProperIn_univ_iff_isProper Q).mp hQ))
      (((keepsTreeIn_univ_iff hf).mp hk).of_dense E.toOrderEmbedding fun q ↦ ⟨E.symm q, by simp⟩))

end TopologyByExample.Forcing
