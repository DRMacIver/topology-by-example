/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RowBounds.Commute
public import TopologyByExample.Forcing.Cohen.Covering
public import TopologyByExample.Forcing.Cohen.Luzin
import TopologyByExample.Forcing.Cohen.Size
import TopologyByExample.Forcing.Extension.ProductComm
import TopologyByExample.Forcing.Constructible.Consequences

/-!
# The category cardinals and the row bounds

Add Cohen reals after forcing the bounds. The product argument
keeps the bounds valid against all new test functions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

noncomputable section

universe u

namespace TopologyByExample.Forcing.RowBounds

open TransitiveModel

private theorem cohen_eq (N : CTM.{u}) (S : System N.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric S.poset G) :
    let V := (N.extend S.poset hG).carrier
    cohenPoset V (aleph2In V) aleph2In_mem =
      (cohenPoset N.carrier (aleph2In N.carrier) aleph2In_mem).after hG := by
  intro V
  have h : N.carrier ⊆ V := subset_genericExtension S.poset hG.one_mem
  have he : aleph2In V = aleph2In N.carrier := ccc_aleph2In_eq N S.poset S.ccc hG
  have h' : ∀ a ∈ V, ∀ b ∈ V, a = b →
      ∀ ha hb, cohenPoset V a ha = cohenPoset V b hb := by
    rintro a _ b _ rfl _ _
    rfl
  exact (h' _ aleph2In_mem _ (h aleph2In_mem) he _ _).trans
    (cohenPoset_eq_of_subset h aleph2In_mem)

/-- The same extension witnesses the list bounds, the continuum
bound and the two category cardinals. -/
theorem model_with_category : ∃ K : CTM.{u}, PrincipleIn K.carrier ∧
    HasInjectionIn K.carrier (powersetIn K.carrier ZFSet.omega) (aleph2In K.carrier) ∧
    MeagreUniformityEqAleph1In K.carrier ∧ ¬ MeagreCoveringEqAleph1In K.carrier := by
  obtain ⟨N, hch⟩ := exists_ctm_ch_constructible.{u}
  obtain ⟨b, hb, hb', e, he, he', hex⟩ := exists_lists N hch
  let S : System N.carrier := ⟨e, he⟩
  obtain ⟨G, hG, -⟩ := exists_generic N S.poset S.poset.one_mem_P
  let L := N.extend S.poset hG
  have hκ := aleph2In_mem (M := L.carrier)
  let Q := cohenPoset N.carrier (aleph2In N.carrier) aleph2In_mem
  let R := cohenPoset L.carrier (aleph2In L.carrier) hκ
  obtain ⟨H, hH, -⟩ := exists_generic L R R.one_mem_P
  have hc := continuum_le_aleph2_of_ccc hch S.ccc S.size hG
  have hs := hasInjectionIn_cohenPoset_card hκ isCardinalIn_aleph2In omega_sub
  have h1 : aleph1In L.carrier ⊆ aleph2In L.carrier :=
    isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In
  exact ⟨L.extend R hH, S.commute N hb hb' he' hex.covers hex.robust Q
    (cohenPoset_hasCCC aleph2In_mem) hG R (cohen_eq N S hG) hH,
    ccc_preserves_continuum_le_aleph2 (cohenPoset_hasCCC hκ) hs hH hc,
    cohenPoset_meagreUniformityEqAleph1In L hκ h1 hH,
    cohenPoset_not_meagreCoveringEqAleph1In L hκ not_hasInjectionIn_aleph2In_aleph1In hH⟩

end TopologyByExample.Forcing.RowBounds

end
