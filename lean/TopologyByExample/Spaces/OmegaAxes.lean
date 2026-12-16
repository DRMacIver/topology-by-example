/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.SetTheory.Cardinal.Continuum
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.BlockChain
public import TopologyByExample.Theorems.BooleanAxes

/-!
# Boolean incidence axes indexed by the countable ordinals

Assign distinct binary sequences to the directions below ω₁. Restricting
the allowed coordinates to an initial segment gives a countable subgroup.
All countable subsets lie in such a subgroup since the union of their
supports is countable and therefore bounded in ω₁.

In a coset, the coordinates past the bound are fixed. A coordinate line
therefore lies in the coset or meets it in at most one point. The same
conclusion holds for each incidence block on that line.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.Spaces.Incidence.Axes

/-- A family of distinct Boolean axes indexed by any nonempty set of binary codes. -/
def reindex {I : Type} [Nonempty I] (e : I ↪ (ℕ → Bool)) : BlockData (GroupOf (family ∘ e)) where
  blocks := blocks (family ∘ e)
  nonempty := ⟨_, 1, Classical.arbitrary I, 1, rfl⟩
  inf _ := block_infinite
  count _ := block_countable
  inter _ hb _ hc := distinct_finite hb hc
  left g _ := left_block g
  rigid := translations _ fun i j f ↦ e.injective (family_distinct (e i) (e j) f)

namespace Omega

open Cardinal in
/-- The continuum is at least ℵ₁, so there are enough distinct codes. -/
def code : OmegaOne ↪ (ℕ → Bool) := by
  refine Classical.choice ((le_def _ _).mp ?_)
  change #(Ordinal.omega 1).ToType ≤ #(ℕ → Bool)
  rw [mk_toType, Ordinal.card_omega, mk_arrow, mk_nat, mk_bool, lift_id, lift_id]
  exact aleph_one_le_continuum

/-- The direct sum of the Boolean groups on the chosen axes. -/
abbrev G := GroupOf (family ∘ code)

/-- The incidence blocks for these directions. -/
def data : BlockData G := reindex code

/-- There is one independent coordinate for each countable ordinal. -/
theorem uncountable : Uncountable G := inferInstance

/-- Each element of this group is its own inverse. -/
theorem inv (g : G) : g⁻¹ = g :=
  Subtype.ext (funext fun i ↦ neg_two (g.val i))

/-- All elements commute. -/
theorem comm (g h : G) : g * h = h * g := by
  rw [← inv (g * h), mul_inv_rev, inv, inv]

/-- The subgroup supported on coordinates at most i. -/
def H (i : OmegaOne) : Subgroup G where
  carrier := {x | ∀ j, i < j → x.val j = 1}
  one_mem' := by intro _ _; rfl
  mul_mem' := by
    intro x y hx hy j hj
    change x.val j * y.val j = 1
    rw [hx j hj, hy j hj, one_mul]
  inv_mem' := by
    intro x hx
    rwa [inv]

/-- Initial segments give nested subgroups. -/
theorem mono : Monotone H :=
  fun _ _ h _ hx j hj ↦ hx j (h.trans_lt hj)

/-- A countable list of possible coordinate-value pairs suffices to record
each element of a fixed initial subgroup by a finite graph. -/
theorem count (i : OmegaOne) : (H i : Set G).Countable := by
  let graph (x : G) := {p : OmegaOne × V 2 | x.val p.1 ≠ 1 ∧ x.val p.1 = p.2}
  have read {x y : G} (h : graph x = graph y) (j : OmegaOne) (hj : x.val j ≠ 1) :
      y.val j = x.val j := by
    have hm : (j, x.val j) ∈ graph x := ⟨hj, rfl⟩
    rw [h] at hm
    exact hm.2
  have hinj : Injective graph := by
    intro x y h
    apply Subtype.ext
    funext j
    by_cases hx : x.val j = 1
    · by_cases hy : y.val j = 1
      · exact hx.trans hy.symm
      exact read h.symm j hy
    exact (read h j hx).symm
  have : Countable (V 2) := inferInstanceAs (Countable ((family (code i)).G))
  have hc := (OmegaOne.countable_Iic i).prod (countable_univ (α := V 2))
  apply ((countable_ofPred_finite_subset hc).preimage hinj).mono
  intro x hx
  constructor
  · have hf : {j | x.val j ≠ 1}.Finite := x.property
    exact (hf.image fun j ↦ ((j, x.val j) : OmegaOne × V 2)).subset fun p hp ↦
      ⟨p.1, hp.1, Prod.ext rfl hp.2⟩
  exact fun p hp ↦ ⟨le_of_not_gt (fun h ↦ hp.1 (hx _ h)), trivial⟩

/-- The union of countably many finite supports is bounded in ω₁. -/
theorem cover (A : Set G) (ha : A.Countable) : ∃ i, A ⊆ (H i : Set G) := by
  have hc : (⋃ x ∈ A, {j | x.val j ≠ 1}).Countable :=
    ha.biUnion fun x _ ↦ (show {j | x.val j ≠ 1}.Finite from x.property).countable
  obtain ⟨i, hi⟩ := OmegaOne.bddAbove_of_countable hc
  refine ⟨i, fun x hx j hj ↦ ?_⟩
  by_contra hn
  exact hj.not_ge (hi (mem_iUnion₂.mpr ⟨x, hx, hn⟩))

private theorem coset {i : OmegaOne} {g x : G} :
    g⁻¹ * x ∈ H i ↔ ∀ j, i < j → g.val j = x.val j :=
  forall_congr' fun _ ↦ forall_congr' fun _ ↦ inv_mul_eq_one

/-- Membership in a coset fixes precisely the coordinates above the bound. -/
theorem trace (i : OmegaOne) (g : G) (B : Set G) (hb : B ∈ data.blocks) :
    (B ∩ {x | g⁻¹ * x ∈ H i}).Subsingleton ∨ B ⊆ {x | g⁻¹ * x ∈ H i} := by
  obtain ⟨x, j, a, rfl⟩ := hb
  let L := lineMap (M := family ∘ code) x j
  have sub := image_subset_range L (block ((family ∘ code) j).S a)
  by_cases hij : i < j
  · left
    intro y hy z hz
    apply Subtype.ext
    funext k
    by_cases hkj : k = j
    · subst k
      exact (coset.mp hy.2 j hij).symm.trans (coset.mp hz.2 j hij)
    exact (line_coord (sub hy.1) hkj).trans (line_coord (sub hz.1) hkj).symm
  by_cases h : ∃ y ∈ range L, g⁻¹ * y ∈ H i
  · obtain ⟨y, hy, hc⟩ := h
    right
    intro z hz
    apply coset.mpr
    intro k hk
    have hkj : k ≠ j := fun he ↦ hij (he ▸ hk)
    exact (coset.mp hc k hk).trans ((line_coord hy hkj).trans (line_coord (sub hz) hkj).symm)
  exact Or.inl fun y hy ↦ (h ⟨y, sub hy.1, hy.2⟩).elim

/-- The initial subgroups and their interaction with the incidence blocks. -/
def chain : BlockChain data OmegaOne where
  H := H
  mono := mono
  count := count
  cover := cover
  trace := trace

end Omega

end TopologyByExample.Spaces.Incidence.Axes
