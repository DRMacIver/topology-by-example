/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MixedIteration.Basic
import all TopologyByExample.Forcing.FSRandom.BoundingStep
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base

/-!
# Filling families in finite-support iterations

If the two-step iteration of each stage with its iterand is filling for a family of functions,
then all stages of the finite-support iteration are filling. At a successor this is the
assumption. At a limit take uncountably many conditions whose supports form a `Δ`-system, with
root below some earlier stage. That stage gives a common lower bound for finitely many of the
restrictions, and their remaining parts have disjoint supports.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

namespace Filling

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The iteration of stage `α`, with order `l`, and the iterand named by `F` is filling. -/
@[expose] def StageFills (M : Set ZFSet.{u}) [TransitiveModel M] (f α l F : ZFSet.{u}) : Prop :=
  ∀ W ∈ M, (∀ γ ∈ aleph1In M, ∃ ξ ∈ aleph1In M, ∃ p ∈ fsDomain M α,
      ∃ η ∈ aleph1In M, γ ∈ ξ ∧ ZFSet.pair ξ (ZFSet.pair p η) ∈ W) →
    ∀ k ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, k ∈ n ∧ ∃ r ∈ fsDomain M α, ∃ ζ ∈ aleph1In M,
      ∀ v ∈ n, ∃ ξ ∈ aleph1In M, ∃ p ∈ fsDomain M α, ∃ η ∈ aleph1In M,
        ZFSet.pair ξ (ZFSet.pair p η) ∈ W ∧ Val f ξ n v ∧ ZFSet.pair r p ∈ l ∧
          FSNameMem (fsDomain M α) l F r ζ η

/-- An uncountable set of countable ordinals is unbounded. -/
theorem exists_mem_of_not_countable {U : ZFSet.{u}} (hU : U ∈ M) (hs : U ⊆ aleph1In M)
    (hu : ¬ IsCountableIn M U) {γ : ZFSet.{u}} (hγ : γ ∈ aleph1In M) : ∃ ξ ∈ U, γ ∈ ξ := by
  by_contra! h
  have hs1 : insert γ γ ∈ aleph1In M := isLimitOrdinal_aleph1In.2.2 γ hγ
  refine hu (isCountableIn_of_subset hU (trans aleph1In_mem hs1) (fun ξ hξ ↦ ?_)
    (isCountableIn_of_mem_aleph1In hs1))
  rcases (isOrdinal_aleph1In.mem (hs hξ)).mem_trichotomous (isOrdinal_aleph1In.mem hγ) with
    h1 | rfl | h1
  · exact ZFSet.mem_insert_of_mem _ h1
  · exact ZFSet.mem_insert _ _
  · exact (h ξ hξ h1).elim

variable {book α β f : ZFSet.{u}}

section Amalgam

variable (hb : book ∈ M) (hbf : ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book)
  (hα : α ∈ insert (aleph2In M) (aleph2In M))

private theorem stage_facts (hα : α ∈ insert (aleph2In M) (aleph2In M)) :
    α ∈ M ∧ ZFSet.IsOrdinal α ∧ α ⊆ aleph2In M := by
  rcases ZFSet.mem_insert_iff.mp hα with rfl | h
  · exact ⟨aleph2In_mem, isOrdinal_aleph2In, fun _ h ↦ h⟩
  · exact ⟨trans aleph2In_mem h, isOrdinal_aleph2In.mem h, isOrdinal_aleph2In.isTransitive _ h⟩

private theorem stage_mem (hα : α ∈ insert (aleph2In M) (aleph2In M)) (hβ : β ∈ α) :
    β ∈ insert (aleph2In M) (aleph2In M) :=
  ZFSet.mem_insert_of_mem _ ((stage_facts hα).2.2 hβ)

include hb hbf hα in
/-- A condition which extends another below `β` and contains the rest of it is below it. -/
theorem fsIter_le_of_tail (hβ : β ∈ α) {w p : ZFSet.{u}} (hw : w ∈ fsDomain M α)
    (hp : p ∈ fsDomain M α)
    (h : ZFSet.pair (restrict w β) (restrict p β) ∈ fsIterLe M book β)
    (ht : ∀ γ ξ, ZFSet.pair γ ξ ∈ p → γ ∉ β → ZFSet.pair γ ξ ∈ w) :
    ZFSet.pair w p ∈ fsIterLe M book α := by
  obtain ⟨hαM, hαo, hαs⟩ := stage_facts hα
  have hβM := trans hαM hβ
  have hβs : β ⊆ α := hαo.isTransitive _ hβ
  obtain ⟨-, hps, hpf, -⟩ := (mem_fsDomain hαM).mp hp
  have hwf := ((mem_fsDomain hαM).mp hw).2.2.1
  obtain ⟨-, -, hd, hc⟩ := (mem_fsIterLe_iff (hβs.trans hαs) hβM).mp h
  have hrw := isFunction_restrict (a := β) hwf
  have hrp := isFunction_restrict (a := β) hpf
  refine (mem_fsIterLe_iff hαs hαM).mpr ⟨hw, hp, fun γ hγ ↦ ?_, fun γ hγ hgood ↦ ?_⟩
  · obtain ⟨ξ, hξ⟩ := mem_dom.mp hγ
    by_cases hγβ : γ ∈ β
    · obtain ⟨η, hη⟩ := mem_dom.mp (hd (mem_dom.mpr ⟨ξ, mem_restrict.mpr ⟨hξ, γ, hγβ, ξ, rfl⟩⟩))
      exact mem_dom.mpr ⟨η, (mem_restrict.mp hη).1⟩
    · exact mem_dom.mpr ⟨ξ, ht γ ξ hξ hγβ⟩
  · obtain ⟨ξ, hξ⟩ := mem_dom.mp hγ
    by_cases hγβ : γ ∈ β
    · have hξ' := mem_restrict.mpr ⟨hξ, γ, hγβ, ξ, rfl⟩
      have hγd := mem_dom.mpr ⟨ξ, hξ'⟩
      obtain ⟨η, hη⟩ := mem_dom.mp (hd hγd)
      have h1 := hc γ hγd hgood
      rwa [restrict_restrict_of_subset ((hαo.mem hβ).isTransitive _ hγβ),
        apply_eq_of_mem hrw hη, apply_eq_of_mem hrp hξ',
        ← apply_eq_of_mem hwf (mem_restrict.mp hη).1, ← apply_eq_of_mem hpf hξ] at h1
    · have hγα := (ZFSet.pair_mem_prod.mp (hps hξ)).1
      have hγi := stage_mem hα hγα
      rw [apply_eq_of_mem hwf (ht γ ξ hξ hγβ), apply_eq_of_mem hpf hξ]
      exact fsNameMem_of_le (fsIterLe_preorder_and_restrict (M := M) (book := book) γ hγi).2.1
        ((fsIterPoset M book hb hbf γ hγi).le_one _ (restrict_mem_fsDomain hαM (trans hαM hγα)
          (hαo.isTransitive _ hγα) hw)) (hgood.1.1 ξ (ZFSet.pair_mem_prod.mp (hps hξ)).2)

/-- Join the part of a condition from `β` on to a condition of stage `β`. -/
private theorem exists_join (hα : α ∈ insert (aleph2In M) (aleph2In M)) (hβ : β ∈ α)
    {q p : ZFSet.{u}} (hq : q ∈ fsDomain M α) (hp : p ∈ fsDomain M α)
    (hd : dom q ∩ dom p ⊆ β) :
    ∃ w ∈ fsDomain M α, restrict w β = restrict q β ∧ q ⊆ w ∧ dom w ⊆ dom q ∪ dom p ∧
      ∀ γ ξ, ZFSet.pair γ ξ ∈ p → γ ∉ β → ZFSet.pair γ ξ ∈ w := by
  obtain ⟨hαM, hαo, hαs⟩ := stage_facts hα
  have hβM := trans hαM hβ
  obtain ⟨hqM, hqs, hqf, hqn⟩ := (mem_fsDomain hαM).mp hq
  obtain ⟨hpM, hps, hpf, hpn⟩ := (mem_fsDomain hαM).mp hp
  let w := q ∪ (p \ restrict p β)
  have hw : w ∈ M := union_mem hqM (sdiff_mem hpM (restrict_mem hpM hβM))
  have hsub {z : ZFSet.{u}} (hz : z ∈ w) : z ∈ q ∨ z ∈ p :=
    (ZFSet.mem_union.mp hz).imp_right fun h ↦ (ZFSet.mem_sdiff.mp h).1
  have hnot {γ ξ : ZFSet.{u}} (h : ZFSet.pair γ ξ ∈ p \ restrict p β) : γ ∉ β := fun hγ ↦
    (ZFSet.mem_sdiff.mp h).2 (mem_restrict.mpr ⟨(ZFSet.mem_sdiff.mp h).1, γ, hγ, ξ, rfl⟩)
  have hdw : dom w ⊆ dom q ∪ dom p := fun γ hγ ↦ by
    obtain ⟨ξ, h⟩ := mem_dom.mp hγ
    exact ZFSet.mem_union.mpr ((hsub h).imp (fun h ↦ mem_dom.mpr ⟨ξ, h⟩)
      fun h ↦ mem_dom.mpr ⟨ξ, h⟩)
  have hx {γ ξ η : ZFSet.{u}} (h1 : ZFSet.pair γ ξ ∈ q) (h2 : ZFSet.pair γ η ∈ p \ restrict p β) :
      False := hnot h2 (hd (ZFSet.mem_inter.mpr ⟨mem_dom.mpr ⟨ξ, h1⟩,
        mem_dom.mpr ⟨η, (ZFSet.mem_sdiff.mp h2).1⟩⟩))
  refine ⟨w, (mem_fsDomain hαM).mpr ⟨hw, fun z hz ↦ (hsub hz).elim (hqs ·) (hps ·),
    ⟨fun z hz ↦ (hsub hz).elim (hqf.1 z) (hpf.1 z), fun γ ξ η h1 h2 ↦ ?_⟩,
    isFiniteIn_of_subset (dom_mem hw) (union_mem (dom_mem hqM) (dom_mem hpM)) hdw
      (isFiniteIn_union (dom_mem hqM) (dom_mem hpM) hqn hpn)⟩, ?_,
    fun _ h ↦ ZFSet.mem_union.mpr (.inl h), hdw, fun γ ξ h hγ ↦ ZFSet.mem_union.mpr
      (.inr (ZFSet.mem_sdiff.mpr ⟨h, fun h ↦ ?_⟩))⟩
  · rcases ZFSet.mem_union.mp h1 with h1 | h1 <;> rcases ZFSet.mem_union.mp h2 with h2 | h2
    · exact hqf.2 _ _ _ h1 h2
    · exact (hx h1 h2).elim
    · exact (hx h2 h1).elim
    · exact hpf.2 _ _ _ (ZFSet.mem_sdiff.mp h1).1 (ZFSet.mem_sdiff.mp h2).1
  · ext z
    rw [mem_restrict, mem_restrict]
    refine ⟨fun ⟨hz, γ, hγ, ξ, he⟩ ↦ ⟨?_, γ, hγ, ξ, he⟩, fun ⟨hz, h⟩ ↦
      ⟨ZFSet.mem_union.mpr (.inl hz), h⟩⟩
    exact (ZFSet.mem_union.mp hz).resolve_right fun h ↦ hnot (he ▸ h) hγ
  · obtain ⟨-, γ', hγ', ξ', he⟩ := mem_restrict.mp h
    exact hγ ((ZFSet.pair_inj.mp he).1 ▸ hγ')

include hb hbf hα in
/-- Finitely many conditions whose supports are disjoint from `β` on, and whose restrictions to
`β` have a common lower bound, have a common lower bound. -/
theorem fsIter_exists_common (hβ : β ∈ α) {r : ZFSet.{u}} (hr : r ∈ fsDomain M β) (m : ℕ)
    {p : ZFSet.{u} → ZFSet.{u}} (hp : ∀ v ∈ zfNat.{u} m, p v ∈ fsDomain M α)
    (hd : ∀ v ∈ zfNat.{u} m, ∀ v' ∈ zfNat.{u} m, v ≠ v' → dom (p v) ∩ dom (p v') ⊆ β)
    (hrp : ∀ v ∈ zfNat.{u} m, ZFSet.pair r (restrict (p v) β) ∈ fsIterLe M book β) :
    ∃ q ∈ fsDomain M α, restrict q β = r ∧
      (∀ γ ∈ dom q, γ ∈ β ∨ ∃ v ∈ zfNat.{u} m, γ ∈ dom (p v)) ∧
      ∀ v ∈ zfNat.{u} m, ZFSet.pair q (p v) ∈ fsIterLe M book α := by
  obtain ⟨hαM, hαo, hαs⟩ := stage_facts hα
  have hβM := trans hαM hβ
  have hβs : β ⊆ α := hαo.isTransitive _ hβ
  induction m with
  | zero =>
    refine ⟨r, fsDomain_mono hβM hαM hβs hr, restrict_eq_self_of_mem_fsDomain hβM hr,
      fun γ hγ ↦ .inl ?_, fun v hv ↦ (ZFSet.notMem_empty v hv).elim⟩
    obtain ⟨ξ, h⟩ := mem_dom.mp hγ
    exact (ZFSet.pair_mem_prod.mp (((mem_fsDomain hβM).mp hr).2.1 h)).1
  | succ m ih =>
    have hs {v : ZFSet.{u}} (hv : v ∈ zfNat.{u} m) : v ∈ zfNat.{u} (m + 1) :=
      ZFSet.mem_insert_of_mem _ hv
    have hm : zfNat.{u} m ∈ zfNat.{u} (m + 1) := ZFSet.mem_insert _ _
    obtain ⟨q, hq, hqr, hqd, hqp⟩ := ih (fun v hv ↦ hp v (hs hv))
      (fun v hv v' hv' ↦ hd v (hs hv) v' (hs hv')) fun v hv ↦ hrp v (hs hv)
    obtain ⟨w, hw, hwq, hqw, hwd, ht⟩ := exists_join hα hβ hq (hp _ hm) fun γ hγ ↦ by
      obtain ⟨h1, h2⟩ := ZFSet.mem_inter.mp hγ
      rcases hqd γ h1 with h | ⟨v, hv, h⟩
      · exact h
      · exact hd v (hs hv) _ hm (fun he ↦ ZFSet.mem_irrefl _ (he ▸ hv))
          (ZFSet.mem_inter.mpr ⟨h, h2⟩)
    refine ⟨w, hw, hwq.trans hqr, fun γ hγ ↦ ?_, fun v hv ↦ ?_⟩
    · rcases ZFSet.mem_union.mp (hwd hγ) with h | h
      · exact (hqd γ h).imp_right fun ⟨v, hv, h⟩ ↦ ⟨v, hs hv, h⟩
      · exact .inr ⟨_, hm, h⟩
    · rcases ZFSet.mem_insert_iff.mp hv with rfl | hv
      · exact fsIter_le_of_tail hb hbf hα hβ hw (hp _ hm) (by rw [hwq, hqr]; exact hrp _ hm) ht
      · refine (fsIterPoset M book hb hbf α hα).le_trans ?_ (hqp v hv)
        refine fsIter_le_of_tail hb hbf hα hβ hw hq ?_ fun γ ξ h _ ↦ hqw h
        rw [hwq, hqr]
        exact (fsIterPoset M book hb hbf β (stage_mem hα hβ)).le_refl r hr

end Amalgam

variable (hb : book ∈ M) (hbf : ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book)

private theorem definable_eq_restrict (hβ : β ∈ M) (i j : ℕ) :
    DefinablePred M (fun ρ ↦ ρ i = restrict (ρ j) β) :=
  (((Delta0Pred.isRestrict trans nonempty (j + 1) 0 (i + 1)).spec hβ).toDefinable).of_iff
    fun _ _ ↦ Iff.rfl

include hb hbf in
/-- The initial stage is filling. -/
private theorem fillsRel_zero (h0 : (∅ : ZFSet.{u}) ∈ insert (aleph2In M) (aleph2In M))
    (h : Fills M (aleph1In M) f) :
    FillsRel M (aleph1In M) f (fsDomain M ∅) (fsIterLe M book ∅) := by
  intro W hW hWs hu k hk
  let S := ZFSet.sep (fun ξ ↦ ∃ p ∈ fsDomain M ∅, ZFSet.pair ξ p ∈ W) (aleph1In M)
  have hP := fsDomain_mem (empty_mem M)
  have hS : S ∈ M := sep_mem_of_definable ((DefinablePred.bex_const trans hP
    (Delta0Pred.pair_mem_const trans nonempty hW 1 0).toDefinable).of_iff fun _ _ ↦ Iff.rfl)
    aleph1In_mem
  obtain ⟨n, hn, hkn, hv⟩ := h S hS ZFSet.sep_subset (fun γ hγ ↦ by
    obtain ⟨ξ, hξ, p, hp, hγξ, h⟩ := hu γ hγ
    exact ⟨ξ, ZFSet.mem_sep.mpr ⟨hξ, p, hp, h⟩, hγξ⟩) k hk
  refine ⟨n, hn, hkn, ∅, empty_mem_fsDomain (empty_mem M), fun v hvn ↦ ?_⟩
  obtain ⟨ξ, hξ, hval⟩ := hv v hvn
  obtain ⟨hξ, p, hp, hpW⟩ := ZFSet.mem_sep.mp hξ
  have hp0 : p = ∅ := by
    ext z
    refine ⟨fun hz ↦ ?_, fun h ↦ (ZFSet.notMem_empty _ h).elim⟩
    obtain ⟨γ, hγ, -⟩ := ZFSet.mem_prod.mp (((mem_fsDomain (empty_mem M)).mp hp).2.1 hz)
    exact (ZFSet.notMem_empty _ hγ).elim
  refine ⟨ξ, hξ, p, hp, hpW, hval, ?_⟩
  rw [hp0]
  exact (fsIterPoset M book hb hbf ∅ h0).le_refl ∅ (fsIterPoset M book hb hbf ∅ h0).one_mem_P

include hb hbf in
/-- A successor stage is filling if the two-step iteration with an admissible iterand is. -/
private theorem fillsRel_succ (hβ : β ∈ aleph2In M)
    (ih : FillsRel M (aleph1In M) f (fsDomain M β) (fsIterLe M book β))
    (hs : FSStageGood M β (fsIterLe M book β) (apply book β) →
      StageFills M f β (fsIterLe M book β) (apply book β)) :
    FillsRel M (aleph1In M) f (fsDomain M (insert β β)) (fsIterLe M book (insert β β)) := by
  intro W hW hWs hu k hk
  have hβM : β ∈ M := trans aleph2In_mem hβ
  have hαM : insert β β ∈ M := insert_mem hβM hβM
  have hα2 : insert β β ∈ aleph2In M := succ_mem_aleph2In hβ
  have hsub : β ⊆ insert β β := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hle : ∀ {q p}, q ∈ fsDomain M (insert β β) → p ∈ fsDomain M (insert β β) →
      ZFSet.pair q p ∈ fsIterLe M book (aleph2In M) →
      ZFSet.pair q p ∈ fsIterLe M book (insert β β) := fun hq hp h ↦
    (fsIter_le_iff_of_mem (ZFSet.mem_insert _ _) (ZFSet.mem_insert_of_mem _ hα2)
      (isOrdinal_aleph2In.isTransitive _ hα2) hq hp).mp h
  have hPβ := fsDomain_mem (M := M) hβM
  have hPα := fsDomain_mem (M := M) hαM
  have h1 := aleph1In_mem (M := M)
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M := omega_subset_aleph1In ZFSet.omega_zero
  by_cases hg : FSStageGood M β (fsIterLe M book β) (apply book β)
  · let R (ξ z : ZFSet.{u}) := ∃ p ∈ fsDomain M (insert β β), ZFSet.pair ξ p ∈ W ∧
      ∃ q ∈ fsDomain M β, ∃ η ∈ aleph1In M, z = ZFSet.pair q η ∧ q = restrict p β ∧
        ∀ y ∈ aleph1In M, ZFSet.pair β y ∈ p → y = η
    have hR : Definable2 M R := by
      refine (DefinablePred.bex_const trans hPα
        ((Delta0Pred.pair_mem_const trans nonempty hW 1 0).toDefinable.and
        (DefinablePred.bex_const trans hPβ (DefinablePred.bex_const trans h1
          ((PureDelta0.isPair 1 0 4).toDefinablePred.and ((definable_eq_restrict hβM 1 2).and
            (DefinablePred.ball_const trans h1 ((((PureDelta0.pair_mem 0 1 4).toDefinablePred.spec
              hβM)).imp (PureDelta0.eq 0 1).toDefinablePred)))))))).of_iff fun _ _ ↦ Iff.rfl
    obtain ⟨n, hn, hkn, r, hr, ζ, hζ, hv⟩ := hs hg _
      (pairSep_mem hR h1 (prod_mem hPβ h1)) (fun γ hγ ↦ by
        obtain ⟨ξ, hξ, p, hp, hγξ, hpW⟩ := hu γ hγ
        have hpf := ((mem_fsDomain hαM).mp hp).2.2.1
        have hq := restrict_mem_fsDomain hαM hβM hsub hp
        by_cases hd : β ∈ dom p
        · obtain ⟨η, hη⟩ := mem_dom.mp hd
          have hη1 := (ZFSet.pair_mem_prod.mp (((mem_fsDomain hαM).mp hp).2.1 hη)).2
          exact ⟨ξ, hξ, _, hq, η, hη1, hγξ, pair_mem_pairSep.mpr ⟨hξ,
            ZFSet.pair_mem_prod.mpr ⟨hq, hη1⟩, p, hp, hpW, _, hq, η, hη1, rfl, rfl,
            fun y _ hy ↦ hpf.2 _ _ _ hy hη⟩⟩
        · exact ⟨ξ, hξ, _, hq, ∅, h01, hγξ, pair_mem_pairSep.mpr ⟨hξ,
            ZFSet.pair_mem_prod.mpr ⟨hq, h01⟩, p, hp, hpW, _, hq, ∅, h01, rfl, rfl,
            fun y _ hy ↦ (hd (mem_dom.mpr ⟨y, hy⟩)).elim⟩⟩) k hk
    obtain ⟨hq, hql⟩ := fsIter_succ_extend_le (book := book) hβ hr hζ
    refine ⟨n, hn, hkn, _, hq, fun v hvn ↦ ?_⟩
    obtain ⟨ξ, hξ, _, -, η, -, hW', hval, hrp, hname⟩ := hv v hvn
    obtain ⟨-, -, p, hp, hpW, q, -, η', -, he, hqp, hη⟩ := pair_mem_pairSep.mp hW'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    subst hqp
    refine ⟨ξ, hξ, p, hp, hpW, hval, hle hq hp (hql p hp hrp fun hd ↦ ?_)⟩
    have hpf := ((mem_fsDomain hαM).mp hp).2.2.1
    have hpa := pair_apply_mem hpf hd
    rw [hη _ (ZFSet.pair_mem_prod.mp (((mem_fsDomain hαM).mp hp).2.1 hpa)).2 hpa]
    exact hname
  · let R (ξ q : ZFSet.{u}) := ∃ p ∈ fsDomain M (insert β β), ZFSet.pair ξ p ∈ W ∧
      q = restrict p β
    have hR : Definable2 M R := by
      refine (DefinablePred.bex_const trans hPα
        ((Delta0Pred.pair_mem_const trans nonempty hW 1 0).toDefinable.and
        (definable_eq_restrict hβM 2 0))).of_iff fun _ _ ↦ Iff.rfl
    obtain ⟨n, hn, hkn, r, hr, hv⟩ := ih _ (pairSep_mem hR h1 hPβ) pairSep_subset (fun γ hγ ↦ by
        obtain ⟨ξ, hξ, p, hp, hγξ, hpW⟩ := hu γ hγ
        have hq := restrict_mem_fsDomain hαM hβM hsub hp
        exact ⟨ξ, hξ, _, hq, hγξ, pair_mem_pairSep.mpr ⟨hξ, hq, p, hp, hpW, rfl⟩⟩) k hk
    let q := insert (ZFSet.pair β ∅) r
    obtain ⟨hq, -⟩ := fsIter_succ_extend_le (book := book) hβ hr h01
    have hαs := isOrdinal_aleph2In.isTransitive _ hα2
    have hrq : ZFSet.pair (restrict q β) r ∈ fsIterLe M book β := by
      have : restrict q β = r := by
        ext z
        rw [mem_restrict]
        refine ⟨fun ⟨hz, γ, hγ, y, he⟩ ↦ (ZFSet.mem_insert_iff.mp hz).resolve_left fun h ↦ ?_,
          fun hz ↦ ⟨ZFSet.mem_insert_of_mem _ hz, ?_⟩⟩
        · exact ZFSet.mem_irrefl β ((ZFSet.pair_inj.mp (he.symm.trans h)).1 ▸ hγ)
        · obtain ⟨γ, hγ, y, -, he⟩ := ZFSet.mem_prod.mp (((mem_fsDomain hβM).mp hr).2.1 hz)
          exact ⟨γ, hγ, y, he⟩
      rw [this]
      exact (fsIterPoset M book hb hbf β (ZFSet.mem_insert_of_mem _ hβ)).le_refl r hr
    refine ⟨n, hn, hkn, q, hq, fun v hvn ↦ ?_⟩
    obtain ⟨ξ, hξ, _, -, hW', hval, hrp⟩ := hv v hvn
    obtain ⟨-, -, p, hp, hpW, rfl⟩ := pair_mem_pairSep.mp hW'
    refine ⟨ξ, hξ, p, hp, hpW, hval, ?_⟩
    have hqp := (fsIterPoset M book hb hbf β (ZFSet.mem_insert_of_mem _ hβ)).le_trans hrq hrp
    obtain ⟨-, -, hd, hc⟩ := (mem_fsIterLe_iff (isOrdinal_aleph2In.isTransitive _ hβ) hβM).mp hqp
    have hqf := ((mem_fsDomain hαM).mp hq).2.2.1
    have hpf := ((mem_fsDomain hαM).mp hp).2.2.1
    refine (mem_fsIterLe_iff hαs hαM).mpr ⟨hq, hp, fun γ hγ ↦ ?_, fun γ hγ hgood ↦ ?_⟩
    · obtain ⟨y, hy⟩ := mem_dom.mp hγ
      rcases ZFSet.mem_insert_iff.mp (ZFSet.pair_mem_prod.mp
        (((mem_fsDomain hαM).mp hp).2.1 hy)).1 with rfl | hγβ
      · exact mem_dom.mpr ⟨∅, ZFSet.mem_insert _ _⟩
      · obtain ⟨z, hz⟩ := mem_dom.mp (hd (mem_dom.mpr
          ⟨y, mem_restrict.mpr ⟨hy, γ, hγβ, y, rfl⟩⟩))
        exact mem_dom.mpr ⟨z, (mem_restrict.mp hz).1⟩
    · obtain ⟨y, hy⟩ := mem_dom.mp hγ
      rcases ZFSet.mem_insert_iff.mp (ZFSet.pair_mem_prod.mp
        (((mem_fsDomain hαM).mp hp).2.1 hy)).1 with rfl | hγβ
      · exact (hg hgood).elim
      · have hy' := mem_restrict.mpr ⟨hy, γ, hγβ, y, rfl⟩
        have hγd := mem_dom.mpr ⟨y, hy'⟩
        obtain ⟨z, hz⟩ := mem_dom.mp (hd hγd)
        have h1 := hc γ hγd hgood
        rwa [restrict_restrict_of_subset ((isOrdinal_aleph2In.mem hβ).isTransitive _ hγβ),
          apply_eq_of_mem (isFunction_restrict hqf) hz,
          apply_eq_of_mem (isFunction_restrict hpf) hy',
          ← apply_eq_of_mem hqf (mem_restrict.mp hz).1, ← apply_eq_of_mem hpf hy] at h1

include hb hbf in
/-- A limit stage is filling if all earlier stages are. -/
private theorem fillsRel_limit (hf : IsFunction f)
    (hα : α ∈ insert (aleph2In M) (aleph2In M)) (h0 : α ≠ ∅) (hl : ∀ β ∈ α, insert β β ∈ α)
    (ih : ∀ β ∈ α, FillsRel M (aleph1In M) f (fsDomain M β) (fsIterLe M book β)) :
    FillsRel M (aleph1In M) f (fsDomain M α) (fsIterLe M book α) := by
  intro W hW hWs hu k hk
  obtain ⟨hαM, hαo, hαs⟩ := stage_facts hα
  have hP := fsDomain_mem (M := M) hαM
  have h1 := aleph1In_mem (M := M)
  -- choose a condition with index above `γ` for each countable `γ`
  obtain ⟨g, hg, hgf, hgs⟩ := Singular.select_rel h1 hW
    (R := fun γ x ↦ ∃ ξ ∈ aleph1In M, ∃ p ∈ fsDomain M α, x = ZFSet.pair ξ p ∧ γ ∈ ξ)
    ((DefinablePred.bex_const trans h1 (DefinablePred.bex_const trans hP
      ((PureDelta0.isPair 1 0 3).and (PureDelta0.mem 2 1)).toDefinablePred)).of_iff
      fun _ _ ↦ Iff.rfl) fun γ hγ ↦ by
      obtain ⟨ξ, hξ, p, hp, hγξ, h⟩ := hu γ hγ
      exact ⟨_, h, ξ, hξ, p, hp, rfl, hγξ⟩
  have hgi := isFunction_of_isFunc hgf
  obtain ⟨d, hdM, hdf, hds⟩ := Singular.select_rel h1 (nsvFinSubsetsIn_mem hαM)
    (R := fun γ s ↦ ∃ x ∈ W, ZFSet.pair γ x ∈ g ∧ ∃ ξ ∈ aleph1In M, ∃ p ∈ fsDomain M α,
      x = ZFSet.pair ξ p ∧ dom p = s)
    ((DefinablePred.bex_const trans hW
      ((Delta0Pred.pair_mem_const trans nonempty hg 1 0).toDefinable.and
      (DefinablePred.bex_const trans h1 (DefinablePred.bex_const trans hP
        ((PureDelta0.isPair 1 0 2).and (pureDelta0_dom_eq 0 4)).toDefinablePred)))).of_iff
      fun _ _ ↦ Iff.rfl) fun γ hγ ↦ by
      obtain ⟨x, hx, -⟩ := hgf.2 γ hγ
      obtain ⟨ξ, hξ, p, hp, rfl, -⟩ := hgs _ _ hx
      obtain ⟨hpM, hps, -, hpn⟩ := (mem_fsDomain hαM).mp hp
      exact ⟨dom p, (mem_nsvFinSubsetsIn hαM).mpr ⟨dom_mem hpM, fun δ hδ ↦ by
        obtain ⟨y, hy⟩ := mem_dom.mp hδ
        exact (ZFSet.pair_mem_prod.mp (hps hy)).1, hpn⟩, _,
        (ZFSet.pair_mem_prod.mp (hgf.1 hx)).2, hx, ξ, hξ, p, hp, rfl, rfl⟩
  have hdi := isFunction_of_isFunc hdf
  have hda {γ ξ p : ZFSet.{u}} (h : ZFSet.pair γ (ZFSet.pair ξ p) ∈ g) : apply d γ = dom p := by
    have hγ := (ZFSet.pair_mem_prod.mp (hgf.1 h)).1
    obtain ⟨x, -, hx, ξ', -, p', -, rfl, he⟩ := hds _ _
      (pair_apply_mem hdi ((dom_eq_of_isFunc hdf).symm ▸ hγ))
    obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp (hgi.2 _ _ _ hx h)
    exact he.symm
  obtain ⟨U, hU, hUs, hUc, r₀, hr₀, hr₀f, hr₀s, hΔ⟩ :=
    exists_uncountable_delta_subset h1 hαM hdM not_isCountableIn_aleph1In hdf
  obtain ⟨β, hβ, hrβ⟩ := b3_exists_bound_fin_limit hαo h0 hl hr₀ hr₀s hr₀f
  have hβM := trans hαM hβ
  have hβs : β ⊆ α := hαo.isTransitive _ hβ
  let R (ξ q : ZFSet.{u}) := ∃ γ ∈ U, ∃ x ∈ W, ZFSet.pair γ x ∈ g ∧ ∃ p ∈ fsDomain M α,
    x = ZFSet.pair ξ p ∧ q = restrict p β
  have hR : Definable2 M R := by
    refine (DefinablePred.bex_const trans hU (DefinablePred.bex_const trans hW
      ((Delta0Pred.pair_mem_const trans nonempty hg 1 0).toDefinable.and
      (DefinablePred.bex_const trans hP ((PureDelta0.isPair 3 0 1).toDefinablePred.and
        (definable_eq_restrict hβM 4 0)))))).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨n, hn, hkn, r, hr, hv⟩ := ih β hβ _ (pairSep_mem hR h1 (fsDomain_mem hβM))
    pairSep_subset (fun γ hγ ↦ by
      obtain ⟨δ, hδ, hγδ⟩ := exists_mem_of_not_countable hU hUs hUc hγ
      obtain ⟨x, hx, -⟩ := hgf.2 δ (hUs hδ)
      obtain ⟨ξ, hξ, p, hp, rfl, hδξ⟩ := hgs _ _ hx
      have hq := restrict_mem_fsDomain hαM hβM hβs hp
      exact ⟨ξ, hξ, _, hq, (isOrdinal_aleph1In.mem hξ).isTransitive _ hδξ hγδ,
        pair_mem_pairSep.mpr ⟨hξ, hq, δ, hδ, _, (ZFSet.pair_mem_prod.mp (hgf.1 hx)).2, hx, p, hp,
          rfl, rfl⟩⟩) k hk
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
  have hv' : ∀ v ∈ zfNat.{u} m, ∃ γ ξ p, γ ∈ U ∧ ZFSet.pair γ (ZFSet.pair ξ p) ∈ g ∧
      p ∈ fsDomain M α ∧ ξ ∈ aleph1In M ∧ Val f ξ (zfNat m) v ∧
      ZFSet.pair r (restrict p β) ∈ fsIterLe M book β := fun v hvm ↦ by
    obtain ⟨ξ, hξ, q, hq, hW', hval, hrq⟩ := hv v hvm
    obtain ⟨-, -, γ, hγ, x, -, hx, p, hp, rfl, rfl⟩ := pair_mem_pairSep.mp hW'
    exact ⟨γ, ξ, p, hγ, hx, hp, hξ, hval, hrq⟩
  choose! c x p hc hg' hp hx hval hrp using hv'
  obtain ⟨q, hq, -, -, hqp⟩ := fsIter_exists_common hb hbf hα hβ hr m hp
    (fun v hvm v' hvm' hne ↦ by
      rw [← hda (hg' v hvm), ← hda (hg' v' hvm'), hΔ _ (hc v hvm) _ (hc v' hvm') fun he ↦ hne ?_]
      · exact hrβ
      have h2 := hg' v' hvm'
      rw [← he] at h2
      obtain ⟨he, -⟩ := ZFSet.pair_inj.mp (hgi.2 _ _ _ (hg' v hvm) h2)
      have h3 := hval v' hvm'
      rw [← he] at h3
      exact hf.2 _ _ _ (hval v hvm) h3) hrp
  exact ⟨_, hn, hkn, q, hq, fun v hvm ↦ ⟨x v, hx v hvm, p v, hp v hvm,
    (ZFSet.pair_mem_prod.mp (hgf.1 (hg' v hvm))).2, hval v hvm, hqp v hvm⟩⟩

include hb hbf in
/-- If every admissible iterand makes a filling two-step iteration then all stages of the
finite-support iteration are filling. -/
theorem fillsRel_fsIter (hf : IsFunction f) (h : Fills M (aleph1In M) f)
    (hs : ∀ β ∈ aleph2In M, FSStageGood M β (fsIterLe M book β) (apply book β) →
      StageFills M f β (fsIterLe M book β) (apply book β)) :
    ∀ α ∈ insert (aleph2In M) (aleph2In M),
      FillsRel M (aleph1In M) f (fsDomain M α) (fsIterLe M book α) := by
  intro α
  induction α using ZFSet.inductionOn with
  | _ α ih =>
    intro hα
    obtain ⟨hαM, hαo, hαs⟩ := stage_facts hα
    by_cases h0 : α = ∅
    · subst h0
      exact fillsRel_zero hb hbf hα h
    by_cases hl : ∀ β ∈ α, insert β β ∈ α
    · exact fillsRel_limit hb hbf hf hα h0 hl fun β hβ ↦ ih β hβ (stage_mem hα hβ)
    push Not at hl
    obtain ⟨β, hβ, hβα⟩ := hl
    have hβ2 := hαs hβ
    have hs2 : insert β β ∈ aleph2In M := succ_mem_aleph2In hβ2
    have he : α = insert β β := by
      rcases (isOrdinal_aleph2In.mem hs2).mem_trichotomous hαo with h | h | h
      · exact (hβα h).elim
      · exact h.symm
      · rcases ZFSet.mem_insert_iff.mp h with h | h
        · exact (ZFSet.mem_irrefl β (h ▸ hβ)).elim
        · exact (ZFSet.mem_irrefl α (hαo.isTransitive _ hβ h)).elim
    subst he
    exact fillsRel_succ hb hbf hβ2 (ih β hβ (stage_mem hα hβ)) (hs β hβ2)

end Filling

end TopologyByExample.Forcing
