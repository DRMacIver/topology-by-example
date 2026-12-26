/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.KurepaPairs
import TopologyByExample.Forcing.LindelofCones.Syntax

/-!
# Jensen's guessing of sets together with clubs: the theorem

If every set is constructible, then each countable ordinal `δ` has a countable family of pairs of
subsets such that every subset `D` of `ω₁` has a club `C` for which the pair of `D ∩ δ` and `C ∩ δ`
belongs to the family of `δ` whenever `δ` is in `C`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.KurepaPairs

open Forcing Set Order
open scoped Cardinal

variable {lam : Ordinal.{0}} {D : Set OmegaOne}

theorem countable_coe {x : ZFSet.{0}} (h : ZFSet.card x ≤ ℵ₀) :
    {y : ZFSet.{0} | y ∈ x}.Countable := by
  rw [← Cardinal.le_aleph0_iff_set_countable]
  change #x ≤ ℵ₀
  rw [ZFSet.cardinalMk_coe_sort]
  simpa only [Cardinal.lift_aleph0] using Cardinal.lift_le.{1}.mpr h

theorem card_le_of_countable {x : ZFSet.{0}} (h : {y : ZFSet.{0} | y ∈ x}.Countable) :
    ZFSet.card x ≤ ℵ₀ := by
  rw [← Cardinal.le_aleph0_iff_set_countable] at h
  change #x ≤ ℵ₀ at h
  rw [ZFSet.cardinalMk_coe_sort] at h
  exact Cardinal.lift_le.{1}.mp (by simpa only [Cardinal.lift_aleph0] using h)

theorem countable_ord (a : OmegaOne) : {y : ZFSet.{0} | y ∈ ord a}.Countable := by
  refine ((OmegaOne.countable_Iio a).image ord).mono fun y hy ↦ ?_
  obtain ⟨b, hb, rfl⟩ := exists_ord_of_mem hy
  exact ⟨b, hb, rfl⟩

theorem isCardinalIn_omega : IsCardinalIn (univ : Set ZFSet.{0}) ZFSet.omega :=
  isCardinalIn_alephNatIn 0

/-- A countable subset of a level is contained in a countable elementary subset. -/
theorem exists_countable_elem (hL : SatisfiesAxLProp (univ : Set ZFSet.{0})) {X : ZFSet.{0}}
    (hX : X ⊆ lStage lam) (hc : {y | y ∈ X}.Countable) :
    ∃ K, Elem K {x | x ∈ lStage lam} ∧ {y | y ∈ X} ⊆ K ∧ K.Countable := by
  have hWO := isStrictWellOrder_lOrder lam
  refine ⟨{y | y ∈ skolemHull (lStage lam) (lOrder lam) X},
    ⟨fun y hy ↦ skolemHull_subset_ambient hy, fun φ ρ hρ ↦ skolemHull_realize_iff hWO φ ρ hρ⟩,
    fun y hy ↦ skolemHull_subset_base hX hy, ?_⟩
  refine countable_coe ?_
  have h := hasInjectionIn_skolemHull (M := univ) hL (mem_univ (lStage lam)) (mem_univ (lOrder lam))
    (mem_univ X) hX hWO (mem_univ ZFSet.omega) isCardinalIn_omega (fun _ h ↦ h)
    (hasInjectionIn_univ_iff.mpr ((card_le_of_countable hc).trans_eq card_omega.symm))
  exact (hasInjectionIn_univ_iff.mp h).trans_eq card_omega

/-- The traces form a club. -/
theorem isClub_trace (hL : SatisfiesAxLProp (univ : Set ZFSet.{0}))
    (hp : ∀ i, params D i ∈ lStage lam) : IsClub {a | Trace {x | x ∈ lStage lam} (params D) a} := by
  constructor
  · intro d hd hne _ a ha
    by_cases had : a ∈ d
    · exact hd had
    have hlt {b : OmegaOne} (hb : b < a) : ∃ x ∈ d, b < x ∧ x ≤ a := by
      obtain ⟨x, hx, hbx⟩ := (lt_isLUB_iff ha).mp hb
      exact ⟨x, hx, hbx, ha.1 hx⟩
    refine ⟨⟨fun hmin ↦ ?_, fun b hb ↦ ?_⟩, fun b hb ↦ ?_⟩
    · obtain ⟨x, hx⟩ := hne
      exact had ((ha.1 hx).antisymm (hmin (ha.1 hx)) ▸ hx)
    · obtain ⟨x, hx, hbx, hxa⟩ := hlt hb.lt
      exact had ((hxa.eq_of_not_lt fun h ↦ hb.2 hbx h) ▸ hx)
    · obtain ⟨x, hx, hbx, hxa⟩ := hlt hb
      obtain ⟨K, h1, h2, h3, h4⟩ := (hd hx).2 b hbx
      exact ⟨K, h1, h2, h3, fun c hc hcK ↦ (h4 c hc hcK).trans_le hxa⟩
  · intro x
    have hstep (b : OmegaOne) : ∃ e, b < e ∧ ∃ K, Elem K {x | x ∈ lStage lam} ∧
        (∀ i, params D i ∈ K) ∧ (∀ c ≤ b, ord c ∈ K) ∧ ∀ c, ord c ∈ K → c < e := by
      let X : ZFSet.{0} := insert (params D 0) (insert (params D 1) (insert (params D 2)
        (insert (params D 3) (insert (params D 4) (ord (succ b))))))
      have hXmem (y : ZFSet.{0}) : y ∈ X ↔ (∃ i, y = params D i) ∨ y ∈ ord (succ b) := by
        have h5 : (∃ i, y = params D i) ↔ y = params D 0 ∨ y = params D 1 ∨ y = params D 2 ∨
            y = params D 3 ∨ y = params D 4 := by
          constructor
          · rintro ⟨i, rfl⟩
            fin_cases i <;> tauto
          · rintro (h | h | h | h | h) <;> exact ⟨_, h⟩
        simp only [X, ZFSet.mem_insert_iff, h5, or_assoc]
      have hT := isTransitive_lStage lam
      obtain ⟨K, h1, h2, h3⟩ := exists_countable_elem (lam := lam) hL (X := X) (fun y hy ↦ by
        rcases (hXmem y).mp hy with ⟨i, rfl⟩ | hy
        · exact hp i
        · obtain ⟨c, -, rfl⟩ := exists_ord_of_mem hy
          exact hT _ (hp 1) (ord_mem_aleph c)) (by
        refine ((finite_range (params D)).countable.union (countable_ord (succ b))).mono ?_
        intro y hy
        exact ((hXmem y).mp hy).imp (fun ⟨i, hi⟩ ↦ ⟨i, hi.symm⟩) id)
      have hinj : Function.Injective ord := fun a c h ↦
        spaceOmegaOneIso.injective (Subtype.ext h)
      obtain ⟨e, he⟩ := OmegaOne.bddAbove_of_countable ((h3.preimage hinj).insert b)
      refine ⟨succ e, (he (mem_insert _ _)).trans_lt (lt_succ e), K, h1,
        fun i ↦ h2 ((hXmem _).mpr (.inl ⟨i, rfl⟩)), fun c hc ↦ h2 ((hXmem _).mpr (.inr ?_)),
        fun c hc ↦ (he (mem_insert_of_mem _ hc)).trans_lt (lt_succ e)⟩
      exact ord_mem_iff.mpr (hc.trans_lt (lt_succ b))
    choose e he K h1 h2 h3 h4 using hstep
    let y (n : ℕ) : OmegaOne := e^[n] x
    have hy (n : ℕ) : y (n + 1) = e (y n) := Function.iterate_succ_apply' e n x
    have hbdd : BddAbove (range y) := OmegaOne.bddAbove_of_countable (countable_range y)
    have hlub : IsLUB (range y) (⨆ n, y n) := isLUB_ciSup hbdd
    have hlt {b : OmegaOne} (hb : b < ⨆ n, y n) : ∃ n, b < y n := by
      obtain ⟨_, ⟨n, rfl⟩, h⟩ := (lt_isLUB_iff hlub).mp hb
      exact ⟨n, h⟩
    have hle (n : ℕ) : y n < ⨆ n, y n := ((he (y n)).trans_eq (hy n).symm).trans_le
      (hlub.1 (mem_range_self _))
    refine ⟨⨆ n, y n, ⟨⟨fun h ↦ ?_, fun b hb ↦ ?_⟩, fun b hb ↦ ?_⟩, (hle 0).le⟩
    · exact h.not_lt (hle 0)
    · obtain ⟨n, hn⟩ := hlt hb.lt
      exact hb.2 hn (hle n)
    · obtain ⟨n, hn⟩ := hlt hb
      refine ⟨K (y n), h1 _, h2 _, fun c hc ↦ h3 _ c (hc.trans hn.le), fun c _ hc ↦ ?_⟩
      exact ((h4 _ c hc).trans_eq (hy n).symm).trans (hle (n + 1))

/-- An isomorphism of an elementary subset with a transitive class preserves bounded notions. -/
theorem pure_iff {N H : Set ZFSet.{0}} (hN : IsTransitiveClass N) (hH : Elem H N)
    {π : ZFSet.{0} → ZFSet.{0}} (hi : InjOn π H) (hm : ∀ x ∈ H, ∀ y ∈ H, π x ∈ π y ↔ x ∈ y)
    (hT : IsTransitiveClass (π '' H)) {P : (ℕ → ZFSet.{0}) → Prop} (hP : PureDelta0 P)
    {ρ : ℕ → ZFSet.{0}} (hρ : ∀ i, ρ i ∈ H) : P (π ∘ ρ) ↔ P ρ := by
  obtain ⟨φ, -, hφ⟩ := hP.exists_formula
  rw [← hφ _ hT (π ∘ ρ) fun i ↦ mem_image_of_mem π (hρ i), realize_image hi hm subset_rfl φ ρ hρ,
    hH.2 φ ρ hρ, hφ N hN ρ fun i ↦ hH.1 (hρ i)]

/-- The guessing principle under the axiom of constructibility. -/
theorem exists_pairs (hAx : Satisfies (univ : Set ZFSet.{0}) axL.{0}) :
    ∃ A : OmegaOne → Set (Set OmegaOne × Set OmegaOne), (∀ δ, (A δ).Countable) ∧
      ∀ D : Set OmegaOne, ∃ C, IsClub C ∧ ∀ δ ∈ C, (D ∩ Iio δ, C ∩ Iio δ) ∈ A δ := by
  have hL : SatisfiesAxLProp (univ : Set ZFSet.{0}) :=
    (satisfies_axL_iff (fun _ _ _ _ ↦ trivial) trivial).mp hAx
  choose γ hγ hγδ f hf hfi using fun δ : OmegaOne ↦
    exists_stage_injection_omega (M := univ) hL (ord_mem_aleph δ)
  let S (δ : OmegaOne) : Set (ZFSet.{0} × (Fin 5 → ZFSet.{0})) :=
    {y | y ∈ γ δ} ×ˢ univ.pi fun _ ↦ {y | y ∈ lStage (γ δ).rank}
  let F (δ : OmegaOne) (q : ZFSet.{0} × (Fin 5 → ZFSet.{0})) : Set OmegaOne × Set OmegaOne :=
    ({a | ord a ∈ q.2 0}, {a | Trace {z | z ∈ lStage q.1.rank} q.2 a} ∩ Iio δ)
  refine ⟨fun δ ↦ F δ '' S δ, fun δ ↦ Countable.image ?_ _, fun D ↦ ?_⟩
  · obtain ⟨g, hg⟩ := exists_ord (hγ δ)
    have h1 : {y | y ∈ γ δ}.Countable := hg ▸ countable_ord g
    refine h1.prod (countable_univ_pi fun _ ↦ countable_coe ?_)
    have h := hasInjectionIn_lStage_card (M := univ) hL (mem_univ ZFSet.omega) isCardinalIn_omega
      (fun _ h ↦ h) (mem_univ (γ δ)) ((isOrdinal_aleph1In (M := univ)).mem (hγ δ))
      (hasInjectionIn_univ_iff.mpr ((card_le_of_countable h1).trans_eq card_omega.symm))
    exact (hasInjectionIn_univ_iff.mp h).trans_eq card_omega
  -- a level containing the parameters
  obtain ⟨-, -, -, -, -, hV⟩ := condensation_class (T := univ) (fun _ _ _ _ ↦ trivial) hL
  obtain ⟨β₁, -, hβ₁⟩ := (hV (codeSpaceClub D)).mp trivial
  obtain ⟨β₂, -, hβ₂⟩ := (hV (aleph1In univ)).mp trivial
  let β₀ := max (max β₁ β₂) Ordinal.omega0
  let lam := β₀ + Ordinal.omega0
  have hβ₀ : β₀ < lam := lt_add_of_pos_right _ Ordinal.omega0_pos
  have hW : Ordinal.omega0 < lam := (le_max_right _ _).trans_lt hβ₀
  have hLim : IsSuccLimit lam := Ordinal.isSuccLimit_add _ Ordinal.isSuccLimit_omega0
  have hns (β : Ordinal.{0}) : lam ≠ succ β := fun h ↦ hLim.isSuccPrelimit β (h ▸ covBy_succ β)
  have hN : IsTransitiveClass {x | x ∈ lStage lam} := fun _ _ ha hb ↦
    isTransitive_lStage lam _ ha hb
  obtain ⟨h1, h2, -, h3, -, -⟩ := condensation_class hN (satisfiesAxLProp_lStage_limit hW hns)
  have hp : ∀ i, params D i ∈ lStage lam := by
    intro i
    fin_cases i
    · exact lStage_mono (((le_max_left _ _).trans (le_max_left _ _)).trans hβ₀.le) hβ₁
    · exact lStage_mono (((le_max_right _ _).trans (le_max_left _ _)).trans hβ₀.le) hβ₂
    · exact h1
    · exact h2
    · exact h3
  refine ⟨_, isClub_trace hL hp, fun δ hδ ↦ ?_⟩
  obtain ⟨H, hH, hpH, hc⟩ := Trace.exists_elem hLim hW hδ
  have hExt := hH.isExtensionalIn hN
  let π := mostowskiCollapse H
  have hi : InjOn π H := mostowskiCollapse_injOn hExt
  have hm : ∀ x ∈ H, ∀ y ∈ H, π x ∈ π y ↔ x ∈ y := fun x hx y _ ↦ mostowskiCollapse_mem_iff hExt hx
  have hT : IsTransitiveClass (π '' H) := isTransitiveClass_mostowskiCollapse_image H
  obtain ⟨β, -, -, hβ⟩ := condensation_mostowski (B := lStage lam) (fun x hx ↦ hH.1 hx) hExt
    ⟨_, hpH 0⟩ (by
      have h := satisfies_axL_lStage_limit hW hns
      rw [← realize_of_isSentence isSentence_axL fun _ ↦ params D 0] at h ⊢
      exact (hH.2 _ _ fun _ ↦ hpH 0).mpr h)
  change π '' H = _ at hβ
  have hπ : ∀ c < δ, π (ord c) = ord c := by
    intro c
    induction c using WellFoundedLT.induction with
    | ind c ih =>
    intro hcδ
    ext z
    rw [mem_mostowskiCollapse]
    constructor
    · rintro ⟨y, -, hy, rfl⟩
      obtain ⟨d, hd, rfl⟩ := exists_ord_of_mem hy
      rw [show mostowskiCollapse H (ord d) = ord d from ih d hd (hd.trans hcδ)]
      exact hy
    · intro hz
      obtain ⟨d, hd, rfl⟩ := exists_ord_of_mem hz
      exact ⟨_, (hc d).mpr (hd.trans hcδ), hz, ih d hd (hd.trans hcδ)⟩
  have hπ1 : π (aleph1In univ) = ord δ := by
    ext z
    rw [mem_mostowskiCollapse]
    constructor
    · rintro ⟨y, hyH, hy, rfl⟩
      obtain ⟨d, rfl⟩ := exists_ord hy
      have hd := (hc d).mp hyH
      rw [show mostowskiCollapse H (ord d) = ord d from hπ d hd]
      exact ord_mem_iff.mpr hd
    · intro hz
      obtain ⟨d, hd, rfl⟩ := exists_ord_of_mem hz
      exact ⟨_, (hc d).mpr hd, ord_mem_aleph d, hπ d hd⟩
  have hπω : π ZFSet.omega = ZFSet.omega :=
    (pure_iff hN hH hi hm hT (PureDelta0.isOmega 0) (ρ := fun _ ↦ ZFSet.omega) fun _ ↦ hpH 2).mpr
      rfl
  -- the level is smaller than one in which `δ` is countable
  have hβγ : β < (γ δ).rank := by
    by_contra! hle
    obtain ⟨g, hg, hgf⟩ : f δ ∈ π '' H := hβ ▸ lStage_mono hle (hf δ)
    let ρ : ℕ → ZFSet.{0} := fun n ↦
      if n = 0 then aleph1In univ else if n = 1 then ZFSet.omega else g
    have hρ (n : ℕ) : ρ n ∈ H := by
      simp only [ρ]
      split_ifs
      exacts [hpH 1, hpH 2, hg]
    have h := (pure_iff hN hH hi hm hT (PureDelta0.isInjection 0 1 2) hρ).mp (by
      change IsInjection (π (aleph1In univ)) (π ZFSet.omega) (π g)
      rw [hπ1, hπω, hgf]
      exact hfi δ)
    exact not_hasInjectionIn_cardSuccIn (M := univ) (mem_univ ZFSet.omega) ⟨g, mem_univ g, h⟩
  refine ⟨(β.toZFSet, π ∘ params D), ⟨?_, fun i _ ↦ ?_⟩, Prod.ext ?_ ?_⟩
  · have ho := (isOrdinal_aleph1In (M := univ)).mem (hγ δ)
    change β.toZFSet ∈ γ δ
    rw [← ho.toZFSet_rank_eq]
    exact Ordinal.toZFSet_mem_toZFSet_iff.mpr hβγ
  · refine lStage_mono hβγ.le ?_
    have h : π (params D i) ∈ π '' H := mem_image_of_mem π (hpH i)
    rw [hβ] at h
    exact h
  · ext a
    change ord a ∈ π (codeSpaceClub D) ↔ _
    rw [mem_mostowskiCollapse]
    constructor
    · rintro ⟨y, hyH, hy, he⟩
      obtain ⟨d, rfl⟩ := exists_ord (codeSpaceClub_subset_aleph1In D hy)
      have hd := (hc d).mp hyH
      change π (ord d) = _ at he
      rw [hπ d hd] at he
      obtain rfl : d = a := spaceOmegaOneIso.injective (Subtype.ext he)
      exact ⟨spaceOmegaOneIso_mem_codeSpaceClub_iff.mp hy, hd⟩
    · rintro ⟨haD, had⟩
      exact ⟨_, (hc a).mpr had, spaceOmegaOneIso_mem_codeSpaceClub_iff.mpr haD, hπ a had⟩
  · ext a
    refine and_congr_left fun had ↦ ?_
    change Trace {z | z ∈ lStage β.toZFSet.rank} (π ∘ params D) a ↔ _
    rw [Ordinal.rank_toZFSet, ← hβ]
    exact trace_collapse_iff hLim hW hH hpH hc hi hm hπ had

end TopologyByExample.OpenProblems.Resolved.KurepaPairs
