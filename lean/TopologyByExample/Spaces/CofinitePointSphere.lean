/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CofinitePoint
public import TopologyByExample.Spaces.CWManifoldBase
import TopologyByExample.Spaces.CWGMVEquator
import TopologyByExample.Theorems.ContractibleAttachmentHomotopy

/-!
# Spheres in T₁ extensions

A punctured sphere is contractible. It follows that a T₁ space containing
an open copy of a sphere of dimension at least two cannot be aspherical.
In particular this applies when adjoining one cofinite point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

/-- An open embedding of a sphere of dimension at least two into a
T₁ space obstructs asphericity. -/
theorem not_aspherical_of_open_sphere {Y : Type*} [TopologicalSpace Y] [T1Space Y]
    {n : ℕ} (hn : 2 ≤ n) {j : EuclSphere n → Y} (hj : IsOpenEmbedding j) :
    ¬ AsphericalSpace Y := by
  intro h
  let p := CWManifolds.euclSphereSouthPole n
  have : ContractibleSpace ({p}ᶜ : Set (EuclSphere n)) := CWGMV.punctured p
  exact CWManifolds.euclSphere_not_aspherical n hn
    (ContractibleAttachment.aspherical_of_puncture (j := ⟨j, hj.continuous⟩) hj p)

/-- Adjoining a cofinite point to a sphere of dimension at least two
preserves the obstruction to asphericity. -/
theorem CofinitePoint.not_aspherical_euclSphere (n : ℕ) (hn : 2 ≤ n) :
    ¬ AsphericalSpace (CofinitePoint (EuclSphere n)) := by
  have : T1Space (CofinitePoint (EuclSphere n)) := CofinitePoint.t1Space_iff.mpr inferInstance
  exact not_aspherical_of_open_sphere hn CofinitePoint.openEmbedding

end TopologyByExample
