/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import TopologyByExample.Theorems.ClosureCovers
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.MoreCompressions
public import TopologyByExample.Theorems.OmegaResolvablePi

/-!
# A marked interval without countable metacompactness

Partition a countable dense subset of the unit interval into countably
many dense sets. Add an open set for each part by adjoining the whole
complement of the partitioned set. This preserves H-closedness and
second countability, but the resulting cover has no point-finite open
refinement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.MarkedInterval

theorem exists_parts :
    ∃ Q : ℕ → Set I, (∀ i, (Q i).Countable) ∧ (∀ i, Dense (Q i)) ∧
      Pairwise (fun i j ↦ Disjoint (Q i) (Q j)) := by
  have : TDSpace I := tdSpace_of_t1Space
  have : CountablePiCharacter I := .of_first
  have hi : ¬ HasIsolatedPoint I := by
    rintro ⟨x, hx⟩
    exact dense_compl_singleton_iff_not_open.mp (dense_compl_singleton x) hx
  obtain ⟨D, hd, hp⟩ := OmegaResolvableSpace.of_countablePiCharacter hi
  choose Q hc hs ht using fun n ↦ exists_countable_dense_subset (D n)
  refine ⟨Q, hc, fun n x ↦ ?_, fun i j he ↦ (hp he).mono (hs i) (hs j)⟩
  exact closure_minimal (ht n) isClosed_closure (hd n x)

/-- The countable dense sets carrying individual markers. -/
def Q : ℕ → Set I := exists_parts.choose

theorem dense_Q (n : ℕ) : Dense (Q n) := exists_parts.choose_spec.2.1 n

private theorem same_index {i j : ℕ} {x : I} (hi : x ∈ Q i) (hj : x ∈ Q j) : i = j :=
  by_contra fun he ↦ disjoint_left.mp (exists_parts.choose_spec.2.2 he) hi hj

/-- The points carrying every marker. -/
def core : Set I := (⋃ n, Q n)ᶜ

theorem countable_exception : (⋃ n, Q n).Countable :=
  countable_iUnion exists_parts.choose_spec.1

theorem dense_core : Dense core := by
  refine (dense_biInter_of_isOpen (f := fun x : I ↦ ({x} : Set I)ᶜ)
    (fun _ _ ↦ isClosed_singleton.isOpen_compl) countable_exception
    (fun x _ ↦ dense_compl_singleton x)).mono ?_
  exact fun x hx h ↦ mem_iInter₂.mp hx x h rfl

/-- The unit interval with marker tests. -/
@[ext]
structure Space where
  /-- The underlying point of the interval. -/
  val : I

/-- A point can only be approximated by points carrying all its markers. -/
def leaf (x : I) : Set I := {y | ∀ n, y ∈ Q n → x ∈ Q n}

private theorem core_subset (x : I) : core ⊆ leaf x :=
  fun _ h n hn ↦ (h (mem_iUnion.mpr ⟨n, hn⟩)).elim

private theorem leaf_eq {x : I} {n : ℕ} (hx : x ∈ Q n) : leaf x = core ∪ Q n := by
  refine Subset.antisymm (fun y hy ↦ ?_) (union_subset (core_subset x) ?_)
  · by_cases h : y ∈ core
    · exact .inl h
    obtain ⟨i, hi⟩ := mem_iUnion.mp (not_not.mp h)
    exact .inr (same_index (hy i hi) hx ▸ hi)
  exact fun y hy i hi ↦ same_index hy hi ▸ hx

instance : TopologicalSpace Space where
  IsOpen U := ∀ x ∈ U, ∃ V : Set I, IsOpen V ∧ x.val ∈ V ∧
    Space.val ⁻¹' (V ∩ leaf x.val) ⊆ U
  isOpen_univ := fun _ _ ↦ ⟨univ, isOpen_univ, mem_univ _, subset_univ _⟩
  isOpen_inter := by
    rintro U W hu hw x ⟨hx, hy⟩
    obtain ⟨A, ha, hxa, hs⟩ := hu x hx
    obtain ⟨B, hb, hxb, ht⟩ := hw x hy
    exact ⟨A ∩ B, ha.inter hb, ⟨hxa, hxb⟩, fun _ h ↦
      ⟨hs ⟨h.1.1, h.2⟩, ht ⟨h.1.2, h.2⟩⟩⟩
  isOpen_sUnion S h := by
    intro x hx
    obtain ⟨U, hu, hxu⟩ := mem_sUnion.mp hx
    obtain ⟨A, ha, hxa, hs⟩ := h U hu x hxu
    exact ⟨A, ha, hxa, hs.trans (subset_sUnion_of_mem hu)⟩

theorem continuous_val : Continuous Space.val :=
  continuous_def.mpr fun V ho _ hx ↦ ⟨V, ho, hx, fun _ h ↦ h.1⟩

instance : T2Space Space :=
  .of_injective_continuous (fun _ _ h ↦ Space.ext h) continuous_val

instance : Nontrivial Space :=
  ⟨⟨0⟩, ⟨1⟩, fun h ↦ zero_ne_one (congrArg Space.val h)⟩

theorem separableCompression : SeparableCompression Space :=
  .of_injection continuous_val (fun _ _ h ↦ Space.ext h)

private theorem open_leaf (x : I) : IsOpen (Space.val ⁻¹' leaf x) :=
  fun _ h ↦ ⟨univ, isOpen_univ, mem_univ _, fun _ hy n hn ↦ h n (hy.2 n hn)⟩

theorem secondCountable : SecondCountableTopology Space := by
  have hc : (range leaf).Countable := by
    refine ((countable_range fun i ↦ core ∪ Q i).insert core).mono ?_
    rintro _ ⟨x, rfl⟩
    by_cases h : x ∈ core
    · left
      exact Subset.antisymm (fun _ hy hy' ↦ h (mem_iUnion.mpr <| by
        obtain ⟨n, hn⟩ := mem_iUnion.mp hy'
        exact ⟨n, hy n hn⟩)) (core_subset x)
    obtain ⟨n, hn⟩ := mem_iUnion.mp (not_not.mp h)
    exact Or.inr ⟨n, (leaf_eq hn).symm⟩
  let B (p : Set I × Set I) := Space.val ⁻¹' (p.1 ∩ p.2)
  refine IsTopologicalBasis.secondCountableTopology ?_
    (((countable_countableBasis I).prod hc).image B)
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · rintro _ ⟨⟨V, _⟩, ⟨hv, x, rfl⟩, rfl⟩
    exact ((isOpen_of_mem_countableBasis hv).preimage continuous_val).inter (open_leaf x)
  intro x U hx hu
  obtain ⟨V, hv, hxv, hs⟩ := hu x hx
  obtain ⟨A, ha, hxa, ht⟩ := (isBasis_countableBasis I).exists_subset_of_mem_open hxv hv
  exact ⟨_, ⟨(A, leaf x.val), ⟨ha, mem_range_self _⟩, rfl⟩, ⟨hxa, fun _ h ↦ h⟩,
    fun _ h ↦ hs ⟨ht h.1, h.2⟩⟩

theorem hClosed : HClosedSpace Space := by
  refine ⟨inferInstance, fun C ho hc ↦ ?_⟩
  have hh (x : I) : ∃ U ∈ C, (⟨x⟩ : Space) ∈ U :=
    mem_sUnion.mp (hc.symm ▸ mem_univ _)
  choose U hU hx using hh
  choose V hv hm hs using fun x ↦ ho _ (hU x) _ (hx x)
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover V hv
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hm x⟩)
  refine ⟨U '' t, image_subset_iff.mpr fun x _ ↦ hU x, t.finite_toSet.image U, fun y ↦ ?_⟩
  obtain ⟨x, hx, hy⟩ := mem_iUnion₂.mp (ht (mem_univ y.val))
  refine ⟨U x, mem_image_of_mem _ hx, mem_closure_iff.mpr fun W hw hyw ↦ ?_⟩
  obtain ⟨A, ha, hya, hA⟩ := hw y hyw
  obtain ⟨z, hz, hz'⟩ := dense_core.inter_open_nonempty _
    (ha.inter (hv x)) ⟨y.val, hya, hy⟩
  exact ⟨⟨z⟩, hA ⟨hz.1, core_subset _ hz'⟩, hs x ⟨hz.2, core_subset _ hz'⟩⟩

theorem not_countablyMetacompact : ¬ CountablyMetacompactSpace Space := by
  intro h
  let U (i : ℕ) := Space.val ⁻¹' (core ∪ Q i)
  have ho : ∀ A ∈ range U, IsOpen A := by
    rintro _ ⟨n, rfl⟩
    obtain ⟨x, hx⟩ := (dense_Q n).nonempty
    simpa only [leaf_eq hx] using open_leaf x
  have hc : ⋃₀ range U = univ := by
    refine eq_univ_of_forall fun x ↦ mem_sUnion.mpr ?_
    by_cases hx : x.val ∈ core
    · exact ⟨_, mem_range_self 0, Or.inl hx⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp (not_not.mp hx)
    exact ⟨_, mem_range_self n, Or.inr hn⟩
  obtain ⟨C, hc', hcov, hfin, hr⟩ := h.pointFinite_refinement _ (countable_range U) ho hc
  have hh (x : I) : ∃ A : C, (⟨x⟩ : Space) ∈ A.val := by
    obtain ⟨A, ha, hx⟩ := mem_sUnion.mp (hcov.symm ▸ mem_univ (⟨x⟩ : Space))
    exact ⟨⟨A, ha⟩, hx⟩
  choose A ha using hh
  choose V hv hx hs using fun x ↦ hc' _ (A x).property _ (ha x)
  let W (n : ℕ) := ⋃ x ∈ Q n, V x
  have hw (n) : IsOpen (W n) := isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ hv _
  have hd (n) : Dense (W n) :=
    (dense_Q n).mono fun x h ↦ mem_iUnion₂.mpr ⟨x, h, hx x⟩
  obtain ⟨z, hz, hz'⟩ := (Dense.inter_of_Gδ countable_exception.isGδ_compl
    (IsGδ.iInter fun n ↦ (hw n).isGδ) dense_core (dense_iInter_of_isOpen hw hd)).nonempty
  choose x hm hvz using fun n ↦ mem_iUnion₂.mp (mem_iInter.mp hz' n)
  have hinj : Function.Injective (A ∘ x) := by
    intro i j he
    obtain ⟨_, ⟨k, rfl⟩, hk⟩ := hr _ (A (x i)).property
    have heq (n : ℕ) (e : A (x n) = A (x i)) : n = k := by
      have hy := ha (x n)
      rw [e] at hy
      exact same_index (hm n) ((hk hy).resolve_left fun hn ↦ hn (mem_iUnion.mpr ⟨n, hm n⟩))
    exact (heq i rfl).trans (heq j he.symm).symm
  exact (infinite_range_of_injective hinj) ((hfin ⟨z⟩).subset (by
    rintro _ ⟨n, rfl⟩
    exact hs (x n) ⟨hvz n, core_subset _ hz⟩))

private theorem dense_transversal :
    ∃ a : ℕ → I, (∀ n, a n ∈ Q n) ∧
      ∀ V : Set I, IsOpen V → V.Nonempty → ∃ n, a (n + 1) ∈ V := by
  let C := {U ∈ countableBasis I | U.Nonempty}
  have hc : C.Countable := (countable_countableBasis I).mono fun _ h ↦ h.1
  have hb := isBasis_countableBasis I
  obtain ⟨V, hv, hp, _⟩ := hb.exists_subset_of_mem_open (mem_univ (0 : I)) isOpen_univ
  obtain ⟨B, he⟩ := hc.exists_eq_range ⟨V, hv, _, hp⟩
  have hm (n) : B n ∈ C := he.symm ▸ mem_range_self n
  choose b hs hq using fun n ↦ (dense_Q (n + 1)).inter_open_nonempty _
    (hb.isOpen (hm n).1) (hm n).2
  obtain ⟨p, h⟩ := (dense_Q 0).nonempty
  let a : ℕ → I
    | 0 => p
    | n + 1 => b n
  refine ⟨a, ?_, ?_⟩
  · rintro (_ | n)
    · exact h
    exact hq n
  rintro W hw ⟨x, hx⟩
  obtain ⟨A, ha, hxa, ht⟩ := hb.exists_subset_of_mem_open hx hw
  obtain ⟨n, rfl⟩ := (he ▸ (show A ∈ C from ⟨ha, x, hxa⟩) : A ∈ range B)
  exact ⟨n, ht (hs n)⟩

theorem not_collectionwiseHausdorff : ¬ CollectionwiseHausdorffSpace Space := by
  intro h
  obtain ⟨a, ha, hd⟩ := dense_transversal
  let b (n : ℕ) : Space := ⟨a n⟩
  have hc : IsClosed (range b) := by
    refine isOpen_compl_iff.mp ?_
    intro x hx
    by_cases he : x.val ∈ core
    · refine ⟨univ, isOpen_univ, mem_univ _, ?_⟩
      rintro _ hy ⟨n, rfl⟩
      exact he (mem_iUnion.mpr ⟨n, hy.2 n (ha n)⟩)
    obtain ⟨n, hn⟩ := mem_iUnion.mp (not_not.mp he)
    refine ⟨{a n}ᶜ, isClosed_singleton.isOpen_compl, fun e ↦ hx ⟨n, Space.ext (Eq.symm e)⟩, ?_⟩
    rintro _ hy ⟨m, rfl⟩
    exact hy.1 (same_index (hy.2 m (ha m)) hn ▸ rfl)
  have hdis : IsDiscrete (range b) := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
    rintro _ ⟨n, rfl⟩
    refine ⟨_, open_leaf (a n), Subset.antisymm ?_ ?_⟩
    · rintro _ ⟨hy, m, rfl⟩
      exact congrArg b (same_index (hy m (ha m)) (ha n))
    exact singleton_subset_iff.mpr ⟨fun _ h ↦ h, mem_range_self _⟩
  obtain ⟨U, ho, hu, hp⟩ := h.expand _ hc hdis
  let d (n : ℕ) : range b := ⟨_, mem_range_self n⟩
  obtain ⟨V, hv, hV, hs⟩ := ho (d 0) _ (hu _)
  obtain ⟨n, hn⟩ := hd _ hv ⟨a 0, hV⟩
  obtain ⟨W, hw, hW, ht⟩ := ho (d (n + 1)) _ (hu _)
  obtain ⟨x, hx, hc⟩ := dense_core.inter_open_nonempty _
    (hv.inter hw) ⟨a (n + 1), hn, hW⟩
  have he : d 0 ≠ d (n + 1) := by
    intro e
    have heq : a 0 = a (n + 1) := congrArg (fun y ↦ y.val.val) e
    exact Nat.zero_ne_add_one n (same_index (ha 0) (heq.symm ▸ ha (n + 1)))
  exact disjoint_left.mp (hp he) (hs (show (⟨x⟩ : Space) ∈ _ from
    ⟨hx.1, core_subset _ hc⟩)) (ht ⟨hx.2, core_subset _ hc⟩)

end TopologyByExample.MarkedInterval
