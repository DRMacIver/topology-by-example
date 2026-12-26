/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.CompactlyCoherentSpace
public import Mathlib.Topology.Constructions.SumProd
public import Mathlib.Topology.Separation.Basic
public import Mathlib.Data.Set.Countable
import Mathlib.Tactic.TypeStar

/-!
# Columns through compact cells

Level `n` consists of `n + 1` disjoint copies of a space `Z`. A label `g` selects
one cell on each level, and a point `e g` in that cell. The topology is final
for the cells and the resulting sequences with a common limit. If `e` is injective
and the cells are compact T₁ spaces, the finite unions of cells and convergent
sequences are cofinal among the compact subsets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.CompactCellColumns

/-- A choice of one cell at each level. -/
abbrev Label := ∀ n : ℕ, Fin (n + 1)

/-- A cell index, comprising the level and a position on that level. -/
abbrev Slot := Σ n : ℕ, Fin (n + 1)

/-- Copies of `Z` with a common limit along the designated columns. -/
inductive Space {Z : Type} (e : Label → Z)
  /-- The common limit. -/
  | tip
  /-- The point `z` in the cell indexed by `s`. -/
  | pt (s : Slot) (z : Z)

open Space

variable {Z : Type} {e : Label → Z}

/-- The point in the `n`th level of column `g`. -/
def mark (e : Label → Z) (g : Label) (n : ℕ) : Space e := pt ⟨n, g n⟩ (e g)

/-- The first `m` levels. -/
def first (e : Label → Z) (m : ℕ) : Set (Space e) :=
  ⋃ n ∈ Iio m, ⋃ i : Fin (n + 1), range (pt ⟨n, i⟩)

/-- The convergent sequence for one label, including the limit. -/
def column (e : Label → Z) (g : Label) : Set (Space e) := insert tip (range (mark e g))

/-- A bound for compact sets, compact when `F` is finite and the cells compact. -/
def hull (e : Label → Z) (m : ℕ) (F : Set Label) : Set (Space e) :=
  insert tip (first e m ∪ ⋃ g ∈ F, range (mark e g))

theorem mem_first {s : Slot} {z : Z} {m : ℕ} : pt s z ∈ first e m ↔ s.1 < m := by
  rcases s with ⟨n, i⟩
  simp [first]

theorem hull_mono {m n : ℕ} {F G : Set Label} (hm : m ≤ n) (hf : F ⊆ G) :
    hull e m F ⊆ hull e n G :=
  insert_subset_insert (union_subset_union (biUnion_subset_biUnion_left (Iio_subset_Iio hm))
    (biUnion_subset_biUnion_left hf))

theorem pt_injective (s : Slot) : Function.Injective (pt (e := e) s) :=
  fun _ _ h ↦ (pt.inj h).2

variable [TopologicalSpace Z]

instance : TopologicalSpace (Space e) where
  IsOpen U := (∀ s, IsOpen (pt s ⁻¹' U)) ∧ (tip ∈ U → ∀ g, ∀ᶠ n in atTop, mark e g n ∈ U)
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, fun _ _ ↦ Eventually.of_forall fun _ ↦ trivial⟩
  isOpen_inter _ _ hU hV :=
    ⟨fun s ↦ (hU.1 s).inter (hV.1 s), fun h g ↦ (hU.2 h.1 g).and (hV.2 h.2 g)⟩
  isOpen_sUnion 𝒰 h := by
    refine ⟨fun s ↦ ?_, fun ⟨U, hU, ht⟩ g ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (h U hU).1 s
    · exact ((h U hU).2 ht g).mono fun _ hn ↦ ⟨U, hU, hn⟩

theorem isOpen_iff {U : Set (Space e)} :
    IsOpen U ↔ (∀ s, IsOpen (pt s ⁻¹' U)) ∧
      (tip ∈ U → ∀ g, ∀ᶠ n in atTop, mark e g n ∈ U) := Iff.rfl

theorem isOpen_image {s : Slot} {U : Set Z} (hu : IsOpen U) :
    IsOpen (pt (e := e) s '' U) := by
  refine ⟨fun t ↦ ?_, fun ⟨_, _, h⟩ ↦ nomatch h⟩
  by_cases h : s = t
  · subst t
    rwa [preimage_image_eq _ (pt_injective s)]
  · have : pt (e := e) t ⁻¹' (pt s '' U) = ∅ := by
      exact eq_empty_of_forall_notMem fun _ ⟨_, _, he⟩ ↦ h (pt.inj he).1
    rw [this]
    exact isOpen_empty

theorem continuous_pt (s : Slot) : Continuous (pt (e := e) s) :=
  continuous_def.mpr fun _ hU ↦ hU.1 s

theorem isOpenEmbedding_pt (s : Slot) : IsOpenEmbedding (pt (e := e) s) :=
  .of_continuous_injective_isOpenMap (continuous_pt s) (pt_injective s) fun _ ↦ isOpen_image

theorem isClosedEmbedding_pt (s : Slot) : IsClosedEmbedding (pt (e := e) s) := by
  refine ⟨(isOpenEmbedding_pt s).isEmbedding, isOpen_compl_iff.mp ⟨fun t ↦ ?_, fun _ g ↦ ?_⟩⟩
  · by_cases h : s = t
    · subst t
      simp
    · have : pt (e := e) t ⁻¹' (range (pt s))ᶜ = univ := by
        exact eq_univ_of_forall fun _ ⟨_, he⟩ ↦ h (pt.inj he).1
      rw [this]
      exact isOpen_univ
  · filter_upwards [eventually_gt_atTop s.1] with n hn
    rintro ⟨_, he⟩
    exact hn.ne (congrArg Sigma.fst (pt.inj he).1)

instance [T1Space Z] : T1Space (Space e) where
  t1 x := by
    cases x with
    | tip =>
      refine isOpen_compl_iff.mp ⟨fun s ↦ ?_, fun h ↦ (h rfl).elim⟩
      have : pt (e := e) s ⁻¹' ({tip} : Set (Space e))ᶜ = univ :=
        eq_univ_of_forall fun z h ↦ by cases (mem_singleton_iff.mp h)
      rw [this]
      exact isOpen_univ
    | pt s z => simpa using (isClosedEmbedding_pt (e := e) s).isClosedMap {z} isClosed_singleton

theorem tendsto_tip (g : Label) : Tendsto (mark e g) atTop (𝓝 tip) :=
  tendsto_nhds.mpr fun _ ho hu ↦ ho.2 hu g

theorem isCompact_column (g : Label) : IsCompact (column e g) :=
  (tendsto_tip g).isCompact_insert_range

theorem isCompact_first [CompactSpace Z] (m : ℕ) : IsCompact (first e m) :=
  (finite_Iio m).isCompact_biUnion fun n _ ↦ isCompact_iUnion fun i ↦
    isCompact_range (continuous_pt ⟨n, i⟩)

theorem isCompact_hull [CompactSpace Z] (m : ℕ) {F : Set Label} (hf : F.Finite) :
    IsCompact (hull e m F) := by
  have h : hull e m F = insert tip (first e m) ∪ ⋃ g ∈ F, column e g := by
    ext x
    by_cases heq : x = tip <;> simp [hull, column, heq]
  rw [h]
  exact (isCompact_first m).insert _ |>.union (hf.isCompact_biUnion fun g _ ↦ isCompact_column g)

omit [TopologicalSpace Z] in
/-- Each point on a level belongs to at most one column. -/
private theorem labels_finite (he : Function.Injective e) (a : Slot × Z) :
    {g | pt a.1 a.2 ∈ range (mark e g)}.Finite := by
  apply Set.Subsingleton.finite
  rintro g ⟨i, hi⟩ g' ⟨j, hj⟩
  exact he (pt.inj (hi.trans hj.symm)).2

/-- A compact subset meets only finitely many levels off finitely many columns. -/
theorem compact_bound [T1Space Z] (he : Function.Injective e)
    {K : Set (Space e)} (hk : IsCompact K) :
    ∃ m, ∃ F : Set Label, F.Finite ∧ K ⊆ hull e m F := by
  classical
  by_contra! hn
  -- Recursively avoid all earlier levels and all the columns already met.
  have next (l : List (Slot × Z)) : ∃ p : Slot × Z, pt p.1 p.2 ∈ K ∧
      ∀ q ∈ l, q.1.1 < p.1.1 ∧
        ∀ g, pt q.1 q.2 ∈ range (mark e g) → pt p.1 p.2 ∉ range (mark e g) := by
    let m := l.toFinset.sup fun p ↦ p.1.1
    obtain ⟨x, hx, h⟩ := not_subset.mp (hn (m + 1) _
      (l.toFinset.finite_toSet.biUnion fun q _ ↦ labels_finite he q))
    cases x with
    | tip => exact (h (mem_insert _ _)).elim
    | pt s z =>
      have hs : m < s.1 := not_le.mp fun h' ↦
        h (Or.inr (Or.inl (mem_first.mpr (Nat.lt_succ_of_le h'))))
      refine ⟨(s, z), hx, fun q hq ↦ ?_⟩
      have hq' : q ∈ l.toFinset := List.mem_toFinset.mpr hq
      refine ⟨(Finset.le_sup (f := fun a : Slot × Z ↦ a.1.1) hq').trans_lt hs, ?_⟩
      exact fun g hg hp ↦ h (Or.inr (Or.inr (mem_iUnion₂.mpr
        ⟨g, mem_iUnion₂.mpr ⟨q, hq', hg⟩, hp⟩)))
  choose f hf hf' using next
  let L (n : ℕ) : List (Slot × Z) := Nat.rec [] (fun _ l ↦ f l :: l) n
  let p (n : ℕ) := f (L n)
  have hmem {i j : ℕ} (h : i < j) : p i ∈ L j := by
    induction j with
    | zero => omega
    | succ j ih =>
      rcases Nat.lt_succ_iff_lt_or_eq.mp h with h | rfl
      · exact List.mem_cons_of_mem _ (ih h)
      · exact List.mem_cons_self
  have hm : StrictMono fun i ↦ (p i).1.1 := fun _ j h ↦ (hf' (L j) _ (hmem h)).1
  let x (i : ℕ) : Space e := pt (p i).1 (p i).2
  have hslot {i j : ℕ} (h : (p i).1 = (p j).1) : i = j :=
    hm.injective (congrArg Sigma.fst h)
  have hx : Function.Injective x := fun _ _ h ↦ hslot (pt.inj h).1
  -- The resulting infinite set is closed and discrete.
  have hclosed : IsClosed (range x) := by
    refine isOpen_compl_iff.mp ⟨fun s ↦ ?_, fun _ g ↦ ?_⟩
    · rw [preimage_compl, isOpen_compl_iff]
      apply Set.Subsingleton.isClosed
      rintro z ⟨i, hi⟩ w ⟨j, hj⟩
      have : i = j := hslot ((pt.inj hi).1.trans (pt.inj hj).1.symm)
      subst j
      exact (pt.inj (hi.symm.trans hj)).2
    · have h : {n | mark e g n ∈ range x}.Subsingleton := by
        rintro n ⟨i, hi⟩ m ⟨j, hj⟩
        rcases lt_trichotomy i j with h | rfl | h
        · exact ((hf' (L j) _ (hmem h)).2 g ⟨n, hi.symm⟩ ⟨m, hj.symm⟩).elim
        · exact congrArg Sigma.fst (pt.inj (hi.symm.trans hj)).1
        · exact ((hf' (L i) _ (hmem h)).2 g ⟨m, hj.symm⟩ ⟨n, hi.symm⟩).elim
      rw [← Nat.cofinite_eq_atTop]
      exact h.finite.eventually_cofinite_notMem
  apply infinite_range_of_injective hx
  apply (hk.of_isClosed_subset hclosed (range_subset_iff.mpr fun n ↦ hf (L n))).finite
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
  rintro _ ⟨i, rfl⟩
  refine ⟨_, (isOpenEmbedding_pt (e := e) (p i).1).isOpen_range, ?_⟩
  ext y
  constructor
  · rintro ⟨⟨_, hz⟩, j, rfl⟩
    exact mem_singleton_iff.mpr (congrArg x (hslot (pt.inj hz).1).symm)
  · rintro rfl
    exact ⟨⟨_, rfl⟩, mem_range_self i⟩

end TopologyByExample.CompactCellColumns
