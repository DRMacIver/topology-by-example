/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Skeleton

/-!
# Dimension and uniqueness down to a given level

The two preparation conditions descend one dimension at a time.
Removing intersections with the complementary skeleton extends the
dimension bound, then a subdivision extends uniqueness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Sweep.Grid

variable {m : ℕ} {P Q : Grid m}

/-- Dimension and uniqueness requirements, imposed above possibly
different cut-offs during the downward induction. -/
structure Depth (P Q : Grid m) (H : E m → E m) (k l : ℕ) : Prop where
  /-- Contact requires complementary dimensions. -/
  dim : ∀ {p q A B}, k ≤ p → A ∈ P.cell p → B ∈ Q.cell q →
    Contact H A B → m + 1 ≤ p + q
  /-- A patch can have at most one complementary forbidden partner. -/
  unique : ∀ {p q A B C}, l ≤ p → A ∈ P.cell p → B ∈ Q.cell q → C ∈ Q.cell q →
    p + q = m + 1 → 2 ≤ p → p < m → Contact H A B → Contact H A C → B = C

variable {H H' : E m → E m} {k l : ℕ}

theorem Depth.top (P Q : Grid m) (H : E m → E m) : P.Depth Q H (m + 1) (m + 1) where
  dim h ha := ((Nat.not_succ_le_self m) (h.trans (P.dim ha))).elim
  unique h ha := ((Nat.not_succ_le_self m) (h.trans (P.dim ha))).elim

theorem Depth.inherit (h : P.Depth Q H k l)
    (h' : ∀ {p q A B}, A ∈ P.cell p → B ∈ Q.cell q → Contact H' A B → Contact H A B) :
    P.Depth Q H' k l where
  dim hp ha hb hc := h.dim hp ha hb (h' ha hb hc)
  unique hp ha hb hc he hp' hp'' h₁ h₂ :=
    h.unique hp ha hb hc he hp' hp'' (h' ha hb h₁) (h' ha hc h₂)

theorem Depth.lower (h : P.Depth Q H (k + 1) l) (hk : k ≤ m)
    (hd : Disjoint (H '' (base m '' P.skeleton k)) (base m '' Q.skeleton (m - k))) :
    P.Depth Q H k l := by
  refine ⟨fun {p q A B} hp ha hb hc ↦ ?_, h.unique⟩
  rcases hp.eq_or_lt with rfl | h'
  · by_contra h'
    obtain ⟨x, hx, y, hy, he⟩ := hc
    refine disjoint_left.mp hd (mem_image_of_mem H
      (mem_image_of_mem (base m) (mem_skeleton ha le_rfl hx))) ?_
    exact ⟨y, mem_skeleton hb (by omega) hy, he.symm⟩
  exact h.dim h' ha hb hc

/-- At the first complementary dimension, meeting different target
patches requires two source points a uniformly positive distance apart. -/
theorem Depth.separation (h : P.Depth Q H k l) (hH : Continuous H)
    {q : ℕ} (he : k + q = m + 1) :
    ∃ δ > 0, ∀ A ∈ P.cell k, ∀ B ∈ Q.cell q, ∀ C ∈ Q.cell q,
      ∀ x ∈ A, ∀ y ∈ A, H (x, 0) ∈ base m '' B → H (y, 0) ∈ base m '' C →
        dist x y < δ → B = C := by
  let D (B : Set (V m)) := carrier (P.cell k) ∩ ((H ∘ base m) ⁻¹' (base m '' B))
  have hc (B) (hb : B ∈ Q.cell q) : IsCompact (D B) := by
    have hu := (base m).continuous_of_finiteDimensional
    exact (compact_carrier (P := P) (Subset.refl (P.cell k))).inter_right
      (((Q.compact hb).image hu).isClosed.preimage (hH.comp hu))
  obtain ⟨δ, hδ, hgap⟩ := Cancellation.simultaneous_gap (Q.finite q) (Q.finite q) hc hc
  refine ⟨δ, hδ, fun A ha B hb C hc x hx y hy hx' hy' hxy ↦ ?_⟩
  by_contra hne
  have hd : Disjoint (D B) (D C) := by
    rw [disjoint_left]
    intro z hz hz'
    obtain ⟨U, hu, huz⟩ := mem_iUnion₂.mp hz.1
    obtain ⟨w, hw, hw'⟩ := hz.2
    obtain ⟨w', hwc, hw''⟩ := hz'.2
    obtain rfl : w = w' := congrArg Prod.fst (hw'.trans hw''.symm)
    obtain ⟨j, hj, V, hv, hvw⟩ := Q.lower hb hc hne _ hw hwc
    have := h.dim le_rfl hu hv ⟨z, huz, w, hvw, hw'.symm⟩
    omega
  exact hxy.not_ge (hgap B hb C hc hd x ⟨mem_biUnion ha hx, hx'⟩ y ⟨mem_biUnion ha hy, hy'⟩)

theorem Contact.subset {A B C : Set (V m)} (h : Contact H A B) (hac : A ⊆ C) :
    Contact H C B := by
  obtain ⟨x, hx, hy⟩ := h
  exact ⟨x, hac hx, hy⟩

/-- Subdivide only at an intermediate dimension, precisely the case
where the uniqueness requirement is active. -/
theorem Depth.refine {𝒢 : Set (Grid m)} (h : P.Depth Q H k (k + 1))
    (hH : Continuous H) (hP : P ∈ 𝒢) (hr : Refinable 𝒢) :
    ∃ R ∈ 𝒢, R.Depth Q H k k := by
  by_cases hk : 2 ≤ k ∧ k < m
  · obtain ⟨δ, hδ, hgap⟩ := h.separation hH (q := m + 1 - k) (by omega)
    obtain ⟨R, hR, he, hs, hd⟩ := hr P hP k hk.1 hk.2 δ hδ
    refine ⟨R, hR, ⟨fun {p q A B} hp ha hb hc ↦ ?_,
      fun {p q A B C} hp ha hb hc heq hp' hp'' h₁ h₂ ↦ ?_⟩⟩
    · rcases hp.eq_or_lt with rfl | hp
      · obtain ⟨A', ha', hsub⟩ := hs A ha
        exact h.dim le_rfl ha' hb (hc.subset hsub)
      rw [he p hp] at ha
      exact h.dim hp.le ha hb hc
    · rcases hp.eq_or_lt with rfl | hp
      · have : q = m + 1 - k := by omega
        subst q
        obtain ⟨A', ha', hsub⟩ := hs A ha
        obtain ⟨x, hx, u, hu, hu'⟩ := h₁
        obtain ⟨y, hy, v, hv, hv'⟩ := h₂
        exact hgap A' ha' B hb C hc x (hsub hx) y (hsub hy)
          ⟨u, hu, hu'.symm⟩ ⟨v, hv, hv'.symm⟩ (hd A ha x hx y hy)
      rw [he p hp] at ha
      exact h.unique hp ha hb hc heq hp' hp'' h₁ h₂
  refine ⟨P, hP, ⟨h.dim, fun {p q A B C} hp ha hb hc he hp' hp'' h₁ h₂ ↦ ?_⟩⟩
  exact h.unique (by omega) ha hb hc he hp' hp'' h₁ h₂

end TopologyByExample.FixedPointIndex.Sweep.Grid
