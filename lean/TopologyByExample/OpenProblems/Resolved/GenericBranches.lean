/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.ContinuousMap.StoneWeierstrass
public import Mathlib.Topology.Baire.Lemmas
import Mathlib.Algebra.MvPolynomial.Cardinal
import Mathlib.Topology.Algebra.MvPolynomial
import Mathlib.Topology.Baire.LocallyCompactRegular

/-!
# Generic branches and polynomial approximation

Two tools for compact spaces of continuous functions.

* `exists_generic`: suppose that each state carries a nonempty open set, that at each step a state
  has successors with smaller open sets, and that these can be found inside each nonempty open
  subset of the open set of the state. Then there is a dense `Gδ`-set, each point of which lies in
  the open sets of all states of an infinite run. This is the translation of a strategy in the
  Banach–Mazur game into a dense `Gδ`-set.
* `exists_polynomial`: let `L` be a compact set of continuous functions in the topology of
  pointwise convergence and let `y` be in the closure of the points `a 0, a 1, …`. By the theorem of
  Stone and Weierstrass the values `g y`, `g ∈ L`, are uniformly approximated by a rational
  polynomial in the values `g (a i)`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.GenericBranches

section Generic

variable {X : Type*} [TopologicalSpace X] {S : Type*} (O : S → Set X) (T : ℕ → S → S → Prop)

/-- A maximal family of successors with disjoint open sets. -/
private theorem exists_maximal (P : S → Prop) (V : Set X)
    (h : ∀ W ⊆ V, IsOpen W → W.Nonempty → ∃ s, P s ∧ O s ⊆ W ∧ (O s).Nonempty) :
    ∃ A : Set S, (∀ s ∈ A, P s) ∧ A.PairwiseDisjoint O ∧
      ∀ W ⊆ V, IsOpen W → W.Nonempty → ∃ s ∈ A, (O s ∩ W).Nonempty := by
  obtain ⟨A, hA⟩ := zorn_subset {A : Set S | (∀ s ∈ A, P s) ∧ A.PairwiseDisjoint O} (by
    intro c hc hchain
    refine ⟨⋃₀ c, ⟨?_, ?_⟩, fun s ↦ subset_sUnion_of_mem⟩
    · rintro s ⟨A, hA, hs⟩
      exact (hc hA).1 s hs
    · exact (pairwiseDisjoint_sUnion hchain.directedOn).2 fun A hA ↦ (hc hA).2)
  refine ⟨A, hA.prop.1, hA.prop.2, fun W hWV hW hne ↦ ?_⟩
  by_contra! hcon
  obtain ⟨s, hs, hsW, x, hx⟩ := h W hWV hW hne
  have h1 : insert s A ∈ {A : Set S | (∀ s ∈ A, P s) ∧ A.PairwiseDisjoint O} := by
    refine ⟨?_, hA.prop.2.insert fun t ht _ ↦ ?_⟩
    · rintro t (rfl | ht)
      exacts [hs, hA.prop.1 t ht]
    · rw [disjoint_left]
      intro y hy hy'
      exact (hcon t ht).le ⟨hy', hsW hy⟩
  have h2 : s ∈ A := hA.le_of_ge h1 (subset_insert s A) (mem_insert s A)
  exact (hcon s h2).le ⟨hx, hsW hx⟩

/-- There is a dense `Gδ`-set of points which lie on infinite runs. -/
theorem exists_generic [BaireSpace X] (hO : ∀ s, IsOpen (O s)) (s₀ : S) (hs₀ : O s₀ = univ)
    (hT : ∀ n s, ∀ W ⊆ O s, IsOpen W → W.Nonempty → ∃ t, T n s t ∧ O t ⊆ W ∧ (O t).Nonempty)
    (hTO : ∀ n s t, T n s t → O t ⊆ O s) :
    ∃ D : Set X, Dense D ∧ IsGδ D ∧ ∀ x ∈ D, ∃ s : ℕ → S,
      ∀ n, x ∈ O (s n) ∧ T n (s n) (s (n + 1)) := by
  classical
  choose A hA hAd hAm using fun n s ↦ exists_maximal O (T n s) (O s) (hT n s)
  let 𝒮 (n : ℕ) : Set S := Nat.rec {s₀} (fun n B ↦ ⋃ s ∈ B, A n s) n
  have hsucc (n) : 𝒮 (n + 1) = ⋃ s ∈ 𝒮 n, A n s := rfl
  have hdis (n) : (𝒮 n).PairwiseDisjoint O := by
    induction n with
    | zero => exact pairwiseDisjoint_singleton s₀ O
    | succ n ih =>
      intro s hs t ht hst
      rw [hsucc] at hs ht
      obtain ⟨s', hs', hs⟩ := mem_iUnion₂.1 hs
      obtain ⟨t', ht', ht⟩ := mem_iUnion₂.1 ht
      by_cases h : s' = t'
      · subst h
        exact hAd n s' hs ht hst
      · exact (ih hs' ht' h).mono (hTO n _ _ (hA n _ _ hs)) (hTO n _ _ (hA n _ _ ht))
  have hopen (n) : IsOpen (⋃ s ∈ 𝒮 n, O s) := isOpen_biUnion fun s _ ↦ hO s
  have hdense (n) : Dense (⋃ s ∈ 𝒮 n, O s) := by
    induction n with
    | zero =>
      have : ⋃ s ∈ 𝒮 0, O s = univ := by
        change ⋃ s ∈ ({s₀} : Set S), O s = univ
        rw [biUnion_singleton, hs₀]
      rw [this]
      exact dense_univ
    | succ n ih =>
      rw [dense_iff_inter_open]
      intro W hW hne
      obtain ⟨x, hxW, hx⟩ := (dense_iff_inter_open.1 ih) W hW hne
      obtain ⟨s, hs, hxs⟩ := mem_iUnion₂.1 hx
      obtain ⟨t, ht, y, hyt, hy⟩ := hAm n s (W ∩ O s) inter_subset_right (hW.inter (hO s))
        ⟨x, hxW, hxs⟩
      exact ⟨y, hy.1, mem_iUnion₂.2 ⟨t, hsucc n ▸ mem_iUnion₂.2 ⟨s, hs, ht⟩, hyt⟩⟩
  refine ⟨⋂ n, ⋃ s ∈ 𝒮 n, O s, dense_iInter_of_isOpen hopen hdense,
    IsGδ.iInter_of_isOpen hopen, fun x hx ↦ ?_⟩
  choose s hs hxs using fun n ↦ mem_iUnion₂.1 (mem_iInter.1 hx n)
  refine ⟨s, fun n ↦ ⟨hxs n, ?_⟩⟩
  have h1 := hs (n + 1)
  rw [hsucc] at h1
  obtain ⟨t, ht, h2⟩ := mem_iUnion₂.1 h1
  have h3 := hA n t _ h2
  obtain rfl := (hdis n).elim_set ht (hs n) x (hTO n _ _ h3 (hxs (n + 1))) (hxs n)
  exact h3

end Generic

/-- Rational polynomials in countably many variables form a countable set. -/
theorem countable_mvPolynomial : Countable (MvPolynomial ℕ ℚ) := by
  rw [← Cardinal.mk_le_aleph0_iff]
  exact MvPolynomial.cardinalMk_le_max.trans (by simp)

/-- The value of a rational polynomial depends continuously on the variables. -/
theorem continuous_aeval (p : MvPolynomial ℕ ℚ) :
    Continuous fun q : ℕ → ℝ ↦ MvPolynomial.aeval q p := by
  have : (fun q : ℕ → ℝ ↦ MvPolynomial.aeval q p) =
      fun q ↦ MvPolynomial.eval q (MvPolynomial.map (algebraMap ℚ ℝ) p) :=
    funext fun q ↦ MvPolynomial.eval₂_eq_eval_map _ _ _
  rw [this]
  exact MvPolynomial.continuous_eval _

section Polynomial

/-- A rational algebra of continuous functions which separates the points of a compact space is
dense. -/
theorem closure_subalgebra_eq_univ {Q : Type*} [TopologicalSpace Q] [CompactSpace Q]
    (B : Subalgebra ℚ C(Q, ℝ)) (hB : ∀ q r, q ≠ r → ∃ g ∈ B, g q ≠ g r) :
    closure (B : Set C(Q, ℝ)) = univ := by
  have hconst (r : ℝ) : ContinuousMap.const Q r ∈ B.topologicalClosure := by
    have h1 : Continuous fun r : ℝ ↦ ContinuousMap.const Q r := ContinuousMap.continuous_const'
    have h2 : (univ : Set ℝ) ⊆ (fun r : ℝ ↦ ContinuousMap.const Q r) ⁻¹'
        (closure (B : Set C(Q, ℝ))) := by
      rw [← Rat.denseRange_cast.closure_range]
      refine closure_minimal ?_ (isClosed_closure.preimage h1)
      rintro _ ⟨s, rfl⟩
      refine subset_closure ?_
      have h3 : ContinuousMap.const Q (s : ℝ) = algebraMap ℚ C(Q, ℝ) s := by
        ext q
        simp
      change ContinuousMap.const Q (s : ℝ) ∈ B
      rw [h3]
      exact B.algebraMap_mem s
    exact h2 (mem_univ r)
  let A : Subalgebra ℝ C(Q, ℝ) :=
    { B.topologicalClosure.toSubsemiring with
      algebraMap_mem' := fun r ↦ hconst r }
  have hA : (A : Set C(Q, ℝ)) = closure (B : Set C(Q, ℝ)) := rfl
  have htop := ContinuousMap.subalgebra_topologicalClosure_eq_top_of_separatesPoints A (by
    intro q r hqr
    obtain ⟨g, hg, h⟩ := hB q r hqr
    exact ⟨_, ⟨g, subset_closure hg, rfl⟩, h⟩)
  refine eq_univ_of_forall fun φ ↦ ?_
  have h2 : φ ∈ A.topologicalClosure := htop ▸ Algebra.mem_top
  have h3 : φ ∈ closure (A : Set C(Q, ℝ)) := h2
  rwa [hA, closure_closure] at h3

/-- Rational polynomials are dense in the algebra of continuous functions on a compact set of
sequences. -/
private theorem dense_polynomial {Q : Set (ℕ → ℝ)} (hQ : IsCompact Q) (φ : C(Q, ℝ)) {δ : ℝ}
    (hδ : 0 < δ) : ∃ p : MvPolynomial ℕ ℚ, ∀ q : Q, |φ q - MvPolynomial.aeval q.val p| < δ := by
  have : CompactSpace Q := isCompact_iff_compactSpace.1 hQ
  let x (i : ℕ) : C(Q, ℝ) := ⟨fun q ↦ q.val i, (continuous_apply i).comp continuous_subtypeVal⟩
  have h1 : φ ∈ closure ((MvPolynomial.aeval (R := ℚ) x).range : Set C(Q, ℝ)) := by
    rw [closure_subalgebra_eq_univ _ fun q r hqr ↦ ?_]
    · exact mem_univ φ
    · have : ∃ i, q.val i ≠ r.val i := by
        by_contra! h
        exact hqr (Subtype.ext (funext h))
      obtain ⟨i, hi⟩ := this
      exact ⟨x i, ⟨MvPolynomial.X i, by simp⟩, hi⟩
  obtain ⟨_, ⟨p, rfl⟩, hp⟩ := Metric.mem_closure_iff.1 h1 δ hδ
  refine ⟨p, fun q ↦ ?_⟩
  have h2 := (ContinuousMap.dist_apply_le_dist q).trans_lt hp
  rw [Real.dist_eq] at h2
  convert h2 using 3
  change _ = (ContinuousMap.evalAlgHom ℚ ℝ q) (MvPolynomial.aeval x p)
  rw [← AlgHom.comp_apply, MvPolynomial.comp_aeval]
  rfl

/-- The values at a point of the closure of `a 0, a 1, …` are approximated by a polynomial in the
values at these points, uniformly on a pointwise compact set of continuous functions. -/
theorem exists_polynomial {K : Type*} [TopologicalSpace K] {L : Set {g : K → ℝ // Continuous g}}
    (hL : IsCompact L) (a : ℕ → K) {y : K} (hy : y ∈ closure (range a)) {δ : ℝ} (hδ : 0 < δ) :
    ∃ p : MvPolynomial ℕ ℚ, ∀ g ∈ L,
      |g.val y - MvPolynomial.aeval (fun i ↦ g.val (a i)) p| < δ := by
  have : CompactSpace L := isCompact_iff_compactSpace.1 hL
  let r (g : {g : K → ℝ // Continuous g}) (i : ℕ) : ℝ := g.val (a i)
  have hr : Continuous r := continuous_pi fun i ↦
    (continuous_apply (a i)).comp continuous_subtypeVal
  let r' (g : L) : r '' L := ⟨r g.val, mem_image_of_mem r g.property⟩
  have hr' : Continuous r' := (hr.comp continuous_subtypeVal).subtype_mk _
  have hsurj : Function.Surjective r' := by
    rintro ⟨_, g, hg, rfl⟩
    exact ⟨⟨g, hg⟩, rfl⟩
  have hq : IsQuotientMap r' := hr'.isClosedMap.isQuotientMap hr' hsurj
  have hfac {g h : L} (hgh : r' g = r' h) : g.val.val y = h.val.val y := by
    have h1 : IsClosed {x | g.val.val x = h.val.val x} := isClosed_eq g.val.property h.val.property
    refine closure_minimal ?_ h1 hy
    rintro _ ⟨i, rfl⟩
    exact congrFun (congrArg Subtype.val hgh) i
  let φ : C(r '' L, ℝ) := ⟨fun q ↦ (Function.surjInv hsurj q).val.val y, by
    rw [hq.continuous_iff]
    have : (fun q ↦ (Function.surjInv hsurj q).val.val y) ∘ r' = fun g : L ↦ g.val.val y :=
      funext fun g ↦ hfac (Function.surjInv_eq hsurj _)
    rw [this]
    exact (continuous_apply y).comp (continuous_subtypeVal.comp continuous_subtypeVal)⟩
  obtain ⟨p, hp⟩ := dense_polynomial (hL.image hr) φ hδ
  refine ⟨p, fun g hg ↦ ?_⟩
  have h1 := hp (r' ⟨g, hg⟩)
  have h2 : φ (r' ⟨g, hg⟩) = g.val y := hfac (Function.surjInv_eq hsurj _)
  rwa [h2] at h1

end Polynomial

end TopologyByExample.OpenProblems.Resolved.GenericBranches
