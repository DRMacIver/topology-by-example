/-
Copyright (c) 2026 David R. MacIver, Deklan Webster, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster, Evgenii Pavlov
-/
module

public import Mathlib.Algebra.Group.TransferInstance
public import Mathlib.Analysis.SpecialFunctions.Pow.Continuity
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
public import Mathlib.Topology.Algebra.Group.Neighborhood
public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.InductiveDimension.Classes
public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.Operators.ConsolidatedPart01
public import TopologyByExample.Operators.ConsolidatedPart02
public import TopologyByExample.Spaces.General.Bundle02
public import TopologyByExample.Spaces.Polish.Bundle02
public import TopologyByExample.Spaces.General.Bundle05
public import TopologyByExample.Theorems.Compactness.Bundle01
public import TopologyByExample.Theorems.Connectedness.Bundle01
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.Polish.Bundle02
public import TopologyByExample.Theorems.Polish.Bundle03
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SetTheoretic.Bundle01
public import TopologyByExample.Theorems.SetTheoretic.Bundle02

/-!
# `TopologyByExample.Theorems.HomeomorphismGroups.Bundle02`

Consolidated from 12 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.ClopenFixedOrbit
section _Consolidated_001

/-!
# A homeomorphism orbit in a single quasi-component

If every orbit of a compact space crosses a clopen cut, a finite sequence of clopen
swaps produces a fixed-point-free homeomorphism. Thus the homeomorphism fixed-point
property forces one orbit to stay in one quasi-component.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologyByExample.OpenProblems.Solutions.ClopenTranslationSwap

namespace TopologyByExample.HomeoGroups

variable {X : Type*} [TopologicalSpace X]

private theorem remove_fixed_points (f g : X ≃ₜ X) (B : Set X)
    (hf : IsClopen {x | f x = x}) (hB : IsClopen B) (hg : ∀ x ∈ B, g x ∉ B) :
    ∃ k : X ≃ₜ X, IsClopen {x | k x = x} ∧ ∀ x, k x = x → f x = x ∧ x ∉ B := by
  classical
  let A := B ∩ {x | f x = x}
  have hA : IsClopen A := hB.inter hf
  have hd : ∀ x ∈ A, g x ∉ A := fun x hx h ↦ hg x hx.1 h.1
  let k := (clopenSwap g A hA hd).trans f
  have heq : {x | k x = x} = {x | f x = x} ∩ (A ∪ g.symm ⁻¹' A)ᶜ := by
    ext x
    change f (clopenSwap g A hA hd x) = x ↔ f x = x ∧ ¬(x ∈ A ∨ g.symm x ∈ A)
    by_cases hx : x ∈ A
    · rw [clopenSwap_apply_of_mem g A hA hd hx]
      have hne : f (g x) ≠ x := fun h ↦ hd x hx ((f.injective (h.trans hx.2.symm)).symm ▸ hx)
      simp [hne, hx]
    by_cases hy : g.symm x ∈ A
    · have hswap : clopenSwap g A hA hd x = g.symm x := by simp [clopenSwap, hx, hy]
      have hne : g.symm x ≠ x := fun h ↦ hx (h ▸ hy)
      rw [hswap, show f (g.symm x) = g.symm x from hy.2]
      simp [hy, hne]
    rw [clopenSwap_apply_of_not_mem g A hA hd hx hy]
    simp [hx, hy]
  refine ⟨k, heq.symm ▸ hf.inter (hA.union (hA.preimage g.symm.continuous)).compl, ?_⟩
  intro x hx
  have h : x ∈ {x | k x = x} := hx
  rw [heq] at h
  exact ⟨h.1, fun hb ↦ h.2 (Or.inl ⟨hb, h.1⟩)⟩

variable [CompactSpace X] [HomeomorphismFixedPointProperty X]

/-- Some orbit of a compact space with the homeomorphism fixed-point property stays in
the quasi-component of its starting point. -/
theorem exists_orbit_in_quasiComponent (X : Type*) [TopologicalSpace X] [CompactSpace X]
    [HomeomorphismFixedPointProperty X] :
    ∃ x : X, ∀ U : Set X, IsClopen U → x ∈ U → ∀ g : X ≃ₜ X, g x ∈ U := by
  classical
  by_contra! h
  have hcover : ∀ x : X, ∃ B : Set X, IsClopen B ∧ x ∈ B ∧
      ∃ g : X ≃ₜ X, ∀ y ∈ B, g y ∉ B := by
    intro x
    obtain ⟨U, hU, hx, g, hg⟩ := h x
    exact ⟨U ∩ g ⁻¹' Uᶜ, hU.inter (hU.compl.preimage g.continuous), ⟨hx, hg⟩,
      g, fun _ hy hgy ↦ hy.2 hgy.1⟩
  choose B hB hx g hg using hcover
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover B (fun x ↦ (hB x).isOpen)
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hx x⟩)
  have aux (t : Finset X) : ∃ f : X ≃ₜ X, IsClopen {x | f x = x} ∧
      ∀ x, f x = x → ∀ i ∈ t, x ∉ B i := by
    induction t using Finset.induction_on with
    | empty => exact ⟨Homeomorph.refl X, by simp [isClopen_univ], by simp⟩
    | @insert i t _ ih =>
      obtain ⟨f, hf, ht⟩ := ih
      obtain ⟨k, hk, hsub⟩ := remove_fixed_points f (g i) (B i) hf (hB i) (hg i)
      refine ⟨k, hk, fun x hfix j hj ↦ ?_⟩
      rcases Finset.mem_insert.mp hj with rfl | hj
      · exact (hsub x hfix).2
      · exact ht x (hsub x hfix).1 j hj
  obtain ⟨f, _, hf⟩ := aux s
  obtain ⟨x, hfix⟩ := HomeomorphismFixedPointProperty.out f
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hs (mem_univ x))
  exact hf x hfix i hi hxi

/-- Every compact homogeneous space with the homeomorphism fixed-point property is
connected. -/
theorem preconnectedSpace_of_compact_homogeneous_homeomorphismFixedPointProperty
    [HomogeneousSpace X] : PreconnectedSpace X := by
  obtain ⟨x, hx⟩ := exists_orbit_in_quasiComponent X
  refine preconnectedSpace_iff_clopen.mpr fun U hU ↦ ?_
  by_cases h : x ∈ U
  · right
    apply eq_univ_of_forall
    intro y
    obtain ⟨g, rfl⟩ := HomogeneousSpace.out x y
    exact hx U hU h g
  · left
    apply eq_empty_of_forall_notMem
    intro y
    obtain ⟨g, rfl⟩ := HomogeneousSpace.out x y
    exact hx Uᶜ hU.compl h g

end TopologyByExample.HomeoGroups

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.ClopenHomeomorphism
section _Consolidated_002

/-!
# Recovering a homeomorphism from clopen patterns

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample.ClopenPatterns

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A family containing every clopen set distinguishes points. -/
theorem signature_injective [ZeroDimensionalSpace X] [T1Space X]
    {A : ι → Clopens X} (hA : Function.Surjective A) : Function.Injective (signature A) := by
  classical
  intro x y he
  by_contra hxy
  obtain ⟨U, hU, hxU, hUy⟩ := exists_isClopen_mem_of_isOpen
    (isClosed_singleton (x := y)).isOpen_compl hxy
  obtain ⟨i, hi⟩ := hA ⟨U, hU⟩
  have h := congrFun he i
  have hx : x ∈ A i := by simpa only [hi, Clopens.mem_mk] using hxU
  have hy : y ∉ A i := by
    intro hy
    exact hUy (by simpa only [hi, Clopens.mem_mk] using hy) rfl
  simp [signature, hx, hy] at h

/-- A map respecting all target clopen coordinates is continuous. -/
theorem continuous_of_signature [ZeroDimensionalSpace Y]
    {A : ι → Clopens X} {B : ι → Clopens Y} (hB : Function.Surjective B)
    {f : X → Y} (hf : ∀ x, signature B (f x) = signature A x) : Continuous f := by
  classical
  apply isTopologicalBasis_isClopen.continuous_iff.mpr
  intro U hU
  obtain ⟨i, hi⟩ := hB ⟨U, hU⟩
  have he : f ⁻¹' U = (A i : Set X) := by
    ext x
    have h := congrFun (hf x) i
    simpa [signature, hi] using h
  rw [he]
  exact (A i).isOpen

/-- Exhaustive matching clopen patterns determine a homeomorphism preserving every signature. -/
theorem SamePatterns.exists_homeomorph_signature [CompactSpace X] [CompactSpace Y]
    [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y] [T2Space X] [T2Space Y]
    {A : ι → Clopens X} {B : ι → Clopens Y} (h : SamePatterns A B)
    (hA : Function.Surjective A) (hB : Function.Surjective B) :
    ∃ e : X ≃ₜ Y, ∀ x, signature B (e x) = signature A x := by
  classical
  choose f hf using h.exists_signature
  have hi : Function.Injective f := by
    intro x z hxz
    apply signature_injective hA
    rw [← hf x, ← hf z, hxz]
  have hs : Function.Surjective f := by
    intro y
    obtain ⟨x, hx⟩ := h.symm.exists_signature y
    refine ⟨x, signature_injective hB ?_⟩
    exact (hf x).trans hx
  have hc : Continuous f := continuous_of_signature hB hf
  exact ⟨(Equiv.ofBijective f ⟨hi, hs⟩).toHomeomorphOfContinuousClosed hc hc.isClosedMap, hf⟩

/-- Equivalent finite clopen patterns, exhaustive on both sides, determine a homeomorphism. -/
theorem SamePatterns.nonempty_homeomorph [CompactSpace X] [CompactSpace Y]
    [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y] [T2Space X] [T2Space Y]
    {A : ι → Clopens X} {B : ι → Clopens Y} (h : SamePatterns A B)
    (hA : Function.Surjective A) (hB : Function.Surjective B) : Nonempty (X ≃ₜ Y) := by
  obtain ⟨e, _⟩ := h.exists_homeomorph_signature hA hB
  exact ⟨e⟩

end TopologyByExample.ClopenPatterns

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.CofiniteTopologyHomogeneous
section _Consolidated_003

/-!
# Homogeneity and weight of the cofinite topology

Every permutation of a type is a homeomorphism of its cofinite topology, so the cofinite
topology is homogeneous. If `B` is a base of the cofinite topology on a type with at least two
points, then for every point `x` and any other point `y` some member of `B` contains `y` and
misses `x`; that member is nonempty, so its complement is finite and contains `x`. Hence the type
is the union of the finite complements of the nonempty members of `B`, and its cardinality is at
most `#B * ℵ₀`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample

namespace CofiniteTopology

variable {X : Type*}

/-- Every permutation of the underlying type is a homeomorphism of the cofinite topology. -/
def homeomorphOfEquiv (e : CofiniteTopology X ≃ CofiniteTopology X) :
    CofiniteTopology X ≃ₜ CofiniteTopology X where
  toEquiv := e
  continuous_toFun := by
    refine continuous_def.2 fun U hU ↦ ?_
    rw [CofiniteTopology.isOpen_iff] at hU ⊢
    intro hne
    obtain ⟨x, hx⟩ := hne
    have hfin := hU ⟨e x, hx⟩
    rw [← preimage_compl]
    exact hfin.preimage e.injective.injOn
  continuous_invFun := by
    refine continuous_def.2 fun U hU ↦ ?_
    rw [CofiniteTopology.isOpen_iff] at hU ⊢
    intro hne
    obtain ⟨x, hx⟩ := hne
    have hfin := hU ⟨e.symm x, hx⟩
    rw [← preimage_compl]
    exact hfin.preimage e.symm.injective.injOn

/-- The cofinite topology on any type is homogeneous. -/
theorem homogeneousSpace : HomogeneousSpace (CofiniteTopology X) := by
  classical
  exact ⟨fun x y ↦ ⟨homeomorphOfEquiv (Equiv.swap x y), Equiv.swap_apply_left x y⟩⟩

/-- In the cofinite topology on a type with at least two points, every base has cardinality at
least that of the type, up to a factor `ℵ₀`. -/
theorem mk_le_mul_aleph0 [Nontrivial (CofiniteTopology X)] {B : Set (Set (CofiniteTopology X))}
    (hB : IsTopologicalBasis B) : #(CofiniteTopology X) ≤ #B * ℵ₀ := by
  let S : Set (Set (CofiniteTopology X)) := {U | U ∈ B ∧ U.Nonempty}
  have hcover : (univ : Set (CofiniteTopology X)) ⊆ ⋃ U ∈ S, Uᶜ := by
    intro x _
    obtain ⟨y, hy⟩ := exists_ne x
    have hopen : IsOpen ({x}ᶜ : Set (CofiniteTopology X)) := isOpen_compl_singleton
    obtain ⟨U, hUB, hyU, hUx⟩ := hB.exists_subset_of_mem_open (a := y) hy hopen
    exact mem_biUnion (x := U) ⟨hUB, y, hyU⟩ fun hxU ↦ hUx hxU rfl
  have hle : #(univ : Set (CofiniteTopology X)) ≤ #S * ℵ₀ := by
    refine (mk_le_mk_of_subset hcover).trans ((mk_biUnion_le _ _).trans ?_)
    refine mul_le_mul' le_rfl (ciSup_le' fun U ↦ ?_)
    exact (lt_aleph0_iff_set_finite.2
      (CofiniteTopology.isOpen_iff.1 (hB.isOpen U.property.1) U.property.2)).le
  have hS : #S ≤ #B := mk_le_mk_of_subset fun U hU ↦ hU.1
  calc #(CofiniteTopology X) = #(univ : Set (CofiniteTopology X)) :=
        (mk_univ (α := CofiniteTopology X)).symm
    _ ≤ #S * ℵ₀ := hle
    _ ≤ #B * ℵ₀ := mul_le_mul' hS le_rfl

end CofiniteTopology

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.CompactAbelianAction
section _Consolidated_004

/-!
# Compact semitopological groups and abelian homeomorphism groups

A double cluster point argument gives an open set of small uniform oscillation
for separately continuous real functions on compact products. Applied to translates
of a function separating the identity from a closed set, this proves the compact
case of Ellis's theorem. An abelian transitive homeomorphism group consequently
supplies a compatible group structure on any nonempty compact Hausdorff space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology

namespace TopologyByExample.HomeoGroups

section Oscillation

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [CompactSpace Y]
  (f : X → Y → ℝ) (hx : ∀ y, Continuous (fun x ↦ f x y)) (hy : ∀ x, Continuous (f x))

private def small : Prop :=
  ∃ U : Set X, IsOpen U ∧ U.Nonempty ∧ ∀ a ∈ U, ∀ b ∈ U, ∀ y, dist (f a y) (f b y) < 1

include hx hy in
private theorem find_pair (bad : ¬small f) (U : Set X) (hU : IsOpen U) (hne : U.Nonempty)
    (F : Finset X) :
    ∃ p : Y × Y, (∀ x ∈ F, dist (f x p.1) (f x p.2) < 1 / 8) ∧
      ∃ a ∈ U, 1 / 4 < dist (f a p.1) (f a p.2) := by
  by_contra! h
  let V (y : Y) := ⋂ x ∈ F, {z | dist (f x z) (f x y) < 1 / 8}
  have ho (y : Y) : IsOpen (V y) := isOpen_biInter_finset fun x _ ↦
    isOpen_lt ((hy x).dist continuous_const) continuous_const
  have cover : univ ⊆ ⋃ y, V y := by
    intro y _
    exact mem_iUnion.mpr ⟨y, mem_iInter₂.mpr fun x _ ↦ by simp⟩
  obtain ⟨T, hT⟩ := isCompact_univ.elim_finite_subcover V ho cover
  obtain ⟨c, hc⟩ := hne
  let W := U ∩ ⋂ y ∈ T, {x | dist (f x y) (f c y) < 1 / 8}
  have hW : IsOpen W := hU.inter (isOpen_biInter_finset fun y _ ↦
    isOpen_lt ((hx y).dist continuous_const) continuous_const)
  apply bad
  refine ⟨W, hW, ⟨c, hc, mem_iInter₂.mpr fun y _ ↦ by simp⟩, ?_⟩
  intro a ha b hb z
  obtain ⟨y, hyt, hzy⟩ := mem_iUnion₂.mp (hT (mem_univ z))
  have h' := h (z, y) (mem_iInter₂.mp hzy)
  have ha' : dist (f a y) (f c y) < 1 / 8 := mem_iInter₂.mp ha.2 y hyt
  have hb' : dist (f b y) (f c y) < 1 / 8 := mem_iInter₂.mp hb.2 y hyt
  have haz : dist (f a z) (f a y) ≤ 1 / 4 := h' a ha.1
  have hbz : dist (f b z) (f b y) ≤ 1 / 4 := h' b hb.1
  linarith [dist_triangle_right (f a z) (f b z) (f c y),
    dist_triangle (f a z) (f a y) (f c y), dist_triangle (f b z) (f b y) (f c y)]

private theorem closed_cluster {Z : Type*} [TopologicalSpace Z] {s : Set Z}
    {u : ℕ → Z} {z : Z} (hc : MapClusterPt z atTop u) (hs : IsClosed s)
    (n : ℕ) (h : ∀ m ≥ n, u m ∈ s) : z ∈ s :=
  closure_minimal (image_subset_iff.mpr fun _ hm ↦ h _ hm) hs
    (mapClusterPt_atTop_iff_forall_mem_closure.mp hc n)

include hx hy in
private theorem small_of_compact [CompactSpace X] [Nonempty X] : small f := by
  classical
  by_contra bad
  let S := {U : Set X // IsOpen U ∧ U.Nonempty} × Finset X
  have step (s : S) : ∃ (t : S) (x : X) (p : Y × Y),
      x ∈ s.1.val ∧ t.1.val ⊆ s.1.val ∧ x ∈ t.2 ∧ s.2 ⊆ t.2 ∧
      (∀ a ∈ s.2, dist (f a p.1) (f a p.2) < 1 / 8) ∧
      ∀ a ∈ t.1.val, 1 / 4 < dist (f a p.1) (f a p.2) := by
    obtain ⟨p, hp, a, ha, h⟩ := find_pair f hx hy bad _ s.1.property.1 s.1.property.2 s.2
    let V := s.1.val ∩ {z | 1 / 4 < dist (f z p.1) (f z p.2)}
    have ho : IsOpen V := s.1.property.1.inter
      (isOpen_lt continuous_const ((hx p.1).dist (hx p.2)))
    exact ⟨(⟨V, ho, a, ha, h⟩, insert a s.2), a, p, ha, inter_subset_left,
      Finset.mem_insert_self _ _, Finset.subset_insert _ _, hp, fun _ hz ↦ hz.2⟩
  choose next a p h using step
  let s : ℕ → S := Nat.rec (⟨univ, isOpen_univ, univ_nonempty⟩, ∅) (fun _ ↦ next)
  have hU : Antitone (fun n ↦ (s n).1.val) := antitone_nat_of_succ_le fun n ↦ (h (s n)).2.1
  have hF : Monotone (fun n ↦ (s n).2) := monotone_nat_of_le_succ fun n ↦ (h (s n)).2.2.2.1
  obtain ⟨x, hx'⟩ : ∃ x, MapClusterPt x atTop (a ∘ s) := exists_clusterPt_of_compactSpace _
  obtain ⟨q, hq⟩ : ∃ q, MapClusterPt q atTop (p ∘ s) := exists_clusterPt_of_compactSpace _
  have hd (z : X) : Continuous (fun r : Y × Y ↦ dist (f z r.1) (f z r.2)) :=
    ((hy z).comp continuous_fst).dist ((hy z).comp continuous_snd)
  have low : dist (f x q.1) (f x q.2) ≤ 1 / 8 := by
    refine closed_cluster hx' (isClosed_le ((hx q.1).dist (hx q.2)) continuous_const) 0 ?_
    intro n _
    change dist (f (a (s n)) q.1) (f (a (s n)) q.2) ≤ 1 / 8
    refine closed_cluster hq (isClosed_le (hd (a (s n))) continuous_const) (n + 1) ?_
    intro m hm
    exact ((h (s m)).2.2.2.2.1 _ (hF hm (h (s n)).2.2.1)).le
  have high : 1 / 4 ≤ dist (f x q.1) (f x q.2) := by
    refine closed_cluster hq (isClosed_le continuous_const (hd x)) 0 ?_
    intro n _
    change 1 / 4 ≤ dist (f x (p (s n)).1) (f x (p (s n)).2)
    refine closed_cluster hx' (isClosed_le continuous_const
      ((hx (p (s n)).1).dist (hx (p (s n)).2))) (n + 1) ?_
    intro m hm
    exact ((h (s n)).2.2.2.2.2 _ (hU hm (h (s m)).1)).le
  linarith

end Oscillation

section Ellis

variable {G : Type*} [Group G] [TopologicalSpace G] [CompactSpace G] [T2Space G]
  [SeparatelyContinuousMul G]

private theorem small_division {U : Set G} (hU : U ∈ 𝓝 (1 : G)) :
    ∃ V ∈ 𝓝 (1 : G), ∀ a ∈ V, ∀ b ∈ V, a * b⁻¹ ∈ U := by
  obtain ⟨W, hw, ho, h1⟩ := mem_nhds_iff.mp hU
  obtain ⟨f, h0, hf, _⟩ := exists_continuous_zero_one_of_isClosed
    (isClosed_singleton (x := (1 : G))) ho.isClosed_compl
    (disjoint_singleton_left.mpr (by simpa))
  obtain ⟨A, hA, ⟨c, hc⟩, hsmall⟩ := small_of_compact (fun a b : G ↦ f (a * b))
    (fun b ↦ f.continuous.comp (continuous_mul_const b))
    (fun a ↦ f.continuous.comp (continuous_const_mul a))
  refine ⟨(· * c) ⁻¹' A, (hA.preimage (continuous_mul_const c)).mem_nhds (by simpa), ?_⟩
  intro a ha b hb
  apply hw
  by_contra hn
  have h := hsmall (a * c) ha (b * c) hb (b * c)⁻¹
  have hf' : f (a * b⁻¹) = 1 := hf hn
  have h0' : f 1 = 0 := h0 rfl
  simp only [mul_inv_cancel] at h
  rw [mul_inv_rev, ← mul_assoc, mul_inv_cancel_right, hf', h0'] at h
  norm_num at h

/-- The compact case of Ellis's theorem: separate continuity of multiplication on a
compact Hausdorff group suffices for the operations to be continuous. -/
theorem isTopologicalGroup_of_compact_separatelyContinuousMul : IsTopologicalGroup G := by
  have hinv : Tendsto (fun a : G ↦ a⁻¹) (𝓝 1) (𝓝 1) := by
    intro U hU
    obtain ⟨V, hv, h⟩ := small_division hU
    rw [mem_map]
    exact mem_of_superset hv fun a ha ↦ show a⁻¹ ∈ U by
      simpa using h 1 (mem_of_mem_nhds hv) a ha
  refine IsTopologicalGroup.of_nhds_one' ?_ hinv
    (fun x ↦ by simpa using ((Homeomorph.mulLeft x).map_nhds_eq 1).symm)
    (fun x ↦ by simpa using ((Homeomorph.mulRight x).map_nhds_eq 1).symm)
  intro U hU
  obtain ⟨V, hv, h⟩ := small_division hU
  rw [mem_map]
  have hv' : (fun a : G ↦ a⁻¹) ⁻¹' V ∈ 𝓝 1 := hinv hv
  refine mem_of_superset (prod_mem_prod hv hv') ?_
  rintro ⟨a, b⟩ ⟨ha, hb⟩
  change a * b ∈ U
  simpa using h a ha b⁻¹ hb

end Ellis

/-- A nonempty compact Hausdorff homogeneous space with abelian homeomorphism group
admits a compatible topological group structure. -/
theorem compact_t2_homogeneous_abelian_admitsGroup {X : Type*} [TopologicalSpace X]
    [Nonempty X] [CompactSpace X] [T2Space X] [HomogeneousSpace X]
    [AbelianHomeomorphismGroup X] : AdmitsTopologicalGroupStructure X := by
  classical
  let x := Classical.arbitrary X
  have : UniquelyHomogeneousSpace X := homogeneous_abelian_uniquelyHomogeneous
  let e : (X ≃ₜ X) ≃ X := Equiv.ofBijective (fun h ↦ h x)
    ⟨fun h k hk ↦ (UniquelyHomogeneousSpace.out x (k x)).unique hk rfl,
      HomogeneousSpace.out x⟩
  let : Group X := e.symm.group
  have he (a b : X) : a * b = e.symm a b := by
    change e.symm a (e (e.symm b)) = e.symm a b
    rw [e.apply_symm_apply]
  have hc (a b : X) : a * b = b * a := by
    change ((e.symm b).trans (e.symm a)) x = ((e.symm a).trans (e.symm b)) x
    rw [AbelianHomeomorphismGroup.out]
  have : SeparatelyContinuousMul X := by
    constructor
    · intro a
      simpa only [he] using (show Continuous (fun b ↦ e.symm a b) from (e.symm a).continuous)
    · intro b
      simp_rw [fun a ↦ hc a b, he]
      exact (e.symm b).continuous
  exact ⟨inferInstance, isTopologicalGroup_of_compact_separatelyContinuousMul⟩

end TopologyByExample.HomeoGroups

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.CompactOpenPermutations
section _Consolidated_005

/-!
# Finite tests for the compact-open topology on homeomorphisms

If the target of a compact-open test has finite complement, agreement on the preimages of
those finitely many points determines whether a permutation passes the test. When the source
is finite, agreement on its points suffices. This gives continuity of the group operations
when evaluation at each individual point is locally constant.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.CompactOpenPermutations

variable {X : Type*} [TopologicalSpace X]

/-- Give the homeomorphisms their compact-open topology throughout this section. -/
local instance compactOpenTopology : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X

/-- The compact-open topology on homeomorphisms is a group topology if point evaluations are
locally constant and every compact-open test containing the identity has finite source or finite
complement of its target. -/
theorem of_finite_tests
    (agrees : ∀ (h : X ≃ₜ X) (x : X), ∀ᶠ g in 𝓝 h, g x = h x)
    (finite_test : ∀ {K U : Set X}, IsCompact K → IsOpen U → K ⊆ U → K.Finite ∨ Uᶜ.Finite) :
    CompactOpenHomeoGroup X := by
  have cont_of_agrees {Y : Type _} [TopologicalSpace Y] {f : Y → (X ≃ₜ X)}
      (hf : ∀ y x, ∀ᶠ z in 𝓝 y, f z x = f y x) : Continuous f := by
    rw [continuous_induced_rng, continuous_iff_continuousAt]
    intro y
    apply ContinuousMap.tendsto_nhds_compactOpen.mpr
    intro K hK U hU hKU
    have hsub : f y '' K ⊆ U := image_subset_iff.mpr hKU
    rcases finite_test (hK.image (f y).continuous) hU hsub with hfin | hfin
    · have hk : K.Finite := hfin.of_finite_image (f y).injective.injOn
      filter_upwards [(eventually_all_finite hk).mpr (fun x _ ↦ hf y x)] with z hz
      intro x hx
      exact hz x hx ▸ hKU hx
    · filter_upwards [(eventually_all_finite hfin).mpr (fun b _ ↦ hf y ((f y).symm b))] with z hz
      intro x hx
      by_contra hno
      have h := hz (f z x) hno
      rw [(f y).apply_symm_apply] at h
      have heq := (f z).injective h
      have eq : f z x = f y x :=
        ((f y).apply_symm_apply (f z x)).symm.trans (congrArg (f y) heq)
      exact hno (eq.symm ▸ hKU hx)
  constructor
  · apply cont_of_agrees
    rintro ⟨h, k⟩ x
    filter_upwards [(continuous_fst.continuousAt (x := (h, k))).tendsto (agrees h x),
      (continuous_snd.continuousAt (x := (h, k))).tendsto (agrees k (h x))] with p hp hq
    change p.2 (p.1 x) = k (h x)
    rw [show p.1 x = h x from hp, show p.2 (h x) = k (h x) from hq]
  · apply cont_of_agrees
    intro h x
    filter_upwards [agrees h (h.symm x)] with k hk
    exact k.symm_apply_eq.mpr (by simpa using hk.symm)

/-- In a scattered space every homeomorphism orbit is discrete as a subspace. Thus compact-open
convergence of homeomorphisms is eventually pointwise equality at each individual point. -/
theorem eventually_agrees [ScatteredSpace X] (h : X ≃ₜ X) (x : X) :
    ∀ᶠ k : X ≃ₜ X in 𝓝 h, k x = h x := by
  let S := {z | ∃ e : X ≃ₜ X, e x = z}
  obtain ⟨y, ⟨e, he⟩, U, hU, hiso⟩ := ScatteredSpace.exists_isolated (s := S)
    ⟨x, Homeomorph.refl X, rfl⟩
  let t := h.symm.trans e
  have hty : t (h x) = y := by simp [t, he]
  have hev : Continuous (fun k : X ≃ₜ X ↦ t (k x)) := t.continuous.comp <|
    (continuous_eval_const (F := C(X, X)) x).comp (show Continuous
      (Homeomorph.toContinuousMap : (X ≃ₜ X) → C(X, X)) from continuous_induced_dom)
  filter_upwards [hev.continuousAt.tendsto (hty.symm ▸ hU)] with k hk
  apply t.injective
  exact (hiso ⟨hk, ⟨k.trans t, rfl⟩⟩ : t (k x) = y).trans hty.symm

/-- A sufficient compact-open criterion for scattered spaces. For each compact set in an open
set it suffices that the compact set or the complement of the open set be finite. -/
theorem of_scattered [ScatteredSpace X]
    (finite_test : ∀ {K U : Set X}, IsCompact K → IsOpen U → K ⊆ U → K.Finite ∨ Uᶜ.Finite) :
    CompactOpenHomeoGroup X := of_finite_tests eventually_agrees finite_test

/-- A compact set made entirely of isolated points is finite. -/
theorem finite_of_isolated {K : Set X} (hK : IsCompact K) (iso : ∀ x ∈ K, IsOpen ({x} : Set X)) :
    K.Finite := by
  obtain ⟨t, _, ht, cover⟩ := hK.elim_finite_subcover_image (b := K) (c := fun a ↦ {a})
    iso (fun a ha ↦ mem_iUnion₂.mpr ⟨a, ha, rfl⟩)
  exact ht.subset fun x hx ↦ by simpa using cover hx

end TopologyByExample.OpenProblems.Solutions.CompactOpenPermutations

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.CompactOpenRefinement
section _Consolidated_006

/-!
# Discrete compact-open neighbourhood refinements

In a zero-dimensional locally compact space, each neighbourhood contains a
compact clopen neighbourhood. Collectionwise normality permits these choices
simultaneously around a discrete family of points while retaining discreteness.
The prescribed open sets can encode finitely many avoidance conditions at each
point of a ladder.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Every neighbourhood in a zero-dimensional locally compact space contains
    a compact clopen neighbourhood. -/
theorem exists_compact_isClopen_mem_nhds [ZeroDimensionalSpace X]
    [WeaklyLocallyCompactSpace X] {x : X} {U : Set X} (hU : U ∈ 𝓝 x) :
    ∃ K, IsCompact K ∧ IsClopen K ∧ x ∈ K ∧ K ⊆ U := by
  obtain ⟨C, hCc, hCx⟩ := exists_compact_mem_nhds x
  obtain ⟨K, hK, hKU⟩ := (nhds_basis_isClopen x).mem_iff.1 (inter_mem hCx hU)
  exact ⟨K, hCc.of_isClosed_subset hK.1.isClosed (hKU.trans inter_subset_left),
    hK.1, hK.2, hKU.trans inter_subset_right⟩

/-- Compact clopen neighbourhoods form a neighbourhood basis. -/
theorem nhds_basis_compact_isClopen [ZeroDimensionalSpace X]
    [WeaklyLocallyCompactSpace X] (x : X) :
    (𝓝 x).HasBasis (fun K : Set X ↦ IsCompact K ∧ IsClopen K ∧ x ∈ K) id := by
  rw [hasBasis_iff]
  intro U
  constructor
  · intro hU
    obtain ⟨K, hKc, hKo, hxK, hKU⟩ := exists_compact_isClopen_mem_nhds hU
    exact ⟨K, ⟨hKc, hKo, hxK⟩, hKU⟩
  · rintro ⟨K, ⟨_, hKo, hxK⟩, hKU⟩
    exact mem_of_superset (hKo.isOpen.mem_nhds hxK) hKU

/-- Discrete points admit a discrete compact clopen expansion inside prescribed open sets. -/
theorem discrete_compact_isClopen_expansion [CollectionwiseNormalSpace X]
    [T1Space X] [ZeroDimensionalSpace X] [WeaklyLocallyCompactSpace X]
    {ι : Type*} (p : ι → X) (hp : IsDiscreteFamily (fun i ↦ {p i}))
    (O : ι → Set X) (hOo : ∀ i, IsOpen (O i)) (hpO : ∀ i, p i ∈ O i) :
    ∃ K : ι → Set X, (∀ i, IsCompact (K i)) ∧ (∀ i, IsClopen (K i)) ∧
      (∀ i, p i ∈ K i) ∧ (∀ i, K i ⊆ O i) ∧ IsDiscreteFamily K := by
  obtain ⟨W, hWo, hpW, hWO, hW⟩ := CollectionwiseNormalSpace.discrete_open_expansion
    (fun i ↦ {p i}) O (fun _ ↦ isClosed_singleton) hp hOo
    (fun i ↦ singleton_subset_iff.2 (hpO i))
  choose K hKc hKo hpK hKW using fun i ↦
    exists_compact_isClopen_mem_nhds ((hWo i).mem_nhds (hpW i rfl))
  exact ⟨K, hKc, hKo, hpK, fun i ↦ (hKW i).trans (hWO i), hW.mono hKW⟩

end TopologyByExample

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.CompactOpenFiniteAvoidance
section _Consolidated_007

/-!
# Finite avoidance in discrete compact-open refinements

At a point in a discrete family, a compact clopen neighbourhood can avoid each
of finitely many earlier closed sets that do not contain that point. Increasing
the finite list along a sequence yields the eventual avoidance needed to preserve
all earlier closed sets at the next extension stage.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [CollectionwiseNormalSpace X]
variable [T1Space X] [ZeroDimensionalSpace X] [WeaklyLocallyCompactSpace X]

/-- Simultaneous compact-open refinement with finitely many closed-set avoidance
    conditions at each point. -/
theorem discrete_compact_isClopen_expansion_avoiding {ι : Type*} (p : ι → X)
    (hp : IsDiscreteFamily (fun i ↦ {p i})) (O : ι → Set X)
    (hOo : ∀ i, IsOpen (O i)) (hpO : ∀ i, p i ∈ O i)
    (F : ℕ → Set X) (hFc : ∀ m, IsClosed (F m)) (depth : ι → ℕ) :
    ∃ K : ι → Set X, (∀ i, IsCompact (K i)) ∧ (∀ i, IsClopen (K i)) ∧
      (∀ i, p i ∈ K i) ∧ (∀ i, K i ⊆ O i) ∧ IsDiscreteFamily K ∧
      ∀ i m, m ≤ depth i → p i ∉ F m → Disjoint (K i) (F m) := by
  classical
  let Q (i : ι) (m : ℕ) : Set X := if p i ∈ F m then univ else (F m)ᶜ
  let V (i : ι) := O i ∩ ⋂ m ∈ Finset.range (depth i + 1), Q i m
  have hVo i : IsOpen (V i) := by
    refine (hOo i).inter (isOpen_biInter_finset fun m _ ↦ ?_)
    dsimp [Q]
    split_ifs
    · exact isOpen_univ
    · exact (hFc m).isOpen_compl
  have hpV i : p i ∈ V i := by
    refine ⟨hpO i, mem_iInter₂.2 fun m _ ↦ ?_⟩
    dsimp [Q]
    split_ifs with h
    · trivial
    · exact h
  obtain ⟨K, hKc, hKo, hpK, hKV, hK⟩ :=
    discrete_compact_isClopen_expansion p hp V hVo hpV
  refine ⟨K, hKc, hKo, hpK, fun i ↦ (hKV i).trans inter_subset_left, hK, ?_⟩
  intro i m hm hpF
  rw [disjoint_left]
  intro x hxK hxF
  have hxQ := mem_iInter₂.1 (hKV i hxK).2 m (Finset.mem_range.2 (Nat.lt_succ_of_le hm))
  have hnot : x ∉ F m := by simpa [Q, hpF] using hxQ
  exact hnot hxF

end TopologyByExample

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.DispersionHomeoFixed
section _Consolidated_008

/-!
# Dispersion points are fixed in T₁ spaces

The component-complement argument for uniqueness also appears in the project's notes
on dispersion sets. Removing any point other than the dispersion point leaves a
preconnected space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set

namespace TopologyByExample

/-- Every homeomorphism fixes the dispersion point of a T₁ space. -/
theorem fixes_dispersion_point {X : Type*} [TopologicalSpace X] [T1Space X] [PreconnectedSpace X]
    {p : X} (hp : IsTotallyDisconnected ({p}ᶜ : Set X)) (e : X ≃ₜ X) : e p = p := by
  by_contra h
  have hn : Nontrivial X := ⟨e p, p, h⟩
  have hi : Infinite X := infinite_of_t1_nontrivial_preconnected
  have hs := hp _ (connectedComponentIn_subset ({p}ᶜ : Set X) (e p))
    isPreconnected_connectedComponentIn
  have hc := isPreconnected_compl_connectedComponentIn_compl isPreconnected_singleton
    (show e p ∉ ({p} : Set X) from h)
  rw [hs.eq_singleton_of_mem (mem_connectedComponentIn h)] at hc
  have he : e '' ({p}ᶜ : Set X) = {e p}ᶜ := by
    rw [Set.image_compl_eq e.bijective, image_singleton]
  have ht := e.isEmbedding.isTotallyDisconnected_image.mpr hp
  rw [he] at ht
  exact (finite_singleton (e p)).infinite_compl.not_finite (ht _ subset_rfl hc).finite

/-- A T₁ space with a dispersion point has the homeomorphism fixed-point property. -/
theorem hasDispersionPoint_hfpp {X : Type*} [TopologicalSpace X] [T1Space X]
    [h : HasDispersionPoint X] : HomeomorphismFixedPointProperty X := by
  obtain ⟨p, hp⟩ := h.exists_point
  exact ⟨fun e ↦ ⟨p, fixes_dispersion_point hp e⟩⟩

end TopologyByExample

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.FiniteOrbitsRank
section _Consolidated_009

/-!
# Scattered spaces with finitely many orbits

Each nonempty derivative of a scattered space loses at least one orbit at the
next step. The successive differences are discrete in their subspace topologies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

private theorem map_derivative (f : X ≃ₜ X) (n : ℕ) :
    MapsTo f (cbDerivedSetIter n univ) (cbDerivedSetIter n univ) := by
  induction n with
  | zero => exact fun _ _ ↦ trivial
  | succ n ih =>
    intro x hx
    rw [cbDerivedSetIter] at hx ⊢
    refine ⟨ih hx.1,?_⟩
    have hh : MapsTo f (cbDerivedSetIter n univ \ {x}) (cbDerivedSetIter n univ \ {f x}) :=
      fun y hy ↦ ⟨ih hy.1,fun he ↦ hy.2 (f.injective he)⟩
    exact hh.closure f.continuous hx.2

/-- The number of orbits bounds the first empty derivative. -/
theorem cbDerivedSetIter_card_orbits_eq_empty [ScatteredSpace X] [FinitelyManyOrbitsSpace X] :
    cbDerivedSetIter (Nat.card (Quotient (homeoOrbitSetoid X))) (univ : Set X) = ∅ := by
  have := FinitelyManyOrbitsSpace.out (X := X)
  let q := Quotient.mk (homeoOrbitSetoid X)
  let D := fun n ↦ cbDerivedSetIter n (univ : Set X)
  have hl (n : ℕ) (hn : (D n).Nonempty) : q '' D (n + 1) ⊂ q '' D n := by
    have he : D (n + 1) = cbDerivedSet (D n) := by simp [D,cbDerivedSetIter]
    have hs : D (n + 1) ⊆ D n := by rw [he]; exact fun _ hx ↦ hx.1
    obtain ⟨x,hx,U,hu,hsub⟩ := ScatteredSpace.exists_isolated hn
    refine ⟨image_mono hs,fun h ↦ ?_⟩
    obtain ⟨y,hy,hq⟩ := h (mem_image_of_mem q hx)
    obtain ⟨f,hf⟩ := Quotient.exact hq
    have hm : x ∈ D (n + 1) := hf ▸ map_derivative f (n + 1) hy
    rw [he] at hm
    obtain ⟨z,hz,hz',hne⟩ := mem_closure_iff_nhds.mp hm.2 U hu
    exact hne (hsub ⟨hz,hz'⟩)
  have hb (n : ℕ) (hn : (D n).Nonempty) :
      n + (q '' D n).ncard ≤ Nat.card (Quotient (homeoOrbitSetoid X)) := by
    induction n with
    | zero =>
      rw [zero_add,← ncard_univ]
      exact ncard_le_ncard (subset_univ _)
    | succ n ih =>
      have hn' : (D n).Nonempty := by
        obtain ⟨x,hx⟩ := hn
        simp only [D,cbDerivedSetIter] at hx
        exact ⟨x,hx.1⟩
      have := ncard_lt_ncard (hl n hn') (toFinite _)
      have := ih hn'
      omega
  by_contra h
  have hn := ne_empty_iff_nonempty.mp h
  have hle := hb _ hn
  have hp := (ncard_pos (toFinite _)).mpr (hn.image q)
  unfold D at hle
  omega

/-- Scattered spaces with finitely many homeomorphism orbits have finite rank. -/
theorem finiteCantorBendixsonRankSpace_of_scattered_finitelyManyOrbits
    [ScatteredSpace X] [FinitelyManyOrbitsSpace X] : FiniteCantorBendixsonRankSpace X :=
  ⟨_,cbDerivedSetIter_card_orbits_eq_empty⟩

/-- The points removed by a single derivative form a discrete subspace. -/
theorem isDiscrete_sdiff_cbDerivedSet (S : Set X) : IsDiscrete (S \ cbDerivedSet S) := by
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦ ?_
  let U := (closure (S \ {x}))ᶜ
  have hU : IsOpen U := isClosed_closure.isOpen_compl
  have hxu : x ∈ U := fun h ↦ hx.2 ⟨hx.1,h⟩
  refine ⟨U,hU,Subset.antisymm (fun y hy ↦ ?_) (singleton_subset_iff.mpr ⟨hxu,hx⟩)⟩
  exact by_contra fun h ↦ hy.1 (subset_closure ⟨hy.2.1,h⟩)

/-- Finite Cantor–Bendixson rank implies countable dimension without separation axioms. -/
theorem countableDimensionalSpace_of_finiteCantorBendixsonRank
    [FiniteCantorBendixsonRankSpace X] : CountableDimensionalSpace X := by
  let D := fun n ↦ cbDerivedSetIter n (univ : Set X)
  refine ⟨fun n ↦ D n \ cbDerivedSet (D n),eq_univ_of_forall fun x ↦ ?_,fun n ↦ ?_⟩
  · obtain ⟨n,hn⟩ := FiniteCantorBendixsonRankSpace.exists_cbDerivedSetIter_eq_empty (X := X)
    by_contra hx
    have hm (k : ℕ) : x ∈ D k := by
      induction k with
      | zero => exact mem_univ x
      | succ k ih =>
        change x ∈ cbDerivedSet (D k)
        exact by_contra fun h ↦ hx (mem_iUnion.mpr ⟨k,ih,h⟩)
    exact (show x ∈ (∅ : Set X) from hn ▸ hm n).elim
  · have := isDiscrete_iff_discreteTopology.mp (isDiscrete_sdiff_cbDerivedSet (D n))
    infer_instance

end TopologyByExample

end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.FunctionHomeoFixed
section _Consolidated_010

/-!
# Fixed points of homeomorphisms on function spaces

Postcompose by a homeomorphism of the target and evaluate any fixed map at a given point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A fixed point of a diagonal homeomorphism gives a fixed point in any coordinate. -/
theorem power_hfpp_reflects {ι : Type*} [Nonempty ι] (h : HomeomorphismFixedPointProperty (ι → X)) :
    HomeomorphismFixedPointProperty X := by
  refine ⟨fun f ↦ ?_⟩
  obtain ⟨p, hp⟩ := h.out (Homeomorph.piCongrRight fun _ ↦ f)
  let i := Classical.arbitrary ι
  exact ⟨p i, congrFun hp i⟩

namespace PointwiseFunctionSpace

private def post (e : Y ≃ₜ Y) (f : PointwiseFunctionSpace X Y) : PointwiseFunctionSpace X Y :=
  ⟨e.toContinuousMap.comp f.toContinuousMap⟩

private theorem continuous_post (e : Y ≃ₜ Y) :
    Continuous (post (X := X) e) :=
  continuous_induced_rng.mpr (continuous_pi fun i ↦
    e.continuous.comp ((continuous_apply i).comp isEmbedding_toFun.continuous))

private theorem undo (e : Y ≃ₜ Y) (f : PointwiseFunctionSpace X Y) :
    post e.symm (post e f) = f :=
  isEmbedding_toFun.injective (funext fun i ↦ e.symm_apply_apply (f.toFun i))

/-- With a nonempty domain, the homeomorphism fixed-point property passes to the codomain. -/
theorem reflectHFPP [Nonempty X]
    (h : HomeomorphismFixedPointProperty (PointwiseFunctionSpace X Y)) :
    HomeomorphismFixedPointProperty Y := by
  refine ⟨fun e ↦ ?_⟩
  let g : PointwiseFunctionSpace X Y ≃ₜ PointwiseFunctionSpace X Y :=
    ⟨⟨post e, post e.symm, undo e, undo e.symm⟩, continuous_post e, continuous_post e.symm⟩
  obtain ⟨p, hp⟩ := h.out g
  let x := Classical.arbitrary X
  exact ⟨p.toFun x, congrArg (fun f : PointwiseFunctionSpace X Y ↦ f.toFun x) hp⟩

end PointwiseFunctionSpace

end TopologyByExample

end

end _Consolidated_010

-- Source: TopologyByExample.Theorems.HomeomorphismGroupExamples3
section _Consolidated_011

/-!
# Further failures of compact-open topological homeomorphism groups

This module provides reusable compact-open control lemmas for inversion and composition at the
identity, and proves that `WheelWithoutHub` does not have a compact-open topological homeomorphism
group (discontinuity of inversion at the identity via single-ray radial power homeomorphisms).

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open TopologyByExample.HomeoGroups

namespace TopologyByExample

/-! ### Compact-open control helpers at the identity -/

/-- If `Homeo(X)` is a compact-open topological group on a Hausdorff space `X`, then continuity of
inversion at the identity yields a compact control set `K` and an open neighbourhood `V` of any
given point `x` such that every autohomeomorphism fixing `K` outside `V` and preserving `V` on
`K ∩ V` has inverse mapping `K₀` into `U₀`. -/
theorem exists_compactOpenControl_of_compactOpenHomeoGroup_symm {X : Type*} [TopologicalSpace X]
    [T2Space X] [hco : CompactOpenHomeoGroup X] (x : X) {K₀ U₀ : Set X}
    (hK₀ : IsCompact K₀) (hU₀ : IsOpen U₀) (hsub : K₀ ⊆ U₀) :
    ∃ K V : Set X, IsCompact K ∧ IsOpen V ∧ x ∈ V ∧
      ∀ h : X ≃ₜ X, (∀ y ∈ K, h y = y ∨ y ∈ V ∧ h y ∈ V) → MapsTo h.symm K₀ U₀ := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  let W : Set (X ≃ₜ X) :=
    (fun h : X ≃ₜ X ↦ h.symm) ⁻¹'
      (Homeomorph.toContinuousMap ⁻¹' {f : C(X, X) | MapsTo f K₀ U₀})
  have hWo : IsOpen W :=
    ((ContinuousMap.isOpen_setOfPred_mapsTo hK₀ hU₀).preimage
      continuous_induced_dom).preimage hco.continuous_symm
  have hreflW : Homeomorph.refl X ∈ W := by
    intro y hy
    exact hsub hy
  rw [isOpen_induced_iff] at hWo
  obtain ⟨S, hSo, hSW⟩ := hWo
  have hreflS : (Homeomorph.refl X).toContinuousMap ∈ S := by
    rw [← hSW] at hreflW
    exact hreflW
  obtain ⟨K, V, hK, hV, hxV, hctrl⟩ := compactOpenControl x hSo hreflS
  refine ⟨K, V, hK, hV, hxV, fun h hh ↦ ?_⟩
  have hmem : h ∈ W := by
    rw [← hSW]
    exact hctrl h hh
  exact hmem

/-- If `Homeo(X)` is a compact-open topological group on a Hausdorff space `X`, then continuity of
composition at `(id, id)` yields a compact control set `K` and an open neighbourhood `V` of `x`
such that any two autohomeomorphisms controlled by `(K, V)` compose to keep `x` inside `U₀`. -/
theorem exists_compactOpenControl_of_compactOpenHomeoGroup_comp {X : Type*} [TopologicalSpace X]
    [T2Space X] [hco : CompactOpenHomeoGroup X] (x : X) {U₀ : Set X}
    (hU₀ : IsOpen U₀) (hxU₀ : x ∈ U₀) :
    ∃ K V : Set X, IsCompact K ∧ IsOpen V ∧ x ∈ V ∧
      ∀ h₁ h₂ : X ≃ₜ X,
        (∀ y ∈ K, h₁ y = y ∨ y ∈ V ∧ h₁ y ∈ V) →
        (∀ y ∈ K, h₂ y = y ∨ y ∈ V ∧ h₂ y ∈ V) →
        h₂ (h₁ x) ∈ U₀ := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  let W : Set ((X ≃ₜ X) × (X ≃ₜ X)) :=
    (fun p : (X ≃ₜ X) × (X ≃ₜ X) ↦ p.1.trans p.2) ⁻¹'
      (Homeomorph.toContinuousMap ⁻¹' {f : C(X, X) | MapsTo f {x} U₀})
  have hWo : IsOpen W :=
    ((ContinuousMap.isOpen_setOfPred_mapsTo isCompact_singleton hU₀).preimage
      continuous_induced_dom).preimage hco.continuous_comp
  have hreflW : (Homeomorph.refl X, Homeomorph.refl X) ∈ W := by
    intro y hy
    simpa [mem_singleton_iff.mp hy] using hxU₀
  obtain ⟨A, B, hAo, hBo, hA, hB, hAB⟩ := isOpen_prod_iff.mp hWo _ _ hreflW
  rw [isOpen_induced_iff] at hAo hBo
  obtain ⟨SA, hSAo, hSAW⟩ := hAo
  obtain ⟨SB, hSBo, hSBW⟩ := hBo
  have hreflA : (Homeomorph.refl X).toContinuousMap ∈ SA := by rw [← hSAW] at hA; exact hA
  have hreflB : (Homeomorph.refl X).toContinuousMap ∈ SB := by rw [← hSBW] at hB; exact hB
  obtain ⟨K₁, V₁, hK₁, hV₁, hxV₁, hctrl₁⟩ := compactOpenControl x hSAo hreflA
  obtain ⟨K₂, V₂, hK₂, hV₂, hxV₂, hctrl₂⟩ := compactOpenControl x hSBo hreflB
  refine ⟨K₁ ∪ K₂, V₁ ∩ V₂, hK₁.union hK₂, hV₁.inter hV₂, ⟨hxV₁, hxV₂⟩, fun h₁ h₂ hh₁ hh₂ ↦ ?_⟩
  have h₁A : h₁ ∈ A := by
    rw [← hSAW]
    exact hctrl₁ h₁ fun y hy ↦ (hh₁ y (.inl hy)).imp_right fun h ↦ ⟨h.1.1, h.2.1⟩
  have h₂B : h₂ ∈ B := by
    rw [← hSBW]
    exact hctrl₂ h₂ fun y hy ↦ (hh₂ y (.inr hy)).imp_right fun h ↦ ⟨h.1.2, h.2.2⟩
  have hmem : (h₁, h₂) ∈ W := hAB ⟨h₁A, h₂B⟩
  exact hmem (mem_singleton x)

/-! ### `WheelWithoutHub` does not have a compact-open topological homeomorphism group -/

namespace WheelWithoutHubHomeo

open WheelWithoutHub

private lemma norm_val_pos (z : WheelWithoutHub) : 0 < ‖val z‖ := z.property.1

private lemma norm_val_le_one (z : WheelWithoutHub) : ‖val z‖ ≤ 1 := z.property.2

private lemma mem_radialInterval_iff {u : ℂ} (hu : ‖u‖ = 1) {a b : ℝ} (ha : 0 ≤ a)
    {z : WheelWithoutHub} :
    z ∈ radialInterval u a b ↔ a < ‖val z‖ ∧ ‖val z‖ < b ∧ val z = ‖val z‖ • u := by
  constructor
  · rintro ⟨r, har, hrb, hval⟩
    have hrpos : 0 < r := lt_of_le_of_lt ha har
    have hnorm : ‖val z‖ = r := by
      rw [hval, Complex.real_smul, norm_mul, Complex.norm_real, Real.norm_of_nonneg hrpos.le,
        hu, mul_one]
    exact ⟨hnorm ▸ har, hnorm ▸ hrb, hnorm ▸ hval⟩
  · rintro ⟨ha', hb', hval⟩
    exact ⟨‖val z‖, ha', hb', hval⟩

private lemma radialInterval_disjoint_of_ne {u w : ℂ} (hu : ‖u‖ = 1) (hw : ‖w‖ = 1)
    (hne : u ≠ w) {a b c d : ℝ} (ha : 0 ≤ a) (hc : 0 ≤ c) :
    Disjoint (radialInterval u a b) (radialInterval w c d) := by
  rw [Set.disjoint_left]
  intro z hzu hzw
  have h1 := ((mem_radialInterval_iff hu ha).mp hzu).2.2
  have h2 := ((mem_radialInterval_iff hw hc).mp hzw).2.2
  have hpos : (‖val z‖ : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr (norm_val_pos z).ne'
  rw [Complex.real_smul] at h1 h2
  exact hne (mul_left_cancel₀ hpos (h1.symm.trans h2))

private lemma exists_ball_subset_of_isOpen_norm_eq_one {V : Set WheelWithoutHub} (hVo : IsOpen V)
    {z : WheelWithoutHub} (hzV : z ∈ V) (hz1 : ‖val z‖ = 1) :
    ∃ ε > 0, val ⁻¹' Metric.ball (val z) ε ⊆ V := by
  have hgen : GenerateOpen
      ({U | ∃ W : Set ℂ, IsOpen W ∧ U = val ⁻¹' W} ∪
        {U | ∃ u : ℂ, ∃ a b : ℝ, ‖u‖ = 1 ∧ 0 ≤ a ∧ b ≤ 1 ∧ U = radialInterval u a b}) V := hVo
  clear hVo
  revert hzV
  induction hgen with
  | basic s hs =>
    intro hzV
    rcases hs with ⟨W, hWo, rfl⟩ | ⟨u, a, b, hu, ha, hb, rfl⟩
    · obtain ⟨ε, hε, hsub⟩ := Metric.isOpen_iff.mp hWo (val z) hzV
      exact ⟨ε, hε, fun y hy ↦ hsub hy⟩
    · exfalso
      have hlt := ((mem_radialInterval_iff hu ha).mp hzV).2.1
      linarith
  | univ => intro _; exact ⟨1, zero_lt_one, fun _ _ ↦ trivial⟩
  | inter s t _ _ ihs iht =>
    intro hzV
    obtain ⟨ε₁, hε₁, hs₁⟩ := ihs hzV.1
    obtain ⟨ε₂, hε₂, hs₂⟩ := iht hzV.2
    exact ⟨min ε₁ ε₂, lt_min hε₁ hε₂, fun y hy ↦
      ⟨hs₁ (Metric.ball_subset_ball (min_le_left _ _) hy),
       hs₂ (Metric.ball_subset_ball (min_le_right _ _) hy)⟩⟩
  | sUnion T _ ih =>
    intro hzV
    obtain ⟨s, hsT, hzs⟩ := mem_sUnion.mp hzV
    obtain ⟨ε, hε, hsub⟩ := ih s hsT hzs
    exact ⟨ε, hε, fun y hy ↦ mem_sUnion_of_mem (hsub hy) hsT⟩

private lemma tendsto_of_norm_eq_one {p : ℕ → WheelWithoutHub} {z : WheelWithoutHub}
    (hz1 : ‖val z‖ = 1) (ht : Tendsto (fun n ↦ val (p n)) atTop (𝓝 (val z))) :
    Tendsto p atTop (𝓝 z) := by
  rw [tendsto_nhds]
  intro V hVo hzV
  obtain ⟨ε, hε, hsub⟩ := exists_ball_subset_of_isOpen_norm_eq_one hVo hzV hz1
  filter_upwards [ht (Metric.ball_mem_nhds (val z) hε)] with n hn
  exact hsub hn

/-- Apply `r ↦ r ^ α` on the single open ray `radialInterval w 0 1`, fixing all other points. -/
private noncomputable def rayPowerFun (w : ℂ) (hw : ‖w‖ = 1) (α : ℝ) (hα : 0 < α)
    (z : WheelWithoutHub) : WheelWithoutHub := by
  classical
  exact if hz : z ∈ radialInterval w 0 1 then
    ⟨(‖val z‖ ^ α) • w, by
      have hpos : 0 < ‖val z‖ := norm_val_pos z
      have hlt : ‖val z‖ < 1 := ((mem_radialInterval_iff hw le_rfl).mp hz).2.1
      have hpow_pos : 0 < ‖val z‖ ^ α := Real.rpow_pos_of_pos hpos α
      have hpow_lt : ‖val z‖ ^ α < 1 := Real.rpow_lt_one hpos.le hlt hα
      rw [Complex.real_smul, norm_mul, Complex.norm_real, Real.norm_of_nonneg hpow_pos.le,
        hw, mul_one]
      exact ⟨hpow_pos, hpow_lt.le⟩⟩
  else z

private lemma rayPowerFun_of_mem {w : ℂ} (hw : ‖w‖ = 1) {α : ℝ} (hα : 0 < α)
    {z : WheelWithoutHub} (hz : z ∈ radialInterval w 0 1) :
    val (rayPowerFun w hw α hα z) = (‖val z‖ ^ α) • w := by
  classical
  simp [rayPowerFun, hz, val]

private lemma rayPowerFun_of_notMem {w : ℂ} (hw : ‖w‖ = 1) {α : ℝ} (hα : 0 < α)
    {z : WheelWithoutHub} (hz : z ∉ radialInterval w 0 1) :
    rayPowerFun w hw α hα z = z := by
  classical
  simp [rayPowerFun, hz]

private lemma rayPowerFun_mem_radialInterval {w : ℂ} (hw : ‖w‖ = 1) {α : ℝ} (hα : 0 < α)
    {z : WheelWithoutHub} :
    rayPowerFun w hw α hα z ∈ radialInterval w 0 1 ↔ z ∈ radialInterval w 0 1 := by
  by_cases hz : z ∈ radialInterval w 0 1
  · simp only [hz, iff_true]
    have hpos : 0 < ‖val z‖ := norm_val_pos z
    have hlt : ‖val z‖ < 1 := ((mem_radialInterval_iff hw le_rfl).mp hz).2.1
    exact ⟨‖val z‖ ^ α, Real.rpow_pos_of_pos hpos α, Real.rpow_lt_one hpos.le hlt hα,
      rayPowerFun_of_mem hw hα hz⟩
  · simp [rayPowerFun_of_notMem hw hα hz, hz]

private lemma rayPowerFun_comp {w : ℂ} (hw : ‖w‖ = 1) {α : ℝ} (hα : 0 < α)
    (z : WheelWithoutHub) :
    rayPowerFun w hw α⁻¹ (inv_pos.mpr hα) (rayPowerFun w hw α hα z) = z := by
  by_cases hz : z ∈ radialInterval w 0 1
  · have hz' : rayPowerFun w hw α hα z ∈ radialInterval w 0 1 :=
      (rayPowerFun_mem_radialInterval hw hα).mpr hz
    apply val_injective
    rw [rayPowerFun_of_mem hw (inv_pos.mpr hα) hz', rayPowerFun_of_mem hw hα hz]
    have hpos : 0 < ‖val z‖ := norm_val_pos z
    have hpow_pos : 0 < ‖val z‖ ^ α := Real.rpow_pos_of_pos hpos α
    have hnorm : ‖(‖val z‖ ^ α) • w‖ = ‖val z‖ ^ α := by
      rw [Complex.real_smul, norm_mul, Complex.norm_real, Real.norm_of_nonneg hpow_pos.le,
        hw, mul_one]
    rw [hnorm, ← Real.rpow_mul hpos.le, mul_inv_cancel₀ hα.ne', Real.rpow_one]
    exact ((mem_radialInterval_iff hw le_rfl).mp hz).2.2.symm
  · have hz' : rayPowerFun w hw α hα z ∉ radialInterval w 0 1 := by
      rwa [rayPowerFun_mem_radialInterval hw hα]
    rw [rayPowerFun_of_notMem hw (inv_pos.mpr hα) hz', rayPowerFun_of_notMem hw hα hz]

private lemma continuous_val_rayPowerFun {w : ℂ} (hw : ‖w‖ = 1) {α : ℝ} (hα : 0 < α) :
    Continuous (fun z ↦ val (rayPowerFun w hw α hα z)) := by
  rw [continuous_iff_continuousAt]
  intro z
  by_cases hz : z ∈ radialInterval w 0 1
  · have heq : (fun y ↦ val (rayPowerFun w hw α hα y)) =ᶠ[𝓝 z]
        (fun y ↦ (‖val y‖ ^ α) • w) := by
      filter_upwards [(isOpen_radialInterval hw le_rfl le_rfl).mem_nhds hz] with y hy
      exact rayPowerFun_of_mem hw hα hy
    refine ContinuousAt.congr ?_ heq.symm
    have hcont : ContinuousAt (fun y : WheelWithoutHub ↦ ‖val y‖ ^ α) z :=
      ContinuousAt.comp (f := fun y : WheelWithoutHub ↦ ‖val y‖)
        (Real.continuousAt_rpow_const (‖val z‖) α (Or.inl (norm_val_pos z).ne'))
        (continuous_norm.comp continuous_val).continuousAt
    exact hcont.smul continuousAt_const
  · by_cases hlt : ‖val z‖ < 1
    · let u : ℂ := (‖val z‖⁻¹ : ℝ) • val z
      have hu : ‖u‖ = 1 := by
        simp [u, Complex.real_smul, Complex.norm_real, inv_mul_cancel₀ (norm_val_pos z).ne']
      have hzu : z ∈ radialInterval u 0 1 := by
        refine ⟨‖val z‖, norm_val_pos z, hlt, ?_⟩
        simp only [u, Complex.real_smul, ← mul_assoc, ← Complex.ofReal_mul,
          mul_inv_cancel₀ (norm_val_pos z).ne', Complex.ofReal_one, one_mul]
      have huw : u ≠ w := by
        intro heq
        exact hz (heq ▸ hzu)
      have heq : (fun y ↦ val (rayPowerFun w hw α hα y)) =ᶠ[𝓝 z] val := by
        filter_upwards [(isOpen_radialInterval hu le_rfl le_rfl).mem_nhds hzu] with y hy
        have hyw : y ∉ radialInterval w 0 1 :=
          Set.disjoint_left.mp (radialInterval_disjoint_of_ne hu hw huw le_rfl le_rfl) hy
        rw [rayPowerFun_of_notMem hw hα hyw]
      exact continuous_val.continuousAt.congr heq.symm
    · have hz1 : ‖val z‖ = 1 := le_antisymm (norm_val_le_one z) (not_lt.mp hlt)
      by_cases hzw : val z = w
      · rw [ContinuousAt, rayPowerFun_of_notMem hw hα hz, hzw, Metric.tendsto_nhds]
        intro δ hδ
        have hcont1 : ContinuousAt (fun r : ℝ ↦ r ^ α) 1 :=
          Real.continuousAt_rpow_const 1 α (Or.inl one_ne_zero)
        obtain ⟨η₀, hη₀, hη₀sub⟩ := Metric.continuousAt_iff.mp hcont1 δ hδ
        let η : ℝ := min (min η₀ (1 / 2)) δ
        have hη : 0 < η := lt_min (lt_min hη₀ (by norm_num)) hδ
        have hmem : val ⁻¹' Metric.ball w η ∈ 𝓝 z :=
          (isOpen_preimage_val Metric.isOpen_ball).mem_nhds (by simp [hzw, hη])
        filter_upwards [hmem] with y hy
        by_cases hyw : y ∈ radialInterval w 0 1
        · rw [rayPowerFun_of_mem hw hα hyw]
          have hdist : ‖val y - w‖ < η := by simpa [Metric.mem_ball, dist_eq_norm] using hy
          have hdiff : |‖val y‖ - 1| < η := by
            have h1 : |‖val y‖ - ‖w‖| ≤ ‖val y - w‖ := abs_norm_sub_norm_le (val y) w
            rw [hw] at h1
            exact lt_of_le_of_lt h1 hdist
          have hpow : |‖val y‖ ^ α - 1| < δ := by
            have h := hη₀sub (show dist ‖val y‖ 1 < η₀ by
              rw [Real.dist_eq]
              exact lt_of_lt_of_le hdiff ((min_le_left _ _).trans (min_le_left _ _)))
            simpa [Real.dist_eq, Real.one_rpow] using h
          have heq' : (‖val y‖ ^ α) • w - w = (‖val y‖ ^ α - 1) • w := by
            rw [sub_smul, one_smul]
          rw [dist_eq_norm, heq', Complex.real_smul, norm_mul, Complex.norm_real,
            Real.norm_eq_abs, hw, mul_one]
          exact hpow
        · rw [rayPowerFun_of_notMem hw hα hyw]
          exact lt_of_lt_of_le (Metric.mem_ball.mp hy) (min_le_right _ _)
      · -- `‖val z‖ = 1` and `val z ≠ w`: `val z` stays away from the closed segment `[0, 1] • w`.
        let seg : Set ℂ := (fun r : ℝ ↦ r • w) '' Icc (0 : ℝ) 1
        have hseg_closed : IsClosed seg :=
          (isCompact_Icc.image
            (continuous_id.smul continuous_const : Continuous fun r : ℝ ↦ r • w)).isClosed
        have hz_not_seg : val z ∉ seg := by
          rintro ⟨r, hr, hval⟩
          dsimp only at hval
          have hnorm : ‖r • w‖ = r := by
            rw [Complex.real_smul, norm_mul, Complex.norm_real, Real.norm_of_nonneg hr.1,
              hw, mul_one]
          have hr1 : r = 1 := by rw [← hnorm, hval, hz1]
          rw [hr1, one_smul] at hval
          exact hzw hval.symm
        have heq : (fun y ↦ val (rayPowerFun w hw α hα y)) =ᶠ[𝓝 z] val := by
          filter_upwards [(isOpen_preimage_val hseg_closed.isOpen_compl).mem_nhds hz_not_seg]
            with y hy
          have hyw : y ∉ radialInterval w 0 1 := by
            intro hyw
            obtain ⟨r, hr0, hr1, hval⟩ := hyw
            exact hy ⟨r, ⟨hr0.le, hr1.le⟩, hval.symm⟩
          rw [rayPowerFun_of_notMem hw hα hyw]
        exact continuous_val.continuousAt.congr heq.symm

private lemma continuous_rayPowerFun {w : ℂ} (hw : ‖w‖ = 1) {α : ℝ} (hα : 0 < α) :
    Continuous (rayPowerFun w hw α hα) := by
  rw [continuous_generateFrom_iff]
  rintro U (⟨W, hWo, rfl⟩ | ⟨u, a, b, hu, ha, hb, rfl⟩)
  · exact hWo.preimage (continuous_val_rayPowerFun hw hα)
  · by_cases hb0 : b ≤ 0
    · have hempty : radialInterval u a b = ∅ := by
        ext z
        simp only [mem_empty_iff_false, iff_false]
        rintro ⟨r, har, hrb, _⟩
        linarith
      rw [hempty, preimage_empty]
      exact isOpen_empty
    · push Not at hb0
      by_cases huw : u = w
      · subst huw
        have hpre : rayPowerFun u hu α hα ⁻¹' radialInterval u a b =
            radialInterval u (a ^ α⁻¹) (b ^ α⁻¹) := by
          ext z
          simp only [mem_preimage]
          by_cases hz : z ∈ radialInterval u 0 1
          · rw [mem_radialInterval_iff hu ha, rayPowerFun_of_mem hu hα hz]
            have hpos : 0 < ‖val z‖ := norm_val_pos z
            have hpow_pos : 0 < ‖val z‖ ^ α := Real.rpow_pos_of_pos hpos α
            have hnorm : ‖(‖val z‖ ^ α) • u‖ = ‖val z‖ ^ α := by
              rw [Complex.real_smul, norm_mul, Complex.norm_real, Real.norm_of_nonneg hpow_pos.le,
                hu, mul_one]
            rw [hnorm, mem_radialInterval_iff hu (Real.rpow_nonneg ha _)]
            have hzval := ((mem_radialInterval_iff hu le_rfl).mp hz).2.2
            have h1 : a < ‖val z‖ ^ α ↔ a ^ α⁻¹ < ‖val z‖ := by
              by_cases ha0 : a = 0
              · subst ha0
                simp [Real.zero_rpow (inv_pos.mpr hα).ne', hpow_pos, hpos]
              · have hapos : 0 < a := lt_of_le_of_ne ha (Ne.symm ha0)
                constructor
                · intro h
                  have := Real.rpow_lt_rpow hapos.le h (inv_pos.mpr hα)
                  rwa [← Real.rpow_mul hpos.le, mul_inv_cancel₀ hα.ne', Real.rpow_one] at this
                · intro h
                  have := Real.rpow_lt_rpow (Real.rpow_nonneg hapos.le _) h hα
                  rwa [← Real.rpow_mul hapos.le, inv_mul_cancel₀ hα.ne', Real.rpow_one] at this
            have h2 : ‖val z‖ ^ α < b ↔ ‖val z‖ < b ^ α⁻¹ := by
              constructor
              · intro h
                have := Real.rpow_lt_rpow hpow_pos.le h (inv_pos.mpr hα)
                rwa [← Real.rpow_mul hpos.le, mul_inv_cancel₀ hα.ne', Real.rpow_one] at this
              · intro h
                have := Real.rpow_lt_rpow hpos.le h hα
                rwa [← Real.rpow_mul hb0.le, inv_mul_cancel₀ hα.ne', Real.rpow_one] at this
            exact ⟨fun ⟨h', h'', _⟩ ↦ ⟨h1.mp h', h2.mp h'', hzval⟩,
              fun ⟨h', h'', _⟩ ↦ ⟨h1.mpr h', h2.mpr h'', rfl⟩⟩
          · rw [rayPowerFun_of_notMem hu hα hz]
            have hnot1 : z ∉ radialInterval u a b := fun h ↦
              hz ⟨‖val z‖, norm_val_pos z,
                lt_of_lt_of_le ((mem_radialInterval_iff hu ha).mp h).2.1 hb,
                ((mem_radialInterval_iff hu ha).mp h).2.2⟩
            have hnot2 : z ∉ radialInterval u (a ^ α⁻¹) (b ^ α⁻¹) := fun h ↦
              hz ⟨‖val z‖, norm_val_pos z,
                lt_of_lt_of_le ((mem_radialInterval_iff hu (Real.rpow_nonneg ha _)).mp h).2.1
                  (Real.rpow_le_one hb0.le hb (inv_pos.mpr hα).le),
                ((mem_radialInterval_iff hu (Real.rpow_nonneg ha _)).mp h).2.2⟩
            exact iff_of_false hnot1 hnot2
        rw [hpre]
        exact isOpen_radialInterval hu (Real.rpow_nonneg ha _)
          (Real.rpow_le_one hb0.le hb (inv_pos.mpr hα).le)
      · have hpre : rayPowerFun w hw α hα ⁻¹' radialInterval u a b = radialInterval u a b := by
          ext z
          simp only [mem_preimage]
          by_cases hz : z ∈ radialInterval w 0 1
          · have hz' : rayPowerFun w hw α hα z ∈ radialInterval w 0 1 :=
              (rayPowerFun_mem_radialInterval hw hα).mpr hz
            have hdisj := radialInterval_disjoint_of_ne (b := b) (d := 1) hu hw huw ha le_rfl
            exact iff_of_false (Set.disjoint_right.mp hdisj hz') (Set.disjoint_right.mp hdisj hz)
          · rw [rayPowerFun_of_notMem hw hα hz]
        rw [hpre]
        exact isOpen_radialInterval hu ha hb

private noncomputable def rayPowerHomeo (w : ℂ) (hw : ‖w‖ = 1) (α : ℝ) (hα : 0 < α) :
    WheelWithoutHub ≃ₜ WheelWithoutHub where
  toFun := rayPowerFun w hw α hα
  invFun := rayPowerFun w hw α⁻¹ (inv_pos.mpr hα)
  left_inv := rayPowerFun_comp hw hα
  right_inv z := by
    have h := rayPowerFun_comp hw (inv_pos.mpr hα) z
    simpa [inv_inv] using h
  continuous_toFun := continuous_rayPowerFun hw hα
  continuous_invFun := continuous_rayPowerFun hw (inv_pos.mpr hα)

end WheelWithoutHubHomeo

open WheelWithoutHub WheelWithoutHubHomeo in
/-- `WheelWithoutHub` does not have a compact-open topological homeomorphism group: inversion is
discontinuous at the identity because single-ray radial power homeomorphisms can stay arbitrarily
close to the identity on any compact set while pulling a convergent sequence near `1` down to
radius `1 / 4`. -/
theorem wheelWithoutHub_not_compactOpenHomeoGroup : ¬CompactOpenHomeoGroup WheelWithoutHub := by
  intro hco
  let x₁ : WheelWithoutHub := ⟨1, by norm_num⟩
  have hx₁_norm : ‖val x₁‖ = 1 := by simp [x₁, val]
  let θ : ℕ → ℝ := fun n ↦ 1 / ((n : ℝ) + 3)
  let u : ℕ → ℂ := fun n ↦ Complex.exp ((θ n : ℂ) * Complex.I)
  have hu_norm : ∀ n, ‖u n‖ = 1 := fun n ↦ by
    simp [u]
  have hu_inj : Function.Injective u := by
    intro m n hmn
    have hre : Real.cos (θ m) = Real.cos (θ n) := by
      have h := congrArg Complex.re hmn
      simpa [u, Complex.exp_ofReal_mul_I_re] using h
    have hθm : θ m ∈ Icc (0 : ℝ) Real.pi := by
      refine ⟨by positivity, ?_⟩
      have h1 : θ m ≤ 1 / 3 := by
        dsimp [θ]
        exact one_div_le_one_div_of_le (by norm_num) (by linarith [Nat.cast_nonneg (α := ℝ) m])
      linarith [Real.two_le_pi]
    have hθn : θ n ∈ Icc (0 : ℝ) Real.pi := by
      refine ⟨by positivity, ?_⟩
      have h1 : θ n ≤ 1 / 3 := by
        dsimp [θ]
        exact one_div_le_one_div_of_le (by norm_num) (by linarith [Nat.cast_nonneg (α := ℝ) n])
      linarith [Real.two_le_pi]
    have hθeq : θ m = θ n := Real.injOn_cos hθm hθn hre
    dsimp [θ] at hθeq
    have hcast : (m : ℝ) = (n : ℝ) := by
      have h1 : (m : ℝ) + 3 = (n : ℝ) + 3 := inv_injective (by simpa [one_div] using hθeq)
      linarith
    exact Nat.cast_injective hcast
  let r : ℕ → ℝ := fun n ↦ 1 - θ n
  have hr_bounds : ∀ n, 2 / 3 ≤ r n ∧ r n < 1 := fun n ↦ by
    have hpos : 0 < θ n := by dsimp [θ]; positivity
    have hle : θ n ≤ 1 / 3 := by
      dsimp [θ]
      exact one_div_le_one_div_of_le (by norm_num) (by linarith [Nat.cast_nonneg (α := ℝ) n])
    exact ⟨by dsimp [r]; linarith, by dsimp [r]; linarith⟩
  let p : ℕ → WheelWithoutHub := fun n ↦ ⟨(r n) • u n, by
    have hpos : 0 < r n := lt_of_lt_of_le (by norm_num) (hr_bounds n).1
    rw [Complex.real_smul, norm_mul, Complex.norm_real, Real.norm_of_nonneg hpos.le,
      hu_norm n, mul_one]
    exact ⟨hpos, (hr_bounds n).2.le⟩⟩
  have hθ_tendsto : Tendsto θ atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop (tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds)
  have hu_tendsto : Tendsto u atTop (𝓝 1) := by
    have h1 : Tendsto (fun n ↦ (θ n : ℂ) * Complex.I) atTop (𝓝 0) := by
      simpa using (Complex.continuous_ofReal.continuousAt.tendsto.comp hθ_tendsto).mul
        tendsto_const_nhds
    have h2 : Tendsto (fun n ↦ Complex.exp ((θ n : ℂ) * Complex.I)) atTop (𝓝 (Complex.exp 0)) :=
      Complex.continuous_exp.continuousAt.tendsto.comp h1
    simpa [u] using h2
  have hp_tendsto : Tendsto p atTop (𝓝 x₁) := by
    refine tendsto_of_norm_eq_one hx₁_norm ?_
    have hr_t : Tendsto r atTop (𝓝 1) := by
      simpa [r] using tendsto_const_nhds.sub hθ_tendsto
    have hmul := hr_t.smul hu_tendsto
    simpa [p, val, x₁, one_smul] using hmul
  let K₀ : Set WheelWithoutHub := insert x₁ (range p)
  have hK₀ : IsCompact K₀ := hp_tendsto.isCompact_insert_range
  let U₀ : Set WheelWithoutHub := val ⁻¹' {z : ℂ | 1 / 2 < ‖z‖}
  have hU₀ : IsOpen U₀ := isOpen_preimage_val (isOpen_lt continuous_const continuous_norm)
  have hK₀U₀ : K₀ ⊆ U₀ := by
    rintro z (rfl | ⟨n, rfl⟩)
    · change (1 / 2 : ℝ) < ‖val x₁‖
      rw [hx₁_norm]; norm_num
    · change (1 / 2 : ℝ) < ‖(r n) • u n‖
      have hpos : 0 < r n := lt_of_lt_of_le (by norm_num) (hr_bounds n).1
      rw [Complex.real_smul, norm_mul, Complex.norm_real, Real.norm_of_nonneg hpos.le,
        hu_norm n, mul_one]
      linarith [(hr_bounds n).1]
  obtain ⟨K, V, hK, hV, hx₁V, hctrl⟩ :=
    exists_compactOpenControl_of_compactOpenHomeoGroup_symm x₁ hK₀ hU₀ hK₀U₀
  obtain ⟨ε₀, hε₀, hball⟩ := exists_ball_subset_of_isOpen_norm_eq_one hV hx₁V hx₁_norm
  let ε : ℝ := min ε₀ (1 / 2)
  have hε : 0 < ε := lt_min hε₀ (by norm_num)
  let K' : Set WheelWithoutHub := K ∩ val ⁻¹' {z : ℂ | ‖z‖ ≤ 1 - ε / 4}
  have hK' : IsCompact K' :=
    hK.inter_right ((isClosed_le continuous_norm continuous_const).preimage continuous_val)
  -- Cover `K'` by open rays `radialInterval w 0 1` for unit vectors `w`.
  let S_unit : Set ℂ := {w : ℂ | ‖w‖ = 1}
  have hcov : K' ⊆ ⋃ w ∈ S_unit, radialInterval w 0 1 := by
    intro z hz
    have hpos : 0 < ‖val z‖ := norm_val_pos z
    have hlt : ‖val z‖ < 1 := by
      have hle : ‖val z‖ ≤ 1 - ε / 4 := hz.2
      linarith
    let w : ℂ := (‖val z‖⁻¹ : ℝ) • val z
    have hw : ‖w‖ = 1 := by
      simp [w, Complex.real_smul, Complex.norm_real, inv_mul_cancel₀ hpos.ne']
    refine mem_iUnion₂.mpr ⟨w, hw, ‖val z‖, hpos, hlt, ?_⟩
    simp only [w, Complex.real_smul, ← mul_assoc, ← Complex.ofReal_mul,
      mul_inv_cancel₀ hpos.ne', Complex.ofReal_one, one_mul]
  obtain ⟨F, hFsub, hFfin, hFcov⟩ := hK'.elim_finite_subcover_image
    (fun w hw ↦ isOpen_radialInterval hw le_rfl le_rfl) hcov
  -- Since `u` is injective and `u n → 1`, `θ n → 0`, pick `n` avoiding `F` and close to `1`.
  have hev_avoid : ∀ᶠ n in atTop, u n ∉ F := by
    have hfin : (u ⁻¹' F).Finite := hFfin.preimage hu_inj.injOn
    obtain ⟨N, hN⟩ := hfin.bddAbove.imp fun N hN ↦ fun n hn hmem ↦
      not_lt_of_ge (hN hmem) hn
    exact Filter.eventually_atTop.mpr ⟨N + 1, fun n hn ↦ hN n (by omega)⟩
  have hev_u : ∀ᶠ n in atTop, ‖u n - 1‖ < ε / 4 := by
    filter_upwards [hu_tendsto (Metric.ball_mem_nhds 1 (by positivity : 0 < ε / 4))] with n hn
    simpa [Metric.mem_ball, dist_eq_norm] using hn
  have hev_θ : ∀ᶠ n in atTop, θ n < ε / 4 :=
    hθ_tendsto (Iio_mem_nhds (by positivity : 0 < ε / 4))
  obtain ⟨n, hnF, hnu, hnθ⟩ := (hev_avoid.and (hev_u.and hev_θ)).exists
  -- On ray `u n`, every point of `K` has norm `> 1 - ε / 4`.
  have hK_ray : ∀ y ∈ K, y ∈ radialInterval (u n) 0 1 → 1 - ε / 4 < ‖val y‖ := by
    intro y hyK hyray
    by_contra hle
    push Not at hle
    have hyK' : y ∈ K' := ⟨hyK, hle⟩
    obtain ⟨w, hwF, hyw⟩ := mem_iUnion₂.mp (hFcov hyK')
    have hw : ‖w‖ = 1 := hFsub hwF
    have hne : u n ≠ w := fun h ↦ hnF (h ▸ hwF)
    exact Set.disjoint_left.mp (radialInterval_disjoint_of_ne (hu_norm n) hw hne le_rfl le_rfl)
      hyray hyw
  -- Choose `α ∈ (0, 1)` so that `(1 / 4) ^ α = r n`.
  have hrn_pos : 0 < r n := lt_of_lt_of_le (by norm_num) (hr_bounds n).1
  have hrn_lt1 : r n < 1 := (hr_bounds n).2
  have hlog_rn_neg : Real.log (r n) < 0 := Real.log_neg hrn_pos hrn_lt1
  have hlog_q_neg : Real.log (1 / 4 : ℝ) < 0 := Real.log_neg (by norm_num) (by norm_num)
  have hlog_lt : Real.log (1 / 4 : ℝ) < Real.log (r n) :=
    Real.log_lt_log (by norm_num) (by linarith [(hr_bounds n).1])
  let α : ℝ := Real.log (r n) / Real.log (1 / 4 : ℝ)
  have hα_pos : 0 < α := div_pos_of_neg_of_neg hlog_rn_neg hlog_q_neg
  have hα_lt1 : α < 1 := (div_lt_one_of_neg hlog_q_neg).mpr hlog_lt
  let h : WheelWithoutHub ≃ₜ WheelWithoutHub := rayPowerHomeo (u n) (hu_norm n) α hα_pos
  have hmaps : MapsTo h.symm K₀ U₀ := by
    refine hctrl h fun y hyK ↦ ?_
    by_cases hyray : y ∈ radialInterval (u n) 0 1
    · right
      have hy_gt : 1 - ε / 4 < ‖val y‖ := hK_ray y hyK hyray
      have hy_lt1 : ‖val y‖ < 1 := ((mem_radialInterval_iff (hu_norm n) le_rfl).mp hyray).2.1
      have hy_val : val y = ‖val y‖ • u n :=
        ((mem_radialInterval_iff (hu_norm n) le_rfl).mp hyray).2.2
      have hpow_gt : ‖val y‖ < ‖val y‖ ^ α := by
        simpa [Real.rpow_one] using
          Real.rpow_lt_rpow_of_exponent_gt (norm_val_pos y) hy_lt1 hα_lt1
      have hpow_lt1 : ‖val y‖ ^ α < 1 := Real.rpow_lt_one (norm_val_pos y).le hy_lt1 hα_pos
      have hy_in_ball : val y ∈ Metric.ball (1 : ℂ) ε₀ := by
        rw [Metric.mem_ball, dist_eq_norm, hy_val]
        calc ‖‖val y‖ • u n - 1‖
            = ‖(‖val y‖ - 1) • u n + (u n - 1)‖ := by rw [sub_smul, one_smul]; ring_nf
          _ ≤ ‖(‖val y‖ - 1) • u n‖ + ‖u n - 1‖ := norm_add_le _ _
          _ = |‖val y‖ - 1| + ‖u n - 1‖ := by
              rw [Complex.real_smul, norm_mul, Complex.norm_real, Real.norm_eq_abs, hu_norm n,
                mul_one]
          _ < ε / 4 + ε / 4 := by
              have habs : |‖val y‖ - 1| = 1 - ‖val y‖ := by
                rw [abs_of_neg (by linarith)]; linarith
              linarith
          _ ≤ ε₀ := by linarith [min_le_left ε₀ (1 / 2 : ℝ)]
      have hhy_in_ball : val (h y) ∈ Metric.ball (1 : ℂ) ε₀ := by
        rw [Metric.mem_ball, dist_eq_norm]
        change ‖val (rayPowerFun (u n) (hu_norm n) α hα_pos y) - 1‖ < ε₀
        rw [rayPowerFun_of_mem (hu_norm n) hα_pos hyray]
        calc ‖(‖val y‖ ^ α) • u n - 1‖
            = ‖(‖val y‖ ^ α - 1) • u n + (u n - 1)‖ := by rw [sub_smul, one_smul]; ring_nf
          _ ≤ ‖(‖val y‖ ^ α - 1) • u n‖ + ‖u n - 1‖ := norm_add_le _ _
          _ = |‖val y‖ ^ α - 1| + ‖u n - 1‖ := by
              rw [Complex.real_smul, norm_mul, Complex.norm_real, Real.norm_eq_abs, hu_norm n,
                mul_one]
          _ < ε / 4 + ε / 4 := by
              have habs : |‖val y‖ ^ α - 1| = 1 - ‖val y‖ ^ α := by
                rw [abs_of_neg (by linarith)]; linarith
              linarith
          _ ≤ ε₀ := by linarith [min_le_left ε₀ (1 / 2 : ℝ)]
      exact ⟨hball hy_in_ball, hball hhy_in_ball⟩
    · left
      exact rayPowerFun_of_notMem (hu_norm n) hα_pos hyray
  -- Yet `h.symm (p n)` has norm `1 / 4 ≤ 1 / 2`, contradicting `hmaps`.
  have hpn_K₀ : p n ∈ K₀ := Or.inr ⟨n, rfl⟩
  have hsymm_mem : h.symm (p n) ∈ U₀ := hmaps hpn_K₀
  let q : WheelWithoutHub := ⟨(1 / 4 : ℝ) • u n, by
    rw [Complex.real_smul, norm_mul, Complex.norm_real, Real.norm_of_nonneg (by norm_num),
      hu_norm n, mul_one]
    norm_num⟩
  have hq_ray : q ∈ radialInterval (u n) 0 1 := ⟨1 / 4, by norm_num, by norm_num, rfl⟩
  have hq_norm : ‖val q‖ = 1 / 4 := by
    simp [q, val, Complex.real_smul, hu_norm n]
  have hhq : h q = p n := by
    apply val_injective
    change val (rayPowerFun (u n) (hu_norm n) α hα_pos q) = (r n) • u n
    rw [rayPowerFun_of_mem (hu_norm n) hα_pos hq_ray, hq_norm]
    have hpow : (1 / 4 : ℝ) ^ α = r n := by
      rw [Real.rpow_def_of_pos (by norm_num : (0 : ℝ) < 1 / 4)]
      dsimp [α]
      rw [mul_div_cancel₀ _ hlog_q_neg.ne, Real.exp_log hrn_pos]
    rw [hpow]
  have hsymm_eq : h.symm (p n) = q := by
    rw [← hhq, Homeomorph.symm_apply_apply]
  rw [hsymm_eq] at hsymm_mem
  have hgt : (1 / 2 : ℝ) < ‖val q‖ := hsymm_mem
  linarith [hq_norm]

/-! ### `TopologistsSineCurve` does not have a compact-open topological homeomorphism group -/

namespace TopologistsSineCurveHomeo

/-- Piecewise-linear autohomeomorphism of `ℝ` supported on `[u, w]` mapping `v ↦ v'`. -/
private noncomputable def bumpFun (u v w v' : ℝ) (x : ℝ) : ℝ :=
  if x ≤ u then x
  else if x ≤ v then u + (v' - u) / (v - u) * (x - u)
  else if x ≤ w then v' + (w - v') / (w - v) * (x - v)
  else x

private lemma bumpFun_of_le {u v w v' x : ℝ} (hx : x ≤ u) : bumpFun u v w v' x = x := by
  simp [bumpFun, hx]

private lemma bumpFun_of_ge {u v w v' x : ℝ} (huv : u < v) (hvw : v < w) (hx : w ≤ x) :
    bumpFun u v w v' x = x := by
  rcases eq_or_lt_of_le hx with rfl | hlt
  · have h1 : ¬ w ≤ u := not_le.mpr (huv.trans hvw)
    have h2 : ¬ w ≤ v := not_le.mpr hvw
    simp only [bumpFun, h1, h2, le_rfl, ↓reduceIte]
    have hne : w - v ≠ 0 := sub_ne_zero.mpr hvw.ne'
    field_simp [hne]
    ring
  · have h1 : ¬ x ≤ u := not_le.mpr ((huv.trans hvw).trans hlt)
    have h2 : ¬ x ≤ v := not_le.mpr (hvw.trans hlt)
    have h3 : ¬ x ≤ w := not_le.mpr hlt
    simp [bumpFun, h1, h2, h3]

private lemma bumpFun_at_mid {u v w v' : ℝ} (huv : u < v) : bumpFun u v w v' v = v' := by
  have h1 : ¬ v ≤ u := not_le.mpr huv
  simp only [bumpFun, h1, le_rfl, ↓reduceIte]
  have hne : v - u ≠ 0 := sub_ne_zero.mpr huv.ne'
  field_simp [hne]
  ring

private lemma continuous_bumpFun {u v w v' : ℝ} (huv : u < v) (hvw : v < w) :
    Continuous (bumpFun u v w v') := by
  unfold bumpFun
  have hne1 : v - u ≠ 0 := sub_ne_zero.mpr huv.ne'
  have hne2 : w - v ≠ 0 := sub_ne_zero.mpr hvw.ne'
  have hc3 : Continuous (fun x : ℝ ↦
      if x ≤ w then v' + (w - v') / (w - v) * (x - v) else x) := by
    refine Continuous.if_le
      (continuous_const.add (continuous_const.mul (continuous_id.sub continuous_const)))
      continuous_id continuous_id continuous_const fun x hx ↦ ?_
    subst hx
    field_simp [hne2]
    ring
  have hc2 : Continuous (fun x : ℝ ↦
      if x ≤ v then u + (v' - u) / (v - u) * (x - u)
      else if x ≤ w then v' + (w - v') / (w - v) * (x - v) else x) := by
    refine Continuous.if_le
      (continuous_const.add (continuous_const.mul (continuous_id.sub continuous_const)))
      hc3 continuous_id continuous_const fun x hx ↦ ?_
    subst hx
    simp only [hvw.le, ↓reduceIte]
    field_simp [hne1]
    ring
  refine Continuous.if_le continuous_id hc2 continuous_id continuous_const fun x hx ↦ ?_
  subst hx
  simp only [huv.le, ↓reduceIte]
  ring

private lemma bumpFun_comp {u v w v' : ℝ} (huv : u < v) (hvw : v < w)
    (huv' : u < v') (hv'w : v' < w) (x : ℝ) :
    bumpFun u v' w v (bumpFun u v w v' x) = x := by
  have h1pos : 0 < v - u := sub_pos.mpr huv
  have h2pos : 0 < w - v := sub_pos.mpr hvw
  have h1'pos : 0 < v' - u := sub_pos.mpr huv'
  have h2'pos : 0 < w - v' := sub_pos.mpr hv'w
  by_cases hxu : x ≤ u
  · rw [bumpFun_of_le hxu, bumpFun_of_le hxu]
  · push Not at hxu
    by_cases hxv : x ≤ v
    · have hfx : bumpFun u v w v' x = u + (v' - u) / (v - u) * (x - u) := by
        simp [bumpFun, not_le.mpr hxu, hxv]
      rw [hfx]
      have hgt : u < u + (v' - u) / (v - u) * (x - u) := by
        have : 0 < (v' - u) / (v - u) * (x - u) := mul_pos (div_pos h1'pos h1pos) (sub_pos.mpr hxu)
        linarith
      have hle : u + (v' - u) / (v - u) * (x - u) ≤ v' := by
        have hratio : (x - u) / (v - u) ≤ 1 := (div_le_one h1pos).mpr (by linarith)
        have : (v' - u) / (v - u) * (x - u) = (v' - u) * ((x - u) / (v - u)) := by ring
        nlinarith
      simp only [bumpFun, not_le.mpr hgt, hle, ↓reduceIte]
      field_simp [h1pos.ne', h1'pos.ne']
      ring
    · push Not at hxv
      by_cases hxw : x ≤ w
      · have hfx : bumpFun u v w v' x = v' + (w - v') / (w - v) * (x - v) := by
          simp [bumpFun, not_le.mpr (hxu), not_le.mpr hxv, hxw]
        rw [hfx]
        have hgt1 : v' < v' + (w - v') / (w - v) * (x - v) := by
          have : 0 < (w - v') / (w - v) * (x - v) :=
            mul_pos (div_pos h2'pos h2pos) (sub_pos.mpr hxv)
          linarith
        have hgt0 : u < v' + (w - v') / (w - v) * (x - v) := huv'.trans hgt1
        have hle : v' + (w - v') / (w - v) * (x - v) ≤ w := by
          have hratio : (x - v) / (w - v) ≤ 1 := (div_le_one h2pos).mpr (by linarith)
          have : (w - v') / (w - v) * (x - v) = (w - v') * ((x - v) / (w - v)) := by ring
          nlinarith
        simp only [bumpFun, not_le.mpr hgt0, not_le.mpr hgt1, hle, ↓reduceIte]
        field_simp [h2pos.ne', h2'pos.ne']
        ring
      · push Not at hxw
        rw [bumpFun_of_ge huv hvw hxw.le, bumpFun_of_ge huv' hv'w hxw.le]

private lemma strictMono_bumpFun {u v w v' : ℝ} (huv : u < v) (hvw : v < w)
    (huv' : u < v') (hv'w : v' < w) : StrictMono (bumpFun u v w v') := by
  have h1pos : 0 < v - u := sub_pos.mpr huv
  have h2pos : 0 < w - v := sub_pos.mpr hvw
  have h1'pos : 0 < v' - u := sub_pos.mpr huv'
  have h2'pos : 0 < w - v' := sub_pos.mpr hv'w
  have hslope1 : 0 < (v' - u) / (v - u) := div_pos h1'pos h1pos
  have hslope2 : 0 < (w - v') / (w - v) := div_pos h2'pos h2pos
  have hmem1 : ∀ {x}, u < x → x ≤ v → u < bumpFun u v w v' x ∧ bumpFun u v w v' x ≤ v' := by
    intro x hux hxv
    have hfx : bumpFun u v w v' x = u + (v' - u) / (v - u) * (x - u) := by
      simp [bumpFun, not_le.mpr hux, hxv]
    rw [hfx]
    refine ⟨by nlinarith, ?_⟩
    have hratio : (x - u) / (v - u) ≤ 1 := (div_le_one h1pos).mpr (by linarith)
    have : (v' - u) / (v - u) * (x - u) = (v' - u) * ((x - u) / (v - u)) := by ring
    nlinarith
  have hmem2 : ∀ {x}, v < x → x ≤ w → v' < bumpFun u v w v' x ∧ bumpFun u v w v' x ≤ w := by
    intro x hvx hxw
    have hfx : bumpFun u v w v' x = v' + (w - v') / (w - v) * (x - v) := by
      simp [bumpFun, not_le.mpr (huv.trans hvx), not_le.mpr hvx, hxw]
    rw [hfx]
    refine ⟨by nlinarith, ?_⟩
    have hratio : (x - v) / (w - v) ≤ 1 := (div_le_one h2pos).mpr (by linarith)
    have : (w - v') / (w - v) * (x - v) = (w - v') * ((x - v) / (w - v)) := by ring
    nlinarith
  intro x y hxy
  by_cases hxu : x ≤ u
  · rw [bumpFun_of_le hxu]
    by_cases hyu : y ≤ u
    · rw [bumpFun_of_le hyu]; exact hxy
    · push Not at hyu
      by_cases hyv : y ≤ v
      · exact lt_of_le_of_lt hxu (hmem1 hyu hyv).1
      · push Not at hyv
        by_cases hyw : y ≤ w
        · exact lt_of_le_of_lt (hxu.trans huv'.le) (hmem2 hyv hyw).1
        · push Not at hyw
          rw [bumpFun_of_ge huv hvw hyw.le]; exact hxy
  · push Not at hxu
    by_cases hxv : x ≤ v
    · by_cases hyv : y ≤ v
      · simp only [bumpFun, not_le.mpr hxu, hxv, not_le.mpr (hxu.trans hxy), hyv, ↓reduceIte]
        nlinarith
      · push Not at hyv
        by_cases hyw : y ≤ w
        · exact lt_of_le_of_lt (hmem1 hxu hxv).2 (hmem2 hyv hyw).1
        · push Not at hyw
          rw [bumpFun_of_ge huv hvw hyw.le]
          exact lt_of_le_of_lt ((hmem1 hxu hxv).2.trans hv'w.le) hyw
    · push Not at hxv
      by_cases hxw : x ≤ w
      · by_cases hyw : y ≤ w
        · simp only [bumpFun, not_le.mpr hxu, not_le.mpr hxv, hxw,
            not_le.mpr (hxu.trans hxy), not_le.mpr (hxv.trans hxy), hyw, ↓reduceIte]
          nlinarith
        · push Not at hyw
          rw [bumpFun_of_ge huv hvw hyw.le]
          exact lt_of_le_of_lt (hmem2 hxv hxw).2 hyw
      · push Not at hxw
        rw [bumpFun_of_ge huv hvw hxw.le, bumpFun_of_ge huv hvw (hxw.trans hxy).le]
        exact hxy

private noncomputable def bumpHomeo {u v w v' : ℝ} (huv : u < v) (hvw : v < w)
    (huv' : u < v') (hv'w : v' < w) : ℝ ≃ₜ ℝ where
  toFun := bumpFun u v w v'
  invFun := bumpFun u v' w v
  left_inv := bumpFun_comp huv hvw huv' hv'w
  right_inv := bumpFun_comp huv' hv'w huv hvw
  continuous_toFun := continuous_bumpFun huv hvw
  continuous_invFun := continuous_bumpFun huv' hv'w

/-- Lift an autohomeomorphism `φ : ℝ ≃ₜ ℝ` fixing `(-∞, a]` and `[b, ∞)` (with `0 < a < b < 1`)
to an autohomeomorphism of `TopologistsSineCurve`. -/
private noncomputable def liftHomeo (φ : ℝ ≃ₜ ℝ) {a b : ℝ} (ha : 0 < a) (hb : b < 1)
    (hfix_le : ∀ x ≤ a, φ x = x) (hfix_ge : ∀ x ≥ b, φ x = x)
    (hmono : StrictMono φ) : TopologistsSineCurve ≃ₜ TopologistsSineCurve := by
  have hmaps : ∀ {x : ℝ}, x ∈ Ioc (0 : ℝ) 1 → φ x ∈ Ioc (0 : ℝ) 1 := by
    intro x hx
    refine ⟨?_, ?_⟩
    · by_cases hxa : x ≤ a
      · rw [hfix_le x hxa]; exact hx.1
      · push Not at hxa
        calc (0 : ℝ) < a := ha
          _ = φ a := (hfix_le a le_rfl).symm
          _ < φ x := hmono hxa
    · by_cases hxb : b ≤ x
      · rw [hfix_ge x hxb]; exact hx.2
      · push Not at hxb
        exact le_of_lt <| calc φ x < φ b := hmono hxb
          _ = b := hfix_ge b le_rfl
          _ < 1 := hb
  have hsymm_le : ∀ x ≤ a, φ.symm x = x := fun x hx ↦
    φ.injective (by rw [Homeomorph.apply_symm_apply, hfix_le x hx])
  have hsymm_ge : ∀ x ≥ b, φ.symm x = x := fun x hx ↦
    φ.injective (by rw [Homeomorph.apply_symm_apply, hfix_ge x hx])
  have hsymm_mono : StrictMono φ.symm := fun x y hxy ↦ by
    by_contra hle
    push Not at hle
    have := hmono.monotone hle
    rw [Homeomorph.apply_symm_apply, Homeomorph.apply_symm_apply] at this
    linarith
  have hsymm_maps : ∀ {x : ℝ}, x ∈ Ioc (0 : ℝ) 1 → φ.symm x ∈ Ioc (0 : ℝ) 1 := by
    intro x hx
    refine ⟨?_, ?_⟩
    · by_cases hxa : x ≤ a
      · rw [hsymm_le x hxa]; exact hx.1
      · push Not at hxa
        calc (0 : ℝ) < a := ha
          _ = φ.symm a := (hsymm_le a le_rfl).symm
          _ < φ.symm x := hsymm_mono hxa
    · by_cases hxb : b ≤ x
      · rw [hsymm_ge x hxb]; exact hx.2
      · push Not at hxb
        exact le_of_lt <| calc φ.symm x < φ.symm b := hsymm_mono hxb
          _ = b := hsymm_ge b le_rfl
          _ < 1 := hb
  let f : TopologistsSineCurve → TopologistsSineCurve := fun q ↦
    if hq : q.val.1 = 0 then q
    else
      have hqpos : 0 < q.val.1 :=
        lt_of_le_of_ne (TopologistsSineCurve.fst_nonneg q.property) (Ne.symm hq)
      have hgr := SineCurves.of_mem_graph (TopologistsSineCurve.mem_graph_of_pos q.property hqpos)
      ⟨(φ q.val.1, Real.sin (φ q.val.1)⁻¹), Or.inr (SineCurves.mk_mem_graph (hmaps hgr.1))⟩
  let g : TopologistsSineCurve → TopologistsSineCurve := fun q ↦
    if hq : q.val.1 = 0 then q
    else
      have hqpos : 0 < q.val.1 :=
        lt_of_le_of_ne (TopologistsSineCurve.fst_nonneg q.property) (Ne.symm hq)
      have hgr := SineCurves.of_mem_graph (TopologistsSineCurve.mem_graph_of_pos q.property hqpos)
      ⟨(φ.symm q.val.1, Real.sin (φ.symm q.val.1)⁻¹),
        Or.inr (SineCurves.mk_mem_graph (hsymm_maps hgr.1))⟩
  have hcont : ∀ (ψ : ℝ ≃ₜ ℝ)
      (hψ_le : ∀ x ≤ a, ψ x = x)
      (hψ_maps : ∀ {x : ℝ}, x ∈ Ioc (0 : ℝ) 1 → ψ x ∈ Ioc (0 : ℝ) 1),
      Continuous (fun q : TopologistsSineCurve ↦
        if hq : q.val.1 = 0 then q
        else
          have hqpos : 0 < q.val.1 :=
            lt_of_le_of_ne (TopologistsSineCurve.fst_nonneg q.property) (Ne.symm hq)
          have hgr :=
            SineCurves.of_mem_graph (TopologistsSineCurve.mem_graph_of_pos q.property hqpos)
          ⟨(ψ q.val.1, Real.sin (ψ q.val.1)⁻¹),
            Or.inr (SineCurves.mk_mem_graph (hψ_maps hgr.1))⟩) := by
    intro ψ hψ_le hψ_maps
    rw [continuous_iff_continuousAt]
    intro q
    by_cases hq : q.val.1 = 0
    · have hopen : IsOpen {r : TopologistsSineCurve | r.val.1 < a} :=
        isOpen_lt (continuous_fst.comp continuous_subtypeVal) continuous_const
      have hqmem : q ∈ {r : TopologistsSineCurve | r.val.1 < a} := by
        change q.val.1 < a; rw [hq]; exact ha
      have heq : (fun r : TopologistsSineCurve ↦
          if hr : r.val.1 = 0 then r
          else
            have hrpos : 0 < r.val.1 :=
              lt_of_le_of_ne (TopologistsSineCurve.fst_nonneg r.property) (Ne.symm hr)
            have hgr :=
              SineCurves.of_mem_graph (TopologistsSineCurve.mem_graph_of_pos r.property hrpos)
            ⟨(ψ r.val.1, Real.sin (ψ r.val.1)⁻¹),
              Or.inr (SineCurves.mk_mem_graph (hψ_maps hgr.1))⟩)
          =ᶠ[𝓝 q] id := by
        filter_upwards [hopen.mem_nhds hqmem] with r hr
        by_cases hr0 : r.val.1 = 0
        · simp [hr0]
        · simp only [hr0, ↓reduceDIte, id_eq]
          apply Subtype.ext
          have hrpos : 0 < r.val.1 :=
            lt_of_le_of_ne (TopologistsSineCurve.fst_nonneg r.property) (Ne.symm hr0)
          have hgr :=
            SineCurves.of_mem_graph (TopologistsSineCurve.mem_graph_of_pos r.property hrpos)
          apply Prod.ext
          · dsimp only; exact hψ_le r.val.1 (le_of_lt hr)
          · dsimp only; rw [hψ_le r.val.1 (le_of_lt hr)]; exact hgr.2.symm
      exact continuousAt_id.congr heq.symm
    · have hqpos : 0 < q.val.1 :=
        lt_of_le_of_ne (TopologistsSineCurve.fst_nonneg q.property) (Ne.symm hq)
      have hopen : IsOpen {r : TopologistsSineCurve | 0 < r.val.1} :=
        isOpen_lt continuous_const (continuous_fst.comp continuous_subtypeVal)
      rw [IsInducing.subtypeVal.continuousAt_iff]
      have heq : (fun r : TopologistsSineCurve ↦
          (if hr : r.val.1 = 0 then r
          else
            have hrpos : 0 < r.val.1 :=
              lt_of_le_of_ne (TopologistsSineCurve.fst_nonneg r.property) (Ne.symm hr)
            have hgr :=
              SineCurves.of_mem_graph (TopologistsSineCurve.mem_graph_of_pos r.property hrpos)
            ⟨(ψ r.val.1, Real.sin (ψ r.val.1)⁻¹),
              Or.inr (SineCurves.mk_mem_graph (hψ_maps hgr.1))⟩).val)
          =ᶠ[𝓝 q] (fun r : TopologistsSineCurve ↦ (ψ r.val.1, Real.sin (ψ r.val.1)⁻¹)) := by
        filter_upwards [hopen.mem_nhds hqpos] with r hr
        have hr0 : r.val.1 ≠ 0 := ne_of_gt hr
        simp [hr0]
      refine ContinuousAt.congr ?_ heq.symm
      have hψq : ContinuousAt (fun r : TopologistsSineCurve ↦ ψ r.val.1) q :=
        (ψ.continuous.comp (continuous_fst.comp continuous_subtypeVal)).continuousAt
      have hψq_pos : 0 < ψ q.val.1 :=
        (hψ_maps ⟨hqpos, (SineCurves.of_mem_graph
          (TopologistsSineCurve.mem_graph_of_pos q.property hqpos)).1.2⟩).1
      exact hψq.prodMk (Real.continuous_sin.continuousAt.comp (hψq.inv₀ hψq_pos.ne'))
  exact
    { toFun := f
      invFun := g
      left_inv := fun q ↦ by
        by_cases hq : q.val.1 = 0
        · simp [f, g, hq]
        · have hqpos : 0 < q.val.1 :=
            lt_of_le_of_ne (TopologistsSineCurve.fst_nonneg q.property) (Ne.symm hq)
          have hgr :=
            SineCurves.of_mem_graph (TopologistsSineCurve.mem_graph_of_pos q.property hqpos)
          have hφpos : 0 < φ q.val.1 := (hmaps hgr.1).1
          simp only [f, g, hq, hφpos.ne', ↓reduceDIte]
          apply Subtype.ext
          apply Prod.ext
          · dsimp only; exact φ.symm_apply_apply q.val.1
          · dsimp only; rw [φ.symm_apply_apply q.val.1]; exact hgr.2.symm
      right_inv := fun q ↦ by
        by_cases hq : q.val.1 = 0
        · simp [f, g, hq]
        · have hqpos : 0 < q.val.1 :=
            lt_of_le_of_ne (TopologistsSineCurve.fst_nonneg q.property) (Ne.symm hq)
          have hgr :=
            SineCurves.of_mem_graph (TopologistsSineCurve.mem_graph_of_pos q.property hqpos)
          have hφpos : 0 < φ.symm q.val.1 := (hsymm_maps hgr.1).1
          simp only [f, g, hq, hφpos.ne', ↓reduceDIte]
          apply Subtype.ext
          apply Prod.ext
          · dsimp only; exact φ.apply_symm_apply q.val.1
          · dsimp only; rw [φ.apply_symm_apply q.val.1]; exact hgr.2.symm
      continuous_toFun := hcont φ hfix_le hmaps
      continuous_invFun := hcont φ.symm hsymm_le hsymm_maps }

private lemma sin_abs_ge_half_of_mem_Icc (N : ℕ) {x : ℝ}
    (hx : x ∈ Icc (1 / (((N : ℝ) + 1) * Real.pi + 3 * Real.pi / 4))
            (1 / (((N : ℝ) + 1) * Real.pi + Real.pi / 4)) ∨
          x ∈ Icc (1 / (((N : ℝ) + 1) * Real.pi - Real.pi / 4))
            (1 / (((N : ℝ) + 1) * Real.pi - 3 * Real.pi / 8))) :
    1 / 2 ≤ |Real.sin x⁻¹| := by
  let M : ℝ := ((N : ℝ) + 1) * Real.pi
  have hM_pos : 3 * Real.pi / 8 < M := by
    have h1 : (1 : ℝ) ≤ (N : ℝ) + 1 := by linarith [Nat.cast_nonneg (α := ℝ) N]
    dsimp [M]; nlinarith [Real.pi_pos]
  have hxpos : 0 < x := by
    rcases hx with ⟨h1, _⟩ | ⟨h1, _⟩
    · exact lt_of_lt_of_le (by positivity) h1
    · exact lt_of_lt_of_le (by exact div_pos one_pos (by linarith [Real.pi_pos])) h1
  have hsqrt : (1 / 2 : ℝ) ≤ Real.sin (Real.pi / 4) := by
    rw [Real.sin_pi_div_four]
    have : (1 : ℝ) ≤ Real.sqrt 2 := by
      rw [Real.le_sqrt (by norm_num) (by norm_num)]; norm_num
    linarith
  rcases hx with ⟨hxa, hxc⟩ | ⟨hxd, hxb⟩
  · have h1 : M + Real.pi / 4 ≤ x⁻¹ :=
      (le_inv_comm₀ (by linarith [Real.pi_pos]) hxpos).mpr (by simpa [M, one_div] using hxc)
    have h2 : x⁻¹ ≤ M + 3 * Real.pi / 4 :=
      (inv_le_comm₀ hxpos (by linarith [Real.pi_pos])).mpr (by simpa [M, one_div] using hxa)
    have hsin_eq : |Real.sin x⁻¹| = |Real.sin (x⁻¹ - M)| := by
      calc |Real.sin x⁻¹|
          = |Real.sin ((x⁻¹ - M) + ((N + 1 : ℕ) : ℝ) * Real.pi)| := by
              congr 2; dsimp [M]; push_cast; ring
        _ = |(-1) ^ (N + 1) * Real.sin (x⁻¹ - M)| := by rw [Real.sin_add_nat_mul_pi]
        _ = |Real.sin (x⁻¹ - M)| := by
              rcases (neg_one_pow_eq_or ℝ (N + 1)) with h1' | h1' <;> simp [h1']
    rw [hsin_eq]
    have hsin_ge : Real.sin (Real.pi / 4) ≤ Real.sin (x⁻¹ - M) := by
      by_cases hmid : x⁻¹ - M ≤ Real.pi / 2
      · exact Real.sin_le_sin_of_le_of_le_pi_div_two
          (by linarith [Real.pi_pos]) hmid (by linarith)
      · push Not at hmid
        rw [show Real.sin (x⁻¹ - M) = Real.sin (Real.pi - (x⁻¹ - M)) from
          (Real.sin_pi_sub _).symm]
        exact Real.sin_le_sin_of_le_of_le_pi_div_two
          (by linarith [Real.pi_pos]) (by linarith) (by linarith)
    exact (hsqrt.trans hsin_ge).trans (le_abs_self _)
  · have h1 : M - 3 * Real.pi / 8 ≤ x⁻¹ :=
      (le_inv_comm₀ (by linarith [Real.pi_pos]) hxpos).mpr (by simpa [M, one_div] using hxb)
    have h2 : x⁻¹ ≤ M - Real.pi / 4 :=
      (inv_le_comm₀ hxpos (by linarith [Real.pi_pos])).mpr (by simpa [M, one_div] using hxd)
    have hsin_eq : |Real.sin x⁻¹| = |Real.sin (M - x⁻¹)| := by
      calc |Real.sin x⁻¹|
          = |Real.sin (-(M - x⁻¹) + ((N + 1 : ℕ) : ℝ) * Real.pi)| := by
              congr 2; dsimp [M]; push_cast; ring
        _ = |(-1) ^ (N + 1) * Real.sin (-(M - x⁻¹))| := by rw [Real.sin_add_nat_mul_pi]
        _ = |Real.sin (M - x⁻¹)| := by
              rw [Real.sin_neg]
              rcases (neg_one_pow_eq_or ℝ (N + 1)) with h1' | h1' <;> simp [h1']
    rw [hsin_eq]
    have hsin_ge : Real.sin (Real.pi / 4) ≤ Real.sin (M - x⁻¹) :=
      Real.sin_le_sin_of_le_of_le_pi_div_two (by linarith [Real.pi_pos])
        (by linarith [Real.pi_pos]) (by linarith)
    exact (hsqrt.trans hsin_ge).trans (le_abs_self _)

private lemma exists_pos_lb_of_compact_avoiding_origin {K : Set TopologistsSineCurve}
    (hK : IsCompact K) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ > 0, ∀ q ∈ K, q.val.1 < δ → |q.val.2| < ε / 2 := by
  let K' : Set TopologistsSineCurve := K ∩ {q : TopologistsSineCurve | ε / 2 ≤ |q.val.2|}
  have hK' : IsCompact K' :=
    hK.inter_right (isClosed_le continuous_const
      (continuous_abs.comp (continuous_snd.comp continuous_subtypeVal)))
  by_cases hne : K'.Nonempty
  · obtain ⟨q₀, hq₀, hmin⟩ := hK'.exists_isMinOn hne
      (continuous_fst.comp continuous_subtypeVal).continuousOn
    have hq₀_pos : 0 < q₀.val.1 := by
      refine lt_of_le_of_ne (TopologistsSineCurve.fst_nonneg q₀.property) ?_
      intro h0
      have hq₀_orig : q₀ = TopologistsSineCurve.origin := by
        rcases q₀.property with h | h
        · exact Subtype.ext h
        · exfalso; linarith [(SineCurves.of_mem_graph h).1.1]
      have hge : ε / 2 ≤ |q₀.val.2| := hq₀.2
      rw [hq₀_orig] at hge
      change ε / 2 ≤ |(0 : ℝ)| at hge
      rw [abs_zero] at hge
      linarith
    refine ⟨q₀.val.1, hq₀_pos, fun q hqK hqlt ↦ ?_⟩
    by_contra hge
    push Not at hge
    exact not_le_of_gt hqlt (hmin ⟨hqK, hge⟩)
  · refine ⟨1, zero_lt_one, fun q hqK _ ↦ ?_⟩
    by_contra hge
    push Not at hge
    exact hne ⟨q, hqK, hge⟩

private lemma sin_abs_lt_of_mem_Ioo (N : ℕ) {ε x : ℝ} (hε : 0 < ε)
    (hM_pos : ε / 4 < ((N : ℝ) + 1) * Real.pi)
    (h1 : 1 / (((N : ℝ) + 1) * Real.pi) < x)
    (h2 : x < 1 / (((N : ℝ) + 1) * Real.pi - ε / 4)) :
    |Real.sin x⁻¹| < ε / 2 := by
  let M : ℝ := ((N : ℝ) + 1) * Real.pi
  have hM0 : 0 < M := lt_trans (by positivity) hM_pos
  have hxpos : 0 < x := lt_trans (div_pos one_pos hM0) h1
  have h1' : M - ε / 4 < x⁻¹ :=
    (lt_inv_comm₀ (by linarith) hxpos).mpr (by simpa [M, one_div] using h2)
  have h2' : x⁻¹ < M :=
    (inv_lt_comm₀ hxpos hM0).mpr (by simpa [M, one_div] using h1)
  have hsin_eq : |Real.sin x⁻¹| = |Real.sin (M - x⁻¹)| := by
    calc |Real.sin x⁻¹|
        = |Real.sin (-(M - x⁻¹) + ((N + 1 : ℕ) : ℝ) * Real.pi)| := by
            congr 2; dsimp [M]; push_cast; ring
      _ = |(-1) ^ (N + 1) * Real.sin (-(M - x⁻¹))| := by rw [Real.sin_add_nat_mul_pi]
      _ = |Real.sin (M - x⁻¹)| := by
            rw [Real.sin_neg]
            rcases (neg_one_pow_eq_or ℝ (N + 1)) with h1'' | h1'' <;> simp [h1'']
  rw [hsin_eq]
  have hle : |Real.sin (M - x⁻¹)| ≤ |M - x⁻¹| := Real.abs_sin_le_abs
  have hlt' : |M - x⁻¹| < ε / 4 := by rw [abs_of_pos (by linarith)]; linarith
  linarith

private noncomputable def zeroSeqPt (n : ℕ) : TopologistsSineCurve :=
  ⟨(1 / (((n : ℝ) + 1) * Real.pi), Real.sin (1 / (((n : ℝ) + 1) * Real.pi))⁻¹),
    Or.inr (SineCurves.mk_mem_graph <| by
      have hpi : (2 : ℝ) ≤ Real.pi := Real.two_le_pi
      have hpos : 0 < ((n : ℝ) + 1) * Real.pi := by positivity
      refine ⟨div_pos one_pos hpos, (div_le_one hpos).mpr ?_⟩
      have hn : (1 : ℝ) ≤ (n : ℝ) + 1 := by linarith [Nat.cast_nonneg (α := ℝ) n]
      nlinarith)⟩

private lemma zeroSeqPt_snd (n : ℕ) : (zeroSeqPt n).val.2 = 0 := by
  change Real.sin (1 / (((n : ℝ) + 1) * Real.pi))⁻¹ = 0
  simp only [one_div, inv_inv]
  simpa [Nat.cast_add, Nat.cast_one] using Real.sin_nat_mul_pi (n + 1)

private lemma tendsto_zeroSeqPt : Tendsto zeroSeqPt atTop (𝓝 TopologistsSineCurve.origin) := by
  rw [tendsto_subtype_rng]
  have hx_t : Tendsto (fun n : ℕ ↦ 1 / (((n : ℝ) + 1) * Real.pi)) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop
      ((tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds).atTop_mul_const Real.pi_pos)
  have hy_t : Tendsto (fun n : ℕ ↦ (zeroSeqPt n).val.2) atTop (𝓝 0) := by
    simp only [zeroSeqPt_snd]; exact tendsto_const_nhds
  exact hx_t.prodMk_nhds hy_t

private lemma liftHomeo_eq_self (φ : ℝ ≃ₜ ℝ) {a b : ℝ} (ha : 0 < a) (hb : b < 1)
    (hfix_le : ∀ x ≤ a, φ x = x) (hfix_ge : ∀ x ≥ b, φ x = x) (hmono : StrictMono φ)
    {q : TopologistsSineCurve} (hfix : q.val.1 = 0 ∨ φ q.val.1 = q.val.1) :
    liftHomeo φ ha hb hfix_le hfix_ge hmono q = q := by
  by_cases hq0 : q.val.1 = 0
  · simp [liftHomeo, hq0]
  · have hφ : φ q.val.1 = q.val.1 := hfix.resolve_left hq0
    apply Subtype.ext
    have hval : (liftHomeo φ ha hb hfix_le hfix_ge hmono q).val =
        (φ q.val.1, Real.sin (φ q.val.1)⁻¹) := by
      simp [liftHomeo, hq0]
    rw [hval]
    have hqpos : 0 < q.val.1 :=
      lt_of_le_of_ne (TopologistsSineCurve.fst_nonneg q.property) (Ne.symm hq0)
    have hgr := SineCurves.of_mem_graph (TopologistsSineCurve.mem_graph_of_pos q.property hqpos)
    apply Prod.ext
    · exact hφ
    · rw [hφ]; exact hgr.2.symm

end TopologistsSineCurveHomeo

open TopologistsSineCurveHomeo in
/-- `TopologistsSineCurve` does not have a compact-open topological homeomorphism group:
inversion is discontinuous at the identity because a piecewise-linear homeomorphism supported on
a tiny interval `[a, b]` near `0` can keep any compact set inside a neighbourhood of the origin
while mapping a peak `(1 / (Nπ + π/2), ±1)` to the zero `(1 / (Nπ), 0)`. -/
theorem topologistsSineCurve_not_compactOpenHomeoGroup :
    ¬CompactOpenHomeoGroup TopologistsSineCurve := by
  intro hco
  let K₀ : Set TopologistsSineCurve := insert TopologistsSineCurve.origin (range zeroSeqPt)
  have hK₀ : IsCompact K₀ := tendsto_zeroSeqPt.isCompact_insert_range
  let U₀ : Set TopologistsSineCurve := {q : TopologistsSineCurve | |q.val.2| < 1 / 2}
  have hU₀ : IsOpen U₀ :=
    isOpen_lt (continuous_abs.comp (continuous_snd.comp continuous_subtypeVal)) continuous_const
  have hK₀U₀ : K₀ ⊆ U₀ := by
    rintro q (rfl | ⟨n, rfl⟩)
    · change |(0 : ℝ)| < 1 / 2; norm_num
    · change |(zeroSeqPt n).val.2| < 1 / 2; rw [zeroSeqPt_snd]; norm_num
  obtain ⟨K, V, hK, hV, horigV, hctrl⟩ :=
    exists_compactOpenControl_of_compactOpenHomeoGroup_symm TopologistsSineCurve.origin
      hK₀ hU₀ hK₀U₀
  obtain ⟨ε₀, hε₀, hball⟩ := Metric.isOpen_iff.mp hV TopologistsSineCurve.origin horigV
  let ε : ℝ := min ε₀ (1 / 2)
  have hε : 0 < ε := lt_min hε₀ (by norm_num)
  obtain ⟨δ₀, hδ₀, hK'lt⟩ := exists_pos_lb_of_compact_avoiding_origin hK hε
  let δ : ℝ := min (min δ₀ ε) (1 / 2)
  have hδ : 0 < δ := lt_min (lt_min hδ₀ hε) (by norm_num)
  obtain ⟨N, hN⟩ := exists_nat_gt (1 / δ + 2)
  let M : ℝ := ((N : ℝ) + 1) * Real.pi
  have hpi2 : (2 : ℝ) ≤ Real.pi := Real.two_le_pi
  have hM_gt : 1 / δ + Real.pi < M := by
    have h1 : (N : ℝ) + 1 > 1 / δ + 3 := by linarith
    have hinv_pos : 0 < 1 / δ := by positivity
    dsimp [M]; nlinarith
  let a : ℝ := 1 / (M + 3 * Real.pi / 4)
  let p : ℝ := 1 / (M + Real.pi / 2)
  let c : ℝ := 1 / (M + Real.pi / 4)
  let x₀ : ℝ := 1 / M
  let d₀ : ℝ := 1 / (M - ε / 4)
  let d : ℝ := 1 / (M - Real.pi / 4)
  let b : ℝ := 1 / (M - 3 * Real.pi / 8)
  have hM_pos : 3 * Real.pi / 8 < M := by
    have hinv_pos : 0 < 1 / δ := by positivity
    linarith [Real.pi_pos]
  have hε_lt_pi : ε / 4 < Real.pi / 4 := by linarith [min_le_right ε₀ (1 / 2 : ℝ)]
  have ha_pos : 0 < a := by dsimp [a]; positivity
  have hap : a < p :=
    one_div_lt_one_div_of_lt (by linarith [Real.pi_pos]) (by linarith [Real.pi_pos])
  have hpc : p < c :=
    one_div_lt_one_div_of_lt (by linarith [Real.pi_pos]) (by linarith [Real.pi_pos])
  have hcx₀ : c < x₀ :=
    one_div_lt_one_div_of_lt (by linarith [Real.pi_pos]) (by linarith [Real.pi_pos])
  have hx₀d₀ : x₀ < d₀ :=
    one_div_lt_one_div_of_lt (by linarith [Real.pi_pos]) (by linarith)
  have hd₀d : d₀ < d :=
    one_div_lt_one_div_of_lt (by linarith [Real.pi_pos]) (by linarith)
  have hdb : d < b :=
    one_div_lt_one_div_of_lt (by linarith [Real.pi_pos]) (by linarith [Real.pi_pos])
  have hb_lt_δ : b < δ := by
    dsimp [b]
    rw [div_lt_iff₀ (by linarith)]
    have h1 : 1 / δ < M - 3 * Real.pi / 8 := by linarith [Real.pi_pos]
    have h2 := mul_lt_mul_of_pos_right h1 hδ
    rw [one_div_mul_cancel hδ.ne'] at h2
    linarith
  have hb_lt_one : b < 1 := lt_of_lt_of_le hb_lt_δ ((min_le_right _ _).trans (by norm_num))
  -- Build `φ = φ₂ ∘ φ₁`: `φ₁` maps `p ↦ x₀` on `[a, b]` and `φ₂` maps `φ₁ d ↦ d₀` on `[x₀, b]`.
  let φ₁ : ℝ ≃ₜ ℝ := bumpHomeo hap (hpc.trans (hcx₀.trans (hx₀d₀.trans (hd₀d.trans hdb))))
    (hap.trans (hpc.trans hcx₀)) (hx₀d₀.trans (hd₀d.trans hdb))
  have hφ₁_mono : StrictMono φ₁ :=
    strictMono_bumpFun hap (hpc.trans (hcx₀.trans (hx₀d₀.trans (hd₀d.trans hdb))))
      (hap.trans (hpc.trans hcx₀)) (hx₀d₀.trans (hd₀d.trans hdb))
  have hφ₁_p : φ₁ p = x₀ := bumpFun_at_mid hap
  have hφ₁_b : φ₁ b = b :=
    bumpFun_of_ge hap (hpc.trans (hcx₀.trans (hx₀d₀.trans (hd₀d.trans hdb)))) le_rfl
  have hx₀_lt_φ₁d : x₀ < φ₁ d := by
    rw [← hφ₁_p]; exact hφ₁_mono (hpc.trans (hcx₀.trans (hx₀d₀.trans hd₀d)))
  have hφ₁d_lt_b : φ₁ d < b := by rw [← hφ₁_b]; exact hφ₁_mono hdb
  let φ₂ : ℝ ≃ₜ ℝ := bumpHomeo hx₀_lt_φ₁d hφ₁d_lt_b hx₀d₀ (hd₀d.trans hdb)
  have hφ₂_mono : StrictMono φ₂ :=
    strictMono_bumpFun hx₀_lt_φ₁d hφ₁d_lt_b hx₀d₀ (hd₀d.trans hdb)
  let φ : ℝ ≃ₜ ℝ := φ₁.trans φ₂
  have hφ_mono : StrictMono φ := hφ₂_mono.comp hφ₁_mono
  have hφ_le : ∀ x ≤ a, φ x = x := fun x hx ↦ by
    change φ₂ (φ₁ x) = x
    have h1 : φ₁ x = x := bumpFun_of_le hx
    rw [h1]
    exact bumpFun_of_le (hx.trans (hap.trans (hpc.trans hcx₀)).le)
  have hφ_ge : ∀ x ≥ b, φ x = x := fun x hx ↦ by
    change φ₂ (φ₁ x) = x
    have h1 : φ₁ x = x :=
      bumpFun_of_ge hap (hpc.trans (hcx₀.trans (hx₀d₀.trans (hd₀d.trans hdb)))) hx
    rw [h1]
    exact bumpFun_of_ge hx₀_lt_φ₁d hφ₁d_lt_b hx
  let h : TopologistsSineCurve ≃ₜ TopologistsSineCurve :=
    liftHomeo φ ha_pos hb_lt_one hφ_le hφ_ge hφ_mono
  have hmaps : MapsTo h.symm K₀ U₀ := by
    refine hctrl h fun q hqK ↦ ?_
    by_cases hqa : q.val.1 ≤ a
    · exact Or.inl (liftHomeo_eq_self φ ha_pos hb_lt_one hφ_le hφ_ge hφ_mono
        (Or.inr (hφ_le q.val.1 hqa)))
    · by_cases hqb : b ≤ q.val.1
      · exact Or.inl (liftHomeo_eq_self φ ha_pos hb_lt_one hφ_le hφ_ge hφ_mono
          (Or.inr (hφ_ge q.val.1 hqb)))
      · right
        push Not at hqa hqb
        have hq_lt_δ : q.val.1 < δ := hqb.trans hb_lt_δ
        have hq_y_lt : |q.val.2| < ε / 2 :=
          hK'lt q hqK (lt_of_lt_of_le hq_lt_δ ((min_le_left _ _).trans (min_le_left _ _)))
        have hqpos : 0 < q.val.1 := ha_pos.trans hqa
        have hgr := SineCurves.of_mem_graph (TopologistsSineCurve.mem_graph_of_pos q.property hqpos)
        have hq_in_cd : c < q.val.1 ∧ q.val.1 < d := by
          constructor
          · by_contra hle
            push Not at hle
            have hge := sin_abs_ge_half_of_mem_Icc N (Or.inl ⟨hqa.le, hle⟩)
            rw [← hgr.2] at hge
            linarith [min_le_right ε₀ (1 / 2 : ℝ)]
          · by_contra hle
            push Not at hle
            have hge := sin_abs_ge_half_of_mem_Icc N (Or.inr ⟨hle, hqb.le⟩)
            rw [← hgr.2] at hge
            linarith [min_le_right ε₀ (1 / 2 : ℝ)]
        -- `q ∈ V`
        have hqV : q ∈ V := by
          apply hball
          rw [Metric.mem_ball, Subtype.dist_eq, Prod.dist_eq]
          have h1 : dist q.val.1 (0 : ℝ) < ε₀ := by
            rw [Real.dist_eq, sub_zero, abs_of_pos hqpos]
            exact lt_of_lt_of_le hq_lt_δ
              (((min_le_left _ _).trans (min_le_right _ _)).trans (min_le_left _ _))
          have h2 : dist q.val.2 (0 : ℝ) < ε₀ := by
            rw [Real.dist_eq, sub_zero]
            exact lt_of_lt_of_le hq_y_lt (by linarith [min_le_left ε₀ (1 / 2 : ℝ)])
          exact max_lt h1 h2
        -- `φ q.val.1 ∈ (x₀, d₀)` so `h q ∈ V`
        have hφ_gt_x₀ : x₀ < φ q.val.1 := by
          change x₀ < φ₂ (φ₁ q.val.1)
          have h1 : x₀ < φ₁ q.val.1 := by
            rw [← hφ₁_p]
            exact hφ₁_mono (hpc.trans hq_in_cd.1)
          have h2 : φ₂ x₀ = x₀ := bumpFun_of_le le_rfl
          rw [← h2]
          exact hφ₂_mono h1
        have hφ_lt_d₀ : φ q.val.1 < d₀ := by
          change φ₂ (φ₁ q.val.1) < d₀
          have h1 : φ₁ q.val.1 < φ₁ d := hφ₁_mono hq_in_cd.2
          have h2 : φ₂ (φ₁ d) = d₀ := bumpFun_at_mid hx₀_lt_φ₁d
          rw [← h2]
          exact hφ₂_mono h1
        have hφ_pos : 0 < φ q.val.1 :=
          (ha_pos.trans (hap.trans (hpc.trans hcx₀))).trans hφ_gt_x₀
        have hsin_φ_lt : |Real.sin (φ q.val.1)⁻¹| < ε / 2 :=
          sin_abs_lt_of_mem_Ioo N hε (by linarith [Real.pi_pos]) hφ_gt_x₀ hφ_lt_d₀
        have hhqV : h q ∈ V := by
          apply hball
          rw [Metric.mem_ball, Subtype.dist_eq, Prod.dist_eq]
          have hq0 : q.val.1 ≠ 0 := hqpos.ne'
          have hval : (h q).val = (φ q.val.1, Real.sin (φ q.val.1)⁻¹) := by
            simp [h, liftHomeo, hq0]
          rw [hval]
          have h1 : dist (φ q.val.1) (0 : ℝ) < ε₀ := by
            rw [Real.dist_eq, sub_zero, abs_of_pos hφ_pos]
            have hlt_δ : φ q.val.1 < δ := (hφ_lt_d₀.trans (hd₀d.trans hdb)).trans hb_lt_δ
            exact lt_of_lt_of_le hlt_δ
              (((min_le_left _ _).trans (min_le_right _ _)).trans (min_le_left _ _))
          have h2 : dist (Real.sin (φ q.val.1)⁻¹) (0 : ℝ) < ε₀ := by
            rw [Real.dist_eq, sub_zero]
            exact lt_of_lt_of_le hsin_φ_lt (by linarith [min_le_left ε₀ (1 / 2 : ℝ)])
          exact max_lt h1 h2
        exact ⟨hqV, hhqV⟩
  -- Yet `h.symm (zeroSeqPt N)` is the peak `(p, sin p⁻¹)` with `|sin p⁻¹| = 1 ≥ 1 / 2`!
  have hpN_K₀ : zeroSeqPt N ∈ K₀ := Or.inr ⟨N, rfl⟩
  have hsymm_mem : h.symm (zeroSeqPt N) ∈ U₀ := hmaps hpN_K₀
  have hp_mem : p ∈ Ioc (0 : ℝ) 1 :=
    ⟨ha_pos.trans hap, (hpc.trans (hcx₀.trans (hx₀d₀.trans (hd₀d.trans (hdb.trans hb_lt_one))))).le⟩
  let peak : TopologistsSineCurve :=
    ⟨(p, Real.sin p⁻¹), Or.inr (SineCurves.mk_mem_graph hp_mem)⟩
  have hφ_p : φ p = x₀ := by
    change φ₂ (φ₁ p) = x₀
    rw [hφ₁_p]
    exact bumpFun_of_le le_rfl
  have hh_peak : h peak = zeroSeqPt N := by
    have hp0 : p ≠ 0 := (ha_pos.trans hap).ne'
    apply Subtype.ext
    have hval : (h peak).val = (φ p, Real.sin (φ p)⁻¹) := by
      simp [h, liftHomeo, peak, hp0]
    rw [hval]
    apply Prod.ext
    · exact hφ_p
    · rw [hφ_p]; rfl
  have hsymm_eq : h.symm (zeroSeqPt N) = peak := by
    rw [← hh_peak, Homeomorph.symm_apply_apply]
  rw [hsymm_eq] at hsymm_mem
  have hlt_half : |Real.sin p⁻¹| < 1 / 2 := hsymm_mem
  have hsin_peak : |Real.sin p⁻¹| = 1 := by
    dsimp [p]
    simp only [one_div, inv_inv]
    rw [show M + Real.pi / 2 = Real.pi / 2 + ((N + 1 : ℕ) : ℝ) * Real.pi by
      dsimp [M]; push_cast; ring, Real.sin_add_nat_mul_pi, Real.sin_pi_div_two]
    rcases (neg_one_pow_eq_or ℝ (N + 1)) with h1' | h1' <;> simp [h1']
  linarith

/-! ### `NestedAngles` does not have a compact-open topological homeomorphism group -/

namespace NestedAnglesHomeo

open NestedAngles TopologistsSineCurveHomeo

private noncomputable def segPt (k : ℕ) (x : ℝ) (hx0 : 0 ≤ x) (hxk : x ≤ (k : ℝ) + 1) :
    NestedAngles :=
  ⟨(x, 1 - x / ((k : ℝ) + 2)), Or.inl (mem_iUnion.mpr ⟨k, Or.inl ⟨hx0, hxk, rfl⟩⟩)⟩

private lemma isOpen_segment_Ioo {k : ℕ} (hk : 2 ≤ k) :
    IsOpen {q : NestedAngles | q.val ∈ segment k ∧ 0 < q.val.1 ∧ q.val.1 < 2} := by
  let W : Set (ℝ × ℝ) :=
    {p | 0 < p.1 ∧ p.1 < 2 ∧ 1 / 2 < p.2 ∧
      p.1 < (1 - p.2) * ((k : ℝ) + 3) ∧ (1 - p.2) * ((k : ℝ) + 1) < p.1}
  have hWo : IsOpen W :=
    (isOpen_lt continuous_const continuous_fst).inter <|
    (isOpen_lt continuous_fst continuous_const).inter <|
    (isOpen_lt continuous_const continuous_snd).inter <|
    (isOpen_lt continuous_fst ((continuous_const.sub continuous_snd).mul continuous_const)).inter
      (isOpen_lt ((continuous_const.sub continuous_snd).mul continuous_const) continuous_fst)
  have heq : {q : NestedAngles | q.val ∈ segment k ∧ 0 < q.val.1 ∧ q.val.1 < 2} =
      Subtype.val ⁻¹' W := by
    ext q
    simp only [mem_ofPred_eq, mem_preimage, W]
    have hk2 : (2 : ℝ) ≤ (k : ℝ) := by exact_mod_cast hk
    constructor
    · rintro ⟨⟨_, _, hq2⟩, hpos, hlt2⟩
      refine ⟨hpos, hlt2, ?_, ?_, ?_⟩
      · rw [hq2]
        have hdiv : q.val.1 / ((k : ℝ) + 2) < 1 / 2 := by
          rw [div_lt_div_iff₀ (by linarith) (by norm_num)]; linarith
        linarith
      · rw [hq2, sub_sub_cancel]
        have hposk : (0 : ℝ) < (k : ℝ) + 2 := by linarith
        rw [div_mul_eq_mul_div, lt_div_iff₀ hposk]; nlinarith
      · rw [hq2, sub_sub_cancel]
        have hposk : (0 : ℝ) < (k : ℝ) + 2 := by linarith
        rw [div_mul_eq_mul_div, div_lt_iff₀ hposk]; nlinarith
    · rintro ⟨hpos, hlt2, hgt, hlow, hhigh⟩
      refine ⟨?_, hpos, hlt2⟩
      rcases q.property with h | h0
      · obtain ⟨j, hj⟩ := mem_iUnion.mp h
        rcases hj with ⟨hj0, hjk, hj2⟩ | ⟨_, hj2⟩
        · have hjeq : j = k := by
            have hjpos : (0 : ℝ) < (j : ℝ) + 2 := by positivity
            rw [hj2, sub_sub_cancel, div_mul_eq_mul_div, lt_div_iff₀ hjpos] at hlow
            rw [hj2, sub_sub_cancel, div_mul_eq_mul_div, div_lt_iff₀ hjpos] at hhigh
            have h1 : (j : ℝ) + 2 < (k : ℝ) + 3 := by nlinarith
            have h2 : (k : ℝ) + 1 < (j : ℝ) + 2 := by nlinarith
            have h1' : j < k + 1 := by exact_mod_cast (show (j : ℝ) < (k : ℝ) + 1 by linarith)
            have h2' : k < j + 1 := by exact_mod_cast (show (k : ℝ) < (j : ℝ) + 1 by linarith)
            omega
          subst hjeq
          exact ⟨hj0, hjk, hj2⟩
        · exfalso
          have hle : (1 : ℝ) / ((j : ℝ) + 2) ≤ 1 / 2 :=
            one_div_le_one_div_of_le (by norm_num) (by linarith [Nat.cast_nonneg (α := ℝ) j])
          linarith
      · exfalso
        have : q.val.2 = 0 := h0
        linarith
  rw [heq]
  exact hWo.preimage continuous_subtypeVal

private noncomputable def segHomeoFun (k : ℕ) (hk : 2 ≤ k) (φ : ℝ ≃ₜ ℝ)
    (hmaps : ∀ x ∈ Icc (0 : ℝ) 2, φ x ∈ Icc (0 : ℝ) 2) (q : NestedAngles) : NestedAngles := by
  classical
  exact if hq : q.val ∈ segment k ∧ q.val.1 ≤ 2 then
    segPt k (φ q.val.1) (hmaps q.val.1 ⟨hq.1.1, hq.2⟩).1
      ((hmaps q.val.1 ⟨hq.1.1, hq.2⟩).2.trans (by
        have hk2 : (2 : ℝ) ≤ (k : ℝ) := by exact_mod_cast hk
        linarith))
  else q

private lemma segHomeoFun_of_mem {k : ℕ} (hk : 2 ≤ k) (φ : ℝ ≃ₜ ℝ)
    (hmaps : ∀ x ∈ Icc (0 : ℝ) 2, φ x ∈ Icc (0 : ℝ) 2) {q : NestedAngles}
    (hq : q.val ∈ segment k ∧ q.val.1 ≤ 2) :
    (segHomeoFun k hk φ hmaps q).val = (φ q.val.1, 1 - φ q.val.1 / ((k : ℝ) + 2)) := by
  classical
  simp [segHomeoFun, segPt, hq]

private lemma segHomeoFun_of_notMem {k : ℕ} (hk : 2 ≤ k) (φ : ℝ ≃ₜ ℝ)
    (hmaps : ∀ x ∈ Icc (0 : ℝ) 2, φ x ∈ Icc (0 : ℝ) 2) {q : NestedAngles}
    (hq : ¬ (q.val ∈ segment k ∧ q.val.1 ≤ 2)) :
    segHomeoFun k hk φ hmaps q = q := by
  classical
  simp [segHomeoFun, hq]

private lemma continuous_segHomeoFun {k : ℕ} (hk : 2 ≤ k) (φ : ℝ ≃ₜ ℝ)
    (hmaps : ∀ x ∈ Icc (0 : ℝ) 2, φ x ∈ Icc (0 : ℝ) 2)
    (h0 : φ 0 = 0) (h2 : φ 2 = 2) :
    Continuous (segHomeoFun k hk φ hmaps) := by
  let S : Set NestedAngles := {q | q.val ∈ segment k ∧ q.val.1 ≤ 2}
  let B : Set NestedAngles := {q | q.val ∈ segment k ∧ 0 < q.val.1 ∧ q.val.1 < 2}ᶜ
  have hS_closed : IsClosed S := by
    have hseg_closed : IsClosed (segment k) :=
      (isClosed_le continuous_const continuous_fst).inter <|
      (isClosed_le continuous_fst continuous_const).inter <|
      isClosed_eq continuous_snd
        (continuous_const.sub (continuous_fst.div_const ((k : ℝ) + 2)))
    exact (hseg_closed.preimage continuous_subtypeVal).inter
      (isClosed_le (continuous_fst.comp continuous_subtypeVal) continuous_const)
  have hB_closed : IsClosed B := (isOpen_segment_Ioo hk).isClosed_compl
  have hcov : S ∪ B = univ := by
    ext q
    simp only [mem_union, mem_univ, iff_true, S, B, mem_compl_iff, mem_ofPred_eq]
    by_cases h : q.val ∈ segment k ∧ q.val.1 ≤ 2
    · exact Or.inl h
    · exact Or.inr fun h' ↦ h ⟨h'.1, h'.2.2.le⟩
  rw [← continuousOn_univ, ← hcov]
  refine ContinuousOn.union_of_isClosed ?_ ?_ hS_closed hB_closed
  · rw [IsInducing.subtypeVal.continuousOn_iff]
    have hφx : Continuous (fun q : NestedAngles ↦ φ q.val.1) :=
      φ.continuous.comp (continuous_fst.comp continuous_subtypeVal)
    have hcontS : ContinuousOn (fun q : NestedAngles ↦
        (φ q.val.1, 1 - φ q.val.1 / ((k : ℝ) + 2))) S :=
      (hφx.prodMk (continuous_const.sub (hφx.div_const ((k : ℝ) + 2)))).continuousOn
    exact hcontS.congr fun q hq ↦ segHomeoFun_of_mem hk φ hmaps hq
  · refine continuousOn_id.congr fun q hq ↦ ?_
    by_cases hS : q.val ∈ segment k ∧ q.val.1 ≤ 2
    · have hnot : ¬ (0 < q.val.1 ∧ q.val.1 < 2) := fun h' ↦ hq ⟨hS.1, h'⟩
      have heq02 : q.val.1 = 0 ∨ q.val.1 = 2 := by
        rcases eq_or_lt_of_le hS.1.1 with h' | h'
        · exact Or.inl h'.symm
        · rcases eq_or_lt_of_le hS.2 with h'' | h''
          · exact Or.inr h''
          · exact (hnot ⟨h', h''⟩).elim
      apply Subtype.ext
      rw [segHomeoFun_of_mem hk φ hmaps hS]
      apply Prod.ext
      · rcases heq02 with h' | h' <;> simp [h', h0, h2]
      · rcases heq02 with h' | h'
        · simp [h', h0, hS.1.2.2]
        · simp [h', h2, hS.1.2.2]
    · exact segHomeoFun_of_notMem hk φ hmaps hS

private noncomputable def segHomeo {k : ℕ} (hk : 2 ≤ k) (φ : ℝ ≃ₜ ℝ)
    (hmaps : ∀ x ∈ Icc (0 : ℝ) 2, φ x ∈ Icc (0 : ℝ) 2)
    (hsymm_maps : ∀ x ∈ Icc (0 : ℝ) 2, φ.symm x ∈ Icc (0 : ℝ) 2)
    (h0 : φ 0 = 0) (h2 : φ 2 = 2) : NestedAngles ≃ₜ NestedAngles where
  toFun := segHomeoFun k hk φ hmaps
  invFun := segHomeoFun k hk φ.symm hsymm_maps
  left_inv q := by
    by_cases hq : q.val ∈ segment k ∧ q.val.1 ≤ 2
    · have hval := segHomeoFun_of_mem hk φ hmaps hq
      have hmem : (segHomeoFun k hk φ hmaps q).val ∈ segment k ∧
          (segHomeoFun k hk φ hmaps q).val.1 ≤ 2 := by
        have hk2 : (2 : ℝ) ≤ (k : ℝ) := by exact_mod_cast hk
        rw [hval]
        exact ⟨⟨(hmaps q.val.1 ⟨hq.1.1, hq.2⟩).1,
          (hmaps q.val.1 ⟨hq.1.1, hq.2⟩).2.trans (by linarith), rfl⟩,
          (hmaps q.val.1 ⟨hq.1.1, hq.2⟩).2⟩
      apply Subtype.ext
      rw [segHomeoFun_of_mem hk φ.symm hsymm_maps hmem, hval]
      apply Prod.ext
      · exact φ.symm_apply_apply q.val.1
      · dsimp only; rw [φ.symm_apply_apply q.val.1, hq.1.2.2]
    · rw [segHomeoFun_of_notMem hk φ hmaps hq, segHomeoFun_of_notMem hk φ.symm hsymm_maps hq]
  right_inv q := by
    by_cases hq : q.val ∈ segment k ∧ q.val.1 ≤ 2
    · have hval := segHomeoFun_of_mem hk φ.symm hsymm_maps hq
      have hmem : (segHomeoFun k hk φ.symm hsymm_maps q).val ∈ segment k ∧
          (segHomeoFun k hk φ.symm hsymm_maps q).val.1 ≤ 2 := by
        have hk2 : (2 : ℝ) ≤ (k : ℝ) := by exact_mod_cast hk
        rw [hval]
        exact ⟨⟨(hsymm_maps q.val.1 ⟨hq.1.1, hq.2⟩).1,
          (hsymm_maps q.val.1 ⟨hq.1.1, hq.2⟩).2.trans (by linarith), rfl⟩,
          (hsymm_maps q.val.1 ⟨hq.1.1, hq.2⟩).2⟩
      apply Subtype.ext
      rw [segHomeoFun_of_mem hk φ hmaps hmem, hval]
      apply Prod.ext
      · exact φ.apply_symm_apply q.val.1
      · dsimp only; rw [φ.apply_symm_apply q.val.1, hq.1.2.2]
    · rw [segHomeoFun_of_notMem hk φ.symm hsymm_maps hq, segHomeoFun_of_notMem hk φ hmaps hq]
  continuous_toFun := continuous_segHomeoFun hk φ hmaps h0 h2
  continuous_invFun := continuous_segHomeoFun hk φ.symm hsymm_maps
    (φ.injective (by rw [Homeomorph.apply_symm_apply, h0]))
    (φ.injective (by rw [Homeomorph.apply_symm_apply, h2]))

private lemma exists_gap_below_one_of_compact {K : Set NestedAngles} (hK : IsCompact K)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ δ > 0, ∀ q ∈ K, ε / 2 ≤ q.val.1 → q.val.1 ≤ 2 → q.val.2 ≤ 1 - δ := by
  let K' : Set NestedAngles := K ∩ {q | ε / 2 ≤ q.val.1 ∧ q.val.1 ≤ 2}
  have hK' : IsCompact K' :=
    hK.inter_right ((isClosed_le continuous_const (continuous_fst.comp continuous_subtypeVal)).inter
      (isClosed_le (continuous_fst.comp continuous_subtypeVal) continuous_const))
  by_cases hne : K'.Nonempty
  · obtain ⟨q₀, hq₀, hmax⟩ := hK'.exists_isMaxOn hne
      (continuous_snd.comp continuous_subtypeVal).continuousOn
    have hlt1 : q₀.val.2 < 1 := by
      rcases q₀.property with h | h0
      · obtain ⟨j, hj⟩ := mem_iUnion.mp h
        rcases hj with ⟨_, _, hj2⟩ | ⟨_, hj2⟩
        · have hpos : 0 < q₀.val.1 := lt_of_lt_of_le (by positivity) hq₀.2.1
          have hdiv : 0 < q₀.val.1 / ((j : ℝ) + 2) := div_pos hpos (by positivity)
          linarith
        · have hle : (1 : ℝ) / ((j : ℝ) + 2) ≤ 1 / 2 :=
            one_div_le_one_div_of_le (by norm_num) (by linarith [Nat.cast_nonneg (α := ℝ) j])
          linarith
      · have : q₀.val.2 = 0 := h0
        linarith
    refine ⟨1 - q₀.val.2, by linarith, fun q hqK h1 h2 ↦ ?_⟩
    have hle : q.val.2 ≤ q₀.val.2 := hmax ⟨hqK, h1, h2⟩
    linarith
  · exact ⟨1, zero_lt_one, fun q hqK h1 h2 ↦ (hne ⟨q, hqK, h1, h2⟩).elim⟩

end NestedAnglesHomeo

open NestedAngles TopologistsSineCurveHomeo NestedAnglesHomeo in
/-- `NestedAngles` does not have a compact-open topological homeomorphism group: inversion is
discontinuous at the identity because a piecewise-linear homeomorphism supported on `[0, 2]` along
a single high segment `S_{m + 3}` can stay arbitrarily close to the identity on any compact set
while pulling a convergent sequence near the apex `(0, 1)` out to abscissa `1`. -/
theorem nestedAngles_not_compactOpenHomeoGroup : ¬CompactOpenHomeoGroup NestedAngles := by
  intro hco
  let pSeq : ℕ → NestedAngles := fun m ↦
    segPt (m + 2) (1 / ((m : ℝ) + 3)) (by positivity) (by
      have hm : (0 : ℝ) ≤ (m : ℝ) := Nat.cast_nonneg m
      have h1 : (1 : ℝ) / ((m : ℝ) + 3) ≤ 1 :=
        (div_le_one (by linarith)).mpr (by linarith)
      push_cast; linarith)
  have hp_tendsto : Tendsto pSeq atTop (𝓝 NestedAngles.apex) := by
    rw [tendsto_subtype_rng]
    have hx_t : Tendsto (fun m : ℕ ↦ 1 / ((m : ℝ) + 3)) atTop (𝓝 0) :=
      tendsto_const_nhds.div_atTop (tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds)
    have hdiv_t : Tendsto (fun m : ℕ ↦ (1 / ((m : ℝ) + 3)) / (((m + 2 : ℕ) : ℝ) + 2))
        atTop (𝓝 0) := by
      have hden : Tendsto (fun m : ℕ ↦ (((m + 2 : ℕ) : ℝ) + 2)) atTop atTop :=
        (tendsto_natCast_atTop_atTop.atTop_add (tendsto_const_nhds (x := (4 : ℝ)))).congr
          fun m ↦ by push_cast; ring
      simpa using hx_t.div_atTop hden
    have hy_t : Tendsto (fun m : ℕ ↦ 1 - (1 / ((m : ℝ) + 3)) / (((m + 2 : ℕ) : ℝ) + 2))
        atTop (𝓝 1) := by
      simpa using tendsto_const_nhds.sub hdiv_t
    exact hx_t.prodMk_nhds hy_t
  let K₀ : Set NestedAngles := insert NestedAngles.apex (range pSeq)
  have hK₀ : IsCompact K₀ := hp_tendsto.isCompact_insert_range
  let U₀ : Set NestedAngles := {q : NestedAngles | q.val.1 < 1 / 2}
  have hU₀ : IsOpen U₀ := isOpen_lt (continuous_fst.comp continuous_subtypeVal) continuous_const
  have hK₀U₀ : K₀ ⊆ U₀ := by
    rintro q (rfl | ⟨m, rfl⟩)
    · change (0 : ℝ) < 1 / 2; norm_num
    · change (1 : ℝ) / ((m : ℝ) + 3) < 1 / 2
      exact one_div_lt_one_div_of_lt (by norm_num) (by linarith [Nat.cast_nonneg (α := ℝ) m])
  obtain ⟨K, V, hK, hV, hapexV, hctrl⟩ :=
    exists_compactOpenControl_of_compactOpenHomeoGroup_symm NestedAngles.apex hK₀ hU₀ hK₀U₀
  obtain ⟨ε₀, hε₀, hball⟩ := Metric.isOpen_iff.mp hV NestedAngles.apex hapexV
  let ε : ℝ := min ε₀ (1 / 2)
  have hε : 0 < ε := lt_min hε₀ (by norm_num)
  obtain ⟨δ, hδ, hKgap⟩ := exists_gap_below_one_of_compact hK hε
  obtain ⟨m, hm⟩ := exists_nat_gt (max (2 / δ) (2 / ε))
  let k : ℕ := m + 2
  have hk2 : 2 ≤ k := by omega
  let v' : ℝ := 1 / ((m : ℝ) + 3)
  have hv'_pos : 0 < v' := by dsimp [v']; positivity
  have hv'_lt1 : v' < 1 := by
    dsimp [v']; exact (div_lt_one (by positivity)).mpr (by linarith [Nat.cast_nonneg (α := ℝ) m])
  have hv'_lt2 : v' < 2 := by linarith
  have h2_div_lt_δ : 2 / ((k : ℝ) + 2) < δ := by
    have hm1 : 2 / δ < (m : ℝ) := lt_of_le_of_lt (le_max_left _ _) hm
    have hk_eq : (k : ℝ) + 2 = (m : ℝ) + 4 := by dsimp [k]; push_cast; ring
    rw [hk_eq, div_lt_iff₀ (by positivity)]
    have h1 := mul_lt_mul_of_pos_right hm1 hδ
    rw [div_mul_cancel₀ _ hδ.ne'] at h1
    nlinarith
  let φ : ℝ ≃ₜ ℝ := bumpHomeo (u := 0) (v := 1) (w := 2) (v' := v')
    zero_lt_one one_lt_two hv'_pos hv'_lt2
  have hφ_mono : StrictMono φ := strictMono_bumpFun zero_lt_one one_lt_two hv'_pos hv'_lt2
  have hφ_0 : φ 0 = 0 := bumpFun_of_le le_rfl
  have hφ_2 : φ 2 = 2 := bumpFun_of_ge zero_lt_one one_lt_two le_rfl
  have hφ_maps : ∀ x ∈ Icc (0 : ℝ) 2, φ x ∈ Icc (0 : ℝ) 2 := fun x hx ↦
    ⟨hφ_0 ▸ hφ_mono.monotone hx.1, hφ_2 ▸ hφ_mono.monotone hx.2⟩
  have hφ_symm_mono : StrictMono φ.symm := fun x y hxy ↦ by
    by_contra hle; push Not at hle
    have := hφ_mono.monotone hle
    rw [Homeomorph.apply_symm_apply, Homeomorph.apply_symm_apply] at this
    linarith
  have hφ_symm_0 : φ.symm 0 = 0 := φ.injective (by rw [Homeomorph.apply_symm_apply, hφ_0])
  have hφ_symm_2 : φ.symm 2 = 2 := φ.injective (by rw [Homeomorph.apply_symm_apply, hφ_2])
  have hφ_symm_maps : ∀ x ∈ Icc (0 : ℝ) 2, φ.symm x ∈ Icc (0 : ℝ) 2 := fun x hx ↦
    ⟨hφ_symm_0 ▸ hφ_symm_mono.monotone hx.1, hφ_symm_2 ▸ hφ_symm_mono.monotone hx.2⟩
  let h : NestedAngles ≃ₜ NestedAngles := segHomeo hk2 φ hφ_maps hφ_symm_maps hφ_0 hφ_2
  have hmaps : MapsTo h.symm K₀ U₀ := by
    refine hctrl h fun q hqK ↦ ?_
    classical
    by_cases hq : q.val ∈ segment k ∧ q.val.1 ≤ 2
    · right
      have hq_lt_half : q.val.1 < ε / 2 := by
        by_contra hge; push Not at hge
        have hgap := hKgap q hqK hge hq.2
        have hq2_ge : 1 - 2 / ((k : ℝ) + 2) ≤ q.val.2 := by
          rw [hq.1.2.2]
          have : q.val.1 / ((k : ℝ) + 2) ≤ 2 / ((k : ℝ) + 2) :=
            div_le_div_of_nonneg_right hq.2 (by positivity)
          linarith
        linarith
      have hφ_le_self : φ q.val.1 ≤ q.val.1 := by
        by_cases h0 : q.val.1 ≤ 0
        · rw [le_antisymm h0 hq.1.1, hφ_0]
        · push Not at h0
          have hle1 : q.val.1 ≤ 1 := by linarith [min_le_right ε₀ (1 / 2 : ℝ)]
          change bumpFun 0 1 2 v' q.val.1 ≤ q.val.1
          simp only [bumpFun, not_le.mpr h0, hle1, ↓reduceIte, sub_zero, div_one, zero_add]
          nlinarith
      have hqV : q ∈ V := by
        apply hball
        rw [Metric.mem_ball, Subtype.dist_eq, Prod.dist_eq]
        have h1 : dist q.val.1 (0 : ℝ) < ε₀ := by
          rw [Real.dist_eq, sub_zero, abs_of_nonneg hq.1.1]
          linarith [min_le_left ε₀ (1 / 2 : ℝ)]
        have h2 : dist q.val.2 (1 : ℝ) < ε₀ := by
          rw [Real.dist_eq, hq.1.2.2, show 1 - q.val.1 / ((k : ℝ) + 2) - 1 =
            -(q.val.1 / ((k : ℝ) + 2)) by ring, abs_neg,
            abs_of_nonneg (div_nonneg hq.1.1 (by positivity))]
          have hdiv : q.val.1 / ((k : ℝ) + 2) ≤ q.val.1 :=
            div_le_self hq.1.1 (by linarith [Nat.cast_nonneg (α := ℝ) k])
          linarith [min_le_left ε₀ (1 / 2 : ℝ)]
        exact max_lt h1 h2
      have hhqV : h q ∈ V := by
        apply hball
        rw [Metric.mem_ball, Subtype.dist_eq, Prod.dist_eq]
        have hval : (h q).val = (φ q.val.1, 1 - φ q.val.1 / ((k : ℝ) + 2)) := by
          simp [h, segHomeo, segHomeoFun, segPt, hq]
        rw [hval]
        have hφ_nonneg : 0 ≤ φ q.val.1 := (hφ_maps q.val.1 ⟨hq.1.1, hq.2⟩).1
        have h1 : dist (φ q.val.1) (0 : ℝ) < ε₀ := by
          rw [Real.dist_eq, sub_zero, abs_of_nonneg hφ_nonneg]
          linarith [min_le_left ε₀ (1 / 2 : ℝ)]
        have h2 : dist (1 - φ q.val.1 / ((k : ℝ) + 2)) (1 : ℝ) < ε₀ := by
          rw [Real.dist_eq, show 1 - φ q.val.1 / ((k : ℝ) + 2) - 1 =
            -(φ q.val.1 / ((k : ℝ) + 2)) by ring, abs_neg,
            abs_of_nonneg (div_nonneg hφ_nonneg (by positivity))]
          have hdiv : φ q.val.1 / ((k : ℝ) + 2) ≤ φ q.val.1 :=
            div_le_self hφ_nonneg (by linarith [Nat.cast_nonneg (α := ℝ) k])
          linarith [min_le_left ε₀ (1 / 2 : ℝ)]
        exact max_lt h1 h2
      exact ⟨hqV, hhqV⟩
    · left
      simp [h, segHomeo, segHomeoFun, hq]
  -- Yet `h.symm (pSeq m) = segPt k 1`, which has first coordinate `1 ≥ 1 / 2`.
  have hpm_K₀ : pSeq m ∈ K₀ := Or.inr ⟨m, rfl⟩
  have hsymm_mem : h.symm (pSeq m) ∈ U₀ := hmaps hpm_K₀
  let q₁ : NestedAngles := segPt k 1 zero_le_one (by linarith [Nat.cast_nonneg (α := ℝ) k])
  have hhq₁ : h q₁ = pSeq m := by
    have hq₁_mem : q₁.val ∈ segment k ∧ q₁.val.1 ≤ 2 := by
      dsimp [q₁, segPt]
      exact ⟨⟨zero_le_one, by linarith [Nat.cast_nonneg (α := ℝ) k], rfl⟩, by norm_num⟩
    have hφ1 : φ 1 = v' := bumpFun_at_mid zero_lt_one
    apply Subtype.ext
    rw [show (h q₁).val = (segHomeoFun k hk2 φ hφ_maps q₁).val from rfl,
      segHomeoFun_of_mem hk2 φ hφ_maps hq₁_mem]
    dsimp [q₁, segPt, pSeq]
    rw [hφ1]
  have hsymm_eq : h.symm (pSeq m) = q₁ := by
    rw [← hhq₁, Homeomorph.symm_apply_apply]
  rw [hsymm_eq] at hsymm_mem
  have hlt_half : (1 : ℝ) < 1 / 2 := hsymm_mem
  linarith

end TopologyByExample

end

end _Consolidated_011

-- Source: TopologyByExample.Theorems.HomeomorphismGroupOperators
section _Consolidated_012

/-!
# Operator transfer theorems for homeomorphism group properties

This file proves transfer and obstruction theorems for homeomorphism-group properties across
disjoint sums (`X ⊕ Y`), finite products (`X × Y`), and countable powers (`ℕ → X`), including
the general invariant-summand product decomposition `Homeo(X ⊕ Y) ≃ₜ Homeo(X) × Homeo(Y)` when
every autohomeomorphism preserves each summand.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.HomeoGroups

universe u v

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-! ### Sum embeddings `Homeo(X) ↪ Homeo(X ⊕ Y)` -/

/-- Extend `h : X ≃ₜ X` by the identity on `Y` to an autohomeomorphism of `X ⊕ Y`. -/
def sumMapLeft (h : X ≃ₜ X) : (X ⊕ Y) ≃ₜ (X ⊕ Y) :=
  h.sumCongr (Homeomorph.refl Y)

/-- Extend `k : Y ≃ₜ Y` by the identity on `X` to an autohomeomorphism of `X ⊕ Y`. -/
def sumMapRight (k : Y ≃ₜ Y) : (X ⊕ Y) ≃ₜ (X ⊕ Y) :=
  (Homeomorph.refl X).sumCongr k

@[simp] theorem sumMapLeft_inl (h : X ≃ₜ X) (x : X) :
    sumMapLeft (Y := Y) h (Sum.inl x) = Sum.inl (h x) := rfl

@[simp] theorem sumMapLeft_inr (h : X ≃ₜ X) (y : Y) :
    sumMapLeft (Y := Y) h (Sum.inr y) = Sum.inr y := rfl

@[simp] theorem sumMapRight_inl (k : Y ≃ₜ Y) (x : X) :
    sumMapRight (X := X) k (Sum.inl x) = Sum.inl x := rfl

@[simp] theorem sumMapRight_inr (k : Y ≃ₜ Y) (y : Y) :
    sumMapRight (X := X) k (Sum.inr y) = Sum.inr (k y) := rfl

theorem sumMapLeft_injective : Injective (sumMapLeft (X := X) (Y := Y)) := by
  intro f g h
  ext x
  have := congrArg (fun k : (X ⊕ Y) ≃ₜ (X ⊕ Y) ↦ k (Sum.inl x)) h
  exact Sum.inl_injective this

theorem sumMapRight_injective : Injective (sumMapRight (X := X) (Y := Y)) := by
  intro f g h
  ext y
  have := congrArg (fun k : (X ⊕ Y) ≃ₜ (X ⊕ Y) ↦ k (Sum.inr y)) h
  exact Sum.inr_injective this

/-- `StronglyLocallyHomogeneousSpace` holds on `X ⊕ Y` iff it holds on both `X` and `Y`. -/
theorem sum_slh_iff :
    StronglyLocallyHomogeneousSpace (X ⊕ Y) ↔
      StronglyLocallyHomogeneousSpace X ∧ StronglyLocallyHomogeneousSpace Y := by
  have hinl : IsOpenEmbedding (Sum.inl : X → X ⊕ Y) := IsOpenEmbedding.inl
  have hinr : IsOpenEmbedding (Sum.inr : Y → X ⊕ Y) := IsOpenEmbedding.inr
  constructor
  · intro _
    constructor
    · refine ⟨fun x W hWo hxW ↦ ?_⟩
      obtain ⟨U, hUo, hxU, hUW, hU⟩ := StronglyLocallyHomogeneousSpace.out (Sum.inl x : X ⊕ Y)
        (Sum.inl '' W) (hinl.isOpenMap W hWo) ⟨x, hxW, rfl⟩
      refine ⟨Sum.inl ⁻¹' U, hUo.preimage continuous_inl, hxU, ?_, ?_⟩
      · intro z hz
        obtain ⟨w, hwW, hweq⟩ := hUW hz
        exact Sum.inl_injective hweq ▸ hwW
      · intro a ha b hb
        obtain ⟨h, hab, hfix⟩ := hU (Sum.inl a) ha (Sum.inl b) hb
        have hmem_inl : ∀ z : X, ∃ w : X, h (Sum.inl z) = Sum.inl w := fun z ↦ by
          by_cases hz : Sum.inl z ∈ U
          · obtain ⟨w, _, hw⟩ := hUW (by
              by_contra hnot
              have h1 := hfix (h (Sum.inl z)) hnot
              have h2 : h (Sum.inl z) = Sum.inl z := h.injective h1
              rw [h2] at hnot
              exact hnot hz)
            exact ⟨w, hw.symm⟩
          · exact ⟨z, hfix (Sum.inl z) hz⟩
        have hmem_symm : ∀ z : X, ∃ w : X, h.symm (Sum.inl z) = Sum.inl w := fun z ↦ by
          by_cases hz : Sum.inl z ∈ U
          · have h1 : h.symm (Sum.inl z) ∈ U := by
              by_contra hnot
              have h2 := hfix (h.symm (Sum.inl z)) hnot
              rw [h.apply_symm_apply] at h2
              rw [← h2] at hnot
              exact hnot hz
            obtain ⟨w, _, hw⟩ := hUW h1
            exact ⟨w, hw.symm⟩
          · have h1 : h (Sum.inl z) = Sum.inl z := hfix (Sum.inl z) hz
            refine ⟨z, ?_⟩
            have h2 := congrArg h.symm h1
            simpa using h2.symm
        choose f hf using hmem_inl
        choose g hg using hmem_symm
        have hfg : LeftInverse g f := fun z ↦
          Sum.inl_injective (by rw [← hg, ← hf, h.symm_apply_apply])
        have hgf : RightInverse g f := fun z ↦
          Sum.inl_injective (by rw [← hf, ← hg, h.apply_symm_apply])
        have hfcont : Continuous f := hinl.continuous_iff.2
          (by convert h.continuous.comp continuous_inl using 1; funext z; exact (hf z).symm)
        have hgcont : Continuous g := hinl.continuous_iff.2
          (by convert h.symm.continuous.comp continuous_inl using 1; funext z; exact (hg z).symm)
        refine ⟨⟨⟨f, g, hfg, hgf⟩, hfcont, hgcont⟩, Sum.inl_injective ((hf a).symm.trans hab),
          fun z hz ↦ Sum.inl_injective ((hf z).symm.trans (hfix (Sum.inl z) hz))⟩
    · refine ⟨fun y W hWo hyW ↦ ?_⟩
      obtain ⟨U, hUo, hyU, hUW, hU⟩ := StronglyLocallyHomogeneousSpace.out (Sum.inr y : X ⊕ Y)
        (Sum.inr '' W) (hinr.isOpenMap W hWo) ⟨y, hyW, rfl⟩
      refine ⟨Sum.inr ⁻¹' U, hUo.preimage continuous_inr, hyU, ?_, ?_⟩
      · intro z hz
        obtain ⟨w, hwW, hweq⟩ := hUW hz
        exact Sum.inr_injective hweq ▸ hwW
      · intro a ha b hb
        obtain ⟨h, hab, hfix⟩ := hU (Sum.inr a) ha (Sum.inr b) hb
        have hmem_inr : ∀ z : Y, ∃ w : Y, h (Sum.inr z) = Sum.inr w := fun z ↦ by
          by_cases hz : Sum.inr z ∈ U
          · obtain ⟨w, _, hw⟩ := hUW (by
              by_contra hnot
              have h1 := hfix (h (Sum.inr z)) hnot
              have h2 : h (Sum.inr z) = Sum.inr z := h.injective h1
              rw [h2] at hnot
              exact hnot hz)
            exact ⟨w, hw.symm⟩
          · exact ⟨z, hfix (Sum.inr z) hz⟩
        have hmem_symm : ∀ z : Y, ∃ w : Y, h.symm (Sum.inr z) = Sum.inr w := fun z ↦ by
          by_cases hz : Sum.inr z ∈ U
          · have h1 : h.symm (Sum.inr z) ∈ U := by
              by_contra hnot
              have h2 := hfix (h.symm (Sum.inr z)) hnot
              rw [h.apply_symm_apply] at h2
              rw [← h2] at hnot
              exact hnot hz
            obtain ⟨w, _, hw⟩ := hUW h1
            exact ⟨w, hw.symm⟩
          · have h1 : h (Sum.inr z) = Sum.inr z := hfix (Sum.inr z) hz
            refine ⟨z, ?_⟩
            have h2 := congrArg h.symm h1
            simpa using h2.symm
        choose f hf using hmem_inr
        choose g hg using hmem_symm
        have hfg : LeftInverse g f := fun z ↦
          Sum.inr_injective (by rw [← hg, ← hf, h.symm_apply_apply])
        have hgf : RightInverse g f := fun z ↦
          Sum.inr_injective (by rw [← hf, ← hg, h.apply_symm_apply])
        have hfcont : Continuous f := hinr.continuous_iff.2
          (by convert h.continuous.comp continuous_inr using 1; funext z; exact (hf z).symm)
        have hgcont : Continuous g := hinr.continuous_iff.2
          (by convert h.symm.continuous.comp continuous_inr using 1; funext z; exact (hg z).symm)
        refine ⟨⟨⟨f, g, hfg, hgf⟩, hfcont, hgcont⟩, Sum.inr_injective ((hf a).symm.trans hab),
          fun z hz ↦ Sum.inr_injective ((hf z).symm.trans (hfix (Sum.inr z) hz))⟩
  · rintro ⟨_, _⟩
    refine ⟨fun z W hWo hzW ↦ ?_⟩
    cases z with
    | inl x =>
      obtain ⟨U, hUo, hxU, hUW, hU⟩ :=
        StronglyLocallyHomogeneousSpace.out x (Sum.inl ⁻¹' W) (hWo.preimage continuous_inl) hzW
      refine ⟨Sum.inl '' U, hinl.isOpenMap U hUo, ⟨x, hxU, rfl⟩,
        image_subset_iff.2 hUW, ?_⟩
      rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
      obtain ⟨h, hab, hfix⟩ := hU a ha b hb
      refine ⟨sumMapLeft (Y := Y) h, by rw [sumMapLeft_inl, hab], fun w hw ↦ ?_⟩
      cases w with
      | inl x' =>
        have hx' : x' ∉ U := fun hmem ↦ hw ⟨x', hmem, rfl⟩
        rw [sumMapLeft_inl, hfix x' hx']
      | inr y' => rfl
    | inr y =>
      obtain ⟨U, hUo, hyU, hUW, hU⟩ :=
        StronglyLocallyHomogeneousSpace.out y (Sum.inr ⁻¹' W) (hWo.preimage continuous_inr) hzW
      refine ⟨Sum.inr '' U, hinr.isOpenMap U hUo, ⟨y, hyU, rfl⟩,
        image_subset_iff.2 hUW, ?_⟩
      rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
      obtain ⟨h, hab, hfix⟩ := hU a ha b hb
      refine ⟨sumMapRight (X := X) h, by rw [sumMapRight_inr, hab], fun w hw ↦ ?_⟩
      cases w with
      | inl x' => rfl
      | inr y' =>
        have hy' : y' ∉ U := fun hmem ↦ hw ⟨y', hmem, rfl⟩
        rw [sumMapRight_inr, hfix y' hy']

/-- If both `X` and `Y` have open homeomorphism orbits, so does `X ⊕ Y`. -/
theorem sum_openOrbits [OpenOrbitsSpace X] [OpenOrbitsSpace Y] : OpenOrbitsSpace (X ⊕ Y) := by
  have hinl : IsOpenEmbedding (Sum.inl : X → X ⊕ Y) := IsOpenEmbedding.inl
  have hinr : IsOpenEmbedding (Sum.inr : Y → X ⊕ Y) := IsOpenEmbedding.inr
  refine ⟨fun z ↦ isOpen_iff_mem_nhds.2 fun w ⟨h, hh⟩ ↦ ?_⟩
  cases w with
  | inl x =>
    have hUo : IsOpen (Sum.inl '' {x' : X | ∃ k : X ≃ₜ X, k x = x'}) :=
      hinl.isOpenMap _ (OpenOrbitsSpace.out x)
    refine mem_nhds_iff.2 ⟨_, ?_, hUo, ⟨x, ⟨Homeomorph.refl X, rfl⟩, rfl⟩⟩
    rintro _ ⟨x', ⟨k, rfl⟩, rfl⟩
    exact ⟨h.trans (sumMapLeft (Y := Y) k), by simp [hh]⟩
  | inr y =>
    have hUo : IsOpen (Sum.inr '' {y' : Y | ∃ k : Y ≃ₜ Y, k y = y'}) :=
      hinr.isOpenMap _ (OpenOrbitsSpace.out y)
    refine mem_nhds_iff.2 ⟨_, ?_, hUo, ⟨y, ⟨Homeomorph.refl Y, rfl⟩, rfl⟩⟩
    rintro _ ⟨y', ⟨k, rfl⟩, rfl⟩
    exact ⟨h.trans (sumMapRight (X := X) k), by simp [hh]⟩

/-- If both `X` and `Y` have finitely many homeomorphism orbits, so does `X ⊕ Y`. -/
theorem sum_finitelyManyOrbits [FinitelyManyOrbitsSpace X] [FinitelyManyOrbitsSpace Y] :
    FinitelyManyOrbitsSpace (X ⊕ Y) := by
  rw [finitelyManyOrbitsSpace_iff_exists_finite_set] at *
  obtain ⟨S₁, hS₁fin, hS₁cov⟩ := ‹∃ S : Set X, _›
  obtain ⟨S₂, hS₂fin, hS₂cov⟩ := ‹∃ S : Set Y, _›
  refine ⟨Sum.inl '' S₁ ∪ Sum.inr '' S₂, (hS₁fin.image _).union (hS₂fin.image _), fun z ↦ ?_⟩
  cases z with
  | inl x =>
    obtain ⟨s, hs, h, hh⟩ := hS₁cov x
    exact ⟨Sum.inl s, Or.inl ⟨s, hs, rfl⟩, sumMapLeft (Y := Y) h, by rw [sumMapLeft_inl, hh]⟩
  | inr y =>
    obtain ⟨s, hs, h, hh⟩ := hS₂cov y
    exact ⟨Sum.inr s, Or.inr ⟨s, hs, rfl⟩, sumMapRight (X := X) h, by rw [sumMapRight_inr, hh]⟩

/-- `FiniteHomeomorphismGroup (X ⊕ Y)` reflects to both summands. -/
theorem sum_finiteHomeo_reflects [FiniteHomeomorphismGroup (X ⊕ Y)] :
    FiniteHomeomorphismGroup X ∧ FiniteHomeomorphismGroup Y := by
  have := FiniteHomeomorphismGroup.out (X := X ⊕ Y)
  exact
    ⟨⟨Finite.of_injective (sumMapLeft (X := X) (Y := Y))
        (sumMapLeft_injective (X := X) (Y := Y))⟩,
     ⟨Finite.of_injective (sumMapRight (X := X) (Y := Y))
        (sumMapRight_injective (X := X) (Y := Y))⟩⟩

/-- `CountableHomeomorphismGroup (X ⊕ Y)` reflects to both summands. -/
theorem sum_countableHomeo_reflects [CountableHomeomorphismGroup (X ⊕ Y)] :
    CountableHomeomorphismGroup X ∧ CountableHomeomorphismGroup Y := by
  have := CountableHomeomorphismGroup.out (X := X ⊕ Y)
  exact ⟨⟨(sumMapLeft_injective (X := X) (Y := Y)).countable⟩,
    ⟨(sumMapRight_injective (X := X) (Y := Y)).countable⟩⟩

/-- `AbelianHomeomorphismGroup (X ⊕ Y)` reflects to both summands. -/
theorem sum_abelian_reflects [AbelianHomeomorphismGroup (X ⊕ Y)] :
    AbelianHomeomorphismGroup X ∧ AbelianHomeomorphismGroup Y := by
  constructor
  · refine ⟨fun f g ↦ sumMapLeft_injective (X := X) (Y := Y) ?_⟩
    have h := AbelianHomeomorphismGroup.out (sumMapLeft (Y := Y) f) (sumMapLeft (Y := Y) g)
    convert h using 1 <;> ext z <;> cases z <;> rfl
  · refine ⟨fun f g ↦ sumMapRight_injective (X := X) (Y := Y) ?_⟩
    have h := AbelianHomeomorphismGroup.out (sumMapRight (X := X) f) (sumMapRight (X := X) g)
    convert h using 1 <;> ext z <;> cases z <;> rfl

/-- `TorsionHomeomorphismGroup (X ⊕ Y)` reflects to both summands. -/
theorem sum_torsion_reflects [TorsionHomeomorphismGroup (X ⊕ Y)] :
    TorsionHomeomorphismGroup X ∧ TorsionHomeomorphismGroup Y := by
  constructor
  · refine ⟨fun f ↦ ?_⟩
    obtain ⟨n, hn, hiter⟩ := TorsionHomeomorphismGroup.out (sumMapLeft (Y := Y) f)
    refine ⟨n, hn, funext fun x ↦ Sum.inl_injective (β := Y) ?_⟩
    have hsemi : Semiconj (Sum.inl : X → X ⊕ Y) (f : X → X) (sumMapLeft (Y := Y) f) :=
      fun _ ↦ rfl
    calc
      Sum.inl ((f : X → X)^[n] x) = (sumMapLeft (Y := Y) f : X ⊕ Y → X ⊕ Y)^[n] (Sum.inl x) :=
        hsemi.iterate_right n x
      _ = Sum.inl x := congrFun hiter (Sum.inl x)
  · refine ⟨fun f ↦ ?_⟩
    obtain ⟨n, hn, hiter⟩ := TorsionHomeomorphismGroup.out (sumMapRight (X := X) f)
    refine ⟨n, hn, funext fun y ↦ Sum.inr_injective (α := X) ?_⟩
    have hsemi : Semiconj (Sum.inr : Y → X ⊕ Y) (f : Y → Y) (sumMapRight (X := X) f) :=
      fun _ ↦ rfl
    calc
      Sum.inr ((f : Y → Y)^[n] y) = (sumMapRight (X := X) f : X ⊕ Y → X ⊕ Y)^[n] (Sum.inr y) :=
        hsemi.iterate_right n y
      _ = Sum.inr y := congrFun hiter (Sum.inr y)

/-- If neither `X` nor `Y` has the homeomorphism fixed-point property, neither does `X ⊕ Y`. -/
theorem sum_not_hfpp_of_both (hX : ¬HomeomorphismFixedPointProperty X)
    (hY : ¬HomeomorphismFixedPointProperty Y) : ¬HomeomorphismFixedPointProperty (X ⊕ Y) := by
  have hx : ∃ f : X ≃ₜ X, ∀ x : X, f x ≠ x := by
    by_contra h; push Not at h; exact hX ⟨h⟩
  have hy : ∃ g : Y ≃ₜ Y, ∀ y : Y, g y ≠ y := by
    by_contra h; push Not at h; exact hY ⟨h⟩
  obtain ⟨f, hf⟩ := hx
  obtain ⟨g, hg⟩ := hy
  intro _
  obtain ⟨z, hz⟩ := HomeomorphismFixedPointProperty.out (f.sumCongr g)
  cases z with
  | inl x => exact hf x (Sum.inl_injective hz)
  | inr y => exact hg y (Sum.inr_injective hz)

/-! ### Invariant-summand product decomposition `Homeo(X ⊕ Y) ≃ Homeo(X) × Homeo(Y)` -/

/-- When every autohomeomorphism of `X ⊕ Y` preserves `range Sum.inl`, `Homeo(X ⊕ Y)` splits as
`Homeo(X) × Homeo(Y)`. -/
noncomputable def sumHomeoEquivProd
    (hinv : ∀ h : (X ⊕ Y) ≃ₜ (X ⊕ Y), h '' range Sum.inl = range Sum.inl) :
    ((X ⊕ Y) ≃ₜ (X ⊕ Y)) ≃ (X ≃ₜ X) × (Y ≃ₜ Y) :=
  let hL : ∀ (h : (X ⊕ Y) ≃ₜ (X ⊕ Y)) (x : X), ∃ x' : X, h (Sum.inl x) = Sum.inl x' :=
    fun h x ↦ by
      have : h (Sum.inl x) ∈ range Sum.inl := (hinv h) ▸ ⟨Sum.inl x, ⟨x, rfl⟩, rfl⟩
      obtain ⟨x', hx'⟩ := this
      exact ⟨x', hx'.symm⟩
  let hR : ∀ (h : (X ⊕ Y) ≃ₜ (X ⊕ Y)) (y : Y), ∃ y' : Y, h (Sum.inr y) = Sum.inr y' :=
    fun h y ↦ by
      cases hval : h (Sum.inr y) with
      | inl x' =>
        have hmem : Sum.inl x' ∈ h '' range Sum.inl := (hinv h).symm ▸ ⟨x', rfl⟩
        obtain ⟨z, ⟨x, rfl⟩, hzx⟩ := hmem
        have := h.injective (hzx.trans hval.symm)
        exact absurd this Sum.inl_ne_inr
      | inr y' => exact ⟨y', rfl⟩
  let restrictL (h : (X ⊕ Y) ≃ₜ (X ⊕ Y)) : X ≃ₜ X :=
    { toEquiv :=
        { toFun := fun x ↦ (hL h x).choose
          invFun := fun x ↦ (hL h.symm x).choose
          left_inv := fun x ↦ Sum.inl_injective (β := Y) (by
            have h1 := (hL h x).choose_spec
            have h2 := (hL h.symm (hL h x).choose).choose_spec
            rw [← h2, ← h1, h.symm_apply_apply])
          right_inv := fun x ↦ Sum.inl_injective (β := Y) (by
            have h1 := (hL h.symm x).choose_spec
            have h2 := (hL h (hL h.symm x).choose).choose_spec
            rw [← h2, ← h1, h.apply_symm_apply]) }
      continuous_toFun := (IsOpenEmbedding.inl (X := X) (Y := Y)).continuous_iff.2 (by
        convert h.continuous.comp continuous_inl using 1
        funext x
        exact ((hL h x).choose_spec).symm)
      continuous_invFun := (IsOpenEmbedding.inl (X := X) (Y := Y)).continuous_iff.2 (by
        convert h.symm.continuous.comp continuous_inl using 1
        funext x
        exact ((hL h.symm x).choose_spec).symm) }
  let restrictR (h : (X ⊕ Y) ≃ₜ (X ⊕ Y)) : Y ≃ₜ Y :=
    { toEquiv :=
        { toFun := fun y ↦ (hR h y).choose
          invFun := fun y ↦ (hR h.symm y).choose
          left_inv := fun y ↦ Sum.inr_injective (α := X) (by
            have h1 := (hR h y).choose_spec
            have h2 := (hR h.symm (hR h y).choose).choose_spec
            rw [← h2, ← h1, h.symm_apply_apply])
          right_inv := fun y ↦ Sum.inr_injective (α := X) (by
            have h1 := (hR h.symm y).choose_spec
            have h2 := (hR h (hR h.symm y).choose).choose_spec
            rw [← h2, ← h1, h.apply_symm_apply]) }
      continuous_toFun := (IsOpenEmbedding.inr (X := X) (Y := Y)).continuous_iff.2 (by
        convert h.continuous.comp continuous_inr using 1
        funext y
        exact ((hR h y).choose_spec).symm)
      continuous_invFun := (IsOpenEmbedding.inr (X := X) (Y := Y)).continuous_iff.2 (by
        convert h.symm.continuous.comp continuous_inr using 1
        funext y
        exact ((hR h.symm y).choose_spec).symm) }
  { toFun := fun h ↦ (restrictL h, restrictR h)
    invFun := fun p ↦ p.1.sumCongr p.2
    left_inv := fun h ↦ by
      ext z
      cases z with
      | inl x =>
        change Sum.inl (hL h x).choose = h (Sum.inl x)
        exact ((hL h x).choose_spec).symm
      | inr y =>
        change Sum.inr (hR h y).choose = h (Sum.inr y)
        exact ((hR h y).choose_spec).symm
    right_inv := fun ⟨f, g⟩ ↦ by
      apply Prod.ext
      · ext x
        change (hL (f.sumCongr g) x).choose = f x
        exact Sum.inl_injective ((hL (f.sumCongr g) x).choose_spec).symm
      · ext y
        change (hR (f.sumCongr g) y).choose = g y
        exact Sum.inr_injective ((hR (f.sumCongr g) y).choose_spec).symm }

theorem sumHomeoEquivProd_symm_apply
    (hinv : ∀ h : (X ⊕ Y) ≃ₜ (X ⊕ Y), h '' range Sum.inl = range Sum.inl)
    (p : (X ≃ₜ X) × (Y ≃ₜ Y)) :
    (sumHomeoEquivProd hinv).symm p = p.1.sumCongr p.2 := by
  rfl

theorem sumHomeoEquivProd_sumCongr
    (hinv : ∀ h : (X ⊕ Y) ≃ₜ (X ⊕ Y), h '' range Sum.inl = range Sum.inl)
    (f : X ≃ₜ X) (g : Y ≃ₜ Y) :
    sumHomeoEquivProd hinv (f.sumCongr g) = (f, g) := by
  rw [← sumHomeoEquivProd_symm_apply hinv (f, g)]
  exact (sumHomeoEquivProd hinv).apply_symm_apply (f, g)

/-- Under invariant summands, every autohomeomorphism of `X ⊕ Y` has the form `f.sumCongr g`. -/
theorem sum_exists_sumCongr_of_inv
    (hinv : ∀ h : (X ⊕ Y) ≃ₜ (X ⊕ Y), h '' range Sum.inl = range Sum.inl)
    (h : (X ⊕ Y) ≃ₜ (X ⊕ Y)) :
    ∃ (f : X ≃ₜ X) (g : Y ≃ₜ Y), h = f.sumCongr g :=
  ⟨(sumHomeoEquivProd hinv h).1, (sumHomeoEquivProd hinv h).2, by
    rw [← sumHomeoEquivProd_symm_apply hinv, Equiv.symm_apply_apply]⟩

/-- Under invariant summands, `FiniteHomeomorphismGroup (X ⊕ Y)` holds iff it holds on both. -/
theorem sum_finiteHomeo_of_inv
    (hinv : ∀ h : (X ⊕ Y) ≃ₜ (X ⊕ Y), h '' range Sum.inl = range Sum.inl)
    [FiniteHomeomorphismGroup X] [FiniteHomeomorphismGroup Y] :
    FiniteHomeomorphismGroup (X ⊕ Y) := by
  have := FiniteHomeomorphismGroup.out (X := X)
  have := FiniteHomeomorphismGroup.out (X := Y)
  exact ⟨Finite.of_equiv _ (sumHomeoEquivProd hinv).symm⟩

/-- Under invariant summands, `CountableHomeomorphismGroup (X ⊕ Y)` holds iff it holds on both. -/
theorem sum_countableHomeo_of_inv
    (hinv : ∀ h : (X ⊕ Y) ≃ₜ (X ⊕ Y), h '' range Sum.inl = range Sum.inl)
    [CountableHomeomorphismGroup X] [CountableHomeomorphismGroup Y] :
    CountableHomeomorphismGroup (X ⊕ Y) := by
  have := CountableHomeomorphismGroup.out (X := X)
  have := CountableHomeomorphismGroup.out (X := Y)
  exact ⟨Countable.of_equiv _ (sumHomeoEquivProd hinv).symm⟩

/-- Under invariant summands, `AbelianHomeomorphismGroup (X ⊕ Y)` holds iff it holds on both. -/
theorem sum_abelian_of_inv
    (hinv : ∀ h : (X ⊕ Y) ≃ₜ (X ⊕ Y), h '' range Sum.inl = range Sum.inl)
    [AbelianHomeomorphismGroup X] [AbelianHomeomorphismGroup Y] :
    AbelianHomeomorphismGroup (X ⊕ Y) := by
  refine ⟨fun h₁ h₂ ↦ ?_⟩
  obtain ⟨f₁, g₁, rfl⟩ := sum_exists_sumCongr_of_inv hinv h₁
  obtain ⟨f₂, g₂, rfl⟩ := sum_exists_sumCongr_of_inv hinv h₂
  ext z
  cases z with
  | inl x =>
    have hf := congrArg (fun k : X ≃ₜ X ↦ k x) (AbelianHomeomorphismGroup.out f₁ f₂)
    exact congrArg Sum.inl hf
  | inr y =>
    have hg := congrArg (fun k : Y ≃ₜ Y ↦ k y) (AbelianHomeomorphismGroup.out g₁ g₂)
    exact congrArg Sum.inr hg

/-- Under invariant summands, `TorsionHomeomorphismGroup (X ⊕ Y)` holds iff it holds on both. -/
theorem sum_torsion_of_inv
    (hinv : ∀ h : (X ⊕ Y) ≃ₜ (X ⊕ Y), h '' range Sum.inl = range Sum.inl)
    [TorsionHomeomorphismGroup X] [TorsionHomeomorphismGroup Y] :
    TorsionHomeomorphismGroup (X ⊕ Y) := by
  refine ⟨fun h ↦ ?_⟩
  obtain ⟨f, g, rfl⟩ := sum_exists_sumCongr_of_inv hinv h
  obtain ⟨m, hm, hfm⟩ := TorsionHomeomorphismGroup.out f
  obtain ⟨n, hn, hgn⟩ := TorsionHomeomorphismGroup.out g
  refine ⟨m * n, Nat.mul_pos hm hn, funext fun z ↦ ?_⟩
  cases z with
  | inl x =>
    have hsemi : Semiconj (Sum.inl : X → X ⊕ Y) (f : X → X) (f.sumCongr g) := fun _ ↦ rfl
    rw [← hsemi.iterate_right (m * n) x]
    have h1 : (f : X → X)^[m * n] x = x := by
      rw [Function.iterate_mul, hfm, Function.iterate_id]
      rfl
    exact congrArg Sum.inl h1
  | inr y =>
    have hsemi : Semiconj (Sum.inr : Y → X ⊕ Y) (g : Y → Y) (f.sumCongr g) := fun _ ↦ rfl
    rw [← hsemi.iterate_right (m * n) y]
    have h1 : (g : Y → Y)^[m * n] y = y := by
      rw [mul_comm, Function.iterate_mul, hgn, Function.iterate_id]
      rfl
    exact congrArg Sum.inr h1

/-- Under invariant summands, `HomeomorphismFixedPointProperty (X ⊕ Y)` holds whenever `X` has
it. -/
theorem sum_hfpp_of_left_of_inv
    (hinv : ∀ h : (X ⊕ Y) ≃ₜ (X ⊕ Y), h '' range Sum.inl = range Sum.inl)
    [HomeomorphismFixedPointProperty X] :
    HomeomorphismFixedPointProperty (X ⊕ Y) := by
  refine ⟨fun h ↦ ?_⟩
  obtain ⟨f, g, rfl⟩ := sum_exists_sumCongr_of_inv hinv h
  obtain ⟨x, hx⟩ := HomeomorphismFixedPointProperty.out f
  exact ⟨Sum.inl x, congrArg Sum.inl hx⟩

/-- Under invariant summands, `HomeomorphismFixedPointProperty (X ⊕ Y)` holds whenever `Y` has
it. -/
theorem sum_hfpp_of_right_of_inv
    (hinv : ∀ h : (X ⊕ Y) ≃ₜ (X ⊕ Y), h '' range Sum.inl = range Sum.inl)
    [HomeomorphismFixedPointProperty Y] :
    HomeomorphismFixedPointProperty (X ⊕ Y) := by
  refine ⟨fun h ↦ ?_⟩
  obtain ⟨f, g, rfl⟩ := sum_exists_sumCongr_of_inv hinv h
  obtain ⟨y, hy⟩ := HomeomorphismFixedPointProperty.out g
  exact ⟨Sum.inr y, congrArg Sum.inr hy⟩

/-- Under invariant summands, `RigidSpace (X ⊕ Y)` holds when both `X` and `Y` are rigid. -/
theorem sum_rigid_of_inv
    (hinv : ∀ h : (X ⊕ Y) ≃ₜ (X ⊕ Y), h '' range Sum.inl = range Sum.inl)
    [RigidSpace X] [RigidSpace Y] : RigidSpace (X ⊕ Y) := by
  refine ⟨fun h ↦ ?_⟩
  obtain ⟨f, g, rfl⟩ := sum_exists_sumCongr_of_inv hinv h
  rw [RigidSpace.out f, RigidSpace.out g]
  ext z
  cases z <;> rfl

/-- Under invariant summands with nonempty `X` and `Y`, `X ⊕ Y` is not homogeneous. -/
theorem sum_not_homogeneous_of_inv
    (hinv : ∀ h : (X ⊕ Y) ≃ₜ (X ⊕ Y), h '' range Sum.inl = range Sum.inl)
    [Nonempty X] [Nonempty Y] : ¬HomogeneousSpace (X ⊕ Y) := by
  intro _
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨y⟩ := ‹Nonempty Y›
  obtain ⟨h, hh⟩ := HomogeneousSpace.out (Sum.inl x : X ⊕ Y) (Sum.inr y)
  have hmem : Sum.inr y ∈ range (Sum.inl : X → X ⊕ Y) := by
    rw [← hinv h]
    exact ⟨Sum.inl x, ⟨x, rfl⟩, hh⟩
  obtain ⟨x', hx'⟩ := hmem
  exact Sum.inl_ne_inr hx'

/-- Under invariant summands, `FinitelyManyOrbitsSpace (X ⊕ Y)` reflects to both summands. -/
theorem sum_finitelyManyOrbits_reflects_of_inv
    (hinv : ∀ h : (X ⊕ Y) ≃ₜ (X ⊕ Y), h '' range Sum.inl = range Sum.inl)
    [FinitelyManyOrbitsSpace (X ⊕ Y)] :
    FinitelyManyOrbitsSpace X ∧ FinitelyManyOrbitsSpace Y := by
  rw [finitelyManyOrbitsSpace_iff_exists_finite_set, finitelyManyOrbitsSpace_iff_exists_finite_set]
  rw [finitelyManyOrbitsSpace_iff_exists_finite_set] at ‹FinitelyManyOrbitsSpace (X ⊕ Y)›
  obtain ⟨S, hSfin, hScov⟩ := ‹∃ S : Set (X ⊕ Y), _›
  constructor
  · refine ⟨Sum.inl ⁻¹' S, hSfin.preimage Sum.inl_injective.injOn, fun x ↦ ?_⟩
    obtain ⟨s, hs, h, hh⟩ := hScov (Sum.inl x)
    obtain ⟨f, g, rfl⟩ := sum_exists_sumCongr_of_inv hinv h
    cases s with
    | inl x₀ => exact ⟨x₀, hs, f, Sum.inl_injective hh⟩
    | inr y₀ => exact absurd hh Sum.inr_ne_inl
  · refine ⟨Sum.inr ⁻¹' S, hSfin.preimage Sum.inr_injective.injOn, fun y ↦ ?_⟩
    obtain ⟨s, hs, h, hh⟩ := hScov (Sum.inr y)
    obtain ⟨f, g, rfl⟩ := sum_exists_sumCongr_of_inv hinv h
    cases s with
    | inl x₀ => exact absurd hh Sum.inl_ne_inr
    | inr y₀ => exact ⟨y₀, hs, g, Sum.inr_injective hh⟩

/-- Under invariant summands, `OpenOrbitsSpace (X ⊕ Y)` reflects to both summands. -/
theorem sum_openOrbits_reflects_of_inv
    (hinv : ∀ h : (X ⊕ Y) ≃ₜ (X ⊕ Y), h '' range Sum.inl = range Sum.inl)
    [OpenOrbitsSpace (X ⊕ Y)] :
    OpenOrbitsSpace X ∧ OpenOrbitsSpace Y := by
  constructor
  · refine ⟨fun x ↦ ?_⟩
    have heq : {x' : X | ∃ f : X ≃ₜ X, f x = x'} =
        Sum.inl ⁻¹' {z : X ⊕ Y | ∃ h : (X ⊕ Y) ≃ₜ (X ⊕ Y), h (Sum.inl x) = z} := by
      ext x'
      constructor
      · rintro ⟨f, rfl⟩
        exact ⟨sumMapLeft (Y := Y) f, rfl⟩
      · rintro ⟨h, hh⟩
        obtain ⟨f, g, rfl⟩ := sum_exists_sumCongr_of_inv hinv h
        exact ⟨f, Sum.inl_injective hh⟩
    rw [heq]
    exact (OpenOrbitsSpace.out (Sum.inl x : X ⊕ Y)).preimage continuous_inl
  · refine ⟨fun y ↦ ?_⟩
    have heq : {y' : Y | ∃ g : Y ≃ₜ Y, g y = y'} =
        Sum.inr ⁻¹' {z : X ⊕ Y | ∃ h : (X ⊕ Y) ≃ₜ (X ⊕ Y), h (Sum.inr y) = z} := by
      ext y'
      constructor
      · rintro ⟨g, rfl⟩
        exact ⟨sumMapRight (X := X) g, rfl⟩
      · rintro ⟨h, hh⟩
        obtain ⟨f, g, rfl⟩ := sum_exists_sumCongr_of_inv hinv h
        exact ⟨g, Sum.inr_injective hh⟩
    rw [heq]
    exact (OpenOrbitsSpace.out (Sum.inr y : X ⊕ Y)).preimage continuous_inr

/-- Under invariant summands, `CompactOpenHomeoGroup (X ⊕ Y)` holds when it holds on both `X`
and `Y`. -/
theorem sum_compactOpenHomeoGroup_of_inv
    (hinv : ∀ h : (X ⊕ Y) ≃ₜ (X ⊕ Y), h '' range Sum.inl = range Sum.inl)
    [CompactOpenHomeoGroup X] [CompactOpenHomeoGroup Y] :
    CompactOpenHomeoGroup (X ⊕ Y) := by
  have hinl : IsOpenEmbedding (Sum.inl : X → X ⊕ Y) := IsOpenEmbedding.inl
  have hinr : IsOpenEmbedding (Sum.inr : Y → X ⊕ Y) := IsOpenEmbedding.inr
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  let : TopologicalSpace (Y ≃ₜ Y) := compactOpenHomeoTopology Y
  let : TopologicalSpace ((X ⊕ Y) ≃ₜ (X ⊕ Y)) := compactOpenHomeoTopology (X ⊕ Y)
  have hprojL : Continuous (fun h : (X ⊕ Y) ≃ₜ (X ⊕ Y) ↦ (sumHomeoEquivProd hinv h).1) := by
    rw [continuous_induced_rng]
    change Continuous (fun h : (X ⊕ Y) ≃ₜ (X ⊕ Y) ↦ (sumHomeoEquivProd hinv h).1.toContinuousMap)
    rw [ContinuousMap.compactOpen_eq, continuous_generateFrom_iff]
    rintro _ ⟨K, hK, U, hUo, rfl⟩
    have heq : (fun h : (X ⊕ Y) ≃ₜ (X ⊕ Y) ↦ (sumHomeoEquivProd hinv h).1.toContinuousMap) ⁻¹'
          {f : C(X, X) | MapsTo f K U} =
        Homeomorph.toContinuousMap ⁻¹'
          {k : C(X ⊕ Y, X ⊕ Y) | MapsTo k (Sum.inl '' K) (Sum.inl '' U)} := by
      ext h
      obtain ⟨f, g, rfl⟩ := sum_exists_sumCongr_of_inv hinv h
      have h1 : (sumHomeoEquivProd hinv (f.sumCongr g)).1 = f := by
        rw [sumHomeoEquivProd_sumCongr]
      simp only [mem_preimage, mem_ofPred_eq, h1, MapsTo, Homeomorph.coe_toContinuousMap]
      constructor
      · rintro hf _ ⟨x, hxK, rfl⟩
        exact ⟨f x, hf hxK, rfl⟩
      · intro hf x hxK
        obtain ⟨u, huU, huf⟩ := hf ⟨x, hxK, rfl⟩
        exact (Sum.inl_injective huf) ▸ huU
    rw [heq]
    exact (ContinuousMap.isOpen_setOfPred_mapsTo (hK.image continuous_inl)
      (hinl.isOpenMap U hUo)).preimage continuous_induced_dom
  have hprojR : Continuous (fun h : (X ⊕ Y) ≃ₜ (X ⊕ Y) ↦ (sumHomeoEquivProd hinv h).2) := by
    rw [continuous_induced_rng]
    change Continuous (fun h : (X ⊕ Y) ≃ₜ (X ⊕ Y) ↦ (sumHomeoEquivProd hinv h).2.toContinuousMap)
    rw [ContinuousMap.compactOpen_eq, continuous_generateFrom_iff]
    rintro _ ⟨K, hK, U, hUo, rfl⟩
    have heq : (fun h : (X ⊕ Y) ≃ₜ (X ⊕ Y) ↦ (sumHomeoEquivProd hinv h).2.toContinuousMap) ⁻¹'
          {g : C(Y, Y) | MapsTo g K U} =
        Homeomorph.toContinuousMap ⁻¹'
          {k : C(X ⊕ Y, X ⊕ Y) | MapsTo k (Sum.inr '' K) (Sum.inr '' U)} := by
      ext h
      obtain ⟨f, g, rfl⟩ := sum_exists_sumCongr_of_inv hinv h
      have h2 : (sumHomeoEquivProd hinv (f.sumCongr g)).2 = g := by
        rw [sumHomeoEquivProd_sumCongr]
      simp only [mem_preimage, mem_ofPred_eq, h2, MapsTo, Homeomorph.coe_toContinuousMap]
      constructor
      · rintro hg _ ⟨y, hyK, rfl⟩
        exact ⟨g y, hg hyK, rfl⟩
      · intro hg y hyK
        obtain ⟨u, huU, hug⟩ := hg ⟨y, hyK, rfl⟩
        exact (Sum.inr_injective hug) ▸ huU
    rw [heq]
    exact (ContinuousMap.isOpen_setOfPred_mapsTo (hK.image continuous_inr)
      (hinr.isOpenMap U hUo)).preimage continuous_induced_dom
  have hsumCongr_cont : Continuous (fun p : (X ≃ₜ X) × (Y ≃ₜ Y) ↦ p.1.sumCongr p.2) := by
    rw [continuous_induced_rng]
    change Continuous (fun p : (X ≃ₜ X) × (Y ≃ₜ Y) ↦ (p.1.sumCongr p.2).toContinuousMap)
    rw [ContinuousMap.compactOpen_eq, continuous_generateFrom_iff]
    rintro _ ⟨K, hK, U, hUo, rfl⟩
    have hK1 : IsCompact (Sum.inl ⁻¹' K) :=
      IsClosedEmbedding.inl.isCompact_preimage hK
    have hK2 : IsCompact (Sum.inr ⁻¹' K) :=
      IsClosedEmbedding.inr.isCompact_preimage hK
    have hU1 : IsOpen (Sum.inl ⁻¹' U) := hUo.preimage continuous_inl
    have hU2 : IsOpen (Sum.inr ⁻¹' U) := hUo.preimage continuous_inr
    have heq : (fun p : (X ≃ₜ X) × (Y ≃ₜ Y) ↦ (p.1.sumCongr p.2).toContinuousMap) ⁻¹'
          {k : C(X ⊕ Y, X ⊕ Y) | MapsTo k K U} =
        (Homeomorph.toContinuousMap ⁻¹'
          {f : C(X, X) | MapsTo f (Sum.inl ⁻¹' K) (Sum.inl ⁻¹' U)}) ×ˢ
        (Homeomorph.toContinuousMap ⁻¹'
          {g : C(Y, Y) | MapsTo g (Sum.inr ⁻¹' K) (Sum.inr ⁻¹' U)}) := by
      ext ⟨f, g⟩
      simp only [mem_preimage, mem_ofPred_eq, mem_prod, MapsTo, Homeomorph.coe_toContinuousMap]
      constructor
      · intro h
        exact ⟨fun x hx ↦ h hx, fun y hy ↦ h hy⟩
      · rintro ⟨hf, hg⟩ z hz
        cases z with
        | inl x => exact hf hz
        | inr y => exact hg hz
    rw [heq]
    exact ((ContinuousMap.isOpen_setOfPred_mapsTo hK1 hU1).preimage continuous_induced_dom).prod
      ((ContinuousMap.isOpen_setOfPred_mapsTo hK2 hU2).preimage continuous_induced_dom)
  refine ⟨?_, ?_⟩
  · have hcomp : Continuous (fun q : ((X ⊕ Y) ≃ₜ (X ⊕ Y)) × ((X ⊕ Y) ≃ₜ (X ⊕ Y)) ↦
        ((sumHomeoEquivProd hinv q.1).1.trans (sumHomeoEquivProd hinv q.2).1).sumCongr
        ((sumHomeoEquivProd hinv q.1).2.trans (sumHomeoEquivProd hinv q.2).2)) :=
      hsumCongr_cont.comp <|
        (CompactOpenHomeoGroup.continuous_comp.comp
          ((hprojL.comp continuous_fst).prodMk (hprojL.comp continuous_snd))).prodMk
        (CompactOpenHomeoGroup.continuous_comp.comp
          ((hprojR.comp continuous_fst).prodMk (hprojR.comp continuous_snd)))
    convert hcomp using 1
    funext ⟨h₁, h₂⟩
    obtain ⟨f₁, g₁, rfl⟩ := sum_exists_sumCongr_of_inv hinv h₁
    obtain ⟨f₂, g₂, rfl⟩ := sum_exists_sumCongr_of_inv hinv h₂
    rw [sumHomeoEquivProd_sumCongr, sumHomeoEquivProd_sumCongr]
    ext z
    cases z <;> rfl
  · have hsymm : Continuous (fun h : (X ⊕ Y) ≃ₜ (X ⊕ Y) ↦
        (sumHomeoEquivProd hinv h).1.symm.sumCongr (sumHomeoEquivProd hinv h).2.symm) :=
      hsumCongr_cont.comp <|
        (CompactOpenHomeoGroup.continuous_symm.comp hprojL).prodMk
        (CompactOpenHomeoGroup.continuous_symm.comp hprojR)
    convert hsymm using 1
    funext h
    obtain ⟨f, g, rfl⟩ := sum_exists_sumCongr_of_inv hinv h
    rw [sumHomeoEquivProd_sumCongr]
    ext z
    cases z <;> rfl

/-- Helper: any preconnected subset of `X ⊕ Y` lies entirely in `range Sum.inl` or
`range Sum.inr`. -/
private theorem isPreconnected_sum_subset_inl_or_inr {s : Set (X ⊕ Y)} (hs : IsPreconnected s) :
    s ⊆ range Sum.inl ∨ s ⊆ range Sum.inr := by
  by_contra hnot
  push Not at hnot
  obtain ⟨h1, h2⟩ := hnot
  obtain ⟨a, ha, ha_not⟩ := not_subset.1 h1
  obtain ⟨b, hb, hb_not⟩ := not_subset.1 h2
  have hcov : s ⊆ range Sum.inl ∪ range Sum.inr := fun z _ ↦ by
    cases z with
    | inl x => exact Or.inl ⟨x, rfl⟩
    | inr y => exact Or.inr ⟨y, rfl⟩
  have ha_inr : a ∈ range Sum.inr := by
    cases a with
    | inl x => exact absurd ⟨x, rfl⟩ ha_not
    | inr y => exact ⟨y, rfl⟩
  have hb_inl : b ∈ range Sum.inl := by
    cases b with
    | inl x => exact ⟨x, rfl⟩
    | inr y => exact absurd ⟨y, rfl⟩ hb_not
  obtain ⟨z, _, ⟨x, hx⟩, ⟨y, hy⟩⟩ :=
    hs (range Sum.inl) (range Sum.inr) IsOpenEmbedding.inl.isOpen_range
      IsOpenEmbedding.inr.isOpen_range hcov ⟨b, hb, hb_inl⟩ ⟨a, ha, ha_inr⟩
  exact Sum.inl_ne_inr (hx.trans hy.symm)

/-- When `X` and `Y` are nonempty connected and non-homeomorphic, every autohomeomorphism of
`X ⊕ Y` preserves `range Sum.inl`. -/
theorem sum_preserves_inl_of_connected_not_homeomorph
    [PreconnectedSpace X] [PreconnectedSpace Y] [Nonempty X] [Nonempty Y]
    (hneq : IsEmpty (X ≃ₜ Y)) (h : (X ⊕ Y) ≃ₜ (X ⊕ Y)) :
    h '' range Sum.inl = range Sum.inl := by
  have hconnL : IsPreconnected (h '' range (Sum.inl : X → X ⊕ Y)) := by
    rw [← Set.image_univ]
    exact (isPreconnected_univ.image Sum.inl continuous_inl.continuousOn).image h
      h.continuous.continuousOn
  have hconnR : IsPreconnected (h '' range (Sum.inr : Y → X ⊕ Y)) := by
    rw [← Set.image_univ]
    exact (isPreconnected_univ.image Sum.inr continuous_inr.continuousOn).image h
      h.continuous.continuousOn
  rcases isPreconnected_sum_subset_inl_or_inr hconnL with hL | hR
  · apply Subset.antisymm hL
    rintro _ ⟨x, rfl⟩
    rcases isPreconnected_sum_subset_inl_or_inr hconnR with hRL | hRR
    · exfalso
      obtain ⟨y⟩ := ‹Nonempty Y›
      obtain ⟨z, hz⟩ : ∃ z, h z = Sum.inr y := ⟨h.symm (Sum.inr y), h.apply_symm_apply _⟩
      cases z with
      | inl x' =>
        obtain ⟨x'', hx''⟩ := hL ⟨Sum.inl x', ⟨x', rfl⟩, hz⟩
        exact Sum.inl_ne_inr hx''
      | inr y' =>
        obtain ⟨x'', hx''⟩ := hRL ⟨Sum.inr y', ⟨y', rfl⟩, hz⟩
        exact Sum.inl_ne_inr hx''
    · cases hval : h.symm (Sum.inl x) with
      | inl x₀ => exact ⟨Sum.inl x₀, ⟨x₀, rfl⟩, by rw [← hval, h.apply_symm_apply]⟩
      | inr y₀ =>
        exfalso
        have hmem : h (Sum.inr y₀) ∈ range Sum.inr := hRR ⟨Sum.inr y₀, ⟨y₀, rfl⟩, rfl⟩
        rw [← hval, h.apply_symm_apply] at hmem
        obtain ⟨y', hy'⟩ := hmem
        exact Sum.inr_ne_inl hy'
  · exfalso
    have hRL : h '' range (Sum.inr : Y → X ⊕ Y) ⊆ range Sum.inl := by
      rcases isPreconnected_sum_subset_inl_or_inr hconnR with hRL | hRR
      · exact hRL
      · exfalso
        obtain ⟨x⟩ := ‹Nonempty X›
        obtain ⟨z, hz⟩ : ∃ z, h z = Sum.inl x := ⟨h.symm (Sum.inl x), h.apply_symm_apply _⟩
        cases z with
        | inl x' =>
          obtain ⟨y', hy'⟩ := hR ⟨Sum.inl x', ⟨x', rfl⟩, hz⟩
          exact Sum.inr_ne_inl hy'
        | inr y' =>
          obtain ⟨y', hy'⟩ := hRR ⟨Sum.inr y', ⟨y', rfl⟩, hz⟩
          exact Sum.inr_ne_inl hy'
    have hf_ex : ∀ x : X, ∃ y : Y, h (Sum.inl x) = Sum.inr y := fun x ↦ by
      obtain ⟨y, hy⟩ := hR ⟨Sum.inl x, ⟨x, rfl⟩, rfl⟩
      exact ⟨y, hy.symm⟩
    have hg_ex : ∀ y : Y, ∃ x : X, h.symm (Sum.inr y) = Sum.inl x := fun y ↦ by
      cases hval : h.symm (Sum.inr y) with
      | inl x => exact ⟨x, rfl⟩
      | inr y' =>
        exfalso
        have hmem : h (Sum.inr y') ∈ range Sum.inl := hRL ⟨Sum.inr y', ⟨y', rfl⟩, rfl⟩
        rw [← hval, h.apply_symm_apply] at hmem
        obtain ⟨x', hx'⟩ := hmem
        exact Sum.inl_ne_inr hx'
    choose f hf using hf_ex
    choose g hg using hg_ex
    have hinl : IsOpenEmbedding (Sum.inl : X → X ⊕ Y) := IsOpenEmbedding.inl
    have hinr : IsOpenEmbedding (Sum.inr : Y → X ⊕ Y) := IsOpenEmbedding.inr
    have he : X ≃ₜ Y :=
      { toEquiv :=
          ⟨f, g,
            fun x ↦ Sum.inl_injective (by rw [← hg, ← hf, h.symm_apply_apply]),
            fun y ↦ Sum.inr_injective (by rw [← hf, ← hg, h.apply_symm_apply])⟩
        continuous_toFun := hinr.continuous_iff.2
          (by convert h.continuous.comp continuous_inl using 1; funext x; exact (hf x).symm)
        continuous_invFun := hinl.continuous_iff.2
          (by convert h.symm.continuous.comp continuous_inr using 1; funext y; exact (hg y).symm) }
    exact hneq.false he

/-- When `X` is connected with at least two points and `Y` is totally disconnected, every
autohomeomorphism of `X ⊕ Y` preserves `range Sum.inl`. -/
theorem sum_preserves_inl_of_connected_nontrivial_totallyDisconnected
    [PreconnectedSpace X] [Nontrivial X] [TotallyDisconnectedSpace Y]
    (h : (X ⊕ Y) ≃ₜ (X ⊕ Y)) :
    h '' range Sum.inl = range Sum.inl := by
  have hinr : IsOpenEmbedding (Sum.inr : Y → X ⊕ Y) := IsOpenEmbedding.inr
  have hnot_into_inr : ∀ k : (X ⊕ Y) ≃ₜ (X ⊕ Y),
      ¬(k '' range (Sum.inl : X → X ⊕ Y) ⊆ range Sum.inr) := fun k hR ↦ by
    obtain ⟨x₁, x₂, hne⟩ := ‹Nontrivial X›
    have hcont : Continuous (fun x : X ↦ (hR ⟨Sum.inl x, ⟨x, rfl⟩, rfl⟩).choose) :=
      hinr.continuous_iff.2 (by
        convert k.continuous.comp continuous_inl using 1
        funext x
        exact (hR ⟨Sum.inl x, ⟨x, rfl⟩, rfl⟩).choose_spec)
    let φ : X → Y := fun x ↦ (hR ⟨Sum.inl x, ⟨x, rfl⟩, rfl⟩).choose
    have hpreY : IsPreconnected (φ '' univ) := isPreconnected_univ.image φ hcont.continuousOn
    have hsub : (φ '' univ).Subsingleton :=
      TotallyDisconnectedSpace.isTotallyDisconnected_univ (φ '' univ) (subset_univ _) hpreY
    have hφ12 : φ x₁ = φ x₂ := hsub ⟨x₁, mem_univ _, rfl⟩ ⟨x₂, mem_univ _, rfl⟩
    have h12 : k (Sum.inl x₁) = k (Sum.inl x₂) := by
      have s1 : Sum.inr (φ x₁) = k (Sum.inl x₁) := (hR ⟨Sum.inl x₁, ⟨x₁, rfl⟩, rfl⟩).choose_spec
      have s2 : Sum.inr (φ x₂) = k (Sum.inl x₂) := (hR ⟨Sum.inl x₂, ⟨x₂, rfl⟩, rfl⟩).choose_spec
      rw [← s1, ← s2, hφ12]
    exact hne (Sum.inl_injective (k.injective h12))
  have hL : h '' range (Sum.inl : X → X ⊕ Y) ⊆ range Sum.inl := by
    have hconn : IsPreconnected (h '' range (Sum.inl : X → X ⊕ Y)) := by
      rw [← Set.image_univ]
      exact (isPreconnected_univ.image Sum.inl continuous_inl.continuousOn).image h
        h.continuous.continuousOn
    exact (isPreconnected_sum_subset_inl_or_inr hconn).resolve_right (hnot_into_inr h)
  have hL' : h.symm '' range (Sum.inl : X → X ⊕ Y) ⊆ range Sum.inl := by
    have hconn : IsPreconnected (h.symm '' range (Sum.inl : X → X ⊕ Y)) := by
      rw [← Set.image_univ]
      exact (isPreconnected_univ.image Sum.inl continuous_inl.continuousOn).image h.symm
        h.symm.continuous.continuousOn
    exact (isPreconnected_sum_subset_inl_or_inr hconn).resolve_right (hnot_into_inr h.symm)
  apply Subset.antisymm hL
  rintro _ ⟨x, rfl⟩
  obtain ⟨x₀, hx₀⟩ := hL' ⟨Sum.inl x, ⟨x, rfl⟩, rfl⟩
  exact ⟨Sum.inl x₀, ⟨x₀, rfl⟩, by rw [hx₀, h.apply_symm_apply]⟩

/-! ### Product transfers (`X × Y`) -/

/-- If both `X` and `Y` have finitely many homeomorphism orbits, so does `X × Y`. -/
theorem prod_finitelyManyOrbits [FinitelyManyOrbitsSpace X] [FinitelyManyOrbitsSpace Y] :
    FinitelyManyOrbitsSpace (X × Y) := by
  rw [finitelyManyOrbitsSpace_iff_exists_finite_set] at *
  obtain ⟨S₁, hS₁fin, hS₁cov⟩ := ‹∃ S : Set X, _›
  obtain ⟨S₂, hS₂fin, hS₂cov⟩ := ‹∃ S : Set Y, _›
  refine ⟨S₁ ×ˢ S₂, hS₁fin.prod hS₂fin, fun ⟨x, y⟩ ↦ ?_⟩
  obtain ⟨s₁, hs₁, h₁, hh₁⟩ := hS₁cov x
  obtain ⟨s₂, hs₂, h₂, hh₂⟩ := hS₂cov y
  exact ⟨(s₁, s₂), ⟨hs₁, hs₂⟩, h₁.prodCongr h₂, Prod.ext hh₁ hh₂⟩

/-- If both `X` and `Y` have open homeomorphism orbits, so does `X × Y`. -/
theorem prod_openOrbits [OpenOrbitsSpace X] [OpenOrbitsSpace Y] : OpenOrbitsSpace (X × Y) := by
  refine ⟨fun ⟨x, y⟩ ↦ isOpen_iff_mem_nhds.2 fun ⟨x', y'⟩ ⟨h, hh⟩ ↦ ?_⟩
  have hUo : IsOpen ({u : X | ∃ f : X ≃ₜ X, f x' = u} ×ˢ {v : Y | ∃ g : Y ≃ₜ Y, g y' = v}) :=
    (OpenOrbitsSpace.out x').prod (OpenOrbitsSpace.out y')
  refine mem_nhds_iff.2 ⟨_, ?_, hUo, ⟨⟨Homeomorph.refl X, rfl⟩, ⟨Homeomorph.refl Y, rfl⟩⟩⟩
  rintro ⟨u, v⟩ ⟨⟨f, rfl⟩, ⟨g, rfl⟩⟩
  exact ⟨h.trans (f.prodCongr g), by simp [hh]⟩

/-- Embed `Homeo(X)` into `Homeo(X × Y)` via `f ↦ f.prodCongr (refl Y)`. -/
def prodMapLeft (f : X ≃ₜ X) : (X × Y) ≃ₜ (X × Y) :=
  f.prodCongr (Homeomorph.refl Y)

/-- Embed `Homeo(Y)` into `Homeo(X × Y)` via `g ↦ (refl X).prodCongr g`. -/
def prodMapRight (g : Y ≃ₜ Y) : (X × Y) ≃ₜ (X × Y) :=
  (Homeomorph.refl X).prodCongr g

theorem prodMapLeft_injective [Nonempty Y] : Injective (prodMapLeft (X := X) (Y := Y)) := by
  obtain ⟨y₀⟩ := ‹Nonempty Y›
  intro f g h
  ext x
  have := congrArg (fun k : (X × Y) ≃ₜ (X × Y) ↦ (k (x, y₀)).1) h
  simpa [prodMapLeft] using this

theorem prodMapRight_injective [Nonempty X] : Injective (prodMapRight (X := X) (Y := Y)) := by
  obtain ⟨x₀⟩ := ‹Nonempty X›
  intro f g h
  ext y
  have := congrArg (fun k : (X × Y) ≃ₜ (X × Y) ↦ (k (x₀, y)).2) h
  simpa [prodMapRight] using this

/-- `FiniteHomeomorphismGroup (X × Y)` reflects to both factors when both are nonempty. -/
theorem prod_finiteHomeo_reflects [Nonempty X] [Nonempty Y] [FiniteHomeomorphismGroup (X × Y)] :
    FiniteHomeomorphismGroup X ∧ FiniteHomeomorphismGroup Y := by
  have := FiniteHomeomorphismGroup.out (X := X × Y)
  exact ⟨⟨Finite.of_injective (prodMapLeft (X := X) (Y := Y))
      (prodMapLeft_injective (X := X) (Y := Y))⟩,
    ⟨Finite.of_injective (prodMapRight (X := X) (Y := Y))
      (prodMapRight_injective (X := X) (Y := Y))⟩⟩

/-- `CountableHomeomorphismGroup (X × Y)` reflects to both factors when both are nonempty. -/
theorem prod_countableHomeo_reflects [Nonempty X] [Nonempty Y]
    [CountableHomeomorphismGroup (X × Y)] :
    CountableHomeomorphismGroup X ∧ CountableHomeomorphismGroup Y := by
  have := CountableHomeomorphismGroup.out (X := X × Y)
  exact ⟨⟨(prodMapLeft_injective (X := X) (Y := Y)).countable⟩,
    ⟨(prodMapRight_injective (X := X) (Y := Y)).countable⟩⟩

/-- `AbelianHomeomorphismGroup (X × Y)` reflects to both factors when both are nonempty. -/
theorem prod_abelian_reflects [Nonempty X] [Nonempty Y] [AbelianHomeomorphismGroup (X × Y)] :
    AbelianHomeomorphismGroup X ∧ AbelianHomeomorphismGroup Y := by
  constructor
  · refine ⟨fun f g ↦ prodMapLeft_injective (X := X) (Y := Y) ?_⟩
    have h := AbelianHomeomorphismGroup.out (prodMapLeft (Y := Y) f) (prodMapLeft (Y := Y) g)
    convert h using 1 <;> ext ⟨x, y⟩ <;> rfl
  · refine ⟨fun f g ↦ prodMapRight_injective (X := X) (Y := Y) ?_⟩
    have h := AbelianHomeomorphismGroup.out (prodMapRight (X := X) f) (prodMapRight (X := X) g)
    convert h using 1 <;> ext ⟨x, y⟩ <;> rfl

/-- `TorsionHomeomorphismGroup (X × Y)` reflects to both factors when both are nonempty. -/
theorem prod_torsion_reflects [Nonempty X] [Nonempty Y] [TorsionHomeomorphismGroup (X × Y)] :
    TorsionHomeomorphismGroup X ∧ TorsionHomeomorphismGroup Y := by
  obtain ⟨x₀⟩ := ‹Nonempty X›
  obtain ⟨y₀⟩ := ‹Nonempty Y›
  constructor
  · refine ⟨fun f ↦ ?_⟩
    obtain ⟨n, hn, hiter⟩ := TorsionHomeomorphismGroup.out (prodMapLeft (Y := Y) f)
    refine ⟨n, hn, funext fun x ↦ ?_⟩
    have hsemi : Semiconj (fun a : X ↦ (a, y₀)) (f : X → X) (prodMapLeft (Y := Y) f) :=
      fun _ ↦ rfl
    have h1 := congrArg Prod.fst ((hsemi.iterate_right n x).trans (congrFun hiter (x, y₀)))
    exact h1
  · refine ⟨fun g ↦ ?_⟩
    obtain ⟨n, hn, hiter⟩ := TorsionHomeomorphismGroup.out (prodMapRight (X := X) g)
    refine ⟨n, hn, funext fun y ↦ ?_⟩
    have hsemi : Semiconj (fun b : Y ↦ (x₀, b)) (g : Y → Y) (prodMapRight (X := X) g) :=
      fun _ ↦ rfl
    have h1 := congrArg Prod.snd ((hsemi.iterate_right n y).trans (congrFun hiter (x₀, y)))
    exact h1

/-- `HomeomorphismFixedPointProperty (X × Y)` unconditionally reflects to both factors. -/
theorem prod_hfpp_reflects [HomeomorphismFixedPointProperty (X × Y)] :
    HomeomorphismFixedPointProperty X ∧ HomeomorphismFixedPointProperty Y := by
  constructor
  · refine ⟨fun f ↦ ?_⟩
    obtain ⟨⟨x, _⟩, hxy⟩ := HomeomorphismFixedPointProperty.out (prodMapLeft (Y := Y) f)
    exact ⟨x, congrArg Prod.fst hxy⟩
  · refine ⟨fun g ↦ ?_⟩
    obtain ⟨⟨_, y⟩, hxy⟩ := HomeomorphismFixedPointProperty.out (prodMapRight (X := X) g)
    exact ⟨y, congrArg Prod.snd hxy⟩

/-! ### Countable power (`ℕ → X`) obstructions -/

/-- Coordinate permutation homeomorphism of `ℕ → X`: `(coordPermHomeo σ f) i = f (σ i)`. -/
def coordPermHomeo (σ : Equiv.Perm ℕ) : (ℕ → X) ≃ₜ (ℕ → X) where
  toEquiv :=
    { toFun := fun f i ↦ f (σ i)
      invFun := fun f i ↦ f (σ.symm i)
      left_inv := fun f ↦ funext fun i ↦ by simp
      right_inv := fun f ↦ funext fun i ↦ by simp }
  continuous_toFun := continuous_pi fun i ↦ continuous_apply (σ i)
  continuous_invFun := continuous_pi fun i ↦ continuous_apply (σ.symm i)

/-- For any space `X` with at least two points, `ℕ → X` has uncountable homeomorphism group. -/
theorem countablePower_not_countableHomeo [Nontrivial X] :
    ¬CountableHomeomorphismGroup (ℕ → X) := by
  obtain ⟨a, b, hab⟩ := ‹Nontrivial X›
  intro _
  have := CountableHomeomorphismGroup.out (X := ℕ → X)
  classical
  let swapPerm (f : ℕ → Bool) : Equiv.Perm ℕ :=
    { toFun := fun k ↦ if f (k / 2) then (if k % 2 = 0 then k + 1 else k - 1) else k
      invFun := fun k ↦ if f (k / 2) then (if k % 2 = 0 then k + 1 else k - 1) else k
      left_inv := fun k ↦ by
        by_cases hfk : f (k / 2) = true
        · by_cases hmod : k % 2 = 0
          · have hdiv : (k + 1) / 2 = k / 2 := by omega
            have hmod' : (k + 1) % 2 ≠ 0 := by omega
            simp [hfk, hmod, hdiv, hmod']
          · have hdiv : (k - 1) / 2 = k / 2 := by omega
            have hmod' : (k - 1) % 2 = 0 := by omega
            have hkpos : 1 ≤ k := by omega
            simp [hfk, hmod, hdiv, hmod', Nat.sub_add_cancel hkpos]
        · simp [hfk]
      right_inv := fun k ↦ by
        by_cases hfk : f (k / 2) = true
        · by_cases hmod : k % 2 = 0
          · have hdiv : (k + 1) / 2 = k / 2 := by omega
            have hmod' : (k + 1) % 2 ≠ 0 := by omega
            simp [hfk, hmod, hdiv, hmod']
          · have hdiv : (k - 1) / 2 = k / 2 := by omega
            have hmod' : (k - 1) % 2 = 0 := by omega
            have hkpos : 1 ≤ k := by omega
            simp [hfk, hmod, hdiv, hmod', Nat.sub_add_cancel hkpos]
        · simp [hfk] }
  let φ : (ℕ → Bool) → ((ℕ → X) ≃ₜ (ℕ → X)) := fun f ↦ coordPermHomeo (swapPerm f)
  have hφ : Injective φ := by
    intro f g hfg
    funext n
    let seq : ℕ → X := fun k ↦ if k = 2 * n then a else b
    have hpt := congrFun (congrArg (fun h : (ℕ → X) ≃ₜ (ℕ → X) ↦ h seq) hfg) (2 * n)
    have hdiv : (2 * n) / 2 = n := by omega
    have hmod : (2 * n) % 2 = 0 := by omega
    have h1 : φ f seq (2 * n) = if f n then b else a := by
      change seq (swapPerm f (2 * n)) = _
      simp only [swapPerm, Equiv.coe_fn_mk, hdiv, hmod, ↓reduceIte, seq]
      cases hf : f n <;> simp
    have h2 : φ g seq (2 * n) = if g n then b else a := by
      change seq (swapPerm g (2 * n)) = _
      simp only [swapPerm, Equiv.coe_fn_mk, hdiv, hmod, ↓reduceIte, seq]
      cases hg : g n <;> simp
    rw [h1, h2] at hpt
    cases hf : f n <;> cases hg : g n
    · rfl
    · simp only [hf, hg, ↓reduceIte, Bool.false_eq_true] at hpt
      exact absurd hpt hab
    · simp only [hf, hg, ↓reduceIte, Bool.false_eq_true] at hpt
      exact absurd hpt hab.symm
    · rfl
  have : Countable (ℕ → Bool) := hφ.countable
  obtain ⟨g, hg⟩ := exists_surjective_nat (ℕ → Bool)
  obtain ⟨n, hn⟩ := hg (fun k ↦ !(g k k))
  have hnn := congrFun hn n
  cases hb : g n n <;> simp [hb] at hnn

/-- For any space `X` with at least two points, `ℕ → X` does not have a torsion homeomorphism
group. -/
theorem countablePower_not_torsion [Nontrivial X] : ¬TorsionHomeomorphismGroup (ℕ → X) := by
  obtain ⟨a, b, hab⟩ := ‹Nontrivial X›
  intro _
  let σ : Equiv.Perm ℕ :=
    Equiv.intEquivNat.symm.trans ((Equiv.addRight (1 : ℤ)).trans Equiv.intEquivNat)
  let h : (ℕ → X) ≃ₜ (ℕ → X) := coordPermHomeo σ
  obtain ⟨n, hn, hiter⟩ := TorsionHomeomorphismGroup.out h
  classical
  let seq : ℕ → X := fun k ↦ if k = Equiv.intEquivNat (0 : ℤ) then a else b
  have hpow : ∀ (m : ℕ) (k : ℕ), (h : (ℕ → X) → (ℕ → X))^[m] seq k = seq ((σ : ℕ → ℕ)^[m] k) := by
    intro m
    induction m with
    | zero => intro k; rfl
    | succ m ih =>
      intro k
      rw [Function.iterate_succ_apply', Function.iterate_succ_apply]
      change (h : (ℕ → X) → (ℕ → X))^[m] seq (σ k) = _
      exact ih (σ k)
  have hσ_step : ∀ z : ℤ, σ (Equiv.intEquivNat z) = Equiv.intEquivNat (z + 1) := fun z ↦ by
    simp [σ]
  have hσ_pow : ∀ (m : ℕ) (z : ℤ),
      (σ : ℕ → ℕ)^[m] (Equiv.intEquivNat z) = Equiv.intEquivNat (z + m) := by
    intro m
    induction m with
    | zero => intro z; simp
    | succ m ih =>
      intro z
      rw [Function.iterate_succ_apply', ih, hσ_step]
      push_cast
      ring_nf
  have h0 := congrFun (congrFun hiter seq) (Equiv.intEquivNat (0 : ℤ))
  rw [hpow n, hσ_pow n 0] at h0
  have hne : Equiv.intEquivNat (0 + (n : ℤ)) ≠ Equiv.intEquivNat (0 : ℤ) := by
    intro heq
    have := Equiv.intEquivNat.injective heq
    omega
  simp only [id_eq, seq, hne, ↓reduceIte] at h0
  exact hab h0.symm

/-- For any space `X` with at least two points, `ℕ → X` does not have an abelian homeomorphism
group. -/
theorem countablePower_not_abelian [Nontrivial X] : ¬AbelianHomeomorphismGroup (ℕ → X) := by
  obtain ⟨a, b, hab⟩ := ‹Nontrivial X›
  intro _
  let h₁ : (ℕ → X) ≃ₜ (ℕ → X) := coordPermHomeo (Equiv.swap 0 1)
  let h₂ : (ℕ → X) ≃ₜ (ℕ → X) := coordPermHomeo (Equiv.swap 0 2)
  classical
  let seq : ℕ → X := fun k ↦ if k = 1 then a else b
  have hcomm := congrFun (congrArg (fun k : (ℕ → X) ≃ₜ (ℕ → X) ↦ k seq)
    (AbelianHomeomorphismGroup.out h₁ h₂)) 0
  have h1 : (h₁.trans h₂) seq 0 = b := by
    change seq (Equiv.swap 0 1 (Equiv.swap 0 2 0)) = b
    rw [Equiv.swap_apply_left, Equiv.swap_apply_of_ne_of_ne (by decide) (by decide)]
    simp [seq]
  have h2 : (h₂.trans h₁) seq 0 = a := by
    change seq (Equiv.swap 0 2 (Equiv.swap 0 1 0)) = a
    rw [Equiv.swap_apply_left, Equiv.swap_apply_of_ne_of_ne (by decide) (by decide)]
    simp [seq]
  rw [h1, h2] at hcomm
  exact hab hcomm.symm

/-- For any space `X` with at least two points, `ℕ → X` is not uniquely homogeneous. -/
theorem countablePower_not_uniquelyHomogeneous [Nontrivial X] :
    ¬UniquelyHomogeneousSpace (ℕ → X) := by
  obtain ⟨a, b, hab⟩ := ‹Nontrivial X›
  intro _
  let h : (ℕ → X) ≃ₜ (ℕ → X) := coordPermHomeo (Equiv.swap 0 1)
  let c : ℕ → X := fun _ ↦ a
  have hc : h c = c := rfl
  obtain ⟨_, _, huniq⟩ := UniquelyHomogeneousSpace.out c c
  have heq : h = Homeomorph.refl (ℕ → X) :=
    (huniq h hc).trans (huniq (Homeomorph.refl _) rfl).symm
  let seq : ℕ → X := fun k ↦ if k = 0 then a else b
  have h0 := congrFun (congrArg (fun k : (ℕ → X) ≃ₜ (ℕ → X) ↦ k seq) heq) 0
  change seq (Equiv.swap 0 1 0) = seq 0 at h0
  simp [seq] at h0
  exact hab h0.symm

/-! ### 4. Closed extension (`ClosedExtension X`) -/

section ClosedExtension

/-- Every autohomeomorphism of `ClosedExtension X` fixes `ClosedExtension.point`. -/
theorem closedExtension_fixes_point (h : ClosedExtension X ≃ₜ ClosedExtension X) :
    h ClosedExtension.point = ClosedExtension.point := by
  have hpo : IsOpen ({ClosedExtension.point} : Set (ClosedExtension X)) :=
    ClosedExtension.isOpen_iff.2 ⟨by
      have : ClosedExtension.some ⁻¹' ({ClosedExtension.point} : Set (ClosedExtension X)) = ∅ := by
        ext x; simp
      rw [this]; exact isOpen_empty, fun _ ↦ rfl⟩
  have himg : IsOpen ({h ClosedExtension.point} : Set (ClosedExtension X)) := by
    rw [← image_singleton]
    exact h.isOpenMap _ hpo
  have hmem : ClosedExtension.point ∈ ({h ClosedExtension.point} : Set (ClosedExtension X)) :=
    (ClosedExtension.isOpen_iff.1 himg).2 ⟨_, rfl⟩
  exact (mem_singleton_iff.1 hmem).symm

/-- Lift an autohomeomorphism of `X` to `ClosedExtension X` fixing `point`. -/
def closedExtensionLift (f : X ≃ₜ X) : ClosedExtension X ≃ₜ ClosedExtension X where
  toEquiv :=
    { toFun := fun z ↦ match z with
        | ClosedExtension.point => ClosedExtension.point
        | ClosedExtension.some x => ClosedExtension.some (f x)
      invFun := fun z ↦ match z with
        | ClosedExtension.point => ClosedExtension.point
        | ClosedExtension.some x => ClosedExtension.some (f.symm x)
      left_inv := fun z ↦ by
        cases z with
        | point => rfl
        | coe x => exact congrArg ClosedExtension.some (f.symm_apply_apply x)
      right_inv := fun z ↦ by
        cases z with
        | point => rfl
        | coe x => exact congrArg ClosedExtension.some (f.apply_symm_apply x) }
  continuous_toFun := by
    rw [continuous_def]
    intro s hs
    rw [ClosedExtension.isOpen_iff] at hs ⊢
    refine ⟨?_, fun ⟨z, hz⟩ ↦ hs.2 ⟨_, hz⟩⟩
    have heq : ClosedExtension.some ⁻¹' ((fun z ↦ match z with
          | ClosedExtension.point => ClosedExtension.point
          | ClosedExtension.some x => ClosedExtension.some (f x)) ⁻¹' s) =
        f ⁻¹' (ClosedExtension.some ⁻¹' s) := by ext x; rfl
    change IsOpen (ClosedExtension.some ⁻¹' ((fun z ↦ match z with
          | ClosedExtension.point => ClosedExtension.point
          | ClosedExtension.some x => ClosedExtension.some (f x)) ⁻¹' s))
    rw [heq]
    exact hs.1.preimage f.continuous
  continuous_invFun := by
    rw [continuous_def]
    intro s hs
    rw [ClosedExtension.isOpen_iff] at hs ⊢
    refine ⟨?_, fun ⟨z, hz⟩ ↦ hs.2 ⟨_, hz⟩⟩
    have heq : ClosedExtension.some ⁻¹' ((fun z ↦ match z with
          | ClosedExtension.point => ClosedExtension.point
          | ClosedExtension.some x => ClosedExtension.some (f.symm x)) ⁻¹' s) =
        f.symm ⁻¹' (ClosedExtension.some ⁻¹' s) := by ext x; rfl
    change IsOpen (ClosedExtension.some ⁻¹' ((fun z ↦ match z with
          | ClosedExtension.point => ClosedExtension.point
          | ClosedExtension.some x => ClosedExtension.some (f.symm x)) ⁻¹' s))
    rw [heq]
    exact hs.1.preimage f.symm.continuous

/-- `Homeo(ClosedExtension X)` is equivalent to `Homeo(X)`. -/
noncomputable def closedExtensionHomeoEquiv :
    (ClosedExtension X ≃ₜ ClosedExtension X) ≃ (X ≃ₜ X) := by
  have hsome : ∀ (h : ClosedExtension X ≃ₜ ClosedExtension X) (x : X),
      ∃ y : X, h (ClosedExtension.some x) = ClosedExtension.some y := fun h x ↦ by
    cases hz : h (ClosedExtension.some x) with
    | point =>
      exfalso
      have := h.injective (hz.trans (closedExtension_fixes_point h).symm)
      exact ClosedExtension.some_ne_point x this
    | coe y => exact ⟨y, rfl⟩
  let restrict (h : ClosedExtension X ≃ₜ ClosedExtension X) : X ≃ₜ X :=
    { toEquiv :=
        { toFun := fun x ↦ (hsome h x).choose
          invFun := fun y ↦ (hsome h.symm y).choose
          left_inv := fun x ↦ ClosedExtension.some_injective (by
            rw [← (hsome h.symm _).choose_spec, ← (hsome h x).choose_spec, h.symm_apply_apply])
          right_inv := fun y ↦ ClosedExtension.some_injective (by
            rw [← (hsome h _).choose_spec, ← (hsome h.symm y).choose_spec, h.apply_symm_apply]) }
      continuous_toFun := by
        rw [continuous_def]
        intro u hu
        have hu' : IsOpen (insert ClosedExtension.point (ClosedExtension.some '' u)) :=
          ClosedExtension.isOpen_iff.2 ⟨by simp [hu], fun _ ↦ mem_insert _ _⟩
        have hpre := (ClosedExtension.isOpen_iff.1 (hu'.preimage h.continuous)).1
        convert hpre using 1
        ext x
        simp only [mem_preimage, mem_insert_iff, mem_image]
        change (hsome h x).choose ∈ u ↔ h (ClosedExtension.some x) = ClosedExtension.point ∨
          ∃ a ∈ u, ClosedExtension.some a = h (ClosedExtension.some x)
        have hspec := (hsome h x).choose_spec
        constructor
        · intro hm; exact Or.inr ⟨_, hm, hspec.symm⟩
        · rintro (hp | ⟨a, hau, hae⟩)
          · exact absurd (hspec.symm.trans hp) (ClosedExtension.some_ne_point _)
          · exact ClosedExtension.some_injective (hae.trans hspec) ▸ hau
      continuous_invFun := by
        rw [continuous_def]
        intro u hu
        have hu' : IsOpen (insert ClosedExtension.point (ClosedExtension.some '' u)) :=
          ClosedExtension.isOpen_iff.2 ⟨by simp [hu], fun _ ↦ mem_insert _ _⟩
        have hpre := (ClosedExtension.isOpen_iff.1 (hu'.preimage h.symm.continuous)).1
        convert hpre using 1
        ext y
        simp only [mem_preimage, mem_insert_iff, mem_image]
        change (hsome h.symm y).choose ∈ u ↔
          h.symm (ClosedExtension.some y) = ClosedExtension.point ∨
          ∃ a ∈ u, ClosedExtension.some a = h.symm (ClosedExtension.some y)
        have hspec := (hsome h.symm y).choose_spec
        constructor
        · intro hm; exact Or.inr ⟨_, hm, hspec.symm⟩
        · rintro (hp | ⟨a, hau, hae⟩)
          · exact absurd (hspec.symm.trans hp) (ClosedExtension.some_ne_point _)
          · exact ClosedExtension.some_injective (hae.trans hspec) ▸ hau }
  exact
    { toFun := restrict
      invFun := closedExtensionLift
      left_inv := fun h ↦ by
        ext z
        cases z with
        | point => exact (closedExtension_fixes_point h).symm
        | coe x => exact ((hsome h x).choose_spec).symm
      right_inv := fun f ↦ by
        ext x
        exact ClosedExtension.some_injective ((hsome (closedExtensionLift f) x).choose_spec).symm }

theorem closedExtensionLift_trans (f g : X ≃ₜ X) :
    closedExtensionLift (f.trans g) = (closedExtensionLift f).trans (closedExtensionLift g) := by
  ext z
  cases z with
  | point => rfl
  | coe x => rfl

/-- Every closed extension has the homeomorphism fixed-point property (fixing `point`). -/
theorem closedExtension_hfpp : HomeomorphismFixedPointProperty (ClosedExtension X) :=
  ⟨fun h ↦ ⟨ClosedExtension.point, closedExtension_fixes_point h⟩⟩

/-- For nonempty `X`, `ClosedExtension X` is not homogeneous. -/
theorem closedExtension_not_homogeneous [Nonempty X] : ¬HomogeneousSpace (ClosedExtension X) := by
  intro _
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨h, hh⟩ := HomogeneousSpace.out ClosedExtension.point (ClosedExtension.some x)
  rw [closedExtension_fixes_point h] at hh
  exact ClosedExtension.point_ne_some x hh

/-- For nonempty `X`, `ClosedExtension X` does not have open orbits. -/
theorem closedExtension_not_openOrbits [Nonempty X] : ¬OpenOrbitsSpace (ClosedExtension X) :=
  fun _ ↦ closedExtension_not_homogeneous (X := X) openOrbits_connected_homogeneous

/-- `ClosedExtension X` is rigid iff `X` is rigid. -/
theorem closedExtension_rigid_iff : RigidSpace (ClosedExtension X) ↔ RigidSpace X := by
  constructor
  · intro _
    refine ⟨fun f ↦ ?_⟩
    have h := RigidSpace.out (closedExtensionLift f)
    ext x
    exact ClosedExtension.some_injective (congrArg (fun k ↦ k (ClosedExtension.some x)) h)
  · intro _
    refine ⟨fun h ↦ ?_⟩
    have hf : closedExtensionHomeoEquiv h = Homeomorph.refl X := RigidSpace.out _
    have h1 := congrArg closedExtensionHomeoEquiv.symm hf
    rw [Equiv.symm_apply_apply] at h1
    rw [h1]
    ext z
    cases z with
    | point => rfl
    | coe x => rfl

/-- `ClosedExtension X` has a finite homeomorphism group iff `X` does. -/
theorem closedExtension_finiteHomeo_iff :
    FiniteHomeomorphismGroup (ClosedExtension X) ↔ FiniteHomeomorphismGroup X := by
  constructor
  · intro h; have := h.out
    exact ⟨Finite.of_equiv _ closedExtensionHomeoEquiv⟩
  · intro h; have := h.out
    exact ⟨Finite.of_equiv _ closedExtensionHomeoEquiv.symm⟩

/-- `ClosedExtension X` has a countable homeomorphism group iff `X` does. -/
theorem closedExtension_countableHomeo_iff :
    CountableHomeomorphismGroup (ClosedExtension X) ↔ CountableHomeomorphismGroup X := by
  constructor
  · intro h; have := h.out
    exact ⟨Countable.of_equiv _ closedExtensionHomeoEquiv⟩
  · intro h; have := h.out
    exact ⟨Countable.of_equiv _ closedExtensionHomeoEquiv.symm⟩

/-- `ClosedExtension X` has an abelian homeomorphism group iff `X` does. -/
theorem closedExtension_abelian_iff :
    AbelianHomeomorphismGroup (ClosedExtension X) ↔ AbelianHomeomorphismGroup X := by
  constructor
  · intro _
    refine ⟨fun f g ↦ ?_⟩
    have h := AbelianHomeomorphismGroup.out (closedExtensionLift f) (closedExtensionLift g)
    rw [← closedExtensionLift_trans, ← closedExtensionLift_trans] at h
    exact closedExtensionHomeoEquiv.symm.injective h
  · intro _
    refine ⟨fun h₁ h₂ ↦ ?_⟩
    rw [← closedExtensionHomeoEquiv.symm_apply_apply h₁,
      ← closedExtensionHomeoEquiv.symm_apply_apply h₂]
    change (closedExtensionLift _).trans (closedExtensionLift _) =
      (closedExtensionLift _).trans (closedExtensionLift _)
    rw [← closedExtensionLift_trans, ← closedExtensionLift_trans,
      AbelianHomeomorphismGroup.out]

/-- `ClosedExtension X` has a torsion homeomorphism group iff `X` does. -/
theorem closedExtension_torsion_iff :
    TorsionHomeomorphismGroup (ClosedExtension X) ↔ TorsionHomeomorphismGroup X := by
  have hiter : ∀ (f : X ≃ₜ X) (n : ℕ) (x : X),
      (closedExtensionLift f : ClosedExtension X → ClosedExtension X)^[n] (ClosedExtension.some x) =
        ClosedExtension.some ((f : X → X)^[n] x) := fun f n ↦ by
    induction n with
    | zero => intro x; rfl
    | succ n ih =>
      intro x
      rw [Function.iterate_succ_apply', Function.iterate_succ_apply', ih x]
      rfl
  constructor
  · intro _
    refine ⟨fun f ↦ ?_⟩
    obtain ⟨n, hn, hfn⟩ := TorsionHomeomorphismGroup.out (closedExtensionLift f)
    refine ⟨n, hn, funext fun x ↦ ?_⟩
    have := congrFun hfn (ClosedExtension.some x)
    rw [hiter] at this
    exact ClosedExtension.some_injective this
  · intro _
    refine ⟨fun h ↦ ?_⟩
    obtain ⟨n, hn, hfn⟩ := TorsionHomeomorphismGroup.out (closedExtensionHomeoEquiv h)
    refine ⟨n, hn, funext fun z ↦ ?_⟩
    have heq : h = closedExtensionLift (closedExtensionHomeoEquiv h) :=
      (closedExtensionHomeoEquiv.symm_apply_apply h).symm
    rw [heq]
    cases z with
    | point => exact Function.iterate_fixed rfl n
    | coe x =>
      rw [hiter, congrFun hfn x]
      rfl

/-- `ClosedExtension X` has finitely many orbits iff `X` does. -/
theorem closedExtension_finitelyManyOrbits_iff :
    FinitelyManyOrbitsSpace (ClosedExtension X) ↔ FinitelyManyOrbitsSpace X := by
  rw [finitelyManyOrbitsSpace_iff_exists_finite_set, finitelyManyOrbitsSpace_iff_exists_finite_set]
  constructor
  · rintro ⟨S, hSf, hScov⟩
    refine ⟨ClosedExtension.some ⁻¹' S, hSf.preimage ClosedExtension.some_injective.injOn,
      fun x ↦ ?_⟩
    obtain ⟨s, hsS, h, hhs⟩ := hScov (ClosedExtension.some x)
    cases s with
    | point =>
      exfalso
      rw [closedExtension_fixes_point h] at hhs
      exact ClosedExtension.point_ne_some x hhs
    | coe a =>
      refine ⟨a, hsS, closedExtensionHomeoEquiv h, ClosedExtension.some_injective ?_⟩
      have heq : h = closedExtensionLift (closedExtensionHomeoEquiv h) :=
        (closedExtensionHomeoEquiv.symm_apply_apply h).symm
      rw [heq] at hhs
      exact hhs
  · rintro ⟨S, hSf, hScov⟩
    refine ⟨insert ClosedExtension.point (ClosedExtension.some '' S),
      (hSf.image _).insert _, fun z ↦ ?_⟩
    cases z with
    | point => exact ⟨ClosedExtension.point, mem_insert _ _, Homeomorph.refl _, rfl⟩
    | coe x =>
      obtain ⟨a, haS, f, hfa⟩ := hScov x
      exact ⟨ClosedExtension.some a, mem_insert_of_mem _ ⟨a, haS, rfl⟩,
        closedExtensionLift f, congrArg ClosedExtension.some hfa⟩

/-- For any discrete space `X`, `ClosedExtension X` has a compact-open topological homeomorphism
group (its compact-open topology equals the pointwise convergence topology on `Homeo(X)`). -/
theorem closedExtension_compactOpenHomeoGroup_of_discrete [DiscreteTopology X] :
    CompactOpenHomeoGroup (ClosedExtension X) := by
  let : TopologicalSpace (ClosedExtension X ≃ₜ ClosedExtension X) :=
    compactOpenHomeoTopology (ClosedExtension X)
  have hsub : ∀ x y : X,
      IsOpen {h : ClosedExtension X ≃ₜ ClosedExtension X |
        h (ClosedExtension.some x) = ClosedExtension.some y} := fun x y ↦ by
    have hUo : IsOpen ({ClosedExtension.point, ClosedExtension.some y} : Set (ClosedExtension X)) :=
      ClosedExtension.isOpen_iff.2 ⟨isOpen_discrete _, fun _ ↦ mem_insert _ _⟩
    have heq : {h : ClosedExtension X ≃ₜ ClosedExtension X |
          h (ClosedExtension.some x) = ClosedExtension.some y} =
        Homeomorph.toContinuousMap ⁻¹' {f : C(ClosedExtension X, ClosedExtension X) |
          MapsTo f {ClosedExtension.some x} {ClosedExtension.point, ClosedExtension.some y}} := by
      ext h
      simp only [mem_preimage, mem_ofPred_eq, MapsTo, mem_singleton_iff,
        Homeomorph.coe_toContinuousMap, forall_eq, mem_insert_iff]
      constructor
      · intro heq; exact Or.inr heq
      · rintro (hp | hy)
        · exfalso
          exact ClosedExtension.some_ne_point x
            (h.injective (hp.trans (closedExtension_fixes_point h).symm))
        · exact hy
    rw [heq]
    exact (ContinuousMap.isOpen_setOfPred_mapsTo isCompact_singleton hUo).preimage
      continuous_induced_dom
  have hKfin : ∀ K : Set (ClosedExtension X), IsCompact K → K.Finite := fun K hKc ↦ by
    have hcl : IsClosed (ClosedExtension.some '' (ClosedExtension.some ⁻¹' K) :
        Set (ClosedExtension X)) := by
      rw [← isOpen_compl_iff, ClosedExtension.isOpen_iff]
      refine ⟨isOpen_discrete _, fun _ hmem ↦ ?_⟩
      obtain ⟨x, _, hx⟩ := hmem
      exact ClosedExtension.some_ne_point x hx
    have hsub_K : ClosedExtension.some '' (ClosedExtension.some ⁻¹' K) ⊆ K :=
      image_preimage_subset _ _
    have hKc' : IsCompact (ClosedExtension.some '' (ClosedExtension.some ⁻¹' K)) :=
      hKc.of_isClosed_subset hcl hsub_K
    have hXfin : (ClosedExtension.some ⁻¹' K).Finite := by
      have hc : IsCompact (ClosedExtension.some ⁻¹' K) := by
        rw [ClosedExtension.isClosedEmbedding_some.isCompact_iff]
        exact hKc'
      exact hc.finite_of_discrete
    refine ((hXfin.image ClosedExtension.some).insert ClosedExtension.point).subset fun z hz ↦ ?_
    cases z with
    | point => exact mem_insert _ _
    | coe x => exact mem_insert_of_mem _ ⟨x, hz, rfl⟩
  have hcont_iff : ∀ {Y : Type u} [TopologicalSpace Y]
      (φ : Y → (ClosedExtension X ≃ₜ ClosedExtension X)),
      Continuous φ ↔
        ∀ x y : X, IsOpen {p : Y | φ p (ClosedExtension.some x) = ClosedExtension.some y} :=
    fun {Y} _ φ ↦ by
      constructor
      · intro hφ x y; exact (hsub x y).preimage hφ
      · intro hopen
        rw [continuous_induced_rng]
        change Continuous (fun p : Y ↦ (φ p).toContinuousMap)
        rw [ContinuousMap.compactOpen_eq, continuous_generateFrom_iff]
        rintro _ ⟨K, hKc, U, hUo, rfl⟩
        have hKf : K.Finite := hKfin K hKc
        have heq : (fun p : Y ↦ (φ p).toContinuousMap) ⁻¹' {f | MapsTo f K U} =
            ⋂ z ∈ K, {p : Y | φ p z ∈ U} := by
          ext p; simp [MapsTo]
        rw [heq]
        refine hKf.isOpen_biInter fun z _ ↦ ?_
        cases z with
        | point =>
          by_cases hp : ClosedExtension.point ∈ U
          · convert isOpen_univ using 1
            ext p; simp [closedExtension_fixes_point, hp]
          · convert isOpen_empty using 1
            ext p; simp [closedExtension_fixes_point, hp]
        | coe x =>
          have heq2 : {p : Y | φ p (ClosedExtension.some x) ∈ U} =
              ⋃ y ∈ ClosedExtension.some ⁻¹' U,
                {p : Y | φ p (ClosedExtension.some x) = ClosedExtension.some y} := by
            ext p
            simp only [mem_ofPred_eq, mem_iUnion, mem_preimage]
            constructor
            · intro hmem
              cases hz : φ p (ClosedExtension.some x) with
              | point =>
                exfalso
                exact ClosedExtension.some_ne_point x
                  ((φ p).injective (hz.trans (closedExtension_fixes_point (φ p)).symm))
              | coe y => exact ⟨y, hz ▸ hmem, rfl⟩
            · rintro ⟨y, hyU, heq⟩; rwa [heq]
          rw [heq2]
          exact isOpen_biUnion fun y _ ↦ hopen x y
  refine ⟨?_, ?_⟩
  · rw [hcont_iff]
    intro x z
    have heq : {p : (ClosedExtension X ≃ₜ ClosedExtension X) ×
          (ClosedExtension X ≃ₜ ClosedExtension X) |
          (p.1.trans p.2) (ClosedExtension.some x) = ClosedExtension.some z} =
        ⋃ y : X, ({f | f (ClosedExtension.some x) = ClosedExtension.some y} ×ˢ
          {g | g (ClosedExtension.some y) = ClosedExtension.some z}) := by
      ext ⟨f, g⟩
      simp only [mem_ofPred_eq, Homeomorph.trans_apply, mem_iUnion, mem_prod]
      constructor
      · intro hgf
        cases hf : f (ClosedExtension.some x) with
        | point =>
          exfalso
          exact ClosedExtension.some_ne_point x
            (f.injective (hf.trans (closedExtension_fixes_point f).symm))
        | coe y => exact ⟨y, rfl, hf ▸ hgf⟩
      · rintro ⟨y, hfy, hgz⟩; rw [hfy, hgz]
    rw [heq]
    exact isOpen_iUnion fun y ↦ (hsub x y).prod (hsub y z)
  · rw [hcont_iff]
    intro x y
    have heq : {h : ClosedExtension X ≃ₜ ClosedExtension X |
          h.symm (ClosedExtension.some x) = ClosedExtension.some y} =
        {h | h (ClosedExtension.some y) = ClosedExtension.some x} := by
      ext h
      change h.symm (ClosedExtension.some x) = ClosedExtension.some y ↔
        h (ClosedExtension.some y) = ClosedExtension.some x
      rw [Homeomorph.symm_apply_eq, eq_comm]
    rw [heq]
    exact hsub y x

end ClosedExtension

/-! ### 5. Open extension (`OpenExtension X`) -/

section OpenExtension

/-- Every autohomeomorphism of `OpenExtension X` fixes `OpenExtension.point`. -/
theorem openExtension_fixes_point (h : OpenExtension X ≃ₜ OpenExtension X) :
    h OpenExtension.point = OpenExtension.point := by
  have hpc : IsClosed ({OpenExtension.point} : Set (OpenExtension X)) := by
    rw [← isOpen_compl_iff, OpenExtension.isOpen_iff]
    exact ⟨by
      have : OpenExtension.some ⁻¹' ({OpenExtension.point} : Set (OpenExtension X))ᶜ = univ := by
        ext x; simp
      rw [this]; exact isOpen_univ, fun hp ↦ absurd rfl hp⟩
  have himg : IsClosed ({h OpenExtension.point} : Set (OpenExtension X)) := by
    rw [← image_singleton]
    exact (h.isClosed_image (s := {OpenExtension.point})).2 hpc
  by_contra hne
  have hopen : IsOpen ({h OpenExtension.point}ᶜ : Set (OpenExtension X)) := himg.isOpen_compl
  have hmem : OpenExtension.point ∈ ({h OpenExtension.point}ᶜ : Set (OpenExtension X)) :=
    fun heq ↦ hne (mem_singleton_iff.1 heq).symm
  have huniv : ({h OpenExtension.point}ᶜ : Set (OpenExtension X)) = univ :=
    (OpenExtension.isOpen_iff.1 hopen).2 hmem
  have : h OpenExtension.point ∈ ({h OpenExtension.point}ᶜ : Set (OpenExtension X)) :=
    huniv ▸ mem_univ _
  exact this rfl

/-- Lift an autohomeomorphism of `X` to `OpenExtension X` fixing `point`. -/
def openExtensionLift (f : X ≃ₜ X) : OpenExtension X ≃ₜ OpenExtension X where
  toEquiv :=
    { toFun := fun z ↦ match z with
        | OpenExtension.point => OpenExtension.point
        | OpenExtension.some x => OpenExtension.some (f x)
      invFun := fun z ↦ match z with
        | OpenExtension.point => OpenExtension.point
        | OpenExtension.some x => OpenExtension.some (f.symm x)
      left_inv := fun z ↦ by
        cases z with
        | point => rfl
        | coe x => exact congrArg OpenExtension.some (f.symm_apply_apply x)
      right_inv := fun z ↦ by
        cases z with
        | point => rfl
        | coe x => exact congrArg OpenExtension.some (f.apply_symm_apply x) }
  continuous_toFun := by
    rw [continuous_def]
    intro s hs
    rw [OpenExtension.isOpen_iff] at hs ⊢
    refine ⟨?_, fun hp ↦ by rw [hs.2 hp]; exact preimage_univ⟩
    have heq : OpenExtension.some ⁻¹' ((fun z ↦ match z with
          | OpenExtension.point => OpenExtension.point
          | OpenExtension.some x => OpenExtension.some (f x)) ⁻¹' s) =
        f ⁻¹' (OpenExtension.some ⁻¹' s) := by ext x; rfl
    change IsOpen (OpenExtension.some ⁻¹' ((fun z ↦ match z with
          | OpenExtension.point => OpenExtension.point
          | OpenExtension.some x => OpenExtension.some (f x)) ⁻¹' s))
    rw [heq]
    exact hs.1.preimage f.continuous
  continuous_invFun := by
    rw [continuous_def]
    intro s hs
    rw [OpenExtension.isOpen_iff] at hs ⊢
    refine ⟨?_, fun hp ↦ by rw [hs.2 hp]; exact preimage_univ⟩
    have heq : OpenExtension.some ⁻¹' ((fun z ↦ match z with
          | OpenExtension.point => OpenExtension.point
          | OpenExtension.some x => OpenExtension.some (f.symm x)) ⁻¹' s) =
        f.symm ⁻¹' (OpenExtension.some ⁻¹' s) := by ext x; rfl
    change IsOpen (OpenExtension.some ⁻¹' ((fun z ↦ match z with
          | OpenExtension.point => OpenExtension.point
          | OpenExtension.some x => OpenExtension.some (f.symm x)) ⁻¹' s))
    rw [heq]
    exact hs.1.preimage f.symm.continuous

/-- `Homeo(OpenExtension X)` is equivalent to `Homeo(X)`. -/
noncomputable def openExtensionHomeoEquiv :
    (OpenExtension X ≃ₜ OpenExtension X) ≃ (X ≃ₜ X) := by
  have hsome : ∀ (h : OpenExtension X ≃ₜ OpenExtension X) (x : X),
      ∃ y : X, h (OpenExtension.some x) = OpenExtension.some y := fun h x ↦ by
    cases hz : h (OpenExtension.some x) with
    | point =>
      exfalso
      have := h.injective (hz.trans (openExtension_fixes_point h).symm)
      exact OpenExtension.some_ne_point x this
    | coe y => exact ⟨y, rfl⟩
  let restrict (h : OpenExtension X ≃ₜ OpenExtension X) : X ≃ₜ X :=
    { toEquiv :=
        { toFun := fun x ↦ (hsome h x).choose
          invFun := fun y ↦ (hsome h.symm y).choose
          left_inv := fun x ↦ OpenExtension.some_injective (by
            rw [← (hsome h.symm _).choose_spec, ← (hsome h x).choose_spec, h.symm_apply_apply])
          right_inv := fun y ↦ OpenExtension.some_injective (by
            rw [← (hsome h _).choose_spec, ← (hsome h.symm y).choose_spec, h.apply_symm_apply]) }
      continuous_toFun := by
        rw [continuous_def]
        intro u hu
        have hu' : IsOpen (OpenExtension.some '' u : Set (OpenExtension X)) :=
          OpenExtension.isOpen_iff.2 ⟨by simp [hu], fun ⟨x, _, hx⟩ ↦
            absurd hx (OpenExtension.some_ne_point x)⟩
        have hpre := (OpenExtension.isOpen_iff.1 (hu'.preimage h.continuous)).1
        convert hpre using 1
        ext x
        simp only [mem_preimage, mem_image]
        change (hsome h x).choose ∈ u ↔
          ∃ a ∈ u, OpenExtension.some a = h (OpenExtension.some x)
        have hspec := (hsome h x).choose_spec
        constructor
        · intro hm; exact ⟨_, hm, hspec.symm⟩
        · rintro ⟨a, hau, hae⟩
          exact OpenExtension.some_injective (hae.trans hspec) ▸ hau
      continuous_invFun := by
        rw [continuous_def]
        intro u hu
        have hu' : IsOpen (OpenExtension.some '' u : Set (OpenExtension X)) :=
          OpenExtension.isOpen_iff.2 ⟨by simp [hu], fun ⟨x, _, hx⟩ ↦
            absurd hx (OpenExtension.some_ne_point x)⟩
        have hpre := (OpenExtension.isOpen_iff.1 (hu'.preimage h.symm.continuous)).1
        convert hpre using 1
        ext y
        simp only [mem_preimage, mem_image]
        change (hsome h.symm y).choose ∈ u ↔
          ∃ a ∈ u, OpenExtension.some a = h.symm (OpenExtension.some y)
        have hspec := (hsome h.symm y).choose_spec
        constructor
        · intro hm; exact ⟨_, hm, hspec.symm⟩
        · rintro ⟨a, hau, hae⟩
          exact OpenExtension.some_injective (hae.trans hspec) ▸ hau }
  exact
    { toFun := restrict
      invFun := openExtensionLift
      left_inv := fun h ↦ by
        ext z
        cases z with
        | point => exact (openExtension_fixes_point h).symm
        | coe x => exact ((hsome h x).choose_spec).symm
      right_inv := fun f ↦ by
        ext x
        exact OpenExtension.some_injective ((hsome (openExtensionLift f) x).choose_spec).symm }

theorem openExtensionLift_trans (f g : X ≃ₜ X) :
    openExtensionLift (f.trans g) = (openExtensionLift f).trans (openExtensionLift g) := by
  ext z
  cases z with
  | point => rfl
  | coe x => rfl

/-- Every open extension has the homeomorphism fixed-point property (fixing `point`). -/
theorem openExtension_hfpp : HomeomorphismFixedPointProperty (OpenExtension X) :=
  ⟨fun h ↦ ⟨OpenExtension.point, openExtension_fixes_point h⟩⟩

/-- For nonempty `X`, `OpenExtension X` is not homogeneous. -/
theorem openExtension_not_homogeneous [Nonempty X] : ¬HomogeneousSpace (OpenExtension X) := by
  intro _
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨h, hh⟩ := HomogeneousSpace.out OpenExtension.point (OpenExtension.some x)
  rw [openExtension_fixes_point h] at hh
  exact OpenExtension.point_ne_some x hh

/-- For nonempty `X`, `OpenExtension X` does not have open orbits. -/
theorem openExtension_not_openOrbits [Nonempty X] : ¬OpenOrbitsSpace (OpenExtension X) := by
  intro _
  obtain ⟨x⟩ := ‹Nonempty X›
  have hpo : IsOpen {y : OpenExtension X |
      ∃ h : OpenExtension X ≃ₜ OpenExtension X, h OpenExtension.point = y} :=
    OpenOrbitsSpace.out OpenExtension.point
  have huniv : {y : OpenExtension X |
      ∃ h : OpenExtension X ≃ₜ OpenExtension X, h OpenExtension.point = y} = univ :=
    (OpenExtension.isOpen_iff.1 hpo).2 ⟨Homeomorph.refl _, rfl⟩
  have hmem : OpenExtension.some x ∈ {y : OpenExtension X |
      ∃ h : OpenExtension X ≃ₜ OpenExtension X, h OpenExtension.point = y} :=
    huniv ▸ mem_univ _
  obtain ⟨h, hh⟩ := hmem
  rw [openExtension_fixes_point h] at hh
  exact OpenExtension.point_ne_some x hh

/-- `OpenExtension X` is rigid iff `X` is rigid. -/
theorem openExtension_rigid_iff : RigidSpace (OpenExtension X) ↔ RigidSpace X := by
  constructor
  · intro _
    refine ⟨fun f ↦ ?_⟩
    have h := RigidSpace.out (openExtensionLift f)
    ext x
    exact OpenExtension.some_injective (congrArg (fun k ↦ k (OpenExtension.some x)) h)
  · intro _
    refine ⟨fun h ↦ ?_⟩
    have hf : openExtensionHomeoEquiv h = Homeomorph.refl X := RigidSpace.out _
    have h1 := congrArg openExtensionHomeoEquiv.symm hf
    rw [Equiv.symm_apply_apply] at h1
    rw [h1]
    ext z
    cases z with
    | point => rfl
    | coe x => rfl

/-- `OpenExtension X` has a finite homeomorphism group iff `X` does. -/
theorem openExtension_finiteHomeo_iff :
    FiniteHomeomorphismGroup (OpenExtension X) ↔ FiniteHomeomorphismGroup X := by
  constructor
  · intro h; have := h.out
    exact ⟨Finite.of_equiv _ openExtensionHomeoEquiv⟩
  · intro h; have := h.out
    exact ⟨Finite.of_equiv _ openExtensionHomeoEquiv.symm⟩

/-- `OpenExtension X` has a countable homeomorphism group iff `X` does. -/
theorem openExtension_countableHomeo_iff :
    CountableHomeomorphismGroup (OpenExtension X) ↔ CountableHomeomorphismGroup X := by
  constructor
  · intro h; have := h.out
    exact ⟨Countable.of_equiv _ openExtensionHomeoEquiv⟩
  · intro h; have := h.out
    exact ⟨Countable.of_equiv _ openExtensionHomeoEquiv.symm⟩

/-- `OpenExtension X` has an abelian homeomorphism group iff `X` does. -/
theorem openExtension_abelian_iff :
    AbelianHomeomorphismGroup (OpenExtension X) ↔ AbelianHomeomorphismGroup X := by
  constructor
  · intro _
    refine ⟨fun f g ↦ ?_⟩
    have h := AbelianHomeomorphismGroup.out (openExtensionLift f) (openExtensionLift g)
    rw [← openExtensionLift_trans, ← openExtensionLift_trans] at h
    exact openExtensionHomeoEquiv.symm.injective h
  · intro _
    refine ⟨fun h₁ h₂ ↦ ?_⟩
    rw [← openExtensionHomeoEquiv.symm_apply_apply h₁,
      ← openExtensionHomeoEquiv.symm_apply_apply h₂]
    change (openExtensionLift _).trans (openExtensionLift _) =
      (openExtensionLift _).trans (openExtensionLift _)
    rw [← openExtensionLift_trans, ← openExtensionLift_trans,
      AbelianHomeomorphismGroup.out]

/-- `OpenExtension X` has a torsion homeomorphism group iff `X` does. -/
theorem openExtension_torsion_iff :
    TorsionHomeomorphismGroup (OpenExtension X) ↔ TorsionHomeomorphismGroup X := by
  have hiter : ∀ (f : X ≃ₜ X) (n : ℕ) (x : X),
      (openExtensionLift f : OpenExtension X → OpenExtension X)^[n] (OpenExtension.some x) =
        OpenExtension.some ((f : X → X)^[n] x) := fun f n ↦ by
    induction n with
    | zero => intro x; rfl
    | succ n ih =>
      intro x
      rw [Function.iterate_succ_apply', Function.iterate_succ_apply', ih x]
      rfl
  constructor
  · intro _
    refine ⟨fun f ↦ ?_⟩
    obtain ⟨n, hn, hfn⟩ := TorsionHomeomorphismGroup.out (openExtensionLift f)
    refine ⟨n, hn, funext fun x ↦ ?_⟩
    have := congrFun hfn (OpenExtension.some x)
    rw [hiter] at this
    exact OpenExtension.some_injective this
  · intro _
    refine ⟨fun h ↦ ?_⟩
    obtain ⟨n, hn, hfn⟩ := TorsionHomeomorphismGroup.out (openExtensionHomeoEquiv h)
    refine ⟨n, hn, funext fun z ↦ ?_⟩
    have heq : h = openExtensionLift (openExtensionHomeoEquiv h) :=
      (openExtensionHomeoEquiv.symm_apply_apply h).symm
    rw [heq]
    cases z with
    | point => exact Function.iterate_fixed rfl n
    | coe x =>
      rw [hiter, congrFun hfn x]
      rfl

/-- `OpenExtension X` has finitely many orbits iff `X` does. -/
theorem openExtension_finitelyManyOrbits_iff :
    FinitelyManyOrbitsSpace (OpenExtension X) ↔ FinitelyManyOrbitsSpace X := by
  rw [finitelyManyOrbitsSpace_iff_exists_finite_set, finitelyManyOrbitsSpace_iff_exists_finite_set]
  constructor
  · rintro ⟨S, hSf, hScov⟩
    refine ⟨OpenExtension.some ⁻¹' S, hSf.preimage OpenExtension.some_injective.injOn,
      fun x ↦ ?_⟩
    obtain ⟨s, hsS, h, hhs⟩ := hScov (OpenExtension.some x)
    cases s with
    | point =>
      exfalso
      rw [openExtension_fixes_point h] at hhs
      exact OpenExtension.point_ne_some x hhs
    | coe a =>
      refine ⟨a, hsS, openExtensionHomeoEquiv h, OpenExtension.some_injective ?_⟩
      have heq : h = openExtensionLift (openExtensionHomeoEquiv h) :=
        (openExtensionHomeoEquiv.symm_apply_apply h).symm
      rw [heq] at hhs
      exact hhs
  · rintro ⟨S, hSf, hScov⟩
    refine ⟨insert OpenExtension.point (OpenExtension.some '' S),
      (hSf.image _).insert _, fun z ↦ ?_⟩
    cases z with
    | point => exact ⟨OpenExtension.point, mem_insert _ _, Homeomorph.refl _, rfl⟩
    | coe x =>
      obtain ⟨a, haS, f, hfa⟩ := hScov x
      exact ⟨OpenExtension.some a, mem_insert_of_mem _ ⟨a, haS, rfl⟩,
        openExtensionLift f, congrArg OpenExtension.some hfa⟩

/-- For any discrete space `X`, `OpenExtension X` has a compact-open topological homeomorphism
group (its compact-open topology equals the pointwise convergence topology on `Homeo(X)`). -/
theorem openExtension_compactOpenHomeoGroup_of_discrete [DiscreteTopology X] :
    CompactOpenHomeoGroup (OpenExtension X) := by
  let : TopologicalSpace (OpenExtension X ≃ₜ OpenExtension X) :=
    compactOpenHomeoTopology (OpenExtension X)
  have hsub : ∀ x y : X,
      IsOpen {h : OpenExtension X ≃ₜ OpenExtension X |
        h (OpenExtension.some x) = OpenExtension.some y} := fun x y ↦ by
    have hUo : IsOpen ({OpenExtension.some y} : Set (OpenExtension X)) :=
      OpenExtension.isOpen_iff.2 ⟨isOpen_discrete _, fun hp ↦
        absurd (mem_singleton_iff.1 hp) (OpenExtension.point_ne_some y)⟩
    have heq : {h : OpenExtension X ≃ₜ OpenExtension X |
          h (OpenExtension.some x) = OpenExtension.some y} =
        Homeomorph.toContinuousMap ⁻¹' {f : C(OpenExtension X, OpenExtension X) |
          MapsTo f {OpenExtension.some x} {OpenExtension.some y}} := by
      ext h
      simp [MapsTo]
    rw [heq]
    exact (ContinuousMap.isOpen_setOfPred_mapsTo isCompact_singleton hUo).preimage
      continuous_induced_dom
  have hcont_iff : ∀ {Y : Type u} [TopologicalSpace Y]
      (φ : Y → (OpenExtension X ≃ₜ OpenExtension X)),
      Continuous φ ↔
        ∀ x y : X, IsOpen {p : Y | φ p (OpenExtension.some x) = OpenExtension.some y} :=
    fun {Y} _ φ ↦ by
      constructor
      · intro hφ x y; exact (hsub x y).preimage hφ
      · intro hopen
        rw [continuous_induced_rng]
        change Continuous (fun p : Y ↦ (φ p).toContinuousMap)
        rw [ContinuousMap.compactOpen_eq, continuous_generateFrom_iff]
        rintro _ ⟨K, hKc, U, hUo, rfl⟩
        by_cases hpU : OpenExtension.point ∈ U
        · have hUuniv : U = univ := (OpenExtension.isOpen_iff.1 hUo).2 hpU
          subst hUuniv
          convert isOpen_univ using 1
          ext p; simp [MapsTo]
        · by_cases hpK : OpenExtension.point ∈ K
          · convert isOpen_empty using 1
            ext p
            simp only [mem_preimage, mem_ofPred_eq, MapsTo, Homeomorph.coe_toContinuousMap,
              mem_empty_iff_false, iff_false]
            intro hm
            have := hm hpK
            rw [openExtension_fixes_point (φ p)] at this
            exact hpU this
          · have hKf : K.Finite := by
              have hc : IsCompact (OpenExtension.some ⁻¹' K) := by
                rw [OpenExtension.isOpenEmbedding_some.isCompact_iff,
                  OpenExtension.image_some_preimage_some hpK]
                exact hKc
              have hXfin := hc.finite_of_discrete
              rw [← OpenExtension.image_some_preimage_some hpK]
              exact hXfin.image OpenExtension.some
            have heq : (fun p : Y ↦ (φ p).toContinuousMap) ⁻¹' {f | MapsTo f K U} =
                ⋂ z ∈ K, {p : Y | φ p z ∈ U} := by
              ext p; simp [MapsTo]
            rw [heq]
            refine hKf.isOpen_biInter fun z hzK ↦ ?_
            cases z with
            | point => exact absurd hzK hpK
            | coe x =>
              have heq2 : {p : Y | φ p (OpenExtension.some x) ∈ U} =
                  ⋃ y ∈ OpenExtension.some ⁻¹' U,
                    {p : Y | φ p (OpenExtension.some x) = OpenExtension.some y} := by
                ext p
                simp only [mem_ofPred_eq, mem_iUnion, mem_preimage]
                constructor
                · intro hmem
                  cases hz : φ p (OpenExtension.some x) with
                  | point =>
                    exfalso
                    exact OpenExtension.some_ne_point x
                      ((φ p).injective (hz.trans (openExtension_fixes_point (φ p)).symm))
                  | coe y => exact ⟨y, hz ▸ hmem, rfl⟩
                · rintro ⟨y, hyU, heq⟩; rwa [heq]
              rw [heq2]
              exact isOpen_biUnion fun y _ ↦ hopen x y
  refine ⟨?_, ?_⟩
  · rw [hcont_iff]
    intro x z
    have heq : {p : (OpenExtension X ≃ₜ OpenExtension X) ×
          (OpenExtension X ≃ₜ OpenExtension X) |
          (p.1.trans p.2) (OpenExtension.some x) = OpenExtension.some z} =
        ⋃ y : X, ({f | f (OpenExtension.some x) = OpenExtension.some y} ×ˢ
          {g | g (OpenExtension.some y) = OpenExtension.some z}) := by
      ext ⟨f, g⟩
      simp only [mem_ofPred_eq, Homeomorph.trans_apply, mem_iUnion, mem_prod]
      constructor
      · intro hgf
        cases hf : f (OpenExtension.some x) with
        | point =>
          exfalso
          exact OpenExtension.some_ne_point x
            (f.injective (hf.trans (openExtension_fixes_point f).symm))
        | coe y => exact ⟨y, rfl, hf ▸ hgf⟩
      · rintro ⟨y, hfy, hgz⟩; rw [hfy, hgz]
    rw [heq]
    exact isOpen_iUnion fun y ↦ (hsub x y).prod (hsub y z)
  · rw [hcont_iff]
    intro x y
    have heq : {h : OpenExtension X ≃ₜ OpenExtension X |
          h.symm (OpenExtension.some x) = OpenExtension.some y} =
        {h | h (OpenExtension.some y) = OpenExtension.some x} := by
      ext h
      change h.symm (OpenExtension.some x) = OpenExtension.some y ↔
        h (OpenExtension.some y) = OpenExtension.some x
      rw [Homeomorph.symm_apply_eq, eq_comm]
    rw [heq]
    exact hsub y x

end OpenExtension

end TopologyByExample.HomeoGroups

end

end _Consolidated_012
