/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Cardinality
public import TopologyByExample.Forcing.Combinatorics.ClubRegular
public import TopologyByExample.Forcing.Constructible.CondensationLemma
public import TopologyByExample.Forcing.Submodels.SkolemHullSize

/-!
# Clubs of closure points of Skolem hulls

For a regular uncountable cardinal `κ` in a transitive model of the axiom of constructibility and
finitely many parameters in a level, the ordinals `α < κ` such that the Skolem hull of `α` and the
parameters meets `κ` exactly in `α` form a club.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Helper: adding 5 parameters to an infinite ordinal `α ∈ M` does not increase its cardinality
inside `M`. -/
theorem hasInjectionIn_insert5 {x₁ x₂ x₃ x₄ x₅ α : ZFSet.{u}}
    (hx₁ : x₁ ∈ M) (hx₂ : x₂ ∈ M) (hx₃ : x₃ ∈ M) (hx₄ : x₄ ∈ M) (hx₅ : x₅ ∈ M)
    (hαM : α ∈ M) (hWα : ZFSet.omega.{u} ⊆ α) :
    HasInjectionIn M (insert x₁ (insert x₂ (insert x₃ (insert x₄ (insert x₅ α))))) α := by
  have h5M := TransitiveModel.insert_mem hx₅ hαM
  have h4M := TransitiveModel.insert_mem hx₄ h5M
  have h3M := TransitiveModel.insert_mem hx₃ h4M
  have h2M := TransitiveModel.insert_mem hx₂ h3M
  have h1M := TransitiveModel.insert_mem hx₁ h2M
  have h5 : HasInjectionIn M (insert x₅ α) α := hasInjectionIn_insert_card hαM hWα hx₅
  have h4 : HasInjectionIn M (insert x₄ (insert x₅ α)) (insert x₅ α) :=
    hasInjectionIn_insert_card h5M (fun z hz => ZFSet.mem_insert_of_mem _ (hWα hz)) hx₄
  have h3 : HasInjectionIn M (insert x₃ (insert x₄ (insert x₅ α))) (insert x₄ (insert x₅ α)) :=
    hasInjectionIn_insert_card h4M
      (fun z hz => ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ (hWα hz))) hx₃
  have h2 : HasInjectionIn M (insert x₂ (insert x₃ (insert x₄ (insert x₅ α))))
      (insert x₃ (insert x₄ (insert x₅ α))) :=
    hasInjectionIn_insert_card h3M
      (fun z hz => ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
        (ZFSet.mem_insert_of_mem _ (hWα hz)))) hx₂
  have h1 : HasInjectionIn M (insert x₁ (insert x₂ (insert x₃ (insert x₄ (insert x₅ α)))))
      (insert x₂ (insert x₃ (insert x₄ (insert x₅ α)))) :=
    hasInjectionIn_insert_card h2M
      (fun z hz => ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
        (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ (hWα hz))))) hx₁
  exact hasInjectionIn_trans h1M h2M hαM h1
    (hasInjectionIn_trans h2M h3M hαM h2
      (hasInjectionIn_trans h3M h4M hαM h3
        (hasInjectionIn_trans h4M h5M hαM h4 h5)))

/-- Helper: definability of `hull α = skolemHull (lStage lam) (lOrder lam) (insert5 α)` and
membership of the Skolem-hull club `E ⊆ κ` in `M`. -/
private theorem diamondStat_skolemClub_mem (hProp : SatisfiesAxLProp M)
    {lam : Ordinal.{u}} (hLamM : lam.toZFSet ∈ M)
    {κ x₁ x₂ x₃ x₄ x₅ : ZFSet.{u}} (hκM : κ ∈ M)
    (hx₁L : x₁ ∈ lStage lam) (hx₂L : x₂ ∈ lStage lam) (hx₃L : x₃ ∈ lStage lam)
    (hx₄L : x₄ ∈ lStage lam) (hx₅L : x₅ ∈ lStage lam) (hκL : κ ∈ lStage lam)
    (hκOrd : ZFSet.IsOrdinal κ) :
    let base (α : ZFSet.{u}) : ZFSet.{u} :=
      insert x₁ (insert x₂ (insert x₃ (insert x₄ (insert x₅ α))))
    let hull (α : ZFSet.{u}) : ZFSet.{u} := skolemHull (lStage lam) (lOrder lam) (base α)
    (∀ α ∈ κ, base α ⊆ lStage lam) ∧
    Definable2 M (fun α H => base α ⊆ lStage lam ∧ H = hull α) ∧
    ZFSet.sep (fun α => α ≠ ∅ ∧ ZFSet.omega.{u} ∈ α ∧
      ∀ ξ ∈ κ, ξ ∈ hull α ↔ ξ ∈ α) κ ∈ M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hStageM : lStage lam ∈ M :=
    ((condensation_class hT hProp).2.2.2.2.1 lam hLamM).2.1
  have hOrdM : lOrder lam ∈ M :=
    ((condensation_class hT hProp).2.2.2.2.1 lam hLamM).2.2
  have hx₁M : x₁ ∈ M := hT hStageM hx₁L
  have hx₂M : x₂ ∈ M := hT hStageM hx₂L
  have hx₃M : x₃ ∈ M := hT hStageM hx₃L
  have hx₄M : x₄ ∈ M := hT hStageM hx₄L
  have hx₅M : x₅ ∈ M := hT hStageM hx₅L
  let base (α : ZFSet.{u}) : ZFSet.{u} :=
    insert x₁ (insert x₂ (insert x₃ (insert x₄ (insert x₅ α))))
  let hull (α : ZFSet.{u}) : ZFSet.{u} := skolemHull (lStage lam) (lOrder lam) (base α)
  have hBaseSub : ∀ α ∈ κ, base α ⊆ lStage lam := fun α hα z hz => by
    simp only [base, ZFSet.mem_insert_iff] at hz
    rcases hz with rfl | rfl | rfl | rfl | rfl | hzα
    · exact hx₁L
    · exact hx₂L
    · exact hx₃L
    · exact hx₄L
    · exact hx₅L
    · exact isTransitive_lStage lam κ hκL (hκOrd.isTransitive _ hα hzα)
  have hInsDef : Definable2 M (fun α Y => Y = base α) := by
    -- `0=α, 1=Y, 2=x₁, 3=x₂, 4=x₃, 5=x₄, 6=x₅`
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∀ z ∈ ρ 1, z = ρ 2 ∨ z = ρ 3 ∨ z = ρ 4 ∨ z = ρ 5 ∨ z = ρ 6 ∨ z ∈ ρ 0) ∧
        ρ 2 ∈ ρ 1 ∧ ρ 3 ∈ ρ 1 ∧ ρ 4 ∈ ρ 1 ∧ ρ 5 ∈ ρ 1 ∧ ρ 6 ∈ ρ 1 ∧
        ∀ z ∈ ρ 0, z ∈ ρ 1) :=
      (PureDelta0.ball 1 ((PureDelta0.eq 0 3).or ((PureDelta0.eq 0 4).or ((PureDelta0.eq 0 5).or
        ((PureDelta0.eq 0 6).or ((PureDelta0.eq 0 7).or (PureDelta0.mem 0 1))))))).and
      ((PureDelta0.mem 2 1).and ((PureDelta0.mem 3 1).and ((PureDelta0.mem 4 1).and
        ((PureDelta0.mem 5 1).and ((PureDelta0.mem 6 1).and
          (PureDelta0.ball 0 (PureDelta0.mem 0 2)))))))
    refine (hRaw.toDefinable2 (M := M) [x₁, x₂, x₃, x₄, x₅] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)).of_iff fun ρ _ => ?_
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    constructor
    · rintro ⟨h1, h2, h3, h4, h5, h6, h7⟩; ext z; simp only [base, ZFSet.mem_insert_iff]
      exact ⟨fun hz => h1 z hz, fun h => by
        rcases h with rfl | rfl | rfl | rfl | rfl | hz <;>
          first | exact h2 | exact h3 | exact h4 | exact h5 | exact h6 | exact h7 z hz⟩
    · intro hEq; rw [hEq]
      exact ⟨fun z hz => by simpa only [base, ZFSet.mem_insert_iff] using hz,
        ZFSet.mem_insert _ _,
        ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _),
        ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)),
        ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
          (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))),
        ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
          (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)))),
        fun z hz => ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
          (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
            (ZFSet.mem_insert_of_mem _ hz))))⟩
  have hSkDef := definable2_subset_and_skolemHull hStageM hOrdM
  have hHullDef : Definable2 M (fun α H => base α ⊆ lStage lam ∧ H = hull α) := by
    have hEx : DefinablePred M (fun ρ => ∃ Y ∈ M, Y = base (ρ 0) ∧
        (Y ⊆ lStage lam ∧ ρ 1 = skolemHull (lStage lam) (lOrder lam) Y)) :=
      DefinablePred.ex ((hInsDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
        (hSkDef.reindex (fun | 0 => 0 | 1 => 2 | n => n)))
    refine hEx.of_iff fun ρ hρ =>
      ⟨fun ⟨Y, _, hYeq, hSub, hHeq⟩ => by subst hYeq; exact ⟨hSub, hHeq⟩,
      fun ⟨hSub, hHeq⟩ => ⟨base (ρ 0), TransitiveModel.insert_mem hx₁M (TransitiveModel.insert_mem
        hx₂M (TransitiveModel.insert_mem hx₃M (TransitiveModel.insert_mem hx₄M
          (TransitiveModel.insert_mem hx₅M (hρ 0))))), rfl, hSub, hHeq⟩⟩
  have hEM : ZFSet.sep (fun α => α ≠ ∅ ∧ ZFSet.omega.{u} ∈ α ∧
      ∀ ξ ∈ κ, ξ ∈ hull α ↔ ξ ∈ α) κ ∈ M := by
    have hEqInt : Definable2 M (fun α H => ∀ ξ ∈ κ, ξ ∈ H ↔ ξ ∈ α) := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∀ ξ ∈ ρ 2, (ξ ∈ ρ 1 → ξ ∈ ρ 0) ∧ (ξ ∈ ρ 0 → ξ ∈ ρ 1)) :=
        PureDelta0.ball 2 (((PureDelta0.mem 0 2).imp (PureDelta0.mem 0 1)).and
          ((PureDelta0.mem 0 1).imp (PureDelta0.mem 0 2)))
      exact (hRaw.toDefinable2 (M := M) [κ] (by simp [hκM])).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, iff_def]
    have hCond1 : Definable1 M (fun α => α ≠ ∅ ∧ ZFSet.omega.{u} ∈ α) :=
      (((PureDelta0.isEmpty 0).not.and (PureDelta0.mem 1 0)).toDefinable1 (M := M) [ZFSet.omega]
        (by simp [hW])).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
    have hCond2 : Definable1 M (fun α => ∃ H ∈ M,
        (base α ⊆ lStage lam ∧ H = hull α) ∧ (∀ ξ ∈ κ, ξ ∈ H ↔ ξ ∈ α)) :=
      DefinablePred.ex ((hHullDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
        (hEqInt.reindex (fun | 0 => 1 | 1 => 0 | n => n)))
    have hEq : ZFSet.sep (fun α => α ≠ ∅ ∧ ZFSet.omega.{u} ∈ α ∧
          ∀ ξ ∈ κ, ξ ∈ hull α ↔ ξ ∈ α) κ =
        ZFSet.sep (fun α => (α ≠ ∅ ∧ ZFSet.omega.{u} ∈ α) ∧
          ∃ H ∈ M, (base α ⊆ lStage lam ∧ H = hull α) ∧ (∀ ξ ∈ κ, ξ ∈ H ↔ ξ ∈ α)) κ := by
      ext α; simp only [ZFSet.mem_sep]
      constructor
      · rintro ⟨hα, hne, hWα, hiff⟩
        have hYM : base α ∈ M := TransitiveModel.insert_mem hx₁M (TransitiveModel.insert_mem
          hx₂M (TransitiveModel.insert_mem hx₃M (TransitiveModel.insert_mem hx₄M
            (TransitiveModel.insert_mem hx₅M (hT hκM hα)))))
        exact ⟨hα, ⟨hne, hWα⟩, hull α, skolemHull_mem hStageM hOrdM hYM,
          ⟨hBaseSub α hα, rfl⟩, hiff⟩
      · rintro ⟨hα, ⟨hne, hWα⟩, _, _, ⟨_, rfl⟩, hiff⟩
        exact ⟨hα, hne, hWα, hiff⟩
    rw [hEq]
    exact TransitiveModel.sep_mem_of_definable ((hCond1.and hCond2).of_iff fun _ _ => Iff.rfl) hκM
  exact ⟨hBaseSub, hHullDef, hEM⟩

/-- Helper: for regular uncountable `κ` and `β ∈ κ` with `ω ∈ β`, `hull β ∩ κ` is bounded in `κ`. -/
private theorem diamondStat_skolemClub_bound (hProp : SatisfiesAxLProp M)
    {lam : Ordinal.{u}} (hLamM : lam.toZFSet ∈ M)
    {κ x₁ x₂ x₃ x₄ x₅ : ZFSet.{u}} (hκM : κ ∈ M) (hReg : IsRegularUncountableIn M κ)
    (hx₁L : x₁ ∈ lStage lam) (hx₂L : x₂ ∈ lStage lam) (hx₃L : x₃ ∈ lStage lam)
    (hx₄L : x₄ ∈ lStage lam) (hx₅L : x₅ ∈ lStage lam)
    (hBaseSub : ∀ α ∈ κ,
      insert x₁ (insert x₂ (insert x₃ (insert x₄ (insert x₅ α)))) ⊆ lStage lam)
    {β : ZFSet.{u}} (hβκ : β ∈ κ) (hWβ : ZFSet.omega.{u} ∈ β) :
    ∃ γ ∈ κ, β ∈ γ ∧ ∀ ξ ∈ skolemHull (lStage lam) (lOrder lam)
      (insert x₁ (insert x₂ (insert x₃ (insert x₄ (insert x₅ β))))), ξ ∈ κ → ξ ∈ γ := by
  have hT := TransitiveModel.trans (M := M)
  have hκOrd : ZFSet.IsOrdinal κ := hReg.1.1
  have hStageM : lStage lam ∈ M := ((condensation_class hT hProp).2.2.2.2.1 lam hLamM).2.1
  have hOrdM : lOrder lam ∈ M := ((condensation_class hT hProp).2.2.2.2.1 lam hLamM).2.2
  have hWO : IsStrictWellOrder (lStage lam) (lOrder lam) := isStrictWellOrder_lOrder lam
  have hLimκ : IsLimitOrdinal κ :=
    isLimitOrdinal_of_isCardinalIn hκM hReg.1 (hκOrd.isTransitive _ hReg.2.1)
  let base (α : ZFSet.{u}) : ZFSet.{u} :=
    insert x₁ (insert x₂ (insert x₃ (insert x₄ (insert x₅ α))))
  let hull (α : ZFSet.{u}) : ZFSet.{u} := skolemHull (lStage lam) (lOrder lam) (base α)
  have hβM : β ∈ M := hT hκM hβκ
  have hWSub : ZFSet.omega.{u} ⊆ β := (hκOrd.mem hβκ).isTransitive _ hWβ
  obtain ⟨μ, hμκ, hμM, hμCard, hWμ, hβμ⟩ := exists_infinite_cardinal_mem hκM hκOrd hβκ hWSub
  have hBaseM : base β ∈ M := TransitiveModel.insert_mem (hT hStageM hx₁L)
    (TransitiveModel.insert_mem (hT hStageM hx₂L) (TransitiveModel.insert_mem (hT hStageM hx₃L)
      (TransitiveModel.insert_mem (hT hStageM hx₄L)
        (TransitiveModel.insert_mem (hT hStageM hx₅L) hβM))))
  have hBaseμ : HasInjectionIn M (base β) μ :=
    hasInjectionIn_trans hBaseM hβM hμM
      (hasInjectionIn_insert5 (hT hStageM hx₁L) (hT hStageM hx₂L) (hT hStageM hx₃L)
        (hT hStageM hx₄L) (hT hStageM hx₅L) hβM hWSub) hβμ
  have hHullM : hull β ∈ M := skolemHull_mem hStageM hOrdM hBaseM
  have hHullμ : HasInjectionIn M (hull β) μ :=
    hasInjectionIn_skolemHull hStageM hOrdM hBaseM (hBaseSub β hβκ) hWO
      hμM hμCard hWμ hBaseμ
  let Sβ := hull β ∩ κ
  have hSβM : Sβ ∈ M := TransitiveModel.inter_mem hHullM hκM
  have hSβμ : HasInjectionIn M Sβ μ :=
    hasInjectionIn_trans hSβM hHullM hμM
      (hasInjectionIn_of_subset hSβM fun _ h => (ZFSet.mem_inter.mp h).1) hHullμ
  have h0Sβ : (∅ : ZFSet.{u}) ∈ Sβ := ZFSet.mem_inter.mpr
    ⟨skolemHull_subset_base (hBaseSub β hβκ) (ZFSet.mem_insert_of_mem _
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
        (ZFSet.mem_insert_of_mem _ (hWSub ZFSet.omega_zero)))))),
     hκOrd.isTransitive _ hβκ (hWSub ZFSet.omega_zero)⟩
  obtain ⟨e, heM, heF, heSurj⟩ := hasSurjectionIn_of_hasInjectionIn hSβM hμM h0Sβ hSβμ
  have heFκ : ZFSet.IsFunc μ κ e :=
    ⟨fun p hp => by
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (heF.1 hp)
      exact ZFSet.pair_mem_prod.mpr ⟨ha, (ZFSet.mem_inter.mp hb).2⟩, heF.2⟩
  obtain ⟨γ₁, hγ₁κ, hbd⟩ := hReg.2.2 μ hμκ e heM heFκ
  have hγ₁β : γ₁ ∪ β ∈ κ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (hκOrd.mem hγ₁κ) (hκOrd.mem hβκ) with hlt | heq | hgt
    · have hEq : γ₁ ∪ β = β := by
        ext x; rw [ZFSet.mem_union]
        exact ⟨fun h => h.elim (fun hx => (hκOrd.mem hβκ).isTransitive _ hlt hx) id, Or.inr⟩
      rw [hEq]; exact hβκ
    · have hEq : γ₁ ∪ β = β := by ext x; simp only [heq, ZFSet.mem_union, or_self]
      rw [hEq]; exact hβκ
    · have hEq : γ₁ ∪ β = γ₁ := by
        ext x; rw [ZFSet.mem_union]
        exact ⟨fun h => h.elim id (fun hx => (hκOrd.mem hγ₁κ).isTransitive _ hgt hx), Or.inl⟩
      rw [hEq]; exact hγ₁κ
  refine ⟨insert (γ₁ ∪ β) (γ₁ ∪ β), hLimκ.2.2 _ hγ₁β, ?_, fun ξ hξH hξκ => ?_⟩
  · rcases ZFSet.IsOrdinal.mem_trichotomous (hκOrd.mem hβκ) (hκOrd.mem hγ₁β) with hlt | heq | hgt
    · exact ZFSet.mem_insert_of_mem _ hlt
    · exact heq ▸ ZFSet.mem_insert _ _
    · exact (ZFSet.mem_irrefl _ (ZFSet.mem_union.mpr (Or.inr hgt))).elim
  · obtain ⟨η, hημ, hηξ⟩ := heSurj ξ (ZFSet.mem_inter.mpr ⟨hξH, hξκ⟩)
    have hξEq : ξ = apply e η := (apply_eq_of_mem (isFunction_of_isFunc heFκ) hηξ).symm
    exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_union.mpr (Or.inl (hξEq ▸ hbd η hημ)))

/-- Helper: recursion step `G` (with membership and definability in `M`) for unboundedness of the
Skolem-hull club `E ⊆ κ`. -/
private theorem diamondStat_skolemClub_stepRec (hProp : SatisfiesAxLProp M)
    {lam : Ordinal.{u}} (hLamM : lam.toZFSet ∈ M)
    {κ x₁ x₂ x₃ x₄ x₅ β₀ : ZFSet.{u}} (hκM : κ ∈ M) (hκOrd : ZFSet.IsOrdinal κ)
    (hx₁L : x₁ ∈ lStage lam) (hx₂L : x₂ ∈ lStage lam) (hx₃L : x₃ ∈ lStage lam)
    (hx₄L : x₄ ∈ lStage lam) (hx₅L : x₅ ∈ lStage lam) (hβ₀M : β₀ ∈ M)
    (hBaseSub : ∀ α ∈ κ,
      insert x₁ (insert x₂ (insert x₃ (insert x₄ (insert x₅ α)))) ⊆ lStage lam)
    (hHullDef : Definable2 M (fun α H =>
      insert x₁ (insert x₂ (insert x₃ (insert x₄ (insert x₅ α)))) ⊆ lStage lam ∧
      H = skolemHull (lStage lam) (lOrder lam)
        (insert x₁ (insert x₂ (insert x₃ (insert x₄ (insert x₅ α))))))) :
    let base (α : ZFSet.{u}) : ZFSet.{u} :=
      insert x₁ (insert x₂ (insert x₃ (insert x₄ (insert x₅ α))))
    let hull (α : ZFSet.{u}) : ZFSet.{u} := skolemHull (lStage lam) (lOrder lam) (base α)
    let IsNext (β γ : ZFSet.{u}) : Prop :=
      γ ∈ κ ∧ (β ∈ γ ∧ ∀ ξ ∈ hull β, ξ ∈ κ → ξ ∈ γ) ∧
      ∀ γ' ∈ γ, ¬ (β ∈ γ' ∧ ∀ ξ ∈ hull β, ξ ∈ κ → ξ ∈ γ')
    ∃ G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u},
      (∀ n ∈ M, ∀ r ∈ M, G n r ∈ M) ∧
      Definable3 M (fun n r y => y = G n r) ∧
      G ∅ ∅ = β₀ ∧
      (∀ k : ℕ, ∀ r γ,
        (∀ β' ∈ ran r, ZFSet.pair (zfNat.{u} k) β' ∈ r → β' = apply r (zfNat.{u} k)) →
        ZFSet.pair (zfNat.{u} k) (apply r (zfNat.{u} k)) ∈ r →
        apply r (zfNat.{u} k) ∈ κ → IsNext (apply r (zfNat.{u} k)) γ →
        G (zfNat.{u} (k + 1)) r = γ) := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hStageM : lStage lam ∈ M := ((condensation_class hT hProp).2.2.2.2.1 lam hLamM).2.1
  have hOrdM : lOrder lam ∈ M := ((condensation_class hT hProp).2.2.2.2.1 lam hLamM).2.2
  let base (α : ZFSet.{u}) : ZFSet.{u} :=
    insert x₁ (insert x₂ (insert x₃ (insert x₄ (insert x₅ α))))
  let hull (α : ZFSet.{u}) : ZFSet.{u} := skolemHull (lStage lam) (lOrder lam) (base α)
  let IsNext (β γ : ZFSet.{u}) : Prop :=
    γ ∈ κ ∧ (β ∈ γ ∧ ∀ ξ ∈ hull β, ξ ∈ κ → ξ ∈ γ) ∧
    ∀ γ' ∈ γ, ¬ (β ∈ γ' ∧ ∀ ξ ∈ hull β, ξ ∈ κ → ξ ∈ γ')
  have hNextUniq : ∀ {β γ₁ γ₂ : ZFSet.{u}}, IsNext β γ₁ → IsNext β γ₂ → γ₁ = γ₂ :=
    fun ⟨h1κ, h1P, h1M⟩ ⟨h2κ, h2P, h2M⟩ => by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hκOrd.mem h1κ) (hκOrd.mem h2κ) with hlt | heq | hgt
      · exact (h2M _ hlt h1P).elim
      · exact heq
      · exact (h1M _ hgt h2P).elim
  have hIsNextDef : Definable2 M (fun β γ => β ∈ κ ∧ IsNext β γ) := by
    have hPropD : Definable3 M (fun β γ H =>
        β ∈ κ ∧ γ ∈ κ ∧ (β ∈ γ ∧ ∀ ξ ∈ H, ξ ∈ κ → ξ ∈ γ) ∧
        ∀ γ' ∈ γ, ¬ (β ∈ γ' ∧ ∀ ξ ∈ H, ξ ∈ κ → ξ ∈ γ')) := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ρ 0 ∈ ρ 3 ∧ ρ 1 ∈ ρ 3 ∧
          (ρ 0 ∈ ρ 1 ∧ ∀ ξ ∈ ρ 2, ξ ∈ ρ 3 → ξ ∈ ρ 1) ∧
          ∀ γ' ∈ ρ 1, ¬ (ρ 0 ∈ γ' ∧ ∀ ξ ∈ ρ 2, ξ ∈ ρ 3 → ξ ∈ γ')) :=
        (PureDelta0.mem 0 3).and ((PureDelta0.mem 1 3).and
          (((PureDelta0.mem 0 1).and (PureDelta0.ball 2 ((PureDelta0.mem 0 4).imp
            (PureDelta0.mem 0 2)))).and
           (PureDelta0.ball 1 (((PureDelta0.mem 1 0).and
             (PureDelta0.ball 3 ((PureDelta0.mem 0 5).imp (PureDelta0.mem 0 1)))).not))))
      exact (hRaw.toDefinable3 (M := M) [κ] (by simp [hκM])).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
    have hEx : Definable2 M (fun β γ => ∃ H ∈ M,
        (base β ⊆ lStage lam ∧ H = hull β) ∧
        (β ∈ κ ∧ γ ∈ κ ∧ (β ∈ γ ∧ ∀ ξ ∈ H, ξ ∈ κ → ξ ∈ γ) ∧
          ∀ γ' ∈ γ, ¬ (β ∈ γ' ∧ ∀ ξ ∈ H, ξ ∈ κ → ξ ∈ γ'))) :=
      DefinablePred.ex ((hHullDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
        (hPropD.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)))
    refine hEx.of_iff fun ρ _ => ⟨fun ⟨_, _, ⟨_, rfl⟩, hβκ, hN⟩ => ⟨hβκ, hN⟩, fun ⟨hβκ, hN⟩ => ?_⟩
    have hBaseM : base (ρ 0) ∈ M := TransitiveModel.insert_mem (hT hStageM hx₁L)
      (TransitiveModel.insert_mem (hT hStageM hx₂L) (TransitiveModel.insert_mem
        (hT hStageM hx₃L) (TransitiveModel.insert_mem (hT hStageM hx₄L)
          (TransitiveModel.insert_mem (hT hStageM hx₅L) (hT hκM hβκ)))))
    exact ⟨hull (ρ 0), skolemHull_mem hStageM hOrdM hBaseM,
      ⟨hBaseSub _ hβκ, rfl⟩, hβκ, hN⟩
  let StepCond (n r y : ZFSet.{u}) : Prop :=
    n ∈ ZFSet.omega.{u} ∧ ∃ m ∈ n, n = insert m m ∧
      ∃ β ∈ ran r, ZFSet.pair m β ∈ r ∧ (∀ β' ∈ ran r, ZFSet.pair m β' ∈ r → β' = β) ∧
      β ∈ κ ∧ IsNext β y
  have hStepUniq : ∀ {n r y₁ y₂}, StepCond n r y₁ → StepCond n r y₂ → y₁ = y₂ := by
    rintro n r y₁ y₂ ⟨hnW, m₁, hm₁, hs₁, β₁, _, hmb₁, hUniq₁, _, hN₁⟩
      ⟨_, m₂, hm₂, hs₂, β₂, hβ₂r, hmb₂, _, _, hN₂⟩
    have hmEq : m₁ = m₂ := by
      have ho₁ := isOrdinal_omega.mem (isOrdinal_omega.isTransitive _ hnW hm₁)
      have ho₂ := isOrdinal_omega.mem (isOrdinal_omega.isTransitive _ hnW hm₂)
      have hIns : insert m₁ m₁ = insert m₂ m₂ := hs₁.symm.trans hs₂
      rcases ZFSet.IsOrdinal.mem_trichotomous ho₁ ho₂ with hlt | heq | hgt
      · have h1 : m₂ ∈ insert m₁ m₁ := hIns ▸ ZFSet.mem_insert m₂ m₂
        rcases ZFSet.mem_insert_iff.mp h1 with rfl | h2
        · exact rfl
        · exact (ZFSet.mem_irrefl m₁ (ho₁.isTransitive _ h2 hlt)).elim
      · exact heq
      · have h1 : m₁ ∈ insert m₂ m₂ := hIns.symm ▸ ZFSet.mem_insert m₁ m₁
        rcases ZFSet.mem_insert_iff.mp h1 with rfl | h2
        · exact rfl
        · exact (ZFSet.mem_irrefl m₂ (ho₂.isTransitive _ h2 hgt)).elim
    subst hmEq
    have hβEq : β₂ = β₁ := hUniq₁ β₂ hβ₂r hmb₂
    subst hβEq
    exact hNextUniq hN₁ hN₂
  classical
  let G (n r : ZFSet.{u}) : ZFSet.{u} :=
    if n = ∅ then β₀
    else if h : ∃ y, StepCond n r y then h.choose
    else ∅
  have hGM : ∀ n ∈ M, ∀ r ∈ M, G n r ∈ M := fun n _ r _ => by
    dsimp only [G]; split_ifs with h0 h1
    · exact hβ₀M
    · obtain ⟨_, _, _, _, _, _, _, _, _, hN⟩ := h1.choose_spec
      exact hT hκM hN.1
    · exact TransitiveModel.empty_mem M
  have hStepDef : Definable3 M StepCond := by
    have hInner : DefinablePred M (fun ρ =>
        ρ 0 ∈ ρ 1 ∧ ρ 1 = insert (ρ 0) (ρ 0) ∧
        ∃ β ∈ M, β ∈ ran (ρ 2) ∧ ZFSet.pair (ρ 0) β ∈ ρ 2 ∧
          (∀ β' ∈ ran (ρ 2), ZFSet.pair (ρ 0) β' ∈ ρ 2 → β' = β) ∧
          (β ∈ κ ∧ IsNext β (ρ 3))) := by
      have hP1 : DefinablePred M (fun ρ => ρ 0 ∈ ρ 1 ∧ ρ 1 = insert (ρ 0) (ρ 0)) :=
        (((PureDelta0.mem 0 1).and (PureDelta0.isSucc 0 1)).toDefinable2 (M := M) []
          (by simp)).of_iff fun _ _ => by simp only [envCons_zero, envCons_succ]
      have hP2 : DefinablePred M (fun ρ =>
          ρ 0 ∈ ran (ρ 3) ∧ ZFSet.pair (ρ 1) (ρ 0) ∈ ρ 3 ∧
          ∀ β' ∈ ran (ρ 3), ZFSet.pair (ρ 1) β' ∈ ρ 3 → β' = ρ 0) :=
        (((PureDelta0.pair_mem 1 0 2).and
          (PureDelta0.ball_ran 2
            ((PureDelta0.pair_mem 2 0 3).imp (PureDelta0.eq 0 1)))).toDefinable3
          (M := M) [] (by simp)).reindex (fun | 0 => 0 | 1 => 1 | 2 => 3 | n => n) |>.of_iff
          fun ρ _ => by
            simp only [Function.comp_apply, envCons_zero, envCons_succ]
            exact ⟨fun ⟨h1, h2⟩ => ⟨mem_ran.mpr ⟨_, h1⟩, h1, h2⟩, fun ⟨_, h1, h2⟩ => ⟨h1, h2⟩⟩
      exact (hP1.and (DefinablePred.ex (hP2.and
        (hIsNextDef.reindex (fun | 0 => 0 | 1 => 4 | n => n))))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ, and_assoc]
    have hMemW : Definable3 M (fun n _ _ => n ∈ ZFSet.omega.{u}) :=
      ((PureDelta0.mem 0 3).toDefinable3 (M := M) [ZFSet.omega] (by simp [hW])).of_iff
        fun _ _ => by simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
    exact (hMemW.and (DefinablePred.ex hInner)).of_iff fun ρ hρ => and_congr_right fun _ =>
      ⟨fun ⟨m, _, hm, hs, β, _, hβr, hmb, hU, hN⟩ => ⟨m, hm, hs, β, hβr, hmb, hU, hN⟩,
       fun ⟨m, hm, hs, β, hβr, hmb, hU, hN⟩ =>
         ⟨m, hT (hρ 0) hm, hm, hs, β, hT (ran_mem (hρ 1)) hβr, hβr, hmb, hU, hN⟩⟩
  have hGDef : Definable3 M (fun n r y => y = G n r) := by
    have h0D : Definable3 M (fun n _ y => n = ∅ ∧ y = β₀) :=
      (((PureDelta0.isEmpty 0).and (PureDelta0.eq 2 3)).toDefinable3 (M := M) [β₀]
        (by simp [hβ₀M])).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
    have hNe0 : Definable3 M (fun n _ _ => n ≠ ∅) :=
      ((PureDelta0.isEmpty 0).not.toDefinable3 (M := M) [] (by simp)).of_iff fun _ _ => by
        simp only [envCons_zero]
    have hExVal : Definable2 M (fun n r => ∃ y ∈ M, StepCond n r y) :=
      DefinablePred.ex (hStepDef.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n))
    have hElse : Definable3 M (fun n r y => n ≠ ∅ ∧ ¬ (∃ y' ∈ M, StepCond n r y') ∧ y = ∅) :=
      hNe0.and ((hExVal.not.reindex (fun | 0 => 0 | 1 => 1 | n => n)).and
        (((PureDelta0.isEmpty 2).toDefinable3 (M := M) [] (by simp)).of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ]))
    refine (h0D.or ((hNe0.and hStepDef).or hElse)).of_iff fun ρ _ => ?_
    dsimp only [G]
    by_cases h0 : ρ 0 = ∅
    · simp only [h0, ↓reduceIte, true_and, ne_eq, not_true_eq_false, false_and, or_false]
    · simp only [h0, ↓reduceIte, false_and, false_or, ne_eq, not_false_eq_true, true_and]
      by_cases h1 : ∃ y, StepCond (ρ 0) (ρ 1) y
      · have h1M : ∃ y' ∈ M, StepCond (ρ 0) (ρ 1) y' := by
          obtain ⟨y, hy⟩ := h1; exact ⟨y, hT hκM hy.2.choose_spec.2.2.choose_spec.2.2.2.2.1, hy⟩
        simp only [h1, ↓reduceDIte, h1M, not_true_eq_false, false_and, or_false]
        exact ⟨fun hy => hStepUniq hy h1.choose_spec, fun hy => hy ▸ h1.choose_spec⟩
      · have h1nM : ¬ ∃ y' ∈ M, StepCond (ρ 0) (ρ 1) y' := fun ⟨y, _, hy⟩ => h1 ⟨y, hy⟩
        simp only [h1, ↓reduceDIte, h1nM, not_false_eq_true, true_and]
        exact ⟨fun h => h.elim (fun hy => (h1 ⟨_, hy⟩).elim) id, Or.inr⟩
  refine ⟨G, hGM, hGDef, by simp only [↓reduceIte, G], fun k r γ hU hPair hκ hN => ?_⟩
  have hStep : StepCond (zfNat.{u} (k + 1)) r γ :=
    ⟨zfNat_mem_omega (k + 1), zfNat k, ZFSet.mem_insert _ _, rfl, apply r (zfNat k),
      mem_ran.mpr ⟨zfNat k, hPair⟩, hPair, hU, hκ, hN⟩
  have hne : zfNat.{u} (k + 1) ≠ ∅ :=
    fun h => ZFSet.notMem_empty (zfNat k) (h ▸ ZFSet.mem_insert _ _)
  dsimp only [G]; rw [ite_eq_right hne, dite_eq_left ⟨γ, hStep⟩]
  exact hStepUniq (Exists.choose_spec ⟨γ, hStep⟩) hStep

/-- Helper: unboundedness of the Skolem-hull club `E ⊆ κ`. -/
private theorem diamondStat_skolemClub_unbounded (hProp : SatisfiesAxLProp M)
    {lam : Ordinal.{u}} (hLamM : lam.toZFSet ∈ M)
    {κ x₁ x₂ x₃ x₄ x₅ : ZFSet.{u}} (hκM : κ ∈ M) (hReg : IsRegularUncountableIn M κ)
    (hx₁L : x₁ ∈ lStage lam) (hx₂L : x₂ ∈ lStage lam) (hx₃L : x₃ ∈ lStage lam)
    (hx₄L : x₄ ∈ lStage lam) (hx₅L : x₅ ∈ lStage lam)
    (hBaseSub : ∀ α ∈ κ,
      insert x₁ (insert x₂ (insert x₃ (insert x₄ (insert x₅ α)))) ⊆ lStage lam)
    (hHullDef : Definable2 M (fun α H =>
      insert x₁ (insert x₂ (insert x₃ (insert x₄ (insert x₅ α)))) ⊆ lStage lam ∧
      H = skolemHull (lStage lam) (lOrder lam)
        (insert x₁ (insert x₂ (insert x₃ (insert x₄ (insert x₅ α)))))))
    {α₀ : ZFSet.{u}} (hα₀ : α₀ ∈ κ) :
    let base (α : ZFSet.{u}) : ZFSet.{u} :=
      insert x₁ (insert x₂ (insert x₃ (insert x₄ (insert x₅ α))))
    let hull (α : ZFSet.{u}) : ZFSet.{u} := skolemHull (lStage lam) (lOrder lam) (base α)
    let E := ZFSet.sep (fun α => α ≠ ∅ ∧ ZFSet.omega.{u} ∈ α ∧
      ∀ ξ ∈ κ, ξ ∈ hull α ↔ ξ ∈ α) κ
    ∃ α ∈ E, α₀ ∈ α := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hκOrd : ZFSet.IsOrdinal κ := hReg.1.1
  have hLimκ : IsLimitOrdinal κ :=
    isLimitOrdinal_of_isCardinalIn hκM hReg.1 (hκOrd.isTransitive _ hReg.2.1)
  let base (α : ZFSet.{u}) : ZFSet.{u} :=
    insert x₁ (insert x₂ (insert x₃ (insert x₄ (insert x₅ α))))
  let hull (α : ZFSet.{u}) : ZFSet.{u} := skolemHull (lStage lam) (lOrder lam) (base α)
  have hα₀W : α₀ ∪ ZFSet.omega.{u} ∈ κ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (hκOrd.mem hα₀) isOrdinal_omega with hlt | heq | hgt
    · have hEq : α₀ ∪ ZFSet.omega.{u} = ZFSet.omega.{u} := by
        ext x; rw [ZFSet.mem_union]
        exact ⟨fun h => h.elim (fun hx => isOrdinal_omega.isTransitive _ hlt hx) id, Or.inr⟩
      rw [hEq]; exact hReg.2.1
    · have hEq : α₀ ∪ ZFSet.omega.{u} = ZFSet.omega.{u} := by ext x; simp [heq]
      rw [hEq]; exact hReg.2.1
    · have hEq : α₀ ∪ ZFSet.omega.{u} = α₀ := by
        ext x; rw [ZFSet.mem_union]
        exact ⟨fun h => h.elim id (fun hx => (hκOrd.mem hα₀).isTransitive _ hgt hx), Or.inl⟩
      rw [hEq]; exact hα₀
  let β₀ := insert (α₀ ∪ ZFSet.omega.{u}) (α₀ ∪ ZFSet.omega.{u})
  have hβ₀κ : β₀ ∈ κ := hLimκ.2.2 _ hα₀W
  have hβ₀M : β₀ ∈ M := hT hκM hβ₀κ
  have hα₀β₀ : α₀ ∈ β₀ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (hκOrd.mem hα₀) (hκOrd.mem hα₀W) with hlt | heq | hgt
    · exact ZFSet.mem_insert_of_mem _ hlt
    · exact heq ▸ ZFSet.mem_insert _ _
    · exact (ZFSet.mem_irrefl _ (ZFSet.mem_union.mpr (Or.inl hgt))).elim
  have hWβ₀ : ZFSet.omega.{u} ∈ β₀ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous isOrdinal_omega (hκOrd.mem hα₀W) with hlt | heq | hgt
    · exact ZFSet.mem_insert_of_mem _ hlt
    · exact heq ▸ ZFSet.mem_insert _ _
    · exact (ZFSet.mem_irrefl _ (ZFSet.mem_union.mpr (Or.inr hgt))).elim
  let IsNext (β γ : ZFSet.{u}) : Prop :=
    γ ∈ κ ∧ (β ∈ γ ∧ ∀ ξ ∈ hull β, ξ ∈ κ → ξ ∈ γ) ∧
    ∀ γ' ∈ γ, ¬ (β ∈ γ' ∧ ∀ ξ ∈ hull β, ξ ∈ κ → ξ ∈ γ')
  have hNextEx : ∀ β ∈ κ, ZFSet.omega.{u} ∈ β → ∃ γ, IsNext β γ := fun β hβ hWβ => by
    obtain ⟨γ₀, hγ₀κ, h1, h2⟩ := diamondStat_skolemClub_bound hProp hLamM hκM hReg
      hx₁L hx₂L hx₃L hx₄L hx₅L hBaseSub hβ hWβ
    let S := { γ : ZFSet.{u} | γ ∈ κ ∧ β ∈ γ ∧ ∀ ξ ∈ hull β, ξ ∈ κ → ξ ∈ γ }
    have hne : S.Nonempty := ⟨γ₀, hγ₀κ, h1, h2⟩
    refine ⟨ZFSet.mem_wf.min S hne, (ZFSet.mem_wf.min_mem S hne).1,
      (ZFSet.mem_wf.min_mem S hne).2, fun γ' hγ' ⟨h3, h4⟩ =>
        ZFSet.mem_wf.not_lt_min S
          ⟨hκOrd.isTransitive _ (ZFSet.mem_wf.min_mem S hne).1 hγ', h3, h4⟩ hγ'⟩
  obtain ⟨G, hGM, hGDef, hG0, hGSucc⟩ := diamondStat_skolemClub_stepRec hProp hLamM hκM hκOrd
    hx₁L hx₂L hx₃L hx₄L hx₅L hβ₀M hBaseSub hHullDef
  let seq := wfRecGraph G ZFSet.omega.{u}
  have hSeqM : seq ∈ M := wfRecGraph_mem hGM hGDef hW
  let f : ℕ → ZFSet.{u} := fun k => wfRec G (zfNat.{u} k)
  have hf0 : f 0 = β₀ := by
    change wfRec G ∅ = β₀; rw [wfRec_eq]
    have hEm : wfRecGraph G ∅ = ∅ := by
      ext p; simp only [mem_wfRecGraph, ZFSet.notMem_empty, false_and, exists_false]
    rw [hEm]; exact hG0
  have hfNext : ∀ k : ℕ, f k ∈ κ → ZFSet.omega.{u} ∈ f k → IsNext (f k) (f (k + 1)) := by
    intro k hfkκ hWfk
    obtain ⟨γ, hNγ⟩ := hNextEx (f k) hfkκ hWfk
    let r := wfRecGraph G (zfNat.{u} (k + 1))
    have hPairR : ZFSet.pair (zfNat.{u} k) (f k) ∈ r :=
      mem_wfRecGraph.mpr ⟨zfNat k, ZFSet.mem_insert _ _, rfl⟩
    have hrFunc : IsFunction r := by
      refine ⟨fun p hp => ?_, fun a b₁ b₂ h1 h2 => ?_⟩
      · obtain ⟨x, _, rfl⟩ := mem_wfRecGraph.mp hp; exact ⟨x, wfRec G x, rfl⟩
      · obtain ⟨_, _, hp1⟩ := mem_wfRecGraph.mp h1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
        obtain ⟨_, _, hp2⟩ := mem_wfRecGraph.mp h2; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
        rfl
    have hrApp : apply r (zfNat.{u} k) = f k := apply_eq_of_mem hrFunc hPairR
    have hEq : f (k + 1) = γ := by
      change wfRec G (zfNat.{u} (k + 1)) = γ; rw [wfRec_eq]
      exact hGSucc k r γ (fun β' _ hmem => hrFunc.2 (zfNat k) β' _ hmem (hrApp.symm ▸ hPairR))
        (hrApp.symm ▸ hPairR) (hrApp.symm ▸ hfkκ) (hrApp.symm ▸ hNγ)
    exact hEq ▸ hNγ
  have hfIn : ∀ k : ℕ, f k ∈ κ ∧ ZFSet.omega.{u} ∈ f k := by
    intro k; induction k with
    | zero => exact ⟨hf0 ▸ hβ₀κ, hf0 ▸ hWβ₀⟩
    | succ k ih =>
      have hN := hfNext k ih.1 ih.2
      exact ⟨hN.1, (hκOrd.mem hN.1).isTransitive _ hN.2.1.1 ih.2⟩
  have hfMono : ∀ {m n : ℕ}, m ≤ n → f m ⊆ f n := by
    intro m n hle
    induction hle with
    | refl => exact fun _ h => h
    | @step n _ ih =>
      have hN := hfNext n (hfIn n).1 (hfIn n).2
      exact fun x hx => (hκOrd.mem hN.1).isTransitive _ hN.2.1.1 (ih hx)
  have hSeqF : ZFSet.IsFunc ZFSet.omega.{u} κ seq := by
    refine ⟨fun p hp => ?_, fun k hk => ?_⟩
    · obtain ⟨k, hkW, rfl⟩ := mem_wfRecGraph.mp hp
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hkW
      exact ZFSet.pair_mem_prod.mpr ⟨hkW, (hfIn n).1⟩
    · refine ⟨_, mem_wfRecGraph.mpr ⟨k, hk, rfl⟩, fun y hy => ?_⟩
      obtain ⟨_, _, hp⟩ := mem_wfRecGraph.mp hy; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
  obtain ⟨δ, hδκ, hSeqBd⟩ := hReg.2.2 ZFSet.omega.{u} hReg.2.1 seq hSeqM hSeqF
  let α := ZFSet.sUnion (ran seq)
  have hMemα : ∀ x, x ∈ α ↔ ∃ k : ℕ, x ∈ f k := fun x => by
    simp only [α, ZFSet.mem_sUnion, mem_ran]
    constructor
    · rintro ⟨y, ⟨k, hk⟩, hxy⟩
      obtain ⟨k', hk'W, hp⟩ := mem_wfRecGraph.mp hk
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hk'W
      exact ⟨n, hxy⟩
    · rintro ⟨n, hxn⟩
      exact ⟨f n, ⟨zfNat n, mem_wfRecGraph.mpr ⟨zfNat n, zfNat_mem_omega n, rfl⟩⟩, hxn⟩
  have hακ : α ∈ κ := sUnion_ran_mem_of_bound hκOrd hδκ hSeqF hSeqBd
  have hα₀α : α₀ ∈ α := (hMemα α₀).mpr ⟨0, hf0 ▸ hα₀β₀⟩
  have hWα : ZFSet.omega.{u} ∈ α := (hMemα _).mpr ⟨0, hf0 ▸ hWβ₀⟩
  have hαne : α ≠ ∅ := fun h => ZFSet.notMem_empty _ (h ▸ hWα)
  refine ⟨α, ZFSet.mem_sep.mpr ⟨hακ, hαne, hWα, fun ξ hξκ => ⟨fun hξH => ?_, fun hξα =>
    skolemHull_subset_base (hBaseSub α hακ) (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ hξα)))))⟩⟩,
    hα₀α⟩
  have hDir : ∀ i j : ℕ, ∃ k : ℕ, base (f i) ⊆ base (f k) ∧ base (f j) ⊆ base (f k) := fun i j =>
    ⟨max i j, fun z hz => by
      simp only [base, ZFSet.mem_insert_iff] at hz ⊢
      rcases hz with rfl | rfl | rfl | rfl | rfl | hzi
      · exact Or.inl rfl
      · exact Or.inr (Or.inl rfl)
      · exact Or.inr (Or.inr (Or.inl rfl))
      · exact Or.inr (Or.inr (Or.inr (Or.inl rfl)))
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (hfMono (le_max_left i j) hzi))))),
     fun z hz => by
      simp only [base, ZFSet.mem_insert_iff] at hz ⊢
      rcases hz with rfl | rfl | rfl | rfl | rfl | hzj
      · exact Or.inl rfl
      · exact Or.inr (Or.inl rfl)
      · exact Or.inr (Or.inr (Or.inl rfl))
      · exact Or.inr (Or.inr (Or.inr (Or.inl rfl)))
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (hfMono (le_max_right i j) hzj)))))⟩
  have hUnion : ∀ z, z ∈ base α ↔ ∃ k : ℕ, z ∈ base (f k) := fun z => by
    simp only [base, ZFSet.mem_insert_iff]
    constructor
    · rintro (rfl | rfl | rfl | rfl | rfl | hzα)
      · exact ⟨0, Or.inl rfl⟩
      · exact ⟨0, Or.inr (Or.inl rfl)⟩
      · exact ⟨0, Or.inr (Or.inr (Or.inl rfl))⟩
      · exact ⟨0, Or.inr (Or.inr (Or.inr (Or.inl rfl)))⟩
      · exact ⟨0, Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))⟩
      · obtain ⟨k, hzk⟩ := (hMemα z).mp hzα
        exact ⟨k, Or.inr (Or.inr (Or.inr (Or.inr (Or.inr hzk))))⟩
    · rintro ⟨k, rfl | rfl | rfl | rfl | rfl | hzk⟩
      · exact Or.inl rfl
      · exact Or.inr (Or.inl rfl)
      · exact Or.inr (Or.inr (Or.inl rfl))
      · exact Or.inr (Or.inr (Or.inr (Or.inl rfl)))
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr ((hMemα z).mpr ⟨k, hzk⟩)))))
  obtain ⟨k, hξHk⟩ := (skolemHull_directed_union (fun k : ℕ => base (f k))
    (fun k => hBaseSub (f k) (hfIn k).1) hDir hUnion ξ).mp hξH
  exact (hMemα ξ).mpr ⟨k + 1, (hfNext k (hfIn k).1 (hfIn k).2).2.1.2 ξ hξHk hξκ⟩

/-- Helper: closedness of the Skolem-hull club `E ⊆ κ`. -/
private theorem diamondStat_skolemClub_closed
    {lam : Ordinal.{u}} {κ x₁ x₂ x₃ x₄ x₅ : ZFSet.{u}}
    (hκOrd : ZFSet.IsOrdinal κ)
    (hBaseSub : ∀ α ∈ κ,
      insert x₁ (insert x₂ (insert x₃ (insert x₄ (insert x₅ α)))) ⊆ lStage lam)
    {α : ZFSet.{u}} (hα : α ∈ κ) (hαne : α ≠ ∅)
    (hUnb : ∀ β ∈ α, ∃ γ ∈ ZFSet.sep (fun α => α ≠ ∅ ∧ ZFSet.omega.{u} ∈ α ∧
      ∀ ξ ∈ κ, ξ ∈ skolemHull (lStage lam) (lOrder lam)
        (insert x₁ (insert x₂ (insert x₃ (insert x₄ (insert x₅ α))))) ↔ ξ ∈ α) κ,
      β ∈ γ ∧ γ ∈ α) :
    α ∈ ZFSet.sep (fun α => α ≠ ∅ ∧ ZFSet.omega.{u} ∈ α ∧
      ∀ ξ ∈ κ, ξ ∈ skolemHull (lStage lam) (lOrder lam)
        (insert x₁ (insert x₂ (insert x₃ (insert x₄ (insert x₅ α))))) ↔ ξ ∈ α) κ := by
  let base (α : ZFSet.{u}) : ZFSet.{u} :=
    insert x₁ (insert x₂ (insert x₃ (insert x₄ (insert x₅ α))))
  let hull (α : ZFSet.{u}) : ZFSet.{u} := skolemHull (lStage lam) (lOrder lam) (base α)
  let E := ZFSet.sep (fun α => α ≠ ∅ ∧ ZFSet.omega.{u} ∈ α ∧ ∀ ξ ∈ κ, ξ ∈ hull α ↔ ξ ∈ α) κ
  have h0α : (∅ : ZFSet.{u}) ∈ α := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (Ordinal.toZFSet_zero ▸ ZFSet.isOrdinal_toZFSet 0)
        (hκOrd.mem hα) with hlt | heq | hgt
    · exact hlt
    · exact (hαne heq.symm).elim
    · exact (ZFSet.notMem_empty _ hgt).elim
  obtain ⟨γ₀, hγ₀E, _, hγ₀α⟩ := hUnb ∅ h0α
  have hWα : ZFSet.omega.{u} ∈ α :=
    (hκOrd.mem hα).isTransitive _ hγ₀α (ZFSet.mem_sep.mp hγ₀E).2.2.1
  refine ZFSet.mem_sep.mpr ⟨hα, hαne, hWα, fun ξ hξκ => ⟨fun hξH => ?_, fun hξα =>
    skolemHull_subset_base (hBaseSub α hα) (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ hξα)))))⟩⟩
  let I := { β : ZFSet.{u} // β ∈ E ∧ β ∈ α }
  have hIne : Nonempty I := ⟨⟨γ₀, hγ₀E, hγ₀α⟩⟩
  let Y : I → ZFSet.{u} := fun i => base i.val
  have hYSub : ∀ i : I, Y i ⊆ lStage lam := fun i =>
    hBaseSub i.val (ZFSet.mem_sep.mp i.property.1).1
  have hDir : ∀ i j : I, ∃ k : I, Y i ⊆ Y k ∧ Y j ⊆ Y k := fun i j => by
    have hiOrd := hκOrd.mem (ZFSet.mem_sep.mp i.property.1).1
    have hjOrd := hκOrd.mem (ZFSet.mem_sep.mp j.property.1).1
    rcases ZFSet.IsOrdinal.mem_trichotomous hiOrd hjOrd with hlt | heq | hgt
    · exact ⟨j, fun z hz => by
        simp only [Y, base, ZFSet.mem_insert_iff] at hz ⊢
        rcases hz with rfl | rfl | rfl | rfl | rfl | hzi
        · exact Or.inl rfl
        · exact Or.inr (Or.inl rfl)
        · exact Or.inr (Or.inr (Or.inl rfl))
        · exact Or.inr (Or.inr (Or.inr (Or.inl rfl)))
        · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))
        · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (hjOrd.isTransitive _ hlt hzi))))),
        fun _ h => h⟩
    · exact ⟨i, fun _ h => h, fun z hz => by
        have : j.val = i.val := heq.symm; simpa only [this, Y] using hz⟩
    · exact ⟨i, fun _ h => h, fun z hz => by
        simp only [Y, base, ZFSet.mem_insert_iff] at hz ⊢
        rcases hz with rfl | rfl | rfl | rfl | rfl | hzj
        · exact Or.inl rfl
        · exact Or.inr (Or.inl rfl)
        · exact Or.inr (Or.inr (Or.inl rfl))
        · exact Or.inr (Or.inr (Or.inr (Or.inl rfl)))
        · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))
        · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (hiOrd.isTransitive _ hgt hzj)))))⟩
  have hUnion : ∀ z, z ∈ base α ↔ ∃ i : I, z ∈ Y i := fun z => by
    simp only [Y, base, ZFSet.mem_insert_iff]
    constructor
    · rintro (rfl | rfl | rfl | rfl | rfl | hzα)
      · obtain ⟨i⟩ := hIne; exact ⟨i, Or.inl rfl⟩
      · obtain ⟨i⟩ := hIne; exact ⟨i, Or.inr (Or.inl rfl)⟩
      · obtain ⟨i⟩ := hIne; exact ⟨i, Or.inr (Or.inr (Or.inl rfl))⟩
      · obtain ⟨i⟩ := hIne; exact ⟨i, Or.inr (Or.inr (Or.inr (Or.inl rfl)))⟩
      · obtain ⟨i⟩ := hIne; exact ⟨i, Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))⟩
      · obtain ⟨γ, hγE, hzγ, hγα⟩ := hUnb z hzα
        exact ⟨⟨γ, hγE, hγα⟩, Or.inr (Or.inr (Or.inr (Or.inr (Or.inr hzγ))))⟩
    · rintro ⟨i, rfl | rfl | rfl | rfl | rfl | hzi⟩
      · exact Or.inl rfl
      · exact Or.inr (Or.inl rfl)
      · exact Or.inr (Or.inr (Or.inl rfl))
      · exact Or.inr (Or.inr (Or.inr (Or.inl rfl)))
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr
          ((hκOrd.mem hα).isTransitive _ i.property.2 hzi)))))
  obtain ⟨i, hξHi⟩ := (skolemHull_directed_union Y hYSub hDir hUnion ξ).mp hξH
  exact (hκOrd.mem hα).isTransitive _ i.property.2
    (((ZFSet.mem_sep.mp i.property.1).2.2.2 ξ hξκ).mp hξHi)

/-- Existence of the Skolem-hull club `E ⊆ κ` for any regular uncountable cardinal `κ ∈ M` and
5 parameters `x₁, ..., x₅ ∈ lStage lam`. -/
theorem diamondStat_skolemClub_exists (hProp : SatisfiesAxLProp M)
    {lam : Ordinal.{u}} (hLamM : lam.toZFSet ∈ M)
    {κ x₁ x₂ x₃ x₄ x₅ : ZFSet.{u}} (hκM : κ ∈ M) (hReg : IsRegularUncountableIn M κ)
    (hx₁L : x₁ ∈ lStage lam) (hx₂L : x₂ ∈ lStage lam) (hx₃L : x₃ ∈ lStage lam)
    (hx₄L : x₄ ∈ lStage lam) (hx₅L : x₅ ∈ lStage lam) (hκL : κ ∈ lStage lam) :
    let base (α : ZFSet.{u}) : ZFSet.{u} :=
      insert x₁ (insert x₂ (insert x₃ (insert x₄ (insert x₅ α))))
    let hull (α : ZFSet.{u}) : ZFSet.{u} := skolemHull (lStage lam) (lOrder lam) (base α)
    let E := ZFSet.sep (fun α => α ≠ ∅ ∧ ZFSet.omega.{u} ∈ α ∧
      ∀ ξ ∈ κ, ξ ∈ hull α ↔ ξ ∈ α) κ
    E ∈ M ∧ IsClubInAt κ E := by
  obtain ⟨hBaseSub, hHullDef, hEM⟩ :=
    diamondStat_skolemClub_mem hProp hLamM hκM hx₁L hx₂L hx₃L hx₄L hx₅L hκL hReg.1.1
  exact ⟨hEM, fun _ h => (ZFSet.mem_sep.mp h).1,
    fun _ hα₀ => diamondStat_skolemClub_unbounded hProp hLamM hκM hReg
      hx₁L hx₂L hx₃L hx₄L hx₅L hBaseSub hHullDef hα₀,
    fun _ hα hαne hUnb => diamondStat_skolemClub_closed hReg.1.1 hBaseSub hα hαne hUnb⟩

end TopologyByExample.Forcing
