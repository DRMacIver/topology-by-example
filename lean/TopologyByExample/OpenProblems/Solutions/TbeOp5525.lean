/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedABC
public import TopologyByExample.OpenProblems.Solutions.TbeOp4487
import Mathlib.Topology.Algebra.Module.Cardinality

/-!
# TBE-OP-5525: the iterated sine continuum is not homogeneous

An interior point outside the countable selected set in the initial interval has a unique
lift. Removing that lift disconnects the continuum. Moore's theorem, proved in the solution
of TBE-OP-4487, supplies a point whose removal leaves the continuum connected.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5525

open Set SineInsertionConstruction SequentialInverseLimit

private lemma unique_lift {x y : Space} (hx : x.val 0 ∉ (stage 0).selected)
    (h : x.val 0 = y.val 0) : x = y := by
  have aux (n : ℕ) : x.val n ∉ (stage n).selected ∧ x.val n = y.val n := by
    induction n with
    | zero => exact ⟨hx, h⟩
    | succ n ih =>
      constructor
      · intro hs
        obtain ⟨d, _, _, hd⟩ := mem_iUnion.mp hs
        apply ih.1
        rw [← x.property n, ← hd]
        exact d.property
      · have hf : (bonding n ⁻¹' {x.val n}).Subsingleton := by
          rw [show bonding n ⁻¹' {x.val n} = _ from
            SineInsertion.simultaneousFiber_eq_singleton (stage n).selected ih.1]
          exact subsingleton_singleton
        exact hf (show x.val (n + 1) ∈ bonding n ⁻¹' {x.val n} from x.property n)
          (show y.val (n + 1) ∈ bonding n ⁻¹' {x.val n} from (y.property n).trans ih.2.symm)
  exact Subtype.ext (funext fun n ↦ (aux n).2)

/-- The sine-insertion continuum has a cut point and a non-cut point. -/
theorem disproved :
    ¬FrontierMined.PartialMatchArclessHereditarilyDecomposableContinuumHasHomogeneous := by
  intro h
  change HomogeneousSpace Space at h
  let p : C(Space, unitInterval) :=
    projection (X := fun n ↦ (stage n).carrier) bonding 0
  have hs : Function.Surjective p :=
    surjective_projection (X := fun n ↦ (stage n).carrier) bonding surjective_bonding 0
  have hc : ((stage 0).selected : Set unitInterval).Countable := (stage 0).countable
  obtain ⟨r, hr, h0, h1⟩ := ((hc.image Subtype.val).dense_compl ℝ).exists_between zero_lt_one
  let t : unitInterval := ⟨r, h0.le, h1.le⟩
  obtain ⟨x, hx⟩ := hs t
  have hn : x.val 0 ∉ (stage 0).selected := by
    change p x ∉ ((stage 0).selected : Set unitInterval)
    rw [hx]
    exact fun ht ↦ hr ⟨t, ht, rfl⟩
  obtain ⟨a, _, _, ha, _⟩ := TbeOp4487.exists_two_nonCutPoints (X := Space)
  obtain ⟨e, he⟩ := h.out a x
  have hconn := ha.isPreconnected.image e e.continuous.continuousOn
  rw [image_compl_eq e.bijective, image_singleton, he] at hconn
  have hI := hconn.image p p.continuous.continuousOn
  obtain ⟨u, hu⟩ := hs 0
  obtain ⟨v, hv⟩ := hs 1
  have hu' : u ≠ x := fun heq ↦
    h0.ne (congrArg Subtype.val (hu.symm.trans ((congrArg p heq).trans hx)))
  have hv' : v ≠ x := fun heq ↦
    h1.ne' (congrArg Subtype.val (hv.symm.trans ((congrArg p heq).trans hx)))
  have hu'' : u ∈ ({x}ᶜ : Set Space) := hu'
  have hv'' : v ∈ ({x}ᶜ : Set Space) := hv'
  obtain ⟨y, hy, hpy⟩ := hI.Icc_subset (mem_image_of_mem p hu'') (mem_image_of_mem p hv'')
    (show t ∈ Icc (p u) (p v) by rw [hu, hv]; exact ⟨h0.le, h1.le⟩)
  exact hy (unique_lift hn (hx.trans hpy.symm)).symm

end TopologyByExample.OpenProblems.Solutions.TbeOp5525
