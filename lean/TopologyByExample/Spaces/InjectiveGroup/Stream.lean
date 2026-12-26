/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InjectiveGroup.Seed

/-!
# A stream of independent seeds

Averages of functions depending on finite prefixes stabilize as more
seed variables are included. All identities here concern such functions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.InjectiveGroup

noncomputable section

/-- The common sample space for the vertical variable. -/
abbrev Stream := ℕ → Seed

/-- Prepend a seed. -/
def push (s : Seed) (v : Stream) : Stream
  | 0 => s
  | n + 1 => v n

/-- Dependence on the first `n` coordinates. -/
def Prefix {α : Type*} (n : ℕ) (f : Stream → α) : Prop :=
  ∀ v w, (∀ i < n, v i = w i) → f v = f w

namespace Prefix

variable {α β γ : Type*} {m n : ℕ} {f : Stream → α} {g : Stream → β}

theorem mono (h : Prefix n f) (h' : n ≤ m) : Prefix m f :=
  fun v w hw ↦ h v w fun i hi ↦ hw i (hi.trans_le h')

theorem tail (h : Prefix (n + 1) f) (s : Seed) : Prefix n (fun v ↦ f (push s v)) := by
  intro v w hv
  apply h
  rintro (_ | i) hi
  · rfl
  · exact hv i (Nat.lt_of_succ_lt_succ hi)

theorem map (h : Prefix n f) (p : α → β) : Prefix n (fun v ↦ p (f v)) :=
  fun v w hw ↦ congrArg p (h v w hw)

theorem map₂ (h : Prefix n f) (h' : Prefix n g) (p : α → β → γ) :
    Prefix n (fun v ↦ p (f v) (g v)) :=
  fun v w hw ↦ congrArg₂ p (h v w hw) (h' v w hw)

theorem zero (h : Prefix 0 f) (v : Stream) : f = fun _ ↦ f v :=
  funext fun w ↦ h w v fun i hi ↦ (Nat.not_lt_zero i hi).elim

end Prefix

/-- Average the first `n` seeds and set the rest to a default value. -/
def sample : ℕ → Mean Stream
  | 0 => Mean.point default
  | n + 1 => (seedMean.prod (sample n)).map (fun p ↦ push p.1 p.2)

theorem sample_succ (n : ℕ) (f : Stream → ℝ) :
    sample (n + 1) f = seedMean (fun s ↦ sample n (fun v ↦ f (push s v))) := by
  rw [sample]
  rfl

theorem sample_stable {n m : ℕ} {f : Stream → ℝ} (hf : Prefix n f) (hm : n ≤ m) :
    sample m f = sample n f := by
  induction n generalizing m f with
  | zero => rw [hf.zero default, Mean.const, Mean.const]
  | succ n ih =>
    obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (show m ≠ 0 by omega)
    rw [sample_succ, sample_succ]
    exact seedMean.congr fun s ↦ ih (hf.tail s) (Nat.le_of_succ_le_succ hm)

/-- Stream averaging. -/
def avg : Mean Stream := Mean.limit sample

theorem avg_eq {n : ℕ} {f : Stream → ℝ} (hf : Prefix n f) : avg f = sample n f := by
  refine Mean.limit_eq (tendsto_const_nhds.congr' ?_)
  filter_upwards [eventually_ge_atTop n] with m hm
  exact (sample_stable hf hm).symm

theorem avg_push {n : ℕ} {f : Stream → ℝ} (hf : Prefix (n + 1) f) :
    avg f = seedMean (fun s ↦ avg (fun v ↦ f (push s v))) := by
  rw [avg_eq hf, sample_succ]
  exact seedMean.congr fun s ↦ (avg_eq (hf.tail s)).symm

end
end TopologyByExample.InjectiveGroup
