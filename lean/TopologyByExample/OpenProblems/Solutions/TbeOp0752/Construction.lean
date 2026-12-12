/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0752.Control

/-!
# Almost disjoint families chosen by matrix tests

At a stage where no countable set of vertices covers the bad pairs, we add a subset of a
bad pair of branches that the matrix does not accept. Repetitions ensure uncountably many
failures for this matrix. At other stages any fresh branch works. The construction follows
the argument of Koszmider and Laustsen for a space with few operators.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0752

open Set Function Cardinal CardinalCharacteristics
open scoped Cardinal

private abbrev V := ℕ → ℕ
private abbrev Mat := ℕ → ℕ → ℝ

private def Ordinary (B : V → Set ℕ) (M : Mat) : Prop :=
  ∃ s : Set V, s.Countable ∧ ∀ u ∉ s, ∀ v ∉ s, Good M (B u ∪ B v)

private theorem pair_matching (B : V → Set ℕ) (M : Mat)
    (hm : MeasurableSet {p : V × V | ¬ Good M (B p.1 ∪ B p.2)}) :
    ∃ g : (ℕ → Bool) → V × V,
      (∀ b, BoundedRows M → ¬ Ordinary B M → ¬ Good M (B (g b).1 ∪ B (g b).2)) ∧
      Pairwise fun b c ↦ Disjoint (vertices (g b)) (vertices (g c)) := by
  by_cases h : Ordinary B M
  · obtain ⟨e⟩ : Nonempty ((ℕ → Bool) ↪ V) := by
      rw [← Cardinal.le_def]
      simp only [V, mk_arrow, mk_nat, mk_bool, lift_id, aleph0_power_aleph0, two_power_aleph0,
        le_refl]
    refine ⟨fun i ↦ (e i, e i), fun _ _ hn ↦ (hn h).elim, fun i j hij ↦ ?_⟩
    simpa [vertices] using e.injective.ne hij
  rcases borel_matching _ hm with ⟨s, hs, hc⟩ | ⟨g, hg, hd⟩
  · apply False.elim
    apply h
    refine ⟨s, hs, fun u hu v hv ↦ ?_⟩
    exact Classical.byContradiction fun hn ↦ (hc (u, v) hn).elim hu hv
  · exact ⟨g, fun i _ _ ↦ hg i, hd⟩

private theorem selected_ad {B : V → Set ℕ}
    (hB : ∀ {x y}, x ≠ y → (B x ∩ B y).Finite)
    (p : Stage → V × V) (hd : Pairwise fun i j ↦ Disjoint (vertices (p i)) (vertices (p j)))
    (b : Stage → Set ℕ) (hb : ∀ i, b i ⊆ B (p i).1 ∪ B (p i).2) :
    Pairwise fun i j ↦ (b i ∩ b j).Finite := by
  intro i j hij
  have hn := disjoint_iff_forall_ne.mp (hd hij)
  refine Set.Finite.subset ?_ (inter_subset_inter (hb i) (hb j))
  rw [union_inter_distrib_right, inter_union_distrib_left, inter_union_distrib_left]
  refine ((hB ?_).union (hB ?_)).union ((hB ?_).union (hB ?_)) <;>
    exact hn (by simp [vertices]) (by simp [vertices])

private theorem exception_free {s : Set V} (hs : s.Countable) : ∃ x, x ∉ s := by
  apply (ne_univ_iff_exists_notMem _).mp
  rintro rfl
  have h := mk_le_aleph0_iff.mpr (countable_univ_iff.mp hs)
  rw [mk_arrow, mk_nat, lift_id, aleph0_power_aleph0] at h
  exact aleph0_lt_continuum.not_ge h

/-- The matrix test and measurability of bad pairs suffice for the construction. -/
theorem construct (B : (ℕ → ℕ) → Set ℕ) (hi : ∀ x, (B x).Infinite)
    (ha : ∀ {x y}, x ≠ y → (B x ∩ B y).Finite)
    (hm : ∀ M, MeasurableSet {p : (ℕ → ℕ) × (ℕ → ℕ) | ¬ Good M (B p.1 ∪ B p.2)})
    (ht : ∀ {M}, BoundedRows M → ∀ {D : Set ℕ}, D.Infinite →
      (∀ b ⊆ D, b.Infinite → Accepts M b) → Good M D) :
    ∃ A : Set (Set ℕ), IsAlmostDisjointFamily A ∧ ¬ A.Countable ∧ Few A := by
  let R (i : Stage) : Set (V × V) := {p | BoundedRows (tests i).1 →
    ¬ Ordinary B (tests i).1 → ¬ Good (tests i).1 (B p.1 ∪ B p.2)}
  obtain ⟨p, hp, hd⟩ := choose_pairs R (fun i ↦ pair_matching B _ (hm _))
  have select (i : Stage) : ∃ b : Set ℕ, b ⊆ B (p i).1 ∪ B (p i).2 ∧ b.Infinite ∧
      (BoundedRows (tests i).1 → ¬ Ordinary B (tests i).1 → ¬ Accepts (tests i).1 b) := by
    by_cases h : BoundedRows (tests i).1 ∧ ¬ Ordinary B (tests i).1
    · by_contra! hn
      apply hp i h.1 h.2
      refine ht h.1 ((hi _).mono subset_union_left) fun b hb hbi ↦ ?_
      exact (hn b hb hbi).2.2
    · exact ⟨_, subset_union_left, hi _, fun hb hn ↦ (h ⟨hb, hn⟩).elim⟩
  choose b hb hbi hba using select
  have hdis := selected_ad ha p hd b hb
  have hinj : Injective b := by
    intro i j he
    by_contra hn
    have hfin := hdis hn
    exact hbi j (by simpa [he] using hfin)
  refine ⟨range b, ⟨?_, ?_⟩, ?_, ?_⟩
  · rintro _ ⟨i, rfl⟩
    exact hbi i
  · rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ h
    exact hdis (fun e ↦ h (congrArg b e))
  · intro hc
    have h := mk_le_aleph0_iff.mpr hc.to_subtype
    rw [mk_range_eq _ hinj, mk_ord_toType] at h
    exact aleph0_lt_continuum.not_ge h
  intro M hM he
  let e := Equiv.ofInjective b hinj
  have ho : Ordinary B M := by
    by_contra hn
    apply uncountable_tests M
    refine (he.preimage e.injective).mono ?_
    intro i hi
    change ¬ Accepts M (b i)
    change (tests i).1 = M at hi
    subst M
    exact hba i hM hn
  obtain ⟨s, hs, hg⟩ := ho
  obtain ⟨x, hx⟩ := exception_free hs
  refine control_of_pairs B hi (fun a ↦ p (e.symm a)) (fun i j hij ↦ hd (e.symm.injective.ne hij))
    (fun a ↦ ?_) s hs x hx hg
  have he : b (e.symm a) = a.val := congrArg Subtype.val (e.apply_symm_apply a)
  exact he ▸ hb (e.symm a)

end TopologyByExample.OpenProblems.Solutions.TbeOp0752
