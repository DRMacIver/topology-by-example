/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import Mathlib.Order.OrderIsoNat

/-!
# Expansions of finite sets and the `κ`-Fréchet–Urysohn property of function spaces

If every sequence of pairwise disjoint finite subsets of `X` has an infinite subsequence whose
members have pairwise disjoint clopen neighbourhoods, then `C_p(X)` is `κ`-Fréchet–Urysohn. This is
one direction of a theorem of M. Sakai (*Two properties of `C_p(X)` weaker than the Fréchet Urysohn
property*, Topology Appl. 153 (2006)), with clopen neighbourhoods for simplicity.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.Expansions

variable {X : Type} [TopologicalSpace X]

/-- Every sequence of pairwise disjoint finite sets has an infinite subsequence with pairwise
disjoint clopen neighbourhoods. -/
@[expose] public def HasExpansions (X : Type) [TopologicalSpace X] : Prop :=
  ∀ S : ℕ → Set X, (∀ n, (S n).Finite) → (∀ m n, m ≠ n → Disjoint (S m) (S n)) →
    ∃ (A : Set ℕ) (W : ℕ → Set X), A.Infinite ∧ (∀ n, IsClopen (W n)) ∧
      (∀ n ∈ A, S n ⊆ W n) ∧ ∀ m ∈ A, ∀ n ∈ A, m ≠ n → Disjoint (W m) (W n)

/-- One step in the choice of functions close to a given one on larger and larger finite sets. -/
private theorem step {U : Set (CpSpace X)} (hU : IsOpen U) {f : CpSpace X} (hf : f ∈ closure U)
    (n : ℕ) (F : Set X) (hF : F.Finite) : ∃ (g : CpSpace X) (F' : Set X), F'.Finite ∧ F ⊆ F' ∧
      (∀ x ∈ F, |g.val x - f.val x| < 1 / ((n : ℝ) + 1)) ∧
      ∀ h : CpSpace X, (∀ x ∈ F', h.val x = g.val x) → h ∈ U := by
  have hev (x : X) : Continuous fun h : CpSpace X ↦ h.val x :=
    (continuous_apply x).comp continuous_subtypeVal
  have hO : IsOpen (⋂ x ∈ F, {g : CpSpace X | |g.val x - f.val x| < 1 / ((n : ℝ) + 1)}) :=
    hF.isOpen_biInter fun x _ ↦ isOpen_lt ((hev x).sub continuous_const).abs continuous_const
  obtain ⟨g, hg, hgU⟩ := mem_closure_iff.mp hf _ hO (mem_iInter₂.mpr fun x _ ↦ by
    change |f.val x - f.val x| < _
    rw [sub_self, abs_zero]
    positivity)
  obtain ⟨V, hV, hVU⟩ := isOpen_induced_iff.mp hU
  have hVU (h : CpSpace X) : h.val ∈ V ↔ h ∈ U := Set.ext_iff.mp hVU h
  obtain ⟨I, u, hu, hs⟩ := isOpen_pi_iff.mp hV _ ((hVU g).mpr hgU)
  refine ⟨g, F ∪ I, hF.union I.finite_toSet, subset_union_left, fun x hx ↦ mem_iInter₂.mp hg x hx,
    fun h hh ↦ (hVU h).mp (hs fun x hx ↦ ?_)⟩
  rw [hh x (Or.inr hx)]
  exact (hu x hx).2

/-- The expansion property implies that the function space is `κ`-Fréchet–Urysohn. -/
public theorem isKappaFrechetUrysohn (hX : HasExpansions X) :
    QagtPartQ3.IsKappaFrechetUrysohn (CpSpace X) := by
  classical
  intro U f hU hf
  have : Nonempty (CpSpace X) := ⟨f⟩
  choose! g F' hfin hsub hclose hin using step hU hf
  let F : ℕ → Set X := fun n ↦ Nat.rec ∅ (fun n F ↦ F' n F) n
  have hF (n : ℕ) : (F n).Finite := by
    induction n with
    | zero => exact finite_empty
    | succ n ih => exact hfin n _ ih
  have hmono : Monotone F := monotone_nat_of_le_succ fun n ↦ hsub n _ (hF n)
  obtain ⟨A, W, hA, hW, hSW, hd⟩ := hX (fun n ↦ F (n + 1) \ F n)
    (fun n ↦ (hF (n + 1)).subset sdiff_subset) (by
      intro m n hmn
      wlog h : m < n generalizing m n
      · exact (this n m hmn.symm (hmn.lt_or_gt.resolve_left h)).symm
      exact disjoint_left.mpr fun x hx hx' ↦ hx'.2 (hmono h hx.1))
  let c : ℕ → ℝ → ℝ := fun n t ↦ max (-(1 / ((n : ℝ) + 1))) (min (1 / ((n : ℝ) + 1)) t)
  have hc (n : ℕ) (t : ℝ) : |c n t| ≤ 1 / ((n : ℝ) + 1) := by
    have h0 : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
    exact abs_le.mpr ⟨le_max_left _ _, max_le (by linarith) (min_le_left _ _)⟩
  have hc' (n : ℕ) {t : ℝ} (h : |t| < 1 / ((n : ℝ) + 1)) : c n t = t := by
    obtain ⟨h1, h2⟩ := abs_lt.mp h
    simp only [c]
    rw [min_eq_right h2.le, max_eq_right h1.le]
  let k : ℕ → CpSpace X := fun n ↦ g n (F n)
  let p : ℕ → CpSpace X := fun n ↦ ⟨fun x ↦ f.val x +
    ((W n).indicator (fun x ↦ (k n).val x - f.val x) x +
      (W n)ᶜ.indicator (fun x ↦ c n ((k n).val x - f.val x)) x), by
    refine f.property.add (((hW n).continuous_indicator ?_).add
      ((hW n).compl.continuous_indicator ?_))
    · exact (k n).property.sub f.property
    · exact continuous_const.max (continuous_const.min ((k n).property.sub f.property))⟩
  have hp1 (n : ℕ) (x : X) (h : x ∈ W n) : (p n).val x = (k n).val x := by
    simp [p, h]
  have hp2 (n : ℕ) (x : X) (h : x ∉ W n) :
      (p n).val x = f.val x + c n ((k n).val x - f.val x) := by
    simp [p, h]
  have hpU (n : ℕ) (hn : n ∈ A) : p n ∈ U := by
    refine hin n _ (hF n) _ fun x hx ↦ ?_
    by_cases hxW : x ∈ W n
    · exact hp1 n x hxW
    · have hxF : x ∈ F n := by
        by_contra hxF
        exact hxW (hSW n hn ⟨hx, hxF⟩)
      rw [hp2 n x hxW, hc' n (hclose n _ (hF n) x hxF)]
      exact add_sub_cancel _ _
  have : Infinite A := hA.to_subtype
  let σ := Nat.orderEmbeddingOfSet A
  have hσ (j : ℕ) : σ j ∈ A := by
    rw [← Nat.orderEmbeddingOfSet_range A]
    exact mem_range_self j
  refine ⟨fun j ↦ p (σ j), fun j ↦ hpU _ (hσ j),
    tendsto_subtype_rng.mpr (tendsto_pi_nhds.mpr fun x ↦ ?_)⟩
  have hfew : {j | x ∈ W (σ j)}.Finite := by
    refine Set.Subsingleton.finite fun i hi j hj ↦ ?_
    by_contra hij
    exact disjoint_left.mp (hd _ (hσ i) _ (hσ j) (σ.injective.ne hij)) hi hj
  have hev : ∀ᶠ j in atTop, x ∉ W (σ j) := by
    rw [← Nat.cofinite_eq_atTop]
    exact hfew.compl_mem_cofinite
  rw [tendsto_iff_norm_sub_tendsto_zero]
  have h0 : Tendsto (fun j ↦ 1 / ((σ j : ℝ) + 1)) atTop (𝓝 0) :=
    tendsto_one_div_add_atTop_nhds_zero_nat.comp σ.strictMono.tendsto_atTop
  refine squeeze_zero' (Eventually.of_forall fun j ↦ norm_nonneg _) (hev.mono fun j hj ↦ ?_) h0
  rw [hp2 _ x hj, add_sub_cancel_left]
  exact hc _ _

end TopologyByExample.OpenProblems.Resolved.Expansions
