/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Substitution
public import TopologyByExample.Forcing.Capture.Signs.Small.Commute
import Mathlib.Topology.Order.Compact
import Mathlib.Topology.Instances.Real.Lemmas

/-!
# The coefficient transfer along an ultrafilter

A complete labelling of the germs gives a tight family of monomial
representatives. The transferred coefficients are the compact limits
read along these representatives.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

namespace Walsh

open Filter Topology
variable {α ι κ : Type*} {U : Ultrafilter α} {σ : α → Finset κ → Finset ι}
  {F : α → Series ι} {G : Series κ} {d : ℕ} {C : ℝ}

theorem scalar_limit {f : α → ℝ} (h : ∀ᶠ a in U, |f a| ≤ C) :
    ∃ c : ℝ, Tendsto f U (𝓝 c) := by
  have hh : Set.Icc (-C) C ∈ U.map f :=
    Ultrafilter.mem_map.mpr <| h.mono fun _ ha ↦ abs_le.mp ha
  obtain ⟨c, _, hc⟩ := isCompact_Icc.ultrafilter_le_nhds' _ hh
  exact ⟨c, hc⟩

theorem exists_project (σ : α → Finset κ → Finset ι) (h : ∀ᶠ a in U, Weight (F a) d C) :
    ∃ G, Projects U σ F G := by
  have hh (m : Finset κ) : ∀ᶠ a in U, |F a (σ a m)| ≤ C :=
    h.mono fun a ha ↦ ha.abs_le _
  choose G hg using fun m ↦ scalar_limit (hh m)
  exact ⟨G, hg⟩

theorem Projects.tight (h : Projects U σ F G)
    (hg : Weight G d C) (hf : ∀ᶠ a in U, Weight (F a) d C)
    (hr : ∀ f : α → Finset ι, (∀ᶠ a in U, (f a).card ≤ d) →
      ∃ m, ∀ᶠ a in U, σ a m = f a) :
    Tight U σ F := by
  classical
  intro ε he
  let S := (hg.large_finite he).toFinset
  refine ⟨S, ?_⟩
  by_contra hnot
  have hbad : ∀ᶠ a in U, ∃ n, ε ≤ |F a n| ∧ ∀ m ∈ S, σ a m ≠ n := by
    simpa using (not_eventually.mp hnot).eventually
  let P a n := ε ≤ |F a n| ∧ ∀ m ∈ S, σ a m ≠ n
  let f a := if H : ∃ n, P a n then H.choose else ∅
  have hh : ∀ᶠ a in U, P a (f a) :=
    hbad.mono fun a ha ↦ by rw [show f a = ha.choose from dite_eq_left ha]; exact ha.choose_spec
  have hd : ∀ᶠ a in U, (f a).card ≤ d := by
    filter_upwards [hh, hf] with a ha hw
    by_contra! hn
    exact he.not_ge (ha.1.trans_eq (by rw [hw.degree _ hn, abs_zero]))
  obtain ⟨m, hm⟩ := hr f hd
  have hm' : ε ≤ |G m| := by
    refine ge_of_tendsto (h m).abs ?_
    filter_upwards [hh, hm] with a ha he
    rw [he]
    exact ha.1
  obtain ⟨a, ha, he'⟩ := (hh.and hm).exists
  exact ha.2 m ((hg.large_finite he).mem_toFinset.mpr hm') he'

theorem exists_transfer [Nonempty ι] [DecidableEq ι] {φ : α → κ → ι}
    (hs : Apart U φ) (hc : ∀ x : α → ι, ∃ i, ∀ᶠ a in U, φ a i = x a)
    (hw : ∀ᶠ a in U, Weight (F a) d C) :
    ∃ G, Projects U (terms φ) F G ∧ Weight G d C ∧ Tight U (terms φ) F := by
  obtain ⟨G, hg⟩ := exists_project (terms φ) hw
  have ht := hg.weight hs.separates hw
  exact ⟨G, hg, ht, hg.tight ht hw (terms_complete hc d)⟩

end Walsh

end TopologyByExample.Forcing.CaptureSmall
