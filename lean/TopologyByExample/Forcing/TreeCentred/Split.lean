/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PnRows.Blocks
public import TopologyByExample.Forcing.PnRows.SouslinOrder
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Cardinals.AlephOneBounds
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Simultaneous cones in a Souslin order

Consider finitely many families of nodes tending to the first uncountable ordinal.
After restricting to an unbounded set of indices each family lies above a single
node, which we can require to be arbitrarily high. We can then split the last
family, keeping the common predecessors in all the other coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel

/-- The values of a function on `ω₁` tend to `ω₁` along the set of indices `I`. -/
structure Rising (V : Set ZFSet.{u}) [TransitiveModel V] (I g : ZFSet.{u}) : Prop where
  mem : g ∈ V
  func : ZFSet.IsFunc (aleph1In V) (aleph1In V) g
  high : ∀ β ∈ aleph1In V, ∃ γ ∈ aleph1In V, ∀ i ∈ I, γ ∈ i → β ∈ apply g i

variable {V : Set ZFSet.{u}} [TransitiveModel V] {I J g β S : ZFSet.{u}}

theorem Rising.mono (h : Rising V I g) (hj : J ⊆ I) : Rising V J g :=
  ⟨h.mem, h.func, fun β hb ↦ (h.high β hb).imp fun _ h ↦
    ⟨h.1, fun _ hj' ↦ h.2 _ (hj hj')⟩⟩

theorem _root_.TopologyByExample.Forcing.IsCofinalAleph1In.above
    (hu : IsCofinalAleph1In V I) (hio : I ⊆ aleph1In V) (hb : β ∈ aleph1In V) :
    IsCofinalAleph1In V (ZFSet.sep (fun i ↦ β ∈ i) I) := by
  intro ξ hξ
  obtain ⟨z, hz, h1, h2⟩ := exists_mem_aleph1In_above hξ hb
  obtain ⟨i, hi, hzi⟩ := hu _ hz
  have ht := (isOrdinal_aleph1In.mem (hio hi)).isTransitive
  exact ⟨_, ZFSet.mem_sep.mpr ⟨hi, ht.mem_trans h2 hzi⟩, ht.mem_trans h1 hzi⟩

/-- A rising function takes an unbounded set of indices to an unbounded set. -/
theorem Rising.range (h : Rising V I g) (hI : I ∈ V) (hio : I ⊆ aleph1In V)
    (hu : IsCofinalAleph1In V I) :
    ∃ X ∈ V, X ⊆ aleph1In V ∧ IsCofinalAleph1In V X ∧
      ∀ x ∈ X, ∃ i ∈ I, apply g i = x := by
  have := h.mem
  let X := ZFSet.sep (fun x ↦ ∃ i ∈ I, apply g i = x) (aleph1In V)
  refine ⟨X, sep_mem_of_definable (by zfdef) aleph1In_mem, ZFSet.sep_subset, fun β hβ ↦ ?_,
    fun _ h ↦ (ZFSet.mem_sep.mp h).2⟩
  obtain ⟨γ, hγ, hh⟩ := h.high _ hβ
  obtain ⟨i, hi, hγi⟩ := hu _ hγ
  exact ⟨_, ZFSet.mem_sep.mpr ⟨apply_mem_codomain h.func (hio hi), _, hi, rfl⟩, hh i hi hγi⟩

/-- If the values lie in a Souslin order, unboundedly many have a common high predecessor. -/
theorem Rising.exists_cone (h : Rising V I g) (hI : I ∈ V) (hio : I ⊆ aleph1In V)
    (hu : IsCofinalAleph1In V I) (hs : S ∈ V) (ht : IsSouslinOrder V (aleph1In V) S)
    (hb : β ∈ aleph1In V) :
    ∃ w ∈ aleph1In V, β ∈ w ∧ ∃ J ∈ V, J ⊆ I ∧ IsCofinalAleph1In V J ∧
      ∀ i ∈ J, ZFSet.pair w (apply g i) ∈ S := by
  have hg := h.mem
  have ho := isOrdinal_aleph1In (M := V)
  have hval {i} (hi : i ∈ I) := apply_mem_codomain h.func (hio hi)
  obtain ⟨γ, hγ, hgγ⟩ := h.high _ hb
  let L := ZFSet.sep (fun i ↦ γ ∈ i) I
  have hL : L ∈ V := sep_mem_of_definable (by have := trans aleph1In_mem hγ; zfdef) hI
  have hli : L ⊆ I := ZFSet.sep_subset
  have hlu := hu.above hio hγ
  by_contra hn
  let Bad (i j : ZFSet.{u}) := apply g i ∉ apply g j ∨ ZFSet.pair (apply g i) (apply g j) ∈ S
  obtain ⟨J, hJ, hjl, hju, hgood⟩ := exists_sparse (Bad := Bad) hL
    (fun _ hi ↦ hio (hli hi)) hlu (by unfold Bad; zfdef) fun i hi ↦ by
      have hv := hval (hli hi)
      let K := ZFSet.sep (fun j ↦ ZFSet.pair (apply g i) (apply g j) ∈ S) I
      have hk : K ∈ V := sep_mem_of_definable (by have := trans hL hi; zfdef) hI
      have hnu : ¬ IsCofinalAleph1In V K := fun h' ↦ hn ⟨_, hv,
        hgγ i (hli hi) (ZFSet.mem_sep.mp hi).2, K, hk, ZFSet.sep_subset, h',
        fun _ h ↦ (ZFSet.mem_sep.mp h).2⟩
      obtain ⟨θ, hθ, hθk⟩ := not_forall₂.mp hnu
      obtain ⟨δ, hδ, hδg⟩ := h.high _ hv
      obtain ⟨z, hz, h1, h2⟩ := exists_mem_aleph1In_above hθ hδ
      refine ⟨z, hz, fun j hj hij ↦ ?_⟩
      by_contra hjz
      have hw {x} (hx : x ∈ z) : x ∈ j := by
        rcases (ho.mem (hio (hli hj))).mem_trichotomous (ho.mem hz) with h | rfl | h
        exacts [(hjz h).elim, hx, (ho.mem (hio (hli hj))).isTransitive.mem_trans hx h]
      exact hij.elim (fun h' ↦ h' (hδg j (hli hj) (hw h2))) fun h' ↦
        hθk ⟨_, ZFSet.mem_sep.mpr ⟨hli hj, h'⟩, hw h1⟩
  have hji := hjl.trans hli
  obtain ⟨X, hx, hxo, hxu, he⟩ := (h.mono hji).range hJ (fun _ hi ↦ hio (hji hi)) hju
  obtain ⟨x, h1, y, h2, hxy⟩ := ht.antichain X hx hxo hxu
  obtain ⟨i, hi, rfl⟩ := he _ h1
  obtain ⟨j, hj, rfl⟩ := he _ h2
  have hlt := (ht.isTreeOrder.lt _ _ hxy).1
  rcases (ho.mem (hio (hji hi))).mem_trichotomous (ho.mem (hio (hji hj))) with h | rfl | h
  exacts [hgood i hi j hj h (.inr hxy), ZFSet.mem_irrefl _ hlt,
    hgood j hj i hi h (.inl (ZFSet.mem_asymm hlt))]

assert_standard_axioms Rising.exists_cone

/-- Split the last coordinate over a common high predecessor in every coordinate. -/
theorem IsSouslinOrder.exists_split (ht : IsSouslinOrder V (aleph1In V) S)
    (hs : S ∈ V) (hI : I ∈ V) (hio : I ⊆ aleph1In V) (hu : IsCofinalAleph1In V I)
    {m : ℕ} {g : ℕ → ZFSet.{u}} (hg : ∀ k ≤ m, Rising V I (g k)) (hb : β ∈ aleph1In V) :
    ∃ i ∈ I, ∃ j ∈ I, β ∈ i ∧ β ∈ j ∧ apply (g m) i ∈ apply (g m) j ∧
      ZFSet.pair (apply (g m) i) (apply (g m) j) ∉ S ∧ ∀ k ≤ m,
        ∃ w ∈ aleph1In V, β ∈ w ∧ ZFSet.pair w (apply (g k) i) ∈ S ∧
          ZFSet.pair w (apply (g k) j) ∈ S := by
  have cones (n : ℕ) (hn : n ≤ m + 1) :
      ∃ L ∈ V, L ⊆ I ∧ IsCofinalAleph1In V L ∧ (∀ i ∈ L, β ∈ i) ∧
        ∀ k < n, ∃ w ∈ aleph1In V, β ∈ w ∧ ∀ i ∈ L, ZFSet.pair w (apply (g k) i) ∈ S := by
    induction n with
    | zero =>
      exact ⟨_, sep_mem_of_definable (by have := TransitiveModel.trans aleph1In_mem hb; zfdef) hI,
        ZFSet.sep_subset, hu.above hio hb, fun _ h ↦ (ZFSet.mem_sep.mp h).2, by simp⟩
    | succ n ih =>
      obtain ⟨L, hL, hli, hlu, hβl, hc⟩ := ih (by omega)
      obtain ⟨w, hw, hβw, J, hJ, hjl, hju, hj⟩ :=
        ((hg n (by omega)).mono hli).exists_cone hL (hli.trans hio) hlu hs ht hb
      refine ⟨J, hJ, hjl.trans hli, hju, fun i hi ↦ hβl i (hjl hi), fun k hk ↦ ?_⟩
      rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hk) with h | rfl
      · obtain ⟨w, hw, hβw, h⟩ := hc k h
        exact ⟨_, hw, hβw, fun i hi ↦ h i (hjl hi)⟩
      · exact ⟨_, hw, hβw, hj⟩
  obtain ⟨L, hL, hli, hlu, hβl, hc⟩ := cones (m+1) le_rfl
  obtain ⟨X, hx, hxo, hxu, he⟩ :=
    ((hg _ le_rfl).mono hli).range hL (hli.trans hio) hlu
  obtain ⟨x, h1, y, h2, hxy, hn⟩ := ht.chain X hx hxo hxu
  obtain ⟨i, hi, rfl⟩ := he _ h1
  obtain ⟨j, hj, rfl⟩ := he _ h2
  refine ⟨i, hli hi, j, hli hj, hβl i hi, hβl j hj, hxy, hn, fun k hk ↦ ?_⟩
  obtain ⟨w, hw, hβw, h⟩ := hc k (by omega)
  exact ⟨_, hw, hβw, h i hi, h j hj⟩

assert_standard_axioms IsSouslinOrder.exists_split

end TopologyByExample.Forcing.PnRows
