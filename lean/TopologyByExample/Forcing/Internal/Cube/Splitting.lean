/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Cube.Sequence
public import TopologyByExample.Forcing.Combinatorics.Splitting
import TopologyByExample.Forcing.FormulaMeta.InModel
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The splitting threshold for a cube inside a transitive model

The infinite coordinate traces of one sequence form an internal family injecting into the
index set. If they do not split an infinite set of indices, the corresponding subsequence
converges. Conversely a splitting family gives a sequence with no convergent subsequence
by reading its incidence matrix along the other axis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.InternalCube

open TransitiveModel
open Internal (OnTail)

variable {M : Set ZFSet.{u}} [TransitiveModel M] {I x i a y s : ZFSet.{u}}

/-- A splitting family of cardinality at most that of the index set. -/
def SmallSplitting (M : Set ZFSet.{u}) [TransitiveModel M] (I : ZFSet.{u}) : Prop :=
  ∃ S ∈ M, (∀ s ∈ S, IsInfiniteSubOmega s) ∧ HasInjectionIn M S I ∧
    ∀ a ∈ powersetIn M ZFSet.omega, IsInfiniteSubOmega a →
      ∃ s ∈ S, IsInfiniteSubOmega (a ∩ s) ∧ IsInfiniteSubOmega (a \ s)

/-- `s` records the indices where coordinate `i` is one. -/
def Column (x s i : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega, n ∈ s ↔ i ∈ apply x n

/-- No column of a convergent subsequence can split its set of indices. -/
theorem Converges.no_split (h : Converges I x a y) (hi : i ∈ I) (hc : Column x s i)
    (h₁ : IsInfiniteSubOmega (a ∩ s)) (h₂ : IsInfiniteSubOmega (a \ s)) : False := by
  obtain ⟨k, hk, he⟩ := h i hi
  obtain ⟨m, hm, hkm⟩ := h₁.2 k hk
  obtain ⟨n, hn, hkn⟩ := h₂.2 k hk
  obtain ⟨hm', hms⟩ := ZFSet.mem_inter.mp hm
  obtain ⟨hn', hns⟩ := ZFSet.mem_sdiff.mp hn
  exact hns ((hc n (h₂.1 hn)).mpr ((he n hn' hkn).mpr
    ((he m hm' hkm).mp ((hc m (h₁.1 hm)).mp hms))))

/-- The internal incidence sequence of a family injected into `I`. -/
theorem exists_rows {S e : ZFSet.{u}} (hI : I ∈ M) (hS : S ∈ M) (he : e ∈ M)
    (hinj : IsInjection S I e) :
    ∃ x ∈ funsIn M ZFSet.omega (powersetIn M I), ∀ s ∈ S, Column x s (apply e s) := by
  let P (n y : ZFSet.{u}) := ∀ i ∈ I, i ∈ y ↔ ∃ s ∈ S, apply e s = i ∧ n ∈ s
  have hP : ∀ n ∈ ZFSet.omega, ∃ y ∈ powersetIn M I, P n y := by
    intro n hn
    refine ⟨ZFSet.sep (fun i ↦ ∃ s ∈ S, apply e s = i ∧ n ∈ s) I,
      (mem_powersetIn hI).mpr ⟨by in_model, ZFSet.sep_subset⟩,
      fun i hi ↦ ?_⟩
    rw [ZFSet.mem_sep, and_iff_right hi]
  obtain ⟨x, hx, hxf, hxs⟩ := exists_selector_of_definable (P := P) omega_mem (powersetIn_mem hI)
    (by zfdef) hP
  refine ⟨x, (mem_funsIn omega_mem (powersetIn_mem hI)).mpr ⟨hx, hxf⟩, fun s hs n hn ↦ ?_⟩
  rw [hxs n hn _ (apply_mem_codomain hinj.1 hs)]
  refine ⟨fun h ↦ ⟨s, hs, rfl, h⟩, ?_⟩
  rintro ⟨t, ht, heq, hnt⟩
  exact hinj.apply_inj ht hs heq ▸ hnt

/-- A splitting family gives a sequence in the cube with no convergent subsequence. -/
theorem SmallSplitting.not_seqCompact (hs : SmallSplitting M I) (hI : I ∈ M) :
    ¬ SeqCompact M I := by
  obtain ⟨S, hS, -, ⟨e, he, hinj⟩, hsplit⟩ := hs
  obtain ⟨x, hx, hxs⟩ := exists_rows hI hS he hinj
  intro h
  obtain ⟨a, ha, hai, y, -, hy⟩ := h x hx
  obtain ⟨s, hs, h₁, h₂⟩ := hsplit a ha hai
  exact hy.no_split (apply_mem_codomain hinj.1 hs) (hxs s hs) h₁ h₂

/-- The set of all infinite coordinate traces of a sequence. -/
def columns (M : Set ZFSet.{u}) [TransitiveModel M] (I x : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun s ↦ IsInfiniteSubOmega s ∧ ∃ i ∈ I, Column x s i) (powersetIn M ZFSet.omega)

theorem columns_mem (hI : I ∈ M) (hx : x ∈ M) : columns M I x ∈ M := by
  unfold columns IsInfiniteSubOmega Column
  in_model

theorem columns_inject (hI : I ∈ M) (hx : x ∈ M) : HasInjectionIn M (columns M I x) I := by
  refine hasInjectionIn_of_selector (P := Column x) (columns_mem hI hx) hI
    (by unfold Column; zfdef) (fun _ h ↦ (ZFSet.mem_sep.mp h).2.2) ?_
  intro s hs t ht i _ hsi hti
  have hs' := (ZFSet.mem_sep.mp hs).2.1.1
  have ht' := (ZFSet.mem_sep.mp ht).2.1.1
  exact ZFSet.ext fun n ↦ ⟨fun h ↦ (hti n (hs' h)).mpr ((hsi n (hs' h)).mp h),
    fun h ↦ (hsi n (ht' h)).mpr ((hti n (ht' h)).mp h)⟩

/-- If coordinate `i` fails to settle, its column is infinite and splits the chosen indices. -/
theorem split_of_unstable (hx : x ∈ M) (hi : i ∈ I) (hI : I ∈ M) (ha : a ⊆ ZFSet.omega)
    (h : ¬ OnTail a fun n ↦ i ∈ apply x n ↔ i ∈ limit I x a) :
    ∃ s ∈ columns M I x, IsInfiniteSubOmega (a ∩ s) ∧ IsInfiniteSubOmega (a \ s) := by
  let s := ZFSet.sep (fun n ↦ i ∈ apply x n) ZFSet.omega
  have hsM : s ∈ M := by unfold s; in_model
  have hc : Column x s i := fun n hn ↦ ZFSet.mem_sep.trans (and_iff_right hn)
  have hy : i ∉ limit I x a := by
    intro hiy
    obtain ⟨k, hk, he⟩ := (mem_limit.mp hiy).2
    exact h ⟨k, hk, fun n hn hkn ↦ iff_of_true (he n hn hkn) hiy⟩
  have h₁ : IsInfiniteSubOmega (a ∩ s) := by
    refine ⟨fun _ hn ↦ ha (ZFSet.mem_inter.mp hn).1, fun k hk ↦ ?_⟩
    by_contra hn
    apply h
    refine ⟨k, hk, fun n hna hkn ↦ iff_of_false (fun hni ↦ ?_) hy⟩
    exact hn ⟨n, ZFSet.mem_inter.mpr ⟨hna, (hc n (ha hna)).mpr hni⟩, hkn⟩
  have hsi : IsInfiniteSubOmega s := by
    refine ⟨ZFSet.sep_subset, fun k hk ↦ ?_⟩
    obtain ⟨n, hn, hkn⟩ := h₁.2 k hk
    exact ⟨n, (ZFSet.mem_inter.mp hn).2, hkn⟩
  refine ⟨s, ZFSet.mem_sep.mpr ⟨(mem_powersetIn omega_mem).mpr ⟨hsM, hsi.1⟩, hsi, i, hi, hc⟩,
    h₁, fun _ hn ↦ ha (ZFSet.mem_sdiff.mp hn).1, fun k hk ↦ ?_⟩
  by_contra hn
  apply hy
  refine mem_limit.mpr ⟨hi, k, hk, fun n hna hkn ↦ (hc n (ha hna)).mp ?_⟩
  exact Classical.byContradiction fun hns ↦ hn ⟨n, ZFSet.mem_sdiff.mpr ⟨hna, hns⟩, hkn⟩

/-- Failure of sequential compactness produces an internal small splitting family. -/
theorem smallSplitting_of_not_seqCompact (hI : I ∈ M) (h : ¬ SeqCompact M I) :
    SmallSplitting M I := by
  unfold SeqCompact at h
  push Not at h
  obtain ⟨x, hx, h⟩ := h
  have hxM := (mem_funsIn omega_mem (powersetIn_mem hI)).mp hx |>.1
  refine ⟨columns M I x, columns_mem hI hxM, fun _ hs ↦ (ZFSet.mem_sep.mp hs).2.1,
    columns_inject hI hxM, fun a ha hai ↦ ?_⟩
  have hy := limit_mem hI hxM ((mem_powersetIn omega_mem).mp ha).1
  by_contra hno
  apply h a ha hai _ hy
  exact fun i hi ↦ Classical.byContradiction fun hn ↦ hno (split_of_unstable hxM hi hI hai.1 hn)

/-- The Cantor cube is sequentially compact exactly below the splitting threshold in `M`. -/
theorem seqCompact_iff (hI : I ∈ M) : SeqCompact M I ↔ ¬ SmallSplitting M I :=
  ⟨fun h hs ↦ hs.not_seqCompact hI h, fun hs ↦
    Classical.byContradiction fun h ↦ hs (smallSplitting_of_not_seqCompact hI h)⟩

/-- The index set is the first uncountable ordinal of the model. -/
theorem seqCompact_alephOne_iff (M : Set ZFSet.{u}) [TransitiveModel M] :
    SeqCompact M (aleph1In M) ↔ ¬ SplittingNumberEqAleph1In M :=
  seqCompact_iff aleph1In_mem

end TopologyByExample.Forcing.InternalCube
