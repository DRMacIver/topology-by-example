/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
import Mathlib.Tactic.Lemma

/-!
# Yakovlev's theorem: every Corson compactum is hereditarily meta-Lindelöf

This file proves Yakovlev's theorem (1980) in ZFC:

* `TopologyByExample.CompactHausdorff.corsonCompact_open_pointCountable_compactClosure`: every open
  subset `U` of a Corson compact space `X` admits a point-countable open cover `(W_i)` with each
  `closure (W_i)` compact and contained in `U`.
* `TopologyByExample.CompactHausdorff.corsonCompact_hereditarilyMetaLindelof`: every open cover of
  any open subset of a Corson compact space has a point-countable open refinement with the same
  union (equivalently, every subspace of a Corson compact space is meta-Lindelöf).

The proof proceeds by well-founded induction on the cardinal `#Γ` of the ambient `Σ`-product
`Σ(ℝ^Γ)` via simultaneous coordinate retractions preserving both `X` and `K := X \ U`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal Ordinal TopologicalSpace Function Order

namespace TopologyByExample.CompactHausdorff

universe u v

section YakovlevHelpers

/-- Support of a point in `Γ → ℝ`: the set of nonzero coordinates. -/
private def coordSupp {Γ : Type u} (x : Γ → ℝ) : Set Γ :=
  {γ : Γ | x γ ≠ 0}

/-- Basic rational box in `Γ → ℝ` determined by a finite list of coordinate intervals. -/
private def ratBoxList {Γ : Type u} (L : List (Γ × ℚ × ℚ)) : Set (Γ → ℝ) :=
  {w : Γ → ℝ | ∀ t ∈ L, (t.2.1 : ℝ) < w t.1 ∧ w t.1 < (t.2.2 : ℝ)}

open Classical in
/-- Support of a chosen witness in `S ∩ ratBoxList L`, or `∅` if the intersection is empty. -/
private def witnessSupp {Γ : Type u} (S : Set (Γ → ℝ)) (L : List (Γ × ℚ × ℚ)) : Set Γ :=
  if h : (S ∩ ratBoxList L).Nonempty then coordSupp (Classical.choose h) else ∅

open Classical in
/-- Coordinate retraction onto `A ⊆ Γ`, setting coordinates outside `A` to `0`. -/
private def coordRetract {Γ : Type u} (A : Set Γ) (x : Γ → ℝ) : Γ → ℝ :=
  fun γ ↦ if γ ∈ A then x γ else 0

private lemma continuous_coordRetract {Γ : Type u} (A : Set Γ) :
    Continuous (coordRetract A) := by
  classical
  refine continuous_pi fun γ ↦ ?_
  by_cases hγ : γ ∈ A
  · simpa only [coordRetract, hγ, ↓reduceIte] using continuous_apply γ
  · simpa only [coordRetract, hγ, ↓reduceIte] using continuous_const

/-- Retraction Lemma: if `S ⊆ Γ → ℝ` is closed and `A ⊆ Γ` is closed under `witnessSupp S` on
lists with coordinates in `A`, then `coordRetract A` maps `S` into `S`. -/
private lemma coordRetract_mem_of_closed {Γ : Type u} {S : Set (Γ → ℝ)} (hSc : IsClosed S)
    {A : Set Γ}
    (hgood : ∀ L : List (Γ × ℚ × ℚ), (∀ t ∈ L, t.1 ∈ A) → witnessSupp S L ⊆ A)
    {x : Γ → ℝ} (hx : x ∈ S) : coordRetract A x ∈ S := by
  classical
  rw [← hSc.closure_eq, mem_closure_iff_nhds]
  intro V hV
  rw [nhds_pi, Filter.mem_pi] at hV
  obtain ⟨F, hFfin, O, hO, hFV⟩ := hV
  have hrat : ∀ γ : Γ, ∃ ab : ℚ × ℚ,
      (ab.1 : ℝ) < coordRetract A x γ ∧ coordRetract A x γ < (ab.2 : ℝ) ∧
      Ioo (ab.1 : ℝ) (ab.2 : ℝ) ⊆ O γ := fun γ ↦ by
    obtain ⟨U, hUO, hUo, hmemU⟩ := mem_nhds_iff.1 (hO γ)
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hUo (coordRetract A x γ) hmemU
    obtain ⟨a, ha1, ha2⟩ := exists_rat_btwn (sub_lt_self (coordRetract A x γ) hε)
    obtain ⟨b, hb1, hb2⟩ := exists_rat_btwn (lt_add_of_pos_right (coordRetract A x γ) hε)
    refine ⟨(a, b), ha2, hb1, fun r ⟨hr1, hr2⟩ ↦ hUO (hball ?_)⟩
    rw [Metric.mem_ball, Real.dist_eq, abs_lt]
    constructor <;> linarith
  choose ab hab1 hab2 habO using hrat
  let FA : Finset Γ := (hFfin.inter_of_left A).toFinset
  let L : List (Γ × ℚ × ℚ) := FA.toList.map fun γ ↦ (γ, ab γ)
  have hLA : ∀ t ∈ L, t.1 ∈ A := by
    intro t ht
    obtain ⟨γ, hγ, rfl⟩ := List.mem_map.1 ht
    exact ((hFfin.inter_of_left A).mem_toFinset.1 (Finset.mem_toList.1 hγ)).2
  have hxL : x ∈ S ∩ ratBoxList L := by
    refine ⟨hx, fun t ht ↦ ?_⟩
    obtain ⟨γ, hγ, rfl⟩ := List.mem_map.1 ht
    have hγA : γ ∈ A := ((hFfin.inter_of_left A).mem_toFinset.1 (Finset.mem_toList.1 hγ)).2
    have h1 := hab1 γ
    have h2 := hab2 γ
    simp only [coordRetract, hγA, ↓reduceIte] at h1 h2
    exact ⟨h1, h2⟩
  have hne : (S ∩ ratBoxList L).Nonempty := ⟨x, hxL⟩
  let y : Γ → ℝ := Classical.choose hne
  have hyS : y ∈ S := (Classical.choose_spec hne).1
  have hyL : y ∈ ratBoxList L := (Classical.choose_spec hne).2
  have hysupp : coordSupp y ⊆ A := by
    have hsub := hgood L hLA
    simpa only [witnessSupp, hne, ↓reduceDIte] using hsub
  refine ⟨y, hFV ?_, hyS⟩
  intro γ hγF
  by_cases hγA : γ ∈ A
  · have hmemL : (γ, ab γ) ∈ L := List.mem_map.2
      ⟨γ, Finset.mem_toList.2 ((hFfin.inter_of_left A).mem_toFinset.2 ⟨hγF, hγA⟩), rfl⟩
    exact habO γ (hyL (γ, ab γ) hmemL)
  · have hy0 : y γ = 0 := by
      by_contra hne0
      exact hγA (hysupp hne0)
    have hr0 : coordRetract A x γ = 0 := by simp only [coordRetract, hγA, ↓reduceIte]
    rw [hy0, ← hr0]
    exact mem_of_mem_nhds (hO γ)

/-- One closure step adding `witnessSupp X` and `witnessSupp K` over all lists in `B`. -/
private def dualStep {Γ : Type u} (X K : Set (Γ → ℝ)) (B : Set Γ) : Set Γ :=
  B ∪ ⋃ L : List (B × ℚ × ℚ),
    let L' : List (Γ × ℚ × ℚ) := L.map fun t ↦ (t.1.val, t.2)
    witnessSupp X L' ∪ witnessSupp K L'

private lemma subset_dualStep {Γ : Type u} (X K : Set (Γ → ℝ)) (B : Set Γ) :
    B ⊆ dualStep X K B :=
  subset_union_left

private lemma mk_dualStep_le {Γ : Type u} {X K : Set (Γ → ℝ)}
    (hXcnt : ∀ x ∈ X, (coordSupp x).Countable) (hKcnt : ∀ x ∈ K, (coordSupp x).Countable)
    (B : Set Γ) :
    #(dualStep X K B) ≤ max #B ℵ₀ := by
  classical
  have hsupp_cnt : ∀ (S : Set (Γ → ℝ)), (∀ x ∈ S, (coordSupp x).Countable) →
      ∀ L : List (Γ × ℚ × ℚ), (witnessSupp S L).Countable := by
    intro S hScnt L
    dsimp only [witnessSupp]
    split_ifs with h
    · exact hScnt _ (Classical.choose_spec h).1
    · exact countable_empty
  let μ : Cardinal.{u} := max #B ℵ₀
  have hμinf : ℵ₀ ≤ μ := le_max_right _ _
  have hlist_le : #(List (B × ℚ × ℚ)) ≤ μ := by
    have hprod : #(B × ℚ × ℚ) ≤ μ := by
      have h1 : #(B × ℚ × ℚ) = #B * (ℵ₀ * ℵ₀) := by
        simp only [mk_prod, Cardinal.lift_uzero, mk_eq_aleph0, lift_aleph0, Std.le_refl,
            mul_aleph0_eq]
      rw [h1]
      calc #B * (ℵ₀ * ℵ₀) = #B * ℵ₀ := by rw [Cardinal.mul_aleph0_eq le_rfl]
        _ ≤ μ * μ := mul_le_mul' (le_max_left _ _) hμinf
        _ = μ := Cardinal.mul_eq_self hμinf
    have hmkL := Cardinal.mk_list_le_max (B × ℚ × ℚ)
    exact hmkL.trans (max_le hμinf hprod)
  have hunion_le : #(⋃ L : List (B × ℚ × ℚ),
      (witnessSupp X (L.map fun t ↦ (t.1.val, t.2)) ∪
        witnessSupp K (L.map fun t ↦ (t.1.val, t.2))) : Set Γ) ≤ μ := by
    calc #(⋃ L : List (B × ℚ × ℚ),
          (witnessSupp X (L.map fun t ↦ (t.1.val, t.2)) ∪
            witnessSupp K (L.map fun t ↦ (t.1.val, t.2))) : Set Γ)
        ≤ Cardinal.sum (fun L : List (B × ℚ × ℚ) ↦
          #(witnessSupp X (L.map fun t ↦ (t.1.val, t.2)) ∪
            witnessSupp K (L.map fun t ↦ (t.1.val, t.2)) : Set Γ)) := Cardinal.mk_iUnion_le_sum_mk
      _ ≤ Cardinal.sum (fun _ : List (B × ℚ × ℚ) ↦ (ℵ₀ : Cardinal.{u})) :=
          Cardinal.sum_le_sum _ _ fun L ↦ Cardinal.le_aleph0_iff_set_countable.2
            ((hsupp_cnt X hXcnt _).union (hsupp_cnt K hKcnt _))
      _ = #(List (B × ℚ × ℚ)) * ℵ₀ := by simp only [sum_const, lift_eq_id, id_eq]
      _ ≤ μ * μ := mul_le_mul' hlist_le hμinf
      _ = μ := Cardinal.mul_eq_self hμinf
  calc #(dualStep X K B)
      ≤ #B + #(⋃ L : List (B × ℚ × ℚ),
          (witnessSupp X (L.map fun t ↦ (t.1.val, t.2)) ∪
            witnessSupp K (L.map fun t ↦ (t.1.val, t.2))) : Set Γ) := Cardinal.mk_union_le _ _
    _ ≤ μ + μ := add_le_add (le_max_left _ _) hunion_le
    _ = μ := Cardinal.add_eq_self hμinf

/-- Dual countable closure `dualCl X K B`: least fixed point of `dualStep` above `B`. -/
private def dualCl {Γ : Type u} (X K : Set (Γ → ℝ)) (B : Set Γ) : Set Γ :=
  ⋃ n : ℕ, (dualStep X K)^[n] B

private lemma subset_dualCl {Γ : Type u} (X K : Set (Γ → ℝ)) (B : Set Γ) :
    B ⊆ dualCl X K B :=
  subset_iUnion (fun n ↦ (dualStep X K)^[n] B) 0

private lemma dualStep_iter_mono {Γ : Type u} (X K : Set (Γ → ℝ)) (B : Set Γ) :
    Monotone (fun n ↦ (dualStep X K)^[n] B) :=
  monotone_nat_of_le_succ fun n ↦ by
    rw [Function.iterate_succ_apply']
    exact subset_dualStep X K _

private lemma mk_dualCl_le {Γ : Type u} {X K : Set (Γ → ℝ)}
    (hXcnt : ∀ x ∈ X, (coordSupp x).Countable) (hKcnt : ∀ x ∈ K, (coordSupp x).Countable)
    (B : Set Γ) :
    #(dualCl X K B) ≤ max #B ℵ₀ := by
  let μ : Cardinal.{u} := max #B ℵ₀
  have hμinf : ℵ₀ ≤ μ := le_max_right _ _
  have hiter : ∀ n : ℕ, #((dualStep X K)^[n] B) ≤ μ := by
    intro n
    induction n with
    | zero => exact le_max_left _ _
    | succ n ih =>
      rw [Function.iterate_succ_apply']
      exact (mk_dualStep_le hXcnt hKcnt _).trans (max_le ih hμinf)
  have hEq : dualCl X K B = ⋃ n : ULift.{u} ℕ, (dualStep X K)^[n.down] B := by
    ext γ
    simp only [dualCl, mem_iUnion]
    exact ⟨fun ⟨n, hn⟩ ↦ ⟨⟨n⟩, hn⟩, fun ⟨⟨n⟩, hn⟩ ↦ ⟨n, hn⟩⟩
  rw [hEq]
  calc #(⋃ n : ULift.{u} ℕ, (dualStep X K)^[n.down] B : Set Γ)
      ≤ #(ULift.{u} ℕ) * ⨆ n : ULift.{u} ℕ, #((dualStep X K)^[n.down] B) :=
        Cardinal.mk_iUnion_le _
    _ ≤ ℵ₀ * μ := by
        rw [Cardinal.mk_uLift, Cardinal.mk_nat, Cardinal.lift_aleph0]
        exact mul_le_mul' le_rfl (ciSup_le fun n ↦ hiter n.down)
    _ ≤ μ * μ := mul_le_mul' hμinf le_rfl
    _ = μ := Cardinal.mul_eq_self hμinf

private lemma dualCl_good {Γ : Type u} (X K : Set (Γ → ℝ)) (B : Set Γ) :
    ∀ L : List (Γ × ℚ × ℚ), (∀ t ∈ L, t.1 ∈ dualCl X K B) →
      witnessSupp X L ⊆ dualCl X K B ∧ witnessSupp K L ⊆ dualCl X K B := by
  intro L hL
  have hbdd : ∃ N : ℕ, ∀ t ∈ L, t.1 ∈ (dualStep X K)^[N] B := by
    induction L with
    | nil => exact ⟨0, fun _ h ↦ (List.not_mem_nil h).elim⟩
    | cons a l ih =>
      obtain ⟨N₁, hN₁⟩ := mem_iUnion.1 (hL a List.mem_cons_self)
      obtain ⟨N₂, hN₂⟩ := ih (fun t ht ↦ hL t (List.mem_cons_of_mem a ht))
      refine ⟨max N₁ N₂, fun t ht ↦ ?_⟩
      rcases List.mem_cons.1 ht with rfl | htl
      · exact dualStep_iter_mono X K B (le_max_left _ _) hN₁
      · exact dualStep_iter_mono X K B (le_max_right _ _) (hN₂ t htl)
  obtain ⟨N, hN⟩ := hbdd
  let L' : List (((dualStep X K)^[N] B) × ℚ × ℚ) :=
    L.attach.map fun t ↦ (⟨t.val.1, hN t.val t.property⟩, t.val.2)
  have hL'map : (L'.map fun t ↦ (t.1.val, t.2)) = L := by
    simpa [L', List.map_map, Function.comp_def] using List.attach_map_val (l := L) (f := id)
  have hsub : witnessSupp X L ∪ witnessSupp K L ⊆ (dualStep X K)^[N + 1] B := by
    rw [Function.iterate_succ_apply', ← hL'map]
    exact subset_union_right.trans' (subset_iUnion (fun M : List (((dualStep X K)^[N] B) × ℚ × ℚ) ↦
      witnessSupp X (M.map fun t ↦ (t.1.val, t.2)) ∪
        witnessSupp K (M.map fun t ↦ (t.1.val, t.2))) L')
  have hstep : (dualStep X K)^[N + 1] B ⊆ dualCl X K B :=
    subset_iUnion (fun n ↦ (dualStep X K)^[n] B) (N + 1)
  exact ⟨subset_union_left.trans (hsub.trans hstep), subset_union_right.trans (hsub.trans hstep)⟩

/-- Helper: building the continuous filtration `(A α)` on `κ.ord.ToType` for `ℵ₀ < κ = #Γ`. -/
private theorem exists_continuous_good_filtration {Γ : Type u} {κ : Cardinal.{u}}
    (hκinf : ℵ₀ < κ) (hΓ : #Γ = κ) {X K : Set (Γ → ℝ)}
    (hXcnt : ∀ x ∈ X, (coordSupp x).Countable) (hKcnt : ∀ x ∈ K, (coordSupp x).Countable) :
    ∃ (I : Type u) (_ : LinearOrder I) (_ : WellFoundedLT I)
      (botI : I) (succI : I → I) (A : I → Set Γ),
      (∀ α, botI ≤ α) ∧ (∀ α, α < succI α) ∧ (∀ α β, succI α ≤ β ↔ α < β) ∧
      (∀ α, ∀ L : List (Γ × ℚ × ℚ), (∀ t ∈ L, t.1 ∈ A α) →
        witnessSupp X L ⊆ A α ∧ witnessSupp K L ⊆ A α) ∧
      Monotone A ∧
      (∀ α, #(A α) < κ) ∧
      (⋃ α, A α = Set.univ) ∧
      (∀ δ, δ ≠ botI → (∀ β, δ ≠ succI β) → A δ = ⋃ β : Iio δ, A β.val) := by
  classical
  let I := κ.ord.ToType
  have hlim : Order.IsSuccLimit κ.ord := Cardinal.isSuccLimit_ord hκinf.le
  let toOrd (α : I) : Ordinal.{u} := (Ordinal.ToType.mk.symm α : Ordinal.{u})
  have htoOrd_lt : ∀ α : I, toOrd α < κ.ord := fun α ↦ (Ordinal.ToType.mk.symm α).property
  have htoOrd_mono : StrictMono toOrd := fun _ _ h ↦ Ordinal.ToType.mk.symm.strictMono h
  let botI : I := Ordinal.ToType.mk ⟨0, hlim.bot_lt⟩
  let succI (α : I) : I := Ordinal.ToType.mk ⟨Order.succ (toOrd α), hlim.succ_lt (htoOrd_lt α)⟩
  have hbot_le : ∀ α : I, botI ≤ α := fun α ↦ by
    rw [← htoOrd_mono.le_iff_le]
    simp only [OrderIso.symm_apply_apply, zero_le, toOrd, botI]
  have hlt_succ : ∀ α : I, α < succI α := fun α ↦ by
    rw [← htoOrd_mono.lt_iff_lt]
    simp only [succ_eq_add_one, OrderIso.symm_apply_apply, lt_add_iff_pos_right, lt_one_iff, toOrd,
        succI]
  have hsucc_le : ∀ α β : I, succI α ≤ β ↔ α < β := fun α β ↦ by
    rw [← htoOrd_mono.le_iff_le, ← htoOrd_mono.lt_iff_lt]
    simp only [succ_eq_add_one, OrderIso.symm_apply_apply, add_one_le_iff, Subtype.coe_lt_coe,
        OrderIso.lt_iff_lt, toOrd, succI]
  have hsucc_inj : Injective succI := fun α β hEq ↦ by
    have h1 := Subtype.mk.inj (Ordinal.ToType.mk.injective hEq)
    exact htoOrd_mono.injective (Order.succ_injective h1)
  have heqI : #I = #Γ := by rw [Cardinal.mk_toType, Cardinal.card_ord, hΓ]
  let e : I ≃ Γ := (Cardinal.eq.1 heqI).some
  let recStep (α : I) (f : ∀ β < α, Set Γ) : Set Γ :=
    if h0 : α = botI then dualCl X K ∅
    else if hsucc : ∃ β : I, α = succI β then
      let β := hsucc.choose
      dualCl X K (insert (e β) (f β (hsucc.choose_spec ▸ hlt_succ β)))
    else ⋃ β : Iio α, f β.val β.property
  let A : I → Set Γ := wellFounded_lt.fix recStep
  have hA_eq : ∀ α : I, A α = recStep α (fun β _ ↦ A β) :=
    fun α ↦ wellFounded_lt.fix_eq recStep α
  have hA_bot : A botI = dualCl X K ∅ := by
    rw [hA_eq botI]; simp only [iUnion_coe_set, mem_Iio, dite_eq_ite, ↓reduceIte, recStep]
  have hA_succ : ∀ β : I, A (succI β) = dualCl X K (insert (e β) (A β)) := fun β ↦ by
    have h0 : succI β ≠ botI := ne_of_gt (lt_of_le_of_lt (hbot_le β) (hlt_succ β))
    have hsucc : ∃ γ : I, succI β = succI γ := ⟨β, rfl⟩
    have hγ : hsucc.choose = β := hsucc_inj hsucc.choose_spec.symm
    rw [hA_eq (succI β)]
    dsimp only [recStep]
    rw [dite_eq_right_of_eq_false (eq_false h0), dite_eq_left_of_eq_true (eq_true hsucc)]
    simp only [hγ]
  have hA_lim : ∀ δ : I, δ ≠ botI → (∀ β, δ ≠ succI β) → A δ = ⋃ β : Iio δ, A β.val := by
    intro δ h0 hns
    have hnot : ¬∃ β : I, δ = succI β := fun ⟨β, hβ⟩ ↦ hns β hβ
    rw [hA_eq δ]
    dsimp only [recStep]
    rw [dite_eq_right_of_eq_false (eq_false h0), dite_eq_right_of_eq_false (eq_false hnot)]
  have hIio_lt : ∀ α : I, #(Iio α) < κ := fun α ↦ by
    have hcard : (toOrd α).card < κ := Cardinal.lt_ord.1 (htoOrd_lt α)
    have hsub : #(Iio α) ≤ #(toOrd α).ToType := by
      refine Cardinal.mk_le_of_injective (f := fun β : Iio α ↦
        Ordinal.ToType.mk ⟨toOrd β.val, htoOrd_mono (mem_Iio.1 β.property)⟩) ?_
      intro β₁ β₂ hEq
      exact Subtype.ext (htoOrd_mono.injective (Subtype.mk.inj (Ordinal.ToType.mk.injective hEq)))
    rw [Cardinal.mk_toType] at hsub
    exact lt_of_le_of_lt hsub hcard
  have hinv : ∀ α : I,
      (∀ L : List (Γ × ℚ × ℚ), (∀ t ∈ L, t.1 ∈ A α) →
        witnessSupp X L ⊆ A α ∧ witnessSupp K L ⊆ A α) ∧
      (∀ β ≤ α, A β ⊆ A α) ∧
      #(A α) ≤ max #(Iio α) ℵ₀ := by
    intro α
    induction α using WellFoundedLT.induction with
    | ind α ih =>
      by_cases h0 : α = botI
      · subst h0
        rw [hA_bot]
        refine ⟨dualCl_good X K ∅, fun β hβ ↦ ?_,
          (mk_dualCl_le hXcnt hKcnt ∅).trans (max_le (by simp) (le_max_right _ _))⟩
        have hEq : β = botI := le_antisymm hβ (hbot_le β)
        subst hEq; rw [hA_bot]
      · by_cases hsucc : ∃ β : I, α = succI β
        · rcases hsucc with ⟨β, rfl⟩
          have hβih := ih β (hlt_succ β)
          have hsub_β : A β ⊆ A (succI β) := by
            rw [hA_succ]
            exact (subset_insert (e β) (A β)).trans (subset_dualCl X K _)
          refine ⟨by rw [hA_succ]; exact dualCl_good X K _, fun γ hγ ↦ ?_, ?_⟩
          · rcases hγ.eq_or_lt with rfl | hγlt
            · exact subset_rfl
            · have hγβ : γ ≤ β := by
                by_contra hlt; push Not at hlt
                exact (not_lt_of_ge ((hsucc_le β γ).2 hlt)) hγlt
              exact (hβih.2.1 γ hγβ).trans hsub_β
          · rw [hA_succ]
            have hIio_mono : #(Iio β) ≤ #(Iio (succI β)) :=
              Cardinal.mk_le_mk_of_subset (Iio_subset_Iio (hlt_succ β).le)
            have hμinf : ℵ₀ ≤ max #(Iio (succI β)) ℵ₀ := le_max_right _ _
            have hins : #(insert (e β) (A β) : Set Γ) ≤ max #(Iio (succI β)) ℵ₀ := by
              calc #(insert (e β) (A β) : Set Γ)
                  ≤ #(A β) + 1 := Cardinal.mk_insert_le
                _ ≤ max #(Iio (succI β)) ℵ₀ + 1 :=
                    add_le_add (hβih.2.2.trans (max_le_max_right _ hIio_mono)) le_rfl
                _ ≤ max #(Iio (succI β)) ℵ₀ + max #(Iio (succI β)) ℵ₀ :=
                    add_le_add le_rfl (one_le_aleph0.trans hμinf)
                _ = max #(Iio (succI β)) ℵ₀ := Cardinal.add_eq_self hμinf
            exact (mk_dualCl_le hXcnt hKcnt _).trans (max_le hins hμinf)
        · have hns : ∀ β, α ≠ succI β := fun β h ↦ hsucc ⟨β, h⟩
          have hAlim := hA_lim α h0 hns
          refine ⟨fun L hL ↦ ?_, fun β hβ ↦ ?_, ?_⟩
          · have hbdd : ∃ β₀ : Iio α, ∀ t ∈ L, t.1 ∈ A β₀.val := by
              induction L with
              | nil =>
                have hbotlt : botI < α := lt_of_le_of_ne (hbot_le α) (Ne.symm h0)
                exact ⟨⟨botI, mem_Iio.2 hbotlt⟩, fun _ h ↦ (List.not_mem_nil h).elim⟩
              | cons a l ihl =>
                have ha : a.1 ∈ ⋃ β : Iio α, A β.val := hAlim ▸ hL a List.mem_cons_self
                obtain ⟨β₁, hβ₁⟩ := mem_iUnion.1 ha
                obtain ⟨β₂, hβ₂⟩ := ihl (fun t ht ↦ hL t (List.mem_cons_of_mem a ht))
                let m : Iio α := ⟨max β₁.val β₂.val,
                  mem_Iio.2 (max_lt (mem_Iio.1 β₁.property) (mem_Iio.1 β₂.property))⟩
                refine ⟨m, fun t ht ↦ ?_⟩
                rcases List.mem_cons.1 ht with rfl | htl
                · exact (ih m.val (mem_Iio.1 m.property)).2.1 β₁.val (le_max_left _ _) hβ₁
                · exact (ih m.val (mem_Iio.1 m.property)).2.1 β₂.val (le_max_right _ _) (hβ₂ t htl)
            obtain ⟨β₀, hβ₀⟩ := hbdd
            have hg := (ih β₀.val (mem_Iio.1 β₀.property)).1 L hβ₀
            have hsub : A β₀.val ⊆ A α := by
              rw [hAlim]; exact subset_iUnion (fun β : Iio α ↦ A β.val) β₀
            exact ⟨hg.1.trans hsub, hg.2.trans hsub⟩
          · rcases hβ.eq_or_lt with rfl | hβlt
            · exact subset_rfl
            · rw [hAlim]; exact subset_iUnion (fun γ : Iio α ↦ A γ.val) ⟨β, mem_Iio.2 hβlt⟩
          · rw [hAlim]
            let μ : Cardinal.{u} := max #(Iio α) ℵ₀
            have hμinf : ℵ₀ ≤ μ := le_max_right _ _
            calc #(⋃ β : Iio α, A β.val : Set Γ)
                ≤ Cardinal.sum (fun β : Iio α ↦ #(A β.val)) := Cardinal.mk_iUnion_le_sum_mk
              _ ≤ Cardinal.sum (fun _ : Iio α ↦ μ) := Cardinal.sum_le_sum _ _ fun β ↦
                  (ih β.val (mem_Iio.1 β.property)).2.2.trans
                    (max_le_max_right _ (Cardinal.mk_le_mk_of_subset
                      (Iio_subset_Iio (mem_Iio.1 β.property).le)))
              _ = #(Iio α) * μ := by simp only [sum_const, lift_eq_id, id_eq]
              _ ≤ μ * μ := mul_le_mul' (le_max_left _ _) le_rfl
              _ = μ := Cardinal.mul_eq_self hμinf
  refine ⟨I, inferInstance, inferInstance, botI, succI, A, hbot_le, hlt_succ, hsucc_le,
    fun α ↦ (hinv α).1, fun α β hαβ ↦ (hinv β).2.1 α hαβ,
    fun α ↦ (hinv α).2.2.trans_lt (max_lt (hIio_lt α) hκinf), ?_, hA_lim⟩
  refine eq_univ_of_forall fun γ ↦ mem_iUnion.2 ⟨succI (e.symm γ), ?_⟩
  rw [hA_succ]
  exact subset_dualCl X K _ (by simp only [Equiv.apply_symm_apply, mem_insert_iff, true_or])

/-- Given a continuous filtration `(A α)` covering `Γ` and open `U ⊆ X`, every `x ∈ U` has a least
stage `α₀` with `r α₀ x ∈ U`, which must be either `botI` or a successor `succI β` (with
`r (succI β) x ∉ Xsub β`). -/
private lemma exists_min_retract_stage {Γ : Type u} {X : Set (Γ → ℝ)} {U : Set X} (hUo : IsOpen U)
    {I : Type u} [LinearOrder I] [WellFoundedLT I] {botI : I} {succI : I → I} {A : I → Set Γ}
    (hbot_le : ∀ α, botI ≤ α) (hlt_succ : ∀ α, α < succI α) (hAmono : Monotone A)
    (hAcov : ⋃ α, A α = Set.univ)
    (hAlim : ∀ δ, δ ≠ botI → (∀ β, δ ≠ succI β) → A δ = ⋃ β : Iio δ, A β.val)
    {hrX : ∀ α : I, ∀ x : X, coordRetract (A α) x.val ∈ X}
    {x : X} (hxU : x ∈ U) :
    let r : I → X → X := fun α y ↦ ⟨coordRetract (A α) y.val, hrX α y⟩
    r botI x ∈ U ∨ ∃ β : I, r (succI β) x ∈ U ∧ ¬coordSupp (r (succI β) x).val ⊆ A β := by
  intro r
  classical
  obtain ⟨O, hOo, hOU⟩ := isOpen_induced_iff.1 hUo
  have hxO : x.val ∈ O := by rw [← hOU] at hxU; exact hxU
  have hOnhd : O ∈ 𝓝 x.val := hOo.mem_nhds hxO
  rw [nhds_pi, Filter.mem_pi] at hOnhd
  obtain ⟨F, hFfin, P, hP, hFO⟩ := hOnhd
  have hFcov : ∀ γ ∈ F, ∃ α : I, γ ∈ A α := fun γ _ ↦
    mem_iUnion.1 (hAcov.symm ▸ mem_univ γ)
  choose αF hαF using fun γ : F ↦ hFcov γ.val γ.property
  have hFne : ∃ α : I, ∀ γ ∈ F, γ ∈ A α := by
    let Fs : Finset F := hFfin.toFinset.attach.image fun γ ↦
      ⟨γ.val, hFfin.mem_toFinset.1 γ.property⟩
    rcases Fs.eq_empty_or_nonempty with hemp | hne
    · refine ⟨botI, fun γ hγ ↦ ?_⟩
      have hmem : (⟨γ, hγ⟩ : F) ∈ Fs := Finset.mem_image.2
        ⟨⟨γ, hFfin.mem_toFinset.2 hγ⟩, Finset.mem_attach _ _, rfl⟩
      exact (Finset.notMem_empty _ (hemp ▸ hmem)).elim
    · let m := (Fs.image αF).max' (hne.image _)
      refine ⟨m, fun γ hγ ↦ hAmono ?_ (hαF ⟨γ, hγ⟩)⟩
      have hmem : (⟨γ, hγ⟩ : F) ∈ Fs := Finset.mem_image.2
        ⟨⟨γ, hFfin.mem_toFinset.2 hγ⟩, Finset.mem_attach _ _, rfl⟩
      exact Finset.le_max' _ _ (Finset.mem_image_of_mem _ hmem)
  obtain ⟨α₁, hα₁⟩ := hFne
  have hS_ne : {α : I | r α x ∈ U}.Nonempty := by
    refine ⟨α₁, ?_⟩
    rw [← hOU]
    refine hFO fun γ hγ ↦ ?_
    have hγA := hα₁ γ hγ
    simpa [r, coordRetract, hγA] using mem_of_mem_nhds (hP γ)
  let α₀ : I := (wellFounded_lt (α := I)).min _ hS_ne
  have hα₀U : r α₀ x ∈ U := (wellFounded_lt (α := I)).min_mem _ hS_ne
  have hα₀min : ∀ β < α₀, r β x ∉ U := fun β hβ hmem ↦
    (wellFounded_lt (α := I)).not_lt_min _ hmem hβ
  by_cases h0 : α₀ = botI
  · exact Or.inl (h0 ▸ hα₀U)
  · by_cases hsucc : ∃ β : I, α₀ = succI β
    · rcases hsucc with ⟨β, hβeq⟩
      have hβlt : β < α₀ := hβeq ▸ hlt_succ β
      refine Or.inr ⟨β, hβeq ▸ hα₀U, fun hsub ↦ hα₀min β hβlt ?_⟩
      have hEq : r β x = r (succI β) x := by
        apply Subtype.ext; funext γ
        by_cases hγ : γ ∈ A β
        · have hγs : γ ∈ A (succI β) := hAmono (hlt_succ β).le hγ
          simp only [coordRetract, hγ, ↓reduceIte, hγs, r]
        · have h0' : (r (succI β) x).val γ = 0 := by by_contra hne; exact hγ (hsub hne)
          simp only [r, coordRetract, hγ, ↓reduceIte]
          exact h0'.symm
      exact hEq.symm ▸ hβeq ▸ hα₀U
    · exfalso
      have hns : ∀ β, α₀ ≠ succI β := fun β h ↦ hsucc ⟨β, h⟩
      have hAlim₀ := hAlim α₀ h0 hns
      have hrα₀O : (r α₀ x).val ∈ O := by rw [← hOU] at hα₀U; exact hα₀U
      have hOnhd' : O ∈ 𝓝 (r α₀ x).val := hOo.mem_nhds hrα₀O
      rw [nhds_pi, Filter.mem_pi] at hOnhd'
      obtain ⟨F', hF'fin, P', hP', hF'O⟩ := hOnhd'
      let FA' : Finset Γ := (hF'fin.inter_of_left (A α₀)).toFinset
      have hpickβ : ∀ γ : FA', ∃ β : Iio α₀, γ.val ∈ A β.val := fun γ ↦ by
        have hγA : γ.val ∈ A α₀ := ((hF'fin.inter_of_left (A α₀)).mem_toFinset.1 γ.property).2
        rw [hAlim₀] at hγA
        exact mem_iUnion.1 hγA
      choose βF hβF using hpickβ
      have hexβ : ∃ β < α₀, ∀ γ ∈ FA', γ ∈ A β := by
        rcases FA'.eq_empty_or_nonempty with hemp | hne
        · exact ⟨botI, lt_of_le_of_ne (hbot_le α₀) (Ne.symm h0),
            fun γ hγ ↦ (Finset.notMem_empty _ (hemp ▸ hγ)).elim⟩
        · let Bset : Finset I := FA'.attach.image fun γ ↦ (βF γ).val
          have hBne : Bset.Nonempty := by
            obtain ⟨γ, hγ⟩ := hne
            exact ⟨(βF ⟨γ, hγ⟩).val, Finset.mem_image.2 ⟨⟨γ, hγ⟩, Finset.mem_attach _ _, rfl⟩⟩
          let β₀ : I := Bset.max' hBne
          have hβ₀lt : β₀ < α₀ := by
            have hmem : β₀ ∈ Bset := Finset.max'_mem Bset hBne
            obtain ⟨γ, _, hEq⟩ := Finset.mem_image.1 hmem
            exact hEq ▸ mem_Iio.1 (βF γ).property
          refine ⟨β₀, hβ₀lt, fun γ hγ ↦ hAmono ?_ (hβF ⟨γ, hγ⟩)⟩
          exact Finset.le_max' Bset _ (Finset.mem_image.2
            ⟨⟨γ, hγ⟩, Finset.mem_attach _ _, rfl⟩)
      obtain ⟨β₀, hβ₀lt, hβ₀cov⟩ := hexβ
      apply hα₀min β₀ hβ₀lt
      rw [← hOU]
      refine hF'O fun γ hγF' ↦ ?_
      by_cases hγA₀ : γ ∈ A α₀
      · have hγβ₀ : γ ∈ A β₀ := hβ₀cov γ ((hF'fin.inter_of_left (A α₀)).mem_toFinset.2
          ⟨hγF', hγA₀⟩)
        have hEq : (r β₀ x).val γ = (r α₀ x).val γ := by simp only [coordRetract, hγβ₀, ↓reduceIte,
            hγA₀, r]
        rw [hEq]; exact mem_of_mem_nhds (hP' γ)
      · have hγnotβ₀ : γ ∉ A β₀ := fun h ↦ hγA₀ (hAmono hβ₀lt.le h)
        have hEq : (r β₀ x).val γ = (r α₀ x).val γ := by simp only [coordRetract, hγnotβ₀,
            ↓reduceIte, hγA₀, r]
        rw [hEq]; exact mem_of_mem_nhds (hP' γ)

/-- Core inductive theorem: every open subset of a compact subspace of `Σ(ℝ^Γ)` admits a
point-countable open cover by sets with compact closure inside `U`. -/
private theorem sigmaProduct_compact_open_pointCountable (κ : Cardinal.{u}) :
    ∀ (Γ : Type u), #Γ = κ →
      ∀ (X : Set (Γ → ℝ)), IsCompact X → (∀ x ∈ X, (coordSupp x).Countable) →
      ∀ (U : Set X), IsOpen U →
        ∃ (ι : Type u) (W : ι → Set X),
          (∀ i, IsOpen (W i)) ∧
          (∀ i, closure (W i) ⊆ U ∧ IsCompact (closure (W i))) ∧
          (∀ x : X, {i : ι | x ∈ W i}.Countable) ∧
          (⋃ i, W i) = U := by
  induction κ using WellFoundedLT.induction with
  | ind κ ih =>
    classical
    intro Γ hΓ X hXcomp hXcnt U hUo
    have : CompactSpace X := isCompact_iff_compactSpace.1 hXcomp
    have hXc : IsClosed X := hXcomp.isClosed
    by_cases hcnt : κ ≤ ℵ₀
    · -- Base case: `#Γ ≤ ℵ₀`, so `X` is second countable.
      have : Countable Γ := Cardinal.mk_le_aleph0_iff.1 (hΓ ▸ hcnt)
      have : SecondCountableTopology (Γ → ℝ) := inferInstance
      have : SecondCountableTopology X := inferInstance
      let ℬ := countableBasis X
      have hB : IsTopologicalBasis ℬ := isBasis_countableBasis X
      have hBc : ℬ.Countable := countable_countableBasis X
      let ι : Type u := {B : ℬ // closure B.val ⊆ U}
      let W : ι → Set X := fun i ↦ i.val.val
      have : Countable ℬ := hBc.to_subtype
      have : Countable ι := inferInstance
      refine ⟨ι, W, fun i ↦ hB.isOpen i.val.property,
        fun i ↦ ⟨i.property, isClosed_closure.isCompact⟩,
        fun _ ↦ Set.to_countable _, ?_⟩
      refine Subset.antisymm (iUnion_subset fun i ↦ subset_closure.trans i.property) fun x hxU ↦ ?_
      obtain ⟨K, hKnhd, hKc, hKU⟩ := exists_mem_nhds_isClosed_subset (hUo.mem_nhds hxU)
      obtain ⟨V, hVK, hVo, hxV⟩ := mem_nhds_iff.1 hKnhd
      obtain ⟨B, hBℬ, hxB, hBV⟩ := hB.exists_subset_of_mem_open hxV hVo
      have hBcl : closure B ⊆ U := (closure_minimal (hBV.trans hVK) hKc).trans hKU
      exact mem_iUnion.2 ⟨⟨⟨B, hBℬ⟩, hBcl⟩, hxB⟩
    · -- Inductive step: `ℵ₀ < κ`.
      have hκinf : ℵ₀ < κ := lt_of_not_ge hcnt
      let K : Set (Γ → ℝ) := X \ (Subtype.val '' U)
      have hKc : IsClosed K := by
        obtain ⟨O, hOo, hOU⟩ := isOpen_induced_iff.1 hUo
        have hKeq : K = X ∩ Oᶜ := by
          ext z
          simp only [K, Set.mem_sdiff, mem_image, Subtype.exists, exists_and_right, exists_eq_right,
            mem_inter_iff, mem_compl_iff]
          exact ⟨fun ⟨hzX, hnot⟩ ↦ ⟨hzX, fun hzO ↦ hnot ⟨hzX, by rwa [← hOU]⟩⟩,
            fun ⟨hzX, hznotO⟩ ↦ ⟨hzX, fun ⟨_, hzU⟩ ↦ hznotO (by rwa [← hOU] at hzU)⟩⟩
        exact hKeq ▸ hXc.inter hOo.isClosed_compl
      have hKcnt : ∀ x ∈ K, (coordSupp x).Countable := fun x hx ↦ hXcnt x hx.1
      obtain ⟨I, _, _, botI, succI, A, hbot_le, hlt_succ, hsucc_le, hAgood, hAmono, hAcard, hAcov,
        hAlim⟩ := exists_continuous_good_filtration hκinf hΓ hXcnt hKcnt
      -- Retractions `r α : X → X` preserving `X` and `K`.
      have hrX : ∀ α : I, ∀ x : X, coordRetract (A α) x.val ∈ X := fun α x ↦
        coordRetract_mem_of_closed hXc (fun L hL ↦ (hAgood α L hL).1) x.property
      have hrK : ∀ α : I, ∀ x : X, x ∉ U → coordRetract (A α) x.val ∈ K := fun α x hxU ↦
        coordRetract_mem_of_closed hKc (fun L hL ↦ (hAgood α L hL).2)
          ⟨x.property, fun ⟨y, hyU, hyx⟩ ↦ hxU (Subtype.ext hyx ▸ hyU)⟩
      let r (α : I) (x : X) : X := ⟨coordRetract (A α) x.val, hrX α x⟩
      have hr_cont : ∀ α : I, Continuous (r α) := fun α ↦
        ((continuous_coordRetract (A α)).comp continuous_subtypeVal).subtype_mk _
      have hr_preU : ∀ α : I, ∀ x : X, r α x ∈ U → x ∈ U := by
        intro α x hrx
        by_contra hxnot
        exact (hrK α x hxnot).2 ⟨r α x, hrx, rfl⟩
      -- Subspaces `X_α := {x : X | coordSupp x.val ⊆ A α}` and IH application helper.
      let Xsub (α : I) : Set X := {x : X | coordSupp x.val ⊆ A α}
      have hXsub_closed : ∀ α : I, IsClosed (Xsub α) := fun α ↦ by
        have hEq : Xsub α = ⋂ γ ∈ (A α)ᶜ, {x : X | x.val γ = 0} := by
          ext x
          simp only [Xsub, coordSupp, mem_ofPred_eq, mem_iInter, mem_compl_iff]
          exact ⟨fun hsub γ hγ ↦ by by_contra hne; exact hγ (hsub hne),
            fun h γ hne ↦ by by_contra hγ; exact hne (h γ hγ)⟩
        rw [hEq]
        exact isClosed_biInter fun γ _ ↦
          isClosed_singleton.preimage ((continuous_apply γ).comp continuous_subtypeVal)
      have hr_mem_Xsub : ∀ α : I, ∀ x : X, r α x ∈ Xsub α := fun α x γ hne ↦ by
        by_contra hγ
        exact hne (by simp only [coordRetract, hγ, ↓reduceIte, r])
      -- Apply the induction hypothesis to any open subset `V` of `Xsub α`.
      have hIH_on : ∀ (α : I) (V : Set (Xsub α)), IsOpen V →
          ∃ (ι : Type u) (W : ι → Set (Xsub α)),
            (∀ i, IsOpen (W i)) ∧
            (∀ i, closure (W i) ⊆ V) ∧
            (∀ x : Xsub α, {i : ι | x ∈ W i}.Countable) ∧
            (⋃ i, W i) = V := fun α V hVo ↦ by
        let res : Xsub α → (A α → ℝ) := fun x γ ↦ x.val.val γ.val
        have hres_cont : Continuous res :=
          continuous_pi fun γ ↦ ((continuous_apply γ.val).comp continuous_subtypeVal).comp
            continuous_subtypeVal
        have hres_inj : Injective res := by
          intro x y hEq
          apply Subtype.ext; apply Subtype.ext; funext γ
          by_cases hγ : γ ∈ A α
          · exact congrFun hEq ⟨γ, hγ⟩
          · have hx0 : x.val.val γ = 0 := by by_contra hne; exact hγ (x.property hne)
            have hy0 : y.val.val γ = 0 := by by_contra hne; exact hγ (y.property hne)
            rw [hx0, hy0]
        have : CompactSpace (Xsub α) := isCompact_iff_compactSpace.1 (hXsub_closed α).isCompact
        have hres_emb : IsEmbedding res := hres_cont.isClosedEmbedding hres_inj |>.isEmbedding
        let Y : Set (A α → ℝ) := range res
        have hYcomp : IsCompact Y := isCompact_range hres_cont
        have hYcnt : ∀ y ∈ Y, (coordSupp y).Countable := by
          rintro _ ⟨x, rfl⟩
          have hsub : coordSupp (res x) ⊆ Subtype.val ⁻¹' coordSupp x.val.val := fun γ hγ ↦ hγ
          exact ((hXcnt x.val.val x.val.property).preimage Subtype.val_injective).mono hsub
        let eY : Xsub α ≃ₜ Y := hres_emb.toHomeomorph
        let VY : Set Y := eY '' V
        have hVYo : IsOpen VY := eY.isOpenMap V hVo
        obtain ⟨ι, WY, hWYo, hWYcl, hWYcnt, hWYcov⟩ :=
          ih #(A α) (hAcard α) (A α) rfl Y hYcomp hYcnt VY hVYo
        refine ⟨ι, fun i ↦ eY ⁻¹' (WY i), fun i ↦ (hWYo i).preimage eY.continuous, fun i ↦ ?_,
          fun x ↦ hWYcnt (eY x), ?_⟩
        · rw [← eY.preimage_closure]
          intro x hx
          have : eY x ∈ eY '' V := (hWYcl i).1 hx
          obtain ⟨y, hyV, hyx⟩ := this
          exact (eY.injective hyx) ▸ hyV
        · rw [← preimage_iUnion, hWYcov, eY.preimage_image]
      -- Base layer at `botI`: `Ubot := Subtype.val ⁻¹' U` inside `Xsub botI`.
      let Ubot : Set (Xsub botI) := Subtype.val ⁻¹' U
      have hUboto : IsOpen Ubot := hUo.preimage continuous_subtypeVal
      obtain ⟨ι₀, W₀, hW₀o, hW₀cl, hW₀cnt, hW₀cov⟩ := hIH_on botI Ubot hUboto
      -- Successor layers at `β : I`: `Subtype.val ⁻¹' (U \ Xsub β)` inside `Xsub (succI β)`.
      have hsucc_layer : ∀ β : I,
          ∃ (ι : Type u) (W : ι → Set (Xsub (succI β))),
            (∀ i, IsOpen (W i)) ∧
            (∀ i, closure (W i) ⊆ Subtype.val ⁻¹' (U \ Xsub β)) ∧
            (∀ x : Xsub (succI β), {i : ι | x ∈ W i}.Countable) ∧
            (⋃ i, W i) = Subtype.val ⁻¹' (U \ Xsub β) := fun β ↦
        hIH_on (succI β) (Subtype.val ⁻¹' (U \ Xsub β))
          ((hUo.sdiff (hXsub_closed β)).preimage continuous_subtypeVal)
      choose ιS WS hWSo hWScl hWScnt hWScov using hsucc_layer
      -- Pull back along `r botI` and `r (succI β)` into `X`.
      let rSub (α : I) (x : X) : Xsub α := ⟨r α x, hr_mem_Xsub α x⟩
      have hrSub_cont : ∀ α : I, Continuous (rSub α) := fun α ↦ (hr_cont α).subtype_mk _
      let ι : Type u := ι₀ ⊕ (β : I) × ιS β
      let W : ι → Set X := fun
        | Sum.inl i => rSub botI ⁻¹' (W₀ i)
        | Sum.inr ⟨β, i⟩ => rSub (succI β) ⁻¹' (WS β i)
      refine ⟨ι, W, ?_, ?_, ?_, ?_⟩
      · rintro (i | ⟨β, i⟩)
        · exact (hW₀o i).preimage (hrSub_cont botI)
        · exact (hWSo β i).preimage (hrSub_cont (succI β))
      · rintro (i | ⟨β, i⟩)
        · refine ⟨fun x hx ↦ ?_, isClosed_closure.isCompact⟩
          have h1 : rSub botI x ∈ closure (W₀ i) :=
            (hrSub_cont botI).closure_preimage_subset (W₀ i) hx
          exact hr_preU botI x (hW₀cl i h1)
        · refine ⟨fun x hx ↦ ?_, isClosed_closure.isCompact⟩
          have h1 : rSub (succI β) x ∈ closure (WS β i) :=
            (hrSub_cont (succI β)).closure_preimage_subset (WS β i) hx
          exact hr_preU (succI β) x (hWScl β i h1).1
      · -- Point-countability at `x : X`.
        intro x
        let J : Set I := {β : I | (coordSupp x.val ∩ (A (succI β) \ A β)).Nonempty}
        have hJcnt : J.Countable := by
          have hpick : ∀ β : J, ∃ γ : coordSupp x.val, γ.val ∈ A (succI β.val) \ A β.val :=
            fun β ↦ by
              obtain ⟨γ, hγ1, hγ2⟩ := β.property
              exact ⟨⟨γ, hγ1⟩, hγ2⟩
          choose γ hγ using hpick
          have hγinj : Injective γ := by
            intro β₁ β₂ hEq
            rcases lt_trichotomy β₁.val β₂.val with hlt | hEq' | hgt
            · have hsub : A (succI β₁.val) ⊆ A β₂.val := hAmono ((hsucc_le β₁.val β₂.val).2 hlt)
              exact False.elim ((hγ β₂).2 (hsub (hEq ▸ (hγ β₁).1)))
            · exact Subtype.ext hEq'
            · have hsub : A (succI β₂.val) ⊆ A β₁.val := hAmono ((hsucc_le β₂.val β₁.val).2 hgt)
              exact False.elim ((hγ β₁).2 (hsub (hEq.symm ▸ (hγ β₂).1)))
          have : Countable (coordSupp x.val) := (hXcnt x.val x.property).to_subtype
          exact countable_coe_iff.1 (Function.Injective.countable hγinj)
        have hsub : {i : ι | x ∈ W i} ⊆
            (Sum.inl '' {i : ι₀ | rSub botI x ∈ W₀ i}) ∪
            (⋃ β ∈ J, (fun i : ιS β ↦ Sum.inr ⟨β, i⟩) ''
              {i : ιS β | rSub (succI β) x ∈ WS β i}) := by
          rintro (i | ⟨β, i⟩) hxW
          · exact Or.inl ⟨i, hxW, rfl⟩
          · refine Or.inr (mem_iUnion₂.2 ⟨β, ?_, i, hxW, rfl⟩)
            have hnotXβ : r (succI β) x ∉ Xsub β := (hWScl β i (subset_closure hxW)).2
            have hnotSub : ¬coordSupp (r (succI β) x).val ⊆ A β := hnotXβ
            rw [not_subset] at hnotSub
            obtain ⟨γ, hγsupp, hγnotAβ⟩ := hnotSub
            have hγA : γ ∈ A (succI β) := hr_mem_Xsub (succI β) x hγsupp
            have hγx : x.val γ ≠ 0 := by
              intro hx0
              exact hγsupp (by simp only [coordRetract, hγA, ↓reduceIte, hx0, r])
            exact ⟨γ, hγx, hγA, hγnotAβ⟩
        exact (((hW₀cnt (rSub botI x)).image _).union
          (hJcnt.biUnion fun β _ ↦ (hWScnt β (rSub (succI β) x)).image _)).mono hsub
      -- Coverage: `⋃ i, W i = U`.
      · refine Subset.antisymm ?_ fun x hxU ↦ ?_
        · refine iUnion_subset ?_
          rintro (i | ⟨β, i⟩) x hx
          · exact hr_preU botI x (hW₀cl i (subset_closure hx))
          · exact hr_preU (succI β) x (hWScl β i (subset_closure hx)).1
        · rcases exists_min_retract_stage hUo hbot_le hlt_succ hAmono hAcov hAlim (hrX := hrX) hxU
            with hbotU | ⟨β, hsuccU, hnotXβ⟩
          · have hmem : rSub botI x ∈ ⋃ i, W₀ i := hW₀cov.symm ▸ hbotU
            obtain ⟨i, hi⟩ := mem_iUnion.1 hmem
            exact mem_iUnion.2 ⟨Sum.inl i, hi⟩
          · have hmem : rSub (succI β) x ∈ ⋃ i, WS β i :=
              hWScov β |>.symm ▸ ⟨hsuccU, hnotXβ⟩
            obtain ⟨i, hi⟩ := mem_iUnion.1 hmem
            exact mem_iUnion.2 ⟨Sum.inr ⟨β, i⟩, hi⟩

end YakovlevHelpers

/-- **Yakovlev's theorem (1980)** (ZFC): every open subset `U` of a Corson compact space `X` admits
a point-countable open cover `(W_i)` with each `closure (W_i)` compact and contained in `U`. -/
theorem corsonCompact_open_pointCountable_compactClosure
    {X : Type u} [TopologicalSpace X] [hC : CorsonCompactSpace X]
    {U : Set X} (hUo : IsOpen U) :
    ∃ (ι : Type u) (W : ι → Set X),
      (∀ i, IsOpen (W i)) ∧
      (∀ i, closure (W i) ⊆ U ∧ IsCompact (closure (W i))) ∧
      (∀ x : X, {i : ι | x ∈ W i}.Countable) ∧
      (⋃ i, W i) = U := by
  classical
  have : CompactSpace X := hC.out.1
  have : T2Space X := hC.out.2.1
  obtain ⟨Γ, e, hemb, hsupp⟩ := hC.out.2.2
  let Y : Set (Γ → ℝ) := range e
  have hYcomp : IsCompact Y := isCompact_range hemb.continuous
  have hYcnt : ∀ y ∈ Y, (coordSupp y).Countable := by
    rintro _ ⟨x, rfl⟩; exact hsupp x
  let eY : X ≃ₜ Y := hemb.toHomeomorph
  obtain ⟨ι, WY, hWYo, hWYcl, hWYcnt, hWYcov⟩ :=
    sigmaProduct_compact_open_pointCountable #Γ Γ rfl Y hYcomp hYcnt (eY '' U) (eY.isOpenMap U hUo)
  refine ⟨ι, fun i ↦ eY ⁻¹' (WY i), fun i ↦ (hWYo i).preimage eY.continuous, fun i ↦ ?_,
    fun x ↦ hWYcnt (eY x), ?_⟩
  · refine ⟨?_, isClosed_closure.isCompact⟩
    rw [← eY.preimage_closure]
    intro x hx
    obtain ⟨y, hyU, hyx⟩ := (hWYcl i).1 hx
    exact (eY.injective hyx) ▸ hyU
  · rw [← preimage_iUnion, hWYcov, eY.preimage_image]

/-- **Yakovlev's theorem (1980)** (ZFC): every Corson compactum is hereditarily meta-Lindelöf
(every open family has a point-countable open refinement with the same union). -/
theorem corsonCompact_hereditarilyMetaLindelof
    {X : Type u} [TopologicalSpace X] [CorsonCompactSpace X]
    {I : Type v} {U : I → Set X} (hUo : ∀ i, IsOpen (U i)) :
    ∃ (κ : Type (max u v)) (V : κ → Set X),
      (∀ k, IsOpen (V k)) ∧
      (∀ k, ∃ i : I, V k ⊆ U i) ∧
      (∀ x : X, {k : κ | x ∈ V k}.Countable) ∧
      (⋃ k, V k) = ⋃ i : I, U i := by
  classical
  obtain ⟨ι, W, hWo, hWcl, hWpc, hWcov⟩ :=
    corsonCompact_open_pointCountable_compactClosure (isOpen_iUnion hUo)
  have hfin : ∀ j : ι, ∃ F : Finset I, closure (W j) ⊆ ⋃ i ∈ F, U i := fun j ↦
    (hWcl j).2.elim_finite_subcover U hUo (hWcl j).1
  choose F hF using hfin
  let κ : Type (max u v) := (j : ι) × {i : I // i ∈ F j}
  let V : κ → Set X := fun k ↦ W k.1 ∩ U k.2.val
  refine ⟨κ, V, fun k ↦ (hWo k.1).inter (hUo k.2.val),
    fun k ↦ ⟨k.2.val, inter_subset_right⟩, fun x ↦ ?_, ?_⟩
  · have hJ : {j : ι | x ∈ W j}.Countable := hWpc x
    have hsub : {k : κ | x ∈ V k} ⊆
        ⋃ j ∈ {j : ι | x ∈ W j}, (fun i : {i : I // i ∈ F j} ↦ (⟨j, i⟩ : κ)) ''
          (Set.univ : Set {i : I // i ∈ F j}) := by
      rintro ⟨j, i⟩ ⟨hxW, _⟩
      exact mem_iUnion₂.2 ⟨j, hxW, i, mem_univ _, rfl⟩
    refine (hJ.biUnion fun j _ ↦ ?_).mono hsub
    have : Finite {i : I // i ∈ F j} := (F j).finite_toSet.to_subtype
    exact (Set.finite_univ.image _).countable
  · refine Subset.antisymm
      (iUnion_subset fun k ↦ inter_subset_right.trans (subset_iUnion U k.2.val))
      fun x hx ↦ ?_
    rw [← hWcov] at hx
    obtain ⟨j, hxj⟩ := mem_iUnion.1 hx
    obtain ⟨i, hiF, hxi⟩ := mem_iUnion₂.1 (hF j (subset_closure hxj))
    exact mem_iUnion.2 ⟨⟨j, ⟨i, hiF⟩⟩, hxj, hxi⟩

end TopologyByExample.CompactHausdorff
