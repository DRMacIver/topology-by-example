/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointPoints.Cluster
public import TopologyByExample.Forcing.JointPoints.Tight

/-!
# Countable compactness for sets of tuples

In each countable collection of open sets on finitely many coordinates there
is a single countable set of coordinates which suffices for all of them. Cluster
points on this countable set yield a finite subcover whenever the collection
covers the full product.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Joint

open TransitiveModel FarRelationRows TreePoset

variable {V : Set ZFSet.{u}} [TransitiveModel V] {I T x v U W C A : ZFSet.{u}}

/-- The open sets determined by some finite set of coordinates. -/
def basis (V : Set ZFSet.{u}) [TransitiveModel V] (I : ZFSet.{u}) :=
  ZFSet.sep (fun U ↦ ∃ v ∈ finSubsetsIn V I, U ∈ opens V I v) (powersetIn V (tuples V I))

theorem mem_basis (_hI : I ∈ V) : U ∈ basis V I ↔ ∃ v ∈ finSubsetsIn V I, U ∈ opens V I v := by
  rw [basis, ZFSet.mem_sep, and_iff_right_of_imp]
  rintro ⟨v, -, hu⟩
  exact (ZFSet.mem_sep.mp hu).1

theorem basis_mem (hI : I ∈ V) : basis V I ∈ V := by
  have hF := finSubsetsIn_mem hI
  have hO := definable_opens hI
  exact sep_mem_of_definable (by zfdef [hO]) (powersetIn_mem (tuples_mem hI))

theorem opens_union (hI : I ∈ V) (hU : U ∈ opens V I v) (hW : W ∈ opens V I v) :
    U ∪ W ∈ opens V I v := by
  have h {U : ZFSet.{u}} (hU : U ∈ opens V I v) := (mem_opens hI).mp hU
  refine (mem_opens hI).mpr ⟨union_mem (h hU).1 (h hW).1,
    fun _ hx ↦ (ZFSet.mem_union.mp hx).elim ((h hU).2.1 ·) ((h hW).2.1 ·), fun x hx ↦ ?_⟩
  rcases ZFSet.mem_union.mp hx with hx | hx
  · obtain ⟨b, hb, ho, hm, hs⟩ := (h hU).2.2 x hx
    exact ⟨b, hb, ho, hm, fun y hy hy' ↦ ZFSet.mem_union.mpr (.inl (hs y hy hy'))⟩
  · obtain ⟨b, hb, ho, hm, hs⟩ := (h hW).2.2 x hx
    exact ⟨b, hb, ho, hm, fun y hy hy' ↦ ZFSet.mem_union.mpr (.inr (hs y hy hy'))⟩

theorem basis_empty (hI : I ∈ V) : ∅ ∈ basis V I :=
  (mem_basis hI).mpr ⟨_, empty_mem_finSubsetsIn hI, opens_empty hI⟩

theorem basis_all (hI : I ∈ V) : tuples V I ∈ basis V I :=
  (mem_basis hI).mpr ⟨_, empty_mem_finSubsetsIn hI, opens_all hI⟩

theorem basis_sub (hI : I ∈ V) (hU : U ∈ basis V I) : U ⊆ tuples V I :=
  ((mem_powersetIn (tuples_mem hI)).mp (ZFSet.mem_sep.mp hU).1).2

theorem basis_union (hI : I ∈ V) (hU : U ∈ basis V I) (hW : W ∈ basis V I) :
    U ∪ W ∈ basis V I := by
  obtain ⟨u, hu, ho⟩ := (mem_basis hI).mp hU
  obtain ⟨w, hw, ho'⟩ := (mem_basis hI).mp hW
  exact (mem_basis hI).mpr ⟨_, union_mem_finSubsetsIn hI hu hw, opens_union hI
    (opens_mono (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) ho)
    (opens_mono (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) ho')⟩

theorem basis_sUnion (hI : I ∈ V) (hc : C ∈ finSubsetsIn V (basis V I)) :
    ZFSet.sUnion C ∈ basis V I := by
  refine fin_induction (basis_mem hI) hc (P := fun C ↦ ZFSet.sUnion C ∈ basis V I) ?_ ?_
  · simpa using basis_empty hI
  · intro U hu W _ ih
    have he : ZFSet.sUnion (insert U W) = U ∪ ZFSet.sUnion W := ZFSet.ext fun x ↦ by
      simp [ZFSet.mem_sUnion]
    exact he ▸ basis_union hI hu ih

theorem common_support (hI : I ∈ V) (hc : C ∈ ctbl V (basis V I)) :
    ∃ v ∈ ctbl V I, C ⊆ opens V I v := by
  obtain ⟨hc, hs, hcc⟩ := (mem_ctbl (basis_mem hI)).mp hc
  obtain ⟨f, hf, hff, he⟩ := exists_selector_of_definable hc (finSubsetsIn_mem hI)
    (P := fun U v ↦ U ∈ opens V I v) (by zfdef [definable_opens hI])
    fun _ h ↦ (mem_basis hI).mp (hs h)
  have hm {w} (hw : w ∈ ran f) := (mem_finSubsetsIn hI).mp (ran_subset_of_isFunc hff hw)
  refine ⟨ZFSet.sUnion (ran f), (mem_ctbl hI).mpr ⟨sUnion_mem (ran_mem hf), ?_,
    isCountableIn_sUnion_of_isCountableIn (ran_mem hf) (isCountableIn_ran hc hcc hf hff)
      fun _ h ↦ isCountableIn_of_isFiniteIn (hm h).1 (hm h).2.2⟩, fun U hu ↦ ?_⟩
  · intro i hi
    obtain ⟨w, hw, hi⟩ := ZFSet.mem_sUnion.mp hi
    exact (hm hw).2.1 hi
  · exact opens_mono (fun _ h ↦ ZFSet.mem_sUnion.mpr
      ⟨_, (in_range hff).mpr ⟨U, hu, rfl⟩, h⟩) (he U hu)

namespace System

variable (S : System V I)
include S

/-- Countable compactness in the form of a countable set of closed constraints. -/
theorem compact (hv : v ∈ ctbl V I) (ha : A ∈ V) (hac : IsCountableIn V A)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hd : Definable2 V R)
    (ho : ∀ a ∈ A, ∀ x ∈ tuples V I, ¬ R a x →
      ∃ U ∈ opens V I v, x ∈ U ∧ ∀ y ∈ U, ¬ R a y)
    (hn : ∀ F ∈ finSubsetsIn V A, ∃ x ∈ tuples V I, ∀ a ∈ F, R a x) :
    ∃ x ∈ tuples V I, ∀ a ∈ A, R a x := by
  obtain ⟨hv, hs, hc⟩ := (mem_ctbl S.mem).mp hv
  rcases (isCountableIn_iff_empty_or_surj ha).mp hac with rfl | ⟨f, hf, hff, hfs⟩
  · exact hn _ (empty_mem_finSubsetsIn ha)
  obtain ⟨σ, hσ, hσf, he⟩ := exists_selector_of_definable omega_mem (tuples_mem S.mem)
    (P := fun n x ↦ ∀ k ∈ n, ∀ a ∈ A, ZFSet.pair k a ∈ f → R a x)
    (by zfdef [hd]) fun n hω ↦ by
      let F := ZFSet.sep (fun a ↦ ∃ k ∈ n, ZFSet.pair k a ∈ f) A
      have hfin : {a | a ∈ F}.Finite :=
        finite_of_relation (finite_of_mem_omega hω) (fun k a ↦ ZFSet.pair k a ∈ f)
          (fun _ _ _ _ h h' ↦ (apply_eq_of_mem (isFunction_of_isFunc hff) h).symm.trans
            (apply_eq_of_mem (isFunction_of_isFunc hff) h')) fun _ h ↦ (ZFSet.mem_sep.mp h).2
      obtain ⟨x, hx, h⟩ := hn F (mem_finSubsetsIn_of_finite ha hfin ZFSet.sep_subset)
      exact ⟨x, hx, fun k hk _ h' h'' ↦ h _ (ZFSet.mem_sep.mpr ⟨h', k, hk, h''⟩)⟩
  obtain ⟨x, hx, h⟩ := S.cluster hσ hσf hv hs hc
  refine ⟨x, hx, fun a hA ↦ ?_⟩
  by_contra hr
  obtain ⟨U, hu, hx, hn⟩ := ho a hA x hx hr
  obtain ⟨k, hk, hka⟩ := hfs a hA
  obtain ⟨n, hnω, hkn, h⟩ := h U hu hx k hk
  exact hn _ h (he n hnω k hkn a hA hka)

/-- A countable cover by finite-coordinate opens has a finite subcover. -/
theorem avoid_countable (hc : C ∈ ctbl V (basis V I))
    (hn : ∀ F ∈ finSubsetsIn V C, ∃ x ∈ tuples V I, ∀ U ∈ F, x ∉ U) :
    ∃ x ∈ tuples V I, ∀ U ∈ C, x ∉ U := by
  obtain ⟨v, hv, hs⟩ := common_support S.mem hc
  obtain ⟨hc, -, hcc⟩ := (mem_ctbl (basis_mem S.mem)).mp hc
  exact S.compact hv hc hcc (R := fun U x ↦ x ∉ U) (by zfdef)
    (fun _ hu _ _ h ↦ ⟨_, hs hu, not_not.mp h, fun _ hy h ↦ h hy⟩) hn

end System

end TopologyByExample.Forcing.CompactPoints.Joint
