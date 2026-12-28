/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman, Evgenii Pavlov
-/
module

import Mathlib.Topology.Algebra.Module.Cardinality
import Mathlib.Topology.Order.SuccPred
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.Spaces.DowVanMillEDDowker
public import TopologyByExample.Theorems.Consolidated.GeneralLayer015
public import TopologyByExample.Theorems.Consolidated.GeneralLayer020
public import TopologyByExample.Theorems.Consolidated.GeneralLayer021
public import TopologyByExample.Theorems.Consolidated.TreeLike
public import TopologyByExample.Theorems.Consolidated.UniformlyPathConnected
public import TopologyByExample.Theorems.SzentmiklossyFirstCountableLSpace
import TopologyByExample.Theorems.SparseTwin088
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer017
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer013
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer010
public import TopologyByExample.OpenProblems.Resolved.Helpers.IllanesContinuum
public import TopologyByExample.OpenProblems.Resolved.Helpers.JonesTContinuous
public import TopologyByExample.OpenProblems.Resolved.Helpers.OcaTrivial

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.PearlTopologyProceedings2`

Consolidated from 25 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: ArhangelskiiLSpacePointCountable.lean
section _Consolidated_001

/-!
# `L`-spaces with a point-countable base (TBE-OP-2130)

The statement of TBE-OP-2130 asserts a regular `T₁` hereditarily Lindelöf non-separable space with
a point-countable base. Szentmiklóssy's theorem
(`TopologyByExample.Szentmiklossy.separableSpace_of_pointCountable_base`) refutes it under
`MA(ℵ₁)`, which is certified by `TopologyByExample.Forcing.martinAxiomAleph1IndependentOfZFC`.

Conversely, the branch space of a binary Souslin tree
(`TopologyByExample.SuslinLine.BinarySouslinTree.Branch`) is such a space, so the statement holds
whenever a binary Souslin tree exists, certified by
`TopologyByExample.Forcing.binarySouslinTreeIndependentOfZFC`.

This is a formalization of a published result and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.ArhangelskiiLSpacePointCountable

/-- TBE-OP-2130, negated under `MA(ℵ₁)`: there is no regular hereditarily Lindelöf non-separable
space with a point-countable base. -/
theorem not_op2130 (hMA : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    ¬ PearlTopologyProceedings2.ArhangelskiiS16WeakChImpliesLSpacePointCountableBase := by
  rintro ⟨X, _, _, _, _, hns, B, hB, hpc⟩
  exact hns (Szentmiklossy.separableSpace_of_pointCountable_base hMA hB hpc)

/-- TBE-OP-2130 from a binary Souslin tree: its branch space is regular, `T₁`, hereditarily
Lindelöf, not separable and has a point-countable base. -/
theorem op2130_of_souslin (hT : SuslinLine.ExistsBinarySouslinTree) :
    PearlTopologyProceedings2.ArhangelskiiS16WeakChImpliesLSpacePointCountableBase := by
  obtain ⟨T⟩ := hT
  exact ⟨T.Branch, inferInstance, inferInstance, inferInstance, inferInstance,
    SuslinLine.BinarySouslinTree.not_separableSpace,
    _, SuslinLine.BinarySouslinTree.isTopologicalBasis_cone,
    SuslinLine.BinarySouslinTree.countable_cone_mem⟩

end TopologyByExample.OpenProblems.Solutions.ArhangelskiiLSpacePointCountable

end
end _Consolidated_001

-- Source: EgUniformBase/Basic.lean
section _Consolidated_002

/-!
# A metacompact non-normal Eberlein–Grothendieck space with a uniform base

This file answers two questions from the Arhangel'skii survey in Pearl (ed.), *Problems from
Topology Proceedings* (Topology Atlas, 2003), From §4.4, p. 129: "Is every EG-space having a
uniform basis metrizable? Are there metacompact nonparacompact EG-spaces?"

Let `D` be the discrete space with points `L a`, `R a` (`a : ℝ`) and `s`, and let `K` be its
one-point compactification, a compact Hausdorff space. The space `X` has points `l a`, `r b`
and `e a b` for `a ≠ b`, embedded in `C_p(K)` by sending `l a` to the indicator of `L a`,
`r b` to the indicator of `R b`, and `e a b` to the function equal to `1` at `L a` and `R b`,
to `|a - b|` at `s`, and to `0` elsewhere. In `X` every `e a b` is isolated, and the stars
`{l a} ∪ {e a b : |a - b| < ε}` (and their right-hand analogues) form local bases at the
points `l a` (and `r b`). The lefts and the rights are disjoint closed sets which cannot be
separated, since among uncountably many `a` two of them have stars of the same radius that
meet in an edge. So `X` is a Hausdorff space that is not normal, hence neither paracompact nor
metrizable. The stars with radii `1 / (n + 1)` together with the isolated points form a
uniform base, and choosing one star at each vertex gives point-finite refinements, so `X` is
metacompact.

The construction was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on
this problem, and checked by the agents and by Lean. Not claimed as new. Not checked by a
human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.EgUniformBase

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.PearlTopologyProceedings2

/-- The points of the discrete space whose one-point compactification is the compact space
of the construction. -/
inductive Coord : Type
  /-- The left coordinate attached to a real number. -/
  | L (a : ℝ)
  /-- The right coordinate attached to a real number. -/
  | R (b : ℝ)
  /-- The coordinate recording the length of an edge. -/
  | s

/-- `Coord` carries the discrete topology. -/
instance : TopologicalSpace Coord := ⊥

/-- `Coord` is discrete. -/
instance : DiscreteTopology Coord := ⟨rfl⟩

/-- The points of the space: left vertices, right vertices and edges between distinct reals. -/
inductive Pt : Type
  /-- The left vertex attached to a real number. -/
  | l (a : ℝ)
  /-- The right vertex attached to a real number. -/
  | r (b : ℝ)
  /-- The edge joining the left vertex `a` to the right vertex `b`. -/
  | e (a b : ℝ) (h : a ≠ b)

open Coord Pt

/-- The value of the function coding a point, at a coordinate of `D`. -/
noncomputable def coord : Pt → Coord → ℝ
  | l a, L a' => if a' = a then 1 else 0
  | l _, R _ => 0
  | l _, s => 0
  | r _, L _ => 0
  | r b, R b' => if b' = b then 1 else 0
  | r _, s => 0
  | e a _ _, L a' => if a' = a then 1 else 0
  | e _ b _, R b' => if b' = b then 1 else 0
  | e a b _, s => |a - b|

/-- The function on the one-point compactification coding a point (zero at infinity). -/
noncomputable def F (x : Pt) (k : OnePoint Coord) : ℝ := k.elim 0 (coord x)

/-- The coding function vanishes at the point at infinity. -/
@[simp] theorem F_infty (x : Pt) : F x OnePoint.infty = 0 := rfl

/-- At a point of `D` the coding function is given by `coord`. -/
@[simp] theorem F_coe (x : Pt) (c : Coord) : F x c = coord x c := rfl

/-- Each coding function is continuous on the one-point compactification. -/
theorem continuous_F (x : Pt) : Continuous (F x) := by
  rw [OnePoint.continuous_iff_from_discrete]
  refine tendsto_const_nhds.congr' ?_
  rw [EventuallyEq, eventually_cofinite]
  rcases x with a | b | ⟨a, b, h⟩
  · refine (toFinite {L a}).subset ?_
    rintro (c | c | _) hc <;> simp_all [coord]
  · refine (toFinite {R b}).subset ?_
    rintro (c | c | _) hc <;> simp_all [coord]
  · refine (toFinite {L a, R b, s}).subset ?_
    rintro (c | c | _) hc <;> simp_all [coord]

/-- The point of `C_p(K)` coding a point of `X`. -/
noncomputable def E (x : Pt) : CpSpace (OnePoint Coord) := ⟨F x, continuous_F x⟩

/-- The topology of `X` is induced by the coding into `K → ℝ`. -/
noncomputable instance : TopologicalSpace Pt := TopologicalSpace.induced F inferInstance

/-- Distinct points have distinct codes. -/
theorem F_injective : Injective F := by
  intro x y hxy
  have hc : ∀ c : Coord, coord x c = coord y c := fun c => congrFun hxy (c : OnePoint Coord)
  rcases x with a | b | ⟨a, b, h⟩ <;> rcases y with a' | b' | ⟨a', b', h'⟩
  all_goals first
    | (have h1 := hc (L a); have h2 := hc (R b'); simp_all [coord])
    | (have h1 := hc (L a'); have h2 := hc (R b); simp_all [coord])
    | (have h1 := hc (L a); simp_all [coord])
    | (have h1 := hc (R b); simp_all [coord])

/-- The coding into `K → ℝ` is an embedding. -/
theorem isEmbedding_F : IsEmbedding F := ⟨⟨rfl⟩, F_injective⟩

/-- The space is Hausdorff. -/
instance : T2Space Pt := isEmbedding_F.t2Space

/-- The coding into `C_p(K)` is an embedding. -/
theorem isEmbedding_E : IsEmbedding E := by
  have hval : Continuous (Subtype.val : CpSpace (OnePoint Coord) → OnePoint Coord → ℝ) :=
    continuous_subtypeVal
  have hE : Continuous E := continuous_induced_rng.2 continuous_induced_dom
  exact IsEmbedding.of_comp hE hval isEmbedding_F

/-- The space is an Eberlein–Grothendieck space. -/
theorem isEgSpace : IsEgSpace Pt :=
  ⟨OnePoint Coord, inferInstance, E, inferInstance, inferInstance, isEmbedding_E⟩

/-- Each evaluation at a point of `D` is continuous. -/
theorem continuous_coord (c : Coord) : Continuous fun x => coord x c :=
  have hF : Continuous F := continuous_induced_dom
  show Continuous fun x => F x c from (continuous_apply (c : OnePoint Coord)).comp hF

/-- The left star at `a` of radius `ε`: `l a` together with the edges `e a b`, `|a - b| < ε`. -/
def SL (a ε : ℝ) : Set Pt := {x | 1 / 2 < coord x (L a)} ∩ {x | coord x s < ε}

/-- The right star at `b` of radius `ε`: `r b` together with the edges `e a b`, `|a - b| < ε`. -/
def SR (b ε : ℝ) : Set Pt := {x | 1 / 2 < coord x (R b)} ∩ {x | coord x s < ε}

/-- Left stars are open. -/
theorem isOpen_SL (a ε : ℝ) : IsOpen (SL a ε) :=
  (isOpen_lt continuous_const (continuous_coord _)).inter
    (isOpen_lt (continuous_coord _) continuous_const)

/-- Right stars are open. -/
theorem isOpen_SR (b ε : ℝ) : IsOpen (SR b ε) :=
  (isOpen_lt continuous_const (continuous_coord _)).inter
    (isOpen_lt (continuous_coord _) continuous_const)

/-- Every edge is an isolated point. -/
theorem isOpen_singleton_e (a b : ℝ) (h : a ≠ b) : IsOpen ({e a b h} : Set Pt) := by
  have : ({e a b h} : Set Pt) = {x | 1 / 2 < coord x (L a)} ∩ {x | 1 / 2 < coord x (R b)} := by
    ext (a' | b' | ⟨a', b', h'⟩) <;> simp [coord]
    split_ifs <;> grind
  rw [this]
  exact (isOpen_lt continuous_const (continuous_coord _)).inter
    (isOpen_lt continuous_const (continuous_coord _))

/-- A left vertex lies in a left star exactly when it is its centre. -/
theorem mem_SL_l {a a' ε : ℝ} : l a' ∈ SL a ε ↔ a' = a ∧ 0 < ε := by
  simp only [SL, mem_inter_iff, mem_ofPred_eq, coord]; split_ifs <;> norm_num <;> grind

/-- No right vertex lies in a left star. -/
theorem r_notMem_SL {a b ε : ℝ} : r b ∉ SL a ε := by simp only [SL, one_div, coord, ne_eq,
    mem_inter_iff, mem_ofPred_eq, inv_neg'', not_and, not_lt, isEmpty_Prop, Nat.ofNat_nonneg,
    IsEmpty.forall_iff]

/-- An edge lies in a left star when it starts at the centre and is short enough. -/
theorem mem_SL_e {a a' b ε : ℝ} {h : a' ≠ b} : e a' b h ∈ SL a ε ↔ a' = a ∧ |a' - b| < ε := by
  simp only [SL, mem_inter_iff, mem_ofPred_eq, coord]; split_ifs <;> norm_num <;> grind

/-- A right vertex lies in a right star exactly when it is its centre. -/
theorem mem_SR_r {b b' ε : ℝ} : r b' ∈ SR b ε ↔ b' = b ∧ 0 < ε := by
  simp only [SR, mem_inter_iff, mem_ofPred_eq, coord]; split_ifs <;> norm_num <;> grind

/-- No left vertex lies in a right star. -/
theorem l_notMem_SR {a b ε : ℝ} : l a ∉ SR b ε := by simp only [SR, one_div, coord, ne_eq,
    mem_inter_iff, mem_ofPred_eq, inv_neg'', not_and, not_lt, isEmpty_Prop, Nat.ofNat_nonneg,
    IsEmpty.forall_iff]

/-- An edge lies in a right star when it ends at the centre and is short enough. -/
theorem mem_SR_e {a b b' ε : ℝ} {h : a ≠ b'} : e a b' h ∈ SR b ε ↔ b' = b ∧ |a - b'| < ε := by
  simp only [SR, mem_inter_iff, mem_ofPred_eq, coord]; split_ifs <;> norm_num <;> grind

/-- Left stars increase with the radius. -/
theorem SL_mono {a δ ε : ℝ} (h : δ ≤ ε) : SL a δ ⊆ SL a ε :=
  inter_subset_inter_right _ fun _ hx => lt_of_lt_of_le hx h

/-- Right stars increase with the radius. -/
theorem SR_mono {b δ ε : ℝ} (h : δ ≤ ε) : SR b δ ⊆ SR b ε :=
  inter_subset_inter_right _ fun _ hx => lt_of_lt_of_le hx h

/-- The left stars form a local base at each left vertex. -/
theorem exists_SL_subset {a : ℝ} {W : Set Pt} (hW : W ∈ 𝓝 (l a)) : ∃ ε > 0, SL a ε ⊆ W := by
  rw [nhds_induced, mem_comap] at hW
  obtain ⟨t, ht, htW⟩ := hW
  rw [nhds_pi, Filter.mem_pi] at ht
  obtain ⟨I, hI, u, hu, hIu⟩ := ht
  obtain ⟨δ, hδ, hδu⟩ := Metric.mem_nhds_iff.1 (hu (s : OnePoint Coord))
  set B : Set ℝ := (fun b : ℝ => ((R b : Coord) : OnePoint Coord)) ⁻¹' I
  have hB : B.Finite := hI.preimage fun x _ y _ hxy => by simpa only [OnePoint.some_eq_iff,
      R.injEq] using hxy
  obtain ⟨ε', hε', hball⟩ :=
    Metric.isOpen_iff.1 (hB.sdiff (t := {a})).isClosed.isOpen_compl a (by simp)
  refine ⟨min δ ε', lt_min hδ hε', ?_⟩
  rintro (a' | b' | ⟨a', b', h⟩) hx
  · obtain ⟨rfl, -⟩ := mem_SL_l.1 hx
    exact htW (hIu fun k _ => mem_of_mem_nhds (hu k))
  · exact absurd hx r_notMem_SL
  · obtain ⟨rfl, hab⟩ := mem_SL_e.1 hx
    refine htW (hIu fun k hk => ?_)
    cases k with
    | infty => exact mem_of_mem_nhds (hu OnePoint.infty)
    | coe c =>
    rcases c with c | c | _
    · have h1 : F (e a' b' h) (L c) = F (l a') (L c) := by simp only [F_coe, coord]
      rw [h1]
      exact mem_of_mem_nhds (hu _)
    · by_cases hc : c = b'
      · subst hc
        refine absurd (⟨hk, fun h' => h h'.symm⟩ : c ∈ B \ {a'}) (hball ?_)
        rw [Metric.mem_ball, Real.dist_eq, abs_sub_comm]
        exact lt_of_lt_of_le hab (min_le_right _ _)
      · have h1 : F (e a' b' h) (R c) = F (l a') (R c) := by simp only [F_coe, coord, hc,
          ↓reduceIte]
        rw [h1]
        exact mem_of_mem_nhds (hu _)
    · apply hδu
      simp only [F_coe, coord, Metric.mem_ball, Real.dist_eq, sub_zero, abs_abs]
      exact lt_of_lt_of_le hab (min_le_left _ _)

/-- The right stars form a local base at each right vertex. -/
theorem exists_SR_subset {b : ℝ} {W : Set Pt} (hW : W ∈ 𝓝 (r b)) : ∃ ε > 0, SR b ε ⊆ W := by
  rw [nhds_induced, mem_comap] at hW
  obtain ⟨t, ht, htW⟩ := hW
  rw [nhds_pi, Filter.mem_pi] at ht
  obtain ⟨I, hI, u, hu, hIu⟩ := ht
  obtain ⟨δ, hδ, hδu⟩ := Metric.mem_nhds_iff.1 (hu (s : OnePoint Coord))
  set A : Set ℝ := (fun a : ℝ => ((L a : Coord) : OnePoint Coord)) ⁻¹' I
  have hA : A.Finite := hI.preimage fun x _ y _ hxy => by simpa only [OnePoint.some_eq_iff,
      L.injEq] using hxy
  obtain ⟨ε', hε', hball⟩ :=
    Metric.isOpen_iff.1 (hA.sdiff (t := {b})).isClosed.isOpen_compl b (by simp)
  refine ⟨min δ ε', lt_min hδ hε', ?_⟩
  rintro (a' | b' | ⟨a', b', h⟩) hx
  · exact absurd hx l_notMem_SR
  · obtain ⟨rfl, -⟩ := mem_SR_r.1 hx
    exact htW (hIu fun k _ => mem_of_mem_nhds (hu k))
  · obtain ⟨rfl, hab⟩ := mem_SR_e.1 hx
    refine htW (hIu fun k hk => ?_)
    cases k with
    | infty => exact mem_of_mem_nhds (hu OnePoint.infty)
    | coe c =>
    rcases c with c | c | _
    · by_cases hc : c = a'
      · subst hc
        refine absurd (⟨hk, h⟩ : c ∈ A \ {b'}) (hball ?_)
        rw [Metric.mem_ball, Real.dist_eq]
        exact lt_of_lt_of_le hab (min_le_right _ _)
      · have h1 : F (e a' b' h) (L c) = F (r b') (L c) := by simp only [F_coe, coord, hc,
          ↓reduceIte]
        rw [h1]
        exact mem_of_mem_nhds (hu _)
    · have h1 : F (e a' b' h) (R c) = F (r b') (R c) := by simp only [F_coe, coord]
      rw [h1]
      exact mem_of_mem_nhds (hu _)
    · apply hδu
      simp only [F_coe, coord, Metric.mem_ball, Real.dist_eq, sub_zero, abs_abs]
      exact lt_of_lt_of_le hab (min_le_left _ _)

/-- The set of left vertices is closed. -/
theorem isClosed_lefts : IsClosed (range l) := by
  have : (range l)ᶜ = ⋃ b, {x | 1 / 2 < coord x (R b)} := by
    ext (a | b | ⟨a, b, h⟩)
    · simp only [mem_compl_iff, mem_range, l.injEq, exists_eq, not_true_eq_false, one_div, coord,
        ne_eq, mem_iUnion, mem_ofPred_eq, inv_neg'', exists_const, false_iff, not_lt,
        Nat.ofNat_nonneg]
    · simp only [mem_compl_iff, mem_range, reduceCtorEq, exists_false, not_false_eq_true,
        mem_iUnion, true_iff]
      exact ⟨b, by norm_num [coord]⟩
    · simp only [mem_compl_iff, mem_range, reduceCtorEq, exists_false, not_false_eq_true,
        mem_iUnion, true_iff]
      exact ⟨b, by norm_num [coord]⟩
  rw [← isOpen_compl_iff, this]
  exact isOpen_iUnion fun _ => isOpen_lt continuous_const (continuous_coord _)

/-- The set of right vertices is closed. -/
theorem isClosed_rights : IsClosed (range r) := by
  have : (range r)ᶜ = ⋃ a, {x | 1 / 2 < coord x (L a)} := by
    ext (a | b | ⟨a, b, h⟩)
    · simp only [mem_compl_iff, mem_range, reduceCtorEq, exists_false, not_false_eq_true,
        mem_iUnion, true_iff]
      exact ⟨a, by norm_num [coord]⟩
    · simp only [mem_compl_iff, mem_range, r.injEq, exists_eq, not_true_eq_false, one_div, coord,
        ne_eq, mem_iUnion, mem_ofPred_eq, inv_neg'', exists_const, false_iff, not_lt,
        Nat.ofNat_nonneg]
    · simp only [mem_compl_iff, mem_range, reduceCtorEq, exists_false, not_false_eq_true,
        mem_iUnion, true_iff]
      exact ⟨a, by norm_num [coord]⟩
  rw [← isOpen_compl_iff, this]
  exact isOpen_iUnion fun _ => isOpen_lt continuous_const (continuous_coord _)

/-- The space is not normal: the lefts and the rights cannot be separated. -/
theorem not_normalSpace : ¬ NormalSpace Pt := by
  intro hN
  have hdisj : Disjoint (range l) (range r) := by
    rw [Set.disjoint_left]
    rintro _ ⟨a, rfl⟩ ⟨b, hb⟩
    exact Pt.noConfusion hb
  obtain ⟨G, H, hG, hH, hlG, hrH, hGH⟩ := hN.normal _ _ isClosed_lefts isClosed_rights hdisj
  have hn : ∀ a, ∃ n : ℕ, SL a (1 / ((n : ℝ) + 1)) ⊆ G ∧ SR a (1 / ((n : ℝ) + 1)) ⊆ H := by
    intro a
    obtain ⟨ε, hε, h1⟩ := exists_SL_subset (hG.mem_nhds (hlG ⟨a, rfl⟩))
    obtain ⟨ε', hε', h2⟩ := exists_SR_subset (hH.mem_nhds (hrH ⟨a, rfl⟩))
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (lt_min hε hε')
    exact ⟨n, (SL_mono (hn.le.trans (min_le_left _ _))).trans h1,
      (SR_mono (hn.le.trans (min_le_right _ _))).trans h2⟩
  choose N hN using hn
  have hni : ¬ Injective fun a : ℝ => (N a, ⌊((N a : ℝ) + 1) * a⌋) := fun hinj =>
    not_countable_univ (α := ℝ) (countable_univ_iff.2 hinj.countable)
  simp only [Injective, Prod.mk.injEq, not_forall] at hni
  obtain ⟨a, b, ⟨hab, hfl⟩, hne⟩ := hni
  rw [hab] at hfl
  have hpos : (0 : ℝ) < (N b : ℝ) + 1 := by positivity
  have hlt := Int.abs_sub_lt_one_of_floor_eq_floor hfl
  rw [← mul_sub, abs_mul, abs_of_pos hpos] at hlt
  have key : |a - b| < 1 / ((N b : ℝ) + 1) := by
    rw [lt_div_iff₀ hpos]
    linarith
  have h1 : e a b hne ∈ G := (hN a).1 (mem_SL_e.2 ⟨rfl, hab ▸ key⟩)
  have h2 : e a b hne ∈ H := (hN b).2 (mem_SR_e.2 ⟨rfl, key⟩)
  exact Set.disjoint_left.1 hGH h1 h2

/-- The space is not paracompact. -/
theorem not_paracompactSpace : ¬ ParacompactSpace Pt := fun _ =>
  not_normalSpace inferInstance

/-- The space is not metrizable. -/
theorem not_metrizableSpace : ¬ TopologicalSpace.MetrizableSpace Pt := fun _ =>
  not_normalSpace inferInstance

/-- The space is metacompact: one star inside a member of the cover at each vertex, together
with the isolated edges, is a point-finite open refinement. -/
theorem metacompactSpace : MetacompactSpace Pt := by
  refine ⟨fun U hUo hU => ?_⟩
  have hmem : ∀ x, ∃ u ∈ U, x ∈ u := fun x => by
    have : x ∈ ⋃₀ U := hU ▸ mem_univ x
    simpa only [mem_sUnion] using this
  have hL : ∀ a, ∃ ε > 0, ∃ u ∈ U, SL a ε ⊆ u := fun a => by
    obtain ⟨u, hu, hau⟩ := hmem (l a)
    obtain ⟨ε, hε, h⟩ := exists_SL_subset ((hUo u hu).mem_nhds hau)
    exact ⟨ε, hε, u, hu, h⟩
  have hR : ∀ b, ∃ ε > 0, ∃ u ∈ U, SR b ε ⊆ u := fun b => by
    obtain ⟨u, hu, hbu⟩ := hmem (r b)
    obtain ⟨ε, hε, h⟩ := exists_SR_subset ((hUo u hu).mem_nhds hbu)
    exact ⟨ε, hε, u, hu, h⟩
  choose εL hεL uL huL hsubL using hL
  choose εR hεR uR huR hsubR using hR
  let V : Set (Set Pt) := {v | (∃ a, v = SL a (εL a)) ∨ (∃ b, v = SR b (εR b)) ∨
    ∃ a b h, v = ({e a b h} : Set Pt)}
  refine ⟨V, ?_, ?_, ?_, ?_⟩
  · rintro v (⟨a, rfl⟩ | ⟨b, rfl⟩ | ⟨a, b, h, rfl⟩)
    exacts [isOpen_SL _ _, isOpen_SR _ _, isOpen_singleton_e a b h]
  · refine eq_univ_of_forall fun x => ?_
    rcases x with a | b | ⟨a, b, h⟩
    · exact ⟨_, Or.inl ⟨a, rfl⟩, mem_SL_l.2 ⟨rfl, hεL a⟩⟩
    · exact ⟨_, Or.inr (Or.inl ⟨b, rfl⟩), mem_SR_r.2 ⟨rfl, hεR b⟩⟩
    · exact ⟨_, Or.inr (Or.inr ⟨a, b, h, rfl⟩), rfl⟩
  · intro x
    have key : ∃ S : Set (Set Pt), S.Finite ∧ ∀ v ∈ V, x ∈ v → v ∈ S := by
      rcases x with a | b | ⟨a, b, h⟩
      · refine ⟨{SL a (εL a)}, toFinite _, ?_⟩
        rintro v (⟨a', rfl⟩ | ⟨b', rfl⟩ | ⟨a', b', h', rfl⟩) hx
        · obtain ⟨rfl, -⟩ := mem_SL_l.1 hx
          exact rfl
        · exact absurd hx l_notMem_SR
        · simp only [mem_singleton_iff, reduceCtorEq] at hx
      · refine ⟨{SR b (εR b)}, toFinite _, ?_⟩
        rintro v (⟨a', rfl⟩ | ⟨b', rfl⟩ | ⟨a', b', h', rfl⟩) hx
        · exact absurd hx r_notMem_SL
        · obtain ⟨rfl, -⟩ := mem_SR_r.1 hx
          exact rfl
        · simp only [mem_singleton_iff, reduceCtorEq] at hx
      · refine ⟨{SL a (εL a), SR b (εR b), ({e a b h} : Set Pt)}, toFinite _, ?_⟩
        rintro v (⟨a', rfl⟩ | ⟨b', rfl⟩ | ⟨a', b', h', rfl⟩) hx
        · obtain ⟨rfl, -⟩ := mem_SL_e.1 hx
          exact Or.inl rfl
        · obtain ⟨rfl, -⟩ := mem_SR_e.1 hx
          exact Or.inr (Or.inl rfl)
        · obtain ⟨rfl, rfl⟩ : a = a' ∧ b = b' := by simpa only [mem_singleton_iff, e.injEq] using hx
          exact Or.inr (Or.inr rfl)
    obtain ⟨S, hS, hSV⟩ := key
    refine (hS.preimage Subtype.val_injective.injOn).subset ?_
    rintro ⟨v, hv⟩ hx
    exact hSV v hv hx
  · rintro v (⟨a, rfl⟩ | ⟨b, rfl⟩ | ⟨a, b, h, rfl⟩)
    · exact ⟨uL a, huL a, hsubL a⟩
    · exact ⟨uR b, huR b, hsubR b⟩
    · obtain ⟨u, hu, hx⟩ := hmem (e a b h)
      exact ⟨u, hu, singleton_subset_iff.2 hx⟩

/-- The base of stars of radii `1 / (n + 1)` and isolated edges. -/
def base : Set (Set Pt) :=
  {v | (∃ a, ∃ n : ℕ, v = SL a (1 / ((n : ℝ) + 1))) ∨
    (∃ b, ∃ n : ℕ, v = SR b (1 / ((n : ℝ) + 1))) ∨ ∃ a b h, v = ({e a b h} : Set Pt)}

/-- Only finitely many of the radii `1 / (n + 1)` are at least a given `ε > 0`. -/
theorem finite_not_lt {ε : ℝ} (hε : 0 < ε) : {n : ℕ | ¬ 1 / ((n : ℝ) + 1) < ε}.Finite := by
  have := tendsto_one_div_add_atTop_nhds_zero_nat.eventually (Iio_mem_nhds hε)
  rwa [← Nat.cofinite_eq_atTop, eventually_cofinite] at this

/-- The stars of radii `1 / (n + 1)` and the isolated edges form a base. -/
theorem isTopologicalBasis_base : TopologicalSpace.IsTopologicalBasis base := by
  refine TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · rintro v (⟨a, n, rfl⟩ | ⟨b, n, rfl⟩ | ⟨a, b, h, rfl⟩)
    exacts [isOpen_SL _ _, isOpen_SR _ _, isOpen_singleton_e a b h]
  · rintro (a | b | ⟨a, b, h⟩) W hx hW
    · obtain ⟨ε, hε, hεW⟩ := exists_SL_subset (hW.mem_nhds hx)
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
      exact ⟨_, Or.inl ⟨a, n, rfl⟩, mem_SL_l.2 ⟨rfl, by positivity⟩,
        (SL_mono hn.le).trans hεW⟩
    · obtain ⟨ε, hε, hεW⟩ := exists_SR_subset (hW.mem_nhds hx)
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
      exact ⟨_, Or.inr (Or.inl ⟨b, n, rfl⟩), mem_SR_r.2 ⟨rfl, by positivity⟩,
        (SR_mono hn.le).trans hεW⟩
    · exact ⟨_, Or.inr (Or.inr ⟨a, b, h, rfl⟩), rfl, singleton_subset_iff.2 hx⟩

/-- The space has a uniform base. -/
theorem hasUniformBase : HasUniformBase Pt := by
  refine ⟨base, isTopologicalBasis_base, ?_⟩
  rintro (a | b | ⟨a, b, h⟩) W hW hx
  · obtain ⟨ε, hε, hεW⟩ := exists_SL_subset (hW.mem_nhds hx)
    refine ((finite_not_lt hε).image fun n : ℕ => SL a (1 / ((n : ℝ) + 1))).subset ?_
    rintro v ⟨⟨a', n, rfl⟩ | ⟨b', n, rfl⟩ | ⟨a', b', h', rfl⟩, hxv, hvW⟩
    · obtain ⟨rfl, -⟩ := mem_SL_l.1 hxv
      exact ⟨n, fun hn => hvW ((SL_mono hn.le).trans hεW), rfl⟩
    · exact absurd hxv l_notMem_SR
    · simp only [mem_singleton_iff, reduceCtorEq] at hxv
  · obtain ⟨ε, hε, hεW⟩ := exists_SR_subset (hW.mem_nhds hx)
    refine ((finite_not_lt hε).image fun n : ℕ => SR b (1 / ((n : ℝ) + 1))).subset ?_
    rintro v ⟨⟨a', n, rfl⟩ | ⟨b', n, rfl⟩ | ⟨a', b', h', rfl⟩, hxv, hvW⟩
    · exact absurd hxv r_notMem_SL
    · obtain ⟨rfl, -⟩ := mem_SR_r.1 hxv
      exact ⟨n, fun hn => hvW ((SR_mono hn.le).trans hεW), rfl⟩
    · simp only [mem_singleton_iff, reduceCtorEq] at hxv
  · have hδ : 0 < |a - b| := abs_sub_pos.2 h
    refine ((((finite_singleton ({e a b h} : Set Pt)).union
      ((finite_not_lt hδ).image fun n : ℕ => SL a (1 / ((n : ℝ) + 1)))).union
      ((finite_not_lt hδ).image fun n : ℕ => SR b (1 / ((n : ℝ) + 1)))).subset ?_)
    rintro v ⟨⟨a', n, rfl⟩ | ⟨b', n, rfl⟩ | ⟨a', b', h', rfl⟩, hxv, -⟩
    · obtain ⟨rfl, hlt⟩ := mem_SL_e.1 hxv
      exact Or.inl (Or.inr ⟨n, not_lt.2 hlt.le, rfl⟩)
    · obtain ⟨rfl, hlt⟩ := mem_SR_e.1 hxv
      exact Or.inr ⟨n, not_lt.2 hlt.le, rfl⟩
    · obtain ⟨rfl, rfl⟩ : a = a' ∧ b = b' := by simpa only [mem_singleton_iff, e.injEq] using hxv
      exact Or.inl (Or.inl rfl)

end TopologyByExample.OpenProblems.Solutions.EgUniformBase

end
end _Consolidated_002

-- Source: TbeOp0265.lean
section _Consolidated_003

/-!
# TBE-OP-0265

The construction and proof are in `TopologyByExample.Spaces.DowVanMillEDDowker`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0265

open TopologyByExample.OpenProblems.PearlTopologyProceedings2

/-- **Dow–van Mill.** There is an extremally disconnected Dowker space. -/
theorem proved : RudinB2ExtremallyDisconnectedDowkerSpace :=
  exists_extremallyDisconnected_dowker RudinDowker.not_countablyParacompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp0265

end
end _Consolidated_003

-- Source: TbeOp1394.lean
section _Consolidated_004

/-!
# An uncountable product of noncompact ordinal spaces is a k-space

For Problem 1 from Chattanooga (1996), take continuum many copies of the open-ended
ordinal space of length `𝔠⁺`. At each product point, finite coordinate conditions give a
neighbourhood basis of size at most `𝔠`. Thus every closure point of a set is already
in the closure of at most `𝔠` of its points. In each coordinate these points are bounded,
so they lie together in a compact product of closed ordinal intervals.

Noble, *Products of uncountably many k-spaces*, Proc. Amer. Math. Soc. 31 (1972),
609–612, Example on p. 610, gave the regular ordinal of length `κ` to the power `κ`.
Here the ordinal has greater cofinality than the number of factors, so one compact box
suffices to contain all the points selected from the finite coordinate conditions.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1394

open Set Filter Topology Function Cardinal ClosedOrdinalCPlus
open scoped Cardinal

private noncomputable def slice (a t : CPlus) : Set CPlus := if t < a then Ioc t a else Iic a

private theorem slice_basis (a b : CPlus) (hab : a ≤ b) :
    (𝓝 a).HasBasis (fun _ : Iic b ↦ True) (fun t ↦ slice a t.val) := by
  classical
  refine ⟨fun V ↦ ⟨fun hV ↦ ?_, ?_⟩⟩
  · by_cases h : ∃ l, l < a
    · obtain ⟨l, hla, hl⟩ := (SuccOrder.hasBasis_nhds_Ioc_of_exists_lt h).mem_iff.mp hV
      exact ⟨⟨l, hla.le.trans hab⟩, trivial, by simpa only [slice, hla, ↓reduceIte] using hl⟩
    · refine ⟨⟨a, hab⟩, trivial, ?_⟩
      simp only [slice, lt_irrefl, ite_false]
      intro y hy
      have : y = a := (le_of_not_gt (fun hh ↦ h ⟨y, hh⟩)).antisymm hy |>.symm
      exact this ▸ mem_of_mem_nhds hV
  · rintro ⟨t, -, ht⟩
    apply mem_of_superset _ ht
    unfold slice
    split_ifs with h
    · exact (isOpen_Ioi.inter (SuccOrder.isOpen_Iic (a := a))).mem_nhds ⟨h, mem_Iic.mpr le_rfl⟩
    · exact (SuccOrder.isOpen_Iic (a := a)).mem_nhds (mem_Iic.mpr le_rfl)

private theorem closure_small {A : Set (ℝ → CPlus)} {x : ℝ → CPlus} (hx : x ∈ closure A) :
    ∃ B ⊆ A, #B ≤ 𝔠 ∧ x ∈ closure B := by
  classical
  obtain ⟨b, hb⟩ := CPlus.bddAbove_of_card_le_continuum
    ((Cardinal.mk_range_le (f := x)).trans_eq Cardinal.mk_real)
  have hxb (i : ℝ) : x i ≤ b := hb (mem_range_self i)
  let cell (s : Finset (ℝ × Iic b)) : Set (ℝ → CPlus) :=
    {y | ∀ p ∈ s, y p.1 ∈ slice (x p.1) p.2.val}
  have hcell (s : Finset (ℝ × Iic b)) : cell s ∈ 𝓝 x := by
    have h (p : ℝ × Iic b) : ∀ᶠ y : ℝ → CPlus in 𝓝 x, y p.1 ∈ slice (x p.1) p.2.val :=
      (continuous_apply p.1).continuousAt
        ((slice_basis _ b (hxb p.1)).mem_of_mem (i := p.2) trivial)
    exact (eventually_all_finset s).mpr fun p _ ↦ h p
  have href {V : Set (ℝ → CPlus)} (hV : V ∈ 𝓝 x) : ∃ s, cell s ⊆ V := by
    rw [nhds_pi] at hV
    obtain ⟨⟨I, f⟩, ⟨hI, -⟩, hsub⟩ :=
      (hasBasis_pi fun i ↦ slice_basis (x i) b (hxb i)).mem_iff.mp hV
    refine ⟨hI.toFinset.image (fun i ↦ (i, f i)), fun y hy ↦ hsub ?_⟩
    intro i hi
    exact hy (i, f i) (Finset.mem_image_of_mem _ (hI.mem_toFinset.mpr hi))
  choose pick hp using fun s ↦ (mem_closure_iff_nhds.mp hx (cell s) (hcell s))
  refine ⟨range pick, ?_, ?_, ?_⟩
  · rintro _ ⟨s, rfl⟩
    exact (hp s).2
  · refine Cardinal.mk_range_le.trans ?_
    simp only [Cardinal.mk_finset_of_infinite, Cardinal.mk_prod, Cardinal.mk_real, Cardinal.lift_id]
    exact (mul_le_mul_right (CPlus.card_Iic_le_continuum b) 𝔠).trans
      (Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le).le
  · apply mem_closure_iff_nhds.mpr
    intro V hV
    obtain ⟨s, hs⟩ := href hV
    exact ⟨pick s, hs (hp s).1, mem_range_self s⟩

/-- Continuum many copies of the ordinal space of length `𝔠⁺` witness the Chattanooga question. -/
theorem proved :
    PearlTopologyProceedings2.Chattanooga1UncountableNoncompactTychonoffProductKSpace := by
  classical
  refine ⟨ℝ, fun _ ↦ CPlus, fun _ ↦ inferInstance, not_countable,
    fun _ ↦ ⟨inferInstance, CPlus.not_compactSpace⟩, ?_⟩
  intro A hA
  apply isClosed_of_closure_subset
  intro x hx
  obtain ⟨B, hBA, hBc, hxB⟩ := closure_small hx
  have hbound (i : ℝ) : BddAbove ((fun y : ℝ → CPlus ↦ y i) '' B) :=
    CPlus.bddAbove_of_card_le_continuum (Cardinal.mk_image_le.trans hBc)
  choose b hb using hbound
  let K := univ.pi (fun i ↦ Iic (b i))
  have hK : IsCompact K := isCompact_univ_pi fun i ↦ by
    rw [← Icc_bot]; exact isCompact_Icc
  have hBK : B ⊆ K := fun y hy i _ ↦ hb i ⟨y, hy, rfl⟩
  have hclosed := hK.isClosed.isClosedEmbedding_subtypeVal.isClosed_iff_image_isClosed.mp
    (hA K hK)
  have hcl : closure B ⊆ Subtype.val '' ((Subtype.val : K → _) ⁻¹' A) :=
    hclosed.closure_subset_iff.mpr fun y hy ↦ ⟨⟨y, hBK hy⟩, hBA hy, rfl⟩
  obtain ⟨y, hy, rfl⟩ := hcl hxB
  exact hy

end TopologyByExample.OpenProblems.Solutions.TbeOp1394

end
end _Consolidated_004

-- Source: TbeOp1651.lean
section _Consolidated_005

/-!
# Resolution of TBE-OP-1651

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Topology Set Filter Function TopologicalSpace

noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1651

instance : Fact (0 < (1 : ℝ)) := ⟨one_pos⟩

abbrev T := AddCircle (1 : ℝ)
abbrev Y := (ℕ → T) × ℝ

/-- The one-parameter "solenoid" line `l(t)_n = t / 2^n mod 1`. -/
def l (t : ℝ) : ℕ → T := fun n => ((t / 2 ^ n : ℝ) : T)

def E (t : ℝ) : Y := (l t, Real.exp (-t))

def R : Set Y := E '' Ici 0

def Xs : Set Y := closure R

def shift (a : ℕ → T) : ℕ → T := fun n => a (n + 1)

def μY (p q : Y) : Y := (shift (p.1 + q.1), Real.sqrt (p.2 * q.2))

lemma continuous_coeT : Continuous (fun x : ℝ => (x : T)) := AddCircle.continuous_mk' 1

lemma continuous_l : Continuous l :=
  continuous_pi fun _ => continuous_coeT.comp (continuous_id.div_const _)

lemma continuous_E : Continuous E :=
  continuous_l.prodMk (Real.continuous_exp.comp continuous_neg)

lemma continuous_shift : Continuous shift :=
  continuous_pi fun n => continuous_apply (n + 1)

lemma continuous_μY : Continuous (uncurry μY) := by
  unfold μY
  refine Continuous.prodMk ?_ ?_
  · exact continuous_shift.comp ((continuous_fst.fst).add (continuous_snd.fst))
  · exact Real.continuous_sqrt.comp ((continuous_fst.snd).mul (continuous_snd.snd))

lemma μY_E (t u : ℝ) : μY (E t) (E u) = E ((t + u) / 2) := by
  unfold μY E
  ext n
  · simp only [shift, l, Pi.add_apply]
    rw [← AddCircle.coe_add]
    congr 1
    rw [pow_succ]
    field_simp
  · change Real.sqrt (Real.exp (-t) * Real.exp (-u)) = Real.exp (-((t + u) / 2))
    have h : Real.exp (-t) * Real.exp (-u) =
        Real.exp (-((t + u) / 2)) * Real.exp (-((t + u) / 2)) := by
      rw [← Real.exp_add, ← Real.exp_add]; congr 1; ring
    rw [h, Real.sqrt_mul_self (Real.exp_pos _).le]

lemma closure_R_subset : closure R ⊆ univ ×ˢ Icc (0 : ℝ) 1 := by
  apply closure_minimal _ (isClosed_univ.prod isClosed_Icc)
  rintro _ ⟨t, ht, rfl⟩
  refine ⟨trivial, (Real.exp_pos _).le, ?_⟩
  exact Real.exp_le_one_iff.mpr (by simpa only [Left.neg_nonpos_iff, mem_Ici] using ht)

lemma isCompact_Xs : IsCompact Xs :=
  (isCompact_univ.prod isCompact_Icc).of_isClosed_subset isClosed_closure closure_R_subset

lemma isConnected_R : IsConnected R :=
  isConnected_Ici.image E continuous_E.continuousOn

/-- Points of the closure with positive height lie on the ray. -/
lemma mem_R_of_pos {x : Y} (hx : x ∈ closure R) (hpos : x.2 ≠ 0) : x ∈ R := by
  have h0 : 0 ≤ x.2 := (closure_R_subset hx).2.1
  have hc : 0 < x.2 := lt_of_le_of_ne h0 (Ne.symm hpos)
  set T0 : ℝ := -Real.log (x.2 / 2)
  have hT0 : Real.exp (-T0) = x.2 / 2 := by
    simp only [T0, neg_neg]; exact Real.exp_log (by positivity)
  have hsub : R ⊆ E '' Icc 0 T0 ∪ {p : Y | p.2 ≤ Real.exp (-T0)} := by
    rintro _ ⟨t, ht, rfl⟩
    by_cases htT : t ≤ T0
    · exact Or.inl ⟨t, ⟨ht, htT⟩, rfl⟩
    · right
      change Real.exp (-t) ≤ Real.exp (-T0)
      exact Real.exp_le_exp.mpr (by linarith)
  have hcl : IsClosed (E '' Icc 0 T0 ∪ {p : Y | p.2 ≤ Real.exp (-T0)}) :=
    ((isCompact_Icc.image continuous_E).isClosed).union
      (isClosed_le continuous_snd continuous_const)
  rcases closure_minimal hsub hcl hx with h | h
  · exact ⟨_, h.choose_spec.1.1, h.choose_spec.2⟩
  · exfalso
    have : x.2 ≤ x.2 / 2 := hT0 ▸ h
    linarith

abbrev X := ↥Xs

def e (t : ↥(Ici (0 : ℝ))) : X := ⟨E t.val, subset_closure ⟨t.val, t.property, rfl⟩⟩

lemma continuous_e : Continuous e :=
  (continuous_E.comp continuous_subtypeVal).subtype_mk _

lemma isEmbedding_e : IsEmbedding e := by
  have hg : Continuous (fun x : X => -x.val.2) := (continuous_snd.comp continuous_subtypeVal).neg
  have hcomp : IsEmbedding ((fun x : X => -x.val.2) ∘ e) := by
    have : ((fun x : X => -x.val.2) ∘ e) =
        (Neg.neg ∘ Real.exp) ∘ (Neg.neg ∘ (Subtype.val : ↥(Ici (0 : ℝ)) → ℝ)) := by
      funext t; rfl
    rw [this]
    exact ((Homeomorph.neg ℝ).isEmbedding.comp Real.isOpenEmbedding_exp.isEmbedding).comp
      ((Homeomorph.neg ℝ).isEmbedding.comp IsEmbedding.subtypeVal)
  exact ⟨IsInducing.of_comp continuous_e hg hcomp.isInducing,
    hcomp.injective.of_comp⟩

lemma dense_range_e : Dense (range e) := by
  rw [Subtype.dense_iff]
  have : ((↑) : X → Y) '' range e = R := by
    ext y; constructor
    · rintro ⟨_, ⟨t, rfl⟩, rfl⟩; exact ⟨t.val, t.property, rfl⟩
    · rintro ⟨t, ht, rfl⟩; exact ⟨e ⟨t, ht⟩, ⟨_, rfl⟩, rfl⟩
  rw [this]; exact subset_rfl

lemma range_e_eq : range e = {x : X | x.val.2 ≠ 0} := by
  ext x; constructor
  · rintro ⟨t, rfl⟩; exact (Real.exp_pos _).ne'
  · intro hx
    obtain ⟨t, ht, h⟩ := mem_R_of_pos x.property hx
    exact ⟨⟨t, ht⟩, Subtype.ext h⟩

lemma isOpen_range_e : IsOpen (range e) := by
  rw [range_e_eq]
  exact isOpen_ne_fun (continuous_snd.comp continuous_subtypeVal) continuous_const

lemma isRay : TopologyByExample.OpenProblems.PearlTopologyProceedings2.IsRayCompactification X := by
  refine ⟨⟨⟨?_, ?_, ?_, ?_⟩, ?_⟩, e, isEmbedding_e, dense_range_e, isOpen_range_e⟩
  · refine ⟨e ⟨0, show (0:ℝ) ≤ 0 from le_rfl⟩, e ⟨1, show (0:ℝ) ≤ 1 from zero_le_one⟩, fun h => ?_⟩
    have := congrArg (fun x : X => x.val.2) h
    simp only [e, E, neg_zero, Real.exp_zero] at this
    have h1 : Real.exp (-1) < 1 := Real.exp_lt_one_iff.mpr (by norm_num)
    linarith
  · exact isCompact_iff_compactSpace.mp isCompact_Xs
  · exact isConnected_iff_connectedSpace.mp isConnected_R.closure
  · infer_instance
  · infer_instance

def mX (p : X × X) : X :=
  ⟨μY p.1.val p.2.val, by
    have := map_mem_closure₂ continuous_μY p.1.property p.2.property
      (u := R) (fun a ha b hb => by
        obtain ⟨t, ht, rfl⟩ := ha
        obtain ⟨u, hu, rfl⟩ := hb
        rw [μY_E]
        exact ⟨_, by simp only [mem_Ici] at *; positivity, rfl⟩)
    exact this⟩

lemma hasMean : TopologyByExample.OpenProblems.PearlTopologyProceedings2.HasMean X := by
  refine ⟨mX, ?_, ?_, ?_⟩
  · exact (continuous_μY.comp ((continuous_subtypeVal.comp continuous_fst).prodMk
      (continuous_subtypeVal.comp continuous_snd))).subtype_mk _
  · intro x
    apply Subtype.ext
    have heq : EqOn (fun y : Y => μY y y) id R := by
      rintro _ ⟨t, -, rfl⟩
      simp only [id, μY_E]; congr 1; ring
    exact heq.closure (continuous_μY.comp (continuous_id.prodMk continuous_id))
      continuous_id x.property
  · intro x y
    apply Subtype.ext
    simp only [mX, μY, add_comm, mul_comm]

lemma coe_add_natCast (a : ℝ) (n : ℕ) : (((a + (n : ℝ)) : ℝ) : T) = (a : T) := by
  rw [AddCircle.coe_add]
  have : ((n : ℝ) : T) = 0 := by
    rw [show (n : ℝ) = n • (1 : ℝ) by simp, AddCircle.coe_nsmul, AddCircle.coe_period, smul_zero]
  rw [this, add_zero]

lemma mem_closure_base (s : ℝ) : ((l s, (0 : ℝ)) : Y) ∈ closure R := by
  have h2 : Tendsto (fun N : ℕ => (2 : ℝ) ^ N) atTop atTop :=
    tendsto_pow_atTop_atTop_of_one_lt one_lt_two
  have h3 : Tendsto (fun N : ℕ => s + (2 : ℝ) ^ N) atTop atTop :=
    tendsto_atTop_add_const_left _ _ h2
  refine mem_closure_of_tendsto (f := fun N : ℕ => E (s + 2 ^ N)) (b := atTop) ?_ ?_
  · refine Tendsto.prodMk_nhds ?_ ?_
    · refine tendsto_pi_nhds.mpr fun m => tendsto_const_nhds.congr' ?_
      filter_upwards [eventually_ge_atTop m] with N hN
      obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hN
      simp only [l]
      have : (s + 2 ^ (m + k)) / 2 ^ m = s / 2 ^ m + ((2 ^ k : ℕ) : ℝ) := by
        rw [pow_add]; push_cast; field_simp
      rw [this, coe_add_natCast]
    · exact Real.tendsto_exp_comp_nhds_zero.mpr (tendsto_neg_atTop_atBot.comp h3)
  · filter_upwards [h2.eventually_ge_atTop (-s)] with N hN
    exact ⟨s + 2 ^ N, by simp only [mem_Ici]; linarith, rfl⟩

def c (s : ℝ) : X := ⟨(l s, 0), mem_closure_base s⟩

lemma continuous_c : Continuous c :=
  (continuous_l.prodMk continuous_const).subtype_mk _

lemma c_ne : c 0 ≠ c (1 / 2) := by
  intro h
  have := congrArg (fun x : X => x.val.1 0) h
  simp only [c, l, pow_zero, div_one] at this
  rw [AddCircle.coe_eq_coe_iff_of_mem_Ico (a := 0)] at this
  · norm_num at this
  · simp only [zero_add, mem_Ico, Std.le_refl, zero_lt_one, and_self]
  · constructor <;> norm_num

lemma not_arc : ¬ Nonempty (X ≃ₜ unitInterval) := by
  rintro ⟨φ⟩
  set ψ : X → ℝ := fun x => (φ x : ℝ)
  have hψc : Continuous ψ := continuous_subtypeVal.comp φ.continuous
  have hψi : Injective ψ := Subtype.val_injective.comp φ.injective
  have hpre : IsPreconnected (range (ψ ∘ c)) := isPreconnected_range (hψc.comp continuous_c)
  have hne : ψ (c 0) ≠ ψ (c (1 / 2)) := fun h => c_ne (hψi h)
  obtain ⟨a, b, hab, hsub⟩ : ∃ a b : ℝ, a < b ∧ Ioo a b ⊆ range (ψ ∘ c) := by
    rcases lt_or_gt_of_ne hne with h | h
    · exact ⟨_, _, h, Ioo_subset_Icc_self.trans (hpre.Icc_subset ⟨0, rfl⟩ ⟨1 / 2, rfl⟩)⟩
    · exact ⟨_, _, h, Ioo_subset_Icc_self.trans (hpre.Icc_subset ⟨1 / 2, rfl⟩ ⟨0, rfl⟩)⟩
  have hU : IsOpen (ψ ⁻¹' Ioo a b) := isOpen_Ioo.preimage hψc
  obtain ⟨s, hs⟩ := hsub (show (a + b) / 2 ∈ Ioo a b from ⟨by linarith, by linarith⟩)
  have hUne : (ψ ⁻¹' Ioo a b).Nonempty := ⟨c s, by
    change ψ (c s) ∈ Ioo a b
    rw [show ψ (c s) = (ψ ∘ c) s from rfl, hs]; exact ⟨by linarith, by linarith⟩⟩
  obtain ⟨_, ⟨t, rfl⟩, ht⟩ := dense_range_e.exists_mem_open hU hUne
  obtain ⟨s', hs'⟩ := hsub ht
  have : c s' = e t := hψi hs'
  have h2 := congrArg (fun x : X => x.val.2) this
  simp only [c, e, E] at h2
  exact (Real.exp_pos _).ne' h2.symm

open TopologyByExample.OpenProblems.PearlTopologyProceedings2 in
/-- Verified resolution of TBE-OP-1651. -/
public theorem disproved : ¬ CharatonikBaconRayCompactificationWithMeanIsArc :=
  fun h => not_arc (h X isRay hasMean)

end TopologyByExample.OpenProblems.Solutions.TbeOp1651

end
end _Consolidated_005

-- Source: TbeOp1785.lean
section _Consolidated_006

/-!
# Resolution of TBE-OP-1785

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Filter Topology Function Cardinal
open TopologyByExample TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1785

/-- A radially closed set contains the limit of every well-ordered net in it. -/
theorem rc_mem_of_net {X : Type} [TopologicalSpace X] {A : Set X}
    (hA : IsRadiallyClosed A) {I : Type} [Nonempty I] [LinearOrder I] [WellFoundedLT I]
    {f : I → X} {x : X} (hfA : ∀ i, f i ∈ A) (hfx : Tendsto f atTop (𝓝 x)) : x ∈ A := by
  obtain ⟨S, h1, h2, h3, hSA, hS⟩ := exists_wellOrdered_subset_of_net hfA hfx
  exact hA S h1 h2 h3 x hSA hS

theorem isRadiallyClosed_of_isClosed {X : Type} [TopologicalSpace X] {A : Set X}
    (hA : IsClosed A) : IsRadiallyClosed A := by
  intro S _ _ _ x hSA hS
  have : ∀ᶠ s in (atTop : Filter S), s.val ∈ A := Eventually.of_forall fun s => hSA s.property
  exact hA.mem_of_tendsto hS this

theorem IsRadiallyClosed.inter {X : Type} [TopologicalSpace X] {A B : Set X}
    (hA : IsRadiallyClosed A) (hB : IsRadiallyClosed B) : IsRadiallyClosed (A ∩ B) := by
  intro S h1 h2 h3 x hSA hS
  exact ⟨hA S h1 h2 h3 x (hSA.trans inter_subset_left) hS,
    hB S h1 h2 h3 x (hSA.trans inter_subset_right) hS⟩

theorem pseudoradial_of_radial {X : Type} [TopologicalSpace X] [RadialSpace X] :
    IsPseudoradialSpace X := by
  intro A hA
  refine closure_subset_iff_isClosed.1 fun x hx => ?_
  obtain ⟨S, h1, h2, h3, hSA, hS⟩ := RadialSpace.out A x hx
  exact hA S h1 h2 h3 x hSA hS

/-- Records lemma. -/
theorem records (S : Type) [Nonempty S] [LinearOrder S] :
    ∃ (I : Type) (_ : Nonempty I) (_ : LinearOrder I) (_ : WellFoundedLT I) (g : I → S),
      Tendsto g atTop atTop ∧ ∀ i : I, #(Iio i) < #S := by
  classical
  let T := (#S).ord.ToType
  have hT : #T = #S := mk_ord_toType _
  obtain ⟨e⟩ : Nonempty (T ≃ S) := Cardinal.eq.1 hT
  let R : Set T := {i | ∀ j < i, e j < e i}
  -- every s is dominated by a record
  have hrec : ∀ s : S, ∃ i ∈ R, s ≤ e i := by
    intro s
    have hne : {i : T | s ≤ e i}.Nonempty := ⟨e.symm s, by simp⟩
    let i := (wellFounded_lt (α := T)).min _ hne
    have hi : s ≤ e i := (wellFounded_lt (α := T)).min_mem _ hne
    refine ⟨i, fun j hj => ?_, hi⟩
    have : ¬ s ≤ e j := fun h => (wellFounded_lt (α := T)).not_lt_min _ h hj
    exact lt_of_lt_of_le (not_le.1 this) hi
  obtain ⟨s0⟩ := ‹Nonempty S›
  obtain ⟨i0, hi0, -⟩ := hrec s0
  have : Nonempty R := ⟨⟨i0, hi0⟩⟩
  refine ⟨R, inferInstance, inferInstance, inferInstance, fun r => e r.val, ?_, ?_⟩
  · rw [tendsto_atTop_atTop]
    intro s
    obtain ⟨i, hiR, hsi⟩ := hrec s
    refine ⟨⟨i, hiR⟩, fun r hr => ?_⟩
    rcases eq_or_lt_of_le (show i ≤ r.val from hr) with h | h
    · rw [← h]; exact hsi
    · exact hsi.trans (r.property i h).le
  · intro r
    have h1 : #(Iio r) ≤ #(Iio r.val) := by
      refine Cardinal.mk_le_of_injective
        (f := fun q : Iio r => (⟨q.val.val, q.property⟩ : Iio r.val)) ?_
      intro a b hab
      simp only [Subtype.mk.injEq] at hab
      exact Subtype.ext (Subtype.ext hab)
    have h2 : #(Iio r.val) < #T := mk_Iio_lt _ (by rw [Ordinal.type_toType, hT])
    exact h1.trans_lt (h2.trans_eq hT)

/-- Key lemma (Bella–Gerlits, main argument). -/
theorem key {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [CompactSpace X] [T2Space X] [CompactSpace Y] [T2Space Y]
    (hXp : IsPseudoradialSpace X) (hYp : IsPseudoradialSpace Y)
    {A : Set (X × Y)} (hA : IsRadiallyClosed A)
    {I : Type} [Nonempty I] [LinearOrder I] [WellFoundedLT I]
    (z : I → X × Y) (hzA : ∀ i, z i ∈ A) {xh : X}
    (hzx : Tendsto (fun i => (z i).1) atTop (𝓝 xh))
    (hxh : ∀ a, (xh, a) ∉ A)
    (hcl : ∀ i, closure (z '' Iio i) ⊆ A) : False := by
  classical
  -- no maximal index
  have hnomax : ∀ i : I, ∃ j, i < j := by
    intro i
    by_contra h
    push Not at h
    have hev : ∀ᶠ j in (atTop : Filter I), (z j).1 ∈ ({(z i).1} : Set X) := by
      filter_upwards [eventually_ge_atTop i] with j hj
      rw [le_antisymm (h j) hj]; rfl
    have h1 := isClosed_singleton.mem_of_tendsto hzx hev
    rw [mem_singleton_iff] at h1
    exact hxh (z i).2 (by rw [h1]; exact hzA i)
  -- a cluster point of the second coordinates
  obtain ⟨p, -, hp⟩ := isCompact_univ.exists_mapClusterPt (f := (atTop : Filter I))
    (u := fun i => (z i).2) (tendsto_principal.2 (Eventually.of_forall fun _ => Set.mem_univ _))
  -- shrink
  let L : Set X := {x' | (x', p) ∈ A}
  have hL : IsRadiallyClosed L := by
    intro S h1 h2 h3 x' hSL hS
    exact rc_mem_of_net hA (f := fun s : S => (s.val, p)) (fun s => hSL s.property)
      (hS.prodMk_nhds tendsto_const_nhds)
  have hLc : IsClosed L := hXp L hL
  obtain ⟨U, ⟨hUn, hUc⟩, hUL⟩ :=
    (closed_nhds_basis xh).mem_iff.1 (hLc.isOpen_compl.mem_nhds (hxh p))
  obtain ⟨i0, hi0⟩ := eventually_atTop.1 (hzx.eventually_mem hUn)
  let Cs : I → Set Y := fun ξ => closure ((fun i => (z i).2) '' Ico i0 ξ)
  let C : Set Y := ⋃ ξ, Cs ξ
  have hCs_mono : Monotone Cs := fun a b hab =>
    closure_mono (image_mono (Ico_subset_Ico_right hab))
  have hCs_sub : ∀ ξ, Cs ξ ⊆ Prod.snd '' (A ∩ (U ×ˢ Set.univ)) := by
    intro ξ
    let K := closure (z '' Ico i0 ξ)
    have hKA : K ⊆ A := (closure_mono (image_mono Ico_subset_Iio_self)).trans (hcl ξ)
    have hKU : K ⊆ U ×ˢ Set.univ := closure_minimal
      (by rintro _ ⟨j, hj, rfl⟩; exact ⟨hi0 j hj.1, Set.mem_univ _⟩) (hUc.prod isClosed_univ)
    have hKc : IsClosed (Prod.snd '' K) :=
      (isClosed_closure.isCompact.image continuous_snd).isClosed
    have : (fun i => (z i).2) '' Ico i0 ξ ⊆ Prod.snd '' K := by
      rintro _ ⟨j, hj, rfl⟩
      exact ⟨z j, subset_closure (mem_image_of_mem _ hj), rfl⟩
    exact (closure_minimal this hKc).trans (image_mono (subset_inter hKA hKU))
  have hpC : p ∉ C := by
    intro h
    obtain ⟨ξ, hξ⟩ := mem_iUnion.1 h
    obtain ⟨q, ⟨hqA, hqU, -⟩, hq2⟩ := hCs_sub ξ hξ
    apply hUL hqU
    change (q.1, p) ∈ A
    rw [← hq2]; exact hqA
  have hpcl : p ∈ closure C := by
    rw [mem_closure_iff_nhds]
    intro t ht
    obtain ⟨j, hj, hjt⟩ := frequently_atTop.1 ((mapClusterPt_iff_frequently.1 hp) t ht) i0
    obtain ⟨ξ, hξ⟩ := hnomax j
    exact ⟨(z j).2, hjt, mem_iUnion.2 ⟨ξ, subset_closure (mem_image_of_mem _ ⟨hj, hξ⟩)⟩⟩
  have hCnc : ¬ IsClosed C := fun h => hpC (h.closure_subset hpcl)
  have hnrc : ¬ IsRadiallyClosed C := fun h => hCnc (hYp C h)
  simp only [IsRadiallyClosed, not_forall] at hnrc
  obtain ⟨J, hJne, hJlo, hJwf, yh, hJC, hJt, hyh⟩ := hnrc
  -- for each ξ, the sequence eventually avoids Cs ξ
  have hbd : ∀ ξ, ({b : J | ∀ j ≥ b, j.val ∉ Cs ξ}).Nonempty := by
    intro ξ
    by_contra h
    rw [not_nonempty_iff_eq_empty, eq_empty_iff_forall_notMem] at h
    have hfr : ∃ᶠ j in (atTop : Filter J), j.val ∈ Cs ξ := by
      rw [frequently_atTop]
      intro b
      by_contra hcon
      push Not at hcon
      exact h b hcon
    exact hyh (mem_iUnion.2 ⟨ξ, isClosed_closure.mem_of_frequently_of_tendsto hfr hJt⟩)
  let b : I → J := fun ξ => (wellFounded_lt (α := J)).min _ (hbd ξ)
  have hb_mem : ∀ ξ, ∀ j ≥ b ξ, j.val ∉ Cs ξ := fun ξ =>
    (wellFounded_lt (α := J)).min_mem _ (hbd ξ)
  have hb_mono : Monotone b := by
    intro ξ ξ' h
    have hm : b ξ' ∈ {b : J | ∀ j ≥ b, j.val ∉ Cs ξ} := fun j hj hjC =>
      hb_mem ξ' j hj (hCs_mono h hjC)
    exact not_lt.1 ((wellFounded_lt (α := J)).not_lt_min _ hm)
  have hb_tend : Tendsto b atTop atTop := by
    rw [tendsto_atTop_atTop]
    intro j0
    obtain ⟨η, hη⟩ := mem_iUnion.1 (hJC j0.property)
    have hlt : j0 < b η := by
      by_contra hle
      exact hb_mem η j0 (not_lt.1 hle) hη
    exact ⟨η, fun ξ hξ => hlt.le.trans (hb_mono hξ)⟩
  choose f hf using fun ξ => mem_iUnion.1 (hJC (b ξ).property)
  -- lift
  have hlift : ∀ ξ, ∃ q ∈ closure (z '' Ico (max i0 ξ) (f ξ)), q.2 = (b ξ).val := by
    intro ξ
    have h1 : (b ξ).val ∉ Cs ξ := hb_mem ξ (b ξ) le_rfl
    have h2 : Cs (f ξ) ⊆ Cs ξ ∪ closure ((fun i => (z i).2) '' Ico (max i0 ξ) (f ξ)) := by
      rw [← closure_union, ← image_union]
      refine closure_mono (image_mono ?_)
      rintro j ⟨hj1, hj2⟩
      by_cases hjξ : j < ξ
      · exact Or.inl ⟨hj1, hjξ⟩
      · exact Or.inr ⟨max_le hj1 (not_lt.1 hjξ), hj2⟩
    have h3 := (h2 (hf ξ)).resolve_left h1
    let K := closure (z '' Ico (max i0 ξ) (f ξ))
    have hKc : IsClosed (Prod.snd '' K) :=
      (isClosed_closure.isCompact.image continuous_snd).isClosed
    have : (fun i => (z i).2) '' Ico (max i0 ξ) (f ξ) ⊆ Prod.snd '' K := by
      rintro _ ⟨j, hj, rfl⟩
      exact ⟨z j, subset_closure (mem_image_of_mem _ hj), rfl⟩
    obtain ⟨q, hq, hq2⟩ := closure_minimal this hKc h3
    exact ⟨q, hq, hq2⟩
  choose q hq hq2 using hlift
  have hqA : ∀ ξ, q ξ ∈ A := fun ξ =>
    (closure_mono (image_mono Ico_subset_Iio_self)) (hq ξ) |> hcl (f ξ)
  have hq1 : ∀ ξ, (q ξ).1 ∈ closure ((fun i => (z i).1) '' Ici ξ) := by
    intro ξ
    have := image_closure_subset_closure_image continuous_fst ⟨q ξ, hq ξ, rfl⟩
    refine closure_mono ?_ this
    rintro _ ⟨_, ⟨j, hj, rfl⟩, rfl⟩
    exact ⟨j, le_trans (le_max_right _ _) hj.1, rfl⟩
  have hqx : Tendsto (fun ξ => (q ξ).1) atTop (𝓝 xh) := by
    rw [(closed_nhds_basis xh).tendsto_right_iff]
    rintro N ⟨hN, hNc⟩
    obtain ⟨i1, hi1⟩ := eventually_atTop.1 (hzx.eventually_mem hN)
    refine eventually_atTop.2 ⟨i1, fun ξ hξ => ?_⟩
    refine closure_minimal ?_ hNc (hq1 ξ)
    rintro _ ⟨j, hj, rfl⟩
    exact hi1 j (hξ.trans hj)
  have hqy : Tendsto (fun ξ => (q ξ).2) atTop (𝓝 yh) := by
    simp only [hq2]
    exact hJt.comp hb_tend
  exact hxh yh (rc_mem_of_net hA hqA (hqx.prodMk_nhds hqy))

/-- Verified resolution of TBE-OP-1785. -/
public theorem proved :
    PearlTopologyProceedings2.ArhangelskiiS13ProductCompactRadialIsPseudoradial := by
  intro X Y _ _ hXc hXt hXr hYc hYt hYr A hA
  classical
  have hXp : IsPseudoradialSpace X := pseudoradial_of_radial
  have hYp : IsPseudoradialSpace Y := pseudoradial_of_radial
  by_contra hAc
  let Ks : Set Cardinal := {c | ∃ B ⊆ A, #B = c ∧ ¬ closure B ⊆ A}
  have hKs : Ks.Nonempty :=
    ⟨#A, A, subset_rfl, rfl, fun h => hAc (closure_subset_iff_isClosed.1 h)⟩
  obtain ⟨B, hBA, hBk, hBcl⟩ := csInf_mem hKs
  have hsmall : ∀ D ⊆ A, #D < sInf Ks → closure D ⊆ A := by
    intro D hD hDk
    by_contra h
    exact (not_le.2 hDk) (csInf_le' ⟨D, hD, rfl, h⟩)
  obtain ⟨w, hwB, hwA⟩ := not_subset.1 hBcl
  let L : Set Y := {y' | (w.1, y') ∈ A}
  have hL : IsRadiallyClosed L := by
    intro S h1 h2 h3 y' hSL hS
    exact rc_mem_of_net hA (f := fun s : S => (w.1, s.val)) (fun s => hSL s.property)
      (tendsto_const_nhds.prodMk_nhds hS)
  have hLc : IsClosed L := hYp L hL
  have hwL : w.2 ∉ L := fun h => hwA h
  obtain ⟨V, ⟨hVn, hVc⟩, hVL⟩ :=
    (closed_nhds_basis w.2).mem_iff.1 (hLc.isOpen_compl.mem_nhds hwL)
  let W : Set (X × Y) := Set.univ ×ˢ V
  have hWc : IsClosed W := isClosed_univ.prod hVc
  have hWn : W ∈ 𝓝 w := prod_mem_nhds univ_mem hVn
  have hA' : IsRadiallyClosed (A ∩ W) :=
    IsRadiallyClosed.inter hA (isRadiallyClosed_of_isClosed hWc)
  have hwB' : w ∈ closure (B ∩ W) := by
    rw [mem_closure_iff_nhds] at hwB ⊢
    intro t ht
    obtain ⟨u, hu1, hu2⟩ := hwB (t ∩ W) (inter_mem ht hWn)
    exact ⟨u, hu1.1, hu2, hu1.2⟩
  have hx : w.1 ∈ closure (Prod.fst '' (B ∩ W)) :=
    (image_closure_subset_closure_image continuous_fst) ⟨w, hwB', rfl⟩
  obtain ⟨S, hSne, hSlo, hSwf, hSB, hSt⟩ := RadialSpace.out _ _ hx
  obtain ⟨I, hIne, hIlo, hIwf, g, hgt, hgI⟩ := records S
  have hSk : #S ≤ sInf Ks :=
    (mk_le_mk_of_subset hSB).trans
      (mk_image_le.trans ((mk_le_mk_of_subset inter_subset_left).trans hBk.le))
  have hlift : ∀ i, ∃ q ∈ B ∩ W, q.1 = (g i).val := fun i => hSB (g i).property
  choose z hzB hz1 using hlift
  refine key hXp hYp hA' z (fun i => ⟨hBA (hzB i).1, (hzB i).2⟩) (xh := w.1) ?_ ?_ ?_
  · simp only [hz1]
    exact hSt.comp hgt
  · rintro a ⟨haA, haW⟩
    exact hVL haW.2 haA
  · intro i
    have hsub : z '' Iio i ⊆ A := image_subset_iff.2 fun j _ => hBA (hzB j).1
    have hcard : #(z '' Iio i) < sInf Ks := mk_image_le.trans_lt ((hgI i).trans_le hSk)
    exact subset_inter (hsmall _ hsub hcard)
      (closure_minimal (image_subset_iff.2 fun j _ => (hzB j).2) hWc)

end TopologyByExample.OpenProblems.Solutions.TbeOp1785

end _Consolidated_006

-- Source: TbeOp4036.lean
section _Consolidated_007

/-! # TBE-OP-4036 (Lewis Problem 157, Bellamy): answered negatively

Fernández (Topology Proc. 35 (2010), Example 3.6): two harmonic fans glued at the origin, with
legs converging to the base from opposite ends, form a dendroid that is strictly point
`T`-asymmetric but smooth at no point. We formalise this example (`Xs = L ∪ -L` in `ℝ × ℝ`) and
prove `¬ Lewis157BellamyDendroidStrictPointTAsymmetryImpliesSmooth`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Filter Topology TopologyByExample TopologyByExample.OpenProblems

open TopologyByExample.OpenProblems.PearlTopologyProceedings2
open scoped Pointwise

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4036

noncomputable section

/-! ## The index set `S = {0} ∪ {1/(n+1)}` -/

def S : Set ℝ := insert 0 (range fun n : ℕ => 1 / ((n : ℝ) + 1))

lemma S_nonneg {s : ℝ} (hs : s ∈ S) : 0 ≤ s := by
  rcases hs with rfl | ⟨n, rfl⟩
  · rfl
  · positivity

lemma S_countable : Set.Countable S := (countable_range _).insert 0

lemma S_compact : IsCompact S :=
  tendsto_one_div_add_atTop_nhds_zero_nat.isCompact_insert_range

lemma S_inv_mem (n : ℕ) : 1 / ((n : ℝ) + 1) ∈ S := Or.inr ⟨n, rfl⟩

lemma zero_mem_S : (0 : ℝ) ∈ S := Or.inl rfl

/-- The gap around `1/(n+1)` in `S`. -/
lemma S_gap (n : ℕ) {s : ℝ} (hs : s ∈ S) (hne : s ≠ 1 / ((n : ℝ) + 1)) :
    1 / (((n : ℝ) + 1) * ((n : ℝ) + 2)) ≤ |s - 1 / ((n : ℝ) + 1)| := by
  have hn : (0 : ℝ) ≤ n := Nat.cast_nonneg n
  rcases hs with rfl | ⟨m, rfl⟩
  · rw [zero_sub, abs_neg, abs_of_pos (by positivity)]
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    nlinarith
  · have hmn : m ≠ n := by rintro rfl; exact hne rfl
    have hm : (0 : ℝ) ≤ m := Nat.cast_nonneg m
    rcases lt_or_gt_of_ne hmn with h | h
    · have h' : (m : ℝ) + 1 ≤ n := by exact_mod_cast h
      rw [abs_of_pos]
      · rw [div_sub_div _ _ (by positivity) (by positivity),
          div_le_div_iff₀ (by positivity) (by positivity)]
        nlinarith [mul_nonneg (mul_nonneg (sub_nonneg.2 h') (by positivity : (0:ℝ) ≤ n + 2))
          (by positivity : (0:ℝ) ≤ n + 1)]
      · rw [sub_pos, div_lt_div_iff₀ (by positivity) (by positivity)]
        linarith
    · have h' : (n : ℝ) + 1 ≤ m := by exact_mod_cast h
      rw [abs_of_neg]
      · rw [neg_sub, div_sub_div _ _ (by positivity) (by positivity),
          div_le_div_iff₀ (by positivity) (by positivity)]
        nlinarith [mul_nonneg (mul_nonneg (sub_nonneg.2 h') (by positivity : (0:ℝ) ≤ n + 1))
          (by positivity : (0:ℝ) ≤ n + 1)]
      · rw [sub_neg, div_lt_div_iff₀ (by positivity) (by positivity)]
        linarith

/-- For every `t` and `ρ > 0` there is `ε ∈ (0, ρ)` with `|s - t| ≠ ε` for all `s ∈ S`. -/
lemma exists_eps_avoid (t ρ : ℝ) (hρ : 0 < ρ) :
    ∃ ε, 0 < ε ∧ ε < ρ ∧ ∀ s ∈ S, |s - t| ≠ ε := by
  have hc : Set.Countable ((fun s => |s - t|) '' S) := S_countable.image _
  obtain ⟨ε, hε, hεI⟩ := (Set.Countable.dense_compl ℝ hc).exists_between hρ
  refine ⟨ε, hεI.1, hεI.2, fun s hs he => hε ⟨s, hs, he⟩⟩

lemma S_subsingleton {T : Set ℝ} (hT : T ⊆ S) (hc : IsPreconnected T) : T.Subsingleton :=
  S_countable.isTotallyDisconnected T hT hc

/-! ## The space -/

def pt (x t : ℝ) : ℝ × ℝ := (x, (1 + x) * t)

@[simp] lemma pt_fst (x t : ℝ) : (pt x t).1 = x := rfl
@[simp] lemma pt_snd (x t : ℝ) : (pt x t).2 = (1 + x) * t := rfl

def A : ℝ × ℝ := (-1, 0)

lemma pt_neg_one (t : ℝ) : pt (-1) t = A := by
  ext <;> simp [pt, A]

lemma pt_zero_zero : pt 0 0 = 0 := by
  ext <;> simp [pt]

lemma continuous_pt : Continuous (fun q : ℝ × ℝ => pt q.1 q.2) := by
  unfold pt; fun_prop

lemma continuous_pt_left (t : ℝ) : Continuous (fun x : ℝ => pt x t) := by
  unfold pt; fun_prop

def Lc (c : ℝ) : Set (ℝ × ℝ) := (fun q : ℝ × ℝ => pt q.1 q.2) '' (Icc (-1) c ×ˢ S)

def L : Set (ℝ × ℝ) := Lc 0

def Xs : Set (ℝ × ℝ) := L ∪ -L

lemma mem_Lc {c : ℝ} {r : ℝ × ℝ} : r ∈ Lc c ↔ ∃ x ∈ Icc (-1) c, ∃ t ∈ S, pt x t = r := by
  constructor
  · rintro ⟨⟨x, t⟩, ⟨hx, ht⟩, rfl⟩; exact ⟨x, hx, t, ht, rfl⟩
  · rintro ⟨x, hx, t, ht, rfl⟩; exact ⟨(x, t), ⟨hx, ht⟩, rfl⟩

lemma pt_mem_Lc {c x t : ℝ} (hx : x ∈ Icc (-1) c) (ht : t ∈ S) : pt x t ∈ Lc c :=
  mem_Lc.2 ⟨x, hx, t, ht, rfl⟩

lemma Lc_compact (c : ℝ) : IsCompact (Lc c) :=
  (isCompact_Icc.prod S_compact).image continuous_pt

lemma Lc_preconnected (c : ℝ) : IsPreconnected (Lc c) := by
  refine isPreconnected_of_forall A ?_
  intro y hy
  obtain ⟨x, hx, t, ht, rfl⟩ := mem_Lc.1 hy
  refine ⟨(fun x' => pt x' t) '' Icc (-1) x, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨x', hx', rfl⟩; exact pt_mem_Lc ⟨hx'.1, hx'.2.trans hx.2⟩ ht
  · exact ⟨-1, ⟨le_rfl, hx.1⟩, pt_neg_one t⟩
  · exact ⟨x, ⟨hx.1, le_rfl⟩, rfl⟩
  · exact isPreconnected_Icc.image _ (continuous_pt_left t).continuousOn

lemma neg_eq_image (s : Set (ℝ × ℝ)) : -s = Neg.neg '' s := by
  ext r
  constructor
  · intro h; exact ⟨-r, h, neg_neg r⟩
  · rintro ⟨y, hy, rfl⟩; simpa only [Set.mem_neg, neg_neg] using hy

lemma preconn_neg {s : Set (ℝ × ℝ)} (h : IsPreconnected s) : IsPreconnected (-s) := by
  rw [neg_eq_image]; exact h.image _ continuous_neg.continuousOn

lemma compact_neg {s : Set (ℝ × ℝ)} (h : IsCompact s) : IsCompact (-s) := by
  rw [neg_eq_image]; exact h.image continuous_neg

lemma closed_neg {s : Set (ℝ × ℝ)} (h : IsClosed s) : IsClosed (-s) := by
  have : -s = Neg.neg ⁻¹' s := rfl
  rw [this]; exact h.preimage continuous_neg

lemma L_bounds {r : ℝ × ℝ} (h : r ∈ L) : -1 ≤ r.1 ∧ r.1 ≤ 0 ∧ 0 ≤ r.2 := by
  obtain ⟨x, hx, t, ht, rfl⟩ := mem_Lc.1 h
  refine ⟨hx.1, hx.2, ?_⟩
  simp only [pt_snd]
  exact mul_nonneg (by linarith [hx.1]) (S_nonneg ht)

lemma negL_bounds {r : ℝ × ℝ} (h : r ∈ -L) : 0 ≤ r.1 ∧ r.1 ≤ 1 ∧ r.2 ≤ 0 := by
  have := L_bounds (Set.mem_neg.1 h)
  simp only [Prod.fst_neg, Prod.snd_neg] at this
  refine ⟨by linarith, by linarith, by linarith⟩

lemma L_inter_negL {r : ℝ × ℝ} (h1 : r ∈ L) (h2 : r ∈ -L) : r = 0 := by
  have a := L_bounds h1
  have b := negL_bounds h2
  ext
  · simp only [Prod.fst_zero]; linarith
  · simp only [Prod.snd_zero]; linarith

lemma zero_mem_L : (0 : ℝ × ℝ) ∈ L := by
  rw [← pt_zero_zero]; exact pt_mem_Lc ⟨by norm_num, le_rfl⟩ zero_mem_S

lemma zero_mem_negL : (0 : ℝ × ℝ) ∈ -L := by
  simpa only [Set.mem_neg, neg_zero] using zero_mem_L

lemma A_mem_L : A ∈ L := by
  rw [← pt_neg_one 0]; exact pt_mem_Lc ⟨le_rfl, by norm_num⟩ zero_mem_S

lemma Xs_neg {r : ℝ × ℝ} (h : r ∈ Xs) : -r ∈ Xs := by
  rcases h with h | h
  · right; simpa only [Set.mem_neg, neg_neg] using h
  · left; exact h

lemma L_sub_Xs : L ⊆ Xs := subset_union_left

lemma negL_sub_Xs : -L ⊆ Xs := subset_union_right

lemma Xs_compact : IsCompact Xs := (Lc_compact 0).union (compact_neg (Lc_compact 0))

lemma Xs_closed : IsClosed Xs := Xs_compact.isClosed

lemma L_closed : IsClosed L := (Lc_compact 0).isClosed

lemma negL_closed : IsClosed (-L) := closed_neg L_closed

lemma Xs_preconnected : IsPreconnected Xs :=
  IsPreconnected.union 0 zero_mem_L zero_mem_negL
    (Lc_preconnected 0) (preconn_neg (Lc_preconnected 0))

/-! ## Isolated legs -/

def tn (n : ℕ) : ℝ := 1 / ((n : ℝ) + 1)

def εn (n : ℕ) : ℝ := 1 / (((n : ℝ) + 1) * ((n : ℝ) + 2))

lemma tn_pos (n : ℕ) : 0 < tn n := by unfold tn; positivity

lemma εn_pos (n : ℕ) : 0 < εn n := by unfold εn; positivity

lemma εn_le_tn (n : ℕ) : εn n ≤ tn n := by
  unfold εn tn
  rw [div_le_div_iff₀ (by positivity) (by positivity)]
  have : (0 : ℝ) ≤ n := Nat.cast_nonneg n
  nlinarith

lemma tn_mem_S (n : ℕ) : tn n ∈ S := S_inv_mem n

lemma tn_ne_zero (n : ℕ) : tn n ≠ 0 := (tn_pos n).ne'

def leg (t : ℝ) : Set (ℝ × ℝ) := (fun x => pt x t) '' Icc (-1) 0

lemma leg_compact (t : ℝ) : IsCompact (leg t) := isCompact_Icc.image (continuous_pt_left t)

lemma leg_preconnected (t : ℝ) : IsPreconnected (leg t) :=
  isPreconnected_Icc.image _ (continuous_pt_left t).continuousOn

lemma leg_sub_L {t : ℝ} (ht : t ∈ S) : leg t ⊆ L := by
  rintro _ ⟨x, hx, rfl⟩; exact pt_mem_Lc hx ht

lemma mem_leg {t : ℝ} {r : ℝ × ℝ} (h : r ∈ leg t) : r = pt r.1 t ∧ -1 ≤ r.1 ∧ r.1 ≤ 0 := by
  obtain ⟨x, hx, rfl⟩ := h; exact ⟨rfl, hx.1, hx.2⟩

def U (n : ℕ) : Set (ℝ × ℝ) := {r | -1 < r.1 ∧ |r.2 - (1 + r.1) * tn n| < εn n * (1 + r.1)}

lemma U_open (n : ℕ) : IsOpen (U n) := by
  have h1 : IsOpen {r : ℝ × ℝ | -1 < r.1} := isOpen_lt continuous_const continuous_fst
  have h2 : IsOpen {r : ℝ × ℝ | |r.2 - (1 + r.1) * tn n| < εn n * (1 + r.1)} :=
    isOpen_lt (by fun_prop) (by fun_prop)
  exact h1.inter h2

lemma pt_mem_U {n : ℕ} {x : ℝ} (hx : -1 < x) : pt x (tn n) ∈ U n := by
  refine ⟨hx, ?_⟩
  simp only [pt_fst, pt_snd, sub_self, abs_zero]
  exact mul_pos (εn_pos n) (by linarith)

lemma U_inter_Xs {n : ℕ} {r : ℝ × ℝ} (hr : r ∈ Xs) (hU : r ∈ U n) : r ∈ leg (tn n) := by
  rcases hr with hL | hN
  · obtain ⟨x, hx, s, hs, rfl⟩ := mem_Lc.1 hL
    obtain ⟨h1, h2⟩ := hU
    simp only [pt_fst, pt_snd] at h1 h2
    have hst : s = tn n := by
      by_contra hne
      have g := S_gap n hs hne
      have e : |(1 + x) * s - (1 + x) * tn n| = (1 + x) * |s - tn n| := by
        rw [← mul_sub, abs_mul, abs_of_pos (by linarith)]
      rw [e] at h2
      unfold tn εn at *
      nlinarith
    exact ⟨x, hx, by rw [hst]⟩
  · exfalso
    have hb := L_bounds (Set.mem_neg.1 hN)
    simp only [Prod.fst_neg, Prod.snd_neg] at hb
    obtain ⟨h1, h2⟩ := hU
    have := neg_le_abs (r.2 - (1 + r.1) * tn n)
    have := mul_le_mul_of_nonneg_left (εn_le_tn n) (by linarith : (0 : ℝ) ≤ 1 + r.1)
    nlinarith [tn_pos n]

/-! ## Hereditary unicoherence of the fan `L` -/

lemma abs_pt_diff {x s t : ℝ} (hx : -1 ≤ x) :
    |(1 + x) * s - (1 + x) * t| = (1 + x) * |s - t| := by
  rw [← mul_sub, abs_mul, abs_of_nonneg (by linarith)]

/-- Betweenness on a leg: a closed preconnected subset of `L` containing two points of a leg
contains the part of the leg between them. -/
lemma between {C : Set (ℝ × ℝ)} (hC : IsClosed C) (hpc : IsPreconnected C) (hCL : C ⊆ L)
    {t x1 x2 x3 : ℝ} (h1 : -1 ≤ x1) (h12 : x1 < x2) (h23 : x2 < x3)
    (hp1 : pt x1 t ∈ C) (hp3 : pt x3 t ∈ C) : pt x2 t ∈ C := by
  by_contra hm
  have hx2 : -1 < x2 := by linarith
  have hx3 : x3 ≤ 0 := (L_bounds (hCL hp3)).2.1
  obtain ⟨ρ, hρ, hball⟩ := Metric.isOpen_iff.1 hC.isOpen_compl (pt x2 t) hm
  obtain ⟨ε, hε0, hερ, hεS⟩ := exists_eps_avoid t ρ hρ
  set u : Set (ℝ × ℝ) := {r | x2 < r.1 ∧ |r.2 - (1 + r.1) * t| < ε * (1 + r.1)} with hu_def
  set v : Set (ℝ × ℝ) := {r | r.1 < x2} ∪ {r | ε * (1 + r.1) < |r.2 - (1 + r.1) * t|}
    with hv_def
  have hu : IsOpen u := by
    have a1 : IsOpen {r : ℝ × ℝ | x2 < r.1} := isOpen_lt continuous_const continuous_fst
    have a2 : IsOpen {r : ℝ × ℝ | |r.2 - (1 + r.1) * t| < ε * (1 + r.1)} :=
      isOpen_lt (by fun_prop) (by fun_prop)
    exact a1.inter a2
  have hv : IsOpen v := by
    have a1 : IsOpen {r : ℝ × ℝ | r.1 < x2} := isOpen_lt continuous_fst continuous_const
    have a2 : IsOpen {r : ℝ × ℝ | ε * (1 + r.1) < |r.2 - (1 + r.1) * t|} :=
      isOpen_lt (by fun_prop) (by fun_prop)
    exact a1.union a2
  have hcover : C ⊆ u ∪ v := by
    intro r hr
    obtain ⟨x, hx, s, hs, rfl⟩ := mem_Lc.1 (hCL hr)
    have e := abs_pt_diff (s := s) (t := t) hx.1
    rcases lt_trichotomy x x2 with h | h | h
    · right; left; exact h
    · subst h
      rcases lt_or_gt_of_ne (hεS s hs) with h' | h'
      · exfalso
        apply hball _ hr
        rw [Metric.mem_ball, Prod.dist_eq, Real.dist_eq, Real.dist_eq]
        simp only [pt_fst, pt_snd, sub_self, abs_zero]
        rw [e]
        apply max_lt hρ
        have : (1 + x) * |s - t| ≤ 1 * |s - t| :=
          mul_le_mul_of_nonneg_right (by linarith) (abs_nonneg _)
        linarith
      · right; right
        simp only [pt_fst, pt_snd, mem_ofPred_eq]
        rw [e]
        nlinarith
    · rcases lt_or_gt_of_ne (hεS s hs) with h' | h'
      · left
        refine ⟨h, ?_⟩
        simp only [pt_fst, pt_snd]
        rw [e]
        nlinarith
      · right; right
        simp only [pt_fst, pt_snd, mem_ofPred_eq]
        rw [e]
        nlinarith
  have hCu : (C ∩ u).Nonempty := by
    refine ⟨pt x3 t, hp3, h23, ?_⟩
    simp only [pt_fst, pt_snd, sub_self, abs_zero]
    exact mul_pos hε0 (by linarith)
  have hCv : (C ∩ v).Nonempty := ⟨pt x1 t, hp1, Or.inl h12⟩
  obtain ⟨r, -, hru, hrv⟩ := hpc u v hu hv hcover hCu hCv
  rcases hrv with h | h
  · exact absurd hru.1 (not_lt.2 (le_of_lt h))
  · exact absurd hru.2 (not_lt.2 (le_of_lt h))

lemma eq_A_of_fst {r : ℝ × ℝ} (hr : r ∈ L) (h : r.1 = -1) : r = A := by
  obtain ⟨x, hx, t, ht, rfl⟩ := mem_Lc.1 hr
  simp only [pt_fst] at h
  subst h; exact pt_neg_one t

/-- A preconnected subset of `L` meeting two different legs away from the apex contains the
apex. -/
lemma A_mem_of_two_legs {C : Set (ℝ × ℝ)} (hpc : IsPreconnected C) (hCL : C ⊆ L)
    {s t y z : ℝ} (hy : -1 < y) (hz : -1 < z) (hst : s ≠ t)
    (hys : pt y s ∈ C) (hzt : pt z t ∈ C) : A ∈ C := by
  by_contra hA
  have hne : ∀ r ∈ C, 1 + r.1 ≠ 0 := by
    intro r hr h
    exact hA (eq_A_of_fst (hCL hr) (by linarith) ▸ hr)
  have hcont : ContinuousOn (fun r : ℝ × ℝ => r.2 / (1 + r.1)) C :=
    continuous_snd.continuousOn.div (continuous_const.add continuous_fst).continuousOn hne
  have himg := hpc.image _ hcont
  have hsub : (fun r : ℝ × ℝ => r.2 / (1 + r.1)) '' C ⊆ S := by
    rintro _ ⟨r, hr, rfl⟩
    obtain ⟨x, hx, t', ht', rfl⟩ := mem_Lc.1 (hCL hr)
    have h0 : 1 + x ≠ 0 := hne _ hr
    simp only [pt_fst, pt_snd]
    rwa [mul_div_cancel_left₀ _ h0]
  have := S_subsingleton hsub himg ⟨_, hys, rfl⟩ ⟨_, hzt, rfl⟩
  simp only [pt_fst, pt_snd] at this
  rw [mul_div_cancel_left₀ _ (by linarith), mul_div_cancel_left₀ _ (by linarith)] at this
  exact hst this

lemma seg_sub {C : Set (ℝ × ℝ)} (hC : IsClosed C) (hpc : IsPreconnected C) (hCL : C ⊆ L)
    {t a b : ℝ} (ha : -1 ≤ a) (hb : -1 ≤ b) (hpa : pt a t ∈ C) (hpb : pt b t ∈ C) :
    (fun x => pt x t) '' uIcc a b ⊆ C := by
  rintro _ ⟨x, hx, rfl⟩
  rcases le_total a b with hab | hab
  · rw [uIcc_of_le hab] at hx
    rcases eq_or_lt_of_le hx.1 with h | h
    · rw [← h]; exact hpa
    rcases eq_or_lt_of_le hx.2 with h' | h'
    · rw [h']; exact hpb
    exact between hC hpc hCL ha h h' hpa hpb
  · rw [uIcc_of_ge hab] at hx
    rcases eq_or_lt_of_le hx.1 with h | h
    · rw [← h]; exact hpb
    rcases eq_or_lt_of_le hx.2 with h' | h'
    · rw [h']; exact hpa
    exact between hC hpc hCL hb h h' hpb hpa

lemma same_leg_T {C1 C2 : Set (ℝ × ℝ)} (hC1 : IsClosed C1) (hp1 : IsPreconnected C1)
    (hL1 : C1 ⊆ L) (hC2 : IsClosed C2) (hp2 : IsPreconnected C2) (hL2 : C2 ⊆ L)
    {t a b : ℝ} (ha : -1 ≤ a) (hb : -1 ≤ b) (hpa : pt a t ∈ C1 ∩ C2) (hpb : pt b t ∈ C1 ∩ C2) :
    ∃ T ⊆ C1 ∩ C2, pt a t ∈ T ∧ pt b t ∈ T ∧ IsPreconnected T := by
  refine ⟨(fun x => pt x t) '' uIcc a b, ?_, ⟨a, left_mem_uIcc, rfl⟩, ⟨b, right_mem_uIcc, rfl⟩,
    isPreconnected_uIcc.image _ (continuous_pt_left t).continuousOn⟩
  exact subset_inter (seg_sub hC1 hp1 hL1 ha hb hpa.1 hpb.1)
    (seg_sub hC2 hp2 hL2 ha hb hpa.2 hpb.2)

lemma hu_L {C1 C2 : Set (ℝ × ℝ)} (hC1 : IsClosed C1) (hp1 : IsPreconnected C1)
    (hL1 : C1 ⊆ L) (hC2 : IsClosed C2) (hp2 : IsPreconnected C2) (hL2 : C2 ⊆ L) :
    IsPreconnected (C1 ∩ C2) := by
  refine isPreconnected_of_forall_pair ?_
  intro y hy z hz
  obtain ⟨y1, hy1, s, hs, rfl⟩ := mem_Lc.1 (hL1 hy.1)
  obtain ⟨z1, hz1, t, ht, rfl⟩ := mem_Lc.1 (hL1 hz.1)
  by_cases hst : s = t
  · subst hst; exact same_leg_T hC1 hp1 hL1 hC2 hp2 hL2 hy1.1 hz1.1 hy hz
  by_cases hy1' : y1 = -1
  · subst hy1'
    rw [pt_neg_one] at hy ⊢
    rw [← pt_neg_one t] at hy ⊢
    exact same_leg_T hC1 hp1 hL1 hC2 hp2 hL2 le_rfl hz1.1 hy hz
  by_cases hz1' : z1 = -1
  · subst hz1'
    rw [pt_neg_one] at hz ⊢
    rw [← pt_neg_one s] at hz ⊢
    exact same_leg_T hC1 hp1 hL1 hC2 hp2 hL2 hy1.1 le_rfl hy hz
  have hy1'' : -1 < y1 := lt_of_le_of_ne hy1.1 (Ne.symm hy1')
  have hz1'' : -1 < z1 := lt_of_le_of_ne hz1.1 (Ne.symm hz1')
  have hA1 := A_mem_of_two_legs hp1 hL1 hy1'' hz1'' hst hy.1 hz.1
  have hA2 := A_mem_of_two_legs hp2 hL2 hy1'' hz1'' hst hy.2 hz.2
  have hAs : pt (-1) s ∈ C1 ∩ C2 := by rw [pt_neg_one]; exact ⟨hA1, hA2⟩
  have hAt : pt (-1) t ∈ C1 ∩ C2 := by rw [pt_neg_one]; exact ⟨hA1, hA2⟩
  obtain ⟨T1, hT1, hAT1, hyT1, hpT1⟩ :=
    same_leg_T hC1 hp1 hL1 hC2 hp2 hL2 le_rfl hy1.1 hAs hy
  obtain ⟨T2, hT2, hAT2, hzT2, hpT2⟩ :=
    same_leg_T hC1 hp1 hL1 hC2 hp2 hL2 le_rfl hz1.1 hAt hz
  rw [pt_neg_one] at hAT1 hAT2
  exact ⟨T1 ∪ T2, union_subset hT1 hT2, Or.inl hyT1, Or.inr hzT2,
    hpT1.union A hAT1 hAT2 hpT2⟩

/-! ## Hereditary unicoherence of `Xs` -/

lemma neg_sub_L {C : Set (ℝ × ℝ)} (h : C ⊆ -L) : -C ⊆ L := by
  intro r hr
  have := h (Set.mem_neg.1 hr)
  simpa only [Set.mem_neg, neg_neg] using this

lemma hu_negL {C1 C2 : Set (ℝ × ℝ)} (hC1 : IsClosed C1) (hp1 : IsPreconnected C1)
    (hL1 : C1 ⊆ -L) (hC2 : IsClosed C2) (hp2 : IsPreconnected C2) (hL2 : C2 ⊆ -L) :
    IsPreconnected (C1 ∩ C2) := by
  have := hu_L (closed_neg hC1) (preconn_neg hp1) (neg_sub_L hL1) (closed_neg hC2)
    (preconn_neg hp2) (neg_sub_L hL2)
  have e : C1 ∩ C2 = -(-C1 ∩ -C2) := by ext r; simp only [mem_inter_iff, inter_neg, neg_neg]
  rw [e]; exact preconn_neg this

lemma split_of_zero_not_mem {C : Set (ℝ × ℝ)} (hpc : IsPreconnected C) (hCX : C ⊆ Xs)
    (h0 : (0 : ℝ × ℝ) ∉ C) : C ⊆ L ∨ C ⊆ -L := by
  set u : Set (ℝ × ℝ) := {r | r.1 < 0} ∪ {r | 0 < r.2} with hu_def
  set v : Set (ℝ × ℝ) := {r | 0 < r.1} ∪ {r | r.2 < 0} with hv_def
  have hu : IsOpen u :=
    (isOpen_lt continuous_fst continuous_const).union (isOpen_lt continuous_const continuous_snd)
  have hv : IsOpen v :=
    (isOpen_lt continuous_const continuous_fst).union (isOpen_lt continuous_snd continuous_const)
  have key : ∀ r ∈ C, (r ∈ L → r ∈ u ∧ r ∉ v) ∧ (r ∈ -L → r ∈ v ∧ r ∉ u) := by
    intro r hr
    have hr0 : ¬ (r.1 = 0 ∧ r.2 = 0) := by
      rintro ⟨a, b⟩; exact h0 (by rwa [show r = 0 from Prod.ext a b] at hr)
    refine ⟨fun hL => ?_, fun hN => ?_⟩
    · obtain ⟨-, a, b⟩ := L_bounds hL
      refine ⟨?_, ?_⟩
      · by_contra hh
        simp only [hu_def, mem_union, mem_ofPred_eq, not_or, not_lt] at hh
        exact hr0 ⟨le_antisymm a hh.1, le_antisymm hh.2 b⟩
      · rintro (h | h)
        · exact absurd h (not_lt.2 a)
        · exact absurd h (not_lt.2 b)
    · obtain ⟨a, -, b⟩ := negL_bounds hN
      refine ⟨?_, ?_⟩
      · by_contra hh
        simp only [hv_def, mem_union, mem_ofPred_eq, not_or, not_lt] at hh
        exact hr0 ⟨le_antisymm hh.1 a, le_antisymm b hh.2⟩
      · rintro (h | h)
        · exact absurd h (not_lt.2 a)
        · exact absurd h (not_lt.2 b)
  have hcover : C ⊆ u ∪ v := by
    intro r hr
    rcases hCX hr with h | h
    · exact Or.inl ((key r hr).1 h).1
    · exact Or.inr ((key r hr).2 h).1
  have hdisj : C ∩ (u ∩ v) = ∅ := by
    ext r
    simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
    intro hr hru hrv
    rcases hCX hr with h | h
    · exact ((key r hr).1 h).2 hrv
    · exact ((key r hr).2 h).2 hru
  rcases (isPreconnected_iff_subset_of_disjoint.1 hpc) u v hu hv hcover hdisj with h | h
  · left
    intro r hr
    rcases hCX hr with h' | h'
    · exact h'
    · exact absurd (h hr) ((key r hr).2 h').2
  · right
    intro r hr
    rcases hCX hr with h' | h'
    · exact absurd (h hr) ((key r hr).1 h').2
    · exact h'

def ρL (r : ℝ × ℝ) : ℝ × ℝ := (min r.1 0, max r.2 0)

lemma continuous_ρL : Continuous ρL := by
  unfold ρL; fun_prop

lemma ρL_L {r : ℝ × ℝ} (h : r ∈ L) : ρL r = r := by
  obtain ⟨-, a, b⟩ := L_bounds h
  ext
  · simp only [ρL, a, inf_of_le_left]
  · simp only [ρL, b, sup_of_le_left]

lemma ρL_negL {r : ℝ × ℝ} (h : r ∈ -L) : ρL r = 0 := by
  obtain ⟨a, -, b⟩ := negL_bounds h
  ext
  · simp only [ρL, a, inf_of_le_right, Prod.fst_zero]
  · simp only [ρL, b, sup_of_le_right, Prod.snd_zero]

lemma inter_L_preconn {C : Set (ℝ × ℝ)} (hpc : IsPreconnected C) (hCX : C ⊆ Xs) :
    IsPreconnected (C ∩ L) := by
  by_cases h0 : (0 : ℝ × ℝ) ∈ C
  · have e : C ∩ L = ρL '' C := by
      ext r
      constructor
      · rintro ⟨hr, hL⟩; exact ⟨r, hr, ρL_L hL⟩
      · rintro ⟨r', hr', rfl⟩
        rcases hCX hr' with h | h
        · rw [ρL_L h]; exact ⟨hr', h⟩
        · rw [ρL_negL h]; exact ⟨h0, zero_mem_L⟩
    rw [e]; exact hpc.image _ continuous_ρL.continuousOn
  · rcases split_of_zero_not_mem hpc hCX h0 with h | h
    · rw [inter_eq_left.2 h]; exact hpc
    · have e : C ∩ L = ∅ := by
        ext r
        simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
        intro hr hL
        have := L_inter_negL hL (h hr)
        subst this; exact h0 hr
      rw [e]; exact isPreconnected_empty

lemma neg_sub_Xs {C : Set (ℝ × ℝ)} (h : C ⊆ Xs) : -C ⊆ Xs := by
  intro r hr
  have := Xs_neg (h (Set.mem_neg.1 hr))
  simpa only [neg_neg] using this

lemma inter_negL_preconn {C : Set (ℝ × ℝ)} (hpc : IsPreconnected C) (hCX : C ⊆ Xs) :
    IsPreconnected (C ∩ -L) := by
  have := inter_L_preconn (preconn_neg hpc) (neg_sub_Xs hCX)
  have e : C ∩ -L = -(-C ∩ L) := by ext r; simp only [mem_inter_iff, Set.mem_neg, inter_neg,
      neg_neg]
  rw [e]; exact preconn_neg this

lemma hu_Xs {C1 C2 : Set (ℝ × ℝ)} (hC1 : IsClosed C1) (hp1 : IsPreconnected C1)
    (hX1 : C1 ⊆ Xs) (hC2 : IsClosed C2) (hp2 : IsPreconnected C2) (hX2 : C2 ⊆ Xs) :
    IsPreconnected (C1 ∩ C2) := by
  have hL : IsPreconnected (C1 ∩ C2 ∩ L) := by
    have := hu_L (hC1.inter L_closed) (inter_L_preconn hp1 hX1) inter_subset_right
      (hC2.inter L_closed) (inter_L_preconn hp2 hX2) inter_subset_right
    have e : C1 ∩ C2 ∩ L = (C1 ∩ L) ∩ (C2 ∩ L) := by ext; simp only [mem_inter_iff]; tauto
    rwa [e]
  have hN : IsPreconnected (C1 ∩ C2 ∩ -L) := by
    have := hu_negL (hC1.inter negL_closed) (inter_negL_preconn hp1 hX1) inter_subset_right
      (hC2.inter negL_closed) (inter_negL_preconn hp2 hX2) inter_subset_right
    have e : C1 ∩ C2 ∩ -L = (C1 ∩ -L) ∩ (C2 ∩ -L) := by
      ext; simp only [mem_inter_iff]; tauto
    rwa [e]
  by_cases h0 : (0 : ℝ × ℝ) ∈ C1 ∧ (0 : ℝ × ℝ) ∈ C2
  · have e : C1 ∩ C2 = (C1 ∩ C2 ∩ L) ∪ (C1 ∩ C2 ∩ -L) := by
      rw [← inter_union_distrib_left]
      exact (inter_eq_left.2 (fun r (hr : r ∈ C1 ∩ C2) => hX1 hr.1)).symm
    rw [e]
    exact hL.union 0 ⟨h0, zero_mem_L⟩ ⟨h0, zero_mem_negL⟩ hN
  · have aux : ∀ D : Set (ℝ × ℝ), (C1 ∩ C2 ⊆ D) → C1 ∩ C2 = C1 ∩ C2 ∩ D := fun D h =>
      (inter_eq_left.2 h).symm
    rw [not_and_or] at h0
    rcases h0 with h | h
    · rcases split_of_zero_not_mem hp1 hX1 h with h' | h'
      · rw [aux L (fun r hr => h' hr.1)]; exact hL
      · rw [aux (-L) (fun r hr => h' hr.1)]; exact hN
    · rcases split_of_zero_not_mem hp2 hX2 h with h' | h'
      · rw [aux L (fun r hr => h' hr.2)]; exact hL
      · rw [aux (-L) (fun r hr => h' hr.2)]; exact hN

/-! ## The dendroid `X` -/

abbrev X : Type := ↥Xs

lemma A_mem_Xs : A ∈ Xs := Or.inl A_mem_L

lemma zero_mem_Xs : (0 : ℝ × ℝ) ∈ Xs := Or.inl zero_mem_L

instance : CompactSpace X := isCompact_iff_compactSpace.mp Xs_compact

instance : ConnectedSpace X :=
  isConnected_iff_connectedSpace.mp ⟨⟨0, zero_mem_Xs⟩, Xs_preconnected⟩

instance : Nontrivial X := by
  refine ⟨⟨⟨A, A_mem_Xs⟩, ⟨0, zero_mem_Xs⟩, fun h => ?_⟩⟩
  have := congrArg (fun z : X => (z : ℝ × ℝ).1) h
  simp only [A, Prod.fst_zero, neg_eq_zero, one_ne_zero] at this

lemma val_image_preconn {C : Set X} :
    IsPreconnected (((↑) : X → ℝ × ℝ) '' C) ↔ IsPreconnected C :=
  Topology.IsInducing.subtypeVal.isPreconnected_image

lemma val_image_sub (C : Set X) : ((↑) : X → ℝ × ℝ) '' C ⊆ Xs := by
  rintro _ ⟨z, -, rfl⟩; exact z.property

lemma hu_X : ∀ C1 C2 : Set X, IsCompact C1 ∧ IsConnected C1 → IsCompact C2 ∧ IsConnected C2 →
    IsPreconnected (C1 ∩ C2) := by
  intro C1 C2 h1 h2
  rw [← val_image_preconn, image_inter Subtype.val_injective]
  exact hu_Xs (h1.1.image continuous_subtypeVal).isClosed
    (val_image_preconn.2 h1.2.isPreconnected) (val_image_sub C1)
    (h2.1.image continuous_subtypeVal).isClosed
    (val_image_preconn.2 h2.2.isPreconnected) (val_image_sub C2)

lemma L_starConvex : StarConvex ℝ A L := by
  intro y hy a b ha hb hab
  obtain ⟨x, hx, t, ht, rfl⟩ := mem_Lc.1 hy
  obtain rfl : a = 1 - b := by linarith
  have e : (1 - b) • A + b • pt x t = pt (-(1 - b) + b * x) t := by
    ext
    · simp only [A, Prod.smul_mk, smul_eq_mul, mul_neg, mul_one, neg_sub, mul_zero, pt,
        Prod.mk_add_mk, zero_add]
    · simp [A, pt, smul_eq_mul]; ring
  rw [e]
  refine pt_mem_Lc ⟨?_, ?_⟩ ht
  · nlinarith [hx.1]
  · nlinarith [hx.2]

lemma negL_starConvex : StarConvex ℝ (-A) (-L) := L_starConvex.neg

instance : InjectivelyPathConnectedSpace X := by
  let a : X := ⟨A, A_mem_Xs⟩
  let o : X := ⟨0, zero_mem_Xs⟩
  let b : X := ⟨-A, Or.inr (by simpa only [Set.mem_neg, neg_neg] using A_mem_L)⟩
  have hao : ArcJoined a o :=
    arcJoined_of_segment_subset ((L_starConvex.segment_subset zero_mem_L).trans L_sub_Xs)
  have hob : ArcJoined o b := by
    apply arcJoined_of_segment_subset
    rw [segment_symm]
    exact (negL_starConvex.segment_subset zero_mem_negL).trans negL_sub_Xs
  have h : ∀ z : X, ArcJoined a z := by
    intro z
    rcases z.property with hz | hz
    · exact arcJoined_of_segment_subset ((L_starConvex.segment_subset hz).trans L_sub_Xs)
    · have hbz : ArcJoined b z :=
        arcJoined_of_segment_subset ((negL_starConvex.segment_subset hz).trans negL_sub_Xs)
      exact hao.trans (hob.trans hbz)
  exact ⟨fun x y hxy => ((h x).symm.trans (h y)) hxy⟩

lemma isContinuum_X : IsContinuum X := ⟨inferInstance, inferInstance, inferInstance, inferInstance⟩

lemma isDendroid_X : IsDendroid X :=
  ⟨⟨isContinuum_X, inferInstance⟩, inferInstance, ⟨isContinuum_X, hu_X⟩⟩

/-! ## Strict point `T`-asymmetry -/

lemma not_mem_T {z w : X} (K : Set (ℝ × ℝ)) (hKc : IsCompact K) (hKp : IsPreconnected K)
    (hKX : K ⊆ Xs) (V : Set (ℝ × ℝ)) (hV : IsOpen V) (hzV : (z : ℝ × ℝ) ∈ V)
    (hVK : V ∩ Xs ⊆ K) (hw : (w : ℝ × ℝ) ∉ K) : z ∉ JonesT ({w} : Set X) := by
  intro hz
  simp only [JonesT, mem_ofPred_eq] at hz
  set K' : Set X := ((↑) : X → ℝ × ℝ) ⁻¹' K with hK'
  have hK'img : ((↑) : X → ℝ × ℝ) '' K' = K := by
    rw [hK', Subtype.image_preimage_coe]; exact inter_eq_right.2 hKX
  have hzK' : z ∈ K' := hVK ⟨hzV, z.property⟩
  have hcomp : IsCompact K' := (hKc.isClosed.preimage continuous_subtypeVal).isCompact
  have hconn : IsConnected K' := ⟨⟨z, hzK'⟩, val_image_preconn.1 (hK'img ▸ hKp)⟩
  have hint : z ∈ interior K' :=
    mem_interior.2 ⟨((↑) : X → ℝ × ℝ) ⁻¹' V, fun y hy => hVK ⟨hy, y.property⟩,
      hV.preimage continuous_subtypeVal, hzV⟩
  obtain ⟨y, hyK, hyw⟩ := hz K' hcomp hconn hint
  rw [mem_singleton_iff] at hyw
  subst hyw
  exact hw hyK

lemma Lc_sub_L {c : ℝ} (hc : c ≤ 0) : Lc c ⊆ L := by
  intro r hr
  obtain ⟨x, hx, t, ht, rfl⟩ := mem_Lc.1 hr
  exact pt_mem_Lc ⟨hx.1, hx.2.trans hc⟩ ht

lemma Lc_fst_le {c : ℝ} {r : ℝ × ℝ} (h : r ∈ Lc c) : r.1 ≤ c := by
  obtain ⟨x, hx, t, ht, rfl⟩ := mem_Lc.1 h; exact hx.2

lemma not_mem_T_left {z w : X} {c : ℝ} (hc : c ≤ 0) (hz : (z : ℝ × ℝ).1 < c)
    (hw : c < (w : ℝ × ℝ).1) : z ∉ JonesT ({w} : Set X) := by
  refine not_mem_T (Lc c) (Lc_compact c) (Lc_preconnected c) ((Lc_sub_L hc).trans L_sub_Xs)
    {r | r.1 < c} (isOpen_lt continuous_fst continuous_const) hz ?_ ?_
  · rintro r ⟨hrV, hrX⟩
    rcases hrX with hL | hN
    · obtain ⟨x, hx, t, ht, rfl⟩ := mem_Lc.1 hL
      exact pt_mem_Lc ⟨hx.1, le_of_lt hrV⟩ ht
    · exact absurd (negL_bounds hN).1 (not_le.2 (lt_of_lt_of_le hrV hc))
  · intro h; exact absurd (Lc_fst_le h) (not_le.2 hw)

lemma not_mem_T_right {z w : X} {d : ℝ} (hd : 0 ≤ d) (hz : d < (z : ℝ × ℝ).1)
    (hw : (w : ℝ × ℝ).1 < d) : z ∉ JonesT ({w} : Set X) := by
  have hsub : -Lc (-d) ⊆ Xs := by
    intro r hr
    exact negL_sub_Xs (Set.mem_neg.2 (Lc_sub_L (by linarith) (Set.mem_neg.1 hr)))
  refine not_mem_T (-Lc (-d)) (compact_neg (Lc_compact _)) (preconn_neg (Lc_preconnected _)) hsub
    {r | d < r.1} (isOpen_lt continuous_const continuous_fst) hz ?_ ?_
  · rintro r ⟨hrV, hrX⟩
    rcases hrX with hL | hN
    · exact absurd (L_bounds hL).2.1 (not_le.2 (lt_of_le_of_lt hd hrV))
    · obtain ⟨x, hx, t, ht, he⟩ := mem_Lc.1 (Set.mem_neg.1 hN)
      have hx' : x = -r.1 := by
        have := congrArg Prod.fst he; simpa only [pt_fst, Prod.fst_neg] using this
      apply Set.mem_neg.2
      rw [← he]
      refine pt_mem_Lc ⟨hx.1, ?_⟩ ht
      simp only [mem_ofPred_eq] at hrV
      linarith
  · intro h
    have := Lc_fst_le (Set.mem_neg.1 h)
    simp only [Prod.fst_neg] at this
    linarith

lemma lt_case (p q : X) (h : (p : ℝ × ℝ).1 < (q : ℝ × ℝ).1) :
    p ∉ JonesT ({q} : Set X) ∨ q ∉ JonesT ({p} : Set X) := by
  by_cases hp0 : (p : ℝ × ℝ).1 < 0
  · left
    have h1 : (p : ℝ × ℝ).1 < min (q : ℝ × ℝ).1 0 := lt_min h hp0
    refine not_mem_T_left (c := ((p : ℝ × ℝ).1 + min (q : ℝ × ℝ).1 0) / 2) ?_ ?_ ?_
    · have := min_le_right (q : ℝ × ℝ).1 0; linarith
    · linarith
    · have := min_le_left (q : ℝ × ℝ).1 0; linarith
  · right
    rw [not_lt] at hp0
    exact not_mem_T_right (d := ((p : ℝ × ℝ).1 + (q : ℝ × ℝ).1) / 2) (by linarith)
      (by linarith) (by linarith)

lemma S_eq_tn {s : ℝ} (hs : s ∈ S) (h0 : s ≠ 0) : ∃ n, s = tn n := by
  rcases hs with rfl | ⟨n, rfl⟩
  · exact absurd rfl h0
  · exact ⟨n, rfl⟩

lemma offbase_L {z w : X} (hzL : (z : ℝ × ℝ) ∈ L) (hx : (z : ℝ × ℝ).1 = (w : ℝ × ℝ).1)
    (hzw : z ≠ w) (h2 : (z : ℝ × ℝ).2 ≠ 0) : z ∉ JonesT ({w} : Set X) := by
  obtain ⟨x, hx', s, hs, hzpt⟩ := mem_Lc.1 hzL
  have hs0 : s ≠ 0 := by
    rintro rfl; apply h2; rw [← hzpt]; simp only [pt_snd, mul_zero]
  have hx1 : x ≠ -1 := by
    rintro rfl; apply h2; rw [← hzpt]; simp only [pt_snd, add_neg_cancel, zero_mul]
  obtain ⟨n, rfl⟩ := S_eq_tn hs hs0
  refine not_mem_T (leg (tn n)) (leg_compact _) (leg_preconnected _)
    ((leg_sub_L (tn_mem_S n)).trans L_sub_Xs) (U n) (U_open n) ?_ ?_ ?_
  · rw [← hzpt]; exact pt_mem_U (lt_of_le_of_ne hx'.1 (Ne.symm hx1))
  · rintro r ⟨hrU, hrX⟩; exact U_inter_Xs hrX hrU
  · intro hw
    apply hzw
    apply Subtype.ext
    rw [(mem_leg hw).1, ← hx, ← hzpt]
    simp only [pt_fst]

lemma offbase (z w : X) (hx : (z : ℝ × ℝ).1 = (w : ℝ × ℝ).1)
    (hzw : z ≠ w) (h2 : (z : ℝ × ℝ).2 ≠ 0) : z ∉ JonesT ({w} : Set X) := by
  rcases z.property with hzL | hzN
  · exact offbase_L hzL hx hzw h2
  · -- reflect through the origin
    obtain ⟨x, hx', s, hs, hzpt⟩ := mem_Lc.1 (Set.mem_neg.1 hzN)
    have hs0 : s ≠ 0 := by
      rintro rfl; apply h2
      have := congrArg Prod.snd hzpt; simp at this; linarith
    have hx1 : x ≠ -1 := by
      rintro rfl; apply h2
      have := congrArg Prod.snd hzpt; simp at this; linarith
    obtain ⟨n, rfl⟩ := S_eq_tn hs hs0
    have hsub : -leg (tn n) ⊆ Xs := by
      intro r hr
      exact negL_sub_Xs (Set.mem_neg.2 (leg_sub_L (tn_mem_S n) (Set.mem_neg.1 hr)))
    refine not_mem_T (-leg (tn n)) (compact_neg (leg_compact _))
      (preconn_neg (leg_preconnected _)) hsub (Neg.neg ⁻¹' U n)
      ((U_open n).preimage continuous_neg) ?_ ?_ ?_
    · change -(z : ℝ × ℝ) ∈ U n
      rw [← hzpt]; exact pt_mem_U (lt_of_le_of_ne hx'.1 (Ne.symm hx1))
    · rintro r ⟨hrU, hrX⟩
      exact Set.mem_neg.2 (U_inter_Xs (Xs_neg hrX) hrU)
    · intro hw
      apply hzw
      have h1 := (mem_leg (Set.mem_neg.1 hw)).1
      apply Subtype.ext
      apply neg_injective
      rw [h1, ← hzpt]
      simp only [Prod.fst_neg]
      congr 1
      have := congrArg Prod.fst hzpt
      simp only [pt_fst, Prod.fst_neg] at this
      linarith

lemma spta : ∀ p q : X, p ≠ q → p ∈ JonesT ({q} : Set X) → q ∉ JonesT ({p} : Set X) := by
  intro p q hpq hp hq
  rcases lt_trichotomy (p : ℝ × ℝ).1 (q : ℝ × ℝ).1 with h | h | h
  · rcases lt_case p q h with h' | h'
    · exact h' hp
    · exact h' hq
  · have h2 : (p : ℝ × ℝ).2 ≠ (q : ℝ × ℝ).2 := by
      intro h2; exact hpq (Subtype.ext (Prod.ext h h2))
    by_cases hp2 : (p : ℝ × ℝ).2 = 0
    · have hq2 : (q : ℝ × ℝ).2 ≠ 0 := by rw [← hp2]; exact Ne.symm h2
      exact offbase q p h.symm (Ne.symm hpq) hq2 hq
    · exact offbase p q h hpq hp2 hp
  · rcases lt_case q p h with h' | h'
    · exact h' hq
    · exact h' hp

/-! ## Directed intersections of continua -/

lemma preconn_sInter {Y : Type*} [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]
    (𝒞 : Set (Set Y)) (hne : 𝒞.Nonempty) (hdir : ∀ C1 ∈ 𝒞, ∀ C2 ∈ 𝒞, C1 ∩ C2 ∈ 𝒞)
    (hcl : ∀ C ∈ 𝒞, IsClosed C) (hpc : ∀ C ∈ 𝒞, IsPreconnected C) :
    IsPreconnected (⋂₀ 𝒞) := by
  rw [isPreconnected_iff_subset_of_disjoint_closed]
  intro u v hu hv hI hIuv
  set I := ⋂₀ 𝒞 with hI_def
  have hIc : IsClosed I := isClosed_sInter hcl
  have hd : Disjoint (I ∩ u) (I ∩ v) := by
    rw [Set.disjoint_iff]
    rintro x ⟨⟨hxI, hxu⟩, ⟨-, hxv⟩⟩
    have : x ∈ I ∩ (u ∩ v) := ⟨hxI, hxu, hxv⟩
    rw [hIuv] at this; exact this
  obtain ⟨U, V, hU, hV, hFU, hFV, hUV⟩ := normal_separation (hIc.inter hu) (hIc.inter hv) hd
  have hex : ∃ C ∈ 𝒞, C ⊆ U ∪ V := by
    by_contra hcon
    have hcon' : ∀ C : 𝒞, ((C : Set Y) \ (U ∪ V)).Nonempty := by
      intro C
      obtain ⟨a, ha, ha'⟩ := Set.not_subset.1 (fun h => hcon ⟨C, C.property, h⟩)
      exact ⟨a, ha, ha'⟩
    have : Nonempty 𝒞 := ⟨⟨hne.some, hne.some_mem⟩⟩
    obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
      (fun C : 𝒞 => (C : Set Y) \ (U ∪ V))
      (by
        intro C1 C2
        refine ⟨⟨C1 ∩ C2, hdir _ C1.property _ C2.property⟩, ?_, ?_⟩
        · exact sdiff_subset_sdiff_left inter_subset_left
        · exact sdiff_subset_sdiff_left inter_subset_right)
      hcon'
      (fun C => ((hcl _ C.property).sdiff (hU.union hV)).isCompact)
      (fun C => (hcl _ C.property).sdiff (hU.union hV))
    rw [mem_iInter] at hx
    have hxI : x ∈ I := mem_sInter.2 fun C hC => (hx ⟨C, hC⟩).1
    have hxn : x ∉ U ∪ V := (hx ⟨hne.some, hne.some_mem⟩).2
    rcases hI hxI with h | h
    · exact hxn (Or.inl (hFU ⟨hxI, h⟩))
    · exact hxn (Or.inr (hFV ⟨hxI, h⟩))
  obtain ⟨C, hC, hCUV⟩ := hex
  have hIC : I ⊆ C := sInter_subset_of_mem hC
  rcases (isPreconnected_iff_subset_of_disjoint.1 (hpc C hC)) U V hU hV hCUV
      (by rw [hUV.inter_eq, inter_empty]) with h | h
  · left
    intro x hx
    rcases hI hx with h' | h'
    · exact h'
    · exact absurd (hFV ⟨hx, h'⟩) (Set.disjoint_left.1 hUV (h (hIC hx)))
  · right
    intro x hx
    rcases hI hx with h' | h'
    · exact absurd (hFU ⟨hx, h'⟩) (Set.disjoint_right.1 hUV (h (hIC hx)))
    · exact h'

/-! ## Minimal continua through two points -/

def 𝒞 (p y : X) : Set (Set X) := {C | IsCompact C ∧ IsConnected C ∧ p ∈ C ∧ y ∈ C}

lemma 𝒞_inter {p y : X} {C1 C2 : Set X} (h1 : C1 ∈ 𝒞 p y) (h2 : C2 ∈ 𝒞 p y) :
    C1 ∩ C2 ∈ 𝒞 p y :=
  ⟨h1.1.inter_right h2.1.isClosed,
    ⟨⟨p, h1.2.2.1, h2.2.2.1⟩, hu_X C1 C2 ⟨h1.1, h1.2.1⟩ ⟨h2.1, h2.2.1⟩⟩,
    ⟨h1.2.2.1, h2.2.2.1⟩, ⟨h1.2.2.2, h2.2.2.2⟩⟩

lemma univ_mem_𝒞 (p y : X) : (univ : Set X) ∈ 𝒞 p y :=
  ⟨isCompact_univ, isConnected_univ, trivial, trivial⟩

lemma M_closed (p y : X) : IsClosed (⋂₀ 𝒞 p y) := isClosed_sInter fun _ hC => hC.1.isClosed

lemma M_mem (p y : X) : p ∈ ⋂₀ 𝒞 p y ∧ y ∈ ⋂₀ 𝒞 p y :=
  ⟨mem_sInter.2 fun _ hC => hC.2.2.1, mem_sInter.2 fun _ hC => hC.2.2.2⟩

lemma M_connected (p y : X) : IsConnected (⋂₀ 𝒞 p y) :=
  ⟨⟨p, (M_mem p y).1⟩, preconn_sInter _ ⟨_, univ_mem_𝒞 p y⟩ (fun _ h1 _ h2 => 𝒞_inter h1 h2)
    (fun _ hC => hC.1.isClosed) (fun _ hC => hC.2.1.isPreconnected)⟩

def Mh (p y : X) : SubcontinuumHyperspace X :=
  ⟨⟨⋂₀ 𝒞 p y, M_closed p y, ⟨p, (M_mem p y).1⟩⟩, M_connected p y⟩

lemma Mh_spec (p y : X) : p ∈ (Mh p y).val.val ∧ y ∈ (Mh p y).val.val ∧
    ∀ C : Set X, IsCompact C → IsConnected C → p ∈ C → y ∈ C → (Mh p y).val.val ⊆ C :=
  ⟨(M_mem p y).1, (M_mem p y).2, fun _ h1 h2 h3 h4 => sInter_subset_of_mem ⟨h1, h2, h3, h4⟩⟩

/-! ## Non-smoothness -/

lemma not_smooth_at (p a c : X) (s : ℕ → X)
    (hcut : ∀ n, ∀ C : Set X, IsCompact C → IsConnected C → p ∈ C → s n ∈ C → c ∈ C)
    (C0 : Set X) (h0 : IsCompact C0 ∧ IsConnected C0 ∧ p ∈ C0 ∧ a ∈ C0) (hc0 : c ∉ C0) :
    ¬ (∀ (K : ℕ → SubcontinuumHyperspace X) (L' : SubcontinuumHyperspace X),
      (∀ n, p ∈ (K n).val.val ∧ s n ∈ (K n).val.val ∧
        ∀ C : Set X, IsCompact C → IsConnected C → p ∈ C → s n ∈ C → (K n).val.val ⊆ C) →
      (p ∈ L'.val.val ∧ a ∈ L'.val.val ∧
        ∀ C : Set X, IsCompact C → IsConnected C → p ∈ C → a ∈ C → L'.val.val ⊆ C) →
      Tendsto K atTop (𝓝 L')) := by
  intro h
  have ht := h (fun n => Mh p (s n)) (Mh p a) (fun n => Mh_spec p (s n)) (Mh_spec p a)
  set W : Set (VietorisHyperspace X) := {F | F.val ⊆ {c}ᶜ} with hW
  have hWo : IsOpen W :=
    TopologicalSpace.isOpen_generateFrom_of_mem (Or.inl ⟨{c}ᶜ, isOpen_compl_singleton, rfl⟩)
  have hUo : IsOpen (Subtype.val ⁻¹' W : Set (SubcontinuumHyperspace X)) :=
    hWo.preimage continuous_subtypeVal
  have hmem : Mh p a ∈ (Subtype.val ⁻¹' W : Set (SubcontinuumHyperspace X)) := by
    intro x hx hxc
    rw [mem_singleton_iff] at hxc
    subst hxc
    exact hc0 ((Mh_spec p a).2.2 C0 h0.1 h0.2.1 h0.2.2.1 h0.2.2.2 hx)
  obtain ⟨n, hn⟩ := (ht.eventually (hUo.mem_nhds hmem)).exists
  have hc : c ∈ (Mh p (s n)).val.val :=
    mem_sInter.2 fun C hC => hcut n C hC.1 hC.2.1 hC.2.2.1 hC.2.2.2
  exact hn hc rfl

lemma cut {C : Set (ℝ × ℝ)} (hpc : IsPreconnected C) (hCX : C ⊆ Xs) {r0 : ℝ × ℝ}
    (hr0 : r0 ∈ C) (hr0N : r0 ∈ -L) (n : ℕ) (hq : pt 0 (tn n) ∈ C) : A ∈ C := by
  by_contra hA
  have hv : IsOpen (leg (tn n))ᶜ := (leg_compact _).isClosed.isOpen_compl
  have hcover : C ⊆ U n ∪ (leg (tn n))ᶜ := by
    intro r hr
    by_cases hl : r ∈ leg (tn n)
    · left
      obtain ⟨e, h1, -⟩ := mem_leg hl
      have hr1 : r.1 ≠ -1 := by
        intro h; rw [e, h, pt_neg_one] at hr; exact hA hr
      rw [e]; exact pt_mem_U (lt_of_le_of_ne h1 (Ne.symm hr1))
    · right; exact hl
  have hCu : (C ∩ U n).Nonempty := ⟨_, hq, pt_mem_U (by norm_num)⟩
  have hCv : (C ∩ (leg (tn n))ᶜ).Nonempty := by
    refine ⟨r0, hr0, fun hl => ?_⟩
    have h0 := L_inter_negL (leg_sub_L (tn_mem_S n) hl) hr0N
    subst h0
    obtain ⟨e, -, -⟩ := mem_leg hl
    have := congrArg Prod.snd e
    simp only [Prod.snd_zero, Prod.fst_zero, pt_snd, add_zero, one_mul] at this
    exact tn_ne_zero n this.symm
  obtain ⟨r, hr, hru, hrv⟩ := hpc _ _ (U_open n) hv hcover hCu hCv
  exact hrv (U_inter_Xs (hCX hr) hru)

lemma cut_X_right (p : X) (hp : (p : ℝ × ℝ) ∈ -L) (n : ℕ) (hs : pt 0 (tn n) ∈ Xs)
    (C : Set X) (hC : IsConnected C) (hpC : p ∈ C) (hsC : (⟨pt 0 (tn n), hs⟩ : X) ∈ C) :
    (⟨A, A_mem_Xs⟩ : X) ∈ C := by
  have := cut (val_image_preconn.2 hC.isPreconnected) (val_image_sub C) ⟨p, hpC, rfl⟩ hp n
    ⟨_, hsC, rfl⟩
  obtain ⟨z, hz, hzA⟩ := this
  have : z = ⟨A, A_mem_Xs⟩ := Subtype.ext hzA
  rwa [← this]

lemma negA_mem_Xs : -A ∈ Xs := Or.inr (by rw [Set.mem_neg, neg_neg]; exact A_mem_L)

lemma cut_X_left (p : X) (hp : (p : ℝ × ℝ) ∈ L) (n : ℕ) (hs : -pt 0 (tn n) ∈ Xs)
    (C : Set X) (hC : IsConnected C) (hpC : p ∈ C) (hsC : (⟨-pt 0 (tn n), hs⟩ : X) ∈ C) :
    (⟨-A, negA_mem_Xs⟩ : X) ∈ C := by
  set D : Set (ℝ × ℝ) := ((↑) : X → ℝ × ℝ) '' C
  have hD : IsPreconnected D := val_image_preconn.2 hC.isPreconnected
  have := cut (preconn_neg hD) (neg_sub_Xs (val_image_sub C))
    (r0 := -(p : ℝ × ℝ)) (by rw [Set.mem_neg, neg_neg]; exact ⟨p, hpC, rfl⟩)
    (by rw [Set.mem_neg, neg_neg]; exact hp) n
    (by rw [Set.mem_neg]; exact ⟨_, hsC, rfl⟩)
  rw [Set.mem_neg] at this
  obtain ⟨z, hz, hzA⟩ := this
  have : z = ⟨-A, negA_mem_Xs⟩ := Subtype.ext hzA
  rwa [← this]

lemma tendsto_pt : Tendsto (fun n : ℕ => pt 0 (tn n)) atTop (𝓝 0) := by
  have h1 : Continuous (fun t : ℝ => pt 0 t) := by unfold pt; fun_prop
  have h2 := (h1.tendsto 0).comp tendsto_one_div_add_atTop_nhds_zero_nat
  rw [pt_zero_zero] at h2
  exact h2

lemma pt_tn_mem_L (n : ℕ) : pt 0 (tn n) ∈ L := pt_mem_Lc ⟨by norm_num, le_rfl⟩ (tn_mem_S n)

lemma preimage_C0 {K : Set (ℝ × ℝ)} (hK : IsCompact K) (hKp : IsPreconnected K) (hKX : K ⊆ Xs)
    (p : X) (hp : (p : ℝ × ℝ) ∈ K) :
    IsCompact (((↑) : X → ℝ × ℝ) ⁻¹' K) ∧ IsConnected (((↑) : X → ℝ × ℝ) ⁻¹' K) := by
  have hK'img : ((↑) : X → ℝ × ℝ) '' (((↑) : X → ℝ × ℝ) ⁻¹' K) = K := by
    rw [Subtype.image_preimage_coe]; exact inter_eq_right.2 hKX
  exact ⟨(hK.isClosed.preimage continuous_subtypeVal).isCompact,
    ⟨⟨p, hp⟩, val_image_preconn.1 (by rw [hK'img]; exact hKp)⟩⟩

/-- Verified resolution of TBE-OP-4036. -/
public theorem disproved : ¬ Lewis157BellamyDendroidStrictPointTAsymmetryImpliesSmooth := by
  intro h
  obtain ⟨-, p, hp⟩ := h X isDendroid_X spta
  rcases p.property with hpL | hpN
  · -- `p` in the left fan: legs of the right fan converge to the origin through `B = -A`
    have hsX : ∀ n, -pt 0 (tn n) ∈ Xs := fun n =>
      Or.inr (by rw [Set.mem_neg, neg_neg]; exact pt_tn_mem_L n)
    let s : ℕ → X := fun n => ⟨-pt 0 (tn n), hsX n⟩
    let a : X := ⟨0, zero_mem_Xs⟩
    have hs : Tendsto s atTop (𝓝 a) := by
      apply tendsto_subtype_rng.2
      have := (continuous_neg.tendsto (0 : ℝ × ℝ)).comp tendsto_pt
      rw [neg_zero] at this
      exact this
    obtain ⟨hc1, hc2⟩ := preimage_C0 (Lc_compact 0) (Lc_preconnected 0) L_sub_Xs p hpL
    refine not_smooth_at p a ⟨-A, negA_mem_Xs⟩ s
      (fun n C _ hC hpC hsC => cut_X_left p hpL n (hsX n) C hC hpC hsC)
      _ ⟨hc1, hc2, hpL, zero_mem_L⟩ ?_ (hp s a hs)
    intro hA
    have := (L_bounds hA).2.1
    simp only [A, Prod.neg_mk, neg_neg, neg_zero] at this
    linarith
  · -- `p` in the right fan: legs of the left fan converge to the origin through `A`
    have hsX : ∀ n, pt 0 (tn n) ∈ Xs := fun n => Or.inl (pt_tn_mem_L n)
    let s : ℕ → X := fun n => ⟨pt 0 (tn n), hsX n⟩
    let a : X := ⟨0, zero_mem_Xs⟩
    have hs : Tendsto s atTop (𝓝 a) := tendsto_subtype_rng.2 tendsto_pt
    obtain ⟨hc1, hc2⟩ :=
      preimage_C0 (compact_neg (Lc_compact 0)) (preconn_neg (Lc_preconnected 0)) negL_sub_Xs p hpN
    refine not_smooth_at p a ⟨A, A_mem_Xs⟩ s
      (fun n C _ hC hpC hsC => cut_X_right p hpN n (hsX n) C hC hpC hsC)
      _ ⟨hc1, hc2, hpN, zero_mem_negL⟩ ?_ (hp s a hs)
    intro hA
    have := (negL_bounds hA).1
    simp only [A, Left.nonneg_neg_iff] at this
    linarith

end

end TopologyByExample.OpenProblems.Solutions.TbeOp4036

end _Consolidated_007

-- Source: TbeOp4600.lean
section _Consolidated_008

/-!
# Equicontinuous approximate right inverses give a right inverse

Problem TBE-OP-4600 (Boxer, Lewis's Problem 58) asks: if `f : X → Y` is a continuous surjection
between compact metric spaces and continuous maps `gₙ : Y → X` satisfy
`dist (f (gₙ y)) y < 1 / (n + 1)` and form a uniformly equicontinuous family, must `f` have a
continuous right inverse? The answer is yes.

Fix an ultrafilter `𝒰` on `ℕ` finer than `atTop`. By compactness of `X`, for each `y` the points
`gₙ y` converge along `𝒰` to a point `h y`. Equicontinuity passes to the limit, so `h` is
uniformly continuous, and `f (h y)` is the limit along `𝒰` of `f (gₙ y)`, which tends to `y`.
Neither the surjectivity of `f` nor the compactness of `Y` is needed. The answer is elementary
for the question as printed.

## References and sources

* E. Pearl (ed.), *Problems from Topology Proceedings*, Topology Atlas, 2003, W. Lewis,
  "Continuum theory problems", Problems 57–58 and the notes to Problem 57, p. 171, and the
  definition of an `r`-mapping on p. 172 (read).

The question uses an arbitrary null sequence `εₙ` instead of `1 / (n + 1)`; passing to a
subsequence reduces it to this form. The argument
(an Arzelà–Ascoli type limit) was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked
for help on this problem, and checked by the agents and by Lean. Not claimed as new; not checked
by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4600

/-- The answer to Boxer's question is positive. -/
theorem proved : PearlTopologyProceedings2.Lewis58BoxerEquicontinuousAriMapIsRMap := by
  intro X Y _ _ f g hX hY hf _ hg happrox hequi
  let 𝒰 : Ultrafilter ℕ := Ultrafilter.of atTop
  have h𝒰 : (𝒰 : Filter ℕ) ≤ atTop := Ultrafilter.of_le atTop
  have hlim : ∀ y, ∃ x, Tendsto (fun n => g n y) 𝒰 (𝓝 x) := fun y => by
    obtain ⟨x, -, hx⟩ := isCompact_univ.ultrafilter_le_nhds (𝒰.map fun n => g n y)
      (by simp only [Ultrafilter.coe_map, principal_univ, le_top])
    exact ⟨x, hx⟩
  choose h hh using hlim
  refine ⟨h, ?_, fun y => ?_⟩
  · refine (Metric.uniformContinuous_iff.2 fun ε hε => ?_).continuous
    obtain ⟨δ, hδ, hδ'⟩ := hequi (ε / 2) (half_pos hε)
    refine ⟨δ, hδ, fun {y z} hyz => ?_⟩
    have hd : Tendsto (fun n => dist (g n y) (g n z)) 𝒰 (𝓝 (dist (h y) (h z))) :=
      (hh y).dist (hh z)
    have : dist (h y) (h z) ≤ ε / 2 :=
      le_of_tendsto hd (Eventually.of_forall fun n => (hδ' n y z hyz).le)
    linarith
  · have h1 : Tendsto (fun n => f (g n y)) 𝒰 (𝓝 (f (h y))) :=
      (hf.tendsto _).comp (hh y)
    have h2 : Tendsto (fun n => f (g n y)) atTop (𝓝 y) := by
      rw [tendsto_iff_dist_tendsto_zero]
      refine squeeze_zero (fun n => dist_nonneg) (fun n => (happrox n y).le)
        tendsto_one_div_add_atTop_nhds_zero_nat
    exact tendsto_nhds_unique h1 (h2.mono_left h𝒰)

end TopologyByExample.OpenProblems.Solutions.TbeOp4600

end
end _Consolidated_008

-- Source: TbeOp3879.lean
section _Consolidated_009

/-!
# A non-metrizable Eberlein–Grothendieck space with a uniform base

The Arhangel'skii survey in Pearl (ed.), *Problems from Topology Proceedings* (Topology Atlas,
2003), From §4.4, p. 129, asks: "Is every EG-space having a uniform basis metrizable?" The
answer is no. The space of left vertices, right vertices and edges of
`TopologyByExample.OpenProblems.Solutions.EgUniformBase` embeds in `C_p(K)` for the one-point
compactification `K` of a discrete space and has a uniform base, but it is not normal, hence not
metrizable. No published source recording this answer was found.

The construction was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on
this problem, and checked by the agents and by Lean. Not claimed as new. Not checked by a
human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3879

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Solutions.EgUniformBase

/-- Not every Eberlein–Grothendieck space with a uniform base is metrizable. -/
theorem disproved : ¬ PearlTopologyProceedings2.ArhangelskiiS44EgSpaceUniformBaseMetrizable :=
  fun h => not_metrizableSpace (h Pt isEgSpace hasUniformBase)

end TopologyByExample.OpenProblems.Solutions.TbeOp3879

end
end _Consolidated_009

-- Source: TbeOp3880.lean
section _Consolidated_010

/-!
# A metacompact nonparacompact Eberlein–Grothendieck space

The Arhangel'skii survey in Pearl (ed.), *Problems from Topology Proceedings* (Topology Atlas,
2003), From §4.4, p. 129, asks: "Are there metacompact nonparacompact EG-spaces?" The answer
is yes. The space of left vertices, right vertices and edges of
`TopologyByExample.OpenProblems.Solutions.EgUniformBase` embeds in `C_p(K)` for the one-point
compactification `K` of a discrete space, is metacompact, and is a Hausdorff space that is not
normal, hence not paracompact. No published source recording this answer was found.

The construction was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on
this problem, and checked by the agents and by Lean. Not claimed as new. Not checked by a
human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3880

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Solutions.EgUniformBase

/-- There is a metacompact nonparacompact Eberlein–Grothendieck space. -/
theorem proved : PearlTopologyProceedings2.ArhangelskiiS44MetacompactNonparacompactEgSpace :=
  ⟨Pt, inferInstance, isEgSpace, metacompactSpace, not_paracompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3880

end
end _Consolidated_010

-- Source: TbeOp2647.lean
section _Consolidated_011

/-!
# TBE-OP-2647: compacta containing `ℕ*` or a point of countable `π`-character

TBE-OP-2647 (Rudin's problem B3, attributed to Smirnov) asks whether every nonempty compact
Hausdorff space contains a copy of `ℕ* = βℕ ∖ ℕ` or a point of countable `π`-character; the
catalogue records it as the question whether this is consistent with ZFC. The statement is
equivalent to the continuum hypothesis. Šapirovskiĭ (Russian Math. Surveys 35:3 (1980),
Corollary 1′) states this equivalence with `βℕ` in place of `ℕ*`; the two forms agree, since each
of `βℕ` and `ℕ*` embeds in the other.

* Under CH it holds: this is Šapirovskiĭ's theorem, through his mapping theorem onto
  `[0,1]^{ω₁}` (`of_ch`).
* Without CH it fails: the Cantor cube `2^{ω₁}` has no point of countable `π`-character, and it
  contains no copy of `ℕ*`, since an almost disjoint family of size `𝔠` gives `𝔠` pairwise
  disjoint nonempty open subsets of `ℕ*`, each containing the trace of a different basic open
  subset of the cube, while the cube has only `ℵ₁` basic open sets (`not_of_not_ch`). This is a
  direct argument for the `ℕ*` form of this half of Šapirovskiĭ's equivalence.

So the statement is equivalent to CH (`iff_ch`), and through the library's certificate for CH it is
expressed, in the ambient universe `ZFSet.{0}`, by a sentence of set theory independent of ZFC
(`independentOfZFC`). In particular the consistency question has a positive answer.

## Main results

* `continuum_le_mk_of_isEmbedding`: if `ℕ*` embeds in a Cantor cube `ι → Bool` with `ι` infinite,
  then `𝔠 ≤ #ι`.
* `of_ch`, `not_of_not_ch`, `iff_ch`.
* `independentOfZFC`, `consistentWithZFC`, `split`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2647

open Set Topology Cardinal TopologyByExample.Forcing TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.PearlTopologyProceedings2

/-! ### An almost disjoint family of size continuum -/

/-- The codes of the finite initial segments of a binary sequence `x`. For distinct `x` these sets
are almost disjoint. -/
def prefixCodes (x : ℕ → Bool) : Set ℕ :=
  range fun n : ℕ ↦ Encodable.encode (List.ofFn fun i : Fin n ↦ x i)

/-- Each set `prefixCodes x` is infinite. -/
theorem prefixCodes_infinite (x : ℕ → Bool) : (prefixCodes x).Infinite := by
  refine infinite_range_of_injective fun n m h ↦ ?_
  simpa only [List.length_ofFn] using congrArg List.length (Encodable.encode_injective h)

/-- For distinct `x` and `y`, `prefixCodes x` and `prefixCodes y` have finite intersection. -/
theorem prefixCodes_inter_finite {x y : ℕ → Bool} (hxy : x ≠ y) :
    (prefixCodes x ∩ prefixCodes y).Finite := by
  obtain ⟨k, hk⟩ := Function.ne_iff.1 hxy
  refine ((Finset.range (k + 1)).finite_toSet.image
    fun n : ℕ ↦ Encodable.encode (List.ofFn fun i : Fin n ↦ x i)).subset ?_
  rintro _ ⟨⟨n, rfl⟩, ⟨m, hm⟩⟩
  refine ⟨n, ?_, rfl⟩
  have h := Encodable.encode_injective hm
  have hnm : m = n := by simpa only [List.length_ofFn] using congrArg List.length h
  subst hnm
  have hfun := List.ofFn_injective h
  simp only [Finset.coe_range, mem_Iio]
  by_contra hlt
  exact hk (congrFun hfun ⟨k, by omega⟩).symm

/-! ### `ℕ*` -/

/-- An infinite subset of `ℕ` belongs to some free ultrafilter. -/
theorem exists_mem_of_infinite {A : Set ℕ} (hA : A.Infinite) :
    ∃ u : BetaNatRemainder, A ∈ (u.val : Filter ℕ) := by
  have : (Filter.cofinite ⊓ Filter.principal A).NeBot :=
    Filter.cofinite_inf_principal_neBot_iff.2 hA
  have hle := Ultrafilter.of_le (Filter.cofinite ⊓ Filter.principal A)
  exact ⟨⟨Ultrafilter.of _, hle.trans inf_le_left⟩,
    Filter.le_principal_iff.1 (hle.trans inf_le_right)⟩

/-- Two sets with finite intersection do not both belong to a free ultrafilter. -/
theorem not_mem_and_mem_of_inter_finite {A B : Set ℕ} (hAB : (A ∩ B).Finite)
    (u : BetaNatRemainder) : ¬ (A ∈ (u.val : Filter ℕ) ∧ B ∈ (u.val : Filter ℕ)) := by
  rintro ⟨hA, hB⟩
  have hc : (A ∩ B)ᶜ ∈ (u.val : Filter ℕ) := u.property hAB.compl_mem_cofinite
  obtain ⟨n, ⟨hnA, hnB⟩, hn⟩ :=
    Filter.nonempty_of_mem (Filter.inter_mem (Filter.inter_mem hA hB) hc)
  exact hn ⟨hnA, hnB⟩

/-- The sets `{u ∈ ℕ* | A ∈ u}` are open. -/
theorem isOpen_setOf_mem (A : Set ℕ) :
    IsOpen {u : BetaNatRemainder | A ∈ (u.val : Filter ℕ)} :=
  (ultrafilter_isOpen_basic A).preimage continuous_subtypeVal

/-! ### `ℕ*` does not embed in a small Cantor cube -/

/-- The basic clopen subset of a Cantor cube fixing the coordinates listed in `G`. -/
def cylinder {ι : Type} (G : Finset (ι × Bool)) : Set (ι → Bool) :=
  {y | ∀ p ∈ G, y p.1 = p.2}

/-- If `ℕ*` embeds in the Cantor cube `ι → Bool` with `ι` infinite, then `𝔠 ≤ #ι`: the `𝔠`
pairwise disjoint nonempty open sets of `ℕ*` coming from an almost disjoint family give
distinct basic open sets of the cube. -/
theorem continuum_le_mk_of_isEmbedding {ι : Type} [Infinite ι] {e : BetaNatRemainder → ι → Bool}
    (he : IsEmbedding e) : 𝔠 ≤ #ι := by
  classical
  have key : ∀ x : ℕ → Bool, ∃ G : Finset (ι × Bool), ∃ u : BetaNatRemainder,
      e u ∈ cylinder G ∧ e ⁻¹' cylinder G ⊆ {v | prefixCodes x ∈ (v.val : Filter ℕ)} := by
    intro x
    obtain ⟨u, hu⟩ := exists_mem_of_infinite (prefixCodes_infinite x)
    obtain ⟨V, hV, hVe⟩ := he.isInducing.isOpen_iff.1 (isOpen_setOf_mem (prefixCodes x))
    have heu : e u ∈ V := by
      change u ∈ e ⁻¹' V
      rw [hVe]
      exact hu
    obtain ⟨I, w, hw, hIV⟩ := isOpen_pi_iff.1 hV (e u) heu
    refine ⟨I.image fun i ↦ (i, e u i), u, ?_, ?_⟩
    · intro p hp
      obtain ⟨i, -, rfl⟩ := Finset.mem_image.1 hp
      rfl
    · intro v hv
      rw [← hVe]
      refine hIV fun i hi ↦ ?_
      have := hv (i, e u i) (Finset.mem_image.2 ⟨i, hi, rfl⟩)
      simp only at this
      rw [this]
      exact (hw i hi).2
  choose g u hu hsub using key
  have hinj : Function.Injective g := by
    intro x y hxy
    by_contra hne
    refine not_mem_and_mem_of_inter_finite (prefixCodes_inter_finite hne) (u x) ⟨?_, ?_⟩
    · exact hsub x (hu x)
    · exact hsub y (show e (u x) ∈ cylinder (g y) from hxy ▸ hu x)
  calc 𝔠 = #(ℕ → Bool) := by simp only [mk_pi, mk_fintype, Fintype.card_bool, Nat.cast_ofNat,
      prod_const, lift_eq_id, id_eq, mk_eq_aleph0, two_power_aleph0]
    _ ≤ #(Finset (ι × Bool)) := mk_le_of_injective hinj
    _ = #ι := by
      rw [mk_finset_of_infinite, mk_prod, lift_id, lift_id, mk_bool]
      exact Cardinal.mul_eq_left (aleph0_le_mk ι)
        (Cardinal.ofNat_lt_aleph0.le.trans (aleph0_le_mk ι)) two_ne_zero

/-! ### The equivalence with CH -/

/-- The type `OmegaOne` of countable ordinals has cardinality `ℵ₁`. -/
theorem mk_omegaOne : #OmegaOne = aleph 1 := by
  change #(Ordinal.omega 1).ToType = _
  rw [mk_toType, Ordinal.card_omega]

/-- Under CH every nonempty compact Hausdorff space contains `ℕ*` or a point of countable
`π`-character (Šapirovskiĭ). -/
theorem of_ch (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    RudinB3CompactContainsBetaNatRemainderOrCountablePiChar := by
  intro X _ hne _ _
  exact Sapirovskii.exists_isEmbedding_betaNatRemainder_or_topPiCharacterAt_le_aleph0 h

/-- Without CH the Cantor cube `2^{ω₁}` contains neither `ℕ*` nor a point of countable
`π`-character. -/
theorem not_of_not_ch (h : ¬ Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ RudinB3CompactContainsBetaNatRemainderOrCountablePiChar := by
  intro hP
  have hlt : ℵ₀ < #OmegaOne := mk_omegaOne ▸ aleph0_lt_aleph_one
  rcases hP (OmegaOne → Bool) ⟨fun _ ↦ false⟩ inferInstance inferInstance with ⟨e, he⟩ | ⟨x, hx⟩
  · have : Infinite OmegaOne := infinite_iff.2 hlt.le
    exact h (le_antisymm (mk_omegaOne ▸ continuum_le_mk_of_isEmbedding he)
      aleph_one_le_continuum)
  · exact absurd (hx.trans_lt hlt)
      (not_lt.2 (Sapirovskii.le_topPiCharacterAt_cantorCube hlt x))

/-- TBE-OP-2647 is equivalent to the continuum hypothesis. -/
theorem iff_ch :
    RudinB3CompactContainsBetaNatRemainderOrCountablePiChar ↔
      Cardinal.continuum.{0} = Cardinal.aleph 1 :=
  ⟨fun hP ↦ by_contra fun h ↦ not_of_not_ch h hP, of_ch⟩

/-- TBE-OP-2647 is expressed, in the ambient universe `ZFSet.{0}`, by a sentence of set theory
(the library's sentence for CH) that holds in one countable transitive model of ZFC and fails in
another. -/
def independentOfZFC :
    IndependentOfZFC RudinB3CompactContainsBetaNatRemainderOrCountablePiChar :=
  chIndependentOfZFC.congr iff_ch.symm

/-- TBE-OP-2647 is expressed, in the ambient universe `ZFSet.{0}`, by a sentence of set theory
that holds in a countable transitive model of ZFC: the consistency question has a positive
answer. -/
def consistentWithZFC :
    ConsistentWithZFC RudinB3CompactContainsBetaNatRemainderOrCountablePiChar :=
  independentOfZFC.toConsistentWithZFC

/-- TBE-OP-2647 holds under CH and fails under its negation, both certified consistent with
ZFC. -/
def split :
    SplitByConsistentHypotheses RudinB3CompactContainsBetaNatRemainderOrCountablePiChar :=
  .ofIndependent chIndependentOfZFC of_ch not_of_not_ch

end TopologyByExample.OpenProblems.Solutions.TbeOp2647

end
end _Consolidated_011

-- Source: TbeOp3796.lean
section _Consolidated_012

/-!
# TBE-OP-3796: a reduced extremally disconnected compactum of uncountable cellularity

Arhangel'skii (survey in *Topology Proceedings*, 2003, §3.3, p. 127) asks whether every *reduced*
extremally disconnected compact Hausdorff space `X` has countable cellularity; here `X` is reduced
when every nonempty clopen subspace has the same algebraic weight `n(X)` as `X`, the least size of
a family of clopen sets that generates all clopen sets under complements and closures of unions.

The answer, for the question as catalogued, is no. Let `D` be a discrete space of size `𝔠`, let
`C = 2^ℕ` be the Cantor set, and let `X` be the Stone space of the regular open algebra of
`D × C` (the Gleason cover of `D × C`). It is extremally disconnected, compact and Hausdorff. The
basic clopen sets of the points `{d} × C` form `𝔠` pairwise disjoint nonempty open sets, so
`c(X) = 𝔠`. On the other hand, every nonempty clopen subspace `V` of `X` has `n(V) = ℵ₀`:

* the countably many basic clopen sets of `A_n × C` and `D × B_k`, where `A_n ⊆ D` and `B_k ⊆ C`
  are the sets of sequences with `n`-th (`k`-th) term `true`, generate: the clopen set of a cell
  `{d} × [s]` is the interior of the intersection of countably many generators and complements of
  generators, and every clopen set is the closure of the union of the cells inside it;
* no finite family generates, because the regular open algebra of `D × C` has no atoms.

In Boolean-algebra terms, `X` is the Stone space of the product of `𝔠` copies of the regular open
algebra of the Cantor set, a complete atomless Boolean algebra that is countably completely
generated but not ccc. The argument is a short one of our own from these standard facts about
complete Boolean algebras; no published reference recording this answer to the question was found,
and it is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.PearlTopologyProceedings2
open TopologyByExample.OpenProblems.Solutions.TbeOp0265

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3796

/-! ### Generation of clopen sets -/

section Generation

variable {Y : Type} [TopologicalSpace Y]

/-- A family `γ` of sets *generates* the clopen sets of `Y` if every family containing `γ` and
closed under complements and closures of unions contains every clopen set. This is the
generation condition in the definition of `edAlgebraicWeight`. -/
def Generates (γ : Set (Set Y)) : Prop :=
  ∀ V : Set Y, IsClopen V → ∀ ℬ : Set (Set Y),
    (∀ U ∈ γ, U ∈ ℬ) → (∀ U ∈ ℬ, Uᶜ ∈ ℬ) → (∀ Λ ⊆ ℬ, closure (⋃₀ Λ) ∈ ℬ) → V ∈ ℬ

/-- A finite family of clopen sets that does not separate two points `a, b` cannot generate a
clopen set containing `a` but not `b`. -/
theorem not_generates_of_finite {γ : Set (Set Y)} (hγ : γ.Finite) (hγc : ∀ U ∈ γ, IsClopen U)
    {a b : Y} {C : Set Y} (hC : IsClopen C) (hab : ∀ U ∈ γ, (a ∈ U ↔ b ∈ U)) (ha : a ∈ C)
    (hb : b ∉ C) : ¬ Generates γ := by
  intro hgen
  let R : Y → Y → Prop := fun x y ↦ ∀ U ∈ γ, (x ∈ U ↔ y ∈ U)
  let ℬ : Set (Set Y) := {S | ∀ x y, R x y → x ∈ S → y ∈ S}
  have hR_symm : ∀ {x y}, R x y → R y x := fun h U hU ↦ (h U hU).symm
  have hcls : ∀ x, IsOpen {y | R x y} := by
    intro x
    have : {y | R x y} = ⋂ U ∈ γ, {y | x ∈ U ↔ y ∈ U} := by ext y; simp only [mem_ofPred_eq,
        mem_iInter, R]
    rw [this]
    refine hγ.isOpen_biInter fun U hU ↦ ?_
    by_cases hx : x ∈ U
    · have : {y | x ∈ U ↔ y ∈ U} = U := by ext; simp only [hx, true_iff, ofPred_mem_eq]
      rw [this]; exact (hγc U hU).isOpen
    · have : {y | x ∈ U ↔ y ∈ U} = Uᶜ := by ext; simp only [hx, false_iff, mem_ofPred_eq,
        mem_compl_iff]
      rw [this]; exact (hγc U hU).isClosed.isOpen_compl
  have hopen : ∀ S ∈ ℬ, IsOpen S := by
    intro S hS
    refine isOpen_iff_forall_mem_open.2 fun x hx ↦ ⟨{y | R x y}, fun y hy ↦ hS x y hy hx,
      hcls x, fun U _ ↦ Iff.rfl⟩
  have hcompl : ∀ S ∈ ℬ, Sᶜ ∈ ℬ := fun S hS x y hxy hx hy ↦ hx (hS y x (hR_symm hxy) hy)
  have hmem := hgen C hC ℬ (fun U hU x y hxy hx ↦ (hxy U hU).1 hx) hcompl (fun Λ hΛ ↦ by
    have hU : ⋃₀ Λ ∈ ℬ := by
      rintro x y hxy ⟨S, hS, hx⟩
      exact ⟨S, hS, hΛ hS x y hxy hx⟩
    have hcl : IsClosed (⋃₀ Λ) := by
      rw [← isOpen_compl_iff]; exact hopen _ (hcompl _ hU)
    rw [hcl.closure_eq]; exact hU)
  exact hb (hmem a b hab ha)

/-- If every nonempty open set of a nonempty space is split by a clopen set, then every generating
family of clopen sets is infinite. -/
theorem aleph0_le_of_split [Nonempty Y]
    (hsplit : ∀ O : Set Y, IsOpen O → O.Nonempty →
      ∃ C, IsClopen C ∧ (O ∩ C).Nonempty ∧ (O \ C).Nonempty)
    (γ : Set (Set Y)) (hγc : ∀ U ∈ γ, IsClopen U) (hgen : Generates γ) : ℵ₀ ≤ #γ := by
  by_contra h
  have hγ : γ.Finite := Cardinal.lt_aleph0_iff_set_finite.1 (not_le.1 h)
  obtain ⟨x⟩ := ‹Nonempty Y›
  have hO : IsOpen {y | ∀ U ∈ γ, (x ∈ U ↔ y ∈ U)} := by
    have : {y | ∀ U ∈ γ, (x ∈ U ↔ y ∈ U)} = ⋂ U ∈ γ, {y | x ∈ U ↔ y ∈ U} := by ext y; simp only [
        mem_ofPred_eq, mem_iInter]
    rw [this]
    refine hγ.isOpen_biInter fun U hU ↦ ?_
    by_cases hx : x ∈ U
    · have : {y | x ∈ U ↔ y ∈ U} = U := by ext; simp only [hx, true_iff, ofPred_mem_eq]
      rw [this]; exact (hγc U hU).isOpen
    · have : {y | x ∈ U ↔ y ∈ U} = Uᶜ := by ext; simp only [hx, false_iff, mem_ofPred_eq,
        mem_compl_iff]
      rw [this]; exact (hγc U hU).isClosed.isOpen_compl
  obtain ⟨C, hC, ⟨a, ha, haC⟩, ⟨b, hb, hbC⟩⟩ :=
    hsplit {y | ∀ U ∈ γ, (x ∈ U ↔ y ∈ U)} hO ⟨x, fun U _ ↦ Iff.rfl⟩
  exact not_generates_of_finite hγ hγc hC (fun U hU ↦ (ha U hU).symm.trans (hb U hU)) haC hbC
    hgen

/-- A family `γ` generates if there is a family of "cells", each the interior of an intersection
of members of `γ` and complements of members of `γ`, such that every clopen set is the closure of
the union of the cells it contains. -/
theorem generates_of_cells {γ : Set (Set Y)} (𝒦 : Set (Set Y))
    (hK : ∀ K ∈ 𝒦, ∃ 𝒢 : Set (Set Y), (∀ G ∈ 𝒢, G ∈ γ ∨ Gᶜ ∈ γ) ∧ K = interior (⋂₀ 𝒢))
    (hC : ∀ C : Set Y, IsClopen C → C = closure (⋃₀ {K | K ∈ 𝒦 ∧ K ⊆ C})) : Generates γ := by
  intro V hV ℬ h1 h2 h3
  have hK' : ∀ K ∈ 𝒦, K ∈ ℬ := by
    intro K hK𝒦
    obtain ⟨𝒢, h𝒢, rfl⟩ := hK K hK𝒦
    have : interior (⋂₀ 𝒢) = (closure (⋃₀ (compl '' 𝒢)))ᶜ := by
      rw [← compl_sInter, closure_compl, compl_compl]
    rw [this]
    refine h2 _ (h3 _ ?_)
    rintro _ ⟨G, hG, rfl⟩
    rcases h𝒢 G hG with h | h
    · exact h2 _ (h1 _ h)
    · exact h1 _ h
  rw [hC V hV]
  exact h3 _ fun K hK ↦ hK' K hK.1

/-- A space split by clopen sets and generated by a countable family of clopen sets has algebraic
weight `ℵ₀`. -/
theorem edAlgebraicWeight_eq_aleph0 [Nonempty Y]
    (hsplit : ∀ O : Set Y, IsOpen O → O.Nonempty →
      ∃ C, IsClopen C ∧ (O ∩ C).Nonempty ∧ (O \ C).Nonempty)
    {γ : Set (Set Y)} (hγ : γ.Countable) (hγc : ∀ U ∈ γ, IsClopen U) (hgen : Generates γ) :
    edAlgebraicWeight Y = ℵ₀ := by
  have hmem : #γ ∈ {κ : Cardinal.{0} | ∃ γ : Set (Set Y), #γ = κ ∧ (∀ U ∈ γ, IsClopen U) ∧
      Generates γ} := ⟨γ, rfl, hγc, hgen⟩
  refine le_antisymm ((csInf_le' hmem).trans
    (Cardinal.mk_le_aleph0_iff.2 hγ.to_subtype)) (le_csInf ⟨_, hmem⟩ ?_)
  rintro κ ⟨γ', rfl, h1, h2⟩
  exact aleph0_le_of_split hsplit γ' h1 h2

end Generation

/-! ### The space -/

/-- A discrete space whose points are the binary sequences. -/
@[ext]
structure D : Type where
  /-- The underlying binary sequence. -/
  val : ℕ → Bool

instance : TopologicalSpace D := ⊥

instance : DiscreteTopology D := ⟨rfl⟩

/-- The product of the discrete space `D` with the Cantor set. -/
abbrev Q : Type := D × (ℕ → Bool)

/-- The Stone space of the regular open algebra of `Q`: our reduced extremally disconnected
compactum of uncountable cellularity. -/
abbrev X : Type := RegularOpenStone Q

local notation "RegOpen" => TopologyByExample.OpenProblems.Solutions.TbeOp0265.RegOpen

/-- The coordinate functions of `Q`: `inl n` reads the `n`-th term of the discrete coordinate and
`inr k` the `k`-th term of the Cantor coordinate. -/
def P : ℕ ⊕ ℕ → Q → Bool
  | .inl n, q => q.1.val n
  | .inr k, q => q.2 k

/-- Each coordinate function is continuous. -/
theorem continuous_P (j : ℕ ⊕ ℕ) : Continuous (P j) := by
  cases j with
  | inl n => exact (continuous_of_discreteTopology (f := fun d : D ↦ d.val n)).comp continuous_fst
  | inr k => exact (continuous_apply k).comp continuous_snd

/-- A clopen set, as a regular open set. -/
def rc (s : Set Q) (hs : IsClopen s) : RegOpen Q :=
  ⟨s, by rw [hs.isClosed.closure_eq, hs.isOpen.interior_eq]⟩

/-- The points of `Q` on which the coordinate `j` takes the value `b`. -/
def fib (j : ℕ ⊕ ℕ) (b : Bool) : Set Q := {q | P j q = b}

/-- The fibres of a coordinate function are clopen. -/
theorem isClopen_fib (j : ℕ ⊕ ℕ) (b : Bool) : IsClopen (fib j b) :=
  (isClopen_discrete {b}).preimage (continuous_P j)

/-- The regular open set `fib j b`. -/
def A (j : ℕ ⊕ ℕ) (b : Bool) : RegOpen Q := rc (fib j b) (isClopen_fib j b)

/-- A point of `X` contains `fib j b` exactly when it assigns the value `b` to `fib j true`. -/
theorem map_A_iff (f : X) (j : ℕ ⊕ ℕ) (b : Bool) :
    f.val (A j b) = true ↔ f.val (A j true) = b := by
  cases b with
  | true => exact Iff.rfl
  | false =>
    have : f.val (A j false) = f.val (RegOpen.compl (A j true)) := by
      refine RegularOpenStone.map_eq_of_val_eq f ?_
      change fib j false = interior (fib j true)ᶜ
      rw [(isClopen_fib j true).isClosed.isOpen_compl.interior_eq]
      ext q; simp only [fib, mem_ofPred_eq, mem_compl_iff, Bool.not_eq_true]
    rw [this, RegularOpenStone.map_compl]
    cases f.val (A j true) <;> simp

/-- The cell of `q₀` cut out by the coordinates in `J`. -/
def cell (q₀ : Q) (J : Set (ℕ ⊕ ℕ)) : Set Q := {q | ∀ j ∈ J, P j q = P j q₀}

/-- Cells are closed. -/
theorem isClosed_cell (q₀ : Q) (J : Set (ℕ ⊕ ℕ)) : IsClosed (cell q₀ J) := by
  have : cell q₀ J = ⋂ j ∈ J, {q | P j q = P j q₀} := by ext; simp only [cell, Sum.forall,
      mem_ofPred_eq, mem_iInter]
  rw [this]
  exact isClosed_biInter fun j _ ↦ isClosed_eq (continuous_P j) continuous_const

/-- **Cells.** The basic clopen set of a clopen cell is the interior of an intersection of
generators and complements of generators. -/
theorem basic_cell_eq (q₀ : Q) (J : Set (ℕ ⊕ ℕ)) (h : IsClopen (cell q₀ J)) :
    RegularOpenStone.basic (rc _ h) =
      interior (⋂ j ∈ J, {f : X | f.val (A j true) = P j q₀}) := by
  apply subset_antisymm
  · refine (RegularOpenStone.isClopen_basic _).isOpen.subset_interior_iff.2 fun f hf ↦
      mem_iInter₂.2 fun j hj ↦ ?_
    rw [mem_ofPred_eq, ← map_A_iff]
    exact RegularOpenStone.map_mono f (U := rc _ h) (V := A j (P j q₀))
      (fun q (hq : q ∈ cell q₀ J) ↦ (hq j hj : q ∈ fib j (P j q₀))) hf
  · intro f hf
    obtain ⟨U, hfU, hU⟩ := RegularOpenStone.exists_basic_subset isOpen_interior hf
    refine RegularOpenStone.map_mono f (fun q hq j hj ↦ ?_) hfU
    obtain ⟨g, hg⟩ :=
      RegularOpenStone.exists_of_nonempty (U := RegOpen.inf U (A j (P j q)))
        ⟨q, hq, rfl⟩
    simp only [RegularOpenStone.map_inf, Bool.and_eq_true] at hg
    have h1 : g.val (A j true) = P j q₀ := mem_iInter₂.1 (interior_subset (hU hg.1)) j hj
    have h2 : g.val (A j true) = P j q := (map_A_iff g j _).1 hg.2
    exact h2.symm.trans h1

/-- The coordinates fixing the discrete coordinate and the Cantor coordinates in `F`. -/
def J (F : Finset ℕ) : Set (ℕ ⊕ ℕ) := range Sum.inl ∪ Sum.inr '' (F : Set ℕ)

/-- The cell `cell q₀ (J F)` is `{q₀.1} × [q₀.2 ↾ F]`. -/
theorem cell_J (q₀ : Q) (F : Finset ℕ) :
    cell q₀ (J F) = Prod.fst ⁻¹' {q₀.1} ∩ ⋂ i ∈ F, (fun q : Q ↦ q.2 i) ⁻¹' {q₀.2 i} := by
  ext q
  simp only [cell, J, mem_union, mem_range, mem_image, Finset.mem_coe, mem_ofPred_eq,
    mem_inter_iff, mem_preimage, mem_singleton_iff, mem_iInter]
  constructor
  · intro h
    refine ⟨D.ext (funext fun n ↦ h (.inl n) (Or.inl ⟨n, rfl⟩)), fun i hi ↦
      h (.inr i) (Or.inr ⟨i, hi, rfl⟩)⟩
  · rintro ⟨h1, h2⟩ j (⟨n, rfl⟩ | ⟨i, hi, rfl⟩)
    · simp only [P, h1]
    · exact h2 i hi

/-- The cells `cell q₀ (J F)` are clopen. -/
theorem isClopen_cell_J (q₀ : Q) (F : Finset ℕ) : IsClopen (cell q₀ (J F)) := by
  refine ⟨isClosed_cell _ _, ?_⟩
  rw [cell_J]
  exact ((isOpen_discrete _).preimage continuous_fst).inter
    (isOpen_biInter_finset fun i _ ↦ (isOpen_discrete _).preimage
      ((continuous_apply i).comp continuous_snd))

/-- The regular open set of the cell `cell q₀ (J F)`. -/
def N (q₀ : Q) (F : Finset ℕ) : RegOpen Q := rc _ (isClopen_cell_J q₀ F)

/-- A point lies in each of its cells. -/
theorem mem_cell_self (q₀ : Q) (J : Set (ℕ ⊕ ℕ)) : q₀ ∈ cell q₀ J := fun _ _ ↦ rfl

/-- The basic set of a cell is nonempty. -/
theorem basic_N_nonempty (q₀ : Q) (F : Finset ℕ) :
    (RegularOpenStone.basic (N q₀ F)).Nonempty :=
  RegularOpenStone.exists_of_nonempty ⟨q₀, mem_cell_self q₀ _⟩

/-- Every open set of `Q` contains a cell around each of its points. -/
theorem exists_cell_subset {U : Set Q} (hU : IsOpen U) {q : Q} (hq : q ∈ U) :
    ∃ F : Finset ℕ, cell q (J F) ⊆ U := by
  obtain ⟨u, v, hu, hv, hqu, hqv, huv⟩ := isOpen_prod_iff.1 hU q.1 q.2 hq
  obtain ⟨I, w, hw, hIw⟩ := isOpen_pi_iff.1 hv q.2 hqv
  refine ⟨I, fun q' hq' ↦ huv ?_⟩
  rw [cell_J] at hq'
  obtain ⟨h1, h2⟩ := hq'
  simp only [mem_preimage, mem_singleton_iff, mem_iInter] at h1 h2
  refine ⟨by rw [h1]; exact hqu, hIw fun i hi ↦ ?_⟩
  rw [h2 i hi]
  exact (hw i hi).2

/-- A regular open set contained in some point of `X` is nonempty. -/
theorem nonempty_val_of_map {f : X} {U : RegOpen Q} (h : f.val U = true) : U.val.Nonempty := by
  simpa only [Std.le_refl, inf_of_le_left] using RegularOpenStone.nonempty_of_map f h h

/-- Every nonempty open set of `X` contains the basic set of some cell. -/
theorem exists_basic_N_subset {W : Set X} (hW : IsOpen W) {f : X} (hf : f ∈ W) :
    ∃ q F, ∃ U : RegOpen Q, cell q (J F) ⊆ U.val ∧ RegularOpenStone.basic U ⊆ W := by
  obtain ⟨U, hfU, hUW⟩ := RegularOpenStone.exists_basic_subset hW hf
  obtain ⟨q, hq⟩ := nonempty_val_of_map hfU
  obtain ⟨F, hF⟩ := exists_cell_subset U.isOpen hq
  exact ⟨q, F, U, hF, hUW⟩

/-- Basic sets are monotone in the regular open set. -/
theorem basic_mono {U V : RegOpen Q} (h : U.val ⊆ V.val) :
    RegularOpenStone.basic U ⊆ RegularOpenStone.basic V :=
  fun f hf ↦ RegularOpenStone.map_mono f h hf

/-- **Atomlessness.** Every nonempty open set of `X` contains two disjoint nonempty basic sets. -/
theorem exists_split {W : Set X} (hW : IsOpen W) (hne : W.Nonempty) :
    ∃ U V : RegOpen Q, (RegularOpenStone.basic U).Nonempty ∧
      (RegularOpenStone.basic V).Nonempty ∧ RegularOpenStone.basic U ⊆ W ∧
      RegularOpenStone.basic V ⊆ W ∧
      Disjoint (RegularOpenStone.basic U) (RegularOpenStone.basic V) := by
  obtain ⟨f, hf⟩ := hne
  obtain ⟨q, F, U, hF, hUW⟩ := exists_basic_N_subset hW hf
  obtain ⟨i, hi⟩ := Infinite.exists_notMem_finset F
  let q' : Q := (q.1, Function.update q.2 i (!q.2 i))
  have hsub : ∀ r : Q, r ∈ cell q (J F) → (∀ k ∈ F, r.2 k = q.2 k) := fun r hr k hk ↦
    hr (.inr k) (Or.inr ⟨k, hk, rfl⟩)
  have h1 : cell q (J (insert i F)) ⊆ cell q (J F) := fun r hr j hj ↦
    hr j (by rcases hj with h | ⟨k, hk, rfl⟩
             · exact Or.inl h
             · exact Or.inr ⟨k, Finset.mem_insert_of_mem hk, rfl⟩)
  have h2 : cell q' (J (insert i F)) ⊆ cell q (J F) := by
    intro r hr j hj
    have := hr j (by rcases hj with h | ⟨k, hk, rfl⟩
                     · exact Or.inl h
                     · exact Or.inr ⟨k, Finset.mem_insert_of_mem hk, rfl⟩)
    rcases hj with ⟨n, rfl⟩ | ⟨k, hk, rfl⟩
    · simpa [P, q'] using this
    · have hki : k ≠ i := fun h ↦ hi (h ▸ hk)
      simpa [P, q', Function.update_of_ne hki] using this
  have hdisj : Disjoint (cell q (J (insert i F))) (cell q' (J (insert i F))) := by
    rw [disjoint_iff_inter_eq_empty, eq_empty_iff_forall_notMem]
    rintro r ⟨ha, hb⟩
    have hJ : (Sum.inr i : ℕ ⊕ ℕ) ∈ J (insert i F) :=
      Or.inr ⟨i, Finset.mem_insert_self i F, rfl⟩
    have e1 := ha _ hJ
    have e2 := hb _ hJ
    simp only [P, q', Function.update_self] at e1 e2
    rw [e1] at e2
    cases h : q.2 i <;> simp [h] at e2
  refine ⟨N q (insert i F), N q' (insert i F), basic_N_nonempty _ _, basic_N_nonempty _ _,
    (basic_mono (h1.trans hF)).trans hUW, (basic_mono (h2.trans hF)).trans hUW, ?_⟩
  rw [disjoint_iff_inter_eq_empty, eq_empty_iff_forall_notMem]
  rintro g ⟨ha, hb⟩
  obtain ⟨r, hr⟩ := RegularOpenStone.nonempty_of_map g ha hb
  exact hdisj.ne_of_mem hr.1 hr.2 rfl

/-! ### Algebraic weight of open subspaces -/

/-- The countable family of generators of `X`. -/
def gen (j : ℕ ⊕ ℕ) : Set X := RegularOpenStone.basic (A j true)

/-- Every nonempty space openly embedded in `X` (in particular every nonempty clopen subspace of
`X`, and `X` itself) has algebraic weight `ℵ₀`. -/
theorem edAlgebraicWeight_of_isOpenEmbedding {Y : Type} [TopologicalSpace Y] [Nonempty Y]
    {e : Y → X} (he : IsOpenEmbedding e) : edAlgebraicWeight Y = ℵ₀ := by
  let γ : Set (Set Y) := (e ⁻¹' ·) '' range gen
  have hγc : ∀ U ∈ γ, IsClopen U := by
    rintro _ ⟨_, ⟨j, rfl⟩, rfl⟩
    exact (RegularOpenStone.isClopen_basic _).preimage he.continuous
  refine edAlgebraicWeight_eq_aleph0 ?_ ((countable_range gen).image _) hγc ?_
  · intro O hO hne
    obtain ⟨U, V, hU, hV, hUW, hVW, hUV⟩ :=
      exists_split (he.isOpenMap O hO) (hne.image e)
    refine ⟨e ⁻¹' RegularOpenStone.basic U,
      (RegularOpenStone.isClopen_basic _).preimage he.continuous, ?_, ?_⟩
    · obtain ⟨f, hf⟩ := hU
      obtain ⟨y, hy, rfl⟩ := hUW hf
      exact ⟨y, hy, hf⟩
    · obtain ⟨f, hf⟩ := hV
      obtain ⟨y, hy, rfl⟩ := hVW hf
      exact ⟨y, hy, fun h ↦ hUV.ne_of_mem h hf rfl⟩
  · let 𝒦 : Set (Set Y) := {K | ∃ q F, K = e ⁻¹' RegularOpenStone.basic (N q F)}
    refine generates_of_cells 𝒦 ?_ ?_
    · rintro K ⟨q, F, rfl⟩
      refine ⟨(e ⁻¹' ·) '' ((fun j ↦ {f : X | f.val (A j true) = P j q}) '' J F), ?_, ?_⟩
      · rintro _ ⟨_, ⟨j, -, rfl⟩, rfl⟩
        cases hb : P j q with
        | true =>
          left
          refine ⟨_, ⟨j, rfl⟩, ?_⟩
          ext y; simp only [gen, RegularOpenStone.basic, preimage_ofPred_eq, mem_ofPred_eq, hb]
        | false =>
          right
          refine ⟨_, ⟨j, rfl⟩, ?_⟩
          ext y; simp only [gen, RegularOpenStone.basic, preimage_ofPred_eq, mem_ofPred_eq, hb,
              mem_compl_iff, Bool.not_eq_false]
      · rw [N, basic_cell_eq, he.isOpenMap.preimage_interior_eq_interior_preimage he.continuous]
        congr 1
        rw [sInter_image, biInter_image, preimage_iInter₂]
    · intro C hC
      refine subset_antisymm (fun y hy ↦ mem_closure_iff.2 fun o ho hyo ↦ ?_)
        (closure_minimal (sUnion_subset fun K hK ↦ hK.2) hC.isClosed)
      obtain ⟨q, F, U, hF, hUW⟩ :=
        exists_basic_N_subset (he.isOpenMap _ (ho.inter hC.isOpen)) ⟨y, ⟨hyo, hy⟩, rfl⟩
      have hNW := (basic_mono (U := N q F) hF).trans hUW
      obtain ⟨g, hg⟩ := basic_N_nonempty q F
      obtain ⟨y', hy', rfl⟩ := hNW hg
      refine ⟨y', hy'.1, e ⁻¹' RegularOpenStone.basic (N q F), ⟨⟨q, F, rfl⟩, ?_⟩, hg⟩
      intro z hz
      obtain ⟨w, hw, hwz⟩ := hNW hz
      rw [he.injective hwz] at hw
      exact hw.2

/-! ### Cellularity -/

/-- The cells `{d} × C`, `d ∈ D`, give `𝔠` pairwise disjoint nonempty open subsets of `X`. -/
theorem aleph0_lt_topCellularity : ℵ₀ < topCellularity X := by
  let z₀ : ℕ → Bool := fun _ ↦ false
  let U : D → Set X := fun d ↦ RegularOpenStone.basic (N (d, z₀) ∅)
  have hdisj : ∀ d d', d ≠ d' → Disjoint (U d) (U d') := by
    intro d d' hdd
    rw [disjoint_iff_inter_eq_empty, eq_empty_iff_forall_notMem]
    rintro g ⟨ha, hb⟩
    obtain ⟨r, hr1, hr2⟩ := RegularOpenStone.nonempty_of_map g ha hb
    have e1 : r.1 = d := by
      have h : r ∈ cell (d, z₀) (J ∅) := hr1
      rw [cell_J] at h; simpa only [mem_preimage, mem_singleton_iff] using h.1
    have e2 : r.1 = d' := by
      have h : r ∈ cell (d', z₀) (J ∅) := hr2
      rw [cell_J] at h; simpa only [mem_preimage, mem_singleton_iff] using h.1
    exact hdd (e1.symm.trans e2)
  have hinj : Function.Injective U := by
    intro d d' h
    by_contra hdd
    obtain ⟨g, hg⟩ := basic_N_nonempty (d, z₀) ∅
    exact (hdisj d d' hdd).ne_of_mem hg (h ▸ hg) rfl
  have hbdd : BddAbove {κ : Cardinal.{0} | ∃ 𝒰 : Set (Set X),
      (∀ V ∈ 𝒰, IsOpen V ∧ V.Nonempty) ∧ 𝒰.PairwiseDisjoint id ∧ #𝒰 = κ} := by
    refine ⟨#(Set X), ?_⟩
    rintro κ ⟨𝒰, -, -, rfl⟩
    exact Cardinal.mk_set_le 𝒰
  have hmem : #(range U) ∈ {κ : Cardinal.{0} | ∃ 𝒰 : Set (Set X),
      (∀ V ∈ 𝒰, IsOpen V ∧ V.Nonempty) ∧ 𝒰.PairwiseDisjoint id ∧ #𝒰 = κ} := by
    refine ⟨range U, ?_, ?_, rfl⟩
    · rintro _ ⟨d, rfl⟩
      exact ⟨(RegularOpenStone.isClopen_basic _).isOpen, basic_N_nonempty _ _⟩
    · rintro _ ⟨d, rfl⟩ _ ⟨d', rfl⟩ hne
      exact hdisj d d' fun h ↦ hne (h ▸ rfl)
  have hD : #D = #(ℕ → Bool) :=
    Cardinal.mk_congr ⟨D.val, D.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  calc ℵ₀ < 2 ^ ℵ₀ := Cardinal.cantor _
    _ = #D := by rw [hD]; simp only [two_power_aleph0, mk_pi, mk_fintype, Fintype.card_bool,
        Nat.cast_ofNat, prod_const, lift_eq_id, id_eq, mk_eq_aleph0]
    _ = #(range U) := (Cardinal.mk_range_eq U hinj).symm
    _ ≤ topCellularity X := le_csSup hbdd hmem

/-! ### The answer -/

/-- **TBE-OP-3796** is false: the Stone space `X` of the regular open algebra of `D × 2^ℕ` is a
reduced extremally disconnected compact Hausdorff space whose cellularity is uncountable. -/
theorem disproved : ¬ ArhangelskiiS33ReducedCompactEdCountableCellularity := by
  intro h
  have : Nonempty X := (basic_N_nonempty (⟨fun _ ↦ false⟩, fun _ ↦ false) ∅).to_subtype.map
    Subtype.val
  have hX : edAlgebraicWeight X = ℵ₀ :=
    edAlgebraicWeight_of_isOpenEmbedding (e := id) IsOpenEmbedding.id
  refine (not_le.2 aleph0_lt_topCellularity) (h X inferInstance inferInstance inferInstance ?_)
  intro U hU hne
  have : Nonempty U := hne.to_subtype
  rw [hX, edAlgebraicWeight_of_isOpenEmbedding hU.isOpen.isOpenEmbedding_subtypeVal]

end TopologyByExample.OpenProblems.Solutions.TbeOp3796

end
end _Consolidated_012

-- Source: TbeOp4248.lean
section _Consolidated_013

/-!
# A `T₁` space admitting no spread-preserving regular condensation

We disprove `PearlTopologyProceedings2.ArhangelskiiS14T1SpaceRegularCondensationSameSpread`,
Arhangel'skii's question whether every `T₁` space `Y` is the image of a continuous bijection
from a regular `T₁` space `X` with the same spread `s(X) = s(Y)`.

The counterexample is the set `Y = 𝒫(𝒫(𝒫(ℕ)))`, of cardinality `2 ^ 2 ^ 2 ^ ℵ₀`, with the
cofinite topology.

## Proof

In the cofinite topology every finite set is discrete, while an infinite set `D` is not: an
open set meeting `D` in a single point has finite complement, which then contains all but one
point of `D`. Hence `s(Y) = ℵ₀`.

Suppose `X` is regular and `T₁` and condenses onto `Y` with `s(X) = ℵ₀`. Then `X` is Hausdorff,
every discrete subset of `X` is countable, and `X` has as many points as `Y`. But a Hausdorff
space all of whose discrete subsets are countable has at most `2 ^ 2 ^ ℵ₀` points
(`CountableSpread.mk_le_two_pow_two_pow_aleph0`), and `2 ^ 2 ^ ℵ₀ < 2 ^ 2 ^ 2 ^ ℵ₀`.

## References and sources

* E. Pearl (ed.), *Problems from A. V. Arhangel'skii's Structure and classification of
  topological spaces and cardinal invariants*, Problems from Topology Proceedings, Topology
  Atlas, 2003, pp. 123–134, question "From §1.4" on p. 124 (read).
* The bound `|X| ≤ 2 ^ 2 ^ s(X)` for Hausdorff spaces is due to A. Hajnal and I. Juhász,
  *Discrete subspaces of topological spaces*, Indag. Math. 29 (1967) (not read here); the proof
  given in `CountableSpreadBound` is a self-contained closing-off argument.

The answer is elementary for the question as printed, given the Hajnal–Juhász bound. No
published source recording it was found. The counterexample and the outline of the cardinality
bound were proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this
problem, and checked by the agents and by Lean. Not claimed as new (it may well be known); not
checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4248

universe u

/-- In a cofinite space every discrete subset is finite. -/
theorem finite_of_isDiscrete {α : Type u} {D : Set (CofiniteTopology α)} (hD : IsDiscrete D) :
    D.Finite := by
  rcases D.eq_empty_or_nonempty with rfl | ⟨d, hd⟩
  · exact finite_empty
  obtain ⟨V, hV, hVD⟩ := isDiscrete_iff_forall_mem_exists_isOpen.1 hD d hd
  have hdV : d ∈ V := (hVD.symm ▸ mem_singleton d : d ∈ V ∩ D).1
  refine ((CofiniteTopology.isOpen_iff.1 hV ⟨d, hdV⟩).insert d).subset fun x hx => ?_
  by_cases hxV : x ∈ V
  · have hx' : x ∈ V ∩ D := ⟨hxV, hx⟩
    rw [hVD] at hx'
    exact mem_insert_iff.2 (Or.inl hx')
  · exact mem_insert_of_mem _ hxV

/-- The spread of an infinite cofinite space is `ℵ₀`. -/
theorem topSpread_cofiniteTopology {α : Type u} [Infinite α] :
    topSpread (CofiniteTopology α) = ℵ₀ := by
  have hbdd : BddAbove {κ : Cardinal.{u} | ∃ D : Set (CofiniteTopology α), IsDiscrete D ∧
      #D = κ} :=
    ⟨#(CofiniteTopology α), by rintro _ ⟨D, -, rfl⟩; exact mk_set_le D⟩
  refine le_antisymm (csSup_le ⟨0, ∅, (finite_empty).isDiscrete, by simp only [mk_eq_zero]⟩ ?_) ?_
  · rintro _ ⟨D, hD, rfl⟩
    exact (lt_aleph0_iff_set_finite.2 (finite_of_isDiscrete hD)).le
  · refine aleph0_le.2 fun n => le_csSup hbdd ?_
    obtain ⟨s, hs⟩ := Infinite.exists_subset_card_eq (CofiniteTopology α) n
    exact ⟨(s : Set (CofiniteTopology α)), s.finite_toSet.isDiscrete, by simp [hs]⟩

/-- The counterexample: the cofinite topology on `𝒫(𝒫(𝒫(ℕ)))`. -/
abbrev Y : Type := CofiniteTopology (Set (Set (Set ℕ)))

instance : Infinite Y :=
  Infinite.of_injective (β := Set (Set (Set ℕ))) CofiniteTopology.of CofiniteTopology.of.injective

/-- Not every `T₁` space is condensed onto by a regular space of the same spread: the cofinite
topology on `𝒫(𝒫(𝒫(ℕ)))` has countable spread, while a regular `T₁` space of countable spread
has at most `2 ^ 2 ^ ℵ₀` points. -/
theorem disproved :
    ¬ PearlTopologyProceedings2.ArhangelskiiS14T1SpaceRegularCondensationSameSpread := by
  intro h
  obtain ⟨X, _, f, hreg, ht1, -, hbij, hspread⟩ := h Y inferInstance
  rw [topSpread_cofiniteTopology] at hspread
  have hcount : ∀ D : Set X, IsDiscrete D → D.Countable := by
    intro D hD
    have hbdd : BddAbove {κ : Cardinal.{0} | ∃ D : Set X, IsDiscrete D ∧ #D = κ} :=
      ⟨#X, by rintro _ ⟨E, -, rfl⟩; exact mk_set_le E⟩
    have hle : #D ≤ topSpread X := le_csSup hbdd ⟨D, hD, rfl⟩
    exact le_aleph0_iff_set_countable.1 (hspread ▸ hle)
  have hX := CardinalFunctions.CountableSpread.mk_le_two_pow_two_pow_aleph0 hcount
  rw [mk_congr (Equiv.ofBijective f hbij)] at hX
  have hY : #Y = (2 : Cardinal) ^ (2 : Cardinal) ^ (2 : Cardinal) ^ ℵ₀ := by
    rw [← mk_congr CofiniteTopology.of, mk_set, mk_set, mk_set, mk_nat]
  rw [hY] at hX
  exact (cantor _).not_ge hX

end TopologyByExample.OpenProblems.Solutions.TbeOp4248

end
end _Consolidated_013

-- Source: TbeOp4484.lean
section _Consolidated_014

/-!
# TBE-OP-4484: an open finite-to-one map on an indecomposable chainable continuum

We disprove `PearlTopologyProceedings2.Lewis14FiniteToOneOpenMapChainableLocalHomeoDecomposition`.
Lewis's problem list (Problem 14, attributed to Duda) recalls the theorem of Duda and Kell that a
finite-to-one open map `f` of a hereditarily decomposable chainable continuum `X` onto a Hausdorff
space admits a finite cover of `X` by subcontinua `K j` with `f` a homeomorphism on each
`Int K j`, and asks whether hereditary decomposability can be dropped. It cannot, already for the
weaker conclusion that `f` is injective on each `Int K j`.

Reflection about `1/2` commutes with the three-branch sawtooth map of `[0, 1]`, so it induces an
involution of the inverse limit, a chainable indecomposable (Knaster-type) continuum (`Knaster`).
The orbit map of this involution is open, continuous, at most two-to-one and onto a Hausdorff
space (`Orbits`). Proper subcontinua of an indecomposable continuum are nowhere dense, so any
finite cover by subcontinua contains the whole space, on which the orbit map is not injective.

The answer is elementary for the question as printed (Lewis, *Continuum theory problems*,
Topology Proc. 8 (1983), Problem 14, read directly). No published source recording this answer
was found. It is not claimed as new.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set Topology
open TopologyByExample.OpenProblems.PearlTopologyProceedings2

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4484

attribute [local instance] knasterMetric

/-- The reflection orbit map on a three-branch Knaster continuum has no finite cover by
subcontinua on whose interiors the map is injective. -/
theorem disproved : ¬ Lewis14FiniteToOneOpenMapChainableLocalHomeoDecomposition := by
  obtain ⟨Y, tY, f, hY, hc, ho, hs, hf, hne⟩ :=
    exists_open_orbit_map reflection reflection.continuous
      reflection_involutive exists_reflection_ne
  intro h
  obtain ⟨n, K, hK, hcov⟩ := h Knaster Y f knaster_chainable hY hc ho hs hf
  have hproper (i : Fin n) : K i ≠ univ := by
    intro he
    exact hne (by simpa only [he, interior_univ, injOn_univ] using (hK i).2.2)
  have hnow := IsNowhereDense.iUnion
    (fun i ↦ knaster_indecomposable.isNowhereDense (hK i).1 (hK i).2.1.2 (hproper i))
  simp only [IsNowhereDense, hcov, isClosed_univ, IsClosed.closure_eq, interior_univ,
      univ_nonempty, Nonempty.ne_empty] at hnow

end TopologyByExample.OpenProblems.Solutions.TbeOp4484

end
end _Consolidated_014

-- Source: TbeOp2241.lean
section _Consolidated_015

/-!
# A compact separable zero-dimensional monotonically normal space that is not orderable

Problem TBE-OP-2241 (Purisch's orderability problem, Problem A15 of Rudin's list in Pearl's
*Problems from Topology Proceedings*) asks whether every compact, separable, totally
disconnected, monotonically normal Hausdorff space is orderable, that is, carries a linear order
whose order topology is the given topology. For compact Hausdorff spaces, totally disconnected
and zero-dimensional are equivalent. The answer is no:

* J. Nikiel, S. Purisch, L. B. Treybig, *Separable zero-dimensional spaces which are continuous
  images of ordered compacta*, Houston J. Math. 24 (1998), no. 1, 45–56, Theorem 4.2: there is a
  space which is compact, separable, zero-dimensional, the continuous image of an ordered
  compactum, monotonically normal, and not orderable. The paper presents this as answering
  negatively the 1973 conjecture of Purisch that monotone normality and orderability coincide for
  compact, separable, zero-dimensional spaces.

Sections 1 and 4 of the paper (Constructions 3–5, Proposition 4.1, Theorem 4.2 with its two
claims) were read; Sections 2–3 were only skimmed and are not used. The witness
`TopologyByExample.NikielPurischTreybig.Space` is the space of the paper's Construction 5,
presented here as the quotient of `[0, 1] ×ₗ {0, 1, 2}` that identifies `(t, 1)` with `(t, 2)`
for irrational `t`, `(q, 0)` with `(q, 2)` for rational `q ∈ (0, 1)`, and the three points over
`0` and over `1`. This presentation is ours; the paper defines the space directly, and its
Proposition 4.1 (whose proof it leaves to the reader) is not formalized.

What follows the paper and what is ours:

* Monotone normality comes, as in the paper, from the space being a continuous image of a
  compact linearly ordered space. The two results of Heath, Lutzer and Zenor that the paper cites
  (ordered spaces are monotonically normal; closed continuous images preserve monotone normality)
  were not read; they are proved here with our own arguments in
  `TopologyByExample.OpenProblems.isMonotonicallyNormal_of_orderTopology` (the operator chosen
  through a well-ordering) and
  `TopologyByExample.OpenProblems.IsMonotonicallyNormal.of_isClosedMap`.
* Non-orderability follows the structure of the paper's proof: a map `f` from the isolated points
  to the remaining points, finiteness of the set of isolated points separated from their image by
  each irrational cut, and a Baire category argument. The paper's Claim 1 is replaced by the
  weaker statement `TopologyByExample.NikielPurischTreybig.exists_gap_function`, with a variant
  of the paper's map `f` and a one-sided accumulation argument in place of monotone sequences,
  and Claim 2 is proved in the form "`P_n` minus a countable set is nowhere dense" with a
  neighbourhood argument in place of the paper's choice of `q₀`
  (`TopologyByExample.NikielPurischTreybig.NptData.isNowhereDense_level`).

This formalization has not been checked by a human. Not claimed as new.

## Main results

* `TopologyByExample.NikielPurischTreybig.Space.isMonotonicallyNormal`,
  `TopologyByExample.NikielPurischTreybig.Space.not_isLots`
* `TopologyByExample.OpenProblems.Solutions.TbeOp2241.disproved`

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.NikielPurischTreybig

/-- Any space carrying the data `NptData` is not orderable (Nikiel–Purisch–Treybig). -/
theorem NptData.not_isLots {X : Type*} [TopologicalSpace X] [CompactSpace X] (D : NptData X) :
    ¬ ∃ o : LinearOrder X, @OrderTopology X ‹_› o.toPreorder := by
  rintro ⟨o, ho⟩
  obtain ⟨f, hf, hA⟩ := @exists_gap_function X o _ ho _ D.Y D.isClosed_Y D.isOpen_singleton
    D.γ D.injOn_γ D.two_points
  exact D.not_isLots_of_gap f hf hA

/-- The Nikiel–Purisch–Treybig space is monotonically normal: it is a closed continuous image of
the compact ordered space `[0, 1] ×ₗ {0, 1, 2}`. -/
theorem Space.isMonotonicallyNormal : OpenProblems.IsMonotonicallyNormal Space :=
  (OpenProblems.isMonotonicallyNormal_of_orderTopology Base).of_isClosedMap mk
    continuous_mk (continuous_mk.isClosedMap) surjective_mk

/-- The Nikiel–Purisch–Treybig space is not orderable. -/
theorem Space.not_isLots :
    ¬ ∃ o : LinearOrder Space, @OrderTopology Space Space.instTopologicalSpace o.toPreorder :=
  nptData.not_isLots

end TopologyByExample.NikielPurischTreybig

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2241

open TopologyByExample.NikielPurischTreybig

/-- **Nikiel–Purisch–Treybig.** Not every compact, separable, totally disconnected, monotonically
normal Hausdorff space is orderable. -/
theorem disproved :
    ¬ PearlTopologyProceedings2.RudinA15CompactSeparableTdMonotonicallyNormalOrderable := fun h ↦
  Space.not_isLots (h Space inferInstance inferInstance inferInstance inferInstance
    Space.isMonotonicallyNormal)

end TopologyByExample.OpenProblems.Solutions.TbeOp2241

end
end _Consolidated_015

-- Source: TbeOp4268.lean
section _Consolidated_016

/-!
# TBE-OP-4268: a non-normal space of scattered height two separating small closed sets

We prove `PearlTopologyProceedings2.OxfordLudwigQ3NonNormalHeightTwoSmallClosedSeparated`:
there is a non-normal Hausdorff space whose nonisolated points form a nonempty discrete set of
cardinality `λ` (here `λ = ℵ₁`), in which any two disjoint closed sets, one of cardinality less
than `λ`, have disjoint open neighbourhoods. This is Question 3 of L. Ludwig in E. Pearl (ed.),
*Problems from Topology Proceedings*, Topology Atlas, 2003, Oxford 2000 problems, p. 157. The
printed question does not fix `λ`, and it is read here existentially. The witness is the space
`TopologyByExample.OpenProblems.Solutions.TbeOp4268.Pt` of row vertices, column vertices and
isolated cells indexed by countable ordinals. For the question as printed the answer is
elementary. Ludwig's Question 4 asks for an uncountable `λ` answering his Questions 2 and 3
simultaneously; that question, and Question 3 for a prescribed `λ`, are not addressed here. No
published source recording this answer was found.

The construction was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on
this problem, and checked by the agents and by Lean. Not claimed as new. Not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4268

open Set TopologyByExample.OpenProblems Pt

/-- Ludwig's Question 3 has a positive answer in ZFC, with `λ = ℵ₁`. -/
theorem proved :
    PearlTopologyProceedings2.OxfordLudwigQ3NonNormalHeightTwoSmallClosedSeparated := by
  refine ⟨Pt, inferInstance, inferInstance, not_normalSpace, ⟨col ⊥, not_isOpen_singleton_col ⊥⟩,
    isDiscrete_nonIso, fun A B hA hB hAB hcard ↦ ?_⟩
  have hc : ∀ C : Set Pt,
      Cardinal.mk C < Cardinal.mk {x : Pt | ¬ IsOpen ({x} : Set Pt)} → C.Countable :=
    fun C hC ↦ Cardinal.le_aleph0_iff_set_countable.1
      (Cardinal.lt_aleph_one_iff.1 (hC.trans_le mk_nonIso_le))
  rcases hcard with hAc | hBc
  · exact exists_separation_of_countable (hc A hAc) hA hB hAB
  · obtain ⟨V, U, hV, hU, hBV, hAU, hVU⟩ :=
      exists_separation_of_countable (hc B hBc) hB hA hAB.symm
    exact ⟨U, V, hU, hV, hAU, hBV, hVU.symm⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4268

end
end _Consolidated_016

-- Source: TbeOp2081.lean
section _Consolidated_017

/-!
# TBE-OP-2081: arcwise connected homogeneous continua are uniformly path connected

Problem TBE-OP-2081 (J. R. Prajs, *Problems in continuum theory*, in *Problems from Topology
Proceedings*, E. Pearl (ed.), Topology Atlas, 2003, pp. 187–188) asks whether every arcwise
connected homogeneous continuum must be uniformly path connected (equivalently, a continuous image
of the Cantor fan). The answer is yes, since arcwise connected spaces are path connected and path
connected homogeneous continua are uniformly path connected:

* J. R. Prajs, *Uniformly path connected homogeneous continua*, Topology Proc. 48 (2016)
  299–308, Theorem 2.7 (read in full).

The proof is `UniformlyPathConnected.uniformlyPathConnected_of_homogeneous`; the module docstring
of `UniformlyPathConnected.Main` lists which steps follow the paper and which are the agents'
own replacements. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2081

/-- Every arcwise connected homogeneous metric continuum is uniformly path connected. -/
theorem proved :
    PearlTopologyProceedings2.PrajsArcwiseConnectedHomogeneousUniformlyPathConnected := by
  intro X _ hX _ hhom
  obtain ⟨⟨hnt, hcpt, -, -⟩, -⟩ := hX
  have : Nonempty X := hnt.to_nonempty
  have : PathConnectedSpace X := ⟨inferInstance, PathPreconnectedSpace.joined⟩
  exact UniformlyPathConnected.uniformlyPathConnected_of_homogeneous hhom

end TopologyByExample.OpenProblems.Solutions.TbeOp2081

end
end _Consolidated_017

-- Source: TbeOp2546.lean
section _Consolidated_018

/-!
# Šapirovskiĭ's dense-subspace bound on `π`-weight holds without `2 ^ τ = τ⁺`

Problem TBE-OP-2546 asks whether a compact Hausdorff space `X` in which every dense subspace has
density at most `τ` must have `π`-weight at most `τ`, without the hypothesis `2 ^ τ = τ⁺` of
Šapirovskiĭ's theorem. It does: Juhász and Shelah, *`π(X) = δ(X)` for compact `X`*, Topology
Appl. 32 (1989), proved in ZFC that the supremum of the densities of dense subspaces of a compact
Hausdorff space equals its `π`-weight.

For infinite `τ < πw(X)`, the compression lemma
(`TopologyByExample.OpenProblems.Solutions.TbeOp4715.exists_not_isSmall_of_lt`) gives a regular
`κ > τ` and a `κ`-sequence of nonempty open sets whose index set is not small, and the dense
witness construction (`exists_dense_forall_not_dense`) turns it into a dense subspace of density
at least `κ`. For finite `τ`, a dense subspace of finitely many points of a `T₁` space is the whole
space, which is then discrete.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2546

open Set Cardinal TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.TbeOp4715

/-- **TBE-OP-2546** holds: in a compact Hausdorff space whose dense subspaces all have density at
most `τ`, the `π`-weight is at most `τ` (Juhász–Shelah). -/
theorem proved :
    PearlTopologyProceedings2.ArhangelskiiS22ShapirovskiiDenseDensityBoundsPiWeight := by
  intro X _ τ _ _ hτ
  by_contra hlt
  push Not at hlt
  rcases lt_or_ge τ ℵ₀ with hfin | hinf
  · -- finite `τ`: the space is finite and discrete
    obtain ⟨D, hD, hDc⟩ := exists_dense_mk_eq_topDensity (Set.univ : Set X)
    have hDτ : #D ≤ τ := hDc ▸ hτ Set.univ dense_univ
    have hZd := Dense.dense_image_subtypeVal dense_univ hD
    have hZfin : (Subtype.val '' D).Finite :=
      lt_aleph0_iff_set_finite.1 (mk_image_le.trans_lt (hDτ.trans_lt hfin))
    have hZ : Subtype.val '' D = Set.univ :=
      hZfin.isClosed.closure_eq.symm.trans hZd.closure_eq
    have hX : #X ≤ τ := by
      rw [← mk_univ, ← hZ]
      exact mk_image_le.trans hDτ
    have : Finite X := lt_aleph0_iff_finite.1 (hX.trans_lt hfin)
    have hP : IsPiBase (range fun x : X ↦ ({x} : Set X)) := by
      refine ⟨?_, fun V _ ⟨x, hx⟩ ↦ ⟨{x}, mem_range_self x, singleton_subset_iff.2 hx⟩⟩
      rintro _ ⟨x, rfl⟩
      exact ⟨isOpen_discrete _, singleton_nonempty x⟩
    exact (topPiWeight_le_mk hP).trans (mk_range_le.trans hX) |>.not_gt hlt
  · obtain ⟨P, hP, -⟩ := exists_isPiBase_mk_eq_topPiWeight (X := X)
    obtain ⟨κ, hκreg, hτκ, -, p, hp, hprop⟩ := exists_not_isSmall_of_lt hinf hP
      fun Q hQ ↦ hlt.trans_le (topPiWeight_le_mk hQ)
    obtain ⟨Y, hYd, hY⟩ := exists_dense_forall_not_dense (ι := Unit) (fun _ ↦ κ)
      (fun _ ↦ hinf.trans_lt hτκ) (fun _ ↦ hκreg) (fun _ ↦ p) (fun _ ↦ hp) (fun _ ↦ hprop)
      fun i ↦ by
        rw [mk_eq_zero_iff.2 ⟨fun x ↦ (Subsingleton.elim x.val.fst i ▸ x.property).false⟩]
        exact hκreg.pos
    obtain ⟨D, hD, hDc⟩ := exists_dense_mk_eq_topDensity Y
    exact hY _ image_val_subset () (mk_image_le.trans_lt (hDc ▸ (hτ Y hYd).trans_lt hτκ))
      (Dense.dense_image_subtypeVal hYd hD)

end TopologyByExample.OpenProblems.Solutions.TbeOp2546

end
end _Consolidated_018

-- Source: TreeLike/SmallDisplacement.lean
section _Consolidated_019

/-!
# Fixed-point-free maps of small displacement on inverse limits

Bellamy asked whether every tree-like continuum `X` with a metric admits some `ε > 0` such that
every continuous self-map moving each point by less than `ε` has a fixed point. This file reduces
a negative answer to the existence of one suitable inverse sequence.

Points of a compact metric space whose coordinates under a separating sequence of continuous maps
into Hausdorff spaces agree below a sufficiently large level are uniformly close
(`exists_dist_lt_of_forall_lt_eq`): the sets of pairs agreeing below level `N` are closed,
decreasing and meet in the diagonal, so by compactness one of them misses the compact set of pairs
at distance at least `ε`.

Now let `f` be an inverse sequence of nonempty compact metrizable continua with surjective bonding
maps and tree covers refining their finite open covers, with nontrivial limit, so that the limit is
a tree-like continuum (`treeLike_limit`). Suppose that for every `N` there is a ladder `g N`
commuting with the bonding maps, equal to the bonding maps below level `N`, and with no coincidence
with the bonding map at level `N`. The self-map of the limit induced by `g N` then has no fixed
point and does not change the coordinates below `N`, so for any compatible metric its displacement
is uniformly small once `N` is large. Hence Bellamy's question has a negative answer
(`not_lewis28_of_ladders`).

This is a conditional reduction: no inverse sequence with these ladders is constructed here.
Bellamy's question is answered negatively by P. Minc (Topology Appl. 46 (1992)); the Lean proof of
that answer (`SmallDisplacement/Product.lean`, used for TBE-OP-3369) follows the product
construction of his Theorem 4.2 and does not go through this reduction, apart from
`exists_dist_lt_of_forall_lt_eq`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologicalSpace TopologyByExample.SequentialInverseLimit

namespace TopologyByExample.TreeLike

/-- In a compact metric space, points whose images under a separating sequence of continuous maps
into Hausdorff spaces agree below a sufficiently large level are within any prescribed distance. -/
theorem exists_dist_lt_of_forall_lt_eq {Y : Type*} [MetricSpace Y] [CompactSpace Y]
    {Z : ℕ → Type*} [∀ n, TopologicalSpace (Z n)] [∀ n, T2Space (Z n)]
    (p : ∀ n, Y → Z n) (hp : ∀ n, Continuous (p n))
    (hsep : ∀ x y, (∀ n, p n x = p n y) → x = y) {ε : ℝ} (hε : 0 < ε) :
    ∃ N, ∀ x y, (∀ n < N, p n x = p n y) → dist x y < ε := by
  let K : Set (Y × Y) := {q | ε ≤ dist q.1 q.2}
  have hK : IsCompact K := (isClosed_le continuous_const continuous_dist).isCompact
  let C : ℕ → Set (Y × Y) := fun N ↦ ⋂ n, ⋂ (_ : n < N), {q | p n q.1 = p n q.2}
  have hC (N : ℕ) : IsClosed (C N) :=
    isClosed_iInter fun n ↦ isClosed_iInter fun _ ↦
      isClosed_eq ((hp n).comp continuous_fst) ((hp n).comp continuous_snd)
  have hmemC {N : ℕ} {q : Y × Y} : q ∈ C N ↔ ∀ n < N, p n q.1 = p n q.2 := by
    simp only [mem_iInter, mem_ofPred_eq, C]
  have hdir : Directed (· ⊇ ·) C := fun a b ↦
    ⟨max a b, fun q hq ↦ hmemC.2 fun n hn ↦ hmemC.1 hq n (hn.trans_le (le_max_left a b)),
      fun q hq ↦ hmemC.2 fun n hn ↦ hmemC.1 hq n (hn.trans_le (le_max_right a b))⟩
  have hdisj : Disjoint K (⋂ N, C N) := by
    refine Set.disjoint_left.2 fun q hqK hqC ↦ ?_
    have hq : q.1 = q.2 :=
      hsep _ _ fun n ↦ hmemC.1 (mem_iInter.1 hqC (n + 1)) n (Nat.lt_succ_self n)
    have hK' : ε ≤ dist q.1 q.2 := hqK
    rw [hq, dist_self] at hK'
    linarith
  obtain ⟨N, hN⟩ := hK.elim_directed_family_closed C hC hdisj hdir
  refine ⟨N, fun x y hxy ↦ ?_⟩
  by_contra h
  exact Set.disjoint_left.1 hN (show (x, y) ∈ K from not_lt.1 h) (hmemC.2 hxy)

open TopologyByExample.OpenProblems

/-- A negative answer to Bellamy's small-displacement question for tree-like continua, reduced to
the existence of one inverse sequence of compact metrizable continua with surjective bonding maps,
tree covers refining their finite open covers, and nontrivial limit, which carries, for every `N`,
a ladder `g N` commuting with the bonding maps, equal to the bonding maps below level `N`, and
without coincidence with the bonding map at level `N`. No such inverse sequence is constructed
here. -/
theorem not_lewis28_of_ladders {X : ℕ → Type} [∀ n, TopologicalSpace (X n)]
    [∀ n, CompactSpace (X n)] [∀ n, T2Space (X n)] [∀ n, Nonempty (X n)]
    [∀ n, ConnectedSpace (X n)] [∀ n, MetrizableSpace (X n)]
    (f : ∀ n, C(X (n + 1), X n)) (hsurj : ∀ n, Function.Surjective (f n))
    (htree : ∀ n, HasTreeCovers (X n)) (hnt : Nontrivial (Limit f))
    (g : ℕ → ∀ n, C(X (n + 1), X n))
    (hcomm : ∀ N n y, f n (g N (n + 1) y) = g N n (f (n + 1) y))
    (hbelow : ∀ N n, n < N → g N n = f n)
    (hfree : ∀ N (y : X (N + 1)), f N y ≠ g N N y) :
    ¬ PearlTopologyProceedings2.Lewis28BellamyTreeLikeSmallDisplacementFpp := by
  intro H
  let M : MetricSpace (Limit f) := metrizableSpaceMetric (Limit f)
  obtain ⟨ε, hε, hfix⟩ := H (Limit f) (treeLike_limit f hsurj htree hnt)
  obtain ⟨N, hN⟩ := exists_dist_lt_of_forall_lt_eq (fun n ↦ projection f n)
    (fun n ↦ (projection f n).continuous) (fun x y h ↦ Subtype.ext (funext h)) hε
  obtain ⟨x, hx⟩ := hfix (inducedMap f (g N) (hcomm N)) (inducedMap f (g N) (hcomm N)).continuous
    fun x ↦ hN _ _ fun n hn ↦ by
      change projection f n x = g N n (projection f (n + 1) x)
      rw [hbelow N n hn, bonding_projection]
  exact iterate_inducedMap_ne (k := 1) (n := N) (hcomm N) (fun y ↦ hfree N y) x hx

end TopologyByExample.TreeLike

end
end _Consolidated_019

-- Source: TbeOp4033.lean
section _Consolidated_020

/-!
# Bellamy's empty-interior problem for `T({p})` in decomposable continua

Problem TBE-OP-4033 (Lewis's list, Problem 150, attributed to Bellamy) asks: if Jones's set
function `T` is continuous on a decomposable metric continuum `S`, must `T({p})` have empty
interior for every `p ∈ S`? The answer is yes. This is the contrapositive of Theorem 3.12 (one
direction of Corollary 3.13) of J. Camargo and C. Uzcátegui, *Continuity of the Jones' set
function T*, Proc. Amer. Math. Soc. 145 (2017) 893–899 (arXiv:1511.07083), which was read in
full.

The proof is in `TopologyByExample.OpenProblems.Solutions.JonesTContinuous.Decomposition`. The
paper's partition theorem (its Theorem 3.4) and Theorem 3.12 are followed there, rewritten with
open sets instead of sequences and for compact Hausdorff continua; metrizability is never used.
The paper cites idempotence of `T` to S. Macías, *Topics on Continua* (2005), Theorem 3.2.8, the
existence of a minimal block to S. Macías, Colloq. Math. 109 (2007) 163–170, Theorem 3.7, and the
case `T({p}) = S` of Theorem 3.12 to the same book, Theorem 3.1.34; it also uses the
connectedness of `T({x})`. Those two sources were not obtained; these facts are proved here by
our own arguments. Not claimed as new.

## Main results

* `proved`: the problem's statement.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems.Solutions.JonesTContinuous

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4033

/-- If Jones's set function `T` is continuous on a decomposable metric continuum, then every
`T({p})` has empty interior. -/
theorem proved :
    PearlTopologyProceedings2.Lewis150BellamyTContinuousDecomposableEmptyInteriorSingletons := by
  intro S _ hS hdec hT p
  obtain ⟨⟨_, _, _, _⟩, _⟩ := hS
  exact JonesTCont.interior_jonesT_singleton_eq_empty hT hdec.2 p

end TopologyByExample.OpenProblems.Solutions.TbeOp4033

end
end _Consolidated_020

-- Source: TbeOp2083.lean
section _Consolidated_021

/-!
# A metric continuum with no continuous surjection onto its hyperspace of subcontinua

We prove `PearlTopologyProceedings2.PrajsContinuumNoSurjectionOntoSubcontinuaHyperspace`: there is
a metric continuum `X` admitting no continuous surjection onto its hyperspace `C(X)` of
subcontinua with the Vietoris topology. This answers Question 2 of I. Krzemińska and J. R. Prajs,
*On continua whose hyperspace of subcontinua is σ-locally connected*, Topology Appl. 96 (1999)
53–61, as recorded in the Topology Proceedings problem collection.

The result is due to A. Illanes, *A continuum whose hyperspace of subcontinua is not its
continuous image*, Proc. Amer. Math. Soc. 135 (2007), no. 12, 4019–4022, read in the author's
preprint of the same title (dated 7 April 2005); the published version was not read, and the
numbering of properties and claims is that of the preprint. The preprint allows any sequence of
packman continua with a path-lifting property; we use the explicit model of `Defs` and prove the
properties (e)–(h) it needs for that model (the path lifting in the restricted form used), and in
place of the facts the preprint cites from Nadler's *Hyperspaces of Sets* and of its retraction
onto the circle we use direct arguments (see `Hyper`, `Claims` and `Main`). Not claimed as new.

The continuum is the space `X` of `Defs`; `Main.no_surjection` shows that no continuous,
connected-valued map from `X` to `NonemptyCompacts X` takes every connected value, and a
continuous surjection onto `C(X)` would give one, since the passage from the Vietoris hyperspace
of subcontinua to `NonemptyCompacts X` is continuous (`Hyper.continuous_toNC`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set TopologicalSpace
open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.IllanesContinuum

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2083

/-- There is a metric continuum admitting no continuous surjection onto its hyperspace of
subcontinua. -/
theorem proved : PearlTopologyProceedings2.PrajsContinuumNoSurjectionOntoSubcontinuaHyperspace := by
  refine ⟨X, inferInstance, isMetricContinuum, ?_⟩
  rintro ⟨f, hf, hfs⟩
  refine no_surjection ⟨toNC ∘ f, ⟨continuous_toNC.comp hf, fun x => (f x).property, ?_⟩⟩
  intro L hL
  obtain ⟨K, rfl⟩ := exists_toNC_eq L hL
  obtain ⟨x, hx⟩ := hfs K
  exact ⟨x, by simp only [Function.comp_apply, hx]⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2083

end
end _Consolidated_021

-- Source: TbeOp3363.lean
section _Consolidated_022

/-!
# Continuity of `T` implies continuity of `K`

Problem TBE-OP-3363 (W. Lewis, *Problems from Topology Proceedings* (2003), continuum theory,
Problem 149, posed by Bellamy) asks: if Jones's set function `T` is continuous for a continuum
`S`, is the set function `K` also continuous for `S`? Here `K(A)` is the intersection of all
subcontinua having `A` in their interior, and continuity is as a self-map of the hyperspace of
nonempty closed subsets with the Vietoris topology. The answer is yes, for compact Hausdorff
continua and so in particular for the metric continua of the catalogue statement.

The proof is in `TopologyByExample.OpenProblems.Solutions.JonesTContinuous.KContinuous`. It
rests on the symmetry of the relation `y ∈ T({x})` for continua on which `T` is continuous, a
consequence of the partition theorem of J. Camargo and C. Uzcátegui, *Continuity of the Jones'
set function T*, Proc. Amer. Math. Soc. 145 (2017) 893–899 (arXiv:1511.07083, read in full),
formalized in `TopologyByExample.OpenProblems.Solutions.JonesTContinuous.Decomposition`. The
deduction of the continuity of `K` is our own argument; no published source recording the answer
was found. S. Macías, *A note on the set functions T and K*, Topology Proc. 46 (2015) 55–65, and
his book *Set Function T* (Springer, 2021) were not obtained and may treat the question. Not
claimed as new.

## Main results

* `proved`: the problem's statement.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems.Solutions.JonesTContinuous

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3363

/-- If Jones's set function `T` is continuous for a metric continuum, so is `K`. -/
theorem proved : PearlTopologyProceedings2.Lewis149BellamyTContinuousImpliesKContinuous := by
  intro S _ hS hT
  obtain ⟨⟨_, _, _, _⟩, _⟩ := hS
  exact ⟨vjonesK, JonesTCont.continuous_vjonesK hT, fun _ => rfl⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3363

end
end _Consolidated_022

-- Source: TbeOp1237.lean
section _Consolidated_023

/-!
# Bellamy's problem: continuity of `T` implies `T`-additivity

Problem TBE-OP-1237 (Lewis's list, Problem 151, attributed to Bellamy) asks: if Jones's set
function `T` is continuous on a metric continuum `S`, must `S` be `T`-additive, that is,
`T(A ∪ B) = T(A) ∪ T(B)` for all closed `A, B ⊆ S`? The answer is yes. This is Corollary 3.8 of
J. Camargo and C. Uzcátegui, *Continuity of the Jones' set function T*, Proc. Amer. Math. Soc.
145 (2017) 893–899 (arXiv:1511.07083), which was read in full.

The paper's proof goes through its Theorem 3.7 (the sets `T({x})` form a continuous decomposition
with locally connected quotient, the local connectedness taken from S. Macías, Colloq. Math. 109
(2007) 163–170, Theorem 3.4) and S. Macías, *Topics on Continua* (2005), Corollary 3.2.15; the
book is also cited there for Theorem 3.1.46. None of these sources was obtained. The additivity
argument formalized here is therefore our own: a localization lemma for `T`, the open sets of
non-additive pairs and their relative clopenness, connectedness im kleinen at the blocks
`T({a})` of a non-additive pair, induction over finite sets, and approximation of a closed set by
its finite subsets. It works for compact Hausdorff continua (metrizability is never used) and is
not claimed as new. The partition of the space into the sets `T({x})`, which it uses, follows the
paper's Theorem 3.4. The proofs are in the modules `Localization`, `Decomposition`, `Pairs` and
`Additive` of `TopologyByExample.OpenProblems.Solutions.JonesTContinuous`.

## Main results

* `proved`: the problem's statement.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems.Solutions.JonesTContinuous

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1237

/-- If Jones's set function `T` is continuous on a metric continuum, then the continuum is
`T`-additive. -/
theorem proved : PearlTopologyProceedings2.Lewis151BellamyTContinuousImpliesTAdditive := by
  intro S _ hS hT A B hA hB
  obtain ⟨⟨_, _, _, _⟩, _⟩ := hS
  exact JonesTCont.jonesT_union hT hA hB

end TopologyByExample.OpenProblems.Solutions.TbeOp1237

end
end _Consolidated_023

-- Source: TbeOp0280.lean
section _Consolidated_024

/-!
# TBE-OP-0280: `OCA` implies that every autohomeomorphism of `ℕ*` is trivial

We prove `PearlTopologyProceedings2.OxfordMoore2OcaImpliesAllBetaNatRemainderAutohomeosTrivial`,
the question (Moore, Problem 2 of the Oxford 2000 problem list) whether Todorčević's Open Coloring
Axiom alone makes every autohomeomorphism of `ℕ*` trivial. The positive answer is due to
B. De Bondt, I. Farah and A. Vignati, *Trivial isomorphisms between reduced products*,
arXiv:2307.06731 (an arXiv preprint). This file only applies the formalization in
`TopologyByExample.OpenProblems.Solutions.OcaTrivial.Final`; see that file for which parts
follow the paper and which arguments are our own.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0280

open TopologyByExample.OpenProblems

/-- **TBE-OP-0280** holds: under `OCA`, every autohomeomorphism of `ℕ*` is trivial
(De Bondt–Farah–Vignati). -/
theorem proved :
    PearlTopologyProceedings2.OxfordMoore2OcaImpliesAllBetaNatRemainderAutohomeosTrivial :=
  fun hO h => OcaTrivial.trivial_of_ocat hO h

end TopologyByExample.OpenProblems.Solutions.TbeOp0280

end
end _Consolidated_024

-- Source: TbeOp3642.lean
section _Consolidated_025

/-!
# Bellamy's problem: the quotient by the sets `T({p})` is locally connected

Problem TBE-OP-3642 (Lewis's list, Problem 152, attributed to Bellamy) asks: if Jones's set
function `T` is continuous on a metric continuum `S`, is the finest quotient of `S` collapsing
each `T({p})` to a point locally connected? The answer is yes: this is part of Theorem 3.7 of
J. Camargo and C. Uzcátegui, *Continuity of the Jones' set function T*, Proc. Amer. Math. Soc. 145
(2017) 893–899 (arXiv:1511.07083), which was read in full. Since the relation `y ∈ T({x})` is
already an equivalence relation (the paper's Theorem 3.4), the finest such quotient has the sets
`T({p})` as its fibres. The paper takes the local connectedness from S. Macías, Colloq. Math. 109
(2007) 163–170, Theorem 3.4, which was not obtained; the argument used here is our own
(`TopologyByExample.OpenProblems.Solutions.JonesTContinuous.Quotient`) and does not use
metrizability. Not claimed as new.

## Main results

* `proved`: the problem's statement.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems.Solutions.JonesTContinuous

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3642

/-- If Jones's set function `T` is continuous on a metric continuum `S`, the finest quotient of
`S` collapsing each `T({p})` is locally connected. -/
theorem proved :
    PearlTopologyProceedings2.Lewis152BellamyTContinuousQuotientLocallyConnected := by
  intro S Q _ _ q hS hT hq hgen
  obtain ⟨⟨_, _, _, _⟩, _⟩ := hS
  have hfib : ∀ x y : S, q x = q y ↔ y ∈ jonesT ({x} : Set S) := by
    intro x y
    rw [hgen]
    exact ⟨fun H => H _ (jonesSetoid hT).iseqv.refl (fun _ _ => (jonesSetoid hT).iseqv.symm)
      (fun _ _ _ => (jonesSetoid hT).iseqv.trans) (fun _ _ hab => hab),
      fun hxy R _ _ _ hR => hR x y hxy⟩
  exact JonesTCont.locallyConnectedSpace_of_isQuotientMap hT hq hfib

end TopologyByExample.OpenProblems.Solutions.TbeOp3642

end
end _Consolidated_025
