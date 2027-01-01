/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottLowerBounds
public import TopologyByExample.Theorems.ScottPrincipalIdeals
public import TopologyByExample.Theorems.ScottClosedSubspace
public import TopologyByExample.Theorems.PiBases
import TopologyByExample.Theorems.WFiltered
import TopologyByExample.Theorems.SparseTwin051
import TopologyByExample.Theorems.FirstCountableScottSobriety
import Mathlib.Data.Nat.Pairing

/-!
# Sequences converging to every point in irreducible Scott dcpos

A countable π-base in an irreducible locally compact Scott dcpo
without a greatest point suffices to construct an antichain converging
to every point, with every finite prefix separated by the lower
bounds of a decreasing sequence. First countability precludes this.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter
open TopologyByExample.CoherentScott
open TopologyByExample.FirstCountableWellFilteredSober

namespace TopologyByExample.ScottLowerBounds

variable {X : Type*} [TopologicalSpace X] [FirstCountableTopology X] [DSpace X]

omit [FirstCountableTopology X] in
private theorem bad_pair (h : ¬ SoberSpace X) :
    ∃ A : Set X, IsClosed A ∧ IsIrreducible A ∧
      ∃ a ∈ A, ∃ b ∈ A, ¬ ∃ z ∈ A, SpecLE a z ∧ SpecLE b z := by
  by_contra! hn
  apply h
  refine { toT0Space := DSpace.t0, sober := ?_ }
  intro A hi ha
  obtain ⟨z, hz, hm⟩ := DSpace.exists_lub_and_mem_closure A hi.nonempty (hn A ha hi)
  exact ⟨z, subset_antisymm
    (closure_minimal (singleton_subset_iff.mpr (ha.closure_subset hm)) ha)
    (fun x hx ↦ hz.1 x hx)⟩

/-- We can restrict a failure of sobriety to the closure of a sequence
converging to each of its own terms. -/
theorem bad_closure (h : ¬ SoberSpace X) :
    ∃ c : ℕ → X, IsIrreducible (closure (range c)) ∧
      (∀ x ∈ closure (range c), Tendsto c atTop (𝓝 x)) ∧
      ¬ ∃ z ∈ closure (range c), ∀ x ∈ closure (range c), SpecLE x z := by
  obtain ⟨A, ha, hi, a, h₁, b, h₂, hbad⟩ := bad_pair h
  have : WSpace X := WSpace.of_first
  obtain ⟨c, hc, hca, hcb, ht⟩ := WSpace.simultaneous_limits hi h₁ h₂
  have ev (U : Set X) (ho : IsOpen U) (hn : (closure (range c) ∩ U).Nonempty) :
      ∀ᶠ n in atTop, c n ∈ U := by
    obtain ⟨x, hx, hxu⟩ := hn
    obtain ⟨_, hy, j, rfl⟩ := mem_closure_iff.mp hx U ho hxu
    exact (ht j).eventually (ho.mem_nhds hy)
  have hr (x : X) (hx : Tendsto c atTop (𝓝 x)) : x ∈ closure (range c) :=
    isClosed_closure.mem_of_tendsto hx
      (Eventually.of_forall fun i ↦ subset_closure (mem_range_self i))
  refine ⟨c, ⟨⟨a, hr a hca⟩, ?_⟩, ?_, ?_⟩
  · intro U V hu hv hU hV
    obtain ⟨n, hn⟩ := ((ev U hu hU).and (ev V hv hV)).exists
    exact ⟨c n, subset_closure (mem_range_self _), hn⟩
  · intro x hx
    exact tendsto_nhds.mpr fun U hu hxu ↦ ev U hu ⟨x, hx, hxu⟩
  rintro ⟨z, hz, hle⟩
  exact hbad ⟨z, closure_minimal (range_subset_iff.mpr hc) ha hz,
    hle _ (hr _ hca), hle _ (hr _ hcb)⟩

/-- A closed separable counterexample inherits both the Scott topology
and local compactness, and its entire space is irreducible. -/
theorem separable_counterexample [ScottTopologySpace X] [LocallyCompactSpace X]
    (h : ¬ SoberSpace X) :
    ∃ A : Set X, IsClosed A ∧ IsIrreducible A ∧ SeparableSpace A ∧
      FirstCountableTopology A ∧ LocallyCompactSpace A ∧ DSpace A ∧
      ScottTopologySpace A ∧ (¬ ∃ p : A, ∀ y : A, SpecLE y p) ∧ ¬ SoberSpace A := by
  obtain ⟨c, hi, -, hbad⟩ := bad_closure h
  let A := closure (range c)
  have ha : IsClosed A := isClosed_closure
  let d (i : ℕ) : A := ⟨c i, subset_closure (mem_range_self i)⟩
  have hd : DenseRange d := by
    intro x
    apply closure_subtype.mpr
    rw [← range_comp]
    exact x.property
  refine ⟨A, ha, hi, SeparableSpace.of_denseRange d hd, inferInstance,
    ha.locallyCompactSpace, ScottClosed.dSpace ha, ScottClosed.scottTopologySpace ha, ?_, ?_⟩
  · rintro ⟨p, hp⟩
    exact hbad ⟨p.val, p.property, fun y hy ↦ (hp ⟨y, hy⟩).map continuous_subtypeVal⟩
  intro hs
  have : IrreducibleSpace A := Subtype.irreducibleSpace hi
  obtain ⟨z, hz⟩ := QuasiSober.sober (IrreducibleSpace.isIrreducible_univ A) isClosed_univ
  exact hbad ⟨z.val, z.property, fun x hx ↦
    (specLE_iff_specializes.mpr (hz.specializes (mem_univ (⟨x, hx⟩ : A)))).map
      continuous_subtypeVal⟩

variable [ScottTopologySpace X]

/- A countable family of nonempty opens cofinal in the nonempty opens
of the closure of the sequence. -/
omit [DSpace X] [ScottTopologySpace X] in
private theorem tests (c : ℕ → X) :
    ∃ U : ℕ → Set X, (∀ i, IsOpen (U i)) ∧ (∀ i, (closure (range c) ∩ U i).Nonempty) ∧
      ∀ V, IsOpen V → (closure (range c) ∩ V).Nonempty → ∃ i, U i ⊆ V := by
  obtain ⟨B, ho, hm, -, hb⟩ := exists_open_antitone_basis (X := X)
  let U (i : ℕ × ℕ) := B (c i.1) i.2
  refine ⟨U ∘ Nat.pairEquiv.symm, fun _ ↦ ho _ _, fun i ↦
    ⟨_, subset_closure (mem_range_self _), hm _ _⟩, ?_⟩
  rintro V hv ⟨x, hx, hxv⟩
  obtain ⟨_, hy, j, rfl⟩ := mem_closure_iff.mp hx V hv hxv
  obtain ⟨k, hk⟩ := hb _ _ (hv.mem_nhds hy)
  refine ⟨Nat.pairEquiv (j, k), ?_⟩
  rw [Function.comp_apply, Equiv.symm_apply_apply]
  exact hk

omit [DSpace X] [ScottTopologySpace X] in
/-- Local bases at the points of a countable dense set suffice. -/
theorem separable_pi [SeparableSpace X] [Nonempty X] : CountablePiWeight X := by
  obtain ⟨c, hc⟩ := exists_dense_seq X
  obtain ⟨U, hu, hn, hf⟩ := tests c
  rw [hc.closure_range] at hn hf
  refine ⟨range U, ⟨?_, ?_⟩, countable_range U⟩
  · rintro _ ⟨i, rfl⟩
    exact ⟨hu i, (hn i).right⟩
  · intro V hv hv'
    obtain ⟨i, hi⟩ := hf V hv (by rwa [univ_inter])
    exact ⟨U i, mem_range_self _, hi⟩

omit [FirstCountableTopology X] in
/-- In an irreducible locally compact Scott dcpo without a greatest
element, a countable π-base suffices to obtain the sequence and a
common lower bound with no countable tests on its principal ideal. -/
theorem universal_obstruction_of_piWeight [LocallyCompactSpace X] [IrreducibleSpace X]
    (hpi : CountablePiWeight X) (hbad : ¬ ∃ z : X, ∀ y, SpecLE y z) :
    ∃ (x : X) (p : ℕ → X), ¬ ScottIdeals.CountableTests x ∧
      (∀ i, SpecLE x (p i)) ∧ (∀ y, Tendsto p atTop (𝓝 y)) ∧
      (∀ i j, i < j → ¬ SpecLE (p i) (p j) ∧ ¬ SpecLE (p j) (p i)) ∧
      ∀ n, ∃ a : ℕ → X, (∀ k, SpecLE (a (k + 1)) (a k)) ∧
        (∀ i ≤ n, p i ∈ bounds a) ∧
        ∀ i j, i < j → ∀ z ∈ bounds a, SpecLE (p i) z → ¬ SpecLE (p j) z := by
  have : CoreCompactSpace X := coreCompactSpace_of_locallyCompactSpace
  have hi := IrreducibleSpace.isIrreducible_univ X
  obtain ⟨B, ⟨ho, hr⟩, hc⟩ := hpi.out
  obtain ⟨b, hb, -⟩ := hr univ isOpen_univ hi.nonempty
  obtain ⟨U, rfl⟩ := hc.exists_eq_range ⟨b, hb⟩
  have hu (i) : IsOpen (U i) := (ho _ (mem_range_self i)).1
  have hn (i) : (univ ∩ U i).Nonempty := by
    rw [univ_inter]
    exact (ho _ (mem_range_self i)).2
  have hf (V : Set X) (hv : IsOpen V) (hne : V.Nonempty) : ∃ i, U i ⊆ V := by
    obtain ⟨_, ⟨i, rfl⟩, hs⟩ := hr V hv hne
    exact ⟨i, hs⟩
  have miss : ¬ ∃ z, ∀ i, z ∈ U i := by
    rintro ⟨z, hz⟩
    apply hbad
    refine ⟨z, fun y ↦ specLE_iff_forall_isOpen.mpr ?_⟩
    intro V hv hyv
    obtain ⟨i, hi⟩ := hf V hv ⟨y, hyv⟩
    exact hi (hz i)
  have avoid : ∃ V : Set X, IsOpen V ∧ (univ ∩ V).Nonempty ∧
      ∀ x ∈ univ ∩ V, ¬ ScottIdeals.CountableTests x := by
    by_contra! h
    obtain ⟨z, -, hz⟩ := ScottIdeals.meets_opens isClosed_univ hi h U hu hn
    exact miss ⟨z, hz⟩
  obtain ⟨W, hw', hwne, hW⟩ := avoid
  obtain ⟨S, hs₀, ho, hne, hw, hs⟩ := exists_refinement U hu
    (fun i V hv hv' ↦ hi.isPreirreducible V _ hv (hu i) hv' (hn i)) W hw' hwne
  have he : ¬ ∃ z ∈ (univ : Set X), ∀ i, z ∈ S i := by
    rintro ⟨z, -, hz⟩
    exact miss ⟨z, fun i ↦ hs i (hz _)⟩
  obtain ⟨x, hx, p, hp, hd⟩ := obstruction isClosed_univ S ho hw he Subset.rfl
    (fun _ _ _ _ ↦ mem_univ _) hne
  have hm : Antitone S := antitone_nat_of_succ_le fun i ↦ (hw i).1
  refine ⟨x, p, hW x (hs₀ ▸ hx), fun i ↦ (hp i).2, ?_, ?_, ?_⟩
  · intro y
    refine tendsto_nhds.mpr fun V hv hyv ↦ ?_
    obtain ⟨i, hi⟩ := hf V hv ⟨y, hyv⟩
    exact eventually_atTop.mpr ⟨i + 1, fun j hj ↦ hi (hs i (hm hj (hp j).1.2))⟩
  · intro i j hij
    obtain ⟨a, -, -, hl, hb⟩ := hd j
    exact ⟨fun h ↦ hb i j hij _ (hl j le_rfl) h (specLE_refl _),
      fun h ↦ hb i j hij _ (hl i hij.le) (specLE_refl _) h⟩
  intro n
  obtain ⟨a, -, hdec, hl, hb⟩ := hd n
  exact ⟨a, hdec, hl, hb⟩

/-- The form used after passing to a separable closed subspace. -/
theorem universal_obstruction [LocallyCompactSpace X] [SeparableSpace X]
    [IrreducibleSpace X] (hbad : ¬ ∃ z : X, ∀ y, SpecLE y z) :
    ∃ (x : X) (p : ℕ → X), ¬ ScottIdeals.CountableTests x ∧
      (∀ i, SpecLE x (p i)) ∧ (∀ y, Tendsto p atTop (𝓝 y)) ∧
      (∀ i j, i < j → ¬ SpecLE (p i) (p j) ∧ ¬ SpecLE (p j) (p i)) ∧
      ∀ n, ∃ a : ℕ → X, (∀ k, SpecLE (a (k + 1)) (a k)) ∧
        (∀ i ≤ n, p i ∈ bounds a) ∧
        ∀ i j, i < j → ∀ z ∈ bounds a, SpecLE (p i) z → ¬ SpecLE (p j) z :=
  universal_obstruction_of_piWeight separable_pi hbad

end TopologyByExample.ScottLowerBounds

namespace TopologyByExample.ScottSequences

open ScottLowerBounds

/-- A countable π-base suffices for the construction once the space
is irreducible and has no greatest point. -/
theorem configuration_of_piWeight {X : Type*} [TopologicalSpace X] [DSpace X]
    [ScottTopologySpace X] [LocallyCompactSpace X] [IrreducibleSpace X]
    (hpi : CountablePiWeight X) (htop : ¬ ∃ z : X, ∀ y, SpecLE y z) :
    Configuration X := by
  obtain ⟨x, p, hx, hp, hlim, hanti, hab⟩ := universal_obstruction_of_piWeight hpi htop
  refine ⟨x, p, hx, hp, hlim, fun z _ ↦ finite_below hlim (fun h ↦ htop ⟨z, h⟩), hanti, ?_⟩
  intro F hF
  obtain ⟨n, hn⟩ := hF.bddAbove
  obtain ⟨a, ha, hb, hsep⟩ := hab n
  exact ⟨a, ha, fun i hi ↦ hb i (hn hi), hsep⟩

/-- Universal convergence supplies an upper bound for every term,
contradicting the finiteness condition in the configuration. -/
theorem not_configuration {X : Type*} [TopologicalSpace X] [DSpace X] [ScottTopologySpace X]
    [FirstCountableTopology X] [LocallyCompactSpace X] : ¬ Configuration X := by
  rintro ⟨_, p, _, _, hlim, hfin, _⟩
  obtain ⟨z, hz⟩ := FirstCountableScott.greatest_of_universal hlim
  exact infinite_univ ((hfin z (notMem_empty _)).subset fun i _ ↦ hz (p i))

end TopologyByExample.ScottSequences
