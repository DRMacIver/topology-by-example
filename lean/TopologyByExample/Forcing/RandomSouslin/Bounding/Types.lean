/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomSouslin.Bounding.Homogeneous
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.Constructible.Axioms
import TopologyByExample.Forcing.Layer028
import all TopologyByExample.Forcing.RandomSouslin.Unbounded

/-!
# Predecessors of points in a forced Souslin relation

Let a condition of a ccc poset represented by sets of positive measure force a relation on `ω₁` to
be a transitive Souslin relation, and let `γ` be a countable ordinal. There are countably many
points `i` such that each point above `γ` is forced to have the same predecessors below `γ` as one
of them. Otherwise some generic extension has unboundedly many points `b` whose predecessors below
`γ` differ from those of all smaller points above `γ`. Two of these are related, and related points
have the same predecessors below `γ`.

Let `b ξ` be a sequence of points tending to infinity, and let `L ξ` be regular sets below the
condition. By the previous statement and the existence of homogeneous families of events, for each
positive error there is an unbounded set of `ξ` for which the measure of the part of `L ξ` where no
member of `A` is related to `b ξ` is almost independent of `ξ`, uniformly for all finite subsets
`A` of `γ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.Forcing

open TransitiveModel MeasureTheory CanjarIteration

/-- The value of a function at a term is a term. -/
theorem termApply {N : Set ZFSet.{u}} [TransitiveModel N] {t s : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ht : Term N t) (hs : Term N s) : Term N (fun ρ ↦ apply (t ρ) (s ρ)) := by
  refine Term.map₂ (f := apply) ?_ (fun x hx y hy ↦ apply_mem hx hy) ht hs
  have h : DefinablePred N (fun ρ ↦ ∀ w ∈ N, w ∈ ρ 0 ↔
      ∃ b ∈ N, ZFSet.pair (ρ 2) b ∈ ρ 1 ∧ w ∈ b) := by
    definable_terms
  refine h.of_iff fun ρ hρ ↦ ?_
  have hm (w : ZFSet.{u}) (hw : w ∈ N) : (∃ b ∈ N, ZFSet.pair (ρ 2) b ∈ ρ 1 ∧ w ∈ b) ↔
      w ∈ apply (ρ 1) (ρ 2) := by
    simp only [apply, ZFSet.mem_sUnion, ZFSet.mem_sep]
    constructor
    · exact fun ⟨b, _, h1, h2⟩ ↦ ⟨b, ⟨mem_ran.mpr ⟨_, h1⟩, h1⟩, h2⟩
    · exact fun ⟨b, ⟨h, h1⟩, h2⟩ ↦ ⟨b, trans (ran_mem (hρ 1)) h, h1, h2⟩
  constructor
  · intro h
    refine ZFSet.ext fun w ↦ ⟨fun hw ↦ ?_, fun hw ↦ ?_⟩
    · have hwN := trans (hρ 0) hw
      exact (hm w hwN).mp ((h w hwN).mp hw)
    · have hwN := trans (apply_mem (hρ 1) (hρ 2)) hw
      exact (h w hwN).mpr ((hm w hwN).mpr hw)
  · intro h w hw
    rw [hm w hw, h]

/-- The condition `p` forces that `a` is related to `b`. -/
@[expose] def Rel (E a b p : ZFSet.{u}) : Prop := ZFSet.pair p (ZFSet.pair a b) ∈ E

/-- The condition `p` forces that `i` and `b` have the same predecessors in `γ`. -/
@[expose] def Same {M : Set ZFSet.{u}} [TransitiveModel M] (P : ForcingPoset M)
    (E γ i b p : ZFSet.{u}) : Prop :=
  p ∈ P.P ∧ ∀ q ∈ P.P, P.Le q p → ∀ a ∈ γ, (Rel E a i q ↔ Rel E a b q)

/-- The condition `p₀` forces a relation, decided by the set `E` of the model, to be a transitive
Souslin relation on `ω₁`. -/
structure IsForcedTransitive (M : CTM.{u}) (P : ForcingPoset M.carrier) (p₀ E : ZFSet.{u}) :
    Prop extends IsForcedRelation M P p₀ E where
  /-- The condition forces that the relation is transitive. -/
  transitive : ∀ G, IsGeneric P G → p₀ ∈ G → ∀ a b c, (∃ p ∈ G, Rel E a b p) →
    (∃ p ∈ G, Rel E b c p) → ∃ p ∈ G, Rel E a c p

section Same

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P : ForcingPoset M} {E γ : ZFSet.{u}}

/-- Forcing the relation between terms is definable. -/
theorem definable_rel (hE : E ∈ M) {t s r : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : Term M t)
    (hs : Term M s) (hr : Term M r) : DefinablePred M (fun ρ ↦ Rel E (t ρ) (s ρ) (r ρ)) :=
  Term.in_ (hr.pair (ht.pair hs)) (.const hE)

/-- Forcing the same predecessors is definable. -/
theorem definable_same (hE : E ∈ M) (hγ : γ ∈ M) {t s r : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ht : Term M t) (hs : Term M s) (hr : Term M r) :
    DefinablePred M (fun ρ ↦ Same P E γ (t ρ) (s ρ) (r ρ)) := by
  have hP := P.P_mem
  have hle : Definable2 M P.Le := (P.delta0_le 0 1).toDefinable
  refine definable_and (Term.in_ hr (.const hP)) (Term.ball (Q := fun q ρ ↦ P.Le q (r ρ) → ∀ a ∈ γ,
    (Rel E a (t ρ) q ↔ Rel E a (s ρ) q)) (.const hP) (definable_imp
      (hle.app_term (.var 0) (hr.lift 1))
      (Term.ball (Q := fun a ρ ↦ Rel E a (t (fun i ↦ ρ (i + 1))) (ρ 0) ↔
        Rel E a (s (fun i ↦ ρ (i + 1))) (ρ 0)) (.const hγ) (definable_iff
          (definable_rel hE (.var 0) (ht.lift 2) (.var 1))
          (definable_rel hE (.var 0) (hs.lift 2) (.var 1))))))

/-- The conditions forcing the same predecessors form a regular set. -/
theorem isRegularSet_same (hE : E ∈ M) (hr : ∀ z, IsRegularSet P fun p ↦ ZFSet.pair p z ∈ E)
    (hγ : γ ∈ M) {i b : ZFSet.{u}} (hi : i ∈ M) (hb : b ∈ M) : IsRegularSet P (Same P E γ i b) where
  definable := definable_same hE hγ (.const hi) (.const hb) (.var 0)
  down p q hqp h := ⟨hqp.mem_left, fun r hr hrq ↦ h.2 r hr (hrq.trans hqp)⟩
  up p hp h := ⟨hp, fun q hq hqp a ha ↦ by
    constructor <;> intro hR <;> refine (hr _).up q hq fun r hrq ↦ ?_ <;>
      obtain ⟨s, hsr, hs⟩ := h r (hrq.trans hqp)
    · exact ⟨s, hsr, (hs.2 s hs.1 (.refl hs.1) a ha).mp ((hr _).down _ _ (hsr.trans hrq) hR)⟩
    · exact ⟨s, hsr, (hs.2 s hs.1 (.refl hs.1) a ha).mpr ((hr _).down _ _ (hsr.trans hrq) hR)⟩⟩

/-- Having the same predecessors is transitive. -/
theorem Same.trans {i j b p : ZFSet.{u}} (h : Same P E γ i j p) (h' : Same P E γ j b p) :
    Same P E γ i b p :=
  ⟨h.1, fun q hq hqp a ha ↦ (h.2 q hq hqp a ha).trans (h'.2 q hq hqp a ha)⟩

end Same

section Bound

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {p₀ E γ : ZFSet.{u}}

/-- A related pair is forced by every condition below which it holds in all generic extensions. -/
private theorem rel_of_generic (hr : ∀ z, IsRegularSet P fun p ↦ ZFSet.pair p z ∈ E)
    {a b q : ZFSet.{u}} (hq : q ∈ P.P) (h : ∀ G, IsGeneric P G → q ∈ G → ∃ p ∈ G, Rel E a b p) :
    Rel E a b q := by
  refine (hr _).up q hq fun r hrq ↦ ?_
  obtain ⟨G, hG, hrG⟩ := exists_generic M P hrq.mem_left
  obtain ⟨p, hp, hR⟩ := h G hG (hG.upward hrG hq hrq)
  obtain ⟨s, hs, hsr, hsp⟩ := hG.directed hrG hp
  exact ⟨s, hsr, (hr _).down _ _ hsp hR⟩

/-- Related points have the same predecessors below smaller ordinals. -/
theorem IsForcedTransitive.same_of_rel (h₀ : IsForcedTransitive M P p₀ E) {i b p : ZFSet.{u}}
    (hp : P.Le p p₀) (hγ : γ ⊆ i) (h : Rel E i b p) : Same P E γ i b p := by
  refine ⟨hp.mem_left, fun q hq hqp a ha ↦ ?_⟩
  have hR := (h₀.regular _).down _ _ hqp h
  constructor <;> intro h' <;> refine rel_of_generic h₀.regular hq fun G hG hqG ↦ ?_ <;>
    have hG₀ := hG.upward hqG h₀.mem_P (hqp.trans hp)
  · exact h₀.transitive G hG hG₀ a i b ⟨q, hqG, h'⟩ ⟨q, hqG, hR⟩
  · exact (h₀.souslin G hG hG₀).linear a i b (hγ ha) ⟨q, hqG, h'⟩ ⟨q, hqG, hR⟩

/-- Every point is forced to have the same predecessors below `γ` as some point from a countable
set. -/
theorem IsForcedTransitive.exists_types (h₀ : IsForcedTransitive M P p₀ E)
    (hP : HasCCC M.carrier P) (hγ : γ ∈ aleph1In M.carrier) :
    ∃ I ∈ M.carrier, IsCountableIn M.carrier I ∧ I ⊆ aleph1In M.carrier ∧
      ∀ b ∈ aleph1In M.carrier, γ ∈ b → ∀ p, P.Le p p₀ →
        ∃ i ∈ I, ∃ q, P.Le q p ∧ Same P E γ i b q := by
  let W := aleph1In M.carrier
  have hW : W ∈ M.carrier := aleph1In_mem
  have ho := isOrdinal_aleph1In (M := M.carrier)
  have hγM := M.model.trans hW hγ
  have hPP := P.P_mem
  have hE := h₀.mem
  have hp₀M := M.model.trans hPP h₀.mem_P
  have hle : Definable2 M.carrier P.Le := (P.delta0_le 0 1).toDefinable
  -- some bound works for all larger points
  have hstep : ∃ δ ∈ W, γ ∈ δ ∧ ∀ b ∈ W, δ ∈ b → ∀ p, P.Le p p₀ →
      ∃ i ∈ b, γ ⊆ i ∧ ∃ q, P.Le q p ∧ Same P E γ i b q := by
    by_contra hno
    push Not at hno
    let R (b p : ZFSet.{u}) := γ ∈ b ∧ P.Le p p₀ ∧
      ∀ i ∈ b, γ ⊆ i → ∀ q ∈ P.P, P.Le q p → ¬ Same P E γ i b q
    have hR : Definable2 M.carrier R := by
      refine definable_and (Term.in_ (.const hγM) (.var 0)) (definable_and
        (hle.app_term (.var 1) (.const hp₀M)) (Term.ball (Q := fun i ρ ↦ γ ⊆ i → ∀ q ∈ P.P,
          P.Le q (ρ 1) → ¬ Same P E γ i (ρ 0) q) (.var 0) (definable_imp
            (Term.subset (.const hγM) (.var 0)) (Term.ball (Q := fun q ρ ↦ P.Le q (ρ 2) →
              ¬ Same P E γ (ρ 0) (ρ 1) q) (.const hPP) (definable_imp
                (hle.app_term (.var 0) (.var 3))
                (definable_same hE hγM (.var 1) (.var 2) (.var 0)).not)))))
    let Z := ZFSet.pairSep R W P.P
    have hZ : Z ∈ M.carrier := pairSep_mem hR hW hPP
    have hmem {b p : ZFSet.{u}} : ZFSet.pair b p ∈ Z ↔ b ∈ W ∧ p ∈ P.P ∧ R b p := pair_mem_pairSep
    obtain ⟨G, hG, hGu⟩ := Filling.exists_generic_unbounded M P hP hZ fun α hα ↦ by
      have hγ' := isLimitOrdinal_aleph1In.2.2 γ hγ
      let δ := α ∪ insert γ γ
      have hδ : δ ∈ W := union_mem_of_isOrdinal ho hα hγ'
      obtain ⟨b, hb, hδb, p, hp, h⟩ := hno δ hδ
        (ZFSet.mem_union.mpr (.inr (ZFSet.mem_insert _ _)))
      have hsub : ∀ x ∈ W, x ⊆ δ → x ∈ b := fun x hx hxδ ↦ by
        rcases (ho.mem hx).mem_trichotomous (ho.mem hδ) with h | h | h
        · exact (ho.mem hb).isTransitive _ hδb h
        · exact h ▸ hδb
        · exact (ZFSet.mem_irrefl _ (hxδ h)).elim
      refine ⟨b, hb, p, hp.mem_left, hsub α hα fun _ h ↦ ZFSet.mem_union.mpr (.inl h),
        hmem.mpr ⟨hb, hp.mem_left, ?_, hp, fun i hi hγi q _ hqp ↦ h i hi hγi q hqp⟩⟩
      exact hsub γ hγ fun _ h ↦ ZFSet.mem_union.mpr (.inr (ZFSet.mem_insert_of_mem _ h))
    let N := (M.extend P hG).carrier
    have hsub : M.carrier ⊆ N := subset_genericExtension P hG.one_mem
    have hgen : genericSet P G ∈ N := genericSet_mem_genericExtension P hG.toIsFilter
    have hw : aleph1In N = W := ccc_aleph1In_eq M P hP hG
    let Y := ZFSet.sep (fun b ↦ ∃ p ∈ genericSet P G, ZFSet.pair b p ∈ Z) W
    have hY : Y ∈ N := by
      have hZN := hsub hZ
      refine sep_mem' (hsub hW) ?_
      definable_terms
    have hYm {b : ZFSet.{u}} : b ∈ Y ↔ ∃ p ∈ G, ZFSet.pair b p ∈ Z := by
      simp only [Y, ZFSet.mem_sep, mem_genericSet hG.subset]
      exact and_iff_right_of_imp fun ⟨p, _, h⟩ ↦ (hmem.mp h).1
    obtain ⟨_, _, p₁, hp₁, -, h₁⟩ := hGu γ hγ
    have hG₀ := hG.upward hp₁ h₀.mem_P (hmem.mp h₁).2.2.2.1
    have hs := h₀.souslin G hG hG₀
    obtain ⟨a, ha, b, hb, r, hr, hrE⟩ := hs.exists_rel Y hY
      (by rw [hw]; exact ZFSet.sep_subset) fun α hα ↦ by
        obtain ⟨ξ, _, p, hp, hαξ, h⟩ := hGu α (show α ∈ W from hw ▸ hα)
        exact ⟨ξ, hYm.mpr ⟨p, hp, h⟩, hαξ⟩
    have hab := hs.lt a b ⟨r, hr, hrE⟩
    obtain ⟨p, hp, hpZ⟩ := hYm.mp ha
    obtain ⟨p', hp', hpZ'⟩ := hYm.mp hb
    obtain ⟨haW, -, hγa, -, -⟩ := hmem.mp hpZ
    obtain ⟨-, -, -, hp'₀, hno'⟩ := hmem.mp hpZ'
    obtain ⟨s, hs, hsr, hsp⟩ := hG.directed hr hp'
    have hγa' : γ ⊆ a := (ho.mem haW).isTransitive _ hγa
    exact hno' a hab hγa' s (hG.subset hs) hsp (h₀.same_of_rel (hsp.trans hp'₀) hγa'
      ((h₀.regular _).down _ _ hsr hrE))
  obtain ⟨δ, hδ, hγδ, hδb⟩ := hstep
  have hδ' := isLimitOrdinal_aleph1In.2.2 δ hδ
  refine ⟨insert δ δ, M.model.trans hW hδ', isCountableIn_of_mem_aleph1In hδ',
    (ho.isTransitive _ hδ'), fun b hb hγb p hp ↦ ?_⟩
  -- a minimal point with the same predecessors
  let T := {i | i ∈ W ∧ γ ⊆ i ∧ ∃ q, P.Le q p ∧ Same P E γ i b q}
  have hT : T.Nonempty := ⟨b, hb, (ho.mem hb).isTransitive _ hγb, p, .refl hp.mem_left,
    hp.mem_left, fun _ _ _ _ _ ↦ Iff.rfl⟩
  obtain ⟨i, ⟨hi, hγi, q, hqp, hq⟩, hmin⟩ := ZFSet.mem_wf.has_min T hT
  refine ⟨i, ?_, q, hqp, hq⟩
  rcases (ho.mem hi).mem_trichotomous (ho.mem hδ) with h | h | h
  · exact ZFSet.mem_insert_of_mem _ h
  · exact h ▸ ZFSet.mem_insert _ _
  · obtain ⟨j, hj, hγj, r, hrq, hr⟩ := hδb i hi h q (hqp.trans hp)
    exact (hmin j ⟨ho.isTransitive _ hi hj, hγj, r, hrq.trans hqp, hr.trans
      ((isRegularSet_same hE h₀.regular hγM (M.model.trans hW hi) (M.model.trans hW hb)).down _ _
        hrq hq)⟩ hj).elim

end Bound

end TopologyByExample.Forcing
