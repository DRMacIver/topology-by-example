/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Layer018

/-!
# Internal `H(θ)^M`, Regular Cardinals, and Countable Elementary Submodels

This file builds the model-theoretic foundation for proper forcing inside any transitive model
`[TransitiveModel M]` of ZFC:

1. **Internal Cardinality and Regular Cardinals** (`cardIn`, `IsRegularCardinalIn`,
   `isRegularCardinalIn_cardSuccIn`, `hasInjectionIn_sUnion_of_indexed_card`,
   `hasInjectionIn_sUnion_lt_of_regular`):
   every successor of an infinite cardinal in `M` is a regular uncountable cardinal in `M`, and
   a `< θ`-sized union of `< θ`-sized sets has size `< θ`.
2. **Cumulative Hierarchy `vStageIn M α` and `H(θ)^M` (`heredCardLtIn M θ`)**:
   proves `x ∈ vStageIn M α ↔ x ∈ M ∧ x.rank < α.rank`, the rank surjection from `tc x`,
   `heredCardLtIn_mem`, `mem_heredCardLtIn`, and full closure of `H(θ)^M` (transitivity, `ω`,
   `ω₁^M`, pairs, unions, products, finite sequences, subsets of size `< θ`, and existence of
   arbitrarily large regular uncountable `θ ∈ M`).
3. **Internal Satisfaction & Downward Löwenheim–Skolem in Any `TransitiveModel M`**:
   proves `codedFormulas_mem`, `isCountableIn_codedFormulas`, `satRel_mem`,
   `exists_strictWellOrder_mem`, `IsElemSubmodel`, `IsCountableElemSubmodel`, and
   `exists_countable_elemSubmodel` without assuming `V = L`.
4. **Elementary Submodel Reflection & Closure** for `N ≺ H(θ)^M`:
   general unique-definition reflection (`elemSubmodel_mem_of_unique_def`,
   `elemSubmodel_sep_mem`), closure under pairs, projections, unions, `ω ⊆ N`,
   `elemSubmodel_countable_subset`, `elemSubmodel_aleph1In_mem`,
   `elemSubmodel_inter_aleph1In_isOrdinal`, `elemSubmodel_dense_witness`, and
   `elemSubmodel_exists_maxAntichain_in`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Helper: any `PureDelta0` predicate is `DefinablePred M`. -/
theorem PureDelta0.toDefinablePred {P : (ℕ → ZFSet.{u}) → Prop} (h : PureDelta0 P) :
    DefinablePred M P := by
  obtain ⟨φ, _, hφ⟩ := h
  refine ⟨φ.reindex (2 * ·), fun _ => ∅, fun _ => TransitiveModel.empty_mem M, fun ρ hρ => ?_⟩
  rw [realize_reindex]
  have hcomp : interleave ρ (fun _ => ∅) ∘ (2 * ·) = ρ := by
    funext i; exact interleave_even ρ (fun _ => ∅) i
  rw [hcomp]
  exact (hφ M TransitiveModel.trans ρ hρ).symm

/-- The union of two ordinals is an ordinal. -/
theorem isOrdinal_union {α β : ZFSet.{u}} (hα : ZFSet.IsOrdinal α) (hβ : ZFSet.IsOrdinal β) :
    ZFSet.IsOrdinal (α ∪ β) := by
  rcases ZFSet.IsOrdinal.mem_trichotomous hα hβ with hlt | rfl | hgt
  · have : α ∪ β = β := ZFSet.ext fun z => by
      rw [ZFSet.mem_union]
      exact ⟨fun h => h.elim (fun hz => hβ.isTransitive _ hlt hz) id, Or.inr⟩
    rw [this]; exact hβ
  · have : α ∪ α = α := ZFSet.ext fun z => by
      rw [ZFSet.mem_union]; exact ⟨fun h => h.elim id id, Or.inl⟩
    rw [this]; exact hα
  · have : α ∪ β = α := ZFSet.ext fun z => by
      rw [ZFSet.mem_union]
      exact ⟨fun h => h.elim id (fun hz => hα.isTransitive _ hgt hz), Or.inl⟩
    rw [this]; exact hα

/-- If `α, β ∈ θ` and `θ` is an ordinal, then `α ∪ β ∈ θ`. -/
theorem union_mem_of_isOrdinal {θ α β : ZFSet.{u}} (hθ : ZFSet.IsOrdinal θ)
    (hα : α ∈ θ) (hβ : β ∈ θ) : α ∪ β ∈ θ := by
  rcases ZFSet.IsOrdinal.mem_trichotomous (hθ.mem hα) (hθ.mem hβ) with hlt | rfl | hgt
  · have : α ∪ β = β := ZFSet.ext fun z => by
      rw [ZFSet.mem_union]
      exact ⟨fun h => h.elim (fun hz => (hθ.mem hβ).isTransitive _ hlt hz) id, Or.inr⟩
    rw [this]; exact hβ
  · have : α ∪ α = α := ZFSet.ext fun z => by
      rw [ZFSet.mem_union]; exact ⟨fun h => h.elim id id, Or.inl⟩
    rw [this]; exact hα
  · have : α ∪ β = α := ZFSet.ext fun z => by
      rw [ZFSet.mem_union]
      exact ⟨fun h => h.elim id (fun hz => (hθ.mem hα).isTransitive _ hgt hz), Or.inl⟩
    rw [this]; exact hα

/-! ## Section 1: Internal Cardinality `cardIn` and Regular Cardinals -/

section CardinalsAndRegularity

/-- Every `x ∈ M` injects into some ordinal in `M` (via Choice). -/
theorem exists_ordinal_hasInjectionIn {x : ZFSet.{u}} (hx : x ∈ M) :
    ∃ α ∈ M, ZFSet.IsOrdinal α ∧ HasInjectionIn M x α := by
  obtain ⟨α, hαM, hαOrd, f, hfM, hfFunc, hfSurj⟩ := TransitiveModel.choice hx
  exact ⟨α, hαM, hαOrd, hasInjectionIn_of_hasSurjectionIn hx hαM ⟨f, hfM, hfFunc, hfSurj⟩⟩

/-- Set of ordinal ranks of ordinals `α ∈ M` into which `x` injects inside `M`. -/
def cardSet (M : Set ZFSet.{u}) (x : ZFSet.{u}) : Set Ordinal.{u} :=
  { α | α.toZFSet ∈ M ∧ HasInjectionIn M x α.toZFSet }

theorem cardSet_nonempty {x : ZFSet.{u}} (hx : x ∈ M) : (cardSet M x).Nonempty := by
  obtain ⟨α, hαM, hαOrd, hinj⟩ := exists_ordinal_hasInjectionIn (M := M) hx
  exact ⟨α.rank, hαOrd.toZFSet_rank_eq.symm ▸ hαM, hαOrd.toZFSet_rank_eq.symm ▸ hinj⟩

open scoped Classical in
/-- The internal cardinality `|x|^M`: the least ordinal `κ ∈ M` into which `x` injects in `M`. -/
def cardIn (M : Set ZFSet.{u}) [TransitiveModel M] (x : ZFSet.{u}) : ZFSet.{u} :=
  if hx : x ∈ M then
    (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) (cardSet M x)
      (cardSet_nonempty hx)).toZFSet
  else ∅

theorem cardIn_mem {x : ZFSet.{u}} (hx : x ∈ M) : cardIn M x ∈ M := by
  simp only [cardIn, hx, ↓reduceDIte]
  exact (WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) (cardSet M x)
    (cardSet_nonempty hx)).1

theorem isOrdinal_cardIn {x : ZFSet.{u}} (hx : x ∈ M) : ZFSet.IsOrdinal (cardIn M x) := by
  simp only [cardIn, hx, ↓reduceDIte]
  exact ZFSet.isOrdinal_toZFSet _

theorem hasInjectionIn_cardIn {x : ZFSet.{u}} (hx : x ∈ M) :
    HasInjectionIn M x (cardIn M x) := by
  simp only [cardIn, hx, ↓reduceDIte]
  exact (WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) (cardSet M x)
    (cardSet_nonempty hx)).2

theorem cardIn_le_of_hasInjectionIn {x α : ZFSet.{u}} (hx : x ∈ M) (hαM : α ∈ M)
    (hαOrd : ZFSet.IsOrdinal α) (hinj : HasInjectionIn M x α) :
    cardIn M x ⊆ α := by
  have hκOrd := isOrdinal_cardIn (M := M) hx
  rcases ZFSet.IsOrdinal.mem_trichotomous hκOrd hαOrd with hlt | heq | hgt
  · exact hαOrd.isTransitive _ hlt
  · exact heq ▸ fun _ h => h
  · exfalso
    simp only [cardIn, hx, ↓reduceDIte] at hgt
    have hlt : α.rank < WellFounded.min (wellFounded_lt (α := Ordinal.{u}))
        (cardSet M x) (cardSet_nonempty hx) := by
      have := ZFSet.rank_lt_of_mem hgt
      rwa [Ordinal.rank_toZFSet] at this
    exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) (cardSet M x)
      ⟨hαOrd.toZFSet_rank_eq.symm ▸ hαM, hαOrd.toZFSet_rank_eq.symm ▸ hinj⟩ hlt

theorem isCardinalIn_cardIn {x : ZFSet.{u}} (hx : x ∈ M) : IsCardinalIn M (cardIn M x) := by
  refine ⟨isOrdinal_cardIn hx, fun α hα hinj => ?_⟩
  have hκM := cardIn_mem (M := M) hx
  have hαM := TransitiveModel.trans hκM hα
  have hαOrd := (isOrdinal_cardIn (M := M) hx).mem hα
  have hsub := cardIn_le_of_hasInjectionIn hx hαM hαOrd
    (hasInjectionIn_trans hx hκM hαM (hasInjectionIn_cardIn hx) hinj)
  exact ZFSet.mem_irrefl α (hsub hα)

theorem cardIn_mem_iff {x θ : ZFSet.{u}} (hx : x ∈ M) (hθM : θ ∈ M)
    (hθOrd : ZFSet.IsOrdinal θ) :
    cardIn M x ∈ θ ↔ ∃ κ ∈ θ, HasInjectionIn M x κ := by
  constructor
  · intro h
    exact ⟨cardIn M x, h, hasInjectionIn_cardIn hx⟩
  · rintro ⟨κ, hκθ, hinj⟩
    have hκM := TransitiveModel.trans hθM hκθ
    have hκOrd := hθOrd.mem hκθ
    have hsub := cardIn_le_of_hasInjectionIn hx hκM hκOrd hinj
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_cardIn (M := M) hx) hκOrd with
      hlt | heq | hgt
    · exact hθOrd.isTransitive.mem_trans hlt hκθ
    · exact heq ▸ hκθ
    · exact (ZFSet.mem_irrefl κ (hsub hgt)).elim

theorem definable2_cardIn : Definable2 M (fun x κ => κ = cardIn M x) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hExInj : DefinablePred M (fun ρ => HasInjectionIn M (ρ 0) (ρ 1)) :=
    DefinablePred.ex (Delta0Pred.isInjection hTrans hNe 1 2 0).toDefinable
  have hDef : DefinablePred M (fun ρ =>
      ZFSet.IsOrdinal (ρ 1) ∧ HasInjectionIn M (ρ 0) (ρ 1) ∧
      ∀ α ∈ ρ 1, ¬ HasInjectionIn M (ρ 0) α) :=
    (Delta0Pred.isOrdinal hTrans hNe 1).toDefinable.and
      (hExInj.and (DefinablePred.ball hTrans 1
        (hExInj.reindex (fun | 0 => 1 | 1 => 0 | n => n)).not))
  refine hDef.of_iff fun ρ hρ => ?_
  have hxM := hρ 0
  have hκM := hρ 1
  constructor
  · rintro ⟨hκOrd, hinj, hmin⟩
    have hsub := cardIn_le_of_hasInjectionIn hxM hκM hκOrd hinj
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_cardIn (M := M) hxM) hκOrd with
      hlt | heq | hgt
    · exact (hmin _ hlt (hasInjectionIn_cardIn hxM)).elim
    · exact heq.symm
    · exact (ZFSet.mem_irrefl _ (hsub hgt)).elim
  · intro heq
    rw [heq]
    refine ⟨isOrdinal_cardIn hxM, hasInjectionIn_cardIn hxM, fun α hα hinj => ?_⟩
    have hαM := hTrans (cardIn_mem hxM) hα
    have hαOrd := (isOrdinal_cardIn (M := M) hxM).mem hα
    exact ZFSet.mem_irrefl α (cardIn_le_of_hasInjectionIn hxM hαM hαOrd hinj hα)

/-- If `a` injects into an infinite cardinal `μ ∈ M`, `F ∈ M` is a function on `a`, and every
`apply F x` (`x ∈ a`) injects into `μ`, then `⋃₀ (ran F)` injects into `μ` inside `M`. -/
theorem hasInjectionIn_sUnion_of_indexed_card {μ a F : ZFSet.{u}}
    (hμM : μ ∈ M) (hμCard : IsCardinalIn M μ) (hWμ : ZFSet.omega.{u} ⊆ μ)
    (haM : a ∈ M) (haμ : HasInjectionIn M a μ)
    (hFM : F ∈ M) (hFFn : IsFunction F) (hFdom : dom F = a)
    (hmem : ∀ x ∈ a, HasInjectionIn M (apply F x) μ) :
    HasInjectionIn M (ZFSet.sUnion (ran F)) μ := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  let U := ZFSet.sUnion (ran F)
  have hUM : U ∈ M := TransitiveModel.sUnion_mem (ran_mem hFM)
  let P := TransitiveModel.powersetIn M (ZFSet.prod U μ)
  have hPM : P ∈ M := TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hUM hμM)
  obtain ⟨γ, hγM, hγOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice hPM
  obtain ⟨ea, heaM, heaInj⟩ := haμ
  -- For each `y ∈ U`, map `y` to `(ea(x), g_x(y)) ∈ μ × μ` where:
  -- `x ∈ a` minimizes `ea(x)` among `x ∈ a` with `y ∈ apply F x`, and
  -- `g_x` is the `e`-least injection `apply F x ↪ μ`.
  let h := ZFSet.sep (fun p =>
    ∃ y ∈ U, ∃ u ∈ μ, ∃ v ∈ μ, p = ZFSet.pair y (ZFSet.pair u v) ∧
      ∃ x ∈ a, ∃ s ∈ ran F, ZFSet.pair x s ∈ F ∧ y ∈ s ∧ ZFSet.pair x u ∈ ea ∧
        (∀ x' ∈ a, ∀ s' ∈ ran F, ZFSet.pair x' s' ∈ F → y ∈ s' →
          ∀ u' ∈ u, ZFSet.pair x' u' ∉ ea) ∧
        (∃ ξ ∈ γ, ∃ g ∈ P, ZFSet.pair ξ g ∈ e ∧ IsInjection s μ g ∧ ZFSet.pair y v ∈ g ∧
          ∀ η ∈ ξ, ∀ g' ∈ P, ZFSet.pair η g' ∈ e → ¬ IsInjection s μ g'))
    (ZFSet.prod U (ZFSet.prod μ μ))
  have hhM : h ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=p, 1=U, 2=μ, 3=a, 4=F, 5=ea, 6=γ, 7=P, 8=e`
        ∃ y ∈ ρ 1, ∃ u ∈ ρ 2, ∃ v ∈ ρ 2, ρ 0 = ZFSet.pair y (ZFSet.pair u v) ∧
          ∃ x ∈ ρ 3, ∃ s ∈ ran (ρ 4), ZFSet.pair x s ∈ ρ 4 ∧ y ∈ s ∧ ZFSet.pair x u ∈ ρ 5 ∧
            (∀ x' ∈ ρ 3, ∀ s' ∈ ran (ρ 4), ZFSet.pair x' s' ∈ ρ 4 → y ∈ s' →
              ∀ u' ∈ u, ZFSet.pair x' u' ∉ ρ 5) ∧
            (∃ ξ ∈ ρ 6, ∃ g ∈ ρ 7, ZFSet.pair ξ g ∈ ρ 8 ∧
              (ZFSet.IsFunc s (ρ 2) g ∧
                ∀ z₁ ∈ s, ∀ z₂ ∈ s, ∀ w ∈ ρ 2,
                  ZFSet.pair z₁ w ∈ g → ZFSet.pair z₂ w ∈ g → z₁ = z₂) ∧
              ZFSet.pair y v ∈ g ∧
              ∀ η ∈ ξ, ∀ g' ∈ ρ 7, ZFSet.pair η g' ∈ ρ 8 →
                ¬ (ZFSet.IsFunc s (ρ 2) g' ∧
                  ∀ z₁ ∈ s, ∀ z₂ ∈ s, ∀ w ∈ ρ 2,
                    ZFSet.pair z₁ w ∈ g' → ZFSet.pair z₂ w ∈ g' → z₁ = z₂))) := by
      have hInj (sIdx μIdx gIdx : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ZFSet.IsFunc (ρ sIdx) (ρ μIdx) (ρ gIdx) ∧
          ∀ z₁ ∈ ρ sIdx, ∀ z₂ ∈ ρ sIdx, ∀ w ∈ ρ μIdx,
            ZFSet.pair z₁ w ∈ ρ gIdx → ZFSet.pair z₂ w ∈ ρ gIdx → z₁ = z₂) :=
        (PureDelta0.isFunc sIdx μIdx gIdx).and
          (PureDelta0.ball sIdx (PureDelta0.ball (sIdx + 1) (PureDelta0.ball (μIdx + 2)
            ((PureDelta0.pair_mem 2 0 (gIdx + 3)).imp
              ((PureDelta0.pair_mem 1 0 (gIdx + 3)).imp (PureDelta0.eq 2 1))))))
      -- Indices inside `bex 1 (y)` (+1), `bex 3 (u)` (+2), `bex 4 (v)` (+3):
      -- `0=v, 1=u, 2=y, 3=p, 4=U, 5=μ, 6=a, 7=F, 8=ea, 9=γ, 10=P, 11=e`
      -- Inside `bex 6 (x)` (+4), `bex_ran 8 (s)` (+5):
      -- `0=s, 1=x, 2=v, 3=u, 4=y, 5=p, 6=U, 7=μ, 8=a, 9=F, 10=ea, 11=γ, 12=P, 13=e`
      have hMinU := PureDelta0.ball 8 (PureDelta0.ball_ran 10
        ((PureDelta0.pair_mem 1 0 11).imp
          ((PureDelta0.mem 6 0).imp
            (PureDelta0.ball 5 (PureDelta0.pair_mem 2 0 13).not))))
      -- Inside `bex 11 (ξ)` (+6), `bex 13 (g)` (+7):
      -- `0=g, 1=ξ, 2=s, 3=x, 4=v, 5=u, 6=y, 7=p, 8=U, 9=μ, 10=a, 11=F, 12=ea, 13=γ, 14=P, 15=e`
      have hMinG := PureDelta0.ball 1 (PureDelta0.ball 15
        ((PureDelta0.pair_mem 1 0 17).imp (hInj 4 11 0).not))
      have hExG := PureDelta0.bex 11 (PureDelta0.bex 13
        ((PureDelta0.pair_mem 1 0 15).and
          ((hInj 2 9 0).and ((PureDelta0.pair_mem 6 4 0).and hMinG))))
      have hPairYUV : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ρ 3 = ZFSet.pair (ρ 2) (ZFSet.pair (ρ 1) (ρ 0))) :=
        (PureDelta0.bex_pair 3 ((PureDelta0.eq 1 4).and (PureDelta0.isPair 3 2 0))).of_iff fun ρ =>
          ⟨fun ⟨a, b, hEq, h1, h2⟩ => by
            simp only [envCons_zero, envCons_succ] at h1 h2; rw [h1, h2] at hEq; exact hEq,
           fun hEq => ⟨ρ 2, ZFSet.pair (ρ 1) (ρ 0), hEq, rfl, rfl⟩⟩
      exact PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 4
        (hPairYUV.and (PureDelta0.bex 6 (PureDelta0.bex_ran 8
          ((PureDelta0.pair_mem 1 0 9).and
            ((PureDelta0.mem 4 0).and
              ((PureDelta0.pair_mem 1 3 10).and (hMinU.and hExG)))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [U, μ, a, F, ea, γ, P, e] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
        IsInjection]) (TransitiveModel.prod_mem hUM (TransitiveModel.prod_mem hμM hμM))
  have hhmem : ∀ y u v, ZFSet.pair y (ZFSet.pair u v) ∈ h ↔
      y ∈ U ∧ u ∈ μ ∧ v ∈ μ ∧
      ∃ x ∈ a, ∃ s ∈ ran F, ZFSet.pair x s ∈ F ∧ y ∈ s ∧ ZFSet.pair x u ∈ ea ∧
        (∀ x' ∈ a, ∀ s' ∈ ran F, ZFSet.pair x' s' ∈ F → y ∈ s' →
          ∀ u' ∈ u, ZFSet.pair x' u' ∉ ea) ∧
        (∃ ξ ∈ γ, ∃ g ∈ P, ZFSet.pair ξ g ∈ e ∧ IsInjection s μ g ∧ ZFSet.pair y v ∈ g ∧
          ∀ η ∈ ξ, ∀ g' ∈ P, ZFSet.pair η g' ∈ e → ¬ IsInjection s μ g') := by
    intro y u v
    simp only [h, ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨⟨hyU, huμ, hvμ⟩, y', _, u', _, v', _, hp, rest⟩
      obtain ⟨rfl, hp2⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
      exact ⟨hyU, huμ, hvμ, rest⟩
    · rintro ⟨hyU, huμ, hvμ, rest⟩
      exact ⟨⟨hyU, huμ, hvμ⟩, y, hyU, u, huμ, v, hvμ, rfl, rest⟩
  have hInjProd : HasInjectionIn M U (ZFSet.prod μ μ) := by
    refine ⟨h, hhM, ⟨ZFSet.sep_subset, fun y hyU => ?_⟩, fun y₁ _ y₂ _ uv _ h1 h2 => ?_⟩
    · obtain ⟨s₀, hs₀ran, hys₀⟩ := ZFSet.mem_sUnion.mp hyU
      obtain ⟨x₀, hx₀s₀⟩ := mem_ran.mp hs₀ran
      have hx₀a : x₀ ∈ a := hFdom ▸ mem_dom.mpr ⟨s₀, hx₀s₀⟩
      obtain ⟨u₀, hx₀u₀, _⟩ := heaInj.1.2 x₀ hx₀a
      have hu₀μ : u₀ ∈ μ := (ZFSet.pair_mem_prod.mp (heaInj.1.1 hx₀u₀)).2
      let Su : Set Ordinal.{u} :=
        { rk | ∃ u ∈ μ, rk = u.rank ∧ ∃ x ∈ a, ∃ s ∈ ran F,
          ZFSet.pair x s ∈ F ∧ y ∈ s ∧ ZFSet.pair x u ∈ ea }
      obtain ⟨u, huμ, hurk, x, hxa, s, hsran, hxs, hys, hxu⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) Su
          ⟨u₀.rank, u₀, hu₀μ, rfl, x₀, hx₀a, s₀, hs₀ran, hx₀s₀, hys₀, hx₀u₀⟩
      have hMinU : ∀ x' ∈ a, ∀ s' ∈ ran F, ZFSet.pair x' s' ∈ F → y ∈ s' →
          ∀ u' ∈ u, ZFSet.pair x' u' ∉ ea := fun x' hx' s' hs' hx's' hys' u' hu' hx'u' =>
        WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) Su
          ⟨u', hμCard.1.isTransitive _ huμ hu', rfl, x', hx', s', hs', hx's', hys', hx'u'⟩
          (hurk ▸ ZFSet.rank_lt_of_mem hu')
      have hsEq : s = apply F x := (apply_eq_of_mem hFFn hxs).symm
      obtain ⟨g₀, hg₀M, hg₀Inj⟩ := hmem x hxa
      rw [← hsEq] at hg₀Inj
      have hg₀P : g₀ ∈ P := (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hUM hμM)).mpr
        ⟨hg₀M, fun pr hpr => by
          obtain ⟨z, hzs, w, hwμ, rfl⟩ := ZFSet.mem_prod.mp (hg₀Inj.1.1 hpr)
          exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sUnion.mpr ⟨s, hsran, hzs⟩, hwμ⟩⟩
      obtain ⟨ξ₀, hξ₀γ, hξ₀g₀⟩ := heSurj g₀ hg₀P
      let Sξ : Set Ordinal.{u} :=
        { rk | ∃ ξ ∈ γ, rk = ξ.rank ∧ ∃ g ∈ P, ZFSet.pair ξ g ∈ e ∧ IsInjection s μ g }
      obtain ⟨ξ, hξγ, hξrk, g, hgP, hξg, hgInj⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) Sξ
          ⟨ξ₀.rank, ξ₀, hξ₀γ, rfl, g₀, hg₀P, hξ₀g₀, hg₀Inj⟩
      have hMinG : ∀ η ∈ ξ, ∀ g' ∈ P, ZFSet.pair η g' ∈ e → ¬ IsInjection s μ g' :=
        fun η hη g' hg' hηg' hg'Inj =>
          WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) Sξ
            ⟨η, hγOrd.isTransitive _ hξγ hη, rfl, g', hg', hηg', hg'Inj⟩
            (hξrk ▸ ZFSet.rank_lt_of_mem hη)
      obtain ⟨v, hyv, _⟩ := hgInj.1.2 y hys
      have hvμ : v ∈ μ := (ZFSet.pair_mem_prod.mp (hgInj.1.1 hyv)).2
      refine ⟨ZFSet.pair u v, (hhmem y u v).mpr ⟨hyU, huμ, hvμ, x, hxa, s, hsran, hxs, hys,
        hxu, hMinU, ξ, hξγ, g, hgP, hξg, hgInj, hyv, hMinG⟩, fun uv' huv' => ?_⟩
      obtain ⟨u', hu'μ, v', hv'μ, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp
        (ZFSet.sep_subset huv')).2
      obtain ⟨_, _, _, x', hx'a, s', hs'ran, hx's', hys', hx'u', hMinU',
        ξ', hξ'γ, g', hg'P, hξ'g', hg'Inj, hyv', hMinG'⟩ := (hhmem y u' v').mp huv'
      have huEq : u' = u := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (hμCard.1.mem hu'μ) (hμCard.1.mem huμ) with
          hlt | heq | hgt
        · exact (hMinU x' hx'a s' hs'ran hx's' hys' u' hlt hx'u').elim
        · exact heq
        · exact (hMinU' x hxa s hsran hxs hys u hgt hxu).elim
      subst u'
      have hxEq : x' = x := heaInj.2 x' hx'a x hxa u huμ hx'u' hxu
      subst x'
      have hsEq' : s' = s := hFFn.2 x s' s hx's' hxs
      subst s'
      have hξEq : ξ' = ξ := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξ'γ) (hγOrd.mem hξγ) with
          hlt | heq | hgt
        · exact (hMinG ξ' hlt g' hg'P hξ'g' hg'Inj).elim
        · exact heq
        · exact (hMinG' ξ hgt g hgP hξg hgInj).elim
      subst ξ'
      have hgEq : g' = g := (isFunction_of_isFunc heFunc).2 ξ g' g hξ'g' hξg
      subst g'
      have hvEq : v' = v := (isFunction_of_isFunc hgInj.1).2 y v' v hyv' hyv
      rw [hvEq]
    · obtain ⟨u, huμ, v, hvμ, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp
        (ZFSet.sep_subset h1)).2
      obtain ⟨_, _, _, x₁, hx₁a, s₁, _, hx₁s₁, hy₁s₁, hx₁u, _,
        ξ₁, hξ₁γ, g₁, hg₁P, hξ₁g₁, hg₁Inj, hy₁v, hMinG₁⟩ := (hhmem y₁ u v).mp h1
      obtain ⟨_, _, _, x₂, hx₂a, s₂, _, hx₂s₂, hy₂s₂, hx₂u, _,
        ξ₂, hξ₂γ, g₂, hg₂P, hξ₂g₂, hg₂Inj, hy₂v, hMinG₂⟩ := (hhmem y₂ u v).mp h2
      have hxEq : x₁ = x₂ := heaInj.2 x₁ hx₁a x₂ hx₂a u huμ hx₁u hx₂u
      subst hxEq
      have hsEq : s₁ = s₂ := hFFn.2 x₁ s₁ s₂ hx₁s₁ hx₂s₂
      subst hsEq
      have hξEq : ξ₁ = ξ₂ := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξ₁γ) (hγOrd.mem hξ₂γ) with
          hlt | heq | hgt
        · exact (hMinG₂ ξ₁ hlt g₁ hg₁P hξ₁g₁ hg₁Inj).elim
        · exact heq
        · exact (hMinG₁ ξ₂ hgt g₂ hg₂P hξ₂g₂ hg₂Inj).elim
      subst hξEq
      have hgEq : g₁ = g₂ := (isFunction_of_isFunc heFunc).2 ξ₁ g₁ g₂ hξ₁g₁ hξ₂g₂
      subst hgEq
      exact hg₁Inj.2 y₁ hy₁s₁ y₂ hy₂s₂ v hvμ hy₁v hy₂v
  exact hasInjectionIn_trans hUM (TransitiveModel.prod_mem hμM hμM) hμM hInjProd
    (hasInjectionIn_card_prod_self hμM hμCard hWμ)

/-- An infinite cardinal `θ` is **regular** inside `M` if every function `f : α → θ` in `M` with
`α ∈ θ` is strictly bounded below `θ`. -/
def IsRegularCardinalIn (M : Set ZFSet.{u}) (θ : ZFSet.{u}) : Prop :=
  IsCardinalIn M θ ∧ ZFSet.omega.{u} ⊆ θ ∧
  ∀ α ∈ θ, ∀ f ∈ M, ZFSet.IsFunc α θ f → ∃ β ∈ θ, ∀ ξ ∈ α, apply f ξ ∈ β

/-- For every infinite cardinal `μ ∈ M`, its cardinal successor `cardSuccIn M μ` is a regular
uncountable cardinal in `M`. -/
theorem isRegularCardinalIn_cardSuccIn {μ : ZFSet.{u}} (hμM : μ ∈ M)
    (hμCard : IsCardinalIn M μ) (hWμ : ZFSet.omega.{u} ⊆ μ) :
    IsRegularCardinalIn M (cardSuccIn M μ) ∧ ZFSet.omega.{u} ∈ cardSuccIn M μ := by
  let θ := cardSuccIn M μ
  have hθM : θ ∈ M := cardSuccIn_mem hμM
  have hθCard : IsCardinalIn M θ := isCardinalIn_cardSuccIn hμM
  have hμθ : μ ∈ θ := mem_cardSuccIn_of_isOrdinal hμM hμCard.1
  have hWθMem : ZFSet.omega.{u} ∈ θ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous isOrdinal_omega hμCard.1 with hlt | heq | hgt
    · exact hθCard.1.isTransitive.mem_trans hlt hμθ
    · exact heq ▸ hμθ
    · exact (ZFSet.mem_irrefl _ (hWμ hgt)).elim
  have hWθ : ZFSet.omega.{u} ⊆ θ := hθCard.1.isTransitive _ hWθMem
  have hθLim : IsLimitOrdinal θ := isLimitOrdinal_of_isCardinalIn hθM hθCard hWθ
  refine ⟨⟨hθCard, hWθ, fun α hα f hfM hfFunc => ?_⟩, hWθMem⟩
  have hαM : α ∈ M := TransitiveModel.trans hθM hα
  have hαμ : HasInjectionIn M α μ := hasInjectionIn_of_mem_cardSuccIn hμM hα
  let U := ZFSet.sUnion (ran f)
  have hUM : U ∈ M := TransitiveModel.sUnion_mem (ran_mem hfM)
  have hUOrd : ZFSet.IsOrdinal U := isOrdinal_sUnion fun γ hγ => by
    obtain ⟨ξ, hξγ⟩ := mem_ran.mp hγ
    exact hθCard.1.mem (ZFSet.pair_mem_prod.mp (hfFunc.1 hξγ)).2
  have hUμ : HasInjectionIn M U μ :=
    hasInjectionIn_sUnion_of_indexed_card hμM hμCard hWμ hαM hαμ hfM
      (isFunction_of_isFunc hfFunc) (dom_eq_of_isFunc hfFunc) fun ξ hξ =>
      hasInjectionIn_of_mem_cardSuccIn hμM (apply_mem_codomain hfFunc hξ)
  have hUθ : U ∈ θ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hUOrd hθCard.1 with hlt | heq | hgt
    · exact hlt
    · exfalso
      apply not_hasInjectionIn_cardSuccIn hμM
      change HasInjectionIn M θ μ
      rw [← heq]; exact hUμ
    · exact (not_hasInjectionIn_cardSuccIn hμM
        (hasInjectionIn_trans hθM hUM hμM
          (hasInjectionIn_of_subset hθM (hUOrd.isTransitive _ hgt)) hUμ)).elim
  refine ⟨insert U U, hθLim.2.2 U hUθ, fun ξ hξ => ?_⟩
  have hγθ : apply f ξ ∈ θ := apply_mem_codomain hfFunc hξ
  have hγSubU : apply f ξ ⊆ U := fun z hz =>
    ZFSet.mem_sUnion.mpr ⟨apply f ξ, mem_ran.mpr
      ⟨ξ, pair_apply_mem (isFunction_of_isFunc hfFunc) ((dom_eq_of_isFunc hfFunc).symm ▸ hξ)⟩, hz⟩
  rcases ZFSet.IsOrdinal.mem_trichotomous (hθCard.1.mem hγθ) hUOrd with hlt | heq | hgt
  · exact ZFSet.mem_insert_of_mem _ hlt
  · exact heq ▸ ZFSet.mem_insert _ _
  · exact (ZFSet.mem_irrefl U (hγSubU hgt)).elim

/-- `ω₁^M` is a regular uncountable cardinal in `M`. -/
theorem isRegularCardinalIn_aleph1In : IsRegularCardinalIn M (aleph1In M) :=
  (isRegularCardinalIn_cardSuccIn TransitiveModel.omega_mem (isCardinalIn_alephNatIn 0)
    (fun _ h => h)).1

/-- For any regular uncountable cardinal `θ ∈ M`, if `a ∈ M` has size `< θ` and every `x ∈ a`
has size `< θ`, then `⋃₀ a` has size `< θ`. -/
theorem hasInjectionIn_sUnion_lt_of_regular {θ a : ZFSet.{u}}
    (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (haM : a ∈ M) (haLt : ∃ κ ∈ θ, HasInjectionIn M a κ)
    (hmemLt : ∀ x ∈ a, ∃ κ ∈ θ, HasInjectionIn M x κ) :
    ∃ κ ∈ θ, HasInjectionIn M (ZFSet.sUnion a) κ := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  rcases ZFSet.eq_empty_or_nonempty a with rfl | ⟨x₀, hx₀⟩
  · rw [ZFSet.sUnion_empty]
    exact ⟨ZFSet.omega, hWθ, hasInjectionIn_of_subset (TransitiveModel.empty_mem M)
      (ZFSet.empty_subset _)⟩
  · obtain ⟨α, hαθ, haα⟩ := haLt
    have hαM := hTrans hθM hαθ
    obtain ⟨g, hgM, hgFunc, hgSurj⟩ := hasSurjectionIn_of_hasInjectionIn haM hαM hx₀ haα
    -- Define `f : α → θ` sending `ξ ↦ cardIn M (apply g ξ)`.
    have hCDef := definable2_cardIn (M := M)
    let f := ZFSet.sep (fun p => ∃ ξ ∈ α, ∃ x ∈ a, ZFSet.pair ξ x ∈ g ∧
        ∃ κ ∈ θ, κ = cardIn M x ∧ p = ZFSet.pair ξ κ) (ZFSet.prod α θ)
    have hfM : f ∈ M := by
      have hP : Definable1 M (fun p => ∃ ξ ∈ α, ∃ x ∈ a, ZFSet.pair ξ x ∈ g ∧
          ∃ κ ∈ θ, κ = cardIn M x ∧ p = ZFSet.pair ξ κ) :=
        (DefinablePred.bex_const hTrans hαM
          (DefinablePred.bex_const hTrans haM
            ((Delta0Pred.pair_mem_const hTrans hNe hgM 1 0).toDefinable.and
              (DefinablePred.bex_const hTrans hθM
                ((hCDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
                  (Delta0Pred.isPair hTrans hNe 2 0 3).toDefinable))))).of_iff fun _ _ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ]
      exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem hαM hθM)
    have hfFunc : ZFSet.IsFunc α θ f := by
      refine ⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩
      obtain ⟨x, hξx, _⟩ := hgFunc.2 ξ hξ
      have hxa : x ∈ a := (ZFSet.pair_mem_prod.mp (hgFunc.1 hξx)).2
      have hκθ : cardIn M x ∈ θ :=
        (cardIn_mem_iff (hTrans haM hxa) hθM hθReg.1.1).mpr (hmemLt x hxa)
      refine ⟨cardIn M x, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hκθ⟩,
        ξ, hξ, x, hxa, hξx, cardIn M x, hκθ, rfl, rfl⟩, fun κ' hκ' => ?_⟩
      obtain ⟨_, ξ', _, x', _, hξ'x', _, _, rfl, hp⟩ := ZFSet.mem_sep.mp hκ'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      rw [(isFunction_of_isFunc hgFunc).2 ξ x' x hξ'x' hξx]
    obtain ⟨β, hβθ, hβBd⟩ := hθReg.2.2 α hαθ f hfM hfFunc
    -- Take `γ = ω ∪ α ∪ β ∈ θ`, then `μ = cardIn M γ ∈ θ` is an infinite cardinal `< θ`!
    have hγOrd : ZFSet.IsOrdinal (ZFSet.omega.{u} ∪ α ∪ β) :=
      isOrdinal_union (isOrdinal_union isOrdinal_omega (hθReg.1.1.mem hαθ)) (hθReg.1.1.mem hβθ)
    have hγθ : ZFSet.omega.{u} ∪ α ∪ β ∈ θ :=
      union_mem_of_isOrdinal hθReg.1.1 (union_mem_of_isOrdinal hθReg.1.1 hWθ hαθ) hβθ
    have hγM : ZFSet.omega.{u} ∪ α ∪ β ∈ M := hTrans hθM hγθ
    let μ := cardIn M (ZFSet.omega.{u} ∪ α ∪ β)
    have hμM : μ ∈ M := cardIn_mem hγM
    have hμCard : IsCardinalIn M μ := isCardinalIn_cardIn hγM
    have hμSubγ : μ ⊆ ZFSet.omega.{u} ∪ α ∪ β :=
      cardIn_le_of_hasInjectionIn hγM hγM hγOrd (hasInjectionIn_refl hγM)
    have hμθ : μ ∈ θ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous hμCard.1 hγOrd with hlt | heq | hgt
      · exact hθReg.1.1.isTransitive.mem_trans hlt hγθ
      · exact heq ▸ hγθ
      · exact (ZFSet.mem_irrefl _ (hμSubγ hgt)).elim
    have hWSubγ : ZFSet.omega.{u} ⊆ ZFSet.omega.{u} ∪ α ∪ β := fun z hz =>
      ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inl hz)))
    have hWμ : ZFSet.omega.{u} ⊆ μ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous isOrdinal_omega hμCard.1 with hlt | heq | hgt
      · exact hμCard.1.isTransitive _ hlt
      · exact heq ▸ fun _ h => h
      · exfalso
        have hWInjμ : HasInjectionIn M ZFSet.omega.{u} μ :=
          hasInjectionIn_trans TransitiveModel.omega_mem hγM hμM
            (hasInjectionIn_of_subset TransitiveModel.omega_mem hWSubγ) (hasInjectionIn_cardIn hγM)
        exact (isCardinalIn_alephNatIn 0).2 μ hgt hWInjμ
    have hγμ : HasInjectionIn M (ZFSet.omega.{u} ∪ α ∪ β) μ := hasInjectionIn_cardIn hγM
    have hαμ : HasInjectionIn M α μ :=
      hasInjectionIn_trans hαM hγM hμM (hasInjectionIn_of_subset hαM fun z hz =>
        ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inr hz)))) hγμ
    have hβM : β ∈ M := hTrans hθM hβθ
    have hβμ : HasInjectionIn M β μ :=
      hasInjectionIn_trans hβM hγM hμM (hasInjectionIn_of_subset hβM fun z hz =>
        ZFSet.mem_union.mpr (Or.inr hz)) hγμ
    have hRanG : ran g = a := by
      ext x; rw [mem_ran]
      exact ⟨fun ⟨ξ, hξx⟩ => (ZFSet.pair_mem_prod.mp (hgFunc.1 hξx)).2,
        fun hx => let ⟨ξ, _, hξx⟩ := hgSurj x hx; ⟨ξ, hξx⟩⟩
    refine ⟨μ, hμθ, hRanG ▸ hasInjectionIn_sUnion_of_indexed_card hμM hμCard hWμ hαM hαμ hgM
      (isFunction_of_isFunc hgFunc) (dom_eq_of_isFunc hgFunc) fun ξ hξ => ?_⟩
    have hxa : apply g ξ ∈ a := apply_mem_codomain hgFunc hξ
    have hxM : apply g ξ ∈ M := hTrans haM hxa
    have hfx : apply f ξ = cardIn M (apply g ξ) := by
      have hξx : ZFSet.pair ξ (apply g ξ) ∈ g :=
        pair_apply_mem (isFunction_of_isFunc hgFunc) ((dom_eq_of_isFunc hgFunc).symm ▸ hξ)
      have hκθ : cardIn M (apply g ξ) ∈ θ :=
        (cardIn_mem_iff hxM hθM hθReg.1.1).mpr (hmemLt _ hxa)
      exact apply_eq_of_mem (isFunction_of_isFunc hfFunc)
        (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hκθ⟩, ξ, hξ, apply g ξ, hxa, hξx,
          cardIn M (apply g ξ), hκθ, rfl, rfl⟩)
    have hCβ : cardIn M (apply g ξ) ∈ β := hfx ▸ hβBd ξ hξ
    exact hasInjectionIn_trans hxM (cardIn_mem hxM) hμM (hasInjectionIn_cardIn hxM)
      (hasInjectionIn_trans (cardIn_mem hxM) hβM hμM
        (hasInjectionIn_of_subset (cardIn_mem hxM) ((hθReg.1.1.mem hβθ).isTransitive _ hCβ)) hβμ)

end CardinalsAndRegularity

/-! ## Section 2: Cumulative Hierarchy `vStageIn` and `H(θ)^M` (`heredCardLtIn`) -/

section CumulativeHierarchyAndHTheta

/-- One step of the cumulative hierarchy inside `M`: `V_α^M = ⋃_{β ∈ α} 𝒫^M(V_β^M)`. -/
def vStageStep (M : Set ZFSet.{u}) [TransitiveModel M] (_x r : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun y => ∃ v ∈ ran r, y ⊆ v)
    (TransitiveModel.powersetIn M (ZFSet.sUnion (ran r)))

theorem mem_vStageStep {x r y : ZFSet.{u}} (hr : r ∈ M) :
    y ∈ vStageStep M x r ↔ y ∈ M ∧ ∃ v ∈ ran r, y ⊆ v := by
  unfold vStageStep
  rw [ZFSet.mem_sep, TransitiveModel.mem_powersetIn (TransitiveModel.sUnion_mem (ran_mem hr))]
  constructor
  · rintro ⟨⟨hyM, _⟩, h⟩; exact ⟨hyM, h⟩
  · rintro ⟨hyM, v, hv, hyv⟩
    exact ⟨⟨hyM, fun z hz => ZFSet.mem_sUnion.mpr ⟨v, hv, hyv hz⟩⟩, v, hv, hyv⟩

theorem vStageStep_mem {x r : ZFSet.{u}} (hr : r ∈ M) : vStageStep M x r ∈ M := by
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ v ∈ ran (ρ 1), ρ 0 ⊆ v) :=
    PureDelta0.bex_ran 1 (PureDelta0.subset 1 0)
  have hD1 := hRaw.toDefinable1 (M := M) [r] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ hr)
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero])
    (TransitiveModel.powersetIn_mem (TransitiveModel.sUnion_mem (ran_mem hr)))

theorem definable3_vStageStep : Definable3 M (fun x r z => z = vStageStep M x r) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hRaw1 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∀ y ∈ ρ 2, ∃ v ∈ ran (ρ 1), y ⊆ v) :=
    PureDelta0.ball 2 (PureDelta0.bex_ran 2 (PureDelta0.subset 1 0))
  have hRaw2 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => (∃ v ∈ ran (ρ 2), ρ 0 ⊆ v) → ρ 0 ∈ ρ 3) :=
    (PureDelta0.bex_ran 2 (PureDelta0.subset 1 0)).imp (PureDelta0.mem 0 3)
  have hDef : DefinablePred M (fun ρ =>
      (∀ y ∈ ρ 2, ∃ v ∈ ran (ρ 1), y ⊆ v) ∧
      ∀ y ∈ M, (∃ v ∈ ran (ρ 1), y ⊆ v) → y ∈ ρ 2) :=
    (hRaw1.toDefinablePred (M := M)).and (DefinablePred.all (hRaw2.toDefinablePred (M := M)))
  refine hDef.of_iff fun ρ hρ => ?_
  constructor
  · rintro ⟨h1, h2⟩
    ext y
    rw [mem_vStageStep (hρ 1)]
    exact ⟨fun hy => ⟨hTrans (hρ 2) hy, h1 y hy⟩, fun ⟨hyM, hv⟩ => h2 y hyM hv⟩
  · intro heq; rw [heq]
    exact ⟨fun y hy => ((mem_vStageStep (hρ 1)).mp hy).2,
      fun y hyM hv => (mem_vStageStep (hρ 1)).mpr ⟨hyM, hv⟩⟩

/-- Cumulative hierarchy `V_α^M` inside `M`. -/
def vStageIn (M : Set ZFSet.{u}) [TransitiveModel M] (α : ZFSet.{u}) : ZFSet.{u} :=
  wfRec (vStageStep M) α

theorem vStageIn_mem {α : ZFSet.{u}} (hα : α ∈ M) : vStageIn M α ∈ M :=
  wfRec_mem (fun _ _ _ hr => vStageStep_mem hr) definable3_vStageStep hα

theorem mem_vStageIn_iff {α : ZFSet.{u}} (hαM : α ∈ M) (hαOrd : ZFSet.IsOrdinal α)
    {y : ZFSet.{u}} :
    y ∈ vStageIn M α ↔ y ∈ M ∧ y.rank < α.rank := by
  induction α using ZFSet.inductionOn generalizing y with
  | h α ih =>
    unfold vStageIn
    rw [wfRec_eq]
    have hGrM : wfRecGraph (vStageStep M) α ∈ M :=
      wfRecGraph_mem (fun _ _ _ hr => vStageStep_mem hr) definable3_vStageStep hαM
    rw [mem_vStageStep hGrM]
    refine and_congr_right fun hyM => ?_
    constructor
    · rintro ⟨v, hvRan, hyv⟩
      obtain ⟨β, hβv⟩ := mem_ran.mp hvRan
      obtain ⟨β', hβ'α, hp⟩ := mem_wfRecGraph.mp hβv
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      have hSubRank : y.rank ≤ β.rank := by
        rw [ZFSet.rank_le_iff]
        intro z hzy
        exact ((ih β hβ'α (TransitiveModel.trans hαM hβ'α) (hαOrd.mem hβ'α)).mp (hyv hzy)).2
      exact lt_of_le_of_lt hSubRank (ZFSet.rank_lt_of_mem hβ'α)
    · intro hyrk
      let β := y.rank.toZFSet
      have hβα : β ∈ α := by
        rw [← hαOrd.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff]
        exact ⟨y.rank, hyrk, rfl⟩
      refine ⟨vStageIn M β, mem_ran.mpr ⟨β, mem_wfRecGraph.mpr ⟨β, hβα, rfl⟩⟩, fun z hzy => ?_⟩
      refine (ih β hβα (TransitiveModel.trans hαM hβα) (hαOrd.mem hβα)).mpr
        ⟨TransitiveModel.trans hyM hzy, ?_⟩
      rw [Ordinal.rank_toZFSet]
      exact ZFSet.rank_lt_of_mem hzy

/-- Every ordinal `< x.rank` is the rank of some element of `tc x`. -/
theorem exists_mem_tc_rank_eq (x : ZFSet.{u}) {α : Ordinal.{u}} (hα : α < x.rank) :
    ∃ y ∈ tc x, y.rank = α := by
  induction x using ZFSet.inductionOn generalizing α with
  | h x ih =>
    obtain ⟨z, hzx, hαz⟩ := ZFSet.lt_rank_iff.mp hα
    rcases hαz.eq_or_lt with rfl | hlt
    · exact ⟨z, subset_tc x hzx, rfl⟩
    · obtain ⟨y, hyz, hyrk⟩ := ih z hzx hlt
      exact ⟨y, mem_tc_iff.mpr (Or.inr ⟨z, hzx, hyz⟩), hyrk⟩

/-- Every element of `tc x` has strictly smaller rank than `x`. -/
theorem rank_lt_of_mem_tc {x y : ZFSet.{u}} (hy : y ∈ tc x) : y.rank < x.rank := by
  induction x using ZFSet.inductionOn generalizing y with
  | h x ih =>
    rcases mem_tc_iff.mp hy with hyx | ⟨z, hzx, hyz⟩
    · exact ZFSet.rank_lt_of_mem hyx
    · exact (ih z hzx hyz).trans (ZFSet.rank_lt_of_mem hzx)

/-- If `θ ∈ M` is a cardinal and `tc x` injects into some `κ ∈ θ`, then `x.rank < θ.rank`. -/
theorem rank_lt_of_tc_hasInjectionIn {θ x κ : ZFSet.{u}}
    (hθM : θ ∈ M) (hθCard : IsCardinalIn M θ) (hxM : x ∈ M)
    (hκθ : κ ∈ θ) (hinj : HasInjectionIn M (tc x) κ) :
    x.rank < θ.rank := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  let r := x.rank.toZFSet
  have hrM : r ∈ M := rank_toZFSet_mem hxM
  have hrOrd : ZFSet.IsOrdinal r := ZFSet.isOrdinal_toZFSet _
  have htcM : tc x ∈ M := tc_mem hxM
  -- The rank map `y ↦ y.rank.toZFSet` surjects `tc x` onto `r` inside `M`.
  have hRkDef := definable2_rank (M := M)
  let f := ZFSet.sep (fun p => ∃ y ∈ tc x, ∃ α ∈ r, α = y.rank.toZFSet ∧ p = ZFSet.pair y α)
    (ZFSet.prod (tc x) r)
  have hfM : f ∈ M := by
    have hP : Definable1 M (fun p => ∃ y ∈ tc x, ∃ α ∈ r, α = y.rank.toZFSet ∧
        p = ZFSet.pair y α) :=
      (DefinablePred.bex_const hTrans htcM
        (DefinablePred.bex_const hTrans hrM
          ((hRkDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
            (Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem htcM hrM)
  have hfSurj : IsSurjection (tc x) r f := by
    refine ⟨⟨ZFSet.sep_subset, fun y hy => ?_⟩, fun α hα => ?_⟩
    · have hyr : y.rank.toZFSet ∈ r := Ordinal.toZFSet_mem_toZFSet_iff.mpr (rank_lt_of_mem_tc hy)
      refine ⟨y.rank.toZFSet, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hy, hyr⟩,
        y, hy, y.rank.toZFSet, hyr, rfl, rfl⟩, fun α' hα' => ?_⟩
      obtain ⟨_, y', _, _, _, rfl, hp⟩ := ZFSet.mem_sep.mp hα'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      rfl
    · obtain ⟨a, ha, rfl⟩ := Ordinal.mem_toZFSet_iff.mp hα
      obtain ⟨y, hy, hyrk⟩ := exists_mem_tc_rank_eq x ha
      exact ⟨y, hy, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hy, hα⟩,
        y, hy, a.toZFSet, hα, hyrk ▸ rfl, rfl⟩⟩
  have hrκ : HasInjectionIn M r κ :=
    hasInjectionIn_trans hrM htcM (hTrans hθM hκθ)
      (hasInjectionIn_of_hasSurjectionIn hrM htcM ⟨f, hfM, hfSurj⟩) hinj
  by_contra hge
  have hle : θ.rank ≤ r.rank := by rw [Ordinal.rank_toZFSet]; exact le_of_not_gt hge
  have hθSubr : θ ⊆ r := by
    rcases lt_or_eq_of_le hle with hlt | heq
    · have hθr : θ ∈ r := by
        rw [Ordinal.rank_toZFSet] at hlt
        rw [← hθCard.1.toZFSet_rank_eq]; exact Ordinal.toZFSet_mem_toZFSet_iff.mpr hlt
      exact hrOrd.isTransitive _ hθr
    · have : θ = r := by rw [← hθCard.1.toZFSet_rank_eq, heq, hrOrd.toZFSet_rank_eq]
      exact this ▸ fun _ h => h
  exact hθCard.2 κ hκθ
    (hasInjectionIn_trans hθM hrM (hTrans hθM hκθ) (hasInjectionIn_of_subset hθM hθSubr) hrκ)

/-- `t = tc x` is definable inside `M`. -/
theorem definable2_tc : Definable2 M (fun x t => t = tc x) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hIsTrans (k : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => (ρ k).IsTransitive) :=
    (PureDelta0.ball k (PureDelta0.ball 0 (PureDelta0.mem 0 (k + 2)))).of_iff fun ρ => Iff.rfl
  have hDef : DefinablePred M (fun ρ =>
      ρ 0 ⊆ ρ 1 ∧ (ρ 1).IsTransitive ∧
      ∀ s ∈ M, ρ 0 ⊆ s → s.IsTransitive → ρ 1 ⊆ s) :=
    ((Delta0Pred.subset hTrans hNe 0 1).toDefinable).and
      (((hIsTrans 1).toDefinablePred (M := M)).and
        (DefinablePred.all
          (((Delta0Pred.subset hTrans hNe 1 0).toDefinable).imp
            (((hIsTrans 0).toDefinablePred (M := M)).imp
              (Delta0Pred.subset hTrans hNe 2 0).toDefinable))))
  refine hDef.of_iff fun ρ hρ => ?_
  constructor
  · rintro ⟨hsub, htTrans, hmin⟩
    exact ZFSet.ext fun z =>
      ⟨fun hz => hmin (tc (ρ 0)) (tc_mem (hρ 0)) (subset_tc (ρ 0)) (isTransitive_tc (ρ 0)) hz,
       fun hz => tc_subset_of_isTransitive hsub htTrans hz⟩
  · intro heq; rw [heq]
    exact ⟨subset_tc _, isTransitive_tc _, fun _ _ hsub hs => tc_subset_of_isTransitive hsub hs⟩

/-- Internal `H(θ)^M`: sets `x ∈ M` whose transitive closure has cardinality `< θ` in `M`. -/
def heredCardLtIn (M : Set ZFSet.{u}) [TransitiveModel M] (θ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun x => ∃ κ ∈ θ, HasInjectionIn M (tc x) κ) (vStageIn M θ)

theorem heredCardLtIn_mem {θ : ZFSet.{u}} (hθM : θ ∈ M) : heredCardLtIn M θ ∈ M := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hTcDef := definable2_tc (M := M)
  have hP : Definable1 M (fun x =>
      ∃ t ∈ M, t = tc x ∧ ∃ κ ∈ θ, ∃ f ∈ M, IsInjection t κ f) :=
    (DefinablePred.ex
      ((hTcDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
        (DefinablePred.bex_const hTrans hθM
          (DefinablePred.ex (Delta0Pred.isInjection hTrans hNe 2 1 0).toDefinable)))).of_iff
      fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hP' : Definable1 M (fun x => ∃ κ ∈ θ, HasInjectionIn M (tc x) κ) :=
    hP.of_iff fun ρ hρ =>
      ⟨fun ⟨t, _, ht, κ, hκ, f, hfM, hf⟩ => ⟨κ, hκ, f, hfM, ht ▸ hf⟩,
       fun ⟨κ, hκ, f, hfM, hf⟩ => ⟨tc (ρ 0), tc_mem (hρ 0), rfl, κ, hκ, f, hfM, hf⟩⟩
  exact TransitiveModel.sep_mem_of_definable hP' (vStageIn_mem hθM)

/-- Characterization of `H(θ)^M` for any cardinal `θ ∈ M`: `x ∈ H(θ)^M ↔ x ∈ M ∧ |tc x|^M < θ`. -/
theorem mem_heredCardLtIn {θ x : ZFSet.{u}} (hθM : θ ∈ M) (hθCard : IsCardinalIn M θ) :
    x ∈ heredCardLtIn M θ ↔ x ∈ M ∧ ∃ κ ∈ θ, HasInjectionIn M (tc x) κ := by
  unfold heredCardLtIn
  rw [ZFSet.mem_sep, mem_vStageIn_iff hθM hθCard.1]
  constructor
  · rintro ⟨⟨hxM, _⟩, h⟩; exact ⟨hxM, h⟩
  · rintro ⟨hxM, κ, hκθ, hinj⟩
    exact ⟨⟨hxM, rank_lt_of_tc_hasInjectionIn hθM hθCard hxM hκθ hinj⟩, κ, hκθ, hinj⟩

/-- `H(θ)^M` is transitive for any cardinal `θ ∈ M`. -/
theorem heredCardLtIn_isTransitive {θ : ZFSet.{u}} (hθM : θ ∈ M) (hθCard : IsCardinalIn M θ) :
    (heredCardLtIn M θ).IsTransitive := by
  intro x hx y hyx
  obtain ⟨hxM, κ, hκθ, hinj⟩ := (mem_heredCardLtIn hθM hθCard).mp hx
  have hyM := TransitiveModel.trans hxM hyx
  have hsub : tc y ⊆ tc x := fun z hz => mem_tc_iff.mpr (Or.inr ⟨y, hyx, hz⟩)
  exact (mem_heredCardLtIn hθM hθCard).mpr ⟨hyM, κ, hκθ,
    hasInjectionIn_trans (tc_mem hyM) (tc_mem hxM) (TransitiveModel.trans hθM hκθ)
      (hasInjectionIn_of_subset (tc_mem hyM) hsub) hinj⟩

/-- Every `M`-subset of an element of `H(θ)^M` belongs to `H(θ)^M`. -/
theorem subset_mem_heredCardLtIn_of_mem {θ a b : ZFSet.{u}} (hθM : θ ∈ M)
    (hθCard : IsCardinalIn M θ) (haM : a ∈ M) (hb : b ∈ heredCardLtIn M θ) (hab : a ⊆ b) :
    a ∈ heredCardLtIn M θ := by
  obtain ⟨hbM, κ, hκθ, hinj⟩ := (mem_heredCardLtIn hθM hθCard).mp hb
  have htcSub : tc a ⊆ tc b :=
    tc_subset_of_isTransitive (fun z hz => subset_tc b (hab hz)) (isTransitive_tc b)
  exact (mem_heredCardLtIn hθM hθCard).mpr ⟨haM, κ, hκθ,
    hasInjectionIn_trans (tc_mem haM) (tc_mem hbM) (TransitiveModel.trans hθM hκθ)
      (hasInjectionIn_of_subset (tc_mem haM) htcSub) hinj⟩

/-- Any ordinal `α ∈ θ` belongs to `H(θ)^M` (for any cardinal `θ ∈ M`). -/
theorem ordinal_mem_heredCardLtIn {θ α : ZFSet.{u}} (hθM : θ ∈ M) (hθCard : IsCardinalIn M θ)
    (hαθ : α ∈ θ) : α ∈ heredCardLtIn M θ := by
  have hαM := TransitiveModel.trans hθM hαθ
  have htcEq : tc α = α := ZFSet.ext fun z =>
    ⟨fun hz => tc_subset_of_isTransitive (fun _ h => h) (hθCard.1.mem hαθ).isTransitive hz,
     fun hz => subset_tc α hz⟩
  refine (mem_heredCardLtIn hθM hθCard).mpr ⟨hαM, α, hαθ, ?_⟩
  rw [htcEq]; exact hasInjectionIn_refl hαM

theorem omega_mem_heredCardLtIn {θ : ZFSet.{u}} (hθM : θ ∈ M) (hθCard : IsCardinalIn M θ)
    (hWθ : ZFSet.omega.{u} ∈ θ) : ZFSet.omega.{u} ∈ heredCardLtIn M θ :=
  ordinal_mem_heredCardLtIn hθM hθCard hWθ

theorem aleph1In_mem_heredCardLtIn {θ : ZFSet.{u}} (hθM : θ ∈ M) (hθCard : IsCardinalIn M θ)
    (h1θ : aleph1In M ∈ θ) : aleph1In M ∈ heredCardLtIn M θ :=
  ordinal_mem_heredCardLtIn hθM hθCard h1θ

theorem empty_mem_heredCardLtIn {θ : ZFSet.{u}} (hθM : θ ∈ M) (hθCard : IsCardinalIn M θ)
    (hWθ : ZFSet.omega.{u} ∈ θ) : (∅ : ZFSet.{u}) ∈ heredCardLtIn M θ :=
  heredCardLtIn_isTransitive hθM hθCard _ (omega_mem_heredCardLtIn hθM hθCard hWθ) ZFSet.omega_zero

/-- For a regular uncountable cardinal `θ ∈ M`, any set `a ∈ M` of size `< θ` whose elements all
lie in `H(θ)^M` belongs to `H(θ)^M`. -/
theorem mem_heredCardLtIn_of_subset {θ a : ZFSet.{u}} (hθM : θ ∈ M)
    (hθReg : IsRegularCardinalIn M θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (haM : a ∈ M) (haSub : a ⊆ heredCardLtIn M θ) (haLt : ∃ κ ∈ θ, HasInjectionIn M a κ) :
    a ∈ heredCardLtIn M θ := by
  have hTrans := TransitiveModel.trans (M := M)
  have hTcDef := definable2_tc (M := M)
  -- Collect `F = { tc y | y ∈ a } ∈ M` via Replacement!
  have hFun : ∀ y ∈ a, ∃! t, t ∈ M ∧ t = tc y := fun y hy =>
    ⟨tc y, ⟨tc_mem (hTrans haM hy), rfl⟩, fun _ ⟨_, heq⟩ => heq⟩
  obtain ⟨F, hFM, hF⟩ := TransitiveModel.replacement_of_definable hTcDef haM hFun
  have hFlt : ∃ κ ∈ θ, HasInjectionIn M F κ := by
    obtain ⟨κ, hκθ, haκ⟩ := haLt
    have hκM := hTrans hθM hκθ
    let surj := ZFSet.sep (fun p => ∃ y ∈ a, ∃ t ∈ F, t = tc y ∧ p = ZFSet.pair y t)
      (ZFSet.prod a F)
    have hSurjM : surj ∈ M := by
      have hP : Definable1 M (fun p => ∃ y ∈ a, ∃ t ∈ F, t = tc y ∧ p = ZFSet.pair y t) :=
        (DefinablePred.bex_const hTrans haM
          (DefinablePred.bex_const hTrans hFM
            ((hTcDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
              (Delta0Pred.isPair hTrans TransitiveModel.nonempty 1 0 2).toDefinable))).of_iff
          fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
      exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem haM hFM)
    have hSurj : HasSurjectionIn M a F := by
      refine ⟨surj, hSurjM, ⟨ZFSet.sep_subset, fun y hy => ?_⟩, fun t ht => ?_⟩
      · have htcF : tc y ∈ F := (hF (tc y)).mpr ⟨tc_mem (hTrans haM hy), y, hy, rfl⟩
        refine ⟨tc y, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hy, htcF⟩,
          y, hy, tc y, htcF, rfl, rfl⟩, fun t' ht' => ?_⟩
        obtain ⟨_, y', _, _, _, rfl, hp⟩ := ZFSet.mem_sep.mp ht'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        rfl
      · obtain ⟨_, y, hya, rfl⟩ := (hF t).mp ht
        exact ⟨y, hya, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hya, ht⟩,
          y, hya, tc y, ht, rfl, rfl⟩⟩
    exact ⟨κ, hκθ, hasInjectionIn_trans hFM haM hκM
      (hasInjectionIn_of_hasSurjectionIn hFM haM hSurj) haκ⟩
  have hFmemLt : ∀ t ∈ F, ∃ κ ∈ θ, HasInjectionIn M t κ := fun t ht => by
    obtain ⟨_, y, hya, rfl⟩ := (hF t).mp ht
    exact ((mem_heredCardLtIn hθM hθReg.1).mp (haSub hya)).2
  obtain ⟨κ₁, hκ₁θ, hUκ₁⟩ :=
    hasInjectionIn_sUnion_lt_of_regular hθM hθReg hWθ hFM hFlt hFmemLt
  -- Now `tc a = a ∪ ⋃₀ F = ⋃₀ {a, ⋃₀ F}`, a 2-element union of `< θ`-sized sets!
  have htcEq : tc a = ZFSet.sUnion ({a, ZFSet.sUnion F} : ZFSet.{u}) := by
    ext z
    rw [mem_tc_iff, ZFSet.mem_sUnion]
    constructor
    · rintro (hza | ⟨y, hya, hzy⟩)
      · exact ⟨a, ZFSet.mem_pair.mpr (Or.inl rfl), hza⟩
      · exact ⟨ZFSet.sUnion F, ZFSet.mem_pair.mpr (Or.inr rfl),
          ZFSet.mem_sUnion.mpr ⟨tc y, (hF (tc y)).mpr ⟨tc_mem (hTrans haM hya), y, hya, rfl⟩, hzy⟩⟩
    · rintro ⟨w, hw, hzw⟩
      rcases ZFSet.mem_pair.mp hw with rfl | rfl
      · exact Or.inl hzw
      · obtain ⟨t, htF, hzt⟩ := ZFSet.mem_sUnion.mp hzw
        obtain ⟨_, y, hya, rfl⟩ := (hF t).mp htF
        exact Or.inr ⟨y, hya, hzt⟩
  have hPairM : ({a, ZFSet.sUnion F} : ZFSet.{u}) ∈ M :=
    TransitiveModel.upair_mem haM (TransitiveModel.sUnion_mem hFM)
  have hPairLt : ∃ κ ∈ θ, HasInjectionIn M ({a, ZFSet.sUnion F} : ZFSet.{u}) κ :=
    ⟨ZFSet.omega, hWθ, isCountableIn_upair haM (TransitiveModel.sUnion_mem hFM)⟩
  have hPairMemLt : ∀ w ∈ ({a, ZFSet.sUnion F} : ZFSet.{u}), ∃ κ ∈ θ, HasInjectionIn M w κ := by
    intro w hw; rcases ZFSet.mem_pair.mp hw with rfl | rfl
    · exact haLt
    · exact ⟨κ₁, hκ₁θ, hUκ₁⟩
  obtain ⟨κ, hκθ, hκInj⟩ :=
    hasInjectionIn_sUnion_lt_of_regular hθM hθReg hWθ hPairM hPairLt hPairMemLt
  exact (mem_heredCardLtIn hθM hθReg.1).mpr ⟨haM, κ, hκθ, htcEq ▸ hκInj⟩

theorem upair_mem_heredCardLtIn {θ x y : ZFSet.{u}} (hθM : θ ∈ M)
    (hθReg : IsRegularCardinalIn M θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (hx : x ∈ heredCardLtIn M θ) (hy : y ∈ heredCardLtIn M θ) :
    ({x, y} : ZFSet.{u}) ∈ heredCardLtIn M θ := by
  have hxM := ((mem_heredCardLtIn hθM hθReg.1).mp hx).1
  have hyM := ((mem_heredCardLtIn hθM hθReg.1).mp hy).1
  exact mem_heredCardLtIn_of_subset hθM hθReg hWθ (TransitiveModel.upair_mem hxM hyM)
    (fun z hz => by rcases ZFSet.mem_pair.mp hz with rfl | rfl <;> assumption)
    ⟨ZFSet.omega, hWθ, isCountableIn_upair hxM hyM⟩

theorem singleton_mem_heredCardLtIn {θ x : ZFSet.{u}} (hθM : θ ∈ M)
    (hθReg : IsRegularCardinalIn M θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (hx : x ∈ heredCardLtIn M θ) : ({x} : ZFSet.{u}) ∈ heredCardLtIn M θ := by
  simpa only [ZFSet.pair_eq_singleton] using upair_mem_heredCardLtIn hθM hθReg hWθ hx hx

theorem pair_mem_heredCardLtIn {θ x y : ZFSet.{u}} (hθM : θ ∈ M)
    (hθReg : IsRegularCardinalIn M θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (hx : x ∈ heredCardLtIn M θ) (hy : y ∈ heredCardLtIn M θ) :
    ZFSet.pair x y ∈ heredCardLtIn M θ :=
  upair_mem_heredCardLtIn hθM hθReg hWθ
    (singleton_mem_heredCardLtIn hθM hθReg hWθ hx)
    (upair_mem_heredCardLtIn hθM hθReg hWθ hx hy)

theorem sUnion_mem_heredCardLtIn {θ a : ZFSet.{u}} (hθM : θ ∈ M)
    (hθReg : IsRegularCardinalIn M θ) (_hWθ : ZFSet.omega.{u} ∈ θ)
    (ha : a ∈ heredCardLtIn M θ) : ZFSet.sUnion a ∈ heredCardLtIn M θ := by
  obtain ⟨haM, κ, hκθ, hinj⟩ := (mem_heredCardLtIn hθM hθReg.1).mp ha
  have hSub : ZFSet.sUnion a ⊆ tc a := fun z hz => by
    obtain ⟨y, hya, hzy⟩ := ZFSet.mem_sUnion.mp hz
    exact mem_tc_iff.mpr (Or.inr ⟨y, hya, subset_tc y hzy⟩)
  have htcSub : tc (ZFSet.sUnion a) ⊆ tc a := tc_subset_of_isTransitive hSub (isTransitive_tc a)
  exact (mem_heredCardLtIn hθM hθReg.1).mpr ⟨TransitiveModel.sUnion_mem haM, κ, hκθ,
    hasInjectionIn_trans (tc_mem (TransitiveModel.sUnion_mem haM)) (tc_mem haM)
      (TransitiveModel.trans hθM hκθ)
      (hasInjectionIn_of_subset (tc_mem (TransitiveModel.sUnion_mem haM)) htcSub) hinj⟩

theorem union_mem_heredCardLtIn {θ x y : ZFSet.{u}} (hθM : θ ∈ M)
    (hθReg : IsRegularCardinalIn M θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (hx : x ∈ heredCardLtIn M θ) (hy : y ∈ heredCardLtIn M θ) :
    x ∪ y ∈ heredCardLtIn M θ := by
  have : x ∪ y = ZFSet.sUnion ({x, y} : ZFSet.{u}) := by
    ext z; simp only [ZFSet.mem_union, ZFSet.sUnion_pair]
  rw [this]
  exact sUnion_mem_heredCardLtIn hθM hθReg hWθ (upair_mem_heredCardLtIn hθM hθReg hWθ hx hy)

theorem insert_mem_heredCardLtIn {θ x y : ZFSet.{u}} (hθM : θ ∈ M)
    (hθReg : IsRegularCardinalIn M θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (hx : x ∈ heredCardLtIn M θ) (hy : y ∈ heredCardLtIn M θ) :
    insert x y ∈ heredCardLtIn M θ := by
  rw [ZFSet.insert_eq]
  exact union_mem_heredCardLtIn hθM hθReg hWθ (singleton_mem_heredCardLtIn hθM hθReg hWθ hx) hy

theorem prod_mem_heredCardLtIn {θ a b : ZFSet.{u}} (hθM : θ ∈ M)
    (hθReg : IsRegularCardinalIn M θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (ha : a ∈ heredCardLtIn M θ) (hb : b ∈ heredCardLtIn M θ) :
    ZFSet.prod a b ∈ heredCardLtIn M θ := by
  have hTrans := TransitiveModel.trans (M := M)
  obtain ⟨haM, κ₁, hκ₁θ, haInj⟩ := (mem_heredCardLtIn hθM hθReg.1).mp ha
  obtain ⟨hbM, κ₂, hκ₂θ, hbInj⟩ := (mem_heredCardLtIn hθM hθReg.1).mp hb
  have haκ₁ : HasInjectionIn M a κ₁ :=
    hasInjectionIn_trans haM (tc_mem haM) (hTrans hθM hκ₁θ)
      (hasInjectionIn_of_subset haM (subset_tc a)) haInj
  have hbκ₂ : HasInjectionIn M b κ₂ :=
    hasInjectionIn_trans hbM (tc_mem hbM) (hTrans hθM hκ₂θ)
      (hasInjectionIn_of_subset hbM (subset_tc b)) hbInj
  -- Bound `|a × b|` using an infinite cardinal `μ < θ` above `ω, κ₁, κ₂`.
  let γ := ZFSet.omega.{u} ∪ κ₁ ∪ κ₂
  have hγθ : γ ∈ θ :=
    union_mem_of_isOrdinal hθReg.1.1 (union_mem_of_isOrdinal hθReg.1.1 hWθ hκ₁θ) hκ₂θ
  have hγM : γ ∈ M := hTrans hθM hγθ
  have hγOrd : ZFSet.IsOrdinal γ :=
    isOrdinal_union (isOrdinal_union isOrdinal_omega (hθReg.1.1.mem hκ₁θ)) (hθReg.1.1.mem hκ₂θ)
  let μ := cardIn M γ
  have hμM : μ ∈ M := cardIn_mem hγM
  have hμCard : IsCardinalIn M μ := isCardinalIn_cardIn hγM
  have hμSubγ : μ ⊆ γ := cardIn_le_of_hasInjectionIn hγM hγM hγOrd (hasInjectionIn_refl hγM)
  have hμθ : μ ∈ θ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hμCard.1 hγOrd with hlt | heq | hgt
    · exact hθReg.1.1.isTransitive.mem_trans hlt hγθ
    · exact heq ▸ hγθ
    · exact (ZFSet.mem_irrefl _ (hμSubγ hgt)).elim
  have hWμ : ZFSet.omega.{u} ⊆ μ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous isOrdinal_omega hμCard.1 with hlt | heq | hgt
    · exact hμCard.1.isTransitive _ hlt
    · exact heq ▸ fun _ h => h
    · exfalso
      have hWInjμ : HasInjectionIn M ZFSet.omega.{u} μ :=
        hasInjectionIn_trans TransitiveModel.omega_mem hγM hμM
          (hasInjectionIn_of_subset TransitiveModel.omega_mem fun z hz =>
            ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inl hz))))
          (hasInjectionIn_cardIn hγM)
      exact (isCardinalIn_alephNatIn 0).2 μ hgt hWInjμ
  have haμ : HasInjectionIn M a μ :=
    hasInjectionIn_trans haM (hTrans hθM hκ₁θ) hμM haκ₁
      (hasInjectionIn_trans (hTrans hθM hκ₁θ) hγM hμM
        (hasInjectionIn_of_subset (hTrans hθM hκ₁θ) fun z hz =>
          ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inr hz))))
        (hasInjectionIn_cardIn hγM))
  have hbμ : HasInjectionIn M b μ :=
    hasInjectionIn_trans hbM (hTrans hθM hκ₂θ) hμM hbκ₂
      (hasInjectionIn_trans (hTrans hθM hκ₂θ) hγM hμM
        (hasInjectionIn_of_subset (hTrans hθM hκ₂θ) fun z hz =>
          ZFSet.mem_union.mpr (Or.inr hz)) (hasInjectionIn_cardIn hγM))
  -- Build injection `a × b ↪ μ × μ ↪ μ`.
  have hProdInj : HasInjectionIn M (ZFSet.prod a b) μ := by
    obtain ⟨f, hfM, hfInj⟩ := haμ
    obtain ⟨g, hgM, hgInj⟩ := hbμ
    let h := ZFSet.sep (fun p => ∃ x ∈ a, ∃ y ∈ b, ∃ u ∈ μ, ∃ v ∈ μ,
        ZFSet.pair x u ∈ f ∧ ZFSet.pair y v ∈ g ∧
        p = ZFSet.pair (ZFSet.pair x y) (ZFSet.pair u v))
      (ZFSet.prod (ZFSet.prod a b) (ZFSet.prod μ μ))
    have hhM : h ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ x ∈ ρ 1, ∃ y ∈ ρ 2, ∃ u ∈ ρ 3, ∃ v ∈ ρ 3,
            ZFSet.pair x u ∈ ρ 4 ∧ ZFSet.pair y v ∈ ρ 5 ∧
            ∃ q₁ q₂, ρ 0 = ZFSet.pair q₁ q₂ ∧ q₁ = ZFSet.pair x y ∧ q₂ = ZFSet.pair u v) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5 (PureDelta0.bex 6
          ((PureDelta0.pair_mem 3 1 8).and ((PureDelta0.pair_mem 2 0 9).and
            (PureDelta0.bex_pair 4 ((PureDelta0.isPair 5 4 1).and (PureDelta0.isPair 3 2 0))))))))
      have hD1 := hRaw.toDefinable1 (M := M) [a, b, μ, f, g] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
        refine exists_congr fun x => and_congr_right fun _ =>
          exists_congr fun y => and_congr_right fun _ =>
          exists_congr fun u => and_congr_right fun _ =>
          exists_congr fun v => and_congr_right fun _ =>
          and_congr_right fun _ => and_congr_right fun _ =>
          ⟨fun ⟨q₁, q₂, h0, h1, h2⟩ => by rw [h1, h2] at h0; exact h0,
         fun h0 => ⟨_, _, h0, rfl, rfl⟩⟩)
        (TransitiveModel.prod_mem (TransitiveModel.prod_mem haM hbM)
          (TransitiveModel.prod_mem hμM hμM))
    have hhInj : HasInjectionIn M (ZFSet.prod a b) (ZFSet.prod μ μ) := by
      refine ⟨h, hhM, ⟨ZFSet.sep_subset, fun z hz => ?_⟩, fun z₁ _ z₂ _ w _ h1 h2 => ?_⟩
      · obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
        obtain ⟨u, hxu, _⟩ := hfInj.1.2 x hx
        obtain ⟨v, hyv, _⟩ := hgInj.1.2 y hy
        have huμ := (ZFSet.pair_mem_prod.mp (hfInj.1.1 hxu)).2
        have hvμ := (ZFSet.pair_mem_prod.mp (hgInj.1.1 hyv)).2
        refine ⟨ZFSet.pair u v, ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hz, ZFSet.pair_mem_prod.mpr ⟨huμ, hvμ⟩⟩,
            x, hx, y, hy, u, huμ, v, hvμ, hxu, hyv, rfl⟩, fun w' hw' => ?_⟩
        obtain ⟨_, x', _, y', _, u', _, v', _, hx'u', hy'v', hp⟩ := ZFSet.mem_sep.mp hw'
        obtain ⟨hxy, rfl⟩ := ZFSet.pair_inj.mp hp
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hxy
        rw [(isFunction_of_isFunc hfInj.1).2 x u' u hx'u' hxu,
            (isFunction_of_isFunc hgInj.1).2 y v' v hy'v' hyv]
      · obtain ⟨_, x₁, hx₁, y₁, hy₁, u₁, hu₁, v₁, hv₁, hf₁, hg₁, hp₁⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨_, x₂, hx₂, y₂, hy₂, u₂, _, v₂, _, hf₂, hg₂, hp₂⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, hw₁⟩ := ZFSet.pair_inj.mp hp₁
        obtain ⟨rfl, hw₂⟩ := ZFSet.pair_inj.mp hp₂
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hw₁.symm.trans hw₂)
        rw [hfInj.2 x₁ hx₁ x₂ hx₂ u₁ hu₁ hf₁ hf₂, hgInj.2 y₁ hy₁ y₂ hy₂ v₁ hv₁ hg₁ hg₂]
    exact hasInjectionIn_trans (TransitiveModel.prod_mem haM hbM)
      (TransitiveModel.prod_mem hμM hμM) hμM hhInj (hasInjectionIn_card_prod_self hμM hμCard hWμ)
  refine mem_heredCardLtIn_of_subset hθM hθReg hWθ (TransitiveModel.prod_mem haM hbM)
    (fun z hz => ?_) ⟨μ, hμθ, hProdInj⟩
  obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
  exact pair_mem_heredCardLtIn hθM hθReg hWθ
    (heredCardLtIn_isTransitive hθM hθReg.1 a ha hx)
    (heredCardLtIn_isTransitive hθM hθReg.1 b hb hy)

theorem finSeqs_mem_heredCardLtIn {θ a : ZFSet.{u}} (hθM : θ ∈ M)
    (hθReg : IsRegularCardinalIn M θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (ha : a ∈ heredCardLtIn M θ) : finSeqs a ∈ heredCardLtIn M θ := by
  have hTrans := TransitiveModel.trans (M := M)
  obtain ⟨haM, κ, hκθ, haInj⟩ := (mem_heredCardLtIn hθM hθReg.1).mp ha
  have hWa : ZFSet.prod ZFSet.omega.{u} a ∈ heredCardLtIn M θ :=
    prod_mem_heredCardLtIn hθM hθReg hWθ (omega_mem_heredCardLtIn hθM hθReg.1 hWθ) ha
  have hFSub : finSeqs a ⊆ heredCardLtIn M θ := fun s hs => by
    obtain ⟨n, hnW, hsF⟩ := mem_finSeqs.mp hs
    have hsM : s ∈ M := hTrans (finSeqs_mem_of_mem haM) hs
    refine subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hsM hWa fun p hp => ?_
    obtain ⟨i, hin, y, hya, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hp)
    exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive _ hnW hin, hya⟩
  -- Bound `|finSeqs a|` using an infinite cardinal `μ < θ` with `a ↪ μ`.
  let γ := ZFSet.omega.{u} ∪ κ
  have hγθ : γ ∈ θ := union_mem_of_isOrdinal hθReg.1.1 hWθ hκθ
  have hγM : γ ∈ M := hTrans hθM hγθ
  have hγOrd : ZFSet.IsOrdinal γ := isOrdinal_union isOrdinal_omega (hθReg.1.1.mem hκθ)
  let μ := cardIn M γ
  have hμM : μ ∈ M := cardIn_mem hγM
  have hμCard : IsCardinalIn M μ := isCardinalIn_cardIn hγM
  have hμSubγ : μ ⊆ γ := cardIn_le_of_hasInjectionIn hγM hγM hγOrd (hasInjectionIn_refl hγM)
  have hμθ : μ ∈ θ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hμCard.1 hγOrd with hlt | heq | hgt
    · exact hθReg.1.1.isTransitive.mem_trans hlt hγθ
    · exact heq ▸ hγθ
    · exact (ZFSet.mem_irrefl _ (hμSubγ hgt)).elim
  have hWμ : ZFSet.omega.{u} ⊆ μ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous isOrdinal_omega hμCard.1 with hlt | heq | hgt
    · exact hμCard.1.isTransitive _ hlt
    · exact heq ▸ fun _ h => h
    · exfalso
      have hWInjμ : HasInjectionIn M ZFSet.omega.{u} μ :=
        hasInjectionIn_trans TransitiveModel.omega_mem hγM hμM
          (hasInjectionIn_of_subset TransitiveModel.omega_mem fun z hz =>
            ZFSet.mem_union.mpr (Or.inl hz)) (hasInjectionIn_cardIn hγM)
      exact (isCardinalIn_alephNatIn 0).2 μ hgt hWInjμ
  have haμ : HasInjectionIn M a μ :=
    hasInjectionIn_trans haM (tc_mem haM) hμM (hasInjectionIn_of_subset haM (subset_tc a))
      (hasInjectionIn_trans (tc_mem haM) (hTrans hθM hκθ) hμM haInj
        (hasInjectionIn_trans (hTrans hθM hκθ) hγM hμM
          (hasInjectionIn_of_subset (hTrans hθM hκθ) fun z hz =>
            ZFSet.mem_union.mpr (Or.inr hz)) (hasInjectionIn_cardIn hγM)))
  have hFinInj : HasInjectionIn M (finSeqs a) μ :=
    hasInjectionIn_trans (finSeqs_mem_of_mem haM) (finSeqs_mem_of_mem hμM) hμM
      (hasInjectionIn_finSeqs_map haM hμM haμ)
      (hasInjectionIn_finSeqs_card hμM hμCard hWμ (finSeqs_mem_of_mem hμM))
  exact mem_heredCardLtIn_of_subset hθM hθReg hWθ (finSeqs_mem_of_mem haM) hFSub ⟨μ, hμθ, hFinInj⟩

/-- For every `x ∈ M`, there exists a regular uncountable cardinal `θ ∈ M` with `ω₁^M ∈ θ` and
`x ∈ H(θ)^M`. -/
theorem exists_regular_uncountable_cardinal_with {x : ZFSet.{u}} (hxM : x ∈ M) :
    ∃ θ ∈ M, IsRegularCardinalIn M θ ∧ aleph1In M ∈ θ ∧ x ∈ heredCardLtIn M θ := by
  let α := cardIn M (tc x)
  have hαM : α ∈ M := cardIn_mem (tc_mem hxM)
  have hαOrd : ZFSet.IsOrdinal α := isOrdinal_cardIn (tc_mem hxM)
  let β := aleph1In M ∪ α
  have hβM : β ∈ M := TransitiveModel.union_mem aleph1In_mem hαM
  have hβOrd : ZFSet.IsOrdinal β := isOrdinal_union (isOrdinal_aleph1In (M := M)) hαOrd
  let μ := cardSuccIn M β
  have hμM : μ ∈ M := cardSuccIn_mem hβM
  have hμCard : IsCardinalIn M μ := isCardinalIn_cardSuccIn hβM
  have hβμ : β ∈ μ := mem_cardSuccIn_of_isOrdinal hβM hβOrd
  have hWμ : ZFSet.omega.{u} ⊆ μ := fun z hz =>
    hμCard.1.isTransitive _ hβμ (ZFSet.mem_union.mpr (Or.inl (omega_subset_aleph1In hz)))
  let θ := cardSuccIn M μ
  have hθM : θ ∈ M := cardSuccIn_mem hμM
  obtain ⟨hθReg, _⟩ := isRegularCardinalIn_cardSuccIn hμM hμCard hWμ
  have hμθ : μ ∈ θ := mem_cardSuccIn_of_isOrdinal hμM hμCard.1
  have hβθ : β ∈ θ := hθReg.1.1.isTransitive.mem_trans hβμ hμθ
  have h1θ : aleph1In M ∈ θ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In (M := M)) hβOrd with
      hlt | heq | hgt
    · exact hθReg.1.1.isTransitive.mem_trans hlt hβθ
    · exact heq ▸ hβθ
    · exact (ZFSet.mem_irrefl _ (ZFSet.mem_union.mpr (Or.inl hgt))).elim
  have hαθ : α ∈ θ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hαOrd hβOrd with hlt | heq | hgt
    · exact hθReg.1.1.isTransitive.mem_trans hlt hβθ
    · exact heq ▸ hβθ
    · exact (ZFSet.mem_irrefl _ (ZFSet.mem_union.mpr (Or.inr hgt))).elim
  exact ⟨θ, hθM, hθReg, h1θ,
    (mem_heredCardLtIn hθM hθReg.1).mpr ⟨hxM, α, hαθ, hasInjectionIn_cardIn (tc_mem hxM)⟩⟩

end CumulativeHierarchyAndHTheta

/-! ## Section 3: Internal Satisfaction and Downward Löwenheim–Skolem in Any `TransitiveModel M` -/

section InternalDLS

/-- Recursive layer step building `codedFormulas` by syntactic depth:
stage `0` is atomic formulas `{0,1} × (ω × ω)`; stage `k+1` adds negations, conjunctions, and
existentials of formulas from earlier stages. -/
def formLayerStep (n r : ZFSet.{u}) : ZFSet.{u} :=
  open Classical in
  if n = ∅ then
    ZFSet.prod ({zfNat.{u} 0, zfNat.{u} 1} : ZFSet.{u}) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
  else if ∃ k ∈ n, n = insert k k then
    let U := ZFSet.sUnion (ran r)
    U ∪ ZFSet.prod ({zfNat.{u} 2, zfNat.{u} 4} : ZFSet.{u}) U ∪
      ZFSet.prod ({zfNat.{u} 3} : ZFSet.{u}) (ZFSet.prod U U)
  else ∅

theorem formLayerStep_mem {n r : ZFSet.{u}} (hr : r ∈ M) : formLayerStep n r ∈ M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hNat : ∀ k : ℕ, zfNat.{u} k ∈ M := fun k => TransitiveModel.trans hW (zfNat_mem_omega k)
  unfold formLayerStep
  split_ifs
  · exact TransitiveModel.prod_mem (TransitiveModel.upair_mem (hNat 0) (hNat 1))
      (TransitiveModel.prod_mem hW hW)
  · have hUM : ZFSet.sUnion (ran r) ∈ M := TransitiveModel.sUnion_mem (ran_mem hr)
    exact TransitiveModel.union_mem
      (TransitiveModel.union_mem hUM
        (TransitiveModel.prod_mem (TransitiveModel.upair_mem (hNat 2) (hNat 4)) hUM))
      (TransitiveModel.prod_mem (TransitiveModel.singleton_mem (hNat 3))
        (TransitiveModel.prod_mem hUM hUM))
  · exact TransitiveModel.empty_mem M

theorem definable3_formLayerStep : Definable3 M (fun n r y => y = formLayerStep n r) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hC0 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=n, 1=r, 2=y, 3=w`
      ρ 0 = ∅ ∧
      (∀ z ∈ ρ 2, ∃ i ∈ ρ 3, ∃ j ∈ ρ 3,
        z = ZFSet.pair (zfNat 0) (ZFSet.pair i j) ∨ z = ZFSet.pair (zfNat 1) (ZFSet.pair i j)) ∧
      (∀ i ∈ ρ 3, ∀ j ∈ ρ 3,
        ZFSet.pair (zfNat 0) (ZFSet.pair i j) ∈ ρ 2 ∧
        ZFSet.pair (zfNat 1) (ZFSet.pair i j) ∈ ρ 2)) :=
    (PureDelta0.isEmpty 0).and
      ((PureDelta0.ball 2 (PureDelta0.bex 4 (PureDelta0.bex 5
        ((PureDelta0.isTaggedPair 0 1 0 2).or (PureDelta0.isTaggedPair 1 1 0 2))))).and
       (PureDelta0.ball 3 (PureDelta0.ball 4
        ((PureDelta0.taggedPair_mem 0 1 0 4).and (PureDelta0.taggedPair_mem 1 1 0 4)))))
  -- `∃ L ∈ ran (ρ rIdx), ρ zIdx ∈ L`
  have hMemU (zIdx rIdx : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ L ∈ ran (ρ rIdx), ρ zIdx ∈ L) :=
    PureDelta0.bex_ran rIdx (PureDelta0.mem (zIdx + 1) 0)
  have hC1 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=n, 1=r, 2=y, 3=w`
      ρ 0 ≠ ∅ ∧ (∃ k ∈ ρ 0, ρ 0 = insert k k) ∧
      (∀ z ∈ ρ 2,
        (∃ L ∈ ran (ρ 1), z ∈ L) ∨
        (∃ L ∈ ran (ρ 1), ∃ c ∈ L, z = ZFSet.pair (zfNat 2) c ∨ z = ZFSet.pair (zfNat 4) c) ∨
        (∃ L₁ ∈ ran (ρ 1), ∃ L₂ ∈ ran (ρ 1), ∃ c₁ ∈ L₁, ∃ c₂ ∈ L₂,
          z = ZFSet.pair (zfNat 3) (ZFSet.pair c₁ c₂))) ∧
      (∀ L ∈ ran (ρ 1), ∀ c ∈ L,
        c ∈ ρ 2 ∧ ZFSet.pair (zfNat 2) c ∈ ρ 2 ∧ ZFSet.pair (zfNat 4) c ∈ ρ 2) ∧
      (∀ L₁ ∈ ran (ρ 1), ∀ L₂ ∈ ran (ρ 1), ∀ c₁ ∈ L₁, ∀ c₂ ∈ L₂,
        ZFSet.pair (zfNat 3) (ZFSet.pair c₁ c₂) ∈ ρ 2)) :=
    (PureDelta0.isEmpty 0).not.and
      ((PureDelta0.bex 0 (PureDelta0.isSucc 0 1)).and
        ((PureDelta0.ball 2
          ((hMemU 0 2).or
            ((PureDelta0.bex_ran 2 (PureDelta0.bex 0
              ((PureDelta0.isTagged 2 0 2).or (PureDelta0.isTagged 4 0 2)))).or
             (PureDelta0.bex_ran 2 (PureDelta0.bex_ran 3 (PureDelta0.bex 1 (PureDelta0.bex 1
              (PureDelta0.isTaggedPair 3 1 0 4)))))))).and
         ((PureDelta0.ball_ran 1 (PureDelta0.ball 0
           ((PureDelta0.mem 0 4).and
             ((PureDelta0.tagged_mem 2 0 4).and (PureDelta0.tagged_mem 4 0 4))))).and
          (PureDelta0.ball_ran 1 (PureDelta0.ball_ran 2 (PureDelta0.ball 1 (PureDelta0.ball 1
            (PureDelta0.taggedPair_mem 3 1 0 6))))))))
  have hC2 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ 0 ≠ ∅ ∧ ¬ (∃ k ∈ ρ 0, ρ 0 = insert k k) ∧ ρ 2 = ∅) :=
    (PureDelta0.isEmpty 0).not.and
      ((PureDelta0.bex 0 (PureDelta0.isSucc 0 1)).not.and (PureDelta0.isEmpty 2))
  have hD3 := (hC0.or (hC1.or hC2)).toDefinable3 (M := M) [ZFSet.omega] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ hW)
  refine hD3.of_iff fun ρ _ => ?_
  simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
  unfold formLayerStep
  split_ifs with h0 hsucc
  · simp only [h0, true_and, ne_eq, not_true_eq_false, false_and, or_false]
    constructor
    · rintro ⟨hfwd, hbwd⟩
      ext z
      rw [ZFSet.mem_prod]
      constructor
      · intro hz
        obtain ⟨i, hi, j, hj, rfl | rfl⟩ := hfwd z hz
        · exact ⟨zfNat 0, ZFSet.mem_pair.mpr (Or.inl rfl), ZFSet.pair i j,
            ZFSet.pair_mem_prod.mpr ⟨hi, hj⟩, rfl⟩
        · exact ⟨zfNat 1, ZFSet.mem_pair.mpr (Or.inr rfl), ZFSet.pair i j,
            ZFSet.pair_mem_prod.mpr ⟨hi, hj⟩, rfl⟩
      · rintro ⟨t, ht, q, hq, rfl⟩
        obtain ⟨i, hi, j, hj, rfl⟩ := ZFSet.mem_prod.mp hq
        rcases ZFSet.mem_pair.mp ht with rfl | rfl
        · exact (hbwd i hi j hj).1
        · exact (hbwd i hi j hj).2
    · intro heq; rw [heq]
      refine ⟨fun z hz => ?_, fun i hi j hj => ?_⟩
      · obtain ⟨t, ht, q, hq, rfl⟩ := ZFSet.mem_prod.mp hz
        obtain ⟨i, hi, j, hj, rfl⟩ := ZFSet.mem_prod.mp hq
        rcases ZFSet.mem_pair.mp ht with rfl | rfl
        · exact ⟨i, hi, j, hj, Or.inl rfl⟩
        · exact ⟨i, hi, j, hj, Or.inr rfl⟩
      · exact ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_pair.mpr (Or.inl rfl),
            ZFSet.pair_mem_prod.mpr ⟨hi, hj⟩⟩,
          ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_pair.mpr (Or.inr rfl),
            ZFSet.pair_mem_prod.mpr ⟨hi, hj⟩⟩⟩
  · simp only [h0, hsucc, ne_eq, not_false_eq_true, true_and, false_and, false_or,
      not_true_eq_false, or_false]
    constructor
    · rintro ⟨hfwd, hbwd1, hbwd2⟩
      ext z
      simp only [ZFSet.mem_union, ZFSet.mem_sUnion, ZFSet.mem_prod, ZFSet.mem_pair,
        ZFSet.mem_singleton]
      constructor
      · intro hz
        rcases hfwd z hz with h | ⟨L, hL, c, hc, rfl | rfl⟩ |
          ⟨L₁, hL₁, L₂, hL₂, c₁, hc₁, c₂, hc₂, rfl⟩
        · exact Or.inl (Or.inl h)
        · exact Or.inl (Or.inr ⟨zfNat 2, Or.inl rfl, c, ⟨L, hL, hc⟩, rfl⟩)
        · exact Or.inl (Or.inr ⟨zfNat 4, Or.inr rfl, c, ⟨L, hL, hc⟩, rfl⟩)
        · exact Or.inr ⟨zfNat 3, rfl, ZFSet.pair c₁ c₂,
            ⟨c₁, ⟨L₁, hL₁, hc₁⟩, c₂, ⟨L₂, hL₂, hc₂⟩, rfl⟩, rfl⟩
      · rintro ((⟨L, hL, hz⟩ | ⟨t, rfl | rfl, c, ⟨L, hL, hc⟩, rfl⟩) |
          ⟨t, rfl, q, ⟨c₁, ⟨L₁, hL₁, hc₁⟩, c₂, ⟨L₂, hL₂, hc₂⟩, rfl⟩, rfl⟩)
        · exact (hbwd1 L hL z hz).1
        · exact (hbwd1 L hL c hc).2.1
        · exact (hbwd1 L hL c hc).2.2
        · exact hbwd2 L₁ hL₁ L₂ hL₂ c₁ hc₁ c₂ hc₂
    · intro heq; rw [heq]
      refine ⟨fun z hz => ?_, fun L hL c hc => ?_, fun L₁ hL₁ L₂ hL₂ c₁ hc₁ c₂ hc₂ => ?_⟩
      · simp only [ZFSet.mem_union, ZFSet.mem_sUnion, ZFSet.mem_prod, ZFSet.mem_pair,
          ZFSet.mem_singleton] at hz
        rcases hz with (h | ⟨t, rfl | rfl, c, ⟨L, hL, hc⟩, rfl⟩) |
          ⟨t, rfl, q, ⟨c₁, ⟨L₁, hL₁, hc₁⟩, c₂, ⟨L₂, hL₂, hc₂⟩, rfl⟩, rfl⟩
        · exact Or.inl h
        · exact Or.inr (Or.inl ⟨L, hL, c, hc, Or.inl rfl⟩)
        · exact Or.inr (Or.inl ⟨L, hL, c, hc, Or.inr rfl⟩)
        · exact Or.inr (Or.inr ⟨L₁, hL₁, L₂, hL₂, c₁, hc₁, c₂, hc₂, rfl⟩)
      · have hcU : c ∈ ZFSet.sUnion (ran (ρ 1)) := ZFSet.mem_sUnion.mpr ⟨L, hL, hc⟩
        exact ⟨ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inl hcU))),
          ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inr
            (ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_pair.mpr (Or.inl rfl), hcU⟩)))),
          ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inr
            (ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_pair.mpr (Or.inr rfl), hcU⟩))))⟩
      · exact ZFSet.mem_union.mpr (Or.inr (ZFSet.pair_mem_prod.mpr
          ⟨ZFSet.mem_singleton.mpr rfl, ZFSet.pair_mem_prod.mpr
            ⟨ZFSet.mem_sUnion.mpr ⟨L₁, hL₁, hc₁⟩, ZFSet.mem_sUnion.mpr ⟨L₂, hL₂, hc₂⟩⟩⟩))
  · simp only [h0, false_and, ne_eq, not_false_eq_true, hsucc, mem_ran, forall_exists_index,
      and_false, true_and, false_or]

/-- The `n`-th syntactic depth layer of `codedFormulas`. -/
def formLayer (n : ℕ) : ZFSet.{u} :=
  wfRec formLayerStep (zfNat.{u} n)

theorem formLayer_zero :
    formLayer.{u} 0 = ZFSet.prod ({zfNat.{u} 0, zfNat.{u} 1} : ZFSet.{u})
      (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) := by
  unfold formLayer
  rw [wfRec_eq, formLayerStep]
  simp only [zfNat, ↓reduceIte, insert_empty_eq]

theorem formLayer_succ (n : ℕ) :
    formLayer.{u} (n + 1) =
      let U := ZFSet.sUnion (ran (wfRecGraph formLayerStep (zfNat.{u} (n + 1))))
      U ∪ ZFSet.prod ({zfNat.{u} 2, zfNat.{u} 4} : ZFSet.{u}) U ∪
        ZFSet.prod ({zfNat.{u} 3} : ZFSet.{u}) (ZFSet.prod U U) := by
  unfold formLayer
  rw [wfRec_eq, formLayerStep]
  have hne : zfNat.{u} (n + 1) ≠ ∅ := fun h =>
    ZFSet.notMem_empty (zfNat.{u} n) (h ▸ ZFSet.mem_insert _ _)
  have hsucc : ∃ k ∈ zfNat.{u} (n + 1), zfNat.{u} (n + 1) = insert k k :=
    ⟨zfNat.{u} n, ZFSet.mem_insert _ _, rfl⟩
  simp only [hne, ↓reduceIte, hsucc]

theorem formLayer_mono {m n : ℕ} (hmn : m ≤ n) : formLayer.{u} m ⊆ formLayer.{u} n := by
  induction hmn with
  | refl => exact fun _ h => h
  | @step k _ ih =>
    intro z hz
    rw [formLayer_succ]
    refine ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inl ?_)))
    exact ZFSet.mem_sUnion.mpr ⟨formLayer.{u} k, mem_ran.mpr
      ⟨zfNat k, mem_wfRecGraph.mpr ⟨zfNat k, ZFSet.mem_insert _ _, rfl⟩⟩, ih hz⟩

theorem formLayer_sUnion_eq (n : ℕ) :
    ZFSet.sUnion (ran (wfRecGraph formLayerStep (zfNat.{u} (n + 1)))) = formLayer.{u} n := by
  ext z
  rw [ZFSet.mem_sUnion]
  constructor
  · rintro ⟨L, hL, hz⟩
    obtain ⟨k, hkL⟩ := mem_ran.mp hL
    obtain ⟨k', hk', hp⟩ := mem_wfRecGraph.mp hkL
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp
      (isOrdinal_omega.isTransitive.mem_trans hk' (zfNat_mem_omega (n + 1)))
    have hjn : j ≤ n := Nat.lt_succ_iff.mp ((zfNat_mem_zfNat_iff j (n + 1)).mp hk')
    exact formLayer_mono hjn hz
  · intro hz
    exact ⟨formLayer.{u} n, mem_ran.mpr
      ⟨zfNat n, mem_wfRecGraph.mpr ⟨zfNat n, ZFSet.mem_insert _ _, rfl⟩⟩, hz⟩

theorem formLayer_succ' (n : ℕ) :
    formLayer.{u} (n + 1) =
      formLayer.{u} n ∪ ZFSet.prod ({zfNat.{u} 2, zfNat.{u} 4} : ZFSet.{u}) (formLayer.{u} n) ∪
        ZFSet.prod ({zfNat.{u} 3} : ZFSet.{u})
          (ZFSet.prod (formLayer.{u} n) (formLayer.{u} n)) := by
  rw [formLayer_succ, formLayer_sUnion_eq]

theorem mem_formLayer_iff (n : ℕ) {c : ZFSet.{u}} :
    c ∈ formLayer.{u} n ↔ ∃ φ : ZFFormula, codeFormula.{u} φ = c ∧ formDepthNat φ ≤ n := by
  induction n generalizing c with
  | zero =>
    rw [formLayer_zero, ZFSet.mem_prod]
    constructor
    · rintro ⟨t, ht, q, hq, rfl⟩
      obtain ⟨i, hi, j, hj, rfl⟩ := ZFSet.mem_prod.mp hq
      obtain ⟨a, rfl⟩ := mem_omega_iff.mp hi
      obtain ⟨b, rfl⟩ := mem_omega_iff.mp hj
      rcases ZFSet.mem_pair.mp ht with rfl | rfl
      · exact ⟨.mem a b, rfl, le_rfl⟩
      · exact ⟨.eq a b, rfl, le_rfl⟩
    · rintro ⟨φ, rfl, hd⟩
      cases φ with
      | mem a b =>
        exact ⟨zfNat 0, ZFSet.mem_pair.mpr (Or.inl rfl), _,
          ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega a, zfNat_mem_omega b⟩, rfl⟩
      | eq a b =>
        exact ⟨zfNat 1, ZFSet.mem_pair.mpr (Or.inr rfl), _,
          ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega a, zfNat_mem_omega b⟩, rfl⟩
      | not _ => simp only [formDepthNat, nonpos_iff_eq_zero, Nat.add_eq_zero_iff, one_ne_zero,
          and_false] at hd
      | and _ _ => simp only [formDepthNat, nonpos_iff_eq_zero, Nat.add_eq_zero_iff, sup_eq_zero,
          one_ne_zero, and_false] at hd
      | ex _ => simp only [formDepthNat, nonpos_iff_eq_zero, Nat.add_eq_zero_iff, one_ne_zero,
          and_false] at hd
  | succ n ih =>
    rw [formLayer_succ']
    simp only [ZFSet.mem_union, ZFSet.mem_prod, ZFSet.mem_pair, ZFSet.mem_singleton]
    constructor
    · rintro ((hc | ⟨t, rfl | rfl, x, hx, rfl⟩) | ⟨t, rfl, q, ⟨x₁, hx₁, x₂, hx₂, rfl⟩, rfl⟩)
      · obtain ⟨φ, rfl, hd⟩ := (ih (c := c)).mp hc
        exact ⟨φ, rfl, Nat.le_succ_of_le hd⟩
      · obtain ⟨φ, rfl, hd⟩ := (ih (c := x)).mp hx
        exact ⟨.not φ, rfl, Nat.succ_le_succ hd⟩
      · obtain ⟨φ, rfl, hd⟩ := (ih (c := x)).mp hx
        exact ⟨.ex φ, rfl, Nat.succ_le_succ hd⟩
      · obtain ⟨φ₁, rfl, hd₁⟩ := (ih (c := x₁)).mp hx₁
        obtain ⟨φ₂, rfl, hd₂⟩ := (ih (c := x₂)).mp hx₂
        exact ⟨.and φ₁ φ₂, rfl, Nat.succ_le_succ (max_le hd₁ hd₂)⟩
    · rintro ⟨φ, rfl, hd⟩
      cases φ with
      | mem a b =>
        exact Or.inl (Or.inl
          ((ih (c := codeFormula (.mem a b))).mpr ⟨.mem a b, rfl, Nat.zero_le n⟩))
      | eq a b =>
        exact Or.inl (Or.inl
          ((ih (c := codeFormula (.eq a b))).mpr ⟨.eq a b, rfl, Nat.zero_le n⟩))
      | not ψ =>
        exact Or.inl (Or.inr ⟨zfNat 2, Or.inl rfl, codeFormula ψ,
          (ih (c := codeFormula ψ)).mpr ⟨ψ, rfl, Nat.le_of_succ_le_succ hd⟩, rfl⟩)
      | ex ψ =>
        exact Or.inl (Or.inr ⟨zfNat 4, Or.inr rfl, codeFormula ψ,
          (ih (c := codeFormula ψ)).mpr ⟨ψ, rfl, Nat.le_of_succ_le_succ hd⟩, rfl⟩)
      | and ψ₁ ψ₂ =>
        have h12 : max (formDepthNat ψ₁) (formDepthNat ψ₂) ≤ n := Nat.le_of_succ_le_succ hd
        exact Or.inr ⟨zfNat 3, rfl, ZFSet.pair (codeFormula ψ₁) (codeFormula ψ₂),
          ⟨codeFormula ψ₁,
           (ih (c := codeFormula ψ₁)).mpr ⟨ψ₁, rfl, le_trans (le_max_left _ _) h12⟩,
           codeFormula ψ₂,
           (ih (c := codeFormula ψ₂)).mpr ⟨ψ₂, rfl, le_trans (le_max_right _ _) h12⟩,
           rfl⟩, rfl⟩

/-- `codedFormulas ∈ M` in EVERY `[TransitiveModel M]`. -/
theorem codedFormulas_mem : codedFormulas.{u} ∈ M := by
  have hGrM : wfRecGraph formLayerStep ZFSet.omega.{u} ∈ M :=
    wfRecGraph_mem (fun _ _ _ hr => formLayerStep_mem hr) definable3_formLayerStep
      TransitiveModel.omega_mem
  have hEq : codedFormulas.{u} = ZFSet.sUnion (ran (wfRecGraph formLayerStep ZFSet.omega.{u})) := by
    ext c
    rw [mem_codedFormulas, ZFSet.mem_sUnion]
    constructor
    · rintro ⟨φ, rfl⟩
      refine ⟨formLayer.{u} (formDepthNat φ), mem_ran.mpr
        ⟨zfNat (formDepthNat φ), mem_wfRecGraph.mpr
          ⟨zfNat (formDepthNat φ), zfNat_mem_omega _, rfl⟩⟩,
        (mem_formLayer_iff (formDepthNat φ)).mpr ⟨φ, rfl, le_rfl⟩⟩
    · rintro ⟨L, hL, hc⟩
      obtain ⟨k, hkL⟩ := mem_ran.mp hL
      obtain ⟨k', hk', hp⟩ := mem_wfRecGraph.mp hkL
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hk'
      obtain ⟨φ, rfl, _⟩ := (mem_formLayer_iff n).mp hc
      exact ⟨φ, rfl⟩
  rw [hEq]
  exact TransitiveModel.sUnion_mem (ran_mem hGrM)

/-- Product of two countable sets in `M` is countable in `M`. -/
theorem isCountableIn_prod {a b : ZFSet.{u}} (haM : a ∈ M) (hbM : b ∈ M)
    (ha : IsCountableIn M a) (hb : IsCountableIn M b) :
    IsCountableIn M (ZFSet.prod a b) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  obtain ⟨f, hfM, hfInj⟩ := ha
  obtain ⟨g, hgM, hgInj⟩ := hb
  let h := ZFSet.sep (fun p => ∃ x ∈ a, ∃ y ∈ b, ∃ u ∈ ZFSet.omega.{u}, ∃ v ∈ ZFSet.omega.{u},
      ZFSet.pair x u ∈ f ∧ ZFSet.pair y v ∈ g ∧
      p = ZFSet.pair (ZFSet.pair x y) (ZFSet.pair u v))
    (ZFSet.prod (ZFSet.prod a b) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}))
  have hhM : h ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ x ∈ ρ 1, ∃ y ∈ ρ 2, ∃ u ∈ ρ 3, ∃ v ∈ ρ 3,
          ZFSet.pair x u ∈ ρ 4 ∧ ZFSet.pair y v ∈ ρ 5 ∧
          ∃ q₁ q₂, ρ 0 = ZFSet.pair q₁ q₂ ∧ q₁ = ZFSet.pair x y ∧ q₂ = ZFSet.pair u v) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5 (PureDelta0.bex 6
        ((PureDelta0.pair_mem 3 1 8).and ((PureDelta0.pair_mem 2 0 9).and
          (PureDelta0.bex_pair 4 ((PureDelta0.isPair 5 4 1).and (PureDelta0.isPair 3 2 0))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [a, b, ZFSet.omega, f, g] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun x => and_congr_right fun _ =>
        exists_congr fun y => and_congr_right fun _ =>
        exists_congr fun u => and_congr_right fun _ =>
        exists_congr fun v => and_congr_right fun _ =>
        and_congr_right fun _ => and_congr_right fun _ =>
        ⟨fun ⟨q₁, q₂, h0, h1, h2⟩ => by rw [h1, h2] at h0; exact h0,
         fun h0 => ⟨_, _, h0, rfl, rfl⟩⟩)
      (TransitiveModel.prod_mem (TransitiveModel.prod_mem haM hbM) (TransitiveModel.prod_mem hW hW))
  have hhInj : HasInjectionIn M (ZFSet.prod a b) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) := by
    refine ⟨h, hhM, ⟨ZFSet.sep_subset, fun z hz => ?_⟩, fun z₁ _ z₂ _ w _ h1 h2 => ?_⟩
    · obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
      obtain ⟨u, hxu, _⟩ := hfInj.1.2 x hx
      obtain ⟨v, hyv, _⟩ := hgInj.1.2 y hy
      have huW := (ZFSet.pair_mem_prod.mp (hfInj.1.1 hxu)).2
      have hvW := (ZFSet.pair_mem_prod.mp (hgInj.1.1 hyv)).2
      refine ⟨ZFSet.pair u v, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hz, ZFSet.pair_mem_prod.mpr ⟨huW, hvW⟩⟩,
          x, hx, y, hy, u, huW, v, hvW, hxu, hyv, rfl⟩, fun w' hw' => ?_⟩
      obtain ⟨_, x', _, y', _, u', _, v', _, hx'u', hy'v', hp⟩ := ZFSet.mem_sep.mp hw'
      obtain ⟨hxy, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hxy
      rw [(isFunction_of_isFunc hfInj.1).2 x u' u hx'u' hxu,
          (isFunction_of_isFunc hgInj.1).2 y v' v hy'v' hyv]
    · obtain ⟨_, x₁, hx₁, y₁, hy₁, u₁, hu₁, v₁, hv₁, hf₁, hg₁, hp₁⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨_, x₂, hx₂, y₂, hy₂, u₂, _, v₂, _, hf₂, hg₂, hp₂⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, hw₁⟩ := ZFSet.pair_inj.mp hp₁
      obtain ⟨rfl, hw₂⟩ := ZFSet.pair_inj.mp hp₂
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hw₁.symm.trans hw₂)
      rw [hfInj.2 x₁ hx₁ x₂ hx₂ u₁ hu₁ hf₁ hf₂, hgInj.2 y₁ hy₁ y₂ hy₂ v₁ hv₁ hg₁ hg₂]
  exact hasInjectionIn_trans (TransitiveModel.prod_mem haM hbM)
    (TransitiveModel.prod_mem hW hW) hW hhInj hasInjectionIn_omega_prod_omega

/-- `codedFormulas` is countable in EVERY `[TransitiveModel M]`. -/
theorem isCountableIn_codedFormulas : IsCountableIn M codedFormulas.{u} := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hNat : ∀ k : ℕ, zfNat.{u} k ∈ M := fun k => TransitiveModel.trans hW (zfNat_mem_omega k)
  have hGrM : wfRecGraph formLayerStep ZFSet.omega.{u} ∈ M :=
    wfRecGraph_mem (fun _ _ _ hr => formLayerStep_mem hr) definable3_formLayerStep hW
  have hLayerMem : ∀ n : ℕ, formLayer.{u} n ∈ M := fun n =>
    TransitiveModel.trans (ran_mem hGrM) (mem_ran.mpr
      ⟨zfNat n, mem_wfRecGraph.mpr ⟨zfNat n, zfNat_mem_omega n, rfl⟩⟩)
  have hLayerCnt : ∀ n : ℕ, IsCountableIn M (formLayer.{u} n) := by
    intro n; induction n with
    | zero =>
      rw [formLayer_zero]
      exact isCountableIn_prod (TransitiveModel.upair_mem (hNat 0) (hNat 1))
        (TransitiveModel.prod_mem hW hW) (isCountableIn_upair (hNat 0) (hNat 1))
        hasInjectionIn_omega_prod_omega
    | succ n ih =>
      rw [formLayer_succ']
      have hLnM := hLayerMem n
      have h24M := TransitiveModel.upair_mem (hNat 2) (hNat 4)
      have h3M := TransitiveModel.singleton_mem (hNat 3)
      exact isCountableIn_union
        (TransitiveModel.union_mem hLnM (TransitiveModel.prod_mem h24M hLnM))
        (TransitiveModel.prod_mem h3M (TransitiveModel.prod_mem hLnM hLnM))
        (isCountableIn_union hLnM (TransitiveModel.prod_mem h24M hLnM) ih
          (isCountableIn_prod h24M hLnM (isCountableIn_upair (hNat 2) (hNat 4)) ih))
        (isCountableIn_prod h3M (TransitiveModel.prod_mem hLnM hLnM)
          (isCountableIn_singleton (hNat 3)) (isCountableIn_prod hLnM hLnM ih ih))
  have hEq : codedFormulas.{u} = ZFSet.sUnion (ran (wfRecGraph formLayerStep ZFSet.omega.{u})) := by
    ext c; rw [mem_codedFormulas, ZFSet.mem_sUnion]
    constructor
    · rintro ⟨φ, rfl⟩
      exact ⟨formLayer.{u} (formDepthNat φ), mem_ran.mpr
        ⟨zfNat (formDepthNat φ), mem_wfRecGraph.mpr
          ⟨zfNat (formDepthNat φ), zfNat_mem_omega _, rfl⟩⟩,
        (mem_formLayer_iff (formDepthNat φ)).mpr ⟨φ, rfl, le_rfl⟩⟩
    · rintro ⟨L, hL, hc⟩
      obtain ⟨k, hkL⟩ := mem_ran.mp hL
      obtain ⟨k', hk', hp⟩ := mem_wfRecGraph.mp hkL
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hk'
      obtain ⟨φ, rfl, _⟩ := (mem_formLayer_iff n).mp hc
      exact ⟨φ, rfl⟩
  rw [hEq]
  have hRanCnt : IsCountableIn M (ran (wfRecGraph formLayerStep ZFSet.omega.{u})) := by
    have hFunc : ZFSet.IsFunc ZFSet.omega.{u} (ran (wfRecGraph formLayerStep ZFSet.omega.{u}))
        (wfRecGraph formLayerStep ZFSet.omega.{u}) := by
      refine ⟨fun p hp => ?_, fun k hk => ?_⟩
      · obtain ⟨k, hk, rfl⟩ := mem_wfRecGraph.mp hp
        exact ZFSet.pair_mem_prod.mpr ⟨hk, mem_ran.mpr ⟨k, hp⟩⟩
      · refine ⟨wfRec formLayerStep k, mem_wfRecGraph.mpr ⟨k, hk, rfl⟩, fun y hy => ?_⟩
        obtain ⟨k', _, hp⟩ := mem_wfRecGraph.mp hy
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        rfl
    exact hasInjectionIn_of_hasSurjectionIn (ran_mem hGrM) hW
      ⟨wfRecGraph formLayerStep ZFSet.omega.{u}, hGrM, hFunc, fun L hL => by
        obtain ⟨k, hkL⟩ := mem_ran.mp hL
        obtain ⟨k', hk', hp⟩ := mem_wfRecGraph.mp hkL
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        exact ⟨k, hk', hkL⟩⟩
  exact isCountableIn_sUnion_of_isCountableIn (ran_mem hGrM) hRanCnt fun L hL => by
    obtain ⟨k, hkL⟩ := mem_ran.mp hL
    obtain ⟨k', hk', hp⟩ := mem_wfRecGraph.mp hkL
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hk'
    exact hLayerCnt n

/-- `PureDelta0` step predicate for building `satRel A` by recursion on syntactic depth. -/
private theorem pureDelta0_satLayerStep :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ c s, ρ 0 = ZFSet.pair c s ∧
        ((ρ 1 = ∅ ∧
          ∃ m ∈ ρ 7, ZFSet.IsFunc m (ρ 3) s ∧
            ∃ i ∈ ρ 7, ∃ j ∈ ρ 7, ∃ v₁ ∈ ρ 6, ∃ v₂ ∈ ρ 6,
              IsEvalAt m s i v₁ ∧ IsEvalAt m s j v₂ ∧
              ((c = ZFSet.pair (zfNat 0) (ZFSet.pair i j) ∧ v₁ ∈ v₂) ∨
               (c = ZFSet.pair (zfNat 1) (ZFSet.pair i j) ∧ v₁ = v₂))) ∨
         (∃ k' ∈ ρ 1, ρ 1 = insert k' k' ∧
          ∃ S ∈ ran (ρ 2), ZFSet.pair k' S ∈ ρ 2 ∧
          ∃ Lk ∈ ran (ρ 5), ZFSet.pair k' Lk ∈ ρ 5 ∧
            (ZFSet.pair c s ∈ S ∨
             (∃ φ ∈ Lk, c = ZFSet.pair (zfNat 2) φ ∧ ZFSet.pair φ s ∉ S) ∨
             (∃ φ ∈ Lk, ∃ ψ ∈ Lk, c = ZFSet.pair (zfNat 3) (ZFSet.pair φ ψ) ∧
               ZFSet.pair φ s ∈ S ∧ ZFSet.pair ψ s ∈ S) ∨
             (∃ φ ∈ Lk, c = ZFSet.pair (zfNat 4) φ ∧
               ∃ x ∈ ρ 3, ∃ s' ∈ ρ 4, IsConsFinSeq (ρ 7) (ρ 3) x s s' ∧
                 ZFSet.pair φ s' ∈ S))))) := by
  have hEval (n s i v : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      IsEvalAt (ρ n) (ρ s) (ρ i) (ρ v)) :=
    (((PureDelta0.mem i n).and (PureDelta0.pair_mem i v s)).or
      ((PureDelta0.mem i n).not.and (PureDelta0.isEmpty v))).of_iff fun _ => Iff.rfl
  have hBase := (PureDelta0.isEmpty 3).and
    (PureDelta0.bex 9 ((PureDelta0.isFunc 0 6 1).and
      (PureDelta0.bex 10 (PureDelta0.bex 11 (PureDelta0.bex 11 (PureDelta0.bex 12
        ((hEval 4 5 3 1).and ((hEval 4 5 2 0).and
          (((PureDelta0.isTaggedPair 0 3 2 6).and (PureDelta0.mem 1 0)).or
           ((PureDelta0.isTaggedPair 1 3 2 6).and (PureDelta0.eq 1 0)))))))))))
  have hOld := PureDelta0.pair_mem 4 3 1
  have hNot := PureDelta0.bex 0
    ((PureDelta0.isTagged 2 0 5).and (PureDelta0.pair_mem 0 4 2).not)
  have hAnd := PureDelta0.bex 0 (PureDelta0.bex 1
    ((PureDelta0.isTaggedPair 3 1 0 6).and
      ((PureDelta0.pair_mem 1 5 3).and (PureDelta0.pair_mem 0 5 3))))
  have hEx := PureDelta0.bex 0
    ((PureDelta0.isTagged 4 0 5).and
      (PureDelta0.bex 9 (PureDelta0.bex 11
        ((pureDelta0_isConsFinSeq 15 11 1 6 0).and (PureDelta0.pair_mem 2 0 4)))))
  have hSucc := PureDelta0.bex 3 ((PureDelta0.isSucc 0 4).and
    (PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 1 0 6).and
      (PureDelta0.bex_ran 9 ((PureDelta0.pair_mem 2 0 10).and
        (hOld.or (hNot.or (hAnd.or hEx))))))))
  exact PureDelta0.bex_pair 0 (hBase.or hSucc)

/-- `satRel A ∈ M` for EVERY `A ∈ M` in EVERY `[TransitiveModel M]`. -/
theorem satRel_mem {A : ZFSet.{u}} (hAM : A ∈ M) : satRel A ∈ M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hFM : finSeqs A ∈ M := finSeqs_mem_of_mem hAM
  have hCM : codedFormulas.{u} ∈ M := codedFormulas_mem
  have hInsA : insert (∅ : ZFSet.{u}) A ∈ M :=
    TransitiveModel.insert_mem (TransitiveModel.empty_mem M) hAM
  let FL := wfRecGraph formLayerStep ZFSet.omega.{u}
  have hFLM : FL ∈ M :=
    wfRecGraph_mem (fun _ _ _ hr => formLayerStep_mem hr) definable3_formLayerStep hW
  let domSet := ZFSet.prod codedFormulas.{u} (finSeqs A)
  have hDomM : domSet ∈ M := TransitiveModel.prod_mem hCM hFM
  let l := [A, finSeqs A, FL, insert (∅ : ZFSet.{u}) A, ZFSet.omega.{u}]
  have hl : ∀ z ∈ l, z ∈ M := fun z hz => by
    simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption
  obtain ⟨hGM, hGDef⟩ := sep_wfRec_mem_and_def pureDelta0_satLayerStep hDomM l hl
  let G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun k r =>
    ZFSet.sep (fun p =>
      ∃ c s, p = ZFSet.pair c s ∧
        ((k = ∅ ∧
          ∃ m ∈ ZFSet.omega.{u}, ZFSet.IsFunc m A s ∧
            ∃ i ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u},
              ∃ v₁ ∈ insert (∅ : ZFSet.{u}) A, ∃ v₂ ∈ insert (∅ : ZFSet.{u}) A,
              IsEvalAt m s i v₁ ∧ IsEvalAt m s j v₂ ∧
              ((c = ZFSet.pair (zfNat 0) (ZFSet.pair i j) ∧ v₁ ∈ v₂) ∨
               (c = ZFSet.pair (zfNat 1) (ZFSet.pair i j) ∧ v₁ = v₂))) ∨
         (∃ k' ∈ k, k = insert k' k' ∧
          ∃ S ∈ ran r, ZFSet.pair k' S ∈ r ∧
          ∃ Lk ∈ ran FL, ZFSet.pair k' Lk ∈ FL ∧
            (ZFSet.pair c s ∈ S ∨
             (∃ φ ∈ Lk, c = ZFSet.pair (zfNat 2) φ ∧ ZFSet.pair φ s ∉ S) ∨
             (∃ φ ∈ Lk, ∃ ψ ∈ Lk, c = ZFSet.pair (zfNat 3) (ZFSet.pair φ ψ) ∧
               ZFSet.pair φ s ∈ S ∧ ZFSet.pair ψ s ∈ S) ∨
             (∃ φ ∈ Lk, c = ZFSet.pair (zfNat 4) φ ∧
               ∃ x ∈ A, ∃ s' ∈ finSeqs A, IsConsFinSeq ZFSet.omega.{u} A x s s' ∧
                 ZFSet.pair φ s' ∈ S))))) domSet
  have hGrM : wfRecGraph G ZFSet.omega.{u} ∈ M := wfRecGraph_mem hGM hGDef hW
  have hEvalMem : ∀ {m s}, ZFSet.IsFunc m A s →
      ∀ i : ℕ, envOfFinSeq s i ∈ insert (∅ : ZFSet.{u}) A := by
    intro m s hsF i
    unfold envOfFinSeq
    split_ifs with h
    · exact ZFSet.mem_insert_of_mem _ (apply_mem_codomain hsF (dom_eq_of_isFunc hsF ▸ h))
    · exact ZFSet.mem_insert _ _
  have hStage : ∀ n : ℕ, ∀ p, p ∈ wfRec G (zfNat.{u} n) ↔
      ∃ φ : ZFFormula, formDepthNat φ ≤ n ∧ ∃ s ∈ finSeqs A,
        p = ZFSet.pair (codeFormula.{u} φ) s ∧
        Realize { z : ZFSet.{u} | z ∈ A } φ (envOfFinSeq s) := by
    intro n; induction n with
    | zero =>
      intro p
      rw [wfRec_eq]
      simp only [G, domSet, ZFSet.mem_sep, ZFSet.mem_prod, zfNat]
      constructor
      · rintro ⟨⟨c, hc, s, hs, rfl⟩, c', s', hp, ⟨_, m, hmW, hsF, i, hiW, j, hjW,
            v₁, _, v₂, _, he1, he2, hOr⟩ | ⟨k', hk', _⟩⟩
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          obtain ⟨a, rfl⟩ := mem_omega_iff.mp hiW
          obtain ⟨b, rfl⟩ := mem_omega_iff.mp hjW
          rw [isEvalAt_iff hsF a v₁] at he1; rw [isEvalAt_iff hsF b v₂] at he2
          subst he1; subst he2
          rcases hOr with ⟨rfl, hmem⟩ | ⟨rfl, heq⟩
          · exact ⟨.mem a b, le_rfl, s, hs, rfl, hmem⟩
          · exact ⟨.eq a b, le_rfl, s, hs, rfl, heq⟩
        · exact (ZFSet.notMem_empty _ hk').elim
      · rintro ⟨φ, hd, s, hs, rfl, hreal⟩
        obtain ⟨m, hmW, hsF⟩ := mem_finSeqs.mp hs
        refine ⟨⟨codeFormula φ, codeFormula_mem_codedFormulas φ, s, hs, rfl⟩,
          codeFormula φ, s, rfl, Or.inl ⟨trivial, m, hmW, hsF, ?_⟩⟩
        cases φ with
        | mem a b =>
          exact ⟨zfNat a, zfNat_mem_omega a, zfNat b, zfNat_mem_omega b,
            envOfFinSeq s a, hEvalMem hsF a, envOfFinSeq s b, hEvalMem hsF b,
            (isEvalAt_iff hsF a _).mpr rfl, (isEvalAt_iff hsF b _).mpr rfl, Or.inl ⟨rfl, hreal⟩⟩
        | eq a b =>
          exact ⟨zfNat a, zfNat_mem_omega a, zfNat b, zfNat_mem_omega b,
            envOfFinSeq s a, hEvalMem hsF a, envOfFinSeq s b, hEvalMem hsF b,
            (isEvalAt_iff hsF a _).mpr rfl, (isEvalAt_iff hsF b _).mpr rfl, Or.inr ⟨rfl, hreal⟩⟩
        | not _ => simp only [formDepthNat, nonpos_iff_eq_zero, Nat.add_eq_zero_iff, one_ne_zero,
            and_false] at hd
        | and _ _ => simp only [formDepthNat, nonpos_iff_eq_zero, Nat.add_eq_zero_iff, sup_eq_zero,
            one_ne_zero, and_false] at hd
        | ex _ => simp only [formDepthNat, nonpos_iff_eq_zero, Nat.add_eq_zero_iff, one_ne_zero,
            and_false] at hd
    | succ n ih =>
      intro p
      rw [wfRec_eq]
      simp only [G, domSet, ZFSet.mem_sep, ZFSet.mem_prod]
      have hne0 : zfNat.{u} (n + 1) ≠ ∅ := fun h =>
        ZFSet.notMem_empty (zfNat n) (h ▸ ZFSet.mem_insert _ _)
      constructor
      · rintro ⟨⟨c, hc, s, hs, rfl⟩, c', s', hp, ⟨h0, _⟩ |
          ⟨k', hk', hkEq, S, _, hk'S, Lk, _, hk'Lk, hBody⟩⟩
        · exact (hne0 h0).elim
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          obtain ⟨j, rfl⟩ := mem_omega_iff.mp
            (isOrdinal_omega.isTransitive.mem_trans hk' (zfNat_mem_omega (n + 1)))
          have hjn : j = n := Nat.succ.inj (zfNat_injective hkEq.symm)
          subst j
          obtain ⟨kS, _, hpS⟩ := mem_wfRecGraph.mp hk'S
          obtain ⟨hkS, rfl⟩ := ZFSet.pair_inj.mp hpS
          subst kS
          obtain ⟨kL, _, hpL⟩ := mem_wfRecGraph.mp hk'Lk
          obtain ⟨hkL, rfl⟩ := ZFSet.pair_inj.mp hpL
          subst kL
          rcases hBody with hOld | ⟨φc, hφLk, rfl, hNot⟩ |
            ⟨φc, hφLk, ψc, hψLk, rfl, hφS, hψS⟩ |
            ⟨φc, hφLk, rfl, x, hxA, s', hs'F, hcons, hφS'⟩
          · obtain ⟨φ, hd, s', hs', hp', hreal⟩ := (ih _).mp hOld
            obtain ⟨h1, rfl⟩ := ZFSet.pair_inj.mp hp'
            rw [h1]; exact ⟨φ, Nat.le_succ_of_le hd, s, hs', rfl, hreal⟩
          · obtain ⟨φ, rfl, hd⟩ := (mem_formLayer_iff n).mp hφLk
            refine ⟨.not φ, Nat.succ_le_succ hd, s, hs, rfl, fun hreal => hNot ?_⟩
            exact (ih _).mpr ⟨φ, hd, s, hs, rfl, hreal⟩
          · obtain ⟨φ, rfl, hd₁⟩ := (mem_formLayer_iff n).mp hφLk
            obtain ⟨ψ, rfl, hd₂⟩ := (mem_formLayer_iff n).mp hψLk
            obtain ⟨φ', _, s₁, _, hp₁, hreal₁⟩ := (ih _).mp hφS
            obtain ⟨ψ', _, s₂, _, hp₂, hreal₂⟩ := (ih _).mp hψS
            obtain ⟨h1, rfl⟩ := ZFSet.pair_inj.mp hp₁
            obtain ⟨h2, rfl⟩ := ZFSet.pair_inj.mp hp₂
            rw [← codeFormula_injective h1] at hreal₁
            rw [← codeFormula_injective h2] at hreal₂
            exact ⟨.and φ ψ, Nat.succ_le_succ (max_le hd₁ hd₂), s, hs, rfl, hreal₁, hreal₂⟩
          · obtain ⟨φ, rfl, hd⟩ := (mem_formLayer_iff n).mp hφLk
            obtain ⟨φ', _, s₁, _, hp₁, hreal₁⟩ := (ih _).mp hφS'
            obtain ⟨h1, rfl⟩ := ZFSet.pair_inj.mp hp₁
            rw [← codeFormula_injective h1] at hreal₁
            have hs'Eq := isConsFinSeq_unique hcons; subst hs'Eq
            obtain ⟨m, hmW, hsFunc⟩ := mem_finSeqs.mp hs
            rw [envOfFinSeq_consFinSeq hxA hmW hsFunc] at hreal₁
            exact ⟨.ex φ, Nat.succ_le_succ hd, s, hs, rfl, x, hxA, hreal₁⟩
      · rintro ⟨φ, hd, s, hs, rfl, hreal⟩
        refine ⟨⟨codeFormula φ, codeFormula_mem_codedFormulas φ, s, hs, rfl⟩,
          codeFormula φ, s, rfl, Or.inr ⟨zfNat n, ZFSet.mem_insert _ _, rfl,
            wfRec G (zfNat n),
            mem_ran.mpr ⟨zfNat n, mem_wfRecGraph.mpr ⟨zfNat n, ZFSet.mem_insert _ _, rfl⟩⟩,
            mem_wfRecGraph.mpr ⟨zfNat n, ZFSet.mem_insert _ _, rfl⟩,
            formLayer n,
            mem_ran.mpr ⟨zfNat n, mem_wfRecGraph.mpr ⟨zfNat n, zfNat_mem_omega n, rfl⟩⟩,
            mem_wfRecGraph.mpr ⟨zfNat n, zfNat_mem_omega n, rfl⟩, ?_⟩⟩
        cases φ with
        | mem a b =>
          exact Or.inl ((ih _).mpr ⟨.mem a b, Nat.zero_le n, s, hs, rfl, hreal⟩)
        | eq a b =>
          exact Or.inl ((ih _).mpr ⟨.eq a b, Nat.zero_le n, s, hs, rfl, hreal⟩)
        | not ψ =>
          have hd' : formDepthNat ψ ≤ n := Nat.le_of_succ_le_succ hd
          refine Or.inr (Or.inl ⟨codeFormula ψ, (mem_formLayer_iff n).mpr ⟨ψ, rfl, hd'⟩, rfl,
            fun hS => ?_⟩)
          obtain ⟨ψ', _, s', _, hp', hreal'⟩ := (ih _).mp hS
          obtain ⟨h1, rfl⟩ := ZFSet.pair_inj.mp hp'
          rw [← codeFormula_injective h1] at hreal'
          exact hreal hreal'
        | and ψ₁ ψ₂ =>
          have hd' : max (formDepthNat ψ₁) (formDepthNat ψ₂) ≤ n := Nat.le_of_succ_le_succ hd
          have hd₁ := le_trans (le_max_left _ _) hd'
          have hd₂ := le_trans (le_max_right _ _) hd'
          exact Or.inr (Or.inr (Or.inl ⟨codeFormula ψ₁, (mem_formLayer_iff n).mpr ⟨ψ₁, rfl, hd₁⟩,
            codeFormula ψ₂, (mem_formLayer_iff n).mpr ⟨ψ₂, rfl, hd₂⟩, rfl,
            (ih _).mpr ⟨ψ₁, hd₁, s, hs, rfl, hreal.1⟩,
            (ih _).mpr ⟨ψ₂, hd₂, s, hs, rfl, hreal.2⟩⟩))
        | ex ψ =>
          have hd' : formDepthNat ψ ≤ n := Nat.le_of_succ_le_succ hd
          obtain ⟨x, hxA, hreal'⟩ := hreal
          obtain ⟨m, hmW, hsFunc⟩ := mem_finSeqs.mp hs
          have hcons := consFinSeq_isConsFinSeq hxA hmW hsFunc
          have hcMem : consFinSeq x s ∈ finSeqs A := consFinSeq_mem_finSeqs hxA hs
          refine Or.inr (Or.inr (Or.inr ⟨codeFormula ψ, (mem_formLayer_iff n).mpr ⟨ψ, rfl, hd'⟩,
            rfl, x, hxA, consFinSeq x s, hcMem, hcons, (ih _).mpr ⟨ψ, hd', consFinSeq x s, hcMem,
              rfl, ?_⟩⟩))
          rwa [envOfFinSeq_consFinSeq hxA hmW hsFunc]
  have hSatEq : satRel A = ZFSet.sUnion (ran (wfRecGraph G ZFSet.omega.{u})) := by
    ext p
    rw [ZFSet.mem_sUnion]
    constructor
    · intro hp
      obtain ⟨c, hc, s, hs, rfl, φ, rfl, hreal⟩ := ZFSet.mem_pairSep.mp hp
      exact ⟨wfRec G (zfNat (formDepthNat φ)), mem_ran.mpr
        ⟨zfNat (formDepthNat φ), mem_wfRecGraph.mpr
          ⟨zfNat (formDepthNat φ), zfNat_mem_omega _, rfl⟩⟩,
        (hStage (formDepthNat φ) _).mpr ⟨φ, le_rfl, s, hs, rfl, hreal⟩⟩
    · rintro ⟨S, hS, hp⟩
      obtain ⟨k, hkS⟩ := mem_ran.mp hS
      obtain ⟨k', hk', hp'⟩ := mem_wfRecGraph.mp hkS
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hk'
      obtain ⟨φ, _, s, hs, rfl, hreal⟩ := (hStage n p).mp hp
      exact (pair_mem_satRel hs).mpr hreal
  rw [hSatEq]
  exact TransitiveModel.sUnion_mem (ran_mem hGrM)

/-- Every set `A ∈ M` admits a strict well-order `R ∈ M` (via `TransitiveModel.choice`). -/
theorem exists_strictWellOrder_mem {A : ZFSet.{u}} (hAM : A ∈ M) :
    ∃ R ∈ M, IsStrictWellOrder A R := by
  have hTrans := TransitiveModel.trans (M := M)
  obtain ⟨α, hαM, hαOrd, f, hfM, hfInj⟩ := exists_ordinal_hasInjectionIn (M := M) hAM
  let R := ZFSet.sep (fun p => ∃ x ∈ A, ∃ y ∈ A, p = ZFSet.pair x y ∧
      ∃ ξ ∈ α, ∃ η ∈ α, ZFSet.pair x ξ ∈ f ∧ ZFSet.pair y η ∈ f ∧ ξ ∈ η)
    (ZFSet.prod A A)
  have hRM : R ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ x ∈ ρ 1, ∃ y ∈ ρ 1, ρ 0 = ZFSet.pair x y ∧
          ∃ ξ ∈ ρ 2, ∃ η ∈ ρ 2, ZFSet.pair x ξ ∈ ρ 3 ∧ ZFSet.pair y η ∈ ρ 3 ∧ ξ ∈ η) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 4 (PureDelta0.bex 5
          ((PureDelta0.pair_mem 3 1 7).and
            ((PureDelta0.pair_mem 2 0 7).and (PureDelta0.mem 1 0)))))))
    have hD1 := hRaw.toDefinable1 (M := M) [A, α, f] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hAM hAM)
  have hRmem : ∀ x y, x ∈ A → y ∈ A →
      (ZFSet.pair x y ∈ R ↔ apply f x ∈ apply f y) := fun x y hx hy => by
    have hfn := isFunction_of_isFunc hfInj.1
    have hdom := dom_eq_of_isFunc hfInj.1
    have hpx := pair_apply_mem hfn (hdom.symm ▸ hx)
    have hpy := pair_apply_mem hfn (hdom.symm ▸ hy)
    have hax := apply_mem_codomain hfInj.1 hx
    have hay := apply_mem_codomain hfInj.1 hy
    simp only [R, ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨_, x', _, y', _, hp, ξ, _, η, _, hx'ξ, hy'η, hξη⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      rw [apply_eq_of_mem hfn hx'ξ, apply_eq_of_mem hfn hy'η]
      exact hξη
    · intro hlt
      exact ⟨⟨hx, hy⟩, x, hx, y, hy, rfl, apply f x, hax, apply f y, hay, hpx, hpy, hlt⟩
  refine ⟨R, hRM, ZFSet.sep_subset, fun x hx hxx => ZFSet.mem_irrefl _ ((hRmem x x hx hx).mp hxx),
    fun x hx y hy z hz hxy hyz => (hRmem x z hx hz).mpr
      ((hαOrd.mem (apply_mem_codomain hfInj.1 hz)).isTransitive.mem_trans
        ((hRmem x y hx hy).mp hxy) ((hRmem y z hy hz).mp hyz)),
    fun x hx y hy => ?_, ?_⟩
  · rcases ZFSet.IsOrdinal.mem_trichotomous (hαOrd.mem (apply_mem_codomain hfInj.1 hx))
        (hαOrd.mem (apply_mem_codomain hfInj.1 hy)) with hlt | heq | hgt
    · exact Or.inl ((hRmem x y hx hy).mpr hlt)
    · exact Or.inr (Or.inl (hfInj.apply_inj hx hy heq))
    · exact Or.inr (Or.inr ((hRmem y x hy hx).mpr hgt))
  · refine Subrelation.wf (r := fun a b : { z : ZFSet.{u} // z ∈ A } =>
        (apply f a.val).rank < (apply f b.val).rank) ?_
      (InvImage.wf (fun a : { z : ZFSet.{u} // z ∈ A } => (apply f a.val).rank)
        (wellFounded_lt (α := Ordinal.{u})))
    intro a b hab
    exact ZFSet.rank_lt_of_mem ((hRmem a.val b.val a.property b.property).mp hab)

/-- `skolemHull A R X ∈ M` in EVERY `[TransitiveModel M]` (no `V = L` needed!). -/
theorem skolemHull_mem_general {A R X : ZFSet.{u}}
    (hAM : A ∈ M) (hRM : R ∈ M) (hXM : X ∈ M) :
    skolemHull A R X ∈ M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hC : codedFormulas.{u} ∈ M := codedFormulas_mem
  have hFM : finSeqs A ∈ M := finSeqs_mem_of_mem hAM
  have hSM : satRel A ∈ M := satRel_mem hAM
  -- Reuse the `PureDelta0` structure of `skolemRecStep`:
  have hStepRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=x, 1=k, 2=r, 3=A, 4=R, 5=F, 6=S, 7=X, 8=C, 9=w`
      (ρ 1 = ∅ ∧ ρ 0 ∈ ρ 7) ∨
      (∃ m ∈ ρ 1, ρ 1 = insert m m ∧ ∃ Y ∈ ran (ρ 2), ZFSet.pair m Y ∈ ρ 2 ∧
        (ρ 0 ∈ Y ∨
         (∃ c ∈ ρ 8, ∃ s ∈ ρ 5, (∀ p ∈ s, ∃ j v, p = ZFSet.pair j v ∧ v ∈ Y) ∧
           (∃ s' ∈ ρ 5, IsConsFinSeq (ρ 9) (ρ 3) (ρ 0) s s' ∧ ZFSet.pair c s' ∈ ρ 6) ∧
           (∀ x' ∈ ρ 3, ZFSet.pair x' (ρ 0) ∈ ρ 4 →
             ∀ s' ∈ ρ 5, IsConsFinSeq (ρ 9) (ρ 3) x' s s' → ZFSet.pair c s' ∉ ρ 6))))) := by
    have hWit : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=x, 1=A, 2=R, 3=F, 4=S, 5=Y, 6=C, 7=w`
        ∃ c ∈ ρ 6, ∃ s ∈ ρ 3, (∀ p ∈ s, ∃ j v, p = ZFSet.pair j v ∧ v ∈ ρ 5) ∧
          (∃ s' ∈ ρ 3, IsConsFinSeq (ρ 7) (ρ 1) (ρ 0) s s' ∧ ZFSet.pair c s' ∈ ρ 4) ∧
          (∀ x' ∈ ρ 1, ZFSet.pair x' (ρ 0) ∈ ρ 2 →
            ∀ s' ∈ ρ 3, IsConsFinSeq (ρ 7) (ρ 1) x' s s' → ZFSet.pair c s' ∉ ρ 4)) :=
      PureDelta0.bex 6 (PureDelta0.bex 4
        ((PureDelta0.ball 0 (PureDelta0.bex_pair 0 (PureDelta0.mem 0 10))).and
          ((PureDelta0.bex 5
              ((pureDelta0_isConsFinSeq 10 4 3 1 0).and (PureDelta0.pair_mem 2 0 7))).and
           (PureDelta0.ball 3 ((PureDelta0.pair_mem 0 3 5).imp
            (PureDelta0.ball 6 ((pureDelta0_isConsFinSeq 11 5 1 2 0).imp
              (PureDelta0.pair_mem 3 0 8).not)))))))
    let shift : ℕ → ℕ
      | 0 => 2 | 1 => 5 | 2 => 6 | 3 => 7 | 4 => 8 | 5 => 0 | 6 => 10 | _ => 11
    exact ((PureDelta0.isEmpty 1).and (PureDelta0.mem 0 7)).or
      (PureDelta0.bex 1 ((PureDelta0.isSucc 0 2).and
        (PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 1 0 4).and
          ((PureDelta0.mem 2 0).or (hWit.reindex shift))))))
  let l := [A, R, finSeqs A, satRel A, X, codedFormulas.{u}, ZFSet.omega.{u}]
  have hl : ∀ z ∈ l, z ∈ M := fun z hz => by
    simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption
  obtain ⟨hGM, hGDef⟩ := sep_wfRec_mem_and_def hStepRaw hAM l hl
  exact TransitiveModel.sUnion_mem (ran_mem (wfRecGraph_mem hGM hGDef hW))

/-- One-step Skolem hull preserves countability inside any `[TransitiveModel M]`. -/
theorem isCountableIn_skolemStep {A R Y : ZFSet.{u}}
    (hAM : A ∈ M) (hRM : R ∈ M) (hYM : Y ∈ M) (hYA : Y ⊆ A)
    (hWO : IsStrictWellOrder A R) (hYCnt : IsCountableIn M Y) :
    IsCountableIn M (skolemStep A R (finSeqs A) (satRel A) Y) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hCM : codedFormulas.{u} ∈ M := codedFormulas_mem
  have hFM : finSeqs A ∈ M := finSeqs_mem_of_mem hAM
  have hSM : satRel A ∈ M := satRel_mem hAM
  have hFYM : finSeqs Y ∈ M := finSeqs_mem_of_mem hYM
  have hFYCnt : IsCountableIn M (finSeqs Y) :=
    hasInjectionIn_trans hFYM (finSeqs_mem_of_mem hW) hW
      (hasInjectionIn_finSeqs_map hYM hW hYCnt)
      (hasInjectionIn_finSeqs_card hW (isCardinalIn_alephNatIn 0) (fun _ h => h)
        (finSeqs_mem_of_mem hW))
  let D := ZFSet.prod codedFormulas.{u} (finSeqs Y)
  have hDM : D ∈ M := TransitiveModel.prod_mem hCM hFYM
  have hDCnt : IsCountableIn M D := isCountableIn_prod hCM hFYM isCountableIn_codedFormulas hFYCnt
  let Z := ZFSet.sep (fun x =>
    ∃ c ∈ codedFormulas.{u}, ∃ s ∈ finSeqs A,
      (∀ p ∈ s, ∃ k v, p = ZFSet.pair k v ∧ v ∈ Y) ∧
      (∃ s' ∈ finSeqs A, IsConsFinSeq ZFSet.omega.{u} A x s s' ∧ ZFSet.pair c s' ∈ satRel A) ∧
      (∀ x' ∈ A, ZFSet.pair x' x ∈ R →
        ∀ s' ∈ finSeqs A, IsConsFinSeq ZFSet.omega.{u} A x' s s' →
          ZFSet.pair c s' ∉ satRel A)) A
  have hZM : Z ∈ M := by
    have hWit : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ c ∈ ρ 6, ∃ s ∈ ρ 3, (∀ p ∈ s, ∃ j v, p = ZFSet.pair j v ∧ v ∈ ρ 5) ∧
          (∃ s' ∈ ρ 3, IsConsFinSeq (ρ 7) (ρ 1) (ρ 0) s s' ∧ ZFSet.pair c s' ∈ ρ 4) ∧
          (∀ x' ∈ ρ 1, ZFSet.pair x' (ρ 0) ∈ ρ 2 →
            ∀ s' ∈ ρ 3, IsConsFinSeq (ρ 7) (ρ 1) x' s s' → ZFSet.pair c s' ∉ ρ 4)) :=
      PureDelta0.bex 6 (PureDelta0.bex 4
        ((PureDelta0.ball 0 (PureDelta0.bex_pair 0 (PureDelta0.mem 0 10))).and
          ((PureDelta0.bex 5
              ((pureDelta0_isConsFinSeq 10 4 3 1 0).and (PureDelta0.pair_mem 2 0 7))).and
           (PureDelta0.ball 3 ((PureDelta0.pair_mem 0 3 5).imp
            (PureDelta0.ball 6 ((pureDelta0_isConsFinSeq 11 5 1 2 0).imp
              (PureDelta0.pair_mem 3 0 8).not)))))))
    have hD1 := hWit.toDefinable1 (M := M) [A, R, finSeqs A, satRel A, Y, codedFormulas.{u},
        ZFSet.omega.{u}] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) hAM
  -- Map each `x ∈ Z` to some `(c, s) ∈ D` witnessing it; since the witness `x` is the unique
  -- `R`-least witness for `(c, s)`, this gives a partial surjection `D ⇀ Z`, so `Z` is countable!
  have hZCnt : IsCountableIn M Z := by
    rcases ZFSet.eq_empty_or_nonempty Z with hZ0 | ⟨x₀, hx₀Z⟩
    · rw [hZ0]; exact isCountableIn_empty
    · let g := ZFSet.sep (fun pr => ∃ c ∈ codedFormulas.{u}, ∃ s ∈ finSeqs Y, ∃ x ∈ Z,
          pr = ZFSet.pair (ZFSet.pair c s) x ∧
          ((∃ s' ∈ finSeqs A, IsConsFinSeq ZFSet.omega.{u} A x s s' ∧ ZFSet.pair c s' ∈ satRel A) ∧
           (∀ x' ∈ A, ZFSet.pair x' x ∈ R →
             ∀ s' ∈ finSeqs A, IsConsFinSeq ZFSet.omega.{u} A x' s s' →
               ZFSet.pair c s' ∉ satRel A) ∨
           ((∀ y ∈ A, ∀ s' ∈ finSeqs A, IsConsFinSeq ZFSet.omega.{u} A y s s' →
               ZFSet.pair c s' ∉ satRel A) ∧ x = x₀)))
        (ZFSet.prod D Z)
      have hx₀M := TransitiveModel.trans hZM hx₀Z
      have hgM : g ∈ M := by
        -- `0=pr, 1=C, 2=FY, 3=Z, 4=F, 5=w, 6=A, 7=S, 8=R, 9=x₀`
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ c ∈ ρ 1, ∃ s ∈ ρ 2, ∃ x ∈ ρ 3,
              (∃ cs x', ρ 0 = ZFSet.pair cs x' ∧ cs = ZFSet.pair c s ∧ x' = x) ∧
              (((∃ s' ∈ ρ 4, IsConsFinSeq (ρ 5) (ρ 6) x s s' ∧ ZFSet.pair c s' ∈ ρ 7) ∧
                (∀ x' ∈ ρ 6, ZFSet.pair x' x ∈ ρ 8 →
                  ∀ s' ∈ ρ 4, IsConsFinSeq (ρ 5) (ρ 6) x' s s' → ZFSet.pair c s' ∉ ρ 7)) ∨
               ((∀ y ∈ ρ 6, ∀ s' ∈ ρ 4, IsConsFinSeq (ρ 5) (ρ 6) y s s' →
                   ZFSet.pair c s' ∉ ρ 7) ∧ x = ρ 9))) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5
            ((PureDelta0.bex_pair 3 ((PureDelta0.isPair 4 3 1).and (PureDelta0.eq 0 2))).and
              (((PureDelta0.bex 7 ((pureDelta0_isConsFinSeq 9 10 1 2 0).and
                  (PureDelta0.pair_mem 3 0 11))).and
                (PureDelta0.ball 9 ((PureDelta0.pair_mem 0 1 12).imp
                  (PureDelta0.ball 8 ((pureDelta0_isConsFinSeq 10 11 1 3 0).imp
                    (PureDelta0.pair_mem 4 0 12).not))))).or
               ((PureDelta0.ball 9 (PureDelta0.ball 8 ((pureDelta0_isConsFinSeq 10 11 1 3 0).imp
                  (PureDelta0.pair_mem 4 0 12).not))).and (PureDelta0.eq 0 12))))))
        have hD1 := hRaw.toDefinable1 (M := M)
          [codedFormulas.{u}, finSeqs Y, Z, finSeqs A, ZFSet.omega.{u}, A, satRel A, R, x₀]
          (fun z hz => by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ]
          refine exists_congr fun c => and_congr_right fun _ =>
            exists_congr fun s => and_congr_right fun _ =>
            exists_congr fun x => and_congr_right fun _ =>
            and_congr ?_ Iff.rfl
          exact ⟨fun ⟨cs, x', h1, h2, h3⟩ => by rw [h2, h3] at h1; exact h1,
            fun h1 => ⟨ZFSet.pair c s, x, h1, rfl, rfl⟩⟩)
          (TransitiveModel.prod_mem hDM hZM)
      have hSurj : HasSurjectionIn M D Z := by
        refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun cs hcs => ?_⟩, fun x hxZ => ?_⟩
        · obtain ⟨c, hcC, s, hsFY, rfl⟩ := ZFSet.mem_prod.mp hcs
          have hsFA : s ∈ finSeqs A := by
            obtain ⟨n, hnW, hsF⟩ := mem_finSeqs.mp hsFY
            exact mem_finSeqs.mpr ⟨n, hnW,
              ⟨fun p hp => by
                obtain ⟨j, hj, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hp)
                exact ZFSet.pair_mem_prod.mpr ⟨hj, hYA hv⟩, hsF.2⟩⟩
          by_cases hex : ∃ y ∈ A, ∃ s' ∈ finSeqs A,
              IsConsFinSeq ZFSet.omega.{u} A y s s' ∧ ZFSet.pair c s' ∈ satRel A
          · let W : Set { z : ZFSet.{u} // z ∈ A } :=
              { y | ∃ s' ∈ finSeqs A, IsConsFinSeq ZFSet.omega.{u} A y.val s s' ∧
                  ZFSet.pair c s' ∈ satRel A }
            have hWne : W.Nonempty := let ⟨y, hyA, h⟩ := hex; ⟨⟨y, hyA⟩, h⟩
            let ySub := hWO.2.2.2.2.min W hWne
            let y := ySub.val
            have hyA : y ∈ A := ySub.property
            have hyWit : ∃ s' ∈ finSeqs A, IsConsFinSeq ZFSet.omega.{u} A y s s' ∧
                ZFSet.pair c s' ∈ satRel A := hWO.2.2.2.2.min_mem W hWne
            have hyMin : ∀ x' ∈ A, ZFSet.pair x' y ∈ R →
                ∀ s' ∈ finSeqs A, IsConsFinSeq ZFSet.omega.{u} A x' s s' →
                  ZFSet.pair c s' ∉ satRel A := fun x' hx' hlt s' hs' hcons hsat =>
              hWO.2.2.2.2.not_lt_min W (x := ⟨x', hx'⟩) ⟨s', hs', hcons, hsat⟩ hlt
            have hyZ : y ∈ Z := by
              refine ZFSet.mem_sep.mpr ⟨hyA, c, hcC, s, hsFA, fun p hp => ?_, hyWit, hyMin⟩
              obtain ⟨_, _, hsF⟩ := mem_finSeqs.mp hsFY
              obtain ⟨j, _, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hp)
              exact ⟨j, v, rfl, hv⟩
            refine ⟨y, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hcs, hyZ⟩,
              c, hcC, s, hsFY, y, hyZ, rfl, Or.inl ⟨hyWit, hyMin⟩⟩, fun y' hy' => ?_⟩
            obtain ⟨_, c', _, s', _, _, hy'Z, hp, ⟨hy'Wit, hy'Min⟩ | ⟨hNo, _⟩⟩ :=
              ZFSet.mem_sep.mp hy'
            · obtain ⟨hcsEq, rfl⟩ := ZFSet.pair_inj.mp hp
              obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hcsEq
              have hy'A : y' ∈ A := (ZFSet.mem_sep.mp hy'Z).1
              rcases hWO.2.2.2.1 y' hy'A y hyA with hlt | heq | hgt
              · obtain ⟨s', hs', hcons', hsat'⟩ := hy'Wit
                exact (hyMin y' hy'A hlt s' hs' hcons' hsat').elim
              · exact heq
              · obtain ⟨s', hs', hcons', hsat'⟩ := hyWit
                exact (hy'Min y hyA hgt s' hs' hcons' hsat').elim
            · obtain ⟨hcsEq, _⟩ := ZFSet.pair_inj.mp hp
              obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hcsEq
              obtain ⟨s', hs', hcons', hsat'⟩ := hyWit
              exact (hNo y hyA s' hs' hcons' hsat').elim
          · push Not at hex
            refine ⟨x₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hcs, hx₀Z⟩,
              c, hcC, s, hsFY, x₀, hx₀Z, rfl, Or.inr ⟨hex, rfl⟩⟩, fun y' hy' => ?_⟩
            obtain ⟨_, c', _, s', _, _, hy'Z, hp, ⟨⟨s', hs', hcons', hsat'⟩, _⟩ | ⟨_, rfl⟩⟩ :=
              ZFSet.mem_sep.mp hy'
            · obtain ⟨hcsEq, rfl⟩ := ZFSet.pair_inj.mp hp
              obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hcsEq
              exact (hex y' (ZFSet.mem_sep.mp hy'Z).1 s' hs' hcons' hsat').elim
            · obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hp
              rfl
        · obtain ⟨_, c, hcC, s, hsFA, hRng, hWit, hMin⟩ := ZFSet.mem_sep.mp hxZ
          have hsFY : s ∈ finSeqs Y := by
            obtain ⟨n, hnW, hsF⟩ := mem_finSeqs.mp hsFA
            exact mem_finSeqs.mpr ⟨n, hnW,
              ⟨fun p hp => by
                obtain ⟨j, hj, v, _, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hp)
                obtain ⟨_, _, hp', hvY⟩ := hRng (ZFSet.pair j v) hp
                obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hp'
                exact ZFSet.pair_mem_prod.mpr ⟨hj, hvY⟩, hsF.2⟩⟩
          exact ⟨ZFSet.pair c s, ZFSet.pair_mem_prod.mpr ⟨hcC, hsFY⟩,
            ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
              ⟨ZFSet.pair_mem_prod.mpr ⟨hcC, hsFY⟩, hxZ⟩,
              c, hcC, s, hsFY, x, hxZ, rfl, Or.inl ⟨hWit, hMin⟩⟩⟩
      exact isCountableIn_of_hasSurjectionIn hZM hDM hSurj hDCnt
  exact isCountableIn_union hYM hZM hYCnt hZCnt

/-- `skolemHull A R X` is countable in `M` whenever `X ⊆ A` is countable in `M`. -/
theorem isCountableIn_skolemHull {A R X : ZFSet.{u}}
    (hAM : A ∈ M) (hRM : R ∈ M) (hXM : X ∈ M) (hXA : X ⊆ A)
    (hWO : IsStrictWellOrder A R) (hXCnt : IsCountableIn M X) :
    IsCountableIn M (skolemHull A R X) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hC : codedFormulas.{u} ∈ M := codedFormulas_mem
  have hFM : finSeqs A ∈ M := finSeqs_mem_of_mem hAM
  have hSM : satRel A ∈ M := satRel_mem hAM
  have hStepRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (ρ 1 = ∅ ∧ ρ 0 ∈ ρ 7) ∨
      (∃ m ∈ ρ 1, ρ 1 = insert m m ∧ ∃ Y ∈ ran (ρ 2), ZFSet.pair m Y ∈ ρ 2 ∧
        (ρ 0 ∈ Y ∨
         (∃ c ∈ ρ 8, ∃ s ∈ ρ 5, (∀ p ∈ s, ∃ j v, p = ZFSet.pair j v ∧ v ∈ Y) ∧
           (∃ s' ∈ ρ 5, IsConsFinSeq (ρ 9) (ρ 3) (ρ 0) s s' ∧ ZFSet.pair c s' ∈ ρ 6) ∧
           (∀ x' ∈ ρ 3, ZFSet.pair x' (ρ 0) ∈ ρ 4 →
             ∀ s' ∈ ρ 5, IsConsFinSeq (ρ 9) (ρ 3) x' s s' → ZFSet.pair c s' ∉ ρ 6))))) := by
    have hWit : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ c ∈ ρ 6, ∃ s ∈ ρ 3, (∀ p ∈ s, ∃ j v, p = ZFSet.pair j v ∧ v ∈ ρ 5) ∧
          (∃ s' ∈ ρ 3, IsConsFinSeq (ρ 7) (ρ 1) (ρ 0) s s' ∧ ZFSet.pair c s' ∈ ρ 4) ∧
          (∀ x' ∈ ρ 1, ZFSet.pair x' (ρ 0) ∈ ρ 2 →
            ∀ s' ∈ ρ 3, IsConsFinSeq (ρ 7) (ρ 1) x' s s' → ZFSet.pair c s' ∉ ρ 4)) :=
      PureDelta0.bex 6 (PureDelta0.bex 4
        ((PureDelta0.ball 0 (PureDelta0.bex_pair 0 (PureDelta0.mem 0 10))).and
          ((PureDelta0.bex 5
              ((pureDelta0_isConsFinSeq 10 4 3 1 0).and (PureDelta0.pair_mem 2 0 7))).and
           (PureDelta0.ball 3 ((PureDelta0.pair_mem 0 3 5).imp
            (PureDelta0.ball 6 ((pureDelta0_isConsFinSeq 11 5 1 2 0).imp
              (PureDelta0.pair_mem 3 0 8).not)))))))
    let shift : ℕ → ℕ
      | 0 => 2 | 1 => 5 | 2 => 6 | 3 => 7 | 4 => 8 | 5 => 0 | 6 => 10 | _ => 11
    exact ((PureDelta0.isEmpty 1).and (PureDelta0.mem 0 7)).or
      (PureDelta0.bex 1 ((PureDelta0.isSucc 0 2).and
        (PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 1 0 4).and
          ((PureDelta0.mem 2 0).or (hWit.reindex shift))))))
  let l := [A, R, finSeqs A, satRel A, X, codedFormulas.{u}, ZFSet.omega.{u}]
  have hl : ∀ z ∈ l, z ∈ M := fun z hz => by
    simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption
  obtain ⟨hGM, hGDef⟩ := sep_wfRec_mem_and_def hStepRaw hAM l hl
  let Gr := wfRecGraph (skolemRecStep A R (finSeqs A) (satRel A) X) ZFSet.omega.{u}
  have hGrM : Gr ∈ M := wfRecGraph_mem hGM hGDef hW
  have hStageMem : ∀ n : ℕ,
      wfRec (skolemRecStep A R (finSeqs A) (satRel A) X) (zfNat.{u} n) ∈ M := fun n =>
    TransitiveModel.trans (ran_mem hGrM) (mem_ran.mpr
      ⟨zfNat n, mem_wfRecGraph.mpr ⟨zfNat n, zfNat_mem_omega n, rfl⟩⟩)
  have hStageSub : ∀ n : ℕ,
      wfRec (skolemRecStep A R (finSeqs A) (satRel A) X) (zfNat.{u} n) ⊆ A := fun n x hx => by
    rw [wfRec_eq] at hx; exact (ZFSet.mem_sep.mp hx).1
  have hStageCnt : ∀ n : ℕ,
      IsCountableIn M (wfRec (skolemRecStep A R (finSeqs A) (satRel A) X) (zfNat.{u} n)) := by
    intro n; induction n with
    | zero => rw [skolemRecStep_wfRec_zero hXA]; exact hXCnt
    | succ n ih =>
      rw [skolemRecStep_wfRec_succ]
      exact isCountableIn_skolemStep hAM hRM (hStageMem n) (hStageSub n) hWO ih
  have hRanCnt : IsCountableIn M (ran Gr) := by
    have hFunc : ZFSet.IsFunc ZFSet.omega.{u} (ran Gr) Gr := by
      refine ⟨fun p hp => ?_, fun k hk => ?_⟩
      · obtain ⟨k, hk, rfl⟩ := mem_wfRecGraph.mp hp
        exact ZFSet.pair_mem_prod.mpr ⟨hk, mem_ran.mpr ⟨k, hp⟩⟩
      · refine ⟨wfRec _ k, mem_wfRecGraph.mpr ⟨k, hk, rfl⟩, fun y hy => ?_⟩
        obtain ⟨k', _, hp⟩ := mem_wfRecGraph.mp hy
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        rfl
    exact hasInjectionIn_of_hasSurjectionIn (ran_mem hGrM) hW
      ⟨Gr, hGrM, hFunc, fun Y hY => by
        obtain ⟨k, hkY⟩ := mem_ran.mp hY
        obtain ⟨k', hk', hp⟩ := mem_wfRecGraph.mp hkY
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        exact ⟨k, hk', hkY⟩⟩
  exact isCountableIn_sUnion_of_isCountableIn (ran_mem hGrM) hRanCnt fun Y hY => by
    obtain ⟨k, hkY⟩ := mem_ran.mp hY
    obtain ⟨k', hk', hp⟩ := mem_wfRecGraph.mp hkY
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hk'
    exact hStageCnt n

/-- `N` is an elementary submodel of `H` (`N ≺ H`) for all `ZFFormula`s. -/
def IsElemSubmodel (H N : ZFSet.{u}) : Prop :=
  N ⊆ H ∧ ∀ (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}), (∀ i, ρ i ∈ N) →
    (Realize { z : ZFSet.{u} | z ∈ N } φ ρ ↔ Realize { z : ZFSet.{u} | z ∈ H } φ ρ)

/-- `N` is a countable elementary submodel of `H` inside `M`. -/
def IsCountableElemSubmodel (M : Set ZFSet.{u}) (N H : ZFSet.{u}) : Prop :=
  N ∈ M ∧ IsCountableIn M N ∧ IsElemSubmodel H N

/-- **Internal Downward Löwenheim–Skolem Theorem**: for any `H ∈ M` and any countable subset
`X ∈ M` of `H`, there exists `N ∈ M` with `X ⊆ N`, `IsCountableIn M N`, and `N ≺ H`. -/
theorem exists_countable_elemSubmodel {H X : ZFSet.{u}}
    (hHM : H ∈ M) (hXM : X ∈ M) (hXH : X ⊆ H) (hXCnt : IsCountableIn M X) :
    ∃ N ∈ M, X ⊆ N ∧ IsCountableElemSubmodel M N H := by
  obtain ⟨R, hRM, hWO⟩ := exists_strictWellOrder_mem (M := M) hHM
  let N := skolemHull H R X
  refine ⟨N, skolemHull_mem_general hHM hRM hXM, skolemHull_subset_base hXH,
    skolemHull_mem_general hHM hRM hXM,
    isCountableIn_skolemHull hHM hRM hXM hXH hWO hXCnt,
    skolemHull_subset_ambient, fun φ ρ hρ => skolemHull_realize_iff hWO φ ρ hρ⟩

end InternalDLS

/-! ## Section 4: Reflection and Closure Properties of `N ≺ H(θ)^M` -/

section ElemSubmodelReflection

/-- **Unique-Definition Reflection**: if `N ≺ H` and `d ∈ H` is uniquely defined in `H` by a
formula `φ` with parameters in `N`, then `d ∈ N`. -/
theorem elemSubmodel_mem_of_unique_def {H N : ZFSet.{u}} (hEl : IsElemSubmodel H N)
    {φ : ZFFormula} {ρ : ℕ → ZFSet.{u}} (hρ : ∀ i, ρ i ∈ N)
    {d : ZFSet.{u}} (hdH : d ∈ H)
    (hDef : ∀ x ∈ H, Realize { z : ZFSet.{u} | z ∈ H } φ (envCons x ρ) ↔ x = d) :
    d ∈ N := by
  have hExH : Realize { z : ZFSet.{u} | z ∈ H } (.ex φ) ρ :=
    ⟨d, hdH, (hDef d hdH).mpr rfl⟩
  obtain ⟨d', hd'N, hRealN⟩ := (hEl.2 (.ex φ) ρ hρ).mpr hExH
  have hRealH : Realize { z : ZFSet.{u} | z ∈ H } φ (envCons d' ρ) :=
    (hEl.2 φ (envCons d' ρ) (fun i => by cases i <;> [exact hd'N; exact hρ _])).mp hRealN
  have heq : d' = d := (hDef d' (hEl.1 hd'N)).mp hRealH
  exact heq ▸ hd'N

/-- **Definable-Subset Reflection**: if `N ≺ H`, `H` is transitive, `A ∈ N`, and `D ⊆ A` (`D ∈ H`)
is defined over `H` by a formula `φ` with parameters in `N`, then `D ∈ N`. -/
theorem elemSubmodel_sep_mem {H N : ZFSet.{u}} (hEl : IsElemSubmodel H N)
    (hHTrans : H.IsTransitive) {φ : ZFFormula} {ρ : ℕ → ZFSet.{u}} (hρ : ∀ i, ρ i ∈ N)
    {A D : ZFSet.{u}} (hAN : A ∈ N) (hDH : D ∈ H) (hDsub : D ⊆ A)
    (hDef : ∀ r ∈ A, r ∈ D ↔ Realize { z : ZFSet.{u} | z ∈ H } φ (envCons r ρ)) :
    D ∈ N := by
  -- Formula `ψ(x, A, ρ)` saying `∀ r, r ∈ x ↔ r ∈ A ∧ φ(r, ρ)`.
  -- Free variables of `ψ`: `0=x, 1=A, i+2=ρ i`.
  -- Inside `all` (`0=r`): `0=r, 1=x, 2=A, i+3=ρ i`.
  let φ' := φ.reindex (fun | 0 => 0 | n + 1 => n + 3)
  let ψ : ZFFormula := ZFFormula.all ((ZFFormula.mem 0 1).iff ((ZFFormula.mem 0 2).and φ'))
  have hρ' : ∀ i, envCons A ρ i ∈ N := fun i => by cases i <;> [exact hAN; exact hρ _]
  refine elemSubmodel_mem_of_unique_def hEl (φ := ψ) hρ' hDH fun x hxH => ?_
  simp only [ψ, φ', realize_all, realize_iff, realize_mem, realize_and, realize_reindex,
    Set.mem_ofPred_eq]
  have hComp : ∀ r, (envCons r (envCons x (envCons A ρ)) ∘
      fun | 0 => 0 | n + 1 => n + 3) = envCons r ρ := fun r => by
    funext i; cases i <;> rfl
  simp only [hComp, envCons_zero, envCons_succ]
  constructor
  · intro hall
    ext r; constructor
    · intro hrx
      obtain ⟨hrA, hφr⟩ := (hall r (hHTrans x hxH hrx)).mp hrx
      exact (hDef r hrA).mpr hφr
    · intro hrD
      have hrA := hDsub hrD
      exact (hall r (hHTrans A (hEl.1 hAN) hrA)).mpr ⟨hrA, (hDef r hrA).mp hrD⟩
  · intro heq r hrH
    rw [heq]
    exact ⟨fun hrD => ⟨hDsub hrD, (hDef r (hDsub hrD)).mp hrD⟩,
      fun ⟨hrA, hφr⟩ => (hDef r hrA).mpr hφr⟩

/-- **Existential Witness Reflection**: if `N ≺ H`, `H` is transitive, `ρ` lies in `N`, and
`∃ x ∈ H, Realize H φ (envCons x ρ)`, then `∃ x ∈ N, Realize H φ (envCons x ρ)`. -/
theorem elemSubmodel_witness {H N : ZFSet.{u}} (hEl : IsElemSubmodel H N)
    {φ : ZFFormula} {ρ : ℕ → ZFSet.{u}} (hρ : ∀ i, ρ i ∈ N)
    (hex : ∃ x ∈ H, Realize { z : ZFSet.{u} | z ∈ H } φ (envCons x ρ)) :
    ∃ x ∈ N, Realize { z : ZFSet.{u} | z ∈ H } φ (envCons x ρ) := by
  obtain ⟨x, hxN, hRealN⟩ := (hEl.2 (.ex φ) ρ hρ).mpr hex
  exact ⟨x, hxN, (hEl.2 φ (envCons x ρ)
    (fun i => by cases i <;> [exact hxN; exact hρ _])).mp hRealN⟩

/-- If `N ≺ H(θ)^M` (`θ` regular uncountable) and `N` is nonempty, then `∅ ∈ N`. -/
theorem elemSubmodel_empty_mem {θ N : ZFSet.{u}} (hθM : θ ∈ M)
    (hθReg : IsRegularCardinalIn M θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M θ) N) (hNe : ∃ a, a ∈ N) :
    (∅ : ZFSet.{u}) ∈ N := by
  obtain ⟨a₀, ha₀N⟩ := hNe
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  refine elemSubmodel_mem_of_unique_def hEl (φ := ZFFormula.isEmpty 0)
    (ρ := fun _ => a₀) (fun _ => ha₀N) (empty_mem_heredCardLtIn hθM hθReg.1 hWθ) fun x hxH => ?_
  exact realize_isEmpty (M := { z | z ∈ heredCardLtIn M θ }) (fun _ _ hx hy => hHTrans _ hx hy) hxH

/-- `N ≺ H(θ)^M` is closed under unordered pairs `{x, y}`. -/
theorem elemSubmodel_upair_mem {θ N x y : ZFSet.{u}} (hθM : θ ∈ M)
    (hθReg : IsRegularCardinalIn M θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M θ) N) (hx : x ∈ N) (hy : y ∈ N) :
    ({x, y} : ZFSet.{u}) ∈ N := by
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  refine elemSubmodel_mem_of_unique_def hEl (φ := ZFFormula.isUPair 1 2 0)
    (ρ := fun | 0 => x | _ => y) (fun i => by cases i <;> assumption)
    (upair_mem_heredCardLtIn hθM hθReg hWθ (hEl.1 hx) (hEl.1 hy)) fun z hzH => ?_
  exact realize_isUPair (M := { z | z ∈ heredCardLtIn M θ }) (fun _ _ hx hy => hHTrans _ hx hy) hzH

/-- `N ≺ H(θ)^M` is closed under Kuratowski ordered pairs `⟨x, y⟩`. -/
theorem elemSubmodel_pair_mem {θ N x y : ZFSet.{u}} (hθM : θ ∈ M)
    (hθReg : IsRegularCardinalIn M θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M θ) N) (hx : x ∈ N) (hy : y ∈ N) :
    ZFSet.pair x y ∈ N :=
  elemSubmodel_upair_mem hθM hθReg hWθ hEl
    (by simpa using elemSubmodel_upair_mem hθM hθReg hWθ hEl hx hx)
    (elemSubmodel_upair_mem hθM hθReg hWθ hEl hx hy)

/-- If `⟨x, y⟩ ∈ N` for `N ≺ H(θ)^M`, then `x ∈ N` and `y ∈ N`. -/
theorem elemSubmodel_pair_proj_mem {θ N x y : ZFSet.{u}} (hθM : θ ∈ M)
    (hθReg : IsRegularCardinalIn M θ) (hEl : IsElemSubmodel (heredCardLtIn M θ) N)
    (hxy : ZFSet.pair x y ∈ N) : x ∈ N ∧ y ∈ N := by
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hxyH := hEl.1 hxy
  have hxH : x ∈ heredCardLtIn M θ :=
    hHTrans _ (hHTrans _ hxyH (ZFSet.mem_pair.mpr (Or.inl rfl))) (ZFSet.mem_singleton.mpr rfl)
  have hyH : y ∈ heredCardLtIn M θ :=
    hHTrans _ (hHTrans _ hxyH (ZFSet.mem_pair.mpr (Or.inr rfl))) (ZFSet.mem_pair.mpr (Or.inr rfl))
  have h1 : x ∈ N := by
    have hP : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ b ∈ ρ 1, ∃ v ∈ b, ρ 1 = ZFSet.pair (ρ 0) v) :=
      PureDelta0.bex 1 (PureDelta0.bex 0 (PureDelta0.isPair 2 0 3))
    obtain ⟨φ, _, hφ⟩ := hP
    refine elemSubmodel_mem_of_unique_def hEl (φ := φ) (ρ := fun _ => ZFSet.pair x y)
      (fun _ => hxy) hxH fun a haH => ?_
    rw [hφ { z | z ∈ heredCardLtIn M θ } (fun _ _ hu hv => hHTrans _ hu hv) _
      (fun i => by cases i <;> [exact haH; exact hxyH])]
    simp only [envCons_zero, envCons_succ]
    constructor
    · rintro ⟨_, _, v, _, hp⟩; exact (ZFSet.pair_inj.mp hp).1.symm
    · intro ha; subst ha
      exact ⟨{a, y}, ZFSet.mem_pair.mpr (Or.inr rfl), y,
        ZFSet.mem_pair.mpr (Or.inr rfl), rfl⟩
  have h2 : y ∈ N := by
    have hP : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ b ∈ ρ 1, ∃ u ∈ b, ρ 1 = ZFSet.pair u (ρ 0)) :=
      PureDelta0.bex 1 (PureDelta0.bex 0 (PureDelta0.isPair 0 2 3))
    obtain ⟨φ, _, hφ⟩ := hP
    refine elemSubmodel_mem_of_unique_def hEl (φ := φ) (ρ := fun _ => ZFSet.pair x y)
      (fun _ => hxy) hyH fun b hbH => ?_
    rw [hφ { z | z ∈ heredCardLtIn M θ } (fun _ _ hu hv => hHTrans _ hu hv) _
      (fun i => by cases i <;> [exact hbH; exact hxyH])]
    simp only [envCons_zero, envCons_succ]
    constructor
    · rintro ⟨_, _, u, _, hp⟩; exact (ZFSet.pair_inj.mp hp).2.symm
    · rintro rfl; exact ⟨{x}, ZFSet.mem_pair.mpr (Or.inl rfl), x,
        ZFSet.mem_singleton.mpr rfl, rfl⟩
  exact ⟨h1, h2⟩

/-- `N ≺ H(θ)^M` is closed under binary unions and `insert`. -/
theorem elemSubmodel_union_mem {θ N x y : ZFSet.{u}} (hθM : θ ∈ M)
    (hθReg : IsRegularCardinalIn M θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M θ) N) (hx : x ∈ N) (hy : y ∈ N) :
    x ∪ y ∈ N := by
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  obtain ⟨φ, _, hφ⟩ := PureDelta0.isUnion 1 2 0
  refine elemSubmodel_mem_of_unique_def hEl (φ := φ)
    (ρ := fun | 0 => x | _ => y) (fun i => by cases i <;> assumption)
    (union_mem_heredCardLtIn hθM hθReg hWθ (hEl.1 hx) (hEl.1 hy)) fun z hzH => ?_
  rw [hφ { z | z ∈ heredCardLtIn M θ } (fun _ _ hu hv => hHTrans _ hu hv) _
    (fun i => by rcases i with _ | _ | _ <;> [exact hzH; exact hEl.1 hx; exact hEl.1 hy])]
  rfl

theorem elemSubmodel_insert_mem {θ N x y : ZFSet.{u}} (hθM : θ ∈ M)
    (hθReg : IsRegularCardinalIn M θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M θ) N) (hx : x ∈ N) (hy : y ∈ N) :
    insert x y ∈ N := by
  rw [ZFSet.insert_eq]
  exact elemSubmodel_union_mem hθM hθReg hWθ hEl
    (by simpa using elemSubmodel_upair_mem hθM hθReg hWθ hEl hx hx) hy

/-- If `N ≺ H(θ)^M` (`θ` regular uncountable) is nonempty, then `ω ∈ N` and `ω ⊆ N`. -/
theorem elemSubmodel_omega_mem {θ N : ZFSet.{u}} (hθM : θ ∈ M)
    (hθReg : IsRegularCardinalIn M θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M θ) N) (hNe : ∃ a, a ∈ N) :
    ZFSet.omega.{u} ∈ N := by
  obtain ⟨a₀, ha₀N⟩ := hNe
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  refine elemSubmodel_mem_of_unique_def hEl (φ := ZFFormula.isOmega 0)
    (ρ := fun _ => a₀) (fun _ => ha₀N) (omega_mem_heredCardLtIn hθM hθReg.1 hWθ) fun x hxH => ?_
  exact realize_isOmega_iff (M := { z | z ∈ heredCardLtIn M θ })
    (fun _ _ hu hv => hHTrans _ hu hv) hxH

theorem elemSubmodel_omega_subset {θ N : ZFSet.{u}} (hθM : θ ∈ M)
    (hθReg : IsRegularCardinalIn M θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M θ) N) (hNe : ∃ a, a ∈ N) :
    ZFSet.omega.{u} ⊆ N := by
  intro x hx
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hx
  clear hx
  induction n with
  | zero => exact elemSubmodel_empty_mem hθM hθReg hWθ hEl hNe
  | succ n ih => exact elemSubmodel_insert_mem hθM hθReg hWθ hEl ih ih

/-- **Countable Subset Inclusion**: if `N ≺ H(θ)^M` (`θ` regular uncountable), `A ∈ N`, and
`IsCountableIn M A`, then `A ⊆ N`! -/
theorem elemSubmodel_countable_subset {θ N A : ZFSet.{u}} (hθM : θ ∈ M)
    (hθReg : IsRegularCardinalIn M θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M θ) N) (hAN : A ∈ N) (hACnt : IsCountableIn M A) :
    A ⊆ N := by
  rcases ZFSet.eq_empty_or_nonempty A with rfl | ⟨a₀, ha₀A⟩
  · exact ZFSet.empty_subset _
  · have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
    have hAH : A ∈ heredCardLtIn M θ := hEl.1 hAN
    have hAM : A ∈ M := ((mem_heredCardLtIn hθM hθReg.1).mp hAH).1
    have hWN : ZFSet.omega.{u} ∈ N := elemSubmodel_omega_mem hθM hθReg hWθ hEl ⟨A, hAN⟩
    have hWSubN : ZFSet.omega.{u} ⊆ N := elemSubmodel_omega_subset hθM hθReg hWθ hEl ⟨A, hAN⟩
    obtain ⟨f, hfM, hfSurj⟩ :=
      hasSurjectionIn_of_hasInjectionIn hAM TransitiveModel.omega_mem ha₀A hACnt
    -- Since `f ⊆ ω × A` and `ω × A ∈ H(θ)`, `f ∈ H(θ)`!
    have hfH : f ∈ heredCardLtIn M θ :=
      subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hfM
        (prod_mem_heredCardLtIn hθM hθReg hWθ (omega_mem_heredCardLtIn hθM hθReg.1 hWθ) hAH)
        hfSurj.1.1
    -- `IsSurjection ω A f` is `PureDelta0`, so by elementarity there is a surjection `f' ∈ N`!
    have hSurjP : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => IsSurjection (ρ 1) (ρ 2) (ρ 0)) :=
      ((PureDelta0.isFunc 1 2 0).and
        (PureDelta0.ball 2 (PureDelta0.bex 2 (PureDelta0.pair_mem 0 1 2)))).of_iff fun _ => Iff.rfl
    obtain ⟨φ, _, hφ⟩ := hSurjP
    let ρ : ℕ → ZFSet.{u} := fun | 0 => ZFSet.omega.{u} | _ => A
    have hρN : ∀ i, ρ i ∈ N := fun i => by cases i <;> assumption
    have hExH : ∃ g ∈ heredCardLtIn M θ,
        Realize { z | z ∈ heredCardLtIn M θ } φ (envCons g ρ) := by
      refine ⟨f, hfH, (hφ _ (fun _ _ hu hv => hHTrans _ hu hv) _ (fun i => by
        rcases i with _ | _ | _ <;> [exact hfH; exact hEl.1 hWN; exact hAH])).mpr hfSurj⟩
    obtain ⟨g, hgN, hgReal⟩ := elemSubmodel_witness hEl hρN hExH
    have hgSurj : IsSurjection ZFSet.omega.{u} A g :=
      (hφ _ (fun _ _ hu hv => hHTrans _ hu hv) _ (fun i => by
        rcases i with _ | _ | _ <;> [exact hEl.1 hgN; exact hEl.1 hWN; exact hAH])).mp hgReal
    intro y hyA
    obtain ⟨n, hnW, hny⟩ := hgSurj.2 y hyA
    -- `y` is the unique `z ∈ H(θ)` with `pair n z ∈ g`!
    obtain ⟨ψ, _, hψ⟩ := PureDelta0.pair_mem 1 0 2
    have hnN : n ∈ N := hWSubN hnW
    refine elemSubmodel_mem_of_unique_def hEl (φ := ψ)
      (ρ := fun | 0 => n | _ => g) (fun i => by cases i <;> assumption)
      (hHTrans A hAH hyA) fun z hzH => ?_
    rw [hψ { z | z ∈ heredCardLtIn M θ } (fun _ _ hu hv => hHTrans _ hu hv) _
      (fun i => by rcases i with _ | _ | _ <;> [exact hzH; exact hEl.1 hnN; exact hEl.1 hgN])]
    simp only [envCons_zero, envCons_succ]
    exact ⟨fun hnz => (isFunction_of_isFunc hgSurj.1).2 n z y hnz hny, fun h => h ▸ hny⟩

/-- For `N ≺ H(θ)^M` (`θ` regular with `ω₁^M ∈ θ`) nonempty, `ω₁^M ∈ N`. -/
theorem elemSubmodel_aleph1In_mem {θ N : ZFSet.{u}} (hθM : θ ∈ M)
    (hθReg : IsRegularCardinalIn M θ) (h1θ : aleph1In M ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M θ) N) (hNe : ∃ a, a ∈ N) :
    aleph1In M ∈ N := by
  have hWθ : ZFSet.omega.{u} ∈ θ :=
    hθReg.1.1.isTransitive.mem_trans omega_mem_aleph1In h1θ
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hWN : ZFSet.omega.{u} ∈ N := elemSubmodel_omega_mem hθM hθReg hWθ hEl hNe
  -- In `H(θ)`, `IsCountableIn M x ↔ ∃ f ∈ H(θ), IsInjection x ω f` for every `x ∈ H(θ)`.
  have hCntAbs : ∀ x ∈ heredCardLtIn M θ,
      IsCountableIn M x ↔ ∃ f ∈ heredCardLtIn M θ, IsInjection x ZFSet.omega.{u} f := by
    intro x hxH
    constructor
    · rintro ⟨f, hfM, hfInj⟩
      exact ⟨f, subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hfM
        (prod_mem_heredCardLtIn hθM hθReg hWθ hxH (omega_mem_heredCardLtIn hθM hθReg.1 hWθ))
        hfInj.1.1, hfInj⟩
    · rintro ⟨f, hfH, hfInj⟩
      exact ⟨f, ((mem_heredCardLtIn hθM hθReg.1).mp hfH).1, hfInj⟩
  -- `ω₁^M` is the unique `x ∈ H(θ)` that is an ordinal, uncountable in `H(θ)`, with all
  -- elements countable in `H(θ)`.
  have hInjP : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => IsInjection (ρ 1) (ρ 2) (ρ 0)) :=
    ((PureDelta0.isFunc 1 2 0).and
      (PureDelta0.ball 1 (PureDelta0.ball 2 (PureDelta0.ball 4
        ((PureDelta0.pair_mem 2 0 3).imp
          ((PureDelta0.pair_mem 1 0 3).imp (PureDelta0.eq 2 1))))))).of_iff fun _ => Iff.rfl
  have hChar : PureFormula (fun T ρ =>
      ZFSet.IsOrdinal (ρ 0) ∧
      (¬ ∃ f ∈ T, IsInjection (ρ 0) (ρ 1) f) ∧
      ∀ α ∈ ρ 0, ∃ f ∈ T, IsInjection α (ρ 1) f) :=
    (PureDelta0.isOrdinal 0).toPureFormula.and
      ((hInjP.toPureFormula.ex).not.and
        (PureFormula.ball 0
          ((hInjP.reindex (fun | 0 => 0 | 1 => 1 | _ => 3)).toPureFormula.ex)))
  obtain ⟨φ, hφ⟩ := hChar
  refine elemSubmodel_mem_of_unique_def hEl (φ := φ)
    (ρ := fun _ => ZFSet.omega.{u}) (fun _ => hWN)
    (aleph1In_mem_heredCardLtIn hθM hθReg.1 h1θ) fun x hxH => ?_
  rw [hφ { z | z ∈ heredCardLtIn M θ } (fun _ _ hu hv => hHTrans _ hu hv) _
    (fun i => by cases i <;> [exact hxH; exact hEl.1 hWN])]
  simp only [envCons_zero, envCons_succ, Set.mem_ofPred_eq]
  rw [← hCntAbs x hxH]
  constructor
  · rintro ⟨hxOrd, hxUnc, hxMem⟩
    exact eq_aleph1In_of_char ((mem_heredCardLtIn hθM hθReg.1).mp hxH).1 hxOrd hxUnc
      fun α hα => (hCntAbs α (hHTrans x hxH hα)).mpr (hxMem α hα)
  · rintro rfl
    exact ⟨isOrdinal_aleph1In, not_isCountableIn_aleph1In,
      fun α hα => (hCntAbs α (hHTrans _ (aleph1In_mem_heredCardLtIn hθM hθReg.1 h1θ) hα)).mp
        (isCountableIn_of_mem_aleph1In hα)⟩

/-- For any countable `N ≺ H(θ)^M` (`θ` regular with `ω₁^M ∈ θ`), `N ∩ ω₁^M` is a countable
ordinal `δ ∈ ω₁^M`. -/
theorem elemSubmodel_inter_aleph1In_isOrdinal {θ N : ZFSet.{u}} (hθM : θ ∈ M)
    (hθReg : IsRegularCardinalIn M θ) (h1θ : aleph1In M ∈ θ)
    (hEl : IsCountableElemSubmodel M N (heredCardLtIn M θ)) :
    ZFSet.IsOrdinal (N ∩ aleph1In M) ∧ N ∩ aleph1In M ∈ aleph1In M := by
  have hWθ : ZFSet.omega.{u} ∈ θ :=
    hθReg.1.1.isTransitive.mem_trans omega_mem_aleph1In h1θ
  have hOrd : ZFSet.IsOrdinal (N ∩ aleph1In M) := by
    rw [ZFSet.isOrdinal_iff_forall_mem_isOrdinal]
    refine ⟨fun α hα β hβα => ?_, fun α hα => isOrdinal_aleph1In.mem (ZFSet.mem_inter.mp hα).2⟩
    obtain ⟨hαN, hα1⟩ := ZFSet.mem_inter.mp hα
    have hαSubN : α ⊆ N :=
      elemSubmodel_countable_subset hθM hθReg hWθ hEl.2.2 hαN (isCountableIn_of_mem_aleph1In hα1)
    exact ZFSet.mem_inter.mpr ⟨hαSubN hβα, isOrdinal_aleph1In.isTransitive _ hα1 hβα⟩
  have hInterM : N ∩ aleph1In M ∈ M := TransitiveModel.inter_mem hEl.1 aleph1In_mem
  have hCnt : IsCountableIn M (N ∩ aleph1In M) :=
    isCountableIn_of_subset hInterM hEl.1 (fun _ hx => (ZFSet.mem_inter.mp hx).1) hEl.2.1
  refine ⟨hOrd, ?_⟩
  rcases ZFSet.IsOrdinal.mem_trichotomous hOrd (isOrdinal_aleph1In (M := M)) with hlt | heq | hgt
  · exact hlt
  · exact (not_isCountableIn_aleph1In (heq ▸ hCnt)).elim
  · exact (not_isCountableIn_aleph1In
      (isCountableIn_of_subset aleph1In_mem hInterM (hOrd.isTransitive _ hgt) hCnt)).elim

/-- If `N ≺ H(θ)^M` contains `poset.P, poset.le, D, r` where `D` is dense in `poset` and
`r ∈ poset.P`, then there exists `d ∈ D ∩ N` with `poset.Le d r`. -/
theorem elemSubmodel_dense_witness {θ N : ZFSet.{u}} (hθM : θ ∈ M)
    (hθReg : IsRegularCardinalIn M θ) (hEl : IsElemSubmodel (heredCardLtIn M θ) N)
    (poset : ForcingPoset M) (_hPN : poset.P ∈ N) (hLeN : poset.le ∈ N)
    {D r : ZFSet.{u}} (hDN : D ∈ N) (hDense : poset.IsDense D)
    (hrP : r ∈ poset.P) (hrN : r ∈ N) :
    ∃ d ∈ D, d ∈ N ∧ poset.Le d r := by
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hP : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ρ 0 ∈ ρ 1 ∧ ZFSet.pair (ρ 0) (ρ 2) ∈ ρ 3) :=
    (PureDelta0.mem 0 1).and (PureDelta0.pair_mem 0 2 3)
  obtain ⟨φ, _, hφ⟩ := hP
  let ρ : ℕ → ZFSet.{u} := fun | 0 => D | 1 => r | _ => poset.le
  have hρN : ∀ i, ρ i ∈ N := fun i => by rcases i with _ | _ | _ <;> assumption
  obtain ⟨d₀, hd₀D, hd₀Le⟩ := hDense r hrP
  have hd₀H : d₀ ∈ heredCardLtIn M θ := hHTrans _ (hEl.1 hDN) hd₀D
  have hExH : ∃ d ∈ heredCardLtIn M θ,
      Realize { z | z ∈ heredCardLtIn M θ } φ (envCons d ρ) :=
    ⟨d₀, hd₀H, (hφ _ (fun _ _ hu hv => hHTrans _ hu hv) _ (fun i => by
      rcases i with _ | _ | _ | _ <;>
        [exact hd₀H; exact hEl.1 hDN; exact hEl.1 hrN; exact hEl.1 hLeN])).mpr
      ⟨hd₀D, hd₀Le⟩⟩
  obtain ⟨d, hdN, hdReal⟩ := elemSubmodel_witness hEl hρN hExH
  have hdSpec := (hφ _ (fun _ _ hu hv => hHTrans _ hu hv) _ (fun i => by
    rcases i with _ | _ | _ | _ <;>
      [exact hEl.1 hdN; exact hEl.1 hDN; exact hEl.1 hrN; exact hEl.1 hLeN])).mp hdReal
  exact ⟨d, hdSpec.1, hdN, hdSpec.2⟩

/-- If `N ≺ H(θ)^M` contains `poset.P, poset.le, D` where `D ⊆ poset.P` is dense in `poset`,
then there exists a maximal antichain `A ∈ N` of `poset` with `A ⊆ D`. -/
theorem elemSubmodel_exists_maxAntichain_in {θ N : ZFSet.{u}} (hθM : θ ∈ M)
    (hθReg : IsRegularCardinalIn M θ) (hEl : IsElemSubmodel (heredCardLtIn M θ) N)
    (poset : ForcingPoset M) (hPN : poset.P ∈ N) (hLeN : poset.le ∈ N)
    {D : ZFSet.{u}} (hDN : D ∈ N) (hDSub : D ⊆ poset.P) (hDense : poset.IsDense D) :
    ∃ A ∈ N, poset.IsMaxAntichain A ∧ A ⊆ D := by
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hDM : D ∈ M := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hDN)).1
  obtain ⟨A₀, hA₀In, hA₀SubD, hA₀MaxD⟩ := exists_max_antichain_in_subset poset hDM hDSub
  obtain ⟨hA₀M, hA₀Anti⟩ := (mem_antichainsIn poset).mp hA₀In
  have hA₀Max : poset.IsMaxAntichain A₀ := by
    refine ⟨hA₀Anti, fun p hpP => ?_⟩
    obtain ⟨d, hdD, hdp⟩ := hDense p hpP
    obtain ⟨a, haA₀, r, hrP, hrd, hra⟩ := hA₀MaxD d hdD
    exact ⟨a, haA₀, r, hrP, hrd.trans hdp, hra⟩
  have hA₀H : A₀ ∈ heredCardLtIn M θ :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hA₀M (hEl.1 hPN) hA₀Anti.1
  -- `IsMaxAntichain A ∧ A ⊆ D` is `PureDelta0` in `(A, P, le, D)`!
  have hCompat (a b pIdx leIdx : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ w ∈ ρ pIdx, ZFSet.pair w (ρ a) ∈ ρ leIdx ∧ ZFSet.pair w (ρ b) ∈ ρ leIdx) :=
    PureDelta0.bex pIdx
      ((PureDelta0.pair_mem 0 (a + 1) (leIdx + 1)).and (PureDelta0.pair_mem 0 (b + 1) (leIdx + 1)))
  have hMaxP : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=A, 1=P, 2=le, 3=D`
      ρ 0 ⊆ ρ 1 ∧
      (∀ p ∈ ρ 0, ∀ q ∈ ρ 0, p ≠ q →
        ¬ ∃ w ∈ ρ 1, ZFSet.pair w p ∈ ρ 2 ∧ ZFSet.pair w q ∈ ρ 2) ∧
      (∀ p ∈ ρ 1, ∃ a ∈ ρ 0, ∃ w ∈ ρ 1, ZFSet.pair w p ∈ ρ 2 ∧ ZFSet.pair w a ∈ ρ 2) ∧
      ρ 0 ⊆ ρ 3) :=
    (PureDelta0.subset 0 1).and
      ((PureDelta0.ball 0 (PureDelta0.ball 1
        ((PureDelta0.eq 1 0).not.imp (hCompat 1 0 3 4).not))).and
       ((PureDelta0.ball 1 (PureDelta0.bex 1 (hCompat 1 0 3 4))).and
        (PureDelta0.subset 0 3)))
  obtain ⟨φ, _, hφ⟩ := hMaxP
  let ρ : ℕ → ZFSet.{u} := fun | 0 => poset.P | 1 => poset.le | _ => D
  have hρN : ∀ i, ρ i ∈ N := fun i => by rcases i with _ | _ | _ <;> assumption
  have hExH : ∃ A ∈ heredCardLtIn M θ,
      Realize { z | z ∈ heredCardLtIn M θ } φ (envCons A ρ) :=
    ⟨A₀, hA₀H, (hφ _ (fun _ _ hu hv => hHTrans _ hu hv) _ (fun i => by
      rcases i with _ | _ | _ | _ <;>
        [exact hA₀H; exact hEl.1 hPN; exact hEl.1 hLeN; exact hEl.1 hDN])).mpr
      ⟨hA₀Max.1.1, hA₀Max.1.2, hA₀Max.2, hA₀SubD⟩⟩
  obtain ⟨A, hAN, hAReal⟩ := elemSubmodel_witness hEl hρN hExH
  have hASpec := (hφ _ (fun _ _ hu hv => hHTrans _ hu hv) _ (fun i => by
    rcases i with _ | _ | _ | _ <;>
      [exact hEl.1 hAN; exact hEl.1 hPN; exact hEl.1 hLeN; exact hEl.1 hDN])).mp hAReal
  exact ⟨A, hAN, ⟨⟨hASpec.1, hASpec.2.1⟩, hASpec.2.2.1⟩, hASpec.2.2.2⟩

end ElemSubmodelReflection

end TopologyByExample.Forcing
