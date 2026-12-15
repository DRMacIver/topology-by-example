/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.MeasurableExamples
public import TopologyByExample.Theorems.FiniteDimensionalSobriety
import all TopologyByExample.Theorems.BelowMeasurable

/-!
# Door spaces and measurable cardinals

Nonempty open sets consisting entirely of nonisolated points generate
an ultrafilter if there are any such sets. Failure of countable dimension
forces this ultrafilter to be free and countably complete.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology

namespace TopologyByExample.DoorSpace

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Below the first measurable cardinal a door space is a countable union
of discrete subspaces. -/
theorem countableDimensional_of_below [DoorSpace X] [h : BelowMeasurable X] :
    CountableDimensionalSpace X := by
  classical
  let D := {x : X | ¬ IsOpen ({x} : Set X)}
  let large (S : Set X) := ∃ U, IsOpen U ∧ U.Nonempty ∧ U ⊆ D ∧ U ⊆ S
  have closed {S : Set X} (hs : ¬large S) {A : Set X} (ha : A ⊆ D ∩ S) : IsClosed A := by
    rcases A.eq_empty_or_nonempty with rfl | hne
    · exact isClosed_empty
    exact (DoorSpace.out A).resolve_left fun ho ↦
      hs ⟨A, ho, hne, ha.trans inter_subset_left, ha.trans inter_subset_right⟩
  have cover (A : ℕ → Set X) (ha : ∀ n, ¬large (A n)) (hc : D ⊆ ⋃ n, A n) :
      CountableDimensionalSpace X := by
    let Z : ℕ → Set X
      | 0 => Dᶜ
      | n + 1 => D ∩ A n
    refine ⟨Z, eq_univ_of_forall fun x ↦ ?_, fun n ↦ ?_⟩
    · by_cases hx : x ∈ D
      · obtain ⟨n, hn⟩ := mem_iUnion.mp (hc hx)
        exact mem_iUnion.mpr ⟨n+1, show x ∈ D ∩ A n from ⟨hx, hn⟩⟩
      exact mem_iUnion.mpr ⟨0, hx⟩
    have hd : IsDiscrete (Z n) := by
      cases n with
      | zero =>
        refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
          ⟨{x}, not_not.mp hx, inter_eq_left.mpr (singleton_subset_iff.mpr hx)⟩
      | succ n =>
        exact isDiscrete_iff_forall_mem_exists_isClosed.mpr fun S hs ↦
          ⟨S, closed (ha n) hs, inter_eq_self_of_subset_left hs⟩
    have := isDiscrete_iff_discreteTopology.mp hd
    infer_instance
  by_contra hn
  have hu : large univ := by
    by_contra he
    exact hn (cover (fun _ ↦ univ) (fun _ ↦ he) (fun x _ ↦ mem_iUnion.mpr ⟨0, mem_univ x⟩))
  have hinter {S T : Set X} (hs : large S) (ht : large T) : large (S ∩ T) := by
    obtain ⟨U, ho, ⟨x, hx⟩, hd, hu⟩ := hs
    obtain ⟨V, hv, ⟨y, hy⟩, hd', ht'⟩ := ht
    refine ⟨U ∩ V, ho.inter hv, ?_, inter_subset_left.trans hd, inter_subset_inter hu ht'⟩
    exact not_disjoint_iff_nonempty_inter.mp (not_separated (hd hx) (hd' hy) ho hv hx hy)
  let F : Filter X :=
    { sets := {S | large S}
      univ_sets := hu
      sets_of_superset := by
        rintro _ _ ⟨U, ho, he, hd, hs⟩ hst
        exact ⟨U, ho, he, hd, hs.trans hst⟩
      inter_sets := hinter }
  have hf (S : Set X) : Sᶜ ∉ F ↔ S ∈ F := by
    change ¬ large Sᶜ ↔ large S
    constructor
    · intro hc
      obtain ⟨U, ho, he, hd, -⟩ := hu
      have hs : IsClosed (D ∩ Sᶜ) := closed hc subset_rfl
      have hu' : (U \ (D ∩ Sᶜ)).Nonempty := by
        rw [sdiff_nonempty]
        exact fun hsub ↦ hc ⟨U, ho, he, hd, hsub.trans inter_subset_right⟩
      exact ⟨_, ho.sdiff hs, hu', sdiff_subset.trans hd,
        fun _ hx ↦ by_contra fun he ↦ hx.2 ⟨hd hx.1, he⟩⟩
    intro hs hc
    obtain ⟨U, -, ⟨x, hx⟩, -, hsub⟩ := hinter hs hc
    exact (hsub hx).2 (hsub hx).1
  let v := Ultrafilter.ofComplNotMemIff F hf
  have hi : CountableInterFilter (v : Filter X) := by
    constructor
    intro S hs hm
    rcases S.eq_empty_or_nonempty with rfl | hne
    · simp
    obtain ⟨f, rfl⟩ := hs.exists_eq_range hne
    rw [sInter_range]
    by_contra hc
    let A : ℕ → Set X
      | 0 => ⋂ n, f n
      | n+1 => (f n)ᶜ
    apply hn
    apply cover A
    · rintro (_ | n)
      · exact hc
      exact (hf (f n)).mpr (hm _ (mem_range_self n))
    intro x _
    by_cases hx : ∀ n, x ∈ f n
    · exact mem_iUnion.mpr ⟨0, mem_iInter.mpr hx⟩
    obtain ⟨n, hn⟩ := not_forall.mp hx
    exact mem_iUnion.mpr ⟨n+1, hn⟩
  obtain ⟨x, hx⟩ := h.out v hi
  obtain ⟨U, ho, ⟨y, hy⟩, hd, hs⟩ := (show large {x} from hx)
  have he : U = {x} := Subset.antisymm hs (singleton_subset_iff.mpr (hs hy ▸ hy))
  exact hd hy (by rw [show y = x from hs hy, ← he]; exact ho)

@[instance_reducible]
private def topology {A : Type u} (v : Ultrafilter A) : TopologicalSpace A where
  IsOpen S := S ∈ v ∨ S = ∅
  isOpen_univ := Or.inl univ_mem
  isOpen_inter S T := by
    rintro (hs | rfl) (ht | rfl)
    exacts [Or.inl (inter_mem hs ht), Or.inr (inter_empty _), Or.inr (empty_inter _),
      Or.inr (empty_inter _)]
  isOpen_sUnion S hs := by
    by_cases h : ∃ s ∈ S, s ∈ v
    · obtain ⟨s, hs, hv⟩ := h
      exact Or.inl (mem_of_superset hv (subset_sUnion_of_mem hs))
    exact Or.inr (sUnion_eq_empty.mpr fun s hm ↦ (hs s hm).resolve_left fun hv ↦ h ⟨s, hm, hv⟩)

/-- The free countably complete ultrafilter topology is a door topology
with no countable cover by zero-dimensional subspaces. -/
theorem exists_not_countableDimensional_iff :
    (∃ (X : Type u) (_ : TopologicalSpace X), DoorSpace X ∧ ¬CountableDimensionalSpace X) ↔
      ∃ A : Type u, BelowMeasurable.MeasurableSize A := by
  rw [← BelowMeasurable.exists_not_below_iff]
  constructor
  · rintro ⟨X, t, hd, hn⟩
    exact ⟨X, fun h ↦ hn countableDimensional_of_below⟩
  rintro ⟨A, ha⟩
  have hex : ∃ v : Ultrafilter A, CountableInterFilter (v : Filter A) ∧ ∀ x, {x} ∉ v := by
    by_contra! h
    exact ha ⟨h⟩
  obtain ⟨v, hv, hf⟩ := hex
  let : TopologicalSpace A := topology v
  have hm {U : Set A} (ho : IsOpen U) (he : U.Nonempty) : U ∈ v :=
    (show U ∈ v ∨ U = ∅ from ho).resolve_right he.ne_empty
  have : Nonempty A := (Ultrafilter.nonempty_of_mem (univ_mem : univ ∈ v)).to_subtype.map
    Subtype.val
  have : T1Space A :=
    ⟨fun x ↦ isOpen_compl_iff.mp (Or.inl (Ultrafilter.compl_mem_iff_notMem.mpr (hf x)))⟩
  have : PreirreducibleSpace A := by
    refine ⟨fun U V hu hV he he' ↦ ?_⟩
    rw [univ_inter] at he he' ⊢
    exact Ultrafilter.nonempty_of_mem (inter_mem (hm hu he) (hm hV he'))
  have : BaireSpace A := by
    refine ⟨fun f ho hd ↦ dense_iff_inter_open.mpr fun U hu he ↦ ?_⟩
    have hi : (⋂ n, f n) ∈ (v : Filter A) :=
      countable_iInter_mem.mpr fun n ↦ hm (ho n) (hd n).nonempty
    exact Ultrafilter.nonempty_of_mem (inter_mem (hm hu he) hi)
  refine ⟨A, topology v, ⟨fun s ↦ ?_⟩, fun hd ↦ ?_⟩
  · exact (v.mem_or_compl_mem s).imp (fun hs ↦ Or.inl hs)
      (fun hs ↦ isOpen_compl_iff.mp (Or.inl hs))
  have := subsingleton_of_baire_preirreducible_t1_countableDimensional (X := A)
  let x := Classical.arbitrary A
  exact hf x (by rw [show ({x} : Set A) = univ from
    eq_univ_of_forall fun _ ↦ Subsingleton.elim _ _]; exact univ_mem)

end TopologyByExample.DoorSpace
