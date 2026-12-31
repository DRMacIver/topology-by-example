/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions
import TopologyByExample.Theorems.LuzinSets
import Mathlib.Topology.MetricSpace.PiNat

/-!
# A semimetric Lindelöf refinement of a Luzin set

On a Luzin subset of Cantor space, let a basic neighbourhood of a point
contain the point itself and all points first differing from it at a
sufficiently late even coordinate. Off the centre these balls are open in
the original topology. Each set omitting arbitrarily large first differences
is nowhere dense there, since one can prescribe a first difference in any
cylinder. This gives both Lindelöfness of the refinement and the failure
of a countable network.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Function Topology TopologicalSpace PiNat
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.ParityLuzin

private abbrev C := ℕ → Bool

private theorem diff {x y : C} {k : ℕ} (h : y ∈ cylinder x k) (hne : y k ≠ x k) :
    firstDiff y x = k := by
  have hd : y ≠ x := fun e ↦ hne (congrFun e k)
  refine le_antisymm (le_of_not_gt fun h ↦ hne (apply_eq_of_lt_firstDiff h)) ?_
  exact (mem_cylinder_iff_le_firstDiff hd k).mp h

private theorem stable {x y : C} (hne : y ≠ x) {z : C}
    (hz : z ∈ cylinder y (firstDiff y x + 1)) :
    z ≠ x ∧ firstDiff z x = firstDiff y x := by
  have hn : z (firstDiff y x) ≠ x (firstDiff y x) := by
    rw [hz _ (Nat.lt_succ_self _)]
    exact apply_firstDiff_ne hne
  exact ⟨fun e ↦ hn (congrFun e _), diff
    (fun i hi ↦ (hz i (Nat.lt_succ_of_lt hi)).trans (apply_eq_of_lt_firstDiff hi)) hn⟩

private theorem thin {S : Set C}
    (h : ∀ n : ℕ, ∃ k ≥ n, ∀ x ∈ S, ∀ y ∈ S, y ≠ x → firstDiff y x ≠ k) :
    IsNowhereDense S := by
  refine isNowhereDense_iff_forall_notMem_nhds.mpr fun x hx hs ↦ ?_
  obtain ⟨_, ⟨w, n, rfl⟩, hw, hm⟩ :=
    (isTopologicalBasis_cylinders (fun _ ↦ Bool)).mem_nhds_iff.mp hs
  rw [← mem_cylinder_iff_eq.mp hw] at hm
  obtain ⟨k, hkn, hk⟩ := h n
  let y := update x k (!x k)
  have hy : y ∈ cylinder x k := update_mem_cylinder _ _ _
  have hn : y k ≠ x k := by simp [y]
  have hc := hm (cylinder_anti x hkn hy)
  obtain ⟨z, hz, hzs⟩ := mem_closure_iff.mp hc _ (isOpen_cylinder _ y (firstDiff y x + 1))
    (self_mem_cylinder _ _)
  obtain ⟨hne, he⟩ := stable (x := x) (y := y) (fun h ↦ hn (congrFun h k)) hz
  exact hk x hx z hzs hne (he.trans (diff hy hn))

private theorem perfect : PerfectSpace C := by
  rw [perfectSpace_iff_forall_not_isolated]
  intro x
  rw [← mem_closure_iff_nhdsWithin_neBot]
  by_contra h
  have hx : ({x} : Set C) ∈ 𝓝 x := by
    simpa using Filter.mem_of_superset (isClosed_closure.isOpen_compl.mem_nhds h)
      (compl_subset_compl.mpr (subset_closure (s := ({x} : Set C)ᶜ)))
  have hn : IsNowhereDense ({x} : Set C) :=
    thin fun n ↦ ⟨n, le_rfl, fun a ha b hb ne ↦ (ne (hb.trans ha.symm)).elim⟩
  exact isNowhereDense_iff_forall_notMem_nhds.mp hn x rfl
    (Filter.mem_of_superset hx subset_closure)

private def wing (x : C) (n : ℕ) :=
  {y : C | y ≠ x ∧ n ≤ firstDiff y x ∧ firstDiff y x % 2 = 0}

private theorem open_wing (x : C) (n : ℕ) : IsOpen (wing x n) := by
  refine isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_
  refine Filter.mem_of_superset
    ((isOpen_cylinder _ y (firstDiff y x + 1)).mem_nhds (self_mem_cylinder _ _)) ?_
  intro z hz
  obtain ⟨hne, he⟩ := stable hy.1 hz
  exact ⟨hne, he.symm ▸ hy.2⟩

private structure Pt (L : Set C) where
  val : C
  mem : val ∈ L

variable {L : Set C}

private theorem inj : Injective (Pt.val (L := L)) := by
  rintro ⟨x, hx⟩ ⟨y, hy⟩ rfl
  rfl

private def ball (x : Pt L) (n : ℕ) := {y | y = x ∨ y.val ∈ wing x.val n}

private theorem center (x : Pt L) (n : ℕ) : x ∈ ball x n := Or.inl rfl

private theorem anti (x : Pt L) {m n : ℕ} (h : m ≤ n) : ball x n ⊆ ball x m := by
  rintro y (rfl | ⟨he, hn, hp⟩)
  · exact center _ _
  exact Or.inr ⟨he, h.trans hn, hp⟩

private theorem inside {x y : Pt L} {n : ℕ} (h : y ∈ ball x n) :
    y.val ∈ cylinder x.val n := by
  rcases h with rfl | h
  · exact self_mem_cylinder _ _
  exact (mem_cylinder_iff_le_firstDiff h.1 n).mpr h.2.1

private instance : TopologicalSpace (Pt L) where
  IsOpen U := ∀ x ∈ U, ∃ n, ball x n ⊆ U
  isOpen_univ x _ := ⟨0, subset_univ _⟩
  isOpen_inter U V hU hV x hx := by
    obtain ⟨m, hm⟩ := hU x hx.1
    obtain ⟨n, hn⟩ := hV x hx.2
    exact ⟨max m n, subset_inter ((anti _ (le_max_left _ _)).trans hm)
      ((anti _ (le_max_right _ _)).trans hn)⟩
  isOpen_sUnion S hS x hx := by
    obtain ⟨U, hu, hx⟩ := hx
    obtain ⟨n, hn⟩ := hS U hu x hx
    exact ⟨n, hn.trans (subset_sUnion_of_mem hu)⟩

private theorem clopen (x : Pt L) (n : ℕ) : IsClopen (ball x n) := by
  constructor
  · rw [← isOpen_compl_iff]
    intro y hy
    have hn : y.val ≠ x.val := inj.ne fun e ↦ hy (Or.inl e)
    refine ⟨firstDiff y.val x.val + 1, fun z hz hm ↦ hy (Or.inr ?_)⟩
    obtain ⟨hne, he⟩ := stable hn (inside hz)
    rcases hm with rfl | hm
    · exact (hne rfl).elim
    exact ⟨hn, he ▸ hm.2⟩
  · rintro y (rfl | hy)
    · exact ⟨n, Subset.rfl⟩
    refine ⟨firstDiff y.val x.val + 1, fun z hz ↦ Or.inr ?_⟩
    obtain ⟨hne, he⟩ := stable hy.1 (inside hz)
    exact ⟨hne, he.symm ▸ hy.2⟩

private instance : RegularSpace (Pt L) := by
  refine ((regularSpace_tfae (Pt L)).out 1 4).mpr fun x U hu ↦ ?_
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨n, hn⟩ := ho x hx
  exact ⟨ball x n, (clopen x n).isOpen.mem_nhds (center _ _), (clopen x n).isClosed, hn.trans hv⟩

private instance : T1Space (Pt L) := by
  constructor
  intro x
  rw [← isOpen_compl_iff]
  intro y hy
  have hn : y.val ≠ x.val := inj.ne hy
  refine ⟨firstDiff y.val x.val + 1, fun z hz he ↦ ?_⟩
  exact (stable hn (inside hz)).1 (congrArg Pt.val (mem_singleton_iff.mp he))

private theorem small (hl : IsLuzinSet L) {S : Set (Pt L)}
    (h : ∀ n : ℕ, ∃ k ≥ n, ∀ x ∈ S, ∀ y ∈ S, y ≠ x → firstDiff y.val x.val ≠ k) :
    S.Countable := by
  have hn : IsNowhereDense (Pt.val '' S) := by
    apply thin
    intro n
    obtain ⟨k, hk, he⟩ := h n
    refine ⟨k, hk, ?_⟩
    rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩ hne
    exact he _ hx _ hy (fun e ↦ hne (congrArg Pt.val e))
  apply countable_of_injective_of_countable_image inj.injOn
  apply (hl.countable_inter _ hn.isMeagre).mono
  rintro _ ⟨x, hx, rfl⟩
  exact ⟨x.mem, mem_image_of_mem _ hx⟩

private theorem lindelof (hl : IsLuzinSet L) : LindelofSpace (Pt L) := by
  refine isLindelof_univ_iff.mp (isLindelof_of_countable_subcover ?_)
  intro ι U ho hu
  choose i hi using fun x : Pt L ↦ mem_iUnion.mp (hu (mem_univ x))
  choose n hn using fun x ↦ ho (i x) x (hi x)
  let W (x : Pt L) := wing x.val (n x)
  obtain ⟨s, hs, hcov⟩ := (HereditarilyLindelofSpace.isLindelof (⋃ x, W x)).elim_countable_subcover
    W (fun x ↦ open_wing _ _) Subset.rfl
  let R (m : ℕ) := {x : Pt L | n x = m ∧ x.val ∉ ⋃ y, W y}
  have hr (m : ℕ) : (R m).Countable := by
    refine small hl fun j ↦ ⟨2 * (j + m), by omega, ?_⟩
    intro x hx y hy hne he
    apply hy.2
    refine mem_iUnion.mpr ⟨x, inj.ne hne, ?_, ?_⟩
    · rw [he, hx.1]
      omega
    · rw [he, Nat.mul_mod_right]
  refine ⟨i '' (s ∪ ⋃ m, R m), (hs.union (countable_iUnion hr)).image i, ?_⟩
  intro x _
  by_cases h : x.val ∈ ⋃ y, W y
  · obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hcov h)
    exact mem_iUnion₂.mpr ⟨i y, mem_image_of_mem _ (Or.inl hy), hn y (Or.inr hxy)⟩
  exact mem_iUnion₂.mpr ⟨i x, mem_image_of_mem _ (Or.inr (mem_iUnion.mpr ⟨n x, rfl, h⟩)), hi x⟩

private theorem not_cosmic (hl : IsLuzinSet L) : ¬ IsCosmicSpace (Pt L) := by
  rintro ⟨_, _, N, hc, hN⟩
  choose V hv hx hs using fun x ↦ hN _ (clopen x 0).isOpen _ (center x 0)
  have hf (U : Set (Pt L)) : {x | V x = U}.Countable := by
    refine small hl fun n ↦ ⟨2 * n + 1, by omega, ?_⟩
    intro x hxU y hyU hne he
    have hy : y ∈ V x := (show V y = V x from Eq.trans hyU (Eq.symm hxU)) ▸ hx y
    have hp := ((hs x hy).resolve_left hne).2.2
    omega
  have hu : (univ : Set (Pt L)).Countable :=
    (hc.biUnion (fun U _ ↦ hf U)).mono fun x _ ↦ mem_iUnion₂.mpr ⟨V x, hv x, rfl⟩
  apply hl.not_countable
  apply (hu.image Pt.val).mono
  exact fun x hx ↦ ⟨⟨x, hx⟩, mem_univ _, rfl⟩

/-- A negative instance of the implication in TBE-OP-2540 under CH. -/
public theorem of_ch (h : Cardinal.continuum.{0} = ℵ₁) :
    ¬ CardinalInvariantsAndPartitions.TodorcevicLindelofSemimetricCosmic := by
  intro H
  have := perfect
  obtain ⟨L, hl⟩ := LuzinCH.exists_isLuzinSet (X := C) h
  apply not_cosmic hl
  refine H _ inferInstance inferInstance (lindelof hl) ⟨ball, ?_,
    fun x n ↦ mem_interior_iff_mem_nhds.mpr ((clopen x n).isOpen.mem_nhds (center _ _)),
    fun x _ ho hx ↦ ho x hx⟩
  intro x y n
  simp only [ball, mem_ofPred_eq, wing, firstDiff_comm y.val x.val, ne_eq, @eq_comm _ y x,
    @eq_comm _ y.val x.val]

end TopologyByExample.OpenProblems.Resolved.ParityLuzin
