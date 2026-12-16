/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Analysis.Real.Cardinality
import Mathlib.Topology.DiscreteSubset
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.SeparationMore

/-!
# An incidence chain

At each integer height, uncountably many vertices share isolated points
with one another and vertices at adjacent heights. Continuous functions
take a common value on almost all vertices at every level and hence at
the two ends of the chain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.IncidenceChain

/-- An integer height and a real label. -/
abbrev Vertex := ℤ × ℝ

/-- Data of an isolated point. -/
structure Leaf where
  /-- Integer height. -/
  height : ℤ
  /-- Natural depth. -/
  depth : ℕ
  /-- Vertices which can see this leaf. -/
  support : Set Vertex
  /-- A separate real label at each vertex. -/
  tag : Vertex → ℝ

/-- Vertices, isolated points, and the two ends. -/
inductive Space
  | vertex (x : Vertex)
  | leaf (p : Leaf)
  | pole (e : Bool)

open Space

instance : Nontrivial Space := ⟨pole true, pole false, by simp⟩

/-- Signed height directed towards the end e. -/
def ht (e : Bool) (i : ℤ) : ℤ := if e then i else -i

/-- A tail with possibly different thresholds for vertices and leaves. -/
def tail (e : Bool) (n m : ℤ) : Set Space :=
  {z | match z with
  | vertex x => n ≤ ht e x.1
  | leaf p => m ≤ ht e p.height
  | pole d => d = e}

/-- Basic neighbourhood about a vertex. -/
def patch (x : Vertex) (n : ℕ) (F : Set Vertex) (C : Set ℝ) : Set Space :=
  {z | match z with
  | vertex y => y = x
  | leaf p => (x.1 - 1 ≤ p.height ∧ p.height ≤ x.1 + 1) ∧ n ≤ p.depth ∧
      x ∈ p.support ∧ Disjoint F p.support ∧ p.tag x ∉ C
  | pole _ => False}

/-- Openness expressed at vertices and ends. -/
def Open (U : Set Space) : Prop :=
  (∀ x, vertex x ∈ U → ∃ (n : ℕ) (F : Set Vertex) (C : Set ℝ), F.Finite ∧
    x ∉ F ∧ C.Countable ∧ patch x n F C ⊆ U) ∧
  ∀ e, pole e ∈ U → ∃ n, tail e n n ⊆ U

private theorem tail_mono {e : Bool} {a b c d : ℤ} (ha : a ≤ c) (hb : b ≤ d) :
    tail e c d ⊆ tail e a b := by
  rintro (x | p | e) h
  · exact ha.trans h
  · exact hb.trans h
  exact h

instance : TopologicalSpace Space where
  IsOpen := Open
  isOpen_univ := ⟨fun _ _ ↦ ⟨0, ∅, ∅, finite_empty, by simp, countable_empty, subset_univ _⟩,
    fun _ _ ↦ ⟨0, subset_univ _⟩⟩
  isOpen_inter U V hu hv := by
    constructor
    · intro x hx
      obtain ⟨n, F, C, hf, hx', hc, hs⟩ := hu.1 x hx.1
      obtain ⟨m, G, D, hg, hy', hd, ht⟩ := hv.1 x hx.2
      refine ⟨max n m, F ∪ G, C ∪ D, hf.union hg, by simp [hx', hy'], hc.union hd, ?_⟩
      rintro (y | p | e) h
      · exact ⟨hs h, ht h⟩
      · obtain ⟨hi, hnm, hp, hd', hc'⟩ := h
        exact ⟨hs ⟨hi, (le_max_left _ _).trans hnm, hp, hd'.mono_left subset_union_left,
          fun h ↦ hc' (Or.inl h)⟩, ht ⟨hi, (le_max_right _ _).trans hnm, hp,
            hd'.mono_left subset_union_right, fun h ↦ hc' (Or.inr h)⟩⟩
      exact False.elim h
    intro e he
    obtain ⟨n, hn⟩ := hu.2 e he.1
    obtain ⟨m, hm⟩ := hv.2 e he.2
    exact ⟨max n m, subset_inter ((tail_mono (le_max_left _ _) (le_max_left _ _)).trans hn)
      ((tail_mono (le_max_right _ _) (le_max_right _ _)).trans hm)⟩
  isOpen_sUnion S hs := by
    constructor
    · intro x hx
      obtain ⟨u, hu, hx⟩ := mem_sUnion.mp hx
      obtain ⟨n, F, C, hf, hx', hc, hv⟩ := (hs u hu).1 x hx
      exact ⟨_, _, _, hf, hx', hc, hv.trans (subset_sUnion_of_mem hu)⟩
    intro e he
    obtain ⟨u, hu, he⟩ := mem_sUnion.mp he
    obtain ⟨n, hn⟩ := (hs u hu).2 e he
    exact ⟨_, hn.trans (subset_sUnion_of_mem hu)⟩

private theorem op {U : Set Space} : IsOpen U ↔ Open U := Iff.rfl

private theorem leaf_open (p : Leaf) : IsOpen ({leaf p} : Set Space) :=
  op.mpr ⟨by simp, by simp⟩

private theorem patch_open {x : Vertex} {n : ℕ} {F : Set Vertex} {C : Set ℝ}
    (hf : F.Finite) (hx : x ∉ F) (hc : C.Countable) : IsOpen (patch x n F C) := by
  apply op.mpr
  constructor
  · intro y hy
    change y = x at hy
    subst y
    exact ⟨_, _, _, hf, hx, hc, Subset.rfl⟩
  exact fun _ h ↦ False.elim h

private theorem tail_open (e : Bool) (n : ℤ) : IsOpen (tail e (n + 1) n) := by
  refine op.mpr ⟨?_, ?_⟩
  · intro x hx
    change n + 1 ≤ ht e x.1 at hx
    refine ⟨0, ∅, ∅, finite_empty, by simp, countable_empty, ?_⟩
    rintro (y | p | d) h
    · exact (show y = x from h).symm ▸ hx
    · have hp := h.1
      change n ≤ ht e p.height
      cases e <;> simp [ht] at * <;> omega
    exact False.elim h
  intro d hd
  rw [show d = e from hd]
  exact ⟨n + 1, tail_mono le_rfl (by omega)⟩

private theorem tail_closed (e : Bool) (n : ℤ) : IsClosed (tail e n (n + 1)) := by
  refine isOpen_compl_iff.mp ?_
  have he : (tail e n (n + 1))ᶜ = tail (!e) (-n + 1) (-n) := by
    ext z
    cases z <;> cases e <;> simp [tail, ht] <;> omega
  rw [he]
  exact tail_open _ _

private theorem patch_closed (x : Vertex) (n : ℕ) (F : Set Vertex) (C : Set ℝ) :
    IsClosed (patch x n F C) := by
  refine isOpen_compl_iff.mp (op.mpr ⟨?_, ?_⟩)
  · intro y hy
    refine ⟨0, {x}, ∅, finite_singleton _, hy, countable_empty, ?_⟩
    rintro (z | p|e) h h'
    · exact hy ((show z = y from h).symm.trans h')
    · exact disjoint_left.mp h.2.2.2.1 (mem_singleton _) h'.2.2.1
    exact False.elim h
  intro e _
  refine ⟨ht e x.1 + 2, ?_⟩
  rintro (y | p | d) h h'
  · change ht e x.1 + 2 ≤ ht e y.1 at h
    rw [show y = x from h'] at h
    omega
  · change ht e x.1 + 2 ≤ ht e p.height at h
    have hp := h'.1
    cases e <;> simp [ht] at * <;> omega
  exact False.elim h'

private theorem leaf_closed (p : Leaf) : IsClosed ({leaf p} : Set Space) := by
  refine isOpen_compl_iff.mp (op.mpr ⟨?_, ?_⟩)
  · intro x _
    refine ⟨p.depth + 1, ∅, ∅, finite_empty, by simp, countable_empty, ?_⟩
    exact fun _ h he ↦ Nat.not_succ_le_self p.depth ((show _ = leaf p from he) ▸ h).2.1
  intro e _
  refine ⟨ht e p.height + 1, ?_⟩
  rintro z hz rfl
  change ht e p.height + 1 ≤ ht e p.height at hz
  omega

instance : RegularSpace Space := by
  refine RegularSpace.of_exists_mem_nhds_isClosed_subset fun x S hs ↦ ?_
  obtain ⟨U, hsu, hu, hx⟩ := mem_nhds_iff.mp hs
  cases x with
  | vertex x =>
    obtain ⟨n, F, C, hf, hx, hc, hsub⟩ := (op.mp hu).1 x hx
    exact ⟨_, (patch_open hf hx hc).mem_nhds rfl, patch_closed _ _ _ _, hsub.trans hsu⟩
  | pole e =>
    obtain ⟨n, hn⟩ := (op.mp hu).2 e hx
    exact ⟨_, mem_of_superset ((tail_open e (n + 1)).mem_nhds rfl)
      (tail_mono (by omega : n ≤ n + 1+1) le_rfl), tail_closed _ _,
      (tail_mono le_rfl (by omega)).trans (hn.trans hsu)⟩
  | leaf p =>
    exact ⟨_, (leaf_open p).mem_nhds (mem_singleton _), leaf_closed p,
      singleton_subset_iff.mpr (hsu hx)⟩

instance : T1Space Space := by
  constructor
  rintro (x | p | e)
  · refine isOpen_compl_iff.mp (op.mpr ⟨?_, ?_⟩)
    · intro y hy
      refine ⟨0, ∅, ∅, finite_empty, by simp, countable_empty, ?_⟩
      rintro _ h rfl
      exact hy (congrArg vertex (show x = y from h).symm)
    intro e _
    refine ⟨ht e x.1 + 1, ?_⟩
    rintro _ h rfl
    change ht e x.1 + 1 ≤ ht e x.1 at h
    omega
  · exact leaf_closed _
  refine isOpen_compl_iff.mp (op.mpr ⟨?_, ?_⟩)
  · intro x _
    refine ⟨0, ∅, ∅, finite_empty, by simp, countable_empty, ?_⟩
    rintro _ h rfl
    exact h
  intro d hd
  refine ⟨0, ?_⟩
  rintro _ h rfl
  exact hd (congrArg pole (show e = d from h).symm)

private def slab (n : ℕ) : Set Space :=
  {z | match z with
  | vertex x => - (n : ℤ) ≤ x.1 ∧ x.1 ≤ n
  | leaf p => - (n : ℤ) ≤ p.height ∧ p.height ≤ n ∧ p.depth ≤ n
  | pole _ => False}

private theorem closed_slab {n : ℕ} {A : Set Space} (ha : A ⊆ slab n) : IsClosed A := by
  refine isOpen_compl_iff.mp (op.mpr ⟨?_, ?_⟩)
  · intro x hx
    refine ⟨n + 1, ∅, ∅, finite_empty, by simp, countable_empty, ?_⟩
    rintro (y | p | e) h h'
    · exact hx ((show y = x from h) ▸ h')
    · exact Nat.not_succ_le_self _ (h.2.1.trans (ha h').2.2)
    exact h
  intro e _
  refine ⟨(n : ℤ)+1, ?_⟩
  rintro (x | p | d) h h'
  · have hx : - (n : ℤ) ≤ x.1 ∧ x.1 ≤ n := ha h'
    change (n : ℤ)+1 ≤ ht e x.1 at h
    cases e <;> simp [ht] at * <;> omega
  · have hp : - (n : ℤ) ≤ p.height ∧ p.height ≤ n ∧ p.depth ≤ n := ha h'
    change (n : ℤ)+1 ≤ ht e p.height at h
    cases e <;> simp [ht] at * <;> omega
  exact ha h'

private theorem finite_off_poles {K : Set Space} (hk : IsCompact K) (he : ∀ e, pole e ∉ K) :
    K.Finite := by
  by_contra hi
  obtain ⟨A, ha, hc, hinf⟩ := Set.Infinite.exists_subset_countable_infinite hi
  have hclosed (B : Set Space) (hb : B ⊆ A) : IsClosed B := by
    refine isOpen_compl_iff.mp (op.mpr ⟨?_, ?_⟩)
    · intro x hx
      let f : Space → ℝ
        | leaf p => p.tag x
        | _ => 0
      refine ⟨0, ∅, f '' A, finite_empty, by simp, hc.image _, ?_⟩
      rintro (y | p | e) h h'
      · exact hx ((show y = x from h) ▸ h')
      · exact h.2.2.2.2 (mem_image_of_mem f (hb h'))
      exact h
    intro e _
    obtain ⟨n, hn⟩ := (op.mp hk.isClosed.isOpen_compl).2 e (he e)
    exact ⟨_, hn.trans (compl_subset_compl.mpr (hb.trans ha))⟩
  have hd : IsDiscrete A := isDiscrete_iff_forall_mem_exists_isClosed.mpr
    fun B h ↦ ⟨B, hclosed _ h, inter_eq_self_of_subset_left h⟩
  exact hinf ((hk.of_isClosed_subset (hclosed _ Subset.rfl) ha).finite hd)

private def layer : ℕ ⊕ Bool × ℤ → Set (Set Space)
  | .inl n => (fun z ↦ {z}) '' slab n
  | .inr (e, n) => {tail e (n + 1) n}

private theorem layer_finite (i) : LocallyFinite (fun b : layer i ↦ (b : Set Space)) := by
  rcases i with n | ⟨e, n⟩
  · intro z
    refine ⟨(slab n \ {z})ᶜ, (closed_slab sdiff_subset).isOpen_compl.mem_nhds (by simp), ?_⟩
    apply Set.Subsingleton.finite
    have eq (w : layer (.inl n)) (hw : ((w : Set Space) ∩ (slab n \ {z})ᶜ).Nonempty) :
        w.val = {z} := by
      obtain ⟨x, hx, he⟩ := w.property
      rw [← he] at hw ⊢
      obtain ⟨y, rfl, hy⟩ := hw
      exact congrArg _ (show y = z by by_contra h; exact hy ⟨hx, h⟩)
    exact fun a ha b hb ↦ Subtype.ext ((eq a ha).trans (eq b hb).symm)
  have : Finite (layer (.inr (e, n))) := (finite_singleton _).to_subtype
  exact locallyFinite_of_finite _

private theorem singleton_layer {z : Space} (hz : ∀ e, z ≠ pole e) :
    {z} ∈ ⋃ i, layer i := by
  cases z with
  | vertex x =>
    refine mem_iUnion.mpr ⟨.inl x.1.natAbs, vertex x, ?_, rfl⟩
    change - (x.1.natAbs : ℤ) ≤ x.1 ∧ x.1 ≤ x.1.natAbs
    omega
  | leaf p =>
    let n := p.height.natAbs + p.depth
    refine mem_iUnion.mpr ⟨.inl n, leaf p, ?_, rfl⟩
    change - (n : ℤ) ≤ p.height ∧ p.height ≤ n ∧ p.depth ≤ n
    unfold n
    omega
  | pole e => exact (hz e rfl).elim

private theorem kNetwork : IsKNetwork (⋃ i, layer i) := by
  classical
  intro K hk U hu hku
  let E := {e | pole e ∈ K}
  choose n hn using fun e : E ↦ (op.mp hu).2 e (hku e.property)
  let L (e : E) := tail e.val (n e + 1) (n e)
  have hL : IsOpen (⋃ e, L e) := isOpen_iUnion fun _ ↦ tail_open _ _
  let R := K \ ⋃ e, L e
  have hr (e) : pole e ∉ R := fun he ↦ he.2 (mem_iUnion.mpr ⟨⟨e, he.1⟩, rfl⟩)
  have hf : R.Finite := finite_off_poles (hk.diff hL) hr
  refine ⟨range L ∪ (fun z ↦ {z}) '' R, union_subset ?_ ?_,
    (finite_range _).union (hf.image _), ?_, ?_⟩
  · exact range_subset_iff.mpr fun e ↦ mem_iUnion.mpr ⟨.inr (e, n e), rfl⟩
  · rintro _ ⟨z, hz, rfl⟩
    exact singleton_layer fun e h ↦ hr e (h ▸ hz)
  · intro z hz
    by_cases h : z ∈ ⋃ e, L e
    · obtain ⟨e, he⟩ := mem_iUnion.mp h
      exact mem_sUnion.mpr ⟨_, Or.inl (mem_range_self e), he⟩
    exact mem_sUnion.mpr ⟨_, Or.inr ⟨z, ⟨hz, h⟩, rfl⟩, mem_singleton _⟩
  refine sUnion_subset ?_
  rintro _ (⟨e, rfl⟩ | ⟨z, hz, rfl⟩)
  · exact (tail_mono (by omega) le_rfl).trans (hn e)
  exact singleton_subset_iff.mpr (hku hz.1)

instance : SigmaLocallyFiniteKNetwork Space := by
  obtain ⟨f, hf⟩ := exists_surjective_nat (ℕ ⊕ Bool × ℤ)
  refine ⟨fun n ↦ layer (f n), ?_, fun _ ↦ layer_finite _⟩
  rw [hf.iUnion_comp]; exact kNetwork

/-- Vertices with natural-number labels in one row. -/
def seq (i : ℤ) (n : ℕ) : Vertex := (i, n)

private theorem seq_inj (i : ℤ) : Function.Injective (seq i) := by
  intro a b h
  exact Nat.cast_injective (R := ℝ) (congrArg Prod.snd h)

private theorem outside {A : Set ℝ} (ha : A.Countable) : ∃ x, x ∉ A := by
  by_contra! h
  exact not_countable_univ (ha.mono fun x _ ↦ h x)

private theorem outside_level {A : Set Vertex} (ha : A.Countable) (i : ℤ) :
    ∃ r : ℝ, (i, r) ∉ A := by
  obtain ⟨r, hr⟩ := outside (ha.image Prod.snd)
  exact ⟨r, fun h ↦ hr (mem_image_of_mem _ h)⟩

/-- Almost all nearby vertices meet the neighbourhoods of the designated sequence
at all sufficiently large indices, for each neighbourhood of their own. -/
theorem intersects (i : ℤ) (W : ℕ → Set Space)
    (hw : ∀ n, IsOpen (W n)) (hm : ∀ n, vertex (seq i n) ∈ W n) :
    ∃ A : Set Vertex, A.Countable ∧
      ∀ y ∉ A, y.1 - 1 ≤ i ∧ i ≤ y.1 + 1 →
      ∀ V : Set Space, V ∈ 𝓝 (vertex y) → ∀ᶠ n in atTop, (W n ∩ V).Nonempty := by
  classical
  choose d F C hf hn hc hsub using fun n ↦ (op.mp (hw n)).1 _ (hm n)
  refine ⟨range (seq i) ∪ ⋃ n, F n,
    (countable_range _).union (countable_iUnion fun n ↦ (hf n).countable), ?_⟩
  intro y hy hi V hv
  obtain ⟨U, huv, hu, hyu⟩ := mem_nhds_iff.mp hv
  obtain ⟨k, G, D, hg, hy', hd, hsub'⟩ := (op.mp hu).1 y hyu
  have he : ∀ᶠ n in atTop, seq i n ∉ G := by
    rw [← Nat.cofinite_eq_atTop]
    exact (hg.preimage (seq_inj i).injOn).eventually_cofinite_notMem
  filter_upwards [he] with n hne
  have hny : seq i n ≠ y := fun h ↦ hy (Or.inl ⟨n, h⟩)
  obtain ⟨a, ha⟩ := outside (hc n)
  obtain ⟨b, hb⟩ := outside hd
  let p : Leaf := ⟨i, max (d n) k, {seq i n, y}, fun z ↦ if z = y then b else a⟩
  refine ⟨leaf p, hsub n ⟨by simp [p, seq], le_max_left _ _, by simp [p], ?_, ?_⟩,
    huv (hsub' ⟨hi, le_max_right _ _, by simp [p], ?_, ?_⟩)⟩
  · refine disjoint_left.mpr ?_
    rintro z hz (rfl | rfl)
    · exact hn n hz
    exact hy (Or.inr (mem_iUnion.mpr ⟨n, hz⟩))
  · simpa [p, hny] using ha
  · refine disjoint_left.mpr ?_
    rintro z hz (rfl | rfl)
    · exact hne hz
    exact hy' hz
  simpa [p] using hb

private def row : Set Space := range fun r : ℝ ↦ vertex (0, r)

private def point (n : ℕ) := vertex (seq 0 n)

private theorem in_row (n) : point n ∈ row := ⟨n, rfl⟩

private theorem row_closed {A : Set Space} (ha : A ⊆ row) : IsClosed A := by
  refine closed_slab (n := 0) (ha.trans ?_)
  rintro _ ⟨r, rfl⟩
  exact ⟨le_rfl, le_rfl⟩

private theorem point_inj : Function.Injective point :=
  fun _ _ h ↦ seq_inj _ (vertex.inj h)

/-- The countably many designated vertices cannot be separated from the rest of their row. -/
theorem not_pseudonormal : ¬ PseudonormalSpace Space := by
  intro h
  obtain ⟨U, V, hu, hv, hU, hV, hd⟩ := h.out (countable_range point)
    (row_closed (range_subset_iff.mpr in_row)) (row_closed (sdiff_subset (t := range point)))
    disjoint_sdiff_right
  obtain ⟨A, ha, hi⟩ := intersects 0 (fun _ ↦ U) (fun _ ↦ hu) (fun n ↦ hU (mem_range_self n))
  obtain ⟨r, hr⟩ := outside_level (ha.union (countable_range (seq 0))) 0
  have hm : vertex (0, r) ∈ V := hV ⟨⟨_, rfl⟩, by
    rintro ⟨n, hn⟩
    exact hr (Or.inr ⟨n, vertex.inj hn⟩)⟩
  obtain ⟨_, x, hx, hy⟩ := (hi (0, r) (fun h ↦ hr (Or.inl h)) (by simp) V (hv.mem_nhds hm)).exists
  exact disjoint_left.mp hd hx hy

private def cover (n : ℕ) : Set Space := ((range point) \ {point n})ᶜ

/-- The vertices indexed by the natural numbers must receive distinct members of a refinement. -/
theorem not_countablyParacompact : ¬ CountablyParacompactSpace Space := by
  intro h
  have ho (n) : IsOpen (cover n) :=
    (row_closed (sdiff_subset.trans (range_subset_iff.mpr in_row))).isOpen_compl
  have hu : ⋃₀ range cover = univ := by
    refine eq_univ_of_forall fun z ↦ ?_
    by_cases hz : z ∈ range point
    · obtain ⟨n, rfl⟩ := hz
      exact mem_sUnion.mpr ⟨_, mem_range_self n, fun h ↦ h.2 rfl⟩
    exact mem_sUnion.mpr ⟨_, mem_range_self 0, fun h ↦ hz h.1⟩
  obtain ⟨V, hv, hcov, hlf, href⟩ := h.locallyFinite_refinement _ (countable_range _)
    (forall_mem_range.mpr ho) hu
  choose W hw hm using fun n ↦ mem_sUnion.mp (hcov.symm ▸ mem_univ (point n) :
    point n ∈ ⋃₀ V)
  let g (n) : V := ⟨W n, hw n⟩
  have hg : Function.Injective g := by
    intro n m he
    obtain ⟨_, ⟨k, rfl⟩, hsub⟩ := href _ (hw n)
    have aux (j) (hj : point j ∈ W n) : j = k :=
      point_inj (Classical.byContradiction fun h ↦ hsub hj ⟨mem_range_self _, h⟩)
    exact (aux n (hm n)).trans
      (aux m ((show W m = W n from (congrArg Subtype.val he).symm) ▸ hm m)).symm
  obtain ⟨A, ha, hi⟩ := intersects 0 W (fun n ↦ hv _ (hw n)) hm
  obtain ⟨r, hr⟩ := outside_level ha 0
  obtain ⟨U, hu, hf⟩ := hlf (vertex (0, r))
  have he := hi _ hr (by simp) U hu
  have hn : ∀ᶠ n in atTop, ¬(W n ∩ U).Nonempty := by
    rw [← Nat.cofinite_eq_atTop]
    exact (hf.preimage hg.injOn).eventually_cofinite_notMem
  obtain ⟨_, h₁, h₂⟩ := (he.and hn).exists
  exact h₂ h₁

private theorem common_limit (f : C(Space, ℝ)) (i : ℤ) :
    ∃ A : Set Vertex, A.Countable ∧
      ∀ y ∉ A, y.1 - 1 ≤ i ∧ i ≤ y.1 + 1 →
        Tendsto (fun n ↦ f (vertex (seq i n))) atTop (𝓝 (f (vertex y))) := by
  let d (n : ℕ) : ℝ := 1 / (n + 1 : ℝ)
  let W (n : ℕ) := f ⁻¹' Metric.ball (f (vertex (seq i n))) (d n)
  obtain ⟨A, ha, hi⟩ := intersects i W (fun _ ↦ Metric.isOpen_ball.preimage f.continuous)
    (fun _ ↦ Metric.mem_ball_self (by unfold d; positivity))
  refine ⟨A, ha, fun y hy h ↦ Metric.tendsto_nhds.mpr ?_⟩
  intro ε hε
  have hd : Tendsto d atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat
  have hp := half_pos hε
  have hv : f ⁻¹' Metric.ball (f (vertex y)) (ε / 2) ∈ 𝓝 (vertex y) :=
    f.continuous.continuousAt (Metric.ball_mem_nhds _ hp)
  filter_upwards [hi y hy h _ hv, hd.eventually (gt_mem_nhds hp)] with n hn hd'
  obtain ⟨z, hz, hz'⟩ := hn
  refine lt_of_le_of_lt (dist_triangle _ (f z) _) ?_
  rw [dist_comm _ (f z), ← add_halves ε]
  exact add_lt_add ((Metric.mem_ball.mp hz).trans hd') (Metric.mem_ball.mp hz')

/-- Every continuous real-valued function takes equal values at the two ends. -/
theorem same_ends (f : C(Space, ℝ)) : f (pole true) = f (pole false) := by
  choose A ha hl using common_limit f
  choose r hr using fun i ↦ outside_level (ha i) i
  let c (i : ℤ) := f (vertex (i, r i))
  have step (i : ℤ) : c i = c (i + 1) := by
    obtain ⟨x, hx⟩ := outside_level ((ha i).union (ha (i + 1))) i
    have h : c i = f (vertex (i, x)) :=
      tendsto_nhds_unique (hl i _ (hr i) (by simp)) (hl i _ (fun h ↦ hx (Or.inl h)) (by simp))
    exact h.trans (tendsto_nhds_unique
      (hl (i + 1) (i, x) (fun h ↦ hx (Or.inr h)) (by simp; omega))
      (hl (i + 1) _ (hr _) (by simp)))
  have eq (i : ℤ) : c i = c 0 := by
    induction i using Int.induction_on with
    | zero => rfl
    | succ i ih => exact (step _).symm.trans ih
    | pred i ih =>
      refine (step _).trans ?_
      convert ih using 2
      omega
  have ends (e : Bool) : f (pole e) = c 0 := by
    by_contra hn
    obtain ⟨n, ht'⟩ := (op.mp (isClosed_singleton.isOpen_compl.preimage f.continuous)).2 e
      (show f (pole e) ∉ ({c 0} : Set ℝ) from hn)
    let i := ht e n
    have hm : vertex (i, r i) ∈ tail e n n := by
      change n ≤ ht e i
      cases e <;> simp [i, ht]
    exact ht' hm (eq i)
  exact (ends true).trans (ends false).symm

/-- The two ends cannot be separated by a continuous real-valued function. -/
theorem not_functionallyHausdorff : ¬ FunctionallyHausdorffSpace Space := by
  intro h
  obtain ⟨f, hf⟩ := functionallyHausdorffSpace_iff_real.mp h (pole true) (pole false) (by simp)
  exact hf (same_ends f)

/-- A finite set mapping omitting its argument has an uncountable free subset
inside every uncountable set. -/
theorem free_set {α : Type*} (A : Set α) (ha : ¬ A.Countable) (F : α → Set α)
    (hf : ∀ x, (F x).Finite) (hx : ∀ x, x ∉ F x) :
    ∃ S ⊆ A, ¬ S.Countable ∧ ∀ x ∈ S, Disjoint (F x) S := by
  classical
  let P (D : Set α) := {S : Set α | S ⊆ A \ D ∧ ∀ x ∈ S, Disjoint (F x) S}
  have maximal (D : Set α) : ∃ S, Maximal (· ∈ P D) S := by
    apply zorn_subset
    intro c hc hchain
    refine ⟨⋃₀ c, ⟨sUnion_subset fun s hs ↦ (hc hs).1, ?_⟩,
      fun _ h ↦ subset_sUnion_of_mem h⟩
    intro x h
    obtain ⟨s, hs, hxs⟩ := mem_sUnion.mp h
    refine disjoint_left.mpr fun y hy h ↦ ?_
    obtain ⟨t, ht, hyt⟩ := mem_sUnion.mp h
    rcases hchain.total hs ht with hst | hts
    · exact disjoint_left.mp ((hc ht).2 x (hst hxs)) hy hyt
    exact disjoint_left.mp ((hc hs).2 x hxs) hy (hts hyt)
  choose M hm using maximal
  by_contra h
  have hmc (D) : (M D).Countable :=
    Classical.byContradiction fun hn ↦ h ⟨_, (hm D).1.1.trans sdiff_subset, hn, (hm D).1.2⟩
  let D : ℕ → Set α := Nat.rec ∅ fun _ T ↦ T ∪ M T ∪ ⋃ x ∈ M T, F x
  have hd (n) : (D n).Countable := by
    induction n with
    | zero => exact countable_empty
    | succ n ih =>
      exact (ih.union (hmc _)).union ((hmc (D n)).biUnion fun x _ ↦ (hf x).countable)
  have hmono : Monotone D := monotone_nat_of_le_succ fun _ ↦
    subset_union_left.trans subset_union_left
  obtain ⟨x, hxA, hn⟩ := not_subset.mp
    (show ¬ A ⊆ ⋃ n, D n from fun h ↦ ha ((countable_iUnion hd).mono h))
  have hn' (n) : x ∉ D n := fun h ↦ hn (mem_iUnion.mpr ⟨n, h⟩)
  have hit (n) : ∃ y ∈ M (D n), y ∈ F x := by
    by_contra! he
    have hadd : insert x (M (D n)) ∈ P (D n) := by
      refine ⟨insert_subset ⟨hxA, hn' n⟩ (hm _).1.1, ?_⟩
      intro y hy
      refine disjoint_left.mpr ?_
      rintro z hz (rfl | hmz)
      · rcases hy with rfl | hym
        · exact hx _ hz
        exact hn' (n + 1) (Or.inr (mem_iUnion₂.mpr ⟨y, hym, hz⟩))
      rcases hy with rfl | hym
      · exact he _ hmz hz
      exact disjoint_left.mp ((hm _).1.2 _ hym) hz hmz
    have hmem := (hm _).2 hadd (subset_insert _ _) (mem_insert _ _)
    exact hn' (n + 1) (Or.inl (Or.inr hmem))
  choose y hy hy' using hit
  have hne (n m : ℕ) (hlt : n < m) : y n ≠ y m := by
    intro he
    have hmem : y n ∈ D (n + 1) := Or.inl (Or.inr (hy n))
    exact ((hm _).1.1 (hy m)).2 (he ▸ hmono hlt hmem)
  have hi : Function.Injective y := by
    intro n m he
    rcases lt_trichotomy n m with h | h | h
    · exact (hne _ _ h he).elim
    · exact h
    exact (hne _ _ h he.symm).elim
  exact infinite_range_of_injective hi ((hf x).subset (range_subset_iff.mpr hy'))

/-- No refinement separating the vertices of one row can be point-countable. -/
theorem not_metaLindelof : ¬ MetaLindelofSpace Space := by
  classical
  intro h
  let U (x : Vertex) := (row \ {vertex x})ᶜ
  have ho (x) : IsOpen (U x) := (row_closed sdiff_subset).isOpen_compl
  have hu : ⋃₀ range U = univ := by
    refine eq_univ_of_forall fun z ↦ ?_
    by_cases hz : z ∈ row
    · obtain ⟨r, rfl⟩ := hz
      exact mem_sUnion.mpr ⟨_, mem_range_self (0, r), fun h ↦ h.2 rfl⟩
    exact mem_sUnion.mpr ⟨_, mem_range_self (0,0), fun h ↦ hz h.1⟩
  obtain ⟨V, hv, hp⟩ := h.refineCover _ (forall_mem_range.mpr ho) hu
  choose W hw hm using fun x ↦ mem_sUnion.mp
    ((hv 0).cover.symm ▸ mem_univ (vertex x) : vertex x ∈ ⋃₀ V 0)
  choose d F C hf hn hc hsub using fun x ↦ (op.mp ((hv 0).isOpen _ (hw x))).1 _ (hm x)
  let A : Set Vertex := {x | x.1 = 0}
  have ha : ¬ A.Countable := fun h ↦ by
    obtain ⟨_, hr⟩ := outside_level h 0
    exact hr rfl
  obtain ⟨S, hs, hnc, hfree⟩ := free_set A ha F hf hn
  choose t ht using fun x ↦ outside (hc x)
  let p (n) := leaf ⟨0, n, S, t⟩
  have he (x) (hx : x ∈ S) (y) (hy : vertex x ∈ W y) (hy' : y ∈ S) : x = y := by
    obtain ⟨_, ⟨z, rfl⟩, hz⟩ := (hv 0).refines _ (hw y)
    have aux (v : Vertex) (hv : v ∈ S) (h : vertex v ∈ W y) : v = z := by
      apply vertex.inj
      by_contra hn
      exact hz h ⟨⟨v.2, by rw [← show v.1 = 0 from hs hv]⟩, hn⟩
    exact (aux x hx hy).trans (aux y hy' (hm y)).symm
  have hi : Set.InjOn W S := fun x hx y hy h ↦ he _ hx _ (h ▸ hm x) hy
  apply hnc
  refine (Set.countable_of_injective_of_countable_image hi ?_)
  refine (countable_iUnion fun n ↦ hp (p n)).mono ?_
  rintro _ ⟨x, hx, rfl⟩
  refine mem_iUnion.mpr ⟨d x, hw x, hsub x ⟨?_, le_rfl, hx, hfree _ hx, ht _⟩⟩
  simp [show x.1 = 0 from hs hx]

end TopologyByExample.IncidenceChain
