/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Topology.Algebra.Module.LocallyConvex
public import Mathlib.Topology.Connected.LocallyPathConnected
public import Mathlib.Topology.Subpath
public import TopologyByExample.Theorems.PathToArc
public import TopologyByExample.Theorems.PlaneFixed.Arguments
import Mathlib.Tactic.Linarith

/-!
# Unique arcs and attached exterior arms

Organize unique arcs by intersections of paths, and adjoin disjoint exterior arms
while retaining this property. Lifts along arcs can then be normalized at a root.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PlaneFixed

/-! ## Path-connected intersections in uniquely arcwise connected spaces

A path-connected set has unique arcs precisely when its path-connected subsets
have path-connected nonempty intersections. We use this form of uniqueness to
work directly with planar subsets.
-/

section

open Set Function Topology unitInterval

/-- A path-connected domain with unique arcs. -/
structure ArcTree (X : Set ℂ) : Prop where
  /-- Any two points admit a path. -/
  path : IsPathConnected X
  /-- Two path-connected subsets are closed under taking their common arcs. -/
  meet : ∀ {A B : Set ℂ}, A ⊆ X → B ⊆ X → IsPathConnected A → IsPathConnected B →
    (A ∩ B).Nonempty → IsPathConnected (A ∩ B)

variable {X A B : Set ℂ} {x y : ℂ}

/-- Loop erasure in a set. -/
theorem simple_in (h : JoinedIn X x y) (hne : x ≠ y) :
    ∃ p : Path x y, Injective p ∧ range p ⊆ X := by
  obtain ⟨p, hp⟩ := h
  obtain ⟨q, hq, hs⟩ := PathLoopErasure.path_contains_injective p hne
  exact ⟨q, hq, hs.trans (range_subset_iff.mpr hp)⟩

theorem joined_interval {a : I → ℂ} (ha : Continuous a) (s t : I) :
    JoinedIn (a '' uIcc s t) (a s) (a t) := by
  let p : Path (a 0) (a 1) := ⟨⟨a, ha⟩, rfl, rfl⟩
  refine ⟨p.subpath s t, fun r ↦ ?_⟩
  change p.subpath s t r ∈ p '' _
  rw [← p.range_subpath]
  exact mem_range_self _

theorem curve_path {a : I → ℂ} (ha : Continuous a) : IsPathConnected (range a) := by
  refine ⟨_, mem_range_self 0, ?_⟩
  rintro _ ⟨t, rfl⟩
  exact (joined_interval ha 0 t).mono (image_subset_range _ _)

theorem simple_interval {a : I → ℂ} (ha : Continuous a) (hi : Injective a)
    {S : Set ℂ} (hc : IsPreconnected S) (hs : S ⊆ range a) {u v t : I}
    (hu : a u ∈ S) (hv : a v ∈ S) (ht : t ∈ Icc u v) : a t ∈ S := by
  have hc' := hc.preimage_of_isClosedMap hi ha.isClosedMap hs
  exact hc'.Icc_subset (show u ∈ a ⁻¹' S from hu) (show v ∈ a ⁻¹' S from hv) ht

namespace ArcTree

/-- Testing the intersection property on pairs of simple paths suffices. -/
theorem of_simple (h : IsPathConnected X)
    (hh : ∀ {x y : ℂ} (a b : Path x y), Injective a → Injective b →
      range a ⊆ X → range b ⊆ X → JoinedIn (range a ∩ range b) x y) : ArcTree X := by
  refine ⟨h, fun {A B} hA hB ha hb hn ↦ ?_⟩
  obtain ⟨x, hx⟩ := hn
  refine ⟨x, hx, fun {y} hy ↦ ?_⟩
  by_cases he : x = y
  · subst y
    exact JoinedIn.refl hx
  obtain ⟨a, hia, hsa⟩ := simple_in (ha.joinedIn _ hx.1 _ hy.1) he
  obtain ⟨b, hib, hsb⟩ := simple_in (hb.joinedIn _ hx.2 _ hy.2) he
  exact (hh a b hia hib (hsa.trans hA) (hsb.trans hB)).mono (inter_subset_inter hsa hsb)

theorem of_unique (h : IsPathConnected X)
    (hh : ∀ {x y : ℂ} (a b : Path x y), Injective a → Injective b →
      range a ⊆ X → range b ⊆ X → range a = range b) : ArcTree X := by
  refine of_simple h fun a b ha hb hsa hsb ↦ ?_
  rw [hh a b ha hb hsa hsb, inter_self]
  exact ⟨b, mem_range_self⟩

theorem sub (h : ArcTree X) (hs : A ⊆ X) (ha : IsPathConnected A) : ArcTree A :=
  ⟨ha, fun h₁ h₂ ↦ h.meet (h₁.trans hs) (h₂.trans hs)⟩

theorem between (h : ArcTree X) {a : I → ℂ} (hc : Continuous a) (hi : Injective a)
    (hs : range a ⊆ X) (hA : A ⊆ X) (ha : IsPathConnected A)
    {u v t : I} (hu : a u ∈ A) (hv : a v ∈ A) (ht : t ∈ Icc u v) : a t ∈ A := by
  have hm := h.meet hs hA (curve_path hc) ha ⟨_, mem_range_self u, hu⟩
  exact (simple_interval hc hi hm.isConnected.isPreconnected inter_subset_left
    ⟨mem_range_self u, hu⟩ ⟨mem_range_self v, hv⟩ ht).2

theorem contains (h : ArcTree X) {a : I → ℂ} (hc : Continuous a) (hi : Injective a)
    (hs : range a ⊆ X) (hA : A ⊆ X) (ha : IsPathConnected A)
    (hu : a 0 ∈ A) (hv : a 1 ∈ A) : range a ⊆ A := by
  rintro _ ⟨t, rfl⟩
  exact h.between hc hi hs hA ha hu hv ⟨t.property.1, t.property.2⟩

theorem preconnected (h : ArcTree X) (hA : A ⊆ X) (hB : B ⊆ X)
    (ha : IsPathConnected A) (hb : IsPathConnected B) : IsPreconnected (A ∩ B) := by
  rcases (A ∩ B).eq_empty_or_nonempty with he | he
  · rw [he]
    exact isPreconnected_empty
  exact (h.meet hA hB ha hb he).isConnected.isPreconnected

end ArcTree

end

/-! ## Joining arc trees at one point

The common point belongs to every connected set meeting both closed sides.
Retraction onto either side then preserves path-connected intersections.
-/

section

open Set Function Topology unitInterval

namespace ArcTree

variable {A B K L : Set ℂ} {p : ℂ}

theorem curve {a : I → ℂ} (ha : Continuous a) (hi : Injective a) :
    ArcTree (range a) := by
  refine ⟨curve_path ha, ?_⟩
  intro A B hA hB hca hcb hne
  obtain ⟨x, hx⟩ := hne
  refine ⟨x, hx, ?_⟩
  intro y hy
  obtain ⟨s, rfl⟩ := hA hx.1
  obtain ⟨t, rfl⟩ := hA hy.1
  apply (joined_interval ha s t).mono
  rintro _ ⟨r, hr, rfl⟩
  have help {S : Set ℂ} (h : IsPathConnected S) (hs : S ⊆ range a)
      (hu : a s ∈ S) (hv : a t ∈ S) : a r ∈ S := by
    rcases le_total s t with hst | hst
    · rw [uIcc_of_le hst] at hr
      exact simple_interval ha hi h.isConnected.isPreconnected hs hu hv hr
    rw [uIcc_of_ge hst] at hr
    exact simple_interval ha hi h.isConnected.isPreconnected hs hv hu hr
  exact ⟨help hca hA hx.1 hy.1, help hcb hB hx.2 hy.2⟩

theorem cross (ha : IsClosed A) (hb : IsClosed B) (hp : A ∩ B = {p})
    (hk : IsPreconnected K) (hs : K ⊆ A ∪ B) (hka : (K ∩ A).Nonempty)
    (hkb : (K ∩ B).Nonempty) : p ∈ K := by
  obtain ⟨x, hx, he⟩ := isPreconnected_closed_iff.mp hk _ _ ha hb hs hka hkb
  rw [hp] at he
  exact (mem_singleton_iff.mp he) ▸ hx

theorem side (ha : IsClosed A) (hb : IsClosed B) (hp : A ∩ B = {p})
    (hk : IsPathConnected K) (hs : K ⊆ A ∪ B) (hka : (K ∩ A).Nonempty) :
    IsPathConnected (K ∩ A) := by
  obtain ⟨f, hf, hfa, hfb⟩ := glue ha hb (continuousOn_id) (continuousOn_const (c := p))
    (fun x hx ↦ show x = p from mem_singleton_iff.mp (hp ▸ hx))
  have h : f '' K = K ∩ A := by
    apply Subset.antisymm
    · rintro _ ⟨x, hx, rfl⟩
      rcases hs hx with h | h
      · rw [hfa h]
        exact ⟨hx, h⟩
      rw [hfb h]
      exact ⟨cross ha hb hp hk.isConnected.isPreconnected hs hka ⟨x, hx, h⟩,
        (show p ∈ A ∩ B by rw [hp]; exact mem_singleton p).1⟩
    exact fun x hx ↦ ⟨x, hx.1, hfa hx.2⟩
  rw [← h]
  exact hk.image' (hf.mono hs)

/-- Finite attachment at a single point preserves unique arcs. -/
theorem attach (hA : ArcTree A) (hB : ArcTree B) (ha : IsClosed A) (hb : IsClosed B)
    (hp : A ∩ B = {p}) : ArcTree (A ∪ B) := by
  have hp' : B ∩ A = {p} := (inter_comm B A).trans hp
  have hep : p ∈ A ∩ B := hp.symm ▸ mem_singleton p
  refine ⟨hA.path.union hB.path ⟨p, hep⟩, ?_⟩
  intro K L hs ht hk hl hn
  have hleft (h : ((K ∩ L) ∩ A).Nonempty) : IsPathConnected ((K ∩ L) ∩ A) := by
    obtain ⟨x, hx, he⟩ := h
    rw [show (K ∩ L) ∩ A = (K ∩ A) ∩ (L ∩ A) by grind]
    exact hA.meet inter_subset_right inter_subset_right
      (side ha hb hp hk hs ⟨x, hx.1, he⟩) (side ha hb hp hl ht ⟨x, hx.2, he⟩)
      ⟨x, ⟨hx.1, he⟩, hx.2, he⟩
  have hright (h : ((K ∩ L) ∩ B).Nonempty) : IsPathConnected ((K ∩ L) ∩ B) := by
    obtain ⟨x, hx, he⟩ := h
    rw [show (K ∩ L) ∩ B = (K ∩ B) ∩ (L ∩ B) by grind]
    exact hB.meet inter_subset_right inter_subset_right
      (side hb ha hp' hk (hs.trans (union_comm _ _).subset) ⟨x, hx.1, he⟩)
      (side hb ha hp' hl (ht.trans (union_comm _ _).subset) ⟨x, hx.2, he⟩)
      ⟨x, ⟨hx.1, he⟩, hx.2, he⟩
  have he : K ∩ L = (K ∩ L) ∩ A ∪ (K ∩ L) ∩ B := by
    rw [← inter_union_distrib_left, inter_eq_left.mpr (inter_subset_left.trans hs)]
  rcases ((K ∩ L) ∩ A).eq_empty_or_nonempty with h | h
  · rw [h, empty_union] at he
    exact he.symm ▸ hright (he ▸ hn)
  rcases ((K ∩ L) ∩ B).eq_empty_or_nonempty with h' | h'
  · rw [h', union_empty] at he
    exact he.symm ▸ hleft (he ▸ hn)
  obtain ⟨x, hx, hxa⟩ := h
  obtain ⟨y, hy, hyb⟩ := h'
  have hpkl : p ∈ K ∩ L :=
    ⟨cross ha hb hp hk.isConnected.isPreconnected hs ⟨x, hx.1, hxa⟩ ⟨y, hy.1, hyb⟩,
     cross ha hb hp hl.isConnected.isPreconnected ht ⟨x, hx.2, hxa⟩ ⟨y, hy.2, hyb⟩⟩
  rw [he]
  exact (hleft ⟨x, hx, hxa⟩).union (hright ⟨y, hy, hyb⟩)
    ⟨p, ⟨hpkl, hep.1⟩, hpkl, hep.2⟩

end ArcTree

end

/-! ## Attaching exterior arcs in different complementary domains

The part of an exterior arc off the compactum lies in one open component. No
two of the chosen arcs enter the same component.
-/

section

open Set Function Topology unitInterval

/-- A compact plane arc tree with one exterior arc for each label. -/
structure Arms (ι : Type) where
  /-- The given compactum. -/
  base : Set ℂ
  /-- Compactness of the base. -/
  compact : IsCompact base
  /-- Unique arcs on the base. -/
  tree : ArcTree base
  /-- Exterior arcs, parameterized from their base points outwards. -/
  a : ι → I → ℂ
  /-- Each arc is continuous. -/
  cont : ∀ i, Continuous (a i)
  /-- Each arc is simple. -/
  inj : ∀ i, Injective (a i)
  /-- Initial point lies in the base. -/
  start : ∀ i, a i 0 ∈ base
  /-- Rest of the arc lies outside. -/
  outside : ∀ i t, 0 < t → a i t ∉ base
  /-- Different arms end in different complementary domains. -/
  sep : ∀ {i j}, JoinedIn baseᶜ (a i 1) (a j 1) → i = j

/-- A convenient interior parameter of an arm. -/
def half : I := ⟨1 / 2, by norm_num, by norm_num⟩

theorem half_pos : 0 < half := show (0 : ℝ) < 1 / 2 from by norm_num

theorem half_lt : half < 1 := show (1 / 2 : ℝ) < 1 from by norm_num

namespace Arms

variable {ι : Type} (A : Arms ι)

/-- Full trace of an arm. -/
def arm (i : ι) := range (A.a i)

/-- Outer endpoint of an arm. -/
def tip (i : ι) := A.a i 1

/-- Middle point of an arm. -/
def mid (i : ι) := A.a i half

/-- Complementary domain containing this arm. -/
def cell (i : ι) := pathComponentIn A.baseᶜ (A.tip i)

/-- Adjoin all the arms in full. -/
def carrier := A.base ∪ ⋃ i, A.arm i

/-- Adjoin the initial portions ending at the chosen middle points. -/
def core := A.base ∪ ⋃ i, A.a i '' Iic half

theorem arm_compact (i : ι) : IsCompact (A.arm i) := isCompact_range (A.cont i)

theorem arm_tree (i : ι) : ArcTree (A.arm i) := ArcTree.curve (A.cont i) (A.inj i)

theorem tip_arm (i : ι) : A.tip i ∈ A.arm i := mem_range_self _

theorem mid_arm (i : ι) : A.mid i ∈ A.arm i := mem_range_self _

theorem arm_le (i : ι) : A.arm i ⊆ A.carrier := subset_union_of_subset_right
  (subset_iUnion (fun j ↦ A.arm j) i) _

theorem base_carrier : A.base ⊆ A.carrier := subset_union_left

theorem base_core : A.base ⊆ A.core := subset_union_left

theorem core_carrier : A.core ⊆ A.carrier := by
  rintro x (hx | hx)
  · exact A.base_carrier hx
  obtain ⟨i, hi⟩ := mem_iUnion.mp hx
  exact A.arm_le i (image_subset_range _ _ hi)

theorem mid_core (i : ι) : A.mid i ∈ A.core :=
  .inr (mem_iUnion.mpr ⟨i, half, le_rfl, rfl⟩)

theorem tip_carrier (i : ι) : A.tip i ∈ A.carrier := A.arm_le i (A.tip_arm i)

theorem tip_out (i : ι) : A.tip i ∉ A.base := A.outside i 1 zero_lt_one

theorem mid_out (i : ι) : A.mid i ∉ A.base := A.outside i half half_pos

theorem cell_open (i : ι) : IsOpen (A.cell i) :=
  A.compact.isClosed.isOpen_compl.pathComponentIn _

theorem cell_out {i : ι} {x : ℂ} (h : x ∈ A.cell i) : x ∉ A.base :=
  (show JoinedIn A.baseᶜ (A.tip i) x from h).target_mem

theorem tip_cell (i : ι) : A.tip i ∈ A.cell i := JoinedIn.refl (A.tip_out i)

theorem cell_unique {i j : ι} {x : ℂ} (hi : x ∈ A.cell i) (hj : x ∈ A.cell j) : i = j :=
  A.sep ((show JoinedIn A.baseᶜ (A.tip i) x from hi).trans
    (show JoinedIn A.baseᶜ (A.tip j) x from hj).symm)

theorem arm_cell {i : ι} {x : ℂ} (h : x ∈ A.arm i) (hx : x ∉ A.base) :
    x ∈ A.cell i := by
  obtain ⟨t, rfl⟩ := h
  have ht : 0 < t := lt_of_le_of_ne (show 0 ≤ t from t.property.1) (fun e ↦ hx (e ▸ A.start i))
  apply (joined_interval (A.cont i) 1 t).mono
  rw [uIcc_of_ge (show t ≤ 1 from t.property.2)]
  rintro _ ⟨u, hu, rfl⟩
  exact A.outside i u (ht.trans_le hu.1)

theorem cell_arm {i : ι} {x : ℂ} (h : x ∈ A.cell i) (hx : x ∈ A.carrier) :
    x ∈ A.arm i := by
  obtain ⟨j, hj⟩ := mem_iUnion.mp (hx.resolve_left (A.cell_out h))
  exact A.cell_unique h (A.arm_cell hj (A.cell_out h)) ▸ hj

theorem tip_not_core (i : ι) : A.tip i ∉ A.core := by
  intro h
  obtain ⟨j, t, ht, he⟩ := mem_iUnion.mp (h.resolve_left (A.tip_out i))
  have h' : A.tip i ∈ A.arm j := ⟨t, he⟩
  obtain rfl := A.cell_unique (A.tip_cell i) (A.arm_cell h' (A.tip_out i))
  have e := A.inj i he
  exact half_lt.not_ge (e ▸ (show t ≤ half from ht))

theorem base_arm (i : ι) : A.base ∩ A.arm i = {A.a i 0} := by
  ext x
  constructor
  · rintro ⟨h, t, rfl⟩
    rcases (show 0 ≤ t from t.property.1).eq_or_lt with e | e
    · rw [← e]
      rfl
    exact (A.outside i t e h).elim
  rintro rfl
  exact ⟨A.start i, mem_range_self _⟩

end Arms

end

/-! ## Unique arcs after adjoining all the exterior arms

Even with infinitely many arms, every simple path stays in the compactum
and the two arms at its endpoints. A visit to any other arm would repeat
the attachment point.
-/

section

open Set Function Topology unitInterval

namespace Arms

variable {ι : Type} (A : Arms ι)

theorem arm_compl (i : ι) : A.arm i ∩ (A.cell i)ᶜ = {A.a i 0} := by
  ext x
  constructor
  · intro hx
    have hb : x ∈ A.base := Classical.byContradiction fun h ↦ hx.2 (A.arm_cell hx.1 h)
    exact A.base_arm i ▸ (show x ∈ A.base ∩ A.arm i from ⟨hb, hx.1⟩)
  rintro rfl
  exact ⟨mem_range_self _, fun h ↦ A.cell_out h (A.start i)⟩

theorem through_root {K : Set ℂ} (hK : K ⊆ A.carrier) (hk : IsPreconnected K)
    {i : ι} {x y : ℂ} (hx : x ∈ K) (hy : y ∈ K)
    (hi : x ∈ A.cell i) (hj : y ∉ A.cell i) : A.a i 0 ∈ K := by
  have hs : K ⊆ A.arm i ∪ (A.cell i)ᶜ := by
    intro z hz
    by_cases h : z ∈ A.cell i
    · exact .inl (A.cell_arm h (hK hz))
    exact .inr h
  exact ArcTree.cross (A.arm_compact i).isClosed (A.cell_open i).isClosed_compl
    (A.arm_compl i) hk hs ⟨x, hx, A.cell_arm hi (hK hx)⟩ ⟨y, hy, hj⟩

theorem cell_end {a : I → ℂ} (ha : Continuous a) (hi : Injective a)
    (hs : range a ⊆ A.carrier) {i : ι} {t : I} (ht : a t ∈ A.cell i) :
    a 0 ∈ A.cell i ∨ a 1 ∈ A.cell i := by
  by_contra! h
  obtain ⟨u, hu, he⟩ := A.through_root (K := a '' Iic t)
    ((image_subset_range _ _).trans hs) (isPreconnected_Iic.image a ha.continuousOn)
    ⟨t, le_rfl, rfl⟩ ⟨0, t.property.1, rfl⟩ ht h.1
  obtain ⟨v, hv, hf⟩ := A.through_root (K := a '' Ici t)
    ((image_subset_range _ _).trans hs) (isPreconnected_Ici.image a ha.continuousOn)
    ⟨t, le_rfl, rfl⟩ ⟨1, t.property.2, rfl⟩ ht h.2
  obtain rfl := hi (he.trans hf.symm)
  have e : u = t := le_antisymm hu hv
  rw [← e, he] at ht
  exact A.cell_out ht (A.start i)

/-- The domain consisting of any two arms and the compactum. -/
theorem pair (i j : ι) : ArcTree (A.base ∪ A.arm i ∪ A.arm j) := by
  have h := A.tree.attach (A.arm_tree i) A.compact.isClosed
    (A.arm_compact i).isClosed (A.base_arm i)
  by_cases he : i = j
  · rw [← he, union_assoc, union_self]
    exact h
  apply h.attach (A.arm_tree j) (A.compact.union (A.arm_compact i)).isClosed
    (A.arm_compact j).isClosed (p := A.a j 0)
  rw [← A.base_arm j]
  refine Subset.antisymm (fun x hx ↦ ⟨?_, hx.2⟩) (inter_subset_inter_left _ subset_union_left)
  by_contra hn
  exact he (A.cell_unique (A.arm_cell (hx.1.resolve_left hn) hn) (A.arm_cell hx.2 hn))

theorem arc_pair {x y : ℂ} {p : Path x y} (hp : Injective p)
    (hs : range p ⊆ A.carrier) {i j : ι} (hx : x ∈ A.base ∪ A.arm i)
    (hy : y ∈ A.base ∪ A.arm j) : range p ⊆ A.base ∪ A.arm i ∪ A.arm j := by
  rintro z ⟨t, rfl⟩
  by_cases h : p t ∈ A.base
  · exact .inl (.inl h)
  obtain ⟨k, hk⟩ := mem_iUnion.mp ((hs (mem_range_self t)).resolve_left h)
  have he := A.cell_end p.continuous hp hs (A.arm_cell hk h)
  rw [p.source, p.target] at he
  rcases he with he | he
  · have e := A.cell_unique he
      (A.arm_cell (hx.resolve_left (A.cell_out he)) (A.cell_out he))
    exact .inl (.inr (e ▸ hk))
  have e := A.cell_unique he
    (A.arm_cell (hy.resolve_left (A.cell_out he)) (A.cell_out he))
  exact .inr (e ▸ hk)

theorem carrier_path : IsPathConnected A.carrier := by
  obtain ⟨x, hx⟩ := A.tree.path.nonempty
  refine ⟨x, A.base_carrier hx, ?_⟩
  rintro y (hy | hy)
  · exact (A.tree.path.joinedIn _ hx _ hy).mono A.base_carrier
  obtain ⟨i, hi⟩ := mem_iUnion.mp hy
  exact ((A.tree.path.joinedIn _ hx _ (A.start i)).mono A.base_carrier).trans
    (((A.arm_tree i).path.joinedIn _ (mem_range_self 0) _ hi).mono (A.arm_le i))

theorem carrier_tree [Nonempty ι] : ArcTree A.carrier := by
  apply ArcTree.of_simple A.carrier_path
  intro x y p q hp hq sp sq
  have h (z) (hz : z ∈ A.carrier) : ∃ i, z ∈ A.base ∪ A.arm i := by
    rcases hz with hz | hz
    · exact ⟨Classical.arbitrary ι, .inl hz⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp hz
    exact ⟨i, .inr hi⟩
  obtain ⟨i, hi⟩ := h x (sp ⟨0, p.source⟩)
  obtain ⟨j, hj⟩ := h y (sp ⟨1, p.target⟩)
  have hx : x ∈ range p ∩ range q := ⟨⟨0, p.source⟩, 0, q.source⟩
  have hy : y ∈ range p ∩ range q := ⟨⟨1, p.target⟩, 1, q.target⟩
  exact ((A.pair i j).meet (A.arc_pair hp sp hi hj) (A.arc_pair hq sq hi hj)
    (curve_path p.continuous) (curve_path q.continuous) ⟨x, hx⟩).joinedIn x hx y hy

theorem core_path : IsPathConnected A.core := by
  obtain ⟨x, hx⟩ := A.tree.path.nonempty
  refine ⟨x, A.base_core hx, ?_⟩
  rintro y (hy | hy)
  · exact (A.tree.path.joinedIn _ hx _ hy).mono A.base_core
  obtain ⟨i, t, ht, rfl⟩ := mem_iUnion.mp hy
  refine ((A.tree.path.joinedIn _ hx _ (A.start i)).mono A.base_core).trans
    ((joined_interval (A.cont i) 0 t).mono ?_)
  rw [uIcc_of_le (show 0 ≤ t from t.property.1)]
  rintro _ ⟨u, hu, rfl⟩
  exact .inr (mem_iUnion.mpr ⟨i, u, hu.2.trans ht, rfl⟩)

theorem core_tree [Nonempty ι] : ArcTree A.core := A.carrier_tree.sub A.core_carrier A.core_path

end Arms

end

/-! ## Lifting a circle map along all arcs

Fix the value at a root. Unique arcs make the real values obtained on individual
arcs agree, and the resulting function is continuous on every path image.
-/

section

open Set Function Topology unitInterval

/-- Continuity on each path image, allowing discontinuities on the whole space. -/
def Along {Y : Type*} [TopologicalSpace Y] (X : Set ℂ) (f : ℂ → Y) : Prop :=
  ∀ a : I → ℂ, Continuous a → range a ⊆ X → ContinuousOn f (range a)

namespace Along

variable {Y : Type*} [TopologicalSpace Y] {X : Set ℂ} {f : ℂ → Y}

theorem comp (h : Along X f) {a : I → ℂ} (ha : Continuous a) (hs : range a ⊆ X) :
    Continuous (fun t ↦ f (a t)) :=
  (h a ha hs).comp_continuous ha (fun t ↦ mem_range_self t)

theorem mono {D : Set ℂ} (h : Along X f) (hd : D ⊆ X) : Along D f :=
  fun p hp hs ↦ h p hp (hs.trans hd)

theorem const {K : Set ℂ} {u v : ℂ → ℝ} (hu : Along X u) (hv : Along X v) (hs : K ⊆ X)
    (hk : IsPathConnected K) (he : ∀ x ∈ K, (u x : Turn) = (v x : Turn))
    {x y : ℂ} (hx : x ∈ K) (hy : y ∈ K) : u x - v x = u y - v y := by
  obtain ⟨p, hp⟩ := hk.joinedIn _ hx _ hy
  have h := range_subset_iff.mpr hp
  exact turn_sub_const (isPreconnected_range p.continuous)
    (hu p p.continuous (h.trans hs)) (hv p p.continuous (h.trans hs))
    (fun x hx ↦ he x (h hx)) ⟨0, p.source⟩ ⟨1, p.target⟩

end Along

variable {X : Set ℂ} {f : ℂ → Turn}

/-- Real representatives can be normalized on any set supporting a lift. -/
theorem LiftsOn.normalize (h : LiftsOn f X) {r : ℂ} (hr : r ∈ X) :
    ∃ u : ℂ → ℝ, ContinuousOn u X ∧ (∀ x ∈ X, (u x : Turn) = f x) ∧
      u r = principal (f r) := by
  obtain ⟨v, hv, he⟩ := h
  exact ⟨fun x ↦ v x - v r + principal (f r), (hv.sub continuousOn_const).add continuousOn_const,
    fun x hx ↦ by simp [he x hx, he r hr], by simp⟩

theorem exists_root_path (hX : ArcTree X) (hf : ContinuousOn f X)
    {r : ℂ} (hr : r ∈ X) : ∀ x ∈ X,
    ∃ K ⊆ X, IsCompact K ∧ IsPathConnected K ∧ r ∈ K ∧ x ∈ K ∧ LiftsOn f K := by
  intro x hx
  by_cases he : r = x
  · subst x
    exact ⟨{r}, singleton_subset_iff.mpr hr, isCompact_singleton, isPathConnected_singleton r,
      rfl, rfl, fun y ↦ principal (f y), continuousOn_singleton _ _, fun _ _ ↦ principal_coe _⟩
  obtain ⟨a, hi, hs⟩ := simple_in (hX.path.joinedIn _ hr x hx) he
  have hc := isCompact_range a.continuous
  exact ⟨range a, hs, hc, curve_path a.continuous, ⟨0, a.source⟩, ⟨1, a.target⟩,
    lift_subarc a.continuous hi hc.isClosed subset_rfl (hf.mono hs)⟩

/-- Every circle map lifts on all compact path images at once. -/
theorem ArcTree.realize (hX : ArcTree X) (hf : ContinuousOn f X) :
    ∃ u : ℂ → ℝ, (∀ x ∈ X, (u x : Turn) = f x) ∧
      ∀ K ⊆ X, IsCompact K → IsPathConnected K → LiftsOn f K → ContinuousOn u K := by
  classical
  obtain ⟨r, hr⟩ := hX.path.nonempty
  choose! D hs hc hp hro hx hl using exists_root_path hX hf hr
  have hw (x) (h : x ∈ X) := (hl x h).normalize (hro x h)
  choose! w hwc hwe hwr using hw
  let u (x : ℂ) := w x x
  refine ⟨u, fun x h ↦ hwe x h x (hx x h), ?_⟩
  intro K hK hk hpk hlk
  obtain ⟨x, h⟩ := hpk.nonempty
  have h' := hK h
  let S := D x ∪ K
  have hs' : S ⊆ X := union_subset (hs x h') hK
  have hp' : IsPathConnected S := (hp x h').union hpk ⟨x, hx _ h', h⟩
  have hr' : r ∈ S := .inl (hro x h')
  have hls : LiftsOn f S := (hl x h').union (hc x h').isClosed hk.isClosed
    (hX.preconnected (hs x h') hK (hp x h') hpk) hlk
  obtain ⟨v, hv, he, hr'v⟩ := hls.normalize hr'
  apply (hv.mono (show K ⊆ S from subset_union_right)).congr
  intro y hy
  have h'' := hK hy
  have hm := hX.preconnected (hs y h'') hs' (hp y h'') hp'
  have he' := turn_sub_const hm ((hwc y h'').mono inter_subset_left) (hv.mono inter_subset_right)
    (fun z hz ↦ (hwe y h'' z hz.1).trans (he z hz.2).symm)
    ⟨hx y h'', Or.inr hy⟩ ⟨hro y h'', hr'⟩
  rw [hwr y h'', hr'v, sub_self] at he'
  exact sub_eq_zero.mp he'

theorem subinterval_path {a : I → ℂ} (ha : Continuous a) {s t : I} (hst : s ≤ t) :
    IsPathConnected (a '' Icc s t) := by
  refine ⟨_, mem_image_of_mem _ (left_mem_Icc.mpr hst), ?_⟩
  rintro _ ⟨u, hu, rfl⟩
  apply (joined_interval ha s u).mono
  rw [uIcc_of_le hu.1]
  exact image_mono (Icc_subset_Icc_right hu.2)

theorem ArcTree.lift (hX : ArcTree X) (hf : ContinuousOn f X) :
    ∃ u : ℂ → ℝ, Along X u ∧ ∀ x ∈ X, (u x : Turn) = f x := by
  obtain ⟨u, hu, he⟩ := hX.realize hf
  refine ⟨u, ?_, hu⟩
  intro a ha hs
  have hc : Continuous (fun t ↦ u (a t)) := by
    apply continuous_iff_continuousAt.mpr
    intro x
    obtain ⟨U, ho, hx, hl⟩ := local_lift (isCompact_range ha).isClosed (hf.mono hs) (a x)
    obtain ⟨s, t, hst, hm, hsub⟩ :=
      exists_Icc_mem_subset_of_mem_nhds (ha.continuousAt (ho.mem_nhds hx))
    have hi : a '' Icc s t ⊆ range a ∩ U := subset_inter (image_subset_range _ _)
      (image_subset_iff.mpr hsub)
    have hu' := he _ ((image_subset_range _ _).trans hs) (isCompact_Icc.image ha)
      (subinterval_path ha (hst.1.trans hst.2)) (hl.mono hi)
    exact (hu'.comp ha.continuousOn (mapsTo_image _ _)).continuousAt hm
  obtain ⟨g, hg, he⟩ := descend isCompact_univ ha.continuousOn hc.continuousOn
    (fun _ _ _ _ e ↦ congrArg u e)
  rw [image_univ] at hg
  exact hg.congr (by rintro _ ⟨x, rfl⟩; exact (he x (mem_univ x)).symm)

end

end TopologyByExample.PlaneFixed
