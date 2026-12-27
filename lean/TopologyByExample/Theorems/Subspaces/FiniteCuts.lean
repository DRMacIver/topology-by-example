/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Arithmetic
import Mathlib.Order.UpperLower.Basic
import Mathlib.Order.Prod.Lex.Basic
import Mathlib.Order.Interval.Finset.Nat

/-!
# Finite orientations of cuts and well-orders of graphs

Suppose every cut of a graph can be oriented with finite outdegree. A cardinal
induction gives a single finite-outdegree orientation. In the regular case a
recursively chosen cut controls all the initial segments at once. At a singular
cardinal we use orientations on a cofinal family of smaller sets. In countable
cofinality we combine the orientations on successive pairs of layers.

Ordering countable sets closed under the resulting orientation then gives a
well-order in which each vertex has only finitely many earlier neighbors.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Cardinal

namespace TopologyByExample.Subspaces

universe u

namespace FiniteCuts

variable {Γ : Type u} {G : Γ → Γ → Prop}

private def Cuts (G : Γ → Γ → Prop) : Prop :=
  ∀ s : Set Γ, ∃ L : Γ → Set Γ, (∀ i, (L i).Finite) ∧
    ∀ i j, G i j → i ∈ s → j ∉ s → j ∈ L i ∨ i ∈ L j

private def Orient (G : Γ → Γ → Prop) (A : Set Γ) : Prop :=
  ∃ L : Γ → Set Γ, (∀ i, (L i).Finite) ∧
    ∀ i ∈ A, ∀ j ∈ A, G i j → j ∈ L i ∨ i ∈ L j

private def ClosedUnder (P : Γ → Set Γ) (A : Set Γ) : Prop :=
  ∀ x ∈ A, P x ⊆ A

private theorem countable (G : Γ → Γ → Prop) [Countable Γ] : Orient G univ := by
  obtain ⟨e, he⟩ := exists_injective_nat Γ
  exact ⟨fun i ↦ e ⁻¹' Iic (e i), fun i ↦ (finite_Iic _).preimage he.injOn,
    fun i _ j _ _ ↦ le_total (e j) (e i)⟩

private theorem on_subtype (hcut : Cuts G) (A : Set Γ) :
    Cuts (fun i j : A ↦ G i j) := by
  intro s
  obtain ⟨L, hf, h⟩ := hcut (Subtype.val '' s)
  refine ⟨fun i ↦ Subtype.val ⁻¹' L i, fun i ↦ (hf _).preimage Subtype.val_injective.injOn,
    fun i j hg hi hj ↦ h i j hg (mem_image_of_mem _ hi) ?_⟩
  rintro ⟨k, hk, he⟩
  exact hj (Subtype.ext he ▸ hk)

private theorem extend_subtype (A : Set Γ)
    (h : Orient (fun i j : A ↦ G i j) univ) : Orient G A := by
  classical
  obtain ⟨L, hf, he⟩ := h
  let T (x : Γ) := if hx : x ∈ A then Subtype.val '' L ⟨x, hx⟩ else ∅
  refine ⟨T, fun x ↦ ?_, fun x hx y hy hg ↦ ?_⟩
  · by_cases hx : x ∈ A
    · rw [show T x = _ from dite_eq_left hx]
      exact (hf _).image _
    · rw [show T x = _ from dite_eq_right hx]
      exact finite_empty
  · simp only [T, hx, hy, ↓reduceDIte]
    exact (he ⟨x, hx⟩ (mem_univ _) ⟨y, hy⟩ (mem_univ _) hg).imp
      (mem_image_of_mem _) (mem_image_of_mem _)

-- At a vertex x, choose the first color if some initial segment below x
-- has infinitely many neighbors of x but only finitely many of that color.
private theorem initial_segments [LinearOrder Γ] [WellFoundedLT Γ]
    (hsymm : ∀ ⦃x y⦄, G x y → G y x) (hcut : Cuts G) :
    ∃ L : Γ → Set Γ, (∀ x, (L x).Finite) ∧
      ∀ A : Set Γ, IsLowerSet A → ClosedUnder L A →
        ∀ x ∉ A, {y ∈ A | G x y}.Finite := by
  classical
  let c : Γ → Prop := wellFounded_lt.fix fun x ih ↦
    ∃ A : Set Γ, IsLowerSet A ∧ x ∉ A ∧ {y ∈ A | G x y}.Infinite ∧
      {y ∈ A | G x y ∧ ∃ h : y < x, ih y h}.Finite
  let s := {x | c x}
  have eq (x : Γ) : x ∈ s ↔ ∃ A : Set Γ, IsLowerSet A ∧ x ∉ A ∧
      {y ∈ A | G x y}.Infinite ∧ {y ∈ A | G x y ∧ y ∈ s}.Finite := by
    change c x ↔ _
    rw [show c x = _ from wellFounded_lt.fix_eq _ x]
    constructor
    · rintro ⟨A, hl, hx, hinf, hfin⟩
      refine ⟨A, hl, hx, hinf, hfin.subset fun y hy ↦ ?_⟩
      exact ⟨hy.1, hy.2.1, lt_of_not_ge fun h ↦ hx (hl h hy.1), hy.2.2⟩
    · rintro ⟨A, hl, hx, hinf, hfin⟩
      exact ⟨A, hl, hx, hinf, hfin.subset fun y hy ↦ ⟨hy.1, hy.2.1, hy.2.2.choose_spec⟩⟩
  obtain ⟨L, hf, h⟩ := hcut s
  refine ⟨L, hf, fun A ha hL x hx ↦ ?_⟩
  by_cases hs : x ∈ s
  · obtain ⟨B, hb, _, hi, hfin⟩ := (eq x).mp hs
    have hf' : {y ∈ A ∩ B | G x y}.Finite := by
      refine (hfin.union (hf x)).subset fun y hy ↦ ?_
      by_cases hys : y ∈ s
      · exact Or.inl ⟨hy.1.2, hy.2, hys⟩
      · exact Or.inr ((h x y hy.2 hs hys).resolve_right fun he ↦ hx (hL y hy.1.1 he))
    by_cases hab : A ⊆ B
    · exact hf'.subset fun y hy ↦ ⟨⟨hy.1, hab hy.1⟩, hy.2⟩
    · obtain ⟨a, haa, hab'⟩ := not_subset.mp hab
      have hba : B ⊆ A := fun b hbb ↦ ha (le_of_not_ge fun h' ↦ hab' (hb h' hbb)) haa
      exact (hi (hf'.subset fun y hy ↦ ⟨⟨hba hy.1, hy.1⟩, hy.2⟩)).elim
  · by_contra hi
    refine hs ((eq x).mpr ⟨A, ha, hx, hi, (hf x).subset fun y hy ↦ ?_⟩)
    exact (h y x (hsymm hy.2.1) hy.2.2 hs).resolve_left (fun he ↦ hx (hL y hy.1 he))

private theorem hull (P : Γ → Set Γ) (Q : Set Γ → Prop)
    (hstep : ∀ A, Q A → Q (A ∪ ⋃ x ∈ A, P x))
    (hlim : ∀ A : ℕ → Set Γ, (∀ n, Q (A n)) → Q (⋃ n, A n))
    (S : Set Γ) (hs : Q S) :
    ∃ M, S ⊆ M ∧ Q M ∧ ClosedUnder P M := by
  let A : ℕ → Set Γ := Nat.rec S fun _ B ↦ B ∪ ⋃ x ∈ B, P x
  have ha (n) : Q (A n) := by
    induction n with
    | zero => exact hs
    | succ n ih => exact hstep _ ih
  refine ⟨⋃ n, A n, subset_iUnion A 0, hlim A ha, fun x hx y hy ↦ ?_⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hx
  exact mem_iUnion.mpr ⟨n + 1, Or.inr (mem_iUnion₂.mpr ⟨x, hn, hy⟩)⟩

private theorem small_hull (P : Γ → Set Γ) (μ : Cardinal.{u}) (hμ : ℵ₀ ≤ μ)
    (hP : ∀ x, #(P x) ≤ μ) (S : Set Γ) (hs : #S ≤ μ) :
    ∃ M, S ⊆ M ∧ #M ≤ μ ∧ ClosedUnder P M := by
  refine hull P (fun T ↦ #T ≤ μ) (fun A ha ↦ ?_) (fun A ha ↦ ?_) S hs
  · refine (mk_union_le _ _).trans (add_le_of_le hμ ha ((mk_biUnion_le P A).trans ?_))
    exact (mul_le_mul' ha (ciSup_le' fun i : A ↦ hP i)).trans_eq (mul_eq_self hμ)
  · let B (i : ULift.{u} ℕ) := A i.down
    have h : (⋃ n, A n) ⊆ ⋃ i, B i := iUnion_subset fun n ↦ subset_iUnion B (ULift.up n)
    have hn : #(ULift.{u} ℕ) ≤ μ := mk_le_aleph0.trans hμ
    have hi : (⨆ i, #↥(B i)) ≤ μ := ciSup_le fun i ↦ ha i.down
    exact (mk_le_mk_of_subset h).trans ((mk_iUnion_le B).trans
      ((mul_le_mul' hn hi).trans_eq (mul_eq_self hμ)))

private theorem first_stage {I : Type*} [LinearOrder I] [WellFoundedLT I]
    (M : I → Set Γ) (hcov : ∀ x, ∃ i, x ∈ M i) :
    ∃ t : Γ → I, (∀ x, x ∈ M (t x)) ∧ (∀ x i, x ∈ M i → t x ≤ i) := by
  let J (x : Γ) := {i | x ∈ M i}
  exact ⟨fun x ↦ wellFounded_lt.min (J x) (hcov x),
    fun x ↦ wellFounded_lt.min_mem (J x) (hcov x),
    fun x _ h ↦ le_of_not_gt (wellFounded_lt.not_lt_min (J x) h)⟩

private theorem combine {I : Type u} [LinearOrder I] [WellFoundedLT I]
    (hsymm : ∀ ⦃x y⦄, G x y → G y x)
    (hsmall : ∀ A : Set Γ, #A < #Γ → Orient G A) (P : Γ → Set Γ)
    (hout : ∀ A, ClosedUnder P A → ∀ x ∉ A, {y ∈ A | G x y}.Finite)
    (M : I → Set Γ) (hcov : ∀ x, ∃ i, x ∈ M i)
    (hsize : ∀ i, #(M i) < #Γ) (hcl : ∀ i, ClosedUnder P (M i)) :
    Orient G univ := by
  obtain ⟨t, ht, hfirst⟩ := first_stage M hcov
  choose L hf hL using fun i ↦ hsmall (M i) (hsize i)
  let A (x : Γ) := ⋃ i ∈ Iio (t x), M i
  have hc (x) : ClosedUnder P (A x) := by
    intro y hy z hz
    obtain ⟨i, hi, hy'⟩ := mem_iUnion₂.mp hy
    exact mem_iUnion₂.mpr ⟨i, hi, hcl i y hy' hz⟩
  have hx (x) : x ∉ A x := by
    intro h
    obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.mp h
    exact (hfirst x i hi').not_gt hi
  let T (x : Γ) := L (t x) x ∪ {y ∈ A x | G x y}
  have incl (x y) (h : t y ≤ t x) (hg : G x y) : y ∈ T x ∨ x ∈ T y := by
    rcases h.lt_or_eq with h | h
    · exact Or.inl (Or.inr ⟨mem_iUnion₂.mpr ⟨t y, h, ht y⟩, hg⟩)
    · have hxy : y ∈ M (t x) := h ▸ ht y
      exact (hL (t x) x (ht x) y hxy hg).imp Or.inl (fun h' ↦ Or.inl (h.symm ▸ h'))
  refine ⟨T, fun x ↦ (hf (t x) x).union (hout (A x) (hc x) x (hx x)), fun x _ y _ hg ↦ ?_⟩
  rcases le_total (t y) (t x) with h | h
  · exact incl x y h hg
  · exact (incl y x h (hsymm hg)).symm

private theorem small_union {L : Γ → Set Γ} (hf : ∀ x, (L x).Finite)
    (hu : ℵ₀ < #Γ) {A : Set Γ} (ha : #A < #Γ) : #(⋃ x ∈ A, L x) < #Γ := by
  refine (mk_biUnion_le L A).trans_lt (mul_lt_of_lt hu.le ha ?_)
  exact (ciSup_le' fun x : A ↦ le_aleph0_iff_set_countable.mpr (hf x).countable).trans_lt hu

private theorem regular_case [LinearOrder Γ] [WellFoundedLT Γ]
    (hsymm : ∀ ⦃x y⦄, G x y → G y x) (hcut : Cuts G)
    (hsmall : ∀ A : Set Γ, #A < #Γ → Orient G A) (hu : ℵ₀ < #Γ)
    (hi : ∀ x : Γ, #(Iic x) < #Γ)
    (hreg : ∀ A : Set Γ, #A < #Γ → BddAbove A) : Orient G univ := by
  obtain ⟨L, hf, hL⟩ := initial_segments hsymm hcut
  let P (x : Γ) := Iic x ∪ L x
  have size {A : Set Γ} (ha : BddAbove A) : #A < #Γ := by
    obtain ⟨x, hx⟩ := ha
    exact (mk_le_mk_of_subset (show A ⊆ Iic x from hx)).trans_lt (hi x)
  have step (A : Set Γ) (ha : BddAbove A) : BddAbove (A ∪ ⋃ x ∈ A, P x) := by
    obtain ⟨b, hb⟩ := hreg _ (small_union hf hu (size ha))
    obtain ⟨a, ha⟩ := ha
    refine ⟨max a b, fun y hy ↦ ?_⟩
    rcases hy with hy | hy
    · exact (ha hy).trans (le_max_left _ _)
    obtain ⟨x, hx, hy'⟩ := mem_iUnion₂.mp hy
    rcases hy' with hy' | hy'
    · exact (le_trans hy' (ha hx)).trans (le_max_left _ _)
    · exact (hb (mem_iUnion₂.mpr ⟨x, hx, hy'⟩)).trans (le_max_right _ _)
  have lim (A : ℕ → Set Γ) (ha : ∀ n, BddAbove (A n)) : BddAbove (⋃ n, A n) := by
    choose b hb using ha
    obtain ⟨x, hx⟩ := hreg (range b)
      ((le_aleph0_iff_set_countable.mpr (countable_range _)).trans_lt hu)
    refine ⟨x, fun y hy ↦ ?_⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp hy
    exact (hb n hn).trans (hx (mem_range_self n))
  choose M hm hs hc using fun x : Γ ↦ hull P BddAbove step lim (Iic x) bddAbove_Iic
  refine combine hsymm hsmall P (fun A h ↦ hL A ?_ ?_) M
    (fun x ↦ ⟨x, hm x le_rfl⟩) (fun i ↦ size (hs i)) hc
  · exact fun y x hxy hy ↦ h y hy (Or.inl hxy)
  · exact fun y hy z hz ↦ h y hy (Or.inr hz)

-- Close each block under the orientations of every member of a small cofinal
-- family. An infinite set of neighbors would contain a countably infinite set
-- and hence be witnessed in one member of the family.
private theorem singular_case [LinearOrder Γ] [WellFoundedLT Γ]
    (hsymm : ∀ ⦃x y⦄, G x y → G y x)
    (hsmall : ∀ A : Set Γ, #A < #Γ → Orient G A) (hu : ℵ₀ < #Γ)
    (hi : ∀ x : Γ, #(Iic x) < #Γ)
    (hcount : ∀ A : Set Γ, A.Countable → BddAbove A)
    (I : Set Γ) (hI : #I < #Γ) (hcof : ∀ x : Γ, ∃ i : I, x ≤ i.val) :
    Orient G univ := by
  choose L hf hL using fun i : I ↦ hsmall (Iic i.val) (hi i)
  let P (x : Γ) := ⋃ i : I, L i x
  let μ := max ℵ₀ #I
  have hμ : ℵ₀ ≤ μ := le_max_left _ _
  have hP (x) : #(P x) ≤ μ := by
    have hl : (⨆ i : I, #↥(L i x)) ≤ μ := ciSup_le' fun i ↦
      (le_aleph0_iff_set_countable.mpr (hf i x).countable).trans hμ
    exact (mk_iUnion_le _).trans
      ((mul_le_mul' (show #I ≤ μ from le_max_right _ _) hl).trans_eq (mul_eq_self hμ))
  have stage (i : I) : ∃ M, Iic i.val ⊆ M ∧ #M < #Γ ∧ ClosedUnder P M := by
    obtain ⟨M, hm, hs, hc⟩ := small_hull P (max μ #(Iic i.val))
      (hμ.trans (le_max_left _ _)) (fun x ↦ (hP x).trans (le_max_left _ _))
      (Iic i.val) (le_max_right _ _)
    exact ⟨M, hm, hs.trans_lt (max_lt (max_lt hu hI) (hi i)), hc⟩
  choose M hm hs hc using stage
  refine combine hsymm hsmall P (fun A ha x hx ↦ ?_) M (fun x ↦ ?_) hs hc
  · by_contra hn
    obtain ⟨B, hb, hcB, hinf⟩ :=
      (show {y ∈ A | G x y}.Infinite from hn).exists_subset_countable_infinite
    obtain ⟨b, hbound⟩ := hcount B hcB
    obtain ⟨i, hi'⟩ := hcof (max x b)
    refine hinf ((hf i x).subset fun y hy ↦ ?_)
    have hy' := hb hy
    have hye : y ≤ i.val := (hbound hy).trans ((le_max_right _ _).trans hi')
    exact (hL i x ((le_max_left _ _).trans hi') y hye hy'.2).resolve_right
      fun h ↦ hx (ha y hy'.1 (mem_iUnion.mpr ⟨i, h⟩))
  · obtain ⟨i, hi'⟩ := hcof x
    exact ⟨i, hm i hi'⟩

-- When the cofinality is countable, enlarge each stage by one step of the
-- orientation of its cut. Each vertex now has only finitely many neighbors
-- more than one stage behind it.
private theorem omega_case [LinearOrder Γ]
    (hsymm : ∀ ⦃x y⦄, G x y → G y x) (hcut : Cuts G)
    (hsmall : ∀ A : Set Γ, #A < #Γ → Orient G A) (hu : ℵ₀ < #Γ)
    (hi : ∀ x : Γ, #(Iic x) < #Γ)
    (f : ℕ → Γ) (hcof : ∀ x, ∃ n, x ≤ f n) : Orient G univ := by
  choose L hf hL using hcut
  let M : ℕ → Set Γ := Nat.rec (Iic (f 0)) fun n A ↦
    Iic (f (n + 1)) ∪ (A ∪ ⋃ x ∈ A, L A x)
  have hm : Monotone M := monotone_nat_of_le_succ fun n x hx ↦ Or.inr (Or.inl hx)
  have hs (n : ℕ) : #↥(M n) < #Γ := by
    induction n with
    | zero => exact hi _
    | succ n ih =>
      have h := small_union (hf (M n)) hu ih
      exact (mk_union_le _ _).trans_lt (add_lt_of_lt hu.le (hi _)
        ((mk_union_le _ _).trans_lt (add_lt_of_lt hu.le ih h)))
  have cover (x) : ∃ n, x ∈ M n := by
    obtain ⟨n, hn⟩ := hcof x
    refine ⟨n, ?_⟩
    cases n with
    | zero => exact hn
    | succ n => exact Or.inl hn
  obtain ⟨t, ht, hfirst⟩ := first_stage M cover
  let far (x : Γ) := {y | t y + 1 < t x ∧ G x y}
  have hfar (x) : (far x).Finite := by
    cases htx : t x with
    | zero => exact finite_empty.subset fun y hy ↦ False.elim ((Nat.not_lt_zero _) (htx ▸ hy.1))
    | succ k =>
      cases k with
      | zero =>
        refine finite_empty.subset fun y hy ↦ ?_
        have := hy.1
        omega
      | succ n =>
        have hmiss : x ∉ M (n + 1) := by
          intro h
          have := hfirst x (n + 1) h
          omega
        refine (hf (M n) x).subset fun y hy ↦ ?_
        have hlt := hy.1
        have hym : y ∈ M n := hm (show t y ≤ n by omega) (ht y)
        refine (hL (M n) y x (hsymm hy.2) hym (fun h ↦ hmiss (hm n.le_succ h))).resolve_left ?_
        exact fun h ↦ hmiss (Or.inr (Or.inr (mem_iUnion₂.mpr ⟨y, hym, h⟩)))
  choose D hd hD using fun n ↦ hsmall (M n) (hs n)
  let T (x : Γ) := (D (t x) x ∪ D (t x + 1) x) ∪ far x
  have incl (x y) (h : t y ≤ t x) (hg : G x y) : y ∈ T x ∨ x ∈ T y := by
    by_cases hfar' : t y + 1 < t x
    · exact Or.inl (Or.inr ⟨hfar', hg⟩)
    rcases hD (t x) x (ht x) y (hm h (ht y)) hg with hxy | hyx
    · exact Or.inl (Or.inl (Or.inl hxy))
    · right
      left
      rcases h.lt_or_eq with hlt | he
      · exact Or.inr ((show t x = t y + 1 by omega) ▸ hyx)
      · exact Or.inl (he.symm ▸ hyx)
  refine ⟨T, fun x ↦ ((hd _ _).union (hd _ _)).union (hfar x), fun x _ y _ hg ↦ ?_⟩
  rcases le_total (t y) (t x) with h | h
  · exact incl x y h hg
  · exact (incl y x h (hsymm hg)).symm

private theorem cofinal [LinearOrder Γ] {A : Set Γ} (h : ¬BddAbove A) (x : Γ) :
    ∃ i : A, x ≤ i.val := by
  by_contra! hn
  exact h ⟨x, fun y hy ↦ (hn ⟨y, hy⟩).le⟩

private theorem orient_all (κ : Cardinal.{u}) :
    ∀ (V : Type u) (R : V → V → Prop), #V = κ →
      (∀ ⦃x y⦄, R x y → R y x) → Cuts R → Orient R univ := by
  induction κ using WellFoundedLT.induction with
  | ind κ ih =>
    intro V R he hsymm hcut
    have hsmall (A : Set V) (ha : #A < #V) : Orient R A := by
      refine extend_subtype A (ih #A (ha.trans_eq he) A _ rfl ?_ (on_subtype hcut A))
      exact fun _ _ h ↦ hsymm h
    rcases le_or_gt #V ℵ₀ with hc | hu
    · have : Countable V := mk_le_aleph0_iff.mp hc
      exact countable R
    obtain ⟨_, _, horder⟩ := exists_ord_eq_type_lt V
    have : Infinite V := aleph0_le_mk_iff.mp hu.le
    have hi (x : V) : #(Iic x) < #V := mk_Iic_lt x horder hu.le
    by_cases hreg : ∀ A : Set V, #A < #V → BddAbove A
    · exact regular_case hsymm hcut hsmall hu hi hreg
    by_cases hc : ∀ A : Set V, A.Countable → BddAbove A
    · push Not at hreg
      obtain ⟨A, ha, hcof⟩ := hreg
      exact singular_case hsymm hsmall hu hi hc A ha (cofinal hcof)
    · push Not at hc
      obtain ⟨A, ha, hcof⟩ := hc
      obtain ⟨f, hf⟩ := Set.countable_iff_exists_subset_range.mp ha
      refine omega_case hsymm hcut hsmall hu hi f (fun x ↦ ?_)
      obtain ⟨i, hi'⟩ := cofinal hcof x
      obtain ⟨n, hn⟩ := hf i.property
      exact ⟨n, hn.symm ▸ hi'⟩

-- Take the first countable closed set containing the vertex, with ties
-- broken by an enumeration of that set.
private theorem rank (h : Orient G univ) :
    ∃ r : Γ → Ordinal.{u}, Function.Injective r ∧ ∀ i, {j | G i j ∧ r j < r i}.Finite := by
  obtain ⟨L, hf, he⟩ := h
  obtain ⟨_, _, _⟩ := exists_ord_eq_type_lt Γ
  choose M hm hs hc using fun x : Γ ↦ small_hull L ℵ₀ le_rfl
    (fun y ↦ le_aleph0_iff_set_countable.mpr (hf y).countable) {x}
    (le_aleph0_iff_set_countable.mpr (countable_singleton x))
  obtain ⟨t, ht, hfirst⟩ := first_stage M fun x ↦ ⟨x, hm x rfl⟩
  choose e hinj using fun i ↦ countable_iff_exists_injOn.mp
    (le_aleph0_iff_set_countable.mp (hs i))
  let f (x : Γ) : Γ ×ₗ ℕ := toLex (t x, e (t x) x)
  have inj : Function.Injective f := by
    intro x y hxy
    have h : (t x, e (t x) x) = (t y, e (t y) y) := toLex.injective hxy
    obtain ⟨h₁, h₂⟩ := Prod.mk.inj h
    rw [h₁] at h₂
    exact hinj (t y) (h₁ ▸ ht x) (ht y) h₂
  let p := Ordinal.typein ((· < ·) : Γ ×ₗ ℕ → Γ ×ₗ ℕ → Prop)
  refine ⟨p ∘ f, (Ordinal.typein_injective _).comp inj, fun x ↦ ?_⟩
  have finite : {y ∈ M (t x) | e (t x) y < e (t x) x}.Finite :=
    (finite_Iio (e (t x) x)).of_injOn (f := e (t x)) (fun _ h ↦ h.2)
      ((hinj (t x)).mono fun _ h ↦ h.1)
  refine ((hf x).union finite).subset fun y hy ↦ ?_
  have hlt : f y < f x := (Ordinal.typein_lt_typein _).mp hy.2
  rcases Prod.Lex.toLex_lt_toLex.mp hlt with h | ⟨h, h'⟩
  · exact Or.inl ((he x (mem_univ _) y (mem_univ _) hy.1).resolve_right
      (fun h' ↦ h.not_ge (hfirst x _ (hc (t y) y (ht y) h'))))
  · change t y = t x at h
    change e (t y) y < e (t x) x at h'
    exact Or.inr ⟨h ▸ ht y, h ▸ h'⟩

end FiniteCuts

/-- If every cut of a symmetric graph admits a finite-outdegree orientation,
there is a well-order in which each vertex has only finitely many earlier
neighbors. No restriction on the cardinality of the graph is needed. -/
theorem wellOrder_of_finite_cuts {Γ : Type u} (G : Γ → Γ → Prop)
    (hsymm : ∀ ⦃i j⦄, G i j → G j i)
    (hcut : ∀ s : Set Γ, ∃ L : Γ → Set Γ, (∀ i, (L i).Finite) ∧
      ∀ i j, G i j → i ∈ s → j ∉ s → j ∈ L i ∨ i ∈ L j) :
    ∃ r : Γ → Ordinal.{u}, Function.Injective r ∧ ∀ i, {j | G i j ∧ r j < r i}.Finite :=
  FiniteCuts.rank (FiniteCuts.orient_all #Γ Γ G rfl hsymm hcut)

end TopologyByExample.Subspaces
