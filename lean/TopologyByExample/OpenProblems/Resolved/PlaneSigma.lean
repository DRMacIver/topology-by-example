/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import all TopologyByExample.OpenProblems.Resolved.PlaneSquares
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.Paracompactness

/-!
# Hereditary σ-metacompactness of a function space square

In the example for TBE-OP-3905 every σ-metacompact open subspace of
the square is Lindelöf. This also answers TBE-OP-4663 under CH.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.PlaneSquares

open TkachukCpOpenProblems

variable {c : OmegaOne → OmegaOne → ℕ} {X : Type} [TopologicalSpace X]

private theorem countable_layer (h : Matches c) {S : Set (E c × E c)} (hs : IsOpen S)
    (V : Set (Set S)) (ho : ∀ v ∈ V, IsOpen v) (hf : ∀ x, {v ∈ V | x ∈ v}.Finite) :
    V.Countable := by
  classical
  let W := V \ {∅}
  suffices W.Countable from (this.insert ∅).mono fun v hv =>
    (eq_or_ne v ∅).imp_right fun hn => ⟨hv, hn⟩
  by_contra hn
  open Cardinal in
    have hw : #OmegaOne ≤ #W := by
      have hk : #OmegaOne = ℵ₁ := by rw [OmegaOne, mk_toType, Ordinal.card_omega]
      rw [hk, aleph_one_le_iff, aleph0_lt_mk_iff]
      exact not_countable_iff.mp (mt countable_coe_iff.mp hn)
  obtain ⟨e⟩ : Nonempty (OmegaOne ↪ W) := hw
  obtain ⟨p, hp⟩ := rectangles h (fun i => Subtype.val '' (e i).val)
    (fun i => hs.isOpenMap_subtypeVal _ (ho _ (e i).property.1))
    (fun i => (ne_empty_iff_nonempty.mp (e i).property.2).image _)
  obtain ⟨_, ⟨t, _, rfl⟩⟩ := hp.nonempty
  exact hp (((hf t).preimage (Subtype.val_injective.comp e.injective).injOn).subset
    fun i hi => by
      obtain ⟨u, hu, he⟩ := hi
      exact ⟨(e i).property.1, Subtype.val_injective he ▸ hu⟩)

private theorem lindelof_open (h : Matches c) {S : Set (E c × E c)} (hs : IsOpen S)
    (hm : IsSigmaMetacompact S) : IsLindelof S := by
  apply isLindelof_iff_lindelofSpace.mpr
  refine ⟨isLindelof_of_countable_subcover fun U ho hu => ?_⟩
  obtain ⟨V, hv, he⟩ := hm (range U) (by rintro _ ⟨i, rfl⟩; exact ho i)
    (by rw [sUnion_range]; exact eq_univ_of_univ_subset hu)
  have hc : (⋃ n, V n).Countable := countable_iUnion fun n =>
    countable_layer h hs _ (fun v h => ((hv n).1 v h).1) (hv n).2
  have sub (v : ⋃ n, V n) : ∃ i, v.val ⊆ U i := by
    obtain ⟨n, hn⟩ := mem_iUnion.mp v.property
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := ((hv n).1 _ hn).2
    exact ⟨i, hi⟩
  choose i hi using sub
  have : Countable (⋃ n, V n) := hc.to_subtype
  refine ⟨range i, countable_range i, fun x hx => ?_⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp (he.symm ▸ hx : x ∈ ⋃ n, ⋃₀ V n)
  obtain ⟨v, hv, h⟩ := mem_sUnion.mp hn
  let t : ⋃ n, V n := ⟨v, mem_iUnion.mpr ⟨n, hv⟩⟩
  exact mem_iUnion₂.mpr ⟨i t, mem_range_self _, hi t h⟩

private theorem sigma_of_meta [MetacompactSpace X] : IsSigmaMetacompact X := by
  intro U ho hu
  obtain ⟨V, hv, he, hf, hr⟩ := MetacompactSpace.pointFinite_refinement U ho hu
  refine ⟨fun _ => V, fun _ => ⟨fun v h => ⟨hv v h, hr v h⟩, fun x => ?_⟩, ?_⟩
  · exact ((hf x).image Subtype.val).subset fun v h => ⟨⟨v, h.1⟩, h.2, rfl⟩
  · simpa only [iUnion_const] using he

/-- TBE-OP-4663 has a negative answer under CH. -/
public theorem op4663 (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CpHereditarilySigmaMetacompactSquareHereditarilySigmaMetacompact := by
  obtain ⟨c, hc⟩ := matches_of_ch hCH
  have : RegularSpace (E c) := by unfold E CpSpace; infer_instance
  have : HereditarilyLindelofSpace (E c) := hl hc
  intro h
  have hs := h (PlaneSpace.carrier c) inferInstance fun S => by
    have : LindelofSpace S := isLindelof_iff_lindelofSpace.mp
      (HereditarilyLindelofSpace.isLindelof S)
    have : ParacompactSpace S := paracompactSpace_of_regularSpace_of_lindelofSpace
    exact sigma_of_meta
  have : HereditarilyLindelofSpace (E c × E c) :=
    .of_forall_isOpen fun S ho => lindelof_open hc ho (hs S)
  refine bad_square hc fun S => ?_
  have : LindelofSpace S := isLindelof_iff_lindelofSpace.mp
    (HereditarilyLindelofSpace.isLindelof S)
  have : ParacompactSpace S := paracompactSpace_of_regularSpace_of_lindelofSpace
  infer_instance

end TopologyByExample.OpenProblems.Resolved.PlaneSquares
