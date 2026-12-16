/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Data.Finsupp.Defs
public import Mathlib.Data.Finsupp.Encodable
public import Mathlib.Data.Finsupp.Pointwise
public import Mathlib.Data.Nat.Pairing
public import Mathlib.Topology.Algebra.Monoid
public import Mathlib.Topology.Compactness.Compact
import Mathlib.Topology.DiscreteSubset
public import TopologyByExample.Operators.ConsolidatedPart04
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.General.Bundle06
public import TopologyByExample.Spaces.General.Bundle28
import all TopologyByExample.Spaces.General.Bundle28
import all TopologyByExample.Theorems.CompactHausdorffDyadicTheorems
public import TopologyByExample.Theorems.Compactness.Bundle01
public import TopologyByExample.Theorems.Compactness.Bundle06
public import TopologyByExample.Theorems.Compactness.Bundle07
import all TopologyByExample.Theorems.Compactness.Bundle07
public import TopologyByExample.Theorems.Connectedness.Bundle04
public import TopologyByExample.Theorems.Connectedness.Bundle07
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.General.Bundle08
import all TopologyByExample.Theorems.General.Bundle08
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.Separation.Bundle04

/-!
# `TopologyByExample.Spaces.General.Bundle29`

Consolidated from 10 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.IncidenceChain
section _Consolidated_001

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

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.AlephWords
section _Consolidated_002

/-!
# A k-network on finite words

Group cones by their threshold and the layer of the first letter
of their base. The last letter added at a given generation defines
a continuous projection on a closed family of sibling cones.
Finiteness of compact subsets of the letters makes this a k-network.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.BlockWords.Block

variable {B : Type} [TopologicalSpace B] (s : Block B)

open Space

/-- A closed discrete exhaustion of the letters, with no infinite compact set of letters. -/
structure Levels where
  /-- A sequence of subsets of the block. -/
  slab : ℕ → Set B
  /-- Each level consists of letters. -/
  avoids : ∀ n e, s.pole e ∉ slab n
  /-- The levels cover the letters. -/
  covers : ∀ a : s.Letter, ∃ n, a.val ∈ slab n
  /-- Every subset of a level is closed in the block. -/
  closed : ∀ n S, S ⊆ slab n → IsClosed S
  /-- Compact sets of letters are finite. -/
  finite : ∀ K : Set B, IsCompact K → (∀ e, s.pole e ∉ K) → K.Finite

private theorem shorter {P G : Set B} {w v : List s.Letter}
    (h : s.over P G w v) : w.length < v.length := by
  induction v with
  | nil => exact False.elim h
  | cons a v ih =>
    rcases h with ⟨rfl, _⟩ | ⟨_, h⟩
    · simp
    exact Nat.lt_succ_of_lt (ih h)

private theorem label {P G : Set B} {w : List s.Letter} {z : s.Space}
    (h : z ∈ s.cone P G w) :
    ∃ a : s.Letter, a.val ∈ G ∧ z ∈ s.cone P {a.val} w := by
  cases z with
  | dot _ => exact False.elim h
  | word v =>
    induction v with
    | nil => exact False.elim h
    | cons a v ih =>
      rcases h with ⟨rfl, ha⟩ | ⟨ha, h⟩
      · exact ⟨a, ha, Or.inl ⟨rfl, rfl⟩⟩
      obtain ⟨b, hb, he⟩ := ih h
      exact ⟨b, hb, Or.inr ⟨ha, he⟩⟩

private theorem label_mem {P G : Set B} {w : List s.Letter} {z : s.Space} {b : B}
    (h : z ∈ s.cone P {b} w) (hg : z ∈ s.cone P G w) : b ∈ G := by
  cases z with
  | dot _ => exact False.elim h
  | word v =>
    induction v with
    | nil => exact False.elim h
    | cons a v ih =>
      rcases h with ⟨rfl, hb⟩ | ⟨_, h⟩ <;> rcases hg with ⟨he, h'⟩ | ⟨_, h'⟩
      · exact (show a.val = b from hb) ▸ h'
      · exact (lt_irrefl _ (s.shorter h')).elim
      · subst v
        exact (lt_irrefl _ (s.shorter h)).elim
      exact ih h h'

private def branch (n : ℕ) : List s.Letter → Set s.Space
  | [] => ∅
  | a :: w => s.cone (s.tail true n) {a.val} w

private def ancestors : List s.Letter → Set (List s.Letter)
  | [] => ∅
  | a :: w => insert (a :: w) (ancestors w)

private theorem finite_ancestors (w : List s.Letter) : (s.ancestors w).Finite := by
  induction w with
  | nil => exact finite_empty
  | cons a w ih => exact ih.insert _

private theorem ancestor {P : Set B} {w v : List s.Letter} {a : s.Letter}
    (h : s.over P {a.val} w v) : a :: w ∈ s.ancestors v := by
  induction v with
  | nil => exact False.elim h
  | cons b v ih =>
    rcases h with ⟨rfl, h⟩ | ⟨_, h⟩
    · exact Or.inl (congrArg (fun x ↦ x :: v) (Subtype.ext (show b.val = a.val from h).symm))
    exact Or.inr (ih h)

private theorem meet {P Q G : Set B} {w v u : List s.Letter} {a : s.Letter}
    (h : s.over P {a.val} w u) (hu : s.over Q G v u) :
    a :: w ∈ s.ancestors v ∨ s.over Q G v (a :: w) := by
  induction u with
  | nil => exact False.elim h
  | cons b u ih =>
    rcases h with ⟨rfl, h⟩ | ⟨_, h⟩
    · have he : b = a := Subtype.ext h
      subst b
      exact Or.inr hu
    rcases hu with ⟨rfl, _⟩ | ⟨_, h'⟩
    · exact Or.inl (s.ancestor h)
    exact ih h h'

private theorem meets_root {n m : ℕ} {w u : List s.Letter} {a : s.Letter}
    (h : s.over (s.tail true m) {a.val} w u)
    (hu : s.rooted (s.tail true n) (s.tail false n) u) :
    a.val ∈ s.tail false n ∨ a.val ∈ s.tail true n := by
  induction u with
  | nil => exact False.elim h
  | cons b u ih =>
    rcases h with ⟨_, h⟩ | ⟨hb, h⟩
    · have he : b = a := Subtype.ext h
      subst b
      exact hu.imp_right And.left
    rcases hu with h' | ⟨_, h'⟩
    · exact (disjoint_left.mp (s.disjoint m n) hb h').elim
    exact ih h h'

private abbrev Index := (ℕ × ℕ) ⊕ ℕ ⊕ ℕ

private def layer (L : s.Levels) : Index → Set (Set s.Space)
  | .inl (m, n) => {U | ∃ a : s.Letter, a.val ∈ L.slab m ∧
      ∃ w, s.branch n (a :: w) = U}
  | .inr (.inl n) => {s.root (s.tail true n) (s.tail false n) n}
  | .inr (.inr i) => {{dot i}}

private theorem locallyFinite (L : s.Levels) (i) :
    LocallyFinite (fun b : s.layer L i ↦ (b : Set s.Space)) := by
  classical
  rcases i with ⟨m, n⟩ | (k | k)
  · obtain ⟨k, hk⟩ := s.avoid (L.closed m _ Subset.rfl) (L.avoids m)
    rintro (j | (_ | ⟨b, v⟩))
    · refine ⟨_, (s.dot_open j).mem_nhds rfl, finite_empty.subset ?_⟩
      rintro ⟨_, a, ha, w, rfl⟩ ⟨_, h, rfl⟩
      exact False.elim h
    · refine ⟨_, (s.open_root k).mem_nhds trivial, finite_empty.subset ?_⟩
      rintro ⟨_, a, ha, w, rfl⟩ ⟨(j|u), h, hu⟩
      · exact False.elim h
      exact False.elim ((s.meets_root h hu).elim
        (fun h ↦ disjoint_left.mp (hk false) h ha)
        (fun h ↦ disjoint_left.mp (hk true) h ha))
    let G := (L.slab m \ {b.val})ᶜ
    have hg : IsOpen G := (L.closed m _ sdiff_subset).isOpen_compl
    have hb : b.val ∈ G := fun h ↦ h.2 rfl
    have hfin := ((s.finite_ancestors v).insert (b :: v)).image (s.branch n)
    refine ⟨_, (s.open_cone hg k v).mem_nhds (Or.inl ⟨rfl, hb⟩),
      Set.Finite.of_finite_image (hfin.subset ?_) Subtype.val_injective.injOn⟩
    rintro _ ⟨⟨_, a, ha, w, rfl⟩, ⟨(j|u), h, hu⟩, rfl⟩
    · exact False.elim h
    refine ⟨a :: w, ?_, rfl⟩
    rcases s.meet h hu with hh | (⟨h', hg'⟩ | ⟨h', _⟩)
    · exact Or.inr hh
    · have he : a = b := Subtype.ext (by_contra fun he ↦ hg' ⟨ha, he⟩)
      exact Or.inl (by rw [h', he])
    exact (disjoint_left.mp (hk true) h' ha).elim
  · intro x
    refine ⟨univ, univ_mem, Set.Subsingleton.finite fun a _ b _ ↦ Subtype.ext ?_⟩
    exact (mem_singleton_iff.mp a.property).trans (mem_singleton_iff.mp b.property).symm
  intro x
  refine ⟨univ, univ_mem, Set.Subsingleton.finite fun a _ b _ ↦ Subtype.ext ?_⟩
  exact (mem_singleton_iff.mp a.property).trans (mem_singleton_iff.mp b.property).symm

private theorem local_cover (L : s.Levels) {K U : Set s.Space} (hk : IsCompact K)
    (hu : IsOpen U) {x : s.Space} (hx : x ∈ U) :
    ∃ V F, IsOpen V ∧ x ∈ V ∧ F ⊆ ⋃ i, s.layer L i ∧ F.Finite ∧ K ∩ V ⊆ ⋃₀ F ∧ ⋃₀ F ⊆ U := by
  obtain ⟨n, S, hs, hx, hsub⟩ := hu x hx
  rcases x with i | (_ | ⟨a, w⟩)
  · let V : Set s.Space := {dot i}
    refine ⟨V, {V}, s.dot_open _, rfl,
      singleton_subset_iff.mpr (mem_iUnion.mpr ⟨.inr (.inr i), rfl⟩), finite_singleton _, ?_⟩
    rw [sUnion_singleton]
    exact ⟨inter_subset_right, singleton_subset_iff.mpr (hsub hx)⟩
  · let V := s.root (s.tail true n) (s.tail false n) n
    refine ⟨V, {V}, s.open_root _, trivial,
      singleton_subset_iff.mpr (mem_iUnion.mpr ⟨.inr (.inl n), rfl⟩), finite_singleton _, ?_⟩
    rw [sUnion_singleton]
    exact ⟨inter_subset_right, (s.root_sub hs hx).trans hsub⟩
  obtain ⟨G, hg, ha, he, hG⟩ := s.patch_sub hs hx
  let P := closure (s.tail true (n + 1))
  let T := K ∩ s.cone P G w
  have hT : CompactSpace T :=
    isCompact_iff_compactSpace.mp (hk.inter_right (s.closed_cone hg.1 he n w))
  choose f hf hlabel using fun z : T ↦ s.label z.property.2
  have cont : Continuous (fun z ↦ (f z).val) := by
    apply continuous_iff_isClosed.mpr
    intro A hc
    have heq : (fun z ↦ (f z).val) ⁻¹' A = Subtype.val ⁻¹' s.cone P (G ∩ A) w := by
      ext z
      constructor
      · intro hz
        exact s.cone_mono Subset.rfl (singleton_subset_iff.mpr
          (show (f z).val ∈ G ∩ A from ⟨hf z, hz⟩)) w (hlabel z)
      exact fun hz ↦ (s.label_mem (hlabel z) hz).2
    rw [heq]
    exact (s.closed_cone (hg.1.inter hc) (fun e h ↦ he e h.1) n w).preimage
      continuous_subtypeVal
  have hf' : (range f).Finite := by
    have hfin := L.finite _ (isCompact_range cont) (by
      rintro e ⟨z, heq⟩
      exact (f z).property e heq)
    refine (hfin.preimage Subtype.val_injective.injOn).subset ?_
    rintro _ ⟨z, rfl⟩
    exact mem_range_self z
  let F := (fun b ↦ s.branch n (b :: w)) '' range f
  refine ⟨_, F, s.open_cone hg.2 (n + 1) w, Or.inl ⟨rfl, ha⟩, ?_, hf'.image _, ?_, ?_⟩
  · rintro _ ⟨b, _, rfl⟩
    obtain ⟨m, hm⟩ := L.covers b
    exact mem_iUnion.mpr ⟨.inl (m,n), b, hm, w, rfl⟩
  · intro z hz
    let t : T := ⟨z, hz.1, s.cone_mono subset_closure Subset.rfl w hz.2⟩
    refine mem_sUnion.mpr ⟨_, ⟨f t, mem_range_self t, rfl⟩, ?_⟩
    exact s.cone_mono (s.shrink true n) Subset.rfl w (hlabel t)
  apply sUnion_subset
  rintro _ ⟨_, ⟨t, rfl⟩, rfl⟩
  exact (s.cone_mono Subset.rfl (singleton_subset_iff.mpr (hf t)) w).trans (hG.trans hsub)

/-- A closed discrete exhaustion of the letters and finiteness of compact sets of
letters give a σ-locally finite k-network on the space of words. -/
theorem k_network (L : s.Levels) : SigmaLocallyFiniteKNetwork s.Space := by
  classical
  obtain ⟨g, hg⟩ := exists_surjective_nat Index
  refine ⟨fun n ↦ s.layer L (g n), ?_, fun _ ↦ s.locallyFinite L _⟩
  rw [hg.iUnion_comp]
  intro K hk U hu hku
  choose V F ho hv hs hf hc ht using fun x : K ↦ s.local_cover L hk hu (hku x.property)
  obtain ⟨I, hI⟩ := hk.elim_finite_subcover V ho
    (fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, hv _⟩)
  refine ⟨⋃ x ∈ I, F x, iUnion₂_subset fun x _ ↦ hs x, I.finite_toSet.biUnion
    (fun x _ ↦ hf x), ?_, ?_⟩
  · intro z hz
    obtain ⟨x, hx, hv⟩ := mem_iUnion₂.mp (hI hz)
    obtain ⟨A, ha, hm⟩ := mem_sUnion.mp (hc x ⟨hz, hv⟩)
    exact mem_sUnion.mpr ⟨A, mem_iUnion₂.mpr ⟨x, hx, ha⟩, hm⟩
  apply sUnion_subset
  intro A ha
  obtain ⟨x, _, hx⟩ := mem_iUnion₂.mp ha
  exact (subset_sUnion_of_mem hx).trans (ht x)

end TopologyByExample.BlockWords.Block

namespace TopologyByExample.AlephWords

open IncidenceChain IncidenceChain.Space

/-- Use the ends of the incidence chain with progressively narrower tails. -/
def block : BlockWords.Block IncidenceChain.Space where
  pole := pole
  tail e n := IncidenceChain.tail e (2 * n + 1 + 1) (2 * n + 1)
  op e n := by exact tail_open e (2 * n + 1)
  mem _ _ := by rfl
  shrink e n := by
    refine (closure_minimal ?_ (tail_closed e (2 * n + 2))).trans ?_ <;>
      apply tail_mono <;> omega
  dis := by
    apply disjoint_left.mpr
    rintro (_ | _ | _) h h' <;> simp [IncidenceChain.tail, ht] at * <;> grind
  basis e V hv he := by
    obtain ⟨m, hm⟩ := (IncidenceChain.op.mp hv).2 e he
    exact ⟨m.natAbs, (tail_mono (by omega) (by omega)).trans hm⟩
  patch a ha V hv hx := by
    cases a with
    | vertex x =>
      obtain ⟨n, F, C, hf, hx', hc, hsub⟩ := (IncidenceChain.op.mp hv).1 x hx
      exact ⟨_, ⟨patch_closed _ _ _ _, patch_open hf hx' hc⟩, rfl, hsub, fun _ h ↦ h⟩
    | leaf p =>
      exact ⟨_, ⟨leaf_closed p, leaf_open p⟩, rfl, singleton_subset_iff.mpr hx, by simp⟩
    | pole e => exact (ha e rfl).elim
  agree := same_ends

private def levels : block.Levels where
  slab := IncidenceChain.slab
  avoids _ _ h := h
  covers := by
    rintro ⟨(x | p | e), ha⟩
    · refine ⟨x.1.natAbs, ?_⟩
      change - (x.1.natAbs : ℤ) ≤ x.1 ∧ x.1 ≤ x.1.natAbs
      omega
    · let n := p.height.natAbs + p.depth
      refine ⟨n, ?_⟩
      change - (n : ℤ) ≤ p.height ∧ p.height ≤ n ∧ p.depth ≤ n
      unfold n
      omega
    exact (ha e rfl).elim
  closed _ _ h := closed_slab h
  finite _ hk he := finite_off_poles hk he

/-- Finite words over the vertices and leaves of the incidence chain,
with an additional sequence of isolated points. -/
abbrev Words := block.Space

instance : Nonempty block.Letter :=
  ⟨⟨vertex (0, 0), fun _ ↦ by simp [block]⟩⟩

/-- The incidence chain gives a regular Hausdorff space of words. -/
theorem regular : RegularSpace Words ∧ T2Space Words := block.regular

/-- The levels of the incidence chain give a σ-locally finite k-network. -/
theorem k_network : SigmaLocallyFiniteKNetwork Words := block.k_network levels

/-- The additional isolated sequence has no cozero complement. -/
theorem not_cozero : ¬ CozeroComplementedSpace Words := block.not_cozero

end TopologyByExample.AlephWords

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.CutChain
section _Consolidated_003

/-!
# A clopen basis without finite covering dimension

Remove the ends from the incidence chain. Colour marked vertices in
one row. For any shrinking of the corresponding finite cover, a free
set supplies one vertex of each colour whose required neighbourhoods
have a common leaf.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.CutChain

open IncidenceChain IncidenceChain.Space

/-- The subspace consisting of all vertices and leaves. -/
abbrev Core := {x : IncidenceChain.Space // ∀ e, x ≠ pole e}

private def node (v : Vertex) : Core := ⟨vertex v, fun _ ↦ by simp⟩

instance : Nontrivial Core :=
  ⟨node (0, 0), node (1, 0), by simp [node]⟩

/-- The vertex patches and singleton leaves form a clopen basis. -/
theorem zero : ZeroDimensionalSpace Core := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ ho ↦ ho.isOpen) fun z U hz ho ↦ ?_
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp ho
  rcases z with ⟨(x | p | e), he⟩
  · obtain ⟨n, F, C, hf, hx, hc, hs⟩ := (IncidenceChain.op.mp hv).1 x hz
    have h : IsClopen (patch x n F C) := ⟨patch_closed _ _ _ _, patch_open hf hx hc⟩
    exact ⟨_, h.preimage continuous_subtypeVal, rfl, preimage_mono hs⟩
  · have h : IsClopen ({leaf p} : Set IncidenceChain.Space) := ⟨leaf_closed _, leaf_open _⟩
    exact ⟨_, h.preimage continuous_subtypeVal, rfl,
      preimage_mono (singleton_subset_iff.mpr hz)⟩
  exact (he e rfl).elim

variable {m : ℕ}

private theorem avoid (g : Fin m → ℝ → Vertex) (hi : ∀ i, Function.Injective (g i))
    (F : Fin m → ℝ → Set Vertex) (hf : ∀ i x, (F i x).Finite)
    (hn : ∀ i x, g i x ∉ F i x) :
    ∃ r : Fin m → ℝ, ∀ i j, g j (r j) ∉ F i (r i) := by
  let D (x : ℝ) := (⋃ i, ⋃ j, g j ⁻¹' F i x) \ {x}
  have hd (x : ℝ) : (D x).Finite := (finite_iUnion fun i ↦
    finite_iUnion fun j ↦ (hf i x).preimage (hi j).injOn).sdiff
  obtain ⟨S, _, hs, hfree⟩ := free_set univ not_countable_univ D hd (by simp [D])
  have : Infinite S := Set.infinite_coe_iff.mpr (fun h ↦ hs h.countable)
  let r := Infinite.natEmbedding S
  refine ⟨fun i ↦ (r i).val, fun i j h ↦ ?_⟩
  by_cases he : i = j
  · subst j
    exact hn i _ h
  exact disjoint_left.mp (hfree _ (r i).property)
    ⟨mem_iUnion.mpr ⟨i, mem_iUnion.mpr ⟨j, h⟩⟩,
      fun hy ↦ he (Fin.ext (r.injective (Subtype.ext hy)).symm)⟩ (r j).property

open Cardinal in
private theorem colours (m : ℕ) :
    ∃ g : Fin m → ℝ → Vertex, (∀ i r, (g i r).1 = 0) ∧
      (∀ i, Function.Injective (g i)) ∧ ∀ i j x y, g i x = g j y → i = j := by
  obtain ⟨e⟩ := Cardinal.eq.mp (show #(ℝ × ℝ) = #ℝ by simp [mk_prod])
  refine ⟨fun i r ↦ (0, e (i.val, r)), fun _ _ ↦ rfl,
    fun i x y h ↦ (Prod.mk.inj (e.injective (congrArg Prod.snd h))).2,
    fun i j x y h ↦ Fin.ext ?_⟩
  exact Nat.cast_injective (R := ℝ) (Prod.mk.inj (e.injective (congrArg Prod.snd h))).1

private theorem common (g : Fin m → ℝ → Vertex) (hg : ∀ i r, (g i r).1 = 0)
    (hi : ∀ i, Function.Injective (g i)) (V : Fin m → Set Core) (ho : ∀ i, IsOpen (V i))
    (hv : ∀ i r, node (g i r) ∈ V i) : ∃ z : Core, ∀ i, z ∈ V i := by
  choose W hw he using fun i ↦ isOpen_induced_iff.mp (ho i)
  have hm (i r) : vertex (g i r) ∈ W i := by
    have h := hv i r
    rw [← he] at h
    exact h
  choose d F C hf hn hc hs using fun i r ↦ (IncidenceChain.op.mp (hw i)).1 _ (hm i r)
  obtain ⟨r, hr⟩ := avoid g hi F hf hn
  obtain ⟨t, ht⟩ := outside (countable_iUnion fun i ↦ hc i (r i))
  let S := range (fun i ↦ g i (r i))
  let p : Leaf := ⟨0, Finset.univ.sup (fun i ↦ d i (r i)), S, fun _ ↦ t⟩
  refine ⟨⟨leaf p, fun _ ↦ by simp⟩, fun i ↦ ?_⟩
  rw [← he]
  refine hs i (r i) ⟨?_, Finset.le_sup (f := fun i ↦ d i (r i)) (Finset.mem_univ i),
    mem_range_self i, disjoint_left.mpr ?_, fun h ↦ ht (mem_iUnion.mpr ⟨i, h⟩)⟩
  · simp [hg, p]
  rintro _ h ⟨j, rfl⟩
  exact hr i j h

/-- For each positive finite size there is an open cover whose every open
shrinking that covers the space has a common point. -/
theorem forced (m : ℕ) [NeZero m] :
    ∃ U : Fin m → Set Core, (∀ i, IsOpen (U i)) ∧ (⋃ i, U i) = univ ∧
      ∀ V : Fin m → Set Core, (∀ i, IsOpen (V i)) → (∀ i, V i ⊆ U i) →
        (⋃ i, V i) = univ → ∃ z : Core, ∀ i, z ∈ V i := by
  obtain ⟨g, hg, hi, sep⟩ := colours m
  let D (i : Fin m) := {z | ∃ j r, i ≠ j ∧ z = vertex (g j r)}
  refine ⟨fun i ↦ Subtype.val ⁻¹' (D i)ᶜ, fun i ↦ ?_, eq_univ_of_forall fun z ↦ ?_, ?_⟩
  · refine (row_closed (A := D i) ?_).isOpen_compl.preimage continuous_subtypeVal
    rintro _ ⟨j, r, _, rfl⟩
    exact ⟨(g j r).2, congrArg vertex (Prod.ext (hg j r).symm rfl)⟩
  · by_cases h : z.val ∈ D 0
    · obtain ⟨i, x, _, h⟩ := h
      refine mem_iUnion.mpr ⟨i, ?_⟩
      rintro ⟨j, y, hn, he⟩
      exact hn (sep i j x y (vertex.inj (h.symm.trans he)))
    exact mem_iUnion.mpr ⟨0, h⟩
  intro V ho hs hv
  refine common g hg hi V ho fun i r ↦ ?_
  obtain ⟨j, h⟩ := mem_iUnion.mp (hv.symm ▸ mem_univ (node (g i r)) : node (g i r) ∈ ⋃ j, V j)
  have he : j = i := by_contra fun hn ↦ hs j h ⟨i, r, hn, rfl⟩
  exact he ▸ h

/-- The multiplicity of finite open covers cannot be bounded under shrinking. -/
theorem not_finite_dimensional : ¬ FiniteDimensionalSpace Core := by
  intro h
  obtain ⟨n, hn⟩ := h.out
  obtain ⟨U, hu, hc, hf⟩ := forced (n + 2)
  obtain ⟨V, ho, hs, hv, hm⟩ := hn _ U hu hc
  obtain ⟨z, hz⟩ := hf V ho hs hv
  have hle := hm z
  rw [show {i | z ∈ V i} = univ from eq_univ_of_forall hz] at hle
  simp at hle

end TopologyByExample.CutChain

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.InfiniteSimplexWeakTopology
section _Consolidated_004

/-!
# The infinite simplex with the absorbing weak topology `A_∞`

`TopologyByExample.InfiniteSimplexWeak` is the infinite simplex `Δ^∞ = ⋃_n Δ^n` (finitely supported
nonnegative real sequences summing to `1`) endowed with the coarsening of the weak topology in which
every open neighbourhood of the `(n + 1)`-st vertex `z_{n+1}` contains all but finitely many points
of the previous face `Δ^n`.

The space is connected by embedded arcs (hence `T₁`, arc connected, path connected, and connected),
strategically Rothberger (hence Rothberger, Menger, and Lindelöf), separable, and hemicompact
(hence `σ`-compact), while failing to be compact, locally Hausdorff, or extremally disconnected.

## Main results

* `InfiniteSimplexWeak.embeddedArcConnected`
* `InfiniteSimplexWeak.wins_history`
* `InfiniteSimplexWeak.hemicompact`, `.not_compactSpace`
* `InfiniteSimplexWeak.separableSpace`
* `InfiniteSimplexWeak.not_locallyHausdorffSpace`, `.not_extremallyDisconnected`

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample

namespace InfiniteSimplexWeakAux

/-- Points of the infinite simplex `Δ^∞`: finitely supported nonnegative real sequences summing
to `1`. -/
abbrev SimplexPt : Type :=
  {f : ℕ →₀ ℝ // (∀ i, 0 ≤ f i) ∧ f.sum (fun _ r ↦ r) = 1}

/-- The standard Euclidean `n`-simplex `Δ^n`. -/
abbrev StdSimplex (n : ℕ) : Type :=
  {v : Fin (n + 1) → ℝ // (∀ i, 0 ≤ v i) ∧ ∑ i, v i = 1}

/-- Embedding of the standard `n`-simplex `Δ^n` into `Δ^∞`. -/
def embed (n : ℕ) (v : StdSimplex n) : SimplexPt :=
  ⟨Finsupp.onFinset (Finset.range (n + 1))
    (fun k ↦ if h : k < n + 1 then v.val ⟨k, h⟩ else 0)
    (fun k hk ↦ by
      rw [Finset.mem_range]
      by_contra h
      exact hk (dite_eq_right_iff.2 fun h' ↦ (h h').elim)),
    by
      intro i
      simp only [Finsupp.onFinset_apply]
      split_ifs with h
      · exact v.property.1 ⟨i, h⟩
      · exact le_rfl,
    by
      rw [Finsupp.sum_of_support_subset _ (Finsupp.support_onFinset_subset) _ (fun _ _ ↦ rfl)]
      rw [Finset.sum_range]
      simp only [Finsupp.onFinset_apply, Fin.isLt, ↓reduceDIte]
      exact v.property.2⟩

theorem embed_apply (n : ℕ) (v : StdSimplex n) (k : ℕ) :
    (embed n v).val k = if h : k < n + 1 then v.val ⟨k, h⟩ else 0 :=
  rfl

theorem embed_injective (n : ℕ) : Function.Injective (embed n) := by
  intro v₁ v₂ h
  apply Subtype.ext
  funext i
  have h1 := congrArg (fun x : SimplexPt ↦ x.val i.val) h
  simp only [embed_apply, i.isLt, ↓reduceDIte] at h1
  exact h1

/-- The `n`-th vertex `z_n` of `Δ^∞`. -/
def vertex (n : ℕ) : SimplexPt :=
  ⟨Finsupp.single n 1,
    fun i ↦ by
      by_cases h : i = n
      · subst h; simp
      · rw [Finsupp.single_eq_of_ne h],
    by exact Finsupp.sum_single_index rfl⟩

theorem vertex_apply (n k : ℕ) : (vertex n).val k = if n = k then 1 else 0 := by
  simp [vertex, Finsupp.single_apply]

theorem vertex_injective : Function.Injective vertex := by
  intro m n h
  have h1 := congrArg (fun x : SimplexPt ↦ x.val m) h
  simp only [vertex_apply, ↓reduceIte] at h1
  by_contra hne
  rw [ite_eq_right_iff.2 fun h' ↦ (hne h'.symm).elim] at h1
  norm_num at h1

/-- The `n`-th finite face `Δ^n ⊆ Δ^∞`. -/
def face (n : ℕ) : Set SimplexPt := {x | ∀ i, n < i → x.val i = 0}

theorem mem_face_iff {n : ℕ} {x : SimplexPt} : x ∈ face n ↔ ∀ i, n < i → x.val i = 0 := Iff.rfl

theorem range_embed_eq_face (n : ℕ) : range (embed n) = face n := by
  ext x
  constructor
  · rintro ⟨v, rfl⟩ i hi
    simp [embed_apply, not_lt.2 (Nat.succ_le_of_lt hi)]
  · intro hx
    let v : StdSimplex n := ⟨fun i ↦ x.val i.val, fun i ↦ x.property.1 i.val, by
      have hsub : x.val.support ⊆ Finset.range (n + 1) := by
        intro k hk
        rw [Finset.mem_range]
        by_contra h
        exact Finsupp.mem_support_iff.1 hk (hx k (Nat.lt_of_succ_le (not_lt.1 h)))
      have hsum := Finsupp.sum_of_support_subset x.val hsub (fun _ r ↦ r) (fun _ _ ↦ rfl)
      rw [← Finset.sum_range, ← hsum, x.property.2]⟩
    refine ⟨v, Subtype.ext ?_⟩
    ext k
    rw [embed_apply]
    split_ifs with hk
    · rfl
    · exact (hx k (Nat.lt_of_succ_le (not_lt.1 hk))).symm

theorem exists_mem_face (x : SimplexPt) : ∃ n : ℕ, x ∈ face n := by
  refine ⟨x.val.support.sup id, fun i hi ↦ ?_⟩
  by_contra hne
  have hle : i ≤ x.val.support.sup id := Finset.le_sup (f := id) (Finsupp.mem_support_iff.2 hne)
  exact not_le.2 hi hle

theorem vertex_mem_face_iff {m n : ℕ} : vertex m ∈ face n ↔ m ≤ n := by
  constructor
  · intro hm
    by_contra hgt
    have := hm m (not_le.1 hgt)
    simp [vertex_apply] at this
  · intro hle i hi
    rw [vertex_apply, ite_eq_right_iff.2 (by omega)]

theorem face_mono {m n : ℕ} (h : m ≤ n) : face m ⊆ face n :=
  fun _ hx i hi ↦ hx i (lt_of_le_of_lt h hi)

/-- Standard inclusion `Δ^m → Δ^n` for `m ≤ n`. -/
def stdInc {m n : ℕ} (h : m ≤ n) (v : StdSimplex m) : StdSimplex n :=
  ⟨fun i ↦ if hi : i.val < m + 1 then v.val ⟨i.val, hi⟩ else 0,
    fun i ↦ by
      dsimp only
      split_ifs with hi
      · exact v.property.1 ⟨i.val, hi⟩
      · exact le_rfl,
    by
      have hfilt : (∑ i : Fin (n + 1), if hi : i.val < m + 1 then v.val ⟨i.val, hi⟩ else 0) =
          ∑ i ∈ Finset.univ.filter (fun i : Fin (n + 1) ↦ i.val < m + 1),
            if hi : i.val < m + 1 then v.val ⟨i.val, hi⟩ else 0 := by
        symm
        refine Finset.sum_subset (Finset.filter_subset _ _) fun i _ hi ↦ ?_
        have hnot : ¬ (i.val < m + 1) := by simpa using hi
        exact dite_eq_right_iff.2 fun h' ↦ (hnot h').elim
      rw [hfilt]
      have hsum : (∑ i ∈ Finset.univ.filter (fun i : Fin (n + 1) ↦ i.val < m + 1),
            if hi : i.val < m + 1 then v.val ⟨i.val, hi⟩ else 0) =
          ∑ j : Fin (m + 1), v.val j := by
        refine Finset.sum_bij (fun i hi ↦ ⟨i.val, (Finset.mem_filter.1 hi).2⟩)
          (fun _ _ ↦ Finset.mem_univ _)
          (fun _ _ _ _ h ↦ Fin.ext (congrArg (fun x : Fin (m + 1) ↦ x.val) h))
          (fun j _ ↦ ⟨⟨j.val, lt_of_lt_of_le j.isLt (Nat.succ_le_succ h)⟩,
            Finset.mem_filter.2 ⟨Finset.mem_univ _, j.isLt⟩, rfl⟩)
          (fun i hi ↦ by
            have hlt : i.val < m + 1 := (Finset.mem_filter.1 hi).2
            simp only [hlt, ↓reduceDIte])
      rw [hsum, v.property.2]⟩

theorem continuous_stdInc {m n : ℕ} (h : m ≤ n) : Continuous (stdInc h) := by
  refine Continuous.subtype_mk (continuous_pi fun i ↦ ?_) _
  by_cases hi : i.val < m + 1
  · simp only [hi, ↓reduceDIte]
    exact (continuous_apply (⟨i.val, hi⟩ : Fin (m + 1))).comp continuous_subtypeVal
  · simp only [hi, ↓reduceDIte]
    exact continuous_const

theorem embed_stdInc {m n : ℕ} (h : m ≤ n) (v : StdSimplex m) :
    embed n (stdInc h v) = embed m v := by
  apply Subtype.ext
  ext k
  simp only [embed_apply, stdInc]
  by_cases h1 : k < n + 1 <;> by_cases h2 : k < m + 1
  · simp only [h1, h2, ↓reduceDIte]
  · simp only [h1, h2, ↓reduceDIte]
  · exact absurd (lt_of_lt_of_le h2 (Nat.succ_le_succ h)) h1
  · simp only [h1, h2, ↓reduceDIte]

/-- `StdSimplex n` is compact. -/
instance compactSpace_stdSimplex (n : ℕ) : CompactSpace (StdSimplex n) := by
  rw [← isCompact_univ_iff]
  have hsub : IsCompact {v : Fin (n + 1) → ℝ | (∀ i, 0 ≤ v i) ∧ ∑ i, v i = 1} := by
    have hbox : IsCompact (Set.pi Set.univ fun _ : Fin (n + 1) ↦ Set.Icc (0 : ℝ) 1) :=
      isCompact_univ_pi fun _ ↦ isCompact_Icc
    refine hbox.of_isClosed_subset ?_ ?_
    · have hsum_cont : Continuous (fun v : Fin (n + 1) → ℝ ↦ ∑ i, v i) := by fun_prop
      have hcl : IsClosed ((⋂ i : Fin (n + 1), {v : Fin (n + 1) → ℝ | 0 ≤ v i}) ∩
          {v : Fin (n + 1) → ℝ | ∑ i, v i = 1}) :=
        (isClosed_iInter fun i ↦ isClosed_le continuous_const (continuous_apply i)).inter
          (isClosed_eq hsum_cont continuous_const)
      have heq : {v : Fin (n + 1) → ℝ | (∀ i, 0 ≤ v i) ∧ ∑ i, v i = 1} =
          (⋂ i : Fin (n + 1), {v : Fin (n + 1) → ℝ | 0 ≤ v i}) ∩
          {v : Fin (n + 1) → ℝ | ∑ i, v i = 1} := by
        ext v; simp
      rw [heq]
      exact hcl
    · intro v ⟨hv0, hv1⟩ i _
      refine ⟨hv0 i, ?_⟩
      have hle : v i ≤ ∑ j : Fin (n + 1), v j :=
        Finset.single_le_sum (fun j _ ↦ hv0 j) (Finset.mem_univ i)
      linarith
  exact isCompact_iff_isCompact_univ.1 hsub

/-- Weakly open sets of `Δ^∞`: open on every finite face `Δ^n`. -/
def IsWeakOpen (U : Set SimplexPt) : Prop :=
  ∀ n : ℕ, IsOpen (embed n ⁻¹' U)

theorem isWeakOpen_univ : IsWeakOpen univ := fun _ ↦ isOpen_univ

theorem isWeakOpen_inter {U V : Set SimplexPt} (hU : IsWeakOpen U) (hV : IsWeakOpen V) :
    IsWeakOpen (U ∩ V) := fun n ↦ (hU n).inter (hV n)

theorem isWeakOpen_sUnion {S : Set (Set SimplexPt)} (hS : ∀ U ∈ S, IsWeakOpen U) :
    IsWeakOpen (⋃₀ S) := fun n ↦ by
  rw [preimage_sUnion]
  exact isOpen_biUnion fun U hU ↦ hS U hU n

/-- A set whose intersection with every `face n` is finite has weakly open complement. -/
theorem isWeakOpen_compl_of_finite_inter {S : Set SimplexPt}
    (hS : ∀ n : ℕ, (S ∩ face n).Finite) : IsWeakOpen Sᶜ := by
  intro n
  rw [preimage_compl]
  refine Set.Finite.isClosed ?_ |>.isOpen_compl
  have hsub : embed n ⁻¹' S ⊆ embed n ⁻¹' (S ∩ face n) := fun v hv ↦
    ⟨hv, range_embed_eq_face n ▸ mem_range_self v⟩
  exact ((hS n).preimage (embed_injective n).injOn).subset hsub

/-- The set of vertices meets each `face n` finitely. -/
theorem range_vertex_inter_face_finite (n : ℕ) : (range vertex ∩ face n).Finite := by
  refine ((Finset.range (n + 1)).finite_toSet.image vertex).subset ?_
  rintro _ ⟨⟨m, rfl⟩, hm⟩
  exact ⟨m, Finset.mem_range.2 (Nat.lt_succ_of_le (vertex_mem_face_iff.1 hm)), rfl⟩

/-- The `k`-th coordinate function is weakly continuous (its preimage of any open set is weakly
open). -/
theorem isWeakOpen_coord {k : ℕ} {O : Set ℝ} (hO : IsOpen O) :
    IsWeakOpen {x : SimplexPt | x.val k ∈ O} := by
  intro n
  change IsOpen {v : StdSimplex n | (embed n v).val k ∈ O}
  by_cases hk : k < n + 1
  · have hcont : Continuous (fun v : StdSimplex n ↦ (embed n v).val k) := by
      simp only [embed_apply, hk, ↓reduceDIte]
      exact (continuous_apply (⟨k, hk⟩ : Fin (n + 1))).comp continuous_subtypeVal
    exact hO.preimage hcont
  · have hcont : Continuous (fun v : StdSimplex n ↦ (embed n v).val k) := by
      simp only [embed_apply, hk, ↓reduceDIte]
      exact continuous_const
    exact hO.preimage hcont

/-- The absorbing weak topology on `Δ^∞`. -/
@[instance_reducible]
def absorbingWeakTopology : TopologicalSpace SimplexPt where
  IsOpen U := IsWeakOpen U ∧ ∀ n : ℕ, vertex (n + 1) ∈ U → (face n \ U).Finite
  isOpen_univ := ⟨isWeakOpen_univ, fun _ _ ↦ by simp⟩
  isOpen_inter U V hU hV :=
    ⟨isWeakOpen_inter hU.1 hV.1, fun n ⟨hnU, hnV⟩ ↦ by
      rw [sdiff_inter]
      exact (hU.2 n hnU).union (hV.2 n hnV)⟩
  isOpen_sUnion S hS :=
    ⟨isWeakOpen_sUnion fun U hU ↦ (hS U hU).1, fun n ⟨U, hUS, hnU⟩ ↦
      ((hS U hUS).2 n hnU).subset (sdiff_subset_sdiff_right (subset_sUnion_of_mem hUS))⟩

end InfiniteSimplexWeakAux

open InfiniteSimplexWeakAux

/-- The infinite simplex `Δ^∞` with the weak topology coarsened so that every open neighbourhood of
the `(n + 1)`-st vertex contains all but finitely many points of the previous face `Δ^n`. -/
abbrev InfiniteSimplexWeak : Type :=
  WithTopology SimplexPt absorbingWeakTopology

namespace InfiniteSimplexWeak

/-- The identity map from `SimplexPt` to `InfiniteSimplexWeak`. -/
abbrev toX : SimplexPt → InfiniteSimplexWeak := WithTopology.toTopology _

/-- The identity map from `InfiniteSimplexWeak` to `SimplexPt`. -/
abbrev ofX : InfiniteSimplexWeak → SimplexPt := WithTopology.ofTopology

theorem toX_injective : Function.Injective toX := WithTopology.toTopology_injective _

theorem ofX_injective : Function.Injective ofX := WithTopology.ofTopology_injective _

theorem isOpen_iff {U : Set InfiniteSimplexWeak} :
    IsOpen U ↔ IsWeakOpen (toX ⁻¹' U) ∧
      ∀ n : ℕ, vertex (n + 1) ∈ toX ⁻¹' U → (face n \ toX ⁻¹' U).Finite :=
  Iff.rfl

theorem continuous_embed (n : ℕ) : Continuous (fun v : StdSimplex n ↦ toX (embed n v)) :=
  continuous_def.2 fun _ hU ↦ (isOpen_iff.1 hU).1 n

instance : Nonempty InfiniteSimplexWeak := ⟨toX (vertex 0)⟩

instance : Nontrivial InfiniteSimplexWeak :=
  ⟨⟨toX (vertex 0), toX (vertex 1), toX_injective.ne (vertex_injective.ne (by norm_num))⟩⟩

/-- Every finite face `Δ^n` is compact in `InfiniteSimplexWeak`. -/
theorem isCompact_face (n : ℕ) : IsCompact (toX '' face n) := by
  rw [← range_embed_eq_face n, ← range_comp]
  exact isCompact_range (continuous_embed n)

/-- The space is hemicompact, witnessed by the finite faces `Δ^n`. -/
instance hemicompact : CompactTests.Hemicompact InfiniteSimplexWeak := by
  classical
  refine ⟨⟨fun n ↦ toX '' face n, isCompact_face, fun A hA ↦ ?_⟩⟩
  by_contra hnot
  push Not at hnot
  -- Build a sequence `s : ℕ → SimplexPt` in `toX ⁻¹' A` with `s (k + 1) ∉ face (maxSupp (s k))`.
  have hstep : ∀ n : ℕ, ∃ x ∈ toX ⁻¹' A, x ∉ face n := by
    intro n
    have h := hnot n
    rw [not_subset] at h
    obtain ⟨z, hzA, hznot⟩ := h
    exact ⟨ofX z, hzA, fun hf ↦ hznot ⟨ofX z, hf, rfl⟩⟩
  let maxSupp : SimplexPt → ℕ := fun x ↦ x.val.support.sup id
  let s : ℕ → SimplexPt := Nat.rec (hstep 0).choose fun _ prev ↦ (hstep (maxSupp prev)).choose
  have hsA : ∀ k, s k ∈ toX ⁻¹' A := by
    intro k
    cases k with
    | zero => exact (hstep 0).choose_spec.1
    | succ k => exact (hstep (maxSupp (s k))).choose_spec.1
  have hs_gt : ∀ k, maxSupp (s k) < maxSupp (s (k + 1)) := by
    intro k
    have hnotf : s (k + 1) ∉ face (maxSupp (s k)) := (hstep (maxSupp (s k))).choose_spec.2
    rw [mem_face_iff] at hnotf
    push Not at hnotf
    obtain ⟨i, hi, hne⟩ := hnotf
    exact lt_of_lt_of_le hi (Finset.le_sup (f := id) (Finsupp.mem_support_iff.2 hne))
  have hmax_strictMono : StrictMono (fun k ↦ maxSupp (s k)) :=
    strictMono_nat_of_lt_succ hs_gt
  have hs_inj : Function.Injective s := fun a b hab ↦
    hmax_strictMono.injective (congrArg maxSupp hab)
  set S : Set SimplexPt := range s
  set Z : Set SimplexPt := range vertex
  have hS_fin : ∀ n : ℕ, (S ∩ face n).Finite := by
    intro n
    refine ((Finset.range (n + 1)).finite_toSet.image s).subset ?_
    rintro _ ⟨⟨k, rfl⟩, hkf⟩
    have hle : maxSupp (s k) ≤ n := Finset.sup_le fun i hi ↦ by
      by_contra hgt
      exact Finsupp.mem_support_iff.1 hi (hkf i (not_le.1 hgt))
    have hk_le : k ≤ maxSupp (s k) := hmax_strictMono.id_le k
    exact ⟨k, Finset.mem_range.2 (Nat.lt_succ_of_le (hk_le.trans hle)), rfl⟩
  have hSZ_fin : ∀ n : ℕ, ((S ∪ Z) ∩ face n).Finite := by
    intro n
    rw [union_inter_distrib_right]
    exact (hS_fin n).union (range_vertex_inter_face_finite n)
  -- Open cover of `InfiniteSimplexWeak` indexed by `Unit ⊕ ℕ ⊕ ℕ`:
  -- `U₀ = (S ∪ Z)ᶜ`, `V k = ((S \ {s k}) ∪ (Z \ {s k}))ᶜ`, `W m = (S ∪ (Z \ {vertex m}))ᶜ`.
  let U : Unit ⊕ ℕ ⊕ ℕ → Set InfiniteSimplexWeak
    | Sum.inl () => ofX ⁻¹' (S ∪ Z)ᶜ
    | Sum.inr (Sum.inl k) => ofX ⁻¹' ((S \ {s k}) ∪ (Z \ {s k}))ᶜ
    | Sum.inr (Sum.inr m) => ofX ⁻¹' (S ∪ (Z \ {vertex m}))ᶜ
  have hU_open : ∀ idx, IsOpen (U idx) := by
    rintro (⟨⟩ | k | m)
    · rw [isOpen_iff]
      refine ⟨isWeakOpen_compl_of_finite_inter hSZ_fin, fun n hn ↦ ?_⟩
      exact (hn (Or.inr (mem_range_self _))).elim
    · rw [isOpen_iff]
      have hsub : (S \ {s k}) ∪ (Z \ {s k}) ⊆ S ∪ Z := union_subset_union sdiff_subset sdiff_subset
      refine ⟨isWeakOpen_compl_of_finite_inter fun n ↦
        (hSZ_fin n).subset (inter_subset_inter_left _ hsub), fun n _ ↦ ?_⟩
      change (face n \ ((S \ {s k}) ∪ (Z \ {s k}))ᶜ).Finite
      rw [sdiff_compl, inter_comm]
      exact (hSZ_fin n).subset (inter_subset_inter_left _ hsub)
    · rw [isOpen_iff]
      have hsub : S ∪ (Z \ {vertex m}) ⊆ S ∪ Z := union_subset_union Subset.rfl sdiff_subset
      refine ⟨isWeakOpen_compl_of_finite_inter fun n ↦
        (hSZ_fin n).subset (inter_subset_inter_left _ hsub), fun n _ ↦ ?_⟩
      change (face n \ (S ∪ (Z \ {vertex m}))ᶜ).Finite
      rw [sdiff_compl, inter_comm]
      exact (hSZ_fin n).subset (inter_subset_inter_left _ hsub)
  have hU_cov : A ⊆ ⋃ idx, U idx := by
    intro z _
    rcases Classical.em (ofX z ∈ S) with hzS | hzS
    · obtain ⟨k, hk⟩ := hzS
      refine mem_iUnion.2 ⟨Sum.inr (Sum.inl k), ?_⟩
      change ofX z ∉ (S \ {s k}) ∪ (Z \ {s k})
      rintro (⟨_, hne⟩ | ⟨_, hne⟩) <;> exact hne hk.symm
    · rcases Classical.em (ofX z ∈ Z) with hzZ | hzZ
      · obtain ⟨m, hm⟩ := hzZ
        refine mem_iUnion.2 ⟨Sum.inr (Sum.inr m), ?_⟩
        change ofX z ∉ S ∪ (Z \ {vertex m})
        rintro (h1 | ⟨_, hne⟩)
        · exact hzS h1
        · exact hne hm.symm
      · refine mem_iUnion.2 ⟨Sum.inl (), ?_⟩
        change ofX z ∉ S ∪ Z
        rintro (h1 | h2)
        · exact hzS h1
        · exact hzZ h2
  obtain ⟨t, ht⟩ := hA.elim_finite_subcover U hU_open hU_cov
  let ks : Finset ℕ := t.biUnion fun idx ↦ match idx with
    | Sum.inr (Sum.inl k) => {k}
    | _ => ∅
  let k : ℕ := ks.sup id + 1
  have hk_not : (Sum.inr (Sum.inl k) : Unit ⊕ ℕ ⊕ ℕ) ∉ t := by
    intro hmem
    have h1 : k ∈ ks :=
      Finset.mem_biUnion.2 ⟨Sum.inr (Sum.inl k), hmem, Finset.mem_singleton_self k⟩
    have h2 : k ≤ ks.sup id := Finset.le_sup (f := id) h1
    omega
  obtain ⟨idx, hidxt, hmem⟩ := mem_iUnion₂.1 (ht (hsA k))
  rcases idx with ⟨⟩ | j | m
  · change s k ∉ S ∪ Z at hmem
    exact hmem (Or.inl (mem_range_self k))
  · change s k ∉ (S \ {s j}) ∪ (Z \ {s j}) at hmem
    have hjk : k ≠ j := fun h ↦ hk_not (h ▸ hidxt)
    exact hmem (Or.inl ⟨mem_range_self k, hs_inj.ne hjk⟩)
  · change s k ∉ S ∪ (Z \ {vertex m}) at hmem
    exact hmem (Or.inl (mem_range_self k))

/-- The space is not compact. -/
theorem not_compactSpace : ¬ CompactSpace InfiniteSimplexWeak := by
  intro hcomp
  let Z : Set SimplexPt := range vertex
  let U : ℕ → Set InfiniteSimplexWeak := fun n ↦
    ofX ⁻¹' ({x : SimplexPt | (1 / 2 : ℝ) < ∑ i ∈ Finset.range (n + 1), x.val i} \
      (Z \ {vertex n}))
  have hU_open : ∀ n, IsOpen (U n) := by
    intro n
    rw [isOpen_iff]
    constructor
    · intro m
      have hsum_open : IsOpen (embed m ⁻¹'
          {x : SimplexPt | (1 / 2 : ℝ) < ∑ i ∈ Finset.range (n + 1), x.val i}) := by
        have hcoord : ∀ i : ℕ, Continuous (fun v : StdSimplex m ↦ (embed m v).val i) := fun i ↦ by
          by_cases hi : i < m + 1
          · simp only [embed_apply, hi, ↓reduceDIte]
            exact (continuous_apply (⟨i, hi⟩ : Fin (m + 1))).comp continuous_subtypeVal
          · simp only [embed_apply, hi, ↓reduceDIte]
            exact continuous_const
        have hcont : Continuous (fun v : StdSimplex m ↦
            ∑ i ∈ Finset.range (n + 1), (embed m v).val i) := by
          have := hcoord; fun_prop
        exact isOpen_lt continuous_const hcont
      have hZ_open : IsOpen (embed m ⁻¹' (Z \ {vertex n})ᶜ) :=
        isWeakOpen_compl_of_finite_inter
          (fun r ↦ (range_vertex_inter_face_finite r).subset
            (inter_subset_inter_left _ sdiff_subset)) m
      change IsOpen (embed m ⁻¹'
        ({x : SimplexPt | (1 / 2 : ℝ) < ∑ i ∈ Finset.range (n + 1), x.val i} ∩
          (Z \ {vertex n})ᶜ))
      rw [preimage_inter]
      exact hsum_open.inter hZ_open
    · intro m hm
      have hmn : m + 1 = n := by
        by_contra hne
        exact hm.2 ⟨mem_range_self (m + 1), vertex_injective.ne hne⟩
      subst hmn
      refine (range_vertex_inter_face_finite m).subset ?_
      rintro x ⟨hxf, hxnot⟩
      have hsum1 : ∑ i ∈ Finset.range (m + 1 + 1), x.val i = 1 := by
        have hsub : x.val.support ⊆ Finset.range (m + 1 + 1) := by
          intro k hk
          rw [Finset.mem_range]
          by_contra h
          exact Finsupp.mem_support_iff.1 hk (hxf k (by omega))
        rw [← Finsupp.sum_of_support_subset x.val hsub (fun _ r ↦ r) (fun _ _ ↦ rfl), x.property.2]
      have hxZ : x ∈ Z \ {vertex (m + 1)} := by
        by_contra hnotZ
        exact hxnot ⟨show (1 / 2 : ℝ) < ∑ i ∈ Finset.range (m + 1 + 1), x.val i by linarith, hnotZ⟩
      exact ⟨hxZ.1, hxf⟩
  have hU_cov : (univ : Set InfiniteSimplexWeak) ⊆ ⋃ n, U n := by
    intro z _
    let n : ℕ := (ofX z).val.support.sup id
    refine mem_iUnion.2 ⟨n, ?_⟩
    have hsum1 : ∑ i ∈ Finset.range (n + 1), (ofX z).val i = 1 := by
      have hsub : (ofX z).val.support ⊆ Finset.range (n + 1) := fun k hk ↦
        Finset.mem_range.2 (Nat.lt_succ_of_le (Finset.le_sup (f := id) hk))
      rw [← Finsupp.sum_of_support_subset (ofX z).val hsub (fun _ r ↦ r) (fun _ _ ↦ rfl),
        (ofX z).property.2]
    refine ⟨show (1 / 2 : ℝ) < ∑ i ∈ Finset.range (n + 1), (ofX z).val i by linarith, ?_⟩
    rintro ⟨⟨m, hm⟩, hne⟩
    have hmn : m = n := by
      dsimp [n]
      rw [← hm]
      have hsupp : (vertex m).val.support = {m} := by
        ext k
        simp [Finsupp.mem_support_iff, vertex_apply, eq_comm]
      simp [hsupp]
    exact hne (hmn ▸ hm.symm)
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover U hU_open hU_cov
  let M : ℕ := t.sup id + 1
  obtain ⟨n, hnt, hnM⟩ := mem_iUnion₂.1 (ht (mem_univ (toX (vertex M))))
  have hn_lt : n < M := Nat.lt_succ_of_le (Finset.le_sup (f := id) hnt)
  have hsum0 : ∑ i ∈ Finset.range (n + 1), (vertex M).val i = 0 :=
    Finset.sum_eq_zero fun i hi ↦ by
      rw [vertex_apply, ite_eq_right_iff.2 (by rw [Finset.mem_range] at hi; omega)]
  have hgt : (1 / 2 : ℝ) < ∑ i ∈ Finset.range (n + 1), (vertex M).val i := hnM.1
  linarith

/-- The space is not locally Hausdorff: every neighbourhood of `vertex 2` contains all but finitely
many points of `face 1`, and no point of `face 1` can be separated from `vertex 2`. -/
theorem not_locallyHausdorffSpace : ¬ LocallyHausdorffSpace InfiniteSimplexWeak := by
  intro h
  obtain ⟨N, hNnhds, hNt2⟩ := h.out (toX (vertex 2))
  obtain ⟨U, hUN, hUopen, h2U⟩ := mem_nhds_iff.1 hNnhds
  have hfin : (face 1 \ toX ⁻¹' U).Finite := (isOpen_iff.1 hUopen).2 1 h2U
  -- Construct an infinite family in `face 1`: `t • e_0 + (1 - t) • e_1` for `t ∈ (0, 1)`.
  let seg : Ioo (0 : ℝ) 1 → StdSimplex 1 := fun t ↦
    ⟨fun i ↦ if i.val = 0 then t.val else 1 - t.val,
      fun i ↦ by
        dsimp only
        split_ifs
        · exact le_of_lt t.property.1
        · exact le_of_lt (sub_pos.2 t.property.2),
      by simp [Fin.sum_univ_two]⟩
  have hseg_inj : Function.Injective seg := fun a b hab ↦ by
    have := congrArg (fun v : StdSimplex 1 ↦ v.val 0) hab
    simpa [seg] using Subtype.ext this
  have hIoo_inf : (univ : Set (Ioo (0 : ℝ) 1)).Infinite :=
    Set.infinite_univ_iff.2 (Set.Ioo_infinite zero_lt_one).to_subtype
  have hne : ∃ t : Ioo (0 : ℝ) 1, embed 1 (seg t) ∈ toX ⁻¹' U := by
    by_contra hall
    push Not at hall
    have hsub : range (fun t ↦ embed 1 (seg t)) ⊆ face 1 \ toX ⁻¹' U := by
      rintro _ ⟨t, rfl⟩
      exact ⟨show embed 1 (seg t) ∈ face 1 from range_embed_eq_face 1 ▸ ⟨seg t, rfl⟩, hall t⟩
    exact hIoo_inf ((hfin.subset hsub).preimage
      ((embed_injective 1).comp hseg_inj).injOn |>.subset fun t _ ↦
        show embed 1 (seg t) ∈ range (fun s ↦ embed 1 (seg s)) from ⟨t, rfl⟩)
  obtain ⟨t, htU⟩ := hne
  let y : InfiniteSimplexWeak := toX (embed 1 (seg t))
  have hy_ne : (⟨toX (vertex 2), hUN h2U⟩ : N) ≠ ⟨y, hUN htU⟩ := by
    intro heq
    have hval := congrArg (fun z : N ↦ (ofX z.val).val 2) heq
    have h2 : (vertex 2).val 2 = 1 := by simp [vertex_apply]
    have h0 : (embed 1 (seg t)).val 2 = 0 := by simp [embed_apply]
    change (vertex 2).val 2 = (embed 1 (seg t)).val 2 at hval
    linarith
  obtain ⟨u, v, hu, hv, h2u, hyv, huv⟩ := t2_separation hy_ne
  rw [isOpen_induced_iff] at hu hv
  obtain ⟨V₁, hV₁, rfl⟩ := hu
  obtain ⟨V₂, hV₂, rfl⟩ := hv
  have h2VU : toX (vertex 2) ∈ V₁ ∩ U := ⟨h2u, h2U⟩
  have hyVU : y ∈ V₂ ∩ U := ⟨hyv, htU⟩
  have hfin1 : (face 1 \ toX ⁻¹' (V₁ ∩ U)).Finite := (isOpen_iff.1 (hV₁.inter hUopen)).2 1 h2VU
  -- `seg ⁻¹' (embed 1 ⁻¹' (toX ⁻¹' (V₂ ∩ U)))` is a nonempty open subset of `Ioo 0 1`,
  -- hence infinite.
  have hseg_cont : Continuous seg := by
    refine Continuous.subtype_mk (continuous_pi fun i ↦ ?_) _
    dsimp [seg]
    split_ifs
    · exact continuous_subtypeVal
    · exact continuous_const.sub continuous_subtypeVal
  have hopen_t : IsOpen (seg ⁻¹' (embed 1 ⁻¹' (toX ⁻¹' (V₂ ∩ U)))) :=
    ((isOpen_iff.1 (hV₂.inter hUopen)).1 1).preimage hseg_cont
  obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.1 hopen_t t hyVU
  let r' : ℝ := min (r / 2) (min (t.val / 2) ((1 - t.val) / 2))
  have hr' : 0 < r' :=
    lt_min (half_pos hr) (lt_min (half_pos t.property.1) (half_pos (sub_pos.2 t.property.2)))
  have hinf2 : (seg ⁻¹' (embed 1 ⁻¹' (toX ⁻¹' (V₂ ∩ U)))).Infinite := by
    let g : Ioo (0 : ℝ) r' → Ioo (0 : ℝ) 1 := fun s ↦
      ⟨t.val + s.val, by linarith [t.property.1, s.property.1],
        by
          have h1 : r' ≤ (1 - t.val) / 2 := (min_le_right _ _).trans (min_le_right _ _)
          linarith [s.property.2]⟩
    have hg_inj : Function.Injective g := fun a b hab ↦
      Subtype.ext (by have := congrArg Subtype.val hab; dsimp [g] at this; linarith)
    have hgsub : range g ⊆ seg ⁻¹' (embed 1 ⁻¹' (toX ⁻¹' (V₂ ∩ U))) := by
      rintro _ ⟨s, rfl⟩
      apply hball
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
      dsimp [g]; rw [add_sub_cancel_left, abs_of_pos s.property.1]
      exact lt_of_lt_of_le s.property.2 ((min_le_left _ _).trans (le_of_lt (half_lt_self hr)))
    have hinf_r' : (univ : Set (Ioo (0 : ℝ) r')).Infinite :=
      Set.infinite_univ_iff.2 (Set.Ioo_infinite hr').to_subtype
    exact (hinf_r'.image hg_inj.injOn).mono (by simpa [image_univ] using hgsub)
  have hmeet : ∃ s ∈ seg ⁻¹' (embed 1 ⁻¹' (toX ⁻¹' (V₂ ∩ U))),
      embed 1 (seg s) ∈ toX ⁻¹' (V₁ ∩ U) := by
    by_contra hmiss
    push Not at hmiss
    have hsub : (fun s ↦ embed 1 (seg s)) '' (seg ⁻¹' (embed 1 ⁻¹' (toX ⁻¹' (V₂ ∩ U)))) ⊆
        face 1 \ toX ⁻¹' (V₁ ∩ U) := by
      rintro _ ⟨s, hs, rfl⟩
      exact ⟨range_embed_eq_face 1 ▸ mem_range_self _, hmiss s hs⟩
    exact hinf2 ((hfin1.subset hsub).preimage
      ((embed_injective 1).comp hseg_inj).injOn |>.subset fun s hs ↦ mem_image_of_mem _ hs)
  obtain ⟨s, hs2, hs1⟩ := hmeet
  exact Set.disjoint_left.1 huv (show (⟨toX (embed 1 (seg s)), hUN hs1.2⟩ : N) ∈ _ from hs1.1) hs2.1

/-- The space is not extremally disconnected: the open set `{x | x 0 > 1/4 ∧ x 1 > 1/4 ∧ x 2 > 1/4}`
has closure containing `vertex 3` but missing infinitely many points of `face 2`. -/
theorem not_extremallyDisconnected : ¬ ExtremallyDisconnected InfiniteSimplexWeak := by
  intro hED
  let U : Set InfiniteSimplexWeak :=
    ofX ⁻¹' {x : SimplexPt | 1 / 4 < x.val 0 ∧ 1 / 4 < x.val 1 ∧ 1 / 4 < x.val 2}
  have hU_open : IsOpen U := by
    rw [isOpen_iff]
    refine ⟨isWeakOpen_inter (isWeakOpen_coord (isOpen_Ioi (a := (1 / 4 : ℝ))))
      (isWeakOpen_inter (isWeakOpen_coord (isOpen_Ioi (a := (1 / 4 : ℝ))))
        (isWeakOpen_coord (isOpen_Ioi (a := (1 / 4 : ℝ))))), fun n hn ↦ ?_⟩
    have h0 : (1 / 4 : ℝ) < (vertex (n + 1)).val 0 := hn.1
    simp [vertex_apply] at h0
    norm_num at h0
  have hcl_open : IsOpen (closure U) := hED.open_closure U hU_open
  -- `vertex 3 ∈ closure U`: every open neighbourhood of `vertex 3` contains all but finitely many
  -- points of `face 2`, while `U ∩ face 2` is infinite.
  have h3_cl : toX (vertex 3) ∈ closure U := by
    rw [mem_closure_iff]
    intro V hV h3V
    have hfin : (face 2 \ toX ⁻¹' V).Finite := (isOpen_iff.1 hV).2 2 h3V
    let tri : Ioo (0 : ℝ) (1 / 12) → StdSimplex 2 := fun t ↦
      ⟨fun i ↦ if i.val = 0 then 1 / 3 + t.val else if i.val = 1 then 1 / 3 - t.val else 1 / 3,
        fun i ↦ by dsimp only; split_ifs <;> linarith [t.property.1, t.property.2],
        by simp [Fin.sum_univ_three]; ring⟩
    have htri_inj : Function.Injective tri := fun a b hab ↦ by
      have := congrArg (fun v : StdSimplex 2 ↦ v.val 0) hab
      dsimp [tri] at this
      exact Subtype.ext (by linarith)
    have hinf : (univ : Set (Ioo (0 : ℝ) (1 / 12))).Infinite :=
      Set.infinite_univ_iff.2 (Set.Ioo_infinite (by norm_num)).to_subtype
    have hex : ∃ t : Ioo (0 : ℝ) (1 / 12), embed 2 (tri t) ∈ toX ⁻¹' V := by
      by_contra hmiss
      push Not at hmiss
      have hsub : range (fun t ↦ embed 2 (tri t)) ⊆ face 2 \ toX ⁻¹' V := by
        rintro _ ⟨t, rfl⟩
        exact ⟨range_embed_eq_face 2 ▸ mem_range_self _, hmiss t⟩
      exact hinf ((hfin.subset hsub).preimage
        ((embed_injective 2).comp htri_inj).injOn |>.subset fun t _ ↦
          show embed 2 (tri t) ∈ range (fun s ↦ embed 2 (tri s)) from ⟨t, rfl⟩)
    obtain ⟨t, htV⟩ := hex
    refine ⟨toX (embed 2 (tri t)), htV, ?_⟩
    change 1 / 4 < (embed 2 (tri t)).val 0 ∧ 1 / 4 < (embed 2 (tri t)).val 1 ∧
      1 / 4 < (embed 2 (tri t)).val 2
    refine ⟨by simp [embed_apply, tri]; linarith [t.property.1],
      by simp [embed_apply, tri]; linarith [t.property.2],
      by simp [embed_apply, tri]; norm_num⟩
  -- Since `closure U` is open and contains `vertex 3`, `face 2 \ closure U` is finite.
  have hfin_cl : (face 2 \ toX ⁻¹' closure U).Finite := (isOpen_iff.1 hcl_open).2 2 h3_cl
  -- Yet `W = {x | x 2 < 1 / 4} \ Z` is open, disjoint from `U`, hence disjoint from `closure U`.
  let W : Set InfiniteSimplexWeak :=
    ofX ⁻¹' ({x : SimplexPt | x.val 2 < 1 / 4} \ range vertex)
  have hW_open : IsOpen W := by
    rw [isOpen_iff]
    refine ⟨isWeakOpen_inter (isWeakOpen_coord (isOpen_Iio (a := (1 / 4 : ℝ))))
      (isWeakOpen_compl_of_finite_inter range_vertex_inter_face_finite), fun n hn ↦ ?_⟩
    exact (hn.2 (mem_range_self _)).elim
  have hWU_disj : Disjoint W U := by
    rw [Set.disjoint_left]
    intro z hzW hzU
    have h1 : (ofX z).val 2 < 1 / 4 := hzW.1
    have h2 : 1 / 4 < (ofX z).val 2 := hzU.2.2
    linarith
  have hWcl_disj : Disjoint W (closure U) := hWU_disj.closure_right hW_open
  -- The open edge `{t • e_0 + (1 - t) • e_1 : t ∈ (0, 1)}` lies in `face 2 ∩ W`, hence in
  -- `face 2 \ closure U`, contradicting finiteness.
  let edge : Ioo (0 : ℝ) 1 → StdSimplex 2 := fun t ↦
    ⟨fun i ↦ if i.val = 0 then t.val else if i.val = 1 then 1 - t.val else 0,
      fun i ↦ by
        dsimp only
        split_ifs
        · exact le_of_lt t.property.1
        · exact le_of_lt (sub_pos.2 t.property.2)
        · exact le_rfl,
      by simp [Fin.sum_univ_three]⟩
  have hedge_inj : Function.Injective edge := fun a b hab ↦ by
    have := congrArg (fun v : StdSimplex 2 ↦ v.val 0) hab
    dsimp [edge] at this
    exact Subtype.ext this
  have hinf : (univ : Set (Ioo (0 : ℝ) 1)).Infinite :=
    Set.infinite_univ_iff.2 (Set.Ioo_infinite zero_lt_one).to_subtype
  have hsub : range (fun t ↦ embed 2 (edge t)) ⊆ face 2 \ toX ⁻¹' closure U := by
    rintro _ ⟨t, rfl⟩
    refine ⟨show embed 2 (edge t) ∈ face 2 from range_embed_eq_face 2 ▸ ⟨edge t, rfl⟩,
      fun hmem ↦ ?_⟩
    refine Set.disjoint_left.1 hWcl_disj ?_ hmem
    refine ⟨by change (embed 2 (edge t)).val 2 < 1 / 4; simp [embed_apply, edge], ?_⟩
    rintro ⟨m, hm⟩
    have h0 := congrArg (fun x : SimplexPt ↦ x.val 0) hm
    have hv : (embed 2 (edge t)).val 0 = t.val := by simp [embed_apply, edge]
    rw [hv, vertex_apply] at h0
    split_ifs at h0
    · linarith [t.property.2]
    · linarith [t.property.1]
  exact hinf ((hfin_cl.subset hsub).preimage
    ((embed_injective 2).comp hedge_inj).injOn |>.subset fun t _ ↦
      show embed 2 (edge t) ∈ range (fun s ↦ embed 2 (edge s)) from ⟨t, rfl⟩)

/-- The space is separable: points with rational coordinates are countable and dense. -/
instance separableSpace : TopologicalSpace.SeparableSpace InfiniteSimplexWeak := by
  classical
  let D : Set InfiniteSimplexWeak :=
    {z | ∀ i : ℕ, ∃ q : ℚ, (ofX z).val i = q}
  have hD_count : D.Countable := by
    let φ : D → (ℕ →₀ ℚ) := fun z ↦
      Finsupp.onFinset (ofX z.val).val.support
        (fun i ↦ (z.property i).choose)
        (fun i hi ↦ by
          by_contra hnot
          have h0 : (ofX z.val).val i = 0 := Finsupp.notMem_support_iff.1 hnot
          have hq : ((z.property i).choose : ℝ) = 0 := (z.property i).choose_spec.symm.trans h0
          exact hi (by exact_mod_cast hq))
    have hφ_inj : Function.Injective φ := by
      intro a b hab
      apply Subtype.ext
      apply ofX_injective
      apply Subtype.ext
      ext i
      have h1 := congrArg (fun f : ℕ →₀ ℚ ↦ (f i : ℝ)) hab
      simp only [φ, Finsupp.onFinset_apply] at h1
      rw [(a.property i).choose_spec, (b.property i).choose_spec, h1]
    exact Set.countable_coe_iff.1 (Function.Injective.countable hφ_inj)
  have hD_dense : Dense D := by
    rw [dense_iff_inter_open]
    intro U hU ⟨z, hzU⟩
    obtain ⟨n, hn⟩ := exists_mem_face (ofX z)
    rw [← range_embed_eq_face n] at hn
    obtain ⟨v, hv⟩ := hn
    have hvU : v ∈ embed n ⁻¹' (toX ⁻¹' U) := by simpa [hv] using hzU
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 ((isOpen_iff.1 hU).1 n) v hvU
    -- Shrink `v` toward the barycentre by `α = min (1 / 2) (ε / 4)` so every coordinate is `> 0`,
    -- then approximate the first `n` coordinates by rationals.
    let α : ℝ := min (1 / 2) (ε / 4)
    have hα_pos : 0 < α := lt_min (by norm_num) (by positivity)
    have hα_le_half : α ≤ 1 / 2 := min_le_left _ _
    have hα_le_eps : α ≤ ε / 4 := min_le_right _ _
    let w : Fin (n + 1) → ℝ := fun i ↦ (1 - α) * v.val i + α / (n + 1 : ℝ)
    have hw_pos : ∀ i, 0 < w i := fun i ↦ by
      dsimp [w]
      have h1 : 0 ≤ (1 - α) * v.val i := mul_nonneg (by linarith) (v.property.1 i)
      have h2 : 0 < α / (n + 1 : ℝ) := by positivity
      linarith
    have hw_sum : ∑ i : Fin (n + 1), w i = 1 := by
      simp only [w, Finset.sum_add_distrib, ← Finset.mul_sum, v.property.2, mul_one,
        Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
      push_cast
      field_simp
      ring
    have hw_dist : ∀ i, |w i - v.val i| ≤ ε / 4 := fun i ↦ by
      have hv_le1 : v.val i ≤ 1 := by
        have := Finset.single_le_sum (fun j _ ↦ v.property.1 j) (Finset.mem_univ i)
        linarith [v.property.2]
      have hdiff : w i - v.val i = α * (1 / (n + 1 : ℝ) - v.val i) := by dsimp [w]; ring
      rw [hdiff, abs_mul, abs_of_pos hα_pos]
      have hbound : |1 / (n + 1 : ℝ) - v.val i| ≤ 1 := by
        rw [abs_le]
        have h1 : (0 : ℝ) < 1 / (n + 1 : ℝ) := by positivity
        have h2 : 1 / (n + 1 : ℝ) ≤ 1 := div_le_one_of_le₀ (by norm_cast; omega) (by positivity)
        constructor <;> linarith [v.property.1 i]
      nlinarith
    let δ : ℝ := min (ε / (4 * (n + 1 : ℝ))) (w (Fin.last n) / (2 * (n + 1 : ℝ)))
    have hδ_pos : 0 < δ := lt_min (by positivity) (div_pos (hw_pos _) (by positivity))
    -- Approximate each `w i` (`i ≠ last n`) by a rational `q i ∈ (0, w i)` within `δ`?
    -- Better: `q i ∈ (max 0 (w i - δ), w i)`.
    have hq_ex : ∀ i : Fin (n + 1), ∃ q : ℚ,
        0 < (q : ℝ) ∧ |(q : ℝ) - w i| < δ := fun i ↦ by
      obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (show max 0 (w i - δ) < w i from
        max_lt (hw_pos i) (by linarith))
      refine ⟨q, lt_of_le_of_lt (le_max_left _ _) hq1, ?_⟩
      rw [abs_lt]
      exact ⟨by linarith [le_max_right (0 : ℝ) (w i - δ)], by linarith⟩
    choose q hq_pos hq_dist using hq_ex
    let qLast : ℚ := 1 - ∑ i : Fin n, q i.castSucc
    let qVec : Fin (n + 1) → ℚ := fun i ↦
      if h : i.val < n then q ⟨i.val, Nat.lt_succ_of_lt h⟩ else qLast
    have hqVec_sum : ∑ i : Fin (n + 1), (qVec i : ℝ) = 1 := by
      rw [Fin.sum_univ_castSucc]
      have hcast : ∀ i : Fin n, qVec i.castSucc = q i.castSucc := fun i ↦ by
        simp [qVec, i.isLt]
      have hlast : qVec (Fin.last n) = qLast := by simp [qVec]
      simp only [hcast, hlast, qLast, Rat.cast_sub, Rat.cast_one, Rat.cast_sum]
      ring
    have hqLast_dist : |(qLast : ℝ) - w (Fin.last n)| ≤ (n : ℝ) * δ := by
      have hwLast : w (Fin.last n) = 1 - ∑ i : Fin n, w i.castSucc := by
        rw [Fin.sum_univ_castSucc] at hw_sum; linarith
      rw [hwLast]
      have hsub : (qLast : ℝ) - (1 - ∑ i : Fin n, w i.castSucc) =
          ∑ i : Fin n, (w i.castSucc - (q i.castSucc : ℝ)) := by
        simp [qLast, Finset.sum_sub_distrib]
      rw [hsub]
      calc |∑ i : Fin n, (w i.castSucc - (q i.castSucc : ℝ))|
          ≤ ∑ i : Fin n, |w i.castSucc - (q i.castSucc : ℝ)| := Finset.abs_sum_le_sum_abs _ _
        _ ≤ ∑ _i : Fin n, δ := Finset.sum_le_sum fun i _ ↦ by
            rw [abs_sub_comm]; exact le_of_lt (hq_dist i.castSucc)
        _ = (n : ℝ) * δ := by simp
    have hqLast_pos : 0 ≤ (qLast : ℝ) := by
      have h1 : δ ≤ w (Fin.last n) / (2 * (n + 1 : ℝ)) := min_le_right _ _
      have h2 : (n : ℝ) * δ ≤ w (Fin.last n) / 2 := by
        have h3 : (n : ℝ) ≤ n + 1 := by linarith
        have h4 : (n : ℝ) * (w (Fin.last n) / (2 * (n + 1 : ℝ))) ≤ w (Fin.last n) / 2 := by
          rw [mul_div_assoc', div_le_div_iff₀ (by positivity) two_pos]
          nlinarith [hw_pos (Fin.last n)]
        exact (mul_le_mul_of_nonneg_left h1 (Nat.cast_nonneg n)).trans h4
      have := (abs_le.1 hqLast_dist).1
      linarith [hw_pos (Fin.last n)]
    let u : StdSimplex n := ⟨fun i ↦ (qVec i : ℝ), fun i ↦ by
      dsimp [qVec]
      split_ifs
      · exact le_of_lt (hq_pos _)
      · exact hqLast_pos,
      hqVec_sum⟩
    have hu_ball : u ∈ Metric.ball v ε := by
      rw [Metric.mem_ball, Subtype.dist_eq, dist_pi_lt_iff hε]
      intro i
      rw [Real.dist_eq]
      have h1 : |u.val i - w i| ≤ (n + 1 : ℝ) * δ := by
        dsimp only [u, qVec]
        split_ifs with hi
        · have hle : δ ≤ (n + 1 : ℝ) * δ :=
            le_mul_of_one_le_left (le_of_lt hδ_pos) (by norm_cast; omega)
          have heq : (⟨i.val, Nat.lt_succ_of_lt hi⟩ : Fin (n + 1)) = i := Fin.ext rfl
          rw [heq]
          exact (le_of_lt (hq_dist i)).trans hle
        · have hlast : i = Fin.last n := Fin.ext (by have := i.isLt; simp [Fin.val_last]; omega)
          rw [hlast]
          exact hqLast_dist.trans (mul_le_mul_of_nonneg_right (by linarith) (le_of_lt hδ_pos))
      have h2 : (n + 1 : ℝ) * δ ≤ ε / 4 := by
        have h3 : δ ≤ ε / (4 * (n + 1 : ℝ)) := min_le_left _ _
        calc (n + 1 : ℝ) * δ ≤ (n + 1 : ℝ) * (ε / (4 * (n + 1 : ℝ))) :=
              mul_le_mul_of_nonneg_left h3 (by positivity)
          _ = ε / 4 := by field_simp
      have htri : |u.val i - v.val i| ≤ |u.val i - w i| + |w i - v.val i| :=
        abs_sub_le (u.val i) (w i) (v.val i)
      linarith [hw_dist i]
    refine ⟨toX (embed n u), hball hu_ball, fun i ↦ ?_⟩
    change ∃ r : ℚ, (embed n u).val i = r
    rw [embed_apply]
    split_ifs with hi
    · exact ⟨qVec ⟨i, hi⟩, rfl⟩
    · exact ⟨0, by simp⟩
  exact ⟨⟨D, hD_count, hD_dense⟩⟩

/-- The second player wins the Rothberger game with full history (dovetailing over the finite
exceptional sets `face k \ U_{2k}`). -/
theorem wins_history : CoverGames.Wins .point .one .history InfiniteSimplexWeak := by
  classical
  -- Helper: given a cover `C` and a point `x`, pick a member of `C` containing `x` if one exists.
  let pick (C : Set (Set InfiniteSimplexWeak)) (x : InfiniteSimplexWeak) :
      Set InfiniteSimplexWeak :=
    if h : ∃ u ∈ C, x ∈ u then h.choose else ∅
  have hpick_mem : ∀ {C : Set (Set InfiniteSimplexWeak)}, CoverGames.Legal .point C →
      ∀ x : InfiniteSimplexWeak, pick C x ∈ C ∧ x ∈ pick C x := by
    intro C hC x
    obtain ⟨_, _, _, hcov⟩ := hC
    obtain ⟨u, huC, hxu⟩ := hcov {x} ⟨x, rfl⟩
    have hex : ∃ u ∈ C, x ∈ u := ⟨u, huC, hxu (mem_singleton x)⟩
    simpa [pick, hex] using hex.choose_spec
  let enum (S : Set SimplexPt) (j : ℕ) : SimplexPt :=
    if h : S.Finite ∧ S.Nonempty then
      (h.1.toFinset.equivFin.symm ⟨j % h.1.toFinset.card,
        Nat.mod_lt _ (Finset.card_pos.2 (h.1.toFinset_nonempty.2 h.2))⟩).val
    else vertex 0
  have henum_surj : ∀ {S : Set SimplexPt}, S.Finite → ∀ x ∈ S, ∃ j : ℕ, enum S j = x := by
    intro S hS x hx
    have hne : S.Nonempty := ⟨x, hx⟩
    have hboth : S.Finite ∧ S.Nonempty := ⟨hS, hne⟩
    let i : Fin hS.toFinset.card := hS.toFinset.equivFin ⟨x, hS.mem_toFinset.2 hx⟩
    refine ⟨i.val, ?_⟩
    dsimp [enum]
    split_ifs
    have hmod : i.val % hS.toFinset.card = i.val := Nat.mod_eq_of_lt i.isLt
    have hfin : (⟨i.val % hS.toFinset.card,
        Nat.mod_lt _ (Finset.card_pos.2 (hS.toFinset_nonempty.2 hne))⟩ :
        Fin hS.toFinset.card) = i := Fin.ext hmod
    rw [hfin]
    simp [i]
  let F : (ℕ → Set (Set InfiniteSimplexWeak)) → ℕ → Set (Set InfiniteSimplexWeak) := fun U n ↦
    if n % 2 = 0 then
      {pick (U n) (toX (vertex (n / 2 + 1)))}
    else
      let m := n / 2
      let k := (Nat.unpair m).1
      let j := (Nat.unpair m).2
      let W := pick (U (2 * k)) (toX (vertex (k + 1)))
      {pick (U n) (toX (enum (face k \ toX ⁻¹' W) j))}
  refine ⟨⟨F, ?_, ?_⟩⟩
  · intro U V n hUV
    dsimp only [F]
    split_ifs with hpar
    · rw [hUV n (show CoverGames.Memory.sees .history n n from le_rfl)]
    · have hk_le : 2 * (Nat.unpair (n / 2)).1 ≤ n := by
        have h1 : (Nat.unpair (n / 2)).1 ≤ n / 2 := Nat.unpair_left_le (n / 2)
        omega
      rw [hUV (2 * (Nat.unpair (n / 2)).1)
        (show CoverGames.Memory.sees .history n (2 * (Nat.unpair (n / 2)).1) from hk_le),
        hUV n (show CoverGames.Memory.sees .history n n from le_rfl)]
  · intro U hU
    refine ⟨fun n ↦ ?_, ?_⟩
    · dsimp only [F]
      split_ifs with hpar
      · exact ⟨singleton_subset_iff.2 (hpick_mem (hU n) _).1,
          show CoverGames.Size.allows .one _ from ⟨_, rfl⟩⟩
      · exact ⟨singleton_subset_iff.2 (hpick_mem (hU n) _).1,
          show CoverGames.Size.allows .one _ from ⟨_, rfl⟩⟩
    · intro s hs
      obtain ⟨z, rfl⟩ := hs
      obtain ⟨k, hkf⟩ := exists_mem_face (ofX z)
      let W := pick (U (2 * k)) (toX (vertex (k + 1)))
      have hW_mem : W ∈ U (2 * k) ∧ toX (vertex (k + 1)) ∈ W :=
        hpick_mem (hU (2 * k)) _
      by_cases hzW : z ∈ W
      · refine ⟨W, mem_iUnion.2 ⟨2 * k, ?_⟩, singleton_subset_iff.2 hzW⟩
        dsimp only [F]
        have hpar : (2 * k) % 2 = 0 := by omega
        rw [ite_eq_left_iff.2 fun h ↦ (h hpar).elim, show (2 * k) / 2 = k by omega]
        exact mem_singleton W
      · have hW_open : IsOpen W := (hU (2 * k)).2.1 W hW_mem.1
        have hfin : (face k \ toX ⁻¹' W).Finite := (isOpen_iff.1 hW_open).2 k hW_mem.2
        obtain ⟨j, hj⟩ := henum_surj hfin (ofX z) ⟨hkf, hzW⟩
        let m : ℕ := Nat.pair k j
        let n : ℕ := 2 * m + 1
        have hodd : ¬ (n % 2 = 0) := by dsimp [n]; omega
        have hdiv : n / 2 = m := by dsimp [n]; omega
        have hunpair : Nat.unpair m = (k, j) := Nat.unpair_pair k j
        let W' := pick (U n) z
        refine ⟨W', mem_iUnion.2 ⟨n, ?_⟩, singleton_subset_iff.2 (hpick_mem (hU n) z).2⟩
        dsimp only [F]
        rw [ite_eq_right_iff.2 fun h ↦ (hodd h).elim]
        simp only [hdiv, hunpair]
        change W' ∈ {pick (U n) (toX (enum (face k \ toX ⁻¹' W) j))}
        rw [hj]
        exact mem_singleton W'

/-- The image in `Δ^∞` of a compact subset of a finite face `Δ^M` has weakly open complement. -/
private theorem isWeakOpen_compl_image_compact {M : ℕ} {C : Set (StdSimplex M)} (hC : IsCompact C) :
    IsWeakOpen (embed M '' C)ᶜ := by
  intro m
  rw [preimage_compl, ← isClosed_compl_iff, compl_compl]
  by_cases hm : m ≤ M
  · have heq : embed m ⁻¹' (embed M '' C) = stdInc hm ⁻¹' C := by
      ext v
      simp only [mem_preimage, mem_image]
      constructor
      · rintro ⟨w, hw, hwe⟩
        rw [← embed_stdInc hm v] at hwe
        exact (embed_injective M hwe) ▸ hw
      · intro hv
        exact ⟨stdInc hm v, hv, embed_stdInc hm v⟩
    rw [heq]
    exact hC.isClosed.preimage (continuous_stdInc hm)
  · have hle : M ≤ m := le_of_lt (not_le.1 hm)
    have hcomp : IsCompact (stdInc hle '' C) := hC.image (continuous_stdInc hle)
    have heq : embed m ⁻¹' (embed M '' C) = stdInc hle '' C := by
      ext v
      simp only [mem_preimage, mem_image]
      constructor
      · rintro ⟨w, hw, hwe⟩
        rw [← embed_stdInc hle w] at hwe
        exact ⟨w, hw, embed_injective m hwe⟩
      · rintro ⟨w, hw, rfl⟩
        exact ⟨w, hw, (embed_stdInc hle w).symm⟩
    rw [heq]
    exact hcomp.isClosed

/-- The space is connected by embedded arcs: any two distinct points `x, y ∈ face N` are joined by
the two-segment path through `vertex (N + 1)`. -/
instance embeddedArcConnected : ArcConnectedSpace InfiniteSimplexWeak := by
  classical
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨nx, hnx⟩ := exists_mem_face (ofX x)
  obtain ⟨ny, hny⟩ := exists_mem_face (ofX y)
  let N : ℕ := max nx ny
  have hxN : ofX x ∈ face N := face_mono (le_max_left nx ny) hnx
  have hyN : ofX y ∈ face N := face_mono (le_max_right nx ny) hny
  rw [← range_embed_eq_face N] at hxN hyN
  obtain ⟨vx, hvx⟩ := hxN
  obtain ⟨vy, hvy⟩ := hyN
  -- Lift `vx, vy` to `StdSimplex (N + 1)` and define the apex `vz = stdVertex (N + 1)`.
  let vx' : StdSimplex (N + 1) := stdInc (Nat.le_succ N) vx
  let vy' : StdSimplex (N + 1) := stdInc (Nat.le_succ N) vy
  let vz' : StdSimplex (N + 1) :=
    ⟨fun i ↦ if i = Fin.last (N + 1) then 1 else 0,
      fun i ↦ by dsimp only; split_ifs <;> norm_num,
      by simp⟩
  have hvx'_embed : embed (N + 1) vx' = ofX x := by rw [embed_stdInc, hvx]
  have hvy'_embed : embed (N + 1) vy' = ofX y := by rw [embed_stdInc, hvy]
  have hvz'_embed : embed (N + 1) vz' = vertex (N + 1) := by
    apply Subtype.ext
    ext k
    rw [embed_apply, vertex_apply]
    by_cases h1 : k < N + 1 + 1
    · simp only [h1, ↓reduceDIte]
      by_cases h2 : N + 1 = k
      · simp [vz', Fin.ext_iff, h2]
      · simp [vz', Fin.ext_iff, h2, Ne.symm h2]
    · simp only [h1, ↓reduceDIte]
      rw [ite_eq_right_iff.2 (by omega)]
  -- Two-segment continuous map `γ₀ : unitInterval → StdSimplex (N + 1)`.
  let γ₀Fun : unitInterval → Fin (N + 1 + 1) → ℝ := fun t i ↦
    if (t : ℝ) ≤ 1 / 2 then
      (1 - 2 * (t : ℝ)) * vx'.val i + (2 * (t : ℝ)) * vz'.val i
    else
      (2 * (t : ℝ) - 1) * vy'.val i + (2 - 2 * (t : ℝ)) * vz'.val i
  have hγ₀_nonneg : ∀ t i, 0 ≤ γ₀Fun t i := fun t i ↦ by
    dsimp [γ₀Fun]
    split_ifs with h
    · exact add_nonneg (mul_nonneg (by linarith) (vx'.property.1 i))
        (mul_nonneg (by linarith [t.property.1]) (vz'.property.1 i))
    · exact add_nonneg (mul_nonneg (by linarith) (vy'.property.1 i))
        (mul_nonneg (by linarith [t.property.2]) (vz'.property.1 i))
  have hγ₀_sum : ∀ t, ∑ i, γ₀Fun t i = 1 := fun t ↦ by
    dsimp [γ₀Fun]
    split_ifs with h
    · simp only [Finset.sum_add_distrib, ← Finset.mul_sum, vx'.property.2, vz'.property.2]
      ring
    · simp only [Finset.sum_add_distrib, ← Finset.mul_sum, vy'.property.2, vz'.property.2]
      ring
  let γ₀ : unitInterval → StdSimplex (N + 1) := fun t ↦ ⟨γ₀Fun t, hγ₀_nonneg t, hγ₀_sum t⟩
  have hγ₀_cont : Continuous γ₀ := by
    refine Continuous.subtype_mk (continuous_pi fun i ↦ ?_) _
    have hcont1 : Continuous (fun t : unitInterval ↦
        (1 - 2 * (t : ℝ)) * vx'.val i + (2 * (t : ℝ)) * vz'.val i) := by fun_prop
    have hcont2 : Continuous (fun t : unitInterval ↦
        (2 * (t : ℝ) - 1) * vy'.val i + (2 - 2 * (t : ℝ)) * vz'.val i) := by fun_prop
    refine Continuous.if_le hcont1 hcont2 continuous_subtypeVal continuous_const ?_
    intro t ht
    change (t : ℝ) = 1 / 2 at ht
    rw [ht]
    ring
  have hγ₀_last : ∀ t : unitInterval, (γ₀ t).val (Fin.last (N + 1)) =
      if (t : ℝ) ≤ 1 / 2 then 2 * (t : ℝ) else 2 - 2 * (t : ℝ) := fun t ↦ by
    by_cases h : (t : ℝ) ≤ 1 / 2 <;> simp [γ₀, γ₀Fun, vx', vy', vz', stdInc]
  have hγ₀_inj : Function.Injective γ₀ := by
    intro t₁ t₂ h
    have hlast := congrArg (fun v : StdSimplex (N + 1) ↦ v.val (Fin.last (N + 1))) h
    rw [hγ₀_last t₁, hγ₀_last t₂] at hlast
    by_cases h1 : (t₁ : ℝ) ≤ 1 / 2 <;> by_cases h2 : (t₂ : ℝ) ≤ 1 / 2
    · simp only [h1, h2, ↓reduceIte] at hlast
      exact Subtype.ext (by linarith)
    · simp only [h1, h2, ↓reduceIte] at hlast
      have hsym : 2 * (t₁ : ℝ) = 2 - 2 * (t₂ : ℝ) := hlast
      have hpos : 0 < 1 - 2 * (t₁ : ℝ) := by linarith
      have hxy_val : vx' = vy' := by
        apply Subtype.ext
        funext i
        have hi := congrArg (fun v : StdSimplex (N + 1) ↦ v.val i) h
        dsimp [γ₀, γ₀Fun] at hi
        simp only [h1, h2, ↓reduceIte] at hi
        have hcoeff : 1 - 2 * (t₁ : ℝ) = 2 * (t₂ : ℝ) - 1 := by linarith
        rw [← hsym, ← hcoeff] at hi
        nlinarith
      exact (hxy (ofX_injective (by rw [← hvx'_embed, ← hvy'_embed, hxy_val]))).elim
    · simp only [h1, h2, ↓reduceIte] at hlast
      have hsym : 2 - 2 * (t₁ : ℝ) = 2 * (t₂ : ℝ) := hlast
      have hpos : 0 < 1 - 2 * (t₂ : ℝ) := by linarith
      have hxy_val : vx' = vy' := by
        apply Subtype.ext
        funext i
        have hi := congrArg (fun v : StdSimplex (N + 1) ↦ v.val i) h
        dsimp [γ₀, γ₀Fun] at hi
        simp only [h1, h2, ↓reduceIte] at hi
        have hcoeff : 2 * (t₁ : ℝ) - 1 = 1 - 2 * (t₂ : ℝ) := by linarith
        rw [hsym, hcoeff] at hi
        nlinarith
      exact (hxy (ofX_injective (by rw [← hvx'_embed, ← hvy'_embed, hxy_val]))).elim
    · simp only [h1, h2, ↓reduceIte] at hlast
      exact Subtype.ext (by linarith)
  have hγ₀_0 : γ₀ 0 = vx' := by
    apply Subtype.ext; funext i
    dsimp [γ₀, γ₀Fun]
    rw [ite_eq_left_iff.2 (by norm_num)]
    simp
  have hγ₀_1 : γ₀ 1 = vy' := by
    apply Subtype.ext; funext i
    dsimp [γ₀, γ₀Fun]
    rw [ite_eq_right_iff.2 (by norm_num)]
    simp; ring
  have hγ0 : toX (embed (N + 1) (γ₀ 0)) = x := by
    rw [hγ₀_0, hvx'_embed]
  have hγ1 : toX (embed (N + 1) (γ₀ 1)) = y := by
    rw [hγ₀_1, hvy'_embed]
  let γ : Path x y := ⟨⟨fun t ↦ toX (embed (N + 1) (γ₀ t)),
    (continuous_embed (N + 1)).comp hγ₀_cont⟩, hγ0, hγ1⟩
  have hγ_inj : Function.Injective γ :=
    (toX_injective.comp (embed_injective (N + 1))).comp hγ₀_inj
  -- Prove `IsEmbedding γ` by showing every open `u ⊆ unitInterval` is `γ ⁻¹' U` for some open `U`.
  refine ⟨γ, Topology.IsEmbedding.mk ?_ hγ_inj⟩
  rw [Topology.isInducing_iff]
  refine le_antisymm (continuous_iff_le_induced.1 γ.continuous) ?_
  intro u hu
  rw [isOpen_induced_iff]
  -- For each `t ∈ u`, construct an open `U_t` in `InfiniteSimplexWeak` with `γ t ∈ U_t` and
  -- `γ ⁻¹' U_t ⊆ u`.
  have hloc : ∀ t ∈ u, ∃ U : Set InfiniteSimplexWeak, IsOpen U ∧ γ t ∈ U ∧ γ ⁻¹' U ⊆ u := by
    intro t ht
    let K : Set SimplexPt := embed (N + 1) '' (γ₀ '' uᶜ)
    let Z : Set SimplexPt := range vertex
    let U : Set InfiniteSimplexWeak := ofX ⁻¹' (K ∪ (Z \ {ofX (γ t)}))ᶜ
    have hK_weak : IsWeakOpen Kᶜ :=
      isWeakOpen_compl_image_compact ((hu.isClosed_compl.isCompact).image hγ₀_cont)
    have hU_open : IsOpen U := by
      rw [isOpen_iff]
      refine ⟨by
        change IsWeakOpen (K ∪ (Z \ {ofX (γ t)}))ᶜ
        rw [compl_union]
        exact isWeakOpen_inter hK_weak (isWeakOpen_compl_of_finite_inter fun r ↦
          (range_vertex_inter_face_finite r).subset (inter_subset_inter_left _ sdiff_subset)),
        fun m hm ↦ ?_⟩
      -- If `vertex (m + 1) ∈ U`, then `vertex (m + 1) = ofX (γ t)`.
      have hvm : vertex (m + 1) = ofX (γ t) := by
        by_contra hne
        exact hm (Or.inr ⟨mem_range_self (m + 1), hne⟩)
      -- Therefore `face m \ U ⊆ (face m ∩ range (embed (N+1) ∘ γ₀)) ∪ (face m ∩ Z)`.
      have hsub : face m \ toX ⁻¹' U ⊆
          (face m ∩ range (fun s ↦ embed (N + 1) (γ₀ s))) ∪ (Z ∩ face m) := by
        rintro p ⟨hpf, hpnot⟩
        have hpnot' : p ∈ K ∪ (Z \ {ofX (γ t)}) := not_not.1 hpnot
        rcases hpnot' with ⟨_, ⟨s, _, rfl⟩, rfl⟩ | ⟨hpZ, _⟩
        · exact Or.inl ⟨hpf, mem_range_self s⟩
        · exact Or.inr ⟨hpZ, hpf⟩
      refine Set.Finite.subset (Set.Finite.union ?_ (range_vertex_inter_face_finite m)) hsub
      -- Show `face m ∩ range (embed (N + 1) ∘ γ₀)` is finite (at most `{ofX x, ofX y}`).
      refine ((Set.finite_singleton (ofX x)).union (Set.finite_singleton (ofX y))).subset ?_
      rintro p ⟨hpf, s, rfl⟩
      by_cases hs0 : s = 0
      · left; subst hs0; exact congrArg ofX hγ0
      by_cases hs1 : s = 1
      · right; subst hs1; exact congrArg ofX hγ1
      exfalso
      have hs_pos : 0 < (s : ℝ) := lt_of_le_of_ne s.property.1 (fun h ↦ hs0 (Subtype.ext h.symm))
      have hs_lt1 : (s : ℝ) < 1 := lt_of_le_of_ne s.property.2 (fun h ↦ hs1 (Subtype.ext h))
      have hlast_pos : 0 < (embed (N + 1) (γ₀ s)).val (Fin.last (N + 1)).val := by
        simp only [embed_apply, Fin.isLt, ↓reduceDIte, Fin.eta, hγ₀_last s]
        split_ifs <;> linarith
      have hNm : N + 1 ≤ m := by
        by_contra hgt
        have := hpf (N + 1) (not_le.1 hgt)
        simp only [Fin.val_last] at hlast_pos
        linarith
      have hmN : m + 1 ≤ N + 1 := vertex_mem_face_iff.1 (by
        rw [hvm]; exact range_embed_eq_face (N + 1) ▸ mem_range_self (γ₀ t))
      omega
    refine ⟨U, hU_open, ?_, ?_⟩
    · change ofX (γ t) ∉ K ∪ (Z \ {ofX (γ t)})
      rintro (⟨_, ⟨s, hsu, rfl⟩, hse⟩ | ⟨_, hne⟩)
      · exact hsu ((hγ_inj (ofX_injective hse)) ▸ ht)
      · exact hne rfl
    · intro s hsU
      by_contra hsu
      exact hsU (Or.inl ⟨γ₀ s, ⟨s, hsu, rfl⟩, rfl⟩)
  choose U hU_open hU_mem hU_sub using hloc
  refine ⟨⋃ t : u, U t.val t.property, isOpen_iUnion fun t ↦ hU_open t.val t.property, ?_⟩
  ext s
  simp only [mem_preimage, mem_iUnion]
  exact ⟨fun ⟨t, hst⟩ ↦ hU_sub t.val t.property hst,
    fun hs ↦ ⟨⟨s, hs⟩, hU_mem s hs⟩⟩

end InfiniteSimplexWeak

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.LevelledHullCodedCylinder
section _Consolidated_005

/-!
# The levelled finite-set hull of a space

For a topological space `H`, the *levelled finite-set hull* `LevelledHull H` has the points
`base h y` for `h : H` and a level `y ∈ (0, 1)`, together with the points `hull G t` for a finite
nonempty set `G ⊆ H` and a level `t ∈ (0, 1)`. A set `S` is open when

* every `base h y ∈ S` has an open `N ∋ h` and a bound `a > y` with `base h' y' ∈ S` for all
  `h' ∈ N` and `y' < a`; and
* every `hull G t ∈ S` gives `base h t ∈ S` for `h ∈ G` and `hull G' t' ∈ S` for every nonempty
  `G' ⊆ G` and `t' ≤ t`.

Any two points have a common point in their closures, so the hull is ultraconnected. If `H` is
core-compact, so is the hull; if a point `h₀` of `H` has no compact neighbourhood, then no point
`base h₀ y` of the hull has one. Applied to the coded cylinder space this gives an ultraconnected
core-compact `T₀` space that is not weakly locally compact and not hyperconnected.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample.SatSQ

universe u

/-- The levels of the hull: the open unit interval. -/
abbrev Level : Type := Set.Ioo (0 : ℝ) 1

/-- The points of the levelled finite-set hull of `H`. -/
inductive LevelledHull (H : Type u) : Type u where
  /-- The point `(h, y)` of `H × (0, 1)`. -/
  | base (h : H) (y : Level)
  /-- The point attached to a finite nonempty set `G` at the level `t`. -/
  | hull (G : Set H) (hf : G.Finite) (hn : G.Nonempty) (t : Level)

namespace LevelledHull

variable {H : Type u} [TopologicalSpace H]

/-- The open sets of the levelled finite-set hull. -/
def IsHullOpen (S : Set (LevelledHull H)) : Prop :=
  (∀ h y, base h y ∈ S → ∃ N : Set H, IsOpen N ∧ h ∈ N ∧ ∃ a : ℝ, (y : ℝ) < a ∧
      ∀ h' ∈ N, ∀ y' : Level, (y' : ℝ) < a → base h' y' ∈ S) ∧
  (∀ G hf hn t, hull G hf hn t ∈ S → (∀ h ∈ G, base h t ∈ S) ∧
      ∀ G' (hf' : G'.Finite) (hn' : G'.Nonempty) (t' : Level), G' ⊆ G → (t' : ℝ) ≤ t →
        hull G' hf' hn' t' ∈ S)

/-- The topology of the levelled finite-set hull. -/
instance : TopologicalSpace (LevelledHull H) where
  IsOpen := IsHullOpen
  isOpen_univ := ⟨fun _ y _ ↦ ⟨univ, isOpen_univ, trivial, 1, y.property.2, fun _ _ _ _ ↦ trivial⟩,
    fun _ _ _ _ _ ↦ ⟨fun _ _ ↦ trivial, fun _ _ _ _ _ _ ↦ trivial⟩⟩
  isOpen_inter S T hS hT := by
    refine ⟨fun h y hy ↦ ?_, fun G hf hn t ht ↦ ?_⟩
    · obtain ⟨N₁, hN₁, h₁, a₁, ha₁, hS'⟩ := hS.1 h y hy.1
      obtain ⟨N₂, hN₂, h₂, a₂, ha₂, hT'⟩ := hT.1 h y hy.2
      exact ⟨N₁ ∩ N₂, hN₁.inter hN₂, ⟨h₁, h₂⟩, min a₁ a₂, lt_min ha₁ ha₂,
        fun h' hh' y' hy' ↦ ⟨hS' h' hh'.1 y' (hy'.trans_le (min_le_left _ _)),
          hT' h' hh'.2 y' (hy'.trans_le (min_le_right _ _))⟩⟩
    · obtain ⟨hS₁, hS₂⟩ := hS.2 G hf hn t ht.1
      obtain ⟨hT₁, hT₂⟩ := hT.2 G hf hn t ht.2
      exact ⟨fun h hh ↦ ⟨hS₁ h hh, hT₁ h hh⟩, fun G' hf' hn' t' hG ht' ↦
        ⟨hS₂ G' hf' hn' t' hG ht', hT₂ G' hf' hn' t' hG ht'⟩⟩
  isOpen_sUnion 𝒮 h𝒮 := by
    refine ⟨fun h y hy ↦ ?_, fun G hf hn t ht ↦ ?_⟩
    · obtain ⟨S, hS, hyS⟩ := hy
      obtain ⟨N, hN, hhN, a, ha, hsub⟩ := (h𝒮 S hS).1 h y hyS
      exact ⟨N, hN, hhN, a, ha, fun h' hh' y' hy' ↦ ⟨S, hS, hsub h' hh' y' hy'⟩⟩
    · obtain ⟨S, hS, htS⟩ := ht
      obtain ⟨h₁, h₂⟩ := (h𝒮 S hS).2 G hf hn t htS
      exact ⟨fun h hh ↦ ⟨S, hS, h₁ h hh⟩, fun G' hf' hn' t' hG ht' ↦
        ⟨S, hS, h₂ G' hf' hn' t' hG ht'⟩⟩

/-- Openness in the hull unfolds to `IsHullOpen`. -/
theorem isOpen_iff {S : Set (LevelledHull H)} : IsOpen S ↔ IsHullOpen S := Iff.rfl

/-- The hull of a nonempty space is nonempty. -/
instance [Nonempty H] : Nonempty (LevelledHull H) :=
  ⟨base (Classical.arbitrary H) ⟨1 / 2, by norm_num, by norm_num⟩⟩

/-! ### Some open sets -/

/-- The rectangle of the base points `base h y` with `h ∈ M` and `y < s`. -/
def rect (M : Set H) (s : ℝ) : Set (LevelledHull H) :=
  {x | match x with
    | base h y => h ∈ M ∧ (y : ℝ) < s
    | hull _ _ _ _ => False}

/-- The hull points `hull G t'` with `G ⊆ F` and `t' ≤ t`. -/
def down (F : Set H) (t : Level) : Set (LevelledHull H) :=
  {x | match x with
    | base _ _ => False
    | hull G _ _ t' => G ⊆ F ∧ (t' : ℝ) ≤ t}

/-- The points lying over the set `N`: base points `base h y` with `h ∈ N` and hull points
`hull G t` with `G ⊆ N`. -/
def hat (N : Set H) : Set (LevelledHull H) :=
  {x | match x with
    | base h _ => h ∈ N
    | hull G _ _ _ => G ⊆ N}

section Mem

variable {M F N G : Set H} {s : ℝ} {h : H} {y t : Level} {hf : G.Finite} {hn : G.Nonempty}

omit [TopologicalSpace H] in
/-- Membership of a base point in a rectangle. -/
theorem mem_rect_base : base h y ∈ rect M s ↔ h ∈ M ∧ (y : ℝ) < s := Iff.rfl

omit [TopologicalSpace H] in
/-- Rectangles contain no hull point. -/
theorem notMem_rect_hull : hull G hf hn t ∉ rect M s := fun hx ↦ hx

omit [TopologicalSpace H] in
/-- The set `down F t` contains no base point. -/
theorem notMem_down_base : base h y ∉ down F t := fun hx ↦ hx

omit [TopologicalSpace H] in
/-- Membership of a hull point in `down F t`. -/
theorem mem_down_hull {t' : Level} : hull G hf hn t' ∈ down F t ↔ G ⊆ F ∧ (t' : ℝ) ≤ t :=
  Iff.rfl

omit [TopologicalSpace H] in
/-- Membership of a base point in `hat N`. -/
theorem mem_hat_base : base h y ∈ hat N ↔ h ∈ N := Iff.rfl

omit [TopologicalSpace H] in
/-- Membership of a hull point in `hat N`. -/
theorem mem_hat_hull : hull G hf hn t ∈ hat N ↔ G ⊆ N := Iff.rfl

end Mem

/-- A rectangle over an open set is open. -/
theorem isOpen_rect {M : Set H} (hM : IsOpen M) (s : ℝ) : IsOpen (rect M s) := by
  refine isOpen_iff.2 ⟨fun h y hy ↦ ?_, fun G hf hn t ht ↦ (notMem_rect_hull ht).elim⟩
  obtain ⟨hh, hy⟩ := mem_rect_base.1 hy
  exact ⟨M, hM, hh, s, hy, fun h' hh' y' hy' ↦ mem_rect_base.2 ⟨hh', hy'⟩⟩

/-- Adding the hull points below `(F, t)` to an open set which contains the base points of `F`
up to the level `t` keeps it open. -/
theorem isOpen_union_down {A : Set (LevelledHull H)} (hA : IsOpen A) {F : Set H} {t : Level}
    (hF : ∀ h ∈ F, ∀ y : Level, (y : ℝ) ≤ t → base h y ∈ A) : IsOpen (A ∪ down F t) := by
  refine isOpen_iff.2 ⟨fun h y hy ↦ ?_, fun G hf hn t' hx ↦ ?_⟩
  · rcases hy with hy | hy
    · obtain ⟨N, hN, hhN, a, ha, hsub⟩ := (isOpen_iff.1 hA).1 h y hy
      exact ⟨N, hN, hhN, a, ha, fun h' hh' y' hy' ↦ Or.inl (hsub h' hh' y' hy')⟩
    · exact (notMem_down_base hy).elim
  · rcases hx with hx | hx
    · obtain ⟨h₁, h₂⟩ := (isOpen_iff.1 hA).2 G hf hn t' hx
      exact ⟨fun h hh ↦ Or.inl (h₁ h hh), fun G' hf' hn' t'' hG ht'' ↦
        Or.inl (h₂ G' hf' hn' t'' hG ht'')⟩
    · obtain ⟨hGF, ht⟩ := mem_down_hull.1 hx
      exact ⟨fun h hh ↦ Or.inl (hF h (hGF hh) t' ht), fun G' hf' hn' t'' hG ht'' ↦
        Or.inr (mem_down_hull.2 ⟨hG.trans hGF, ht''.trans ht⟩)⟩

/-- The points over an open set form an open set. -/
theorem isOpen_hat {N : Set H} (hN : IsOpen N) : IsOpen (hat N) := by
  refine isOpen_iff.2 ⟨fun h y hy ↦ ⟨N, hN, mem_hat_base.1 hy, 1, y.property.2,
    fun h' hh' _ _ ↦ mem_hat_base.2 hh'⟩, fun G hf hn t ht ↦ ⟨fun h hh ↦ mem_hat_base.2
      (mem_hat_hull.1 ht hh), fun G' _ _ _ hG _ ↦ mem_hat_hull.2 (hG.trans (mem_hat_hull.1 ht))⟩⟩

omit [TopologicalSpace H] in
/-- `hat` is monotone. -/
theorem hat_mono {N N' : Set H} (h : N ⊆ N') : hat N ⊆ (hat N' : Set (LevelledHull H)) := by
  rintro (⟨x, y⟩ | ⟨G, hf, hn, t⟩) hx
  · exact mem_hat_base.2 (h (mem_hat_base.1 hx))
  · exact mem_hat_hull.2 ((mem_hat_hull.1 hx).trans h)

/-! ### Ultraconnectedness -/

/-- The finite set carried by a point: `{h}` for `base h y`, and `G` for `hull G t`. -/
def support : LevelledHull H → Set H
  | base h _ => {h}
  | hull G _ _ _ => G

/-- The level of a point. -/
def level : LevelledHull H → Level
  | base _ y => y
  | hull _ _ _ t => t

omit [TopologicalSpace H] in
/-- The support of a point is finite. -/
theorem support_finite (x : LevelledHull H) : (support x).Finite := by
  cases x with
  | base h y => exact finite_singleton h
  | hull G hf hn t => exact hf

omit [TopologicalSpace H] in
/-- The support of a point is nonempty. -/
theorem support_nonempty (x : LevelledHull H) : (support x).Nonempty := by
  cases x with
  | base h y => exact singleton_nonempty h
  | hull G hf hn t => exact hn

/-- An open set containing a base point contains the base points below it in the same fibre. -/
theorem base_mem_of_le {S : Set (LevelledHull H)} (hS : IsOpen S) {h : H} {y y' : Level}
    (hy : base h y ∈ S) (hle : (y' : ℝ) ≤ y) : base h y' ∈ S := by
  obtain ⟨N, -, hhN, a, ha, hsub⟩ := (isOpen_iff.1 hS).1 h y hy
  exact hsub h hhN y' (hle.trans_lt ha)

/-- A hull point lies in the closure of every point whose support and level it dominates. -/
theorem hull_mem_closure (x : LevelledHull H) {K : Set H} (hf : K.Finite) (hn : K.Nonempty)
    {s : Level} (hK : support x ⊆ K) (hs : (level x : ℝ) ≤ s) :
    hull K hf hn s ∈ closure ({x} : Set (LevelledHull H)) := by
  rw [mem_closure_iff]
  intro o ho hr
  refine ⟨x, ?_, rfl⟩
  obtain ⟨h₁, h₂⟩ := (isOpen_iff.1 ho).2 K hf hn s hr
  cases x with
  | base h y =>
    exact base_mem_of_le ho (h₁ h (hK (mem_singleton h))) hs
  | hull G hfG hnG t => exact h₂ G hfG hnG t hK hs

/-- The hull is ultraconnected: the closures of two points share a hull point. -/
instance : UltraconnectedSpace (LevelledHull H) where
  closure_inter_closure_nonempty x y :=
    ⟨hull (support x ∪ support y) ((support_finite x).union (support_finite y))
      ((support_nonempty x).mono subset_union_left) (max (level x) (level y)),
      hull_mem_closure x _ _ subset_union_left (le_max_left (level x) (level y)),
      hull_mem_closure y _ _ subset_union_right (le_max_right (level x) (level y))⟩

/-! ### Core-compactness -/

section WayBelow

variable {X : Type*} [TopologicalSpace X]

/-- The union of two sets way below `U` is way below `U`. -/
theorem wayBelowOpen_union {A B U : Set X} (hA : WayBelowOpen A U) (hB : WayBelowOpen B U) :
    WayBelowOpen (A ∪ B) U := by
  refine ⟨union_subset hA.1 hB.1, fun 𝒰 h𝒰 hcov ↦ ?_⟩
  obtain ⟨ℱ₁, h₁, hf₁, hA'⟩ := hA.2 𝒰 h𝒰 hcov
  obtain ⟨ℱ₂, h₂, hf₂, hB'⟩ := hB.2 𝒰 h𝒰 hcov
  exact ⟨ℱ₁ ∪ ℱ₂, union_subset h₁ h₂, hf₁.union hf₂,
    union_subset (hA'.trans (sUnion_mono subset_union_left))
      (hB'.trans (sUnion_mono subset_union_right))⟩

/-- A finite union of sets way below `U` is way below `U`. -/
theorem wayBelowOpen_biUnion_of_finite {ι : Type*} {s : Set ι} (hs : s.Finite) {V : ι → Set X}
    {U : Set X} (h : ∀ i ∈ s, WayBelowOpen (V i) U) : WayBelowOpen (⋃ i ∈ s, V i) U := by
  refine (wayBelowOpen_biUnion (s := hs.toFinset) (V := V) (U := fun _ ↦ U)
    fun i hi ↦ h i (hs.mem_toFinset.1 hi)).mono ?_ (iUnion₂_subset fun _ _ ↦ subset_rfl)
  intro x hx
  obtain ⟨i, hi, hx⟩ := mem_iUnion₂.1 hx
  exact mem_iUnion₂.2 ⟨i, hs.mem_toFinset.2 hi, hx⟩

end WayBelow

/-- If `M ≪ N` in `H` and `N × (0, t)` lies in `U`, then the rectangle `M × (0, s)` is way below
`U` for `s < t`. -/
theorem wayBelowOpen_rect {U : Set (LevelledHull H)} {M N : Set H} (hMN : WayBelowOpen M N)
    {s t : ℝ} (hs0 : 0 < s) (hs1 : s < 1) (hst : s < t)
    (hN : ∀ h ∈ N, ∀ y : Level, (y : ℝ) < t → base h y ∈ U) : WayBelowOpen (rect M s) U := by
  refine ⟨?_, fun 𝒰 h𝒰 hcov ↦ ?_⟩
  · rintro (⟨h, y⟩ | ⟨G, hf, hn, t'⟩) hx
    · exact hN h (hMN.1 (mem_rect_base.1 hx).1) y ((mem_rect_base.1 hx).2.trans hst)
    · exact (notMem_rect_hull hx).elim
  let s' : Level := ⟨s, hs0, hs1⟩
  let 𝒱 : Set (Set H) :=
    {P | IsOpen P ∧ ∃ W ∈ 𝒰, ∀ h ∈ P, ∀ y : Level, (y : ℝ) ≤ s → base h y ∈ W}
  have hcovN : N ⊆ ⋃₀ 𝒱 := by
    intro h hh
    obtain ⟨W, hW, hxW⟩ := hcov (hN h hh s' hst)
    obtain ⟨P, hP, hhP, a, ha, hsub⟩ := (isOpen_iff.1 (h𝒰 W hW)).1 h s' hxW
    exact ⟨P, ⟨hP, W, hW, fun h' hh' y hy ↦ hsub h' hh' y (hy.trans_lt ha)⟩, hhP⟩
  obtain ⟨ℱ, hℱ, hfin, hMcov⟩ := hMN.2 𝒱 (fun P hP ↦ hP.1) hcovN
  have hch : ∀ P ∈ ℱ, ∃ W ∈ 𝒰, ∀ h ∈ P, ∀ y : Level, (y : ℝ) ≤ s → base h y ∈ W :=
    fun P hP ↦ (hℱ hP).2
  choose! g hg hgW using hch
  refine ⟨g '' ℱ, ?_, hfin.image g, ?_⟩
  · rintro _ ⟨P, hP, rfl⟩
    exact hg P hP
  · rintro (⟨h, y⟩ | ⟨G, hf, hn, t'⟩) hx
    · obtain ⟨hhM, hy⟩ := mem_rect_base.1 hx
      obtain ⟨P, hP, hhP⟩ := hMcov hhM
      exact ⟨g P, ⟨P, hP, rfl⟩, hgW P hP h hhP y hy.le⟩
    · exact (notMem_rect_hull hx).elim

/-- A base point of an open set lies in an open rectangle way below it, reaching strictly above
the point's level. -/
theorem exists_rect [CoreCompactSpace H] {U : Set (LevelledHull H)} (hU : IsOpen U) {h : H}
    {t : Level} (hx : base h t ∈ U) :
    ∃ M : Set H, IsOpen M ∧ h ∈ M ∧ ∃ s : ℝ, (t : ℝ) < s ∧ WayBelowOpen (rect M s) U := by
  obtain ⟨N, hN, hhN, a, ha, hsub⟩ := (isOpen_iff.1 hU).1 h t hx
  have htb : (t : ℝ) < min a 1 := lt_min ha t.property.2
  obtain ⟨M, hM, hhM, hMN⟩ := CoreCompactSpace.exists_wayBelowOpen N hN h hhN
  refine ⟨M, hM, hhM, (t + min a 1) / 2, by linarith, wayBelowOpen_rect (t := min a 1) hMN ?_ ?_ ?_
    fun h' hh' y hy ↦ hsub h' hh' y (hy.trans_le (min_le_left _ _))⟩
  · linarith [t.property.1]
  · linarith [min_le_right a 1]
  · linarith

/-- The hull points below a hull point of an open set `U` form a set way below `U`. -/
theorem wayBelowOpen_down {U : Set (LevelledHull H)} (hU : IsOpen U) {F : Set H}
    {hf : F.Finite} {hn : F.Nonempty} {t : Level} (hx : hull F hf hn t ∈ U) :
    WayBelowOpen (down F t) U := by
  let 𝒢 : Set (Set H) := {G | G ⊆ F ∧ G.Nonempty}
  have h𝒢 : 𝒢.Finite := hf.finite_subsets.subset fun _ hG ↦ hG.1
  let A : Set H → Set (LevelledHull H) := fun G ↦
    {x | ∀ S, IsOpen S → (∀ (hf' : G.Finite) (hn' : G.Nonempty), hull G hf' hn' t ∈ S) → x ∈ S}
  have hmem : ∀ G ∈ 𝒢, ∀ (hf' : G.Finite) (hn' : G.Nonempty), hull G hf' hn' t ∈ U :=
    fun G hG hf' hn' ↦ ((isOpen_iff.1 hU).2 F hf hn t hx).2 G hf' hn' t hG.1 le_rfl
  have hA : ∀ G ∈ 𝒢, WayBelowOpen (A G) U := by
    intro G hG
    refine ⟨fun x hx ↦ hx U hU (hmem G hG), fun 𝒰 h𝒰 hcov ↦ ?_⟩
    obtain ⟨W, hW, hxW⟩ := hcov (hmem G hG (hf.subset hG.1) hG.2)
    exact ⟨{W}, singleton_subset_iff.2 hW, finite_singleton W,
      fun x hx ↦ ⟨W, mem_singleton W, hx W (h𝒰 W hW) fun _ _ ↦ hxW⟩⟩
  refine (wayBelowOpen_biUnion_of_finite h𝒢 hA).mono ?_ subset_rfl
  rintro (⟨h, y⟩ | ⟨G, hfG, hnG, t'⟩) hx'
  · exact (notMem_down_base hx').elim
  · obtain ⟨hGF, ht'⟩ := mem_down_hull.1 hx'
    refine mem_iUnion₂.2 ⟨G, ⟨hGF, hnG⟩, fun S hS hGS ↦ ?_⟩
    exact ((isOpen_iff.1 hS).2 G hfG hnG t (hGS hfG hnG)).2 G hfG hnG t' subset_rfl ht'

/-- The hull of a core-compact space is core-compact. -/
instance [CoreCompactSpace H] : CoreCompactSpace (LevelledHull H) where
  exists_wayBelowOpen U hU x hx := by
    cases x with
    | base h y =>
      obtain ⟨M, hM, hhM, s, hs, hW⟩ := exists_rect hU hx
      exact ⟨rect M s, isOpen_rect hM s, mem_rect_base.2 ⟨hhM, hs⟩, hW⟩
    | hull F hf hn t =>
      have hF : ∀ h ∈ F, base h t ∈ U := ((isOpen_iff.1 hU).2 F hf hn t hx).1
      choose! M hM hhM s hs hW using fun h (hh : h ∈ F) ↦ exists_rect hU (hF h hh)
      refine ⟨(⋃ h ∈ F, rect (M h) (s h)) ∪ down F t, ?_,
        Or.inr (mem_down_hull.2 ⟨subset_rfl, le_rfl⟩), ?_⟩
      · refine isOpen_union_down (isOpen_biUnion fun h hh ↦ isOpen_rect (hM h hh) _)
          fun h hh y hy ↦ mem_iUnion₂.2 ⟨h, hh, mem_rect_base.2 ⟨hhM h hh, hy.trans_lt (hs h hh)⟩⟩
      · exact wayBelowOpen_union (wayBelowOpen_biUnion_of_finite hf fun h hh ↦ hW h hh)
          (wayBelowOpen_down hU hx)

/-! ### No compact neighbourhood over a point without one -/

/-- If `h₀` has no compact neighbourhood in `H`, then no base point over `h₀` has a compact
neighbourhood in the hull. -/
theorem not_isCompact_of_mem_nhds {h₀ : H} (hH : ∀ K : Set H, K ∈ 𝓝 h₀ → ¬ IsCompact K)
    {y₀ : Level} {K : Set (LevelledHull H)} (hKn : K ∈ 𝓝 (base h₀ y₀)) : ¬ IsCompact K := by
  intro hK
  obtain ⟨U, hUK, hU, hxU⟩ := mem_nhds_iff.1 hKn
  obtain ⟨N, hN, hhN, a, ha, hsub⟩ := (isOpen_iff.1 hU).1 h₀ y₀ hxU
  let C : Set H :=
    {h | ∃ y, base h y ∈ K} ∪ {h | ∃ G hf hn t, h ∈ G ∧ hull G hf hn t ∈ K}
  refine hH C (mem_of_superset (hN.mem_nhds hhN)
    fun h' hh' ↦ Or.inl ⟨y₀, hUK (hsub h' hh' y₀ ha)⟩) ?_
  rw [isCompact_iff_finite_subcover]
  intro ι c hc hcov
  have hcovK : K ⊆ ⋃ T : Finset ι, hat (⋃ i ∈ T, c i) := by
    rintro (⟨h', y⟩ | ⟨G, hf, hn, t⟩) hx
    · obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov (Or.inl ⟨y, hx⟩))
      exact mem_iUnion.2 ⟨{i}, mem_hat_base.2 (by simpa using hi)⟩
    · have hGc : G ⊆ ⋃ i, c i := fun g hg ↦ hcov (Or.inr ⟨G, hf, hn, t, hg, hx⟩)
      obtain ⟨T, hT⟩ := hf.isCompact.elim_finite_subcover c hc hGc
      exact mem_iUnion.2 ⟨T, mem_hat_hull.2 hT⟩
  have hdir : Directed (· ⊆ ·) fun T : Finset ι ↦ (hat (⋃ i ∈ T, c i) : Set (LevelledHull H)) := by
    classical
    intro T₁ T₂
    refine ⟨T₁ ∪ T₂, hat_mono ?_, hat_mono ?_⟩
    · exact iUnion₂_subset fun i hi ↦ subset_biUnion_of_mem (Finset.mem_union_left _ hi)
    · exact iUnion₂_subset fun i hi ↦ subset_biUnion_of_mem (Finset.mem_union_right _ hi)
  obtain ⟨T, hT⟩ := hK.elim_directed_cover (fun T : Finset ι ↦ hat (⋃ i ∈ T, c i))
    (fun T ↦ isOpen_hat (isOpen_biUnion fun i _ ↦ hc i)) hcovK hdir
  refine ⟨T, ?_⟩
  rintro h' (⟨y, hy⟩ | ⟨G, hf, hn, t, hhG, hG⟩)
  · exact mem_hat_base.1 (hT hy)
  · exact mem_hat_hull.1 (hT hG) hhG

/-- If some point of `H` has no compact neighbourhood, the hull is not weakly locally compact. -/
theorem not_weaklyLocallyCompactSpace {h₀ : H} (hH : ∀ K : Set H, K ∈ 𝓝 h₀ → ¬ IsCompact K) :
    ¬ WeaklyLocallyCompactSpace (LevelledHull H) := by
  intro hw
  obtain ⟨K, hK, hKn⟩ :=
    hw.exists_compact_mem_nhds (base h₀ ⟨1 / 2, by norm_num, by norm_num⟩)
  exact not_isCompact_of_mem_nhds hH hKn hK

/-! ### Separation and irreducibility -/

/-- The hull of a `T₀` space is `T₀`. -/
instance [T0Space H] : T0Space (LevelledHull H) := by
  refine ⟨fun x y hxy ↦ ?_⟩
  have key : ∀ S, IsOpen S → (x ∈ S ↔ y ∈ S) := fun S hS ↦ hxy.mem_open_iff hS
  have hB := key _ (isOpen_rect (H := H) isOpen_univ 1)
  have hD : ∀ (G : Set H) (t : Level), IsOpen (rect univ 1 ∪ down G t) := fun G t ↦
    isOpen_union_down (isOpen_rect isOpen_univ 1) fun _ _ y _ ↦
      mem_rect_base.2 ⟨trivial, y.property.2⟩
  cases x with
  | base h y₁ =>
    cases y with
    | base h' y₂ =>
      have hlt : ∀ {a b : Level}, Inseparable (base h a) (base h' b) → ¬ (a : ℝ) < b := by
        intro a b hab hlt
        have := (hab.mem_open_iff (isOpen_rect (H := H) isOpen_univ b)).1
          (mem_rect_base.2 ⟨trivial, hlt⟩)
        exact (mem_rect_base.1 this).2.false
      have hlt' : ∀ {a b : Level}, Inseparable (base h a) (base h' b) → ¬ (b : ℝ) < a := by
        intro a b hab hlt
        have := (hab.mem_open_iff (isOpen_rect (H := H) isOpen_univ a)).2
          (mem_rect_base.2 ⟨trivial, hlt⟩)
        exact (mem_rect_base.1 this).2.false
      have hy : y₁ = y₂ := Subtype.ext (le_antisymm (not_lt.1 (hlt' hxy)) (not_lt.1 (hlt hxy)))
      have hh : h = h' := by
        refine Inseparable.eq (inseparable_iff_forall_isOpen.2 fun N hN ↦ ?_)
        have := key _ (isOpen_rect hN 1)
        exact ⟨fun hh ↦ (mem_rect_base.1 (this.1 (mem_rect_base.2 ⟨hh, y₁.property.2⟩))).1,
          fun hh ↦ (mem_rect_base.1 (this.2 (mem_rect_base.2 ⟨hh, y₂.property.2⟩))).1⟩
      rw [hh, hy]
    | hull G hf hn t =>
      exact (notMem_rect_hull (hB.1 (mem_rect_base.2 ⟨trivial, y₁.property.2⟩))).elim
  | hull G hf hn t =>
    cases y with
    | base h' y₂ =>
      exact (notMem_rect_hull (hB.2 (mem_rect_base.2 ⟨trivial, y₂.property.2⟩))).elim
    | hull G' hf' hn' t' =>
      have h₁ := (key _ (hD G t)).1
        (Or.inr (mem_down_hull.2 ⟨subset_rfl, le_rfl⟩))
      have h₂ := (key _ (hD G' t')).2
        (Or.inr (mem_down_hull.2 ⟨subset_rfl, le_rfl⟩))
      rcases h₁ with h₁ | h₁
      · exact (notMem_rect_hull h₁).elim
      rcases h₂ with h₂ | h₂
      · exact (notMem_rect_hull h₂).elim
      obtain ⟨hG₁, ht₁⟩ := mem_down_hull.1 h₁
      obtain ⟨hG₂, ht₂⟩ := mem_down_hull.1 h₂
      obtain rfl : G = G' := subset_antisymm hG₂ hG₁
      obtain rfl : t = t' := Subtype.ext (le_antisymm ht₂ ht₁)
      rfl

/-- Disjoint nonempty open sets of `H` give disjoint nonempty open sets of the hull. -/
theorem not_preirreducibleSpace (hH : ¬ PreirreducibleSpace H) :
    ¬ PreirreducibleSpace (LevelledHull H) := by
  intro hX
  apply hH
  let y₀ : Level := ⟨1 / 2, by norm_num, by norm_num⟩
  refine ⟨fun N₁ N₂ hN₁ hN₂ hne₁ hne₂ ↦ ?_⟩
  obtain ⟨h₁, -, hh₁⟩ := hne₁
  obtain ⟨h₂, -, hh₂⟩ := hne₂
  obtain ⟨x, -, hx₁, hx₂⟩ := hX.isPreirreducible_univ (rect N₁ 1) (rect N₂ 1)
    (isOpen_rect hN₁ 1) (isOpen_rect hN₂ 1)
    ⟨base h₁ y₀, trivial, mem_rect_base.2 ⟨hh₁, y₀.property.2⟩⟩
    ⟨base h₂ y₀, trivial, mem_rect_base.2 ⟨hh₂, y₀.property.2⟩⟩
  cases x with
  | base h y => exact ⟨h, trivial, (mem_rect_base.1 hx₁).1, (mem_rect_base.1 hx₂).1⟩
  | hull G hf hn t => exact (notMem_rect_hull hx₁).elim

end LevelledHull

/-! ### The hull of the coded cylinder space -/

/-- The levelled finite-set hull of the coded cylinder space. -/
abbrev LevelledHullCodedCylinder : Type := LevelledHull CodedCylinderSpace.Point

namespace LevelledHullCodedCylinder

/-- The hull of the coded cylinder space is not weakly locally compact: no point over the empty
word has a compact neighbourhood. -/
theorem not_weaklyLocallyCompactSpace : ¬ WeaklyLocallyCompactSpace LevelledHullCodedCylinder :=
  LevelledHull.not_weaklyLocallyCompactSpace fun _ hK ↦ CodedCylinderSpace.not_compact_nhds hK

/-- The hull of the coded cylinder space is not hyperconnected. -/
theorem not_preirreducibleSpace : ¬ PreirreducibleSpace LevelledHullCodedCylinder :=
  LevelledHull.not_preirreducibleSpace CodedCylinderSpace.not_preirreducibleSpace

example : UltraconnectedSpace LevelledHullCodedCylinder := inferInstance
example : CoreCompactSpace LevelledHullCodedCylinder := inferInstance
example : T0Space LevelledHullCodedCylinder := inferInstance
example : Nonempty LevelledHullCodedCylinder := inferInstance

end LevelledHullCodedCylinder

end TopologyByExample.SatSQ

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.MarkedSupports
section _Consolidated_006

/-!
# The punctured Σ-product of real lines

In the Σ-product indexed by the reals, remove the origin. The closed sets
of points vanishing on successive left rays have empty intersection. A
Δ-system argument at single-coordinate spikes shows that open expansions
of these sets must always have a point in common.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.MarkedSupports

/-- Select compatible spikes from finite coordinate tests at cofinally many levels. -/
theorem compatible (B : ℕ → ℝ → Finset ℝ) :
    ∃ f : ℕ → ℕ × ℝ, (∀ k, k ≤ (f k).1 ∧ ((f k).1 : ℝ) < (f k).2) ∧
      ∀ k j, k ≠ j → (f j).2 ∉ B (f k).1 (f k).2 := by
  classical
  have hu (n : ℕ) : ¬(Ioi (n : ℝ)).Countable := by
    intro h
    have hh := Cardinal.mk_le_aleph0_iff.mpr h
    rw [Cardinal.mk_Ioi_real] at hh
    exact Cardinal.aleph0_lt_continuum.not_ge hh
  choose A R ha hA hd using fun n ↦
    CompactHausdorff.delta_system_uncountable _ (hu n) (B n)
  let C := ⋃ n, (R n : Set ℝ)
  have hc : C.Countable := countable_iUnion fun n ↦ (R n).finite_toSet.countable
  let P (p : ℕ × ℝ) := p.2 ∈ A p.1 ∧ p.2 ∉ C
  let rel (p q : ℕ × ℝ) := p.1 < q.1 ∧ q.2 ∉ B p.1 p.2 ∧ p.2 ∉ B q.1 q.2
  have extend (S : Finset (ℕ × ℝ)) (hs : ∀ p ∈ S, P p) :
      ∃ q, P q ∧ ∀ p ∈ S, rel p q := by
    let n := S.sup Prod.fst + 1
    let bad (p : ℕ × ℝ) := {a ∈ A n | p.2 ∈ B n a}
    have small (p : ℕ × ℝ) (hp : p ∈ S) : (bad p).Countable := by
      apply Set.Subsingleton.countable
      rintro a ⟨ha, ha'⟩ b ⟨hb, hb'⟩
      by_contra hn
      apply (hs p hp).2
      exact mem_iUnion.mpr ⟨n, by rw [← hd n a ha b hb hn]; exact Finset.mem_inter.mpr ⟨ha', hb'⟩⟩
    let Z := C ∪ ⋃ p ∈ (S : Set (ℕ × ℝ)), (B p.1 p.2 : Set ℝ) ∪ bad p
    have hz : Z.Countable := hc.union (S.finite_toSet.countable.biUnion fun p hp ↦
      (B p.1 p.2).finite_toSet.countable.union (small p hp))
    obtain ⟨x, hx, hZ⟩ := not_subset.mp (show ¬A n ⊆ Z from fun h ↦ hA n (hz.mono h))
    refine ⟨(n, x), ⟨hx, fun h ↦ hZ (Or.inl h)⟩, fun p hp ↦ ?_⟩
    have h : x ∉ (B p.1 p.2 : Set ℝ) ∪ bad p :=
      fun h ↦ hZ (Or.inr (mem_iUnion₂.mpr ⟨p, hp, h⟩))
    exact ⟨Nat.lt_succ_of_le (Finset.le_sup (f := Prod.fst) hp), fun h' ↦ h (Or.inl h'),
      fun h' ↦ h (Or.inr ⟨hx, h'⟩)⟩
  obtain ⟨f, hf, hr⟩ := exists_seq_of_forall_finset_exists P rel extend
  refine ⟨f, fun k ↦ ⟨?_, ha _ (hf k).1⟩, fun k j h ↦ ?_⟩
  · exact (show StrictMono (fun i ↦ (f i).1) from fun _ _ h ↦ (hr _ _ h).1).id_le k
  rcases lt_or_gt_of_ne h with h|h
  · exact (hr _ _ h).2.1
  exact (hr _ _ h).2.2

/-- The Σ-product of continuum many real lines, punctured at zero. -/
abbrev Space := {x : PointGames.sigmaGroup ℝ // x ≠ 0}

private def point (A : Set ℝ) (hc : A.Countable) (hn : A.Nonempty) : Space := by
  classical
  refine ⟨⟨fun i ↦ if i ∈ A then 1 else 0, by
    change {i | (if i ∈ A then (1 : ℝ) else 0) ≠ 0}.Countable
    exact hc.mono fun i hi ↦ by_contra fun h ↦
      hi (ite_eq_right h)⟩, fun he ↦ ?_⟩
  obtain ⟨a, ha⟩ := hn
  have h := congrArg (fun x : PointGames.sigmaGroup ℝ ↦ x.val a) he
  change (if a ∈ A then (1 : ℝ) else 0) = 0 at h
  simp [ha] at h

private def spike (i : ℝ) : Space := point {i} (countable_singleton _) (singleton_nonempty _)

instance : Nonempty Space := ⟨spike 0⟩

instance : Nontrivial Space := by
  refine ⟨spike 0, spike 1, fun h ↦ ?_⟩
  have he := congrArg (fun x : Space ↦ x.val.val 0) h
  simp [spike, point] at he

/-- The inclusion into the entire Σ-product gives the embedding. -/
theorem embed : EmbedsInWGroup Space := by
  have := PointGames.sigma_wgroup (Γ := ℝ)
  exact EmbedsInWGroup.of_embedding IsEmbedding.subtypeVal

private def value (x : Space) : ℝ → ℝ := x.val.val

private theorem emb : IsEmbedding value := IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal

private theorem finite_test {U : Set Space} (h : IsOpen U) {x : Space} (hx : x ∈ U) :
    ∃ B : Finset ℝ, ∀ y : Space, (∀ i ∈ B, value y i = value x i) → y ∈ U := by
  have hn := h.mem_nhds hx
  rw [emb.toIsInducing.nhds_eq_comap, mem_comap, nhds_pi] at hn
  obtain ⟨V, hV, hs⟩ := hn
  obtain ⟨B, t, ht, hb⟩ := Filter.mem_pi'.mp hV
  refine ⟨B, fun y hy ↦ hs (hb fun i hi ↦ ?_)⟩
  rw [hy i hi]
  exact mem_of_mem_nhds (ht i)

/-- Closed sets of vectors supported to the right of successive cutoffs. -/
private def tails (n : ℕ) := {x : Space | ∀ i : ℝ, i ≤ n → value x i = 0}

private theorem closed (n : ℕ) : IsClosed (tails n) := by
  simp only [tails, ofPred_forall]
  exact isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦
    isClosed_eq ((continuous_apply i).comp emb.continuous) continuous_const

private theorem dec : Antitone tails :=
  fun _ _ h _ hx i hi ↦ hx i (hi.trans (Nat.cast_le.mpr h))

private theorem empty : ⋂ n, tails n = ∅ := by
  apply eq_empty_of_forall_notMem
  intro x hx
  apply x.property
  apply Subtype.ext
  funext i
  obtain ⟨n, hn⟩ := exists_nat_gt i
  exact mem_iInter.mp hx n i hn.le

private theorem spike_mem {n : ℕ} {i : ℝ} (hi : (n : ℝ) < i) : spike i ∈ tails n := by
  intro j hj
  exact ite_eq_right (show j ∉ ({i} : Set ℝ) from (hj.trans_lt hi).ne)

/-- Deleting zero destroys countable metacompactness. -/
theorem fails : ¬ CountablyMetacompactSpace Space := by
  classical
  intro h
  obtain ⟨G, ho, hg, he⟩ :=
    exists_open_supersets_of_countablyMetacompactSpace tails closed dec empty
  let H (n : ℕ) := ⋂ m ∈ Iic n, G m
  have hh (n) : IsOpen (H n) := (finite_Iic n).isOpen_biInter fun m _ ↦ ho m
  have ex (n : ℕ) (i : ℝ) :
      ∃ B : Finset ℝ, (n : ℝ) < i → ∀ y : Space,
        (∀ j ∈ B, value y j = value (spike i) j) → y ∈ H n := by
    by_cases hi : (n : ℝ) < i
    · obtain ⟨B, hB⟩ := finite_test (hh n) (x := spike i)
        (mem_iInter₂.mpr fun m hm ↦ hg m (dec hm (spike_mem hi)))
      exact ⟨B, fun _ ↦ hB⟩
    exact ⟨∅, fun hi' ↦ (hi hi').elim⟩
  choose B hb using ex
  obtain ⟨f, hf, hd⟩ := compatible B
  let A := range (fun k ↦ (f k).2)
  let x := point A (countable_range _) (range_nonempty _)
  have hx : x ∈ ⋂ n, G n := by
    refine mem_iInter.mpr fun k ↦ mem_iInter₂.mp
      (hb _ _ (hf k).2 x fun j hj ↦ ?_) k (hf k).1
    have he : j ∈ A ↔ j ∈ ({(f k).2} : Set ℝ) := by
      constructor
      · rintro ⟨m, rfl⟩
        obtain rfl : k = m := by_contra fun h ↦ hd _ _ h hj
        exact rfl
      · rintro rfl
        exact mem_range_self _
    by_cases hm : j ∈ A
    · simp [x, value, point, spike, A, show j = (f k).2 from he.mp hm]
    have hn := mt he.mpr hm
    simp [x, value, point, spike, hm, show j ≠ (f k).2 from hn]
  exact (show x ∉ ⋂ n, G n by simp [he]) hx

end TopologyByExample.MarkedSupports

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
section _Consolidated_007

/-!
# The open-natural extension of the indiscrete loop blow-up of the circle

Applying `OpenNatExtension` to `IndiscreteLoopBlowUp Circle` yields a ZFC example of a non-T₀,
completely normal, ultraconnected (hence strongly connected), arc-connected, locally path-connected
space that is not locally arc connected and not countably metacompact.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample

/-- The open-natural extension of the indiscrete loop blow-up of the circle. -/
abbrev OpenNatIndiscreteLoopCircle : Type := OpenNatExtension (IndiscreteLoopBlowUp Circle)

namespace OpenNatIndiscreteLoopCircle

private instance hasClosedPoint_circle : HasClosedPoint Circle :=
  ⟨1, isClosed_singleton⟩

private instance nontrivial_loop : Nontrivial (IndiscreteLoopBlowUp Circle) :=
  (IndiscreteLoopBlowUp.equivBlowUp (X := Circle)).symm.injective.nontrivial

/-- `OpenNatIndiscreteLoopCircle` is nonempty. -/
theorem nonempty : Nonempty OpenNatIndiscreteLoopCircle := inferInstance

/-- `OpenNatIndiscreteLoopCircle` is nontrivial. -/
theorem nontrivial : Nontrivial OpenNatIndiscreteLoopCircle := inferInstance

/-- `OpenNatIndiscreteLoopCircle` is not T₀. -/
theorem not_t0Space : ¬T0Space OpenNatIndiscreteLoopCircle :=
  OpenNatExtension.not_t0Space_of_not IndiscreteLoopBlowUp.not_t0Space

/-- `OpenNatIndiscreteLoopCircle` is ultraconnected. -/
theorem ultraconnectedSpace : UltraconnectedSpace OpenNatIndiscreteLoopCircle := inferInstance

/-- `OpenNatIndiscreteLoopCircle` is completely normal. -/
theorem completelyNormalSpace : CompletelyNormalSpace OpenNatIndiscreteLoopCircle := by
  let _ : CompletelyNormalSpace (IndiscreteLoopBlowUp Circle) :=
    IndiscreteLoopBlowUp.completelyNormalSpace_iff.2 inferInstance
  exact inferInstance

/-- `OpenNatIndiscreteLoopCircle` is arc connected. -/
theorem injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace OpenNatIndiscreteLoopCircle
    := by
  let _ : InjectivelyPathConnectedSpace Circle
      := injectivelyPathConnectedSpace_of_t2_pathPreconnected
  let _ : InjectivelyPathConnectedSpace (IndiscreteLoopBlowUp Circle) :=
    IndiscreteLoopBlowUp.injectivelyPathConnectedSpace_iff.2 inferInstance
  exact inferInstance

/-- `OpenNatIndiscreteLoopCircle` is locally path connected. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace OpenNatIndiscreteLoopCircle := by
  let _ : LocallyPathConnectedSpace Circle := TopologyByExample.Circle.locallyPathConnectedSpace
  let _ : LocallyPathConnectedSpace (IndiscreteLoopBlowUp Circle) :=
    IndiscreteLoopBlowUp.locallyPathConnectedSpace_iff.2 inferInstance
  exact OpenNatExtension.locallyPathConnectedSpace_iff.2 inferInstance

/-- `OpenNatIndiscreteLoopCircle` is not locally arc connected. -/
theorem not_locallyInjectivelyPathConnectedSpace : ¬LocallyInjectivelyPathConnectedSpace
    OpenNatIndiscreteLoopCircle :=
  OpenNatExtension.not_locallyInjectivelyPathConnectedSpace_of_not
    IndiscreteLoopBlowUp.not_locallyInjectivelyPathConnectedSpace

/-- `OpenNatIndiscreteLoopCircle` is not countably metacompact. -/
theorem not_countablyMetacompactSpace :
    ¬CountablyMetacompactSpace OpenNatIndiscreteLoopCircle :=
  OpenNatExtension.not_countablyMetacompactSpace

end OpenNatIndiscreteLoopCircle

end TopologyByExample

end

end _Consolidated_007

-- Source: TopologyByExample.Spaces.OpenNatIndiscreteLoopCube
section _Consolidated_008

/-!
# The open-natural extension of the indiscrete loop blow-up of the continuum cube

Applying `OpenNatExtension` to `IndiscreteLoopBlowUp ContinuumCube` yields a ZFC example of a
non-T₀, normal, non-completely-normal, ultraconnected (hence strongly connected), arc-connected,
locally path-connected space that is not locally arc connected and not countably metacompact.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample

/-- The open-natural extension of the indiscrete loop blow-up of the continuum cube. -/
abbrev OpenNatIndiscreteLoopCube : Type := OpenNatExtension (IndiscreteLoopBlowUp ContinuumCube)

namespace OpenNatIndiscreteLoopCube

private instance hasClosedPoint_cube : HasClosedPoint ContinuumCube :=
  ⟨fun _ ↦ 0, isClosed_singleton⟩

private instance nontrivial_loop : Nontrivial (IndiscreteLoopBlowUp ContinuumCube) :=
  (IndiscreteLoopBlowUp.equivBlowUp (X := ContinuumCube)).symm.injective.nontrivial

/-- `OpenNatIndiscreteLoopCube` is nonempty. -/
theorem nonempty : Nonempty OpenNatIndiscreteLoopCube := inferInstance

/-- `OpenNatIndiscreteLoopCube` is nontrivial. -/
theorem nontrivial : Nontrivial OpenNatIndiscreteLoopCube := inferInstance

/-- `OpenNatIndiscreteLoopCube` is not T₀. -/
theorem not_t0Space : ¬T0Space OpenNatIndiscreteLoopCube :=
  OpenNatExtension.not_t0Space_of_not IndiscreteLoopBlowUp.not_t0Space

/-- `OpenNatIndiscreteLoopCube` is ultraconnected. -/
theorem ultraconnectedSpace : UltraconnectedSpace OpenNatIndiscreteLoopCube := inferInstance

/-- `OpenNatIndiscreteLoopCube` is not completely normal. -/
theorem not_completelyNormalSpace : ¬CompletelyNormalSpace OpenNatIndiscreteLoopCube := fun h ↦
  ContinuumCube.not_completelyNormalSpace
    (IndiscreteLoopBlowUp.completelyNormalSpace_iff.1
      (OpenNatExtension.completelyNormalSpace_iff.1 h))

/-- `OpenNatIndiscreteLoopCube` is arc connected. -/
theorem injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace OpenNatIndiscreteLoopCube
    := by
  let _ : InjectivelyPathConnectedSpace ContinuumCube := ContinuumCube.injectivelyPathConnectedSpace
  let _ : InjectivelyPathConnectedSpace (IndiscreteLoopBlowUp ContinuumCube) :=
    IndiscreteLoopBlowUp.injectivelyPathConnectedSpace_iff.2 inferInstance
  exact inferInstance

/-- `OpenNatIndiscreteLoopCube` is locally path connected. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace OpenNatIndiscreteLoopCube := by
  let _ : LocallyInjectivelyPathConnectedSpace ContinuumCube
      := ContinuumCube.locallyInjectivelyPathConnectedSpace
  let _ : LocallyPathConnectedSpace ContinuumCube := inferInstance
  let _ : LocallyPathConnectedSpace (IndiscreteLoopBlowUp ContinuumCube) :=
    IndiscreteLoopBlowUp.locallyPathConnectedSpace_iff.2 inferInstance
  exact OpenNatExtension.locallyPathConnectedSpace_iff.2 inferInstance

/-- `OpenNatIndiscreteLoopCube` is not locally arc connected. -/
theorem not_locallyInjectivelyPathConnectedSpace : ¬LocallyInjectivelyPathConnectedSpace
    OpenNatIndiscreteLoopCube :=
  OpenNatExtension.not_locallyInjectivelyPathConnectedSpace_of_not
    IndiscreteLoopBlowUp.not_locallyInjectivelyPathConnectedSpace

/-- `OpenNatIndiscreteLoopCube` is not countably metacompact. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace OpenNatIndiscreteLoopCube :=
  OpenNatExtension.not_countablyMetacompactSpace

end OpenNatIndiscreteLoopCube

end TopologyByExample

end

end _Consolidated_008

-- Source: TopologyByExample.Spaces.PuncturedNormal
section _Consolidated_009

/-!
# The punctured Σ-product is not normal

The sets of vectors supported entirely on the natural numbers or entirely on
their complement cannot be separated. A single spike on the second side
avoids all tests around spikes on the first side.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.MarkedSupports

private def side (A : Set ℝ) := {x : Space | ∀ j ∉ A, value x j = 0}

private theorem side_closed (A : Set ℝ) : IsClosed (side A) := by
  simp only [side, ofPred_forall]
  exact isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦
    isClosed_eq ((continuous_apply j).comp emb.continuous) continuous_const

private theorem in_side (A : Set ℝ) {a : ℝ} (ha : a ∈ A) : spike a ∈ side A := by
  intro j hj
  have hne : j ≠ a := fun h ↦ hj (h.symm ▸ ha)
  simp [value, spike, point, hne]

/-- Supports in the natural numbers and their complement give two closed
sets which have no disjoint open neighbourhoods. -/
theorem not_normal : ¬ NormalSpace Space := by
  classical
  let A := range (Nat.cast : ℕ → ℝ)
  have hc : A.Countable := countable_range _
  have hi : A.Infinite := infinite_range_of_injective Nat.cast_injective
  have hd : Disjoint (side A) (side Aᶜ) := by
    apply disjoint_left.mpr
    intro x hx hy
    apply x.property
    apply Subtype.ext
    funext i
    by_cases h : i ∈ A
    · exact hy i (not_not.mpr h)
    exact hx i h
  intro h
  obtain ⟨U, V, hu, hv, hU, hV, hd'⟩ := normal_separation (side_closed A) (side_closed Aᶜ) hd
  choose B hb using fun a : A ↦ finite_test hu (hU (in_side A a.property))
  have : Countable A := hc.to_subtype
  have hs : (A ∪ ⋃ a, (B a : Set ℝ)).Countable :=
    hc.union (countable_iUnion fun a ↦ (B a).finite_toSet.countable)
  obtain ⟨b, hba, hbb⟩ : ∃ b : ℝ, b ∉ A ∧ ∀ a, b ∉ B a := by
    obtain ⟨b, _, hb⟩ := not_subset.mp (show ¬univ ⊆ A ∪ ⋃ a, (B a : Set ℝ) from
      fun h ↦ not_countable_univ (hs.mono h))
    exact ⟨b, fun h ↦ hb (Or.inl h), fun a h ↦ hb (Or.inr (mem_iUnion.mpr ⟨a, h⟩))⟩
  obtain ⟨C, hC⟩ := finite_test hv (hV (in_side Aᶜ hba))
  obtain ⟨a, ha, hac⟩ := not_subset.mp (show ¬A ⊆ C from fun h ↦ hi (C.finite_toSet.subset h))
  let x := point {a, b} (by simp) (insert_nonempty _ _)
  refine disjoint_left.mp hd' (hb ⟨a, ha⟩ x ?_) (hC x ?_)
  · intro j hj
    have hne : j ≠ b := fun e ↦ hbb ⟨a, ha⟩ (e ▸ hj)
    simp [x, point, value, spike, hne]
  intro j hj
  have hne : j ≠ a := fun e ↦ hac (e ▸ hj)
  simp [x, point, value, spike, hne]

end TopologyByExample.MarkedSupports

end

end _Consolidated_009

-- Source: TopologyByExample.Spaces.SparseGapGrid
section _Consolidated_010

/-!
# A sparse refinement of the gap grid

Require horizontal and vertical rays and a sparse diagonal sequence based at each
point to converge to all points below it. Adjoining one extra point to an upper
cone detects the order, so every homeomorphism is still a translation. A single
compact-open test isolates the identity by excluding sparse square boundaries.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.Spaces.SparseGapGrid

/-- The same points as the gap grid with a finer topology. -/
@[ext] structure X where
  /-- The underlying grid point. -/
  val : GapGrid.X

instance : Countable X := Function.Injective.countable (f := X.val) fun _ _ ↦ X.ext

/-- Translate a point of the grid by a vector. -/
def shift (x : X) (a b : ℤ) : X := ⟨⟨x.val.i + a, x.val.j + b⟩⟩

/-- Positions of the sparse diagonal points. -/
def t : ℕ → ℤ
  | 0 => 2
  | n + 1 => t n + 2 * n + 4

/-- Membership of the tails of three sequences. -/
def Tails (U : Set X) (x : X) : Prop :=
  ∀ᶠ n : ℕ in atTop, shift x n 0 ∈ U ∧ shift x 0 n ∈ U ∧ shift x (t n) (t n) ∈ U

instance : TopologicalSpace X where
  IsOpen U := ∀ x ∈ U, ∀ y : X, x.val ≤ y.val → Tails U y
  isOpen_univ := fun _ _ _ _ ↦ Eventually.of_forall (fun _ ↦ ⟨trivial, trivial, trivial⟩)
  isOpen_inter A B ha hb x hx y hy := by
    filter_upwards [ha x hx.1 y hy, hb x hx.2 y hy] with n hn hm
    exact ⟨⟨hn.1, hm.1⟩, ⟨hn.2.1, hm.2.1⟩, hn.2.2, hm.2.2⟩
  isOpen_sUnion s hs x hx y hy := by
    obtain ⟨U, hu, hx⟩ := hx
    filter_upwards [hs U hu x hx y hy] with n hn
    exact ⟨mem_sUnion_of_mem hn.1 hu, mem_sUnion_of_mem hn.2.1 hu, mem_sUnion_of_mem hn.2.2 hu⟩

private theorem isOpen_iff {U : Set X} :
    IsOpen U ↔ ∀ x ∈ U, ∀ y : X, x.val ≤ y.val → Tails U y := Iff.rfl

private theorem t_large (n : ℕ) : (n : ℤ) + 2 ≤ t n := by
  induction n with
  | zero => simp [t]
  | succ n ih => rw [t]; omega

private theorem tails_upper (y : X) : Tails {x | y.val ≤ x.val} y := by
  filter_upwards [eventually_ge_atTop 2] with n hn
  have := t_large n
  simp [shift, GapGrid.le_def]
  omega

private theorem open_upper (U : Set GapGrid.X) (hu : IsUpperSet U) :
    IsOpen (X.val ⁻¹' U) := by
  apply isOpen_iff.mpr
  intro x hx y hy
  filter_upwards [tails_upper y] with n hn
  exact ⟨hu hn.1 (hu hy hx), hu hn.2.1 (hu hy hx), hu hn.2.2 (hu hy hx)⟩

instance : T1Space X where
  t1 p := by
    apply isOpen_compl_iff.mp
    apply isOpen_iff.mpr
    intro x hx y hy
    filter_upwards [eventually_ge_atTop (p.val.i - y.val.i + 1).toNat,
      eventually_ge_atTop (p.val.j - y.val.j + 1).toNat] with n hi hj
    have := t_large n
    simp [shift, X.ext_iff, GapGrid.X.ext_iff]
    omega

private theorem insert_open {x y : X} (h : x.val ≤ y.val) {U : Set X}
    (hu : IsOpen U) (hx : x ∈ U) : IsOpen (insert y U) := by
  apply isOpen_iff.mpr
  rintro z (rfl | hz) w hw
  · filter_upwards [isOpen_iff.mp hu x hx w (h.trans hw)] with n hn
    exact ⟨Or.inr hn.1, Or.inr hn.2.1, Or.inr hn.2.2⟩
  · filter_upwards [isOpen_iff.mp hu z hz w hw] with n hn
    exact ⟨Or.inr hn.1, Or.inr hn.2.1, Or.inr hn.2.2⟩

private theorem recover (x y : X) (h : IsOpen (insert y (X.val ⁻¹' Ici x.val))) :
    x.val ≤ y.val := by
  obtain ⟨n, hn, hi, hj, -⟩ := ((eventually_ge_atTop 1).and
    (isOpen_iff.mp h y (mem_insert _ _) y le_rfl)).exists
  simp [shift, X.ext_iff, GapGrid.X.ext_iff, GapGrid.le_def] at hi hj ⊢
  omega

private theorem mono (f : X ≃ₜ X) {x y : X} (h : x.val ≤ y.val) : (f x).val ≤ (f y).val := by
  apply recover
  have hu := open_upper (Ici (f x).val) (IsUpperSet.Ici _)
  have ho := insert_open (x := x) h (hu.preimage f.continuous) (by simp)
  simpa [image_insert_eq, image_preimage_eq _ f.surjective] using f.isOpenMap _ ho

private theorem cont {f : GapGrid.X → GapGrid.X} (hf : Monotone f) : Continuous f :=
  continuous_def.mpr fun _ hu ↦ Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
    ((Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hu).preimage hf)

private def original (f : X ≃ₜ X) : GapGrid.X ≃ₜ GapGrid.X where
  toFun p := (f ⟨p⟩).val
  invFun p := (f.symm ⟨p⟩).val
  left_inv p := congrArg X.val (f.symm_apply_apply ⟨p⟩)
  right_inv p := congrArg X.val (f.apply_symm_apply ⟨p⟩)
  continuous_toFun := cont (fun {x y} h ↦ mono f (x := ⟨x⟩) (y := ⟨y⟩) h)
  continuous_invFun := cont (fun {x y} h ↦ mono f.symm (x := ⟨x⟩) (y := ⟨y⟩) h)

private theorem linear (f : X ≃ₜ X) (x y : X) :
    (f x).val.i - x.val.i = (f y).val.i - y.val.i ∧
      (f x).val.j - x.val.j = (f y).val.j - y.val.j :=
  GapGrid.translation (original f) x.val y.val

private theorem continuous_shift (a b : ℤ) : Continuous (fun x ↦ shift x a b) := by
  refine continuous_def.mpr fun U hu ↦ isOpen_iff.mpr ?_
  intro x hx y hy
  have h : (shift x a b).val ≤ (shift y a b).val := by
    simp [shift, GapGrid.le_def] at hy ⊢
    omega
  filter_upwards [isOpen_iff.mp hu (shift x a b) hx (shift y a b) h] with n hn
  simpa [shift, add_right_comm _ a, add_right_comm _ b] using hn

private def translate (a b : ℤ) : X ≃ₜ X where
  toFun x := shift x a b
  invFun x := shift x (-a) (-b)
  left_inv x := by simp [shift]
  right_inv x := by simp [shift]
  continuous_toFun := continuous_shift a b
  continuous_invFun := continuous_shift (-a) (-b)

/-- Translations act transitively. -/
theorem homogeneous : HomogeneousSpace X := by
  refine ⟨fun x y ↦ ⟨translate (y.val.i - x.val.i) (y.val.j - x.val.j), ?_⟩⟩
  change shift x _ _ = y
  simp [shift]

/-- Every homeomorphism acts by translation. -/
theorem abelian : AbelianHomeomorphismGroup X where
  out f g := by
    apply Homeomorph.ext
    intro x
    have := linear f (g x) x
    have := linear g (f x) x
    change g (f x) = f (g x)
    rw [X.ext_iff, GapGrid.X.ext_iff]
    omega

private def o : X := ⟨⟨0, 0⟩⟩

/-- The horizontal coordinate has no lower bound. -/
theorem not_compact : ¬ CompactSpace X := by
  intro hc
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover (fun i : ℤ ↦ {x : X | i ≤ x.val.i})
    (fun i ↦ open_upper {p | i ≤ p.i} (fun _ _ h hx ↦ le_trans hx (GapGrid.le_def.mp h).1))
    (fun x _ ↦ mem_iUnion.mpr ⟨x.val.i, le_refl x.val.i⟩)
  obtain ⟨b, hb⟩ := s.finite_toSet.bddBelow
  obtain ⟨i, h, hi⟩ := mem_iUnion₂.mp (hs (show (⟨⟨b - 1, 0⟩⟩ : X) ∈ univ from trivial))
  have := hb h
  change i ≤ b - 1 at hi
  omega

/-- Two nonempty open sets contain a common horizontal tail. -/
theorem hyperconnected : PreirreducibleSpace X where
  isPreirreducible_univ := by
    rintro U V hu hv ⟨x, -, hx⟩ ⟨y, -, hy⟩
    let z : X := ⟨⟨max x.val.i y.val.i, max x.val.j y.val.j + 2⟩⟩
    have h₁ : x.val ≤ z.val := by simp only [GapGrid.le_def, z]; omega
    have h₂ : y.val ≤ z.val := by simp only [GapGrid.le_def, z]; omega
    obtain ⟨n, hn, hm⟩ := ((isOpen_iff.mp hu x hx z h₁).and (isOpen_iff.mp hv y hy z h₂)).exists
    exact ⟨_, trivial, hn.1, hm.1⟩

/-- Horizontal translation by one has infinite order. -/
theorem not_torsion : ¬ TorsionHomeomorphismGroup X := by
  intro h
  let f := translate 1 0
  have iter (n : ℕ) : ((f : X → X)^[n] o).val.i = n := by
    induction n with
    | zero => rfl
    | succ n ih =>
      rw [Function.iterate_succ_apply']
      change ((f : X → X)^[n] o).val.i + 1 = _
      omega
  obtain ⟨n, hn, he⟩ := h.out f
  have := iter n
  rw [he] at this
  change (0 : ℤ) = n at this
  omega

private def K := insert o (range fun n ↦ shift o (t n) (t n))

private theorem compact_K : IsCompact K := by
  have ht : Tendsto (fun n ↦ shift o (t n) (t n)) atTop (𝓝 o) := by
    apply tendsto_nhds.mpr
    intro U ho hu
    filter_upwards [isOpen_iff.mp ho o hu o le_rfl] with n hn
    exact hn.2.2
  exact ht.isCompact_insert_range

private def Avoid (p : X) : Prop := ∀ m : ℕ, t m ≤ p.val.i → t m ≤ p.val.j →
    max p.val.i p.val.j ≠ t m + m + 1

private theorem t_mono : Monotone t := monotone_nat_of_le_succ fun n ↦ by rw [t]; omega

private theorem gap (m n : ℕ) (h : m + 1 ≤ n) : t m + m + 1 ≤ t n - n - 1 := by
  induction n, h using Nat.le_induction with
  | base => rw [t]; omega
  | succ k hk ih => rw [t]; omega

private theorem avoids_diag (y : X) (n : ℕ)
    (hi : y.val.i ≤ n) (hj : y.val.j ≤ n) (hl : -(n : ℤ) ≤ y.val.i) :
    Avoid (shift y (t n) (t n)) := by
  intro m _ _
  simp only [shift]
  rcases lt_trichotomy m n with h | rfl | h
  · have := gap m n h
    omega
  · omega
  · have h₁ := t_mono (show n + 1 ≤ m from h)
    rw [t] at h₁
    omega

private theorem avoids_open : IsOpen {p | Avoid p} := by
  apply isOpen_iff.mpr
  intro x hx y hy
  filter_upwards [eventually_ge_atTop (y.val.i.natAbs * 3 + y.val.j.natAbs * 3 + 3)] with n hn
  refine ⟨?_, ?_, avoids_diag _ _ (by omega) (by omega) (by omega)⟩
  · intro m hi hj
    have := t_large m
    simp only [shift] at hi hj ⊢
    omega
  · intro m hi hj
    have := t_large m
    simp only [shift] at hi hj ⊢
    omega

private def U := X.val ⁻¹' Ici o.val ∩ {p | Avoid p}

private theorem open_U : IsOpen U :=
  (open_upper (Ici o.val) (IsUpperSet.Ici _)).inter avoids_open

private theorem K_sub : K ⊆ U := by
  rintro x (rfl | ⟨n, rfl⟩)
  · refine ⟨le_refl o.val, fun m hi _ ↦ ?_⟩
    have := t_large m
    change t m ≤ 0 at hi
    omega
  · refine ⟨?_, avoids_diag _ _ (by simp [o]) (by simp [o]) (by simp [o])⟩
    have := t_large n
    simp [o, shift, GapGrid.le_def]
    omega

private theorem detects (f : X ≃ₜ X) (hf : MapsTo f K U) : f = Homeomorph.refl X := by
  have h : o.val ≤ (f o).val := (hf (mem_insert o _)).1
  simp only [GapGrid.le_def, o] at h
  have he : f o = o := by
    by_contra hn
    let n := (max (f o).val.i (f o).val.j - 1).toNat
    let d := shift o (t n) (t n)
    have hd : Avoid (f d) := (hf (show d ∈ K from Or.inr ⟨n, rfl⟩)).2
    have he := linear f d o
    simp only [X.ext_iff, GapGrid.X.ext_iff, o, d, shift, n] at he hn
    apply hd n <;> dsimp [d, o, n, shift] <;> omega
  apply Homeomorph.ext
  intro p
  have := linear f p o
  rw [he] at this
  change f p = p
  rw [X.ext_iff, GapGrid.X.ext_iff]
  omega

/-- A compact-open test isolates each translation. -/
theorem compactOpen : CompactOpenHomeoGroup X := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  have hd : DiscreteTopology (X ≃ₜ X) := by
    rw [discreteTopology_iff_isOpen_singleton]
    intro f
    have hset : {f} = {g : X ≃ₜ X | MapsTo g K (f '' U)} := by
      ext g
      constructor
      · rintro rfl
        exact fun x hx ↦ mem_image_of_mem _ (K_sub hx)
      · intro hg
        have he : g.trans f.symm = Homeomorph.refl X := by
          apply detects
          intro x hx
          obtain ⟨y, hy, he⟩ := hg hx
          change f.symm (g x) ∈ U
          rwa [← he, f.symm_apply_apply]
        apply mem_singleton_iff.mpr
        apply Homeomorph.ext
        intro x
        exact f.symm_apply_eq.mp (DFunLike.congr_fun he x)
    rw [hset]
    exact (ContinuousMap.isOpen_setOfPred_mapsTo compact_K (f.isOpenMap U open_U)).preimage
      continuous_induced_dom
  exact ⟨continuous_of_discreteTopology, continuous_of_discreteTopology⟩

end TopologyByExample.Spaces.SparseGapGrid

end

end _Consolidated_010
