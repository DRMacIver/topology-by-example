/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Chosen

/-!
# Labels arbitrarily high on the final branch

For every countable cut the nodes of later labels are dense
in the tree. This remains true in an outer transitive model.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel TreePromises TreePromises.IdealRead Requests

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Chart

variable (D : Chart V) {M : CTM.{u}} (E : Chart M.carrier)
  {A B X Y L U W T R I f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}
  {G : Set ZFSet.{u}}

open CoherentTree SouslinPair BranchLadder

variable {F H J C d e v w : ZFSet.{u}}

open PPointLimit ProperIteration ENS PartitionTight Parts

variable {P Z l c γ τ : ZFSet.{u}}

namespace Selection

variable {D E} (P₀ : D.Selection) (P₁ : E.Selection)
  {H₀ : Set ZFSet.{u}} {u₀ l₀ : ZFSet.{u}}

/-- Every node is extended by the node of a high selected label. -/
theorem cones (hg : IsGeneric P₁.poset G) (hα : α ∈ aleph1In M.carrier) (ht : t ∈ E.T) :
    ∃ a ∈ P₁.chosen G, α ∈ left a ∧ t ⊆ point a := by
  have ha := trans aleph1In_mem hα
  have hv := trans E.tree ht
  have hH := P₁.deck.levels
  have hL := P₁.deck.labels
  let R (q : ZFSet.{u}) := ∃ i ∈ q, α ∈ P₁.deck.ht i ∧ t ⊆ point (P₁.deck.label i)
  have hd : Definable1 M.carrier R := by
    unfold R Deck.ht Deck.label
    zfdef [Widths.point_def (V := M.carrier), Deck.def_apply (V := M.carrier)]
    all_goals first
      | exact fun _ ha _ hb ↦ apply_mem ha hb
      | exact fun _ ha ↦ (closed (closed ha).2).2
  obtain ⟨q, hq, ⟨i, hi, h, h'⟩, _⟩ := hg.meets_definable_denseBelow hg.one_mem hd (by
    intro p hp _
    obtain ⟨q, h, hr⟩ := P₁.tall p hp α hα t ht
    exact ⟨q, h.mem_left, h, hr⟩)
  rw [P₁.height (P₁.deck.entry (hg.subset hq) hi)] at h
  exact ⟨_, P₁.choose hg hq hi, h, h'⟩

/-- The branch meets high labels after an arbitrary intervening extension. -/
theorem on_branch (hg : IsGeneric P₁.poset G) {N : CTM.{u}}
    (hs : (M.extend P₁.poset hg).carrier ⊆ N.carrier)
    {ht : E.T ∈ N.carrier} {hu : IsBinarySouslinTreeIn N.carrier E.T}
    (hh : IsGeneric (b3SouslinTreePoset E.T ht hu) H₀) (hα : α ∈ aleph1In M.carrier) :
    ∃ a ∈ P₁.chosen G, α ∈ left a ∧ point a ∈ H₀ := by
  have ha := hs (subset_genericExtension P₁.poset hg.one_mem (trans aleph1In_mem hα))
  have hl := hs (P₁.chosen_mem hg)
  let R (d : ZFSet.{u}) := ∃ a ∈ P₁.chosen G, α ∈ left a ∧ d = point a
  have hd : Definable1 N.carrier R := by
    unfold R
    zfdef [Widths.point_def (V := N.carrier), Kit.fst_def (V := N.carrier)]
    exact fun _ ha ↦ (closed ha).1
  obtain ⟨d, h, ⟨a, h', ha', he⟩, _⟩ := hh.meets_definable_denseBelow hh.one_mem hd (by
    intro t ht' _
    obtain ⟨a, h, ha, hs⟩ := P₁.cones hg hα ht'
    have hp := (E.unpack (ZFSet.mem_sep.mp h).1).2.2.1
    exact ⟨_, hp, (@souslinTreePoset_le_iff N E.T ht hu _ _).mpr ⟨hp, ht', hs⟩, a, h, ha, rfl⟩)
  exact ⟨a, h', ha', he ▸ h⟩

end Selection

end Chart

end TopologyByExample.Forcing.LevelSelection
