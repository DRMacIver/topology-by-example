/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoveredNodes.TwoSteps
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.CoveredNodes.Decision
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Limits of generic filters containing a centred family

Fix a countable transitive model `M` and a forcing order in it. In any larger model
containing a centred set of conditions, decide for each ground set of conditions
whether the filter meets it. A generic filter over `M` can realise any finitely many
decisions while containing any finitely many of the given conditions. In particular,
relations with names in `M` can be read simultaneously on finite parts of their domains.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel

variable {M N : CTM.{u}} {P : ForcingPoset M.carrier} {q J U : ZFSet.{u}}

/-- Every finite part of the answers in `U` agrees with a generic containing any
prescribed finite part of the family of conditions `q` indexed by `J`. -/
@[expose] def GenericLimit (M : CTM.{u}) (P : ForcingPoset M.carrier) (q J U : ZFSet.{u}) : Prop :=
  ∀ F : Finset ZFSet.{u}, (∀ i ∈ F, i ∈ J) →
    ∀ E : Finset ZFSet.{u}, (∀ D ∈ E, D ∈ powersetIn M.carrier P.P) →
    ∃ G, IsGeneric P G ∧ (∀ i ∈ F, apply q i ∈ G) ∧
      ∀ D ∈ E, D ∈ U ↔ ∃ p ∈ G, p ∈ D

/-- The finite intersection property suffices for simultaneous decisions. -/
theorem exists_genericLimit (hm : M.carrier ⊆ N.carrier) (hq : q ∈ M.carrier)
    (hqf : ZFSet.IsFunc (aleph1In M.carrier) P.P q)
    (hJ : J ∈ N.carrier) (hJs : J ⊆ aleph1In M.carrier)
    (hc : ∀ F : Finset ZFSet.{u}, (∀ i ∈ F, i ∈ J) → ∃ p ∈ P.P, ∀ i ∈ F, P.Le p (apply q i)) :
    ∃ U ∈ N.carrier, GenericLimit M P q J U := by
  classical
  have hP := hm P.P_mem
  have hle := hm P.le_mem
  have hqN := hm hq
  have hZ := hm (powersetIn_mem P.P_mem)
  let Z := powersetIn M.carrier P.P
  let C := ZFSet.sep (fun c ↦ ∃ k ∈ J, ZFSet.pair k c ∈ q) P.P
  let A := ZFSet.pairSep (fun p D ↦ ∃ r ∈ D, ZFSet.pair p r ∈ P.le) P.P Z
  let B := ZFSet.pairSep (fun p D ↦ ∀ r ∈ D, ∀ s ∈ P.P, ZFSet.pair s p ∈ P.le →
    ZFSet.pair s r ∉ P.le) P.P Z
  have hC : C ∈ N.carrier := sep_mem_of_definable (by zfdef) hP
  have hA : A ∈ N.carrier := pairSep_mem (by zfdef) hP hZ
  have hB : B ∈ N.carrier := pairSep_mem (by zfdef) hP hZ
  obtain ⟨U, hU, -, hu⟩ := exists_decision hP hle hZ hA hB hC
    (fun _ _ _ h k ↦ P.le_trans h k) (fun p q D hpq h ↦ by
      obtain ⟨-, hd, r, hr, h⟩ := pair_mem_pairSep.mp h
      exact pair_mem_pairSep.mpr ⟨ForcingPoset.Le.mem_left (poset := P) hpq, hd, _, hr,
        P.le_trans hpq h⟩) (fun p q D hpq h ↦ by
      obtain ⟨-, hd, h⟩ := pair_mem_pairSep.mp h
      exact pair_mem_pairSep.mpr ⟨ForcingPoset.Le.mem_left (poset := P) hpq, hd,
        fun r hr s hs hsq ↦ h r hr s hs (P.le_trans hsq hpq)⟩) (fun p hp D hd ↦ by
      by_cases h : ∃ r ∈ D, P.Compat p r
      · obtain ⟨r, hr, s, hs, hsp, hsr⟩ := h
        exact ⟨s, hs, hsp, .inl (pair_mem_pairSep.mpr ⟨hs, hd, _, hr, hsr⟩)⟩
      · exact ⟨p, hp, P.le_refl _ hp, .inr (pair_mem_pairSep.mpr
          ⟨hp, hd, fun r hr s hs hsp hsr ↦ h ⟨r, hr, s, hs, hsp, hsr⟩⟩)⟩) fun F hF ↦ by
        choose! k hk he using fun c hc ↦ (ZFSet.mem_sep.mp (hF c hc)).2
        obtain ⟨p, hp, h⟩ := hc (F.image k) fun i hi ↦ by
          obtain ⟨c, hc, rfl⟩ := Finset.mem_image.mp hi
          exact hk c hc
        refine ⟨p, hp, fun c hc ↦ ?_⟩
        have h' := h _ (Finset.mem_image_of_mem k hc)
        rwa [apply_eq_of_mem (isFunction_of_isFunc hqf) (he c hc)] at h'
  refine ⟨_, hU, fun F hF E hE ↦ ?_⟩
  obtain ⟨p, hp, h, hd⟩ := hu (F.image (apply q)) (fun c hc ↦ by
    obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp hc
    have hiO := hJs (hF i hi)
    exact ZFSet.mem_sep.mpr ⟨apply_mem_codomain hqf hiO, _, hF i hi,
      pair_apply_mem (isFunction_of_isFunc hqf) ((dom_eq_of_isFunc hqf).symm ▸ hiO)⟩) E hE
  obtain ⟨G, hG, hpG⟩ := exists_generic M P hp
  refine ⟨G, hG, fun i hi ↦ hG.upward hpG (apply_mem_codomain hqf (hJs (hF i hi)))
    (h _ (Finset.mem_image_of_mem _ hi)), fun D hD ↦ ⟨fun h ↦ ?_, ?_⟩⟩
  · obtain ⟨-, -, r, hr, hpr⟩ := pair_mem_pairSep.mp ((hd D hD).1 h)
    exact ⟨r, hG.upward hpG (ForcingPoset.Le.mem_right (poset := P) hpr) hpr, hr⟩
  · rintro ⟨r, hrG, hr⟩
    by_contra hn
    obtain ⟨s, hs, hsp, hsr⟩ := hG.directed hpG hrG
    exact (pair_mem_pairSep.mp ((hd D hD).2 hn)).2.2 r hr s (hG.subset hs) hsp hsr

assert_standard_axioms exists_genericLimit

/-- The relation read from a set of pairs `(p, (x,y))` and a generic filter. -/
@[expose] def Reads (A : ZFSet.{u}) (G : Set ZFSet.{u}) (x y : ZFSet.{u}) : Prop :=
  ∃ p ∈ G, ZFSet.pair p (ZFSet.pair x y) ∈ A

/-- Two simultaneous limits of names for relations on the first uncountable ordinal. -/
@[expose] def RelationLimits (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (q J A B R H : ZFSet.{u}) : Prop :=
  ∀ F : Finset ZFSet.{u}, (∀ i ∈ F, i ∈ J) →
    ∀ E : Finset ZFSet.{u}, (∀ x ∈ E, x ∈ aleph1In M.carrier) →
    ∃ G, IsGeneric P G ∧ (∀ i ∈ F, apply q i ∈ G) ∧ ∀ x ∈ E, ∀ y ∈ E,
      (ZFSet.pair x y ∈ R ↔ Reads A G x y) ∧ (ZFSet.pair x y ∈ H ↔ Reads B G x y)

/-- Read two named relations simultaneously. -/
theorem GenericLimit.relations (h : GenericLimit M P q J U) (hm : M.carrier ⊆ N.carrier)
    (hU : U ∈ N.carrier) {A B : ZFSet.{u}} (hA : A ∈ M.carrier) (hB : B ∈ M.carrier) :
    ∃ R ∈ N.carrier, ∃ H ∈ N.carrier, R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∧
      RelationLimits M P q J A B R H := by
  classical
  let O := aleph1In M.carrier
  let D (C : ZFSet.{u}) (z : ZFSet.{u} × ZFSet.{u}) :=
    ZFSet.sep (fun p ↦ ZFSet.pair p (ZFSet.pair z.1 z.2) ∈ C) P.P
  have hO := aleph1In_mem (M := M.carrier)
  have hP := P.P_mem
  have hD {C x y} (hc : C ∈ M.carrier) (hx : x ∈ O) (hy : y ∈ O) :
      D C (x,y) ∈ powersetIn M.carrier P.P := by
    have := trans hO hx
    have := trans hO hy
    exact (mem_powersetIn hP).mpr ⟨sep_mem_of_definable (by zfdef) hP, ZFSet.sep_subset⟩
  let t (C : ZFSet.{u}) := ZFSet.pairSep (fun x y ↦ ∃ d ∈ U, d ⊆ P.P ∧
    ∀ p ∈ P.P, p ∈ d ↔ ZFSet.pair p (ZFSet.pair x y) ∈ C) O O
  have ht {C} (hc : C ∈ M.carrier) : t C ∈ N.carrier := by
    have := hm hc
    have := hm hP
    exact pairSep_mem (by zfdef) (hm hO) (hm hO)
  refine ⟨_, ht hA, _, ht hB, fun z hz ↦ ?_, fun F hF E hE ↦ ?_⟩
  · obtain ⟨x, hx, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩
  have he {C} (hc : C ∈ M.carrier) : ∀ d ∈ (E ×ˢ E).image (D C),
      d ∈ powersetIn M.carrier P.P := by
    intro d hd
    obtain ⟨⟨x,y⟩, he, rfl⟩ := Finset.mem_image.mp hd
    exact hD hc (hE x (Finset.mem_product.mp he).1) (hE y (Finset.mem_product.mp he).2)
  obtain ⟨G, hG, hg, hd⟩ := h F hF ((E ×ˢ E).image (D A) ∪ (E ×ˢ E).image (D B)) fun d hd ↦
    (Finset.mem_union.mp hd).elim (he hA d) (he hB d)
  refine ⟨G, hG, hg, fun x hx y hy ↦ ?_⟩
  have hv {C} (h : C = A ∨ C = B) : ZFSet.pair x y ∈ t C ↔ Reads C G x y := by
    have hmem := Finset.mem_image_of_mem (D C)
      (show (x,y) ∈ E ×ˢ E from Finset.mem_product.mpr ⟨hx, hy⟩)
    have ha := hd (D C (x,y)) (by
      rcases h with rfl | rfl
      exacts [Finset.mem_union_left _ hmem, Finset.mem_union_right _ hmem])
    constructor
    · intro h
      obtain ⟨-, -, d, hu, hs, hd⟩ := pair_mem_pairSep.mp h
      have he : d = D C (x,y) := ZFSet.ext fun p ↦ ⟨fun h ↦
        ZFSet.mem_sep.mpr ⟨hs h, (hd p (hs h)).mp h⟩,
        fun h ↦ (hd p (ZFSet.mem_sep.mp h).1).mpr (ZFSet.mem_sep.mp h).2⟩
      obtain ⟨p, hp, hh⟩ := ha.mp (he ▸ hu)
      exact ⟨p, hp, (ZFSet.mem_sep.mp hh).2⟩
    · rintro ⟨p, hp, hh⟩
      exact pair_mem_pairSep.mpr ⟨hE _ hx, hE _ hy, _, ha.mpr
        ⟨p, hp, ZFSet.mem_sep.mpr ⟨hG.subset hp, hh⟩⟩, ZFSet.sep_subset,
        fun r hr ↦ ZFSet.mem_sep.trans (and_iff_right hr)⟩
  exact ⟨hv (.inl rfl), hv (.inr rfl)⟩

assert_standard_axioms GenericLimit.relations

end TopologyByExample.Forcing.PnRows
