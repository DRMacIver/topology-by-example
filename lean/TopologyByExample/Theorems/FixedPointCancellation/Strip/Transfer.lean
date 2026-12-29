/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Strip.Projected
public import TopologyByExample.Theorems.FixedPointCancellation.Lift

/-!
# Transfer of the signed shear to the manifold

The image of the lower edge misses the entire support. This remains
true on a neighbourhood, where conjugating only changes the input
point in each projected coincidence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.Cancellation

open ChartStrip

variable {n : ℕ} {X : Type} [MetricSpace X]
  {e : Space n → X} {f g : X ≃ₜ X} {F : Set (Space n)}
  {ν : ℝ → ℝ} {r R s : ℝ} {K : Space n ≃ₜ Space n}

theorem Adjusts.lift (a : Adjusts ν r R K) (he : IsOpenEmbedding e) :
    ∃ g : X ≃ₜ X, (∀ p, g (e p) = e (K p)) ∧
      ∀ x ∉ e '' band n r R, g x = x := by
  have hs : Inside K univ :=
    ⟨band n r R, subset_univ _, compact_band _ _ _, a.off⟩
  obtain ⟨H, hH, he'⟩ := hs.lift he
  refine ⟨H.map 1, hH, fun x hx ↦ ?_⟩
  by_cases hm : x ∈ range e
  · obtain ⟨p, rfl⟩ := hm
    exact (hH _).trans (congrArg e (a.off _ (fun h ↦ hx (mem_image_of_mem _ h))))
  exact he' _ hm

theorem Shelter.output (a : Shelter f e F r R) (he : IsOpenEmbedding e)
    (hm : Matched f e) (hs : s ∈ Icc (0 : ℝ) 1) :
    ∀ᶠ p in 𝓝 (s, 0, 0), f (e p) ∉ e '' band n r R := by
  have ho := ((compact_band n r R).image he.continuous).isClosed.isOpen_compl
  apply (ho.preimage (f.continuous.comp he.continuous)).mem_nhds
  change f (e (s, 0, 0)) ∉ e '' band n r R
  rw [hm s hs, he.injective.mem_set_image]
  exact a.top _ hs

theorem Shelter.read (a : Shelter f e F r R) (he : IsOpenEmbedding e)
    (hm : Matched f e) (hc : Controls f e ν) (hk : Adjusts ν r R K)
    (hg : ∀ p, g (e p) = e (K p)) (ho : ∀ x ∉ e '' band n r R, g x = x)
    (hs : s ∈ Icc (0 : ℝ) 1) :
    ∀ᶠ p in 𝓝 (s, 0, 0), Projected (readIn g f) e p p := by
  rw [← hk.axis s, ← K.map_nhds_eq, Filter.eventually_map]
  filter_upwards [a.projected he hc hk hs, a.output he hm hs] with p hp h'
  intro u hu
  apply hp u
  rw [← hg, readIn_apply, ho _ h'] at hu
  exact hu

theorem Shelter.matched (a : Shelter f e F r R) (hm : Matched f e) (hk : Adjusts ν r R K)
    (hg : ∀ p, g (e p) = e (K p)) : Matched (readIn g f) e := by
  intro s hs
  have hb : g (e (s, 0, 0)) = e (s, 0, 0) := (hg _).trans (congrArg e (hk.axis s))
  have ht : g (e (s, tent s, 0)) = e (s, tent s, 0) :=
    (hg _).trans (congrArg e (hk.off _ (a.top s hs)))
  rw [← hb, readIn_apply, hm _ hs, ht]

theorem Shelter.preserve_fixed (a : Shelter f e F r R) (h : Ready f e F)
    (hk : Adjusts ν r R K) (hg : ∀ p, g (e p) = e (K p))
    (ho : ∀ x ∉ e '' band n r R, g x = x) : ∀ x, f x = x → g x = x := by
  intro x hx
  by_cases hu : x ∈ range e
  · obtain ⟨p, rfl⟩ := hu
    rw [hg]
    apply congrArg e
    rcases (h.fixed p).mp hx with hp | rfl | rfl
    · exact hk.off _ (a.free _ hp)
    · exact hk.axis 0
    exact hk.axis 1
  exact ho _ fun h ↦ hu (image_subset_range _ _ h)

end TopologyByExample.FixedPointIndex.Cancellation
