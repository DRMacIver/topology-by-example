/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DowCompacta.Projection
public import TopologyByExample.Forcing.DowCompacta.Courses
public import TopologyByExample.Forcing.DowCompacta.ColourCCC
import TopologyByExample.Forcing.Model.Elements

/-!
# The two stage orders on a fixed set of labels

Neither the ground enumeration nor the set of labels changes in the
intermediate extension. Once the earlier rows satisfy the induction
hypotheses, the relation on these labels is a ccc preorder.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.DowCompacta

open TransitiveModel

/-- The stage relation is a presentation of the given poset. -/
def Copy {V : Set ZFSet.{u}} [TransitiveModel V] (Q : ForcingPoset V) (W e R : ZFSet.{u}) : Prop :=
  Presents Q.P Q.le Q.one W e R

variable {V : Set ZFSet.{u}} [TransitiveModel V] {d H D W e R : ZFSet.{u}}

/-- A fixed assignment of labels for this stage. -/
structure Labels (V : Set ZFSet.{u}) [TransitiveModel V] (d W e : ZFSet.{u}) : Prop where
  width : W ∈ V
  mem : e ∈ V
  lists : Lists W (codes V d) e

theorem Labels.mono {U : Set ZFSet.{u}} [TransitiveModel U] (h : Labels V d W e)
    (hu : V ⊆ U) (hd : d ∈ V) : Labels U d W e :=
  ⟨hu h.width, hu h.mem, by rw [codes_eq hu hd]; exact h.lists⟩

theorem block_top (hd : d ∈ V) (hH : H ∈ V) (hD : D ∈ V) :
    ∅ ∈ (blockOrder hd hH hD).P → (blockOrder hd hH hD).one = ∅ := by
  intro hp
  obtain ⟨x, -, y, -, he⟩ := ZFSet.mem_prod.mp hp
  exact (pair_ne_empty x y he.symm).elim

theorem probe_ne (hd : d ∈ V) (hH : H ∈ V) (hD : D ∈ V) (t : ZFSet.{u}) :
    probe t ≠ (blockOrder hd hH hD).one := by
  intro he
  have h : ({ZFSet.pair ∅ t} : ZFSet.{u}) = ∅ :=
    (ZFSet.pair_inj.mp (show ZFSet.pair ∅ {ZFSet.pair ∅ t} = ZFSet.pair ∅ ∅ from he)).2
  exact ZFSet.notMem_empty _ (h ▸ ZFSet.mem_singleton.mpr rfl)

variable {hd : d ∈ V} {hH : H ∈ V} {hD : D ∈ V}

theorem Copy.colour_bounded (h : Copy (colourOrder hd hH) W e R) (he : Labels V d W e)
    (hw : W = aleph1In V) (hs : Sound V d H) : BoundedPreorder V W R := by
  obtain ⟨f, hf⟩ := exists_decoding (colourOrder hd hH) he.width he.mem
  exact hf.bounded hw he.lists (colour_codes hd hH) (fun _ ↦ rfl) h
    (colour_ccc hd hH hs.rows hs.tight)

theorem Copy.block_bounded (h : Copy (blockOrder hd hH hD) W e R) (he : Labels V d W e)
    (hw : W = aleph1In V) (o : ZFSet.IsOrdinal d) (hs : Sound V d H)
    (hd' : D ⊆ d) (hc : IsCountableIn V D) : BoundedPreorder V W R := by
  obtain ⟨f, hf⟩ := exists_decoding (blockOrder hd hH hD) he.width he.mem
  exact hf.bounded hw he.lists (block_codes hd hH hD hd') (block_top hd hH hD) h
    (isSigmaCentredIn_implies_hasCCC _ (block_centred hd hH hD o hs.rows hd' hc))

end TopologyByExample.Forcing.DowCompacta
