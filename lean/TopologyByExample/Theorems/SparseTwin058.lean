/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import Mathlib.SetTheory.Ordinal.Basic
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Connected.LocallyPathConnected
public import Mathlib.Topology.Sequences
public import TopologyByExample.Theorems.PSpaces

/-!
# `TopologyByExample.Theorems.SparseTwin058`

Sparse DAG bundle of 6 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.CountablyCompactPSpace
section _Consolidated_001

/-!
# Countably compact P-spaces are sequentially compact

Let `u` be a sequence in a countably compact P-space and let `y` be a cluster point of `u`. For
each index `n` such that some neighbourhood of `y` omits `u n`, choose an open such
neighbourhood. These countably many open sets intersect in an open neighbourhood of `y`, which
contains `u n` for infinitely many `n`; every such `u n` lies in every neighbourhood of `y`, so
the corresponding subsequence converges to `y`. No separation axiom is used.

Main result: `TopologyByExample.seqCompactSpace_of_countablyCompact_pSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A countably compact P-space is sequentially compact. -/
theorem seqCompactSpace_of_countablyCompact_pSpace [CountablyCompactSpace X] [PSpace X] :
    SeqCompactSpace X := by
  refine ⟨fun u _ ↦ ?_⟩
  obtain ⟨y, -, hy⟩ := (CountablyCompactSpace.isCountablyCompact_univ (E := X)).seq_clusterPt u
    (Eventually.of_forall fun _ ↦ mem_univ _)
  classical
  let S : Set ℕ := {n | ∀ U ∈ 𝓝 y, u n ∈ U}
  have hW : ∀ n, ∃ W : Set X, IsOpen W ∧ y ∈ W ∧ (n ∉ S → u n ∉ W) := by
    intro n
    by_cases hn : n ∈ S
    · exact ⟨univ, isOpen_univ, mem_univ _, fun h ↦ (h hn).elim⟩
    · simp only [S, mem_ofPred_eq, not_forall] at hn
      obtain ⟨U, hU, hnU⟩ := hn
      obtain ⟨W, hWU, hWo, hyW⟩ := mem_nhds_iff.1 hU
      exact ⟨W, hWo, hyW, fun _ h ↦ hnU (hWU h)⟩
  choose W hWo hyW hWn using hW
  have hV : IsOpen (⋂ n, W n) := PSpace.isOpen_iInter W hWo
  have hfreq : ∃ᶠ n in atTop, u n ∈ ⋂ n, W n :=
    hy.frequently (hV.mem_nhds (mem_iInter.2 hyW))
  have hS : ∃ᶠ n in atTop, n ∈ S := by
    refine hfreq.mono fun n hn ↦ ?_
    by_contra h
    exact hWn n h (mem_iInter.1 hn n)
  obtain ⟨φ, hφ, hφS⟩ := extraction_of_frequently_atTop hS
  exact ⟨y, mem_univ _, φ, hφ, tendsto_nhds.2 fun U hU hyU ↦
    Eventually.of_forall fun k ↦ hφS k U (hU.mem_nhds hyU)⟩

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.HereditarilyLindelofPSpaceLocallyConnected
section _Consolidated_002

/-!
# Hereditarily Lindelöf P-spaces are locally connected

Let `U` be an open neighbourhood of `x` in a hereditarily Lindelöf P-space, and let `R` be the
union of all open sets `B ⊆ U` with `U \ B` open and `x ∉ B`. Since `R` is Lindelöf, countably many
such sets `B` already cover `R`, so `C = U \ R` is a countable intersection of open sets, hence
open. If `C` were split by two open sets with `x` in the first, the part of `C` in the second would
be one of the sets `B` above, so it would lie in `R` and hence be empty. Thus `C` is a connected
open neighbourhood of `x` inside `U`. No separation axiom is used.

Main result: `TopologyByExample.locallyConnectedSpace_of_hereditarilyLindelof_pSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A hereditarily Lindelöf P-space is locally connected. -/
theorem locallyConnectedSpace_of_hereditarilyLindelof_pSpace [HereditarilyLindelofSpace X]
    [PSpace X] : LocallyConnectedSpace X := by
  rw [locallyConnectedSpace_iff_subsets_isOpen_isConnected]
  intro x N hN
  obtain ⟨U, hUN, hUo, hxU⟩ := mem_nhds_iff.1 hN
  let F : Set (Set X) := {B | IsOpen B ∧ B ⊆ U ∧ IsOpen (U \ B) ∧ x ∉ B}
  let R := ⋃₀ F
  have hRo : IsOpen R := isOpen_sUnion fun B hB ↦ hB.1
  obtain ⟨r, hrc, hr⟩ := (HereditarilyLindelofSpace.isLindelof R).elim_countable_subcover
    (fun B : F ↦ (B : Set X)) (fun B ↦ B.property.1) (by
      rintro y ⟨B, hB, hyB⟩
      exact mem_iUnion.2 ⟨⟨B, hB⟩, hyB⟩)
  have hC : U \ R = U ∩ ⋂ B : r, (U \ (B.val : Set X)) := by
    ext y
    constructor
    · rintro ⟨hyU, hyR⟩
      exact ⟨hyU, mem_iInter.2 fun B ↦ ⟨hyU, fun hyB ↦ hyR ⟨B.val, B.val.property, hyB⟩⟩⟩
    · rintro ⟨hyU, hy⟩
      refine ⟨hyU, fun hyR ↦ ?_⟩
      obtain ⟨i, hi, hyi⟩ := mem_iUnion₂.1 (hr hyR)
      exact (mem_iInter.1 hy ⟨i, hi⟩).2 hyi
  have := hrc.to_subtype
  have hCo : IsOpen (U \ R) := by
    rw [hC]
    exact hUo.inter (PSpace.isOpen_iInter _ fun B ↦ B.val.property.2.2.1)
  have hxC : x ∈ U \ R := ⟨hxU, fun ⟨_, hB, hxB⟩ ↦ hB.2.2.2 hxB⟩
  have key : ∀ P Q : Set X, IsOpen P → IsOpen Q → U \ R ⊆ P ∪ Q → x ∈ P →
      (U \ R) ∩ (P ∩ Q) = ∅ → (U \ R) ∩ Q = ∅ := by
    intro P Q hP hQ hPQ hxP hPQe
    have hdiff : U \ ((U \ R) ∩ Q) = (U ∩ R) ∪ ((U \ R) ∩ P) := by
      ext y
      constructor
      · rintro ⟨hyU, hy⟩
        by_cases hyR : y ∈ R
        · exact Or.inl ⟨hyU, hyR⟩
        · refine Or.inr ⟨⟨hyU, hyR⟩, ?_⟩
          rcases hPQ ⟨hyU, hyR⟩ with h | h
          · exact h
          · exact (hy ⟨⟨hyU, hyR⟩, h⟩).elim
      · rintro (⟨hyU, hyR⟩ | ⟨hyC, hyP⟩)
        · exact ⟨hyU, fun h ↦ h.1.2 hyR⟩
        · refine ⟨hyC.1, fun h ↦ ?_⟩
          have hy : y ∈ (U \ R) ∩ (P ∩ Q) := ⟨hyC, hyP, h.2⟩
          rw [hPQe] at hy
          exact hy
    have hBF : (U \ R) ∩ Q ∈ F := by
      refine ⟨hCo.inter hQ, fun y hy ↦ hy.1.1, ?_, fun hx ↦ ?_⟩
      · rw [hdiff]
        exact (hUo.inter hRo).union (hCo.inter hP)
      · have hx' : x ∈ (U \ R) ∩ (P ∩ Q) := ⟨hxC, hxP, hx.2⟩
        rw [hPQe] at hx'
        exact hx'
    exact eq_empty_iff_forall_notMem.2 fun y hy ↦ hy.1.2 ⟨_, hBF, hy⟩
  refine ⟨U \ R, sdiff_subset.trans hUN, hCo, hxC, ⟨x, hxC⟩, ?_⟩
  intro P Q hP hQ hPQ ⟨y, hyC, hyP⟩ ⟨z, hzC, hzQ⟩
  rw [← ne_empty_iff_nonempty]
  intro hPQe
  rcases hPQ hxC with hxP | hxQ
  · have h := key P Q hP hQ hPQ hxP hPQe
    exact (eq_empty_iff_forall_notMem.1 h) z ⟨hzC, hzQ⟩
  · have h := key Q P hQ hP (by rwa [union_comm]) hxQ (by rwa [inter_comm Q P])
    exact (eq_empty_iff_forall_notMem.1 h) y ⟨hyC, hyP⟩

end TopologyByExample

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.OrdinalOpenRefinement
section _Consolidated_003

/-!
# Open refinements controlled by countably many ordinal ranks

In a P-space, countable common refinements remain open. If every bad local
piece strictly lowers one of countably many monotone ordinal ranks, refinement
through an uncountable regular well-order eventually reaches a good cell at
every point. Selecting the first good cell gives an open partition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.OrdinalOpenRefinement

universe u
variable {X : Type u} [TopologicalSpace X]

/-- An open partition represented by the cell containing each point. -/
structure OpenPartition (X : Type u) [TopologicalSpace X] where
  /-- The selected cell. -/
  cell : X → Set X
  /-- Cells are open. -/
  isOpen : ∀ x, IsOpen (cell x)
  /-- Each point belongs to its own cell. -/
  mem : ∀ x, x ∈ cell x
  /-- Selected cells are equal or disjoint. -/
  eq_or_disjoint : ∀ x y, cell x = cell y ∨ Disjoint (cell x) (cell y)

/-- The distinct cells of an open partition form a locally finite family. -/
theorem OpenPartition.locallyFinite_cells (p : OpenPartition X) :
    LocallyFinite (fun U : range p.cell ↦ U.val) := by
  intro x
  refine ⟨p.cell x, (p.isOpen x).mem_nhds (p.mem x), ?_⟩
  apply (finite_singleton (⟨p.cell x, mem_range_self x⟩ : range p.cell)).subset
  intro U hU
  apply mem_singleton_iff.2
  apply Subtype.ext
  obtain ⟨y, hy⟩ := U.property
  rcases p.eq_or_disjoint x y with he | hd
  · exact hy ▸ he.symm
  · have hn : (p.cell y ∩ p.cell x).Nonempty := hy ▸ hU
    obtain ⟨z, hzy, hzx⟩ := hn
    exact False.elim (Set.disjoint_left.1 hd hzx hzy)

/-- The distinct cells cover the whole space. -/
theorem OpenPartition.iUnion_cells (p : OpenPartition X) :
    (⋃ U : range p.cell, U.val) = univ := by
  rw [iUnion_eq_univ_iff]
  intro x
  exact ⟨⟨p.cell x, mem_range_self x⟩, p.mem x⟩

/-- A local partition of an open set whose bad cells lower an ordinal rank. -/
structure LocalRefinement (Good : Set X → Prop) (rank : Set X → ℕ → Ordinal.{u})
    (U : Set X) where
  /-- The selected smaller cell. -/
  cell : U → Set X
  /-- Each smaller cell is open. -/
  isOpen : ∀ x, IsOpen (cell x)
  /-- Each selecting point belongs to its cell. -/
  mem : ∀ x, x.val ∈ cell x
  /-- Each smaller cell lies in the given open set. -/
  subset : ∀ x, cell x ⊆ U
  /-- Selected cells partition the open set. -/
  eq_or_disjoint : ∀ x y, cell x = cell y ∨ Disjoint (cell x) (cell y)
  /-- Bad cells have strictly smaller rank in at least one coordinate. -/
  progress : ∀ x, ¬Good (cell x) → ∃ k, rank (cell x) k < rank U k

/-- The local data sufficient for the transfinite refinement argument. -/
structure Data (X : Type u) [TopologicalSpace X] where
  /-- The desired property of the final cells. -/
  Good : Set X → Prop
  /-- Countably many ordinal ranks. -/
  rank : Set X → ℕ → Ordinal.{u}
  /-- Inclusion cannot increase a rank. -/
  rank_mono : ∀ {U V}, U ⊆ V → ∀ k, rank U k ≤ rank V k
  /-- Every open set has a local refinement with strict progress on bad pieces. -/
  refine : ∀ U, IsOpen U → LocalRefinement Good rank U

variable [PSpace X]

/-- The common refinement of countably many open partitions. -/
def common {κ : Type*} [Countable κ] (p : κ → OpenPartition X) : OpenPartition X where
  cell x := ⋂ i, (p i).cell x
  isOpen x := PSpace.isOpen_iInter _ (fun i ↦ (p i).isOpen x)
  mem x := mem_iInter.2 (fun i ↦ (p i).mem x)
  eq_or_disjoint x y := by
    classical
    by_cases h : ∀ i, (p i).cell x = (p i).cell y
    · exact Or.inl (iInter_congr h)
    · push Not at h
      obtain ⟨i, hi⟩ := h
      rcases (p i).eq_or_disjoint x y with he | hd
      · exact False.elim (hi he)
      · exact Or.inr (hd.mono (iInter_subset _ i) (iInter_subset _ i))

/-- A common cell lies in every constituent cell. -/
theorem common_subset {κ : Type*} [Countable κ] (p : κ → OpenPartition X) (x : X) (i : κ) :
    (common p).cell x ⊆ (p i).cell x := iInter_subset _ i

variable (D : Data X)

/-- Refine the cell containing a point by its chosen local partition. -/
def refinedCell (p : OpenPartition X) (x : X) : Set X :=
  (D.refine (p.cell x) (p.isOpen x)).cell ⟨x, p.mem x⟩

/-- Local refinement preserves the open-partition structure. -/
def refine (p : OpenPartition X) : OpenPartition X where
  cell := refinedCell D p
  isOpen x := (D.refine (p.cell x) (p.isOpen x)).isOpen _
  mem x := (D.refine (p.cell x) (p.isOpen x)).mem _
  eq_or_disjoint x y := by
    rcases p.eq_or_disjoint x y with he | hd
    · have same {U V : Set X} (hU : IsOpen U) (hV : IsOpen V) (hUV : U = V)
          (a : U) (b : V) :
          (D.refine U hU).cell a = (D.refine V hV).cell b ∨
            Disjoint ((D.refine U hU).cell a) ((D.refine V hV).cell b) := by
        subst V
        exact (D.refine U hU).eq_or_disjoint a b
      exact same (p.isOpen x) (p.isOpen y) he ⟨x, p.mem x⟩ ⟨y, p.mem y⟩
    · exact Or.inr (hd.mono ((D.refine (p.cell x) (p.isOpen x)).subset _)
        ((D.refine (p.cell y) (p.isOpen y)).subset _))

omit [PSpace X] in
/-- Every refined cell lies in its original cell. -/
theorem refine_subset (p : OpenPartition X) (x : X) :
    (refine D p).cell x ⊆ p.cell x :=
  (D.refine (p.cell x) (p.isOpen x)).subset _

omit [PSpace X] in
/-- A bad refined cell strictly lowers one rank. -/
theorem refine_progress (p : OpenPartition X) (x : X)
    (hbad : ¬D.Good ((refine D p).cell x)) :
    ∃ k, D.rank ((refine D p).cell x) k < D.rank (p.cell x) k :=
  (D.refine (p.cell x) (p.isOpen x)).progress _ hbad

variable {α : Type*} [LinearOrder α] [WellFoundedLT α]
    [∀ a : α, Countable (Iio a)]

/-- Intersect all earlier cells and refine, throughout the given well-order. -/
def sequence : α → OpenPartition X :=
  wellFounded_lt.fix fun a prev ↦ refine D
    (common (fun b : Iio a ↦ prev b.val b.property))

/-- The recursion equation for the partitions. -/
theorem sequence_eq (a : α) :
    sequence D a = refine D (common (fun b : Iio a ↦ sequence D b.val)) := by
  rw [sequence, WellFounded.fix_eq]

/-- A later cell is contained in each earlier cell selected by the same point. -/
theorem sequence_subset {a b : α} (hba : b < a) (x : X) :
    (sequence D a).cell x ⊆ (sequence D b).cell x := by
  rw [sequence_eq D a]
  exact (refine_subset D (common (fun c : Iio a ↦ sequence D c.val)) x).trans
    (common_subset (fun c : Iio a ↦ sequence D c.val) x ⟨b, hba⟩)

/-- A bad later cell has strictly smaller rank than an earlier cell in one coordinate. -/
theorem sequence_progress {a b : α} (hba : b < a) (x : X)
    (hbad : ¬D.Good ((sequence D a).cell x)) :
    ∃ k, D.rank ((sequence D a).cell x) k < D.rank ((sequence D b).cell x) k := by
  rw [sequence_eq D a] at hbad ⊢
  obtain ⟨k, hk⟩ := refine_progress D (common (fun c : Iio a ↦ sequence D c.val)) x hbad
  exact ⟨k, hk.trans_le (D.rank_mono
    (common_subset (fun c : Iio a ↦ sequence D c.val) x ⟨b, hba⟩) k)⟩

variable [Nonempty α] [NoMaxOrder α]
variable (hα : ∀ a : ℕ → α, ∃ b, ∀ n, a n < b)

include hα in
/-- Countably many rank minima force an eventually good cell at each point. -/
theorem exists_good_cell (x : X) : ∃ a : α, D.Good ((sequence D a).cell x) := by
  classical
  let rank : α → ℕ → Ordinal.{u} := fun a k ↦ D.rank ((sequence D a).cell x) k
  have minima (k : ℕ) : ∃ a : α, ∀ b, rank a k ≤ rank b k := by
    obtain ⟨v, ⟨a, rfl⟩, hmin⟩ := wellFounded_lt.has_min
      (range (fun a ↦ rank a k)) (range_nonempty _)
    exact ⟨a, fun b ↦ le_of_not_gt (hmin _ (mem_range_self b))⟩
  choose a ha using minima
  obtain ⟨b, hb⟩ := hα a
  obtain ⟨c, hbc⟩ := exists_gt b
  refine ⟨c, ?_⟩
  by_contra hbad
  obtain ⟨k, hk⟩ := sequence_progress D hbc x hbad
  have hba : rank b k ≤ rank (a k) k := D.rank_mono (sequence_subset D (hb k) x) k
  exact hk.not_ge (hba.trans (ha k c))

omit [Nonempty α] [NoMaxOrder α] in
/-- Later cells are nested in or disjoint from earlier cells. -/
theorem sequence_subset_or_disjoint {a b : α} (hab : a ≤ b) (x y : X) :
    (sequence D b).cell y ⊆ (sequence D a).cell x ∨
      Disjoint ((sequence D a).cell x) ((sequence D b).cell y) := by
  have hsub : (sequence D b).cell y ⊆ (sequence D a).cell y := by
    rcases lt_or_eq_of_le hab with hlt | rfl
    · exact sequence_subset D hlt y
    · exact subset_rfl
  rcases (sequence D a).eq_or_disjoint x y with he | hd
  · exact Or.inl (he.symm ▸ hsub)
  · exact Or.inr (hd.mono_right hsub)

/-- The first stage at which the selected cell is good. -/
def firstStage (x : X) : α :=
  wellFounded_lt.min {a : α | D.Good ((sequence D a).cell x)} (exists_good_cell D hα x)

/-- The first selected good stage is indeed good. -/
theorem firstStage_good (x : X) : D.Good ((sequence D (firstStage D hα x)).cell x) :=
  wellFounded_lt.min_mem {a : α | D.Good ((sequence D a).cell x)}
    (exists_good_cell D hα x)

/-- A first good stage is no later than any other good stage. -/
theorem firstStage_le {x : X} {a : α} (ha : D.Good ((sequence D a).cell x)) :
    firstStage D hα x ≤ a := WellFoundedLT.min_le ha

/-- First good cells are equal or disjoint. -/
theorem firstCell_eq_or_disjoint (x y : X) :
    (sequence D (firstStage D hα x)).cell x = (sequence D (firstStage D hα y)).cell y ∨
      Disjoint ((sequence D (firstStage D hα x)).cell x)
        ((sequence D (firstStage D hα y)).cell y) := by
  wlog hab : firstStage D hα x ≤ firstStage D hα y generalizing x y
  · rcases this y x (le_of_not_ge hab) with he | hd
    · exact Or.inl he.symm
    · exact Or.inr hd.symm
  rcases sequence_subset_or_disjoint D hab x y with hsub | hd
  · have hy : y ∈ (sequence D (firstStage D hα x)).cell x :=
      hsub ((sequence D (firstStage D hα y)).mem y)
    have he : (sequence D (firstStage D hα x)).cell x =
        (sequence D (firstStage D hα x)).cell y := by
      rcases (sequence D (firstStage D hα x)).eq_or_disjoint x y with he | hd
      · exact he
      · exact False.elim (Set.disjoint_left.1 hd hy ((sequence D _).mem y))
    have hgood : D.Good ((sequence D (firstStage D hα x)).cell y) :=
      he ▸ firstStage_good D hα x
    have hstage := hab.antisymm (firstStage_le D hα hgood)
    exact Or.inl (by simpa only [← hstage] using he)
  · exact Or.inr hd

/-- The first good cells form a disjoint open refinement of the entire space. -/
def goodPartition : OpenPartition X where
  cell x := (sequence D (firstStage D hα x)).cell x
  isOpen x := (sequence D _).isOpen x
  mem x := (sequence D _).mem x
  eq_or_disjoint := firstCell_eq_or_disjoint D hα

/-- Every cell of the final partition has the requested property. -/
theorem goodPartition_good (x : X) : D.Good ((goodPartition D hα).cell x) :=
  firstStage_good D hα x

end TopologyByExample.OrdinalOpenRefinement

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.PSpacesPermanence
section _Consolidated_004

/-!
# Permanence and Lindelöf properties of P-spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The neighbourhood filter of a point in a P-space is closed under countable intersections. -/
instance PSpace.countableInterFilter_nhds [PSpace X] (x : X) :
    CountableInterFilter (𝓝 x) where
  countable_sInter_mem S hS hmem := by
    classical
    let := hS.to_subtype
    choose U hU hUs using fun s : S => (nhds_basis_opens x).mem_iff.mp (hmem s s.property)
    have ho : IsOpen (⋂ s : S, U s) := PSpace.isOpen_iInter U (fun s => (hU s).2)
    apply mem_of_superset (ho.mem_nhds (mem_iInter.mpr (fun s => (hU s).1)))
    intro y hy s hs
    exact hUs ⟨s, hs⟩ (mem_iInter.mp hy ⟨s, hs⟩)

/-- Countable-intersection neighbourhood filters characterize P-spaces. -/
theorem pSpace_iff_countableInterFilter_nhds :
    PSpace X ↔ ∀ x : X, CountableInterFilter (𝓝 x) := by
  constructor
  · intro h x
    let := h
    infer_instance
  · intro h
    refine ⟨fun s hs => ?_⟩
    obtain ⟨U, hUo, rfl⟩ := hs.eq_iInter_nat
    apply isOpen_iff_mem_nhds.mpr
    intro x hx
    let := h x
    exact countable_iInter_mem.mpr fun n => (hUo n).mem_nhds (mem_iInter.mp hx n)

/-- Binary products of P-spaces are P-spaces. -/
instance PSpace.prod [PSpace X] [PSpace Y] : PSpace (X × Y) := by
  rw [pSpace_iff_countableInterFilter_nhds]
  intro x
  rw [nhds_prod_eq]
  change CountableInterFilter (comap Prod.fst (𝓝 x.1) ⊓ comap Prod.snd (𝓝 x.2))
  infer_instance

omit [TopologicalSpace X] in
/-- Finite infima of countably intersection-closed filters have the same property. -/
private theorem countableInterFilter_iInf_finite {ι : Type*} [Finite ι]
    (f : ι → Filter X) [∀ i, CountableInterFilter (f i)] :
    CountableInterFilter (⨅ i, f i) := by
  classical
  let := Fintype.ofFinite ι
  have aux (s : Finset ι) : CountableInterFilter (⨅ i ∈ s, f i) := by
    induction s using Finset.induction_on with
    | empty => simp only [Finset.notMem_empty, iInf_false, iInf_top]; infer_instance
    | @insert i s hi ih =>
      rw [Finset.iInf_insert]
      let := ih
      infer_instance
  simpa using aux Finset.univ

/-- Finite products of P-spaces are P-spaces. -/
instance PSpace.pi {ι : Type*} [Finite ι] {Z : ι → Type*} [∀ i, TopologicalSpace (Z i)]
    [∀ i, PSpace (Z i)] : PSpace (∀ i, Z i) := by
  rw [pSpace_iff_countableInterFilter_nhds]
  intro x
  rw [nhds_pi]
  exact countableInterFilter_iInf_finite _

/-- A topological sum of P-spaces is a P-space. -/
instance PSpace.sum [PSpace X] [PSpace Y] : PSpace (X ⊕ Y) := by
  rw [pSpace_iff_countableInterFilter_nhds]
  intro x
  cases x with
  | inl x => rw [nhds_inl]; infer_instance
  | inr y => rw [nhds_inr]; infer_instance

/-- Arbitrary disjoint unions of P-spaces are P-spaces. -/
instance PSpace.sigma {ι : Type*} {Z : ι → Type*} [∀ i, TopologicalSpace (Z i)]
    [∀ i, PSpace (Z i)] : PSpace (Σ i, Z i) := by
  rw [pSpace_iff_countableInterFilter_nhds]
  rintro ⟨i, z⟩
  rw [Sigma.nhds_mk]
  infer_instance

/-- Lindelöf subsets of Hausdorff P-spaces are closed. -/
theorem PSpace.isClosed_of_isLindelof [PSpace X] [T2Space X] {s : Set X}
    (hs : IsLindelof s) : IsClosed s := by
  apply isClosed_iff_clusterPt.mpr
  intro x hx
  let : NeBot (𝓝 x ⊓ 𝓟 s) := hx
  obtain ⟨y, hys, hy⟩ := hs (f := 𝓝 x ⊓ 𝓟 s) inf_le_right
  have hyx : y = x := eq_of_nhds_neBot (hy.mono inf_le_left)
  exact hyx ▸ hys

/-- A weakly locally compact T₁ P-space is discrete. -/
theorem PSpace.discreteTopology_of_weaklyLocallyCompactSpace [PSpace X] [T1Space X]
    [WeaklyLocallyCompactSpace X] : DiscreteTopology X := by
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro x
  obtain ⟨K, hK, hxK⟩ := exists_compact_mem_nhds x
  let : CompactSpace K := isCompact_iff_compactSpace.mp hK
  let : Finite K := PSpace.finite_of_countablyCompactSpace
  exact isOpen_singleton_of_finite_mem_nhds x hxK (Set.toFinite K)

/-- The product of a Lindelöf P-space and any Lindelöf space is Lindelöf. -/
theorem PSpace.lindelofSpace_prod [PSpace X] [LindelofSpace X] [LindelofSpace Y] :
    LindelofSpace (X × Y) where
  isLindelof_univ := by
    intro F hF hcount _
    obtain ⟨x, hx⟩ := cluster_point_of_Lindelof (map Prod.fst F)
    let G : Filter (X × Y) := comap Prod.fst (𝓝 x) ⊓ F
    have hG : NeBot G := neBot_inf_comap_iff_map'.mpr hx
    let := hG
    obtain ⟨y, hy⟩ := cluster_point_of_Lindelof (map Prod.snd G)
    have hxy : NeBot (comap Prod.snd (𝓝 y) ⊓ G) :=
      neBot_inf_comap_iff_map'.mpr hy
    refine ⟨(x, y), mem_univ _, ?_⟩
    change NeBot (𝓝 (x, y) ⊓ F)
    rw [nhds_prod_eq, Filter.prod_eq_inf]
    simpa only [G, inf_assoc, inf_left_comm, inf_comm] using hxy

/-- Finite products of Lindelöf P-spaces are Lindelöf. -/
theorem PSpace.lindelofSpace_pi {ι : Type*} [Finite ι] {Z : ι → Type*}
    [∀ i, TopologicalSpace (Z i)] [∀ i, PSpace (Z i)] [∀ i, LindelofSpace (Z i)] :
    LindelofSpace (∀ i, Z i) := by
  induction ι using Finite.induction_empty_option with
  | of_equiv e ih =>
    let := ih (Z := fun i => Z (e i))
    exact LindelofSpace.of_continuous_surjective
      (Homeomorph.piCongrLeft e).continuous (Homeomorph.piCongrLeft e).surjective
  | h_empty => infer_instance
  | @h_option ι _ ih =>
    let := ih (Z := fun i => Z (some i))
    let := PSpace.lindelofSpace_prod (X := Z none) (Y := ∀ i, Z (some i))
    apply LindelofSpace.of_continuous_surjective
      (f := (Equiv.piOptionEquivProd (β := Z)).symm)
    · apply continuous_pi
      intro i
      cases i with
      | none => exact continuous_fst
      | some i => exact (continuous_apply i).comp continuous_snd
    · exact (Equiv.piOptionEquivProd (β := Z)).symm.surjective

/-- A Hausdorff Lindelöf P-space is regular. -/
theorem PSpace.regularSpace_of_lindelofSpace [PSpace X] [T2Space X]
    [LindelofSpace X] : RegularSpace X := by
  classical
  apply RegularSpace.of_exists_mem_nhds_isClosed_subset
  intro x t ht
  obtain ⟨O, ⟨hxO, hO⟩, hOt⟩ := (nhds_basis_opens x).mem_iff.mp ht
  have hsep (y : (Oᶜ : Set X)) : x ≠ (y : X) := fun he => y.property (he ▸ hxO)
  choose U V hU hV hxU hyV hUV using fun y : (Oᶜ : Set X) => t2_separation (hsep y)
  have hcover : Oᶜ ⊆ ⋃ y : (Oᶜ : Set X), V y := by
    intro y hy
    exact mem_iUnion.mpr ⟨⟨y, hy⟩, hyV ⟨y, hy⟩⟩
  obtain ⟨r, hr, hrcov⟩ := hO.isClosed_compl.isLindelof.elim_countable_subcover V hV hcover
  let W : Set X := ⋂ y ∈ r, U y
  let D : Set X := ⋃ y ∈ r, V y
  have hWo : IsOpen W := TopologyByExample.isOpen_of_isGδ
    (IsGδ.biInter_of_isOpen hr (fun y _ => hU y))
  have hxW : x ∈ W := mem_iInter.mpr fun y => mem_iInter.mpr fun _ => hxU y
  have hDo : IsOpen D := isOpen_iUnion fun y => isOpen_iUnion fun _ => hV y
  have hWD : W ⊆ Dᶜ := by
    intro z hz hzD
    obtain ⟨y, hyr, hzV⟩ := mem_iUnion₂.mp hzD
    exact Set.disjoint_left.mp (hUV y) (mem_iInter₂.mp hz y hyr) hzV
  refine ⟨Dᶜ, mem_of_superset (hWo.mem_nhds hxW) hWD, hDo.isClosed_compl, ?_⟩
  exact (compl_subset_comm.mpr hrcov).trans hOt

/-- Every Hausdorff Lindelöf P-space is normal. -/
theorem PSpace.normalSpace_of_lindelofSpace [PSpace X] [T2Space X]
    [LindelofSpace X] : NormalSpace X := by
  let := PSpace.regularSpace_of_lindelofSpace (X := X)
  infer_instance

/-- An infinite product of nontrivial T₁ spaces is not a P-space. -/
theorem not_pSpace_pi_infinite {ι : Type*} [Infinite ι] {Z : ι → Type*}
    [∀ i, TopologicalSpace (Z i)] [∀ i, T1Space (Z i)] [∀ i, Nontrivial (Z i)] :
    ¬ PSpace (∀ i, Z i) := by
  classical
  intro hp
  let := hp
  let a : ∀ i, Z i := fun i => Classical.arbitrary (Z i)
  choose b hb using fun i => exists_ne (a i)
  let e : ℕ ↪ ι := Infinite.natEmbedding ι
  let u : ℕ → ∀ i, Z i := fun n => Function.update a (e n) (b (e n))
  have hlim : Tendsto u atTop (𝓝 a) := by
    apply tendsto_pi_nhds.mpr
    intro i
    have heq : ∀ᶠ n in atTop, u n i = a i := by
      by_cases hi : ∃ m, e m = i
      · obtain ⟨m, rfl⟩ := hi
        filter_upwards [eventually_ne_atTop m] with n hn
        simp only [u, Function.update_of_ne (Ne.symm (fun he => hn (e.injective he)))]
      · exact Eventually.of_forall fun n => Function.update_of_ne
          (fun he => hi ⟨n, he.symm⟩) _ _
    exact tendsto_const_nhds.congr' (Filter.Eventually.mono heq fun _ h => h.symm)
  let := PSpace.sequentiallyDiscreteSpace (X := ∀ i, Z i)
  obtain ⟨n, hn⟩ := (SequentiallyDiscreteSpace.eventually_eq_of_tendsto u a hlim).exists
  have h := congrFun hn (e n)
  exact hb (e n) (by simpa [u] using h)

end TopologyByExample

end
end _Consolidated_004

-- Source: TopologyByExample.Theorems.SeparablePSpaceLocallyConnected
section _Consolidated_005

/-!
# Separable P-spaces are locally connected

Let `X` be a separable P-space, `D` a countable dense subset, `x ∈ X` and `U` an open
neighbourhood of `x`. Intersecting `U` with the complements of the closures of those points
`d ∈ D` with `x ∉ closure {d}` gives a countable intersection of open sets, hence an open set
`V ∋ x`. Every point `d ∈ D ∩ V` satisfies `x ∈ closure {d}`, so `{x, d}` is preconnected; the
union of these pairs is preconnected and dense in `V`, hence `V` is connected. Thus `X` is locally
connected.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.SeparablePSpaceLocallyConnected

variable {X : Type*} [TopologicalSpace X]

/-- A two-point set `{x, d}` with `x ∈ closure {d}` is preconnected. -/
theorem isPreconnected_pair {x d : X} (h : x ∈ closure ({d} : Set X)) :
    IsPreconnected ({x, d} : Set X) :=
  isPreconnected_singleton.subset_closure (singleton_subset_iff.2 (mem_insert_of_mem _ rfl)) (by
    rintro y (rfl | rfl)
    · exact h
    · exact subset_closure rfl)

/-- A separable P-space is locally connected. -/
theorem locallyConnectedSpace_of_pSpace_of_separable [PSpace X] [SeparableSpace X] :
    LocallyConnectedSpace X := by
  rw [locallyConnectedSpace_iff_subsets_isOpen_isConnected]
  intro x U hU
  obtain ⟨W, hWU, hWo, hxW⟩ := mem_nhds_iff.1 hU
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense X
  set E : Set X := {d | d ∈ D ∧ x ∉ closure ({d} : Set X)} with hE
  have hEc : E.Countable := hDc.mono fun d hd ↦ hd.1
  set V : Set X := W ∩ ⋂ d ∈ E, (closure ({d} : Set X))ᶜ with hV
  have hVg : IsGδ V :=
    hWo.isGδ.inter (IsGδ.biInter hEc fun d _ ↦ isClosed_closure.isOpen_compl.isGδ)
  have hVo : IsOpen V := isOpen_of_isGδ hVg
  have hxV : x ∈ V := ⟨hxW, mem_iInter₂.2 fun d hd ↦ hd.2⟩
  have hclos : ∀ d ∈ D ∩ V, x ∈ closure ({d} : Set X) := by
    rintro d ⟨hdD, -, hdI⟩
    by_contra hx
    exact (mem_iInter₂.1 hdI d ⟨hdD, hx⟩) (subset_closure rfl)
  set S : Set X := ⋃ d ∈ D ∩ V, ({x, d} : Set X) with hS
  have hSV : insert x S ⊆ V := by
    refine insert_subset hxV (iUnion₂_subset fun d hd ↦ ?_)
    rintro y (rfl | rfl)
    · exact hxV
    · exact hd.2
  have hSconn : IsPreconnected (insert x S) := by
    have : insert x S = ⋃ d ∈ insert x (D ∩ V), ({x, d} : Set X) := by
      ext y
      simp only [hS, mem_insert_iff, mem_iUnion, mem_inter_iff, exists_prop]
      constructor
      · rintro (h | ⟨d, hd, hy⟩)
        · exact ⟨x, Or.inl rfl, Or.inl h⟩
        · exact ⟨d, Or.inr hd, hy⟩
      · rintro ⟨d, h | hd, hy⟩
        · left; rcases hy with hy | hy <;> simp_all
        · exact Or.inr ⟨d, hd, hy⟩
    rw [this]
    refine IsPreconnected.biUnion_of_reflTransGen (fun d hd ↦ ?_) (fun i hi j _ ↦ ?_)
    · rcases hd with rfl | hd
      · rw [pair_eq_singleton]; exact isPreconnected_singleton
      · exact isPreconnected_pair (hclos d hd)
    · exact Relation.ReflTransGen.single ⟨⟨x, by simp, by simp⟩, hi⟩
  have hVcl : V ⊆ closure (insert x S) := by
    refine (hDd.open_subset_closure_inter hVo).trans (closure_mono ?_)
    rintro d ⟨hdV, hdD⟩
    exact subset_insert _ _ (mem_iUnion₂.2 ⟨d, ⟨hdD, hdV⟩, by simp⟩)
  exact ⟨V, fun y hy ↦ hWU hy.1, hVo, hxV, ⟨x, hxV⟩, hSconn.subset_closure hSV hVcl⟩

end TopologyByExample.SeparablePSpaceLocallyConnected

end
end _Consolidated_005

-- Source: TopologyByExample.Theorems.SeparablePSpaceLocallyPathConnected
section _Consolidated_006

/-!
# Separable P-spaces are locally path connected

Let `D` be a countable dense subset of a P-space and let `U` be an open neighbourhood of `x`.
For each point of `D` that some neighbourhood of `x` omits, choose an open such neighbourhood;
intersecting these with `U` gives an open neighbourhood `V ⊆ U` of `x` such that every point of
`D ∩ V` lies in every neighbourhood of `x`. Given `y ∈ V`, the same construction at `y` inside
`V` gives a nonempty open set, which meets `D` in a point `d` lying in every neighbourhood of
both `x` and `y`. Each of `x` and `y` is then joined to `d` by a path inside `V`. No separation
axiom is used.

Main result: `TopologyByExample.locallyPathConnectedSpace_of_pSpace_separable`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- In a P-space, every open neighbourhood `U` of `x` contains an open neighbourhood `V` of `x`
such that every point of a given countable set lying in `V` specializes to `x`. -/
theorem PSpace.exists_isOpen_specializes [PSpace X] {D : Set X} (hD : D.Countable) {x : X}
    {U : Set X} (hU : IsOpen U) (hx : x ∈ U) :
    ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧ ∀ d ∈ D, d ∈ V → d ⤳ x := by
  have hW : ∀ d : D, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ (¬ (d : X) ⤳ x → (d : X) ∉ W) := by
    intro d
    by_cases hd : (d : X) ⤳ x
    · exact ⟨univ, isOpen_univ, mem_univ _, fun h ↦ (h hd).elim⟩
    · rw [specializes_iff_forall_open] at hd
      push Not at hd
      obtain ⟨W, hWo, hxW, hdW⟩ := hd
      exact ⟨W, hWo, hxW, fun _ ↦ hdW⟩
  choose W hWo hxW hWd using hW
  have := hD.to_subtype
  refine ⟨U ∩ ⋂ d, W d, hU.inter (PSpace.isOpen_iInter W hWo), ⟨hx, mem_iInter.2 hxW⟩,
    inter_subset_left, fun d hd hdV ↦ ?_⟩
  by_contra h
  exact hWd ⟨d, hd⟩ h (mem_iInter.1 hdV.2 ⟨d, hd⟩)

/-- A separable P-space is locally path connected. -/
theorem locallyPathConnectedSpace_of_pSpace_separable [PSpace X]
    [TopologicalSpace.SeparableSpace X] :
    LocallyPathConnectedSpace X := by
  obtain ⟨D, hDc, hDd⟩ := TopologicalSpace.exists_countable_dense X
  rw [locallyPathConnectedSpace_iff_pathComponentIn_mem_nhds]
  intro x U hU hx
  obtain ⟨V, hVo, hxV, hVU, hV⟩ := PSpace.exists_isOpen_specializes hDc hU hx
  refine mem_of_superset (hVo.mem_nhds hxV) fun y hy ↦ ?_
  obtain ⟨V', hV'o, hyV', hV'V, hV'⟩ := PSpace.exists_isOpen_specializes hDc hVo hy
  obtain ⟨d, hdV', hdD⟩ := hDd.inter_open_nonempty V' hV'o ⟨y, hyV'⟩
  have hdx : d ⤳ x := hV d hdD (hV'V hdV')
  have hdy : d ⤳ y := hV' d hdD hdV'
  have hdU : d ∈ U := hVU (hV'V hdV')
  exact (hdx.joinedIn hdU hx).symm.trans (hdy.joinedIn hdU (hVU hy))

end TopologyByExample

end
end _Consolidated_006
