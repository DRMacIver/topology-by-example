/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.JointMaps
public import TopologyByExample.Forcing.Capture.Signs.Small.Probe

/-!
# Transport of probes over a configuration alphabet

Every countable family of series has one chart. The new probe retains
the degree, weight and column bounds. Evaluation at the prescribed
signs commutes with the projection when the row handles the input
basis, the selected variables and a single table of residuals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.JointStation

open Filter Capture.Trace Language Walsh Germ Program Topology

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B U k A W Z e f t v b u : ZFSet.{u}}
  {F : ZFSet.{u} → ZFSet.{u} → ℕ → Series ℕ} {d n : ℕ} {C L : ℝ}
  (p : JointStation V S X B U k)

/-- One column of a stored residual field. -/
def column (e t : ZFSet.{u}) (n : ℕ) (z : ZFSet.{u}) :=
  series e (joinArg (ZFSet.pair t z) n)

/-- The two families of row requirements, restricted to the available tests. -/
structure Good (A W Z : ZFSet.{u}) : Prop where
  /-- Signs agree for variables read from an available countable basis. -/
  agrees : ∀ v ∈ A, Basis S B W v → ∀ t ∈ S, ∀ f ∈ A, f ∈ arraysOn S B S →
    ∀ x ∈ S, (∀ z ∈ S, atLetter f x z ∈ Set.range (seq v t)) →
    ∀ y ∈ S, p.Label f x y → ∀ᶠ z in p.letters.filter, atLetter f x z ∈ Z ↔ y ∈ Z
  /-- Diffuse fields from the earlier tables have vanishing evaluation. -/
  vanishes : ∀ v ∈ A, Basis S B W v → ∀ e ∈ A, ∀ t ∈ S, ∀ n d C,
    (∀ᶠ z in p.letters.filter, Weight (column e t n z) d C) →
    Diffuse p.letters.filter (column e t n) →
    ∀ ε > 0, ∀ᶠ z in p.letters.filter, |value (column e t n z) (signs Z v t)| < ε

variable {p}

/-- Only the values on the configuration space matter to the row. -/
theorem Good.vanishes_of_eq (hg : p.Good A W Z) (hv : v ∈ A) (hb : Basis S B W v)
    (he : e ∈ A) (ht : t ∈ S) {R : ZFSet.{u} → Series ℕ}
    (hr : ∀ z ∈ S, column e t n z = R z)
    (hw : ∀ᶠ z in p.letters.filter, Weight (R z) d C) (hd : Diffuse p.letters.filter R) :
    ∀ ε > 0, ∀ᶠ z in p.letters.filter, |value (R z) (signs Z v t)| < ε := by
  have hh := hg.vanishes v hv hb e he t ht n d C (by
    filter_upwards [p.letters.support, hw] with z hz h
    rwa [hr z hz]) (by
    intro ε hε
    filter_upwards [p.letters.support, hd ε hε] with z hz h
    rwa [hr z hz])
  intro ε hε
  filter_upwards [p.letters.support, hh ε hε] with z hz h
  rwa [← hr z hz]

namespace Chart

variable (h : p.Chart v f b u F)
include h

/-- The substitution respects the prescribed signs. -/
theorem signs_agree (ht : t ∈ S) (hg : p.Good A W Z) (hv : v ∈ A) (hb : Basis S B W v)
    (hf : f ∈ A) (i : ℕ) :
    ∀ᶠ z in p.letters.filter, signs Z v t (substitute F b u t z i) = signs Z u t i := by
  have he := hg.agrees v hv hb t ht f hf h.array _ (arg_mem p.frame.alg ht _)
    (fun _ hz ↦ ⟨_, (h.at_substitute ht hz i).symm⟩) _
    (h.output.seq_mem ht i) (h.at_output ht i)
  filter_upwards [p.letters.support, he] with z hz hh
  exact Bool.eq_iff_iff.mpr (by rw [signs_true, signs_true, ← h.at_substitute ht hz]; exact hh)

/-- Transfer all finite column estimates simultaneously. -/
theorem transfer (ht : t ∈ S) (hw : ∀ n, ∀ᶠ z in p.letters.filter, Weight (F t z n) d C)
    (hl : ∀ s : Finset ℕ, ∀ᶠ z in p.letters.filter, ∀ m, ∑ n ∈ s, |F t z n m| ≤ L) :
    ∃ g : Probe ℕ, g.tests = fieldLimit p.letters.filter F (substitute F b u) t ∧
      g.degree = d ∧ g.cost = C ∧ g.budget = L :=
  Probe.transfer (F := F t) (h.separated ht).separates
    (fun n ↦ h.joint.projects p.decisions ht (hw n)) hw hl

/-- Evaluation commutes with the transfer at every prescribed row. -/
theorem evaluates (ht : t ∈ S) (hg : p.Good A W Z) (hc : ∀ x ∈ W, ¬ HasTag k x)
    (hv : v ∈ A) (hb : Basis S B W v) (hf : f ∈ A) (he : e ∈ A)
    (hr : ∀ z ∈ S, column e t n z = fieldResidue p.letters.filter F (substitute F b u) t z n)
    (hw : ∀ᶠ z in p.letters.filter, Weight (F t z n) d C) :
    Tendsto (fun z ↦ value (F t z n) (signs Z v t)) p.letters.filter
      (𝓝 (value (fieldLimit p.letters.filter F (substitute F b u) t n) (signs Z u t))) := by
  have hs := h.separated ht
  exact (h.joint.projects p.decisions ht hw).commutes hs.separates
    (h.tight ht (fun i ↦ hc _ (hb.pool ht i)) hw) hw
    (hs.agrees (h.signs_agree ht hg hv hb hf) _) (hg.vanishes_of_eq hv hb he ht hr)

end Chart

end TopologyByExample.Forcing.CaptureSmall.JointStation
