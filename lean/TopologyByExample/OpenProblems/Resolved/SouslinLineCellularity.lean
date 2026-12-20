/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.Axioms.SetTheoryFoundation
import TopologyByExample.Theorems.CompactHausdorffBatch11LocallyCompactParacompact
import Mathlib.Topology.Order.Separable

/-!
# Ordered spaces of countable cellularity under MA(ℵ₁)

If a linearly ordered space is nonseparable, recursively choose an open convex
set avoiding all earlier cuts. Inside it choose two nonempty open sets separated
by a cut, allowing weak inequalities to accommodate isolated points and jumps.
This gives uncountably many disjoint open rectangles. Under MA(ℵ₁), countable
cellularity gives an uncountable linked subfamily of the first coordinates,
leaving the corresponding second coordinates pairwise disjoint.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.SouslinLineCellularity

open Opit2Ch01To17

section

variable {X : Type} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]

private structure Box (X : Type) [TopologicalSpace X] [LinearOrder X] where
  t : X
  U : Set X
  V : Set X
  uOpen : IsOpen U
  vOpen : IsOpen V
  left : U.Nonempty
  right : V.Nonempty
  lo : ∀ x ∈ U, x ≤ t
  hi : ∀ x ∈ V, t ≤ x

private theorem step (hn : ¬ SeparableSpace X) (D : Set X) (hd : D.Countable) :
    ∃ b : Box X, ∀ x ∈ b.U, ∀ y ∈ b.V, ∀ t ∈ D, ¬ (x ≤ t ∧ t ≤ y) := by
  have hnd : ¬ Dense D := fun h => hn ⟨D, hd, h⟩
  obtain ⟨z, hz⟩ := not_forall.mp hnd
  obtain ⟨W, ho, hc, hw, hs⟩ := exists_isOpen_ordConnected_mem_subset
    isClosed_closure.isOpen_compl (show z ∈ (closure D)ᶜ from hz)
  have bad (x : X) (hx : x ∈ W) (y : X) (hy : y ∈ W) (t : X) (ht : t ∈ D)
      (h : x ≤ t ∧ t ≤ y) : False := hs (hc.out hx hy h) (subset_closure ht)
  by_cases he : ∃ a ∈ W, ∃ b ∈ W, a < b
  · obtain ⟨a, ha, b, hb, hab⟩ := he
    have mid : ∃ t, a ∈ interior (Iic t) ∧ b ∈ interior (Ici t) := by
      by_cases he' : ∃ t, a < t ∧ t < b
      · obtain ⟨t, h₁, h₂⟩ := he'
        exact ⟨t, interior_maximal Iio_subset_Iic_self isOpen_Iio h₁,
          interior_maximal Ioi_subset_Ici_self isOpen_Ioi h₂⟩
      have hsub : Iio b ⊆ Iic a := fun x hx => le_of_not_gt fun h => he' ⟨x, h, hx⟩
      exact ⟨a, interior_maximal hsub isOpen_Iio hab,
        interior_maximal Ioi_subset_Ici_self isOpen_Ioi hab⟩
    obtain ⟨t, h₁, h₂⟩ := mid
    exact ⟨⟨t, W ∩ interior (Iic t), W ∩ interior (Ici t), ho.inter isOpen_interior,
      ho.inter isOpen_interior, ⟨a, ha, h₁⟩, ⟨b, hb, h₂⟩,
      fun _ h => interior_subset h.2, fun _ h => interior_subset h.2⟩,
      fun x hx y hy => bad x hx.1 y hy.1⟩
  exact ⟨⟨z, W, W, ho, ho, ⟨z, hw⟩, ⟨z, hw⟩,
    fun x hx => le_of_not_gt fun h => he ⟨z, hw, x, hx, h⟩,
    fun x hx => le_of_not_gt fun h => he ⟨x, hx, z, hw, h⟩⟩, bad⟩

private theorem separable (hma : SetTheory.MartinsAxiomKappa ℵ₁)
    (hc : topCellularity X ≤ ℵ₀) : SeparableSpace X := by
  classical
  have ccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
    intro S hS hd
    have hb : BddAbove {κ : Cardinal | ∃ R : Set (Set X),
        (∀ W ∈ R, IsOpen W ∧ W.Nonempty) ∧ R.PairwiseDisjoint id ∧ #R = κ} :=
      ⟨#(Set X), by rintro _ ⟨R, _, _, rfl⟩; exact mk_set_le R⟩
    exact le_aleph0_iff_set_countable.mp ((le_csSup hb ⟨S, hS, hd, rfl⟩).trans hc)
  by_contra hn
  let prev (a : OmegaOne) (f : ∀ i, i < a → Box X) :=
    range fun i : Iio a => (f i.val i.property).t
  have hprev (a : OmegaOne) (f : ∀ i, i < a → Box X) : (prev a f).Countable := by
    have := (OmegaOne.countable_Iio a).to_subtype
    exact countable_range _
  let F (a : OmegaOne) (f : ∀ i, i < a → Box X) :=
    (step hn (prev a f) (hprev a f)).choose
  let B : OmegaOne → Box X := wellFounded_lt.fix F
  have avoid (a b : OmegaOne) (hab : a < b) (x : X) (hx : x ∈ (B b).U)
      (y : X) (hy : y ∈ (B b).V) : ¬ (x ≤ (B a).t ∧ (B a).t ≤ y) := by
    have he : B b = F b (fun i _ => B i) := WellFounded.fix_eq _ _ _
    rw [he] at hx hy
    exact (step hn _ (hprev b (fun i _ => B i))).choose_spec x hx y hy _
      ⟨⟨a, hab⟩, rfl⟩
  obtain ⟨I, hi, hI⟩ := CompactHausdorff.maAlephOne_ccc_caliber_omegaOne_univ hma ccc
    (W := fun a => (B a).U) (fun a => (B a).uOpen) (fun a => (B a).left)
  have disj (a b : OmegaOne) (ha : a ∈ I) (hb : b ∈ I) (hab : a < b) :
      Disjoint (B a).V (B b).V := by
    obtain ⟨x, hx⟩ := hI {a, b} (by simpa using insert_subset ha (singleton_subset_iff.mpr hb))
    have hm := mem_iInter₂.mp hx
    exact disjoint_left.mpr fun y hy hy' => avoid a b hab x (hm b (by simp)) y hy'
      ⟨(B a).lo x (hm a (by simp)), (B a).hi y hy⟩
  let V (a : OmegaOne) := (B a).V
  have hd : I.PairwiseDisjoint V := by
    intro a ha b hb hne
    exact (lt_or_gt_of_ne hne).elim (disj a b ha hb) fun h => (disj b a hb ha h).symm
  apply hi
  refine countable_of_injective_of_countable_image (f := V) ?_ (ccc (V '' I) ?_ ?_)
  · intro a ha b hb he
    by_contra hn'
    obtain ⟨x, hx⟩ := (B a).right
    exact disjoint_left.mp (hd ha hb hn') hx (he ▸ hx)
  · rintro _ ⟨a, _, rfl⟩
    exact ⟨(B a).vOpen, (B a).right⟩
  · rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩ hne
    exact hd ha hb fun h => hne (congrArg V h)

end

private theorem impossible (hma : SetTheory.MartinsAxiomKappa ℵ₁)
    {X : Type} [TopologicalSpace X] : ¬ IsSouslinLine X := by
  rintro ⟨⟨o, ho⟩, hc, hn⟩
  exact hn (separable hma hc)

/-- TBE-OP-3821 holds because the antecedent fails under MA(ℵ₁). -/
theorem compactLine (hma : SetTheory.MartinsAxiomKappa ℵ₁) :
    BennettLutzerSouslinLineImpliesCompactHMLSouslinLine := by
  rintro ⟨X, _, h⟩
  exact (impossible hma h).elim

/-- TBE-OP-4107 holds because the antecedent fails under MA(ℵ₁). -/
theorem nonMonotone (hma : SetTheory.MartinsAxiomKappa ℵ₁) :
    BennettLutzerSouslinLineImpliesNonMLSouslinLine := by
  rintro ⟨X, _, h⟩
  exact (impossible hma h).elim

/-- TBE-OP-4316 fails since there is no Souslin line under MA(ℵ₁). -/
theorem diagonal (hma : SetTheory.MartinsAxiomKappa ℵ₁) :
    ¬ BennettLutzerSouslinLineHparOffDiagonal := by
  rintro ⟨X, _, h, _⟩
  exact impossible hma h

/-- TBE-OP-3020 fails since its first conjunct asserts existence of a Souslin line. -/
theorem selection (hma : SetTheory.MartinsAxiomKappa ℵ₁) :
    ¬ ScheepersSouslinLinesWithoutOmegaOpenDenseSelection := by
  rintro ⟨⟨X, _, h⟩, _⟩
  exact impossible hma h

private theorem noAronszajn {X : Type} [LinearOrder X] [TopologicalSpace X]
    [OrderTopology X] [SeparableSpace X] : ¬ IsAronszajnOrder X ‹LinearOrder X› := by
  classical
  rintro ⟨hx, _, _, hn⟩
  have : Uncountable X := aleph0_lt_mk_iff.mp (hx.symm ▸ aleph0_lt_aleph_one)
  obtain ⟨p, hp⟩ := exists_dense_seq X
  let a (x : X) (n : ℕ) : ℝ := if p n < x then (1 / 2) ^ n else 0
  have h0 (x n) : 0 ≤ a x n := by unfold a; split <;> positivity
  have hs (x) : Summable (a x) := by
    refine Summable.of_nonneg_of_le (h0 x) (f := fun n => (1 / 2 : ℝ) ^ n) ?_
      (summable_geometric_of_lt_one (by norm_num) (by norm_num))
    intro n
    unfold a
    split <;> first | exact le_rfl | positivity
  have hm (x y : X) (h : x ≤ y) (n : ℕ) : a x n ≤ a y n := by
    by_cases h' : p n < x
    · simp [a, h', h'.trans_le h]
    · simpa only [show a x n = 0 from ite_eq_right h'] using h0 y n
  let f (x : X) := ∑' n, a x n
  have hf : Monotone f := fun x y h => (hs x).tsum_le_tsum (hm x y h) (hs y)
  have strict {x y z : X} (h : x < y) (k : y < z) : f x < f z := by
    obtain ⟨n, hn⟩ := hp.exists_mem_open isOpen_Ioo (show (Ioo x z).Nonempty from ⟨y, h, k⟩)
    refine Summable.tsum_lt_tsum_of_nonneg (i := n) (h0 x) (hm x z (h.trans k).le) ?_ (hs z)
    simp only [a, ite_eq_right hn.1.not_gt, ite_eq_left hn.2]
    positivity
  have fibers (r : ℝ) : {x | f x = r}.Countable := by
    let C := {x | f x = r}
    by_cases h : ∃ x ∈ C, ∃ z ∈ C, x < z
    · obtain ⟨x, hx, z, hz, h⟩ := h
      change f x = r at hx
      change f z = r at hz
      apply (countable_singleton z).insert x |>.mono
      intro y hy
      change f y = r at hy
      rcases lt_trichotomy y x with h' | h' | h'
      · exact ((strict h' h).ne (hy.trans hz.symm)).elim
      · exact Or.inl h'
      rcases lt_trichotomy y z with h'' | h'' | h''
      · exact ((strict h' h'').ne (hx.trans hz.symm)).elim
      · exact Or.inr h''
      · exact ((strict h h'').ne (hx.trans hy.symm)).elim
    have hc : C.Subsingleton := fun x hx y hy => le_antisymm
      (le_of_not_gt fun h' => h ⟨y, hy, x, hx, h'⟩)
      (le_of_not_gt fun h' => h ⟨x, hx, y, hy, h'⟩)
    exact hc.countable
  choose g hg using fun r : range f => r.property
  apply hn
  refine ⟨range f, g, ?_, ?_⟩
  · intro h
    exact not_countable (countable_univ_iff.mp
      ((h.biUnion (fun r _ => fibers r)).mono fun x _ =>
        mem_iUnion₂.mpr ⟨f x, mem_range_self _, rfl⟩))
  · intro x y h
    exact lt_of_not_ge fun k => h.not_ge (by simpa only [hg] using hf k)

/-- TBE-OP-1817 holds under MA(ℵ₁) since an Aronszajn order cannot be ccc. -/
theorem aronszajn (hma : SetTheory.MartinsAxiomKappa ℵ₁) :
    BennettLutzerCccAronszajnTreeContainsSouslinTree := by
  intro X po o ha h₁ h₂ h₃ h₄ h₅ h₆ h₇ hc
  exfalso
  clear h₁ h₂ h₃ h₄ h₅ h₆ h₇ po
  let : TopologicalSpace X := Preorder.topology X
  have : OrderTopology X := ⟨rfl⟩
  have : SeparableSpace X := separable hma hc
  exact noAronszajn ha

end TopologyByExample.OpenProblems.Resolved.SouslinLineCellularity
