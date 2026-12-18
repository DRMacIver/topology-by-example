/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DyadicDispersion
public import TopologyByExample.Spaces.DyadicRegular
public import TopologyByExample.Spaces.DyadicCompact
public import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# A bouquet of dyadic trees

Neighbourhoods of the common tip must contain a fixed regular open set
in all but finitely many trees. A boundary point in each tree witnesses
the failure of countable paracompactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.DyadicBouquet

open DyadicTree.Tree

/-- A tree with a free ultrafilter on successor labels. -/
abbrev Arm := DyadicTree.Space

private theorem exists_core : ∃ B : Set Arm, IsRegularOpen B ∧ tip ∈ B ∧ B ≠ univ := by
  let y : Arm := node [] 0
  obtain ⟨B, hb, ht, hs⟩ := (semiregularSpace_iff_isRegularOpen.mp
    (inferInstance : SemiregularSpace Arm)).exists_subset_of_mem_open
      (show tip ∈ ({y}ᶜ : Set Arm) by simp [y]) isClosed_singleton.isOpen_compl
  exact ⟨B, hb, ht, fun e ↦ hs (e.symm ▸ mem_univ y) rfl⟩

/-- A fixed proper regular open neighbourhood of the tip. -/
noncomputable def core : Set Arm := exists_core.choose

private theorem reg : IsRegularOpen core := exists_core.choose_spec.1

private theorem contains : tip ∈ core := exists_core.choose_spec.2.1

private theorem boundary : ∃ x ∈ closure core, x ∉ core := by
  let : PreconnectedSpace Arm := DyadicTree.preconnected
  by_contra! h
  have hc : IsClopen core := ⟨isClosed_of_closure_subset fun _ hx ↦ h _ hx, reg.isOpen⟩
  exact exists_core.choose_spec.2.2 (hc.eq_univ ⟨_, contains⟩)

/-- Copies of the dyadic tree joined at their tips. -/
inductive Space
  /-- The common tip. -/
  | apex
  /-- A node on one of the arms. -/
  | point (i : ℕ) (s : List ℕ) (n : ℤ)

open Space

/-- The inclusion of one tree. -/
def leg (i : ℕ) : Arm → Space
  | tip => apex
  | node s n => point i s n

private theorem injective (i : ℕ) : Function.Injective (leg i) := by
  rintro (_ | _) (_ | _) h <;> simp_all [leg]

instance : Countable Space := by
  refine Function.Surjective.countable (f := fun p : ℕ × Arm ↦ leg p.1 p.2) ?_
  rintro (_ | ⟨i,s,n⟩)
  · exact ⟨(0, tip), rfl⟩
  exact ⟨(i, node s n), rfl⟩

instance : Nontrivial Space := ⟨apex, point 0 [] 0, by simp⟩

instance : TopologicalSpace Space where
  IsOpen U := (∀ i, IsOpen (leg i ⁻¹' U)) ∧ (apex ∈ U → ∀ᶠ i in atTop, core ⊆ leg i ⁻¹' U)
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
  let : PreconnectedSpace Arm := DyadicTree.preconnected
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

@[simp] private theorem point_arm {i j : ℕ} {s : List ℕ} {n : ℤ} :
    point i s n ∈ arm j ↔ i = j := by
  constructor
  · rintro ⟨(_ | ⟨t,m⟩), _, h⟩
    · cases h
    exact (point.inj h).1.symm
  rintro rfl
  exact ⟨node s n, by simp, rfl⟩

private def fold : Space → Arm
  | apex => tip
  | point _ s n => node s n

private theorem continuous_fold : ContinuousOn fold {apex}ᶜ := by
  rintro (_ | ⟨i,s,n⟩) hx
  · exact (hx rfl).elim
  apply ContinuousAt.continuousWithinAt
  refine tendsto_nhds.mpr fun U ho hu ↦ ?_
  have h := open_leg i (ho.inter (isClosed_singleton (x := tip)).isOpen_compl) (by simp)
  refine eventually_of_mem (h.mem_nhds (show point i s n ∈ _ from
    ⟨node s n, ⟨hu, by simp⟩, rfl⟩)) ?_
  rintro _ ⟨(_ | ⟨t,m⟩), hv, rfl⟩
  · exact (hv.2 rfl).elim
  exact hv.1

private theorem fold_ne {x : Space} (h : x ≠ apex) : fold x ≠ tip := by
  cases x <;> simp_all [fold]

instance : HasDispersionPoint Space := by
  refine ⟨apex, fun S hs hc ↦ ?_⟩
  have hf := DyadicTree.punctured (fold '' S) (by
    rintro _ ⟨x, hx, rfl⟩
    exact fold_ne (hs hx)) (hc.image fold (continuous_fold.mono hs))
  rintro (_ | ⟨i,s,n⟩) hx (_ | ⟨j,t,m⟩) hy
  · exact (hs hx rfl).elim
  · exact (hs hx rfl).elim
  · exact (hs hy rfl).elim
  obtain ⟨rfl, rfl⟩ := node.inj (hf (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))
  by_contra hn
  let D := ⋃ k ∈ {j : ℕ | j ≠ i}, arm k
  have ho : IsOpen D := isOpen_biUnion fun k _ ↦ arm_open k
  have hu : S ⊆ arm i ∪ D := by
    rintro (_ | ⟨k,a,b⟩) h
    · exact (hs h rfl).elim
    by_cases e : k = i
    · exact Or.inl (point_arm.mpr e)
    exact Or.inr (mem_iUnion₂.mpr ⟨k, e, point_arm.mpr rfl⟩)
  have hji : j ≠ i := fun e ↦ hn (by rw [e])
  obtain ⟨(_ | ⟨k,a,b⟩), hz, hi, he⟩ := hc _ _ (arm_open i) ho hu
    ⟨_, hx, point_arm.mpr rfl⟩ ⟨_, hy, mem_iUnion₂.mpr ⟨j, hji, point_arm.mpr rfl⟩⟩
  · exact hs hz rfl
  obtain ⟨l, hl, h⟩ := mem_iUnion₂.mp he
  exact hl ((point_arm.mp h).symm.trans (point_arm.mp hi))

private theorem finite_of_compact {K : Set Space} (hk : IsCompact K) (ha : apex ∉ K) :
    K.Finite := by
  have hs : K ⊆ {apex}ᶜ := fun x hx e ↦ ha ((show x = apex from e) ▸ hx)
  have hf := DyadicTree.finite_of_compact (hk.image_of_continuousOn (continuous_fold.mono hs))
    (by rintro ⟨x,hx,he⟩; exact fold_ne (hs hx) he)
  obtain ⟨t, ht⟩ := hk.elim_finite_subcover arm arm_open (by
    rintro (_ | ⟨i,s,n⟩) h
    · exact (ha h).elim
    exact mem_iUnion.mpr ⟨i, point_arm.mpr rfl⟩)
  apply (t.finite_toSet.biUnion fun i _ ↦ hf.image (leg i)).subset
  rintro (_ | ⟨i,s,n⟩) h
  · exact (ha h).elim
  obtain ⟨j, hj, he⟩ := mem_iUnion₂.mp (ht h)
  obtain rfl := point_arm.mp he
  exact mem_iUnion₂.mpr ⟨_, hj, _, mem_image_of_mem fold h, rfl⟩

instance : CoherentSpace Space where
  isCompact_inter K L hk _ hl _ := by
    by_cases ha : apex ∈ K
    case neg => exact ((finite_of_compact hk ha).subset inter_subset_left).isCompact
    by_cases hb : apex ∈ L
    case neg => exact ((finite_of_compact hl hb).subset inter_subset_right).isCompact
    refine isCompact_of_finite_subcover fun V ho hcov ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (show apex ∈ K ∩ L from ⟨ha,hb⟩))
    have hf := finite_of_compact (hk.inter_right (ho i).isClosed_compl) (fun h ↦ h.2 hi)
    obtain ⟨t, ht⟩ := (hf.subset (show (K ∩ L) ∩ (V i)ᶜ ⊆ K ∩ (V i)ᶜ from
      inter_subset_inter_left _ inter_subset_left)).isCompact.elim_finite_subcover V ho
        (inter_subset_left.trans hcov)
    classical
    refine ⟨insert i t, fun x hx ↦ ?_⟩
    by_cases he : x ∈ V i
    · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, he⟩
    obtain ⟨j,hj,h⟩ := mem_iUnion₂.mp (ht ⟨hx,he⟩)
    exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, h⟩


private theorem trace {U : Set Space} {i : ℕ} {s : List ℕ} {n : ℤ}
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
  | tip => exact fun _ ↦ h i
  | node s n =>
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
      (core ⊆ leg i ⁻¹' U → core ⊆ B) := by
    by_cases hi : core ⊆ leg i ⁻¹' U
    · exact ⟨core, reg, contains, hi, fun _ ↦ Subset.rfl⟩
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


private theorem no_other {i j : ℕ} {s : List ℕ} {n : ℤ} (h : point j s n ∈ closure (arm i)) :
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
    obtain ⟨N, hn⟩ := h.1 hy
    have hm := hn (DyadicTree.node_mem_tailSet.mpr (le_refl (DyadicTree.cut N [])))
    exact (Nat.succ_ne_self i (no_other (closure_mono hsub (interior_subset hm)))).elim
  obtain rfl := no_other (closure_mono hsub (interior_subset hy))
  have hm := trace hy
  rw [preimage_image_eq _ (injective _), hv] at hm
  exact mem_image_of_mem _ hm

/-- A closed discrete transversal of the boundary of the repeated open set
prevents a locally finite refinement. -/
theorem not_countablyParacompact : ¬ CountablyParacompactSpace Space := by
  intro h
  obtain ⟨(_ | ⟨s,n⟩), hx, hn⟩ := boundary
  · exact hn contains
  let U := fun k : ℕ ↦ {z | ∀ i, z = point i s n → i < k}
  have ho (k) : IsOpen (U k) := by
    refine ⟨fun i ↦ ?_, fun _ ↦ Eventually.of_forall fun i ↦ ?_⟩
    · by_cases hi : i < k
      · have he : leg i ⁻¹' U k = univ := by
          apply eq_univ_of_forall
          rintro (_ | ⟨t,m⟩) j he
          · cases he
          exact (point.inj he).1 ▸ hi
        rw [he]
        exact isOpen_univ
      have he : leg i ⁻¹' U k = {node s n}ᶜ := by
        ext x
        constructor
        · rintro hu rfl
          exact hi (hu i rfl)
        rintro hu j he
        cases x with
        | tip => cases he
        | node t m =>
          obtain ⟨rfl,rfl,rfl⟩ := point.inj he
          exact (hu rfl).elim
      rw [he]
      exact isClosed_singleton.isOpen_compl
    rintro (_ | ⟨t,m⟩) he j hj
    · cases hj
    obtain ⟨rfl,rfl,rfl⟩ := point.inj hj
    exact (hn he).elim
  have hc : ⋃₀ range U = univ := by
    apply eq_univ_of_forall
    rintro (_ | ⟨i,t,m⟩)
    · exact mem_sUnion.mpr ⟨_, mem_range_self 0, fun _ he ↦ by cases he⟩
    refine mem_sUnion.mpr ⟨_, mem_range_self (i+1), fun j he ↦ ?_⟩
    exact (point.inj he).1 ▸ Nat.lt_succ_self i
  obtain ⟨V, hv, hcov, hf, hr⟩ := h.locallyFinite_refinement _ (countable_range U)
    (forall_mem_range.mpr ho) hc
  obtain ⟨W, hw, hfin⟩ := hf apex
  obtain ⟨O, hs, hop, ha⟩ := mem_nhds_iff.mp hw
  choose k hk using fun v : V ↦ show ∃ i, v.val ⊆ U i from by
    obtain ⟨_, ⟨i, rfl⟩, hsub⟩ := hr _ v.property
    exact ⟨i, hsub⟩
  obtain ⟨N, hN⟩ := (hfin.image k).bddAbove
  obtain ⟨i, hi, hge⟩ := ((hop.2 ha).and (eventually_ge_atTop N)).exists
  obtain ⟨v, he, hm⟩ := mem_sUnion.mp (hcov.symm ▸ mem_univ (point i s n) : point i s n ∈ ⋃₀ V)
  obtain ⟨x, h₁, h₂⟩ := mem_closure_iff.mp hx _ ((hv v he).1 i) hm
  have hle : k ⟨v, he⟩ ≤ N := hN ⟨⟨v, he⟩, ⟨leg i x, h₁, hs (hi h₂)⟩, rfl⟩
  exact (not_lt_of_ge (hle.trans hge)) (hk ⟨v, he⟩ hm i rfl)

end TopologyByExample.DyadicBouquet
