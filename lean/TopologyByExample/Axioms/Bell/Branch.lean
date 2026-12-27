/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.PseudoIntersectionTower.Selection

/-!
# Two diagonal selections for Bell's theorem

A finitely satisfiable collection of fewer than `𝔭` requirements on natural numbers
has a sequence satisfying each requirement eventually. For a countably branching
tree, fewer than `𝔟` requirements that hold for all but finitely many successors at
every node can each be met eventually along a single branch.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Cardinal Set Filter

namespace TopologyByExample.SetTheory.Bell

open CardinalCharacteristics TowerArgument

variable {ι : Type}

/-- An eventual solution of a small family of finitely satisfiable requirements on `ℕ`. -/
theorem select_nat [Nonempty ι] (hi : #ι < pseudoIntersectionNumber)
    (P : ι → ℕ → Prop) (hP : ∀ F : Finset ι, ∃ n, ∀ i ∈ F, P i n) :
    ∃ g : ℕ → ℕ, ∀ i, ∀ᶠ k in atTop, P i (g k) := by
  have h (F : Finset ι) : ∀ᶠ n in along univ, ∃ x : Fin (n + 1), ∀ i ∈ F, P i x := by
    obtain ⟨k, hk⟩ := hP F
    exact (along_gt univ k).mono fun _ hn ↦ ⟨⟨k, hn.trans (Nat.lt_succ_self _)⟩, hk⟩
  obtain ⟨f, J, hJ, _, hf⟩ := select_small infinite_univ hi
    (fun i n (x : Fin (n + 1)) ↦ P i x) h
  let e : ℕ ↪ J := hJ.natEmbedding _
  have he : Tendsto (fun n ↦ (e n).val) atTop (along J) := by
    rw [← Nat.cofinite_eq_atTop]
    exact tendsto_inf.2 ⟨(Subtype.val_injective.comp e.injective).tendsto_cofinite,
      tendsto_principal.2 (Eventually.of_forall fun n ↦ (e n).property)⟩
  exact ⟨fun k ↦ f (e k), fun i ↦ he.eventually (hf i)⟩

/-- Diagonalize the bounds on a countably branching tree, indexed by reversed histories. -/
private theorem diagonal (hi : #ι < boundingNumber) (F : ι → List ℕ → ℕ) :
    ∃ g : List ℕ → ℕ, ∀ i, ∀ᶠ s in cofinite, F i s ≤ g s := by
  obtain ⟨e, he⟩ := Countable.exists_injective_nat (List ℕ)
  let f (i : ι) (n : ℕ) := F i (Function.invFun e n)
  obtain ⟨u, hu⟩ := isEventuallyBounded_of_cardinal_lt
    (F := range f) (mk_range_le.trans_lt hi)
  refine ⟨u ∘ e, fun i ↦ ?_⟩
  have h : ∀ᶠ n in atTop, f i n ≤ u n := hu _ (mem_range_self i)
  rw [← Nat.cofinite_eq_atTop] at h
  exact (he.tendsto_cofinite.eventually h).mono fun s hs ↦ by
    simpa only [f, Function.leftInverse_invFun he s, Function.comp_apply] using hs

/-- If each requirement is fulfilled at all large successor indices at every state,
then one run fulfils each requirement at all sufficiently late steps. -/
theorem branch {S : Type} (hi : #ι < boundingNumber)
    (s₀ : S) (step : S → ℕ → S) (R : ι → S → S → Prop)
    (h : ∀ i s, ∀ᶠ n in atTop, R i s (step s n)) :
    ∃ u : ℕ → S, ∀ i, ∀ᶠ n in atTop, R i (u n) (u (n + 1)) := by
  let state (l : List ℕ) := l.foldr (fun n s ↦ step s n) s₀
  choose F hF using fun i l ↦ eventually_atTop.1 (h i (state l))
  obtain ⟨g, hg⟩ := diagonal hi F
  let path : ℕ → List ℕ := Nat.rec [] (fun _ l ↦ g l :: l)
  have len (n : ℕ) : (path n).length = n := by
    induction n with
    | zero => rfl
    | succ n ih => exact congrArg Nat.succ ih
  have hinj : Function.Injective path :=
    fun a b e ↦ (len a).symm.trans ((congrArg List.length e).trans (len b))
  refine ⟨fun n ↦ state (path n), fun i ↦ ?_⟩
  rw [← Nat.cofinite_eq_atTop]
  exact (hinj.tendsto_cofinite.eventually (hg i)).mono fun n hn ↦ hF i (path n) _ hn

end TopologyByExample.SetTheory.Bell
