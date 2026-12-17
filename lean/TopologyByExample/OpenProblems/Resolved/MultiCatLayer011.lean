/-
Copyright (c) 2026 Evgenii Pavlov, David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver, Deklan Webster
-/
module

import Mathlib.Order.Filter.Ultrafilter.Cardinality
import Mathlib.Topology.Separation.Connected
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.NamedGHI
public import TopologyByExample.OpenProblems.FrontierMined.NamedJKLM
public import TopologyByExample.OpenProblems.Resolved.FrontierMinedCurated100Shard07
import TopologyByExample.Spaces.CWManifoldLandmarks
import TopologyByExample.Spaces.CWWedgeLandmarks
public import TopologyByExample.Spaces.CocountableRealCone
import TopologyByExample.Spaces.DoubleUltrafilter
import TopologyByExample.Spaces.OrderedRigidity
import TopologyByExample.Spaces.RigidTreeAttachment
import TopologyByExample.Spaces.TwoLimitSequence
import TopologyByExample.Theorems.CWComplexExclusions
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CountableObstructions
import TopologyByExample.Theorems.TinyBundle064
import TopologyByExample.Theorems.DispersionHomotopy
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.EngelkingIntegration
import TopologyByExample.Theorems.TinyBundle024
import TopologyByExample.Theorems.TinyBundle021
import TopologyByExample.Theorems.HomeomorphismGroupOperators
public import TopologyByExample.Theorems.TinyBundle013
import TopologyByExample.Theorems.KCSquare
import TopologyByExample.Theorems.OrderedCountableClosed
import TopologyByExample.Theorems.OrderedTreeProperties
public import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.RigidEnvelopeProperties
import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.SparseTwin029
import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.UniqueSequentialPaths
import TopologyByExample.Theorems.TinyBundle015
import TopologyByExample.Theorems.ApexConsequences

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer011`

DAG-level domain-clustered bundle of 8 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: ArithmeticBihomogeneity.lean
section _Consolidated_001

/-!
# Bihomogeneity of the Golomb and Kirch spaces

A homeomorphism interchanging two points sends the first to the second. Thus the existing
obstructions to homogeneity in these two spaces also rule out bihomogeneity.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.ArithmeticBihomogeneity

/-- TBE-OP-5614. The Golomb space is not bihomogeneous. -/
public theorem golomb : ¬ FrontierMined.PartialMatchGolombSpaceHasBihomogeneous := by
  intro h
  let : BihomogeneousSpace GolombSpace := h
  exact GolombSpace.not_homogeneous PolishSpaces.bihomogeneous_homogeneous

/-- TBE-OP-5647. The Kirch space is not bihomogeneous. -/
public theorem kirch : ¬ FrontierMined.PartialMatchKirchSpaceHasBihomogeneous := by
  intro h
  let : BihomogeneousSpace KirchSpace := h
  exact KirchSpace.not_homogeneous PolishSpaces.bihomogeneous_homogeneous

end TopologyByExample.OpenProblems.Solutions.ArithmeticBihomogeneity

end _Consolidated_001

-- Source: BiconnectedHomotopy.lean
section _Consolidated_002

/-!
# The homotopy groups of biconnected spaces

Every path component of a biconnected space contracts. All positive homotopy
groups therefore vanish at every basepoint.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.BiconnectedHomotopy

open FrontierMined

/-- A biconnected space has torsion-free fundamental groups. -/
theorem op9737 : ¬Curated100Frontier9737 := by
  rintro ⟨X, _, _, hn⟩
  exact hn BiconnectedSpace.torsionFreeFundamentalGroup

/-- A biconnected space is aspherical. -/
theorem op9739 : ¬Curated100Frontier9739 := by
  rintro ⟨X, _, _, hn⟩
  exact hn BiconnectedSpace.aspherical

/-- A biconnected space has abelian fundamental groups. -/
theorem op10186 : ¬Curated100Frontier10186 := by
  rintro ⟨X, _, _, hn⟩
  exact hn BiconnectedSpace.abelianFundamentalGroup

end TopologyByExample.OpenProblems.Solutions.BiconnectedHomotopy

end

end _Consolidated_002

-- Source: FiniteSupports.lean
section _Consolidated_003

/-!
# Preserving based homotopy classes in ultraconnected extensions

Adjoin to a compact path-connected CW complex X a point for each finite
subset F. Every neighbourhood of this point must contain F and the new
points corresponding to all subsets of F. The union of two supports
provides a common specialization. Every compact subset of the extension
uses only finitely many supports.

The key fact is that a finite subset of X can be moved to a prescribed
basepoint by a map homotopic to the identity relative to the basepoint.
Move one point at a time, using a local contraction followed by a path
and cutting off the time parameter outside a neighbourhood of the point.
Thus any proposed homotopy in the extension can be sent back to X by
collapsing the finitely many supports occurring in it. This proves
injectivity on all homotopy groups.

For a hyperconnected variant, adjoin an uncountable set and require every
nonempty open set to contain all but countably many added points. Compact
sets again contain only finitely many new points, which can now be
retracted to the basepoint without changing X.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.FiniteSupports

open FrontierMined

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- On each compact set we can map back to X, with the composite on X
homotopic to the identity while fixing the chosen basepoint. -/
private def Returns (i : C(X, Y)) : Prop :=
  ∀ b : X, ∀ K : Set Y, IsCompact K → ∃ r : Y → X, ContinuousOn r K ∧
    ∃ f : C(X, X), (ContinuousMap.id X).HomotopicRel f {b} ∧ ∀ x, r (i x) = f x

private theorem reflects {i : C(X, Y)} (hi : Returns i)
    {A : Type} [TopologicalSpace A] [CompactSpace A] {S : Set A}
    {u v : C(A, X)} {b : X} (hu : ∀ x ∈ S, u x = b) (hv : ∀ x ∈ S, v x = b)
    (h : (i.comp u).HomotopicRel (i.comp v) S) : u.HomotopicRel v S := by
  obtain ⟨H⟩ := h
  obtain ⟨r, hr, f, ⟨F⟩, he⟩ := hi b _ (isCompact_range H.continuous)
  have pre (w : C(A, X)) (hw : ∀ x ∈ S, w x = b) : w.HomotopicRel (f.comp w) S := by
    exact ⟨{
      toContinuousMap := ⟨fun p ↦ F (p.1, w p.2),
        F.continuous.comp (continuous_fst.prodMk (w.continuous.comp continuous_snd))⟩
      map_zero_left := fun x ↦ F.map_zero_left (w x)
      map_one_left := fun x ↦ F.map_one_left (w x)
      prop' := fun t x hx ↦ F.prop' t _ (hw _ hx) }⟩
  refine (pre u hu).trans (ContinuousMap.HomotopicRel.trans ?_ (pre v hv).symm)
  exact ⟨{
    toContinuousMap := ⟨fun p ↦ r (H p),
      hr.comp_continuous H.continuous (fun p ↦ mem_range_self p)⟩
    map_zero_left := fun x ↦ (congrArg r (H.map_zero_left x)).trans (he (u x))
    map_one_left := fun x ↦ (congrArg r (H.map_one_left x)).trans (he (v x))
    prop' := fun t x hx ↦ (congrArg r (H.prop' t x hx)).trans (he (u x)) }⟩

private theorem fundamental {i : C(X, Y)} (hi : Returns i) (b : X) :
    Function.Injective (FundamentalGroup.map i b) := by
  have paths (p q : Path.Homotopic.Quotient b b)
      (he : p.map i = q.map i) : p = q := by
    revert he
    refine Quotient.inductionOn₂ p q fun u v h ↦ ?_
    have ends (w : Path b b) : ∀ t ∈ ({0, 1} : Set I), w.toContinuousMap t = b := by
      rintro _ (rfl | h)
      · exact w.source
      · rw [mem_singleton_iff.mp h]
        exact w.target
    exact Path.Homotopic.Quotient.eq.mpr
      (reflects hi (ends u) (ends v) (Path.Homotopic.Quotient.exact h))
  intro p q h
  exact congrArg FundamentalGroup.fromPath (paths p.toPath q.toPath
    (congrArg FundamentalGroup.toPath h))

private theorem nonabelian {i : C(X, Y)} (hi : Returns i)
    (h : ¬AbelianFundamentalGroupSpace X) : ¬AbelianFundamentalGroupSpace Y := by
  intro he
  apply h
  refine ⟨fun b u v ↦ fundamental hi b ?_⟩
  rw [map_mul, map_mul, he.out]

private theorem torsion {i : C(X, Y)} (hi : Returns i)
    (h : ¬TorsionFreeFundamentalGroupSpace X) : ¬TorsionFreeFundamentalGroupSpace Y := by
  intro he
  apply h
  refine ⟨fun b u n hn hu ↦ fundamental hi b ?_⟩
  rw [map_one]
  exact he.out _ _ _ hn (by rw [← map_pow, hu, map_one])

private theorem higher {i : C(X, Y)} (hi : Returns i)
    (h : ¬AsphericalSpace X) : ¬AsphericalSpace Y := by
  intro he
  apply h
  refine ⟨fun b n hn ↦ ⟨fun p q ↦ ?_⟩⟩
  refine Quotient.inductionOn₂ p q fun u v ↦ Quotient.sound ?_
  let lift (w : GenLoop (Fin n) X b) : GenLoop (Fin n) Y (i b) :=
    ⟨i.comp w.val, fun t ht ↦ congrArg i (w.property t ht)⟩
  have eq := (he.out (i b) n hn).elim
    (Quotient.mk (GenLoop.Homotopic.setoid (Fin n) (i b)) (lift u))
    (Quotient.mk (GenLoop.Homotopic.setoid (Fin n) (i b)) (lift v))
  exact reflects hi u.property v.property (Quotient.exact eq)


private theorem move [T4Space X] [PathConnectedSpace X] (hl : LocallyContractibleSpace X)
    (b x : X) : ∃ f : C(X, X), (ContinuousMap.id X).HomotopicRel f {b} ∧ f x = b := by
  classical
  by_cases h : x = b
  · exact ⟨_, .refl _, h⟩
  obtain ⟨V, hV, hv, hc⟩ := hl x Set.univ Filter.univ_mem
  let inc : C(V, X) := ⟨Subtype.val, continuous_subtypeVal⟩
  have hn : inc.Nullhomotopic := hc.comp_right ⟨Subtype.val, continuous_subtypeVal⟩
  obtain ⟨a, ⟨H⟩⟩ := hn
  obtain ⟨p⟩ := PathConnectedSpace.joined a b
  let G : inc.Homotopy (ContinuousMap.const V b) := H.trans p.toHomotopyConst
  obtain ⟨K, hk, hkc, hs⟩ := exists_mem_nhds_isClosed_subset
    (Filter.inter_mem hv (isClosed_singleton.isOpen_compl.mem_nhds (show x ∉ {b} from h)))
  obtain ⟨φ, hφ, h₀, h₁⟩ := CompletelyRegularSpace.completely_regular x (interior K)ᶜ
    isOpen_interior.isClosed_compl (not_not.mpr (mem_interior_iff_mem_nhds.mpr hk))
  let τ (z : I × X) := z.1 * unitInterval.symm (φ z.2)
  have hτ : Continuous τ :=
    continuous_fst.mul (unitInterval.continuous_symm.comp (hφ.comp continuous_snd))
  let g (z : I × X) : X := if hy : z.2 ∈ K then G (τ z, ⟨z.2, (hs hy).1⟩) else z.2
  have hg : Continuous g := by
    let A := (Prod.snd : I × X → X) ⁻¹' K
    let B := (Prod.snd : I × X → X) ⁻¹' (interior K)ᶜ
    have hA : ContinuousOn g A := by
      refine continuousOn_iff_continuous_domRestrict.mpr ?_
      let m : A → V := fun z ↦ ⟨z.val.2, (hs z.property).1⟩
      have hm : Continuous m := continuous_subtypeVal.snd.subtype_mk _
      refine (G.continuous.comp ((hτ.comp continuous_subtypeVal).prodMk hm)).congr ?_
      intro z
      change G (τ z.val, m z) = g z.val
      unfold g
      rw [dite_eq_left (show z.val.2 ∈ K from z.property)]
    have hB : ContinuousOn g B := by
      apply continuous_snd.continuousOn.congr
      intro z hz
      unfold g
      split
      · have ht : φ z.2 = 1 := h₁ hz
        simp only [τ, ht, unitInterval.symm_one, mul_zero]
        exact G.map_zero_left _
      · rfl
    have he : A ∪ B = univ := eq_univ_of_forall fun z ↦
      (em (z.2 ∈ interior K)).imp (fun h ↦ show z.2 ∈ K from interior_subset h) id
    have hh := hA.union_of_isClosed hB (hkc.preimage continuous_snd)
      (isOpen_interior.isClosed_compl.preimage continuous_snd)
    exact continuousOn_univ.mp (he ▸ hh)
  let f : C(X, X) := ⟨fun y ↦ g (1, y), hg.comp (continuous_const.prodMk continuous_id)⟩
  refine ⟨f, ⟨{
    toContinuousMap := ⟨g, hg⟩
    map_zero_left := ?_
    map_one_left := fun _ ↦ rfl
    prop' := ?_ }⟩, ?_⟩
  · intro y
    change g (0, y) = y
    unfold g
    split
    · simp only [τ, zero_mul]
      exact G.map_zero_left _
    · rfl
  · intro t y hy
    have ey : y = b := hy
    subst y
    change g (t, b) = b
    unfold g
    exact dite_eq_right (show b ∉ K from fun hb ↦ (hs hb).2 rfl)
  · change g (1, x) = b
    simp only [g, dite_eq_left (mem_of_mem_nhds hk), τ, h₀, unitInterval.symm_zero, mul_one]
    exact G.map_one_left _

private theorem collapse [T4Space X] [PathConnectedSpace X] (hl : LocallyContractibleSpace X)
    (b : X) {S : Set X} (hs : S.Finite) :
    ∃ f : C(X, X), (ContinuousMap.id X).HomotopicRel f {b} ∧ ∀ x ∈ S, f x = b := by
  induction S, hs using Set.Finite.induction_on with
  | empty => exact ⟨_, .refl _, by simp⟩
  | @insert x S _ _ ih =>
    obtain ⟨f, hf, he⟩ := ih
    obtain ⟨g, ⟨H⟩, hg⟩ := move hl b (f x)
    have hb : f b = b := (hf.fst_eq_snd (mem_singleton b)).symm
    have hgb : g b = b := (H.fst_eq_snd (mem_singleton b)).symm
    refine ⟨g.comp f, hf.trans ⟨{
      toHomotopy := H.toHomotopy.compContinuousMap f
      prop' := ?_ }⟩, ?_⟩
    · rintro t _ rfl
      exact H.prop' t _ hb
    · rintro y (rfl | hy)
      · exact hg
      · exact (congrArg g (he _ hy)).trans hgb


private inductive Lower (X : Type)
  | old (x : X)
  | add (s : Finset X)

namespace Lower

private instance : TopologicalSpace (Lower X) where
  IsOpen U := IsOpen (old ⁻¹' U) ∧ ∀ s, add s ∈ U →
    (∀ x ∈ s, old x ∈ U) ∧ ∀ t ⊆ s, add t ∈ U
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ ⟨fun _ _ ↦ trivial, fun _ _ ↦ trivial⟩⟩
  isOpen_inter A B ha hb := ⟨ha.1.inter hb.1, fun s h ↦
    ⟨fun x hx ↦ ⟨(ha.2 s h.1).1 x hx, (hb.2 s h.2).1 x hx⟩,
      fun t ht ↦ ⟨(ha.2 s h.1).2 t ht, (hb.2 s h.2).2 t ht⟩⟩⟩
  isOpen_sUnion A ha := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (ha U hu).1
    · rintro s ⟨U, hu, hs⟩
      obtain ⟨h, k⟩ := (ha U hu).2 _ hs
      exact ⟨fun x hx ↦ mem_sUnion.mpr ⟨_, hu, h x hx⟩,
        fun t ht ↦ mem_sUnion.mpr ⟨_, hu, k t ht⟩⟩

private def inc : C(X, Lower X) := ⟨old, continuous_def.mpr fun _ h ↦ h.1⟩

private def supp : Lower X → Finset X
  | old x => {x}
  | add s => s

private theorem spec {z : Lower X} {s} (hs : supp z ⊆ s) : z ⤳ add s := by
  refine specializes_iff_forall_open.mpr fun U hu h ↦ ?_
  cases z with
  | old x => exact (hu.2 s h).1 _ (hs (Finset.mem_singleton_self x))
  | add t => exact (hu.2 s h).2 t hs

private instance : UltraconnectedSpace (Lower X) := by
  classical
  exact ultraconnectedSpace_iff_exists_specializes.mpr fun x y ↦
    ⟨add (supp x ∪ supp y), spec Finset.subset_union_left, spec Finset.subset_union_right⟩

private def basic (V : Set X) (s : Finset X) : Set (Lower X) :=
  {z | match z with
    | old x => x ∈ V
    | add t => t ⊆ s}

private theorem basic_open {V : Set X} {s : Finset X} (hv : IsOpen V) (hs : ↑s ⊆ V) :
    IsOpen (basic V s) :=
  ⟨hv, fun _ ht ↦ ⟨fun _ hx ↦ hs (ht hx), fun _ hu ↦ Finset.Subset.trans hu ht⟩⟩

private theorem bound {K : Set (Lower X)} (hk : IsCompact K) :
    ∃ S : Set X, S.Finite ∧ ∀ s, add s ∈ K → ↑s ⊆ S := by
  have hc : K ⊆ ⋃ s, basic Set.univ s := by
    intro z _
    refine mem_iUnion.mpr ⟨supp z, ?_⟩
    cases z with
    | old _ => trivial
    | add _ => exact Finset.Subset.refl _
  obtain ⟨F, hF⟩ := hk.elim_finite_subcover _ (fun _ ↦ basic_open isOpen_univ (subset_univ _)) hc
  refine ⟨⋃ s ∈ F, (s : Set X), F.finite_toSet.biUnion (fun s _ ↦ s.finite_toSet), ?_⟩
  intro s hs x hx
  obtain ⟨t, ht, hst⟩ := mem_iUnion₂.mp (hF hs)
  exact mem_iUnion₂.mpr ⟨t, ht, (show s ⊆ t from hst) hx⟩

private theorem returns [CompactSpace X] [PathConnectedSpace X] [T2Space X]
    (hl : LocallyContractibleSpace X) : Returns (inc : C(X, Lower X)) := by
  intro b K hk
  obtain ⟨S, hs, hS⟩ := bound hk
  obtain ⟨f, hf, he⟩ := collapse hl b hs
  let r : Lower X → X
    | old x => f x
    | add _ => b
  refine ⟨r, continuousOn_iff.mpr ?_, f, hf, fun _ ↦ rfl⟩
  intro z hz U hu h
  have ho := hu.preimage f.continuous
  cases z with
  | old x =>
    refine ⟨old '' (f ⁻¹' U), ?_, mem_image_of_mem old (show x ∈ f ⁻¹' U from h), ?_⟩
    · constructor
      · rwa [preimage_image_eq _ (show Function.Injective (@old X) from fun _ _ e ↦ old.inj e)]
      · simp
    · rintro _ ⟨⟨y, hy, rfl⟩, _⟩
      exact hy
  | add s =>
    change b ∈ U at h
    have hp : ↑s ⊆ f ⁻¹' U := fun x hx ↦ (show f x ∈ U by rw [he _ (hS _ hz hx)]; exact h)
    refine ⟨_, basic_open ho hp, Finset.Subset.refl _, ?_⟩
    rintro (y | t) ht
    · exact ht.1
    · exact h

end Lower


private inductive Upper (X : Type)
  | old (x : X)
  | add (r : ℝ)

namespace Upper

private instance : TopologicalSpace (Upper X) where
  IsOpen U := IsOpen (old ⁻¹' U) ∧ (U.Nonempty → {r | add r ∉ U}.Countable)
  isOpen_univ := ⟨isOpen_univ, by simp⟩
  isOpen_inter A B ha hb := by
    refine ⟨ha.1.inter hb.1, ?_⟩
    rintro ⟨z, h, k⟩
    exact ((ha.2 ⟨z, h⟩).union (hb.2 ⟨z, k⟩)).mono fun _ hn ↦ not_and_or.mp hn
  isOpen_sUnion A ha := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (ha U hu).1
    · rintro ⟨z, U, hu, hz⟩
      apply ((ha U hu).2 ⟨z, hz⟩).mono
      exact fun _ hn h ↦ hn (mem_sUnion.mpr ⟨_, hu, h⟩)

private def inc : C(X, Upper X) := ⟨old, continuous_def.mpr fun _ h ↦ h.1⟩

private instance : PreirreducibleSpace (Upper X) where
  isPreirreducible_univ := by
    rintro U V hu hv ⟨u, _, h⟩ ⟨v, _, k⟩
    have hc := (hu.2 ⟨u, h⟩).union (hv.2 ⟨v, k⟩)
    by_contra he
    exact not_countable_univ (hc.mono fun r _ ↦ not_and_or.mp
      fun hr ↦ he ⟨add r, trivial, hr.1, hr.2⟩)

private instance : ExtremallyDisconnected (Upper X) :=
  extremallyDisconnected_of_preirreducibleSpace

private def basic (U : Set X) (E : Set ℝ) : Set (Upper X) :=
  {z | match z with
    | old x => x ∈ U
    | add r => r ∉ E}

private theorem basic_open {U : Set X} {E : Set ℝ} (hu : IsOpen U) (he : E.Countable) :
    IsOpen (basic U E) :=
  ⟨hu, fun _ ↦ he.mono fun _ h ↦ not_not.mp h⟩

private theorem finite {K : Set (Upper X)} (hk : IsCompact K) :
    (add ⁻¹' K).Finite := by
  classical
  by_contra h
  obtain ⟨S, hs, hc, hi⟩ := Set.Infinite.exists_subset_countable_infinite h
  let U (r : ℝ) := basic (Set.univ : Set X) (S \ {r})
  have ho (r) : IsOpen (U r) := basic_open isOpen_univ (hc.mono sdiff_subset)
  have hcov : K ⊆ ⋃ r, U r := by
    rintro (x | r) _
    · exact mem_iUnion.mpr ⟨0, trivial⟩
    · exact mem_iUnion.mpr ⟨r, fun hn ↦ hn.2 rfl⟩
  obtain ⟨F, hF⟩ := hk.elim_finite_subcover _ ho hcov
  refine hi (F.finite_toSet.subset ?_)
  intro r hr
  obtain ⟨s, hs', h⟩ := mem_iUnion₂.mp (hF (show add r ∈ K from hs hr))
  have e : r = s := by_contra fun hn ↦ h ⟨hr, hn⟩
  exact e.symm ▸ hs'

private theorem returns : Returns (inc : C(X, Upper X)) := by
  intro b K hk
  let r : Upper X → X
    | old x => x
    | add _ => b
  refine ⟨r, continuousOn_iff.mpr ?_, _, .refl _, fun _ ↦ rfl⟩
  intro z _ U hu h
  by_cases hb : b ∈ U
  · refine ⟨_, basic_open hu countable_empty, ?_, ?_⟩
    · cases z with
      | old x => exact h
      | add a => exact id
    · rintro (x | a) hy
      · exact hy.1
      · exact hb
  · refine ⟨_, basic_open hu (finite hk).countable, ?_, ?_⟩
    · cases z with
      | old x => exact h
      | add a => exact (hb h).elim
    · rintro (x | a) hy
      · exact hy.1
      · exact (hy.1 hy.2).elim

end Upper


open CWManifolds CWComplexes.Lefschetz

private theorem eight : Returns (Lower.inc : C(FigureEight, Lower FigureEight)) := by
  have := FigureEight.cwComplexSpace
  have := FigureEight.compactSpace
  exact Lower.returns cw_compact_locallyContractible

private theorem projective : Returns
    (Lower.inc : C(RealProjectiveThreeSpace, Lower RealProjectiveThreeSpace)) := by
  have := realProjectiveThreeSpace_cwComplexSpace
  have := realProjectiveThreeSpace_pathConnectedSpace
  exact Lower.returns cw_compact_locallyContractible

public section

/-- TBE-OP-6955. An ultraconnected space with nonabelian fundamental group. -/
theorem op6955 : Curated100Frontier6955 :=
  ⟨Lower FigureEight, inferInstance, inferInstance,
    nonabelian eight FigureEight.not_abelianFundamentalGroupSpace⟩

/-- TBE-OP-6956. An ultraconnected space with torsion in its fundamental group. -/
theorem op6956 : Curated100Frontier6956 :=
  ⟨Lower RealProjectiveThreeSpace, inferInstance, inferInstance,
    torsion projective realProjectiveThreeSpace_not_torsionFreeFundamentalGroup⟩

/-- TBE-OP-10146. A hyperconnected space with torsion in its fundamental group. -/
theorem op10146 : Curated100Frontier10146 :=
  ⟨Upper RealProjectiveThreeSpace, inferInstance, inferInstance,
    torsion Upper.returns realProjectiveThreeSpace_not_torsionFreeFundamentalGroup⟩

/-- TBE-OP-10148. A strongly connected space with torsion in its fundamental group. -/
theorem op10148 : Curated100Frontier10148 :=
  ⟨Upper RealProjectiveThreeSpace, inferInstance, inferInstance,
    torsion Upper.returns realProjectiveThreeSpace_not_torsionFreeFundamentalGroup⟩

/-- TBE-OP-10150. A hyperconnected space with nonabelian fundamental group. -/
theorem op10150 : Curated100Frontier10150 :=
  ⟨Upper FigureEight, inferInstance, inferInstance,
    nonabelian Upper.returns FigureEight.not_abelianFundamentalGroupSpace⟩

/-- TBE-OP-10152. A strongly connected space with nonabelian fundamental group. -/
theorem op10152 : Curated100Frontier10152 :=
  ⟨Upper FigureEight, inferInstance, inferInstance,
    nonabelian Upper.returns FigureEight.not_abelianFundamentalGroupSpace⟩

/-- TBE-OP-10155. A hyperconnected space with a nontrivial higher homotopy group. -/
theorem op10155 : Curated100Frontier10155 :=
  ⟨Upper RealProjectiveThreeSpace, inferInstance, inferInstance,
    higher Upper.returns realProjectiveThreeSpace_not_aspherical⟩

/-- TBE-OP-10157. A strongly connected space with a nontrivial higher homotopy group. -/
theorem op10157 : Curated100Frontier10157 :=
  ⟨Upper RealProjectiveThreeSpace, inferInstance, inferInstance,
    higher Upper.returns realProjectiveThreeSpace_not_aspherical⟩

/-- TBE-OP-10506. An extremally disconnected space with torsion in its fundamental group. -/
theorem op10506 : Curated100Frontier10506 :=
  ⟨Upper RealProjectiveThreeSpace, inferInstance, inferInstance,
    torsion Upper.returns realProjectiveThreeSpace_not_torsionFreeFundamentalGroup⟩

/-- TBE-OP-10508. An extremally disconnected space with nonabelian fundamental group. -/
theorem op10508 : Curated100Frontier10508 :=
  ⟨Upper FigureEight, inferInstance, inferInstance,
    nonabelian Upper.returns FigureEight.not_abelianFundamentalGroupSpace⟩

/-- TBE-OP-10510. An extremally disconnected space with a nontrivial higher homotopy group. -/
theorem op10510 : Curated100Frontier10510 :=
  ⟨Upper RealProjectiveThreeSpace, inferInstance, inferInstance,
    higher Upper.returns realProjectiveThreeSpace_not_aspherical⟩

/-- TBE-OP-10512. An ultraconnected space with a nontrivial higher homotopy group. -/
theorem op10512 : Curated100Frontier10512 :=
  ⟨Lower RealProjectiveThreeSpace, inferInstance, inferInstance,
    higher projective realProjectiveThreeSpace_not_aspherical⟩

end

end TopologyByExample.OpenProblems.Solutions.FiniteSupports

end _Consolidated_003

-- Source: OrderedRigidity.lean
section _Consolidated_004

/-!
# Rigid spaces with an order topology

The same order on finite words supplies all the witnesses below. Distinct
regular labels determine how many points are needed to approach each word,
so every homeomorphism fixes every word. All countable sets are closed,
while each vertex is approached from both sides.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.OrderedRigidity

open FrontierMined Spaces.OrderedTree

private theorem ordered : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
  ⟨inferInstance, inferInstance⟩

/-- TBE-OP-6766 — nontrivial, linearly orderable, rigid. -/
theorem op6766 : Curated100Frontier6766 :=
  ⟨X, inferInstance, inferInstance, ordered, inferInstance⟩

/-- TBE-OP-6866 — linearly orderable, rigid, not sequential. -/
theorem op6866 : Curated100Frontier6866 :=
  ⟨X, inferInstance, ordered, inferInstance,
    CountableClosed.notSequential closed crowded⟩

/-- TBE-OP-6894 — linearly orderable, rigid, not countable chain condition. -/
theorem op6894 : Curated100Frontier6894 :=
  ⟨X, inferInstance, ordered, inferInstance,
    notCCC⟩

/-- TBE-OP-6959 — linearly orderable, rigid, not Lindelöf. -/
theorem op6959 : Curated100Frontier6959 :=
  ⟨X, inferInstance, ordered, inferInstance,
    notLindelof⟩

/-- TBE-OP-7077 — linearly orderable, rigid, not separable. -/
theorem op7077 : Curated100Frontier7077 :=
  ⟨X, inferInstance, ordered, inferInstance,
    CountableClosed.notSeparable closed⟩

/-- TBE-OP-7123 — linearly orderable, rigid, not perfectly normal. -/
theorem op7123 : Curated100Frontier7123 :=
  ⟨X, inferInstance, ordered, inferInstance,
    CountableClosed.notPerfectlyNormal closed crowded⟩

/-- TBE-OP-7216 — linearly orderable, rigid, not cardinality at most $2^{\mathfrak{c}}$. -/
theorem op7216 : Curated100Frontier7216 :=
  ⟨X, inferInstance, ordered, inferInstance,
    huge.not_ge⟩

/-- TBE-OP-7346 — linearly orderable, rigid, not weight at most $\mathfrak{c}$. -/
theorem op7346 : Curated100Frontier7346 :=
  ⟨X, inferInstance, ordered, inferInstance,
    notWeight⟩

/-- TBE-OP-7412 — linearly orderable, rigid, not countable. -/
theorem op7412 : Curated100Frontier7412 :=
  ⟨X, inferInstance, ordered, inferInstance,
    CountableClosed.notCountable⟩

/-- TBE-OP-7540 — linearly orderable, rigid, not second countable. -/
theorem op7540 : Curated100Frontier7540 :=
  ⟨X, inferInstance, ordered, inferInstance,
    CountableClosed.notSecondCountable closed⟩

/-- TBE-OP-7728 — linearly orderable, rigid, not compact. -/
theorem op7728 : Curated100Frontier7728 :=
  ⟨X, inferInstance, ordered, inferInstance,
    CountableClosed.notCompact closed⟩

/-- TBE-OP-7874 — linearly orderable, rigid, not has a σ-locally finite base. -/
theorem op7874 : Curated100Frontier7874 :=
  ⟨X, inferInstance, ordered, inferInstance,
    CountableClosed.notSigmaLocallyFiniteBase closed crowded⟩

/-- TBE-OP-7883 — linearly orderable, rigid, not completely metrizable. -/
theorem op7883 : Curated100Frontier7883 :=
  ⟨X, inferInstance, ordered, inferInstance,
    CountableClosed.notCompletelyMetrizable closed crowded⟩

/-- TBE-OP-7888 — linearly orderable, rigid, not σ-locally compact. -/
theorem op7888 : Curated100Frontier7888 :=
  ⟨X, inferInstance, ordered, inferInstance,
    fun h ↦ CountableClosed.notSigmaCompact closed h.1⟩

/-- TBE-OP-7919 — linearly orderable, rigid, not Baire. -/
theorem op7919 : Curated100Frontier7919 :=
  ⟨X, inferInstance, ordered, inferInstance,
    notBaire⟩

/-- TBE-OP-8006 — linearly orderable, rigid, not weakly locally compact. -/
theorem op8006 : Curated100Frontier8006 :=
  ⟨X, inferInstance, ordered, inferInstance,
    CountableClosed.notWeaklyLocallyCompact closed crowded⟩

/-- TBE-OP-8018 — linearly orderable, rigid, not σ-compact. -/
theorem op8018 : Curated100Frontier8018 :=
  ⟨X, inferInstance, ordered, inferInstance,
    CountableClosed.notSigmaCompact closed⟩

/-- TBE-OP-8062 — linearly orderable, rigid, not CW-complex. -/
theorem op8062 : Curated100Frontier8062 :=
  ⟨X, inferInstance, ordered, inferInstance,
    CountableClosed.notCW closed crowded⟩

/-- TBE-OP-8190 — linearly orderable, rigid, not sequentially compact. -/
theorem op8190 : Curated100Frontier8190 :=
  ⟨X, inferInstance, ordered, inferInstance,
    CountableClosed.notSeqCompact closed⟩

/-- TBE-OP-8251 — linearly orderable, rigid, not cardinality less than $\mathfrak{c}$. -/
theorem op8251 : Curated100Frontier8251 :=
  ⟨X, inferInstance, ordered, inferInstance,
    ((Cardinal.cantor _).trans huge).le.not_gt⟩

/-- TBE-OP-8261 — linearly orderable, rigid, not extremally disconnected. -/
theorem op8261 : Curated100Frontier8261 :=
  ⟨X, inferInstance, ordered, inferInstance,
    CountableClosed.notExtremallyDisconnected⟩

/-- TBE-OP-8389 — linearly orderable, rigid, not locally arc connected. -/
theorem op8389 : Curated100Frontier8389 :=
  ⟨X, inferInstance, ordered, inferInstance,
    (fun _ ↦ CountableClosed.notLocallyInjectivelyPathConnected closed crowded inferInstance)⟩

/-- TBE-OP-8445 — linearly orderable, rigid, not path connected. -/
theorem op8445 : Curated100Frontier8445 :=
  ⟨X, inferInstance, ordered, inferInstance,
    fun _ ↦ CountableClosed.notPreconnected closed inferInstance⟩

/-- TBE-OP-8710 — linearly orderable, rigid, not submetrizable. -/
theorem op8710 : Curated100Frontier8710 :=
  ⟨X, inferInstance, ordered, inferInstance,
    CountableClosed.notSubmetrizable closed crowded⟩

/-- TBE-OP-8728 — linearly orderable, rigid, not locally connected. -/
theorem op8728 : Curated100Frontier8728 :=
  ⟨X, inferInstance, ordered, inferInstance,
    CountableClosed.notLocallyConnected closed crowded⟩

/-- TBE-OP-8778 — linearly orderable, rigid, not connected. -/
theorem op8778 : Curated100Frontier8778 :=
  ⟨X, inferInstance, ordered, inferInstance,
    CountableClosed.notPreconnected closed⟩

end TopologyByExample.OpenProblems.Solutions.OrderedRigidity

end

end _Consolidated_004

-- Source: RigidDouble.lean
section _Consolidated_005

/-!
# A rigid sequentially discrete space with two compact sheets

Split a free ultrafilter in the compactification of the naturals and
embed the resulting space in its rigid envelope. The sheets stay compact
and their intersection stays noncompact. The envelope also contains an
open tree, which supplies the local and cardinal obstructions below.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/


open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.RigidDouble

open FrontierMined Spaces.RigidEnvelope Spaces.RigidEnvelope.Space

private abbrev D := DoubleUltrafilter.Space
private abbrev Y := Space D

local instance : Fact (#D ≤ 2 ^ 𝔠) := by
  let f : Ultrafilter ℕ × Bool → D := fun p ↦ WithOrigins.mk p.1 p.2
  have hs : Function.Surjective f := by
    intro x
    obtain ⟨u, i, he⟩ := WithOrigins.exists_mk x
    exact ⟨(u, i), he⟩
  constructor
  refine (mk_le_of_surjective hs).trans ?_
  rw [mk_prod, lift_id, lift_id, mk_ultrafilter_of_infinite, mk_nat, two_power_aleph0, mk_bool]
  have h := aleph0_le_continuum.trans (cantor 𝔠).le
  exact (Cardinal.mul_eq_left h ((by simp : (2 : Cardinal) ≤ ℵ₀).trans h) (by simp)).le

local instance : SequentiallyDiscreteSpace D := DoubleUltrafilter.sequentiallyDiscreteSpace

local instance : UniqueSequentialLimitsSpace Y :=
  uniqueSequentialLimitsSpace_of_sequentiallyDiscreteSpace

local instance : ContainsBetaNat Y := by
  obtain ⟨f, hf⟩ := DoubleUltrafilter.containsBetaNat.out
  exact ⟨base ∘ f, baseEmbedding.isEmbedding.comp hf⟩

private theorem bad : ¬CoherentSpace Y :=
  notCoherent DoubleUltrafilter.not_coherentSpace

private theorem notKC : ¬KCSpace Y := fun _ ↦ bad coherentSpace_of_kcSpace

private theorem notSquare : ¬KCSquare Y := fun _ ↦ notKC kcSpace_of_kcSquare

private theorem notAnti : ¬AnticompactSpace Y :=
  fun _ ↦ notSquare kcSquare_of_t1Space_of_anticompactSpace

private theorem notHaus : ¬T2Space Y := fun _ ↦ notSquare kcSquare_of_t2Space

local instance : Nonempty Spaces.RigidEnvelope.Tree := ⟨Spaces.Branch.pt k []⟩

/-- TBE-OP-6945 — rigid, sequentially discrete, not KC square. -/
public theorem op6945 : Curated100Frontier6945 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, notSquare⟩

/-- TBE-OP-7022 — rigid, sequentially discrete, not KC. -/
public theorem op7022 : Curated100Frontier7022 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, notKC⟩

/-- TBE-OP-7096 — rigid, sequentially discrete, not coherent. -/
public theorem op7096 : Curated100Frontier7096 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, bad⟩

/-- TBE-OP-7320 — contains a copy of $\beta\mathbb{N}$, rigid, sequentially discrete. -/
public theorem op7320 : Curated100Frontier7320 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, inferInstance⟩

/-- TBE-OP-7381 — rigid, sequentially discrete, not anticompact. -/
public theorem op7381 : Curated100Frontier7381 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, notAnti⟩

/-- TBE-OP-7480 — rigid, unique sequential limits, not coherent. -/
public theorem op7480 : Curated100Frontier7480 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, bad⟩

/-- TBE-OP-7709 — contains a copy of $\beta\mathbb{N}$, rigid, not locally relatively compact.
-/
public theorem op7709 : Curated100Frontier7709 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, notRelative⟩

/-- TBE-OP-7857 — rigid, not coherent, not strongly connected. -/
public theorem op7857 : Curated100Frontier7857 :=
  ⟨Y, inferInstance, inferInstance, bad, fun _ ↦ notConnected (Z := D) inferInstance⟩

/-- TBE-OP-7860 — contains a copy of $\beta\mathbb{N}$, rigid, not pseudocompact. -/
public theorem op7860 : Curated100Frontier7860 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, notPseudo⟩

/-- TBE-OP-7863 — rigid, not coherent, not path connected. -/
public theorem op7863 : Curated100Frontier7863 :=
  ⟨Y, inferInstance, inferInstance, bad, fun _ ↦ notConnected (Z := D) inferInstance⟩

/-- TBE-OP-7867 — rigid, not coherent, not connected. -/
public theorem op7867 : Curated100Frontier7867 :=
  ⟨Y, inferInstance, inferInstance, bad, notConnected⟩

/-- TBE-OP-7961 — rigid, not coherent, not extremally disconnected. -/
public theorem op7961 : Curated100Frontier7961 :=
  ⟨Y, inferInstance, inferInstance, bad, notExtremal (WithOrigins.chart false (pure 0) : D)⟩

/-- TBE-OP-7971 — rigid, not coherent, not ultraconnected. -/
public theorem op7971 : Curated100Frontier7971 :=
  ⟨Y, inferInstance, inferInstance, bad, fun _ ↦ notConnected (Z := D) inferInstance⟩

/-- TBE-OP-8035 — contains a copy of $\beta\mathbb{N}$, rigid, not weakly locally compact. -/
public theorem op8035 : Curated100Frontier8035 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, notWeak⟩

/-- TBE-OP-8080 — rigid, not coherent, not fully T₄. -/
public theorem op8080 : Curated100Frontier8080 :=
  ⟨Y, inferInstance, inferInstance, bad, fun _ ↦ notHaus inferInstance⟩

/-- TBE-OP-8100 — rigid, not coherent, not completely normal. -/
public theorem op8100 : Curated100Frontier8100 :=
  ⟨Y, inferInstance, inferInstance, bad, fun _ ↦ notHaus inferInstance⟩

local instance : SoberSpace D where
  toT0Space := inferInstance
  sober := by
    intro S hs _
    obtain ⟨x, hx⟩ := hs.1
    obtain ⟨u, i, rfl⟩ := WithOrigins.exists_mk x
    have he : IsOpenEmbedding (WithOrigins.chart i : Ultrafilter ℕ → D) :=
      WithOrigins.isOpenEmbedding_chart i
    exact ⟨WithOrigins.chart i u, closure_singleton.trans
      (singleton_of_chart he hs.2 (a := u) hx).symm⟩

local instance : SoberSpace Y := sober

/-- TBE-OP-8210. The envelope is rigid and sober but fails coherence. -/
public theorem op8210 : Curated100Frontier8210 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, bad⟩

/-- TBE-OP-8220. Sobriety supplies well-filteredness. -/
public theorem op8220 : Curated100Frontier8220 :=
  ⟨Y, inferInstance, inferInstance, wellFilteredSpace_of_soberSpace, bad⟩

/-- TBE-OP-8211 — rigid, not coherent, not compact. -/
public theorem op8211 : Curated100Frontier8211 :=
  ⟨Y, inferInstance, inferInstance, bad, fun _ ↦ notLindelof (Z := D) inferInstance⟩

/-- TBE-OP-8212 — rigid, not coherent, not pseudocompact. -/
public theorem op8212 : Curated100Frontier8212 :=
  ⟨Y, inferInstance, inferInstance, bad, notPseudo⟩

/-- TBE-OP-8278 — contains a copy of $\beta\mathbb{N}$, rigid, not second category. -/
public theorem op8278 : Curated100Frontier8278 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, not_not_intro meagre⟩

/-- TBE-OP-8318 — contains a copy of $\beta\mathbb{N}$, rigid, failing ccc. -/
public theorem op8318 : Curated100Frontier8318 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, notCCC⟩

/-- TBE-OP-8348 — rigid, not coherent, not second countable. -/
public theorem op8348 : Curated100Frontier8348 :=
  ⟨Y, inferInstance, inferInstance, bad, fun _ ↦ notLindelof (Z := D) inferInstance⟩

/-- TBE-OP-8349 — rigid, not coherent, not simply connected. -/
public theorem op8349 : Curated100Frontier8349 :=
  ⟨Y, inferInstance, inferInstance, bad, fun _ ↦ notConnected (Z := D) inferInstance⟩

/-- TBE-OP-8355 — contains a copy of $\beta\mathbb{N}$, rigid, with no nontrivial convergent
sequence. -/
public theorem op8355 : Curated100Frontier8355 :=
  ⟨Y, inferInstance, inferInstance, inferInstance,
    CompactHausdorff.sequentiallyDiscrete_not_hasNontrivialConvergentSequence⟩

/-- TBE-OP-8429 — rigid, not coherent, not limit point compact. -/
public theorem op8429 : Curated100Frontier8429 :=
  ⟨Y, inferInstance, inferInstance, bad, notLimitPointCompact⟩

/-- TBE-OP-8460 — rigid, not anticompact, with no nontrivial convergent sequence. -/
public theorem op8460 : Curated100Frontier8460 :=
  ⟨Y, inferInstance, inferInstance, notAnti,
    CompactHausdorff.sequentiallyDiscrete_not_hasNontrivialConvergentSequence⟩

/-- TBE-OP-8517 — rigid, not Alexandrov, not coherent. -/
public theorem op8517 : Curated100Frontier8517 :=
  ⟨Y, inferInstance, inferInstance, fun h ↦ notHaus (by have := h; infer_instance), bad⟩

/-- TBE-OP-8535 — rigid, not coherent, not contractible. -/
public theorem op8535 : Curated100Frontier8535 :=
  ⟨Y, inferInstance, inferInstance, bad, fun _ ↦ notConnected (Z := D) inferInstance⟩

/-- TBE-OP-8555 — rigid, not coherent, with no nontrivial convergent sequence. -/
public theorem op8555 : Curated100Frontier8555 :=
  ⟨Y, inferInstance, inferInstance, bad,
    CompactHausdorff.sequentiallyDiscrete_not_hasNontrivialConvergentSequence⟩

/-- TBE-OP-8656 — rigid, not coherent, not countably compact. -/
public theorem op8656 : Curated100Frontier8656 :=
  ⟨Y, inferInstance, inferInstance, bad, notCountablyCompact⟩

/-- TBE-OP-8715 — rigid, not coherent, without the fixed-point property. -/
public theorem op8715 : Curated100Frontier8715 :=
  ⟨Y, inferInstance, inferInstance, bad, fun _ ↦ notConnected (Z := D)
    PolishSpaces.fixedPointProperty_preconnected⟩

/-- TBE-OP-8730 — contains a copy of $\beta\mathbb{N}$, rigid, not coherent. -/
public theorem op8730 : Curated100Frontier8730 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, bad⟩

/-- TBE-OP-8816 — contains a copy of $\beta\mathbb{N}$, rigid, not Baire. -/
public theorem op8816 : Curated100Frontier8816 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, notBaire⟩

/-- TBE-OP-8873 — contains a copy of $\beta\mathbb{N}$, rigid, not core-compact. -/
public theorem op8873 : Curated100Frontier8873 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, notCore⟩

/-- TBE-OP-8889 — rigid, not coherent, not weakly locally compact. -/
public theorem op8889 : Curated100Frontier8889 :=
  ⟨Y, inferInstance, inferInstance, bad, notWeak⟩

/-- TBE-OP-8926 — rigid, not coherent, not σ-compact. -/
public theorem op8926 : Curated100Frontier8926 :=
  ⟨Y, inferInstance, inferInstance, bad, fun _ ↦ notLindelof (Z := D) inferInstance⟩

/-- TBE-OP-8927 — rigid, not coherent, not Fréchet–Urysohn. -/
public theorem op8927 : Curated100Frontier8927 :=
  ⟨Y, inferInstance, inferInstance, bad, fun _ ↦ notCountablyTight (Z := D)
    CompactHausdorff.sequential_countablyTight⟩

/-- TBE-OP-8982 — rigid, not coherent, not scattered. -/
public theorem op8982 : Curated100Frontier8982 :=
  ⟨Y, inferInstance, inferInstance, bad, Apex.notScattered node treeEmbedding crowded⟩

/-- TBE-OP-9031 — contains a copy of $\beta\mathbb{N}$, rigid, not locally compact. -/
public theorem op9031 : Curated100Frontier9031 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, fun _ ↦ notWeak (Z := D) inferInstance⟩

/-- TBE-OP-9162 — rigid, not coherent, not σ-locally compact. -/
public theorem op9162 : Curated100Frontier9162 :=
  ⟨Y, inferInstance, inferInstance, bad, fun h ↦ notWeak (Z := D) h.2⟩

/-- TBE-OP-9286 — rigid, of size at least $\mathfrak{c}$, not coherent. -/
public theorem op9286 : Curated100Frontier9286 :=
  ⟨Y, inferInstance, inferInstance, ((Cardinal.cantor _).trans huge).le.not_gt, bad⟩

/-- TBE-OP-9288 — rigid, not coherent, not countably tight. -/
public theorem op9288 : Curated100Frontier9288 :=
  ⟨Y, inferInstance, inferInstance, bad, notCountablyTight⟩

/-- TBE-OP-9289 — rigid, not coherent, not a P-space. -/
public theorem op9289 : Curated100Frontier9289 :=
  ⟨Y, inferInstance, inferInstance, bad, fun _ ↦ notAnti (CountableClosed.anticompact fun _ hc ↦
    PSpace.isClosed_of_countable hc)⟩

/-- TBE-OP-9346 — rigid, not coherent, not locally path connected. -/
public theorem op9346 : Curated100Frontier9346 :=
  ⟨Y, inferInstance, inferInstance, bad, Apex.notLocPathConnected node treeEmbedding crowded⟩

/-- TBE-OP-9442 — rigid, not coherent, not sequential. -/
public theorem op9442 : Curated100Frontier9442 :=
  ⟨Y, inferInstance, inferInstance, bad, fun _ ↦ notCountablyTight (Z := D)
    CompactHausdorff.sequential_countablyTight⟩

/-- TBE-OP-9445 — rigid, not coherent, not locally connected. -/
public theorem op9445 : Curated100Frontier9445 :=
  ⟨Y, inferInstance, inferInstance, bad, Apex.notLocallyConnected node treeEmbedding crowded⟩

/-- TBE-OP-9501 — rigid, not coherent, not sequentially compact. -/
public theorem op9501 : Curated100Frontier9501 :=
  ⟨Y, inferInstance, inferInstance, bad, fun _ ↦ notCountablyCompact (Z := D) inferInstance⟩

/-- TBE-OP-9883 — rigid, not coherent, not locally compact. -/
public theorem op9883 : Curated100Frontier9883 :=
  ⟨Y, inferInstance, inferInstance, bad, fun _ ↦ notWeak (Z := D) inferInstance⟩

/-- TBE-OP-9884 — rigid, not coherent, not radial. -/
public theorem op9884 : Curated100Frontier9884 :=
  ⟨Y, inferInstance, inferInstance, bad, containsBetaNat_not_radialSpace⟩

/-- TBE-OP-9991 — rigid, of size above $2^{\mathfrak{c}}$, not coherent. -/
public theorem op9991 : Curated100Frontier9991 :=
  ⟨Y, inferInstance, inferInstance, huge.not_ge, bad⟩

/-- TBE-OP-10453 — rigid, of size different from $\mathfrak{c}$, not coherent. -/
public theorem op10453 : Curated100Frontier10453 :=
  ⟨Y, inferInstance, inferInstance, ((Cardinal.cantor _).trans huge).ne', bad⟩

end TopologyByExample.OpenProblems.Solutions.RigidDouble

end _Consolidated_005

-- Source: SplitExtensions.lean
section _Consolidated_006

/-!
# Homogeneous and rigid extensions of a space with a doubled point

Use functions on X × ℕ taking each value in X countably infinitely often.
Permutations of the coordinates act transitively. Changing a single coordinate
embeds X, so the orbit retains obstructions to separation. The box topology
ensures that if convergent sequences in X are eventually constant, the same
holds in the orbit. Indeed in each coordinate one can exclude all the finitely
many values of the sequence different from that of the limit.

For the rigid examples use a tree attachment instead. We show that the
rigid envelope of the doubled ultrafilter space is totally disconnected.
Adding a single point whose only neighbourhood is the whole space produces
a rigid space with a dispersion point and a copy of βℕ. The two compact
sheets still have noncompact intersection. Applying the same one-point
operation to a rigid tree attachment to Cantor space gives examples of
cardinality continuum.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Solutions.SplitExtensions

open FrontierMined

noncomputable section

variable {X : Type}

private structure B (X : Type) where
  f : X × ℕ → X
  small : ∀ x, {i | f i = x}.Countable
  large : ∀ x, {i | f i = x}.Infinite

private theorem ext {p q : B X} (h : ∀ i, p.f i = q.f i) : p = q := by
  cases p
  cases q
  cases funext h
  rfl

private def initial (X : Type) : B X where
  f := Prod.fst
  small x := by
    refine Set.Countable.mono ?_ (countable_range fun n : ℕ ↦ (x, n))
    rintro ⟨y, n⟩ (rfl : y = x)
    exact ⟨n, rfl⟩
  large x := infinite_of_injective_forall_mem (f := fun n : ℕ ↦ (x, n))
    (fun _ _ e ↦ congrArg Prod.snd e) (fun _ ↦ rfl)

open Classical in
private def change (p : B X) (i : X × ℕ) (x : X) : B X where
  f j := if j = i then x else p.f j
  small y := ((p.small y).insert i).mono fun j hj ↦ by
    by_cases e : j = i
    · exact .inl e
    exact .inr (by simpa [e] using hj)
  large y := ((p.large y).sdiff (finite_singleton i)).mono fun j hj ↦ by
    simpa [show j ≠ i from hj.2] using hj.1

@[simp] private theorem at_change (p : B X) (i : X × ℕ) (x : X) :
    (change p i x).f i = x := by simp [change]

private def perm (e : Equiv.Perm (X × ℕ)) (p : B X) : B X where
  f i := p.f (e i)
  small x := (p.small x).preimage e.injective
  large x := (p.large x).preimage (fun _ _ ↦ e.surjective _)

variable [TopologicalSpace X]

private def box (U : X × ℕ → Set X) : Set (B X) := {p | ∀ i, p.f i ∈ U i}

private instance : TopologicalSpace (B X) where
  IsOpen S := ∀ p ∈ S, ∃ U, (∀ i, IsOpen (U i)) ∧ p ∈ box U ∧ box U ⊆ S
  isOpen_univ p _ := ⟨fun _ ↦ univ, fun _ ↦ isOpen_univ, fun _ ↦ trivial, subset_univ _⟩
  isOpen_inter _ _ h k p hp := by
    obtain ⟨U, hu, hpu, hU⟩ := h p hp.1
    obtain ⟨V, hv, hpv, hV⟩ := k p hp.2
    exact ⟨fun i ↦ U i ∩ V i, fun i ↦ (hu i).inter (hv i), fun i ↦ ⟨hpu i, hpv i⟩,
      fun _ hx ↦ ⟨hU fun i ↦ (hx i).1, hV fun i ↦ (hx i).2⟩⟩
  isOpen_sUnion _ h p hp := by
    obtain ⟨S, hs, hp⟩ := hp
    obtain ⟨U, hu, hpu, hU⟩ := h S hs p hp
    exact ⟨U, hu, hpu, hU.trans (subset_sUnion_of_mem hs)⟩

private theorem open_box {U : X × ℕ → Set X} (h : ∀ i, IsOpen (U i)) : IsOpen (box U) :=
  fun _ hp ↦ ⟨U, h, hp, Subset.rfl⟩

private theorem perm_cont (e : Equiv.Perm (X × ℕ)) : Continuous (perm e) := by
  apply continuous_def.mpr
  intro S h p hp
  obtain ⟨U, hu, hpu, hU⟩ := h _ hp
  refine ⟨U ∘ e.symm, fun i ↦ hu _, fun i ↦ ?_, fun q hq ↦ hU fun i ↦ ?_⟩
  · simpa [perm] using hpu (e.symm i)
  · simpa [perm] using hq (e i)

private instance : HomogeneousSpace (B X) where
  out p q := by
    have h (x : X) : Nonempty ({i // q.f i = x} ≃ {i // p.f i = x}) := by
      have := (p.small x).to_subtype
      have := (q.small x).to_subtype
      have := (p.large x).to_subtype
      have := (q.large x).to_subtype
      exact nonempty_equiv_of_countable
    let e := Equiv.ofFiberEquiv fun x ↦ (h x).some
    exact ⟨⟨⟨perm e, perm e.symm, fun a ↦ ext fun i ↦ by simp [perm],
      fun a ↦ ext fun i ↦ by simp [perm]⟩, perm_cont e, perm_cont e.symm⟩,
      ext (Equiv.ofFiberEquiv_map _ )⟩

private theorem ev (i : X × ℕ) : Continuous (fun p : B X ↦ p.f i) := by
  classical
  apply continuous_def.mpr
  intro U hu p hp
  refine ⟨fun j ↦ if j = i then U else univ, fun j ↦ ?_, fun j ↦ ?_, fun q hq ↦ ?_⟩
  · dsimp only
    split
    · exact hu
    exact isOpen_univ
  · dsimp only
    split
    · subst j; exact hp
    trivial
  simpa using hq i

private theorem axis (p : B X) (i : X × ℕ) : IsEmbedding (change p i) := by
  classical
  have hc : Continuous (change p i) := by
    apply continuous_def.mpr
    intro U hu
    apply isOpen_iff_forall_mem_open.mpr
    intro x hx
    obtain ⟨V, hv, hxv, hs⟩ := hu _ hx
    refine ⟨V i, fun y hy ↦ hs fun j ↦ ?_, hv i, by simpa using hxv i⟩
    by_cases e : j = i
    · simpa [e] using hy
    simpa [change, e] using hxv j
  exact .of_comp hc (ev i) (by simp only [Function.comp_def, at_change]; exact .id)

private instance [T1Space X] : T1Space (B X) where
  t1 p := by
    have he : {p} = ⋂ i, {q : B X | q.f i = p.f i} := by
      ext q
      exact ⟨fun h ↦ mem_iInter.mpr fun i ↦ congrArg (fun r : B X ↦ r.f i) h,
        fun h ↦ ext (mem_iInter.mp h)⟩
    rw [he]
    exact isClosed_iInter fun i ↦ (isClosed_singleton (x := p.f i)).preimage (ev i)

private instance [TotallyDisconnectedSpace X] : TotallyDisconnectedSpace (B X) where
  isTotallyDisconnected_univ _ _ hs _ hp _ hq := ext fun i ↦
    (hs.image _ (ev i).continuousOn).subsingleton (mem_image_of_mem _ hp) (mem_image_of_mem _ hq)

private instance [T1Space X] [SequentiallyDiscreteSpace X] :
    SequentiallyDiscreteSpace (B X) where
  eventually_eq_of_tendsto u p h := by
    let A (i : X × ℕ) := (range fun n ↦ (u n).f i) \ {p.f i}
    have hf (i) : (A i).Finite := by
      obtain ⟨N, hN⟩ := eventually_atTop.1
        (SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _ (((ev i).tendsto p).comp h))
      apply ((finite_lt_nat N).image fun n ↦ (u n).f i).subset
      rintro _ ⟨⟨k, rfl⟩, hk⟩
      exact ⟨k, lt_of_not_ge fun e ↦ hk (hN k e), rfl⟩
    have ho := open_box (fun i ↦ (hf i).isClosed.isOpen_compl)
    filter_upwards [h.eventually (ho.mem_nhds (show p ∈ _ from fun i hi ↦ hi.2 rfl))]
      with n hn
    exact ext fun i ↦ by_contra fun e ↦ hn i ⟨mem_range_self n, e⟩

private abbrev D := DoubleUltrafilter.Space
private abbrev T := TwoLimitSequence

private instance : TotallyDisconnectedSpace D where
  isTotallyDisconnected_univ := by
    intro s _ hs
    have hp := (hs.image WithOrigins.proj WithOrigins.continuous_proj.continuousOn).subsingleton
    intro a ha b hb
    have hfin : s.Finite := by
      refine (finite_range (fun i : Bool ↦ WithOrigins.mk (p := DoubleUltrafilter.point)
        (WithOrigins.proj a) i)).subset ?_
      intro z hz
      obtain ⟨x, i, rfl⟩ := WithOrigins.exists_mk z
      have he := hp (mem_image_of_mem _ ha) (mem_image_of_mem _ hz)
      exact ⟨i, by rw [he, WithOrigins.proj_mk]⟩
    exact (hs.isDiscrete_iff_subsingleton.mp hfin.isDiscrete) ha hb

private instance : SequentiallyDiscreteSpace D := DoubleUltrafilter.sequentiallyDiscreteSpace

private instance : UniqueSequentialLimitsSpace (B D) :=
  uniqueSequentialLimitsSpace_of_sequentiallyDiscreteSpace

private theorem saturated (S : Set (B D)) : IsSaturated S := by
  refine Subset.antisymm ?_ (subset_saturation S)
  intro x hx
  by_contra hn
  exact (hx {x}ᶜ ⟨isOpen_compl_singleton, fun y hy he ↦ hn ((mem_singleton_iff.mp he) ▸ hy)⟩)
    (mem_singleton _)

private theorem incoherent : ¬CoherentSpace (B D) := by
  intro h
  apply DoubleUltrafilter.not_coherentSpace
  refine ⟨fun K L hk _ hl _ ↦ ?_⟩
  have he := axis (initial D) (WithOrigins.chart false DoubleUltrafilter.point, 0)
  rw [he.isCompact_iff, Set.image_inter he.injective]
  exact h.isCompact_inter _ _ (hk.image he.continuous) (saturated _)
    (hl.image he.continuous) (saturated _)

private theorem not_kc : ¬KCSpace (B D) := fun _ ↦ incoherent coherentSpace_of_kcSpace

private theorem not_hausdorff : ¬T2Space (B D) := fun _ ↦ not_kc kcSpace_of_t2Space

private theorem not_unique : ¬UniqueSequentialLimitsSpace (B T) := by
  intro h
  let i : T × ℕ := (TwoLimitSequence.lim false, 0)
  have he := axis (initial T) i
  have ht (b) := (he.continuous.tendsto _).comp (TwoLimitSequence.tendsto_nat b)
  have e := he.injective (h.eq_of_tendsto (ht false) (ht true))
  cases e

private instance : ContainsBetaNat (B D) := by
  obtain ⟨f, hf⟩ := DoubleUltrafilter.containsBetaNat
  exact ⟨_, (axis (initial D) (WithOrigins.chart false DoubleUltrafilter.point, 0)).comp hf⟩

open TwoLimitSequence in
private theorem not_semi : ¬SemiregularSpace (B T) := by
  classical
  intro h
  let i : T × ℕ := (lim false, 0)
  let p := initial T
  let q := change p i (lim true)
  have hp : p.f i = lim false := rfl
  have hq : q.f i = lim true := at_change _ _ _
  have hn : p ≠ q := fun e ↦ by
    have := hp.symm.trans ((congrArg (fun z : B T ↦ z.f i) e).trans hq)
    cases this
  obtain ⟨S, hs, hps, hS⟩ := h.isTopologicalBasis.mem_nhds_iff.mp
    (isOpen_compl_singleton.mem_nhds (show p ∈ {q}ᶜ from hn))
  obtain ⟨U, hu, hpu, hU⟩ := h.isTopologicalBasis.isOpen hs p hps
  let V (j : T × ℕ) := if j = i then insert (lim true) (U i) else U j
  have hv (j) : IsOpen (V j) := by
    unfold V
    split
    · apply isOpen_iff.mpr
      intro b hb
      rcases hb with he | he
      · exact ((isOpen_iff.mp (hu i)) false (hp ▸ hpu i)).mono fun _ hn ↦ .inr hn
      exact ((isOpen_iff.mp (hu i)) b he).mono fun _ hn ↦ .inr hn
    exact hu j
  have hqv : q ∈ box V := by
    intro j
    by_cases e : j = i
    · simp [e, V, hq]
    simpa [q, change, V, e] using hpu j
  suffices hqs : q ∈ S from hS hqs rfl
  rw [← show interior (closure S) = S from hs]
  apply mem_interior_iff_mem_nhds.mpr
  apply mem_of_superset ((open_box hv).mem_nhds hqv)
  intro z hz
  apply mem_closure_iff.mpr
  intro W hw hzw
  obtain ⟨R, hr, hzr, hR⟩ := hw z hzw
  have hvz : z.f i ∈ insert (lim true) (U i) := by simpa [V] using hz i
  by_cases hz' : z.f i = lim true
  · obtain ⟨x, hx, hy⟩ := nonempty_inter
      ((hu i).mem_nhds (hp ▸ hpu i)) ((hr i).mem_nhds (hz' ▸ hzr i))
    refine ⟨change z i x, hR fun j ↦ ?_, hU fun j ↦ ?_⟩
    · by_cases e : j = i
      · simpa [e] using hy
      simpa [change, e] using hzr j
    by_cases e : j = i
    · simpa [e] using hx
    simpa [change, V, e] using hz j
  exact ⟨z, hzw, hU fun j ↦ by
    by_cases e : j = i
    · subst j
      exact hvz.resolve_left hz'
    simpa [V, e] using hz j⟩

end

public section

/-- TBE-OP-8751. Homogeneous, sequentially discrete, not anticompact. -/
theorem op8751 : Curated100Frontier8751 :=
  ⟨B D, inferInstance, inferInstance, inferInstance,
    fun _ ↦ not_kc kcSpace_of_anticompactSpace_of_t1Space⟩

/-- TBE-OP-8774. Homogeneous, sequentially discrete, not coherent. -/
theorem op8774 : Curated100Frontier8774 :=
  ⟨B D, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-8777. Homogeneous, totally disconnected, not completely regular. -/
theorem op8777 : Curated100Frontier8777 :=
  ⟨B D, inferInstance, inferInstance, inferInstance, fun _ ↦ not_hausdorff inferInstance⟩

/-- TBE-OP-8880. Homogeneous, totally disconnected, not KC. -/
theorem op8880 : Curated100Frontier8880 :=
  ⟨B D, inferInstance, inferInstance, inferInstance, not_kc⟩

/-- TBE-OP-8917. Homogeneous, sequentially discrete, not KC. -/
theorem op8917 : Curated100Frontier8917 :=
  ⟨B D, inferInstance, inferInstance, inferInstance, not_kc⟩

/-- TBE-OP-9036. Homogeneous, unique sequential limits, not KC. -/
theorem op9036 : Curated100Frontier9036 :=
  ⟨B D, inferInstance, inferInstance, inferInstance, not_kc⟩

/-- TBE-OP-9067. Homogeneous, totally disconnected, not regular. -/
theorem op9067 : Curated100Frontier9067 :=
  ⟨B D, inferInstance, inferInstance, inferInstance, fun _ ↦ not_hausdorff inferInstance⟩

/-- TBE-OP-9155. Homogeneous, totally disconnected, not Hausdorff. -/
theorem op9155 : Curated100Frontier9155 :=
  ⟨B D, inferInstance, inferInstance, inferInstance, not_hausdorff⟩

/-- TBE-OP-9354. Homogeneous, totally disconnected, not functionally Hausdorff. -/
theorem op9354 : Curated100Frontier9354 :=
  ⟨B D, inferInstance, inferInstance, inferInstance, fun _ ↦ not_hausdorff inferInstance⟩

/-- TBE-OP-9416. Homogeneous, totally disconnected, not Urysohn. -/
theorem op9416 : Curated100Frontier9416 :=
  ⟨B D, inferInstance, inferInstance, inferInstance, fun _ ↦ not_hausdorff inferInstance⟩

/-- TBE-OP-9417. Homogeneous, sequentially discrete, not KC square. -/
theorem op9417 : Curated100Frontier9417 :=
  ⟨B D, inferInstance, inferInstance, inferInstance, fun _ ↦ not_kc kcSpace_of_kcSquare⟩

/-- TBE-OP-9528. Homogeneous, totally disconnected, with a sequence having two limits. -/
theorem op9528 : Curated100Frontier9528 :=
  ⟨B T, inferInstance, inferInstance, inferInstance, not_unique⟩

/-- TBE-OP-9535. Homogeneous, totally disconnected, not coherent. -/
theorem op9535 : Curated100Frontier9535 :=
  ⟨B D, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-9753. Homogeneous, totally disconnected, not totally separated. -/
theorem op9753 : Curated100Frontier9753 :=
  ⟨B D, inferInstance, inferInstance, inferInstance, fun _ ↦ not_hausdorff inferInstance⟩

/-- TBE-OP-10303. A homogeneous sequentially discrete space containing βℕ. -/
theorem op10303 : Curated100Frontier10303 :=
  ⟨B D, inferInstance, inferInstance, inferInstance, inferInstance⟩

/-- TBE-OP-10336. Homogeneous, totally disconnected, not semiregular. -/
theorem op10336 : Curated100Frontier10336 :=
  ⟨B T, inferInstance, inferInstance, inferInstance, not_semi⟩

/-- TBE-OP-10497. Homogeneous, unique sequential limits, not coherent. -/
theorem op10497 : Curated100Frontier10497 :=
  ⟨B D, inferInstance, inferInstance, inferInstance, incoherent⟩

end

/-! ## Rigid extensions -/

namespace Rigid

open Cardinal hiding univ
open Spaces Spaces.RigidEnvelope Spaces.RigidEnvelope.Space

private instance : Fact (#D ≤ 2 ^ 𝔠) := by
  let g : Ultrafilter ℕ × Bool → D := fun x ↦ WithOrigins.mk x.1 x.2
  have hg : Function.Surjective g := by
    intro x
    obtain ⟨p, b, hp⟩ := WithOrigins.exists_mk x
    exact ⟨(p, b), hp⟩
  constructor
  refine (mk_le_of_surjective hg).trans ?_
  rw [mk_prod, lift_id, lift_id, mk_ultrafilter_of_infinite, mk_nat, two_power_aleph0, mk_bool]
  have h := aleph0_le_continuum.trans (cantor 𝔠).le
  exact (Cardinal.mul_eq_left h ((by simp : (2 : Cardinal) ≤ ℵ₀).trans h) (by simp)).le

private abbrev E := Space D

private theorem clopen (x : Tree) (hx : 0 < (Branch.val k x).length) :
    IsClopen ((node : Tree → E) '' Branch.basic k x ∅) := by
  have hc := Branch.basic_clopen k x ∅ (Branch.empty_lt k x)
  refine ⟨isOpen_compl_iff.mp ?_, treeEmbedding.isOpenMap _ hc.isOpen⟩
  constructor
  · have he : (base : D → E) ⁻¹' (node '' Branch.basic k x ∅)ᶜ = univ := by
      ext
      simp
    rw [he]
    exact isOpen_univ
  refine ⟨?_, fun z _ ↦ ?_⟩
  · rw [preimage_compl, preimage_image_eq _ treeEmbedding.injective]
    exact hc.isClosed.isOpen_compl
  · have he (r : ℝ) (hr : node (mark z r) ∉ ((node : Tree → E) '' Branch.basic k x ∅)ᶜ) :
        x = mark z r := by
      have hs := Branch.basic_suffix k (treeEmbedding.injective.mem_set_image.mp (not_not.mp hr))
      have hl : (Branch.val k x).length ≤ 1 := hs.length_le
      exact hs.eq_of_length (show (Branch.val k x).length = 1 from by omega)
    apply Set.Subsingleton.countable
    intro r hr s hs
    exact (mark_inj ((he r hr).symm.trans (he s hs))).2

private instance : TotallyDisconnectedSpace E where
  isTotallyDisconnected_univ S _ hs := by
    by_cases h : ∃ x : Tree, node x ∈ S ∧ 0 < (Branch.val k x).length
    · obtain ⟨x, hx, hpos⟩ := h
      have hi := hs.subset_isClopen (clopen x hpos)
        ⟨_, hx, mem_image_of_mem node (Branch.mem_basic k x ∅)⟩
      exact (treeEmbedding.isEmbedding.isTotallyDisconnected_range.mpr inferInstance) _
        (hi.trans (image_subset_range _ _)) hs
    let root : E := node (Branch.pt k [])
    have he (x : Tree) (hx : node x ∈ S) : node x = root := by
      have hn : (Branch.val k x).length = 0 :=
        Nat.eq_zero_of_not_pos fun hpos ↦ h ⟨x, hx, hpos⟩
      exact congrArg node (List.length_eq_zero_iff.mp hn)
    by_cases hr : root ∈ S
    · have ho := (treeEmbedding (Z := D)).isOpen_range
      have ht : S ⊆ range node ∪ {root}ᶜ := by
        intro y _
        by_cases hy : y = root
        · exact .inl (hy.symm ▸ mem_range_self _)
        exact .inr hy
      intro x hx y hy
      have hh (z : E) (hz : z ∈ S) : z = root := by
        by_contra hz'
        obtain ⟨w, hw, ⟨t, rfl⟩, hw'⟩ := hs _ _ ho isClosed_singleton.isOpen_compl ht
          ⟨root, hr, mem_range_self _⟩ ⟨z, hz, hz'⟩
        exact hw' (he t hw)
      exact (hh x hx).trans (hh y hy).symm
    refine (baseEmbedding.isEmbedding.isTotallyDisconnected_range.mpr inferInstance) _ ?_ hs
    rintro (z | x) hx
    · exact mem_range_self _
    exact (hr (he x hx ▸ hx)).elim

private abbrev Y := OpenExtension E

private instance : RigidSpace Y := HomeoGroups.openExtension_rigid_iff.mpr inferInstance

private instance : HasDispersionPoint Y := OpenExtension.hasDispersionPoint_iff.mpr inferInstance

private instance : ContainsBetaNat Y := by
  obtain ⟨g, hg⟩ := DoubleUltrafilter.containsBetaNat.out
  exact ⟨OpenExtension.some ∘ base ∘ g,
    OpenExtension.isEmbedding_some.comp (baseEmbedding.isEmbedding.comp hg)⟩

private theorem incoherent : ¬CoherentSpace Y :=
  fun h ↦ notCoherent DoubleUltrafilter.not_coherentSpace (OpenExtension.coherentSpace_iff.mp h)

private abbrev Cantor := ℕ → Bool
private abbrev W := RigidTreeAttachment.Space Cantor
private abbrev Z := OpenExtension W

private instance : RigidSpace Z := HomeoGroups.openExtension_rigid_iff.mpr inferInstance

private instance : HasDispersionPoint Z := OpenExtension.hasDispersionPoint_iff.mpr inferInstance

private theorem size : #Z = 𝔠 := by
  have h : #Cantor = 𝔠 := by simp [Cantor, two_power_aleph0]
  let g := Sum.elim (RigidTreeAttachment.Space.base : Cantor → W) RigidTreeAttachment.Space.tree
  have hg : Function.Surjective g := by
    rintro (c | t)
    · exact ⟨.inl c, rfl⟩
    · exact ⟨.inr t, rfl⟩
  have hk : #W = 𝔠 := by
    refine le_antisymm ((mk_le_of_surjective hg).trans ?_)
      (h.ge.trans (mk_le_of_injective RigidTreeAttachment.base_closedEmbedding.injective))
    rw [mk_sum, lift_id, lift_id, h]
    exact (add_le_add le_rfl mk_le_aleph0).trans_eq continuum_add_aleph0
  change #(Option W) = _
  rw [mk_option, hk, add_one_eq aleph0_le_continuum]

public section

/-- TBE-OP-7126. A rigid space containing βℕ and having a dispersion point. -/
theorem op7126 : Curated100Frontier7126 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, inferInstance⟩

/-- TBE-OP-7828. A rigid biconnected space containing βℕ. -/
theorem op7828 : Curated100Frontier7828 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, inferInstance⟩

/-- TBE-OP-7952. A rigid space containing βℕ and having the fixed-point property. -/
theorem op7952 : Curated100Frontier7952 :=
  ⟨Y, inferInstance, inferInstance, OpenExtension.fixedPointProperty, inferInstance⟩

/-- TBE-OP-8129. A rigid space with a dispersion point failing coherence. -/
theorem op8129 : Curated100Frontier8129 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-8173. A rigid biconnected space failing coherence. -/
theorem op8173 : Curated100Frontier8173 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-9117. A rigid space of cardinality continuum with a dispersion point. -/
theorem op9117 : Curated100Frontier9117 :=
  ⟨Z, inferInstance, size, inferInstance, inferInstance⟩

/-- TBE-OP-9676. A rigid biconnected space of cardinality continuum. -/
theorem op9676 : Curated100Frontier9676 :=
  ⟨Z, inferInstance, inferInstance, size, inferInstance⟩

end

end Rigid

end TopologyByExample.OpenProblems.Solutions.SplitExtensions

end _Consolidated_006

-- Source: TbeOp6683/ConeCases.lean
section _Consolidated_007

/-!
# Further properties of the uniform cone over the cocountable reals

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6683.ConeCases

open FrontierMined CocountableReal

private abbrev ConeSpace := UniformCone (CocountableTopology ℝ)

private theorem has_simplyConnected : SimplyConnectedSpace ConeSpace := by
  have : ContractibleSpace ConeSpace := PolishSpaces.uniformCone_contractible
  exact CWComplexes.contractible_simplyConnected

private theorem has_kcSpace : KCSpace ConeSpace := by
  have := cone_kcSquare
  exact kcSpace_of_kcSquare

private theorem has_uniqueSequentialLimits : UniqueSequentialLimitsSpace ConeSpace := by
  have := has_kcSpace
  exact uniqueSequentialLimitsSpace_of_kcSpace

private theorem has_arcConnected : ArcConnectedSpace ConeSpace := by
  have := has_kcSpace
  exact .of_kcSpace UniformCone.injectivelyPathConnectedSpace_any

private theorem has_pathConnected : PathPreconnectedSpace ConeSpace := by
  have : InjectivelyPathConnectedSpace ConeSpace := UniformCone.injectivelyPathConnectedSpace_any
  exact inferInstance

/-- TBE-OP-8287 follows from the uniform cone over the cocountable reals. -/
theorem op8287 : Curated100Frontier8287 :=
  ⟨ConeSpace, inferInstance, has_simplyConnected, has_uniqueSequentialLimits, cone_not_t2Space⟩

/-- TBE-OP-8604 follows from the uniform cone over the cocountable reals. -/
theorem op8604 : Curated100Frontier8604 :=
  ⟨ConeSpace, inferInstance, cone_kcSquare, has_pathConnected, cone_not_t2Space⟩

/-- TBE-OP-8739 follows from the uniform cone over the cocountable reals. -/
theorem op8739 : Curated100Frontier8739 :=
  ⟨ConeSpace, inferInstance, PolishSpaces.uniformCone_contractible, has_uniqueSequentialLimits,
    cone_not_t2Space⟩

/-- TBE-OP-8747 follows from the uniform cone over the cocountable reals. -/
theorem op8747 : Curated100Frontier8747 :=
  ⟨ConeSpace, inferInstance, has_kcSpace, has_simplyConnected, cone_not_t2Space⟩

/-- TBE-OP-8809 follows from the uniform cone over the cocountable reals. -/
theorem op8809 : Curated100Frontier8809 :=
  ⟨ConeSpace, inferInstance, has_kcSpace, has_simplyConnected, cone_not_semiregularSpace⟩

/-- TBE-OP-8974 follows from the uniform cone over the cocountable reals. -/
theorem op8974 : Curated100Frontier8974 :=
  ⟨ConeSpace, inferInstance, PolishSpaces.uniformCone_contractible, cone_kcSquare,
    cone_not_soberSpace⟩

/-- TBE-OP-8977 follows from the uniform cone over the cocountable reals. -/
theorem op8977 : Curated100Frontier8977 :=
  ⟨ConeSpace, inferInstance, has_pathConnected, has_uniqueSequentialLimits, cone_not_soberSpace⟩

/-- TBE-OP-9028 follows from the uniform cone over the cocountable reals. -/
theorem op9028 : Curated100Frontier9028 :=
  ⟨ConeSpace, inferInstance, has_simplyConnected, has_uniqueSequentialLimits,
    cone_not_semiregularSpace⟩

/-- TBE-OP-9059 follows from the uniform cone over the cocountable reals. -/
theorem op9059 : Curated100Frontier9059 :=
  ⟨ConeSpace, inferInstance, PolishSpaces.uniformCone_contractible, has_kcSpace,
    cone_not_soberSpace⟩

/-- TBE-OP-9068 follows from the uniform cone over the cocountable reals. -/
theorem op9068 : Curated100Frontier9068 :=
  ⟨ConeSpace, inferInstance, cone_kcSquare, has_simplyConnected, cone_not_soberSpace⟩

/-- TBE-OP-9069 follows from the uniform cone over the cocountable reals. -/
theorem op9069 : Curated100Frontier9069 :=
  ⟨ConeSpace, inferInstance, cone_kcSquare, has_simplyConnected, cone_not_semiregularSpace⟩

/-- TBE-OP-9303 follows from the uniform cone over the cocountable reals. -/
theorem op9303 : Curated100Frontier9303 :=
  ⟨ConeSpace, inferInstance, has_simplyConnected, has_uniqueSequentialLimits,
    cone_not_soberSpace⟩

/-- TBE-OP-9326 follows from the uniform cone over the cocountable reals. -/
theorem op9326 : Curated100Frontier9326 :=
  ⟨ConeSpace, inferInstance, PolishSpaces.uniformCone_contractible, has_kcSpace,
    cone_not_t2Space⟩

/-- TBE-OP-9327 follows from the uniform cone over the cocountable reals. -/
theorem op9327 : Curated100Frontier9327 :=
  ⟨ConeSpace, inferInstance, PolishSpaces.uniformCone_contractible, cone_kcSquare,
    cone_not_t2Space⟩

/-- TBE-OP-9389 follows from the uniform cone over the cocountable reals. -/
theorem op9389 : Curated100Frontier9389 :=
  ⟨ConeSpace, inferInstance, PolishSpaces.uniformCone_contractible, has_kcSpace,
    cone_not_semiregularSpace⟩

/-- TBE-OP-9390 follows from the uniform cone over the cocountable reals. -/
theorem op9390 : Curated100Frontier9390 :=
  ⟨ConeSpace, inferInstance, PolishSpaces.uniformCone_contractible, cone_kcSquare,
    cone_not_semiregularSpace⟩

/-- TBE-OP-9419 follows from the uniform cone over the cocountable reals. -/
theorem op9419 : Curated100Frontier9419 :=
  ⟨ConeSpace, inferInstance, has_kcSpace, has_simplyConnected, cone_not_soberSpace⟩

/-- TBE-OP-9420 follows from the uniform cone over the cocountable reals. -/
theorem op9420 : Curated100Frontier9420 :=
  ⟨ConeSpace, inferInstance, cone_kcSquare, has_simplyConnected, cone_not_t2Space⟩

/-- TBE-OP-9566 follows from the uniform cone over the cocountable reals. -/
theorem op9566 : Curated100Frontier9566 :=
  ⟨ConeSpace, inferInstance, has_kcSpace, has_pathConnected, cone_not_soberSpace⟩

/-- TBE-OP-9613 follows from the uniform cone over the cocountable reals. -/
theorem op9613 : Curated100Frontier9613 :=
  ⟨ConeSpace, inferInstance, PolishSpaces.uniformCone_contractible, has_uniqueSequentialLimits,
    cone_not_semiregularSpace⟩

/-- TBE-OP-9681 follows from the uniform cone over the cocountable reals. -/
theorem op9681 : Curated100Frontier9681 :=
  ⟨ConeSpace, inferInstance, PolishSpaces.uniformCone_contractible, has_uniqueSequentialLimits,
    cone_not_soberSpace⟩

/-- TBE-OP-9782 follows from the uniform cone over the cocountable reals. -/
theorem op9782 : Curated100Frontier9782 :=
  ⟨ConeSpace, inferInstance, has_arcConnected, cone_kcSquare,
    cone_not_soberSpace⟩

/-- TBE-OP-10103 follows from the uniform cone over the cocountable reals. -/
theorem op10103 : Curated100Frontier10103 :=
  ⟨ConeSpace, inferInstance, cone_kcSquare, has_pathConnected, cone_not_soberSpace⟩

/-- TBE-OP-10281 follows from the uniform cone over the cocountable reals. -/
theorem op10281 : Curated100Frontier10281 :=
  ⟨ConeSpace, inferInstance, has_arcConnected, has_kcSpace,
    cone_not_soberSpace⟩

/-- TBE-OP-10286 follows from the uniform cone over the cocountable reals. -/
theorem op10286 : Curated100Frontier10286 :=
  ⟨ConeSpace, inferInstance, has_arcConnected,
      has_uniqueSequentialLimits,
    cone_not_soberSpace⟩

/-- TBE-OP-10397 follows from the uniform cone over the cocountable reals. -/
theorem op10397 : Curated100Frontier10397 :=
  ⟨ConeSpace, inferInstance, has_arcConnected, cone_kcSquare,
      cone_not_t2Space⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6683.ConeCases

end

end _Consolidated_007

-- Source: TbeOp9993.lean
section _Consolidated_008

/-!
# A scattered space with the fixed-point property that is not contractible (TBE-OP-9993)

The fourteen-point finite model of the circle `circleFppCode` has the fixed-point property and is
not contractible (`TopologyByExample.OpenProblems.Solutions.TbeOp10459.CircleModel`). In a finite
space with the topology of upper sets a maximal point of a nonempty set is isolated in it, so
the space is scattered.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologyByExample.FinitePoset TopologyByExample.FinitePoset.MapSearch.Examples
open TopologyByExample.OpenProblems.Solutions.TbeOp10459

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9993

/-- TBE-OP-9993: a fourteen-point finite model of the circle has the fixed-point property, is
scattered, and is not contractible. -/
theorem curated100Frontier9993 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9993 :=
  ⟨circleFppCode.Space, inferInstance, CircleModel.fixedPointProperty,
    CircleModel.scatteredSpace, CircleModel.not_contractibleSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9993

end

end _Consolidated_008
