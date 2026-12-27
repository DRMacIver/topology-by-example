/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.Interpret
public import TopologyByExample.Forcing.Capture.Localize.Transport.Separate

/-!
# Naming an uncountable sequence of tests

First name the graph of the membership relation in the sequence. Its
rows give names for the individual members, uniformly in the index.
They need only be Borel in the specified extension at this point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTransport

open TransitiveModel CaptureVertices CaptureTraces
open CaptureStart CaptureEvents

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {G H : Set ZFSet.{u}}
  {X m n A B C T E F Y I J K L f g α β a p q r s t u : ZFSet.{u}} {D : ZFSet.{u} → ZFSet.{u} → Prop}

/-- One row of a two-parameter event. -/
def row (P : ForcingPoset V) (T J α : ZFSet.{u}) :=
  ZFSet.pairSep (fun p t ↦ At J p (ZFSet.pair α t)) P.P T

/-- Rows belong to the model. -/
theorem row_mem (P : ForcingPoset V) (ht : T ∈ V) (hj : J ∈ V) :
    ∀ α ∈ V, row P T J α ∈ V := by
  intro α hα
  exact pairSep_mem (by zfdef [def_at]) P.P_mem ht

/-- Rows are uniformly definable. -/
theorem def_row (P : ForcingPoset V) (ht : T ∈ V) (hj : J ∈ V) :
    Definable2 V fun Y α ↦ Y = row P T J α := by
  refine definable_op₁ _ (row_mem P ht hj) ?_
  have hp := P.P_mem
  have hd : Definable2 V fun y α ↦ ∃ p ∈ P.P, ∃ t ∈ T,
      y = ZFSet.pair p t ∧ At J p (ZFSet.pair α t) := by zfdef [def_at]
  exact hd.of_iff fun _ _ ↦ ZFSet.mem_pairSep.symm

/-- A row of a coded event is a coded event. -/
theorem row_code {P : ForcingPoset V} (ht : T ∈ V) (hj : Code P (ZFSet.prod I T) J)
    (hα : α ∈ V) : Code P T (row P T J α) := by
  have hv := hj.mem
  exact Code.of_pred ht (by zfdef [def_at]) fun _ _ _ _ h _ _ hh ↦ hj.down h hh

/-- A witness to a row is a witness at the corresponding pair. -/
theorem at_row {P : ForcingPoset V} (hj : Code P (ZFSet.prod I T) J) :
    At (row P T J α) p t ↔ At J p (ZFSet.pair α t) :=
  ⟨fun ha ↦ (pair_mem_pairSep.mp ha).2.2, fun ha ↦
    pair_mem_pairSep.mpr ⟨(hj.parts ha).1,
      (ZFSet.pair_mem_prod.mp (hj.parts ha).2).2, ha⟩⟩

/-- Interpretation of a row. -/
theorem happens_row {P : ForcingPoset V} (hj : Code P (ZFSet.prod I T) J) :
    Happens (row P T J α) G t ↔ Happens J G (ZFSet.pair α t) :=
  exists_congr fun _ ↦ and_congr_right fun _ ↦ at_row hj

/-- Read an arbitrary sequence of subsets of a ground set by the rows of a single event. -/
theorem read_rows (hH : IsGeneric P H) (hi : I ∈ M.carrier) (ht : T ∈ M.carrier)
    (hf : f ∈ (M.extend P hH).carrier) (hs : ∀ α ∈ I, apply f α ⊆ T) :
    ∃ J, Code P (ZFSet.prod I T) J ∧ ∀ α ∈ I, eval T (row P T J α) H = apply f α := by
  have hmw : M.carrier ⊆ (M.extend _ hH).carrier := subset_genericExtension _ hH.one_mem
  have hd : Definable2 (M.extend _ hH).carrier fun α t ↦ t ∈ apply f α := by
    zfdef [def_app, app_mem]
  obtain ⟨J, hj, he⟩ := read hH (prod_mem hi ht)
    (pairSep_mem hd (hmw hi) (hmw ht)) Filling.pairSep_subset
  refine ⟨_, hj, fun α hα ↦ ZFSet.ext fun t ↦ ?_⟩
  rw [(row_code ht hj (trans hi hα)).eval_iff, happens_row hj, ← hj.eval_iff, he,
    pair_mem_pairSep]
  exact ⟨fun hh ↦ hh.2.2, fun hh ↦ ⟨hα, hs _ hα hh, hh⟩⟩

/-- A disjoint sequence in an extension can be read on the ground-model index set. -/
theorem Separated.read (hc : HasCCC M.carrier P) (hx : X ∈ M.carrier)
    (hm : m ∈ ZFSet.omega) (hH : IsGeneric P H) (h : Separated (M.extend _ hH).carrier X m f) :
    ∃ J, Code P (ZFSet.prod (aleph1In M.carrier) (tuples M.carrier X m)) J ∧
      ∀ α ∈ aleph1In M.carrier, eval (tuples M.carrier X m)
        (row P (tuples M.carrier X m) J α) H = apply f α := by
  have hs : M.carrier ⊆ (M.extend _ hH).carrier := subset_genericExtension _ hH.one_mem
  refine read_rows hH aleph1In_mem (tuples_mem _ hx _ (trans omega_mem hm)) h.mem fun α hα ↦ ?_
  rw [← ccc_aleph1In_eq M P hc hH] at hα
  rw [← tuples_ext hs hx hm]
  exact borel_sub (hs hx) (trans omega_mem hm) (h.test _ hα)

end TopologyByExample.Forcing.CaptureTransport
