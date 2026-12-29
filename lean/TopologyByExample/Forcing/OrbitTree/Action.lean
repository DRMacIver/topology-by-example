/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitTree.Codes
import TopologyByExample.Forcing.Cardinals.Finite
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The action on the labels of the first coordinate

A label for a tree node goes to the label for its flip. All unused labels are fixed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitTree

open TransitiveModel SouslinPair

/-- An action table on the labels of the tree order. -/
structure LabelAction (V : Set ZFSet.{u}) [TransitiveModel V] (T c e π : ZFSet.{u}) : Prop
    extends Labels V T c e where
  action : π ∈ V
  func_action : ∀ g ∈ finSubsetsIn V (aleph1In V),
    ZFSet.IsFunc (aleph1In V) (aleph1In V) (apply π g)
  at_code : ∀ g ∈ finSubsetsIn V (aleph1In V), ∀ t ∈ T,
    apply (apply π g) (code c t) = code c (flip g t)
  off : ∀ g ∈ finSubsetsIn V (aleph1In V), ∀ i ∈ aleph1In V,
    (∀ t ∈ T, i ≠ code c t) → apply (apply π g) i = i

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T c e g h i k s t π : ZFSet.{u}}

private def Changes (g t s : ZFSet.{u}) : Prop :=
  dom s = dom t ∧ ∀ i ∈ dom t, ∀ b ∈ zfNat 2, ZFSet.pair i b ∈ s ↔
    (b = zfNat 1 ↔ (i ∈ g ↔ ZFSet.pair i (zfNat 1) ∉ t))

private theorem changes_iff (hs : Bin (dom s) s) : Changes g t s ↔ s = flip g t := by
  constructor
  · rintro ⟨he, hn⟩
    ext z
    constructor
    · intro hz
      obtain ⟨i, hi, b, hb, rfl⟩ := hs.cases hz
      rw [he] at hi
      exact mem_flip.mpr ⟨hi, hb, (hn i hi b hb).mp hz⟩
    intro hz
    obtain ⟨i, hi, b, hb, rfl⟩ := (bin_flip _ _).cases hz
    exact (hn i hi b hb).mpr (mem_flip.mp hz).2.2
  rintro rfl
  exact ⟨dom_flip, fun _ hi _ hb ↦ by rw [mem_flip, and_iff_right hi, and_iff_right hb]⟩

private def Permutes (T c g i k : ZFSet.{u}) : Prop :=
  (∀ t ∈ T, i = code c t → ∀ s ∈ T, Changes g t s → k = code c s) ∧
    ((∀ t ∈ T, i ≠ code c t) → k = i)

private theorem Labels.permutes (hc : Labels V T c e)
    (hg : g ∈ finSubsetsIn V (aleph1In V)) (hi : i ∈ aleph1In V) :
    ∃ k ∈ aleph1In V, Permutes T c g i k := by
  by_cases hx : ∃ t ∈ T, i = code c t
  · obtain ⟨t, ht, rfl⟩ := hx
    have hf := IsFiniteIn.finite ((mem_finSubsetsIn aleph1In_mem).mp hg).2.2
    refine ⟨_, hc.code_mem (hc.closed ht hf), ?_, fun he ↦ (he _ ht rfl).elim⟩
    intro u hu htu s hs h
    obtain rfl := hc.inj.apply_inj ht hu (eq_of_insert_self_eq htu)
    rw [(changes_iff (hc.binary hs)).mp h]
  exact ⟨_, hi, fun t ht he ↦ (hx ⟨t, ht, he⟩).elim, fun _ ↦ rfl⟩

/-- The table implementing all finite flips belongs to the ground model. -/
theorem Labels.exists_action (hc : Labels V T c e) : ∃ π, LabelAction V T c e π := by
  have hw := aleph1In_mem (M := V)
  have ht := hc.nodes
  have hj := hc.coding
  have h1 := zfNat_mem (M := V) 1
  have h2 := zfNat_mem (M := V) 2
  let P (g f : ZFSet.{u}) := ∀ i ∈ aleph1In V, Permutes T c g i (apply f i)
  have total (g) (hg : g ∈ finSubsetsIn V (aleph1In V)) :
      ∃ f ∈ funsIn V (aleph1In V) (aleph1In V), P g f := by
    have hv := trans (finSubsetsIn_mem hw) hg
    obtain ⟨f, hf, hf', hs⟩ := exists_selector_of_definable hw hw (P := Permutes T c g)
      (by unfold Permutes Changes code; zfdef) fun _ hi ↦ hc.permutes hg hi
    exact ⟨_, (mem_funsIn hw hw).mpr ⟨hf, hf'⟩, hs⟩
  obtain ⟨π, hp, hp', hs⟩ := exists_selector_of_definable (finSubsetsIn_mem hw) (funsIn_mem hw hw)
    (P := P) (by unfold P Permutes Changes code; zfdef) total
  refine ⟨π, hc, hp, fun _ hg ↦ ((mem_funsIn hw hw).mp (apply_mem_codomain hp' hg)).2,
    fun g hg t ht ↦ ?_, fun g hg i hi ↦ (hs g hg i hi).2⟩
  have hf := IsFiniteIn.finite ((mem_finSubsetsIn hw).mp hg).2.2
  have hz := hc.closed ht hf
  exact (hs _ hg _ (hc.code_mem ht)).1 _ ht rfl _ hz ((changes_iff (hc.binary hz)).mpr rfl)

/-- A flip action on a merging Souslin tree. -/
structure Action (V : Set ZFSet.{u}) [TransitiveModel V] (T c e π : ZFSet.{u}) : Prop
    extends Codes V T c e, LabelAction V T c e π

theorem Codes.exists_action (hc : Codes V T c e) : ∃ π, Action V T c e π := by
  obtain ⟨π, hp⟩ := hc.toLabels.exists_action
  exact ⟨π, hc, hp.action, hp.func_action, hp.at_code, hp.off⟩

end TopologyByExample.Forcing.OrbitTree
