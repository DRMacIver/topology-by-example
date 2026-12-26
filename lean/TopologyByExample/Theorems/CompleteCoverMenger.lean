/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CompleteProperties
import all TopologyByExample.Theorems.CoverGames

/-!
# Menger selection and complete sequences of covers

A regular Menger space with a complete sequence of covers is σ-compact.
Otherwise, well-chosen closed non-σ-compact subsets form a tree in which
each level is locally finite. Menger selection chooses a bound at each
level. Completeness gives a point on a branch escaping all the bounds.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

open CoverGames

namespace CompleteCovers

/-- Countable closed covers with covering interiors that suffice to test convergence. -/
private structure Rows (X : Type*) [TopologicalSpace X] where
  F : ℕ → ℕ → Set X
  closed : ∀ n i, IsClosed (F n i)
  cover : ∀ n x, ∃ i, x ∈ interior (F n i)
  complete : ∀ f : Ultrafilter X, (∀ n, ∃ i, F n i ∈ f) → ∃ x, (f : Filter X) ≤ 𝓝 x

variable {X : Type*} [TopologicalSpace X]

private theorem rows [RegularSpace X] [LindelofSpace X] [Nonempty X]
    (h : CompleteCovers X) : Nonempty (Rows X) := by
  obtain ⟨U, hu, hc⟩ := h
  choose K hk hcl hsub using fun n x ↦ exists_mem_nhds_isClosed_subset (hu n x)
  choose p hp using fun n ↦ isLindelof_univ.indexed_countable_subcover
    (fun x ↦ interior (K n x)) (fun _ ↦ isOpen_interior) fun x _ ↦
      mem_iUnion.mpr ⟨x, mem_interior_iff_mem_nhds.mpr (hk n x)⟩
  refine ⟨fun n i ↦ K n (p n i), fun _ _ ↦ hcl _ _,
    fun n x ↦ mem_iUnion.mp (hp n (mem_univ x)), fun f hf ↦ hc f fun n ↦ ?_⟩
  obtain ⟨i, hi⟩ := hf n
  exact ⟨_, mem_of_superset hi (hsub _ _)⟩

private abbrev Large (X : Type*) [TopologicalSpace X] :=
  {S : Set X // IsClosed S ∧ ¬IsSigmaCompact S}

private def remainder (R : Rows X) (S : Set X) (n k : ℕ) :=
  S \ ⋃ i ∈ Iic k, interior (R.F n i)

private theorem exists_splitting_row (R : Rows X) (S : Large X) :
    ∃ n, ∀ k, ¬IsSigmaCompact (remainder R S.val n k) := by
  by_contra! h
  choose k hk using h
  let D (n) := ⋃ i ∈ Iic (k n), R.F n i
  let K := S.val ∩ ⋂ n, D n
  have hcl : IsClosed K := S.property.1.inter (isClosed_iInter fun n ↦
    (finite_Iic (k n)).isClosed_biUnion fun i _ ↦ R.closed _ _)
  have hc : IsCompact K := by
    refine isCompact_iff_ultrafilter_le_nhds'.mpr fun f hf ↦ ?_
    have hmem (n) : D n ∈ f :=
      mem_of_superset hf (inter_subset_right.trans (iInter_subset D n))
    obtain ⟨x, hx⟩ := R.complete f fun n ↦ by
      obtain ⟨i, _, hi⟩ := (Ultrafilter.finite_biUnion_mem_iff (finite_Iic (k n))).mp (hmem n)
      exact ⟨i, hi⟩
    exact ⟨x, hcl.mem_of_tendsto (tendsto_id.mono_right hx) hf, hx⟩
  let A : Option ℕ → Set X := fun o ↦ o.elim K fun n ↦ remainder R S.val n (k n)
  have hs : IsSigmaCompact (⋃ o, A o) := by
    apply isSigmaCompact_iUnion
    rintro (_ | n)
    · exact hc.isSigmaCompact
    exact hk n
  rw [iUnion_option] at hs
  apply S.property.2
  refine hs.of_isClosed_subset S.property.1 fun x hx ↦ ?_
  refine or_iff_not_imp_right.mpr fun hn ↦ ⟨hx, mem_iInter.mpr fun n ↦ ?_⟩
  have hm : x ∈ ⋃ i ∈ Iic (k n), interior (R.F n i) :=
    by_contra fun he ↦ hn (mem_iUnion.mpr ⟨n, hx, he⟩)
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hm
  exact mem_iUnion₂.mpr ⟨i, hi, interior_subset hxi⟩

private theorem split (R : Rows X) (n : ℕ) (S : Large X) :
    ∃ T : ℕ → Large X, (∀ k, (T k).val ⊆ S.val) ∧ (∀ k, ∃ i, (T k).val ⊆ R.F n i) ∧
      ∀ x : X, ∃ W ∈ 𝓝 x, ∃ m : ℕ, ∀ k ≥ m, ∀ y ∈ W, y ∉ (T k).val := by
  obtain ⟨r, hr⟩ := exists_splitting_row R S
  let D (k : ℕ) := remainder R S.val r k
  have hc (k) : IsClosed (D k) :=
    S.property.1.sdiff (isOpen_biUnion fun _ _ ↦ isOpen_interior)
  have he (k) : ∃ i, ¬IsSigmaCompact (D k ∩ R.F n i) := by
    by_contra! h
    apply hr k
    refine (isSigmaCompact_iUnion _ h).of_isClosed_subset (hc k) fun x hx ↦ ?_
    obtain ⟨i, hi⟩ := R.cover n x
    exact mem_iUnion.mpr ⟨i, hx, interior_subset hi⟩
  choose j hj using he
  refine ⟨fun k ↦ ⟨D k ∩ R.F n (j k), (hc k).inter (R.closed _ _), hj k⟩,
    fun _ ↦ inter_subset_left.trans sdiff_subset, fun _ ↦ ⟨_, inter_subset_right⟩, ?_⟩
  intro x
  obtain ⟨m, hm⟩ := R.cover r x
  exact ⟨_, isOpen_interior.mem_nhds hm, m, fun _ hk _ hy hh ↦
    hh.1.2 (mem_iUnion₂.mpr ⟨m, hk, hy⟩)⟩

/-- At every point, finitely many parents meet some neighbourhood. -/
private def Local (L : Set (Large X)) : Prop :=
  ∀ x : X, ∃ V ∈ 𝓝 x, {S ∈ L | (S.val ∩ V).Nonempty}.Finite

private theorem uniform_bound {L : Set (Large X)} (hl : Local L)
    {T : Large X → ℕ → Large X} (hsub : ∀ S k, (T S k).val ⊆ S.val)
    (ht : ∀ S, ∀ x : X, ∃ W ∈ 𝓝 x, ∃ m : ℕ, ∀ k ≥ m, ∀ y ∈ W, y ∉ (T S k).val)
    (x : X) : ∃ W ∈ 𝓝 x, ∃ m : ℕ, ∀ S ∈ L, ∀ k ≥ m, ∀ y ∈ W, y ∉ (T S k).val := by
  obtain ⟨V, hv, hf⟩ := hl x
  let I := {S ∈ L | (S.val ∩ V).Nonempty}
  choose U hu b hb using fun S ↦ ht S x
  obtain ⟨m, hm⟩ := (hf.image b).bddAbove
  refine ⟨V ∩ ⋂ S ∈ I, U S, inter_mem hv ((biInter_mem hf).mpr fun S _ ↦ hu S), m, ?_⟩
  intro S hs k hk y hy he
  have hi : S ∈ I := ⟨hs, y, hsub S k he, hy.1⟩
  exact hb S k ((hm (mem_image_of_mem _ hi)).trans hk) y (mem_iInter₂.mp hy.2 S hi) he

private theorem local_next {L : Set (Large X)} (hl : Local L)
    {T : Large X → ℕ → Large X} (hsub : ∀ S k, (T S k).val ⊆ S.val)
    (ht : ∀ S, ∀ x : X, ∃ W ∈ 𝓝 x, ∃ m : ℕ, ∀ k ≥ m, ∀ y ∈ W, y ∉ (T S k).val) :
    Local (⋃ S ∈ L, range (T S)) := by
  intro x
  obtain ⟨V, hv, hf⟩ := hl x
  obtain ⟨W, hw, m, hm⟩ := uniform_bound hl hsub ht x
  refine ⟨V ∩ W, inter_mem hv hw, ?_⟩
  apply (hf.biUnion (t := fun S ↦ T S '' Iio m) fun S _ ↦ (finite_Iio m).image _).subset
  rintro _ ⟨hT, y, hy, hyV, hyW⟩
  obtain ⟨S, hs, k, rfl⟩ := mem_iUnion₂.mp hT
  have hk : k < m := lt_of_not_ge fun he ↦ hm S hs k he y hyW hy
  exact mem_iUnion₂.mpr ⟨S, ⟨hs, y, hsub S k hy, hyV⟩, k, hk, rfl⟩

private theorem menger_bounds (h : Wins .point .fin .sequence X) (U : ℕ → ℕ → Set X)
    (ho : ∀ n m, IsOpen (U n m)) (hc : ∀ n x, ∃ m, x ∈ U n m)
    (hm : ∀ n, Monotone (U n)) : ∃ b : ℕ → ℕ, ∀ x, ∃ n, x ∈ U n (b n) := by
  obtain ⟨F, _, hf⟩ := h.out
  let V := fun n ↦ range (U n)
  have hv (n) : Legal .point (V n) := by
    refine ⟨range_nonempty _, forall_mem_range.mpr (ho n), by simp, ?_⟩
    rintro _ ⟨x, rfl⟩
    obtain ⟨m, hx⟩ := hc n x
    exact ⟨_, mem_range_self m, singleton_subset_iff.mpr hx⟩
  obtain ⟨hs, hh⟩ := hf V hv
  have hb (n) : ∃ m, ∀ A ∈ F V n, A ⊆ U n m := by
    have hfin : (F V n).Finite := (hs n).2
    choose! i hi using fun A ha ↦ (show A ∈ range (U n) from (hs n).1 ha)
    obtain ⟨m, hm'⟩ := (hfin.image i).bddAbove
    exact ⟨m, fun A ha ↦ (hi A ha) ▸ hm n (hm' (mem_image_of_mem _ ha))⟩
  choose b hb using hb
  refine ⟨b, fun x ↦ ?_⟩
  obtain ⟨A, hA, hx⟩ := hh {x} ⟨x, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hA
  exact ⟨n, hb n A hn (hx (mem_singleton _))⟩

private theorem branch_hit (R : Rows X) (S : ℕ → Large X)
    (hd : ∀ n, (S (n + 1)).val ⊆ (S n).val)
    (hc : ∀ n, ∃ i, (S (n + 1)).val ⊆ R.F n i) : ∃ x, ∀ n, x ∈ (S n).val := by
  have ha : Antitone (fun n ↦ 𝓟 (S n).val) :=
    antitone_nat_of_succ_le fun n ↦ principal_mono.mpr (hd n)
  let L := ⨅ n, 𝓟 (S n).val
  have : L.NeBot := iInf_neBot_of_directed' ha.directed_ge fun n ↦
    principal_neBot_iff.mpr (ne_empty_iff_nonempty.mp fun he ↦
      (S n).property.2 (he.symm ▸ isSigmaCompact_empty))
  let f := Ultrafilter.of L
  have hm (n) : (S n).val ∈ f :=
    Ultrafilter.of_le L (mem_iInf_of_mem n (mem_principal_self _))
  obtain ⟨x, hx⟩ := R.complete f fun n ↦ by
    obtain ⟨i, hi⟩ := hc n
    exact ⟨i, mem_of_superset (hm (n + 1)) hi⟩
  exact ⟨x, fun n ↦ (S n).property.1.mem_of_tendsto (tendsto_id.mono_right hx) (hm n)⟩

private theorem sigmaCompact_of_rows (R : Rows X) (h : Wins .point .fin .sequence X) :
    SigmaCompactSpace X := by
  by_contra he
  let root : Large X := ⟨univ, isClosed_univ, fun hs ↦ he (isSigmaCompact_univ_iff.mp hs)⟩
  choose T hsub hrow ht using split R
  let L : ℕ → Set (Large X) := Nat.rec {root} fun n P ↦ ⋃ S ∈ P, range (T n S)
  have hl (n) : Local (L n) := by
    induction n with
    | zero => exact fun _ ↦ ⟨univ, univ_mem, (finite_singleton root).subset fun _ h ↦ h.1⟩
    | succ n ih => exact local_next ih (hsub n) (ht n)
  let U (n m : ℕ) := interior {x | ∀ S ∈ L n, ∀ k ≥ m, x ∉ (T n S k).val}
  have hc (n) (x) : ∃ m, x ∈ U n m := by
    obtain ⟨W, hw, m, hm⟩ := uniform_bound (hl n) (hsub n) (ht n) x
    exact ⟨m, mem_interior_iff_mem_nhds.mpr (mem_of_superset hw
      fun y hy S hs k hk ↦ hm S hs k hk y hy)⟩
  have hmono (n) : Monotone (U n) := by
    intro i j hij
    exact interior_mono fun x hx S hs k hk ↦ hx S hs k (hij.trans hk)
  obtain ⟨b, hb⟩ := menger_bounds h U (fun _ _ ↦ isOpen_interior) hc hmono
  let S : ℕ → Large X := Nat.rec root fun n A ↦ T n A (b n)
  have hs (n) : S n ∈ L n := by
    induction n with
    | zero => exact mem_singleton _
    | succ n ih => exact mem_iUnion₂.mpr ⟨S n, ih, mem_range_self (b n)⟩
  obtain ⟨x, hx⟩ := branch_hit R S (fun n ↦ hsub n _ _) fun n ↦ hrow n _ _
  obtain ⟨n, hn⟩ := hb x
  exact interior_subset hn (S n) (hs n) (b n) le_rfl (hx (n + 1))

/-- A regular Menger space with a complete sequence of neighbourhood covers
is σ-compact. Regularity need not include any separation axiom. -/
theorem sigmaCompact [RegularSpace X] (hc : CompleteCovers X)
    (hm : Wins .point .fin .sequence X) : SigmaCompactSpace X := by
  rcases isEmpty_or_nonempty X with he | he
  · exact SigmaCompactSpace.of_countable {∅} (countable_singleton _)
      (by simp) (by ext x; exact isEmptyElim x)
  have := menger_lindelof hm
  obtain ⟨R⟩ := rows hc
  exact sigmaCompact_of_rows R hm

end CompleteCovers

/-- Every Čech-complete Menger space is σ-compact. -/
theorem CechCompleteSpace.sigmaCompact_of_menger {X : Type*} [TopologicalSpace X]
    [h : CechCompleteSpace X] (hm : Wins .point .fin .sequence X) : SigmaCompactSpace X := by
  have := h.t35
  exact h.covers.sigmaCompact hm

end TopologyByExample
