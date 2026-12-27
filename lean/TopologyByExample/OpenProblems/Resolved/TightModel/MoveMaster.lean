/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.CohenSymmetry.Finite
public import TopologyByExample.Forcing.TreePoset.Iso
public import TopologyByExample.OpenProblems.Resolved.TightModel.ListMove

/-!
# Literal movement at a pair of representing tokens

The isomorphism need only preserve the labels and the initial
traces of tokens in its domain.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]

variable {D : Deck V} {x y z a b c d e f i j k p q r u v w m n K L θ h α β δ γ : ZFSet.{u}}

namespace Copies

variable (A : Copies D)

/-- Each finite condition is countable internally. -/
theorem countable_list (hp : p ∈ D.lists) : IsCountableIn V p := by
  have h := trans D.lists_mem hp
  exact isCountableIn_of_isFiniteIn h (CohenSymmetry.finite_in h (D.mem_lists.mp hp).2.1)

/-- A list in a countable model has its entries in that model. -/
theorem subset_model (H : PPointLimit.Model V θ K) (hp : p ∈ D.lists) (hk : p ∈ K) :
    p ⊆ K := H.countable_subset hk (countable_list hp)

/-- An isomorphism fixing the underlying order and preserving traces
on the common cut gives literal movement below the two tokens. -/
theorem moves (I : IsoPair V θ K L h) (hl : D.lists ∈ K) (hf : apply h D.lists = D.lists)
    (H : A.Represents K m) (H' : A.Represents L n) (he : D.ht m = D.ht n)
    (hs : ∀ x ∈ K, x ∈ D.X →
      D.label x = D.label (apply h x) ∧ A.same (D.ht m) x (apply h x)) (r : ZFSet.{u}) :
    Moves D.poset K h (insert n r) := by
  intro a ha hp v hv hle
  have hq : apply h a ∈ D.lists := hf ▸ (I.mem_iff ha hl).mp hp
  have hk := subset_model I.model₁ hp ha
  have hl' := subset_model I.model₂ hq (I.image ha)
  refine A.move H H' he hp hq hk hl' ?_ ?_ hv hle
  · intro x hx
    exact ⟨_, (I.mem_image ha (countable_list hp)).mpr ⟨x, hx, rfl⟩,
      (hs x (hk hx) (D.entry hp hx)).1.symm⟩
  intro y hy
  obtain ⟨x, hx, rfl⟩ := (I.mem_image ha (countable_list hp)).mp hy
  exact ⟨x, hx, hs x (hk hx) (D.entry hp hx)⟩

/-- The required pair of masters at an isomorphism. -/
structure Pair (K L h m n : ZFSet.{u}) : Prop where
  /-- The first model is represented. -/
  left : A.Represents K m
  /-- The second model is represented. -/
  right : A.Represents L n
  /-- The tokens agree through the cut and share their labels. -/
  peers : A.toArrays.Peers m n
  /-- At the cut the isomorphism preserves the token traces. -/
  image : ∀ x ∈ K, x ∈ D.X →
    D.label x = D.label (apply h x) ∧ A.same (D.ht m) x (apply h x)

/-- It suffices to prove ordinary masterhood at one token. -/
theorem pic (hp : ∀ θ K L h, IsoPair V θ K L h → powersetIn V D.lists ∈ heredCardLtIn V θ →
    D.lists ∈ K → D.order ∈ K → apply h D.lists = D.lists → apply h D.order = D.order →
    ∃ m n, A.Pair K L h m n ∧
      ∀ p ∈ D.lists, p ∈ K → IsNGenericIn V D.poset K (insert m p)) :
    IsPicIn V D.poset := by
  intro θ K L h I hw hl ho hf he p hpc hpk
  obtain ⟨m, n, hh, hm⟩ := hp θ K L h I hw hl ho hf he
  have heq := D.ht_eq hh.peers.1
  have hle := A.double hh.left hh.right hh.peers hpc (subset_model I.model₁ hpc hpk)
  have hg := hm p hpc hpk
  have hle' : D.poset.Le (insert n (insert m p)) (insert m p) := by
    refine D.end_extension (D.le_iff.mp hle).1 hg.1 (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) ?_
    intro i hi _ _ _
    rcases ZFSet.mem_insert_iff.mp hi with rfl | hi
    · exact ⟨m, ZFSet.mem_insert_iff.mpr (.inl rfl), hh.peers.1⟩
    exact ⟨i, hi, rfl⟩
  refine ⟨_, hle, ⟨(D.le_iff.mp hle).1, ?_⟩, A.moves I hl hf hh.left hh.right heq hh.image _⟩
  intro E hE hs hd v hv
  exact hg.2 E hE hs hd v (D.poset.le_trans hv hle')

end Copies

end TopologyByExample.Forcing.LevelSelection
