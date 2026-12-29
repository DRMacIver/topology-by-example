/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Limit.Separation
public import TopologyByExample.Forcing.LabelCovers.Lift
import TopologyByExample.Forcing.MixedIteration.Basic

/-!
# Many active prefixes at an earlier stage

After the supports have been separated, choose a generic filter at the
earlier stage that contains the restrictions of unboundedly many of the
conditions. The corresponding indices form a set in the intermediate model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LabelCovers.Limit

open TransitiveModel

variable {M : CTM.{u}} {T : Book M} {α β J p : ZFSet.{u}}

/-- The earlier generic filter contains the prefixes at all indices in `L`. -/
structure Active (T : Book M) (hβ : T.Index β) (p I L : ZFSet.{u})
    (K : Set ZFSet.{u}) (hK : IsGeneric (T.poset hβ) K) : Prop where
  /-- The active set is available in the intermediate model. -/
  mem : L ∈ (M.extend _ hK).carrier
  /-- The selection comes from the original list. -/
  sub : L ⊆ I
  /-- The active set is unbounded. -/
  cofinal : IsCofinalAleph1In (M.extend _ hK).carrier L
  /-- The corresponding restrictions are in the generic filter. -/
  loaded : ∀ i ∈ L, restrict (apply p i) β ∈ K

theorem choose_prefixes (hα : T.Index α) (hβ : T.Index β) (hs : β ⊆ α)
    (hJ : J ∈ M.carrier) (hj : J ⊆ aleph1In M.carrier) (hu : IsCofinalAleph1In M.carrier J)
    (hp : p ∈ M.carrier) (hf : ∀ j ∈ J, apply p j ∈ (T.poset hα).P) :
    ∃ K, ∃ hK : IsGeneric (T.poset hβ) K, ∃ L, Active T hβ p J L K hK := by
  have hc := T.hasCCC hβ
  have hb := T.index_mem hβ
  obtain ⟨g, hg, hgf, he⟩ := exists_selector_of_definable hJ (T.poset hβ).P_mem
    (P := fun i q ↦ q = restrict (apply p i) β) (by zfdef)
    fun i hi ↦ ⟨_, Book.restrict_mem_domain hα hβ hs (hf i hi), rfl⟩
  obtain ⟨K, hK, hh⟩ := Filling.exists_generic_unbounded M (T.poset hβ) hc hg (by
    intro γ hγ
    obtain ⟨i, hi, hgi⟩ := hu γ hγ
    exact ⟨i, hj hi, _, apply_mem_codomain hgf hi, hgi, pair_apply_mem_of_isFunc hgf hi⟩)
  let L := ZFSet.sep (fun i ↦ apply g i ∈ genericSet (T.poset hβ) K) J
  have hm : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hgm := hm hg
  have hkm : genericSet (T.poset hβ) K ∈ (M.extend _ hK).carrier :=
    genericSet_mem_genericExtension _ hK.toIsFilter
  refine ⟨K, hK, L, sep_mem_of_definable (by zfdef) (hm hJ), ZFSet.sep_subset, ?_, ?_⟩
  · intro γ hγ
    rw [ccc_aleph1In_eq M _ hc hK] at hγ
    obtain ⟨i, _, q, hq, hgi, hi⟩ := hh γ hγ
    obtain ⟨hij, _⟩ := ZFSet.pair_mem_prod.mp (hgf.1 hi)
    have he' := apply_eq_of_mem (isFunction_of_isFunc hgf) hi
    exact ⟨i, ZFSet.mem_sep.mpr ⟨hij, (mem_genericSet hK.subset).mpr (he'.symm ▸ hq)⟩, hgi⟩
  intro i hi
  obtain ⟨hij, hk⟩ := ZFSet.mem_sep.mp hi
  rw [← he i hij]
  exact (mem_genericSet hK.subset).mp hk

theorem active_selection (hα : T.Index α) (h0 : α ≠ ∅) (hl : ∀ γ ∈ α, insert γ γ ∈ α)
    (hJ : J ∈ M.carrier) (hj : J ⊆ aleph1In M.carrier) (hu : IsCofinalAleph1In M.carrier J)
    (hp : p ∈ M.carrier) (hf : ZFSet.IsFunc J (T.poset hα).P p) :
    ∃ I ∈ M.carrier, I ⊆ J ∧ ∃ β ∈ α, Separate I p β ∧
      ∃ hβ : T.Index β, ∃ K, ∃ hK : IsGeneric (T.poset hβ) K, ∃ L, Active T hβ p I L K hK := by
  obtain ⟨I, hi, hij, hco, β, hb, hd⟩ := separate_supports hα h0 hl hJ hj hu hp hf
  have hs := T.subset_of_mem hα hb
  have hβ := T.index_of_mem hα hb
  exact ⟨I, hi, hij, β, hb, hd, hβ, choose_prefixes hα hβ hs hi (fun _ h ↦ hj (hij h))
    hco hp (fun _ h ↦ apply_mem_codomain hf (hij h))⟩

end TopologyByExample.Forcing.LabelCovers.Limit
