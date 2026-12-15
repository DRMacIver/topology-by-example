/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
import Mathlib.Order.Prod.Lex.Basic
import Mathlib.SetTheory.Cardinal.Regular
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.EngelkingIntegration
import TopologyByExample.Theorems.Metacompactness

/-!
# A linearly ordered P-space with no point-finite refinement

Take the lexicographic sum of integer blocks indexed by the ordinals below
ω₂. Delete the negative integers in precisely those blocks whose index has
uncountable cofinality. Only the first points of these blocks can be
nonisolated. A countable intersection of their neighbourhoods still covers
a left-hand tail, giving a P-space.

Cover this space by bounded initial segments. A point-finite refinement
would assign to each block index i an upper bound g(i) on the indices
reached by sets containing its zero. Take an increasing ω₁-sequence of
indices, each beyond all earlier bounds. At its supremum a, any open set
containing the first point of the block must contain some earlier zero,
contradicting the bound at that zero.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Cardinal Order

namespace TopologyByExample.OpenProblems.Solutions.OrderedBlocks

open FrontierMined

private abbrev J : Type := (aleph 1).ord.ToType
private abbrev K : Type := (succ (aleph 1)).ord.ToType

private theorem small_bound {A B : Type} [LinearOrder B] (h : #A < Order.cof B)
    (f : A → B) : ∃ b, ∀ a, f a < b := by
  have hn : ¬IsCofinal (range f) := fun hc ↦
    h.not_ge ((Order.cof_le hc).trans mk_range_le)
  obtain ⟨b, hb⟩ := not_isCofinal_iff.mp hn
  exact ⟨b, fun a ↦ hb _ (mem_range_self a)⟩

private theorem bound_J (f : ℕ → J) : ∃ j, ∀ n, f n < j := by
  refine small_bound ?_ f
  rw [mk_nat, Ordinal.cof_toType, isRegular_aleph_one.cof_ord]
  exact aleph0_lt_aleph_one

private theorem bound_K {A : Type} (ha : #A ≤ #J) (f : A → K) :
    ∃ b, ∀ a, f a < b := by
  refine small_bound (ha.trans_lt ?_) f
  rw [mk_ord_toType, Ordinal.cof_toType, (isRegular_succ (aleph0_le_aleph 1)).cof_ord]
  exact lt_succ _

private def Good (a : K) : Prop := (∃ b, b < a) ∧
  ∀ f : ℕ → K, (∀ n, f n < a) → ∃ b < a, ∀ n, f n < b

private theorem limit (g : K → K) :
    ∃ a, Good a ∧ ∀ b < a, ∃ i < a, b < i ∧ g i < a := by
  classical
  have hJ : Nonempty J := by
    apply mk_ne_zero_iff.mp
    rw [mk_ord_toType]
    exact (aleph_pos _).ne'
  obtain ⟨j₀⟩ := hJ
  let step (j : J) (F : ∀ i, i < j → K) : K :=
    (bound_K (mk_subtype_le (· < j)) (fun i ↦ max (F i i.property) (g (F i i.property)))).choose
  let f := wellFounded_lt.fix (C := fun _ : J ↦ K) step
  have inc (i j : J) (h : i < j) : max (f i) (g (f i)) < f j := by
    rw [show f j = step j (fun k _ ↦ f k) from wellFounded_lt.fix_eq step j]
    exact (bound_K (mk_subtype_le (· < j)) (fun k ↦ max (f k) (g (f k)))).choose_spec ⟨i,h⟩
  let S := upperBounds (range f)
  have hs : S.Nonempty := by
    obtain ⟨b, hb⟩ := bound_K le_rfl f
    exact ⟨b, by rintro _ ⟨j, rfl⟩; exact (hb j).le⟩
  let a := wellFounded_lt.min S hs
  have ha : a ∈ S := wellFounded_lt.min_mem S hs
  have gt (i) : max (f i) (g (f i)) < a := by
    obtain ⟨j, hj⟩ := bound_J (fun _ ↦ i)
    exact (inc i j (hj 0)).trans_le (ha (mem_range_self _))
  have co (b) (hb : b < a) : ∃ i, b < f i := by
    by_contra! h
    exact wellFounded_lt.not_lt_min S (by rintro _ ⟨j, rfl⟩; exact h j) hb
  refine ⟨a, ⟨⟨_, gt j₀⟩, ?_⟩, ?_⟩
  · intro u hu
    choose i hi using fun n ↦ co _ (hu n)
    obtain ⟨j, hj⟩ := bound_J i
    exact ⟨f j, (le_max_left _ _).trans_lt (gt j),
      fun n ↦ (hi n).trans ((le_max_left _ _).trans_lt (inc _ _ (hj n)))⟩
  · intro b hb
    obtain ⟨j, hj⟩ := co _ hb
    exact ⟨f j, (le_max_left _ _).trans_lt (gt j), hj, (le_max_right _ _).trans_lt (gt j)⟩


private abbrev X := {p : K ×ₗ ℤ // Good (ofLex p).1 → 0 ≤ (ofLex p).2}

private noncomputable instance : TopologicalSpace X := Preorder.topology X
private instance : OrderTopology X := ⟨rfl⟩

private def idx (x : X) := (ofLex x.val).1
private def num (x : X) := (ofLex x.val).2
private def zero (a : K) : X := ⟨toLex (a, 0), fun _ ↦ le_rfl⟩

private theorem lt {x y : X} : x < y ↔ idx x < idx y ∨ idx x = idx y ∧ num x < num y :=
  Prod.Lex.lt_iff

private theorem idx_mono : Monotone idx := by
  intro x y h
  rcases h.eq_or_lt with rfl | h
  · exact le_rfl
  exact (lt.mp h).elim LT.lt.le fun e ↦ e.1.le

private theorem le_of_idx {x y : X} (h : idx x = idx y) (k : num x ≤ num y) : x ≤ y :=
  Prod.Lex.le_iff.mpr (.inr ⟨h, k⟩)

private theorem left (x : X) :
    (∃ y, y < x) ∧ ∀ f : ℕ → X, (∀ n, f n < x) → ∃ y < x, ∀ n, f n ≤ y := by
  by_cases hx : Good (idx x) ∧ num x = 0
  · obtain ⟨a, ha⟩ := hx.1.1
    refine ⟨⟨zero a, lt.mpr (.inl ha)⟩, fun f hf ↦ ?_⟩
    have hh (n) : idx (f n) < idx x := by
      rcases lt.mp (hf n) with h | ⟨e,h⟩
      · exact h
      have hp : 0 ≤ num (f n) := (f n).property (show Good (idx (f n)) from e.symm ▸ hx.1)
      exact (h.not_ge (hx.2.le.trans hp)).elim
    obtain ⟨b, hb, h⟩ := hx.1.2 _ hh
    exact ⟨zero b, lt.mpr (.inl hb), fun n ↦ (lt.mpr (.inl (h n))).le⟩
  · have hprev : Good (idx x) → 0 ≤ num x - 1 := by
      intro h
      have : 0 ≤ num x := x.property h
      have : num x ≠ 0 := fun e ↦ hx ⟨h, e⟩
      omega
    let y : X := ⟨toLex (idx x, num x - 1), hprev⟩
    have hy : y < x := lt.mpr (.inr ⟨rfl, sub_one_lt _⟩)
    refine ⟨⟨_, hy⟩, fun f hf ↦ ⟨y, hy, fun n ↦ ?_⟩⟩
    rcases lt.mp (hf n) with h | ⟨e,h⟩
    · exact ((lt (x := f n) (y := y)).mpr (.inl h)).le
    · exact le_of_idx e (show num (f n) ≤ num x - 1 by omega)

private theorem tail {x y : X} (h : y < x) : Ioc y x ∈ 𝓝 x := by
  let z : X := ⟨toLex (idx x, num x + 1), fun h ↦
    (show 0 ≤ num x from x.property h).trans (le_add_of_nonneg_right zero_le_one)⟩
  have hz : x < z := lt.mpr (.inr ⟨rfl, lt_add_one _⟩)
  refine Filter.mem_of_superset (Ioo_mem_nhds h hz) fun w hw ↦ ⟨hw.1, ?_⟩
  rcases lt.mp hw.2 with h | ⟨e,h⟩
  · exact ((lt (x := w) (y := x)).mpr (.inl h)).le
  · change num w < num x + 1 at h
    exact le_of_idx e (by omega)

private instance : PSpace X where
  isOpen_of_isGδ S hs := by
    obtain ⟨U, hu, rfl⟩ := hs.eq_iInter_nat
    refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
    choose f hf hsub using fun n ↦ exists_Ioc_subset_of_mem_nhds
      ((hu n).mem_nhds (mem_iInter.mp hx n)) (left x).1
    obtain ⟨y, hy, h⟩ := (left x).2 f hf
    exact Filter.mem_of_superset (tail hy) fun _ hz ↦ mem_iInter.mpr fun n ↦
      hsub n ⟨(h n).trans_lt hz.1, hz.2⟩

private instance : SequentiallyDiscreteSpace X := PSpace.sequentiallyDiscreteSpace
private instance : AnticompactSpace X := anticompactSpace_of_pSpace_of_t1Space

private theorem not_meta : ¬MetacompactSpace X := by
  intro h
  let U (x : X) := Iio x
  have ho : ∀ u ∈ range U, IsOpen u := by rintro _ ⟨x, rfl⟩; exact isOpen_Iio
  have hc : ⋃₀ range U = Set.univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    let z : X := ⟨toLex (idx x, num x + 1), fun h ↦
      (show 0 ≤ num x from x.property h).trans (le_add_of_nonneg_right zero_le_one)⟩
    exact mem_sUnion.mpr ⟨_, mem_range_self z, lt.mpr (.inr ⟨rfl, lt_add_one _⟩)⟩
  obtain ⟨V, hv, he, hf, hr⟩ := h.pointFinite_refinement _ ho hc
  have bound (v : V) : ∃ i : K, ∀ x ∈ v.val, idx x ≤ i := by
    obtain ⟨_, ⟨y, rfl⟩, hs⟩ := hr _ v.property
    exact ⟨idx y, fun _ hx ↦ idx_mono (le_of_lt (hs hx))⟩
  choose B hB using bound
  have hK : Nonempty K := mk_ne_zero_iff.mp (by rw [mk_ord_toType]; exact (succ_pos _).ne')
  choose g hg using fun i : K ↦ ((hf (zero i)).image B).bddAbove
  obtain ⟨a, ha, h⟩ := limit g
  obtain ⟨v, hV, hva⟩ := mem_sUnion.mp (show zero a ∈ ⋃₀ V by rw [he]; trivial)
  obtain ⟨y, hy, hsub⟩ := exists_Ioc_subset_of_mem_nhds
    ((hv v hV).mem_nhds hva) (left _).1
  have hb : idx y < a := by
    rcases lt.mp hy with h | ⟨e,h⟩
    · exact h
    exact ((show 0 ≤ num y from y.property (show Good (idx y) from e.symm ▸ ha)).not_gt h).elim
  obtain ⟨i, hi, hbi, hgi⟩ := h _ hb
  have hvi : zero i ∈ v := hsub
    ⟨lt.mpr (.inl hbi), ((lt (x := zero i) (y := zero a)).mpr (.inl hi)).le⟩
  exact hgi.not_ge ((hB ⟨v, hV⟩ _ hva).trans (hg i (mem_image_of_mem B
    (show (⟨v, hV⟩ : V) ∈ {u : V | zero i ∈ u.val} from hvi))))

private theorem not_para : ¬ParacompactSpace X := fun _ ↦ not_meta inferInstance
private theorem not_hered : ¬HereditarilyParacompactSpace X :=
  fun _ ↦ not_para CompactHausdorff.hereditarilyParacompact_paracompact

public section

/-- TBE-OP-7439. Linearly ordered, sequentially discrete, not paracompact. -/
theorem op7439 : Curated100Frontier7439 :=
  ⟨X, inferInstance, ⟨inferInstance, inferInstance⟩, inferInstance, not_para⟩

/-- TBE-OP-8133. Linearly ordered, sequentially discrete, not hereditarily paracompact. -/
theorem op8133 : Curated100Frontier8133 :=
  ⟨X, inferInstance, ⟨inferInstance, inferInstance⟩, inferInstance, not_hered⟩

/-- TBE-OP-8204. Linearly ordered, $P$-space, not paracompact. -/
theorem op8204 : Curated100Frontier8204 :=
  ⟨X, inferInstance, ⟨inferInstance, inferInstance⟩, inferInstance, not_para⟩

/-- TBE-OP-8243. Anticompact, linearly ordered, not paracompact. -/
theorem op8243 : Curated100Frontier8243 :=
  ⟨X, inferInstance, inferInstance, ⟨inferInstance, inferInstance⟩, not_para⟩

/-- TBE-OP-8515. Linearly ordered, $P$-space, not metacompact. -/
theorem op8515 : Curated100Frontier8515 :=
  ⟨X, inferInstance, ⟨inferInstance, inferInstance⟩, inferInstance, not_meta⟩

/-- TBE-OP-8547. Anticompact, linearly ordered, not metacompact. -/
theorem op8547 : Curated100Frontier8547 :=
  ⟨X, inferInstance, inferInstance, ⟨inferInstance, inferInstance⟩, not_meta⟩

/-- TBE-OP-8605. Linearly ordered, sequentially discrete, not metacompact. -/
theorem op8605 : Curated100Frontier8605 :=
  ⟨X, inferInstance, ⟨inferInstance, inferInstance⟩, inferInstance, not_meta⟩

/-- TBE-OP-9054. Anticompact, linearly ordered, not hereditarily paracompact. -/
theorem op9054 : Curated100Frontier9054 :=
  ⟨X, inferInstance, inferInstance, ⟨inferInstance, inferInstance⟩, not_hered⟩

/-- TBE-OP-9735. Linearly ordered, $P$-space, not hereditarily paracompact. -/
theorem op9735 : Curated100Frontier9735 :=
  ⟨X, inferInstance, ⟨inferInstance, inferInstance⟩, inferInstance, not_hered⟩

end

end TopologyByExample.OpenProblems.Solutions.OrderedBlocks
