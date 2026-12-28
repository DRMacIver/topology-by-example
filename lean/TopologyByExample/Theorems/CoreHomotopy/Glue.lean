/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreHomotopy.Signs
public import TopologyByExample.Theorems.CoreHomotopy.Axes
import TopologyByExample.Theorems.CoreHomotopy.Groups
import TopologyByExample.Theorems.CoreHomotopy.Aspherical
import TopologyByExample.Theorems.CoreHomotopy.Homology
import TopologyByExample.Theorems.ArtinianQuotient
import TopologyByExample.Theorems.CWCompact1D
import TopologyByExample.Theorems.ProjectionNegative
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import TopologyByExample.Theorems.SparseTwin031

/-!
# Combining six prescribed properties by open wedges

Up to homotopy equivalence the open summands may be any two given
spaces. The six signs combine by conjunction, while reduced Euler
characteristics add.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.CoreHomotopy

open TopologicalSpace
open scoped Function

open CWComplexes hiding HasEuler
open IndependentProjection

variable {a g t f u q b j s k v r : Bool} {m n : ℤ}

/-- All the signs and the Euler value are invariant under homotopy equivalence. -/
theorem Signs.of_equiv {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (h : Signs X a g t f u q m) (e : ContinuousMap.HomotopyEquiv Y X) :
    Signs Y a g t f u q m where
  aspherical := (asphericalSpace_iff_of_homotopyEquiv e).trans h.aspherical
  group_fg := Iff.trans ⟨FinitelyGeneratedFundamentalGroupSpace.of_equiv e.symm,
    FinitelyGeneratedFundamentalGroupSpace.of_equiv e⟩ h.group_fg
  group_tf := (torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv e).trans h.group_tf
  homology_fg := (finitelyGeneratedHomologySpace_iff_of_homotopyEquiv e).trans h.homology_fg
  homology_tf := (torsionFreeHomologySpace_iff_of_homotopyEquiv e).trans h.homology_tf
  first := (trivialFirstHomologySpace_iff_of_homotopyEquiv e).trans h.first
  euler := hasEuler_iff_over_rat.mpr (HasEulerOver.of_equiv
    (homotopyEquivSingularHomologyEquiv ℚ e) (hasEuler_iff_over_rat.mp h.euler))

private theorem both {P Q R : Prop} (iff : P ↔ Q ∧ R) (hq : Q ↔ a = true)
    (hr : R ↔ b = true) : P ↔ (a && b) = true :=
  by rw [Bool.and_eq_true, iff, hq, hr]

/-- Read the signs of an open wedge from those of the two summands. -/
theorem Signs.wedge {W : Type} [TopologicalSpace W] [T0Space W] [AlexandrovDiscrete W]
    [PathConnectedSpace W] {A B : Set W} {p : W} [PathConnectedSpace A] [PathConnectedSpace B]
    (ha : Signs A a g t f u q m) (hb : Signs B b j s k v r n) (h : Wedge.IsOpenWedge A B p) :
    Signs W (a && b) (g && j) (t && s) (f && k) (u && v) (q && r) (m + n - 1) where
  aspherical := both (aspherical_iff h) ha.aspherical hb.aspherical
  group_fg := both (fg_group_iff h) ha.group_fg hb.group_fg
  group_tf := both (tf_group_iff h) ha.group_tf hb.group_tf
  homology_fg := both (fg_homology_iff h) ha.homology_fg hb.homology_fg
  homology_tf := both (tf_homology_iff h) ha.homology_tf hb.homology_tf
  first := both (first_iff h) ha.first hb.first
  euler := euler_wedge h ha.euler hb.euler

/-- Combine two countable T₀ Alexandrov realizations by an open wedge. -/
theorem Realized.join (hx : Realized a g t f u q m) (hy : Realized b j s k v r n) :
    Realized (a && b) (g && j) (t && s) (f && k) (u && v) (q && r) (m + n - 1) := by
  obtain ⟨X, _, _, _, _, _, hx⟩ := hx
  obtain ⟨Y, _, _, _, _, _, hy⟩ := hy
  obtain ⟨W, _, A, B, p, _, _, _, _, h, ⟨e⟩, ⟨d⟩⟩ := exists_open_wedge X Y
  have := pathConnectedSpace_of_homotopyEquiv e
  have := pathConnectedSpace_of_homotopyEquiv d
  exact ((hx.of_equiv e).wedge (hy.of_equiv d) h).realized

/-- The six signs can be combined without specifying the Euler value in advance. -/
theorem Possible.join (hx : Possible a g t f u q) (hy : Possible b j s k v r) :
    Possible (a && b) (g && j) (t && s) (f && k) (u && v) (q && r) := by
  obtain ⟨m, hm⟩ := hx
  obtain ⟨n, hn⟩ := hy
  exact ⟨m + n - 1, hm.join hn⟩

end TopologyByExample.CoreHomotopy
