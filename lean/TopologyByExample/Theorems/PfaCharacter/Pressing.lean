/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PfaCharacter.Filter

/-!
# A common bound below the crossing marks

Fodor's lemma yields cofinally many cuts whose lower marks lie below one fixed bound.
Every intermediate mark must be inserted just before the chosen crossing mark.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.PfaCharacter

open Set Topology TopologicalSpace OrdinalCombinatorics CompactHausdorff

variable {X : Type} [TopologicalSpace X]

open Order SetTheory Position
local notation "I₁" => OrdinalCombinatorics.OmegaOne
private local instance : OrderBot I₁ := WellFoundedLT.toOrderBot I₁

private theorem bounds (p : I₁ → Position X) :
    ∃ g : I₁ → I₁, ∀ i ∈ Ioi (⊥ : I₁), g i < i ∧
      ∀ c ∈ (p i).marks, c.y.index < i → c.y.index ≤ g i := by
  refine Classical.axiomOfChoice (β := fun _ : I₁ ↦ I₁)
    (r := fun i j ↦ i ∈ Ioi (⊥ : I₁) → j < i ∧
      ∀ c ∈ (p i).marks, c.y.index < i → c.y.index ≤ j) ?_
  intro i
  by_cases hn : {c ∈ (p i).marks | c.y.index < i}.Nonempty
  · obtain ⟨a, ha, hs⟩ := Set.exists_max_image _ (fun c ↦ c.y.index) ((p i).finite.sep _) hn
    exact ⟨a.y.index, fun _ ↦ ⟨ha.2, fun c hc hi ↦ hs c ⟨hc, hi⟩⟩⟩
  exact ⟨⊥, fun hi ↦ ⟨hi, fun c hc he ↦ (hn ⟨c, hc, he⟩).elim⟩⟩

variable [CompactSpace X] [T2Space X]

theorem pressing {p : I₁ → Position X} {a : I₁ → Mark X}
    (ha : ∀ i, Crosses (p i) (a i) i) (hc : ∀ i j, Compatible (p i) (p j)) :
    ∃ S : Set I₁, IsCofinal S ∧ ∀ i ∈ S, ∀ j ∈ S, (a i).y.index < j →
      (a i).y.x ∈ (a j).y.U ∧ (a j).y.x ∈ (a i).y.future.val := by
  obtain ⟨g, hg⟩ := bounds p
  have ht : IsStationary (Ioi (⊥ : I₁)) := by
    intro C hC
    obtain ⟨i, hi, -⟩ := (hC.inter omegaOne_cof_ne_aleph0 (isClub_Ioi ⊥)).isCofinal ⊥
    exact ⟨i, hi.2, hi.1⟩
  obtain ⟨γ, hγ⟩ := fodor_omegaOne ht (g := g) (fun i hi ↦ (hg i hi).1)
  refine ⟨_, hγ.isCofinal, ?_⟩
  intro i hi j hj hij
  obtain ⟨r, hir, hjr⟩ := hc i j
  have hlow : (a i).y.index < (a j).y.index := hij.trans_le (ha j).2.1
  have hhi : g j < (a i).y.index := hj.2.trans_lt
    (hi.2.symm.trans_lt ((hg i hi.1).1.trans_le (ha i).2.1))
  have hb (c) (h : c ∈ (p j).marks) (hl : c.y.index < (a j).y.index) :
      c.y.index ≤ g j :=
    (hg j hj.1).2 c h (lt_of_not_ge (fun he ↦ hl.not_ge ((ha j).2.2 c h he)))
  have hm := hir.1 (ha i).1
  refine ⟨hjr.2 _ hm (fun h ↦ hhi.not_ge (hb _ h hlow)) _ (ha j).1 hlow ?_,
    (before_of_index hm (hjr.1 (ha j).1) hlow).later⟩
  exact fun c h hl he ↦ ((hhi.trans hl).not_ge (hb c h he)).elim

end TopologyByExample.PfaCharacter
