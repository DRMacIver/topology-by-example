/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TwistedSpace
import Mathlib.Tactic.Ring

/-!
# The tournament of a twisted covering is open

Around two distinct points of the twisted covering the comparison is constant on a product of
neighbourhoods.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.OpenProblems.Resolved.TwistedCovering

open NodeSystem

namespace Twist

variable {T : Twist}

/-- The comparison is constant near a pair of points. -/
def Stable (u v : T.Point) : Prop :=
  ∃ U V : Set T.Point, IsOpen U ∧ IsOpen V ∧ u ∈ U ∧ v ∈ V ∧
    ∀ u' ∈ U, ∀ v' ∈ V, u' ≠ v' ∧ (Under u' v' ↔ Under u v)

theorem Stable.symm {u v : T.Point} (huv : u ≠ v) (h : Stable u v) : Stable v u := by
  obtain ⟨U, V, hU, hV, hu, hv, hc⟩ := h
  refine ⟨V, U, hV, hU, hv, hu, fun v' hv' u' hu' ↦ ⟨(hc u' hu' v' hv').1.symm, ?_⟩⟩
  rw [below_iff_not (hc u' hu' v' hv').1.symm, below_iff_not huv.symm, (hc u' hu' v' hv').2]

/-- Points of a basic neighbourhood. -/
theorem forall_nbhd {F : Set T.I} {y : T.Y} {p : ZMod 3} {P : T.Point → Prop} :
    (∀ u ∈ nbhd F y p, P u) ↔
      P (lim y p) ∧ ∀ j ∈ T.S y, j ∉ F → P (node j (p + T.h y j)) := by
  constructor
  · exact fun h ↦ ⟨h _ (lim_mem_nbhd _ _ _), fun j hj hF ↦ h _ (node_mem_nbhd.mpr ⟨hj, hF, rfl⟩)⟩
  · rintro ⟨h1, h2⟩ u (rfl | ⟨j, hj, rfl⟩)
    · exact h1
    · exact h2 j hj.1 hj.2

theorem node_ne_node {i j : T.I} (h : i ≠ j) (p q : ZMod 3) : node i p ≠ node j q := fun he ↦
  h (node_eq_node.mp he).1

/-- A point over a branch and a point over one of its nodes. -/
theorem stable_on {y : T.Y} {i : T.I} (hi : i ∈ T.S y) (p q : ZMod 3) :
    Stable (node i q) (lim y p) := by
  let F : Set T.I := {i} ∪ {j ∈ T.S y | (T.word j).length ≤ (T.word i).length}
  refine ⟨{node i q}, nbhd F y p, isOpen_node i q,
    isOpen_nbhd ((finite_singleton i).union ((T.branch y).finite_short _)) y p, rfl,
    lim_mem_nbhd _ _ _, ?_⟩
  rintro _ rfl
  rw [forall_nbhd]
  refine ⟨⟨node_ne_lim _ _ _ _, Iff.rfl⟩, fun j hj hjF ↦ ?_⟩
  have hij : i ≠ j := fun h ↦ hjF (Or.inl h.symm)
  refine ⟨node_ne_node hij _ _, ?_⟩
  have hl : (T.word i).length < (T.word j).length := not_le.mp fun h ↦ hjF (Or.inr ⟨hj, h⟩)
  obtain ⟨hn, hlab⟩ := ((T.branch y).related i hi j hj hij).resolve_right
    fun h ↦ absurd (T.word_lt i j h.1).2 hl.not_gt
  have h1 : near (T := T) (Sum.inl i) (Sum.inl j) := hn
  have h2 : near (T := T) (Sum.inl i) (Sum.inr y) := hi
  rw [node, node, lim, below_near h1, below_near h2]
  have : p + T.h y j - q - label (T := T) (Sum.inl i) (Sum.inl j) =
      p - q - label (T := T) (Sum.inl i) (Sum.inr y) := by
    change p + T.h y j - q - T.lab i j = p - q - -T.h y i
    rw [hlab]
    ring
  rw [this]

/-- A point over a branch and a point over a node outside the branch. -/
theorem stable_off {y : T.Y} {i : T.I} (hi : i ∉ T.S y) (p q : ZMod 3) :
    Stable (node i q) (lim y p) := by
  let F : Set T.I := {j ∈ T.S y | i ∈ T.pred j} ∪ (T.pred i : Set T.I) ∪
    {j ∈ T.S y | (T.word j).length ≤ (T.word i).length}
  have hF : F.Finite := (((T.branch y).finite_pred i hi).union (T.pred i).finite_toSet).union
    ((T.branch y).finite_short _)
  refine ⟨{node i q}, nbhd F y p, isOpen_node i q, isOpen_nbhd hF y p, rfl,
    lim_mem_nbhd _ _ _, ?_⟩
  rintro _ rfl
  rw [forall_nbhd]
  refine ⟨⟨node_ne_lim _ _ _ _, Iff.rfl⟩, fun j hj hjF ↦ ?_⟩
  have hij : i ≠ j := fun h ↦ hi (h ▸ hj)
  refine ⟨node_ne_node hij _ _, ?_⟩
  have hl : (T.word i).length < (T.word j).length := not_le.mp fun h ↦ hjF (Or.inr ⟨hj, h⟩)
  have h1 : ¬near (T := T) (Sum.inl i) (Sum.inl j) := fun h ↦ hjF (Or.inl (Or.inl ⟨hj, h⟩))
  have h2 : ¬near (T := T) (Sum.inl j) (Sum.inl i) := fun h ↦ hjF (Or.inl (Or.inr h))
  have h3 : ¬near (T := T) (Sum.inl i) (Sum.inr y) := hi
  have h4 : ¬near (T := T) (Sum.inr y) (Sum.inl i) := id
  rw [node, node, lim, below_far (Sum.inl_injective.ne hij) h1 h2, below_far Sum.inl_ne_inr h3 h4]
  -- the first difference between the words of `i` and of the branch
  have hex : ∃ m, digit (T := T) (Sum.inl i) m ≠ digit (Sum.inr y) m := by
    refine ⟨(T.word i).length, ?_⟩
    simp only [digit, lt_irrefl, dite_false]
    split <;> decide
  classical
  have hle : Nat.find hex ≤ (T.word i).length := Nat.find_min' hex (by
    simp only [digit, lt_irrefl, dite_false]
    split <;> decide)
  exact prec_congr (fun k hk ↦ not_not.mp (Nat.find_min hex hk)) (Nat.find_spec hex)
    (fun _ _ ↦ rfl) fun k hk ↦ digit_eq hj ((hk.trans hle).trans_lt hl)

/-- Points over two different branches. -/
theorem stable_lim {y y' : T.Y} (h : y ≠ y') (p q : ZMod 3) : Stable (lim y p) (lim y' q) := by
  classical
  have hex := exists_diff h
  set m := Nat.find hex with hm
  have hmin (k) (hk : k < m) : T.x y k = T.x y' k := not_not.mp (Nat.find_min hex hk)
  have hdiff : T.x y m ≠ T.x y' m := Nat.find_spec hex
  have hdd : digit (T := T) (Sum.inr y) m ≠ digit (T := T) (Sum.inr y') m := by
    simp only [digit]
    cases hy : T.x y m <;> cases hy' : T.x y' m <;> simp_all
  have hdeq (k) (hk : k < m) : digit (T := T) (Sum.inr y) k = digit (T := T) (Sum.inr y') k := by
    simp only [digit, hmin k hk]
  let F (z : T.Y) : Set T.I := {j ∈ T.S z | (T.word j).length ≤ m}
  have hlong {z : T.Y} {j : T.I} (hj : j ∈ T.S z) (hjF : j ∉ F z) : m < (T.word j).length :=
    not_le.mp fun h ↦ hjF ⟨hj, h⟩
  -- nodes whose words disagree at `m` are not near each other
  have hnear {i j : T.I} (hi : m < (T.word i).length) (hj : m < (T.word j).length)
      (hij : (T.word i)[m] ≠ (T.word j)[m]) : ¬near (T := T) (Sum.inl i) (Sum.inl j) := fun hp ↦
    hij ((T.word_lt j i hp).1.getElem hi)
  refine ⟨nbhd (F y) y p, nbhd (F y') y' q, isOpen_nbhd ((T.branch y).finite_short m) y p,
    isOpen_nbhd ((T.branch y').finite_short m) y' q, lim_mem_nbhd _ _ _, lim_mem_nbhd _ _ _, ?_⟩
  have hne0 : (Sum.inr y : T.I ⊕ T.Y) ≠ Sum.inr y' := by simpa using h
  have hbase : Under (lim y p) (lim y' q) ↔ prec (T := T) (Sum.inr y) (Sum.inr y') :=
    below_far hne0 id id
  rw [forall_nbhd]
  simp only [forall_nbhd]
  refine ⟨⟨⟨fun hc ↦ hne0 (congrArg Prod.fst hc), trivial⟩, fun j hj hjF ↦
    ⟨(node_ne_lim _ _ _ _).symm, ?_⟩⟩, fun i hi hiF ↦ ⟨⟨node_ne_lim _ _ _ _, ?_⟩,
    fun j hj hjF ↦ ?_⟩⟩
  · have hl := hlong hj hjF
    have hw := (T.branch y').word_eq j hj m hl
    have hjy : ¬near (T := T) (Sum.inl j) (Sum.inr y) := fun hc ↦ hdiff
      (((T.branch y).word_eq j hc m hl).symm.trans hw)
    rw [hbase, node, lim, below_far Sum.inr_ne_inl id hjy]
    exact prec_congr hdeq hdd (fun _ _ ↦ rfl) fun k hk ↦ digit_eq hj (hk.trans_lt hl)
  · have hl := hlong hi hiF
    have hw := (T.branch y).word_eq i hi m hl
    have hiy : ¬near (T := T) (Sum.inl i) (Sum.inr y') := fun hc ↦ hdiff
      (hw.symm.trans ((T.branch y').word_eq i hc m hl))
    rw [hbase, node, lim, below_far Sum.inl_ne_inr hiy id]
    exact prec_congr hdeq hdd (fun k hk ↦ digit_eq hi (hk.trans_lt hl)) fun _ _ ↦ rfl
  · have hl := hlong hi hiF
    have hl' := hlong hj hjF
    have hw : (T.word i)[m] ≠ (T.word j)[m] := by
      rw [(T.branch y).word_eq i hi m hl, (T.branch y').word_eq j hj m hl']
      exact hdiff
    have hij : i ≠ j := by
      rintro rfl
      exact hw rfl
    refine ⟨node_ne_node hij _ _, ?_⟩
    rw [hbase, node, node, below_far (Sum.inl_injective.ne hij) (hnear hl hl' hw)
      (hnear hl' hl hw.symm)]
    exact prec_congr hdeq hdd (fun k hk ↦ digit_eq hi (hk.trans_lt hl))
      fun k hk ↦ digit_eq hj (hk.trans_lt hl')

/-- Points of two consecutive sheets over one branch. -/
theorem stable_sheets (y : T.Y) (p : ZMod 3) : Stable (lim y p) (lim y (p + 1)) := by
  refine ⟨nbhd ∅ y p, nbhd ∅ y (p + 1), isOpen_nbhd finite_empty y p,
    isOpen_nbhd finite_empty y _, lim_mem_nbhd _ _ _, lim_mem_nbhd _ _ _, ?_⟩
  have h1 : (1 : ZMod 3) ≠ 0 := by decide
  have hbase : Under (lim y p) (lim y (p + 1)) := below_same.mpr rfl
  have hpp (r : ZMod 3) : r ≠ r + 1 := by simp
  rw [forall_nbhd]
  simp only [forall_nbhd, hbase, iff_true]
  refine ⟨⟨⟨fun hc ↦ hpp p (congrArg Prod.snd hc), trivial⟩, fun j hj _ ↦
    ⟨(node_ne_lim _ _ _ _).symm, ?_⟩⟩, fun i hi _ ↦ ⟨⟨node_ne_lim _ _ _ _, ?_⟩,
    fun j hj _ ↦ ?_⟩⟩
  · have hn : near (T := T) (Sum.inl j) (Sum.inr y) := hj
    rw [lim, node, below_near' hn]
    change p - (p + 1 + T.h y j) - -T.h y j = 2
    ring_nf
    decide
  · have hn : near (T := T) (Sum.inl i) (Sum.inr y) := hi
    rw [lim, node, below_near hn]
    change p + 1 - (p + T.h y i) - -T.h y i ≠ 2
    ring_nf
    decide
  · by_cases hij : i = j
    · subst hij
      have he : p + 1 + T.h y i = p + T.h y i + 1 := by ring
      refine ⟨fun hc ↦ hpp (p + T.h y i) ((congrArg Prod.snd hc).trans he), below_same.mpr he⟩
    refine ⟨node_ne_node hij _ _, ?_⟩
    rcases (T.branch y).related i hi j hj hij with ⟨hp, hl⟩ | ⟨hp, hl⟩
    · have hn : near (T := T) (Sum.inl i) (Sum.inl j) := hp
      rw [node, node, below_near hn]
      change p + 1 + T.h y j - (p + T.h y i) - T.lab i j ≠ 2
      rw [hl]
      ring_nf
      decide
    · have hn : near (T := T) (Sum.inl j) (Sum.inl i) := hp
      rw [node, node, below_near' hn]
      change p + T.h y i - (p + 1 + T.h y j) - T.lab j i = 2
      rw [hl]
      ring_nf
      decide

/-- The comparison is stable at all pairs of distinct points. -/
theorem stable {u v : T.Point} (huv : u ≠ v) : Stable u v := by
  have hmix (i : T.I) (q : ZMod 3) (y : T.Y) (p : ZMod 3) : Stable (node i q) (lim y p) := by
    by_cases hi : i ∈ T.S y
    · exact stable_on hi p q
    · exact stable_off hi p q
  rcases point_cases u with ⟨i, p, rfl⟩ | ⟨y, p, rfl⟩ <;>
    rcases point_cases v with ⟨i', p', rfl⟩ | ⟨y', p', rfl⟩
  · refine ⟨_, _, isOpen_node i p, isOpen_node i' p', rfl, rfl, ?_⟩
    rintro _ rfl _ rfl
    exact ⟨huv, Iff.rfl⟩
  · exact hmix i p y' p'
  · exact (hmix i' p' y p).symm (node_ne_lim _ _ _ _)
  · by_cases hy : y = y'
    · subst hy
      have hpp : p' = p + 1 ∨ p = p' + 1 := by
        have : p ≠ p' := fun h ↦ huv (h ▸ rfl)
        clear huv
        revert p p'
        decide
      rcases hpp with rfl | rfl
      · exact stable_sheets y p
      · exact (stable_sheets y p').symm huv.symm
    · exact stable_lim hy p p'

open Classical in
/-- The smaller of two points in the tournament. -/
noncomputable def least (w : T.Point × T.Point) : T.Point :=
  if Under w.1 w.2 then w.1 else w.2

theorem least_symm (u v : T.Point) : least (u, v) = least (v, u) := by
  by_cases h : u = v
  · rw [h]
  · have := below_iff_not h
    simp only [least]
    by_cases h' : Under u v
    · rw [ite_eq_left h', ite_eq_right (this.mp h')]
    · rw [ite_eq_right h', ite_eq_left (not_not.mp (mt this.mpr h'))]

theorem least_mem (u v : T.Point) : least (u, v) = u ∨ least (u, v) = v := by
  simp only [least]
  split
  · exact Or.inl rfl
  · exact Or.inr rfl

theorem continuous_least : Continuous (least (T := T)) := by
  rw [continuous_iff_continuousAt]
  rintro ⟨u, v⟩
  by_cases h : u = v
  · subst h
    have hu : least (u, u) = u := (least_mem u u).elim id id
    rw [ContinuousAt, hu, tendsto_nhds]
    intro W hW huW
    filter_upwards [(hW.prod hW).mem_nhds (show (u, u) ∈ W ×ˢ W from ⟨huW, huW⟩)]
      with w hw
    rcases least_mem w.1 w.2 with h | h
    · exact mem_preimage.mpr (h.symm ▸ hw.1)
    · exact mem_preimage.mpr (h.symm ▸ hw.2)
  · obtain ⟨U, V, hU, hV, hu, hv, hc⟩ := stable h
    have hUV := (hU.prod hV).mem_nhds (show (u, v) ∈ U ×ˢ V from ⟨hu, hv⟩)
    by_cases hb : Under u v
    · refine continuousAt_fst.congr ?_
      filter_upwards [hUV] with w hw
      exact (ite_eq_left ((hc _ hw.1 _ hw.2).2.mpr hb)).symm
    · refine continuousAt_snd.congr ?_
      filter_upwards [hUV] with w hw
      exact (ite_eq_right (mt (hc _ hw.1 _ hw.2).2.mp hb)).symm

end Twist

end TopologyByExample.OpenProblems.Resolved.TwistedCovering
