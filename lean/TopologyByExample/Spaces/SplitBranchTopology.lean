/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitBranch
public import TopologyByExample.Theorems.DomainTheoryProperties
public import Mathlib.Topology.Compactness.CompactlyCoherentSpace
public import Mathlib.Topology.Irreducible

/-!
# The topology of a family of split branches

Delete finitely many points and branches from an initial segment of heights.
Each deleted branch can retain finitely many of its lower points. The branch
is closed and its lower part is discrete. Every neighbourhood of an upper
point misses only finitely many points of the branch.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.SplitBranch

variable {X : Type*} [Levels X] [Family X]

/-- Remove one branch, retaining just the indicated lower points. -/
structure Deletion (X : Type*) [Levels X] [Family X] where
  /-- The branch to delete. -/
  branch : Branch X
  /-- The branch belongs to the given family. -/
  mem : branch ∈ branches
  /-- Lower points on this finite list survive this deletion. -/
  keep : Finset X

/-- An initial segment of heights, with finitely many point and branch deletions. -/
def basic (a : ℝ) (s : Finset (Deletion X)) (F : Finset X) : Set X :=
  {x | height x < a ∧ x ∉ F ∧
    ∀ d ∈ s, x ∈ d.branch.support → x ∈ d.branch.lower ∧ x ∈ d.keep}

/-- The topology defined by the chosen branches. -/
scoped instance topology (X : Type*) [Levels X] [Family X] : TopologicalSpace X :=
  generateFrom {U | ∃ a s F, U = basic a s F}

/-- Initial segments with finitely many deletions form a basis. -/
theorem basis : IsTopologicalBasis {U : Set X | ∃ a s F, U = basic a s F} := by
  classical
  refine ⟨?_, ?_, rfl⟩
  · rintro _ ⟨a, s, F, rfl⟩ _ ⟨b, t, G, rfl⟩ x ⟨hx, hy⟩
    refine ⟨_, ⟨min a b, s ∪ t, F ∪ G, rfl⟩, ?_, ?_⟩
    · exact ⟨lt_min hx.1 hy.1, fun h ↦ (Finset.mem_union.mp h).elim hx.2.1 hy.2.1,
        fun d hd ↦ (Finset.mem_union.mp hd).elim (hx.2.2 d) (hy.2.2 d)⟩
    rintro y ⟨h, hF, hs⟩
    simp only [Finset.mem_union, not_or] at hF
    exact ⟨⟨(lt_min_iff.mp h).1, hF.1, fun d hd ↦ hs d (Finset.mem_union_left _ hd)⟩,
      ⟨(lt_min_iff.mp h).2, hF.2, fun d hd ↦ hs d (Finset.mem_union_right _ hd)⟩⟩
  refine eq_univ_of_forall fun x ↦ mem_sUnion.mpr ⟨_, ⟨height x + 1, ∅, ∅, rfl⟩, ?_⟩
  simp [basic]

theorem isOpen_basic (a : ℝ) (s : Finset (Deletion X)) (F : Finset X) :
    IsOpen (basic a s F) := basis.isOpen ⟨a, s, F, rfl⟩

theorem isOpen_ray (a : ℝ) : IsOpen {x : X | height x < a} := by
  simpa [basic] using (isOpen_basic (X := X) a ∅ ∅)

instance instT1Space : T1Space X where
  t1 x := by
    classical
    refine isOpen_compl_iff.mp (isOpen_iff_forall_mem_open.mpr fun y hy ↦
      ⟨_, ?_, isOpen_basic (height y + 1) ∅ {x}, ?_⟩)
    · exact fun _ hz ↦ by simpa only [mem_compl_iff, mem_singleton_iff,
        Finset.mem_singleton] using hz.2.1
    simpa [basic] using hy

/-- Every interval below the cutoff is represented in the basic open. -/
theorem fresh_basic {a b : ℝ} (hb : 0 ≤ b) (hba : b < a)
    (s : Finset (Deletion X)) (F : Finset X) : ∃ x ∈ basic a s F, b < height x := by
  classical
  obtain ⟨x, hx, hxa, hF, hs⟩ := fresh hb hba (s.image Deletion.branch) F
  exact ⟨x, ⟨hxa, hF, fun d hd he ↦ (hs _ (Finset.mem_image_of_mem _ hd) he).elim⟩, hx⟩

instance instPreirreducibleSpace : PreirreducibleSpace X where
  isPreirreducible_univ := by
    classical
    rintro U V hU hV ⟨x, _, hx⟩ ⟨y, _, hy⟩
    obtain ⟨_, ⟨a, s, F, rfl⟩, hxa, hs⟩ := basis.exists_subset_of_mem_open hx hU
    obtain ⟨_, ⟨b, t, G, rfl⟩, hyb, ht⟩ := basis.exists_subset_of_mem_open hy hV
    have h := lt_min ((height_nonneg _).trans_lt hxa.1) ((height_nonneg _).trans_lt hyb.1)
    obtain ⟨z, ⟨hz, hF, hst⟩, _⟩ := fresh_basic le_rfl h (s ∪ t) (F ∪ G)
    simp only [Finset.mem_union, not_or] at hF
    exact ⟨z, trivial, hs ⟨(lt_min_iff.mp hz).1, hF.1,
      fun d hd ↦ hst d (Finset.mem_union_left _ hd)⟩, ht ⟨(lt_min_iff.mp hz).2, hF.2,
      fun d hd ↦ hst d (Finset.mem_union_right _ hd)⟩⟩

variable {B : Branch X} {a : ℝ} {s : Finset (Deletion X)} {F : Finset X}

/-- Every basic open reaching above an undeleted branch misses only finitely many
points of that branch. -/
theorem finite_missed (hB : B ∈ branches) (ha : B.cut < a)
    (h : ∀ d ∈ s, B ≠ d.branch) : (B.support \ basic a s F).Finite := by
  have had : (⋃ d ∈ s, B.support ∩ d.branch.support).Finite :=
    s.finite_toSet.biUnion fun d hd ↦ Family.ad hB d.mem (h d hd)
  have ht := B.approach (B.cut - 1) (sub_lt_self _ zero_lt_one) a ha
  refine ((ht.union F.finite_toSet).union had).subset ?_
  rintro x ⟨hx, h'⟩
  by_contra hn
  have hx' : height x ∈ Ioo (B.cut - 1) a := by
    by_contra he
    exact hn (.inl (.inl ⟨hx, he⟩))
  exact h' ⟨hx'.2, fun he ↦ hn (.inl (.inr he)),
    fun d hd he ↦ (hn (.inr (mem_iUnion₂.mpr ⟨d, hd, hx, he⟩))).elim⟩

/-- A neighbourhood of an upper point contains almost the whole branch. -/
theorem branch_tail (hB : B ∈ branches) {U : Set X} (ho : IsOpen U)
    {x : X} (hx : x ∈ B.upper) (hU : x ∈ U) : (B.support \ U).Finite := by
  obtain ⟨_, ⟨a, s, F, rfl⟩, h, hs⟩ := basis.exists_subset_of_mem_open hU ho
  have hne : ∀ d ∈ s, B ≠ d.branch := by
    rintro d hd rfl
    exact disjoint_left.mp d.branch.disjoint (h.2.2 d hd (.inr hx)).1 hx
  exact (finite_missed (F := F) hB ((B.above x hx).trans h.1) hne).subset
    fun _ hy ↦ ⟨hy.1, fun he ↦ hy.2 (hs he)⟩

end TopologyByExample.SplitBranch
