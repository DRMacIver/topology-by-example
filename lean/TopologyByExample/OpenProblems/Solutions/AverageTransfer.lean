/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.TkachukCpVol4
public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.Theorems.AverageExtensionTransfer

/-!
# Trading an extension operator for a linear homeomorphism

Thin wrapper re-exporting `TopologyByExample.AverageExtensionTransfer`.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

noncomputable section

open Set Filter Topology OnePoint
open TopologyByExample.OpenProblems.QagtPartQ3

namespace TopologyByExample.OpenProblems.Solutions.AverageTransfer

variable {Z W L : Type} [TopologicalSpace Z] [TopologicalSpace W] [TopologicalSpace L]

/-- Information used about the extension and the remainder. -/
public structure Data (Z W L : Type) [TopologicalSpace Z] [TopologicalSpace W]
    [TopologicalSpace L] where
  /-- Inclusion of the original space. -/
  old : Z → W
  /-- Parametrization of the added points. -/
  extra : L → W
  /-- A linear rule extending functions from the original space. -/
  extFn : (Z → ℝ) → W → ℝ
  old_cont : Continuous old
  extra_cont : Continuous extra
  cover : ∀ w, (∃ z, w = old z) ∨ (∃ x, w = extra x)
  extend : ∀ f, Continuous f → Continuous (extFn f)
  agree : ∀ f z, extFn f (old z) = f z
  add : ∀ f g w, extFn (fun z ↦ f z + g z) w = extFn f w + extFn g w
  mul : ∀ (c : ℝ) f w, extFn (fun z ↦ c * f z) w = c * extFn f w
  eval : ∀ w, Continuous (fun f : Z → ℝ ↦ extFn f w)
  bound : ∀ f M, (∀ z, |f z| ≤ M) → ∀ w, |extFn f w| ≤ M
  vanish : ∀ h : W → ℝ, Continuous h → (∀ z, h (old z) = 0) →
    Tendsto (h ∘ extra) (coclosedCompact L) (𝓝 0)
  lift : ∀ h : L → ℝ, Continuous h → Tendsto h (coclosedCompact L) (𝓝 0) →
    ∃ g : W → ℝ, Continuous g ∧ (∀ z, g (old z) = 0) ∧ ∀ x, g (extra x) = h x

namespace Data

variable (d : Data Z W L)

private def toLib : AverageExtensionTransfer.Data Z W L where
  old := d.old
  extra := d.extra
  extFn := d.extFn
  old_cont := d.old_cont
  extra_cont := d.extra_cont
  cover := d.cover
  extend := d.extend
  agree := d.agree
  add := d.add
  mul := d.mul
  eval := d.eval
  bound := d.bound
  vanish := d.vanish
  lift := d.lift

/-- The same example refutes both preservation assertions. -/
public theorem counterexample (d : Data Z W L)
    [T35Space Z] [T35Space W] [LocallyCompactSpace L] [T2Space L]
    [CountablyCompactSpace Z] (hw : ¬ CountablyCompactSpace W) :
    ¬ TkachukCpVol4.LEquivPreservesCountablyCompact ∧
    ¬ TkachukCpBoundedLinHomeoPreservesCountablyCompact := by
  obtain ⟨X, Y, _, _, hTX, hTY, hc, hn, hl, hb⟩ :=
    AverageExtensionTransfer.Data.exists_pair d.toLib hw
  exact ⟨fun h ↦ hn (h X Y inferInstance inferInstance hc hl),
    fun h ↦ hn (h X Y inferInstance inferInstance hb hc)⟩

end Data

end TopologyByExample.OpenProblems.Solutions.AverageTransfer
