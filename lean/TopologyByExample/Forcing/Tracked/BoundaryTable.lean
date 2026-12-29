/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Boundary
public import TopologyByExample.Forcing.OstaszewskiFull.Late
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Positive decisions of clopen hits

Represent a new closed set by the table of conditions putting basic
clopens into its hit code. The cover test and the possibility of reaching
outside each exception become density conditions on this table. It then
suffices to force hits in the neighbourhoods of one old fibre.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked.Boundary

open TransitiveModel SubOstaszewski

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A : Boundary.{u}} {Q : ForcingPoset V}
  {D p q r b c F U J : ZFSet.{u}}

/-- A clopen covered by the union of a family of clopens. -/
def Covered (b F : ZFSet.{u}) : Prop :=
  ∀ x ∈ b, ∃ c ∈ F, x ∈ c

theorem covered_iff : Covered b F ↔ b ⊆ ZFSet.sUnion F :=
  ⟨fun h _ hx ↦ ZFSet.mem_sUnion.mpr (h _ hx), fun h _ hx ↦ ZFSet.mem_sUnion.mp (h hx)⟩

/-- The test lies in the prescribed neighbourhood and avoids the exception. -/
def Outside (c U J : ZFSet.{u}) : Prop :=
  ∀ x ∈ c, x ∈ U ∧ x ∉ J

theorem outside_iff : Outside c U J ↔ c ⊆ U \ J :=
  ⟨fun h _ hx ↦ ZFSet.mem_sdiff.mpr (h _ hx), fun h _ hx ↦ ZFSet.mem_sdiff.mp (h hx)⟩

/-- The finite cover test and reaches condition hold densely below `q`. -/
def Offers (A : Boundary.{u}) (Q : ForcingPoset V) (p D q : ZFSet.{u}) : Prop :=
  ∀ r ∈ Q.P, Q.Le r q →
    (∀ b ∈ A.T.B, ZFSet.pair r b ∈ D → ∀ F ∈ finSubsetsIn V A.T.B, Covered b F →
      ∃ s ∈ Q.P, Q.Le s r ∧ ∃ c ∈ F, ZFSet.pair s c ∈ D) ∧
    (∀ U ∈ A.T.B, p ∈ U → ∀ J ∈ A.J, ∃ s ∈ Q.P, Q.Le s r ∧
      ∃ c ∈ A.T.B, Outside c U J ∧ ZFSet.pair s c ∈ D)

theorem Offers.mono (h : A.Offers Q p D q) (hr : Q.Le r q) : A.Offers Q p D r :=
  fun s hs hsr ↦ h s hs (hsr.trans hr)

/-- Hits in each basic neighbourhood of a point of one fibre are dense. -/
def Settles (A : Boundary.{u}) (Q : ForcingPoset V) (p D q : ZFSet.{u}) : Prop :=
  ∃ a ∈ aleph1In V, ∀ x ∈ A.T.X, A.T.At p a x → ∀ b ∈ A.T.B, x ∈ b →
    ∀ r ∈ Q.P, Q.Le r q → ∃ s ∈ Q.P, Q.Le s r ∧ ∃ c ∈ A.T.B, c ⊆ b ∧ ZFSet.pair s c ∈ D

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}} {E : ZFSet.{u}}

private theorem exists_offers (hT : A.T.Internal M.carrier) (hJ : A.J ∈ M.carrier)
    (hp : p ∈ A.T.R) (hD : IsFamily P A.T.B D) (hG : IsGeneric P G) (hE : A.Hit E)
    (hr : A.Reaches p E) (he : ∀ b, b ∈ E ↔ ∃ r ∈ G, ZFSet.pair r b ∈ D) :
    ∃ q ∈ G, A.Offers P p D q := by
  have hB := hT.b_mem
  have hF := finSubsetsIn_mem hB
  have hpM := trans hT.r_mem hp
  have hDm := hD.mem
  have hP := P.P_mem
  have hle := definable_le P
  obtain ⟨q, hq, (hq' | hq' | hq'), -⟩ := hG.meets_definable_denseBelow hG.one_mem
    (Q := fun q ↦ A.Offers P p D q ∨
      (∃ b ∈ A.T.B, ZFSet.pair q b ∈ D ∧ ∃ F ∈ finSubsetsIn M.carrier A.T.B,
        Covered b F ∧ ∀ s ∈ P.P, P.Le s q → ∀ c ∈ F, ZFSet.pair s c ∉ D) ∨
      (∃ U ∈ A.T.B, p ∈ U ∧ ∃ J ∈ A.J, ∀ s ∈ P.P, P.Le s q →
        ∀ c ∈ A.T.B, Outside c U J → ZFSet.pair s c ∉ D))
    (by unfold Offers Outside Covered; zfdef [hle]) fun q hq _ ↦ by
      by_cases hl : A.Offers P p D q
      · exact ⟨q, hq, .refl hq, .inl hl⟩
      unfold Offers at hl
      push Not at hl
      obtain ⟨r, hr, hrq, hr'⟩ := hl
      refine ⟨r, hr, hrq, .inr ?_⟩
      by_cases h : ∀ b ∈ A.T.B, ZFSet.pair r b ∈ D →
          ∀ F ∈ finSubsetsIn M.carrier A.T.B, Covered b F →
            ∃ s ∈ P.P, P.Le s r ∧ ∃ c ∈ F, ZFSet.pair s c ∈ D
      · exact .inr (hr' h)
      · push Not at h
        exact .inl h
  · exact ⟨q, hq, hq'⟩
  · obtain ⟨b, -, hb, F, hF', hc, ht⟩ := hq'
    obtain ⟨c, hcf, hce⟩ := ((hit_iff hB).mp hE).2 b ((he b).mpr ⟨q, hq, hb⟩)
      F hF' (covered_iff.mp hc)
    obtain ⟨r, hrs, hrc⟩ := (he c).mp hce
    obtain ⟨s, hs, hsq, hsr⟩ := hG.directed hq hrs
    exact (ht s (hG.subset hs) hsq c hcf (hD.down hrc hsr)).elim
  · obtain ⟨U, hU, hpU, J, hj, ht⟩ := hq'
    obtain ⟨c, hce, hcs⟩ := hr U hU hpU J hj
    obtain ⟨r, hrs, hrc⟩ := (he c).mp hce
    obtain ⟨s, hs, hsq, hsr⟩ := hG.directed hq hrs
    exact (ht s (hG.subset hs) hsq c (hE.1 hce) (outside_iff.mpr hcs) (hD.down hrc hsr)).elim

/-- A sufficient condition for preservation by a forcing order, stated entirely
in terms of its dense sets. -/
theorem holds_extend (hT : A.T.Internal M.carrier) (hJ : A.J ∈ M.carrier)
    (hG : IsGeneric P G) (h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier)
    (h : ∀ p ∈ A.T.R, ∀ D, IsFamily P A.T.B D → ∀ q ∈ P.P, A.Offers P p D q →
      ∃ r, P.Le r q ∧ A.Settles P p D r) :
    A.Holds (M.extend P hG).carrier := by
  intro E hE hhit p hp hr
  obtain ⟨D, hD, he⟩ := exists_isFamily hT.b_mem hG hE hhit.1
  obtain ⟨q, hq, hl⟩ := exists_offers hT hJ hp hD hG hhit hr he
  have hX := hT.x_mem
  have hB := hT.b_mem
  have ht := hT.tails_mem
  have hpM := trans hT.r_mem hp
  have hDm := hD.mem
  have hP := P.P_mem
  have hle := definable_le P
  have hw := aleph1In_mem (M := M.carrier)
  obtain ⟨r, hr, ⟨a, ha, hs⟩, -⟩ := hG.meets_definable_denseBelow hq
    (Q := fun r ↦ A.Settles P p D r)
    (by unfold Settles Space.At; zfdef [hle]) fun r hr hrq ↦ by
      obtain ⟨s, hsr, h⟩ := h p hp D hD r hr (hl.mono hrq)
      exact ⟨s, hsr.mem_left, hsr, h⟩
  refine ⟨a, h1 ▸ ha, fun x hx hax b hb hxb ↦ ?_⟩
  have hbM := trans hB hb
  obtain ⟨s, hsG, ⟨c, -, hcb, hsc⟩, -⟩ := hG.meets_definable_denseBelow hr
    (Q := fun s ↦ ∃ c ∈ A.T.B, c ⊆ b ∧ ZFSet.pair s c ∈ D)
    (by zfdef) (hs x hx hax b hb hxb)
  exact hhit.mono ((he c).mpr ⟨s, hsG, hsc⟩) hb hcb

end TopologyByExample.Forcing.Tracked.Boundary
