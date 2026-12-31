/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PnRows.Blocks
public import TopologyByExample.Forcing.TreeCentred.Levels
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Cardinals.AlephOneBounds
import TopologyByExample.Forcing.CoveredNodes.Delta
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.RandomSouslin.Unbounded

/-!
# Simultaneous cones in an Aronszajn order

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

/-- If the values lie in an Aronszajn order, unboundedly many have a common high predecessor. -/
theorem Rising.exists_cone (h : Rising V I g) (hI : I ∈ V) (hio : I ⊆ aleph1In V)
    (hu : IsCofinalAleph1In V I) (hs : S ∈ V) (ht : IsAronszajnOrder V (aleph1In V) S)
    (hb : β ∈ aleph1In V) :
    ∃ w ∈ aleph1In V, β ∈ w ∧ ∃ J ∈ V, J ⊆ I ∧ IsCofinalAleph1In V J ∧
      ∀ i ∈ J, ZFSet.pair w (apply g i) ∈ S := by
  have hg := h.mem
  have ho := isOrdinal_aleph1In (M := V)
  have hval {i} (hi : i ∈ I) := apply_mem_codomain h.func (hio hi)
  obtain ⟨δ, hδ, hd⟩ := ht.2 _ hb
  obtain ⟨γ, hγ, hgγ⟩ := h.high _ hδ
  let L := ZFSet.sep (fun i ↦ γ ∈ i) I
  have hL : L ∈ V := sep_mem_of_definable (by have := trans aleph1In_mem hγ; zfdef) hI
  have hli : L ⊆ I := ZFSet.sep_subset
  have hlu := hu.above hio hγ
  have := trans aleph1In_mem hb
  obtain ⟨w, hw, hu⟩ := hlu.exists_fibre hL (hli.trans hio) (trans aleph1In_mem hδ)
    (isCountableIn_of_mem_aleph1In hδ) (K := fun i x ↦ β ∈ x ∧ ZFSet.pair x (apply g i) ∈ S)
    (by zfdef) fun i hi ↦ hd _ (hval (hli hi)) (hgγ _ (hli hi) (ZFSet.mem_sep.mp hi).2)
  have hw' := ho.isTransitive _ hδ hw
  obtain ⟨i, hi, -⟩ := hu _ hb
  have := trans aleph1In_mem hw'
  exact ⟨_, hw', (ZFSet.mem_sep.mp hi).2.1, _, sep_mem_of_definable (by zfdef) hL,
    fun _ h ↦ hli (ZFSet.sep_subset h), hu, fun _ h ↦ (ZFSet.mem_sep.mp h).2.2⟩

assert_standard_axioms Rising.exists_cone

/-- Split the last coordinate over a common high predecessor in every coordinate. -/
theorem IsAronszajnOrder.exists_split (ht : IsAronszajnOrder V (aleph1In V) S)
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
  obtain ⟨x, h1, y, h2, hxy, hn⟩ : ∃ x ∈ X, ∃ y ∈ X, x ∈ y ∧ ZFSet.pair x y ∉ S := by
    by_contra! h
    exact not_isCountableIn_of_cofinal hx hxo hxu (ht.1.chain X hx (fun _ h ↦ hxo h) h)
  obtain ⟨i, hi, rfl⟩ := he _ h1
  obtain ⟨j, hj, rfl⟩ := he _ h2
  refine ⟨i, hli hi, j, hli hj, hβl i hi, hβl j hj, hxy, hn, fun k hk ↦ ?_⟩
  obtain ⟨w, hw, hβw, h⟩ := hc k (by omega)
  exact ⟨_, hw, hβw, h i hi, h j hj⟩

assert_standard_axioms IsAronszajnOrder.exists_split

end TopologyByExample.Forcing.PnRows
