/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Prod.Lex.Basic
public import TopologyByExample.Spaces.TinyBundle001
public import TopologyByExample.Spaces.TinyBundle014
public import TopologyByExample.Theorems.OrdinalCardinalities

/-!
# `TopologyByExample.Spaces.TinyBundle015`

Antichain bundle of 2 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.NovakCompactSets
section _Consolidated_001

/-!
# Compact subsets of Novak's space

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter
namespace TopologyByExample.NovakSpace
open NovakAccumulation NovakInvolution

/-- Every ambient closed subset contained in Novak's underlying set is finite. -/
theorem finite_of_closed_subset {K : Set (Ultrafilter ℕ)} (hK : IsClosed K)
    (hsub : K ⊆ underlying) : K.Finite := by
  classical
  by_contra hi
  have hI : K.Infinite := hi
  have hJ : (extension '' K).Infinite := hI.image extension_involutive.injective.injOn
  let f := hJ.natEmbedding
  let B : Set (Ultrafilter ℕ) := range (fun n ↦ (f n).val)
  have hB : B.Infinite := infinite_range_of_injective (Subtype.val_injective.comp f.injective)
  have hBJ : B ⊆ extension '' K := by rintro _ ⟨n, rfl⟩; exact (f n).property
  obtain ⟨p, hp, hpc, -⟩ := meets_accumulation ⟨B, countable_range _, hB⟩
  have hjc : IsClosed (extension '' K) := homeomorph.isClosedMap _ hK
  obtain ⟨q, hqK, hqp⟩ := (closure_minimal hBJ hjc) hpc
  have hq : q ∈ selected := by
    rcases hsub hqK with h | h
    · have hpp : p ∈ principals := hqp ▸ (extension_mem_principals_iff q).mpr h
      exact False.elim (disjoint_left.mp selected_disjoint_principals hp hpp)
    · exact h
  exact disjoint_left.mp selected_disjoint_image hp ⟨q, hq, hqp⟩

/-- Every compact subset of Novak's space is finite. -/
theorem finite_of_isCompact {K : Set Carrier} (hK : IsCompact K) : K.Finite := by
  have hf : (Subtype.val '' K : Set (Ultrafilter ℕ)).Finite :=
    finite_of_closed_subset (hK.image continuous_subtypeVal).isClosed
      (by rintro _ ⟨x, _, rfl⟩; exact x.property)
  exact hf.of_finite_image Subtype.val_injective.injOn

end TopologyByExample.NovakSpace
end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.SeparableLevelsRows
section _Consolidated_002

/-!
# Matrices indexed by countable ordinals

We need many countable binary matrices realizing every finite pattern, with two extra
features. Some have no two disjoint dense sets of rows. Also, rows across different matrices
are distinguished by columns arbitrarily far out. For this we specify two entries on each
of certain columns before maximizing the families.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Function TopologicalSpace

namespace TopologyByExample.SeparableLevels

/-- Countably many levels in each of the first uncountably many blocks. -/
abbrev Level := OmegaOne ×ₗ ℕ

/-- The level numbered `n` in block `a`. -/
def stage (a : OmegaOne) (n : ℕ) : Level := toLex (a, n)

/-- There is one ordinary matrix per level, and two further matrices in each block. -/
abbrev Tag := Level ⊕ (OmegaOne ⊕ OmegaOne)

/-- Ordinary rows at a level. -/
abbrev ordinary (l : Level) : Tag := .inl l

/-- Boundary rows at the initial level of a block. -/
abbrev initial (a : OmegaOne) : Tag := .inr (.inl a)

/-- Rows to be varied finitely at successive levels of a block. -/
abbrev samples (a : OmegaOne) : Tag := .inr (.inr a)

/-- A row label. -/
abbrev Key := Tag × ℕ

/-- Each level carries coordinates indexed by pairs of rows and a reserve of continuum
many further coordinates. -/
abbrev Coord := Level × (Key × Key ⊕ Set ℕ)

/-- Only the coordinates above the initial level matter for its boundary rows. -/
def active : Tag → Set Coord
  | .inr (.inl a) => {i | stage a 0 < i.1}
  | _ => univ

private theorem small_prod {α β : Type} (ha : #α ≤ 𝔠) (hb : #β ≤ 𝔠) : #(α × β) ≤ 𝔠 := by
  rw [mk_prod, lift_id, lift_id]
  exact (mul_le_mul' ha hb).trans_eq continuum_mul_self

private theorem small_sum {α β : Type} (ha : #α ≤ 𝔠) (hb : #β ≤ 𝔠) : #(α ⊕ β) ≤ 𝔠 := by
  rw [mk_sum, lift_id, lift_id]
  exact (add_le_add ha hb).trans_eq continuum_add_self

private theorem small_coord : #Coord ≤ 𝔠 := by
  have hω : #OmegaOne ≤ 𝔠 := OrdinalCardinalities.omegaOne.trans_le aleph_one_le_continuum
  have hn : #ℕ ≤ 𝔠 := mk_nat.trans_le aleph0_le_continuum
  have hl : #Level ≤ 𝔠 := by
    rw [Cardinal.mk_congr (ofLex : Level ≃ OmegaOne × ℕ)]
    exact small_prod hω hn
  have hk := small_prod (small_sum hl (small_sum hω hω)) hn
  exact small_prod hl (small_sum (small_prod hk hk) (by rw [mk_set, mk_nat, two_power_aleph0]))

private theorem exists_repetitions : ∃ d : Coord → Column,
    ∀ F : Set Coord, F.Finite → ∀ p : Coord → Bool, ∀ S : Set ℕ, S.Finite →
    ∃ n ∉ S, ∀ i ∈ F, d i n = p i := by
  obtain ⟨e⟩ : Nonempty (Coord ↪ ℕ → Bool) := (Cardinal.le_def _ _).mp (by
    rw [← power_def, mk_bool, mk_nat, two_power_aleph0]; exact small_coord)
  have : SeparableSpace (Coord → Bool) :=
    OpenProblems.Solutions.CompactAbelian.separableSpace_pi_of_injective e e.injective
  obtain ⟨u, hu⟩ := exists_dense_seq (Coord → Bool)
  let r := Nat.pairEquiv
  refine ⟨fun i n ↦ u (r.symm n).1 i, fun F hF p S hS ↦ ?_⟩
  obtain ⟨k, hk⟩ := hu.exists_mem_open (s := ⋂ i ∈ F, {x : Coord → Bool | x i = p i})
    (hF.isOpen_biInter fun i _ ↦ (isOpen_discrete {p i}).preimage
      (show Continuous (fun x : Coord → Bool ↦ x i) from continuous_apply i))
    ⟨p, mem_iInter₂.mpr fun _ _ ↦ rfl⟩
  obtain ⟨m, hm⟩ := (hS.image (fun n ↦ (r.symm n).2)).exists_notMem
  refine ⟨r (k, m), fun h ↦ hm ⟨_, h, by simp⟩, fun i hi ↦ ?_⟩
  simpa using (show u k i = p i from mem_iInter₂.mp hk i hi)

private def mark (d : Coord → Column) (t : Tag) (i : Coord) (n : ℕ) : Bool := by
  classical
  exact match i.2 with
  | .inl (p, q) => if (t, n) = p then true else if (t, n) = q then false else d i n
  | .inr _ => d i n

private def edits (i : Coord) : Set ℕ :=
  match i.2 with
  | .inl (p, q) => {p.2, q.2}
  | .inr _ => ∅

private def reserve (t : Tag) : Set Coord :=
  {i | i ∈ active t ∧ ∃ s, i.2 = Sum.inr s}

private theorem reserve_large (t : Tag) : 𝔠 ≤ #(reserve t) := by
  obtain ⟨l, hl⟩ : ∃ l : Level, ∀ s : Set ℕ, (l, Sum.inr s) ∈ active t := by
    rcases t with _ | a | a
    · exact ⟨⊥, fun _ ↦ trivial⟩
    · exact ⟨stage a 1, fun _ ↦ Prod.Lex.right _ zero_lt_one⟩
    · exact ⟨⊥, fun _ ↦ trivial⟩
  let e : Set ℕ → reserve t := fun s ↦ ⟨(l, Sum.inr s), hl s, s, rfl⟩
  have he : Injective e := fun _ _ h ↦ Sum.inr.inj (congrArg (fun i ↦ i.val.2) h)
  simpa [mk_set, mk_nat] using Cardinal.mk_le_of_injective he

/-- A family of matrices distinguishing their rows, with no disjoint dense sets of rows. -/
structure Matrices where
  /-- The matrix for each tag. -/
  row : Tag → Coord → Column
  /-- All finite patterns on active coordinates occur. -/
  fills (t) : Fills (row t) (active t) univ
  /-- Two sets of rows realizing all finite patterns intersect. -/
  meet (t s u) : Fills (row t) (active t) s → Fills (row t) (active t) u → (s ∩ u).Nonempty
  /-- The reserved markers set a bit on a specified row. -/
  pos (k j : Key) (l : Level) : (l, Sum.inl (k, j)) ∈ active k.1 →
    row k.1 (l, Sum.inl (k, j)) k.2 = true
  /-- The same marker clears the bit on a different row. -/
  neg (k j : Key) (l : Level) : j ≠ k → (l, Sum.inl (k, j)) ∈ active j.1 →
    row j.1 (l, Sum.inl (k, j)) j.2 = false

/-- Independent matrices can be maximized with the pair markers intact. -/
theorem exists_matrices : Nonempty Matrices := by
  classical
  obtain ⟨d, hd⟩ := exists_repetitions
  have hf (t : Tag) : Fills (mark d t) (active t) univ := by
    intro F hF _ p
    have hfin (i : Coord) : (edits i).Finite := by
      unfold edits
      split <;> simp
    obtain ⟨n, hn, hnp⟩ := hd _ hF p _ (hF.biUnion fun i _ ↦ hfin i)
    refine ⟨n, trivial, fun i hi ↦ ?_⟩
    have hne : n ∉ edits i := fun h ↦ hn (mem_iUnion₂.mpr ⟨i, hi, h⟩)
    rw [← hnp i hi]
    rcases i with ⟨l, ⟨a, b⟩ | s⟩
    · simp only [edits, mem_insert_iff, mem_singleton_iff, not_or] at hne
      simp [mark, show (t, n) ≠ a from fun h ↦ hne.1 (congrArg Prod.snd h),
        show (t, n) ≠ b from fun h ↦ hne.2 (congrArg Prod.snd h)]
    rfl
  choose g hg he hm using fun t ↦
    reassign (B := reserve t) (hf t) (fun _ hi ↦ hi.1) (reserve_large t)
  refine ⟨g, hg, hm, ?_, ?_⟩
  · intro k j l h
    rw [he _ _ ⟨h, by simp [reserve]⟩]
    simp [mark]
  intro k j l hne h
  rw [he _ _ ⟨h, by simp [reserve]⟩]
  simp [mark, hne]

/-- Fix such a family. -/
def table : Matrices := Classical.choice exists_matrices

end TopologyByExample.SeparableLevels
end

end _Consolidated_002
