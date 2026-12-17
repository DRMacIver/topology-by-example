/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
public import Mathlib.Data.Set.Countable
public import Mathlib.Topology.MetricSpace.CantorScheme
public import Mathlib.Topology.Perfect
public import Mathlib.Topology.Separation.GDelta
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.SparseTwin013
public import TopologyByExample.Theorems.TinyBundle001
public import TopologyByExample.Theorems.TinyBundle002
public import TopologyByExample.Theorems.ZeroSetCompactness

/-!
# `TopologyByExample.Theorems.TinyBundle005`

Antichain bundle of 5 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.PerfectCardinality
section _Consolidated_001

/-!
# Cardinality of nonempty perfect compact Hausdorff spaces

An actual binary tree of nonempty perfect closed subsets is constructed by
successive splitting. Compactness gives all branch intersections and disjoint
siblings give distinct branch points. No metrizability is assumed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal Function

namespace TopologyByExample.CardinalFunctions

namespace PerfectCardinality

universe u
variable (X : Type u) [TopologicalSpace X]

/-- A nonempty perfect closed subset, retained throughout the splitting construction. -/
structure Piece where
  /-- The underlying closed set. -/
  carrier : Set X
  /-- Every point is a limit point of the set. -/
  perfect : Perfect carrier
  /-- The set is nonempty. -/
  nonempty : carrier.Nonempty

variable {X} [T2Space X] [CompactSpace X]

/-- Two disjoint nonempty perfect children of a perfect piece. -/
structure Split (P : Piece X) where
  /-- The first child. -/
  left : Piece X
  /-- The second child. -/
  right : Piece X
  /-- The first child lies in its parent. -/
  left_subset : left.carrier ⊆ P.carrier
  /-- The second child lies in its parent. -/
  right_subset : right.carrier ⊆ P.carrier
  /-- Distinct children are disjoint. -/
  disjoint : Disjoint left.carrier right.carrier

/-- Construct the two children using disjoint neighbourhood closures. -/
def split (P : Piece X) : Split P := by
  apply Classical.choice
  obtain ⟨A, B, hA, hB, hd⟩ := P.perfect.splitting P.nonempty
  exact ⟨⟨⟨A, hA.1, hA.2.1⟩, ⟨B, hB.1, hB.2.1⟩, hA.2.2, hB.2.2, hd⟩⟩

/-- Choose one of the two children. -/
def child (P : Piece X) (b : Bool) : Piece X :=
  if b then (split P).right else (split P).left

/-- A child lies in its parent. -/
theorem child_subset (P : Piece X) (b : Bool) : (child P b).carrier ⊆ P.carrier := by
  cases b
  · exact (split P).left_subset
  · exact (split P).right_subset

/-- The two children are disjoint. -/
theorem children_disjoint (P : Piece X) :
    Disjoint (child P false).carrier (child P true).carrier :=
  (split P).disjoint

/-- The binary tree, with the latest choice at the head of each finite list. -/
def tree (P : Piece X) : List Bool → Piece X
  | [] => P
  | b :: l => child (tree P l) b

/-- The closed sets at successive nodes of the tree are nested. -/
theorem tree_antitone (P : Piece X) : CantorScheme.Antitone (fun l => (tree P l).carrier) :=
  fun l b => child_subset (tree P l) b

/-- Different children of any tree node have disjoint carriers. -/
theorem tree_disjoint (P : Piece X) : CantorScheme.Disjoint (fun l => (tree P l).carrier) := by
  intro l a b hab
  cases a <;> cases b
  · exact (hab rfl).elim
  · exact children_disjoint (tree P l)
  · exact (children_disjoint (tree P l)).symm
  · exact (hab rfl).elim

/-- Compactness gives a nonempty intersection along every infinite binary branch. -/
theorem branch_nonempty (P : Piece X) (b : ℕ → Bool) :
    (⋂ n, (tree P (PiNat.res b n)).carrier).Nonempty := by
  apply IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
  · intro n
    rw [PiNat.res_succ]
    exact tree_antitone P _ _
  · intro n
    exact (tree P (PiNat.res b n)).nonempty
  · exact (tree P (PiNat.res b 0)).perfect.isClosed.isCompact
  · intro n
    exact (tree P (PiNat.res b n)).perfect.isClosed

/-- Branch intersections produce an injection of binary sequences into the ambient space. -/
theorem exists_binary_injection (P : Piece X) : ∃ f : (ℕ → Bool) → X, Injective f := by
  let A : List Bool → Set X := fun l => (tree P l).carrier
  let f : (ℕ → Bool) → X := fun b => (CantorScheme.inducedMap A).2 ⟨b, branch_nonempty P b⟩
  refine ⟨f, fun b c hbc => ?_⟩
  exact congrArg Subtype.val ((tree_disjoint P).map_injective hbc)

/-- Any compact Hausdorff space containing a nonempty perfect subset has continuum many points. -/
theorem continuum_le_cardinal (P : Piece X) : 𝔠 ≤ #X := by
  obtain ⟨f, hf⟩ := exists_binary_injection P
  have hg : Injective (fun b : ULift.{u} (ℕ → Bool) => f b.down) :=
    hf.comp ULift.down_injective
  have h := mk_le_of_injective hg
  simpa using h

end PerfectCardinality

universe u
variable {X : Type u} [TopologicalSpace X]

/-- Infinite local character rules out isolated points. -/
theorem perfectSpace_of_aleph0_le_localCharacter (h : ∀ x : X, ℵ₀ ≤ localCharacter x) :
    PerfectSpace X := by
  apply perfectSpace_iff_forall_not_isolated.mpr
  intro x
  apply neBot_iff.mpr
  intro hx
  have he := localCharacter_eq_one_of_isOpen_singleton
    ((isOpen_singleton_iff_punctured_nhds x).mpr hx)
  exact not_le_of_gt one_lt_aleph0 (he ▸ h x)

/-- The countable instance of the Čech–Pospíšil lower-character theorem. -/
theorem continuum_le_cardinal_of_aleph0_le_localCharacter
    [CompactSpace X] [T2Space X] [Nonempty X] (h : ∀ x : X, ℵ₀ ≤ localCharacter x) :
    𝔠 ≤ #X := by
  have : PerfectSpace X := perfectSpace_of_aleph0_le_localCharacter h
  exact PerfectCardinality.continuum_le_cardinal
    ⟨Set.univ, PerfectSpace.univ_perfect X, univ_nonempty⟩

end TopologyByExample.CardinalFunctions
end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.PlaneRectangle
section _Consolidated_002

/-!
# Thin rectangles joining two open subsets of the plane

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology
namespace TopologyByExample.PlaneRectangle

/-- Two distinct points in prescribed open sets can be the lower corners of an
embedded thin rectangle contained in a prescribed open convex neighbourhood. -/
theorem exists_rectangle_within {U V O : Set ℂ} (hU : IsOpen U) (hV : IsOpen V)
    (hO : IsOpen O) (hcO : Convex ℝ O)
    {a b : ℂ} (ha : a ∈ U) (hb : b ∈ V) (hab : a ≠ b) (haO : a ∈ O) (hbO : b ∈ O) :
    ∃ p : C(unitInterval × unitInterval, ℂ), Function.Injective p ∧
      (∀ t, p (0, t) ∈ U) ∧ (∀ t, p (1, t) ∈ V) ∧ ∀ z, p z ∈ O := by
  let p : ℝ → unitInterval × unitInterval → ℂ := fun e z ↦
    a + (b - a) * ((z.1 : ℂ) + (e : ℂ) * (z.2 : ℂ) * Complex.I)
  let W : Set (ℝ × (unitInterval × unitInterval)) :=
    {q | p q.1 (0, q.2.2) ∈ U ∧ p q.1 (1, q.2.2) ∈ V ∧ p q.1 q.2 ∈ O}
  have hW : IsOpen W := by
    apply (hU.preimage ?_).inter ((hV.preimage ?_).inter (hO.preimage ?_))
    all_goals dsimp [p]; fun_prop
  have hsub : ({0} : Set ℝ) ×ˢ (univ : Set (unitInterval × unitInterval)) ⊆ W := by
    rintro ⟨e, z⟩ ⟨he, _⟩
    have he0 : e = 0 := he
    subst e
    have hz := hcO.add_smul_sub_mem haO hbO z.1.property
    have hzO : p 0 z ∈ O := by
      simpa [p, Complex.real_smul, mul_comm] using hz
    exact ⟨by simpa [p] using ha, by simpa [p] using hb, hzO⟩
  obtain ⟨A, B, hA, _, h0A, hIB, hAB⟩ :=
    generalized_tube_lemma isCompact_singleton isCompact_univ hW hsub
  obtain ⟨d, hd, hdA⟩ := Metric.isOpen_iff.mp hA 0 (h0A (mem_singleton 0))
  have he : 0 < d / 2 := half_pos hd
  have heA : d / 2 ∈ A := hdA (by
    simpa [Metric.mem_ball, Real.dist_eq, abs_of_pos he, abs_of_pos hd] using half_lt_self hd)
  refine ⟨⟨p (d / 2), by dsimp [p]; fun_prop⟩, ?_, ?_, ?_, ?_⟩
  · intro x y hxy
    have hba : b - a ≠ 0 := sub_ne_zero.mpr hab.symm
    have h := mul_left_cancel₀ hba (add_left_cancel hxy)
    have hr := congrArg Complex.re h
    have hi := congrArg Complex.im h
    simp only [Complex.ofReal_div, Complex.ofReal_ofNat, Complex.add_re, Complex.ofReal_re,
      Complex.mul_re, Complex.div_ofNat_re, Complex.div_ofNat_im, Complex.ofReal_im,
      zero_div, mul_zero, sub_zero, Complex.I_re, Complex.mul_im, zero_mul, add_zero,
      Complex.I_im, mul_one, sub_self, Complex.add_im, zero_add, mul_eq_mul_left_iff,
      div_eq_zero_iff, hd.ne', OfNat.ofNat_ne_zero, or_self, or_false] at hr hi
    exact Prod.ext (Subtype.ext hr) (Subtype.ext hi)
  · intro t
    exact (hAB (show (d / 2, (0, t)) ∈ A ×ˢ B from
      ⟨heA, hIB (mem_univ (0, t))⟩)).1
  · intro t
    exact (hAB (show (d / 2, (0, t)) ∈ A ×ˢ B from
      ⟨heA, hIB (mem_univ (0, t))⟩)).2.1
  · intro z
    exact (hAB (show (d / 2, z) ∈ A ×ˢ B from ⟨heA, hIB (mem_univ z)⟩)).2.2

/-- Two disjoint nonempty open sets in the complex plane leave a nondegenerate
compact connected set outside their union, inside an open convex neighbourhood. -/
theorem exists_compact_connected_outside_complex_within {U V O : Set ℂ}
    (hU : IsOpen U) (hV : IsOpen V) (hUn : U.Nonempty) (hVn : V.Nonempty)
    (hd : Disjoint U V) (hO : IsOpen O) (hcO : Convex ℝ O)
    (hUO : U ⊆ O) (hVO : V ⊆ O) :
    ∃ K : Set ℂ, IsCompact K ∧ IsPreconnected K ∧ K.Nontrivial ∧ K ⊆ (U ∪ V)ᶜ ∧ K ⊆ O := by
  obtain ⟨f, hfU, hfV, hf0⟩ :=
    PlaneSeparation.exists_signed_separator hU hV hUn hVn hd
  obtain ⟨a, ha⟩ := hVn
  obtain ⟨b, hb⟩ := hUn
  have hab : a ≠ b := by
    intro he
    exact Set.disjoint_left.mp hd (he ▸ hb) ha
  obtain ⟨p, hp, hpV, hpU, hpO⟩ :=
    exists_rectangle_within hV hU hO hcO ha hb hab (hVO ha) (hUO hb)
  obtain ⟨K, hK, hc, hnt, hzero⟩ := RectangleIVT.exists_compact_connected_zeros (f.comp p)
    (fun t ↦ hfV _ (hpV t)) (fun t ↦ hfU _ (hpU t))
  refine ⟨p '' K, hK.image p.continuous, hc.image p p.continuous.continuousOn,
    hnt.image hp, ?_, ?_⟩
  · rintro z ⟨x, hx, rfl⟩
    exact (hf0 (p x)).mp (hzero x hx)
  · rintro z ⟨x, _, rfl⟩
    exact hpO x

/-- Two disjoint nonempty open sets in the real plane leave a nondegenerate
compact connected set outside their union, inside an open convex neighbourhood. -/
theorem exists_compact_connected_outside_within {U V O : Set (ℝ × ℝ)}
    (hU : IsOpen U) (hV : IsOpen V) (hUn : U.Nonempty) (hVn : V.Nonempty)
    (hd : Disjoint U V) (hO : IsOpen O) (hcO : Convex ℝ O)
    (hUO : U ⊆ O) (hVO : V ⊆ O) :
    ∃ K : Set (ℝ × ℝ), IsCompact K ∧ IsPreconnected K ∧ K.Nontrivial ∧
      K ⊆ (U ∪ V)ᶜ ∧ K ⊆ O := by
  let e := Complex.equivRealProdCLM.toHomeomorph
  have hUn' : (e ⁻¹' U).Nonempty := by
    obtain ⟨x, hx⟩ := hUn
    exact ⟨e.symm x, by simpa using hx⟩
  have hVn' : (e ⁻¹' V).Nonempty := by
    obtain ⟨x, hx⟩ := hVn
    exact ⟨e.symm x, by simpa using hx⟩
  obtain ⟨K, hK, hc, hnt, hsub, hKO⟩ := exists_compact_connected_outside_complex_within
    (hU.preimage e.continuous) (hV.preimage e.continuous) hUn' hVn' (hd.preimage e)
    (hO.preimage e.continuous) (hcO.linear_preimage Complex.equivRealProdCLM.toLinearMap)
    (fun _ hx ↦ hUO hx) (fun _ hx ↦ hVO hx)
  refine ⟨e '' K, hK.image e.continuous, hc.image e e.continuous.continuousOn,
    hnt.image e.injective, ?_, ?_⟩
  · rintro z ⟨x, hx, rfl⟩
    exact hsub hx
  · rintro z ⟨x, hx, rfl⟩
    exact hKO hx

/-- Two distinct points in prescribed open sets can be the lower corners of an
embedded thin rectangle whose end edges stay in those sets. -/
theorem exists_rectangle {U V : Set ℂ} (hU : IsOpen U) (hV : IsOpen V)
    {a b : ℂ} (ha : a ∈ U) (hb : b ∈ V) (hab : a ≠ b) :
    ∃ p : C(unitInterval × unitInterval, ℂ), Function.Injective p ∧
      (∀ t, p (0, t) ∈ U) ∧ ∀ t, p (1, t) ∈ V := by
  obtain ⟨p, hp, hU', hV', _⟩ := exists_rectangle_within hU hV isOpen_univ
    convex_univ ha hb hab (mem_univ a) (mem_univ b)
  exact ⟨p, hp, hU', hV'⟩

/-- Two disjoint nonempty open sets in the complex plane leave a nondegenerate
compact connected set outside their union. -/
theorem exists_compact_connected_outside_complex {U V : Set ℂ}
    (hU : IsOpen U) (hV : IsOpen V) (hUn : U.Nonempty) (hVn : V.Nonempty)
    (hd : Disjoint U V) :
    ∃ K : Set ℂ, IsCompact K ∧ IsPreconnected K ∧ K.Nontrivial ∧ K ⊆ (U ∪ V)ᶜ := by
  obtain ⟨K, hK, hc, hn, hsub, _⟩ := exists_compact_connected_outside_complex_within
    hU hV hUn hVn hd isOpen_univ convex_univ (subset_univ _) (subset_univ _)
  exact ⟨K, hK, hc, hn, hsub⟩

/-- Two disjoint nonempty open sets in the real plane leave a nondegenerate
compact connected set outside their union. -/
theorem exists_compact_connected_outside {U V : Set (ℝ × ℝ)}
    (hU : IsOpen U) (hV : IsOpen V) (hUn : U.Nonempty) (hVn : V.Nonempty)
    (hd : Disjoint U V) :
    ∃ K : Set (ℝ × ℝ), IsCompact K ∧ IsPreconnected K ∧ K.Nontrivial ∧
      K ⊆ (U ∪ V)ᶜ := by
  obtain ⟨K, hK, hc, hn, hsub, _⟩ := exists_compact_connected_outside_within
    hU hV hUn hVn hd isOpen_univ convex_univ (subset_univ _) (subset_univ _)
  exact ⟨K, hK, hc, hn, hsub⟩

end TopologyByExample.PlaneRectangle
end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.SelectionBasic
section _Consolidated_003

/-!
# Countable spaces and basic selection implications

Countable spaces are Rothberger. Hurewicz spaces are Menger, with the case
of an input cover admitting a finite subcover treated separately. The proof
uses actual finite subfamilies and the family of their members, not a list
in which repetition changes the meaning of a gamma cover.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample.SelectionPrinciples

universe u
variable {X : Type u} [TopologicalSpace X]

omit [TopologicalSpace X] in
/-- A nonempty nontrivial cover can exist only on a nonempty type. -/
theorem IsCover.nonempty_type {𝒰 : Set (Set X)} (h𝒰 : IsCover 𝒰) : Nonempty X := by
  obtain ⟨U, hU⟩ := h𝒰.nonempty
  have hne : U ≠ univ := fun h ↦ h𝒰.not_univ (h ▸ hU)
  obtain ⟨x, _⟩ := nonempty_compl.mpr hne
  exact ⟨x⟩

/-- Every countable space has the Rothberger property. -/
theorem rothberger_of_countable [Countable X] : Rothberger X := by
  classical
  intro 𝒰 h𝒰
  let : Nonempty X := (h𝒰 0).toIsCover.nonempty_type
  obtain ⟨e, he⟩ := exists_surjective_nat X
  choose U hU hx using fun n ↦ (h𝒰 n).covers (e n)
  refine ⟨U, hU, ⟨⟨range_nonempty U, ?_, ?_⟩, ?_⟩⟩
  · intro x
    obtain ⟨n, rfl⟩ := he x
    exact ⟨U n, mem_range_self n, hx n⟩
  · rintro ⟨n, hn⟩
    exact (h𝒰 n).not_univ (hn ▸ hU n)
  · rintro V ⟨n, rfl⟩
    exact (h𝒰 n).isOpen _ (hU n)

/-- Finite selections form an open cover when their members cover every point. -/
theorem isOpenCover_iUnion_selections [Nonempty X]
    {𝒰 : ℕ → Set (Set X)} (h𝒰 : ∀ n, IsOpenCover (𝒰 n))
    (F : ℕ → Finset (Set X)) (hF : ∀ n, (↑(F n) : Set (Set X)) ⊆ 𝒰 n)
    (hc : ∀ x, ∃ n, ∃ U ∈ F n, x ∈ U) :
    IsOpenCover (⋃ n, (↑(F n) : Set (Set X))) := by
  classical
  refine ⟨⟨?_, ?_, ?_⟩, ?_⟩
  · obtain ⟨x⟩ := ‹Nonempty X›
    obtain ⟨n, U, hU, _⟩ := hc x
    exact ⟨U, mem_iUnion.mpr ⟨n, hU⟩⟩
  · intro x
    obtain ⟨n, U, hU, hx⟩ := hc x
    exact ⟨U, mem_iUnion.mpr ⟨n, hU⟩, hx⟩
  · intro h
    obtain ⟨n, hn⟩ := mem_iUnion.mp h
    exact (h𝒰 n).not_univ (hF n hn)
  · intro U hU
    obtain ⟨n, hn⟩ := mem_iUnion.mp hU
    exact (h𝒰 n).isOpen U (hF n hn)

/-- Finite-union selection into open covers implies the Menger property. -/
theorem menger_of_uFinite_open_open
    (h : UFinite (openCovers X) (openCovers X)) : Menger X := by
  classical
  intro 𝒰 h𝒰
  let : Nonempty X := (h𝒰 0).toIsCover.nonempty_type
  by_cases hn : ∀ n, NoFiniteSubcover (𝒰 n)
  · obtain ⟨F, hF, hc⟩ := h 𝒰 h𝒰 hn
    refine ⟨F, hF, isOpenCover_iUnion_selections h𝒰 F hF ?_⟩
    intro x
    obtain ⟨V, ⟨n, rfl⟩, hx⟩ := hc.covers x
    obtain ⟨U, hU, hxU⟩ := hx
    exact ⟨n, U, hU, hxU⟩
  · simp only [NoFiniteSubcover, not_forall, not_ne_iff, exists_prop] at hn
    obtain ⟨n, F, hF, hc⟩ := hn
    let G : ℕ → Finset (Set X) := fun k ↦ if k = n then F else ∅
    have hG : ∀ k, (↑(G k) : Set (Set X)) ⊆ 𝒰 k := by
      intro k
      by_cases hk : k = n
      · simpa [G, hk] using hF
      · simp only [G, ite_eq_right hk, Finset.coe_empty, empty_subset]
    refine ⟨G, hG, isOpenCover_iUnion_selections h𝒰 G hG ?_⟩
    intro x
    have hx : x ∈ ⋃₀ (↑F : Set (Set X)) := hc.symm ▸ mem_univ x
    obtain ⟨U, hU, hxU⟩ := hx
    exact ⟨n, U, by simpa [G] using hU, hxU⟩

/-- Every Hurewicz space is Menger. -/
theorem Hurewicz.menger (h : Hurewicz X) : Menger X :=
  menger_of_uFinite_open_open (h.mono subset_rfl (fun _ h ↦ h.1))

/-- Every countable space is Menger. -/
theorem menger_of_countable [Countable X] : Menger X := rothberger_of_countable.menger

end TopologyByExample.SelectionPrinciples
end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.SparseTwin073
section _Consolidated_004

/-!
# `TopologyByExample.Theorems.SparseTwin073`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.LocallyConnectedZeroDimensional
section _Consolidated_001

/-!
# Perfect normality of locally connected zero-dimensional spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample
variable {X : Type*} [TopologicalSpace X] [LocallyConnectedSpace X] [ZeroDimensionalSpace X]

/-- Every open set in a locally connected zero-dimensional space is closed. -/
theorem isClosed_of_isOpen_of_locallyConnected_zeroDimensional {U : Set X} (hU : IsOpen U) :
    IsClosed U := by
  rw [← isOpen_compl_iff]
  apply isOpen_iff_forall_mem_open.mpr
  intro x hx
  refine ⟨connectedComponent x, ?_, isOpen_connectedComponent, mem_connectedComponent⟩
  intro y hy hyU
  have hsub := connectedComponent_subset_of_isOpen hU hyU
  rw [← connectedComponent_eq hy] at hsub
  exact hx (hsub mem_connectedComponent)

/-- Every closed set in a locally connected zero-dimensional space is open. -/
theorem isOpen_of_isClosed_of_locallyConnected_zeroDimensional {F : Set X} (hF : IsClosed F) :
    IsOpen F := by
  simpa only [compl_compl] using
    (isClosed_of_isOpen_of_locallyConnected_zeroDimensional hF.isOpen_compl).isOpen_compl

/-- A locally connected zero-dimensional space is perfectly normal. -/
theorem perfectlyNormalSpace_of_locallyConnected_zeroDimensional : PerfectlyNormalSpace X where
  normal s t hs ht hst :=
    ⟨s, t, isOpen_of_isClosed_of_locallyConnected_zeroDimensional hs,
      isOpen_of_isClosed_of_locallyConnected_zeroDimensional ht, subset_rfl, subset_rfl, hst⟩
  closed_gdelta _ hs := (isOpen_of_isClosed_of_locallyConnected_zeroDimensional hs).isGδ

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.PathClasses
section _Consolidated_002

/-!
# Unique path classes, including in the empty space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A homeomorphism preserves emptiness. -/
theorem Homeomorph.isEmpty_iff (e : X ≃ₜ Y) : IsEmpty X ↔ IsEmpty Y :=
  e.toEquiv.isEmpty_congr

/-- Each pair of points has exactly one path class iff the space is empty or simply connected. -/
theorem uniquePathClass_iff :
    (∀ x y : X, Nonempty (Unique (Path.Homotopic.Quotient x y))) ↔
      IsEmpty X ∨ SimplyConnectedSpace X := by
  rw [simply_connected_iff_unique_homotopic]
  rcases isEmpty_or_nonempty X with h | h
  · exact ⟨fun _ ↦ .inl h, fun _ x ↦ isEmptyElim x⟩
  · exact ⟨fun hp ↦ .inr ⟨h, hp⟩, fun hp ↦ (hp.resolve_left (not_isEmpty_iff.mpr h)).2⟩

/-- A homeomorphism preserves the unique path class condition. -/
theorem Homeomorph.uniquePathClass_iff (e : X ≃ₜ Y) :
    (IsEmpty X ∨ SimplyConnectedSpace X) ↔ (IsEmpty Y ∨ SimplyConnectedSpace Y) :=
  or_congr e.toEquiv.isEmpty_congr e.toHomotopyEquiv.simplyConnectedSpace_iff

/-- A simply connected space is nonempty. -/
theorem not_isEmpty_of_simplyConnectedSpace [SimplyConnectedSpace X] : ¬ IsEmpty X :=
  not_isEmpty_iff.mpr inferInstance

/-- A simply connected space has a unique path class for each pair of points. -/
theorem uniquePathClass_of_simplyConnectedSpace [SimplyConnectedSpace X] :
    IsEmpty X ∨ SimplyConnectedSpace X :=
  .inr inferInstance

/-- The empty space has no pairs of points. -/
theorem uniquePathClass_of_isEmpty [IsEmpty X] : IsEmpty X ∨ SimplyConnectedSpace X :=
  .inl inferInstance

/-- The nonempty case of the unique path class condition is simple connectedness. -/
theorem simplyConnectedSpace_of_uniquePathClass
    (h : IsEmpty X ∨ SimplyConnectedSpace X) (hne : ¬ IsEmpty X) : SimplyConnectedSpace X :=
  h.resolve_left hne

/-- The unique path class condition entails path preconnectedness. -/
theorem pathPreconnectedSpace_of_uniquePathClass
    (h : IsEmpty X ∨ SimplyConnectedSpace X) : PathPreconnectedSpace X := by
  rcases h with h | h <;> infer_instance

end TopologyByExample

end
end _Consolidated_002

end _Consolidated_004

-- Source: TopologyByExample.Theorems.ZeroSetExtension
section _Consolidated_005

/-!
# Extending continuous maps from maximal zero-set filters

The extension is the limit of a representing ordinary ultrafilter. Continuity
uses zero-set neighborhoods; it does not identify inverse images of arbitrary
zero-sets with their membership sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace unitInterval
namespace TopologyByExample.ZeroSets

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A closed lower level set of a continuous real function is a zero-set. -/
theorem isZeroSet_le {f : X → ℝ} (hf : Continuous f) (c : ℝ) :
    IsZeroSet {x | f x ≤ c} := by
  refine ⟨fun x ↦ max (f x - c) 0, (hf.sub continuous_const).max continuous_const, ?_⟩
  ext x
  simp only [mem_preimage, mem_singleton_iff, mem_ofPred_eq]
  rw [max_eq_right_iff, sub_nonpos]

/-- A closed upper level set of a continuous real function is a zero-set. -/
theorem isZeroSet_ge {f : X → ℝ} (hf : Continuous f) (c : ℝ) :
    IsZeroSet {x | c ≤ f x} := by
  refine ⟨fun x ↦ max (c - f x) 0, (continuous_const.sub hf).max continuous_const, ?_⟩
  ext x
  simp only [mem_preimage, mem_singleton_iff, mem_ofPred_eq]
  rw [max_eq_right_iff, sub_nonpos]

/-- Pulling back a bundled zero-set along a continuous function. -/
def pullback {f : X → Y} (hf : Continuous f) (Z : ZeroSet Y) : ZeroSet X :=
  ⟨f ⁻¹' (Z : Set Y), Z.property.preimage hf⟩

namespace ZUltrafilter

variable [CompactSpace Y]

/-- The value of an extension at a maximal zero-set filter. -/
def value (f : X → Y) (F : ZUltrafilter X) : Y :=
  (F.representingUltrafilter.map f).lim

/-- The representing ordinary ultrafilter converges to the extension value. -/
theorem tendsto_value (f : X → Y) (F : ZUltrafilter X) :
    Tendsto f (F.representingUltrafilter : Filter X) (𝓝 (value f F)) :=
  (F.representingUltrafilter.map f).le_nhds_lim

/-- The extension value lies in the closure of the image of every member zero-set. -/
theorem value_mem_closure (f : X → Y) (F : ZUltrafilter X) {Z : ZeroSet X}
    (hZ : Z ∈ F.val) : value f F ∈ closure (f '' (Z : Set X)) := by
  apply mem_closure_of_tendsto (tendsto_value f F)
  exact Filter.mem_of_superset ((F.mem_representingUltrafilter Z).mpr hZ)
    (fun x hx ↦ mem_image_of_mem f hx)

/-- Membership of a pulled-back zero-set forces the value into that zero-set. -/
theorem value_mem_of_mem {f : X → Y} (hf : Continuous f) (F : ZUltrafilter X)
    (Z : ZeroSet Y) (hZ : pullback hf Z ∈ F.val) : value f F ∈ (Z : Set Y) :=
  (ZeroSet.isClosed Z).mem_of_tendsto (tendsto_value f F)
    ((F.mem_representingUltrafilter (pullback hf Z)).mpr hZ)

/-- An interior zero-set neighborhood of the value pulls back to a filter member. -/
theorem mem_of_value_mem_interior {f : X → Y} (hf : Continuous f) (F : ZUltrafilter X)
    (Z : ZeroSet Y) (hZ : value f F ∈ interior (Z : Set Y)) : pullback hf Z ∈ F.val := by
  by_contra hn
  obtain ⟨W, hW, hd⟩ := F.exists_disjoint_of_notMem hn
  have hs : f '' (W : Set X) ⊆ (interior (Z : Set Y))ᶜ := by
    rintro _ ⟨x, hx, rfl⟩ h
    exact disjoint_left.mp hd (show f x ∈ (Z : Set Y) from interior_subset h) hx
  exact (closure_minimal hs isOpen_interior.isClosed_compl) (value_mem_closure f F hW) hZ

variable [T2Space Y]

/-- A compact Hausdorff target admits continuous extensions from the zero-set filter space. -/
theorem continuous_value {f : X → Y} (hf : Continuous f) :
    Continuous (value f : ZUltrafilter X → Y) := by
  apply continuous_def.mpr
  intro V hV
  apply isOpen_iff_mem_nhds.mpr
  intro F hF
  obtain ⟨g, hg, hgF, hgV⟩ :=
    CompletelyRegularSpace.completely_regular_isOpen (value f F) V hV hF
  let Z : ZeroSet Y := ⟨{y | (1 / 2 : ℝ) ≤ g y},
    isZeroSet_ge (continuous_subtypeVal.comp hg) (1 / 2)⟩
  have hFn : F ∉ basic (pullback hf Z) := by
    intro h
    have hm := value_mem_of_mem hf F Z h
    change (1 / 2 : ℝ) ≤ g (value f F) at hm
    rw [hgF] at hm
    norm_num at hm
  refine mem_of_superset ((isClosed_basic (pullback hf Z)).isOpen_compl.mem_nhds hFn) ?_
  intro G hG
  by_contra hGV
  have hgG : (g (value f G) : ℝ) = 1 := congrArg Subtype.val (hgV hGV)
  have hGi : value f G ∈ interior (Z : Set Y) := by
    apply mem_interior_iff_mem_nhds.mpr
    have hopen : IsOpen {y | (1 / 2 : ℝ) < g y} :=
      isOpen_lt continuous_const (continuous_subtypeVal.comp hg)
    refine mem_of_superset (hopen.mem_nhds ?_) (fun y h ↦ by
      change (1 / 2 : ℝ) ≤ g y
      exact le_of_lt h)
    change (1 / 2 : ℝ) < g (value f G)
    rw [hgG]
    norm_num
  exact hG (mem_of_value_mem_interior hf G Z hGi)

/-- The extension agrees with the original map at point filters. -/
@[simp] theorem value_pure {f : X → Y} (hf : Continuous f) (x : X) :
    value f (pure x) = f x := by
  by_contra hne
  obtain ⟨g, hg, hg0, hg1⟩ := CompletelyRegularSpace.completely_regular
    (f x) {value f (pure x)} isClosed_singleton
      (by simpa only [mem_singleton_iff, eq_comm] using hne)
  let Z : ZeroSet Y := ⟨{y | (g y : ℝ) = 0},
    ⟨fun y ↦ g y, continuous_subtypeVal.comp hg, rfl⟩⟩
  have hZ : pullback hf Z ∈ (pure x).val := (mem_pure x _).mpr (by
    change (g (f x) : ℝ) = 0
    rw [hg0]; rfl)
  have hm := value_mem_of_mem hf (pure x) Z hZ
  change (g (value f (pure x)) : ℝ) = 0 at hm
  have h1 := congrArg Subtype.val (hg1 (mem_singleton _))
  exact one_ne_zero (h1.symm.trans hm)

end ZUltrafilter
end TopologyByExample.ZeroSets
end

end _Consolidated_005
