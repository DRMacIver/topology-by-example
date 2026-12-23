/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.CountableTightness5.Escape
import TopologyByExample.Forcing.PartitionForcing.Width
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Wip.CountableTightness5.Hull
import TopologyByExample.Wip.GoodnessModels3.Maximal

/-!
# Compact spaces in smaller models

Let `V ⊆ W` be transitive models with the same `ω₁`, and let `X` be a compact regular family in `W`.
Three relations between basic sets are important: the closure of one is contained in the other, they
are disjoint, and one is contained in the other. If `V` contains these three relations, then `V`
contains the set of all points of `X` in `V`, since these points can be described with the three
relations. We show that in `V` this set is a compact regular family. Compactness is proved in `V`
with maximal consistent sets of indices, where covers by finitely many basic sets are taken
from `W`.

If each nonempty basic set of `X` contains a point in `V`, then a point which is determined by
countably many indices among the points in `V` is determined by them in `X`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SpacePromise

open TransitiveModel TreePoset PPointLimit GoodnessModels

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
variable {X R D T : ZFSet.{u}} {c d e i j k y z : ZFSet.{u}}

/-- A finite set in a model has a finite size in the model. -/
theorem exists_size {o : ZFSet.{u}} (ho : o ∈ V) (hd : d ⊆ o) (hf : {x | x ∈ d}.Finite) :
    d ∈ V ∧ ∃ n ∈ ZFSet.omega.{u}, HasInjectionIn V d n := by
  have h := (mem_b3FinSubsetsIn ho).mp ((mem_finSubsetsIn_iff ho).mpr ⟨hd, hf⟩)
  refine ⟨h.1, ?_⟩
  obtain ⟨n, hn⟩ := h.2.2
  have hnω := zfNat_mem_omega.{u} n
  obtain ⟨f, hf, hfb⟩ := hasBijectionIn_symm (trans omega_mem hnω) h.1 hn
  exact ⟨_, hnω, f, hf, hfb.1⟩

/-- **Finite covers.** Suppose that each point of a compact family has an index `k` with the
property `Φ`, or an index of a basic set which is disjoint from a basic set with index in `d`. Then
finitely many basic sets with property `Φ` cover the intersection of finitely many basic sets with
indices in `d`. -/
theorem exists_finite_cover (hX : X ∈ W) (hc : CompactFamilyIn W (aleph1In W) ZFSet.omega X)
    (hr : RegularFamilyIn (aleph1In W) X) {Φ : ZFSet.{u} → Prop} (hΦ : Definable1 W Φ) (hd : d ∈ W)
    (h : ∀ y ∈ X, ∃ k ∈ y, Φ k ∨ ∃ j ∈ d, ∀ v ∈ X, j ∈ v → k ∉ v) :
    ∃ P f : Set ZFSet.{u}, P.Finite ∧ f.Finite ∧ (∀ k ∈ P, k ∈ aleph1In W ∧ Φ k) ∧
      (∀ j ∈ f, j ∈ d) ∧ ∀ y ∈ X, (∀ j ∈ f, j ∈ y) → ∃ k ∈ P, k ∈ y := by
  classical
  by_contra! hno
  have h1 := aleph1In_mem (M := W)
  obtain ⟨z, hz, hzI⟩ := hc (ZFSet.sep (fun k ↦ Φ k ∨ ∃ j ∈ d, ∀ v ∈ X, j ∈ v → k ∉ v)
    (aleph1In W)) (sep_mem_of_definable (by zfdef [hΦ]) h1) ZFSet.sep_subset fun c _ hc ↦ by
      have hcf := FarRelationRows.FarRel.finite_of_part hc
      have hch : ∀ k ∈ {k | k ∈ c ∧ ¬ Φ k}, ∃ j ∈ d, ∀ v ∈ X, j ∈ v → k ∉ v :=
        fun k hk ↦ (ZFSet.mem_sep.mp (hc.1 hk.1)).2.resolve_left hk.2
      have hcn : {k | k ∈ c ∧ ¬ Φ k}.Finite := hcf.subset fun _ h ↦ h.1
      choose! F hFd hF using hch
      obtain ⟨y, hy, hdy, hyc⟩ := hno {k | k ∈ c ∧ Φ k} (F '' {k | k ∈ c ∧ ¬ Φ k})
        (hcf.subset fun _ h ↦ h.1) (hcn.image F)
        (fun k hk ↦ ⟨(ZFSet.mem_sep.mp (hc.1 hk.1)).1, hk.2⟩)
          (Set.forall_mem_image.mpr fun k hk ↦ hFd k hk)
      refine ⟨y, hy, fun k hk hky ↦ ?_⟩
      by_cases h2 : Φ k
      · exact hyc k ⟨hk, h2⟩ hky
      · exact hF k ⟨hk, h2⟩ y hy (hdy _ (Set.mem_image_of_mem F ⟨hk, h2⟩)) hky
  obtain ⟨k, hk, h2⟩ := h z hz
  exact hzI k (ZFSet.mem_sep.mpr ⟨(hr.1 z hz).1 hk, h2⟩) hk

/-- The points of `X` in the model `V`. -/
@[expose] noncomputable def part (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u}) :
    ZFSet.{u} := ZFSet.sep (· ∈ X) (powersetIn V (aleph1In V))

/-- The smaller model `V` contains the relations between the basic sets of the compact regular
family `X` in `W`. -/
structure Traced (V W : Set ZFSet.{u}) [TransitiveModel V] [TransitiveModel W]
    (X R D T : ZFSet.{u}) : Prop where
  sub : V ⊆ W
  aleph1_eq : aleph1In W = aleph1In V
  mem : X ∈ W
  regular : RegularFamilyIn (aleph1In V) X
  compact : CompactFamilyIn W (aleph1In V) ZFSet.omega X
  nonempty : ∃ y, y ∈ X
  inner_mem : R ∈ V
  apart_mem : D ∈ V
  below_mem : T ∈ V
  inner : ∀ j ∈ aleph1In V, ∀ i ∈ aleph1In V, ZFSet.pair j i ∈ R ↔ Inner X j i
  apart : ∀ k ∈ aleph1In V, ∀ j ∈ aleph1In V, ZFSet.pair k j ∈ D ↔ ∀ v ∈ X, j ∈ v → k ∉ v
  below : ∀ k ∈ aleph1In V, ∀ i ∈ aleph1In V, ZFSet.pair k i ∈ T ↔ ∀ v ∈ X, k ∈ v → i ∈ v

/-- A description of the points of the family by the three relations. -/
@[expose] def Described (R D T o z : ZFSet.{u}) : Prop :=
  (∃ i, i ∈ z) ∧ (∀ i ∈ z, ∃ j ∈ z, ZFSet.pair j i ∈ R) ∧
  (∀ j ∈ o, ∀ i ∈ o, ZFSet.pair j i ∈ R → i ∈ z ∨ ∃ k ∈ z, ZFSet.pair k j ∈ D) ∧
  (∀ i ∈ z, ∀ j ∈ z, ∃ k ∈ z, ZFSet.pair k i ∈ T ∧ ZFSet.pair k j ∈ T) ∧
  ∀ i ∈ z, ZFSet.pair i i ∉ D

theorem mem_part : z ∈ part V X ↔ z ∈ V ∧ z ⊆ aleph1In V ∧ z ∈ X := by
  rw [part, ZFSet.mem_sep, mem_powersetIn aleph1In_mem, and_assoc]

/-- A finite subset of a point of a regular family contains a smaller basic set. -/
theorem exists_below (hr : RegularFamilyIn (aleph1In V) X) (hy : y ∈ X) {d : Set ZFSet.{u}}
    (hd : d.Finite) (hdy : ∀ i ∈ d, i ∈ y) : ∃ k ∈ y, ∀ v ∈ X, k ∈ v → ∀ i ∈ d, i ∈ v := by
  refine hd.induction_on_subset (motive := fun s _ ↦ ∃ k ∈ y, ∀ v ∈ X, k ∈ v → ∀ i ∈ s, i ∈ v)
    _ ?_ fun {i s} hi _ _ ⟨k, hk, h⟩ ↦ ?_
  · obtain ⟨k, hk, -⟩ := (hr.1 y hy).2
    exact ⟨k, hk, fun _ _ _ _ h ↦ h.elim⟩
  · obtain ⟨l, hl, h2⟩ := hr.2.1 y hy k hk i (hdy i hi)
    refine ⟨l, hl, fun v hv hlv x hx ↦ ?_⟩
    obtain rfl | hx := Set.mem_insert_iff.mp hx
    exacts [(h2 v hv hlv).2, h v hv (h2 v hv hlv).1 x hx]

namespace Traced

variable (K : Traced V W X R D T)

include K

theorem subset_of_mem (hz : z ∈ X) : z ⊆ aleph1In V := (K.regular.1 z hz).1

/-- The points of the family are the sets with the description by the three relations. -/
theorem described_iff (hz : z ∈ W) (hz1 : z ⊆ aleph1In V) :
    Described R D T (aleph1In V) z ↔ z ∈ X := by
  constructor
  · rintro ⟨h0, ha, hb, hc, hd⟩
    have hr : RegularFamilyIn (aleph1In W) X := K.aleph1_eq ▸ K.regular
    obtain ⟨y, hy, hzy⟩ := exists_subset_point K.mem hr (K.aleph1_eq ▸ K.compact) hz
      (fun i hi ↦ by
        obtain ⟨j, hj, h⟩ := ha i hi
        exact ⟨j, hj, (K.inner j (hz1 hj) i (hz1 hi)).mp h⟩) fun d hd' ↦ by
          obtain ⟨hdz, hdf⟩ := (mem_finSubsetsIn_iff hz).mp hd'
          obtain ⟨k, hk, h⟩ : ∃ k ∈ z, ∀ v ∈ X, k ∈ v → ∀ i ∈ {x | x ∈ d}, i ∈ v := by
            refine hdf.induction_on_subset (motive := fun s _ ↦ ∃ k ∈ z, ∀ v ∈ X, k ∈ v →
              ∀ i ∈ s, i ∈ v) _ ?_ fun {i s} hi _ _ ⟨k, hk, h⟩ ↦ ?_
            · obtain ⟨k, hk⟩ := h0
              exact ⟨k, hk, fun _ _ _ _ h ↦ h.elim⟩
            · obtain ⟨l, hl, h2, h3⟩ := hc k hk i (hdz hi)
              rw [K.below l (hz1 hl) k (hz1 hk)] at h2
              rw [K.below l (hz1 hl) i (hz1 (hdz hi))] at h3
              refine ⟨l, hl, fun v hv hlv x hx ↦ ?_⟩
              obtain rfl | hx := Set.mem_insert_iff.mp hx
              exacts [h3 v hv hlv, h v hv (h2 v hv hlv) x hx]
          have hk' := hd k hk
          rw [K.apart k (hz1 hk) k (hz1 hk)] at hk'
          push Not at hk'
          obtain ⟨v, hv, hkv, -⟩ := hk'
          exact ⟨v, hv, fun i hi ↦ h v hv hkv i hi⟩
    suffices h : y = z from h ▸ hy
    refine ZFSet.ext fun i ↦ ⟨fun hi ↦ ?_, fun hi ↦ hzy hi⟩
    have hy1 := K.subset_of_mem hy
    obtain ⟨j, hj, h⟩ := K.regular.2.2 y hy i hi
    refine (hb j (hy1 hj) i (hy1 hi) ((K.inner j (hy1 hj) i (hy1 hi)).mpr h)).resolve_right ?_
    rintro ⟨k, hk, h2⟩
    exact (K.apart k (hz1 hk) j (hy1 hj)).mp h2 y hy hj (hzy hk)
  · intro h
    obtain ⟨i, hi, -⟩ := (K.regular.1 z h).2
    refine ⟨⟨i, hi⟩, fun i hi ↦ ?_, fun j hj i hi h2 ↦ ?_, fun i hi j hj ↦ ?_, fun i hi h2 ↦ ?_⟩
    · obtain ⟨j, hj, h2⟩ := K.regular.2.2 z h i hi
      exact ⟨j, hj, (K.inner j (hz1 hj) i (hz1 hi)).mpr h2⟩
    · refine ((K.inner j hj i hi).mp h2 z h).imp_right fun ⟨k, hk, h3⟩ ↦ ⟨k, hk, ?_⟩
      exact (K.apart k (hz1 hk) j hj).mpr h3
    · obtain ⟨k, hk, h2⟩ := K.regular.2.1 z h i hi j hj
      exact ⟨k, hk, (K.below k (hz1 hk) i (hz1 hi)).mpr fun v hv hkv ↦ (h2 v hv hkv).1,
        (K.below k (hz1 hk) j (hz1 hj)).mpr fun v hv hkv ↦ (h2 v hv hkv).2⟩
    · exact (K.apart i (hz1 hi) i (hz1 hi)).mp h2 z h hi hi

/-- The set of all points of the family in the smaller model belongs to the smaller model. -/
theorem part_mem : part V X ∈ V := by
  have h1 := aleph1In_mem (M := V)
  have hR := K.inner_mem
  have hD := K.apart_mem
  have hT := K.below_mem
  have h : part V X = ZFSet.sep (fun z ↦ (∃ i ∈ aleph1In V, i ∈ z) ∧
      (∀ i ∈ z, ∃ j ∈ z, ZFSet.pair j i ∈ R) ∧ (∀ j ∈ aleph1In V, ∀ i ∈ aleph1In V,
        ZFSet.pair j i ∈ R → i ∈ z ∨ ∃ k ∈ z, ZFSet.pair k j ∈ D) ∧
      (∀ i ∈ z, ∀ j ∈ z, ∃ k ∈ z, ZFSet.pair k i ∈ T ∧ ZFSet.pair k j ∈ T) ∧
      ∀ i ∈ z, ZFSet.pair i i ∉ D) (powersetIn V (aleph1In V)) := by
    ext z
    rw [part, ZFSet.mem_sep, ZFSet.mem_sep]
    refine and_congr_right fun hz ↦ ?_
    obtain ⟨hz, hz1⟩ := (mem_powersetIn h1).mp hz
    refine (K.described_iff (K.sub hz) hz1).symm.trans (and_congr_left fun _ ↦ ?_)
    exact ⟨fun ⟨i, hi⟩ ↦ ⟨i, hz1 hi, hi⟩, fun ⟨i, _, hi⟩ ↦ ⟨i, hi⟩⟩
  rw [h]
  exact sep_mem_of_definable (by zfdef) (powersetIn_mem h1)

theorem regular_part : RegularFamilyIn (aleph1In V) (part V X) := by
  have h {z} (hz : z ∈ part V X) : z ∈ X := (mem_part.mp hz).2.2
  refine ⟨fun z hz ↦ K.regular.1 z (h hz), fun z hz i hi j hj ↦ ?_, fun z hz i hi ↦ ?_⟩
  · obtain ⟨k, hk, h2⟩ := K.regular.2.1 z (h hz) i hi j hj
    exact ⟨k, hk, fun v hv ↦ h2 v (h hv)⟩
  · obtain ⟨j, hj, h2⟩ := K.regular.2.2 z (h hz) i hi
    exact ⟨j, hj, fun y hy ↦ (h2 y (h hy)).imp_right fun ⟨k, hk, h3⟩ ↦
      ⟨k, hk, fun v hv ↦ h3 v (h hv)⟩⟩

/-- **Compactness in the smaller model.** -/
theorem compact_part : CompactFamilyIn V (aleph1In V) ZFSet.omega (part V X) := by
  have h1 := aleph1In_mem (M := V)
  have h1W := K.sub h1
  have hY := K.part_mem
  have hF := fins_mem h1
  have hRW := K.sub K.inner_mem
  have hDW := K.sub K.apart_mem
  have hTW := K.sub K.below_mem
  have hrW : RegularFamilyIn (aleph1In W) X := K.aleph1_eq ▸ K.regular
  have hcW : CompactFamilyIn W (aleph1In W) ZFSet.omega X := K.aleph1_eq ▸ K.compact
  intro I hI hI1 hfin
  let F := ZFSet.sep (fun d ↦ ∀ c ∈ fins (aleph1In V), c ⊆ I → ∃ y ∈ part V X, d ⊆ y ∧
    ∀ k ∈ c, k ∉ y) (fins (aleph1In V))
  have hFV : F ∈ V := sep_mem_of_definable (by zfdef) hF
  obtain ⟨M, hM, hM1, -, hMF, hMm⟩ := exists_maximal_finite h1 hFV (empty_mem V)
    (ZFSet.empty_subset _) fun d hd hd0 ↦ ZFSet.mem_sep.mpr ⟨hd, fun c hc hcI ↦ by
      obtain ⟨hc1, hcf⟩ := mem_fins.mp hc
      obtain ⟨hcV, n, hn, hcn⟩ := exists_size h1 hc1 hcf
      obtain ⟨y, hy, h⟩ := hfin c hcV ⟨hcI, n, hn, hcn⟩
      exact ⟨y, hy, fun x hx ↦ (ZFSet.notMem_empty x (hd0 hx)).elim, h⟩⟩
  -- a finite cover of an intersection of members of `M` contains a member of `M`
  have hcov {d : ZFSet.{u}} (hd : d ⊆ M) (hdf : {x | x ∈ d}.Finite) {P : Set ZFSet.{u}}
      (hP : P.Finite) (hP1 : ∀ k ∈ P, k ∈ aleph1In V) (h : ∀ y ∈ X, d ⊆ y → ∃ k ∈ P, k ∈ y) :
      ∃ k ∈ P, k ∈ M := by
    by_contra! hno
    have hch : ∀ k ∈ P, ∃ a c, a ∈ fins (aleph1In V) ∧ c ∈ fins (aleph1In V) ∧ c ⊆ I ∧
        (∀ x ∈ a, x ∈ M ∨ x = k) ∧ ∀ y ∈ part V X, a ⊆ y → ∃ l ∈ c, l ∈ y := by
      intro k hk
      obtain ⟨a, ha, haF, h2⟩ := hMm k (hP1 k hk) (hno k hk)
      by_contra! h3
      refine haF (ZFSet.mem_sep.mpr ⟨ha, fun c hc hcI ↦ ?_⟩)
      exact h3 a c ha hc hcI h2
    choose! a c ha hc hcI haM hac using hch
    have hD : ({x | x ∈ d} ∪ ⋃ k ∈ P, {x | x ∈ a k ∧ x ≠ k}).Finite :=
      hdf.union (hP.biUnion fun k hk ↦ (mem_fins.mp (ha k hk)).2.subset fun _ h ↦ h.1)
    have hC : (⋃ k ∈ P, {x | x ∈ c k}).Finite :=
      hP.biUnion fun k hk ↦ (mem_fins.mp (hc k hk)).2
    obtain ⟨D', hD', hDm⟩ := CccPrecaliber.exists_finite_mem hM hD.toFinset fun x hx ↦ by
      rcases hD.mem_toFinset.mp hx with h | h
      · exact hd h
      · simp only [Set.mem_iUnion] at h
        obtain ⟨k, hk, h2, h3⟩ := h
        exact (haM k hk x h2).resolve_right h3
    obtain ⟨C', hC', hCm⟩ := CccPrecaliber.exists_finite_mem hI hC.toFinset fun x hx ↦ by
      have h := hC.mem_toFinset.mp hx
      simp only [Set.mem_iUnion] at h
      obtain ⟨k, hk, h2⟩ := h
      exact hcI k hk h2
    obtain ⟨hD1, hDf⟩ := (mem_finSubsetsIn_iff hM).mp hD'
    obtain ⟨hC1, hCf⟩ := (mem_finSubsetsIn_iff hI).mp hC'
    obtain ⟨y, hy, hDy, hCy⟩ := (ZFSet.mem_sep.mp (hMF D' (mem_fins.mpr
      ⟨fun _ h ↦ hM1 (hD1 h), hDf⟩) hD1)).2 C' (mem_fins.mpr ⟨fun _ h ↦ hI1 (hC1 h), hCf⟩) hC1
    obtain ⟨k, hk, hky⟩ := h y (mem_part.mp hy).2.2 fun x hx ↦
      hDy ((hDm x).mpr (hD.mem_toFinset.mpr (.inl hx)))
    obtain ⟨l, hl, hly⟩ := hac k hk y hy fun x hx ↦ by
      by_cases hxk : x = k
      · exact hxk ▸ hky
      · refine hDy ((hDm x).mpr (hD.mem_toFinset.mpr (.inr ?_)))
        simp only [Set.mem_iUnion]
        exact ⟨k, hk, hx, hxk⟩
    refine hCy l ((hCm l).mpr (hC.mem_toFinset.mpr ?_)) hly
    simp only [Set.mem_iUnion]
    exact ⟨k, hk, hl⟩
  -- the same for covers which are given by a definable property
  have key {d : ZFSet.{u}} (hd : d ⊆ M) (hdf : {x | x ∈ d}.Finite) {Φ : ZFSet.{u} → Prop}
      (hΦ : Definable1 W Φ) (h : ∀ y ∈ X, ∃ k ∈ y, Φ k ∨ ∃ j ∈ d, ∀ v ∈ X, j ∈ v → k ∉ v) :
      ∃ k ∈ M, Φ k := by
    have hdV := (exists_size h1 (fun _ h ↦ hM1 (hd h)) hdf).1
    obtain ⟨P, f, hP, -, hP1, hfd, h2⟩ := exists_finite_cover K.mem hcW hrW hΦ (K.sub hdV) h
    obtain ⟨k, hk, hkM⟩ := hcov hd hdf hP (fun k hk ↦ K.aleph1_eq ▸ (hP1 k hk).1)
      fun y hy hdy ↦ h2 y hy fun j hj ↦ hdy (hfd j hj)
    exact ⟨k, hkM, (hP1 k hk).2⟩
  have hs1 {y i} (hy : y ∈ X) (hi : i ∈ y) : i ∈ aleph1In V := K.subset_of_mem hy hi
  have hin {y i} (hy : y ∈ X) (hi : i ∈ y) : ∃ j ∈ y, ZFSet.pair j i ∈ R := by
    obtain ⟨j, hj, h⟩ := K.regular.2.2 y hy i hi
    exact ⟨j, hj, (K.inner j (hs1 hy hj) i (hs1 hy hi)).mpr h⟩
  have hsing {j} (hj : j ∈ M) : ({j} : ZFSet.{u}) ⊆ M := fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hj
  have hsf {j : ZFSet.{u}} : {x | x ∈ ({j} : ZFSet.{u})}.Finite :=
    (Set.finite_singleton j).subset fun x hx ↦ ZFSet.mem_singleton.mp hx
  let z := ZFSet.sep (fun i ↦ ∃ j ∈ M, ZFSet.pair j i ∈ R) (aleph1In V)
  have hR := K.inner_mem
  have hz : z ∈ V := sep_mem_of_definable (by zfdef) h1
  have hz1 : z ⊆ aleph1In V := ZFSet.sep_subset
  have hzm {i} : i ∈ z ↔ i ∈ aleph1In V ∧ ∃ j ∈ M, ZFSet.pair j i ∈ R := ZFSet.mem_sep
  -- basic sets with index in `M` meet the family, also outside finite parts of `I`
  have hMy {j i} (hj : j ∈ M) (hiI : i ∈ I) : ∃ y ∈ part V X, j ∈ y ∧ i ∉ y := by
    obtain ⟨y, hy, h2, h3⟩ := (ZFSet.mem_sep.mp (hMF {j} (mem_fins.mpr
      ⟨fun x hx ↦ hM1 (hsing hj hx), hsf⟩) (hsing hj))).2 {i} (mem_fins.mpr
        ⟨fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hI1 hiI, hsf⟩)
          fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hiI
    exact ⟨y, hy, h2 (ZFSet.mem_singleton.mpr rfl), h3 i (ZFSet.mem_singleton.mpr rfl)⟩
  have hMy' {j} (hj : j ∈ M) : ∃ y ∈ part V X, j ∈ y := by
    obtain ⟨y, hy, h2, -⟩ := (ZFSet.mem_sep.mp (hMF {j} (mem_fins.mpr
      ⟨fun x hx ↦ hM1 (hsing hj hx), hsf⟩) (hsing hj))).2 ∅ (mem_fins.mpr
        ⟨ZFSet.empty_subset _, Set.finite_empty.subset fun x hx ↦ (ZFSet.notMem_empty x hx).elim⟩)
          (ZFSet.empty_subset _)
    exact ⟨y, hy, h2 (ZFSet.mem_singleton.mpr rfl)⟩
  have hsub {j i y} (hj : j ∈ M) (hi : i ∈ aleph1In V) (h : ZFSet.pair j i ∈ R) (hy : y ∈ X)
      (hjy : j ∈ y) : i ∈ y :=
    ((K.inner j (hM1 hj) i hi).mp h y hy).resolve_right fun ⟨k, hk, h2⟩ ↦ h2 y hy hjy hk
  refine ⟨z, mem_part.mpr ⟨hz, hz1, (K.described_iff (K.sub hz) hz1).mp ⟨?_, fun i hi ↦ ?_,
    fun j hj i hi hji ↦ ?_, fun i hi i' hi' ↦ ?_, fun i hi hii ↦ ?_⟩⟩, fun i hi hiz ↦ ?_⟩
  · obtain ⟨k, hk, l, hl, h⟩ := key (d := ∅) (ZFSet.empty_subset _)
      (Set.finite_empty.subset fun x hx ↦ (ZFSet.notMem_empty x hx).elim)
      (Φ := fun k ↦ ∃ l ∈ aleph1In V, ZFSet.pair k l ∈ R) (by zfdef) fun y hy ↦ by
        obtain ⟨l, hl, -⟩ := (K.regular.1 y hy).2
        obtain ⟨k, hk, h⟩ := hin hy hl
        exact ⟨k, hk, .inl ⟨l, hs1 hy hl, h⟩⟩
    exact ⟨l, hzm.mpr ⟨hl, k, hk, h⟩⟩
  · obtain ⟨hi1, j, hj, hji⟩ := hzm.mp hi
    have hiW := trans h1W hi1
    obtain ⟨k, hk, l, hl, h, h2⟩ := key (hsing hj) hsf
      (Φ := fun k ↦ ∃ l ∈ aleph1In V, ZFSet.pair k l ∈ R ∧ ZFSet.pair l i ∈ R) (by zfdef)
        fun y hy ↦ by
          rcases (K.inner j (hM1 hj) i hi1).mp hji y hy with h | ⟨k, hk, h⟩
          · obtain ⟨l, hl, h2⟩ := hin hy h
            obtain ⟨k, hk, h3⟩ := hin hy hl
            exact ⟨k, hk, .inl ⟨l, hs1 hy hl, h3, h2⟩⟩
          · exact ⟨k, hk, .inr ⟨j, ZFSet.mem_singleton.mpr rfl, h⟩⟩
    exact ⟨l, hzm.mpr ⟨hl, k, hk, h⟩, h2⟩
  · have hiW := trans h1W hi
    have hjW := trans h1W hj
    obtain ⟨k, hk, l, hl, h, h2⟩ := key (d := ∅) (ZFSet.empty_subset _)
      (Set.finite_empty.subset fun x hx ↦ (ZFSet.notMem_empty x hx).elim)
      (Φ := fun k ↦ ∃ l ∈ aleph1In V, ZFSet.pair k l ∈ R ∧ (l = i ∨ ZFSet.pair l j ∈ D))
        (by zfdef) fun y hy ↦ by
          rcases (K.inner j hj i hi).mp hji y hy with h | ⟨l, hl, h⟩
          · obtain ⟨k, hk, h2⟩ := hin hy h
            exact ⟨k, hk, .inl ⟨i, hi, h2, .inl rfl⟩⟩
          · obtain ⟨k, hk, h2⟩ := hin hy hl
            exact ⟨k, hk, .inl ⟨l, hs1 hy hl, h2, .inr ((K.apart l (hs1 hy hl) j hj).mpr h)⟩⟩
    have hlz := hzm.mpr ⟨hl, k, hk, h⟩
    rcases h2 with rfl | h2
    exacts [.inl hlz, .inr ⟨l, hlz, h2⟩]
  · obtain ⟨hi1, j, hj, hji⟩ := hzm.mp hi
    obtain ⟨hi1', j', hj', hji'⟩ := hzm.mp hi'
    have hiW := trans h1W hi1
    have hiW' := trans h1W hi1'
    obtain ⟨k, hk, l, hl, h, h2⟩ := key (d := {j, j'})
      (fun x hx ↦ (ZFSet.mem_pair.mp hx).elim (· ▸ hj) (· ▸ hj'))
      ((Set.toFinite {j, j'}).subset fun x hx ↦ ZFSet.mem_pair.mp hx)
      (Φ := fun k ↦ ∃ l ∈ aleph1In V, ZFSet.pair k l ∈ R ∧ ZFSet.pair l i ∈ T ∧
        ZFSet.pair l i' ∈ T) (by zfdef) fun y hy ↦ by
          rcases (K.inner j (hM1 hj) i hi1).mp hji y hy with h | ⟨k, hk, h⟩
          · rcases (K.inner j' (hM1 hj') i' hi1').mp hji' y hy with h' | ⟨k, hk, h'⟩
            · obtain ⟨l, hl, h2⟩ := K.regular.2.1 y hy i h i' h'
              obtain ⟨k, hk, h3⟩ := hin hy hl
              have hl1 := hs1 hy hl
              exact ⟨k, hk, .inl ⟨l, hl1, h3, (K.below l hl1 i hi1).mpr fun v hv h ↦ (h2 v hv h).1,
                (K.below l hl1 i' hi1').mpr fun v hv h ↦ (h2 v hv h).2⟩⟩
            · exact ⟨k, hk, .inr ⟨j', ZFSet.mem_pair.mpr (.inr rfl), h'⟩⟩
          · exact ⟨k, hk, .inr ⟨j, ZFSet.mem_pair.mpr (.inl rfl), h⟩⟩
    exact ⟨l, hzm.mpr ⟨hl, k, hk, h⟩, h2⟩
  · obtain ⟨hi1, j, hj, hji⟩ := hzm.mp hi
    obtain ⟨y, hy, hjy⟩ := hMy' hj
    have hyX := (mem_part.mp hy).2.2
    have h := hsub hj hi1 hji hyX hjy
    exact (K.apart i hi1 i hi1).mp hii y hyX h h
  · obtain ⟨hi1, j, hj, hji⟩ := hzm.mp hiz
    obtain ⟨y, hy, hjy, h⟩ := hMy hj hi
    exact h (hsub hj hi1 hji (mem_part.mp hy).2.2 hjy)

/-- **Points of countable character.** Let each nonempty basic set contain a point in the smaller
model. If a point is determined by countably many indices among the points in the smaller model,
then so it is in the whole family. -/
theorem pointed (hd : ∀ i ∈ aleph1In V, (∃ y ∈ X, i ∈ y) → ∃ y ∈ part V X, i ∈ y)
    (h : PointedFamilyIn V ZFSet.omega (part V X)) : PointedFamilyIn W ZFSet.omega X := by
  have h1 := aleph1In_mem (M := V)
  have hY := K.part_mem
  have hr := K.regular_part
  obtain ⟨z, hz, c₀, hc₀, hcz, hcc, hcu⟩ := h
  obtain ⟨c, hc, h0, hcz, hci⟩ := exists_closed_part hY hr hz hc₀ hcz hcc
  obtain ⟨hcV, hc1, hcc⟩ := (mem_ctbl h1).mp hc
  obtain ⟨-, hz1, hzX⟩ := mem_part.mp hz
  obtain ⟨g, hg, hgi⟩ := hcc
  refine ⟨z, hzX, c, K.sub hcV, hcz, ⟨g, K.sub hg, hgi⟩, fun v hv hcv ↦ ?_⟩
  by_contra hvz
  have hrW : RegularFamilyIn (aleph1In W) X := K.aleph1_eq ▸ K.regular
  obtain ⟨i, hi, hiv⟩ := exists_mem_not_mem hrW hzX hv (Ne.symm hvz)
  obtain ⟨j, hj, hji⟩ := K.regular.2.2 z hzX i hi
  obtain ⟨m, hm, hmj⟩ := (hji v hv).resolve_left hiv
  -- a finite part of `c` puts the points of the smaller model into the basic set `j`
  have hjV := trans h1 (hz1 hj)
  obtain ⟨P, f, -, hf, hP1, hfc, h2⟩ := exists_finite_cover hY K.compact_part hr (d := c)
    (Φ := fun k ↦ k = j) (by zfdef) hcV fun y hy ↦ by
      by_cases hjy : j ∈ y
      · exact ⟨j, hjy, .inl rfl⟩
      have : ¬ c ⊆ y := fun h ↦ hjy (hcu y hy (fun x hx ↦ h (h0 hx)) ▸ hj)
      obtain ⟨l, hl, hly⟩ : ∃ l ∈ c, l ∉ y := by
        by_contra! h
        exact this fun x hx ↦ h x hx
      obtain ⟨l', hl', h⟩ := hci l hl
      obtain ⟨k, hk, h⟩ := (h y hy).resolve_left hly
      exact ⟨k, hk, .inr ⟨l', hl', h⟩⟩
  obtain ⟨k, hk, h⟩ := exists_below K.regular hv (hf.insert m) fun x hx ↦
    (Set.mem_insert_iff.mp hx).elim (· ▸ hm) fun hx ↦ hcv (hfc x hx)
  obtain ⟨y, hy, hky⟩ := hd k (K.subset_of_mem hv hk) ⟨v, hv, hk⟩
  have hyX := (mem_part.mp hy).2.2
  replace h := h y hyX hky
  obtain ⟨l, hl, hly⟩ := h2 y hy fun x hx ↦ h x (Set.mem_insert_of_mem _ hx)
  exact hmj y hyX ((hP1 l hl).2 ▸ hly) (h m (Set.mem_insert _ _))

end Traced

end TopologyByExample.Forcing.SpacePromise
