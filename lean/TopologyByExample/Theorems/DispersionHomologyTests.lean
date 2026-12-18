/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DispersionHomotopyTests
public import TopologyByExample.Theorems.CompactCircleSemilocal
import all TopologyByExample.Theorems.CompactCircleLocal
import all TopologyByExample.Theorems.DendriteDetection
import all TopologyByExample.Theorems.DendriteRecognition
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# Homology tests for countable dispersion and unique sequential limits

An injective circle map need not be an embedding. Lift each finite family
of injective circle maps and a bounding chain for any proposed relation among
their classes to a common compact Hausdorff space. There the circles embed,
so degree-one tests supported near their marked points detect dependence.
A single circle prevents vanishing of first homology. A sequence of circles
in which each circle has a point missed by every later circle prevents finite
generation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Function Set Topology TopologicalSpace

namespace TopologyByExample.DispersionCompact

open PolishSpaces

universe u

variable {X : Type u} [TopologicalSpace X] [UniqueSequentialLimitsSpace X]
  [HasCountableDispersionSet X]

private theorem independent {ι : Type} [Finite ι] [LinearOrder ι]
    (R : Type) [CommRing R] (e : ι → C(Circle, X)) (z : ι → Circle)
    (he : ∀ i, Injective (e i)) (hd : ∀ i j, i < j → e i (z i) ∉ range (e j)) :
    LinearIndependent R (fun i ↦ cycleClass R (e i)) := by
  let := Fintype.ofFinite ι
  let A := Σ _ : ι, ULift.{u} Circle
  have : FirstCountableTopology A := firstCountable_sigma
  let f : C(A, X) := ⟨fun t ↦ e t.1 t.2.down, continuous_sigma_iff.mpr fun i ↦
    (e i).continuous.comp Homeomorph.ulift.continuous⟩
  let j (i : ι) : C(Circle, A) :=
    ⟨fun w ↦ ⟨i, ULift.up w⟩, continuous_sigmaMk.comp Homeomorph.ulift.symm.continuous⟩
  have hf (i : ι) : f.comp (j i) = e i := rfl
  rw [Fintype.linearIndependent_iff]
  intro a ha
  have hz : singularHomologyMap R f 1 (∑ i, a i • cycleClass R (j i)) = 0 := by
    simpa only [map_sum, map_smul, map_cycleClass, hf] using ha
  obtain ⟨K, t, hk, ht, hdim, g, b, hb, hbg, hzero⟩ := homology_support f 1 _ hz
  let q (i : ι) := g.comp (j i)
  have hq (i : ι) (w : Circle) : b (q i w) = e i w := DFunLike.congr_fun hbg (j i w)
  have hi (i : ι) : Injective (q i) := fun x y h ↦
    he i ((hq i x).symm.trans ((congrArg b h).trans (hq i y)))
  have hd' (i k : ι) (h : i < k) : q i (z i) ∉ range (q k) := by
    rintro ⟨w, hw⟩
    exact hd i k h ⟨w, (hq k w).symm.trans ((congrArg b hw).trans (hq i (z i)))⟩
  apply Fintype.linearIndependent_iff.mp (independent_marked R q z hi hd') a
  simpa only [map_sum, map_smul, map_cycleClass] using hzero

/-- Vanishing first homology excludes even continuous injections from the circle. -/
theorem no_circle_of_vanishing (R : Type) [CommRing R] [Nontrivial R]
    (h : Subsingleton (SingularHomology R X 1)) : NoSimpleClosedCurve X := by
  intro e he
  have hi := independent R (fun _ : Fin 1 ↦ e) (fun _ ↦ 1) (fun _ ↦ he)
    (fun i j hij ↦ (hij.ne (Subsingleton.elim i j)).elim)
  exact hi.ne_zero 0 (h.elim _ _)

/-- Trivial first integral homology forces finiteness of each fundamental group. -/
theorem finite_of_trivial [h : TrivialFirstHomologySpace X] : FiniteFundamentalGroupSpace X :=
  finite_of_no_circle (no_circle_of_vanishing ℤ h.out)

/-- Rational acyclicity forces finiteness of each fundamental group. -/
theorem finite_of_rational [h : RationallyAcyclicSpace X] : FiniteFundamentalGroupSpace X :=
  finite_of_no_circle (no_circle_of_vanishing ℚ (h.vanish 1 le_rfl))

/-- If first homology is finitely generated, some neighbourhood of each point
contains no continuous injection from the circle. -/
theorem locally_no_circle (R : Type) [CommRing R] [Nontrivial R]
    (h : Module.Finite R (SingularHomology R X 1)) (x : X) :
    ∃ U ∈ 𝓝 x, ∀ e : C(Circle, X), range e ⊆ U → ¬Injective e := by
  classical
  have : T1Space X := t1Space_of_uniqueSequentialLimitsSpace
  by_contra! hn
  let P (a : C(Circle, X) × Circle) := Injective a.1 ∧ a.1 a.2 ≠ x
  let r (a b : C(Circle, X) × Circle) := a.1 a.2 ∉ range b.1
  have step (s : Finset (C(Circle, X) × Circle)) (hs : ∀ a ∈ s, P a) :
      ∃ b, P b ∧ ∀ a ∈ s, r a b := by
    let U := (⋃ a ∈ s, {a.1 a.2})ᶜ
    have hu : U ∈ 𝓝 x := by
      refine (isClosed_biUnion_finset fun _ _ ↦ isClosed_singleton).isOpen_compl.mem_nhds ?_
      intro hx
      obtain ⟨a, ha, he⟩ := mem_iUnion₂.mp hx
      exact (hs a ha).2 (mem_singleton_iff.mp he).symm
    obtain ⟨e, hU, he⟩ := hn U hu
    obtain ⟨z, hz⟩ : ∃ z, e z ≠ x := by
      by_contra! hall
      exact Circle.neg_ne_self 1 (he ((hall _).trans (hall _).symm))
    exact ⟨(e, z), ⟨he, hz⟩, fun a ha hr ↦ hU hr (mem_iUnion₂.mpr ⟨a, ha, rfl⟩)⟩
  obtain ⟨b, hb, hd⟩ := exists_seq_of_forall_finset_exists P r step
  apply Module.Finite.not_linearIndependent_of_infinite (R := R)
    (fun n ↦ cycleClass R (b n).1)
  rw [linearIndependent_iff_linearIndepOn_finset]
  intro s
  exact independent R (fun i : ↥s ↦ (b i).1) (fun i ↦ (b i).2)
    (fun i ↦ (hb i).1) (fun i j hij ↦ hd i j hij)

/-- Finite generation of first homology over any nontrivial commutative coefficient
ring gives semilocal simple connectivity. -/
theorem semiSimple (R : Type) [CommRing R] [Nontrivial R]
    (h : Module.Finite R (SingularHomology R X 1)) : LocalHomotopy.SemiSimple X := by
  intro x
  obtain ⟨U, hu, hc⟩ := locally_no_circle R h x
  exact ⟨U, hu, fun p hp ↦ contract_loop p fun e he ↦ hc e (he.trans (range_subset_iff.mpr hp))⟩

/-- Finitely generated homology gives semilocal simple connectivity. -/
theorem semiSimple_of_fg_homology [h : FinitelyGeneratedHomologySpace X] :
    LocalHomotopy.SemiSimple X :=
  semiSimple ℤ (h.fg 1)

/-- Vanishing Euler characteristic gives semilocal simple connectivity. -/
theorem semiSimple_of_euler [h : EulerCharacteristicZeroSpace X] :
    LocalHomotopy.SemiSimple X := by
  obtain ⟨_, _, hfg, _⟩ := h.out
  exact semiSimple ℚ (hfg 1)

/-- For a path connected space the degree-one Hurewicz isomorphism allows
finite generation of the fundamental group instead. -/
theorem semiSimple_of_fg_pi [PathPreconnectedSpace X] [FinitelyGeneratedFundamentalGroupSpace X] :
    LocalHomotopy.SemiSimple X := by
  intro x
  have : Nonempty X := ⟨x⟩
  have : PathConnectedSpace X := PathPreconnectedSpace.pathConnectedSpace
  exact semiSimple ℤ fg_first_of_fg_pi x

end TopologyByExample.DispersionCompact
