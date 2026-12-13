/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Regular
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.Bases
public import TopologyByExample.Theorems.SeparationVariants

/-!
# Almost disjointness principles and Q-space cardinals

We formalise the core ZFC theorems of V. de O. Rodrigues (*Almost Disjointness Principles and
Q-Space Cardinals*, arXiv:2605.11326):

* `exists_almostDisjoint_refinement` (Theorem 2.1): every family `(a_i : i ∈ I)` of infinite
  subsets of `ℕ` with `#I < 𝔠` admits a pairwise almost disjoint refinement `(a'_i : i ∈ I)`
  with each `a'_i ⊆ a_i` infinite.
* `adp_eq_dp` (Theorem 2.2, settling Problem 12 of Banakh–Bazylevych): in ZFC, `adp = dp`.
* `adp2_eq_ap` (Theorem 2.3): in ZFC, `adp₂ = ap`.
* `isGδ_diagonal_of_secondCountable_urysohn` (Lemma 4.3): every second-countable Urysohn space
  has a `G_δ`-diagonal.

## References

* V. de O. Rodrigues, *Almost Disjointness Principles and Q-Space Cardinals*,
  arXiv:2605.11326 (2026), preprint, Theorems 2.1–2.3 and Lemma 4.3.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

noncomputable section

open Set Cardinal TopologicalSpace

namespace TopologyByExample.AlmostDisjointnessPrinciples

/-- Two subsets of `ℕ` are almost disjoint if their intersection is finite. -/
def AlmostDisjoint (a b : Set ℕ) : Prop := (a ∩ b).Finite

/-- Two families of subsets of `ℕ` are orthogonal (`A ⊥ B`) if every `a ∈ A` and `b ∈ B` are
almost disjoint. -/
def FamilyOrthogonal (A B : Set (Set ℕ)) : Prop :=
  ∀ a ∈ A, ∀ b ∈ B, AlmostDisjoint a b

/-- A family `A` is an almost disjoint family on `ℕ` if its members are infinite and pairwise
almost disjoint. -/
def IsADFamily (A : Set (Set ℕ)) : Prop :=
  (∀ a ∈ A, a.Infinite) ∧ A.Pairwise AlmostDisjoint

/-- `A` is weakly separated from `B` if some `X ⊆ ℕ` meets every `a ∈ A` infinitely and every
`b ∈ B` finitely. -/
def WeaklySeparated (A B : Set (Set ℕ)) : Prop :=
  ∃ X : Set ℕ, (∀ a ∈ A, (a ∩ X).Infinite) ∧ (∀ b ∈ B, (b ∩ X).Finite)

/-- The cardinal `dp`: least cardinality of `A ∪ B` for families `A, B ⊆ [ℕ]^{ℵ₀}` with `A ⊥ B`
such that `A` is not weakly separated from `B`. -/
def dp : Cardinal.{0} :=
  sInf {κ : Cardinal.{0} | ∃ A B : Set (Set ℕ),
    (∀ a ∈ A, a.Infinite) ∧ (∀ b ∈ B, b.Infinite) ∧
    FamilyOrthogonal A B ∧ ¬ WeaklySeparated A B ∧ #(A ∪ B : Set (Set ℕ)) = κ}

/-- The cardinal `adp`: same as `dp`, requiring `A` to be an almost disjoint family. -/
def adp : Cardinal.{0} :=
  sInf {κ : Cardinal.{0} | ∃ A B : Set (Set ℕ),
    IsADFamily A ∧ (∀ b ∈ B, b.Infinite) ∧
    FamilyOrthogonal A B ∧ ¬ WeaklySeparated A B ∧ #(A ∪ B : Set (Set ℕ)) = κ}

/-- The cardinal `adp₂`: same as `dp`, requiring `B` to be an almost disjoint family. -/
def adp2 : Cardinal.{0} :=
  sInf {κ : Cardinal.{0} | ∃ A B : Set (Set ℕ),
    (∀ a ∈ A, a.Infinite) ∧ IsADFamily B ∧
    FamilyOrthogonal A B ∧ ¬ WeaklySeparated A B ∧ #(A ∪ B : Set (Set ℕ)) = κ}

/-- The cardinal `ap`: same as `dp`, requiring `A ∪ B` to be an almost disjoint family. -/
def ap : Cardinal.{0} :=
  sInf {κ : Cardinal.{0} | ∃ A B : Set (Set ℕ),
    IsADFamily (A ∪ B) ∧ FamilyOrthogonal A B ∧ ¬ WeaklySeparated A B ∧
    #(A ∪ B : Set (Set ℕ)) = κ}

/-! ### An almost disjoint family of size `𝔠` inside any infinite subset of `ℕ` -/

/-- The branch of finite prefixes of `x : ℕ → Bool` inside `List Bool`. -/
def branchSet (x : ℕ → Bool) : Set (List Bool) :=
  Set.range fun n : ℕ ↦ List.ofFn (fun i : Fin n ↦ x i.val)

theorem branchSet_infinite (x : ℕ → Bool) : (branchSet x).Infinite := by
  refine Set.infinite_range_of_injective fun m n hmn ↦ ?_
  have hlen := congrArg List.length hmn
  simpa using hlen

theorem branchSet_almostDisjoint {x y : ℕ → Bool} (hxy : x ≠ y) :
    (branchSet x ∩ branchSet y).Finite := by
  have hex : ∃ k, x k ≠ y k := by
    by_contra h
    push Not at h
    exact hxy (funext h)
  obtain ⟨k, hk⟩ := hex
  refine ((Set.finite_lt_nat (k + 1)).image (fun n ↦ List.ofFn (fun i : Fin n ↦ x i.val))).subset ?_
  rintro l ⟨⟨m, rfl⟩, ⟨n, hn⟩⟩
  have hmn : m = n := by
    have := congrArg List.length hn
    simpa using this.symm
  subst hmn
  have hmk : m < k + 1 := by
    by_contra hge
    have hkm : k < m := by omega
    have hget := congrArg (fun u : List Bool ↦ u[k]?) hn
    simp [hkm] at hget
    exact hk hget.symm
  exact ⟨m, hmk, rfl⟩

/-- Every infinite subset `a ⊆ ℕ` contains an almost disjoint family of cardinality `𝔠`
indexed by `ℕ → Bool`. -/
theorem exists_ad_family_continuum_subset {a : Set ℕ} (ha : a.Infinite) :
    ∃ b : (ℕ → Bool) → Set ℕ,
      (∀ x, b x ⊆ a ∧ (b x).Infinite) ∧
      ∀ x y, x ≠ y → AlmostDisjoint (b x) (b y) := by
  have : Infinite a := ha.to_subtype
  have : Infinite (List Bool) := Infinite.of_injective (fun n : ℕ ↦ List.replicate n false)
    (fun m n h ↦ by simpa using congrArg List.length h)
  have hmkL : #(List Bool) = ℵ₀ :=
    le_antisymm (Cardinal.mk_le_aleph0) (Cardinal.aleph0_le_mk (List Bool))
  have hmkA : #a = ℵ₀ :=
    le_antisymm (Cardinal.mk_le_aleph0_iff.mpr (Set.to_countable a)) (Cardinal.aleph0_le_mk a)
  let e : List Bool ≃ a := Classical.choice (Cardinal.eq.mp (hmkL.trans hmkA.symm))
  let b : (ℕ → Bool) → Set ℕ := fun x ↦ Subtype.val '' (e '' branchSet x)
  refine ⟨b, ?_, ?_⟩
  · intro x
    refine ⟨?_, ?_⟩
    · rintro _ ⟨u, -, rfl⟩
      exact u.property
    · exact ((branchSet_infinite x).image e.injective.injOn).image Subtype.val_injective.injOn
  · intro x y hxy
    have hfin := branchSet_almostDisjoint hxy
    have hinj : Function.Injective (fun l : List Bool ↦ (e l).val) :=
      Subtype.val_injective.comp e.injective
    have heq : b x ∩ b y = (fun l : List Bool ↦ (e l).val) '' (branchSet x ∩ branchSet y) := by
      ext m
      simp only [b, mem_inter_iff, mem_image]
      constructor
      · rintro ⟨⟨u, ⟨l₁, hl₁, rfl⟩, rfl⟩, ⟨v, ⟨l₂, hl₂, rfl⟩, hv⟩⟩
        have hl : l₁ = l₂ := hinj hv.symm
        subst hl
        exact ⟨l₁, ⟨hl₁, hl₂⟩, rfl⟩
      · rintro ⟨l, ⟨hl₁, hl₂⟩, rfl⟩
        exact ⟨⟨e l, ⟨l, hl₁, rfl⟩, rfl⟩, ⟨e l, ⟨l, hl₂, rfl⟩, rfl⟩⟩
    change (b x ∩ b y).Finite
    rw [heq]
    exact hfin.image _

/-- Every infinite subset `a ⊆ ℕ` contains an almost disjoint family indexed by any type `ι`
of cardinality at most `𝔠`. -/
theorem exists_ad_family_subset {ι : Type} (hι : #ι ≤ Cardinal.continuum)
    {a : Set ℕ} (ha : a.Infinite) :
    ∃ b : ι → Set ℕ,
      (∀ ξ, b ξ ⊆ a ∧ (b ξ).Infinite) ∧
      ∀ ξ η, ξ ≠ η → AlmostDisjoint (b ξ) (b η) := by
  have hmkB : #(ℕ → Bool) = Cardinal.continuum := by
    simp [Cardinal.two_power_aleph0]
  have hle : #ι ≤ #(ℕ → Bool) := hι.trans_eq hmkB.symm
  obtain ⟨f⟩ := (Cardinal.le_def _ _).mp hle
  obtain ⟨b, hb_sub, hb_ad⟩ := exists_ad_family_continuum_subset ha
  exact ⟨fun ξ ↦ b (f ξ), fun ξ ↦ hb_sub (f ξ), fun ξ η hne ↦ hb_ad _ _ (f.injective.ne hne)⟩

/-- **Theorem 2.1** of Rodrigues (`arXiv:2605.11326`):
Every family `(a_i : i ∈ I)` of infinite subsets of `ℕ` with `#I < 𝔠` admits a pairwise almost
disjoint refinement `(a'_i : i ∈ I)` with each `a'_i ⊆ a_i` infinite. -/
theorem exists_almostDisjoint_refinement {I : Type} (hI : #I < Cardinal.continuum)
    (a : I → Set ℕ) (ha : ∀ i, (a i).Infinite) :
    ∃ a' : I → Set ℕ,
      (∀ i, a' i ⊆ a i ∧ (a' i).Infinite) ∧
      ∀ i j, i ≠ j → AlmostDisjoint (a' i) (a' j) := by
  classical
  let lam : Cardinal.{0} := max ℵ₀ #I
  have hlam_inf : ℵ₀ ≤ lam := le_max_left _ _
  have hlam_lt : lam < Cardinal.continuum := max_lt Cardinal.aleph0_lt_continuum hI
  have hsucc_le : Order.succ lam ≤ Cardinal.continuum := Order.succ_le_of_lt hlam_lt
  let : LinearOrder I := linearOrderOfSTO WellOrderingRel
  have hwf : WellFounded ((· < ·) : I → I → Prop) :=
    (inferInstance : IsWellOrder I WellOrderingRel).wf
  let LamPlus : Type := (Order.succ lam).ord.ToType
  have hmkLamPlus : #LamPlus = Order.succ lam := by simp [LamPlus]
  have had : ∀ α : I, ∃ b : LamPlus → Set ℕ,
      (∀ ξ, b ξ ⊆ a α ∧ (b ξ).Infinite) ∧
      ∀ ξ η, ξ ≠ η → AlmostDisjoint (b ξ) (b η) :=
    fun α ↦ exists_ad_family_subset (hmkLamPlus.le.trans hsucc_le) (ha α)
  choose b hb_sub hb_ad using had
  let good (β α : I) : Set LamPlus := {ξ : LamPlus | ¬ AlmostDisjoint (b β ξ) (a α)}
  have hgood_self : ∀ α : I, #(good α α) = Order.succ lam := by
    intro α
    have heq : good α α = Set.univ := by
      ext ξ
      simp only [good, mem_ofPred_eq, mem_univ, iff_true, AlmostDisjoint]
      have hsub := (hb_sub α ξ).1
      rw [Set.inter_eq_left.mpr hsub]
      exact (hb_sub α ξ).2
    rw [heq, Cardinal.mk_univ, hmkLamPlus]
  have hFne : ∀ α : I, {β : I | β ≤ α ∧ #(good β α) = Order.succ lam}.Nonempty :=
    fun α ↦ ⟨α, le_rfl, hgood_self α⟩
  let F : I → I := fun α ↦ hwf.min _ (hFne α)
  have hF_le : ∀ α, F α ≤ α := fun α ↦ (hwf.min_mem _ (hFne α)).1
  have hF_card : ∀ α, #(good (F α) α) = Order.succ lam := fun α ↦ (hwf.min_mem _ (hFne α)).2
  have hF_min : ∀ α β, β < F α → #(good β α) < Order.succ lam := by
    intro α β hlt
    have hnot : β ∉ {γ : I | γ ≤ α ∧ #(good γ α) = Order.succ lam} :=
      fun hmem ↦ hwf.not_lt_min _ hmem hlt
    have hle : #(good β α) ≤ Order.succ lam := (Cardinal.mk_set_le _).trans_eq hmkLamPlus
    exact lt_of_le_of_ne hle fun heq ↦ hnot ⟨hlt.le.trans (hF_le α), heq⟩
  let Y : Set LamPlus := ⋃ p : {p : I × I // p.2 < F p.1}, good p.val.2 p.val.1
  have hY_le : #Y ≤ lam := by
    have h1 : #Y ≤ Cardinal.sum (fun p : {p : I × I // p.2 < F p.1} ↦ #(good p.val.2 p.val.1)) :=
      Cardinal.mk_iUnion_le_sum_mk
    have h2 : ∀ p : {p : I × I // p.2 < F p.1}, #(good p.val.2 p.val.1) ≤ lam :=
      fun p ↦ Order.le_of_lt_succ (hF_min p.val.1 p.val.2 p.property)
    have h3 : Cardinal.sum (fun p : {p : I × I // p.2 < F p.1} ↦ #(good p.val.2 p.val.1)) ≤
        #{p : I × I // p.2 < F p.1} * lam := by
      calc Cardinal.sum (fun p : {p : I × I // p.2 < F p.1} ↦ #(good p.val.2 p.val.1))
          ≤ Cardinal.sum (fun _p : {p : I × I // p.2 < F p.1} ↦ lam) := Cardinal.sum_le_sum _ _ h2
        _ = #{p : I × I // p.2 < F p.1} * lam := by simp [Cardinal.sum_const]
    have h4 : #{p : I × I // p.2 < F p.1} ≤ lam := by
      calc #{p : I × I // p.2 < F p.1}
          ≤ #(I × I) := Cardinal.mk_subtype_le _
        _ = #I * #I := by simp [Cardinal.mk_prod]
        _ ≤ lam * lam := mul_le_mul' (le_max_right _ _) (le_max_right _ _)
        _ = lam := Cardinal.mul_eq_self hlam_inf
    calc #Y ≤ #{p : I × I // p.2 < F p.1} * lam := h1.trans h3
      _ ≤ lam * lam := mul_le_mul' h4 le_rfl
      _ = lam := Cardinal.mul_eq_self hlam_inf
  have hdiff_card : ∀ α : I, #(good (F α) α \ Y : Set LamPlus) = Order.succ lam := by
    intro α
    apply le_antisymm
    · exact (Cardinal.mk_subtype_mono Set.sdiff_subset).trans_eq (hF_card α)
    · by_contra hlt
      push Not at hlt
      have hsub : good (F α) α ⊆ (good (F α) α \ Y) ∪ Y := fun x hx ↦ by
        by_cases hxY : x ∈ Y
        · exact Or.inr hxY
        · exact Or.inl ⟨hx, hxY⟩
      have hle : #(good (F α) α) ≤ #(good (F α) α \ Y : Set LamPlus) + #Y :=
        (Cardinal.mk_subtype_mono hsub).trans (Cardinal.mk_union_le _ _)
      rw [hF_card α] at hle
      have hlt1 : #(good (F α) α \ Y : Set LamPlus) ≤ lam := Order.le_of_lt_succ hlt
      have hsum : lam + lam = lam := Cardinal.add_eq_self hlam_inf
      exact not_lt_of_ge (hle.trans ((add_le_add hlt1 hY_le).trans_eq hsum)) (Order.lt_succ lam)
  have hstep : ∀ δ : I, ∀ prev : ∀ γ, γ < δ → LamPlus,
      ∃ ξ : LamPlus, ξ ∈ good (F δ) δ \ Y ∧ ∀ γ (hγ : γ < δ), prev γ hγ ≠ ξ := by
    intro δ prev
    let used : Set LamPlus := Set.range fun γ : {γ : I // γ < δ} ↦ prev γ.val γ.property
    have hused_le : #used ≤ lam :=
      (Cardinal.mk_range_le).trans ((Cardinal.mk_subtype_le _).trans (le_max_right _ _))
    have hne : ((good (F δ) δ \ Y) \ used).Nonempty := by
      by_contra hempty
      rw [Set.not_nonempty_iff_eq_empty, Set.sdiff_eq_empty] at hempty
      have hle := (Cardinal.mk_subtype_mono hempty).trans hused_le
      rw [hdiff_card δ] at hle
      exact not_lt_of_ge hle (Order.lt_succ lam)
    obtain ⟨ξ, hξ1, hξ2⟩ := hne
    refine ⟨ξ, hξ1, fun γ hγ heq ↦ hξ2 ⟨⟨γ, hγ⟩, heq⟩⟩
  let stepFn : ∀ δ : I, (∀ γ, γ < δ → LamPlus) → LamPlus := fun δ prev ↦ (hstep δ prev).choose
  let G : I → LamPlus := hwf.fix stepFn
  have hG_mem : ∀ δ : I, G δ ∈ good (F δ) δ \ Y := fun δ ↦ by
    change hwf.fix stepFn δ ∈ good (F δ) δ \ Y
    rw [hwf.fix_eq]
    exact (hstep δ _).choose_spec.1
  have hG_inj : Function.Injective G := by
    intro δ γ hEq
    rcases lt_trichotomy δ γ with hlt | rfl | hgt
    · exfalso
      have hspec : G δ ≠ stepFn γ (fun x _ ↦ G x) :=
        (hstep γ (fun x _ ↦ G x)).choose_spec.2 δ hlt
      have hfix : stepFn γ (fun x _ ↦ G x) = G γ := (hwf.fix_eq stepFn γ).symm
      exact hspec (hEq.trans hfix.symm)
    · rfl
    · exfalso
      have hspec : G γ ≠ stepFn δ (fun x _ ↦ G x) :=
        (hstep δ (fun x _ ↦ G x)).choose_spec.2 γ hgt
      have hfix : stepFn δ (fun x _ ↦ G x) = G δ := (hwf.fix_eq stepFn δ).symm
      exact hspec (hEq.symm.trans hfix.symm)
  refine ⟨fun δ ↦ a δ ∩ b (F δ) (G δ), ?_, ?_⟩
  · intro δ
    refine ⟨Set.inter_subset_left, ?_⟩
    have hnotAD : ¬ (b (F δ) (G δ) ∩ a δ).Finite := (hG_mem δ).1
    dsimp only
    rwa [Set.inter_comm]
  · intro δ γ hne
    rcases lt_trichotomy (F δ) (F γ) with hlt | heq | hgt
    · have hnotY : G δ ∉ Y := (hG_mem δ).2
      have hAD : AlmostDisjoint (b (F δ) (G δ)) (a γ) := by
        by_contra hnot
        exact hnotY (Set.mem_iUnion.mpr ⟨⟨(γ, F δ), hlt⟩, hnot⟩)
      exact hAD.subset fun x hx ↦ ⟨hx.1.2, hx.2.1⟩
    · have hGne : G δ ≠ G γ := hG_inj.ne hne
      have hAD : AlmostDisjoint (b (F δ) (G δ)) (b (F δ) (G γ)) := hb_ad (F δ) _ _ hGne
      change ((a δ ∩ b (F δ) (G δ)) ∩ (a γ ∩ b (F γ) (G γ))).Finite
      rw [← heq]
      exact hAD.subset fun x hx ↦ ⟨hx.1.2, hx.2.2⟩
    · have hnotY : G γ ∉ Y := (hG_mem γ).2
      have hAD : AlmostDisjoint (b (F γ) (G γ)) (a δ) := by
        by_contra hnot
        exact hnotY (Set.mem_iUnion.mpr ⟨⟨(δ, F γ), hgt⟩, hnot⟩)
      exact hAD.subset fun x hx ↦ ⟨hx.2.2, hx.1.1⟩

/-! ### Nonemptiness, continuum upper bound, and the equalities `adp = dp` and `adp₂ = ap` -/

/-- There exist orthogonal subfamilies `A, B` of a continuum-sized AD family with `A ∪ B` of size
`𝔠` such that `A` is not weakly separated from `B`. -/
theorem exists_unseparated_ad_pair_continuum :
    ∃ A B : Set (Set ℕ),
      IsADFamily (A ∪ B) ∧ FamilyOrthogonal A B ∧ ¬ WeaklySeparated A B ∧
      #(A ∪ B : Set (Set ℕ)) = Cardinal.continuum := by
  obtain ⟨b, hb_sub, hb_ad⟩ := exists_ad_family_continuum_subset Set.infinite_univ
  have hb_inj : Function.Injective b := by
    intro x y hxy
    by_contra hne
    have hfin : (b x ∩ b y).Finite := hb_ad x y hne
    rw [hxy, Set.inter_self] at hfin
    exact (hb_sub y).2 hfin
  let M : Set (Set ℕ) := Set.range b
  have hM_ad : IsADFamily M := by
    refine ⟨?_, ?_⟩
    · rintro _ ⟨x, rfl⟩
      exact (hb_sub x).2
    · rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ hne
      exact hb_ad x y (fun h ↦ hne (congrArg b h))
  have hM_card : #M = Cardinal.continuum := by
    rw [Cardinal.mk_range_eq b hb_inj]
    simp [Cardinal.two_power_aleph0]
  have hex : ∃ A : Set (Set ℕ), A ⊆ M ∧ ¬ WeaklySeparated A (M \ A) := by
    by_contra hall
    push Not at hall
    have hchoose : ∀ A : Set M, ∃ X : Set ℕ,
        (∀ a ∈ Subtype.val '' A, (a ∩ X).Infinite) ∧
        (∀ c ∈ M \ (Subtype.val '' A), (c ∩ X).Finite) :=
      fun A ↦ hall (Subtype.val '' A) (Subtype.coe_image_subset M A)
    choose φ hφ1 hφ2 using hchoose
    have hφ_inj : Function.Injective φ := by
      intro A₁ A₂ hEq
      ext m
      constructor
      · intro hm
        by_contra hm2
        have hinf : (m.val ∩ φ A₁).Infinite := hφ1 A₁ m.val ⟨m, hm, rfl⟩
        have hfin : (m.val ∩ φ A₂).Finite := hφ2 A₂ m.val ⟨m.property, fun ⟨m', hm', heq⟩ ↦
          hm2 (Subtype.ext heq ▸ hm')⟩
        rw [hEq] at hinf
        exact hinf hfin
      · intro hm
        by_contra hm1
        have hinf : (m.val ∩ φ A₂).Infinite := hφ1 A₂ m.val ⟨m, hm, rfl⟩
        have hfin : (m.val ∩ φ A₁).Finite := hφ2 A₁ m.val ⟨m.property, fun ⟨m', hm', heq⟩ ↦
          hm1 (Subtype.ext heq ▸ hm')⟩
        rw [hEq] at hfin
        exact hinf hfin
    have hle : #(Set M) ≤ #(Set ℕ) := Cardinal.mk_le_of_injective hφ_inj
    rw [Cardinal.mk_set, hM_card, Cardinal.mk_set, Cardinal.mk_nat,
      Cardinal.two_power_aleph0] at hle
    exact not_lt_of_ge hle (Cardinal.cantor Cardinal.continuum)
  obtain ⟨A, hAM, hnotws⟩ := hex
  have hunion : A ∪ (M \ A) = M := Set.union_sdiff_cancel hAM
  refine ⟨A, M \ A, ?_, ?_, hnotws, ?_⟩
  · rwa [hunion]
  · intro a ha c hc
    exact hM_ad.2 (hAM ha) hc.1 (fun h ↦ hc.2 (h ▸ ha))
  · rw [hunion, hM_card]

theorem ap_le_continuum : ap ≤ Cardinal.continuum :=
  csInf_le (OrderBot.bddBelow _) exists_unseparated_ad_pair_continuum

theorem adp_le_ap : adp ≤ ap := by
  refine le_csInf ⟨Cardinal.continuum, exists_unseparated_ad_pair_continuum⟩ ?_
  rintro κ ⟨A, B, hAD, horth, hnotws, hcard⟩
  refine csInf_le (OrderBot.bddBelow _) ⟨A, B, ?_, ?_, horth, hnotws, hcard⟩
  · exact ⟨fun a ha ↦ hAD.1 a (Or.inl ha), hAD.2.mono Set.subset_union_left⟩
  · exact fun b hb ↦ hAD.1 b (Or.inr hb)

theorem adp_le_continuum : adp ≤ Cardinal.continuum :=
  adp_le_ap.trans ap_le_continuum

theorem dp_le_adp : dp ≤ adp := by
  obtain ⟨A, B, hAD, horth, hnotws, hcard⟩ := exists_unseparated_ad_pair_continuum
  refine le_csInf ⟨Cardinal.continuum, A, B,
    ⟨fun a ha ↦ hAD.1 a (Or.inl ha), hAD.2.mono Set.subset_union_left⟩,
    fun b hb ↦ hAD.1 b (Or.inr hb), horth, hnotws, hcard⟩ ?_
  rintro κ ⟨A', B', hA', hB', horth', hnotws', hcard'⟩
  exact csInf_le (OrderBot.bddBelow _) ⟨A', B', hA'.1, hB', horth', hnotws', hcard'⟩

theorem adp2_le_ap : adp2 ≤ ap := by
  refine le_csInf ⟨Cardinal.continuum, exists_unseparated_ad_pair_continuum⟩ ?_
  rintro κ ⟨A, B, hAD, horth, hnotws, hcard⟩
  refine csInf_le (OrderBot.bddBelow _) ⟨A, B, ?_, ?_, horth, hnotws, hcard⟩
  · exact fun a ha ↦ hAD.1 a (Or.inl ha)
  · exact ⟨fun b hb ↦ hAD.1 b (Or.inr hb), hAD.2.mono Set.subset_union_right⟩

/-- **Theorem 2.2** of Rodrigues (`arXiv:2605.11326`, settling Problem 12 of Banakh–Bazylevych):
In ZFC, `adp = dp`. -/
theorem adp_eq_dp : adp = dp := by
  classical
  apply le_antisymm _ dp_le_adp
  obtain ⟨A₀, B₀, hAD₀, horth₀, hnotws₀, hcard₀⟩ := exists_unseparated_ad_pair_continuum
  refine le_csInf ⟨Cardinal.continuum, A₀, B₀,
    fun a ha ↦ hAD₀.1 a (Or.inl ha), fun b hb ↦ hAD₀.1 b (Or.inr hb), horth₀, hnotws₀, hcard₀⟩ ?_
  rintro κ ⟨A, B, hA, hB, horth, hnotws, rfl⟩
  by_contra hlt
  push Not at hlt
  have hA_lt : #A < Cardinal.continuum :=
    (Cardinal.mk_subtype_mono Set.subset_union_left).trans_lt (hlt.trans_le adp_le_continuum)
  obtain ⟨a', ha'_sub, ha'_ad⟩ := exists_almostDisjoint_refinement hA_lt
    (fun a : A ↦ a.val) (fun a ↦ hA a.val a.property)
  let A' : Set (Set ℕ) := Set.range a'
  have hA'_ad : IsADFamily A' := by
    refine ⟨?_, ?_⟩
    · rintro _ ⟨x, rfl⟩
      exact (ha'_sub x).2
    · rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ hne
      exact ha'_ad x y (fun h ↦ hne (congrArg a' h))
  have hA'_orth : FamilyOrthogonal A' B := by
    rintro _ ⟨x, rfl⟩ b hb
    exact (horth x.val x.property b hb).subset (Set.inter_subset_inter_left b (ha'_sub x).1)
  have hA'_notws : ¬ WeaklySeparated A' B := by
    rintro ⟨X, hX1, hX2⟩
    refine hnotws ⟨X, ?_, hX2⟩
    intro a ha
    exact (hX1 (a' ⟨a, ha⟩) ⟨⟨a, ha⟩, rfl⟩).mono (Set.inter_subset_inter_left X (ha'_sub ⟨a, ha⟩).1)
  have hcard_le : #(A' ∪ B : Set (Set ℕ)) ≤ #(A ∪ B : Set (Set ℕ)) := by
    have hsurj : Function.Surjective (fun p : (A ∪ B : Set (Set ℕ)) ↦
        if hp : p.val ∈ A then
          (⟨a' ⟨p.val, hp⟩, Or.inl ⟨⟨p.val, hp⟩, rfl⟩⟩ : (A' ∪ B : Set (Set ℕ)))
        else ⟨p.val, Or.inr (p.property.resolve_left hp)⟩) := by
      rintro ⟨s, ⟨x, rfl⟩ | hsB⟩
      · refine ⟨⟨x.val, Or.inl x.property⟩, ?_⟩
        simp [x.property]
      · by_cases hsA : s ∈ A
        · exfalso
          exact (hB s hsB) ((horth s hsA s hsB).subset (by simp))
        · refine ⟨⟨s, Or.inr hsB⟩, ?_⟩
          simp [hsA]
    exact Cardinal.mk_le_of_surjective hsurj
  have hle_adp : adp ≤ #(A' ∪ B : Set (Set ℕ)) :=
    csInf_le (OrderBot.bddBelow _) ⟨A', B, hA'_ad, hB, hA'_orth, hA'_notws, rfl⟩
  exact not_lt_of_ge (hle_adp.trans hcard_le) hlt

/-- **Theorem 2.3** of Rodrigues (`arXiv:2605.11326`):
In ZFC, `adp₂ = ap`. -/
theorem adp2_eq_ap : adp2 = ap := by
  classical
  apply le_antisymm adp2_le_ap
  obtain ⟨A₀, B₀, hAD₀, horth₀, hnotws₀, hcard₀⟩ := exists_unseparated_ad_pair_continuum
  refine le_csInf ⟨Cardinal.continuum, A₀, B₀,
    fun a ha ↦ hAD₀.1 a (Or.inl ha),
    ⟨fun b hb ↦ hAD₀.1 b (Or.inr hb), hAD₀.2.mono Set.subset_union_right⟩,
    horth₀, hnotws₀, hcard₀⟩ ?_
  rintro κ ⟨A, B, hA, hB, horth, hnotws, rfl⟩
  by_contra hlt
  push Not at hlt
  have hA_lt : #A < Cardinal.continuum :=
    (Cardinal.mk_subtype_mono Set.subset_union_left).trans_lt (hlt.trans_le ap_le_continuum)
  obtain ⟨a', ha'_sub, ha'_ad⟩ := exists_almostDisjoint_refinement hA_lt
    (fun a : A ↦ a.val) (fun a ↦ hA a.val a.property)
  let A' : Set (Set ℕ) := Set.range a'
  have hA'_orth : FamilyOrthogonal A' B := by
    rintro _ ⟨x, rfl⟩ b hb
    exact (horth x.val x.property b hb).subset (Set.inter_subset_inter_left b (ha'_sub x).1)
  have hAD_union : IsADFamily (A' ∪ B) := by
    refine ⟨?_, ?_⟩
    · rintro s (⟨x, rfl⟩ | hsB)
      · exact (ha'_sub x).2
      · exact hB.1 s hsB
    · rintro s (⟨x, rfl⟩ | hsB) t (⟨y, rfl⟩ | htB) hne
      · exact ha'_ad x y (fun h ↦ hne (congrArg a' h))
      · exact hA'_orth _ ⟨x, rfl⟩ t htB
      · rw [AlmostDisjoint, Set.inter_comm]
        exact hA'_orth _ ⟨y, rfl⟩ s hsB
      · exact hB.2 hsB htB hne
  have hA'_notws : ¬ WeaklySeparated A' B := by
    rintro ⟨X, hX1, hX2⟩
    refine hnotws ⟨X, ?_, hX2⟩
    intro a ha
    exact (hX1 (a' ⟨a, ha⟩) ⟨⟨a, ha⟩, rfl⟩).mono (Set.inter_subset_inter_left X (ha'_sub ⟨a, ha⟩).1)
  have hcard_le : #(A' ∪ B : Set (Set ℕ)) ≤ #(A ∪ B : Set (Set ℕ)) := by
    have hsurj : Function.Surjective (fun p : (A ∪ B : Set (Set ℕ)) ↦
        if hp : p.val ∈ A then
          (⟨a' ⟨p.val, hp⟩, Or.inl ⟨⟨p.val, hp⟩, rfl⟩⟩ : (A' ∪ B : Set (Set ℕ)))
        else ⟨p.val, Or.inr (p.property.resolve_left hp)⟩) := by
      rintro ⟨s, ⟨x, rfl⟩ | hsB⟩
      · refine ⟨⟨x.val, Or.inl x.property⟩, ?_⟩
        simp [x.property]
      · by_cases hsA : s ∈ A
        · exfalso
          exact (hB.1 s hsB) ((horth s hsA s hsB).subset (by simp))
        · refine ⟨⟨s, Or.inr hsB⟩, ?_⟩
          simp [hsA]
    exact Cardinal.mk_le_of_surjective hsurj
  have hle_ap : ap ≤ #(A' ∪ B : Set (Set ℕ)) :=
    csInf_le (OrderBot.bddBelow _) ⟨A', B, hAD_union, hA'_orth, hA'_notws, rfl⟩
  exact not_lt_of_ge (hle_ap.trans hcard_le) hlt

/-! ### Second-countable Urysohn spaces have a `G_δ`-diagonal (Lemma 4.3) -/

/-- **Lemma 4.3** of Rodrigues (`arXiv:2605.11326`):
Every second-countable Urysohn space has a `G_δ`-diagonal. -/
theorem isGδ_diagonal_of_secondCountable_urysohn (X : Type*) [TopologicalSpace X]
    [SecondCountableTopology X] [T25Space X] :
    IsGδ (Set.diagonal X) := by
  obtain ⟨B, hBc, -, hB⟩ := exists_countable_basis X
  let P : Set (Set X × Set X) := {p ∈ B ×ˢ B | Disjoint (closure p.1) (closure p.2)}
  have hPc : P.Countable := (hBc.prod hBc).mono (Set.sep_subset (B ×ˢ B) _)
  let W : P → Set (X × X) := fun p ↦
    ((closure p.val.1)ᶜ ×ˢ (closure p.val.1)ᶜ) ∪ ((closure p.val.2)ᶜ ×ˢ (closure p.val.2)ᶜ)
  have hWo : ∀ p : P, IsOpen (W p) := fun p ↦
    (isClosed_closure.isOpen_compl.prod isClosed_closure.isOpen_compl).union
      (isClosed_closure.isOpen_compl.prod isClosed_closure.isOpen_compl)
  have hdiag : Set.diagonal X = ⋂ p : P, W p := by
    ext ⟨x, y⟩
    simp only [Set.mem_diagonal_iff, Set.mem_iInter, W, Set.mem_union, Set.mem_prod,
      Set.mem_compl_iff]
    constructor
    · rintro rfl p
      by_cases hx : x ∈ closure p.val.1
      · right
        have hnot : x ∉ closure p.val.2 := Set.disjoint_left.mp p.property.2 hx
        exact ⟨hnot, hnot⟩
      · left
        exact ⟨hx, hx⟩
    · intro h
      by_contra hxy
      obtain ⟨U, ⟨hxU, hUo⟩, V, ⟨hyV, hVo⟩, hdisj⟩ :=
        (((nhds_basis_opens x).lift' (monotone_closure X)).disjoint_iff
          ((nhds_basis_opens y).lift' (monotone_closure X))).mp
          (disjoint_lift'_closure_nhds.mpr hxy)
      obtain ⟨U', hU'B, hxU', hU'U⟩ := hB.exists_subset_of_mem_open hxU hUo
      obtain ⟨V', hV'B, hyV', hV'V⟩ := hB.exists_subset_of_mem_open hyV hVo
      have hdisj' : Disjoint (closure U') (closure V') :=
        hdisj.mono (closure_mono hU'U) (closure_mono hV'V)
      have hp : (U', V') ∈ P := ⟨⟨hU'B, hV'B⟩, hdisj'⟩
      rcases h ⟨(U', V'), hp⟩ with ⟨hx', _⟩ | ⟨_, hy'⟩
      · exact hx' (subset_closure hxU')
      · exact hy' (subset_closure hyV')
  rw [hdiag]
  have : Countable P := hPc.to_subtype
  exact IsGδ.iInter_of_isOpen hWo

end TopologyByExample.AlmostDisjointnessPrinciples
