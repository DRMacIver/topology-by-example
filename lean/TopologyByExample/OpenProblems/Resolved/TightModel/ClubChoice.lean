/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Sync

/-!
# Taking a preliminary choice at the last club cut

Using the last club level reached by a node makes the choices coherent
modulo finite sets on the whole tree.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreePromises

open TransitiveModel CohenSymmetry StationaryIdeal

namespace IdealRead

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {A B L U X Y S J R T D f g t s r i j k b a p Ω δ α β γ : ZFSet.{u}}

variable {C : ZFSet.{u}}

/-- Every countable ordinal has a last preceding or equal club point
if the club contains zero. -/
theorem last_cut (hc : IsClubIn V C) (hz : ∅ ∈ C) (hδ : δ ∈ aleph1In V) :
    ∃ β ∈ C, β ⊆ δ ∧ ∀ α ∈ C, α ⊆ δ → α ⊆ β := by
  let Z := ZFSet.sep (fun α ↦ α ⊆ δ) C
  let β := ZFSet.sUnion Z
  have ho : β.IsOrdinal := isOrdinal_sUnion fun _ h ↦
    isOrdinal_aleph1In.mem (hc.1 (ZFSet.mem_sep.mp h).1)
  have hle : β ⊆ δ := by
    intro i hi
    obtain ⟨α, hα, hi⟩ := ZFSet.mem_sUnion.mp hi
    exact (ZFSet.mem_sep.mp hα).2 hi
  have hub (α) (hα : α ∈ C) (hs : α ⊆ δ) : α ⊆ β :=
    fun _ h ↦ ZFSet.mem_sUnion.mpr ⟨α, ZFSet.mem_sep.mpr ⟨hα, hs⟩, h⟩
  refine ⟨β, ?_, hle, hub⟩
  by_cases h : β ∈ C
  · exact h
  apply hc.2.2 β (ho.mem_of_subset_of_mem isOrdinal_aleph1In hle hδ)
    (fun he ↦ h (he.symm ▸ hz))
  intro i hi
  obtain ⟨α, hα, hi⟩ := ZFSet.mem_sUnion.mp hi
  obtain ⟨hα, hs⟩ := ZFSet.mem_sep.mp hα
  exact ⟨α, hα, hi, (((isOrdinal_aleph1In.mem (hc.1 hα)).subset_iff_eq_or_mem ho).mp
    (hub α hα hs)).resolve_left fun he ↦ h (he ▸ hα)⟩

/-- The last club predecessor s of t. -/
def Last (C t s : ZFSet.{u}) :=
  s ⊆ t ∧ dom s ∈ C ∧ ∀ α ∈ C, α ⊆ dom t → α ⊆ dom s

/-- Reading data at a club level. -/
structure Schedule (D : Data V) (f g C : ZFSet.{u}) : Prop extends D.Choices f g where
  /-- The chosen club is internal. -/
  cuts : C ∈ V
  /-- The levels are closed unbounded. -/
  club : IsClubIn V C
  /-- A first choice is always available. -/
  zero : ∅ ∈ C
  /-- Each node at a club level takes all earlier choices into account. -/
  closed : ∀ δ ∈ C, D.ClosedAt f g δ

namespace Schedule

variable {D : Data V} (h : Schedule D f g C)

include h

/-- The last predecessor exists. -/
theorem last (ht : t ∈ D.T) : ∃ s ∈ D.T, Last C t s := by
  obtain ⟨β, hb, hle, hmax⟩ := last_cut h.club h.zero (D.souslin.isOrdinal_dom ht)
  obtain ⟨s, hs, he, hst⟩ := TreePoset.exists_restrict D.souslin ht (h.club.1 hb) hle
  exact ⟨s, hs, hst, he.symm ▸ hb, he.symm ▸ hmax⟩

omit h in
/-- Last predecessors are monotone under extension. -/
theorem last_mono (hr : r ∈ D.T) (hst : t ⊆ r) (hx : Last C t s) (hy : Last C r b) :
    s ⊆ b := by
  have hsr : s ⊆ r := fun _ h ↦ hst (hx.1 h)
  exact TreePoset.subset_of_dom (TreePoset.tree_isFunction D.souslin hr)
    hsr hy.1 (hy.2.2 _ hx.2.1 (BranchLadder.dom_sub hsr))

/-- The choices on club levels grow modulo finite sets. -/
theorem grow (hs : s ∈ D.T) (ht : t ∈ D.T) (hc : dom t ∈ C) (hst : s ⊆ t) :
    AlmostSub (apply g s) (apply g t) := by
  have he := BranchLadder.dom_sub hst
  rcases ((isOrdinal_aleph1In.mem (D.souslin.isOrdinal_dom hs)).subset_iff_eq_or_mem
    (isOrdinal_aleph1In.mem (D.souslin.isOrdinal_dom ht))).mp he with he | he
  · obtain rfl := TreePoset.eq_of_dom (TreePoset.tree_isFunction D.souslin ht) hst
      (fun _ h ↦ h) he
    exact Set.finite_empty.subset fun _ hx ↦ (hx.2 hx.1).elim
  have hA := apply_mem_codomain h.func hs
  have hgs := graph h.func hs
  have ha := h.good _ _ hgs
  exact (h.good _ _ (graph h.func ht)).2.2 _ hA
    ⟨fun _ hi ↦ BranchLadder.dom_sub hst (ha.1 hi), D.accept_mono hst ha.2.1,
      h.closed _ hc s hs he _ hA hgs⟩

end Schedule

end IdealRead

end TopologyByExample.Forcing.TreePromises
