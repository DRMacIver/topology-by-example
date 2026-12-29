/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TorusTrick.Seams
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Local charts for a periodic immersion

Record local charts as a pointwise property, including at the boundaries
of the representative cube. Each seam has an entire neighbourhood
on which the selected chart is a cyclic expression in two bands.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric

namespace TopologyByExample.FixedPointIndex.TorusTrick

open Real Filter

/-- A local homeomorphism at a specified point. -/
def Local (f : E → E) (x : E) : Prop :=
  ∃ e : OpenPartialHomeomorph E E, x ∈ e.source ∧ f = e

namespace Local

variable {x : E} {f g : E → E}

theorem congr (hf : Local f x) (he : f =ᶠ[𝓝 x] g) : Local g x := by
  obtain ⟨e, hx, rfl⟩ := hf
  suffices h : IsLocalHomeomorphOn g {x} from h x rfl
  apply IsLocalHomeomorphOn.mk
  rintro y (rfl : y = x)
  exact ⟨e.restr {y | e y = g y}, ⟨hx, mem_interior_iff_mem_nhds.mpr he⟩,
    fun _ hy ↦ (show e _ = g _ from interior_subset hy.2).symm⟩

theorem comp (hg : Local g (f x)) (hf : Local f x) : Local (g ∘ f) x := by
  obtain ⟨e, hx, rfl⟩ := hf
  obtain ⟨u, h, rfl⟩ := hg
  exact ⟨e.trans u, ⟨hx, h⟩, rfl⟩

theorem continuousAt (hf : Local f x) : ContinuousAt f x := by
  obtain ⟨e, hx, rfl⟩ := hf
  exact e.continuousAt hx

end Local

private theorem raw_local_of_short {x : E} {i : Fin 3} (h : |x i| < π / 3) :
    Local raw x := by
  have ho : ∀ᶠ y : E in 𝓝 x, |y i| < π / 3 :=
    ((continuous_apply i).abs.continuousAt.eventually (gt_mem_nhds h))
  fin_cases i
  · have he := rot.symm.isLocalHomeomorph.comp (front_local.comp rot.isLocalHomeomorph)
    exact Local.congr (he x) (ho.mono fun _ hy ↦ (raw_fst hy).symm)
  · have he := rot.isLocalHomeomorph.comp (front_local.comp rot.symm.isLocalHomeomorph)
    exact Local.congr (he x) (ho.mono fun _ hy ↦ (raw_snd hy).symm)
  · exact Local.congr (front_local x) (ho.mono fun _ hy ↦ (raw_last hy).symm)

theorem raw_local_shift {x : E} (n : Grid) (i : Fin 3)
    (h : |(x + lattice n) i| < π / 3) : Local raw x := by
  have h₁ : Local (Homeomorph.addRight (lattice n)) x :=
    (Homeomorph.addRight (lattice n)).isLocalHomeomorph x
  have hl := Local.comp (f := Homeomorph.addRight (lattice n)) (x := x)
    (raw_local_of_short h) h₁
  exact hl.congr
    (Eventually.of_forall fun y ↦ raw_add y n)

theorem raw_identity {x : E} (hx : ‖x‖ < π / 3) : raw x = x := by
  have h := (pi_norm_lt_iff (by positivity : 0 < π / 3)).mp hx
  rw [raw_last (h 2), front_eq (h 0) (h 1) (h 2)]

end TopologyByExample.FixedPointIndex.TorusTrick
