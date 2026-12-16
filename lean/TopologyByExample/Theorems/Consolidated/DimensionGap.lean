/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Set.Infinite
public import Mathlib.SetTheory.Cardinal.Arithmetic
import Mathlib.Topology.Algebra.Order.Archimedean
public import Mathlib.Topology.InductiveDimension.Classes
import Mathlib.Topology.MetricSpace.PiNat
public import Mathlib.Topology.Metrizable.Basic
import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.UnitInterval
import TopologyByExample.Theorems.Connectedness.Bundle01

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.DimensionGap`

Consolidated from 5 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: DimensionGap/Alphabet.lean
section _Consolidated_001

/-!
# An alphabet with a diagonal avoidance property

For a given set of parameters, take a discrete space of symbols large enough
that its sequences can encode arbitrary subsets of the symbol space. Closed
sets in a countable product of copies of this space are determined by the
finite patterns they meet. Thus a single sequence can record a whole family
of closed sets. A diagonal argument separates the resulting projections.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.DimensionGap

private def level (X : Type) : ℕ → Type
  | 0 => X ⊕ ℕ
  | n+1 => Set (level X n)

private abbrev Symbol (X : Type) := Σ n, level X n

private def pack {X : Type} (A : Set (Symbol X)) (n : ℕ) : Symbol X :=
  ⟨n + 1, show Set (level X n) from {w | (⟨n, w⟩ : Symbol X) ∈ A}⟩

private theorem pack_injective (X : Type) : Function.Injective (pack (X := X)) := by
  intro A B h
  ext ⟨n, w⟩
  have he : {u : level X n | (⟨n, u⟩ : Symbol X) ∈ A} =
      {u : level X n | (⟨n, u⟩ : Symbol X) ∈ B} :=
    sigma_mk_injective (β := level X) (i := n + 1) (congrFun h n)
  exact Set.ext_iff.mp he w

private abbrev Axis := Option ℕ × ℕ

private abbrev Domain (W : Type) := (ℕ → W) × (ℕ → ℕ → W)

private def flatten {W : Type} (p : Domain W) : Axis → W
  | (none, n) => p.1 n
  | (some i, n) => p.2 i n

private theorem embedding_flatten {W : Type} [TopologicalSpace W] :
    IsEmbedding (flatten (W := W)) := by
  let g : (Axis → W) → Domain W := fun h ↦ (fun n ↦ h (none, n), fun i n ↦ h (some i, n))
  have h : Function.LeftInverse g flatten := fun _ ↦ rfl
  refine h.isEmbedding ((continuous_pi fun n ↦ continuous_apply (none, n)).prodMk
    (continuous_pi fun i ↦ continuous_pi fun n ↦ continuous_apply (some i, n))) ?_
  apply continuous_pi
  rintro ⟨_ | i, n⟩
  · exact (continuous_apply n).comp continuous_fst
  · exact (continuous_apply n).comp ((continuous_apply i).comp continuous_snd)

private def code {X W : Type} (R : X → Set (Domain W)) :
    Set (X × List (Axis × W)) :=
  {u | ∃ p ∈ R u.1, ∀ a ∈ u.2, flatten p a.1 = a.2}

private theorem subset_of_code_subset {X W : Type} [TopologicalSpace W] [DiscreteTopology W]
    {R S : X → Set (Domain W)} (hS : ∀ x, IsClosed (S x)) (h : code R ⊆ code S)
    (x : X) : R x ⊆ S x := by
  classical
  intro p hp
  by_contra hnp
  obtain ⟨V, hV, he⟩ := embedding_flatten.isInducing.isOpen_iff.mp (hS x).isOpen_compl
  have hv : flatten p ∈ V := show p ∈ flatten ⁻¹' V from he.symm ▸ hnp
  obtain ⟨_, ⟨U, F, -, rfl⟩, hu, hsub⟩ :=
    (isTopologicalBasis_pi fun _ : Axis ↦ isTopologicalBasis_singletons W).exists_subset_of_mem_open
      hv hV
  let l := (F.image fun i ↦ (i, flatten p i)).toList
  have hmem : (x, l) ∈ code R := by
    refine ⟨p, hp, ?_⟩
    intro a ha
    obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp (Finset.mem_toList.mp ha)
    rfl
  obtain ⟨q, hq, heq⟩ := h hmem
  have hqV : q ∈ flatten ⁻¹' V := by
    refine hsub ?_
    intro i hi
    have hqi : flatten q i = flatten p i :=
      heq (i, flatten p i) (Finset.mem_toList.mpr (Finset.mem_image.mpr ⟨i, hi, rfl⟩))
    rw [hqi]
    exact hu i hi
  rw [he] at hqV
  exact hqV hq

private theorem index_bound (X : Type) : #(X × List (Axis × Symbol X)) ≤ #(Symbol X) := by
  have hX : #X ≤ #(Symbol X) :=
    mk_le_of_injective (f := fun x : X ↦ (⟨0, Sum.inl x⟩ : Symbol X)) fun _ _ h ↦
      Sum.inl.inj (sigma_mk_injective (β := level X) (i := 0) h)
  have hω : ℵ₀ ≤ #(Symbol X) := mk_nat.symm.le.trans
    (mk_le_of_injective (f := fun n : ℕ ↦ (⟨0, Sum.inr n⟩ : Symbol X)) fun _ _ h ↦
      Sum.inr.inj (sigma_mk_injective (β := level X) (i := 0) h))
  have hl : #(List (Axis × Symbol X)) ≤ #(Symbol X) := by
    refine (mk_list_le_max _).trans (max_le hω ?_)
    rw [mk_prod, lift_id, lift_id]
    exact (mul_le_mul' (mk_le_aleph0.trans hω) le_rfl).trans (mul_eq_self hω).le
  rw [mk_prod, lift_id, lift_id]
  exact (mul_le_mul' hX hl).trans (mul_eq_self hω).le

open scoped PiCountable in
private theorem power_metrizable (W : Type) [TopologicalSpace W] [DiscreteTopology W] :
    MetrizableSpace (ℕ → W) := by
  let := metrizableSpaceMetric W
  infer_instance

/-- Given an arbitrary index set, there is a metrizable zero-dimensional alphabet
with a set of distinguished letters such that one cannot present its complement
as the union of that many projections of closed relations with sequence witnesses. -/
theorem exists_alphabet_embedding (X : Type) :
    ∃ (C : Type) (_ : TopologicalSpace C) (B : Set C),
      MetrizableSpace C ∧ ZeroDimensionalSpace C ∧
      (∃ (D : Type) (_ : TopologicalSpace D) (_ : DiscreteTopology D) (f : C → ℕ → D),
        IsEmbedding f) ∧
      ∀ R : X → Set (C × (ℕ → C)), (∀ x, IsClosed (R x)) →
        (∀ x c k, (c, k) ∈ R x → c ∉ B) → ∃ c, c ∉ B ∧ ∀ x k, (c, k) ∉ R x := by
  let W := Symbol X
  let : TopologicalSpace W := ⊥
  have : DiscreteTopology W := ⟨rfl⟩
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp (index_bound X)
  let C := ℕ → W
  let label (R : X → Set (Domain W)) : C := pack (e '' code R)
  have unique {R S : X → Set (Domain W)} (hr : ∀ x, IsClosed (R x))
      (hs : ∀ x, IsClosed (S x)) (he : label R = label S) : R = S := by
    have h := (Set.image_injective.mpr e.injective) (pack_injective X he)
    exact funext fun x ↦ Subset.antisymm (subset_of_code_subset hs h.le x)
      (subset_of_code_subset hr h.ge x)
  let B : Set C := {c | ∃ R : X → Set (Domain W),
    (∀ x, IsClosed (R x)) ∧ label R = c ∧ ∃ x k, (c, k) ∈ R x}
  refine ⟨C, inferInstance, B, power_metrizable W,
    Solutions.ClopenTranslationSwap.zeroDimensionalSpace_pi,
    ⟨W, inferInstance, inferInstance, id, .id⟩, ?_⟩
  intro R hr hm
  have hmiss (x : X) (k : ℕ → C) : (label R, k) ∉ R x :=
    fun hp ↦ hm x _ _ hp ⟨R, hr, rfl, x, k, hp⟩
  refine ⟨label R, ?_, hmiss⟩
  rintro ⟨S, hs, he, x, k, hk⟩
  obtain rfl := unique hs hr he
  exact hmiss x k hk

end TopologyByExample.OpenProblems.DimensionGap

end
end _Consolidated_001

-- Source: DimensionGap/Code.lean
section _Consolidated_002

/-!
# Coding subspaces by sequences of discrete symbols

A cube has a finite cover by spaces that embed into countable powers of discrete spaces.
A metrizable extension that preserves such covers therefore retains a finite upper
bound on its large inductive dimension.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.DimensionGap

/-- A topological embedding into a sequence space on a discrete alphabet. -/
def HasCode (X : Type) [TopologicalSpace X] : Prop :=
  ∃ (D : Type) (_ : TopologicalSpace D) (_ : DiscreteTopology D) (f : X → ℕ → D), IsEmbedding f

/-- A cover by `m` pieces admitting discrete codes. -/
def CodedCover (X : Type) [TopologicalSpace X] (m : ℕ) : Prop :=
  ∃ S : Fin m → Set X, (∀ x, ∃ i, x ∈ S i) ∧ ∀ i, HasCode ↥(S i)

end TopologyByExample.OpenProblems.DimensionGap

end
end _Consolidated_002

-- Source: DimensionGap/Intervals.lean
section _Consolidated_003

/-!
# Two sequences of open supports on the interval

At each stage each support stays away from the previous frontiers of its color.
The two supports still cover the interval and each misses a point in a
prescribed gap. Given distinct points `x` and `y`, some support has a relatively
clopen piece containing `x` whose closure misses `y`.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.DimensionGap

/-- The two unions of frontiers after finitely many stages. -/
private structure Walls where
  wall : Bool → Set unitInterval
  closed : ∀ b, IsClosed (wall b)
  dense : ∀ b, Dense (wall b)ᶜ
  sep : Disjoint (wall false) (wall true)

private theorem pick_two (s : Walls) {J : Set unitInterval} (ho : IsOpen J) (hne : J.Nonempty) :
    ∃ t ∈ J, ∃ u ∈ J, Disjoint (insert t (s.wall false)) (insert u (s.wall true)) := by
  obtain ⟨t, ht, ht'⟩ := (s.dense true).inter_open_nonempty J ho hne
  have hinf : J.Infinite := by
    have : Infinite unitInterval := Icc.infinite (zero_lt_one : (0 : ℝ) < 1)
    intro h
    have he : J = univ := IsClopen.eq_univ ⟨h.isClosed, ho⟩ hne
    exact infinite_univ (he ▸ h)
  obtain ⟨x, hx⟩ := hinf.exists_notMem_finite (finite_singleton t)
  obtain ⟨u, hu, hu'⟩ := (s.dense false).inter_open_nonempty (J \ {t})
    (ho.sdiff isClosed_singleton) ⟨x, hx⟩
  exact ⟨t, ht, u, hu.1, disjoint_insert_right.mpr
    ⟨fun h ↦ (mem_insert_iff.mp h).elim (fun e ↦ hu.2 e) hu',
      disjoint_insert_left.mpr ⟨ht', s.sep⟩⟩⟩

private theorem step (s : Walls) {J : Set unitInterval} (ho : IsOpen J) (hne : J.Nonempty) :
    ∃ (s' : Walls) (U : Bool → Set unitInterval),
      (∀ b, IsOpen (U b) ∧ Disjoint (s.wall b) (closure (U b)) ∧
        s.wall b ⊆ s'.wall b ∧ frontier (U b) ⊆ s'.wall b ∧ ∃ t ∈ J, t ∉ U b) ∧
      ∀ x, ∃ b, x ∈ U b := by
  obtain ⟨t, ht, u, hu, hsep⟩ := pick_two s ho hne
  have ht' : IsClosed (insert t (s.wall false)) := isClosed_singleton.union (s.closed false)
  have hu' : IsClosed (insert u (s.wall true)) := isClosed_singleton.union (s.closed true)
  obtain ⟨V, hv, hav, hvb⟩ := normal_exists_closure_subset ht' hu'.isOpen_compl
    (subset_compl_iff_disjoint_right.mpr hsep)
  obtain ⟨W, hw, hbw, hwv⟩ := normal_exists_closure_subset hu' isClosed_closure.isOpen_compl
    (subset_compl_comm.mp hvb)
  let C (b : Bool) := if b then closure W else closure V
  have hd : Disjoint (C false) (C true) := (subset_compl_iff_disjoint_right.mp hwv).symm
  have hc (b : Bool) : IsClosed (C b) := by cases b <;> exact isClosed_closure
  have ha (b : Bool) : s.wall b ⊆ interior (C b) := by
    cases b
    · exact (subset_insert t _).trans (hav.trans (interior_maximal subset_closure hv))
    · exact (subset_insert u _).trans (hbw.trans (interior_maximal subset_closure hw))
  have hj (b : Bool) : ∃ p ∈ J, p ∈ C b := by
    cases b
    · exact ⟨t, ht, subset_closure (hav (mem_insert _ _))⟩
    · exact ⟨u, hu, subset_closure (hbw (mem_insert _ _))⟩
  let F (b : Bool) := s.wall b ∪ frontier (C b)
  have hF (b : Bool) : F b ⊆ C b :=
    union_subset ((ha b).trans interior_subset)
      (frontier_subset_closure.trans (hc b).closure_subset)
  have hfd (b : Bool) : Dense (F b)ᶜ := by
    have hd' : Dense (frontier (C b))ᶜ := by
      rw [dense_iff_closure_eq, closure_compl, interior_frontier (hc b), compl_empty]
    unfold F
    rw [compl_union]
    exact (s.dense b).inter_of_isOpen_left hd' (s.closed b).isOpen_compl
  refine ⟨⟨F, fun b ↦ (s.closed b).union isClosed_frontier, hfd,
    hd.mono (hF false) (hF true)⟩, fun b ↦ (C b)ᶜ, fun b ↦ ?_, fun x ↦ ?_⟩
  · obtain ⟨p, hp, hp'⟩ := hj b
    refine ⟨(hc b).isOpen_compl, ?_, subset_union_left, ?_, p, hp, fun h ↦ h hp'⟩
    · rw [closure_compl]
      exact disjoint_compl_right_iff_subset.mpr (ha b)
    · rw [frontier_compl]
      exact subset_union_right
  · by_cases h : x ∈ C false
    · exact ⟨true, disjoint_left.mp hd h⟩
    · exact ⟨false, h⟩

private theorem supports (J : ℕ → Set unitInterval) (ho : ∀ n, IsOpen (J n))
    (hne : ∀ n, (J n).Nonempty) :
    ∃ U : Bool → ℕ → Set unitInterval, (∀ b n, IsOpen (U b n)) ∧
      (∀ b i j, i < j → Disjoint (frontier (U b i)) (closure (U b j))) ∧
      (∀ n x, ∃ b, x ∈ U b n) ∧ ∀ b n, ∃ t ∈ J n, t ∉ U b n := by
  choose nextState V hV hc using fun n (s : Walls) ↦ step s (ho n) (hne n)
  let s₀ : Walls :=
    ⟨fun _ ↦ ∅, fun _ ↦ isClosed_empty, fun _ ↦ by simp, disjoint_empty _⟩
  let s : ℕ → Walls := Nat.rec s₀ nextState
  have hm (b : Bool) : Monotone fun n ↦ (s n).wall b :=
    monotone_nat_of_le_succ fun n ↦ (hV n (s n) b).2.2.1
  refine ⟨fun b n ↦ V n (s n) b, fun b n ↦ (hV n (s n) b).1, ?_, fun n ↦ hc n (s n),
    fun b n ↦ (hV n (s n) b).2.2.2.2⟩
  intro b i j hij
  have hsub : frontier (V i (s i) b) ⊆ (s (i + 1)).wall b := (hV i (s i) b).2.2.2.1
  exact (hV j (s j) b).2.1.mono_left (hsub.trans (hm b hij))

private theorem union_cut {U : Set unitInterval} {t : unitInterval} (ht : t ∉ U) :
    U ∩ Iio t ∪ U ∩ Ioi t = U := by
  refine Subset.antisymm (union_subset inter_subset_left inter_subset_left) fun x hx ↦ ?_
  rcases lt_or_gt_of_ne (show x ≠ t from fun h ↦ ht (h ▸ hx)) with h | h
  · exact Or.inl ⟨hx, h⟩
  · exact Or.inr ⟨hx, h⟩

/-- Two colors of open supports suffice to separate every ordered pair in the
interval by a relative clopen cut. Within a color, each closure misses all
earlier frontiers. -/
theorem exists_interval_system :
    ∃ U : Bool → ℕ → Set unitInterval, (∀ b n, IsOpen (U b n)) ∧
      (∀ b i j, i < j → Disjoint (frontier (U b i)) (closure (U b j))) ∧
      ∀ x y : unitInterval, x ≠ y → ∃ (b : Bool) (n : ℕ) (V W : Set unitInterval),
        IsOpen V ∧ IsOpen W ∧ Disjoint V W ∧ V ∪ W = U b n ∧ x ∈ V ∧ y ∉ closure V := by
  have hb := isBasis_countableBasis unitInterval
  have hne : (countableBasis unitInterval).Nonempty := by
    obtain ⟨J, hJ, -, -⟩ := hb.exists_subset_of_mem_open (mem_univ (0 : unitInterval)) isOpen_univ
    exact ⟨J, hJ⟩
  obtain ⟨J, hJ⟩ := (countable_countableBasis unitInterval).exists_eq_range hne
  have hm (n : ℕ) : J n ∈ countableBasis unitInterval := hJ.symm ▸ mem_range_self n
  obtain ⟨U, ho, hs, hc, ht⟩ :=
    supports J (fun n ↦ hb.isOpen (hm n)) (fun n ↦ nonempty_of_mem_countableBasis (hm n))
  have gap (a b : unitInterval) (h : a < b) : ∃ n, J n ⊆ Ioo a b := by
    obtain ⟨z, hz⟩ := nonempty_Ioo.mpr h
    obtain ⟨V, hv, -, hv'⟩ := hb.exists_subset_of_mem_open hz isOpen_Ioo
    obtain ⟨n, rfl⟩ := mem_range.mp (hJ ▸ hv)
    exact ⟨n, hv'⟩
  refine ⟨U, ho, hs, fun x y hxy ↦ ?_⟩
  rcases lt_or_gt_of_ne hxy with h | h
  · obtain ⟨n, hn⟩ := gap x y h
    obtain ⟨b, hx⟩ := hc n x
    obtain ⟨t, htn, htu⟩ := ht b n
    refine ⟨b, n, U b n ∩ Iio t, U b n ∩ Ioi t, (ho b n).inter isOpen_Iio,
      (ho b n).inter isOpen_Ioi, disjoint_left.mpr (fun z hz hw ↦ (lt_asymm hz.2 hw.2).elim),
      union_cut htu, ⟨hx, (hn htn).1⟩, ?_⟩
    intro hy
    have hyt : y ∈ Iic t :=
      closure_minimal (inter_subset_right.trans Iio_subset_Iic_self) isClosed_Iic hy
    exact (hn htn).2.not_ge hyt
  · obtain ⟨n, hn⟩ := gap y x h
    obtain ⟨b, hx⟩ := hc n x
    obtain ⟨t, htn, htu⟩ := ht b n
    refine ⟨b, n, U b n ∩ Ioi t, U b n ∩ Iio t, (ho b n).inter isOpen_Ioi,
      (ho b n).inter isOpen_Iio, disjoint_left.mpr (fun z hz hw ↦ (lt_asymm hz.2 hw.2).elim),
      (union_comm _ _).trans (union_cut htu), ⟨hx, (hn htn).2⟩, ?_⟩
    intro hy
    have hty : y ∈ Ici t :=
      closure_minimal (inter_subset_right.trans Ioi_subset_Ici_self) isClosed_Ici hy
    exact (hn htn).1.not_ge hty

end TopologyByExample.OpenProblems.DimensionGap

end
end _Consolidated_003

-- Source: DimensionGap/CodeTools.lean
section _Consolidated_004

/-!
# Recognizing and using sequence embeddings

Countably many discrete observations that detect convergence give an embedding
into a sequence space. Every open set in such a space is the union over prefix
lengths of clopen sets, even if the individual levels are uncountable.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.DimensionGap

/-- A countable family of observations with open fibers gives a code when
eventual agreement on each observation suffices for convergence. -/
theorem hasCode_of_detects {X I D : Type} [TopologicalSpace X] [T1Space X]
    [Countable I] [Nonempty I] (z : I → X → D) (hop : ∀ i d, IsOpen {x | z i x = d})
    (h : ∀ (l : Filter X) (x : X), (∀ i, ∀ᶠ y in l, z i y = z i x) → l ≤ 𝓝 x) :
    HasCode X := by
  let : TopologicalSpace D := ⊥
  have : DiscreteTopology D := ⟨rfl⟩
  obtain ⟨e, he⟩ := exists_surjective_nat I
  let f (x : X) (n : ℕ) := z (e n) x
  refine ⟨D, inferInstance, inferInstance, f, IsInducing.isEmbedding ?_⟩
  apply isInducing_iff_nhds.mpr
  intro x
  apply le_antisymm
  · apply tendsto_iff_comap.mp
    apply tendsto_pi_nhds.mpr
    intro n
    rw [nhds_discrete D, tendsto_pure]
    exact (hop (e n) (f x n)).mem_nhds (show x ∈ {y | z (e n) y = f x n} from rfl)
  · apply h
    intro i
    obtain ⟨n, rfl⟩ := he i
    have ht : Tendsto f (comap f (𝓝 (f x))) (𝓝 (f x)) := tendsto_comap
    have hn := tendsto_pi_nhds.mp ht n
    rw [nhds_discrete D, tendsto_pure] at hn
    exact hn

open PiNat in
/-- In a coded space an open set is a countable union of clopen sets.
At stage `n` take the points whose first `n` symbols force membership. -/
theorem exists_gates {X : Type} [TopologicalSpace X] (hx : HasCode X)
    {U : Set X} (ho : IsOpen U) :
    ∃ G : ℕ → Set X, (∀ n, IsClopen (G n)) ∧ ∀ x, x ∈ U ↔ ∃ n, x ∈ G n := by
  obtain ⟨D, _, _, f, hf⟩ := hx
  let B (x : X) (n : ℕ) := f ⁻¹' cylinder (f x) n
  let G (n : ℕ) : Set X := {x | B x n ⊆ U}
  have hoB (x : X) (n : ℕ) : IsOpen (B x n) :=
    (isOpen_cylinder (fun _ ↦ D) (f x) n).preimage hf.continuous
  have hs (x : X) (n : ℕ) : x ∈ B x n := self_mem_cylinder _ _
  have heq {x y : X} {n : ℕ} (h : y ∈ B x n) : y ∈ G n ↔ x ∈ G n := by
    change (f ⁻¹' cylinder (f y) n ⊆ U) ↔ f ⁻¹' cylinder (f x) n ⊆ U
    rw [mem_cylinder_iff_eq.mp (show f y ∈ cylinder (f x) n from h)]
  refine ⟨G, fun n ↦ ⟨isOpen_compl_iff.mp ?_, ?_⟩, fun x ↦ ⟨?_, ?_⟩⟩
  · exact isOpen_iff_forall_mem_open.mpr fun x h ↦
      ⟨B x n, fun _ hy hz ↦ h ((heq hy).mp hz), hoB x n, hs x n⟩
  · exact isOpen_iff_forall_mem_open.mpr fun x h ↦
      ⟨B x n, fun _ hy ↦ (heq hy).mpr h, hoB x n, hs x n⟩
  · intro h
    obtain ⟨V, hV, rfl⟩ := hf.isInducing.isOpen_iff.mp ho
    obtain ⟨_, ⟨y, n, rfl⟩, hy, hsub⟩ :=
      (isTopologicalBasis_cylinders fun _ ↦ D).exists_subset_of_mem_open (mem_preimage.mp h) hV
    rw [← mem_cylinder_iff_eq.mp hy] at hsub
    exact ⟨n, preimage_mono hsub⟩
  · rintro ⟨n, hn⟩
    exact hn (hs x n)

end TopologyByExample.OpenProblems.DimensionGap

end
end _Consolidated_004

-- Source: DimensionGap/CubePieces.lean
section _Consolidated_005

/-!
# Coding pieces of the cube

On each coordinate, record the comparisons with a dense sequence of cuts that
the coordinate avoids. Among `k + 1` disjoint translates of the rationals, at
least one is missed by all `k` coordinates of any given point.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.DimensionGap

private theorem hasCode_avoiding {k : ℕ} (S : Set (Fin k → unitInterval))
    (D : Set ℝ) (hd : Dense D)
    (ha : ∀ x : S, ∀ i, (x.val i : ℝ) ∉ D) : HasCode S := by
  classical
  have : Nonempty D := hd.nonempty.to_subtype
  let c : ℕ → ℝ := Subtype.val ∘ denseSeq D
  have hc : Dense (range c) :=
    hd.denseRange_subtypeVal.comp (denseRange_denseSeq D) continuous_subtypeVal
  let f (x : S) (n : ℕ) (i : Fin k) := decide ((x.val i : ℝ) < c n)
  have hf : Continuous f := by
    refine continuous_pi fun n ↦ continuous_pi fun i ↦ continuous_iff_continuousAt.mpr fun x ↦ ?_
    have hi : Continuous (fun y : S ↦ (y.val i : ℝ)) :=
      continuous_subtypeVal.comp ((continuous_apply i).comp continuous_subtypeVal)
    have hne : (x.val i : ℝ) ≠ c n :=
      fun h ↦ ha x i (h.symm ▸ (denseSeq D n).property)
    rcases hne.lt_or_gt with h | h
    · apply (continuousAt_const (y := true)).congr
      filter_upwards [(isOpen_lt hi continuous_const).mem_nhds h] with y hy
      exact (decide_eq_true hy).symm
    · apply (continuousAt_const (y := false)).congr
      filter_upwards [(isOpen_lt continuous_const hi).mem_nhds h] with y hy
      exact (decide_eq_false (not_lt.mpr (le_of_lt hy))).symm
  refine ⟨Fin k → Bool, inferInstance, inferInstance, f, IsInducing.isEmbedding ?_⟩
  refine isInducing_iff_nhds.mpr fun x ↦ le_antisymm
    (tendsto_iff_comap.mp (hf.tendsto x)) ?_
  let L := comap f (𝓝 (f x))
  have ht : Tendsto f L (𝓝 (f x)) := tendsto_comap
  change Tendsto id L (𝓝 x)
  refine IsInducing.subtypeVal.tendsto_nhds_iff.mpr (tendsto_pi_nhds.mpr fun i ↦
    IsInducing.subtypeVal.tendsto_nhds_iff.mpr ?_)
  have he (n : ℕ) : ∀ᶠ y in L, f y n i = f x n i := by
    have h := tendsto_pi_nhds.mp (tendsto_pi_nhds.mp ht n) i
    rwa [nhds_discrete, tendsto_pure] at h
  refine tendsto_order.mpr ⟨fun a h ↦ ?_, fun a h ↦ ?_⟩
  · obtain ⟨_, ⟨n, rfl⟩, hl, hu⟩ := hc.exists_between h
    filter_upwards [he n] with y hy
    exact hl.trans_le (le_of_not_gt (of_decide_eq_false
      (hy.trans (decide_eq_false (not_lt.mpr hu.le)))))
  · obtain ⟨_, ⟨n, rfl⟩, hl, hu⟩ := hc.exists_between h
    filter_upwards [he n] with y hy
    exact lt_trans (of_decide_eq_true (hy.trans (decide_eq_true hl))) hu

/-- Each finite cube has a cover by one more coded piece than its dimension. -/
theorem cube_pieces (k : ℕ) : CodedCover (Fin k → unitInterval) (k + 1) := by
  let D (j : Fin (k + 1)) := range (fun q : ℚ ↦ (q : ℝ) + j.val * √2)
  have hd (j : Fin (k + 1)) : Dense (D j) := by
    have h : Function.Surjective (fun y : ℝ ↦ y + j.val * √2) :=
      fun y ↦ ⟨y - j.val * √2, sub_add_cancel ..⟩
    exact h.denseRange.comp Rat.denseRange_cast (continuous_id.add continuous_const)
  have hu {i j : Fin (k + 1)} {y : ℝ} (hi : y ∈ D i) (hj : y ∈ D j) : i = j := by
    obtain ⟨p, rfl⟩ := hi
    obtain ⟨q, h⟩ := hj
    by_contra hne
    have hn : (i.val : ℤ) - j.val ≠ 0 :=
      sub_ne_zero.mpr (by exact_mod_cast (show i.val ≠ j.val from mt Fin.ext hne))
    apply (irrational_sqrt_two.intCast_mul hn).ne_rat (q - p)
    rw [Int.cast_sub, Int.cast_natCast, Int.cast_natCast, sub_mul, Rat.cast_sub]
    exact sub_eq_sub_iff_add_eq_add.mpr (by rw [add_comm]; exact h.symm)
  let S (j : Fin (k + 1)) := {x : Fin k → unitInterval | ∀ i, (x i : ℝ) ∉ D j}
  refine ⟨S, fun x ↦ ?_, fun j ↦ hasCode_avoiding (S j) (D j) (hd j) (fun x ↦ x.property)⟩
  by_contra! h
  have hhit (j : Fin (k + 1)) : ∃ i, (x i : ℝ) ∈ D j := by
    by_contra! hmiss
    exact h j hmiss
  choose f hf using hhit
  apply Fintype.not_injective_of_card_lt f (by simp)
  intro i j hij
  exact hu (hf i) (by rw [hij]; exact hf j)

end TopologyByExample.OpenProblems.DimensionGap

end
end _Consolidated_005
