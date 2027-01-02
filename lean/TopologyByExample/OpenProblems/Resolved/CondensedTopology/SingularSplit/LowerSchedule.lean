/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.CohenReal
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.CopyMemory
import TopologyByExample.Forcing.Cardinals.Cardinality
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The lower bound from flips on the restrictions to individual rows

A set of conditions of size below aleph omega mentions fewer than aleph omega
indices and labels. Hence it belongs to the past of a single row. A complete
suborder for that row, equipped with the action changing the bits of a new
Cohen real, gives the schedule.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Lower

open Forcing Forcing.TransitiveModel

variable {M : CTM.{u}} {D : Memory M.carrier} {P : ForcingPoset M.carrier}

variable {V : Set ZFSet.{u}} [TransitiveModel V] {C X : ZFSet.{u}}

private theorem small_union (hC : C ∈ V)
    (hsmall : ∃ η ∈ alephOmegaIn V, HasInjectionIn V C η) (hX : X ∈ V)
    {f : ZFSet.{u} → ZFSet.{u}} (hd : Definable2 V fun p x ↦ x ∈ f p)
    (hsub : ∀ p ∈ C, f p ⊆ X) (hcnt : ∀ p ∈ C, IsCountableIn V (f p)) :
    ∃ μ ∈ alephOmegaIn V,
      HasInjectionIn V (ZFSet.sep (fun x ↦ ∃ p ∈ C, x ∈ f p) X) μ := by
  obtain ⟨η, hη, hi⟩ := hsmall
  have hκ : alephOmegaIn V ∈ V := alephOmegaIn_mem
  have ho := isOrdinal_alephOmegaIn (M := V)
  have hω : ZFSet.omega ∈ alephOmegaIn V := alephNatIn_mem_alephOmegaIn 0
  obtain ⟨μ, hμ, hm, hc, hu, he⟩ := exists_infinite_cardinal_mem hκ ho
    (union_mem_of_isOrdinal ho hη hω) (fun _ h ↦ ZFSet.mem_union.mpr (.inr h))
  have hηm := trans hκ hη
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hcm := hasInjectionIn_trans hC hηm hm hi
    (hasInjectionIn_trans hηm (union_mem hηm hw) hm
      (hasInjectionIn_of_subset hηm (fun _ h ↦ ZFSet.mem_union.mpr (.inl h))) he)
  let U := ZFSet.sep (fun x ↦ ∃ p ∈ C, x ∈ f p) X
  have hU : U ∈ V := sep_mem_of_definable (by zfdef [hd]) hX
  refine ⟨μ, hμ, hasInjectionIn_of_cover hm hc hu hU hC hcm hd
    (fun _ h ↦ (ZFSet.mem_sep.mp h).2) ?_⟩
  intro p hp
  have hpm := trans hC hp
  have hfm : f p ∈ V := by
    have eq : f p = ZFSet.sep (fun x ↦ x ∈ f p) X := ZFSet.ext fun _ ↦
      ⟨fun hx ↦ ZFSet.mem_sep.mpr ⟨hsub p hp hx, hx⟩, fun hx ↦ (ZFSet.mem_sep.mp hx).2⟩
    rw [eq]
    exact sep_mem_of_definable (by zfdef [hd]) hX
  have eq : ZFSet.sep (fun x ↦ x ∈ f p) U = f p := ZFSet.ext fun _ ↦
    ⟨fun hx ↦ (ZFSet.mem_sep.mp hx).2,
      fun hx ↦ ZFSet.mem_sep.mpr ⟨ZFSet.mem_sep.mpr ⟨hsub p hp hx, p, hp, hx⟩, hx⟩⟩
  rw [eq]
  exact hasInjectionIn_trans hfm hw hm (hcnt p hp) (hasInjectionIn_of_subset hw hu)

variable (S : SplitCopy.Supported D P)

/-- All of a small set of conditions is supported on the past of one row. -/
theorem past (hC : C ∈ M.carrier) (hCP : C ⊆ P.P)
    (hc : ∃ η ∈ alephOmegaIn M.carrier, HasInjectionIn M.carrier C η) :
    ∃ k ∈ D.I, C ⊆ S.on (D.memIndices k) (D.active k) := by
  have hI := D.memI
  have hL := D.memL
  have hi : S.allIdx C ∈ M.carrier := sep_mem_of_definable (by zfdef [S.def_idx]) hI
  have hl : S.allLab C ∈ M.carrier := sep_mem_of_definable (by zfdef [S.def_lab]) hL
  obtain ⟨k, hk, -, hrem, hlab⟩ := D.cover _ _ hi ZFSet.sep_subset
    (small_union hC hc hI S.def_idx (fun p hp ↦ S.idx_sub p (hCP hp))
      (fun p hp ↦ S.idx_count p (hCP hp)))
    hl ZFSet.sep_subset (small_union hC hc hL S.def_lab (fun p hp ↦ S.lab_sub p (hCP hp))
      (fun p hp ↦ S.lab_count p (hCP hp)))
  refine ⟨k, hk, fun p hp ↦ S.mem_on.mpr ⟨hCP hp, ?_, ?_⟩⟩
  · intro x hx
    have hxi := S.idx_sub p (hCP hp) hx
    exact D.mem_memIndices.mpr ⟨hxi, hrem x (ZFSet.mem_sep.mpr ⟨hxi, p, hp, hx⟩)⟩
  · intro x hx
    have hxl := S.lab_sub p (hCP hp) hx
    exact D.mem_active.mpr ⟨hxl, hlab x (ZFSet.mem_sep.mpr ⟨hxl, p, hp, hx⟩)⟩


variable {S} {k : ZFSet.{u}}

/-- A complete suborder with an action extending the Cohen flips in one column.
The old conditions use their original representatives. -/
structure Row (S : SplitCopy.Supported D P) (k : ZFSet.{u}) where
  /-- The complete suborder for this row. -/
  Q : ForcingPoset M.carrier
  /-- Inclusion in the final iteration. -/
  final : CompleteEmbedding Q P
  /-- The flips restricted to the row. -/
  action : Symmetries Q
  /-- The set of columns in the Cohen part of this row. -/
  K : ZFSet.{u}
  /-- The column set belongs to the model. -/
  mem : K ∈ M.carrier
  /-- A distinguished column. -/
  ξ : ZFSet.{u}
  /-- The chosen column belongs to the array. -/
  col : ξ ∈ K
  /-- The embedding of initial Cohen conditions into the row. -/
  start : CompleteEmbedding (cohenPoset M.carrier K mem) Q
  /-- On the initial order each action changes just the designated bit. -/
  turn : ∀ n, ∀ p ∈ (cohenPoset M.carrier K mem).P,
    apply (action.move n).fn (apply start.fn p) =
      apply start.fn (Cohen.turn K (ZFSet.pair ξ (zfNat n)) p)
  /-- All conditions from the past of the row are fixed. -/
  fixed : ∀ p ∈ S.on (D.memIndices k) (D.active k), p ∈ Q.P ∧ apply final.fn p = p ∧
    ∀ n, apply (action.move n).fn p = p

/-- A single row treats all subsets of its past. -/
theorem Row.span (A : Row S k) (h : C ⊆ S.on (D.memIndices k) (D.active k)) :
    Nonempty (Span P C) := by
  refine Cohen.span A.mem A.col A.start A.final (CompleteEmbedding.id A.Q) A.action ?_ ?_
  · intro n p hp
    rw [CompleteEmbedding.id_apply (A.start.apply_mem_P hp),
      CompleteEmbedding.id_apply (A.start.apply_mem_P (Cohen.turn_mem _ hp))]
    exact A.turn _ _ hp
  intro p hp
  obtain ⟨hq, he, hf⟩ := A.fixed p (h hp)
  refine ⟨p, hq, he, fun n ↦ ?_⟩
  rw [CompleteEmbedding.id_apply hq]
  exact hf n

variable (S)

/-- The row suborders witness the support hypothesis at aleph omega. -/
theorem supported (rows : ∀ k ∈ D.I, Nonempty (Row S k)) :
    Supported P (alephOmegaIn M.carrier) P.P := by
  intro C hC hCP hc
  obtain ⟨k, hk, he⟩ := past S hC hCP hc
  obtain ⟨A⟩ := rows k hk
  exact A.span he

/-- The iteration admits the lower-bound schedule. -/
theorem scheduled (hcc : HasCCC M.carrier P) (rows : ∀ k ∈ D.I, Nonempty (Row S k)) :
    Scheduled P (alephOmegaIn M.carrier) :=
  (supported S rows).scheduled hcc P.P_mem subset_rfl
    (fun p hp ↦ ⟨p, hp, ForcingPoset.Le.refl hp⟩) alephOmegaIn_mem isOrdinal_alephOmegaIn
      (alephNatIn_mem_alephOmegaIn 0)

assert_standard_axioms scheduled

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Lower
