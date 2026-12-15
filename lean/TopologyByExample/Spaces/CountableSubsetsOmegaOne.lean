/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.VanMillPolBaire.BaireStationary
public import TopologyByExample.Theorems.CountablyMetacompactDecreasing
public import TopologyByExample.Theorems.Paracompactness
public import Mathlib.Topology.Separation.CompletelyRegular

/-!
# The countable subsets of ω₁, and a product failing countable metacompactness

The space `TopologyByExample.CountableSubsetsOmegaOne` is the set of countable subsets of ω₁, with
the topology of agreement on bounded initial segments: the basic neighbourhoods of `x` are the
sets of `y` with `y ∩ [0, a] = x ∩ [0, a]`, for `a < ω₁`. These neighbourhoods are clopen, so the
space is zero-dimensional and `T₁`. Choosing at each point the least `a` for which the basic
neighbourhood lies in a member of a given countable open cover gives a disjoint refinement, so
the space is countably metacompact.

Its product with ω₁ is not countably metacompact. This adapts the stationary-set argument from
Theorem 1 of Y. Hirata and N. Kemoto,
[Countable metacompactness of products of LOTS'](https://kitchom.ed.oita-u.ac.jp/nkemoto/final-countablymeta4.pdf).
We only need Tychonoff factors, so we replace their ordered tree by the space of countable
subsets of ω₁.

The graph of the supremum in the product with ω₁ is closed and discrete. Color it by
stationary subsets of ω₁ and take the decreasing tails of the coloring. Given open
enlargements of these tails we construct a branch through the first factor. For each
enlargement, all sufficiently high horizontal slices contain a final segment of the
branch. Taking bounds twice gives a common point of the enlargements.

## Main declarations

* `TopologyByExample.CountableSubsetsOmegaOne`: the space.
* `TopologyByExample.CountableSubsetsOmegaOne.instCountablyMetacompactSpace`: it is countably
  metacompact.
* `TopologyByExample.CountableSubsetsOmegaOne.not_countablyMetacompactSpace_prod_omegaOne`: its
  product with ω₁ is not countably metacompact.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public noncomputable section

open Set Topology Order

namespace TopologyByExample

open FirstCountableCorsonNonEberlein OpenProblems.Solutions.StationaryBaire

/-- The countable subsets of `ω₁`, topologised by agreement on bounded initial segments: the
basic neighbourhoods of `x` are the sets of `y` with `y ∩ [0, a] = x ∩ [0, a]`, for `a < ω₁`. -/
structure CountableSubsetsOmegaOne where
  /-- The underlying countable subset of `ω₁`. -/
  carrier : Set OmegaOne
  /-- The underlying subset is countable. -/
  countable : carrier.Countable

namespace CountableSubsetsOmegaOne

/-- A short local name for the space. -/
private abbrev Node := CountableSubsetsOmegaOne

/-- The basic neighbourhood of `x` determined by `a`: the points agreeing with `x` on `[0, a]`. -/
def basicNhd (x : CountableSubsetsOmegaOne) (a : OmegaOne) : Set CountableSubsetsOmegaOne :=
  {y | ∀ b ≤ a, b ∈ y.carrier ↔ b ∈ x.carrier}

private theorem self_mem (x : Node) (a : OmegaOne) : x ∈ basicNhd x a :=
  fun _ _ ↦ Iff.rfl

private theorem narrow {x y : Node} {a b : OmegaOne} (h : y ∈ basicNhd x a) (hab : a ≤ b) :
    basicNhd y b ⊆ basicNhd x a :=
  fun _ hz c hc ↦ (hz c (hc.trans hab)).trans (h c hc)

instance : TopologicalSpace CountableSubsetsOmegaOne where
  IsOpen s := ∀ x ∈ s, ∃ a, basicNhd x a ⊆ s
  isOpen_univ x _ := ⟨⊥, subset_univ _⟩
  isOpen_inter s t hs ht := by
    rintro x ⟨hx, hy⟩
    obtain ⟨a, ha⟩ := hs x hx
    obtain ⟨b, hb⟩ := ht x hy
    exact ⟨max a b, subset_inter
      ((narrow (self_mem x a) (le_max_left _ _)).trans ha)
      ((narrow (self_mem x b) (le_max_right _ _)).trans hb)⟩
  isOpen_sUnion S hS := by
    intro x hx
    obtain ⟨s, hs, hxs⟩ := mem_sUnion.mp hx
    obtain ⟨a, ha⟩ := hS s hs x hxs
    exact ⟨a, ha.trans (subset_sUnion_of_mem hs)⟩

private theorem isOpen_basicNhd (x : Node) (a : OmegaOne) : IsOpen (basicNhd x a) :=
  fun _ hy ↦ ⟨a, narrow hy le_rfl⟩

private theorem isClosed_basicNhd (x : Node) (a : OmegaOne) : IsClosed (basicNhd x a) := by
  apply isOpen_compl_iff.mp
  intro y hy
  refine ⟨a, fun z hz hz' ↦ hy ?_⟩
  exact fun i hi ↦ (hz i hi).symm.trans (hz' i hi)

instance : T1Space CountableSubsetsOmegaOne := by
  rw [t1Space_iff_exists_open]
  intro x y hxy
  by_contra hn
  have h : x.carrier = y.carrier := by
    ext a
    have hm : y ∈ basicNhd x a := by
      by_contra he
      exact hn ⟨basicNhd x a, isOpen_basicNhd x a, self_mem x a, he⟩
    exact (hm a le_rfl).symm
  exact hxy (by cases x; cases y; congr)

instance : ZeroDimensionalSpace CountableSubsetsOmegaOne := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) ?_
  intro x U hx hU
  obtain ⟨a, ha⟩ := hU x hx
  exact ⟨basicNhd x a, ⟨isClosed_basicNhd x a, isOpen_basicNhd x a⟩, self_mem x a, ha⟩

/-- The space is countably metacompact. Choose the largest suitable basic neighbourhood at each
point. Two such neighbourhoods meeting at any point must coincide. -/
instance instCountablyMetacompactSpace :
    CountablyMetacompactSpace CountableSubsetsOmegaOne := by
  refine ⟨fun U _ ho hc ↦ ?_⟩
  let ok (x : Node) (a : OmegaOne) := ∃ u ∈ U, basicNhd x a ⊆ u
  have hex (x : Node) : ∃ a, ok x a ∧ ∀ b, ok x b → ¬ b < a := by
    apply wellFounded_lt.has_min {a | ok x a}
    obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp (hc ▸ mem_univ x)
    obtain ⟨a, ha⟩ := ho u hu x hxu
    exact ⟨a, u, hu, ha⟩
  choose r hr hmin using hex
  let C (x : Node) := basicNhd x (r x)
  have heq {x y : Node} (h : y ∈ C x) : C x = C y := by
    have h' : x ∈ basicNhd y (r x) := fun i hi ↦ (h i hi).symm
    obtain ⟨u, hu, hsub⟩ := hr x
    have hle : r y ≤ r x :=
      le_of_not_gt (hmin y _ ⟨u, hu, (narrow h le_rfl).trans hsub⟩)
    have hx : x ∈ C y := fun i hi ↦ h' i (hi.trans hle)
    obtain ⟨v, hv, hsub'⟩ := hr y
    have hge : r x ≤ r y :=
      le_of_not_gt (hmin x _ ⟨v, hv, (narrow hx le_rfl).trans hsub'⟩)
    exact Subset.antisymm (narrow hx hle) (narrow h hge)
  refine ⟨range C, forall_mem_range.mpr (fun _ ↦ isOpen_basicNhd _ _), ?_, ?_,
    forall_mem_range.mpr hr⟩
  · exact eq_univ_iff_forall.mpr fun x ↦ mem_sUnion.mpr
      ⟨C x, mem_range_self x, self_mem _ _⟩
  · intro x
    apply Set.Subsingleton.finite
    rintro ⟨_, ⟨y, rfl⟩⟩ hy ⟨_, ⟨z, rfl⟩⟩ hz
    exact Subtype.ext ((heq (x := y) (y := x) hy).trans (heq (x := z) (y := x) hz).symm)

private def height (x : Node) : OmegaOne := sSup x.carrier

private theorem le_height {x : Node} {a : OmegaOne} (ha : a ∈ x.carrier) : a ≤ height x :=
  le_csSup (OmegaOne.bddAbove_of_countable x.countable) ha

/-- Every subset of the graph is closed. On a rectangle bounded vertically by b,
agreement up to b determines every node of height at most b. -/
private theorem closed_graph (F : Set (Node × OmegaOne))
    (hf : ∀ x a, (x, a) ∈ F → height x = a) : IsClosed F := by
  apply isOpen_compl_iff.mp
  rw [isOpen_prod_iff]
  intro x a hxa
  let b := max a (height x)
  let V := Iic a \ {z | (x, z) ∈ F}
  have hs : {z | (x, z) ∈ F}.Subsingleton :=
    fun _ h _ h' ↦ (hf _ _ h).symm.trans (hf _ _ h')
  refine ⟨basicNhd x b, V, isOpen_basicNhd _ _, (OmegaOne.isOpen_Iic a).sdiff hs.finite.isClosed,
    self_mem _ _, ⟨mem_Iic.mpr le_rfl, hxa⟩, ?_⟩
  rintro ⟨y, z⟩ ⟨hy, hz, hnot⟩ hmem
  have hzy : height y ≤ a := (hf y z hmem).le.trans hz
  have he : x.carrier = y.carrier := by
    ext i
    exact ⟨fun hi ↦ (hy i ((le_height hi).trans (le_max_right _ _))).2 hi,
      fun hi ↦ (hy i ((le_height hi).trans (hzy.trans (le_max_left _ _)))).1 hi⟩
  have hxy : x = y := by cases x; cases y; congr
  exact hnot (hxy.symm ▸ (show (y, z) ∈ F from hmem))

private def initial (a : OmegaOne) (g : Iio a → OmegaOne) : Node :=
  let : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
  ⟨range g, countable_range _⟩

private def segment (f : OmegaOne → OmegaOne) (a : OmegaOne) : Node :=
  initial a fun i ↦ f i.val

/-- At stage a, jump beyond the cutoff prescribed for the set of earlier entries.
That set and every later initial segment will basicNhd through this cutoff. -/
private def branch (cut : Node → OmegaOne) : OmegaOne → OmegaOne :=
  wellFounded_lt.fix fun a prev ↦
    let x := initial a fun i ↦ prev i.val i.property
    succ (max a (max (height x) (cut x)))

private theorem branch_spec (cut : Node → OmegaOne) (a : OmegaOne) :
    a < branch cut a ∧ height (segment (branch cut) a) < branch cut a ∧
      cut (segment (branch cut) a) < branch cut a := by
  have he : branch cut a =
      succ (max a (max (height (segment (branch cut) a)) (cut (segment (branch cut) a)))) := by
    rw [branch, WellFounded.fix_eq]
    rfl
  exact ⟨(le_max_left _ _).trans_lt (he.symm ▸ lt_succ _),
    ((le_max_left _ _).trans (le_max_right _ _)).trans_lt (he.symm ▸ lt_succ _),
    ((le_max_right _ _).trans (le_max_right _ _)).trans_lt (he.symm ▸ lt_succ _)⟩

private theorem branch_agrees (cut : Node → OmegaOne) {a b : OmegaOne} (hab : a ≤ b) :
    segment (branch cut) b ∈ basicNhd (segment (branch cut) a) (cut (segment (branch cut) a)) := by
  intro i hi
  constructor
  · rintro ⟨j, rfl⟩
    have hja : j.val < a := by
      by_contra h
      have hm : branch cut a ≤ branch cut j.val := by
        rcases (le_of_not_gt h).eq_or_lt with he | hlt
        · exact (congrArg (branch cut) he).le
        · exact (le_height (x := segment (branch cut) j.val) ⟨⟨a, hlt⟩, rfl⟩).trans
            (branch_spec cut j.val).2.1.le
      exact (branch_spec cut a).2.2.not_ge (hm.trans hi)
    exact ⟨⟨j.val, hja⟩, rfl⟩
  · rintro ⟨j, rfl⟩
    exact ⟨⟨j.val, (show j.val < a from j.property).trans_le hab⟩, rfl⟩

/-- For a stationary set A, an open enlargement of its graph points contains a
tail of the branch at every sufficiently large ordinate. -/
private theorem tail_slices (cut : Node → OmegaOne) {A : Set OmegaOne}
    (hA : FirstCountableCorsonNonEberlein.IsStationary A) {U : Set (Node × OmegaOne)}
    (hU : ∀ x, height x ∈ A → ∃ V ∈ 𝓝 (height x), basicNhd x (cut x) ×ˢ V ⊆ U) :
    ∃ a, ∀ y > a, ∃ b, ∀ i ≥ b, (segment (branch cut) i, y) ∈ U := by
  by_contra! hn
  choose g hg hg' using hn
  let f := branch cut
  -- Use a club of ordinals closed under both the branch and the putative
  -- unbounded supply of bad horizontal slices.
  let φ : ℕ → List OmegaOne → List OmegaOne := fun _ s ↦ s.map fun a ↦ max (f a) (g a)
  obtain ⟨δ, hd, ha⟩ := hA (club φ ⊥) ⟨isClosed_club _ _, not_bddAbove_club _ _⟩
  have hbound (a : OmegaOne) (ha : a < δ) : max (f a) (g a) < δ :=
    lt_of_mem_club_of_mem φ hd (k := 0) (s := [a]) (by simpa using ha) (by simp [φ])
  have hheight : height (segment f δ) = δ := by
    apply le_antisymm
    · apply csSup_le'
      rintro _ ⟨i, rfl⟩
      exact (le_max_left _ _).trans (hbound i.val i.property).le
    · by_contra! h
      let i := height (segment f δ)
      exact (branch_spec cut i).1.not_ge
        (le_height (x := segment f δ) ⟨⟨i, h⟩, rfl⟩)
  obtain ⟨V, hV, hsub⟩ := hU (segment f δ) (hheight.symm ▸ ha)
  rw [hheight] at hV
  obtain ⟨a, hlt, hv⟩ := exists_Ioc_subset_of_mem_nhds hV ⟨⊥, lt_of_mem_club φ hd⟩
  obtain ⟨i, hi, hbad⟩ := hg' a δ
  exact hbad (hsub ⟨branch_agrees cut hi,
    hv ⟨hg a, (le_max_right _ _).trans (hbound a hlt).le⟩⟩)

theorem not_countablyMetacompactSpace_prod_omegaOne :
    ¬ CountablyMetacompactSpace (CountableSubsetsOmegaOne × OmegaOne) := by
  intro h
  obtain ⟨_, A, _, hA, _, hd⟩ := exists_ulam_partition
  let F (n : ℕ) : Set (Node × OmegaOne) :=
    {p | height p.1 = p.2 ∧ ∃ m ≥ n, p.2 ∈ A m}
  have hc (n : ℕ) : IsClosed (F n) := closed_graph _ fun _ _ h ↦ h.1
  have hm : Antitone F := by
    rintro i j hij p ⟨he, m, hle, hA'⟩
    exact ⟨he, m, hij.trans hle, hA'⟩
  have he : ⋂ n, F n = ∅ := by
    apply eq_empty_iff_forall_notMem.mpr
    intro p hp
    obtain ⟨m, _, hpm⟩ := (mem_iInter.mp hp 0).2
    obtain ⟨k, hk, hpk⟩ := (mem_iInter.mp hp (m + 1)).2
    exact disjoint_left.mp (hd (show m ≠ k by omega)) hpm hpk
  obtain ⟨U, ho, hsub, hnull⟩ :=
    exists_open_supersets_of_countablyMetacompactSpace F hc hm he
  -- At each node, bound the horizontal cutoffs for all the enlargements at once.
  have hrect (x : Node) (n : ℕ) : ∃ a, height x ∈ A n →
      ∃ V ∈ 𝓝 (height x), basicNhd x a ×ˢ V ⊆ U n := by
    by_cases hx : height x ∈ A n
    · obtain ⟨W, V, hw, hv, hxw, hxv, hrect⟩ :=
        isOpen_prod_iff.mp (ho n) x (height x) (hsub n ⟨rfl, n, le_rfl, hx⟩)
      obtain ⟨a, ha⟩ := hw x hxw
      exact ⟨a, fun _ ↦ ⟨V, hv.mem_nhds hxv, fun p hp ↦ hrect ⟨ha hp.1, hp.2⟩⟩⟩
    · exact ⟨⊥, fun h ↦ absurd h hx⟩
  choose r hr using hrect
  have hbound (x : Node) := OmegaOne.bddAbove_of_countable (countable_range (r x))
  let cut (x : Node) := sSup (range (r x))
  have htail (n : ℕ) : ∃ a, ∀ y > a, ∃ b, ∀ i ≥ b, (segment (branch cut) i, y) ∈ U n := by
    apply tail_slices cut (hA n)
    intro x hx
    obtain ⟨V, hv, hV⟩ := hr x n hx
    have hle : r x n ≤ cut x := le_csSup (hbound x) (mem_range_self _)
    exact ⟨V, hv, fun p hp ↦ hV ⟨narrow (self_mem x _) hle hp.1, hp.2⟩⟩
  choose a ha using htail
  obtain ⟨y, _, hy⟩ := OmegaOne.exists_gt_and_forall_gt ⊥ a
  choose b hb using fun n ↦ ha n y (hy n)
  obtain ⟨i, _, hi⟩ := OmegaOne.exists_gt_and_forall_gt ⊥ b
  have hmem : (segment (branch cut) i, y) ∈ ⋂ n, U n :=
    mem_iInter.mpr fun n ↦ hb n i (hi n).le
  exact notMem_empty _ (hnull ▸ hmem)

end CountableSubsetsOmegaOne

end TopologyByExample
