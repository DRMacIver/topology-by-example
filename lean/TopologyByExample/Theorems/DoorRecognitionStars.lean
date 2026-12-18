/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DoorRecognition
public import TopologyByExample.Theorems.AlexandrovBiconnectedCoherent
public import TopologyByExample.Theorems.LeafBundle022

/-!
# Connected door spaces and Alexandrov stars

The particular and excluded point topologies are exactly the connected door
spaces failing T₁. They also exhaust the biconnected Alexandrov spaces
on at least four points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter TopologicalSpace Topology
open scoped Cardinal

namespace TopologyByExample.DoorSpace

variable {X : Type*} [TopologicalSpace X]

/-- A particular point or excluded point topology with centre `p`. -/
def Star (p : X) : Prop :=
  (∀ U : Set X, IsOpen U ↔ U = ∅ ∨ p ∈ U) ∨
    (∀ U : Set X, IsOpen U ↔ U = univ ∨ p ∉ U)

/-- Each star is a door space. -/
theorem Star.door {p : X} (h : Star p) : DoorSpace X := by
  constructor
  intro S
  rw [← isOpen_compl_iff]
  rcases h with h | h <;> rw [h, h] <;> simp only [mem_compl_iff] <;> tauto

/-- An arbitrary intersection of open sets in either star is open. -/
theorem Star.alexandrov {p : X} (h : Star p) : AlexandrovDiscrete X := by
  constructor
  intro S hs
  rcases h with h | h
  · rw [h]
    apply or_iff_not_imp_left.mpr
    intro hn
    obtain ⟨x, hx⟩ := ne_empty_iff_nonempty.mp hn
    exact mem_sInter.mpr fun U hu ↦ ((h U).mp (hs U hu)).resolve_left
      (ne_empty_iff_nonempty.mpr ⟨x, mem_sInter.mp hx U hu⟩)
  · rw [h]
    by_cases hp : p ∈ ⋂₀ S
    · left
      exact eq_univ_of_forall fun x ↦ mem_sInter.mpr fun U hu ↦
        (((h U).mp (hs U hu)).resolve_right (not_not.mpr (mem_sInter.mp hp U hu))).symm ▸
          mem_univ x
    · exact .inr hp

/-- The centre of a star is a dispersion point. -/
theorem Star.dispersion {p : X} (h : Star p) : HasDispersionPoint X := by
  have : PreconnectedSpace X := by
    apply preconnectedSpace_iff_clopen.mpr
    intro s hs
    have ho := hs.2
    have hc := hs.1.isOpen_compl
    rcases h with h | h
    · rcases (h _).mp ho with he | hp
      · exact .inl he
      · right
        simpa using congrArg compl (((h _).mp hc).resolve_right (not_not.mpr hp))
    · rcases (h _).mp ho with he | hp
      · exact .inr he
      · left
        simpa using congrArg compl (((h _).mp hc).resolve_right (not_not.mpr hp))
  refine ⟨⟨p, fun S hs hc ↦ hc.isDiscrete_iff_subsingleton.mp
    (isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_)⟩⟩
  intro x hx
  rcases h with h | h
  · refine ⟨{p, x}, (h _).mpr (.inr (mem_insert _ _)), ?_⟩
    have hn : p ∉ S := fun hp ↦ hs hp rfl
    grind
  · exact ⟨{x}, (h _).mpr (.inr (show p ≠ x from Ne.symm (hs hx))),
      inter_eq_self_of_subset_left (singleton_subset_iff.mpr hx)⟩

/-- A T₀ Alexandrov space with a dispersion point is a star. -/
theorem star_of_dispersion [T0Space X] [AlexandrovDiscrete X] [HasDispersionPoint X] :
    ∃ p : X, Star p := by
  obtain ⟨p, hd⟩ := HasDispersionPoint.exists_point (X := X)
  have leaf {x y : X} (hx : x ≠ p) (hy : y ≠ p) (h : x ⤳ y) : x = y :=
    hd {x, y} (insert_subset hx (singleton_subset_iff.mpr hy))
      (AlexandrovBiconnectedCoherent.isPreconnected_pair_of_specializes h)
      (mem_insert _ _) (by simp)
  have comparable (x : X) : p ⤳ x ∨ x ⤳ p := by
    by_contra! h
    have hx : x ≠ p := fun e ↦ h.1 (e ▸ specializes_rfl)
    have hc : IsClopen ({x} : Set X) := by
      constructor
      · apply isClosed_of_closure_subset
        intro y hy
        have hs := specializes_iff_mem_closure.mpr hy
        exact (leaf hx (fun e ↦ h.2 (e ▸ hs)) hs).symm
      · apply isOpen_iff_forall_specializes.mpr
        rintro y z hs (rfl : z = x)
        exact leaf (fun e ↦ h.1 (e ▸ hs)) hx hs
    exact hx (mem_singleton_iff.mp ((hc.eq_univ (singleton_nonempty x)).ge (mem_univ p))).symm
  refine ⟨p, ?_⟩
  by_cases hg : ∀ x, p ⤳ x
  · left
    intro U
    constructor
    · intro ho
      exact or_iff_not_imp_left.mpr fun hn ↦
        let ⟨x, hx⟩ := ne_empty_iff_nonempty.mp hn
        (hg x).mem_open ho hx
    · rintro (rfl | hp)
      · exact isOpen_empty
      refine isOpen_iff_forall_specializes.mpr fun x y hs hy ↦ ?_
      by_cases hx : x = p
      · exact hx.symm ▸ hp
      have hne : y ≠ p := fun e ↦ hx ((hs.antisymm (e.symm ▸ hg x)).eq.trans e)
      exact (leaf hx hne hs).symm ▸ hy
  · obtain ⟨z, hz⟩ := not_forall.mp hg
    have hzp := (comparable z).resolve_left hz
    have hf (x : X) : x ⤳ p := by
      by_contra hn
      have hx := (comparable x).resolve_right hn
      have he := leaf (fun e ↦ hz (e ▸ specializes_rfl)) (fun e ↦ hn (e ▸ specializes_rfl))
        (hzp.trans hx)
      exact hz (he.symm ▸ hx)
    right
    intro U
    constructor
    · intro ho
      exact or_iff_not_imp_right.mpr fun hp ↦
        eq_univ_of_forall fun x ↦ (hf x).mem_open ho (not_not.mp hp)
    · rintro (rfl | hp)
      · exact isOpen_univ
      refine isOpen_iff_forall_specializes.mpr fun x y hs hy ↦ ?_
      have hne : y ≠ p := fun e ↦ hp (e ▸ hy)
      have hx : x ≠ p := fun e ↦ hne (((hf y).antisymm (e ▸ hs)).eq)
      exact (leaf hx hne hs).symm ▸ hy

/-- The two star topologies exhaust the biconnected Alexandrov spaces of size at least four. -/
theorem star_iff (h : 4 ≤ #X) :
    (∃ p : X, Star p) ↔ BiconnectedSpace X ∧ AlexandrovDiscrete X := by
  constructor
  · rintro ⟨p, hp⟩
    have := hp.dispersion
    exact ⟨inferInstance, hp.alexandrov⟩
  · rintro ⟨hb, ha⟩
    have := SmallCardinalities.kolmogorov h
    have := SmallCardinalities.alexandrov_dispersion h
    exact star_of_dispersion

/-- Every biconnected Alexandrov space on at least four points is a door space. -/
theorem of_biconnected [BiconnectedSpace X] [AlexandrovDiscrete X] (h : 4 ≤ #X) :
    DoorSpace X := by
  obtain ⟨p, hp⟩ := (star_iff h).mpr ⟨inferInstance, inferInstance⟩
  exact hp.door

/-- A connected almost discrete space has the excluded point topology. -/
theorem excluded [PreconnectedSpace X] [AlmostDiscreteSpace X] :
    ∃ p : X, ∀ U : Set X, IsOpen U ↔ U = univ ∨ p ∉ U := by
  obtain ⟨p, _, hi⟩ := AlmostDiscreteSpace.exists_not_isOpen_singleton (X := X)
  have ho {U : Set X} (h : p ∉ U) : IsOpen U := isOpen_iff_mem_nhds.mpr fun x hx ↦
    mem_of_superset ((hi x (fun e ↦ h (e ▸ hx))).mem_nhds rfl) (singleton_subset_iff.mpr hx)
  refine ⟨p, fun U ↦ ⟨fun hu ↦ ?_, ?_⟩⟩
  · by_cases hp : p ∈ U
    · exact Or.inl (IsClopen.eq_univ ⟨isOpen_compl_iff.mp (ho (not_not.mpr hp)), hu⟩ ⟨p, hp⟩)
    · exact Or.inr hp
  · rintro (rfl | h)
    · exact isOpen_univ
    · exact ho h

variable [DoorSpace X] [PreconnectedSpace X]

/-- The opens in the connected case with at least two nonisolated points. -/
theorem connectedPresentation (hd : ¬DiscreteTopology X) (ha : ¬AlmostDiscreteSpace X) :
    ∃ F : Ultrafilter X, ∀ U : Set X, IsOpen U ↔ U = ∅ ∨ U ∈ F := by
  obtain ⟨F, hF⟩ := ultrafilterPresentation hd ha
  refine ⟨F, fun U ↦ ⟨fun ho ↦ ?_, ?_⟩⟩
  · refine or_iff_not_imp_left.mpr fun hn ↦ ?_
    by_contra h
    have hc := (hF _).mpr (.inl (Ultrafilter.compl_mem_iff_notMem.mpr h))
    have he := IsClopen.eq_univ ⟨isOpen_compl_iff.mp hc, ho⟩ (ne_empty_iff_nonempty.mp hn)
    exact h (he.symm ▸ univ_mem)
  · rintro (rfl | h)
    · exact isOpen_empty
    · exact (hF _).mpr (.inl h)

/-- Connected door spaces failing T₁ have a particular or excluded point topology. -/
theorem connectedStar (ht : ¬T1Space X) : ∃ p : X, Star p := by
  by_cases ha : AlmostDiscreteSpace X
  · obtain ⟨p, hp⟩ := excluded (X := X)
    exact ⟨p, .inr hp⟩
  have hd : ¬DiscreteTopology X := fun _ ↦ ht inferInstance
  obtain ⟨F, hF⟩ := connectedPresentation hd ha
  obtain ⟨p, hp⟩ := not_forall.mp (show ¬∀ p : X, IsClosed ({p} : Set X) from fun h ↦ ht ⟨h⟩)
  have hm : {p} ∈ F := (F.mem_or_compl_mem _).resolve_right fun h ↦
    hp (isOpen_compl_iff.mp ((hF _).mpr (.inr h)))
  refine ⟨p, .inl fun U ↦ (hF U).trans (or_congr_right ⟨fun h ↦ ?_,
    fun h ↦ mem_of_superset hm (singleton_subset_iff.mpr h)⟩)⟩
  obtain ⟨x, hx, hx'⟩ := Ultrafilter.nonempty_of_mem (inter_mem hm h : {p} ∩ U ∈ F)
  exact (mem_singleton_iff.mp hx) ▸ hx'

/-- A connected door space failing T₁ is Alexandrov. -/
theorem connected_alexandrov (ht : ¬T1Space X) : AlexandrovDiscrete X := by
  obtain ⟨p, hp⟩ := connectedStar ht
  exact hp.alexandrov

/-- A nondiscrete connected T₁ door space has the topology of a free ultrafilter. -/
theorem connectedFree [T1Space X] (hd : ¬DiscreteTopology X) :
    ∃ F : Ultrafilter X, (F : Filter X) ≤ cofinite ∧
      ∀ U : Set X, IsOpen U ↔ U = ∅ ∨ U ∈ F := by
  have hi (x : X) : ¬IsOpen ({x} : Set X) := by
    intro ho
    have he := IsClopen.eq_univ ⟨isClosed_singleton, ho⟩ (singleton_nonempty x)
    exact hd (discreteTopology_iff_isOpen_singleton.mpr fun y ↦
      (mem_singleton_iff.mp (he.ge (mem_univ y))).symm ▸ ho)
  have ha : ¬AlmostDiscreteSpace X := by
    intro ha
    obtain ⟨p, hp⟩ := excluded (X := X)
    have hs : ∀ y, y = p := fun y ↦ by_contra fun h ↦
      hi y ((hp _).mpr (.inr (show p ≠ y from Ne.symm h)))
    exact hi p ((hp _).mpr (.inl (eq_univ_of_forall hs)))
  obtain ⟨F, hF⟩ := connectedPresentation hd ha
  refine ⟨F, ?_, hF⟩
  rcases F.le_cofinite_or_eq_pure with h | ⟨x, rfl⟩
  · exact h
  · exact (hi x ((hF _).mpr (.inr (Ultrafilter.mem_pure.mpr rfl)))).elim

end TopologyByExample.DoorSpace
