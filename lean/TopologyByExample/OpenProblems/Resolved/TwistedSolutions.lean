/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TwistedOpen
public import TopologyByExample.OpenProblems.RecentProgress3Part2
public import TopologyByExample.OpenProblems.Opit2Ch01To17

/-!
# A weak selection without a selection on triples

The twisted three-sheeted covering has a continuous weak selection, but no continuous selection
on its sets of at most three points: on the fibres such a selection would follow the potential
along every branch. For the same reason every continuous map into a linearly ordered space is
constant on some fibre. The questions are Problems 4.2, 4.27 and 4.28 in Gutev's survey
*Selections and hyperspaces* (Recent Progress in General Topology III); the first is due to Gutev
and Nogura, the other two to Hrušák and Martínez-Ruiz.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.TwistedCovering

open NodeSystem

namespace Twist

variable (T : Twist)

/-- For any two functions on the nodes some branch is followed by neither. -/
def Generic : Prop :=
  ∀ g : Bool → T.I → ZMod 3, ∃ y, ∀ ν p, {j ∈ T.S y | g ν j - T.h y j ≠ p}.Infinite

/-- A generic twisted covering exists. -/
theorem exists_generic : ∃ T : Twist, T.Generic := by
  obtain ⟨N⟩ := exists_nodeSystem
  obtain ⟨Y, S, h, x, hx, hS, hg⟩ := N.exists_family
  exact ⟨⟨N, Y, S, h, x, hx, hS⟩, hg⟩

variable {T}

/-- Points of an open set over a branch continue to almost all nodes of the branch. -/
theorem eventually_node {U : Set T.Point} (hU : IsOpen U) {y : T.Y} {p : ZMod 3}
    (h : lim y p ∈ U) : {j ∈ T.S y | node j (p + T.h y j) ∉ U}.Finite := hU y p h

/-- The points over one base point. -/
def fibre (b : T.I ⊕ T.Y) : Set T.Point := range fun p : ZMod 3 ↦ ((b, p) : T.Point)

theorem finite_fibre (b : T.I ⊕ T.Y) : (fibre b).Finite := finite_range _

theorem ncard_range_le {α : Type} (f : ZMod 3 → α) : (range f).ncard ≤ 3 := by
  rw [← image_univ]
  refine (ncard_image_le finite_univ).trans ?_
  rw [ncard_univ, Nat.card_eq_fintype_card, ZMod.card]

theorem ncard_fibre_le (b : T.I ⊕ T.Y) : (fibre b).ncard ≤ 3 := ncard_range_le _

/-- A fibre as a point of the third symmetric product. -/
def triple (b : T.I ⊕ T.Y) : SymmetricProductSpace T.Point 3 :=
  ⟨⟨fibre b, (finite_fibre b).isClosed, range_nonempty _⟩, finite_fibre b, ncard_fibre_le b⟩

/-- The fibres over the nodes of a branch converge to the fibre over the branch. -/
theorem tendsto_triple (y : T.Y) :
    Tendsto (fun j : T.S y ↦ triple (T := T) (Sum.inl j.val)) cofinite
      (𝓝 (triple (Sum.inr y))) := by
  refine tendsto_subtype_rng.mpr ?_
  refine TopologicalSpace.tendsto_nhds_generateFrom_iff.mpr ?_
  rintro _ (⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩) hy
  · have hfin : (⋃ p, {j ∈ T.S y | node j (p + T.h y j) ∉ U}).Finite :=
      finite_iUnion fun p ↦ eventually_node hU (hy (mem_range_self p))
    refine (hfin.preimage Subtype.val_injective.injOn).subset fun j hj ↦ ?_
    obtain ⟨_, ⟨p, rfl⟩, hp⟩ := not_subset.mp hj
    refine mem_iUnion.mpr ⟨p - T.h y j, j.property, ?_⟩
    rwa [sub_add_cancel]
  · obtain ⟨_, ⟨p, rfl⟩, hp⟩ := hy
    refine ((eventually_node hU hp).preimage Subtype.val_injective.injOn).subset fun j hj ↦ ?_
    exact ⟨j.property, fun hc ↦ hj ⟨_, mem_range_self _, hc⟩⟩

/-- A generic twisted covering has no continuous selection on its third symmetric product. -/
theorem Generic.not_hasSymProdSelection (hT : T.Generic) :
    ¬RecentProgress3Part2.HasSymProdSelection T.Point 3 := by
  rintro ⟨σ, hσ, hmem⟩
  obtain ⟨y, hy⟩ := hT fun _ j ↦ (σ (triple (Sum.inl j))).2
  obtain ⟨p, hp⟩ : ∃ p, lim y p = σ (triple (Sum.inr y)) := hmem (triple (Sum.inr y))
  refine hy true p ?_
  have h1 := (hσ.tendsto _).comp (tendsto_triple y)
  have h2 : nbhd ∅ y p ∈ 𝓝 (σ (triple (T := T) (Sum.inr y))) :=
    (isOpen_nbhd finite_empty y p).mem_nhds (hp ▸ lim_mem_nbhd _ _ _)
  have h3 : {j : T.S y | σ (triple (T := T) (Sum.inl j.val)) ∉ nbhd ∅ y p}.Finite := h1 h2
  refine (h3.image Subtype.val).subset fun j hj ↦ ⟨⟨j, hj.1⟩, fun hc ↦ hj.2 ?_, rfl⟩
  obtain ⟨q, hq⟩ : ∃ q, node j q = σ (triple (Sum.inl j)) := hmem (triple (Sum.inl j))
  dsimp only at hc ⊢
  rw [← hq] at hc ⊢
  rw [(node_mem_nbhd.mp hc).2.2]
  exact add_sub_cancel_right p (T.h y j)

/-- The twisted covering has a continuous weak selection. -/
theorem hasWeakSelection : HasWeakSelection T.Point :=
  ⟨least, continuous_least, least_symm, least_mem⟩

/-- If a function on three points is not constant, its least or its greatest value is attained
only once. -/
theorem exists_unique_extreme {L : Type} [LinearOrder L] (f : ZMod 3 → L)
    (h : ¬(f 0 = f 1 ∧ f 1 = f 2)) :
    (∃ p, ∀ q ≠ p, f p < f q) ∨ ∃ p, ∀ q ≠ p, f q < f p := by
  have h3 (P : ZMod 3 → Prop) (h0 : P 0) (h1 : P 1) (h2 : P 2) (q) : P q := by
    revert q
    intro q
    fin_cases q
    · exact h0
    · exact h1
    · exact h2
  rcases lt_trichotomy (f 0) (f 1) with h01 | h01 | h01 <;>
    rcases lt_trichotomy (f 1) (f 2) with h12 | h12 | h12 <;>
      rcases lt_trichotomy (f 0) (f 2) with h02 | h02 | h02
  all_goals first
    | exact (h ⟨h01, h12⟩).elim
    | (refine Or.inl ⟨0, h3 _ (fun h ↦ (h rfl).elim) (fun _ ↦ ?_) fun _ ↦ ?_⟩ <;> order)
    | (refine Or.inl ⟨1, h3 _ (fun _ ↦ ?_) (fun h ↦ (h rfl).elim) fun _ ↦ ?_⟩ <;> order)
    | (refine Or.inl ⟨2, h3 _ (fun _ ↦ ?_) (fun _ ↦ ?_) fun h ↦ (h rfl).elim⟩ <;> order)
    | (refine Or.inr ⟨0, h3 _ (fun h ↦ (h rfl).elim) (fun _ ↦ ?_) fun _ ↦ ?_⟩ <;> order)
    | (refine Or.inr ⟨1, h3 _ (fun _ ↦ ?_) (fun h ↦ (h rfl).elim) fun _ ↦ ?_⟩ <;> order)
    | (refine Or.inr ⟨2, h3 _ (fun _ ↦ ?_) (fun _ ↦ ?_) fun h ↦ (h rfl).elim⟩ <;> order)

/-- Every continuous map of a generic twisted covering into a linearly ordered space is constant
on some fibre. -/
theorem Generic.exists_constant (hT : T.Generic) {L : Type} [LinearOrder L] [TopologicalSpace L]
    [OrderTopology L] {f : T.Point → L} (hf : Continuous f) :
    ∃ y, f (lim y 0) = f (lim y 1) ∧ f (lim y 1) = f (lim y 2) := by
  classical
  let R (ν : Bool) (a b : L) : Prop := if ν then a < b else b < a
  let g (ν : Bool) (j : T.I) : ZMod 3 :=
    if h : ∃ p, ∀ q ≠ p, R ν (f (node j p)) (f (node j q)) then h.choose else 0
  have hg (ν : Bool) (j : T.I) (p : ZMod 3) (h : ∀ q ≠ p, R ν (f (node j p)) (f (node j q))) :
      g ν j = p := by
    have hex : ∃ p, ∀ q ≠ p, R ν (f (node j p)) (f (node j q)) := ⟨p, h⟩
    have hgj : g ν j = hex.choose := dite_eq_left hex
    rw [hgj]
    by_contra hne
    have h1 := h _ hne
    have h2 := hex.choose_spec p (Ne.symm hne)
    cases ν
    · exact lt_asymm (show _ < _ from h1) h2
    · exact lt_asymm (show _ < _ from h1) h2
  obtain ⟨y, hy⟩ := hT g
  refine ⟨y, by_contra fun hc ↦ ?_⟩
  have key (ν : Bool) (p : ZMod 3) (h : ∀ q ≠ p, R ν (f (lim y p)) (f (lim y q))) : False := by
    have hstep (q : ZMod 3) (hq : q ≠ p) : {j ∈ T.S y |
        ¬R ν (f (node j (p + T.h y j))) (f (node j (q + T.h y j)))}.Finite := by
      have hsep : ∃ A B : Set L, IsOpen A ∧ IsOpen B ∧ f (lim y p) ∈ A ∧ f (lim y q) ∈ B ∧
          ∀ a ∈ A, ∀ b ∈ B, R ν a b := by
        have := h q hq
        cases ν with
        | true =>
          obtain ⟨A, B, hA, hB, ha, hb, hAB⟩ := order_separated (show _ < _ from this)
          exact ⟨A, B, hA, hB, ha, hb, hAB⟩
        | false =>
          obtain ⟨B, A, hB, hA, hb, ha, hAB⟩ := order_separated (show _ < _ from this)
          exact ⟨A, B, hA, hB, ha, hb, fun a ha b hb ↦ hAB b hb a ha⟩
      obtain ⟨A, B, hA, hB, ha, hb, hAB⟩ := hsep
      refine ((eventually_node (hA.preimage hf) ha).union
        (eventually_node (hB.preimage hf) hb)).subset fun j hj ↦ ?_
      by_cases h1 : node j (p + T.h y j) ∈ f ⁻¹' A
      · exact Or.inr ⟨hj.1, fun h2 ↦ hj.2 (hAB _ h1 _ h2)⟩
      · exact Or.inl ⟨hj.1, h1⟩
    have hfin : (⋃ q, ⋃ _ : q ≠ p, {j ∈ T.S y |
        ¬R ν (f (node j (p + T.h y j))) (f (node j (q + T.h y j)))}).Finite :=
      finite_iUnion fun q ↦ finite_iUnion fun hq ↦ hstep q hq
    refine hy ν p (hfin.subset fun j hj ↦ ?_)
    by_contra hn
    simp only [mem_iUnion, not_exists, mem_ofPred_eq, not_and, not_not] at hn
    refine hj.2 (sub_eq_iff_eq_add.mpr (hg ν j _ fun q hq ↦ ?_))
    have := hn (q - T.h y j) (fun h ↦ hq (by rw [← h, sub_add_cancel])) hj.1
    rwa [sub_add_cancel] at this
  rcases exists_unique_extreme (fun p ↦ f (lim y p)) hc with ⟨p, hp⟩ | ⟨p, hp⟩
  · exact key true p hp
  · exact key false p hp

end Twist

/-- TBE-OP-1765. Some Hausdorff space has a continuous weak selection but no continuous selection
on its third symmetric product. -/
theorem op1765 : RecentProgress3Part2.GutevNoguraWeakSelectionNoF3Selection := by
  obtain ⟨T, hT⟩ := Twist.exists_generic
  exact ⟨T.Point, inferInstance, inferInstance, Twist.hasWeakSelection,
    hT.not_hasSymProdSelection⟩

/-- TBE-OP-0708. Some infinite Hausdorff space has a continuous weak selection but no continuous
selection on some symmetric product of order greater than two. -/
theorem op0708 : Opit2Ch01To17.GutevNoguraWeakSelectionWithoutF3Selection := by
  obtain ⟨T, hT⟩ := Twist.exists_generic
  have : Infinite T.I := by
    by_contra h
    rw [not_infinite_iff_finite] at h
    exact T.atoms (toFinite _).countable
  have : Infinite T.Point := Infinite.of_injective (fun i ↦ Twist.node i 0) fun i j h ↦
    (Twist.node_eq_node.mp h).1
  exact ⟨T.Point, inferInstance, 3, this, inferInstance, by decide, Twist.hasWeakSelection,
    hT.not_hasSymProdSelection⟩

/-- TBE-OP-2171. A continuous weak selection does not give a continuous selection on the nonempty
compact subsets. -/
theorem op2171 : ¬RecentProgress3Part2.HrusakMartinezRuizWeakSelectionImpliesCompactSelection := by
  intro h
  obtain ⟨T, hT⟩ := Twist.exists_generic
  obtain ⟨s, hs, hm⟩ := h T.Point inferInstance Twist.hasWeakSelection
  exact hT.not_hasSymProdSelection ⟨fun K ↦ s ⟨K.val, K.property.1.isCompact⟩,
    hs.comp (continuous_subtypeVal.subtype_mk _), fun K ↦ hm ⟨K.val, K.property.1.isCompact⟩⟩

/-- TBE-OP-3027. A Hausdorff space with a continuous weak selection need not have a continuous map
into a linearly ordered space with all fibres of size at most two. -/
theorem op3027 : ¬RecentProgress3Part2.HrusakMartinezRuizWeakSelectionTwoToOneIntoLots := by
  intro h
  obtain ⟨T, hT⟩ := Twist.exists_generic
  obtain ⟨L, tL, f, ⟨o, ho⟩, hf, h2⟩ := h T.Point inferInstance Twist.hasWeakSelection
  obtain ⟨y, h01, h12⟩ := hT.exists_constant hf
  have hinj : Injective fun p : ZMod 3 ↦
      (⟨Twist.lim y p, by
        change f (Twist.lim y p) = f (Twist.lim y 0)
        fin_cases p
        · rfl
        · exact h01.symm
        · exact (h01.trans h12).symm⟩ : f ⁻¹' {f (Twist.lim y 0)}) := by
    intro p q hpq
    exact (Twist.lim_eq_lim.mp (congrArg Subtype.val hpq)).2
  have h3 := (Cardinal.mk_le_of_injective hinj).trans (h2 _)
  rw [Cardinal.mk_fintype, ZMod.card] at h3
  exact absurd h3 (by norm_num)

end TopologyByExample.OpenProblems.Resolved.TwistedCovering
