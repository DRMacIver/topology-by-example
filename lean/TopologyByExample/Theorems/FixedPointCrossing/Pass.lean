/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCrossing.Guide
public import TopologyByExample.Theorems.FixedPointCrossing.Motion
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Passing a single contact without creating a fixed point

First free the guide, then push the graph just past the stationary
set inside the resulting neighbourhood. The rest of the motion has
no contacts and can be achieved by conjugation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Crossing

local notation "V" => ℝ × ℝ × ℝ

variable {X : Type} [MetricSpace X] {e : V → X} {a b h t : ℝ}
  {l m r : ℝ → ℝ} {O B C : Set X} {f : X ≃ₜ X}

/-- Two motions precomposed and postcomposed with the original map
realise the prescribed pointwise change on its image. -/
def Realized (f : X ≃ₜ X) (O C B : Set X) (e : V → X) (a b : ℝ)
    (l r : ℝ → ℝ) : Prop :=
  ∃ pre post : Isotopy X, Supported pre O ∧ Supported post O ∧
    (∀ x, post.map 1 (f (pre.map 1 x)) = x ↔ f x = x) ∧
    EqOn (pre.map 1) id C ∧ EqOn (post.map 1) id B ∧
    ∀ s ∈ Icc a b, post.map 1 (e (s, 0, l s)) = e (s, 0, r s)

/-- Chain a first postcomposition with any subsequent realisation. -/
theorem Realized.after {J : Isotopy X} (h : Realized (f.trans (J.map 1)) O C B e a b m r)
    (hJ : Supported J O) (hfix : ∀ x, J.map 1 (f x) = x ↔ f x = x)
    (hB : EqOn (J.map 1) id B)
    (hstep : ∀ s ∈ Icc a b, J.map 1 (e (s, 0, l s)) = e (s, 0, m s)) :
    Realized f O C B e a b l r := by
  obtain ⟨P, Q, hP, hQ, hf, hc, hb, he⟩ := h
  refine ⟨P, J.trans Q, hP, hJ.trans hQ, fun x ↦ (hf x).trans (hfix x), hc,
    fun x hx ↦ (congrArg (Q.map 1) (hB hx)).trans (hb hx), fun s hs ↦ ?_⟩
  exact (congrArg (Q.map 1) (hstep s hs)).trans (he s hs)

/-- A strip missing the source allows the graph to move by conjugation. -/
private theorem finish {g : X ≃ₜ X} (H : Setup f O C B e a b l r) (h : Heights a b m r)
    (hm : ∀ s ∈ Icc a b, l s ≤ m s) (hg : ∀ x ∈ O, g x ≠ x)
    (ha : Disjoint (strip e a b m r) C) : Realized g O C B e a b m r := by
  have ho := (H.source.union H.obstacle).isClosed.isOpen_compl
  have hs : strip e a b m r ⊆ strip e a b l r := by
    rintro _ ⟨s, hs, z, hz, rfl⟩
    exact ⟨s, hs, z, ⟨(hm s hs).trans hz.1, hz.2⟩, rfl⟩
  have ht (s) (hs' : s ∈ Icc a b) (hlt : m s < r s) (z) (hz : z ∈ Icc (m s) (r s)) :
      e (s, 0, z) ∈ (C ∪ B)ᶜ := by
    rintro (hc | hb)
    · exact disjoint_left.mp ha ⟨s, hs', z, hz, rfl⟩ hc
    exact H.clear s hs' ((hm _ hs').trans_lt hlt) z
      ⟨(hm _ hs').trans hz.1, hz.2⟩ hb
  obtain ⟨K, hK, hk, he⟩ := h.motion H.chart H.patch (hs.trans H.inside) ho ht
  refine ⟨K.inverse, K, hK.inverse, hK, hK.conjugate hg, fun x hx ↦ ?_, fun x hx ↦ ?_, he⟩
  · exact Isotopy.inverse_mem_supportedIn hk 1 x (fun h ↦ h (Or.inl hx))
  exact hk 1 x (fun h ↦ h (Or.inr hx))

/-- A slide missing the compactum keeps all fixed points unchanged. -/
theorem Setup.avoid (H : Setup f O C B e a b l r) (ha : Disjoint (strip e a b l r) C) :
    Realized f O C B e a b l r :=
  finish H H.heights (fun _ _ ↦ le_rfl) H.free ha

/-- Move the graph through a single point of the compactum. The image
of that point must differ from the starting point on this vertical
line. No local straightness of the compactum is required. -/
theorem Setup.pass [LocallyCompactSpace X] (H : Setup f O C B e a b l r)
    (ht : t ∈ Icc a b) (hh : h ∈ Ioo (l t) (r t))
    (hc : strip e a b l r ∩ C ⊆ {e (t, 0, h)})
    (hne : f (e (t, 0, h)) ≠ e (t, 0, l t)) :
    Realized f O C B e a b l r := by
  obtain ⟨J, hJ, hjc, hjf, U, hu, hU, _, hdis⟩ := H.prepare ht hh hc hne
  obtain ⟨m, h₁, h₂, hmt, hsub⟩ := H.heights.middle H.chart.continuous hu ht hU hh
  have hs : strip e a b l m ⊆ strip e a b l r := by
    rintro _ ⟨s, hs, z, hz, rfl⟩
    exact ⟨s, hs, z, ⟨hz.1, hz.2.trans (h₂.order _ hs)⟩, rfl⟩
  have hv (s) (hs' : s ∈ Icc a b) (hlt : l s < m s) (z) (hz : z ∈ Icc (l s) (m s)) :
      e (s, 0, z) ∈ U \ B :=
    ⟨hsub s hs' hlt ⟨z, hz, rfl⟩, H.clear s hs' (hlt.trans_le (h₂.order s hs'))
      z ⟨hz.1, hz.2.trans (h₂.order s hs')⟩⟩
  obtain ⟨K, hK, hk, he⟩ := h₁.motion H.chart H.patch (hs.trans H.inside)
    (hu.sdiff H.obstacle.isClosed) hv
  have hk' : K ∈ Isotopy.supportedIn U := fun t x hx ↦ hk t x fun h ↦ hx h.1
  let g := f.trans ((J.trans K).map 1)
  have hg (x) : g x = x ↔ f x = x := (preserves hk' hdis x).trans (hjf x)
  have haway : Disjoint (strip e a b m r) C := by
    apply disjoint_left.mpr
    rintro _ ⟨s, hs', z, hz, rfl⟩ hx
    have heq : e (s, 0, z) = e (t, 0, h) :=
      hc ⟨⟨s, hs', z, ⟨(h₁.order _ hs').trans hz.1, hz.2⟩, rfl⟩, hx⟩
    obtain rfl : s = t := congrArg Prod.fst (H.chart.injective heq)
    obtain rfl : z = h := congrArg (fun p : V ↦ p.2.2) (H.chart.injective heq)
    exact hmt.not_ge hz.1
  have hrest := finish (g := g) H h₂ h₁.order (fun x hx he ↦ H.free x hx ((hg x).mp he)) haway
  have hj (y) (hy : y ∈ edge e a b l ∪ B) : J.map 1 y = y := by
    rw [← H.image] at hy
    obtain ⟨x, hx, rfl⟩ := hy
    exact hjc _ hx
  refine Realized.after hrest (hJ.trans hK) hg (fun x hx ↦ ?_) (fun s hs' ↦ ?_)
  · exact (congrArg (K.map 1) (hj x (Or.inr hx))).trans (hk 1 x fun h ↦ h.2 hx)
  exact (congrArg (K.map 1) (hj _ (Or.inl ⟨s, hs', rfl⟩))).trans (he s hs')

assert_standard_axioms Setup.avoid
assert_standard_axioms Setup.pass

end TopologyByExample.FixedPointIndex.Crossing
