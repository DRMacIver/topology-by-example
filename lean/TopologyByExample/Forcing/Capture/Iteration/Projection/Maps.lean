/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Projection.Regular
public import TopologyByExample.Forcing.Capture.Frame.Start.Fixed

/-!
# Absolute substitutions and thin sets on finite powers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureProjection

open TransitiveModel

open CaptureEvents CaptureStart CaptureTraces
open CaptureVertices (def_app app_mem graph countable_range)

variable {M N : CTM.{u}} {G H J : Set ZFSet.{u}}
  {X T A B D E F L Y Z S p q r x y z t u w a b c i j k n m s f g ξ η l v α β δ d e U : ZFSet.{u}}

open CaptureRank CaptureVertices

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]

/-- Substitutions involving only variables and constants are old. -/
theorem old_map (h : V ⊆ W) (hx : X ∈ V) (hm : m ∈ ZFSet.omega) (hn : n ∈ ZFSet.omega)
    (hf : Map W X m n f) : Map V X m n f := by
  have hm' := (tuples_eq (h hx) hm).trans (tuples_eq hx hm).symm
  have hn' := (tuples_eq (h hx) hn).trans (tuples_eq hx hn).symm
  have hff := hf.func
  have hco := hf.coord
  rw [hm', hn'] at hff
  rw [hn'] at hco
  refine ⟨?_, hff, hco⟩
  have sym (i) (hi : i ∈ m) : ∃ a ∈ symbols n X, ∀ t ∈ tuples V X n,
      CaptureTraces.Reads V a t (apply (apply f t) i) := by
    rcases hco i hi with ⟨j, hj, h⟩ | ⟨x, hx, h⟩
    · exact ⟨_, slot_mem hj, fun _ ht ↦ (reads_slot (trans (trans omega_mem hn) hj)).mpr
        (h _ ht)⟩
    exact ⟨_, literal_mem hx, fun _ ht ↦ reads_literal.mpr (h _ ht)⟩
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
  choose g hg he using fun i : Fin k ↦ sym _ (index_mem i)
  obtain ⟨g', hg', ha⟩ := acts_exists hx hm hn hx (fun _ h ↦ h)
    (ZFSet.mem_funs.mpr (tuple_func hg))
  have eq : g' = f := by
    refine func_ext ha.1 hff fun t ht ↦ ha.eq hx hm ht (apply_mem_codomain hff ht) ?_
    intro i hi
    obtain ⟨i, rfl⟩ := index_cases hi
    rw [tuple_apply]
    exact he i t ht
  exact eq ▸ hg'

/-- Thin sets of old tuples stay thin in the larger model. -/
theorem thin_up (h : FixedCounts V W) (hx : X ∈ V) (hm : m ∈ ZFSet.omega)
    {P : ZFSet.{u} → Prop} (hp : CaptureRank.Thin V X m P) :
    CaptureRank.Thin W X m P := by
  obtain ⟨D, hd, hs, hc, ha⟩ := hp
  refine ⟨_, h.sub hd, hs, h.up hc, ?_⟩
  rw [tuples_eq (h.sub hx) hm, ← tuples_eq hx hm]
  exact ha

/-- In the absence of new countable subsets, witnesses for thinness are old. -/
theorem thin_down (h : FixedCounts V W) (hx : X ∈ V) (hm : m ∈ ZFSet.omega)
    {P : ZFSet.{u} → Prop} (hp : CaptureRank.Thin W X m P) :
    CaptureRank.Thin V X m P := by
  obtain ⟨D, hd, hs, hc, ha⟩ := hp
  have hv := h.old _ hx _ hd hs hc
  refine ⟨_, hv, hs, h.down hv hc, ?_⟩
  rw [tuples_eq hx hm, ← tuples_eq (h.sub hx) hm]
  exact ha

end TopologyByExample.Forcing.CaptureProjection
