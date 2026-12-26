/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Branch.Numbers

/-!
# Induced maps on the levels of the numbered tree

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBranch

open TransitiveModel

open CaptureGuides
open CaptureVertices (def_app app_mem graph)

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
variable {Ω π α β γ η ξ k l a b n B D E X Y R S T p q x y z f m t L A g d u v e : ZFSet.{u}}

/-- The label on a numbered node includes the copy index. -/
def nameOf (L α k : ZFSet.{u}) := apply (apply L α) k

/-- The map between two levels relates every node to its ancestor. -/
def Connects (S L β α f : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc ZFSet.omega ZFSet.omega f ∧
  ∀ l ∈ ZFSet.omega, ∃ x ∈ S, ∃ y ∈ S, ∃ n ∈ ZFSet.omega,
    nameOf L α (apply f l) = ZFSet.pair x n ∧ nameOf L β l = ZFSet.pair y n ∧ x ⊆ y

/-- Coordinated numberings and ancestor maps. -/
structure Numbered (V : Set ZFSet.{u}) [TransitiveModel V] (S L π : ZFSet.{u})
    extends Labels V S L where
  /-- The map table is internal. -/
  table : π ∈ V
  /-- Each table entry sends a node to its ancestor on the specified level. -/
  connects : ∀ β ∈ aleph1In V, ∀ α ∈ aleph1In V, α ⊆ β →
    Connects S L β α (apply π (ZFSet.pair β α))

namespace Labels

variable (H : Labels V S L)
include H

/-- The height of the named node is exactly its level. -/
theorem dom_eq (ha : α ∈ aleph1In V) (hk : k ∈ ZFSet.omega)
    (he : nameOf L α k = ZFSet.pair x n) : dom x = α := by
  obtain ⟨y, -, hd, m, -, hh⟩ := (H.level _ ha).1 _ hk
  rw [(ZFSet.pair_inj.mp (he.symm.trans hh)).1]
  exact hd

/-- A single ancestor map exists in the model. -/
theorem map (hb : β ∈ aleph1In V) (ha : α ∈ aleph1In V) (hs : α ⊆ β) :
    ∃ f ∈ powersetIn V (ZFSet.prod ZFSet.omega ZFSet.omega), Connects S L β α f := by
  have ha' := trans aleph1In_mem ha
  have hb' := trans aleph1In_mem hb
  have hl := H.mem
  have ht := H.tree
  have hd : Definable2 V fun l k ↦ ∃ x ∈ S, ∃ y ∈ S, ∃ n ∈ ZFSet.omega,
      nameOf L α k = ZFSet.pair x n ∧ nameOf L β l = ZFSet.pair y n ∧ x ⊆ y := by
    unfold nameOf
    zfdef [def_app, app_mem]
  obtain ⟨f, hf, hff, hh⟩ := exists_selector_of_definable omega_mem omega_mem hd (by
    intro l hl
    obtain ⟨y, hy, hdom, n, hn, he⟩ := (H.level _ hb).1 _ hl
    obtain ⟨x, hx, hd, hx'⟩ := TreePoset.exists_restrict H.souslin hy ha (hdom.symm ▸ hs)
    obtain ⟨k, hk, hk'⟩ := (H.level _ ha).2.1 _ hx hd _ hn
    exact ⟨_, hk, _, hx, _, hy, _, hn, hk', he, hx'⟩)
  exact ⟨_, (mem_powersetIn (prod_mem omega_mem omega_mem)).mpr ⟨hf, hff.1⟩, hff, hh⟩

/-- Simultaneous choice of the level maps. -/
theorem numbered : ∃ π, Numbered V S L π := by
  let Ω := aleph1In V
  have hl := H.mem
  have ht := H.tree
  have ho : Ω ∈ V := aleph1In_mem
  have hd : Definable2 V fun p f ↦ ∀ β ∈ Ω, ∀ α ∈ Ω, p = ZFSet.pair β α → α ⊆ β →
      Connects S L β α f := by
    unfold Connects nameOf
    zfdef [def_app, app_mem]
  obtain ⟨π, hp, -, h⟩ := exists_selector_of_definable (prod_mem ho ho)
    (powersetIn_mem (prod_mem omega_mem omega_mem)) hd (by
      intro p hp
      obtain ⟨β, hb, α, ha, rfl⟩ := ZFSet.mem_prod.mp hp
      by_cases hs : α ⊆ β
      · obtain ⟨f, hf, he⟩ := H.map hb ha hs
        refine ⟨_, hf, ?_⟩
        rintro _ - _ - eq -
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp eq
        exact he
      refine ⟨_, (mem_powersetIn (prod_mem omega_mem omega_mem)).mpr
        ⟨empty_mem _, ZFSet.empty_subset _⟩, ?_⟩
      rintro _ - _ - eq h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp eq
      exact (hs h).elim)
  exact ⟨_, H, hp, fun _ hb _ ha ↦ h _ (ZFSet.pair_mem_prod.mpr ⟨hb, ha⟩) _ hb _ ha rfl⟩

end Labels


end TopologyByExample.Forcing.CaptureBranch
