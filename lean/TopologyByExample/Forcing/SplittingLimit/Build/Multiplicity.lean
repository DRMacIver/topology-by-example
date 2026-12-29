/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Build.Tail

/-!
# Counting protected witnesses

Each row must eventually supply at least kn witnesses for every fixed k. Each individual
exclusion costs at most n. Thus a fixed finite list of exclusions leaves enough for two
disjoint choices of size kn. The comparisons are made by injections in the model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Build

open TransitiveModel FarRelationRows

open PartitionForcing

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A B F e x y k n m : ZFSet.{u}}

/-- The size of a finite set. -/
def num (A : ZFSet.{u}) := {x | x ∈ A}.ncard

/-- At least `k` witnesses per unit of `n`. -/
def Many (V : Set ZFSet.{u}) (k n A : ZFSet.{u}) : Prop :=
  HasInjectionIn V (ZFSet.prod k n) A

theorem size_num (h : {x | x ∈ A}.Finite) : size A = num A := h.encard_eq_coe

theorem nat_num (n : ℕ) : num (zfNat.{u} n) = n :=
  Nat.cast_injective (R := ℕ∞) ((size_num (finite_zfNat n)).symm.trans (size_zfNat n))

theorem omega_fin (hn : n ∈ ZFSet.omega) : {x | x ∈ n}.Finite := by
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  exact finite_zfNat _

theorem omega_num (hn : n ∈ ZFSet.omega) : zfNat (num n) = n := by
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  rw [nat_num]

theorem window_num (he : IsInjection A ZFSet.omega e) (hn : n ∈ ZFSet.omega) :
    num (window A e n) ≤ num n := by
  have h := window_size (n := n) he
  rw [size_num (window_finite he hn), size_num (omega_fin hn)] at h
  exact_mod_cast h

theorem num_le (h : A ⊆ B) (hf : {x | x ∈ B}.Finite) : num A ≤ num B :=
  Set.ncard_le_ncard (fun _ hx ↦ h hx) hf

theorem num_le_num (_hk : k ∈ ZFSet.omega) (hn : n ∈ ZFSet.omega) (h : k ⊆ n) :
    num k ≤ num n := num_le h (omega_fin hn)

theorem many_iff (hk : k ∈ ZFSet.omega) (hn : n ∈ ZFSet.omega)
    (hA : A ∈ V) (hf : {x | x ∈ A}.Finite) :
    Many V k n A ↔ num k * num n ≤ num A := by
  have he := hasInjectionIn_iff_size (prod_mem (trans omega_mem hk) (trans omega_mem hn))
    hA (Set.encard_ne_top_iff.mpr hf)
  rw [size_prod, size_num hf, size_num (omega_fin hk), size_num (omega_fin hn)] at he
  exact he.trans (by norm_cast)

theorem thin_iff (hn : n ∈ ZFSet.omega) (hA : A ∈ V) (hf : {x | x ∈ A}.Finite) :
    HasInjectionIn V A n ↔ num A ≤ num n := by
  rw [hasInjectionIn_iff_size hA (trans omega_mem hn) (Set.encard_ne_top_iff.mpr (omega_fin hn)),
    size_num hf, size_num (omega_fin hn)]
  norm_cast

omit [TransitiveModel V] in
theorem Many.mono (h : Many V k n A) (hs : A ⊆ B) : Many V k n B := by
  obtain ⟨f, hf, h⟩ := h
  refine ⟨f, hf, ⟨fun _ hx ↦ ?_, h.1.2⟩, fun i hi j hj y _ hi' hj' ↦
    h.2 i hi j hj y (ZFSet.pair_mem_prod.mp (h.1.1 hi')).2 hi' hj'⟩
  obtain ⟨i, hi, z, hz, rfl⟩ := ZFSet.mem_prod.mp (h.1.1 hx)
  exact ZFSet.pair_mem_prod.mpr ⟨hi, hs hz⟩

omit [TransitiveModel V] in
theorem Many.witness (h : Many V k n A) (hk : ∅ ∈ k) (hn : ∅ ∈ n) : ∃ x, x ∈ A := by
  obtain ⟨f, -, hf⟩ := h
  exact ⟨_, apply_mem_codomain hf.1 (ZFSet.pair_mem_prod.mpr ⟨hk, hn⟩)⟩

private theorem clean_count {α β : Type*} {S : Set α} {I : Set β}
    (hs : S.Finite) (hi : I.Finite) (f : β → α → Prop) (m : ℕ)
    (hc : ∀ i ∈ I, {x ∈ S | f i x}.ncard ≤ m) :
    S.ncard ≤ {x ∈ S | ∀ i ∈ I, ¬ f i x}.ncard + I.ncard * m := by
  induction I, hi using Set.Finite.induction_on with
  | empty => simp
  | @insert i I hne hi ih =>
    have hprev := ih (fun j hj ↦ hc j (.inr hj))
    let D := {x ∈ S | ∀ j ∈ I, ¬ f j x}
    let C := {x ∈ S | ∀ j ∈ insert i I, ¬ f j x}
    let E := {x ∈ S | f i x}
    have hs' : D ⊆ C ∪ E := by
      intro x hx
      by_cases h : f i x
      · exact .inr ⟨hx.1, h⟩
      refine .inl ⟨hx.1, fun j hj ↦ ?_⟩
      rcases hj with rfl | hj
      · exact h
      exact hx.2 j hj
    have ht : D.ncard ≤ C.ncard + E.ncard :=
      (Set.ncard_le_ncard hs' ((show C.Finite from hs.subset (fun _ h ↦ h.1)).union
        (show E.Finite from hs.subset (fun _ h ↦ h.1)))).trans (Set.ncard_union_le C E)
    have he : E.ncard ≤ m := hc i (.inl rfl)
    rw [Set.ncard_insert_of_notMem hne hi, Nat.add_mul, one_mul]
    change S.ncard ≤ D.ncard + _ at hprev
    change S.ncard ≤ C.ncard + _
    omega

/-- Disjoint sets of witnesses of the requested size, avoiding all exclusions. -/
theorem choose_two {I S : Set ZFSet.{u}} (hs : S.Finite) (hv : S ⊆ V)
    (hi : I.Finite) (f : ZFSet.{u} → ZFSet.{u} → Prop) (m l : ℕ)
    (hc : ∀ i ∈ I, {x ∈ S | f i x}.ncard ≤ m)
    (hg : l + l + I.ncard * m ≤ S.ncard) :
    ∃ A ∈ V, ∃ B ∈ V, num A = l ∧ num B = l ∧ (∀ x ∈ A, x ∉ B) ∧
      ∀ x ∈ A ∪ B, x ∈ S ∧ ∀ i ∈ I, ¬ f i x := by
  let D := {x ∈ S | ∀ i ∈ I, ¬ f i x}
  have hd : D.Finite := hs.subset fun _ h ↦ h.1
  have hle : l + l ≤ D.ncard :=
    Nat.le_of_add_le_add_right (hg.trans (clean_count hs hi f m hc))
  obtain ⟨s, hs', hfs, hns⟩ := Set.exists_subset_ncard_eq (le_trans (Nat.le_add_right _ _) hle)
  have ht : l ≤ (D \ s).ncard := by
    have h := Set.ncard_sdiff_add_ncard_of_subset hs' hd
    omega
  obtain ⟨t, ht', hft, hnt⟩ := Set.exists_subset_ncard_eq ht
  obtain ⟨A, hA, hsa⟩ := finite_mem hfs (fun _ h ↦ hv (hs' h).1)
  obtain ⟨B, hB, htb⟩ := finite_mem hft (fun _ h ↦ hv (ht' h).1.1)
  refine ⟨A, hA, B, hB, ?_, ?_, fun x hx hy ↦
    (ht' ((htb x).mp hy)).2 ((hsa x).mp hx), fun x hx ↦ ?_⟩
  · rwa [num, show {x | x ∈ A} = s from Set.ext hsa]
  · rwa [num, show {x | x ∈ B} = t from Set.ext htb]
  rcases ZFSet.mem_union.mp hx with hx | hx
  · exact hs' ((hsa x).mp hx)
  exact (ht' ((htb x).mp hx)).1

/-- A bounded finite set meeting every one of a finite family of infinite sets often enough. -/
theorem choose_hits {α β : Type*} {I : Set α} {S : Set β} (hi : I.Finite)
    (f : α → β → Prop) (l : ℕ)
    (h : ∀ i ∈ I, ∀ F : Set β, F.Finite → ∃ x ∈ S, f i x ∧ x ∉ F) :
    ∃ E ⊆ S, E.Finite ∧ E.ncard ≤ I.ncard * l ∧ ∀ i ∈ I, l ≤ {x ∈ E | f i x}.ncard := by
  induction I, hi using Set.Finite.induction_on with
  | empty => exact ⟨∅, Set.empty_subset _, Set.finite_empty, by simp⟩
  | @insert i I hne hi ih =>
    obtain ⟨E, he, hf, hc, hg⟩ := ih (fun j hj ↦ h j (.inr hj))
    have hu : {x ∈ S | f i x}.Infinite := by
      intro hp
      obtain ⟨x, hx, hm, hn⟩ := h i (.inl rfl) _ hp
      exact hn ⟨hx, hm⟩
    obtain ⟨D, hd, hfd, hnd⟩ := hu.exists_subset_ncard_eq l
    refine ⟨E ∪ D, Set.union_subset he (fun _ h ↦ (hd h).1), hf.union hfd, ?_, ?_⟩
    · rw [Set.ncard_insert_of_notMem hne hi, Nat.add_mul, one_mul]
      exact (Set.ncard_union_le E D).trans (Nat.add_le_add hc hnd.le)
    intro j hj
    have hfin : {x ∈ E ∪ D | f j x}.Finite := (hf.union hfd).subset fun _ hx ↦ hx.1
    rcases hj with rfl | hj
    · exact hnd.ge.trans (Set.ncard_le_ncard (fun _ h ↦ ⟨.inr h, (hd h).2⟩) hfin)
    exact (hg j hj).trans (Set.ncard_le_ncard (fun _ h ↦ ⟨.inl h.1, h.2⟩) hfin)

end TopologyByExample.Forcing.SplittingLimit.Build
