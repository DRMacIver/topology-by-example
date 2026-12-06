/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Engelking.Glossary.Ch6
import Engelking.Ch1.Part1
import Engelking.Ch1.Part2
import Engelking.Ch2.Part1
import Engelking.Ch2.Part2
import Engelking.Ch2.Part3
import Engelking.Ch3.Part1
import Engelking.Ch3.Part2
import Engelking.Ch3.Part3
import Engelking.Ch3.Part4
import Engelking.Ch3.Part5
import Engelking.Ch3.Part6
import Engelking.Ch3.Part7
import Engelking.Ch4.Part3
import Engelking.Ch5.Part1
import Engelking.Ch5.Part2
import Engelking.Ch5.Part3
import Engelking.Ch6.Part1

/-!
# `Engelking.Ch6.Part2` (part 2 of 2)

This module consolidates 22 items of the library, each in its own section, in dependency order:

* `Engelking.Ch6.S6_1.I6_1_14`
* `Engelking.Ch6.S6_1.I6_1_17`
* `Engelking.Ch6.S6_1.I6_1_6`
* `Engelking.Ch6.S6_1.I6_1_D_continuum_facts`
* `Engelking.Ch6.S6_2.I6_2_10`
* `Engelking.Ch6.S6_2.I6_2_12`
* `Engelking.Ch6.S6_2.I6_2_16`
* `Engelking.Ch6.S6_2.I6_2_17`
* `Engelking.Ch6.S6_2.I6_2_18`
* `Engelking.Ch6.S6_2.I6_2_20`
* `Engelking.Ch6.S6_2.I6_2_22`
* `Engelking.Ch6.S6_2.I6_2_27`
* `Engelking.Ch6.S6_2.I6_2_28`
* `Engelking.Ch6.S6_2.I6_2_29`
* `Engelking.Ch6.S6_2.I6_2_3`
* `Engelking.Ch6.S6_2.I6_2_31`
* `Engelking.Ch6.S6_2.I6_2_8`
* `Engelking.Ch6.S6_2.I6_2_D_counterparts_6_2_12`
* `Engelking.Ch6.S6_2.I6_2_D_ext_disc_limit`
* `Engelking.Ch6.S6_2.I6_2_D_nonperfect_factorization`
* `Engelking.Ch6.S6_2.I6_2_D_observe_Z_shared_properties`
* `Engelking.Ch6.S6_2.I6_2_D_quotient_not_preserved`

The items collected here come from the raw import described in `lean/Textbooks/Engelking/manifest.yaml`. This
file was assembled by `tools/consolidate_textbook.py`, a generator written by Claude (Anthropic's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

section I6_1_14

open Set Topology
namespace Engelking

universe u

/-- Engelking 6.1.14. For a Tychonoff space `X`, the Čech–Stone compactification `βX` is connected
if and only if `X` is connected. -/
theorem preconnectedSpace_betaCompactification_iff {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X) :
    PreconnectedSpace (betaCompactification X hX) ↔ PreconnectedSpace X := by
  constructor
  · -- If `βX` is connected, every clopen `U ⊆ X` has clopen closure in `βX` (3.6.5), which must be
    -- empty or everything; pulling back along the embedding recovers `U`.
    intro hβ
    rw [preconnectedSpace_iff_clopen]
    intro U hU
    have hK := isClopen_closure_image_betaCompactification_of_isClopen hX U hU
    have hU_eq : U = (betaCompactification X hX).c ⁻¹' closure ((betaCompactification X hX).c '' U) := by
      have h := (betaCompactification X hX).isEmbedding.closure_eq_preimage_closure_image (s := U)
      rwa [hU.isClosed.closure_eq] at h
    rcases preconnectedSpace_iff_clopen.mp hβ _ hK with h | h
    · left
      rw [hU_eq, h, preimage_empty]
    · right
      rw [hU_eq, h, preimage_univ]
  · -- If `X` is connected, its image in `βX` is a connected dense subspace, so `βX` is connected
    -- by 6.1.12.
    intro hX'
    have hcont : Continuous (betaCompactification X hX).c :=
      (betaCompactification X hX).isEmbedding.continuous
    have hdense : Dense (range (betaCompactification X hX).c) :=
      (betaCompactification X hX).dense
    exact preconnectedSpace_of_isPreconnected_dense _ (isPreconnected_range hcont) hdense

end Engelking

end I6_1_14

section I6_1_17

open Set Topology
namespace Engelking

-- LOCAL DEF (helper for the bonding maps): for `j ≤ i`, the piece `X_i` lies in `X_j`. The statement
-- is the claim `example617Piece_subset` below; it is proved here because the bonding maps need it as data.
/-- Engelking 6.1.17. Auxiliary: for `j ≤ i`, the piece `X_i` is contained in `X_j`. -/
theorem example617Piece_anti_aux {i j : ℕ+} (h : j ≤ i) :
    example617Piece i ⊆ example617Piece j := by
  rintro p ⟨hX, h1, h2⟩
  have hji : (j : ℝ) ≤ (i : ℝ) := by exact_mod_cast h
  have hjpos : (0 : ℝ) < (j : ℝ) := by exact_mod_cast j.pos
  have hle : 1 / (i : ℝ) ≤ 1 / (j : ℝ) := one_div_le_one_div_of_le hjpos hji
  refine ⟨hX, ?_, ?_⟩
  · linarith
  · linarith

-- LOCAL DEF (helper): the point `(0, 1/i)` lies in `X_i`; used as the value of the bonding maps when `ρ ≰ σ`.
/-- Engelking 6.1.17. Auxiliary: the point `(0, 1/i)` belongs to `X_i`. -/
theorem example617_pt_mem (i : ℕ+) : ((0 : ℝ), 1 / (i : ℝ)) ∈ example617Piece i := by
  have hpos : (0 : ℝ) < 1 / (i : ℝ) := by positivity
  refine ⟨fun h => hpos.ne' h.1, ?_, ?_⟩
  · show |(0 : ℝ)| ≤ 1 + 1 / (i : ℝ)
    rw [abs_zero]
    linarith
  · show |1 / (i : ℝ)| ≤ 1 / (i : ℝ)
    rw [abs_of_pos hpos]

-- LOCAL DEF: the bonding maps `π^σ_ρ` of the inverse sequence of 6.1.17. For `ρ ≤ σ` this is the inclusion
-- `X_σ ⊆ X_ρ`. For `ρ ≰ σ` the book puts no condition on the value, so a fixed point of `X_ρ` is used.
noncomputable def example617Bond (σ ρ : ℕ+) :
    ↥(example617Piece σ) → ↥(example617Piece ρ) :=
  if h : ρ ≤ σ then fun x => ⟨x.1, example617Piece_anti_aux h x.2⟩
  else fun _ => ⟨((0 : ℝ), 1 / (ρ : ℝ)), example617_pt_mem ρ⟩

theorem example617Bond_val {σ ρ : ℕ+} (h : ρ ≤ σ) (x : ↥(example617Piece σ)) :
    (example617Bond σ ρ x).1 = x.1 := by
  simp [example617Bond, h]

-- LOCAL DEF: the inverse sequence `{X_i, π^i_j}` of 6.1.17, with `X_i` the subspace `example617Piece i` of ℝ².
noncomputable def example617Sequence :
    InverseSequence (fun i : ℕ+ => ↥(example617Piece i)) where
  bond := example617Bond
  continuous_bond := fun σ ρ h => by
    have hfun : example617Bond σ ρ = fun x => ⟨x.1, example617Piece_anti_aux h x.2⟩ := by
      funext x
      simp [example617Bond, h]
    rw [hfun]
    exact continuous_subtypeVal.subtype_mk _
  bond_comp := fun σ ρ τ hτρ hρσ => by
    funext x
    apply Subtype.ext
    rw [Function.comp_apply, example617Bond_val hτρ, example617Bond_val hρσ,
      example617Bond_val (hτρ.trans hρσ)]
  bond_self := fun σ => by
    funext x
    apply Subtype.ext
    exact example617Bond_val le_rfl x
  directed := pnat_directed

-- Helper: a real number bounded above by every `1/i` (`i ∈ ℕ+`) is at most `0`.
private lemma pnat_inv_le_zero {c : ℝ} (h : ∀ i : ℕ+, c ≤ 1 / (i : ℝ)) : c ≤ 0 := by
  by_contra hneg
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (not_le.1 hneg)
  have h2 := h ⟨n + 1, Nat.succ_pos n⟩
  simp only [PNat.mk_coe, Nat.cast_add, Nat.cast_one] at h2
  linarith

-- Helper: a point `(a, 0)` with `|a| ≤ 1` outside the open interval `(-1, 1)` lies in every `X_i`.
private lemma pt_mem_piece_of_abs {a : ℝ} (ha : |a| ≤ 1) (hnot : ¬ (-1 < a ∧ a < 1)) (i : ℕ+) :
    ((a : ℝ), (0 : ℝ)) ∈ example617Piece i := by
  refine ⟨fun h => hnot ⟨h.2.1, h.2.2⟩, ?_, ?_⟩
  · show |a| ≤ 1 + 1 / (i : ℝ)
    have : (0 : ℝ) ≤ 1 / (i : ℝ) := by positivity
    linarith
  · show |(0 : ℝ)| ≤ 1 / (i : ℝ)
    rw [abs_zero]
    positivity

-- Helper: a point lying in every `X_i` is one of `x₁ = (-1,0)` and `x₂ = (1,0)`.
private lemma eq_of_forall_piece (v : ℝ × ℝ) (h : ∀ i : ℕ+, v ∈ example617Piece i) :
    v = ((-1 : ℝ), (0 : ℝ)) ∨ v = ((1 : ℝ), (0 : ℝ)) := by
  have hv2 : v.2 = 0 := by
    have : |v.2| ≤ 0 := pnat_inv_le_zero (fun i => (h i).2.2)
    exact abs_nonpos_iff.1 this
  have hv1 : |v.1| ≤ 1 := by
    have : |v.1| - 1 ≤ 0 := pnat_inv_le_zero (fun i => by linarith [(h i).2.1])
    linarith
  have hnot : ¬ (-1 < v.1 ∧ v.1 < 1) := fun hh => (h 1).1 ⟨hv2, hh.1, hh.2⟩
  obtain ⟨hl, hr⟩ := abs_le.1 hv1
  by_cases hm : v.1 = -1
  · exact Or.inl (Prod.ext hm hv2)
  · by_cases hp : v.1 = 1
    · exact Or.inr (Prod.ext hp hv2)
    · exact absurd ⟨lt_of_le_of_ne hl (Ne.symm hm), lt_of_le_of_ne hr hp⟩ hnot

-- Helper: the constant thread with value `v`, for a point `v` lying in every `X_i`.
private def constThread (v : ℝ × ℝ) (hv : ∀ i : ℕ+, v ∈ example617Piece i) :
    InverseSystem.Limit example617Sequence :=
  ⟨fun i => ⟨v, hv i⟩, fun _ _ h => Subtype.ext (example617Bond_val h _)⟩

-- Helper: the sets used to decompose `X_a = example617Piece` (with `a = 1/i`) into four convex rectangles.
private def pU (a : ℝ) : Set (ℝ × ℝ) := Icc (-(1 + a)) (1 + a) ×ˢ Ioc 0 a
private def pD (a : ℝ) : Set (ℝ × ℝ) := Icc (-(1 + a)) (1 + a) ×ˢ Ico (-a) 0
private def pR (a : ℝ) : Set (ℝ × ℝ) := Icc 1 (1 + a) ×ˢ Icc (-a) a
private def pL (a : ℝ) : Set (ℝ × ℝ) := Icc (-(1 + a)) (-1) ×ˢ Icc (-a) a

private lemma mem_pU {a x y : ℝ} (hx1 : -(1 + a) ≤ x) (hx2 : x ≤ 1 + a) (hy1 : 0 < y) (hy2 : y ≤ a) :
    (x, y) ∈ pU a :=
  Set.mk_mem_prod (Set.mem_Icc.2 ⟨hx1, hx2⟩) (Set.mem_Ioc.2 ⟨hy1, hy2⟩)

private lemma mem_pD {a x y : ℝ} (hx1 : -(1 + a) ≤ x) (hx2 : x ≤ 1 + a) (hy1 : -a ≤ y) (hy2 : y < 0) :
    (x, y) ∈ pD a :=
  Set.mk_mem_prod (Set.mem_Icc.2 ⟨hx1, hx2⟩) (Set.mem_Ico.2 ⟨hy1, hy2⟩)

private lemma mem_pR {a x y : ℝ} (hx1 : 1 ≤ x) (hx2 : x ≤ 1 + a) (hy1 : -a ≤ y) (hy2 : y ≤ a) :
    (x, y) ∈ pR a :=
  Set.mk_mem_prod (Set.mem_Icc.2 ⟨hx1, hx2⟩) (Set.mem_Icc.2 ⟨hy1, hy2⟩)

private lemma mem_pL {a x y : ℝ} (hx1 : -(1 + a) ≤ x) (hx2 : x ≤ -1) (hy1 : -a ≤ y) (hy2 : y ≤ a) :
    (x, y) ∈ pL a :=
  Set.mk_mem_prod (Set.mem_Icc.2 ⟨hx1, hx2⟩) (Set.mem_Icc.2 ⟨hy1, hy2⟩)

private lemma pU_convex (a : ℝ) : Convex ℝ (pU a) := (convex_Icc _ _).prod (convex_Ioc _ _)
private lemma pD_convex (a : ℝ) : Convex ℝ (pD a) := (convex_Icc _ _).prod (convex_Ico _ _)
private lemma pR_convex (a : ℝ) : Convex ℝ (pR a) := (convex_Icc _ _).prod (convex_Icc _ _)
private lemma pL_convex (a : ℝ) : Convex ℝ (pL a) := (convex_Icc _ _).prod (convex_Icc _ _)

-- Helper: the piece `X_i` (for `a = 1/i > 0`) is the union of the four rectangles.
private lemma piece_eq (a : ℝ) (ha : 0 < a) :
    example617Set ∩ {p : ℝ × ℝ | |p.1| ≤ 1 + a ∧ |p.2| ≤ a} = ((pU a ∪ pR a) ∪ pL a) ∪ pD a := by
  ext ⟨x, y⟩
  constructor
  · rintro ⟨hne, hx, hy⟩
    rw [abs_le] at hx hy
    obtain ⟨hx1, hx2⟩ := hx
    obtain ⟨hy1, hy2⟩ := hy
    rcases lt_trichotomy y 0 with hy0 | hy0 | hy0
    · exact Or.inr (mem_pD hx1 hx2 hy1 hy0)
    · subst hy0
      by_cases hx' : 1 ≤ x
      · exact Or.inl (Or.inl (Or.inr (mem_pR hx' hx2 hy1 hy2)))
      · have hxl : x ≤ -1 := by
          by_contra hc
          exact hne ⟨rfl, not_le.1 hc, not_le.1 hx'⟩
        exact Or.inl (Or.inr (mem_pL hx1 hxl hy1 hy2))
    · exact Or.inl (Or.inl (Or.inl (mem_pU hx1 hx2 hy0 hy2)))
  · rintro (((h | h) | h) | h)
    · obtain ⟨⟨h1, h2⟩, h3, h4⟩ := h
      exact ⟨fun hh => h3.ne' hh.1, abs_le.2 ⟨by linarith, by linarith⟩, abs_le.2 ⟨by linarith, by linarith⟩⟩
    · obtain ⟨⟨h1, h2⟩, h3, h4⟩ := h
      exact ⟨fun hh => by have := hh.2.2; linarith, abs_le.2 ⟨by linarith, by linarith⟩, abs_le.2 ⟨by linarith, by linarith⟩⟩
    · obtain ⟨⟨h1, h2⟩, h3, h4⟩ := h
      exact ⟨fun hh => by have := hh.2.1; linarith, abs_le.2 ⟨by linarith, by linarith⟩, abs_le.2 ⟨by linarith, by linarith⟩⟩
    · obtain ⟨⟨h1, h2⟩, h3, h4⟩ := h
      exact ⟨fun hh => h4.ne hh.1, abs_le.2 ⟨by linarith, by linarith⟩, abs_le.2 ⟨by linarith, by linarith⟩⟩

-- Helper: the union of the four rectangles is connected.
private lemma pieces_preconnected (a : ℝ) (ha : 0 < a) :
    IsPreconnected ((pU a ∪ pR a) ∪ pL a ∪ pD a) := by
  have hUR : IsPreconnected (pU a ∪ pR a) :=
    IsPreconnected.union' ⟨(1, a / 2), mem_pU (by linarith) (by linarith) (by linarith) (by linarith),
      mem_pR (by linarith) (by linarith) (by linarith) (by linarith)⟩
      (pU_convex a).isPreconnected (pR_convex a).isPreconnected
  have hURL : IsPreconnected ((pU a ∪ pR a) ∪ pL a) :=
    IsPreconnected.union' ⟨(-1, a / 2), Or.inl (mem_pU (by linarith) (by linarith) (by linarith) (by linarith)),
      mem_pL (by linarith) (by linarith) (by linarith) (by linarith)⟩
      hUR (pL_convex a).isPreconnected
  exact IsPreconnected.union' ⟨(1, -a / 2), Or.inl (Or.inr
      (mem_pR (by linarith) (by linarith) (by linarith) (by linarith))),
    mem_pD (by linarith) (by linarith) (by linarith) (by linarith)⟩
    hURL (pD_convex a).isPreconnected

/-- Engelking 6.1.17. Each space `X_i` is connected. -/
theorem example617Piece_preconnectedSpace (i : ℕ+) :
    PreconnectedSpace ↥(example617Piece i) := by
  rw [← isPreconnected_iff_preconnectedSpace]
  have ha : (0 : ℝ) < 1 / (i : ℝ) := by positivity
  unfold example617Piece
  rw [piece_eq (1 / (i : ℝ)) ha]
  exact pieces_preconnected _ ha

/-- Engelking 6.1.17. For `j ≤ i`, `X_i` is contained in `X_j`. -/
theorem example617Piece_subset {i j : ℕ+} (h : j ≤ i) :
    example617Piece i ⊆ example617Piece j :=
  example617Piece_anti_aux h

/-- Engelking 6.1.17. For `j ≤ i`, the bonding map `π^i_j` of the inverse sequence is a topological
embedding of `X_i` in `X_j`. -/
theorem example617Sequence_bond_isEmbedding {i j : ℕ+} (h : j ≤ i) :
    IsEmbedding (example617Sequence.bond i j) := by
  have hfun : example617Sequence.bond i j = Set.inclusion (example617Piece_anti_aux h) := by
    funext x
    exact Subtype.ext (example617Bond_val h x)
  rw [hfun]
  exact subspaceInclusion_isEmbedding _

/-- Engelking 6.1.17. For `j ≤ i`, the bonding map `π^i_j` is the inclusion of `X_i` in `X_j`. -/
theorem example617Sequence_bond_apply {i j : ℕ+} (h : j ≤ i) (x : ↥(example617Piece i)) :
    (example617Sequence.bond i j x).1 = x.1 :=
  example617Bond_val h x

/-- Engelking 6.1.17. Every thread of the inverse sequence is constant, with value `(-1, 0)` (the point `x₁`)
or with value `(1, 0)` (the point `x₂`). -/
theorem example617Limit_thread_const (x : InverseSystem.Limit example617Sequence) :
    (∀ i : ℕ+, (x.1 i).1 = ((-1 : ℝ), (0 : ℝ))) ∨ (∀ i : ℕ+, (x.1 i).1 = ((1 : ℝ), (0 : ℝ))) := by
  have hval : ∀ σ ρ : ℕ+, ρ ≤ σ → (x.1 σ).1 = (x.1 ρ).1 := by
    intro σ ρ h
    have hx := congrArg Subtype.val (x.2 σ ρ h)
    exact (example617Bond_val h (x.1 σ)).symm.trans hx
  have hconst : ∀ i : ℕ+, (x.1 i).1 = (x.1 1).1 := fun i => by
    have h1 := hval (max i 1) i (le_max_left i 1)
    have h2 := hval (max i 1) 1 (le_max_right i 1)
    exact h1.symm.trans h2
  have hmem : ∀ i : ℕ+, (x.1 1).1 ∈ example617Piece i := fun i => by
    have h := (x.1 i).2
    rw [hconst i] at h
    exact h
  rcases eq_of_forall_piece (x.1 1).1 hmem with h | h
  · exact Or.inl fun i => (hconst i).trans h
  · exact Or.inr fun i => (hconst i).trans h

/-- Engelking 6.1.17. The point `x₁ = (-1, 0)` belongs to the limit of the inverse sequence. -/
theorem example617Limit_exists_x1 :
    ∃ x : InverseSystem.Limit example617Sequence, ∀ i : ℕ+, (x.1 i).1 = ((-1 : ℝ), (0 : ℝ)) :=
  ⟨constThread ((-1 : ℝ), (0 : ℝ))
    (fun i => pt_mem_piece_of_abs (a := -1) (by norm_num) (fun h => lt_irrefl _ h.1) i),
    fun _ => rfl⟩

/-- Engelking 6.1.17. The point `x₂ = (1, 0)` belongs to the limit of the inverse sequence. -/
theorem example617Limit_exists_x2 :
    ∃ x : InverseSystem.Limit example617Sequence, ∀ i : ℕ+, (x.1 i).1 = ((1 : ℝ), (0 : ℝ)) :=
  ⟨constThread ((1 : ℝ), (0 : ℝ))
    (fun i => pt_mem_piece_of_abs (a := 1) (by norm_num) (fun h => lt_irrefl _ h.2) i),
    fun _ => rfl⟩

/-- Engelking 6.1.17. The limit of the inverse sequence `{X_i, π^i_j}` is not connected. -/
theorem example617Limit_not_preconnectedSpace :
    ¬ PreconnectedSpace (InverseSystem.Limit example617Sequence) := by
  intro hpc
  have h1 : Continuous (fun x : InverseSystem.Limit example617Sequence => (x.1 1).1) :=
    continuous_subtypeVal.comp ((continuous_apply 1).comp continuous_subtypeVal)
  have hf : Continuous (fun x : InverseSystem.Limit example617Sequence => (x.1 1).1.1) :=
    continuous_fst.comp h1
  let x1 := constThread ((-1 : ℝ), (0 : ℝ))
    (fun i => pt_mem_piece_of_abs (a := -1) (by norm_num) (fun h => lt_irrefl _ h.1) i)
  let x2 := constThread ((1 : ℝ), (0 : ℝ))
    (fun i => pt_mem_piece_of_abs (a := 1) (by norm_num) (fun h => lt_irrefl _ h.2) i)
  have hsub := intermediate_value_univ x1 x2 hf
  have h0 : (0 : ℝ) ∈ Icc ((x1.1 1).1.1) ((x2.1 1).1.1) :=
    ⟨show (-1 : ℝ) ≤ 0 by norm_num, show (0 : ℝ) ≤ 1 by norm_num⟩
  obtain ⟨y, hy⟩ := hsub h0
  have hy' : (y.1 1).1.1 = 0 := hy
  rcases example617Limit_thread_const y with h | h
  · rw [h 1] at hy'
    norm_num at hy'
  · rw [h 1] at hy'
    norm_num at hy'

end Engelking

end I6_1_17

section I6_1_6

open Set Topology
namespace Engelking

universe u

/-! ## Local definitions for Example 6.1.6

The countable connected Hausdorff space of 6.1.6 is not in the glossary, so it is defined here. -/

-- LOCAL DEF: the underlying set of the space of 6.1.6, the points `(r₁, r₂)` of ℚ × ℚ with `r₂ ≥ 0`.
/-- Engelking 6.1.6: the set `X` of rational points `(r₁, r₂)` of the closed upper half-plane. -/
def Example616Space : Type := {p : ℚ × ℚ // 0 ≤ p.2}

-- LOCAL DEF: the set `U_i(x)` of Example 6.1.6, as a subset of `Example616Space`.
/-- Engelking 6.1.6: for `x ∈ X` and `i ≥ 1`, the set `U_i(x)`: the point `x` together with the rational
points of the `x`-axis within distance `1/i` of the two axis points `r₁ ∓ r₂/√3`. -/
def example616Set (x : Example616Space) (i : ℕ) : Set Example616Space :=
  Subtype.val ⁻¹' ({x.1} ∪ {p : ℚ × ℚ | p.2 = 0 ∧ |(p.1 : ℝ) - ((x.1.1 : ℝ) - (x.1.2 : ℝ) / Real.sqrt 3)| < 1 / (i : ℝ)}
    ∪ {p : ℚ × ℚ | p.2 = 0 ∧ |(p.1 : ℝ) - ((x.1.1 : ℝ) + (x.1.2 : ℝ) / Real.sqrt 3)| < 1 / (i : ℝ)})

-- LOCAL DEF: the neighbourhood system `B(x) = {U_i(x)}_{i ≥ 1}` of Example 6.1.6.
/-- Engelking 6.1.6: the collection `B(x) = {U_i(x)}_{i=1}^∞` for each `x ∈ X`. -/
def example616Nbhd (x : Example616Space) : Set (Set Example616Space) :=
  {U | ∃ i : ℕ, 0 < i ∧ U = example616Set x i}

-- LOCAL DEF: the topology of the space of 6.1.6 is the one generated by the neighbourhood system.
/-- Engelking 6.1.6: `X` carries the topology generated by the neighbourhood system `example616Nbhd`. -/
instance : TopologicalSpace Example616Space := topologyOfNbhdSystem example616Nbhd

/-! ## Private helper lemmas -/

-- The two real "axis positions" of a rational point `p = (r₁, r₂)`: where the lines through `p`
-- at 60° and 120° meet the `x`-axis.
private noncomputable def cA (p : ℚ × ℚ) : ℝ := (p.1 : ℝ) - (p.2 : ℝ) / Real.sqrt 3
private noncomputable def cB (p : ℚ × ℚ) : ℝ := (p.1 : ℝ) + (p.2 : ℝ) / Real.sqrt 3

private lemma sqrt3_pos : (0 : ℝ) < Real.sqrt 3 := Real.sqrt_pos.2 (by norm_num)

private lemma sqrt3_irrational : Irrational (Real.sqrt 3) := by
  have h : Irrational (Real.sqrt ((3 : ℕ) : ℝ)) := Nat.prime_three.irrational_sqrt
  exact_mod_cast h

-- `u + v/√3 = 0` with `u, v` rational forces `u = v = 0`.
private lemma rat_add_div_sqrt3 {u v : ℚ} (h : (u : ℝ) + (v : ℝ) / Real.sqrt 3 = 0) :
    u = 0 ∧ v = 0 := by
  have hs : Real.sqrt 3 ≠ 0 := sqrt3_pos.ne'
  have h2 : (v : ℝ) = -((u : ℝ) * Real.sqrt 3) := by
    have h3 : ((u : ℝ) + (v : ℝ) / Real.sqrt 3) * Real.sqrt 3 = 0 := by rw [h, zero_mul]
    rw [add_mul, div_mul_cancel₀ _ hs] at h3
    linarith
  by_cases hu : u = 0
  · subst hu
    have hv : (v : ℝ) = 0 := by simpa using h2
    exact ⟨rfl, by exact_mod_cast hv⟩
  · exfalso
    apply sqrt3_irrational
    refine ⟨-v / u, ?_⟩
    have hu' : (u : ℝ) ≠ 0 := by exact_mod_cast hu
    push_cast
    rw [div_eq_iff hu']
    linear_combination -h2

private lemma x_eq_of_coords {x y : Example616Space} (h1 : x.1.1 = y.1.1) (h2 : x.1.2 = y.1.2) :
    x = y :=
  Subtype.ext (Prod.ext h1 h2)

-- Distinct points of `X` have distinct axis positions (uses that `√3` is irrational).
private lemma centre_ne {x y : Example616Space} (hxy : x ≠ y) (c d : ℝ)
    (hc : c = cA x.1 ∨ c = cB x.1) (hd : d = cA y.1 ∨ d = cB y.1) : c ≠ d := by
  have hx0 : (0 : ℚ) ≤ x.1.2 := x.2
  have hy0 : (0 : ℚ) ≤ y.1.2 := y.2
  rcases hc with rfl | rfl <;> rcases hd with rfl | rfl <;> intro h <;> simp only [cA, cB] at h
  · have := rat_add_div_sqrt3 (u := x.1.1 - y.1.1) (v := y.1.2 - x.1.2)
      (by push_cast; linear_combination h)
    exact hxy (x_eq_of_coords (sub_eq_zero.1 this.1) (by linarith [this.2]))
  · have := rat_add_div_sqrt3 (u := x.1.1 - y.1.1) (v := -x.1.2 - y.1.2)
      (by push_cast; linear_combination h)
    exact hxy (x_eq_of_coords (sub_eq_zero.1 this.1) (by linarith [this.2]))
  · have := rat_add_div_sqrt3 (u := x.1.1 - y.1.1) (v := x.1.2 + y.1.2)
      (by push_cast; linear_combination h)
    exact hxy (x_eq_of_coords (sub_eq_zero.1 this.1) (by linarith [this.2]))
  · have := rat_add_div_sqrt3 (u := x.1.1 - y.1.1) (v := x.1.2 - y.1.2)
      (by push_cast; linear_combination h)
    exact hxy (x_eq_of_coords (sub_eq_zero.1 this.1) (by linarith [this.2]))

-- A uniform positive lower bound for the distances between the axis positions of `x` and `y`.
private lemma exists_bound (x y : Example616Space) (hxy : x ≠ y) :
    ∃ D : ℝ, 0 < D ∧ ∀ c d : ℝ, (c = cA x.1 ∨ c = cB x.1) → (d = cA y.1 ∨ d = cB y.1) →
      D ≤ |c - d| := by
  have h1 : 0 < |cA x.1 - cA y.1| :=
    abs_pos.2 (sub_ne_zero.2 (centre_ne hxy (cA x.1) (cA y.1) (Or.inl rfl) (Or.inl rfl)))
  have h2 : 0 < |cA x.1 - cB y.1| :=
    abs_pos.2 (sub_ne_zero.2 (centre_ne hxy (cA x.1) (cB y.1) (Or.inl rfl) (Or.inr rfl)))
  have h3 : 0 < |cB x.1 - cA y.1| :=
    abs_pos.2 (sub_ne_zero.2 (centre_ne hxy (cB x.1) (cA y.1) (Or.inr rfl) (Or.inl rfl)))
  have h4 : 0 < |cB x.1 - cB y.1| :=
    abs_pos.2 (sub_ne_zero.2 (centre_ne hxy (cB x.1) (cB y.1) (Or.inr rfl) (Or.inr rfl)))
  refine ⟨min (min |cA x.1 - cA y.1| |cA x.1 - cB y.1|) (min |cB x.1 - cA y.1| |cB x.1 - cB y.1|),
    lt_min (lt_min h1 h2) (lt_min h3 h4), ?_⟩
  intro c d hc hd
  rcases hc with rfl | rfl <;> rcases hd with rfl | rfl
  · exact (min_le_left _ _).trans (min_le_left _ _)
  · exact (min_le_left _ _).trans (min_le_right _ _)
  · exact (min_le_right _ _).trans (min_le_left _ _)
  · exact (min_le_right _ _).trans (min_le_right _ _)

private lemma inv_pos_nat {k : ℕ} (hk : 0 < k) : (0 : ℝ) < 1 / (k : ℝ) := by
  have : (0 : ℝ) < k := by exact_mod_cast hk
  positivity

private lemma exists_pos_nat_inv_lt {ε : ℝ} (hε : 0 < ε) :
    ∃ k : ℕ, 0 < k ∧ 1 / (k : ℝ) < ε := by
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  exact ⟨n + 1, Nat.succ_pos n, by push_cast; exact hn⟩

private lemma mem_ex616 (x : Example616Space) (i : ℕ) (p : Example616Space) :
    p ∈ example616Set x i ↔ (p.1 = x.1 ∨ (p.1.2 = 0 ∧ |(p.1.1 : ℝ) - cA x.1| < 1 / (i : ℝ)))
      ∨ (p.1.2 = 0 ∧ |(p.1.1 : ℝ) - cB x.1| < 1 / (i : ℝ)) :=
  Iff.rfl

private lemma mem_of_axis (y : Example616Space) (j : ℕ) (p : Example616Space) (d : ℝ)
    (hd : d = cA y.1 ∨ d = cB y.1) (h0 : p.1.2 = 0) (h : |(p.1.1 : ℝ) - d| < 1 / (j : ℝ)) :
    p ∈ example616Set y j := by
  rw [mem_ex616]
  rcases hd with rfl | rfl
  · exact Or.inl (Or.inr ⟨h0, h⟩)
  · exact Or.inr ⟨h0, h⟩

private lemma cA_axis (x : Example616Space) (h2 : x.1.2 = 0) : cA x.1 = (x.1.1 : ℝ) := by
  simp [cA, h2]

private lemma cB_axis (x : Example616Space) (h2 : x.1.2 = 0) : cB x.1 = (x.1.1 : ℝ) := by
  simp [cB, h2]

private lemma ex616_mono (x : Example616Space) {j k : ℕ} (hj : 0 < j) (hjk : j ≤ k) :
    example616Set x k ⊆ example616Set x j := by
  intro p hp
  have hle : 1 / (k : ℝ) ≤ 1 / (j : ℝ) :=
    one_div_le_one_div_of_le (by exact_mod_cast hj) (by exact_mod_cast hjk)
  rw [mem_ex616] at hp ⊢
  rcases hp with (h | ⟨h0, h⟩) | ⟨h0, h⟩
  · exact Or.inl (Or.inl h)
  · exact Or.inl (Or.inr ⟨h0, lt_of_lt_of_le h hle⟩)
  · exact Or.inr ⟨h0, lt_of_lt_of_le h hle⟩

-- If `x` is on the axis and lies in the axis part of `U_j(y)`, a small enough `U_k(x)` lies in `U_j(y)`.
private lemma axis_trans (x y : Example616Space) {j : ℕ} (d : ℝ)
    (hd : d = cA y.1 ∨ d = cB y.1) (hx2 : x.1.2 = 0)
    (hxd : |(x.1.1 : ℝ) - d| < 1 / (j : ℝ)) :
    ∃ k : ℕ, 0 < k ∧ example616Set x k ⊆ example616Set y j := by
  have hr : 0 < 1 / (j : ℝ) - |(x.1.1 : ℝ) - d| := by linarith
  obtain ⟨k, hk, hkr⟩ := exists_pos_nat_inv_lt hr
  refine ⟨k, hk, ?_⟩
  intro p hp
  rw [mem_ex616] at hp
  rcases hp with (h | ⟨h0, h⟩) | ⟨h0, h⟩
  · have h0' : p.1.2 = 0 := by rw [h]; exact hx2
    have hp1 : (p.1.1 : ℝ) = x.1.1 := by rw [h]
    exact mem_of_axis y j p d hd h0' (by rw [hp1]; exact hxd)
  · rw [cA_axis x hx2] at h
    refine mem_of_axis y j p d hd h0 ?_
    have := abs_sub_le (p.1.1 : ℝ) (x.1.1 : ℝ) d
    linarith
  · rw [cB_axis x hx2] at h
    refine mem_of_axis y j p d hd h0 ?_
    have := abs_sub_le (p.1.1 : ℝ) (x.1.1 : ℝ) d
    linarith

private lemma trans616 (x y : Example616Space) {j : ℕ} (hj : 0 < j)
    (hx : x ∈ example616Set y j) :
    ∃ k : ℕ, 0 < k ∧ example616Set x k ⊆ example616Set y j := by
  rw [mem_ex616] at hx
  rcases hx with (h | ⟨h0, h⟩) | ⟨h0, h⟩
  · have hxy : x = y := Subtype.ext h
    subst hxy
    exact ⟨j, hj, subset_rfl⟩
  · exact axis_trans x y (cA y.1) (Or.inl rfl) h0 h
  · exact axis_trans x y (cB y.1) (Or.inr rfl) h0 h

private lemma nbhdAx616 : NbhdSystemAxioms example616Nbhd where
  nonempty x := ⟨example616Set x 1, 1, Nat.one_pos, rfl⟩
  mem x U hU := by
    obtain ⟨i, hi, rfl⟩ := hU
    exact (mem_ex616 x i x).2 (Or.inl (Or.inl rfl))
  trans x y U hxU hU := by
    obtain ⟨j, hj, rfl⟩ := hU
    obtain ⟨k, hk, hsub⟩ := trans616 x y hj hxU
    exact ⟨example616Set x k, ⟨k, hk, rfl⟩, hsub⟩
  inter x U₁ hU₁ U₂ hU₂ := by
    obtain ⟨i₁, hi₁, rfl⟩ := hU₁
    obtain ⟨i₂, hi₂, rfl⟩ := hU₂
    refine ⟨example616Set x (i₁ * i₂), ⟨i₁ * i₂, Nat.mul_pos hi₁ hi₂, rfl⟩, ?_⟩
    exact subset_inter (ex616_mono x hi₁ (Nat.le_mul_of_pos_right _ hi₂))
      (ex616_mono x hi₂ (Nat.le_mul_of_pos_left _ hi₁))

-- If `z` is in `U_k(x)` and lies on the axis, then it is within `1/k` of one axis position of `x`.
private lemma axis_witness (x : Example616Space) (k : ℕ) (z : Example616Space)
    (hz : z ∈ example616Set x k) (h2 : z.1.2 = 0) (hk : 0 < k) :
    ∃ c : ℝ, (c = cA x.1 ∨ c = cB x.1) ∧ |(z.1.1 : ℝ) - c| < 1 / (k : ℝ) := by
  rw [mem_ex616] at hz
  rcases hz with (h | ⟨_, h⟩) | ⟨_, h⟩
  · have hx2 : x.1.2 = 0 := by rw [← h]; exact h2
    have hz1 : (z.1.1 : ℝ) = x.1.1 := by rw [h]
    refine ⟨cA x.1, Or.inl rfl, ?_⟩
    rw [cA_axis x hx2, hz1, sub_self, abs_zero]
    exact inv_pos_nat hk
  · exact ⟨cA x.1, Or.inl rfl, h⟩
  · exact ⟨cB x.1, Or.inr rfl, h⟩

private lemma ex616_sep : NbhdSystemSeparated example616Nbhd := by
  intro x y hxy
  obtain ⟨D, hD, hbound⟩ := exists_bound x y hxy
  obtain ⟨k, hk, hkD⟩ := exists_pos_nat_inv_lt (half_pos hD)
  refine ⟨example616Set x k, ⟨k, hk, rfl⟩, example616Set y k, ⟨k, hk, rfl⟩, ?_⟩
  ext z
  constructor
  · rintro ⟨hzx, hzy⟩
    exfalso
    have hz2 : z.1.2 = 0 := by
      rcases (mem_ex616 x k z).1 hzx with (h | ⟨h0, _⟩) | ⟨h0, _⟩
      · rcases (mem_ex616 y k z).1 hzy with (h' | ⟨h0', _⟩) | ⟨h0', _⟩
        · exact absurd (Subtype.ext (h.symm.trans h')) hxy
        · exact h0'
        · exact h0'
      · exact h0
      · exact h0
    obtain ⟨c, hc, hcz⟩ := axis_witness x k z hzx hz2 hk
    obtain ⟨d, hd, hdz⟩ := axis_witness y k z hzy hz2 hk
    have h1 := hbound c d hc hd
    have h2 := abs_sub_le c (z.1.1 : ℝ) d
    rw [abs_sub_comm] at hcz
    linarith
  · intro h
    simp at h

private lemma exists_rat_near_two (c d ε₁ ε₂ : ℝ) (h₁ : 0 < ε₁) (h₂ : 0 < ε₂)
    (h : |c - d| < ε₁ + ε₂) : ∃ q : ℚ, |(q : ℝ) - c| < ε₁ ∧ |(q : ℝ) - d| < ε₂ := by
  obtain ⟨hl, hr⟩ := abs_lt.1 h
  have hlt : max (c - ε₁) (d - ε₂) < min (c + ε₁) (d + ε₂) :=
    max_lt (lt_min (by linarith) (by linarith)) (lt_min (by linarith) (by linarith))
  obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn hlt
  refine ⟨q, abs_lt.2 ⟨?_, ?_⟩, abs_lt.2 ⟨?_, ?_⟩⟩
  · linarith [le_max_left (c - ε₁) (d - ε₂)]
  · linarith [min_le_left (c + ε₁) (d + ε₂)]
  · linarith [le_max_right (c - ε₁) (d - ε₂)]
  · linarith [min_le_right (c + ε₁) (d + ε₂)]

-- Given reals `α ≤ β`, there is a rational point `y` of `X` with `cA y ≈ α` and `cB y ≈ β`.
private lemma exists_point_near {α β ε₁ ε₂ : ℝ} (hαβ : α ≤ β) (h₁ : 0 < ε₁) (h₂ : 0 < ε₂) :
    ∃ y : Example616Space, |cA y.1 - α| < ε₁ ∧ |cB y.1 - β| < ε₂ := by
  obtain ⟨a, ha⟩ : ∃ a : ℝ, a = max 0 ((β - α - (ε₁ + ε₂)) / 2) := ⟨_, rfl⟩
  obtain ⟨b, hb⟩ : ∃ b : ℝ, b = (β - α + (ε₁ + ε₂)) / 2 := ⟨_, rfl⟩
  have ha0 : 0 ≤ a := by rw [ha]; exact le_max_left _ _
  have ha1 : (β - α - (ε₁ + ε₂)) / 2 ≤ a := by rw [ha]; exact le_max_right _ _
  have hab : a < b := by
    rw [ha, hb]
    apply max_lt <;> linarith
  have hs3 := sqrt3_pos
  obtain ⟨t, ht1, ht2⟩ := exists_rat_btwn (mul_lt_mul_of_pos_left hab hs3)
  obtain ⟨u, hu⟩ : ∃ u : ℝ, u = (t : ℝ) / Real.sqrt 3 := ⟨_, rfl⟩
  have hua : a < u := by
    rw [hu, lt_div_iff₀ hs3]
    linarith [mul_comm a (Real.sqrt 3)]
  have hub : u < b := by
    rw [hu, div_lt_iff₀ hs3]
    linarith [mul_comm b (Real.sqrt 3)]
  have htpos : (0 : ℝ) < t := by
    have hu0 : 0 < u := lt_of_le_of_lt ha0 hua
    rw [hu] at hu0
    have := mul_pos hu0 hs3
    rwa [div_mul_cancel₀ _ hs3.ne'] at this
  have hq0 : (0 : ℚ) ≤ t := by exact_mod_cast htpos.le
  have hlo : max (α + u - ε₁) (β - u - ε₂) < min (α + u + ε₁) (β - u + ε₂) := by
    apply max_lt <;> apply lt_min <;> linarith
  obtain ⟨s, hs1, hs2⟩ := exists_rat_btwn hlo
  refine ⟨⟨(s, t), hq0⟩, ?_, ?_⟩
  · simp only [cA]
    rw [← hu, abs_lt]
    constructor
    · linarith [le_max_left (α + u - ε₁) (β - u - ε₂)]
    · linarith [min_le_left (α + u + ε₁) (β - u + ε₂)]
  · simp only [cB]
    rw [← hu, abs_lt]
    constructor
    · linarith [le_max_right (α + u - ε₁) (β - u - ε₂)]
    · linarith [min_le_right (α + u + ε₁) (β - u + ε₂)]

-- A point `y` is in the closure of `A` as soon as every basic neighbourhood `U_k(y)` meets `A`.
private lemma mem_closure_of_nbhds {y : Example616Space} {A : Set Example616Space}
    (h : ∀ k : ℕ, 0 < k → (example616Set y k ∩ A).Nonempty) : y ∈ closure A := by
  rw [mem_closure_iff]
  intro o ho hy
  obtain ⟨U, hU, -, hUo⟩ := (nbhdAx616.isNbhdSystem y).2 o ⟨ho, hy⟩
  obtain ⟨k, hk, rfl⟩ := hU
  obtain ⟨z, hzU, hzA⟩ := h k hk
  exact ⟨z, hUo hzU, hzA⟩

-- Two axis positions at distance `< 1/i` give a point of `y`'s closure relative to `U_i(x)`.
private lemma mem_closure_of_pair (x y : Example616Space) {i : ℕ} (hi : 0 < i) (c d : ℝ)
    (hc : c = cA x.1 ∨ c = cB x.1) (hd : d = cA y.1 ∨ d = cB y.1) (hcd : |c - d| < 1 / (i : ℝ)) :
    y ∈ closure (example616Set x i) := by
  apply mem_closure_of_nbhds
  intro k hk
  obtain ⟨q, hq1, hq2⟩ := exists_rat_near_two c d (1 / (i : ℝ)) (1 / (k : ℝ)) (inv_pos_nat hi)
    (inv_pos_nat hk) (by linarith [inv_pos_nat hk])
  exact ⟨⟨(q, 0), le_refl 0⟩, mem_of_axis y k _ d hd rfl hq2, mem_of_axis x i _ c hc rfl hq1⟩

/-! ## Statements -/

/-- Engelking 6.1.6: the space `X` of 6.1.6 is countable, of cardinality `ℵ₀`. -/
theorem example616Space_mk_eq_aleph0 : Cardinal.mk Example616Space = Cardinal.aleph0 := by
  have : Countable Example616Space := inferInstanceAs (Countable {p : ℚ × ℚ // 0 ≤ p.2})
  have : Infinite Example616Space :=
    Infinite.of_injective (fun n : ℕ => (⟨((n : ℚ), (0 : ℚ)), le_refl _⟩ : Example616Space))
      (by
        intro m n h
        have h' : (m : ℚ) = (n : ℚ) := congrArg (fun p : Example616Space => p.1.1) h
        exact_mod_cast h')
  exact Cardinal.mk_eq_aleph0 _

/-- Engelking 6.1.6: the collection `B` of 6.1.6 satisfies (BP1)-(BP3), so it is a neighbourhood system. -/
theorem example616Nbhd_nbhdSystemAxioms : NbhdSystemAxioms example616Nbhd :=
  nbhdAx616

/-- Engelking 6.1.6: the collection `B` of 6.1.6 satisfies (BP4): distinct points have disjoint
neighbourhoods from `B`. -/
theorem example616Nbhd_nbhdSystemSeparated : NbhdSystemSeparated example616Nbhd :=
  ex616_sep

/-- Engelking 6.1.6: the topology generated by `B` makes `X` a Hausdorff space. -/
theorem example616Space_t2 : T2Space Example616Space := by
  refine t2Space_iff_exists_disjoint_open.2 ?_
  intro x₁ x₂ hne
  obtain ⟨U, hU, V, hV, hUV⟩ := ex616_sep x₁ x₂ hne
  exact ⟨U, V, ((nbhdAx616.isNbhdSystem x₁).1 U hU).1, ((nbhdAx616.isNbhdSystem x₂).1 V hV).1,
    ((nbhdAx616.isNbhdSystem x₁).1 U hU).2, ((nbhdAx616.isNbhdSystem x₂).1 V hV).2, hUV⟩

-- Positive gaps between the axis positions of `x` and `y`, shrunk to a single `1/k` below all of them.
private lemma exists_gap_k (x y : Example616Space) {i : ℕ} (hi : 0 < i)
    (h : ∀ a b : ℝ, (a = cA x.1 ∨ a = cB x.1) → (b = cA y.1 ∨ b = cB y.1) → 1 / (i : ℝ) < |a - b|) :
    ∃ k : ℕ, 0 < k ∧ ∀ a b : ℝ, (a = cA x.1 ∨ a = cB x.1) → (b = cA y.1 ∨ b = cB y.1) →
      1 / (k : ℝ) < |a - b| - 1 / (i : ℝ) := by
  have g1 := sub_pos.2 (h (cA x.1) (cA y.1) (Or.inl rfl) (Or.inl rfl))
  have g2 := sub_pos.2 (h (cA x.1) (cB y.1) (Or.inl rfl) (Or.inr rfl))
  have g3 := sub_pos.2 (h (cB x.1) (cA y.1) (Or.inr rfl) (Or.inl rfl))
  have g4 := sub_pos.2 (h (cB x.1) (cB y.1) (Or.inr rfl) (Or.inr rfl))
  obtain ⟨k, hk, hkε⟩ := exists_pos_nat_inv_lt
    (lt_min (lt_min (lt_min g1 g2) (lt_min g3 g4)) (inv_pos_nat hi))
  refine ⟨k, hk, ?_⟩
  intro a b ha hb
  rcases ha with rfl | rfl <;> rcases hb with rfl | rfl
  · exact lt_of_lt_of_le hkε ((min_le_left _ _).trans ((min_le_left _ _).trans (min_le_left _ _)))
  · exact lt_of_lt_of_le hkε ((min_le_left _ _).trans ((min_le_left _ _).trans (min_le_right _ _)))
  · exact lt_of_lt_of_le hkε ((min_le_left _ _).trans ((min_le_right _ _).trans (min_le_left _ _)))
  · exact lt_of_lt_of_le hkε ((min_le_left _ _).trans ((min_le_right _ _).trans (min_le_right _ _)))

-- If two axis positions are within `1/i` (non-strictly), `y` lies in the closure of `U_i(x)`.
private lemma mem_closure_of_pair_le (x y : Example616Space) {i : ℕ} (hi : 0 < i) (c d : ℝ)
    (hc : c = cA x.1 ∨ c = cB x.1) (hd : d = cA y.1 ∨ d = cB y.1) (hcd : |c - d| ≤ 1 / (i : ℝ)) :
    y ∈ closure (example616Set x i) := by
  apply mem_closure_of_nbhds
  intro k hk
  obtain ⟨q, hq1, hq2⟩ := exists_rat_near_two c d (1 / (i : ℝ)) (1 / (k : ℝ)) (inv_pos_nat hi)
    (inv_pos_nat hk) (by linarith [inv_pos_nat hk])
  exact ⟨⟨(q, 0), le_refl 0⟩, mem_of_axis y k _ d hd rfl hq2, mem_of_axis x i _ c hc rfl hq1⟩

/-- Engelking 6.1.6 (closure of `U_i(x)`), corrected (D3). A point `y = (s, t)` determines the two points
`s ∓ t/√3` where the lines through `y` at `60°` and `120°` meet the `x`-axis. `y` lies in the closure of
`U_i(x)` iff one of the two axis points of `y` is within `1/i` of one of the two axis points of `x`. The book
lists only the two pairings of like angles (distance at most `√3/(2i)` from the `60°` or the `120°` line through
`x`); the cross pairings are missing (`x = (0,1)`, `y = (-1,1)`, `i = 5`). The book's conclusion, that any two
such closures meet, is unaffected. -/
theorem closure_example616Set (x : Example616Space) {i : ℕ} (hi : 0 < i) :
    closure (example616Set x i) = {y : Example616Space |
      ∃ a ∈ ({(x.1.1 : ℝ) - (x.1.2 : ℝ) / Real.sqrt 3, (x.1.1 : ℝ) + (x.1.2 : ℝ) / Real.sqrt 3} : Set ℝ),
      ∃ b ∈ ({(y.1.1 : ℝ) - (y.1.2 : ℝ) / Real.sqrt 3, (y.1.1 : ℝ) + (y.1.2 : ℝ) / Real.sqrt 3} : Set ℝ),
        |a - b| ≤ 1 / (i : ℝ)} := by
  ext y
  simp only [Set.mem_ofPred_eq]
  constructor
  · intro hy
    by_contra hcon
    have h : ∀ a b : ℝ, (a = cA x.1 ∨ a = cB x.1) → (b = cA y.1 ∨ b = cB y.1) →
        1 / (i : ℝ) < |a - b| := by
      intro a b ha hb
      by_contra hc
      exact hcon ⟨a, ha, b, hb, not_lt.1 hc⟩
    obtain ⟨k, hk, hkgap⟩ := exists_gap_k x y hi h
    have hopen : IsOpen (example616Set y k) := ((nbhdAx616.isNbhdSystem y).1 (example616Set y k) ⟨k, hk, rfl⟩).1
    have hyk : y ∈ example616Set y k := ((nbhdAx616.isNbhdSystem y).1 (example616Set y k) ⟨k, hk, rfl⟩).2
    obtain ⟨z, hzU, hzA⟩ := mem_closure_iff.1 hy (example616Set y k) hopen hyk
    by_cases hz2 : z.1.2 = 0
    · obtain ⟨c, hc, hcz⟩ := axis_witness x i z hzA hz2 hi
      obtain ⟨d, hd, hdz⟩ := axis_witness y k z hzU hz2 hk
      have hg := hkgap c d hc hd
      have h2 := abs_sub_le c (z.1.1 : ℝ) d
      rw [abs_sub_comm] at hcz
      linarith
    · rw [mem_ex616] at hzA hzU
      have e1 : z.1 = x.1 := by
        rcases hzA with (h' | ⟨h0, _⟩) | ⟨h0, _⟩
        · exact h'
        · exact absurd h0 hz2
        · exact absurd h0 hz2
      have e2 : z.1 = y.1 := by
        rcases hzU with (h' | ⟨h0, _⟩) | ⟨h0, _⟩
        · exact h'
        · exact absurd h0 hz2
        · exact absurd h0 hz2
      have hxy : x = y := Subtype.ext (e1.symm.trans e2)
      have h0 := h (cA x.1) (cA y.1) (Or.inl rfl) (Or.inl rfl)
      rw [hxy, sub_self, abs_zero] at h0
      linarith [inv_pos_nat hi]
  · rintro ⟨a, ha, b, hb, hab⟩
    exact mem_closure_of_pair_le x y hi a b ha hb hab

/-- Engelking 6.1.6: for any two points `x₁, x₂ ∈ X` and any `i₁, i₂ ≥ 1`, the closures of `U_{i₁}(x₁)`
and `U_{i₂}(x₂)` have a common point. -/
theorem closure_example616Set_inter_nonempty (x₁ x₂ : Example616Space) {i₁ i₂ : ℕ}
    (hi₁ : 0 < i₁) (hi₂ : 0 < i₂) :
    (closure (example616Set x₁ i₁) ∩ closure (example616Set x₂ i₂)).Nonempty := by
  rcases le_total (cA x₁.1) (cB x₂.1) with hle | hle
  · obtain ⟨y, hy1, hy2⟩ := exists_point_near hle (inv_pos_nat hi₁) (inv_pos_nat hi₂)
    exact ⟨y, mem_closure_of_pair x₁ y hi₁ (cA x₁.1) (cA y.1) (Or.inl rfl) (Or.inl rfl)
        (by rw [abs_sub_comm]; exact hy1),
      mem_closure_of_pair x₂ y hi₂ (cB x₂.1) (cB y.1) (Or.inr rfl) (Or.inr rfl)
        (by rw [abs_sub_comm]; exact hy2)⟩
  · obtain ⟨y, hy1, hy2⟩ := exists_point_near hle (inv_pos_nat hi₂) (inv_pos_nat hi₁)
    exact ⟨y, mem_closure_of_pair x₁ y hi₁ (cA x₁.1) (cB y.1) (Or.inl rfl) (Or.inr rfl)
        (by rw [abs_sub_comm]; exact hy2),
      mem_closure_of_pair x₂ y hi₂ (cB x₂.1) (cA y.1) (Or.inr rfl) (Or.inl rfl)
        (by rw [abs_sub_comm]; exact hy1)⟩

/-- Engelking 6.1.6: the space `X` of 6.1.6 is connected (as `PreconnectedSpace`, which admits the empty
space as the book does). -/
theorem example616Space_preconnected : PreconnectedSpace Example616Space := by
  refine ⟨fun u v hu hv hcov hne₁ hne₂ => ?_⟩
  by_contra hcon
  have hdisj : ∀ w, w ∈ u → w ∈ v → False := fun w hwu hwv => hcon ⟨w, trivial, hwu, hwv⟩
  obtain ⟨a, -, ha⟩ := hne₁
  obtain ⟨b, -, hb⟩ := hne₂
  have huc : IsClosed u := by
    have : u = vᶜ := by
      ext w
      constructor
      · intro hw hwv
        exact hdisj w hw hwv
      · intro hw
        rcases hcov (mem_univ w) with h | h
        · exact h
        · exact absurd h hw
    rw [this]
    exact hv.isClosed_compl
  have hvc : IsClosed v := by
    have : v = uᶜ := by
      ext w
      constructor
      · intro hw hwu
        exact hdisj w hwu hw
      · intro hw
        rcases hcov (mem_univ w) with h | h
        · exact absurd h hw
        · exact h
    rw [this]
    exact hu.isClosed_compl
  obtain ⟨U, ⟨k, hk, rfl⟩, -, hUu⟩ := (nbhdAx616.isNbhdSystem a).2 u ⟨hu, ha⟩
  obtain ⟨V, ⟨j, hj, rfl⟩, -, hVv⟩ := (nbhdAx616.isNbhdSystem b).2 v ⟨hv, hb⟩
  obtain ⟨z, hz1, hz2⟩ := closure_example616Set_inter_nonempty a b hk hj
  exact hdisj z (closure_minimal hUu huc hz1) (closure_minimal hVv hvc hz2)

/-- Engelking 6.1.6 (remark, from Corollary 6.1.4): a connected Tychonoff space with at least two points is
not countable. The book's wording omits the nontriviality hypothesis, which is needed because the one-point
space is connected and Tychonoff. -/
theorem not_countable_of_preconnected_tychonoff {X : Type u} [TopologicalSpace X] [Nontrivial X]
    (hC : PreconnectedSpace X) (hT : IsTychonoff X) : ¬ Countable X := by
  intro hcount
  have h1 := continuum_le_mk_of_preconnected_tychonoff hT hC (exists_pair_ne X)
  have h2 : Cardinal.mk X ≤ Cardinal.aleph0 := Cardinal.mk_le_aleph0
  exact absurd (h1.trans h2) (not_le.2 Cardinal.aleph0_lt_continuum)

/-- Engelking 6.1.6 (remark, from Theorem 1.5.17): a connected regular space with at least two points is
not countable. As in the Tychonoff case, nontriviality is needed for the claim to hold. -/
theorem not_countable_of_preconnected_regular {X : Type u} [TopologicalSpace X] [Nontrivial X]
    (hC : PreconnectedSpace X) (hR : IsRegularSpace X) : ¬ Countable X := by
  intro hcount
  have hN : IsNormalSpace X := isNormalSpace_of_countable_of_isRegularSpace X hcount hR
  have hT4 : T4Space X := isNormalSpace_iff_t4Space.1 hN
  have hT35 : IsTychonoff X := isTychonoff_iff_t35Space.2 inferInstance
  exact (not_countable_of_preconnected_tychonoff hC hT35) hcount

end Engelking

end I6_1_6

section I6_1_D_continuum_facts

open Set Topology
namespace Engelking

universe u v

/-- Engelking 6.1.D.continuum-facts. The Cartesian product of any family of continua is a continuum:
each factor is Hausdorff, connected and compact, and so is the product (with the Tychonoff topology,
Mathlib's `Pi` topology). The Hausdorff property is stated separately, since `IsContinuum` is only
compact and connected. -/
theorem isContinuum_pi_of_forall_isContinuum {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] (hX : ∀ s, IsContinuum (X s)) :
    IsContinuum (∀ s, X s) := by
  -- Each factor is a continuum, so it is Hausdorff, compact and connected.
  have h : ∀ s, T2Space (X s) ∧ CompactSpace (X s) ∧ PreconnectedSpace (X s) :=
    fun s => isContinuum_iff.mp (hX s)
  have : ∀ s, CompactSpace (X s) := fun s => (h s).2.1
  have : ∀ s, PreconnectedSpace (X s) := fun s => (h s).2.2
  -- The product is Hausdorff (Tychonoff topology), compact (Tychonoff's theorem) and connected.
  exact isContinuum_iff.mpr ⟨t2Space_pi fun s => (h s).1, inferInstance, inferInstance⟩

/-- Engelking 6.1.D.continuum-facts. A continuous image of a continuum is a continuum, provided the
image is a Hausdorff space. The image `f(X)` is the subspace `Set.range f` of `Y`. (`IsContinuum` uses Engelking's
`IsCompactSpace`, which includes Hausdorff.) -/
theorem isContinuum_range_of_continuous {X : Type u} {Y : Type v} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} (hf : Continuous f) (hX : IsContinuum X)
    (hT2 : T2Space ↥(Set.range f)) :
    IsContinuum ↥(Set.range f) := by
  -- The source is compact and connected, so its continuous image is compact and connected.
  have hC : CompactSpace X := (isContinuum_iff.mp hX).2.1
  have hP : PreconnectedSpace X := (isContinuum_iff.mp hX).2.2
  -- The image is Hausdorff by hypothesis, quasi-compact as the image of a compact space, and connected.
  refine isContinuum_iff.mpr ⟨hT2, ?_, ?_⟩
  · exact isCompact_iff_compactSpace.mp (isCompact_range hf)
  · exact isPreconnected_iff_preconnectedSpace.mp (isPreconnected_range hf)

end Engelking

end I6_1_D_continuum_facts

section I6_2_10

open Set Topology
namespace Engelking

universe u

/-- A non-empty subspace of a zero-dimensional space is zero-dimensional: the traces of a clopen base
form a clopen base of the subspace. -/
private theorem isZeroDimensional_subtype_of {X : Type u} [TopologicalSpace X] {S : Set X}
    (hZ : IsZeroDimensional X) (hS : S.Nonempty) : IsZeroDimensional ↥S := by
  obtain ⟨-, ht1, hZd⟩ := isZeroDimensional_iff.1 hZ
  have := ht1
  have hB := zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.1 hZd
  refine isZeroDimensional_iff.2 ⟨hS.to_subtype, inferInstance,
    ZeroDimensionalSpace.of_isTopologicalBasis
      (u := Set.preimage (Subtype.val (p := fun x : X => x ∈ S)) '' {s : Set X | IsClopen s}) ?_
      (isTopologicalBasis_subtype hB (fun x : X => x ∈ S))⟩
  rintro _ ⟨O, hO, rfl⟩
  exact (show IsClopen O from hO).preimage continuous_subtypeVal

/-- Given an open Lindelöf subspace `S` of a zero-dimensional space and a finite functionally open cover
`U` of the space, `S` is the union of finitely many pairwise disjoint open sets, each inside some `U s`.
The empty case is trivial; the non-empty case is 6.2.7 applied to the subspace `S`, transported back. -/
private theorem exists_open_disjoint_refinement {X : Type u} [TopologicalSpace X]
    (hZ : IsZeroDimensional X) {S : Set X} (hSo : IsOpen S) (hSl : IsLindelofSpace ↥S)
    {k : ℕ} (U : Fin k → Set X) (hU : IsFunctionallyOpenCover U) :
    ∃ (m : ℕ) (V : Fin m → Set X), (∀ a, IsOpen (V a)) ∧
      Pairwise (fun a b => Disjoint (V a) (V b)) ∧ (⋃ a, V a) = S ∧
      ∀ a, ∃ s, V a ⊆ U s := by
  rcases S.eq_empty_or_nonempty with hSe | hSne
  · refine ⟨0, fun a => a.elim0, fun a => a.elim0, fun a => a.elim0, ?_, fun a => a.elim0⟩
    rw [hSe]
    ext x
    simp
  · have hZS : IsZeroDimensional ↥S := isZeroDimensional_subtype_of hZ hSne
    have hSZ : IsStronglyZeroDimensional ↥S :=
      isStronglyZeroDimensional_of_isZeroDimensional_of_isLindelofSpace hZS hSl
    have hU1 : (⋃ s, U s) = univ := hU.1
    have hcov : IsFunctionallyOpenCover (fun s : Fin k => Subtype.val ⁻¹' U s : Fin k → Set ↥S) := by
      refine ⟨?_, fun s => ?_⟩
      · show (⋃ s, Subtype.val ⁻¹' U s) = univ
        refine eq_univ_of_forall fun x => ?_
        have hx : x.1 ∈ ⋃ s, U s := by rw [hU1]; exact mem_univ x.1
        obtain ⟨s, hs⟩ := mem_iUnion.1 hx
        exact mem_iUnion.2 ⟨s, hs⟩
      · obtain ⟨g, hg, hgU⟩ := isFunctionallyOpen_iff_exists_real.1 (hU.2 s)
        exact isFunctionallyOpen_iff_exists_real.2
          ⟨fun x => g x.1, hg.comp continuous_subtypeVal,
            congrArg (fun A : Set X => Subtype.val ⁻¹' A) hgU⟩
    obtain ⟨-, -, href⟩ := hSZ
    obtain ⟨m, V', ⟨hV'cov, hV'o⟩, hV'ref, hV'int⟩ :=
      href k (fun s : Fin k => Subtype.val ⁻¹' U s) hcov
    have hV'cov' : (⋃ a, V' a) = univ := hV'cov
    refine ⟨m, fun a => Subtype.val '' V' a, fun a => hSo.isOpenMap_subtypeVal _ (hV'o a), ?_, ?_, ?_⟩
    · intro a b hab
      rw [Set.disjoint_image_iff Subtype.val_injective]
      exact Set.disjoint_iff_inter_eq_empty.2 (hV'int a b hab)
    · rw [← Set.image_iUnion, hV'cov', Set.image_univ, Subtype.range_coe]
    · intro a
      obtain ⟨s, hs⟩ := hV'ref a
      exact ⟨s, Set.image_subset_iff.2 hs⟩

/-- Engelking 6.2.10 (auxiliary). A space that is zero-dimensional and is the disjoint union of an
open cover by Lindelöf open pieces is strongly zero-dimensional. Each piece gives a finite disjoint
open refinement of a functionally open cover; the pieces are then regrouped according to the member
of the cover they refine, which keeps the number of sets finite. -/
private theorem isStronglyZeroDimensional_of_decomposition {X : Type u} [TopologicalSpace X]
    (hZ : IsZeroDimensional X) (ι : Type u) (S : ι → Set X)
    (hSo : ∀ i, IsOpen (S i)) (hSdisj : Pairwise (fun i j => Disjoint (S i) (S j)))
    (hScov : (⋃ i, S i) = univ) (hSl : ∀ i, IsLindelofSpace ↥(S i)) :
    IsStronglyZeroDimensional X := by
  obtain ⟨hne, ht1, hZd⟩ := isZeroDimensional_iff.1 hZ
  have := hZd
  refine ⟨hne, isTychonoff_iff.2 ⟨ht1, inferInstance⟩, ?_⟩
  intro k U hU
  have hB : ∀ i, ∃ (m : ℕ) (V : Fin m → Set X), (∀ a, IsOpen (V a)) ∧
      Pairwise (fun a b => Disjoint (V a) (V b)) ∧ (⋃ a, V a) = S i ∧ ∀ a, ∃ s, V a ⊆ U s :=
    fun i => exists_open_disjoint_refinement hZ (hSo i) (hSl i) U hU
  choose m V hVo hVdisj hVcov hVref using hB
  have hVsub : ∀ i (a : Fin (m i)), V i a ⊆ S i := fun i a => by
    rw [← hVcov i]
    exact subset_iUnion (fun b => V i b) a
  -- The pieces, indexed by pairs `⟨i, a⟩`, are pairwise disjoint.
  have hDdisj : Pairwise (fun p q : (Σ i, Fin (m i)) => Disjoint (V p.1 p.2) (V q.1 q.2)) := by
    rintro ⟨i, a⟩ ⟨j, b⟩ hpq
    by_cases hij : i = j
    · subst hij
      have hab : a ≠ b := fun h => hpq (by rw [h])
      exact hVdisj i hab
    · exact Disjoint.mono (hVsub i a) (hVsub j b) (hSdisj hij)
  -- Each piece lies in some member of the cover; choose one.
  have hσ' : ∀ p : (Σ i, Fin (m i)), ∃ s : Fin k, V p.1 p.2 ⊆ U s := fun p => hVref p.1 p.2
  choose σ hσ using hσ'
  -- Regroup the pieces according to `σ`.
  obtain ⟨W, hW⟩ : ∃ W : Fin k → Set X,
      ∀ s, W s = ⋃ p : (Σ i, Fin (m i)), ⋃ (_ : σ p = s), V p.1 p.2 := ⟨_, fun s => rfl⟩
  have hWmem : ∀ s x, x ∈ W s ↔ ∃ p : (Σ i, Fin (m i)), σ p = s ∧ x ∈ V p.1 p.2 := by
    intro s x
    rw [hW s]
    simp only [mem_iUnion, exists_prop]
  have hWo : ∀ s, IsOpen (W s) := fun s => by
    rw [hW s]
    exact isOpen_iUnion fun p => isOpen_iUnion fun _ => hVo p.1 p.2
  have hWcov : (⋃ s, W s) = univ := by
    refine eq_univ_of_forall fun x => ?_
    have hx : x ∈ ⋃ i, S i := by rw [hScov]; exact mem_univ x
    obtain ⟨i, hi⟩ := mem_iUnion.1 hx
    have hx2 : x ∈ ⋃ a, V i a := by rw [hVcov i]; exact hi
    obtain ⟨a, ha⟩ := mem_iUnion.1 hx2
    exact mem_iUnion.2 ⟨σ ⟨i, a⟩, (hWmem _ x).2 ⟨⟨i, a⟩, rfl, ha⟩⟩
  have hWref : ∀ s, ∃ t, W s ⊆ U t := by
    intro s
    refine ⟨s, fun x hx => ?_⟩
    obtain ⟨p, hp, hxp⟩ := (hWmem s x).1 hx
    rw [← hp]
    exact hσ p hxp
  have hWdisj : ∀ s t : Fin k, s ≠ t → W s ∩ W t = ∅ := by
    intro s t hst
    ext x
    constructor
    · rintro ⟨hxs, hxt⟩
      obtain ⟨p, hp, hxp⟩ := (hWmem s x).1 hxs
      obtain ⟨q, hq, hxq⟩ := (hWmem t x).1 hxt
      by_cases hpq : p = q
      · subst hpq
        exact (hst (hp.symm.trans hq)).elim
      · exact absurd hxq (Set.disjoint_left.1 (hDdisj hpq) hxp)
    · intro hx
      simp at hx
  exact ⟨k, W, ⟨hWcov, hWo⟩, hWref, hWdisj⟩

/-- Engelking 6.2.10. For non-empty, locally compact, paracompact spaces, being hereditarily disconnected
is equivalent to being zero-dimensional. -/
theorem totallyDisconnectedSpace_iff_isZeroDimensional_of_locallyCompact_paracompact {X : Type u}
    [TopologicalSpace X] (hne : Nonempty X) (hlc : Engelking.IsLocallyCompactSpace X)
    (hpc : Engelking.IsParacompact X) :
    TotallyDisconnectedSpace X ↔ Engelking.IsZeroDimensional X := by
  have _unusedHpc := hpc
  constructor
  · intro h
    exact isZeroDimensional_of_nonempty_totallyDisconnected_isLocallyCompact hne h hlc
  · intro h
    exact totallyDisconnectedSpace_of_isZeroDimensional h

/-- Engelking 6.2.10. For non-empty, locally compact, paracompact spaces, being zero-dimensional is
equivalent to being strongly zero-dimensional. -/
theorem isZeroDimensional_iff_isStronglyZeroDimensional_of_locallyCompact_paracompact {X : Type u}
    [TopologicalSpace X] (hne : Nonempty X) (hlc : Engelking.IsLocallyCompactSpace X)
    (hpc : Engelking.IsParacompact X) :
    Engelking.IsZeroDimensional X ↔ Engelking.IsStronglyZeroDimensional X := by
  have _unusedHne := hne
  constructor
  · intro h
    obtain ⟨ι, S, hSc, hSd, hScov, hSl⟩ :=
      exists_disjoint_clopen_lindelof_cover_of_locallyCompact_paracompact X hlc hpc
    exact isStronglyZeroDimensional_of_decomposition h ι S (fun i => (hSc i).isOpen) hSd hScov hSl
  · intro h
    exact isZeroDimensional_of_isStronglyZeroDimensional h

end Engelking

end I6_2_10

section I6_2_12

open Set Topology
namespace Engelking

universe u

/-- A non-empty Stone–Čech compactification forces the underlying space to be non-empty. -/
private lemma nonempty_of_nonempty_stoneCech {X : Type u} [TopologicalSpace X]
    (h : Nonempty (StoneCech X)) : Nonempty X := by
  have := h
  exact denseRange_stoneCechUnit.nonempty

/-- The Stone–Čech compactification is a compact Hausdorff space, hence Tychonoff. -/
private lemma isTychonoff_stoneCech (X : Type u) [TopologicalSpace X] :
    IsTychonoff (StoneCech X) :=
  isTychonoff_iff_t35Space.2 inferInstance

/-- Engelking 6.2.12. For a Tychonoff space `X`, the Čech–Stone compactification `βX` is strongly
zero-dimensional if and only if `X` is strongly zero-dimensional. -/
theorem isStronglyZeroDimensional_stoneCech_iff {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) :
    IsStronglyZeroDimensional (StoneCech X) ↔ IsStronglyZeroDimensional X := by
  constructor
  · intro hY
    have hXne : Nonempty X := nonempty_of_nonempty_stoneCech hY.1
    refine (isStronglyZeroDimensional_iff_clopen_between hXne hX).2 ?_
    intro A B hAB
    obtain ⟨f, hfc, hf0, hf1⟩ := hAB
    -- Extend `f` over `βX`, and separate `c '' A` from `c '' B` there.
    have hFA : CompletelySeparated (stoneCechUnit '' A) (stoneCechUnit '' B) := by
      refine ⟨stoneCechExtend hfc, continuous_stoneCechExtend hfc, ?_, ?_⟩
      · rintro _ ⟨a, ha, rfl⟩
        exact (stoneCechExtend_stoneCechUnit hfc a).trans (hf0 a ha)
      · rintro _ ⟨b, hb, rfl⟩
        exact (stoneCechExtend_stoneCechUnit hfc b).trans (hf1 b hb)
    obtain ⟨K, hK, hAK, hKB⟩ :=
      (isStronglyZeroDimensional_iff_clopen_between hY.1 (isTychonoff_stoneCech X)).1 hY _ _ hFA
    refine ⟨stoneCechUnit ⁻¹' K, hK.preimage continuous_stoneCechUnit, ?_, ?_⟩
    · intro a ha
      exact hAK ⟨a, ha, rfl⟩
    · intro a ha haB
      exact hKB ha (mem_image_of_mem _ haB)
  · intro hX'
    have hXne : Nonempty X := hX'.1
    have hXsep := (isStronglyZeroDimensional_iff_clopen_between hXne hX).1 hX'
    have : CompletelyRegularSpace X := (isTychonoff_iff.1 hX).2
    refine (isStronglyZeroDimensional_iff_clopen_between (hXne.map stoneCechUnit)
      (isTychonoff_stoneCech X)).2 ?_
    intro A B hAB
    obtain ⟨f, hfc, hf0, hf1⟩ := hAB
    have hfr : Continuous (fun y : StoneCech X => (f y : ℝ)) := continuous_subtypeVal.comp hfc
    have hgr : Continuous (fun x : X => (f (stoneCechUnit x) : ℝ)) := hfr.comp continuous_stoneCechUnit
    -- The sets `A₁`, `B₁` of points of `X` mapped near `A` and `B`.
    set A1 : Set X := {x | (f (stoneCechUnit x) : ℝ) < 1 / 3} with hA1def
    set B1 : Set X := {x | 2 / 3 < (f (stoneCechUnit x) : ℝ)} with hB1def
    have hsepX : CompletelySeparated A1 B1 := by
      refine ⟨fun x => ⟨max 0 (min 1 (3 * (f (stoneCechUnit x) : ℝ) - 1)),
        le_max_left _ _, max_le zero_le_one (min_le_left _ _)⟩, ?_, ?_, ?_⟩
      · exact Continuous.subtype_mk (by fun_prop) _
      · intro x hx
        have hx' : (f (stoneCechUnit x) : ℝ) < 1 / 3 := hx
        apply Subtype.ext
        show max 0 (min 1 (3 * (f (stoneCechUnit x) : ℝ) - 1)) = 0
        have h2 : min 1 (3 * (f (stoneCechUnit x) : ℝ) - 1) ≤ 0 :=
          min_le_of_right_le (by linarith)
        rw [max_eq_left h2]
      · intro x hx
        have hx' : 2 / 3 < (f (stoneCechUnit x) : ℝ) := hx
        apply Subtype.ext
        show max 0 (min 1 (3 * (f (stoneCechUnit x) : ℝ) - 1)) = 1
        have h3 : (1 : ℝ) ≤ 3 * (f (stoneCechUnit x) : ℝ) - 1 := by linarith
        rw [min_eq_left h3, max_eq_right (zero_le_one : (0 : ℝ) ≤ 1)]
    obtain ⟨U, hU, hAU, hUB⟩ := hXsep A1 B1 hsepX
    have hVc : IsClopen (closure (stoneCechUnit '' U)) := by
      have h := isClopen_closure_image_betaCompactification_of_isClopen hX U hU
      rw [betaCompactification_c] at h
      exact h
    -- Points of `X` in the closure of `U` lie in `U`.
    have hcl : ∀ x : X, stoneCechUnit x ∈ closure (stoneCechUnit '' U) → x ∈ U := by
      intro x hx
      have h := isInducing_stoneCechUnit.closure_eq_preimage_closure_image U
      have hxc : x ∈ closure U := by rw [h]; exact hx
      rwa [hU.isClosed.closure_eq] at hxc
    have hdense : Dense (Set.range (stoneCechUnit : X → StoneCech X)) :=
      denseRange_stoneCechUnit
    -- `A ⊆ closure (c '' U)`.
    have hAV : A ⊆ closure (stoneCechUnit '' U) := by
      intro a ha
      have hO : IsOpen {y : StoneCech X | (f y : ℝ) < 1 / 3} := isOpen_lt hfr continuous_const
      have h1 := hdense.open_subset_closure_inter hO (show a ∈ {y : StoneCech X | (f y : ℝ) < 1 / 3} by
        show (f a : ℝ) < 1 / 3
        rw [hf0 a ha]
        norm_num)
      refine closure_mono ?_ h1
      rintro y ⟨hy, x, rfl⟩
      exact mem_image_of_mem _ (hAU hy)
    -- `B ⊆ closure (c '' B₁)`, and `closure (c '' B₁)` misses `closure (c '' U)`.
    have hBsub : B ⊆ closure (stoneCechUnit '' B1) := by
      intro b hb
      have hO : IsOpen {y : StoneCech X | 2 / 3 < (f y : ℝ)} := isOpen_lt continuous_const hfr
      have h1 := hdense.open_subset_closure_inter hO (show b ∈ {y : StoneCech X | 2 / 3 < (f y : ℝ)} by
        show 2 / 3 < (f b : ℝ)
        rw [hf1 b hb]
        norm_num)
      refine closure_mono ?_ h1
      rintro y ⟨hy, x, rfl⟩
      exact mem_image_of_mem _ (show x ∈ B1 from hy)
    have hVB : closure (stoneCechUnit '' B1) ⊆ (closure (stoneCechUnit '' U))ᶜ := by
      apply closure_minimal
      · rintro _ ⟨x, hx, rfl⟩ hmem
        exact hUB (hcl x hmem) hx
      · exact isClosed_compl_iff.2 hVc.isOpen
    refine ⟨closure (stoneCechUnit '' U), hVc, hAV, ?_⟩
    intro b hbV hbB
    exact hVB (hBsub hbB) hbV

end Engelking

end I6_2_12

section I6_2_16

open Set Topology
namespace Engelking

universe u

/-- A non-empty discrete space is zero-dimensional: the open sets form a base of clopen sets. -/
private theorem isZeroDimensional_of_discrete_aux (X : Type u) [TopologicalSpace X]
    [DiscreteTopology X] [Nonempty X] : IsZeroDimensional X :=
  ⟨‹Nonempty X›, inferInstance, {U : Set X | IsOpen U}, isBase_isOpen,
    fun U _ => isClopen_discrete U⟩

/-- Engelking 2.3.20-style weight bound (auxiliary): a continuous injection-embedding cannot increase
the weight. Pulling back a base of the target along the embedding gives a base of the source. -/
private theorem weight_le_of_isEmbedding_aux_I6_2_16 {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : Topology.IsEmbedding f) : weight X ≤ weight Y := by
  obtain ⟨B, hB, hcard⟩ := exists_isBase_mk_eq_weight (X := Y)
  have hB' : IsBase ((fun U : Set Y => f ⁻¹' U) '' B) := by
    refine ⟨?_, ?_⟩
    · rintro _ ⟨U, hU, rfl⟩
      exact (hB.1 U hU).preimage hf.continuous
    · intro V hV hne
      obtain ⟨W, hW, rfl⟩ := (hf.isInducing.isOpen_iff).1 hV
      have hWne : W.Nonempty := by
        obtain ⟨x, hx⟩ := hne
        exact ⟨f x, hx⟩
      obtain ⟨A, hAB, hA⟩ := hB.2 W hW hWne
      refine ⟨(fun U : Set Y => f ⁻¹' U) '' A, ?_, ?_⟩
      · rintro _ ⟨U, hU, rfl⟩
        exact ⟨U, hAB hU, rfl⟩
      · rw [hA]
        ext x
        simp
  calc weight X ≤ Cardinal.mk ((fun U : Set Y => f ⁻¹' U) '' B) := weight_le_mk hB'
    _ ≤ Cardinal.mk B := Cardinal.mk_image_le
    _ = weight Y := hcard

/-- A map to `TwoPoint` whose preimage of `true` is a clopen set `U` is continuous. -/
private theorem continuous_of_clopen_aux {Y : Type u} [TopologicalSpace Y] {U : Set Y}
    (hU : IsClopen U) (f : Y → TwoPoint) (hf : ∀ y, f y = true ↔ y ∈ U) : Continuous f := by
  rw [continuous_discrete_rng]
  intro b
  by_cases hb : b = (true : TwoPoint)
  · have hpre : f ⁻¹' {b} = U := by
      ext y
      rw [Set.mem_preimage, Set.mem_singleton_iff, hb]
      exact hf y
    rw [hpre]
    exact hU.isOpen
  · have hb' : b = (false : TwoPoint) := (Bool.eq_false_iff (b := b)).2 hb
    have hpre : f ⁻¹' {b} = Uᶜ := by
      ext y
      rw [Set.mem_preimage, Set.mem_singleton_iff, hb']
      exact (Bool.eq_false_iff (b := f y)).trans (not_congr (hf y))
    rw [hpre]
    exact hU.compl.isOpen

/-- Engelking 6.2.16, the embedding step. A zero-dimensional space `Y` of weight at most `m`
embeds in the Cantor cube `D^m`. The book's argument: take a base of clopen sets indexed by a set
of size at most `m`, use the indicator functions of its members, and apply the diagonal theorem. -/
private theorem isEmbeddableIn_cantorCube_aux (m : Cardinal.{u}) (Y : Type u) [TopologicalSpace Y]
    (hY : IsZeroDimensional Y) (hw : weight Y ≤ m) : IsEmbeddableIn Y (CantorCube m) := by
  classical
  obtain ⟨_, _, B, hB, hcl⟩ := hY
  obtain ⟨B₀, hB₀, hcard, hsub⟩ := exists_isBase_subset_card_le_of_weight_le hw hB
  have hcl₀ : ∀ U ∈ B₀, IsClopen U := fun U hU => hcl U (hsub hU)
  have hle : Cardinal.mk B₀ ≤ Cardinal.mk m.out := hcard.trans (Cardinal.mk_out m).ge
  obtain ⟨ι⟩ := (Cardinal.le_def _ _).1 hle
  -- the member of the base indexed by `s`, or the empty set if `s` is not in the image of `ι`
  let g : m.out → Set Y := Function.extend ι (fun U : B₀ => (U : Set Y)) (fun _ => ∅)
  have hgι : ∀ U : B₀, g (ι U) = U :=
    fun U => ι.injective.extend_apply _ _ _
  have hclopen : ∀ s, IsClopen (g s) := by
    intro s
    by_cases hs : ∃ U : B₀, ι U = s
    · obtain ⟨U, rfl⟩ := hs
      rw [hgι U]
      exact hcl₀ U U.2
    · rw [show g s = ∅ from Function.extend_apply' _ _ _ hs]
      exact isClopen_empty
  -- the indicator functions
  let fam : m.out → Y → TwoPoint := fun s y => if y ∈ g s then true else false
  have hchar : ∀ s y, fam s y = true ↔ y ∈ g s := by
    intro s y
    by_cases h : y ∈ g s
    · have e : fam s y = true := by
        simp [fam, h]
        rfl
      exact ⟨fun _ => h, fun _ => e⟩
    · have e : fam s y = false := by
        simp [fam, h]
        rfl
      exact ⟨fun h' => absurd (e.symm.trans h') Bool.false_ne_true, fun h' => absurd h' h⟩
  have hcont : ∀ s, Continuous (fam s) := fun s =>
    continuous_of_clopen_aux (hclopen s) (fam s) (fun y => hchar s y)
  have hsepc : FamilySeparatesPointsAndClosedSets (Y := fun _ : m.out => TwoPoint) fam := by
    intro x F hF hxF
    obtain ⟨U, hUB, hxU, hUF⟩ := (isBase_iff_forall_isNbhd.1 hB₀).2 x Fᶜ ⟨hF.isOpen_compl, hxF⟩
    have hgU : g (ι ⟨U, hUB⟩) = U := hgι ⟨U, hUB⟩
    have hTrue : ∀ y, y ∈ U → fam (ι ⟨U, hUB⟩) y = true := fun y hy =>
      (hchar _ y).2 (by rw [hgU]; exact hy)
    have hFalse : ∀ y, y ∉ U → fam (ι ⟨U, hUB⟩) y = false := fun y hy =>
      (Bool.eq_false_iff (b := fam (ι ⟨U, hUB⟩) y)).2 (fun h => hy (by
        have hm' := (hchar _ y).1 h
        rwa [hgU] at hm'))
    refine ⟨ι ⟨U, hUB⟩, ?_⟩
    intro hmem
    have hsub0 : fam (ι ⟨U, hUB⟩) '' F ⊆ {false} := by
      rintro _ ⟨y, hyF, rfl⟩
      exact Set.mem_singleton_iff.2 (hFalse y (fun hyU => hUF hyU hyF))
    have h0 := closure_minimal hsub0 isClosed_singleton hmem
    have h1 : fam (ι ⟨U, hUB⟩) x = false := Set.mem_singleton_iff.1 h0
    have h2 : fam (ι ⟨U, hUB⟩) x = true := hTrue x hxU
    rw [h2] at h1
    exact Bool.noConfusion (h1 : (true : Bool) = false)
  have hsep : FamilySeparatesPoints fam := by
    intro x y hxy
    obtain ⟨s, hs⟩ := hsepc x {y} isClosed_singleton (fun h => hxy (Set.mem_singleton_iff.1 h))
    refine ⟨s, fun h => hs ?_⟩
    rw [Set.image_singleton, h]
    exact subset_closure (Set.mem_singleton _)
  unfold IsEmbeddableIn
  exact ⟨diagonalMap fam, isEmbedding_diagonalMap_of_familySeparatesPointsAndClosedSets
    (Y := fun _ : m.out => TwoPoint) fam hcont hsep hsepc⟩

/-- Engelking 6.2.16. The Cantor cube `D^m` is universal, in the sense of 2.3.D.universal, for the
zero-dimensional spaces of weight `m`, where `m` is an infinite cardinal. -/
theorem cantorCube_isUniversalFor_zeroDimensional (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) :
    IsUniversalFor (fun (Y : Type u) [TopologicalSpace Y] => IsZeroDimensional Y ∧ weight Y = m)
      (CantorCube m) := by
  have hm0 : m ≠ 0 := (Cardinal.aleph0_pos.trans_le hm).ne'
  have hne : Nonempty m.out := Cardinal.mk_ne_zero_iff.1 (by rw [Cardinal.mk_out]; exact hm0)
  have hTPne : Nonempty TwoPoint := ⟨(false : TwoPoint)⟩
  have hTPfin : Finite TwoPoint := inferInstanceAs (Finite Bool)
  -- the Cantor cube is zero-dimensional: a product of clopen bases of the factors is a clopen base
  have hzd : IsZeroDimensional (CantorCube m) := by
    refine isZeroDimensional_iff.2 ⟨⟨fun _ => (false : TwoPoint)⟩, inferInstance, ?_⟩
    refine ZeroDimensionalSpace.of_isTopologicalBasis ?_
      (isTopologicalBasis_pi (T := fun _ : m.out => {C : Set TwoPoint | IsClopen C})
        (fun _ => zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.1 inferInstance))
    rintro S ⟨U, F, hU, rfl⟩
    have hU' : ∀ a ∈ F, IsClopen (U a) := fun a ha => hU a ha
    exact ⟨isClosed_set_pi fun a ha => (hU' a (Finset.mem_coe.1 ha)).isClosed,
      isOpen_set_pi F.finite_toSet fun a ha => (hU' a (Finset.mem_coe.1 ha)).isOpen⟩
  have hwULift : weight (ULift.{u} TwoPoint) ≤ m :=
    (weight_le_mk (X := ULift.{u} TwoPoint) isBase_isOpen).trans (Cardinal.mk_le_aleph0.trans hm)
  have hw : weight (CantorCube m) = m := by
    apply le_antisymm
    · -- transfer to the product of `ULift`-copies, which lie in the universe of the index set
      exact (weight_le_of_isEmbedding_aux_I6_2_16 (Homeomorph.piCongrRight
        (fun _ : m.out => (Homeomorph.ulift.{u, 0} (X := TwoPoint)).symm)).isEmbedding).trans
        (weight_pi_le_of_forall_weight_le hm (fun _ => hwULift) (Cardinal.mk_out m).le)
    · let _inst : TopologicalSpace m.out := ⊥
      have _disc : DiscreteTopology m.out := ⟨rfl⟩
      have hwD : weight m.out ≤ m := by
        have hset : {s : Set m.out | ∃ x, s = {x}} = Set.range (fun x : m.out => ({x} : Set m.out)) :=
          Set.ext fun s => ⟨fun ⟨x, hx⟩ => ⟨x, hx.symm⟩, fun ⟨x, hx⟩ => ⟨x, hx.symm⟩⟩
        have hb : IsBase {s : Set m.out | ∃ x, s = {x}} := by
          rw [hset]
          exact isBase_iff_isTopologicalBasis.2 (by
            rw [← hset]
            exact isTopologicalBasis_singletons m.out)
        exact (weight_le_mk hb).trans (Cardinal.mk_le_of_surjective (f := fun x : m.out =>
          (⟨{x}, x, rfl⟩ : {s : Set m.out | ∃ x, s = {x}})) (fun ⟨s, x, hx⟩ => ⟨x, Subtype.ext hx.symm⟩)
          |>.trans (Cardinal.mk_out m).le)
      obtain ⟨e, he⟩ := isEmbeddableIn_cantorCube_aux m m.out
        (isZeroDimensional_of_discrete_aux m.out) hwD
      obtain ⟨B, hB, hcardB⟩ := exists_isBase_mk_eq_weight (X := CantorCube m)
      -- each point of the discrete space is the preimage of a member of a base of the cube
      have key : ∀ x : m.out, ∃ V : Set (CantorCube m), V ∈ B ∧ e ⁻¹' V = {x} := by
        intro x
        obtain ⟨W, hWo, hWe⟩ := he.isInducing.isOpen_iff.1 (isOpen_discrete ({x} : Set m.out))
        have hxW : e x ∈ W := by
          have hx : x ∈ e ⁻¹' W := by
            rw [hWe]
            exact Set.mem_singleton x
          exact hx
        obtain ⟨V, hVB, hxV, hVW⟩ := (isBase_iff_forall_isNbhd.1 hB).2 (e x) W ⟨hWo, hxW⟩
        refine ⟨V, hVB, ?_⟩
        apply Set.Subset.antisymm
        · intro z hz
          have hzW : z ∈ e ⁻¹' W := Set.preimage_mono hVW hz
          rw [hWe] at hzW
          exact hzW
        · intro z hz
          rw [Set.mem_singleton_iff] at hz
          rw [hz]
          exact hxV
      choose g hgB hgpre using key
      have hinj : Function.Injective g := fun x y hxy => by
        have h : ({x} : Set m.out) = {y} := by
          rw [← hgpre x, ← hgpre y, hxy]
        exact Set.singleton_injective h
      have hle : Cardinal.mk m.out ≤ Cardinal.mk B :=
        Cardinal.mk_le_of_injective (f := fun x => (⟨g x, hgB x⟩ : B)) (fun x y hxy =>
          hinj (congrArg Subtype.val hxy))
      rw [Cardinal.mk_out] at hle
      rw [← hcardB]
      exact hle
  exact ⟨⟨hzd, hw⟩, fun Y _ hY => isEmbeddableIn_cantorCube_aux m Y hY.1 hY.2.le⟩

end Engelking

end I6_2_16

section I6_2_17

open Set Topology
namespace Engelking

universe u

open scoped Classical

/-- If `x` lies in an open set `W`, some member of the base `B` lies between them. -/
private theorem exists_mem_base_subset_aux {X : Type u} [TopologicalSpace X] {B : Set (Set X)}
    (hB : IsBase B) {W : Set X} (hW : IsOpen W) {x : X} (hx : x ∈ W) :
    ∃ U ∈ B, x ∈ U ∧ U ⊆ W := by
  obtain ⟨A, hAB, hWA⟩ := hB.2 W hW ⟨x, hx⟩
  have hxA : x ∈ ⋃₀ A := by rw [← hWA]; exact hx
  obtain ⟨U, hUA, hxU⟩ := Set.mem_sUnion.1 hxA
  refine ⟨U, hAB hUA, hxU, ?_⟩
  rw [hWA]
  exact Set.subset_sUnion_of_mem hUA

/-- In a `T₁`-space, a base separates a point from any other point. -/
private theorem exists_mem_base_not_mem_aux {X : Type u} [TopologicalSpace X] [T1Space X]
    {B : Set (Set X)} (hB : IsBase B) {x y : X} (hxy : x ≠ y) :
    ∃ U ∈ B, x ∈ U ∧ y ∉ U := by
  obtain ⟨U, hU, hxU, hUsub⟩ :=
    exists_mem_base_subset_aux hB isOpen_compl_singleton (Set.mem_compl_singleton_iff.2 hxy)
  exact ⟨U, hU, hxU, fun hyU => hUsub hyU (Set.mem_singleton y)⟩

private instance finite_twoPoint_aux : Finite TwoPoint := inferInstanceAs (Finite Bool)

/-- A space of finite weight is finite when it is `T₁`. -/
private theorem finite_of_weight_lt_aleph0_aux_I6_2_17 {X : Type u} [TopologicalSpace X] [T1Space X]
    {m : Cardinal.{u}} (hw : weight X = m) (hm : m < Cardinal.aleph0) : Finite X := by
  obtain ⟨B, hB, hcard⟩ := exists_isBase_mk_eq_weight (X := X)
  have hfinB : Finite B := Cardinal.lt_aleph0_iff_finite.1 (by rw [hcard, hw]; exact hm)
  refine Finite.of_injective (fun x : X => ({U : B | x ∈ (U : Set X)} : Set B)) ?_
  intro x y hxy
  by_contra hne
  obtain ⟨U, hU, hxU, hyU⟩ := exists_mem_base_not_mem_aux hB hne
  have hxy' : ({U : B | x ∈ (U : Set X)} : Set B) = {U : B | y ∈ (U : Set X)} := hxy
  have h3 : x ∈ U ↔ y ∈ U := by
    have h4 : (⟨U, hU⟩ : B) ∈ ({U : B | x ∈ (U : Set X)} : Set B) ↔
        (⟨U, hU⟩ : B) ∈ ({U : B | y ∈ (U : Set X)} : Set B) := by
      rw [hxy']
    exact h4
  exact hyU (h3.1 hxU)

/-- The weight of a subspace is at most the weight of the ambient space. -/
private theorem weight_le_of_isEmbedding_aux_I6_2_17 {A Z : Type u} [TopologicalSpace A]
    [TopologicalSpace Z] (f : A → Z) (hf : Topology.IsEmbedding f) : weight A ≤ weight Z := by
  obtain ⟨T, hT, hTcard⟩ := exists_isBase_mk_eq_weight (X := Z)
  have hTB : TopologicalSpace.IsTopologicalBasis T := isBase_iff_isTopologicalBasis.1 hT
  have hA : IsBase ((preimage f) '' T) :=
    isBase_iff_isTopologicalBasis.2 (hf.isInducing.isTopologicalBasis hTB)
  calc weight A ≤ Cardinal.mk ((preimage f) '' T) := weight_le_mk hA
    _ ≤ Cardinal.mk T := Cardinal.mk_image_le
    _ = weight Z := hTcard

/-- The two-point discrete space, lifted to the universe `u`, has weight at most `ℵ₀`. -/
private theorem weight_uliftTwoPoint_le_aleph0_aux :
    weight (ULift.{u} TwoPoint) ≤ Cardinal.aleph0 := by
  have : Finite (ULift.{u} TwoPoint) := Finite.of_equiv TwoPoint Equiv.ulift.symm
  refine weight_le_iff.2 ⟨{s | ∃ x : ULift.{u} TwoPoint, (s : Set (ULift.{u} TwoPoint)) = {x}},
    isBase_iff_isTopologicalBasis.2 (isTopologicalBasis_singletons (ULift.{u} TwoPoint)), ?_⟩
  exact Cardinal.mk_le_aleph0

/-- Distinct values of the two-point space. -/
private theorem twoPoint_ne_aux : (true : TwoPoint) ≠ (false : TwoPoint) :=
  fun h => Bool.noConfusion h

/-- The characteristic function of a clopen set is continuous into the two-point space. -/
private theorem continuous_ite_mem_aux {X : Type u} [TopologicalSpace X] {V : Set X}
    (hV : IsClopen V) :
    Continuous (fun x : X => if x ∈ V then (true : TwoPoint) else (false : TwoPoint)) := by
  rw [continuous_discrete_rng]
  intro c
  cases c
  · have h : (fun x : X => if x ∈ V then (true : TwoPoint) else (false : TwoPoint)) ⁻¹'
        {(false : TwoPoint)} = Vᶜ := by
      ext x
      by_cases hx : x ∈ V <;> simp [hx]
    rw [h]
    exact hV.1.isOpen_compl
  · have h : (fun x : X => if x ∈ V then (true : TwoPoint) else (false : TwoPoint)) ⁻¹'
        {(true : TwoPoint)} = V := by
      ext x
      by_cases hx : x ∈ V <;> simp [hx]
    rw [h]
    exact hV.2

/-- Engelking 6.2.17. Every zero-dimensional space `X` of weight `m` has a zero-dimensional
compactification (in the sense of 3.5.D.compactification) which also has weight `m`. -/
theorem exists_isZeroDimensional_compactification_weight {X : Type u} [TopologicalSpace X]
    (hX : IsZeroDimensional X) (m : Cardinal.{u}) (hm : weight X = m) :
    ∃ K : Compactification X, IsZeroDimensional K.Y ∧ weight K.Y = m := by
  obtain ⟨hne, hT1, B, hB, hcl⟩ := id hX
  by_cases hfin : m < Cardinal.aleph0
  · -- finite weight: the space is finite, hence compact, and it is its own compactification
    have : Finite X := finite_of_weight_lt_aleph0_aux_I6_2_17 hm hfin
    have : DiscreteTopology X := Finite.instDiscreteTopology
    refine ⟨{ Y := X, c := id, isEmbedding := Topology.IsEmbedding.id, dense := denseRange_id },
      hX, hm⟩
  · -- infinite weight: embed `X` in a Cantor cube of weight `m`, and take the closure of the image
    have hℵ : Cardinal.aleph0 ≤ m := not_lt.1 hfin
    have hmne : m ≠ 0 := ne_of_gt (lt_of_lt_of_le Cardinal.aleph0_pos hℵ)
    obtain ⟨B₀, hB₀, hcard, hsub⟩ := exists_isBase_subset_card_le_of_weight_le hm.le hB
    have hle : Cardinal.mk B₀ ≤ Cardinal.mk m.out := by
      rw [Cardinal.mk_out]
      exact hcard
    obtain ⟨e⟩ := (Cardinal.le_def _ _).1 hle
    have hcl₀ : ∀ U ∈ B₀, IsClopen U := fun U hU => hcl U (hsub hU)
    obtain ⟨V, hV⟩ : ∃ V : m.out → Set X,
        ∀ s x, x ∈ V s ↔ ∃ b : B₀, e b = s ∧ x ∈ (b : Set X) :=
      ⟨fun s => {x | ∃ b : B₀, e b = s ∧ x ∈ (b : Set X)}, fun s x => Iff.rfl⟩
    have hVe : ∀ b : B₀, V (e b) = (b : Set X) := by
      intro b
      ext x
      rw [hV]
      constructor
      · rintro ⟨b', hb', hx⟩
        have hbb : b' = b := e.injective hb'
        rw [hbb] at hx
        exact hx
      · intro hx
        exact ⟨b, rfl, hx⟩
    have hVclopen : ∀ s, IsClopen (V s) := by
      intro s
      by_cases h : ∃ b : B₀, e b = s
      · obtain ⟨b, rfl⟩ := h
        rw [hVe b]
        exact hcl₀ _ b.2
      · have hempty : V s = ∅ := by
          ext x
          simp only [hV, Set.mem_empty_iff_false, iff_false]
          rintro ⟨b, hb, -⟩
          exact h ⟨b, hb⟩
        rw [hempty]
        exact isClopen_empty
    obtain ⟨f, hf⟩ : ∃ f : m.out → X → ULift.{u} TwoPoint,
        ∀ s x, f s x = ULift.up (if x ∈ V s then (true : TwoPoint) else (false : TwoPoint)) :=
      ⟨fun s x => ULift.up (if x ∈ V s then (true : TwoPoint) else (false : TwoPoint)),
        fun _ _ => rfl⟩
    have hfc : ∀ s, Continuous (f s) := by
      intro s
      have hfs : f s = fun x : X =>
          ULift.up (if x ∈ V s then (true : TwoPoint) else (false : TwoPoint)) :=
        funext (hf s)
      rw [hfs]
      exact continuous_uliftUp.comp (continuous_ite_mem_aux (hVclopen s))
    have hsep : FamilySeparatesPoints f := by
      intro x y hxy
      obtain ⟨U, hU, hxU, hyU⟩ := exists_mem_base_not_mem_aux hB₀ hxy
      refine ⟨e ⟨U, hU⟩, ?_⟩
      have hVU : V (e ⟨U, hU⟩) = U := hVe ⟨U, hU⟩
      have h1 : x ∈ V (e ⟨U, hU⟩) := by rw [hVU]; exact hxU
      have h2 : y ∉ V (e ⟨U, hU⟩) := by rw [hVU]; exact hyU
      have e1 : f (e ⟨U, hU⟩) x = ULift.up (true : TwoPoint) := by
        rw [hf]
        simp only [h1, ↓reduceIte]
        rfl
      have e2 : f (e ⟨U, hU⟩) y = ULift.up (false : TwoPoint) := by
        rw [hf]
        simp only [h2, ↓reduceIte]
        rfl
      rw [e1, e2]
      intro h
      exact twoPoint_ne_aux (ULift.up.inj h)
    have hsepc : FamilySeparatesPointsAndClosedSets f := by
      intro x F hF hxF
      obtain ⟨U, hU, hxU, hUF⟩ := exists_mem_base_subset_aux hB₀ hF.isOpen_compl hxF
      refine ⟨e ⟨U, hU⟩, ?_⟩
      have hVU : V (e ⟨U, hU⟩) = U := hVe ⟨U, hU⟩
      have h1 : x ∈ V (e ⟨U, hU⟩) := by rw [hVU]; exact hxU
      have hfx : f (e ⟨U, hU⟩) x = ULift.up (true : TwoPoint) := by
        rw [hf]
        simp only [h1, ↓reduceIte]
        rfl
      have hsub' : f (e ⟨U, hU⟩) '' F ⊆ {ULift.up (false : TwoPoint)} := by
        rintro _ ⟨y, hyF, rfl⟩
        have h2 : y ∉ V (e ⟨U, hU⟩) := by
          rw [hVU]
          intro hyU
          exact (hUF hyU) hyF
        have e2 : f (e ⟨U, hU⟩) y = ULift.up (false : TwoPoint) := by
          rw [hf]
          simp only [h2, ↓reduceIte]
          rfl
        rw [e2]
        exact Set.mem_singleton _
      intro hmem
      have hcl' := closure_minimal hsub' isClosed_singleton hmem
      rw [hfx] at hcl'
      exact twoPoint_ne_aux (ULift.up.inj (Set.mem_singleton_iff.1 hcl'))
    have hemb : Topology.IsEmbedding (diagonalMap f) :=
      isEmbedding_diagonalMap_of_familySeparatesPointsAndClosedSets f hfc hsep hsepc
    obtain ⟨Φ, hΦemb⟩ : ∃ Φ : X → (m.out → ULift.{u} TwoPoint), Topology.IsEmbedding Φ :=
      ⟨diagonalMap f, hemb⟩
    have hΦR : ∀ x, Φ x ∈ closure (Set.range Φ) := fun x =>
      subset_closure (Set.mem_range_self x)
    have hcemb : Topology.IsEmbedding
        (fun x : X => (⟨Φ x, hΦR x⟩ : closure (Set.range Φ))) :=
      hΦemb.codRestrict (closure (Set.range Φ)) hΦR
    have : Finite (ULift.{u} TwoPoint) := Finite.of_equiv TwoPoint Equiv.ulift.symm
    have : CompactSpace (ULift.{u} TwoPoint) := inferInstance
    have : CompactSpace (m.out → ULift.{u} TwoPoint) := inferInstance
    have : CompactSpace (closure (Set.range Φ)) :=
      isCompact_iff_compactSpace.1 isClosed_closure.isCompact
    have hne_out : Nonempty m.out := Cardinal.mk_ne_zero_iff.1 (by rw [Cardinal.mk_out]; exact hmne)
    have hCZD : IsZeroDimensional (m.out → ULift.{u} TwoPoint) :=
      (isZeroDimensional_pi_iff hne_out (fun _ : m.out => ULift.{u} TwoPoint)
        (fun _ => ⟨ULift.up (false : TwoPoint)⟩)).2
        (fun _ => isZeroDimensional_iff.2 ⟨⟨ULift.up (false : TwoPoint)⟩, inferInstance, inferInstance⟩)
    have hRZD : IsZeroDimensional (closure (Set.range Φ)) :=
      isZeroDimensional_subtype_of_isZeroDimensional hCZD _ ⟨Φ hne.some, hΦR hne.some⟩
    have hwC : weight (m.out → ULift.{u} TwoPoint) ≤ m :=
      weight_pi_le_of_forall_weight_le (X := fun _ : m.out => ULift.{u} TwoPoint) hℵ
        (fun _ => weight_uliftTwoPoint_le_aleph0_aux.trans hℵ) (Cardinal.mk_out m).le
    refine ⟨⟨closure (Set.range Φ), (fun x : X => (⟨Φ x, hΦR x⟩ : closure (Set.range Φ))),
      hcemb, ?_⟩, hRZD, ?_⟩
    · have himg : Subtype.val '' Set.range (fun x : X => (⟨Φ x, hΦR x⟩ : closure (Set.range Φ)))
          = Set.range Φ := by
        ext y
        constructor
        · rintro ⟨_, ⟨x, rfl⟩, rfl⟩
          exact ⟨x, rfl⟩
        · rintro ⟨x, rfl⟩
          exact ⟨_, ⟨x, rfl⟩, rfl⟩
      rw [denseRange_iff_closure_range,
        Topology.IsEmbedding.subtypeVal.closure_eq_preimage_closure_image, himg]
      exact Subtype.coe_preimage_self _
    · apply le_antisymm
      · exact (weight_le_of_isEmbedding_aux_I6_2_17 Subtype.val Topology.IsEmbedding.subtypeVal).trans hwC
      · calc m = weight X := hm.symm
          _ ≤ weight (closure (Set.range Φ)) :=
            weight_le_of_isEmbedding_aux_I6_2_17 (fun x : X => (⟨Φ x, hΦR x⟩ : closure (Set.range Φ)))
              hcemb

end Engelking

end I6_2_17

section I6_2_18

open Set Topology
namespace Engelking

universe u

/-- LOCAL DEF (Engelking 4.2.12, 4.2.D.baire-space): the Baire space of weight `m`, `B(m) = [D(m)]^{ℵ₀}`, the
countable product of the discrete space `D(m)`. Not in the glossary (see `docs/glossary/6.2.md`, gap for B(m)). -/
abbrev BaireSpaceOfWeightCh6 (m : Cardinal.{u}) : Type u := ℕ → DiscreteSpace m

/-! ## Private helpers -/

/-- Zero-dimensionality is invariant under homeomorphisms. -/
private theorem aux618_zd_of_homeo {A B : Type u} [TopologicalSpace A] [TopologicalSpace B] (e : A ≃ₜ B)
    (hA : IsZeroDimensional A) : IsZeroDimensional B := by
  obtain ⟨hne, ht1, hZ⟩ := isZeroDimensional_iff.1 hA
  have hT1 : T1Space B := e.symm.isEmbedding.t1Space
  refine isZeroDimensional_iff.2 ⟨⟨e hne.some⟩, hT1, ?_⟩
  refine ZeroDimensionalSpace.of_isTopologicalBasis ?_
    (e.symm.isInducing.isTopologicalBasis (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.1 hZ))
  rintro _ ⟨C, hC, rfl⟩
  exact IsClopen.preimage hC e.symm.continuous

/-- A strongly zero-dimensional space is zero-dimensional (the clopen sets form a base). -/
private theorem aux618_zd_of_szd {X : Type u} [TopologicalSpace X] (hX : IsStronglyZeroDimensional X) :
    IsZeroDimensional X := by
  obtain ⟨hne, hT, hsz⟩ := hX
  obtain ⟨ht1, hcr⟩ := hT
  have clopen_between : ∀ (x : X) (U : Set X), IsOpen U → x ∈ U →
      ∃ C : Set X, IsClopen C ∧ x ∈ C ∧ C ⊆ U := by
    intro x U hU hxU
    obtain ⟨f, hf, hf0, hf1⟩ := hcr x Uᶜ hU.isClosed_compl (fun h => h hxU)
    classical
    have hA : IsFunctionallyOpen {y : X | f y ≠ 1} := by
      refine ⟨fun y => unitInterval.symm (f y), unitInterval.continuous_symm.comp hf, ?_⟩
      ext y
      simp only [Set.mem_compl_iff, Set.mem_ofPred_eq, not_not, Set.mem_preimage, Set.mem_singleton_iff]
      constructor
      · intro h
        rw [h]
        exact unitInterval.symm_one
      · intro h
        apply Subtype.ext
        have h2 : (1 : ℝ) - (f y : ℝ) = 0 := by
          have := congrArg Subtype.val h
          simpa [unitInterval.coe_symm_eq] using this
        show (f y : ℝ) = 1
        linarith
    have hB : IsFunctionallyOpen {y : X | f y ≠ 0} := by
      refine ⟨f, hf, ?_⟩
      ext y
      simp
    have hcov : IsFunctionallyOpenCover ![{y : X | f y ≠ 1}, {y : X | f y ≠ 0}] := by
      refine ⟨?_, fun s => ?_⟩
      · refine Set.eq_univ_of_forall fun y => Set.mem_iUnion.2 ?_
        by_cases h : f y = 0
        · exact ⟨0, by simp [h]⟩
        · exact ⟨1, by simpa using h⟩
      · fin_cases s
        · exact hA
        · exact hB
    obtain ⟨m, V, ⟨hVcov, hVop⟩, hVref, hVdisj⟩ := hsz 2 _ hcov
    obtain ⟨i, hi⟩ := (isCover_iff_forall_exists.1 hVcov) x
    have hclosed : IsClosed (V i) := by
      rw [← isOpen_compl_iff]
      have heq : (V i)ᶜ = ⋃ j ∈ ({j : Fin m | j ≠ i} : Set (Fin m)), V j := by
        ext y
        simp only [Set.mem_compl_iff, Set.mem_iUnion, Set.mem_ofPred_eq, exists_prop]
        constructor
        · intro hy
          obtain ⟨j, hj⟩ := (isCover_iff_forall_exists.1 hVcov) y
          refine ⟨j, fun h => hy (h ▸ hj), hj⟩
        · rintro ⟨j, hji, hyj⟩ hyi
          have hd : Disjoint (V j) (V i) := Set.disjoint_iff_inter_eq_empty.2 (hVdisj j i hji)
          exact Set.disjoint_left.1 hd hyj hyi
      rw [heq]
      exact isOpen_biUnion fun j _ => hVop j
    have hsub : V i ⊆ U := by
      obtain ⟨s, hs⟩ := hVref i
      intro y hy
      by_contra hyU
      fin_cases s
      · have h1 : f y = 1 := hf1 y hyU
        exact (hs hy : f y ≠ 1) h1
      · have h1 : f x = 0 := hf0
        have hxV : x ∈ V i := hi
        exact (hs hxV : f x ≠ 0) h1
    exact ⟨V i, ⟨hclosed, hVop i⟩, hi, hsub⟩
  refine ⟨hne, ht1, {C : Set X | IsClopen C}, isBase_iff_isTopologicalBasis.2
    (TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun C hC => hC.isOpen) fun a u ha hu => ?_), fun C hC => hC⟩
  obtain ⟨C, hC, haC, hCu⟩ := clopen_between a u hu ha
  exact ⟨C, hC, haC, hCu⟩

/-- A discrete space that is non-empty is zero-dimensional, via strong zero-dimensionality. -/
private theorem aux618_zd_of_discrete {X : Type u} [TopologicalSpace X] [DiscreteTopology X]
    (hne : Nonempty X) : IsZeroDimensional X := by
  refine ⟨hne, ⟨fun x => isClosed_discrete _⟩, {C : Set X | IsClopen C}, isBase_iff_isTopologicalBasis.2
    (TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun C hC => hC.isOpen) fun a u ha hu => ?_), fun C hC => hC⟩
  exact ⟨{a}, isClopen_discrete _, Set.mem_singleton a, Set.singleton_subset_iff.2 ha⟩

/-- A subsingleton non-empty space is zero-dimensional. -/
private theorem aux618_zd_of_subsingleton {X : Type} [TopologicalSpace X] [Subsingleton X] [Nonempty X] :
    IsZeroDimensional X := by
  refine ⟨inferInstance, ⟨fun x => ?_⟩, {Set.univ}, isBase_iff_isTopologicalBasis.2
    (TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun U hU => by rw [Set.mem_singleton_iff.1 hU]; exact isOpen_univ)
      fun a u ha hu => ⟨Set.univ, Set.mem_singleton _, Set.mem_univ a, fun z _ => by
        rw [Subsingleton.elim z a]; exact ha⟩), fun U hU => by
    rw [Set.mem_singleton_iff.1 hU]; exact isClopen_univ⟩
  have : ({x} : Set X) = Set.univ := Set.eq_univ_of_forall fun y => Subsingleton.elim y x
  rw [this]
  exact isClosed_univ

/-- The homeomorphism between the subspace of `X` lying in `A` and the subspace of `ℝ` of points of `I` with
the predicate `P`. -/
private def aux618_unitHomeo (P : ℝ → Prop) :
    ↥{t : unitInterval | P (t : ℝ)} ≃ₜ ↥{y : ℝ | y ∈ unitInterval ∧ P y} where
  toFun t := ⟨(t.1 : ℝ), t.1.2, t.2⟩
  invFun y := ⟨⟨y.1, y.2.1⟩, y.2.2⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := Continuous.subtype_mk (continuous_subtypeVal.comp continuous_subtypeVal) _
  continuous_invFun := Continuous.subtype_mk (Continuous.subtype_mk continuous_subtypeVal _) _

/-- The subspace of unit-interval points satisfying `P` is zero-dimensional when the corresponding subspace of
`ℝ` is. -/
private theorem aux618_zd_unitInterval (P : ℝ → Prop)
    (hP : IsZeroDimensional ↥{y : ℝ | y ∈ unitInterval ∧ P y}) :
    IsZeroDimensional ↥{t : unitInterval | P (t : ℝ)} :=
  aux618_zd_of_homeo (aux618_unitHomeo P).symm hP

/-- The subspace of `X^S` of points with all coordinates in `A` is zero-dimensional. -/
private theorem aux618_zd_setPi {S : Type} {X : Type} [TopologicalSpace X] (A : Set X)
    (hA : IsZeroDimensional ↥A) (hne : A.Nonempty) :
    IsZeroDimensional ↥{x : S → X | ∀ s, x s ∈ A} := by
  rcases isEmpty_or_nonempty S with hS | hS
  · have : Nonempty ↥{x : S → X | ∀ s, x s ∈ A} := ⟨⟨fun s => hne.some, fun s => hne.some_mem⟩⟩
    exact aux618_zd_of_subsingleton
  · let e : ↥{x : S → X | ∀ s, x s ∈ A} ≃ₜ (S → ↥A) :=
      { toFun := fun x s => ⟨x.1 s, x.2 s⟩
        invFun := fun y => ⟨fun s => (y s).1, fun s => (y s).2⟩
        left_inv := fun _ => rfl
        right_inv := fun _ => rfl
        continuous_toFun := continuous_pi fun s =>
          Continuous.subtype_mk ((continuous_apply s).comp continuous_subtypeVal) _
        continuous_invFun := Continuous.subtype_mk
          (continuous_pi fun s => continuous_subtypeVal.comp (continuous_apply s)) _ }
    exact aux618_zd_of_homeo e.symm
      ((isZeroDimensional_pi_iff hS (fun _ : S => ↥A) (fun _ => hne.to_subtype)).2 (fun _ => hA))

/-- No interval lies in a set all of whose points are rational. -/
private theorem aux618_noInterval_of_rat {M : Set ℝ} (h : ∀ y ∈ M, ∃ q : ℚ, y = (q : ℝ)) :
    ∀ I : Set ℝ, I.OrdConnected → I.Nontrivial → ¬ I ⊆ M := by
  intro I hI hnt hsub
  obtain ⟨a, ha, b, hb, hab⟩ := hnt.exists_lt
  obtain ⟨r, hr, har, hrb⟩ := exists_irrational_btwn hab
  have hrM : r ∈ M := hsub (hI.out ha hb ⟨har.le, hrb.le⟩)
  obtain ⟨q, hq⟩ := h r hrM
  exact hr ⟨q, hq.symm⟩

/-- No interval lies in a set all of whose points are irrational. -/
private theorem aux618_noInterval_of_irr {M : Set ℝ} (h : ∀ y ∈ M, Irrational y) :
    ∀ I : Set ℝ, I.OrdConnected → I.Nontrivial → ¬ I ⊆ M := by
  intro I hI hnt hsub
  obtain ⟨a, ha, b, hb, hab⟩ := hnt.exists_lt
  obtain ⟨q, har, hrb⟩ := exists_rat_btwn hab
  have hqM : (q : ℝ) ∈ M := hsub (hI.out ha hb ⟨har.le, hrb.le⟩)
  exact h _ hqM ⟨q, rfl⟩

/-- Engelking 6.2.18. Every non-empty discrete space is strongly zero-dimensional. -/
theorem isStronglyZeroDimensional_of_discrete {X : Type u} [TopologicalSpace X] [DiscreteTopology X]
    (hne : Nonempty X) : IsStronglyZeroDimensional X := by
  classical
  have hT : IsTychonoff X := by
    refine ⟨⟨fun x => isClosed_discrete _⟩, fun x F _ hx => ⟨fun y => if y = x then 0 else 1, ?_, by simp, ?_⟩⟩
    · exact _root_.continuous_of_discreteTopology
    · intro y hy
      have : y ≠ x := fun h => hx (h ▸ hy)
      simp [this]
  refine ⟨hne, hT, ?_⟩
  intro k U hU
  refine ⟨k, fun i => {y | y ∈ U i ∧ ∀ j : Fin k, j.val < i.val → y ∉ U j},
    ⟨?_, fun i => isOpen_discrete _⟩, fun i => ⟨i, fun y hy => hy.1⟩, ?_⟩
  · refine (isCover_iff_forall_exists).2 fun y => ?_
    obtain ⟨i, hi⟩ := (isCover_iff_forall_exists.1 hU.1) y
    have hex : ∃ n : ℕ, ∃ h : n < k, y ∈ U ⟨n, h⟩ := ⟨i.val, i.isLt, hi⟩
    refine ⟨⟨Nat.find hex, (Nat.find_spec hex).1⟩, (Nat.find_spec hex).2, fun j hj hyj => ?_⟩
    exact Nat.find_min hex hj ⟨j.isLt, hyj⟩
  · intro i j hij
    have hne' : i.val ≠ j.val := fun h => hij (Fin.ext h)
    refine Set.eq_empty_iff_forall_notMem.2 fun y hy => ?_
    rcases Nat.lt_or_gt_of_ne hne' with h | h
    · exact hy.2.2 i h hy.1.1
    · exact hy.1.2 j h hy.2.1

/-- Engelking 6.2.18. The space `W` of ordinal numbers up to `ω₁` is compact. -/
theorem isCompactSpace_ordinalW : Engelking.IsCompactSpace OrdinalW := by
  exact ordinalW_isCompactSpace

/-- `ordinalWZero` is the least point of `W`. -/
private theorem aux618_zero_le_W (x : OrdinalW) : ordinalWZero ≤ x := by
  show (0 : Ordinal) ≤ x.1
  exact zero_le

/-- Every set `{z | z ≤ y}` is open in `W`. -/
private theorem aux618_isOpen_le_W (y : OrdinalW) : IsOpen {z : OrdinalW | z ≤ y} := by
  rw [isOpen_iff_forall_mem_open]
  intro w hw
  by_cases h0 : w = ordinalWZero
  · refine ⟨{ordinalWZero}, fun z hz => ?_, ordinalWBase_isBase.1 {ordinalWZero} (Or.inr rfl),
      Set.mem_singleton_iff.2 h0⟩
    rw [Set.mem_singleton_iff.1 hz]
    exact aux618_zero_le_W y
  · have hlt : ordinalWZero < w := lt_of_le_of_ne (aux618_zero_le_W w) (fun e => h0 e.symm)
    exact ⟨{z : OrdinalW | ordinalWZero < z ∧ z ≤ w}, fun z hz => le_trans hz.2 hw,
      ordinalWBase_isBase.1 {z : OrdinalW | ordinalWZero < z ∧ z ≤ w}
        (Or.inl ⟨ordinalWZero, w, hlt, rfl⟩), hlt, le_rfl⟩

/-- Every set `{z | x < z}` is open in `W`. -/
private theorem aux618_isOpen_gt_W (x : OrdinalW) : IsOpen {z : OrdinalW | x < z} := by
  rw [isOpen_iff_forall_mem_open]
  intro w hw
  exact ⟨{z : OrdinalW | x < z ∧ z ≤ w}, fun z hz => hz.1,
    ordinalWBase_isBase.1 {z : OrdinalW | x < z ∧ z ≤ w} (Or.inl ⟨x, w, hw, rfl⟩), hw, le_rfl⟩

/-- The segments `(y, x]` of `W` are closed. -/
private theorem aux618_isClosed_segment_W (y x : OrdinalW) :
    IsClosed {z : OrdinalW | y < z ∧ z ≤ x} := by
  rw [← isOpen_compl_iff]
  have h : ({z : OrdinalW | y < z ∧ z ≤ x} : Set OrdinalW)ᶜ = {z | z ≤ y} ∪ {z | x < z} := by
    ext z
    constructor
    · intro hz
      by_cases h1 : z ≤ y
      · exact Or.inl h1
      · exact Or.inr (not_le.1 fun h2 => hz ⟨not_le.1 h1, h2⟩)
    · rintro (h1 | h1) ⟨h2, h3⟩
      · exact absurd h2 (not_lt.2 h1)
      · exact absurd h3 (not_le.2 h1)
  rw [h]
  exact (aux618_isOpen_le_W y).union (aux618_isOpen_gt_W x)

/-- Engelking 6.2.18. The space `W` of ordinal numbers up to `ω₁` is zero-dimensional. -/
theorem isZeroDimensional_ordinalW : IsZeroDimensional OrdinalW := by
  have : T2Space OrdinalW := ordinalW_t2Space
  refine ⟨⟨ordinalWZero⟩, inferInstance, ordinalWBase, ordinalWBase_isBase, ?_⟩
  rintro U (⟨y, x, h, rfl⟩ | rfl)
  · exact ⟨aux618_isClosed_segment_W y x, ordinalWBase_isBase.1 _ (Or.inl ⟨y, x, h, rfl⟩)⟩
  · exact ⟨isClosed_singleton, ordinalWBase_isBase.1 _ (Or.inr rfl)⟩

/-- Engelking 6.2.18. The space `W` of ordinal numbers up to `ω₁` is strongly zero-dimensional. -/
theorem isStronglyZeroDimensional_ordinalW : IsStronglyZeroDimensional OrdinalW := by
  obtain ⟨h2, h3⟩ := ordinalW_isCompactSpace
  exact isStronglyZeroDimensional_of_isZeroDimensional_of_isLindelofSpace isZeroDimensional_ordinalW
    (isLindelofSpace_iff_mathlib.2 ⟨inferInstance, inferInstance⟩)

/-- Engelking 6.2.18. The subspace `W₀` of countable ordinal numbers is strongly zero-dimensional. -/
theorem isStronglyZeroDimensional_ordinalW0 : IsStronglyZeroDimensional ↥ordinalW0 := by
  refine isStronglyZeroDimensional_subtype_of_extendable isStronglyZeroDimensional_ordinalW ordinalW0
    ⟨ordinalWZero, ?_⟩ ordinalW0_continuous_extendable
  exact (Ordinal.omega_pos 1).ne

/-! Helpers for the Sorgenfrey line (as in the project's proof of 3.8.14). -/

/-- The same set of reals, read with the Sorgenfrey topology. -/
private abbrev aux618_sSet (A : Set ℝ) : Set SorgenfreyLine := A

/-- An open set `W` of the Sorgenfrey line contains some `[x, q[` around each of its points. -/
private lemma aux618_sorg_isOpen_of (W : Set ℝ) (hW : ∀ y ∈ W, ∃ r : ℚ, y < r ∧ Ico y (r : ℝ) ⊆ W) :
    IsOpen (aux618_sSet W) := by
  rw [isOpen_sorgenfreyLine_iff]
  refine ⟨{I | I ∈ sorgenfreyBase ∧ I ⊆ W}, fun I hI => hI.1, ?_⟩
  refine Set.ext fun (y : ℝ) => ?_
  constructor
  · intro hy
    obtain ⟨r, hyr, hsub⟩ := hW y hy
    exact mem_sUnion.2 ⟨@Ico ℝ _ y (r : ℝ), ⟨⟨y, r, hyr, rfl⟩, hsub⟩, ⟨le_rfl, hyr⟩⟩
  · intro hy
    obtain ⟨I, ⟨-, hIW⟩, hyI⟩ := mem_sUnion.1 hy
    exact hIW hyI

private lemma aux618_sorg_isOpen_Ico (x : ℝ) (q : ℚ) : IsOpen (aux618_sSet (Ico x (q : ℝ))) :=
  aux618_sorg_isOpen_of _ fun _ hy => ⟨q, hy.2, fun _ hz => ⟨le_trans hy.1 hz.1, hz.2⟩⟩

private lemma aux618_sorg_isClosed_Ico (x : ℝ) (q : ℚ) :
    IsClosed (aux618_sSet (Ico x (q : ℝ))) := by
  refine isOpen_compl_iff.1 (aux618_sorg_isOpen_of (Ico x (q : ℝ))ᶜ fun y hy => ?_)
  by_cases h : y < x
  · obtain ⟨r, hyr, hrx⟩ := exists_rat_btwn h
    refine ⟨r, hyr, fun z hz hzI => ?_⟩
    linarith [hz.2, hzI.1]
  · have hq : (q : ℝ) ≤ y := le_of_not_gt fun hlt => hy ⟨not_lt.1 h, hlt⟩
    obtain ⟨r, hyr⟩ := exists_rat_gt y
    refine ⟨r, hyr, fun z hz hzI => ?_⟩
    linarith [hz.1, hzI.2]

private lemma aux618_sorg_isClosed_singleton (x : ℝ) : IsClosed (aux618_sSet ({x} : Set ℝ)) := by
  refine isOpen_compl_iff.1 (aux618_sorg_isOpen_of ({x} : Set ℝ)ᶜ fun y hy => ?_)
  have hyx : y ≠ x := hy
  rcases lt_or_gt_of_ne hyx with h | h
  · obtain ⟨r, hyr, hrx⟩ := exists_rat_btwn h
    refine ⟨r, hyr, fun z hz hzx => ?_⟩
    have := Set.mem_singleton_iff.1 hzx
    linarith [hz.2]
  · obtain ⟨r, hyr⟩ := exists_rat_gt y
    refine ⟨r, hyr, fun z hz hzx => ?_⟩
    have := Set.mem_singleton_iff.1 hzx
    linarith [hz.1]

/-- Engelking 6.2.18. The Sorgenfrey line is zero-dimensional. -/
theorem isZeroDimensional_sorgenfreyLine : IsZeroDimensional SorgenfreyLine := by
  refine ⟨⟨(0 : ℝ)⟩, ⟨fun x => aux618_sorg_isClosed_singleton x⟩, sorgenfreyBase, isBase_sorgenfreyBase, ?_⟩
  rintro U ⟨x, q, -, hU⟩
  have hU' : U = aux618_sSet (Ico x (q : ℝ)) := hU
  rw [hU']
  exact ⟨aux618_sorg_isClosed_Ico x q, aux618_sorg_isOpen_Ico x q⟩

/-- Engelking 6.2.18. The Sorgenfrey line is a Lindelöf space. -/
theorem isLindelofSpace_sorgenfreyLine' : IsLindelofSpace SorgenfreyLine := by
  exact isLindelofSpace_sorgenfreyLine

/-- Engelking 6.2.18. The Sorgenfrey line is strongly zero-dimensional. -/
theorem isStronglyZeroDimensional_sorgenfreyLine : IsStronglyZeroDimensional SorgenfreyLine := by
  exact isStronglyZeroDimensional_of_isZeroDimensional_of_isLindelofSpace isZeroDimensional_sorgenfreyLine
    isLindelofSpace_sorgenfreyLine'

/-- Engelking 6.2.18. A non-empty zero-dimensional subspace of the real line contains no nondegenerate
interval. -/
theorem no_interval_of_isZeroDimensional_subtype_real {M : Set ℝ} (hM : M.Nonempty)
    (hZ : IsZeroDimensional ↥M) :
    ∀ I : Set ℝ, I.OrdConnected → I.Nontrivial → ¬ I ⊆ M := by
  have _ := hM
  intro I hIc hIn hIM
  obtain ⟨-, ht1, B, hB, hcl⟩ := hZ
  obtain ⟨a, ha, b, hb, hab⟩ := hIn.exists_lt
  have hab' : (⟨a, hIM ha⟩ : ↥M) ≠ ⟨b, hIM hb⟩ := fun h => hab.ne (congrArg Subtype.val h)
  obtain ⟨v, hvB, hav, hvsub⟩ := (isBase_iff_isTopologicalBasis.1 hB).exists_subset_of_mem_open
    (Set.mem_compl_singleton_iff.2 hab') (isOpen_compl_singleton)
  have hpre : IsPreconnected (Subtype.val ⁻¹' I : Set ↥M) := by
    rw [← Topology.IsInducing.subtypeVal.isPreconnected_image, Subtype.image_preimage_coe,
      inter_eq_right.2 hIM]
    exact hIc.isPreconnected
  have hsub := hpre.subset_isClopen (hcl v hvB) ⟨⟨a, hIM ha⟩, ha, hav⟩
  exact hvsub (hsub hb) rfl

/-- Engelking 6.2.18. A non-empty subspace of the real line that contains no nondegenerate interval is
zero-dimensional. -/
theorem isZeroDimensional_subtype_real_of_no_interval {M : Set ℝ} (hM : M.Nonempty)
    (hI : ∀ I : Set ℝ, I.OrdConnected → I.Nontrivial → ¬ I ⊆ M) :
    IsZeroDimensional ↥M := by
  have _ := hM
  have key : ∀ (O : Set ℝ), IsOpen O → ∀ x ∈ O,
      ∃ p q : ℝ, p ∉ M ∧ q ∉ M ∧ x ∈ Ioo p q ∧ Ioo p q ⊆ O := by
    intro O hO x hx
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hO x hx
    have hL : ¬ Ioo (x - ε) x ⊆ M :=
      hI _ Set.ordConnected_Ioo ⟨x - ε / 2, ⟨by linarith, by linarith⟩, x - ε / 4,
        ⟨by linarith, by linarith⟩, by intro h; linarith⟩
    have hR : ¬ Ioo x (x + ε) ⊆ M :=
      hI _ Set.ordConnected_Ioo ⟨x + ε / 2, ⟨by linarith, by linarith⟩, x + ε / 4,
        ⟨by linarith, by linarith⟩, by intro h; linarith⟩
    obtain ⟨p, hpI, hpM⟩ := Set.not_subset.1 hL
    obtain ⟨q, hqI, hqM⟩ := Set.not_subset.1 hR
    refine ⟨p, q, hpM, hqM, ⟨hpI.2, hqI.1⟩, fun z hz => hball ?_⟩
    rw [Metric.mem_ball, Real.dist_eq, abs_sub_lt_iff]
    constructor <;> linarith [hpI.1, hqI.2, hz.1, hz.2]
  let B : Set (Set ↥M) := {V | ∃ p q : ℝ, p ∉ M ∧ q ∉ M ∧ V = Subtype.val ⁻¹' Ioo p q}
  have hB_open : ∀ V ∈ B, IsOpen V := by
    rintro V ⟨p, q, -, -, rfl⟩
    exact isOpen_Ioo.preimage continuous_subtypeVal
  have hB_nhds : ∀ (a : ↥M) (u : Set ↥M), a ∈ u → IsOpen u → ∃ v ∈ B, a ∈ v ∧ v ⊆ u := by
    rintro ⟨x, hx⟩ u hau hu
    obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.1 hu
    obtain ⟨p, q, hp, hq, hxpq, hsub⟩ := key O hO x hau
    exact ⟨Subtype.val ⁻¹' Ioo p q, ⟨p, q, hp, hq, rfl⟩, hxpq, fun z hz => hsub hz⟩
  refine ⟨hM.to_subtype, inferInstance, B,
    isBase_iff_isTopologicalBasis.2 (TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds hB_open hB_nhds), ?_⟩
  rintro V ⟨p, q, hp, hq, rfl⟩
  have heq : (Subtype.val ⁻¹' Ioo p q : Set ↥M) = Subtype.val ⁻¹' Icc p q := by
    ext z
    simp only [mem_preimage, mem_Ioo, mem_Icc]
    constructor
    · intro h
      exact ⟨h.1.le, h.2.le⟩
    · intro h
      exact ⟨lt_of_le_of_ne h.1 (fun e => hp (by rw [e]; exact z.2)),
        lt_of_le_of_ne h.2 (fun e => hq (by rw [← e]; exact z.2))⟩
  refine ⟨?_, isOpen_Ioo.preimage continuous_subtypeVal⟩
  rw [heq]
  exact isClosed_Icc.preimage continuous_subtypeVal

/-- Engelking 6.2.18. A non-empty subspace of the real line is zero-dimensional if and only if it is strongly
zero-dimensional. -/
theorem isZeroDimensional_iff_isStronglyZeroDimensional_subtype_real {M : Set ℝ} (hM : M.Nonempty) :
    IsZeroDimensional ↥M ↔ IsStronglyZeroDimensional ↥M := by
  have _ := hM
  have hlind : IsLindelofSpace ↥M :=
    isLindelofSpace_of_isRegularSpace_of_secondCountable (isRegularSpace_iff.2 ⟨inferInstance, inferInstance⟩)
      (secondCountable_iff.2 inferInstance)
  constructor
  · intro hZ
    exact isStronglyZeroDimensional_of_isZeroDimensional_of_isLindelofSpace hZ hlind
  · intro hS
    exact aux618_zd_of_szd hS

/-- Engelking 6.2.18. For a non-empty subspace of the real line, being strongly zero-dimensional is
equivalent to containing no nondegenerate interval. -/
theorem isStronglyZeroDimensional_subtype_real_iff_no_interval {M : Set ℝ} (hM : M.Nonempty) :
    IsStronglyZeroDimensional ↥M ↔ ∀ I : Set ℝ, I.OrdConnected → I.Nontrivial → ¬ I ⊆ M := by
  have hlind : IsLindelofSpace ↥M :=
    isLindelofSpace_of_isRegularSpace_of_secondCountable (isRegularSpace_iff.2 ⟨inferInstance, inferInstance⟩)
      (secondCountable_iff.2 inferInstance)
  constructor
  · intro hS
    exact no_interval_of_isZeroDimensional_subtype_real hM (aux618_zd_of_szd hS)
  · intro hI
    exact isStronglyZeroDimensional_of_isZeroDimensional_of_isLindelofSpace
      (isZeroDimensional_subtype_real_of_no_interval hM hI) hlind

/-- Engelking 6.2.18. The set of rational numbers, as a subspace of the real line, is zero-dimensional. -/
theorem isZeroDimensional_rationals : IsZeroDimensional ↥(Set.range (Rat.cast : ℚ → ℝ)) := by
  refine isZeroDimensional_subtype_real_of_no_interval (Set.range_nonempty _)
    (aux618_noInterval_of_rat ?_)
  rintro y ⟨q, hq⟩
  exact ⟨q, hq.symm⟩

/-- Engelking 6.2.18. The set of irrational numbers, as a subspace of the real line, is zero-dimensional. -/
theorem isZeroDimensional_irrationals : IsZeroDimensional ↥{x : ℝ | Irrational x} := by
  refine isZeroDimensional_subtype_real_of_no_interval ⟨Real.sqrt 2, irrational_sqrt_two⟩
    (aux618_noInterval_of_irr ?_)
  intro y hy
  exact hy

/-- The subspace of `X^S` of points with all coordinates in `A` is strongly zero-dimensional when it is
zero-dimensional, `S` is countable and `X` is a second countable regular space. -/
private theorem aux618_szd_setPi {S : Type} [Countable S] {X : Type} [TopologicalSpace X] [T1Space X]
    [RegularSpace X] [SecondCountableTopology X] (A : Set X) (hA : IsZeroDimensional ↥A) (hne : A.Nonempty) :
    IsStronglyZeroDimensional ↥{x : S → X | ∀ s, x s ∈ A} := by
  have hlind : IsLindelofSpace ↥{x : S → X | ∀ s, x s ∈ A} :=
    isLindelofSpace_of_isRegularSpace_of_secondCountable (isRegularSpace_iff.2 ⟨inferInstance, inferInstance⟩)
      (secondCountable_iff.2 inferInstance)
  exact isStronglyZeroDimensional_of_isZeroDimensional_of_isLindelofSpace (aux618_zd_setPi A hA hne) hlind

/-- The rationals of `ℝ`, as a subspace, are zero-dimensional. -/
private theorem aux618_zd_rat_real : IsZeroDimensional ↥{y : ℝ | ∃ q : ℚ, y = (q : ℝ)} :=
  isZeroDimensional_subtype_real_of_no_interval ⟨0, ⟨0, by simp⟩⟩ (aux618_noInterval_of_rat fun _ hy => hy)

/-- A point of `[0,1]` that is irrational. -/
private theorem aux618_irr_point : ∃ y : ℝ, y ∈ unitInterval ∧ Irrational y := by
  have hs := Real.sq_sqrt (show (0 : ℝ) ≤ 2 by norm_num)
  have hs0 := Real.sqrt_nonneg 2
  have h1 : (0 : ℝ) ≤ Real.sqrt 2 - 1 := by nlinarith
  have h2 : Real.sqrt 2 - 1 ≤ 1 := by nlinarith
  have hirr : Irrational (Real.sqrt 2 - 1) := by
    have := irrational_sqrt_two.sub_natCast 1
    simpa using this
  exact ⟨Real.sqrt 2 - 1, ⟨h1, h2⟩, hirr⟩

/-- The rationals of `[0,1]`, as a subspace of `[0,1]`, are zero-dimensional. -/
private theorem aux618_zd_rat_unit :
    IsZeroDimensional ↥{y : ℝ | y ∈ unitInterval ∧ ∃ q : ℚ, y = (q : ℝ)} :=
  isZeroDimensional_subtype_real_of_no_interval ⟨0, ⟨⟨le_rfl, zero_le_one⟩, 0, by simp⟩⟩
    (aux618_noInterval_of_rat fun _ hy => hy.2)

/-- The irrationals of `[0,1]`, as a subspace, are zero-dimensional. -/
private theorem aux618_zd_irr_unit : IsZeroDimensional ↥{y : ℝ | y ∈ unitInterval ∧ Irrational y} := by
  obtain ⟨y, hy, hirr⟩ := aux618_irr_point
  exact isZeroDimensional_subtype_real_of_no_interval ⟨y, hy, hirr⟩
    (aux618_noInterval_of_irr fun _ hy => hy.2)

/-- The subspace of `[0,1]` of rational points is zero-dimensional. -/
private theorem aux618_zd_rat_cube :
    IsZeroDimensional ↥{t : unitInterval | ∃ q : ℚ, (t : ℝ) = (q : ℝ)} :=
  aux618_zd_unitInterval (fun y => ∃ q : ℚ, y = (q : ℝ)) aux618_zd_rat_unit

/-- The subspace of `[0,1]` of irrational points is zero-dimensional. -/
private theorem aux618_zd_irr_cube :
    IsZeroDimensional ↥{t : unitInterval | Irrational (t : ℝ)} :=
  aux618_zd_unitInterval Irrational aux618_zd_irr_unit

/-- Engelking 6.2.18. The points of Euclidean `n`-space with all coordinates rational form a strongly
zero-dimensional subspace. -/
theorem isStronglyZeroDimensional_rationalPoints_euclidean (n : ℕ) :
    IsStronglyZeroDimensional ↥{x : Fin n → ℝ | ∀ i, ∃ q : ℚ, x i = (q : ℝ)} :=
  aux618_szd_setPi (S := Fin n) {y : ℝ | ∃ q : ℚ, y = (q : ℝ)} aux618_zd_rat_real ⟨0, ⟨0, by simp⟩⟩

/-- Engelking 6.2.18. The points of the `n`-cube with all coordinates rational form a strongly
zero-dimensional subspace. -/
theorem isStronglyZeroDimensional_rationalPoints_cube (n : ℕ) :
    IsStronglyZeroDimensional ↥{x : Fin n → unitInterval | ∀ i, ∃ q : ℚ, (x i : ℝ) = (q : ℝ)} :=
  aux618_szd_setPi (S := Fin n) {t : unitInterval | ∃ q : ℚ, (t : ℝ) = (q : ℝ)} aux618_zd_rat_cube
    ⟨(0 : unitInterval), ⟨0, by simp⟩⟩

/-- Engelking 6.2.18. The points of the Hilbert cube with all coordinates rational form a strongly
zero-dimensional subspace. -/
theorem isStronglyZeroDimensional_rationalPoints_hilbertCube :
    IsStronglyZeroDimensional ↥{x : HilbertCube | ∀ i, ∃ q : ℚ, (x i : ℝ) = (q : ℝ)} :=
  aux618_szd_setPi (S := ℕ) {t : unitInterval | ∃ q : ℚ, (t : ℝ) = (q : ℝ)} aux618_zd_rat_cube
    ⟨(0 : unitInterval), ⟨0, by simp⟩⟩

/-- Engelking 6.2.18. The points of Euclidean `n`-space with all coordinates irrational form a strongly
zero-dimensional subspace. -/
theorem isStronglyZeroDimensional_irrationalPoints_euclidean (n : ℕ) :
    IsStronglyZeroDimensional ↥{x : Fin n → ℝ | ∀ i, Irrational (x i)} := by
  obtain ⟨y, -, hirr⟩ := aux618_irr_point
  exact aux618_szd_setPi (S := Fin n) {y : ℝ | Irrational y} isZeroDimensional_irrationals ⟨y, hirr⟩

/-- Engelking 6.2.18. The points of the `n`-cube with all coordinates irrational form a strongly
zero-dimensional subspace. -/
theorem isStronglyZeroDimensional_irrationalPoints_cube (n : ℕ) :
    IsStronglyZeroDimensional ↥{x : Fin n → unitInterval | ∀ i, Irrational (x i : ℝ)} := by
  obtain ⟨y, hy, hirr⟩ := aux618_irr_point
  exact aux618_szd_setPi (S := Fin n) {t : unitInterval | Irrational (t : ℝ)} aux618_zd_irr_cube
    ⟨⟨y, hy⟩, hirr⟩

/-- Engelking 6.2.18. The points of the Hilbert cube with all coordinates irrational form a strongly
zero-dimensional subspace. -/
theorem isStronglyZeroDimensional_irrationalPoints_hilbertCube :
    IsStronglyZeroDimensional ↥{x : HilbertCube | ∀ i, Irrational (x i : ℝ)} := by
  obtain ⟨y, hy, hirr⟩ := aux618_irr_point
  exact aux618_szd_setPi (S := ℕ) {t : unitInterval | Irrational (t : ℝ)} aux618_zd_irr_cube
    ⟨⟨y, hy⟩, hirr⟩

/-- Engelking 6.2.18. The Baire space of weight `m ≥ ℵ₀` is zero-dimensional. -/
theorem isZeroDimensional_baireSpaceOfWeight (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) :
    IsZeroDimensional (BaireSpaceOfWeightCh6 m) := by
  have hne : Nonempty (DiscreteSpace m) := by
    rw [← Cardinal.mk_ne_zero_iff, mk_discreteSpace]
    exact (Cardinal.aleph0_pos.trans_le hm).ne'
  have hZ : IsZeroDimensional (∀ _ : ULift.{u} ℕ, DiscreteSpace m) :=
    (isZeroDimensional_pi_iff ⟨ULift.up 0⟩ (fun _ : ULift.{u} ℕ => DiscreteSpace m) (fun _ => hne)).2
      (fun _ => aux618_zd_of_szd (isStronglyZeroDimensional_of_discrete hne))
  exact aux618_zd_of_homeo (Homeomorph.piCongrLeft (Y := fun _ : ℕ => DiscreteSpace m) Equiv.ulift) hZ

/-- Engelking 6.2.18 (Cited: the strong zero-dimensionality of `B(m)` is Example 7.3.14, outside the
formalized scope, decision D2). For every `m ≥ ℵ₀`, the Baire space `B(m)` is strongly zero-dimensional. -/
def Cited.baireSpaceOfWeight_isStronglyZeroDimensional : Prop :=
  ∀ m : Cardinal.{u}, Cardinal.aleph0 ≤ m → IsStronglyZeroDimensional (BaireSpaceOfWeightCh6 m)

end Engelking

end I6_2_18

section I6_2_20

open Set Topology
namespace Engelking

universe u

/-! ## Local constructions for Dowker's example (6.2.20)

Everything in this block is specific to 6.2.20, so it is defined here and not in the glossary. -/

/-- Engelking 6.2.20. LOCAL DEF: the relation `x E y` on `I`, which holds when `|x - y|` is a rational number. -/
def dowkerRel (x y : unitInterval) : Prop :=
  ∃ q : ℚ, |(x : ℝ) - (y : ℝ)| = (q : ℝ)

/-- Engelking 6.2.20. LOCAL DEF: the set `Q` of all rational points of `I`. -/
def dowkerRat : Set unitInterval :=
  {x | ∃ q : ℚ, (x : ℝ) = (q : ℝ)}

/-- Engelking 6.2.20. `E` is an equivalence relation on `I`. -/
theorem dowker_rel_equivalence : Equivalence dowkerRel where
  refl x := ⟨0, by simp⟩
  symm := by
    rintro x y ⟨q, hq⟩
    exact ⟨q, by rw [abs_sub_comm]; exact hq⟩
  trans := by
    rintro x y z ⟨q1, h1⟩ ⟨q2, h2⟩
    rcases abs_choice ((x:ℝ) - y) with h3 | h3 <;>
    rcases abs_choice ((y:ℝ) - z) with h4 | h4 <;>
    rcases abs_choice ((x:ℝ) - z) with h5 | h5 <;>
    first
    | exact ⟨q1 + q2, by push_cast; linarith⟩
    | exact ⟨q1 - q2, by push_cast; linarith⟩
    | exact ⟨q2 - q1, by push_cast; linarith⟩
    | exact ⟨-q1 - q2, by push_cast; linarith⟩

/-- Engelking 6.2.20. LOCAL DEF: the setoid given by the relation `E`. -/
def dowkerSetoid : Setoid unitInterval := ⟨dowkerRel, dowker_rel_equivalence⟩

/-- Engelking 6.2.20. LOCAL DEF: the `E`-equivalence class of a point `x`. -/
def dowkerClass (x : unitInterval) : Set unitInterval :=
  {y | dowkerRel x y}

/-- Engelking 6.2.20. Each `E`-equivalence class is countable. -/
theorem dowker_class_countable (x : unitInterval) : (dowkerClass x).Countable := by
  have hS : (⋃ q : ℚ, ({(x:ℝ) - q, (x:ℝ) + q} : Set ℝ)).Countable :=
    Set.countable_iUnion fun q => (Set.toFinite _).countable
  refine Set.Countable.mono (fun y hy => ?_) (hS.preimage Subtype.val_injective)
  obtain ⟨q, hq⟩ := hy
  simp only [Set.mem_preimage, Set.mem_iUnion, Set.mem_insert_iff, Set.mem_singleton_iff]
  rcases abs_choice ((x:ℝ) - y) with h | h
  · exact ⟨q, Or.inl (by linarith)⟩
  · exact ⟨q, Or.inr (by linarith)⟩

/-- Engelking 6.2.20. Each `E`-equivalence class is dense in `I`. -/
theorem dowker_class_dense (x : unitInterval) : Dense (dowkerClass x) := by
  rw [Metric.dense_iff]
  intro y r hr
  have hy0 : (0:ℝ) ≤ y := y.2.1
  have hy1 : (y:ℝ) ≤ 1 := y.2.2
  have hab : max 0 ((y:ℝ) - r/2) < min 1 ((y:ℝ) + r/2) := by
    apply lt_min <;> apply max_lt <;> linarith
  obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn
    (show max 0 ((y:ℝ) - r/2) - (x:ℝ) < min 1 ((y:ℝ) + r/2) - (x:ℝ) by linarith)
  have hA : (0:ℝ) ≤ max 0 ((y:ℝ) - r/2) := le_max_left _ _
  have hA' : (y:ℝ) - r/2 ≤ max 0 ((y:ℝ) - r/2) := le_max_right _ _
  have hB : min 1 ((y:ℝ) + r/2) ≤ 1 := min_le_left _ _
  have hB' : min 1 ((y:ℝ) + r/2) ≤ (y:ℝ) + r/2 := min_le_right _ _
  have hz0 : (0:ℝ) ≤ (x:ℝ) + q := by linarith
  have hz1 : (x:ℝ) + q ≤ 1 := by linarith
  refine ⟨⟨(x:ℝ) + q, hz0, hz1⟩, ?_, ⟨|q|, ?_⟩⟩
  · rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_sub_lt_iff]
    dsimp only
    constructor <;> linarith
  · show |(x:ℝ) - ((x:ℝ) + q)| = ((|q| : ℚ) : ℝ)
    push_cast
    rw [show (x:ℝ) - ((x:ℝ) + q) = -q by ring, abs_neg]

/-- Engelking 6.2.20. The set `Q` of rational points of `I` is the `E`-class of `0`. -/
theorem dowker_rat_eq_class_zero : dowkerRat = dowkerClass 0 := by
  ext y
  have hy0 : (0:ℝ) ≤ y := y.2.1
  have h0 : ((0:unitInterval):ℝ) = 0 := rfl
  constructor
  · rintro ⟨q, hq⟩
    refine ⟨q, ?_⟩
    rw [h0, zero_sub, abs_neg, abs_of_nonneg hy0]
    exact hq
  · rintro ⟨q, hq⟩
    refine ⟨q, ?_⟩
    rw [h0, zero_sub, abs_neg, abs_of_nonneg hy0] at hq
    exact hq

/-- Engelking 6.2.20. The family of all `E`-equivalence classes has cardinality `𝔠`. -/
theorem dowker_card_classes : Cardinal.mk (Quotient dowkerSetoid) = Cardinal.continuum := by
  have hI : Cardinal.mk unitInterval = Cardinal.continuum := Cardinal.mk_Icc_real zero_lt_one
  apply le_antisymm
  · rw [← hI]
    exact Cardinal.mk_le_of_surjective Quotient.mk_surjective
  · by_contra hnlt
    have hlt := not_le.1 hnlt
    have hfib : ∀ c : Quotient dowkerSetoid,
        Cardinal.mk (Quotient.mk dowkerSetoid ⁻¹' {c}) ≤ Cardinal.aleph0 := by
      intro c
      apply Cardinal.mk_le_aleph0_iff.2
      apply Set.countable_coe_iff.2
      refine Set.Countable.mono (fun y hy => ?_)
        (dowker_class_countable (Quotient.out c))
      have hc : Quotient.mk dowkerSetoid c.out = c := Quotient.out_eq c
      have hy' : Quotient.mk dowkerSetoid y = c := hy
      exact dowker_rel_equivalence.symm (Quotient.exact (hy'.trans hc.symm))
    have hle := Cardinal.mk_le_mk_mul_of_mk_preimage_le (Quotient.mk dowkerSetoid) hfib
    rw [hI] at hle
    have hlt2 : max (max (Cardinal.mk (Quotient dowkerSetoid)) Cardinal.aleph0) Cardinal.aleph0
        < Cardinal.continuum :=
      max_lt (max_lt hlt Cardinal.aleph0_lt_continuum) Cardinal.aleph0_lt_continuum
    exact absurd (hle.trans (Cardinal.mul_le_max _ _)) (not_le.2 hlt2)

/-- Engelking 6.2.20. LOCAL DEF: `Q` is a transfinite sequence `(Q_α)_{α < ω₁}` of distinct `E`-classes,
none of which is the class `Q`. -/
def IsDowkerSequence (Q : Ordinal.{0} → Set unitInterval) : Prop :=
  (∀ α < Ordinal.omega 1, ∃ x : unitInterval, Q α = dowkerClass x) ∧
  (∀ α < Ordinal.omega 1, ∀ β < Ordinal.omega 1, Q α = Q β → α = β) ∧
  (∀ α < Ordinal.omega 1, Q α ≠ dowkerRat)

/-- Helper: the set of points lying in a given quotient class. -/
private def dowkerQset (c : Quotient dowkerSetoid) : Set unitInterval :=
  {y | Quotient.mk dowkerSetoid y = c}

private theorem dowkerQset_out (c : Quotient dowkerSetoid) :
    dowkerQset c = dowkerClass c.out := by
  have hc : Quotient.mk dowkerSetoid c.out = c := Quotient.out_eq c
  ext y
  constructor
  · intro h
    exact dowker_rel_equivalence.symm (Quotient.exact (h.trans hc.symm))
  · intro h
    exact (Quotient.sound (dowker_rel_equivalence.symm h)).trans hc

private theorem dowkerQset_mk (x : unitInterval) :
    dowkerQset (Quotient.mk dowkerSetoid x) = dowkerClass x := by
  ext y
  constructor
  · intro h
    exact dowker_rel_equivalence.symm (Quotient.exact h)
  · intro h
    exact Quotient.sound (dowker_rel_equivalence.symm h)

private theorem dowkerQset_injective {c d : Quotient dowkerSetoid}
    (h : dowkerQset c = dowkerQset d) : c = d := by
  have hc : c.out ∈ dowkerQset c := Quotient.out_eq c
  rw [h] at hc
  exact (Quotient.out_eq c).symm.trans hc

/-- Engelking 6.2.20. There is a subfamily of the `E`-classes of cardinality `ℵ₁`, not containing the class `Q`,
arranged into a transfinite sequence indexed by `α < ω₁`. -/
theorem dowker_exists_sequence : ∃ Q : Ordinal.{0} → Set unitInterval, IsDowkerSequence Q := by
  classical
  have hinf : Infinite (Quotient dowkerSetoid) :=
    Cardinal.infinite_iff.2 (by rw [dowker_card_classes]; exact Cardinal.aleph0_le_continuum)
  set c0 : Quotient dowkerSetoid := Quotient.mk dowkerSetoid 0 with hc0
  set T : Set (Quotient dowkerSetoid) := ({c0} : Set (Quotient dowkerSetoid))ᶜ with hT
  have hTcard : Cardinal.mk T = Cardinal.continuum := by
    rw [hT, Cardinal.mk_compl_of_infinite, dowker_card_classes]
    rw [Cardinal.mk_singleton, dowker_card_classes]
    exact Cardinal.one_lt_aleph0.trans Cardinal.aleph0_lt_continuum
  have hA : Cardinal.mk (Set.Iio (Ordinal.omega.{0} 1)) = Cardinal.lift.{1} (Cardinal.aleph.{0} 1) := by
    rw [Ordinal.cardinalMk_Iio, Ordinal.card_omega]
  have hle : Cardinal.lift.{0} (Cardinal.mk (Set.Iio (Ordinal.omega.{0} 1)))
      ≤ Cardinal.lift.{1} (Cardinal.mk T) := by
    rw [hA, hTcard, Cardinal.lift_lift]
    exact Cardinal.lift_le.2 Cardinal.aleph_one_le_continuum
  obtain ⟨f⟩ : Nonempty (Set.Iio (Ordinal.omega.{0} 1) ↪ T) := Cardinal.lift_mk_le'.1 hle
  refine ⟨fun α => if h : α < Ordinal.omega 1 then dowkerQset (f ⟨α, h⟩ : Quotient dowkerSetoid) else ∅,
    ?_, ?_, ?_⟩
  · intro α hα
    dsimp only
    refine ⟨(f ⟨α, hα⟩ : Quotient dowkerSetoid).out, ?_⟩
    simp only [hα, ↓reduceDIte]
    exact dowkerQset_out _
  · intro α hα β hβ hEq
    dsimp only at hEq
    simp only [hα, hβ, ↓reduceDIte] at hEq
    have h1 := dowkerQset_injective hEq
    have h2 : f ⟨α, hα⟩ = f ⟨β, hβ⟩ := Subtype.ext h1
    exact congrArg Subtype.val (f.injective h2)
  · intro α hα hEq
    dsimp only at hEq
    simp only [hα, ↓reduceDIte] at hEq
    have hr : dowkerRat = dowkerQset c0 := by
      rw [hc0, dowkerQset_mk, dowker_rat_eq_class_zero]
    have hne : (f ⟨α, hα⟩ : Quotient dowkerSetoid) ≠ c0 :=
      Set.mem_compl_singleton_iff.1 (f ⟨α, hα⟩).2
    rw [hr] at hEq
    exact hne (dowkerQset_injective hEq)

/-- Engelking 6.2.20. LOCAL DEF: `S_α = I ∖ ⋃_{γ ≥ α, γ < ω₁} Q_γ`. -/
def dowkerS (Q : Ordinal.{0} → Set unitInterval) (α : Ordinal.{0}) : Set unitInterval :=
  {x | ∀ γ : Ordinal.{0}, α ≤ γ → γ < Ordinal.omega 1 → x ∉ Q γ}

/-- Engelking 6.2.20. LOCAL DEF: `Y = ⋃_{γ < ω₁} ({γ} × S_γ)`, a subspace of `W × I` (`W = OrdinalW`). -/
def dowkerY (Q : Ordinal.{0} → Set unitInterval) : Set (OrdinalW × unitInterval) :=
  {p | p.1.1 < Ordinal.omega 1 ∧ p.2 ∈ dowkerS Q p.1.1}

/-- Engelking 6.2.20. LOCAL DEF: `Y_α = ⋃_{γ ≤ α} ({γ} × S_γ)`, a subspace of `W × I`. -/
def dowkerYalpha (Q : Ordinal.{0} → Set unitInterval) (α : Ordinal.{0}) : Set (OrdinalW × unitInterval) :=
  {p | p ∈ dowkerY Q ∧ p.1.1 ≤ α}

/-- Engelking 6.2.20. LOCAL DEF: `Y* = Y ∪ ({ω₁} × I)`, a subspace of `W × I`. -/
def dowkerYstar (Q : Ordinal.{0} → Set unitInterval) : Set (OrdinalW × unitInterval) :=
  {p | p.1.1 = Ordinal.omega 1 ∨ p ∈ dowkerY Q}

/-- Engelking 6.2.20. For `α < ω₁`, the set `X_α = {γ ∈ W : γ ≤ α}` is closed-and-open in `W`. -/
theorem dowker_Xalpha_clopen (α : Ordinal.{0}) (hα : α < Ordinal.omega 1) :
    IsClopen {w : OrdinalW | w.1 ≤ α} := by
  have hαW : α ≤ Ordinal.omega 1 := hα.le
  set aW : OrdinalW := ⟨α, Set.mem_Iic.2 hαW⟩ with haW
  set top : OrdinalW := ⟨Ordinal.omega 1, Set.mem_Iic.2 le_rfl⟩ with htop
  have hltTop : aW < top := hα
  have hopen : IsOpen {w : OrdinalW | w.1 ≤ α} := by
    rw [isOpen_iff_forall_mem_open]
    intro w hw
    by_cases h0 : w.1 = 0
    · refine ⟨{ordinalWZero}, ?_, isOpen_ordinalWZero, ?_⟩
      · intro z hz
        rw [Set.mem_singleton_iff] at hz
        subst hz
        exact (zero_le : (0 : Ordinal.{0}) ≤ α)
      · rw [Set.mem_singleton_iff]
        exact Subtype.ext h0
    · have hpos0 : ordinalWZero ≤ w := (zero_le : (0 : Ordinal.{0}) ≤ w.1)
      have hpos : ordinalWZero < w :=
        lt_of_le_of_ne hpos0 (fun h => h0 (congrArg Subtype.val h).symm)
      have hwaW : w ≤ aW := hw
      have hposaW : ordinalWZero < aW := lt_of_lt_of_le hpos hwaW
      refine ⟨{z | ordinalWZero < z ∧ z ≤ aW}, ?_, ?_, ⟨hpos, hwaW⟩⟩
      · rintro z ⟨_, hz⟩
        exact hz
      · exact TopologicalSpace.isOpen_generateFrom_of_mem (Or.inl ⟨ordinalWZero, aW, hposaW, rfl⟩)
  have hcl : IsClosed {w : OrdinalW | w.1 ≤ α} := by
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro w hw
    have hw0 : α < w.1 := not_le.1 hw
    have hw' : aW < w := hw0
    have hwtop : w ≤ top := w.2
    refine ⟨{z | aW < z ∧ z ≤ top}, ?_, ?_, ⟨hw', hwtop⟩⟩
    · rintro z ⟨hz, _⟩ hzle
      have hzle' : z.1 ≤ α := hzle
      have hlt' : α < z.1 := hz
      exact absurd hlt' (not_lt.2 hzle')
    · exact TopologicalSpace.isOpen_generateFrom_of_mem (Or.inl ⟨aW, top, hltTop, rfl⟩)
  exact ⟨hcl, hopen⟩

private theorem dowkerClass_eq {x y : unitInterval} (h : dowkerRel x y) :
    dowkerClass x = dowkerClass y := by
  ext z
  exact ⟨fun hz => dowker_rel_equivalence.trans (dowker_rel_equivalence.symm h) hz,
    fun hz => dowker_rel_equivalence.trans h hz⟩

/-- Helper: `S_α` contains no non-degenerate real interval, since every class `Q_α` is dense. -/
private theorem dowker_no_interval (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q)
    (α : Ordinal.{0}) (hα : α < Ordinal.omega 1) (a b : ℝ) (hab : a < b) :
    ∃ t ∈ Set.Ioo a b, ∀ z ∈ dowkerS Q α, (z : ℝ) ≠ t := by
  by_contra hcon
  have key : ∀ t ∈ Set.Ioo a b, ∃ z ∈ dowkerS Q α, (z : ℝ) = t := fun t ht => by
    by_contra h
    exact hcon ⟨t, ht, fun z hz hzt => h ⟨z, hz, hzt⟩⟩
  obtain ⟨x0, hx0⟩ := hQ.1 α hα
  obtain ⟨z0, _, hz0t⟩ := key ((a + b) / 2) ⟨by linarith, by linarith⟩
  obtain ⟨z', hz'ball, hz'cls⟩ :=
    (Metric.dense_iff.1 (dowker_class_dense x0)) z0 ((b - a) / 2) (by linarith)
  have hdist : |(z' : ℝ) - (z0 : ℝ)| < (b - a) / 2 := by
    have := Metric.mem_ball.1 hz'ball
    rwa [Subtype.dist_eq, Real.dist_eq] at this
  rw [hz0t, abs_sub_lt_iff] at hdist
  obtain ⟨w, hwS, hwt⟩ := key (z' : ℝ) ⟨by linarith [hdist.1, hdist.2], by linarith [hdist.1, hdist.2]⟩
  have hw : w = z' := Subtype.ext hwt
  rw [hw] at hwS
  exact hwS α le_rfl hα (by rw [hx0]; exact hz'cls)

/-- Engelking 6.2.20. For `α < ω₁`, the set `S_α` is zero-dimensional. -/
theorem dowker_S_zeroDimensional (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q)
    (α : Ordinal.{0}) (hα : α < Ordinal.omega 1) :
    IsZeroDimensional ↥(dowkerS Q α) := by
  refine isZeroDimensional_iff.2 ⟨⟨⟨0, ?_⟩⟩, inferInstance, ?_⟩
  · show ∀ γ : Ordinal.{0}, α ≤ γ → γ < Ordinal.omega 1 → (0 : unitInterval) ∉ Q γ
    intro γ _ hγ h0
    obtain ⟨xγ, hxγ⟩ := hQ.1 γ hγ
    rw [hxγ] at h0
    have h0' : dowkerRel xγ 0 := h0
    exact hQ.2.2 γ hγ ((hxγ.trans (dowkerClass_eq h0')).trans dowker_rat_eq_class_zero.symm)
  · rw [zeroDimensionalSpace_iff_nhds_hasBasis_isClopen]
    intro p
    refine Filter.hasBasis_iff.2 fun t => ⟨fun ht => ?_, fun hK => ?_⟩
    · obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 ht
      obtain ⟨c, hc, hcS⟩ :=
        dowker_no_interval Q hQ α hα ((p.1 : ℝ) - ε) (p.1 : ℝ) (by linarith)
      obtain ⟨d, hd, hdS⟩ :=
        dowker_no_interval Q hQ α hα (p.1 : ℝ) ((p.1 : ℝ) + ε) (by linarith)
      have hcont : Continuous (fun v : ↥(dowkerS Q α) => ((v.1 : unitInterval) : ℝ)) :=
        continuous_subtypeVal.comp continuous_subtypeVal
      have hKeq : (fun v : ↥(dowkerS Q α) => ((v.1 : unitInterval) : ℝ)) ⁻¹' Set.Icc c d
          = (fun v : ↥(dowkerS Q α) => ((v.1 : unitInterval) : ℝ)) ⁻¹' Set.Ioo c d := by
        ext v
        simp only [Set.mem_preimage, Set.mem_Icc, Set.mem_Ioo]
        constructor
        · rintro ⟨h1, h2⟩
          exact ⟨lt_of_le_of_ne h1 (fun h => hcS v.1 v.2 h.symm),
            lt_of_le_of_ne h2 (fun h => hdS v.1 v.2 h)⟩
        · rintro ⟨h1, h2⟩
          exact ⟨h1.le, h2.le⟩
      have hKopen : IsOpen ((fun v : ↥(dowkerS Q α) => ((v.1 : unitInterval) : ℝ)) ⁻¹' Set.Ioo c d) :=
        isOpen_Ioo.preimage hcont
      have hKclosed : IsClosed ((fun v : ↥(dowkerS Q α) => ((v.1 : unitInterval) : ℝ)) ⁻¹' Set.Ioo c d) := by
        rw [← hKeq]
        exact isClosed_Icc.preimage hcont
      have hpK : p ∈ (fun v : ↥(dowkerS Q α) => ((v.1 : unitInterval) : ℝ)) ⁻¹' Set.Ioo c d := by
        simp only [Set.mem_preimage, Set.mem_Ioo]
        exact ⟨hc.2, hd.1⟩
      refine ⟨(fun v : ↥(dowkerS Q α) => ((v.1 : unitInterval) : ℝ)) ⁻¹' Set.Ioo c d,
        ⟨⟨hKclosed, hKopen⟩, hpK⟩, ?_⟩
      intro v hv
      have hv' : c < ((v.1 : unitInterval) : ℝ) ∧ ((v.1 : unitInterval) : ℝ) < d := hv
      apply hball
      obtain ⟨hv1, hv2⟩ := hv'
      rw [Metric.mem_ball, Subtype.dist_eq, Subtype.dist_eq, Real.dist_eq, abs_sub_lt_iff]
      constructor <;> linarith [hc.1, hd.2]
    · obtain ⟨K, ⟨hKc, hpK⟩, hKt⟩ := hK
      exact Filter.mem_of_superset (hKc.2.mem_nhds hpK) hKt

/-- Engelking 6.2.20. For `α < ω₁`, the set `Y_α` is closed-and-open in `Y`. -/
theorem dowker_Yalpha_clopen_in_Y (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q)
    (α : Ordinal.{0}) (hα : α < Ordinal.omega 1) :
    IsClopen {y : ↥(dowkerY Q) | y.1 ∈ dowkerYalpha Q α} := by
  have _hQ := hQ
  have hset : {y : ↥(dowkerY Q) | y.1 ∈ dowkerYalpha Q α}
      = (fun y : ↥(dowkerY Q) => y.1.1) ⁻¹' {w : OrdinalW | w.1 ≤ α} := by
    ext y
    simp only [Set.mem_preimage, dowkerYalpha]
    exact ⟨fun h => h.2, fun h => ⟨y.2, h⟩⟩
  rw [hset]
  exact (dowker_Xalpha_clopen α hα).preimage (continuous_fst.comp continuous_subtypeVal)

/-- Helper: `S_γ ⊆ S_α` whenever `γ ≤ α`, since removing fewer classes gives a larger set. -/
private theorem dowkerS_mono (Q : Ordinal.{0} → Set unitInterval) {γ α : Ordinal.{0}} (h : γ ≤ α) :
    dowkerS Q γ ⊆ dowkerS Q α :=
  fun _ hx δ hδ hδ1 => hx δ (h.trans hδ) hδ1

/-- Helper: the points of `Y_α` have their second coordinate in `S_α`. -/
private theorem dowkerYalpha_snd_mem (Q : Ordinal.{0} → Set unitInterval) (α : Ordinal.{0})
    (p : OrdinalW × unitInterval) (hp : p ∈ dowkerYalpha Q α) : p.2 ∈ dowkerS Q α := by
  obtain ⟨⟨_, hpS⟩, hle⟩ := hp
  exact dowkerS_mono Q hle hpS

/-- Helper: every open set `O` of `W` has, around each of its points `γ < ω₁`, a clopen neighbourhood
inside `O`. Proved by induction on the generation of the topology from the base of segments. -/
private theorem dowker_W_clopen_nbhd (O : Set OrdinalW) (hO : IsOpen O) :
    ∀ γ ∈ O, γ.1 < Ordinal.omega 1 → ∃ C : Set OrdinalW, IsClopen C ∧ γ ∈ C ∧ C ⊆ O := by
  have hG : TopologicalSpace.GenerateOpen ordinalWBase O := hO
  clear hO
  induction hG with
  | basic s hs =>
    intro γ hγ hγ1
    simp only [ordinalWBase, Set.mem_union, Set.mem_singleton_iff] at hs
    rcases hs with ⟨y, x, _, rfl⟩ | rfl
    · obtain ⟨hyγ, hγx⟩ := hγ
      have hyγ' : y.1 < γ.1 := hyγ
      have hγx' : γ.1 ≤ x.1 := hγx
      have hy1 : y.1 < Ordinal.omega 1 := lt_trans hyγ' hγ1
      refine ⟨{w | w.1 ≤ γ.1} ∩ {w | w.1 ≤ y.1}ᶜ,
        (dowker_Xalpha_clopen γ.1 hγ1).inter (dowker_Xalpha_clopen y.1 hy1).compl,
        ⟨(show γ.1 ≤ γ.1 from le_rfl), not_le.2 hyγ'⟩, ?_⟩
      rintro z ⟨hz1, hz2⟩
      have hyz : y.1 < z.1 := not_le.1 hz2
      have hzx : z.1 ≤ x.1 := le_trans hz1 hγx'
      exact ⟨hyz, hzx⟩
    · rw [Set.mem_singleton_iff] at hγ
      subst hγ
      refine ⟨{w | w.1 ≤ ordinalWZero.1}, dowker_Xalpha_clopen ordinalWZero.1 hγ1,
        (show ordinalWZero.1 ≤ ordinalWZero.1 from le_rfl), ?_⟩
      intro z hz
      rw [Set.mem_singleton_iff]
      exact Subtype.ext (le_antisymm hz zero_le)
  | univ =>
    intro γ _ hγ1
    exact ⟨{w | w.1 ≤ γ.1}, dowker_Xalpha_clopen γ.1 hγ1, (show γ.1 ≤ γ.1 from le_rfl),
      Set.subset_univ _⟩
  | inter s t _ _ ih1 ih2 =>
    intro γ hγ hγ1
    obtain ⟨C1, hC1, hm1, hs1⟩ := ih1 γ hγ.1 hγ1
    obtain ⟨C2, hC2, hm2, hs2⟩ := ih2 γ hγ.2 hγ1
    exact ⟨C1 ∩ C2, hC1.inter hC2, ⟨hm1, hm2⟩, Set.inter_subset_inter hs1 hs2⟩
  | sUnion S _ ih =>
    intro γ hγ hγ1
    obtain ⟨s, hsS, hγs⟩ := hγ
    obtain ⟨C, hC, hm, hsub⟩ := ih s hsS γ hγs hγ1
    exact ⟨C, hC, hm, hsub.trans (Set.subset_sUnion_of_mem hsS)⟩

/-- Helper: the ordinals `≤ α` form a countable set, for `α < ω₁`. -/
private theorem dowker_countable_Iic (α : Ordinal.{0}) (hα : α < Ordinal.omega 1) :
    (Set.Iic α).Countable := by
  have hlim : Order.IsSuccLimit (Ordinal.omega 1) := by
    rw [← Cardinal.ord_aleph]
    exact Cardinal.isSuccLimit_ord (Cardinal.aleph0_le_aleph 1)
  exact Set.Countable.mono (fun o ho => show o < Order.succ α from Order.lt_succ_of_le ho)
    (Cardinal.countable_Iio_of_lt_omega_one (hlim.succ_lt hα))

/-- Helper: `{y, x]` with `y < x` and both ends `≤ α`, together with `{0}`: a countable family of
open sets of `W`, which will serve as a base for `X_α`. -/
private def dowkerXBase (α : Ordinal.{0}) : Set (Set OrdinalW) :=
  ((fun pr : OrdinalW × OrdinalW => {z : OrdinalW | pr.1 < z ∧ z ≤ pr.2}) ''
    {pr | pr.1.1 ≤ α ∧ pr.2.1 ≤ α ∧ pr.1 < pr.2}) ∪ {{ordinalWZero}}

private theorem dowkerXBase_countable (α : Ordinal.{0}) (hα : α < Ordinal.omega 1) :
    (dowkerXBase α).Countable := by
  have hD : {w : OrdinalW | w.1 ≤ α}.Countable :=
    (dowker_countable_Iic α hα).preimage (f := fun w : OrdinalW => w.1)
      (fun a b h => Subtype.ext h)
  have hpairs : {pr : OrdinalW × OrdinalW | pr.1.1 ≤ α ∧ pr.2.1 ≤ α ∧ pr.1 < pr.2}.Countable := by
    refine Set.Countable.mono ?_ (hD.prod hD)
    rintro pr ⟨h1, h2, _⟩
    exact Set.mk_mem_prod h1 h2
  exact Set.Countable.union (hpairs.image _) (Set.countable_singleton _)

/-- Helper: a predicate on points of `W`, valid on every open set: each point `γ ∈ O` is either `0`
or has a segment `{y, γ]` (with `y < γ`) inside `O`. -/
private theorem dowkerW_base_aux (O : Set OrdinalW) (hO : IsOpen O) :
    ∀ γ ∈ O, γ = ordinalWZero ∨ ∃ y : OrdinalW, y < γ ∧ {z : OrdinalW | y < z ∧ z ≤ γ} ⊆ O := by
  have hG : TopologicalSpace.GenerateOpen ordinalWBase O := hO
  clear hO
  induction hG with
  | basic s hs =>
    intro γ hγ
    simp only [ordinalWBase, Set.mem_union, Set.mem_singleton_iff] at hs
    rcases hs with ⟨y, x, _, rfl⟩ | rfl
    · obtain ⟨hyγ, hγx⟩ := hγ
      refine Or.inr ⟨y, hyγ, ?_⟩
      rintro z ⟨hz1, hz2⟩
      exact ⟨hz1, le_trans hz2 hγx⟩
    · rw [Set.mem_singleton_iff] at hγ
      exact Or.inl hγ
  | univ =>
    intro γ _
    by_cases h : γ = ordinalWZero
    · exact Or.inl h
    · have hpos0 : ordinalWZero ≤ γ := (zero_le : (0 : Ordinal.{0}) ≤ γ.1)
      exact Or.inr ⟨ordinalWZero,
        lt_of_le_of_ne hpos0 (fun h' => h (Subtype.ext (congrArg Subtype.val h').symm)),
        Set.subset_univ _⟩
  | inter s t _ _ ih1 ih2 =>
    intro γ hγ
    rcases ih1 γ hγ.1 with h1 | ⟨y1, hy1, hs1⟩
    · exact Or.inl h1
    rcases ih2 γ hγ.2 with h2 | ⟨y2, hy2, hs2⟩
    · exact Or.inl h2
    refine Or.inr ⟨max y1 y2, max_lt hy1 hy2, ?_⟩
    rintro z ⟨hz1, hz2⟩
    exact ⟨hs1 ⟨lt_of_le_of_lt (le_max_left _ _) hz1, hz2⟩,
      hs2 ⟨lt_of_le_of_lt (le_max_right _ _) hz1, hz2⟩⟩
  | sUnion S _ ih =>
    intro γ hγ
    obtain ⟨s, hsS, hγs⟩ := hγ
    rcases ih s hsS γ hγs with h | ⟨y, hy, hsub⟩
    · exact Or.inl h
    · exact Or.inr ⟨y, hy, hsub.trans (Set.subset_sUnion_of_mem hsS)⟩

/-- Helper: every member of `dowkerXBase α` is open in `W`. -/
private theorem dowkerXBase_isOpen (α : Ordinal.{0}) (N : Set OrdinalW) (hN : N ∈ dowkerXBase α) :
    IsOpen N := by
  rcases hN with ⟨pr, ⟨_, _, hlt⟩, rfl⟩ | h
  · exact TopologicalSpace.isOpen_generateFrom_of_mem (Or.inl ⟨pr.1, pr.2, hlt, rfl⟩)
  · rw [Set.mem_singleton_iff] at h
    rw [h]
    exact isOpen_ordinalWZero

/-- Helper: `dowkerXBase α` is a local base of `W` at every point `γ ≤ α`. -/
private theorem dowkerXBase_nbhd (α : Ordinal.{0}) (O : Set OrdinalW) (hO : IsOpen O) (γ : OrdinalW)
    (hγO : γ ∈ O) (hγα : γ.1 ≤ α) :
    ∃ N ∈ dowkerXBase α, γ ∈ N ∧ N ⊆ O := by
  rcases dowkerW_base_aux O hO γ hγO with h | ⟨y, hyγ, hsub⟩
  · refine ⟨{ordinalWZero}, Set.mem_union_right _ (Set.mem_singleton _),
      Set.mem_singleton_iff.2 h, ?_⟩
    rw [Set.singleton_subset_iff]
    rw [h] at hγO
    exact hγO
  · have hyγ' : y.1 < γ.1 := hyγ
    have hyα : y.1 ≤ α := le_trans hyγ'.le hγα
    exact ⟨{z | y < z ∧ z ≤ γ},
      Set.mem_union_left _ (Set.mem_image_of_mem _
        (show (y, γ) ∈ {pr : OrdinalW × OrdinalW | pr.1.1 ≤ α ∧ pr.2.1 ≤ α ∧ pr.1 < pr.2} from
          ⟨hyα, hγα, hyγ⟩)), ⟨hyγ, le_rfl⟩, hsub⟩

/-- Helper: the subspace `X_α` is second countable, for `α < ω₁`. -/
private theorem dowkerXsub_secondCountable (α : Ordinal.{0}) (hα : α < Ordinal.omega 1) :
    SecondCountableTopology {w : OrdinalW | w.1 ≤ α} := by
  have hbasis : TopologicalSpace.IsTopologicalBasis
      ((fun N : Set OrdinalW => (Subtype.val ⁻¹' N : Set {w : OrdinalW | w.1 ≤ α})) ''
        dowkerXBase α) := by
    apply TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds
    · rintro _ ⟨N, hN, rfl⟩
      exact IsOpen.preimage continuous_subtypeVal (dowkerXBase_isOpen α N hN)
    · intro a V haV hV
      obtain ⟨O, hO, hOV⟩ := isOpen_induced_iff.1 hV
      have haO : a.1 ∈ O := by
        rw [← hOV] at haV
        exact haV
      obtain ⟨N, hN, haN, hNO⟩ := dowkerXBase_nbhd α O hO a.1 haO a.2
      refine ⟨Subtype.val ⁻¹' N, ⟨N, hN, rfl⟩, haN, ?_⟩
      rw [← hOV]
      exact Set.preimage_mono hNO
  exact hbasis.secondCountableTopology ((dowkerXBase_countable α hα).image _)

/-- Helper: a point of `Y_α` has first coordinate `≤ α`. -/
private theorem dowkerYalpha_fst_le (Q : Ordinal.{0} → Set unitInterval) (α : Ordinal.{0})
    (p : OrdinalW × unitInterval) (hp : p ∈ dowkerYalpha Q α) : p.1.1 ≤ α := by
  obtain ⟨_, hle⟩ := hp
  exact hle

/-- Engelking 6.2.20. For `α < ω₁`, the space `Y_α` is metrizable. -/
theorem dowker_Yalpha_metrizable (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q)
    (α : Ordinal.{0}) (hα : α < Ordinal.omega 1) :
    TopologicalSpace.MetrizableSpace ↥(dowkerYalpha Q α) := by
  have _hQ := hQ
  have : CompactSpace OrdinalW := isCompactSpace_ordinalW.2
  have : T2Space OrdinalW := isCompactSpace_ordinalW.1
  have hXcl : IsClosed {w : OrdinalW | w.1 ≤ α} := (dowker_Xalpha_clopen α hα).1
  have : CompactSpace {w : OrdinalW | w.1 ≤ α} := isCompact_iff_compactSpace.1 hXcl.isCompact
  have : SecondCountableTopology {w : OrdinalW | w.1 ≤ α} := dowkerXsub_secondCountable α hα
  have : TopologicalSpace.MetrizableSpace ({w : OrdinalW | w.1 ≤ α} × unitInterval) := inferInstance
  let f : ↥(dowkerYalpha Q α) → ↥{w : OrdinalW | w.1 ≤ α} × unitInterval :=
    fun q => (⟨(q : OrdinalW × unitInterval).1, dowkerYalpha_fst_le Q α _ q.2⟩,
      (q : OrdinalW × unitInterval).2)
  let g : ↥{w : OrdinalW | w.1 ≤ α} × unitInterval → OrdinalW × unitInterval :=
    Prod.map Subtype.val id
  have hg : Topology.IsEmbedding g :=
    Topology.IsEmbedding.subtypeVal.prodMap Topology.IsEmbedding.id
  have hgf : g ∘ f = Subtype.val := rfl
  have hf : Topology.IsEmbedding f :=
    (Topology.IsEmbedding.of_comp_iff hg).1 (by rw [hgf]; exact Topology.IsEmbedding.subtypeVal)
  exact hf.metrizableSpace

/-- Engelking 6.2.20. For `α < ω₁`, the space `Y_α` is normal. -/
theorem dowker_Yalpha_normal (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q)
    (α : Ordinal.{0}) (hα : α < Ordinal.omega 1) :
    IsNormalSpace ↥(dowkerYalpha Q α) := by
  have := dowker_Yalpha_metrizable Q hQ α hα
  exact isNormalSpace_iff.2 ⟨inferInstance, inferInstance⟩

/-- Engelking 6.2.20. For `α < ω₁`, the space `Y_α` is zero-dimensional. -/
theorem dowker_Yalpha_zeroDimensional (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q)
    (α : Ordinal.{0}) (hα : α < Ordinal.omega 1) :
    IsZeroDimensional ↥(dowkerYalpha Q α) := by
  have : T2Space OrdinalW := isCompactSpace_ordinalW.1
  have hSZ := isZeroDimensional_iff.1 (dowker_S_zeroDimensional Q hQ α hα)
  obtain ⟨x0⟩ := hSZ.1
  have hS_zd : ZeroDimensionalSpace ↥(dowkerS Q α) := hSZ.2.2
  have hS_mem : ∀ q : ↥(dowkerYalpha Q α), (q : OrdinalW × unitInterval).2 ∈ dowkerS Q α :=
    fun q => dowkerYalpha_snd_mem Q α _ q.2
  have hπ1 : Continuous (fun q : ↥(dowkerYalpha Q α) => (q : OrdinalW × unitInterval).1) :=
    continuous_fst.comp continuous_subtypeVal
  have hπ2 : Continuous (fun q : ↥(dowkerYalpha Q α) =>
      (⟨(q : OrdinalW × unitInterval).2, hS_mem q⟩ : ↥(dowkerS Q α))) :=
    Continuous.subtype_mk (continuous_snd.comp continuous_subtypeVal) hS_mem
  refine isZeroDimensional_iff.2 ⟨?_, inferInstance, ?_⟩
  · refine ⟨⟨((⟨α, Set.mem_Iic.2 hα.le⟩ : OrdinalW), x0.1), ?_⟩⟩
    exact ⟨⟨hα, x0.2⟩, le_rfl⟩
  · refine zeroDimensionalSpace_iff_nhds_hasBasis_isClopen.2 fun p =>
      Filter.hasBasis_iff.2 fun t => ⟨fun ht => ?_, fun hK => ?_⟩
    · obtain ⟨U, hUt, hUo, hpU⟩ := mem_nhds_iff.1 ht
      obtain ⟨O, hO, hOU⟩ := isOpen_induced_iff.1 hUo
      have hpO : p.1 ∈ O := by
        rw [← hOU] at hpU
        exact hpU
      obtain ⟨u, v, hu, hv, hpu, hpv, huv⟩ := isOpen_prod_iff.1 hO p.1.1 p.1.2 hpO
      obtain ⟨⟨hγ1, hpS⟩, hγα⟩ := p.2
      have hpS' : p.1.2 ∈ dowkerS Q α := dowkerS_mono Q hγα hpS
      obtain ⟨C, hCc, hCm, hCu⟩ := dowker_W_clopen_nbhd u hu p.1.1 hpu hγ1
      have hVo : IsOpen (Subtype.val ⁻¹' v : Set ↥(dowkerS Q α)) :=
        IsOpen.preimage continuous_subtypeVal hv
      have hs0V : (⟨p.1.2, hpS'⟩ : ↥(dowkerS Q α)) ∈ (Subtype.val ⁻¹' v : Set ↥(dowkerS Q α)) := hpv
      obtain ⟨K, ⟨hKc, hsK⟩, hKV⟩ := (Filter.HasBasis.mem_iff
        (zeroDimensionalSpace_iff_nhds_hasBasis_isClopen.1 hS_zd ⟨p.1.2, hpS'⟩)).1
          (hVo.mem_nhds hs0V)
      let Kf : Set ↥(dowkerYalpha Q α) :=
        ((fun q : ↥(dowkerYalpha Q α) => (q : OrdinalW × unitInterval).1) ⁻¹' C) ∩
        ((fun q : ↥(dowkerYalpha Q α) =>
          (⟨(q : OrdinalW × unitInterval).2, hS_mem q⟩ : ↥(dowkerS Q α))) ⁻¹' K)
      have hKfc : IsClopen Kf := (hCc.preimage hπ1).inter (hKc.preimage hπ2)
      have hpKf : p ∈ Kf := ⟨hCm, hsK⟩
      have hKfU : Kf ⊆ U := by
        rintro q ⟨hqC, hqK⟩
        have hqv : (q : OrdinalW × unitInterval).2 ∈ v := hKV hqK
        have hqu : (q : OrdinalW × unitInterval).1 ∈ u := hCu hqC
        have hqO : (q : OrdinalW × unitInterval) ∈ O := huv ⟨hqu, hqv⟩
        rw [← hOU]
        exact hqO
      exact ⟨Kf, ⟨hKfc, hpKf⟩, fun q hq => hUt (hKfU hq)⟩
    · obtain ⟨K', ⟨hKc', hpK'⟩, hKt'⟩ := hK
      exact Filter.mem_of_superset (hKc'.2.mem_nhds hpK') hKt'

/-- Engelking 6.2.20. The space `Y` of Dowker's example is zero-dimensional. -/
theorem dowker_Y_zeroDimensional (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q) :
    IsZeroDimensional ↥(dowkerY Q) := by
  have : T2Space OrdinalW := isCompactSpace_ordinalW.1
  have hS0 := isZeroDimensional_iff.1 (dowker_S_zeroDimensional Q hQ 0 (Ordinal.omega_pos 1))
  obtain ⟨x0⟩ := hS0.1
  refine isZeroDimensional_iff.2 ⟨⟨(ordinalWZero, x0.1), ⟨Ordinal.omega_pos 1, x0.2⟩⟩, inferInstance, ?_⟩
  have hπ1 : Continuous (fun q : ↥(dowkerY Q) => (q : OrdinalW × unitInterval).1) :=
    continuous_fst.comp continuous_subtypeVal
  have hπ2 : Continuous (fun q : ↥(dowkerY Q) => (q : OrdinalW × unitInterval).2) :=
    continuous_snd.comp continuous_subtypeVal
  refine zeroDimensionalSpace_iff_nhds_hasBasis_isClopen.2 fun p =>
    Filter.hasBasis_iff.2 fun t => ⟨fun ht => ?_, fun hK => ?_⟩
  · obtain ⟨U, hUt, hUo, hpU⟩ := mem_nhds_iff.1 ht
    obtain ⟨O, hO, hOU⟩ := isOpen_induced_iff.1 hUo
    have hpO : p.1 ∈ O := by
      rw [← hOU] at hpU
      exact hpU
    obtain ⟨u, v, hu, hv, hpu, hpv, huv⟩ := isOpen_prod_iff.1 hO p.1.1 p.1.2 hpO
    obtain ⟨hγ1, hpS⟩ := p.2
    -- a clopen neighbourhood of `γ` in `W`, inside `u` and inside `X_γ`
    obtain ⟨C0, hC0c, hC0m, hC0u⟩ := dowker_W_clopen_nbhd u hu p.1.1 hpu hγ1
    set C : Set OrdinalW := C0 ∩ {w | w.1 ≤ p.1.1.1} with hCdef
    have hCc : IsClopen C := hC0c.inter (dowker_Xalpha_clopen p.1.1.1 hγ1)
    have hCm : p.1.1 ∈ C := ⟨hC0m, (show p.1.1.1 ≤ p.1.1.1 from le_rfl)⟩
    have hCu : C ⊆ u := fun w hw => hC0u hw.1
    have hCle : ∀ w ∈ C, w.1 ≤ p.1.1.1 := fun w hw => hw.2
    -- a clopen neighbourhood of `x` in `S_γ`
    have hSZ := isZeroDimensional_iff.1 (dowker_S_zeroDimensional Q hQ p.1.1.1 hγ1)
    have hVo : IsOpen (Subtype.val ⁻¹' v : Set ↥(dowkerS Q p.1.1.1)) :=
      IsOpen.preimage continuous_subtypeVal hv
    have hs0V : (⟨p.1.2, hpS⟩ : ↥(dowkerS Q p.1.1.1)) ∈
        (Subtype.val ⁻¹' v : Set ↥(dowkerS Q p.1.1.1)) := hpv
    obtain ⟨K, ⟨hKc, hsK⟩, hKV⟩ := (Filter.HasBasis.mem_iff
      (zeroDimensionalSpace_iff_nhds_hasBasis_isClopen.1 hSZ.2.2 ⟨p.1.2, hpS⟩)).1
        (hVo.mem_nhds hs0V)
    -- `K` is clopen in `S_γ`, so it is the trace of an open set `G` and of a closed set `F` of `I`
    obtain ⟨G, hGo, hGeq⟩ := isOpen_induced_iff.1 hKc.isOpen
    obtain ⟨F, hFc, hFeq⟩ := isClosed_induced_iff.1 hKc.isClosed
    have hGF : ∀ s : unitInterval, ∀ hs : s ∈ dowkerS Q p.1.1.1, s ∈ G ↔ s ∈ F := by
      intro s hs
      have h1 : (⟨s, hs⟩ : ↥(dowkerS Q p.1.1.1)) ∈ (Subtype.val ⁻¹' G : Set ↥(dowkerS Q p.1.1.1)) ↔
          (⟨s, hs⟩ : ↥(dowkerS Q p.1.1.1)) ∈ (Subtype.val ⁻¹' F : Set ↥(dowkerS Q p.1.1.1)) := by
        rw [hGeq, hFeq]
      exact h1
    -- points of `Y` whose first coordinate lies in `C` have second coordinate in `S_γ`
    have hsndS : ∀ q : ↥(dowkerY Q), q.1.1 ∈ C → q.1.2 ∈ dowkerS Q p.1.1.1 := by
      intro q hq
      have hqY : q.1 ∈ dowkerY Q := q.2
      exact dowkerS_mono Q (hCle _ hq) hqY.2
    let Kc : Set ↥(dowkerY Q) := (fun q : ↥(dowkerY Q) => (q : OrdinalW × unitInterval).1) ⁻¹' C
    let KF : Set ↥(dowkerY Q) := (fun q : ↥(dowkerY Q) => (q : OrdinalW × unitInterval).2) ⁻¹' F
    let KG : Set ↥(dowkerY Q) := (fun q : ↥(dowkerY Q) => (q : OrdinalW × unitInterval).2) ⁻¹' G
    have hKeq : Kc ∩ KF = Kc ∩ KG := by
      ext q
      constructor
      · rintro ⟨hqc, hqf⟩
        exact ⟨hqc, (hGF _ (hsndS q hqc)).2 hqf⟩
      · rintro ⟨hqc, hqg⟩
        exact ⟨hqc, (hGF _ (hsndS q hqc)).1 hqg⟩
    have hKc_clopen : IsClopen Kc := hCc.preimage hπ1
    have hKY : IsClopen (Kc ∩ KF) :=
      ⟨hKc_clopen.1.inter (hFc.preimage hπ2), by
        rw [hKeq]
        exact hKc_clopen.2.inter (hGo.preimage hπ2)⟩
    have hpF : p.1.2 ∈ F := by
      have h1 : (⟨p.1.2, hpS⟩ : ↥(dowkerS Q p.1.1.1)) ∈ (Subtype.val ⁻¹' F : Set ↥(dowkerS Q p.1.1.1)) := by
        rw [hFeq]
        exact hsK
      exact h1
    have hKU : Kc ∩ KF ⊆ U := by
      rintro q ⟨hqc, hqf⟩
      have hqu : (q : OrdinalW × unitInterval).1 ∈ u := hCu hqc
      have hqg : (q : OrdinalW × unitInterval).2 ∈ G := (hGF _ (hsndS q hqc)).2 hqf
      have hqK : (⟨(q : OrdinalW × unitInterval).2, hsndS q hqc⟩ : ↥(dowkerS Q p.1.1.1)) ∈ K := by
        rw [← hGeq]
        exact hqg
      have hqv : (q : OrdinalW × unitInterval).2 ∈ v := hKV hqK
      have hqO : (q : OrdinalW × unitInterval) ∈ O := huv ⟨hqu, hqv⟩
      rw [← hOU]
      exact hqO
    exact ⟨Kc ∩ KF, ⟨hKY, ⟨hCm, hpF⟩⟩, fun q hq => hUt (hKU hq)⟩
  · obtain ⟨K', ⟨hKc', hpK'⟩, hKt'⟩ := hK
    exact Filter.mem_of_superset (hKc'.2.mem_nhds hpK') hKt'

/-! ### Auxiliary results for the normality and the dimension facts about `Y` -/

/-- `ω₁` is a successor limit ordinal. -/
private theorem dowker_omega1_isSuccLimit : Order.IsSuccLimit (Ordinal.omega 1) := by
  rw [← Cardinal.ord_aleph]
  exact Cardinal.isSuccLimit_ord (Cardinal.aleph0_le_aleph 1)

/-- For `β < ω₁`, the set of points of `W` lying above `β` is clopen. -/
private theorem dowker_gt_clopen (β : Ordinal.{0}) (hβ : β < Ordinal.omega 1) :
    IsClopen {w : OrdinalW | β < w.1} := by
  have h := (dowker_Xalpha_clopen β hβ).compl
  convert h using 1
  ext w
  simp only [Set.mem_ofPred_eq, Set.mem_compl_iff, not_le]

/-- Every `S_γ` is dense: it contains the dense class `Q` of rational points. -/
private theorem dowkerS_dense (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q)
    (γ : Ordinal.{0}) : Dense (dowkerS Q γ) := by
  refine (dowker_class_dense 0).mono ?_
  intro w hw
  show ∀ δ : Ordinal.{0}, γ ≤ δ → δ < Ordinal.omega 1 → w ∉ Q δ
  intro δ _ hδ hwQ
  obtain ⟨x, hx⟩ := hQ.1 δ hδ
  rw [hx] at hwQ
  apply hQ.2.2 δ hδ
  rw [hx, dowker_rat_eq_class_zero]
  exact (dowkerClass_eq (show dowkerRel x w from hwQ)).trans
    (dowkerClass_eq (show dowkerRel 0 w from hw)).symm

/-- Points of a set `S` close to a point `p` lying over `ω₁`: above any `β < ω₁`, and within `ε` in `I`. -/
private theorem dowker_approx (S : Set (OrdinalW × unitInterval)) (p : OrdinalW × unitInterval)
    (hpS : p ∈ closure S) (hp1 : ∀ β : Ordinal.{0}, β < Ordinal.omega 1 → β < p.1.1)
    (β : Ordinal.{0}) (hβ : β < Ordinal.omega 1) (ε : ℝ) (hε : 0 < ε) :
    ∃ a ∈ S, β < a.1.1 ∧ dist a.2 p.2 < ε := by
  have hO : IsOpen ({w : OrdinalW | β < w.1} ×ˢ Metric.ball p.2 ε) :=
    (dowker_gt_clopen β hβ).isOpen.prod Metric.isOpen_ball
  have hpO : p ∈ ({w : OrdinalW | β < w.1} ×ˢ Metric.ball p.2 ε) :=
    ⟨hp1 β hβ, Metric.mem_ball_self hε⟩
  obtain ⟨a, ⟨ha1, ha2⟩, haS⟩ := mem_closure_iff.1 hpS _ hO hpO
  exact ⟨a, haS, ha1, Metric.mem_ball.1 ha2⟩

open Classical in
/-- Choice of an approximating point (or `p` itself if none exists). -/
private noncomputable def dowkerPick (S : Set (OrdinalW × unitInterval)) (p : OrdinalW × unitInterval)
    (β : Ordinal.{0}) (n : ℕ) : OrdinalW × unitInterval :=
  if h : ∃ a ∈ S, β < a.1.1 ∧ dist a.2 p.2 < 1 / ((n : ℝ) + 1) then Classical.choose h else p

private theorem dowkerPick_spec (S : Set (OrdinalW × unitInterval)) (p : OrdinalW × unitInterval)
    (hpS : p ∈ closure S) (hp1 : ∀ β : Ordinal.{0}, β < Ordinal.omega 1 → β < p.1.1)
    (β : Ordinal.{0}) (hβ : β < Ordinal.omega 1) (n : ℕ) :
    dowkerPick S p β n ∈ S ∧ β < (dowkerPick S p β n).1.1 ∧
      dist (dowkerPick S p β n).2 p.2 < 1 / ((n : ℝ) + 1) := by
  have h : ∃ a ∈ S, β < a.1.1 ∧ dist a.2 p.2 < 1 / ((n : ℝ) + 1) :=
    dowker_approx S p hpS hp1 β hβ _ (by positivity)
  unfold dowkerPick
  simp only [h, ↓reduceDIte]
  exact Classical.choose_spec h

/-- The set used at index `j`: `A` for even `j`, `B` for odd `j`. -/
private def dowkerSel (A B : Set (OrdinalW × unitInterval)) (j : ℕ) : Set (OrdinalW × unitInterval) :=
  if j % 2 = 0 then A else B

/-- A sequence alternately approximating `p` from `A` and from `B`, with first coordinates increasing. -/
private noncomputable def dowkerSeq (A B : Set (OrdinalW × unitInterval)) (p : OrdinalW × unitInterval)
    (α : Ordinal.{0}) : ℕ → OrdinalW × unitInterval
  | 0 => dowkerPick (dowkerSel A B 0) p α 0
  | k + 1 => dowkerPick (dowkerSel A B (k + 1)) p (dowkerSeq A B p α k).1.1 (k + 1)

private theorem dowkerSeq_spec (Q : Ordinal.{0} → Set unitInterval)
    (A B : Set (OrdinalW × unitInterval)) (p : OrdinalW × unitInterval)
    (hA : p ∈ closure A) (hB : p ∈ closure B)
    (hp1 : ∀ β : Ordinal.{0}, β < Ordinal.omega 1 → β < p.1.1)
    (hAY : A ⊆ dowkerY Q) (hBY : B ⊆ dowkerY Q) (α : Ordinal.{0}) (hα : α < Ordinal.omega 1) :
    ∀ k : ℕ, (dowkerSeq A B p α k).1.1 < Ordinal.omega 1 ∧
      dowkerSeq A B p α k ∈ dowkerSel A B k ∧
      dist (dowkerSeq A B p α k).2 p.2 < 1 / ((k : ℝ) + 1) := by
  have hcl : ∀ j, p ∈ closure (dowkerSel A B j) := by
    intro j
    unfold dowkerSel
    split_ifs
    · exact hA
    · exact hB
  have hsY : ∀ j, dowkerSel A B j ⊆ dowkerY Q := by
    intro j
    unfold dowkerSel
    split_ifs
    · exact hAY
    · exact hBY
  intro k
  induction k with
  | zero =>
    have h := dowkerPick_spec (dowkerSel A B 0) p (hcl 0) hp1 α hα 0
    exact ⟨(hsY 0 h.1).1, h.1, h.2.2⟩
  | succ k ih =>
    have h := dowkerPick_spec (dowkerSel A B (k + 1)) p (hcl (k + 1)) hp1 _ ih.1 (k + 1)
    exact ⟨(hsY (k + 1) h.1).1, h.1, h.2.2⟩

/-- A point `x` lies in at most one tail: there is `α < ω₁` with `x ∈ S_α`. -/
private theorem dowker_alpha_exists (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q)
    (x : unitInterval) : ∃ α : Ordinal.{0}, α < Ordinal.omega 1 ∧ x ∈ dowkerS Q α := by
  by_cases h : ∃ δ : Ordinal.{0}, δ < Ordinal.omega 1 ∧ x ∈ Q δ
  · obtain ⟨δ0, hδ0, hxδ0⟩ := h
    have hcls : ∀ δ : Ordinal.{0}, δ < Ordinal.omega 1 → x ∈ Q δ → Q δ = dowkerClass x := by
      intro δ hδ hx
      obtain ⟨a, ha⟩ := hQ.1 δ hδ
      rw [ha] at hx ⊢
      exact dowkerClass_eq (show dowkerRel a x from hx)
    refine ⟨Order.succ δ0, dowker_omega1_isSuccLimit.succ_lt hδ0, ?_⟩
    intro γ hγ hγω hxγ
    have h1 := (hcls γ hγω hxγ).trans (hcls δ0 hδ0 hxδ0).symm
    have h2 := hQ.2.1 γ hγω δ0 hδ0 h1
    rw [h2] at hγ
    exact absurd hγ (not_le.2 (Order.lt_succ δ0))
  · refine ⟨0, Ordinal.omega_pos 1, ?_⟩
    intro γ _ hγω hxγ
    exact h ⟨γ, hγω, hxγ⟩

/-- A sequence in `W` with monotone first coordinates and supremum `g` converges to `g`. -/
private theorem dowkerW_tendsto (t : ℕ → OrdinalW) (g : OrdinalW) (hg : g.1 ≠ 0)
    (hmono : Monotone fun k => (t k).1) (hle : ∀ k, (t k).1 ≤ g.1)
    (hcof : ∀ y : Ordinal.{0}, y < g.1 → ∃ k, y < (t k).1) :
    Filter.Tendsto t Filter.atTop (nhds g) := by
  rw [tendsto_nhds]
  intro U hU hgU
  rcases dowkerW_base_aux U hU g hgU with h | ⟨y, hyg, hsub⟩
  · exact absurd (congrArg Subtype.val h) hg
  · obtain ⟨k, hk⟩ := hcof y.1 hyg
    refine Filter.eventually_atTop.2 ⟨k, fun m hm => ?_⟩
    apply hsub
    exact ⟨lt_of_lt_of_le hk (hmono hm), hle m⟩

/-- The key closure lemma: for disjoint sets `F ∩ Y`, `G ∩ Y` (with `F`, `G` closed in `W × I`),
no point of `Y*` lies in both closures. -/
private theorem dowker_K (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q)
    (F G : Set (OrdinalW × unitInterval)) (hF : IsClosed F) (hG : IsClosed G)
    (hFG : ∀ q ∈ dowkerY Q, q ∈ F → q ∈ G → False)
    (p : OrdinalW × unitInterval) (hp : p ∈ dowkerYstar Q)
    (hpF : p ∈ closure (F ∩ dowkerY Q)) (hpG : p ∈ closure (G ∩ dowkerY Q)) : False := by
  by_cases hpY : p ∈ dowkerY Q
  · exact hFG p hpY (closure_minimal Set.inter_subset_left hF hpF)
      (closure_minimal Set.inter_subset_left hG hpG)
  have hp' : p.1.1 = Ordinal.omega 1 ∨ p ∈ dowkerY Q := hp
  have hp1' : p.1.1 = Ordinal.omega 1 := hp'.resolve_right hpY
  have hp1 : ∀ β : Ordinal.{0}, β < Ordinal.omega 1 → β < p.1.1 := fun β hβ => by
    rw [hp1']
    exact hβ
  obtain ⟨α, hαω, hαS⟩ := dowker_alpha_exists Q hQ p.2
  have hAY : F ∩ dowkerY Q ⊆ dowkerY Q := Set.inter_subset_right
  have hBY : G ∩ dowkerY Q ⊆ dowkerY Q := Set.inter_subset_right
  have hcl : ∀ j, p ∈ closure (dowkerSel (F ∩ dowkerY Q) (G ∩ dowkerY Q) j) := by
    intro j
    unfold dowkerSel
    split_ifs
    · exact hpF
    · exact hpG
  have hspec := dowkerSeq_spec Q (F ∩ dowkerY Q) (G ∩ dowkerY Q) p hpF hpG hp1 hAY hBY α hαω
  set q := dowkerSeq (F ∩ dowkerY Q) (G ∩ dowkerY Q) p α with hqdef
  have hinc : ∀ k, (q k).1.1 < (q (k + 1)).1.1 := fun k =>
    (dowkerPick_spec _ p (hcl (k + 1)) hp1 _ (hspec k).1 (k + 1)).2.1
  have hstart : α < (q 0).1.1 :=
    (dowkerPick_spec _ p (hcl 0) hp1 α hαω 0).2.1
  have hbdd : BddAbove (Set.range fun k => (q k).1.1) := Ordinal.bddAbove_of_small
  set g0 := ⨆ k, (q k).1.1 with hg0def
  have hg0lt : g0 < Ordinal.omega 1 := Ordinal.iSup_lt_omega_one fun k => (hspec k).1
  have hle : ∀ k, (q k).1.1 ≤ g0 := fun k => le_ciSup hbdd k
  have hcof : ∀ y : Ordinal.{0}, y < g0 → ∃ k, y < (q k).1.1 := fun y hy =>
    (lt_ciSup_iff hbdd).1 hy
  have hαg0 : α ≤ g0 := le_trans hstart.le (hle 0)
  have hα0 : (0 : Ordinal.{0}) ≤ α := zero_le
  have hg0pos : g0 ≠ 0 := (lt_of_le_of_lt hα0 (lt_of_lt_of_le hstart (hle 0))).ne'
  set g : OrdinalW := ⟨g0, Set.mem_Iic.2 hg0lt.le⟩ with hgdef
  have hT : Filter.Tendsto (fun k => (q k).1) Filter.atTop (nhds g) :=
    dowkerW_tendsto (fun k => (q k).1) g hg0pos (monotone_nat_of_le_succ fun k => (hinc k).le)
      hle hcof
  have hI : Filter.Tendsto (fun k => (q k).2) Filter.atTop (nhds p.2) :=
    tendsto_iff_dist_tendsto_zero.2 (squeeze_zero (fun k => dist_nonneg)
      (fun k => (hspec k).2.2.le) tendsto_one_div_add_atTop_nhds_zero_nat)
  have hlim : Filter.Tendsto q Filter.atTop (nhds (g, p.2)) := hT.prodMk_nhds hI
  have h2e : Filter.Tendsto (fun n : ℕ => 2 * n) Filter.atTop Filter.atTop :=
    Filter.tendsto_atTop_atTop.2 fun b => ⟨b, fun n hn => by omega⟩
  have h2o : Filter.Tendsto (fun n : ℕ => 2 * n + 1) Filter.atTop Filter.atTop :=
    Filter.tendsto_atTop_atTop.2 fun b => ⟨b, fun n hn => by omega⟩
  have hev : Filter.Tendsto (fun n : ℕ => q (2 * n)) Filter.atTop (nhds (g, p.2)) :=
    hlim.comp h2e
  have hod : Filter.Tendsto (fun n : ℕ => q (2 * n + 1)) Filter.atTop (nhds (g, p.2)) :=
    hlim.comp h2o
  have hevF : ∀ n, q (2 * n) ∈ F := fun n => by
    have h := (hspec (2 * n)).2.1
    have hpar : dowkerSel (F ∩ dowkerY Q) (G ∩ dowkerY Q) (2 * n) = F ∩ dowkerY Q := by
      simp [dowkerSel, show (2 * n) % 2 = 0 by omega]
    rw [hpar] at h
    exact h.1
  have hodG : ∀ n, q (2 * n + 1) ∈ G := fun n => by
    have h := (hspec (2 * n + 1)).2.1
    have hpar : dowkerSel (F ∩ dowkerY Q) (G ∩ dowkerY Q) (2 * n + 1) = G ∩ dowkerY Q := by
      simp [dowkerSel]
    rw [hpar] at h
    exact h.1
  have hFlim : (g, p.2) ∈ F := hF.mem_of_tendsto hev (Filter.Eventually.of_forall fun n => hevF n)
  have hGlim : (g, p.2) ∈ G := hG.mem_of_tendsto hod (Filter.Eventually.of_forall fun n => hodG n)
  have hYlim : (g, p.2) ∈ dowkerY Q := ⟨hg0lt, dowkerS_mono Q hαg0 hαS⟩
  exact hFG (g, p.2) hYlim hFlim hGlim

/-- The point `ω₁` of `W`, as an element of `W`. -/
private noncomputable def dowkerTop : OrdinalW := ⟨Ordinal.omega 1, Set.mem_Iic.2 le_rfl⟩

/-- Compactness step: if a closed set `F` meets the level `ω₁` only inside an open `U`, then points of
`F` with first coordinate far enough below `ω₁` also lie in `U`. -/
private theorem dowker_claimD (Q : Ordinal.{0} → Set unitInterval)
    (F U : Set (OrdinalW × unitInterval)) (hF : IsClosed F) (hU : IsOpen U)
    (hFU : ∀ q : OrdinalW × unitInterval, q ∈ F → q.1 = dowkerTop → q ∈ U) :
    ∃ α : Ordinal.{0}, α < Ordinal.omega 1 ∧
      ∀ q ∈ dowkerYstar Q, q ∈ F → α < q.1.1 → q ∈ U := by
  by_contra hcon
  have hcon' : ∀ α : Ordinal.{0}, α < Ordinal.omega 1 →
      ∃ q, q ∈ dowkerYstar Q ∧ q ∈ F ∧ α < q.1.1 ∧ q ∉ U := by
    intro α hα
    by_contra h
    exact hcon ⟨α, hα, fun q hqYs hqF hqα => by_contra fun hqU => h ⟨q, hqYs, hqF, hqα, hqU⟩⟩
  have : CompactSpace OrdinalW := isCompactSpace_ordinalW.2
  have : T2Space OrdinalW := isCompactSpace_ordinalW.1
  let E : Ordinal.{0} → Set (OrdinalW × unitInterval) :=
    fun α => {q | q ∈ F ∧ q ∈ dowkerYstar Q ∧ α < q.1.1 ∧ q ∉ U}
  have hE : ∀ (α : Ordinal.{0}) (q : OrdinalW × unitInterval),
      q ∈ E α ↔ (q ∈ F ∧ q ∈ dowkerYstar Q ∧ α < q.1.1 ∧ q ∉ U) := fun _ _ => Iff.rfl
  have hEmono : ∀ α β : Ordinal.{0}, α ≤ β → E β ⊆ E α := fun α β hαβ q hq =>
    (hE α q).2 ⟨((hE β q).1 hq).1, ((hE β q).1 hq).2.1,
      lt_of_le_of_lt hαβ ((hE β q).1 hq).2.2.1, ((hE β q).1 hq).2.2.2⟩
  have : Nonempty (Set.Iio (Ordinal.omega 1)) := ⟨⟨0, Set.mem_Iio.2 (Ordinal.omega_pos 1)⟩⟩
  have hne : ∀ α : Set.Iio (Ordinal.omega 1), (closure (E α.1)).Nonempty := by
    intro α
    obtain ⟨q, hqYs, hqF, hqα, hqU⟩ := hcon' α.1 (Set.mem_Iio.1 α.2)
    exact ⟨q, subset_closure ((hE _ q).2 ⟨hqF, hqYs, hqα, hqU⟩)⟩
  have hdir : Directed (· ⊇ ·) (fun α : Set.Iio (Ordinal.omega 1) => closure (E α.1)) := by
    intro a b
    exact ⟨⟨max a.1 b.1, Set.mem_Iio.2 (max_lt (Set.mem_Iio.1 a.2) (Set.mem_Iio.1 b.2))⟩,
      closure_mono (hEmono _ _ (le_max_left _ _)),
      closure_mono (hEmono _ _ (le_max_right _ _))⟩
  obtain ⟨p, hp⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    (fun α : Set.Iio (Ordinal.omega 1) => closure (E α.1)) hdir hne
    (fun _ => isClosed_closure.isCompact) (fun _ => isClosed_closure)
  have hpα : ∀ α : Ordinal.{0}, α < Ordinal.omega 1 → p ∈ closure (E α) := fun α hα =>
    Set.mem_iInter.1 hp ⟨α, hα⟩
  have hgt : ∀ α : Ordinal.{0}, α < Ordinal.omega 1 → α < p.1.1 := by
    intro α hα
    have hcl : IsClosed {q : OrdinalW × unitInterval | α < q.1.1} :=
      (dowker_gt_clopen α hα).isClosed.preimage continuous_fst
    have hsub : closure (E α) ⊆ {q | α < q.1.1} :=
      closure_minimal (fun q hq => ((hE α q).1 hq).2.2.1) hcl
    exact hsub (hpα α hα)
  have hp1 : p.1.1 = Ordinal.omega 1 := by
    by_contra hne'
    have hle : p.1.1 ≤ Ordinal.omega 1 := Set.mem_Iic.1 p.1.2
    exact lt_irrefl _ (hgt p.1.1 (lt_of_le_of_ne hle hne'))
  have hpYs : p ∈ dowkerYstar Q := Or.inl hp1
  have hpF : p ∈ F :=
    closure_minimal (fun q hq => ((hE 0 q).1 hq).1) hF (hpα 0 (Ordinal.omega_pos 1))
  have hpt : p.1 = dowkerTop := Subtype.ext hp1
  have hpU : p ∈ U := hFU p hpF hpt
  obtain ⟨q, hqU', hqE⟩ := mem_closure_iff.1 (hpα 0 (Ordinal.omega_pos 1)) U hU hpU
  exact ((hE 0 q).1 hqE).2.2.2 hqU'

/-- Core of the normality of `Y*`: two closed subsets of `W × I` disjoint on `Y*` can be separated
by open sets of `W × I` which are disjoint on `Y*`. -/
private theorem dowker_Ystar_core (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q)
    (F G : Set (OrdinalW × unitInterval)) (hF : IsClosed F) (hG : IsClosed G)
    (hFG : ∀ q ∈ dowkerYstar Q, q ∈ F → q ∈ G → False) :
    ∃ W1 W2 : Set (OrdinalW × unitInterval), IsOpen W1 ∧ IsOpen W2 ∧
      (∀ q ∈ dowkerYstar Q, q ∈ F → q ∈ W1) ∧ (∀ q ∈ dowkerYstar Q, q ∈ G → q ∈ W2) ∧
      (∀ q ∈ dowkerYstar Q, q ∈ W1 → q ∈ W2 → False) := by
  have : CompactSpace OrdinalW := isCompactSpace_ordinalW.2
  have : T2Space OrdinalW := isCompactSpace_ordinalW.1
  have hlev : IsClosed {p : OrdinalW × unitInterval | p.1 = dowkerTop} :=
    isClosed_singleton.preimage continuous_fst
  have hdisjlev : Disjoint (F ∩ {p : OrdinalW × unitInterval | p.1 = dowkerTop})
      (G ∩ {p : OrdinalW × unitInterval | p.1 = dowkerTop}) := by
    rw [Set.disjoint_left]
    rintro q ⟨hqF, hqt⟩ ⟨hqG, _⟩
    exact hFG q (Or.inl (congrArg Subtype.val hqt)) hqF hqG
  obtain ⟨U0, V0, hU0, hV0, hFl, hGl, hUV⟩ :=
    normal_separation (hF.inter hlev) (hG.inter hlev) hdisjlev
  have hFU : ∀ q : OrdinalW × unitInterval, q ∈ F → q.1 = dowkerTop → q ∈ U0 :=
    fun q h1 h2 => hFl ⟨h1, h2⟩
  have hGV : ∀ q : OrdinalW × unitInterval, q ∈ G → q.1 = dowkerTop → q ∈ V0 :=
    fun q h1 h2 => hGl ⟨h1, h2⟩
  obtain ⟨αF, hαF, hαF'⟩ := dowker_claimD Q F U0 hF hU0 hFU
  obtain ⟨αG, hαG, hαG'⟩ := dowker_claimD Q G V0 hG hV0 hGV
  set α := max αF αG with hαdef
  have hα : α < Ordinal.omega 1 := max_lt hαF hαG
  have hFα : ∀ q ∈ dowkerYstar Q, q ∈ F → α < q.1.1 → q ∈ U0 := fun q hq hqF hqα =>
    hαF' q hq hqF (lt_of_le_of_lt (le_max_left _ _) hqα)
  have hGα : ∀ q ∈ dowkerYstar Q, q ∈ G → α < q.1.1 → q ∈ V0 := fun q hq hqG hqα =>
    hαG' q hq hqG (lt_of_le_of_lt (le_max_right _ _) hqα)
  have hXsO : IsOpen {q : OrdinalW × unitInterval | q.1.1 ≤ α} :=
    (dowker_Xalpha_clopen α hα).isOpen.preimage continuous_fst
  have hgtO : IsOpen {q : OrdinalW × unitInterval | α < q.1.1} :=
    (dowker_gt_clopen α hα).isOpen.preimage continuous_fst
  have hYα_sub : ∀ q ∈ dowkerYstar Q, q.1.1 ≤ α → q ∈ dowkerYalpha Q α := by
    intro q hq hqα
    rcases (show q.1.1 = Ordinal.omega 1 ∨ q ∈ dowkerY Q from hq) with h | h
    · exact absurd (h ▸ hqα) (not_le.2 hα)
    · exact ⟨h, hqα⟩
  have hYα_Ys : dowkerYalpha Q α ⊆ dowkerYstar Q := fun q hq => Or.inr hq.1
  have hcl1 : IsClosed (Subtype.val ⁻¹' F : Set ↥(dowkerYalpha Q α)) :=
    hF.preimage continuous_subtypeVal
  have hcl2 : IsClosed (Subtype.val ⁻¹' G : Set ↥(dowkerYalpha Q α)) :=
    hG.preimage continuous_subtypeVal
  have hdisjY : Disjoint (Subtype.val ⁻¹' F : Set ↥(dowkerYalpha Q α))
      (Subtype.val ⁻¹' G) := by
    rw [Set.disjoint_left]
    intro y hyF hyG
    exact hFG y.1 (hYα_Ys y.2) hyF hyG
  have : NormalSpace ↥(dowkerYalpha Q α) :=
    (isNormalSpace_iff.1 (dowker_Yalpha_normal Q hQ α hα)).2
  obtain ⟨O1, O2, hO1, hO2, hF1O, hG2O, hO12⟩ := normal_separation hcl1 hcl2 hdisjY
  obtain ⟨G1, hG1, hG1eq⟩ := isOpen_induced_iff.1 hO1
  obtain ⟨G2, hG2, hG2eq⟩ := isOpen_induced_iff.1 hO2
  have hF1 : ∀ q ∈ dowkerYalpha Q α, q ∈ F → q ∈ G1 := fun q hqY hqF => by
    have h := hF1O (show (⟨q, hqY⟩ : ↥(dowkerYalpha Q α)) ∈ Subtype.val ⁻¹' F from hqF)
    rw [← hG1eq] at h
    exact h
  have hG2' : ∀ q ∈ dowkerYalpha Q α, q ∈ G → q ∈ G2 := fun q hqY hqG => by
    have h := hG2O (show (⟨q, hqY⟩ : ↥(dowkerYalpha Q α)) ∈ Subtype.val ⁻¹' G from hqG)
    rw [← hG2eq] at h
    exact h
  have hdisjG : ∀ q ∈ dowkerYalpha Q α, q ∈ G1 → q ∈ G2 → False := by
    intro q hqY h1 h2
    have h1' : (⟨q, hqY⟩ : ↥(dowkerYalpha Q α)) ∈ O1 := by
      rw [← hG1eq]
      exact h1
    have h2' : (⟨q, hqY⟩ : ↥(dowkerYalpha Q α)) ∈ O2 := by
      rw [← hG2eq]
      exact h2
    exact Set.disjoint_left.1 hO12 h1' h2'
  refine ⟨(G1 ∩ {q : OrdinalW × unitInterval | q.1.1 ≤ α}) ∪
      (U0 ∩ {q : OrdinalW × unitInterval | α < q.1.1}),
    (G2 ∩ {q : OrdinalW × unitInterval | q.1.1 ≤ α}) ∪
      (V0 ∩ {q : OrdinalW × unitInterval | α < q.1.1}),
    (hG1.inter hXsO).union (hU0.inter hgtO), (hG2.inter hXsO).union (hV0.inter hgtO), ?_, ?_, ?_⟩
  · intro q hq hqF
    by_cases hqα : q.1.1 ≤ α
    · exact Or.inl ⟨hF1 q (hYα_sub q hq hqα) hqF, hqα⟩
    · exact Or.inr ⟨hFα q hq hqF (not_le.1 hqα), not_le.1 hqα⟩
  · intro q hq hqG
    by_cases hqα : q.1.1 ≤ α
    · exact Or.inl ⟨hG2' q (hYα_sub q hq hqα) hqG, hqα⟩
    · exact Or.inr ⟨hGα q hq hqG (not_le.1 hqα), not_le.1 hqα⟩
  · intro q hq h1 h2
    rcases h1 with ⟨h1a, h1b⟩ | ⟨h1a, h1b⟩
    · rcases h2 with ⟨h2a, h2b⟩ | ⟨h2a, h2b⟩
      · exact hdisjG q (hYα_sub q hq h1b) h1a h2a
      · exact absurd (show q.1.1 ≤ α from h1b) (not_le.2 (show α < q.1.1 from h2b))
    · rcases h2 with ⟨h2a, h2b⟩ | ⟨h2a, h2b⟩
      · exact absurd (show q.1.1 ≤ α from h2b) (not_le.2 (show α < q.1.1 from h1b))
      · exact Set.disjoint_left.1 hUV h1a h2a

/-- Engelking 6.2.20. The space `Y*` of Dowker's example is normal. -/
theorem dowker_Ystar_normal (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q) :
    IsNormalSpace ↥(dowkerYstar Q) := by
  have : T2Space OrdinalW := isCompactSpace_ordinalW.1
  unfold IsNormalSpace
  refine ⟨inferInstance, ?_⟩
  intro A B hA hB hAB
  obtain ⟨F, hF, rfl⟩ := isClosed_induced_iff.1 hA
  obtain ⟨G, hG, rfl⟩ := isClosed_induced_iff.1 hB
  have hFG : ∀ q ∈ dowkerYstar Q, q ∈ F → q ∈ G → False := fun q hq hqF hqG =>
    (Set.eq_empty_iff_forall_notMem.1 hAB ⟨q, hq⟩) ⟨hqF, hqG⟩
  obtain ⟨W1, W2, hW1, hW2, hP1, hP2, hP3⟩ := dowker_Ystar_core Q hQ F G hF hG hFG
  refine ⟨Subtype.val ⁻¹' W1, Subtype.val ⁻¹' W2, hW1.preimage continuous_subtypeVal,
    hW2.preimage continuous_subtypeVal, fun x hx => hP1 x.1 x.2 hx,
    fun x hx => hP2 x.1 x.2 hx, ?_⟩
  exact Set.eq_empty_iff_forall_notMem.2 fun x hx => hP3 x.1 x.2 hx.1 hx.2

/-- Engelking 6.2.20. The space `Y` of Dowker's example is normal. -/
theorem dowker_Y_normal (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q) :
    IsNormalSpace ↥(dowkerY Q) := by
  have : T2Space OrdinalW := isCompactSpace_ordinalW.1
  unfold IsNormalSpace
  refine ⟨inferInstance, ?_⟩
  intro A B hA hB hAB
  obtain ⟨F, hF, rfl⟩ := isClosed_induced_iff.1 hA
  obtain ⟨G, hG, rfl⟩ := isClosed_induced_iff.1 hB
  have hYYs : dowkerY Q ⊆ dowkerYstar Q := fun p hp => Or.inr hp
  have hFGY : ∀ q ∈ dowkerY Q, q ∈ F → q ∈ G → False := fun q hq hqF hqG =>
    (Set.eq_empty_iff_forall_notMem.1 hAB ⟨q, hq⟩) ⟨hqF, hqG⟩
  have hFG' : ∀ q ∈ dowkerYstar Q, q ∈ closure (F ∩ dowkerY Q) →
      q ∈ closure (G ∩ dowkerY Q) → False :=
    fun q hq h1 h2 => dowker_K Q hQ F G hF hG hFGY q hq h1 h2
  obtain ⟨W1, W2, hW1, hW2, hP1, hP2, hP3⟩ :=
    dowker_Ystar_core Q hQ _ _ isClosed_closure isClosed_closure hFG'
  refine ⟨Subtype.val ⁻¹' W1, Subtype.val ⁻¹' W2, hW1.preimage continuous_subtypeVal,
    hW2.preimage continuous_subtypeVal, ?_, ?_, ?_⟩
  · intro x hx
    exact hP1 x.1 (hYYs x.2) (subset_closure ⟨hx, x.2⟩)
  · intro x hx
    exact hP2 x.1 (hYYs x.2) (subset_closure ⟨hx, x.2⟩)
  · exact Set.eq_empty_iff_forall_notMem.2 fun x hx => hP3 x.1 (hYYs x.2) hx.1 hx.2

/-- The class of `0` lies in every `S_γ`. -/
private theorem dowkerClass0_sub (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q)
    (γ : Ordinal.{0}) : dowkerClass 0 ⊆ dowkerS Q γ := by
  intro w hw
  show ∀ δ : Ordinal.{0}, γ ≤ δ → δ < Ordinal.omega 1 → w ∉ Q δ
  intro δ _ hδ hwQ
  obtain ⟨x, hx⟩ := hQ.1 δ hδ
  rw [hx] at hwQ
  apply hQ.2.2 δ hδ
  rw [hx, dowker_rat_eq_class_zero]
  exact (dowkerClass_eq (show dowkerRel x w from hwQ)).trans
    (dowkerClass_eq (show dowkerRel 0 w from hw)).symm

/-- A point over `ω₁` with second coordinate in the closure of `T` lies in the closure of the
points over `ω₁`-segments with second coordinate in `T`. -/
private theorem dowker_level_mem_closure (T : Set unitInterval) (x0 : unitInterval)
    (hx0 : x0 ∈ closure T) :
    (dowkerTop, x0) ∈ closure {z : OrdinalW × unitInterval | z.1.1 < Ordinal.omega 1 ∧ z.2 ∈ T} := by
  rw [mem_closure_iff]
  intro O hO hpO
  obtain ⟨u, v, hu, hv, hpu, hpv, huv⟩ := isOpen_prod_iff.1 hO dowkerTop x0 hpO
  rcases dowkerW_base_aux u hu dowkerTop hpu with h | ⟨y, hyt, hsub⟩
  · exact absurd (congrArg Subtype.val h) (Ordinal.omega_pos 1).ne'
  · have hyω : y.1 < Ordinal.omega 1 := hyt
    have hγω : Order.succ y.1 < Ordinal.omega 1 := dowker_omega1_isSuccLimit.succ_lt hyω
    let γ : OrdinalW := ⟨Order.succ y.1, Set.mem_Iic.2 hγω.le⟩
    have hyγ : y < γ := Order.lt_succ y.1
    have hγt : γ ≤ dowkerTop := hγω.le
    have hγu : γ ∈ u := hsub ⟨hyγ, hγt⟩
    obtain ⟨x', hx'v, hx'T⟩ := mem_closure_iff.1 hx0 v hv hpv
    exact ⟨(γ, x'), huv ⟨hγu, hx'v⟩, hγω, hx'T⟩

/-- Every point of `Y*` lies in the closure of `Y` (the sets `S_γ` are dense). -/
private theorem dowker_Ystar_sub_closure (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q)
    (p : OrdinalW × unitInterval) (hp : p ∈ dowkerYstar Q) : p ∈ closure (dowkerY Q) := by
  by_cases hpY : p ∈ dowkerY Q
  · exact subset_closure hpY
  have hp' : p.1.1 = Ordinal.omega 1 ∨ p ∈ dowkerY Q := hp
  have hp1' : p.1.1 = Ordinal.omega 1 := hp'.resolve_right hpY
  rw [mem_closure_iff]
  intro O hO hpO
  obtain ⟨u, v, hu, hv, hpu, hpv, huv⟩ := isOpen_prod_iff.1 hO p.1 p.2 hpO
  have htop : p.1 = dowkerTop := Subtype.ext hp1'
  rw [htop] at hpu
  rcases dowkerW_base_aux u hu dowkerTop hpu with h | ⟨y, hyt, hsub⟩
  · exact absurd (congrArg Subtype.val h) (Ordinal.omega_pos 1).ne'
  · have hyω : y.1 < Ordinal.omega 1 := hyt
    have hγω : Order.succ y.1 < Ordinal.omega 1 := dowker_omega1_isSuccLimit.succ_lt hyω
    let γ : OrdinalW := ⟨Order.succ y.1, Set.mem_Iic.2 hγω.le⟩
    have hyγ : y < γ := Order.lt_succ y.1
    have hγt : γ ≤ dowkerTop := hγω.le
    have hγu : γ ∈ u := hsub ⟨hyγ, hγt⟩
    obtain ⟨x', hx'S, hx'v⟩ := (dowkerS_dense Q hQ γ.1).exists_mem_open hv ⟨p.2, hpv⟩
    exact ⟨(γ, x'), huv ⟨hγu, hx'v⟩, hγω, hx'S⟩

/-- The space `Y` is Tychonoff, being a subspace of the compact Hausdorff space `W × I`. -/
private theorem dowker_Y_tychonoff (Q : Ordinal.{0} → Set unitInterval) :
    IsTychonoff ↥(dowkerY Q) := by
  have : CompactSpace OrdinalW := isCompactSpace_ordinalW.2
  have : T2Space OrdinalW := isCompactSpace_ordinalW.1
  exact isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩

/-- Engelking 6.2.20. The space `Y` of Dowker's example is not strongly zero-dimensional. -/
theorem dowker_Y_not_stronglyZeroDimensional (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q) :
    ¬ IsStronglyZeroDimensional ↥(dowkerY Q) := by
  intro hSZ
  have : CompactSpace OrdinalW := isCompactSpace_ordinalW.2
  have : T2Space OrdinalW := isCompactSpace_ordinalW.1
  have hT : IsTychonoff ↥(dowkerY Q) := isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩
  have hne : Nonempty ↥(dowkerY Q) := hSZ.1
  -- the sets `A = {y₂ = 0}` and `B = {y₂ = 1}` of `Y` are completely separated by the projection
  let A : Set ↥(dowkerY Q) := {y | (y : OrdinalW × unitInterval).2 = 0}
  let B : Set ↥(dowkerY Q) := {y | (y : OrdinalW × unitInterval).2 = 1}
  have hsep : CompletelySeparated A B :=
    ⟨fun y => (y : OrdinalW × unitInterval).2, continuous_snd.comp continuous_subtypeVal,
      fun y hy => hy, fun y hy => hy⟩
  obtain ⟨U, hUc, hAU, hUB⟩ := (isStronglyZeroDimensional_iff_clopen_between hne hT).1 hSZ A B hsep
  obtain ⟨t, ht, hUt⟩ := isClosed_induced_iff.1 hUc.isClosed
  obtain ⟨s, hs, hUs⟩ := isClosed_induced_iff.1 hUc.isOpen.isClosed_compl
  have hmemU : ∀ y : ↥(dowkerY Q), y ∈ U ↔ (y : OrdinalW × unitInterval) ∈ t := fun y => by
    rw [← hUt]
    rfl
  have hmemUc : ∀ y : ↥(dowkerY Q), y ∈ Uᶜ ↔ (y : OrdinalW × unitInterval) ∈ s := fun y => by
    rw [← hUs]
    rfl
  have hdisjYs : ∀ q ∈ dowkerY Q, q ∈ t → q ∈ s → False := by
    intro q hqY hqt hqs
    exact (hmemUc ⟨q, hqY⟩).2 hqs ((hmemU ⟨q, hqY⟩).2 hqt)
  have hYcov : dowkerY Q ⊆ (t ∩ dowkerY Q) ∪ (s ∩ dowkerY Q) := by
    intro q hqY
    by_cases hqt : q ∈ t
    · exact Or.inl ⟨hqt, hqY⟩
    · refine Or.inr ⟨?_, hqY⟩
      exact (hmemUc ⟨q, hqY⟩).1 (fun hU => hqt ((hmemU ⟨q, hqY⟩).1 hU))
  have hBU : ∀ y ∈ B, y ∈ Uᶜ := fun y hyB hyU => hUB hyU hyB
  have hAsub : {z : OrdinalW × unitInterval | z.1.1 < Ordinal.omega 1 ∧ z.2 ∈ ({0} : Set unitInterval)}
      ⊆ t ∩ dowkerY Q := by
    rintro z ⟨hzω, hz0⟩
    have hz0' : z.2 = 0 := hz0
    have h0cls : (0 : unitInterval) ∈ dowkerClass 0 := ⟨0, by simp⟩
    have hzY : z ∈ dowkerY Q := ⟨hzω, by rw [hz0']; exact dowkerClass0_sub Q hQ _ h0cls⟩
    have hzA : (⟨z, hzY⟩ : ↥(dowkerY Q)) ∈ A := hz0'
    exact ⟨(hmemU ⟨z, hzY⟩).1 (hAU hzA), hzY⟩
  have hBsub : {z : OrdinalW × unitInterval | z.1.1 < Ordinal.omega 1 ∧ z.2 ∈ ({1} : Set unitInterval)}
      ⊆ s ∩ dowkerY Q := by
    rintro z ⟨hzω, hz1⟩
    have hz1' : z.2 = 1 := hz1
    have h1cls : (1 : unitInterval) ∈ dowkerClass 0 := ⟨1, by simp⟩
    have hzY : z ∈ dowkerY Q := ⟨hzω, by rw [hz1']; exact dowkerClass0_sub Q hQ _ h1cls⟩
    have hzB : (⟨z, hzY⟩ : ↥(dowkerY Q)) ∈ B := hz1'
    exact ⟨(hmemUc ⟨z, hzY⟩).1 (hBU _ hzB), hzY⟩
  have hpA0 : (dowkerTop, (0 : unitInterval)) ∈ closure (t ∩ dowkerY Q) :=
    closure_mono hAsub (dowker_level_mem_closure {0} 0 (subset_closure (Set.mem_singleton _)))
  have hpB1 : (dowkerTop, (1 : unitInterval)) ∈ closure (s ∩ dowkerY Q) :=
    closure_mono hBsub (dowker_level_mem_closure {1} 1 (subset_closure (Set.mem_singleton _)))
  let T1 : Set unitInterval := {x | (dowkerTop, x) ∈ closure (t ∩ dowkerY Q)}
  let T2 : Set unitInterval := {x | (dowkerTop, x) ∈ closure (s ∩ dowkerY Q)}
  have hT1 : IsClosed T1 := isClosed_closure.preimage (continuous_const.prodMk continuous_id)
  have hT2 : IsClosed T2 := isClosed_closure.preimage (continuous_const.prodMk continuous_id)
  have hcov : (Set.univ : Set unitInterval) ⊆ T1 ∪ T2 := by
    intro x _
    have hx : (dowkerTop, x) ∈ closure (dowkerY Q) :=
      dowker_Ystar_sub_closure Q hQ (dowkerTop, x) (Or.inl rfl)
    have hx2 := closure_mono hYcov hx
    rw [closure_union] at hx2
    rcases hx2 with h | h
    · exact Or.inl h
    · exact Or.inr h
  have hdisj : (Set.univ : Set unitInterval) ∩ (T1 ∩ T2) = ∅ := by
    ext x
    constructor
    · rintro ⟨_, h1, h2⟩
      exact (dowker_K Q hQ t s ht hs hdisjYs (dowkerTop, x) (Or.inl rfl) h1 h2).elim
    · intro h
      exact ((Set.mem_empty_iff_false x).1 h).elim
  rcases (isPreconnected_iff_subset_of_disjoint_closed.1 isPreconnected_univ) T1 T2 hT1 hT2 hcov hdisj
    with h | h
  · exact dowker_K Q hQ t s ht hs hdisjYs (dowkerTop, 1) (Or.inl rfl) (h (Set.mem_univ 1)) hpB1
  · exact dowker_K Q hQ t s ht hs hdisjYs (dowkerTop, 0) (Or.inl rfl) hpA0 (h (Set.mem_univ 0))

/-! ### Transport of properties along homeomorphisms (for the superspace remark) -/

private theorem dowker_isZD_of_homeo {X : Type*} {Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) (hY : IsZeroDimensional Y) : IsZeroDimensional X := by
  obtain ⟨hne, ht1, hZ⟩ := isZeroDimensional_iff.1 hY
  obtain ⟨y⟩ := hne
  have hB := zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.1 hZ
  have hB' := e.isInducing.isTopologicalBasis hB
  have hZ' : ZeroDimensionalSpace X := ZeroDimensionalSpace.of_isTopologicalBasis (by
    rintro U ⟨V, hV, rfl⟩
    exact hV.preimage e.continuous) hB'
  exact isZeroDimensional_iff.2 ⟨⟨e.symm y⟩, e.isEmbedding.t1Space, hZ'⟩

private theorem dowker_normal_of_homeo {X : Type*} {Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) (hY : IsNormalSpace Y) : IsNormalSpace X := by
  rw [isNormalSpace_iff_t4Space] at hY ⊢
  exact e.symm.t4Space

private theorem dowker_sz_of_homeo {X : Type*} {Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) (hX : IsTychonoff X) (hY : IsTychonoff Y) (hSZ : IsStronglyZeroDimensional X) :
    IsStronglyZeroDimensional Y := by
  have hneX : Nonempty X := hSZ.1
  have hneY : Nonempty Y := ⟨e (Classical.choice hneX)⟩
  rw [isStronglyZeroDimensional_iff_clopen_between hneY hY]
  intro A B hAB
  obtain ⟨f, hf⟩ := hAB
  unfold Separates at hf
  obtain ⟨hfc, hf0, hf1⟩ := hf
  have hAB' : CompletelySeparated (e ⁻¹' A) (e ⁻¹' B) := by
    refine ⟨fun x => f (e x), ?_⟩
    unfold Separates
    exact ⟨hfc.comp e.continuous, fun x hx => hf0 (e x) hx, fun x hx => hf1 (e x) hx⟩
  obtain ⟨U, hUc, hAU, hUB⟩ :=
    (isStronglyZeroDimensional_iff_clopen_between hneX hX).1 hSZ _ _ hAB'
  refine ⟨e.symm ⁻¹' U, hUc.preimage e.symm.continuous, ?_, ?_⟩
  · intro y hy
    exact hAU (show e.symm y ∈ e ⁻¹' A by simpa using hy)
  · intro y hyU hyB
    exact hUB hyU (show e.symm y ∈ e ⁻¹' B by simpa using hyB)

/-- Engelking 6.2.20 (remark). A strongly zero-dimensional space may contain a non-empty normal subspace
which is not strongly zero-dimensional. This is the book's consequence of the zero-dimensionality of `Y`,
Corollary 6.2.17 and Theorem 6.2.7. -/
theorem dowker_strongZD_superspace_with_normal_subspace :
    ∃ (Z : Type u) (_ : TopologicalSpace Z), IsStronglyZeroDimensional Z ∧
      ∃ A : Set Z, A.Nonempty ∧ IsNormalSpace ↥A ∧ ¬ IsStronglyZeroDimensional ↥A := by
  obtain ⟨Q, hQ⟩ := dowker_exists_sequence
  have hY := dowker_Y_zeroDimensional Q hQ
  have hYne : Nonempty ↥(dowkerY Q) := hY.1
  have hW : Small.{0} OrdinalW := by
    unfold OrdinalW
    infer_instance
  have hsmall : Small.{u} ↥(dowkerY Q) := small_lift _
  -- a copy `X` of `Y` living in the universe `u`
  let X : Type u := Shrink.{u} ↥(dowkerY Q)
  let eX : ↥(dowkerY Q) ≃ₜ X := Shrink.homeomorph (dowkerY Q)
  have hXZD : IsZeroDimensional X := dowker_isZD_of_homeo eX.symm hY
  obtain ⟨K, hKZD, -⟩ := exists_isZeroDimensional_compactification_weight hXZD _ rfl
  have hSZZ : IsStronglyZeroDimensional K.Y :=
    isStronglyZeroDimensional_of_isZeroDimensional_of_isLindelofSpace hKZD
      (isLindelofSpace_iff_mathlib.2 ⟨inferInstance, inferInstance⟩)
  obtain ⟨y0⟩ := hYne
  have hAne : (Set.range K.c).Nonempty := ⟨K.c (eX y0), Set.mem_range_self _⟩
  let eA : ↥(dowkerY Q) ≃ₜ ↥(Set.range K.c) := eX.trans K.isEmbedding.toHomeomorph
  have hTyA : IsTychonoff ↥(Set.range K.c) := isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩
  refine ⟨K.Y, inferInstance, hSZZ, Set.range K.c, hAne, ?_, ?_⟩
  · exact dowker_normal_of_homeo eA.symm (dowker_Y_normal Q hQ)
  · intro hS
    exact dowker_Y_not_stronglyZeroDimensional Q hQ
      (dowker_sz_of_homeo eA.symm hTyA (dowker_Y_tychonoff Q) hS)

/-- Engelking 6.2.20 (remark). Zero-dimensionality of `Y` does not imply that the Čech–Stone compactification
of `Y` is zero-dimensional. -/
theorem dowker_stoneCech_Y_not_zeroDimensional (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q) :
    ¬ IsZeroDimensional (StoneCech ↥(dowkerY Q)) := by
  intro hZ
  have hL : IsLindelofSpace (StoneCech ↥(dowkerY Q)) :=
    isLindelofSpace_iff_mathlib.2 ⟨inferInstance, inferInstance⟩
  have hSZ : IsStronglyZeroDimensional (StoneCech ↥(dowkerY Q)) :=
    isStronglyZeroDimensional_of_isZeroDimensional_of_isLindelofSpace hZ hL
  exact dowker_Y_not_stronglyZeroDimensional Q hQ
    ((isStronglyZeroDimensional_stoneCech_iff (dowker_Y_tychonoff Q)).1 hSZ)

/-- Engelking 6.2.20. LOCAL DEF: the inclusion `Y ⊂ Y*`, sending a point of `Y` to the same point of `Y*`. -/
def dowkerInclYstar (Q : Ordinal.{0} → Set unitInterval) (y : ↥(dowkerY Q)) : ↥(dowkerYstar Q) :=
  ⟨y.1, Or.inr y.2⟩

/-! ### Extension of bounded continuous functions from `Y` to `Y*` -/

/-- The closed set `P_r = cl {y ∈ Y : f y ≤ r}` of `W × I`. -/
private noncomputable def dowkerPZ (Q : Ordinal.{0} → Set unitInterval) (f : ↥(dowkerY Q) → unitInterval) (r : ℝ) :
    Set (OrdinalW × unitInterval) :=
  closure (Subtype.val '' {y : ↥(dowkerY Q) | (f y : ℝ) ≤ r})

/-- The closed set `Q_r = cl {y ∈ Y : r ≤ f y}` of `W × I`. -/
private noncomputable def dowkerQZ (Q : Ordinal.{0} → Set unitInterval) (f : ↥(dowkerY Q) → unitInterval) (r : ℝ) :
    Set (OrdinalW × unitInterval) :=
  closure (Subtype.val '' {y : ↥(dowkerY Q) | r ≤ (f y : ℝ)})

/-- A point of `Y` lying in `P_r` satisfies `f ≤ r` (the set `{f ≤ r}` is closed in `Y`). -/
private theorem dowkerPZ_Y (Q : Ordinal.{0} → Set unitInterval) (f : ↥(dowkerY Q) → unitInterval)
    (hf : Continuous f) (r : ℝ) (q : OrdinalW × unitInterval) (hq : q ∈ dowkerY Q)
    (hqP : q ∈ dowkerPZ Q f r) : (f ⟨q, hq⟩ : ℝ) ≤ r := by
  have hc : Continuous (fun y : ↥(dowkerY Q) => (f y : ℝ)) := continuous_subtypeVal.comp hf
  obtain ⟨T, hT, hTA⟩ := isClosed_induced_iff.1 (isClosed_le hc continuous_const)
  have hsub : Subtype.val '' {y : ↥(dowkerY Q) | (f y : ℝ) ≤ r} ⊆ T := by
    rintro _ ⟨y, hy, rfl⟩
    have hy' : y ∈ Subtype.val ⁻¹' T := by
      rw [hTA]
      exact hy
    exact hy'
  have hqT : q ∈ T := closure_minimal hsub hT hqP
  have hq' : (⟨q, hq⟩ : ↥(dowkerY Q)) ∈ Subtype.val ⁻¹' T := hqT
  rw [hTA] at hq'
  exact hq'

/-- A point of `Y` lying in `Q_r` satisfies `r ≤ f`. -/
private theorem dowkerQZ_Y (Q : Ordinal.{0} → Set unitInterval) (f : ↥(dowkerY Q) → unitInterval)
    (hf : Continuous f) (r : ℝ) (q : OrdinalW × unitInterval) (hq : q ∈ dowkerY Q)
    (hqP : q ∈ dowkerQZ Q f r) : r ≤ (f ⟨q, hq⟩ : ℝ) := by
  have hc : Continuous (fun y : ↥(dowkerY Q) => (f y : ℝ)) := continuous_subtypeVal.comp hf
  obtain ⟨T, hT, hTA⟩ := isClosed_induced_iff.1 (isClosed_le continuous_const hc)
  have hsub : Subtype.val '' {y : ↥(dowkerY Q) | r ≤ (f y : ℝ)} ⊆ T := by
    rintro _ ⟨y, hy, rfl⟩
    have hy' : y ∈ Subtype.val ⁻¹' T := by
      rw [hTA]
      exact hy
    exact hy'
  have hqT : q ∈ T := closure_minimal hsub hT hqP
  have hq' : (⟨q, hq⟩ : ↥(dowkerY Q)) ∈ Subtype.val ⁻¹' T := hqT
  rw [hTA] at hq'
  exact hq'

/-- The sets `P_r` increase with `r`. -/
private theorem dowkerPZ_mono (Q : Ordinal.{0} → Set unitInterval) (f : ↥(dowkerY Q) → unitInterval)
    {r s : ℝ} (h : r ≤ s) : dowkerPZ Q f r ⊆ dowkerPZ Q f s :=
  closure_mono (Set.image_mono fun y hy => le_trans (show (f y : ℝ) ≤ r from hy) h)

/-- `P_r` is empty for `r < 0`. -/
private theorem dowkerPZ_neg (Q : Ordinal.{0} → Set unitInterval) (f : ↥(dowkerY Q) → unitInterval)
    {r : ℝ} (hr : r < 0) : dowkerPZ Q f r = ∅ := by
  have h : Subtype.val '' {y : ↥(dowkerY Q) | (f y : ℝ) ≤ r} = ∅ := by
    apply Set.image_eq_empty.2
    apply Set.eq_empty_iff_forall_notMem.2
    intro y hy
    have h0 : (0 : ℝ) ≤ (f y : ℝ) := (f y).2.1
    have hy' : (f y : ℝ) ≤ r := hy
    linarith
  unfold dowkerPZ
  rw [h, closure_empty]

/-- `P_r` contains `Y*` for `r ≥ 1`. -/
private theorem dowkerPZ_one (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q)
    (f : ↥(dowkerY Q) → unitInterval) {r : ℝ} (hr : 1 ≤ r) (p : ↥(dowkerYstar Q)) :
    p.1 ∈ dowkerPZ Q f r := by
  have hsub : dowkerY Q ⊆ Subtype.val '' {y : ↥(dowkerY Q) | (f y : ℝ) ≤ r} := fun z hz =>
    ⟨⟨z, hz⟩, ((f ⟨z, hz⟩).2.2).trans hr, rfl⟩
  exact closure_mono hsub (dowker_Ystar_sub_closure Q hQ p.1 p.2)

/-- `P_r` and `Q_s` are disjoint in `Y*` when `r < s` (by the closure lemma). -/
private theorem dowkerPZ_disjoint (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q)
    (f : ↥(dowkerY Q) → unitInterval) (hf : Continuous f) {r s : ℝ} (hrs : r < s)
    (p : ↥(dowkerYstar Q)) (h1 : p.1 ∈ dowkerPZ Q f r) (h2 : p.1 ∈ dowkerQZ Q f s) : False := by
  have hpF : p.1 ∈ closure (dowkerPZ Q f r ∩ dowkerY Q) := by
    refine closure_mono ?_ h1
    rintro _ ⟨y, hy, rfl⟩
    exact ⟨subset_closure ⟨y, hy, rfl⟩, y.2⟩
  have hpG : p.1 ∈ closure (dowkerQZ Q f s ∩ dowkerY Q) := by
    refine closure_mono ?_ h2
    rintro _ ⟨y, hy, rfl⟩
    exact ⟨subset_closure ⟨y, hy, rfl⟩, y.2⟩
  have hFG : ∀ q ∈ dowkerY Q, q ∈ dowkerPZ Q f r → q ∈ dowkerQZ Q f s → False := fun q hq h1' h2' => by
    have e1 := dowkerPZ_Y Q f hf r q hq h1'
    have e2 := dowkerQZ_Y Q f hf s q hq h2'
    linarith
  exact dowker_K Q hQ (dowkerPZ Q f r) (dowkerQZ Q f s) isClosed_closure isClosed_closure hFG
    p.1 p.2 hpF hpG

/-- Interpolation: `P_r` lies in the interior (in `Y*`) of `P_s` when `r < s`. -/
private theorem dowker_interior (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q)
    (f : ↥(dowkerY Q) → unitInterval) (hf : Continuous f) {r s : ℝ} (hrs : r < s) :
    {p : ↥(dowkerYstar Q) | p.1 ∈ dowkerPZ Q f r} ⊆
      interior {p : ↥(dowkerYstar Q) | p.1 ∈ dowkerPZ Q f s} := by
  have : NormalSpace ↥(dowkerYstar Q) := (isNormalSpace_iff.1 (dowker_Ystar_normal Q hQ)).2
  have hrm : r < (r + s) / 2 := by linarith
  have hms : (r + s) / 2 < s := by linarith
  have hAc : IsClosed {p : ↥(dowkerYstar Q) | p.1 ∈ dowkerPZ Q f r} :=
    isClosed_closure.preimage continuous_subtypeVal
  have hBc : IsClosed {p : ↥(dowkerYstar Q) | p.1 ∈ dowkerQZ Q f ((r + s) / 2)} :=
    isClosed_closure.preimage continuous_subtypeVal
  have hdisj : Disjoint {p : ↥(dowkerYstar Q) | p.1 ∈ dowkerPZ Q f r}
      {p : ↥(dowkerYstar Q) | p.1 ∈ dowkerQZ Q f ((r + s) / 2)} :=
    Set.disjoint_left.2 fun p hpA hpB => dowkerPZ_disjoint Q hQ f hf hrm p hpA hpB
  obtain ⟨U1, U2, hU1, hU2, hAU1, hBU2, hU12⟩ := normal_separation hAc hBc hdisj
  have hU1S : U1 ⊆ {p : ↥(dowkerYstar Q) | p.1 ∈ dowkerPZ Q f s} := by
    intro q hq
    have hqB : q.1 ∉ dowkerQZ Q f ((r + s) / 2) := fun hqB =>
      Set.disjoint_left.1 hU12 hq (hBU2 hqB)
    show q.1 ∈ dowkerPZ Q f s
    unfold dowkerPZ
    rw [mem_closure_iff]
    intro O hO hqO
    have hO' : IsOpen (O ∩ (dowkerQZ Q f ((r + s) / 2))ᶜ) := hO.inter isClosed_closure.isOpen_compl
    obtain ⟨z, hzO', hzY⟩ := mem_closure_iff.1 (dowker_Ystar_sub_closure Q hQ q.1 q.2) _ hO'
      ⟨hqO, hqB⟩
    have hfz : (f ⟨z, hzY⟩ : ℝ) ≤ s := by
      by_contra hcon
      apply hzO'.2
      apply subset_closure
      refine ⟨⟨z, hzY⟩, ?_, rfl⟩
      show (r + s) / 2 ≤ (f ⟨z, hzY⟩ : ℝ)
      linarith [not_le.1 hcon]
    exact ⟨z, hzO'.1, ⟨⟨z, hzY⟩, hfz, rfl⟩⟩
  intro p hp
  exact interior_maximal hU1S hU1 (hAU1 hp)

/-- The extension value at `p ∈ Y*`: the infimum of the `r` with `p ∈ P_r`. -/
private noncomputable def dowkerFn (Q : Ordinal.{0} → Set unitInterval)
    (f : ↥(dowkerY Q) → unitInterval) (p : ↥(dowkerYstar Q)) : ℝ :=
  sInf {r : ℝ | p.1 ∈ dowkerPZ Q f r}

private theorem dowkerFn_nonempty (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q)
    (f : ↥(dowkerY Q) → unitInterval) (p : ↥(dowkerYstar Q)) :
    {r : ℝ | p.1 ∈ dowkerPZ Q f r}.Nonempty :=
  ⟨1, dowkerPZ_one Q hQ f le_rfl p⟩

private theorem dowkerFn_bddBelow (Q : Ordinal.{0} → Set unitInterval)
    (f : ↥(dowkerY Q) → unitInterval) (p : ↥(dowkerYstar Q)) :
    BddBelow {r : ℝ | p.1 ∈ dowkerPZ Q f r} := by
  refine ⟨0, fun r hr => ?_⟩
  by_contra h
  have hr' : p.1 ∈ dowkerPZ Q f r := hr
  rw [dowkerPZ_neg Q f (not_le.1 h)] at hr'
  exact hr'

private theorem dowkerFn_le (Q : Ordinal.{0} → Set unitInterval) (f : ↥(dowkerY Q) → unitInterval)
    (p : ↥(dowkerYstar Q)) {r : ℝ} (hr : p.1 ∈ dowkerPZ Q f r) : dowkerFn Q f p ≤ r :=
  csInf_le (dowkerFn_bddBelow Q f p) hr

/-- On `Y`, the function `dowkerFn` agrees with `f`. -/
private theorem dowkerFn_incl (Q : Ordinal.{0} → Set unitInterval)
    (f : ↥(dowkerY Q) → unitInterval) (hf : Continuous f) (y : ↥(dowkerY Q)) :
    dowkerFn Q f (dowkerInclYstar Q y) = (f y : ℝ) := by
  unfold dowkerFn
  have hset : {r : ℝ | (dowkerInclYstar Q y).1 ∈ dowkerPZ Q f r} = Set.Ici (f y : ℝ) := by
    ext r
    constructor
    · intro hr
      exact dowkerPZ_Y Q f hf r y.1 y.2 hr
    · intro hr
      exact subset_closure ⟨y, hr, rfl⟩
  rw [hset, csInf_Ici]

private theorem dowkerFn_lt_open (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q)
    (f : ↥(dowkerY Q) → unitInterval) (hf : Continuous f) (a : ℝ) :
    IsOpen {p : ↥(dowkerYstar Q) | dowkerFn Q f p < a} := by
  rw [isOpen_iff_forall_mem_open]
  intro p hp
  obtain ⟨r, hr, hra⟩ := exists_lt_of_csInf_lt (dowkerFn_nonempty Q hQ f p) hp
  obtain ⟨s, hrs, hsa⟩ := exists_between hra
  refine ⟨interior {q : ↥(dowkerYstar Q) | q.1 ∈ dowkerPZ Q f s}, fun q hq => ?_, isOpen_interior,
    dowker_interior Q hQ f hf hrs hr⟩
  have hq' : q.1 ∈ dowkerPZ Q f s :=
    (interior_subset hq : q ∈ {q : ↥(dowkerYstar Q) | q.1 ∈ dowkerPZ Q f s})
  exact lt_of_le_of_lt (dowkerFn_le Q f q hq') hsa

private theorem dowkerFn_gt_open (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q)
    (f : ↥(dowkerY Q) → unitInterval) (a : ℝ) :
    IsOpen {p : ↥(dowkerYstar Q) | a < dowkerFn Q f p} := by
  rw [isOpen_iff_forall_mem_open]
  intro p hp
  obtain ⟨r, har, hrF⟩ := exists_between (show a < dowkerFn Q f p from hp)
  have hpn : p.1 ∉ dowkerPZ Q f r := fun h => absurd (dowkerFn_le Q f p h) (not_le.2 hrF)
  refine ⟨{q : ↥(dowkerYstar Q) | q.1 ∉ dowkerPZ Q f r}, fun q hq => ?_, ?_, hpn⟩
  · have hlow : ∀ s' ∈ {r' : ℝ | q.1 ∈ dowkerPZ Q f r'}, r ≤ s' := fun s' hs' => by
      by_contra hlt
      exact hq (dowkerPZ_mono Q f (not_le.1 hlt).le hs')
    have hrq : r ≤ dowkerFn Q f q := le_csInf (dowkerFn_nonempty Q hQ f q) hlow
    exact lt_of_lt_of_le har hrq
  · exact (isClosed_closure.isOpen_compl).preimage continuous_subtypeVal

private theorem dowkerFn_continuous (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q)
    (f : ↥(dowkerY Q) → unitInterval) (hf : Continuous f) :
    Continuous (dowkerFn Q f) := by
  rw [continuous_iff_continuousAt]
  intro p
  refine tendsto_order.2 ⟨fun a ha => ?_, fun a ha => ?_⟩
  · exact Filter.eventually_of_mem ((dowkerFn_gt_open Q hQ f a).mem_nhds ha) fun q hq => hq
  · exact Filter.eventually_of_mem ((dowkerFn_lt_open Q hQ f hf a).mem_nhds ha) fun q hq => hq

/-- Every bounded continuous function on `Y` extends continuously to `Y*`. -/
private theorem dowker_realExt (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q)
    (f : ↥(dowkerY Q) → unitInterval) (hf : Continuous f) :
    ∃ F : ↥(dowkerYstar Q) → unitInterval, Continuous F ∧ ∀ y, F (dowkerInclYstar Q y) = f y := by
  refine ⟨fun p => Set.projIcc (0 : ℝ) 1 zero_le_one (dowkerFn Q f p), ?_, ?_⟩
  · exact continuous_projIcc.comp (dowkerFn_continuous Q hQ f hf)
  · intro y
    apply Subtype.ext
    show (Set.projIcc (0 : ℝ) 1 zero_le_one (dowkerFn Q f (dowkerInclYstar Q y)) : ℝ) = (f y : ℝ)
    rw [dowkerFn_incl Q f hf y, Set.projIcc_of_mem _ ⟨(f y).2.1, (f y).2.2⟩]

/-- Engelking 6.2.20 (step of the proof). `β Y* = β Y`: there is a homeomorphism `β Y ≃ₜ β Y*` that
extends the inclusion `Y ⊂ Y*` through the unit maps, so the two compactifications coincide. -/
theorem dowker_stoneCech_Ystar_eq_Y (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q) :
    ∃ h : Homeomorph (StoneCech ↥(dowkerY Q)) (StoneCech ↥(dowkerYstar Q)),
      ∀ y : ↥(dowkerY Q), h (stoneCechUnit y) = stoneCechUnit (dowkerInclYstar Q y) := by
  have : NormalSpace ↥(dowkerYstar Q) := (isNormalSpace_iff.1 (dowker_Ystar_normal Q hQ)).2
  have hj : Continuous (dowkerInclYstar Q) := by
    unfold dowkerInclYstar
    exact Continuous.subtype_mk continuous_subtypeVal _
  have hg : Continuous (fun y : ↥(dowkerY Q) => stoneCechUnit (dowkerInclYstar Q y)) :=
    continuous_stoneCechUnit.comp hj
  -- the extension `φ : βY → βY*` of the unit map of `Y*` restricted to `Y`
  have hφ : Continuous (stoneCechExtend hg) := continuous_stoneCechExtend hg
  have hφu : ∀ y : ↥(dowkerY Q), stoneCechExtend hg (stoneCechUnit y) =
      stoneCechUnit (dowkerInclYstar Q y) := fun y => stoneCechExtend_stoneCechUnit hg y
  -- `Y` is dense in `Y*`, so the image of the `Y`-units is dense in `βY*`
  have hjd : ∀ p : ↥(dowkerYstar Q), p ∈ closure (Set.range (dowkerInclYstar Q)) := by
    intro p
    rw [mem_closure_iff]
    intro O hO hpO
    obtain ⟨O', hO', rfl⟩ := isOpen_induced_iff.1 hO
    obtain ⟨z, hzO', hzY⟩ := mem_closure_iff.1 (dowker_Ystar_sub_closure Q hQ p.1 p.2) O' hO' hpO
    exact ⟨dowkerInclYstar Q ⟨z, hzY⟩, hzO', ⟨⟨z, hzY⟩, rfl⟩⟩
  have hdense : Dense (Set.range (fun y : ↥(dowkerY Q) => stoneCechUnit (dowkerInclYstar Q y))) := by
    have hsub : Set.range (stoneCechUnit : ↥(dowkerYstar Q) → StoneCech ↥(dowkerYstar Q)) ⊆
        closure (Set.range (fun y : ↥(dowkerY Q) => stoneCechUnit (dowkerInclYstar Q y))) := by
      rintro _ ⟨p, rfl⟩
      refine map_mem_closure continuous_stoneCechUnit (hjd p) ?_
      rintro _ ⟨y, rfl⟩
      exact ⟨y, rfl⟩
    intro x
    exact closure_minimal hsub isClosed_closure (denseRange_stoneCechUnit x)
  -- surjectivity: the image is compact, hence closed, and contains a dense set
  have hsurj : Function.Surjective (stoneCechExtend hg) := by
    intro x
    have hsub2 : Set.range (fun y : ↥(dowkerY Q) => stoneCechUnit (dowkerInclYstar Q y)) ⊆
        Set.range (stoneCechExtend hg) := by
      rintro _ ⟨y, rfl⟩
      exact ⟨stoneCechUnit y, hφu y⟩
    have hcl := closure_minimal hsub2 (isCompact_range hφ).isClosed
    exact hcl (hdense x)
  -- injectivity: distinct points of `βY` are separated by functions, which extend to `βY*`
  have hinj : Function.Injective (stoneCechExtend hg) := by
    intro a b hab
    by_contra hne
    obtain ⟨g0, hg0, hg0a, hg0b⟩ : ∃ g0 : StoneCech ↥(dowkerY Q) → unitInterval,
        Continuous g0 ∧ g0 a = 0 ∧ g0 b = 1 := by
      obtain ⟨f, hf0, hf1, hfI⟩ := exists_continuous_zero_one_of_isClosed
        (isClosed_singleton : IsClosed ({a} : Set (StoneCech ↥(dowkerY Q))))
        (isClosed_singleton : IsClosed ({b} : Set (StoneCech ↥(dowkerY Q))))
        (Set.disjoint_singleton.2 hne)
      refine ⟨fun x => ⟨f x, hfI x⟩, Continuous.subtype_mk f.continuous _, ?_, ?_⟩
      · exact Subtype.ext (hf0 (Set.mem_singleton a))
      · exact Subtype.ext (hf1 (Set.mem_singleton b))
    have hf0c : Continuous (g0 ∘ stoneCechUnit) := hg0.comp continuous_stoneCechUnit
    obtain ⟨F, hF, hFy⟩ := dowker_realExt Q hQ (g0 ∘ stoneCechUnit) hf0c
    have hcomp : stoneCechExtend hF ∘ stoneCechExtend hg = g0 := by
      apply stoneCech_hom_ext ((continuous_stoneCechExtend hF).comp hφ) hg0
      funext y
      simp only [Function.comp_apply]
      rw [hφu y, stoneCechExtend_stoneCechUnit hF (dowkerInclYstar Q y), hFy y]
      rfl
    have h1 : stoneCechExtend hF (stoneCechExtend hg a) = g0 a := congrFun hcomp a
    have h2 : stoneCechExtend hF (stoneCechExtend hg b) = g0 b := congrFun hcomp b
    have h3 : g0 a = g0 b := by
      rw [← h1, ← h2, hab]
    rw [hg0a, hg0b] at h3
    exact zero_ne_one h3
  refine ⟨Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective _ ⟨hinj, hsurj⟩) hφ,
    fun y => hφu y⟩

end Engelking

end I6_2_20

section I6_2_22

open Set Topology
namespace Engelking

universe u v

section Aux

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

private lemma perfect_t2_I6_2_22 {f : X → Y} (hf : IsPerfectMapping f) : T2Space X := hf.1

private lemma perfect_cont_I6_2_22 {f : X → Y} (hf : IsPerfectMapping f) : Continuous f :=
  (hf.2.1 : Continuous f ∧ ∀ A : Set X, IsClosed A → IsClosed (f '' A)).1

private lemma perfect_closed_I6_2_22 {f : X → Y} (hf : IsPerfectMapping f) :
    ∀ A : Set X, IsClosed A → IsClosed (f '' A) :=
  (hf.2.1 : Continuous f ∧ ∀ A : Set X, IsClosed A → IsClosed (f '' A)).2

private lemma perfect_compact_I6_2_22 {f : X → Y} (hf : IsPerfectMapping f) (y : Y) :
    IsCompact (f ⁻¹' {y}) :=
  hf.2.2 y

private lemma fiber_compactSpace_I6_2_22 {f : X → Y} (hf : IsPerfectMapping f) (y : Y) :
    CompactSpace ↥(f ⁻¹' {y}) :=
  isCompact_iff_compactSpace.1 (perfect_compact_I6_2_22 hf y)

/-- The fibre-component class of a point is closed in `X`. -/
private lemma isClosed_fiberComponentIn_I6_2_22 {f : X → Y} (hf : IsPerfectMapping f) (x : X) :
    IsClosed (connectedComponentIn (f ⁻¹' {f x}) x) := by
  have := perfect_t2_I6_2_22 hf
  have := fiber_compactSpace_I6_2_22 hf (f x)
  have hx : x ∈ f ⁻¹' {f x} := Set.mem_singleton (f x)
  rw [connectedComponentIn_eq_image hx]
  exact ((isClosed_connectedComponent (x := (⟨x, hx⟩ : ↥(f ⁻¹' {f x})))).isCompact.image
    continuous_subtypeVal).isClosed

/-- The quotient map onto the fibre-component space. -/
private abbrev qmk_I6_2_22 (f : X → Y) : X → FiberComponentSpace f :=
  Quotient.mk (fiberComponentSetoid f)

omit [TopologicalSpace Y] in
private lemma continuous_qmk_I6_2_22 (f : X → Y) : Continuous (qmk_I6_2_22 f) :=
  continuous_quotient_mk'

/-- The induced map from the fibre-component space to `Y`. -/
private def qlift_I6_2_22 (f : X → Y) : FiberComponentSpace f → Y :=
  Quotient.lift f (fun _ _ hab => (fiberComponentRel_fiber f hab).symm)

omit [TopologicalSpace Y] in
private lemma qmk_preimage_I6_2_22 {f : X → Y} (x : X) :
    qmk_I6_2_22 f ⁻¹' {qmk_I6_2_22 f x} = connectedComponentIn (f ⁻¹' {f x}) x := by
  ext x'
  rw [Set.mem_preimage, Set.mem_singleton_iff, Quotient.eq]
  exact ⟨fun h => fiberComponentRel_symm f h, fun h => fiberComponentRel_symm f h⟩

omit [TopologicalSpace Y] in
private lemma isMonotone_qmk_I6_2_22 (f : X → Y) : IsMonotoneMapping (qmk_I6_2_22 f) := by
  unfold IsMonotoneMapping
  refine ⟨continuous_qmk_I6_2_22 f, fun z => ?_⟩
  refine Quotient.inductionOn z (fun x => ?_)
  rw [qmk_preimage_I6_2_22]
  exact isPreconnected_connectedComponentIn

private lemma continuous_qlift_I6_2_22 {f : X → Y} (hf : IsPerfectMapping f) : Continuous (qlift_I6_2_22 f) :=
  (perfect_cont_I6_2_22 hf).quotient_lift (fun _ _ hab => (fiberComponentRel_fiber f hab).symm)

-- Saturated sets are exactly the preimages of their images under the quotient map.
omit [TopologicalSpace Y] in
private lemma preimage_image_qmk_I6_2_22 {f : X → Y} {V : Set X}
    (hV : ∀ v ∈ V, ∀ x', fiberComponentRel f v x' → x' ∈ V) :
    qmk_I6_2_22 f ⁻¹' (qmk_I6_2_22 f '' V) = V := by
  ext x
  constructor
  · rintro ⟨v, hv, hvx⟩
    exact hV v hv x (Quotient.exact hvx)
  · intro hx
    exact ⟨x, hx, rfl⟩

-- A connected set around a point of a clopen decomposition of a fibre stays on the same side.
omit [TopologicalSpace Y] in
private lemma sat_of_clopen_I6_2_22 {f : X → Y} {A B : Set X} {W : Set Y} (hA : IsOpen A) (hB : IsOpen B)
    (hAB : Disjoint A B) (hsub : f ⁻¹' W ⊆ A ∪ B) {v : X} (hvA : v ∈ A) (hvW : f v ∈ W) :
    ∀ x', fiberComponentRel f v x' → x' ∈ A := by
  intro x' hr
  have hsubF : connectedComponentIn (f ⁻¹' {f v}) v ⊆ A := by
    refine IsPreconnected.subset_left_of_subset_union hA hB hAB ?_ ?_ isPreconnected_connectedComponentIn
    · intro a ha
      apply hsub
      show f a ∈ W
      have h1 : f a = f v := connectedComponentIn_subset _ _ ha
      rw [h1]
      exact hvW
    · exact ⟨v, mem_connectedComponentIn (Set.mem_singleton (f v)), hvA⟩
  exact hsubF (show x' ∈ connectedComponentIn (f ⁻¹' {f v}) v from hr)

/-- Clopen decomposition of a compact fibre around the component of `x0` inside an open saturated set. -/
private lemma exists_clopen_in_fiber_I6_2_22 {f : X → Y} (hf : IsPerfectMapping f) {x0 : X} {U : Set X}
    (hU : IsOpen U) (hsat : ∀ x ∈ U, ∀ x', fiberComponentRel f x x' → x' ∈ U) (hx0 : x0 ∈ U) :
    ∃ K : Set X, K ⊆ f ⁻¹' {f x0} ∧ x0 ∈ K ∧ K ⊆ U ∧ IsCompact K ∧ IsCompact (f ⁻¹' {f x0} \ K) := by
  have := perfect_t2_I6_2_22 hf
  have := fiber_compactSpace_I6_2_22 hf (f x0)
  have hx0F : x0 ∈ f ⁻¹' {f x0} := Set.mem_singleton (f x0)
  let x0' : ↥(f ⁻¹' {f x0}) := ⟨x0, hx0F⟩
  have hU' : IsOpen (Subtype.val ⁻¹' U : Set ↥(f ⁻¹' {f x0})) := hU.preimage continuous_subtypeVal
  have hcc' : connectedComponent x0' ⊆ (Subtype.val ⁻¹' U : Set ↥(f ⁻¹' {f x0})) := by
    intro w hw
    have hw' : (w : X) ∈ connectedComponentIn (f ⁻¹' {f x0}) x0 := by
      rw [connectedComponentIn_eq_image hx0F]
      exact ⟨w, hw, rfl⟩
    exact hsat x0 hx0 w hw'
  have hdisj : Disjoint (Subtype.val ⁻¹' U : Set ↥(f ⁻¹' {f x0}))ᶜ
      (⋂ s : {s : Set ↥(f ⁻¹' {f x0}) // IsClopen s ∧ x0' ∈ s}, s.1) := by
    rw [← connectedComponent_eq_iInter_isClopen x0']
    exact Set.disjoint_left.2 fun w hw hw' => hw (hcc' hw')
  have : Nonempty {s : Set ↥(f ⁻¹' {f x0}) // IsClopen s ∧ x0' ∈ s} :=
    ⟨⟨Set.univ, isClopen_univ, Set.mem_univ _⟩⟩
  have hdir : Directed (· ⊇ ·)
      (fun s : {s : Set ↥(f ⁻¹' {f x0}) // IsClopen s ∧ x0' ∈ s} => s.1) := by
    intro s1 s2
    exact ⟨⟨s1.1 ∩ s2.1, s1.2.1.inter s2.2.1, ⟨s1.2.2, s2.2.2⟩⟩, Set.inter_subset_left,
      Set.inter_subset_right⟩
  obtain ⟨i, hi⟩ := IsCompact.elim_directed_family_closed hU'.isClosed_compl.isCompact
    (fun s : {s : Set ↥(f ⁻¹' {f x0}) // IsClopen s ∧ x0' ∈ s} => s.1) (fun s => s.2.1.isClosed)
    hdisj hdir
  have hsub : i.1 ⊆ (Subtype.val ⁻¹' U : Set ↥(f ⁻¹' {f x0})) := disjoint_compl_left_iff_subset.1 hi
  have hiC : IsClopen i.1 := i.2.1
  have hKc : IsCompact (Subtype.val '' i.1) := (hiC.isClosed.isCompact).image continuous_subtypeVal
  have hdiff : f ⁻¹' {f x0} \ Subtype.val '' i.1 = Subtype.val '' i.1ᶜ := by
    ext w
    constructor
    · rintro ⟨hwF, hwK⟩
      exact ⟨⟨w, hwF⟩, fun hm => hwK ⟨_, hm, rfl⟩, rfl⟩
    · rintro ⟨w', hw', rfl⟩
      refine ⟨w'.2, ?_⟩
      rintro ⟨k, hk, hkeq⟩
      obtain rfl : k = w' := Subtype.ext hkeq
      exact hw' hk
  have hLc : IsCompact (f ⁻¹' {f x0} \ Subtype.val '' i.1) := by
    rw [hdiff]
    exact (hiC.compl.isClosed.isCompact).image continuous_subtypeVal
  refine ⟨Subtype.val '' i.1, ?_, ⟨x0', i.2.2, rfl⟩, ?_, hKc, hLc⟩
  · rintro _ ⟨w, -, rfl⟩
    exact w.2
  · rintro _ ⟨w, hw, rfl⟩
    exact hsub hw

/-- Separation of the clopen piece from its complement in the fibre, pushed through the closed map `f`. -/
private lemma exists_separation_I6_2_22 {f : X → Y} (hf : IsPerfectMapping f) {x0 : X} {U : Set X}
    (hU : IsOpen U) (hsat : ∀ x ∈ U, ∀ x', fiberComponentRel f x x' → x' ∈ U) (hx0 : x0 ∈ U) :
    ∃ W1 W2 : Set X, ∃ W : Set Y, IsOpen W1 ∧ IsOpen W2 ∧ Disjoint W1 W2 ∧ x0 ∈ W1 ∧
      IsOpen W ∧ f x0 ∈ W ∧ f ⁻¹' W ⊆ W1 ∪ W2 ∧ ∀ x, f x = f x0 → x ∈ W1 → x ∈ U := by
  have := perfect_t2_I6_2_22 hf
  obtain ⟨K, hKF, hx0K, hKU, hKc, hLc⟩ := exists_clopen_in_fiber_I6_2_22 hf hU hsat hx0
  obtain ⟨W1, W2, hW1, hW2, hKW1, hLW2, hW12⟩ :=
    SeparatedNhds.of_isCompact_isCompact hKc hLc Set.disjoint_sdiff_right
  have hFcov : ∀ x, f x = f x0 → x ∈ W1 ∪ W2 := by
    intro x hx
    by_cases hxK : x ∈ K
    · exact Or.inl (hKW1 hxK)
    · exact Or.inr (hLW2 ⟨show x ∈ f ⁻¹' {f x0} from hx, hxK⟩)
  have hNc : IsClosed (W1 ∪ W2)ᶜ := (hW1.union hW2).isClosed_compl
  have hfc : IsClosed (f '' (W1 ∪ W2)ᶜ) := perfect_closed_I6_2_22 hf _ hNc
  refine ⟨W1, W2, (f '' (W1 ∪ W2)ᶜ)ᶜ, hW1, hW2, hW12, hKW1 hx0K, hfc.isOpen_compl, ?_, ?_, ?_⟩
  · rintro ⟨x, hx, hfx⟩
    exact hx (hFcov x hfx)
  · intro x hx
    by_contra hn
    exact hx ⟨x, hn, rfl⟩
  · intro x hx hxW1
    by_cases hxK : x ∈ K
    · exact hKU hxK
    · exact absurd (hLW2 ⟨show x ∈ f ⁻¹' {f x0} from hx, hxK⟩) (Set.disjoint_left.1 hW12 hxW1)

/-- Clopen neighbourhoods in the fibre over `y` of points of the fibre-component space. -/
private lemma fiber_nbhd_I6_2_22 {f : X → Y} (hf : IsPerfectMapping f) {x0 : X}
    {O : Set (FiberComponentSpace f)} (hO : IsOpen O) (hx0O : qmk_I6_2_22 f x0 ∈ O) {y : Y} (hy : f x0 = y) :
    ∃ P Q : Set (FiberComponentSpace f), IsOpen P ∧ IsOpen Q ∧ qmk_I6_2_22 f x0 ∈ P ∧
      (∀ w ∈ qlift_I6_2_22 f ⁻¹' {y}, w ∈ P → w ∈ O) ∧ (∀ w ∈ qlift_I6_2_22 f ⁻¹' {y}, (w ∈ P ↔ w ∉ Q)) := by
  subst hy
  have hU : IsOpen (qmk_I6_2_22 f ⁻¹' O) := hO.preimage (continuous_qmk_I6_2_22 f)
  have hsatU : ∀ x ∈ qmk_I6_2_22 f ⁻¹' O, ∀ x', fiberComponentRel f x x' → x' ∈ qmk_I6_2_22 f ⁻¹' O := by
    intro x hx x' hr
    have hq : qmk_I6_2_22 f x = qmk_I6_2_22 f x' := Quotient.sound (s := fiberComponentSetoid f) (a := x) (b := x') hr
    show qmk_I6_2_22 f x' ∈ O
    rw [← hq]
    exact hx
  obtain ⟨W1, W2, W, hW1, hW2, hW12, hx0W1, hW, hfW, hsubW, hlast⟩ :=
    exists_separation_I6_2_22 hf hU hsatU hx0O
  have hcont : Continuous f := perfect_cont_I6_2_22 hf
  have hV1 : IsOpen (W1 ∩ f ⁻¹' W) := hW1.inter (hW.preimage hcont)
  have hV2 : IsOpen (W2 ∩ f ⁻¹' W) := hW2.inter (hW.preimage hcont)
  have hsub' : f ⁻¹' W ⊆ W2 ∪ W1 := by
    rw [Set.union_comm]
    exact hsubW
  have hsat1 : ∀ v ∈ W1 ∩ f ⁻¹' W, ∀ x', fiberComponentRel f v x' → x' ∈ W1 ∩ f ⁻¹' W := by
    rintro v ⟨hvW1, hvW⟩ x' hr
    have hfx : f x' = f v := fiberComponentRel_fiber f hr
    refine ⟨sat_of_clopen_I6_2_22 hW1 hW2 hW12 hsubW hvW1 hvW x' hr, ?_⟩
    show f x' ∈ W
    rw [hfx]
    exact hvW
  have hsat2 : ∀ v ∈ W2 ∩ f ⁻¹' W, ∀ x', fiberComponentRel f v x' → x' ∈ W2 ∩ f ⁻¹' W := by
    rintro v ⟨hvW2, hvW⟩ x' hr
    have hfx : f x' = f v := fiberComponentRel_fiber f hr
    refine ⟨sat_of_clopen_I6_2_22 hW2 hW1 hW12.symm hsub' hvW2 hvW x' hr, ?_⟩
    show f x' ∈ W
    rw [hfx]
    exact hvW
  have hmemP : ∀ x', qmk_I6_2_22 f x' ∈ qmk_I6_2_22 f '' (W1 ∩ f ⁻¹' W) ↔ x' ∈ W1 ∩ f ⁻¹' W :=
    fun x' => Set.ext_iff.1 (preimage_image_qmk_I6_2_22 hsat1) x'
  have hmemQ : ∀ x', qmk_I6_2_22 f x' ∈ qmk_I6_2_22 f '' (W2 ∩ f ⁻¹' W) ↔ x' ∈ W2 ∩ f ⁻¹' W :=
    fun x' => Set.ext_iff.1 (preimage_image_qmk_I6_2_22 hsat2) x'
  have hmemP' : ∀ x', f x' = f x0 → (qmk_I6_2_22 f x' ∈ qmk_I6_2_22 f '' (W1 ∩ f ⁻¹' W) ↔ x' ∈ W1) := by
    intro x' hx'
    rw [hmemP x']
    constructor
    · intro h
      exact h.1
    · intro h
      exact ⟨h, by show f x' ∈ W; rw [hx']; exact hfW⟩
  have hmemQ' : ∀ x', f x' = f x0 → (qmk_I6_2_22 f x' ∈ qmk_I6_2_22 f '' (W2 ∩ f ⁻¹' W) ↔ x' ∈ W2) := by
    intro x' hx'
    rw [hmemQ x']
    constructor
    · intro h
      exact h.1
    · intro h
      exact ⟨h, by show f x' ∈ W; rw [hx']; exact hfW⟩
  refine ⟨qmk_I6_2_22 f '' (W1 ∩ f ⁻¹' W), qmk_I6_2_22 f '' (W2 ∩ f ⁻¹' W), ?_, ?_, ?_, ?_, ?_⟩
  · have hP1 : IsOpen (qmk_I6_2_22 f ⁻¹' (qmk_I6_2_22 f '' (W1 ∩ f ⁻¹' W))) := by
      rw [preimage_image_qmk_I6_2_22 hsat1]
      exact hV1
    exact isOpen_coinduced.2 hP1
  · have hP2 : IsOpen (qmk_I6_2_22 f ⁻¹' (qmk_I6_2_22 f '' (W2 ∩ f ⁻¹' W))) := by
      rw [preimage_image_qmk_I6_2_22 hsat2]
      exact hV2
    exact isOpen_coinduced.2 hP2
  · exact ⟨x0, ⟨hx0W1, hfW⟩, rfl⟩
  · rintro w hw hwP
    obtain ⟨x', rfl⟩ := Quotient.exists_rep w
    have hfx' : f x' = f x0 := hw
    exact hlast x' hfx' ((hmemP' x' hfx').1 hwP)
  · rintro w hw
    obtain ⟨x', rfl⟩ := Quotient.exists_rep w
    have hfx' : f x' = f x0 := hw
    have hx'W : x' ∈ f ⁻¹' W := by
      show f x' ∈ W
      rw [hfx']
      exact hfW
    rw [hmemP' x' hfx', hmemQ' x' hfx']
    constructor
    · intro h1 h2
      exact Set.disjoint_left.1 hW12 h1 h2
    · intro h2
      rcases hsubW hx'W with h1 | h1
      · exact h1
      · exact absurd h1 h2

/-- The fibre-component space is a `T₁`-space. -/
private lemma t1_fiberComponentSpace_I6_2_22 {f : X → Y} (hf : IsPerfectMapping f) :
    T1Space (FiberComponentSpace f) := by
  refine ⟨fun z => ?_⟩
  refine Quotient.inductionOn z (fun x => ?_)
  have h : IsClosed (qmk_I6_2_22 f ⁻¹' {qmk_I6_2_22 f x}) := by
    rw [qmk_preimage_I6_2_22]
    exact isClosed_fiberComponentIn_I6_2_22 hf x
  exact isClosed_coinduced.2 h

/-- Each non-empty fibre of `qlift f` is zero-dimensional. -/
private lemma zeroDim_of_nonempty_I6_2_22 {f : X → Y} (hf : IsPerfectMapping f) (y : Y)
    (hne : (qlift_I6_2_22 f ⁻¹' {y}).Nonempty) : IsZeroDimensional ↥(qlift_I6_2_22 f ⁻¹' {y}) := by
  have := t1_fiberComponentSpace_I6_2_22 hf
  have hzd : ZeroDimensionalSpace ↥(qlift_I6_2_22 f ⁻¹' {y}) := by
    refine ZeroDimensionalSpace.of_isTopologicalBasis
      (u := {A : Set ↥(qlift_I6_2_22 f ⁻¹' {y}) | IsClopen A}) (fun A hA => hA) ?_
    refine TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun A hA => hA.isOpen) ?_
    intro a A ha hA
    obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.1 hA
    obtain ⟨x0, hx0⟩ : ∃ x0, qmk_I6_2_22 f x0 = a.1 := Quotient.exists_rep a.1
    have hmk : qmk_I6_2_22 f x0 ∈ O := by
      rw [hx0]
      exact ha
    have hy : f x0 = y := by
      have h2 := a.2
      rw [← hx0] at h2
      exact h2
    obtain ⟨P, Q, hP, hQ, hPz, hPO, hPQ⟩ := fiber_nbhd_I6_2_22 hf hO hmk hy
    have hcompl : (Subtype.val ⁻¹' P : Set ↥(qlift_I6_2_22 f ⁻¹' {y}))ᶜ = Subtype.val ⁻¹' Q := by
      ext b
      have h := hPQ b.1 b.2
      simp only [Set.mem_compl_iff, Set.mem_preimage]
      tauto
    have hclosed : IsClosed (Subtype.val ⁻¹' P : Set ↥(qlift_I6_2_22 f ⁻¹' {y})) := by
      apply isOpen_compl_iff.1
      rw [hcompl]
      exact hQ.preimage continuous_subtypeVal
    have hclopen : IsClopen (Subtype.val ⁻¹' P : Set ↥(qlift_I6_2_22 f ⁻¹' {y})) :=
      ⟨hclosed, hP.preimage continuous_subtypeVal⟩
    refine ⟨Subtype.val ⁻¹' P, hclopen, ?_, fun b hb => hPO b.1 b.2 hb⟩
    show a.1 ∈ P
    rw [← hx0]
    exact hPz
  exact isZeroDimensional_iff.2 ⟨hne.to_subtype, inferInstance, hzd⟩


end Aux

/-- Engelking 6.2.22. Every perfect mapping `f : X → Y` factors as `f = h ∘ g`, where `g : X → Z` is a monotone
perfect mapping and `h : Z → Y` is a zero-dimensional perfect mapping. -/
theorem exists_monotone_perfect_zeroDim_perfect_factorization {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} (hf : IsPerfectMapping f) :
    ∃ (Z : Type u) (_ : TopologicalSpace Z) (g : X → Z) (h : Z → Y),
      IsMonotoneMapping g ∧ IsPerfectMapping g ∧ IsZeroDimensionalMapping h ∧ IsPerfectMapping h ∧ h ∘ g = f := by
  have hT2 : T2Space X := hf.1
  have hgsurj : Function.Surjective (qmk_I6_2_22 f) := Quotient.mk_surjective
  -- The quotient map is closed, since the fibre-component relation is a closed equivalence (6.2.21).
  have hgclosed : IsClosedMapping (qmk_I6_2_22 f) :=
    isClosedMapping_iff.2 ⟨continuous_qmk_I6_2_22 f, isClosedEquivalence_iff.1 (isClosedEquivalence_fiberComponentSetoid hf)⟩
  -- Each fibre of the quotient map is a fibre-component of a compact fibre of `f`, hence compact.
  have hgfib : ∀ z : FiberComponentSpace f, IsCompact (qmk_I6_2_22 f ⁻¹' {z}) := by
    intro z
    obtain ⟨x, rfl⟩ := Quotient.exists_rep z
    show IsCompact (qmk_I6_2_22 f ⁻¹' {qmk_I6_2_22 f x})
    rw [qmk_preimage_I6_2_22]
    exact (perfect_compact_I6_2_22 hf (f x)).of_isClosed_subset (isClosed_fiberComponentIn_I6_2_22 hf x)
      (connectedComponentIn_subset _ _)
  have hgP : IsPerfectMapping (qmk_I6_2_22 f) := by
    unfold IsPerfectMapping
    exact ⟨hT2, hgclosed, hgfib⟩
  -- The space `Z` is Hausdorff, by the invariance of the Hausdorff property (3.7.20).
  have hZ2 : T2Space (FiberComponentSpace f) :=
    t2Space_isInvariantOf_perfectMapping X (FiberComponentSpace f) (qmk_I6_2_22 f) hgP (continuous_qmk_I6_2_22 f) hgsurj hT2
  have := hZ2
  -- The induced map `h : Z → Y` is closed, since `g` is onto and `g⁻¹(A)` is closed for closed `A`.
  have hhclosed : IsClosedMapping (qlift_I6_2_22 f) := by
    refine isClosedMapping_iff.2 ⟨continuous_qlift_I6_2_22 hf, fun A hA => ?_⟩
    have himg : qlift_I6_2_22 f '' A = f '' (qmk_I6_2_22 f ⁻¹' A) := by
      ext y
      constructor
      · rintro ⟨z, hz, rfl⟩
        obtain ⟨x, rfl⟩ := Quotient.exists_rep z
        exact ⟨x, hz, rfl⟩
      · rintro ⟨x, hx, rfl⟩
        exact ⟨qmk_I6_2_22 f x, hx, rfl⟩
    rw [himg]
    exact perfect_closed_I6_2_22 hf _ (hA.preimage (continuous_qmk_I6_2_22 f))
  -- The fibres of `h` are continuous images of the compact fibres of `f`.
  have hhfib : ∀ y : Y, IsCompact (qlift_I6_2_22 f ⁻¹' {y}) := by
    intro y
    have hset : qlift_I6_2_22 f ⁻¹' {y} = qmk_I6_2_22 f '' (f ⁻¹' {y}) := by
      ext z
      constructor
      · intro hz
        obtain ⟨x, rfl⟩ := Quotient.exists_rep z
        exact ⟨x, hz, rfl⟩
      · rintro ⟨x, hx, rfl⟩
        exact hx
    rw [hset]
    exact (perfect_compact_I6_2_22 hf y).image (continuous_qmk_I6_2_22 f)
  have hhP : IsPerfectMapping (qlift_I6_2_22 f) := by
    unfold IsPerfectMapping
    exact ⟨hZ2, hhclosed, hhfib⟩
  have hzd : IsZeroDimensionalMapping (qlift_I6_2_22 f) := by
    unfold IsZeroDimensionalMapping
    refine ⟨continuous_qlift_I6_2_22 hf, fun y => ?_⟩
    by_cases hne : (qlift_I6_2_22 f ⁻¹' {y}).Nonempty
    · exact Or.inr (zeroDim_of_nonempty_I6_2_22 hf y hne)
    · exact Or.inl (Set.not_nonempty_iff_eq_empty.1 hne)
  exact ⟨FiberComponentSpace f, inferInstance, qmk_I6_2_22 f, qlift_I6_2_22 f, isMonotone_qmk_I6_2_22 f, hgP, hzd, hhP, rfl⟩

end Engelking

end I6_2_22

section I6_2_27

open Set Topology
namespace Engelking

universe u

/-- Engelking 6.2.27. For a Tychonoff space `X`, the Čech–Stone compactification `βX` is
extremally disconnected if and only if `X` is extremally disconnected. -/
theorem isExtremallyDisconnected_stoneCech_iff {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) :
    IsExtremallyDisconnected (StoneCech X) ↔ IsExtremallyDisconnected X := by
  classical
  have : T35Space X := isTychonoff_iff_t35Space.1 hX
  have hT2 : T2Space X := inferInstance
  have hd : Dense (Set.range (stoneCechUnit : X → StoneCech X)) := denseRange_stoneCechUnit
  constructor
  · -- `βX` extremally disconnected implies `X` extremally disconnected.
    intro hβ
    have hβ' := (isExtremallyDisconnected_iff.1 hβ).2
    refine isExtremallyDisconnected_iff.2 ⟨hT2, fun V hV => ?_⟩
    -- Write `V` as the trace of an open set `W` of `βX`.
    obtain ⟨W, hW, hWV⟩ := isInducing_stoneCechUnit.isOpen_iff.1 hV
    -- The closure of `V` in `X` is the preimage of the closure of `W` (by 1.3.6 for `W` and `X`).
    have hcl : closure V = stoneCechUnit ⁻¹' closure W := by
      rw [isInducing_stoneCechUnit.closure_eq_preimage_closure_image, ← hWV,
        Set.image_preimage_eq_inter_range, ← closure_eq_closure_inter_of_dense hd hW]
    rw [hcl]
    exact (hβ' W hW).preimage continuous_stoneCechUnit
  · -- `X` extremally disconnected implies `βX` extremally disconnected.
    rintro ⟨-, hXe⟩
    refine isExtremallyDisconnected_iff.2 ⟨inferInstance, fun U hU => ?_⟩
    have hVo : IsOpen (stoneCechUnit ⁻¹' U : Set X) := hU.preimage continuous_stoneCechUnit
    -- The closure of `U ∩ X` in `X` is clopen in `X`.
    have hA : IsClopen (closure (stoneCechUnit ⁻¹' U : Set X)) :=
      ⟨isClosed_closure, hXe.open_closure _ hVo⟩
    have hcl := isClopen_closure_image_betaCompactification_of_isClopen hX _ hA
    rw [betaCompactification_c] at hcl
    -- `closure U` agrees with the closure of the image of that clopen set.
    have h1 : U ⊆ closure (stoneCechUnit '' closure (stoneCechUnit ⁻¹' U : Set X)) := by
      have h := Dense.open_subset_closure_inter hd hU
      refine h.trans (closure_mono ?_)
      rintro _ ⟨hyU, x, rfl⟩
      exact ⟨x, subset_closure hyU, rfl⟩
    have h2 : stoneCechUnit '' closure (stoneCechUnit ⁻¹' U : Set X) ⊆ closure U := by
      refine (image_closure_subset_closure_image continuous_stoneCechUnit).trans ?_
      exact closure_mono (image_preimage_subset _ _)
    have heq : closure U = closure (stoneCechUnit '' closure (stoneCechUnit ⁻¹' U : Set X)) :=
      subset_antisymm (closure_minimal h1 isClosed_closure)
        (closure_minimal h2 isClosed_closure)
    rw [heq]
    exact hcl.isOpen

end Engelking

end I6_2_27

section I6_2_28

open Set Topology
namespace Engelking

universe u

/-- A discrete space is Tychonoff: the indicator of a point is a continuous function. -/
private theorem isTychonoff_of_discrete_6_2_28 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    IsTychonoff X := by
  classical
  refine ⟨inferInstance, fun x F _ hx => ?_⟩
  refine ⟨fun y => if y ∈ F then (1 : unitInterval) else 0, _root_.continuous_of_discreteTopology,
    by simp [hx], fun y hy => by simp [hy]⟩

/-- Engelking 6.2.28. For every infinite cardinal `m`, the Čech–Stone compactification of the discrete space
`D(m)` is extremally disconnected. -/
theorem isExtremallyDisconnected_stoneCech_discreteSpace (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) :
    IsExtremallyDisconnected (StoneCech (DiscreteSpace m)) := by
  -- The result holds for every cardinal; the hypothesis `ℵ₀ ≤ m` is not needed.
  have _unused := hm
  have hT : IsTychonoff (DiscreteSpace m) := isTychonoff_of_discrete_6_2_28 (DiscreteSpace m)
  -- Every subset of a discrete space is open, so the closure of an open set is open.
  have hE : IsExtremallyDisconnected (DiscreteSpace m) := by
    rw [isExtremallyDisconnected_iff]
    exact ⟨inferInstance, fun U _ => isOpen_discrete _⟩
  exact (isExtremallyDisconnected_stoneCech_iff hT).2 hE

end Engelking

end I6_2_28

section I6_2_29

open Set Topology
namespace Engelking

/-- Engelking 6.2.29. The Čech–Stone compactification `βℕ` of the discrete space of natural numbers
(`StoneCech ℕ`) is extremally disconnected. -/
theorem isExtremallyDisconnected_stoneCech_nat : IsExtremallyDisconnected (StoneCech ℕ) := by
  -- `ℕ` carries the discrete topology, so it is Tychonoff (as in 6.2.28) and extremally disconnected.
  have hT : IsTychonoff ℕ := by
    classical
    refine ⟨inferInstance, fun x F _ hx => ?_⟩
    refine ⟨fun y => if y ∈ F then (1 : unitInterval) else 0, _root_.continuous_of_discreteTopology,
      by simp [hx], fun y hy => by simp [hy]⟩
  have hE : IsExtremallyDisconnected ℕ := by
    rw [isExtremallyDisconnected_iff]
    exact ⟨inferInstance, fun U _ => isOpen_discrete _⟩
  -- By 6.2.27, `βX` is extremally disconnected iff `X` is.
  exact (isExtremallyDisconnected_stoneCech_iff hT).2 hE

end Engelking

end I6_2_29

section I6_2_3

open Set Topology
namespace Engelking

universe u

/-- The pointwise maximum of two continuous maps into `I` has zero set equal to the intersection
of the two zero sets. -/
private lemma exists_max_zero_iff {X : Type u} [TopologicalSpace X] {f g : X → unitInterval}
    (hf : Continuous f) (hg : Continuous g) :
    ∃ h : X → unitInterval, Continuous h ∧ ∀ x, h x = 0 ↔ f x = 0 ∧ g x = 0 := by
  refine ⟨fun x => ⟨max (f x : ℝ) (g x), ⟨le_max_of_le_left (f x).2.1, max_le (f x).2.2 (g x).2.2⟩⟩,
    Continuous.subtype_mk ((continuous_subtypeVal.comp hf).max
      (continuous_subtypeVal.comp hg)) _, fun x => ?_⟩
  have ha : (0 : ℝ) ≤ f x := (f x).2.1
  have hb : (0 : ℝ) ≤ g x := (g x).2.1
  constructor
  · intro h
    have h' : max (f x : ℝ) (g x) = 0 := by simpa using congrArg Subtype.val h
    have h1 : (f x : ℝ) = 0 := le_antisymm (h' ▸ le_max_left _ _) ha
    have h2 : (g x : ℝ) = 0 := le_antisymm (h' ▸ le_max_right _ _) hb
    exact ⟨Subtype.ext (by simpa using h1), Subtype.ext (by simpa using h2)⟩
  · rintro ⟨h1, h2⟩
    have h1' : (f x : ℝ) = 0 := by simpa using congrArg Subtype.val h1
    have h2' : (g x : ℝ) = 0 := by simpa using congrArg Subtype.val h2
    exact Subtype.ext (by simp [h1', h2'])

/-- A finite intersection of functionally closed sets is functionally closed. -/
private lemma isFunctionallyClosed_inter_I6_2_3 {X : Type u} [TopologicalSpace X] {A B : Set X}
    (hA : IsFunctionallyClosed A) (hB : IsFunctionallyClosed B) :
    IsFunctionallyClosed (A ∩ B) := by
  obtain ⟨f, hf, rfl⟩ := hA
  obtain ⟨g, hg, rfl⟩ := hB
  obtain ⟨h, hh, hh0⟩ := exists_max_zero_iff hf hg
  refine ⟨h, hh, ?_⟩
  ext x
  simp only [mem_inter_iff, mem_preimage, mem_singleton_iff, hh0]

/-- A finite union of functionally open sets is functionally open. -/
private lemma isFunctionallyOpen_union {X : Type u} [TopologicalSpace X] {A B : Set X}
    (hA : IsFunctionallyOpen A) (hB : IsFunctionallyOpen B) :
    IsFunctionallyOpen (A ∪ B) := by
  obtain ⟨f, hf, hfA⟩ : IsFunctionallyClosed Aᶜ := hA
  obtain ⟨g, hg, hgB⟩ : IsFunctionallyClosed Bᶜ := hB
  obtain ⟨h, hh, hh0⟩ := exists_max_zero_iff hf hg
  refine ⟨h, hh, ?_⟩
  ext x
  have ha := Set.ext_iff.1 hfA x
  have hb := Set.ext_iff.1 hgB x
  simp only [mem_compl_iff, mem_union, mem_preimage, mem_singleton_iff] at ha hb ⊢
  rw [hh0, ← ha, ← hb]
  tauto

/-- A clopen set is functionally closed: it is the zero set of the indicator of its complement. -/
private lemma isFunctionallyClosed_of_isClopen_I6_2_3 {X : Type u} [TopologicalSpace X] {W : Set X}
    (hW : IsClopen W) : IsFunctionallyClosed W := by
  refine ⟨Wᶜ.indicator (fun _ => (1 : unitInterval)), hW.compl.continuous_indicator continuous_const, ?_⟩
  ext x
  by_cases hx : x ∈ W <;> simp [hx]

/-- Abstract form of the argument: `Op` is the class of the (functionally) open sets of the
covers, `Cl` the class of closed-type sets that can be separated by clopen sets. The induction
merges the last two members of the cover and splits the merged set by a clopen set. -/
private lemma exists_clopen_refinement_nat {X : Type u} [TopologicalSpace X] (Op Cl : Set X → Prop)
    (hUnion : ∀ A B : Set X, Op A → Op B → Op (A ∪ B))
    (hClCompl : ∀ A : Set X, Op A → Cl Aᶜ)
    (hClClopen : ∀ W : Set X, IsClopen W → Cl W)
    (hClInter : ∀ A B : Set X, Cl A → Cl B → Cl (A ∩ B))
    (hSep : ∀ A B : Set X, Cl A → Cl B → A ∩ B = ∅ →
      ∃ C : Set X, IsClopen C ∧ A ⊆ C ∧ C ⊆ Bᶜ) :
    ∀ k : ℕ, ∀ U : ℕ → Set X, (∀ i < k, Op (U i)) → (∀ x : X, ∃ i < k, x ∈ U i) →
      ∃ V : ℕ → Set X, (∀ x : X, ∃ i < k, x ∈ V i) ∧ (∀ i < k, IsClopen (V i)) ∧
        (∀ i < k, V i ⊆ U i) ∧ ∀ i j : ℕ, i < k → j < k → i ≠ j → V i ∩ V j = ∅ := by
  have main : ∀ n : ℕ, ∀ U : ℕ → Set X, (∀ i < n + 1, Op (U i)) →
      (∀ x : X, ∃ i < n + 1, x ∈ U i) →
      ∃ V : ℕ → Set X, (∀ x : X, ∃ i < n + 1, x ∈ V i) ∧ (∀ i < n + 1, IsClopen (V i)) ∧
        (∀ i < n + 1, V i ⊆ U i) ∧ ∀ i j : ℕ, i < n + 1 → j < n + 1 → i ≠ j → V i ∩ V j = ∅ := by
    intro n
    induction n with
    | zero =>
      intro U _ hcov
      refine ⟨fun _ => univ, fun x => ⟨0, by norm_num, mem_univ x⟩, fun _ _ => isClopen_univ, ?_, ?_⟩
      · intro i hi x _
        obtain ⟨j, hj, hxj⟩ := hcov x
        have hi0 : i = 0 := by omega
        have hj0 : j = 0 := by omega
        subst hi0
        rw [hj0] at hxj
        exact hxj
      · intro i j hi hj hij
        exact absurd (by omega : i = j) hij
    | succ n ih =>
      intro U hOp hcov
      have hOp' : ∀ i < n + 1, Op (if i = n then U n ∪ U (n + 1) else U i) := by
        intro i hi
        by_cases h : i = n
        · simp only [h, ↓reduceIte]
          exact hUnion _ _ (hOp n (by omega)) (hOp (n + 1) (by omega))
        · simp only [h, ↓reduceIte]
          exact hOp i (by omega)
      have hcov' : ∀ x : X, ∃ i < n + 1, x ∈ (if i = n then U n ∪ U (n + 1) else U i) := by
        intro x
        obtain ⟨i, hi, hxi⟩ := hcov x
        by_cases h1 : i < n
        · exact ⟨i, by omega, by simp only [show i ≠ n by omega, ↓reduceIte]; exact hxi⟩
        · refine ⟨n, by omega, ?_⟩
          simp only [↓reduceIte]
          rcases (show i = n ∨ i = n + 1 by omega) with h | h
          · exact Or.inl (h ▸ hxi)
          · exact Or.inr (h ▸ hxi)
      obtain ⟨W, hWcov, hWclopen, hWsub, hWdisj⟩ :=
        ih (fun i => if i = n then U n ∪ U (n + 1) else U i) hOp' hcov'
      have hWpair : ∀ a b : ℕ, a < n + 1 → b < n + 1 → a ≠ b → ∀ y : X, y ∈ W a → y ∈ W b →
          False := fun a b ha hb hab y h1 h2 =>
        (Set.eq_empty_iff_forall_notMem.1 (hWdisj a b ha hb hab)) y ⟨h1, h2⟩
      have hWn : W n ⊆ U n ∪ U (n + 1) := by
        have h : W n ⊆ (if n = n then U n ∪ U (n + 1) else U n) := hWsub n (by omega)
        simpa using h
      obtain ⟨C, hCclopen, hD1C, hCD2⟩ :=
        hSep (W n ∩ (U n)ᶜ) (W n ∩ (U (n + 1))ᶜ)
          (hClInter _ _ (hClClopen _ (hWclopen n (by omega))) (hClCompl _ (hOp n (by omega))))
          (hClInter _ _ (hClClopen _ (hWclopen n (by omega))) (hClCompl _ (hOp (n + 1) (by omega))))
          (Set.eq_empty_iff_forall_notMem.2 fun x hx =>
            (hWn hx.1.1).elim hx.1.2 hx.2.2)
      refine ⟨fun i => if i < n then W i else if i = n then W n ∩ Cᶜ else W n ∩ C, ?_, ?_, ?_, ?_⟩
      · intro x
        obtain ⟨j, hj, hxj⟩ := hWcov x
        by_cases h1 : j < n
        · refine ⟨j, by omega, ?_⟩
          show x ∈ (if j < n then W j else if j = n then W n ∩ Cᶜ else W n ∩ C)
          simp only [h1, ↓reduceIte]
          exact hxj
        · have hjn : j = n := by omega
          rw [hjn] at hxj
          by_cases hC : x ∈ C
          · refine ⟨n + 1, by omega, ?_⟩
            show x ∈ (if n + 1 < n then W (n + 1) else if n + 1 = n then W n ∩ Cᶜ else W n ∩ C)
            simp only [show ¬ (n + 1 < n) by omega, show n + 1 ≠ n by omega, ↓reduceIte]
            exact ⟨hxj, hC⟩
          · refine ⟨n, by omega, ?_⟩
            show x ∈ (if n < n then W n else if n = n then W n ∩ Cᶜ else W n ∩ C)
            simp only [lt_irrefl, ↓reduceIte]
            exact ⟨hxj, hC⟩
      · intro i hi
        show IsClopen (if i < n then W i else if i = n then W n ∩ Cᶜ else W n ∩ C)
        split_ifs
        · exact hWclopen i (by omega)
        · exact (hWclopen n (by omega)).inter hCclopen.compl
        · exact (hWclopen n (by omega)).inter hCclopen
      · intro i hi
        show (if i < n then W i else if i = n then W n ∩ Cᶜ else W n ∩ C) ⊆ U i
        split_ifs with h1 h2
        · have h : W i ⊆ (if i = n then U n ∪ U (n + 1) else U i) := hWsub i (by omega)
          simp only [show i ≠ n by omega, ↓reduceIte] at h
          exact h
        · rw [h2]
          intro x hx
          by_contra hxn
          exact hx.2 (hD1C ⟨hx.1, hxn⟩)
        · have h2' : i = n + 1 := by omega
          rw [h2']
          intro x hx
          by_contra hxn
          exact hCD2 hx.2 ⟨hx.1, hxn⟩
      · intro i j hi hj hij
        refine Set.eq_empty_iff_forall_notMem.2 fun x hx => ?_
        obtain ⟨hx1, hx2⟩ := hx
        change x ∈ (if i < n then W i else if i = n then W n ∩ Cᶜ else W n ∩ C) at hx1
        change x ∈ (if j < n then W j else if j = n then W n ∩ Cᶜ else W n ∩ C) at hx2
        split_ifs at hx1 <;> split_ifs at hx2
        all_goals first
          | exact hWpair _ _ (by omega) (by omega) (by omega) x hx1 hx2
          | exact hWpair _ _ (by omega) (by omega) (by omega) x hx1.1 hx2
          | exact hWpair _ _ (by omega) (by omega) (by omega) x hx1 hx2.1
          | exact hWpair _ _ (by omega) (by omega) (by omega) x hx1.1 hx2.1
          | exact hx1.2 hx2.2
          | exact hx2.2 hx1.2
  intro k
  cases k with
  | zero =>
    intro U _ hcov
    exact ⟨U, hcov, fun i hi => absurd hi (Nat.not_lt_zero _),
      fun i hi => absurd hi (Nat.not_lt_zero _), fun i _ hi => absurd hi (Nat.not_lt_zero _)⟩
  | succ n => exact main n

/-- Engelking 6.2.3, the version for functionally open covers. If every pair of completely separated
subsets of a topological space `X` is separated by a clopen set, then every finite cover of `X` by
functionally open sets `U_1, …, U_k` has a finite open cover `V_1, …, V_k` with `V_i ⊆ U_i` and
pairwise disjoint members. -/
theorem exists_disjoint_open_cover_refining_of_isFunctionallyOpenCover {X : Type u} [TopologicalSpace X]
    (hX : ∀ A B : Set X, CompletelySeparated A B → ∃ U : Set X, IsClopen U ∧ A ⊆ U ∧ U ⊆ Bᶜ)
    (k : ℕ) (U : Fin k → Set X) (hU : IsFunctionallyOpenCover U) :
    ∃ V : Fin k → Set X, IsOpenCover V ∧ (∀ i, V i ⊆ U i) ∧
      ∀ i j : Fin k, i ≠ j → V i ∩ V j = ∅ := by
  obtain ⟨hUcov, hUfo⟩ := hU
  obtain ⟨V', hcov', hcl', hsub', hdisj'⟩ :=
    exists_clopen_refinement_nat (IsFunctionallyOpen : Set X → Prop)
      (IsFunctionallyClosed : Set X → Prop)
      (fun A B hA hB => isFunctionallyOpen_union hA hB)
      (fun _ h => h)
      (fun _ h => isFunctionallyClosed_of_isClopen_I6_2_3 h)
      (fun _ _ h1 h2 => isFunctionallyClosed_inter_I6_2_3 h1 h2)
      (fun A B hA hB hAB => hX A B (completelySeparated_of_isFunctionallyClosed_disjoint hA hB hAB))
      k (fun i => if h : i < k then U ⟨i, h⟩ else ∅)
      (fun i hi => by simpa [hi] using hUfo ⟨i, hi⟩)
      (fun x => by
        obtain ⟨s, hs⟩ := isCover_iff_forall_exists.1 hUcov x
        exact ⟨s, s.2, by simpa [s.2] using hs⟩)
  refine ⟨fun i : Fin k => V' i.1, ⟨isCover_iff_forall_exists.2 fun x => ?_, fun i => (hcl' i.1 i.2).isOpen⟩,
    fun i => ?_, fun i j hij => hdisj' i.1 j.1 i.2 j.2 (fun h => hij (Fin.ext h))⟩
  · obtain ⟨i, hi, hx⟩ := hcov' x
    exact ⟨⟨i, hi⟩, hx⟩
  · have h := hsub' i.1 i.2
    simpa [i.2] using h

/-- Engelking 6.2.3, the version for open covers of normal spaces. If `X` is a normal space in which
every pair of completely separated subsets is separated by a clopen set, then every finite open cover
`U_1, …, U_k` of `X` has a finite open cover `V_1, …, V_k` with `V_i ⊆ U_i` and pairwise disjoint
members. -/
theorem exists_disjoint_open_cover_refining_of_normal_isOpenCover {X : Type u} [TopologicalSpace X]
    (hN : IsNormalSpace X)
    (hX : ∀ A B : Set X, CompletelySeparated A B → ∃ U : Set X, IsClopen U ∧ A ⊆ U ∧ U ⊆ Bᶜ)
    (k : ℕ) (U : Fin k → Set X) (hU : IsOpenCover U) :
    ∃ V : Fin k → Set X, IsOpenCover V ∧ (∀ i, V i ⊆ U i) ∧
      ∀ i j : Fin k, i ≠ j → V i ∩ V j = ∅ := by
  obtain ⟨hUcov, hUo⟩ := hU
  obtain ⟨V', hcov', hcl', hsub', hdisj'⟩ :=
    exists_clopen_refinement_nat (IsOpen : Set X → Prop) (IsClosed : Set X → Prop)
      (fun A B hA hB => hA.union hB)
      (fun A hA => hA.isClosed_compl)
      (fun W hW => hW.isClosed)
      (fun A B hA hB => hA.inter hB)
      (fun A B hA hB hAB => hX A B (exists_separates_of_isNormalSpace X hN A B hA hB hAB))
      k (fun i => if h : i < k then U ⟨i, h⟩ else ∅)
      (fun i hi => by simpa [hi] using hUo ⟨i, hi⟩)
      (fun x => by
        obtain ⟨s, hs⟩ := isCover_iff_forall_exists.1 hUcov x
        exact ⟨s, s.2, by simpa [s.2] using hs⟩)
  refine ⟨fun i : Fin k => V' i.1, ⟨isCover_iff_forall_exists.2 fun x => ?_, fun i => (hcl' i.1 i.2).isOpen⟩,
    fun i => ?_, fun i j hij => hdisj' i.1 j.1 i.2 j.2 (fun h => hij (Fin.ext h))⟩
  · obtain ⟨i, hi, hx⟩ := hcov' x
    exact ⟨⟨i, hi⟩, hx⟩
  · have h := hsub' i.1 i.2
    simpa [i.2] using h

end Engelking

end I6_2_3

section I6_2_31

open Set Topology
namespace Engelking

universe u

/-! Helpers (all private). Throughout, `βN = StoneCech ℕ`, `N` is the image of `stoneCechUnit`, and
`betaNMinusN` is the remainder `βN ∖ N`. -/

/-- The closure of the image of `A ⊆ ℕ` in `βN` is open: it is the preimage of `true` under the extension of the
indicator function of `A` (the same device as in 3.6.18). -/
private theorem isOpen_closure_image_nat (A : Set ℕ) : IsOpen (closure (stoneCechUnit '' A)) := by
  classical
  let χ : ℕ → Bool := fun m => decide (m ∈ A)
  let f : StoneCech ℕ → Bool := stoneCechExtend (_root_.continuous_of_discreteTopology : Continuous χ)
  have hf : ∀ m, f (stoneCechUnit m) = χ m := fun m => stoneCechExtend_stoneCechUnit _ m
  have hcont : Continuous f := continuous_stoneCechExtend _
  have hopen : IsOpen (f ⁻¹' {true}) := (isOpen_discrete ({true} : Set Bool)).preimage hcont
  have key : closure (stoneCechUnit '' A) = f ⁻¹' {true} := by
    apply Set.Subset.antisymm
    · apply closure_minimal
      · rintro _ ⟨m, hm, rfl⟩
        simp only [Set.mem_preimage, Set.mem_singleton_iff, hf]
        simp [χ, hm]
      · exact isClosed_singleton.preimage hcont
    · intro p hp
      have hp' : f p = true := hp
      rw [mem_closure_iff]
      intro o ho hpo
      obtain ⟨m, hm⟩ := denseRange_stoneCechUnit.exists_mem_open (ho.inter hopen) ⟨p, hpo, hp⟩
      have h2 : f (stoneCechUnit m) = true := hm.2
      rw [hf] at h2
      have hmA : m ∈ A := by simpa [χ] using h2
      exact ⟨stoneCechUnit m, hm.1, m, hmA, rfl⟩
  rw [key]
  exact hopen

/-- Each point of `N` is open in `βN`. -/
private theorem isOpen_singleton_stoneCechUnit_I6_2_31 (n : ℕ) :
    IsOpen ({stoneCechUnit n} : Set (StoneCech ℕ)) := by
  have h := isOpen_closure_image_nat {n}
  rwa [Set.image_singleton, (isClosed_singleton (x := stoneCechUnit n)).closure_eq] at h

/-- `N` is open in `βN`. -/
private theorem isOpen_range_stoneCechUnit : IsOpen (Set.range (stoneCechUnit : ℕ → StoneCech ℕ)) := by
  rw [Set.range_eq_iUnion]
  exact isOpen_iUnion fun n => isOpen_singleton_stoneCechUnit_I6_2_31 n

/-- The remainder `βN ∖ N` is closed in `βN`. -/
private theorem isClosed_betaNMinusN : IsClosed betaNMinusN :=
  isOpen_range_stoneCechUnit.isClosed_compl

/-- `βN` is extremally disconnected: for an open `U`, `cl U` is the closure of the open set `c⁻¹(U)` of `N`,
hence open. -/
private theorem isExtremallyDisconnected_stoneCech_nat' : IsExtremallyDisconnected (StoneCech ℕ) := by
  refine ⟨inferInstance, ⟨fun U hU => ?_⟩⟩
  have hsub : U ⊆ closure (stoneCechUnit '' {n | stoneCechUnit n ∈ U}) := by
    intro p hp
    rw [mem_closure_iff]
    intro o ho hpo
    obtain ⟨m, hm⟩ := denseRange_stoneCechUnit.exists_mem_open (ho.inter hU) ⟨p, hpo, hp⟩
    exact ⟨stoneCechUnit m, hm.1, m, hm.2, rfl⟩
  have heq : closure U = closure (stoneCechUnit '' {n | stoneCechUnit n ∈ U}) :=
    Set.Subset.antisymm (closure_minimal hsub isClosed_closure)
      (closure_mono (Set.image_subset_iff.2 fun _ hn => hn))
  rw [heq]
  exact isOpen_closure_image_nat _

/-- Extremal disconnectedness is preserved by homeomorphisms. -/
private theorem isExtremallyDisconnected_of_homeomorph {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) (hX : IsExtremallyDisconnected X) : IsExtremallyDisconnected Y := by
  obtain ⟨h2, h3⟩ := hX
  have := h2
  have := h3
  exact ⟨e.symm.isEmbedding.t2Space, extremallyDisconnected_of_homeo e⟩

/-- In an extremally disconnected space, disjoint open sets have disjoint closures. -/
private theorem disjoint_closure_of_extDisc {Z : Type*} [TopologicalSpace Z] (hZ : ExtremallyDisconnected Z)
    {W Q : Set Z} (hW : IsOpen W) (hQ : IsOpen Q) (hd : Disjoint W Q) :
    Disjoint (closure W) (closure Q) :=
  (hd.closure_left hQ).closure_right (hZ.open_closure W hW)

/-- If the remainder `βN ∖ N` is extremally disconnected, then the space `X = N ∪ {x_t}` of 3.6.19 is normal.
The argument follows the book: the closures (in `βN`) of the unions `W_A`, `W_B` of the `U_t` with `x_t ∈ A`,
resp. `x_t ∈ B`, are disjoint, so normality of `βN` gives disjoint open `U ⊇ cl W_A`, `V ⊇ cl W_B`; their traces on `X`
separate `A` and `B`. The points of `N` are isolated in `X`, so the points of `A ∩ N` and `B ∩ N` can be added
to the separating sets. -/
private theorem isNormalSpace_core (hR : ExtremallyDisconnected ↥betaNMinusN)
    (U : unitInterval → Set ↥betaNMinusN) (hU_open : ∀ t, IsOpen (U t))
    (hU_disjoint : Pairwise fun s t => Disjoint (U s) (U t))
    (x : unitInterval → ↥betaNMinusN) (hx : ∀ t, x t ∈ U t) :
    IsNormalSpace ↥(Set.range (stoneCechUnit : ℕ → StoneCech ℕ) ∪ Set.range (fun t => (x t).1)) := by
  obtain ⟨Xs, hXs⟩ : ∃ S : Set (StoneCech ℕ),
      S = Set.range (stoneCechUnit : ℕ → StoneCech ℕ) ∪ Set.range (fun t => (x t).1) := ⟨_, rfl⟩
  rw [← hXs]
  have hxXmem : ∀ t, (x t).1 ∈ Xs := fun t => by
    rw [hXs]
    exact Or.inr ⟨t, rfl⟩
  obtain ⟨xX, hxX⟩ : ∃ f : unitInterval → ↥Xs, ∀ t, (f t).1 = (x t).1 :=
    ⟨fun t => ⟨(x t).1, hxXmem t⟩, fun t => rfl⟩
  have hmem : ∀ q ∈ Xs, q ∈ Set.range (stoneCechUnit : ℕ → StoneCech ℕ) ∨ ∃ t, (x t).1 = q := by
    intro q hq
    rw [hXs] at hq
    rcases hq with h | ⟨t, ht⟩
    · exact Or.inl h
    · exact Or.inr ⟨t, ht⟩
  have hpX : ∀ p : ↥Xs, p.1 ∈ Set.range (stoneCechUnit : ℕ → StoneCech ℕ) ∨ ∃ t, (x t).1 = p.1 :=
    fun p => hmem p.1 p.2
  refine ⟨inferInstance, fun A B hA hB hAB => ?_⟩
  have hdAB : Disjoint A B := Set.disjoint_iff_inter_eq_empty.2 hAB
  -- the index sets and the open sets `W_A`, `W_B` of the remainder
  obtain ⟨TA, hTA⟩ : ∃ T : Set unitInterval, T = {t | xX t ∈ A} := ⟨_, rfl⟩
  obtain ⟨TB, hTB⟩ : ∃ T : Set unitInterval, T = {t | xX t ∈ B} := ⟨_, rfl⟩
  obtain ⟨WA, hWA⟩ : ∃ W : Set ↥betaNMinusN, W = ⋃ t ∈ TA, U t := ⟨_, rfl⟩
  obtain ⟨WB, hWB⟩ : ∃ W : Set ↥betaNMinusN, W = ⋃ t ∈ TB, U t := ⟨_, rfl⟩
  have hWAo : IsOpen WA := by
    rw [hWA]
    exact isOpen_biUnion fun t _ => hU_open t
  have hWBo : IsOpen WB := by
    rw [hWB]
    exact isOpen_biUnion fun t _ => hU_open t
  have hWAB : Disjoint WA WB := by
    rw [Set.disjoint_left]
    intro r hrA hrB
    rw [hWA] at hrA
    rw [hWB] at hrB
    obtain ⟨t, htA, hrt⟩ := Set.mem_iUnion₂.1 hrA
    obtain ⟨s, hsB, hrs⟩ := Set.mem_iUnion₂.1 hrB
    have hts : t = s := by
      by_contra hne
      exact Set.disjoint_left.1 (hU_disjoint hne) hrt hrs
    subst hts
    have h1 : xX t ∈ A := by
      rw [hTA] at htA
      exact htA
    have h2 : xX t ∈ B := by
      rw [hTB] at hsB
      exact hsB
    exact Set.disjoint_left.1 hdAB h1 h2
  -- the closures of `W_A`, `W_B` in `βN` are disjoint (extremal disconnectedness of the remainder)
  have hcl : Disjoint (closure WA) (closure WB) := disjoint_closure_of_extDisc hR hWAo hWBo hWAB
  obtain ⟨KA, hKA⟩ : ∃ K : Set (StoneCech ℕ), K = Subtype.val '' closure WA := ⟨_, rfl⟩
  obtain ⟨KB, hKB⟩ : ∃ K : Set (StoneCech ℕ), K = Subtype.val '' closure WB := ⟨_, rfl⟩
  have hKAc : IsClosed KA := by
    rw [hKA]
    exact isClosed_betaNMinusN.isClosedEmbedding_subtypeVal.isClosedMap _ isClosed_closure
  have hKBc : IsClosed KB := by
    rw [hKB]
    exact isClosed_betaNMinusN.isClosedEmbedding_subtypeVal.isClosedMap _ isClosed_closure
  have hKAB : Disjoint KA KB := by
    rw [hKA, hKB]
    exact (Set.disjoint_image_iff Subtype.val_injective).2 hcl
  obtain ⟨G, H, hG, hH, hKAG, hKBH, hGH⟩ := NormalSpace.normal KA KB hKAc hKBc hKAB
  -- the points of `A`, `B` in `N`
  obtain ⟨AN, hAN⟩ : ∃ S : Set ↥Xs,
      S = {p | p ∈ A ∧ p.1 ∈ Set.range (stoneCechUnit : ℕ → StoneCech ℕ)} := ⟨_, rfl⟩
  obtain ⟨BN, hBN⟩ : ∃ S : Set ↥Xs,
      S = {p | p ∈ B ∧ p.1 ∈ Set.range (stoneCechUnit : ℕ → StoneCech ℕ)} := ⟨_, rfl⟩
  have hANm : ∀ p, p ∈ AN ↔ (p ∈ A ∧ p.1 ∈ Set.range (stoneCechUnit : ℕ → StoneCech ℕ)) := by
    intro p
    subst hAN
    exact Iff.rfl
  have hBNm : ∀ p, p ∈ BN ↔ (p ∈ B ∧ p.1 ∈ Set.range (stoneCechUnit : ℕ → StoneCech ℕ)) := by
    intro p
    subst hBN
    exact Iff.rfl
  -- a point of `N` is isolated in `X`
  have hsing : ∀ p : ↥Xs, p.1 ∈ Set.range (stoneCechUnit : ℕ → StoneCech ℕ) → IsOpen ({p} : Set ↥Xs) := by
    intro p hp
    obtain ⟨n, hn⟩ := hp
    have hp_eq : ({p} : Set ↥Xs) = Subtype.val ⁻¹' {stoneCechUnit n} := by
      ext q
      simp [Subtype.ext_iff, hn]
    rw [hp_eq]
    exact (isOpen_singleton_stoneCechUnit_I6_2_31 n).preimage continuous_subtypeVal
  have hANo : IsOpen AN := by
    rw [isOpen_iff_forall_mem_open]
    intro p hp
    exact ⟨{p}, Set.singleton_subset_iff.2 hp, hsing p ((hANm p).1 hp).2, Set.mem_singleton p⟩
  have hBNo : IsOpen BN := by
    rw [isOpen_iff_forall_mem_open]
    intro p hp
    exact ⟨{p}, Set.singleton_subset_iff.2 hp, hsing p ((hBNm p).1 hp).2, Set.mem_singleton p⟩
  have hV1o : IsOpen (((Subtype.val ⁻¹' G) \ B) ∪ AN) :=
    (((hG.preimage continuous_subtypeVal)).sdiff hB).union hANo
  have hV2o : IsOpen (((Subtype.val ⁻¹' H) \ A) ∪ BN) :=
    (((hH.preimage continuous_subtypeVal)).sdiff hA).union hBNo
  refine ⟨((Subtype.val ⁻¹' G) \ B) ∪ AN, ((Subtype.val ⁻¹' H) \ A) ∪ BN, hV1o, hV2o, ?_, ?_, ?_⟩
  · intro p hp
    by_cases hpr : p.1 ∈ Set.range (stoneCechUnit : ℕ → StoneCech ℕ)
    · exact Or.inr ((hANm p).2 ⟨hp, hpr⟩)
    · obtain ⟨t, ht⟩ := (hpX p).resolve_left hpr
      have hpt : xX t = p := Subtype.ext ((hxX t).trans ht)
      have htA : t ∈ TA := by
        rw [hTA]
        show xX t ∈ A
        rw [hpt]
        exact hp
      have hxt : x t ∈ WA := by
        rw [hWA]
        exact Set.mem_biUnion htA (hx t)
      have hxtK : (x t).1 ∈ KA := by
        rw [hKA]
        exact Set.mem_image_of_mem _ (subset_closure hxt)
      have hpG : p.1 ∈ G := by
        rw [← ht]
        exact hKAG hxtK
      exact Or.inl ⟨hpG, fun hpB => Set.disjoint_left.1 hdAB hp hpB⟩
  · intro p hp
    by_cases hpr : p.1 ∈ Set.range (stoneCechUnit : ℕ → StoneCech ℕ)
    · exact Or.inr ((hBNm p).2 ⟨hp, hpr⟩)
    · obtain ⟨t, ht⟩ := (hpX p).resolve_left hpr
      have hpt : xX t = p := Subtype.ext ((hxX t).trans ht)
      have htB : t ∈ TB := by
        rw [hTB]
        show xX t ∈ B
        rw [hpt]
        exact hp
      have hxt : x t ∈ WB := by
        rw [hWB]
        exact Set.mem_biUnion htB (hx t)
      have hxtK : (x t).1 ∈ KB := by
        rw [hKB]
        exact Set.mem_image_of_mem _ (subset_closure hxt)
      have hpH : p.1 ∈ H := by
        rw [← ht]
        exact hKBH hxtK
      exact Or.inl ⟨hpH, fun hpA => Set.disjoint_left.1 hdAB hpA hp⟩
  · rw [← Set.disjoint_iff_inter_eq_empty, Set.disjoint_left]
    rintro p (⟨hG1, hnB⟩ | hAN1) (⟨hH2, hnA⟩ | hBN2)
    · have h1 : p.1 ∈ G := hG1
      have h2 : p.1 ∈ H := hH2
      exact Set.disjoint_left.1 hGH h1 h2
    · exact hnB ((hBNm p).1 hBN2).1
    · exact hnA ((hANm p).1 hAN1).1
    · exact Set.disjoint_left.1 hdAB ((hANm p).1 hAN1).1 ((hBNm p).1 hBN2).1

/-- Engelking 6.2.31. The remainder `βN ∖ N` of the Čech–Stone compactification of `N` is not
extremally disconnected. -/
theorem not_isExtremallyDisconnected_betaNMinusN : ¬ IsExtremallyDisconnected ↥betaNMinusN := by
  rintro ⟨-, hR⟩
  have hN : IsTychonoff ℕ := isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩
  obtain ⟨S, U, hcard, hUo, hUn, hUd⟩ := betaN_remainder_exists_continuum_family_pairwise_disjoint_open hN
  have hcard' : Cardinal.mk unitInterval = Cardinal.mk S := by
    rw [Cardinal.mk_unitInterval, hcard]
  obtain ⟨e⟩ := Cardinal.eq.1 hcard'
  have hU' : ∀ t, IsOpen (U (e t)) := fun t => hUo (e t)
  have hU'n : ∀ t, (U (e t)).Nonempty := fun t => hUn (e t)
  have hU'd : Pairwise fun s t => Disjoint (U (e s)) (U (e t)) :=
    fun s t hst => hUd (e.injective.ne hst)
  have hxex : ∀ t, ∃ y, y ∈ U (e t) := fun t => hU'n t
  choose x hx using hxex
  have hnn := exampleSpace_not_isNormalSpace hN (fun t => U (e t)) hU' hU'n hU'd x hx
  exact hnn (isNormalSpace_core hR (fun t => U (e t)) hU' hU'd x hx)

/-- Engelking 6.2.31. Extremal disconnectedness is not hereditary with respect to closed subspaces:
it is not the case that every closed subspace of every extremally disconnected space is extremally
disconnected. (The book derives this from the previous claim, using that `βN` is extremally disconnected,
cf. Exercise 6.2.G(c).) -/
theorem not_hereditary_isExtremallyDisconnected_isClosed :
    ¬ ∀ (Y : Type u) [TopologicalSpace Y], IsExtremallyDisconnected Y →
        ∀ C : Set Y, IsClosed C → IsExtremallyDisconnected ↥C := by
  intro h
  have e : StoneCech ℕ ≃ₜ ULift.{u} (StoneCech ℕ) := Homeomorph.ulift.symm
  have hY : IsExtremallyDisconnected (ULift.{u} (StoneCech ℕ)) :=
    isExtremallyDisconnected_of_homeomorph e isExtremallyDisconnected_stoneCech_nat'
  have hC : IsClosed (e '' betaNMinusN) := (Homeomorph.isClosed_image e).2 isClosed_betaNMinusN
  have hCext := h (ULift.{u} (StoneCech ℕ)) hY (e '' betaNMinusN) hC
  exact not_isExtremallyDisconnected_betaNMinusN
    (isExtremallyDisconnected_of_homeomorph (Homeomorph.image e betaNMinusN).symm hCext)

end Engelking

end I6_2_31

section I6_2_8

open Set Topology
namespace Engelking

universe u

/-- Engelking 6.2.8. A non-empty countable regular space is strongly zero-dimensional. -/
theorem isStronglyZeroDimensional_of_countable_nonempty_regular {X : Type u} [TopologicalSpace X]
    (hcount : Countable X) (hne : Nonempty X) (hreg : IsRegularSpace X) :
    IsStronglyZeroDimensional X := by
  -- By 1.5.17 the space is normal (and `T₁`), so Urysohn's lemma applies.
  have hnorm : IsNormalSpace X := isNormalSpace_of_countable_of_isRegularSpace X hcount hreg
  obtain ⟨ht1, hN⟩ := isNormalSpace_iff.1 hnorm
  have : NormalSpace X := hN
  -- Every point has a clopen neighbourhood inside any open set containing it.
  have hclopen : ∀ x : X, ∀ V : Set X, IsOpen V → x ∈ V →
      ∃ W : Set X, IsClopen W ∧ x ∈ W ∧ W ⊆ V := by
    intro x V hV hxV
    obtain ⟨f, hf0, hf1, -⟩ := exists_continuous_zero_one_of_isClosed
      (isClosed_singleton (x := x)) hV.isClosed_compl
      (Set.disjoint_singleton_left.2 (fun h => h hxV))
    have hfx : f x = 0 := hf0 (Set.mem_singleton x)
    have hfout : ∀ y, y ∉ V → f y = 1 := fun y hy => hf1 hy
    -- Since `X` is countable, some `r ∈ (0,1)` is not a value of `f`.
    obtain ⟨r, hr01, hrf⟩ : ∃ r ∈ Ioo (0:ℝ) 1, r ∉ Set.range (⇑f) := by
      by_contra hcon
      have hsub : Ioo (0:ℝ) 1 ⊆ Set.range (⇑f) := fun r hr => by
        by_contra h
        exact hcon ⟨r, hr, h⟩
      have hc : (Ioo (0:ℝ) 1).Countable := (Set.countable_range (⇑f)).mono hsub
      exact absurd (Cardinal.Real.Ioo_countable_iff.1 hc) (by norm_num)
    have heq : {y | f y < r} = {y | f y ≤ r} := by
      ext y
      constructor
      · intro h
        exact le_of_lt (show f y < r from h)
      · intro h
        exact lt_of_le_of_ne h (fun e => hrf ⟨y, e⟩)
    have hclosed : IsClosed {y | f y < r} := by
      rw [heq]
      exact isClosed_le f.continuous continuous_const
    have hopen : IsOpen {y | f y < r} := isOpen_lt f.continuous continuous_const
    refine ⟨{y | f y < r}, ⟨hclosed, hopen⟩, ?_, ?_⟩
    · show f x < r
      rw [hfx]
      exact hr01.1
    · intro y hy
      by_contra hyV
      have h1 : f y = 1 := hfout y hyV
      have h2 : f y < r := hy
      linarith [hr01.2]
  -- Hence the clopen sets form a base, so `X` is zero-dimensional.
  have hB : TopologicalSpace.IsTopologicalBasis {s : Set X | IsClopen s} :=
    TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun _ h => h.isOpen) (fun a V haV hV => by
      obtain ⟨W, hW, haW, hWV⟩ := hclopen a V hV haV
      exact ⟨W, hW, haW, hWV⟩)
  have hZ : ZeroDimensionalSpace X := zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.2 hB
  have hZD : IsZeroDimensional X := isZeroDimensional_iff.2 ⟨hne, ht1, hZ⟩
  -- A countable space is Lindelöf, and the regular Lindelöf space is `T₃`.
  have hL : IsLindelofSpace X := isLindelofSpace_iff_mathlib.2 ⟨isRegularSpace_iff_t3Space.1 hreg, inferInstance⟩
  exact isStronglyZeroDimensional_of_isZeroDimensional_of_isLindelofSpace hZD hL

end Engelking

end I6_2_8

section I6_2_D_counterparts_6_2_12

open Set Topology
namespace Engelking

universe u

/-- Engelking 6.2.D.counterparts-6.2.12. The analogue of Theorem 6.2.12 for hereditary disconnectedness
fails: it is not true that for every Tychonoff space `X` the Čech–Stone compactification `βX` is
hereditarily disconnected exactly when `X` is. (The book defers the witness to the final part of Example 6.2.20.) -/
def Cited.not_counterpart_hereditarilyDisconnected_stoneCech : Prop :=
  ¬ ∀ (X : Type u) [TopologicalSpace X], IsTychonoff X →
    (TotallyDisconnectedSpace (StoneCech X) ↔ TotallyDisconnectedSpace X)

/-- Engelking 6.2.D.counterparts-6.2.12: the statement above, which the book establishes only in Example 6.2.20,
later in this section, so it is a `Cited` hypothesis here (D2). -/
theorem not_counterpart_hereditarilyDisconnected_stoneCech (h : Cited.not_counterpart_hereditarilyDisconnected_stoneCech.{u}) :
    ¬ ∀ (X : Type u) [TopologicalSpace X], IsTychonoff X →
      (TotallyDisconnectedSpace (StoneCech X) ↔ TotallyDisconnectedSpace X) :=
  h

/-- Engelking 6.2.D.counterparts-6.2.12. The analogue of Theorem 6.2.12 for zero-dimensionality fails:
it is not true that for every Tychonoff space `X` the Čech–Stone compactification `βX` is zero-dimensional
exactly when `X` is. (The book defers the witness to the final part of Example 6.2.20.) -/
def Cited.not_counterpart_isZeroDimensional_stoneCech : Prop :=
  ¬ ∀ (X : Type u) [TopologicalSpace X], IsTychonoff X →
    (IsZeroDimensional (StoneCech X) ↔ IsZeroDimensional X)

/-- Engelking 6.2.D.counterparts-6.2.12: the statement above, which the book establishes only in Example 6.2.20,
later in this section, so it is a `Cited` hypothesis here (D2). -/
theorem not_counterpart_isZeroDimensional_stoneCech (h : Cited.not_counterpart_isZeroDimensional_stoneCech.{u}) :
    ¬ ∀ (X : Type u) [TopologicalSpace X], IsTychonoff X →
      (IsZeroDimensional (StoneCech X) ↔ IsZeroDimensional X) :=
  h

end Engelking

end I6_2_D_counterparts_6_2_12

section I6_2_D_ext_disc_limit

open Set Topology Filter
namespace Engelking

universe u

/-! Auxiliary construction. The book obtains the counterexample from 6.2.31 (the remainder `βN ∖ N`
is not extremally disconnected). That item is not yet proved in this project, so instead we build an
inverse sequence of finite discrete spaces whose limit is the convergent sequence `ω + 1`, which is not
extremally disconnected. The `i`-th space is `{0, …, i-1} ∪ {∞}` (the value `none` meaning "`≥ i`"),
and the bonding maps collapse everything `≥ j` to `none`. -/

/-- The `i`-th space of the auxiliary sequence: a discrete space with `i + 1` points. -/
private def famType (i : ℕ+) : Type u := ULift.{u} (Option (Fin (i : ℕ)))

private local instance famTop (i : ℕ+) : TopologicalSpace (famType.{u} i) := ⊥

private local instance famDiscrete (i : ℕ+) : DiscreteTopology (famType.{u} i) := ⟨rfl⟩

/-- Truncation of a point of `{0,…,σ-1} ∪ {∞}` to `{0,…,ρ-1} ∪ {∞}`. -/
private def trunc (σ ρ : ℕ+) : Option (Fin (σ : ℕ)) → Option (Fin (ρ : ℕ))
  | none => none
  | some k => if h : (k : ℕ) < (ρ : ℕ) then some ⟨k, h⟩ else none

/-- The point `p ∈ ℕ ∪ {∞}` (written `Option ℕ`) seen in the `i`-th space. -/
private def coord (p : Option ℕ) (i : ℕ+) : Option (Fin (i : ℕ)) :=
  match p with
  | none => none
  | some k => if h : k < (i : ℕ) then some ⟨k, h⟩ else none

private lemma trunc_comp (σ ρ τ : ℕ+) (h1 : τ ≤ ρ) (o : Option (Fin (σ : ℕ))) :
    trunc ρ τ (trunc σ ρ o) = trunc σ τ o := by
  cases o with
  | none => rfl
  | some k =>
    have hτρ : (τ : ℕ) ≤ (ρ : ℕ) := (PNat.coe_le_coe τ ρ).2 h1
    by_cases h2 : (k : ℕ) < (ρ : ℕ)
    · by_cases h3 : (k : ℕ) < (τ : ℕ)
      · simp [trunc, h2, h3]
      · simp [trunc, h2, h3]
    · have h3 : ¬ (k : ℕ) < (τ : ℕ) := fun h => h2 (lt_of_lt_of_le h hτρ)
      simp [trunc, h2, h3]

private lemma trunc_self (σ : ℕ+) (o : Option (Fin (σ : ℕ))) : trunc σ σ o = o := by
  cases o with
  | none => rfl
  | some k => simp [trunc]

private lemma coord_thread (p : Option ℕ) (σ ρ : ℕ+) (h : ρ ≤ σ) :
    trunc σ ρ (coord p σ) = coord p ρ := by
  cases p with
  | none => rfl
  | some k =>
    have hρσ : (ρ : ℕ) ≤ (σ : ℕ) := (PNat.coe_le_coe ρ σ).2 h
    by_cases h2 : k < (ρ : ℕ)
    · have h3 : k < (σ : ℕ) := lt_of_lt_of_le h2 hρσ
      simp [coord, trunc, h2, h3]
    · by_cases h3 : k < (σ : ℕ) <;> simp [coord, trunc, h2, h3]

/-- The auxiliary inverse sequence: bonds are truncations. -/
private def famSeq : InverseSequence (famType.{u}) where
  bond σ ρ x := ULift.up (trunc σ ρ x.down)
  continuous_bond _ _ _ := _root_.continuous_of_discreteTopology
  bond_comp σ ρ τ hτρ _ := by
    funext x
    exact congrArg ULift.up (trunc_comp σ ρ τ hτρ x.down)
  bond_self σ := by
    funext x
    exact congrArg ULift.up (trunc_self σ x.down)
  directed σ ρ := ⟨max σ ρ, le_max_left σ ρ, le_max_right σ ρ⟩

/-- A point `p` of `ℕ ∪ {∞}` as a thread of `famSeq`. -/
private def thr (p : Option ℕ) : famSeq.Limit :=
  ⟨fun i => ULift.up (coord p i), fun σ ρ h => congrArg ULift.up (coord_thread p σ ρ h)⟩

/-- The cylinder of threads whose `(k+1)`-st coordinate is `k`. -/
private def cyl (k : ℕ) : Set famSeq.Limit :=
  (fun x : famSeq.Limit => x.1 (Nat.succPNat k)) ⁻¹'
    {ULift.up (coord (some k) (Nat.succPNat k))}

private lemma isOpen_cyl (k : ℕ) : IsOpen (cyl k) :=
  ((continuous_apply (Nat.succPNat k)).comp continuous_subtypeVal).isOpen_preimage _
    (isOpen_discrete _)

private def evenSet : Set famSeq.Limit := ⋃ (k : ℕ) (_ : Even k), cyl k

private def oddSet : Set famSeq.Limit := ⋃ (k : ℕ) (_ : Odd k), cyl k

private lemma isOpen_evenSet : IsOpen evenSet :=
  isOpen_iUnion fun k => isOpen_iUnion fun _ => isOpen_cyl k

private lemma isOpen_oddSet : IsOpen oddSet :=
  isOpen_iUnion fun k => isOpen_iUnion fun _ => isOpen_cyl k

/-- Two cylinders containing the same thread have the same index. -/
private lemma eq_of_mem_cyl {x : famSeq.Limit} {k m : ℕ} (hk : x ∈ cyl k) (hm : x ∈ cyl m) :
    k = m := by
  have hk' : x.1 (Nat.succPNat k) = ULift.up (coord (some k) (Nat.succPNat k)) := hk
  have hm' : x.1 (Nat.succPNat m) = ULift.up (coord (some m) (Nat.succPNat m)) := hm
  by_contra hne
  rcases lt_or_gt_of_ne hne with h | h
  · have hle : Nat.succPNat k ≤ Nat.succPNat m := by
      rw [← PNat.coe_le_coe, Nat.succPNat_coe, Nat.succPNat_coe]
      omega
    have key := x.2 (Nat.succPNat m) (Nat.succPNat k) hle
    change ULift.up (trunc (Nat.succPNat m) (Nat.succPNat k) (x.1 (Nat.succPNat m)).down) =
      x.1 (Nat.succPNat k) at key
    rw [hm', hk'] at key
    have hn : ¬ m < k + 1 := by omega
    simp [coord, trunc, Nat.succPNat_coe, hn] at key
  · have hle : Nat.succPNat m ≤ Nat.succPNat k := by
      rw [← PNat.coe_le_coe, Nat.succPNat_coe, Nat.succPNat_coe]
      omega
    have key := x.2 (Nat.succPNat k) (Nat.succPNat m) hle
    change ULift.up (trunc (Nat.succPNat k) (Nat.succPNat m) (x.1 (Nat.succPNat k)).down) =
      x.1 (Nat.succPNat m) at key
    rw [hm', hk'] at key
    have hn : ¬ k < m + 1 := by omega
    simp [coord, trunc, Nat.succPNat_coe, hn] at key

private lemma disjoint_even_odd : Disjoint evenSet oddSet := by
  rw [Set.disjoint_left]
  intro x hxE hxO
  simp only [evenSet, oddSet, Set.mem_iUnion] at hxE hxO
  obtain ⟨k, hk, hkx⟩ := hxE
  obtain ⟨m, hm, hmx⟩ := hxO
  have hkm := eq_of_mem_cyl hkx hmx
  subst hkm
  obtain ⟨r, hr⟩ := hk
  obtain ⟨s, hs⟩ := hm
  omega

private lemma tendsto_thr (f : ℕ → ℕ) (hf : Tendsto f atTop atTop) :
    Tendsto (fun N => thr (some (f N))) atTop (nhds (thr none)) := by
  rw [tendsto_subtype_rng, tendsto_pi_nhds]
  intro i
  refine Tendsto.congr' ?_ tendsto_const_nhds
  filter_upwards [hf.eventually_ge_atTop (i : ℕ)] with N hN
  show ULift.up (coord none i) = ULift.up (coord (some (f N)) i)
  simp [coord, not_lt.2 hN]

private lemma thr_mem_even (N : ℕ) : thr (some (2 * N)) ∈ evenSet :=
  Set.mem_iUnion₂.2 ⟨2 * N, even_two_mul N, rfl⟩

private lemma not_isExtremallyDisconnected_limit : ¬ IsExtremallyDisconnected famSeq.Limit := by
  intro h
  obtain ⟨_, hext⟩ := h
  have hcl : IsOpen (closure evenSet) := hext.open_closure _ isOpen_evenSet
  have hinf : thr none ∈ closure evenSet :=
    mem_closure_of_tendsto
      (tendsto_thr (fun N => 2 * N) (tendsto_atTop_atTop.2 fun b => ⟨b, fun a ha => by omega⟩))
      (Eventually.of_forall fun N => thr_mem_even N)
  have hev : ∀ᶠ M in atTop, thr (some M) ∈ closure evenSet :=
    (tendsto_thr (fun N => N) tendsto_id).eventually (hcl.mem_nhds hinf)
  obtain ⟨M0, hM0⟩ := eventually_atTop.1 hev
  have hmem : thr (some (2 * M0 + 1)) ∈ closure evenSet := hM0 (2 * M0 + 1) (by omega)
  have hO : thr (some (2 * M0 + 1)) ∈ oddSet :=
    Set.mem_iUnion₂.2 ⟨2 * M0 + 1, ⟨M0, rfl⟩, rfl⟩
  have hdis : Disjoint (closure evenSet) oddSet := disjoint_even_odd.closure_left isOpen_oddSet
  exact Set.disjoint_left.1 hdis hmem hO

private lemma famType_isExtremallyDisconnected (i : ℕ+) : IsExtremallyDisconnected (famType.{u} i) :=
  ⟨inferInstance, ⟨fun _ _ => isOpen_discrete _⟩⟩

/-- Engelking 6.2.D.ext-disc-limit. The limit of an inverse sequence of extremally disconnected spaces
need not be extremally disconnected: there is an inverse sequence of extremally disconnected spaces
whose limit is not extremally disconnected. -/
theorem exists_inverseSequence_limit_not_isExtremallyDisconnected :
    ∃ (X : ℕ+ → Type u) (_ : ∀ i, TopologicalSpace (X i)) (S : InverseSequence X),
      (∀ i, IsExtremallyDisconnected (X i)) ∧ ¬ IsExtremallyDisconnected S.Limit :=
  ⟨famType.{u}, fun i => famTop i, famSeq, famType_isExtremallyDisconnected,
    not_isExtremallyDisconnected_limit⟩

end Engelking

end I6_2_D_ext_disc_limit

section I6_2_D_nonperfect_factorization

open Set Topology
namespace Engelking

universe u v

/-- Engelking 6.2.D.nonperfect-factorization. Cited, not proved in the text: every continuous map
`f : X → Y` into a `T₁` space factors as `f = h ∘ g`, with `g` a monotone quotient mapping onto some space `Z`
and `h` a light mapping. The book obtains this by the construction of 6.2.22, which it does not prove for
general `f`. -/
def Cited.nonperfect_factorization : Prop :=
  ∀ {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y],
    T1Space Y → ∀ f : X → Y, Continuous f →
      ∃ (Z : Type u) (_ : TopologicalSpace Z) (g : X → Z) (h : Z → Y),
        IsMonotoneQuotientMapping g ∧ IsLightMapping h ∧ h ∘ g = f

/-- Engelking 6.2.D.nonperfect-factorization. Cited from Exercise 6.2.E: when a continuous map `f` is not
perfect, the space `Z = FiberComponentSpace f` from the construction of 6.2.22 need not be Hausdorff, even when
the domain and codomain are separable metrizable. -/
def Cited.nonperfect_fiber_component_not_hausdorff : Prop :=
  ∃ (X : Type u) (_ : TopologicalSpace X) (Y : Type u) (_ : TopologicalSpace Y) (f : X → Y),
    TopologicalSpace.SeparableSpace X ∧ IsMetrizable X ∧
      TopologicalSpace.SeparableSpace Y ∧ IsMetrizable Y ∧
      Continuous f ∧ ¬ IsPerfectMapping f ∧ ¬ T2Space (FiberComponentSpace f)

end Engelking

end I6_2_D_nonperfect_factorization

section I6_2_D_observe_Z_shared_properties

open Set Topology
namespace Engelking

universe u v

-- LOCAL DEF: the map `h : Z → Y` of 6.2.22 with `h ∘ g = f`, on classes `[x]` given by `h [x] = f x`.
/-- Engelking 6.2.D.observe-Z-shared-properties. The map `h : Z → Y` of the factorisation `f = h ∘ g` of 6.2.22,
defined on the quotient `Z = X/E` by `h [x] = f x`. It is well defined because `E` relates only points of one fibre
of `f` (`fiberComponentRel_fiber`). -/
def fiberComponentFactor {X : Type u} {Y : Type v} [TopologicalSpace X] (f : X → Y) :
    FiberComponentSpace f → Y :=
  Quotient.lift f (fun a b h => (fiberComponentRel_fiber f (h : fiberComponentRel f a b)).symm)

/-! ### Auxiliary facts about the fibre-component quotient -/

/-- The quotient map onto the fibre-component space. -/
private abbrev qmk_I6_2_D_observe_Z_shared_properties {X : Type u} {Y : Type v} [TopologicalSpace X] (f : X → Y) : X → FiberComponentSpace f :=
  Quotient.mk (fiberComponentSetoid f)

private lemma continuous_qmk_I6_2_D_observe_Z_shared_properties {X : Type u} {Y : Type v} [TopologicalSpace X] (f : X → Y) :
    Continuous (qmk_I6_2_D_observe_Z_shared_properties f) :=
  continuous_quotient_mk'

private lemma surj_fiberComponentMap {X : Type u} {Y : Type v} [TopologicalSpace X] (f : X → Y) :
    Function.Surjective (fiberComponentMap f) := by
  intro z
  obtain ⟨x, rfl⟩ := Quotient.exists_rep z
  exact ⟨x, rfl⟩

private lemma qmk_preimage_I6_2_D_observe_Z_shared_properties {X : Type u} {Y : Type v} [TopologicalSpace X] {f : X → Y} (x : X) :
    qmk_I6_2_D_observe_Z_shared_properties f ⁻¹' {qmk_I6_2_D_observe_Z_shared_properties f x} = connectedComponentIn (f ⁻¹' {f x}) x := by
  ext x'
  rw [Set.mem_preimage, Set.mem_singleton_iff, Quotient.eq]
  exact ⟨fun h => fiberComponentRel_symm f h, fun h => fiberComponentRel_symm f h⟩

/-- The fibre-component class of a point is closed in `X`. -/
private lemma isClosed_fiberComponentIn_I6_2_D_observe_Z_shared_properties {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsPerfectMapping f) (x : X) :
    IsClosed (connectedComponentIn (f ⁻¹' {f x}) x) := by
  have := hf.t2Space
  have : CompactSpace ↥(f ⁻¹' {f x}) := isCompact_iff_compactSpace.1 (hf.2.2 (f x))
  have hx : x ∈ f ⁻¹' {f x} := Set.mem_singleton (f x)
  rw [connectedComponentIn_eq_image hx]
  exact ((isClosed_connectedComponent (x := (⟨x, hx⟩ : ↥(f ⁻¹' {f x})))).isCompact.image
    continuous_subtypeVal).isClosed

private lemma qmk_isClosedMapping {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsPerfectMapping f) : IsClosedMapping (qmk_I6_2_D_observe_Z_shared_properties f) :=
  isClosedMapping_iff.2 ⟨continuous_qmk_I6_2_D_observe_Z_shared_properties f, isClosedEquivalence_iff.1 (isClosedEquivalence_fiberComponentSetoid hf)⟩

private lemma continuous_fiberComponentFactor {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsPerfectMapping f) : Continuous (fiberComponentFactor f) :=
  hf.continuous.quotient_lift (fun _ _ hab => (fiberComponentRel_fiber f hab).symm)

/-- The fibres of the quotient map are compact. -/
private lemma qmk_fibre_compact {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsPerfectMapping f) (z : FiberComponentSpace f) : IsCompact (qmk_I6_2_D_observe_Z_shared_properties f ⁻¹' {z}) := by
  obtain ⟨x, rfl⟩ := Quotient.exists_rep z
  show IsCompact (qmk_I6_2_D_observe_Z_shared_properties f ⁻¹' {qmk_I6_2_D_observe_Z_shared_properties f x})
  rw [qmk_preimage_I6_2_D_observe_Z_shared_properties]
  exact (hf.2.2 (f x)).of_isClosed_subset (isClosed_fiberComponentIn_I6_2_D_observe_Z_shared_properties hf x) (connectedComponentIn_subset _ _)

/-- The fibre-component map is a perfect mapping. -/
private lemma isPerfectMapping_qmk {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsPerfectMapping f) : IsPerfectMapping (fiberComponentMap f) := by
  unfold IsPerfectMapping
  exact ⟨hf.1, qmk_isClosedMapping hf, fun z => qmk_fibre_compact hf z⟩

/-- The space `Z` of 6.2.22 is Hausdorff. -/
private lemma t2Space_fiberComponentSpace {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) (hf : IsPerfectMapping f) : T2Space (FiberComponentSpace f) :=
  t2Space_isInvariantOf_perfectMapping X (FiberComponentSpace f) (fiberComponentMap f)
    (isPerfectMapping_qmk hf) (isPerfectMapping_qmk hf).continuous (surj_fiberComponentMap f) hf.1

/-- The map `h : Z → Y` of the factorisation is a perfect mapping. -/
private lemma isPerfectMapping_fiberComponentFactor_aux {X : Type u} {Y : Type v} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} (hf : IsPerfectMapping f) :
    IsPerfectMapping (fiberComponentFactor f) := by
  have hhclosed : IsClosedMapping (fiberComponentFactor f) := by
    refine isClosedMapping_iff.2 ⟨continuous_fiberComponentFactor hf, fun A hA => ?_⟩
    have himg : fiberComponentFactor f '' A = f '' (qmk_I6_2_D_observe_Z_shared_properties f ⁻¹' A) := by
      ext y
      constructor
      · rintro ⟨z, hz, rfl⟩
        obtain ⟨x, rfl⟩ := Quotient.exists_rep z
        exact ⟨x, hz, rfl⟩
      · rintro ⟨x, hx, rfl⟩
        exact ⟨qmk_I6_2_D_observe_Z_shared_properties f x, hx, rfl⟩
    rw [himg]
    exact (hf.2.1 : Continuous f ∧ ∀ A : Set X, IsClosed A → IsClosed (f '' A)).2 _
      (hA.preimage (continuous_qmk_I6_2_D_observe_Z_shared_properties f))
  have hhfib : ∀ y : Y, IsCompact (fiberComponentFactor f ⁻¹' {y}) := by
    intro y
    have hset : fiberComponentFactor f ⁻¹' {y} = qmk_I6_2_D_observe_Z_shared_properties f '' (f ⁻¹' {y}) := by
      ext z
      constructor
      · intro hz
        obtain ⟨x, rfl⟩ := Quotient.exists_rep z
        exact ⟨x, hz, rfl⟩
      · rintro ⟨x, hx, rfl⟩
        exact hx
    rw [hset]
    exact (hf.2.2 y).image (continuous_qmk_I6_2_D_observe_Z_shared_properties f)
  unfold IsPerfectMapping
  exact ⟨t2Space_fiberComponentSpace f hf, hhclosed, hhfib⟩

/-- Local compactness of the base `Y` passes to `Z` under a perfect mapping `h : Z → Y`
(the argument of 3.7.24, with the universes of `Z` and `Y` kept apart). -/
private lemma isLocallyCompactSpace_of_perfect_base {Z : Type u} {Y : Type v} [TopologicalSpace Z]
    [TopologicalSpace Y] {h : Z → Y} (hf : IsPerfectMapping h) (hY : IsLocallyCompactSpace Y) :
    IsLocallyCompactSpace Z := by
  unfold IsLocallyCompactSpace at hY ⊢
  intro x
  obtain ⟨U, ⟨hUo, hfxU⟩, hUc⟩ := hY (h x)
  have hK : IsCompactSpace ↥(h ⁻¹' closure U) := isCompactSpace_preimage_of_isPerfectMapping hf hUc
  have hKc : IsCompact (h ⁻¹' closure U) := isCompact_iff_compactSpace.2 hK.2
  have hVo : IsOpen (h ⁻¹' U) := hUo.preimage hf.continuous
  have hxV : x ∈ h ⁻¹' U := hfxU
  refine ⟨h ⁻¹' U, ⟨hVo, hxV⟩, ?_⟩
  have hcl : IsCompact (closure (h ⁻¹' U)) :=
    hKc.of_isClosed_subset isClosed_closure (hf.continuous.closure_preimage_subset U)
  have hZt : T2Space Z := hf.t2Space
  exact ⟨inferInstance, isCompact_iff_compactSpace.1 hcl⟩

/-- Paracompactness of the base `Y` passes to `Z` under a perfect mapping `h : Z → Y` (the argument of 5.1.35).
The refinement produced there is indexed by pairs in the universe of `Y`; it is re-indexed by the set of its
distinct members, which are subsets of `Z` and so live in the universe of `Z`. -/
private lemma paracompactSpace_of_perfect_base {Z : Type u} {Y : Type v} [TopologicalSpace Z]
    [TopologicalSpace Y] {h : Z → Y} (hcont : Continuous h) (hcm : IsClosedMapping h)
    (hfib : ∀ y : Y, IsCompact (h ⁻¹' {y})) (hY : ParacompactSpace Y) : ParacompactSpace Z := by
  refine ⟨fun α s hs hcov => ?_⟩
  have hS : ∀ y : Y, ∃ F : Finset α, h ⁻¹' {y} ⊆ ⋃ i ∈ F, s i := fun y =>
    (hfib y).elim_finite_subcover s hs (fun x _ => by rw [hcov]; exact mem_univ x)
  choose S hS using hS
  have hV : ∀ y : Y, ∃ V : Set Y, IsNbhd y V ∧ h ⁻¹' V ⊆ ⋃ i ∈ S y, s i := fun y =>
    (isClosedMapping_iff_forall_nbhd_preimage_subset hcont).1 hcm y _
      (isOpen_biUnion fun i _ => hs i) (hS y)
  choose V hV using hV
  have hVo : ∀ y, IsOpen (V y) := fun y => (hV y).1.1
  have hVcov : ⋃ y, V y = univ := eq_univ_of_forall fun y => mem_iUnion.2 ⟨y, (hV y).1.2⟩
  obtain ⟨β, W, hWo, hWcov, hWf, hWV⟩ := hY.locallyFinite_refinement Y V hVo hVcov
  choose yb hyb using hWV
  let t : (Σ b : β, ↥(S (yb b))) → Set Z := fun p => h ⁻¹' (W p.1) ∩ s p.2.1
  have ht_open : ∀ p, IsOpen (t p) := fun p => ((hWo p.1).preimage hcont).inter (hs _)
  have ht_cov : ∀ z : Z, ∃ p, z ∈ t p := by
    intro z
    have hz : h z ∈ ⋃ b, W b := by rw [hWcov]; exact mem_univ _
    obtain ⟨b, hb⟩ := mem_iUnion.1 hz
    have hzS : z ∈ ⋃ i ∈ S (yb b), s i := (hV (yb b)).2 (hyb b hb)
    obtain ⟨i, hi, hzi⟩ := mem_iUnion₂.1 hzS
    exact ⟨⟨b, ⟨i, hi⟩⟩, hb, hzi⟩
  refine ⟨↥(Set.range t), fun c => c.1, ?_, ?_, ?_, ?_⟩
  · rintro ⟨_, p, rfl⟩
    exact ht_open p
  · refine eq_univ_of_forall fun z => ?_
    obtain ⟨p, hp⟩ := ht_cov z
    exact mem_iUnion.2 ⟨⟨t p, p, rfl⟩, hp⟩
  · intro x
    obtain ⟨N, hN, hNf⟩ := hWf (h x)
    refine ⟨h ⁻¹' N, hcont.continuousAt.preimage_mem_nhds hN, ?_⟩
    have hfin : {p : (Σ b : β, ↥(S (yb b))) | (t p ∩ h ⁻¹' N).Nonempty}.Finite := by
      refine (hNf.biUnion fun b _ => Set.finite_range (Sigma.mk b)).subset ?_
      rintro ⟨b, i⟩ ⟨z, ⟨⟨hzW, _⟩, hzN⟩⟩
      exact mem_iUnion₂.2 ⟨b, ⟨h z, hzW, hzN⟩, ⟨i, rfl⟩⟩
    refine Set.Finite.of_finite_image (f := fun c : ↥(Set.range t) => c.1)
      ((hfin.image t).subset ?_) Subtype.val_injective.injOn
    rintro _ ⟨c, hc, rfl⟩
    obtain ⟨p, hp⟩ := c.2
    refine ⟨p, ?_, hp⟩
    show (t p ∩ h ⁻¹' N).Nonempty
    rw [hp]
    exact hc
  · rintro ⟨_, p, rfl⟩
    exact ⟨p.2.1, Set.inter_subset_right⟩

/-! ### The statements of 6.2.D.observe-Z-shared-properties -/

/-- Engelking 6.2.D.observe-Z-shared-properties. For a perfect mapping `f : X → Y`, the space `Z` is a continuous image
of `X` under a perfect mapping, namely the natural map `g : X → Z`. -/
theorem isPerfectMapping_fiberComponentMap {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) (hf : IsPerfectMapping f) :
    IsPerfectMapping (fiberComponentMap f) := by
  exact isPerfectMapping_qmk hf

/-- Engelking 6.2.D.observe-Z-shared-properties. For a perfect mapping `f : X → Y`, the space `Z` is an inverse image of
`Y` under a perfect mapping, namely the map `h : Z → Y` of the factorisation `f = h ∘ g`. -/
theorem isPerfectMapping_fiberComponentFactor {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) (hf : IsPerfectMapping f) :
    IsPerfectMapping (fiberComponentFactor f) := by
  exact isPerfectMapping_fiberComponentFactor_aux hf

/-- Engelking 6.2.D.observe-Z-shared-properties. For a perfect mapping `f : X → Y`, if `X` or `Y` is compact, then so
is `Z`. -/
theorem isCompactSpace_fiberComponentSpace {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) (hf : IsPerfectMapping f) (hXY : IsCompactSpace X ∨ IsCompactSpace Y) :
    IsCompactSpace (FiberComponentSpace f) := by
  unfold IsCompactSpace
  refine ⟨t2Space_fiberComponentSpace f hf, ?_⟩
  rcases hXY with hX | hY
  · have : CompactSpace X := hX.2
    have hu : IsCompact (fiberComponentMap f '' univ) := isCompact_univ.image (continuous_qmk_I6_2_D_observe_Z_shared_properties f)
    rw [Set.image_univ_of_surjective (surj_fiberComponentMap f)] at hu
    exact isCompact_univ_iff.1 hu
  · have hfac := isPerfectMapping_fiberComponentFactor f hf
    have : CompactSpace Y := hY.2
    have hu : IsCompact (fiberComponentFactor f ⁻¹' univ) :=
      (isPerfectMapping_iff_isProperMap.1 hfac).2.isCompact_preimage isCompact_univ
    rw [Set.preimage_univ] at hu
    exact isCompact_univ_iff.1 hu

/-- Engelking 6.2.D.observe-Z-shared-properties. For a perfect mapping `f : X → Y`, if `X` or `Y` is locally compact,
then so is `Z`. -/
theorem isLocallyCompactSpace_fiberComponentSpace {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) (hf : IsPerfectMapping f) (hXY : IsLocallyCompactSpace X ∨ IsLocallyCompactSpace Y) :
    IsLocallyCompactSpace (FiberComponentSpace f) := by
  rcases hXY with hX | hY
  · exact isLocallyCompactSpace_isInvariantOf_perfectMapping X (FiberComponentSpace f) (fiberComponentMap f)
      (isPerfectMapping_qmk hf) (isPerfectMapping_qmk hf).continuous (surj_fiberComponentMap f) hX
  · exact isLocallyCompactSpace_of_perfect_base (isPerfectMapping_fiberComponentFactor f hf) hY

/-- Engelking 6.2.D.observe-Z-shared-properties. For a perfect mapping `f : X → Y`, if `X` or `Y` is paracompact,
then so is `Z`. -/
theorem isParacompact_fiberComponentSpace {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) (hf : IsPerfectMapping f) (hXY : IsParacompact X ∨ IsParacompact Y) :
    IsParacompact (FiberComponentSpace f) := by
  rcases hXY with hX | hY
  · exact isParacompact_of_isClosedMapping_surjective hX (fiberComponentMap f) (isPerfectMapping_qmk hf).2.1
      (surj_fiberComponentMap f)
  · have hfac := isPerfectMapping_fiberComponentFactor f hf
    exact isParacompact_iff.2 ⟨t2Space_fiberComponentSpace f hf,
      paracompactSpace_of_perfect_base hfac.continuous hfac.2.1 hfac.2.2 (isParacompact_iff.1 hY).2⟩

/-- Engelking 6.2.D.observe-Z-shared-properties. For a perfect mapping `f : X → Y` with `X` metrizable, the space `Z`
is metrizable. -/
theorem isMetrizable_fiberComponentSpace {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) (hf : IsPerfectMapping f) (hX : IsMetrizable X) :
    IsMetrizable (FiberComponentSpace f) :=
  isMetrizable_of_isPerfectMapping (fiberComponentMap f) (isPerfectMapping_qmk hf)
    (surj_fiberComponentMap f) hX

end Engelking

end I6_2_D_observe_Z_shared_properties

section I6_2_D_quotient_not_preserved

open Set Topology
namespace Engelking

universe u

/-! ### Auxiliary facts

The strategy: the closed subspace `C` of the Cantor cube mapping onto the unit interval `I` (Engelking
3.2.2) is compact and zero-dimensional. A continuous surjection from a compact space onto a Hausdorff
space is closed, hence a quotient mapping. The unit interval is connected, so it is neither
hereditarily disconnected, nor zero-dimensional, nor strongly zero-dimensional. -/

private local instance finite_twoPoint : Finite TwoPoint := inferInstanceAs (Finite Bool)

/-- The Cantor cube `D^ℵ₀` is zero-dimensional: products of clopen bases of the two-point factors. -/
private theorem isZeroDimensional_cantorCube_aux :
    IsZeroDimensional (CantorCube.{u} Cardinal.aleph0.{u}) := by
  refine isZeroDimensional_iff.2 ⟨⟨fun _ => (false : TwoPoint)⟩, inferInstance, ?_⟩
  refine ZeroDimensionalSpace.of_isTopologicalBasis ?_
    (isTopologicalBasis_pi (T := fun _ : (Cardinal.aleph0.{u}).out => {C : Set TwoPoint | IsClopen C})
      (fun _ => zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.1 inferInstance))
  rintro S ⟨U, F, hU, rfl⟩
  have hU' : ∀ a ∈ F, IsClopen (U a) := fun a ha => hU a ha
  exact ⟨isClosed_set_pi fun a ha => (hU' a (Finset.mem_coe.1 ha)).isClosed,
    isOpen_set_pi F.finite_toSet fun a ha => (hU' a (Finset.mem_coe.1 ha)).isOpen⟩

/-- An infinite `T₁` space has weight at least `ℵ₀`: a finite base would separate points by finitely
many sets, so the space would be finite. -/
private theorem aleph0_le_weight_aux (Z : Type u) [TopologicalSpace Z] [T1Space Z] [Infinite Z] :
    Cardinal.aleph0 ≤ weight Z := by
  by_contra hlt
  replace hlt := not_le.1 hlt
  obtain ⟨B, hB, hcard⟩ := exists_isBase_mk_eq_weight (X := Z)
  rw [← hcard] at hlt
  have hfin : B.Finite := Cardinal.lt_aleph0_iff_set_finite.1 hlt
  have : Finite B := hfin.to_subtype
  have hTB := isBase_iff_isTopologicalBasis.1 hB
  let φ : Z → Set B := fun z => {V : B | z ∈ (V : Set Z)}
  have hinj : Function.Injective φ := by
    intro z w hzw
    by_contra hne
    obtain ⟨V, hV, hzV, hVsub⟩ := hTB.exists_subset_of_mem_open
      (show z ∈ ({w}ᶜ : Set Z) from fun h => hne h) isClosed_singleton.isOpen_compl
    have h1 : (⟨V, hV⟩ : B) ∈ φ z := hzV
    rw [hzw] at h1
    have h2 : w ∈ V := h1
    exact hVsub h2 (Set.mem_singleton w)
  have : Finite Z := Finite.of_injective φ hinj
  exact not_finite Z

/-- The unit interval placed in the universe `u`, of weight `ℵ₀`. -/
private theorem weight_ulift_unitInterval :
    weight (ULift.{u} unitInterval) = Cardinal.aleph0.{u} := by
  apply le_antisymm
  · exact (secondCountable_iff.2 inferInstance : SecondCountable (ULift.{u} unitInterval))
  · have : Infinite unitInterval := (Set.Icc_infinite (zero_lt_one' ℝ)).to_subtype
    exact aleph0_le_weight_aux (ULift.{u} unitInterval)

/-- Engelking 3.2.2 applied to the unit interval: a closed subspace of the Cantor cube maps onto it. -/
private theorem exists_cantor_onto_unitInterval :
    ∃ (C : Set (CantorCube.{u} Cardinal.aleph0.{u})) (f : C → ULift.{u} unitInterval),
      IsClosed C ∧ Continuous f ∧ Function.Surjective f := by
  obtain ⟨C, hC, f, hf, hs⟩ := isContinuousImage_closed_subspace_cantorCube
    (ULift.{u} unitInterval) ⟨inferInstance, inferInstance⟩ Cardinal.aleph0.{u} le_rfl
    weight_ulift_unitInterval
  exact ⟨C, f, hC, hf, hs⟩

/-- A continuous surjection from a compact space onto a Hausdorff space is a quotient mapping. -/
private theorem isQuotientMapping_of_compact {X : Type u} [TopologicalSpace X] [CompactSpace X]
    {Y : Type u} [TopologicalSpace Y] [T2Space Y] {f : X → Y} (hf : Continuous f)
    (hs : Function.Surjective f) : IsQuotientMapping f :=
  isQuotientMapping_iff.2 ⟨hf, IsClosedMap.isQuotientMap hf.isClosedMap hf hs⟩

/-- A compact Hausdorff zero-dimensional space is strongly zero-dimensional: a finite open cover is
refined by finitely many clopen sets, which we disjointify along a fixed enumeration. -/
private theorem isStronglyZeroDimensional_of_compact {X : Type u} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] (hX : IsZeroDimensional X) : IsStronglyZeroDimensional X := by
  classical
  obtain ⟨hne, ht1, hZ⟩ := isZeroDimensional_iff.1 hX
  have := hZ
  have hBas : TopologicalSpace.IsTopologicalBasis {s : Set X | IsClopen s} := isTopologicalBasis_isClopen
  refine ⟨hne, ⟨ht1, fun x F hF hx => ?_⟩, ?_⟩
  · obtain ⟨f, hf0, hf1, hf01⟩ := exists_continuous_zero_one_of_isClosed
      (isClosed_singleton (x := x)) hF (Set.disjoint_singleton_left.2 hx)
    refine ⟨fun y => ⟨f y, hf01 y⟩, Continuous.subtype_mk f.continuous _, ?_, ?_⟩
    · exact Subtype.ext (by simpa using hf0 (Set.mem_singleton x))
    · intro y hy
      exact Subtype.ext (by simpa using hf1 hy)
  · intro k U hU
    obtain ⟨hcov, hfo⟩ := hU
    have hcov' : ⋃ s, U s = univ := hcov
    have hUo : ∀ s, IsOpen (U s) := by
      intro s
      obtain ⟨g, hg, hgU⟩ := hfo s
      have hcl : IsClosed (U s)ᶜ := by
        rw [hgU]
        exact isClosed_singleton.preimage hg
      exact isClosed_compl_iff.1 hcl
    have hloc : ∀ x : X, ∃ s : Fin k, ∃ W : Set X, IsClopen W ∧ x ∈ W ∧ W ⊆ U s := by
      intro x
      obtain ⟨s, hs⟩ := mem_iUnion.1 (show x ∈ ⋃ s, U s by rw [hcov']; exact mem_univ x)
      obtain ⟨W, hW, hxW, hWU⟩ := hBas.exists_subset_of_mem_open hs (hUo s)
      exact ⟨s, W, hW, hxW, hWU⟩
    choose s W hWc hxW hWU using hloc
    obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover W (fun x => (hWc x).isOpen)
      (fun x _ => mem_iUnion.2 ⟨x, hxW x⟩)
    let e := t.equivFin
    let idx : Fin t.card → X := fun j => ((e.symm j : t) : X)
    let L : Fin t.card → Set X := fun j => W (idx j)
    have hLc : ∀ j, IsClopen (L j) := fun j => hWc _
    have hLcov : ∀ x, ∃ j, x ∈ L j := by
      intro x
      have hx : x ∈ ⋃ i ∈ t, W i := ht (mem_univ x)
      obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 hx
      refine ⟨e ⟨i, hi⟩, ?_⟩
      have hidx : idx (e ⟨i, hi⟩) = i := by simp [idx]
      show x ∈ W (idx (e ⟨i, hi⟩))
      rw [hidx]
      exact hxi
    let D : Fin t.card → Set X := fun j =>
      L j ∩ ⋂ i ∈ Finset.univ.filter (fun i : Fin t.card => i < j), (L i)ᶜ
    have hmemD : ∀ j x, x ∈ D j ↔ x ∈ L j ∧ ∀ i : Fin t.card, i < j → x ∉ L i := by
      intro j x
      simp [D]
    have hDo : ∀ j, IsOpen (D j) := fun j =>
      (hLc j).isOpen.inter (isOpen_biInter_finset fun i _ => (hLc i).compl.isOpen)
    have hDcov : ∀ x, ∃ j, x ∈ D j := by
      intro x
      obtain ⟨j0, hj0⟩ := hLcov x
      have hS : (Finset.univ.filter (fun j : Fin t.card => x ∈ L j)).Nonempty :=
        ⟨j0, by simp [hj0]⟩
      refine ⟨(Finset.univ.filter (fun j : Fin t.card => x ∈ L j)).min' hS, ?_⟩
      rw [hmemD]
      refine ⟨?_, fun i hi hxi => ?_⟩
      · have hm := Finset.min'_mem _ hS
        exact (Finset.mem_filter.1 hm).2
      · have hmem : i ∈ Finset.univ.filter (fun j : Fin t.card => x ∈ L j) := by
          simp [hxi]
        exact absurd (Finset.min'_le _ i hmem) (not_le.2 hi)
    have hDdisj : ∀ i j : Fin t.card, i ≠ j → D i ∩ D j = ∅ := by
      intro i j hij
      rw [Set.eq_empty_iff_forall_notMem]
      rintro x ⟨hxi, hxj⟩
      rcases lt_or_gt_of_ne hij with h | h
      · exact ((hmemD j x).1 hxj).2 i h ((hmemD i x).1 hxi).1
      · exact ((hmemD i x).1 hxi).2 j h ((hmemD j x).1 hxj).1
    refine ⟨t.card, D, ⟨eq_univ_of_forall fun x => mem_iUnion.2 (hDcov x), hDo⟩, ?_, hDdisj⟩
    intro j
    exact ⟨s (idx j), fun x hx => hWU (idx j) ((hmemD j x).1 hx).1⟩

/-- The unit interval placed in the universe `u` is connected, being a continuous image of `I`. -/
private local instance connectedSpace_ulift_unitInterval :
    ConnectedSpace (ULift.{u} unitInterval) :=
  Function.Surjective.connectedSpace Homeomorph.ulift.symm.surjective
    Homeomorph.ulift.symm.continuous

/-- The unit interval (as `ULift`) is not hereditarily disconnected: it is connected and nontrivial. -/
private theorem not_totallyDisconnectedSpace_ulift :
    ¬ TotallyDisconnectedSpace (ULift.{u} unitInterval) := by
  intro h
  have hsub := hereditarilyDisconnected_iff.1 h univ isPreconnected_univ
  have h01 := hsub (mem_univ (ULift.up (0 : unitInterval))) (mem_univ (ULift.up (1 : unitInterval)))
  have := congrArg (fun y : ULift.{u} unitInterval => ((y.down : unitInterval) : ℝ)) h01
  norm_num at this

/-- The unit interval (as `ULift`) is not zero-dimensional: a clopen basic set around `0` inside
`[0, 1/2)` would be the whole connected space. -/
private theorem not_isZeroDimensional_ulift : ¬ IsZeroDimensional (ULift.{u} unitInterval) := by
  rintro ⟨-, -, B, hB, hcl⟩
  have hTB := isBase_iff_isTopologicalBasis.1 hB
  have hU : IsOpen {y : ULift.{u} unitInterval | ((y.down : unitInterval) : ℝ) < 1 / 2} :=
    isOpen_lt (continuous_subtypeVal.comp Homeomorph.ulift.continuous) continuous_const
  have h0 : ULift.up (0 : unitInterval) ∈
      {y : ULift.{u} unitInterval | ((y.down : unitInterval) : ℝ) < 1 / 2} := by
    show ((0 : unitInterval) : ℝ) < 1 / 2
    norm_num
  obtain ⟨V, hV, hxV, hVU⟩ := hTB.exists_subset_of_mem_open h0 hU
  have hVu : V = univ := (hcl V hV).eq_univ ⟨_, hxV⟩
  have h1 : ULift.up (1 : unitInterval) ∈ V := by
    rw [hVu]
    exact mem_univ _
  have := hVU h1
  norm_num [Set.mem_ofPred_eq] at this

/-- The unit interval (as `ULift`) is not strongly zero-dimensional: the cover by `{φ < 2/3}` and
`{1/3 < φ}` has no disjoint open refinement, since a disjoint open cover of a connected space has a
member that is the whole space. -/
private theorem not_isStronglyZeroDimensional_ulift :
    ¬ IsStronglyZeroDimensional (ULift.{u} unitInterval) := by
  rintro ⟨-, -, href⟩
  let φ : ULift.{u} unitInterval → ℝ := fun y => ((y.down : unitInterval) : ℝ)
  have hφ : Continuous φ := continuous_subtypeVal.comp Homeomorph.ulift.continuous
  let A : Fin 2 → Set (ULift.{u} unitInterval) :=
    ![{y | φ y < 2 / 3}, {y | 1 / 3 < φ y}]
  have hA0 : IsFunctionallyOpen (A 0) := by
    refine isFunctionallyClosed_iff_exists_real.2 ⟨fun y => max 0 (2 / 3 - φ y), ?_, ?_⟩
    · exact continuous_const.max (continuous_const.sub hφ)
    · ext y
      simp only [A, Matrix.cons_val_zero, mem_compl_iff, mem_ofPred_eq, mem_preimage,
        mem_singleton_iff]
      constructor
      · intro h
        exact max_eq_left (by linarith [not_lt.1 h])
      · intro h hlt
        have := le_max_right (0 : ℝ) (2 / 3 - φ y)
        linarith
  have hA1 : IsFunctionallyOpen (A 1) := by
    refine isFunctionallyClosed_iff_exists_real.2 ⟨fun y => max 0 (φ y - 1 / 3), ?_, ?_⟩
    · exact continuous_const.max (hφ.sub continuous_const)
    · ext y
      simp only [A, Matrix.cons_val_one, Matrix.cons_val_zero, mem_compl_iff, mem_ofPred_eq,
        mem_preimage, mem_singleton_iff]
      constructor
      · intro h
        exact max_eq_left (by linarith [not_lt.1 h])
      · intro h hlt
        have := le_max_right (0 : ℝ) (φ y - 1 / 3)
        linarith
  have hcov : ⋃ s, A s = univ := by
    refine eq_univ_of_forall fun y => mem_iUnion.2 ?_
    by_cases hy : φ y < 2 / 3
    · exact ⟨0, show φ y < 2 / 3 from hy⟩
    · exact ⟨1, show 1 / 3 < φ y by linarith [not_lt.1 hy]⟩
  have hfo : ∀ s : Fin 2, IsFunctionallyOpen (A s) := by
    intro s
    fin_cases s
    · exact hA0
    · exact hA1
  obtain ⟨m, V, ⟨hVcov, hVo⟩, hVref, hVdisj⟩ := href 2 A ⟨hcov, hfo⟩
  have hVcov' : ⋃ j, V j = univ := hVcov
  obtain ⟨j0, hj0⟩ := mem_iUnion.1
    (show ULift.up (0 : unitInterval) ∈ ⋃ j, V j by rw [hVcov']; exact mem_univ _)
  have hcompl : IsOpen (V j0)ᶜ := by
    have hEq : (V j0)ᶜ = ⋃ j, ⋃ (_ : j ≠ j0), V j := by
      ext x
      simp only [mem_compl_iff, mem_iUnion, exists_prop]
      constructor
      · intro hx
        have hx' : x ∈ ⋃ j, V j := by rw [hVcov']; exact mem_univ x
        obtain ⟨j, hj⟩ := mem_iUnion.1 hx'
        exact ⟨j, fun hjj => hx (hjj ▸ hj), hj⟩
      · rintro ⟨j, hjne, hxj⟩ hx
        exact Set.eq_empty_iff_forall_notMem.1 (hVdisj j j0 hjne) x ⟨hxj, hx⟩
    rw [hEq]
    exact isOpen_iUnion fun j => isOpen_iUnion fun _ => hVo j
  have hclosed : IsClosed (V j0) := isOpen_compl_iff.1 hcompl
  have hcl : IsClopen (V j0) := ⟨hclosed, hVo j0⟩
  have hall : V j0 = univ := hcl.eq_univ ⟨_, hj0⟩
  obtain ⟨s, hs⟩ := hVref j0
  have ha : ULift.up (0 : unitInterval) ∈ A s := hs (by rw [hall]; exact mem_univ _)
  have hb : ULift.up (1 : unitInterval) ∈ A s := hs (by rw [hall]; exact mem_univ _)
  fin_cases s
  · norm_num [A, φ] at hb
  · norm_num [A, φ] at ha

/-- A nonempty-surjectivity helper: the source of a surjection onto `ULift I` is nonempty. -/
private theorem nonempty_of_surj {C : Set (CantorCube.{u} Cardinal.aleph0.{u})}
    {f : C → ULift.{u} unitInterval} (hs : Function.Surjective f) : C.Nonempty := by
  obtain ⟨c, -⟩ := hs (ULift.up (0 : unitInterval))
  exact ⟨c.1, c.2⟩

/-- Engelking 6.2.D.quotient-not-preserved. Hereditary disconnectedness is not preserved by quotient
mappings: there are a hereditarily disconnected space `X`, a space `Y` and a quotient mapping
`f : X → Y` such that `Y` is not hereditarily disconnected. -/
theorem exists_quotient_not_totallyDisconnectedSpace :
    ∃ (X : Type u) (_ : TopologicalSpace X) (Y : Type u) (_ : TopologicalSpace Y) (f : X → Y),
      TotallyDisconnectedSpace X ∧ IsQuotientMapping f ∧ ¬ TotallyDisconnectedSpace Y := by
  obtain ⟨C, f, hC, hf, hs⟩ := exists_cantor_onto_unitInterval
  have : CompactSpace C := isCompact_iff_compactSpace.1 hC.isCompact
  have hZ : IsZeroDimensional C :=
    isZeroDimensional_subtype_of_isZeroDimensional isZeroDimensional_cantorCube_aux C
      (nonempty_of_surj hs)
  exact ⟨C, inferInstance, ULift.{u} unitInterval, inferInstance, f,
    totallyDisconnectedSpace_of_isZeroDimensional hZ, isQuotientMapping_of_compact hf hs,
    not_totallyDisconnectedSpace_ulift⟩

/-- Engelking 6.2.D.quotient-not-preserved. Zero-dimensionality is not preserved by quotient
mappings: there are a zero-dimensional space `X`, a space `Y` and a quotient mapping `f : X → Y`
such that `Y` is not zero-dimensional. -/
theorem exists_quotient_not_isZeroDimensional :
    ∃ (X : Type u) (_ : TopologicalSpace X) (Y : Type u) (_ : TopologicalSpace Y) (f : X → Y),
      IsZeroDimensional X ∧ IsQuotientMapping f ∧ ¬ IsZeroDimensional Y := by
  obtain ⟨C, f, hC, hf, hs⟩ := exists_cantor_onto_unitInterval
  have : CompactSpace C := isCompact_iff_compactSpace.1 hC.isCompact
  have hZ : IsZeroDimensional C :=
    isZeroDimensional_subtype_of_isZeroDimensional isZeroDimensional_cantorCube_aux C
      (nonempty_of_surj hs)
  exact ⟨C, inferInstance, ULift.{u} unitInterval, inferInstance, f,
    hZ, isQuotientMapping_of_compact hf hs, not_isZeroDimensional_ulift⟩

/-- Engelking 6.2.D.quotient-not-preserved. Strong zero-dimensionality is not preserved by quotient
mappings: there are a strongly zero-dimensional space `X`, a space `Y` and a quotient mapping
`f : X → Y` such that `Y` is not strongly zero-dimensional. -/
theorem exists_quotient_not_isStronglyZeroDimensional :
    ∃ (X : Type u) (_ : TopologicalSpace X) (Y : Type u) (_ : TopologicalSpace Y) (f : X → Y),
      IsStronglyZeroDimensional X ∧ IsQuotientMapping f ∧ ¬ IsStronglyZeroDimensional Y := by
  obtain ⟨C, f, hC, hf, hs⟩ := exists_cantor_onto_unitInterval
  have : CompactSpace C := isCompact_iff_compactSpace.1 hC.isCompact
  have hZ : IsZeroDimensional C :=
    isZeroDimensional_subtype_of_isZeroDimensional isZeroDimensional_cantorCube_aux C
      (nonempty_of_surj hs)
  exact ⟨C, inferInstance, ULift.{u} unitInterval, inferInstance, f,
    isStronglyZeroDimensional_of_compact hZ, isQuotientMapping_of_compact hf hs,
    not_isStronglyZeroDimensional_ulift⟩

end Engelking

end I6_2_D_quotient_not_preserved
