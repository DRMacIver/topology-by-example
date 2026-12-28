/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle004

/-!
# Local intersections in Σ-products

At any point of a Σ-product of first-countable spaces, a family of
neighbourhoods indexed by an uncountable regular cardinal has a
subfamily of the same size such that some neighbourhood meets only
countably many failures at each of its points. The factors need no
separation hypotheses.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrdinalFunction

open Cardinal

/-- A countably supported embedding in a product of first-countable spaces.
The distinguished tuple need not itself belong to the image. -/
def SigmaEmbedding (X : Type) [TopologicalSpace X] : Prop :=
  ∃ (ι : Type) (Y : ι → Type) (_ : ∀ i, TopologicalSpace (Y i))
    (a : ∀ i, Y i) (e : X → (∀ i, Y i)),
    (∀ i, FirstCountableTopology (Y i)) ∧ IsEmbedding e ∧
    ∀ x : X, {i : ι | e x i ≠ a i}.Countable

/-- Thin finite supports to disjoint petals with constant labels on the root. -/
theorem constant_root {A ι : Type} [DecidableEq ι] {κ : Cardinal.{0}}
    (hr : κ.IsRegular) (hk : ℵ₀ < κ) {S : Set A} (hS : κ ≤ #S)
    (F : A → Finset ι) (L : A → ι → ℕ) :
    ∃ T ⊆ S, κ ≤ #T ∧ ∃ R : Finset ι, ∃ b : ι → ℕ,
      (∀ a ∈ T, ∀ i ∈ R, L a i = b i) ∧
      T.Pairwise fun a c ↦ Disjoint (F a \ R) (F c \ R) := by
  obtain ⟨U, hu, hc, R, -, hd⟩ := Morita.exists_deltaSystem hr hk hS F
  obtain ⟨b, hb⟩ := Morita.exists_fiber_card_le hr hc
    (fun a (i : R) ↦ L a i) (mk_le_aleph0.trans_lt hk)
  refine ⟨_, inter_subset_left.trans hu, hb, R,
    fun i ↦ if hi : i ∈ R then b ⟨i, hi⟩ else 0, ?_, hd.mono inter_subset_left⟩
  intro a ha i hi
  simp only [dite_eq_left hi]
  exact congrFun (show (fun j : R ↦ L a j) = b from ha.2) ⟨i, hi⟩

/-- A countable set meets at most countably many pairwise disjoint petals. -/
theorem countable_hits {A ι : Type} {T : Set A} (F : A → Finset ι)
    (hd : T.Pairwise fun a c ↦ Disjoint (F a) (F c))
    {E : Set ι} (hc : E.Countable) :
    {a ∈ T | ∃ i ∈ F a, i ∈ E}.Countable := by
  have h (i : ι) : {a ∈ T | i ∈ F a}.Subsingleton := by
    intro a ha b hb
    exact Classical.byContradiction fun hn ↦ Finset.disjoint_left.mp
      (hd ha.1 hb.1 hn) ha.2 hb.2
  refine (hc.biUnion fun i _ ↦ (h i).countable).mono ?_
  rintro a ⟨ha, i, hi, he⟩
  exact mem_biUnion he ⟨ha, hi⟩

end TopologyByExample.OrdinalFunction
