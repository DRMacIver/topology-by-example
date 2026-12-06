/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch29

/-!
# Halbeisen 29.S.banach_kuratowski: Theorem of Banach and Kuratowski

Under the Continuum Hypothesis, a BK-Matrix exists. The Lean statement uses the glossary predicate
`Halbeisen.IsBKMatrix` (29.D.bk_matrix), which carries the three clauses of the book's definition
(each set lies in the unit interval, the columns cover it, distinct columns are disjoint, and the
intersections over the rows are countable) together with the requirement that the matrix be indexed
by pairs of naturals. The hypothesis is `Halbeisen.CH` at universe `0`.

The proof indexes the reals and the Baire space by the ordinal `ω₁`, using CH for both cardinalities.
A transfinite recursion produces a sequence `F` of functions in `ω^ω` in which each new term
eventually dominates the earlier ones and escapes a prescribed function everywhere. Every function
is then bounded below in the sequence only by an initial segment, which is countable. Sending a real
`x` to `F (e x)`, for an injection `e` of the reals into `ω₁`, gives the matrix: the column of `x` in
row `i` is the value of `F (e x)` at `i`.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Eventual domination of natural-number sequences: `f` is pointwise at most `g` from some stage on. -/
private def Dom (f g : ℕ → ℕ) : Prop :=
  ∃ m : ℕ, ∀ n, m ≤ n → f n ≤ g n

private lemma dom_refl (f : ℕ → ℕ) : Dom f f :=
  ⟨0, fun _ _ => le_rfl⟩

private lemma dom_of_le {f g : ℕ → ℕ} (h : ∀ n, f n ≤ g n) : Dom f g :=
  ⟨0, fun n _ => h n⟩

private lemma dom_trans {f g h : ℕ → ℕ} (hfg : Dom f g) (hgh : Dom g h) : Dom f h := by
  obtain ⟨m, hm⟩ := hfg
  obtain ⟨m', hm'⟩ := hgh
  exact ⟨max m m', fun n hn => le_trans (hm n ((le_max_left m m').trans hn))
    (hm' n ((le_max_right m m').trans hn))⟩

private lemma not_dom_of_lt {f g : ℕ → ℕ} (h : ∀ n, g n < f n) : ¬ Dom f g := by
  rintro ⟨m, hm⟩
  exact absurd (hm m le_rfl) (not_le.2 (h m))

/-- A countable family of sequences has a common eventual upper bound. -/
private lemma exists_dom_bound {ι : Type} [Countable ι] (φ : ι → ℕ → ℕ) :
    ∃ h : ℕ → ℕ, ∀ i, Dom (φ i) h := by
  rcases isEmpty_or_nonempty ι with hι | hι
  · exact ⟨fun _ => 0, fun i => isEmptyElim i⟩
  · obtain ⟨s, hs⟩ := exists_surjective_nat ι
    refine ⟨fun n => (Finset.range (n + 1)).sup (fun m => φ (s m) n), fun i => ?_⟩
    obtain ⟨m, rfl⟩ := hs i
    refine ⟨m, fun n hn => ?_⟩
    exact Finset.le_sup (f := fun m' => φ (s m') n) (Finset.mem_range.2 (Nat.lt_succ_of_le hn))

/-- A well-ordered index type with countable proper initial segments carries a sequence `F` of
functions which is increasing for eventual domination, escapes each `g α` pointwise, and is bounded
below, on every set of the form `{α | F α dominated by f}`, by an initial segment. -/
private lemma exists_scale {W : Type} [LinearOrder W] [WellFoundedLT W]
    (hIio : ∀ β : W, (Iio β).Countable) (g : W → ℕ → ℕ) (hg : Function.Surjective g) :
    ∃ F : W → ℕ → ℕ, (∀ α n, g α n < F α n) ∧ (∀ β α, β ≤ α → Dom (F β) (F α)) ∧
      ∀ f : ℕ → ℕ, ∃ β₀ : W, ∀ α, Dom (F α) f → α < β₀ := by
  have hB : ∀ (α : W) (φ : Iio α → ℕ → ℕ), ∃ h : ℕ → ℕ, ∀ i, Dom (φ i) h := by
    intro α φ
    have : Countable (Iio α) := (hIio α).to_subtype
    exact exists_dom_bound φ
  choose B hB using hB
  let G : (α : W) → (∀ y, y < α → ℕ → ℕ) → ℕ → ℕ :=
    fun α IH n => B α (fun i => IH i.1 i.2) n + g α n + 1
  let F : W → ℕ → ℕ := WellFounded.fix (C := fun _ => ℕ → ℕ) wellFounded_lt G
  have hFe : ∀ α n, F α n = B α (fun i => F i.1) n + g α n + 1 :=
    fun α n => congrFun (WellFounded.fix_eq wellFounded_lt G α) n
  have hgt : ∀ α n, g α n < F α n := fun α n => by
    rw [hFe α n]; omega
  have hstep : ∀ i α : W, i < α → Dom (F i) (F α) := by
    intro i α hi
    refine dom_trans (hB α (fun j => F j.1) ⟨i, hi⟩) (dom_of_le fun n => ?_)
    rw [hFe α n]; omega
  have hdom : ∀ β α : W, β ≤ α → Dom (F β) (F α) := by
    intro β α hβα
    rcases hβα.lt_or_eq with h | rfl
    · exact hstep β α h
    · exact dom_refl _
  refine ⟨F, hgt, hdom, ?_⟩
  intro f
  obtain ⟨γ, rfl⟩ := hg f
  by_contra hcon
  push Not at hcon
  obtain ⟨α, hα, hγα⟩ := hcon γ
  exact not_dom_of_lt (hgt γ) (dom_trans (hdom γ α hγα) hα)

/-- Initial segments of the ordinal `ω₁`, viewed as a type, are countable. -/
private lemma countable_Iio_toType (β : (Ordinal.omega.{0} 1).ToType) :
    (Set.Iio β).Countable := by
  have hφinj : Function.Injective (fun x : (Ordinal.omega.{0} 1).ToType =>
      (Ordinal.ToType.mk.symm x).1) :=
    Subtype.val_injective.comp Ordinal.ToType.mk.symm.injective
  have hφlt : ∀ x y : (Ordinal.omega.{0} 1).ToType, x < y →
      (Ordinal.ToType.mk.symm x).1 < (Ordinal.ToType.mk.symm y).1 := fun x y hxy =>
    Subtype.coe_lt_coe.2 (Ordinal.ToType.mk.symm.strictMono hxy)
  have hcount : (Set.Iio (Ordinal.ToType.mk.symm β).1).Countable :=
    Cardinal.countable_Iio_of_lt_omega_one (Ordinal.ToType.mk.symm β).2
  exact (hcount.preimage hφinj).mono (fun x hx => hφlt x β hx)

/-- Halbeisen 29.S.banach_kuratowski. If the Continuum Hypothesis holds, then there is a BK-Matrix. -/
theorem exists_isBKMatrix_of_ch (hCH : CH) : ∃ A : ℕ → ℕ → Set ℝ, IsBKMatrix A := by
  have hCH' : Cardinal.aleph.{0} 1 = Cardinal.continuum.{0} := hCH
  have hW : Cardinal.mk (Ordinal.ToType (Ordinal.omega.{0} 1)) = Cardinal.aleph.{0} 1 := by
    rw [Cardinal.mk_toType, Ordinal.card_omega]
  have hR : Cardinal.mk ℝ = Cardinal.mk (Ordinal.ToType (Ordinal.omega.{0} 1)) := by
    rw [Cardinal.mk_real, hW]; exact hCH'.symm
  have hN : Cardinal.mk (ℕ → ℕ) = Cardinal.mk (Ordinal.ToType (Ordinal.omega.{0} 1)) := by
    rw [← Cardinal.power_def, Cardinal.mk_nat, Cardinal.aleph0_power_aleph0, hW]; exact hCH'.symm
  obtain ⟨e⟩ := Cardinal.eq.1 hR
  obtain ⟨σ⟩ := Cardinal.eq.1 hN
  obtain ⟨F, hgt, hdom, hbound⟩ :=
    exists_scale countable_Iio_toType σ.symm σ.symm.surjective
  refine ⟨fun i k => Icc (0 : ℝ) 1 ∩ {x | F (e x) i = k}, ?_⟩
  unfold IsBKMatrix
  refine ⟨fun i k => inter_subset_left, fun i => ?_, fun i k k' hkk' => ?_, fun f => ?_⟩
  · ext x
    simp only [mem_iUnion, mem_inter_iff, mem_ofPred_eq]
    constructor
    · rintro ⟨k, hk, -⟩
      exact hk
    · intro hx
      exact ⟨F (e x) i, hx, rfl⟩
  · rw [Set.disjoint_left]
    rintro x ⟨-, hx⟩ ⟨-, hx'⟩
    have h1 : F (e x) i = k := hx
    have h2 : F (e x) i = k' := hx'
    exact hkk' (h1.symm.trans h2)
  · obtain ⟨β₀, hβ₀⟩ := hbound f
    refine ((countable_Iio_toType β₀).preimage e.injective).mono ?_
    intro x hx
    have hle : ∀ i, F (e x) i ≤ f i := by
      intro i
      have hi := mem_iInter.1 hx i
      simp only [mem_iUnion, mem_Iic, exists_prop] at hi
      obtain ⟨j, hj, hxj⟩ := hi
      have h1 : F (e x) i = j := hxj.2
      omega
    show e x < β₀
    exact hβ₀ (e x) (dom_of_le hle)

end Halbeisen
