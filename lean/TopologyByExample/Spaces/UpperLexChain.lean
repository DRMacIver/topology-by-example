/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UpperLexSegment
public import TopologyByExample.Theorems.GridProperties
import Mathlib.Order.ConditionallyCompleteLattice.Basic

/-!
# A locally relatively compact P-space without compact open sets

Over each natural number take a copy of the upper lexicographic segment,
with a point forcing its whole copy and part of the following copy into
its neighbourhoods. Compact sets have a last occupied level, which
precludes any nonempty compact open subset.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.UpperLexChain

/-- A copy of the upper segment at a level. -/
abbrev A := UpperLexSegment.Space

/-- A chain of copies of the segment with one additional point on each level. -/
inductive Space where
  /-- The added point. -/
  | seam (n : ℕ)
  /-- A point of the original segment. -/
  | pt (n : ℕ) (x : A)

open Space
open UpperLexSegment (last ray endpoint)

instance : Nontrivial Space := ⟨seam 0, seam 1, fun h ↦ Nat.zero_ne_one (seam.inj h)⟩

/-- The level of a point. -/
def level : Space → ℕ
  | seam n => n
  | pt n _ => n

instance : TopologicalSpace Space where
  IsOpen U := (∀ n, IsOpen (pt n ⁻¹' U)) ∧
    ∀ n, seam n ∈ U → (∀ x, pt n x ∈ U) ∧ pt (n + 1) last ∈ U
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, fun _ _ ↦ ⟨fun _ ↦ trivial, trivial⟩⟩
  isOpen_inter _ _ h g := by
    refine ⟨fun n ↦ (h.1 n).inter (g.1 n), fun n hn ↦ ?_⟩
    exact ⟨fun x ↦ ⟨(h.2 n hn.1).1 x, (g.2 n hn.2).1 x⟩,
      (h.2 n hn.1).2, (g.2 n hn.2).2⟩
  isOpen_sUnion S h := by
    refine ⟨fun n ↦ ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (h _ hu).1 n
    rintro n ⟨U, hu, hn⟩
    obtain ⟨ha, hb⟩ := (h _ hu).2 n hn
    exact ⟨fun x ↦ subset_sUnion_of_mem hu (ha x), subset_sUnion_of_mem hu hb⟩

/-- Countable intersections of the open sets remain open. -/
theorem pSpace : PSpace Space where
  isOpen_of_isGδ _ hg := by
    obtain ⟨U, hu, rfl⟩ := hg.eq_iInter_nat
    refine ⟨fun n ↦ ?_, fun n hn ↦ ?_⟩
    · have : PSpace A := UpperLexSegment.pSpace
      rw [preimage_iInter]
      exact PSpace.isOpen_iInter _ (fun i ↦ (hu i).1 n)
    exact ⟨fun x ↦ mem_iInter.mpr fun i ↦ ((hu i).2 n (mem_iInter.mp hn i)).1 x,
      mem_iInter.mpr fun i ↦ ((hu i).2 n (mem_iInter.mp hn i)).2⟩

private def window (n : ℕ) : Set Space := {z | match z with
  | seam i => i = n
  | pt i _ => i = n ∨ i = n + 1}

private theorem open_window (n : ℕ) : IsOpen (window n) := by
  refine ⟨fun i ↦ ?_, fun i hi ↦ ?_⟩
  · change IsOpen {x : A | i = n ∨ i = n + 1}
    by_cases h : i = n ∨ i = n + 1 <;> simp [h]
  change i = n at hi
  subst i
  exact ⟨fun _ ↦ .inl rfl, .inr rfl⟩

private theorem mem_window (z : Space) : z ∈ window (level z) := by
  cases z with
  | seam _ => rfl
  | pt _ _ => exact .inl rfl

private theorem level_window {n : ℕ} {x : Space} (h : x ∈ window n) :
    n ≤ level x ∧ level x ≤ n + 1 := by
  cases x with
  | seam i =>
    change i = n at h
    change n ≤ i ∧ i ≤ n + 1
    omega
  | pt i _ =>
    change i = n ∨ i = n + 1 at h
    change n ≤ i ∧ i ≤ n + 1
    omega

/-- Each level is compact, with a point forcing the entire level. -/
theorem compact_level (n : ℕ) : IsCompact {z : Space | level z = n} := by
  refine isCompact_of_finite_subcover fun U ho hc ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (show seam n ∈ {z : Space | level z = n} from rfl))
  refine ⟨{i}, fun z hz ↦ mem_iUnion₂.mpr ⟨i, Finset.mem_singleton_self _, ?_⟩⟩
  cases z with
  | seam m =>
    change m = n at hz
    exact hz.symm ▸ hi
  | pt m x =>
    change m = n at hz
    subst m
    exact ((ho i).2 n hi).1 x

/-- The closure of the chosen window lies in a finite union of compact levels. -/
theorem locallyRelativelyCompact : LocallyRelativelyCompactSpace Space := by
  refine ⟨fun z ↦ ⟨_, open_window (level z), mem_window z, ?_⟩⟩
  have hk := (finite_Iic (level z + 1)).isCompact_biUnion fun i _ ↦ compact_level i
  refine hk.of_isClosed_subset isClosed_closure fun y hy ↦ ?_
  obtain ⟨w, hw, hm⟩ := mem_closure_iff.mp hy _ (open_window (level y)) (mem_window y)
  exact mem_iUnion₂.mpr ⟨level y, (level_window hw).1.trans (level_window hm).2, rfl⟩

private theorem bounded_levels {K : Set Space} (hk : IsCompact K) :
    BddAbove (level '' K) := by
  obtain ⟨s, hs⟩ := hk.elim_finite_subcover window open_window fun z _ ↦
    mem_iUnion.mpr ⟨_, mem_window z⟩
  obtain ⟨k, hk⟩ := s.finite_toSet.bddAbove
  refine ⟨k + 1, ?_⟩
  rintro _ ⟨z, hz, rfl⟩
  obtain ⟨n, hn, hw⟩ := mem_iUnion₂.mp (hs hz)
  exact (level_window hw).2.trans (Nat.succ_le_succ (hk hn))

private def cut (m : ℕ) (a : A) : Set Space := {z | match z with
  | seam i => i ≠ m
  | pt i x => i ≠ m ∨ x ∈ ray a.val}

private theorem open_cut (m : ℕ) {a : A} (ha : a.val < endpoint) :
    IsOpen (cut m a) := by
  refine ⟨fun i ↦ ?_, fun i hi ↦ ⟨fun _ ↦ .inl hi, .inr ha⟩⟩
  by_cases h : i = m
  · subst i
    have he : pt m ⁻¹' cut m a = ray a.val := by
      ext x
      exact ⟨fun h ↦ h.resolve_left (not_not.mpr rfl), .inr⟩
    rw [he]
    exact UpperLexSegment.open_ray _
  have he : pt i ⁻¹' cut m a = univ := eq_univ_of_forall fun _ ↦ .inl h
  rw [he]
  exact isOpen_univ

private theorem cut_mono (m : ℕ) {a b : A} (h : a.val ≤ b.val) :
    cut m b ⊆ cut m a := by
  rintro (i | ⟨i, x⟩) hi
  · exact hi
  exact hi.imp_right fun hx ↦ h.trans_lt (show b.val < x.val from hx)

/-- At the last occupied level the absence of its added point leaves a cover
by strict rays admitting no finite subcover. -/
theorem not_compact_open {U : Set Space} (hn : U.Nonempty) (ho : IsOpen U) :
    ¬ IsCompact U := by
  intro hk
  have hb := bounded_levels hk
  let m := sSup (level '' U)
  have hm : m ∈ level '' U := Nat.sSup_mem (hn.image _) hb
  have hn' : seam m ∉ U := by
    intro h
    have hmem : m + 1 ∈ level '' U :=
      ⟨pt (m + 1) last, (ho.2 m h).2, rfl⟩
    exact Nat.not_succ_le_self m (le_csSup hb hmem)
  have hv : (pt m ⁻¹' U).Nonempty := by
    obtain ⟨z, hz, he⟩ := hm
    cases z with
    | seam i =>
      change i = m at he
      exact (hn' (he ▸ hz)).elim
    | pt i x =>
      change i = m at he
      exact ⟨x, he ▸ hz⟩
  let I := {y : A // pt m y ∈ U ∧ y.val < endpoint}
  have lower (x : A) (hx : pt m x ∈ U) : ∃ y : I, y.val.val < x.val := by
    obtain ⟨y, hy, ht⟩ := UpperLexSegment.lower (ho.1 m) hx
    exact ⟨⟨y, hy, ht.trans_le x.le⟩, ht⟩
  obtain ⟨x, hx⟩ := hv
  obtain ⟨y, -⟩ := lower x hx
  have : Nonempty I := ⟨y⟩
  let F (z : I) := cut m z.val
  have hc : U ⊆ ⋃ z, F z := by
    rintro (i | ⟨i, t⟩) hi
    · exact mem_iUnion.mpr ⟨y, fun h ↦ hn' ((show i = m from h) ▸ hi)⟩
    by_cases h : i = m
    · subst i
      obtain ⟨z, hz⟩ := lower t hi
      exact mem_iUnion.mpr ⟨z, .inr hz⟩
    exact mem_iUnion.mpr ⟨y, .inl h⟩
  have hd : Directed (· ⊆ ·) F := by
    intro a b
    rcases le_total a.val.val b.val.val with h | h
    · exact ⟨a, Subset.rfl, cut_mono m h⟩
    exact ⟨b, cut_mono m h, Subset.rfl⟩
  obtain ⟨z, hz⟩ := hk.elim_directed_cover F (fun t ↦ open_cut m t.property.2) hc hd
  exact lt_irrefl z.val.val ((hz z.property.1).resolve_left (not_not.mpr rfl))

/-- No nonempty compact subset has countable character. -/
theorem no_witness : ¬ HasCompactSetOfCountableCharacter Space := by
  have := pSpace
  intro h
  obtain ⟨_, hn, hk, ho⟩ := HasCompactSetOfCountableCharacter.iff_compact_open.mp h
  exact not_compact_open hn ho hk

end TopologyByExample.UpperLexChain
