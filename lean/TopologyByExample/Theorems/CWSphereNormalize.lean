/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWSphereCup

/-!
# Normalising a degree-two cocycle on a product

First arrange that the restriction to horizontal slices is independent of
the second coordinate. The value on a mixed square is then a one-cocycle
in its first argument. When first homology vanishes, a second adjustment
kills this term. No choice of paths needs to vary continuously.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Convexity

namespace TopologyByExample.CWComplexes.Cochain

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- An oriented edge between any two vertices of the singular complex. -/
lemma edge [PathConnectedSpace X] (u v : Simplex X 0) :
    ∃ s : Simplex X 1, sub s ![0] = u ∧ sub s ![1] = v := by
  obtain ⟨γ⟩ := PathConnectedSpace.joined (u (.single 0)) (v (.single 0))
  refine ⟨pathToSimplex γ, ?_, ?_⟩
  all_goals
    ext t
    have ht : t = .single 0 := Subsingleton.elim _ _
    subst t
    simp [sub, pathToSimplex, StdSimplex.map_single]

/-- A cocycle evaluated on horizontal triangles changes by a coboundary along an edge. -/
lemma horizontal {c : Co (X × Y) 2} (hc : δ c = 0) (s : Simplex X 2) (t : Simplex Y 1) :
    δ (fun u ↦ sh11 c u t) s = sh20 c s (sub t ![0]) - sh20 c s (sub t ![1]) := by
  have h := sh21_δ c s t
  rw [hc, delta0] at h
  simp only [sh21, Pi.zero_apply, sub_zero, add_zero] at h
  linarith

/-- The analogue for vertical triangles. -/
lemma vertical {c : Co (X × Y) 2} (hc : δ c = 0) (s : Simplex X 1) (t : Simplex Y 2) :
    δ (sh11 c s) t = sh02 c (sub s ![1]) t - sh02 c (sub s ![0]) t := by
  have h := sh12_δ c s t
  rw [hc, delta0] at h
  simp only [sh12, Pi.zero_apply, sub_zero, add_zero] at h
  linarith

/-- First adjustment, using a path from each second-coordinate vertex to the basepoint. -/
theorem horizontal_adjust [PathConnectedSpace Y] (b : Simplex Y 0)
    {c : Co (X × Y) 2} (hc : δ c = 0) :
    ∃ l : Co (X × Y) 1, ∀ s t, sh20 (adjust c l) s t = sh20 c s b := by
  choose p h₀ h₁ using fun t ↦ edge t b
  let l : Co (X × Y) 1 := fun z ↦ sh11 c (ContinuousMap.fst.comp z)
    (p (sub (ContinuousMap.snd.comp z) ![0]))
  have hl (s : Simplex X 1) (t : Simplex Y 0) : sh10 l s t = sh11 c s (p t) := by
    change sh11 c s (p (sub (sub t ![0, 0]) ![0])) = _
    rw [subsub1]
    exact congrArg (fun v ↦ sh11 c s (p v)) (sub_id1 t)
  refine ⟨l, fun s t ↦ ?_⟩
  change sh20 c s t - sh20 (δ l) s t = _
  rw [sh20_δ]
  simp only [hl]
  rw [horizontal hc, h₀, h₁]
  ring

private lemma constant_right {c : Co (X × Y) 2} (hc : δ c = 0)
    (hh : ∀ s t t', sh20 c s t = sh20 c s t') (s : Simplex X 1) (t t' : Simplex Y 0) :
    sh11 c s (sub t ![0, 0]) = sh11 c s (sub t' ![0, 0]) := by
  have h (u : Simplex Y 0) : sh11 c s (sub u ![0, 0]) =
      sh20 c (sub s ![1, 1, 1]) u - sh20 c (sub s ![0, 0, 0]) u := by
    have h' := vertical hc s (sub u ![0, 0, 0])
    simp only [delta1, sh02, subsub2, subsub3, Matrix.cons_val, sub_self, zero_add] at h'
    exact h'
  rw [h t, h t', hh _ t t', hh _ t t']

private lemma adjust_mixed (c : Co (X × Y) 2) (l : Co (X × Y) 1)
    (s : Simplex X 1) (t : Simplex Y 1) :
    sh11 (adjust c l) s t = sh11 c s t - sh11 (δ l) s t := by
  simp only [adjust, sh11, Pi.sub_apply]
  ring

/-- A second adjustment kills the mixed square when the first homology of the
first factor vanishes. -/
theorem mixed_adjust [PathConnectedSpace X] (a : Simplex X 0)
    (h : Subsingleton (SingularHomology ℚ X 1))
    {c : Co (X × Y) 2} (hc : δ c = 0) (hh : ∀ s t t', sh20 c s t = sh20 c s t') :
    ∃ l : Co (X × Y) 1, ∀ s t, sh11 (adjust c l) s t = 0 := by
  choose p h₀ h₁ using edge a
  let l : Co (X × Y) 1 := fun z ↦ sh11 c (p (sub (ContinuousMap.fst.comp z) ![0]))
    (ContinuousMap.snd.comp z)
  have hl (s : Simplex X 0) (t : Simplex Y 1) : sh01 l s t = sh11 c (p s) t := by
    change sh11 c (p (sub (sub s ![0, 0]) ![0])) t = _
    rw [subsub1]
    exact congrArg (fun v ↦ sh11 c (p v) t) (sub_id1 s)
  refine ⟨l, fun s t ↦ ?_⟩
  have hconst : sh10 l s (sub t ![1]) = sh10 l s (sub t ![0]) :=
    constant_right hc hh (p (sub s ![0])) (sub t ![1]) (sub t ![0])
  have hclosed : δ (fun u ↦ sh11 c u t) = 0 := by
    funext u
    rw [horizontal hc, hh _ (sub t ![0]) (sub t ![1]), sub_self]
    rfl
  obtain ⟨b, hb⟩ := primitive (n := 0) h _ hclosed
  have hb' (u : Simplex X 1) : sh11 c u t = b (sub u ![1]) - b (sub u ![0]) := by
    exact (congrFun hb u).symm.trans (delta0 b u)
  rw [adjust_mixed, sh11_δ, delta0, delta0, hconst, hl, hl, hb', hb', hb', h₀, h₀, h₁, h₁]
  ring

end TopologyByExample.CWComplexes.Cochain
