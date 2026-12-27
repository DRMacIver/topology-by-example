/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Constructible.CondensationLemma

/-!
# Elementary subsets of a constructible level

An elementary subset of a class of sets has the same true formulas with parameters in the subset.
In a limit level of the constructible hierarchy the canonical well-order is definable from three
fixed parameters. Hence an intersection of elementary subsets containing them is elementary.
Unions of increasing sequences of elementary subsets are elementary, and elementary subsets are
transported by isomorphisms.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

universe u

namespace TopologyByExample.OpenProblems.Resolved.KurepaPairs

open Forcing ZFFormula Set

/-- The set `K` is an elementary subset of `N`. -/
def Elem (K N : Set ZFSet.{u}) : Prop :=
  K ⊆ N ∧ ∀ (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}), (∀ i, ρ i ∈ K) →
    (Realize K φ ρ ↔ Realize N φ ρ)

variable {K H N : Set ZFSet.{u}}

theorem envCons_mem {x : ZFSet.{u}} (hx : x ∈ K) {ρ : ℕ → ZFSet.{u}} (hρ : ∀ i, ρ i ∈ K) (i : ℕ) :
    envCons x ρ i ∈ K := by
  cases i with
  | zero => exact hx
  | succ i => exact hρ i

theorem Elem.trans (h : Elem K H) (h' : Elem H N) : Elem K N :=
  ⟨h.1.trans h'.1, fun φ ρ hρ ↦ (h.2 φ ρ hρ).trans (h'.2 φ ρ fun i ↦ h.1 (hρ i))⟩

theorem Elem.of_subset (h : Elem K N) (h' : Elem H N) (hK : K ⊆ H) : Elem K H :=
  ⟨hK, fun φ ρ hρ ↦ (h.2 φ ρ hρ).trans (h'.2 φ ρ fun i ↦ hK (hρ i)).symm⟩

/-- The Tarski–Vaught test. -/
theorem Elem.of_witness (hK : K ⊆ N) (h : ∀ (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}),
    (∀ i, ρ i ∈ K) → (∃ x ∈ N, Realize N φ (envCons x ρ)) →
      ∃ x ∈ K, Realize N φ (envCons x ρ)) : Elem K N := by
  refine ⟨hK, fun φ ↦ ?_⟩
  induction φ with
  | mem i j => exact fun _ _ ↦ Iff.rfl
  | eq i j => exact fun _ _ ↦ Iff.rfl
  | not ψ ih => exact fun ρ hρ ↦ not_congr (ih ρ hρ)
  | and ψ₁ ψ₂ ih₁ ih₂ => exact fun ρ hρ ↦ and_congr (ih₁ ρ hρ) (ih₂ ρ hρ)
  | ex ψ ih =>
    intro ρ hρ
    rw [realize_ex, realize_ex]
    constructor
    · rintro ⟨x, hx, hr⟩
      exact ⟨x, hK hx, (ih _ (envCons_mem hx hρ)).mp hr⟩
    · intro hr
      obtain ⟨x, hx, hr⟩ := h ψ ρ hρ hr
      exact ⟨x, hx, (ih _ (envCons_mem hx hρ)).mpr hr⟩

theorem Elem.witness (h : Elem K N) {φ : ZFFormula} {ρ : ℕ → ZFSet.{u}} (hρ : ∀ i, ρ i ∈ K)
    (hr : ∃ x ∈ N, Realize N φ (envCons x ρ)) : ∃ x ∈ K, Realize N φ (envCons x ρ) := by
  rw [← realize_ex, ← h.2 _ ρ hρ, realize_ex] at hr
  obtain ⟨x, hx, hr⟩ := hr
  exact ⟨x, hx, (h.2 φ _ (envCons_mem hx hρ)).mp hr⟩

/-- An increasing sequence of elementary subsets has an elementary union. -/
theorem Elem.iUnion {K : ℕ → Set ZFSet.{u}} (hm : Monotone K) (h : ∀ n, Elem (K n) N) :
    Elem (⋃ n, K n) N := by
  refine .of_witness (iUnion_subset fun n ↦ (h n).1) fun φ ρ hρ hr ↦ ?_
  choose n hn using fun i ↦ mem_iUnion.mp (hρ i)
  let m := (Finset.range φ.freeBound).sup n + n 0
  let ρ' : ℕ → ZFSet.{u} := fun i ↦ if i < φ.freeBound then ρ i else ρ 0
  have hρ' (i : ℕ) : ρ' i ∈ K m := by
    simp only [ρ']
    split_ifs with hi
    · exact hm ((Finset.le_sup (Finset.mem_range.mpr hi)).trans (Nat.le_add_right _ _)) (hn i)
    · exact hm (Nat.le_add_left _ _) (hn 0)
  have he (x : ZFSet.{u}) : Realize N φ (envCons x ρ) ↔ Realize N φ (envCons x ρ') := by
    refine realize_congr fun i hi ↦ ?_
    cases i with
    | zero => rfl
    | succ i =>
      rw [envCons_succ, envCons_succ]
      exact (ite_eq_left (by omega)).symm
  obtain ⟨x, hx, hxr⟩ := (h m).witness hρ' (hr.imp fun x hx ↦ ⟨hx.1, (he x).mp hx.2⟩)
  exact ⟨x, mem_iUnion.mpr ⟨m, hx⟩, (he x).mpr hxr⟩

/-- An isomorphism preserves truth. -/
theorem realize_image {π : ZFSet.{u} → ZFSet.{u}} (hi : InjOn π H)
    (hm : ∀ x ∈ H, ∀ y ∈ H, π x ∈ π y ↔ x ∈ y) (hK : K ⊆ H) (φ : ZFFormula) :
    ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ K) → (Realize (π '' K) φ (π ∘ ρ) ↔ Realize K φ ρ) := by
  have hcons (x : ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : envCons (π x) (π ∘ ρ) = π ∘ envCons x ρ := by
    funext i
    cases i <;> rfl
  induction φ with
  | mem i j => exact fun ρ hρ ↦ hm _ (hK (hρ i)) _ (hK (hρ j))
  | eq i j => exact fun ρ hρ ↦ hi.eq_iff (hK (hρ i)) (hK (hρ j))
  | not ψ ih => exact fun ρ hρ ↦ not_congr (ih ρ hρ)
  | and ψ₁ ψ₂ ih₁ ih₂ => exact fun ρ hρ ↦ and_congr (ih₁ ρ hρ) (ih₂ ρ hρ)
  | ex ψ ih =>
    intro ρ hρ
    rw [realize_ex, realize_ex]
    constructor
    · rintro ⟨_, ⟨x, hx, rfl⟩, hr⟩
      rw [hcons] at hr
      exact ⟨x, hx, (ih _ (envCons_mem hx hρ)).mp hr⟩
    · rintro ⟨x, hx, hr⟩
      refine ⟨π x, ⟨x, hx, rfl⟩, ?_⟩
      rw [hcons]
      exact (ih _ (envCons_mem hx hρ)).mpr hr

/-- Isomorphisms transport elementary subsets. -/
theorem elem_image_iff {π : ZFSet.{u} → ZFSet.{u}} (hi : InjOn π H)
    (hm : ∀ x ∈ H, ∀ y ∈ H, π x ∈ π y ↔ x ∈ y) (hK : K ⊆ H) :
    Elem (π '' K) (π '' H) ↔ Elem K H := by
  constructor
  · intro h
    refine ⟨hK, fun φ ρ hρ ↦ ?_⟩
    rw [← realize_image hi hm hK φ ρ hρ, ← realize_image hi hm subset_rfl φ ρ fun i ↦ hK (hρ i)]
    exact h.2 φ _ fun i ↦ mem_image_of_mem _ (hρ i)
  · intro h
    refine ⟨image_mono hK, fun φ ρ hρ ↦ ?_⟩
    choose σ hσ he using hρ
    obtain rfl : π ∘ σ = ρ := funext he
    rw [realize_image hi hm hK φ σ hσ, realize_image hi hm subset_rfl φ σ fun i ↦ hK (hσ i)]
    exact h.2 φ σ hσ

/-- An elementary subset of a transitive class is extensional. -/
theorem Elem.isExtensionalIn (h : Elem H N) (hN : IsTransitiveClass N) : IsExtensionalIn H := by
  intro x hx y hy hxy
  by_contra hne
  let φ : ZFFormula := .not (.iff (.mem 0 1) (.mem 0 2))
  obtain ⟨z, hz⟩ : ∃ z, ¬ (z ∈ x ↔ z ∈ y) := by
    by_contra! hall
    exact hne (ZFSet.ext hall)
  have hzN : z ∈ N := by
    by_cases hzx : z ∈ x
    · exact hN (h.1 hx) hzx
    · exact hN (h.1 hy) (by tauto)
  obtain ⟨w, hw, hr⟩ := h.witness (φ := φ) (ρ := envCons x fun _ ↦ y)
    (envCons_mem hx fun _ ↦ hy) ⟨z, hzN, by
      simp only [φ, realize_not, realize_iff, realize_mem]
      exact hz⟩
  simp only [φ, realize_not, realize_iff, realize_mem] at hr
  exact hr (hxy w hw)

/-! ### The definable order -/

/-- The relation given in a class by its constructible levels. -/
def OrderIn (T : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  ∃ α ∈ T, ∃ L ∈ T, IsLOrderSeq T (ρ 2) (ρ 3) (ρ 4) α L ∧
    ∃ P ∈ T, ZFSet.pair α P ∈ L ∧ ∃ X ∈ T, ∃ Y ∈ T, P = ZFSet.pair X Y ∧ ZFSet.pair (ρ 0) (ρ 1) ∈ Y

theorem pureFormula_orderIn : PureFormula OrderIn.{u} := by
  have h0 := (PureDelta0.pair_mem.{u} 5 6 0).toPureFormula
  have h1 := (PureDelta0.isPair.{u} 1 0 2).toPureFormula.and h0
  have h2 := (PureDelta0.pair_mem.{u} 2 0 1).toPureFormula.and (PureFormula.ex (PureFormula.ex h1))
  have h3 := (pureFormula_isLOrderSeq.{u} 4 5 6 1 0).and (PureFormula.ex h2)
  exact (PureFormula.ex (PureFormula.ex h3)).of_iff fun _ _ _ _ ↦ Iff.rfl

theorem orderIn_iff {lam : Ordinal.{u}} (hLim : Order.IsSuccLimit lam)
    (hW : Ordinal.omega0.{u} < lam) {ρ : ℕ → ZFSet.{u}} (h2 : ρ 2 = ZFSet.omega)
    (h3 : ρ 3 = codedFormulas) (h4 : ρ 4 = formOrder) :
    OrderIn {x | x ∈ lStage lam} ρ ↔ ZFSet.pair (ρ 0) (ρ 1) ∈ lOrder lam := by
  have h0 : lam ≠ 0 := (Ordinal.omega0_pos.trans hW).ne'
  have hns (β : Ordinal.{u}) : lam ≠ Order.succ β := fun h ↦
    hLim.isSuccPrelimit β (h ▸ Order.covBy_succ β)
  have hT : IsTransitiveClass {x | x ∈ lStage lam} := fun _ _ ha hb ↦
    isTransitive_lStage lam _ ha hb
  obtain ⟨-, -, -, -, hc, -⟩ := condensation_class hT (satisfiesAxLProp_lStage_limit hW hns)
  rw [OrderIn, h2, h3, h4]
  constructor
  · rintro ⟨α, hα, L, -, hL, P, -, hP, X, -, Y, -, rfl, hxy⟩
    have hr : α.rank < lam := rank_lStage lam ▸ ZFSet.rank_lt_of_mem hα
    have he := hL.1.toZFSet_rank_eq
    rw [← he] at hL hP
    rw [isLOrderSeq_eq hL, pair_mem_lOrderSeq le_rfl] at hP
    obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp hP
    exact (lOrder_end_extension hr).1 _ hxy
  · intro h
    obtain ⟨β, hβ, h⟩ := (mem_lOrder_limit h0 hns).mp h
    have hβT := toZFSet_mem_lStage_of_lt hβ
    obtain ⟨h5, h6, h7⟩ := hc β hβT
    have hp : ZFSet.pair β.toZFSet (ZFSet.pair (lStage β) (lOrder β)) ∈ lOrderSeq β :=
      (pair_mem_lOrderSeq le_rfl).mpr rfl
    have hpp : ZFSet.pair (lStage β) (lOrder β) ∈ lStage lam :=
      hT (hT (hT h5 hp) (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
        (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
    refine ⟨β.toZFSet, hβT, _, h5, isLOrderSeq_lOrderSeq fun δ hδ ↦ ?_, _, hpp, hp, _, h6, _, h7,
      rfl, h⟩
    have hγ : max δ Ordinal.omega0 < lam := max_lt (hδ.trans hβ) hW
    have hA : lStage δ ∈ lStage (Order.succ (max δ Ordinal.omega0)) :=
      lStage_mono (Order.succ_le_succ (le_max_left _ _)) (lStage_mem_lStage_succ δ)
    exact ⟨lStage_mono (ordAddNat_lt_limit hγ hns 4).le (finSeqs_mem_lStage (le_max_right _ _) hA),
      lStage_mono (ordAddNat_lt_limit hγ hns 7).le (satRel_mem_lStage (le_max_right _ _) hA)⟩

/-- An intersection of elementary subsets of a limit level which contain the parameters of the
order is elementary. -/
theorem elem_sInter {lam : Ordinal.{u}} (hLim : Order.IsSuccLimit lam)
    (hW : Ordinal.omega0.{u} < lam) {𝒦 : Set (Set ZFSet.{u})} (hne : 𝒦.Nonempty)
    (h𝒦 : ∀ K ∈ 𝒦, Elem K {x | x ∈ lStage lam} ∧ ZFSet.omega ∈ K ∧ codedFormulas ∈ K ∧
      formOrder ∈ K) : Elem (⋂₀ 𝒦) {x | x ∈ lStage lam} := by
  let N : Set ZFSet.{u} := {x | x ∈ lStage lam}
  obtain ⟨K₀, hK₀⟩ := hne
  have hsub : ⋂₀ 𝒦 ⊆ N := (sInter_subset_of_mem hK₀).trans (h𝒦 K₀ hK₀).1.1
  have hT : IsTransitiveClass N := fun _ _ ha hb ↦ isTransitive_lStage lam _ ha hb
  have hWO := isStrictWellOrder_lOrder lam
  refine .of_witness hsub fun φ ρ hρ hr ↦ ?_
  obtain ⟨ψ, hψ⟩ := pureFormula_orderIn.{u}.exists_formula
  -- the least witness is definable
  let ρ' : ℕ → ZFSet.{u} := envCons ZFSet.omega (envCons codedFormulas (envCons formOrder ρ))
  let f (i : ℕ) : ℕ := if i = 0 then 0 else i + 3
  let g (i : ℕ) : ℕ := if i = 0 then 0 else i + 4
  let χ : ZFFormula := .and (φ.reindex f) (.all (.imp (φ.reindex g) (.not ψ)))
  have hρ' {K : Set ZFSet.{u}} (hK : K ∈ 𝒦) (i : ℕ) : ρ' i ∈ K := by
    obtain ⟨-, h1, h2, h3⟩ := h𝒦 K hK
    exact envCons_mem h1 (envCons_mem h2 (envCons_mem h3 fun i ↦ hρ i K hK)) i
  have hf (x : ZFSet.{u}) : envCons x ρ' ∘ f = envCons x ρ := by
    funext i
    cases i <;> rfl
  have hg (x y : ZFSet.{u}) : envCons y (envCons x ρ') ∘ g = envCons y ρ := by
    funext i
    cases i <;> rfl
  have hχ {x : ZFSet.{u}} (hx : x ∈ N) : Realize N χ (envCons x ρ') ↔
      Realize N φ (envCons x ρ) ∧ ∀ y ∈ N, Realize N φ (envCons y ρ) →
        ZFSet.pair y x ∉ lOrder lam := by
    simp only [χ, realize_and, realize_all, realize_imp, realize_not, realize_reindex, hf, hg]
    refine and_congr_right fun _ ↦ forall₂_congr fun y hy ↦ imp_congr_right fun _ ↦ not_congr ?_
    rw [hψ N hT _ (envCons_mem hy (envCons_mem hx fun i ↦ (h𝒦 K₀ hK₀).1.1 (hρ' hK₀ i)))]
    exact orderIn_iff hLim hW rfl rfl rfl
  obtain ⟨x, hx⟩ : ∃ x ∈ N, Realize N χ (envCons x ρ') := by
    obtain ⟨x, hx, hxr⟩ := hr
    obtain ⟨⟨y, hy⟩, hyr, hmin⟩ := hWO.2.2.2.2.has_min
      {y | Realize N φ (envCons y.val ρ)} ⟨⟨x, hx⟩, hxr⟩
    exact ⟨y, hy, (hχ hy).mpr ⟨hyr, fun z hz hzr ↦ hmin ⟨z, hz⟩ hzr⟩⟩
  refine ⟨x, fun K hK ↦ ?_, ((hχ hx.1).mp hx.2).1⟩
  obtain ⟨y, hy, hyr⟩ := (h𝒦 K hK).1.witness (hρ' hK) ⟨x, hx⟩
  have hyN := (h𝒦 K hK).1.1 hy
  have h1 := (hχ hx.1).mp hx.2
  have h2 := (hχ hyN).mp hyr
  rcases hWO.2.2.2.1 x hx.1 y hyN with h | rfl | h
  · exact (h2.2 x hx.1 h1.1 h).elim
  · exact hy
  · exact (h1.2 y hyN h2.1 h).elim

end TopologyByExample.OpenProblems.Resolved.KurepaPairs
