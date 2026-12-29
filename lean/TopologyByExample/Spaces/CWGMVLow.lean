/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWGMVCharts
import TopologyByExample.Theorems.SparseTwin033

/-!
# Low-dimensional homology of the pieces in a sphere bundle

Projection from a sphere product induces an isomorphism in degrees
strictly below the dimension of the sphere. Applied on the overlap of
the two bundle charts this computes the inclusion of the overlap into
the northern piece.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWGMV

open Set CWGBundle CWComplexes.SphereProd

attribute [local instance high] Prod.instModule

private theorem extra_low (Y : Type) [TopologicalSpace Y] {k n : ℕ} (hn : n < k) :
    Subsingleton (Extra ℤ Y k n) := by
  induction n generalizing k with
  | zero =>
    cases k with
    | zero => omega
    | succ k => exact inferInstanceAs (Subsingleton PUnit.{1})
  | succ n ih =>
    cases k with
    | zero => omega
    | succ k => exact ih (k := k) (by omega)

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [PathConnectedSpace Y]
  {k n : ℕ}

theorem snd_bijective_low (s : X ≃ₜ EuclSphere k) (hn : n < k) :
    Function.Bijective (push (ContinuousMap.snd : C(X × Y, Y)) n) := by
  have := extra_low Y hn
  obtain ⟨e, he⟩ := splitting ℤ Y k n
  let t := (s.symm.prodCongr (Homeomorph.refl Y)).toHomotopyEquiv
  let f := e.trans (homotopyEquivSingularHomologyEquiv ℤ t n)
  have hf (a b) : push ContinuousMap.snd n (f (a, b)) = a := by
    change push ContinuousMap.snd n (push t.toFun n (e (a, b))) = a
    rw [push_comp]
    exact he a b
  refine ⟨?_, fun a ↦ ⟨_, hf a 0⟩⟩
  intro x y h
  obtain ⟨⟨a, b⟩, rfl⟩ := f.surjective x
  obtain ⟨⟨c, e'⟩, rfl⟩ := f.surjective y
  rw [hf, hf] at h
  exact congrArg f (Prod.ext h (Subsingleton.elim _ _))

variable {G E : Type} [Group G] [TopologicalSpace G] [NormedAddCommGroup E]
  [InnerProductSpace ℝ E] [MulAction G (S E)] (d : Data G E)
  [ContinuousSMul G (S E)] [IsTopologicalGroup G]
  [PathConnectedSpace d.H]

theorem north_bijective_low (s : d.Equator ≃ₜ EuclSphere k) (hn : n < k) :
    Function.Bijective (push (mvInclUVToU (A d) (B d)) n) := by
  apply ((push_bijective (northern d) n).of_comp_iff' _).mp
  apply ((push_bijective (strip d) n).of_comp_iff _).mp
  have he : (push (northern d).toFun n ∘ push (mvInclUVToU (A d) (B d)) n) ∘
      push (strip d).toFun n = push (ContinuousMap.snd : C(d.Equator × d.H, d.H)) n :=
    funext fun x ↦ north_map d x
  erw [he]
  exact snd_bijective_low s hn

end TopologyByExample.CWGMV
