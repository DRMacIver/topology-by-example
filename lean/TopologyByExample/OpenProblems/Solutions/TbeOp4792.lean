/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3

/-!
# TBE-OP-4792: Firm `θ`-continuity need not imply `θ`-compactness of `cl_θ(range f)`

We disprove `QagtPartQ3.GansterJafariFirmlyThetaContCharacterization`
(Ganster–Jafari, QAGT 39(2), Question 3.7, p. 4): there exist spaces `X` and `Y` such that
`(Y, τ_θ)` is regular and `T₁`, and a firmly `θ`-continuous map `f : X → Y` whose `θ`-closure
`thetaClosure (range f)` is not `θ`-compact.

## Counterexample

Let `Ω₁ := (Cardinal.aleph.{0} 1).ord.ToType` (the first uncountable ordinal in `Type 0`), and
let `Y := WithTop Ω₁` with its compact Hausdorff order topology `τ₀`. Partition `Ω₁` by
well-founded recursion into limit points (`parity α = none`), odd successors
(`parity α = some true`, forming `O`), and even successors (`parity α = some false`, forming `A`).

Endow `Y` with the simple expansion `τ := τ₀[U₀]` where `U₀ := {⊤} ∪ O`:
1. **`τ_θ = τ₀`:** Every `τ₀`-closed set is `θ`-closed by regularity of `τ₀`. Conversely, if `F`
   is `θ`-closed and `⊤ ∉ F`, then `F` misses `cl_τ(W)` for some `τ`-open `W ∋ ⊤`, which contains
   all limit points above some `α₀`; since every unbounded subset of `Ω₁` has a limit point `λ`
   (and every limit point outside `F` has a `τ₀`-open neighborhood disjoint from `F`), `F` must be
   bounded in `Ω₁`, hence `τ₀`-closed. Thus `thetaTop Y = τ₀` is compact Hausdorff (hence regular
   and `T₁`).
2. **Firm `θ`-continuity:** Let `X := ↥A` carry the discrete topology and `f : X → Y` be inclusion.
   Since `(Y, τ_θ)` is compact, every `θ`-open cover of `Y` has a finite subcover, whose preimages
   form a finite `θ`-open cover of discrete `X`; thus `f` is firmly `θ`-continuous.
3. **Failure of `θ`-compactness:** Every point of `A` is `τ₀`-isolated (hence `τ`-open) and
   disjoint from `U₀`, so `A ∩ cl_τ(U₀) = ∅` and `⊤ ∉ thetaClosure A`. Yet `A ⊆ thetaClosure A` is
   cofinal in `Ω₁`, so `thetaClosure A` is not `τ₀`-closed and hence not compact in the Hausdorff
   space `(Y, τ_θ)`.

This formalization was generated with Gemini 4 Neon in Antigravity and submitted by
Evgenii Pavlov. Codex prepared the submission.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4792

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ3
open Set Filter Topology TopologicalSpace Cardinal

/-- The first uncountable ordinal `ω₁` as a well-ordered type in `Type 0`. -/
abbrev Omega1 : Type := (Cardinal.aleph.{0} 1).ord.ToType

lemma not_countable_omega1 : ¬ Countable Omega1 := by
  intro h
  have hle : #Omega1 ≤ ℵ₀ := Cardinal.mk_le_aleph0
  have heq : #Omega1 = Cardinal.aleph.{0} 1 := by
    rw [← Ordinal.card_type ((· < ·) : Omega1 → Omega1 → Prop), Ordinal.type_toType,
      Cardinal.card_ord]
  rw [heq] at hle
  have hlt : ℵ₀ < Cardinal.aleph.{0} 1 := by
    rw [← Cardinal.aleph_zero]
    exact Cardinal.aleph_lt_aleph.mpr zero_lt_one
  exact not_lt_of_ge hle hlt

lemma countable_Iio_omega1 (α : Omega1) : {β : Omega1 | β < α}.Countable := by
  rw [← Cardinal.le_aleph0_iff_set_countable, ← Cardinal.lt_aleph_one_iff]
  have hlt : Ordinal.typein ((· < ·) : Omega1 → Omega1 → Prop) α < (Cardinal.aleph.{0} 1).ord := by
    simpa only [Ordinal.type_toType] using
      Ordinal.typein_lt_type ((· < ·) : Omega1 → Omega1 → Prop) α
  have hcard : (Ordinal.typein ((· < ·) : Omega1 → Omega1 → Prop) α).card <
      Cardinal.aleph.{0} 1 := Cardinal.lt_ord.mp hlt
  rwa [Ordinal.card_typein] at hcard

instance : Nonempty Omega1 := by
  by_contra h
  rw [not_nonempty_iff] at h
  exact not_countable_omega1 inferInstance

instance : NoMaxOrder Omega1 where
  exists_gt α := by
    by_contra h
    push Not at h
    have huniv : (univ : Set Omega1) ⊆ insert α {β : Omega1 | β < α} := by
      intro β _
      rcases lt_or_eq_of_le (h β) with hlt | rfl
      · exact mem_insert_of_mem _ hlt
      · exact mem_insert _ _
    exact not_countable_omega1
      (countable_univ_iff.mp (((countable_Iio_omega1 α).insert α).mono huniv))

lemma exists_upper_bound_nat (s : ℕ → Omega1) : ∃ b : Omega1, ∀ n, s n < b := by
  have hcount : (⋃ n : ℕ, insert (s n) {β : Omega1 | β < s n}).Countable :=
    countable_iUnion fun n ↦ (countable_Iio_omega1 (s n)).insert (s n)
  have hne : (⋃ n : ℕ, insert (s n) {β : Omega1 | β < s n})ᶜ.Nonempty := by
    by_contra hemp
    rw [not_nonempty_iff_eq_empty, compl_empty_iff] at hemp
    exact not_countable_omega1 (countable_univ_iff.mp (hemp ▸ hcount))
  obtain ⟨b, hb⟩ := hne
  refine ⟨b, fun n ↦ ?_⟩
  by_contra hle
  rw [not_lt] at hle
  apply hb
  refine mem_iUnion.mpr ⟨n, ?_⟩
  rcases lt_or_eq_of_le hle with hlt | rfl
  · exact mem_insert_of_mem _ hlt
  · exact mem_insert _ _

/-- Immediate predecessor relation in `Omega1`. -/
def IsPred (β α : Omega1) : Prop :=
  β < α ∧ ∀ γ : Omega1, β < γ → α ≤ γ

lemma isPred_unique {β₁ β₂ α : Omega1} (h₁ : IsPred β₁ α) (h₂ : IsPred β₂ α) : β₁ = β₂ := by
  rcases lt_trichotomy β₁ β₂ with hlt | rfl | hgt
  · exact absurd (h₁.2 β₂ hlt) (not_le_of_gt h₂.1)
  · rfl
  · exact absurd (h₂.2 β₁ hgt) (not_le_of_gt h₁.1)

/-- Immediate successor in `Omega1`. -/
noncomputable def succO (α : Omega1) : Omega1 :=
  WellFounded.min wellFounded_lt {γ : Omega1 | α < γ} (exists_gt α)

lemma isPred_succO (α : Omega1) : IsPred α (succO α) := by
  refine ⟨WellFounded.min_mem wellFounded_lt {γ : Omega1 | α < γ} (exists_gt α), fun γ hγ ↦ ?_⟩
  by_contra hlt
  rw [not_le] at hlt
  exact WellFounded.not_lt_min wellFounded_lt {γ : Omega1 | α < γ} hγ hlt

/-- Parity classification on `Omega1`: `none` for limits (and `0`), `some true` for odd successors,
`some false` for even successors. -/
noncomputable def parity : Omega1 → Option Bool :=
  WellFounded.fix wellFounded_lt fun α rec ↦ by
    classical
    exact if h : ∃ β : Omega1, IsPred β α then
      match rec (Classical.choose h) (Classical.choose_spec h).1 with
      | some true => some false
      | _ => some true
    else none

lemma parity_eq_none_iff (α : Omega1) : parity α = none ↔ ¬ ∃ β : Omega1, IsPred β α := by
  rw [parity, WellFounded.fix_eq]
  split_ifs with h
  · constructor
    · intro hEq
      change (match parity (Classical.choose h) with
        | some true => some false
        | _ => some true) = none at hEq
      cases hrec : parity (Classical.choose h) with
      | none => simp [hrec] at hEq
      | some b => cases b <;> simp [hrec] at hEq
    · intro hn
      exact False.elim (hn h)
  · exact ⟨fun _ ↦ h, fun _ ↦ rfl⟩

lemma parity_succO (α : Omega1) :
    parity (succO α) = match parity α with
      | some true => some false
      | _ => some true := by
  conv_lhs => rw [parity, WellFounded.fix_eq]
  split_ifs with hex
  · have hEq : Classical.choose hex = α :=
      isPred_unique (Classical.choose_spec hex) (isPred_succO α)
    change (match parity (Classical.choose hex) with
      | some true => some false
      | _ => some true) = _
    rw [hEq]
    rfl
  · exact False.elim (hex ⟨α, isPred_succO α⟩)

lemma exists_odd_in_succ2 (α : Omega1) :
    (α < succO α ∧ parity (succO α) = some true) ∨
    (α < succO (succO α) ∧ parity (succO (succO α)) = some true) := by
  have h1 : α < succO α := (isPred_succO α).1
  have h2 : α < succO (succO α) := h1.trans (isPred_succO (succO α)).1
  cases h : parity α with
  | none => exact Or.inl ⟨h1, by rw [parity_succO, h]⟩
  | some b =>
    cases b
    · exact Or.inl ⟨h1, by rw [parity_succO, h]⟩
    · exact Or.inr ⟨h2, by rw [parity_succO, parity_succO, h]⟩

lemma exists_even_in_succ2 (α : Omega1) :
    (α < succO α ∧ parity (succO α) = some false) ∨
    (α < succO (succO α) ∧ parity (succO (succO α)) = some false) := by
  have h1 : α < succO α := (isPred_succO α).1
  have h2 : α < succO (succO α) := h1.trans (isPred_succO (succO α)).1
  cases h : parity α with
  | none => exact Or.inr ⟨h2, by rw [parity_succO, parity_succO, h]⟩
  | some b =>
    cases b
    · exact Or.inr ⟨h2, by rw [parity_succO, parity_succO, h]⟩
    · exact Or.inl ⟨h1, by rw [parity_succO, h]⟩

lemma succO_lt_of_limit {β lam : Omega1} (hβlam : β < lam) (hlim : parity lam = none) :
    succO β < lam := by
  have hle : succO β ≤ lam := (isPred_succO β).2 lam hβlam
  rcases lt_or_eq_of_le hle with hlt | heq
  · exact hlt
  · exfalso
    exact (parity_eq_none_iff lam).mp hlim ⟨β, heq ▸ isPred_succO β⟩

/-- The underlying type `Y := WithTop Omega1` representing `ω₁ + 1` in `Type 0`. -/
abbrev Y : Type := WithTop Omega1

/-- The standard order topology `τ₀` on `Y = ω₁ + 1`. -/
noncomputable abbrev tau0 : TopologicalSpace Y := Preorder.topology Y

lemma orderTopology_tau0 : @OrderTopology Y tau0 _ := by
  let _ : TopologicalSpace Y := tau0
  exact ⟨rfl⟩

/-- Every open neighborhood of `y : Y` in `tau0` contains an interval `(z, y]` when `∃ z < y`. -/
lemma exists_Ioc_subset_of_isOpen_tau0 {V : Set Y} (hV : @IsOpen Y tau0 V) {y : Y} (hy : y ∈ V)
    (hnotBot : ∃ z : Y, z < y) : ∃ z : Y, z < y ∧ Set.Ioc z y ⊆ V := by
  let _ : TopologicalSpace Y := tau0
  have _ : OrderTopology Y := orderTopology_tau0
  exact exists_Ioc_subset_of_mem_nhds (hV.mem_nhds hy) hnotBot

/-- `(Y, tau0)` is compact (well-founded induction on `Set.Iic y`). -/
lemma compactSpace_tau0 : @CompactSpace Y tau0 := by
  let _ : TopologicalSpace Y := tau0
  have _ : OrderTopology Y := orderTopology_tau0
  have hIic : ∀ y : Y, IsCompact (Set.Iic y) := by
    intro y
    refine @WellFoundedLT.induction Y _ _ (fun y ↦ IsCompact (Set.Iic y)) y fun y ih ↦ ?_
    rw [isCompact_iff_finite_subcover]
    intro ι U hUo hcov
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov (mem_Iic.mpr le_rfl))
    by_cases hnotBot : ∃ z : Y, z < y
    · obtain ⟨z, hzy, hIoc⟩ := exists_Ioc_subset_of_isOpen_tau0 (hUo i₀) hi₀ hnotBot
      have hcovz : Set.Iic z ⊆ ⋃ i, U i := (Iic_subset_Iic.mpr (le_of_lt hzy)).trans hcov
      obtain ⟨t, ht⟩ := (isCompact_iff_finite_subcover.mp (ih z hzy)) U hUo hcovz
      classical
      refine ⟨insert i₀ t, fun x hx ↦ ?_⟩
      by_cases hxz : x ≤ z
      · obtain ⟨i, hit, hxi⟩ := mem_iUnion₂.mp (ht hxz)
        exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_of_mem hit, hxi⟩
      · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self i₀ t, hIoc ⟨lt_of_not_ge hxz, hx⟩⟩
    · push Not at hnotBot
      refine ⟨{i₀}, fun x hx ↦ ?_⟩
      have hxy : x = y := le_antisymm hx (hnotBot x)
      exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_singleton_self i₀, hxy ▸ hi₀⟩
  have huniv : (univ : Set Y) = Set.Iic ⊤ := by ext x; simp
  exact ⟨huniv ▸ hIic ⊤⟩

/-- Odd successors `O ⊆ Y`. -/
def setO : Set Y := {y : Y | ∃ α : Omega1, y = (α : Y) ∧ parity α = some true}

/-- Even successors `A ⊆ Y`. -/
def setA : Set Y := {y : Y | ∃ α : Omega1, y = (α : Y) ∧ parity α = some false}

/-- The added open set `U₀ = {⊤} ∪ O`. -/
def setU0 : Set Y := {⊤} ∪ setO

/-- Simple expansion `τ = τ₀[U₀]` of `tau0` by `setU0`. -/
noncomputable abbrev tauExp : TopologicalSpace Y where
  IsOpen W := ∃ V₁ V₂ : Set Y, @IsOpen Y tau0 V₁ ∧ @IsOpen Y tau0 V₂ ∧ W = V₁ ∪ (V₂ ∩ setU0)
  isOpen_univ := ⟨univ, ∅, @isOpen_univ Y tau0, @isOpen_empty Y tau0, by simp⟩
  isOpen_inter s t := by
    let _ : TopologicalSpace Y := tau0
    rintro ⟨V₁, V₂, hV₁, hV₂, rfl⟩ ⟨W₁, W₂, hW₁, hW₂, rfl⟩
    refine ⟨V₁ ∩ W₁, (V₁ ∩ W₂) ∪ (V₂ ∩ W₁) ∪ (V₂ ∩ W₂),
      hV₁.inter hW₁, ((hV₁.inter hW₂).union (hV₂.inter hW₁)).union (hV₂.inter hW₂), ?_⟩
    ext x
    simp only [mem_inter_iff, mem_union]
    tauto
  isOpen_sUnion S hS := by
    let _ : TopologicalSpace Y := tau0
    choose V₁ V₂ hV₁ hV₂ hEq using hS
    refine ⟨⋃ W, ⋃ hW : W ∈ S, V₁ W hW, ⋃ W, ⋃ hW : W ∈ S, V₂ W hW,
      isOpen_iUnion fun W ↦ isOpen_iUnion fun hW ↦ hV₁ W hW,
      isOpen_iUnion fun W ↦ isOpen_iUnion fun hW ↦ hV₂ W hW, ?_⟩
    ext x
    simp only [mem_sUnion, mem_union, mem_inter_iff, mem_iUnion]
    constructor
    · rintro ⟨W, hWS, hxW⟩
      rw [hEq W hWS] at hxW
      rcases hxW with h1 | ⟨h2, hu⟩
      · exact Or.inl ⟨W, hWS, h1⟩
      · exact Or.inr ⟨⟨W, hWS, h2⟩, hu⟩
    · rintro (⟨W, hWS, h1⟩ | ⟨⟨W, hWS, h2⟩, hu⟩)
      · exact ⟨W, hWS, hEq W hWS ▸ Or.inl h1⟩
      · exact ⟨W, hWS, hEq W hWS ▸ Or.inr ⟨h2, hu⟩⟩

lemma tauExp_le_tau0 : tauExp ≤ tau0 := fun V hV ↦
  ⟨V, ∅, hV, @isOpen_empty Y tau0, by simp⟩

lemma isOpen_tau0_singleton_of_succ {α : Omega1} (h : parity α ≠ none) :
    @IsOpen Y tau0 {(α : Y)} := by
  let _ : TopologicalSpace Y := tau0
  have _ : OrderTopology Y := orderTopology_tau0
  have hex : ∃ β : Omega1, IsPred β α := by
    by_contra hn
    exact h ((parity_eq_none_iff α).mpr hn)
  obtain ⟨β, hβ⟩ := hex
  have heq : ({(α : Y)} : Set Y) = Set.Ioo (β : Y) (succO α : Y) := by
    ext y
    induction y using WithTop.recTopCoe with
    | top =>
      simp only [mem_singleton_iff, WithTop.top_ne_coe, mem_Ioo, not_top_lt, and_false]
    | coe γ =>
      simp only [mem_singleton_iff, WithTop.coe_inj, mem_Ioo, WithTop.coe_lt_coe]
      constructor
      · intro hEq
        rw [hEq]
        exact ⟨hβ.1, (isPred_succO α).1⟩
      · rintro ⟨h1, h2⟩
        have hle1 : α ≤ γ := hβ.2 γ h1
        have hle2 : γ ≤ α := by
          by_contra hgt
          rw [not_le] at hgt
          exact not_le_of_gt h2 ((isPred_succO α).2 γ hgt)
        exact le_antisymm hle2 hle1
  rw [heq]
  exact isOpen_Ioo

/-- Every `tau0`-closed set is `θ`-closed in `(Y, tauExp)`. -/
lemma isThetaClosed_of_isClosed_tau0 {F : Set Y} (hF : @IsClosed Y tau0 F) :
    @IsThetaClosed Y tauExp F := by
  ext x
  constructor
  · intro hx
    by_contra hxF
    let _ : TopologicalSpace Y := tau0
    have _ : OrderTopology Y := orderTopology_tau0
    obtain ⟨C, ⟨hCnhds, hCc⟩, hCFc⟩ :=
      (closed_nhds_basis x).mem_iff.mp (hF.isOpen_compl.mem_nhds hxF)
    obtain ⟨V, hVC, hVo, hxV⟩ := mem_nhds_iff.mp hCnhds
    have hVcl : @closure Y tau0 V ⊆ Fᶜ := (closure_minimal hVC hCc).trans hCFc
    have hVexp : @IsOpen Y tauExp V := tauExp_le_tau0 V hVo
    obtain ⟨y, hyF, hycl⟩ := hx V hVexp hxV
    have hcl_sub : @closure Y tauExp V ⊆ @closure Y tau0 V :=
      @closure_minimal Y tauExp V (@closure Y tau0 V) subset_closure
        ((@isOpen_compl_iff Y _ tauExp).mp
          (tauExp_le_tau0 _ (@isClosed_closure Y tau0 V).isOpen_compl))
    exact hVcl (hcl_sub hycl) hyF
  · intro hx U _ hxU
    exact ⟨x, hx, (@subset_closure Y tauExp U) hxU⟩

/-- Points `< ⊤` outside a `θ`-closed set `F` cannot lie in `closure_{tau0} F`. -/
lemma not_mem_closure_tau0_coe_of_isThetaClosed {F : Set Y} (hF : @IsThetaClosed Y tauExp F)
    {α : Omega1} (hαF : (α : Y) ∉ F) : (α : Y) ∉ @closure Y tau0 F := by
  by_cases hpar : parity α = none
  · have hnotTheta : (α : Y) ∉ @thetaClosure Y tauExp F := by rwa [hF]
    simp only [thetaClosure, mem_ofPred_eq, not_forall, not_nonempty_iff_eq_empty] at hnotTheta
    obtain ⟨W, hWo, hαW, hdisj⟩ := hnotTheta
    obtain ⟨V₁, V₂, hV₁, _, rfl⟩ := hWo
    have hnotU0 : (α : Y) ∉ setU0 := by
      rintro (htop | ⟨β, hEq, hβ⟩)
      · exact WithTop.coe_ne_top htop
      · have hαβ : α = β := WithTop.coe_inj.mp hEq
        rw [hαβ, hβ] at hpar
        cases hpar
    have hαV₁ : (α : Y) ∈ V₁ := by
      rcases hαW with h1 | ⟨_, hu⟩
      · exact h1
      · exact False.elim (hnotU0 hu)
    intro hcl
    obtain ⟨y, hyV₁, hyF⟩ := (@mem_closure_iff Y tau0 (α : Y) F).mp hcl V₁ hV₁ hαV₁
    have hyW : y ∈ @closure Y tauExp (V₁ ∪ (V₂ ∩ setU0)) :=
      (@subset_closure Y tauExp _) (Or.inl hyV₁)
    have hmem : y ∈ F ∩ @closure Y tauExp (V₁ ∪ (V₂ ∩ setU0)) := ⟨hyF, hyW⟩
    rw [hdisj] at hmem
    exact hmem
  · intro hcl
    obtain ⟨y, hy, hyF⟩ := (@mem_closure_iff Y tau0 (α : Y) F).mp hcl {(α : Y)}
      (isOpen_tau0_singleton_of_succ hpar) rfl
    have heq : y = (α : Y) := hy
    exact hαF (heq ▸ hyF)

/-- Every `θ`-closed set in `(Y, tauExp)` is `tau0`-closed. -/
lemma isClosed_tau0_of_isThetaClosed {F : Set Y} (hF : @IsThetaClosed Y tauExp F) :
    @IsClosed Y tau0 F := by
  rw [← @closure_subset_iff_isClosed Y tau0]
  intro x hxcl
  induction x using WithTop.recTopCoe with
  | coe α =>
    by_contra hαF
    exact not_mem_closure_tau0_coe_of_isThetaClosed hF hαF hxcl
  | top =>
    by_contra htopF
    have hnotTheta : (⊤ : Y) ∉ @thetaClosure Y tauExp F := by rwa [hF]
    simp only [thetaClosure, mem_ofPred_eq, not_forall, not_nonempty_iff_eq_empty] at hnotTheta
    obtain ⟨W, hWo, htopW, hdisj⟩ := hnotTheta
    obtain ⟨V₁, V₂, hV₁, hV₂, rfl⟩ := hWo
    rcases htopW with htopV₁ | ⟨htopV₂, _⟩
    · obtain ⟨y, hyV₁, hyF⟩ := (@mem_closure_iff Y tau0 ⊤ F).mp hxcl V₁ hV₁ htopV₁
      have hmem : y ∈ F ∩ @closure Y tauExp (V₁ ∪ (V₂ ∩ setU0)) :=
        ⟨hyF, (@subset_closure Y tauExp _) (Or.inl hyV₁)⟩
      rw [hdisj] at hmem
      exact hmem
    · obtain ⟨α₀_init⟩ := (inferInstance : Nonempty Omega1)
      obtain ⟨z₀, hz₀lt, hIocV₂⟩ := exists_Ioc_subset_of_isOpen_tau0 hV₂ htopV₂
        ⟨(α₀_init : Y), WithTop.coe_lt_top α₀_init⟩
      induction z₀ using WithTop.recTopCoe with
      | top => exact False.elim (lt_irrefl ⊤ hz₀lt)
      | coe α₀ =>
        have hcofinal : ∀ γ : Omega1, ∃ β : Omega1, γ < β ∧ (β : Y) ∈ F := by
          intro γ
          let _ : TopologicalSpace Y := tau0
          have _ : OrderTopology Y := orderTopology_tau0
          have hIo : IsOpen (Set.Ioi (γ : Y)) := isOpen_Ioi
          obtain ⟨y, hyIoi, hyF⟩ := mem_closure_iff.mp hxcl (Set.Ioi (γ : Y)) hIo
            (WithTop.coe_lt_top γ)
          induction y using WithTop.recTopCoe with
          | top => exact False.elim (htopF hyF)
          | coe β => exact ⟨β, WithTop.coe_lt_coe.mp hyIoi, hyF⟩
        choose next hnext_gt hnext_mem using hcofinal
        let s : ℕ → Omega1 := Nat.rec (next α₀) (fun _ cur ↦ next cur)
        have hs_mem : ∀ n, WithTop.some (s n) ∈ F := by
          intro n
          cases n with
          | zero => exact hnext_mem α₀
          | succ k => exact hnext_mem (s k)
        have hs_lt_succ : ∀ n, s n < s (n + 1) := fun n ↦ hnext_gt (s n)
        have hα₀_lt : α₀ < s 0 := hnext_gt α₀
        have hub : {γ : Omega1 | ∀ n, s n < γ}.Nonempty := exists_upper_bound_nat s
        let lam : Omega1 := WellFounded.min wellFounded_lt {γ : Omega1 | ∀ n, s n < γ} hub
        have hlam_gt : ∀ n, s n < lam :=
          WellFounded.min_mem wellFounded_lt {γ : Omega1 | ∀ n, s n < γ} hub
        have hlam_min : ∀ β : Omega1, β < lam → ∃ n, β ≤ s n := by
          intro β hβ
          by_contra h
          push Not at h
          exact WellFounded.not_lt_min wellFounded_lt {γ : Omega1 | ∀ n, s n < γ} h hβ
        have hlam_lim : parity lam = none := by
          rw [parity_eq_none_iff]
          rintro ⟨β, hβ⟩
          obtain ⟨n, hn⟩ := hlam_min β hβ.1
          have h1 : β < s (n + 1) := lt_of_le_of_lt hn (hs_lt_succ n)
          exact not_le_of_gt (hlam_gt (n + 1)) (hβ.2 (s (n + 1)) h1)
        have hlam_clF : (lam : Y) ∈ @closure Y tau0 F := by
          rw [@mem_closure_iff Y tau0]
          intro V hVo hlamV
          obtain ⟨z, hzlt, hIoc⟩ := exists_Ioc_subset_of_isOpen_tau0 hVo hlamV
            ⟨WithTop.some (s 0), WithTop.coe_lt_coe.mpr (hlam_gt 0)⟩
          induction z using WithTop.recTopCoe with
          | top => exact False.elim (not_lt_of_ge le_top hzlt)
          | coe β =>
            obtain ⟨n, hn⟩ := hlam_min β (WithTop.coe_lt_coe.mp hzlt)
            refine ⟨WithTop.some (s (n + 1)), hIoc ⟨?_, ?_⟩, hs_mem (n + 1)⟩
            · exact WithTop.coe_lt_coe.mpr (lt_of_le_of_lt hn (hs_lt_succ n))
            · exact WithTop.coe_le_coe.mpr (le_of_lt (hlam_gt (n + 1)))
        have hlamF : (lam : Y) ∈ F := by
          by_contra hnot
          exact not_mem_closure_tau0_coe_of_isThetaClosed hF hnot hlam_clF
        have hlam_clW : (lam : Y) ∈ @closure Y tauExp (V₁ ∪ (V₂ ∩ setU0)) := by
          rw [@mem_closure_iff Y tauExp]
          intro G hGo hlamG
          obtain ⟨G₁, G₂, hG₁, _, rfl⟩ := hGo
          have hnotU0 : (lam : Y) ∉ setU0 := by
            rintro (htop | ⟨β, hEq, hβ⟩)
            · exact WithTop.coe_ne_top htop
            · have heq : lam = β := WithTop.coe_inj.mp hEq
              rw [heq, hβ] at hlam_lim
              cases hlam_lim
          have hlamG₁ : (lam : Y) ∈ G₁ := by
            rcases hlamG with h1 | ⟨_, hu⟩
            · exact h1
            · exact False.elim (hnotU0 hu)
          obtain ⟨z, hzlt, hIocG₁⟩ := exists_Ioc_subset_of_isOpen_tau0 hG₁ hlamG₁
            ⟨WithTop.some (s 0), WithTop.coe_lt_coe.mpr (hlam_gt 0)⟩
          induction z using WithTop.recTopCoe with
          | top => exact False.elim (not_lt_of_ge le_top hzlt)
          | coe β =>
            let m : Omega1 := max α₀ β
            have hmlt : m < lam := max_lt (hα₀_lt.trans (hlam_gt 0)) (WithTop.coe_lt_coe.mp hzlt)
            obtain ⟨δ, hmδ, hδlam, hδodd⟩ :
                ∃ δ : Omega1, m < δ ∧ δ < lam ∧ parity δ = some true := by
              rcases exists_odd_in_succ2 m with ⟨h1, hodd⟩ | ⟨h2, hodd⟩
              · exact ⟨succO m, h1, succO_lt_of_limit hmlt hlam_lim, hodd⟩
              · exact ⟨succO (succO m), h2,
                  succO_lt_of_limit (succO_lt_of_limit hmlt hlam_lim) hlam_lim, hodd⟩
            have hδG₁ : (δ : Y) ∈ G₁ := hIocG₁
              ⟨WithTop.coe_lt_coe.mpr (lt_of_le_of_lt (le_max_right α₀ β) hmδ),
               WithTop.coe_le_coe.mpr (le_of_lt hδlam)⟩
            have hδV₂ : (δ : Y) ∈ V₂ := hIocV₂
              ⟨WithTop.coe_lt_coe.mpr (lt_of_le_of_lt (le_max_left α₀ β) hmδ), le_top⟩
            have hδU0 : (δ : Y) ∈ setU0 := Or.inr ⟨δ, rfl, hδodd⟩
            exact ⟨(δ : Y), Or.inl hδG₁, Or.inr ⟨hδV₂, hδU0⟩⟩
        have hmem : (lam : Y) ∈ F ∩ @closure Y tauExp (V₁ ∪ (V₂ ∩ setU0)) := ⟨hlamF, hlam_clW⟩
        rw [hdisj] at hmem
        exact hmem

/-- `IsThetaOpen U` in `(Y, tauExp)` coincides with `IsOpen` in `tau0`. -/
lemma isThetaOpen_iff_isOpen_tau0 (U : Set Y) :
    @IsThetaOpen Y tauExp U ↔ @IsOpen Y tau0 U := by
  constructor
  · intro hU
    exact (@isClosed_compl_iff Y tau0 U).mp (isClosed_tau0_of_isThetaClosed hU)
  · intro hU
    exact isThetaClosed_of_isClosed_tau0 ((@isClosed_compl_iff Y tau0 U).mpr hU)

/-- The `θ`-topology of `(Y, tauExp)` is equal to `tau0`. -/
lemma thetaTop_eq_tau0 : @thetaTop Y tauExp = tau0 := by
  apply le_antisymm
  · intro U hU
    exact TopologicalSpace.isOpen_generateFrom_of_mem ((isThetaOpen_iff_isOpen_tau0 U).mpr hU)
  · rw [thetaTop, le_generateFrom_iff_subset_isOpen]
    intro U hU
    exact (isThetaOpen_iff_isOpen_tau0 U).mp hU

/-- The discrete subspace `X := ↥setA`. -/
abbrev X : Type := ↥setA

/-- The inclusion `f : X → Y`. -/
def incl : X → Y := Subtype.val

/-- Every subset of discrete `X` is `θ`-open. -/
lemma isThetaOpen_discrete (U : Set X) : @IsThetaOpen X ⊥ U := by
  let _ : TopologicalSpace X := ⊥
  have _ : DiscreteTopology X := ⟨rfl⟩
  ext x
  constructor
  · intro hx
    by_contra hxUc
    obtain ⟨y, hyUc, hycl⟩ := hx {x} (isOpen_discrete {x}) rfl
    have hcl : closure ({x} : Set X) = {x} := (isClosed_discrete {x}).closure_eq
    rw [hcl] at hycl
    have heq : y = x := hycl
    exact hxUc (heq ▸ hyUc)
  · intro hx V _ hxV
    exact ⟨x, hx, subset_closure hxV⟩

/-- `incl : (X, ⊥) → (Y, tauExp)` is firmly `θ`-continuous. -/
lemma isFirmlyThetaCont_incl : @IsFirmlyThetaCont X Y ⊥ tauExp incl := by
  intro 𝒰 h𝒰 hcov
  let _ : TopologicalSpace Y := tau0
  have _ : CompactSpace Y := compactSpace_tau0
  have h𝒰0 : ∀ V ∈ 𝒰, IsOpen V := fun V hV ↦
    (isThetaOpen_iff_isOpen_tau0 V).mp (h𝒰 V hV)
  obtain ⟨𝒢, h𝒢sub, h𝒢fin, h𝒢cov⟩ :=
    isCompact_univ.elim_finite_subcover_image h𝒰0 (by rw [← sUnion_eq_biUnion, hcov])
  classical
  let 𝒢fin : Finset (Set Y) := h𝒢fin.toFinset
  refine ⟨𝒢fin.image (fun V ↦ incl ⁻¹' V), ?_, ?_⟩
  · intro U hU
    obtain ⟨V, hV, rfl⟩ := Finset.mem_image.mp hU
    refine ⟨isThetaOpen_discrete _, V, h𝒢sub (h𝒢fin.mem_toFinset.mp hV), image_preimage_subset _ _⟩
  · ext x
    simp only [mem_iUnion, mem_univ, iff_true]
    obtain ⟨V, hVG, hxV⟩ := mem_iUnion₂.mp (h𝒢cov (mem_univ (incl x)))
    exact ⟨incl ⁻¹' V, Finset.mem_image.mpr ⟨V, h𝒢fin.mem_toFinset.mpr hVG, rfl⟩, hxV⟩

/-- `thetaClosure (range incl)` is not `θ`-compact in `(Y, tauExp)`. -/
lemma not_isCompact_thetaClosure_range :
    ¬ @IsCompact Y (@thetaTop Y tauExp) (@thetaClosure Y tauExp (range incl)) := by
  rw [thetaTop_eq_tau0]
  intro hcomp
  let _ : TopologicalSpace Y := tau0
  have _ : OrderTopology Y := orderTopology_tau0
  have hcl : IsClosed (@thetaClosure Y tauExp (range incl)) := hcomp.isClosed
  have hrange : range incl = setA := Subtype.range_val
  have htop_not : (⊤ : Y) ∉ @thetaClosure Y tauExp (range incl) := by
    rw [hrange]
    intro htop
    have hU0_open : @IsOpen Y tauExp setU0 :=
      ⟨∅, univ, @isOpen_empty Y tau0, @isOpen_univ Y tau0, by simp⟩
    obtain ⟨y, hyA, hycl⟩ := htop setU0 hU0_open (Or.inl rfl)
    obtain ⟨α, rfl, hαeven⟩ := hyA
    have hαo : @IsOpen Y tauExp {(α : Y)} :=
      tauExp_le_tau0 _ (isOpen_tau0_singleton_of_succ (by simp [hαeven]))
    obtain ⟨z, hz, hzU0⟩ := (@mem_closure_iff Y tauExp (α : Y) setU0).mp hycl {(α : Y)} hαo rfl
    have hzeq : z = (α : Y) := hz
    rw [hzeq] at hzU0
    rcases hzU0 with htop' | ⟨β, hEq, hβodd⟩
    · exact WithTop.coe_ne_top htop'
    · have hαβ : α = β := WithTop.coe_inj.mp hEq
      rw [hαβ, hβodd] at hαeven
      cases hαeven
  obtain ⟨α₀_init⟩ := (inferInstance : Nonempty Omega1)
  obtain ⟨z, hzlt, hIoc⟩ := exists_Ioc_subset_of_isOpen_tau0 hcl.isOpen_compl htop_not
    ⟨(α₀_init : Y), WithTop.coe_lt_top α₀_init⟩
  induction z using WithTop.recTopCoe with
  | top => exact False.elim (lt_irrefl ⊤ hzlt)
  | coe α₀ =>
    obtain ⟨δ, hα₀δ, hδeven⟩ : ∃ δ : Omega1, α₀ < δ ∧ parity δ = some false := by
      rcases exists_even_in_succ2 α₀ with ⟨h1, hev⟩ | ⟨h2, hev⟩
      · exact ⟨succO α₀, h1, hev⟩
      · exact ⟨succO (succO α₀), h2, hev⟩
    have hδmem : (δ : Y) ∈ @thetaClosure Y tauExp (range incl) := by
      rw [hrange]
      intro U _ hδU
      exact ⟨(δ : Y), ⟨δ, rfl, hδeven⟩, (@subset_closure Y tauExp U) hδU⟩
    exact hIoc ⟨WithTop.coe_lt_coe.mpr hα₀δ, le_top⟩ hδmem

/-- **TBE-OP-4792** is false: on `Y = ω₁ + 1` with simple expansion `τ₀[U₀]`, `τ_θ = τ₀` is
regular and `T₁`, and inclusion from discrete `A` is firmly `θ`-continuous yet
`thetaClosure (range f)` is not `θ`-compact. -/
theorem disproved : ¬ QagtPartQ3.GansterJafariFirmlyThetaContCharacterization := by
  intro h
  have hreg : @RegularSpace Y (@thetaTop Y tauExp) := by
    rw [thetaTop_eq_tau0]
    let _ : TopologicalSpace Y := tau0
    have _ : OrderTopology Y := orderTopology_tau0
    infer_instance
  have ht1 : @T1Space Y (@thetaTop Y tauExp) := by
    rw [thetaTop_eq_tau0]
    let _ : TopologicalSpace Y := tau0
    have _ : OrderTopology Y := orderTopology_tau0
    infer_instance
  have hiff := @h X Y ⊥ tauExp incl hreg ht1
  exact not_isCompact_thetaClosure_range (hiff.mp isFirmlyThetaCont_incl).2

end TopologyByExample.OpenProblems.Solutions.TbeOp4792
