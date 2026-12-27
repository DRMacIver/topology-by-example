/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Laver.LevelFusion
public import TopologyByExample.Forcing.Laver.Slalom
public import TopologyByExample.Forcing.LaverHitting.Support
public import TopologyByExample.Forcing.Model.DependentChoice
public import TopologyByExample.Forcing.Sequence.Subtrees

/-!
# Preserving a hitting set through Laver fusion

A pure decision supported by sufficiently many trees of the original family
can be made while protecting the nodes of a given fusion level. Repeat on
the resulting supported trees and fuse to meet countably many requirements.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M] {T : ZFSet.{u}}

namespace LaverHitting

variable {N E A : ZFSet.{u}}

/-- Closure of N under restrictions at finite nodes. -/
@[expose] def ConeClosed (M : Set ZFSet.{u}) (N : ZFSet.{u}) : Prop :=
  ∀ W ∈ N, IsLaverTree M W → ∀ v ∈ W, subtreeAt W v ∈ N

/-- A supported tree admits a supported refinement preserving a prescribed
fusion level, provided pure refinements exist on each member of N. -/
theorem refine_level (hT : IsLaverTree M T) (n : ℕ) (hN : ConeClosed M N) (hA : A ∈ M)
    (h : Supported M N T)
    (hgood : ∀ W ∈ N, IsLaverTree M W → ∀ w, IsLaverStem W w → Good M A W w) :
    ∃ S, LaverLeAt M (zfNat n) S T ∧ Supported M A S := by
  obtain ⟨S, hs, F, hF, hc⟩ := laver_keep_pieces_at hT n (P := Supported M A)
    (fun s hs t ht hst ↦ by
      obtain ⟨hU, hut⟩ := isLaverTree_laverSubtree hT hs ht hst
      obtain ⟨V, hv, hv', hh⟩ := Good.of_support hU hut hA (h.cone hT hs ht hst hN) hgood
      exact ⟨V, hv.trans (laverPoset_le_iff.mpr ⟨hU, hT, subtreeAt_subset⟩), hv', hh⟩)
  exact ⟨S, hs, Supported.of_cover hc (fun i ↦ (hF i).1) fun i ↦ (hF i).2⟩

theorem definable2_predense (Q : ForcingPoset M) : Definable2 M (IsPredenseBelow Q) := by
  have ht := TransitiveModel.trans (M := M)
  refine (Delta0Pred.ball_const ht Q.P_mem
    ((Q.delta0_le 0 2).imp (Delta0Pred.bex ht 1
      (Q.delta0_compat 1 0)))).toDefinable.of_iff fun _ _ ↦ ?_
  exact ⟨fun h r hr ↦ h r hr.mem_left hr, fun h r _ hr ↦ h r hr⟩

/-- Fuse countably many predensity requirements while retaining support
during the construction. -/
theorem fusion (hT : IsLaverTree M T) (ht : T ∈ N) (hn : N ∈ M) (hN : ConeClosed M N)
    (ha : A ∈ M) (hc : IsCountableIn M A)
    (hgood : ∀ E ∈ A, ∀ W ∈ N, IsLaverTree M W → ∀ w, IsLaverStem W w →
      Good M (ready M N E) W w) :
    ∃ S, (laverPoset M).Le S T ∧ ∀ E ∈ A, IsPredenseBelow (laverPoset M) E S := by
  rcases (isCountableIn_iff_empty_or_surj ha).mp hc with rfl | ⟨g, hg, hfunc, hsur⟩
  · exact ⟨T, .refl (mem_laverP.mpr hT), fun E hE ↦ (ZFSet.notMem_empty E hE).elim⟩
  let Q := laverPoset M
  let B := ZFSet.sep (Supported M N) (laverP M)
  have hb : B ∈ M := TransitiveModel.sep_mem_of_definable (definable_supported hn) laverP_mem
  have htB : T ∈ B := ZFSet.mem_sep.mpr ⟨mem_laverP.mpr hT, Supported.of_mem ht⟩
  let R (j U V : ZFSet.{u}) := (j ∈ ZFSet.omega ∧ LaverLeAt M j V U) ∧
    ∃ E ∈ A, ZFSet.pair j E ∈ g ∧ IsPredenseBelow Q E V
  have hm := TransitiveModel.trans (M := M)
  have hd : Definable3 M R :=
    ((definable3_laverLevel (M := M)).reindex (fun | 0 => 0 | 1 => 2 | _ => 1)).and
      (DefinablePred.bex_const hm ha
        ((Delta0Pred.pair_mem_const hm TransitiveModel.nonempty hg 1 0).toDefinable.and
          ((definable2_predense Q).reindex (fun | 0 => 0 | _ => 3))))
  obtain ⟨f, hf, hF, hstart, hstep⟩ := exists_sequence_of_definable hb htB hd
    (fun j hj U hu ↦ by
      obtain ⟨hu', hu''⟩ := ZFSet.mem_sep.mp hu
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hj
      have he := apply_mem_codomain hfunc hj
      obtain ⟨V, hv, hs⟩ := refine_level (mem_laverP.mp hu') n hN
        (ready_mem hn (hm ha he)) hu'' (hgood _ he)
      exact ⟨V, ZFSet.mem_sep.mpr ⟨hv.le.mem_left, hs.mono ZFSet.sep_subset⟩, ⟨hj, hv⟩,
        _, he, pair_apply_mem (isFunction_of_isFunc hfunc) ((dom_eq_of_isFunc hfunc).symm ▸ hj),
        hs.predense fun _ hw ↦ (ZFSet.mem_sep.mp hw).2⟩)
  have hF' : ZFSet.IsFunc ZFSet.omega (laverP M) f := by
    refine ⟨fun p hp ↦ ?_, hF.2⟩
    obtain ⟨j, hj, U, hu, rfl⟩ := ZFSet.mem_prod.mp (hF.1 hp)
    exact ZFSet.pair_mem_prod.mpr ⟨hj, (ZFSet.mem_sep.mp hu).1⟩
  obtain ⟨S, -, hs⟩ := laver_fusion hf hF' (fun j hj ↦ (hstep j hj).1.2)
  refine ⟨S, hstart ▸ (hs ∅ ZFSet.omega_zero).le, fun E he ↦ ?_⟩
  obtain ⟨j, hj, hjE⟩ := hsur E he
  obtain ⟨E', _, hjE', hh⟩ := (hstep j hj).2
  have heq : E = E' := (apply_eq_of_mem (isFunction_of_isFunc hfunc) hjE).symm.trans
    (apply_eq_of_mem (isFunction_of_isFunc hfunc) hjE')
  subst E'
  exact fun V hv ↦ hh V (hv.trans (hs _ (ZFSet.omega_succ hj)).le)

end LaverHitting

end TopologyByExample.Forcing
