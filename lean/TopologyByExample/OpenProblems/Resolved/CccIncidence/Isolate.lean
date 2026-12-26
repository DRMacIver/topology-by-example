/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Sequences

/-!
# Choosing isolated points from a large set

Fix a small neighbourhood of each point in advance. At a countable
stage all the chosen neighbourhoods can be avoided in one row. Another
row avoids the closure of all sufficiently low points of the large
set, including the points chosen earlier. This gives both separations
needed for an uncountable discrete set.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ENS

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]
namespace BasicSpace

variable {D A B U W K S F H E a c f g x y w α β γ δ κ : ZFSet.{u}}

open RowHitting

/-- A choice of small basic neighbourhoods. -/
def Shrinks (κ D F c : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc κ D c ∧ ∀ y ∈ κ, y ∈ apply c y ∧ Tiny κ D F (apply c y)

/-- All points have chosen small neighbourhoods in the model. -/
theorem shrinks (h : Cores (aleph1In V) D F) (hd : D ∈ V) (hf : F ∈ V) :
    ∃ c ∈ V, Shrinks (aleph1In V) D F c := by
  have h1 : aleph1In V ∈ V := aleph1In_mem
  exact exists_selector_of_definable h1 hd
    (P := fun y U ↦ y ∈ U ∧ Tiny (aleph1In V) D F U)
    (by unfold Tiny Miss; zfdef) h.2.2.2.2

/-- The large set meets every row and has small initial segments. -/
def Supply (κ D F B : ZFSet.{u}) : Prop :=
  B ⊆ κ ∧ (∀ α ∈ κ, ∃ x ∈ B, ZFSet.pair α x ∈ F) ∧ ∀ α ∈ κ, Tiny κ D F (B ∩ α)

/-- The next point exceeds the stage ordinal, can be separated from the
earlier points and avoids all earlier chosen neighbourhoods. -/
def Isolate (D B c α g x : ZFSet.{u}) : Prop :=
  α ∈ x ∧ (∃ U ∈ D, x ∈ U ∧ ∀ i ∈ α, ∀ y ∈ B, ZFSet.pair i y ∈ g → y ∉ U) ∧
    ∀ i ∈ α, ∀ y ∈ B, ZFSet.pair i y ∈ g → ∀ W ∈ D, ZFSet.pair y W ∈ c → x ∉ W

/-- One step of the recursion. -/
theorem isolate (h : Cores (aleph1In V) D F) (hd : D ∈ V) (hf : F ∈ V)
    (hb : B ∈ V) (hs : Supply (aleph1In V) D F B) (hc : c ∈ V)
    (ht : Shrinks (aleph1In V) D F c) (ha : α ∈ aleph1In V)
    (hg : g ∈ V) (hgf : ZFSet.IsFunc α B g) : ∃ x ∈ B, Isolate D B c α g x := by
  have h1 : aleph1In V ∈ V := aleph1In_mem
  let R (i β : ZFSet.{u}) := ∃ y ∈ B, ZFSet.pair i y ∈ g ∧ y ∈ β ∧
    ∃ W ∈ D, ZFSet.pair y W ∈ c ∧ ∀ x ∈ aleph1In V, ZFSet.pair β x ∈ F → Miss D W x
  have hr : Definable2 V R := by unfold R Miss; zfdef
  obtain ⟨γ, hγ, he⟩ := exists_countable_bound (trans h1 ha) (isCountableIn_of_mem_aleph1In ha)
    hr fun i hi ↦ by
      have hy := apply_mem_codomain hgf hi
      have hy' := hs.1 hy
      obtain ⟨β, hβ, ht'⟩ := (ht.2 _ hy').2
      obtain ⟨δ, hδ, hd'⟩ := threshold isOrdinal_aleph1In hy' hβ
      have hk := isLimitOrdinal_aleph1In.2.2 _ hδ
      obtain ⟨h₁, h₂⟩ := hd' _ hk (ZFSet.mem_insert _ _)
      exact ⟨_, hk, _, hy, edge hgf hi, h₁, _, apply_mem_codomain ht.1 hy', edge ht.1 hy',
        fun x hx hm ↦ ht' x hx (h.2.1 _ hβ _ hk h₂ _ hx hm)⟩
  obtain ⟨δ, hδ, hδ'⟩ := hs.2.2 _ hγ
  obtain ⟨η, hη, hη'⟩ := threshold isOrdinal_aleph1In hγ hδ
  obtain ⟨ε, hε, hε'⟩ := threshold isOrdinal_aleph1In hη ha
  have hk := isLimitOrdinal_aleph1In.2.2 _ hε
  obtain ⟨hηk, hαk⟩ := hε' _ hk (ZFSet.mem_insert _ _)
  obtain ⟨hγk, hδk⟩ := hη' _ hk hηk
  obtain ⟨x, hx, hxf⟩ := hs.2.1 _ hk
  have hx' := hs.1 hx
  obtain ⟨U, hu, hxu, hu'⟩ := hδ' x hx' (h.2.1 _ hδ _ hk hδk _ hx' hxf)
  refine ⟨x, ?_, ?_⟩
  · exact hx
  refine ⟨?_, ⟨U, hu, hxu, ?_⟩, ?_⟩
  · have hn := h.2.2.1 _ hk _ hx' hxf
    rcases (isOrdinal_aleph1In.mem ha).mem_trichotomous (isOrdinal_aleph1In.mem hx')
      with hh | rfl | hh
    · exact hh
    · exact (hn hαk).elim
    exact (hn ((isOrdinal_aleph1In.mem hk).isTransitive.mem_trans hh hαk)).elim
  · intro i hi y hy hm hyu
    obtain ⟨β, hβ, z, _, hz, hzβ, _⟩ := he i hi
    have ey := (isFunction_of_isFunc hgf).2 i y z hm hz
    exact hu' _ hyu (ZFSet.mem_inter.mpr ⟨hy,
      (isOrdinal_aleph1In.mem hγ).isTransitive.mem_trans (ey.symm ▸ hzβ) hβ⟩)
  intro i hi y _ hm W _ hw hxw
  obtain ⟨β, hβ, z, _, hz, _, Z, _, hZ, ht'⟩ := he i hi
  obtain rfl := (isFunction_of_isFunc hgf).2 i y z hm hz
  obtain rfl := (isFunction_of_isFunc ht.1).2 y W Z hw hZ
  have hβ' := isOrdinal_aleph1In.isTransitive.mem_trans hβ hγ
  have hβk := (isOrdinal_aleph1In.mem hk).isTransitive.mem_trans hβ hγk
  obtain ⟨O, _, hxo, hO⟩ := ht' _ hx' (h.2.1 _ hβ' _ hk hβk _ hx' hxf)
  exact hO _ hxo hxw

end BasicSpace

end TopologyByExample.Forcing.ENS
