/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.Replace

/-!
# Tests used to choose substitutes

Replacing an atom acts measurably on configurations. We express all the
requirements placed on a substitute in terms of that operation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Capture

open TransitiveModel

namespace Trace

variable {S B A x y : ZFSet.{u}}
variable {V : Set ZFSet.{u}} {X D C a b t z w p q d v : ZFSet.{u}}
variable {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

namespace Frame

variable (F : Frame V S X B)
variable {v₀ : ZFSet.{u} → ZFSet.{u} → Prop} {k : ℕ}
variable {r s t₁ t₂ t₃ : (ℕ → ZFSet.{u}) → ZFSet.{u}}

include F in
/-- Testing finite configurations. -/
theorem small_unary : Unary S B (Small S) :=
  Read.of_iff F.alg.toDomain (Read.not F.alg (Read.pred F.alg F.vertices (.var 0)))
    fun _ hρ ↦ (F.small (hρ 0)).symm

/-- Substituting terms into the graph of a transposition. -/
theorem read_swap (hr : Term S r) (hs : Term S s) (ht : Term S t₁) (hu : Term S t₂) :
    Read S B (fun ρ ↦ r ρ = F.swap (s ρ) (t₁ ρ) (t₂ ρ)) :=
  Read.of_iff F.alg.toDomain (F.graph.app hs ht (hu.pair hr)) fun _ _ ↦ by simp

/-- Evaluation after transposition is a test. -/
theorem read_moved (hv : Binary S B v₀) (hr : Term S r) (hs : Term S s)
    (ht : Term S t₁) (hu : Term S t₂) :
    Read S B (fun ρ ↦ v₀ (r ρ) (F.swap (s ρ) (t₁ ρ) (t₂ ρ))) := by
  have h := F.alg
  have hp := Read.ex h (R := fun x ρ ↦ x = F.swap (s ρ) (t₁ ρ) (t₂ ρ) ∧ v₀ (r ρ) x)
    (Read.and h (F.read_swap (.var 0) hs.shift ht.shift hu.shift) (hv.app hr.shift (.var 0)))
  refine Read.of_iff h.toDomain hp fun ρ hρ ↦ ?_
  have hm := F.moved (hs.mem h.toDomain ρ hρ) (ht.mem h.toDomain ρ hρ) (hu.mem h.toDomain ρ hρ)
  exact ⟨fun ⟨_, _, he, hh⟩ ↦ he ▸ hh, fun hh ↦ ⟨_, hm, rfl, hh⟩⟩

/-- Evaluate a ternary test after transposing the two arguments after the parameter. -/
theorem read_moved₂ (hv : Ternary S B R) (hr : Term S r) (hs : Term S s)
    (ht : Term S t₁) (hu : Term S t₂) (hw : Term S t₃) :
    Read S B (fun ρ ↦ R (r ρ) (F.swap (s ρ) (t₁ ρ) (t₂ ρ))
      (F.swap (s ρ) (t₁ ρ) (t₃ ρ))) := by
  have h := F.alg
  have hp : Read S B fun ρ ↦
      ∃ x ∈ S, ∃ y ∈ S, x = F.swap (s ρ) (t₁ ρ) (t₂ ρ) ∧
        y = F.swap (s ρ) (t₁ ρ) (t₃ ρ) ∧ R (r ρ) x y := by
    refine Read.ex h ?_
    refine Read.ex h ?_
    exact Read.and h (F.read_swap (.var 1) hs.shift.shift ht.shift.shift hu.shift.shift)
      (Read.and h (F.read_swap (.var 0) hs.shift.shift ht.shift.shift hw.shift.shift)
        (hv.app hr.shift.shift (.var 1) (.var 0)))
  refine Read.of_iff h.toDomain hp fun ρ hρ ↦ ?_
  have hm {z} (hz : z ∈ S) := F.moved (hs.mem h.toDomain ρ hρ) (ht.mem h.toDomain ρ hρ) hz
  constructor
  · rintro ⟨x, _, y, _, rfl, rfl, hh⟩
    exact hh
  · exact fun hh ↦ ⟨_, hm (hu.mem h.toDomain ρ hρ), _, hm (hw.mem h.toDomain ρ hρ), rfl, rfl, hh⟩

/-- Uniform measurability of the problem of choosing a substitute. -/
theorem aux_ternary (hD : Constants V X B D) (hR : Rule S B R) (hv : Binary S B v₀) :
    Ternary S B (F.Aux D R k v₀) := by
  have h := F.alg
  have hx := F.vertices
  have hd := hD.test
  have hp : Ternary S B (fun o t d ↦ F.Persists R (unpack o).1 (unpack o).2 d t) := by
    unfold Persists
    trace_def h [F.read_moved₂ hR.test]
  have hk : Read S B (fun ρ ↦
      F.Keeps D R k v₀ (unpack (ρ 0)).1 (unpack (ρ 0)).2 (ρ 1) (ρ 2) (ρ 3)) := by
    unfold Keeps
    refine Read.and h (Read.pred h hd (.var 3)) (Read.and h (Read.not h
      (F.occurs.app (.var 3) (.var 2))) (Read.and h (hp.app (.var 0) (.var 1) (.var 3)) ?_))
    trace_def h [F.last_ternary hD, F.level_binary hD k, F.read_moved hv, hv]
  have hk' : Ternary S B (fun o z d ↦ F.Keeps D R k v₀ (unpack o).1 (unpack o).2
      (unpack z).1 (unpack z).2 d) := by
    intro e he
    refine hk (fun | 0 => e 0 | 1 => fun x ↦ (unpack (e 1 x)).1
                   | 2 => fun x ↦ (unpack (e 1 x)).2 | _ => e 2) ?_
    rintro (_ | _ | _ | _)
    · exact he 0
    · exact .left (he 1)
    · exact .right (he 1)
    · exact he 2
  have hu : Ternary S B (fun o p q ↦ (∀ x ∈ p, x ∉ q) ∧ (F.free D (unpack o).1 (unpack o).2 →
      ∀ t ∈ S, Small S t → Bad S R (unpack o).1 t → ∀ z ∈ S, Small S z →
        ∃ d ∈ S, F.Keeps D R k v₀ (unpack o).1 (unpack o).2
          (unpack (ZFSet.pair t z)).1 (unpack (ZFSet.pair t z)).2 d ∧
          (∀ u ∈ p, v₀ (unpack o).1 (F.swap (unpack o).2 d u)) ∧
          ∀ u ∈ q, ¬ v₀ (unpack o).1 (F.swap (unpack o).2 d u))) := by
    unfold free
    trace_def h [F.small_unary, F.occurs, F.bad_binary hR, hk', F.read_moved hv]
  refine Read.of_iff h.toDomain hu fun ρ _ ↦ ?_
  simp only [unpack_pair]
  refine and_congr_right fun _ ↦ imp_congr_right fun _ ↦ ⟨?_, ?_⟩
  · intro hh t ht hb z hz
    obtain ⟨d, -, he⟩ := hh t (ht.mem h.toDomain) ht hb z (hz.mem h.toDomain) hz
    exact ⟨d, he⟩
  · intro hh t _ ht hb z _ hz
    obtain ⟨d, he⟩ := hh t ht hb z hz
    exact ⟨d, h.sub hd he.1.1, he⟩

end Frame

end Trace

end TopologyByExample.Forcing.Capture
