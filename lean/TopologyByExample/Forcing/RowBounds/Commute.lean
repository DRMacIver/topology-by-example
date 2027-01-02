/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RowBounds.Certificate
public import TopologyByExample.Forcing.RowBounds.Absolute
public import TopologyByExample.Forcing.RowBounds.RobustExtension
public import TopologyByExample.Forcing.Boolean.Product.Extension

/-!
# The row bounds in a product with a ccc order

Forcing first with the other order preserves the two list properties.
Exchange the two factors and apply the row argument last.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

noncomputable section

universe u

namespace TopologyByExample.Forcing.RowBounds

open TransitiveModel

/-- The list principle also holds after a further generic for a
ground-model ccc order. The second order is the old order itself. -/
theorem System.commute (N : CTM.{u}) (S : System N.carrier) {b : ZFSet.{u}}
    (hb : b ∈ funsIn N.carrier ZFSet.omega (aleph2In N.carrier))
    (hb' : ∀ j ∈ ZFSet.omega, apply b j = j)
    (he : Earlier (aleph2In N.carrier) b S.e)
    (hcov : CoversIn N.carrier (aleph2In N.carrier) S.e) (hcl : Robust N.carrier S.e)
    (Q : ForcingPoset N.carrier) (hc : HasCCC N.carrier Q)
    {G H : Set ZFSet.{u}} (hG : IsGeneric S.poset G)
    (R : ForcingPoset (N.extend S.poset hG).carrier)
    (hR : R = Q.after hG) (hH : IsGeneric R H) :
    PrincipleIn ((N.extend S.poset hG).extend R hH).carrier := by
  subst R
  obtain ⟨hH', hG', heq⟩ := Product.commute hG hH
  let L := N.extend Q hH'
  have hsub : N.carrier ⊆ L.carrier := subset_genericExtension Q hH'.one_mem
  have hk : aleph2In L.carrier = aleph2In N.carrier := ccc_aleph2In_eq N Q hc hH'
  obtain ⟨T, ht, ht'⟩ := S.absolute hsub hk
  have hp : T.poset = S.poset.after hH' := ht'
  have hbL : b ∈ funsIn L.carrier ZFSet.omega (aleph2In L.carrier) := by
    rw [hk]
    obtain ⟨h, h'⟩ := (mem_funsIn omega_mem aleph2In_mem).mp hb
    exact (mem_funsIn omega_mem (hsub aleph2In_mem)).mpr ⟨hsub h, h'⟩
  have heL : Earlier (aleph2In L.carrier) b T.e := by rw [hk, ht]; exact he
  have hcL : CoversIn L.carrier (aleph2In L.carrier) T.e := by
    rw [hk, ht]
    exact covers_extension N Q hc hH' hcov
  have hclL : Robust L.carrier T.e := by
    rw [ht]
    exact Robust.extension N Q hc hH' hcl
  have htG : IsGeneric T.poset G := hp.symm ▸ hG'
  have heq' : (L.extend (S.poset.after hH') hG').carrier = (L.extend T.poset htG).carrier :=
    congrArg (fun P : ForcingPoset L.carrier ↦ genericExtension L.carrier P.P G) hp.symm
  exact PrincipleIn.transfer (heq.trans heq') (T.principle L hbL hb' heL hcL hclL htG)

end TopologyByExample.Forcing.RowBounds

end
