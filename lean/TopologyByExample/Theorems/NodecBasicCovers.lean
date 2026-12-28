/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BasicSetCovers
public import TopologyByExample.Theorems.NodecDensePart
import TopologyByExample.Theorems.NetworkValues
import all TopologyByExample.Theorems.SparsePiBases

/-!
# Locally finite covers of nodec spaces

The hyperconnected members of a π-base suffice to cover the hyperconnected
part by their closures. The remaining points form a closed discrete set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.HasSigmaLocallyCountableBase

open NodecSpace

variable {X : Type*} [TopologicalSpace X]

/-- In a hyperconnected open set any neighbourhood meets every basic set
that meets the open set. -/
private theorem countable_hits_closure {B : ℕ → Set (Set X)}
    (hb : IsTopologicalBasis (⋃ n, B n))
    (hc : ∀ j x, ∃ V ∈ 𝓝 x, (hits (B j) V).Countable)
    {U : Set X} (hi : IsPreirreducible U) (hn : U.Nonempty) :
    (hits (⋃ n, B n) (closure U)).Countable := by
  obtain ⟨x, hx⟩ := hn
  choose V hv hV using fun j ↦ hc j x
  refine (countable_iUnion hV).mono ?_
  rintro W ⟨hw, y, hy, hy'⟩
  have ho := hb.isOpen hw
  obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp hy' W ho hy
  obtain ⟨j, hj⟩ := mem_iUnion.mp hw
  obtain ⟨t, -, ht, ht'⟩ := hi W (interior (V j)) ho isOpen_interior ⟨z, hz', hz⟩
    ⟨x, hx, mem_interior_iff_mem_nhds.mpr (hv j)⟩
  exact mem_iUnion.mpr ⟨j, hj, t, ht, interior_subset ht'⟩

/-- The hyperconnected members of the π-base give a cover of the hyperconnected
part after taking closures. One extra layer handles its complement. -/
theorem cover_of_nodec (h : HasSigmaLocallyCountableBase X)
    (hn : NodecSpace X) : HasCover X := by
  have := h.pointCountable.firstCountable
  obtain ⟨P, hp, hl⟩ := h.piBase_of_nodec hn
  obtain ⟨B, hb, hc⟩ := h
  let E := (hyperconnectedPart X)ᶜ
  have ho : IsOpen (hyperconnectedPart X) := open_part
  have hd : IsDiscrete E := iff_discrete.mp hn _
    (isClosed_compl_and_isNowhereDense_compl.mpr ⟨ho, hn.dense_part⟩).2
  let A (i : ℕ) := {p : P i // IsPreirreducible p.val}
  let F (i : ℕ) (p : A i) := closure p.val.val
  let D : ℕ → Set (Set X) := fun n ↦ Nat.casesOn n (range fun e : E ↦ ({e.val} : Set X))
    (fun i ↦ range (F i))
  refine ⟨B, D, hb, hc, ?_, ?_, ?_⟩
  · intro x
    by_cases he : x ∈ hyperconnectedPart X
    · obtain ⟨V, hv, hx, hi⟩ := he
      obtain ⟨U, hu, hs⟩ := hp.2 V hv ⟨x, hx⟩
      obtain ⟨huo, z, hz⟩ := hp.1 U hu
      obtain ⟨i, hp'⟩ := mem_iUnion.mp hu
      let p : A i := ⟨⟨U, hp'⟩, hi.open_subset huo hs⟩
      refine ⟨i+1, F i p, mem_range_self _, mem_closure_iff.mpr ?_⟩
      intro W hw hxw
      obtain ⟨t, -, ht, ht'⟩ := hi W U hw huo ⟨x, hx, hxw⟩ ⟨z, hs hz, hz⟩
      exact ⟨t, ht, ht'⟩
    exact ⟨0, {x}, ⟨⟨x, he⟩, rfl⟩, rfl⟩
  · rintro (_ | i)
    · exact (locallyFinite_closed_discrete ho.isClosed_compl hd).on_range
    have hf : LocallyFinite (F i) :=
      (hl i).closure.comp_injective (show Function.Injective (Subtype.val : A i → P i)
        from Subtype.val_injective)
    exact hf.on_range
  rintro (_ | i)
  · rintro _ ⟨e, rfl⟩
    change (hits (⋃ n, B n) {e.val}).Countable
    refine (countable_hits_closure hb hc isPreirreducible_singleton
      (singleton_nonempty e.val)).mono ?_
    exact fun _ hu ↦ ⟨hu.1, hu.2.mono (inter_subset_inter_right _ subset_closure)⟩
  rintro _ ⟨p, rfl⟩
  exact countable_hits_closure hb hc p.property
    (hp.1 _ (mem_iUnion.mpr ⟨i, p.val.property⟩)).2

/-- A σ-locally countable basis gives a σ-disjoint basis in a nodec space. -/
theorem disjoint_of_nodec (h : HasSigmaLocallyCountableBase X)
    (hn : NodecSpace X) : HasSigmaDisjointBase X :=
  (h.cover_of_nodec hn).disjoint

/-- The same assumptions give a σ-locally finite network. -/
theorem network_of_nodec (h : HasSigmaLocallyCountableBase X)
    (hn : NodecSpace X) : SigmaLocallyFiniteNetwork X :=
  (h.cover_of_nodec hn).network

end TopologyByExample.HasSigmaLocallyCountableBase
