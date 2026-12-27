/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Spectral.Basic
public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Topology.Clopen

/-!
# The original space inside the space of clopen tests

The complements of the tests generate the topology by compactness.
Two complementary tests suffice to exclude the entire core.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Set Topology Function TopologicalSpace

namespace TopologyByExample.CubeBeta

/-! ## A space built from clopen tests

Adjoin a hub, a tip, and a pair of points for each label to a space K.
The large basic sets exclude the leaves of finitely many labels along with
their joints and the points of K failing those tests. A joint connects its
leaf to the hub. This is the construction in the notes on the βℕ route
to a full cube, stated for a general separating family.
-/

section

/-- A family of clopen sets separating points and closed under complements. -/
structure Diagram (K L : Type) [TopologicalSpace K] where
  /-- The clopen set assigned to each label. -/
  test : L → Set K
  /-- Each test is clopen. -/
  clopen : ∀ l, IsClopen (test l)
  /-- Complementary tests are available. -/
  complements : ∀ l, ∃ m, test m = (test l)ᶜ
  /-- For two different points some test contains the first alone. -/
  separates : ∀ x y, x ≠ y → ∃ l, x ∈ test l ∧ y ∉ test l

variable {K L : Type} [TopologicalSpace K]

/-- The enlarged space. -/
inductive Space (D : Diagram K L)
  | hub
  | tip
  | leaf (l : L)
  | joint (l : L)
  | core (x : K)

open Space

variable {D : Diagram K L}

instance : Nonempty (Space D) := ⟨hub⟩

/-- A label excludes a point if that point lies over the label or tests
positive on it. -/
def blocks (l : L) : Space D → Prop
  | hub | tip => False
  | leaf m | joint m => m = l
  | core x => x ∈ D.test l

/-- The points avoiding all labels in a finite set. -/
def wing (D : Diagram K L) (G : Finset L) : Set (Space D) :=
  {z | ∀ l ∈ G, ¬blocks l z}

/-- The three points tied together by a joint. -/
def fork (D : Diagram K L) (l : L) : Set (Space D) := {joint l, leaf l, hub}

/-- Basic sets with centre z. At a core point the chosen tests must
also avoid that point. -/
def basic (z : Space D) (G : Finset L) : Set (Space D) :=
  match z with
  | hub => {hub}
  | leaf l => {leaf l}
  | joint l => fork D l
  | tip | core _ => wing D G

variable {G H : Finset L} {l : L} {x : K} {z : Space D}

theorem hub_mem (D : Diagram K L) (G : Finset L) : hub ∈ wing D G :=
  fun _ _ h ↦ h.elim

theorem tip_mem (D : Diagram K L) (G : Finset L) : tip ∈ wing D G :=
  fun _ _ h ↦ h.elim

theorem leaf_mem : leaf l ∈ wing D G ↔ l ∉ G :=
  ⟨fun h he ↦ h _ he rfl, fun h _ he eq ↦ h ((show l = _ from eq).symm ▸ he)⟩

theorem joint_mem : joint l ∈ wing D G ↔ l ∉ G := leaf_mem (D := D) (l := l) (G := G)

theorem core_mem : core x ∈ wing D G ↔ ∀ l ∈ G, x ∉ D.test l := Iff.rfl

theorem wing_empty (D : Diagram K L) : wing D ∅ = univ :=
  eq_univ_of_forall fun _ _ h ↦ (Finset.notMem_empty _ h).elim

theorem wing_mono (h : G ⊆ H) : wing D H ⊆ wing D G := fun _ hz _ hl ↦ hz _ (h hl)

theorem wing_inter [DecidableEq L] (D : Diagram K L) (G H : Finset L) :
    wing D G ∩ wing D H = wing D (G ∪ H) := by
  refine Subset.antisymm ?_ (subset_inter (wing_mono Finset.subset_union_left)
    (wing_mono Finset.subset_union_right))
  rintro z ⟨hg, hh⟩ l hl
  exact (Finset.mem_union.mp hl).elim (hg _) (hh _)

theorem basic_mono (h : G ⊆ H) : basic z H ⊆ basic z G := by
  cases z <;> first | exact wing_mono h | exact subset_rfl

theorem basic_empty (z : Space D) : z ∈ basic z ∅ := by
  cases z <;> simp [basic, fork, wing_empty]

private theorem mem_union [DecidableEq L] (h : z ∈ basic z G) (h' : z ∈ basic z H) :
    z ∈ basic z (G ∪ H) := by
  cases z with
  | tip => exact tip_mem _ _
  | core x =>
    change core x ∈ wing D (G ∪ H)
    rw [← wing_inter]
    exact ⟨h, h'⟩
  | _ => exact h

instance : TopologicalSpace (Space D) where
  IsOpen U := ∀ z ∈ U, ∃ G, z ∈ basic z G ∧ basic z G ⊆ U
  isOpen_univ := fun z _ ↦ ⟨∅, basic_empty z, subset_univ _⟩
  isOpen_inter := by
    classical
    intro A B ha hb z hz
    obtain ⟨G, hg, hg'⟩ := ha z hz.1
    obtain ⟨H, hh, hh'⟩ := hb z hz.2
    exact ⟨_, mem_union hg hh, subset_inter
      ((basic_mono Finset.subset_union_left).trans hg')
      ((basic_mono Finset.subset_union_right).trans hh')⟩
  isOpen_sUnion := by
    rintro S hs z ⟨U, hu, hz⟩
    obtain ⟨G, hg, hg'⟩ := hs U hu z hz
    exact ⟨G, hg, hg'.trans (subset_sUnion_of_mem hu)⟩

theorem open_iff {U : Set (Space D)} :
    IsOpen U ↔ ∀ z ∈ U, ∃ G, z ∈ basic z G ∧ basic z G ⊆ U := Iff.rfl

theorem open_hub (D : Diagram K L) : IsOpen ({hub} : Set (Space D)) := by
  apply open_iff.mpr
  rintro _ rfl
  exact ⟨∅, rfl, subset_rfl⟩

theorem open_leaf (D : Diagram K L) (l : L) : IsOpen ({leaf l} : Set (Space D)) := by
  apply open_iff.mpr
  rintro _ rfl
  exact ⟨∅, rfl, subset_rfl⟩

theorem open_fork (D : Diagram K L) (l : L) : IsOpen (fork D l) := by
  apply open_iff.mpr
  rintro z hz
  refine ⟨∅, basic_empty _, ?_⟩
  rcases hz with rfl | rfl | rfl <;> simp [basic, fork]

theorem open_wing (D : Diagram K L) (G : Finset L) : IsOpen (wing D G) := by
  apply open_iff.mpr
  intro z hz
  cases z with
  | hub => exact ⟨∅, rfl, singleton_subset_iff.mpr hz⟩
  | leaf l => exact ⟨∅, rfl, singleton_subset_iff.mpr hz⟩
  | joint l =>
    refine ⟨∅, basic_empty _, ?_⟩
    rintro _ (rfl | rfl | rfl)
    · exact hz
    · exact leaf_mem.mpr (joint_mem.mp hz)
    exact hub_mem _ _
  | tip | core _ => exact ⟨G, hz, subset_rfl⟩

theorem open_basic (z : Space D) (G : Finset L) : IsOpen (basic z G) := by
  cases z with
  | hub => exact open_hub _
  | leaf l => exact open_leaf _ _
  | joint l => exact open_fork _ _
  | tip | core _ => exact open_wing _ _

theorem nhds_basis {U : Set (Space D)} (hu : U ∈ 𝓝 z) :
    ∃ G, z ∈ basic z G ∧ basic z G ⊆ U := by
  obtain ⟨V, hv, ho, hz⟩ := mem_nhds_iff.mp hu
  obtain ⟨G, hg, hg'⟩ := open_iff.mp ho z hz
  exact ⟨G, hg, hg'.trans hv⟩

theorem basis (D : Diagram K L) :
    IsTopologicalBasis (range (fun p : Space D × Finset L ↦ basic p.1 p.2)) := by
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · rintro _ ⟨p, rfl⟩
    exact open_basic _ _
  intro z U hz ho
  obtain ⟨G, hg, hs⟩ := open_iff.mp ho z hz
  exact ⟨_, ⟨(z, G), rfl⟩, hg, hs⟩

end

open Space

variable {K L : Type} [TopologicalSpace K] {D : Diagram K L}

/-- The core inclusion. -/
abbrev inside (D : Diagram K L) : K → Space D := core

theorem trace_wing (D : Diagram K L) (G : Finset L) :
    inside D ⁻¹' wing D G = ⋂ l ∈ G, (D.test l)ᶜ := by
  ext x
  rw [mem_iInter₂]
  exact core_mem

theorem clopen_trace (D : Diagram K L) (G : Finset L) :
    IsClopen (inside D ⁻¹' wing D G) := by
  rw [trace_wing]
  exact isClopen_biInter_finset fun l _ ↦ (D.clopen l).compl

theorem continuous_inside (D : Diagram K L) : Continuous (inside D) := by
  refine continuous_def.mpr fun U hu ↦ isOpen_iff_mem_nhds.mpr ?_
  intro x hx
  obtain ⟨G, hg, hg'⟩ := open_iff.mp hu (core x) hx
  exact mem_of_superset ((clopen_trace D G).isOpen.mem_nhds hg) (preimage_mono hg')

theorem exists_test [Nonempty L] (D : Diagram K L) (x : K) : ∃ l, x ∈ D.test l := by
  obtain ⟨l⟩ := ‹Nonempty L›
  obtain ⟨m, hm⟩ := D.complements l
  by_cases h : x ∈ D.test l
  · exact ⟨l, h⟩
  exact ⟨m, by rw [hm]; exact h⟩

theorem wing_disjoint [Nonempty L] (D : Diagram K L) :
    ∃ G, Disjoint (wing D G) (range (inside D)) := by
  classical
  obtain ⟨l⟩ := ‹Nonempty L›
  obtain ⟨m, hm⟩ := D.complements l
  refine ⟨{l, m}, disjoint_left.mpr ?_⟩
  rintro _ h ⟨x, rfl⟩
  have h' := core_mem.mp h
  exact h' m (by simp) (by rw [hm]; exact h' l (by simp))

theorem closed_core [Nonempty L] (D : Diagram K L) : IsClosed (range (inside D)) := by
  apply isOpen_compl_iff.mp
  apply open_iff.mpr
  rintro (⟨⟩ | ⟨⟩ | l | l | x) h
  · refine ⟨∅, rfl, ?_⟩
    rintro _ rfl ⟨_, he⟩
    cases he
  · obtain ⟨G, hd⟩ := wing_disjoint D
    exact ⟨G, tip_mem _ _, disjoint_left.mp hd⟩
  · refine ⟨∅, rfl, ?_⟩
    rintro _ rfl ⟨_, he⟩
    cases he
  · refine ⟨∅, basic_empty _, ?_⟩
    rintro _ (rfl | rfl | rfl) ⟨_, he⟩ <;> cases he
  exact (h (mem_range_self x)).elim

theorem trace_basis [CompactSpace K] (D : Diagram K L) (x : K) {V : Set K}
    (hv : V ∈ 𝓝 x) : ∃ G, core x ∈ wing D G ∧ inside D ⁻¹' wing D G ⊆ V := by
  classical
  obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hv
  let A := {l | x ∉ D.test l}
  have cover : Uᶜ ⊆ ⋃ l ∈ A, D.test l := by
    intro y hy
    obtain ⟨l, h, h'⟩ := D.separates y x (by rintro rfl; exact hy hx)
    exact mem_iUnion₂.mpr ⟨l, h', h⟩
  obtain ⟨B, hb, hfin, hcov⟩ := ho.isClosed_compl.isCompact.elim_finite_subcover_image
    (fun l _ ↦ (D.clopen l).isOpen) cover
  refine ⟨hfin.toFinset, core_mem.mpr (fun l hl ↦ hb (hfin.mem_toFinset.mp hl)), ?_⟩
  intro y hy
  apply hu
  by_contra hn
  obtain ⟨l, hl, he⟩ := mem_iUnion₂.mp (hcov hn)
  exact core_mem.mp hy l (hfin.mem_toFinset.mpr hl) he

theorem embedding [CompactSpace K] (D : Diagram K L) : IsEmbedding (inside D) := by
  refine ⟨isInducing_iff_nhds.mpr fun x ↦ ?_, fun _ _ h ↦ Space.core.inj h⟩
  refine le_antisymm (tendsto_iff_comap.mp (continuous_inside D).continuousAt) ?_
  intro V hv
  obtain ⟨G, hg, hs⟩ := trace_basis D x hv
  exact mem_comap.mpr ⟨_, (open_wing D G).mem_nhds hg, hs⟩

theorem closed_embedding [CompactSpace K] [Nonempty L] (D : Diagram K L) :
    IsClosedEmbedding (inside D) := ⟨embedding D, closed_core D⟩

end TopologyByExample.CubeBeta
