/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesAdditiveGrowth
public import TopologyByExample.Spaces.JonesAdditiveCorrection
public import TopologyByExample.Spaces.JonesAdditiveTests
import TopologyByExample.Spaces.JonesAdditiveParameters

/-!
# Removing one compact obstruction

At the finitely many marked inputs the proposed motion already
respects the chosen graph. A small change elsewhere makes any
one compact test hold on a whole neighbourhood of the motion.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesAdditive

open BernsteinGroup

namespace Schema

variable {A : Set Law} {n k : ℕ} (p : Schema A n k)
  {f : ℝ → ℝ} {m : Motion} {P : Set ℝ} {c d : ℝ}

theorem advance (hf : Models A f) (hm : Step c Motion.origin m) (hs : c + d ≤ 1 / 2)
    (hd : 0 < d) (hp : P.Finite) (hP : ∀ x ∈ P, f (m.h x) = m.h.slope x * f x + m.b x)
    (N : ℕ) :
    ∃ e, Step d m e ∧ Motion.Keeps P m e ∧ ∃ δ > 0, ∀ b, Step δ e b → p.Passes N b := by
  obtain ⟨q, hq, hfit⟩ := Variation.exists_fitting n N hp
  obtain ⟨t, ht, hr⟩ := Parameters.choose (p.incidence m q)
    (U := {t | q.size t < d}) (q.small hd)
  have hu := (q.estimate t).mono (le_of_lt (show q.size t < d from ht))
  obtain ⟨e, he, he₁, he₂, he₃⟩ := Motion.grow hm hs hu (Bound.zero.mono hd.le)
  have ht' := q.flat hq t
  refine ⟨e, he, Motion.preserves ht' (fun _ _ ↦ rfl) he₁ he₂ he₃, p.stable ?_⟩
  have hP' (x) (hx : x ∈ P) : f (e.h x) = e.h.slope x * f x + e.b x := by
    rw [he₁, he₂, he₃, (ht' _ hx).1, (ht' _ hx).2, add_zero, add_zero, add_zero]
    exact hP x hx
  intro z a hz
  apply p.exclude hf hfit hr he₁ hP' _ a
  intro i
  exact (le_abs_self _).trans (by
    rw [← Real.norm_eq_abs]
    exact (norm_le_pi_norm z i).trans ((norm_fst_le (z, a)).trans hz))

end Schema

end TopologyByExample.JonesAdditive
