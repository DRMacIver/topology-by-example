/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffBatch12GruenhageKoszmider
import Mathlib.Tactic.Lemma

/-!
# Fleissner–Watson paracompactness and Corson/Eberlein compacta from `♢` for stationary systems

This file formalizes Fleissner's diamond for stationary systems (`DiamondForStationarySystems`),
proves the Fleissner–Watson collectionwise normality and paracompactness theorem for normal,
locally compact, Hausdorff, countably tight, metalindelöf spaces of arbitrary cardinality, and
deduces that under `DiamondForStationarySystems` every completely normal Corson (and hence
Eberlein) compactum is hereditarily paracompact:

1. **Combinatorial principle (`TopologyByExample.OrdinalCombinatorics`)**:
   * `IsStationarySystem`: an initial-segment-coherent family `S : (κ.ord.ToType → κ.ord.ToType) →
     Set κ.ord.ToType` of stationary sets.
   * `DiamondForStationarySystemsAt κ`: every stationary system on `κ.ord.ToType` admits a
     guessing sequence catching every function on a stationary subset of `S f`.
   * `DiamondForStationarySystemsUniv.{u}` and `DiamondForStationarySystems` (`Type 0`).

2. **Regular-cardinal character reduction and `♢_stat(κ)` step**:
   * `normal_locallyCompact_t2_countablyTight_cwnCompact_regular_step`: in a normal, locally
     compact, Hausdorff, countably tight space, `DiamondForStationarySystemsAt κ` upgrades
     `< κ`-collectionwise normality for discrete families of compact sets to `κ`-collectionwise
     normality for discrete families of compact sets.

3. **Mutual cardinal induction (regular + singular)**:
   * Combines the regular-cardinal `♢_stat(κ)` step, generalized Fodor pressing-down for regular
     filtrations, and Shelah-style singular compactness for both discrete compact families and
     closed subspaces to prove
     `diamondStat_normal_locallyCompact_t2_countablyTight_metalindelof_paracompact`.

4. **Corson and Eberlein compacta**:
   * `diamondStat_corsonCompact_completelyNormal_hereditarilyParacompact`
   * `diamondStat_eberleinCompact_completelyNormal_hereditarilyParacompact`

## References

* Z. Balogh, *On collectionwise normality of locally compact, normal spaces*, Trans. Amer. Math.
  Soc. 323 (1991), 389–411.
* W. G. Fleissner, *Normal Moore spaces in the constructible universe*, Proc. Amer. Math. Soc. 46
  (1974), 294–298.
* W. S. Watson, *Locally compact normal spaces in the constructible universe*, Canad. J. Math. 34
  (1982), no. 5, 1091–1096.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal Ordinal TopologicalSpace Function Order
open scoped TopologyByExample

universe u v

/-! ## Part 1: Diamond for stationary systems -/

namespace TopologyByExample.OrdinalCombinatorics

/-- A **stationary system** on a cardinal `κ`: an assignment
`S : (κ.ord.ToType → κ.ord.ToType) → Set κ.ord.ToType` whose values are stationary in
`κ.ord.ToType` and whose membership at stage `α` depends only on the initial segment `f ↾ Iio α`. -/
structure IsStationarySystem {κ : Cardinal.{u}}
    (S : (κ.ord.ToType → κ.ord.ToType) → Set κ.ord.ToType) : Prop where
  /-- Every value `S f` is stationary in `κ.ord.ToType`. -/
  stationary : ∀ f : κ.ord.ToType → κ.ord.ToType, IsStationary (S f)
  /-- Initial-segment coherence: `α ∈ S f` depends only on `f` strictly below `α`. -/
  coherent : ∀ (f g : κ.ord.ToType → κ.ord.ToType) (α : κ.ord.ToType),
    (∀ β < α, f β = g β) → (α ∈ S f ↔ α ∈ S g)

/-- Fleissner's diamond for stationary systems at a cardinal `κ`: every stationary system `S` on
`κ.ord.ToType` admits a guessing sequence `g` catching every function `f` on a stationary subset of
`S f`. -/
def DiamondForStationarySystemsAt (κ : Cardinal.{u}) : Prop :=
  ∀ S : (κ.ord.ToType → κ.ord.ToType) → Set κ.ord.ToType,
    IsStationarySystem S →
    ∃ g : (α : κ.ord.ToType) → (Iio α → κ.ord.ToType),
      ∀ f : κ.ord.ToType → κ.ord.ToType,
        IsStationary {α : κ.ord.ToType | α ∈ S f ∧ ∀ β : Iio α, f β.val = g α β}

/-- Fleissner's diamond for stationary systems at all regular uncountable cardinals in universe
`u`. -/
def DiamondForStationarySystemsUniv : Prop :=
  ∀ κ : Cardinal.{u}, (ℵ₀ : Cardinal.{u}) < κ → κ.IsRegular → DiamondForStationarySystemsAt κ

/-- Fleissner's diamond for stationary systems at all regular uncountable cardinals in `Type 0`. -/
abbrev DiamondForStationarySystems : Prop := DiamondForStationarySystemsUniv.{0}

end TopologyByExample.OrdinalCombinatorics

/-! ## Part 2: Fleissner–Watson regular-cardinal step -/

namespace TopologyByExample.CompactHausdorff

open OrdinalCombinatorics

section OrdinalHelpers

private lemma isRegularCardinalOrder_ord_toType_wf {κ : Cardinal.{u}} (hreg : κ.IsRegular) :
    IsRegularCardinalOrder κ.ord.ToType :=
  ⟨by rw [Ordinal.type_toType, Ordinal.cof_toType, hreg.cof_ord]⟩

private lemma cof_ord_toType_eq_wf {κ : Cardinal.{u}} (hreg : κ.IsRegular) :
    Order.cof κ.ord.ToType = κ := by
  rw [Ordinal.cof_toType, hreg.cof_ord]

/-- For infinite `κ`, the well-order `κ.ord.ToType` has no maximum. -/
lemma noMaxOrder_ord_toType_wf {κ : Cardinal.{u}} (hκinf : ℵ₀ ≤ κ) :
    NoMaxOrder κ.ord.ToType := by
  have hlim : Order.IsSuccLimit κ.ord := Cardinal.isSuccLimit_ord hκinf
  refine ⟨fun a ↦ ?_⟩
  let o : Ordinal.{u} := (Ordinal.ToType.mk.symm a : Ordinal.{u})
  have ho : o < κ.ord := (Ordinal.ToType.mk.symm a).property
  refine ⟨Ordinal.ToType.mk ⟨Order.succ o, hlim.succ_lt ho⟩, ?_⟩
  rw [← Ordinal.ToType.mk.symm.strictMono.lt_iff_lt, OrderIso.symm_apply_apply]
  exact Subtype.mk_lt_mk.2 (Order.lt_succ o)

private lemma isClub_limitStages_ord_wf {κ : Cardinal.{u}} (hκinf : ℵ₀ < κ) (hreg : κ.IsRegular) :
    IsClub {l : κ.ord.ToType | IsSuccLimit l} := by
  have hlim : Order.IsSuccLimit κ.ord := Cardinal.isSuccLimit_ord hκinf.le
  have : NoMaxOrder κ.ord.ToType := noMaxOrder_ord_toType_wf hκinf.le
  let := SuccOrder.ofLinearWellFoundedLT κ.ord.ToType
  refine ⟨?_, ?_⟩
  · intro t ht htne _ a ha
    change IsSuccLimit a
    rw [Order.isSuccLimit_iff]
    refine ⟨?_, fun b hba ↦ ?_⟩
    · intro hmin
      obtain ⟨c, hc⟩ := htne
      have hca : c ≤ a := ha.1 hc
      have hac : a ≤ c := hmin hca
      exact (ht hc).not_isMin ((le_antisymm hca hac) ▸ hmin)
    · obtain ⟨c, hc, hbc, hca⟩ := ha.exists_between hba.lt
      rcases hca.eq_or_lt with rfl | hlt
      · exact (ht hc).isSuccPrelimit b hba
      · exact hba.2 hbc hlt
  · intro a
    let step : κ.ord.ToType → κ.ord.ToType := fun x ↦ Order.succ x
    have hstep_lt : ∀ x : κ.ord.ToType, x < step x := fun x ↦ Order.lt_succ x
    have hmono : StrictMono fun n : ℕ ↦ step^[n] a :=
      strictMono_nat_of_lt_succ fun n ↦ by
        rw [Function.iterate_succ_apply']
        exact hstep_lt _
    have hbdd : BddAbove (range fun n : ℕ ↦ step^[n] a) := by
      by_contra hnb
      rw [← not_isCofinal_iff_bddAbove, not_not] at hnb
      have hle : Order.cof κ.ord.ToType ≤ #(range fun n : ℕ ↦ step^[n] a) := Order.cof_le hnb
      rw [cof_ord_toType_eq_wf hreg] at hle
      have hcnt : #(range fun n : ℕ ↦ step^[n] a) ≤ (ℵ₀ : Cardinal.{u}) :=
        Cardinal.le_aleph0_iff_set_countable.2 (countable_range _)
      exact hκinf.not_ge (hle.trans hcnt)
    let Ubs : Set κ.ord.ToType := upperBounds (range fun n : ℕ ↦ step^[n] a)
    let l : κ.ord.ToType := wellFounded_lt.min Ubs hbdd
    have hl_ub : l ∈ Ubs := wellFounded_lt.min_mem Ubs hbdd
    have hlub : IsLUB (range fun n : ℕ ↦ step^[n] a) l :=
      ⟨hl_ub, fun x hx ↦ le_of_not_gt (wellFounded_lt.not_lt_min Ubs hx)⟩
    refine ⟨l, (Order.isSuccLimit_iff l).2 ⟨?_, fun b hbl ↦ ?_⟩, hlub.1 ⟨0, rfl⟩⟩
    · intro hmin
      have h0 : a ≤ l := hlub.1 ⟨0, rfl⟩
      have h1 : step a ≤ l := hlub.1 ⟨1, rfl⟩
      exact (hstep_lt a).not_ge (h1.trans (hmin h0))
    · obtain ⟨_, ⟨n, rfl⟩, hbn, _⟩ := hlub.exists_between hbl.lt
      exact hbl.2 (hbn.trans (hmono (Nat.lt_succ_self n)))
        (lt_of_lt_of_le (hmono (Nat.lt_succ_self (n + 1))) (hlub.1 ⟨n + 2, rfl⟩))

/-- Initial segments `Iio α` of `κ.ord.ToType` have fewer than `κ` elements. -/
lemma mk_Iio_ord_lt_wf {κ : Cardinal.{u}} (α : κ.ord.ToType) :
    #(Iio α : Set κ.ord.ToType) < κ := by
  have h1 : #(Iio α : Set κ.ord.ToType) = (Ordinal.ToType.mk.symm α : Ordinal.{u}).card := by
    let e : (Iio α : Set κ.ord.ToType) ≃ (Ordinal.ToType.mk.symm α : Ordinal.{u}).ToType :=
      { toFun := fun ⟨β, hβ⟩ ↦ Ordinal.ToType.mk ⟨(Ordinal.ToType.mk.symm β).val,
          Ordinal.ToType.mk.symm.strictMono hβ⟩
        invFun := fun γ ↦ ⟨Ordinal.ToType.mk ⟨(Ordinal.ToType.mk.symm γ).val,
          show (Ordinal.ToType.mk.symm γ).val < κ.ord from
            lt_trans (Ordinal.ToType.mk.symm γ).property (Ordinal.ToType.mk.symm α).property⟩, by
          change Ordinal.ToType.mk _ < α
          rw [← Ordinal.ToType.mk.symm.strictMono.lt_iff_lt, OrderIso.symm_apply_apply]
          exact Subtype.mk_lt_mk.2 (Ordinal.ToType.mk.symm γ).property⟩
        left_inv := fun ⟨β, _⟩ ↦ by ext; simp only [OrderIso.symm_apply_apply, Subtype.coe_eta,
            OrderIso.apply_symm_apply]
        right_inv := fun γ ↦ by ext; simp }
    rw [Cardinal.mk_congr e, Cardinal.mk_toType]
  rw [h1]
  exact Cardinal.lt_ord.1 (Ordinal.ToType.mk.symm α).property

/-- For infinite `κ`, initial segments `Iic α` of `κ.ord.ToType` have fewer than `κ` elements. -/
lemma mk_Iic_ord_lt_wf {κ : Cardinal.{u}} (hκinf : ℵ₀ ≤ κ) (α : κ.ord.ToType) :
    #(Iic α : Set κ.ord.ToType) < κ := by
  have hEq : (Iic α : Set κ.ord.ToType) = insert α (Iio α) := by ext β; simp only [mem_Iic,
      le_iff_eq_or_lt, insert_Iio]
  rw [hEq]
  calc #(insert α (Iio α) : Set κ.ord.ToType)
      ≤ #(Iio α : Set κ.ord.ToType) + 1 := Cardinal.mk_insert_le
    _ < κ := Cardinal.add_lt_of_lt hκinf (mk_Iio_ord_lt_wf α) (one_lt_aleph0.trans_le hκinf)

private lemma locallyFinite_finite_inter_compact_wf {X : Type u} [TopologicalSpace X] {ι : Type v}
    {F : ι → Set X} (hFlf : LocallyFinite F) {K : Set X} (hKc : IsCompact K) :
    {i : ι | (K ∩ F i).Nonempty}.Finite := by
  classical
  have hnb : ∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ {i : ι | (F i ∩ W).Nonempty}.Finite := by
    intro x
    obtain ⟨U, hU, hfin⟩ := hFlf x
    obtain ⟨W, hWU, hWo, hxW⟩ := mem_nhds_iff.1 hU
    exact ⟨W, hWo, hxW, hfin.subset fun i ⟨y, hyF, hyW⟩ ↦ ⟨y, hyF, hWU hyW⟩⟩
  choose W hWo hxW hWfin using hnb
  obtain ⟨t, ht⟩ := hKc.elim_finite_subcover W hWo fun x _ ↦ mem_iUnion.2 ⟨x, hxW x⟩
  refine (t.finite_toSet.biUnion fun x _ ↦ hWfin x).subset ?_
  rintro i ⟨y, hyK, hyF⟩
  obtain ⟨x, hxt, hyW⟩ := mem_iUnion₂.1 (ht hyK)
  exact mem_iUnion₂.2 ⟨x, hxt, y, hyF, hyW⟩

/-- In a normal space, any countable discrete family of closed sets admits pairwise disjoint open
neighborhoods (ZFC). -/
theorem normal_cwnClosed_countable {X : Type v} [TopologicalSpace X] [NormalSpace X]
    {α : Type u} (hα : #α ≤ (ℵ₀ : Cardinal.{u})) {K : α → Set X}
    (hKc : ∀ a, IsClosed (K a))
    (hKdisc : ∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧
      {a : α | (K a ∩ W).Nonempty}.Subsingleton) :
    ∃ O : α → Set X, (∀ a, IsOpen (O a)) ∧ (∀ a, K a ⊆ O a) ∧
      Pairwise fun a b ↦ Disjoint (O a) (O b) := by
  classical
  by_cases hne : Nonempty α
  · have : Countable α := Cardinal.mk_le_aleph0_iff.1 hα
    obtain ⟨e, he⟩ := exists_surjective_nat α
    have hPcov : (⋃ n : ℕ, ({e n} : Set α)) = Set.univ :=
      eq_univ_of_forall fun a ↦ by
        obtain ⟨n, rfl⟩ := he a
        exact mem_iUnion.2 ⟨n, rfl⟩
    obtain ⟨V, hVo, hKV, hVdisc⟩ := normal_discrete_expansion_of_countable_union hKc hKdisc
      hPcov fun n ↦ ⟨fun _ ↦ Set.univ, fun _ ↦ isOpen_univ, fun _ ↦ subset_univ _,
        fun a b hne' ↦ (hne' (Subtype.ext (a.property.trans b.property.symm))).elim⟩
    refine ⟨V, hVo, hKV, fun a b hab ↦ ?_⟩
    dsimp only
    rw [disjoint_left]
    intro x hxa hxb
    obtain ⟨W, _, hxW, hsub⟩ := hVdisc x
    exact hab (hsub ⟨x, hxa, hxW⟩ ⟨x, hxb, hxW⟩)
  · exact ⟨fun _ ↦ ∅, fun _ ↦ isOpen_empty, fun a ↦ (hne ⟨a⟩).elim, fun a ↦ (hne ⟨a⟩).elim⟩

/-- Helper: in a locally compact Hausdorff space, every compact set has an open neighborhood with
compact closure. -/
private lemma exists_open_compactClosure_superset {X : Type u} [TopologicalSpace X]
    [LocallyCompactSpace X] [T2Space X] {K : Set X} (hKc : IsCompact K) :
    ∃ V : Set X, IsOpen V ∧ K ⊆ V ∧ IsCompact (closure V) := by
  classical
  have hnb : ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ IsCompact (closure U) := fun x ↦ by
    obtain ⟨M, hMc, hMnhd⟩ := exists_compact_mem_nhds x
    obtain ⟨U, hUM, hUo, hxU⟩ := mem_nhds_iff.1 hMnhd
    exact ⟨U, hUo, hxU, hMc.of_isClosed_subset isClosed_closure (closure_minimal hUM hMc.isClosed)⟩
  choose U hUo hxU hUc using hnb
  obtain ⟨t, ht⟩ := hKc.elim_finite_subcover U hUo fun x _ ↦ mem_iUnion.2 ⟨x, hxU x⟩
  refine ⟨⋃ x ∈ t, U x, isOpen_biUnion fun x _ ↦ hUo x, ht, ?_⟩
  have hcl : closure (⋃ x ∈ t, U x) ⊆ ⋃ x ∈ t, closure (U x) := by
    have h1 : (⋃ x ∈ t, U x) ⊆ ⋃ x ∈ t, closure (U x) :=
      iUnion₂_mono fun x _ ↦ subset_closure
    exact closure_minimal h1 (t.finite_toSet.isClosed_biUnion fun x _ ↦ isClosed_closure)
  exact (t.finite_toSet.isCompact_biUnion fun x _ ↦ hUc x).of_isClosed_subset isClosed_closure hcl

end OrdinalHelpers

/-- Helper (character reduction): in a normal, locally compact, Hausdorff, countably tight space
with `< κ`-CWN for compact sets (for regular uncountable `κ`), every `κ.ord.ToType`-indexed
discrete family `K'` of compact sets enlarges to a discrete family `C` of compact sets, each with a
`κ`-indexed outer neighborhood base `N`. -/
private lemma cwnCompact_regular_character_reduction
    {κ : Cardinal.{u}} (hκinf : (ℵ₀ : Cardinal.{u}) < κ) (hreg : κ.IsRegular)
    {X : Type u} [TopologicalSpace X] [NormalSpace X] [LocallyCompactSpace X] [T2Space X]
    [hct : CountablyTightSpace X]
    (h_lt : ∀ (μ : Type u), #μ < κ →
      ∀ (K : μ → Set X), (∀ a, IsCompact (K a)) →
        (∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ {a : μ | (K a ∩ W).Nonempty}.Subsingleton) →
        ∃ O : μ → Set X, (∀ a, IsOpen (O a)) ∧ (∀ a, K a ⊆ O a) ∧
          Pairwise fun a b ↦ Disjoint (O a) (O b))
    {K' : κ.ord.ToType → Set X} (hK'c : ∀ β, IsCompact (K' β))
    (hK'disc : ∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧
      {β : κ.ord.ToType | (K' β ∩ W).Nonempty}.Subsingleton) :
    ∃ (C : κ.ord.ToType → Set X) (N : κ.ord.ToType → κ.ord.ToType → Set X),
      (∀ β, K' β ⊆ C β) ∧
      (∀ β, IsCompact (C β)) ∧
      (Pairwise fun β₁ β₂ ↦ Disjoint (C β₁) (C β₂)) ∧
      (∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧
        {β : κ.ord.ToType | (C β ∩ W).Nonempty}.Subsingleton) ∧
      (∀ β ξ, IsOpen (N β ξ)) ∧
      (∀ β ξ, C β ⊆ N β ξ) ∧
      (∀ (β : κ.ord.ToType) (O : Set X), IsOpen O → C β ⊆ O → ∃ ξ, N β ξ ⊆ O) := by
  classical
  let I := κ.ord.ToType
  have hIcard : #I = κ := by rw [Cardinal.mk_toType, Cardinal.card_ord]
  have hI_cof : Order.cof I = κ := cof_ord_toType_eq_wf hreg
  have : NoMaxOrder I := noMaxOrder_ord_toType_wf hκinf.le
  let := SuccOrder.ofLinearWellFoundedLT I
  choose V hVo hKV hVcomp using fun β : I ↦ exists_open_compactClosure_superset (hK'c β)
  have hUex : ∀ γ : I, ∃ U : Iio γ → Set X,
      (∀ β, IsOpen (U β)) ∧ (∀ β, K' β.val ⊆ U β) ∧ (∀ β, closure (U β) ⊆ V β.val) ∧
      (Pairwise fun β₁ β₂ ↦ Disjoint (U β₁) (U β₂)) ∧
      (∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ {β : Iio γ | (U β ∩ W).Nonempty}.Subsingleton) := by
    intro γ
    have hdiscγ : ∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧
        {β : Iio γ | (K' β.val ∩ W).Nonempty}.Subsingleton := fun x ↦ by
      obtain ⟨W, hWo, hxW, hsub⟩ := hK'disc x
      exact ⟨W, hWo, hxW, fun b₁ hb₁ b₂ hb₂ ↦ Subtype.ext (hsub hb₁ hb₂)⟩
    obtain ⟨O', hO'o, hKO', hO'disj⟩ := h_lt (Iio γ) (mk_Iio_ord_lt_wf γ)
      (fun β ↦ K' β.val) (fun β ↦ hK'c β.val) hdiscγ
    obtain ⟨U, hUo, hKU, hUcl, hUdisc⟩ := normal_discrete_expansion_of_pairwiseDisjoint
      (fun β ↦ (hK'c β.val).isClosed) hdiscγ
      (fun β ↦ (hO'o β).inter (hVo β.val))
      (fun β x hx ↦ ⟨hKO' β hx, hKV β.val hx⟩)
      (fun b₁ b₂ hne ↦ (hO'disj hne).mono inter_subset_left inter_subset_left)
    exact ⟨U, hUo, hKU, fun β ↦ (hUcl β).trans inter_subset_right,
      fun b₁ b₂ hne ↦ (hO'disj hne).mono (subset_closure.trans ((hUcl b₁).trans inter_subset_left))
        (subset_closure.trans ((hUcl b₂).trans inter_subset_left)),
      hUdisc⟩
  choose U hUo hKU hUcl hUdisj hUdisc using hUex
  have hfex : ∀ (γ : I) (β : Iio γ), ∃ f : C(X, ℝ),
      EqOn f 0 (K' β.val) ∧ EqOn f 1 (U γ β)ᶜ ∧ ∀ x : X, f x ∈ Icc (0 : ℝ) 1 := fun γ β ↦
    exists_continuous_zero_one_of_isClosed (hK'c β.val).isClosed (hUo γ β).isClosed_compl
      (disjoint_compl_right_iff_subset.2 (hKU γ β))
  choose f hf0 hf1 hf01 using hfex
  let C (β : I) : Set X := closure (V β) ∩ ⋂ (γ : I) (h : β < γ), {x : X | f γ ⟨β, h⟩ x = 0}
  have hKC (β : I) : K' β ⊆ C β := fun x hx ↦
    ⟨subset_closure (hKV β hx), mem_iInter₂.2 fun γ h ↦ hf0 γ ⟨β, h⟩ hx⟩
  have hCc (β : I) : IsCompact (C β) := by
    have hcl : IsClosed (⋂ (γ : I) (h : β < γ), {x : X | f γ ⟨β, h⟩ x = 0}) :=
      isClosed_iInter fun γ ↦ isClosed_iInter fun h ↦
        isClosed_eq (f γ ⟨β, h⟩).continuous continuous_const
    exact (hVcomp β).of_isClosed_subset (isClosed_closure.inter hcl) inter_subset_left
  have hCsubU {β γ : I} (h : β < γ) : C β ⊆ U γ ⟨β, h⟩ := fun x hx ↦ by
    by_contra hnot
    have h0 : f γ ⟨β, h⟩ x = 0 := mem_iInter₂.1 hx.2 γ h
    have h1 : f γ ⟨β, h⟩ x = 1 := hf1 γ ⟨β, h⟩ hnot
    linarith
  have hCsubV (β : I) : C β ⊆ V β :=
    (hCsubU (Order.lt_succ β)).trans
      (subset_closure.trans (hUcl (Order.succ β) ⟨β, Order.lt_succ β⟩))
  have hCdisj : Pairwise fun β₁ β₂ : I ↦ Disjoint (C β₁) (C β₂) := fun β₁ β₂ hne ↦ by
    let γ : I := Order.succ (max β₁ β₂)
    have h1 : β₁ < γ := lt_of_le_of_lt (le_max_left _ _) (Order.lt_succ _)
    have h2 : β₂ < γ := lt_of_le_of_lt (le_max_right _ _) (Order.lt_succ _)
    exact (hUdisj γ (fun h ↦ hne (congrArg Subtype.val h))).mono (hCsubU h1) (hCsubU h2)
  have hCdisc : ∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧
      {β : I | (C β ∩ W).Nonempty}.Subsingleton := by
    intro x
    by_contra hnot
    push Not at hnot
    let S_x : Set X := ⋃ (β : I) (_ : x ∉ C β), C β
    have hxcl : x ∈ closure S_x := by
      rw [mem_closure_iff]
      intro W hWo hxW
      obtain ⟨β₁, hβ₁, β₂, hβ₂, hne⟩ := hnot W hWo hxW
      change (C β₁ ∩ W).Nonempty at hβ₁
      change (C β₂ ∩ W).Nonempty at hβ₂
      by_cases hx1 : x ∈ C β₁
      · have hx2 : x ∉ C β₂ := fun hx2 ↦ disjoint_left.1 (hCdisj hne) hx1 hx2
        obtain ⟨y, hyC, hyW⟩ := hβ₂
        exact ⟨y, hyW, mem_iUnion₂.2 ⟨β₂, hx2, hyC⟩⟩
      · obtain ⟨y, hyC, hyW⟩ := hβ₁
        exact ⟨y, hyW, mem_iUnion₂.2 ⟨β₁, hx1, hyC⟩⟩
    obtain ⟨A, hAS, hAcnt, hxA⟩ := hct.out S_x x hxcl
    have hpick : ∀ a : A, ∃ β : I, x ∉ C β ∧ a.val ∈ C β := fun a ↦ by
      obtain ⟨β, h1, h2⟩ := mem_iUnion₂.1 (hAS a.property)
      exact ⟨β, h1, h2⟩
    choose βof hβnot hβmem using hpick
    have hbdd : BddAbove (range βof) := by
      by_contra hnb
      rw [← not_isCofinal_iff_bddAbove, not_not] at hnb
      have hle : Order.cof I ≤ #(range βof) := Order.cof_le hnb
      rw [hI_cof] at hle
      have : Countable A := hAcnt.to_subtype
      have hcnt : #(range βof) ≤ (ℵ₀ : Cardinal.{u}) :=
        Cardinal.le_aleph0_iff_set_countable.2 (countable_range βof)
      exact hκinf.not_ge (hle.trans hcnt)
    obtain ⟨γ₀, hγ₀⟩ := hbdd
    let γ : I := Order.succ γ₀
    have hβlt (a : A) : βof a < γ := lt_of_le_of_lt (hγ₀ ⟨a, rfl⟩) (Order.lt_succ γ₀)
    obtain ⟨O₁, hO₁o, hxO₁, hO₁sub⟩ := hUdisc γ x
    obtain ⟨a₀, ha₀O₁, ha₀A⟩ := mem_closure_iff.1 hxA O₁ hO₁o hxO₁
    let δ₀ : Iio γ := ⟨βof ⟨a₀, ha₀A⟩, hβlt ⟨a₀, ha₀A⟩⟩
    have ha₀U : a₀ ∈ U γ δ₀ := hCsubU (hβlt ⟨a₀, ha₀A⟩) (hβmem ⟨a₀, ha₀A⟩)
    have hxnotC : x ∉ C δ₀.val := hβnot ⟨a₀, ha₀A⟩
    let O₂ : Set X := O₁ \ C δ₀.val
    have hO₂o : IsOpen O₂ := hO₁o.sdiff (hCc δ₀.val).isClosed
    obtain ⟨a₁, ha₁O₂, ha₁A⟩ := mem_closure_iff.1 hxA O₂ hO₂o ⟨hxO₁, hxnotC⟩
    have ha₁U : a₁ ∈ U γ ⟨βof ⟨a₁, ha₁A⟩, hβlt ⟨a₁, ha₁A⟩⟩ :=
      hCsubU (hβlt ⟨a₁, ha₁A⟩) (hβmem ⟨a₁, ha₁A⟩)
    have hEqδ : (⟨βof ⟨a₁, ha₁A⟩, hβlt ⟨a₁, ha₁A⟩⟩ : Iio γ) = δ₀ :=
      hO₁sub ⟨a₁, ha₁U, ha₁O₂.1⟩ ⟨a₀, ha₀U, ha₀O₁⟩
    exact ha₁O₂.2 ((congrArg Subtype.val hEqδ) ▸ hβmem ⟨a₁, ha₁A⟩)
  have : Infinite I := Cardinal.aleph0_le_mk_iff.1 (hIcard.symm ▸ hκinf.le)
  have hIdxCard : #(Finset I × ULift.{u} ℕ) = #I := by
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_finset_of_infinite,
      Cardinal.mk_uLift, Cardinal.mk_nat, Cardinal.lift_aleph0, hIcard,
      Cardinal.mul_aleph0_eq hκinf.le]
  obtain ⟨eIdx⟩ := Cardinal.eq.1 hIdxCard
  let N (β ξ : I) : Set X :=
    V β ∩ ⋂ (γ ∈ (eIdx.symm ξ).1), ⋂ (h : β < γ),
      {x : X | f γ ⟨β, h⟩ x < (1 : ℝ) / (((eIdx.symm ξ).2.down : ℝ) + 1)}
  have hNo (β ξ : I) : IsOpen (N β ξ) :=
    (hVo β).inter ((eIdx.symm ξ).1.finite_toSet.isOpen_biInter fun γ _ ↦
      isOpen_iInter_of_finite fun h ↦ isOpen_lt (f γ ⟨β, h⟩).continuous continuous_const)
  have hCN (β ξ : I) : C β ⊆ N β ξ := fun x hx ↦
    ⟨hCsubV β hx, mem_iInter₂.2 fun γ _ ↦ mem_iInter.2 fun h ↦ by
      change f γ ⟨β, h⟩ x < 1 / (((eIdx.symm ξ).2.down : ℝ) + 1)
      rw [mem_iInter₂.1 hx.2 γ h]
      positivity⟩
  have hNbase : ∀ (β : I) (O : Set X), IsOpen O → C β ⊆ O → ∃ ξ : I, N β ξ ⊆ O := by
    intro β O hOo hCO
    let K'c : Set X := closure (V β) \ O
    have hK'cc : IsCompact K'c := (hVcomp β).diff hOo
    have hcov : ∀ x ∈ K'c, ∃ (γ : I) (h : β < γ) (n : ℕ),
        (1 : ℝ) / ((n : ℝ) + 1) < f γ ⟨β, h⟩ x := by
      intro x ⟨hxV, hxO⟩
      have hxnotC : x ∉ C β := fun h ↦ hxO (hCO h)
      have hex : ∃ (γ : I) (h : β < γ), f γ ⟨β, h⟩ x ≠ 0 := by
        by_contra hall; push Not at hall
        exact hxnotC ⟨hxV, mem_iInter₂.2 hall⟩
      obtain ⟨γ, h, hne0⟩ := hex
      have hpos : (0 : ℝ) < f γ ⟨β, h⟩ x := lt_of_le_of_ne (hf01 γ ⟨β, h⟩ x).1 (Ne.symm hne0)
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt hpos
      exact ⟨γ, h, n, hn⟩
    let γx (x : K'c) : I := (hcov x.val x.property).choose
    have hγx_lt (x : K'c) : β < γx x := (hcov x.val x.property).choose_spec.choose
    let nx (x : K'c) : ℕ := (hcov x.val x.property).choose_spec.choose_spec.choose
    have hnx_lt (x : K'c) : (1 : ℝ) / ((nx x : ℝ) + 1) < f (γx x) ⟨β, hγx_lt x⟩ x.val :=
      (hcov x.val x.property).choose_spec.choose_spec.choose_spec
    let Wx (x : K'c) : Set X := {y : X | (1 : ℝ) / ((nx x : ℝ) + 1) < f (γx x) ⟨β, hγx_lt x⟩ y}
    obtain ⟨t, ht⟩ := hK'cc.elim_finite_subcover Wx
      (fun x ↦ isOpen_lt continuous_const (f (γx x) ⟨β, hγx_lt x⟩).continuous)
      (fun x hx ↦ mem_iUnion.2 ⟨⟨x, hx⟩, hnx_lt ⟨x, hx⟩⟩)
    let F : Finset I := t.image γx
    let n : ℕ := t.sup nx
    let ξ : I := eIdx (F, ⟨n⟩)
    refine ⟨ξ, fun y hyN ↦ ?_⟩
    by_contra hynotO
    have hyK'c : y ∈ K'c := ⟨subset_closure hyN.1, hynotO⟩
    obtain ⟨x, hxt, hyWx⟩ := mem_iUnion₂.1 (ht hyK'c)
    have hγmem : γx x ∈ F := Finset.mem_image_of_mem γx hxt
    have hle_n : nx x ≤ n := Finset.le_sup (f := nx) hxt
    have hlt1 : f (γx x) ⟨β, hγx_lt x⟩ y < (1 : ℝ) / ((n : ℝ) + 1) := by
      have hspec := mem_iInter.1 (mem_iInter₂.1 hyN.2 (γx x) (by simpa [ξ] using hγmem)) (hγx_lt x)
      simpa [ξ] using hspec
    have hle2 : (1 : ℝ) / ((n : ℝ) + 1) ≤ (1 : ℝ) / ((nx x : ℝ) + 1) := by
      apply one_div_le_one_div_of_le (by positivity)
      have : (nx x : ℝ) ≤ (n : ℝ) := Nat.cast_le.2 hle_n
      linarith
    have hyWx' : (1 : ℝ) / ((nx x : ℝ) + 1) < f (γx x) ⟨β, hγx_lt x⟩ y := hyWx
    linarith
  exact ⟨C, N, hKC, hCc, hCdisj, hCdisc, hNo, hCN, hNbase⟩

/-- Helper (Fleissner's `◇_stat(κ)` contradiction): if the obstruction system `S` is stationary
for every neighborhood choice `p`, `DiamondForStationarySystemsAt κ` yields a contradiction with
normality. -/
lemma cwnClosed_regular_stationary_contradiction
    {κ : Cardinal.{u}} (hκinf : (ℵ₀ : Cardinal.{u}) < κ) (hreg : κ.IsRegular)
    (hdiam : DiamondForStationarySystemsAt κ)
    {X : Type v} [TopologicalSpace X] [NormalSpace X]
    {C : κ.ord.ToType → Set X} {N : κ.ord.ToType → κ.ord.ToType → Set X}
    (hCc : ∀ β, IsClosed (C β))
    (hCdisj : Pairwise fun β₁ β₂ ↦ Disjoint (C β₁) (C β₂))
    (hCdisc : ∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧
      {β : κ.ord.ToType | (C β ∩ W).Nonempty}.Subsingleton)
    (hNbase : ∀ (β : κ.ord.ToType) (O : Set X), IsOpen O → C β ⊆ O → ∃ ξ, N β ξ ⊆ O)
    (hSstat : ∀ p : κ.ord.ToType → κ.ord.ToType, IsStationary
      {α : κ.ord.ToType | (closure (⋃ β : Iio α, N β.val (p β.val)) ∩
        ⋃ γ : Ici α, C γ.val).Nonempty}) :
    False := by
  classical
  let I := κ.ord.ToType
  have : IsRegularCardinalOrder I := isRegularCardinalOrder_ord_toType_wf hreg
  have hI_cof : Order.cof I = κ := cof_ord_toType_eq_wf hreg
  have : NoMaxOrder I := noMaxOrder_ord_toType_wf hκinf.le
  let := SuccOrder.ofLinearWellFoundedLT I
  let S (p : I → I) : Set I :=
    {α : I | (closure (⋃ β : Iio α, N β.val (p β.val)) ∩ ⋃ γ : Ici α, C γ.val).Nonempty}
  have hScoh : ∀ (p q : I → I) (α : I), (∀ β < α, p β = q β) → (α ∈ S p ↔ α ∈ S q) := by
    intro p q α hEq
    have hUeq : (⋃ β : Iio α, N β.val (p β.val)) = ⋃ β : Iio α, N β.val (q β.val) := by
      congr 1; funext β; rw [hEq β.val β.property]
    simp only [S, mem_ofPred_eq, hUeq]
  obtain ⟨g, hg⟩ := hdiam S ⟨hSstat, hScoh⟩
  let B (α : I) : Set X := closure (⋃ β : Iio α, N β.val (g α β))
  have hγex : ∀ α : I, ∃ γ : I, α ≤ γ ∧
      ((B α ∩ ⋃ δ : Ici α, C δ.val).Nonempty → (B α ∩ C γ).Nonempty) := fun α ↦ by
    by_cases hne : (B α ∩ ⋃ δ : Ici α, C δ.val).Nonempty
    · obtain ⟨x, hxB, hxU⟩ := hne
      obtain ⟨⟨γ, hαγ⟩, hxC⟩ := mem_iUnion.1 hxU
      exact ⟨γ, hαγ, fun _ ↦ ⟨x, hxB, hxC⟩⟩
    · exact ⟨α, le_rfl, fun h ↦ (hne h).elim⟩
  choose γ hγ_ge hγ_hit using hγex
  let Dg : Set I := {α : I | ∀ α' < α, γ α' < α}
  have hDgClub : IsClub Dg := by
    refine ⟨?_, ?_⟩
    · intro t ht htne _ a ha α' hα'a
      obtain ⟨c, hct, hα'c, hca⟩ := ha.exists_between hα'a
      exact lt_of_lt_of_le (ht hct α' hα'c) hca
    · intro a
      have hstep_bdd : ∀ x : I, BddAbove (insert x (γ '' Iic x)) := fun x ↦ by
        by_contra hnb
        rw [← not_isCofinal_iff_bddAbove, not_not] at hnb
        have hle : Order.cof I ≤ #(insert x (γ '' Iic x) : Set I) := Order.cof_le hnb
        rw [hI_cof] at hle
        have hlt : #(insert x (γ '' Iic x) : Set I) < κ :=
          (Cardinal.mk_insert_le).trans_lt
            (Cardinal.add_lt_of_lt hκinf.le
              (Cardinal.mk_image_le.trans_lt (mk_Iic_ord_lt_wf hκinf.le x))
              (one_lt_aleph0.trans hκinf))
        exact hlt.not_ge hle
      let step (x : I) : I :=
        Order.succ (wellFounded_lt.min (upperBounds (insert x (γ '' Iic x))) (hstep_bdd x))
      have hstep_γ (x α' : I) (h : α' ≤ x) : γ α' < step x :=
        lt_of_le_of_lt
          (wellFounded_lt.min_mem _ (hstep_bdd x) (mem_insert_of_mem x ⟨α', h, rfl⟩))
          (Order.lt_succ _)
      have hbdd : BddAbove (range fun n : ℕ ↦ step^[n] a) := by
        by_contra hnb
        rw [← not_isCofinal_iff_bddAbove, not_not] at hnb
        have hle : Order.cof I ≤ #(range fun n : ℕ ↦ step^[n] a) := Order.cof_le hnb
        rw [hI_cof] at hle
        have hcnt : #(range fun n : ℕ ↦ step^[n] a) ≤ (ℵ₀ : Cardinal.{u}) :=
          Cardinal.le_aleph0_iff_set_countable.2 (countable_range _)
        exact hκinf.not_ge (hle.trans hcnt)
      let Ubs : Set I := upperBounds (range fun n : ℕ ↦ step^[n] a)
      let l : I := wellFounded_lt.min Ubs hbdd
      have hlub : IsLUB (range fun n : ℕ ↦ step^[n] a) l :=
        ⟨wellFounded_lt.min_mem Ubs hbdd,
         fun x hx ↦ le_of_not_gt (wellFounded_lt.not_lt_min Ubs hx)⟩
      refine ⟨l, fun α' hα'l ↦ ?_, hlub.1 ⟨0, rfl⟩⟩
      obtain ⟨_, ⟨n, rfl⟩, hα'n, _⟩ := hlub.exists_between hα'l
      exact lt_of_lt_of_le (hstep_γ (step^[n] a) α' hα'n.le)
        (by simpa only [Function.iterate_succ_apply'] using hlub.1 ⟨n + 1, rfl⟩)
  have hγ_inj : InjOn γ Dg := fun α₁ h₁ α₂ h₂ hEq ↦ by
    rcases lt_trichotomy α₁ α₂ with hlt | rfl | hgt
    · exact ((lt_of_lt_of_le (h₂ α₁ hlt) (hγ_ge α₂)).ne hEq).elim
    · rfl
    · exact ((lt_of_lt_of_le (h₁ α₂ hgt) (hγ_ge α₁)).ne hEq.symm).elim
  let recCol (δ : I) (prev : ∀ β < δ, Bool) : Bool :=
    if h : ∃ α : I, α ∈ Dg ∧ γ α = δ ∧ (B α ∩ C δ).Nonempty then
      let α := h.choose
      let hαle : α ≤ δ := h.choose_spec.2.1 ▸ hγ_ge α
      let x : X := h.choose_spec.2.2.choose
      decide (x ∈ closure
        (⋃ (β : Iio α) (_ : prev β.val (lt_of_lt_of_le β.property hαle) = false),
          N β.val (g α β)))
    else false
  let col : I → Bool := wellFounded_lt.fix recCol
  have hcol_eq (δ : I) : col δ = recCol δ (fun β _ ↦ col β) := wellFounded_lt.fix_eq recCol δ
  have hcol_opp : ∀ α ∈ Dg, (B α ∩ C (γ α)).Nonempty →
      ∃ x ∈ C (γ α), x ∈ closure (⋃ (β : Iio α) (_ : col β.val = !(col (γ α))),
        N β.val (g α β)) := by
    intro α hαD hne
    have hex : ∃ α' : I, α' ∈ Dg ∧ γ α' = γ α ∧ (B α' ∩ C (γ α)).Nonempty :=
      ⟨α, hαD, rfl, hne⟩
    have hαeq : hex.choose = α := hγ_inj hex.choose_spec.1 hαD hex.choose_spec.2.1
    let x : X := hex.choose_spec.2.2.choose
    have hxmem : x ∈ B α ∩ C (γ α) := by
      have h1 : x ∈ B hex.choose ∩ C (γ α) := hex.choose_spec.2.2.choose_spec
      exact ⟨congrArg B hαeq ▸ h1.1, h1.2⟩
    have hval : col (γ α) = decide (x ∈ closure (⋃ (β : Iio α) (_ : col β.val = false),
        N β.val (g α β))) := by
      rw [hcol_eq (γ α)]
      simp only [recCol, hex, ↓reduceDIte]
      congr 1
      refine propext ?_
      have hEqU : ∀ (α₁ α₂ : I), α₁ = α₂ →
          (⋃ (β : Iio α₁) (_ : col β.val = false), N β.val (g α₁ β)) =
          ⋃ (β : Iio α₂) (_ : col β.val = false), N β.val (g α₂ β) := by
        rintro _ _ rfl; rfl
      rw [hEqU hex.choose α hαeq]
    by_cases hxF : x ∈ closure (⋃ (β : Iio α) (_ : col β.val = false), N β.val (g α β))
    · have htrue : col (γ α) = true := by rw [hval, decide_eq_true_iff]; exact hxF
      refine ⟨x, hxmem.2, ?_⟩
      simpa only [htrue, Bool.not_true] using hxF
    · have hfalse : col (γ α) = false := by rw [hval, decide_eq_false_iff_not]; exact hxF
      have hsplit : (⋃ β : Iio α, N β.val (g α β)) =
          (⋃ (β : Iio α) (_ : col β.val = false), N β.val (g α β)) ∪
          (⋃ (β : Iio α) (_ : col β.val = true), N β.val (g α β)) := by
        ext y
        simp only [mem_iUnion, mem_union]
        constructor
        · rintro ⟨β, hy⟩
          cases hc : col β.val
          · exact Or.inl ⟨β, hc, hy⟩
          · exact Or.inr ⟨β, hc, hy⟩
        · rintro (⟨β, _, hy⟩ | ⟨β, _, hy⟩) <;> exact ⟨β, hy⟩
      have hxU : x ∈ closure (⋃ (β : Iio α) (_ : col β.val = false), N β.val (g α β)) ∪
          closure (⋃ (β : Iio α) (_ : col β.val = true), N β.val (g α β)) := by
        rw [← closure_union, ← hsplit]; exact hxmem.1
      rcases hxU with h1 | h2
      · exact (hxF h1).elim
      · refine ⟨x, hxmem.2, ?_⟩
        simpa only [hfalse, Bool.not_false] using h2
  let F₀ : Set X := ⋃ (β : {β : I // col β = false}), C β.val
  let F₁ : Set X := ⋃ (β : {β : I // col β = true}), C β.val
  have hF₀c : IsClosed F₀ := isClosed_iUnion_of_discrete (fun β ↦ hCc β.val) fun x ↦ by
    obtain ⟨W, hWo, hxW, hsub⟩ := hCdisc x
    exact ⟨W, hWo, hxW, fun b₁ hb₁ b₂ hb₂ ↦ Subtype.ext (hsub hb₁ hb₂)⟩
  have hF₁c : IsClosed F₁ := isClosed_iUnion_of_discrete (fun β ↦ hCc β.val) fun x ↦ by
    obtain ⟨W, hWo, hxW, hsub⟩ := hCdisc x
    exact ⟨W, hWo, hxW, fun b₁ hb₁ b₂ hb₂ ↦ Subtype.ext (hsub hb₁ hb₂)⟩
  have hFdisj : Disjoint F₀ F₁ := by
    rw [disjoint_left]
    intro x hx0 hx1
    obtain ⟨β₀, h0⟩ := mem_iUnion.1 hx0
    obtain ⟨β₁, h1⟩ := mem_iUnion.1 hx1
    have hne : β₀.val ≠ β₁.val := fun h ↦ by
      have := β₀.property.symm.trans (congrArg col h |>.trans β₁.property)
      cases this
    exact disjoint_left.1 (hCdisj hne) h0 h1
  obtain ⟨U₀, U₁, hU₀o, hU₁o, hF₀U₀, hF₁U₁, hU₀₁disj⟩ := normal_separation hF₀c hF₁c hFdisj
  let Ucol (b : Bool) : Set X := if b then U₁ else U₀
  have hUcolo (b : Bool) : IsOpen (Ucol b) := by cases b <;> assumption
  have hCUcol (β : I) : C β ⊆ Ucol (col β) := by
    cases hc : col β
    · exact (subset_iUnion (fun β' : {β : I // col β = false} ↦ C β'.val) ⟨β, hc⟩).trans hF₀U₀
    · exact (subset_iUnion (fun β' : {β : I // col β = true} ↦ C β'.val) ⟨β, hc⟩).trans hF₁U₁
  have hUcol_disj (b : Bool) : Disjoint (Ucol b) (Ucol (!b)) := by
    cases b
    · exact hU₀₁disj
    · exact hU₀₁disj.symm
  choose p hp using fun β : I ↦ hNbase β (Ucol (col β)) (hUcolo (col β)) (hCUcol β)
  obtain ⟨α, ⟨hαS, hαg⟩, hαD⟩ := hg p hDgClub
  have hBne : (B α ∩ ⋃ δ : Ici α, C δ.val).Nonempty := by
    have hEq : (⋃ β : Iio α, N β.val (g α β)) = ⋃ β : Iio α, N β.val (p β.val) := by
      congr 1; funext β; rw [hαg β]
    rw [show B α = closure (⋃ β : Iio α, N β.val (p β.val)) from by simp only [B, hEq]]
    exact hαS
  obtain ⟨x, hxC, hxcl⟩ := hcol_opp α hαD (hγ_hit α hBne)
  have hxU : x ∈ Ucol (col (γ α)) := hCUcol (γ α) hxC
  obtain ⟨y, hyU, hyUnion⟩ := mem_closure_iff.1 hxcl (Ucol (col (γ α))) (hUcolo _) hxU
  obtain ⟨β, hβcol, hyN⟩ := mem_iUnion₂.1 hyUnion
  rw [← hαg β] at hyN
  have hyOpp : y ∈ Ucol (!(col (γ α))) := hβcol ▸ hp β.val hyN
  exact disjoint_left.1 (hUcol_disj (col (γ α))) hyU hyOpp

/-- The compact Hausdorff version follows since compact sets are closed. -/
lemma cwnCompact_regular_stationary_contradiction
    {κ : Cardinal.{u}} (hκinf : (ℵ₀ : Cardinal.{u}) < κ) (hreg : κ.IsRegular)
    (hdiam : DiamondForStationarySystemsAt κ)
    {X : Type u} [TopologicalSpace X] [NormalSpace X] [T2Space X]
    {C : κ.ord.ToType → Set X} {N : κ.ord.ToType → κ.ord.ToType → Set X}
    (hCc : ∀ β, IsCompact (C β))
    (hCdisj : Pairwise fun β₁ β₂ ↦ Disjoint (C β₁) (C β₂))
    (hCdisc : ∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧
      {β : κ.ord.ToType | (C β ∩ W).Nonempty}.Subsingleton)
    (hNbase : ∀ (β : κ.ord.ToType) (O : Set X), IsOpen O → C β ⊆ O → ∃ ξ, N β ξ ⊆ O)
    (hSstat : ∀ p : κ.ord.ToType → κ.ord.ToType, IsStationary
      {α : κ.ord.ToType | (closure (⋃ β : Iio α, N β.val (p β.val)) ∩
        ⋃ γ : Ici α, C γ.val).Nonempty}) :
    False :=
  cwnClosed_regular_stationary_contradiction hκinf hreg hdiam
    (fun β ↦ (hCc β).isClosed) hCdisj hCdisc hNbase hSstat

/-- Helper (nonstationary case): if `S p` is nonstationary, separate `C` in `< κ`-blocks along a
club `E` disjoint from `S p`. -/
lemma cwnCompact_regular_nonstationary_sep
    {κ : Cardinal.{u}} (hκinf : (ℵ₀ : Cardinal.{u}) < κ)
    {X : Type v} [TopologicalSpace X]
    {C : κ.ord.ToType → Set X} {N : κ.ord.ToType → κ.ord.ToType → Set X}
    (h_lt : ∀ s : Set κ.ord.ToType, #s < κ →
      ∃ P : s → Set X, (∀ β, IsOpen (P β)) ∧ (∀ β, C β.val ⊆ P β) ∧
        Pairwise fun β₁ β₂ ↦ Disjoint (P β₁) (P β₂))
    (hNo : ∀ β ξ, IsOpen (N β ξ)) (hCN : ∀ β ξ, C β ⊆ N β ξ)
    {p : κ.ord.ToType → κ.ord.ToType}
    (hpnot : ¬IsStationary {α : κ.ord.ToType |
      (closure (⋃ β : Iio α, N β.val (p β.val)) ∩ ⋃ γ : Ici α, C γ.val).Nonempty}) :
    ∃ O : κ.ord.ToType → Set X, (∀ β, IsOpen (O β)) ∧ (∀ β, C β ⊆ O β) ∧
      Pairwise fun β₁ β₂ ↦ Disjoint (O β₁) (O β₂) := by
  classical
  let I := κ.ord.ToType
  have : NoMaxOrder I := noMaxOrder_ord_toType_wf hκinf.le
  let := SuccOrder.ofLinearWellFoundedLT I
  obtain ⟨E, hEclub, hEdisj⟩ := not_isStationary_iff.1 hpnot
  have hnext_ne (β : I) : {δ : I | δ ∈ E ∧ β < δ}.Nonempty := by
    obtain ⟨δ, hδE, hle⟩ := hEclub.isCofinal (Order.succ β)
    exact ⟨δ, hδE, lt_of_lt_of_le (Order.lt_succ β) hle⟩
  let nextE (β : I) : I := wellFounded_lt.min {δ : I | δ ∈ E ∧ β < δ} (hnext_ne β)
  have hnextE_mem (β : I) : nextE β ∈ E := (wellFounded_lt.min_mem _ (hnext_ne β)).1
  have hnextE_gt (β : I) : β < nextE β := (wellFounded_lt.min_mem _ (hnext_ne β)).2
  have hnextE_min (β δ : I) (hδE : δ ∈ E) (hβδ : β < δ) : nextE β ≤ δ :=
    le_of_not_gt (wellFounded_lt.not_lt_min {δ : I | δ ∈ E ∧ β < δ} ⟨hδE, hβδ⟩)
  let Block (δ : I) : Set I := {β : I | nextE β = δ}
  have hBlock_card (δ : I) : #(Block δ) < κ :=
    (Cardinal.mk_le_mk_of_subset fun β hβ ↦ hβ ▸ hnextE_gt β).trans_lt (mk_Iio_ord_lt_wf δ)
  have hPex : ∀ δ : I, ∃ P : Block δ → Set X,
      (∀ β, IsOpen (P β)) ∧ (∀ β, C β.val ⊆ P β) ∧
      Pairwise fun β₁ β₂ ↦ Disjoint (P β₁) (P β₂) := fun δ ↦
    h_lt (Block δ) (hBlock_card δ)
  choose P hPo hCP hPdisj using hPex
  let M (β : I) : Set X :=
    if h : (E ∩ Iic β).Nonempty then
      let μ : I := wellFounded_lt.min (upperBounds (E ∩ Iic β)) ⟨β, fun _ hν ↦ hν.2⟩
      N β (p β) \ closure (⋃ η : Iio μ, N η.val (p η.val))
    else N β (p β)
  have hμ_props : ∀ (β : I) (h : (E ∩ Iic β).Nonempty),
      let μ : I := wellFounded_lt.min (upperBounds (E ∩ Iic β)) ⟨β, fun _ hν ↦ hν.2⟩
      μ ∈ E ∧ μ ≤ β ∧ ∀ ν ∈ E, ν ≤ β → ν ≤ μ := by
    intro β h
    let Ubs : Set I := upperBounds (E ∩ Iic β)
    let μ : I := wellFounded_lt.min Ubs ⟨β, fun _ hν ↦ hν.2⟩
    have hμ_ub : μ ∈ Ubs := wellFounded_lt.min_mem Ubs ⟨β, fun _ hν ↦ hν.2⟩
    have hμ_le : μ ≤ β := le_of_not_gt (wellFounded_lt.not_lt_min Ubs fun _ hν ↦ hν.2)
    have hμ_lub : IsLUB (E ∩ Iic β) μ :=
      ⟨hμ_ub, fun x hx ↦ le_of_not_gt (wellFounded_lt.not_lt_min Ubs hx)⟩
    exact ⟨hEclub.isLUB_mem inter_subset_left h hμ_lub, hμ_le, fun ν hνE hνβ ↦ hμ_ub ⟨hνE, hνβ⟩⟩
  have hMo (β : I) : IsOpen (M β) := by
    dsimp only [M]
    split_ifs with h
    · exact (hNo β (p β)).sdiff isClosed_closure
    · exact hNo β (p β)
  have hCM (β : I) : C β ⊆ M β := by
    dsimp only [M]
    split_ifs with h
    · obtain ⟨hμE, hμβ, _⟩ := hμ_props β h
      intro x hxC
      refine ⟨hCN β (p β) hxC, fun hxcl ↦ ?_⟩
      exact disjoint_left.1 hEdisj ⟨x, hxcl, mem_iUnion.2 ⟨⟨β, hμβ⟩, hxC⟩⟩ hμE
    · exact hCN β (p β)
  have hMdisj : ∀ β₁ β₂ : I, nextE β₁ < nextE β₂ → Disjoint (M β₁) (M β₂) := by
    intro β₁ β₂ hlt
    have h12 : nextE β₁ ≤ β₂ :=
      le_of_not_gt fun hgt ↦ hlt.not_ge (hnextE_min β₂ (nextE β₁) (hnextE_mem β₁) hgt)
    have hprev : (E ∩ Iic β₂).Nonempty := ⟨nextE β₁, hnextE_mem β₁, h12⟩
    obtain ⟨_, _, hμ_ge⟩ := hμ_props β₂ hprev
    have hβ₁lt : β₁ < wellFounded_lt.min (upperBounds (E ∩ Iic β₂)) ⟨β₂, fun _ hν ↦ hν.2⟩ :=
      lt_of_lt_of_le (hnextE_gt β₁) (hμ_ge (nextE β₁) (hnextE_mem β₁) h12)
    rw [disjoint_left]
    intro x hx1 hx2
    have hxN1 : x ∈ N β₁ (p β₁) := by
      dsimp only [M] at hx1
      split_ifs at hx1 with h1
      · exact hx1.1
      · exact hx1
    have hxnot : x ∉ closure (⋃ η : Iio (wellFounded_lt.min (upperBounds (E ∩ Iic β₂))
        ⟨β₂, fun _ hν ↦ hν.2⟩), N η.val (p η.val)) := by
      dsimp only [M] at hx2
      simp only [hprev, ↓reduceDIte] at hx2
      exact hx2.2
    exact hxnot (subset_closure (mem_iUnion.2 ⟨⟨β₁, hβ₁lt⟩, hxN1⟩))
  refine ⟨fun β ↦ P (nextE β) ⟨β, rfl⟩ ∩ M β,
    fun β ↦ (hPo (nextE β) ⟨β, rfl⟩).inter (hMo β),
    fun β ↦ subset_inter (hCP (nextE β) ⟨β, rfl⟩) (hCM β),
    fun β₁ β₂ hne ↦ ?_⟩
  rcases lt_trichotomy (nextE β₁) (nextE β₂) with hlt | hEq | hgt
  · exact (hMdisj β₁ β₂ hlt).mono inter_subset_right inter_subset_right
  · have hneB : (⟨β₁, hEq⟩ : Block (nextE β₂)) ≠ ⟨β₂, rfl⟩ := fun h ↦
      hne (congrArg Subtype.val h)
    have hEqP : ∀ (δ₁ δ₂ : I) (h : δ₁ = δ₂) (β : I) (h₁ : nextE β = δ₁) (h₂ : nextE β = δ₂),
        P δ₁ ⟨β, h₁⟩ = P δ₂ ⟨β, h₂⟩ := by rintro _ _ rfl _ _ _; rfl
    have hsub1 : P (nextE β₁) ⟨β₁, rfl⟩ ∩ M β₁ ⊆ P (nextE β₂) ⟨β₁, hEq⟩ := fun x hx ↦
      (hEqP (nextE β₁) (nextE β₂) hEq β₁ rfl hEq) ▸ hx.1
    exact (hPdisj (nextE β₂) hneB).mono hsub1 inter_subset_left
  · exact (hMdisj β₂ β₁ hgt).symm.mono inter_subset_right inter_subset_right

/-- **Fleissner–Watson regular-cardinal step**: in a normal, locally compact, Hausdorff, countably
tight space `X`, if `DiamondForStationarySystemsAt κ` holds for a regular uncountable cardinal `κ`
and every discrete family of `< κ` compact sets in `X` can be separated by pairwise disjoint open
sets, then every discrete family of `≤ κ` compact sets in `X` can be separated by pairwise disjoint
open sets. -/
theorem normal_locallyCompact_t2_countablyTight_cwnCompact_regular_step
    {κ : Cardinal.{u}} (hκinf : (ℵ₀ : Cardinal.{u}) < κ) (hreg : κ.IsRegular)
    (hdiam : DiamondForStationarySystemsAt κ)
    {X : Type u} [TopologicalSpace X] [NormalSpace X] [LocallyCompactSpace X] [T2Space X]
    [CountablyTightSpace X]
    (h_lt : ∀ (μ : Type u), #μ < κ →
      ∀ (K : μ → Set X), (∀ a, IsCompact (K a)) →
        (∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ {a : μ | (K a ∩ W).Nonempty}.Subsingleton) →
        ∃ O : μ → Set X, (∀ a, IsOpen (O a)) ∧ (∀ a, K a ⊆ O a) ∧
          Pairwise fun a b ↦ Disjoint (O a) (O b))
    {α : Type u} (hα : #α ≤ κ)
    {K : α → Set X} (hKc : ∀ a, IsCompact (K a))
    (hKdisc : ∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧
      {a : α | (K a ∩ W).Nonempty}.Subsingleton) :
    ∃ O : α → Set X, (∀ a, IsOpen (O a)) ∧ (∀ a, K a ⊆ O a) ∧
      Pairwise fun a b ↦ Disjoint (O a) (O b) := by
  classical
  let I := κ.ord.ToType
  have hIcard : #I = κ := by rw [Cardinal.mk_toType, Cardinal.card_ord]
  obtain ⟨injα⟩ := (Cardinal.le_def _ _).1 (hIcard ▸ hα : #α ≤ #I)
  let K' (β : I) : Set X := if h : ∃ a : α, injα a = β then K h.choose else ∅
  have hK'eq (a : α) : K' (injα a) = K a := by
    have h : ∃ a' : α, injα a' = injα a := ⟨a, rfl⟩
    simp only [K', h, ↓reduceDIte]
    rw [injα.injective h.choose_spec]
  have hK'c (β : I) : IsCompact (K' β) := by
    dsimp only [K']; split_ifs with h
    · exact hKc h.choose
    · exact isCompact_empty
  have hK'disc : ∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧
      {β : I | (K' β ∩ W).Nonempty}.Subsingleton := fun x ↦ by
    obtain ⟨W, hWo, hxW, hsub⟩ := hKdisc x
    refine ⟨W, hWo, hxW, fun β₁ h₁ β₂ h₂ ↦ ?_⟩
    change (K' β₁ ∩ W).Nonempty at h₁; change (K' β₂ ∩ W).Nonempty at h₂
    have h1ex : ∃ a : α, injα a = β₁ := by
      by_contra hn; rw [show K' β₁ = ∅ from by simp [K', hn], empty_inter] at h₁
      exact h₁.ne_empty rfl
    have h2ex : ∃ a : α, injα a = β₂ := by
      by_contra hn; rw [show K' β₂ = ∅ from by simp [K', hn], empty_inter] at h₂
      exact h₂.ne_empty rfl
    have h1a : (K h1ex.choose ∩ W).Nonempty := by
      rwa [show K' β₁ = K h1ex.choose from by simp [K', h1ex]] at h₁
    have h2a : (K h2ex.choose ∩ W).Nonempty := by
      rwa [show K' β₂ = K h2ex.choose from by simp [K', h2ex]] at h₂
    exact h1ex.choose_spec.symm.trans (congrArg injα (hsub h1a h2a) |>.trans h2ex.choose_spec)
  obtain ⟨C, N, hKC, hCc, hCdisj, hCdisc, hNo, hCN, hNbase⟩ :=
    cwnCompact_regular_character_reduction hκinf hreg h_lt hK'c hK'disc
  by_cases hSstat : ∀ p : I → I, IsStationary
      {α : I | (closure (⋃ β : Iio α, N β.val (p β.val)) ∩ ⋃ γ : Ici α, C γ.val).Nonempty}
  · exact (cwnCompact_regular_stationary_contradiction hκinf hreg hdiam hCc hCdisj hCdisc
      hNbase hSstat).elim
  · push Not at hSstat
    obtain ⟨p, hpnot⟩ := hSstat
    obtain ⟨O, hOo, hCO, hOdisj⟩ :=
      cwnCompact_regular_nonstationary_sep hκinf
        (fun s hs ↦ h_lt s hs (fun β ↦ C β.val) (fun β ↦ hCc β.val) fun x ↦ by
          obtain ⟨W, hWo, hxW, hsub⟩ := hCdisc x
          exact ⟨W, hWo, hxW, fun b₁ hb₁ b₂ hb₂ ↦ Subtype.ext (hsub hb₁ hb₂)⟩)
        hNo hCN hpnot
    exact ⟨fun a ↦ O (injα a), fun a ↦ hOo (injα a),
      fun a ↦ (hK'eq a) ▸ (hKC (injα a)).trans (hCO (injα a)),
      fun a b hab ↦ hOdisj (injα.injective.ne hab)⟩

/-- **Fleissner's theorem at `ℵ₁`**: under `♢` for stationary systems at `ℵ₁`, in a normal,
Hausdorff, first-countable space every closed discrete set of size at most `ℵ₁` is separated by
pairwise disjoint open sets. The points of the set, as singletons, form a discrete family of compact
sets; a countable neighbourhood base at each point, listed along `ω₁`, plays the part of the
neighbourhood indexing, and countable such families are separated by normality. -/
theorem diamondStat_aleph_one_normal_firstCountable_separated
    (hdiam : DiamondForStationarySystemsAt (ℵ₁ : Cardinal.{u}))
    {X : Type u} [TopologicalSpace X] [NormalSpace X] [T2Space X] [FirstCountableTopology X]
    {D : Set X} (hDc : IsClosed D) (hDd : IsDiscrete D) (hD : #D ≤ ℵ₁) :
    ∃ U : D → Set X, (∀ x : D, IsOpen (U x) ∧ (x : X) ∈ U x) ∧
      Pairwise fun x y ↦ Disjoint (U x) (U y) := by
  classical
  have hκinf : (ℵ₀ : Cardinal.{u}) < ℵ₁ := Cardinal.aleph0_lt_aleph_one
  let I := (ℵ₁ : Cardinal.{u}).ord.ToType
  have hIcard : #I = ℵ₁ := by rw [Cardinal.mk_toType, Cardinal.card_ord]
  obtain ⟨inj⟩ := (Cardinal.le_def _ _).1 (hIcard ▸ hD : #D ≤ #I)
  -- A surjection from `ω₁` onto `ℕ`, to list countable bases along `ω₁`.
  have : Infinite I := Cardinal.infinite_iff.2 (hIcard ▸ hκinf.le)
  let eN : ℕ ↪ I := Infinite.natEmbedding I
  have : Nonempty I := ⟨eN 0⟩
  let g : I → ℕ := Function.invFun eN
  have hg : Function.Surjective g := Function.invFun_surjective eN.injective
  choose B hB using fun y : X ↦ (𝓝 y).exists_antitone_basis
  let pt (β : I) (h : ∃ d : D, inj d = β) : X := (h.choose : X)
  let C (β : I) : Set X := if h : ∃ d : D, inj d = β then {pt β h} else ∅
  let N (β : I) (ξ : I) : Set X :=
    if h : ∃ d : D, inj d = β then interior (B (pt β h) (g ξ)) else ∅
  have hC_inj (d : D) : C (inj d) = {(d : X)} := by
    have h : ∃ d' : D, inj d' = inj d := ⟨d, rfl⟩
    simp only [C, h, ↓reduceDIte, pt]
    rw [inj.injective h.choose_spec]
  have hCc (β : I) : IsCompact (C β) := by
    dsimp only [C]; split_ifs
    · exact isCompact_singleton
    · exact isCompact_empty
  have hCdisj : Pairwise fun β₁ β₂ ↦ Disjoint (C β₁) (C β₂) := by
    intro β₁ β₂ hne
    dsimp only [C]
    split_ifs with h₁ h₂
    · refine disjoint_singleton.2 fun heq ↦ hne ?_
      rw [← h₁.choose_spec, ← h₂.choose_spec, Subtype.ext heq]
    all_goals simp
  have hCdisc : ∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧
      {β : I | (C β ∩ W).Nonempty}.Subsingleton := by
    intro x
    have hsub : ∀ W : Set X, W ∩ D ⊆ {x} → {β : I | (C β ∩ W).Nonempty}.Subsingleton := by
      intro W hW β₁ h₁ β₂ h₂
      have key : ∀ β, (C β ∩ W).Nonempty → ∃ d : D, inj d = β ∧ (d : X) = x := by
        intro β hβ
        by_cases h : ∃ d : D, inj d = β
        · obtain ⟨y, hyC, hyW⟩ := hβ
          simp only [C, h, ↓reduceDIte, mem_singleton_iff] at hyC
          refine ⟨h.choose, h.choose_spec, ?_⟩
          exact hyC.symm.trans (hW ⟨hyW, hyC ▸ h.choose.property⟩)
        · obtain ⟨y, hyC, -⟩ := hβ
          have hCe : C β = ∅ := dite_eq_right h
          rw [hCe] at hyC
          exact hyC.elim
      obtain ⟨d₁, rfl, hd₁⟩ := key β₁ h₁
      obtain ⟨d₂, rfl, hd₂⟩ := key β₂ h₂
      rw [Subtype.ext (hd₁.trans hd₂.symm)]
    by_cases hx : x ∈ D
    · obtain ⟨u, hu, hux⟩ := isDiscrete_iff_forall_mem_exists_isOpen.1 hDd x hx
      have hxu : x ∈ u ∩ D := hux.symm ▸ mem_singleton x
      exact ⟨u, hu, hxu.1, hsub u hux.subset⟩
    · exact ⟨Dᶜ, hDc.isOpen_compl, hx, hsub _ fun y ⟨hy, hy'⟩ ↦ (hy hy').elim⟩
  have hNo (β ξ : I) : IsOpen (N β ξ) := by
    dsimp only [N]; split_ifs
    · exact isOpen_interior
    · exact isOpen_empty
  have hCN (β ξ : I) : C β ⊆ N β ξ := by
    dsimp only [C, N]; split_ifs with h
    · exact singleton_subset_iff.2 (mem_interior_iff_mem_nhds.2 ((hB _).mem _))
    · exact empty_subset _
  have hNbase : ∀ (β : I) (O : Set X), IsOpen O → C β ⊆ O → ∃ ξ, N β ξ ⊆ O := by
    intro β O hO hCO
    by_cases h : ∃ d : D, inj d = β
    · have hCe : C β = {pt β h} := dite_eq_left h
      have hy : pt β h ∈ O := hCO (hCe ▸ mem_singleton _)
      obtain ⟨n, hn⟩ := (hB (pt β h)).mem_iff.1 (hO.mem_nhds hy)
      obtain ⟨ξ, rfl⟩ := hg n
      have hNe : N β ξ = interior (B (pt β h) (g ξ)) := dite_eq_left h
      exact ⟨ξ, hNe ▸ interior_subset.trans hn⟩
    · have hNe : N β (Classical.arbitrary I) = ∅ := dite_eq_right h
      exact ⟨Classical.arbitrary I, hNe ▸ empty_subset O⟩
  have h_lt : ∀ (μ : Type u), #μ < ℵ₁ →
      ∀ (K : μ → Set X), (∀ a, IsCompact (K a)) →
        (∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ {a : μ | (K a ∩ W).Nonempty}.Subsingleton) →
        ∃ O : μ → Set X, (∀ a, IsOpen (O a)) ∧ (∀ a, K a ⊆ O a) ∧
          Pairwise fun a b ↦ Disjoint (O a) (O b) := fun μ hμ K hKc hKd ↦
    normal_cwnClosed_countable (Cardinal.lt_aleph_one_iff.1 hμ) (fun a ↦ (hKc a).isClosed) hKd
  by_cases hSstat : ∀ p : I → I, IsStationary
      {α : I | (closure (⋃ β : Iio α, N β.val (p β.val)) ∩ ⋃ γ : Ici α, C γ.val).Nonempty}
  · exact (cwnCompact_regular_stationary_contradiction hκinf Cardinal.isRegular_aleph_one hdiam
      hCc hCdisj hCdisc hNbase hSstat).elim
  · push Not at hSstat
    obtain ⟨p, hpnot⟩ := hSstat
    obtain ⟨O, hOo, hCO, hOdisj⟩ :=
      cwnCompact_regular_nonstationary_sep hκinf
        (fun s hs ↦ h_lt s hs (fun β ↦ C β.val) (fun β ↦ hCc β.val) fun x ↦ by
          obtain ⟨W, hWo, hxW, hsub⟩ := hCdisc x
          exact ⟨W, hWo, hxW, fun b₁ hb₁ b₂ hb₂ ↦ Subtype.ext (hsub hb₁ hb₂)⟩)
        hNo hCN hpnot
    refine ⟨fun d ↦ O (inj d), fun d ↦ ⟨hOo _, ?_⟩, fun a b hab ↦ hOdisj (inj.injective.ne hab)⟩
    exact hCO (inj d) (by rw [hC_inj]; rfl)

/-- **Fleissner's theorem at `ℵ₁`** from `♢` for stationary systems at every regular uncountable
cardinal: in a normal, `T₁`, first-countable space every closed discrete set of size at most `ℵ₁`
is separated by pairwise disjoint open sets. -/
theorem diamondStat_normal_t1_firstCountable_aleph_one_separated
    (hdiam : DiamondForStationarySystemsUniv.{u})
    {X : Type u} [TopologicalSpace X] [NormalSpace X] [T1Space X] [FirstCountableTopology X]
    {D : Set X} (hDc : IsClosed D) (hDd : IsDiscrete D) (hD : #D ≤ ℵ₁) :
    ∃ U : D → Set X, (∀ x : D, IsOpen (U x) ∧ (x : X) ∈ U x) ∧
      Pairwise fun x y ↦ Disjoint (U x) (U y) :=
  diamondStat_aleph_one_normal_firstCountable_separated
    (hdiam ℵ₁ Cardinal.aleph0_lt_aleph_one Cardinal.isRegular_aleph_one) hDc hDd hD

/-! ## Part 3: Mutual cardinal induction (regular + singular) -/

section MutualInduction

/-- Localized closure-cover bound: if a normal `T₂` space `X` with point-countable compact-closure
open cover `U : ι → Set X` separates every discrete family of `≤ (max #A ℵ₀).succ` singletons
(equivalently, compact sets), then `closure (⋃ i ∈ A, U i)` is covered by `≤ max #A ℵ₀` members
of `U`. -/
private theorem normal_metalindelof_closure_cover_le_of_cwn_succ
    {X : Type u} [TopologicalSpace X] [NormalSpace X] [T2Space X]
    {ι : Type u} {U : ι → Set X}
    (hUo : ∀ i, IsOpen (U i))
    (hUcomp : ∀ i, IsCompact (closure (U i)))
    (hUpc : ∀ x : X, {i : ι | x ∈ U i}.Countable)
    (hUcov : (⋃ i, U i) = Set.univ)
    {A : Set ι}
    (hcwn : ∀ (α : Type u), #α ≤ Order.succ (max #A (ℵ₀ : Cardinal.{u})) →
      ∀ (K : α → Set X), (∀ a, IsCompact (K a)) →
        (∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ {a : α | (K a ∩ W).Nonempty}.Subsingleton) →
        ∃ O : α → Set X, (∀ a, IsOpen (O a)) ∧ (∀ a, K a ⊆ O a) ∧
          Pairwise fun a b ↦ Disjoint (O a) (O b)) :
    ∃ B : Set ι, closure (⋃ i ∈ A, U i) ⊆ (⋃ i ∈ B, U i) ∧ #B ≤ max #A (ℵ₀ : Cardinal.{u}) := by
  classical
  let μ : Cardinal.{u} := max #A ℵ₀
  have hμinf : (ℵ₀ : Cardinal.{u}) ≤ μ := le_max_right _ _
  let F : Set X := closure (⋃ i ∈ A, U i)
  have hFc : IsClosed F := isClosed_closure
  have : NormalSpace F := hFc.isClosedEmbedding_subtypeVal.normalSpace
  let KF : A → Set F := fun i ↦ Subtype.val ⁻¹' closure (U i.val)
  have hKFc : ∀ i : A, IsCompact (KF i) := fun i ↦ by
    have hcl : IsClosed (Subtype.val '' KF i) :=
      hFc.isClosedEmbedding_subtypeVal.isClosedMap _
        (isClosed_closure.preimage continuous_subtypeVal)
    exact hFc.isClosedEmbedding_subtypeVal.isInducing.isCompact_iff.2
      ((hUcomp i.val).of_isClosed_subset hcl (image_preimage_subset _ _))
  have hKFdense : Dense (⋃ i : A, KF i) := by
    rw [dense_iff_closure_eq]
    refine eq_univ_of_forall fun ⟨x, hxF⟩ ↦ ?_
    rw [mem_closure_iff]
    intro W hWo hxW
    obtain ⟨V, hVo, rfl⟩ := isOpen_induced_iff.1 hWo
    obtain ⟨y, hyV, hyU⟩ := mem_closure_iff.1 hxF V hVo hxW
    obtain ⟨i, hiA, hyi⟩ := mem_iUnion₂.1 hyU
    exact ⟨⟨y, subset_closure (mem_iUnion₂.2 ⟨i, hiA, hyi⟩)⟩, hyV,
      mem_iUnion.2 ⟨⟨i, hiA⟩, subset_closure hyi⟩⟩
  let Pfam : Set (Set F) := {D : Set F | ∀ i : ι, ((Subtype.val ⁻¹' U i : Set F) ∩ D).Subsingleton}
  obtain ⟨D, hDP, hDmax⟩ := zorn_subset Pfam fun c hc hch ↦ by
    refine ⟨⋃₀ c, fun i x hx y hy ↦ ?_, fun s hs ↦ subset_sUnion_of_mem hs⟩
    obtain ⟨s₁, hs₁c, hxs₁⟩ := mem_sUnion.1 hx.2
    obtain ⟨s₂, hs₂c, hys₂⟩ := mem_sUnion.1 hy.2
    rcases hch.total hs₁c hs₂c with h12 | h21
    · exact hc hs₂c i ⟨hx.1, h12 hxs₁⟩ ⟨hy.1, hys₂⟩
    · exact hc hs₁c i ⟨hx.1, hxs₁⟩ ⟨hy.1, h21 hys₂⟩
  have hDc : IsClosed D := by
    rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    intro x hxD
    obtain ⟨i, hxi⟩ := mem_iUnion.1 (hUcov.symm ▸ mem_univ x.val)
    by_cases hne : ((Subtype.val ⁻¹' U i : Set F) ∩ D).Nonempty
    · obtain ⟨d, hdW, hdD⟩ := hne
      refine Filter.mem_of_superset
        ((((hUo i).preimage continuous_subtypeVal).sdiff isClosed_singleton).mem_nhds
          ⟨hxi, fun h ↦ hxD (h ▸ hdD)⟩)
        fun y ⟨hyW, hyd⟩ hyD ↦ hyd (hDP i ⟨hyW, hyD⟩ ⟨hdW, hdD⟩)
    · exact Filter.mem_of_superset
        (((hUo i).preimage continuous_subtypeVal).mem_nhds hxi)
        fun y hyW hyD ↦ hne ⟨y, hyW, hyD⟩
  have hDdisc : DiscreteTopology D := by
    rw [discreteTopology_iff_isOpen_singleton]
    intro d
    obtain ⟨i, hdi⟩ := mem_iUnion.1 (hUcov.symm ▸ mem_univ d.val.val)
    refine isOpen_induced_iff.2 ⟨Subtype.val ⁻¹' U i, (hUo i).preimage continuous_subtypeVal, ?_⟩
    ext e
    exact ⟨fun heW ↦ Subtype.ext (hDP i ⟨heW, e.property⟩ ⟨hdi, d.property⟩), fun h ↦ h ▸ hdi⟩
  have hDle : #D ≤ μ := by
    by_contra hgt
    have hsucc_le : Order.succ μ ≤ #D := Order.succ_le_of_lt (lt_of_not_ge hgt)
    obtain ⟨e⟩ := (Cardinal.le_def _ _).1 (Cardinal.mk_out (Order.succ μ) ▸ hsucc_le)
    let D' : Set F := (fun a ↦ (e a).val) '' Set.univ
    have hD'sub : D' ⊆ D := by rintro _ ⟨a, _, rfl⟩; exact (e a).property
    have hD'card : #D' = Order.succ μ := by
      have hinj : Injective (fun a ↦ (e a).val) := fun a₁ a₂ h ↦ e.injective (Subtype.ext h)
      rw [Cardinal.mk_image_eq hinj, Cardinal.mk_univ, Cardinal.mk_out]
    have hD'c : IsClosed D' := by
      rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
      intro x hxD'
      by_cases hxD : x ∈ D
      · obtain ⟨W, hWo, hWeq⟩ := isOpen_induced_iff.1 (isOpen_discrete ({⟨x, hxD⟩} : Set D))
        have hxW : x ∈ W := by
          have : (⟨x, hxD⟩ : D) ∈ Subtype.val ⁻¹' W := hWeq.symm ▸ rfl; exact this
        refine Filter.mem_of_superset (hWo.mem_nhds hxW) fun y hyW hyD' ↦ ?_
        have hEq : (⟨y, hD'sub hyD'⟩ : D) = ⟨x, hxD⟩ := mem_singleton_iff.1 (hWeq ▸ hyW)
        have hEq' : y = x := congrArg Subtype.val hEq
        exact hxD' (hEq' ▸ hyD')
      · exact Filter.mem_of_superset (hDc.isOpen_compl.mem_nhds hxD)
          fun y hyc hyD' ↦ hyc (hD'sub hyD')
    have hD'disc_X : ∀ z : X, ∃ W : Set X, IsOpen W ∧ z ∈ W ∧
        {d : D' | (({d.val.val} : Set X) ∩ W).Nonempty}.Subsingleton := fun z ↦ by
      by_cases hzF : z ∈ F
      · obtain ⟨i, hzi⟩ := mem_iUnion.1 (hUcov.symm ▸ mem_univ z)
        refine ⟨U i, hUo i, hzi, fun d₁ ⟨y₁, hy₁, hy₁U⟩ d₂ ⟨y₂, hy₂, hy₂U⟩ ↦ ?_⟩
        rw [mem_singleton_iff] at hy₁ hy₂; subst hy₁; subst hy₂
        exact Subtype.ext (hDP i ⟨hy₁U, hD'sub d₁.property⟩ ⟨hy₂U, hD'sub d₂.property⟩)
      · refine ⟨Fᶜ, hFc.isOpen_compl, hzF, fun d ⟨y, hy, hyc⟩ _ _ ↦ ?_⟩
        rw [mem_singleton_iff] at hy; subst hy; exact (hyc d.val.property).elim
    obtain ⟨O, hOo, hDO, hOdisj⟩ := hcwn D' hD'card.le (fun d ↦ {d.val.val})
      (fun _ ↦ isCompact_singleton) hD'disc_X
    let OF (d : D') : Set F := Subtype.val ⁻¹' O d
    have hD'disc_F : ∀ z : F, ∃ W : Set F, IsOpen W ∧ z ∈ W ∧
        {d : D' | (({d.val} : Set F) ∩ W).Nonempty}.Subsingleton := fun z ↦ by
      obtain ⟨W, hWo, hzW, hsub⟩ := hD'disc_X z.val
      refine ⟨Subtype.val ⁻¹' W, hWo.preimage continuous_subtypeVal, hzW,
        fun d₁ ⟨y₁, hy₁, hy₁W⟩ d₂ ⟨y₂, hy₂, hy₂W⟩ ↦ ?_⟩
      rw [mem_singleton_iff] at hy₁ hy₂; subst hy₁; subst hy₂
      exact hsub ⟨d₁.val.val, rfl, hy₁W⟩ ⟨d₂.val.val, rfl, hy₂W⟩
    obtain ⟨G, hGo, hDG, _, hGdisc⟩ := normal_discrete_expansion_of_pairwiseDisjoint
      (K := fun d : D' ↦ ({d.val} : Set F)) (fun _ ↦ isClosed_singleton) hD'disc_F
      (fun d ↦ (hOo d).preimage continuous_subtypeVal)
      (fun d _ hy ↦ by rw [mem_singleton_iff] at hy; exact hy ▸ hDO d rfl)
      (fun d₁ d₂ hne ↦ (hOdisj hne).preimage _)
    have hGlf : LocallyFinite G := fun z ↦ by
      obtain ⟨W, hWo, hzW, hsub⟩ := hGdisc z
      exact ⟨W, hWo.mem_nhds hzW, hsub.finite⟩
    let Hit (i : A) : Set D' := {d : D' | (KF i ∩ G d).Nonempty}
    have hHit_fin (i : A) : (Hit i).Finite := locallyFinite_finite_inter_compact_wf hGlf (hKFc i)
    have hcov : ∀ d : D', ∃ i : A, d ∈ Hit i := fun d ↦ by
      obtain ⟨y, hyG, hyU⟩ := hKFdense.inter_open_nonempty (G d) (hGo d) ⟨d.val, hDG d rfl⟩
      obtain ⟨i, hyi⟩ := mem_iUnion.1 hyU
      exact ⟨i, y, hyi, hyG⟩
    have hsurj : Surjective (fun p : (i : A) × Hit i ↦ p.2.val) := fun d ↦ by
      obtain ⟨i, hi⟩ := hcov d; exact ⟨⟨i, ⟨d, hi⟩⟩, rfl⟩
    have hle' : #D' ≤ μ :=
      calc #D' ≤ #((i : A) × Hit i) := Cardinal.mk_le_of_surjective hsurj
        _ = Cardinal.sum (fun i : A ↦ #(Hit i)) := Cardinal.mk_sigma _
        _ ≤ Cardinal.sum (fun _ : A ↦ (ℵ₀ : Cardinal.{u})) :=
            Cardinal.sum_le_sum _ _ fun i ↦
              Cardinal.le_aleph0_iff_set_countable.2 (hHit_fin i).countable
        _ = #A * ℵ₀ := by simp only [sum_const, lift_eq_id, id_eq]
        _ ≤ μ * μ := mul_le_mul' (le_max_left _ _) hμinf
        _ = μ := Cardinal.mul_eq_self hμinf
    exact (Order.lt_succ μ).not_ge (hD'card ▸ hle')
  let B : Set ι := ⋃ d ∈ D, {i : ι | d.val ∈ U i}
  refine ⟨B, fun x hxF ↦ ?_, ?_⟩
  · by_contra hxnot
    have hno : ∀ i : ι, x ∈ U i → Disjoint (Subtype.val ⁻¹' U i : Set F) D := fun i hxi ↦ by
      rw [disjoint_left]
      intro d hdU hdD
      exact hxnot (mem_iUnion₂.2 ⟨i, mem_iUnion₂.2 ⟨d, hdD, hdU⟩, hxi⟩)
    have hins : insert ⟨x, hxF⟩ D ∈ Pfam := by
      intro i a ha b hb
      rcases ha.2 with rfl | haD
      · rcases hb.2 with rfl | hbD
        · rfl
        · exact (disjoint_left.1 (hno i ha.1) hb.1 hbD).elim
      · rcases hb.2 with rfl | hbD
        · exact (disjoint_left.1 (hno i hb.1) ha.1 haD).elim
        · exact hDP i ⟨ha.1, haD⟩ ⟨hb.1, hbD⟩
    have hxD : (⟨x, hxF⟩ : F) ∈ D := (hDmax hins (subset_insert _ D)) (mem_insert _ D)
    obtain ⟨i, hxi⟩ := mem_iUnion.1 (hUcov.symm ▸ mem_univ x)
    exact hxnot (mem_iUnion₂.2 ⟨i, mem_iUnion₂.2 ⟨⟨x, hxF⟩, hxD, hxi⟩, hxi⟩)
  · have hBeq : B = ⋃ d : D, {i : ι | d.val.val ∈ U i} := by ext i; simp only [iUnion_coe_set,
      mem_iUnion, mem_ofPred_eq, exists_prop, exists_and_right, B]
    rw [hBeq]
    calc #(⋃ d : D, {i : ι | d.val.val ∈ U i} : Set ι)
        ≤ Cardinal.sum (fun d : D ↦ #({i : ι | d.val.val ∈ U i} : Set ι)) :=
          Cardinal.mk_iUnion_le_sum_mk
      _ ≤ Cardinal.sum (fun _ : D ↦ (ℵ₀ : Cardinal.{u})) :=
          Cardinal.sum_le_sum _ _ fun d ↦
            Cardinal.le_aleph0_iff_set_countable.2 (hUpc d.val.val)
      _ = #D * ℵ₀ := by simp only [sum_const, lift_eq_id, id_eq]
      _ ≤ μ * μ := mul_le_mul' hDle hμinf
      _ = μ := Cardinal.mul_eq_self hμinf

/-- Helper: any closed paracompact subset covered by compact-closure open sets admits a discrete
partition into clopen-in-`F` pieces each covered by countably many members of `U`. -/
private lemma closed_paracompact_discrete_partition_wf
    {X : Type u} [TopologicalSpace X]
    {ι : Type u} {U : ι → Set X}
    (hUo : ∀ i, IsOpen (U i))
    (hUcomp : ∀ i, IsCompact (closure (U i)))
    (hUcov : (⋃ i, U i) = Set.univ)
    {C : Set ι} {F : Set X} (hFc : IsClosed F) (hFC : F ⊆ ⋃ i ∈ C, U i)
    [ParacompactSpace F] :
    ∃ Pset : Set (Set X),
      (∀ P ∈ Pset, P ⊆ F ∧ IsClosed P ∧ ∃ W : Set X, IsOpen W ∧ P = W ∩ F) ∧
      (⋃₀ Pset = F) ∧
      (∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ {P : Pset | (P.val ∩ W).Nonempty}.Subsingleton) ∧
      (∀ P ∈ Pset, ∃ cov : Set ι, cov.Countable ∧ P ⊆ ⋃ i ∈ cov, U i) := by
  classical
  let UF : C → Set F := fun i ↦ Subtype.val ⁻¹' U i.val
  have hUFo : ∀ i, IsOpen (UF i) := fun i ↦ (hUo i.val).preimage continuous_subtypeVal
  have hUFc : ∀ i, IsCompact (closure (UF i)) := fun i ↦ by
    have hcl : IsClosed (Subtype.val '' closure (UF i)) :=
      hFc.isClosedEmbedding_subtypeVal.isClosedMap _ isClosed_closure
    exact hFc.isClosedEmbedding_subtypeVal.isInducing.isCompact_iff.2
      ((hUcomp i.val).of_isClosed_subset hcl
        ((image_closure_subset_closure_image continuous_subtypeVal).trans
          (closure_mono (image_preimage_subset _ _))))
  have hUFcov : (⋃ i : C, UF i) = Set.univ := by
    ext ⟨x, hxF⟩
    simp only [UF, mem_iUnion, mem_preimage, mem_univ, iff_true]
    obtain ⟨i, hiC, hxi⟩ := mem_iUnion₂.1 (hFC hxF)
    exact ⟨⟨i, hiC⟩, hxi⟩
  obtain ⟨A, Q, Ksub, hQclopen, _, hQdisj, hQcov, hKcomp, hKcov⟩ :=
    clopen_sigmaCompact_partition_of_paracompact hUFo hUFc hUFcov
  let P (a : A) : Set X := Subtype.val '' Q a
  let Pset : Set (Set X) := range P
  refine ⟨Pset, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨a, rfl⟩
    obtain ⟨W, hWo, hWeq⟩ := isOpen_induced_iff.1 (hQclopen a).isOpen
    refine ⟨Subtype.coe_image_subset F _,
      hFc.isClosedEmbedding_subtypeVal.isClosedMap _ (hQclopen a).isClosed, W, hWo, ?_⟩
    ext x
    constructor
    · rintro ⟨⟨y, hyF⟩, hyQ, rfl⟩
      have hyW : (⟨y, hyF⟩ : F) ∈ Subtype.val ⁻¹' W := hWeq.symm ▸ hyQ
      exact ⟨hyW, hyF⟩
    · rintro ⟨hxW, hxF⟩
      exact ⟨⟨x, hxF⟩, hWeq ▸ hxW, rfl⟩
  · rw [sUnion_range, ← image_iUnion, hQcov, image_univ, Subtype.range_val]
  · intro x
    by_cases hxF : x ∈ F
    · obtain ⟨a₀, ha₀⟩ := mem_iUnion.1 (hQcov.symm ▸ mem_univ (⟨x, hxF⟩ : F))
      obtain ⟨W, hWo, hWeq⟩ := isOpen_induced_iff.1 (hQclopen a₀).isOpen
      have hxW : x ∈ W := by
        have : (⟨x, hxF⟩ : F) ∈ Subtype.val ⁻¹' W := hWeq.symm ▸ ha₀; exact this
      refine ⟨W, hWo, hxW, ?_⟩
      rintro ⟨_, a₁, rfl⟩ ⟨_, ⟨z₁, hz₁Q, rfl⟩, hz₁W⟩ ⟨_, a₂, rfl⟩ ⟨_, ⟨z₂, hz₂Q, rfl⟩, hz₂W⟩
      have heq1 : a₁ = a₀ := by_contra fun h ↦ disjoint_left.1 (hQdisj h) hz₁Q (hWeq ▸ hz₁W)
      have heq2 : a₂ = a₀ := by_contra fun h ↦ disjoint_left.1 (hQdisj h) hz₂Q (hWeq ▸ hz₂W)
      exact Subtype.ext (by rw [heq1, heq2])
    · exact ⟨Fᶜ, hFc.isOpen_compl, hxF,
        fun ⟨_, _, rfl⟩ ⟨_, ⟨z, _, rfl⟩, hzc⟩ _ _ ↦ (hzc z.property).elim⟩
  · rintro _ ⟨a, rfl⟩
    have hfin : ∀ m : ℕ, ∃ t : Finset ι, Subtype.val '' Ksub a m ⊆ ⋃ i ∈ t, U i := fun m ↦
      ((hKcomp a m).image continuous_subtypeVal).elim_finite_subcover U hUo
        fun _ _ ↦ hUcov.symm ▸ mem_univ _
    choose t ht using hfin
    refine ⟨⋃ m : ℕ, (t m : Set ι), countable_iUnion fun m ↦ (t m).countable_toSet, ?_⟩
    rintro _ ⟨y, hyQ, rfl⟩
    obtain ⟨m, hym⟩ := mem_iUnion.1 ((hKcov a).symm ▸ hyQ)
    obtain ⟨i, hit, hyi⟩ := mem_iUnion₂.1 (ht m ⟨y, hym, rfl⟩)
    exact mem_iUnion₂.2 ⟨i, mem_iUnion.2 ⟨m, hit⟩, hyi⟩

/-- Helper: cofinal monotone decomposition of a set `B : Set ι` of singular cardinality `≤ κ`. -/
private lemma singular_cofinal_decomp_subset
    {κ : Cardinal.{u}} (hκinf : ℵ₀ < κ) (hsing : κ.IsSingular)
    {ι : Type u} {B : Set ι} (hB : #B ≤ κ) :
    ∃ (B₀ : κ.ord.cof.ord.ToType → Set ι) (μ : κ.ord.cof.ord.ToType → Cardinal.{u}),
      (⋃ ξ, B₀ ξ) = B ∧
      (∀ ξ, κ.ord.cof ≤ μ ξ) ∧
      (∀ ξ, ℵ₀ ≤ μ ξ) ∧
      (∀ ξ, μ ξ < κ) ∧
      Monotone μ ∧
      (∀ ξ, #(B₀ ξ) ≤ μ ξ) := by
  classical
  let lam : Cardinal.{u} := κ.ord.cof
  have hlam_lt : lam < κ := hsing.cof_ord_lt
  have hlimκ : Order.IsSuccLimit κ.ord := Cardinal.isSuccLimit_ord hκinf.le
  have hlam_inf : ℵ₀ ≤ lam := (Cardinal.isRegular_cof hlimκ).aleph0_le
  let J := lam.ord.ToType
  have hJcard : #J = lam := by rw [Cardinal.mk_toType, Cardinal.card_ord]
  let Iκ := κ.ord.ToType
  have hIκcard : #Iκ = κ := by rw [Cardinal.mk_toType, Cardinal.card_ord]
  have hIκ_cof : Order.cof Iκ = lam := Ordinal.cof_toType κ.ord
  obtain ⟨S₀, hS₀cof, hS₀card⟩ := Order.exists_cof_eq Iκ
  have hS₀_le_J : #S₀ ≤ #J := by rw [hS₀card, hIκ_cof, hJcard]
  have hS₀ne : S₀.Nonempty := by
    have : Nonempty Iκ := ⟨Ordinal.ToType.mk ⟨0, hlimκ.bot_lt⟩⟩
    obtain ⟨a, ha, _⟩ := hS₀cof (Classical.arbitrary Iκ)
    exact ⟨a, ha⟩
  have : Nonempty S₀ := hS₀ne.to_subtype
  obtain ⟨eS⟩ := (Cardinal.le_def _ _).1 hS₀_le_J
  let f₀ : J → S₀ := Function.invFun eS
  have hf₀surj : Surjective f₀ := fun y ↦ ⟨eS y, Function.leftInverse_invFun eS.injective y⟩
  let f : J → Iκ := fun ξ ↦ (f₀ ξ).val
  have : NoMaxOrder Iκ := noMaxOrder_ord_toType_wf hκinf.le
  have hf_cof : ∀ α : Iκ, ∃ ξ : J, α ≤ f ξ := fun α ↦ by
    obtain ⟨β, hβS₀, hαβ⟩ := hS₀cof α
    obtain ⟨ξ, hξ⟩ := hf₀surj ⟨β, hβS₀⟩
    exact ⟨ξ, by simpa [f, hξ] using hαβ⟩
  have hbdd_init : ∀ ξ : J, BddAbove (f '' Iic ξ) := fun ξ ↦ by
    by_contra hnb
    rw [← not_isCofinal_iff_bddAbove, not_not] at hnb
    have hle : Order.cof Iκ ≤ #(f '' Iic ξ) := Order.cof_le hnb
    rw [hIκ_cof] at hle
    exact (Cardinal.mk_image_le.trans_lt (mk_Iic_ord_lt_wf hlam_inf ξ)).not_ge hle
  let g (ξ : J) : Iκ := wellFounded_lt.min (upperBounds (f '' Iic ξ)) (hbdd_init ξ)
  have hg_ub (ξ : J) : g ξ ∈ upperBounds (f '' Iic ξ) :=
    wellFounded_lt.min_mem (upperBounds (f '' Iic ξ)) (hbdd_init ξ)
  have hg_mono : Monotone g := fun ξ₁ ξ₂ h ↦
    le_of_not_gt (wellFounded_lt.not_lt_min (upperBounds (f '' Iic ξ₁))
      fun _ ⟨η, hη, hfeq⟩ ↦ hfeq ▸ hg_ub ξ₂ ⟨η, le_trans hη h, rfl⟩)
  have hg_cof : ∀ α : Iκ, ∃ ξ : J, α < g ξ := fun α ↦ by
    obtain ⟨α', hαlt⟩ := exists_gt α
    obtain ⟨ξ, hξ⟩ := hf_cof α'
    exact ⟨ξ, lt_of_lt_of_le (lt_of_lt_of_le hαlt hξ) (hg_ub ξ ⟨ξ, mem_Iic.2 le_rfl, rfl⟩)⟩
  obtain ⟨e⟩ := (Cardinal.le_def _ _).1 (hIκcard ▸ hB : #B ≤ #Iκ)
  let B₀ (ξ : J) : Set ι := Subtype.val '' {i : B | e i < g ξ}
  let μ (ξ : J) : Cardinal.{u} := max lam #(Iio (g ξ) : Set Iκ)
  refine ⟨B₀, μ, ?_, fun _ ↦ le_max_left _ _,
    fun ξ ↦ hlam_inf.trans (le_max_left _ _), fun ξ ↦ max_lt hlam_lt (mk_Iio_ord_lt_wf (g ξ)),
    fun ξ₁ ξ₂ h ↦ max_le_max_left lam (Cardinal.mk_le_mk_of_subset (Iio_subset_Iio (hg_mono h))),
    fun ξ ↦ ?_⟩
  · ext i
    simp only [B₀, mem_iUnion, mem_image, mem_ofPred_eq, Subtype.exists, exists_and_right,
      exists_eq_right]
    constructor
    · rintro ⟨_, hiB, _⟩; exact hiB
    · intro hiB
      obtain ⟨ξ, hξ⟩ := hg_cof (e ⟨i, hiB⟩)
      exact ⟨ξ, hiB, hξ⟩
  · have hsub : e '' {i : B | e i < g ξ} ⊆ Iio (g ξ) := by rintro _ ⟨i, hi, rfl⟩; exact hi
    calc #(B₀ ξ) = #({i : B | e i < g ξ} : Set B) :=
          Cardinal.mk_image_eq Subtype.val_injective
      _ = #(e '' {i : B | e i < g ξ}) := (Cardinal.mk_image_eq_of_injOn _ _ e.injective.injOn).symm
      _ ≤ #(Iio (g ξ) : Set Iκ) := Cardinal.mk_le_mk_of_subset hsub
      _ ≤ μ ξ := le_max_right _ _

/-- Helper: cardinality bound for one absorption stage in Shelah's singular compactness step. -/
private lemma singular_nextStage_card_wf
    {lam : Cardinal.{u}} {X : Type u} [TopologicalSpace X] {ι : Type u} {U : ι → Set X}
    (hUcomp : ∀ i, IsCompact (closure (U i)))
    {μ : lam.ord.ToType → Cardinal.{u}}
    (hμ_ge_lam : ∀ ξ, lam ≤ μ ξ) (hμ_inf : ∀ ξ, ℵ₀ ≤ μ ξ) (hμ_mono : Monotone μ)
    {clCov : Set ι → Set ι}
    {n : ℕ} {cur : lam.ord.ToType → Set ι} (hcur : ∀ ξ, #(cur ξ) ≤ μ ξ)
    (hclCov_sub : ∀ ξ, closure (⋃ i ∈ cur ξ, U i) ⊆ ⋃ i ∈ clCov (cur ξ), U i)
    (hclCov_card : ∀ ξ, #(clCov (cur ξ)) ≤ max #(cur ξ) ℵ₀)
    {mkP : Fin (n + 1) → lam.ord.ToType → Set (Set X)}
    (hmkP_disc : ∀ m ζ (x : X), ∃ W : Set X, IsOpen W ∧ x ∈ W ∧
      {P : mkP m ζ | (P.val ∩ W).Nonempty}.Subsingleton)
    {covOf : Fin (n + 1) → lam.ord.ToType → Set X → Set ι}
    (hcovOf_cnt : ∀ m ζ P, (covOf m ζ P).Countable) (ξ : lam.ord.ToType) :
    #(cur ξ ∪ clCov (cur ξ) ∪ (⋃ η ∈ Iio ξ, cur η) ∪
      ⋃ (m : Fin (n + 1)) (ζ : lam.ord.ToType),
        ⋃ P ∈ {P ∈ mkP m ζ | (P ∩ closure (⋃ i ∈ cur ξ, U i)).Nonempty},
          covOf m ζ P : Set ι) ≤ μ ξ := by
  classical
  let J := lam.ord.ToType
  have hJcard : #J = lam := by rw [Cardinal.mk_toType, Cardinal.card_ord]
  have hμinf' : (ℵ₀ : Cardinal.{u}) ≤ μ ξ := hμ_inf ξ
  have h1 : #(cur ξ) ≤ μ ξ := hcur ξ
  have h2 : #(clCov (cur ξ)) ≤ μ ξ := (hclCov_card ξ).trans (max_le h1 hμinf')
  have h3 : #(⋃ η ∈ Iio ξ, cur η : Set ι) ≤ μ ξ := by
    have hEq : (⋃ η ∈ Iio ξ, cur η) = ⋃ η : Iio ξ, cur η.val := by ext i; simp only [mem_Iio,
        mem_iUnion, exists_prop, iUnion_coe_set]
    rw [hEq]
    calc #(⋃ η : Iio ξ, cur η.val : Set ι)
        ≤ Cardinal.sum (fun η : Iio ξ ↦ #(cur η.val)) := Cardinal.mk_iUnion_le_sum_mk
      _ ≤ Cardinal.sum (fun _ : Iio ξ ↦ μ ξ) :=
          Cardinal.sum_le_sum _ _ fun η ↦ (hcur η.val).trans (hμ_mono η.property.le)
      _ = #(Iio ξ : Set J) * μ ξ := by simp only [sum_const, lift_eq_id, id_eq]
      _ ≤ μ ξ * μ ξ := mul_le_mul' ((mk_Iio_ord_lt_wf ξ).le.trans (hμ_ge_lam ξ)) le_rfl
      _ = μ ξ := Cardinal.mul_eq_self hμinf'
  let Hit (m : Fin (n + 1)) (ζ : J) : Set (Set X) :=
    {P ∈ mkP m ζ | (P ∩ closure (⋃ i ∈ cur ξ, U i)).Nonempty}
  have hHit_le : ∀ (m : Fin (n + 1)) (ζ : J), #(Hit m ζ) ≤ μ ξ := fun m ζ ↦ by
    let Pset := mkP m ζ
    have hPlf : LocallyFinite (fun P : Pset ↦ P.val) := fun x ↦ by
      obtain ⟨W, hWo, hxW, hsub⟩ := hmkP_disc m ζ x
      exact ⟨W, hWo.mem_nhds hxW, hsub.finite⟩
    have hsub : (Subtype.val ⁻¹' Hit m ζ : Set Pset) ⊆
        ⋃ i : clCov (cur ξ), {P : Pset | (closure (U i.val) ∩ P.val).Nonempty} := by
      rintro P ⟨_, x, hxP, hxF⟩
      obtain ⟨i, hiC, hxi⟩ := mem_iUnion₂.1 (hclCov_sub ξ hxF)
      exact mem_iUnion.2 ⟨⟨i, hiC⟩, x, subset_closure hxi, hxP⟩
    have hEqH : #(Hit m ζ) = #(Subtype.val ⁻¹' Hit m ζ : Set Pset) :=
      Cardinal.mk_congr
        { toFun := fun ⟨P, hP⟩ ↦ ⟨⟨P, hP.1⟩, hP⟩
          invFun := fun ⟨P, hP⟩ ↦ ⟨P.val, hP⟩
          left_inv := fun _ ↦ rfl
          right_inv := fun _ ↦ rfl }
    rw [hEqH]
    calc #(Subtype.val ⁻¹' Hit m ζ : Set Pset)
        ≤ #(⋃ i : clCov (cur ξ),
            {P : Pset | (closure (U i.val) ∩ P.val).Nonempty} : Set Pset) :=
          Cardinal.mk_le_mk_of_subset hsub
      _ ≤ Cardinal.sum (fun i : clCov (cur ξ) ↦
            #({P : Pset | (closure (U i.val) ∩ P.val).Nonempty} : Set Pset)) :=
          Cardinal.mk_iUnion_le_sum_mk
      _ ≤ Cardinal.sum (fun _ : clCov (cur ξ) ↦ (ℵ₀ : Cardinal.{u})) :=
          Cardinal.sum_le_sum _ _ fun i ↦ Cardinal.le_aleph0_iff_set_countable.2
            (locallyFinite_finite_inter_compact_wf hPlf (hUcomp i.val)).countable
      _ = #(clCov (cur ξ)) * ℵ₀ := by simp only [sum_const, lift_eq_id, id_eq]
      _ ≤ μ ξ * μ ξ := mul_le_mul' h2 hμinf'
      _ = μ ξ := Cardinal.mul_eq_self hμinf'
  have hpiece : ∀ (m : Fin (n + 1)) (ζ : J),
      #(⋃ P ∈ Hit m ζ, covOf m ζ P : Set ι) ≤ μ ξ := fun m ζ ↦ by
    have hEq : (⋃ P ∈ Hit m ζ, covOf m ζ P) = ⋃ P : Hit m ζ, covOf m ζ P.val := by ext i; simp
    rw [hEq]
    calc #(⋃ P : Hit m ζ, covOf m ζ P.val : Set ι)
        ≤ Cardinal.sum (fun P : Hit m ζ ↦ #(covOf m ζ P.val)) := Cardinal.mk_iUnion_le_sum_mk
      _ ≤ Cardinal.sum (fun _ : Hit m ζ ↦ (ℵ₀ : Cardinal.{u})) :=
          Cardinal.sum_le_sum _ _ fun P ↦
            Cardinal.le_aleph0_iff_set_countable.2 (hcovOf_cnt m ζ P.val)
      _ = #(Hit m ζ) * ℵ₀ := by simp only [sum_const, lift_eq_id, id_eq]
      _ ≤ μ ξ * μ ξ := mul_le_mul' (hHit_le m ζ) hμinf'
      _ = μ ξ := Cardinal.mul_eq_self hμinf'
  have hpair : #(ULift.{u} (Fin (n + 1)) × J) ≤ μ ξ := by
    rw [Cardinal.mk_prod, Cardinal.mk_uLift, Cardinal.lift_id, Cardinal.lift_id, hJcard]
    have hfin : #(Fin (n + 1)) ≤ (ℵ₀ : Cardinal.{0}) := Cardinal.mk_le_aleph0
    calc Cardinal.lift.{u, 0} #(Fin (n + 1)) * lam
        ≤ (ℵ₀ : Cardinal.{u}) * lam := by
          rw [← Cardinal.lift_aleph0.{u, 0}]
          exact mul_le_mul' (Cardinal.lift_le.2 hfin) le_rfl
      _ ≤ μ ξ * μ ξ := mul_le_mul' hμinf' (hμ_ge_lam ξ)
      _ = μ ξ := Cardinal.mul_eq_self hμinf'
  have h4 : #(⋃ (m : Fin (n + 1)) (ζ : J), ⋃ P ∈ Hit m ζ, covOf m ζ P : Set ι) ≤ μ ξ := by
    have hEqAll : (⋃ (m : Fin (n + 1)) (ζ : J), ⋃ P ∈ Hit m ζ, covOf m ζ P) =
        ⋃ p : ULift.{u} (Fin (n + 1)) × J, ⋃ P ∈ Hit p.1.down p.2, covOf p.1.down p.2 P := by
      ext i; simp only [mem_iUnion, exists_prop, Prod.exists, ULift.exists]
    rw [hEqAll]
    calc #(⋃ p : ULift.{u} (Fin (n + 1)) × J,
            ⋃ P ∈ Hit p.1.down p.2, covOf p.1.down p.2 P : Set ι)
        ≤ Cardinal.sum (fun p : ULift.{u} (Fin (n + 1)) × J ↦
            #(⋃ P ∈ Hit p.1.down p.2, covOf p.1.down p.2 P : Set ι)) :=
          Cardinal.mk_iUnion_le_sum_mk
      _ ≤ Cardinal.sum (fun _ : ULift.{u} (Fin (n + 1)) × J ↦ μ ξ) :=
          Cardinal.sum_le_sum _ _ fun p ↦ hpiece p.1.down p.2
      _ = #(ULift.{u} (Fin (n + 1)) × J) * μ ξ := by simp only [sum_const, lift_eq_id, mk_prod,
          mk_fintype, Fintype.card_ulift, Fintype.card_fin, Nat.cast_add, Nat.cast_one, id_eq]
      _ ≤ μ ξ * μ ξ := mul_le_mul' hpair le_rfl
      _ = μ ξ := Cardinal.mul_eq_self hμinf'
  calc #(cur ξ ∪ clCov (cur ξ) ∪ (⋃ η ∈ Iio ξ, cur η) ∪
        ⋃ (m : Fin (n + 1)) (ζ : J), ⋃ P ∈ Hit m ζ, covOf m ζ P : Set ι)
      ≤ #(cur ξ ∪ clCov (cur ξ) ∪ ⋃ η ∈ Iio ξ, cur η : Set ι) +
        #(⋃ (m : Fin (n + 1)) (ζ : J), ⋃ P ∈ Hit m ζ, covOf m ζ P : Set ι) :=
        Cardinal.mk_union_le _ _
    _ ≤ ((#(cur ξ) + #(clCov (cur ξ))) + #(⋃ η ∈ Iio ξ, cur η : Set ι)) + μ ξ :=
        add_le_add ((Cardinal.mk_union_le _ _).trans
          (add_le_add (Cardinal.mk_union_le _ _) le_rfl)) h4
    _ ≤ ((μ ξ + μ ξ) + μ ξ) + μ ξ := add_le_add (add_le_add (add_le_add h1 h2) h3) le_rfl
    _ = μ ξ := by simp only [Cardinal.add_eq_self hμinf']

/-- Helper: every cardinal strictly below a singular cardinal has its successor still below it. -/
private lemma succ_lt_of_isSingular {κ ρ : Cardinal.{u}} (hκinf : ℵ₀ < κ) (hsing : κ.IsSingular)
    (hρ : ρ < κ) : Order.succ ρ < κ := by
  refine lt_of_le_of_ne (Order.succ_le_of_lt hρ) fun hEq ↦ ?_
  have hreg' : (Order.succ ρ).IsRegular := by
    by_cases hinf : ℵ₀ ≤ ρ
    · exact Cardinal.isRegular_succ hinf
    · exact (hκinf.not_ge (hEq ▸ Order.succ_le_of_lt (lt_of_not_ge hinf))).elim
  exact hsing.cof_ord_lt.ne (hEq ▸ hreg'.cof_ord)

/-- **Shelah singular compactness for open unions (ZFC)**:
for any singular cardinal `κ` and any subset `B : Set ι` with `#B ≤ κ`, assuming `< κ`-CWN for
compact sets and paracompactness of closed subspaces covered by `< κ` members of `U`, there is an
open superset `Y = ⋃ ξ, Q ξ ⊇ ⋃ i ∈ B, U i` partitioned into pairwise disjoint open subsets `Q ξ`
(`ξ < cof κ`) each covered by `< κ` members of `U` and relatively closed in `Y`. -/
private theorem singular_open_partition_of_lt
    {κ : Cardinal.{u}} (hκinf : ℵ₀ < κ) (hsing : κ.IsSingular)
    {X : Type u} [TopologicalSpace X] [NormalSpace X] [T2Space X]
    {ι : Type u} {U : ι → Set X}
    (hUo : ∀ i, IsOpen (U i))
    (hUcomp : ∀ i, IsCompact (closure (U i)))
    (hUpc : ∀ x : X, {i : ι | x ∈ U i}.Countable)
    (hUcov : (⋃ i, U i) = Set.univ)
    (hCWN_lt : ∀ (μ : Type u), #μ < κ →
      ∀ (K : μ → Set X), (∀ a, IsCompact (K a)) →
        (∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ {a : μ | (K a ∩ W).Nonempty}.Subsingleton) →
        ∃ O : μ → Set X, (∀ a, IsOpen (O a)) ∧ (∀ a, K a ⊆ O a) ∧
          Pairwise fun a b ↦ Disjoint (O a) (O b))
    (hPara_lt : ∀ (F : Set X), IsClosed F →
      ∀ (C : Set ι), #C < κ → F ⊆ (⋃ i ∈ C, U i) → ParacompactSpace F)
    {B : Set ι} (hB : #B ≤ κ) :
    ∃ (Q : κ.ord.cof.ord.ToType → Set X) (Aall : κ.ord.cof.ord.ToType → Set ι),
      (∀ ξ, IsOpen (Q ξ)) ∧
      (∀ ξ, #(Aall ξ) < κ) ∧
      (∀ ξ, Q ξ ⊆ ⋃ i ∈ Aall ξ, U i) ∧
      (Pairwise fun ξ₁ ξ₂ ↦ Disjoint (Q ξ₁) (Q ξ₂)) ∧
      ((⋃ i ∈ B, U i) ⊆ ⋃ ξ, Q ξ) ∧
      (∀ ξ, (⋃ η, Q η) ∩ closure (Q ξ) ⊆ Q ξ) := by
  classical
  let lam : Cardinal.{u} := κ.ord.cof
  let J := lam.ord.ToType
  obtain ⟨B₀, μ, hB₀_cov, hμ_ge_lam, hμ_inf, hμ_lt, hμ_mono, hB₀_card⟩ :=
    singular_cofinal_decomp_subset hκinf hsing hB
  have hcl_ex : ∀ S : Set ι, #S < κ →
      ∃ C : Set ι, closure (⋃ i ∈ S, U i) ⊆ ⋃ i ∈ C, U i ∧ #C ≤ max #S ℵ₀ := fun S hS ↦
    normal_metalindelof_closure_cover_le_of_cwn_succ hUo hUcomp hUpc hUcov
      fun α hα K hKc hKdisc ↦
        hCWN_lt α (hα.trans_lt (succ_lt_of_isSingular hκinf hsing (max_lt hS hκinf))) K hKc hKdisc
  let clCov (S : Set ι) : Set ι := if h : #S < κ then (hcl_ex S h).choose else ∅
  have hclCov_sub (S : Set ι) (h : #S < κ) : closure (⋃ i ∈ S, U i) ⊆ ⋃ i ∈ clCov S, U i := by
    simp only [clCov, h, ↓reduceDIte]; exact (hcl_ex S h).choose_spec.1
  have hclCov_card (S : Set ι) (h : #S < κ) : #(clCov S) ≤ max #S ℵ₀ := by
    simp only [clCov, h, ↓reduceDIte]; exact (hcl_ex S h).choose_spec.2
  let Stage : Type u := {f : J → Set ι // ∀ ξ : J, #(f ξ) ≤ μ ξ}
  have hpart_ex : ∀ (st : Stage) (ξ : J),
      ∃ Pset : Set (Set X),
        (∀ P ∈ Pset, P ⊆ closure (⋃ i ∈ st.val ξ, U i) ∧ IsClosed P ∧
          ∃ W : Set X, IsOpen W ∧ P = W ∩ closure (⋃ i ∈ st.val ξ, U i)) ∧
        (⋃₀ Pset = closure (⋃ i ∈ st.val ξ, U i)) ∧
        (∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ {P : Pset | (P.val ∩ W).Nonempty}.Subsingleton) ∧
        (∀ P ∈ Pset, ∃ cov : Set ι, cov.Countable ∧ P ⊆ ⋃ i ∈ cov, U i) := fun st ξ ↦ by
    have hstlt : #(st.val ξ) < κ := (st.property ξ).trans_lt (hμ_lt ξ)
    have hC : #(clCov (st.val ξ)) < κ := (hclCov_card _ hstlt).trans_lt (max_lt hstlt hκinf)
    have : ParacompactSpace (closure (⋃ i ∈ st.val ξ, U i)) :=
      hPara_lt _ isClosed_closure _ hC (hclCov_sub _ hstlt)
    exact closed_paracompact_discrete_partition_wf hUo hUcomp hUcov isClosed_closure
      (hclCov_sub _ hstlt)
  let mkPart (st : Stage) (ξ : J) : Set (Set X) := Classical.choose (hpart_ex st ξ)
  have hmkPart_spec (st : Stage) (ξ : J) := Classical.choose_spec (hpart_ex st ξ)
  let covOf (st : Stage) (ζ : J) (P : Set X) : Set ι :=
    if h : P ∈ mkPart st ζ then Classical.choose ((hmkPart_spec st ζ).2.2.2 P h) else ∅
  have hcovOf_cnt (st : Stage) (ζ : J) (P : Set X) : (covOf st ζ P).Countable := by
    dsimp only [covOf]; split_ifs with h
    · exact (Classical.choose_spec ((hmkPart_spec st ζ).2.2.2 P h)).1
    · exact countable_empty
  have hcovOf_sub (st : Stage) (ζ : J) {P : Set X} (hP : P ∈ mkPart st ζ) :
      P ⊆ ⋃ i ∈ covOf st ζ P, U i := by
    simp only [covOf, hP, ↓reduceDIte]
    exact (Classical.choose_spec ((hmkPart_spec st ζ).2.2.2 P hP)).2
  let Hist (n : ℕ) : Type u := Fin (n + 1) → Stage
  let initHist : Hist 0 := fun _ ↦ ⟨B₀, hB₀_card⟩
  let nextStage : ∀ (n : ℕ), Hist n → Stage := fun n hist ↦
    ⟨fun ξ ↦ (hist (Fin.last n)).val ξ ∪ clCov ((hist (Fin.last n)).val ξ) ∪
        (⋃ η ∈ Iio ξ, (hist (Fin.last n)).val η) ∪
        ⋃ (m : Fin (n + 1)) (ζ : J),
          ⋃ P ∈ {P ∈ mkPart (hist m) ζ |
              (P ∩ closure (⋃ i ∈ (hist (Fin.last n)).val ξ, U i)).Nonempty},
            covOf (hist m) ζ P,
      fun ξ ↦ singular_nextStage_card_wf hUcomp hμ_ge_lam hμ_inf hμ_mono
        (hist (Fin.last n)).property
        (fun η ↦ hclCov_sub _ (((hist (Fin.last n)).property η).trans_lt (hμ_lt η)))
        (fun η ↦ hclCov_card _ (((hist (Fin.last n)).property η).trans_lt (hμ_lt η)))
        (fun m ζ ↦ (hmkPart_spec (hist m) ζ).2.2.1)
        (fun m ζ P ↦ hcovOf_cnt (hist m) ζ P) ξ⟩
  let build : ∀ n : ℕ, Hist n := Nat.rec initHist fun n hist ↦
    Fin.snoc (α := fun _ ↦ Stage) hist (nextStage n hist)
  let st (n : ℕ) : Stage := build n (Fin.last n)
  have hst_succ (n : ℕ) : st (n + 1) = nextStage n (build n) :=
    Fin.snoc_last (α := fun _ ↦ Stage) (nextStage n (build n)) (build n)
  have hbuild_eq : ∀ (n : ℕ) (m : Fin (n + 1)), build n m = st m.val := by
    intro n; induction n with
    | zero => intro m; cases Fin.eq_zero m; rfl
    | succ n ih =>
      intro m; refine Fin.lastCases rfl (fun m' ↦ ?_) m
      change Fin.snoc (α := fun _ ↦ Stage) (build n) (nextStage n (build n)) m'.castSucc = st m'.val
      rw [Fin.snoc_castSucc (α := fun _ ↦ Stage)]; exact ih m'
  have hst_mono (ξ : J) : Monotone fun n : ℕ ↦ (st n).val ξ :=
    monotone_nat_of_le_succ fun n ↦ by
      rw [hst_succ n]; exact subset_union_left.trans (subset_union_left.trans subset_union_left)
  have hst_absorb : ∀ (n m₀ : ℕ) (hm₀ : m₀ ≤ n) (ξ ζ : J) {P : Set X}, P ∈ mkPart (st m₀) ζ →
      (P ∩ closure (⋃ i ∈ (st n).val ξ, U i)).Nonempty →
      covOf (st m₀) ζ P ⊆ (st (n + 1)).val ξ := by
    intro n m₀ hm₀ ξ ζ P hP hne
    let m : Fin (n + 1) := ⟨m₀, Nat.lt_succ_of_le hm₀⟩
    have hmEq : build n m = st m₀ := hbuild_eq n m
    rw [show covOf (st m₀) ζ P = covOf (build n m) ζ P by rw [hmEq], hst_succ n]
    refine subset_trans ?_ subset_union_right
    exact subset_iUnion_of_subset m <| subset_iUnion_of_subset ζ <|
      subset_biUnion_of_mem ⟨hmEq ▸ hP, hne⟩
  let Aall (ξ : J) : Set ι := ⋃ n : ℕ, (st n).val ξ
  have hAall_card (ξ : J) : #(Aall ξ) < κ := by
    have hEq : Aall ξ = ⋃ n : ULift.{u} ℕ, (st n.down).val ξ := by ext i; simp only [mem_iUnion,
        ULift.exists, Aall]
    rw [hEq]
    calc #(⋃ n : ULift.{u} ℕ, (st n.down).val ξ : Set ι)
        ≤ Cardinal.sum (fun n : ULift.{u} ℕ ↦ #((st n.down).val ξ)) := Cardinal.mk_iUnion_le_sum_mk
      _ ≤ Cardinal.sum (fun _ : ULift.{u} ℕ ↦ μ ξ) :=
          Cardinal.sum_le_sum _ _ fun n ↦ (st n.down).property ξ
      _ = ℵ₀ * μ ξ := by simp only [sum_const, lift_eq_id, mk_eq_aleph0, id_eq]
      _ ≤ μ ξ * μ ξ := mul_le_mul' (hμ_inf ξ) le_rfl
      _ = μ ξ := Cardinal.mul_eq_self (hμ_inf ξ)
      _ < κ := hμ_lt ξ
  let H (ξ : J) : Set X := ⋃ i ∈ Aall ξ, U i
  have hHo (ξ : J) : IsOpen (H ξ) := isOpen_biUnion fun i _ ↦ hUo i
  let Y : Set X := ⋃ ξ : J, H ξ
  have hH_union_closed_in_Y (S : Set J) : Y ∩ closure (⋃ ξ ∈ S, H ξ) ⊆ ⋃ ξ ∈ S, H ξ := by
    intro x ⟨hxY, hxcl⟩
    obtain ⟨ζ, hxHζ⟩ := mem_iUnion.1 hxY
    obtain ⟨i₀, hi₀A, hxi₀⟩ := mem_iUnion₂.1 hxHζ
    obtain ⟨m₀, hi₀m⟩ := mem_iUnion.1 hi₀A
    let U₀ : Set X := ⋃ i ∈ (st m₀).val ζ, U i
    have hxU₀ : x ∈ U₀ := mem_iUnion₂.2 ⟨i₀, hi₀m, hxi₀⟩
    obtain ⟨P₀, hP₀mem, hxP₀⟩ :=
      mem_sUnion.1 ((hmkPart_spec (st m₀) ζ).2.1.symm ▸ subset_closure hxU₀)
    obtain ⟨_, _, W, hWo, hP₀eq⟩ := (hmkPart_spec (st m₀) ζ).1 P₀ hP₀mem
    obtain ⟨y, hyPW, hyU⟩ := mem_closure_iff.1 hxcl (W ∩ U₀)
      (hWo.inter (isOpen_biUnion fun i _ ↦ hUo i)) ⟨(hP₀eq ▸ hxP₀).1, hxU₀⟩
    have hyP₀ : y ∈ P₀ := hP₀eq.symm ▸ ⟨hyPW.1, subset_closure hyPW.2⟩
    obtain ⟨ξ, hξS, hyH⟩ := mem_iUnion₂.1 hyU
    obtain ⟨i, hiA, hyi⟩ := mem_iUnion₂.1 hyH
    obtain ⟨n₁, hin₁⟩ := mem_iUnion.1 hiA
    let n : ℕ := max m₀ n₁
    have hsub := hst_absorb n m₀ (le_max_left m₀ n₁) ξ ζ hP₀mem
      ⟨y, hyP₀, subset_closure (mem_iUnion₂.2 ⟨i, hst_mono ξ (le_max_right m₀ n₁) hin₁, hyi⟩)⟩
    obtain ⟨j, hjcov, hxj⟩ := mem_iUnion₂.1 (hcovOf_sub (st m₀) ζ hP₀mem hxP₀)
    exact mem_iUnion₂.2 ⟨ξ, hξS, mem_iUnion₂.2 ⟨j, mem_iUnion.2 ⟨n + 1, hsub hjcov⟩, hxj⟩⟩
  let Q (ξ : J) : Set X := H ξ \ ⋃ η ∈ Iio ξ, H η
  have hQeq (ξ : J) : Q ξ = H ξ \ closure (⋃ η ∈ Iio ξ, H η) := by
    ext x; simp only [Q, Set.mem_sdiff]
    exact ⟨fun ⟨hxH, hxnot⟩ ↦ ⟨hxH, fun hxcl ↦
      hxnot (hH_union_closed_in_Y (Iio ξ) ⟨mem_iUnion.2 ⟨ξ, hxH⟩, hxcl⟩)⟩,
      fun ⟨hxH, hxnot⟩ ↦ ⟨hxH, fun hxU ↦ hxnot (subset_closure hxU)⟩⟩
  have hQo (ξ : J) : IsOpen (Q ξ) := by rw [hQeq ξ]; exact (hHo ξ).sdiff isClosed_closure
  have hQdisj : Pairwise fun ξ₁ ξ₂ : J ↦ Disjoint (Q ξ₁) (Q ξ₂) := fun ξ₁ ξ₂ hne ↦ by
    dsimp only; rw [disjoint_left]; intro x hx₁ hx₂
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · exact hx₂.2 (mem_iUnion₂.2 ⟨ξ₁, hlt, hx₁.1⟩)
    · exact hx₁.2 (mem_iUnion₂.2 ⟨ξ₂, hgt, hx₂.1⟩)
  have hQcov_eq : (⋃ ξ : J, Q ξ) = Y := by
    refine Subset.antisymm (iUnion_subset fun ξ ↦ sdiff_subset.trans (subset_iUnion H ξ))
      fun x hxY ↦ ?_
    have hne : {ξ : J | x ∈ H ξ}.Nonempty := mem_iUnion.1 hxY
    let ξ₀ : J := wellFounded_lt.min _ hne
    refine mem_iUnion.2 ⟨ξ₀, wellFounded_lt.min_mem _ hne, fun hxprev ↦ ?_⟩
    obtain ⟨η, hηlt, hxHη⟩ := mem_iUnion₂.1 hxprev
    exact wellFounded_lt.not_lt_min {ξ : J | x ∈ H ξ} hxHη hηlt
  refine ⟨Q, Aall, hQo, hAall_card, fun ξ ↦ sdiff_subset, hQdisj, ?_, ?_⟩
  · rw [hQcov_eq]; intro x hxB
    obtain ⟨i, hiB, hxi⟩ := mem_iUnion₂.1 hxB
    obtain ⟨ξ, hiξ⟩ := mem_iUnion.1 (hB₀_cov.symm ▸ hiB)
    exact mem_iUnion.2 ⟨ξ, mem_iUnion₂.2 ⟨i, mem_iUnion.2 ⟨0, hiξ⟩, hxi⟩⟩
  · intro ξ x ⟨hxY, hxcl⟩
    rw [hQcov_eq] at hxY
    have hxH : x ∈ H ξ := by
      have h1 : x ∈ ⋃ η ∈ ({ξ} : Set J), H η :=
        hH_union_closed_in_Y {ξ} ⟨hxY, closure_mono (by
          intro y hy; exact mem_iUnion₂.2 ⟨ξ, rfl, hy.1⟩) hxcl⟩
      simpa only [mem_singleton_iff, iUnion_iUnion_eq_left] using h1
    refine ⟨hxH, fun hxprev ↦ ?_⟩
    obtain ⟨η, hηlt, hxHη⟩ := mem_iUnion₂.1 hxprev
    obtain ⟨y, hyHη, hyQξ⟩ := mem_closure_iff.1 hxcl (H η) (hHo η) hxHη
    exact hyQξ.2 (mem_iUnion₂.2 ⟨η, hηlt, hyHη⟩)

/-- **Singular-cardinal CWN step (ZFC)**: for any singular cardinal `κ`, in a normal `T₂` space
with point-countable compact-closure open cover `U`, `< κ`-CWN for compact sets plus paracompactness
of closed subspaces covered by `< κ` members of `U` implies `κ`-CWN for compact sets. -/
private theorem normal_metalindelof_cwnCompact_singular_step
    {κ : Cardinal.{u}} (hκinf : ℵ₀ < κ) (hsing : κ.IsSingular)
    {X : Type u} [TopologicalSpace X] [NormalSpace X] [T2Space X]
    {ι : Type u} {U : ι → Set X}
    (hUo : ∀ i, IsOpen (U i))
    (hUcomp : ∀ i, IsCompact (closure (U i)))
    (hUpc : ∀ x : X, {i : ι | x ∈ U i}.Countable)
    (hUcov : (⋃ i, U i) = Set.univ)
    (hCWN_lt : ∀ (μ : Type u), #μ < κ →
      ∀ (K : μ → Set X), (∀ a, IsCompact (K a)) →
        (∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ {a : μ | (K a ∩ W).Nonempty}.Subsingleton) →
        ∃ O : μ → Set X, (∀ a, IsOpen (O a)) ∧ (∀ a, K a ⊆ O a) ∧
          Pairwise fun a b ↦ Disjoint (O a) (O b))
    (hPara_lt : ∀ (F : Set X), IsClosed F →
      ∀ (C : Set ι), #C < κ → F ⊆ (⋃ i ∈ C, U i) → ParacompactSpace F)
    {α : Type u} (hα : #α ≤ κ)
    {K : α → Set X} (hKc : ∀ a, IsCompact (K a))
    (hKdisc : ∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧
      {a : α | (K a ∩ W).Nonempty}.Subsingleton) :
    ∃ O : α → Set X, (∀ a, IsOpen (O a)) ∧ (∀ a, K a ⊆ O a) ∧
      Pairwise fun a b ↦ Disjoint (O a) (O b) := by
  classical
  have hfin : ∀ a : α, ∃ t : Finset ι, K a ⊆ ⋃ i ∈ t, U i := fun a ↦
    (hKc a).elim_finite_subcover U hUo fun _ _ ↦ hUcov.symm ▸ mem_univ _
  choose t ht using hfin
  let B : Set ι := ⋃ a : α, (t a : Set ι)
  have hBcard : #B ≤ κ := by
    calc #B ≤ Cardinal.sum (fun a : α ↦ #((t a : Set ι))) := Cardinal.mk_iUnion_le_sum_mk
      _ ≤ Cardinal.sum (fun _ : α ↦ (ℵ₀ : Cardinal.{u})) :=
          Cardinal.sum_le_sum _ _ fun a ↦
            Cardinal.le_aleph0_iff_set_countable.2 (t a).countable_toSet
      _ = #α * ℵ₀ := by simp only [sum_const, lift_eq_id, id_eq]
      _ ≤ κ * κ := mul_le_mul' hα hκinf.le
      _ = κ := Cardinal.mul_eq_self hκinf.le
  obtain ⟨Q, Aall, hQo, hAall_card, hQA, hQdisj, hBQ, _⟩ :=
    singular_open_partition_of_lt hκinf hsing hUo hUcomp hUpc hUcov hCWN_lt hPara_lt hBcard
  have hKsubY (a : α) : K a ⊆ ⋃ ξ, Q ξ :=
    (ht a).trans
      ((biUnion_subset_biUnion_left (subset_iUnion (fun a' : α ↦ (t a' : Set ι)) a)).trans hBQ)
  have hKlf : LocallyFinite K := fun x ↦ by
    obtain ⟨W, hWo, hxW, hsub⟩ := hKdisc x
    exact ⟨W, hWo.mem_nhds hxW, hsub.finite⟩
  let J := κ.ord.cof.ord.ToType
  let HitA (ξ : J) : Set α := {a : α | (K a ∩ Q ξ).Nonempty}
  have hHitA_card (ξ : J) : #(HitA ξ) < κ := by
    have hsub : HitA ξ ⊆ ⋃ i : Aall ξ, {a : α | (closure (U i.val) ∩ K a).Nonempty} := by
      rintro a ⟨x, hxK, hxQ⟩
      obtain ⟨i, hiA, hxi⟩ := mem_iUnion₂.1 (hQA ξ hxQ)
      exact mem_iUnion.2 ⟨⟨i, hiA⟩, x, subset_closure hxi, hxK⟩
    calc #(HitA ξ)
        ≤ #(⋃ i : Aall ξ, {a : α | (closure (U i.val) ∩ K a).Nonempty} : Set α) :=
          Cardinal.mk_le_mk_of_subset hsub
      _ ≤ Cardinal.sum (fun i : Aall ξ ↦
            #({a : α | (closure (U i.val) ∩ K a).Nonempty} : Set α)) :=
          Cardinal.mk_iUnion_le_sum_mk
      _ ≤ Cardinal.sum (fun _ : Aall ξ ↦ (ℵ₀ : Cardinal.{u})) :=
          Cardinal.sum_le_sum _ _ fun i ↦ Cardinal.le_aleph0_iff_set_countable.2
            (locallyFinite_finite_inter_compact_wf hKlf (hUcomp i.val)).countable
      _ = #(Aall ξ) * ℵ₀ := by simp only [sum_const, lift_eq_id, id_eq]
      _ < κ := Cardinal.mul_lt_of_lt hκinf.le (hAall_card ξ) hκinf
  have hKinter_comp (ξ : J) (a : α) : IsCompact (K a ∩ Q ξ) := by
    have hEq : K a ∩ Q ξ = K a \ ⋃ (η : J) (_ : η ≠ ξ), Q η := by
      ext x
      simp only [mem_inter_iff, Set.mem_sdiff, mem_iUnion, not_exists]
      refine ⟨fun ⟨hxK, hxQ⟩ ↦ ⟨hxK, fun η hne hxQη ↦ disjoint_left.1 (hQdisj hne) hxQη hxQ⟩,
        fun ⟨hxK, hno⟩ ↦ ⟨hxK, ?_⟩⟩
      obtain ⟨η, hxQη⟩ := mem_iUnion.1 (hKsubY a hxK)
      by_cases hEqη : η = ξ
      · exact hEqη ▸ hxQη
      · exact (hno η hEqη hxQη).elim
    rw [hEq]
    exact (hKc a).diff (isOpen_iUnion fun η ↦ isOpen_iUnion fun _ ↦ hQo η)
  have hPex : ∀ ξ : J, ∃ P : HitA ξ → Set X,
      (∀ a, IsOpen (P a)) ∧ (∀ a, K a.val ∩ Q ξ ⊆ P a) ∧
      Pairwise fun a₁ a₂ ↦ Disjoint (P a₁) (P a₂) := fun ξ ↦
    hCWN_lt (HitA ξ) (hHitA_card ξ) (fun a ↦ K a.val ∩ Q ξ) (fun a ↦ hKinter_comp ξ a.val)
      fun x ↦ by
      obtain ⟨W, hWo, hxW, hsub⟩ := hKdisc x
      refine ⟨W, hWo, hxW, fun a₁ ⟨y₁, hy₁, hy₁W⟩ a₂ ⟨y₂, hy₂, hy₂W⟩ ↦ ?_⟩
      exact Subtype.ext (hsub ⟨y₁, hy₁.1, hy₁W⟩ ⟨y₂, hy₂.1, hy₂W⟩)
  choose P hPo hKP hPdisj using hPex
  refine ⟨fun a ↦ ⋃ (ξ : J) (h : a ∈ HitA ξ), (P ξ ⟨a, h⟩ ∩ Q ξ),
    fun a ↦ isOpen_iUnion fun ξ ↦ isOpen_iUnion fun h ↦ (hPo ξ ⟨a, h⟩).inter (hQo ξ),
    fun a x hxK ↦ ?_, fun a₁ a₂ hne ↦ ?_⟩
  · obtain ⟨ξ, hxQ⟩ := mem_iUnion.1 (hKsubY a hxK)
    have hhit : a ∈ HitA ξ := ⟨x, hxK, hxQ⟩
    exact mem_iUnion₂.2 ⟨ξ, hhit, hKP ξ ⟨a, hhit⟩ ⟨hxK, hxQ⟩, hxQ⟩
  · dsimp only
    rw [disjoint_left]
    intro x hx1 hx2
    obtain ⟨ξ₁, h1, hxP1, hxQ1⟩ := mem_iUnion₂.1 hx1
    obtain ⟨ξ₂, h2, hxP2, hxQ2⟩ := mem_iUnion₂.1 hx2
    have hξeq : ξ₁ = ξ₂ := by
      by_contra hξne
      exact disjoint_left.1 (hQdisj hξne) hxQ1 hxQ2
    subst hξeq
    exact disjoint_left.1 (hPdisj ξ₁ fun h ↦ hne (congrArg Subtype.val h)) hxP1 hxP2

/-- **Singular-cardinal paracompactness step (ZFC)**: for any singular cardinal `κ`, if `X` has
`< κ`-CWN for compact sets and every closed subspace covered by `< κ` members of `U` is
paracompact, then every closed subspace `F` covered by `≤ κ` members of `U` is paracompact. -/
private theorem normal_metalindelof_para_singular_step
    {κ : Cardinal.{u}} (hκinf : ℵ₀ < κ) (hsing : κ.IsSingular)
    {X : Type u} [TopologicalSpace X] [NormalSpace X] [T2Space X]
    {ι : Type u} {U : ι → Set X}
    (hUo : ∀ i, IsOpen (U i))
    (hUcomp : ∀ i, IsCompact (closure (U i)))
    (hUpc : ∀ x : X, {i : ι | x ∈ U i}.Countable)
    (hUcov : (⋃ i, U i) = Set.univ)
    (hCWN_lt : ∀ (μ : Type u), #μ < κ →
      ∀ (K : μ → Set X), (∀ a, IsCompact (K a)) →
        (∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ {a : μ | (K a ∩ W).Nonempty}.Subsingleton) →
        ∃ O : μ → Set X, (∀ a, IsOpen (O a)) ∧ (∀ a, K a ⊆ O a) ∧
          Pairwise fun a b ↦ Disjoint (O a) (O b))
    (hPara_lt : ∀ (F : Set X), IsClosed F →
      ∀ (C : Set ι), #C < κ → F ⊆ (⋃ i ∈ C, U i) → ParacompactSpace F)
    {F : Set X} (hFc : IsClosed F) {B : Set ι} (hB : #B ≤ κ) (hFB : F ⊆ ⋃ i ∈ B, U i) :
    ParacompactSpace F := by
  classical
  obtain ⟨Q, Aall, hQo, hAall_card, hQA, hQdisj, hBQ, hQrelcl⟩ :=
    singular_open_partition_of_lt hκinf hsing hUo hUcomp hUpc hUcov hCWN_lt hPara_lt hB
  let J := κ.ord.cof.ord.ToType
  let PF (ξ : J) : Set F := Subtype.val ⁻¹' Q ξ
  have hFsubY : F ⊆ ⋃ ξ, Q ξ := hFB.trans hBQ
  have hPFclopen (ξ : J) : IsClopen (PF ξ) := by
    refine ⟨?_, (hQo ξ).preimage continuous_subtypeVal⟩
    rw [← closure_eq_iff_isClosed]
    refine Subset.antisymm (fun ⟨x, hxF⟩ hxcl ↦ ?_) subset_closure
    have hxclX : x ∈ closure (Q ξ) :=
      closure_mono (image_preimage_subset Subtype.val (Q ξ))
        (image_closure_subset_closure_image continuous_subtypeVal ⟨⟨x, hxF⟩, hxcl, rfl⟩)
    exact hQrelcl ξ ⟨hFsubY hxF, hxclX⟩
  have hPFdisj : Pairwise fun ξ₁ ξ₂ : J ↦ Disjoint (PF ξ₁) (PF ξ₂) :=
    fun ξ₁ ξ₂ hne ↦ (hQdisj hne).preimage _
  have hPFcov : (⋃ ξ : J, PF ξ) = Set.univ := by
    ext ⟨x, hxF⟩
    simp only [PF, mem_iUnion, mem_preimage, mem_univ, iff_true]
    exact mem_iUnion.1 (hFsubY hxF)
  refine paracompactSpace_of_clopen_paracompact_partition hPFclopen hPFdisj hPFcov fun ξ ↦ ?_
  let Fξ : Set X := Subtype.val '' PF ξ
  have hFξc : IsClosed Fξ := hFc.isClosedEmbedding_subtypeVal.isClosedMap _ (hPFclopen ξ).isClosed
  have hFξsub : Fξ ⊆ ⋃ i ∈ Aall ξ, U i := by
    rintro _ ⟨y, hyPF, rfl⟩; exact hQA ξ hyPF
  have : ParacompactSpace Fξ := hPara_lt Fξ hFξc (Aall ξ) (hAall_card ξ) hFξsub
  let e : PF ξ → Fξ := fun y ↦ ⟨y.val.val, y.val, y.property, rfl⟩
  have he_ind : IsInducing e := by
    rw [isInducing_iff_nhds]
    intro y; simp only [nhds_induced, Filter.comap_comap]; rfl
  have he_bij : Bijective e :=
    ⟨fun _ _ h ↦ Subtype.ext (Subtype.ext (congrArg (fun p : Fξ ↦ p.val) h)),
     fun ⟨_, y, hy, rfl⟩ ↦ ⟨⟨y, hy⟩, rfl⟩⟩
  exact (Equiv.ofBijective e he_bij).toHomeomorphOfIsInducing he_ind
    |>.isClosedEmbedding.paracompactSpace

/-- Helper: build the continuous `κ`-filtration `A : κ.ord.ToType → Set ι` covering `B` for a
regular uncountable cardinal `κ`. -/
private lemma para_regular_filtration_exists
    {κ : Cardinal.{u}} (hκinf : ℵ₀ < κ) (hreg : κ.IsRegular)
    {X : Type u} [TopologicalSpace X] [NormalSpace X] [T2Space X]
    {ι : Type u} {U : ι → Set X}
    (hUo : ∀ i, IsOpen (U i))
    (hUcomp : ∀ i, IsCompact (closure (U i)))
    (hUpc : ∀ x : X, {i : ι | x ∈ U i}.Countable)
    (hUcov : (⋃ i, U i) = Set.univ)
    (hCWN_le : ∀ (α : Type u), #α ≤ κ →
      ∀ (K : α → Set X), (∀ a, IsCompact (K a)) →
        (∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ {a : α | (K a ∩ W).Nonempty}.Subsingleton) →
        ∃ O : α → Set X, (∀ a, IsOpen (O a)) ∧ (∀ a, K a ⊆ O a) ∧
          Pairwise fun a b ↦ Disjoint (O a) (O b))
    {B : Set ι} (hB : #B ≤ κ) :
    ∃ A : κ.ord.ToType → Set ι,
      Monotone A ∧
      (∀ α, #(A α) < κ) ∧
      (∀ l, IsSuccLimit l → A l = ⋃ β : Iio l, A β.val) ∧
      (B ⊆ ⋃ α, A α) ∧
      (∀ α β, α < β → closure (⋃ i ∈ A α, U i) ⊆ ⋃ i ∈ A β, U i) := by
  classical
  let I := κ.ord.ToType
  have hlim : Order.IsSuccLimit κ.ord := Cardinal.isSuccLimit_ord hκinf.le
  have : Nonempty I := ⟨Ordinal.ToType.mk ⟨0, hlim.bot_lt⟩⟩
  let := SuccOrder.ofLinearWellFoundedLT I
  let := WellFoundedLT.toOrderBot I
  have : NoMaxOrder I := noMaxOrder_ord_toType_wf hκinf.le
  have hIcard : #I = κ := by rw [Cardinal.mk_toType, Cardinal.card_ord]
  have hcl_ex : ∀ S : Set ι, #S < κ →
      ∃ C : Set ι, closure (⋃ i ∈ S, U i) ⊆ ⋃ i ∈ C, U i ∧ #C ≤ max #S ℵ₀ := fun S hS ↦
    normal_metalindelof_closure_cover_le_of_cwn_succ hUo hUcomp hUpc hUcov
      fun α hα K hKc hKdisc ↦
        hCWN_le α (hα.trans (Order.succ_le_of_lt (max_lt hS hκinf))) K hKc hKdisc
  let clCov (S : Set ι) : Set ι := if h : #S < κ then (hcl_ex S h).choose else ∅
  have hclCov_sub (S : Set ι) (h : #S < κ) : closure (⋃ i ∈ S, U i) ⊆ ⋃ i ∈ clCov S, U i := by
    simp only [clCov, h, ↓reduceDIte]; exact (hcl_ex S h).choose_spec.1
  have hclCov_card (S : Set ι) (h : #S < κ) : #(clCov S) ≤ max #S ℵ₀ := by
    simp only [clCov, h, ↓reduceDIte]; exact (hcl_ex S h).choose_spec.2
  obtain ⟨eB⟩ := (Cardinal.le_def _ _).1 (hIcard ▸ hB : #B ≤ #I)
  let recStep (α : I) (f : ∀ β < α, Set ι) : Set ι :=
    if α = ⊥ then ∅
    else if hsucc : ∃ β : I, α = Order.succ β then
      let β := hsucc.choose
      let prev := f β (hsucc.choose_spec ▸ Order.lt_succ β)
      prev ∪ clCov prev ∪ (Subtype.val '' (eB ⁻¹' {β}))
    else ⋃ β : Iio α, f β.val β.property
  let A : I → Set ι := wellFounded_lt.fix recStep
  have hA_eq (α : I) : A α = recStep α (fun β _ ↦ A β) := wellFounded_lt.fix_eq recStep α
  have hA_bot : A ⊥ = ∅ := by rw [hA_eq ⊥]; simp only [iUnion_coe_set, mem_Iio, ↓reduceIte, recStep]
  have hA_succ (β : I) :
      A (Order.succ β) = A β ∪ clCov (A β) ∪ (Subtype.val '' (eB ⁻¹' {β})) := by
    have h0 : Order.succ β ≠ ⊥ := ne_of_gt (lt_of_le_of_lt bot_le (Order.lt_succ β))
    have hsucc : ∃ γ : I, Order.succ β = Order.succ γ := ⟨β, rfl⟩
    have hγ : hsucc.choose = β := (Order.succ_eq_succ_iff.1 hsucc.choose_spec).symm
    rw [hA_eq (Order.succ β)]
    simp only [recStep, h0, ↓reduceIte, ↓reduceDIte, hsucc, hγ]
  have hA_lim (l : I) (hl : IsSuccLimit l) : A l = ⋃ β : Iio l, A β.val := by
    have h0 : l ≠ ⊥ := (Order.isSuccLimit_iff_of_orderBot.1 hl).1
    have hns : ¬∃ β : I, l = Order.succ β := by
      rintro ⟨β, rfl⟩
      exact hl.isSuccPrelimit β (Order.covBy_succ_of_not_isMax (not_isMax β))
    rw [hA_eq l]; simp only [recStep, h0, hns, ↓reduceIte, ↓reduceDIte]
  have hA_mono : Monotone A := by
    intro α β hab
    induction β using WellFoundedLT.induction with
    | ind β ih =>
      rcases hab.eq_or_lt with rfl | hlt
      · exact Subset.rfl
      · by_cases hbot : β = ⊥
        · exact (not_lt_bot (hbot ▸ hlt)).elim
        · by_cases hsucc : ∃ γ : I, β = Order.succ γ
          · obtain ⟨γ, rfl⟩ := hsucc
            rw [hA_succ γ]
            exact (ih γ (Order.lt_succ γ) (Order.le_of_lt_succ hlt)).trans
              (subset_union_left.trans subset_union_left)
          · have hlimβ : IsSuccLimit β :=
              Order.isSuccLimit_iff_of_orderBot.2
                ⟨hbot, Order.isSuccPrelimit_of_succ_ne fun γ hEq ↦ hsucc ⟨γ, hEq.symm⟩⟩
            rw [hA_lim β hlimβ]
            exact subset_iUnion (fun γ : Iio β ↦ A γ.val) ⟨α, hlt⟩
  have hA_card : ∀ α : I, #(A α) < κ := by
    intro α
    induction α using WellFoundedLT.induction with
    | ind α ih =>
      by_cases hbot : α = ⊥
      · subst hbot; rw [hA_bot]; simp only [Cardinal.mk_eq_zero]
        exact Cardinal.aleph0_pos.trans hκinf
      · by_cases hsucc : ∃ β : I, α = Order.succ β
        · obtain ⟨β, rfl⟩ := hsucc
          rw [hA_succ β]
          have hβ : #(A β) < κ := ih β (Order.lt_succ β)
          have hcl : #(clCov (A β)) < κ := (hclCov_card (A β) hβ).trans_lt (max_lt hβ hκinf)
          have hpre : #(Subtype.val '' (eB ⁻¹' ({β} : Set I)) : Set ι) ≤ 1 := by
            rw [Cardinal.mk_image_eq Subtype.val_injective]
            exact Cardinal.mk_le_one_iff_set_subsingleton.2 fun a ha b hb ↦
              eB.injective (ha.trans hb.symm)
          have h1lt : (1 : Cardinal.{u}) < κ := one_lt_aleph0.trans hκinf
          calc #(A β ∪ clCov (A β) ∪ Subtype.val '' (eB ⁻¹' {β}) : Set ι)
              ≤ #(A β ∪ clCov (A β) : Set ι) + #(Subtype.val '' (eB ⁻¹' {β}) : Set ι) :=
                Cardinal.mk_union_le _ _
            _ ≤ (#(A β) + #(clCov (A β))) + 1 := add_le_add (Cardinal.mk_union_le _ _) hpre
            _ < κ := Cardinal.add_lt_of_lt hκinf.le (Cardinal.add_lt_of_lt hκinf.le hβ hcl) h1lt
        · have hlimα : IsSuccLimit α :=
            Order.isSuccLimit_iff_of_orderBot.2
              ⟨hbot, Order.isSuccPrelimit_of_succ_ne fun γ hEq ↦ hsucc ⟨γ, hEq.symm⟩⟩
          rw [hA_lim α hlimα]
          have hIio_lt : #(Iio α : Set I) < κ := mk_Iio_ord_lt_wf α
          have hsup_lt : (⨆ β : Iio α, #(A β.val)) < κ :=
            Cardinal.iSup_lt_of_lt_cof_ord (f := fun β : Iio α ↦ #(A β.val))
              (a := κ) (by rw [hreg.cof_ord]; exact hIio_lt) (fun β ↦ ih β.val β.property)
          exact (Cardinal.mk_iUnion_le _).trans_lt
            (Cardinal.mul_lt_of_lt hκinf.le hIio_lt hsup_lt)
  refine ⟨A, hA_mono, hA_card, hA_lim, fun i hiB ↦ mem_iUnion.2 ⟨Order.succ (eB ⟨i, hiB⟩), by
      rw [hA_succ (eB ⟨i, hiB⟩)]; exact Or.inr ⟨⟨i, hiB⟩, rfl, rfl⟩⟩,
    fun α β hlt ↦ (hclCov_sub (A α) (hA_card α)).trans
      (biUnion_subset_biUnion_left ((subset_union_right.trans subset_union_left).trans
        (by rw [← hA_succ α]; exact hA_mono (Order.succ_le_of_lt hlt))))⟩

/-- Helper: first pressing-down step in a regular-cardinal filtration. -/
private lemma para_regular_boundary_acc_nonstationary
    {κ : Cardinal.{u}} (hκinf : ℵ₀ < κ) (hreg : κ.IsRegular)
    {X : Type u} [TopologicalSpace X]
    {ι : Type u} {U : ι → Set X}
    (hUo : ∀ i, IsOpen (U i))
    (hUpc : ∀ x : X, {i : ι | x ∈ U i}.Countable)
    {F : Set X} {B : Set ι} (hFB : F ⊆ ⋃ i ∈ B, U i)
    {A : κ.ord.ToType → Set ι} (hA_mono : Monotone A) (hBsubA : B ⊆ ⋃ α, A α)
    {S : Set κ.ord.ToType} {x : κ.ord.ToType → X} :
    ¬IsStationary {l : κ.ord.ToType | IsSuccLimit l ∧
      (F ∩ (closure (⋃ i ∈ A l, U i) \ ⋃ i ∈ A l, U i) ∩ closure (x '' (S ∩ Iio l))).Nonempty} := by
  classical
  let I := κ.ord.ToType
  have : IsRegularCardinalOrder I := isRegularCardinalOrder_ord_toType_wf hreg
  have hlim : Order.IsSuccLimit κ.ord := Cardinal.isSuccLimit_ord hκinf.le
  have hI_cof : Order.cof I = κ := cof_ord_toType_eq_wf hreg
  have hI_cof_ne : Order.cof I ≠ ℵ₀ := by rw [hI_cof]; exact hκinf.ne'
  have : Nonempty I := ⟨Ordinal.ToType.mk ⟨0, hlim.bot_lt⟩⟩
  let := WellFoundedLT.toOrderBot I
  have : NoMaxOrder I := noMaxOrder_ord_toType_wf hκinf.le
  let V (α : I) : Set X := ⋃ i ∈ A α, U i
  let T : Set I := {l : I | IsSuccLimit l ∧
    (F ∩ (closure (V l) \ V l) ∩ closure (x '' (S ∩ Iio l))).Nonempty}
  change ¬IsStationary T
  intro hTstat
  have hpick : ∀ l : T, ∃ (y : X) (i : ι) (α : I),
      y ∈ F ∧ y ∈ closure (V l.val) \ V l.val ∧ i ∈ B ∧ y ∈ U i ∧
      α ∈ S ∧ α < l.val ∧ x α ∈ U i := by
    intro l
    obtain ⟨y, ⟨hyF, hyB⟩, hycl⟩ := l.property.2
    obtain ⟨i, hiB, hyi⟩ := mem_iUnion₂.1 (hFB hyF)
    obtain ⟨_, hzU, α, ⟨hαS, hαl⟩, rfl⟩ := mem_closure_iff.1 hycl (U i) (hUo i) hyi
    exact ⟨y, i, α, hyF, hyB, hiB, hyi, hαS, hαl, hzU⟩
  choose y i α hyF hyB hiB hyi hαS hαl hxαi using hpick
  let reg : I → I := fun l ↦ if h : l ∈ T then α ⟨l, h⟩ else ⊥
  obtain ⟨α₀, hα₀stat⟩ := exists_isStationary_preimage_singleton hI_cof_ne hTstat
    (f := reg) fun l hl ↦ by simp only [reg, hl, ↓reduceDIte]; exact hαl ⟨l, hl⟩
  let T' : Set I := T ∩ reg ⁻¹' {α₀}
  have hT'sub : T' ⊆ ⋃ j ∈ {j : ι | x α₀ ∈ U j ∧ j ∈ B},
      {l : I | ∃ hl : l ∈ T, i ⟨l, hl⟩ = j} := by
    intro l ⟨hlT, hregEq⟩
    have hαeq : α ⟨l, hlT⟩ = α₀ := by
      have : reg l = α₀ := hregEq
      simpa only [reg, hlT, ↓reduceDIte] using this
    exact mem_iUnion₂.2 ⟨i ⟨l, hlT⟩, ⟨hαeq ▸ hxαi ⟨l, hlT⟩, hiB ⟨l, hlT⟩⟩, hlT, rfl⟩
  have hcnt : {j : ι | x α₀ ∈ U j ∧ j ∈ B}.Countable := (hUpc (x α₀)).mono fun _ h ↦ h.1
  have hexj : ∃ j : ι, x α₀ ∈ U j ∧ j ∈ B ∧
      IsStationary {l : I | ∃ hl : l ∈ T, i ⟨l, hl⟩ = j} := by
    by_contra hall; push Not at hall
    have hpickC : ∀ j : {j : ι | x α₀ ∈ U j ∧ j ∈ B},
        ∃ C : Set I, IsClub C ∧ Disjoint {l : I | ∃ hl : l ∈ T, i ⟨l, hl⟩ = j.val} C :=
      fun j ↦ not_isStationary_iff.1 (hall j.val j.property.1 j.property.2)
    choose Cj hCjclub hCjdisj using hpickC
    have : Countable {j : ι | x α₀ ∈ U j ∧ j ∈ B} := hcnt.to_subtype
    have hCint : IsClub (⋂ j : {j : ι | x α₀ ∈ U j ∧ j ∈ B}, Cj j) :=
      IsClub.iInter hI_cof_ne (by
        rw [hI_cof, Cardinal.lift_id, Cardinal.lift_id]
        exact (Cardinal.mk_le_aleph0).trans_lt hκinf) hCjclub
    obtain ⟨l, hlT', hlC⟩ := hα₀stat hCint
    obtain ⟨j, hj, hlEq⟩ := mem_iUnion₂.1 (hT'sub hlT')
    exact disjoint_left.1 (hCjdisj ⟨j, hj⟩) hlEq (mem_iInter.1 hlC ⟨j, hj⟩)
  obtain ⟨j₀, _, hj₀B, hj₀stat⟩ := hexj
  obtain ⟨β₀, hj₀A⟩ := mem_iUnion.1 (hBsubA hj₀B)
  obtain ⟨l, ⟨hlT, hiEq⟩, hβ₀l⟩ := hj₀stat (isClub_Ioi β₀)
  have hyV : y ⟨l, hlT⟩ ∈ V l :=
    mem_iUnion₂.2 ⟨j₀, hA_mono (le_of_lt hβ₀l) hj₀A, hiEq ▸ hyi ⟨l, hlT⟩⟩
  exact (hyB ⟨l, hlT⟩).2 hyV

/-- Helper: in a regular-cardinal filtration covering a closed set `F`, the limit stages where
`F ∩ (closure (V l) \ V l)` is nonempty form a nonstationary set (using `κ`-CWN for singletons). -/
private lemma para_regular_nonstationary_boundary
    {κ : Cardinal.{u}} (hκinf : ℵ₀ < κ) (hreg : κ.IsRegular)
    {X : Type u} [TopologicalSpace X] [NormalSpace X] [T2Space X]
    {ι : Type u} {U : ι → Set X}
    (hUo : ∀ i, IsOpen (U i))
    (hUcomp : ∀ i, IsCompact (closure (U i)))
    (hUpc : ∀ x : X, {i : ι | x ∈ U i}.Countable)
    (hCWN_le : ∀ (α : Type u), #α ≤ κ →
      ∀ (K : α → Set X), (∀ a, IsCompact (K a)) →
        (∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ {a : α | (K a ∩ W).Nonempty}.Subsingleton) →
        ∃ O : α → Set X, (∀ a, IsOpen (O a)) ∧ (∀ a, K a ⊆ O a) ∧
          Pairwise fun a b ↦ Disjoint (O a) (O b))
    {F : Set X} (hFc : IsClosed F) {B : Set ι} (hFB : F ⊆ ⋃ i ∈ B, U i)
    {A : κ.ord.ToType → Set ι}
    (hA_mono : Monotone A) (hA_card : ∀ α, #(A α) < κ)
    (hA_lim : ∀ l, IsSuccLimit l → A l = ⋃ β : Iio l, A β.val)
    (hBsubA : B ⊆ ⋃ α, A α)
    (hVcl : ∀ α β, α < β → closure (⋃ i ∈ A α, U i) ⊆ ⋃ i ∈ A β, U i) :
    ¬IsStationary {l : κ.ord.ToType | IsSuccLimit l ∧
      (F ∩ (closure (⋃ i ∈ A l, U i) \ ⋃ i ∈ A l, U i)).Nonempty} := by
  classical
  let I := κ.ord.ToType
  have : IsRegularCardinalOrder I := isRegularCardinalOrder_ord_toType_wf hreg
  have hlim : Order.IsSuccLimit κ.ord := Cardinal.isSuccLimit_ord hκinf.le
  have hI_cof : Order.cof I = κ := cof_ord_toType_eq_wf hreg
  have hI_cof_ne : Order.cof I ≠ ℵ₀ := by rw [hI_cof]; exact hκinf.ne'
  have : Nonempty I := ⟨Ordinal.ToType.mk ⟨0, hlim.bot_lt⟩⟩
  let := WellFoundedLT.toOrderBot I
  have : NoMaxOrder I := noMaxOrder_ord_toType_wf hκinf.le
  have hIcard : #I = κ := by rw [Cardinal.mk_toType, Cardinal.card_ord]
  let V (α : I) : Set X := ⋃ i ∈ A α, U i
  have hVo (α : I) : IsOpen (V α) := isOpen_biUnion fun i _ ↦ hUo i
  have hVmono : Monotone V := fun _ _ h ↦ biUnion_subset_biUnion_left (hA_mono h)
  have hVlim (l : I) (hl : IsSuccLimit l) : V l = ⋃ α : Iio l, V α.val := by
    ext x; simp only [V, hA_lim l hl, mem_iUnion]
    exact ⟨fun ⟨i, ⟨α, hi⟩, hxi⟩ ↦ ⟨α, i, hi, hxi⟩, fun ⟨α, i, hi, hxi⟩ ↦ ⟨i, ⟨α, hi⟩, hxi⟩⟩
  have hFcovV : F ⊆ ⋃ α : I, V α := fun x hxF ↦ by
    obtain ⟨i, hiB, hxi⟩ := mem_iUnion₂.1 (hFB hxF)
    obtain ⟨α, hiA⟩ := mem_iUnion.1 (hBsubA hiB)
    exact mem_iUnion.2 ⟨α, mem_iUnion₂.2 ⟨i, hiA, hxi⟩⟩
  let S : Set I := {l : I | IsSuccLimit l ∧ (F ∩ (closure (V l) \ V l)).Nonempty}
  intro hSstat
  have hSne (l : S) : (F ∩ (closure (V l.val) \ V l.val)).Nonempty := l.property.2
  let xS (l : S) : X := Classical.choose (hSne l)
  have hxS (l : S) : xS l ∈ F ∩ (closure (V l.val) \ V l.val) := Classical.choose_spec (hSne l)
  have hXne : Nonempty X := by
    obtain ⟨l₀, hl₀, _⟩ := hSstat (isClub_Ioi ⊥)
    exact ⟨xS ⟨l₀, hl₀⟩⟩
  let x (l : I) : X := if h : l ∈ S then xS ⟨l, h⟩ else Classical.choice hXne
  have hx_mem (l : I) (hl : l ∈ S) : x l ∈ F ∧ x l ∈ closure (V l) \ V l := by
    simp only [x, hl, ↓reduceDIte]; exact hxS ⟨l, hl⟩
  have hTnot := para_regular_boundary_acc_nonstationary hκinf hreg hUo hUpc hFB hA_mono hBsubA
    (S := S) (x := x)
  obtain ⟨C₀, hC₀, hC₀disj⟩ := not_isStationary_iff.1 hTnot
  let C : Set I := C₀ ∩ {l : I | IsSuccLimit l}
  have hC : IsClub C := hC₀.inter hI_cof_ne (isClub_limitStages_ord_wf hκinf hreg)
  let S' : Set I := S ∩ C
  have hS'stat : IsStationary S' := fun D hD ↦ by
    obtain ⟨α, hαS, hαC, hαD⟩ := hSstat (hC.inter hI_cof_ne hD)
    exact ⟨α, ⟨hαS, hαC⟩, hαD⟩
  have hcl_sub_V : ∀ μ ∈ C, F ∩ closure (x '' (S' ∩ Iio μ)) ⊆ V μ := by
    intro μ hμC z ⟨hzF, hz⟩
    have hsub1 : x '' (S' ∩ Iio μ) ⊆ V μ := by
      rintro _ ⟨α, ⟨⟨hαS, _⟩, hαμ⟩, rfl⟩; exact hVcl α μ hαμ (hx_mem α hαS).2.1
    have hzclV : z ∈ closure (V μ) := closure_mono hsub1 hz
    by_contra hznotV
    have hzcl2 : z ∈ closure (x '' (S ∩ Iio μ)) :=
      closure_mono (image_mono (inter_subset_inter_left _ inter_subset_left)) hz
    exact disjoint_left.1 hC₀disj ⟨hμC.2, ⟨z, ⟨hzF, hzclV, hznotV⟩, hzcl2⟩⟩ hμC.1
  have hx_inj : InjOn x S' := by
    intro α hα β hβ hEq
    rcases lt_trichotomy α β with hlt | rfl | hgt
    · exact ((hx_mem β hβ.1).2.2 (hEq ▸ hVcl α β hlt (hx_mem α hα.1).2.1)).elim
    · rfl
    · exact ((hx_mem α hα.1).2.2 (hEq.symm ▸ hVcl β α hgt (hx_mem β hβ.1).2.1)).elim
  let D : Set X := x '' S'
  have hDsubF : D ⊆ F := by rintro _ ⟨α, hα, rfl⟩; exact (hx_mem α hα.1).1
  have hloc_one : ∀ z : X, ∃ O : Set X, IsOpen O ∧ z ∈ O ∧ (O ∩ D).Subsingleton := by
    intro z
    by_cases hzF : z ∈ F
    · have hneC : {μ : I | μ ∈ C ∧ z ∈ V μ}.Nonempty := by
        obtain ⟨α, hα⟩ := mem_iUnion.1 (hFcovV hzF)
        obtain ⟨μ, hμC, hαμ⟩ := hC.isCofinal α
        exact ⟨μ, hμC, hVmono hαμ hα⟩
      let μ₀ : I := wellFounded_lt.min _ hneC
      have hμ₀ : μ₀ ∈ C ∧ z ∈ V μ₀ := wellFounded_lt.min_mem _ hneC
      have hμ₀_min : ∀ ν ∈ C, ν < μ₀ → z ∉ V ν := fun ν hνC hνlt hzV ↦
        wellFounded_lt.not_lt_min {μ : I | μ ∈ C ∧ z ∈ V μ} ⟨hνC, hzV⟩ hνlt
      by_cases hprev : (C ∩ Iio μ₀).Nonempty
      · obtain ⟨⟨β, hβlt⟩, hzVβ⟩ := mem_iUnion.1 ((hVlim μ₀ hμ₀.1.2) ▸ hμ₀.2)
        have hβmax : ∀ ν ∈ C, ν < μ₀ → ν ≤ β := fun ν hνC hνlt ↦
          le_of_not_gt fun hgt ↦ hμ₀_min ν hνC hνlt (hVmono hgt.le hzVβ)
        let Ubs : Set I := {γ : I | ∀ ν ∈ C, ν < μ₀ → ν ≤ γ}
        let μ₁ : I := wellFounded_lt.min Ubs ⟨β, hβmax⟩
        have hμ₁_ub : ∀ ν ∈ C, ν < μ₀ → ν ≤ μ₁ := wellFounded_lt.min_mem Ubs ⟨β, hβmax⟩
        have hμ₁_lt : μ₁ < μ₀ :=
          lt_of_le_of_lt (le_of_not_gt (wellFounded_lt.not_lt_min Ubs hβmax)) hβlt
        have hμ₁C : μ₁ ∈ C := hC.isLUB_mem inter_subset_left hprev
          ⟨fun ν hν ↦ hμ₁_ub ν hν.1 hν.2,
           fun γ hγ ↦ le_of_not_gt
             (wellFounded_lt.not_lt_min Ubs fun ν hνC hνlt ↦ hγ ⟨hνC, hνlt⟩)⟩
        let O : Set X := V μ₀ \ closure (x '' (S' ∩ Iio μ₁))
        refine ⟨O, (hVo μ₀).sdiff isClosed_closure,
          ⟨hμ₀.2, fun h ↦ hμ₀_min μ₁ hμ₁C hμ₁_lt (hcl_sub_V μ₁ hμ₁C ⟨hzF, h⟩)⟩,
          fun a ⟨haO, α, hαS', hαeq⟩ b ⟨hbO, γ, hγS', hγeq⟩ ↦ ?_⟩
        have hEqμ₁ : ∀ δ ∈ S', x δ ∈ O → δ = μ₁ := fun δ hδS' hδO ↦ by
          have hδlt : δ < μ₀ := lt_of_not_ge fun hge ↦ (hx_mem δ hδS'.1).2.2 (hVmono hge hδO.1)
          rcases (hμ₁_ub δ hδS'.2 hδlt).eq_or_lt with rfl | hlt
          · rfl
          · exact (hδO.2 (subset_closure ⟨δ, ⟨hδS', hlt⟩, rfl⟩)).elim
        rw [← hαeq, ← hγeq, hEqμ₁ α hαS' (hαeq ▸ haO), hEqμ₁ γ hγS' (hγeq ▸ hbO)]
      · refine ⟨V μ₀, hVo μ₀, hμ₀.2, fun a ⟨haV, α, hαS', hαeq⟩ _ _ ↦ ?_⟩
        have hμ₀le : μ₀ ≤ α := le_of_not_gt fun hlt ↦ hprev ⟨α, hαS'.2, hlt⟩
        exact ((hx_mem α hαS'.1).2.2 (hVmono hμ₀le (hαeq ▸ haV))).elim
    · exact ⟨Fᶜ, hFc.isOpen_compl, hzF, fun a ⟨hac, haD⟩ _ _ ↦ (hac (hDsubF haD)).elim⟩
  have hDcard : #D ≤ κ :=
    (Cardinal.mk_image_le).trans ((Cardinal.mk_set_le S').trans hIcard.le)
  have hD_disc_fam : ∀ z : X, ∃ W : Set X, IsOpen W ∧ z ∈ W ∧
      {d : D | (({d.val} : Set X) ∩ W).Nonempty}.Subsingleton := fun z ↦ by
    obtain ⟨W, hWo, hzW, hsub⟩ := hloc_one z
    refine ⟨W, hWo, hzW, fun d₁ ⟨y₁, hy₁, hy₁W⟩ d₂ ⟨y₂, hy₂, hy₂W⟩ ↦ ?_⟩
    rw [mem_singleton_iff] at hy₁ hy₂; subst hy₁; subst hy₂
    exact Subtype.ext (hsub ⟨hy₁W, d₁.property⟩ ⟨hy₂W, d₂.property⟩)
  obtain ⟨O, hOo, hDO, hOdisj⟩ := hCWN_le D hDcard (fun d ↦ {d.val})
    (fun _ ↦ isCompact_singleton) hD_disc_fam
  obtain ⟨G, hGo, hDG, _, hGdisc⟩ := normal_discrete_expansion_of_pairwiseDisjoint
    (K := fun d : D ↦ ({d.val} : Set X)) (fun _ ↦ isClosed_singleton) hD_disc_fam hOo hDO hOdisj
  have hGlf : LocallyFinite G := fun z ↦ by
    obtain ⟨W, hWo, hzW, hsub⟩ := hGdisc z
    exact ⟨W, hWo.mem_nhds hzW, hsub.finite⟩
  have hhit : ∀ l : S', ∃ β < l.val, (G ⟨x l.val, ⟨l.val, l.property, rfl⟩⟩ ∩ V β).Nonempty := by
    intro l
    obtain ⟨y, hyG, hyV⟩ := mem_closure_iff.1 (hx_mem l.val l.property.1).2.1 _ (hGo _)
      (hDG ⟨x l.val, ⟨l.val, l.property, rfl⟩⟩ rfl)
    rw [hVlim l.val l.property.2.2] at hyV
    obtain ⟨⟨β, hβlt⟩, hyVβ⟩ := mem_iUnion.1 hyV
    exact ⟨β, hβlt, y, hyG, hyVβ⟩
  choose βhit hβlt hβne using hhit
  let reg₂ : I → I := fun l ↦ if h : l ∈ S' then βhit ⟨l, h⟩ else ⊥
  obtain ⟨β₀, hβ₀stat⟩ := exists_isStationary_preimage_singleton hI_cof_ne hS'stat
    (f := reg₂) fun l hl ↦ by simp only [reg₂, hl, ↓reduceDIte]; exact hβlt ⟨l, hl⟩
  let S'' : Set I := S' ∩ reg₂ ⁻¹' {β₀}
  have hGmeet_lt : #{d : D | (V β₀ ∩ G d).Nonempty} < κ := by
    have hsub : {d : D | (V β₀ ∩ G d).Nonempty} ⊆
        ⋃ i : A β₀, {d : D | (closure (U i.val) ∩ G d).Nonempty} := by
      rintro d ⟨y, hyV, hyG⟩
      obtain ⟨i, hiA, hyi⟩ := mem_iUnion₂.1 hyV
      exact mem_iUnion.2 ⟨⟨i, hiA⟩, y, subset_closure hyi, hyG⟩
    calc #{d : D | (V β₀ ∩ G d).Nonempty}
        ≤ #(⋃ i : A β₀, {d : D | (closure (U i.val) ∩ G d).Nonempty} : Set D) :=
          Cardinal.mk_le_mk_of_subset hsub
      _ ≤ Cardinal.sum (fun i : A β₀ ↦
            #({d : D | (closure (U i.val) ∩ G d).Nonempty} : Set D)) :=
          Cardinal.mk_iUnion_le_sum_mk
      _ ≤ Cardinal.sum (fun _ : A β₀ ↦ (ℵ₀ : Cardinal.{u})) :=
          Cardinal.sum_le_sum _ _ fun i ↦ Cardinal.le_aleph0_iff_set_countable.2
            (locallyFinite_finite_inter_compact_wf hGlf (hUcomp i.val)).countable
      _ = #(A β₀) * ℵ₀ := by simp only [sum_const, lift_eq_id, id_eq]
      _ < κ := Cardinal.mul_lt_of_lt hκinf.le (hA_card β₀) hκinf
  have hS''sub : (fun l : S'' ↦ (⟨x l.val, ⟨l.val, l.property.1, rfl⟩⟩ : D)) '' Set.univ ⊆
      {d : D | (V β₀ ∩ G d).Nonempty} := by
    rintro _ ⟨⟨l, hlS', hregEq⟩, _, rfl⟩
    have hEq : βhit ⟨l, hlS'⟩ = β₀ := by
      have : reg₂ l = β₀ := hregEq
      simpa only [reg₂, hlS', ↓reduceDIte] using this
    obtain ⟨y, hyG, hyV⟩ := hβne ⟨l, hlS'⟩
    exact ⟨y, hEq ▸ hyV, hyG⟩
  have hinj'' : Injective (fun l : S'' ↦ (⟨x l.val, ⟨l.val, l.property.1, rfl⟩⟩ : D)) :=
    fun l₁ l₂ hEq ↦ Subtype.ext (hx_inj l₁.property.1 l₂.property.1 (congrArg Subtype.val hEq))
  have hS''lt : #S'' < Order.cof I := by
    rw [hI_cof]
    calc #S'' = #((fun l : S'' ↦ (⟨x l.val, ⟨l.val, l.property.1, rfl⟩⟩ : D)) '' Set.univ) := by
          rw [Cardinal.mk_image_eq hinj'', Cardinal.mk_univ]
      _ ≤ #{d : D | (V β₀ ∩ G d).Nonempty} := Cardinal.mk_le_mk_of_subset hS''sub
      _ < κ := hGmeet_lt
  exact hS''lt.not_ge (Order.cof_le hβ₀stat.isCofinal)

/-- **Regular-cardinal paracompactness step (ZFC)**: for any regular uncountable cardinal `κ`, if
`X` has `κ`-CWN for compact sets and every closed subspace covered by `< κ` members of `U` is
paracompact, then every closed subspace `F` covered by `≤ κ` members of `U` is paracompact. -/
private theorem normal_metalindelof_para_regular_step
    {κ : Cardinal.{u}} (hκinf : ℵ₀ < κ) (hreg : κ.IsRegular)
    {X : Type u} [TopologicalSpace X] [NormalSpace X] [T2Space X]
    {ι : Type u} {U : ι → Set X}
    (hUo : ∀ i, IsOpen (U i))
    (hUcomp : ∀ i, IsCompact (closure (U i)))
    (hUpc : ∀ x : X, {i : ι | x ∈ U i}.Countable)
    (hUcov : (⋃ i, U i) = Set.univ)
    (hCWN_le : ∀ (α : Type u), #α ≤ κ →
      ∀ (K : α → Set X), (∀ a, IsCompact (K a)) →
        (∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ {a : α | (K a ∩ W).Nonempty}.Subsingleton) →
        ∃ O : α → Set X, (∀ a, IsOpen (O a)) ∧ (∀ a, K a ⊆ O a) ∧
          Pairwise fun a b ↦ Disjoint (O a) (O b))
    (hPara_lt : ∀ (F : Set X), IsClosed F →
      ∀ (C : Set ι), #C < κ → F ⊆ (⋃ i ∈ C, U i) → ParacompactSpace F)
    {F : Set X} (hFc : IsClosed F) {B : Set ι} (hB : #B ≤ κ) (hFB : F ⊆ ⋃ i ∈ B, U i) :
    ParacompactSpace F := by
  classical
  let I := κ.ord.ToType
  have hI_cof_ne : Order.cof I ≠ ℵ₀ := by rw [cof_ord_toType_eq_wf hreg]; exact hκinf.ne'
  obtain ⟨A, hA_mono, hA_card, hA_lim, hBsubA, hVcl⟩ :=
    para_regular_filtration_exists hκinf hreg hUo hUcomp hUpc hUcov hCWN_le hB
  let V (α : I) : Set X := ⋃ i ∈ A α, U i
  have hVo (α : I) : IsOpen (V α) := isOpen_biUnion fun i _ ↦ hUo i
  have hVmono : Monotone V := fun _ _ h ↦ biUnion_subset_biUnion_left (hA_mono h)
  have hVlim (l : I) (hl : IsSuccLimit l) : V l = ⋃ α : Iio l, V α.val := by
    ext x; simp only [V, hA_lim l hl, mem_iUnion]
    exact ⟨fun ⟨i, ⟨α, hi⟩, hxi⟩ ↦ ⟨α, i, hi, hxi⟩, fun ⟨α, i, hi, hxi⟩ ↦ ⟨i, ⟨α, hi⟩, hxi⟩⟩
  have hFcovV : F ⊆ ⋃ α : I, V α := fun x hxF ↦ by
    obtain ⟨i, hiB, hxi⟩ := mem_iUnion₂.1 (hFB hxF)
    obtain ⟨α, hiA⟩ := mem_iUnion.1 (hBsubA hiB)
    exact mem_iUnion.2 ⟨α, mem_iUnion₂.2 ⟨i, hiA, hxi⟩⟩
  have hSnot := para_regular_nonstationary_boundary hκinf hreg hUo hUcomp hUpc hCWN_le hFc hFB
    hA_mono hA_card hA_lim hBsubA hVcl
  -- Partition `F` into pairwise disjoint clopen pieces `P δ` along a club `C` avoiding `S`!
  obtain ⟨C₀, hC₀, hC₀disj⟩ := not_isStationary_iff.1 hSnot
  let C : Set I := C₀ ∩ {l : I | IsSuccLimit l}
  have hC : IsClub C := hC₀.inter hI_cof_ne (isClub_limitStages_ord_wf hκinf hreg)
  let VF (α : I) : Set F := Subtype.val ⁻¹' V α
  have hVFo (α : I) : IsOpen (VF α) := (hVo α).preimage continuous_subtypeVal
  have hVFmono : Monotone VF := fun _ _ h ↦ preimage_mono (hVmono h)
  have hVFlim (l : I) (hl : IsSuccLimit l) : VF l = ⋃ α : Iio l, VF α.val := by
    ext ⟨x, _⟩; simp only [hVlim l hl, iUnion_coe_set, mem_Iio, preimage_iUnion, mem_iUnion,
        mem_preimage, exists_prop, VF]
  have hVFclopen : ∀ δ ∈ C, IsClopen (VF δ) := fun δ hδC ↦ by
    refine ⟨?_, hVFo δ⟩
    rw [← closure_eq_iff_isClosed]
    refine Subset.antisymm (fun ⟨x, hxF⟩ hxcl ↦ ?_) subset_closure
    by_contra hxnot
    have hxclX : x ∈ closure (V δ) :=
      closure_mono (image_preimage_subset Subtype.val (V δ))
        (image_closure_subset_closure_image continuous_subtypeVal ⟨⟨x, hxF⟩, hxcl, rfl⟩)
    exact disjoint_left.1 hC₀disj ⟨hδC.2, ⟨x, hxF, hxclX, hxnot⟩⟩ hδC.1
  let prevC (δ : I) : Set F := ⋃ ν ∈ C ∩ Iio δ, VF ν
  let P (δ : C) : Set F := VF δ.val \ prevC δ.val
  have hPclopen : ∀ δ : C, IsClopen (P δ) := by
    intro δ
    by_cases hprev : (C ∩ Iio δ.val).Nonempty
    · by_cases hcof : ∀ β < δ.val, ∃ ν ∈ C, β < ν ∧ ν < δ.val
      · have hEq : prevC δ.val = VF δ.val := by
          refine Subset.antisymm (iUnion₂_subset fun ν hν ↦ hVFmono hν.2.le) ?_
          rw [hVFlim δ.val δ.property.2]
          intro x hx
          obtain ⟨⟨β, hβlt⟩, hxVβ⟩ := mem_iUnion.1 hx
          obtain ⟨ν, hνC, hβν, hνδ⟩ := hcof β hβlt
          exact mem_iUnion₂.2 ⟨ν, ⟨hνC, hνδ⟩, hVFmono hβν.le hxVβ⟩
        have hPemp : P δ = ∅ := Set.sdiff_eq_empty.2 hEq.symm.subset
        rw [hPemp]; exact isClopen_empty
      · push Not at hcof
        obtain ⟨β, hβlt, hβmax⟩ := hcof
        have hβub : ∀ ν ∈ C, ν < δ.val → ν ≤ β := fun ν hνC hνlt ↦
          le_of_not_gt fun hgt ↦ not_lt_of_ge (hβmax ν hνC hgt) hνlt
        let Ubs : Set I := {γ : I | ∀ ν ∈ C, ν < δ.val → ν ≤ γ}
        let μ : I := wellFounded_lt.min Ubs ⟨β, hβub⟩
        have hμ_ub : ∀ ν ∈ C, ν < δ.val → ν ≤ μ := wellFounded_lt.min_mem Ubs ⟨β, hβub⟩
        have hμ_lt : μ < δ.val :=
          lt_of_le_of_lt (le_of_not_gt (wellFounded_lt.not_lt_min Ubs hβub)) hβlt
        have hμC : μ ∈ C := hC.isLUB_mem inter_subset_left hprev
          ⟨fun ν hν ↦ hμ_ub ν hν.1 hν.2,
           fun γ hγ ↦ le_of_not_gt
             (wellFounded_lt.not_lt_min Ubs fun ν hνC hνlt ↦ hγ ⟨hνC, hνlt⟩)⟩
        have hEq : prevC δ.val = VF μ :=
          Subset.antisymm (iUnion₂_subset fun ν hν ↦ hVFmono (hμ_ub ν hν.1 hν.2))
            (subset_biUnion_of_mem ⟨hμC, hμ_lt⟩)
        change IsClopen (VF δ.val \ prevC δ.val)
        rw [hEq]
        exact (hVFclopen δ.val δ.property).diff (hVFclopen μ hμC)
    · have hEq : prevC δ.val = ∅ := by
        ext x
        simp only [prevC, mem_iUnion, mem_empty_iff_false, iff_false, not_exists]
        intro ν hν _; exact hprev ⟨ν, hν⟩
      change IsClopen (VF δ.val \ prevC δ.val)
      rw [hEq, sdiff_empty]
      exact hVFclopen δ.val δ.property
  have hPdisj : Pairwise fun δ₁ δ₂ : C ↦ Disjoint (P δ₁) (P δ₂) := by
    intro δ₁ δ₂ hne
    rw [disjoint_left]
    intro x hx₁ hx₂
    rcases lt_or_gt_of_ne (fun h ↦ hne (Subtype.ext h)) with hlt | hgt
    · exact hx₂.2 (mem_iUnion₂.2 ⟨δ₁.val, ⟨δ₁.property, hlt⟩, hx₁.1⟩)
    · exact hx₁.2 (mem_iUnion₂.2 ⟨δ₂.val, ⟨δ₂.property, hgt⟩, hx₂.1⟩)
  have hPcov : (⋃ δ : C, P δ) = Set.univ := eq_univ_of_forall fun ⟨x, hxF⟩ ↦ by
    have hne : {δ : I | δ ∈ C ∧ x ∈ V δ}.Nonempty := by
      obtain ⟨α, hα⟩ := mem_iUnion.1 (hFcovV hxF)
      obtain ⟨δ, hδC, hαδ⟩ := hC.isCofinal α
      exact ⟨δ, hδC, hVmono hαδ hα⟩
    let δ₀ : I := wellFounded_lt.min _ hne
    have hδ₀ : δ₀ ∈ C ∧ x ∈ V δ₀ := wellFounded_lt.min_mem _ hne
    refine mem_iUnion.2 ⟨⟨δ₀, hδ₀.1⟩, hδ₀.2, fun hxprev ↦ ?_⟩
    obtain ⟨ν, ⟨hνC, hνlt⟩, hxVν⟩ := mem_iUnion₂.1 hxprev
    exact wellFounded_lt.not_lt_min {δ : I | δ ∈ C ∧ x ∈ V δ} ⟨hνC, hxVν⟩ hνlt
  refine paracompactSpace_of_clopen_paracompact_partition hPclopen hPdisj hPcov fun δ ↦ ?_
  let Fδ : Set X := Subtype.val '' P δ
  have hFδc : IsClosed Fδ := hFc.isClosedEmbedding_subtypeVal.isClosedMap _ (hPclopen δ).isClosed
  have hFδsub : Fδ ⊆ ⋃ i ∈ A δ.val, U i := by
    rintro _ ⟨y, hyP, rfl⟩; exact hyP.1
  have : ParacompactSpace Fδ := hPara_lt Fδ hFδc (A δ.val) (hA_card δ.val) hFδsub
  let e : P δ → Fδ := fun y ↦ ⟨y.val.val, y.val, y.property, rfl⟩
  have he_ind : IsInducing e := by
    rw [isInducing_iff_nhds]
    intro y; simp only [nhds_induced, Filter.comap_comap]; rfl
  have he_bij : Bijective e :=
    ⟨fun _ _ h ↦ Subtype.ext (Subtype.ext (congrArg (fun p : Fδ ↦ p.val) h)),
     fun ⟨_, y, hy, rfl⟩ ↦ ⟨⟨y, hy⟩, rfl⟩⟩
  exact (Equiv.ofBijective e he_bij).toHomeomorphOfIsInducing he_ind
    |>.isClosedEmbedding.paracompactSpace

/-- **Combined mutual cardinal induction**: under `DiamondForStationarySystemsUniv.{u}`, in any
normal, locally compact, Hausdorff, countably tight space `X : Type u` with a point-countable
compact-closure open cover `U : ι → Set X`, for every cardinal `μ : Cardinal.{u}`:
1. every discrete family of `≤ μ` compact sets in `X` is separated by pairwise disjoint open sets;
2. every closed subspace of `X` covered by `≤ μ` members of `U` is paracompact. -/
private theorem diamondStat_cwnCompact_and_para_of_card
    (hdiam : DiamondForStationarySystemsUniv.{u})
    {X : Type u} [TopologicalSpace X] [NormalSpace X] [LocallyCompactSpace X] [T2Space X]
    [CountablyTightSpace X]
    {ι : Type u} {U : ι → Set X}
    (hUo : ∀ i, IsOpen (U i))
    (hUcomp : ∀ i, IsCompact (closure (U i)))
    (hUpc : ∀ x : X, {i : ι | x ∈ U i}.Countable)
    (hUcov : (⋃ i, U i) = Set.univ) (μ : Cardinal.{u}) :
    (∀ (α : Type u), #α ≤ μ →
      ∀ (K : α → Set X), (∀ a, IsCompact (K a)) →
        (∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ {a : α | (K a ∩ W).Nonempty}.Subsingleton) →
        ∃ O : α → Set X, (∀ a, IsOpen (O a)) ∧ (∀ a, K a ⊆ O a) ∧
          Pairwise fun a b ↦ Disjoint (O a) (O b)) ∧
    (∀ (F : Set X), IsClosed F →
      ∀ (B : Set ι), #B ≤ μ → F ⊆ (⋃ i ∈ B, U i) → ParacompactSpace F) := by
  induction μ using WellFoundedLT.induction with
  | ind κ ih =>
    by_cases hcnt : κ ≤ (ℵ₀ : Cardinal.{u})
    · refine ⟨fun α hα K hKc hKdisc ↦
        normal_cwnClosed_countable (hα.trans hcnt) (fun a ↦ (hKc a).isClosed) hKdisc,
        fun F hFc B hB hFB ↦ ?_⟩
      have : NormalSpace F := hFc.isClosedEmbedding_subtypeVal.normalSpace
      have : Countable B := Cardinal.mk_le_aleph0_iff.1 (hB.trans hcnt)
      have hLind : LindelofSpace F := isLindelof_univ_iff.1 <| by
        have hEq : (⋃ i : B, (Subtype.val ⁻¹' closure (U i.val) : Set F)) = Set.univ := by
          ext ⟨x, hxF⟩
          simp only [mem_iUnion, mem_preimage, mem_univ, iff_true]
          obtain ⟨i, hiB, hxi⟩ := mem_iUnion₂.1 (hFB hxF)
          exact ⟨⟨i, hiB⟩, subset_closure hxi⟩
        rw [← hEq]
        refine isLindelof_iUnion_isCompact fun i ↦ ?_
        have hcl : IsClosed (Subtype.val '' (Subtype.val ⁻¹' closure (U i.val) : Set F)) :=
          hFc.isClosedEmbedding_subtypeVal.isClosedMap _
            (isClosed_closure.preimage continuous_subtypeVal)
        exact hFc.isClosedEmbedding_subtypeVal.isInducing.isCompact_iff.2
          ((hUcomp i.val).of_isClosed_subset hcl (image_preimage_subset _ _))
      exact TopologyByExample.paracompactSpace_of_regularSpace_of_lindelofSpace
    · have hκinf : (ℵ₀ : Cardinal.{u}) < κ := lt_of_not_ge hcnt
      have hCWN_lt : ∀ (μ : Type u), #μ < κ →
          ∀ (K : μ → Set X), (∀ a, IsCompact (K a)) →
            (∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ {a : μ | (K a ∩ W).Nonempty}.Subsingleton) →
            ∃ O : μ → Set X, (∀ a, IsOpen (O a)) ∧ (∀ a, K a ⊆ O a) ∧
              Pairwise fun a b ↦ Disjoint (O a) (O b) := fun μ hμ ↦ (ih #μ hμ).1 μ le_rfl
      have hPara_lt : ∀ (F : Set X), IsClosed F →
          ∀ (C : Set ι), #C < κ → F ⊆ (⋃ i ∈ C, U i) → ParacompactSpace F :=
        fun F hFc C hC hFC ↦ (ih #C hC).2 F hFc C le_rfl hFC
      rcases Cardinal.isRegular_or_isSingular hκinf.le with hreg | hsing
      · have hCWN_le : ∀ (α : Type u), #α ≤ κ →
            ∀ (K : α → Set X), (∀ a, IsCompact (K a)) →
              (∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ {a : α | (K a ∩ W).Nonempty}.Subsingleton) →
              ∃ O : α → Set X, (∀ a, IsOpen (O a)) ∧ (∀ a, K a ⊆ O a) ∧
                Pairwise fun a b ↦ Disjoint (O a) (O b) :=
          fun α hα K hKc hKdisc ↦
            normal_locallyCompact_t2_countablyTight_cwnCompact_regular_step hκinf hreg
              (hdiam κ hκinf hreg) hCWN_lt hα hKc hKdisc
        exact ⟨hCWN_le, fun F hFc B hB hFB ↦
          normal_metalindelof_para_regular_step hκinf hreg hUo hUcomp hUpc hUcov hCWN_le
            hPara_lt hFc hB hFB⟩
      · exact ⟨fun α hα K hKc hKdisc ↦
          normal_metalindelof_cwnCompact_singular_step hκinf hsing hUo hUcomp hUpc hUcov
            hCWN_lt hPara_lt hα hKc hKdisc,
          fun F hFc B hB hFB ↦
            normal_metalindelof_para_singular_step hκinf hsing hUo hUcomp hUpc hUcov
              hCWN_lt hPara_lt hFc hB hFB⟩

end MutualInduction

/-! ## Part 4: Main paracompactness, cwH, and Corson/Eberlein theorems -/

/-- **Fleissner–Watson paracompactness theorem under `♢` for stationary systems**: every normal,
locally compact, Hausdorff, countably tight, metalindelöf space is paracompact. -/
theorem diamondStat_normal_locallyCompact_t2_countablyTight_metalindelof_paracompact
    (hdiam : DiamondForStationarySystemsUniv.{u})
    {X : Type u} [TopologicalSpace X] [NormalSpace X] [LocallyCompactSpace X] [T2Space X]
    [CountablyTightSpace X]
    (hml : ∀ (𝒰 : Set (Set X)), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = Set.univ →
      ∃ (ι : Type u) (W : ι → Set X),
        (∀ i, IsOpen (W i)) ∧ (∀ i, ∃ U ∈ 𝒰, W i ⊆ U) ∧
        (∀ x : X, {i : ι | x ∈ W i}.Countable) ∧ (⋃ i, W i) = Set.univ) :
    ParacompactSpace X := by
  classical
  let 𝒰 : Set (Set X) := {U : Set X | IsOpen U ∧ IsCompact (closure U)}
  have h𝒰cov : ⋃₀ 𝒰 = Set.univ := eq_univ_of_forall fun x ↦ by
    obtain ⟨K, hKc, hKnhd⟩ := exists_compact_mem_nhds x
    obtain ⟨U, hUK, hUo, hxU⟩ := mem_nhds_iff.1 hKnhd
    have hUc : IsCompact (closure U) :=
      hKc.of_isClosed_subset isClosed_closure (closure_minimal hUK hKc.isClosed)
    exact mem_sUnion.2 ⟨U, ⟨hUo, hUc⟩, hxU⟩
  obtain ⟨ι, W, hWo, hWref, hWpc, hWcov⟩ := hml 𝒰 (fun _ h ↦ h.1) h𝒰cov
  have hWcomp : ∀ i, IsCompact (closure (W i)) := fun i ↦ by
    obtain ⟨U, hU𝒰, hWU⟩ := hWref i
    exact hU𝒰.2.of_isClosed_subset isClosed_closure (closure_mono hWU)
  have hParaUniv : ParacompactSpace (Set.univ : Set X) :=
    (diamondStat_cwnCompact_and_para_of_card hdiam hWo hWcomp hWpc hWcov #ι).2
      Set.univ isClosed_univ Set.univ (by rw [Cardinal.mk_univ])
      (by simpa only [mem_univ, iUnion_true] using hWcov.symm.subset)
  exact (Homeomorph.Set.univ X).symm.isClosedEmbedding.paracompactSpace

/-- **Fleissner–Watson collectionwise Hausdorff theorem under `♢` for stationary systems**: every
normal, locally compact, Hausdorff, countably tight, metalindelöf space is collectionwise
Hausdorff. -/
theorem diamondStat_normal_locallyCompact_t2_countablyTight_metalindelof_cwh
    (hdiam : DiamondForStationarySystemsUniv.{u})
    {X : Type u} [TopologicalSpace X] [NormalSpace X] [LocallyCompactSpace X] [T2Space X]
    [CountablyTightSpace X]
    (hml : ∀ (𝒰 : Set (Set X)), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = Set.univ →
      ∃ (ι : Type u) (W : ι → Set X),
        (∀ i, IsOpen (W i)) ∧ (∀ i, ∃ U ∈ 𝒰, W i ⊆ U) ∧
        (∀ x : X, {i : ι | x ∈ W i}.Countable) ∧ (⋃ i, W i) = Set.univ)
    (D : Set X) (hDc : IsClosed D) [hDdisc : DiscreteTopology D] :
    ∃ O : D → Set X, (∀ d, IsOpen (O d)) ∧ (∀ d, d.val ∈ O d) ∧
      Pairwise fun d₁ d₂ ↦ Disjoint (O d₁) (O d₂) := by
  classical
  let 𝒰 : Set (Set X) := {U : Set X | IsOpen U ∧ IsCompact (closure U)}
  have h𝒰cov : ⋃₀ 𝒰 = Set.univ := eq_univ_of_forall fun x ↦ by
    obtain ⟨K, hKc, hKnhd⟩ := exists_compact_mem_nhds x
    obtain ⟨U, hUK, hUo, hxU⟩ := mem_nhds_iff.1 hKnhd
    have hUc : IsCompact (closure U) :=
      hKc.of_isClosed_subset isClosed_closure (closure_minimal hUK hKc.isClosed)
    exact mem_sUnion.2 ⟨U, ⟨hUo, hUc⟩, hxU⟩
  obtain ⟨ι, W, hWo, hWref, hWpc, hWcov⟩ := hml 𝒰 (fun _ h ↦ h.1) h𝒰cov
  have hWcomp : ∀ i, IsCompact (closure (W i)) := fun i ↦ by
    obtain ⟨U, hU𝒰, hWU⟩ := hWref i
    exact hU𝒰.2.of_isClosed_subset isClosed_closure (closure_mono hWU)
  have hD_disc_fam : ∀ z : X, ∃ V : Set X, IsOpen V ∧ z ∈ V ∧
      {d : D | (({d.val} : Set X) ∩ V).Nonempty}.Subsingleton := fun z ↦ by
    by_cases hz : z ∈ D
    · obtain ⟨V, hVo, hVeq⟩ := isOpen_induced_iff.1 (isOpen_discrete ({⟨z, hz⟩} : Set D))
      have hzV : z ∈ V := by
        have : (⟨z, hz⟩ : D) ∈ Subtype.val ⁻¹' V := by rw [hVeq]; rfl
        exact this
      refine ⟨V, hVo, hzV, fun d₁ ⟨y₁, hy₁, hy₁V⟩ d₂ ⟨y₂, hy₂, hy₂V⟩ ↦ ?_⟩
      rw [mem_singleton_iff] at hy₁ hy₂; subst hy₁; subst hy₂
      have h1 : d₁ = ⟨z, hz⟩ := by
        have : d₁ ∈ Subtype.val ⁻¹' V := hy₁V; rwa [hVeq, mem_singleton_iff] at this
      have h2 : d₂ = ⟨z, hz⟩ := by
        have : d₂ ∈ Subtype.val ⁻¹' V := hy₂V; rwa [hVeq, mem_singleton_iff] at this
      exact h1.trans h2.symm
    · refine ⟨Dᶜ, hDc.isOpen_compl, hz, fun d ⟨y, hy, hyc⟩ _ _ ↦ ?_⟩
      rw [mem_singleton_iff] at hy; subst hy; exact (hyc d.property).elim
  obtain ⟨O, hOo, hDO, hOdisj⟩ :=
    (diamondStat_cwnCompact_and_para_of_card hdiam hWo hWcomp hWpc hWcov #D).1
      D le_rfl (fun d ↦ {d.val}) (fun _ ↦ isCompact_singleton) hD_disc_fam
  exact ⟨O, hOo, fun d ↦ hDO d rfl, hOdisj⟩

/-- Helper: countable tightness passes to subspaces. -/
private lemma countablyTightSpace_subtype {X : Type u} [TopologicalSpace X]
    [hct : CountablyTightSpace X] (U : Set X) : CountablyTightSpace U := ⟨fun A y hy ↦ by
  have hyX : y.val ∈ closure (Subtype.val '' A) :=
    image_closure_subset_closure_image continuous_subtypeVal ⟨y, hy, rfl⟩
  obtain ⟨E, hEA, hEcnt, hyE⟩ := hct.out (Subtype.val '' A) y.val hyX
  refine ⟨Subtype.val ⁻¹' E, fun z hz ↦ ?_, hEcnt.preimage Subtype.val_injective, ?_⟩
  · obtain ⟨w, hwA, hwEq⟩ := hEA hz
    exact (Subtype.ext hwEq) ▸ hwA
  · rw [mem_closure_iff]
    intro W hWo hyW
    obtain ⟨O, hOo, rfl⟩ := isOpen_induced_iff.1 hWo
    obtain ⟨x, hxO, hxE⟩ := mem_closure_iff.1 hyE O hOo hyW
    obtain ⟨w, _, rfl⟩ := hEA hxE
    exact ⟨w, hxO, hxE⟩⟩

/-- **Completely normal Corson compacta under `♢` for stationary systems (universe-polymorphic)**:
every completely normal Corson compactum is hereditarily paracompact. -/
theorem diamondStat_corsonCompact_completelyNormal_hereditarilyParacompact_univ
    (hdiam : DiamondForStationarySystemsUniv.{u})
    {X : Type u} [TopologicalSpace X] [CorsonCompactSpace X] [CompletelyNormalSpace X] :
    HereditarilyParacompactSpace X := by
  have : CompactSpace X := corsonCompact_compact
  have : T2Space X := corsonCompact_t2
  have : FrechetUrysohnSpace X := corsonCompact_frechetUrysohn
  have : CountablyTightSpace X := sequential_countablyTight
  refine corsonCompact_completelyNormal_hereditarilyParacompact_of_open_cwh
    fun U hUo D hDc hDdisc ↦ ?_
  have : NormalSpace U := completelyNormalSpace_iff_forall_normalSpace.1 inferInstance U
  have : LocallyCompactSpace U := hUo.locallyCompactSpace
  have : CountablyTightSpace U := countablyTightSpace_subtype U
  refine diamondStat_normal_locallyCompact_t2_countablyTight_metalindelof_cwh hdiam (X := U)
    ?_ D hDc
  intro 𝒰 h𝒰o h𝒰cov
  have hOex : ∀ V : 𝒰, ∃ O : Set X, IsOpen O ∧ Subtype.val ⁻¹' O = V.val := fun V ↦
    isOpen_induced_iff.1 (h𝒰o V.val V.property)
  choose Oof hOof hOeq using hOex
  obtain ⟨κ, W, hWo, hWref, hWpc, hWcov⟩ :=
    corsonCompact_hereditarilyMetaLindelof (X := X) (I := 𝒰) (U := fun V ↦ Oof V ∩ U)
      fun V ↦ (hOof V).inter hUo
  refine ⟨κ, fun k ↦ Subtype.val ⁻¹' W k,
    fun k ↦ (hWo k).preimage continuous_subtypeVal, fun k ↦ ?_,
    fun x ↦ hWpc x.val, ?_⟩
  · obtain ⟨V, hWV⟩ := hWref k
    exact ⟨V.val, V.property, fun x hx ↦ hOeq V ▸ (hWV hx).1⟩
  · ext ⟨x, hxU⟩
    simp only [mem_iUnion, mem_preimage, mem_univ, iff_true]
    obtain ⟨V, hV𝒰, hxV⟩ := mem_sUnion.1 (h𝒰cov.symm ▸ mem_univ (⟨x, hxU⟩ : U))
    have hxO : x ∈ Oof ⟨V, hV𝒰⟩ := by
      have : (⟨x, hxU⟩ : U) ∈ Subtype.val ⁻¹' Oof ⟨V, hV𝒰⟩ := (hOeq ⟨V, hV𝒰⟩).symm ▸ hxV
      exact this
    have hxI : x ∈ ⋃ V' : 𝒰, (Oof V' ∩ U) :=
      mem_iUnion.2 ⟨⟨V, hV𝒰⟩, hxO, hxU⟩
    exact mem_iUnion.1 (hWcov.symm ▸ hxI)

/-- **Completely normal Eberlein compacta under `♢` for stationary systems
(universe-polymorphic)**: every completely normal Eberlein compactum is hereditarily paracompact. -/
theorem diamondStat_eberleinCompact_completelyNormal_hereditarilyParacompact_univ
    (hdiam : DiamondForStationarySystemsUniv.{u})
    {X : Type u} [TopologicalSpace X] [EberleinCompactSpace X] [CompletelyNormalSpace X] :
    HereditarilyParacompactSpace X := by
  have : CorsonCompactSpace X := eberleinCompact_corsonCompact
  exact diamondStat_corsonCompact_completelyNormal_hereditarilyParacompact_univ hdiam

/-- **Completely normal Corson compacta under `♢` for stationary systems (`Type 0`)**: every
completely normal Corson compactum is hereditarily paracompact. -/
theorem diamondStat_corsonCompact_completelyNormal_hereditarilyParacompact
    (hdiam : DiamondForStationarySystems)
    {X : Type} [TopologicalSpace X] [CorsonCompactSpace X] [CompletelyNormalSpace X] :
    HereditarilyParacompactSpace X :=
  diamondStat_corsonCompact_completelyNormal_hereditarilyParacompact_univ hdiam

/-- **Completely normal Eberlein compacta under `♢` for stationary systems (`Type 0`)**: every
completely normal Eberlein compactum is hereditarily paracompact. -/
theorem diamondStat_eberleinCompact_completelyNormal_hereditarilyParacompact
    (hdiam : DiamondForStationarySystems)
    {X : Type} [TopologicalSpace X] [EberleinCompactSpace X] [CompletelyNormalSpace X] :
    HereditarilyParacompactSpace X :=
  diamondStat_eberleinCompact_completelyNormal_hereditarilyParacompact_univ hdiam

end TopologyByExample.CompactHausdorff


