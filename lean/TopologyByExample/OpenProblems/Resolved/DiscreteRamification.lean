/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
import TopologyByExample.OpenProblems.Resolved.DendriteBlowUp
import TopologyByExample.Theorems.DendriteFixed
import Mathlib.Tactic

/-!
# Dendrites that are contained in all their monotone preimages

If a dendrite `Y` is contained in every dendrite which has a monotone map onto `Y`, then the set
of ramification points of `Y` is discrete. For the proof all branch points of `Y` are blown up to
combs. The ramification points of the resulting dendrite are feet of teeth of these combs, and
these form a discrete set. The question is due to J. J. Charatonik; the answer was published by
E. P. Wright, *Monotone preimages of dendrites*, Topology and its Applications 156 (2009),
663–668. The proof here is independent of that paper, which was not consulted.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.DiscreteRamification

open Combs DendriteBlowUp Opit2Ch18To37

/-! ### Branch points -/

section Branch

variable {Y : Type} [TopologicalSpace Y]

/-- Three points in different components of the complement of `p`. -/
private def Tri (p : Y) (a : Fin 3 → Y) : Prop :=
  (∀ i, a i ≠ p) ∧ ∀ i j, i ≠ j → a j ∉ connectedComponentIn {p}ᶜ (a i)

/-- The points whose complement has at least three components. -/
private def branch (Y : Type) [TopologicalSpace Y] : Set Y := {p | ∃ a, Tri p a}

private theorem Tri.eq [T1Space Y] [ConnectedSpace Y] [LocallyConnectedSpace Y] {p q : Y}
    {a : Fin 3 → Y} (hp : Tri p a) (hq : Tri q a) : p = q := by
  by_contra hpq
  have key {i j : Fin 3} (hij : i ≠ j) (hi : q ∉ connectedComponentIn {p}ᶜ (a i))
      (hj : q ∉ connectedComponentIn {p}ᶜ (a j)) : False := by
    have h1 := (isPreconnected_insert (hp.1 i)).union p (mem_insert _ _) (mem_insert _ _)
      (isPreconnected_insert (hp.1 j))
    refine hq.2 i j hij (h1.subset_connectedComponentIn
      (Or.inl (Or.inr (mem_connectedComponentIn (hp.1 i)))) ?_
      (Or.inr (Or.inr (mem_connectedComponentIn (hp.1 j)))))
    rintro z hz rfl
    rcases hz with (h | h) | (h | h)
    · exact hpq h.symm
    · exact hi h
    · exact hpq h.symm
    · exact hj h
  have hex {i j : Fin 3} (hij : i ≠ j) (hi : q ∈ connectedComponentIn {p}ᶜ (a i)) :
      q ∉ connectedComponentIn {p}ᶜ (a j) := fun hj ↦ by
    refine hp.2 i j hij ?_
    rw [connectedComponentIn_eq hi, ← connectedComponentIn_eq hj]
    exact mem_connectedComponentIn (hp.1 j)
  by_cases h0 : q ∈ connectedComponentIn {p}ᶜ (a 0)
  · exact key (i := 1) (j := 2) (by decide) (hex (by decide) h0) (hex (by decide) h0)
  · by_cases h1 : q ∈ connectedComponentIn {p}ᶜ (a 1)
    · exact key (i := 0) (j := 2) (by decide) h0 (hex (by decide) h1)
    · exact key (i := 0) (j := 1) (by decide) h0 h1

private theorem countable_branch [T1Space Y] [ConnectedSpace Y] [LocallyConnectedSpace Y]
    [SeparableSpace Y] : (branch Y).Countable := by
  obtain ⟨p₀⟩ : Nonempty Y := inferInstance
  have hsub : branch Y ⊆ ⋃ s : Fin 3 → ℕ, {p | Tri p (denseSeq Y ∘ s)} := by
    rintro p ⟨a, ha, ha'⟩
    have h (i : Fin 3) := (denseRange_denseSeq Y).exists_mem_open
      (isOpen_comp (q := p) (y := a i)) ⟨a i, mem_connectedComponentIn (ha i)⟩
    choose s hs using h
    refine mem_iUnion.2 ⟨s, fun i ↦ connectedComponentIn_subset _ _ (hs i), fun i j hij h ↦
      ha' i j hij ?_⟩
    change denseSeq Y (s j) ∈ connectedComponentIn {p}ᶜ (denseSeq Y (s i)) at h
    rw [← connectedComponentIn_eq (hs i)] at h
    rw [connectedComponentIn_eq h, ← connectedComponentIn_eq (hs j)]
    exact mem_connectedComponentIn (ha j)
  refine (countable_iUnion fun s ↦ ?_).mono hsub
  exact Set.Subsingleton.countable fun p hp q hq ↦ Tri.eq hp hq

end Branch

/-! ### Ramification points -/

/-- If among any three points other than `x` two are in a connected set without `x`, then `x` is
not a ramification point of the dendrite. -/
private theorem not_ram {X : Type} [TopologicalSpace X] (hX : DendriteSpace X) {x : X}
    (h : ∀ a : Fin 3 → X, (∀ i, a i ≠ x) → ∃ i j, i ≠ j ∧ ∃ K : Set X, IsPreconnected K ∧ x ∉ K ∧
      a i ∈ K ∧ a j ∈ K) : ¬ IsRamificationPoint x := by
  rintro ⟨e, he, hee⟩
  obtain ⟨hcomp, hmetr, hconn, hlc, hcircle⟩ := hX
  let := metrizableSpaceMetric X
  have : LocallyPathConnectedSpace X := LocallyConnectedPaths.locallyPathConnectedSpace
  have : InjectivelyPathConnectedSpace X := Peano.injectivelyPathConnectedSpace
  obtain ⟨i, j, hij, K, hK, hxK, hi, hj⟩ := h (fun i ↦ e i 1) fun i h1 ↦
    one_ne_zero ((he i).1.injective (h1.trans (he i).2.symm))
  have hr (i) : IsPreconnected (range (e i)) := isPreconnected_range (he i).1.continuous
  have hcl (i) : IsClosed (range (e i)) := (isCompact_range (he i).1.continuous).isClosed
  have h1 := hcircle.isPreconnected_inter hK ((hr i).union x
    (show x ∈ range (e i) from ⟨0, (he i).2⟩) (show x ∈ range (e j) from ⟨0, (he j).2⟩) (hr j))
  obtain ⟨z, hz, hz'⟩ := isPreconnected_closed_iff.1 h1 _ _ (hcl i) (hcl j) (fun z hz ↦ hz.2)
    ⟨_, ⟨hi, Or.inl ⟨1, rfl⟩⟩, ⟨1, rfl⟩⟩ ⟨_, ⟨hj, Or.inr ⟨1, rfl⟩⟩, ⟨1, rfl⟩⟩
  rw [hee i j hij] at hz'
  exact hxK (hz' ▸ hz.1)

variable {Y : Type} [TopologicalSpace Y] [CompactSpace Y] [MetrizableSpace Y] [ConnectedSpace Y]
  [LocallyConnectedSpace Y] {d : ℕ → Y}

/-- Points which are not over blown-up points are not ramification points. -/
private theorem mem_of_ram (hY : NoSimpleClosedCurve Y) {x : BlowUp (branch Y) d}
    (hx : IsRamificationPoint x) : proj _ d x ∈ branch Y := by
  by_contra hxP
  refine not_ram (dendriteSpace_blowUp hY ?_) (fun a ha ↦ ?_) hx
  · let := metrizableSpaceMetric Y
    exact countable_branch
  have hne (i) : proj _ d (a i) ≠ proj _ d x := fun h ↦
    ha i (ext_of h fun p hp ↦ absurd (h ▸ hp ▸ p.property) hxP)
  have h1 : ¬ Tri (proj _ d x) fun i ↦ proj _ d (a i) := fun h ↦ hxP ⟨_, h⟩
  unfold Tri at h1
  push Not at h1
  obtain ⟨i, j, hij, h2⟩ := h1 hne
  refine ⟨i, j, hij, _, isPreconnected_preimage isPreconnected_connectedComponentIn,
    fun h ↦ ?_, mem_connectedComponentIn (hne i), h2⟩
  have h3 : proj _ d x ∈ connectedComponentIn {proj _ d x}ᶜ (proj _ d (a i)) := h
  exact connectedComponentIn_subset _ _ h3 rfl

/-- A point of a comb whose complement is connected is not a ramification point. -/
private theorem not_ram_of_compl (hY : NoSimpleClosedCurve Y) (hd : DenseRange d)
    {x : BlowUp (branch Y) d} {p : branch Y} (hp : proj _ d x = p)
    (hw : IsPreconnected ({x.val.2 p}ᶜ : Set T)) (hne : ({x.val.2 p}ᶜ : Set T).Nonempty) :
    ¬ IsRamificationPoint x := by
  classical
  refine not_ram (dendriteSpace_blowUp hY ?_) fun a ha ↦ ?_
  · let := metrizableSpaceMetric Y
    exact countable_branch
  obtain ⟨i, j, hij, h⟩ := Fintype.exists_ne_map_eq_of_card_lt
    (fun i ↦ decide ((a i).val.2 p = x.val.2 p)) (by simp)
  refine ⟨i, j, hij, ?_⟩
  by_cases hi : (a i).val.2 p = x.val.2 p
  · have hj : (a j).val.2 p = x.val.2 p := by simpa [hi] using h
    have hnp {i} (hi : (a i).val.2 p = x.val.2 p) : proj _ d (a i) ≠ p := fun h ↦
      ha i (ext_of (h.trans hp.symm) fun q hq ↦ by
        obtain rfl : p = q := Subtype.ext (h.symm.trans hq)
        exact hi)
    have h1 := (a i).property p (hnp hi)
    have h2 := (a j).property p (hnp hj)
    have h3 := comp_eq hd (hnp hi) (hnp hj)
      (tip_injective (h1.symm.trans ((hi.trans hj.symm).trans h2)))
    refine ⟨_, isPreconnected_preimage (isPreconnected_connectedComponentIn (F := {p.val}ᶜ)
      (x := proj _ d (a i))), fun h ↦ connectedComponentIn_subset _ _ h hp,
      mem_connectedComponentIn (hnp hi), ?_⟩
    change proj _ d (a j) ∈ connectedComponentIn {p.val}ᶜ (proj _ d (a i))
    rw [h3]
    exact mem_connectedComponentIn (hnp hj)
  · have hj : (a j).val.2 p ≠ x.val.2 p := by simpa [hi] using h
    exact ⟨_, isPreconnected_part hY (p := p) isPreconnected_univ (mem_univ _) hw hne,
      fun h ↦ h.2 rfl, ⟨mem_univ _, hi⟩, mem_univ _, hj⟩

omit [CompactSpace Y] [ConnectedSpace Y] [MetrizableSpace Y] [LocallyConnectedSpace Y] in
/-- A point over which the comb is locally an arc is not a ramification point. -/
private theorem not_ram_of_flat {P : Set Y} {x : BlowUp P d} {p : P} {W : Set T}
    (hW : IsOpen W) (hx : x.val.2 p ∈ W) (htip : ∀ i, tip i ∉ W) {g : T → ℝ} (hg : Continuous g)
    (hinj : InjOn g W) : ¬ IsRamificationPoint x := by
  have hz : Continuous fun x : BlowUp P d ↦ x.val.2 p :=
    (continuous_apply p).comp (continuous_snd.comp continuous_subtypeVal)
  refine not_isRamificationPoint (hW.preimage hz) hx (hg.comp hz) fun x₁ h₁ x₂ h₂ h ↦ ?_
  have hp {x : BlowUp P d} (hx : x.val.2 p ∈ W) : proj P d x = p := by
    by_contra h
    rw [x.property p h] at hx
    exact htip _ hx
  refine ext_of ((hp h₁).trans (hp h₂).symm) fun q hq ↦ ?_
  obtain rfl : p = q := Subtype.ext ((hp h₁).symm.trans hq)
  exact hinj h₁ h₂ h

/-- The upper ends of the teeth and the point `(0,0)` do not cut the comb. -/
private theorem isPreconnected_compl {w : T} (h : w.val.2 = φ w.val.1)
    (h' : 0 < φ w.val.1 ∨ w.val.1 = 0) : IsPreconnected ({w}ᶜ : Set T) := by
  rw [← IsInducing.subtypeVal.isPreconnected_image]
  have he : Subtype.val '' ({w}ᶜ : Set T) = {p | p ∈ Comb 0 1 φ ∧ p ≠ w.val} := by
    ext p
    constructor
    · rintro ⟨z, hz, rfl⟩
      exact ⟨z.property, fun h ↦ hz (Subtype.ext h)⟩
    · rintro ⟨h1, h2⟩
      exact ⟨⟨p, h1⟩, fun h ↦ h2 (congrArg Subtype.val h), rfl⟩
  rw [he]
  refine isPreconnected_of_down (fun p hp ↦ hp.1.2.1) (fun p hp y hy hyp ↦
    ⟨⟨hp.1.1, hy, hyp.trans hp.1.2.2⟩, fun h1 ↦ hp.2 ?_⟩) ?_
  · have h2 : p.1 = w.val.1 := (Prod.ext_iff.1 h1).1
    have h3 : y = w.val.2 := (Prod.ext_iff.1 h1).2
    refine Prod.ext h2 (le_antisymm ?_ (h3 ▸ hyp))
    rw [h, ← h2]; exact hp.1.2.2
  · rcases h' with h' | h'
    · convert! isPreconnected_Icc (a := (0 : ℝ)) (b := 1) using 1
      ext x
      refine ⟨fun hx ↦ hx.1.1, fun hx ↦ ⟨base_mem null_φ hx, fun h1 ↦ ?_⟩⟩
      have h2 : (0 : ℝ) = w.val.2 := congrArg Prod.snd h1
      rw [← h, ← h2] at h'
      exact lt_irrefl _ h'
    · convert! isPreconnected_Ioc (a := (0 : ℝ)) (b := 1) using 1
      ext x
      constructor
      · rintro ⟨h1, h2⟩
        refine ⟨lt_of_le_of_ne h1.1.1 fun h3 ↦ h2 (Prod.ext (h3.symm.trans h'.symm) ?_), h1.1.2⟩
        rw [h, h', φ_of_not fun ⟨n, hn⟩ ↦ (c_pos n).ne hn]
      · intro hx
        refine ⟨base_mem null_φ ⟨hx.1.le, hx.2⟩, fun h1 ↦ ?_⟩
        have h2 : x = w.val.1 := congrArg Prod.fst h1
        exact hx.1.ne (h'.symm.trans h2.symm)

/-- Ramification points of the blow-up are feet of teeth. -/
private theorem exists_foot (hY : NoSimpleClosedCurve Y) (hd : DenseRange d)
    {x : BlowUp (branch Y) d} (hx : IsRamificationPoint x) :
    ∃ p : branch Y, proj _ d x = p ∧ ∃ i, (x.val.2 p).val = (c i, 0) := by
  refine ⟨⟨_, mem_of_ram hY hx⟩, rfl, ?_⟩
  generalize hp : (⟨_, mem_of_ram hY hx⟩ : branch Y) = p
  have hp' : proj _ d x = p := congrArg Subtype.val hp
  by_contra! hfoot
  generalize hw : x.val.2 p = w at hfoot
  have h1 := w.property
  have hne : ({w}ᶜ : Set T).Nonempty := by
    by_cases h : w = tip 0
    · exact ⟨tip 1, fun h2 ↦ zero_ne_one (tip_injective (h.symm.trans h2.symm))⟩
    · exact ⟨tip 0, fun h2 ↦ h h2.symm⟩
  rcases h1.2.2.eq_or_lt with h | h
  · by_cases h' : 0 < φ w.val.1 ∨ w.val.1 = 0
    · exact not_ram_of_compl hY hd hp' (hw ▸ isPreconnected_compl h h') (hw ▸ hne) hx
    · push Not at h'
      have hs : 0 < w.val.1 := lt_of_le_of_ne h1.1.1 h'.2.symm
      obtain ⟨δ, hδ, hiso⟩ := φ_isolated hs
      have hz {z : T} (hz : |z.val.1 - w.val.1| < δ) : z.val.2 = 0 := by
        refine le_antisymm (z.property.2.2.trans ?_) z.property.2.1
        by_cases h2 : z.val.1 = w.val.1
        · rw [h2]; exact h'.1
        · exact (hiso _ h2 hz).le
      refine not_ram_of_flat (p := p) (W := {z | |z.val.1 - w.val.1| < δ})
        (isOpen_lt (by fun_prop) continuous_const) (by rw [hw]; simpa using hδ)
        (fun i hi ↦ (c_pos i).ne' (hz hi)) (g := fun z ↦ z.val.1) (by fun_prop)
        (fun z h2 z' h3 h4 ↦ Subtype.ext (Prod.ext h4 ((hz h2).trans (hz h3).symm))) hx
  · rcases h1.2.1.eq_or_lt with h0 | h0
    · have h2 : ∃ i, w.val.1 = c i := by
        by_contra h2
        rw [φ_of_not h2] at h
        linarith
      obtain ⟨i, hi⟩ := h2
      exact hfoot i (Prod.ext hi h0.symm)
    · obtain ⟨δ, hδ, hiso⟩ := null_φ.isolate w.val.1 (half_pos h0)
      have hz {z : T} (hz : |z.val.1 - w.val.1| < δ) (hz' : w.val.2 / 2 < z.val.2) :
          z.val.1 = w.val.1 := by
        by_contra h2
        linarith [hiso _ h2 hz, z.property.2.2]
      refine not_ram_of_flat (p := p)
        (W := {z | |z.val.1 - w.val.1| < δ ∧ w.val.2 / 2 < z.val.2 ∧ z.val.2 < φ w.val.1})
        ((isOpen_lt (by fun_prop) continuous_const).and
          ((isOpen_lt continuous_const (by fun_prop)).and
            (isOpen_lt (by fun_prop) continuous_const)))
        (by rw [hw]; exact ⟨by simpa using hδ, half_lt_self h0, h⟩)
        (fun i hi ↦ ?_) (g := fun z ↦ z.val.2) (by fun_prop)
        (fun z h2 z' h3 h4 ↦ Subtype.ext (Prod.ext
          ((hz h2.1 h2.2.1).trans (hz h3.1 h3.2.1).symm) h4)) hx
      have h2 : c i = w.val.1 := hz hi.1 hi.2.1
      have h3 : c i < φ w.val.1 := hi.2.2
      rw [← h2, φ_c] at h3
      exact lt_irrefl _ h3

/-- If a dendrite is contained in all dendrites which have a monotone map onto it, then its set
of ramification points is discrete. -/
public theorem op4209 : CharatonikMonotoneCopyPropertyDendriteDiscreteRamification := by
  intro Y _ hY hcopy
  right
  obtain ⟨hcomp, hmetr, hconn, hlc, hcircle⟩ := hY
  let := metrizableSpaceMetric Y
  let d := denseSeq Y
  have hd : DenseRange d := denseRange_denseSeq Y
  obtain ⟨e, he⟩ := hcopy (BlowUp (branch Y) d) (proj _ d)
    (dendriteSpace_blowUp hcircle countable_branch) isMonotoneMap_proj
  refine ⟨discreteTopology_subtype_iff.2 fun y hy ↦ ?_⟩
  obtain ⟨p, hp, i, hi⟩ := exists_foot hcircle hd (image_isRamificationPoint he hy)
  obtain ⟨δ, hδ, hiso⟩ := φ_isolated (c_pos i)
  rw [inf_principal_eq_bot, mem_nhdsWithin]
  have hz : Continuous fun y ↦ (e y).val.2 p := (continuous_apply p).comp
    (continuous_snd.comp (continuous_subtypeVal.comp he.continuous))
  refine ⟨{y' | |((e y').val.2 p).val.1 - c i| < δ ∧ ((e y').val.2 p).val.2 < c i},
    (isOpen_lt (by fun_prop) continuous_const).and (isOpen_lt (by fun_prop) continuous_const),
    ?_, ?_⟩
  · change |((e y).val.2 p).val.1 - c i| < δ ∧ ((e y).val.2 p).val.2 < c i
    rw [hi]; exact ⟨by simpa using hδ, c_pos i⟩
  · rintro y' ⟨⟨h1, h2⟩, hne⟩ hy'
    obtain ⟨p', hp', j, hj⟩ := exists_foot hcircle hd (image_isRamificationPoint he hy')
    have hc {j : ℕ} (h : |c j - c i| < δ) : j = i := by
      by_contra hji
      have := hiso _ (fun h ↦ hji (c_injective h)) h
      rw [φ_c] at this
      exact (c_pos j).ne' this
    have h3 : proj _ d (e y') = p := by
      by_contra h3
      rw [(e y').property p h3] at h1 h2
      have h4 := hc h1
      rw [h4] at h2
      exact lt_irrefl _ h2
    obtain rfl : p' = p := Subtype.ext (hp'.symm.trans h3)
    rw [hj] at h1
    obtain rfl := hc h1
    refine hne (he.injective (ext_of (h3.trans hp.symm) fun q hq ↦ ?_))
    obtain rfl : p' = q := Subtype.ext (h3.symm.trans hq)
    exact Subtype.ext (hj.trans hi.symm)

end TopologyByExample.OpenProblems.Resolved.DiscreteRamification
