/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SouslinExtension.Basic
public import TopologyByExample.Forcing.Examples.SuslinNSVModel
import TopologyByExample.Forcing.CohenSymmetry.FiniteMeet
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Factoring a forcing along a restriction

Given a projection by restriction to a set of coordinates, keep just the
conditions whose projections are in the generic for the smaller forcing.
The original generic is generic for this quotient over the intermediate model
and gives exactly the original extension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingColumns

open TransitiveModel

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {e p q : ZFSet.{u}}
  {G K : Set ZFSet.{u}}

/-- Projection by restriction to a set of coordinates. Every strengthening
of the projection lifts to a strengthening of the original condition. -/
structure Restriction (P Q : ForcingPoset M.carrier) (e : ZFSet.{u}) : Prop where
  /-- The coordinates are in the ground model. -/
  mem : e ∈ M.carrier
  /-- The smaller order consists of conditions of the larger one. -/
  sub : Q.P ⊆ P.P
  /-- It is a suborder. -/
  incl : ∀ {p q}, Q.Le p q → P.Le p q
  /-- The largest conditions agree. -/
  top : Q.one = P.one
  /-- The restriction maps into the smaller order. -/
  res : ∀ {p}, p ∈ P.P → restrict p e ∈ Q.P
  /-- It fixes the smaller order. -/
  fixed : ∀ {p}, p ∈ Q.P → restrict p e = p
  /-- Restriction preserves extensions. -/
  mono : ∀ {p q}, P.Le p q → Q.Le (restrict p e) (restrict q e)
  /-- A condition extends its restriction. -/
  below : ∀ {p}, p ∈ P.P → P.Le p (restrict p e)
  /-- Every strengthening lifts. -/
  lift : ∀ {p q}, p ∈ P.P → Q.Le q (restrict p e) →
    ∃ r ∈ P.P, P.Le r p ∧ restrict r e = q

namespace Restriction

variable (h : Restriction P Q e)

include h in
/-- The trace of a generic filter is generic. -/
theorem isGeneric (hG : IsGeneric P G) (hk : ∀ p, p ∈ K ↔ p ∈ G ∧ p ∈ Q.P) :
    IsGeneric Q K := by
  have resG {p} (hp : p ∈ G) : restrict p e ∈ K := (hk _).mpr
    ⟨hG.upward hp (h.sub (h.res (hG.subset hp))) (h.below (hG.subset hp)), h.res (hG.subset hp)⟩
  refine ⟨⟨fun _ hp ↦ ((hk _).mp hp).2, (hk _).mpr ⟨h.top.symm ▸ hG.one_mem, Q.one_mem_P⟩,
    fun _ _ hp hq hle ↦ (hk _).mpr
      ⟨hG.upward ((hk _).mp hp).1 (h.sub hq) (h.incl hle), hq⟩, ?_⟩, ?_⟩
  · intro p q hp hq
    obtain ⟨r, hr, hrp, hrq⟩ := hG.directed ((hk _).mp hp).1 ((hk _).mp hq).1
    exact ⟨_, resG hr, h.fixed ((hk _).mp hp).2 ▸ h.mono hrp,
      h.fixed ((hk _).mp hq).2 ▸ h.mono hrq⟩
  · intro D hD hd
    have he := h.mem
    obtain ⟨p, hp, ha⟩ := CohenSymmetry.meets_of_cofinal hG
      (Q := fun p ↦ restrict p e ∈ D) (by zfdef) fun p hp ↦ by
        obtain ⟨q, hq, hqp⟩ := hd _ (h.res (hG.subset hp))
        obtain ⟨r, hr, hrp, hre⟩ := h.lift (hG.subset hp) hqp
        exact ⟨r, hr, hrp, hre.symm ▸ hq⟩
    exact ⟨_, resG hp, ha⟩

variable (hK : IsGeneric Q K)

/-- The set of conditions that survive restriction to `K`. -/
def conditions (P : ForcingPoset M.carrier) (e : ZFSet.{u}) (_hK : IsGeneric Q K) :=
  ZFSet.sep (fun p ↦ restrict p e ∈ genericSet Q K) P.P

/-- A condition survives when its restriction is in the filter. -/
theorem mem_conditions : p ∈ conditions P e hK ↔ p ∈ P.P ∧ restrict p e ∈ K :=
  ZFSet.mem_sep.trans (and_congr_right fun _ ↦ mem_genericSet hK.subset)

include h in
/-- The quotient domain belongs to the intermediate model. -/
theorem conditions_mem : conditions P e hK ∈ (M.extend Q hK).carrier := by
  have hsub : M.carrier ⊆ (M.extend Q hK).carrier := subset_genericExtension Q hK.one_mem
  have he := hsub h.mem
  have hg : genericSet Q K ∈ (M.extend Q hK).carrier :=
    genericSet_mem_genericExtension Q hK.toIsFilter
  exact sep_mem_of_definable (by zfdef) (hsub P.P_mem)

include h in
/-- The largest condition survives. -/
theorem one_mem_conditions : P.one ∈ conditions P e hK := by
  refine (mem_conditions hK).mpr ⟨P.one_mem_P, ?_⟩
  rw [← h.top, h.fixed Q.one_mem_P]
  exact hK.one_mem

/-- The order inherited from the original forcing on the surviving conditions. -/
def quotient (h : Restriction P Q e) (hK : IsGeneric Q K) :
    ForcingPoset (M.extend Q hK).carrier where
  P := conditions P e hK
  le := ZFSet.sep (· ∈ P.le) (ZFSet.prod (conditions P e hK) (conditions P e hK))
  one := P.one
  P_mem := h.conditions_mem hK
  le_mem := sep_mem_of_definable
    (DefinablePred.mem_const (M := (M.extend Q hK).carrier)
      (subset_genericExtension _ hK.one_mem P.le_mem) 0)
    (prod_mem (h.conditions_mem hK) (h.conditions_mem hK))
  one_mem := subset_genericExtension _ hK.one_mem P.one_mem
  one_mem_P := h.one_mem_conditions hK
  le_subset := ZFSet.sep_subset
  le_refl p hp := ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hp⟩,
    P.le_refl p (ZFSet.mem_sep.mp hp).1⟩
  le_trans p q r hpq hqr := by
    obtain ⟨h₁, h₂⟩ := ZFSet.mem_sep.mp hpq
    obtain ⟨h₃, h₄⟩ := ZFSet.mem_sep.mp hqr
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨(ZFSet.pair_mem_prod.mp h₁).1,
      (ZFSet.pair_mem_prod.mp h₃).2⟩, P.le_trans h₂ h₄⟩
  le_one p hp := ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, h.one_mem_conditions hK⟩,
    P.le_one p (ZFSet.mem_sep.mp hp).1⟩

/-- Membership in the quotient. -/
theorem mem_quotient : p ∈ (h.quotient hK).P ↔ p ∈ P.P ∧ restrict p e ∈ K :=
  mem_conditions hK

/-- The quotient order is the original order restricted to the quotient. -/
theorem quotient_le : (h.quotient hK).Le p q ↔
    p ∈ (h.quotient hK).P ∧ q ∈ (h.quotient hK).P ∧ P.Le p q := by
  change ZFSet.pair p q ∈ ZFSet.sep (· ∈ P.le) (ZFSet.prod _ _) ↔ _
  rw [ZFSet.mem_sep, ZFSet.pair_mem_prod, and_assoc]
  rfl

/-- The original generic is generic over the intermediate model for the quotient. -/
theorem generic_quotient (hG : IsGeneric P G) (hk : ∀ p, p ∈ K ↔ p ∈ G ∧ p ∈ Q.P) :
    IsGeneric (h.quotient hK) G := by
  have sub {p} (hp : p ∈ G) : p ∈ (h.quotient hK).P := (h.mem_quotient hK).mpr
    ⟨hG.subset hp, (hk _).mpr ⟨hG.upward hp (h.sub (h.res (hG.subset hp)))
      (h.below (hG.subset hp)), h.res (hG.subset hp)⟩⟩
  refine ⟨⟨fun _ hp ↦ sub hp, hG.one_mem, fun _ _ hp hq hle ↦
    hG.upward hp ((h.mem_quotient hK).mp hq).1 ((h.quotient_le hK).mp hle).2.2, ?_⟩, ?_⟩
  · intro p q hp hq
    obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hp hq
    exact ⟨r, hr, (h.quotient_le hK).mpr ⟨sub hr, sub hp, hrp⟩,
      (h.quotient_le hK).mpr ⟨sub hr, sub hq, hrq⟩⟩
  · intro D hD hd
    obtain ⟨E, hE, hm, hE'⟩ := exists_decisions M Q hK hD P.P_mem
    have hP := P.P_mem
    have hl := P.le_mem
    have he := h.mem
    obtain ⟨p, hp, d, hdP, hpd, hed⟩ := CohenSymmetry.meets_of_cofinal hG
      (Q := fun p ↦ ∃ d ∈ P.P, ZFSet.pair p d ∈ P.le ∧ ZFSet.pair (restrict p e) d ∈ E)
      (by zfdef) fun p hp ↦ by
        obtain ⟨d, hdD, hdp⟩ := hd _ (sub hp)
        obtain ⟨hd', -, hdp'⟩ := (h.quotient_le hK).mp hdp
        obtain ⟨hdP, hdK⟩ := (h.mem_quotient hK).mp hd'
        obtain ⟨r, hr, hrE⟩ := (hE' d hdP).mp hdD
        obtain ⟨s, -, hsr, hsd⟩ := hK.directed hr hdK
        obtain ⟨v, hv, hvd, hvs⟩ := h.lift hdP hsd
        exact ⟨v, hv, hvd.trans hdp', d, hdP, hvd, hvs.symm ▸ hm r s d hsr hrE⟩
    exact ⟨d, hG.upward hp hdP hpd,
      (hE' d hdP).mpr ⟨_, ((h.mem_quotient hK).mp (sub hp)).2, hed⟩⟩

/-- Every set of the original extension belongs to the quotient extension. -/
theorem extension_subset (hG : IsGeneric P G) (hk : ∀ p, p ∈ K ↔ p ∈ G ∧ p ∈ Q.P) :
    (M.extend P hG).carrier ⊆
      ((M.extend Q hK).extend (h.quotient hK) (h.generic_quotient hK hG hk)).carrier := by
  have hg := h.generic_quotient hK hG hk
  have he : genericSet P G = genericSet (h.quotient hK) G := ZFSet.ext fun _ ↦
    (mem_genericSet hG.subset).trans (mem_genericSet hg.subset).symm
  have hsub : M.carrier ⊆ (M.extend Q hK).carrier := subset_genericExtension Q hK.one_mem
  exact genericExtension_subset_of_mem P hG.subset
    (hsub.trans (subset_genericExtension (h.quotient hK) hg.one_mem))
    (he.symm ▸ genericSet_mem_genericExtension _ hg.toIsFilter)

end Restriction
end TopologyByExample.Forcing.SplittingColumns
