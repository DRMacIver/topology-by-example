/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.QSetIteration.Step
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Souslin.Levels

/-!
# Escaping sequences at limit stages

At a limit with a countable cofinal set, every condition of the generic filter belongs to one of
countably many earlier stages, and a sequence which escapes at the earlier stages escapes at the
limit. At any other limit no subset of a countable ground-model set is added.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

namespace Book

variable {M : CTM.{u}} {B : Book M} {α : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- At a limit stage without a cofinal set of size at most `κ`, every subset of a ground-model set
of size at most `κ` belongs to an earlier extension. -/
theorem no_new_limit (hα : B.Index α) (h0 : α ≠ ∅) (hlim : ∀ β ∈ α, insert β β ∈ α)
    {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (hωκ : ZFSet.omega ⊆ κ)
    (hno : ∀ K ∈ M.carrier, HasInjectionIn M.carrier K κ → K ⊆ α → ∃ γ ∈ α, K ⊆ γ)
    (hG : IsGeneric (B.poset hα) G) {I C : ZFSet.{u}} (hI : I ∈ M.carrier)
    (hc : HasInjectionIn M.carrier I κ) (hC : C ∈ (M.extend _ hG).carrier) (hCI : C ⊆ I) :
    ∃ β, ∃ hβ : β ∈ α, ∃ hK : IsGeneric (B.poset (B.index_of_mem hα hβ)) (B.res G β),
      C ∈ (M.extend _ hK).carrier :=
  (fsFrame M.carrier).no_new_limit (hb := B.mem) (hbf := B.func) hα
    (fsIter_hasCCC M B.mem B.func _ hα) h0 hlim hκ hωκ hno hG hI hc hC hCI

/-- At a limit stage with a countable cofinal set, a sequence escapes when it escapes at
all earlier stages. -/
theorem escapes_limit {d : EscapeData.{u}} (hd : d.In M.carrier) (hW : d.W = aleph1In M.carrier)
    (hα : B.Index α) (h0 : α ≠ ∅) (hlim : ∀ β ∈ α, insert β β ∈ α) {K : ZFSet.{u}}
    (hK : K ∈ M.carrier) (hKc : IsCountableIn M.carrier K) (hKα : K ⊆ α)
    (hcof : ∀ γ ∈ α, ¬ K ⊆ γ) (hG : IsGeneric (B.poset hα) G)
    (hE : ∀ β, ∀ hβ : β ∈ α, ∀ hK : IsGeneric (B.poset (B.index_of_mem hα hβ)) (B.res G β),
      d.Escapes (M.extend _ hK).carrier) : d.Escapes (M.extend _ hG).carrier := by
  have hαM := B.index_mem hα
  have hαo := B.index_ordinal hα
  have hMN : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hdN := hd.mono hMN
  have hWN : d.W = aleph1In (M.extend _ hG).carrier :=
    hW.trans (ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func α hα) hG).symm
  rintro C ⟨τ, hτ, hn, rfl⟩
  obtain ⟨E, hE', hEf, hEt⟩ := exists_bad_relation hd (B.poset hα) hτ hn
  let H (g ξ y : ZFSet.{u}) := ∃ p ∈ g, ∃ a ∈ ZFSet.prod d.W d.Z, a = ZFSet.pair ξ y ∧
    ZFSet.pair p a ∈ E
  have hR : Definable2 (M.extend _ hG).carrier (fun β b ↦ ∀ ξ ∈ d.W, ∀ y ∈ d.Z,
      (∃ p ∈ genericSet (B.poset hα) G, (∀ x ∈ dom p, x ∈ β) ∧ ∃ a ∈ ZFSet.prod d.W d.Z,
        a = ZFSet.pair ξ y ∧ ZFSet.pair p a ∈ E) → b ∉ ξ) :=
    ((PureDelta0.ball 2 (PureDelta0.ball 4 ((PureDelta0.bex 6
      ((PureDelta0.ball_dom 0 (PureDelta0.mem 0 4)).and (PureDelta0.bex 8
        ((PureDelta0.isPair 3 2 0).and (PureDelta0.pair_mem 1 0 10))))).imp
          (PureDelta0.mem 3 1).not))).toDefinable2 (M := (M.extend _ hG).carrier)
      [d.W, d.Z, genericSet (B.poset hα) G, ZFSet.prod d.W d.Z, E] (by
        simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
        exact ⟨hdN.W, hdN.Z, genericSet_mem_genericExtension _ hG.toIsFilter,
          prod_mem hdN.W hdN.Z, hMN hE'⟩)).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨b, hb, hbK⟩ := exists_countable_bound (hMN hK)
    (let ⟨f, hf, h⟩ := hKc; ⟨f, hMN hf, h⟩) hR fun β hβK ↦ by
      by_contra! hub
      rw [← hWN] at hub
      have hβ := hKα hβK
      have hβi := B.index_of_mem hα hβ
      have hs := B.subset_of_mem hα hβ
      have hK := res_generic hα hβi hs hG
      have hMN' : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
      have hdN' := hd.mono hMN'
      have hQ : Definable2 (M.extend _ hK).carrier
          (H (genericSet (B.poset hβi) (B.res G β))) :=
        ((PureDelta0.bex 2 (PureDelta0.bex 4 ((PureDelta0.isPair 2 3 0).and
          (PureDelta0.pair_mem 1 0 6)))).toDefinable2 (M := (M.extend _ hK).carrier)
          [genericSet (B.poset hβi) (B.res G β), ZFSet.prod d.W d.Z, E] (by
            simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
            exact ⟨genericSet_mem_genericExtension _ hK.toIsFilter, prod_mem hdN'.W hdN'.Z,
              hMN' hE'⟩)).of_iff fun _ _ ↦ Iff.rfl
      have hbad (ξ y : ZFSet.{u}) (h : ZFSet.pair ξ y ∈ ZFSet.pairSep
          (H (genericSet (B.poset hβi) (B.res G β))) d.W d.Z) : d.Bad (val G τ) ξ y := by
        obtain ⟨a, -, b, -, he, p, hp, c, -, rfl, hpE⟩ := ZFSet.mem_pairSep.mp h
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact ((hEf p _ _).mp hpE).2 G hG ((mem_genericSet hK.subset).mp hp).1
      obtain ⟨η, y, hηy, s, hs', hdense⟩ := (hE β hβ hK).exists_dense hdN'
        (pairSep_mem hQ hdN'.W hdN'.Z) (fun z hz ↦ by
          obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
          exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩) fun b hb ↦ by
            obtain ⟨ξ, hξ, y, hy, ⟨p, hp, hpd, h⟩, hbξ⟩ := hub b hb
            refine ⟨ξ, y, ZFSet.mem_pairSep.mpr ⟨ξ, hξ, y, hy, rfl, p,
              (mem_genericSet hK.subset).mpr ⟨(mem_genericSet hG.subset).mp hp, ?_⟩, h⟩, hbξ⟩
            exact (mem_fsDomain_iff_dom_subset (B.index_mem hβi) hαM hs).mpr
              ⟨(ZFSet.mem_sep.mp hp).1, hpd⟩
      obtain ⟨t, ht, hst, O, hO, hOy, htO⟩ := (hbad η y hηy).2.2.1 s hs'
      obtain ⟨ξ, x, y', hξy, hξx, htx, hOy'⟩ := hdense O hO hOy t ht hst
      obtain ⟨-, -, -, x', -, hx', hmiss⟩ := hbad ξ y' hξy
      obtain rfl := (isFunction_of_isFunc hd.func).2 _ _ _ hξx hx'
      exact hmiss t ht O hO htO htx hOy'
  rw [← hWN] at hb
  refine ⟨b, hb, fun ξ y hbad hbξ ↦ ?_⟩
  obtain ⟨p, hp, hpE⟩ := hEt G hG ξ y hbad
  obtain ⟨-, hps, -, hpf⟩ := (mem_fsDomain hαM).mp (hG.subset hp)
  obtain ⟨γ, hγ, hpγ⟩ := exists_bound_finite_subset_limit hαo h0 hlim (fun x hx ↦ by
    obtain ⟨y, hy⟩ := mem_dom.mp hx
    exact (ZFSet.pair_mem_prod.mp (hps hy)).1) hpf
  obtain ⟨β, hβK, hβγ⟩ : ∃ β ∈ K, β ∉ γ := by
    by_contra! h
    exact hcof γ hγ h
  have hγβ : γ ⊆ β := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (hαo.mem hγ) (hαo.mem (hKα hβK)) with h | rfl | h
    exacts [(hαo.mem (hKα hβK)).isTransitive _ h, fun _ h ↦ h, (hβγ h).elim]
  obtain ⟨c, hc, hcb⟩ := hbK β hβK
  exact hcb ξ hbad.1 y hbad.2.1 ⟨p, (mem_genericSet hG.subset).mpr hp, fun x hx ↦ hγβ (hpγ hx), _,
    ZFSet.pair_mem_prod.mpr ⟨hbad.1, hbad.2.1⟩, rfl, hpE⟩
    (((hW ▸ isOrdinal_aleph1In).mem hbad.1).isTransitive _ hbξ hc)

end Book

end TopologyByExample.Forcing
