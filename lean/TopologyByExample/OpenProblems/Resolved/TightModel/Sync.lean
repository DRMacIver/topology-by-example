/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Choices

/-!
# A club closed under the indices of earlier choices

Bound the indices level by level, then take common closure points of
these bounds. At a club height every earlier choice on the same branch
is one of the required lower sets.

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

open TreeTrace CoherentTree SouslinPair

namespace Data

variable (D : Data V)
  {M : CTM.{u}} (E : Data M.carrier) {G : Set ZFSet.{u}} (hg : IsGeneric E.treePoset G)

variable {C : ZFSet.{u}}

/-- Closure under all earlier choices. -/
def ClosedAt (f g δ : ZFSet.{u}) : Prop :=
  ∀ t ∈ D.T, dom t ∈ δ → ∀ A ∈ pool V, ZFSet.pair t A ∈ g → ∃ k ∈ δ, ZFSet.pair A k ∈ f

/-- Index bound for all nodes on one level. -/
def LevelBound (f g α j : ZFSet.{u}) : Prop :=
  ∀ t ∈ D.T, dom t = α → ∀ A ∈ pool V, ZFSet.pair t A ∈ g → ∃ k ∈ j, ZFSet.pair A k ∈ f

/-- Each level is countable. -/
theorem level_bound (h : D.Choices f g) (hα : α ∈ aleph1In V) :
    ∃ j ∈ aleph1In V, D.LevelBound f g α j := by
  have hp : pool V ∈ V := pool_mem
  have hf := h.indices
  have hg := h.mem
  let P (t k : ZFSet.{u}) := ∃ A ∈ pool V, ZFSet.pair t A ∈ g ∧ ZFSet.pair A k ∈ f
  obtain ⟨j, hj, hy⟩ := exists_countable_bound (level_mem D.tree hα)
    (level_count D.tree D.souslin hα)
    (R := P) (by unfold P; zfdef) (by
      intro t ht
      have ht' := (ZFSet.mem_sep.mp ht).1
      have ha := apply_mem_codomain h.func ht'
      exact ⟨_, apply_mem_codomain h.inj.1 ha, _, ha, graph h.func ht', graph h.inj.1 ha⟩)
  refine ⟨j, hj, fun t ht he A _ ha ↦ ?_⟩
  obtain ⟨k, hk, B, -, hb, h⟩ := hy t (ZFSet.mem_sep.mpr ⟨ht, he⟩)
  obtain rfl := (isFunction_of_isFunc ‹D.Choices f g›.func).2 t A B ha hb
  exact ⟨k, hk, h⟩

/-- There is a club of synchronized levels containing level zero. -/
theorem sync (h : D.Choices f g) :
    ∃ C ∈ V, IsClubIn V C ∧ ∅ ∈ C ∧ ∀ δ ∈ C, D.ClosedAt f g δ := by
  have ht := D.tree
  have hp : pool V ∈ V := pool_mem
  have hf := h.indices
  have hg := h.mem
  have hd : Definable2 V (D.LevelBound f g) := by unfold LevelBound; zfdef
  let P (i j : ZFSet.{u}) := ∀ α ∈ i, ∃ β ∈ j, D.LevelBound f g α β
  obtain ⟨C, hc, hcl, hclos⟩ := cofinal_club (V := V) (Q := P) (by unfold P; zfdef [hd]) (by
    intro i hi
    obtain ⟨γ, hγ, h⟩ := exists_countable_bound (trans aleph1In_mem hi)
      (isCountableIn_of_mem_aleph1In hi) hd
      (fun α hα ↦ D.level_bound h (isOrdinal_aleph1In.isTransitive.mem_trans hα hi))
    refine ⟨_, union_mem_of_isOrdinal isOrdinal_aleph1In (isLimitOrdinal_aleph1In.2.2 _ hi) hγ,
      ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _)), fun α hα ↦ ?_⟩
    obtain ⟨β, hβ, hb⟩ := h α hα
    exact ⟨β, ZFSet.mem_union.mpr (.inr hβ), hb⟩)
  refine ⟨_, insert_mem (empty_mem _) hc, ⟨?_, ?_, ?_⟩, ZFSet.mem_insert _ _, ?_⟩
  · intro i hi
    rcases ZFSet.mem_insert_iff.mp hi with rfl | hi
    · exact isOrdinal_aleph1In.isTransitive.mem_trans (zfNat_mem_omega 0) omega_mem_aleph1In
    exact hcl.1 hi
  · intro i hi
    obtain ⟨β, hβ, hib⟩ := hcl.2.1 _ hi
    exact ⟨β, ZFSet.mem_insert_of_mem _ hβ, hib⟩
  · intro δ hδ hn h
    refine ZFSet.mem_insert_of_mem _ (hcl.2.2 _ hδ hn fun i hi ↦ ?_)
    obtain ⟨γ, hγ, hiγ, hγδ⟩ := h i hi
    exact ⟨γ, (ZFSet.mem_insert_iff.mp hγ).resolve_left fun he ↦
      ZFSet.notMem_empty _ (he ▸ hiγ), hiγ, hγδ⟩
  intro δ hδ t ht htd A ha hta
  rcases ZFSet.mem_insert_iff.mp hδ with rfl | hδ
  · exact (ZFSet.notMem_empty _ htd).elim
  obtain ⟨b, _, htb, j, hj, h⟩ := (hclos _ hδ).2 _ htd
  obtain ⟨β, hβ, hb⟩ := h _ htb
  obtain ⟨k, hk, h⟩ := hb t ht rfl A ha hta
  have ho := (isOrdinal_aleph1In.mem (hcl.1 hδ)).isTransitive
  exact ⟨k, ho.mem_trans hk (ho.mem_trans hβ hj), h⟩

end Data

end IdealRead

end TopologyByExample.Forcing.TreePromises
