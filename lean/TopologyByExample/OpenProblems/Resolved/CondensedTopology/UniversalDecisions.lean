/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.UniversalStage
import TopologyByExample.Forcing.Preservation.CCC
import TopologyByExample.Forcing.Square.Density

/-!
# Reflection of decisions coded by reals in intermediate models

Let a relation on Baire-space reals be definable in the final extension,
where the first coordinate codes a region of the second coordinate.
For each fixed family, stationarily many stages detect both membership
and nonmembership on every region coded at the stage.
Consequently membership decisions valid on such regions in the trace
remain valid on the same regions in the final model.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniversalBaire

open TransitiveModel Book MillerReflect PartitionForcing
  TopologyByExample.TrivialAutomorphisms TopologyByExample.IndependentSplitting

section Club

variable {V : Set ZFSet.{u}} [TransitiveModel V] {κ X : ZFSet.{u}}
    {E R : ZFSet.{u} → ZFSet.{u} → Prop}

private theorem club_witness (hκ : κ ∈ V) (hr : IsRegularUncountableIn V κ)
    (hX : X ∈ V) (he : Definable2 V E) (hu : ∀ i, ∀ x ∈ X, ∀ y ∈ X, E i x → E i y → x = y)
    (hs : ∀ x ∈ X, ∃ i ∈ κ, E i x) (hd : Definable2 V R) :
    ∃ C ∈ V, IsClubInAt κ C ∧ ∀ α ∈ C, ∀ z ∈ X, (∃ i ∈ α, E i z) →
      (∃ x ∈ X, R z x) → ∃ y ∈ X, R z y ∧ ∃ j ∈ α, E j y := by
  let P (i j : ZFSet.{u}) :=
    (∃ z ∈ X, E i z ∧ ∃ x ∈ X, R z x) → ∃ z ∈ X, E i z ∧ ∃ y ∈ X, R z y ∧ E j y
  have hp : Definable2 V P := by unfold P; zfdef [he, hd]
  obtain ⟨C, hC, hc, hcl⟩ := exists_club_closed_at hκ hr hp fun i hi ↦ by
    by_cases h : ∃ z ∈ X, E i z ∧ ∃ x ∈ X, R z x
    · obtain ⟨z, hz, hiz, x, hx, hzx⟩ := h
      obtain ⟨j, hj, hjx⟩ := hs x hx
      exact ⟨j, hj, fun _ ↦ ⟨z, hz, hiz, x, hx, hzx, hjx⟩⟩
    exact ⟨i, hi, fun h' ↦ (h h').elim⟩
  refine ⟨C, hC, hc, ?_⟩
  rintro α hα z hz ⟨i, hi, hiz⟩ hx
  obtain ⟨β, hβ, -, j, hj, hp⟩ := (hcl α hα).2 i hi
  obtain ⟨z', hz', hiz', y, hy, hzy, hjy⟩ := hp ⟨z, hz, hiz, hx⟩
  obtain rfl := hu i z hz z' hz' hiz hiz'
  exact ⟨y, hy, hzy, j, (hr.1.1.1.mem (hc.1 hα)).mem_trans hj hβ, hjy⟩

/-- On a club, every earlier code sees representatives of both sides
of any partition it meets, among the elements enumerated so far. -/
theorem club_same_side (hκ : κ ∈ V) (hr : IsRegularUncountableIn V κ)
    (hX : X ∈ V) (he : Definable2 V E) (hu : ∀ i, ∀ x ∈ X, ∀ y ∈ X, E i x → E i y → x = y)
    (hs : ∀ x ∈ X, ∃ i ∈ κ, E i x) (hd : Definable2 V R) {A : ZFSet.{u}} (hA : A ∈ V) :
    ∃ C ∈ V, IsClubInAt κ C ∧ ∀ α ∈ C, ∀ z ∈ X, (∃ i ∈ α, E i z) →
      ∀ x ∈ X, R z x → ∃ y ∈ X, R z y ∧ (y ∈ A ↔ x ∈ A) ∧ ∃ j ∈ α, E j y := by
  obtain ⟨C, hC, hc, h⟩ := club_witness hκ hr hX he hu hs
    (R := fun z x ↦ R z x ∧ x ∈ A) (by zfdef [hd])
  obtain ⟨D, hD, hd', h'⟩ := club_witness hκ hr hX he hu hs
    (R := fun z x ↦ R z x ∧ x ∉ A) (by zfdef [hd])
  obtain ⟨hI, hi⟩ := isClubInAt_inter hκ hr hC hD hc hd'
  refine ⟨_, hI, hi, fun α hα z hz hi x hx hr ↦ ?_⟩
  by_cases hxA : x ∈ A
  · obtain ⟨y, hy, ⟨hyr, hyA⟩, hj⟩ :=
      h α (ZFSet.mem_inter.mp hα).1 z hz hi ⟨x, hx, hr, hxA⟩
    exact ⟨y, hy, hyr, iff_of_true hyA hxA, hj⟩
  obtain ⟨y, hy, ⟨hyr, hyA⟩, hj⟩ :=
    h' α (ZFSet.mem_inter.mp hα).2 z hz hi ⟨x, hx, hr, hxA⟩
  exact ⟨y, hy, hyr, iff_of_false hyA hxA, hj⟩

end Club

/-- In every region coded in W, the partition induced by A on that region
takes the same values in W and V. -/
@[expose] def ReflectsDecisions (W V : Set ZFSet.{u}) [TransitiveModel W] [TransitiveModel V]
    (A : ZFSet.{u}) (R : ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ x ∈ omegaFunsIn V, ∀ z ∈ omegaFunsIn W, R z x →
    ∃ y ∈ omegaFunsIn W, R z y ∧ (y ∈ A ↔ x ∈ A)

/-- If each membership decision in F is witnessed by a region coded in W
on which the old reals agree with that decision, the entire set is determined. -/
theorem ReflectsDecisions.eq_of_regions
    {W V : Set ZFSet.{u}} [TransitiveModel W] [TransitiveModel V]
    {A F : ZFSet.{u}} {R : ZFSet.{u} → ZFSet.{u} → Prop} (h : ReflectsDecisions W V A R)
    (ha : A ⊆ omegaFunsIn V) (hf : F ⊆ omegaFunsIn V)
    (hd : ∀ x ∈ omegaFunsIn V, ∃ z ∈ omegaFunsIn W, R z x ∧
      ∀ y ∈ omegaFunsIn W, R z y → (y ∈ A ↔ x ∈ F)) :
    A = F := by
  have he (x) (hx : x ∈ omegaFunsIn V) : x ∈ A ↔ x ∈ F := by
    obtain ⟨z, hz, hzx, hdec⟩ := hd x hx
    obtain ⟨y, hy, hzy, hsame⟩ := h x hx z hz hzx
    exact hsame.symm.trans (hdec y hy hzy)
  exact ZFSet.ext fun x ↦ ⟨fun hx ↦ (he x (ha hx)).mp hx, fun hx ↦ (he x (hf hx)).mpr hx⟩

/-- For any definable relation on the reals of the final model, there are
stationarily many stages of uncountable cofinality which both contain the
trace and reflect all decisions coded by the relation. -/
theorem exists_stationary_reflection {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}}
    (hG : IsGeneric (B.poset B.index_top) G) (hCH : CHIn M.carrier) {A : ZFSet.{u}}
    (hA : A ∈ St hG B.index_top) (hAs : A ⊆ omegaFunsIn (St hG B.index_top))
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 (St hG B.index_top) R) :
    ∃ S ∈ St hG B.index_top, IsStationaryInAt (St hG B.index_top) (aleph2In M.carrier) S ∧
      ∀ α ∈ S, ∃ hα : α ∈ aleph2In M.carrier, CountablyBounded M.carrier α ∧
        A ∩ omegaFunsIn (St hG (B.index_lt hα)) ∈ St hG (B.index_lt hα) ∧
        ReflectsDecisions (St hG (B.index_lt hα)) (St hG B.index_top) A R := by
  have hN := ground_subset hG B.index_top
  have hκ := hN aleph2In_mem
  have hr : IsRegularUncountableIn (St hG B.index_top) (aleph2In M.carrier) := by
    have h := ccc_aleph2In_eq M _ (B.hasCCC B.index_top) (res_gen hG B.index_top)
    exact (congrArg (IsRegularUncountableIn (St hG B.index_top)) h).mp
      ⟨aleph2_regular, omega_mem_aleph2⟩
  obtain ⟨E, P, he, hp, hu, hs, hstage⟩ := exists_real_enumeration hG hCH
  obtain ⟨C, hC, hc, hcl⟩ := club_closedFor hp
  obtain ⟨D, hD, hd, hw⟩ := club_same_side hκ hr omegaFunsIn_mem he hu hs hR hA
  obtain ⟨S, hS, hs', ht⟩ := exists_stationary_trace hG hCH hA hAs
  obtain ⟨hI, hi⟩ := isClubInAt_inter hκ hr (hN hC) hD hc hd
  refine ⟨_, inter_mem (hN hS) hI, hs'.inter_club hκ hr hI hi, fun α hα ↦ ?_⟩
  obtain ⟨hαS, hαI⟩ := ZFSet.mem_inter.mp hα
  obtain ⟨hαC, hαD⟩ := ZFSet.mem_inter.mp hαI
  obtain ⟨hα2, hb, htr⟩ := ht α hαS
  have hst := hstage α hα2 hb (hcl α hαC)
  refine ⟨hα2, hb, htr, fun x hx z hz hzx ↦ ?_⟩
  have hz' : z ∈ omegaFunsIn (St hG B.index_top) := by
    obtain ⟨hzM, hzf⟩ := mem_omegaFunsIn.mp hz
    exact mem_omegaFunsIn.mpr ⟨st_mono hG B.index_top (B.index_lt hα2)
      (B.index_subset (B.index_lt hα2)) hzM, hzf⟩
  obtain ⟨y, hy, hzy, hmem, hj⟩ := hw α hαD z hz' ((hst z hz').mp hz) x hx hzx
  exact ⟨y, (hst y hy).mpr hj, hzy, hmem⟩

end TopologyByExample.Forcing.UniversalBaire
