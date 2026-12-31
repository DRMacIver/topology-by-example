/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ContinuousChoice.Ranks
public import Mathlib.Topology.Separation.Regular

/-!
# Approaching a closed remainder from above

A Vietoris neighbourhood of a closed set contains all its closed supersets
inside a suitable open neighbourhood. In the removal process compactness
then gives a single earlier cut after which all intermediate remainders are
in the prescribed neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.ContinuousChoice

open RecentProgress3Part2


variable {X I : Type} [TopologicalSpace X]

/-- A Vietoris neighbourhood from above. -/
theorem from_above {F : VietorisHyperspace X} {U : Set (VietorisHyperspace X)}
    (ho : IsOpen U) (h : F ∈ U) : ∃ V, IsOpen V ∧ F.val ⊆ V ∧
      ∀ G : VietorisHyperspace X, F.val ⊆ G.val → G.val ⊆ V → G ∈ U := by
  change TopologicalSpace.GenerateOpen
    ({S | ∃ V, IsOpen V ∧ S = {G : VietorisHyperspace X | G.val ⊆ V}} ∪
     {S | ∃ V, IsOpen V ∧ S = {G : VietorisHyperspace X | (G.val ∩ V).Nonempty}}) U at ho
  induction ho with
  | basic U hU =>
    rcases hU with ⟨V, hv, rfl⟩ | ⟨V, hv, rfl⟩
    · exact ⟨V, hv, h, fun _ _ hs => hs⟩
    · obtain ⟨x, hx, hy⟩ := h
      exact ⟨univ, isOpen_univ, subset_univ _, fun _ hs _ => ⟨x, hs hx, hy⟩⟩
  | univ => exact ⟨univ, isOpen_univ, subset_univ _, fun _ _ _ => trivial⟩
  | inter A B _ _ ih ih' =>
    obtain ⟨V, hv, hs, ht⟩ := ih h.1
    obtain ⟨W, hw, hs', ht'⟩ := ih' h.2
    exact ⟨V ∩ W, hv.inter hw, subset_inter hs hs', fun G hG e =>
      ⟨ht _ hG (e.trans inter_subset_left), ht' _ hG (e.trans inter_subset_right)⟩⟩
  | sUnion S _ ih =>
    obtain ⟨A, ha, he⟩ := h
    obtain ⟨V, hv, hs, ht⟩ := ih A ha he
    exact ⟨V, hv, hs, fun G hg hG => ⟨A, ha, ht _ hg hG⟩⟩

/-- A directed open cover indexed below a noninitial element of a linear
order has one member already covering a compact set. -/
theorem bounded [LinearOrder I] {A : Set X} {i : I} (ha : IsCompact A)
    (hi : ∃ j, j < i) (U : I → Set X) (ho : ∀ j, IsOpen (U j)) (hm : Monotone U)
    (hc : ∀ x ∈ A, ∃ j < i, x ∈ U j) : ∃ j < i, A ⊆ U j := by
  have : Nonempty (Iio i) := ⟨⟨hi.choose, hi.choose_spec⟩⟩
  have hs : A ⊆ ⋃ j : Iio i, U j.val := by
    intro x hx
    obtain ⟨j, hj, he⟩ := hc x hx
    exact mem_iUnion.mpr ⟨⟨j, hj⟩, he⟩
  obtain ⟨j, hj⟩ := ha.elim_directed_cover _ (fun _ => ho _) hs
    (fun a b => ⟨max a b, hm (show a.val ≤ (max a b).val from le_max_left _ _),
      hm (show b.val ≤ (max a b).val from le_max_right _ _)⟩)
  exact ⟨j.val, j.property, hj⟩

namespace Run

variable [LinearOrder I] {p : Choice X} (a : Run p I)

/-- The closed remainder at stage `i`. -/
def F (i : I) := {x | i ≤ a.rank x}

/-- The points selected at stage `i`. -/
def B (i : I) := {x | a.rank x = i}

/-- The points removed through stage `i`. -/
def L (i : I) := {x | a.rank x ≤ i}

theorem mono_L : Monotone a.L := fun _ _ h _ hx => le_trans hx h

theorem open_L (i : I) : IsOpen (a.L i) := by
  have h : a.L i = (a.F i \ p.pick (a.F i))ᶜ := by
    rw [show p.pick (a.F i) = a.B i from (a.level i).symm]
    ext x
    simp only [L, mem_ofPred, mem_compl_iff, Set.mem_sdiff, F, B]
    exact ⟨fun hx h => h.2 (le_antisymm hx h.1), fun h =>
      le_of_not_gt fun hl => h ⟨hl.le, hl.ne'⟩⟩
  rw [h]
  exact (p.closed_rest (a.closed i)).isOpen_compl

variable [CompactSpace X]

theorem finite_B (i : I) : (a.B i).Finite := by
  rw [B, a.level]
  exact p.finite _

omit [CompactSpace X] in
theorem bound_L {A : Set X} {i : I} (hc : IsCompact A) (hi : ∃ j, j < i)
    (h : ∀ x ∈ A, a.rank x < i) : ∃ j < i, A ⊆ a.L j :=
  bounded hc hi a.L a.open_L a.mono_L fun x hx => ⟨a.rank x, h x hx, le_rfl⟩

theorem approach {i : I} (hi : ∃ j, j < i) (hne : (a.F i).Nonempty)
    {U : Set (VietorisHyperspace X)} (hu : IsOpen U) (h : ⟨a.F i, a.closed i, hne⟩ ∈ U) :
    ∃ j < i, ∀ G : VietorisHyperspace X, a.F i ⊆ G.val →
      (∀ x ∈ G.val, j < a.rank x) → G ∈ U := by
  obtain ⟨V, hv, hs, ht⟩ := from_above hu h
  obtain ⟨j, hj, he⟩ := a.bound_L hv.isClosed_compl.isCompact hi fun _ hx =>
    lt_of_not_ge fun h => hx (hs h)
  exact ⟨j, hj, fun G hg hh => ht G hg fun x hx =>
    Classical.byContradiction fun hn => (hh x hx).not_ge (he hn)⟩

theorem eventually_meets {i : I} (hi : ∃ j, j < i) {U : Set X} (hu : IsOpen U)
    (h : (a.B i ∩ U).Nonempty) :
    ∃ j < i, ∀ k, j < k → k ≤ i → (a.B k ∩ U).Nonempty := by
  obtain ⟨x, hx, hy⟩ := h
  have he : a.rank x = i := hx
  have hne : (a.F i).Nonempty := ⟨x, he.ge⟩
  have hp : ((p.Φ ⟨a.F i, a.closed i, hne⟩).val ∩ U).Nonempty := by
    rw [← p.pick_eq, show p.pick (a.F i) = a.B i from (a.level i).symm]
    exact ⟨x, hx, hy⟩
  obtain ⟨j, hj, ht⟩ := a.approach hi hne (p.lower U hu) hp
  refine ⟨j, hj, fun k h1 h2 => ?_⟩
  have hn : (a.F k).Nonempty := ⟨x, h2.trans he.ge⟩
  rw [show a.B k = p.pick (a.F k) from a.level k,
    p.pick_eq (show IsClosed (a.F k) ∧ (a.F k).Nonempty from ⟨a.closed k, hn⟩)]
  exact ht ⟨a.F k, a.closed k, hn⟩ (fun _ h => h2.trans h)
    fun _ h => h1.trans_le h

/-- Each inclusive initial segment is clopen. -/
theorem clopen_L [T2Space X] [WellFoundedLT I] (i : I) : IsClopen (a.L i) := by
  refine ⟨?_, a.open_L i⟩
  have : TotallyDisconnectedSpace X := p.disconnected
  refine wellFounded_lt.induction (C := fun i => IsClosed (a.L i)) i ?_
  intro i ih
  rw [← isOpen_compl_iff]
  apply isOpen_iff_mem_nhds.mpr
  intro x hx
  have hl : i < a.rank x := lt_of_not_ge hx
  by_cases hi : ∃ j, j < i
  · obtain ⟨V, hv, hvx, hs⟩ := exists_isClopen_mem_of_isOpen
      (a.finite_B i).isClosed.isOpen_compl (show x ∉ a.B i from hl.ne')
    have hne : (a.F i).Nonempty := ⟨x, hl.le⟩
    have hp : (p.Φ ⟨a.F i, a.closed i, hne⟩).val ⊆ Vᶜ := by
      rw [← p.pick_eq, show p.pick (a.F i) = a.B i from (a.level i).symm]
      exact fun _ h hn => hs hn h
    obtain ⟨j, hj, ht⟩ := a.approach hi hne (p.upper Vᶜ hv.1.isOpen_compl) hp
    filter_upwards [hv.2.mem_nhds hvx, (ih j hj).isOpen_compl.mem_nhds
      (show x ∉ a.L j from (hj.trans hl).not_ge)] with y hy hny
    intro h
    let k := a.rank y
    have hk : k ≤ i := h
    let G : VietorisHyperspace X := ⟨a.F k, a.closed k, y, le_rfl⟩
    have htg : (p.Φ G).val ⊆ Vᶜ := ht G (fun _ h => hk.trans h)
      (fun _ h => (lt_of_not_ge hny).trans_le h)
    have hpick : y ∈ p.pick (a.F k) := (a.level k) ▸ (show y ∈ a.B k from rfl)
    exact htg ((p.pick_eq G.property) ▸ hpick) hy
  · have e : a.L i = a.B i := Set.ext fun z =>
      ⟨fun h => (show a.rank z ≤ i from h).eq_of_not_lt fun hl => hi ⟨_, hl⟩,
       fun h => (show a.rank z = i from h).le⟩
    rw [e] at hx ⊢
    exact (a.finite_B i).isClosed.isOpen_compl.mem_nhds hx

end Run

end TopologyByExample.OpenProblems.Resolved.ContinuousChoice
