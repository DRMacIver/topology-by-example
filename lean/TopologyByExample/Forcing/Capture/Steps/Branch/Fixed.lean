/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.Indexed
public import TopologyByExample.Forcing.Capture.Frame.Start.Fixed
public import TopologyByExample.Forcing.Capture.Iteration.Guides.Requested
public import TopologyByExample.Forcing.Capture.Steps.Branch.High

/-!
# Tree regions add no new countable sets of ground objects

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBranch

open TransitiveModel

open CaptureGuides

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
variable {Ω π α β γ k l a b n B C D E X Y U R S T p q r : ZFSet.{u}}

open CaptureVertices CaptureEvents

/-- An equality specifying the cone of a given node. -/
theorem cone_eq : R = cone Ω π α k ↔ R ⊆ nodes Ω ∧
    ∀ β ∈ Ω, ∀ l ∈ ZFSet.omega, ZFSet.pair β l ∈ R ↔ α ⊆ β ∧ down π β α l = k := by
  constructor
  · rintro rfl
    constructor
    · intro z hz
      obtain ⟨β, hβ, l, hl, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact node_iff.mpr ⟨hβ, hl⟩
    intro β hβ l hl
    exact mem_cone.trans ((and_iff_right hβ).trans (and_iff_right hl))
  rintro ⟨hs, hf⟩
  apply ZFSet.ext
  intro z
  constructor
  · intro hz
    obtain ⟨β, hβ, l, hl, rfl⟩ := ZFSet.mem_prod.mp (hs hz)
    exact mem_cone.mpr ⟨hβ, hl, (hf _ hβ _ hl).mp hz⟩
  intro hz
  obtain ⟨β, hβ, l, hl, rfl, h, he⟩ := ZFSet.mem_pairSep.mp hz
  exact (hf _ hβ _ hl).mpr ⟨h, ZFSet.mem_singleton.mp he⟩

/-- Cones are definable. -/
theorem def_cone (ho : Ω ∈ V) (hp : π ∈ V) :
    Definable3 V fun R α k ↦ R = cone Ω π α k := by
  have hn := nodes_mem ho
  have hd : Definable3 V fun R α k ↦ R ⊆ nodes Ω ∧
      ∀ β ∈ Ω, ∀ l ∈ ZFSet.omega, ZFSet.pair β l ∈ R ↔ α ⊆ β ∧ down π β α l = k := by
    unfold down
    zfdef [def_app, app_mem]
  exact hd.of_iff fun _ _ ↦ cone_eq.symm

variable {G : Set ZFSet.{u}} (L : Levels V Ω π)
include L

/-- The generic filter chooses a node on each level. -/
theorem generic_cone (hg : IsGeneric (order L) G) (ha : α ∈ Ω) :
    ∃ k ∈ ZFSet.omega, cone Ω π α k ∈ G := by
  have hP := (order L).P_mem
  have ha' := trans L.indices ha
  have hd : Definable1 V fun p ↦ ∃ k ∈ ZFSet.omega, ∃ q ∈ (order L).P,
      q = cone Ω π α k ∧ p ⊆ q := by zfdef [def_cone L.indices L.mem]
  obtain ⟨r, hr, ⟨k, hk, q, hq, rfl, hs⟩, -⟩ :=
    hg.meets_definable_denseBelow hg.one_mem hd fun p hp _ ↦ by
      obtain ⟨β, hb, l, hl, he⟩ := exists_cone L hp
      obtain ⟨γ, hγ, hag, hbg⟩ := L.two ha hb
      obtain ⟨n, hn, he'⟩ := L.onto _ hγ _ hb hbg _ hl
      have h1 := cone_le L (mem_cones L hb hl) (mem_cone.mpr ⟨hγ, hn, hbg, he'⟩)
      have h2 := mem_cones L ha (L.letter hγ ha hag hn)
      exact ⟨_, mem_cones L hγ hn, h1.trans he, _, L.letter hγ ha hag hn, _, h2, rfl,
        cone_sub L h2 (mem_cone.mpr ⟨hγ, hn, hag, rfl⟩)⟩
  exact ⟨_, hk, hg.upward hr hq ((le_order L).mpr ⟨hg.subset hr, hq, hs⟩)⟩

omit L

namespace Tall

variable (H : Tall V Ω π)
include H

/-- High cones decide the indicated countably many columns. -/
theorem decide_columns (hx : X ∈ V) (hc : IsCountableIn V X) (he : E ∈ V) :
    ∃ α ∈ Ω, ∀ β ∈ Ω, α ⊆ β → ∀ l ∈ ZFSet.omega, ∀ x ∈ X,
      CaptureEvents.Forces H.poset E (cone Ω π β l) x ∨ Refutes H.poset E (cone Ω π β l) x := by
  refine H.common hx hc (P := fun x p ↦ CaptureEvents.Forces H.poset E p x ∨ Refutes H.poset E p x)
    (by zfdef [def_forces H.poset, def_refutes H.poset]) ?_ ?_
  · intro x _ p hp
    by_cases h : CaptureEvents.Forces H.poset E p x
    · exact ⟨_, hp, .refl hp, .inl h⟩
    obtain ⟨q, hq, hl, hh⟩ := refute_of_not h
    exact ⟨_, hq, hl, .inr hh⟩
  intro x _ p q hl h
  exact h.imp (fun h ↦ h.mono hl) (fun h ↦ h.mono hl)

/-- An event on a countable domain has a ground value. -/
theorem old_eval (hg : IsGeneric H.poset G) (hx : X ∈ V) (hc : IsCountableIn V X)
    (he : Code H.poset X E) : eval X E G ∈ V := by
  obtain ⟨α, ha, hh⟩ := H.decide_columns hx hc he.mem
  obtain ⟨k, hk, hn⟩ := generic_cone H.levels hg ha
  have hq := trans H.poset.P_mem (hg.subset hn)
  have hE := he.mem
  have hd : Definable1 V fun x ↦ CaptureEvents.Forces H.poset E (cone Ω π α k) x := by
    zfdef [def_forces H.poset]
  have heq : eval X E G =
      ZFSet.sep (fun x ↦ CaptureEvents.Forces H.poset E (cone Ω π α k) x) X := by
    ext x
    rw [eval, ZFSet.mem_sep, ZFSet.mem_sep]
    refine and_congr_right fun hx' ↦ ⟨fun h ↦ ?_, fun h ↦ h.truth hE (trans hx hx') hg hn⟩
    exact (hh _ ha (fun _ h ↦ h) _ hk _ hx').resolve_right fun hf ↦
      hf.false he hg.toIsFilter hn h
  exact heq.symm ▸ sep_mem_of_definable hd hx

omit H in
/-- Region forcing preserves all countable subsets of ground sets. -/
theorem fixed {M : CTM.{u}} (H : Tall M.carrier Ω π) (hg : IsGeneric H.poset G) :
    CaptureStart.FixedCounts M.carrier (M.extend _ hg).carrier := by
  refine ⟨subset_genericExtension _ hg.one_mem, ?_⟩
  intro X hx A ha hs hc
  obtain ⟨B, hb, -, hbc, hh⟩ := cover H.ccc hg hx ha hs hc
  obtain ⟨E, he, rfl⟩ := read hg hb ha hh
  exact H.old_eval hg hb hbc he

end Tall


end TopologyByExample.Forcing.CaptureBranch
