/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Transpose
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Exactness on the boundary of a cubical solid

Restrict a curl to the interior faces after checking it vanishes on
the boundary. It is still divergence-free. Dual exactness supplies
a correction supported on interior edges, and primal exactness then
gives a potential restricting to the given boundary values.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical.Steps

variable {α : Type*}

variable {s : Steps α} {e q : Marks α}

theorem Complete.solve [Finite α] (hd : Complete s⁻¹ q e) {F : VectorBits α}
    (hs : Supported q F) (hf : s.divergence F = 0) :
    ∃ g, Supported e g ∧ s.curl g = F := by
  let := Fintype.ofFinite α
  apply s.exists_curl
  intro z hz
  obtain ⟨p, hp⟩ := hd z hz
  have he : pair z F = pair (grad s⁻¹ p) F := by
    apply Finset.sum_congr rfl
    intro i _
    apply Finset.sum_congr rfl
    intro x _
    by_cases h : q i x
    · rw [hp i x h]
    · rw [hs i x h, mul_zero, mul_zero]
  rw [he, ← pair_divergence, hf]
  simp only [scalar, Pi.zero_apply, mul_zero, Finset.sum_const_zero]

variable (s : Steps α) (k : α → Prop)

/-- Faces incident with at least one selected cube. -/
def faces : Marks α := fun i x ↦ k x ∨ k (s⁻¹ i x)

/-- Faces between two selected cubes. -/
def inner : Marks α := fun i x ↦ k x ∧ k (s⁻¹ i x)

/-- Faces incident with exactly one selected cube. -/
def front : Marks α := fun i x ↦ s.faces k i x ∧ ¬s.inner k i x

/-- Cubes with all coordinate squares properly represented. -/
def Squares : Prop := ∀ x, k x → ∀ i j, s i (s j x) = s j (s i x)

theorem back_forward (i : Axis) (x : α) : s⁻¹ i (s i x) = x :=
  (s i).symm_apply_apply x

theorem forward_back (i : Axis) (x : α) : s i (s⁻¹ i x) = x :=
  (s i).apply_symm_apply x

theorem extend_inner (hc : s.Squares k) {f : VectorBits α}
    (hf : ∀ i x, s.front k i x → s.curl f i x = 0) :
    ∃ F, Supported (s.inner k) F ∧ s.divergence F = 0 ∧
      ∀ i x, s.faces k i x → F i x = s.curl f i x := by
  classical
  let F : VectorBits α := fun i x ↦ if s.inner k i x then s.curl f i x else 0
  have hF : Supported (s.inner k) F := fun _ _ h ↦ by simp only [F, h, ↓reduceIte]
  have hm (i x) (h : s.faces k i x) : F i x = s.curl f i x := by
    by_cases h' : s.inner k i x
    · simp only [F, h', ↓reduceIte]
    exact (hF i x h').trans (hf i x ⟨h, h'⟩).symm
  refine ⟨F, hF, ?_, hm⟩
  ext x
  by_cases h : k x
  · refine Eq.trans ?_ (s.div_curl (hc x h) f)
    apply Finset.sum_congr rfl
    intro i _
    have h' : s.faces k i (s i x) := Or.inr (by rw [s.back_forward]; exact h)
    rw [diff, diff, hm i x (.inl h), hm i _ h']
  · apply Finset.sum_eq_zero
    intro i _
    have h' : ¬s.inner k i (s i x) := fun hu ↦ h (by simpa only [back_forward] using hu.2)
    rw [diff, hF i x (fun ht ↦ h ht.1), hF i _ h', add_zero]

theorem boundary_complete [Finite α] {u b : Marks α}
    (hc : s.Squares k) (hp : s.Complete u (s.faces k)) (hd : Complete s⁻¹ (s.inner k) e)
    (hb : ∀ i x, b i x → u i x ∧ ¬e i x) :
    s.Complete b (s.front k) := by
  intro f hf
  obtain ⟨F, hF, hv, he⟩ := s.extend_inner k hc hf
  obtain ⟨g, hg, hg'⟩ := hd.solve hF hv
  have ht (i x) (h : s.faces k i x) : s.curl (f + g) i x = 0 := by
    rw [curl_add, Pi.add_apply, Pi.add_apply, hg', he i x h, bit_double]
  obtain ⟨p, hp⟩ := hp (f + g) ht
  refine ⟨p, fun i x h ↦ ?_⟩
  have hb' := hb i x h
  simpa only [Pi.add_apply, hg i x hb'.2, add_zero] using hp i x hb'.1

assert_standard_axioms boundary_complete

end TopologyByExample.FixedPointIndex.Cubical.Steps
