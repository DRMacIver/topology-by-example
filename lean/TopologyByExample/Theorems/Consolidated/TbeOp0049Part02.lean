/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.Consolidated.TbeOp0049

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.TbeOp0049Part02`

Consolidated from 1 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0049/Vanishing.lean
section _Consolidated_001

/-!
# Vanishing on high-dimensional small cycles

In a degree above the filtration allowance, the bounded splitting represents the
class on pairs by a square of strictly lower degree. The ordinary pullback is
homogeneous, so detection in lower degrees makes this square exact. Linear
separation of a chain from the boundary subspace gives the homological conclusion.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Schauder.HigherDiagonal

open Face
open Tate (F)

variable {ι X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
  {A : ι → Set X} (m : C(Squares A, Y)) (g : C(X, Y))

/-- The finite family of singular chain patches for a finite cover. -/
def patches [Finite ι] (A : ι → Set X) :=
  (Set.finite_range (fun r ↦ patch (A r))).toFinset

theorem patches_mem [Finite ι] {s : Set (Sx X)} :
    s ∈ patches A ↔ ∃ r, patch (A r) = s := by
  rw [patches, Set.Finite.mem_toFinset]
  rfl

theorem patches_good [Finite ι] (s : Set (Sx X)) (hs : s ∈ patches A) : Good s := by
  obtain ⟨r, rfl⟩ := patches_mem.mp hs
  exact ⟨_, rfl⟩

/-- Compare a square representative on a patch with the ordinary pullback. -/
theorem square_pullback (hm : ∀ p q : Squares A, p.val.swap = q.val → m p = m q)
    (hg : ∀ x (h : (x, x) ∈ Squares A), m ⟨(x, x), h⟩ = g x)
    (a : Sx Y → F) (ha : ∀ x, (sing Y).d a x = 0) (f : Sx X → F) (k : Sx X → Sx X → F)
    {r : ι} (he : ∀ i ∈ patch (A r), ∀ j ∈ patch (A r),
      phi m a i j = f i * f j + (sing X).delta k i j)
    (i : Sx X) (hi : i ∈ patch (A r)) :
    pull (sq f) i = a ⟨i.1, g.comp i.2⟩ +
      (sing X).d (fun j ↦ comparePull m a j + pull k j) i := by
  have hh : pull (phi m a) i =
      pull (fun x y ↦ sq f x y + (sing X).delta k x y) i :=
    pull_congr hi he
  rw [pull_phi m a g hm hg ha (legal_patch hi hi), pull_add, pull_delta] at hh
  rw [(sing X).d_add]
  grind

/-- The ordinary pullback is exact on the small chains in every degree above
the filtration allowance. -/
theorem high_exact [Finite ι]
    (hm : ∀ p q : Squares A, p.val.swap = q.val → m p = m q)
    (hg : ∀ x (h : (x, x) ∈ Squares A), m ⟨(x, x), h⟩ = g x)
    {b n : ℕ} (hsplit : (sing X).Splits (patches A) b) (hn : b < n)
    (a : Sx Y → F) (ha : ∀ x, (sing Y).d a x = 0)
    (hdeg : ∀ i, i.1 ≠ n → a i = 0) :
    ∃ t : Sx X → F, ∀ r, ∀ i ∈ patch (A r), a ⟨i.1, g.comp i.2⟩ = (sing X).d t i := by
  obtain ⟨f, k, hb, -, hf, he⟩ := hsplit (phi m a) n
    (phi_bound m a n (fun i hi ↦ hdeg i hi.ne')) (by
      intro s hs i hi j hj
      obtain ⟨r, rfl⟩ := patches_mem.mp hs
      exact delta_phi m a hm ha (legal_patch hi hj))
  let L := fun j ↦ comparePull m a j + pull k j
  have hp (s) (hs : s ∈ patches A) (i) (hi : i ∈ s) :
      pull (sq f) i = a ⟨i.1, g.comp i.2⟩ + (sing X).d L i := by
    obtain ⟨r, rfl⟩ := patches_mem.mp hs
    exact square_pullback m g hm hg a ha f k (he _ hs) i hi
  obtain ⟨t, ht⟩ := detects_through patches_good f L hf n
    (fun i hi ↦ hb i (show n + b < 2 * i.1 from by omega)) (by
      intro s hs i hi h
      rw [hp s hs i hi, hdeg _ h.ne, zero_add])
  obtain ⟨u, hu⟩ := exact_pull patches_good ht
  refine ⟨fun i ↦ u i + L i, fun r i hi ↦ ?_⟩
  have hr : patch (A r) ∈ patches A := patches_mem.mpr ⟨r, rfl⟩
  have h := hp _ hr i hi
  rw [hu _ hr i hi] at h
  rw [(sing X).d_add, h, add_assoc, CharTwo.add_self_eq_zero, add_zero]

variable {n : ℕ}

/-- Extend a homogeneous cochain by zero. -/
def homogeneous (l : ConcreteChain F Y n →ₗ[F] F) (i : Sx Y) :=
  if h : i.1 = n then l (gen (h ▸ i.2)) else 0

theorem homogeneous_at (l : ConcreteChain F Y n →ₗ[F] F) (σ : Sim Y n) :
    homogeneous l ⟨n, σ⟩ = l (gen σ) := by
  simp [homogeneous]

theorem homogeneous_away (l : ConcreteChain F Y n →ₗ[F] F)
    (i : Sx Y) (hi : i.1 ≠ n) : homogeneous l i = 0 := by
  simp [homogeneous, hi]

theorem homogeneous_embed (l : ConcreteChain F Y n →ₗ[F] F) (c : ConcreteChain F Y n) :
    form (homogeneous l) (embed Y n c) = l c := by
  refine chainsInduction (P := fun x ↦ form (homogeneous l) (embed Y n x) = l x) c
    (by simp) (fun a b ha hb ↦ by simp [ha, hb]) ?_
  intro σ
  rw [embed, push_gen, form_gen, homogeneous_at]

theorem homogeneous_closed (l : ConcreteChain F Y n →ₗ[F] F)
    (hl : LinearMap.range (concreteBoundary F Y n) ≤ LinearMap.ker l)
    (i : Sx Y) : (sing Y).d (homogeneous l) i = 0 := by
  by_cases h : i.1 = n + 1
  · rcases i with ⟨k, σ⟩
    change k = n + 1 at h
    subst k
    change form _ (bd _) = _
    rw [bd_succ, homogeneous_embed]
    exact hl ⟨_, rfl⟩
  exact (sing Y).d_zero fun j hj ↦ homogeneous_away l j fun hj' ↦
    h ((bd_support i j hj).1.symm.trans (congrArg Nat.succ hj'))

/-- Forgetting the grading preserves cycles. -/
theorem embed_cycle {c : ConcreteChain F X n} (hz : Cycle c) :
    extend bd (embed X n c) = 0 := by
  cases n with
  | zero =>
    exact chainsInduction (P := fun x ↦ extend bd (embed X 0 x) = 0) c
      (by simp) (fun a b ha hb ↦ by simp [ha, hb]) (by simp [embed, bd_zero])
  | succ n =>
    change concreteBoundary F X n c = 0 at hz
    rw [bd_embed, hz, map_zero]

theorem eval_map (l : ConcreteChain F Y n →ₗ[F] F) (c : ConcreteChain F X n) :
    l (concreteMapChain F g n c) =
      form (fun σ : Sim X n ↦ homogeneous l ⟨n, g.comp σ⟩) c := by
  refine chainsInduction (P := fun x ↦ l (concreteMapChain F g n x) =
    form (fun σ : Sim X n ↦ homogeneous l ⟨n, g.comp σ⟩) x) c
    (by simp) (fun a b ha hb ↦ by simp [ha, hb]) ?_
  intro σ
  rw [form_gen, homogeneous_at, gen, concreteMapChain_single]
  rfl

/-- Linear separation converts cohomological vanishing into homological vanishing. -/
theorem high_boundary [Finite ι]
    (hm : ∀ p q : Squares A, p.val.swap = q.val → m p = m q)
    (hg : ∀ x (h : (x, x) ∈ Squares A), m ⟨(x, x), h⟩ = g x)
    {b : ℕ} (hsplit : (sing X).Splits (patches A) b) (hn : b < n)
    (c : ConcreteChain F X n) (hz : Cycle c)
    (hs : OnBasis (fun t : Sim X n ↦ ∃ r, Set.range t ⊆ A r) c) :
    ∃ d, concreteBoundary F Y n d = concreteMapChain F g n c := by
  change concreteMapChain F g n c ∈ LinearMap.range (concreteBoundary F Y n)
  by_contra h
  obtain ⟨l, hne, hl⟩ := Submodule.exists_le_ker_of_notMem h
  obtain ⟨t, ht'⟩ := high_exact m g hm hg hsplit hn (homogeneous l)
    (homogeneous_closed l hl) (homogeneous_away l)
  apply hne
  rw [eval_map]
  calc
    _ = form ((sing X).d t) (embed X n c) := by
      rw [embed, form_push]
      refine form_congr fun σ hσ ↦ ?_
      obtain ⟨r, hr⟩ := hs σ (Finsupp.mem_support_iff.mpr hσ)
      exact ht' r ⟨n, σ⟩ hr
    _ = form t (extend bd (embed X n c)) := (form_extend t bd _).symm
    _ = 0 := by rw [embed_cycle hz, map_zero]

/-- The bounded splitting for singular simplices suffices for the finite-square
vanishing theorem. -/
theorem vanishing_of_splitting
    (h : ∀ (P : Type) [TopologicalSpace P] (Q : Finset (Set (Sx P))),
      (∀ s ∈ Q, Good s) → ∃ b, (sing P).Splits Q b) : SquareVanishing := by
  intro P Z _ _ _ _ κ _ B _ _ f k hf hk
  obtain ⟨b, hb⟩ := h P (patches B) patches_good
  exact ⟨b + 1, fun _ hn ↦ high_boundary f k hf hk hb hn⟩

end TopologyByExample.OpenProblems.Schauder.HigherDiagonal

end
end _Consolidated_001
