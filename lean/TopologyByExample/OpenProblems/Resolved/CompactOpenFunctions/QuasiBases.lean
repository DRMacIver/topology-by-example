/-
Copyright (c) 2026 Yoshito Ishiki. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Yoshito Ishiki
-/
module

public import Mathlib.SetTheory.Cardinal.Order
public import Mathlib.Topology.Compactness.Paracompact
public import TopologyByExample.OpenProblems.Resolved.CompactOpenFunctions.Rows

/-!
# Closed quasi-bases and homogeneous layers

Partition each row according to its membership profiles. Closed layers of these profiles
are discrete and form a network as the row and the layer vary.

This file was written by Codex (OpenAI’s GPT-6) working under the direction of Yoshito Ishiki.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.CompactOpenFunctions

namespace M1M3

open Set Filter
open scoped Topology

variable {X : Type} [t : TopologicalSpace X] {ι κ : Type*}

private theorem outside_stratum (S : ClosedStratification t) {C : Set X} (hC : IsClosed C)
    {x : X} (hx : x ∉ C) : ∃ n, x ∉ closure (S.neigh n C) := by
  by_contra! h
  apply hx
  rw [← S.separates C hC]
  exact mem_iInter.mpr h

private theorem strata_anti (S : ClosedStratification t) {C : Set X} (hC : IsClosed C) :
    Antitone fun n => S.neigh n C := antitone_nat_of_succ_le fun n => S.decreasing n C hC

/-- Closed pieces capped by the successive strata cannot accumulate outside their union
and the closed core. -/
theorem closed_of_stratified_closed_layers (S : ClosedStratification t) (C : Set X)
    (hC : IsClosed C) (P : ℕ → Set X) (hP : ∀ n, IsClosed (P n))
    (bound : ∀ n, P n ⊆ closure (S.neigh n C)) :
    IsClosed (C ∪ ⋃ n, P n) := by
  apply closure_eq_iff_isClosed.mp
  apply Subset.antisymm _ subset_closure
  intro x hx
  by_contra h
  have hxC : x ∉ C := fun ha => h (Or.inl ha)
  obtain ⟨N, hN⟩ := outside_stratum S hC hxC
  have contain : C ∪ ⋃ n, P n ⊆ closure (S.neigh N C) ∪ ⋃ k : Fin N, P k.val := by
    rintro z (hz | hz)
    · exact Or.inl (subset_closure (S.contains N C hC hz))
    · obtain ⟨k, hk⟩ := mem_iUnion.mp hz
      by_cases lo : k < N
      · exact Or.inr (mem_iUnion.mpr ⟨⟨k, lo⟩, hk⟩)
      · exact Or.inl (closure_mono (strata_anti S hC (Nat.le_of_not_gt lo)) (bound k hk))
  have hx' := closure_minimal contain (isClosed_closure.union
    (isClosed_iUnion_of_finite fun k : Fin N => hP k.val)) hx
  obtain ⟨k, hk⟩ := mem_iUnion.mp (hx'.resolve_left hN)
  exact h (Or.inr (mem_iUnion.mpr ⟨k.val, hk⟩))

private theorem cp_of_closed_subunions (U : ι → Set X)
    (h : ∀ J : Set ι, IsClosed (⋃ i ∈ J, U i)) :
    IndexedCP U ∧ ∀ i, IsClosed (U i) := by
  have hU i : IsClosed (U i) := by simpa using h {i}
  refine ⟨fun J => ?_, hU⟩
  rw [(h J).closure_eq]
  simp only [(hU _).closure_eq]

private theorem layered_closed_row (S : ClosedStratification t) (F : ι → Set X)
    (hF : ∀ i, IsClosed (F i)) (closedF : ∀ J : Set ι, IsClosed (⋃ i ∈ J, F i))
    (P : ℕ → ι → Set X) (closedP : ∀ n (J : Set ι), IsClosed (⋃ i ∈ J, P n i))
    (bound : ∀ n i, P n i ⊆ closure (S.neigh n (F i))) :
    IndexedCP (fun i => F i ∪ ⋃ n, P n i) ∧ ∀ i, IsClosed (F i ∪ ⋃ n, P n i) := by
  apply cp_of_closed_subunions
  intro J
  let C := ⋃ i ∈ J, F i
  let R n := ⋃ i ∈ J, P n i
  have hR (n : ℕ) : R n ⊆ closure (S.neigh n C) := by
    intro x hx
    obtain ⟨i, hi, hp⟩ := mem_iUnion₂.mp hx
    have sub : F i ⊆ C := fun _ h => mem_iUnion₂.mpr ⟨i, hi, h⟩
    exact closure_mono (S.mono n _ _ (hF i) (closedF J) sub) (bound n i hp)
  have eqn : (⋃ i ∈ J, (F i ∪ ⋃ n, P n i)) = C ∪ ⋃ n, R n := by
    ext x
    constructor
    · intro hx
      obtain ⟨i, hi, hit⟩ := mem_iUnion₂.mp hx
      rcases hit with hf | hp
      · exact Or.inl (mem_iUnion₂.mpr ⟨i, hi, hf⟩)
      · obtain ⟨n, hn⟩ := mem_iUnion.mp hp
        exact Or.inr (mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨i, hi, hn⟩⟩)
    · rintro (hc | hp)
      · obtain ⟨i, hi, hf⟩ := mem_iUnion₂.mp hc
        exact mem_iUnion₂.mpr ⟨i, hi, Or.inl hf⟩
      · obtain ⟨n, hn⟩ := mem_iUnion.mp hp
        obtain ⟨i, hi, hp⟩ := mem_iUnion₂.mp hn
        exact mem_iUnion₂.mpr ⟨i, hi, Or.inr (mem_iUnion.mpr ⟨n, hp⟩)⟩
  rw [eqn]
  exact closed_of_stratified_closed_layers S C (closedF J) R (fun n => closedP n J) hR

/-- Every closed core has a joint CP closed-neighborhood basis obtained by capping the
ordinary closed quasi-base rows with closed neighborhoods of this single core. -/
theorem closedCP_shrink_closedTargets (S : ClosedStratification t)
    (hQ : HasSigmaCPClosedQuasiBase (X := X)) (C : Set X) (hC : IsClosed C)
    (O : ι → Set X) (hO : ∀ i, IsOpen (O i)) (contains : ∀ i, C ⊆ O i) :
    ∃ E : ι → Set X, IndexedCP E ∧
      ∀ i, IsClosed (E i) ∧ C ⊆ interior (E i) ∧ E i ⊆ O i := by
  classical
  obtain ⟨Q, hcp, hclosed, hbase⟩ := hQ
  let Qpart (n : ℕ) (i : ι) := ⋃ B ∈ {B : Q n | B.val ⊆ O i}, B.val
  let P n i := closure (S.neigh n C) ∩ Qpart n i
  have fixedClosed (J : Set ι) : IsClosed (⋃ _i ∈ J, C) := by
    by_cases hJ : J.Nonempty
    · have eqn : (⋃ _i ∈ J, C) = C := by
        ext x
        simpa only [mem_iUnion, exists_const, exists_prop] using
          (show (∃ i, i ∈ J ∧ x ∈ C) ↔ x ∈ C from
            ⟨fun ⟨_, _, h⟩ => h, fun h => ⟨hJ.choose, hJ.choose_spec, h⟩⟩)
      rwa [eqn]
    · simp [not_nonempty_iff_eq_empty.mp hJ]
  have closedP n (J : Set ι) : IsClosed (⋃ i ∈ J, P n i) := by
    let L : Set (Q n) := {B | ∃ i ∈ J, B.val ⊆ O i}
    have closedL := isClosed_subunion_of_indexedCP (fun B : Q n => B.val)
      (fun B => hclosed n B.val B.property) (hcp n) L
    have eqn : (⋃ i ∈ J, P n i) = closure (S.neigh n C) ∩ ⋃ B ∈ L, B.val := by
      ext x
      constructor
      · intro hx
        obtain ⟨i, hi, hp⟩ := mem_iUnion₂.mp hx
        obtain ⟨B, hBO, hxB⟩ := mem_iUnion₂.mp hp.2
        exact ⟨hp.1, mem_iUnion₂.mpr ⟨B, ⟨i, hi, hBO⟩, hxB⟩⟩
      · rintro ⟨hs, hx⟩
        obtain ⟨B, hL, hxB⟩ := mem_iUnion₂.mp hx
        obtain ⟨i, hi, hBO⟩ := hL
        exact mem_iUnion₂.mpr ⟨i, hi, hs, mem_iUnion₂.mpr ⟨B, hBO, hxB⟩⟩
    rw [eqn]
    exact isClosed_closure.inter closedL
  let E i := C ∪ ⋃ n, P n i
  obtain ⟨hcpE, hclE⟩ := layered_closed_row S (fun _ : ι => C) (fun _ => hC) fixedClosed P
    closedP (fun _ _ => inter_subset_left)
  refine ⟨E, hcpE, fun i => ⟨hclE i, ?_, ?_⟩⟩
  · intro x hx
    obtain ⟨n, B, W, hB, hW, hxW, hWB, hBO⟩ := hbase x (O i) (hO i) (contains i hx)
    have sub : S.neigh n C ∩ W ⊆ E i := by
      rintro y ⟨hy, hyW⟩
      exact Or.inr (mem_iUnion.mpr ⟨n, subset_closure hy,
        mem_iUnion₂.mpr ⟨⟨B, hB⟩, hBO, hWB hyW⟩⟩)
    exact interior_maximal sub ((S.open_neigh n C hC).inter hW) ⟨S.contains n C hC hx, hxW⟩
  · rintro x (hx | hx)
    · exact contains i hx
    · obtain ⟨n, hn⟩ := mem_iUnion.mp hx
      obtain ⟨B, hBO, hxB⟩ := mem_iUnion₂.mp hn.2
      exact hBO hxB

/-- Membership profiles of a closed CP row. -/
def closedRowProfile (F : ι → Set X) (x : X) : Set ι := {i | x ∈ F i}

/-- The union of all members excluded by a membership profile. -/
def outsideClosedProfile (F : ι → Set X) (p : Set ι) : Set X := ⋃ i ∈ pᶜ, F i

/-- Realize the profile away from a neighbourhood of the excluded members. -/
def closedProfileLayer (S : ClosedStratification t) (F : ι → Set X) (n : ℕ) (p : Set ι) :=
  (⋂ i ∈ p, F i) \ S.neigh n (outsideClosedProfile F p)

/-- Closed homogeneous profile layers cover the space. At each fixed level a neighborhood
of x can meet only the layer with x's own membership profile. -/
theorem closedProfileLayer_spec (S : ClosedStratification t) (F : ι → Set X)
    (hF : ∀ i, IsClosed (F i)) (cp : IndexedCP F) :
    (∀ n p, IsClosed (closedProfileLayer S F n p)) ∧
    (∀ x, ∃ n, x ∈ closedProfileLayer S F n (closedRowProfile F x)) ∧
    (∀ n p x, x ∈ closedProfileLayer S F n p → closedRowProfile F x = p) ∧
    ∀ n x, ∃ V : Set X, IsOpen V ∧ x ∈ V ∧
      ∀ p, (closedProfileLayer S F n p ∩ V).Nonempty → p = closedRowProfile F x := by
  classical
  let H := outsideClosedProfile F
  have hH (p : Set ι) : IsClosed (H p) := isClosed_subunion_of_indexedCP F hF cp pᶜ
  have miss (x : X) : x ∉ H (closedRowProfile F x) := by
    intro h
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp h
    exact hi hxi
  have eqProfile n p x (h : x ∈ closedProfileLayer S F n p) : closedRowProfile F x = p := by
    apply Subset.antisymm
    · intro i hi
      by_contra hn
      exact h.2 (S.contains n (H p) (hH p) (mem_iUnion₂.mpr ⟨i, hn, hi⟩))
    · exact fun i hi => mem_iInter₂.mp h.1 i hi
  refine ⟨fun n p => (isClosed_iInter fun i => isClosed_iInter fun _ => hF i).sdiff
    (S.open_neigh n (H p) (hH p)), ?_, eqProfile, ?_⟩
  · intro x
    obtain ⟨n, hn⟩ := outside_stratum S (hH _) (miss x)
    exact ⟨n, mem_iInter₂.mpr (fun i hi => hi), fun h => hn (subset_closure h)⟩
  · intro n x
    let q := closedRowProfile F x
    let C := closure ({x} : Set X)
    let V := (H q)ᶜ ∩ S.neigh n C
    refine ⟨V, (hH q).isOpen_compl.inter (S.open_neigh n C isClosed_closure),
      ⟨miss x, S.contains n C isClosed_closure (subset_closure (mem_singleton x))⟩, ?_⟩
    rintro p ⟨z, hz, hV⟩
    apply Subset.antisymm
    · intro i hip
      by_contra hn
      exact hV.1 (mem_iUnion₂.mpr ⟨i, hn, mem_iInter₂.mp hz.1 i hip⟩)
    · intro i hiq
      by_contra hn
      have sub : C ⊆ H p := closure_minimal
        (singleton_subset_iff.mpr (mem_iUnion₂.mpr ⟨i, hn, hiq⟩)) (hH p)
      exact hz.2 (S.mono n C (H p) isClosed_closure (hH p) sub hV.2)

/-- The open separation operator induced by a stratification. -/
private def strataSide (S : ClosedStratification t) (A B : Set X) :=
  ⋃ n, S.neigh n A \ closure (S.neigh n B)

private theorem open_strataSide (S : ClosedStratification t) {A B : Set X} (hA : IsClosed A) :
    IsOpen (strataSide S A B) :=
  isOpen_iUnion fun n => (S.open_neigh n A hA).sdiff isClosed_closure

private theorem subset_strataSide (S : ClosedStratification t) {A B : Set X}
    (hA : IsClosed A) (hB : IsClosed B) (h : Disjoint A B) : A ⊆ strataSide S A B := by
  intro x hx
  obtain ⟨n, hn⟩ := outside_stratum S hB (fun hb => disjoint_left.mp h hx hb)
  exact mem_iUnion.mpr ⟨n, S.contains n A hA hx, hn⟩

private theorem disjoint_strataSides (S : ClosedStratification t) {A B D E : Set X}
    (hA : IsClosed A) (hB : IsClosed B) (hD : IsClosed D) (hE : IsClosed E)
    (hAE : A ⊆ E) (hDB : D ⊆ B) : Disjoint (strataSide S A B) (strataSide S D E) := by
  apply disjoint_left.mpr
  intro x hx hy
  obtain ⟨n, hn⟩ := mem_iUnion.mp hx
  obtain ⟨m, hm⟩ := mem_iUnion.mp hy
  rcases le_total n m with h | h
  · exact hn.2 (subset_closure (strata_anti S hB h (S.mono m D B hD hB hDB hm.1)))
  · exact hm.2 (subset_closure (strata_anti S hE h (S.mono n A E hA hE hAE hn.1)))

/-- A disjoint locally finite closed family can be enlarged to a locally finite
family of open neighborhoods from the same stratification. -/
theorem stratification_expand_disjoint_closed (S : ClosedStratification t) (D : κ → Set X)
    (hD : ∀ j, IsClosed (D j)) (lf : LocallyFinite D)
    (dis : ∀ j l, j ≠ l → Disjoint (D j) (D l)) :
    ∃ V : κ → Set X, LocallyFinite V ∧ ∀ j, IsOpen (V j) ∧ D j ⊆ V j := by
  classical
  let H j := ⋃ l : {l // l ≠ j}, D l.val
  have hH j : IsClosed (H j) :=
    (lf.comp_injective (Subtype.val_injective (p := fun l => l ≠ j))).isClosed_iUnion
      fun l => hD l.val
  have sub {j l} (hjl : j ≠ l) : D j ⊆ H l :=
    fun _ hx => mem_iUnion.mpr ⟨⟨j, hjl⟩, hx⟩
  have sep j : Disjoint (D j) (H j) := by
    apply disjoint_left.mpr
    intro x hx hy
    obtain ⟨l, hl⟩ := mem_iUnion.mp hy
    exact disjoint_left.mp (dis j l.val (Ne.symm l.property)) hx hl
  let P j := strataSide S (D j) (H j)
  have op j : IsOpen (P j) := open_strataSide S (hD j)
  have inP j : D j ⊆ P j := subset_strataSide S (hD j) (hH j) (sep j)
  have pp {j l} (hjl : j ≠ l) : Disjoint (P j) (P l) :=
    disjoint_strataSides S (hD j) (hH j) (hD l) (hH l) (sub hjl) (sub hjl.symm)
  let A := ⋃ j, D j
  let G := ⋃ j, P j
  have hA : IsClosed A := lf.isClosed_iUnion hD
  have hG : IsOpen G := isOpen_iUnion op
  have incl : A ⊆ G := iUnion_mono inP
  have sepAG : Disjoint A Gᶜ := disjoint_left.mpr fun _ ha hc => hc (incl ha)
  let W := strataSide S A Gᶜ
  have hW : IsOpen W := open_strataSide S hA
  have AW : A ⊆ W := subset_strataSide S hA hG.isClosed_compl sepAG
  have clW : closure W ⊆ G := by
    have d := disjoint_strataSides S hG.isClosed_compl hA hA hG.isClosed_compl
      (Subset.rfl) (Subset.rfl)
    have d' := d.closure_right (open_strataSide S hG.isClosed_compl)
    intro x hx
    by_contra hn
    exact disjoint_left.mp d' (subset_strataSide S hG.isClosed_compl hA sepAG.symm hn) hx
  let V j := W ∩ P j
  refine ⟨V, ?_, fun j => ⟨hW.inter (op j), fun _ hx => ⟨AW (mem_iUnion.mpr ⟨j, hx⟩), inP j hx⟩⟩⟩
  intro x
  by_cases hx : x ∈ closure W
  · obtain ⟨j, hj⟩ := mem_iUnion.mp (clW hx)
    refine ⟨P j, (op j).mem_nhds hj, (finite_singleton j).subset ?_⟩
    rintro l ⟨z, hz, hy⟩
    change l = j
    by_contra hn
    exact disjoint_left.mp (pp hn) hz.2 hy
  · refine ⟨(closure W)ᶜ, isClosed_closure.isOpen_compl.mem_nhds hx, finite_empty.subset ?_⟩
    rintro j ⟨z, hz, hnot⟩
    exact (hnot (subset_closure hz.1)).elim

end M1M3

namespace M1M3

open Set
open scoped Topology

variable {X : Type} [t : TopologicalSpace X] {ι : Type*}

/-- The open neighborhood assigned to a point by a closed-set stratification. -/
def pointStratum (S : ClosedStratification t) (n : ℕ) (x : X) : Set X :=
  S.neigh n (closure ({x} : Set X))

private theorem open_pointStratum (S : ClosedStratification t) (n : ℕ) (x : X) :
    IsOpen (pointStratum S n x) :=
  S.open_neigh n _ isClosed_closure

private theorem mem_pointStratum (S : ClosedStratification t) (n : ℕ) (x : X) :
    x ∈ pointStratum S n x :=
  S.contains n _ isClosed_closure (subset_closure (mem_singleton x))

private theorem antitone_pointStratum (S : ClosedStratification t) (x : X) :
    Antitone fun n => pointStratum S n x :=
  antitone_nat_of_succ_le fun n => S.decreasing n _ isClosed_closure

private theorem stratum_avoided (S : ClosedStratification t) {F : Set X}
    (hF : IsClosed F) {x : X} (hx : x ∉ F) : ∃ n, x ∉ closure (S.neigh n F) := by
  by_contra! h
  apply hx
  rw [← S.separates F hF]
  exact mem_iInter.mpr h

/-- Strata meeting a single sufficiently small neighborhood have their
centers in the prescribed open set. -/
theorem pointStratum_inverse_neighborhood (S : ClosedStratification t) (x : X) (O : Set X)
    (hO : IsOpen O) (hx : x ∈ O) :
    ∃ n W, IsOpen W ∧ x ∈ W ∧ ∀ z, (pointStratum S n z ∩ W).Nonempty → z ∈ O := by
  classical
  obtain ⟨n, hn⟩ := stratum_avoided S hO.isClosed_compl (not_not.mpr hx)
  refine ⟨n, (closure (S.neigh n Oᶜ))ᶜ, isClosed_closure.isOpen_compl, hn, ?_⟩
  rintro z ⟨y, hy, hW⟩
  by_contra hz
  exact hW (subset_closure (S.mono n _ _ isClosed_closure hO.isClosed_compl
    (closure_minimal (singleton_subset_iff.mpr hz) hO.isClosed_compl) hy))

/-- A well-ordered open cover cuts every closed subspace into countably
many disjoint, locally finite closed layers, subordinate to the original labels. -/
theorem stratification_closed_refinement (S : ClosedStratification t)
    (K : Set X) (hK : IsClosed K) (O : ι → Set X) (hO : ∀ a, IsOpen (O a))
    (cover : ∀ x : X, ∃ a, x ∈ O a) :
    ∃ D : ℕ → ι → Set X,
      (∀ m a, IsClosed (D m a) ∧ D m a ⊆ K ∩ O a) ∧
      (∀ x ∈ K, ∃ m a, x ∈ D m a) ∧ (∀ m, LocallyFinite (D m)) ∧
      ∀ m a b, a ≠ b → Disjoint (D m a) (D m b) := by
  classical
  let prior (a : ι) := ⋃ b ∈ {b | WellOrderingRel b a}, O b
  let D (m : ℕ) (a : ι) := (K ∩ (S.neigh m (O a)ᶜ)ᶜ) ∩ (prior a)ᶜ
  have first (x : X) : ∃ a, x ∈ O a ∧ ∀ b, x ∈ O b → ¬ WellOrderingRel b a :=
    WellOrderingRel.isWellOrder.wf.has_min {a | x ∈ O a} (cover x)
  have tooLate {x : X} {a b : ι} (ha : x ∈ O a) (hab : WellOrderingRel a b) : x ∈ prior b :=
    mem_iUnion₂.mpr ⟨a, hab, ha⟩
  have hDO (m : ℕ) (a : ι) : D m a ⊆ K ∩ O a := by
    rintro x ⟨⟨hx, hc⟩, _⟩
    refine ⟨hx, ?_⟩
    by_contra hn
    exact hc (S.contains m _ (hO a).isClosed_compl hn)
  refine ⟨D, ?_, ?_, ?_, ?_⟩
  · intro m a
    exact ⟨(hK.inter (S.open_neigh m _ (hO a).isClosed_compl).isClosed_compl).inter
      (isOpen_iUnion fun b => isOpen_iUnion fun _ => hO b).isClosed_compl, hDO m a⟩
  · intro x hx
    obtain ⟨a, ha, least⟩ := first x
    obtain ⟨m, hm⟩ := stratum_avoided S (hO a).isClosed_compl (not_not.mpr ha)
    refine ⟨m, a, ⟨hx, fun hy => hm (subset_closure hy)⟩, ?_⟩
    intro hp
    obtain ⟨b, hba, hb⟩ := mem_iUnion₂.mp hp
    exact least b hb hba
  · intro m x
    obtain ⟨a, ha, least⟩ := first x
    refine ⟨pointStratum S m x ∩ O a,
      ((open_pointStratum S m x).inter (hO a)).mem_nhds ⟨mem_pointStratum S m x, ha⟩,
      (finite_singleton a).subset ?_⟩
    rintro b ⟨y, hy, hyV⟩
    change b = a
    rcases trichotomous_of WellOrderingRel b a with before | eq | after
    · exfalso
      have hx : x ∈ (O b)ᶜ := fun hb => least b hb before
      exact hy.1.2 (S.mono m _ _ isClosed_closure (hO b).isClosed_compl
        (closure_minimal (singleton_subset_iff.mpr hx) (hO b).isClosed_compl) hyV.1)
    · exact eq
    · exact (hy.2 (tooLate hyV.2 after)).elim
  · intro m a b ne
    apply disjoint_left.mpr
    intro x ha hb
    rcases trichotomous_of WellOrderingRel a b with ab | eq | ba
    · exact hb.2 (tooLate (hDO m a ha).2 ab)
    · exact ne eq
    · exact ha.2 (tooLate (hDO m b hb).2 ba)

/-- All three arrows use the same neighborhood assignment, in their original direction. -/
def neighborhoodCube (U : X → Set X) (x : X) : Set X :=
  {z | ∃ y ∈ U x, ∃ a ∈ U y, z ∈ U a}

/-- A countable family of closed layers with locally finite open supports
gives a transitive open neighborhood at every point. -/
private theorem transitive_of_supported_layers (D E : ℕ → ι → Set X)
    (hD : ∀ k a, IsClosed (D k a)) (lfD : ∀ k, LocallyFinite (D k))
    (hE : ∀ k a, IsOpen (E k a)) (lfE : ∀ k, LocallyFinite (E k))
    (sub : ∀ k a, D k a ⊆ E k a) (cover : ∀ x : X, ∃ k a, x ∈ D k a)
    (B : X → Set X) (fits : ∀ k a x, x ∈ D k a → E k a ⊆ B x) :
    ∃ V : X → Set X, (∀ x, IsOpen (V x) ∧ x ∈ V x) ∧
      (∀ x y, y ∈ V x → V y ⊆ V x) ∧ ∀ x, V x ⊆ B x := by
  classical
  let H (k : ℕ) := ⋃ a, D k a
  have hH k : IsClosed (H k) := (lfD k).isClosed_iUnion (hD k)
  have enters x : ∃ k, x ∈ H k := by
    obtain ⟨k, a, h⟩ := cover x
    exact ⟨k, mem_iUnion.mpr ⟨a, h⟩⟩
  let rank (x : X) := Nat.find (enters x)
  let past (k : ℕ) := ⋃ j : Fin k, H j.val
  let positive (k : ℕ) (x : X) := ⋂ a ∈ {a | x ∈ E k a}, E k a
  let V (x : X) := (past (rank x))ᶜ ∩ ⋂ j : Fin (rank x + 1), positive j.val x
  have off_past x : x ∉ past (rank x) := by
    intro hx
    obtain ⟨j, hj⟩ := mem_iUnion.mp hx
    exact Nat.find_min (enters x) j.isLt hj
  have raise {x y : X} (hy : y ∈ V x) : rank x ≤ rank y := by
    by_contra! h
    exact hy.1 (mem_iUnion.mpr ⟨⟨rank y, h⟩, Nat.find_spec (enters y)⟩)
  have keep {x y : X} (hy : y ∈ V x) (k : ℕ) (hk : k ≤ rank x) (a : ι)
      (hp : x ∈ E k a) : y ∈ E k a :=
    mem_iInter₂.mp (mem_iInter.mp hy.2 ⟨k, Nat.lt_succ_of_le hk⟩) a hp
  refine ⟨V, ?_, ?_, ?_⟩
  · intro x
    have posOpen k : IsOpen (positive k x) := (lfE k).point_finite x |>.isOpen_biInter
      (fun a _ => hE k a)
    refine ⟨(isClosed_iUnion_of_finite (fun j : Fin (rank x) => hH j.val)).isOpen_compl.inter
      (isOpen_iInter_of_finite fun j : Fin (rank x + 1) => posOpen j.val),
      off_past x, mem_iInter.mpr fun j => mem_iInter₂.mpr fun a ha => ha⟩
  · intro x y hy z hz
    refine ⟨?_, mem_iInter.mpr fun j => mem_iInter₂.mpr fun a ha => ?_⟩
    · intro hp
      obtain ⟨j, hj⟩ := mem_iUnion.mp hp
      exact hz.1 (mem_iUnion.mpr ⟨j.castLE (raise hy), hj⟩)
    · have lo : j.val ≤ rank x := Nat.le_of_lt_succ j.isLt
      exact keep hz j.val (lo.trans (raise hy)) a (keep hy j.val lo a ha)
  · intro x y hy
    obtain ⟨a, ha⟩ := mem_iUnion.mp (show x ∈ H (rank x) from Nat.find_spec (enters x))
    exact fits (rank x) a x ha (keep hy (rank x) le_rfl a (sub _ _ ha))

/-- On a stratifiable space every open point-neighborhood assignment admits
a transitive open assignment contained in its third relational power. -/
theorem transitive_neighborhood_subcube (S : ClosedStratification t) (U : X → Set X)
    (hU : ∀ x, IsOpen (U x) ∧ x ∈ U x) :
    ∃ V : X → Set X, (∀ x, IsOpen (V x) ∧ x ∈ V x) ∧
      (∀ x y, y ∈ V x → V y ⊆ V x) ∧ ∀ x, V x ⊆ neighborhoodCube U x := by
  classical
  let W (n : ℕ) (a : X) := U a ∩ pointStratum S n a
  have openW n a : IsOpen (W n a) := (hU a).1.inter (open_pointStratum S n a)
  have memW n x : x ∈ W n x := ⟨(hU x).2, mem_pointStratum S n x⟩
  let A (n : ℕ) := {y : X | ∀ a, y ∈ W n a → a ∈ U y}
  have covers x : ∃ n, x ∈ closure (A n) := by
    obtain ⟨n, P, _, hx, h⟩ := pointStratum_inverse_neighborhood S x (U x) (hU x).1 (hU x).2
    exact ⟨n, subset_closure (show x ∈ A n from fun a ha => h a ⟨x, ha.2, hx⟩)⟩
  have cube (n : ℕ) (a x : X) (hxc : x ∈ closure (A n)) (hx : x ∈ W n a) :
      W n a ⊆ neighborhoodCube U x := by
    obtain ⟨y, hy, hyA⟩ := mem_closure_iff.mp hxc (U x ∩ W n a)
      ((hU x).1.inter (openW n a)) ⟨(hU x).2, hx⟩
    exact fun _ hz => ⟨y, hy.1, a, hyA a hy.2, hz.1⟩
  choose D hD covD lfD dis using fun n =>
    stratification_closed_refinement S (closure (A n)) isClosed_closure
      (W n) (openW n) (fun x => ⟨x, memW n x⟩)
  choose P lfP hP using fun n m =>
    stratification_expand_disjoint_closed S (D n m) (fun a => (hD n m a).1) (lfD n m) (dis n m)
  let E n m a := P n m a ∩ W n a
  have lfE n m : LocallyFinite (E n m) := (lfP n m).subset fun _ => inter_subset_left
  apply transitive_of_supported_layers
    (fun k => D k.unpair.1 k.unpair.2) (fun k => E k.unpair.1 k.unpair.2)
    (fun k a => (hD _ _ a).1) (fun k => lfD _ _)
    (fun k a => (hP _ _ a).1.inter (openW _ _)) (fun k => lfE _ _)
  · intro k a x hx
    exact ⟨(hP _ _ a).2 hx, ((hD _ _ a).2 hx).2⟩
  · intro x
    obtain ⟨n, hn⟩ := covers x
    obtain ⟨m, a, ha⟩ := covD n x hn
    exact ⟨Nat.pair n m, a, by simpa only [Nat.unpair_pair] using ha⟩
  · intro k a x hx
    have h := (hD _ _ _).2 hx
    exact inter_subset_right.trans (cube _ _ x h.1 h.2)

private theorem cube_inverse_neighborhood (S : ClosedStratification t) (x : X) (O : Set X)
    (hO : IsOpen O) (hx : x ∈ O) :
    ∃ n W, IsOpen W ∧ x ∈ W ∧
      ∀ z, (neighborhoodCube (pointStratum S n) z ∩ W).Nonempty → z ∈ O := by
  obtain ⟨i, P, hP, hxP, hitP⟩ := pointStratum_inverse_neighborhood S x O hO hx
  obtain ⟨j, Q, hQ, hxQ, hitQ⟩ := pointStratum_inverse_neighborhood S x P hP hxP
  obtain ⟨k, R, hR, hxR, hitR⟩ := pointStratum_inverse_neighborhood S x Q hQ hxQ
  let n := max i (max j k)
  have hi : i ≤ n := le_max_left _ _
  have hj : j ≤ n := (le_max_left j k).trans (le_max_right _ _)
  have hk : k ≤ n := (le_max_right j k).trans (le_max_right _ _)
  refine ⟨n, R, hR, hxR, ?_⟩
  rintro z ⟨w, ⟨y, hy, a, ha, hw⟩, hwR⟩
  have haQ := hitR a ⟨w, antitone_pointStratum S a hk hw, hwR⟩
  have hyP := hitQ y ⟨a, antitone_pointStratum S y hj ha, haQ⟩
  exact hitP z ⟨y, antitone_pointStratum S z hi hy, hyP⟩

/-- Transitive neighborhoods give closed CP rows by taking inverse images
of all subsets. The triple-step inverse-neighborhood condition gives cofinality. -/
theorem closedQuasiBase_of_closedStratification (S : ClosedStratification t) :
    HasSigmaCPClosedQuasiBase (X := X) := by
  classical
  choose V hV trans sub using fun n => transitive_neighborhood_subcube S (pointStratum S n)
    (fun x => ⟨open_pointStratum S n x, mem_pointStratum S n x⟩)
  apply sigmaCPClosedQuasiBase_iff_compressed.mpr
  refine ⟨V, hV, ?_⟩
  intro x O hO hx
  obtain ⟨n, W, hW, hxW, hit⟩ := cube_inverse_neighborhood S x O hO hx
  let F := {z | (V n z ∩ W).Nonempty}
  have admiss : ClosedAdmissible (V n) F := by
    intro z hz
    apply disjoint_left.mpr
    rintro y hy ⟨w, hw, hwW⟩
    exact hz ⟨w, trans n z y hy hw, hwW⟩
  refine ⟨n, F, W, isClosed_of_closedAdmissible (V n) (hV n) admiss, hW, hxW, ?_, ?_, admiss⟩
  · intro y hy
    exact ⟨y, (hV n y).2, hy⟩
  · rintro z ⟨w, hw, hwW⟩
    exact hit z ⟨w, sub n z hw, hwW⟩

/-- Ceder's pair-base, with every subfamily in a given row cushioned. -/
def HasSigmaCushionedPairBase (X : Type) [TopologicalSpace X] : Prop :=
  ∃ P : ℕ → Set (Set X × Set X),
    (∀ n (p : P n), IsOpen p.val.1 ∧ p.val.1 ⊆ p.val.2) ∧
    (∀ n (J : Set (P n)), closure (⋃ p ∈ J, p.val.1) ⊆ ⋃ p ∈ J, p.val.2) ∧
    ∀ x O, IsOpen O → x ∈ O → ∃ n, ∃ p : P n, x ∈ p.val.1 ∧ p.val.2 ⊆ O

/-- Cushioned rows stratify closed sets by excluding the closures of the
left sides that fit into the complementary target. -/
theorem closedStratification_of_cushionedPairBase (h : HasSigmaCushionedPairBase X) :
    Nonempty (ClosedStratification t) := by
  classical
  obtain ⟨P, hP, cushion, captures⟩ := h
  let C (n : ℕ) (O : Set X) := ⋃ p ∈ {p : P n | p.val.2 ⊆ O}, p.val.1
  have openC n O : IsOpen (C n O) := isOpen_iUnion fun p => isOpen_iUnion fun _ => (hP n p).1
  have closureC n O : closure (C n O) ⊆ O := by
    intro x hx
    obtain ⟨p, hp, hy⟩ := mem_iUnion₂.mp (cushion n {p | p.val.2 ⊆ O} hx)
    exact hp hy
  have grows (n : ℕ) {O G : Set X} (sub : O ⊆ G) : C n O ⊆ C n G := by
    intro x hx
    obtain ⟨p, hp, hy⟩ := mem_iUnion₂.mp hx
    exact mem_iUnion₂.mpr ⟨p, Subset.trans hp sub, hy⟩
  let S (n : ℕ) (F : Set X) := (⋃ k : Fin (n + 1), closure (C k.val Fᶜ))ᶜ
  refine ⟨⟨S, fun n F _ => (isClosed_iUnion_of_finite fun _ => isClosed_closure).isOpen_compl,
    ?_, ?_, ?_, ?_⟩⟩
  · intro n F _ x hx hp
    obtain ⟨k, hk⟩ := mem_iUnion.mp hp
    exact closureC k.val Fᶜ hk hx
  · intro n F G _ _ sub x hx hp
    obtain ⟨k, hk⟩ := mem_iUnion.mp hp
    exact hx (mem_iUnion.mpr ⟨k, closure_mono (grows k.val (compl_subset_compl.mpr sub)) hk⟩)
  · intro n F _ x hx hp
    obtain ⟨k, hk⟩ := mem_iUnion.mp hp
    exact hx (mem_iUnion.mpr ⟨k.castLE (Nat.le_succ _), hk⟩)
  · intro F hF
    apply Subset.antisymm
    · intro x hx
      by_contra hxF
      obtain ⟨n, p, hxp, hp⟩ := captures x Fᶜ hF.isOpen_compl hxF
      have hxC : x ∈ C n Fᶜ := mem_iUnion₂.mpr ⟨p, hp, hxp⟩
      obtain ⟨y, hyC, hyS⟩ := mem_closure_iff.mp (mem_iInter.mp hx n) (C n Fᶜ) (openC _ _) hxC
      exact hyS (mem_iUnion.mpr ⟨⟨n, Nat.lt_succ_self n⟩, subset_closure hyC⟩)
    · intro x hx
      apply mem_iInter.mpr
      intro n
      apply subset_closure
      intro hp
      obtain ⟨k, hk⟩ := mem_iUnion.mp hp
      exact closureC k.val Fᶜ hk hx

end M1M3

namespace M1M3.IndexedCushionedPairBase

open Set Topology

variable {X : Type} [TopologicalSpace X]

theorem assemble {I J : Type*} [Countable I] [Nonempty I]
    (inner outer : I → J → Set X)
    (opened : ∀ i j, IsOpen (inner i j))
    (enlarged : ∀ i j, inner i j ⊆ outer i j)
    (guard : ∀ i x, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧
      ∀ j, x ∉ outer i j → Disjoint W (inner i j))
    (base : ∀ x O, IsOpen O → x ∈ O → ∃ i j, x ∈ inner i j ∧ outer i j ⊆ O) :
    HasSigmaCushionedPairBase X := by
  classical
  obtain ⟨e, he⟩ := exists_surjective_nat I
  let P (n : ℕ) : Set (Set X × Set X) := range fun j => (inner (e n) j, outer (e n) j)
  refine ⟨P, ?_, ?_, ?_⟩
  · rintro n ⟨_, j, rfl⟩
    exact ⟨opened _ _, enlarged _ _⟩
  · intro n A x hx
    by_contra h
    obtain ⟨W, op, mem, avoid⟩ := guard (e n) x
    obtain ⟨z, hz, hit⟩ := mem_closure_iff.mp hx W op mem
    obtain ⟨p, hp, zp⟩ := mem_iUnion₂.mp hit
    obtain ⟨⟨_, j, rfl⟩, hA, zin⟩ := (show ∃ p : P n, p ∈ A ∧ z ∈ p.val.1 from ⟨p, hp, zp⟩)
    have out : x ∉ outer (e n) j := fun hxj =>
      h (mem_iUnion₂.mpr ⟨⟨_, ⟨j, rfl⟩⟩, hA, hxj⟩)
    exact disjoint_left.mp (avoid j out) hz zin
  · intro x O op hx
    obtain ⟨i, j, hl, hr⟩ := base x O op hx
    obtain ⟨n, rfl⟩ := he i
    exact ⟨n, ⟨_, ⟨j, rfl⟩⟩, hl, hr⟩

end M1M3.IndexedCushionedPairBase

namespace M1M3.StratifiablePunctureBands

open Set Filter
open scoped Topology

variable {X : Type} [t : TopologicalSpace X]

/-- Separate two closed sets using the first stratum that misses the other side. -/
theorem normalSpace (G : ClosedStratification t) : NormalSpace X := by
  let side (A B : Set X) := ⋃ n, G.neigh n A \ closure (G.neigh n B)
  have op {A B : Set X} (hA : IsClosed A) : IsOpen (side A B) :=
    isOpen_iUnion fun n => (G.open_neigh n _ hA).sdiff isClosed_closure
  have within {A B : Set X} (hA : IsClosed A) (hB : IsClosed B)
      (dis : Disjoint A B) : A ⊆ side A B := by
    intro x hx
    have ex : ∃ n, x ∉ closure (G.neigh n B) := by
      by_contra! h
      exact disjoint_left.mp dis hx (G.separates B hB ▸ mem_iInter.mpr h)
    obtain ⟨n, miss⟩ := ex
    exact mem_iUnion.mpr ⟨n, G.contains n _ hA hx, miss⟩
  have anti (A : Set X) (hA : IsClosed A) : Antitone (G.neigh · A) :=
    antitone_nat_of_succ_le fun n => G.decreasing n A hA
  constructor
  intro A B hA hB dis
  refine ⟨side A B, side B A, op hA, op hB, within hA hB dis,
    within hB hA dis.symm, disjoint_left.mpr ?_⟩
  intro x hx hy
  obtain ⟨n, hn⟩ := mem_iUnion.mp hx
  obtain ⟨m, hm⟩ := mem_iUnion.mp hy
  rcases le_total n m with le | le
  · exact hn.2 (subset_closure (anti B hB le hm.1))
  · exact hm.2 (subset_closure (anti A hA le hn.1))

end M1M3.StratifiablePunctureBands

end TopologyByExample.OpenProblems.Resolved.CompactOpenFunctions
