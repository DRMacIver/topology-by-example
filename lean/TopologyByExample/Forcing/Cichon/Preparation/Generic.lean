/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Finset.Card
public import Mathlib.Order.Hom.CompleteLattice
public import TopologyByExample.Forcing.Boolean.Label.Step
public import TopologyByExample.Forcing.Cichon.Preparation.Layout
public import TopologyByExample.Forcing.Cichon.Preparation.Names

/-!
# Local interfaces for a stage of the iteration

We give Boolean values to membership of a label in the generic filter, relative
to an embedding of the preceding algebra. Density below a condition may include
an extra hypothesis in the preceding algebra.

The linking and intersection-number conditions are formulated in that algebra.
This allows both the choice of strengthened labels and compatibility to depend
on earlier generic objects.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u v w

namespace TopologyByExample.Forcing.Preparation.Step

variable {B : Type u} {C : Type v} {L : Type w} [Zero L]
variable [CompleteBooleanAlgebra B] [CompleteBooleanAlgebra C]

/-- A generic filter over an embedded algebra. -/
structure Generic (S : Step L B) (e : CompleteLatticeHom B C) (f : L → C) : Prop where
  /-- The weakest condition belongs to the filter. -/
  zero : f 0 = ⊤
  /-- The filter contains every weakening of each of its members. -/
  mono : ∀ a b, f a ⊓ e (S.rel a b) ≤ f b
  /-- Any two conditions in the filter have a common strengthening in it. -/
  directed : ∀ a b, f a ⊓ f b ≤ ⨆ c, f c ⊓ e (S.rel c a ⊓ S.rel c b)
  /-- Every dense family below a member of the filter is met. -/
  refine : ∀ (D : L → B) (a : L) (w : B),
    (∀ b, w ⊓ S.rel b a ≤ ⨆ c, S.rel c b ⊓ D c) → f a ⊓ e w ≤ ⨆ c, f c ⊓ e (D c)

theorem Generic.dense {S : Step L B} {e : CompleteLatticeHom B C} {f : L → C}
    (hf : S.Generic e f) (D : L → B) (h : ∀ b, (⨆ c, S.rel c b ⊓ D c) = ⊤) :
    (⨆ c, f c ⊓ e (D c)) = ⊤ := by
  have hd := hf.refine D 0 ⊤ (fun b => by rw [h b]; exact le_top)
  rw [hf.zero, map_top, inf_top_eq] at hd
  exact top_unique hd

/-- A dense countable union of linked families. -/
def Linked (S : Step L B) : Prop :=
  ∃ color : L → ℕ → B,
    (∀ a, (⨆ b, S.rel b a ⊓ (⨆ n, color b n)) = ⊤) ∧
    ∀ a b n, color a n ⊓ color b n ≤ ⨆ c, S.rel c a ⊓ S.rel c b

/-- A countable union of families with positive intersection number.
Index n promises a common lower bound for at least one member out of n + 1.
Repetitions in the finite family count with their multiplicities. -/
def Average (S : Step L B) : Prop :=
  ∃ weight : L → ℕ → B,
    (∀ a, (⨆ n, weight a n) = ⊤) ∧
    ∀ {ι : Type u} (r : Finset ι) (a : ι → L) (n : ℕ),
      (⨅ i ∈ r, weight (a i) n) ≤
        ⨆ t : Finset ι, ⨆ _ : t ⊆ r, ⨆ _ : r.card ≤ (n + 1) * t.card,
          ⨆ c, ⨅ i ∈ t, S.rel c (a i)

/-- Each of countably many classes of labels is centered in every extension. -/
def Centered (S : Step L B) : Prop :=
  ∃ color : L → ℕ, ∀ {ι : Type u} (r : Finset ι) (a : ι → L),
    (∀ i ∈ r, ∀ j ∈ r, color (a i) = color (a j)) →
    (⨆ c, ⨅ i ∈ r, S.rel c (a i)) = ⊤

/-- On any one of countably many classes of labels a sequence admits a
limit condition relative to each Boolean ultralimit over the preceding forcing.
Every strengthening of the limit must be compatible with many sequence terms. -/
def Limits (S : Step L B) : Prop :=
  ∃ color : L → ℕ,
    ∀ (T : BoundedLatticeHom (ℕ → B) B), (∀ b, T (fun _ => b) = b) →
    ∀ a : ℕ → L, (∀ i j, color (a i) = color (a j)) →
    ∃ l, ∀ b, S.rel b l ≤ T (fun n => ⨆ c, S.rel c b ⊓ S.rel c (a n))

end TopologyByExample.Forcing.Preparation.Step
