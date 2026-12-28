/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TrivialAutomorphisms.RealNames
public import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Definability.Choice

/-!
# Closing an early model under choices of reals

A definable relation of the final extension assigns at least one real to
each subset of a fixed countable ground set. For each name for an input,
choose an output. Close a stage under the ground function taking indices
of inputs to indices of the resulting names for outputs.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.FiniteHitting

open Forcing Forcing.TransitiveModel

open IndependentSplitting TrivialAutomorphisms Forcing.MillerReflect Forcing.OCAZFC

variable {V : Set ZFSet.{u}} [TransitiveModel V] {I p D : ZFSet.{u}}

private def decoded (I p X : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun i ↦ apply p i ∈ X) I

private theorem exists_decoded (hp : p ∈ V) (hi : IsInjection I ZFSet.omega p)
    (hD : D ∈ V) (hs : D ⊆ I) :
    ∃ X ∈ V, X ⊆ ZFSet.omega ∧ decoded I p X = D := by
  let X := ZFSet.sep (fun n ↦ ∃ i ∈ D, apply p i = n) ZFSet.omega
  refine ⟨X, sep_mem_of_definable (by zfdef) omega_mem, ZFSet.sep_subset, ?_⟩
  ext i
  simp only [decoded, X, ZFSet.mem_sep]
  refine ⟨fun h ↦ ?_, fun hd ↦ ⟨hs hd, apply_mem_codomain hi.1 (hs hd), i, hd, rfl⟩⟩
  obtain ⟨hi', -, j, hj, he⟩ := h
  exact hi.apply_inj (hs hj) hi' he ▸ hj

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}} {β : ZFSet.{u}}

/-- Arbitrarily late stages contain a witness for each input belonging to
the stage. The relation itself is only required to be definable at the end. -/
theorem exists_closed_stage (hG : IsGeneric (B.poset B.index_top) G)
    (hCH : CHIn M.carrier) (hI : I ∈ M.carrier) (hc : IsCountableIn M.carrier I)
    {P : ZFSet.{u} → ZFSet.{u} → Prop} (hd : Definable2 (St hG B.index_top) P)
    (h : ∀ D ∈ St hG B.index_top, D ⊆ I → ∃ X ∈ St hG B.index_top, X ⊆ ZFSet.omega ∧ P D X)
    (hβ : β ∈ aleph2In M.carrier) :
    ∃ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), β ∈ α ∧
      ∀ D ∈ St hG (B.index_lt hα), D ⊆ I →
        ∃ X ∈ St hG (B.index_lt hα), X ⊆ ZFSet.omega ∧ P D X := by
  obtain ⟨p, hp, hpi⟩ := hc
  obtain ⟨E, hE⟩ := exists_realNames_of_ch hCH
  let t (i) := decoded I p (realAt E (gs (G := G) B.index_top) i)
  have hs := ground_subset hG B.index_top
  have h2 := hs aleph2In_mem
  have ht : DefTerm (St hG B.index_top) fun ρ ↦ t (ρ 0) := by
    have hI' := hs hI
    have hp' := hs hp
    have hE' := hs hE.mem
    have hg := gs_mem hG B.index_top
    unfold t decoded realAt
    zfdef
  obtain ⟨u, hu, huf, hv⟩ := exists_selector_of_definable h2 (powersetIn_mem omega_mem)
    (P := fun i X ↦ P (t i) X) (hd.app ht (.var 1)) fun i hi ↦ by
      have hm : t i ∈ St hG B.index_top := ht.mem (fun _ ↦ i) fun _ ↦ trans h2 hi
      obtain ⟨X, hX, hx, h'⟩ := h _ hm ZFSet.sep_subset
      exact ⟨X, (mem_powersetIn omega_mem).mpr ⟨hX, hx⟩, h'⟩
  obtain ⟨f, hf, hff, hfv⟩ := hE.exists_code hG hu huf
  have hQ := ClosureTest.of_bound (M := M.carrier) (R := fun i j ↦ ZFSet.pair i j ∈ f)
    (by zfdef) fun i hi ↦ ⟨_, apply_mem_codomain hff hi, (pair_mem_iff_eq_apply hff hi).mpr rfl⟩
  obtain ⟨α, hα, hβα, hb, hcl⟩ := ((hE.closureTest hCH).and hQ).exists_closed hβ
  have hr : ClosedFor (RealClosed M.carrier E) α := hcl.mono fun _ _ h ↦ h.1
  have hαs := isOrdinal_aleph2In.isTransitive _ hα
  have hsub := ground_subset hG (B.index_lt hα)
  refine ⟨α, hα, hβα, fun D hD hDs ↦ ?_⟩
  obtain ⟨X, hX, hx, rfl⟩ := exists_decoded (hsub hp) hpi hD hDs
  obtain ⟨i, hi, rfl⟩ := hE.exists_realAt_stage hG hα hb hr hX hx
  obtain ⟨γ, -, hiγ, -, hf'⟩ := hcl i hi
  obtain ⟨j, hj, hij⟩ := hf' i hiγ
  obtain rfl := (pair_mem_iff_eq_apply hff (hαs hi)).mp hij
  refine ⟨_, hE.realAt_mem hsub (gs_mem hG (B.index_lt hα)) (hαs hj), realAt_subset, ?_⟩
  rw [hE.realAt_stage hG hα hr hi, hE.realAt_stage hG hα hr hj, hfv i (hαs hi)]
  exact hv i (hαs hi)

end TopologyByExample.FiniteHitting
