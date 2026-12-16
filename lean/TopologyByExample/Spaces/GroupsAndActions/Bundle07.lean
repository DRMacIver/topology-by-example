/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Data.Fintype.Sum
import Mathlib.Topology.DenseEmbedding
import Mathlib.Topology.DiscreteSubset
public import TopologyByExample.Slices.FiniteT0.BundlePart03
public import TopologyByExample.Spaces.General.Bundle20
public import TopologyByExample.Spaces.General.Bundle22
public import TopologyByExample.Spaces.General.Bundle24
public import TopologyByExample.Spaces.GroupsAndActions.Bundle01
public import TopologyByExample.Spaces.GroupsAndActions.Bundle05
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle07
public import TopologyByExample.Spaces.RealAndMetric.Bundle06
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Spaces.SetTheoretic.Bundle02
public import TopologyByExample.Spaces.SetTheoretic.Bundle06
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.CompactHausdorffClasses
import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.Compactness.Bundle04
public import TopologyByExample.Theorems.Compactness.Bundle05
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness.Bundle01
public import TopologyByExample.Theorems.Connectedness.Bundle07
public import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.General.Bundle01
public import TopologyByExample.Theorems.General.Bundle03
public import TopologyByExample.Theorems.General.Bundle07
public import TopologyByExample.Theorems.General.Bundle08
public import TopologyByExample.Theorems.General.Bundle14
public import TopologyByExample.Theorems.General.Bundle18
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.HomeomorphismGroups.Bundle05
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MetricAndDimension.Bundle06
import all TopologyByExample.Theorems.MetricAndDimension.Bundle06
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.Polish.Bundle02
import TopologyByExample.Theorems.Polish.Bundle05
public import TopologyByExample.Theorems.SetTheoretic.Bundle11

/-!
# `TopologyByExample.Spaces.GroupsAndActions.Bundle07`

Consolidated from 11 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.DeletedRatNiemytzkiHomeomorphisms
section _Consolidated_001

/-!
# The deleted rational Bernstein–Niemytzki corkscrew

A horizontal cut at an irrational height exhibits a clopen product with the rationals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5970

open Set Topology HomeoGroups S2MillerRefinements S2MillerRefinements.RatNiemytzki
open DoubleJones.Data.DeletedSpace

private abbrev Above (a : ℝ) := {q : ℚ // a < (q : ℝ)}

private def band (a : ℝ) := {p : RatNiemytzki | a < p.val.toPlane.2}

private noncomputable def point (a : ℝ) (ha : 0 < a) (z : ℚ × Above a) : RatNiemytzki :=
  ratPt z.1 z.2.val (by exact_mod_cast (ha.trans z.2.property))

private theorem embedding (a : ℝ) (ha : 0 < a) : IsEmbedding (point a ha) := by
  apply IsEmbedding.subtypeVal.of_comp_iff.mp
  let f : ℚ × Above a → {q : ℝ × ℝ // 0 < q.2} :=
    fun z ↦ ⟨((z.1 : ℝ), (z.2.val : ℝ)), ha.trans z.2.property⟩
  have hf : IsEmbedding f := IsEmbedding.subtypeVal.of_comp_iff.mp
    (Rat.isEmbedding_coe_real.prodMap (Rat.isEmbedding_coe_real.comp IsEmbedding.subtypeVal))
  have he : Subtype.val ∘ point a ha = Niemytzki.ofUpper ∘ f := by
    funext z
    apply Niemytzki.toPlane_injective
    simp [point, toPlane_ratPt, Niemytzki.toPlane_ofUpper, f]
  rw [he]
  exact Niemytzki.isOpenEmbedding_ofUpper.isEmbedding.comp hf

private theorem range_point (a : ℝ) (ha : 0 < a) : range (point a ha) = band a := by
  ext p
  constructor
  · rintro ⟨z, rfl⟩
    change a < (point a ha z).val.toPlane.2
    simpa [point, toPlane_ratPt] using z.2.property
  · intro hp
    have h : a < p.val.toPlane.2 := hp
    obtain ⟨x, y, hx, hy⟩ := p.property.resolve_left (ne_of_gt (ha.trans h))
    refine ⟨(x, ⟨y, hy ▸ h⟩), Subtype.ext (Niemytzki.toPlane_injective ?_)⟩
    simp only [point, toPlane_ratPt]
    exact Prod.ext hx.symm hy.symm

private theorem clopen (a : ℝ) (ha : 0 < a) (hn : a ∉ range ((↑) : ℚ → ℝ)) :
    IsClopen (chart ratNiemytzkiGluing 0 '' band a) := by
  let d := ratNiemytzkiGluing
  let f (p : RatNiemytzki) := p.val.toPlane.2
  have hf : Continuous f := (Niemytzki.continuous_toPlane.comp continuous_subtypeVal).snd
  have he : band a = f ⁻¹' Ici a := by
    ext p
    refine ⟨fun h ↦ (show a < f p from h).le, fun h ↦ lt_of_le_of_ne h ?_⟩
    intro heq
    have hp : 0 < p.val.toPlane.2 := ha.trans_eq heq
    obtain ⟨_, y, _, hy⟩ := p.property.resolve_left hp.ne'
    exact hn ⟨y, (heq.trans hy).symm⟩
  have hc : IsClosed (band a) := he ▸ isClosed_Ici.preimage hf
  have ho : IsOpen (band a) := isOpen_Ioi.preimage hf
  have hd (S : Set ℝ) : Disjoint (band a) (axisPt '' S) := by
    rw [disjoint_left]
    rintro _ hp ⟨x, _, rfl⟩
    change a < (axisPt x).val.toPlane.2 at hp
    rw [toPlane_axisPt] at hp
    exact ha.not_gt hp
  refine ⟨(closedEmbedding_chart d 0).isClosedMap _ hc, ?_⟩
  rw [(isOpenEmbedding_val d).isOpen_iff_image_isOpen, image_image]
  exact d.isOpen_chart_image ho (hd _) (hd _) 0

/-- The compact-open topology does not make the homeomorphisms a topological group. -/
theorem not_compactOpenHomeoGroup :
    ¬ CompactOpenHomeoGroup S2MillerRefinements.DeletedRatNiemytzkiCorkscrew := by
  intro h
  obtain ⟨a, ha, hn⟩ : ∃ a ∈ Ioo (0 : ℝ) 1, a ∉ range ((↑) : ℚ → ℝ) := by
    apply not_subset.mp
    intro h'
    have h'' := (countable_range ((↑) : ℚ → ℝ)).mono h'
    norm_num at h''
  have : Nonempty (Above a) := ⟨⟨1, by simpa using ha.2⟩⟩
  let d := ratNiemytzkiGluing
  have hd : CompactOpenHomeoGroup d.DeletedSpace := h
  have hi := (closedEmbedding_chart d 0).isEmbedding.comp (embedding a ha.1)
  have he := hi.toHomeomorph
  rw [Set.range_comp, range_point] at he
  exact rat_prod_not_compactOpenHomeoGroup ((Homeomorph.compactOpenHomeoGroup_iff he).mpr
    (compactOpenHomeoGroup_of_isClopen (clopen a ha.1 hn)))

end TopologyByExample.OpenProblems.Solutions.TbeOp5970

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.FiniteOrbitExamples
section _Consolidated_002

/-!
# Finite examples for homeomorphism actions

Two levels indexed by the same finite set can be joined by a matching or by every
possible edge. Permutations of the indices give automorphisms in either case.
In the matching case we can add an isolated point to force a fixed point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

namespace TopologyByExample.FiniteOrbitExamples

open FinitePoset Topology.IsUpperSet

private inductive Point (D E : Type) (full : Bool) where
  | lo (d : D)
  | hi (d : D)
  | extra (e : E)

open Point

variable {D E : Type} {c : Bool}

private instance [Finite D] [Finite E] : Finite (Point D E c) := by
  let := Fintype.ofFinite D
  let := Fintype.ofFinite E
  let f : D ⊕ D ⊕ E → Point D E c := Sum.elim lo (Sum.elim hi extra)
  apply Finite.of_surjective f
  rintro (d | d | e)
  · exact ⟨.inl d, rfl⟩
  · exact ⟨.inr (.inl d), rfl⟩
  · exact ⟨.inr (.inr e), rfl⟩

private instance : PartialOrder (Point D E c) where
  le x y := x = y ∨ ∃ i j : D, x = lo i ∧ y = hi j ∧ (c = true ∨ i = j)
  le_refl _ := Or.inl rfl
  le_trans := by
    rintro _ _ _ (rfl | ⟨_, _, rfl, rfl, _⟩) h
    · exact h
    rcases h with rfl | ⟨_, _, h, _⟩
    · exact Or.inr ⟨_, _, rfl, rfl, by assumption⟩
    · cases h
  le_antisymm := by
    rintro _ _ (rfl | ⟨_, _, rfl, rfl, _⟩) h
    · rfl
    rcases h with h | ⟨_, _, h, _⟩ <;> cases h

private instance : TopologicalSpace (Point D E c) := Topology.upperSet _

private instance : Topology.IsUpperSet (Point D E c) := ⟨rfl⟩

private instance : T0Space (Point D E c) := by
  apply (t0Space_iff_inseparable _).mpr
  intro x y h
  exact le_antisymm (specializes_iff_le.mp h.ge) (specializes_iff_le.mp h.le)

private theorem lower_le (d : D) : (lo d : Point D E c) ≤ hi d :=
  Or.inr ⟨_, _, rfl, rfl, Or.inr rfl⟩

private theorem not_open (d : D) : ¬ OpenOrbitsSpace (Point D E c) := by
  intro h
  obtain ⟨e, he⟩ := (isOpen_iff_isUpperSet.mp (h.out (lo d))) (lower_le d)
    ⟨Homeomorph.refl _, rfl⟩
  have hle : e (lo d) ≤ e (hi d) := (preservesOrder_toEquiv e _ _).mpr (lower_le d)
  rw [he] at hle
  rcases hle with h' | ⟨_, _, h', _⟩
  · cases e.injective (he.trans h')
  · cases h'

private def move (p : Equiv.Perm D) : Point D E c → Point D E c
  | lo d => lo (p d)
  | hi d => hi (p d)
  | extra e => extra e

private def action (p : Equiv.Perm D) : Equiv.Perm (Point D E c) where
  toFun := move p
  invFun := move p.symm
  left_inv := by rintro (_ | _ | _) <;> simp [move]
  right_inv := by rintro (_ | _ | _) <;> simp [move]

private theorem preserves (p : Equiv.Perm D) :
    PreservesOrder (action (E := E) (c := c) p) := by
  have mono (q : Equiv.Perm D) : Monotone (move (E := E) (c := c) q) := by
    rintro _ _ (rfl | ⟨i, j, rfl, rfl, h⟩)
    · exact le_rfl
    · exact Or.inr ⟨_, _, rfl, rfl, h.imp_right (congrArg q)⟩
  intro x y
  refine ⟨fun h ↦ ?_, fun h ↦ mono p h⟩
  have h' : (action p).symm (action p x) ≤ (action p).symm (action p y) := mono p.symm h
  simpa only [Equiv.symm_apply_apply] using h'

private theorem nonabelian : ¬ AbelianHomeomorphismGroup (Point (Fin 3) E c) := by
  intro h
  have he := abelianHomeomorphismGroup_iff.mp h _ _ (preserves (Equiv.swap 0 1))
    (preserves (Equiv.swap 1 2)) (lo 0)
  change (lo ((Equiv.swap 0 1) ((Equiv.swap 1 2) 0)) : Point (Fin 3) E c) =
    lo ((Equiv.swap 1 2) ((Equiv.swap 0 1) 0)) at he
  exact (by decide : (Equiv.swap (0 : Fin 3) 1) ((Equiv.swap 1 2) 0) ≠
    (Equiv.swap 1 2) ((Equiv.swap 0 1) 0)) (Point.lo.inj he)

private theorem no_fixed (p : Equiv.Perm D) (hp : ∀ d, p d ≠ d) :
    ¬ HomeomorphismFixedPointProperty (Point D Empty c) := by
  intro h
  obtain ⟨x, hx⟩ := homeomorphismFixedPointProperty_iff.mp h _ (preserves p)
  cases x with
  | lo d => exact hp d (Point.lo.inj hx)
  | hi d => exact hp d (Point.hi.inj hx)
  | extra e => exact e.elim

private theorem disconnected (i : D) (x : Point D E false) (hl : x ≠ lo i) (hh : x ≠ hi i) :
    ¬ PreconnectedSpace (Point D E false) := by
  let s : Set (Point D E false) := {y | y = lo i ∨ y = hi i}
  have hc : IsClopen s := by
    constructor
    · apply isClosed_iff_isLower.mpr
      rintro _ _ (rfl | ⟨d, e, rfl, rfl, h⟩) hx
      · exact hx
      · have hx : e = i := by simpa [s] using hx
        exact Or.inl (congrArg lo ((h.resolve_left (by decide)).trans hx))
    · apply isOpen_iff_isUpperSet.mpr
      rintro _ _ (rfl | ⟨d, e, rfl, rfl, h⟩) hx
      · exact hx
      · have hx : d = i := by simpa [s] using hx
        exact Or.inr (congrArg hi ((h.resolve_left (by decide)).symm.trans hx))
  intro h
  rcases preconnectedSpace_iff_clopen.mp h s hc with hs | hs
  · have : lo i ∈ s := Or.inl rfl
    rw [hs] at this
    exact this
  · have : x ∈ s := hs.symm ▸ Set.mem_univ x
    exact this.elim hl hh

private theorem connected (i : D) : PreconnectedSpace (Point D Empty true) := by
  apply preconnectedSpace_iff_clopen.mpr
  intro s hs
  have mem (a b : D) : lo a ∈ s ↔ hi b ∈ s := by
    have h : (lo a : Point D Empty true) ≤ hi b := Or.inr ⟨_, _, rfl, rfl, Or.inl rfl⟩
    exact ⟨isOpen_iff_isUpperSet.mp hs.2 h, isClosed_iff_isLower.mp hs.1 h⟩
  have all (x : Point D Empty true) : x ∈ s ↔ lo i ∈ s := by
    cases x with
    | lo a => exact (mem a i).trans (mem i i).symm
    | hi a => exact (mem i a).symm
    | extra e => exact e.elim
  by_cases h : lo i ∈ s
  · exact Or.inr (Set.eq_univ_of_forall fun x ↦ (all x).mpr h)
  · exact Or.inl (Set.eq_empty_of_forall_notMem fun x hx ↦ h ((all x).mp hx))

private def cycle : Equiv.Perm (Fin 3) := (Equiv.swap 0 1).trans (Equiv.swap 1 2)

/-- Three disjoint Sierpiński spaces. -/
theorem row_01101100001000000010001 :
    ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧ ¬ AbelianHomeomorphismGroup X ∧ ¬ OpenOrbitsSpace X ∧
      ¬ HomeomorphismFixedPointProperty X ∧ ¬ PreconnectedSpace X ∧ Finite X :=
  ⟨Point (Fin 3) Empty false, inferInstance, inferInstance, nonabelian, not_open 0,
    no_fixed cycle (by decide), disconnected 0 (hi 1) (by simp) (by simp), inferInstance⟩

/-- Two three-element antichains, with each lower point below every upper point. -/
theorem row_01101100001000000011001 :
    ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧ ¬ AbelianHomeomorphismGroup X ∧ ¬ HomeomorphismFixedPointProperty X ∧
      PreconnectedSpace X ∧ Finite X :=
  ⟨Point (Fin 3) Empty true, inferInstance, inferInstance, nonabelian,
    no_fixed cycle (by decide), connected 0, inferInstance⟩

private theorem edge (e : Point D E false ≃ₜ Point D E false) (i : D) :
    ∃ j, e (lo i) = lo j ∧ e (hi i) = hi j := by
  have h : e (lo i) ≤ e (hi i) := (preservesOrder_toEquiv e _ _).mpr (lower_le i)
  rcases h with h | ⟨j, k, hj, hk, h⟩
  · cases e.injective h
  · obtain rfl := h.resolve_left (by decide)
    exact ⟨j, hj, hk⟩

private theorem fixed_extra [Subsingleton E] (e : Point D E false ≃ₜ Point D E false)
    (x : E) : e (extra x) = extra x := by
  cases hx : e (extra x) with
  | lo i =>
    obtain ⟨j, hj, _⟩ := edge e.symm i
    rw [← hx, e.symm_apply_apply] at hj
    cases hj
  | hi i =>
    obtain ⟨j, _, hj⟩ := edge e.symm i
    rw [← hx, e.symm_apply_apply] at hj
    cases hj
  | extra y => exact congrArg extra (Subsingleton.elim y x)

private theorem on_edges (e : Point D E false ≃ₜ Point D E false) :
    ∃ f : D → D, Function.Injective f ∧ ∀ i, e (lo i) = lo (f i) ∧ e (hi i) = hi (f i) := by
  obtain ⟨f, hf⟩ := Classical.axiomOfChoice (edge e)
  refine ⟨f, ?_, hf⟩
  intro i j h
  exact Point.lo.inj (e.injective ((hf i).1.trans ((congrArg lo h).trans (hf j).1.symm)))

private theorem abelian [Subsingleton E] : AbelianHomeomorphismGroup (Point Bool E false) := by
  constructor
  intro e g
  obtain ⟨f, hf, hfe⟩ := on_edges e
  obtain ⟨k, hk, hkg⟩ := on_edges g
  have comm : ∀ u v : Bool → Bool, Function.Injective u → Function.Injective v →
      ∀ i, v (u i) = u (v i) := by decide
  apply Homeomorph.ext
  intro x
  change g (e x) = e (g x)
  cases x with
  | lo d => rw [(hfe d).1, (hkg d).1, (hkg _).1, (hfe _).1, comm f k hf hk]
  | hi d => rw [(hfe d).2, (hkg d).2, (hkg _).2, (hfe _).2, comm f k hf hk]
  | extra x => rw [fixed_extra e, fixed_extra g, fixed_extra e]

/-- Three disjoint Sierpiński spaces and an isolated point. -/
theorem row_01101100001010000010001 :
    ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧ ¬ AbelianHomeomorphismGroup X ∧ ¬ OpenOrbitsSpace X ∧
      HomeomorphismFixedPointProperty X ∧ ¬ PreconnectedSpace X ∧ Finite X :=
  ⟨Point (Fin 3) Unit false, inferInstance, inferInstance, nonabelian, not_open 0,
    ⟨fun e ↦ ⟨extra (), fixed_extra e ()⟩⟩,
    disconnected 0 (extra ()) (by simp) (by simp), inferInstance⟩

/-- Two disjoint Sierpiński spaces. -/
theorem row_01111100001000000010001 :
    ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧ AbelianHomeomorphismGroup X ∧ ¬ OpenOrbitsSpace X ∧
      ¬ HomeomorphismFixedPointProperty X ∧ ¬ PreconnectedSpace X ∧ Finite X :=
  ⟨Point Bool Empty false, inferInstance, inferInstance, abelian, not_open false,
    no_fixed (Equiv.swap true false) (by decide),
    disconnected false (hi true) (by simp) (by simp), inferInstance⟩

/-- Two disjoint Sierpiński spaces and an isolated point. -/
theorem row_01111100001010000010001 :
    ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧ ¬ RigidSpace X ∧ AbelianHomeomorphismGroup X ∧ ¬ OpenOrbitsSpace X ∧
      HomeomorphismFixedPointProperty X ∧ ¬ PreconnectedSpace X ∧ Finite X := by
  refine ⟨Point Bool Unit false, inferInstance, inferInstance, ?_, abelian, not_open false,
    ⟨fun e ↦ ⟨extra (), fixed_extra e ()⟩⟩,
    disconnected false (extra ()) (by simp) (by simp), inferInstance⟩
  intro h
  have he := rigidSpace_iff.mp h _ (preserves (Equiv.swap true false)) (lo true)
  exact (by decide : Equiv.swap true false true ≠ true) (Point.lo.inj he)

/-- One Sierpiński space and an isolated point. -/
theorem row_11111100001010000010001 :
    ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧ RigidSpace X ∧ ¬ PreconnectedSpace X ∧ Finite X := by
  refine ⟨Point Unit Unit false, inferInstance, inferInstance, ?_,
    disconnected () (extra ()) (by simp) (by simp), inferInstance⟩
  constructor
  intro e
  apply Homeomorph.ext
  intro x
  obtain ⟨⟨⟩, hl, hh⟩ := edge e ()
  cases x with
  | lo i => exact hl
  | hi i => exact hh
  | extra i => exact fixed_extra e i

end TopologyByExample.FiniteOrbitExamples

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.OrbitPairs
section _Consolidated_003

/-!
# Discrete charts and orbit sizes

Door spaces have at most three orbits. Two topologies on a countable
array illustrate how unbounded sizes of smallest open neighbourhoods
give infinitely many orbits, even with a partition topology or finite
Cantor–Bendixson rank.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

section Charts

variable {X : Type*} [TopologicalSpace X] [DiscreteTopology X]

/-- In the discrete topology every point is its own zero-dimensional chart. -/
theorem LocalModels.discrete : LocalModels.Fixed false X := by
  refine ⟨0, fun x ↦ ?_⟩
  let f : (Fin 0 → ℝ) → X := fun _ ↦ x
  have hf : IsOpenEmbedding f := .of_continuous_injective_isOpenMap
    continuous_const (fun _ _ _ ↦ Subsingleton.elim _ _) (fun _ _ ↦ isOpen_discrete _)
  exact (LocalModels.self (0 : Fin 0 → ℝ)).push hf

/-- A countable discrete space is a manifold. -/
theorem LocalModels.discrete_manifold [Countable X] : LocalModels.Manifold false X :=
  LocalModels.manifold LocalModels.discrete

end Charts

section Door

variable {X : Type*} [TopologicalSpace X] [DoorSpace X]

private theorem door_exchange {x y : X}
    (ho : IsOpen {x} ↔ IsOpen {y}) (hc : IsClosed {x} ↔ IsClosed {y})
    {U : Set X} (hu : IsOpen U) (hx : x ∈ U) (hy : y ∉ U) :
    IsOpen ((U \ {x}) ∪ {y}) := by
  rcases DoorSpace.out ((U \ {x}) ∪ {y}) with h | h
  · exact h
  have h₁ : U ∩ ((U \ {x}) ∪ {y})ᶜ = {x} := by
    ext z
    simp only [mem_inter_iff, mem_compl_iff, mem_union, mem_sdiff, mem_singleton_iff]
    grind
  have h₂ : U ∪ ((U \ {x}) ∪ {y})ᶜ = {y}ᶜ := by
    ext z
    simp only [mem_compl_iff, mem_union, mem_sdiff, mem_singleton_iff]
    grind
  have ox := ho.mp (h₁ ▸ hu.inter h.isOpen_compl)
  have cy := hc.mpr (isOpen_compl_iff.mp (h₂ ▸ hu.union h.isOpen_compl))
  exact (hu.sdiff cy).union ox

open Classical in
/-- Points with the same singleton status can be transposed by a homeomorphism. -/
theorem DoorSpace.swap {x y : X}
    (ho : IsOpen {x} ↔ IsOpen {y}) (hc : IsClosed {x} ↔ IsClosed {y}) :
    Continuous (Equiv.swap x y) := by
  apply continuous_def.mpr
  intro U hu
  by_cases hx : x ∈ U <;> by_cases hy : y ∈ U
  · convert hu using 1
    ext z
    simp only [mem_preimage, Equiv.swap_apply_def]
    split_ifs <;> grind
  · convert door_exchange ho hc hu hx hy using 1
    ext z
    simp only [mem_preimage, Equiv.swap_apply_def, mem_union, mem_sdiff, mem_singleton_iff]
    split_ifs <;> grind
  · convert door_exchange ho.symm hc.symm hu hy hx using 1
    ext z
    simp only [mem_preimage, Equiv.swap_apply_def, mem_union, mem_sdiff, mem_singleton_iff]
    split_ifs <;> grind
  · convert hu using 1
    ext z
    simp only [mem_preimage, Equiv.swap_apply_def]
    split_ifs <;> grind

/-- A finite set of representatives is obtained from singleton status. -/
theorem DoorSpace.finite_orbits : FinitelyManyOrbitsSpace X := by
  classical
  let f : X → Prop × Prop := fun x ↦ (IsOpen {x}, IsClosed {x})
  choose a ha using fun t : range f ↦ t.property
  refine finitelyManyOrbitsSpace_iff_exists_finite_set.mpr ⟨range a, finite_range _, fun x ↦ ?_⟩
  let t : range f := ⟨f x, x, rfl⟩
  have he : f (a t) = f x := ha t
  have hc := DoorSpace.swap (Iff.of_eq (congrArg Prod.fst he))
    (Iff.of_eq (congrArg Prod.snd he))
  let h : X ≃ₜ X := ⟨Equiv.swap (a t) x, hc, hc⟩
  exact ⟨a t, ⟨t, rfl⟩, h, Equiv.swap_apply_left _ _⟩

end Door

namespace OrbitArray

/-- Each row has one more point than the preceding one. -/
structure Point (s : Bool) where
  /-- The row index. -/
  row : ℕ
  /-- A position in the row. -/
  slot : Fin (row + 1)

variable {s : Bool}

instance : TopologicalSpace (Point s) where
  IsOpen U := ∀ x ∈ U, s = false ∨ x.slot = 0 → ∀ y : Point s, y.row = x.row → y ∈ U
  isOpen_univ := by simp
  isOpen_inter _ _ hU hV x hx h y e := ⟨hU x hx.1 h y e, hV x hx.2 h y e⟩
  isOpen_sUnion _ hU x hx h y e := by
    obtain ⟨V, hV, hv⟩ := hx
    exact ⟨V, hV, hU V hV x hv h y e⟩

/-- The point in slot zero. -/
def centre (n : ℕ) : Point s := ⟨n, 0⟩

instance : Nontrivial (Point s) :=
  ⟨centre 0, centre 1, fun h ↦ Nat.zero_ne_one (congrArg Point.row h)⟩

instance : Countable (Point s) := by
  apply Function.Injective.countable (f := fun x : Point s ↦ (x.row, x.slot.val))
  rintro ⟨m, i⟩ ⟨n, j⟩ e
  obtain ⟨rfl, e'⟩ := Prod.mk.inj e
  exact congrArg (Point.mk m) (Fin.ext e')

/-- With the indiscrete topology on each row, every open set is closed. -/
theorem partition : PartitionTopologySpace (Point false) := by
  refine ⟨fun U hu ↦ isOpen_compl_iff.mp ?_⟩
  intro x hx _ y he hy
  exact hx (hu y hy (.inl rfl) x he.symm)

private theorem row_open (n : ℕ) : IsOpen {x : Point s | x.row = n} :=
  fun _ hx _ _ e ↦ e.trans hx

private theorem derived_centre {x : Point true}
    (hx : x ∈ cbDerivedSet (univ : Set (Point true))) : x.slot = 0 := by
  by_contra hn
  have ho : IsOpen {x} := by
    rintro _ rfl h
    exact (hn (h.resolve_left (by decide))).elim
  obtain ⟨y, hy, _, hy'⟩ := mem_closure_iff.mp hx.2 _ ho rfl
  exact hy' hy

private theorem eq_centre {x : Point true}
    (hx : x ∈ cbDerivedSet (univ : Set (Point true))) : x = centre x.row := by
  obtain ⟨n, i⟩ := x
  exact congrArg (Point.mk n) (derived_centre hx)

/-- With the star topology, the second Cantor–Bendixson derivative is empty. -/
theorem rank : FiniteCantorBendixsonRankSpace (Point true) := by
  refine ⟨2, eq_empty_of_forall_notMem fun x hx ↦ ?_⟩
  change x ∈ cbDerivedSet (cbDerivedSet univ) at hx
  obtain ⟨y, hy, hy', hy''⟩ := mem_closure_iff.mp hx.2 _ (row_open x.row) rfl
  exact hy'' ((eq_centre hy').trans ((congrArg centre hy).trans (eq_centre hx.1).symm))

private def kernel (x : Point s) := {y | ∀ U : Set (Point s), IsOpen U → x ∈ U → y ∈ U}

private theorem kernel_eq (n : ℕ) :
    kernel (centre n : Point s) = range (Point.mk (s := s) n) := by
  ext y
  constructor
  · intro h
    have he : y.row = n := h _ (row_open n) rfl
    subst n
    exact ⟨y.slot, rfl⟩
  · rintro ⟨i, rfl⟩ U hu hx
    exact hu _ hx (.inr rfl) _ rfl

private theorem kernel_invariant (h : Point s ≃ₜ Point s) (x : Point s) :
    (kernel (h x)).ncard = (kernel x).ncard := by
  have hm (f : Point s ≃ₜ Point s) (z : Point s) : MapsTo f (kernel z) (kernel (f z)) :=
    fun _ hy _ hu ↦ hy _ (hu.preimage f.continuous)
  have he : h '' kernel x = kernel (h x) := by
    refine Subset.antisymm (hm h x).image_subset ?_
    intro y hy
    exact ⟨h.symm y, by simpa using hm h.symm (h x) hy, h.apply_symm_apply y⟩
  rw [← he, ncard_image_of_injective _ h.injective]

/-- In either topology the unbounded sizes of the smallest neighbourhoods force
infinitely many homeomorphism orbits. -/
theorem infinite_orbits : ¬FinitelyManyOrbitsSpace (Point s) := by
  intro h
  obtain ⟨S, hs, he⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp h
  obtain ⟨n, hn⟩ := (hs.image fun x ↦ (kernel x).ncard).bddAbove
  obtain ⟨x, hx, f, hf⟩ := he (centre n)
  have hm : (kernel x).ncard ≤ n := hn ⟨x, hx, rfl⟩
  have hi : Function.Injective (Point.mk (s := s) n) := by
    intro i j e
    exact eq_of_heq (Point.mk.inj e).2
  rw [← kernel_invariant f, hf, kernel_eq, ncard_range_of_injective hi, Nat.card_fin] at hm
  exact Nat.not_succ_le_self n hm

end OrbitArray

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.OscillatoryHomeoFixed
section _Consolidated_004

/-!
# Rational translations of the oscillatory graph

At a pole, subtracting the continuous remainder from the vertical coordinate
recovers a single weighted sine. Rational translation preserves the sine argument
at the corresponding pole, changing only the weight.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

namespace TopologyByExample.OscillatoryGraph

private theorem continuous_height : Continuous (fun p : Space ↦ oscillation (projection p)) := by
  have h : (fun p : Space ↦ oscillation (projection p)) = fun p ↦ p.val.2 := by
    funext p
    exact (Set.mem_graphOn.mp p.property).2
  rw [h]
  exact continuous_snd.comp continuous_subtypeVal

private theorem continuousAt_pole_term (n : ℕ) {p : Space} (hp : projection p = rational n) :
    ContinuousAt (fun z ↦ term n (projection z)) p := by
  have hr : ContinuousAt (remainder n) (projection p) := hp.symm ▸ continuousAt_remainder n
  have he : (fun z ↦ term n (projection z)) =
      fun z ↦ oscillation (projection z) - remainder n (projection z) := by
    funext z
    rw [oscillation_eq_term_add_remainder n, add_sub_cancel_right]
  rw [he]
  exact continuous_height.continuousAt.sub (hr.comp continuous_projection.continuousAt)

private theorem continuous_shift_height (r : ℚ) :
    Continuous (fun p : Space ↦ oscillation (projection p + r)) := by
  have hx : Continuous (fun p : Space ↦ projection p + r) :=
    continuous_projection.add continuous_const
  apply continuous_iff_continuousAt.mpr
  intro p
  by_cases h : ∀ m, projection p + r ≠ rational m
  · exact (continuousAt_oscillation h).comp (f := fun z ↦ projection z + r) hx.continuousAt
  push Not at h
  obtain ⟨m, hm⟩ := h
  obtain ⟨n, hn⟩ := rational_surjective ((Denumerable.eqv ℚ).symm m - r)
  have hp : projection p = rational n := by
    rw [hn, Rat.cast_sub]
    exact eq_sub_iff_add_eq.mpr hm
  have hr : ContinuousAt (remainder m) (projection p + r) := hm.symm ▸ continuousAt_remainder m
  have he : (fun z : Space ↦ oscillation (projection z + r)) =
      fun z ↦ weight m / weight n * term n (projection z) + remainder m (projection z + r) := by
    funext z
    rw [oscillation_eq_term_add_remainder m, term, term, ← hm, ← hp,
      add_sub_add_right_eq_sub, ← mul_assoc, div_mul_cancel₀ _ (weight_pos n).ne']
  rw [he]
  exact (continuousAt_const.mul (continuousAt_pole_term n hp)).add
    (hr.comp (f := fun z ↦ projection z + r) hx.continuousAt)

private theorem continuous_shift (r : ℚ) :
    Continuous (fun p : Space ↦ point (projection p + r)) :=
  ((continuous_projection.add continuous_const).prodMk (continuous_shift_height r)).subtype_mk _

/-- Translate the horizontal coordinate by a rational and follow the graph. -/
def translation (r : ℚ) : Space ≃ₜ Space where
  toFun p := point (projection p + r)
  invFun p := point (projection p + (-r : ℚ))
  left_inv := by intro p; simp [point_projection]
  right_inv := by intro p; simp [point_projection]
  continuous_toFun := continuous_shift r
  continuous_invFun := continuous_shift (-r)

/-- Translation by one on the graph has no fixed point. -/
theorem not_homeomorphismFixedPointProperty : ¬HomeomorphismFixedPointProperty Space := by
  intro h
  obtain ⟨p, hp⟩ := h.out (translation 1)
  have he : projection p + ((1 : ℚ) : ℝ) = projection p := congrArg projection hp
  simp at he

end TopologyByExample.OscillatoryGraph

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.RigidCWComponent
section _Consolidated_005

/-!
# Connected components of the rigid CW complex

Each component is a clopen summand, so it inherits the CW structure and rigidity.
At any point the branches meet its component in disjoint nonempty open subsets.
Choosing one point from each gives a closed discrete subset as large as the point's label.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample

private def splitClopen {X : Type*} [TopologicalSpace X] {C : Set X} (h : IsClopen C) :
    C ⊕ ↥(Cᶜ) ≃ₜ X := by
  classical
  exact (Equiv.Set.sumCompl C).toHomeomorphOfContinuousOpen
    (continuous_subtypeVal.sumElim continuous_subtypeVal)
    (h.isOpen.isOpenMap_subtypeVal.sumElim h.compl.isOpen.isOpenMap_subtypeVal)

/-- A clopen subspace of a CW complex admits a CW structure. -/
theorem CWComplexSpace.of_isClopen {X : Type*} [TopologicalSpace X] [CWComplexSpace X]
    {C : Set X} (h : IsClopen C) : CWComplexSpace C :=
  (CWComplexes.sum_cwComplexSpace_iff.mp
    ((Homeomorph.cwComplexSpace_iff (splitClopen h)).mpr inferInstance)).1

/-- A homeomorphism of a clopen subspace extends by the identity on its complement. -/
theorem RigidSpace.of_isClopen {X : Type*} [TopologicalSpace X] [RigidSpace X]
    {C : Set X} (h : IsClopen C) : RigidSpace C := by
  by_contra hn
  exact PolishSpaces.sum_not_rigid_of_left hn
    ((Homeomorph.rigidSpace_iff (splitClopen h)).mpr inferInstance)

namespace RigidCW.Data

variable (D : Data) (p : D.X)

/-- The component of the point `p` in the rigid CW complex. -/
abbrev Component := ↥(connectedComponent p)

/-- Local connectedness makes each connected component a clopen summand. -/
theorem component_clopen : IsClopen (connectedComponent p) :=
  let := CWComplexes.cw_locallyConnected (X := D.X)
  isClopen_connectedComponent

/-- The component inherits a CW structure. -/
theorem component_cw : CWComplexSpace (D.Component p) :=
  CWComplexSpace.of_isClopen (D.component_clopen p)

/-- The component inherits rigidity. -/
theorem component_rigid : RigidSpace (D.Component p) :=
  RigidSpace.of_isClopen (D.component_clopen p)

/-- The component is nonempty and connected. -/
theorem component_connected : ConnectedSpace (D.Component p) :=
  isConnected_iff_connectedSpace.mp isConnected_connectedComponent

/-- Connected CW complexes are path connected. -/
theorem component_pathConnected : PathConnectedSpace (D.Component p) :=
  let := D.component_cw p
  let := D.component_connected p
  CWComplexes.cw_connected_nonempty_pathConnected

/-- Paths between distinct points in the component contain arcs joining those points. -/
theorem component_injectivelyPathConnected : InjectivelyPathConnectedSpace (D.Component p) :=
  let := D.component_pathConnected p
  injectivelyPathConnectedSpace_of_t2_pathPreconnected

/-- Every CW complex is locally path connected, hence locally arc connected. -/
theorem component_locallyInjectivelyPathConnected : LocallyInjectivelyPathConnectedSpace
    (D.Component p) :=
  let := D.component_cw p
  let := CWComplexes.cw_locallyPathConnected (X := D.Component p)
  locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected

/-- The inclusion of the open component identifies the neighbourhood filters at `p`. -/
theorem component_not_firstCountable : ¬FirstCountableTopology (D.Component p) := by
  intro h
  apply D.not_firstCountable_at p
  let x : D.Component p := ⟨p, mem_connectedComponent⟩
  have he : map Subtype.val (𝓝 x) = 𝓝 p :=
    (D.component_clopen p).isOpen.isOpenEmbedding_subtypeVal.map_nhds_eq x
  rw [← he]
  infer_instance

private def trace (i : (D.label p).out) : Set (D.Component p) :=
  Subtype.val ⁻¹' D.branch p i

private theorem trace_open (i : (D.label p).out) : IsOpen (D.trace p i) :=
  (D.branch_open p i).preimage continuous_subtypeVal

private theorem trace_nonempty (i : (D.label p).out) : (D.trace p i).Nonempty := by
  obtain ⟨x, hx, hi⟩ := mem_closure_iff.mp (D.mem_closure_branch p i)
    (connectedComponent p) (D.component_clopen p).isOpen mem_connectedComponent
  exact ⟨⟨x, hx⟩, hi⟩

private theorem trace_disjoint :
    Pairwise fun i j ↦ Disjoint (D.trace p i) (D.trace p j) :=
  fun _ _ h ↦ (D.branch_disjoint p h).preimage Subtype.val

/-- Choosing one point from each branch in the component gives a closed discrete
subset whose cardinality is precisely the label of `p`. -/
theorem component_closed_discrete :
    ∃ x : (D.label p).out → D.Component p,
      Injective x ∧ IsClosed (range x) ∧ IsDiscrete (range x) := by
  choose x hx using D.trace_nonempty p
  have unique {i j : (D.label p).out} (h : x j ∈ D.trace p i) : i = j :=
    (D.trace_disjoint p).eq (not_disjoint_iff.mpr ⟨x j, h, hx j⟩)
  refine ⟨x, fun i j he ↦ unique (he ▸ hx i), ?_, ?_⟩
  · have hc := D.branch_selection_closed p injective_id (Subtype.val ∘ x) hx
    rw [range_comp] at hc
    exact IsInducing.subtypeVal.isClosed_iff.mpr
      ⟨_, hc, preimage_image_eq _ Subtype.val_injective⟩
  · apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    rintro _ ⟨i, rfl⟩
    refine ⟨D.trace p i, D.trace_open p i, Set.Subset.antisymm ?_
      (singleton_subset_iff.mpr ⟨hx i, mem_range_self i⟩)⟩
    rintro _ ⟨h, j, rfl⟩
    exact congrArg x (unique h).symm

/-- The label of each point bounds the cardinality of its component from below. -/
theorem component_mk_le : D.κ (p.level, p.index) ≤ #(D.Component p) := by
  obtain ⟨_, hi, _, _⟩ := D.component_closed_discrete p
  exact (mk_out (D.label p)).ge.trans (mk_le_of_injective hi)

/-- The disjoint traces of the branches violate the countable chain condition. -/
theorem component_not_ccc :
    ¬∀ S : Set (Set (D.Component p)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  intro h
  have hi : Injective (D.trace p) := by
    intro i j he
    obtain ⟨x, hx⟩ := D.trace_nonempty p i
    exact (D.trace_disjoint p).eq (not_disjoint_iff.mpr ⟨x, hx, he ▸ hx⟩)
  have hc : (range (D.trace p)).Countable := by
    apply h
    · rintro _ ⟨i, rfl⟩
      exact ⟨D.trace_open p i, D.trace_nonempty p i⟩
    · rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hn
      exact D.trace_disjoint p (fun he ↦ hn (congrArg (D.trace p) he))
  let := hc.to_subtype
  exact (D.index_large p).not_ge (mk_le_aleph0_iff.mpr
    (hi.codRestrict (mem_range_self (f := D.trace p))).countable)

/-- The component is nonseparable. -/
theorem component_not_separable : ¬SeparableSpace (D.Component p) :=
  fun _ ↦ D.component_not_ccc p countableChainCondition_of_separableSpace

/-- In a Lindelöf space every closed discrete subset is countable. -/
theorem component_not_lindelof : ¬LindelofSpace (D.Component p) := by
  intro h
  obtain ⟨x, hi, hc, hd⟩ := D.component_closed_discrete p
  let := (hc.isLindelof.countable_of_isDiscrete hd).to_subtype
  exact (D.index_large p).not_ge (mk_le_aleph0_iff.mpr
    (hi.codRestrict (mem_range_self (f := x))).countable)

/-- The continuum lower bound on every label yields an uncountable component. -/
theorem component_uncountable : Uncountable (D.Component p) :=
  aleph0_lt_mk_iff.mp (aleph0_lt_continuum.trans_le
    ((D.lower (p.level, p.index)).trans (D.component_mk_le p)))

/-- Every component contains distinct points. -/
theorem component_nontrivial : Nontrivial (D.Component p) :=
  let := D.component_uncountable p
  inferInstance

/-- A connected locally compact CW complex would be separable. -/
theorem component_not_locallyCompact : ¬LocallyCompactSpace (D.Component p) :=
  let := D.component_cw p
  let := D.component_connected p
  fun _ ↦ D.component_not_separable p CWComplexes.cw_connected_locallyCompact_separable

end RigidCW.Data

end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.NonseparableRigidCW
section _Consolidated_006

/-!
# A nonseparable rigid CW complex

Attach a different infinite number of cells at each point, using the cardinal labels of
`TopologyByExample.RigidCellLabels`. The number can be recovered from the topology, so every
self-homeomorphism is the identity. The complex, and the component of any of its vertices,
have more than `2 ^ 𝔠` points.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Cardinal

namespace TopologyByExample.NonseparableRigidCW

open RigidCellLabels

/-- Use the cardinal labels and enumerations from the ordinal fixed point construction. -/
abbrev cellData : RigidCW.Data :=
  ⟨CellIndex, label, label_injective, continuum_le_label, levelEquiv, fiberEquiv, a₀⟩

/-- The rigid CW complex built from the cardinal labels. -/
abbrev Space : Type := cellData.X

/-- A vertex of the complex. -/
abbrev root : Space := ⟨0, cellData.a₀⟩

/-- The connected component of the vertex `root`. -/
abbrev RootComponent : Type := cellData.Component root

/-- The complex has more than `2 ^ 𝔠` points. -/
theorem not_mk_le : ¬#Space ≤ 2 ^ 𝔠 :=
  (lt_of_lt_of_le large_index cellData.mk_le).not_ge

/-- The component of a vertex has more than `2 ^ 𝔠` points. -/
theorem not_mk_rootComponent_le : ¬#RootComponent ≤ 2 ^ 𝔠 :=
  (lt_of_lt_of_le (large_label _) (cellData.component_mk_le root)).not_ge

end TopologyByExample.NonseparableRigidCW

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.RigidRationalSequence
section _Consolidated_007

/-!
# A rigid zero-dimensional space over the rational sequence space

Partition the countable rigid tree into clopen sets indexed by the rationals. Replace
each isolated rational in the rational sequence space by the corresponding clopen set.
The tree is the dense open subspace of points at which all convergent sequences are
eventually constant. Every homeomorphism therefore preserves the tree and fixes it
pointwise. A closed copy of the rational sequence space obstructs normality.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.RigidRationalSequence

open RigidTreeLayer (X)
open RationalSequence (irrationals toReal)

/-- Read the final coordinate of the first row-zero letter, or zero if there is none. -/
def label : Kannan.Node → ℕ
  | [] => 0
  | d :: x => if d.1 = 0 then d.2.2.2 else label x

/-- The rational assigned to a node. -/
def rational (x : X) : RationalSequence := toReal.symm (Kannan.reindex ℕ ℚ (label x) : ℝ)

/-- Each node projects to an isolated point. -/
theorem rational_not_irrational (x : X) : ¬Irrational (toReal (rational x)) :=
  Rat.not_irrational _

/-- Every set of labels gives an open union of fibers. -/
theorem isOpen_preimage_rational (V : Set RationalSequence) : IsOpen (rational ⁻¹' V) := by
  apply RigidTreeLayer.isOpen_iff_treeOpen.mpr
  intro x hx
  filter_upwards [Kannan.late 0 x 0] with d hd
  have he : label (d :: x) = label x := by simp [label, hd.ne']
  change toReal.symm (Kannan.reindex ℕ ℚ (label (d :: x)) : ℝ) ∈ V
  rwa [he]

/-- Nodes of the tree and one further point over each irrational. -/
inductive Space
  /-- A point of the dense open tree. -/
  | tree (x : X)
  /-- A point over an irrational. -/
  | point (a : irrationals)

open Space

/-- Projection onto the rational sequence space. -/
def proj : Space → RationalSequence
  | tree x => rational x
  | point a => a.val

/-- Each rational has a one-letter preimage. -/
theorem surjective_proj : Function.Surjective proj := by
  intro y
  by_cases hy : Irrational (toReal y)
  · exact ⟨point ⟨y, hy⟩, rfl⟩
  obtain ⟨q, hq⟩ := not_not.mp hy
  obtain ⟨n, rfl⟩ := (Kannan.reindex ℕ ℚ).surjective q
  exact ⟨tree [(0, 0, (∅, ∅), n)], hq⟩

/-- Irrational fibers are singletons. -/
theorem eq_point_of_proj_eq {z : Space} {a : irrationals} (h : proj z = a.val) :
    z = point a := by
  cases z with
  | tree x =>
    change rational x = a.val at h
    exact (rational_not_irrational x (h.symm ▸ a.property)).elim
  | point b => exact congrArg point (Subtype.ext h)

/-- Openness on the tree together with full inverse images of neighborhoods at irrationals. -/
instance : TopologicalSpace Space where
  IsOpen U := IsOpen (tree ⁻¹' U) ∧
    ∀ a, point a ∈ U → ∃ V : Set RationalSequence, IsOpen V ∧ a.val ∈ V ∧ proj ⁻¹' V ⊆ U
  isOpen_univ := ⟨isOpen_univ, fun a _ ↦ ⟨univ, isOpen_univ, trivial, subset_univ _⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨hU.1.inter hV.1, fun a ha ↦ ?_⟩
    obtain ⟨B, hb, hab, hbu⟩ := hU.2 a ha.1
    obtain ⟨C, hc, hac, hcv⟩ := hV.2 a ha.2
    exact ⟨B ∩ C, hb.inter hc, ⟨hab, hac⟩, inter_subset_inter hbu hcv⟩
  isOpen_sUnion S hS := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hS U hu).1
    · rintro a ⟨U, hu, ha⟩
      obtain ⟨V, hv, hav, hsub⟩ := (hS U hu).2 a ha
      exact ⟨V, hv, hav, hsub.trans (subset_sUnion_of_mem hu)⟩

/-- The defining criterion for openness. -/
theorem isOpen_iff {U : Set Space} : IsOpen U ↔ IsOpen (tree ⁻¹' U) ∧
    ∀ a, point a ∈ U → ∃ V : Set RationalSequence, IsOpen V ∧ a.val ∈ V ∧ proj ⁻¹' V ⊆ U :=
  Iff.rfl

/-- The original tree embeds as an open subspace. -/
theorem openEmbedding_tree : IsOpenEmbedding tree := by
  apply IsOpenEmbedding.of_continuous_injective_isOpenMap
  · exact continuous_def.mpr fun _ h ↦ (isOpen_iff.mp h).1
  · exact fun _ _ h ↦ tree.inj h
  · intro U hu
    apply isOpen_iff.mpr
    rw [preimage_image_eq _ (show Function.Injective tree from fun _ _ h ↦ tree.inj h)]
    exact ⟨hu, by simp⟩

/-- The projection is continuous. -/
theorem continuous_proj : Continuous proj := by
  apply continuous_def.mpr
  intro V hv
  exact isOpen_iff.mpr ⟨isOpen_preimage_rational V, fun a ha ↦ ⟨V, hv, ha, Subset.rfl⟩⟩

/-- Points are closed, using the tree on rational fibers and the projection elsewhere. -/
instance t1Space : T1Space Space := by
  constructor
  intro z
  apply isOpen_compl_iff.mp
  apply isOpen_iff.mpr
  constructor
  · cases z with
    | tree x =>
      rw [preimage_compl, show tree ⁻¹' {tree x} = {x} by ext; simp]
      exact isClosed_singleton.isOpen_compl
    | point a =>
      rw [preimage_compl, show tree ⁻¹' {point a} = ∅ by ext; simp]
      exact isClosed_empty.isOpen_compl
  · intro a ha
    exact ⟨{proj z}ᶜ, isClosed_singleton.isOpen_compl,
      fun h ↦ ha (eq_point_of_proj_eq (Eq.symm h)).symm, fun y hy e ↦ hy (congrArg proj e)⟩

/-- Clopen sets inside a single rational fiber remain clopen in the extension. -/
theorem isClopen_image_tree {C : Set X} (hc : IsClopen C) {x : X}
    (hcx : C ⊆ rational ⁻¹' {rational x}) : IsClopen (tree '' C) := by
  refine ⟨isOpen_compl_iff.mp (isOpen_iff.mpr ⟨?_, ?_⟩), openEmbedding_tree.isOpenMap C hc.isOpen⟩
  · rw [preimage_compl, preimage_image_eq _ openEmbedding_tree.injective]
    exact hc.isClosed.isOpen_compl
  intro a _
  refine ⟨{rational x}ᶜ, isClosed_singleton.isOpen_compl, ?_, ?_⟩
  · intro h
    exact rational_not_irrational x ((show a.val = rational x from h) ▸ a.property)
  · rintro _ hy ⟨z, hz, rfl⟩
    exact hy (hcx hz)

/-- At irrational points pull back a clopen basis. At tree nodes shrink inside the fiber. -/
instance zeroDimensional : ZeroDimensionalSpace Space := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  apply isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ IsClopen.isOpen h)
  intro z U hz hu
  cases z with
  | tree x =>
    obtain ⟨C, hc, hx, hsub⟩ := isTopologicalBasis_isClopen.exists_subset_of_mem_open
      (show x ∈ tree ⁻¹' U ∩ rational ⁻¹' {rational x} from ⟨hz, rfl⟩)
      ((isOpen_iff.mp hu).1.inter (isOpen_preimage_rational _))
    exact ⟨tree '' C, isClopen_image_tree hc (hsub.trans inter_subset_right),
      mem_image_of_mem tree hx, image_subset_iff.mpr (hsub.trans inter_subset_left)⟩
  | point a =>
    obtain ⟨V, hv, ha, hsub⟩ := (isOpen_iff.mp hu).2 a hz
    obtain ⟨n, _, hn⟩ := (RationalSequence.hasBasis_nhds a.val).mem_iff.mp (hv.mem_nhds ha)
    exact ⟨_, (RationalSequence.isClopen_basicNhd a.val n).preimage continuous_proj,
      RationalSequence.mem_basicNhd_self _ _, (preimage_mono hn).trans hsub⟩

/-- Clopen neighborhoods distinguish distinct points. -/
theorem totallySeparated : TotallySeparatedSpace Space := inferInstance

/-- Choose one representative of each fiber. -/
def liftPoint : RationalSequence → Space := Function.surjInv surjective_proj

/-- Projection takes each representative to its index. -/
theorem proj_liftPoint (y : RationalSequence) : proj (liftPoint y) = y :=
  Function.surjInv_eq surjective_proj y

/-- Over an irrational the choice of representative is forced. -/
theorem liftPoint_eq_point (a : irrationals) : liftPoint a.val = point a :=
  eq_point_of_proj_eq (proj_liftPoint a.val)

/-- Every neighborhood of a representative over an irrational contains the lifts
of a neighborhood in the rational sequence space. -/
theorem continuous_liftPoint : Continuous liftPoint := by
  apply continuous_def.mpr
  intro U hu
  rw [isOpen_iff_mem_nhds]
  intro y hy
  by_cases h : Irrational (toReal y)
  · let a : irrationals := ⟨y, h⟩
    have hp : point a ∈ U := liftPoint_eq_point a ▸ (show liftPoint a.val ∈ U from hy)
    obtain ⟨V, hv, ha, hsub⟩ := (isOpen_iff.mp hu).2 a hp
    exact mem_of_superset (hv.mem_nhds ha) fun z hz ↦
      hsub (show proj (liftPoint z) ∈ V by rwa [proj_liftPoint])
  rw [RationalSequence.nhds_of_not_irrational h]
  exact hy

/-- The representatives form a retract, hence a closed copy of the rational sequence space. -/
theorem closedEmbedding_liftPoint : IsClosedEmbedding liftPoint :=
  Function.LeftInverse.isClosedEmbedding proj_liftPoint continuous_proj continuous_liftPoint

/-- A closed subspace already fails normality. -/
theorem not_normal : ¬NormalSpace Space :=
  fun _ ↦ RationalSequence.not_normalSpace closedEmbedding_liftPoint.normalSpace

/-- The rational sequence space is a non-Lindelöf continuous image. -/
theorem not_lindelof : ¬LindelofSpace Space := fun _ ↦
  RationalSequence.not_lindelofSpace (.of_continuous_surjective continuous_proj surjective_proj)

/-- The irrational representatives form an uncountable discrete subspace. -/
theorem not_hereditarilySeparable : ¬HereditarilySeparableSpace Space := by
  intro h
  have : CountableSpread Space := countableSpread_of_hereditarilySeparable
  have : CountableSpread RationalSequence :=
    countableSpread_of_embedding closedEmbedding_liftPoint.isEmbedding
  exact RationalSequence.not_countable_irrationals
    (CountableSpread.out _ RationalSequence.isDiscrete_irrationals)

/-- Each irrational representative is approached by a sequence of tree nodes. -/
theorem point_limit (a : irrationals) :
    ∃ u : ℕ → Space, Tendsto u atTop (𝓝 (point a)) ∧ ∀ n, u n ∈ range tree := by
  refine ⟨liftPoint ∘ RationalSequence.seq a.val, ?_, ?_⟩
  · rw [← liftPoint_eq_point]
    exact (continuous_liftPoint.tendsto a.val).comp (RationalSequence.tendsto_seq a.val)
  · intro n
    have he := proj_liftPoint (RationalSequence.seq a.val n)
    change liftPoint (RationalSequence.seq a.val n) ∈ range tree
    cases h : liftPoint (RationalSequence.seq a.val n) with
    | tree x => exact mem_range_self x
    | point b =>
      rw [h] at he
      change b.val = _ at he
      exact (RationalSequence.not_irrational_seq a.val n (he ▸ b.property)).elim

/-- The tree is dense. -/
theorem denseRange_tree : DenseRange tree := by
  rintro (x | a)
  · exact subset_closure (mem_range_self x)
  obtain ⟨u, hu, hmem⟩ := point_limit a
  exact mem_closure_of_tendsto hu (Eventually.of_forall hmem)

/-- The tree is countable and dense. -/
instance separable : SeparableSpace Space := .of_denseRange tree denseRange_tree

private def readTree : Space → X
  | tree x => x
  | point _ => []

/-- At tree nodes all convergent sequences eventually equal their limit. -/
theorem eventually_eq_tree {u : ℕ → Space} {x : X} (hu : Tendsto u atTop (𝓝 (tree x))) :
    ∀ᶠ n in atTop, u n = tree x := by
  have hc : ContinuousAt readTree (tree x) :=
    openEmbedding_tree.continuousAt_iff.mp (show ContinuousAt (readTree ∘ tree) x from
      continuousAt_id)
  have he :=
    SequentiallyDiscreteSpace.eventually_eq_of_tendsto (readTree ∘ u) x (hc.tendsto.comp hu)
  filter_upwards [he, hu.eventually (openEmbedding_tree.isOpen_range.mem_nhds
      (mem_range_self x))] with n hn hmem
  obtain ⟨y, hy⟩ := hmem
  change readTree (u n) = x at hn
  rw [← hy] at hn ⊢
  exact congrArg tree hn

/-- Homeomorphisms preserve the tree because an irrational point is approached by
a sequence avoiding it. -/
theorem map_tree_mem (h : Space ≃ₜ Space) (x : X) : h (tree x) ∈ range tree := by
  cases he : h (tree x) with
  | tree y => exact mem_range_self y
  | point a =>
    obtain ⟨u, hu, hmem⟩ := point_limit a
    rw [← he] at hu
    have ht := (h.symm.continuous.tendsto _).comp hu
    rw [h.symm_apply_apply] at ht
    obtain ⟨n, hn⟩ := (eventually_eq_tree ht).exists
    obtain ⟨y, hy⟩ := hmem n
    exact absurd (hy.trans ((h.symm_apply_eq.mp hn).trans he)) (by simp)

/-- A homeomorphism fixes the dense tree pointwise, hence is the identity. -/
instance rigid : RigidSpace Space := by
  constructor
  intro h
  choose f hf using map_tree_mem h
  have he : tree ∘ f = h ∘ tree := funext hf
  have hc : Continuous f := openEmbedding_tree.isInducing.continuous_iff.mpr
    (he.symm ▸ h.continuous.comp openEmbedding_tree.continuous)
  have hi : Function.Injective f := by
    intro x y hxy
    exact openEmbedding_tree.injective (h.injective
      ((hf x).symm.trans ((congrArg tree hxy).trans (hf y))))
  have heq : (h : Space → Space) = id :=
    denseRange_tree.equalizer h.continuous continuous_id (funext fun x ↦
      (hf x).symm.trans (congrArg tree (RigidTreeLayer.apply_eq_self hc hi x)))
  exact Homeomorph.ext fun x ↦ congrFun heq x

/-- There is a surjection onto the infinite rational sequence space. -/
instance infinite : Infinite Space := Infinite.of_surjective proj surjective_proj

open Cardinal in
/-- Adding a countable tree to the set of irrationals preserves its cardinality. -/
theorem cardinality : #Space = 𝔠 := by
  let e : Space ≃ X ⊕ irrationals :=
    { toFun := fun z ↦ match z with
      | tree x => .inl x
      | point a => .inr a
      invFun := Sum.elim tree point
      left_inv := by rintro (_ | _) <;> rfl
      right_inv := by rintro (_ | _) <;> rfl }
  rw [mk_congr e, mk_sum, lift_id, lift_id, RationalSequence.cardinal_irrationals]
  exact add_eq_right aleph0_le_continuum (mk_le_aleph0.trans aleph0_le_continuum)

/-- The complement of a singleton tree node is sequentially closed but not closed. -/
theorem not_sequential : ¬SequentialSpace Space := by
  intro h
  let x : X := []
  have hs : IsSeqClosed ({tree x}ᶜ : Set Space) := by
    intro u z hu hz he
    rw [show z = tree x from he] at hz
    obtain ⟨n, hn⟩ := (eventually_eq_tree hz).exists
    exact hu n hn
  have ho := (isOpen_compl_iff.mpr hs.isClosed).preimage openEmbedding_tree.continuous
  rw [compl_compl, show tree ⁻¹' {tree x} = {x} by ext; simp] at ho
  exact RigidTreeLayer.not_isOpen_singleton x ho

/-- The space is not first countable, since first countability implies sequentiality. -/
theorem not_firstCountable : ¬FirstCountableTopology Space :=
  fun _ ↦ not_sequential inferInstance

/-- At an irrational point a sequence of tree nodes has a nontrivial limit. -/
instance hasNontrivialConvergentSequence : HasNontrivialConvergentSequence Space := by
  by_contra h
  have := CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete h
  obtain ⟨a, ha⟩ := (show irrationals.Infinite from fun hf ↦
    RationalSequence.not_countable_irrationals hf.countable).nonempty
  obtain ⟨u, hu, hm⟩ := point_limit ⟨a, ha⟩
  obtain ⟨n, hn⟩ := (SequentiallyDiscreteSpace.eventually_eq_of_tendsto u _ hu).exists
  obtain ⟨x, hx⟩ := hm n
  exact absurd (hx.trans hn) (by simp)

/-- The tree is meagre and its complement is nowhere dense. -/
theorem meagre : IsMeagre (univ : Set Space) := by
  have ht : IsMeagre (range tree) := by
    rw [← image_univ]
    exact openEmbedding_tree.isInducing.isMeagre_image RigidTreeLayer.meagre
  have hc := (isClosed_compl_and_isNowhereDense_compl.mpr
    ⟨openEmbedding_tree.isOpen_range, denseRange_tree⟩).2
  simpa using ht.union hc.isMeagre

/-- The closed copy of the rational sequence space rules out countable paracompactness. -/
theorem not_countablyParacompact : ¬CountablyParacompactSpace Space := fun _ ↦
  RationalSequence.not_countablyParacompactSpace closedEmbedding_liftPoint.countablyParacompactSpace

/-- The space is separable, so metacompactness would imply the Lindelöf property. -/
theorem not_metacompact : ¬MetacompactSpace Space :=
  fun _ ↦ not_lindelof lindelofSpace_of_separableSpace_of_metacompactSpace

/-- The rational sequence space is a continuous image that fails pseudocompactness. -/
theorem not_pseudocompact : ¬PseudocompactSpace Space := fun _ ↦
  RationalSequence.not_pseudocompactSpace (.of_surjective continuous_proj surjective_proj)

end TopologyByExample.RigidRationalSequence

end

end _Consolidated_007

-- Source: TopologyByExample.Spaces.RigidTreeExamples
section _Consolidated_008

/-!
# Rigid spaces with a prescribed closed retract

The power of the discrete natural numbers gives a failure of countable metacompactness,
whereas the Stone–Čech compactification of the natural numbers gives a σ-compact example.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.RigidTreeAttachment

open Space

-- Both base spaces are separable; as global instances they let the attached spaces below
-- carry their topologies outside this file.
attribute [instance] NaturalsContinuumPower.separableSpace StoneCechNaturals.separableSpace

/-- The tree attached to the power of the natural numbers indexed by the unit interval. -/
abbrev Power := Space NaturalsContinuumPower

/-- The tree attached to the Stone–Čech compactification of the natural numbers. -/
abbrev Stone := Space (Ultrafilter ℕ)

namespace Power

/-- Normality would transfer to the closed copy of the original power. -/
theorem not_normal : ¬NormalSpace Power :=
  fun _ ↦ NaturalsContinuumPower.not_normalSpace base_closedEmbedding.normalSpace

/-- Countable metacompactness would likewise transfer. -/
theorem not_countablyMetacompact : ¬CountablyMetacompactSpace Power :=
  fun _ ↦ NaturalsPowerMetacompact.not_countablyMetacompactContinuum
    base_closedEmbedding.countablyMetacompactSpace

/-- The retract admits an unbounded continuous real function. -/
theorem not_pseudocompact : ¬PseudocompactSpace Power := fun _ ↦
  NaturalsContinuumPower.not_pseudocompactSpace
    (.of_surjective continuous_proj fun z ↦ ⟨base z, rfl⟩)

/-- Weak local compactness is inherited by closed subspaces. -/
theorem not_weaklyLocallyCompact : ¬WeaklyLocallyCompactSpace Power := fun _ ↦
  NaturalsContinuumPower.not_weaklyLocallyCompactSpace
    base_closedEmbedding.weaklyLocallyCompactSpace

/-- The base contains a convergent sequence which does not stabilize. -/
theorem not_sequentiallyDiscrete : ¬SequentiallyDiscreteSpace Power := by
  intro h
  apply NaturalsContinuumPower.not_sequentiallyDiscreteSpace
  refine ⟨fun s x hx ↦ ?_⟩
  exact (h.eventually_eq_of_tendsto (base ∘ s) (base x)
    ((continuous_base.tendsto x).comp hx)).mono (fun _ he ↦ base.inj he)

/-- Countable local bases would restrict to countable local bases in the power. -/
theorem not_firstCountable : ¬FirstCountableTopology Power := fun _ ↦
  NaturalsContinuumPower.not_firstCountableTopology
    base_closedEmbedding.isEmbedding.firstCountableTopology

/-- The cardinality exceeds the continuum by the embedded power. -/
theorem continuum_lt : 𝔠 < #Power := by
  have h := Cardinal.mk_le_of_injective
    (base_closedEmbedding (Z := NaturalsContinuumPower)).injective
  rw [NaturalsContinuumPower.cardinality] at h
  exact (cantor _).trans_le h

/-- A coarser metric topology would be separable and have size at most continuum. -/
theorem not_submetrizable : ¬SubmetrizableSpace Power := by
  intro h
  have : SeparableCompression Power := SeparableCompression.of_separable
  exact continuum_lt.not_ge SeparableCompression.cardinality

/-- The closed embedding carries an uncountable discrete subspace into the extension. -/
theorem not_hereditarilySeparable : ¬HereditarilySeparableSpace Power := by
  intro h
  have : CountableSpread Power := countableSpread_of_hereditarilySeparable
  have : CountableSpread NaturalsContinuumPower :=
    countableSpread_of_embedding base_closedEmbedding.isEmbedding
  obtain ⟨D, _, hd, hc⟩ := NaturalsContinuumPower.closedDiscreteContinuum
  exact aleph0_lt_continuum.not_ge (hc.trans (mk_le_aleph0_iff.mpr
    (CountableSpread.out D hd).to_subtype))

end Power

namespace Stone

/-- The base is a closed copy of βℕ. -/
theorem containsBetaNat : ContainsBetaNat Stone :=
  ⟨base, base_closedEmbedding.isEmbedding⟩

/-- A countable tightness bound would restrict to βℕ. -/
theorem not_countablyTight : ¬CountablyTightSpace Stone := by
  have := containsBetaNat
  exact CompactHausdorff.containsBetaNat_not_countablyTight

end Stone

end TopologyByExample.RigidTreeAttachment

end

end _Consolidated_008

-- Source: TopologyByExample.Spaces.RudinBoxHomeomorphisms
section _Consolidated_009

/-!
# Homeomorphisms of Rudin's box-product spaces

Rudin's Dowker space `X` and its realcompactification `Y` are both spaces of coordinate
functions `x` with `x(n) ≤ ω_{n+1}` (indexing from `0`), every coordinate of uncountable
cofinality, topologised by half-open boxes `(a, b]`. Their homeomorphism groups are not
topological groups in the compact-open topology.

Let `x⋆` be the point with `x⋆(0) = ω₁` and `x⋆(n) = ω₂` for `n ≥ 1`. Given a basic
neighbourhood `(a, x⋆]`, put `β = a(1) + ω₁`. The clopen box `U` of points with `z(n) > β`
for `n ≥ 1` and `z ≤ x⋆`, and the clopen box `W` of points `w ≤ x⋆` with `a(1) < w(1) ≤ β` and
`w(n) > β` for `n ≥ 2`, are disjoint. Since `β` is the only ordinal of uncountable cofinality in
`(a(1), β]`, every point of `W` has `w(1) = β`; so shifting the coordinates `n ≥ 1` up by one
and inserting `β` in coordinate `1` maps `U` homeomorphically onto `W`. Swapping `U` and `W`
moves `x⋆` to a point of `(a, x⋆]` different from `x⋆`. Thus `x⋆` is an accumulation point of
its own orbit, and the spaces are `T₁` P-spaces, so their compact sets are finite.

The construction is carried out once for any space of such coordinate functions that contains
every function whose coordinates have uncountable cofinality and are at most `ω₂`
(`RudinBox.Model`), and then applied to both spaces.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

noncomputable section
open Set Topology TopologicalSpace
open scoped Cardinal Ordinal
open TopologyByExample.RudinDowker

namespace TopologyByExample.RudinBox

/-! ### Ordinal bookkeeping -/

/-- The largest value used in each coordinate: `ω₁` in coordinate `0`, `ω₂` elsewhere. -/
def cap (m : ℕ) : Ordinal.{0} := if m = 0 then ω₁ else ω_ 2

/-- The cap of a coordinate lies in that coordinate's range. -/
theorem cap_le_omega (m : ℕ) : cap m ≤ ω_ (m + 1) := by
  rcases m with _ | m
  · simp [cap]
  · simp only [cap, Nat.add_one_ne_zero, ite_false]
    exact Ordinal.omega_le_omega.2 (by norm_cast; omega)

/-- Every cap is at most `ω₂`. -/
theorem cap_le_two (m : ℕ) : cap m ≤ ω_ 2 := by
  unfold cap
  split_ifs
  · exact Ordinal.omega_le_omega.2 (by norm_num)
  · exact le_rfl

/-- The cofinality of `ω₂` is `ℵ₂`. -/
theorem cof_omega_two : (ω_ 2 : Ordinal.{0}).cof = ℵ_ 2 := by
  simpa only [one_add_one_eq_two] using Cardinal.cof_omega_add_one (1 : Ordinal.{0})

/-- Every cap has uncountable cofinality. -/
theorem aleph0_lt_cof_cap (m : ℕ) : ℵ₀ < (cap m).cof := by
  unfold cap
  split_ifs
  · rw [Cardinal.cof_omega_one]
    exact Cardinal.aleph0_lt_aleph_one
  · rw [cof_omega_two]
    exact Cardinal.aleph0_lt_aleph.2 (by norm_num)

/-- A coordinate value clamped to `cap m`. -/
def clamp (m : ℕ) (v : Ordinal.{0}) : Coordinate m :=
  coordinate m (min v (cap m)) ((min_le_right _ _).trans (cap_le_omega m))

/-- The ordinal of a clamped value. -/
@[simp]
theorem ordinal_clamp (m : ℕ) (v : Ordinal.{0}) : ordinal (clamp m v) = min v (cap m) := by
  simp [clamp]

/-- Clamping a value of uncountable cofinality gives a value of uncountable cofinality at
most `ω₂`. -/
theorem clamp_admissible (m : ℕ) {v : Ordinal.{0}} (hv : ℵ₀ < v.cof) :
    ℵ₀ < (ordinal (clamp m v)).cof ∧ ordinal (clamp m v) ≤ ω_ 2 := by
  rw [ordinal_clamp]
  refine ⟨?_, (min_le_right _ _).trans (cap_le_two m)⟩
  rcases min_choice v (cap m) with h | h <;> rw [h]
  · exact hv
  · exact aleph0_lt_cof_cap m

/-- A coordinate value clamped to the coordinate's own range. -/
def toCoord (m : ℕ) (v : Ordinal.{0}) : Coordinate m :=
  coordinate m (min v (ω_ (m + 1))) (min_le_right _ _)

/-- A value below some coordinate is unchanged by `toCoord`. -/
theorem ordinal_toCoord_of_lt {m : ℕ} {v : Ordinal.{0}} {z : Coordinate m}
    (h : v < ordinal z) : ordinal (toCoord m v) = v := by
  simp only [toCoord, ordinal_coordinate]
  exact min_eq_left (h.le.trans (ordinal_le z))

/-- `β` is the only ordinal of uncountable cofinality in `(a, β]` when `β = a + ω₁`. -/
theorem eq_add_omegaOne {a z : Ordinal.{0}} (h₁ : a < z) (h₂ : z ≤ a + ω₁)
    (hc : ℵ₀ < z.cof) : z = a + ω₁ :=
  le_antisymm h₂ (add_omegaOne_le_of_uncountable_cofinality h₁ hc)

/-! ### Coordinate shifts -/

/-- The distinguished point: `ω₁` in coordinate `0` and `ω₂` elsewhere. -/
def star : Ambient := fun m ↦ coordinate m (cap m) (cap_le_omega m)

/-- The ordinal coordinates of the distinguished point are the caps. -/
@[simp]
theorem ordinal_star (m : ℕ) : ordinal (star m) = cap m := by
  simp [star]

/-- Shift the coordinates `n ≥ 1` up by one and insert `β` in coordinate `1`. -/
def shiftIn (β : Ordinal.{0}) (z : Ambient) : Ambient
  | 0 => clamp 0 (ordinal (z 0))
  | 1 => clamp 1 β
  | m + 2 => clamp (m + 2) (ordinal (z (m + 1)))

/-- Drop coordinate `1` and shift the coordinates `n ≥ 2` down by one. -/
def shiftOut (w : Ambient) : Ambient
  | 0 => clamp 0 (ordinal (w 0))
  | n + 1 => clamp (n + 1) (ordinal (w (n + 2)))

/-! ### Spaces of coordinate functions -/

/-- A space of Rudin's coordinate functions with the half-open box topology, containing every
coordinate function whose coordinates have uncountable cofinality and are at most `ω₂`. -/
structure Model (S : Type*) [TopologicalSpace S] where
  /-- The coordinate function of a point. -/
  coord : S → Ambient
  /-- Points are determined by their coordinates. -/
  injective : Function.Injective coord
  /-- Half-open boxes are clopen. -/
  isClopen_box : ∀ l u : Ambient, IsClopen {s | ∀ n, l n < coord s n ∧ coord s n ≤ u n}
  /-- Every open neighbourhood contains a box with the point as its upper bound. -/
  exists_box : ∀ {s : S} {V : Set S}, IsOpen V → s ∈ V → ∃ l : Ambient,
    (∀ n, l n < coord s n) ∧ {t | ∀ n, l n < coord t n ∧ coord t n ≤ coord s n} ⊆ V
  /-- Every coordinate of a point has uncountable cofinality. -/
  uncountable_cof : ∀ s n, ℵ₀ < (ordinal (coord s n)).cof
  /-- Coordinate functions with small coordinates of uncountable cofinality are points. -/
  realize : ∀ a : Ambient, (∀ n, ℵ₀ < (ordinal (a n)).cof ∧ ordinal (a n) ≤ ω_ 2) →
    ∃ s, coord s = a

namespace Model

variable {S : Type*} [TopologicalSpace S] (B : Model S)

/-- The half-open box of a model. -/
def box (l u : Ambient) : Set S := {s | ∀ n, l n < B.coord s n ∧ B.coord s n ≤ u n}

/-- Lift a map of coordinate functions with admissible values to a map of points. -/
def lift (F : Ambient → Ambient)
    (hF : ∀ s n, ℵ₀ < (ordinal (F (B.coord s) n)).cof ∧ ordinal (F (B.coord s) n) ≤ ω_ 2) :
    S → S :=
  fun s ↦ (B.realize _ (hF s)).choose

/-- The coordinates of a lifted point are the image coordinates. -/
theorem coord_lift (F : Ambient → Ambient) (hF) (s : S) :
    B.coord (B.lift F hF s) = F (B.coord s) :=
  (B.realize _ (hF s)).choose_spec

/-- A monotone map of coordinate functions whose lower bounds can be pulled back lifts to a
continuous map. -/
theorem continuous_lift (F : Ambient → Ambient) (hF)
    (hmono : ∀ z w : Ambient, (∀ n, w n ≤ z n) → ∀ n, F w n ≤ F z n)
    (hlow : ∀ s : S, ∀ l : Ambient, (∀ n, l n < F (B.coord s) n) → ∃ l' : Ambient,
      (∀ n, l' n < B.coord s n) ∧
        ∀ w : Ambient, (∀ n, l' n < w n) → (∀ n, w n ≤ B.coord s n) → ∀ n, l n < F w n) :
    Continuous (B.lift F hF) := by
  refine continuous_def.2 fun O hO ↦ isOpen_iff_mem_nhds.2 fun s hs ↦ ?_
  obtain ⟨l, hl, hlO⟩ := B.exists_box hO hs
  rw [B.coord_lift] at hl hlO
  obtain ⟨l', hl', hw⟩ := hlow s l hl
  refine Filter.mem_of_superset ((B.isClopen_box l' (B.coord s)).isOpen.mem_nhds
    fun n ↦ ⟨hl' n, le_rfl⟩) fun t ht ↦ ?_
  apply hlO
  intro n
  rw [B.coord_lift]
  exact ⟨hw _ (fun n ↦ (ht n).1) (fun n ↦ (ht n).2) n,
    hmono _ _ (fun n ↦ (ht n).2) n⟩

/-- `shiftIn` produces admissible coordinate functions. -/
theorem shiftIn_admissible {β : Ordinal.{0}} (hβ : ℵ₀ < β.cof) (s : S) (n : ℕ) :
    ℵ₀ < (ordinal (shiftIn β (B.coord s) n)).cof ∧
      ordinal (shiftIn β (B.coord s) n) ≤ ω_ 2 := by
  rcases n with _ | _ | n
  · exact clamp_admissible 0 (B.uncountable_cof s 0)
  · exact clamp_admissible 1 hβ
  · exact clamp_admissible _ (B.uncountable_cof s _)

/-- `shiftOut` produces admissible coordinate functions. -/
theorem shiftOut_admissible (s : S) (n : ℕ) :
    ℵ₀ < (ordinal (shiftOut (B.coord s) n)).cof ∧
      ordinal (shiftOut (B.coord s) n) ≤ ω_ 2 := by
  rcases n with _ | n
  · exact clamp_admissible 0 (B.uncountable_cof s 0)
  · exact clamp_admissible _ (B.uncountable_cof s _)

/-- Clamping is monotone. -/
theorem clamp_mono (m : ℕ) {a b : Ordinal.{0}} (h : a ≤ b) : clamp m a ≤ clamp m b := by
  rw [← ordinal_le_ordinal, ordinal_clamp, ordinal_clamp]
  exact min_le_min_right _ h

/-- If `l < clamp m z` and `l < w`, then `l < clamp m w`. -/
theorem lt_clamp {m : ℕ} {l : Coordinate m} {z w : Ordinal.{0}}
    (hz : l < clamp m z) (hw : ordinal l < w) : l < clamp m w := by
  rw [← ordinal_lt_ordinal, ordinal_clamp] at hz ⊢
  exact lt_min hw (hz.trans_le (min_le_right _ _))

/-- A strict lower bound of a clamped value is a strict lower bound of the value. -/
theorem lt_of_lt_clamp {m : ℕ} {l : Coordinate m} {z : Ordinal.{0}}
    (hz : l < clamp m z) : ordinal l < z := by
  rw [← ordinal_lt_ordinal, ordinal_clamp] at hz
  exact hz.trans_le (min_le_left _ _)

/-- The lift of `shiftIn` is continuous. -/
theorem continuous_shiftIn {β : Ordinal.{0}} (hβ : ℵ₀ < β.cof) :
    Continuous (B.lift (shiftIn β) (B.shiftIn_admissible hβ)) := by
  refine B.continuous_lift _ _ ?_ ?_
  · intro z w h n
    rcases n with _ | _ | n
    · exact clamp_mono 0 (ordinal_le_ordinal.2 (h 0))
    · exact le_rfl
    · exact clamp_mono _ (ordinal_le_ordinal.2 (h _))
  · intro s l hl
    let l' : Ambient := fun
      | 0 => l 0
      | n + 1 => toCoord (n + 1) (ordinal (l (n + 2)))
    have h0 : ordinal (l 0) < ordinal (B.coord s 0) := lt_of_lt_clamp (hl 0)
    have hs (n : ℕ) : ordinal (l (n + 2)) < ordinal (B.coord s (n + 1)) :=
      lt_of_lt_clamp (hl (n + 2))
    refine ⟨l', ?_, ?_⟩
    · intro n
      rcases n with _ | n
      · exact ordinal_lt_ordinal.1 h0
      · apply ordinal_lt_ordinal.1
        simp only [l', ordinal_toCoord_of_lt (hs n)]
        exact hs n
    · intro w hw _ n
      rcases n with _ | _ | n
      · exact lt_clamp (hl 0) (ordinal_lt_ordinal.2 (hw 0))
      · exact hl 1
      · refine lt_clamp (hl (n + 2)) ?_
        have := ordinal_lt_ordinal.2 (hw (n + 1))
        simpa only [l', ordinal_toCoord_of_lt (hs n)] using this

/-- The lift of `shiftOut` is continuous. -/
theorem continuous_shiftOut : Continuous (B.lift shiftOut B.shiftOut_admissible) := by
  refine B.continuous_lift _ _ ?_ ?_
  · intro z w h n
    rcases n with _ | n
    · exact clamp_mono 0 (ordinal_le_ordinal.2 (h 0))
    · exact clamp_mono _ (ordinal_le_ordinal.2 (h _))
  · intro s l hl
    let l' : Ambient := fun
      | 0 => l 0
      | 1 => zero 1
      | n + 2 => toCoord (n + 2) (ordinal (l (n + 1)))
    have h0 : ordinal (l 0) < ordinal (B.coord s 0) := lt_of_lt_clamp (hl 0)
    have hs (n : ℕ) : ordinal (l (n + 1)) < ordinal (B.coord s (n + 2)) :=
      lt_of_lt_clamp (hl (n + 1))
    refine ⟨l', ?_, ?_⟩
    · intro n
      rcases n with _ | _ | n
      · exact ordinal_lt_ordinal.1 h0
      · apply ordinal_lt_ordinal.1
        simp only [l', zero, ordinal_coordinate]
        exact pos_iff_ne_zero.2 fun h ↦ by
          have := B.uncountable_cof s 1
          rw [h, Ordinal.cof_zero] at this
          exact not_lt_zero this
      · apply ordinal_lt_ordinal.1
        simp only [l', ordinal_toCoord_of_lt (hs n)]
        exact hs n
    · intro w hw _ n
      rcases n with _ | n
      · exact lt_clamp (hl 0) (ordinal_lt_ordinal.2 (hw 0))
      · refine lt_clamp (hl (n + 1)) ?_
        have := ordinal_lt_ordinal.2 (hw (n + 2))
        simpa only [l', ordinal_toCoord_of_lt (hs n)] using this

end Model

/-- A coordinate at most `cap m` is unchanged by clamping. -/
theorem clamp_ordinal {m : ℕ} {v : Coordinate m} (h : ordinal v ≤ cap m) :
    clamp m (ordinal v) = v :=
  ordinal_injective (by simp [h])

/-- Clamped values are at most the distinguished point. -/
theorem clamp_le_star (m : ℕ) (v : Ordinal.{0}) : clamp m v ≤ star m := by
  rw [← ordinal_le_ordinal, ordinal_clamp, ordinal_star]
  exact min_le_right _ _

/-- Clamping a value at most `ω₂` to a coordinate `m ≥ 1` does not change it. -/
theorem ordinal_clamp_succ {m : ℕ} {v : Ordinal.{0}} (h : v ≤ ω_ 2) :
    ordinal (clamp (m + 1) v) = v := by
  simp [cap, h]

/-- Coordinate bounds by the distinguished point, as ordinals. -/
theorem ordinal_le_cap_of_le_star {m : ℕ} {v : Coordinate m} (h : v ≤ star m) :
    ordinal v ≤ cap m := by
  simpa using ordinal_le_ordinal.2 h

namespace Model

variable {S : Type*} [TopologicalSpace S] (B : Model S)

/-- In a model, the distinguished point is an accumulation point of its own orbit under the
homeomorphism group. -/
theorem exists_homeomorph_near (x : S) (hx : B.coord x = star) (V : Set S) (hV : IsOpen V)
    (hxV : x ∈ V) : ∃ y ∈ V, y ≠ x ∧ ∃ e : S ≃ₜ S, e x = y := by
  obtain ⟨a, ha, haV⟩ := B.exists_box hV hxV
  rw [hx] at ha haV
  set β : Ordinal.{0} := ordinal (a 1) + ω₁ with hβdef
  have ha1 : ordinal (a 1) < ω_ 2 := by
    simpa [cap] using ordinal_lt_ordinal.2 (ha 1)
  have hβ2 : β < ω_ 2 :=
    Ordinal.isPrincipal_add_omega 2 ha1 (Ordinal.omega_lt_omega.2 (by norm_num))
  have hβc : ℵ₀ < β.cof := by
    rw [hβdef, Ordinal.cof_add _ (Ordinal.omega_pos 1).ne', Cardinal.cof_omega_one]
    exact Cardinal.aleph0_lt_aleph_one
  have hβ1 : ordinal (clamp 1 β) = β := ordinal_clamp_succ hβ2.le
  have ha1β : ordinal (a 1) < β := lt_add_of_pos_right _ (Ordinal.omega_pos 1)
  let c : Ambient := fun
    | 0 => zero 0
    | n + 1 => clamp (n + 1) β
  let b : Ambient := fun
    | 0 => zero 0
    | 1 => a 1
    | n + 2 => clamp (n + 2) β
  let U := B.box c star
  let W := B.box b (shiftIn β star)
  let f := B.lift (shiftIn β) (B.shiftIn_admissible hβc)
  let g := B.lift shiftOut B.shiftOut_admissible
  have hcf (z : S) : B.coord (f z) = shiftIn β (B.coord z) := B.coord_lift _ _ z
  have hcg (z : S) : B.coord (g z) = shiftOut (B.coord z) := B.coord_lift _ _ z
  have hc (n : ℕ) : ordinal (c (n + 1)) = β := ordinal_clamp_succ hβ2.le
  have hb (n : ℕ) : ordinal (b (n + 2)) = β := ordinal_clamp_succ hβ2.le
  have hpos (z : S) (n : ℕ) : zero n < B.coord z n := by
    rw [← ordinal_lt_ordinal, zero, ordinal_coordinate]
    exact pos_iff_ne_zero.2 fun h ↦ by
      have := B.uncountable_cof z n
      rw [h, Ordinal.cof_zero] at this
      exact not_lt_zero this
  -- Points of `W` have `β` in coordinate `1`.
  have hW1 : ∀ w ∈ W, ordinal (B.coord w 1) = β := by
    intro w hw
    have h₁ := ordinal_lt_ordinal.2 (hw 1).1
    have h₂ := ordinal_le_ordinal.2 (hw 1).2
    simp only [b, shiftIn, hβ1] at h₁ h₂
    exact eq_add_omegaOne h₁ h₂ (B.uncountable_cof w 1)
  have hWle : ∀ w ∈ W, ∀ n, B.coord w n ≤ star n := fun w hw n ↦ by
    have := (hw n).2
    rcases n with _ | _ | n
    · exact this.trans (clamp_le_star _ _)
    · exact this.trans (clamp_le_star _ _)
    · exact this.trans (clamp_le_star _ _)
  have hmapsf : MapsTo f U W := by
    intro z hz n
    rw [hcf]
    rcases n with _ | _ | n
    · refine ⟨?_, clamp_mono 0 (ordinal_le_ordinal.2 (hz 0).2)⟩
      rw [show shiftIn β (B.coord z) 0 = B.coord z 0 from
        clamp_ordinal (ordinal_le_cap_of_le_star (hz 0).2)]
      exact (hz 0).1
    · exact ⟨ordinal_lt_ordinal.1 (by simpa [shiftIn, hβ1] using ha1β), le_rfl⟩
    · refine ⟨?_, clamp_mono _ (ordinal_le_ordinal.2 (hz _).2)⟩
      apply ordinal_lt_ordinal.1
      have h₁ := ordinal_lt_ordinal.2 (hz (n + 1)).1
      rw [hc] at h₁
      simp only [shiftIn, hb, ordinal_clamp_succ ((ordinal_le_cap_of_le_star (hz (n + 1)).2).trans
        (cap_le_two _))]
      exact h₁
  have hmapsg : MapsTo g W U := by
    intro w hw n
    rw [hcg]
    rcases n with _ | n
    · refine ⟨?_, clamp_le_star _ _⟩
      rw [show shiftOut (B.coord w) 0 = B.coord w 0 from
        clamp_ordinal (ordinal_le_cap_of_le_star (hWle w hw 0))]
      exact (hw 0).1
    · refine ⟨?_, clamp_le_star _ _⟩
      apply ordinal_lt_ordinal.1
      have h₁ := ordinal_lt_ordinal.2 (hw (n + 2)).1
      rw [hb] at h₁
      simp only [shiftOut, hc, ordinal_clamp_succ ((ordinal_le_cap_of_le_star
        (hWle w hw (n + 2))).trans (cap_le_two _))]
      exact h₁
  have hgf : ∀ z ∈ U, g (f z) = z := by
    intro z hz
    apply B.injective
    rw [hcg, hcf]
    funext n
    apply ordinal_injective
    rcases n with _ | n
    · simp only [shiftOut, shiftIn, ordinal_clamp, min_assoc, min_self]
      exact min_eq_left (ordinal_le_cap_of_le_star (hz 0).2)
    · have h := (ordinal_le_cap_of_le_star (hz (n + 1)).2).trans (cap_le_two _)
      simp only [shiftOut, shiftIn, ordinal_clamp_succ h]
  have hfg : ∀ w ∈ W, f (g w) = w := by
    intro w hw
    apply B.injective
    rw [hcf, hcg]
    funext n
    apply ordinal_injective
    rcases n with _ | _ | n
    · simp only [shiftOut, shiftIn, ordinal_clamp, min_assoc, min_self]
      exact min_eq_left (ordinal_le_cap_of_le_star (hWle w hw 0))
    · simp only [shiftIn, hβ1, hW1 w hw]
    · have h := (ordinal_le_cap_of_le_star (hWle w hw (n + 2))).trans (cap_le_two _)
      simp only [shiftOut, shiftIn, ordinal_clamp_succ h]
  have hdisj : Disjoint U W := by
    refine disjoint_left.2 fun z hzU hzW ↦ ?_
    have h₁ := ordinal_lt_ordinal.2 (hzU 1).1
    rw [hc, hW1 z hzW] at h₁
    exact h₁.false
  have hxU : x ∈ U := by
    intro n
    rw [hx]
    refine ⟨?_, le_rfl⟩
    rcases n with _ | n
    · exact hpos x 0 |>.trans_le (by rw [hx])
    · apply ordinal_lt_ordinal.1
      rw [hc, ordinal_star]
      simpa [cap] using hβ2
  obtain ⟨σ, hσ⟩ := HomeoGroups.exists_homeomorph_swap (B.isClopen_box _ _) (B.isClopen_box _ _)
    hdisj (B.continuous_shiftIn hβc).continuousOn B.continuous_shiftOut.continuousOn hmapsf
    hmapsg hgf hfg
  refine ⟨f x, haV fun n ↦ ?_, fun h ↦ ?_, σ, hσ x hxU⟩
  · rw [hcf, hx]
    rcases n with _ | _ | n
    · simpa only [shiftIn, clamp_ordinal (le_of_eq (ordinal_star 0))] using
        ⟨ha 0, le_rfl⟩
    · refine ⟨ordinal_lt_ordinal.1 (by simpa [shiftIn, hβ1] using ha1β), clamp_le_star _ _⟩
    · have hs : clamp (n + 2) (ordinal (star (n + 1))) = star (n + 2) :=
        ordinal_injective (by simp [cap])
      simp only [shiftIn, hs]
      exact ⟨ha (n + 2), le_rfl⟩
  · have h1 := congrArg (fun z : S ↦ ordinal (B.coord z 1)) h
    simp only [hcf, hx, shiftIn, hβ1, ordinal_star] at h1
    exact hβ2.ne (by simpa [cap] using h1)

end Model

/-! ### Rudin's Dowker space and its realcompactification -/

/-- The cofinality of an ordinal at most `ω₂` is below `ℵ₃`. -/
theorem cof_lt_aleph_three {v : Ordinal.{0}} (h : v ≤ ω_ 2) : v.cof < ℵ_ 3 := by
  refine (Ordinal.cof_le_card v).trans_lt ?_
  refine (Ordinal.card_le_card h).trans_lt ?_
  rw [Ordinal.card_omega]
  exact Cardinal.aleph_lt_aleph.2 (by exact_mod_cast (by norm_num : (2 : ℕ) < 3))

/-- Rudin's Dowker space as a model. -/
def dowkerModel : Model RudinDowker.Space where
  coord := RudinDowker.Space.coord
  injective _ _ h := RudinDowker.Space.ext h
  isClopen_box := RudinDowker.isClopen_box
  exists_box hV hx :=
    let ⟨l, hl, hs⟩ := RudinDowker.exists_box_self_subset hV hx
    ⟨l, fun n ↦ (hl n).1, hs⟩
  uncountable_cof := RudinDowker.uncountable_cofinality
  realize a ha := ⟨⟨a, 3, fun n ↦ ⟨(ha n).1, cof_lt_aleph_three (ha n).2⟩⟩, rfl⟩

/-- Rudin's realcompactification as a model. -/
def realcompactificationModel : Model RudinRealcompactification.Space where
  coord := RudinRealcompactification.Space.coord
  injective _ _ h := RudinRealcompactification.Space.ext h
  isClopen_box := RudinRealcompactification.isClopen_box
  exists_box hV hx :=
    let ⟨l, hl, hs⟩ := RudinRealcompactification.exists_box_self_subset hV hx
    ⟨l, fun n ↦ (hl n).1, hs⟩
  uncountable_cof := RudinRealcompactification.Space.cofinalities
  realize a ha := ⟨⟨a, fun n ↦ (ha n).1⟩, rfl⟩

end TopologyByExample.RudinBox

namespace TopologyByExample.RudinDowker

open RudinBox

/-- The point of Rudin's Dowker space with `ω₁` in coordinate `0` and `ω₂` elsewhere. -/
def starPoint : Space :=
  ⟨star, 3, fun n ↦ ⟨by simpa using aleph0_lt_cof_cap n,
    cof_lt_aleph_three (by simpa using cap_le_two n)⟩⟩

/-- Compact subsets are finite, since the space is a `T₁` P-space. -/
instance : AnticompactSpace Space := anticompactSpace_of_pSpace_of_t1Space

/-- The homeomorphism group of Rudin's Dowker space is not a topological group in the
compact-open topology. -/
theorem not_compactOpenHomeoGroup : ¬ CompactOpenHomeoGroup Space :=
  HomeoGroups.not_compactOpenHomeoGroup_of_anticompact_accPt_orbit starPoint
    (dowkerModel.exists_homeomorph_near starPoint rfl)

end TopologyByExample.RudinDowker

namespace TopologyByExample.RudinRealcompactification

open RudinBox

/-- The point of Rudin's realcompactification with `ω₁` in coordinate `0` and `ω₂` elsewhere. -/
def starPoint : Space :=
  ⟨star, fun n ↦ by simpa using aleph0_lt_cof_cap n⟩

/-- Compact subsets are finite, since the space is a `T₁` P-space. -/
instance : AnticompactSpace Space := anticompactSpace_of_pSpace_of_t1Space

/-- The homeomorphism group of Rudin's realcompactification is not a topological group in the
compact-open topology. -/
theorem not_compactOpenHomeoGroup : ¬ CompactOpenHomeoGroup Space :=
  HomeoGroups.not_compactOpenHomeoGroup_of_anticompact_accPt_orbit starPoint
    (realcompactificationModel.exists_homeomorph_near starPoint rfl)

end TopologyByExample.RudinRealcompactification

end
end

end _Consolidated_009

-- Source: TopologyByExample.Spaces.SeqCompactCorkscrewHomeomorphisms
section _Consolidated_010

/-!
# The sequentially compact Tychonoff corkscrew

The isolated points are dense and approach the upper ideal end along a sequence. Every
neighbourhood of that end contains a whole closed noncompact deleted square.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6009

open Set Topology Filter TopologicalSpace RegularNotCompletelyRegular.SquareCorkscrew
open scoped _root_.OnePoint

theorem scatteredSpace : ScatteredSpace Corkscrew := by
  have : ScatteredSpace OmegaOne := OmegaOne.scatteredSpace
  have : ScatteredSpace Plank := ScatteredSpace.of_injective Subtype.val_injective
    continuous_subtypeVal
  exact gluing.scatteredSpace

private theorem plank_not_compact : ¬ IsCompact (univ : Set Plank) := by
  intro h
  have hc := (h.image continuous_subtypeVal).isClosed
  let f : OnePoint OmegaOne → OnePoint OmegaOne × OnePoint OmegaOne := fun a ↦ (a, ∞)
  have hf : Continuous f := continuous_id.prodMk continuous_const
  have hs : range ((↑) : OmegaOne → OnePoint OmegaOne) ⊆
      f ⁻¹' (Subtype.val '' (univ : Set Plank)) := by
    rintro _ ⟨a, rfl⟩
    exact ⟨Plank.top a, trivial, rfl⟩
  obtain ⟨z, _, hz⟩ := closure_minimal hs (hc.preimage hf)
    (OnePoint.denseRange_coe (∞ : OnePoint OmegaOne))
  exact z.property hz

private theorem pos_no_compact : ¬∃ K : Set Corkscrew, IsCompact K ∧ K ∈ 𝓝 .pos := by
  rintro ⟨K, hk, hm⟩
  obtain ⟨U, hs, ho, hu⟩ := mem_nhds_iff.mp hm
  obtain ⟨N, hN⟩ := (gluing.isOpen_iff.mp ho).2.2 hu
  have hpre : gluing.chart N ⁻¹' K = univ := eq_univ_of_forall fun y ↦ hs (hN N le_rfl y)
  exact plank_not_compact (hpre ▸ (gluing.closedEmbedding_chart N).isCompact_preimage hk)

private theorem isolated (n : ℤ) :
    IsOpen ({gluing.chart n (Plank.pt ⊥ ⊥)} : Set Corkscrew) := by
  have ho : IsOpen ({((⊥ : OmegaOne) : OnePoint OmegaOne)} : Set (OnePoint OmegaOne)) := by
    simpa using OnePoint.isOpen_image_coe.mpr (OmegaOne.isOpen_Iic ⊥)
  have hp : IsOpen ({Plank.pt ⊥ ⊥} : Set Plank) := by
    have he : ({Plank.pt ⊥ ⊥} : Set Plank) = Subtype.val ⁻¹'
        ({((⊥ : OmegaOne) : OnePoint OmegaOne)} ×ˢ {((⊥ : OmegaOne) : OnePoint OmegaOne)}) :=
      Set.ext fun _ ↦ ⟨fun h ↦ (show _ = Plank.pt ⊥ ⊥ from h) ▸ ⟨rfl, rfl⟩,
        fun h ↦ Subtype.ext (Prod.ext h.1 h.2)⟩
    rw [he]
    exact (ho.prod ho).preimage continuous_subtypeVal
  rw [← image_singleton (f := gluing.chart n) (a := Plank.pt ⊥ ⊥)]
  exact gluing.isOpen_chart_image hp
    (disjoint_singleton_left.mpr (OnePoint.coe_ne_infty _))
    (disjoint_singleton_left.mpr (OnePoint.coe_ne_infty _)) n

/-- The compact-open topology does not make the homeomorphisms a topological group. -/
theorem not_compactOpenHomeoGroup :
    ¬ CompactOpenHomeoGroup Corkscrew := by
  have := scatteredSpace
  refine HomeoGroups.not_compactOpenHomeoGroup_of_isolated_limit ?_ .pos pos_no_compact ?_
  · rw [dense_iff_inter_open]
    intro U hU ne
    obtain ⟨x, hx, W, hw, hs⟩ := ScatteredSpace.exists_isolated ne
    refine ⟨x, hx, ?_⟩
    change IsOpen ({x} : Set Corkscrew)
    apply isOpen_iff_mem_nhds.mpr
    rintro y (rfl : y = x)
    exact mem_of_superset (inter_mem hw (hU.mem_nhds hx)) hs
  · intro U ho hu
    obtain ⟨N, hN⟩ := (gluing.isOpen_iff.mp ho).2.2 hu
    refine ⟨fun n ↦ gluing.chart ((n : ℤ) + N) (Plank.pt ⊥ ⊥),
      fun n ↦ ⟨hN _ (by omega) _, isolated _⟩, ?_⟩
    apply (gluing.tendsto_pos fun _ ↦ Plank.pt ⊥ ⊥).comp
      (f := fun n : ℕ ↦ (n : ℤ) + N)
    refine tendsto_atTop.mpr fun b ↦ eventually_atTop.mpr ⟨(b - N).toNat, ?_⟩
    exact fun i hi ↦ by omega

end TopologyByExample.OpenProblems.Solutions.TbeOp6009

end

end _Consolidated_010

-- Source: TopologyByExample.Spaces.ShadowedRigid
section _Consolidated_011

/-!
# A space with a cofinite shadow copy

Let `Y` be a rigid, Hausdorff, locally arc connected space without isolated points and of
cardinality at least the continuum. Add to `Y` a shadow copy: a set is open when its trace on `Y`
is open, its trace on the shadows is empty or cofinite, and it contains `y` whenever it contains
the shadow of `y`.

The points of `Y` are separated by open sets from some other point, while a shadow is separated
from no point; so a homeomorphism preserves `Y`, restricts to a homeomorphism of `Y`, hence is the
identity on `Y`, and then fixes each shadow, the only shadow in the closure of its point. The tails
of the shadows of a sequence of distinct points, together with those points, are compact saturated
sets with empty intersection, so the space is not well-filtered. Near a point of `Y` the space is
`Y`; an open set containing a shadow is arc connected: a point of `Y` leaves its path component
towards a shadow along an arc of `Y` whose endpoint is replaced by that shadow, and shadows are
joined through the cofinite shadow set, along which every injective path is continuous.

The rigid square gives the example.

The declarations are in the namespace `TopologyByExample.ShadowedRigid`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Function Cardinal
open scoped unitInterval

namespace TopologyByExample.ShadowedRigid

/-- The points of `Y` together with a shadow copy of them. -/
inductive Pt (Y : Type)
  | base (y : Y)
  | shadow (y : Y)

namespace Pt

variable {Y : Type} [TopologicalSpace Y]

/-- Open sets: open trace on `Y`, empty or cofinite trace on the shadows, and closed under
passing from a shadow to its point. -/
def IsOpenSet (U : Set (Pt Y)) : Prop :=
  IsOpen (base ⁻¹' U) ∧ ((shadow ⁻¹' U).Nonempty → (shadow ⁻¹' U)ᶜ.Finite) ∧
    ∀ y, shadow y ∈ U → base y ∈ U

/-- The topology of the shadowed space. -/
instance : TopologicalSpace (Pt Y) where
  IsOpen := IsOpenSet
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ by simp, fun _ _ ↦ mem_univ _⟩
  isOpen_inter s t hs ht := by
    have hs' : IsOpenSet s := hs
    have ht' : IsOpenSet t := ht
    refine ⟨hs'.1.inter ht'.1, fun hne ↦ ?_, fun y hy ↦ ⟨hs'.2.2 y hy.1, ht'.2.2 y hy.2⟩⟩
    obtain ⟨y₀, hy₀⟩ := hne
    have h1 := hs'.2.1 ⟨y₀, hy₀.1⟩
    have h2 := ht'.2.1 ⟨y₀, hy₀.2⟩
    refine (h1.union h2).subset fun y hy ↦ ?_
    by_contra h
    simp only [mem_union, mem_compl_iff, not_or, not_not, mem_preimage] at h
    exact hy ⟨h.1, h.2⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun s hs ↦ (hS s hs).1
    · rintro ⟨y, s, hsS, hys⟩
      exact ((hS s hsS).2.1 ⟨y, hys⟩).subset fun z hz hzs ↦ hz ⟨s, hsS, hzs⟩
    · rintro y ⟨s, hsS, hys⟩
      exact ⟨s, hsS, (hS s hsS).2.2 y hys⟩

/-- Openness in the shadowed space. -/
theorem isOpenIff {U : Set (Pt Y)} : IsOpen U ↔ IsOpenSet U := Iff.rfl

omit [TopologicalSpace Y] in
/-- The inclusion of `Y` is injective. -/
theorem baseInjective : Injective (base : Y → Pt Y) := fun _ _ h ↦ Pt.base.inj h

omit [TopologicalSpace Y] in
/-- The shadow map is injective. -/
theorem shadowInjective : Injective (shadow : Y → Pt Y) := fun _ _ h ↦ Pt.shadow.inj h

/-- The inclusion of `Y` is continuous. -/
theorem continuousBase : Continuous (base : Y → Pt Y) := continuous_def.2 fun _ hU ↦ hU.1

/-- The inclusion of `Y` is open. -/
theorem isOpenImageBase {V : Set Y} (hV : IsOpen V) : IsOpen (base '' V : Set (Pt Y)) := by
  refine ⟨by rwa [preimage_image_eq _ baseInjective], ?_, ?_⟩
  · rintro ⟨y, z, -, h⟩
    cases h
  · rintro y ⟨z, -, h⟩
    cases h

/-- The complement of a point of `Y` and its shadow is open. -/
theorem isOpenAway [T1Space Y] (y : Y) :
    IsOpen ({p | p ≠ base y ∧ p ≠ shadow y} : Set (Pt Y)) := by
  refine ⟨?_, fun _ ↦ ?_, fun z hz ↦ ⟨?_, ?_⟩⟩
  · have : (base ⁻¹' {p : Pt Y | p ≠ base y ∧ p ≠ shadow y}) = {y}ᶜ := by
      ext z
      simp
    rw [this]
    exact isOpen_compl_singleton
  · refine (finite_singleton y).subset fun z hz ↦ ?_
    simp only [mem_compl_iff, mem_preimage, mem_ofPred_eq, ne_eq, reduceCtorEq,
      not_false_eq_true, Pt.shadow.injEq, true_and, not_not] at hz
    exact hz
  · simp only [ne_eq, Pt.base.injEq]
    intro h
    subst h
    exact hz.2 rfl
  · simp

/-- The complement of a shadow is open. -/
theorem isOpenNotShadow (y : Y) : IsOpen ({p | p ≠ shadow y} : Set (Pt Y)) := by
  refine ⟨?_, fun _ ↦ ?_, fun z _ ↦ by simp⟩
  · have : (base ⁻¹' {p : Pt Y | p ≠ shadow y}) = Set.univ := by
      ext z
      simp
    rw [this]
    exact isOpen_univ
  · refine (finite_singleton y).subset fun z hz ↦ ?_
    simpa using hz

/-- The points of the closure of a point. -/
theorem memClosureSingleton [T1Space Y] {x q : Pt Y} (h : x ∈ closure ({q} : Set (Pt Y))) :
    x = q ∨ ∃ y, q = base y ∧ x = shadow y := by
  cases q with
  | shadow w =>
    left
    by_contra hne
    obtain ⟨z, hz, hzq⟩ := mem_closure_iff.1 h _ (isOpenNotShadow w) hne
    exact hz hzq
  | base w =>
    by_contra hne
    push Not at hne
    have hx : x ∈ {p : Pt Y | p ≠ base w ∧ p ≠ shadow w} := ⟨hne.1, hne.2 w rfl⟩
    obtain ⟨z, hz, hzq⟩ := mem_closure_iff.1 h _ (isOpenAway w) hx
    rw [mem_singleton_iff] at hzq
    exact hz.1 hzq

/-- A shadow lies in the closure of its point. -/
theorem shadowMemClosure (y : Y) : shadow y ∈ closure ({base y} : Set (Pt Y)) :=
  mem_closure_iff.2 fun _ hU hy ↦ ⟨base y, hU.2.2 y hy, rfl⟩

/-- A point is separated from some other point. -/
def Sep (p : Pt Y) : Prop :=
  ∃ q, q ≠ p ∧ ∃ U V : Set (Pt Y), IsOpen U ∧ IsOpen V ∧ p ∈ U ∧ q ∈ V ∧ Disjoint U V

/-- A point of a nontrivial Hausdorff `Y` is separated from another point. -/
theorem sepBase [T2Space Y] [Nontrivial Y] (y : Y) : Sep (base y) := by
  obtain ⟨z, hz⟩ := exists_ne y
  obtain ⟨U, V, hU, hV, hyU, hzV, hUV⟩ := t2_separation hz.symm
  exact ⟨base z, fun h ↦ hz (baseInjective h), base '' U, base '' V, isOpenImageBase hU,
    isOpenImageBase hV, mem_image_of_mem _ hyU, mem_image_of_mem _ hzV,
    (disjoint_image_iff baseInjective).2 hUV⟩

/-- A shadow is separated from no point. -/
theorem notSepShadow [Infinite Y] (hinf : ∀ U : Set Y, IsOpen U → U.Nonempty → U.Infinite)
    (y : Y) : ¬ Sep (shadow y) := by
  rintro ⟨q, -, U, V, hU, hV, hpU, hqV, hUV⟩
  have hUf := hU.2.1 ⟨y, hpU⟩
  cases q with
  | shadow z =>
    have hVf := hV.2.1 ⟨z, hqV⟩
    obtain ⟨w, hw⟩ := ((hUf.union hVf).infinite_compl).nonempty
    simp only [mem_compl_iff, mem_union, mem_preimage, not_or, not_not] at hw
    exact disjoint_left.1 hUV hw.1 hw.2
  | base z =>
    obtain ⟨w, hwV, hwU⟩ := ((hinf _ hV.1 ⟨z, hqV⟩).sdiff hUf).nonempty
    simp only [mem_compl_iff, mem_preimage, not_not] at hwU
    exact disjoint_left.1 hUV (hU.2.2 w hwU) hwV

/-- Homeomorphisms preserve separation from some point. -/
theorem sepMap (h : Pt Y ≃ₜ Pt Y) {p : Pt Y} (hp : Sep p) : Sep (h p) := by
  obtain ⟨q, hq, U, V, hU, hV, hpU, hqV, hUV⟩ := hp
  exact ⟨h q, h.injective.ne hq, h '' U, h '' V, h.isOpenMap U hU, h.isOpenMap V hV,
    mem_image_of_mem _ hpU, mem_image_of_mem _ hqV, (disjoint_image_iff h.injective).2 hUV⟩

/-- The underlying point of `Y`. -/
def proj : Pt Y → Y
  | base y => y
  | shadow y => y

section Rigid

variable [T2Space Y] [Infinite Y] (hinf : ∀ U : Set Y, IsOpen U → U.Nonempty → U.Infinite)
include hinf

omit [T2Space Y] in
/-- A point separated from another point lies in `Y`. -/
theorem baseOfSep {p : Pt Y} (hp : Sep p) : p = base (proj p) := by
  cases p with
  | base y => rfl
  | shadow y => exact absurd hp (notSepShadow hinf y)

/-- A homeomorphism maps `Y` into `Y`. -/
theorem mapBase (h : Pt Y ≃ₜ Pt Y) (y : Y) : h (base y) = base (proj (h (base y))) :=
  baseOfSep hinf (sepMap h (sepBase y))

/-- The restriction of a homeomorphism to `Y` is continuous. -/
theorem continuousProj (h : Pt Y ≃ₜ Pt Y) : Continuous fun y : Y ↦ proj (h (base y)) := by
  refine continuous_def.2 fun V hV ↦ ?_
  have : (fun y : Y ↦ proj (h (base y))) ⁻¹' V = base ⁻¹' (h ⁻¹' (base '' V)) := by
    ext y
    simp only [mem_preimage]
    rw [mapBase hinf h y, baseInjective.mem_set_image]
    rfl
  rw [this]
  exact ((isOpenImageBase hV).preimage h.continuous).1

/-- The shadowed space of a rigid space is rigid. -/
theorem rigidSpace [RigidSpace Y] : RigidSpace (Pt Y) := by
  refine ⟨fun h ↦ ?_⟩
  let g : Y ≃ₜ Y :=
    { toFun := fun y ↦ proj (h (base y))
      invFun := fun y ↦ proj (h.symm (base y))
      left_inv := fun y ↦ by
        change proj (h.symm (base (proj (h (base y))))) = y
        rw [← mapBase hinf h y, h.symm_apply_apply]
        rfl
      right_inv := fun y ↦ by
        change proj (h (base (proj (h.symm (base y))))) = y
        rw [← mapBase hinf h.symm y, h.apply_symm_apply]
        rfl
      continuous_toFun := continuousProj hinf h
      continuous_invFun := continuousProj hinf h.symm }
  have hg := RigidSpace.out g
  have hb : ∀ y, h (base y) = base y := fun y ↦ by
    rw [mapBase hinf h y]
    exact congrArg base (congrArg (fun f : Y ≃ₜ Y ↦ f y) hg)
  ext p
  cases p with
  | base y => exact hb y
  | shadow y =>
    have hmem : h (shadow y) ∈ closure ({base y} : Set (Pt Y)) := by
      have := mem_closure_image h.continuous.continuousAt (shadowMemClosure y)
      rwa [image_singleton, hb y] at this
    rcases memClosureSingleton hmem with he | ⟨z, hz, he⟩
    · exfalso
      have hs := sepMap h.symm (he ▸ sepBase y : Sep (h (shadow y)))
      rw [h.symm_apply_apply] at hs
      exact notSepShadow hinf y hs
    · rw [he, (baseInjective hz).symm]
      rfl

end Rigid

section WellFiltered

variable [T1Space Y] [Infinite Y]

/-- The tail of a sequence of distinct points, with their shadows. -/
def tail (e : ℕ ↪ Y) (m : ℕ) : Set (Pt Y) :=
  {p | ∃ n, m ≤ n ∧ (p = base (e n) ∨ p = shadow (e n))}

omit [TopologicalSpace Y] [T1Space Y] [Infinite Y] in
/-- The tails decrease. -/
theorem tailMono (e : ℕ ↪ Y) {a b : ℕ} (hab : a ≤ b) : tail e b ⊆ tail e a := by
  rintro p ⟨n, hn, hp⟩
  exact ⟨n, hab.trans hn, hp⟩

omit [T1Space Y] [Infinite Y] in
/-- Each tail is compact. -/
theorem isCompactTail (e : ℕ ↪ Y) (m : ℕ) : IsCompact (tail e m) := by
  classical
  refine isCompact_of_finite_subcover fun U hU hcover ↦ ?_
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hcover (show shadow (e m) ∈ tail e m from
    ⟨m, le_rfl, Or.inr rfl⟩))
  have hfin : (shadow ⁻¹' U i₀)ᶜ.Finite := (hU i₀).2.1 ⟨_, hi₀⟩
  have hF : (tail e m \ U i₀).Finite := by
    refine ((hfin.image base).union (hfin.image shadow)).subset ?_
    rintro p ⟨⟨n, -, rfl | rfl⟩, hpU⟩
    · exact Or.inl ⟨e n, fun h ↦ hpU ((hU i₀).2.2 _ h), rfl⟩
    · exact Or.inr ⟨e n, hpU, rfl⟩
  obtain ⟨t, ht⟩ := hF.isCompact.elim_finite_subcover U hU (fun p hp ↦ hcover hp.1)
  refine ⟨insert i₀ t, fun p hp ↦ ?_⟩
  by_cases hpU : p ∈ U i₀
  · exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self _ _, hpU⟩
  · obtain ⟨i, hi, hpi⟩ := mem_iUnion₂.1 (ht ⟨hp, hpU⟩)
    exact mem_iUnion₂.2 ⟨i, Finset.mem_insert_of_mem hi, hpi⟩

omit [Infinite Y] in
/-- Each tail is saturated. -/
theorem isSaturatedTail (e : ℕ ↪ Y) (m : ℕ) : IsSaturated (tail e m) := by
  refine isSaturated_iff_forall_specLE.2 fun x hx q hxq ↦ ?_
  rcases memClosureSingleton hxq with rfl | ⟨y, rfl, rfl⟩
  · exact hx
  · obtain ⟨n, hn, h | h⟩ := hx
    · cases h
    · cases h
      exact ⟨n, hn, Or.inl rfl⟩

omit [TopologicalSpace Y] [T1Space Y] [Infinite Y] in
/-- The tails have empty intersection. -/
theorem sInterTail (e : ℕ ↪ Y) : ⋂₀ range (tail e) = ∅ := by
  refine eq_empty_of_forall_notMem fun x hx ↦ ?_
  obtain ⟨n, -, h1⟩ := mem_sInter.1 hx _ (mem_range_self 0)
  obtain ⟨k, hk, h2⟩ := mem_sInter.1 hx _ (mem_range_self (n + 1))
  rcases h1 with rfl | rfl <;> rcases h2 with h | h <;>
    simp only [Pt.base.injEq, Pt.shadow.injEq, reduceCtorEq, e.injective.eq_iff] at h <;> omega

/-- The shadowed space of an infinite `T₁` space is not well-filtered. -/
theorem notWellFilteredSpace : ¬ WellFilteredSpace (Pt Y) := by
  intro hW
  let e := Infinite.natEmbedding Y
  obtain ⟨K, ⟨m, rfl⟩, hK⟩ := hW.exists_subset_of_sInter_subset (range (tail e))
    ⟨_, mem_range_self 0⟩
    (by
      rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩
      exact ⟨tail e (max a b), mem_range_self _, tailMono e (le_max_left a b),
        tailMono e (le_max_right a b)⟩)
    (by
      rintro _ ⟨m, rfl⟩
      exact ⟨isCompactTail e m, isSaturatedTail e m⟩)
    ∅ isOpen_empty (by rw [sInterTail])
  exact hK (show base (e m) ∈ tail e m from ⟨m, le_rfl, Or.inl rfl⟩)

end WellFiltered

section Arcs

/-- Injective paths staying in a set make the set arc connected. -/
theorem arcConnectedSpaceOf {X : Type*} [TopologicalSpace X] (S : Set X)
    (h : ∀ x ∈ S, ∀ y ∈ S, x ≠ y → ∃ p : Path x y, Injective p ∧ ∀ t, p t ∈ S) :
    InjectivelyPathConnectedSpace S := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨p, hp, hpS⟩ := h x x.property y y.property fun h ↦ hxy (Subtype.ext h)
  exact ⟨⟨⟨fun t ↦ ⟨p t, hpS t⟩, p.continuous.subtype_mk _⟩, Subtype.ext p.source,
    Subtype.ext p.target⟩, fun s t hst ↦ hp (congrArg Subtype.val hst)⟩

/-- A property of all values passes to a concatenation. -/
theorem transForall {X : Type*} [TopologicalSpace X] {x y z : X} (p : Path x y) (q : Path y z)
    (Q : X → Prop) (hp : ∀ t, Q (p t)) (hq : ∀ t, Q (q t)) : ∀ t, Q (p.trans q t) := by
  intro t
  rw [Path.trans_apply]
  split_ifs
  · exact hp _
  · exact hq _

/-- Concatenation of injective paths meeting only at the junction is injective. -/
theorem injectiveTrans {X : Type*} [TopologicalSpace X] {x y z : X} (p : Path x y) (q : Path y z)
    (hp : Injective p) (hq : Injective q) (hmeet : ∀ s t, p s = q t → q t = y) :
    Injective (p.trans q) := by
  refine injective_path_trans p q hp hq fun s t h ↦ ?_
  have hy := hmeet s t h
  exact ⟨hp (h.trans (hy.trans p.target.symm)), hq (hy.trans q.source.symm)⟩

/-- Reversal keeps injectivity. -/
theorem injectiveSymm {X : Type*} [TopologicalSpace X] {x y : X} (p : Path x y)
    (hp : Injective p) : Injective p.symm := by
  intro s t h
  simp only [Path.symm_apply] at h
  exact unitInterval.symm_involutive.injective (hp h)

/-- Every injective map into the shadows is a continuous path. -/
theorem continuousShadow {φ : I → Y} (hφ : Injective φ) :
    Continuous fun t ↦ (shadow (φ t) : Pt Y) := by
  refine continuous_def.2 fun O hO ↦ ?_
  by_cases hne : (shadow ⁻¹' O).Nonempty
  · have hfin : (φ ⁻¹' (shadow ⁻¹' O)ᶜ).Finite := (hO.2.1 hne).preimage hφ.injOn
    have hcl : IsClosed (φ ⁻¹' (shadow ⁻¹' O)ᶜ) := hfin.isClosed
    have := hcl.isOpen_compl
    rw [← preimage_compl, compl_compl] at this
    exact this
  · have : (fun t ↦ (shadow (φ t) : Pt Y)) ⁻¹' O = ∅ :=
      eq_empty_of_forall_notMem fun t ht ↦ hne ⟨φ t, ht⟩
    rw [this]
    exact isOpen_empty

omit [TopologicalSpace Y] in
/-- An injective map of the interval into a cofinite set with prescribed distinct endpoints. -/
theorem existsCoreMap (hcard : 𝔠 ≤ #Y) {S : Set Y} (hS : Sᶜ.Finite) {c d : Y} (hc : c ∈ S)
    (hd : d ∈ S) (hcd : c ≠ d) :
    ∃ φ : I → Y, Injective φ ∧ φ 0 = c ∧ φ 1 = d ∧ ∀ t, φ t ∈ S := by
  have : Infinite Y := Cardinal.infinite_iff.2 (aleph0_lt_continuum.le.trans hcard)
  set S' : Set Y := S \ {c, d}
  have hfin : (S'ᶜ).Finite := by
    refine (hS.union (toFinite ({c, d} : Set Y))).subset fun z hz ↦ ?_
    simp only [S', mem_compl_iff, mem_sdiff, not_and, not_not] at hz
    by_cases hzS : z ∈ S
    · exact Or.inr (hz hzS)
    · exact Or.inl hzS
  have hmk : #S' = #Y := by
    have := mk_compl_of_infinite (S'ᶜ) (hfin.lt_aleph0.trans_le (aleph0_le_mk Y))
    rwa [compl_compl] at this
  obtain ⟨j⟩ := (Cardinal.le_def I S').1 (by rw [mk_unitInterval, hmk]; exact hcard)
  classical
  refine ⟨fun t ↦ if t = 0 then c else if t = 1 then d else (j t : Y), ?_, by simp, ?_, ?_⟩
  · have hj : ∀ t, (j t : Y) ≠ c ∧ (j t : Y) ≠ d := fun t ↦ by
      have := (j t).property
      simp only [S', mem_sdiff, mem_insert_iff, mem_singleton_iff, not_or] at this
      exact this.2
    intro s t hst
    simp only at hst
    by_cases hs0 : s = 0
    · by_cases ht0 : t = 0
      · rw [hs0, ht0]
      · by_cases ht1 : t = 1
        · simp only [hs0, ht1, ↓reduceIte, one_ne_zero] at hst
          exact (hcd hst).elim
        · simp only [hs0, ht0, ht1, ↓reduceIte] at hst
          exact ((hj t).1 hst.symm).elim
    · by_cases hs1 : s = 1
      · by_cases ht0 : t = 0
        · simp only [hs1, ht0, ↓reduceIte, one_ne_zero] at hst
          exact (hcd hst.symm).elim
        · by_cases ht1 : t = 1
          · rw [hs1, ht1]
          · simp only [hs1, ht0, ht1, ↓reduceIte, one_ne_zero] at hst
            exact ((hj t).2 hst.symm).elim
      · by_cases ht0 : t = 0
        · simp only [hs0, hs1, ht0, ↓reduceIte] at hst
          exact ((hj s).1 hst).elim
        · by_cases ht1 : t = 1
          · simp only [hs0, hs1, ht1, ↓reduceIte, one_ne_zero] at hst
            exact ((hj s).2 hst).elim
          · simp only [hs0, hs1, ht0, ht1, ↓reduceIte] at hst
            exact j.injective (Subtype.ext hst)
  · simp
  · intro t
    by_cases h0 : t = 0
    · simp [h0, hc]
    · by_cases h1 : t = 1
      · simp [h1, hd]
      · simp only [h0, h1, ↓reduceIte]
        exact (j t).property.1

/-- An arc of `Y` whose endpoint is replaced by its shadow. -/
noncomputable def approach {a w : Y} (α : Path a w) : Path (base a) (shadow w : Pt Y) where
  toFun t := by
    classical
    exact if t = 1 then shadow w else base (α t)
  continuous_toFun := by
    classical
    refine continuous_def.2 fun O hO ↦ ?_
    by_cases hw : shadow w ∈ O
    · have : (fun t ↦ if t = 1 then (shadow w : Pt Y) else base (α t)) ⁻¹' O =
          α ⁻¹' (base ⁻¹' O) := by
        ext t
        by_cases ht : t = 1
        · subst ht
          simp only [mem_preimage, ↓reduceIte, Path.target]
          exact ⟨fun _ ↦ hO.2.2 w hw, fun _ ↦ hw⟩
        · simp [ht]
      rw [this]
      exact hO.1.preimage α.continuous
    · have : (fun t ↦ if t = 1 then (shadow w : Pt Y) else base (α t)) ⁻¹' O =
          α ⁻¹' (base ⁻¹' O) ∩ {1}ᶜ := by
        ext t
        by_cases ht : t = 1
        · subst ht
          simp [hw]
        · simp [ht]
      rw [this]
      exact (hO.1.preimage α.continuous).inter isOpen_compl_singleton
  source' := by simp
  target' := by simp

/-- Values of an approach arc. -/
theorem approachApply {a w : Y} (α : Path a w) (t : I) :
    approach α t = shadow w ∨ approach α t = base (α t) := by
  classical
  change (if t = 1 then shadow w else base (α t)) = shadow w ∨
    (if t = 1 then shadow w else base (α t)) = base (α t)
  by_cases ht : t = 1
  · simp [ht]
  · simp [ht]

/-- An approach arc meets the shadows only at its endpoint. -/
theorem approachShadow {a w z : Y} (α : Path a w) {t : I} (h : approach α t = shadow z) :
    t = 1 ∧ z = w := by
  classical
  change (if t = 1 then shadow w else base (α t)) = shadow z at h
  by_cases ht : t = 1
  · simp only [ht, ↓reduceIte, Pt.shadow.injEq] at h
    exact ⟨ht, h.symm⟩
  · simp [ht] at h

/-- An approach arc along an injective path is injective. -/
theorem approachInjective {a w : Y} (α : Path a w) (hα : Injective α) :
    Injective (approach α) := by
  classical
  intro s t h
  change (if s = 1 then shadow w else base (α s)) = (if t = 1 then shadow w else base (α t)) at h
  by_cases hs : s = 1 <;> by_cases ht : t = 1 <;> simp only [hs, ht, ↓reduceIte, reduceCtorEq,
    Pt.base.injEq] at h
  · rw [hs, ht]
  · exact hα h

end Arcs

section LocallyArc

variable [T2Space Y] [LocallyArcConnectedSpace Y]
  (hinf : ∀ U : Set Y, IsOpen U → U.Nonempty → U.Infinite) (hcard : 𝔠 ≤ #Y)
include hinf hcard

omit hcard in
/-- Inside an open set containing a shadow, a point of `Y` reaches a shadow by an arc. -/
theorem existsApproach {U : Set (Pt Y)} (hU : IsOpen U) {s : Y} (hs : shadow s ∈ U) {a : Y}
    (ha : base a ∈ U) (E : Set Y) (hE : E.Finite) :
    ∃ w, w ∉ E ∧ shadow w ∈ U ∧ ∃ α : Path a w, Injective α ∧
      ∀ t, α t ∈ pathComponentIn (base ⁻¹' U) a := by
  set A : Set Y := base ⁻¹' U
  have haA : a ∈ A := ha
  set P := pathComponentIn A a
  have hPo : IsOpen P := hU.1.pathComponentIn a
  have hPinf := hinf P hPo ⟨a, mem_pathComponentIn_self haA⟩
  have hfin : (shadow ⁻¹' U)ᶜ.Finite := hU.2.1 ⟨s, hs⟩
  obtain ⟨w, hwP, hw⟩ := (hPinf.sdiff ((hfin.union hE).union (finite_singleton a))).nonempty
  simp only [mem_union, mem_compl_iff, mem_preimage, mem_singleton_iff, not_or, not_not] at hw
  obtain ⟨⟨hwU, hwE⟩, hwa⟩ := hw
  have hJ : JoinedIn P a w := (isPathConnected_pathComponentIn haA).joinedIn a
    (mem_pathComponentIn_self haA) w hwP
  obtain ⟨r, hr, hrr⟩ := PathLoopErasure.path_contains_injective hJ.somePath (Ne.symm hwa)
  refine ⟨w, hwE, hwU, r, hr, fun t ↦ ?_⟩
  obtain ⟨u, hu⟩ := hrr ⟨t, rfl⟩
  rw [← hu]
  exact hJ.somePath_mem u

omit [T2Space Y] [LocallyArcConnectedSpace Y] hinf in
/-- An arc in `U` from a point of `Y` to a shadow, continuing an approach arc through shadows. -/
theorem arcFromApproach {U : Set (Pt Y)} (hU : IsOpen U) {a w c : Y} (α : Path a w)
    (hα : Injective α) (hαP : ∀ t, α t ∈ pathComponentIn (base ⁻¹' U) a) (hwU : shadow w ∈ U)
    (hc : shadow c ∈ U) :
    ∃ p : Path (base a) (shadow c : Pt Y), Injective p ∧ ∀ t, p t ∈ U ∧
      ((∃ z, p t = shadow z) ∨ ∃ z ∈ pathComponentIn (base ⁻¹' U) a, p t = base z) := by
  have hγ : ∀ t, approach α t ∈ U ∧ ((∃ z, approach α t = shadow z) ∨
      ∃ z ∈ pathComponentIn (base ⁻¹' U) a, approach α t = base z) := by
    intro t
    rcases approachApply α t with h | h <;> rw [h]
    · exact ⟨hwU, Or.inl ⟨w, rfl⟩⟩
    · exact ⟨(pathComponentIn_subset (hαP t) : α t ∈ base ⁻¹' U), Or.inr ⟨α t, hαP t, rfl⟩⟩
  by_cases hwc : w = c
  · subst hwc
    exact ⟨approach α, approachInjective α hα, hγ⟩
  obtain ⟨φ, hφ, hφ0, hφ1, hφS⟩ := existsCoreMap hcard (hU.2.1 ⟨c, hc⟩) hwU hc hwc
  let q : Path (shadow w : Pt Y) (shadow c) :=
    { toFun := fun t ↦ shadow (φ t)
      continuous_toFun := continuousShadow hφ
      source' := by simp [hφ0]
      target' := by simp [hφ1] }
  have hq : Injective q := fun s t h ↦ hφ (shadowInjective h)
  refine ⟨(approach α).trans q, injectiveTrans _ _ (approachInjective α hα) hq ?_,
    transForall _ _ (fun x ↦ x ∈ U ∧ ((∃ z, x = shadow z) ∨
      ∃ z ∈ pathComponentIn (base ⁻¹' U) a, x = base z)) hγ
      fun t ↦ ⟨hφS t, Or.inl ⟨φ t, rfl⟩⟩⟩
  intro s t h
  change approach α s = shadow (φ t) at h
  obtain ⟨-, hz⟩ := approachShadow α h
  change shadow (φ t) = shadow w
  rw [hz]

/-- An open set containing a shadow is arc connected. -/
theorem arcConnectedOfShadow {U : Set (Pt Y)} (hU : IsOpen U) {s : Y} (hs : shadow s ∈ U) :
    InjectivelyPathConnectedSpace U := by
  have key : ∀ x ∈ U, ∀ y ∈ U, x ≠ y → (∃ c, y = shadow c) →
      ∃ p : Path x y, Injective p ∧ ∀ t, p t ∈ U := by
    rintro x hx y hy hxy ⟨c, rfl⟩
    cases x with
    | base a =>
      obtain ⟨w, -, hwU, α, hα, hαP⟩ := existsApproach hinf hU hy hx ∅ finite_empty
      obtain ⟨p, hp, hpU⟩ := arcFromApproach hcard hU α hα hαP hwU hy
      exact ⟨p, hp, fun t ↦ (hpU t).1⟩
    | shadow b =>
      have hbc : b ≠ c := fun h ↦ hxy (by rw [h])
      obtain ⟨φ, hφ, hφ0, hφ1, hφS⟩ := existsCoreMap hcard (hU.2.1 ⟨c, hy⟩) hx hy hbc
      exact ⟨{ toFun := fun t ↦ shadow (φ t)
               continuous_toFun := continuousShadow hφ
               source' := by simp [hφ0]
               target' := by simp [hφ1] }, fun s t h ↦ hφ (shadowInjective h), hφS⟩
  refine arcConnectedSpaceOf U fun x hx y hy hxy ↦ ?_
  cases y with
  | shadow c => exact key x hx _ hy hxy ⟨c, rfl⟩
  | base b =>
    cases x with
    | shadow c =>
      obtain ⟨p, hp, hpU⟩ := key _ hy _ hx (Ne.symm hxy) ⟨c, rfl⟩
      exact ⟨p.symm, injectiveSymm p hp, fun t ↦ hpU _⟩
    | base a =>
      set A : Set Y := base ⁻¹' U
      by_cases hab : b ∈ pathComponentIn A a
      · have hab' : a ≠ b := fun h ↦ hxy (by rw [h])
        obtain ⟨r, hr, hrr⟩ := PathLoopErasure.path_contains_injective hab.somePath hab'
        refine ⟨r.map continuousBase, baseInjective.comp hr, fun t ↦ ?_⟩
        obtain ⟨u, hu⟩ := hrr ⟨t, rfl⟩
        change base (r t) ∈ U
        rw [← hu]
        exact hab.somePath_mem u
      · obtain ⟨w₁, -, hw₁U, α, hα, hαP⟩ := existsApproach hinf hU hs hx ∅ finite_empty
        obtain ⟨w, -, hwU, β, hβ, hβP⟩ := existsApproach hinf hU hs hy ∅ finite_empty
        have hdisj : ∀ z, z ∈ pathComponentIn A a → z ∉ pathComponentIn A b := by
          intro z hza hzb
          apply hab
          rw [← pathComponentIn_congr hza, pathComponentIn_congr hzb]
          exact mem_pathComponentIn_self (show b ∈ A from hy)
        obtain ⟨p, hp, hpU⟩ := arcFromApproach hcard hU α hα hαP hw₁U hwU
        let p₃ := (approach β).symm
        have hp₃ : Injective p₃ := injectiveSymm _ (approachInjective β hβ)
        have hp₃U : ∀ t, p₃ t ∈ U ∧ (p₃ t = shadow w ∨
            ∃ z ∈ pathComponentIn A b, p₃ t = base z) := by
          intro t
          rcases approachApply β (σ t) with h | h
          · refine ⟨?_, Or.inl ?_⟩
            · change approach β (σ t) ∈ U
              rw [h]
              exact hwU
            · exact h
          · refine ⟨?_, Or.inr ⟨β (σ t), hβP _, h⟩⟩
            change approach β (σ t) ∈ U
            rw [h]
            exact (pathComponentIn_subset (hβP _) : β (σ t) ∈ base ⁻¹' U)
        refine ⟨p.trans p₃, injectiveTrans _ _ hp hp₃ ?_,
          transForall _ _ (· ∈ U) (fun t ↦ (hpU t).1) fun t ↦ (hp₃U t).1⟩
        intro s' t h
        rcases (hp₃U t).2 with h3 | ⟨z, hzb, h3⟩
        · exact h3
        · exfalso
          rw [h3] at h
          rcases (hpU s').2 with ⟨z', h1⟩ | ⟨z', hza, h1⟩
          · rw [h1] at h
            cases h
          · rw [h1] at h
            have hzz := baseInjective h
            subst hzz
            exact hdisj _ hza hzb
/-- The shadowed space is locally arc connected. -/
theorem locallyArcConnectedSpace : LocallyInjectivelyPathConnectedSpace (Pt Y) := by
  refine ⟨fun x U hU hx ↦ ?_⟩
  cases x with
  | base y =>
    obtain ⟨V, hV, hyV, hVU, hVarc⟩ :=
      LocallyInjectivelyPathConnectedSpace.exists_open y (base ⁻¹' U) hU.1 hx
    exact ⟨base '' V, isOpenImageBase hV, mem_image_of_mem _ hyV, image_subset_iff.2 hVU,
      injectivelyPathConnectedSpace_image continuousBase baseInjective V⟩
  | shadow s => exact ⟨U, hU, hx, subset_rfl, arcConnectedOfShadow hinf hcard hU hx⟩

end LocallyArc

end Pt

end TopologyByExample.ShadowedRigid

end

end _Consolidated_011
