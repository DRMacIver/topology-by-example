/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfileLadderModel
import all TopologyByExample.OpenProblems.Resolved.ProfileLadderCoding
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# TBE-OP-5880 and TBE-OP-5883

We strengthen the coded ladder principle by requiring countable initial segments and
a listing of the reals on the index set. This implies CH and supplies the hypotheses
of the first-countable ladder construction. The matching consistency result uses the
same forcing as for the original ladder principle.

The generic extension argument adapts Deklan Webster's `LadderCones.Transfer`, written
by Claude Opus 5.6 (Anthropic's AI model).

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set
namespace TopologyByExample.LadderCones
open Forcing

namespace Reading

def listing (T : Set ZFSet.{0}) (w O V : ZFSet.{0}) : Prop :=
  ∀ S ∈ T, ∃ a ∈ O, ∀ n ∈ w, n ∈ S ↔ ZFSet.pair a n ∈ V

def ground (T : Set ZFSet.{0}) : Prop :=
  ∃ w ∈ T, w = ZFSet.omega ∧ ∃ P ∈ T, ∃ L ∈ T, ∃ o ∈ T, ∃ O ∈ T, ∃ H ∈ T,
    ForcingAt T w P L o O H ∧ (∃ J ∈ T, Codes w O J) ∧ (∃ I ∈ T, small w O I) ∧
    ∃ E ∈ T, reads T w P L O E

def target (T : Set ZFSet.{0}) : Prop :=
  ∃ w ∈ T, w = ZFSet.omega ∧ ∃ O ∈ T, ∃ Q ∈ T,
    LadderAt T w O Q ∧ (∃ J ∈ T, Codes w O J) ∧ (∃ I ∈ T, small w O I) ∧
    ∃ V ∈ T, listing T w O V

section Formulas

open PureDelta0

theorem small_def (w O I : ℕ) : PureDelta0 fun ρ : ℕ → ZFSet.{0} ↦ small (ρ w) (ρ O) (ρ I) :=
  (ball O (ball (O + 1) ((mem 0 1).or ((eq 0 1).or (mem 1 0))))).and
    (ball O (ball (O + 1) ((mem 0 1).imp (bex (w + 2) ((trip_mem 2 1 0 (I + 3)).and
      (ball (O + 3) ((trip_mem 3 0 1 (I + 4)).imp (eq 2 0))))))))

theorem hit_def (w P L O E W q : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{0} ↦ hit (ρ w) (ρ P) (ρ L) (ρ O) (ρ E) (ρ W) (ρ q) :=
  bex O (ball (P + 1) ((pair_mem 0 (q + 2) (L + 2)).imp (ball (w + 2)
    ((pair_mem 1 0 (W + 3)).iff (trip_mem 1 2 0 (E + 3))))))

theorem reads_def (w P L O E : ℕ) :
    PureFormula fun (T : Set ZFSet.{0}) ρ ↦ reads T (ρ w) (ρ P) (ρ L) (ρ O) (ρ E) :=
  (ball P (ball (P + 1) ((pair_mem 0 1 (L + 2)).imp (ball (O + 2) (ball (w + 3)
    ((trip_mem 3 1 0 (E + 4)).imp (trip_mem 2 1 0 (E + 4)))))))).toPureFormula.and
    (PureFormula.all ((down_def (P + 1) (L + 1) (w + 1) 0).imp
      (ball (P + 1) (bex (P + 2) ((pair_mem 0 1 (L + 3)).and
        (hit_def (w + 3) (P + 3) (L + 3) (O + 3) (E + 3) 2 0))))).toPureFormula)

theorem listing_def (w O V : ℕ) :
    PureFormula fun (T : Set ZFSet.{0}) ρ ↦ listing T (ρ w) (ρ O) (ρ V) :=
  PureFormula.all (bex (O + 1) (ball (w + 2)
    ((mem 0 2).iff (pair_mem 1 0 (V + 3))))).toPureFormula

open PureFormula

theorem target_def : PureFormula fun (T : Set ZFSet.{0}) _ ↦ target T :=
  ex ((isOmega 0).toPureFormula.and (ex (ex
    ((ladderAt_def 2 1 0).and ((ex (codes_def 3 2 0).toPureFormula).and
      ((ex (small_def 3 2 0).toPureFormula).and (ex (listing_def 3 2 0))))))))

theorem ground_def : PureFormula fun (T : Set ZFSet.{0}) _ ↦ ground T :=
  ex ((isOmega 0).toPureFormula.and (ex (ex (ex (ex (ex
    ((forcingAt_def 5 4 3 2 1 0).and ((ex (codes_def 6 2 0).toPureFormula).and
      ((ex (small_def 6 2 0).toPureFormula).and (ex (reads_def 6 5 4 2 0)))))))))))

end Formulas

theorem ground_univ : ground univ := by
  obtain ⟨P, L, o, H, E, hf, hr⟩ := forcing_with_reads
  obtain ⟨J, hj⟩ := exists_codes_oc
  obtain ⟨I, hi⟩ := small_oc
  exact ⟨_, trivial, rfl, P, trivial, L, trivial, o, trivial, Oc, trivial, H, trivial, hf,
    ⟨J, trivial, hj⟩, ⟨I, trivial, hi⟩, E, trivial, hr⟩

open TransitiveModel

theorem listing_eval {M : CTM.{0}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{0}}
    {w O E : ZFSet.{0}} (hG : IsGeneric P G) (hw : w ∈ M.carrier)
    (hO : O ∈ M.carrier) (hE : E ∈ M.carrier) (he : reads M.carrier w P.P P.le O E) :
    ∃ V ∈ (M.extend P hG).carrier, listing (M.extend P hG).carrier w O V := by
  have : TransitiveModel M.carrier := M.model
  obtain ⟨V, hV, hv⟩ := exists_proj hG hE
  refine ⟨V, hV, fun S hs ↦ ?_⟩
  obtain ⟨W, hW, hdown, hws⟩ := exists_down hG hw hs
  have hd : Definable1 M.carrier fun q ↦ hit w P.P P.le O E W q :=
    definable1_of_pure (P := fun ρ ↦ hit (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 0))
      (hit_def 1 2 3 4 5 6 0)
      (cons_mem hw (cons_mem P.P_mem (cons_mem P.le_mem (cons_mem hO
        (cons_mem hE (cons_mem hW fun _ ↦ empty_mem _))))))
  obtain ⟨q, hq, ⟨a, ha, h⟩, -⟩ := hG.meets_definable_denseBelow hG.one_mem hd
    fun p hp _ ↦ he.2 W hW (fun r _ s _ h n _ ↦ hdown r s n h) p hp
  refine ⟨a, ha, fun n hn ↦ ?_⟩
  rw [hws n hn, hv]
  constructor
  · rintro ⟨r, hr, hrn⟩
    obtain ⟨s, hs, hsr, hsq⟩ := hG.directed hr hq
    exact ⟨s, hs, (h s (hG.subset hs) hsq n hn).1 (hdown r s n hsr hrn)⟩
  · rintro ⟨r, hr, hrn⟩
    obtain ⟨s, hs, hsr, hsq⟩ := hG.directed hr hq
    exact ⟨s, hs, (h s (hG.subset hs) hsq n hn).2
      (he.1 r (hG.subset hr) s (hG.subset hs) hsr a ha n hn hrn)⟩

theorem extension (M : CTM.{0}) (hM : ground M.carrier) :
    ∃ N : CTM.{0}, target N.carrier := by
  have : TransitiveModel M.carrier := M.model
  obtain ⟨w, hw, hwo, P, hP, L, hL, o, ho, O, hO, H, hH,
    ⟨⟨ho', hsub, hrefl, htrans, htop⟩, hN, hF, hC⟩,
    ⟨J, hJ, hj⟩, ⟨I, hI, hi⟩, E, hE, he⟩ := hM
  have hsub' : L ⊆ ZFSet.prod P P := fun z hz ↦ by
    obtain ⟨p, hp, q, hq, rfl⟩ := hsub z hz
    exact ZFSet.pair_mem_prod.2 ⟨hp, hq⟩
  let F : ForcingPoset M.carrier := ⟨P, L, o, hP, hL, ho, ho', hsub', hrefl, fun p q r h h' ↦
    htrans p (ZFSet.pair_mem_prod.1 (hsub' h)).1 q (ZFSet.pair_mem_prod.1 (hsub' h)).2 r
      (ZFSet.pair_mem_prod.1 (hsub' h')).2 h h', htop⟩
  obtain ⟨G, hG, -⟩ := exists_generic M F ho'
  have hs : M.carrier ⊆ (M.extend F hG).carrier := subset_genericExtension F hG.one_mem
  obtain ⟨Q, hQN, hQ⟩ := exists_proj hG hH
  have hw₀ : ∃ l, l ∈ w := ⟨∅, hwo ▸ ZFSet.omega_zero⟩
  exact ⟨M.extend F hG, w, hs hw, hwo, O, hs hO, Q, hQN,
    ⟨coh_eval hG hN hQ, lad_eval hG hN hQ, selects_eval hG hN hw hw₀ hO hH hQ hF,
      unbounded_eval hG hN hw hO hH hQ hC⟩,
    ⟨J, hs hJ, hj⟩, ⟨I, hs hI, hi⟩, listing_eval hG hw hO hE he⟩

end Reading

/-- The coded ladder principle on a linearly ordered index set with countable proper
initial segments that also indexes a listing of all subsets of ω. -/
public def ListingLadderPrinciple : Prop := Reading.target univ

theorem nonempty_consistent_listingLadder :
    Nonempty (ConsistentWithZFC ListingLadderPrinciple) := by
  obtain ⟨φ, hφ, h⟩ := exists_sentence_of_def Reading.target_def
  obtain ⟨ψ, hψ, h'⟩ := exists_sentence_of_def Reading.ground_def
  obtain ⟨M, hM⟩ := exists_ctm_equiv (univ : Set ZFSet.{0})
  have : TransitiveModel M.carrier := M.model
  obtain ⟨N, hN⟩ := Reading.extension M
    ((h' _).1 ((hM ψ hψ).2 ((h' _).2 Reading.ground_univ)))
  have : TransitiveModel N.carrier := N.model
  exact ⟨⟨φ, hφ, h _, N, (h _).2 hN⟩⟩

/-- Consistency of ladders with countable initial segments and a listing of the reals. -/
public noncomputable def listingLadderConsistentWithZFC :
    ConsistentWithZFC ListingLadderPrinciple :=
  nonempty_consistent_listingLadder.some

assert_standard_axioms listingLadderConsistentWithZFC


open Cardinal hiding univ

theorem ch_of_bounds {O I V : ZFSet.{0}} (hi : Reading.small ZFSet.omega O I)
    (hv : Reading.listing univ ZFSet.omega O V) : continuum.{0} = aleph 1 := by
  let B := Shrink.{0} O
  let e := (equivShrink.{0} O).symm
  let v (b : B) := (e b).val
  have he (b : B) : v b ∈ O := (e b).property
  have hinj : Function.Injective v := Subtype.val_injective.comp e.injective
  let f : B → Set ℕ := fun b ↦ {n | ZFSet.pair (v b) (zfNat n) ∈ V}
  have fs : Function.Surjective f := by
    intro s
    obtain ⟨a, ha, h⟩ := hv (ZFSet.range (fun n : s ↦ zfNat n.val)) trivial
    obtain ⟨b, hb⟩ := e.surjective ⟨a, ha⟩
    have heq : v b = a := congrArg Subtype.val hb
    refine ⟨b, Set.ext fun n ↦ ?_⟩
    change ZFSet.pair (v b) (zfNat n) ∈ V ↔ n ∈ s
    rw [heq, ← forall_om.mp h n, ZFSet.mem_range]
    constructor
    · rintro ⟨m, hm⟩
      exact (nat_inj.mp hm) ▸ m.property
    · exact fun hn ↦ ⟨⟨n, hn⟩, rfl⟩
  have hl : 𝔠 ≤ #B := by
    rw [← mk_set_nat]
    exact mk_le_of_surjective fs
  have hc (a : B) : {b : B | v b ∈ v a}.Countable := by
    let Y := {b : B | v b ∈ v a}
    have hz (b : Y) : ∃ n : ℕ, trip (v a) (v b.val) (zfNat n) ∈ I ∧
        ∀ c ∈ O, trip (v a) c (zfNat n) ∈ I → v b.val = c :=
      exists_om.mp (hi.2 _ (he a) _ (he b.val) b.property)
    choose d hd hd' using hz
    have hdj : Function.Injective d := by
      intro b c hh
      exact Subtype.ext (hinj (hd' b _ (he c.val) (hh.symm ▸ hd c)))
    exact le_aleph0_iff_set_countable.mp ((mk_le_of_injective hdj).trans mk_nat.le)
  have hOm : #Om = aleph 1 := by simp [Om]
  obtain ⟨g⟩ := (Cardinal.le_def _ _).mp
    (show #Om ≤ #B from hOm.le.trans (aleph_one_le_continuum.trans hl))
  have cofinal (b : B) : ∃ a : Om, v b ∈ v (g a) ∨ b = g a := by
    by_contra hn
    have hs (a : Om) : v (g a) ∈ v b := by
      rcases hi.1 _ (he (g a)) _ (he b) with h | h | h
      · exact False.elim (hn ⟨a, Or.inl h⟩)
      · exact False.elim (hn ⟨a, Or.inr (hinj h)⟩)
      · exact h
    let u (a : Om) : {x : B | v x ∈ v b} := ⟨g a, hs a⟩
    have hu : Function.Injective u := fun a c h ↦ g.injective (congrArg Subtype.val h)
    exact aleph0_lt_aleph_one.not_ge (hOm.ge.trans
      ((mk_le_of_injective hu).trans (le_aleph0_iff_set_countable.mpr (hc b))))
  let Y (a : Om) := insert (g a) {b : B | v b ∈ v (g a)}
  have : ∀ a, Countable (Y a) := fun a ↦ ((hc (g a)).insert _).to_subtype
  choose m hm using fun a ↦ Countable.exists_injective_nat (Y a)
  have : ∀ a, Nonempty (Y a) := fun a ↦ ⟨⟨g a, mem_insert _ _⟩⟩
  let d : Om × ℕ → B := fun p ↦ (Function.invFun (m p.1) p.2).val
  have hd : Function.Surjective d := by
    intro b
    obtain ⟨a, ha⟩ := cofinal b
    let y : Y a := ⟨b, ha.elim Or.inr Or.inl⟩
    exact ⟨(a, m a y), congrArg Subtype.val (Function.leftInverse_invFun (hm a) y)⟩
  refine le_antisymm (hl.trans ((mk_le_of_surjective hd).trans ?_)) aleph_one_le_continuum
  simp only [mk_prod, mk_nat, lift_id, hOm]
  exact mul_le_of_le aleph0_lt_aleph_one.le le_rfl aleph0_lt_aleph_one.le

/-- The strengthened principle gives both the original coded ladders and CH. -/
public theorem ListingLadderPrinciple.consequences (h : ListingLadderPrinciple) :
    CodedLadderPrinciple ∧ continuum.{0} = aleph 1 := by
  obtain ⟨w, -, rfl, O, -, Q, -, hq, hj, ⟨I, -, hi⟩, V, -, hv⟩ := h
  exact ⟨⟨_, trivial, rfl, O, trivial, Q, trivial, hq, hj⟩, ch_of_bounds hi hv⟩

open OpenProblems.CompactProfiles

/-- TBE-OP-5883 holds under the strengthened coded ladder principle. -/
public theorem op5883 (h : ListingLadderPrinciple) :
    CompactProfile0011000111111100010010000110 :=
  op5883_of_codedLadder_ch h.consequences.1 h.consequences.2

assert_standard_axioms op5883

/-- TBE-OP-5880 holds under the strengthened coded ladder principle. -/
public theorem op5880 (h : ListingLadderPrinciple) :
    CompactProfile0011000111111100010000000110 :=
  op5880_of_codedLadder_ch h.consequences.1 h.consequences.2

assert_standard_axioms op5880

end TopologyByExample.LadderCones
