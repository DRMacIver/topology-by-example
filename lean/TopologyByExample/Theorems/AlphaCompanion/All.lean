/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCompanion.Pi
import all TopologyByExample.Theorems.AlphaInjection

/-!
# All five properties of products with compact representatives

A product of nonempty factors each containing a nontrivial convergent
sequence has such a sequence exactly when its index set is nonempty.
This takes care of the exceptional clause for α₁.₅. A fixed external
factor is allowed throughout.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.Companion

variable {I : Type} {X K : I → Type} [∀ i, TopologicalSpace (X i)] [∀ i, TopologicalSpace (K i)]
  {k : Kind} {Z : Type*} [TopologicalSpace Z]

/-- The criterion includes the empty product. -/
theorem sequence_pi_iff (s : ∀ i, HasNontrivialConvergentSequence (X i)) :
    HasNontrivialConvergentSequence (∀ i, X i) ↔ Nonempty I := by
  constructor
  · rintro ⟨a, _, ha, _⟩
    by_contra! h
    exact Nat.zero_ne_one (ha (funext fun i ↦ isEmptyElim i))
  rintro ⟨i⟩
  choose a x hi ht using fun j ↦ (s j).out
  exact ⟨fun n j ↦ a j n, x, fun _ _ h ↦ hi i (congrFun h i), tendsto_pi_nhds.mpr ht⟩

variable [∀ i, Nonempty (X i)] [∀ i, NontrivialTopology (X i)]

/-- The product conclusions for all five levels simultaneously. -/
theorem Represents.profiles (h : ∀ i, Represents (X i) (K i))
    (s : ∀ i, HasNontrivialConvergentSequence (X i)) (k : Kind) :
    Space k (∀ i, K i) ↔ Space k (∀ i, X i) := by
  by_cases hk : k = .half
  case neg => exact Represents.pi_iff h hk
  subst k
  have : ∀ i, Nonempty (K i) := fun i ↦ by
    obtain ⟨x⟩ : Nonempty (X i) := inferInstance
    obtain ⟨f, -⟩ := (h i).into x
    exact ⟨f x⟩
  rw [half_pi_iff, half_pi_iff, Represents.pi_iff h (show Kind.one ≠ .half from nofun)]
  refine or_congr Iff.rfl (exists_congr fun i ↦ and_congr ((h i).profile _) (not_congr ?_))
  rw [sequence_pi_iff (fun j : {j // j ≠ i} ↦ (h j).sequence (s j)),
    sequence_pi_iff (fun j : {j // j ≠ i} ↦ s j)]

/-- The four stable levels with any further factor, even when the
original spaces have no nontrivial convergent sequences. -/
theorem Represents.external (h : ∀ i, Represents (X i) (K i)) (hk : k ≠ .half) :
    Space k (Z × ∀ i, K i) ↔ Space k (Z × ∀ i, X i) := by
  constructor
  · intro hs
    constructor
    rintro ⟨z, p⟩
    choose f hf using fun i ↦ (h i).into (p i)
    exact ((Matches.pi hf).prod z).selects (hs.out _)
  intro hs
  constructor
  rintro ⟨z, p⟩
  have hx : Space k (∀ i, X i) := of_embedding (isEmbedding_prodMkRight z)
  have h₄ : Space .four (∀ i, X i) :=
    (Arity.four_or_three hx).elim (fun e ↦ e ▸ hx) three_four
  exact (WithOne.pi (Arity.small_of_four h₄) (fun i ↦ (h i).back (p i))).prod z hk hs

/-- Replace any number of factors, leaving an arbitrary partner unchanged. -/
theorem Represents.products (h : ∀ i, Represents (X i) (K i))
    (s : ∀ i, HasNontrivialConvergentSequence (X i)) (Z : Type*) [TopologicalSpace Z] (k : Kind) :
    Space k (Z × ∀ i, K i) ↔ Space k (Z × ∀ i, X i) := by
  by_cases hk : k = .half
  case neg => exact Represents.external h hk
  subst k
  rcases isEmpty_or_nonempty Z with he | he
  · exact iff_of_true ⟨fun p ↦ isEmptyElim p.1⟩ ⟨fun p ↦ isEmptyElim p.1⟩
  have : ∀ i, Nonempty (K i) := fun i ↦ by
    obtain ⟨x⟩ : Nonempty (X i) := inferInstance
    obtain ⟨f, -⟩ := (h i).into x
    exact ⟨f x⟩
  rw [half_prod_iff, half_prod_iff, Represents.profiles h s, Represents.profiles h s,
    sequence_pi_iff (fun i ↦ (h i).sequence (s i)), sequence_pi_iff s]

end TopologyByExample.Alpha.Companion
