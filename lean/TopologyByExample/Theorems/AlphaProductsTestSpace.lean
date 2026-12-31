/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsRecursion
public import TopologyByExample.Theorems.CountableNetworkProducts
public import TopologyByExample.Theorems.LocalCountabilityImplications
public import TopologyByExample.Cardinals.LocalTightness
public import TopologyByExample.Theorems.FrechetSequentialSets
import all TopologyByExample.Spaces.LeafBundle013
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Matrix plans realized with Fréchet–Urysohn countable power

Countable tightness of the power reduces a closure problem to a countable
sequence of candidates. The simultaneous approximation clause handles the
finitely many coordinate tests defining each basic neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.PowerMatrices

open TopologyByExample.Alpha.Matrix

/-- A matrix with a designated corner and a system of tests. -/
def Point (_m : Data) := D

variable (m : Data)

/-- The corner topology determined by the tests. -/
instance : TopologicalSpace (Point m) := grid m.tests
instance : Countable (Point m) := inferInstanceAs (Countable D)
instance : Nonempty (Point m) := ⟨(0, 0)⟩
instance : Nontrivial (Point m) := inferInstanceAs (Nontrivial D)

/-- Deleting one point does not affect the neighbourhood condition. -/
theorem t1 : T1Space (Point m) := by
  refine ⟨fun {x} ↦ isOpen_compl_iff.mp ?_⟩
  intro _ A _
  exact (finite_singleton x).subset fun y hy ↦ not_not.mp hy.2

/-- Precisely the corner is nonisolated. -/
theorem almostDiscrete : AlmostDiscreteSpace (Point m) := by
  refine ⟨(⟨0, 0⟩ : D), fun ho ↦ ?_, fun x hx h ↦ (hx (Eq.symm h)).elim⟩
  have hf := ho rfl _ (m.rows 1)
  exact row_infinite 1 (hf.subset fun z hz ↦ ⟨hz, fun he ↦ one_ne_zero
    ((show z.1 = 1 from hz).symm.trans (congrArg Prod.fst (mem_singleton_iff.mp he)))⟩)

/-- The corner topology is defined by prescribing convergent sets. -/
theorem frechet : FrechetUrysohnSpace (Point m) :=
  frechet_of_converging_sets ((0, 0) : D) (Avoids m.tests) fun _ ↦ Iff.rfl

/-- The positive amalgamation property is realized at the corner. -/
theorem positive : Space m.plan.yes (Point m) := by
  constructor
  intro x s hs hd
  by_cases hx : x = ((0, 0) : D)
  · subst x
    obtain ⟨A, ha, hi, hm, hc⟩ := m.select s ⟨fun n ↦ (hs n).2.1, hd⟩
      fun i ↦ (converges_iff _ _).mp (hs i).2.2
    exact ⟨A, ha, to_countable _, hi, (converges_iff _ _).mpr hm, hc⟩
  have ho : IsOpen {x} := fun hn ↦ (hx (Eq.symm hn)).elim
  have hf := (hs 0).2.2 _ (ho.mem_nhds (mem_singleton x))
  exact ((hs 0).2.1 (hf.of_sdiff (finite_singleton _))).elim

/-- The standard rows exclude the stronger amalgamation property. -/
theorem negative : ¬Space m.plan.no (Point m) := by
  intro h
  have hd : Pairwise (Disjoint on row) :=
    fun _ _ he ↦ disjoint_left.mpr fun z hi hj ↦ he ((show z.1 = _ from hi).symm.trans hj)
  obtain ⟨A, -, -, -, ht, hc⟩ := h.out (0, 0) row
    (fun i ↦ ⟨to_countable _, row_infinite _, (converges_iff _ _).mpr (m.rows i)⟩) (fun _ ↦ hd)
  exact m.plan.block A (m.bound _ ((converges_iff _ _).mp ht)) hc

/-- Specialize the positive property to a named matrix plan. -/
theorem positive_of_plan {p : Plan} (he : m.plan = p) : Space p.yes (Point m) :=
  he ▸ positive m

/-- Specialize the negative property to a named matrix plan. -/
theorem negative_of_plan {p : Plan} (he : m.plan = p) : ¬Space p.no (Point m) :=
  he ▸ negative m

private theorem near_mem (x : Point m) {C : Set D}
    (h : ∀ A, Avoids m.tests A → (A ∩ C).Finite) : {y | Near C x y} ∈ 𝓝 x := by
  have ho : IsOpen {y : Point m | Near C x y} := by
    intro hx A ha
    have he : x = ((0, 0) : D) := hx.elim Eq.symm And.left
    exact (h A ha).subset fun _ hy ↦
      ⟨hy.1, by_contra fun hn ↦ hy.2 (.inr ⟨he, hn⟩)⟩
  exact ho.mem_nhds (.inl rfl)

private theorem feasible {x : ℕ → Point m} {s : ℕ → ℕ → Point m} (hc : x ∈ closure (range s))
    {I : Type} (F : I → Set D) (hf : ∀ j, F j ∈ m.tests) : Possible F x s := by
  intro T
  have ht : ∀ᶠ y in 𝓝 x, ∀ t ∈ T, Near (t.2.elim F (fun a ↦ {a})) (x t.1) (y t.1) := by
    refine (Finset.eventually_all T).mpr ?_
    rintro ⟨i, j | a⟩ _
    · exact (continuous_apply i).continuousAt.preimage_mem_nhds
        (near_mem m (x i) fun _ h ↦ h _ (hf j))
    exact (continuous_apply i).continuousAt.preimage_mem_nhds
      (near_mem m (x i) fun _ _ ↦ (finite_singleton a).inter_of_right _)
  obtain ⟨_, hy, n, rfl⟩ := mem_closure_iff_nhds.mp hc _ ht
  exact ⟨n, hy⟩

private theorem tends {x : ℕ → Point m} {u : ℕ → ℕ → Point m} (hs : Stable x u)
    (ha : ∀ i, Avoids m.tests (range fun n ↦ u n i)) : Tendsto u atTop (𝓝 x) := by
  refine tendsto_pi_nhds.mpr fun i ↦ tendsto_def.mpr fun U hu ↦ ?_
  by_cases hx : x i = ((0, 0) : D)
  · have hf : (range (fun n ↦ u n i) \ U).Finite :=
      (converges_iff _ _).mpr (ha i) _ (hx ▸ hu)
    have ht := hf.eventually_all.mpr (fun y _ ↦ hs i y)
    refine ht.mono fun n hn ↦ by_contra fun hm ↦ ?_
    rcases hn (u n i) ⟨mem_range_self n, hm⟩ with he | he
    · exact hm (show u n i ∈ U from he.symm ▸ mem_of_mem_nhds hu)
    exact he.2 rfl
  exact (hs i (0, 0)).mono fun n hn ↦
    show u n i ∈ U from (hn.resolve_right (fun he ↦ hx he.1)).symm ▸ mem_of_mem_nhds hu

/-- Every closure point in the full countable power is a sequential limit. -/
theorem frechet_power : FrechetUrysohnSpace (ℕ → Point m) := by
  have hn : CountableNetwork (ℕ → Point m) :=
    CountableNetwork.power_iff.mpr CountableNetwork.of_countable
  have hl : LocallyCountableNetwork (ℕ → Point m) := LocallyCountableNetwork.of_global
  have ht : CountablyTightSpace (ℕ → Point m) := Cardinals.tightness_of_locallyCountableNetwork
  constructor
  intro A x hx
  obtain ⟨B, hb, hc, hx⟩ := ht.out A x hx
  have hB : B.Nonempty := by
    by_contra hn
    rw [Set.not_nonempty_iff_eq_empty.mp hn, closure_empty] at hx
    exact hx
  obtain ⟨s, rfl⟩ := hc.exists_eq_range hB
  obtain ⟨φ, hφ, hs⟩ := m.power x s (fun F hf ↦ feasible m hx F hf)
  exact ⟨s ∘ φ, fun _ ↦ hb (mem_range_self _), tends m hφ hs⟩

open Cardinal CardinalCharacteristics in
/-- Every matrix plan is realized with Fréchet–Urysohn countable power
when the tower number equals the continuum. -/
theorem realize (p : Plan) (h : towerNumber = 𝔠) :
    ∃ (X : Type) (_ : TopologicalSpace X), Countable X ∧ T1Space X ∧ AlmostDiscreteSpace X ∧
      Space p.yes X ∧ ¬Space p.no X ∧ FrechetUrysohnSpace (ℕ → X) := by
  let q := model p h
  have he : q.plan = p := model_plan p h
  refine ⟨Point q, inferInstance, inferInstance, t1 q, almostDiscrete q, ?_, ?_, frechet_power q⟩
  · exact he ▸ positive q
  exact he ▸ negative q

end TopologyByExample.Alpha.PowerMatrices
