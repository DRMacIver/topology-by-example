/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.ProperTreeAxiom.Principle
public import TopologyByExample.Forcing.Poset.Meets
public import TopologyByExample.Forcing.ProperTreeAxiom.Combinatorial
public import TopologyByExample.Axioms.Independence.BinarySouslinTree
public import TopologyByExample.Axioms.Independence.PFA

/-!
# The proper forcing axiom for a Souslin tree in the universe of sets

The statement `ProperTreePrincipleIn`, read in the universe of sets, is the axiom
`SetTheory.ProperTreeAxiom`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal

namespace TopologyByExample.Forcing

open SuslinLine SetTheory

/-- The two definitions of posets keeping a tree agree. -/
theorem keepsTreeIn_univ_iff {Q : ForcingPoset (Set.univ : Set ZFSet.{0})} {W : ZFSet.{0}}
    {B : BinarySouslinTree} {f : B.Node → ZFSet.{0}} (hf : IsTreeCode B W f) :
    KeepsTreeIn (Set.univ : Set ZFSet.{0}) Q.P Q.le W ↔ KeepsTree B Q.Conditions := by
  have comp {p q : Q.Conditions} : Meets Q.P Q.le p.val q.val ↔ Compatible p q :=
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
    let e := codeIso (WithBot P)
    have hk' : KeepsTree B (WithBot P) := hk.of_dense WithBot.coeOrderHom fun q ↦ by
      cases q with
      | bot => exact ⟨Classical.arbitrary P, bot_le⟩
      | coe a => exact ⟨a, le_rfl⟩
    exact exists_isGenericFilter_of_univ hD fun 𝒟 hc ↦ h poset
      ((isProperIn_univ_iff_isProper poset).mpr (isProper_of_orderIso e (isProper_withBot hP)))
      ((keepsTreeIn_univ_iff hf).mpr (hk'.of_dense e.toOrderEmbedding fun q ↦ ⟨e.symm q, by simp⟩))
      𝒟 (Set.mem_univ _) (hasInjectionIn_univ_aleph1In (hc.trans hDκ))
  · rintro ⟨B, h⟩
    obtain ⟨W, f, hW, hf⟩ := exists_isTreeCode B
    refine ⟨W, Set.mem_univ _, hW, fun Q hQ hk ↦ ?_⟩
    obtain ⟨S, _, _, ⟨E⟩⟩ := exists_small_orderIso Q
    intro 𝒟 _ hInj hDense
    rw [hasInjectionIn_univ_iff, card_aleph1In_univ] at hInj
    exact exists_filter_univ_of_orderIso E hDense fun D hD hc ↦ h _
      (isProper_of_orderIso E ((isProperIn_univ_iff_isProper Q).mp hQ))
      (((keepsTreeIn_univ_iff hf).mp hk).of_dense E.toOrderEmbedding fun q ↦ ⟨E.symm q, by simp⟩)
      D hD (hc.trans hInj)

end TopologyByExample.Forcing
