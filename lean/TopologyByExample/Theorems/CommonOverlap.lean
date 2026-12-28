/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FundamentalGroupLifts
public import Mathlib.GroupTheory.FreeGroup.NielsenSchreier
import all TopologyByExample.Theorems.FreeChartLabels
import all TopologyByExample.Theorems.FundamentalGroupLifts
import all TopologyByExample.Theorems.PathDevelopmentRoutes
import all TopologyByExample.Theorems.SparseTwin029
import TopologyByExample.Theorems.PathDevelopment
import TopologyByExample.Theorems.PathDevelopmentTrans
import Mathlib.Tactic.TypeStar

/-!
# Fundamental groups from an open cover with a common overlap

Suppose parallel paths in each member of an open cover are homotopic
relative to their endpoints in the whole space. A single reference
member containing the intersection of every two distinct members
allows the path labels to lift compatibly to a free group.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set
open scoped unitInterval

namespace TopologyByExample.FreeCharts

variable {X : Type*} [TopologicalSpace X] {U : X → Set X}

/-- A common reference chart containing every pairwise overlap suffices
for freeness of the fundamental groups. -/
theorem free_of_common_overlap (ho : ∀ i, IsOpen (U i)) (hu : ∀ i, i ∈ U i)
    (hU : ∀ i {a b : X} (p q : Path a b), (∀ t, p t ∈ U i) →
      (∀ t, q t ∈ U i) → p.Homotopic q)
    (r : X) (hr : ∀ i j, i ≠ j → U i ∩ U j ⊆ U r) (x : X) :
    IsFreeGroup (FundamentalGroup X x) := by
  classical
  have hs : CWComplexes.SemilocallySimple X := fun i ↦ ⟨U i, ho i, hu i, hU i⟩
  obtain ⟨_, _, v, -, -, -, ht, hl, -, hh⟩ := routes x hs
  choose g hg using fun i ↦ endpoint_labels (U i) (hU i) v ht hh
  let k (i y : X) := FreeGroup.of (g i y * (g r y)⁻¹) * FreeGroup.of (g r y)
  have hk (i y : X) (_ : y ∈ U i) : FreeGroup.lift id (k i y) = g i y := by
    simp [k]
  have ha (q : I → X) (hq : Continuous q) : Agree U k q := by
    let γ : Path (q 0) (q 1) := ⟨⟨q, hq⟩, rfl, rfl⟩
    intro i j a b hab hi hj
    by_cases he : i = j
    · rw [he]
    have hm (t : I) (h : t ∈ Icc a b) : q t ∈ U r := hr i j he ⟨hi t h, hj t h⟩
    have hv (l : X) (h : ∀ t ∈ Icc a b, q t ∈ U l) :
        (g l (q b))⁻¹ * g l (q a) = v (γ.subpath a b) :=
      hg l _ (subpath_mem γ hab h)
    exact (increment ((hv r hm).trans (hv i hi).symm)).trans
      (increment ((hv r hm).trans (hv j hj).symm)).symm
  have hc (p : Path x x) (t : I) : ∃ i, p t ∈ U i := ⟨_, hu _⟩
  choose D hz hd using fun p : Path x x ↦
    exists_development ho p.continuous (hc p) (ha _ p.continuous)
  have he (p q : Path x x) (hp : p.Homotopic q) : D p 1 = D q 1 := by
    obtain ⟨H⟩ := hp
    exact same_endpoint ho ha H (fun z ↦ ⟨_, hu _⟩) (hd p) (hd q) (hz p) (hz q)
  have hsrep (a : FundamentalGroup X x) :
      ∃ p : Path x x, FundamentalGroup.fromPath (Path.Homotopic.Quotient.mk p) = a := by
    rcases a with ⟨a⟩
    exact Quotient.inductionOn a fun p ↦ ⟨p, rfl⟩
  choose p hp using hsrep
  let f (a : FundamentalGroup X x) := D (p a) 1
  have hf (a : FundamentalGroup X x) : FreeGroup.lift id (f a) = a :=
    (project v ht hh ho hg hk (p a) (hc _) (hd _) (hz _)).trans ((hl _).trans (hp _))
  have hm (a b : FundamentalGroup X x) : f (a * b) = f a * f b := by
    have heq := hp (a * b)
    conv_rhs at heq => rw [← hp a, ← hp b]
    have he' : (p (a * b)).Homotopic ((p b).trans (p a)) :=
      Quotient.exact (congrArg CategoryTheory.End.asHom heq)
    exact (he _ _ he').trans (develops_trans _ _ (hd _) (hd _) (hd _)
      (hz _) (hz _) (hz _) ho (hc _) (hc _))
  let φ := MonoidHom.mk' f hm
  have hinj : Function.Injective φ := fun a b h ↦
    (hf a).symm.trans ((congrArg (FreeGroup.lift id) h).trans (hf b))
  exact IsFreeGroup.ofMulEquiv (MonoidHom.ofInjective hinj).symm

end TopologyByExample.FreeCharts
