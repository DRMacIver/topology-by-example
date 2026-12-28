/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.FiniteSupport.ChainCondition
import TopologyByExample.Forcing.Boolean.Minimality
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Names.Basic

/-!
# The generic filters of the iterands of a finite support iteration

* `FSFrame.res`: the part of a generic filter in an earlier stage.
* `FSFrame.extend_subset`: later extensions contain the earlier ones.
* `FSFrame.no_new_limit`: at a limit stage of large cofinality no subset of a small set is added.
* `FSFrame.coord`, `FSFrame.stage_generic`: the last coordinates form a generic filter of the
  iterand.
* `FSFrame.stage_filter`: the filter of an iterand as a set of the final extension.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- If no set of size at most `κ` is cofinal in `α`, then at most `κ` members of `α` chosen
definably have a common bound. -/
theorem exists_bound_of_definable {M : Set ZFSet.{u}} [TransitiveModel M] {α : ZFSet.{u}}
    (hα : α ∈ M) {κ : ZFSet.{u}} (hκ : κ ∈ M)
    (hno : ∀ K ∈ M, HasInjectionIn M K κ → K ⊆ α → ∃ γ ∈ α, K ⊆ γ)
    {I : ZFSet.{u}} (hI : I ∈ M) (hc : HasInjectionIn M I κ)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 M R)
    (h : ∀ i ∈ I, ∃ γ ∈ α, R i γ) : ∃ δ ∈ α, ∀ i ∈ I, ∃ γ ∈ δ, R i γ := by
  obtain ⟨f, hf, hfun, hfs⟩ := exists_selector_of_definable hI hα hR h
  have hs : ran f ⊆ α := fun y hy ↦ by
    obtain ⟨x, hx⟩ := mem_ran.mp hy
    exact (ZFSet.pair_mem_prod.mp (hfun.1 hx)).2
  have hrc : HasInjectionIn M (ran f) κ := by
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
  exact ⟨y, hb (mem_ran.mpr ⟨i, hy⟩), apply_eq_of_mem (isFunction_of_isFunc hfun) hy ▸ hfs i hi⟩

/-- If each condition below `p` is compatible with a member of `A`, then a generic filter with the
member `p` has a member stronger than a member of `A`. -/
theorem IsGeneric.exists_le_of_predense {M : Set ZFSet.{u}} [TransitiveModel M]
    {P : ForcingPoset M} {G : Set ZFSet.{u}} (hG : IsGeneric P G) {p : ZFSet.{u}} (hp : p ∈ G)
    {A : ZFSet.{u}} (hA : A ∈ M) (h : ∀ q ∈ P.P, P.Le q p → ∃ a ∈ A, P.Compat q a) :
    ∃ q ∈ G, ∃ a ∈ A, P.Le q a := by
  obtain ⟨q, hq, h, -⟩ := hG.meets_definable_denseBelow hp (Q := fun q ↦ ∃ a ∈ A, P.Le q a)
    ((DefinablePred.bex_const trans hA (P.delta0_le 1 0).toDefinable).of_iff fun _ _ ↦ Iff.rfl)
    fun q hq hqp ↦ by
      obtain ⟨a, ha, r, hr, hrq, hra⟩ := h q hq hqp
      exact ⟨r, hr, hrq, a, ha, hra⟩
  exact ⟨q, hq, h⟩

/-- If a member `E` of the model is disjoint from a generic filter with the member `p`, then some
member of the filter below `p` has no extension in `E`. -/
theorem exists_cond_avoiding_of_generic {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {p E : ZFSet.{u}} (hpG : p ∈ G) (hEM : E ∈ M) (hDisj : ∀ r ∈ E, r ∉ G) :
    ∃ r ∈ G, poset.Le r p ∧ ∀ r' ∈ poset.P, poset.Le r' r → r' ∉ E := by
  obtain ⟨r, hr, hrE, hrp⟩ := hG.meets_definable_denseBelow hpG
    (Q := fun r ↦ r ∈ E ∨ ∀ r' ∈ poset.P, poset.Le r' r → r' ∉ E)
    (((DefinablePred.mem_const hEM 0).or (DefinablePred.ball_const trans poset.P_mem
      ((poset.delta0_le 0 1).toDefinable.imp (DefinablePred.mem_const hEM 0).not))).of_iff
        fun _ _ ↦ Iff.rfl) fun q hq _ ↦ by
      by_cases h : ∃ r ∈ poset.P, poset.Le r q ∧ r ∈ E
      · obtain ⟨r, hr, hrq, hrE⟩ := h
        exact ⟨r, hr, hrq, .inl hrE⟩
      · exact ⟨q, hq, poset.le_refl q hq, .inr fun r hr hrq hrE ↦ h ⟨r, hr, hrq, hrE⟩⟩
  exact ⟨r, hr, hrp, hrE.resolve_left fun h ↦ hDisj r h hr⟩

namespace FSFrame

section

variable {M : Set ZFSet.{u}} [TransitiveModel M] (I : FSFrame M) {α β γ : ZFSet.{u}}

/-- The part of a filter below a stage. -/
def res (G : Set ZFSet.{u}) (β : ZFSet.{u}) : Set ZFSet.{u} := {p | p ∈ G ∧ p ∈ I.conds β}

variable {book : ZFSet.{u}} (hb : book ∈ M) (hbf : ZFSet.IsFunc I.L I.names book)
  {hα : α ∈ insert I.L I.L}

/-- A condition is stronger than each of its restrictions. -/
theorem le_restrict (hs : β ⊆ α) (hβ : β ∈ insert I.L I.L) {p : ZFSet.{u}}
    (hp : p ∈ I.conds α) : (I.poset book hb hbf α hα).Le p (restrict p β) := by
  have hr := I.restrict_mem_conds (I.stage_mem hα) (I.stage_mem hβ) hs hp
  have h := (I.iter_compat_of_le_restrict hα hβ hs hp hr
    ((I.poset book hb hbf β hβ).le_refl _ hr)).2.2.1
  have he : restrict p β ∪ (p \ restrict p β) = p := by
    ext z
    by_cases hz : z ∈ restrict p β
    · simp [hz, (mem_restrict.mp hz).1]
    · simp [hz]
  rwa [he] at h

/-- Restrictions of members of a generic filter belong to its part below the stage. -/
theorem restrict_mem_res {G : Set ZFSet.{u}} (hG : IsGeneric (I.poset book hb hbf α hα) G)
    (hs : β ⊆ α) (hβ : β ∈ insert I.L I.L) {p : ZFSet.{u}} (hp : p ∈ G) :
    restrict p β ∈ I.res G β := by
  have hpα := hG.subset hp
  have hr := I.restrict_mem_conds (I.stage_mem hα) (I.stage_mem hβ) hs hpα
  exact ⟨hG.upward hp (I.conds_mono (I.stage_mem hβ) (I.stage_mem hα) hs hr)
    (I.le_restrict hb hbf hs hβ hpα), hr⟩

/-- Two conditions are compatible when their restrictions have a common extension and their
domains are disjoint above. -/
theorem compat_of_restrict (hs : β ⊆ α) (hβ : β ∈ insert I.L I.L)
    {p q r : ZFSet.{u}} (hp : p ∈ I.conds α) (hq : q ∈ I.conds α)
    (hd : dom p ∩ dom q ⊆ β) (hr : r ∈ I.conds β)
    (h1 : (I.poset book hb hbf β hβ).Le r (restrict p β))
    (h2 : (I.poset book hb hbf β hβ).Le r (restrict q β)) :
    (I.poset book hb hbf α hα).Compat p q := by
  by_cases he : β = α
  · subst he
    rw [I.restrict_eq_self (I.stage_mem hβ) hp] at h1
    rw [I.restrict_eq_self (I.stage_mem hβ) hq] at h2
    exact ⟨r, hr, h1, h2⟩
  · have hβα : β ∈ α := by
      rcases (I.ordinal hβ).mem_trichotomous (I.ordinal hα) with h | h | h
      · exact h
      · exact (he h).elim
      · exact (ZFSet.mem_irrefl _ (hs h)).elim
    exact I.compat_limit hb hbf hα hβα hp hq hd hr hβ h1 h2

/-- The domain of a condition is a subset of its stage. -/
theorem mem_dom_or_lt {p γ : ZFSet.{u}} (hα : α ∈ insert I.L I.L)
    (hp : p ∈ I.conds α) (h : γ ∈ dom p) : γ ∈ α := by
  obtain ⟨ξ, h⟩ := mem_dom.mp h
  exact (ZFSet.pair_mem_prod.mp (((I.mem_conds (I.stage_mem hα)).mp hp).2.1 h)).1

/-- If `β ⊆ α` and `K' ∩ P_β = K`, then `M[K] ⊆ M[K']`. -/
theorem extend_subset {book α β : ZFSet.{u}} (hBookM : book ∈ M)
    (hBookFunc : ZFSet.IsFunc I.L (I.names) book)
    (hα : α ∈ insert I.L I.L) (hβ : β ∈ insert I.L I.L)
    (hβSubα : β ⊆ α) {K K' : Set ZFSet.{u}}
    (_hK : IsGeneric (I.poset book hBookM hBookFunc β hβ) K)
    (_hK' : IsGeneric (I.poset book hBookM hBookFunc α hα) K')
    (hInter : { p | p ∈ K' ∧ p ∈ I.conds β } = K) :
    genericExtension M (I.poset book hBookM hBookFunc β hβ).P K ⊆
      genericExtension M (I.poset book hBookM hBookFunc α hα).P K' :=
  fun _ ⟨τ, hτ, hn, h⟩ ↦ ⟨τ, hτ, isName_of_subset (I.conds_mono (I.stage_mem hβ) (I.stage_mem hα)
    hβSubα) hn, by rw [val_eq_of_inter_eq hInter hn, h]⟩

end

section CTM

variable {M : CTM.{u}} (I : FSFrame M.carrier) {book α β : ZFSet.{u}} {hb : book ∈ M.carrier}
  {hbf : ZFSet.IsFunc I.L I.names book}

/-- At a limit stage without a cofinal set of size at most `κ`, every subset of a ground-model set
of size at most `κ` belongs to an earlier extension. -/
theorem no_new_limit {G : Set ZFSet.{u}} (hα : α ∈ insert I.L I.L)
    (hccc : HasCCC M.carrier (I.poset book hb hbf α hα)) (h0 : α ≠ ∅)
    (hlim : ∀ β ∈ α, insert β β ∈ α)
    {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (hωκ : ZFSet.omega ⊆ κ)
    (hno : ∀ K ∈ M.carrier, HasInjectionIn M.carrier K κ → K ⊆ α → ∃ γ ∈ α, K ⊆ γ)
    (hG : IsGeneric (I.poset book hb hbf α hα) G) {X C : ZFSet.{u}} (hI : X ∈ M.carrier)
    (hc : HasInjectionIn M.carrier X κ) (hC : C ∈ (M.extend _ hG).carrier) (hCI : C ⊆ X) :
    ∃ β, ∃ hβ : β ∈ α, ∃ hK : IsGeneric (I.poset book hb hbf β (I.stage_of_mem hα hβ)) (I.res G β),
      C ∈ (M.extend _ hK).carrier := by
  let P := I.poset book hb hbf α hα
  have hαM := I.stage_mem hα
  have hαo := I.ordinal hα
  obtain ⟨τ, hτ, hn, rfl⟩ := hC
  obtain ⟨F, hF, -, hFτ⟩ := ccc_nice_antichain_map M (P) hI hτ hn
  have hAM := antichainsIn_mem (M := M.carrier) (P)
  obtain ⟨hFM, hFf⟩ := (mem_funsIn hI hAM).mp hF
  have hff := isFunction_of_isFunc hFf
  have hFi (i : ZFSet.{u}) (hi : i ∈ X) : apply F i ∈ antichainsIn M.carrier (P) ∧
      ZFSet.pair i (apply F i) ∈ F :=
    ⟨apply_mem_codomain hFf hi, pair_apply_mem hff (dom_eq_of_isFunc hFf ▸ hi)⟩
  have hdom : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ x ∈ dom (ρ 0), x ∈ ρ 1) :=
    PureDelta0.ball_dom 0 (PureDelta0.mem 0 2)
  have h1 (i : ZFSet.{u}) (hi : i ∈ X) : ∃ γ ∈ α, ∀ p ∈ apply F i, dom p ⊆ γ := by
    obtain ⟨hAm, hA⟩ := (mem_antichainsIn _).mp (hFi i hi).1
    obtain ⟨δ, hδ, h⟩ := exists_bound_of_definable hαM hκ hno hAm
      (hasInjectionIn_trans hAm omega_mem hκ (hccc _ hAm hA)
        (hasInjectionIn_of_subset omega_mem hωκ))
      ((hdom.toDefinable2 (M := M.carrier) [] (by simp)).of_iff fun _ _ ↦ Iff.rfl) fun p hp ↦ by
        obtain ⟨hpM, hps, -, hpf⟩ := (I.mem_conds hαM).mp (hA.1 hp)
        exact exists_bound_finite_subset_limit hαo h0 hlim (fun x hx ↦ by
          obtain ⟨y, hy⟩ := mem_dom.mp hx
          exact (ZFSet.pair_mem_prod.mp (hps hy)).1) hpf
    refine ⟨δ, hδ, fun p hp x hx ↦ ?_⟩
    obtain ⟨γ, hγ, hx'⟩ := h p hp
    exact (hαo.mem hδ).isTransitive _ hγ (hx' hx)
  have hR : Definable2 M.carrier (fun i γ ↦ ∀ A ∈ antichainsIn M.carrier (P),
      ZFSet.pair i A ∈ F → ∀ p ∈ A, ∀ x ∈ dom p, x ∈ γ) :=
    ((PureDelta0.ball 2 ((PureDelta0.pair_mem 1 0 4).imp (PureDelta0.ball 0
      (PureDelta0.ball_dom 0 (PureDelta0.mem 0 4))))).toDefinable2 (M := M.carrier)
        [antichainsIn M.carrier (P), F] (by simp [hAM, hFM])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨β, hβ, h⟩ := exists_bound_of_definable hαM hκ hno hI hc hR fun i hi ↦ by
    obtain ⟨γ, hγ, h⟩ := h1 i hi
    exact ⟨γ, hγ, fun A _ hiA p hp ↦ h p (hff.2 _ _ _ hiA (hFi i hi).2 ▸ hp)⟩
  have hβi := I.stage_of_mem hα hβ
  let Q := I.poset book hb hbf β hβi
  have hs := hαo.isTransitive _ hβ
  have hK := I.iter_generic_restrict hb hbf hα hβi hs hG
  have hMN : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  refine ⟨β, hβ, hK, ?_⟩
  have hD : Definable1 (M.extend _ hK).carrier (fun i ↦ ∃ A ∈ antichainsIn M.carrier (P),
      ZFSet.pair i A ∈ F ∧ ∃ p ∈ A, p ∈ genericSet (Q) (I.res G β)) :=
    ((PureDelta0.bex 1 ((PureDelta0.pair_mem 1 0 3).and (PureDelta0.bex 0
      (PureDelta0.mem 0 5)))).toDefinable1 (M := (M.extend _ hK).carrier)
        [antichainsIn M.carrier (P), F, genericSet (Q) (I.res G β)] (by
          simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
          exact ⟨hMN hAM, hMN hFM, genericSet_mem_genericExtension _ hK.toIsFilter⟩)).of_iff
            fun _ _ ↦ Iff.rfl
  refine Eq.mpr (congrArg (· ∈ _) (?_ : val G τ = _)) (sep_mem_of_definable hD (hMN hI))
  ext i
  rw [ZFSet.mem_sep]
  constructor
  · intro hiC
    have hi := hCI hiC
    obtain ⟨p, hp, hpG⟩ := (hFτ i hi G hG).mp hiC
    obtain ⟨γ, hγ, hb⟩ := h i hi
    refine ⟨hi, _, (hFi i hi).1, (hFi i hi).2, p, hp, (mem_genericSet hK.subset).mpr ⟨hpG, ?_⟩⟩
    exact (I.mem_conds_iff (I.stage_mem hβi) hαM hs).mpr ⟨hG.subset hpG, fun x hx ↦
      (hαo.mem hβ).isTransitive _ hγ (hb _ (hFi i hi).1 (hFi i hi).2 p hp x hx)⟩
  · rintro ⟨hi, A, hA, hiA, p, hp, hpG⟩
    obtain rfl := hff.2 _ _ _ hiA (hFi i hi).2
    exact (hFτ i hi G hG).mpr ⟨p, hp, ((mem_genericSet hK.subset).mp hpG).1⟩

variable {hβ : β ∈ I.L} {hα : insert β β ∈ insert I.L I.L}

/-- The relation at the last coordinate is decided by the filter below. -/
theorem mem_rel_iff {K : Set ZFSet.{u}}
    (hK : IsGeneric (I.poset book hb hbf β (ZFSet.mem_insert_of_mem _ hβ)) K)
    {ξ η : ZFSet.{u}} (hξ : ξ ∈ I.W) (hη : η ∈ I.W) :
    ZFSet.pair ξ η ∈ I.eval (apply book β)
      (genericSet (I.poset book hb hbf β (ZFSet.mem_insert_of_mem _ hβ)) K) ↔
    ∃ r ∈ K, FSNameMem (I.conds β) (I.le book β) (apply book β) r ξ η := by
  constructor
  · intro h
    obtain ⟨-, -, t, ht, htK⟩ := I.mem_eval.mp h
    have htK := (mem_genericSet hK.subset).mp htK
    exact ⟨t, htK, fun q hq hqt ↦ ⟨q, hq, (I.poset book hb hbf β
      (ZFSet.mem_insert_of_mem _ hβ)).le_refl q hq, t, ht, hK.subset htK, hqt⟩⟩
  · rintro ⟨r, hr, h⟩
    exact (I.nameMem_iff_forall_generic hb hbf (ZFSet.mem_insert_of_mem _ hβ)
      (apply_mem_codomain hbf hβ) (hK.subset hr) hξ hη).mp h K hK hr

/-- The last value of a condition is a countable I.ordinal. -/
theorem apply_mem_aleph1 (hα : insert β β ∈ insert I.L I.L)
    {p : ZFSet.{u}} (hp : p ∈ I.conds (insert β β))
    (h : β ∈ dom p) : apply p β ∈ I.W := by
  have hp := (I.mem_conds (I.stage_mem hα)).mp hp
  exact (ZFSet.pair_mem_prod.mp (hp.2.1 (pair_apply_mem hp.2.2.1 h))).2

/-- Two conditions whose restrictions are in the filter have a common extension with a
prescribed last value below both last values. -/
theorem exists_ext {K : Set ZFSet.{u}}
    (hK : IsGeneric (I.poset book hb hbf β (ZFSet.mem_insert_of_mem _ hβ)) K)
    {p q ζ : ZFSet.{u}} (hp : p ∈ I.conds (insert β β))
    (hq : q ∈ I.conds (insert β β)) (hpK : restrict p β ∈ K) (hqK : restrict q β ∈ K)
    (hζ : ζ ∈ I.W)
    (h1 : β ∈ dom p → ZFSet.pair ζ (apply p β) ∈ I.eval (apply book β)
      (genericSet (I.poset book hb hbf β (ZFSet.mem_insert_of_mem _ hβ)) K))
    (h2 : β ∈ dom q → ZFSet.pair ζ (apply q β) ∈ I.eval (apply book β)
      (genericSet (I.poset book hb hbf β (ZFSet.mem_insert_of_mem _ hβ)) K)) :
    ∃ w ∈ I.conds (insert β β), restrict w β ∈ K ∧ ZFSet.pair β ζ ∈ w ∧
      (I.poset book hb hbf (insert β β) hα).Le w p ∧
      (I.poset book hb hbf (insert β β) hα).Le w q := by
  let P := I.poset book hb hbf β (ZFSet.mem_insert_of_mem _ hβ)
  have key {p : ZFSet.{u}} (hp : p ∈ I.conds (insert β β))
      (h : β ∈ dom p → ZFSet.pair ζ (apply p β) ∈ I.eval (apply book β)
        (genericSet P K)) : ∃ r ∈ K, β ∈ dom p → FSNameMem (I.conds β)
          (I.le book β) (apply book β) r ζ (apply p β) := by
    by_cases hd : β ∈ dom p
    · obtain ⟨r, hr, h⟩ := (I.mem_rel_iff (hβ := hβ) hK hζ (I.apply_mem_aleph1 hα hp hd)).mp (h hd)
      exact ⟨r, hr, fun _ ↦ h⟩
    · exact ⟨∅, hK.one_mem, fun h ↦ (hd h).elim⟩
  obtain ⟨r, hr, hr'⟩ := key hp h1
  obtain ⟨s, hs, hs'⟩ := key hq h2
  obtain ⟨a, ha, ha1, ha2⟩ := hK.directed hpK hqK
  obtain ⟨b, hb', hb1, hb2⟩ := hK.directed hr hs
  obtain ⟨c, hc, hca, hcb⟩ := hK.directed ha hb'
  have hmono {x r ξ η : ZFSet.{u}} (hcr : P.Le c r) (h : FSNameMem (I.conds β)
      (I.le book β) x r ξ η) : FSNameMem (I.conds β)
      (I.le book β) x c ξ η := fun q hq hqc ↦ h q hq (P.le_trans hqc hcr)
  obtain ⟨hw, hwr, hle⟩ := I.insert_spec hβ (hK.subset hc) hζ
  refine ⟨_, hw, by rwa [hwr], ZFSet.mem_insert _ _, hle p hp (P.le_trans hca ha1) fun _ h ↦ ?_,
    hle q hq (P.le_trans hca ha2) fun _ h ↦ ?_⟩
  · exact hmono (P.le_trans hcb hb1) (hr' h)
  · exact hmono (P.le_trans hcb hb2) (hs' h)

/-- A stronger condition has a stronger last value. -/
theorem last_rel {K : Set ZFSet.{u}}
    (hK : IsGeneric (I.poset book hb hbf β (ZFSet.mem_insert_of_mem _ hβ)) K)
    (hgood : I.Good β (I.le book β) (apply book β))
    {p q η : ZFSet.{u}} (hle : (I.poset book hb hbf (insert β β) hα).Le p q)
    (hpK : restrict p β ∈ K) (hq : ZFSet.pair β η ∈ q) :
    ∃ ξ, ZFSet.pair β ξ ∈ p ∧ ZFSet.pair ξ η ∈ I.eval (apply book β)
      (genericSet (I.poset book hb hbf β (ZFSet.mem_insert_of_mem _ hβ)) K) := by
  have hM := I.stage_mem hα
  have h := (I.mem_le_iff (I.stage_subset hα) hM).mp hle
  have hqd : β ∈ dom q := mem_dom.mpr ⟨_, hq⟩
  have hpd := h.2.2.1 hqd
  have hqa := apply_eq_of_mem ((I.mem_conds hM).mp h.2.1).2.2.1 hq
  refine ⟨apply p β, pair_apply_mem ((I.mem_conds hM).mp h.1).2.2.1 hpd, ?_⟩
  refine (I.mem_rel_iff (hβ := hβ) hK (I.apply_mem_aleph1 hα h.1 hpd)
    (hqa ▸ I.apply_mem_aleph1 hα h.2.1 hqd)).mpr ⟨_, hpK, ?_⟩
  exact hqa ▸ h.2.2.2 β hqd hgood

/-- If a condition in the filter has a value below `η`, then `η` is a value of a condition in the
filter. -/
theorem exists_mem_of_rel {G : Set ZFSet.{u}}
    (hG : IsGeneric (I.poset book hb hbf (insert β β) hα) G)
    (hK : IsGeneric (I.poset book hb hbf β (ZFSet.mem_insert_of_mem _ hβ)) (I.res G β))
    (hgood : I.Good β (I.le book β) (apply book β)) {p ξ η : ZFSet.{u}} (hp : p ∈ G)
    (hpξ : ZFSet.pair β ξ ∈ p) (h : ZFSet.pair ξ η ∈ I.eval (apply book β)
      (genericSet (I.poset book hb hbf β (ZFSet.mem_insert_of_mem _ hβ)) (I.res G β))) :
    ∃ q ∈ G, ZFSet.pair β η ∈ q := by
  have hβ' := ZFSet.mem_insert_of_mem I.L hβ
  have hαM := I.stage_mem hα
  have hs : β ⊆ insert β β := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  obtain ⟨hξ, hη, -⟩ := I.mem_eval.mp h
  obtain ⟨r, hr, hrη⟩ := (I.mem_rel_iff (hβ := hβ) hK hξ hη).mp h
  obtain ⟨c, hc, hcp, hcr⟩ := hG.directed hp hr.1
  have hcQ := hG.subset hc
  have hc' := (I.mem_conds hαM).mp hcQ
  have hu : restrict c β ∈ I.conds β := (I.restrict_mem_res hb hbf hG hs hβ' hc).2
  have hle := (I.mem_le_iff (I.stage_subset hα) hαM).mp hcp
  have hcd : β ∈ dom c := hle.2.2.1 (mem_dom.mpr ⟨_, hpξ⟩)
  have hur : ZFSet.pair (restrict c β) r ∈ I.le book β := by
    have := I.iter_le_restrict hα hβ' hs hcr
    rwa [I.restrict_eq_self (I.stage_mem hβ') hr.2] at this
  have htr : ∀ a b d, ZFSet.pair a b ∈ I.le book β → ZFSet.pair b d ∈ I.le book β →
      ZFSet.pair a d ∈ I.le book β := fun _ _ _ h h' ↦ (I.poset book hb hbf β hβ').le_trans h h'
  -- the value of `c` is forced to be below `η`
  have hcη : FSNameMem (I.conds β) (I.le book β) (apply book β) (restrict c β) (apply c β) η :=
    (I.good_preorder hgood).2.2 _ hu _ (I.apply_mem_aleph1 hα hcQ hcd) _ hξ _ hη
      (apply_eq_of_mem ((I.mem_conds hαM).mp hle.2.1).2.2.1 hpξ ▸ hle.2.2.2 β
        (mem_dom.mpr ⟨_, hpξ⟩) hgood) (fsNameMem_of_le htr hur hrη)
  obtain ⟨hw, hwr, -⟩ := I.insert_spec (book := book) hβ hu hη
  have hw' := (I.mem_conds hαM).mp hw
  refine ⟨_, hG.upward hc hw ((I.mem_le_iff (I.stage_subset hα) hαM).mpr
    ⟨hcQ, hw, fun γ hγ ↦ ?_, fun γ hγ hgγ ↦ ?_⟩), ZFSet.mem_insert _ _⟩ <;>
    obtain ⟨ζ, hζ⟩ := mem_dom.mp hγ
  · rcases ZFSet.mem_insert_iff.mp hζ with he | hζ
    · exact (ZFSet.pair_inj.mp he).1 ▸ hcd
    · exact mem_dom.mpr ⟨ζ, (mem_restrict.mp hζ).1⟩
  · rcases ZFSet.mem_insert_iff.mp hζ with he | hζ'
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rwa [apply_eq_of_mem hw'.2.2.1 hζ]
    · have hcζ := (mem_restrict.mp hζ').1
      rw [apply_eq_of_mem hw'.2.2.1 hζ, ← apply_eq_of_mem hc'.2.2.1 hcζ]
      exact ((I.mem_le_iff (I.stage_subset hα) hαM).mp ((I.poset book hb hbf _ hα).le_refl c
        hcQ)).2.2.2 γ (mem_dom.mpr ⟨ζ, hcζ⟩) hgγ

/-- The set of the values at `β` of the members of `g`. -/
def coord (g β : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun ξ ↦ ∃ p ∈ g, ZFSet.pair β ξ ∈ p) I.W

theorem mem_coord {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}} (hG : G ⊆ {p | p ∈ P.P})
    {ξ : ZFSet.{u}} : ξ ∈ I.coord (genericSet P G) β ↔ ξ ∈ I.W ∧ ∃ p ∈ G, ZFSet.pair β ξ ∈ p :=
  ZFSet.mem_sep.trans (and_congr_right fun _ ↦ exists_congr fun _ ↦
    and_congr_left fun _ ↦ mem_genericSet hG)

theorem coord_mem {N : Set ZFSet.{u}} [TransitiveModel N] (hW : I.W ∈ N) {g : ZFSet.{u}}
    (hg : g ∈ N) (hβ : β ∈ N) : I.coord g β ∈ N :=
  sep_mem_of_definable (by zfdef) hW

/-- The last coordinates of the conditions in a generic filter of a successor stage meet the dense
sets of the extension by the earlier stages. -/
theorem coord_meets {G : Set ZFSet.{u}}
    (hG : IsGeneric (I.poset book hb hbf (insert β β) hα) G)
    (hK : IsGeneric (I.poset book hb hbf β (ZFSet.mem_insert_of_mem _ hβ)) (I.res G β))
    {D : ZFSet.{u}} (hD : D ∈ (M.extend _ hK).carrier) (hd : ∀ ξ ∈ I.W, ∃ η ∈ D, η ∈ I.W ∧
      ZFSet.pair η ξ ∈ I.eval (apply book β) (genericSet (I.poset book hb hbf β
        (ZFSet.mem_insert_of_mem _ hβ)) (I.res G β))) :
    ∃ ξ ∈ I.coord (genericSet (I.poset book hb hbf (insert β β) hα) G) β, ξ ∈ D := by
  have hβM : β ∈ M.carrier := I.stage_mem (ZFSet.mem_insert_of_mem _ hβ)
  have hαM := I.stage_mem hα
  have hW := I.W_mem
  have hs : β ⊆ insert β β := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hβ' := ZFSet.mem_insert_of_mem I.L hβ
  let P := I.poset book hb hbf β hβ'
  let Q := I.poset book hb hbf (insert β β) hα
  let H := I.coord (genericSet Q G) β
  have hres {p : ZFSet.{u}} (hp : p ∈ G) : restrict p β ∈ I.res G β :=
    I.restrict_mem_res hb hbf hG hs hβ' hp
  have hmem {ξ : ZFSet.{u}} : ξ ∈ H ↔ ξ ∈ I.W ∧ ∃ p ∈ G, ZFSet.pair β ξ ∈ p :=
    I.mem_coord hG.subset
  obtain ⟨τ, hτ, hn, rfl⟩ := hD
  obtain ⟨g, hg, -, hgτ⟩ := ccc_nice_antichain_map M P hW hτ hn
  have hAM := antichainsIn_mem (M := M.carrier) P
  obtain ⟨hgM, hgf⟩ := (mem_funsIn hW hAM).mp hg
  have hgn := isFunction_of_isFunc hgf
  have hga {ξ : ZFSet.{u}} (hξ : ξ ∈ I.W) : ZFSet.pair ξ (apply g ξ) ∈ g :=
    pair_apply_mem hgn (dom_eq_of_isFunc hgf ▸ hξ)
  have hPM := P.P_mem
  have hPle := P.le_mem
  have hQM := Q.P_mem
  have hQle := Q.le_mem
  let U := ZFSet.sep (fun q ↦ ∃ η ∈ I.W, ZFSet.pair β η ∈ q ∧ ∃ A ∈ antichainsIn M.carrier P,
    ZFSet.pair η A ∈ g ∧ ∃ t ∈ A, ZFSet.pair (restrict q β) t ∈ P.le) Q.P
  have hU : U ∈ M.carrier := sep_mem_of_definable (by zfdef) hQM
  have hhit {q : ZFSet.{u}} (hq : q ∈ G) (hqU : q ∈ U) : ∃ ξ ∈ H, ξ ∈ val (I.res G β) τ := by
    obtain ⟨-, η, hη, hqη, A, hA, hηA, t, ht, hle⟩ := ZFSet.mem_sep.mp hqU
    refine ⟨η, hmem.mpr ⟨hη, q, hq, hqη⟩, (hgτ η hη _ hK).mpr ⟨t, ?_, ?_⟩⟩
    · rwa [apply_eq_of_mem hgn hηA]
    · exact hK.upward (hres hq) (((mem_antichainsIn P).mp hA).2.1 ht) hle
  let V := ZFSet.sep (fun q ↦ q ∈ U ∨ ∀ r ∈ U, ZFSet.pair r q ∉ Q.le) Q.P
  have hV : V ∈ M.carrier := sep_mem_of_definable (by zfdef) hQM
  obtain ⟨q, hqG, hqV⟩ := hG.meets_dense V hV fun p hp ↦ by
    by_cases h : ∃ r ∈ U, ZFSet.pair r p ∈ Q.le
    · obtain ⟨r, hr, hrp⟩ := h
      exact ⟨r, ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp hr).1, .inl hr⟩, hrp⟩
    · exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, .inr fun r hr hrp ↦ h ⟨r, hr, hrp⟩⟩, Q.le_refl p hp⟩
  rcases (ZFSet.mem_sep.mp hqV).2 with hqU | hno
  · exact hhit hqG hqU
  · exfalso
    have hq := hG.subset hqG
    obtain ⟨ξ, hξ, hξq⟩ : ∃ ξ ∈ I.W, β ∈ dom q → apply q β = ξ := by
      by_cases h : β ∈ dom q
      · exact ⟨_, I.apply_mem_aleph1 hα hq h, fun _ ↦ rfl⟩
      · exact ⟨∅, I.zero, fun h' ↦ (h h').elim⟩
    obtain ⟨η, hηD, hη, hηξ⟩ := hd ξ hξ
    obtain ⟨t, ht, htK⟩ := (hgτ η hη _ hK).mp hηD
    have htβ := hK.subset htK
    have htr := I.restrict_eq_self hβM htβ
    have htd : β ∉ dom t := fun h ↦ by
      obtain ⟨ζ, h⟩ := mem_dom.mp h
      exact ZFSet.mem_irrefl _ (ZFSet.pair_mem_prod.mp (((I.mem_conds hβM).mp htβ).2.1 h)).1
    obtain ⟨w, hw, hwK, hwη, hwq, hwt⟩ := I.exists_ext (hβ := hβ) (hα := hα) hK hq
      (I.conds_mono hβM hαM hs htβ) (hres hqG) (htr.symm ▸ htK) hη
      (fun h ↦ (hξq h).symm ▸ hηξ) fun h ↦ (htd h).elim
    refine hno w (ZFSet.mem_sep.mpr ⟨hw, η, hη, hwη, _, apply_mem_codomain hgf hη, hga hη, t, ht,
      ?_⟩) hwq
    have := I.iter_le_restrict hα hβ' hs hwt
    rwa [htr] at this

/-- **The generic filter of an iterand.** The last coordinates of the conditions in a generic filter
of a successor stage form a filter which meets the dense sets of the extension by the earlier
stages. -/
theorem coord_succ (hgood : I.Good β (I.le book β) (apply book β)) {G : Set ZFSet.{u}}
    (hG : IsGeneric (I.poset book hb hbf (insert β β) hα) G)
    (hK : IsGeneric (I.poset book hb hbf β (ZFSet.mem_insert_of_mem _ hβ)) (I.res G β)) :
    let H := I.coord (genericSet (I.poset book hb hbf (insert β β) hα) G) β
    let R := I.eval (apply book β) (genericSet (I.poset book hb hbf β
      (ZFSet.mem_insert_of_mem _ hβ)) (I.res G β))
    (∀ ξ ∈ H, ∀ η ∈ I.W, ZFSet.pair ξ η ∈ R → η ∈ H) ∧
      (∀ ξ ∈ H, ∀ η ∈ H, ∃ ζ ∈ H, ZFSet.pair ζ ξ ∈ R ∧ ZFSet.pair ζ η ∈ R) ∧
      ∀ D ∈ (M.extend _ hK).carrier, (∀ ξ ∈ I.W, ∃ η ∈ D, η ∈ I.W ∧ ZFSet.pair η ξ ∈ R) →
        ∃ ξ ∈ H, ξ ∈ D := by
  intro H R
  have hαM := I.stage_mem hα
  have hs : β ⊆ insert β β := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hβ' := ZFSet.mem_insert_of_mem I.L hβ
  have hres {p : ZFSet.{u}} (hp : p ∈ G) : restrict p β ∈ I.res G β :=
    I.restrict_mem_res hb hbf hG hs hβ' hp
  have hmem {ξ : ZFSet.{u}} : ξ ∈ H ↔ ξ ∈ I.W ∧ ∃ p ∈ G, ZFSet.pair β ξ ∈ p :=
    I.mem_coord hG.subset
  refine ⟨fun ξ hξ η hη h ↦ ?_, fun ξ hξ η hη ↦ ?_, fun D hD hd ↦
    I.coord_meets (hβ := hβ) hG hK hD hd⟩
  · obtain ⟨-, p, hp, hpξ⟩ := hmem.mp hξ
    exact hmem.mpr ⟨hη, I.exists_mem_of_rel (hβ := hβ) hG hK hgood hp hpξ h⟩
  · obtain ⟨-, p, hp, hpξ⟩ := hmem.mp hξ
    obtain ⟨-, q, hq, hqη⟩ := hmem.mp hη
    obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hp hq
    obtain ⟨ζ, hζ, h1⟩ := I.last_rel (hβ := hβ) (hα := hα) hK hgood hrp (hres hr) hpξ
    obtain ⟨ζ', hζ', h2⟩ := I.last_rel (hβ := hβ) (hα := hα) hK hgood hrq (hres hr) hqη
    obtain rfl := ((I.mem_conds hαM).mp (hG.subset hr)).2.2.1.2 _ _ _ hζ hζ'
    exact ⟨ζ, hmem.mpr ⟨(I.mem_eval.mp h1).1, r, hr, hζ⟩, h1, h2⟩

/-- There is a filter as in `coord_succ` in the extension. -/
theorem stage_generic (hgood : I.Good β (I.le book β) (apply book β)) {G : Set ZFSet.{u}}
    (hG : IsGeneric (I.poset book hb hbf (insert β β) hα) G)
    (hK : IsGeneric (I.poset book hb hbf β (ZFSet.mem_insert_of_mem _ hβ)) (I.res G β)) :
    ∃ H ∈ (M.extend _ hG).carrier, H ⊆ I.W ∧
      (∀ ξ ∈ H, ∀ η ∈ H, ∃ ζ ∈ H, ZFSet.pair ζ ξ ∈ I.eval (apply book β) (genericSet (I.poset book
        hb hbf β (ZFSet.mem_insert_of_mem _ hβ)) (I.res G β)) ∧ ZFSet.pair ζ η ∈
          I.eval (apply book β) (genericSet (I.poset book hb hbf β
            (ZFSet.mem_insert_of_mem _ hβ)) (I.res G β))) ∧
      ∀ D ∈ (M.extend _ hK).carrier, (∀ ξ ∈ I.W, ∃ η ∈ D, η ∈ I.W ∧ ZFSet.pair η ξ ∈
        I.eval (apply book β) (genericSet (I.poset book hb hbf β
          (ZFSet.mem_insert_of_mem _ hβ)) (I.res G β))) → ∃ ξ ∈ H, ξ ∈ D :=
  have hs := subset_genericExtension (I.poset book hb hbf (insert β β) hα) hG.one_mem
  ⟨_, I.coord_mem (N := (M.extend _ hG).carrier) (hs I.W_mem) (genericSet_mem_genericExtension _
    hG.toIsFilter) (hs (I.stage_mem (ZFSet.mem_insert_of_mem _ hβ))), ZFSet.sep_subset,
    (I.coord_succ (hβ := hβ) hgood hG hK).2⟩

end CTM

/-- The extension by the part of a generic filter below a stage is a part of the extension. -/
theorem extension_res_subset {M : CTM.{u}} (I : FSFrame M.carrier) {book α β : ZFSet.{u}}
    (hb : book ∈ M.carrier) (hbf : ZFSet.IsFunc I.L I.names book) (hα : α ∈ insert I.L I.L)
    (hβ : β ∈ insert I.L I.L) {G : Set ZFSet.{u}} (hG : IsGeneric (I.poset book hb hbf α hα) G)
    (hK : IsGeneric (I.poset book hb hbf β hβ) (I.res G β)) :
    (M.extend _ hK).carrier ⊆ (M.extend _ hG).carrier := by
  have hGN : genericSet (I.poset book hb hbf α hα) G ∈ (M.extend _ hG).carrier :=
    genericSet_mem_genericExtension _ hG.toIsFilter
  have hβN : I.conds β ∈ (M.extend _ hG).carrier :=
    subset_genericExtension (M := M.carrier) _ hG.one_mem (I.conds_mem (I.stage_mem hβ))
  have : genericSet (I.poset book hb hbf β hβ) (I.res G β) =
      genericSet (I.poset book hb hbf α hα) G ∩ I.conds β := by
    ext q
    rw [mem_genericSet hK.subset, ZFSet.mem_inter, mem_genericSet hG.subset]
    rfl
  exact genericExtension_subset_of_mem (N := (M.extend _ hG).carrier) _ hK.subset
    (subset_genericExtension _ hG.one_mem) (this ▸ inter_mem hGN hβN)

variable {M : CTM.{u}} (I : FSFrame M.carrier) {book α β : ZFSet.{u}} {hb : book ∈ M.carrier}
  {hbf : ZFSet.IsFunc I.L I.names book}

/-- The successor of a member of a stage is a stage. -/
theorem succ_stage {M : Set ZFSet.{u}} [TransitiveModel M] (I : FSFrame M) {α β : ZFSet.{u}}
    (hα : α ∈ insert I.L I.L) (hβ : β ∈ α) : insert β β ∈ insert I.L I.L ∧ insert β β ⊆ α := by
  by_cases h : insert β β ∈ α
  · exact ⟨I.stage_of_mem hα h, (I.ordinal hα).isTransitive _ h⟩
  · rw [eq_succ_of_notMem (I.ordinal hα) hβ h]
    exact ⟨hα, fun _ h ↦ h⟩

/-- The values at `β` of the conditions in a generic filter are determined at each later stage. -/
theorem coord_res {δ : ZFSet.{u}} (hα : α ∈ insert I.L I.L) (hδ : δ ∈ insert I.L I.L) (hδα : δ ⊆ α)
    (hβδ : β ∈ δ) {G : Set ZFSet.{u}} (hG : IsGeneric (I.poset book hb hbf α hα) G) :
    I.coord (genericSet (I.poset book hb hbf δ hδ) (I.res G δ)) β =
      I.coord (genericSet (I.poset book hb hbf α hα) G) β := by
  ext ξ
  have hK : IsGeneric (I.poset book hb hbf δ hδ) (I.res G δ) :=
    I.iter_generic_restrict hb hbf hα hδ hδα hG
  rw [I.mem_coord hK.subset, I.mem_coord hG.subset]
  exact and_congr_right fun _ ↦ ⟨fun ⟨p, hp, h⟩ ↦ ⟨p, hp.1, h⟩, fun ⟨p, hp, h⟩ ↦
    ⟨_, I.restrict_mem_res hb hbf hG hδα hδ hp, mem_restrict.mpr ⟨h, _, hβδ, _, rfl⟩⟩⟩

/-- **The filters of the iterands.** The values at `β` of the conditions in a generic filter of a
later stage form a filter of the iterand of the stage `β`. It meets the dense sets of the extension
by this stage. -/
theorem stage_filter (hβ : β ∈ I.L) (hα : α ∈ insert I.L I.L) (hβα : β ∈ α)
    (hgood : I.Good β (I.le book β) (apply book β)) {G : Set ZFSet.{u}}
    (hG : IsGeneric (I.poset book hb hbf α hα) G)
    (hK : IsGeneric (I.before hb hbf hβ) (I.res G β)) :
    let H := I.coord (genericSet (I.poset book hb hbf α hα) G) β
    let R := I.eval (apply book β) (genericSet (I.before hb hbf hβ) (I.res G β))
    H ∈ (M.extend _ hG).carrier ∧ H ⊆ I.W ∧ ∅ ∈ H ∧
      (∀ ξ ∈ H, ∀ η ∈ I.W, ZFSet.pair ξ η ∈ R → η ∈ H) ∧
      (∀ ξ ∈ H, ∀ η ∈ H, ∃ ζ ∈ H, ZFSet.pair ζ ξ ∈ R ∧ ZFSet.pair ζ η ∈ R) ∧
      ∀ D ∈ (M.extend _ hK).carrier, (∀ ξ ∈ I.W, ∃ η ∈ D, η ∈ I.W ∧ ZFSet.pair η ξ ∈ R) →
        ∃ ξ ∈ H, ξ ∈ D := by
  intro H R
  obtain ⟨hδ, hδα⟩ := I.succ_stage hα hβα
  have hβ' := ZFSet.mem_insert_of_mem I.L hβ
  have hG1 : IsGeneric (I.poset book hb hbf (insert β β) hδ) (I.res G (insert β β)) :=
    I.iter_generic_restrict hb hbf hα hδ hδα hG
  have hr : I.res (I.res G (insert β β)) β = I.res G β := Set.ext fun p ↦
    ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦ ⟨⟨h.1, I.conds_mono (I.stage_mem hβ') (I.stage_mem hδ)
      (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) h.2⟩, h.2⟩⟩
  have hK' : IsGeneric (I.before hb hbf hβ) (I.res (I.res G (insert β β)) β) := hr.symm ▸ hK
  have hsub : (M.extend _ hK).carrier ⊆ (M.extend _ hK').carrier := by
    change genericExtension _ _ _ ⊆ genericExtension _ _ _
    rw [hr]
  have he : I.eval (apply book β) (genericSet (I.before hb hbf hβ)
      (I.res (I.res G (insert β β)) β)) = R := by rw [hr]
  have hs := I.coord_succ (hβ := hβ) (hα := hδ) hgood hG1 hK'
  dsimp only at hs
  rw [I.coord_res hα hδ hδα (ZFSet.mem_insert _ _) hG, he] at hs
  obtain ⟨hu, hd, hm⟩ := hs
  have hsG := subset_genericExtension (I.poset book hb hbf α hα) hG.one_mem
  have hF := apply_mem_codomain hbf hβ
  let Q := I.stagePoset hb hbf hβ' hF hgood hK
  have hWK : I.W ∈ (M.extend _ hK').carrier := subset_genericExtension _ hK'.one_mem I.W_mem
  obtain ⟨ξ, hξ, -⟩ := hm _ hWK fun ξ hξ ↦ ⟨ξ, hξ, hξ, Q.le_refl ξ hξ⟩
  exact ⟨I.coord_mem (N := (M.extend _ hG).carrier) (hsG I.W_mem) (genericSet_mem_genericExtension _
    hG.toIsFilter) (hsG (I.stage_mem hβ')), ZFSet.sep_subset, hu ξ hξ ∅ I.zero
      (Q.le_one ξ (ZFSet.mem_sep.mp hξ).1), hu, hd, fun D hD ↦ hm D (hsub hD)⟩

end FSFrame

end TopologyByExample.Forcing
