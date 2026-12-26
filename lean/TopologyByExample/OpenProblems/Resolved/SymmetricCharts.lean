/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SymmetricProducts
import TopologyByExample.OpenProblems.Resolved.Invariance
import Mathlib.Analysis.Normed.Module.Ball.Homeomorph
import Mathlib.Combinatorics.Hall.Basic
import Mathlib.Tactic

/-!
# Euclidean points of symmetric products

A point of a space is `n`-Euclidean if it has an open neighbourhood homeomorphic to `ℝⁿ`. By
invariance of domain, an injective continuous map from `ℝⁿ` into the space through such a point
covers a neighbourhood of the point (`range_mem_nhds`). If every nonempty open set of `X` contains
an arc, then every element of an `n`-Euclidean point of the `n`-th symmetric product of `X` is
ordinary: each arc of `X` through it is a neighbourhood of it (`ordinary_of_mem_euc`).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace Metric

namespace TopologyByExample.OpenProblems.Resolved.SymmetricProducts

variable {E F X : Type} [TopologicalSpace E] [TopologicalSpace F] [TopologicalSpace X] {n : ℕ}

/-- The points of a space which have an open neighbourhood homeomorphic to `ℝⁿ`. -/
@[expose] public def euc (n : ℕ) (E : Type) [TopologicalSpace E] : Set E :=
  {p | ∃ φ : (Fin n → ℝ) → E, IsOpenEmbedding φ ∧ p ∈ range φ}

public theorem isOpen_euc : IsOpen (euc n E) := by
  refine isOpen_iff_mem_nhds.2 fun p ⟨φ, hφ, hp⟩ ↦ ?_
  filter_upwards [hφ.isOpen_range.mem_nhds hp] with q hq
  exact ⟨φ, hφ, hq⟩

public theorem map_mem_euc (h : E ≃ₜ F) {p : E} (hp : p ∈ euc n E) : h p ∈ euc n F := by
  obtain ⟨φ, hφ, x, rfl⟩ := hp
  exact ⟨h ∘ φ, h.isOpenEmbedding.comp hφ, x, rfl⟩

/-- An injective continuous map can be shrunk to a neighbourhood of a point. -/
public theorem exists_shrink {V : Type} [NormedAddCommGroup V] [NormedSpace ℝ V] {g : V → E}
    (hg : Continuous g) (hi : Function.Injective g) (x : V) {N : Set E} (hN : N ∈ 𝓝 (g x)) :
    ∃ g' : V → E, Continuous g' ∧ Function.Injective g' ∧ g' 0 = g x ∧
      range g' ⊆ range g ∩ N := by
  obtain ⟨r, hr, h1⟩ := Metric.mem_nhds_iff.1 (hg.continuousAt.preimage_mem_nhds hN)
  refine ⟨fun v ↦ g (x + r • (Homeomorph.unitBall v : V)), ?_, fun v w h ↦ ?_, ?_, ?_⟩
  · exact hg.comp (continuous_const.add (continuous_const.smul
      (continuous_subtypeVal.comp Homeomorph.unitBall.continuous)))
  · have h2 := smul_right_injective V hr.ne' (add_left_cancel (hi h))
    exact Homeomorph.unitBall.injective (Subtype.ext h2)
  · simp
  · rintro _ ⟨v, rfl⟩
    refine ⟨mem_range_self _, h1 ?_⟩
    have h2 : ‖(Homeomorph.unitBall v : V)‖ < 1 := mem_ball_zero_iff.1 (Subtype.property _)
    rw [mem_ball_iff_norm, add_sub_cancel_left, norm_smul, Real.norm_of_nonneg hr.le]
    exact mul_lt_of_lt_one_right hr h2

/-- An injective continuous map from `ℝⁿ` through an `n`-Euclidean point covers a neighbourhood of
this point. -/
public theorem range_mem_nhds {p : E} (hp : p ∈ euc n E) {g : (Fin n → ℝ) → E}
    (hg : Continuous g) (hi : Function.Injective g) (x : Fin n → ℝ) (hx : g x = p) :
    range g ∈ 𝓝 p := by
  obtain ⟨φ, hφ, hpφ⟩ := hp
  obtain ⟨g', hg', hi', h0, h1⟩ := exists_shrink hg hi x (hx ▸ hφ.isOpen_range.mem_nhds hpφ)
  choose f hf using fun v ↦ (h1 (mem_range_self v)).2
  have hfc : Continuous f := by
    rw [hφ.isEmbedding.continuous_iff]
    exact hg'.congr fun v ↦ (hf v).symm
  have hfi : Function.Injective f := fun v w h ↦ hi' (by rw [← hf v, ← hf w, h])
  have h2 : IsOpen (φ '' range f) :=
    hφ.isOpenMap _ (Invariance.isOpenMap_of_injective hfc hfi).isOpen_range
  refine mem_of_superset (h2.mem_nhds ⟨f 0, mem_range_self _, by rw [hf, h0, hx]⟩) ?_
  rintro _ ⟨_, ⟨v, rfl⟩, rfl⟩
  rw [hf]
  exact (h1 (mem_range_self v)).1

/-- The entries of a tuple of points of disjoint sets are determined by the set of the entries. -/
theorem injective_tuple [T1Space X] [NeZero n] {J : Fin n → ℝ → X}
    (hi : ∀ i, Function.Injective (J i))
    (hd : Pairwise fun i j ↦ Disjoint (range (J i)) (range (J j))) :
    Function.Injective fun v : Fin n → ℝ ↦ tuple fun i ↦ J i (v i) := by
  intro v w h
  funext i
  have h1 : J i (v i) ∈ pts (tuple fun i ↦ J i (w i)) := by
    rw [← show tuple (fun i ↦ J i (v i)) = tuple fun i ↦ J i (w i) from h]
    exact mem_range_self (f := fun i ↦ J i (v i)) i
  obtain ⟨j, hj⟩ := h1
  by_cases hij : i = j
  · subst hij
    exact hi i hj.symm
  · exact (disjoint_left.1 (hd hij) (mem_range_self (v i)) ⟨w j, hj⟩).elim

/-- Open arcs with disjoint ranges give a chart of the symmetric product. -/
public theorem isOpenEmbedding_tuple [T1Space X] [NeZero n] {J : Fin n → ℝ → X}
    (hJ : ∀ i, IsOpenEmbedding (J i))
    (hd : Pairwise fun i j ↦ Disjoint (range (J i)) (range (J j))) :
    IsOpenEmbedding fun v : Fin n → ℝ ↦ tuple fun i ↦ J i (v i) := by
  refine .of_continuous_injective_isOpenMap (continuous_tuple.comp (continuous_pi fun i ↦
    (hJ i).continuous.comp (continuous_apply i))) (injective_tuple (fun i ↦ (hJ i).injective) hd) ?_
  intro O hO
  refine isOpen_iff_mem_nhds.2 ?_
  rintro _ ⟨v, hv, rfl⟩
  obtain ⟨W, hW, hWO⟩ := isOpen_pi_iff'.1 hO v hv
  let S : Set (Set X) := range fun i ↦ J i '' W i
  have hS : ∀ V ∈ S, IsOpen V := by
    rintro _ ⟨i, rfl⟩
    exact (hJ i).isOpenMap _ (hW i).1
  refine mem_of_superset ((isOpen_family (n := n) (finite_range _) hS).mem_nhds ⟨?_, ?_⟩) ?_
  · rintro _ ⟨i, rfl⟩
    exact ⟨_, ⟨i, rfl⟩, v i, (hW i).2, rfl⟩
  · rintro _ ⟨i, rfl⟩
    exact ⟨_, ⟨i, rfl⟩, v i, (hW i).2, rfl⟩
  · rintro A ⟨hA1, hA2⟩
    have h1 : ∀ i, ∃ s ∈ W i, J i s ∈ pts A := fun i ↦ by
      obtain ⟨_, hA, s, hs, rfl⟩ := hA2 _ ⟨i, rfl⟩
      exact ⟨s, hs, hA⟩
    choose w hw hwA using h1
    refine ⟨w, hWO fun i _ ↦ hw i, pts_injective ?_⟩
    have hinj : Function.Injective fun i ↦ J i (w i) := fun i j h ↦ by
      by_contra hij
      exact disjoint_left.1 (hd hij) (mem_range_self (w i)) ⟨w j, h.symm⟩
    have h2 : (range fun i ↦ J i (w i)).ncard = n := by
      rw [← Nat.card_coe_set_eq, Nat.card_range_of_injective hinj, Nat.card_fin]
    exact eq_of_subset_of_ncard_le (range_subset_iff.2 hwA)
      ((pts_ncard A).trans h2.ge) (pts_finite A)

/-- Every nonempty open set contains an injective image of the line. -/
@[expose] public def HasArcs (X : Type) [TopologicalSpace X] : Prop :=
  ∀ U : Set X, IsOpen U → U.Nonempty →
    ∃ J : ℝ → X, Continuous J ∧ Function.Injective J ∧ range J ⊆ U

/-- Every arc through the point is a neighbourhood of the point. -/
@[expose] public def Ordinary (b : X) : Prop :=
  ∀ J : ℝ → X, Continuous J → Function.Injective J → J 0 = b → range J ∈ 𝓝 b

omit [TopologicalSpace X] in
/-- Distinct points can be chosen in finitely many infinite sets. -/
theorem exists_injective_mem {ι : Type} [Finite ι] {W : ι → Set X} (hW : ∀ i, (W i).Infinite) :
    ∃ y : ι → X, Function.Injective y ∧ ∀ i, y i ∈ W i := by
  classical
  have := Fintype.ofFinite ι
  choose T hT hc using fun i ↦ (hW i).exists_subset_card_eq (Fintype.card ι)
  obtain ⟨y, hy, hyT⟩ := (Finset.all_card_le_biUnion_card_iff_exists_injective T).1 fun s ↦ by
    rcases s.eq_empty_or_nonempty with rfl | ⟨i, hi⟩
    · simp
    · exact (Finset.card_le_univ s).trans
        ((hc i).ge.trans (Finset.card_le_card (Finset.subset_biUnion_of_mem T hi)))
  exact ⟨y, hy, fun i ↦ hT i (hyT i)⟩

/-- The elements of the Euclidean points of the symmetric product are ordinary. -/
public theorem ordinary_of_mem_euc [T2Space X] [NeZero n] (hX : HasArcs X)
    {A : SymmetricProductSpace X n} (hA : A ∈ euc n (SymmetricProductSpace X n)) {b : X}
    (hb : b ∈ pts A) : Ordinary b := by
  classical
  intro J hJ hJi hJb
  obtain ⟨t, rfl⟩ := surjective_tuple A
  obtain ⟨i₀, rfl⟩ : b ∈ range t := hb
  have hinf : ∀ U : Set X, IsOpen U → U.Nonempty → U.Infinite := fun U hU hne ↦ by
    obtain ⟨K, -, hK, hKU⟩ := hX U hU hne
    exact (infinite_range_of_injective hK).mono hKU
  obtain ⟨W, hW, hWO⟩ := isOpen_pi_iff'.1 (isOpen_euc.preimage (continuous_tuple (X := X) (n := n)))
    t hA
  -- distinct entries
  obtain ⟨y, hy, hyi, hyW⟩ : ∃ y : Fin n → X, Function.Injective y ∧ y i₀ = t i₀ ∧
      ∀ i, y i ∈ W i := by
    obtain ⟨z, hz, hzW⟩ := exists_injective_mem (ι := {i // i ≠ i₀})
      (W := fun i ↦ W i \ {t i₀}) fun i ↦ (hinf _ (hW i).1 ⟨_, (hW i).2⟩).sdiff (finite_singleton _)
    refine ⟨fun i ↦ if h : i ≠ i₀ then z ⟨i, h⟩ else t i₀, fun i j h ↦ ?_, by simp, fun i ↦ ?_⟩
    · dsimp only at h
      split_ifs at h with h1 h2 h2
      · exact congrArg Subtype.val (hz h)
      · exact ((hzW ⟨i, h1⟩).2 h).elim
      · exact ((hzW ⟨j, h2⟩).2 h.symm).elim
      · rw [not_ne_iff.1 h1, not_ne_iff.1 h2]
    · dsimp only
      split_ifs with h1
      · exact (hzW ⟨i, h1⟩).1
      · rw [not_ne_iff.1 h1]
        exact (hW i₀).2
  obtain ⟨U, hU, hUd⟩ := (finite_range y).t2_separation
  have hUd' : ∀ i j, i ≠ j → Disjoint (U (y i)) (U (y j)) := fun i j hij ↦
    hUd (mem_range_self i) (mem_range_self j) (hy.ne hij)
  -- arcs near the entries
  have harc : ∀ i, ∃ K : ℝ → X, Continuous K ∧ Function.Injective K ∧
      range K ⊆ W i ∩ U (y i) ∧ (i = i₀ → K 0 = t i₀ ∧ range K ⊆ range J) := by
    intro i
    by_cases hi : i = i₀
    · subst hi
      obtain ⟨K, h1, h2, h3, h4⟩ := exists_shrink hJ hJi 0 (N := W i ∩ U (y i))
        (by rw [hJb]
            exact inter_mem ((hW i).1.mem_nhds (hW i).2) ((hU _).2.mem_nhds (hyi ▸ (hU _).1)))
      exact ⟨K, h1, h2, h4.trans inter_subset_right,
        fun _ ↦ ⟨h3.trans hJb, h4.trans inter_subset_left⟩⟩
    · obtain ⟨K, h1, h2, h3⟩ := hX _ ((hW i).1.inter (hU (y i)).2) ⟨y i, hyW i, (hU _).1⟩
      exact ⟨K, h1, h2, h3, fun h ↦ (hi h).elim⟩
  choose K hKc hKi hKU hK0 using harc
  have hd : Pairwise fun i j ↦ Disjoint (range (K i)) (range (K j)) := fun i j hij ↦
    (hUd' i j hij).mono ((hKU i).trans inter_subset_right) ((hKU j).trans inter_subset_right)
  have h1 := range_mem_nhds (g := fun v : Fin n → ℝ ↦ tuple fun i ↦ K i (v i))
    (hWO fun i _ ↦ (hKU i (mem_range_self 0)).1)
    (continuous_tuple.comp (continuous_pi fun i ↦ (hKc i).comp (continuous_apply i)))
    (injective_tuple hKi hd) 0 rfl
  have h2 : Continuous fun z ↦ tuple (Function.update (fun i ↦ K i 0) i₀ z) :=
    continuous_tuple.comp (continuous_const.update i₀ continuous_id)
  have h3 : tuple (Function.update (fun i ↦ K i 0) i₀ (t i₀)) = tuple fun i ↦ K i 0 := by
    rw [← (hK0 i₀ rfl).1, Function.update_eq_self]
  filter_upwards [h2.continuousAt.preimage_mem_nhds (by rw [h3]; exact h1),
    (hU (y i₀)).2.mem_nhds (hyi ▸ (hU _).1)] with z hz hzU
  obtain ⟨v, hv⟩ := hz
  have h4 : z ∈ pts (tuple fun i ↦ K i (v i)) := by
    rw [show tuple (fun i ↦ K i (v i)) = _ from hv]
    exact ⟨i₀, Function.update_self ..⟩
  obtain ⟨i, rfl⟩ := h4
  by_cases hi : i = i₀
  · subst hi
    exact (hK0 i rfl).2 (mem_range_self _)
  · exact (disjoint_left.1 (hUd' i i₀ hi) (hKU i (mem_range_self _)).2 hzU).elim

end TopologyByExample.OpenProblems.Resolved.SymmetricProducts
