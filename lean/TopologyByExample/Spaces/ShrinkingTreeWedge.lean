/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UltrafilterBlockTree
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# Shrinking wedge of trees of ultrafilter blocks

A neighbourhood of the common root contains all but finitely many trees.
The arm-by-arm verification of semiregularity adapts the dyadic bouquet proof.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

open CofiniteTree in
/-- The root and any of its children have intersecting neighbourhoods. -/
theorem UltrafilterBlockTree.not_t2 : ¬ T2Space UltrafilterBlockTree.Space := by
  intro _
  let x : UltrafilterBlockTree.Space := []
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ :=
    t2_separation (show x ≠ child x false 0 from fun h ↦ List.cons_ne_nil _ _ h.symm)
  obtain ⟨n, h₁, h₂⟩ := ((hu x false ⟨x, self_mem_block _ _, hx⟩).and
    (hv x false ⟨_, child_mem_block _ _ _, hy⟩)).exists
  exact disjoint_left.mp hd h₁ h₂

namespace ShrinkingTreeWedge

/-- A copy of the tree of ultrafilter blocks. -/
abbrev Arm := UltrafilterBlockTree.Space

private abbrev tip : Arm := []
private abbrev node (a : Bool × ℕ) (s : List (Bool × ℕ)) : Arm := a :: s

/-- Trees joined at the root. -/
inductive Space
  /-- The common tip. -/
  | apex
  /-- A node on one of the arms. -/
  | point (i : ℕ) (s : Bool × ℕ) (n : List (Bool × ℕ))

open Space

/-- The inclusion of one tree. -/
def leg (i : ℕ) : Arm → Space
  | [] => apex
  | s :: n => point i s n

private theorem injective (i : ℕ) : Function.Injective (leg i) := by
  rintro (_ | _) (_ | _) h <;> simp_all [leg] <;> rfl

instance : Countable Space := by
  refine Function.Surjective.countable (f := fun p : ℕ × Arm ↦ leg p.1 p.2) ?_
  rintro (_ | ⟨i,s,n⟩)
  · exact ⟨(0, tip), rfl⟩
  exact ⟨(i, node s n), rfl⟩

instance : Nontrivial Space := ⟨apex, point 0 (false,0) [], by simp⟩

instance : TopologicalSpace Space where
  IsOpen U := (∀ i, IsOpen (leg i ⁻¹' U)) ∧ (apex ∈ U → ∀ᶠ i in atTop, univ ⊆ leg i ⁻¹' U)
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, fun _ ↦ Eventually.of_forall fun _ ↦ subset_univ _⟩
  isOpen_inter _ _ hu hv := ⟨fun i ↦ (hu.1 i).inter (hv.1 i), fun h ↦
    ((hu.2 h.1).and (hv.2 h.2)).mono fun _ hn ↦ subset_inter hn.1 hn.2⟩
  isOpen_sUnion S h := by
    refine ⟨fun i ↦ ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (h U hu).1 i
    rintro ⟨U, hu, ha⟩
    exact ((h U hu).2 ha).mono fun _ hn ↦ hn.trans (preimage_mono (subset_sUnion_of_mem hu))

theorem cont_leg (i : ℕ) : Continuous (leg i) :=
  continuous_def.mpr fun _ h ↦ h.1 i

private theorem open_leg {V : Set Arm} (i : ℕ) (ho : IsOpen V) (h : tip ∉ V) :
    IsOpen (leg i '' V) := by
  have ha : apex ∉ leg i '' V := by
    rintro ⟨(_ | _), hx, he⟩
    · exact h hx
    cases he
  refine ⟨fun j ↦ ?_, fun he ↦ (ha he).elim⟩
  by_cases e : i = j
  · subst j
    rwa [preimage_image_eq _ (injective i)]
  have he : leg j ⁻¹' (leg i '' V) = ∅ := by
    apply eq_empty_of_forall_notMem
    rintro (_ | ⟨s,n⟩) hx
    · exact ha hx
    obtain ⟨(_ | ⟨t,m⟩), _, he⟩ := hx
    · cases he
    exact e (point.inj he).1
  rw [he]
  exact isOpen_empty

instance : T1Space Space where
  t1 x := by
    refine isOpen_compl_iff.mp ⟨fun i ↦ ?_, fun hx ↦ ?_⟩
    · rw [preimage_compl]
      exact ((finite_singleton x).preimage (injective i).injOn).isClosed.isOpen_compl
    cases x with
    | apex => exact (hx rfl).elim
    | point j s n =>
      refine (eventually_gt_atTop j).mono ?_
      rintro i hi (_ | ⟨t,m⟩) _ he
      · cases he
      exact hi.ne' (point.inj he).1

instance : PreconnectedSpace Space := by
  have h {U : Set Space} (ho : IsClopen U) (ha : apex ∈ U) : U = univ := by
    apply eq_univ_of_forall
    rintro (_ | ⟨i,s,n⟩)
    · exact ha
    have he : leg i ⁻¹' U = univ := (ho.preimage (cont_leg i)).eq_univ ⟨tip, ha⟩
    exact (show node s n ∈ leg i ⁻¹' U by rw [he]; trivial)
  refine preconnectedSpace_iff_clopen.mpr fun U ho ↦ ?_
  by_cases ha : apex ∈ U
  · exact Or.inr (h ho ha)
  exact Or.inl (by simpa using congrArg compl (h ho.compl ha))

private def arm (i : ℕ) : Set Space := leg i '' {tip}ᶜ

private theorem arm_open (i : ℕ) : IsOpen (arm i) :=
  open_leg i isClosed_singleton.isOpen_compl (by simp)

@[simp] private theorem point_arm {i j : ℕ} {s : Bool × ℕ} {n : List (Bool × ℕ)} :
    point i s n ∈ arm j ↔ i = j := by
  constructor
  · rintro ⟨(_ | ⟨t,m⟩), _, h⟩
    · cases h
    exact (point.inj h).1.symm
  rintro rfl
  exact ⟨node s n, by simp, rfl⟩

private theorem trace {U : Set Space} {i : ℕ} {s : Bool × ℕ} {n : List (Bool × ℕ)}
    (h : point i s n ∈ interior (closure U)) :
    node s n ∈ interior (closure (leg i ⁻¹' U)) := by
  have ho := ((isOpen_interior (s := closure U)).preimage (cont_leg i)).inter
    (isClosed_singleton (x := tip)).isOpen_compl
  refine interior_maximal ?_ ho ⟨h, by simp⟩
  rintro x ⟨hx, hn⟩
  refine mem_closure_iff.mpr fun V hv he ↦ ?_
  obtain ⟨_, ⟨z, hz, rfl⟩, hu⟩ := mem_closure_iff.mp (interior_subset hx) _
    (open_leg i (hv.inter isClosed_singleton.isOpen_compl) (by simp))
    (mem_image_of_mem _ ⟨he, hn⟩)
  exact ⟨z, hz.1, hu⟩

private def assemble (B : ℕ → Set Arm) : Set Space := insert apex (⋃ i, leg i '' B i)

private theorem trace_assemble {B : ℕ → Set Arm} (h : ∀ i, tip ∈ B i) (i : ℕ) :
    leg i ⁻¹' assemble B = B i := by
  ext x
  refine ⟨?_, fun hx ↦ Or.inr (mem_iUnion.mpr ⟨i, mem_image_of_mem _ hx⟩)⟩
  cases x with
  | nil => exact fun _ ↦ h i
  | cons s n =>
    rintro (he | he)
    · cases he
    obtain ⟨j, (_ | ⟨t,m⟩), hj, he⟩ := mem_iUnion.mp he
    · cases he
    obtain ⟨rfl, rfl, rfl⟩ := point.inj he
    exact hj

private theorem shrink_apex {U : Set Space} (hu : IsOpen U) (ha : apex ∈ U) :
    ∃ W, IsRegularOpen W ∧ apex ∈ W ∧ W ⊆ U := by
  classical
  have h (i : ℕ) : ∃ B, IsRegularOpen B ∧ tip ∈ B ∧ B ⊆ leg i ⁻¹' U ∧
      (univ ⊆ leg i ⁻¹' U → univ ⊆ B) := by
    by_cases hi : univ ⊆ leg i ⁻¹' U
    · exact ⟨univ, isRegularOpen_univ, trivial, hi, fun _ ↦ Subset.rfl⟩
    obtain ⟨B, hb, ht, hs⟩ := (semiregularSpace_iff_isRegularOpen.mp
      (inferInstance : SemiregularSpace Arm)).exists_subset_of_mem_open
        (show tip ∈ leg i ⁻¹' U from ha) (hu.1 i)
    exact ⟨B, hb, ht, hs, fun he ↦ (hi he).elim⟩
  choose B hr ht hs he using h
  have ho : IsOpen (assemble B) := by
    refine ⟨fun i ↦ ?_, fun _ ↦ (hu.2 ha).mono fun i hi ↦ ?_⟩
    · rw [trace_assemble ht]
      exact (hr i).isOpen
    rw [trace_assemble ht]
    exact he i hi
  refine ⟨assemble B, ?_, mem_insert _ _, insert_subset ha
    (iUnion_subset fun i ↦ image_subset_iff.mpr (hs i))⟩
  refine Subset.antisymm ?_ (interior_maximal subset_closure ho)
  rintro (_ | ⟨i,s,n⟩) hx
  · exact mem_insert _ _
  have hm := trace hx
  rw [trace_assemble ht, hr i] at hm
  exact Or.inr (mem_iUnion.mpr ⟨i, mem_image_of_mem _ hm⟩)


private theorem no_other {i j : ℕ} {s : Bool × ℕ} {n : List (Bool × ℕ)}
    (h : point j s n ∈ closure (arm i)) :
    j = i := by
  obtain ⟨(_ | ⟨k,t,m⟩), hk, he⟩ := mem_closure_iff.mp h _ (arm_open j) (point_arm.mpr rfl)
  · obtain ⟨(_ | _), hx, h⟩ := hk
    · exact (hx rfl).elim
    cases h
  exact (point_arm.mp hk).symm.trans (point_arm.mp he)

instance : SemiregularSpace Space := by
  refine semiregularSpace_iff_isRegularOpen.mpr
    (isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) ?_)
  rintro (_ | ⟨i,s,n⟩) U hx hu
  · exact shrink_apex hu hx
  obtain ⟨V, hv, he, hs⟩ := (semiregularSpace_iff_isRegularOpen.mp
    (inferInstance : SemiregularSpace Arm)).exists_subset_of_mem_open
      (show node s n ∈ leg i ⁻¹' U ∩ {tip}ᶜ from ⟨hx, by simp⟩)
      ((hu.1 i).inter isClosed_singleton.isOpen_compl)
  have ho := open_leg i hv.isOpen (fun h ↦ (hs h).2 rfl)
  have hsub : leg i '' V ⊆ arm i := image_mono (hs.trans inter_subset_right)
  refine ⟨leg i '' V, ?_, mem_image_of_mem _ he, image_subset_iff.mpr (hs.trans inter_subset_left)⟩
  refine Subset.antisymm ?_ (interior_maximal subset_closure ho)
  rintro (_ | ⟨j,t,m⟩) hy
  · have h : IsOpen (leg (i+1) ⁻¹' interior (closure (leg i '' V))) :=
      isOpen_interior.preimage (cont_leg _)
    obtain ⟨j, hj⟩ := (h tip false ⟨tip, CofiniteTree.self_mem_block _ _, hy⟩).exists
    have hm : point (i+1) (false,j) [] ∈ interior (closure (leg i '' V)) := hj
    exact (Nat.succ_ne_self i (no_other (closure_mono hsub (interior_subset hm)))).elim
  obtain rfl := no_other (closure_mono hsub (interior_subset hy))
  have hm := trace hy
  rw [preimage_image_eq _ (injective _), hv] at hm
  exact mem_image_of_mem _ hm

instance : LocallyConnectedSpace Space := by
  refine locallyConnectedSpace_iff_subsets_isOpen_isConnected.mpr fun x U hu ↦ ?_
  obtain ⟨O, ho, hop, hx⟩ := mem_nhds_iff.mp hu
  cases x with
  | point i s n =>
    obtain ⟨B, ⟨hb, he, hc⟩, hs⟩ := (LocallyConnectedSpace.open_connected_basis
      (node s n)).mem_iff.mp (((hop.1 i).inter isClosed_singleton.isOpen_compl).mem_nhds
        (show node s n ∈ leg i ⁻¹' O ∩ {tip}ᶜ from ⟨hx, by simp⟩))
    exact ⟨_, (image_subset_iff.mpr (hs.trans inter_subset_left)).trans ho,
      open_leg i hb (fun h ↦ (hs h).2 rfl), mem_image_of_mem _ he,
      hc.image _ (cont_leg i).continuousOn⟩
  | apex =>
    have h (i : ℕ) : ∃ B, IsOpen B ∧ IsConnected B ∧ tip ∈ B ∧ B ⊆ leg i ⁻¹' O ∧
        (univ ⊆ leg i ⁻¹' O → univ ⊆ B) := by
      by_cases hi : univ ⊆ leg i ⁻¹' O
      · exact ⟨univ, isOpen_univ, ⟨univ_nonempty, isPreconnected_univ⟩, trivial, hi,
          fun _ ↦ Subset.rfl⟩
      obtain ⟨B, ⟨hb, ht, hc⟩, hs⟩ := (LocallyConnectedSpace.open_connected_basis tip).mem_iff.mp
        ((hop.1 i).mem_nhds hx)
      exact ⟨B, hb, hc, ht, hs, fun he ↦ (hi he).elim⟩
    choose B hb hc ht hs he using h
    have hB : IsOpen (assemble B) := by
      refine ⟨fun i ↦ ?_, fun _ ↦ (hop.2 hx).mono fun i hi ↦ ?_⟩
      · rw [trace_assemble ht]
        exact hb i
      rw [trace_assemble ht]
      exact he i hi
    refine ⟨assemble B, (insert_subset hx (iUnion_subset fun i ↦
      image_subset_iff.mpr (hs i))).trans ho, hB, mem_insert _ _, ⟨apex, mem_insert _ _⟩, ?_⟩
    have ha (i) : apex ∈ leg i '' B i := mem_image_of_mem _ (ht i)
    rw [assemble, insert_eq_of_mem (mem_iUnion.mpr ⟨0, ha 0⟩)]
    exact isPreconnected_iUnion ⟨apex, mem_iInter.mpr ha⟩ fun i ↦
      ((hc i).image _ (cont_leg i).continuousOn).isPreconnected

private def retract (i : ℕ) : Space → Arm
  | apex => tip
  | point j a s => if j = i then node a s else tip

private theorem continuous_retract (i : ℕ) : Continuous (retract i) := by
  refine continuous_def.mpr fun U hu ↦ ⟨fun j ↦ ?_, fun hx ↦ ?_⟩
  · rw [← preimage_comp]
    by_cases e : j = i
    · subst j
      have he : retract i ∘ leg i = id := by
        funext z
        cases z
        · rfl
        exact ite_eq_left (Eq.refl i)
      rwa [he, preimage_id]
    have he : retract i ∘ leg j = fun _ ↦ tip := by
      funext z
      cases z
      · rfl
      exact ite_eq_right e
    rw [he]
    exact hu.preimage continuous_const
  refine (eventually_gt_atTop i).mono ?_
  rintro j hj (_ | ⟨a,s⟩) _
  · exact hx
  change (if j = i then node a s else tip) ∈ U
  rw [ite_eq_right hj.ne']
  exact hx

instance : KCSpace Space where
  isClosed_of_isCompact K hk := by
    refine isOpen_compl_iff.mp ⟨fun i ↦ ?_, fun ha ↦ ?_⟩
    · rw [preimage_compl, isOpen_compl_iff]
      apply Set.Finite.isClosed
      refine (AnticompactSpace.finite_of_isCompact _ (hk.image (continuous_retract i))).subset ?_
      intro x hx
      refine ⟨leg i x, hx, ?_⟩
      cases x
      · rfl
      exact ite_eq_left rfl
    obtain ⟨F,hF⟩ := hk.elim_finite_subcover arm arm_open (by
      rintro (_ | ⟨i,s,n⟩) hx
      · exact (ha hx).elim
      exact mem_iUnion.mpr ⟨i, point_arm.mpr rfl⟩)
    obtain ⟨N,hN⟩ := F.finite_toSet.bddAbove
    refine (eventually_gt_atTop N).mono ?_
    rintro i hi (_ | ⟨a,s⟩) _
    · exact ha
    intro hx
    obtain ⟨j,hj,hm⟩ := mem_iUnion₂.mp (hF hx)
    have he : i = j := point_arm.mp hm
    exact (not_le_of_gt hi) (hN (he.symm ▸ hj))

instance : UniqueSequentialLimitsSpace Space where
  eq_of_tendsto {u a b} ha hb := by
    have he (i : ℕ) : retract i a = retract i b := by
      obtain ⟨n, hn, hm⟩ := ((SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _
        (((continuous_retract i).tendsto a).comp ha)).and
        (SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _
          (((continuous_retract i).tendsto b).comp hb))).exists
      exact hn.symm.trans hm
    rcases a with _ | ⟨i,x,y⟩ <;> rcases b with _ | ⟨j,s,t⟩
    · rfl
    · have h := he j
      simp [retract, tip, node] at h
    · have h := he i
      simp [retract, tip, node] at h
    by_cases h : j = i
    · subst j
      have hh := he i
      simp only [retract] at hh
      obtain ⟨rfl, rfl⟩ := List.cons.inj hh
      rfl
    have hh := he i
    simp [retract, tip, node, h] at hh

/-- Pick one non-root point in each arm. -/
theorem not_sequentiallyDiscrete : ¬ SequentiallyDiscreteSpace Space := by
  intro h
  let u := fun i ↦ point i (false, 0) []
  have ht : Tendsto u atTop (𝓝 apex) :=
    tendsto_nhds.mpr fun U ho hx ↦ (ho.2 hx).mono fun i hi ↦ hi (mem_univ (node (false, 0) []))
  obtain ⟨_, he⟩ := (h.eventually_eq_of_tendsto u apex ht).exists
  cases he

/-- Even one arm obstructs Hausdorff separation. -/
theorem not_t2 : ¬ T2Space Space := by
  intro _
  apply UltrafilterBlockTree.not_t2
  constructor
  intro x y hn
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ :=
    t2_separation (show leg 0 x ≠ leg 0 y from fun e ↦ hn (injective 0 e))
  exact ⟨_, _, hu.preimage (cont_leg 0), hv.preimage (cont_leg 0), hx, hy, hd.preimage _⟩

end ShrinkingTreeWedge

end TopologyByExample
