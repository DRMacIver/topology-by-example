/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BrianStackValues
public import TopologyByExample.Theorems.LindelofPowers
import all TopologyByExample.Spaces.LeafBundle011
import TopologyByExample.Operators.Sum

/-!
# Split Bernstein stack

Separate the positive levels of Brian's stack by parity. Keeping level
zero on both sides gives two Lindelöf scattered subspaces whose product
has an uncountable closed discrete set along the diagonal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.SplitBernsteinStack

open BrianStack (level)

/-- Keep level zero and the positive levels of parity `b`. -/
def side (b : ℕ) : Set BrianStack.Space :=
  {x | level x.val = 0 ∨ level x.val % 2 = b}

/-- The sum duplicates level zero and splits the remaining levels by parity. -/
abbrev Space := (side 0) ⊕ (side 1)

/-- The two copies of any point at level zero are distinct. -/
theorem nontrivial : Nontrivial Space := by
  obtain ⟨r, -, hr⟩ := BrianStack.meets isClosed_univ not_countable_univ 0
  exact ⟨Sum.inl ⟨⟨r⟩, Or.inl hr⟩, Sum.inr ⟨⟨r⟩, Or.inl hr⟩, by simp⟩

/-- Every nonempty subset meets some side in a set with an isolated point. -/
theorem scattered : ScatteredSpace Space := by
  have : ScatteredSpace BrianStack.Space := BrianStack.scattered
  have hs (b : ℕ) : ScatteredSpace (side b) :=
    ScatteredSpace.of_injective Subtype.val_injective continuous_subtypeVal
  exact scatteredSpace_sum_iff.mpr ⟨hs 0, hs 1⟩

private theorem lindelof_side (b : ℕ) (hb : b ≤ 1) : LindelofSpace (side b) := by
  classical
  apply isLindelof_iff_lindelofSpace.mp
  rw [isLindelof_iff_countable_subcover]
  intro ι U ho hc
  choose i hi using fun x : side b ↦ mem_iUnion.mp (hc x.property)
  choose V hV hxV hs using fun x : side b ↦ ho (i x) x.val (hi x)
  have step (n : ℕ) : ∃ t : Set ι, t.Countable ∧
      ∀ x : side b, level x.val.val = n → ∃ j ∈ t, x.val ∈ U j := by
    let m := 2 * (n + 1) + b
    have hm : m % 2 = b := by unfold m; omega
    let L := {x : side b // level x.val.val = m}
    let W (x : L) := V x.val
    have hw (x : L) : IsOpen (W x) := hV _
    obtain ⟨a, ha, he⟩ := eq_open_union_countable W hw
    have hsmall : (⋃ x, W x)ᶜ.Countable := by
      by_contra h
      obtain ⟨r, hr, hl⟩ := BrianStack.meets (isOpen_iUnion hw).isClosed_compl h m
      let y : side b := ⟨⟨r⟩, Or.inr (hl ▸ hm)⟩
      exact hr (mem_iUnion.mpr ⟨⟨y, hl⟩, hxV y⟩)
    let v (x : side b) := x.val.val
    have hv : Function.Injective v := BrianStack.val_injective.comp Subtype.val_injective
    have ht : (v ⁻¹' (⋃ x, W x)ᶜ).Countable := hsmall.preimage hv
    refine ⟨(fun x : L ↦ i x.val) '' a ∪ i '' (v ⁻¹' (⋃ x, W x)ᶜ),
      (ha.image _).union (ht.image _), ?_⟩
    intro x hx
    by_cases h : x.val.val ∈ ⋃ y, W y
    · rw [← he] at h
      obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp h
      refine ⟨i y.val, .inl ⟨y, hy, rfl⟩, hs y.val (.inr ⟨hxy, ?_⟩)⟩
      rw [hx, y.property]
      unfold m
      omega
    · exact ⟨i x, .inr ⟨x, h, rfl⟩, hi x⟩
  choose t ht h using step
  refine ⟨⋃ n, t n, countable_iUnion ht, fun x hx ↦ ?_⟩
  obtain ⟨j, hj, hxj⟩ := h (level x.val) ⟨x, hx⟩ rfl
  exact mem_iUnion₂.mpr ⟨j, mem_iUnion.mpr ⟨_, hj⟩, hxj⟩

/-- Both sides retain arbitrarily high Bernstein levels and are Lindelöf. -/
theorem lindelof : LindelofSpace Space :=
  lindelofSpace_sum_iff.mpr ⟨lindelof_side 0 (by decide), lindelof_side 1 le_rfl⟩

private def diagonal : Set (side 0 × side 1) := {p | p.1.val.val = p.2.val.val}

private theorem open_point {b : ℕ} (x : side b) (hx : level x.val.val = 0) :
    IsOpen ({x} : Set (side b)) := by
  have he : ({x} : Set (side b)) = Subtype.val ⁻¹' ({x.val} : Set BrianStack.Space) := by
    ext y
    exact Subtype.val_injective.eq_iff.symm
  rw [he]
  exact (BrianStack.isOpen_singleton_of_level hx).preimage continuous_subtypeVal

private theorem discrete_diagonal : IsDiscrete diagonal := by
  rw [isDiscrete_iff_forall_mem_exists_isOpen]
  rintro ⟨x, y⟩ (he : x.val.val = y.val.val)
  have hx : level x.val.val = 0 := by
    have ha : level x.val.val = 0 ∨ level x.val.val % 2 = 0 := x.property
    have hb : level y.val.val = 0 ∨ level y.val.val % 2 = 1 := y.property
    rw [← he] at hb
    omega
  have hy : level y.val.val = 0 := he ▸ hx
  refine ⟨_, (open_point x hx).prod (open_point y hy), ?_⟩
  rw [singleton_prod_singleton, inter_eq_left]
  exact singleton_subset_iff.mpr he

private theorem not_lindelof_product : ¬ LindelofSpace (side 0 × side 1) := by
  intro h
  have hc : IsClosed diagonal := isClosed_eq
    (BrianStack.continuous_val.comp (continuous_subtypeVal.comp continuous_fst))
    (BrianStack.continuous_val.comp (continuous_subtypeVal.comp continuous_snd))
  have hd := hc.isLindelof.countable_of_isDiscrete discrete_diagonal
  apply BrianStack.not_countable_level 0
  refine (hd.image (fun p ↦ p.1.val.val)).mono fun r hr ↦ ?_
  exact ⟨(⟨⟨r⟩, .inl hr⟩, ⟨⟨r⟩, .inl hr⟩), rfl, rfl⟩

/-- The mixed product is closed in the square and fails to be Lindelöf. -/
theorem not_lindelofSquare : ¬ LindelofSquare Space := by
  intro h
  have he : IsClosedEmbedding
      (Prod.map Sum.inl Sum.inr : side 0 × side 1 → Space × Space) :=
    IsClosedEmbedding.inl.prodMap IsClosedEmbedding.inr
  exact not_lindelof_product he.LindelofSpace

/-- An ω-Lindelöf space would have Lindelöf square. -/
theorem not_omegaLindelof : ¬ CoverGames.CountableSubcover .omega Space :=
  fun h ↦ not_lindelofSquare (LindelofSquare.of_omega h)

end TopologyByExample.SplitBernsteinStack

end
