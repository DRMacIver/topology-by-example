/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Build.Barriers

/-!
# Refining finite lists of neighbourhoods

Choose one smaller cylinder for each test, requiring all of them also to impose
the same restriction at the lower level. This leaves arbitrarily many available
witnesses inside that restriction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Build

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V] {a b t n A K R D F C U W d : ZFSet.{u}}

theorem finite_requests {α : Type*} {S : Set α} {X : ZFSet.{u}}
    {P : ZFSet.{u} → Prop} {Q : α → ZFSet.{u} → Prop} (hs : S.Finite) (hx : X ∈ V)
    (h : ∀ i ∈ S, ∃ y ∈ X, P y ∧ Q i y) :
    ∃ F ∈ finSubsetsIn V X, (∀ y ∈ F, P y) ∧ ∀ i ∈ S, ∃ y ∈ F, Q i y := by
  induction S, hs using Set.Finite.induction_on with
  | empty => exact ⟨∅, empty_mem_finSubsetsIn hx, by simp⟩
  | @insert i S _ _ ih =>
    obtain ⟨F, hf, hp, hq⟩ := ih fun j hj ↦ h j (.inr hj)
    obtain ⟨y, hy, hi, he⟩ := h i (.inl rfl)
    refine ⟨_, insert_mem_finSubsetsIn hx hy hf,
      fun _ hm ↦ (ZFSet.mem_insert_iff.mp hm).elim (fun e ↦ e ▸ hi) (hp _), fun j hj ↦ ?_⟩
    rcases hj with rfl | hj
    · exact ⟨_, ZFSet.mem_insert _ _, he⟩
    obtain ⟨z, hz, h⟩ := hq _ hj
    exact ⟨_, ZFSet.mem_insert_of_mem _ hz, h⟩

theorem cover_finite (ha : a ∈ V) (hD : D ⊆ a) {S : Set ZFSet.{u}} (hs : S.Finite) :
    ∃ F ∈ finSubsetsIn V a, ∀ x ∈ D, x ∈ S → x ∈ F := by
  obtain ⟨F, hf, he⟩ := exists_mem_finSubsetsIn ha (S := S ∩ {x | x ∈ D})
    (hs.subset Set.inter_subset_left) (fun _ h ↦ hD h.2)
  exact ⟨F, hf, fun x hx hy ↦ (he x).mpr ⟨hy, hx⟩⟩

theorem meet_centre (ht : Target a t) (hb : low t ∈ V) (hw : W ∈ basic V (low t))
    (hc : Hits (centre t) W) {x : ZFSet.{u}} (hx : x ∩ high t = pin t) : Hits x W :=
  (inter_hits (basic_support hb hw)).mp
    (show Hits (x ∩ low t) W from by rw [cut_eq hx ht.le]; exact hc)

theorem Stock.within (h : Stock V a K R t) (ht : Target a t) (ha : a ∈ V)
    (hm : t ∈ V) (hn : n ∈ ZFSet.omega) (hf : F ∈ finSubsetsIn V R)
    (hc : C ∈ finSubsetsIn V (basic V a)) (hw : W ∈ basic V (low t)) (hh : Hits (centre t) W) :
    ∃ D ∈ block t n, Visible K (low t) D ∧ ∀ U ∈ C, Meets K (high t) (pin t) U →
      ∀ S : Set ZFSet.{u}, S.Finite → ∃ d ∈ D, d ≠ centre t ∧ d ∉ S ∧
        Hits d W ∧ Free t F d ∧ Inside K (low t) d U := by
  let L := {U ∈ C | Meets K (high t) (pin t) U}
  have hb := low_mem hm
  have hba := basic_mem ha
  have hl : L.Finite := (finite_of_mem_finSubsetsIn hba hc).subset fun _ h ↦ h.1
  have hreq : ∀ U ∈ L, ∃ B ∈ basic V a, Meets K (high t) (pin t) B ∧
      ∀ y, Hits y B → Hits y U ∧ Hits y W := by
    rintro U ⟨hu, x, hx, he, hg⟩
    obtain ⟨B, hB, hhB, hB'⟩ := common ha (subset_of_mem_finSubsetsIn hba hc hu)
      (basic_mono hb ha ht.sub hw) hg (meet_centre ht hb hw hh he)
    exact ⟨B, hB, ⟨x, hx, he, hhB⟩, hB'⟩
  obtain ⟨G, hG, hp, hq⟩ := finite_requests hl hba hreq
  obtain ⟨D, hD, hv, hs⟩ := h n hn F hf G hG hp
  refine ⟨D, hD, hv, fun U hu he S hS ↦ ?_⟩
  obtain ⟨B, hB, hB'⟩ := hq _ ⟨hu, he⟩
  obtain ⟨A, hA, hA'⟩ := cover_finite (powersetIn_mem hb)
    (hv.power hb (trans (block_mem hm hn) hD)) hS
  obtain ⟨d, hd, hne, ho, hf, hi⟩ := hs B hB A hA
  have hh' : Inside K (low t) d W := fun y hy hey ↦ (hB' y (hi y hy hey)).2
  exact ⟨d, hd, hne, fun h ↦ ho (hA' _ hd h), hh'.hits hv hd (basic_support hb hw),
    hf, fun y hy hey ↦ (hB' y (hi y hy hey)).1⟩

/-- The selected point is near the centre in all tested lower-rank cylinders. -/
def Near (V : Set ZFSet.{u}) [TransitiveModel V] (t C d : ZFSet.{u}) : Prop :=
  ∀ U ∈ C, U ∈ basic V (low t) → Hits (centre t) U → Hits d U

theorem exists_restriction {I : ZFSet.{u}} (ha : a ∈ V) (hca : IsCountableIn V a)
    (h : Active V a K R) (hm : t ∈ V) (ht : Target a t) (hn : n ∈ ZFSet.omega)
    (hh : History I (pool V a) A) (hf : F ∈ finSubsetsIn V R)
    (hc : C ∈ finSubsetsIn V (basic V a)) :
    ∃ W ∈ basic V (low t), Hits (centre t) W ∧ ∀ d, d ≠ centre t → Hits d W →
      Apart t A d ∧ Spare V t A F n d ∧ Near V t C d := by
  have hb := low_mem hm
  obtain ⟨e, _, he⟩ := isCountableIn_of_subset hb ha ht.sub hca
  have hsp := late_spare ha hh hn he (finite_of_mem_finSubsetsIn h.mem hf) (fun r hr ↦
    have hr' := subset_of_mem_finSubsetsIn h.mem hf hr
    ⟨trans h.mem hr', h.sound r hr'⟩)
  have hp : Late fun k ↦ ∀ U ∈ C, U ∈ basic V (low t) → Hits (centre t) U →
      ∀ d, Hits d (disc (low t) e (centre t) k) → Hits d U := by
    refine late_fin (finite_of_mem_finSubsetsIn (basic_mem ha) hc) fun U _ ↦ ?_
    by_cases hu : U ∈ basic V (low t) ∧ Hits (centre t) U
    · exact (disc_refines hb he hu.1 hu.2).mono fun _ _ h _ _ ↦ h
    exact .of_all fun _ _ h₁ h₂ ↦ (hu ⟨h₁, h₂⟩).elim
  obtain ⟨k, hk, ⟨h₁, h₂⟩, h₃⟩ := (((late_apart ha hh he).and hsp).and hp).exists
  exact ⟨_, disc_mem hb he hk, hits_self, fun d hd hx ↦ ⟨h₁ d hd hx, h₂ d hx,
    fun U hu hw hh ↦ h₃ U hu hw hh d hx⟩⟩

end TopologyByExample.Forcing.SplittingLimit.Build
