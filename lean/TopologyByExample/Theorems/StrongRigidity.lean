/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homotopy.HSpaces
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.TinyBundle050

/-!
# Strongly rigid spaces and H-space structures

A space is *strongly rigid* here if every continuous self-map is constant or the identity.

## Main statements

* `TopologyByExample.StrongRigidity.subsingleton_of_countable_of_isPreconnected`: a countable
  preconnected metrizable set has at most one point.
* `TopologyByExample.StrongRigidity.eq_const_or_eq_id_of_widelyConnected`: a continuous self-map
  of a widely connected metric space that is, outside a countable set, either valued in a fixed
  countable set or the identity, is constant or the identity.
* `TopologyByExample.StrongRigidity.not_admitsHSpaceStructure`: a totally path disconnected space
  with at least three points whose continuous self-maps are constant or the identity admits no
  H-space structure.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Metric

namespace TopologyByExample.StrongRigidity

section Metric

variable {X : Type*} [MetricSpace X]

/-- A countable preconnected subset of a metric space has at most one point. -/
theorem subsingleton_of_countable_of_isPreconnected {s : Set X} (hs : s.Countable)
    (hc : IsPreconnected s) : s.Subsingleton :=
  hs.isTotallyDisconnected s subset_rfl hc

/-- **Lemma W.** Let `X` be a widely connected metric space and `f : X → X` continuous. If outside
a countable set `E` every value of `f` lies in a fixed countable set `Q` or is a fixed point,
then `f` is constant or the identity. -/
theorem eq_const_or_eq_id_of_widelyConnected [WidelyConnectedSpace X] {f : X → X}
    (hf : Continuous f) {Q E : Set X} (hQ : Q.Countable) (hE : E.Countable)
    (h : ∀ z ∉ E, f z ∈ Q ∨ f z = z) : (∃ c, f = fun _ ↦ c) ∨ f = id := by
  rcases isEmpty_or_nonempty X with hX | ⟨⟨x₀⟩⟩
  · exact Or.inr (funext fun x ↦ (hX.false x).elim)
  set F : Set X := {x | f x = x} with hFdef
  have hFc : IsClosed F := isClosed_eq hf continuous_id
  -- the image of the complement of the fixed point set is countable
  have hC : (f '' Fᶜ).Countable := by
    refine (hQ.union (hE.image f)).mono ?_
    rintro _ ⟨z, hz, rfl⟩
    by_cases hzE : z ∈ E
    · exact Or.inr ⟨z, hzE, rfl⟩
    · exact Or.inl ((h z hzE).resolve_right hz)
  have hconst : (range f).Subsingleton → ∃ c, f = fun _ ↦ c := fun hs ↦
    ⟨f x₀, funext fun x ↦ hs (mem_range_self x) (mem_range_self x₀)⟩
  have hpre : IsPreconnected (range f) := isPreconnected_range hf
  by_cases hF : F.Nonempty
  · -- the values off the fixed point set are fixed points
    have hCF : f '' Fᶜ ⊆ F := by
      rintro _ ⟨z₀, hz₀, rfl⟩
      by_contra hq
      have hδ : 0 < infDist (f z₀) F := (hFc.notMem_iff_infDist_pos hF).mp hq
      obtain ⟨r, hr, hrC⟩ : ∃ r ∈ Ioo (0 : ℝ) (infDist (f z₀) F / 2),
          r ∉ (fun c ↦ dist (f z₀) c) '' (f '' Fᶜ) := by
        by_contra hcon
        push Not at hcon
        have hcnt : (Ioo (0 : ℝ) (infDist (f z₀) F / 2)).Countable :=
          (hC.image _).mono fun r hr ↦ hcon r hr
        have := Cardinal.Real.Ioo_countable_iff.mp hcnt
        linarith
      have hFfar : ∀ x ∈ F, r < dist x (f z₀) := fun x hx ↦ by
        have := infDist_le_dist_of_mem (x := f z₀) hx
        rw [dist_comm] at this
        linarith [hr.2]
      have hceq : f ⁻¹' closedBall (f z₀) r = f ⁻¹' ball (f z₀) r := by
        ext x
        simp only [mem_preimage, mem_closedBall, mem_ball]
        refine ⟨fun hx ↦ lt_of_le_of_ne hx fun heq ↦ ?_, fun hx ↦ hx.le⟩
        have hxF : x ∉ F := fun hxF ↦ by
          have h' : f x = x := hxF
          have := hFfar x hxF
          rw [h'] at hx
          linarith
        exact hrC ⟨f x, ⟨x, hxF, rfl⟩, (dist_comm (f z₀) (f x)).trans heq⟩
      have hclopen : IsClopen (f ⁻¹' ball (f z₀) r) :=
        ⟨hceq ▸ isClosed_closedBall.preimage hf, isOpen_ball.preimage hf⟩
      rcases isClopen_iff.mp hclopen with he | hu
      · have : z₀ ∈ f ⁻¹' ball (f z₀) r := by
          simpa using hr.1
        rw [he] at this
        exact this
      · obtain ⟨x₁, hx₁⟩ := hF
        have h1 : x₁ ∈ f ⁻¹' ball (f z₀) r := by rw [hu]; trivial
        have h2 : f x₁ = x₁ := hx₁
        simp only [mem_preimage, mem_ball, h2] at h1
        linarith [hFfar x₁ hx₁]
    have hrange : range f = F := by
      refine subset_antisymm ?_ fun x hx ↦ ⟨x, hx⟩
      rintro _ ⟨x, rfl⟩
      by_cases hx : x ∈ F
      · have h' : f x = x := hx
        rw [h']
        exact hx
      · exact hCF ⟨x, hx, rfl⟩
    by_cases hs : (range f).Subsingleton
    · exact Or.inl (hconst hs)
    · have hd := WidelyConnectedSpace.dense_of_preconnected _ hpre hs
      rw [hrange] at hd
      have hFu : F = univ := by
        rw [← hFc.closure_eq]
        exact hd.closure_eq
      exact Or.inr (funext fun x ↦ by
        have : x ∈ F := hFu ▸ mem_univ x
        exact this)
  · -- no fixed points: the range is countable
    have hcnt : (range f).Countable := hC.mono (by
      rintro _ ⟨x, rfl⟩
      exact ⟨x, fun hxF ↦ hF ⟨x, hxF⟩, rfl⟩)
    exact Or.inl (hconst (subsingleton_of_countable_of_isPreconnected hcnt hpre))

end Metric

section HSpace

variable {X : Type*} [TopologicalSpace X]

/-- In a totally path disconnected space a map homotopic to the identity relative to a point is
the identity. -/
theorem HomotopyRel.apply_eq_of_totallyPathDisconnected [TotallyPathDisconnectedSpace X] {e : X}
    {f : C(X, X)} (H : f.HomotopyRel (ContinuousMap.id X) {e}) (x : X) : f x = x := by
  apply TotallyPathDisconnectedSpace.eq_of_joined
  exact ⟨{
    toFun := fun t ↦ H (t, x)
    continuous_toFun := H.continuous.comp (continuous_id.prodMk continuous_const)
    source' := H.apply_zero x
    target' := H.apply_one x }⟩

/-- If every continuous self-map of `X` is constant or the identity and `X` has three points,
there is no continuous multiplication with a strict two-sided unit. -/
theorem no_unital_multiplication
    (h3 : ∃ x y z : X, x ≠ y ∧ y ≠ z ∧ x ≠ z)
    (hrig : ∀ f : X → X, Continuous f → (∃ c, f = fun _ ↦ c) ∨ f = id)
    (u : X) (m : C(X × X, X)) (hu : ∀ y, m (u, y) = y ∧ m (y, u) = y) : False := by
  have h : ∃ x y : X, x ≠ u ∧ y ≠ u ∧ x ≠ y := by
    obtain ⟨a, b, c, hab, hbc, hac⟩ := h3
    by_cases hua : u = a
    · exact ⟨b, c, fun h ↦ hab (hua.symm.trans h.symm), fun h ↦ hac (hua.symm.trans h.symm), hbc⟩
    by_cases hub : u = b
    · exact ⟨a, c, fun h ↦ hab (h.trans hub), fun h ↦ hbc (hub.symm.trans h.symm), hac⟩
    · exact ⟨a, b, fun h ↦ hua h.symm, fun h ↦ hub h.symm, hab⟩
  obtain ⟨x, y, hx, hy, hxy⟩ := h
  have hl : m (x, y) = x := by
    rcases hrig _ (m.continuous.comp (continuous_const.prodMk continuous_id) :
        Continuous fun z ↦ m (x, z)) with ⟨c, hc⟩ | he
    · exact (congrFun hc y).trans ((congrFun hc u).symm.trans (hu x).2)
    · exact (hx ((hu x).2.symm.trans (congrFun he u))).elim
  rcases hrig _ (m.continuous.comp (continuous_id.prodMk continuous_const) :
      Continuous fun z ↦ m (z, y)) with ⟨c, hc⟩ | he
  · exact hxy (hl.symm.trans ((congrFun hc x).trans ((congrFun hc u).symm.trans (hu y).1)))
  · exact hy ((hu y).1.symm.trans (congrFun he u))

/-- A totally path disconnected space with at least three points, all of whose continuous
self-maps are constant or the identity, admits no H-space structure. -/
theorem not_admitsHSpaceStructure [TotallyPathDisconnectedSpace X]
    (h3 : ∃ x y z : X, x ≠ y ∧ y ≠ z ∧ x ≠ z)
    (hrig : ∀ f : X → X, Continuous f → (∃ c, f = fun _ ↦ c) ∨ f = id) :
    ¬AdmitsHSpaceStructure X := by
  rintro ⟨⟨H⟩⟩
  exact no_unital_multiplication h3 hrig H.e H.hmul fun y ↦
    ⟨HomotopyRel.apply_eq_of_totallyPathDisconnected H.eHmul y,
      HomotopyRel.apply_eq_of_totallyPathDisconnected H.hmulE y⟩

end HSpace

end TopologyByExample.StrongRigidity
