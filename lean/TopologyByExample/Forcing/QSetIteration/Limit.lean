/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.QSetIteration.Step
import TopologyByExample.Forcing.Constructible.Axioms
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Iteration.FiniteSupport
import TopologyByExample.Forcing.Layer026
import TopologyByExample.Forcing.QSetIteration.Truth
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

/-- If no set of size at most `κ` is cofinal in `α`, then at most `κ` members of `α` chosen
definably have a common bound. -/
theorem exists_bound (hα : α ∈ M.carrier) {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier)
    (hno : ∀ K ∈ M.carrier, HasInjectionIn M.carrier K κ → K ⊆ α → ∃ γ ∈ α, K ⊆ γ)
    {I : ZFSet.{u}} (hI : I ∈ M.carrier) (hc : HasInjectionIn M.carrier I κ)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 M.carrier R)
    (h : ∀ i ∈ I, ∃ γ ∈ α, R i γ) : ∃ δ ∈ α, ∀ i ∈ I, ∃ γ ∈ δ, R i γ := by
  obtain ⟨f, hf, hfun, hfs⟩ := Singular.select_rel hI hα hR h
  have hs : ran f ⊆ α := fun y hy ↦ by
    obtain ⟨x, hx⟩ := mem_ran.mp hy
    exact (ZFSet.pair_mem_prod.mp (hfun.1 hx)).2
  have hrc : HasInjectionIn M.carrier (ran f) κ := by
    refine hasInjectionIn_trans (ran_mem hf) hI hκ
      (hasInjectionIn_of_hasSurjectionIn (ran_mem hf) hI ⟨f, hf, ⟨fun z hz ↦ ?_, hfun.2⟩,
        fun y hy ↦ ?_⟩) hc
    · obtain ⟨x, hx, y, -, rfl⟩ := ZFSet.mem_prod.mp (hfun.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hx, mem_ran.mpr ⟨x, hz⟩⟩
    · obtain ⟨x, hx⟩ := mem_ran.mp hy
      exact ⟨x, (ZFSet.pair_mem_prod.mp (hfun.1 hx)).1, hx⟩
  obtain ⟨δ, hδ, hb⟩ := hno _ (ran_mem hf) hrc hs
  refine ⟨δ, hδ, fun i hi ↦ ?_⟩
  obtain ⟨y, hy, -⟩ := hfun.2 i hi
  exact ⟨y, hb (mem_ran.mpr ⟨i, hy⟩), hfs i y hy⟩

/-- At a limit stage without a cofinal set of size at most `κ`, every subset of a ground-model set
of size at most `κ` belongs to an earlier extension. -/
theorem no_new_limit (hα : B.Index α) (h0 : α ≠ ∅) (hlim : ∀ β ∈ α, insert β β ∈ α)
    {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (hωκ : ZFSet.omega ⊆ κ)
    (hno : ∀ K ∈ M.carrier, HasInjectionIn M.carrier K κ → K ⊆ α → ∃ γ ∈ α, K ⊆ γ)
    (hG : IsGeneric (B.poset hα) G) {I C : ZFSet.{u}} (hI : I ∈ M.carrier)
    (hc : HasInjectionIn M.carrier I κ) (hC : C ∈ (M.extend _ hG).carrier) (hCI : C ⊆ I) :
    ∃ β, ∃ hβ : β ∈ α, ∃ hK : IsGeneric (B.poset (B.index_of_mem hα hβ)) (B.res G β),
      C ∈ (M.extend _ hK).carrier := by
  have hαM := B.index_mem hα
  have hαo := B.index_ordinal hα
  obtain ⟨τ, hτ, hn, rfl⟩ := hC
  obtain ⟨F, hF, -, hFτ⟩ := ccc_nice_antichain_map M (B.poset hα) hI hτ hn
  have hAM := antichainsIn_mem (M := M.carrier) (B.poset hα)
  obtain ⟨hFM, hFf⟩ := (mem_funsIn hI hAM).mp hF
  have hff := isFunction_of_isFunc hFf
  have hFi (i : ZFSet.{u}) (hi : i ∈ I) : apply F i ∈ antichainsIn M.carrier (B.poset hα) ∧
      ZFSet.pair i (apply F i) ∈ F :=
    ⟨apply_mem_codomain hFf hi, pair_apply_mem hff (dom_eq_of_isFunc hFf ▸ hi)⟩
  have hdom : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ x ∈ dom (ρ 0), x ∈ ρ 1) :=
    PureDelta0.ball_dom 0 (PureDelta0.mem 0 2)
  have h1 (i : ZFSet.{u}) (hi : i ∈ I) : ∃ γ ∈ α, ∀ p ∈ apply F i, dom p ⊆ γ := by
    obtain ⟨hAm, hA⟩ := (mem_antichainsIn _).mp (hFi i hi).1
    obtain ⟨δ, hδ, h⟩ := exists_bound hαM hκ hno hAm
      (hasInjectionIn_trans hAm omega_mem hκ (fsIter_hasCCC M B.mem B.func α hα _ hAm hA)
        (hasInjectionIn_of_subset omega_mem hωκ))
      ((hdom.toDefinable2 (M := M.carrier) [] (by simp)).of_iff fun _ _ ↦ Iff.rfl) fun p hp ↦ by
        obtain ⟨hpM, hps, -, hpf⟩ := (mem_fsDomain hαM).mp (hA.1 hp)
        exact exists_bound_finite_subset_limit hαo h0 hlim (fun x hx ↦ by
          obtain ⟨y, hy⟩ := mem_dom.mp hx
          exact (ZFSet.pair_mem_prod.mp (hps hy)).1) hpf
    refine ⟨δ, hδ, fun p hp x hx ↦ ?_⟩
    obtain ⟨γ, hγ, hx'⟩ := h p hp
    exact (hαo.mem hδ).isTransitive _ hγ (hx' hx)
  have hR : Definable2 M.carrier (fun i γ ↦ ∀ A ∈ antichainsIn M.carrier (B.poset hα),
      ZFSet.pair i A ∈ F → ∀ p ∈ A, ∀ x ∈ dom p, x ∈ γ) :=
    ((PureDelta0.ball 2 ((PureDelta0.pair_mem 1 0 4).imp (PureDelta0.ball 0
      (PureDelta0.ball_dom 0 (PureDelta0.mem 0 4))))).toDefinable2 (M := M.carrier)
        [antichainsIn M.carrier (B.poset hα), F] (by simp [hAM, hFM])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨β, hβ, h⟩ := exists_bound hαM hκ hno hI hc hR fun i hi ↦ by
    obtain ⟨γ, hγ, h⟩ := h1 i hi
    exact ⟨γ, hγ, fun A _ hiA p hp ↦ h p (hff.2 _ _ _ hiA (hFi i hi).2 ▸ hp)⟩
  have hβi := B.index_of_mem hα hβ
  have hs := B.subset_of_mem hα hβ
  have hK := res_generic hα hβi hs hG
  have hMN : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  refine ⟨β, hβ, hK, ?_⟩
  have hD : Definable1 (M.extend _ hK).carrier (fun i ↦ ∃ A ∈ antichainsIn M.carrier (B.poset hα),
      ZFSet.pair i A ∈ F ∧ ∃ p ∈ A, p ∈ genericSet (B.poset hβi) (B.res G β)) :=
    ((PureDelta0.bex 1 ((PureDelta0.pair_mem 1 0 3).and (PureDelta0.bex 0
      (PureDelta0.mem 0 5)))).toDefinable1 (M := (M.extend _ hK).carrier)
        [antichainsIn M.carrier (B.poset hα), F, genericSet (B.poset hβi) (B.res G β)] (by
          simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
          exact ⟨hMN hAM, hMN hFM, genericSet_mem_genericExtension _ hK.toIsFilter⟩)).of_iff
            fun _ _ ↦ Iff.rfl
  convert sep_mem_of_definable hD (hMN hI) using 1
  ext i
  rw [ZFSet.mem_sep]
  constructor
  · intro hiC
    have hi := hCI hiC
    obtain ⟨p, hp, hpG⟩ := (hFτ i hi G hG).mp hiC
    obtain ⟨γ, hγ, hb⟩ := h i hi
    refine ⟨hi, _, (hFi i hi).1, (hFi i hi).2, p, hp, (mem_genericSet hK.subset).mpr ⟨hpG, ?_⟩⟩
    exact (mem_fsDomain_iff_dom_subset (B.index_mem hβi) hαM hs).mpr ⟨hG.subset hpG, fun x hx ↦
      (hαo.mem hβ).isTransitive _ hγ (hb _ (hFi i hi).1 (hFi i hi).2 p hp x hx)⟩
  · rintro ⟨hi, A, hA, hiA, p, hp, hpG⟩
    obtain rfl := hff.2 _ _ _ hiA (hFi i hi).2
    exact (hFτ i hi G hG).mpr ⟨p, hp, ((mem_genericSet hK.subset).mp hpG).1⟩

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
