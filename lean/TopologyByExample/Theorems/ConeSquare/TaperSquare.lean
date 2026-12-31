/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConeSquare.Zero
import TopologyByExample.Theorems.ConeSquare.Rotate
import TopologyByExample.Theorems.ConeSquare.Shrink

/-!
# A square homeomorphic to the Hilbert cube

Start with a Hilbert cube factor and let the cube fibres vanish over a
distinguished point. If the pair of distinguished points is a Z-point,
the square is a Hilbert cube. We first collapse only the fibre over the
pair, then the separate fibres over the two axes. Crossed rotations
shrink this second quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.ConeSquare.Taper

attribute [local instance] cubeMetric

private theorem moves {X : Type*} [TopologicalSpace X] {h : X → I}
    (hh : Continuous h) (n : ℕ) {δ : ℝ} (hδ : 0 < δ) :
    ∃ f : X × X → Q × Q ≃ₜ Q × Q, Continuous (fun z : Domain X ↦ f z.1 z.2) ∧
      (∀ (x : X × X) q, δ ≤ (h x.1 : ℝ) → Agree n (f x q).1 q.1) ∧
      (∀ (x : X × X) q, δ ≤ (h x.2 : ℝ) → Agree n (f x q).2 q.2) ∧
      ∀ (x : X × X) q r, δ ≤ (joint h x : ℝ) →
        (h x.1 = 0 ∨ q.1 = r.1) → (h x.2 = 0 ∨ q.2 = r.2) →
        Agree n (f x q).1 (f x r).1 ∧ Agree n (f x q).2 (f x r).2 := by
  have hc : Continuous (fun z : Domain X ↦ (h z.1.1, h z.1.2, z.2)) :=
    (hh.comp continuous_fst.fst).prodMk ((hh.comp continuous_fst.snd).prodMk continuous_snd)
  have he := (continuous_rotate n hδ).comp hc
  exact ⟨fun x ↦ rotate n hδ (h x.1) (h x.2), he, fun x q hx ↦ rotate_fst n hδ hx (h x.2) q,
    fun x q hx ↦ rotate_snd n hδ hx (h x.1) q, fun x q r hx ↦
      rotate_fibres (a := h x.1) (b := h x.2) n hδ q r hx⟩

private theorem shrink_axes {X : Type*} [MetricSpace X] [CompactSpace X]
    {h : X → I} (hh : Continuous h) {p : Taper (joint h) → Taper h × Taper h}
    (hp : ∀ z, p (pack h z) = out h z) : SmallFibres p := by
  intro ε hε
  obtain ⟨m, δ₁, h₁, ho⟩ := out_bound h hε
  obtain ⟨k, δ₂, h₂, hb⟩ := pack_bound hh hε
  let n := max m k
  let δ := min δ₁ δ₂
  have hδ : 0 < δ := lt_min h₁ h₂
  obtain ⟨f, hf, hf₁, hf₂, hk⟩ := moves hh n hδ
  obtain ⟨e, he⟩ := pack_move hh f hf
  refine ⟨e, fun z ↦ ?_, fun z w hzw ↦ ?_⟩
  · obtain ⟨⟨x, q⟩, rfl⟩ := pack_surjective h z
    rw [he, hp, hp]
    refine ho x (f x q) q ?_ ?_
    · rcases lt_or_ge (h x.1 : ℝ) δ with hx | hx
      · exact .inl (hx.trans_le (min_le_left _ _))
      · exact .inr ((hf₁ x q hx).mono (le_max_left _ _))
    · rcases lt_or_ge (h x.2 : ℝ) δ with hx | hx
      · exact .inl (hx.trans_le (min_le_left _ _))
      · exact .inr ((hf₂ x q hx).mono (le_max_left _ _))
  · obtain ⟨⟨x, q⟩, rfl⟩ := pack_surjective h z
    obtain ⟨⟨y, r⟩, rfl⟩ := pack_surjective h w
    rw [hp, hp, out_eq] at hzw
    obtain ⟨heq, hx, hy⟩ := hzw
    change x = y at heq
    subst y
    rw [he, he]
    apply hb x (f x q) (f x r)
    rcases lt_or_ge (joint h x : ℝ) δ with ht | ht
    · exact .inl (ht.trans_le (min_le_right _ _))
    · obtain ⟨ha, hb'⟩ := hk x q r ht hx hy
      exact .inr ⟨ha.mono (le_max_right _ _), hb'.mono (le_max_right _ _)⟩

/-- Let the cube fibres over a compact metrizable Hilbert cube factor
vanish at a single point. If the pair of these points is a Z-set in the
square of the base, the square of the total space is a Hilbert cube. -/
theorem square {X : Type*} [TopologicalSpace X] [MetrizableSpace X] [CompactSpace X]
    {h : X → I} (hh : Continuous h) (hX : IsFactor X) {v : X}
    (he : ∀ x, h x = 0 ↔ x = v) (hz : Unknot.IsZSet ({(v, v)} : Set (X × X))) :
    IsCube (Taper h × Taper h) := by
  let := metrizableSpaceMetric X
  have : CompactSpace (Taper h) := compact hh
  have : CompactSpace (Taper (joint h)) := compact (continuous_joint hh)
  have he' (x : X × X) : joint h x = 0 ↔ x = (v, v) := by
    rw [joint_zero, he, he, Prod.ext_iff]
  have hm := isCube (continuous_joint hh) (hX.prod hX) he' hz
  obtain ⟨p, hp, hs, hk⟩ := quotient hh
  obtain ⟨e⟩ := (shrink_axes hh hk).homeomorphic hp hs
  exact hm.of_homeomorph e.symm

end TopologyByExample.ConeSquare.Taper
