/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
public import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Topology.Separation.GDelta
import Mathlib.Topology.Compactness.Lindelof

/-!
# Compact covers for interval function spaces on one-point ideal extensions

Give an isolated set T an extra point p whose neighbourhoods may omit any
member of a fixed proper σ-ideal containing the countable sets. A map to
the unit interval is continuous exactly when it agrees with its value at p
outside some small set. Each fixed small support thus gives a closed subset
of the full cube, and the resulting compact family covers Cₚ(X, [0,1]).

The function space is never Lindelöf. Prescribing zero at p and one at
every other point works for every countable subcollection of these closed
conditions but fails for the entire collection.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public section

open Set Topology TopologicalSpace
open TopologyByExample.OpenProblems.QagtPartQ3

namespace TopologyByExample.OpenProblems.Resolved.CpIdeal

/-- A proper σ-ideal containing all countable subsets. -/
structure Sys (T : Type) where
  /-- Sets which a neighbourhood of the extra point may omit. -/
  small : Set T → Prop
  count : ∀ A : Set T, A.Countable → small A
  mono : ∀ {A B : Set T}, A ⊆ B → small B → small A
  union : ∀ {A B : Set T}, small A → small B → small (A ∪ B)
  iunion : ∀ A : ℕ → Set T, (∀ n, small (A n)) → small (⋃ n, A n)
  proper : ¬small univ

variable {T : Type}

/-- Isolated points indexed by T together with one point at infinity. -/
inductive X (I : Sys T)
  /-- The extra point. -/
  | p
  /-- An isolated point. -/
  | d (t : T)

variable (I : Sys T)

instance : TopologicalSpace (X I) where
  IsOpen U := X.p ∈ U → I.small {t | X.d t ∉ U}
  isOpen_univ := fun _ ↦ I.count _ (by simp)
  isOpen_inter U V hu hv h := by
    refine I.mono ?_ (I.union (hu h.1) (hv h.2))
    intro t ht
    exact not_and_or.mp ht
  isOpen_sUnion S hs h := by
    obtain ⟨U, hu, hp⟩ := mem_sUnion.mp h
    refine I.mono ?_ (hs U hu hp)
    intro t ht hm
    exact ht (mem_sUnion_of_mem hm hu)

theorem open_iff {U : Set (X I)} :
    IsOpen U ↔ (X.p ∈ U → I.small {t | X.d t ∉ U}) := Iff.rfl

instance : T1Space (X I) where
  t1 x := by
    rw [← isOpen_compl_iff, open_iff]
    intro h
    cases x with
    | p => exact (h rfl).elim
    | d t =>
      apply I.count
      exact (countable_singleton t).mono fun r hr ↦ X.d.inj (of_not_not hr)

instance : ZeroDimensionalSpace (X I) := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ IsClopen.isOpen h) ?_
  intro x U hx hu
  cases x with
  | d t =>
    have ho : IsOpen ({X.d t} : Set (X I)) := (open_iff I).mpr (by simp)
    exact ⟨_, ⟨isClosed_singleton, ho⟩, rfl, singleton_subset_iff.mpr hx⟩
  | p =>
    have hc : IsClosed U := isOpen_compl_iff.mp ((open_iff I).mpr fun hn ↦ (hn hx).elim)
    exact ⟨U, ⟨hc, hu⟩, hx, subset_rfl⟩

/-- The special case of the countable ideal gives a Lindelöf domain. -/
theorem lindelof (hc : ∀ A, I.small A → A.Countable) : LindelofSpace (X I) := by
  refine ⟨isLindelof_iff_countable_subcover.mpr fun {ι} U ho hU ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hU (mem_univ X.p))
  have h : (U i)ᶜ.Countable := by
    refine ((hc _ ((open_iff I).mp (ho i) hi)).image (X.d (I := I))).mono ?_
    intro x hx
    cases x with
    | p => exact (hx hi).elim
    | d t => exact ⟨t, hx, rfl⟩
  obtain ⟨S, hs, ht⟩ := h.isLindelof.elim_countable_subcover U ho fun x _ ↦ hU (mem_univ x)
  refine ⟨insert i S, hs.insert i, fun x _ ↦ ?_⟩
  by_cases hx : x ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, mem_insert _ _, hx⟩
  obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp (ht hx)
  exact mem_iUnion₂.mpr ⟨j, mem_insert_of_mem _ hj, hxj⟩

private theorem extend (f : X I → unitInterval) (A : Set T) (ha : I.small A)
    (hf : ∀ t ∉ A, f (X.d t) = f X.p) : Continuous f := by
  refine continuous_def.mpr fun V _ ↦ (open_iff I).mpr fun hp ↦ I.mono ?_ ha
  intro t ht
  by_contra hn
  exact ht (show f (X.d t) ∈ V from (hf t hn).symm ▸ (show f X.p ∈ V from hp))

private theorem exceptions (f : CpUnitInterval (X I)) :
    I.small {t | f.val (X.d t) ≠ f.val X.p} := by
  obtain ⟨V, hv, he⟩ := (isClosed_singleton (x := f.val X.p)).isGδ.eq_iInter_nat
  have hm : f.val X.p ∈ ⋂ n, V n := he ▸ mem_singleton _
  have h (n : ℕ) := (open_iff I).mp ((hv n).preimage f.property)
    (show X.p ∈ f.val ⁻¹' V n from mem_iInter.mp hm n)
  refine I.mono ?_ (I.iunion _ h)
  intro t ht
  by_contra hn
  apply ht
  change f.val (X.d t) ∈ ({f.val X.p} : Set unitInterval)
  rw [he]
  exact mem_iInter.mpr fun n ↦ by_contra fun h ↦ hn (mem_iUnion.mpr ⟨n, h⟩)

/-- Compact pieces indexed monotonically by small supports. -/
theorem pieces : ∃ D : Set T → Set (CpUnitInterval (X I)),
    (∀ A, I.small A → IsCompact (D A)) ∧ Monotone D ∧ ∀ z, ∃ A, I.small A ∧ z ∈ D A := by
  let D (A : Set T) := {f : CpUnitInterval (X I) | ∀ t ∉ A, f.val (X.d t) = f.val X.p}
  refine ⟨D, fun A ha ↦ ?_, fun _ _ h _ hf t ht ↦ hf t (fun hx ↦ ht (h hx)), fun f ↦ ?_⟩
  · have hi : IsInducing (Subtype.val : CpUnitInterval (X I) → X I → unitInterval) := ⟨rfl⟩
    have he : Subtype.val '' D A = ⋂ t ∈ Aᶜ,
        {f : X I → unitInterval | f (X.d t) = f X.p} := by
      ext f
      constructor
      · rintro ⟨g, hg, rfl⟩
        exact mem_iInter₂.mpr fun t ht ↦ hg t ht
      intro hf
      have h : ∀ t ∉ A, f (X.d t) = f X.p := fun t ht ↦ mem_iInter₂.mp hf t ht
      exact ⟨⟨f, extend I f A ha h⟩, h, rfl⟩
    rw [hi.isCompact_iff, he]
    apply IsClosed.isCompact
    refine isClosed_biInter fun t _ ↦ ?_
    exact isClosed_eq (continuous_apply (X.d t)) (continuous_apply X.p)
  exact ⟨_, exceptions I f, fun t ht ↦ of_not_not ht⟩

/-- No such pointwise function space with interval values is Lindelöf. -/
theorem not_lindelof : ¬ LindelofSpace (CpUnitInterval (X I)) := by
  classical
  intro hl
  let F (t : T) := {f : CpUnitInterval (X I) | f.val X.p = 0} ∩
    {f : CpUnitInterval (X I) | f.val (X.d t) = 1}
  have ev (x : X I) : Continuous (fun f : CpUnitInterval (X I) ↦ f.val x) :=
    (continuous_apply x).comp continuous_subtypeVal
  have hc (t : T) : IsClosed (F t) := (isClosed_eq (ev _) continuous_const).inter
    (isClosed_eq (ev _) continuous_const)
  have step (A : Set T) (ha : A.Countable) : (univ ∩ ⋂ t ∈ A, F t).Nonempty := by
    let g (x : X I) : unitInterval := if x ∈ X.d '' A then 1 else 0
    have hp : g X.p = 0 := by simp [g]
    have hg : Continuous g := by
      refine extend I g A (I.count _ ha) fun t ht ↦ ?_
      rw [hp]
      simp [g, ht]
    refine ⟨⟨g, hg⟩, mem_univ _, mem_iInter₂.mpr fun t ht ↦ ⟨hp, ?_⟩⟩
    exact ite_eq_left (mem_image_of_mem _ ht)
  obtain ⟨f, -, hf⟩ := isLindelof_univ.inter_iInter_nonempty F hc step
  apply I.proper
  refine I.mono ?_ (exceptions I f)
  intro t _
  obtain ⟨hp, ht⟩ := mem_iInter.mp hf t
  exact fun he ↦ zero_ne_one (hp.symm.trans (he.symm.trans ht))

end TopologyByExample.OpenProblems.Resolved.CpIdeal
