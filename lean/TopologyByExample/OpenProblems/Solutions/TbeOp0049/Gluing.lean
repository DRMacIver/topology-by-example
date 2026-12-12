/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0049.TateBasic

/-!
# Gluing bounded representatives on finitely many squares

First match the ordinary cocycles across an overlap, using detection to produce
a primitive. Then split the difference of the two primitives on the overlap.
Adjust the cocycle on one side by a coboundary that vanishes on the overlap,
so the primitives themselves can be glued as well.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Schauder.Tate.Complex

variable {I : Type} (C : Complex I)

/-- A representative by an ordinary cocycle and a primitive on a family of squares. -/
structure Fits (Q : Finset (Set I)) (r : ℕ) (Φ : I → I → F) (f : I → F)
    (K : I → I → F) : Prop where
  /-- Twice the degree of the cocycle is bounded. -/
  f_bound : ∀ i, r < 2 * C.deg i → f i = 0
  /-- The total degree of the primitive is bounded. -/
  k_bound : ∀ i j, r < C.deg i + C.deg j → K i j = 0
  /-- The cocycle condition holds on each patch. -/
  cycle : ∀ s ∈ Q, ∀ i ∈ s, C.d f i = 0
  /-- The difference from the external square is the prescribed coboundary. -/
  eq : ∀ s ∈ Q, ∀ i ∈ s, ∀ j ∈ s, Φ i j = f i * f j + C.delta K i j

variable {C} {Q R : Finset (Set I)} {r u : ℕ} {Φ K L : I → I → F} {f g : I → F}

/-- Increase the degree allowance for a representative. -/
theorem Fits.mono (h : C.Fits Q r Φ f K) (hr : r ≤ u) : C.Fits Q u Φ f K :=
  ⟨fun i hi ↦ h.f_bound i (hr.trans_lt hi), fun i j hij ↦ h.k_bound i j (hr.trans_lt hij),
    h.cycle, h.eq⟩

/-- A coboundary adjustment of the representative. -/
def adjust (C : Complex I) (f t : I → F) (K : I → I → F) (i j : I) :=
  K i j + (t i * t j + C.d t i * t j) + f i * C.d t j

/-- The ordinary correction and its derivative fit within the given bound. -/
theorem Fits.adjust (h : C.Fits Q r Φ f K) (t : I → F)
    (ht : ∀ i, r < 2 * (C.deg i + 1) → t i = 0) :
    C.Fits Q r Φ (fun i ↦ f i + C.d t i) (C.adjust f t K) := by
  have hd (i : I) (hi : r < 2 * C.deg i) : C.d t i = 0 :=
    C.d_zero fun j hj ↦ ht j (by rw [C.lower i j hj]; exact hi)
  constructor
  · intro i hi
    rw [h.f_bound i hi, hd i hi, zero_add]
  · intro i j hij
    rw [Complex.adjust, h.k_bound i j hij]
    by_cases hi : r < 2 * C.deg i
    · rw [h.f_bound i hi, hd i hi, ht i (by omega)]
      simp
    rw [ht j (by omega), hd j (by omega)]
    simp
  · intro s hs i hi
    rw [C.d_add, C.d_d, add_zero, h.cycle s hs i hi]
  · intro s hs i hi j hj
    unfold Complex.adjust
    let T := fun i j ↦ t i * t j + C.d t i * t j
    rw [C.delta_add (fun x y ↦ K x y + T x y) (fun x y ↦ f x * C.d t y),
      C.delta_add K T, C.delta_mul, C.d_d, h.cycle s hs i hi, h.eq s hs i hi j hj]
    unfold T
    rw [C.delta_primitive]
    grind

/-- Changing a primitive by a coboundary preserves its defining equation. -/
theorem Fits.perturb (h : C.Fits Q r Φ f K) (L : I → I → F)
    (hL : ∀ i j, r < C.deg i + C.deg j + 1 → L i j = 0) :
    C.Fits Q r Φ f (fun i j ↦ K i j + C.delta L i j) := by
  refine ⟨h.f_bound, ?_, h.cycle, ?_⟩
  · intro i j hij
    have h₁ : C.d (fun x ↦ L x j) i = 0 :=
      C.d_zero fun x hx ↦ hL x j (by have := C.lower i x hx; omega)
    have h₂ : C.d (L i) j = 0 :=
      C.d_zero fun y hy ↦ hL i y (by have := C.lower j y hy; omega)
    rw [h.k_bound i j hij, delta, h₁, h₂, hL i j (by omega), hL j i (by omega)]
    simp
  · intro s hs i hi j hj
    rw [C.delta_add, C.delta_delta, add_zero, h.eq s hs i hi j hj]

/-- On a common family, two ordinary representatives differ by a coboundary. -/
theorem Fits.match_cocycles (h : C.Fits Q r Φ f K) (h' : C.Fits R r Φ g L)
    {Good : Set I → Prop} (hinj : C.Detects Good)
    (P : Finset (Set I)) (hP : ∀ s ∈ P, Good s)
    (hsub : ∀ s ∈ P, ∃ a ∈ Q, ∃ b ∈ R, s ⊆ a ∩ b) :
    ∃ f' K', C.Fits Q r Φ f' K' ∧ ∀ s ∈ P, ∀ i ∈ s, f' i = g i := by
  let M := fun i j ↦ (K i j + L i j) + f i * g j
  have hd (s) (hs : s ∈ P) (i) (hi : i ∈ s) : C.d (fun x ↦ f x + g x) i = 0 := by
    obtain ⟨a, ha, b, hb, hs'⟩ := hsub s hs
    rw [C.d_add, h.cycle a ha i (hs' hi).1, h'.cycle b hb i (hs' hi).2, zero_add]
  have he (s) (hs : s ∈ P) (i) (hi : i ∈ s) (j) (hj : j ∈ s) :
      (f i + g i) * (f j + g j) = C.delta M i j := by
    obtain ⟨a, ha, b, hb, hs'⟩ := hsub s hs
    have ha' := h.eq a ha i (hs' hi).1 j (hs' hj).1
    have hb' := h'.eq b hb i (hs' hi).2 j (hs' hj).2
    unfold M
    rw [C.delta_add (fun x y ↦ K x y + L x y) (fun x y ↦ f x * g y),
      C.delta_add K L, C.delta_mul, h.cycle a ha i (hs' hi).1, h'.cycle b hb j (hs' hj).2]
    grind
  have hz (i) (hi : r < 2 * C.deg i) : f i + g i = 0 := by
    rw [h.f_bound i hi, h'.f_bound i hi, zero_add]
  obtain ⟨t, ht⟩ := hinj P hP (fun i ↦ f i + g i) M r (fun i hi ↦ hz i (by omega)) hd he
  let t' := fun i ↦ if 2 * (C.deg i + 1) ≤ r then t i else 0
  have ht' (i) (hi : r < 2 * (C.deg i + 1)) : t' i = 0 := ite_eq_right hi.not_ge
  refine ⟨_, _, h.adjust t' ht', ?_⟩
  intro s hs i hi
  by_cases hri : r < 2 * C.deg i
  · have hh : C.d t' i = 0 :=
      C.d_zero fun j hj ↦ ht' j (by rw [C.lower i j hj]; exact hri)
    rw [h.f_bound i hri, h'.f_bound i hri, hh, zero_add]
  have hh : C.d t' i = C.d t i :=
    C.d_congr fun j hj ↦ ite_eq_left (by rw [C.lower i j hj]; omega)
  rw [hh, ← ht s hs i hi, ← add_assoc, CharTwo.add_self_eq_zero, zero_add]

/-- Split the difference of the primitives on the common family, then correct
the first representative to agree there with the second one. -/
theorem Fits.match_primitives (h : C.Fits Q r Φ f K) (h' : C.Fits R r Φ g L)
    {P : Finset (Set I)} (hsplit : C.Splits P u)
    (hsub : ∀ s ∈ P, ∃ a ∈ Q, ∃ b ∈ R, s ⊆ a ∩ b)
    (he : ∀ s ∈ P, ∀ i ∈ s, f i = g i) :
    ∃ f' K', C.Fits Q (r + u + 2) Φ f' K' ∧
      (∀ s ∈ P, ∀ i ∈ s, f' i = g i) ∧
      (∀ s ∈ P, ∀ i ∈ s, ∀ j ∈ s, K' i j = L i j) := by
  have hd (s) (hs : s ∈ P) (i) (hi : i ∈ s) (j) (hj : j ∈ s) :
      C.delta (fun x y ↦ K x y + L x y) i j = 0 := by
    obtain ⟨a, ha, b, hb, hs'⟩ := hsub s hs
    have ha' := h.eq a ha i (hs' hi).1 j (hs' hj).1
    have hb' := h'.eq b hb i (hs' hi).2 j (hs' hj).2
    rw [he s hs i hi, he s hs j hj] at ha'
    rw [C.delta_add]
    grind
  obtain ⟨t, M, ht, hM, hz, hK⟩ := hsplit (fun x y ↦ K x y + L x y) r
    (fun i j hij ↦ by rw [h.k_bound i j hij, h'.k_bound i j hij, zero_add]) hd
  have ha := (h.mono (show r ≤ r + u + 2 from by omega)).adjust t
    (fun i hi ↦ ht i (by omega))
  refine ⟨_, _, ha.perturb M (fun i j hij ↦ hM i j (by omega)), ?_, ?_⟩
  · intro s hs i hi
    rw [he s hs i hi, hz s hs i hi, add_zero]
  · intro s hs i hi j hj
    rw [Complex.adjust, hz s hs i hi, hz s hs j hj, zero_mul, mul_zero, add_zero, add_zero]
    have hh := hK s hs i hi j hj
    grind

end TopologyByExample.OpenProblems.Schauder.Tate.Complex
