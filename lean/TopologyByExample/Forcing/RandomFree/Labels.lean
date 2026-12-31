/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomFree.Limits
public import TopologyByExample.Forcing.RandomFree.Proposals
public import TopologyByExample.Forcing.RandomFree.Size
import TopologyByExample.Forcing.Iteration.FiniteSupport.Transfer

/-!
# A labelled order for a triangular array

Let the rows of a relation code all good finite sets. Present the
forcing as a preorder on the first uncountable ordinal and label each
condition by its finite set of points. These labels fulfil the listed
request.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomFree

open TransitiveModel FarRelationRows CanjarIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]

local notation "W" => aleph1In V

variable {T A S : ZFSet.{u}}

/-- The rows of `S` cover all good finite sets for `T`. -/
@[expose] def Covers (V : Set ZFSet.{u}) [TransitiveModel V] (T S : ZFSet.{u}) : Prop :=
  ∀ s ∈ finSubsetsIn V (aleph1In V), Good V T s →
    ∃ β ∈ aleph1In V, ∀ x ∈ s, ZFSet.pair β x ∈ S

/-- Row coverage passes to earlier stages with the same countable ordinals. -/
theorem Covers.anti {N : Set ZFSet.{u}} [TransitiveModel N] (h : Covers V T S)
    (he : aleph1In N = W) : Covers N T S := by
  intro s hs hg
  rw [mem_finSubsetsIn_iff aleph1In_mem, he] at hs
  rw [he]
  apply h s ((mem_finSubsetsIn_iff aleph1In_mem).mpr hs)
  unfold Good column at hg ⊢
  rwa [he] at hg

/-- The order with finite point sets and promises gives a labelled preserving
preorder at any CH stage containing the array. -/
theorem Sparse.labelled (ht : Sparse V T) (hc : CHIn V) (ha : A ∈ V)
    (hi : Increasing W A) (hu : Unbounded V W A) (hd : Downward A) (hs : Covers V T S) :
    ∃ R ∈ V, R ⊆ ZFSet.prod W W ∧ KeepingOrder V W ZFSet.omega A R ∧ Labelled V W R S := by
  obtain ⟨θ, hθ, hr⟩ := ht.reaches
  let Q := order ht.mem hθ
  have hw := aleph1In_mem (M := V)
  obtain ⟨π, hπ, hf, h0, hsur⟩ := exists_surjection_map_empty Q hw
    (omega_subset_aleph1In ZFSet.omega_zero) (ht.size hc hθ)
  let R := ZFSet.pairSep (fun ξ η ↦ Q.Le (apply π ξ) (apply π η)) W W
  have hR (ξ) (hξ : ξ ∈ W) (η) (hη : η ∈ W) :
      ZFSet.pair ξ η ∈ R ↔ Q.Le (apply π ξ) (apply π η) :=
    pair_mem_pairSep.trans ⟨fun h ↦ h.2.2, fun h ↦ ⟨hξ, hη, h⟩⟩
  have hg := ht.limits hθ
  let P (ξ x : ZFSet.{u}) := x ∈ fst (apply π ξ)
  have hp : Definable2 V P :=
    DefinablePred.mem' (.var 1) (defTerm_fst (.apply (.const hπ) (.var 0)))
  refine ⟨R, pullback_le_mem Q hw hπ, ?_, keepingOrder_pullback hg.hasCCC
    (hg.keeps ha hi hu hd) hπ hf h0 hsur hR, _, pairSep_mem hp hw hw, ?_, ?_, ?_⟩
  · intro z hz
    obtain ⟨ξ, hξ, η, hη, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩
  · intro ξ hξ
    obtain ⟨hfin, hg⟩ := label (apply_mem_codomain hf hξ)
    obtain ⟨β, hb, h⟩ := hs _ hfin hg
    exact ⟨β, hb, fun x _ hx ↦ h x (pair_mem_pairSep.mp hx).2.2⟩
  · intro ξ hξ η hη hle x hx hz
    have h := le_iff.mp ((hR η hη ξ hξ).mp hle)
    exact pair_mem_pairSep.mpr ⟨hη, hx, h.2.2.1 (pair_mem_pairSep.mp hz).2.2⟩
  · intro γ hγ ξ hξ
    obtain ⟨p, hl, x, hx, hγx⟩ := hr _ (apply_mem_codomain hf hξ) γ hγ
    obtain ⟨η, hη, he⟩ := hsur p hl.mem_left
    have hxw := subset_of_mem_finSubsetsIn hw (label hl.mem_left).1 hx
    refine ⟨η, hη, (hR η hη ξ hξ).mpr (by rwa [he]), x, hxw, hγx,
      pair_mem_pairSep.mpr ⟨hη, hxw, ?_⟩⟩
    unfold P
    rwa [he]

end TopologyByExample.Forcing.RandomFree
