/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.ScottBool.RegularOpen
public import TopologyByExample.OpenProblems.Definitions
public import Mathlib.Data.Finset.Max

/-!
# Independent pairs of regular opens and discrete sets

These are the Boolean-algebra induction and compactness steps from §2.14 of
Saharon Shelah, *Remarks on the numbers of ideals of Boolean algebra and open
sets of a topology*. They also work for relatively compact neighborhoods.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section
open Set
open TopologyByExample.OpenProblems.Solutions.ScottBool
namespace TopologyByExample.OpenProblems.Solutions.ShelahWeight

variable {I B : Type*} [LinearOrder I] [BooleanAlgebra B]

/-- Hypotheses available after pressing down the upper and lower projections
in Shelah's chain. They involve only finite algebra operations. -/
structure Projected (C : I → Set B) (u v : I → B) (a b : B) : Prop where
  /-- The two constant projections leave a nonzero interval. -/
  gap : ¬ a ≤ b
  /-- The upper projection belongs to every selected stage. -/
  mem_hi : ∀ i, a ∈ C i
  /-- The lower projection belongs to every selected stage. -/
  mem_lo : ∀ i, b ∈ C i
  /-- Each stage is closed under binary meets. -/
  inf_mem : ∀ i {x y}, x ∈ C i → y ∈ C i → x ⊓ y ∈ C i
  /-- Each stage is closed under complementation. -/
  compl_mem : ∀ i {x}, x ∈ C i → xᶜ ∈ C i
  /-- Earlier inner opens belong to every later stage. -/
  old_u : ∀ i j, i < j → u i ∈ C j
  /-- Earlier outer opens belong to every later stage. -/
  old_v : ∀ i j, i < j → v i ∈ C j
  /-- The constant upper projection is the least old upper bound on the inner open. -/
  upper : ∀ i {x}, x ∈ C i → u i ≤ x → a ≤ x
  /-- The constant lower projection is the greatest old lower bound on the outer open. -/
  lower : ∀ i {x}, x ∈ C i → x ≤ v i → x ≤ b

/-- Arbitrary finite positive and negative specifications have nonzero Boolean meet. -/
theorem finite_patterns {C : I → Set B} {u v : I → B} {a b : B} (h : Projected C u v a b)
    (w : I → Bool) (s : Finset I) :
    ∃ z : B, z ≠ ⊥ ∧ z ≤ a ∧ z ≤ bᶜ ∧
      (∀ i ∈ s, z ≤ if w i then u i else (v i)ᶜ) ∧
      ∀ j, (∀ i ∈ s, i < j) → z ∈ C j := by
  classical
  induction s using Finset.induction_on_max with
  | empty =>
    refine ⟨a ⊓ bᶜ, ?_, inf_le_left, inf_le_right, by simp, fun j _ ↦ ?_⟩
    · intro h0
      exact h.gap (by simpa using (le_compl_iff_disjoint_right.mpr
        (disjoint_iff.mpr h0) : a ≤ bᶜᶜ))
    · exact h.inf_mem j (h.mem_hi j) (h.compl_mem j (h.mem_lo j))
  | insert i s hlt ih =>
    obtain ⟨z, hz, hza, hzb, hs, hmem⟩ := ih
    have hzi := hmem i hlt
    let q := if w i then u i else (v i)ᶜ
    have hq : z ⊓ q ≠ ⊥ := by
      intro h0
      cases hi : w i with
      | false =>
        have hzv : z ≤ v i := by
          simpa [q, hi] using (le_compl_iff_disjoint_right.mpr (disjoint_iff.mpr h0) : z ≤ qᶜ)
        exact hz (le_bot_iff.mp ((le_inf (h.lower i hzi hzv) hzb).trans_eq inf_compl_eq_bot))
      | true =>
        have huz : u i ≤ zᶜ := by
          simpa [q, hi] using (le_compl_iff_disjoint_left.mpr (disjoint_iff.mpr h0) : q ≤ zᶜ)
        have hzz := hza.trans (h.upper i (h.compl_mem i hzi) huz)
        exact hz (by simpa using (disjoint_self.mp (le_compl_iff_disjoint_right.mp hzz)))
    refine ⟨z ⊓ q, hq, inf_le_left.trans hza, inf_le_left.trans hzb, ?_, ?_⟩
    · intro j hj
      rcases Finset.mem_insert.mp hj with rfl | hj
      · exact inf_le_right
      · exact inf_le_left.trans (hs _ hj)
    · intro j hj
      refine h.inf_mem j (hmem j fun m hm ↦ hj _ (Finset.mem_insert_of_mem hm)) ?_
      have hij := hj i (Finset.mem_insert_self _ _)
      cases hi : w i with
      | false => simpa [q, hi] using h.compl_mem j (h.old_v i j hij)
      | true => simpa [q, hi] using h.old_u i j hij

variable {X : Type*} [TopologicalSpace X]

/-- Finite realizability of all single-positive patterns produces a relatively discrete
family once each inner open has compact closure inside its outer open. -/
theorem discrete_of_patterns {u v : I → Set X} (hv : ∀ i, IsOpen (v i))
    (hK : ∀ i, IsCompact (closure (u i))) (huv : ∀ i, closure (u i) ⊆ v i)
    (hp : ∀ i (s : Finset I), ∃ x ∈ u i, ∀ j ∈ s, j ≠ i → x ∉ v j) :
    ∃ f : I → X, Function.Injective f ∧ IsDiscrete (range f) := by
  classical
  have one (i : I) : ∃ x ∈ v i, ∀ j, j ≠ i → x ∉ v j := by
    let T (j : I) := if j = i then univ else (v j)ᶜ
    obtain ⟨x, hx, h⟩ := (hK i).inter_iInter_nonempty T
      (fun j ↦ by by_cases hj : j = i <;> simp [T, hj, (hv j).isClosed_compl]) (fun s ↦ by
        obtain ⟨x, hx, h⟩ := hp i s
        refine ⟨x, subset_closure hx, mem_iInter₂.mpr fun j hj ↦ ?_⟩
        by_cases hji : j = i
        · simp [T, hji]
        · simpa [T, hji] using h j hj hji)
    exact ⟨x, huv i hx, fun j hj ↦ by simpa [T, hj] using mem_iInter.mp h j⟩
  choose f hf he using one
  refine ⟨f, fun i j hij ↦ by
    by_contra hne
    exact he i j (Ne.symm hne) (hij ▸ hf j), ?_⟩
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
  rintro _ ⟨i, rfl⟩
  refine ⟨v i, hv i, subset_antisymm ?_ (singleton_subset_iff.mpr ⟨hf i, ⟨i, rfl⟩⟩)⟩
  rintro _ ⟨hx, j, rfl⟩
  by_cases hji : j = i
  · simp [hji]
  · exact (he j i (Ne.symm hji) hx).elim

/-- The algebraic configurations of §2.14 give discrete subspaces of the original space. -/
theorem discrete_of_projected {C : I → Set (RegOpen X)} {u v : I → RegOpen X}
    {a b : RegOpen X} (h : Projected C u v a b)
    (hK : ∀ i, IsCompact (closure (u i).val)) (huv : ∀ i, closure (u i).val ⊆ (v i).val) :
    ∃ f : I → X, Function.Injective f ∧ IsDiscrete (range f) := by
  classical
  apply discrete_of_patterns (u := fun i ↦ (u i).val) (v := fun i ↦ (v i).val)
    (fun i ↦ (v i).isOpen) hK huv
  intro i s
  obtain ⟨z, hz, _, _, hloc, _⟩ := finite_patterns h (fun j ↦ decide (j = i)) (insert i s)
  obtain ⟨x, hx⟩ := ne_empty_iff_nonempty.mp (RegOpen.eq_bot_iff'.not.mp hz)
  refine ⟨x, (show z ≤ u i by simpa using hloc i (Finset.mem_insert_self _ _)) hx, ?_⟩
  intro j hj hji
  have hzj : z ≤ (v j)ᶜ := by simpa [hji] using hloc j (Finset.mem_insert_of_mem hj)
  exact interior_subset (hzj hx)

end TopologyByExample.OpenProblems.Solutions.ShelahWeight
