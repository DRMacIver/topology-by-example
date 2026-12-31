/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Cochain

/-!
# Exactness in incidence notation

When the two steps in each marked square commute, vertex differences
are closed. The reverse inclusion is precisely the potential property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical.Steps

variable {α : Type*} {s : Steps α} {q : Marks α}

/-- Each marked square has its four sides in the usual order. -/
structure Genuine (s : Steps α) (q : Marks α) : Prop where
  move : ∀ ⦃i x⦄, q i x → ∀ j, j ≠ i → s j x ≠ x
  turn : ∀ ⦃i x⦄, q i x → s (nextAxis i) (s (prevAxis i) x) =
    s (prevAxis i) (s (nextAxis i) x)

open Classical in
/-- Extend a potential to the full array of sites. -/
def extend (s : Steps α) (q : Marks α) (p : Node s q → Bit) (x : α) : Bit :=
  if h : s.node q x then p ⟨x, h⟩ else 0

theorem extend_here (p : Node s q → Bit) (x : Node s q) :
    s.extend q p x.val = p x := by
  simp only [extend, x.property, ↓reduceDIte]

theorem chain (h : s.Genuine q) :
    LinearMap.range (s.d₀ q) ≤ LinearMap.ker (s.d₁ q) := by
  rintro _ ⟨p, rfl⟩
  rw [LinearMap.mem_ker]
  let P := s.extend q p
  have he : s.d₀ q p = fun e : Seg s q ↦ s.grad P e.val.1 e.val.2 := by
    ext e
    change p (s.start q e) + p (s.stop q e) = P (s.start q e).val + P (s.stop q e).val
    unfold P
    rw [extend_here, extend_here]
  ext b
  rw [he, d₁_restrict]
  change s.diff (nextAxis b.val.1) (s.diff (prevAxis b.val.1) P) b.val.2 +
    s.diff (prevAxis b.val.1) (s.diff (nextAxis b.val.1) P) b.val.2 = 0
  rw [s.diff_comm (h.turn b.property) P, bit_double]

theorem simple_iff :
    s.Simple q ↔ LinearMap.ker (s.d₁ q) ≤ LinearMap.range (s.d₀ q) := by
  constructor
  · intro hs f hf
    have he := LinearMap.mem_ker.mp hf
    obtain ⟨p, hp⟩ := hs (enlarge (s.edges q) f)
      (fun i x h ↦ congrFun he (⟨(i, x), h⟩ : Chosen q))
    refine ⟨fun x ↦ p x.val, ?_⟩
    ext e
    rw [d₀_apply, ← hp _ _ e.property, enlarge_here _ e.property]
  intro h f hf
  have he : (fun e : Seg s q ↦ f e.val.1 e.val.2) ∈ LinearMap.ker (s.d₁ q) := by
    rw [LinearMap.mem_ker]
    ext b
    rw [d₁_restrict]
    exact hf _ _ b.property
  obtain ⟨p, hp⟩ := h he
  refine ⟨s.extend q p, fun i x hx ↦ ?_⟩
  let e : Seg s q := ⟨(i, x), hx⟩
  change f i x = s.extend q p (s.start q e).val + s.extend q p (s.stop q e).val
  rw [extend_here, extend_here]
  exact (congrFun hp e).symm

end TopologyByExample.FixedPointIndex.Cubical.Steps
