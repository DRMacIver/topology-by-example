/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.NormalCodeGuards
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.Theorems.SparseTwin059

/-!
# Burke's covering question and Watson's implication

The well-order gives a point-countable cover. In a precise locally finite refinement,
a point with zero inputs on a countable model would belong to infinitely many members.
The same construction addresses Watson's question, also answered by Balogh's Dowker
space in *Dowker spaces and paracompactness questions* (2001).

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Resolved.CodedSpaces

/-- Separation by real coordinates implies the singleton separation axiom. -/
theorem System.t1 {c : Config} (s : System c)
    (h : ∀ x y, x ≠ y → ∃ i, (s.k i x).1 ≠ (s.k i y).1) : @T1Space Pt s.space := by
  let := s.space
  classical
  apply t1Space_iff_exists_open.mpr
  intro x y hne
  obtain ⟨i, hi⟩ := h x y hne
  have hc : Continuous (fun z => (s.k i z).1) := coord_cont _ _
  exact ⟨_, isClosed_singleton.isOpen_compl.preimage hc, hi, fun hn => hn rfl⟩

/-- All discrete families are separated when every partial labelling is allowed. -/
theorem System.collectionwise {c : Config} (s : System c) (hp : ∀ f, c.permit f) :
    @IsCollectionwiseNormal Pt s.space := by
  let := s.space
  classical
  intro ι F hc hd
  have unique {i j : ι} {x} (hi : x ∈ F i) (hj : x ∈ F j) : i = j := by
    obtain ⟨W, _, hx, h⟩ := hd x
    exact h i j ⟨x, hx, hi⟩ ⟨x, hx, hj⟩
  let r (i : ι) : Pt := if h : (F i).Nonempty then h.choose else Classical.arbitrary _
  have hr (i : ι) (h : (F i).Nonempty) : r i ∈ F i := by
    simp only [r, dite_eq_left h]
    exact h.choose_spec
  let f (x : Pt) := if h : ∃ i, x ∈ F i then some (r h.choose) else none
  have hf {i : ι} {x} (hx : x ∈ F i) : f x = some (r i) := by
    have he : ∃ j, x ∈ F j := ⟨i, hx⟩
    rw [show f x = some (r he.choose) from dite_eq_left he, unique he.choose_spec hx]
  have hg : guarded s.space f := by
    intro x
    obtain ⟨W, hw, hx, h⟩ := hd x
    by_cases he : ∃ i, (W ∩ F i).Nonempty
    · obtain ⟨i, hi⟩ := he
      let V := if x ∈ F i then W else W ∩ (F i)ᶜ
      have ho : IsOpen V := by
        unfold V
        split
        · exact hw
        · exact hw.inter (hc i).isOpen_compl
      have hm : x ∈ V := by by_cases ht : x ∈ F i <;> simp [V, hx, ht]
      refine ⟨V, ho, hm, fun y hy j hj => ?_⟩
      have hyW : y ∈ W := by
        unfold V at hy
        split at hy
        · exact hy
        · exact hy.1
      unfold f at hj
      split at hj
      next e =>
        have eq := h _ i ⟨y, hyW, e.choose_spec⟩ hi
        have hym : y ∈ F i := eq ▸ e.choose_spec
        have hxm : x ∈ F i := by
          by_contra hn
          exact (show y ∈ W ∩ (F i)ᶜ by simpa [V, hn] using hy).2 hym
        exact (hf hxm).trans ((hf hym).symm.trans (show f y = some j from by
          simp only [f, dite_eq_left e]; exact hj))
      · contradiction
    · refine ⟨W, hw, hx, fun y hy j hj => ?_⟩
      unfold f at hj
      split at hj
      next e => exact (he ⟨_, y, hy, e.choose_spec⟩).elim
      · contradiction
  obtain ⟨a, ha⟩ := s.separates f (hp f) hg
  refine ⟨fun i => {x | (F i).Nonempty ∧ (s.k a x).2 = some (r i)}, ?_, ?_⟩
  · intro i
    refine ⟨isOpen_const.and (discrete_open _ _ _), fun x hx => ⟨⟨x, hx⟩, ?_⟩⟩
    rw [s.value, ha]
    simp [evaluate, hf hx]
  · intro i j hij
    refine disjoint_left.mpr fun x hi hj => hij (unique (hr i hi.1) ?_)
    rw [Option.some.inj (hi.2.symm.trans hj.2)]
    exact hr j hj.1

/-- The initial segment restriction for Burke's space. -/
def burke : Config where
  preset y x := if x = y then some 1 else if x < y then some 0 else none
  permit _ := True
  cuts := False

namespace Burke

variable (s : System burke)

/-- The point-countable cover. -/
def O (y : Pt) := {x | 0 < (s.k (b y) x).1}

/-- Each member of the distinguished cover is open. -/
theorem openO (y : Pt) : IsOpen[s.space] (O s y) := by
  let := s.space
  exact (coord_cont s.k (b y)).isOpen_preimage _ isOpen_Ioi

/-- Each point belongs to the member bearing its name. -/
theorem self (y : Pt) : y ∈ O s y := by
  simp [O, s.base_val, burke]

/-- The coordinate at the later of two points separates them. -/
theorem t1 : @T1Space Pt s.space := by
  apply s.t1
  intro x y h
  rcases lt_or_gt_of_ne h with h | h
  · exact ⟨b y, by simp [s.base_val, burke, h.ne, h]⟩
  · exact ⟨b x, by simp [s.base_val, burke, h.ne, h]⟩

/-- Intersect the distinguished cover with one chosen neighbourhood per point. -/
theorem metaLindelof : @IsMetaLindelof Pt s.space := by
  let := s.space
  classical
  intro U ho hu
  choose V hv hx using fun x : Pt => mem_sUnion.mp (show x ∈ ⋃₀ U by rw [hu]; trivial)
  refine ⟨Pt, fun y => O s y ∩ V y, ?_, fun y =>
    ⟨(openO s y).inter (ho _ (hv y)), V y, hv y, inter_subset_right⟩,
    iUnion_eq_univ_iff.mpr fun y => ⟨y, self s y, hx y⟩⟩
  intro x
  refine ((base_countable x).insert x).mono ?_
  intro y hy
  by_cases e : x = y
  · exact Or.inl e.symm
  right
  have hp : 0 < (s.k (b y) x).1 := hy.1
  rw [s.base_val] at hp
  by_cases h : x < y
  · simp [burke, e, h] at hp
  · exact ne_of_gt (by simpa [burke, e, h] using hp)

/-- A locally finite precise refinement contradicts simultaneous lifting. -/
theorem nonpara : ¬ @ParacompactSpace Pt s.space := by
  let := s.space
  classical
  intro h
  obtain ⟨V, ho, hv, hf, hsub⟩ := precise_refinement (O s) (openO s)
    (iUnion_eq_univ_iff.mpr fun y => ⟨y, self s y⟩)
  choose l hl using iUnion_eq_univ_iff.mp hv
  have hn : ¬burke.cuts := id
  obtain ⟨F, hg, he⟩ := s.guards hn univ (fun y => V (l y)) (fun y => ho _) hl l
  let w := Classical.arbitrary Pt
  obtain ⟨d, hd⟩ := s.scheme hn F univ hg.toReady {b w} (countable_singleton _)
  obtain ⟨z, _, hz, hp, hm⟩ := d.zero none (b ⁻¹' d.C) (d.count.preimage b_inj)
  have clear (y : Pt) (hy : b y ∈ d.C) : burke.preset y z = none := by
    have h' := hz y hy
    simp [burke, h'.ne', h'.not_gt]
  have gen : d.Generic z := ⟨fun _ hi => Or.inl fun y e => clear y (e ▸ hi), hp⟩
  have small := hg.small d gen (mem_univ _) fun i hi => congrArg Prod.snd (hm i hi)
  have hlab : b (F.label (b w) z) ∉ d.M := by
    rw [(he w z).1]
    intro hi
    have hpos : 0 < (s.k (b (l z)) z).1 := hsub _ (hl z)
    rw [s.base_val, clear _ (d.sub hi), hm _ hi] at hpos
    exact lt_irrefl _ hpos
  obtain ⟨y, hy, hcell⟩ := d.repeatAt hg.toReady (hd (mem_singleton _)) gen
    (by rw [hg.all]; trivial) hlab (fun i _ => small i)
  apply infinite_range_of_injective hy
  refine (hf.point_finite z).subset ?_
  rintro _ ⟨n, rfl⟩
  change z ∈ V (F.label (b w) (y n))
  rw [(he w _).1]
  exact (he w _).2 (hcell n).2

end Burke

/-- Burke's space exists in ZFC. -/
theorem op0540 : PearlTopologyProceedings1.PearlNewClassicBurkeMetaLindelofCwnCpNonpara := by
  obtain ⟨s⟩ := system_exists burke
  let := s.space
  classical
  let := s.perfect
  exact ⟨Pt, s.space, Burke.t1 s, s.collectionwise (fun _ => trivial),
    countablyParacompactSpace_of_perfectlyNormalSpace, Burke.metaLindelof s, Burke.nonpara s⟩

/-- Watson's proposed implication fails for the same perfectly normal space. -/
theorem op2574 : ¬ Opit1SetTheoretic.WatsonMetaLindelofCwnParacompact := by
  obtain ⟨s⟩ := system_exists burke
  let := s.space
  classical
  let := s.perfect
  intro h
  exact Burke.nonpara s (h Pt (Burke.t1 s) inferInstance
    (s.collectionwise fun _ => trivial) (Burke.metaLindelof s))

end TopologyByExample.OpenProblems.Resolved.CodedSpaces
