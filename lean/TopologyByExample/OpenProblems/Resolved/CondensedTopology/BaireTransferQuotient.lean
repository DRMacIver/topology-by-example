/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.BaireTransferSuccessor
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.BModelsFilter
public import TopologyByExample.Forcing.Boolean.Quotient.Density
public import TopologyByExample.Forcing.Boolean.Elementary.Generic
public import TopologyByExample.Forcing.Boolean.Trace
import TopologyByExample.Forcing.FormulaMeta.Tactic
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Submodels and quotients

Let `P` be completely embedded in `Q`, let `G` be a generic filter for `P`, and let `N` be an
elementary submodel of the ground model. Let `k` be a filter on `Q` in the sense of `N` which meets
the dense sets in `N` and whose trace on `P` is contained in `G`. Then `k` meets the dense subsets
of the quotient of `Q` by `G` which belong to the extension of `N` by `G`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.Hechler

open TransitiveModel Elementary UniversalBaire

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} (i : CompleteEmbedding P Q)
  {G : Set ZFSet.{u}} (hG : IsGeneric P G) {θ N k : ZFSet.{u}}

/-- The sets that describe the complete embedding. -/
structure HasEmbedding (N : ZFSet.{u}) : Prop where
  points : P.P ∈ N
  order : P.le ∈ N
  points' : Q.P ∈ N
  order' : Q.le ∈ N
  fn : i.fn ∈ N
  reductions : i.reductions ∈ N
  relations : powersetIn M.carrier (ZFSet.prod P.P Q.P) ∈ N
  name : gDot P.P P.one ∈ N

variable {i}

/-- The members of the filter belong to the quotient. -/
theorem mem_quotient_of_link (hN : ElemModel M.carrier θ N) (hp : HasEmbedding i N)
    (hgN : IsElemGeneric P N {p | p ∈ G ∧ p ∈ N}) (hk : GenericIn Q {y | y ∈ N} k)
    (hlink : ∀ r ∈ G, r ∈ N → apply i.fn r ∈ k) {x : ZFSet.{u}} (hx : x ∈ k) :
    x ∈ (i.quotient hG).P := by
  obtain ⟨hxQ, hxN⟩ := hk.sub x hx
  let D := ZFSet.sep (fun p ↦ ZFSet.pair p x ∈ i.reductions ∨ ∀ p' ∈ P.P,
    ZFSet.pair p' p ∈ P.le → ZFSet.pair p' x ∉ i.reductions) P.P
  have hD : D ∈ N := hN.sep (R := fun ρ ↦ ZFSet.pair (ρ 0) (ρ 1) ∈ ρ 2 ∨ ∀ p' ∈ ρ 3,
      ZFSet.pair p' (ρ 0) ∈ ρ 4 → ZFSet.pair p' (ρ 1) ∉ ρ 2) (by pure_delta0)
    [x, i.reductions, P.P, P.le] (by
      simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
      exact ⟨hxN, hp.reductions, hp.points, hp.order⟩) hp.points fun _ _ ↦ Iff.rfl
  obtain ⟨p, ⟨hpG, hpN⟩, hpD⟩ := hgN.meets_dense D hD fun p hpP ↦ by
    by_cases hex : ∃ p' ∈ P.P, ZFSet.pair p' p ∈ P.le ∧ ZFSet.pair p' x ∈ i.reductions
    · obtain ⟨p', hp', hle, hr⟩ := hex
      exact ⟨p', ZFSet.mem_sep.mpr ⟨hp', .inl hr⟩, hle⟩
    · exact ⟨p, ZFSet.mem_sep.mpr ⟨hpP, .inr fun p' hp' hle hr ↦ hex ⟨p', hp', hle, hr⟩⟩,
        P.le_refl p hpP⟩
  rcases (ZFSet.mem_sep.mp hpD).2 with hr | hno
  · exact (i.mem_quotientSet_iff_reduces hG).mpr ⟨p, hpG, i.mem_reductions.mp hr⟩
  obtain ⟨y, hy, h1, h2⟩ := hk.dir _ (hlink p hpG hpN) x hx
  obtain ⟨r, hr, hrp, hred⟩ := i.exists_reduction_of_compat (hG.subset hpG)
    ⟨y, (hk.sub y hy).1, h1, h2⟩
  exact (hno r hr hrp (i.mem_reductions.mpr hred)).elim

/-- **Dense sets of the quotient.** A filter that is generic over the submodel `N`, with a trace
contained in the generic filter `G`, meets the dense subsets of the quotient that belong to the
extension of `N`. -/
theorem meetsBelow_quotient (hN : ElemModel M.carrier θ N)
    (hN' : ElemModel (M.extend P hG).carrier θ (genericSubmodel P N G)) (hp : HasEmbedding i N)
    (hsub : N ⊆ genericSubmodel P N G)
    (hground : ∀ x ∈ genericSubmodel P N G, x ∈ M.carrier → x ∈ N)
    (hgN : IsElemGeneric P N {p | p ∈ G ∧ p ∈ N}) (hk : GenericIn Q {y | y ∈ N} k)
    (hlink : ∀ r ∈ P.P, r ∈ N → (apply i.fn r ∈ k ↔ r ∈ G)) :
    MeetsBelow (i.quotient hG) {x | x ∈ genericSubmodel P N G} {x | x ∈ k} := by
  have hquot (x) (hx : x ∈ k) := mem_quotient_of_link hG hN hp hgN hk
    (fun r hr hrN ↦ (hlink r (hG.subset hr) hrN).mpr hr) hx
  refine ⟨fun p q hpk hq hle ↦ ?_, fun p E hpk _ hE hd ↦ ?_⟩
  · have hle := ((i.quotient_le_iff hG).mp hle).2
    exact hk.upward p hpk q (hground q hq (trans Q.P_mem hle.mem_right)) hle
  -- a relation in the submodel describes the dense set
  obtain ⟨R, hRN, hRs, hR⟩ : ∃ R ∈ N, R ⊆ ZFSet.prod P.P Q.P ∧ ∀ e ∈ Q.P, e ∈ E ↔ ∃ r ∈ G,
      ZFSet.pair r e ∈ R := by
    have hgs : genericSet P G ∈ genericSubmodel P N G := (mem_genericSubmodel_iff P hG.one_mem).mpr
      ⟨_, hp.name, isName_gDot P.one_mem_P, val_gDot hG.toIsFilter⟩
    obtain ⟨R₀, hR₀, he⟩ := ForcingPoset.exists_readRelation hG Q.P_mem (hN'.inside hE)
    have hpr := prod_mem P.P_mem Q.P_mem
    have hR₁ := inter_mem hR₀ hpr
    obtain ⟨R, hR, hRp, hRE⟩ := hN'.find (R := fun ρ ↦ ρ 0 ∈ ρ 1 ∧ ∀ e ∈ ρ 2, e ∈ ρ 3 ↔ ∃ r ∈ ρ 4,
        ZFSet.pair r e ∈ ρ 0) (by pure_delta0)
      [powersetIn M.carrier (ZFSet.prod P.P Q.P), Q.P, E, genericSet P G] (by
        simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
        exact ⟨hsub hp.relations, hsub hp.points', hE, hgs⟩)
      (P := fun R ↦ R ∈ powersetIn M.carrier (ZFSet.prod P.P Q.P) ∧ ∀ e ∈ Q.P, e ∈ E ↔
        ∃ r ∈ genericSet P G, ZFSet.pair r e ∈ R) (fun _ _ ↦ Iff.rfl) (by
          have hm : R₀ ∩ ZFSet.prod P.P Q.P ∈ powersetIn M.carrier (ZFSet.prod P.P Q.P) :=
            (mem_powersetIn hpr).mpr ⟨hR₁, fun z hz ↦ (ZFSet.mem_inter.mp hz).2⟩
          refine ⟨_, hN'.down (hN'.member (hsub hp.relations)) hm, hm, fun e he' ↦ ?_⟩
          have h1 : e ∈ P.readRelation G Q.P R₀ ↔ e ∈ Q.P ∩ E := by rw [he]
          rw [ForcingPoset.mem_readRelation hG.subset, ZFSet.mem_inter, and_iff_right he',
            and_iff_right he'] at h1
          rw [← h1]
          refine exists_congr fun r ↦ ?_
          rw [mem_genericSet hG.subset, ZFSet.mem_inter]
          refine and_congr_right fun hr ↦ (and_iff_left ?_).symm
          exact ZFSet.pair_mem_prod.mpr ⟨hG.subset hr, he'⟩)
    obtain ⟨hRM, hRs⟩ := (mem_powersetIn hpr).mp hRp
    refine ⟨R, hground R hR hRM, hRs, fun e he ↦ (hRE e he).trans (exists_congr fun r ↦ ?_)⟩
    rw [mem_genericSet hG.subset]
  let D₁ := ZFSet.sep (fun x ↦ ∃ e ∈ Q.P, ZFSet.pair x e ∈ Q.le ∧ ∃ r ∈ P.P,
    ZFSet.pair r e ∈ R ∧ ∃ y ∈ Q.P, ZFSet.pair r y ∈ i.fn ∧ ZFSet.pair x y ∈ Q.le) Q.P
  have hD₁ : D₁ ∈ N := hN.sep (R := fun ρ ↦ ∃ e ∈ ρ 1, ZFSet.pair (ρ 0) e ∈ ρ 2 ∧ ∃ r ∈ ρ 3,
      ZFSet.pair r e ∈ ρ 4 ∧ ∃ y ∈ ρ 1, ZFSet.pair r y ∈ ρ 5 ∧ ZFSet.pair (ρ 0) y ∈ ρ 2)
    (by pure_delta0) [Q.P, Q.le, P.P, R, i.fn] (by
      simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
      exact ⟨hp.points', hp.order', hp.points, hRN, hp.fn⟩) hp.points' fun _ _ ↦ Iff.rfl
  let D := ZFSet.sep (fun x ↦ x ∈ D₁ ∨ ∀ x' ∈ Q.P, ZFSet.pair x' x ∈ Q.le → x' ∉ D₁) Q.P
  have hD : D ∈ N := hN.sep (R := fun ρ ↦ ρ 0 ∈ ρ 1 ∨ ∀ x' ∈ ρ 2, ZFSet.pair x' (ρ 0) ∈ ρ 3 →
      x' ∉ ρ 1) (by pure_delta0) [D₁, Q.P, Q.le] (by
      simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
      exact ⟨hD₁, hp.points', hp.order'⟩) hp.points' fun _ _ ↦ Iff.rfl
  obtain ⟨x, hxk, hxD⟩ := hk.meets D hD ⟨ZFSet.sep_subset, fun x hx ↦ by
    by_cases hex : ∃ x' ∈ Q.P, ZFSet.pair x' x ∈ Q.le ∧ x' ∈ D₁
    · obtain ⟨x', hx', hle, h⟩ := hex
      exact ⟨x', ZFSet.mem_sep.mpr ⟨hx', .inl h⟩, hle⟩
    · exact ⟨x, ZFSet.mem_sep.mpr ⟨hx, .inr fun x' hx' hle h ↦ hex ⟨x', hx', hle, h⟩⟩,
        Q.le_refl x hx⟩⟩
  have hxN := (hk.sub x hxk).2
  have hPf := isFunction_of_isFunc i.isFunc
  rcases (ZFSet.mem_sep.mp hxD).2 with hx₁ | hno
  · obtain ⟨e₀, he₀, h₀⟩ := (ZFSet.mem_sep.mp hx₁).2
    obtain ⟨e, heN, he, hle, r, hr, hre, y, hy, hry, hxy⟩ := hN.find (R := fun ρ ↦ ρ 0 ∈ ρ 1 ∧
          ZFSet.pair (ρ 6) (ρ 0) ∈ ρ 2 ∧ ∃ r ∈ ρ 3, ZFSet.pair r (ρ 0) ∈ ρ 4 ∧ ∃ y ∈ ρ 1,
            ZFSet.pair r y ∈ ρ 5 ∧ ZFSet.pair (ρ 6) y ∈ ρ 2) (by pure_delta0)
        [Q.P, Q.le, P.P, R, i.fn, x] (by
          simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
          exact ⟨hp.points', hp.order', hp.points, hRN, hp.fn, hxN⟩)
        (P := fun e ↦ e ∈ Q.P ∧ ZFSet.pair x e ∈ Q.le ∧ ∃ r ∈ P.P, ZFSet.pair r e ∈ R ∧
          ∃ y ∈ Q.P, ZFSet.pair r y ∈ i.fn ∧ ZFSet.pair x y ∈ Q.le) (fun _ _ ↦ Iff.rfl)
        ⟨e₀, hN.down (hN.member hp.points') he₀, he₀, h₀⟩
    obtain ⟨r, hrN, hr, hre, y, hy, hry, hxy⟩ := hN.find (R := fun ρ ↦ ρ 0 ∈ ρ 1 ∧
          ZFSet.pair (ρ 0) (ρ 2) ∈ ρ 3 ∧ ∃ y ∈ ρ 4, ZFSet.pair (ρ 0) y ∈ ρ 5 ∧
            ZFSet.pair (ρ 6) y ∈ ρ 7) (by pure_delta0) [P.P, e, R, Q.P, i.fn, x, Q.le] (by
          simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
          exact ⟨hp.points, heN, hRN, hp.points', hp.fn, hxN, hp.order'⟩)
        (P := fun r ↦ r ∈ P.P ∧ ZFSet.pair r e ∈ R ∧ ∃ y ∈ Q.P, ZFSet.pair r y ∈ i.fn ∧
          ZFSet.pair x y ∈ Q.le) (fun _ _ ↦ Iff.rfl)
        ⟨r, hN.down (hN.member hp.points) hr, hr, hre, y, hy, hry, hxy⟩
    have hyr : apply i.fn r = y := apply_eq_of_mem hPf hry
    have hyN : y ∈ N := hyr ▸ hN.lookup hp.fn hrN
    have hrG : r ∈ G := (hlink r hr hrN).mp (hyr ▸ hk.upward x hxk y hyN hxy)
    exact ⟨e, hk.upward x hxk e heN hle, hsub heN, (hR e he).mpr ⟨r, hrG, hre⟩⟩
  obtain ⟨x₂, hx₂, h1, h2⟩ := hk.dir x hxk p hpk
  obtain ⟨e, heE, hle⟩ := hd x₂ (hquot x₂ hx₂) ((i.quotient_le_iff hG).mpr ⟨hquot x₂ hx₂, h2⟩)
  obtain ⟨heq, hle⟩ := (i.quotient_le_iff hG).mp hle
  obtain ⟨heQ, hc⟩ := (i.mem_quotient hG).mp heq
  obtain ⟨r, hr, hre⟩ := (hR e heQ).mp heE
  obtain ⟨y, hy, hyr, hye⟩ := hc r hr
  exact (hno y hy (Q.le_trans (Q.le_trans hye hle) h1) (ZFSet.mem_sep.mpr ⟨hy, e, heQ, hye, r,
    hG.subset hr, hre, _, i.apply_mem_P (hG.subset hr), i.graph_pair (hG.subset hr), hyr⟩)).elim

assert_standard_axioms meetsBelow_quotient

end TopologyByExample.Forcing.Hechler
