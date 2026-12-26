/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin083
public import Mathlib.Topology.UnitInterval
public import Mathlib.Data.Fintype.Order

/-!
# The triple arrow space

Replace every point of the unit interval by a three-point chain, with
the lexicographic order topology. The middle point of each chain is
isolated. Cutting on either side of such a point gives clopen sets. The
projection to the interval is a quotient map, so a nonempty clopen subset
containing whole chains whenever it meets them is the entire space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology Prod.Lex

namespace TopologyByExample

/-- Three points at each height in the unit interval, ordered lexicographically. -/
abbrev TripleArrow := unitInterval ×ₗ Fin 3

namespace TripleArrow

/-- The order topology. The instance is scoped, since `TripleArrow` unfolds to
`unitInterval ×ₗ Fin 3`. -/
scoped instance : TopologicalSpace TripleArrow := Preorder.topology _

scoped instance : OrderTopology TripleArrow := ⟨rfl⟩

/-- The common height of the three points in a chain. -/
def height (x : TripleArrow) : unitInterval := (ofLex x).1

/-- The isolated point at a specified height. -/
def mid (y : unitInterval) : TripleArrow := toLex (y, 1)

/-- The middle points give a section of the height map. -/
theorem height_mid (y : unitInterval) : height (mid y) = y := rfl

/-- The height map is continuous. -/
theorem continuous_height : Continuous height :=
  (show Monotone height from fun _ _ h ↦ monotone_fst_ofLex h).continuous_of_surjective
    (fun y ↦ ⟨mid y, rfl⟩)

private theorem lt_of_height_lt {x z : TripleArrow} (h : height x < height z) : x < z :=
  toLex_lt_toLex.mpr (Or.inl h)

/-- Each middle point is isolated. -/
theorem isOpen_mid (y : unitInterval) : IsOpen ({mid y} : Set TripleArrow) := by
  have he : ({mid y} : Set TripleArrow) = Ioo (toLex (y, 0)) (toLex (y, 2)) := by
    refine Subset.antisymm (singleton_subset_iff.mpr ?_) fun p hp ↦ ?_
    · exact ⟨toLex_lt_toLex.mpr (Or.inr ⟨rfl, show (0 : Fin 3) < 1 by decide⟩),
        toLex_lt_toLex.mpr (Or.inr ⟨rfl, show (1 : Fin 3) < 2 by decide⟩)⟩
    · obtain ⟨⟨z, i⟩, rfl⟩ := toLex.surjective p
      simp only [mem_Ioo, toLex_lt_toLex] at hp
      obtain ⟨h₁, h₂⟩ := hp
      rcases h₁ with h | ⟨rfl, h⟩
      · exact (not_le.mpr h (h₂.elim le_of_lt (fun h ↦ h.1.le))).elim
      have hi : i = 1 := by
        have : i < 2 := (h₂.resolve_left (lt_irrefl _)).2
        omega
      subst i
      rfl
  rw [he]
  exact isOpen_Ioo

private theorem clopen_left (y : unitInterval) : IsClopen (Iio (mid y)) := by
  refine ⟨isOpen_compl_iff.mp ?_, isOpen_Iio⟩
  rw [compl_Iio, show Ici (mid y) = {mid y} ∪ Ioi (mid y) by
    ext z; simp only [mem_Ici, mem_union, mem_singleton_iff, mem_Ioi]; grind]
  exact (isOpen_mid y).union isOpen_Ioi

private theorem clopen_right (y : unitInterval) : IsClopen (Ioi (mid y)) := by
  refine ⟨isOpen_compl_iff.mp ?_, isOpen_Ioi⟩
  rw [compl_Ioi, show Iic (mid y) = {mid y} ∪ Iio (mid y) by
    ext z; simp only [mem_Iic, mem_union, mem_singleton_iff, mem_Iio]; grind]
  exact (isOpen_mid y).union isOpen_Iio

/-- A clopen set can select a single point at a given height while
retaining whole chains at all other heights. -/
theorem exists_side (x : TripleArrow) :
    ∃ S : Set TripleArrow, IsClopen S ∧ x ∈ S ∧
      (∀ z ∈ S, height z = height x → z = x) ∧
      ∀ z ∈ S, height z ≠ height x → mid (height z) ∈ S := by
  obtain ⟨⟨y, i⟩, rfl⟩ := toLex.surjective x
  rcases lt_trichotomy i 1 with h | rfl | h
  · refine ⟨Iio (mid y), clopen_left y, toLex_lt_toLex.mpr (Or.inr ⟨rfl, h⟩), ?_, ?_⟩
    · intro z hz he
      obtain ⟨⟨u, j⟩, rfl⟩ := toLex.surjective z
      change u = y at he
      subst u
      have hj : j < 1 := ((toLex_lt_toLex.mp hz).resolve_left (lt_irrefl _)).2
      have : j = i := by omega
      subst j
      rfl
    · intro z hz he
      have hle : height z ≤ y := monotone_fst_ofLex (le_of_lt hz)
      exact lt_of_height_lt (lt_of_le_of_ne hle he)
  · exact ⟨{mid y}, ⟨isClosed_singleton, isOpen_mid y⟩, rfl, fun _ hz _ ↦ hz,
      fun _ hz he ↦ (he (congrArg height hz)).elim⟩
  · refine ⟨Ioi (mid y), clopen_right y, toLex_lt_toLex.mpr (Or.inr ⟨rfl, h⟩), ?_, ?_⟩
    · intro z hz he
      obtain ⟨⟨u, j⟩, rfl⟩ := toLex.surjective z
      change u = y at he
      subst u
      have hj : 1 < j := ((toLex_lt_toLex.mp hz).resolve_left (lt_irrefl _)).2
      have : j = i := by omega
      subst j
      rfl
    · intro z hz he
      have hle : y ≤ height z := monotone_fst_ofLex (le_of_lt hz)
      exact lt_of_height_lt (lt_of_le_of_ne hle he.symm)

scoped instance : TotallySeparatedSpace TripleArrow := by
  refine totallySeparatedSpace_iff_exists_isClopen.mpr fun x z hx ↦ ?_
  rcases lt_trichotomy (height x) (height z) with h | h | h
  · obtain ⟨y, hy, hy'⟩ := exists_between h
    exact ⟨_, clopen_left y, lt_of_height_lt hy, (lt_of_height_lt (x := mid y) (z := z) hy').not_gt⟩
  · obtain ⟨S, hs, hm, he, -⟩ := exists_side x
    exact ⟨S, hs, hm, fun hz ↦ hx (he z hz h.symm).symm⟩
  · obtain ⟨y, hy, hy'⟩ := exists_between h
    exact ⟨_, clopen_right y, lt_of_height_lt hy',
      (lt_of_height_lt (x := z) (z := mid y) hy).not_gt⟩

/-- A nonempty clopen set saturated on each chain is the entire triple arrow. -/
theorem eq_univ_of_saturated {S : Set TripleArrow} (hs : IsClopen S) (hn : S.Nonempty)
    (he : ∀ z, z ∈ S ↔ mid (height z) ∈ S) : S = univ := by
  have hq := (continuous_height.isClosedMap.isQuotientMap continuous_height
    (fun y ↦ ⟨mid y, rfl⟩)).isCoinducing
  let V := mid ⁻¹' S
  have hv : height ⁻¹' V = S := Set.ext fun z ↦ (he z).symm
  have hc : IsClopen V := ⟨hq.isClosed_preimage.mp (hv ▸ hs.1),
    hq.isOpen_preimage.mp (hv ▸ hs.2)⟩
  rw [← hv]
  rcases isClopen_iff.mp hc with h | h
  · rw [h, preimage_empty] at hv
    exact (hn.ne_empty hv.symm).elim
  · rw [h, preimage_univ]

end TripleArrow

end TopologyByExample
