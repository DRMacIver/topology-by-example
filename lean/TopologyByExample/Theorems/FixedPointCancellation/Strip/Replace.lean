/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Strip.Disjoint
public import TopologyByExample.Theorems.FixedPointCancellation.Strip.Removable

/-!
# Retaining the endpoint estimates

Postcomposition for arc separation preserves the germs. Conjugation
for exact matching fixes the two endpoint neighbourhoods and the
remaining fixed points, retaining the same strip assumptions.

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

/-- The entire axis is sent to the prescribed graph. -/
def Matched (f : X ≃ₜ X) (e : Space n → X) : Prop :=
  ∀ s ∈ Icc (0 : ℝ) 1, f (e (s, 0, 0)) = e (s, tent s, 0)

/-- It suffices to cancel after separating the two arcs. -/
theorem Ready.after_separating (hn : 2 ≤ n) (h : Ready f e F)
    (k : ∀ g : X ≃ₜ X, Ready g e F → Separated g e →
      Removable g (range e) (e (0, 0, 0)) (e (1, 0, 0))) :
    Removable f (range e) (e (0, 0, 0)) (e (1, 0, 0)) := by
  obtain ⟨H, hH, hf, hg, hs⟩ := h.separate hn
  apply Removable.post (k _ (h.change hf ?_ ?_) hs) hH hf hg
  · exact fun s h' ↦ Isotopy.mapsTo_supportedIn hH _ (h.mapped s h')
  intro s hs
  have ht : Tendsto f (𝓝 (e (s, 0, 0))) (𝓝 (e (s, 0, 0))) := by
    simpa only [h.endpoint hs] using f.continuous.tendsto (e (s, 0, 0))
  exact ht.eventually (hg _ (h.endpoint hs))

theorem readIn_fixed (hf : ∀ x, f x = x → g x = x) (x : X) :
    readIn g f x = x ↔ f x = x := by
  obtain ⟨y, rfl⟩ := g.surjective x
  rw [readIn_apply, g.injective.eq_iff]
  constructor
  · intro hy
    rwa [hf _ hy]
  intro hy
  have he := hf _ hy
  rwa [g.injective he] at hy

theorem readIn_germ {x : X} (hx : f x = x) (hg : g =ᶠ[𝓝 x] id) :
    readIn g f =ᶠ[𝓝 x] f := by
  have ht : Tendsto f (𝓝 x) (𝓝 x) := by simpa only [hx] using f.continuous.tendsto x
  filter_upwards [hg, ht.eventually hg] with y hy hy'
  have he := readIn_apply g f y
  rwa [hy, hy'] at he

/-- Transfer cancellation back from a matched upper arc. -/
theorem Ready.after_matching (h : Ready f e F)
    (hs : ∀ x ∉ range e, g x = x)
    (hf : ∀ p ∈ F, g (e p) = e p)
    (hg : ∀ s : ℝ, s = 0 ∨ s = 1 → g =ᶠ[𝓝 (e (s, 0, 0))] id)
    (hb : ∀ s ∈ Icc (0 : ℝ) 1, g (e (s, 0, 0)) = e (s, 0, 0))
    (ht : ∀ s ∈ Icc (0 : ℝ) 1, g (f (e (s, 0, 0))) = e (s, tent s, 0))
    (k : ∀ u : X ≃ₜ X, Ready u e F → Matched u e →
      Removable u (range e) (e (0, 0, 0)) (e (1, 0, 0))) :
    Removable f (range e) (e (0, 0, 0)) (e (1, 0, 0)) := by
  have hx := hb 0 ⟨le_rfl, zero_le_one⟩
  have hy := hb 1 ⟨zero_le_one, le_rfl⟩
  have hfix (x : X) (he : f x = x) : g x = x := by
    by_cases hu : x ∈ range e
    · obtain ⟨p, rfl⟩ := hu
      rcases (h.fixed p).mp he with hp | rfl | rfl
      · exact hf _ hp
      · exact hx
      · exact hy
    exact hs x hu
  have ha : Matched (readIn g f) e := by
    intro s hs
    have h' := readIn_apply g f (e (s, 0, 0))
    rwa [hb s hs, ht s hs] at h'
  have hr := h.change (readIn_fixed hfix) (fun s hs ↦ ⟨_, (ha s hs).symm⟩)
    (fun s hs ↦ readIn_germ (h.endpoint hs) (hg s hs))
  exact (k _ hr ha).conjugate hs hx hy

end TopologyByExample.FixedPointIndex.Cancellation
