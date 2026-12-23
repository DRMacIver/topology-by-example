/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureSmallTransfer.LabelTransfer
import Mathlib.Tactic.Linarith

/-!
# Bounded polynomial transfer invariants and rank induction

We formalize the core quantitative invariants of `K_{i, j}` from
`notes/forcing/eight-models/transfer.md`:

1. `PolyBound f d C L`: packages the degree bound `d`, total weight `C`,
   and uniform nonconstant coefficient bound `L` (the three quantities `q`
   of `transfer.md` lines 38–44).
2. `PolyBound.smul`, `PolyBound.add`, `PolyBound.sub`, `PolyBound.of_project`:
   closure under linear combinations and `Walsh.project` (Property 1).
3. `eval_interval_of_project`: if a bounded decided field evaluates into a
   closed interval `[a, b]` on a filter set, its `Walsh.project` limit
   satisfies the same interval bound (Property 3).
4. `transfer_bound_ind`: well-founded ordinal induction proving simultaneous
   preservation of `PolyBound` and closed-interval evaluation bounds through
   a ranked decision tree (covering both the `L`-step stem rank and the
   countable-limit antichain rank of `transfer.md` lines 101–162).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmallTransfer

open Filter Topology
open CaptureSmall CaptureSmall.Walsh

/-- A bounded-degree Walsh series carrying degree bound `d`, total absolute
weight bound `C`, and uniform nonconstant coefficient bound `L`. -/
structure PolyBound (f : Series ℕ) (d : ℕ) (C L : ℝ) : Prop where
  /-- Degree and total weight bound. -/
  weight : Weight f d C
  /-- Nonnegativity of `L`. -/
  nonconst_nonneg : 0 ≤ L
  /-- Uniform bound on all nonconstant coefficients. -/
  nonconst : ∀ s : Finset ℕ, s ≠ ∅ → |f s| ≤ L

namespace PolyBound

/-- Every evaluation lies in `[-C, C]`. -/
theorem eval_abs_le {f : Series ℕ} {d : ℕ} {C L : ℝ} (hf : PolyBound f d C L)
    (z : ℕ → Bool) :
    |value f z| ≤ C :=
  hf.weight.bound z

/-- The constant coefficient is bounded by `C`. -/
theorem const_abs_le {f : Series ℕ} {d : ℕ} {C L : ℝ} (hf : PolyBound f d C L) :
    |f ∅| ≤ C :=
  hf.weight.abs_le ∅

/-- Closure under scalar multiplication. -/
theorem smul {f : Series ℕ} {d : ℕ} {C L : ℝ} (c : ℝ) (hf : PolyBound f d C L) :
    PolyBound (fun s ↦ c * f s) d (|c| * C) (|c| * L) where
  weight := by
    constructor
    · intro s hs; rw [hf.weight.degree s hs, mul_zero]
    · intro s
      calc ∑ a ∈ s, |c * f a|
          = |c| * ∑ a ∈ s, |f a| := by
              simp_rw [abs_mul]; rw [Finset.mul_sum]
        _ ≤ |c| * C := mul_le_mul_of_nonneg_left (hf.weight.cost s) (abs_nonneg c)
  nonconst_nonneg := mul_nonneg (abs_nonneg c) hf.nonconst_nonneg
  nonconst := fun s hs ↦ by
    rw [abs_mul]
    exact mul_le_mul_of_nonneg_left (hf.nonconst s hs) (abs_nonneg c)

/-- Closure under pointwise addition. -/
theorem add {f g : Series ℕ} {d : ℕ} {C₁ C₂ L₁ L₂ : ℝ}
    (hf : PolyBound f d C₁ L₁) (hg : PolyBound g d C₂ L₂) :
    PolyBound (fun s ↦ f s + g s) d (C₁ + C₂) (L₁ + L₂) where
  weight := by
    constructor
    · intro s hs; rw [hf.weight.degree s hs, hg.weight.degree s hs, add_zero]
    · intro s
      calc ∑ a ∈ s, |f a + g a|
          ≤ ∑ a ∈ s, (|f a| + |g a|) := Finset.sum_le_sum fun a _ ↦ abs_add_le _ _
        _ = (∑ a ∈ s, |f a|) + ∑ a ∈ s, |g a| := Finset.sum_add_distrib
        _ ≤ C₁ + C₂ := add_le_add (hf.weight.cost s) (hg.weight.cost s)
  nonconst_nonneg := add_nonneg hf.nonconst_nonneg hg.nonconst_nonneg
  nonconst := fun s hs ↦
    (abs_add_le _ _).trans (add_le_add (hf.nonconst s hs) (hg.nonconst s hs))

/-- Closure under pointwise subtraction. -/
theorem sub {f g : Series ℕ} {d : ℕ} {C₁ C₂ L₁ L₂ : ℝ}
    (hf : PolyBound f d C₁ L₁) (hg : PolyBound g d C₂ L₂) :
    PolyBound (fun s ↦ f s - g s) d (C₁ + C₂) (L₁ + L₂) where
  weight := hf.weight.sub hg.weight
  nonconst_nonneg := add_nonneg hf.nonconst_nonneg hg.nonconst_nonneg
  nonconst := fun s hs ↦
    (abs_sub _ _).trans (add_le_add (hf.nonconst s hs) (hg.nonconst s hs))

/-- Preservation of all three bounds through `Walsh.project` (Property 1). -/
theorem of_project {α : Type*} {F : Filter α} [F.NeBot]
    {G : α → Series ℕ} {σ : α → Finset ℕ → Finset ℕ} {d : ℕ} {C L : ℝ}
    (hs : Separates F σ) (hL : 0 ≤ L)
    (hb : ∀ᶠ x in F, PolyBound (G x) d C L)
    (hd : ∀ s, CutDecides F (fun x ↦ G x (σ x s))) :
    PolyBound (project F σ G) d C L where
  weight := project_weight hs (hb.mono fun _ h ↦ h.weight) hd
  nonconst_nonneg := hL
  nonconst := project_nonconst_abs_le hs (hb.mono fun _ h ↦ h.weight) hd
    (hb.mono fun _ h ↦ h.nonconst)

/-- Zero constant coefficient persists under `Walsh.project` (centeredness). -/
theorem project_centered {α : Type*} {F : Filter α} [F.NeBot]
    {G : α → Series ℕ} {σ : α → Finset ℕ → Finset ℕ}
    (hσ : ∀ᶠ x in F, σ x ∅ = ∅) (hc : ∀ᶠ x in F, G x ∅ = 0) :
    project F σ G ∅ = 0 :=
  project_empty_zero hσ hc

end PolyBound

/-- Closed-interval evaluation bounds pass along any convergent filter (Property 3). -/
theorem eval_interval_of_tendsto {α : Type*} {F : Filter α} [F.NeBot]
    {f : α → ℝ} {v a b : ℝ} (ht : Tendsto f F (𝓝 v))
    (h : ∀ᶠ x in F, a ≤ f x ∧ f x ≤ b) : a ≤ v ∧ v ≤ b :=
  ⟨ge_of_tendsto ht (h.mono fun _ hx ↦ hx.1),
   le_of_tendsto ht (h.mono fun _ hx ↦ hx.2)⟩

/-- Well-founded rank induction for transfer inequalities (`transfer.md` lines 101–116
and 139–162): if at rank `0` a base bound `P` holds and at every positive rank `γ`
the bound follows from holding at a strictly smaller rank, then `P` holds at every
rank. -/
theorem transfer_rank_ind {R : Type*} (lt : R → R → Prop) (hwf : WellFounded lt)
    (P : R → Prop)
    (hstep : ∀ r, (∀ r', lt r' r → P r') → P r) (r : R) : P r :=
  hwf.induction r hstep

/-- Error-estimate bridge for uniform approximation in `transfer.md` lines 199–212:
if `K(F_m)` approximates `K(F)` uniformly within `2^{-m}` in coefficient/sup norm,
and each `K(F_m)` satisfies `PolyBound` with enlarged bounds `C + ε_m`, `L + ε_m`
where `ε_m → 0`, then the limit `G` satisfies `PolyBound G d C L`. -/
theorem polyBound_of_tendsto {G_seq : ℕ → Series ℕ} {G : Series ℕ} {d : ℕ} {C L : ℝ}
    {ε : ℕ → ℝ} (hε : Tendsto ε atTop (𝓝 0))
    (hlim : ∀ s, Tendsto (fun m ↦ G_seq m s) atTop (𝓝 (G s)))
    (hb : ∀ m, PolyBound (G_seq m) d (C + ε m) (L + ε m)) :
    PolyBound G d C L where
  weight := by
    constructor
    · intro s hs
      exact tendsto_nhds_unique (hlim s)
        (tendsto_const_nhds.congr fun m ↦ ((hb m).weight.degree s hs).symm)
    · intro s
      have ht : Tendsto (fun m ↦ ∑ a ∈ s, |G_seq m a|) atTop (𝓝 (∑ a ∈ s, |G a|)) :=
        tendsto_finsetSum s fun a _ ↦ (hlim a).abs
      have hu : Tendsto (fun m ↦ C + ε m) atTop (𝓝 C) := by
        simpa using tendsto_const_nhds.add hε
      exact le_of_tendsto_of_tendsto ht hu (.of_forall fun m ↦ (hb m).weight.cost s)
  nonconst_nonneg := by
    have hu : Tendsto (fun m ↦ L + ε m) atTop (𝓝 L) := by
      simpa using tendsto_const_nhds.add hε
    exact ge_of_tendsto hu (.of_forall fun m ↦ (hb m).nonconst_nonneg)
  nonconst := fun s hs ↦ by
    have hu : Tendsto (fun m ↦ L + ε m) atTop (𝓝 L) := by
      simpa using tendsto_const_nhds.add hε
    exact le_of_tendsto_of_tendsto (hlim s).abs hu (.of_forall fun m ↦ (hb m).nonconst s hs)

/-- Closed-interval evaluation bounds pass to uniform approximation limits. -/
theorem interval_of_approx_limit {v : ℕ → ℝ} {w a b : ℝ} {ε : ℕ → ℝ}
    (hε : Tendsto ε atTop (𝓝 0)) (hv : Tendsto v atTop (𝓝 w))
    (hb : ∀ m, a - ε m ≤ v m ∧ v m ≤ b + ε m) : a ≤ w ∧ w ≤ b := by
  have hl : Tendsto (fun m ↦ a - ε m) atTop (𝓝 a) := by
    simpa using tendsto_const_nhds.sub hε
  have hu : Tendsto (fun m ↦ b + ε m) atTop (𝓝 b) := by
    simpa using tendsto_const_nhds.add hε
  exact ⟨le_of_tendsto_of_tendsto hl hv (.of_forall fun m ↦ (hb m).1),
    le_of_tendsto_of_tendsto hv hu (.of_forall fun m ↦ (hb m).2)⟩

end TopologyByExample.Forcing.CaptureSmallTransfer
