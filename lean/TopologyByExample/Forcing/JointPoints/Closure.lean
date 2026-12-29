/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointPoints.Open

/-!
# Closure and regularity of sets of tuples

We use coordinates in a prescribed set when taking closures. A single coordinate
can be handled by inserting two intermediate sets between a set and a smaller
one whose complement is far from it. Finite intersections then give regularity
for all open sets on those coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Joint

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {I i A B T U W x y z v w b : ZFSet.{u}}

/-- Induction over finite subsets in a transitive model. -/
theorem fin_induction (hI : I ∈ V) (hv : v ∈ finSubsetsIn V I) {P : ZFSet.{u} → Prop}
    (he : P ∅) (hi : ∀ i ∈ I, ∀ w ∈ finSubsetsIn V I, P w → P (insert i w)) : P v := by
  suffices key : ∀ s : Set ZFSet.{u}, s.Finite → (∀ z ∈ s, z ∈ I) →
      ∃ w ∈ finSubsetsIn V I, (∀ z, z ∈ w ↔ z ∈ s) ∧ P w by
    obtain ⟨w, -, hw, h⟩ := key _ (finite_of_mem_finSubsetsIn hI hv)
      fun _ hz ↦ subset_of_mem_finSubsetsIn hI hv hz
    rwa [← show w = v from ZFSet.ext hw]
  intro s hf
  induction s, hf using Set.Finite.induction_on with
  | empty => exact fun _ ↦ ⟨∅, empty_mem_finSubsetsIn hI, by simp, he⟩
  | @insert i s _ _ ih =>
    intro hs
    obtain ⟨w, hw, heq, hp⟩ := ih fun z hz ↦ hs z (Set.mem_insert_of_mem _ hz)
    have hm := hs i (Set.mem_insert _ _)
    exact ⟨insert i w, insert_mem_finSubsetsIn hI hm hw,
      fun z ↦ by rw [ZFSet.mem_insert_iff, heq, Set.mem_insert_iff], hi i hm w hw hp⟩

/-- A basic open set determined by one coordinate. -/
def slice (V : Set ZFSet.{u}) [TransitiveModel V] (I i A : ZFSet.{u}) :=
  ZFSet.sep (fun x ↦ Within V i x A) (tuples V I)

theorem mem_slice : x ∈ slice V I i A ↔ x ∈ tuples V I ∧ Within V i x A := ZFSet.mem_sep

theorem slice_open (hI : I ∈ V) (hi : i ∈ I) (hiv : i ∈ v) (hA : A ∈ realsIn V) :
    slice V I i A ∈ opens V I v := by
  have he : slice V I i A = patch V I {ZFSet.pair i A} := ZFSet.ext fun x ↦ by
    simp [mem_slice, mem_patch, Meets]
  rw [he]
  exact patch_open hI (singleton_mem_finSubsetsIn (prod_mem hI realsIn_mem)
    (ZFSet.pair_mem_prod.mpr ⟨hi, hA⟩)) (by simpa [On])

/-- Closure using just the coordinates in `v`. -/
def closure (V : Set ZFSet.{u}) [TransitiveModel V] (I v T : ZFSet.{u}) :=
  ZFSet.sep (fun x ↦ ∀ U ∈ opens V I v, x ∈ U → ∃ y ∈ T, y ∈ U) (tuples V I)

theorem mem_closure : x ∈ closure V I v T ↔
    x ∈ tuples V I ∧ ∀ U ∈ opens V I v, x ∈ U → ∃ y ∈ T, y ∈ U := ZFSet.mem_sep

theorem closure_mem (hI : I ∈ V) (hv : v ∈ V) (hT : T ∈ V) : closure V I v T ∈ V := by
  have hO := opens_mem hI hv
  exact sep_mem_of_definable (by zfdef) (tuples_mem hI)

theorem subset_closure (hT : T ⊆ tuples V I) : T ⊆ closure V I v T :=
  fun x hx ↦ mem_closure.mpr ⟨hT hx, fun _ _ hu ↦ ⟨x, hx, hu⟩⟩

theorem closure_mono (h : T ⊆ U) : closure V I v T ⊆ closure V I v U := by
  intro x hx
  obtain ⟨hx, h⟩ := mem_closure.mp hx
  refine mem_closure.mpr ⟨hx, fun W hw h' ↦ ?_⟩
  obtain ⟨y, hy, hw⟩ := h W hw h'
  exact ⟨y, ‹T ⊆ U› hy, hw⟩

theorem opens_compl_closure (hI : I ∈ V) (hv : v ∈ V) (hT : T ∈ V) :
    tuples V I \ closure V I v T ∈ opens V I v := by
  refine (mem_opens hI).mpr ⟨sdiff_mem (tuples_mem hI) (closure_mem hI hv hT),
    fun _ h ↦ (ZFSet.mem_sdiff.mp h).1, fun x hx ↦ ?_⟩
  obtain ⟨hx, hn⟩ := ZFSet.mem_sdiff.mp hx
  rw [mem_closure, and_iff_right hx] at hn
  push Not at hn
  obtain ⟨U, hU, hu, hn⟩ := hn
  obtain ⟨b, hb, ho, hm, hs⟩ := ((mem_opens hI).mp hU).2.2 _ hu
  refine ⟨b, hb, ho, hm, fun y hy hyb ↦ ZFSet.mem_sdiff.mpr ⟨hy, fun hc ↦ ?_⟩⟩
  obtain ⟨z, hz, h⟩ := (mem_closure.mp hc).2 U hU (hs y hy hyb)
  exact hn z hz h

namespace System

variable (S : System V I)
include S

theorem has_far_omitted (hi : i ∈ I) (hx : x ∈ tuples V I) :
    ∃ A ∈ realsIn V, Has i x A ∧ ∃ a ∈ omitted i, Far (rel i) A a := by
  by_contra! hn
  refine (S.omits i hi).not_point ⟨_, S.val hi hx, fun a ha A hA h ha' hA' ↦ ?_⟩
  exact hn A hA hA' a ha' ((S.far hi).symm ha hA h)

theorem has_omega (hi : i ∈ I) (hx : x ∈ tuples V I) : Has i x ZFSet.omega := by
  obtain ⟨A, hA, h, -⟩ := S.has_far_omitted hi hx
  exact (S.ultra hi hx).up h omega_reals (sub_omega hA)

theorem within_omega (hi : i ∈ I) (hx : x ∈ tuples V I) : Within V i x ZFSet.omega := by
  obtain ⟨A, hA, -, a, ha, h⟩ := S.has_far_omitted hi hx
  refine ⟨_, omega_reals, S.has_omega hi hx, ?_⟩
  have he : co ZFSet.omega.{u} = ∅ := ZFSet.ext fun n ↦ by simp [mem_co]
  rw [he]
  exact far_empty_of_far (S.far hi) hA (S.sub_omitted i hi ha) h

theorem disjoint (hi : i ∈ I) (hx : x ∈ tuples V I) (h : Has i x A) : ¬ Has i x (co A) := by
  intro hn
  obtain ⟨n, hn⟩ := (S.ultra hi hx).nonempty ((S.ultra hi hx).inter h hn)
  exact (mem_co.mp (ZFSet.mem_inter.mp hn).2).2 (ZFSet.mem_inter.mp hn).1

theorem shrink_slice (hi : i ∈ I) (hiv : i ∈ v) (hx : x ∈ tuples V I)
    (hA : A ∈ realsIn V) (h : Within V i x A) :
    ∃ W ∈ opens V I v, x ∈ W ∧ closure V I v W ⊆ slice V I i A := by
  obtain ⟨B, hB, hAB, h⟩ := S.smaller hi hA h
  obtain ⟨C, hC, hBC, h⟩ := S.smaller hi hB h
  refine ⟨_, slice_open S.mem hi hiv hC, mem_slice.mpr ⟨hx, h⟩, fun y hy ↦ ?_⟩
  obtain ⟨hy, hc⟩ := mem_closure.mp hy
  refine mem_slice.mpr ⟨hy, B, hB, ?_, hAB⟩
  refine ((S.ultra hi hy).ultra hB).resolve_right fun hn ↦ ?_
  have hw : Within V i y (co C) :=
    ⟨_, co_mem hB, hn, by rw [co_co (sub_omega hC)]; exact (S.far hi).symm (co_mem hB) hC hBC⟩
  obtain ⟨z, hz, hw⟩ := hc _ (slice_open S.mem hi hiv (co_mem hC)) (mem_slice.mpr ⟨hy, hw⟩)
  obtain ⟨hz, hz'⟩ := mem_slice.mp hz
  exact S.disjoint hi hz (S.has_of_within hi hz hC hz')
    (S.has_of_within hi hz (co_mem hC) (mem_slice.mp hw).2)

theorem regular (hU : U ∈ opens V I v) (hx : x ∈ U) :
    ∃ W ∈ opens V I v, x ∈ W ∧ closure V I v W ⊆ U := by
  have ht := ((mem_opens S.mem).mp hU).2.1 hx
  obtain ⟨b, hb, hv, hm, h⟩ := ((mem_opens S.mem).mp hU).2.2 x hx
  suffices ∃ W ∈ opens V I v, x ∈ W ∧ ∀ y ∈ closure V I v W, Meets V b y by
    obtain ⟨W, hw, hx, h'⟩ := this
    exact ⟨W, hw, hx, fun y hy ↦ h _ (mem_closure.mp hy).1 (h' y hy)⟩
  clear h
  revert hv hm
  refine fin_induction (prod_mem S.mem realsIn_mem) hb
    (P := fun b ↦ On v b → Meets V b x → ∃ W ∈ opens V I v, x ∈ W ∧
      ∀ y ∈ closure V I v W, Meets V b y)
    (fun _ _ ↦ ⟨_, opens_all S.mem, ht, fun _ _ _ hz ↦ (ZFSet.notMem_empty _ hz).elim⟩) ?_
  intro z hz b _ ih hv hm
  obtain ⟨i, hi, A, hA, rfl⟩ := ZFSet.mem_prod.mp hz
  have hiv : i ∈ v := by simpa using hv _ (ZFSet.mem_insert _ _)
  have ha : Within V i x A := by simpa using hm _ (ZFSet.mem_insert _ _)
  obtain ⟨W, hw, hxw, h⟩ := ih (fun _ hz ↦ hv _ (ZFSet.mem_insert_iff.mpr (.inr hz)))
    (fun _ hz ↦ hm _ (ZFSet.mem_insert_iff.mpr (.inr hz)))
  obtain ⟨T, ho, hxt, h'⟩ := S.shrink_slice hi hiv ht hA ha
  refine ⟨_, opens_inter S.mem hw ho, ZFSet.mem_inter.mpr ⟨hxw, hxt⟩, fun y hy z hz ↦ ?_⟩
  rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
  · simpa using (mem_slice.mp (h' (closure_mono (T := W ∩ T)
      (fun _ h ↦ (ZFSet.mem_inter.mp h).2) hy))).2
  · exact h y (closure_mono (T := W ∩ T) (fun _ h ↦ (ZFSet.mem_inter.mp h).1) hy) z hz

/-- Remove one coordinate from the description of a neighbourhood. -/
theorem split (hi : i ∈ I) (hU : U ∈ opens V I (insert i v)) (hx : x ∈ U) :
    ∃ W ∈ opens V I v, x ∈ W ∧ ∃ A ∈ realsIn V, Within V i x A ∧
      ∀ y ∈ W, Has i y A → y ∈ U := by
  have ht := ((mem_opens S.mem).mp hU).2.1 hx
  obtain ⟨b, hb, hv, hm, h⟩ := ((mem_opens S.mem).mp hU).2.2 x hx
  suffices ∃ W ∈ opens V I v, x ∈ W ∧ ∃ A ∈ realsIn V, Within V i x A ∧
      ∀ y ∈ W, Has i y A → Meets V b y by
    obtain ⟨W, hw, hx, A, ha, h', h''⟩ := this
    exact ⟨W, hw, hx, A, ha, h', fun y hy he ↦ h y (((mem_opens S.mem).mp hw).2.1 hy)
      (h'' y hy he)⟩
  clear h
  revert hv hm
  refine fin_induction (prod_mem S.mem realsIn_mem) hb
    (P := fun b ↦ On (insert i v) b → Meets V b x → ∃ W ∈ opens V I v, x ∈ W ∧
      ∃ A ∈ realsIn V, Within V i x A ∧ ∀ y ∈ W, Has i y A → Meets V b y)
    (fun _ _ ↦ ⟨_, opens_all S.mem, ht, _, omega_reals, S.within_omega hi ht,
      fun _ _ _ _ hz ↦ (ZFSet.notMem_empty _ hz).elim⟩) ?_
  intro z hz b _ ih hv hm
  obtain ⟨j, hj, A, hA, rfl⟩ := ZFSet.mem_prod.mp hz
  have hjv : j ∈ insert i v := by simpa using hv _ (ZFSet.mem_insert _ _)
  have ha : Within V j x A := by simpa using hm _ (ZFSet.mem_insert _ _)
  obtain ⟨W, hw, hxw, B, hB, hb, h⟩ := ih
    (fun _ hz ↦ hv _ (ZFSet.mem_insert_iff.mpr (.inr hz)))
    (fun _ hz ↦ hm _ (ZFSet.mem_insert_iff.mpr (.inr hz)))
  rcases ZFSet.mem_insert_iff.mp hjv with rfl | hjv
  · obtain ⟨C, hC, hf, hc⟩ := S.smaller hj hA ha
    refine ⟨W, hw, hxw, _, inter_reals hB hC, S.within_inter hj ht hB hC hb hc,
      fun y hy he z hz ↦ ?_⟩
    have hu := S.ultra hj (((mem_opens S.mem).mp hw).2.1 hy)
    rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
    · simp only [fst_pair, snd_pair]
      exact ⟨C, hC, hu.up he hC (fun _ h ↦ (ZFSet.mem_inter.mp h).2), hf⟩
    · exact h y hy (hu.up he hB (fun _ h ↦ (ZFSet.mem_inter.mp h).1)) z hz
  · refine ⟨_, opens_inter S.mem hw (slice_open S.mem hj hjv hA),
      ZFSet.mem_inter.mpr ⟨hxw, mem_slice.mpr ⟨ht, ha⟩⟩, B, hB, hb, fun y hy he z hz ↦ ?_⟩
    rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
    · simpa using (mem_slice.mp (ZFSet.mem_inter.mp hy).2).2
    · exact h y (ZFSet.mem_inter.mp hy).1 he z hz

end System

end TopologyByExample.Forcing.CompactPoints.Joint
