/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Basic.Ladder

/-!
# Simultaneously increasing cuts and models

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMixed

open TransitiveModel PPointLimit TreePoset CaptureFormula CaptureIteration

open CaptureCanonical CaptureCuts CaptureThreads CaptureStages
open NoNewReals (IsChain)

open CaptureNoNew

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : Set ZFSet.{u}} [TransitiveModel W]
  {M : CTM.{u}}
  {P Q R : ForcingPoset V} {Φ : Recipe.{u}} {G J H' : Set ZFSet.{u}}
  {A B C D E F H I K L N S T X Y Z a b c d e f i j k l m n p q r t u v w x y z
    α β γ δ κ θ σ τ : ZFSet.{u}}
  {η ν ξ : ℕ → ZFSet.{u}} {m n : ℕ}

/-- The part of a tower starting with a specified member. -/
def rest (T K : ZFSet.{u}) := ZFSet.sep (fun N ↦ N = K ∨ K ∈ N) T

/-- The bound on the conditions in all the models. -/
def ceiling (T i : ZFSet.{u}) := ZFSet.sUnion (ZFSet.sUnion T ∩ i)

/-- Cuts approaching the bound, and a nondecreasing sequence of
tower members containing the respective cuts. -/
structure Climb (V : Set ZFSet.{u}) [TransitiveModel V] (θ T i a : ZFSet.{u}) where
  chain : IsChain V θ T
  ord : i.IsOrdinal
  limit : Limit i
  /-- The cuts. -/
  η : ℕ → ZFSet.{u}
  /-- The first remaining model at each cut. -/
  ν : ℕ → ZFSet.{u}
  ladder : Ladder V (ceiling T i) η
  sequence : Series V ν
  first : η 0 = a
  least : ∀ K ∈ T, K = ν 0 ∨ ν 0 ∈ K
  member : ∀ n, ν n ∈ T
  rise : ∀ n, ν n = ν (n + 1) ∨ ν n ∈ ν (n + 1)
  sees : ∀ n, η n ∈ ν n

namespace Climb

variable (s : Climb V θ T i a)
include s

/-- The bound is an ordinal. -/
theorem ordinal : (ceiling T i).IsOrdinal :=
  isOrdinal_sUnion fun _ h ↦ s.ord.mem (ZFSet.mem_inter.mp h).2

/-- It is no later than the endpoint. -/
theorem le : ceiling T i ⊆ i := by
  intro x hx
  obtain ⟨y, hy, hy'⟩ := ZFSet.mem_sUnion.mp hx
  exact s.ord.mem_trans hy' (ZFSet.mem_inter.mp hy).2

/-- Every model cut is strictly below the bound. -/
theorem bound (hK : K ∈ T) : K ∩ i ⊆ ceiling T i := by
  intro x hx
  obtain ⟨hxk, hxi⟩ := ZFSet.mem_inter.mp hx
  have hk := s.chain.model K hK
  have h := elemSubmodel_insert_mem hk.mem hk.regular hk.omega hk.elem.2.2 hxk hxk
  exact ZFSet.mem_sUnion.mpr ⟨_, ZFSet.mem_inter.mpr
    ⟨ZFSet.mem_sUnion.mpr ⟨_, hK, h⟩, s.limit.succ s.ord hxi⟩, ZFSet.mem_insert _ _⟩

/-- Chain of models still needed at a cut. -/
abbrev tail (n : ℕ) := rest T (s.ν n)

/-- Each tail is a chain. -/
theorem tail_chain (n : ℕ) : IsChain V θ (s.tail n) := s.chain.above (s.member n)

/-- The starting cut carries the whole tower. -/
theorem initial : s.tail 0 = T :=
  ZFSet.ext fun K ↦ ZFSet.mem_sep.trans (and_iff_left_of_imp (s.least K))

/-- The first model lies in its own tail. -/
theorem head (n : ℕ) : s.ν n ∈ s.tail n := ZFSet.mem_sep.mpr ⟨s.member n, Or.inl rfl⟩

/-- Every model in the tail contains the cut. -/
theorem inside (hK : K ∈ s.tail n) : s.η n ∈ K := by
  obtain ⟨hk, rfl | h⟩ := ZFSet.mem_sep.mp hK
  · exact s.sees n
  exact s.chain.subset (s.member n) hk h (s.sees n)

/-- The next head belongs to this tail. -/
theorem next (n : ℕ) : s.ν (n + 1) ∈ s.tail n :=
  ZFSet.mem_sep.mpr ⟨s.member _, (s.rise n).imp_left Eq.symm⟩

/-- The tails decrease. -/
theorem decrease (n : ℕ) : s.tail (n + 1) ⊆ s.tail n := by
  intro K hK
  obtain ⟨hk, rfl | h⟩ := ZFSet.mem_sep.mp hK
  · exact s.next n
  refine ZFSet.mem_sep.mpr ⟨hk, Or.inr ?_⟩
  rcases s.rise n with he | h'
  · rwa [he]
  exact s.chain.subset (s.member _) hk h h'

end Climb

end TopologyByExample.Forcing.CaptureMixed
