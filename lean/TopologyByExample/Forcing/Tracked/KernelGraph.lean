/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.KernelCompact
public import TopologyByExample.Forcing.Tracked.Local

/-!
# Projection of the closed graph of attainable limits

A terminal point in the closure of the range is already a value of the
graph. Choose a sequence of index points whose fibres meet successively
smaller neighbourhoods of the terminal point. A cluster point of the
sequence still lies in the intersection of levels and its fibre contains
the terminal point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel FarRelationRows CompactPoints CompactPoints.Cells

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T : Space.{u}} {R k I δ ξ η α β U W x : ZFSet.{u}}
  {L : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- The intersection of the initial levels is countably compact. -/
theorem early_cluster (S : Prepared V R k I) (hδ : δ ∈ aleph1In V) {f : ZFSet.{u}}
    (hf : f ∈ V) (hff : ZFSet.IsFunc ZFSet.omega (aleph1In V) f)
    (he : ∀ i ∈ ZFSet.omega, Early I δ (apply f i)) :
    ∃ ξ ∈ aleph1In V, Early I δ ξ ∧ ∀ W ∈ realsIn V, Inside V R k ξ W →
      ∀ m ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, m ∈ n ∧ In k (apply f n) W := by
  obtain ⟨ξ, hξ, hc⟩ := S.points.cluster f hf hff
  refine ⟨ξ, hξ, fun α hα ↦ S.levels α (isOrdinal_aleph1In.isTransitive.mem_trans hα hδ)
    ξ hξ ?_, fun W hW hi m hm ↦ ?_⟩
  · intro B hB hall a ha hξa hfar
    obtain ⟨n, hn, -, hno⟩ := hc B hB a ha hfar hξa _ ZFSet.omega_zero
    exact hno (hall _ (ZFSet.mem_sep.mpr ⟨apply_mem_codomain hff hn, he n hn α hα⟩))
  · obtain ⟨a, ha, hξa, hfar⟩ := hi
    obtain ⟨n, hn, hmn, hno⟩ := hc _ (co_mem hW) a ha hfar hξa m hm
    exact ⟨n, hn, hmn, (S.setting.ultra (apply_mem_codomain hff hn) hW).resolve_right hno⟩

/-- Union of the fibres indexed by points in the first levels. -/
def projection (V : Set ZFSet.{u}) [TransitiveModel V] (T : Space.{u}) (R k I δ : ZFSet.{u})
    (L : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) : ZFSet.{u} :=
  ZFSet.sep (fun t ↦ ∃ ξ ∈ aleph1In V, Early I δ ξ ∧ t ∈ kernel V T R k δ L ξ) T.K

namespace Decisions

variable (h : Decisions V T R k I δ L) (S : Prepared V R k I)
  (hT : T.Good V) (hδ : δ ∈ aleph1In V)

include h S hT hδ

theorem projection_mem : projection V T R k I δ L ∈ V := by
  have hI := S.setting.seq_mem
  have hd := trans aleph1In_mem hδ
  have hw := aleph1In_mem (M := V)
  exact sep_mem_of_definable
    (by unfold Early At; zfdef [h.def_kernel S.setting hT hδ]) hT.k_mem

/-- No terminal points are added by taking the closure of the projection. -/
theorem project_terminal (hx : x ∈ T.X) (ha : T.Adh (projection V T R k I δ L) x) :
    ∃ ξ ∈ aleph1In V, Early I δ ξ ∧ x ∈ kernel V T R k δ L ξ := by
  obtain ⟨e, he, hef, hx', hbase⟩ := Space.local_base hT hx
  have hI := S.setting.seq_mem
  have hd := trans aleph1In_mem hδ
  have hK := hT.k_mem
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable (M := V)
    omega_mem aleph1In_mem
    (P := fun n ξ ↦ Early I δ ξ ∧ ∃ t ∈ T.K, t ∈ apply e n ∧ t ∈ kernel V T R k δ L ξ)
    (by unfold Early At; zfdef [h.def_kernel S.setting hT hδ]) fun n hn ↦ by
      obtain ⟨t, ht, hte⟩ := ha _ (apply_mem_codomain hef hn) (hx' n hn)
      obtain ⟨ht, ξ, hξ, hh, htx⟩ := ZFSet.mem_sep.mp ht
      exact ⟨ξ, hξ, hh, t, ht, hte, htx⟩
  obtain ⟨ξ, hξ, hearly, hcluster⟩ := early_cluster S hδ hf hff fun n hn ↦ (hfs n hn).1
  refine ⟨ξ, hξ, hearly, mem_kernel.mpr ⟨hT.x_sub hx, fun α hα W hW hi b hb hxb ↦ ?_⟩⟩
  obtain ⟨U, hU, hu, hun⟩ := shrink_inside S.setting hW hi
  obtain ⟨m, hm, hmb⟩ := hbase b hb hxb
  obtain ⟨n, hn, hmn, hnu⟩ := hcluster U hU hu m hm
  obtain ⟨t, -, hte, ht⟩ := (hfs n hn).2
  exact (mem_kernel.mp ht).2 α hα W hW (hun _ hnu) b hb (hmb n hn hmn hte)

end Decisions

end TopologyByExample.Forcing.Tracked
