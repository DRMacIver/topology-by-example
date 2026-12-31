/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointRelativeSquare
import Mathlib.Topology.UrysohnsLemma
import Mathlib.Topology.Maps.Proper.Basic

/-!
# Making the moving tracks of an arc homotopy miss a second arc

When every initial contact lies on a track already contained in the
desired chart, keep a neighbourhood of the contacts stationary. On the
remaining compact part, use relative avoidance on the parameter square.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ} {X : Type} [MetricSpace X]
local notation "V" => (Fin m → ℝ)

/-- The parameters whose whole track is contained in an open set form
an open set. -/
theorem isOpen_tracks {P : Type} [TopologicalSpace P] {f : I × P → X} (hf : Continuous f)
    {U : Set X} (ho : IsOpen U) : IsOpen {x | ∀ t, f (t, x) ∈ U} := by
  have h := isClosedMap_snd_of_compactSpace _ (ho.isClosed_compl.preimage hf)
  have heq : {x | ∀ t, f (t, x) ∈ U} = (Prod.snd '' (f ⁻¹' Uᶜ))ᶜ := by
    ext x
    constructor
    · rintro hx ⟨⟨t, y⟩, hy, rfl⟩
      exact hy (hx t)
    · intro hx t
      by_contra h'
      exact hx ⟨(t, x), h', rfl⟩
  rw [heq]
  exact h.isOpen_compl

/-- Alter a homotopy of one arc into another arc's chart so that the
nonconstant tracks all lie in a compact subset of the complement of
the second arc. The end of each track still lies in the chart. -/
theorem move_tracks_off_arc (hm : 4 ≤ m) {v : V} {i : Fin m} (hv : v i = 0)
    (hn : ‖v‖ < 1) {e : V → X} (he : IsOpenEmbedding e)
    {f : I × I → X} (hf : Continuous f) (hf₁ : ∀ x, f (1, x) ∈ range e)
    (hc : ∀ x, f (0, x) ∈ range (chartArc e v) → ∀ t, f (t, x) ∈ range e) :
    ∃ (J : I → I → X) (K : Set X), IsCompact K ∧ K ⊆ (range (chartArc e v))ᶜ ∧
      (Continuous fun p : I × I ↦ J p.1 p.2) ∧ (∀ x, J 0 x = f (0, x)) ∧
      (∀ x, J 1 x ∈ range e) ∧ ∀ x, (∀ t, J t x = f (0, x)) ∨ ∀ t, J t x ∈ K := by
  let N := {x | ∀ t, f (t, x) ∈ range e}
  have hN : IsOpen N := isOpen_tracks hf he.isOpen_range
  let C := {x | f (0, x) ∈ range (chartArc e v)}
  have hC : IsClosed C := (isCompact_range (chartArc.continuous he v)).isClosed.preimage
    (hf.comp (continuous_const.prodMk continuous_id))
  obtain ⟨W, hW, hcw, hwn⟩ := normal_exists_closure_subset hC hN (fun x hx ↦ hc x hx)
  let A := (univ : Set I) ×ˢ Wᶜ
  let B := ({0} : Set I) ×ˢ (univ : Set I)
  have ha : IsClosed A := isClosed_univ.prod hW.isClosed_compl
  have hb : IsClosed B := isClosed_singleton.prod isClosed_univ
  have hab : ∀ p ∈ A ∩ B, f p ∉ range (chartArc e v) := by
    rintro ⟨t, x⟩ ⟨hp, hp'⟩ h
    obtain rfl : t = 0 := hp'.1
    exact hp.2 (hcw h)
  obtain ⟨g, hg, heq, hmiss, hstay⟩ := relative_square_off_arc hm hv hn he ha hb hf hab
  obtain ⟨β, h₀, h₁, hr⟩ := exists_continuous_zero_one_of_isClosed
    isClosed_closure hN.isClosed_compl (disjoint_left.mpr fun _ h h' ↦ h' (hwn h))
  let α (x : I) : I := ⟨β x, hr x⟩
  have hα : Continuous α := β.continuous.subtype_mk _
  let J (t x : I) := g (α x * t, x)
  have ht : Continuous fun p : I × I ↦ α p.2 * p.1 :=
    ((β.continuous.comp continuous_snd).mul
      (continuous_subtypeVal.comp continuous_fst)).subtype_mk _
  have hstart (x : I) : g (0, x) = f (0, x) := heq (show (0, x) ∈ B from ⟨rfl, mem_univ _⟩)
  refine ⟨J, g '' A, ha.isCompact.image hg, ?_, hg.comp (ht.prodMk continuous_snd),
    fun x ↦ ?_, fun x ↦ ?_, fun x ↦ ?_⟩
  · rintro _ ⟨p, hp, rfl⟩
    exact hmiss p hp
  · unfold J
    rw [mul_zero, hstart]
  · apply hstay
    by_cases hx : x ∈ N
    · exact hx _
    have ha' : α x = 1 := Subtype.ext (h₁ hx)
    rw [ha', one_mul]
    exact hf₁ x
  · by_cases hx : x ∈ W
    · left
      have ha' : α x = 0 := Subtype.ext (h₀ (subset_closure hx))
      intro t
      unfold J
      rw [ha', zero_mul, hstart]
    exact Or.inr fun t ↦ ⟨(α x * t, x), ⟨mem_univ _, hx⟩, rfl⟩

end TopologyByExample.FixedPointIndex
