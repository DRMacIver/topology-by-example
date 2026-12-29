/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Orbit.Forest.Active
public import TopologyByExample.Forcing.FilledTowers.Orbit.Forest.Nodes
public import TopologyByExample.Forcing.CoherentTree.Poset
import Mathlib.Data.Set.Card
import TopologyByExample.Forcing.Cardinals.CountableCovers
import TopologyByExample.Forcing.FormulaMeta.Lib

/-!
# Chains in the joined forest

Along a chain the labels form an increasing family of finite sets,
so are determined by their sizes. For any one label the corresponding
heights form a chain in the order read at that label.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MixedTower.Orbit.Forest

open TransitiveModel

open CoherentTree

variable {V : Set ZFSet.{u}} {O C R A a b c i j k n x y z : ZFSet.{u}}

namespace Active

variable (ha : Active V O C R) (h₀ : ∅ ∈ O) (hc : Blocks O C)
include ha h₀ hc

theorem trans_arcs (hxy : ZFSet.pair x y ∈ arcs O C R)
    (hyz : ZFSet.pair y z ∈ arcs O C R) : ZFSet.pair x z ∈ arcs O C R := by
  obtain ⟨⟨a, i, rfl⟩, b, j, rfl⟩ := labels hxy
  obtain ⟨c, k, rfl⟩ := (labels hyz).2
  obtain ⟨ha', hi, _, hj, hij, h₁, rfl⟩ := mem_arcs.mp hxy
  obtain ⟨_, _, hc', hk, hjk, h₂, rfl⟩ := mem_arcs.mp hyz
  have e := (edge_trim hc hc' (ZFSet.mem_insert j j) hij).mpr h₁
  exact mem_arcs.mpr ⟨ha', hi, hc', hk, (hc.ord.mem hk).isTransitive _ hjk hij,
    ha.trans h₀ hc' hi hj hk e h₂, trim_trim (hc.ord.mem hj) hij⟩

private theorem pred_lt (hxy : i ∈ j)
    (hx : ZFSet.pair (ZFSet.pair a i) (ZFSet.pair c k) ∈ arcs O C R)
    (hy : ZFSet.pair (ZFSet.pair b j) (ZFSet.pair c k) ∈ arcs O C R) :
    ZFSet.pair (ZFSet.pair a i) (ZFSet.pair b j) ∈ arcs O C R := by
  obtain ⟨ha', hi, hc', hk, _, h₁, rfl⟩ := mem_arcs.mp hx
  obtain ⟨hb, hj, _, _, _, h₂, rfl⟩ := mem_arcs.mp hy
  exact mem_arcs.mpr ⟨ha', hi, hb, hj, hxy,
    (edge_trim hc hc' (ZFSet.mem_insert j j) hxy).mp (ha.pred h₀ hc' hi hj hk h₁ h₂ hxy),
    (trim_trim (hc.ord.mem hj) hxy).symm⟩

theorem tree (hx : ZFSet.pair x z ∈ arcs O C R)
    (hy : ZFSet.pair y z ∈ arcs O C R) :
    x = y ∨ ZFSet.pair x y ∈ arcs O C R ∨ ZFSet.pair y x ∈ arcs O C R := by
  obtain ⟨⟨a, i, rfl⟩, c, k, rfl⟩ := labels hx
  obtain ⟨b, j, rfl⟩ := (labels hy).1
  have h := mem_arcs.mp hx
  have h' := mem_arcs.mp hy
  rcases (hc.ord.mem h.2.1).mem_trichotomous (hc.ord.mem h'.2.1) with hlt | rfl | hgt
  · exact .inr (.inl (ha.pred_lt h₀ hc hlt hx hy))
  · exact .inl (congrArg (fun a ↦ ZFSet.pair a i)
      (h.2.2.2.2.2.2.trans h'.2.2.2.2.2.2.symm))
  exact .inr (.inr (ha.pred_lt h₀ hc hgt hy hx))

end Active

private theorem equal_size (h : HasBijectionIn V n a) :
    {x | x ∈ n}.ncard = {x | x ∈ a}.ncard := by
  obtain ⟨f, -, hf, hs⟩ := h
  refine Set.BijOn.ncard_eq (f := apply f) ⟨fun _ hx ↦ apply_mem_codomain hf.1 hx,
    fun _ hx _ hy h ↦ hf.apply_inj hx hy h, fun y hy ↦ ?_⟩
  obtain ⟨x, hx, he⟩ := hs.2 y hy
  exact ⟨x, hx, apply_eq_of_mem (isFunction_of_isFunc hf.1) he⟩

variable [TransitiveModel V]

private theorem countable_nested (hm : A ∈ V) (hf : ∀ a ∈ A, {x | x ∈ a}.Finite)
    (hs : ∀ a ∈ A, ∀ b ∈ A, a ⊆ b ∨ b ⊆ a) : IsCountableIn V A := by
  refine SouslinPair.countable_of_relation hm omega_mem isCountableIn_omega
    (R := fun a n ↦ HasBijectionIn V n a) ?_ ?_ ?_
  · unfold HasBijectionIn IsBijection IsInjection IsSurjection
    zfdef
  · intro a ha
    obtain ⟨m, h⟩ := isFiniteIn_of_finite (trans hm ha) (hf a ha)
    exact ⟨_, zfNat_mem_omega m, h⟩
  intro a ha b hb n _ h h'
  have e := (equal_size h).symm.trans (equal_size h')
  have he : {x | x ∈ a} = {x | x ∈ b} := by
    rcases hs a ha b hb with h | h
    · exact Set.eq_of_subset_of_ncard_le (fun _ hx ↦ h hx) e.ge (hf b hb)
    exact (Set.eq_of_subset_of_ncard_le (fun _ hx ↦ h hx) e.le (hf a ha)).symm
  exact ZFSet.ext (Set.ext_iff.mp he)

private theorem chain_countable (ha : Active V (aleph1In V) C R)
    (hc : Blocks (aleph1In V) C) (hm : A ∈ V) (hs : A ⊆ ZFSet.prod C (aleph1In V))
    (h : ∀ x ∈ A, ∀ y ∈ A, x ≠ y → ZFSet.pair x y ∈ arcs (aleph1In V) C R ∨
      ZFSet.pair y x ∈ arcs (aleph1In V) C R) : IsCountableIn V A := by
  have ho := aleph1In_mem (M := V)
  have hd : dom A ∈ V := dom_mem hm
  have hd' {a} (h : a ∈ dom A) : a ∈ C := by
    obtain ⟨_, h⟩ := mem_dom.mp h
    exact (ZFSet.pair_mem_prod.mp (hs h)).1
  have hn : IsCountableIn V (dom A) := by
    refine countable_nested hd (fun _ h ↦ (hc.mem.mp (hd' h)).2) ?_
    intro a ha b hb
    obtain ⟨i, hi⟩ := mem_dom.mp ha
    obtain ⟨j, hj⟩ := mem_dom.mp hb
    by_cases e : ZFSet.pair a i = ZFSet.pair b j
    · rw [(ZFSet.pair_inj.mp e).1]
      exact .inl fun _ h ↦ h
    rcases h _ hi _ hj e with h | h
    · obtain ⟨-, -, -, -, -, -, rfl⟩ := mem_arcs.mp h
      exact .inl (trim_subset _ _ _ _ _)
    obtain ⟨-, -, -, -, -, -, rfl⟩ := mem_arcs.mp h
    exact .inr (trim_subset _ _ _ _ _)
  let post (b x : ZFSet.{u}) := ∃ i ∈ aleph1In V, x = ZFSet.pair b i
  refine isCountableIn_of_cover hd hm hn (R := post) (by zfdef) ?_ ?_
  · intro b hb
    have hb' := trans hd hb
    let I := ZFSet.sep (fun i ↦ ZFSet.pair b i ∈ A) (aleph1In V)
    have hi : I ∈ V := sep_mem_of_definable (by zfdef) ho
    have hi' : IsCountableIn V I := by
      refine ha.chain (omega_subset_aleph1In ZFSet.omega_zero) rfl (hd' hb) hi
        ZFSet.sep_subset ?_
      intro i h₁ j h₂ hij
      obtain ⟨hi, hbi⟩ := ZFSet.mem_sep.mp h₁
      obtain ⟨hj, hbj⟩ := ZFSet.mem_sep.mp h₂
      have hne : ZFSet.pair b i ≠ ZFSet.pair b j := fun he ↦
        ZFSet.mem_irrefl _ ((ZFSet.pair_inj.mp he).2 ▸ hij)
      rcases h _ hbi _ hbj hne with h | h
      · exact (mem_arcs.mp h).2.2.2.2.2.1
      exact (ZFSet.mem_irrefl _ ((hc.ord.mem hj).isTransitive _ hij
        (mem_arcs.mp h).2.2.2.2.1)).elim
    refine SouslinPair.countable_of_relation (sep_mem_of_definable (by zfdef) hm) hi hi'
      (R := fun x i ↦ x = ZFSet.pair b i) (by zfdef) ?_ fun _ _ _ _ _ _ e e' ↦ e.trans e'.symm
    intro x hx
    obtain ⟨hx, i, hi, rfl⟩ := ZFSet.mem_sep.mp hx
    exact ⟨i, ZFSet.mem_sep.mpr ⟨hi, hx⟩, rfl⟩
  intro x hx
  obtain ⟨b, -, i, hi, rfl⟩ := ZFSet.mem_prod.mp (hs hx)
  exact ⟨b, mem_dom.mpr ⟨i, hx⟩, i, hi, rfl⟩

/-- The joined order is suitable for the specialising poset. -/
theorem Active.thin (ha : Active V (aleph1In V) C R) (hc : Blocks (aleph1In V) C)
    (hm : C ∈ V) (hr : R ∈ V) :
    ThinOrder V (ZFSet.prod C (aleph1In V)) (arcs (aleph1In V) C R) := by
  have h₀ : ∅ ∈ aleph1In V := omega_subset_aleph1In ZFSet.omega_zero
  exact ⟨irrefl, fun _ _ _ ↦ ha.trans_arcs h₀ hc,
    fun _ _ _ ↦ ha.tree h₀ hc, fun _ ↦ preds_countable hm hr,
    fun _ ↦ chain_countable ha hc⟩

end TopologyByExample.Forcing.MixedTower.Orbit.Forest
