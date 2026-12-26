/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Pure.Rules
public import TopologyByExample.Forcing.Capture.Iteration.Pure.Complement

/-!
# Fusion through open subsets of successive prefixes

Suppose an open subset is given at each cut. If a condition matches the
guide on a segment and its prefix is compatible with the earlier open,
require that some refinement belongs to the later open. Pure decisions
then rule out a negative answer to the later event. Fusion gives a
single condition ensuring that all the projected generics along a
prescribed sequence meet their respective opens.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan

open TransitiveModel CaptureEvents

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {i j k f δ s x p w : ZFSet.{u}} {K : C.Iter f δ} {G : Set ZFSet.{u}}

/-- Pure decisions between proper cuts extending a fixed starting point. -/
def AnswersBelow (K : C.Iter f δ) (i : ZFSet.{u}) :=
  ∀ k, ∀ hk : k ∈ δ, ∀ j, ∀ J : C.Iter f j, i ⊆ j → j ⊆ k → Answers J (K.stage k hk)

/-- Single steps suffice for the hypothesis on proper cuts. -/
theorem Mixing.answersBelow (B : Mixing K) (hc : C.Sound f δ)
    (ho : ∀ j, ∀ J : C.Iter f (insert j j), i ⊆ j → insert j j ⊆ δ → Answers J.prev J) :
    AnswersBelow K i := by
  intro k hk j J hij hjk
  have h := K.ord.isTransitive k hk
  have b : Mixing (K.stage k hk) := fun _ hu ↦ B _ (h hu)
  exact b.answers_from J hjk (hc.cut h) fun ℓ L hjℓ hℓk ↦
    ho ℓ L (fun _ ha ↦ hjℓ (hij ha)) (fun _ ha ↦ h (hℓk ha))

/-- A uniformly definable open subset of the forcing at each proper cut above `i`. -/
structure CutRegions (K : C.Iter f δ) (i : ZFSet.{u}) where
  /-- The first argument is the cut, the second is a condition. -/
  holds : ZFSet.{u} → ZFSet.{u} → Prop
  definable : Definable2 M.carrier holds
  down : ∀ j, ∀ hj : j ∈ δ, i ⊆ j → ∀ ⦃p q⦄, (K.stage j hj).poset.Le p q →
    holds j q → holds j p

namespace CutRegions

variable (R : CutRegions K i)

/-- Every matching continuation compatible at its starting cut can be refined
into the next open. -/
def Progresses (s : ZFSet.{u}) : Prop :=
  ∀ j, ∀ hj : j ∈ δ, ∀ k, ∀ hk : k ∈ δ, i ⊆ j → j ⊆ k →
    ∀ p ∈ (K.stage j hj).poset.P, R.holds j p →
    ∀ a ∈ (K.stage k hk).poset.P, Matches j k s a C.indices →
      (K.stage j hj).poset.Compat p (restrict a j) →
        ∃ r, (K.stage k hk).poset.Le r a ∧ R.holds k r

private def event (j : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.prod (ZFSet.prod (ZFSet.sep (R.holds j) (C.pool j)) (C.tails j)) {∅}

private theorem at_event : At (R.event j) (ZFSet.pair p w) ∅ ↔
    (p ∈ C.pool j ∧ R.holds j p) ∧ w ∈ C.tails j := by
  rw [At, event, ZFSet.pair_mem_prod, ZFSet.pair_mem_prod, ZFSet.mem_sep,
    and_iff_left (ZFSet.mem_singleton.mpr rfl)]

private theorem event_mem : ∀ j ∈ M.carrier, R.event j ∈ M.carrier := by
  intro j hj
  exact prod_mem (prod_mem (sep_mem_of_definable (by zfdef [R.definable]) (C.pool_mem hj))
    (C.tails_internal _ hj)) (singleton_mem (empty_mem _))

private theorem event_def : Definable2 M.carrier (fun e j ↦ e = R.event j) := by
  have h : Definable2 M.carrier (fun e j ↦ ∀ z ∈ M.carrier, z ∈ e ↔
      ∃ p ∈ C.pool j, ∃ w ∈ C.tails j, R.holds j p ∧ z = ZFSet.pair (ZFSet.pair p w) ∅) := by
    zfdef [C.pool_def, C.pool_internal, C.tails_def, C.tails_internal, R.definable]
  refine h.of_iff fun ρ hρ ↦ ?_
  change _ ↔ ρ 0 = R.event (ρ 1)
  rw [internal_ext (hρ 0) (R.event_mem _ (hρ 1))]
  refine forall₂_congr fun z _ ↦ iff_congr Iff.rfl ⟨?_, ?_⟩
  · rintro ⟨p, hp, w, hw, hr, rfl⟩
    exact R.at_event.mpr ⟨⟨hp, hr⟩, hw⟩
  intro hz
  obtain ⟨a, ha, t, ht, rfl⟩ := ZFSet.mem_prod.mp hz
  obtain ⟨p, hp, w, hw, rfl⟩ := ZFSet.mem_prod.mp ha
  exact ⟨p, (ZFSet.mem_sep.mp hp).1, w, hw, (ZFSet.mem_sep.mp hp).2,
    by rw [ZFSet.mem_singleton.mp ht]⟩

private theorem code (hj : j ∈ δ) (hij : i ⊆ j) :
    Code (K.stage j hj).augmented {∅} (R.event j) := by
  have hm := (K.stage j hj).mem
  have hd : Definable1 M.carrier (R.holds j) := by zfdef [R.definable]
  refine region_code (singleton_mem (empty_mem _)) ⟨prod_mem
    (sep_mem_of_definable hd (C.pool_mem hm)) (C.tails_internal _ hm), ?_, ?_⟩
  · intro z hz
    obtain ⟨p, hp, w, hw, rfl⟩ := ZFSet.mem_prod.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨(ZFSet.mem_sep.mp hp).1, hw⟩
  intro a b hl ha
  obtain ⟨p, hp, w, -, rfl⟩ := ZFSet.mem_prod.mp ha
  obtain ⟨q, hq, y, hy, rfl⟩ := ZFSet.mem_prod.mp hl.mem_left
  exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sep.mpr
    ⟨hq, R.down j hj hij (prodPoset_le_iff.mp hl).1 (ZFSet.mem_sep.mp hp).2⟩, hy⟩

private theorem thread (H : Cuts M.carrier i δ x) :
    Thread K i x {∅} (fun n ↦ R.event (apply x n)) := by
  have hx := H.mem
  refine ⟨H, fun _ hn ↦ R.event_mem _ (apply_mem hx hn), ?_,
    fun n hn ↦ R.code (H.inside n hn) (H.lower hn)⟩
  zfdef [R.event_def, R.event_mem, apply_def (V := M.carrier), apply_internal (V := M.carrier)]

private theorem hit (hj : j ∈ δ) (hs : C.Pattern j s) (hc : C.Sound f δ)
    (hG : IsGeneric (K.stage j hj).poset G) (ha : (K.stage j hj).Seen s (R.event j) G ∅) :
    ∃ u ∈ G, R.holds j u := by
  obtain ⟨p, hp, w, -, -, h⟩ := ha.direct hG hs (hc.cut (K.ord.isTransitive _ hj))
    (empty_mem _) (R.event_mem _ (trans K.mem hj))
  exact ⟨p, hp, (R.at_event.mp h).1.2⟩

private theorem propagates (H : Cuts M.carrier i δ x) (hi : i ∈ δ)
    (hc : C.Sound f δ) (ha : AnswersBelow K i) (hs : C.Pattern i s) (hp : R.Progresses s) :
    (R.thread H).Propagates s ∅ := by
  intro n hn G hG h
  have hj := H.inside n hn
  have hk := H.inside _ (next_nat hn)
  have hij := H.lower hn
  have hjk := H.step n hn
  let J := K.stage _ hj
  let L := K.stage _ hk
  have hs' := hs.tail (trans K.mem hi) J.mem hij
  obtain ⟨p, hpg, hr⟩ := R.hit hj hs' hc hG h
  have hT := singleton_mem (empty_mem M.carrier)
  have ht : (∅ : ZFSet.{u}) ∈ ({∅} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
  have hE := R.code hk (H.lower (next_nat hn))
  refine (J.seen_rho L hjk hG hs' (hc.cut (K.ord.isTransitive _ hj)) hT ht hE.mem).mpr ?_
  rcases ha _ hk _ J hij hjk hs' hG hT ht hE with h | ⟨a, hA, hg, hm, b, hb, -, hf⟩
  · exact h
  obtain ⟨r, hl, hR⟩ := hp _ hj _ hk hij hjk p (hG.subset hpg) hr a hA hm
    (hG.toIsFilter.compat hpg hg)
  have hle := prodPoset_le_iff.mpr ⟨hl, ForcingPoset.Le.refl hb⟩
  exact (refutes_of_complement hE hf _ hle.mem_left hle
    (R.at_event.mpr ⟨⟨hl.mem_left, hR⟩, hb⟩)).elim

/-- Fuse a sequence of open requirements. Every generic through the resulting
condition meets the specified open at each projected cut. -/
theorem follow (B : Mixing K) (hc : C.Sound f δ) (ha : AnswersBelow K i)
    (hi : i ∈ δ) (H : Cuts M.carrier i δ x) (hs : C.Pattern i s) (hp : R.Progresses s)
    (hq : p ∈ (K.stage i hi).poset.P) (hr : R.holds i p) :
    ∃ r ∈ K.poset.P, restrict r i = p ∧ Matches i δ s r C.indices ∧
      ∀ G, IsGeneric K.poset G → r ∈ G → ∀ n ∈ ZFSet.omega,
        ∃ u ∈ C.project (apply x n) G, R.holds (apply x n) u := by
  let I := K.stage i hi
  have h₀ : I.Supported s (R.event (apply x ∅)) p ∅ := by
    rw [H.first]
    have hb : ∅ ∈ (C.sys.tail I.mem).P := (C.sys.tail I.mem).one_mem_P
    exact ⟨∅, hb, ZFSet.empty_subset _,
      (R.code hi (fun _ h ↦ h)).forces (R.at_event.mpr ⟨⟨hq, hr⟩, hb⟩)⟩
  obtain ⟨r, hR, he, hm, -, h⟩ := B.follow I (K.ord.isTransitive _ hi) (R.thread H) hc
    (singleton_mem (empty_mem _)) (ZFSet.mem_singleton.mpr rfl) hs (empty_mem _)
    (ZFSet.empty_subset _) isCountableIn_empty hq h₀ (R.propagates H hi hc ha hs hp)
  refine ⟨r, hR, he, hm, fun G hG hg n hn ↦ ?_⟩
  have hj := H.inside n hn
  exact R.hit hj (hs.tail I.mem (trans K.mem hj) (H.lower hn)) hc
    (K.project_generic (K.stage _ hj) (K.ord.isTransitive _ hj) hG) (h G hG hg n hn)

end CutRegions

end TopologyByExample.Forcing.CaptureIteration.Plan
