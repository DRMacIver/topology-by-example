/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TowerPoints.Selectors
public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.Poset.Inclusion
import Mathlib.Data.Set.Finite.Lattice
import TopologyByExample.Forcing.Combinatorics.UncountableFamilies

/-!
# A forcing for avoiding partial selectors

Conditions are finite sets of partial selectors whose union misses at least
one point on every row. Two conditions of size at most `k` are compatible
when they have the same trace on the first `2k` rows. On every later row
their union leaves at least one point free by the size bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TowerPoints

open TransitiveModel PartitionForcing

variable {e m F G Γ : ZFSet.{u}} {V : Set ZFSet.{u}} [TransitiveModel V]

/-- The points on the first `k` rows lie in some finite initial segment. -/
theorem Rows.exists_cut (h : Rows e) (k : ℕ) :
    ∃ j ∈ ZFSet.omega, ∀ n < k, ∀ i ∈ row e (zfNat n), i ∈ j := by
  have hfk : (Set.Iio k).Finite := by
    rw [← Finset.coe_range]
    exact (Finset.range k).finite_toSet
  have hfin : (⋃ n ∈ Set.Iio k, row e (zfNat n)).Finite :=
    hfk.biUnion fun n _ ↦ h.finite _ (zfNat_mem_omega n)
  obtain ⟨j, hj, hb⟩ := exists_omega_bound_finite hfin (by
    intro i hi
    obtain ⟨n, hn⟩ := Set.mem_iUnion.mp hi
    obtain ⟨-, hi⟩ := Set.mem_iUnion.mp hn
    exact hi.1)
  exact ⟨j, hj, fun n hn i hi ↦ hb i (Set.mem_iUnion.mpr
    ⟨n, Set.mem_iUnion.mpr ⟨hn, hi⟩⟩)⟩

/-- Fewer partial selectors than points leave at least one point on this row. -/
theorem Rows.missing (h : Rows e) {k : ℕ} (hs : ∀ H ∈ F, Sparse e H)
    (hb : size F < ((k + 2 : ℕ) : ℕ∞)) :
    ∃ i ∈ row e (zfNat k), ∀ H ∈ F, i ∉ H := by
  by_contra! hno
  choose! f hf hi using hno
  refine absurd ((h.large k).trans (Set.encard_le_encard_of_injOn (t := {x | x ∈ F})
    (f := f) hf ?_)) (not_le.mpr hb)
  intro i hmi j hmj heq
  exact hs _ (hf _ hmi) _ (zfNat_mem_omega k) i (hi _ hmi) j (heq ▸ hi _ hmj) hmi.2 hmj.2

/-- A condition leaves a point available on each row. -/
def Leaves (e F : ZFSet.{u}) : Prop :=
  ∀ m ∈ ZFSet.omega, ∃ i ∈ ZFSet.omega, ZFSet.pair m i ∈ e ∧ ∀ H ∈ F, i ∉ H

/-- Rows may equivalently be indexed by the external natural numbers. -/
theorem leaves_iff : Leaves e F ↔ ∀ n : ℕ, ∃ i ∈ row e (zfNat n), ∀ H ∈ F, i ∉ H := by
  constructor
  · intro h n
    obtain ⟨i, hi, hmi, h⟩ := h _ (zfNat_mem_omega n)
    exact ⟨i, ⟨hi, hmi⟩, h⟩
  · intro h m hm
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨i, ⟨hi, hmi⟩, h⟩ := h n
    exact ⟨i, hi, hmi, h⟩

variable (h : Rows e) (he : e ∈ V) (hΓ : Γ ∈ V)

/-- The order by adding finitely many partial selectors at a time. -/
def missingPoset (h : Rows e) (he : e ∈ V) (hΓ : Γ ∈ V) : ForcingPoset V :=
  ForcingPoset.ofExtension
    (sep_mem_of_definable (P := Leaves e) (by have := omega_mem (M := V); unfold Leaves; zfdef)
      (finSubsetsIn_mem hΓ)) <| ZFSet.mem_sep.mpr ⟨empty_mem_finSubsetsIn hΓ, fun m hm ↦ by
        obtain ⟨i, hi, hmi⟩ := h.nonempty.2 _ hm
        exact ⟨i, hi, hmi, fun H hH ↦ (ZFSet.notMem_empty H hH).elim⟩⟩

/-- A condition is a finite family leaving a point free on every row. -/
theorem mem_missing : F ∈ (missingPoset h he hΓ).P ↔ F ∈ finSubsetsIn V Γ ∧ Leaves e F :=
  ZFSet.mem_sep

omit [TransitiveModel V] in
private theorem bound {n : ℕ} (hi : HasInjectionIn V F (zfNat n)) : size F ≤ n := by
  simpa only [size_zfNat] using size_le_of_injection hi

/-- Two small conditions with the same initial trace have a common extension. -/
private theorem compatible (hs : ∀ H ∈ Γ, Sparse e H) {k : ℕ} {j : ZFSet.{u}}
    (hj : ∀ n < k + k, ∀ i ∈ row e (zfNat n), i ∈ j)
    (hF : F ∈ (missingPoset h he hΓ).P) (hG : G ∈ (missingPoset h he hΓ).P)
    (hFk : HasInjectionIn V F (zfNat k)) (hGk : HasInjectionIn V G (zfNat k))
    (htr : ∀ i ∈ j, (∃ H ∈ F, i ∈ H) ↔ ∃ H ∈ G, i ∈ H) :
    (missingPoset h he hΓ).Compat F G := by
  obtain ⟨hf, hF'⟩ := (mem_missing h he hΓ).mp hF
  have hfg := union_mem_finSubsetsIn hΓ hf ((mem_missing h he hΓ).mp hG).1
  have hle : Leaves e (F ∪ G) := by
    refine leaves_iff.mpr fun n ↦ ?_
    by_cases hn : n < k + k
    · obtain ⟨i, hi, hm⟩ := leaves_iff.mp hF' n
      refine ⟨i, hi, fun H hH hHi ↦ ?_⟩
      rcases ZFSet.mem_union.mp hH with hH | hH
      · exact hm H hH hHi
      obtain ⟨H', hH', hh⟩ := (htr i (hj n hn i hi)).mpr ⟨H, hH, hHi⟩
      exact hm H' hH' hh
    refine h.missing (fun _ h ↦ hs _ (subset_of_mem_finSubsetsIn hΓ hfg h)) ?_
    refine lt_of_le_of_lt (Set.encard_le_encard (show {x | x ∈ F ∪ G} ⊆
      {x | x ∈ F} ∪ {x | x ∈ G} from fun _ hx ↦ ZFSet.mem_union.mp hx)) ?_
    refine lt_of_le_of_lt ((Set.encard_union_le _ _).trans
      (add_le_add (bound hFk) (bound hGk))) ?_
    exact_mod_cast (show k + k < n + 2 by omega)
  have hu := (mem_missing h he hΓ).mpr ⟨hfg, hle⟩
  exact ⟨_, hu, ForcingPoset.ofExtension_le.mpr ⟨hu, hF, fun _ hx ↦ ZFSet.mem_union.mpr (.inl hx)⟩,
    ForcingPoset.ofExtension_le.mpr ⟨hu, hG, fun _ hx ↦ ZFSet.mem_union.mpr (.inr hx)⟩⟩

/-- The forcing to avoid the partial selectors has the countable chain condition. -/
theorem missing_hasCCC (hs : ∀ H ∈ Γ, Sparse e H) : HasCCC V (missingPoset h he hΓ) := by
  intro A hA ⟨hAP, hinc⟩
  by_contra hunc
  have hw := omega_mem (M := V)
  obtain ⟨k, hk, hB⟩ := exists_uncountable_class hA hw isCountableIn_omega hunc
    (definable_hasInjectionIn (V := V)) fun F hF ↦ by
      obtain ⟨hF, -, hf⟩ := (mem_finSubsetsIn hΓ).mp ((mem_missing h he hΓ).mp (hAP hF)).1
      exact (isFiniteIn_iff_exists_hasInjectionIn_omega hF).mp hf
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  have hkV := trans hw hk
  have hB' := sep_mem_of_definable (P := fun F ↦ HasInjectionIn V F (zfNat k))
    (by have h := definable_hasInjectionIn (V := V); zfdef [h]) hA
  obtain ⟨j, hj, hcut⟩ := h.exists_cut (k + k)
  have hjV := trans hw hj
  refine hB (SouslinPair.countable_of_relation hB' (finSubsetsIn_mem hw)
    isCountableIn_finSubsetsIn_omega (R := fun F D ↦ ∀ i ∈ j, i ∈ D ↔ ∃ H ∈ F, i ∈ H)
    (by zfdef) ?_ ?_)
  · intro F hF
    exact ⟨ZFSet.sep (fun i ↦ ∃ H ∈ F, i ∈ H) j, mem_finSubsetsIn_of_finite hw
      ((finite_of_mem_omega hj).subset fun _ h ↦ (ZFSet.mem_sep.mp h).1)
      (fun _ h ↦ isOrdinal_omega.isTransitive _ hj (ZFSet.mem_sep.mp h).1),
      fun i hi ↦ ZFSet.mem_sep.trans (and_iff_right hi)⟩
  · intro F hF G hG D _ hFD hGD
    obtain ⟨hF, hFk⟩ := ZFSet.mem_sep.mp hF
    obtain ⟨hG, hGk⟩ := ZFSet.mem_sep.mp hG
    by_contra hne
    exact hinc F hF G hG hne (compatible h he hΓ hs hcut (hAP hF) (hAP hG)
      hFk hGk fun i hi ↦ (hFD i hi).symm.trans (hGD i hi))

end TopologyByExample.Forcing.TowerPoints
