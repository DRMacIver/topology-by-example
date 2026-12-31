/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TorusTrick.Parametric.Chart
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Localizing arbitrary isotopies fixing the chart centre

Stop the isotopy at a variable time. Nearby stopping times give
increments that admit supported realizations, in either direction.
Consequently the set of times up to which localization is possible is
both open and closed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.TorusTrick

variable {X : Type} [MetricSpace X] {e : E → X}

theorem Localizes.step {z : X} {U : Set X} {F G : Isotopy X}
    (hf : Localizes z U F) (hz : ∀ t, F.map t z = z)
    (hg : Localizes z U (F.inverse.trans G)) : Localizes z U G := by
  obtain ⟨A, hA, ha⟩ := hf
  obtain ⟨B, hB, hb⟩ := hg
  refine ⟨A.trans B, Isotopy.trans_mem_supportedIn hA hB, ?_⟩
  filter_upwards [ha, F.uniform_nhds hz hb] with x hx hy
  intro t
  change B.map t (A.map t x) = G.map t x
  rw [hx t, hy t t]
  exact congrArg (G.map t) ((F.map t).symm_apply_apply x)

private def stop (G : Isotopy X) (a : I) : Isotopy X where
  map t := G.map (min t a)
  start x := by rw [min_eq_left (show (0 : I) ≤ a from bot_le), G.start]
  continuous := G.continuous.comp ((continuous_fst.min continuous_const).prodMk continuous_snd)
  continuous_symm :=
    G.continuous_symm.comp ((continuous_fst.min continuous_const).prodMk continuous_snd)

private theorem stopped_iff (he : IsOpenEmbedding e) (G : Isotopy X)
    (hz : ∀ t, G.map t (e 0) = e 0) (a : I) :
    ∀ᶠ b in 𝓝 a, Localizes (e 0) (e '' ball 0 1) (stop G a) ↔
      Localizes (e 0) (e '' ball 0 1) (stop G b) := by
  have h₁ : Continuous fun p : I × I × X ↦
      ((stop G a).inverse.trans (stop G p.1)).map p.2.1 p.2.2 :=
    G.continuous.comp ((continuous_snd.fst.min continuous_fst).prodMk
      ((stop G a).continuous_symm.comp continuous_snd))
  have h₂ : Continuous fun p : I × I × X ↦
      ((stop G p.1).inverse.trans (stop G a)).map p.2.1 p.2.2 :=
    (stop G a).continuous.comp (continuous_snd.fst.prodMk
      (G.continuous_symm.comp ((continuous_snd.fst.min continuous_fst).prodMk continuous_snd.snd)))
  have h₀ (b t : I) : (stop G b).map t (e 0) = e 0 := hz _
  have hf (b c t : I) : ((stop G b).inverse.trans (stop G c)).map t (e 0) = e 0 :=
    (congrArg ((stop G c).map t)
      (((stop G b).map t).symm_apply_eq.mpr (h₀ b t).symm)).trans (h₀ c t)
  have hi (t : I) (x : X) : ((stop G a).inverse.trans (stop G a)).map t x = x :=
    ((stop G a).map t).apply_symm_apply x
  filter_upwards [localizes_near he (fun b ↦ (stop G a).inverse.trans (stop G b))
    h₁ (hf a) hi, localizes_near he (fun b ↦ (stop G b).inverse.trans (stop G a))
    h₂ (fun b ↦ hf b a) hi] with b hb hc
  exact ⟨fun h ↦ h.step (h₀ a) hb, fun h ↦ h.step (h₀ b) hc⟩

/-- Every isotopy fixing the centre of a three-dimensional chart can be
realized on a common neighbourhood by an isotopy supported in the coordinate ball. -/
theorem localizes_unit (he : IsOpenEmbedding e) (G : Isotopy X)
    (hz : ∀ t, G.map t (e 0) = e 0) : Localizes (e 0) (e '' ball 0 1) G := by
  let S := {a : I | Localizes (e 0) (e '' ball 0 1) (stop G a)}
  have ho : IsOpen S := isOpen_iff_mem_nhds.mpr fun a ha ↦
    (stopped_iff he G hz a).mono (fun _ h ↦ h.mp ha)
  have hc : IsOpen Sᶜ := isOpen_iff_mem_nhds.mpr fun a ha ↦
    (stopped_iff he G hz a).mono (fun _ h ↦ mt h.mpr ha)
  have h₀ : (0 : I) ∈ S := by
    refine ⟨Isotopy.refl X, Isotopy.refl_mem_supportedIn _, Eventually.of_forall ?_⟩
    intro x t
    change x = G.map (min t 0) x
    rw [min_eq_right (show (0 : I) ≤ t from bot_le), G.start]
  have hS : S = univ := IsClopen.eq_univ ⟨isOpen_compl_iff.mp hc, ho⟩ ⟨0, h₀⟩
  obtain ⟨D, hD, hd⟩ := hS.ge (mem_univ (1 : I))
  refine ⟨D, hD, hd.mono fun x hx t ↦ ?_⟩
  rw [hx t]
  change G.map (min t 1) x = G.map t x
  rw [min_eq_left (show t ≤ (1 : I) from le_top)]

assert_standard_axioms localizes_unit

end TopologyByExample.FixedPointIndex.TorusTrick
