/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Compacta.Tail
public import TopologyByExample.Forcing.Model.ChoiceRecursion
import TopologyByExample.Forcing.FormulaMeta.InModel
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# A diagonal argument for indexed splitting families

For a splitting family in the model, recursively split the intersection of the previous
choices. Each finite intersection therefore has an infinite difference from the next
one. The choices have a pseudointersection avoiding any given common almost lower bound.
Both the sequence of choices and the diagonal are sets in the model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.InternalCube

open TransitiveModel

open Internal

variable {M : Set ZFSet.{u}} [TransitiveModel M] {A e t F : ZFSet.{u}}

/-- A family indexed by `A` that splits every infinite set in the model. -/
def SplittingMap (M : Set ZFSet.{u}) [TransitiveModel M] (A e : ZFSet.{u}) : Prop :=
  ∀ d ∈ powersetIn M ZFSet.omega, IsInfiniteSubOmega d →
    ∃ a ∈ A, IsInfiniteSubOmega (d ∩ apply e a) ∧ IsInfiniteSubOmega (d \ apply e a)

/-- The intersection of the traces chosen before step `n`, starting from `ω`. -/
def initialMeet (e t n : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun k ↦ ∀ i ∈ n, k ∈ apply e (apply t i)) ZFSet.omega

theorem initialMeet_mem (he : e ∈ M) (ht : t ∈ M) {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) :
    initialMeet e t n ∈ powersetIn M ZFSet.omega :=
  (mem_powersetIn omega_mem).mpr ⟨by unfold initialMeet; in_model, ZFSet.sep_subset⟩

private theorem initialMeet_succ (n : ZFSet.{u}) :
    initialMeet e t (insert n n) = initialMeet e t n ∩ apply e (apply t n) := by
  ext k
  simp only [initialMeet, ZFSet.mem_sep, ZFSet.mem_inter, ZFSet.mem_insert_iff]
  exact ⟨fun h ↦ ⟨⟨h.1, fun i hi ↦ h.2 i (.inr hi)⟩, h.2 n (.inl rfl)⟩, by
    rintro ⟨⟨hk, hi⟩, hn⟩
    refine ⟨hk, fun i h ↦ ?_⟩
    rcases h with rfl | h
    · exact hn
    · exact hi i h⟩

/-- Choose successive splittings of the positive pieces. -/
theorem SplittingMap.exists_chain (hs : SplittingMap M A e) (hA : A ∈ M) (he : e ∈ M) :
    ∃ t ∈ funsIn M ZFSet.omega A, ∀ n ∈ ZFSet.omega,
      IsInfiniteSubOmega (initialMeet e t n \ apply e (apply t n)) := by
  let Step (n r a : ZFSet.{u}) := IsInfiniteSubOmega (initialMeet e r n) →
    IsInfiniteSubOmega (initialMeet e r n ∩ apply e a) ∧
    IsInfiniteSubOmega (initialMeet e r n \ apply e a)
  obtain ⟨a, ha, -⟩ := hs _ ((mem_powersetIn omega_mem).mpr ⟨omega_mem, subset_rfl⟩)
    isInfinite_omega
  have hd : Definable3 M Step := by
    unfold Step IsInfiniteSubOmega initialMeet
    zfdef
  have hstep : ∀ n ∈ ZFSet.omega, ∀ r ∈ M, ∃ b ∈ A, Step n r b := by
    intro n hn r hr
    by_cases hi : IsInfiniteSubOmega (initialMeet e r n)
    · obtain ⟨b, hb, h⟩ := hs _ (initialMeet_mem he hr hn) hi
      exact ⟨b, hb, fun _ ↦ h⟩
    · exact ⟨a, ha, fun h ↦ (hi h).elim⟩
  obtain ⟨t, ht, ht'⟩ := exists_ord_seq_of_step omega_mem isOrdinal_omega hA ha hd
    fun n hn r hr _ _ ↦ hstep n hn r hr
  have htf := ((mem_funsIn omega_mem hA).mp ht).2
  have hsplit (n : ZFSet.{u}) (hn : n ∈ ZFSet.omega) : Step n t (apply t n) := by
    have heq : initialMeet e (restrict t n) n = initialMeet e t n := by
      ext k
      simp only [initialMeet, ZFSet.mem_sep]
      refine and_congr_right fun _ ↦ forall_congr' fun i ↦ forall_congr' fun hi ↦ ?_
      rw [apply_restrict (isFunction_of_isFunc htf)
        ((dom_eq_of_isFunc htf).symm ▸ isOrdinal_omega.mem_trans hi hn) hi]
    have h := ht' n hn
    unfold Step at h
    rwa [heq] at h
  have hi (n : ℕ) : IsInfiniteSubOmega (initialMeet e t (zfNat n)) := by
    induction n with
    | zero =>
      have h : initialMeet e t (zfNat 0) = ZFSet.omega := by
        ext k
        rw [initialMeet, ZFSet.mem_sep]
        exact ⟨And.left, fun h ↦ ⟨h, fun i hi ↦ (ZFSet.notMem_empty i hi).elim⟩⟩
      rw [h]
      exact isInfinite_omega
    | succ n ih =>
      change IsInfiniteSubOmega (initialMeet e t (insert (zfNat n) (zfNat n)))
      rw [initialMeet_succ]
      exact (hsplit _ (zfNat_mem_omega n) ih).1
  exact ⟨t, ht, forall_mem_omega.mpr fun n ↦ (hsplit _ (zfNat_mem_omega n) (hi n)).2⟩

/-- Diagonalize the witnessing differences above the index and outside the common lower
bound. Early choices can contribute at most a finite exception to each inclusion. -/
theorem exists_avoiding_diagonal (he : e ∈ M) (ht : t ∈ M)
    (hd : ∀ n ∈ ZFSet.omega, IsInfiniteSubOmega (initialMeet e t n \ apply e (apply t n)))
    (hF : F ∈ M) (hl : ∀ n ∈ ZFSet.omega, AlmostSubset F (apply e (apply t n))) :
    ∃ B ∈ powersetIn M ZFSet.omega, IsInfiniteSubOmega B ∧
      (∀ n ∈ ZFSet.omega, AlmostSubset B (apply e (apply t n))) ∧ ∀ m ∈ B, m ∉ F := by
  let P (n k : ZFSet.{u}) := n ∈ k ∧ k ∈ initialMeet e t n ∧ k ∉ F
  have hex : ∀ n ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, P n k := by
    intro n hn
    obtain ⟨m, hm, hF'⟩ := hl n hn
    obtain ⟨l, hl, hl'⟩ := omega_max hn hm
    obtain ⟨k, hk, hlk⟩ := (hd n hn).2 l hl
    have hkω := (hd n hn).1 hk
    obtain ⟨hkn, hkm⟩ := hl' k hkω hlk
    obtain ⟨hi, hno⟩ := ZFSet.mem_sdiff.mp hk
    exact ⟨k, hkω, hkn, hi, fun h ↦ hno (hF' k h hkm)⟩
  obtain ⟨f, hf, hff, hp⟩ := exists_selector_of_definable (P := P) (omega_mem (M := M)) omega_mem
    (by unfold P initialMeet; zfdef) hex
  have hB (m : ZFSet.{u}) : m ∈ ran f ↔ ∃ n ∈ ZFSet.omega, apply f n = m := by
    rw [mem_ran_iff (isFunction_of_isFunc hff), dom_eq_of_isFunc hff]
    exact exists_congr fun n ↦ and_congr_right fun _ ↦ eq_comm
  have hs : ran f ⊆ ZFSet.omega := by
    intro m hm
    obtain ⟨n, hn, rfl⟩ := (hB m).mp hm
    exact apply_mem_codomain hff hn
  refine ⟨ran f, (mem_powersetIn omega_mem).mpr ⟨ran_mem hf, hs⟩,
    ⟨hs, fun n hn ↦ ⟨_, (hB _).mpr ⟨n, hn, rfl⟩, (hp n hn).1⟩⟩, ?_, ?_⟩
  · intro n hn
    refine OnTail.image (P := fun m ↦ m ∈ apply e (apply t n)) (e := apply f)
      (fun _ hi ↦ apply_mem_codomain hff hi) (subset_refl ZFSet.omega)
      (fun m ↦ (hB m).mp) ⟨n, hn, fun i hi hni ↦ ?_⟩
    exact (ZFSet.mem_sep.mp (hp i hi).2.1).2 n hni
  · intro m hm
    obtain ⟨n, hn, rfl⟩ := (hB m).mp hm
    exact (hp n hn).2.2

end TopologyByExample.Forcing.InternalCube
