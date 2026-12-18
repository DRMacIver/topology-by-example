/-
Copyright (c) 2026 Evgenii Pavlov, Lucas Wiman, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Lucas Wiman, Deklan Webster
-/
module

public import Mathlib.Order.Zorn
public import Mathlib.SetTheory.Cardinal.Order
public import Mathlib.Topology.Algebra.FilterBasis
public import Mathlib.Topology.Algebra.Group.Pointwise
public import Mathlib.Topology.Algebra.Group.Quotient
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Compactness.NhdsKer
public import Mathlib.Topology.Order.T5
public import Mathlib.Topology.Sequences
public import TopologyByExample.OpenProblems.Definitions

/-!
# `TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer017`

DAG-level domain-clustered bundle of 10 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: AffineMinimality/Length.lean
section _Consolidated_001

/-!
# Conjugates of a continuous length on a topological group

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Filter Topology
open scoped Pointwise
namespace TopologyByExample.OpenProblems.Solutions.AffineMinimality

variable {G : Type*} [Group G]

private def tube (l : G → ℝ) (F : Finset G) (r : ℝ) : Set G :=
  {g | ∀ x ∈ F, l (x⁻¹ * g * x) < r}

@[instance_reducible] private noncomputable def tubes (l : G → ℝ) (h1 : l 1 = 0)
    (hm : ∀ a b, l (a * b) ≤ l a + l b) (hi : ∀ a, l a⁻¹ = l a) :
    GroupFilterBasis G := by
  classical
  refine { sets := {U | ∃ F r, 0 < r ∧ U = tube l F r}
           nonempty := ⟨tube l ∅ 1, ∅, 1, one_pos, rfl⟩
           inter_sets := ?_, one' := ?_, mul' := ?_, inv' := ?_, conj' := ?_ }
  · rintro _ _ ⟨F,r,hr,rfl⟩ ⟨F',r',hr',rfl⟩
    refine ⟨_, ⟨F ∪ F', min r r', lt_min hr hr', rfl⟩, ?_⟩
    intro g hg
    exact ⟨fun x hx => (hg x (Finset.mem_union_left _ hx)).trans_le (min_le_left ..),
      fun x hx => (hg x (Finset.mem_union_right _ hx)).trans_le (min_le_right ..)⟩
  · rintro _ ⟨F,r,hr,rfl⟩ x hx
    simpa only [mul_one, inv_mul_cancel, h1] using hr
  · rintro _ ⟨F,r,hr,rfl⟩
    refine ⟨_, ⟨F, r/2, by positivity, rfl⟩, ?_⟩
    rintro _ ⟨g,hg,h,hh,rfl⟩ x hx
    have e : x⁻¹ * (g*h) * x = (x⁻¹*g*x) * (x⁻¹*h*x) := by group
    rw [e]
    have a := hm (x⁻¹*g*x) (x⁻¹*h*x)
    linarith [hg x hx, hh x hx]
  · rintro _ ⟨F,r,hr,rfl⟩
    refine ⟨_, ⟨F,r,hr,rfl⟩, ?_⟩
    intro g hg x hx
    change l (x⁻¹*g⁻¹*x) < r
    rw [show x⁻¹*g⁻¹*x = (x⁻¹*g*x)⁻¹ by group, hi]
    exact hg x hx
  · rintro y _ ⟨F,r,hr,rfl⟩
    refine ⟨_, ⟨F.image (fun x => y⁻¹*x),r,hr,rfl⟩, ?_⟩
    intro g hg x hx
    convert hg (y⁻¹*x) (Finset.mem_image_of_mem _ hx) using 2; group

/-- A continuous length whose conjugates separate points yields a strictly coarser Hausdorff
group topology if its finitely many conjugate tests can be simultaneously arbitrarily small
outside one fixed identity neighborhood. -/
theorem not_minimal_of_length [t : TopologicalSpace G] [IsTopologicalGroup G]
    (l : G → ℝ) (h1 : l 1 = 0) (hm : ∀ a b, l (a * b) ≤ l a + l b)
    (hi : ∀ a, l a⁻¹ = l a) (hc : Continuous l)
    (hsep : ∀ g ≠ 1, ∃ x, 0 < l (x⁻¹ * g * x))
    (U : Set G) (hU : U ∈ 𝓝 (1 : G))
    (hF : ∀ (F : Finset G) (r : ℝ), 0 < r → ∃ g ∉ U, ∀ x ∈ F, l (x⁻¹ * g * x) < r) :
    ¬ IsMinimalGroup G := by
  classical
  let B := tubes l h1 hm hi
  have hle : t ≤ B.topology := by
    apply le_of_nhds_le_nhds
    intro g
    apply B.nhds_hasBasis g |>.ge_iff.mpr
    rintro _ ⟨F,r,hr,rfl⟩
    have h0 : IsOpen (tube l F r) := by
      have he : tube l F r = ⋂ x ∈ (F : Set G), {g : G | l (x⁻¹*g*x) < r} := by
        ext; simp only [tube, mem_ofPred_eq, SetLike.mem_coe, mem_iInter]
      rw [he]
      exact isOpen_biInter_finset fun x _ => isOpen_lt (hc.comp (by fun_prop)) continuous_const
    exact (isOpenMap_mul_left _ _ h0).mem_nhds ⟨1,B.one ⟨F,r,hr,rfl⟩,mul_one _⟩
  have ht2 : @T2Space G B.topology := by
    apply (@GroupFilterBasis.t2Space_iff_sInter_subset _ _ B.topology B rfl).mpr
    intro g hg
    by_contra hn
    obtain ⟨x,hx⟩ := hsep g hn
    have h := hg _ (show tube l {x} (l (x⁻¹*g*x)) ∈ B.sets from ⟨_,_,hx,rfl⟩)
    exact (lt_irrefl _) (h x (Finset.mem_singleton_self _))
  intro h
  have he := h.2.2 B.topology hle B.isTopologicalGroup ht2
  have hN : U ∈ @nhds G B.topology 1 := he ▸ hU
  obtain ⟨_, ⟨F,r,hr,rfl⟩, hsub⟩ := B.nhds_one_hasBasis.mem_iff.mp hN
  obtain ⟨g, hg, hh⟩ := hF F r hr
  exact hg (hsub hh)

end TopologyByExample.OpenProblems.Solutions.AffineMinimality

end

end _Consolidated_001

-- Source: CpLindelof.lean
section _Consolidated_002

/-!
# A Lindelöf consequence of countable tightness in a pointwise function space

Given an open cover, choose for each point a function vanishing there and equal to one
outside its covering open set. Finite products converge pointwise to zero. A countable
subfamily with zero in its closure determines a countable subcover.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Topology Filter
open scoped BigOperators

namespace TopologyByExample.OpenProblems.Solutions

/-- Countable tightness of the real pointwise function space of a completely regular space
implies the Lindelöf property of the domain. -/
theorem lindelofSpace_of_countablyTight_cp {X : Type*} [TopologicalSpace X]
    [CompletelyRegularSpace X] (h : CountablyTightSpace (CpSpace X)) : LindelofSpace X := by
  classical
  refine ⟨isLindelof_iff_countable_subcover.mpr ?_⟩
  intro ι U hU hcover
  choose i hi using fun x : X ↦ mem_iUnion.mp (hcover (mem_univ x))
  choose g hg hzero hone using fun x : X ↦
    CompletelyRegularSpace.completely_regular_isOpen x (U (i x)) (hU _) (hi x)
  let F (s : Finset X) : CpSpace X :=
    ⟨fun y ↦ ∏ x ∈ s, (g x y : ℝ), by fun_prop (disch := aesop)⟩
  let z : CpSpace X := ⟨fun _ ↦ 0, continuous_const⟩
  have hz : Tendsto F atTop (𝓝 z) := by
    apply tendsto_subtype_rng.mpr
    refine tendsto_pi_nhds.mpr fun x ↦ ?_
    apply tendsto_const_nhds.congr'
    filter_upwards [eventually_ge_atTop ({x} : Finset X)] with s hs
    change (0 : ℝ) = ∏ y ∈ s, (g y x : ℝ)
    exact (Finset.prod_eq_zero (hs (Finset.mem_singleton_self x)) (by simp [hzero x])).symm
  obtain ⟨C, hC, hCc, hzC⟩ := h.out (range F) z
    (mem_closure_of_tendsto hz (Eventually.of_forall mem_range_self))
  choose s hs using fun c : C ↦ hC c.property
  have : Countable C := hCc.to_subtype
  let J : Set ι := ⋃ c : C, i '' (s c : Set X)
  refine ⟨J, countable_iUnion (fun c ↦ (s c).finite_toSet.countable.image _), ?_⟩
  intro y _
  by_contra hn
  have hout (c : C) (x : X) (hx : x ∈ s c) : y ∉ U (i x) := fun hy ↦
    hn (mem_iUnion₂.mpr ⟨i x, mem_iUnion.mpr ⟨c, mem_image_of_mem _ hx⟩, hy⟩)
  have he : Continuous (fun f : CpSpace X ↦ f.val y) :=
    (continuous_apply y).comp continuous_subtypeVal
  have hc : C ⊆ {f : CpSpace X | f.val y = 1} := by
    intro c hmem
    let a : C := ⟨c, hmem⟩
    rw [← show F (s a) = c from hs a]
    change (∏ x ∈ s a, (g x y : ℝ)) = 1
    apply Finset.prod_eq_one
    intro x hx
    exact congrArg Subtype.val (hone x (hout a x hx))
  exact zero_ne_one ((closure_minimal hc (isClosed_eq he continuous_const)) hzC)
end TopologyByExample.OpenProblems.Solutions

end

end _Consolidated_002

-- Source: MonotoneNormality/Basic.lean
section _Consolidated_003

/-!
# Monotone normality of ordered spaces and of their closed images

Two classical results of Heath, Lutzer and Zenor (R. W. Heath, D. J. Lutzer, P. L. Zenor,
*Monotonically normal spaces*, Trans. Amer. Math. Soc. 178 (1973), 481–493; cited here for the
statements, the paper itself was not consulted), for the definition
`TopologyByExample.OpenProblems.IsMonotonicallyNormal`:

* `TopologyByExample.OpenProblems.isMonotonicallyNormal_of_orderTopology`: every linearly
  ordered topological space is monotonically normal;
* `TopologyByExample.OpenProblems.IsMonotonicallyNormal.of_isClosedMap`: the image of a
  monotonically normal space under a continuous closed surjection onto a `T₁` space is
  monotonically normal.

We also record `TopologyByExample.OpenProblems.IsMonotonicallyNormal.exists_subset`: the
operator may be taken with `H x U ⊆ U`, so the definition (which omits that clause) agrees with
the usual one.

The proofs are our own. For the first, fix an auxiliary well-order `≺` of the space. Given a point
`x` of an open set `U`, let `C` be the order-convex component of `U` containing `x`, and let `r`
(respectively `l`) be the `≺`-least point of `C` above `x` (respectively below `x`), when there is
one. The operator sends `(x, U)` to the part of `C` strictly between `l` and `r`. If the values at
`(x, U)` and `(y, V)` meet with `x < y`, `x ∉ V` and `y ∉ U`, then `l` (for `(y, V)`) and `r` (for
`(x, U)`) both lie strictly between `x` and `y`, each lies in the other's candidate set, so they
are equal by `≺`-minimality; but the common point lies strictly between them, a contradiction.

For the second, the operator at `(y, V)` is the complement of the image of the complement of the
union of the values of the operator of the domain at the points of the fibre over `y`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.MonotoneNormality

open Set

section Order

variable {X : Type*}

/-- The least element of a nonempty set for the auxiliary well-order `WellOrderingRel`. -/
noncomputable def wellMin (S : Set X) (h : S.Nonempty) : X :=
  (WellOrderingRel.isWellOrder (α := X)).wf.min S h

/-- `wellMin S h` belongs to `S`. -/
lemma wellMin_mem (S : Set X) (h : S.Nonempty) : wellMin S h ∈ S :=
  WellFounded.min_mem _ _ _

/-- No element of `S` is `WellOrderingRel`-below `wellMin S h`. -/
lemma not_wellOrderingRel_wellMin (S : Set X) (h : S.Nonempty) {a : X} (ha : a ∈ S) :
    ¬ WellOrderingRel a (wellMin S h) :=
  WellFounded.not_lt_min _ _ ha

/-- Two elements, each in the set whose `WellOrderingRel`-minimum is the other, coincide. -/
lemma wellMin_eq_wellMin {S T : Set X} (hS : S.Nonempty) (hT : T.Nonempty)
    (h₁ : wellMin S hS ∈ T) (h₂ : wellMin T hT ∈ S) : wellMin S hS = wellMin T hT := by
  rcases trichotomous_of (WellOrderingRel (α := X)) (wellMin S hS) (wellMin T hT) with h | h | h
  · exact absurd h (not_wellOrderingRel_wellMin T hT h₁)
  · exact h
  · exact absurd h (not_wellOrderingRel_wellMin S hS h₂)

variable [LinearOrder X]

/-- The part of the order-convex component `ordConnectedComponent U x` above `x`. -/
def ordRight (x : X) (U : Set X) : Set X := ordConnectedComponent U x ∩ Ioi x

/-- The part of the order-convex component `ordConnectedComponent U x` below `x`. -/
def ordLeft (x : X) (U : Set X) : Set X := ordConnectedComponent U x ∩ Iio x

open Classical in
/-- The monotone normality operator of a linearly ordered space: the points of the order-convex
component of `U` containing `x` that lie strictly between the `WellOrderingRel`-least points of
that component on either side of `x`. -/
noncomputable def lotsMN (x : X) (U : Set X) : Set X :=
  ordConnectedComponent U x ∩
    (if h : (ordRight x U).Nonempty then Iio (wellMin _ h) else univ) ∩
    (if h : (ordLeft x U).Nonempty then Ioi (wellMin _ h) else univ)

/-- Points of `lotsMN x U` lie below the least point on the right, when it exists. -/
lemma lt_of_mem_lotsMN_right {x z : X} {U : Set X} (hz : z ∈ lotsMN x U)
    (h : (ordRight x U).Nonempty) : z < wellMin _ h := by
  have := hz.1.2
  simpa only [h, ↓reduceDIte, mem_Iio, mem_Ioi] using this

/-- Points of `lotsMN x U` lie above the least point on the left, when it exists. -/
lemma lt_of_mem_lotsMN_left {x z : X} {U : Set X} (hz : z ∈ lotsMN x U)
    (h : (ordLeft x U).Nonempty) : wellMin _ h < z := by
  have := hz.2
  simpa only [h, ↓reduceDIte, mem_Iio, mem_Ioi] using this

/-- `x ∈ lotsMN x U` whenever `x ∈ U`. -/
lemma mem_lotsMN_self {x : X} {U : Set X} (hx : x ∈ U) : x ∈ lotsMN x U := by
  refine ⟨⟨self_mem_ordConnectedComponent.2 hx, ?_⟩, ?_⟩
  · split_ifs with h
    · exact (wellMin_mem _ h).2
    · trivial
  · split_ifs with h
    · exact (wellMin_mem _ h).2
    · trivial

variable [TopologicalSpace X] [OrderTopology X]

/-- In an order topology, order-convex components of open sets are open. -/
lemma isOpen_ordConnectedComponent {U : Set X} (hU : IsOpen U) (x : X) :
    IsOpen (ordConnectedComponent U x) := by
  refine isOpen_iff_mem_nhds.2 fun z hz => ?_
  rw [ordConnectedComponent_eq (mem_ordConnectedComponent.1 hz)]
  exact ordConnectedComponent_mem_nhds.2
    (hU.mem_nhds (mem_ordConnectedComponent.1 hz right_mem_uIcc))

/-- `lotsMN x U` is open when `U` is open. -/
lemma isOpen_lotsMN {U : Set X} (hU : IsOpen U) (x : X) : IsOpen (lotsMN x U) := by
  refine ((isOpen_ordConnectedComponent hU x).inter ?_).inter ?_
  · split_ifs
    · exact isOpen_Iio
    · exact isOpen_univ
  · split_ifs
    · exact isOpen_Ioi
    · exact isOpen_univ

omit [TopologicalSpace X] [OrderTopology X] in
/-- The key separation property of `lotsMN`, in the case `x < y`. -/
lemma lotsMN_key {x y z : X} {U V : Set X} (hxy : x < y) (hzU : z ∈ lotsMN x U)
    (hzV : z ∈ lotsMN y V) (hxV : x ∉ V) (hyU : y ∉ U) : False := by
  have hCU : uIcc x z ⊆ U := mem_ordConnectedComponent.1 hzU.1.1
  have hCV : uIcc y z ⊆ V := mem_ordConnectedComponent.1 hzV.1.1
  have hzy : z < y := by
    by_contra h
    exact hyU (hCU (Icc_subset_uIcc ⟨hxy.le, not_lt.1 h⟩))
  have hxz : x < z := by
    by_contra h
    exact hxV (hCV (Icc_subset_uIcc' ⟨not_lt.1 h, hxy.le⟩))
  have hR : (ordRight x U).Nonempty := ⟨z, hzU.1.1, hxz⟩
  have hL : (ordLeft y V).Nonempty := ⟨z, hzV.1.1, hzy⟩
  set r := wellMin _ hR with hr
  set l := wellMin _ hL with hl
  have hzr : z < r := lt_of_mem_lotsMN_right hzU hR
  have hlz : l < z := lt_of_mem_lotsMN_left hzV hL
  have hrR : r ∈ ordRight x U := wellMin_mem _ hR
  have hlL : l ∈ ordLeft y V := wellMin_mem _ hL
  have hrU : uIcc x r ⊆ U := mem_ordConnectedComponent.1 hrR.1
  have hlV : uIcc y l ⊆ V := mem_ordConnectedComponent.1 hlL.1
  have hxl : x < l := by
    by_contra h
    exact hxV (hlV (Icc_subset_uIcc' ⟨not_lt.1 h, hxy.le⟩))
  have hry : r < y := by
    by_contra h
    exact hyU (hrU (Icc_subset_uIcc ⟨hxy.le, not_lt.1 h⟩))
  have hlR : l ∈ ordRight x U := by
    refine ⟨mem_ordConnectedComponent.2 ?_, hxl⟩
    rw [uIcc_of_le hxl.le]
    exact (Icc_subset_Icc_right (hlz.trans hzr).le).trans (by
      rw [← uIcc_of_le (hxz.trans hzr).le]; exact hrU)
  have hrL : r ∈ ordLeft y V := by
    refine ⟨mem_ordConnectedComponent.2 ?_, hry⟩
    rw [uIcc_of_ge hry.le]
    exact (Icc_subset_Icc_left (hlz.trans hzr).le).trans (by
      rw [← uIcc_of_ge (hlz.trans hzy).le]; exact hlV)
  have : r = l := wellMin_eq_wellMin hR hL hrL hlR
  exact lt_irrefl z (hzr.trans_le (this.le.trans hlz.le))

end Order

end TopologyByExample.MonotoneNormality

namespace TopologyByExample.OpenProblems

open Set TopologyByExample.MonotoneNormality

/-- A monotone normality operator can be chosen with `H x U ⊆ U`, so
`TopologyByExample.OpenProblems.IsMonotonicallyNormal` agrees with the usual definition. -/
theorem IsMonotonicallyNormal.exists_subset {X : Type*} [TopologicalSpace X]
    (hX : IsMonotonicallyNormal X) : ∃ H : X → Set X → Set X,
      (∀ x U, IsOpen U → x ∈ U → IsOpen (H x U) ∧ x ∈ H x U ∧ H x U ⊆ U) ∧
      (∀ x y U V, IsOpen U → x ∈ U → IsOpen V → y ∈ V →
        (H x U ∩ H y V).Nonempty → x ∈ V ∨ y ∈ U) := by
  obtain ⟨-, H, hH, hsep⟩ := hX
  refine ⟨fun x U => H x U ∩ U, fun x U hU hx => ⟨(hH x U hU hx).1.inter hU,
    ⟨(hH x U hU hx).2, hx⟩, inter_subset_right⟩, fun x y U V hU hx hV hy ⟨z, hz, hz'⟩ => ?_⟩
  exact hsep x y U V hU hx hV hy ⟨z, hz.1, hz'.1⟩

/-- Every linearly ordered topological space is monotonically normal (Heath–Lutzer–Zenor). -/
theorem isMonotonicallyNormal_of_orderTopology (X : Type*) [TopologicalSpace X] [LinearOrder X]
    [OrderTopology X] : IsMonotonicallyNormal X := by
  refine ⟨inferInstance, lotsMN, fun x U hU hx => ⟨isOpen_lotsMN hU x, mem_lotsMN_self hx⟩, ?_⟩
  rintro x y U V - hx - hy ⟨z, hzU, hzV⟩
  by_contra h
  push Not at h
  rcases lt_trichotomy x y with hxy | rfl | hxy
  · exact lotsMN_key hxy hzU hzV h.1 h.2
  · exact h.2 hx
  · exact lotsMN_key hxy hzV hzU h.2 h.1

/-- The image of a monotonically normal space under a continuous closed surjection onto a `T₁`
space is monotonically normal (Heath–Lutzer–Zenor). -/
theorem IsMonotonicallyNormal.of_isClosedMap {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [T1Space Y] (hX : IsMonotonicallyNormal X) (f : X → Y)
    (hf : Continuous f) (hc : IsClosedMap f) (hs : Function.Surjective f) :
    IsMonotonicallyNormal Y := by
  obtain ⟨-, H, hH, hHsep⟩ := hX
  let W : Y → Set Y → Set X := fun y V => ⋃ x ∈ f ⁻¹' {y}, H x (f ⁻¹' V)
  have hW : ∀ y V, IsOpen V → y ∈ V → IsOpen (W y V) := fun y V hV hy =>
    isOpen_biUnion fun x hx => (hH x _ (hV.preimage hf)
      (show f x ∈ V from (mem_singleton_iff.1 hx) ▸ hy)).1
  have hmemW : ∀ {y V x0}, f x0 ∉ f '' (W y V)ᶜ → ∃ x, f x = y ∧ x0 ∈ H x (f ⁻¹' V) := by
    intro y V x0 h
    have hx0 : x0 ∈ W y V := by
      by_contra h'
      exact h ⟨x0, h', rfl⟩
    obtain ⟨x, hx, hx0⟩ := mem_iUnion₂.1 hx0
    exact ⟨x, hx, hx0⟩
  refine ⟨inferInstance, fun y V => (f '' (W y V)ᶜ)ᶜ, fun y V hV hy => ⟨?_, ?_⟩, ?_⟩
  · exact (hc _ (hW y V hV hy).isClosed_compl).isOpen_compl
  · rintro ⟨x, hx, rfl⟩
    exact hx (mem_iUnion₂.2 ⟨x, rfl, (hH x _ (hV.preimage hf) hy).2⟩)
  · rintro y y' V V' hV hy hV' hy' ⟨z, hz, hz'⟩
    obtain ⟨x0, rfl⟩ := hs z
    obtain ⟨x, rfl, hx⟩ := hmemW hz
    obtain ⟨x', rfl, hx'⟩ := hmemW hz'
    exact hHsep x x' _ _ (hV.preimage hf) hy (hV'.preimage hf) hy' ⟨x0, hx, hx'⟩

end TopologyByExample.OpenProblems

end

end _Consolidated_003

-- Source: TbeOp0311/Selection.lean
section _Consolidated_004

/-!
# Selection over a zero-dimensional Lindelöf space

For a family of nonempty closed subsets of a complete metric space, assume the set
of parameters whose fiber meets an open set is open. A locally constant approximate
selection is obtained by taking the first member of a countable clopen cover.
Making the approximations successively closer gives an exact continuous selection.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Topology TopologicalSpace Set Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0311

variable {P M : Type} [TopologicalSpace P] [ZeroDimensionalSpace P] [LindelofSpace P]
  [MetricSpace M]

private theorem select_open (S : P → M → Prop) (hn : ∀ x, ∃ y, S x y)
    (ho : ∀ y, IsOpen {x | S x y}) : ∃ f, Continuous f ∧ ∀ x, S x (f x) := by
  classical
  choose g hg using hn
  cases isEmpty_or_nonempty P with
  | inl h => exact ⟨g, continuous_of_const (fun a => isEmptyElim a), hg⟩
  | inr h =>
    choose U hU hx hsub using fun x =>
      isTopologicalBasis_isClopen.mem_nhds_iff.mp ((ho (g x)).mem_nhds (hg x))
    obtain ⟨i, hi⟩ := isLindelof_univ.indexed_countable_subcover U
      (fun x => IsClopen.isOpen (hU x)) (fun x _ => mem_iUnion.mpr ⟨x, hx x⟩)
    have ex (x : P) : ∃ n, x ∈ U (i n) := mem_iUnion.mp (hi (mem_univ x))
    let k (x : P) := Nat.find (ex x)
    refine ⟨fun x => g (i (k x)), continuous_iff_continuousAt.mpr ?_, fun x =>
      hsub _ (Nat.find_spec (ex x))⟩
    intro x
    have hbefore : ∀ᶠ y in 𝓝 x, ∀ n ∈ Iio (k x), y ∉ U (i n) := by
      refine (eventually_all_finite (finite_Iio _)).mpr fun n hn' => ?_
      exact (IsClopen.isClosed (hU (i n))).isOpen_compl.mem_nhds (Nat.find_min (ex x) hn')
    have hnow : ∀ᶠ y in 𝓝 x, y ∈ U (i (k x)) :=
      (IsClopen.isOpen (hU _)).mem_nhds (Nat.find_spec (ex x))
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [hbefore, hnow] with y hy hy'
    have : k y = k x := (Nat.find_eq_iff (ex y)).mpr ⟨hy', hy⟩
    exact congrArg (fun j => g (i j)) this.symm

theorem selection [CompleteSpace M] (R : P → M → Prop) (hn : ∀ x, ∃ y, R x y)
    (hc : ∀ x, IsClosed {y | R x y})
    (ho : ∀ U : Set M, IsOpen U → IsOpen {x | ∃ y ∈ U, R x y}) :
    ∃ f, Continuous f ∧ ∀ x, R x (f x) := by
  let r (n : ℕ) := (1 / 2 : ℝ) ^ n
  have rp (n) : 0 < r n := by unfold r; positivity
  let A (n : ℕ) (x : P) (y : M) := ∃ z ∈ Metric.ball y (r n), R x z
  have ha (n) (y) : IsOpen {x | A n x y} := ho _ Metric.isOpen_ball
  let F (n) := {g : P → M // Continuous g ∧ ∀ x, A n x (g x)}
  obtain ⟨g, hg⟩ := select_open (A 0) (fun x => by
    obtain ⟨y, hy⟩ := hn x
    exact ⟨y, y, Metric.mem_ball_self (rp 0), hy⟩) (ha 0)
  have step (n) (f : F n) : ∃ g : F (n + 1), ∀ x, dist (f.val x) (g.val x) < r n := by
    obtain ⟨g', hg', h⟩ := select_open (fun x y => dist (y : M) (f.val x) < r n ∧ A (n+1) x y)
      (fun x => by
        obtain ⟨y, hy, hRy⟩ := f.property.2 x
        exact ⟨y, hy, y, Metric.mem_ball_self (rp _), hRy⟩)
      (fun y => (isOpen_lt (continuous_const.dist f.property.1) continuous_const).inter
        (ha _ y))
    exact ⟨⟨g', hg', fun x => (h x).2⟩, fun x => by rw [dist_comm]; exact (h x).1⟩
  choose next hnext using step
  let a : ∀ n, F n := Nat.rec (motive := F) ⟨g, hg⟩ next
  let u (n) := (a n).val
  have bound (x : P) (n : ℕ) : dist (u n x) (u (n+1) x) ≤ 1 * (1/2 : ℝ)^n := by
    rw [one_mul]
    exact (hnext n (a n) x).le
  have half : (1 / 2 : ℝ) < 1 := by norm_num
  choose f hf using fun x =>
    cauchySeq_tendsto_of_complete (cauchySeq_of_le_geometric _ _ half (bound x))
  have hr : Tendsto r atTop (𝓝 0) :=
    tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) half
  have hu : TendstoUniformly u f atTop := by
    refine Metric.tendstoUniformly_iff.mpr fun ε hε => ?_
    filter_upwards [hr.eventually (gt_mem_nhds (half_pos hε))] with n hn' x
    rw [dist_comm]
    apply lt_of_le_of_lt (dist_le_of_le_geometric_of_tendsto _ _ half (bound x) (hf x) n)
    change r n < ε / 2 at hn'
    unfold r at hn'
    rw [one_mul, div_lt_iff₀ (by norm_num : (0 : ℝ) < 1 - 1 / 2)]
    linarith
  refine ⟨f, hu.continuous (Eventually.frequently (Eventually.of_forall fun n =>
    (a n).property.1)), fun x => ?_⟩
  change f x ∈ {y | R x y}
  rw [← (hc x).closure_eq, Metric.mem_closure_iff]
  intro ε hε
  obtain ⟨n, hn₁, hn₂⟩ := ((hr.eventually (gt_mem_nhds (half_pos hε))).and
    (Metric.tendstoUniformly_iff.mp hu _ (half_pos hε))).exists
  obtain ⟨z, hz, hR⟩ := (a n).property.2 x
  refine ⟨z, hR, lt_of_le_of_lt (dist_triangle _ (u n x) _) ?_⟩
  rw [dist_comm (u n x) z]
  exact (add_lt_add (hn₂ x) (lt_trans (Metric.mem_ball.mp hz) hn₁)).trans_eq (add_halves ε)

end TopologyByExample.OpenProblems.Solutions.TbeOp0311

end

end _Consolidated_004

-- Source: TbeOp0508/Faces.lean
section _Consolidated_005

/-!
# Filling faces of a finite cube

A point on the upper surface has at least one coordinate equal to one. On the
face supported on a finite set of coordinates, the least of those coordinates
gives the cone parameter. The cone on the boundary is thus the face itself.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0508

variable {ι Y : Type} {s : Finset ι}

/-- The upper surface of the coordinate cube supported on `s`. -/
def face (s : Finset ι) : Set (ι → I) :=
  {x | (∀ i, i ∉ s → x i = 0) ∧ ∃ i ∈ s, x i = 1}

/-- The boundary of the upper surface inside its coordinate cube. -/
def rim (s : Finset ι) : Set (ι → I) :=
  {x | x ∈ face s ∧ ∃ i ∈ s, x i = 0}

private theorem isClosed_some_coord (s : Finset ι) (c : I) :
    IsClosed {x : ι → I | ∃ i ∈ s, x i = c} := by
  have he : {x : ι → I | ∃ i ∈ s, x i = c} = ⋃ i ∈ s, {x : ι → I | x i = c} := by
    ext x
    simp only [mem_ofPred_eq, mem_iUnion, exists_prop]
  rw [he]
  exact isClosed_biUnion_finset fun i _ ↦ isClosed_eq (continuous_apply i) continuous_const

/-- The faces are closed. -/
theorem isClosed_face (s : Finset ι) : IsClosed (face s) := by
  rw [face, ofPred_and]
  refine IsClosed.inter ?_ (isClosed_some_coord s 1)
  change IsClosed {x : ι → I | ∀ i, i ∉ s → x i = 0}
  simp only [ofPred_forall]
  exact isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦
    isClosed_eq (continuous_apply i) continuous_const

/-- The boundaries are closed. -/
theorem isClosed_rim (s : Finset ι) : IsClosed (rim s) :=
  (isClosed_face s).inter (isClosed_some_coord s 0)

/-- An upper face of positive dimension has a nonempty boundary. -/
theorem rim_nonempty (hs : 2 ≤ s.card) : (rim s).Nonempty := by
  classical
  obtain ⟨i, hi, j, hj, hij⟩ := Finset.one_lt_card.mp hs
  refine ⟨fun k ↦ if i = k then 1 else 0, ⟨?_, i, hi, ite_eq_left rfl⟩, j, hj, ite_eq_right hij⟩
  exact fun k hk ↦ ite_eq_right (fun he : i = k ↦ hk (he ▸ hi))

private noncomputable def blend (t a : I) : I :=
  ⟨t.val + (1 - t.val) * a.val,
    add_nonneg t.property.1 (mul_nonneg (sub_nonneg.mpr t.property.2) a.property.1),
    by linarith [mul_le_mul_of_nonneg_left a.property.2 (sub_nonneg.mpr t.property.2)]⟩

private theorem blend_zero_left (a : I) : blend 0 a = a := by
  apply Subtype.ext
  change (0 : ℝ) + (1 - 0) * a.val = a.val
  ring

private theorem blend_one_right (t : I) : blend t 1 = 1 := by
  apply Subtype.ext
  change t.val + (1 - t.val) * 1 = 1
  ring

private theorem blend_zero_right (t : I) : blend t 0 = t := by
  apply Subtype.ext
  change t.val + (1 - t.val) * 0 = t.val
  ring

private theorem blend_ge (t a : I) : t ≤ blend t a :=
  le_add_of_nonneg_right (mul_nonneg (sub_nonneg.mpr t.property.2) a.property.1)

private theorem blend_inj {t a b : I} (ht : t ≠ 1) (h : blend t a = blend t b) : a = b := by
  have h' : t.val + (1 - t.val) * a.val = t.val + (1 - t.val) * b.val :=
    congrArg Subtype.val h
  have hn : 1 - t.val ≠ 0 := sub_ne_zero.mpr (fun he ↦ ht (Subtype.ext he.symm))
  exact Subtype.ext (mul_left_cancel₀ hn (add_left_cancel h'))

private theorem blend_preimage {t a : I} (h : t ≤ a) :
    ∃ b : I, blend t b = a := by
  by_cases ht : t = 1
  · have he : a = 1 := le_antisymm a.property.2 (ht ▸ h)
    exact ⟨1, (blend_one_right t).trans he.symm⟩
  have hn : 0 < 1 - t.val := sub_pos.mpr
    (lt_of_le_of_ne t.property.2 (fun he ↦ ht (Subtype.ext he)))
  refine ⟨⟨(a.val - t.val) / (1 - t.val), div_nonneg (sub_nonneg.mpr h) hn.le,
    (div_le_one hn).mpr (by linarith [a.property.2])⟩, ?_⟩
  apply Subtype.ext
  change t.val + (1 - t.val) * ((a.val - t.val) / (1 - t.val)) = a.val
  rw [mul_div_cancel₀ _ hn.ne', add_sub_cancel]

section Cone

variable [DecidableEq ι]

private noncomputable def cone (s : Finset ι) (u : I × ↥(rim s)) : ↥(face s) :=
  ⟨fun i ↦ if i ∈ s then blend u.1 (u.2.val i) else 0, by
    obtain ⟨i, hi, hx⟩ := u.2.property.1.2
    refine ⟨fun j hj ↦ ite_eq_right hj, i, hi, ?_⟩
    simp only [ite_eq_left hi, hx, blend_one_right]⟩

private theorem continuous_cone (s : Finset ι) : Continuous (cone s) := by
  apply Continuous.subtype_mk
  refine continuous_pi fun i ↦ ?_
  by_cases hi : i ∈ s
  · simp only [ite_eq_left hi, blend]
    have ht : Continuous fun u : I × ↥(rim s) ↦ u.1.val := continuous_fst.subtypeVal
    have ha : Continuous fun u : I × ↥(rim s) ↦ (u.2.val i).val :=
      ((continuous_apply i).comp continuous_snd.subtypeVal).subtypeVal
    exact (ht.add ((continuous_const.sub ht).mul ha)).subtype_mk _
  · simp only [ite_eq_right hi]
    exact continuous_const

private theorem cone_zero (x : ↥(rim s)) : (cone s (0, x)).val = x.val := by
  ext1 i
  by_cases hi : i ∈ s
  · exact (ite_eq_left hi).trans (blend_zero_left _)
  · exact (ite_eq_right hi).trans (x.property.1.1 i hi).symm

private theorem time_le {u v : I × ↥(rim s)} (h : cone s u = cone s v) : u.1 ≤ v.1 := by
  obtain ⟨i, hi, he⟩ := v.2.property.2
  have e := congrFun (congrArg Subtype.val h) i
  simp only [cone, ite_eq_left hi, he, blend_zero_right] at e
  exact (blend_ge _ _).trans_eq e

private theorem cone_fiber {t : I} {x y : ↥(rim s)} (h : cone s (t, x) = cone s (t, y))
    (ht : t ≠ 1) : x = y := by
  refine Subtype.ext (funext fun i ↦ ?_)
  by_cases hi : i ∈ s
  · have e := congrFun (congrArg Subtype.val h) i
    simp only [cone, ite_eq_left hi] at e
    exact blend_inj ht e
  · exact (x.property.1.1 i hi).trans (y.property.1.1 i hi).symm

private theorem cone_surj (hs : 2 ≤ s.card) : Function.Surjective (cone s) := by
  intro x
  obtain ⟨i, hi, hx⟩ := x.property.2
  obtain ⟨j, hj, hmin⟩ := s.exists_min_image x.val ⟨i, hi⟩
  let t := x.val j
  by_cases ht : t = 1
  · obtain ⟨y, hy⟩ := rim_nonempty hs
    refine ⟨(t, ⟨y, hy⟩), Subtype.ext (funext fun k ↦ ?_)⟩
    by_cases hk : k ∈ s
    · simp only [cone, ite_eq_left hk]
      have he : x.val k = 1 := le_antisymm (x.val k).property.2 (ht ▸ hmin k hk)
      rw [he]
      exact le_antisymm (blend t (y k)).property.2 (ht ▸ blend_ge t (y k))
    · exact (ite_eq_right hk).trans (x.property.1 k hk).symm
  have existsY (k : ι) : ∃ b : I, (k ∈ s → blend t b = x.val k) ∧ (k ∉ s → b = 0) := by
    by_cases hk : k ∈ s
    · obtain ⟨b, hb⟩ := blend_preimage (hmin k hk)
      exact ⟨b, fun _ ↦ hb, fun hn ↦ (hn hk).elim⟩
    · exact ⟨0, fun h ↦ (hk h).elim, fun _ ↦ rfl⟩
  choose y hy hy' using existsY
  have hr : y ∈ rim s :=
    ⟨⟨hy', i, hi, blend_inj ht ((hy i hi).trans (hx.trans (blend_one_right t).symm))⟩,
     j, hj, blend_inj ht ((hy j hj).trans (blend_zero_right t).symm)⟩
  refine ⟨(t, ⟨y, hr⟩), Subtype.ext (funext fun k ↦ ?_)⟩
  by_cases hk : k ∈ s
  · exact (ite_eq_left hk).trans (hy k hk)
  · exact (ite_eq_right hk).trans (x.property.1 k hk).symm

end Cone

/-- A contraction of the boundary map fills the whole face with the same control
on its values. -/
theorem extend_face [TopologicalSpace Y] (hs : 2 ≤ s.card) {f : (ι → I) → Y}
    {P : Y → Prop} (H : I × ↥(rim s) → Y) (hc : Continuous H)
    (h0 : ∀ x, H (0, x) = f x.val) (h1 : ∀ x y, H (1, x) = H (1, y))
    (hp : ∀ t x, P (H (t, x))) :
    ∃ g : (ι → I) → Y, ContinuousOn g (face s) ∧ EqOn g f (rim s) ∧
      ∀ x ∈ face s, P (g x) := by
  classical
  let : CompactSpace ↥(rim s) := isCompact_iff_compactSpace.mp (isClosed_rim s).isCompact
  have hq : IsQuotientMap (cone s) :=
    (continuous_cone s).isClosedMap.isQuotientMap (continuous_cone s) (cone_surj hs)
  let k := H ∘ Function.surjInv hq.surjective
  have hcomp : k ∘ cone s = H := by
    funext u
    suffices ∀ v, cone s v = cone s u → H v = H u from
      this _ (Function.surjInv_eq hq.surjective (cone s u))
    rintro ⟨t, x⟩ he
    obtain ⟨r, y⟩ := u
    have htr : t = r := le_antisymm (time_le he) (time_le he.symm)
    subst r
    by_cases ht : t = 1
    · subst t
      exact h1 x y
    · rw [cone_fiber he ht]
  have hk : Continuous k := hq.continuous_iff.mpr (hcomp.symm ▸ hc)
  let g := Function.extend Subtype.val k f
  have hg (x : ↥(face s)) : g x.val = k x := Subtype.val_injective.extend_apply k f x
  have he : (face s).domRestrict g = k := funext hg
  refine ⟨g, continuousOn_iff_continuous_domRestrict.mpr (he.symm ▸ hk), ?_, ?_⟩
  · intro x hx
    let y : ↥(rim s) := ⟨x, hx⟩
    exact (congrArg g (cone_zero y)).symm.trans
      ((hg _).trans ((congrFun hcomp (0, y)).trans (h0 y)))
  · intro x hx
    rw [hg ⟨x, hx⟩]
    exact hp _ _

end TopologyByExample.OpenProblems.Solutions.TbeOp0508

end

end _Consolidated_005

-- Source: TbeOp1153/Criterion.lean
section _Consolidated_006

/-!
# Minimality of groups inside compact groups

Two halves of a criterion going back to R. M. Stephenson (*Minimal topological groups*,
Math. Ann. 192 (1971), 193–195; not read) for subgroups of a compact Hausdorff group, in the
generality needed for TBE-OP-1153. The special case for dense subgroups of compact abelian groups
is quoted, without proof, by D. L. Grant and W. W. Comfort, *Products and cardinal invariants of
minimal topological groups*, Canad. Math. Bull. 29 (1986), 44–49, §4, p. 47 (read). The proofs
here follow an argument proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on
this problem, and checked by the agents and by Lean.

* `isMinimalGroup_of_forall_closedSubgroup`: if `f : D →* K` is an injective inducing hom into a
  compact Hausdorff group and every nontrivial closed subgroup of `K` contains `f d` for some
  `d ≠ 1`, then `D` is minimal. (If `σ` is a coarser Hausdorff group topology on `D`, the cluster
  points of `f` along the `σ`-neighbourhoods of `1` form a closed subgroup meeting the image of `f`
  only in `1`; so `1` is the only one, and compactness gives convergence.)
* `not_isMinimalGroup_of_closedSubgroup`: if `f : D →* K` is continuous with dense range and a
  nontrivial closed normal subgroup `N` of `K` meets the image of `f` only in `1`, then `D` is not
  minimal: the topology induced by `D → K ⧸ N` is a strictly coarser Hausdorff group topology.

Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1153

open Topology Filter Set Function TopologyByExample.OpenProblems

variable {D K : Type*} [Group D] [Group K] [TopologicalSpace K] [IsTopologicalGroup K]

/-- If `f : D →* K` maps into a compact group, every open set of the group topology of `D` is a
preimage of an open set of `K`, and every nontrivial closed subgroup of `K` contains a nontrivial
value of `f`, then `f` tends to `1` along the neighbourhoods of `1`. -/
theorem tendsto_one_of_forall_closedSubgroup [TopologicalSpace D] [IsTopologicalGroup D]
    [T2Space D] [CompactSpace K] (f : D →* K)
    (hopen : ∀ V : Set D, IsOpen V → ∃ O : Set K, IsOpen O ∧ f ⁻¹' O = V)
    (h : ∀ H : Subgroup K, IsClosed (H : Set K) → H ≠ ⊥ → ∃ d, d ≠ 1 ∧ f d ∈ H) :
    Tendsto f (𝓝 1) (𝓝 1) := by
  have key : ∀ a : K, MapClusterPt a (𝓝 1) f ↔ ∀ U ∈ 𝓝 (1 : D), a ∈ closure (f '' U) := by
    intro a
    simp only [MapClusterPt, mem_closure_iff_clusterPt]
    refine ⟨fun ha U hU => ha.mono (by simpa using image_mem_map hU), fun ha => ?_⟩
    rw [clusterPt_iff_forall_mem_closure]
    intro s hs
    obtain ⟨U, hU, hUs⟩ := mem_map_iff_exists_image.mp hs
    exact closure_mono hUs (mem_closure_iff_clusterPt.mpr (ha U hU))
  let M : Subgroup K :=
    { carrier := {a | ∀ U ∈ 𝓝 (1 : D), a ∈ closure (f '' U)}
      one_mem' := fun U hU => subset_closure ⟨1, mem_of_mem_nhds hU, map_one f⟩
      mul_mem' := by
        intro a b ha hb U hU
        obtain ⟨V, hV, hVV⟩ := exists_nhds_one_split hU
        refine map_mem_closure₂ continuous_mul (ha V hV) (hb V hV) ?_
        rintro _ ⟨u, hu, rfl⟩ _ ⟨v, hv, rfl⟩
        exact ⟨u * v, hVV u hu v hv, map_mul f u v⟩
      inv_mem' := by
        intro a ha U hU
        refine map_mem_closure continuous_inv (ha _ (inv_mem_nhds_one D hU)) ?_
        rintro _ ⟨u, hu, rfl⟩
        exact ⟨u⁻¹, hu, map_inv f u⟩ }
  have hMc : IsClosed (M : Set K) := by
    have : (M : Set K) = {a | MapClusterPt a (𝓝 1) f} := by
      ext a; exact (key a).symm
    rw [this]; exact isClosed_setOfPred_clusterPt
  have hMf : ∀ d, f d ∈ M → d = 1 := by
    intro d hd
    by_contra hd1
    obtain ⟨U, V, hU, hV, h1U, hdV, hUV⟩ := t2_separation (Ne.symm hd1)
    obtain ⟨O, hO, rfl⟩ := hopen V hV
    obtain ⟨_, hxO, ⟨u, hu, rfl⟩⟩ :=
      mem_closure_iff.mp (hd U (hU.mem_nhds h1U)) O hO hdV
    exact hUV.ne_of_mem hu hxO rfl
  have hM : M = ⊥ := by
    by_contra hne
    obtain ⟨d, hd1, hdM⟩ := h M hMc hne
    exact hd1 (hMf d hdM)
  refine tendsto_nhds_of_unique_mapClusterPt fun a ha => ?_
  have : a ∈ M := (key a).mp ha
  rw [hM] at this
  exact this

/-- A Hausdorff group topology `s` that is coarser than a group topology `t` for which
`f : D →* K` is inducing equals `t`, under the hypothesis of
`tendsto_one_of_forall_closedSubgroup`. -/
theorem eq_of_forall_closedSubgroup [CompactSpace K] (f : D →* K)
    (s t : TopologicalSpace D) (hsg : @IsTopologicalGroup D s _) (hs2 : @T2Space D s)
    (htg : @IsTopologicalGroup D t _) (hf : @IsInducing D K t _ f) (hle : t ≤ s)
    (h : ∀ H : Subgroup K, IsClosed (H : Set K) → H ≠ ⊥ → ∃ d, d ≠ 1 ∧ f d ∈ H) :
    s = t := by
  have hopen : ∀ V : Set D, IsOpen[s] V → ∃ O : Set K, IsOpen O ∧ f ⁻¹' O = V := fun V hV =>
    (@IsInducing.isOpen_iff D K f _ t hf V).mp (hle V hV)
  have htend := @tendsto_one_of_forall_closedSubgroup D K _ _ _ _ s hsg hs2 _ f hopen h
  refine @IsTopologicalGroup.ext D _ s t hsg htg (le_antisymm ?_ (@nhds_mono D t s 1 hle))
  rw [@IsInducing.nhds_eq_comap D K f _ t hf 1, map_one]
  exact htend.le_comap

/-- **Minimality criterion.** Let `f : D →* K` be an injective inducing homomorphism into a
compact Hausdorff group. If every nontrivial closed subgroup of `K` contains `f d` for some
`d ≠ 1`, then `D` is a minimal group. -/
theorem isMinimalGroup_of_forall_closedSubgroup [t : TopologicalSpace D] [CompactSpace K]
    [T2Space K] (f : D →* K) (hf : IsInducing f) (hinj : Injective f)
    (h : ∀ H : Subgroup K, IsClosed (H : Set K) → H ≠ ⊥ → ∃ d, d ≠ 1 ∧ f d ∈ H) :
    IsMinimalGroup D := by
  have htg : IsTopologicalGroup D := hf.isTopologicalGroup f
  have ht2 : T2Space D := (IsEmbedding.mk hf hinj).t2Space
  exact ⟨htg, ht2, fun σ hle hσg hσ2 =>
    eq_of_forall_closedSubgroup f σ t hσg hσ2 htg hf hle h⟩

/-- **Non-minimality criterion.** Let `f : D →* K` be a continuous homomorphism with dense range
into a Hausdorff topological group. If a nontrivial closed normal subgroup `N` of `K` meets the
image of `f` only in `1`, then `D` is not a minimal group. -/
theorem not_isMinimalGroup_of_closedSubgroup [t : TopologicalSpace D] [T2Space K] (f : D →* K)
    (hc : Continuous f) (hd : DenseRange f) (N : Subgroup K) [N.Normal]
    (hN : IsClosed (N : Set K)) (hne : N ≠ ⊥) (hmeet : ∀ d, f d ∈ N → d = 1) :
    ¬ IsMinimalGroup D := by
  rintro ⟨-, -, hmin⟩
  have : IsClosed (N : Set K) := hN
  let g : D →* K ⧸ N := (QuotientGroup.mk' N).comp f
  have ginj : Injective g := by
    rw [injective_iff_map_eq_one]
    intro a ha
    exact hmeet a ((QuotientGroup.eq_one_iff _).mp ha)
  have htg' : @IsTopologicalGroup D (TopologicalSpace.induced g inferInstance) _ :=
    isTopologicalGroup_induced g
  have ht2' : @T2Space D (TopologicalSpace.induced g inferInstance) := by
    let : TopologicalSpace D := TopologicalSpace.induced g inferInstance
    exact (IsEmbedding.mk (IsInducing.induced g) ginj).t2Space
  have hle : t ≤ TopologicalSpace.induced g inferInstance :=
    (continuous_iff_le_induced (t₁ := t)).mp (QuotientGroup.continuous_mk.comp hc)
  have heq := hmin _ hle htg' ht2'
  have hnhds : @nhds D t 1 = comap g (𝓝 (g 1)) := by
    rw [← heq]; exact nhds_induced g 1
  obtain ⟨⟨a, haN⟩, ha1⟩ := Subgroup.ne_bot_iff_exists_ne_one.mp hne
  have ha1' : (1 : K) ≠ a := fun h => ha1 (Subtype.ext h.symm)
  obtain ⟨U, V, hU, hV, h1U, haV, hUV⟩ := t2_separation ha1'
  have hfU : f ⁻¹' U ∈ @nhds D t 1 :=
    hc.continuousAt.preimage_mem_nhds (by rw [map_one]; exact hU.mem_nhds h1U)
  rw [hnhds] at hfU
  obtain ⟨W, hW, hWU⟩ := mem_comap.mp hfU
  have hmk : Tendsto (QuotientGroup.mk : K → K ⧸ N) (𝓝 a) (𝓝 1) := by
    have := (QuotientGroup.continuous_mk (N := N)).tendsto a
    rwa [(QuotientGroup.eq_one_iff a).mpr haN] at this
  have hW' : (QuotientGroup.mk : K → K ⧸ N) ⁻¹' W ∈ 𝓝 a := hmk (by simpa [g] using hW)
  obtain ⟨_, ⟨hxW, hxV⟩, ⟨d, rfl⟩⟩ :=
    mem_closure_iff_nhds.mp (hd a) _ (inter_mem hW' (hV.mem_nhds haV))
  have hdU : f d ∈ U := hWU (show g d ∈ W from hxW)
  exact hUV.ne_of_mem hdU hxV rfl

end TopologyByExample.OpenProblems.Solutions.TbeOp1153

end

end _Consolidated_006

-- Source: TbeOp1852/Rudin.lean
section _Consolidated_007

/-!
# Rudin sets and well-filtered spaces

For a family `𝒦` of compact sets in a topological space, a closed set `A` is *minimal meeting*
`𝒦` if it meets every member of `𝒦` and no smaller closed set does. When `𝒦` is a nonempty
filtered family of nonempty compact saturated sets these are the closed *Rudin sets* of
Xu, Shen, Xi and Zhao (Topology Appl. 282 (2020)), in the form used by Zhengmao He (preprint,
*A study for well-filtered spaces*, arXiv:2611.01518, Definition 3.1).

* `exists_isMinimalMeeting`: every closed set meeting each member of a family of compact sets
  contains a minimal one (Zorn's lemma; the family need not be filtered).
* `IsMinimalMeeting.closure_inter_eq`: for a filtered family, `closure (A ∩ K) = A` for every
  member `K` (He's Lemma 3.2).
* `isWellFilteredSpace_of_forall_isMinimalMeeting`: if every closed Rudin set is the closure of
  a point, the space is well-filtered.
* `exists_closure_singleton_eq_of_isWellFilteredSpace`: conversely, in a well-filtered space
  every closed set minimal meeting a nonempty filtered family of compact sets is the closure
  of a point.

The two last results are the two directions of the criterion of Xu, Shen, Xi and Zhao (He's
Theorem 3.3, quoted there without proof). They are proved here by the standard arguments,
reconstructed for this file (the paper of Xu, Shen, Xi and Zhao was not consulted). Neither
direction needs the `T₀` axiom; the well-filtered notion is the catalogue's
`IsWellFilteredSpace` (filtered families of compact sets equal to the intersection of their
open neighbourhoods).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1852

open TopologyByExample.OpenProblems

/-- A family of sets is *filtered* if any two members contain a third. -/
def FilteredFamily {α : Type*} (𝒦 : Set (Set α)) : Prop :=
  ∀ K₁ ∈ 𝒦, ∀ K₂ ∈ 𝒦, ∃ K₃ ∈ 𝒦, K₃ ⊆ K₁ ∩ K₂

/-- A finite subset of a nonempty directed set has an upper bound in the set. -/
theorem exists_ub_of_finset_of_directedOn {α : Type*} {r : α → α → Prop}
    (htrans : ∀ a b c, r a b → r b c → r a c) {s : Set α} (hs : DirectedOn r s)
    (hne : s.Nonempty) (u : Finset s) : ∃ b ∈ s, ∀ i ∈ u, r i b := by
  classical
  induction u using Finset.induction_on with
  | empty => exact ⟨hne.some, hne.some_mem, by simp⟩
  | insert a u _ ih =>
    obtain ⟨b, hb, hub⟩ := ih
    obtain ⟨c, hc, hac, hbc⟩ := hs a a.property b hb
    refine ⟨c, hc, fun i hi ↦ ?_⟩
    rcases Finset.mem_insert.1 hi with rfl | hi
    · exact hac
    · exact htrans _ _ _ (hub i hi) hbc

variable {X : Type*} [TopologicalSpace X]

/-- `A` is a closed set meeting every member of `𝒦`, and no closed proper subset of `A` meets
every member of `𝒦`. -/
def IsMinimalMeeting (𝒦 : Set (Set X)) (A : Set X) : Prop :=
  IsClosed A ∧ (∀ K ∈ 𝒦, (A ∩ K).Nonempty) ∧
    ∀ C : Set X, IsClosed C → C ⊆ A → (∀ K ∈ 𝒦, (C ∩ K).Nonempty) → C = A

/-- A closed set meeting every member of a family of compact sets contains a closed set minimal
with this property. -/
theorem exists_isMinimalMeeting {𝒦 : Set (Set X)} (h𝒦 : ∀ K ∈ 𝒦, IsCompact K) {F : Set X}
    (hF : IsClosed F) (hFK : ∀ K ∈ 𝒦, (F ∩ K).Nonempty) : ∃ A ⊆ F, IsMinimalMeeting 𝒦 A := by
  let S : Set (Set X) := {C | IsClosed C ∧ ∀ K ∈ 𝒦, (C ∩ K).Nonempty}
  have hchain : ∀ c ⊆ S, IsChain (· ⊆ ·) c → c.Nonempty → ∃ lb ∈ S, ∀ s ∈ c, lb ⊆ s := by
    intro c hcS hc hne
    have hdir : DirectedOn (fun a b : Set X ↦ b ⊆ a) c := by
      intro a ha b hb
      by_cases hab : a = b
      · exact ⟨a, ha, subset_rfl, hab ▸ subset_rfl⟩
      rcases hc ha hb hab with h | h
      · exact ⟨a, ha, subset_rfl, h⟩
      · exact ⟨b, hb, h, subset_rfl⟩
    refine ⟨⋂₀ c, ⟨isClosed_sInter fun C hC ↦ (hcS hC).1, fun K hK ↦ ?_⟩,
      fun C hC ↦ sInter_subset_of_mem hC⟩
    have : (K ∩ ⋂ C : c, (C : Set X)).Nonempty := by
      refine (h𝒦 K hK).inter_iInter_nonempty _ (fun C ↦ (hcS C.property).1) fun u ↦ ?_
      obtain ⟨C₀, hC₀, hC₀u⟩ :=
        exists_ub_of_finset_of_directedOn (fun _ _ _ h₁ h₂ ↦ h₂.trans h₁) hdir hne u
      obtain ⟨x, hxC, hxK⟩ := (hcS hC₀).2 K hK
      exact ⟨x, hxK, mem_iInter₂.2 fun i hi ↦ hC₀u i hi hxC⟩
    obtain ⟨x, hxK, hx⟩ := this
    exact ⟨x, mem_sInter.2 fun C hC ↦ mem_iInter.1 hx ⟨C, hC⟩, hxK⟩
  obtain ⟨A, hAF, hmin⟩ := zorn_superset_nonempty S hchain F ⟨hF, hFK⟩
  exact ⟨A, hAF, hmin.prop.1, hmin.prop.2, fun C hC hCA hCK ↦
    subset_antisymm hCA (hmin.2 ⟨hC, hCK⟩ hCA)⟩

/-- He's Lemma 3.2: a closed set minimal meeting a filtered family is the closure of its
intersection with any member of the family. -/
theorem IsMinimalMeeting.closure_inter_eq {𝒦 : Set (Set X)} {A K₀ : Set X}
    (hA : IsMinimalMeeting 𝒦 A) (h𝒦 : FilteredFamily 𝒦) (hK₀ : K₀ ∈ 𝒦) :
    closure (A ∩ K₀) = A := by
  refine hA.2.2 _ isClosed_closure (closure_minimal inter_subset_left hA.1) fun K hK ↦ ?_
  obtain ⟨K₁, hK₁, hsub⟩ := h𝒦 K₀ hK₀ K hK
  obtain ⟨a, haA, haK₁⟩ := hA.2.1 K₁ hK₁
  exact ⟨a, subset_closure ⟨haA, (hsub haK₁).1⟩, (hsub haK₁).2⟩

/-- A saturated set (in the catalogue's sense) contains every point whose closure meets it. -/
theorem IsSaturatedSet.mem_of_mem_closure_singleton {K : Set X} (hK : IsSaturatedSet K)
    {x y : X} (hyK : y ∈ K) (hy : y ∈ closure ({x} : Set X)) : x ∈ K := by
  rw [IsSaturatedSet, ← nhdsKer_def] at hK
  rw [hK]
  exact mem_nhdsKer_iff_specializes.2 ⟨y, hyK, specializes_iff_mem_closure.2 hy⟩

/-- The intersection of the open neighbourhoods of a set is saturated. -/
theorem isSaturatedSet_nhdsKer (s : Set X) : IsSaturatedSet (nhdsKer s) := by
  rw [IsSaturatedSet, ← nhdsKer_def, nhdsKer_nhdsKer]

/-- If every closed Rudin set (a nonempty closed set minimal meeting a nonempty filtered family
of nonempty compact saturated sets) is the closure of a point, the space is well-filtered: the
direction of the Xu–Shen–Xi–Zhao criterion (He's Theorem 3.3) used for products. -/
theorem isWellFilteredSpace_of_forall_isMinimalMeeting
    (h : ∀ (𝒦 : Set (Set X)) (A : Set X), 𝒦.Nonempty →
      (∀ K ∈ 𝒦, K.Nonempty ∧ IsCompact K ∧ IsSaturatedSet K) → FilteredFamily 𝒦 →
      IsMinimalMeeting 𝒦 A → ∃ a, closure ({a} : Set X) = A) :
    IsWellFilteredSpace X := by
  intro ℱ U hne hU hℱ hfilt hsub
  by_contra hno
  push Not at hno
  have hmeet : ∀ K ∈ ℱ, (Uᶜ ∩ K).Nonempty := fun K hK ↦ by
    obtain ⟨x, hxK, hxU⟩ := not_subset.1 (hno K hK)
    exact ⟨x, hxU, hxK⟩
  obtain ⟨A, hAU, hA⟩ :=
    exists_isMinimalMeeting (fun K hK ↦ (hℱ K hK).1) hU.isClosed_compl hmeet
  obtain ⟨a, ha⟩ := h ℱ A hne
    (fun K hK ↦ ⟨(hmeet K hK).mono inter_subset_right, hℱ K hK⟩) hfilt hA
  have haA : a ∈ A := ha ▸ subset_closure rfl
  refine hAU haA (hsub (mem_sInter.2 fun K hK ↦ ?_))
  obtain ⟨y, hyA, hyK⟩ := hA.2.1 K hK
  rw [← ha] at hyA
  exact IsSaturatedSet.mem_of_mem_closure_singleton (hℱ K hK).2 hyK hyA

/-- In a well-filtered space, a closed set minimal meeting a nonempty filtered family of compact
sets is the closure of a point: the other direction of the Xu–Shen–Xi–Zhao criterion. -/
theorem exists_closure_singleton_eq_of_isWellFilteredSpace (hX : IsWellFilteredSpace X)
    {𝒦 : Set (Set X)} {A : Set X} (hne : 𝒦.Nonempty) (h𝒦 : ∀ K ∈ 𝒦, IsCompact K)
    (hfilt : FilteredFamily 𝒦) (hA : IsMinimalMeeting 𝒦 A) :
    ∃ a, closure ({a} : Set X) = A := by
  let ℱ : Set (Set X) := (fun K ↦ nhdsKer (A ∩ K)) '' 𝒦
  have key : (A ∩ ⋂₀ ℱ).Nonempty := by
    by_contra hemp
    rw [not_nonempty_iff_eq_empty] at hemp
    obtain ⟨M, ⟨K, hK, rfl⟩, hMsub⟩ := hX ℱ Aᶜ (hne.image _) hA.1.isOpen_compl
      (by
        rintro _ ⟨K, hK, rfl⟩
        exact ⟨((h𝒦 K hK).inter_left hA.1).nhdsKer, isSaturatedSet_nhdsKer _⟩)
      (by
        rintro _ ⟨K₁, hK₁, rfl⟩ _ ⟨K₂, hK₂, rfl⟩
        obtain ⟨K₃, hK₃, hs⟩ := hfilt K₁ hK₁ K₂ hK₂
        exact ⟨_, ⟨K₃, hK₃, rfl⟩,
          subset_inter (nhdsKer_mono (inter_subset_inter_right _ (hs.trans inter_subset_left)))
            (nhdsKer_mono (inter_subset_inter_right _ (hs.trans inter_subset_right)))⟩)
      (fun x hx hxA ↦ (hemp.subset ⟨hxA, hx⟩ : x ∈ (∅ : Set X)))
    obtain ⟨y, hy⟩ := hA.2.1 K hK
    exact hMsub (subset_nhdsKer hy) hy.1
  obtain ⟨a, haA, haF⟩ := key
  refine ⟨a, hA.2.2 _ isClosed_closure
    (closure_minimal (singleton_subset_iff.2 haA) hA.1) fun K hK ↦ ?_⟩
  obtain ⟨y, ⟨-, hyK⟩, hay⟩ := mem_nhdsKer_iff_specializes.1 (haF _ ⟨K, hK, rfl⟩)
  exact ⟨y, specializes_iff_mem_closure.1 hay, hyK⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1852

end

end _Consolidated_007

-- Source: TbeOp1944/SigmaProduct.lean
section _Consolidated_008

/-!
# Topologies induced by maps into σ-products and into compact groups

Two facts about initial (induced) topologies used for TBE-OP-1944.

* `frechetUrysohnSpace_induced`: if `e : X → ∀ i, K i` takes values in the σ-product (every
  `e x` has finite support) and every factor `K i` is first countable, then `X` with the
  topology induced by `e` is a Fréchet–Urysohn space. This is the familiar fact that σ-products
  of first-countable spaces are Fréchet–Urysohn; we write the argument out: given `x` in the
  closure of `s`, choose `a n ∈ s` whose image lies in the `n`-th basic neighbourhood of `e x` on
  the finite set of coordinates where `e x` or one of the earlier `e (a k)` is nonzero. On every
  other coordinate all the points involved vanish, so `a n → x`.
* `isPrecompactGroup_induced`: a group with the topology induced by a homomorphism into a compact
  abelian topological group is precompact.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1944.SigmaProduct

open Filter Topology Set TopologyByExample.OpenProblems

variable {X I : Type*} {K : I → Type*} [∀ i, TopologicalSpace (K i)] [∀ i, Zero (K i)]

/-- A topology induced by a map into a σ-product of first-countable spaces is
Fréchet–Urysohn. -/
theorem frechetUrysohnSpace_induced [∀ i, FirstCountableTopology (K i)]
    (e : X → ∀ i, K i) (he : ∀ x, {i | e x i ≠ 0}.Finite) :
    @FrechetUrysohnSpace X (TopologicalSpace.induced e inferInstance) := by
  classical
  let _ : TopologicalSpace X := TopologicalSpace.induced e inferInstance
  refine ⟨fun s x hx => ?_⟩
  have hcont : Continuous e := continuous_induced_dom
  have hx' : e x ∈ closure (e '' s) := image_closure_subset_closure_image hcont ⟨x, hx, rfl⟩
  choose B hB using fun i => (𝓝 (e x i)).exists_antitone_basis
  have hpick : ∀ (F : Finset I) (n : ℕ), ∃ a ∈ s, ∀ i ∈ F, e a i ∈ B i n := by
    intro F n
    have hmem : (Set.pi (F : Set I) fun i => B i n) ∈ 𝓝 (e x) :=
      set_pi_mem_nhds F.finite_toSet fun i _ => (hB i).mem n
    obtain ⟨_, hy, a, ha, rfl⟩ := mem_closure_iff_nhds.1 hx' _ hmem
    exact ⟨a, ha, hy⟩
  choose a has hai using hpick
  let F : ℕ → Finset I := fun n =>
    Nat.rec (motive := fun _ => Finset I) (he x).toFinset
      (fun k Fk => Fk ∪ (he (a Fk k)).toFinset) n
  have hF0 : F 0 = (he x).toFinset := rfl
  have hFs : ∀ n, F (n + 1) = F n ∪ (he (a (F n) n)).toFinset := fun _ => rfl
  have hFmono : ∀ m n, m ≤ n → F m ⊆ F n := by
    intro m n hmn
    induction n, hmn using Nat.le_induction with
    | base => exact subset_rfl
    | succ n _ ih => exact ih.trans (hFs n ▸ Finset.subset_union_left)
  let u : ℕ → X := fun n => a (F n) n
  refine ⟨u, fun n => has _ _, ?_⟩
  rw [nhds_induced, tendsto_comap_iff, tendsto_pi_nhds]
  intro i
  by_cases hi : ∃ m, i ∈ F m
  · obtain ⟨m, hm⟩ := hi
    refine (hB i).toHasBasis.tendsto_right_iff.2 fun k _ => ?_
    rw [eventually_atTop]
    refine ⟨max m k, fun n hn => ?_⟩
    exact (hB i).antitone (le_of_max_le_right hn)
      (hai _ _ i (hFmono m n (le_of_max_le_left hn) hm))
  · push Not at hi
    have hx0 : e x i = 0 := by
      by_contra h
      exact hi 0 (hF0 ▸ (he x).mem_toFinset.2 h)
    have hu0 : ∀ n, e (u n) i = 0 := by
      intro n
      by_contra h
      exact hi (n + 1) (hFs n ▸ Finset.mem_union_right _ ((he _).mem_toFinset.2 h))
    have : (fun n => e (u n) i) = fun _ => e x i := by
      funext n
      rw [hu0, hx0]
    simp only [Function.comp_def]
    rw [this]
    exact tendsto_const_nhds

/-- A commutative group with the topology induced by a homomorphism into a compact abelian
topological group is a precompact group. -/
theorem isPrecompactGroup_induced {G L : Type*} [CommGroup G] [AddCommGroup L] [TopologicalSpace L]
    [IsTopologicalAddGroup L] [CompactSpace L] (e : Additive G →+ L) :
    @IsPrecompactGroup G _
      (TopologicalSpace.induced (fun g => e (Additive.ofMul g)) inferInstance) := by
  classical
  set f : G → L := fun g => e (Additive.ofMul g) with hf_def
  let _ : TopologicalSpace G := TopologicalSpace.induced f inferInstance
  have hf_mul : ∀ a b : G, f (a * b) = f a + f b := fun a b =>
    e.map_add (Additive.ofMul a) (Additive.ofMul b)
  have hf_inv : ∀ a : G, f a⁻¹ = -f a := fun a => e.map_neg (Additive.ofMul a)
  have hf_one : f 1 = 0 := e.map_zero
  have hfc : Continuous f := continuous_induced_dom
  refine ⟨{ continuous_mul := ?_, continuous_inv := ?_ }, ?_⟩
  · refine continuous_induced_rng.2 ?_
    have : f ∘ (fun p : G × G => p.1 * p.2) = fun p => f p.1 + f p.2 := by
      funext p
      exact hf_mul p.1 p.2
    rw [this]
    exact (hfc.comp continuous_fst).add (hfc.comp continuous_snd)
  · refine continuous_induced_rng.2 ?_
    have : f ∘ (fun a : G => a⁻¹) = fun a => -f a := by
      funext a
      exact hf_inv a
    rw [this]
    exact hfc.neg
  · intro U hU h1
    obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hU
    have h0 : (0 : L) ∈ V := hf_one ▸ h1
    obtain ⟨W, hW, -, hWneg, hWW⟩ := exists_closed_nhds_zero_neg_eq_add_subset (hV.mem_nhds h0)
    obtain ⟨t, ht⟩ := compact_covered_by_add_left_translates (isCompact_univ (X := L))
      ⟨0, mem_interior_iff_mem_nhds.2 hW⟩
    let pick : L → G := fun k => if h : ∃ x : G, k + f x ∈ W then h.choose else 1
    refine ⟨t.image pick, eq_univ_of_forall fun z => ?_⟩
    obtain ⟨k, hkt, hkz⟩ := mem_iUnion₂.1 (ht (mem_univ (f z)))
    have hex : ∃ x : G, k + f x ∈ W := ⟨z, hkz⟩
    have hp : k + f (pick k) ∈ W := by
      simp only [pick, hex, ↓reduceDIte]
      exact hex.choose_spec
    refine mem_iUnion₂.2 ⟨pick k, Finset.mem_image_of_mem _ hkt, (pick k)⁻¹ * z, ?_,
      mul_inv_cancel_left _ _⟩
    have hneg : -(k + f (pick k)) ∈ W := hWneg ▸ Set.neg_mem_neg.2 hp
    have heq : f ((pick k)⁻¹ * z) = (k + f z) + -(k + f (pick k)) := by
      rw [hf_mul, hf_inv]
      abel
    change f ((pick k)⁻¹ * z) ∈ V
    rw [heq]
    exact hWW (Set.add_mem_add hkz hneg)

end TopologyByExample.OpenProblems.Solutions.TbeOp1944.SigmaProduct

end

end _Consolidated_008

-- Source: TbeOp3296/Centralizers.lean
section _Consolidated_009

/-!
# A group topology defined by finite centralizers

Thicken the identity neighborhoods of a group by elements of a uniformly equicontinuous
subgroup commuting with prescribed finite sets. For a centerless group this coarsening is
Hausdorff.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

public section

open Set Filter Topology
open scoped Pointwise

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3296

variable {G : Type*} [Group G]

private def part (K : Subgroup G) (F : Finset G) := K ⊓ Subgroup.centralizer (F : Set G)

private lemma part_anti (K : Subgroup G) {F H : Finset G} (h : F ⊆ H) :
    part K H ≤ part K F := inf_le_inf_left K (Subgroup.centralizer_le h)

variable [t : TopologicalSpace G] [IsTopologicalGroup G]

private abbrev EquicontinuousConjugates (K : Subgroup G) :=
  ∀ U ∈ 𝓝 (1 : G), ∃ V ∈ 𝓝 (1 : G), ∀ k ∈ K, ∀ v ∈ V, k * v * k⁻¹ ∈ U

@[instance_reducible] private def centralBasis (K : Subgroup G) (hK : EquicontinuousConjugates K) :
    GroupFilterBasis G := by
  classical
  let B (U : Set G) (F : Finset G) := U * (part K F : Set G)
  exact {
    sets := {W | ∃ U ∈ 𝓝 (1 : G), ∃ F, W = B U F}
    nonempty := ⟨B univ ∅, univ, univ_mem, ∅, rfl⟩
    inter_sets := by
      rintro _ _ ⟨U, hU, F, rfl⟩ ⟨V, hV, H, rfl⟩
      refine ⟨B (U ∩ V) (F ∪ H), ⟨_, inter_mem hU hV, _, rfl⟩, ?_⟩
      rintro _ ⟨v, hv, k, hk, rfl⟩
      exact ⟨mul_mem_mul hv.1 (part_anti K Finset.subset_union_left hk),
        mul_mem_mul hv.2 (part_anti K Finset.subset_union_right hk)⟩
    one' := by
      rintro _ ⟨U, hU, F, rfl⟩
      simpa only [mul_one] using mul_mem_mul (mem_of_mem_nhds hU) (part K F).one_mem
    mul' := by
      rintro _ ⟨U, hU, F, rfl⟩
      obtain ⟨V, hV, hmul⟩ := exists_nhds_one_split hU
      obtain ⟨D, hD, hd⟩ := hK V hV
      refine ⟨B (V ∩ D) F, ⟨_, inter_mem hV hD, _, rfl⟩, ?_⟩
      rintro _ ⟨_, ⟨v, hv, k, hk, rfl⟩, _, ⟨w, hw, l, hl, rfl⟩, rfl⟩
      refine ⟨_, hmul v hv.1 _ (hd k hk.1 w hw.2), k * l, (part K F).mul_mem hk hl, ?_⟩
      group
    inv' := by
      rintro _ ⟨U, hU, F, rfl⟩
      obtain ⟨V, hV, hd⟩ := hK U hU
      have hinv : (fun x : G => x⁻¹) ⁻¹' V ∈ 𝓝 1 :=
        continuous_inv.continuousAt (by simpa using hV)
      refine ⟨B _ F, ⟨_, hinv, _, rfl⟩, ?_⟩
      rintro _ ⟨v, hv, k, hk, rfl⟩
      refine ⟨_, hd k⁻¹ (K.inv_mem hk.1) v⁻¹ hv, k⁻¹, (part K F).inv_mem hk, ?_⟩
      group
    conj' := by
      rintro g _ ⟨U, hU, F, rfl⟩
      have hc : (fun x : G => g * x * g⁻¹) ⁻¹' U ∈ 𝓝 1 :=
        ((continuous_const.mul continuous_id).mul continuous_const).continuousAt (by simpa using hU)
      refine ⟨B _ (insert g F), ⟨_, hc, _, rfl⟩, ?_⟩
      rintro _ ⟨v, hv, k, hk, rfl⟩
      have hcomm := Subgroup.mem_centralizer_iff.mp hk.2 g (Finset.mem_insert_self ..)
      refine ⟨_, hv, k, part_anti K (Finset.subset_insert ..) hk, ?_⟩
      change g * v * g⁻¹ * k = g * (v * k) * g⁻¹
      have hgi : g⁻¹ * k = k * g⁻¹ := (show Commute g k from hcomm).inv_left.eq
      simp only [mul_assoc, hgi] }

private lemma mem_centralBasis {K : Subgroup G} {hK : EquicontinuousConjugates K} {W : Set G} :
    W ∈ centralBasis K hK ↔ ∃ U ∈ 𝓝 (1 : G), ∃ F : Finset G,
      W = U * (part K F : Set G) := Iff.rfl

/-- If the uniformly equicontinuous conjugations by a subgroup of a centerless Hausdorff group
contain elements outside one identity neighborhood centralizing every prescribed finite family,
the group admits a strictly coarser Hausdorff group topology. -/
theorem not_minimal_of_large_centralizers [T2Space G] (K : Subgroup G)
    (hequi : ∀ U ∈ 𝓝 (1 : G), ∃ V ∈ 𝓝 (1 : G), ∀ k ∈ K, ∀ v ∈ V, k * v * k⁻¹ ∈ U)
    (hcenter : ∀ x : G, (∀ g : G, g * x = x * g) → x = 1)
    (hlarge : ∃ W ∈ 𝓝 (1 : G), ∀ F : Finset G, ∃ k ∈ K,
      (∀ g ∈ F, g * k = k * g) ∧ k ∉ W) : ¬ IsMinimalGroup G := by
  classical
  let B := centralBasis K hequi
  have hle : 𝓝 (1 : G) ≤ @nhds G B.topology 1 := by
    apply B.nhds_one_hasBasis.ge_iff.mpr
    rintro _ ⟨U, hU, F, rfl⟩
    exact mem_of_superset hU fun u hu => by
      simpa only [id_eq, mul_one] using mul_mem_mul hu (part K F).one_mem
  have htop : t ≤ B.topology := by
    apply (le_iff_nhds _ _).mpr
    intro x
    rw [← @nhds_translation_mul_inv G t _ _ x,
      ← @nhds_translation_mul_inv G B.topology _ B.isTopologicalGroup x]
    exact comap_mono hle
  have hsep : @T2Space G B.topology := by
    apply (@GroupFilterBasis.t2Space_iff_sInter_subset G _ B.topology B rfl).mpr
    intro x hx
    apply hcenter
    intro g
    have hcl : x ∈ closure (part K {g} : Set G) := by
      rw [← (𝓝 (1 : G)).basis_sets.iInter_mul_left_eq_closure]
      exact mem_iInter₂.mpr fun U hU => hx _ ⟨U, hU, {g}, rfl⟩
    have hsub : (part K {g} : Set G) ⊆ Set.centralizer ({g} : Set G) :=
      fun _ hk h hh => by
        exact Subgroup.mem_centralizer_iff.mp hk.2 h (by simpa only [Finset.coe_singleton] using hh)
    exact (closure_minimal hsub (Set.isClosed_centralizer _) hcl) g (by simp)
  intro hm
  obtain ⟨W, hW, hlargeW⟩ := hlarge
  have heq := hm.2.2 B.topology htop B.isTopologicalGroup hsep
  obtain ⟨V, hV, hVW⟩ := B.nhds_one_hasBasis.mem_iff.mp (heq.symm ▸ hW)
  obtain ⟨U, hU, F, rfl⟩ := mem_centralBasis.mp hV
  obtain ⟨k, hk, hcomm, hn⟩ := hlargeW F
  apply hn
  apply hVW
  simpa using mul_mem_mul (mem_of_mem_nhds hU)
    (show k ∈ (part K F : Set G) from ⟨hk, Subgroup.mem_centralizer_iff.mpr hcomm⟩)

end TopologyByExample.OpenProblems.Solutions.TbeOp3296

end

end _Consolidated_009

-- Source: TbeOp4644/Migrant.lean
section _Consolidated_010

/-!
# Countable closed migrant covers for free actions of finite groups

Let a finite group `G` act freely by homeomorphisms on a Hausdorff subparacompact space `X`. A set
`A` is *migrant* if `g • A` misses `A` for every `g ≠ 1`. We show that `X` is covered by countably
many closed migrant sets.

Every point has a migrant open neighbourhood, since the finitely many points of its orbit can be
separated by open sets. A *good family* is a discrete family of closed sets, each contained in a
migrant open set. Using subparacompactness, every good family `𝒦` extends to good families
`𝒦'ₘ` (`m ∈ ℕ`), each covering the union of `𝒦`, whose unions together cover `X`. Iterating along
finite sequences of natural numbers gives countably many good families such that every finite set,
in particular every orbit, lies in the union of one of them. Given a good family `𝒦`, fix a linear
order on its members; the points `x` whose whole orbit lies in the union of `𝒦` and whose own
member is the least among the members met by the orbit form a closed migrant set `E`, and every
orbit lying in the union of `𝒦` meets `E`. The translates of these sets form the cover.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function Topology TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4644

variable {X : Type*} [TopologicalSpace X]

/-- A family of sets is *discrete* if every point has an open neighbourhood meeting at most one
member of the family. -/
def Disc (𝒜 : Set (Set X)) : Prop :=
  ∀ x, ∃ U, IsOpen U ∧ x ∈ U ∧
    ∀ A ∈ 𝒜, ∀ B ∈ 𝒜, (U ∩ A).Nonempty → (U ∩ B).Nonempty → A = B

namespace Disc

/-- A subfamily of a discrete family is discrete. -/
theorem mono {𝒜 ℬ : Set (Set X)} (h : Disc 𝒜) (hs : ℬ ⊆ 𝒜) : Disc ℬ := fun x => by
  obtain ⟨U, hU, hx, hd⟩ := h x
  exact ⟨U, hU, hx, fun A hA B hB => hd A (hs hA) B (hs hB)⟩

/-- Two members of a discrete family with a common point are equal. -/
theorem eq_of_mem {𝒜 : Set (Set X)} (h : Disc 𝒜) {A B : Set X} (hA : A ∈ 𝒜) (hB : B ∈ 𝒜)
    {x : X} (hxA : x ∈ A) (hxB : x ∈ B) : A = B := by
  obtain ⟨U, -, hx, hd⟩ := h x
  exact hd A hA B hB ⟨x, hx, hxA⟩ ⟨x, hx, hxB⟩

/-- A discrete family is locally finite. -/
theorem locallyFinite {𝒜 : Set (Set X)} (h : Disc 𝒜) :
    LocallyFinite ((↑) : 𝒜 → Set X) := fun x => by
  obtain ⟨U, hU, hx, hd⟩ := h x
  refine ⟨U, hU.mem_nhds hx, Set.Subsingleton.finite ?_⟩
  intro A hA B hB
  obtain ⟨y, hy1, hy2⟩ := hA
  obtain ⟨z, hz1, hz2⟩ := hB
  exact Subtype.ext (hd A A.property B B.property ⟨y, hy2, hy1⟩ ⟨z, hz2, hz1⟩)

/-- The union of a discrete family of closed sets is closed. -/
theorem isClosed_sUnion {𝒜 : Set (Set X)} (h : Disc 𝒜) (hc : ∀ A ∈ 𝒜, IsClosed A) :
    IsClosed (⋃₀ 𝒜) := by
  rw [sUnion_eq_iUnion]
  exact h.locallyFinite.isClosed_iUnion fun A => hc A A.property

end Disc

/-- A locally finite family of pairwise disjoint closed sets is discrete. -/
theorem disc_of_locallyFinite {𝒜 : Set (Set X)} (hc : ∀ A ∈ 𝒜, IsClosed A)
    (hp : ∀ A ∈ 𝒜, ∀ B ∈ 𝒜, (A ∩ B).Nonempty → A = B)
    (hlf : ∀ x, ∃ U, IsOpen U ∧ x ∈ U ∧ {A | A ∈ 𝒜 ∧ (U ∩ A).Nonempty}.Finite) : Disc 𝒜 := by
  intro x
  obtain ⟨U, hU, hx, hfin⟩ := hlf x
  set S := {A | (A ∈ 𝒜 ∧ (U ∩ A).Nonempty) ∧ x ∉ A}
  have hS : S.Finite := hfin.subset fun A hA => hA.1
  refine ⟨U ∩ ⋂ A ∈ S, Aᶜ, hU.inter (hS.isOpen_biInter fun A hA => (hc A hA.1.1).isOpen_compl),
    ⟨hx, mem_iInter₂.2 fun A hA => hA.2⟩, ?_⟩
  have key : ∀ A ∈ 𝒜, ((U ∩ ⋂ A ∈ S, Aᶜ) ∩ A).Nonempty → x ∈ A := by
    rintro A hA ⟨y, ⟨hyU, hyI⟩, hyA⟩
    by_contra hxA
    exact (mem_iInter₂.1 hyI A ⟨⟨hA, y, hyU, hyA⟩, hxA⟩) hyA
  intro A hA B hB h1 h2
  exact hp A hA B hB ⟨x, key A hA h1, key B hB h2⟩

/-- Two members of a discrete indexed family with a common point have the same index. -/
theorem eq_of_isDiscreteFamily {ι : Type*} {F : ι → Set X} (h : IsDiscreteFamily F) {i j : ι}
    (hij : (F i ∩ F j).Nonempty) : i = j := by
  obtain ⟨y, hi, hj⟩ := hij
  obtain ⟨U, -, hy, hd⟩ := h y
  exact hd i j ⟨y, hy, hi⟩ ⟨y, hy, hj⟩

/-- A discrete indexed family is locally finite. -/
theorem locallyFinite_of_isDiscreteFamily {ι : Type*} {F : ι → Set X} (h : IsDiscreteFamily F) :
    LocallyFinite F := fun x => by
  obtain ⟨U, hU, hx, hd⟩ := h x
  refine ⟨U, hU.mem_nhds hx, Set.Subsingleton.finite ?_⟩
  intro i hi j hj
  obtain ⟨y, hy1, hy2⟩ := hi
  obtain ⟨z, hz1, hz2⟩ := hj
  exact hd i j ⟨y, hy2, hy1⟩ ⟨z, hz2, hz1⟩

variable {G : Type*} [Group G]

/-- A set `A` is *migrant* for an action `act` of `G` if `act g` maps no point of `A` into `A`
for `g ≠ 1`. -/
def Mig (act : G → X ≃ₜ X) (A : Set X) : Prop := ∀ g : G, g ≠ 1 → ∀ x ∈ A, act g x ∉ A

/-- A *good family*: a discrete family of closed sets, each contained in a migrant open set. -/
structure Good (act : G → X ≃ₜ X) (𝒦 : Set (Set X)) : Prop where
  /-- The family is discrete. -/
  disc : Disc 𝒦
  /-- Its members are closed. -/
  closed : ∀ P ∈ 𝒦, IsClosed P
  /-- Each member lies in a migrant open set. -/
  mig : ∀ P ∈ 𝒦, ∃ U, IsOpen U ∧ Mig act U ∧ P ⊆ U

/-- The empty family is good. -/
theorem good_empty (act : G → X ≃ₜ X) : Good act ∅ :=
  ⟨fun _ => ⟨univ, isOpen_univ, trivial, by simp⟩, by simp, by simp⟩

/-- For a free action of a finite group on a Hausdorff space, every point has a migrant open
neighbourhood. -/
theorem exists_mig_nhds [T2Space X] [Finite G] (act : G → X ≃ₜ X) (h1 : ∀ x, act 1 x = x)
    (hfree : ∀ g : G, g ≠ 1 → ∀ x, act g x ≠ x) (x : X) :
    ∃ U, IsOpen U ∧ Mig act U ∧ x ∈ U := by
  obtain ⟨V, hV, hdisj⟩ := (finite_range fun g : G => act g x).t2_separation
  refine ⟨⋂ g : G, act g ⁻¹' V (act g x),
    isOpen_iInter_of_finite fun g => (hV _).2.preimage (act g).continuous, ?_,
    mem_iInter.2 fun g => (hV _).1⟩
  intro h hh w hw hhw
  have a1 : act h w ∈ V (act h x) := mem_iInter.1 hw h
  have a2 : act 1 (act h w) ∈ V (act 1 x) := mem_iInter.1 hhw 1
  rw [h1, h1] at a2
  have hne : x ≠ act h x := (hfree h hh x).symm
  have hd : Disjoint (V x) (V (act h x)) :=
    hdisj ⟨1, h1 x⟩ (mem_range_self h) hne
  exact disjoint_left.1 hd a2 a1

/-- The extension step: a good family `𝒦` extends to good families `𝒦' m`, each covering the
union of `𝒦`, whose unions together cover the space. -/
theorem extend (act : G → X ≃ₜ X) (hsp : IsSubparacompact X)
    (hloc : ∀ x, ∃ U, IsOpen U ∧ Mig act U ∧ x ∈ U) {𝒦 : Set (Set X)} (h𝒦 : Good act 𝒦) :
    ∃ 𝒦' : ℕ → Set (Set X), (∀ m, Good act (𝒦' m) ∧ ⋃₀ 𝒦 ⊆ ⋃₀ 𝒦' m) ∧
      ∀ x, ∃ m, x ∈ ⋃₀ 𝒦' m := by
  classical
  have hDc : IsClosed (⋃₀ 𝒦) := h𝒦.disc.isClosed_sUnion h𝒦.closed
  choose! U hUo hUm hPU using h𝒦.mig
  set O : Set X → Set X := fun P => U P \ ⋃₀ (𝒦 \ {P}) with hO
  have hOo : ∀ P ∈ 𝒦, IsOpen (O P) := fun P hP =>
    (hUo P hP).sdiff ((h𝒦.disc.mono sdiff_subset).isClosed_sUnion fun A hA => h𝒦.closed A hA.1)
  have hPO : ∀ P ∈ 𝒦, P ⊆ O P := by
    intro P hP y hy
    refine ⟨hPU P hP hy, ?_⟩
    rintro ⟨Q, ⟨hQ, hQP⟩, hyQ⟩
    exact hQP (h𝒦.disc.eq_of_mem hQ hP hyQ hy)
  have hOQ : ∀ P ∈ 𝒦, ∀ Q ∈ 𝒦, ∀ y ∈ O P, y ∈ Q → Q = P := by
    intro P hP Q hQ y hy hyQ
    by_contra hne
    exact hy.2 ⟨Q, ⟨hQ, hne⟩, hyQ⟩
  let 𝒪 : Set (Set X) :=
    {V | (∃ P ∈ 𝒦, V = O P) ∨ ∃ W, IsOpen W ∧ Mig act W ∧ V = W \ ⋃₀ 𝒦}
  have h𝒪o : ∀ V ∈ 𝒪, IsOpen V := by
    rintro V (⟨P, hP, rfl⟩ | ⟨W, hW, -, rfl⟩)
    · exact hOo P hP
    · exact hW.sdiff hDc
  have h𝒪c : ⋃₀ 𝒪 = univ := by
    refine eq_univ_of_forall fun x => ?_
    by_cases hx : x ∈ ⋃₀ 𝒦
    · obtain ⟨P, hP, hxP⟩ := hx
      exact ⟨O P, Or.inl ⟨P, hP, rfl⟩, hPO P hP hxP⟩
    · obtain ⟨W, hW, hWm, hxW⟩ := hloc x
      exact ⟨W \ ⋃₀ 𝒦, Or.inr ⟨W, hW, hWm, rfl⟩, hxW, hx⟩
  obtain ⟨ι, F, hF, hcov⟩ := hsp 𝒪 h𝒪o h𝒪c
  have hlab : ∀ n i, ∃ o : Option (Set X), (∀ P, o = some P → P ∈ 𝒦 ∧ F n i ⊆ O P) ∧
      (o = none → ∃ W, IsOpen W ∧ Mig act W ∧ F n i ⊆ W \ ⋃₀ 𝒦) := by
    intro n i
    obtain ⟨V, hV, hFV⟩ := ((hF n).2 i).2
    rcases hV with ⟨P, hP, rfl⟩ | ⟨W, hW, hWm, rfl⟩
    · refine ⟨some P, ⟨fun Q hQ => ?_, fun h => by cases h⟩⟩
      obtain rfl := Option.some.inj hQ
      exact ⟨hP, hFV⟩
    · exact ⟨none, ⟨fun Q hQ => (by cases hQ), fun _ => ⟨W, hW, hWm, hFV⟩⟩⟩
  choose lab hlabs hlabn using hlab
  let A : ℕ → Set X → Set X := fun n P => P ∪ ⋃ i, ⋃ (_ : lab n i = some P), F n i
  let 𝒦' : ℕ → Set (Set X) := fun n => A n '' 𝒦 ∪ F n '' {i | lab n i = none}
  have hmemA : ∀ n P y, y ∈ A n P ↔ y ∈ P ∨ ∃ i, lab n i = some P ∧ y ∈ F n i := by
    intro n P y
    simp only [A, mem_union, mem_iUnion, exists_prop]
  have hFF : ∀ n i j, (F n i ∩ F n j).Nonempty → i = j := fun n i j h =>
    eq_of_isDiscreteFamily (hF n).1 h
  have hAc : ∀ n, ∀ P ∈ 𝒦, IsClosed (A n P) := by
    intro n P hP
    refine (h𝒦.closed P hP).union ?_
    refine LocallyFinite.isClosed_iUnion (f := fun i => ⋃ (_ : lab n i = some P), F n i)
      ((locallyFinite_of_isDiscreteFamily (hF n).1).subset
        fun i => iUnion_subset fun _ => subset_rfl) fun i => ?_
    by_cases h : lab n i = some P
    · simpa only [h, iUnion_true] using ((hF n).2 i).1
    · simp only [h, iUnion_of_empty, isClosed_empty]
  have hmix : ∀ n, ∀ P ∈ 𝒦, ∀ j, lab n j = none → ∀ y, y ∈ A n P → y ∈ F n j → False := by
    intro n P hP j hj y hyA hyj
    obtain ⟨W, -, -, hsub⟩ := hlabn n j hj
    rcases (hmemA n P y).1 hyA with hyP | ⟨i, hi, hyi⟩
    · exact (hsub hyj).2 ⟨P, hP, hyP⟩
    · rw [hFF n i j ⟨y, hyi, hyj⟩, hj] at hi
      cases hi
  have hgood : ∀ n, Good act (𝒦' n) := by
    intro n
    have hc : ∀ B ∈ 𝒦' n, IsClosed B := by
      rintro B (⟨P, hP, rfl⟩ | ⟨i, -, rfl⟩)
      · exact hAc n P hP
      · exact ((hF n).2 i).1
    refine ⟨disc_of_locallyFinite hc ?_ ?_, hc, ?_⟩
    · rintro B (⟨P, hP, rfl⟩ | ⟨i, hi, rfl⟩) B' (⟨Q, hQ, rfl⟩ | ⟨j, hj, rfl⟩) ⟨y, hy, hy'⟩
      · suffices P = Q by rw [this]
        rcases (hmemA n P y).1 hy with hyP | ⟨i, hi, hyi⟩ <;>
          rcases (hmemA n Q y).1 hy' with hyQ | ⟨j, hj, hyj⟩
        · exact h𝒦.disc.eq_of_mem hP hQ hyP hyQ
        · exact hOQ Q hQ P hP y ((hlabs n j Q hj).2 hyj) hyP
        · exact (hOQ P hP Q hQ y ((hlabs n i P hi).2 hyi) hyQ).symm
        · rw [hFF n i j ⟨y, hyi, hyj⟩] at hi
          exact Option.some.inj (hi.symm.trans hj)
      · exact (hmix n P hP j hj y hy hy').elim
      · exact (hmix n Q hQ i hi y hy' hy).elim
      · rw [hFF n i j ⟨y, hy, hy'⟩]
    · intro x
      obtain ⟨U₁, hU₁, hx₁, hd₁⟩ := h𝒦.disc x
      obtain ⟨U₂, hU₂, hx₂, hd₂⟩ := (hF n).1 x
      refine ⟨U₁ ∩ U₂, hU₁.inter hU₂, ⟨hx₁, hx₂⟩, ?_⟩
      have s1 : {P | P ∈ 𝒦 ∧ (U₁ ∩ P).Nonempty}.Subsingleton := fun P hP Q hQ =>
        hd₁ P hP.1 Q hQ.1 hP.2 hQ.2
      have s2 : {P | ∃ i, lab n i = some P ∧ (U₂ ∩ F n i).Nonempty}.Subsingleton := by
        rintro P ⟨i, hi, hi'⟩ Q ⟨j, hj, hj'⟩
        rw [hd₂ i j hi' hj'] at hi
        exact Option.some.inj (hi.symm.trans hj)
      have s3 : {i | (U₂ ∩ F n i).Nonempty}.Subsingleton := fun i hi j hj => hd₂ i j hi hj
      refine (((s1.finite.image (A n)).union (s2.finite.image (A n))).union
        (s3.finite.image (F n))).subset ?_
      rintro B ⟨(⟨P, hP, rfl⟩ | ⟨i, -, rfl⟩), z, ⟨hz₁, hz₂⟩, hzB⟩
      · rcases (hmemA n P z).1 hzB with hzP | ⟨i, hi, hzi⟩
        · exact Or.inl (Or.inl ⟨P, ⟨hP, z, hz₁, hzP⟩, rfl⟩)
        · exact Or.inl (Or.inr ⟨P, ⟨i, hi, z, hz₂, hzi⟩, rfl⟩)
      · exact Or.inr ⟨i, ⟨z, hz₂, hzB⟩, rfl⟩
    · rintro B (⟨P, hP, rfl⟩ | ⟨i, hi, rfl⟩)
      · exact ⟨U P, hUo P hP, hUm P hP, union_subset (hPU P hP)
          (iUnion₂_subset fun i hi => (hlabs n i P hi).2.trans sdiff_subset)⟩
      · obtain ⟨W, hW, hWm, hsub⟩ := hlabn n i hi
        exact ⟨W, hW, hWm, hsub.trans sdiff_subset⟩
  refine ⟨𝒦', fun m => ⟨hgood m, ?_⟩, fun x => ?_⟩
  · rintro y ⟨P, hP, hyP⟩
    exact ⟨A m P, Or.inl ⟨P, hP, rfl⟩, Or.inl hyP⟩
  · have hx : x ∈ ⋃ n, ⋃ i, F n i := by rw [hcov]; trivial
    obtain ⟨n, i, hx⟩ : ∃ n i, x ∈ F n i := by simpa only [mem_iUnion] using hx
    refine ⟨n, ?_⟩
    cases h : lab n i with
    | none => exact ⟨F n i, Or.inr ⟨i, h, rfl⟩, hx⟩
    | some P =>
      exact ⟨A n P, Or.inl ⟨P, (hlabs n i P h).1, rfl⟩, (hmemA n P x).2 (Or.inr ⟨i, h, hx⟩)⟩

/-- One point of each orbit: for a good family `𝒦` there is a closed migrant set `E` meeting
every orbit that lies in the union of `𝒦`. -/
theorem exists_section [Finite G] (act : G → X ≃ₜ X) (h1 : ∀ x, act 1 x = x)
    (hmul : ∀ g h x, act (g * h) x = act g (act h x)) {𝒦 : Set (Set X)} (h𝒦 : Good act 𝒦) :
    ∃ E : Set X, IsClosed E ∧ Mig act E ∧
      ∀ x, (∀ g, act g x ∈ ⋃₀ 𝒦) → ∃ h, x ∈ act h '' E := by
  classical
  have hC : IsClosed (⋃₀ 𝒦) := h𝒦.disc.isClosed_sUnion h𝒦.closed
  have hmem : ∀ y ∈ ⋃₀ 𝒦, ∃ P ∈ 𝒦, y ∈ P := fun y hy => hy
  choose! mem hmem𝒦 hmemy using hmem
  have hmem_eq : ∀ y, ∀ P ∈ 𝒦, y ∈ P → mem y = P := fun y P hP hy =>
    h𝒦.disc.eq_of_mem (hmem𝒦 y ⟨P, hP, hy⟩) hP (hmemy y ⟨P, hP, hy⟩) hy
  let ι : Set X ↪ Cardinal := embeddingToCardinal
  let Z : Set X := {x | ∀ g, act g x ∈ ⋃₀ 𝒦}
  have hZ : IsClosed Z := by
    have : Z = ⋂ g, act g ⁻¹' ⋃₀ 𝒦 := by ext; simp only [mem_sUnion, mem_ofPred_eq,
        preimage_sUnion, mem_iInter, mem_iUnion, mem_preimage, exists_prop, Z]
    rw [this]
    exact isClosed_iInter fun g => hC.preimage (act g).continuous
  have hZC : ∀ x ∈ Z, x ∈ ⋃₀ 𝒦 := fun x hx => by
    have := hx 1
    rwa [h1] at this
  let E : Set X := {x | x ∈ Z ∧ ∀ g, ι (mem x) ≤ ι (mem (act g x))}
  refine ⟨E, ?_, ?_, ?_⟩
  · let T : 𝒦 → Set X := fun P =>
      P.val ∩ Z ∩ ⋂ g, act g ⁻¹' ⋃₀ {Q | Q ∈ 𝒦 ∧ ι P.val ≤ ι Q}
    have hET : E = ⋃ P, T P := by
      ext x
      constructor
      · rintro ⟨hxZ, hle⟩
        have hxC := hZC x hxZ
        refine mem_iUnion.2 ⟨⟨mem x, hmem𝒦 x hxC⟩, ⟨hmemy x hxC, hxZ⟩, mem_iInter.2 fun g => ?_⟩
        exact ⟨mem (act g x), ⟨hmem𝒦 _ (hxZ g), hle g⟩, hmemy _ (hxZ g)⟩
      · intro hx
        obtain ⟨⟨P, hP⟩, ⟨hxP, hxZ⟩, hg⟩ := mem_iUnion.1 hx
        refine ⟨hxZ, fun g => ?_⟩
        obtain ⟨Q, ⟨hQ, hPQ⟩, hgQ⟩ := mem_iInter.1 hg g
        rw [hmem_eq x P hP hxP, hmem_eq _ Q hQ hgQ]
        exact hPQ
    rw [hET]
    refine LocallyFinite.isClosed_iUnion (f := T)
      (h𝒦.disc.locallyFinite.subset fun P => inter_subset_left.trans inter_subset_left)
      fun P => ?_
    exact ((h𝒦.closed P P.property).inter hZ).inter (isClosed_iInter fun g =>
      ((h𝒦.disc.mono (ℬ := {Q | Q ∈ 𝒦 ∧ ι P.val ≤ ι Q}) fun Q hQ => hQ.1).isClosed_sUnion
        fun Q hQ => h𝒦.closed Q hQ.1).preimage (act g).continuous)
  · rintro h hh x ⟨hxZ, hle⟩ ⟨hhxZ, hle'⟩
    have hxC := hZC x hxZ
    have hhxC := hZC _ hhxZ
    have e1 := hle h
    have e2 := hle' h⁻¹
    rw [← hmul, inv_mul_cancel, h1] at e2
    have heq : mem x = mem (act h x) := ι.injective (le_antisymm e1 e2)
    obtain ⟨W, -, hWm, hPW⟩ := h𝒦.mig _ (hmem𝒦 x hxC)
    have hx' : act h x ∈ mem x := by
      rw [heq]
      exact hmemy _ hhxC
    exact hWm h hh x (hPW (hmemy x hxC)) (hPW hx')
  · intro x hx
    obtain ⟨g₀, hg₀⟩ := Finite.exists_min fun g => ι (mem (act g x))
    refine ⟨g₀⁻¹, act g₀ x, ⟨fun g => ?_, fun g => ?_⟩, ?_⟩
    · rw [← hmul]
      exact hx _
    · rw [← hmul]
      exact hg₀ _
    · rw [← hmul, inv_mul_cancel, h1]

/-- A free action of a finite group on a Hausdorff subparacompact space admits a countable cover
by closed migrant sets. -/
theorem exists_countable_closed_migrant_cover [Finite G] [T2Space X] (act : G → X ≃ₜ X)
    (hsp : IsSubparacompact X) (h1 : ∀ x, act 1 x = x)
    (hmul : ∀ g h x, act (g * h) x = act g (act h x))
    (hfree : ∀ g : G, g ≠ 1 → ∀ x : X, act g x ≠ x) :
    ∃ F : ℕ → Set X, (∀ n, IsClosed (F n) ∧ ∀ g : G, g ≠ 1 → Disjoint (act g '' F n) (F n)) ∧
      ⋃ n, F n = univ := by
  classical
  have hloc := exists_mig_nhds act h1 hfree
  have hext : ∀ 𝒦 : {𝒦 : Set (Set X) // Good act 𝒦},
      ∃ 𝒦' : ℕ → {𝒦 : Set (Set X) // Good act 𝒦},
        (∀ m, ⋃₀ 𝒦.val ⊆ ⋃₀ (𝒦' m).val) ∧ ∀ x, ∃ m, x ∈ ⋃₀ (𝒦' m).val := by
    rintro ⟨𝒦, h𝒦⟩
    obtain ⟨𝒦', h', hc⟩ := extend act hsp hloc h𝒦
    exact ⟨fun m => ⟨𝒦' m, (h' m).1⟩, fun m => (h' m).2, hc⟩
  choose ext hext₁ hext₂ using hext
  let K : List ℕ → {𝒦 : Set (Set X) // Good act 𝒦} := fun s =>
    s.foldl ext ⟨∅, good_empty act⟩
  have hK : ∀ s m, K (s ++ [m]) = ext (K s) m := fun s m => by
    simp only [List.foldl_append, List.foldl_cons, List.foldl_nil, K]
  have htree : ∀ S : Finset X, ∃ s, (S : Set X) ⊆ ⋃₀ (K s).val := by
    intro S
    induction S using Finset.induction_on with
    | empty => exact ⟨[], by simp⟩
    | insert y S _ ih =>
      obtain ⟨s, hs⟩ := ih
      obtain ⟨m, hm⟩ := hext₂ (K s) y
      refine ⟨s ++ [m], ?_⟩
      rw [hK, Finset.coe_insert]
      exact insert_subset hm (hs.trans (hext₁ _ m))
  choose E hEc hEm hEcov using fun s => exists_section act h1 hmul (K s).property
  have : Fintype G := Fintype.ofFinite G
  obtain ⟨f, hf⟩ := exists_surjective_nat (List ℕ × G)
  refine ⟨fun n => act (f n).2 '' E (f n).1, fun n => ⟨?_, fun g hg => ?_⟩, ?_⟩
  · exact (act (f n).2).isClosedMap _ (hEc _)
  · set k := (f n).2
    rw [disjoint_left]
    rintro _ ⟨_, ⟨a, ha, rfl⟩, rfl⟩ ⟨b, hb, hab⟩
    have hne : k⁻¹ * g * k ≠ 1 := by
      intro h
      apply hg
      calc g = k * (k⁻¹ * g * k) * k⁻¹ := by group
        _ = 1 := by rw [h, mul_one, mul_inv_cancel]
    refine hEm _ (k⁻¹ * g * k) hne a ha ?_
    rw [hmul, hmul, ← hab, ← hmul, inv_mul_cancel, h1]
    exact hb
  · refine eq_univ_of_forall fun x => ?_
    obtain ⟨s, hs⟩ := htree (Finset.univ.image fun g => act g x)
    obtain ⟨h, hh⟩ := hEcov s x fun g => hs (by simp)
    obtain ⟨n, hn⟩ := hf (s, h)
    exact mem_iUnion.2 ⟨n, by rw [hn]; exact hh⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4644

end

end _Consolidated_010
