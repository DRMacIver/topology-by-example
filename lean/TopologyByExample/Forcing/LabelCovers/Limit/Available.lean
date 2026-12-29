/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Limit.Prefixes
import TopologyByExample.Forcing.LabelCovers.Definable

/-!
# Matches still available below a fixed prefix

Many matches in the intermediate extension give a single prefix whose
strengthenings can all meet the required tests. The predicate is expressed
using the whole ground list after thinning, so genericity applies to it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LabelCovers.Limit

open TransitiveModel

variable {M : CTM.{u}} {T : Book M} {β I L p H n f : ZFSet.{u}}
  {hβ : T.Index β} {K : Set ZFSet.{u}} {hK : IsGeneric (T.poset hβ) K}
  {S : ZFSet.{u} → ZFSet.{u} → Prop}

/-- Every finite high test admits a matching index outside any given finite
exception set, with prefix compatible with the specified condition. -/
def Available (T : Book M) (hβ : T.Index β) (S : ZFSet.{u} → ZFSet.{u} → Prop)
    (I p H n f i ξ q : ZFSet.{u}) : Prop :=
  ∀ D ∈ finSubsetsIn M.carrier (aleph1In M.carrier), (∀ d ∈ D, d ∉ ξ) →
    ∀ F ∈ finSubsetsIn M.carrier (aleph1In M.carrier),
      ∃ j ∈ I, j ∈ ξ ∧ S i j ∧ j ∉ F ∧ Agree H n D (apply f i) (apply f j) ∧
        (T.poset hβ).Compat q (restrict (apply p j) β)

theorem def_available (hβ : T.Index β) (hS : Definable2 M.carrier S) (hI : I ∈ M.carrier)
    (hp : p ∈ M.carrier) (hH : H ∈ M.carrier) (hn : n ∈ ZFSet.omega) (hf : f ∈ M.carrier)
    {i ξ : ZFSet.{u}} (hi : i ∈ I) (hξ : ξ ∈ aleph1In M.carrier) :
    Definable1 M.carrier (Available T hβ S I p H n f i ξ) := by
  have ha := def_agree hH (trans omega_mem hn)
  have hc := def_compat (T.poset hβ)
  have hm := T.index_mem hβ
  have him := trans hI hi
  have hxm := trans aleph1In_mem hξ
  have hfin := finSubsetsIn_mem (M := M.carrier) aleph1In_mem
  unfold Available
  zfdef [ha, hc, hS]

theorem Active.available (h : Active T hβ p I L K hK)
    (hS : Definable2 M.carrier S) (hI : I ∈ M.carrier)
    (hp : p ∈ M.carrier) (hH : H ∈ M.carrier) (hn : n ∈ ZFSet.omega) (hf : f ∈ M.carrier)
    (hs : Many (M.extend _ hK).carrier S H n L f) :
    ∃ i ∈ I, ∃ ξ ∈ aleph1In M.carrier, ∃ q ∈ (T.poset hβ).P,
      (T.poset hβ).Le q (restrict (apply p i) β) ∧
      ∀ t ∈ (T.poset hβ).P, (T.poset hβ).Le t q → Available T hβ S I p H n f i ξ t := by
  have he := ccc_aleph1In_eq M _ (T.hasCCC hβ) hK
  have hm : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  unfold Many at hs
  rw [he, finSubsetsIn_eq_of_subset hm aleph1In_mem] at hs
  obtain ⟨i, hi, ξ, hξ, hh⟩ := hs
  have hd := def_available hβ hS hI hp hH hn hf (h.sub hi) hξ
  obtain ⟨q, hq, hqi, hu⟩ := hK.exists_decides (h.loaded i hi)
    (Q := fun q ↦ ¬ Available T hβ S I p H n f i ξ q) hd.not
  refine ⟨i, h.sub hi, ξ, hξ, q, hK.subset hq, hqi, fun t ht htq ↦ ?_⟩
  rcases hu with hbad | hgood
  · refine (hbad fun D hd hs F hF ↦ ?_).elim
    obtain ⟨j, hj, hjξ, hs', hn, ha⟩ := hh D hd hs F hF
    exact ⟨j, h.sub hj, hjξ, hs', hn, ha, hK.toIsFilter.compat hq (h.loaded j hj)⟩
  exact not_not.mp (hgood t ht htq)

end TopologyByExample.Forcing.LabelCovers.Limit
