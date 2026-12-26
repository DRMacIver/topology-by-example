/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Product.Filters
public import TopologyByExample.Forcing.Boolean.Joint.Names
public import TopologyByExample.Forcing.Boolean.Lift
public import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Product genericity

Mutual genericity is equivalent to genericity over the first extension.
To meet a dense set in that extension, first force its density below a
single condition, then meet the resulting dense set below that condition
in the product.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-- The same order after forcing with another order. -/
abbrev ForcingPoset.after {M : CTM.{u}} (Q : ForcingPoset M.carrier)
    {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    ForcingPoset (M.extend _ hG).carrier :=
  Q.lift (subset_genericExtension P hG.one_mem)

namespace Product

open TransitiveModel

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {G H : Set ZFSet.{u}}

/-- Successive generics for two fixed posets give a generic for the product. -/
theorem joint_generic (hG : IsGeneric P G)
    (hH : IsGeneric (Q.after hG) H) :
    IsGeneric (prodPoset P Q) (joint G H) := by
  let W := (M.extend P hG).carrier
  have hV : M.carrier ⊆ W := subset_genericExtension P hG.one_mem
  have hGG := hH.of_lift
  refine ⟨joint_filter hG.toIsFilter hGG.toIsFilter, ?_⟩
  intro D hD hd
  let A := ZFSet.sep (fun q ↦ ∃ p ∈ genericSet P G, ZFSet.pair p q ∈ D) Q.P
  have hg : genericSet P G ∈ W := genericSet_mem_genericExtension P hG.toIsFilter
  have hDW := hV hD
  have hA : A ∈ W := sep_mem_of_definable (by zfdef) (hV Q.P_mem)
  have ha : Q.IsDense A := by
    intro q hq
    have hqM := trans Q.P_mem hq
    have hQ := Q.P_mem
    have hd' : Definable1 M.carrier (fun p ↦ ∃ t ∈ Q.P, Q.Le t q ∧ ZFSet.pair p t ∈ D) := by
      zfdef [definable_le Q]
    obtain ⟨s, hs, ⟨t, ht, hle, hst⟩, -⟩ := hG.meets_definable_denseBelow hG.one_mem hd' (by
      intro p hp _
      obtain ⟨r, hr, hl⟩ := hd _ (ZFSet.pair_mem_prod.mpr ⟨hp, hq⟩)
      obtain ⟨s, hs, t, ht, rfl⟩ := ZFSet.mem_prod.mp hl.mem_left
      obtain ⟨h₁, h₂⟩ := prodPoset_le_iff.mp hl
      exact ⟨s, hs, h₁, t, ht, h₂, hr⟩)
    exact ⟨t, ZFSet.mem_sep.mpr ⟨ht, s, (mem_genericSet hG.subset).mpr hs, hst⟩, hle⟩
  obtain ⟨q, hq, hq'⟩ := hH.meets_dense _ hA ha
  obtain ⟨-, p, hp, hd⟩ := ZFSet.mem_sep.mp hq'
  exact ⟨_, mem_joint.mpr ⟨(mem_genericSet hG.subset).mp hp, hq⟩, hd⟩

/-- A name which evaluates to a dense set stays dense near the generic. -/
theorem dense_near (hG : IsGeneric P G) (τ : P.Name) (hd : Q.IsDense (τ.eval hG)) :
    ∃ p ∈ G, ∀ K, ∀ hK : IsGeneric P K, p ∈ K → Q.IsDense (τ.eval hK) := by
  let ρ := τ.cons ((P.checkName Q.P_mem).cons fun _ ↦ P.checkName Q.le_mem)
  have hP : PureDelta0 (fun v : ℕ → ZFSet.{u} ↦ ∀ t ∈ v 1, ∃ s ∈ v 0, ZFSet.pair s t ∈ v 2) :=
    PureDelta0.ball 1 (PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 4))
  have he {K} (hK : IsGeneric P K) :
      (∀ t ∈ (ρ 1).eval hK, ∃ s ∈ (ρ 0).eval hK, ZFSet.pair s t ∈ (ρ 2).eval hK) ↔
        Q.IsDense (τ.eval hK) := by
    simp only [ρ, ForcingPoset.Name.cons, ForcingPoset.Name.eval_checkName]
    rfl
  obtain ⟨p, hp, hf⟩ := hP.toPureFormula.exists_condition_of_names ρ hG ((he hG).mpr hd)
  exact ⟨p, hp, fun K hK hk ↦ (he hK).mp (hf K hK hk)⟩

/-- The second coordinate of a jointly generic pair is generic over the
extension by the first coordinate. -/
theorem second_generic (hG : IsGeneric P G) (hH : IsGeneric Q H)
    (h : IsGeneric (prodPoset P Q) (joint G H)) :
    IsGeneric (Q.after hG) H := by
  refine ⟨⟨hH.subset, hH.one_mem, hH.upward, hH.directed⟩, fun D hD hd ↦ ?_⟩
  obtain ⟨τ, rfl⟩ := (ForcingPoset.Name.mem_extension_iff hG).mp hD
  obtain ⟨p₀, hp₀, hf⟩ := dense_near (Q := Q) hG τ hd
  let R (x : ZFSet.{u}) := ∃ p ∈ P.P, ∃ t ∈ Q.P, x = ZFSet.pair p t ∧
    ∃ c ∈ M.carrier, c = check P.one t ∧ ForcesMem P p c τ.code
  have hR : Definable1 M.carrier R := by
    have hp := P.P_mem
    have hq := Q.P_mem
    have ht := τ.mem
    unfold R
    zfdef [definable2_check P.one_mem, definable3_forcesMem P]
  have he {K} (hK : IsGeneric P K) {t} (ht : t ∈ Q.P) :
      t ∈ τ.eval hK ↔ ∃ p ∈ K, ForcesMem P p (check P.one t) τ.code := by
    have e := truth_mem hK (check_mem P.one_mem (trans Q.P_mem ht)) τ.mem
      (isName_check P.one_mem_P t) τ.isName
    rwa [val_check hK.one_mem] at e
  obtain ⟨_, hx, ⟨p, _, t, ht, rfl, _, _, rfl, hr⟩, -⟩ :=
    h.meets_definable_denseBelow (mem_joint.mpr ⟨hp₀, hH.one_mem⟩) hR (by
      intro x hx hl
      obtain ⟨p, hp, t, ht, rfl⟩ := ZFSet.mem_prod.mp hx
      obtain ⟨K, hK, hpK⟩ := exists_generic M P hp
      obtain ⟨s, hs, hst⟩ := hf K hK (hK.upward hpK (hG.subset hp₀)
        (prodPoset_le_iff.mp hl).1) t ht
      have hsQ := hst.mem_left
      obtain ⟨q, hq, hqf⟩ := (he hK hsQ).mp hs
      obtain ⟨w, hw, hwq, hwp⟩ := hK.directed hq hpK
      have hwP := hK.subset hw
      exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hwP, hsQ⟩, prodPoset_le_iff.mpr ⟨hwp, hst⟩,
        w, hwP, s, hsQ, rfl, _, check_mem P.one_mem (trans Q.P_mem hsQ), rfl, hqf.mono hwq⟩)
  exact ⟨t, (mem_joint.mp hx).2, (he hG ht).mpr ⟨p, (mem_joint.mp hx).1, hr⟩⟩

/-- Product genericity, with the first generic fixed. No separate filter
hypothesis on the second coordinate is necessary. -/
theorem joint_iff (hG : IsGeneric P G) :
    IsGeneric (prodPoset P Q) (joint G H) ↔ IsGeneric (Q.after hG) H := by
  refine ⟨fun hx ↦ second_generic hG ?_ hx, joint_generic hG⟩
  rw [← preimage_right hG hx]
  exact (prod_generic_split hx).2.1

/-- A projection specified by membership rather than by a complete embedding. -/
theorem second_projection {K : Set ZFSet.{u}} (hx : IsGeneric (prodPoset P Q) K)
    (hg : IsGeneric P G) (he : G = {p | ∃ q ∈ Q.P, ZFSet.pair p q ∈ K}) :
    IsGeneric (Q.after hg) {q | ∃ p ∈ P.P, ZFSet.pair p q ∈ K} := by
  obtain ⟨h₁, h₂, hs⟩ := prod_generic_split hx
  have hl : G = (prodInl P Q).preimage K := he.trans (Set.ext fun p ↦
    ⟨fun ⟨_, _, h⟩ ↦ ((hs _ _).mp h).1,
      fun h ↦ ⟨_, Q.one_mem_P, (hs _ _).mpr ⟨h, h₂.one_mem⟩⟩⟩)
  have hr : {q | ∃ p ∈ P.P, ZFSet.pair p q ∈ K} = (prodInr P Q).preimage K :=
    Set.ext fun q ↦ ⟨fun ⟨_, _, h⟩ ↦ ((hs _ _).mp h).2,
      fun h ↦ ⟨_, P.one_mem_P, (hs _ _).mpr ⟨h₁.one_mem, h⟩⟩⟩
  rw [hr, ← joint_iff, hl, ← split hx]
  exact hx

end Product

end TopologyByExample.Forcing
