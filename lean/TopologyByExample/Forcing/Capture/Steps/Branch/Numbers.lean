/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Branch.Bijection
public import TopologyByExample.Forcing.RandomSouslin.Tree
public import TopologyByExample.Forcing.TreePoset.Nodes

/-!
# Numbering the levels of countably many copies of a Souslin tree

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

/-- Each letter codes exactly one node and its copy index, and conversely. -/
def Numbers (S α f : ZFSet.{u}) : Prop :=
  (∀ k ∈ ZFSet.omega, ∃ x ∈ S, dom x = α ∧ ∃ n ∈ ZFSet.omega, apply f k = ZFSet.pair x n) ∧
  (∀ x ∈ S, dom x = α → ∀ n ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, apply f k = ZFSet.pair x n) ∧
  ∀ k ∈ ZFSet.omega, ∀ l ∈ ZFSet.omega, apply f k = apply f l → k = l

/-- Suitable numbering tables are definable. -/
theorem numbers_def (hs : S ∈ V) : Definable2 V (Numbers S) := by
  unfold Numbers
  zfdef [def_app, app_mem]

/-- Countably many copies of a nonempty countable set admit a numbering. -/
theorem copies (ha : A ∈ V) (h : IsCountableIn V A) (hx : x ∈ A) :
    HasBijectionIn V ZFSet.omega (ZFSet.prod A ZFSet.omega) := by
  have hp := prod_mem ha (omega_mem (M := V))
  have hx' := trans ha hx
  refine bijection_of_injections omega_mem hp ?_
    (isCountableIn_prod ha omega_mem h isCountableIn_omega)
  have hd : Definable2 V fun k p ↦ p = ZFSet.pair x k := by zfdef
  obtain ⟨f, hf, hf', he⟩ := exists_selector_of_definable omega_mem hp hd
    fun _ hk ↦ ⟨_, ZFSet.pair_mem_prod.mpr ⟨hx, hk⟩, rfl⟩
  refine ⟨_, hf, isInjection_of_apply_inj hf' fun k hk l hl h ↦ ?_⟩
  rw [he _ hk, he _ hl] at h
  exact (ZFSet.pair_inj.mp h).2

/-- Number a given level. -/
theorem numbers (hs : S ∈ V) (h : IsBinarySouslinTreeIn V S) (ha : α ∈ aleph1In V) :
    ∃ f ∈ powersetIn V (ZFSet.prod ZFSet.omega (ZFSet.prod S ZFSet.omega)), Numbers S α f := by
  let A := ZFSet.sep (fun x ↦ dom x = α) S
  have ha' := trans aleph1In_mem ha
  have hA : A ∈ V := sep_mem_of_definable (by zfdef) hs
  have hc : IsCountableIn V A := by
    refine h.2.2.2.2.2 A hA ZFSet.sep_subset fun x hx y hy hn hxy ↦ hn ?_
    obtain ⟨hyS, hyd⟩ := ZFSet.mem_sep.mp hy
    exact TreePoset.eq_of_dom (TreePoset.tree_isFunction h hyS) hxy (fun _ h ↦ h)
      ((ZFSet.mem_sep.mp hx).2.trans hyd.symm)
  have h0 : dom (∅ : ZFSet.{u}) ⊆ α := by
    intro k hk
    obtain ⟨_, hv⟩ := mem_dom.mp hk
    exact (ZFSet.notMem_empty _ hv).elim
  obtain ⟨x, hx, hd, -⟩ := h.2.2.2.2.1 _ h.empty_mem _ ha h0
  obtain ⟨f, hf, hfi, hfs⟩ := copies hA hc (x := x) (ZFSet.mem_sep.mpr ⟨hx, hd⟩)
  refine ⟨f, (mem_powersetIn (prod_mem omega_mem (prod_mem hs omega_mem))).mpr ⟨hf, ?_⟩,
    ?_, ?_, fun _ hk _ hl ↦ hfi.apply_inj hk hl⟩
  · intro z hz
    obtain ⟨k, hk, p, hp, rfl⟩ := ZFSet.mem_prod.mp (hfi.1.1 hz)
    obtain ⟨x, hx, n, hn, rfl⟩ := ZFSet.mem_prod.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨hk, ZFSet.pair_mem_prod.mpr ⟨ZFSet.sep_subset hx, hn⟩⟩
  · intro k hk
    obtain ⟨x, hx, n, hn, he⟩ := ZFSet.mem_prod.mp (apply_mem_codomain hfi.1 hk)
    exact ⟨x, (ZFSet.mem_sep.mp hx).1, (ZFSet.mem_sep.mp hx).2, _, hn, he⟩
  intro x hx hd n hn
  obtain ⟨k, hk, hp⟩ := hfs.2 _ (ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sep.mpr ⟨hx, hd⟩, hn⟩)
  exact ⟨_, hk, apply_eq_of_mem (isFunction_of_isFunc hfi.1) hp⟩

/-- A numbering at each countable level. -/
structure Labels (V : Set ZFSet.{u}) [TransitiveModel V] (S L : ZFSet.{u}) : Prop where
  /-- The tree is internal. -/
  tree : S ∈ V
  /-- The tree is Souslin. -/
  souslin : IsBinarySouslinTreeIn V S
  /-- The table is internal. -/
  mem : L ∈ V
  /-- The entries number their levels. -/
  level : ∀ α ∈ aleph1In V, Numbers S α (apply L α)

/-- Number all levels simultaneously. -/
theorem exists_level_labels (hs : S ∈ V) (h : IsBinarySouslinTreeIn V S) : ∃ L, Labels V S L := by
  obtain ⟨L, hl, -, hh⟩ := exists_selector_of_definable aleph1In_mem
    (powersetIn_mem (prod_mem omega_mem (prod_mem hs omega_mem))) (numbers_def hs)
    fun _ ha ↦ numbers hs h ha
  exact ⟨_, hs, h, hl, hh⟩


end TopologyByExample.Forcing.CaptureBranch
