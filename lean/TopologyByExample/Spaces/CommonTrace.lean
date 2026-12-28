/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Filter.Ultrafilter.Cardinality
public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.Pracompactness
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.SparseTwin001

/-!
# Ultrafilter limits with a common free filter

Keep all ultrafilters on the naturals, with the traces of nonempty open sets
required to belong to one fixed free ultrafilter as well as to the points
they contain. The principal points are dense and all sequences of these
points cluster. Every compact set is finite.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.CommonTrace

/-- All ultrafilters on the natural numbers, with a common trace condition. -/
structure Space where
  /-- The underlying ultrafilter. -/
  point : Ultrafilter ℕ

/-- The natural numbers, represented by principal ultrafilters. -/
def nat (n : ℕ) : Space := ⟨pure n⟩

theorem nat_injective : Function.Injective nat := fun _ _ e ↦
  Ultrafilter.pure_injective (congrArg Space.point e)

instance : Nontrivial Space := ⟨nat 0, nat 1, nat_injective.ne zero_ne_one⟩

instance : TopologicalSpace Space where
  IsOpen U := (U.Nonempty → nat ⁻¹' U ∈ hyperfilter ℕ) ∧ ∀ p ∈ U, nat ⁻¹' U ∈ p.point
  isOpen_univ := ⟨fun _ ↦ univ_mem, fun _ _ ↦ univ_mem⟩
  isOpen_inter _ _ hu hv :=
    ⟨fun h ↦ inter_mem (hu.1 (h.mono inter_subset_left)) (hv.1 (h.mono inter_subset_right)),
      fun p h ↦ inter_mem (hu.2 p h.1) (hv.2 p h.2)⟩
  isOpen_sUnion _ ho := by
    constructor
    · rintro ⟨x, hx⟩
      obtain ⟨U, hu, hm⟩ := mem_sUnion.mp hx
      exact mem_of_superset ((ho U hu).1 ⟨x, hm⟩) (preimage_mono (subset_sUnion_of_mem hu))
    intro p hp
    obtain ⟨U, hu, hm⟩ := mem_sUnion.mp hp
    exact mem_of_superset ((ho U hu).2 p hm) (preimage_mono (subset_sUnion_of_mem hu))

instance : PreirreducibleSpace Space where
  isPreirreducible_univ _ _ hu hv ha hb := by
    obtain ⟨n, hn, hm⟩ := Filter.nonempty_of_mem (inter_mem
      (hu.1 (ha.mono inter_subset_right)) (hv.1 (hb.mono inter_subset_right)))
    exact ⟨nat n, mem_univ _, hn, hm⟩

instance : T1Space Space where
  t1 x := by
    have hf : nat ⁻¹' ({x}ᶜ : Set Space) ∈ cofinite :=
      ((finite_singleton x).preimage nat_injective.injOn).compl_mem_cofinite
    refine isOpen_compl_iff.mp ⟨fun _ ↦ hyperfilter_le_cofinite hf, fun p hp ↦ ?_⟩
    rcases p.point.le_cofinite_or_eq_pure with h | ⟨n, hn⟩
    · exact h hf
    rw [hn, Ultrafilter.mem_pure]
    have he : p = nat n := by cases p; exact congrArg Space.mk hn
    rw [he] at hp
    exact hp

theorem open_nat {A : Set ℕ} (ha : A ∈ hyperfilter ℕ) : IsOpen (nat '' A) := by
  constructor
  · intro _
    rwa [nat_injective.preimage_image]
  rintro _ ⟨n, hn, rfl⟩
  exact Ultrafilter.mem_pure.mpr (mem_image_of_mem nat hn)

theorem open_range : IsOpen (range nat) := by
  simpa using open_nat (show univ ∈ hyperfilter ℕ from univ_mem)

theorem open_insert (x : Space) : IsOpen (insert x (range nat)) := by
  have he : nat ⁻¹' insert x (range nat) = univ :=
    eq_univ_of_forall fun n ↦ mem_insert_of_mem _ (mem_range_self n)
  exact ⟨fun _ ↦ he.symm ▸ univ_mem, fun _ _ ↦ he.symm ▸ univ_mem⟩

theorem discrete_extra : IsDiscrete (range nat)ᶜ := by
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦ ⟨_, open_insert x, ?_⟩
  ext y
  simp only [mem_inter_iff, mem_insert_iff, mem_compl_iff, mem_singleton_iff] at *
  grind

instance : LocallyCountableSpace Space where
  out x := ⟨_, (open_insert x).mem_nhds (mem_insert _ _), (countable_range nat).insert x⟩

instance : SigmaClosedDiscreteSpace Space where
  out := by
    let A : ℕ → Set Space
      | 0 => (range nat)ᶜ
      | n + 1 => {nat n}
    refine ⟨A, eq_univ_of_forall fun x ↦ ?_, ?_⟩
    · by_cases h : x ∈ range nat
      · obtain ⟨n, rfl⟩ := h
        exact mem_iUnion.mpr ⟨n + 1, rfl⟩
      exact mem_iUnion.mpr ⟨0, h⟩
    rintro (_ | n)
    · exact ⟨open_range.isClosed_compl, discrete_extra⟩
    exact ⟨isClosed_singleton, subsingleton_singleton.isDiscrete⟩

theorem dense : DenseRange nat := by
  intro p
  refine mem_closure_iff.mpr fun U hu hp ↦ ?_
  obtain ⟨n, hn⟩ := Filter.nonempty_of_mem (hu.1 ⟨p, hp⟩)
  exact ⟨nat n, hn, mem_range_self n⟩

theorem countablyPracompact : CountablyPracompactSpace Space := by
  refine ⟨_, dense, fun u hu ↦ ?_⟩
  choose f hf using hu
  let p : Space := ⟨(hyperfilter ℕ).map f⟩
  refine ⟨p, mapClusterPt_iff_frequently.mpr fun V hv ↦ ?_⟩
  obtain ⟨U, hs, ho, hp⟩ := mem_nhds_iff.mp hv
  have ht : ∀ᶠ n in (hyperfilter ℕ : Filter ℕ), nat (f n) ∈ U := ho.2 p hp
  exact (ht.frequently.filter_mono Nat.hyperfilter_le_atTop).mono
    fun n hn ↦ hf n ▸ hs hn

theorem cardinality : #Space = 2 ^ 𝔠 := by
  let e : Space ≃ Ultrafilter ℕ := ⟨Space.point, Space.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [Cardinal.mk_congr e, Cardinal.mk_ultrafilter_of_infinite, mk_nat, two_power_aleph0]

theorem not_baire : ¬ BaireSpace Space := by
  intro h
  let U (n : ℕ) := nat '' ({n}ᶜ : Set ℕ)
  have hu (n) : IsOpen (U n) := open_nat
    (hyperfilter_le_cofinite (finite_singleton n).compl_mem_cofinite)
  have hd (n) : Dense (U n) := (hu n).dense
    ⟨nat (n + 1), n + 1, Nat.succ_ne_self n, rfl⟩
  obtain ⟨x, hx⟩ := (dense_iInter_of_isOpen hu hd).nonempty
  obtain ⟨n, _, rfl⟩ := mem_iInter.mp hx 0
  obtain ⟨m, hn, he⟩ := mem_iInter.mp hx n
  exact hn (nat_injective he)

private theorem thin {S : Set (Ultrafilter ℕ)} (hs : S.Finite)
    {A : Set ℕ} (ha : A.Infinite) :
    ∃ B ⊆ A, B.Infinite ∧ ∀ p ∈ S, Bᶜ ∈ p := by
  induction S, hs using Set.Finite.induction_on with
  | empty => exact ⟨A, subset_rfl, ha, by simp⟩
  | @insert p S _ _ ih =>
    obtain ⟨C, hc, hci, hm⟩ := ih
    obtain ⟨B, hb, hbi, hn⟩ := InfiniteThinning.exists_infinite_subset_notMem hci p
    refine ⟨B, hb.trans hc, hbi, ?_⟩
    rintro q (rfl | hq)
    · exact Ultrafilter.compl_mem_iff_notMem.mpr hn
    exact mem_of_superset (hm _ hq) (compl_subset_compl.mpr hb)

private theorem discrete_image {B : Set ℕ} (hb : Bᶜ ∈ hyperfilter ℕ) :
    IsDiscrete (nat '' B) := by
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
  rintro _ ⟨n, hn, rfl⟩
  refine ⟨_, open_nat (mem_of_superset hb (subset_insert n Bᶜ)), ?_⟩
  ext x
  constructor
  · rintro ⟨⟨m, hm, rfl⟩, k, hk, he⟩
    have h := nat_injective he
    subst k
    rcases hm with rfl | h
    · rfl
    exact (h hk).elim
  rintro rfl
  exact ⟨mem_image_of_mem _ (mem_insert _ _), mem_image_of_mem _ hn⟩

instance : AnticompactSpace Space where
  finite_of_isCompact K hk := by
    let R := K ∩ (range nat)ᶜ
    have hr : R.Finite :=
      (hk.inter_right open_range.isClosed_compl).finite (discrete_extra.mono inter_subset_right)
    have hf : (nat ⁻¹' K).Finite := by
      by_contra hin
      obtain ⟨B, hs, hi, hm⟩ := thin
        ((hr.image Space.point).insert (hyperfilter ℕ)) hin
      have hb := hm _ (mem_insert _ _)
      let W := {p : Space | Bᶜ ∈ p.point}
      have he : nat ⁻¹' W = Bᶜ := Set.ext fun _ ↦ Ultrafilter.mem_pure
      have hw : IsOpen W := ⟨fun _ ↦ he.symm ▸ hb, fun p hp ↦ he.symm ▸ hp⟩
      have heq : K \ W = nat '' B := by
        ext p
        constructor
        · rintro ⟨hp, hn⟩
          by_cases h : p ∈ range nat
          · obtain ⟨n, rfl⟩ := h
            exact ⟨n, not_not.mp (fun h ↦ hn (Ultrafilter.mem_pure.mpr h)), rfl⟩
          exact (hn (hm _ (mem_insert_of_mem _ (mem_image_of_mem _ ⟨hp, h⟩)))).elim
        rintro ⟨n, hn, rfl⟩
        exact ⟨hs hn, fun h ↦ Ultrafilter.mem_pure.mp h hn⟩
      have hc : IsCompact (nat '' B) := heq ▸ hk.diff hw
      exact (hi.image nat_injective.injOn) (hc.finite (discrete_image hb))
    refine (hr.union (hf.image nat)).subset fun p hp ↦ ?_
    by_cases h : p ∈ range nat
    · obtain ⟨n, rfl⟩ := h
      exact .inr (mem_image_of_mem nat hp)
    exact .inl ⟨hp, h⟩

end TopologyByExample.CommonTrace
