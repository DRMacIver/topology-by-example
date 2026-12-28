/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import TopologyByExample.Theorems.ClosureCovers
public import TopologyByExample.Theorems.MoreCompressions
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.OmegaResolvablePi
public import TopologyByExample.Theorems.Pracompactness
import TopologyByExample.Theorems.DomainTheoryCore

/-!
# A filtered partition of the interval

Partition the interval into dense sets indexed by pairs of naturals.
Refine by the unions containing cofinitely many sets from each of
cofinitely many rows. The resulting H-closed space has no countable
local π-base and is not selectively pseudocompact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.FilteredInterval

/-- A partition of the interval into countably many dense sets. -/
theorem exists_index : ∃ g : I → ℕ × ℕ, ∀ p, Dense (g ⁻¹' {p}) := by
  classical
  have : TDSpace I := tdSpace_of_t1Space
  have : CountablePiCharacter I := .of_first
  have hi : ¬ HasIsolatedPoint I := by
    rintro ⟨x, hx⟩
    exact dense_compl_singleton_iff_not_open.mp (dense_compl_singleton x) hx
  obtain ⟨D, hd, hp⟩ := OmegaResolvableSpace.of_countablePiCharacter hi
  refine ⟨fun x ↦ if h : ∃ p, x ∈ D (Nat.pairEquiv p) then h.choose else 0, fun p ↦ ?_⟩
  refine (hd (Nat.pairEquiv p)).mono fun x hx ↦ ?_
  have h : ∃ p, x ∈ D (Nat.pairEquiv p) := ⟨p, hx⟩
  simp only [mem_preimage, mem_singleton_iff, dite_eq_left h]
  exact Nat.pairEquiv.injective (by_contra fun hn ↦ disjoint_left.mp (hp hn) h.choose_spec hx)

/-- The unit interval with the refined topology. -/
@[ext]
structure Space where
  /-- The underlying point of the ordinary interval. -/
  val : I

/-- The index of the piece occupied by a point. -/
def idx (x : Space) := exists_index.choose x.val

/-- A set contains cofinitely many indices in every sufficiently late row. -/
def Large (A : Set (ℕ × ℕ)) : Prop := ∀ᶠ i in atTop, ∀ᶠ j in atTop, (i, j) ∈ A

theorem Large.inter {A B : Set (ℕ × ℕ)} (h : Large A) (k : Large B) :
    Large (A ∩ B) :=
  (h.and k).mono fun _ hi ↦ hi.1.and hi.2

/-- A basic open set restricts the ordinary coordinates and the index. -/
def patch (V : Set I) (A : Set (ℕ × ℕ)) := {x : Space | x.val ∈ V ∧ idx x ∈ A}

instance : TopologicalSpace Space where
  IsOpen U := ∀ x ∈ U, ∃ V : Set I, IsOpen V ∧ x.val ∈ V ∧
    ∃ A, Large A ∧ idx x ∈ A ∧ patch V A ⊆ U
  isOpen_univ := fun _ _ ↦ ⟨univ, isOpen_univ, mem_univ _, univ,
    Eventually.of_forall fun _ ↦ Eventually.of_forall fun _ ↦ trivial, mem_univ _, subset_univ _⟩
  isOpen_inter := by
    rintro U W hu hw x ⟨hx, hy⟩
    obtain ⟨A, ha, hxa, C, hc, hxc, hs⟩ := hu x hx
    obtain ⟨B, hb, hxb, D, hd, hxd, ht⟩ := hw x hy
    exact ⟨A ∩ B, ha.inter hb, ⟨hxa, hxb⟩, C ∩ D, hc.inter hd, ⟨hxc, hxd⟩,
      fun _ h ↦ ⟨hs ⟨h.1.1, h.2.1⟩, ht ⟨h.1.2, h.2.2⟩⟩⟩
  isOpen_sUnion S h := by
    intro x hx
    obtain ⟨U, hu, hxu⟩ := mem_sUnion.mp hx
    obtain ⟨A, ha, hxa, B, hb, hxb, hs⟩ := h U hu x hxu
    exact ⟨A, ha, hxa, B, hb, hxb, hs.trans (subset_sUnion_of_mem hu)⟩

theorem isOpen_patch {V : Set I} (ho : IsOpen V) {A : Set (ℕ × ℕ)} (h : Large A) :
    IsOpen (patch V A) := fun _ hx ↦ ⟨V, ho, hx.1, A, h, hx.2, Subset.rfl⟩

theorem isOpen_preimage {A : Set (ℕ × ℕ)} (h : Large A) : IsOpen (idx ⁻¹' A) :=
  fun _ hx ↦ ⟨univ, isOpen_univ, mem_univ _, A, h, hx, fun _ hy ↦ hy.2⟩

theorem continuous_val : Continuous Space.val :=
  continuous_def.mpr fun V ho _ hx ↦ ⟨V, ho, hx, univ,
    Eventually.of_forall fun _ ↦ Eventually.of_forall fun _ ↦ trivial, mem_univ _, fun _ h ↦ h.1⟩

instance : T2Space Space :=
  .of_injective_continuous (fun _ _ h ↦ Space.ext h) continuous_val

instance : Nontrivial Space :=
  ⟨⟨0⟩, ⟨1⟩, fun h ↦ zero_ne_one (congrArg Space.val h)⟩

theorem separableCompression : SeparableCompression Space :=
  .of_injection continuous_val (fun _ _ h ↦ Space.ext h)

theorem hit {V : Set I} (ho : IsOpen V) (hn : V.Nonempty) {A : Set (ℕ × ℕ)}
    (h : Large A) (n : ℕ) : ∃ y ∈ patch V A, n < (idx y).1 := by
  obtain ⟨i, hi, hn'⟩ := (h.and (eventually_gt_atTop n)).exists
  obtain ⟨j, hj⟩ := hi.exists
  obtain ⟨x, hx, hx'⟩ := (exists_index.choose_spec (i, j)).inter_open_nonempty V ho hn
  have he : idx ⟨x⟩ = (i, j) := hx'
  exact ⟨⟨x⟩, ⟨hx, he.symm ▸ hj⟩, he.symm ▸ hn'⟩

theorem hClosed : HClosedSpace Space := by
  refine ⟨inferInstance, fun C ho hc ↦ ?_⟩
  have hh (x : I) : ∃ U ∈ C, (⟨x⟩ : Space) ∈ U :=
    mem_sUnion.mp (hc.symm ▸ mem_univ _)
  choose U hU hx using hh
  choose V hv hm A ha _ hs using fun x ↦ ho _ (hU x) _ (hx x)
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover V hv
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hm x⟩)
  refine ⟨U '' t, image_subset_iff.mpr fun x _ ↦ hU x, t.finite_toSet.image U, fun y ↦ ?_⟩
  obtain ⟨x, hx, hy⟩ := mem_iUnion₂.mp (ht (mem_univ y.val))
  refine ⟨U x, mem_image_of_mem _ hx, mem_closure_iff.mpr fun W hw hyw ↦ ?_⟩
  obtain ⟨B, hb, hyb, D, hd, -, hB⟩ := hw y hyw
  obtain ⟨z, hz, _⟩ := hit (hb.inter (hv x)) ⟨y.val, hyb, hy⟩ (hd.inter (ha x)) 0
  exact ⟨z, hB ⟨hz.1.1, hz.2.1⟩, hs x ⟨hz.1.2, hz.2.2⟩⟩

private theorem large_avoid {u : ℕ → Space} (h : ∀ n, n < (idx (u n)).1) :
    Large (range (idx ∘ u))ᶜ := by
  refine Eventually.of_forall fun i ↦ ?_
  have hf : ∀ᶠ j in atTop, ∀ n ∈ Iic i, (idx (u n)).2 < j :=
    (finite_Iic i).eventually_all.mpr fun _ _ ↦ eventually_gt_atTop _
  refine hf.mono fun j hj ↦ ?_
  rintro ⟨n, he⟩
  change idx (u n) = (i, j) at he
  have hn := h n
  rw [he] at hn
  have hk := hj n (le_of_lt hn)
  rw [he] at hk
  exact lt_irrefl j hk

theorem not_selectivelyPseudocompact : ¬ SelectivelyPseudocompactSpace Space := by
  intro h
  let U (n : ℕ) := idx ⁻¹' {p | n < p.1}
  have ht (n) : Large {p | n < p.1} :=
    (eventually_gt_atTop n).mono fun _ h ↦ Eventually.of_forall fun _ ↦ h
  have ho (n) : IsOpen (U n) := isOpen_preimage (ht n)
  have hn (n) : (U n).Nonempty := by
    obtain ⟨x, hx, -⟩ := hit isOpen_univ univ_nonempty (ht n) 0
    exact ⟨x, hx.2⟩
  obtain ⟨u, hu, x, hx⟩ := h U ho hn
  have hl : Large (insert (idx x) (range (idx ∘ u))ᶜ) :=
    (large_avoid (u := u) hu).mono fun _ h ↦ h.mono fun _ he ↦ Or.inr he
  have hf := mapClusterPt_iff_frequently.mp hx _
    ((isOpen_preimage hl).mem_nhds (show x ∈ _ from mem_insert _ _))
  obtain ⟨n, he, hn⟩ := (hf.and_eventually (eventually_gt_atTop (idx x).1)).exists
  have heq : idx (u n) = idx x := he.resolve_right fun hh ↦ hh (mem_range_self n)
  have hn' : n < (idx (u n)).1 := hu n
  rw [heq] at hn'
  exact hn.not_ge hn'.le

theorem not_countablePiCharacter : ¬ CountablePiCharacter Space := by
  intro h
  let x : Space := ⟨0⟩
  obtain ⟨B, ⟨hb, hs⟩, hc⟩ := h.out x
  obtain ⟨V, hv, _⟩ := hs _ isOpen_univ (mem_univ _)
  obtain ⟨U, rfl⟩ := hc.exists_eq_range ⟨V, hv⟩
  have hh (n : ℕ) : ∃ y ∈ U n, n < (idx y).1 ∧ idx y ≠ idx x := by
    obtain ⟨ho, y, hy⟩ := hb _ (mem_range_self n)
    obtain ⟨A, ha, hya, D, hd, -, ht⟩ := ho y hy
    obtain ⟨z, hz, h'⟩ := hit ha ⟨_, hya⟩ hd (max n (idx x).1)
    exact ⟨z, ht hz, (le_max_left _ _).trans_lt h', fun e ↦
      ((le_max_right _ _).trans_lt h').ne (congrArg Prod.fst e.symm)⟩
  choose u hu hn he using hh
  have hx : x ∈ idx ⁻¹' (range (idx ∘ u))ᶜ := fun ⟨n, e⟩ ↦ he n e
  obtain ⟨_, ⟨n, rfl⟩, ht⟩ := hs _ (isOpen_preimage (large_avoid hn)) hx
  exact ht (hu n) (mem_range_self n)

private theorem finite_overlap {K : Set Space} (hk : IsCompact K)
    {T : Set (ℕ × ℕ)} (ht : Large Tᶜ) : (idx '' K ∩ T).Finite := by
  let U (p : ℕ × ℕ) := idx ⁻¹' insert p Tᶜ
  have ho (p) : IsOpen (U p) :=
    isOpen_preimage (ht.mono fun _ hi ↦ hi.mono fun _ hj ↦ Or.inr hj)
  obtain ⟨t, hs⟩ := hk.elim_finite_subcover U ho
    (fun x _ ↦ mem_iUnion.mpr ⟨idx x, mem_insert _ _⟩)
  refine t.finite_toSet.subset ?_
  rintro _ ⟨⟨x, hx, rfl⟩, hm⟩
  obtain ⟨p, hp, hy⟩ := mem_iUnion₂.mp (hs hx)
  exact ((hy.resolve_right (not_not.mpr hm)) : idx x = p).symm ▸ hp

/-- Every compact subspace meets only finitely many pieces of the partition. -/
theorem finite_indices {K : Set Space} (hk : IsCompact K) : (idx '' K).Finite := by
  classical
  let S := idx '' K
  have hh (i : ℕ) : ∃ j, i ∈ Prod.fst '' S → (i, j) ∈ S := by
    by_cases he : i ∈ Prod.fst '' S
    · obtain ⟨⟨i, j⟩, hi, rfl⟩ := he
      exact ⟨j, fun _ ↦ hi⟩
    exact ⟨0, fun hi ↦ (he hi).elim⟩
  choose f hf using hh
  have hg : Large (range fun i ↦ (i, f i))ᶜ := by
    refine Eventually.of_forall fun i ↦ (eventually_gt_atTop (f i)).mono ?_
    rintro j hj ⟨k, e⟩
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj e
    exact lt_irrefl _ hj
  have hrow : (Prod.fst '' S).Finite := by
    refine ((finite_overlap hk hg).image Prod.fst).subset ?_
    exact fun i hi ↦ ⟨(i, f i), ⟨hf i hi, mem_range_self i⟩, rfl⟩
  have hl : Large (Prod.fst ⁻¹' (Prod.fst '' S))ᶜ := by
    obtain ⟨m, hm⟩ := hrow.bddAbove
    exact (eventually_gt_atTop m).mono fun i hi ↦ Eventually.of_forall fun _ h ↦ hi.not_ge (hm h)
  exact (finite_overlap hk hl).subset (fun _ hx ↦ ⟨hx, mem_image_of_mem _ hx⟩)

private theorem large_compl {T : Set (ℕ × ℕ)} (ht : T.Finite) : Large Tᶜ := by
  obtain ⟨m, hm⟩ := (ht.image Prod.fst).bddAbove
  exact (eventually_gt_atTop m).mono fun i hi ↦ Eventually.of_forall fun _ h ↦
    hi.not_ge (hm (mem_image_of_mem _ h))

theorem countableKNetwork : CountableKNetwork Space := by
  let B (p : Set I × (ℕ × ℕ)) := patch p.1 {p.2}
  refine ⟨⟨_, ((countable_countableBasis I).prod (countable_univ (α := ℕ × ℕ))).image B,
    fun K hk U hu hku ↦ ?_⟩⟩
  have hf := finite_indices hk
  have hh (x : K) : ∃ V ∈ countableBasis I, x.val.val ∈ V ∧ patch V {idx x.val} ⊆ U := by
    obtain ⟨A, ha, hx, D, _, hd, hs⟩ := hu _ (hku x.property)
    obtain ⟨V, hv, hV, ht⟩ := (isBasis_countableBasis I).exists_subset_of_mem_open hx ha
    exact ⟨V, hv, hV, fun _ h ↦ hs ⟨ht h.1, (singleton_subset_iff.mpr hd) h.2⟩⟩
  choose V hv hx hs using hh
  let W (x : K) := patch (V x) (insert (idx x.val) (idx '' K)ᶜ)
  have hw (x : K) : IsOpen (W x) :=
    isOpen_patch (isOpen_of_mem_countableBasis (hv x))
      ((large_compl hf).mono fun _ h ↦ h.mono fun _ h' ↦ Or.inr h')
  obtain ⟨t, ht⟩ := hk.elim_finite_subcover W hw
    (fun x h ↦ mem_iUnion.mpr ⟨⟨x, h⟩, hx _, mem_insert _ _⟩)
  let C (x : K) := patch (V x) {idx x.val}
  refine ⟨C '' t, ?_, t.finite_toSet.image _, ?_, ?_⟩
  · rintro _ ⟨x, _, rfl⟩
    exact ⟨(V x, idx x.val), ⟨hv x, mem_univ _⟩, rfl⟩
  · intro y hy
    obtain ⟨x, hm, hn⟩ := mem_iUnion₂.mp (ht hy)
    exact mem_sUnion.mpr ⟨_, mem_image_of_mem _ hm, hn.1,
      hn.2.resolve_right fun h ↦ h (mem_image_of_mem _ hy)⟩
  rintro y ⟨_, ⟨x, -, rfl⟩, hy⟩
  exact hs x hy

theorem not_sequential : ¬ SequentialSpace Space := by
  intro h
  let x : Space := ⟨0⟩
  let S := idx ⁻¹' ({idx x} : Set (ℕ × ℕ))ᶜ
  have hc : IsSeqClosed S := by
    intro u p hu hp
    have hf : (range (idx ∘ u)).Finite := (finite_indices hp.isCompact_insert_range).subset
      (by rintro _ ⟨n, rfl⟩; exact ⟨_, Or.inr (mem_range_self n), rfl⟩)
    by_contra he
    have hx : idx p = idx x := not_not.mp he
    have hm : p ∈ idx ⁻¹' (range (idx ∘ u))ᶜ := by
      rintro ⟨n, hn⟩
      exact hu n (hn.trans hx)
    obtain ⟨n, hn⟩ := (hp.eventually ((isOpen_preimage (large_compl hf)).mem_nhds hm)).exists
    exact hn (mem_range_self n)
  have ho := (h.isClosed_of_seq _ hc).isOpen_compl
  obtain ⟨V, hv, hx, A, ha, -, hs⟩ := ho x (by exact fun hx ↦ hx rfl)
  obtain ⟨y, hy, hlt⟩ := hit hv ⟨_, hx⟩ ha (idx x).1
  exact hs hy (fun he ↦ hlt.ne (congrArg Prod.fst (Eq.symm he)))

end TopologyByExample.FilteredInterval
