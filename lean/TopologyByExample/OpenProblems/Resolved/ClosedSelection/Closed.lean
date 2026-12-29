/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ClosedSelection.Patch
public import TopologyByExample.OpenProblems.Resolved.ScheepersOmega.Equivalence
import TopologyByExample.OpenProblems.Resolved.ScheepersOmega.Basic
import TopologyByExample.Theorems.UniversalSpaces
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.SparseTwin042
import TopologyByExample.Theorems.TinyBundle006
import Mathlib.Topology.MetricSpace.Perfect

/-!
# Closed and open γ-arrays on a set of irrationals

Under CH construct a set on which sequences of closed γ-covers admit
a diagonal ω-cover. This is sufficient to obtain a diagonal accumulating
at zero in the pointwise function space. In contrast, the complements of
the closed sets specifying a mark in a given row form open γ-covers whose
every diagonal misses some two-point set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Cardinal Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.ClosedSelection

@[expose] public noncomputable section

open SelectionPrinciples ScheepersOmega

private abbrev Code := ℕ → ℕ → {C : Set Plane // IsClosed C}

private theorem size : #((ℕ → ℕ) × Code) ≤ 𝔠 := by
  let B := countableBasis Plane
  have : Countable B := (countable_countableBasis _).to_subtype
  let e (C : {C : Set Plane // IsClosed C}) : Set B := {V | V.val ⊆ C.valᶜ}
  have he : Function.Injective e := by
    intro C D h
    refine Subtype.ext (compl_injective ((isBasis_countableBasis _).eq_of_forall_subset_iff
      C.property.isOpen_compl D.property.isOpen_compl ?_))
    exact fun V hv ↦ Set.ext_iff.mp h ⟨V, hv⟩
  have hcard : #{C : Set Plane | IsClosed C} ≤ 𝔠 := by
    refine (mk_le_of_injective he).trans ?_
    rw [mk_set, ← two_power_aleph0]
    exact power_le_power_left two_ne_zero mk_le_aleph0
  have hcode : #Code ≤ 𝔠 := by
    simp only [Code, mk_arrow, lift_id, mk_nat]
    exact (power_le_power_right ((power_le_power_right hcard).trans_eq
      continuum_power_aleph0)).trans_eq continuum_power_aleph0
  simp only [mk_prod, mk_arrow, lift_id, mk_nat, aleph0_power_aleph0] at hcode ⊢
  exact (mul_le_mul_right hcode _).trans_eq continuum_mul_self

private def Request (z : (ℕ → ℕ) × Code) : Set (Stage Pass) :=
  {p | (∃ a ∈ p.pts, ∃ b ∈ p.pts, Carry z.1 a b) ∧
    ((∃ n, ∃ x ∈ p.pts, ¬∀ᶠ m in atTop, x ∈ (z.2 n m).val) ∨
    ∃ k : ℕ → ℕ, (fun n ↦ (z.2 n (k n)).val) ∈ p.diag)}

private theorem cofinal (z : (ℕ → ℕ) × Code) (p : Stage Pass) :
    ∃ q ∈ Request z, p ≤ q := by
  obtain ⟨r, hr, a, ha, b, hb, h⟩ := p.encode z.1
  suffices ∃ q ≥ r, (∃ n, ∃ x ∈ q.pts, ¬∀ᶠ m in atTop, x ∈ (z.2 n m).val) ∨
      ∃ k : ℕ → ℕ, (fun n ↦ (z.2 n (k n)).val) ∈ q.diag by
    obtain ⟨q, hq, h'⟩ := this
    exact ⟨q, ⟨⟨a, hq.1 ha, b, hq.1 hb, h⟩, h'⟩, hr.trans hq⟩
  let C (n m : ℕ) := (z.2 n m).val
  by_cases ht : ∀ n, ∀ x ∈ r.pts, ∀ᶠ m in atTop, x ∈ C n m
  · by_cases hs : ∀ n, Stable (C n)
    · obtain ⟨q, hq, hq'⟩ := r.choose C ht fun n ↦ (hs n).passes
      exact ⟨q, hq, .inr hq'⟩
    obtain ⟨n, hn⟩ := not_forall.mp hs
    obtain ⟨q, hq, hq'⟩ := r.reject _ (fun m ↦ (z.2 n m).property) hn
    exact ⟨q, hq, .inl ⟨n, hq'⟩⟩
  obtain ⟨n, hn⟩ := not_forall.mp ht
  obtain ⟨x, hx⟩ := not_forall.mp hn
  exact ⟨r, le_rfl, .inl ⟨n, x, (not_imp.mp hx).1, (not_imp.mp hx).2⟩⟩

/-- The selected terms contain each finite set at arbitrarily late indices. -/
def ClosedDiagonal (S : Set Plane) : Prop :=
  ∀ C : ℕ → ℕ → Set Plane, (∀ n m, IsClosed (C n m)) →
    (∀ n, ∀ x ∈ S, ∀ᶠ m in atTop, x ∈ C n m) →
    ∃ k : ℕ → ℕ, ∀ E : Set Plane, E.Finite → E ⊆ S → ∀ r : ℕ,
      ∃ n ≥ r, E ⊆ C n (k n)

/-- A set satisfying closed diagonal selection and containing a defeating
pair for each choice of one mark per row. -/
theorem exists_set (hCH : continuum.{0} = ℵ₁) :
    ∃ S : Set Plane, ClosedDiagonal S ∧ ∀ g : ℕ → ℕ, ∃ a ∈ S, ∃ b ∈ S, Carry g a b := by
  let C₀ : Code := fun _ _ ↦ ⟨∅, isClosed_empty⟩
  have : Nonempty Code := ⟨C₀⟩
  obtain ⟨f, hf, hall⟩ := chain hCH size Request cofinal
  refine ⟨⋃ i, (f i).pts, ?_, ?_⟩
  · intro C hc ht
    let z : (ℕ → ℕ) × Code := (fun _ ↦ 0, fun n m ↦ ⟨C n m, hc n m⟩)
    obtain ⟨i, -, hi⟩ := hall z
    rcases hi with ⟨n, x, hx, hn⟩ | ⟨k, hk⟩
    · exact (hn (ht n x (mem_iUnion.mpr ⟨i, hx⟩))).elim
    refine ⟨k, fun E he hs r ↦ ?_⟩
    obtain ⟨n, hn, hsub, -⟩ := viable_union f hf _ (mem_iUnion.mpr ⟨i, hk⟩) E he hs ∅ r
    exact ⟨n, hn, hsub⟩
  intro g
  obtain ⟨i, ⟨a, ha, b, hb, h⟩, -⟩ := hall (g, C₀)
  exact ⟨a, mem_iUnion.mpr ⟨i, ha⟩, b, mem_iUnion.mpr ⟨i, hb⟩, h⟩

private theorem cp {S : Set Plane} (h : ClosedDiagonal S) : Diagonal (origin S) := by
  intro f _ ht
  let r (n : ℕ) : ℝ := 1 / (n + 1 : ℝ)
  have hpos (n : ℕ) : 0 < r n := by unfold r; positivity
  have hs (n m) : IsClosed {x | dist ((f n m).val x) 0 ≤ r n} :=
    isClosed_le ((f n m).property.dist continuous_const) continuous_const
  choose C hc he using fun n m ↦ isClosed_induced_iff.mp (hs n m)
  have hev (n) (x : Plane) (hx : x ∈ S) : ∀ᶠ m in atTop, x ∈ C n m := by
    let y : S := ⟨x, hx⟩
    have ht' : Tendsto (fun m ↦ (f n m).val y) atTop (𝓝 0) :=
      tendsto_pi_nhds.mp (tendsto_subtype_rng.mp (ht n)) y
    filter_upwards [ht' (Metric.ball_mem_nhds _ (hpos n))] with m hm
    change y ∈ Subtype.val ⁻¹' C n m
    rw [he]
    exact (Metric.mem_ball.mp hm).le
  obtain ⟨k, hk⟩ := h C hc hev
  refine ⟨k, mem_closure_iff.mpr fun U hu hz ↦ ?_⟩
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hu
  obtain ⟨F, A, ha, hsub⟩ := isOpen_pi_iff.mp hv (fun _ ↦ 0) hz
  have hr : Tendsto r atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat
  have ha' (x : S) (hx : x ∈ F) : ∀ᶠ n in atTop, ∀ y : ℝ, dist y 0 ≤ r n → y ∈ A x := by
    obtain ⟨ε, hp, hε⟩ := Metric.mem_nhds_iff.mp ((ha x hx).1.mem_nhds (ha x hx).2)
    exact (hr.eventually (gt_mem_nhds hp)).mono fun _ hn y hy ↦ hε (hy.trans_lt hn)
  obtain ⟨N, hN⟩ := eventually_atTop.mp ((eventually_all_finite F.finite_toSet).mpr ha')
  obtain ⟨n, hn, hs'⟩ := hk _ (F.finite_toSet.image Subtype.val)
    (image_subset_iff.mpr fun x _ ↦ x.property) N
  refine ⟨_, hsub (a := (f n (k n)).val) fun x hx ↦ ?_, mem_range_self n⟩
  have hx' : x ∈ Subtype.val ⁻¹' C n (k n) := hs' (mem_image_of_mem _ hx)
  rw [he] at hx'
  exact hN n hn x hx _ hx'

private theorem no_open {S : Set Plane} (h : ∀ g : ℕ → ℕ, ∃ a ∈ S, ∃ b ∈ S, Carry g a b) :
    ¬ SelectionS1 (gammaCovers S) (omegaCovers S) := by
  classical
  let M (i m : ℕ) := {x : S | ∀ j ≥ m, x.val i j = m}
  let U (i m : ℕ) := (M i m)ᶜ
  have ha (i) : range (U i) ∈ gammaCovers S := by
    have hp (m) : U i m ≠ Set.univ := by
      obtain ⟨a, ha, b, hb, hc⟩ := h (fun _ ↦ m)
      intro he
      exact (hc i).elim (show (⟨a, ha⟩ : S) ∈ U i m from he.symm ▸ mem_univ _)
        (show (⟨b, hb⟩ : S) ∈ U i m from he.symm ▸ mem_univ _)
    have hg := isGammaCover_range_of_eventually (U i) hp fun x ↦ by
      by_cases hm : ∃ m, x ∈ M i m
      · obtain ⟨m, hm⟩ := hm
        exact (eventually_gt_atTop m).mono fun j hj h' ↦
          hj.ne ((hm j hj.le).symm.trans (h' j le_rfl))
      exact .of_forall fun j hj ↦ hm ⟨j, hj⟩
    refine ⟨⟨hg.toIsCover, ?_⟩, hg⟩
    rintro _ ⟨m, rfl⟩
    have he : M i m = ⋂ j ≥ m, {x : S | x.val i j = m} := by ext; simp [M]
    have hcl : IsClosed (M i m) := by
      rw [he]
      exact isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦
        isClosed_eq ((continuous_apply j).comp
          ((continuous_apply i).comp (continuous_subtypeVal (p := (· ∈ S))))) continuous_const
    exact hcl.isOpen_compl
  intro hs
  obtain ⟨V, hv, hc⟩ := hs (fun i ↦ range (U i)) ha
  choose g he using hv
  obtain ⟨a, ha', b, hb', hb⟩ := h g
  let x : S := ⟨a, ha'⟩
  let y : S := ⟨b, hb'⟩
  obtain ⟨_, ⟨i, rfl⟩, hi⟩ := hc.2.finite_subset {x, y}
  rw [← he i] at hi
  exact (hb i).elim (hi (show x ∈ ({x, y} : Finset S) by simp))
    (hi (show y ∈ ({x, y} : Finset S) by simp))

/-- Under CH, the local selection property of the pointwise function space does
not imply the open-cover selection property on the underlying set of reals. -/
theorem not_equiv_reals (hCH : continuum.{0} = ℵ₁) :
    ¬ SelectionAndReals.S1Gamma0Omega0CpEquivS1GammaOmega := by
  obtain ⟨S, hs, ht⟩ := exists_set hCH
  have : ZeroDimensionalSpace ℕ :=
    .of_isTopologicalBasis (fun _ h ↦ ⟨isClosed_discrete _, h⟩) isTopologicalBasis_opens
  have : ZeroDimensionalSpace (ℕ → ℕ) := Solutions.ClopenTranslationSwap.zeroDimensionalSpace_pi
  have : ZeroDimensionalSpace Plane := Solutions.ClopenTranslationSwap.zeroDimensionalSpace_pi
  have : ZeroDimensionalSpace S := zeroDimensionalSpace_of_isInducing IsInducing.subtypeVal
  obtain ⟨a, ha⟩ := UniversalSpaces.exists_isEmbedding_cantorSet (X := S)
  obtain ⟨b, -, hb, hi⟩ := isClosed_univ.exists_nat_bool_injection_of_not_countable
    (not_countable_univ (α := ℝ))
  let e := ((hb.isClosedEmbedding hi).isEmbedding.comp ha).toHomeomorph
  have : T1Space (CpSpace (range (b ∘ a))) := by
    change T1Space {g : range (b ∘ a) → ℝ // Continuous g}
    infer_instance
  intro h
  have h₀ : SelectFamilies (origin (range (b ∘ a))) :=
    (families_iff _).mpr (diagonal_map e (cp hs))
  exact no_open ht (selection_map e.symm ((h _).mp h₀))

/-- TBE-OP-1064 has a negative answer under CH. -/
theorem not_equiv (hCH : continuum.{0} = ℵ₁) :
    ¬ CpTheoryAndFunctionSpaces.CpSelectionS1GammaZeroOmegaZeroEquiv :=
  fun h ↦ not_equiv_reals hCH (reals_iff_irrationals.mpr h)

end

end TopologyByExample.OpenProblems.Resolved.ClosedSelection
