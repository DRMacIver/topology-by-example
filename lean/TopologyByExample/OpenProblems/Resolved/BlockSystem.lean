/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.TinyBundle006

/-!
# Finite blocks of nodes of the linked matrix

The nodes of Kunen's independent linked matrix (`LinkedMatrix.Node`) lie in finite levels. A
*block* of level `l` and size `m ≤ l` is a sequence of `m` nodes of level `l`. The points of all
blocks form a countable infinite set, which is identified with `ℕ`. The linked matrix is lifted to
this set of points: a point lies in an entry when its node does. The lifted matrix still has finite
excess intersections, and every finite list of finite patterns is realized inside one block, at
every large level and for every large size.

The linked matrix and the notion of an OK point are due to K. Kunen.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Cardinal

namespace TopologyByExample.BlockSystem

open LinkedMatrix LinkedFilters

/-- The nodes of level `l`. -/
abbrev LevelNode (l : ℕ) : Type := (Fin l → Bool) → Finset (Fin l → Bool)

/-- The blocks: a level `l`, a size `m ≤ l` and `m` nodes of level `l`. -/
abbrev Block : Type := Σ l : ℕ, Σ m : Fin (l + 1), Fin m.val → LevelNode l

/-- The size of a block. -/
def size (i : Block) : ℕ := i.2.1.val

/-- The points of all blocks. -/
abbrev Point : Type := Σ i : Block, Fin i.2.1.val

/-- There are infinitely many points. -/
instance : Infinite Point := Infinite.of_injective
  (fun k : ℕ ↦ (⟨⟨k + 1, ⟨1, by omega⟩, fun _ _ ↦ ∅⟩, ⟨0, by simp⟩⟩ : Point))
  (fun a b h ↦ by
    have := congrArg (fun p : Point ↦ p.1.1) h
    simpa using this)

/-- An identification of `ℕ` with the set of points. -/
def pointEquiv : ℕ ≃ Point :=
  Classical.choice (Cardinal.eq.mp (Cardinal.mk_nat.trans (Cardinal.mk_eq_aleph0 Point).symm))

/-- The block of a point. -/
def blk (p : ℕ) : Block := (pointEquiv p).1

/-- The node of a point. -/
def nod (p : ℕ) : Node := ⟨(pointEquiv p).1.1, (pointEquiv p).1.2.2 (pointEquiv p).2⟩

/-- The level of the node of a point is the level of its block. -/
theorem nod_fst (p : ℕ) : (nod p).1 = (blk p).1 := rfl

/-- Finitely many points lie below a given level. -/
theorem finite_level (K : ℕ) : {p : ℕ | (blk p).1 < K}.Finite := by
  let T := Σ l : Fin K, Σ i : (Σ m : Fin (l.val + 1), Fin m.val → LevelNode l.val), Fin i.1.val
  let f : T → ℕ := fun t ↦ pointEquiv.symm ⟨⟨t.1.val, t.2.1⟩, t.2.2⟩
  apply (finite_range f).subset
  intro p hp
  refine ⟨⟨⟨(pointEquiv p).1.1, hp⟩, (pointEquiv p).1.2, (pointEquiv p).2⟩, ?_⟩
  exact pointEquiv.symm_apply_apply p

/-- Each block has finitely many points. -/
theorem finite_block (i : Block) : {p : ℕ | blk p = i}.Finite :=
  (finite_level (i.1 + 1)).subset fun p hp ↦ by
    have : blk p = i := hp
    simp [this]

/-- A block has at most as many points as its size. -/
theorem ncard_block_le (i : Block) : {p : ℕ | blk p = i}.ncard ≤ size i := by
  have hsub : {p : ℕ | blk p = i} ⊆
      (fun j : Fin i.2.1.val ↦ pointEquiv.symm ⟨i, j⟩) '' univ := by
    rintro p rfl
    exact ⟨(pointEquiv p).2, mem_univ _, pointEquiv.symm_apply_apply p⟩
  refine (ncard_le_ncard hsub (toFinite _)).trans ((ncard_image_le finite_univ).trans ?_)
  simp [ncard_univ, size]

/-- Every sequence of `m ≤ l` nodes of level `l` is a block. -/
theorem exists_block {l m : ℕ} (hm : m ≤ l) (s : Fin m → LevelNode l) :
    ∃ i : Block, i.1 = l ∧ size i = m ∧ ∃ g : Fin m → ℕ, Function.Injective g ∧
      ∀ j, blk (g j) = i ∧ nod (g j) = ⟨l, s j⟩ := by
  let i : Block := ⟨l, ⟨m, by omega⟩, s⟩
  refine ⟨i, rfl, rfl, fun j ↦ pointEquiv.symm ⟨i, j⟩, fun a b h ↦ ?_, fun j ↦ ⟨?_, ?_⟩⟩
  · have h' := pointEquiv.symm.injective h
    simpa using h'
  · simp [blk]
  · simp only [nod]
    rw [pointEquiv.apply_symm_apply]

/-- The lifted matrix entry. -/
def ent (x y : Index) (n : ℕ) : Set ℕ := nod ⁻¹' entry x y n

/-- Lifted entries increase with the degree. -/
theorem ent_mono (x y : Index) : Monotone (ent x y) :=
  fun _ _ h ↦ preimage_mono (entry_mono x y h)

/-- Finitely many nodes carry only finitely many points. -/
theorem finite_preimage {N : Set Node} (hN : N.Finite) : (nod ⁻¹' N).Finite := by
  obtain ⟨K, hK⟩ := (hN.image Sigma.fst).bddAbove
  apply (finite_level (K + 1)).subset
  intro p hp
  exact Nat.lt_succ_of_le (hK ⟨nod p, hp, rfl⟩)

/-- The lifted matrix has finite excess intersections. -/
theorem finite_excess (y : Index) (n : ℕ) (E : Finset Index) (hE : E.card = n + 1) :
    (⋂ x ∈ E, ent x y n).Finite := by
  apply (finite_preimage (finite_excess_intersection y n E hE)).subset
  intro p hp
  simpa [ent] using hp

/-- Finitely many patterns are realized at once in one block of any given large level. -/
theorem exists_rich_block (r : ℕ) (σ : Fin r → Pattern Index) :
    ∃ K, ∀ l ≥ K, ∃ i : Block, i.1 = l ∧ size i = r ∧ ∃ g : Fin r → ℕ, Function.Injective g ∧
      ∀ j, blk (g j) = i ∧ g j ∈ (σ j).realization ent := by
  choose K hK using fun j ↦ realizes_finite_pattern (σ j).columns (σ j).rows (σ j).degree
    (σ j).admissible
  refine ⟨max r (Finset.univ.sup K), fun l hl ↦ ?_⟩
  have hl' (j : Fin r) : K j ≤ l :=
    (Finset.le_sup (Finset.mem_univ j)).trans ((le_max_right _ _).trans hl)
  choose z hz hz' using fun j ↦ hK j l (hl' j)
  have hs (j : Fin r) : ∃ t : LevelNode l, z j = ⟨l, t⟩ := by
    have key : ∀ w : Node, w.1 = l → ∃ t : LevelNode l, w = ⟨l, t⟩ := by
      rintro ⟨a, t⟩ rfl
      exact ⟨t, rfl⟩
    exact key (z j) (hz j)
  choose s hs using hs
  obtain ⟨i, hi, hir, g, hg, hgi⟩ := exists_block ((le_max_left _ _).trans hl) s
  refine ⟨i, hi, hir, g, hg, fun j ↦ ⟨(hgi j).1, ?_⟩⟩
  intro y hy x hx
  change nod (g j) ∈ entry x y _
  rw [(hgi j).2, ← hs j]
  exact hz' j y hy x hx

end TopologyByExample.BlockSystem

end
