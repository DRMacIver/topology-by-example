/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SplittingCompacta.Space
import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Splitting reals with countable supports

Consider a family of at least `𝔠` reals together with countable supports for the countable subsets
of `ω₁ × ω₁`. A real whose index is outside the supports of the data splits every infinite
set of levels read off from the data. The restrictions of a subset of `ω₁ × ω₁` to `δ × δ` are
supported by the first `δ` terms of a single sequence of indices, for stationarily many `δ`.
Families of Cohen reals and of random reals have these properties, the support of a set being the
set of coordinates used by a name.

This assumption gives a splitting system by recursion on the length of the node: the index of the
real of a node avoids the supports of the node and of its levels, and different nodes have
different indices.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public noncomputable section

open Set Cardinal

namespace TopologyByExample.SplittingCompacta

open OrdinalCombinatorics

/-- The natural numbers as countable ordinals. -/
@[expose] def num (n : ℕ) : OmegaOne :=
  Ordinal.ToType.mk ⟨n, by
    rw [mem_Iio, Nat.cast_zero, zero_add]
    exact (Ordinal.natCast_lt_omega0 n).trans_le (Ordinal.omega0_le_omega 1)⟩

theorem num_injective : Function.Injective num := fun m n h ↦ by
  exact Nat.cast_injective (R := Ordinal.{0})
    (congrArg Subtype.val (Ordinal.ToType.mk.injective h))

/-- The values under `L` of the first differences, below `δ`, of row `j` of `X` from the rows of
`Y` before `γ`. -/
@[expose] def firstDiffs (X L Y : Set (OmegaOne × OmegaOne)) (j γ δ : OmegaOne) : Set ℕ :=
  {n | ∃ d < δ, (d, num n) ∈ L ∧ ∃ k < γ, ((j, d) ∈ X ↔ (k, d) ∉ Y) ∧
    ∀ b < d, ((j, b) ∈ X ↔ (k, b) ∈ Y)}

/-- The set `r` splits `A`. -/
@[expose] def SplitsSet (r A : Set ℕ) : Prop := (A ∩ r).Infinite ∧ (A \ r).Infinite

/-- Supports for a family of splitting reals, with no restriction on its cardinality. -/
@[expose] def HasSupports {I : Type} (r : I → Set ℕ)
    (N : Set I → Set (OmegaOne × OmegaOne) → Prop) : Prop :=
    (∀ E : Set (OmegaOne × OmegaOne), E.Countable → ∃ A : Set I, A.Countable ∧ N A E) ∧
    (∀ A B C X L Y, N A X → N B L → N C Y → ∀ i, i ∉ A → i ∉ B → i ∉ C → ∀ j γ δ,
      (firstDiffs X L Y j γ δ).Infinite → SplitsSet (r i) (firstDiffs X L Y j γ δ)) ∧
    ∀ Z : Set (OmegaOne × OmegaOne), ∃ a : OmegaOne → I, ∀ f : OmegaOne → OmegaOne, ∃ δ,
      (∃ ξ, ξ < δ) ∧ (∀ ξ < δ, f ξ < δ) ∧ ∃ A E, N A E ∧ (∀ i ∈ A, ∃ ξ < δ, a ξ = i) ∧
        ∀ u < δ, ∀ v < δ, ((u, v) ∈ E ↔ (u, v) ∈ Z)

/-- There are at least `𝔠` reals and a relation of support between countable sets of indices and
countable subsets of `ω₁ × ω₁`, such that a real splits the sets read off from data whose supports
do not contain its index, and such that every subset of `ω₁ × ω₁` is supported by a sequence. -/
@[expose] def SupportedSplitting : Prop :=
  ∃ (I : Type) (r : I → Set ℕ) (N : Set I → Set (OmegaOne × OmegaOne) → Prop),
    (∃ f : Set ℕ → I, Function.Injective f) ∧ HasSupports r N

namespace Coding

/-- A node is a binary sequence of countable length. -/
abbrev Node := Σ a : OmegaOne, (Iio a → Bool)

/-- The node of length `a` on the branch `x`. -/
@[expose] def node (a : OmegaOne) (x : Branch) : Node := ⟨a, fun b ↦ x b⟩

theorem node_eq_iff {a b : OmegaOne} {x y : Branch} :
    node a x = node b y ↔ a = b ∧ AgreeBelow x y a := by
  constructor
  · intro h
    obtain rfl : a = b := congrArg Sigma.fst h
    have h := eq_of_heq (Sigma.mk.inj h).2
    exact ⟨rfl, fun c hc ↦ congrFun h ⟨c, hc⟩⟩
  · rintro ⟨rfl, h⟩
    exact congrArg (Sigma.mk a) (funext fun c ↦ h c c.property)

private theorem mk_node_le : #Node ≤ 𝔠 := by
  have h1 : #OmegaOne ≤ 𝔠 := by
    refine le_trans (le_of_eq ?_) aleph_one_le_continuum
    change #(Ordinal.omega _).ToType = _
    rw [mk_toType, Ordinal.card_omega, Nat.cast_zero, zero_add]
  rw [mk_sigma]
  refine (sum_le_mk_mul_iSup _).trans ?_
  refine (mul_le_mul' h1 (ciSup_le' fun a ↦ ?_)).trans (mul_eq_self aleph0_le_continuum).le
  rw [mk_pi, prod_const', mk_bool]
  exact (power_le_power_left two_ne_zero mk_le_aleph0).trans_eq two_power_aleph0

/-- The data describing a node. -/
@[expose] def nodeSet (t : Node) : Set (OmegaOne × OmegaOne) :=
  {p | p.1 = num 0 ∧ ∃ h : p.2 < t.1, t.2 ⟨p.2, h⟩ = true}

/-- The data describing the levels at a node. -/
@[expose] def levelSet (a : OmegaOne) (l : OmegaOne → ℕ) : Set (OmegaOne × OmegaOne) :=
  {p | p.1 < a ∧ p.2 = num (l p.1)}

theorem countable_nodeSet (t : Node) : (nodeSet t).Countable := by
  refine Countable.mono ?_ ((countable_Iio t.1).image fun b ↦ (num 0, b))
  rintro ⟨_, b⟩ ⟨rfl, hb, _⟩
  exact ⟨b, hb, rfl⟩

theorem countable_levelSet (a : OmegaOne) (l : OmegaOne → ℕ) :
    (levelSet a l).Countable := by
  refine Countable.mono ?_ ((countable_Iio a).image fun b ↦ (b, num (l b)))
  rintro ⟨b, c⟩ ⟨hb, hc⟩
  exact ⟨b, hb, Prod.ext rfl hc.symm⟩

variable {I : Type}

/-- Nodes have distinct indices avoiding countable sets which depend on further data. -/
private theorem exists_pick {D : Type*} (hI : ∃ f : Set ℕ → I, Function.Injective f)
    (B : Node → D → Set I) (hB : ∀ t l, (B t l).Countable) :
    ∃ i : Node → D → I, (∀ t l, i t l ∉ B t l) ∧ ∀ t l t' l', i t l = i t' l' → t = t' := by
  obtain ⟨f, hf⟩ := hI
  have hc : 𝔠 ≤ #I := by simpa using mk_le_of_injective hf
  have h0 : ℵ₀ ≤ #I := aleph0_le_continuum.trans hc
  have h1 : #OmegaOne ≤ #I := by
    refine le_trans (le_of_eq ?_) (aleph_one_le_continuum.trans hc)
    change #(Ordinal.omega _).ToType = _
    rw [mk_toType, Ordinal.card_omega, Nat.cast_zero, zero_add]
  obtain ⟨e⟩ : #(Node × OmegaOne) ≤ #I := by
    rw [mk_prod, lift_id, lift_id]
    exact (mul_le_mul' (mk_node_le.trans hc) h1).trans (mul_eq_self h0).le
  have key (t : Node) (l : D) : ∃ ξ, e (t, ξ) ∉ B t l := by
    by_contra! h
    have h' : (univ : Set OmegaOne).Countable :=
      countable_of_injective_of_countable_image (f := fun ξ ↦ e (t, ξ))
        (fun ξ _ η _ h ↦ (Prod.mk.inj (e.injective h)).2)
        ((hB t l).mono (by rintro _ ⟨ξ, -, rfl⟩; exact h ξ))
    obtain ⟨b, hb⟩ := exists_forall_lt h'
    exact (hb b (mem_univ _)).false
  choose ξ hξ using key
  exact ⟨fun t l ↦ e (t, ξ t l), hξ, fun t l t' l' h ↦ (Prod.mk.inj (e.injective h)).1⟩

/-- The recursion producing the system. -/
theorem exists_system (r : I → Set ℕ) (i : Node → (OmegaOne → ℕ) → I) :
    ∃ S : System, ∀ a x, S.real a x = fun n ↦
      open Classical in decide (n ∈ r (i (node a x) (S.level x a))) := by
  classical
  have hidx (a : OmegaOne) : ∃ g : OmegaOne → ℕ, InjOn g (Iio a) :=
    countable_iff_exists_injOn.mp (countable_Iio a)
  choose g hg using hidx
  let lev (a : OmegaOne) (prev : ∀ b, b < a → Branch → (ℕ → Bool) × (OmegaOne → ℕ))
      (x : Branch) (d : OmegaOne) : ℕ :=
    sInf {n | ∃ b, ∃ h : b < a, g a b = n ∧
      (b = d ∨ d < b ∧ (prev b h x).1 ((prev b h x).2 d) ≠ x b)}
  let step (a : OmegaOne) (prev : ∀ b, b < a → Branch → (ℕ → Bool) × (OmegaOne → ℕ))
      (x : Branch) : (ℕ → Bool) × (OmegaOne → ℕ) :=
    (fun n ↦ decide (n ∈ r (i (node a x) (lev a prev x))), lev a prev x)
  let R : OmegaOne → Branch → (ℕ → Bool) × (OmegaOne → ℕ) := wellFounded_lt.fix step
  have hR (a : OmegaOne) : R a = step a fun b _ ↦ R b := wellFounded_lt.fix_eq step a
  have hR2 (a x d) : (R a x).2 d = sInf {n | ∃ b < a, g a b = n ∧
      (b = d ∨ d < b ∧ (R b x).1 ((R b x).2 d) ≠ x b)} := by
    rw [hR]
    simp only [step, lev, exists_prop]
  have hR1 (a x) : (R a x).1 = fun n ↦ decide (n ∈ r (i (node a x) (R a x).2)) := by
    rw [hR]
  have hcongr (a : OmegaOne) : ∀ x y, AgreeBelow x y a → R a x = R a y := by
    induction a using WellFoundedLT.induction with
    | ind a ih =>
      intro x y h
      have h2 : (R a x).2 = (R a y).2 := by
        funext d
        rw [hR2, hR2]
        congr 1
        ext n
        refine exists_congr fun b ↦ and_congr_right fun hb ↦ and_congr_right fun _ ↦
          or_congr_right (and_congr_right fun _ ↦ ?_)
        rw [ih b hb x y (h.mono hb.le), h b hb]
      refine Prod.ext ?_ h2
      rw [hR1, hR1, h2, node_eq_iff.mpr ⟨rfl, h⟩]
  let S : System :=
    { index := g
      index_injOn := hg
      real := fun a x ↦ (R a x).1
      real_congr := fun {a x y} h ↦ congrArg Prod.fst (hcongr a x y h) }
  have hl (a : OmegaOne) : ∀ x, S.level x a = (R a x).2 := by
    induction a using WellFoundedLT.induction with
    | ind a ih =>
      intro x
      funext d
      rw [System.level_def, hR2]
      congr 1
      ext n
      refine exists_congr fun b ↦ and_congr_right fun hb ↦ and_congr_right fun _ ↦
        or_congr_right (and_congr_right fun _ ↦ ?_)
      rw [ih b hb x]
  refine ⟨S, fun a x ↦ ?_⟩
  rw [hl]
  exact hR1 a x

theorem firstDiffs_eq (S : System) {Y : Set (OmegaOne × OmegaOne)} {a γ δ : OmegaOne}
    (hδ : δ ≤ a) (x : Branch) (y : OmegaOne → Branch)
    (hY : ∀ k < γ, ∀ b < δ, ((k, b) ∈ Y ↔ y k b = true)) :
    firstDiffs (nodeSet (node a x)) (levelSet a (S.level x a)) Y (num 0) γ δ =
      S.levels (y '' Iio γ) δ x a := by
  have hX {b} (hb : b < a) : (num 0, b) ∈ nodeSet (node a x) ↔ x b = true :=
    ⟨fun ⟨_, _, h⟩ ↦ h, fun h ↦ ⟨rfl, hb, h⟩⟩
  ext n
  constructor
  · rintro ⟨d, hd, ⟨-, hn⟩, k, hk, hne, hb⟩
    refine ⟨_, ⟨k, hk, rfl⟩, d, hd, ⟨fun b hbd ↦ ?_, fun h ↦ ?_⟩, (num_injective hn).symm⟩
    · have := (hX (hbd.trans (hd.trans_le hδ))).symm.trans
        ((hb b hbd).trans (hY k hk b (hbd.trans hd)))
      exact Bool.eq_iff_iff.mpr this
    · rw [hX (hd.trans_le hδ), hY k hk d hd, h] at hne
      exact (iff_not_self hne).elim
  · rintro ⟨_, ⟨k, hk, rfl⟩, d, hd, h, rfl⟩
    refine ⟨d, hd, ⟨hd.trans_le hδ, rfl⟩, k, hk, ?_, fun b hbd ↦ ?_⟩
    · rw [hX (hd.trans_le hδ), hY k hk d hd]
      have := h.2
      revert this
      cases x d <;> cases y k d <;> simp
    · rw [hX (hbd.trans (hd.trans_le hδ)), hY k hk b (hbd.trans hd), h.1 b hbd]

theorem splits_of_splitsSet {A r : Set ℕ} (h : SplitsSet r A) :
    Splits A (open Classical in fun n ↦ decide (n ∈ r)) := by
  rintro (_ | _)
  · exact h.2.mono fun n (hn : n ∈ A \ r) ↦ ⟨hn.1, by classical exact decide_eq_false hn.2⟩
  · exact h.1.mono fun n (hn : n ∈ A ∩ r) ↦ ⟨hn.1, by classical exact decide_eq_true hn.2⟩

/-- A countable set of branches can be coded as a countable relation for the
first-difference tests below a given height. -/
theorem exists_rows {Y : Set Branch} (hY : Y.Countable) (hne : Y.Nonempty) (δ : OmegaOne) :
    ∃ (y : OmegaOne → Branch) (γ : OmegaOne) (Z : Set (OmegaOne × OmegaOne)),
      y '' Iio γ = Y ∧ Z.Countable ∧ ∀ k < γ, ∀ b < δ, ((k, b) ∈ Z ↔ y k b = true) := by
  classical
  obtain ⟨z, rfl⟩ := hY.exists_eq_range hne
  obtain ⟨γ, hγ⟩ := exists_forall_lt (countable_range num)
  let y (k : OmegaOne) : Branch := if h : ∃ n, num n = k then z h.choose else z 0
  have hy : y '' Iio γ = range z := by
    ext w
    constructor
    · rintro ⟨k, -, rfl⟩
      change (if h : ∃ n, num n = k then z h.choose else z 0) ∈ range z
      split
      · exact mem_range_self _
      · exact mem_range_self _
    · rintro ⟨n, rfl⟩
      have hex : ∃ m, num m = num n := ⟨n, rfl⟩
      refine ⟨num n, hγ _ (mem_range_self n), ?_⟩
      exact (dite_eq_left hex).trans (congrArg z (num_injective hex.choose_spec))
  let Z : Set (OmegaOne × OmegaOne) := {p | p.1 < γ ∧ p.2 < δ ∧ y p.1 p.2 = true}
  have hZ : Z.Countable := by
    refine Countable.mono ?_ ((countable_Iio γ).prod (countable_Iio δ))
    rintro p ⟨h, h', _⟩
    exact ⟨h, h'⟩
  exact ⟨y, γ, Z, hy, hZ, fun _ hk _ hb ↦ ⟨fun h ↦ h.2.2, fun h ↦ ⟨hk, hb, h⟩⟩⟩

end Coding

open Coding

/-- Splitting reals with supports give the splitting principle. -/
theorem SupportedSplitting.splittingPrinciple (h : SupportedSplitting) : SplittingPrinciple := by
  classical
  obtain ⟨I, r, N, hI, hsupp, hsplit, hseq⟩ := h
  choose! A hAc hA using hsupp
  obtain ⟨i, hi, hinj⟩ := exists_pick (D := OmegaOne → ℕ) hI
    (fun t l ↦ A (nodeSet t) ∪ A (levelSet t.1 l)) fun t l ↦
      (hAc _ (countable_nodeSet t)).union (hAc _ (countable_levelSet _ l))
  obtain ⟨S, hS⟩ := exists_system r i
  let j (a : OmegaOne) (x : Branch) : I := i (node a x) (S.level x a)
  have hgood {Y : Set (OmegaOne × OmegaOne)} {C : Set I} {a γ δ : OmegaOne} (hC : N C Y)
      (hδ : δ ≤ a) (x : Branch) (hj : j a x ∉ C) (y : OmegaOne → Branch)
      (hY : ∀ k < γ, ∀ b < δ, ((k, b) ∈ Y ↔ y k b = true)) :
      S.GoodAt (y '' Iio γ) δ x a := by
    intro hinf
    rw [hS a x]
    rw [← firstDiffs_eq S hδ x y hY] at hinf ⊢
    exact splits_of_splitsSet (hsplit _ _ _ _ _ _ (hA _ (countable_nodeSet _))
      (hA _ (countable_levelSet a _)) hC _
      (fun h ↦ hi (node a x) (S.level x a) (.inl h))
      (fun h ↦ hi (node a x) (S.level x a) (.inr h)) hj
      _ _ _ hinf)
  refine ⟨S, fun Y hY δ ↦ ?_, fun y f ↦ ?_⟩
  · rcases Y.eq_empty_or_nonempty with rfl | hne
    · refine ⟨∅, countable_empty, fun a _ x _ h ↦ (h ?_).elim⟩
      convert finite_empty
      exact eq_empty_of_forall_notMem fun _ ⟨_, h, _⟩ ↦ h
    obtain ⟨y, γ, Z, hy, hZ, hmem⟩ := exists_rows hY hne δ
    refine ⟨(fun k : I ↦ if h : ∃ p : OmegaOne × Branch, j p.1 p.2 = k then h.choose else
      (δ, hne.choose)) '' A Z, (hAc Z hZ).image _, fun a ha x hx ↦ ?_⟩
    rw [← hy]
    refine hgood (Y := Z) (hA Z hZ) ha x (fun hmem ↦ ?_) y hmem
    have hex : ∃ p : OmegaOne × Branch, j p.1 p.2 = j a x := ⟨(a, x), rfl⟩
    have he := node_eq_iff.mp (hinj _ _ _ _ hex.choose_spec)
    exact hx _ ⟨j a x, hmem, dite_eq_left hex⟩ he.1 (he.2.mono he.1.ge)
  · obtain ⟨c, hc⟩ := hseq {p | y p.1 p.2 = true}
    let g (ξ : OmegaOne) : OmegaOne :=
      if h : ∃ p : OmegaOne × Branch, j p.1 p.2 = c ξ then h.choose.1 else ξ
    obtain ⟨δ, hne, hδ, C, E, hN, hC, hE⟩ := hc fun ξ ↦ max (f ξ) (g ξ)
    refine ⟨δ, hne, fun ξ hξ ↦ (le_max_left _ _).trans_lt (hδ ξ hξ), fun a ha x ↦ ?_⟩
    refine hgood hN ha x (fun hmem ↦ ?_) y fun k hk b hb ↦ hE k hk b hb
    obtain ⟨ξ, hξ, he⟩ := hC _ hmem
    have hex : ∃ p : OmegaOne × Branch, j p.1 p.2 = c ξ := ⟨(a, x), he.symm⟩
    have hg : g ξ = hex.choose.1 := dite_eq_left hex
    have h1 := (node_eq_iff.mp (hinj _ _ _ _ (hex.choose_spec.trans he))).1
    exact ((hg.trans h1) ▸ (le_max_right _ _).trans_lt (hδ ξ hξ)).not_ge ha

end TopologyByExample.SplittingCompacta
