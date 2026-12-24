/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.RemapFanBuild
public import TopologyByExample.Forcing.CaptureWideModels.WideStageRemap
public import TopologyByExample.Forcing.CaptureWideModels.WideStageTree

/-!
# Coordinate-wise remapping embeddings for mixed `L` / `S` / `C_l ↾ B` towers

We define the unified guide-preserving embedding
`(a, u) ↦ (pad a, remapCondAt P kinds n u)` where `kinds : ZFSet` records at
each coordinate `j ∈ δ` whether the coordinate is:
- `0` (`tree`, Case 1 `S`): kept verbatim (`id`),
- `1` (`fan`, `L`): entry tag projected via `P.remapEntry n` (guide fixed),
- `2` (`borel`, Case 2 `C_l ↾ B`): entry tag projected via `P.remapEntry n`
  (guide fixed).

Because guide letters are preserved verbatim at every coordinate,
`guide (remapCondAt P kinds n u) C.indices = guide u C.indices`, so
`valid_remapCondAt` holds unconditionally with no pattern assumption.

We prove:
1. Algebraic laws of `remapEntryAt` / `remapCondAt` (`idem`, `absorb_left`,
   `absorb_right`, `restrict`, `insert`, `congr`, `guide`, `valid`, `def`).
2. `tree_max_antichain_stays_max`: any maximal antichain of a tree order
   `CaptureBranch.regions` stays maximal in every outer model.
3. `remapGraph`, `apply_remapGraph`, `remapGraph_mem`, `remapGraph_func`:
   the graph of `(a, u) ↦ (apply e a, remapCondAt P kinds n u)`.
4. `predense_max_antichain_succ`: universal successor-step preservation of
   predensity of maximal antichains from fiber-level preservation (covering
   `tree`, `fan`, and `borel` uniformly).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CapturePatterns CaptureStart CaptureBranch
open CaptureIteration CaptureIteration.Plan CaptureTheta TagPartition

/-! ### 1. Coordinate-wise guide-preserving remapping (`tree` / `fan` / `borel`) -/

/-- The three successor coordinate types in the `2 Q S` wide iteration. -/
inductive CoordKind : Type
  | tree
  | fan
  | borel
  deriving DecidableEq

/-- Encode a `CoordKind` as a natural-number `ZFSet` tag (`0`, `1`, `2`). -/
def CoordKind.toZF : CoordKind → ZFSet.{u}
  | .tree => zfNat 0
  | .fan => zfNat 1
  | .borel => zfNat 2

/-- Coordinate-wise guide-preserving entry remapping: fixes `tree` (`0`)
coordinates verbatim and applies `P.remapEntry n` (keeping the guide letter
fixed and projecting the entry tag into `InSliceUpTo n`) on `fan` (`1`) and
`borel` (`2`) coordinates. -/
def remapEntryAt {M : CTM.{u}} (P : TagPartition M) (kinds : ZFSet.{u}) (n : ℕ)
    (j e : ZFSet.{u}) : ZFSet.{u} :=
  have := Classical.propDecidable (apply kinds j = zfNat 0)
  if apply kinds j = zfNat 0 then e else P.remapEntry n e

/-- `remapEntryAt` fixes `tree` coordinates. -/
theorem remapEntryAt_tree {M : CTM.{u}} (P : TagPartition M) (kinds : ZFSet.{u}) (n : ℕ)
    {j : ZFSet.{u}} (hj : apply kinds j = zfNat 0) (e : ZFSet.{u}) :
    remapEntryAt P kinds n j e = e := by
  simp [remapEntryAt, hj]

/-- `remapEntryAt` applies `P.remapEntry n` at `fan` coordinates. -/
theorem remapEntryAt_fan {M : CTM.{u}} (P : TagPartition M) (kinds : ZFSet.{u}) (n : ℕ)
    {j : ZFSet.{u}} (hj : apply kinds j = zfNat 1) (e : ZFSet.{u}) :
    remapEntryAt P kinds n j e = P.remapEntry n e := by
  have h0 : zfNat.{u} 1 ≠ zfNat 0 := fun h ↦ by have := zfNat_injective h; omega
  simp [remapEntryAt, hj, h0]

/-- `remapEntryAt` applies `P.remapEntry n` at `borel` coordinates. -/
theorem remapEntryAt_borel {M : CTM.{u}} (P : TagPartition M) (kinds : ZFSet.{u}) (n : ℕ)
    {j : ZFSet.{u}} (hj : apply kinds j = zfNat 2) (e : ZFSet.{u}) :
    remapEntryAt P kinds n j e = P.remapEntry n e := by
  have h0 : zfNat.{u} 2 ≠ zfNat 0 := fun h ↦ by have := zfNat_injective h; omega
  simp [remapEntryAt, hj, h0]

/-- `remapEntryAt` preserves the guide letter `kfst e` on every pair entry. -/
theorem kfst_remapEntryAt {M : CTM.{u}} (P : TagPartition M) (kinds : ZFSet.{u}) (n : ℕ)
    (j r ξ : ZFSet.{u}) :
    kfst (remapEntryAt P kinds n j (ZFSet.pair r ξ)) = r := by
  unfold remapEntryAt; split_ifs
  · exact kfst_pair r ξ
  · rw [P.remapEntry_pair, kfst_pair]

/-- `remapEntryAt` preserves `entries M.carrier true`. -/
theorem remapEntryAt_mem {M : CTM.{u}} (P : TagPartition M) (kinds : ZFSet.{u}) (n : ℕ)
    (j : ZFSet.{u}) {e : ZFSet.{u}} (he : e ∈ entries M.carrier true) :
    remapEntryAt P kinds n j e ∈ entries M.carrier true := by
  unfold remapEntryAt; split_ifs
  · exact he
  · exact P.remapEntry_mem n he

/-- `remapEntryAt` is idempotent. -/
theorem remapEntryAt_idem {M : CTM.{u}} (P : TagPartition M) (kinds : ZFSet.{u}) (n : ℕ)
    (j e : ZFSet.{u}) :
    remapEntryAt P kinds n j (remapEntryAt P kinds n j e) = remapEntryAt P kinds n j e := by
  unfold remapEntryAt; split_ifs
  · rfl
  · simp [TagPartition.remapEntry, kfst_pair, ksnd_pair, P.projTag_idem]

/-- Absorption: for `n ≤ m`, `remapEntryAt m (remapEntryAt n e) = remapEntryAt n e`. -/
theorem remapEntryAt_absorb_left {M : CTM.{u}} (P : TagPartition M) (kinds : ZFSet.{u})
    {n m : ℕ} (hnm : n ≤ m) (j e : ZFSet.{u}) :
    remapEntryAt P kinds m j (remapEntryAt P kinds n j e) = remapEntryAt P kinds n j e := by
  unfold remapEntryAt; split_ifs
  · rfl
  · simp [TagPartition.remapEntry, kfst_pair, ksnd_pair, P.projTag_absorb_left hnm]

/-- Absorption: for `n ≤ m`, `remapEntryAt n (remapEntryAt m e) = remapEntryAt n e`. -/
theorem remapEntryAt_absorb_right {M : CTM.{u}} (P : TagPartition M) (kinds : ZFSet.{u})
    {n m : ℕ} (hnm : n ≤ m) (j e : ZFSet.{u}) :
    remapEntryAt P kinds n j (remapEntryAt P kinds m j e) = remapEntryAt P kinds n j e := by
  unfold remapEntryAt; split_ifs
  · rfl
  · simp [TagPartition.remapEntry, kfst_pair, ksnd_pair, P.projTag_absorb_right hnm]

/-- Remap every entry in a condition `u : ZFSet` according to `kinds`. -/
def remapCondAt {M : CTM.{u}} (P : TagPartition M) (kinds : ZFSet.{u}) (n : ℕ)
    (u : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.range fun p : u ↦
    ZFSet.pair (kfst p.val) (remapEntryAt P kinds n (kfst p.val) (ksnd p.val))

/-- Membership in `remapCondAt` for a function `u`. -/
theorem mem_remapCondAt {M : CTM.{u}} {P : TagPartition M} {kinds : ZFSet.{u}} {n : ℕ}
    {u z : ZFSet.{u}} (hu : IsFunction u) :
    z ∈ remapCondAt P kinds n u ↔
      ∃ j e, ZFSet.pair j e ∈ u ∧ z = ZFSet.pair j (remapEntryAt P kinds n j e) := by
  rw [remapCondAt, ZFSet.mem_range]
  constructor
  · rintro ⟨⟨p, hpu⟩, rfl⟩
    obtain ⟨j, e, rfl⟩ := hu.1 p hpu
    exact ⟨j, e, hpu, by simp [kfst_pair, ksnd_pair]⟩
  · rintro ⟨j, e, hje, rfl⟩
    exact ⟨⟨ZFSet.pair j e, hje⟩, by simp [kfst_pair, ksnd_pair]⟩

/-- `remapCondAt` preserves `IsFunction`. -/
theorem isFunction_remapCondAt {M : CTM.{u}} (P : TagPartition M) (kinds : ZFSet.{u}) (n : ℕ)
    {u : ZFSet.{u}} (hu : IsFunction u) : IsFunction (remapCondAt P kinds n u) := by
  refine ⟨fun z hz ↦ ?_, fun j e₁ e₂ h₁ h₂ ↦ ?_⟩
  · obtain ⟨j, e, -, rfl⟩ := (mem_remapCondAt hu).mp hz
    exact ⟨j, remapEntryAt P kinds n j e, rfl⟩
  · obtain ⟨j₁, e₁', h₁', hp₁⟩ := (mem_remapCondAt hu).mp h₁
    obtain ⟨j₂, e₂', h₂', hp₂⟩ := (mem_remapCondAt hu).mp h₂
    obtain ⟨hj₁, he₁⟩ := ZFSet.pair_inj.mp hp₁
    obtain ⟨hj₂, he₂⟩ := ZFSet.pair_inj.mp hp₂
    subst hj₁; subst hj₂; rw [he₁, he₂, hu.2 j e₁' e₂' h₁' h₂']

/-- `dom (remapCondAt P kinds n u) = dom u`. -/
theorem dom_remapCondAt {M : CTM.{u}} (P : TagPartition M) (kinds : ZFSet.{u}) (n : ℕ)
    {u : ZFSet.{u}} (hu : IsFunction u) : dom (remapCondAt P kinds n u) = dom u := by
  ext j; simp only [mem_dom]
  constructor
  · rintro ⟨e', he'⟩
    obtain ⟨j', e, hje, hp⟩ := (mem_remapCondAt hu).mp he'
    obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hp
    exact ⟨e, hje⟩
  · rintro ⟨e, hje⟩
    exact ⟨remapEntryAt P kinds n j e, (mem_remapCondAt hu).mpr ⟨j, e, hje, rfl⟩⟩

/-- `apply (remapCondAt P kinds n u) j = remapEntryAt P kinds n j (apply u j)`. -/
theorem apply_remapCondAt {M : CTM.{u}} (P : TagPartition M) (kinds : ZFSet.{u}) (n : ℕ)
    {u j : ZFSet.{u}} (hu : IsFunction u) (hj : j ∈ dom u) :
    apply (remapCondAt P kinds n u) j = remapEntryAt P kinds n j (apply u j) :=
  apply_eq_of_mem (isFunction_remapCondAt P kinds n hu)
    ((mem_remapCondAt hu).mpr ⟨j, apply u j, pair_apply_mem hu hj, rfl⟩)

/-- `remapCondAt` commutes with `restrict`. -/
theorem restrict_remapCondAt {M : CTM.{u}} (P : TagPartition M) (kinds : ZFSet.{u}) (n : ℕ)
    {u j : ZFSet.{u}} (hu : IsFunction u) :
    restrict (remapCondAt P kinds n u) j = remapCondAt P kinds n (restrict u j) := by
  have hru : IsFunction (restrict u j) :=
    ⟨fun z hz ↦ hu.1 z (mem_restrict.mp hz).1,
     fun a b₁ b₂ h1 h2 ↦ hu.2 a b₁ b₂ (mem_restrict.mp h1).1 (mem_restrict.mp h2).1⟩
  ext z; rw [mem_restrict, mem_remapCondAt hru]
  constructor
  · rintro ⟨hz, k, hk, e', heq⟩
    obtain ⟨k', e, hke, hp⟩ := (mem_remapCondAt hu).mp hz
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (heq.symm.trans hp)
    exact ⟨k, e, pair_mem_restrict.mpr ⟨hke, hk⟩, heq⟩
  · rintro ⟨k, e, hke, rfl⟩
    obtain ⟨hku, hk⟩ := pair_mem_restrict.mp hke
    exact ⟨(mem_remapCondAt hu).mpr ⟨k, e, hku, rfl⟩, k, hk, remapEntryAt P kinds n k e, rfl⟩

/-- `remapCondAt` commutes with `insert (pair δ e)`. -/
theorem remapCondAt_insert {M : CTM.{u}} (P : TagPartition M) (kinds : ZFSet.{u}) (n : ℕ)
    {δ e u : ZFSet.{u}} (hu : IsFunction u) (hδ : δ ∉ dom u) :
    remapCondAt P kinds n (insert (ZFSet.pair δ e) u) =
      insert (ZFSet.pair δ (remapEntryAt P kinds n δ e)) (remapCondAt P kinds n u) := by
  have hiu : IsFunction (insert (ZFSet.pair δ e) u) := by
    refine ⟨fun z hz ↦ (ZFSet.mem_insert_iff.mp hz).elim (fun h ↦ ⟨δ, e, h⟩) (hu.1 z),
      fun a b₁ b₂ h1 h2 ↦ ?_⟩
    rcases ZFSet.mem_insert_iff.mp h1 with h1 | h1 <;>
    rcases ZFSet.mem_insert_iff.mp h2 with h2 | h2
    · exact (ZFSet.pair_inj.mp h1).2.trans (ZFSet.pair_inj.mp h2).2.symm
    · exact (hδ (mem_dom.mpr ⟨b₂, (ZFSet.pair_inj.mp h1).1 ▸ h2⟩)).elim
    · exact (hδ (mem_dom.mpr ⟨b₁, (ZFSet.pair_inj.mp h2).1 ▸ h1⟩)).elim
    · exact hu.2 a b₁ b₂ h1 h2
  ext z; rw [mem_remapCondAt hiu, ZFSet.mem_insert_iff, mem_remapCondAt hu]
  constructor
  · rintro ⟨j, e', hje, rfl⟩
    rcases ZFSet.mem_insert_iff.mp hje with h | h
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h; exact .inl rfl
    · exact .inr ⟨j, e', h, rfl⟩
  · rintro (rfl | ⟨j, e', hje, rfl⟩)
    · exact ⟨δ, e, ZFSet.mem_insert _ _, rfl⟩
    · exact ⟨j, e', ZFSet.mem_insert_of_mem _ hje, rfl⟩

/-- `remapCondAt` agrees on `u` when `kinds'` extends `kinds` on `dom u`. -/
theorem remapCondAt_congr {M : CTM.{u}} (P : TagPartition M) {kinds kinds' : ZFSet.{u}}
    (n : ℕ) {u : ZFSet.{u}} (hu : IsFunction u)
    (heq : ∀ j ∈ dom u, apply kinds' j = apply kinds j) :
    remapCondAt P kinds' n u = remapCondAt P kinds n u := by
  ext z; rw [mem_remapCondAt hu, mem_remapCondAt hu]
  refine exists_congr fun j ↦ exists_congr fun e ↦ and_congr_right fun hje ↦ ?_
  rw [show remapEntryAt P kinds' n j e = remapEntryAt P kinds n j e by
    unfold remapEntryAt; rw [heq j (mem_dom.mpr ⟨e, hje⟩)]]

/-- `remapCondAt` is idempotent on functions. -/
theorem remapCondAt_idem {M : CTM.{u}} (P : TagPartition M) (kinds : ZFSet.{u}) (n : ℕ)
    {u : ZFSet.{u}} (hu : IsFunction u) :
    remapCondAt P kinds n (remapCondAt P kinds n u) = remapCondAt P kinds n u := by
  ext z; rw [mem_remapCondAt (isFunction_remapCondAt P kinds n hu), mem_remapCondAt hu]
  constructor
  · rintro ⟨j, e', he', rfl⟩
    obtain ⟨j', e, hje, hp⟩ := (mem_remapCondAt hu).mp he'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    exact ⟨j, e, hje, by rw [remapEntryAt_idem]⟩
  · rintro ⟨j, e, hje, rfl⟩
    exact ⟨j, remapEntryAt P kinds n j e, (mem_remapCondAt hu).mpr ⟨j, e, hje, rfl⟩,
      by rw [remapEntryAt_idem]⟩

/-- Absorption: for `n ≤ m`, `remapCondAt m (remapCondAt n u) = remapCondAt n u`. -/
theorem remapCondAt_absorb_left {M : CTM.{u}} (P : TagPartition M) (kinds : ZFSet.{u})
    {n m : ℕ} (hnm : n ≤ m) {u : ZFSet.{u}} (hu : IsFunction u) :
    remapCondAt P kinds m (remapCondAt P kinds n u) = remapCondAt P kinds n u := by
  ext z; rw [mem_remapCondAt (isFunction_remapCondAt P kinds n hu), mem_remapCondAt hu]
  constructor
  · rintro ⟨j, e', he', rfl⟩
    obtain ⟨j', e, hje, hp⟩ := (mem_remapCondAt hu).mp he'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    exact ⟨j, e, hje, by rw [remapEntryAt_absorb_left P kinds hnm]⟩
  · rintro ⟨j, e, hje, rfl⟩
    exact ⟨j, remapEntryAt P kinds n j e, (mem_remapCondAt hu).mpr ⟨j, e, hje, rfl⟩,
      by rw [remapEntryAt_absorb_left P kinds hnm]⟩

/-- Absorption: for `n ≤ m`, `remapCondAt n (remapCondAt m u) = remapCondAt n u`. -/
theorem remapCondAt_absorb_right {M : CTM.{u}} (P : TagPartition M) (kinds : ZFSet.{u})
    {n m : ℕ} (hnm : n ≤ m) {u : ZFSet.{u}} (hu : IsFunction u) :
    remapCondAt P kinds n (remapCondAt P kinds m u) = remapCondAt P kinds n u := by
  ext z; rw [mem_remapCondAt (isFunction_remapCondAt P kinds m hu), mem_remapCondAt hu]
  constructor
  · rintro ⟨j, e', he', rfl⟩
    obtain ⟨j', e, hje, hp⟩ := (mem_remapCondAt hu).mp he'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    exact ⟨j, e, hje, by rw [remapEntryAt_absorb_right P kinds hnm]⟩
  · rintro ⟨j, e, hje, rfl⟩
    exact ⟨j, remapEntryAt P kinds m j e, (mem_remapCondAt hu).mpr ⟨j, e, hje, rfl⟩,
      by rw [remapEntryAt_absorb_right P kinds hnm]⟩

/-- `remapCondAt` preserves `guide` literally because every guide letter is kept fixed. -/
theorem guide_remapCondAt {M : CTM.{u}} (P : TagPartition M) (kinds : ZFSet.{u}) (n : ℕ)
    {C : Plan M.carrier true} {j u : ZFSet.{u}} (hu : C.Valid j u) :
    guide (remapCondAt P kinds n u) C.indices = guide u C.indices := by
  have h1 : ∀ z ∈ u, ∃ k r ξ, z = ZFSet.pair k (ZFSet.pair r ξ) := fun z hz ↦ by
    obtain ⟨k, e, rfl⟩ := hu.fn.1 z hz
    obtain ⟨r, -, ξ, -, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hu.sub hz)).2
    exact ⟨k, r, ξ, rfl⟩
  ext z
  constructor
  · intro hz
    obtain ⟨k, _, r, _, hz', -⟩ := ZFSet.mem_pairSep.mp hz
    subst hz'
    obtain ⟨hr, ξ', hke'⟩ := pair_mem_guide.mp hz
    obtain ⟨k', e, hke, hp⟩ := (mem_remapCondAt hu.fn).mp hke'
    obtain ⟨rfl, hp2⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨_, r₀, ξ₀, hpair⟩ := h1 _ hke
    obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hpair
    have hrr : r = r₀ := by
      have hk := kfst_remapEntryAt P kinds n k r₀ ξ₀
      rw [← hp2, kfst_pair] at hk
      exact hk
    subst hrr
    exact pair_mem_guide.mpr ⟨hr, ξ₀, hke⟩
  · intro hz
    obtain ⟨k, _, r, _, hz', -⟩ := ZFSet.mem_pairSep.mp hz
    subst hz'
    obtain ⟨hr, ξ₀, hke⟩ := pair_mem_guide.mp hz
    by_cases h0 : apply kinds k = zfNat 0
    · exact pair_mem_guide.mpr ⟨hr, ξ₀,
        (mem_remapCondAt hu.fn).mpr ⟨k, _, hke, by rw [remapEntryAt_tree P kinds n h0]⟩⟩
    · refine pair_mem_guide.mpr ⟨hr, P.projTag n ξ₀,
        (mem_remapCondAt hu.fn).mpr ⟨k, _, hke, ?_⟩⟩
      unfold remapEntryAt; rw [ite_eq_right h0, P.remapEntry_pair]

/-- `remapCondAt` preserves `C.Valid j` unconditionally (no pattern assumption needed). -/
theorem valid_remapCondAt {M : CTM.{u}} (P : TagPartition M) {kinds : ZFSet.{u}}
    (hkm : kinds ∈ M.carrier) (n : ℕ) {C : Plan M.carrier true}
    {j u : ZFSet.{u}} (hu : C.Valid j u) (hjm : j ∈ M.carrier) :
    C.Valid j (remapCondAt P kinds n u) := by
  have hrem_m : remapCondAt P kinds n u ∈ M.carrier := by
    have _ := hu.mem; have _ := hjm; have _ := hkm
    have _ : entries M.carrier true ∈ M.carrier := entries_mem true
    have _ : zfNat.{u} 0 ∈ M.carrier := TransitiveModel.trans omega_mem (zfNat_mem_omega 0)
    have hde := P.def_remapEntry_on_entries n
    have hEq : remapCondAt P kinds n u =
        ZFSet.sep (fun z ↦ ∃ k ∈ dom u, ∃ e ∈ entries M.carrier true,
          ∃ e' ∈ entries M.carrier true, ZFSet.pair k e ∈ u ∧
            ((apply kinds k = zfNat 0 ∧ e' = e) ∨
             (apply kinds k ≠ zfNat 0 ∧
                ∃ r ∈ M.carrier, ∃ ξ ∈ M.carrier, e = ZFSet.pair r ξ ∧ e' = P.remapEntry n e)) ∧
            z = ZFSet.pair k e')
          (ZFSet.prod (dom u) (entries M.carrier true)) := by
      ext z; rw [mem_remapCondAt hu.fn, ZFSet.mem_sep]
      constructor
      · rintro ⟨k, e, hke, rfl⟩
        obtain ⟨hk, he⟩ := ZFSet.pair_mem_prod.mp (hu.sub hke)
        obtain ⟨r, hr, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp he
        have hrm := TransitiveModel.trans (letters_mem (V := M.carrier)) hr
        have hξm := TransitiveModel.trans aleph1In_mem hξ
        refine ⟨ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨_, hke⟩, remapEntryAt_mem P kinds n k he⟩,
          k, mem_dom.mpr ⟨_, hke⟩, ZFSet.pair r ξ, he, remapEntryAt P kinds n k (ZFSet.pair r ξ),
          remapEntryAt_mem P kinds n k he, hke, ?_, rfl⟩
        by_cases h0 : apply kinds k = zfNat 0
        · exact .inl ⟨h0, by simp [remapEntryAt, h0]⟩
        · exact .inr ⟨h0, r, hrm, ξ, hξm, rfl, by simp [remapEntryAt, h0]⟩
      · rintro ⟨-, k, -, e, -, e', -, hke, hbr, rfl⟩
        refine ⟨k, e, hke, ?_⟩
        rcases hbr with ⟨h0, he'⟩ | ⟨h0, -, -, -, -, -, he'⟩ <;> simp [remapEntryAt, h0, he']
    rw [hEq]
    exact sep_mem_of_definable (by zfdef [def_app, app_mem, hde])
      (prod_mem (dom_mem hu.mem) (entries_mem true))
  refine ⟨hrem_m, ?_, isFunction_remapCondAt P kinds n hu.fn,
    by rw [dom_remapCondAt P kinds n hu.fn]; exact hu.bound,
    by rw [guide_remapCondAt P kinds n hu]; exact hu.pattern⟩
  intro z hz
  obtain ⟨k, e, hke, rfl⟩ := (mem_remapCondAt hu.fn).mp hz
  obtain ⟨hk, he⟩ := ZFSet.pair_mem_prod.mp (hu.sub hke)
  exact ZFSet.pair_mem_prod.mpr ⟨hk, remapEntryAt_mem P kinds n k he⟩

/-- `remapCondAt` is definable on `C.pool δ` inside `M.carrier` when `kinds ∈ M.carrier`. -/
theorem def_remapCondAt_on_pool {M : CTM.{u}} (P : TagPartition M) {C : Plan M.carrier true}
    {δ kinds : ZFSet.{u}} (hδm : δ ∈ M.carrier) (hkm : kinds ∈ M.carrier) (n : ℕ) :
    Definable2 M.carrier fun v u ↦ u ∈ C.pool δ ∧ v = remapCondAt P kinds n u := by
  have _ := C.pool_mem hδm; have _ := hkm
  have _ : zfNat.{u} 0 ∈ M.carrier := TransitiveModel.trans omega_mem (zfNat_mem_omega 0)
  have _ : entries M.carrier true ∈ M.carrier := entries_mem true
  have hde := P.def_remapEntry_on_entries n
  have h : Definable2 M.carrier fun v u ↦
      u ∈ C.pool δ ∧ ∀ z ∈ M.carrier, z ∈ v ↔
        ∃ k ∈ M.carrier, ∃ e ∈ entries M.carrier true, ZFSet.pair k e ∈ u ∧
          ∃ e' ∈ entries M.carrier true,
            ((apply kinds k = zfNat 0 ∧ e' = e) ∨
             (apply kinds k ≠ zfNat 0 ∧
              ∃ r ∈ M.carrier, ∃ ξ ∈ M.carrier, e = ZFSet.pair r ξ ∧ e' = P.remapEntry n e)) ∧
            z = ZFSet.pair k e' := by
    zfdef [def_app, app_mem, hde]
  exact h.of_iff fun ρ hρ ↦ and_congr_right fun hu ↦ by
    have huv := mem_pool.mp hu
    have hvm : remapCondAt P kinds n (ρ 1) ∈ M.carrier :=
      (valid_remapCondAt P hkm n huv hδm).mem
    have hiff : ∀ z ∈ M.carrier,
        (∃ k ∈ M.carrier, ∃ e ∈ entries M.carrier true, ZFSet.pair k e ∈ ρ 1 ∧
          ∃ e' ∈ entries M.carrier true,
            ((apply kinds k = zfNat 0 ∧ e' = e) ∨
             (apply kinds k ≠ zfNat 0 ∧
              ∃ r ∈ M.carrier, ∃ ξ ∈ M.carrier, e = ZFSet.pair r ξ ∧ e' = P.remapEntry n e)) ∧
            z = ZFSet.pair k e') ↔ z ∈ remapCondAt P kinds n (ρ 1) := fun z _ ↦ by
      rw [mem_remapCondAt huv.fn]
      constructor
      · rintro ⟨k, -, e, -, hke, e', -, hbr, hz⟩
        refine ⟨k, e, hke, ?_⟩
        rcases hbr with ⟨h0, he'⟩ | ⟨h0, -, -, -, -, -, he'⟩ <;>
          simpa [remapEntryAt, h0, he'] using hz
      · rintro ⟨k, e, hke, hz⟩
        obtain ⟨hk, he⟩ := ZFSet.pair_mem_prod.mp (huv.sub hke)
        obtain ⟨r, hr, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp he
        have hk_m := TransitiveModel.trans hδm (huv.bound (mem_dom.mpr ⟨_, hke⟩))
        have hrm := TransitiveModel.trans (letters_mem (V := M.carrier)) hr
        have hξm := TransitiveModel.trans aleph1In_mem hξ
        refine ⟨k, hk_m, ZFSet.pair r ξ, he, hke, remapEntryAt P kinds n k (ZFSet.pair r ξ),
          remapEntryAt_mem P kinds n k he, ?_, hz⟩
        by_cases h0 : apply kinds k = zfNat 0
        · exact .inl ⟨h0, by simp [remapEntryAt, h0]⟩
        · exact .inr ⟨h0, r, hrm, ξ, hξm, rfl, by simp [remapEntryAt, h0]⟩
    constructor
    · intro hall; refine ZFSet.ext fun z ↦ ?_
      by_cases hzm : z ∈ M.carrier
      · rw [hall z hzm, hiff z hzm]
      · exact ⟨fun h1 ↦ (hzm (TransitiveModel.trans (hρ 0) h1)).elim,
          fun h1 ↦ (hzm (TransitiveModel.trans hvm h1)).elim⟩
    · intro he z hzm; rw [he, hiff z hzm]

/-! ### 2. Maximal-antichain preservation for Case 1 (`S` tree) -/

/-- Any maximal antichain `𝒜 ∈ V₀` of a tree forcing `regions V₀ Ω π` stays
maximal in `regions V₁ Ω π` in every outer transitive model `V₁ ⊇ V₀`. -/
theorem tree_max_antichain_stays_max
    {V₀ V₁ : Set ZFSet.{u}} [TransitiveModel V₀] [TransitiveModel V₁]
    (hsub : V₀ ⊆ V₁) {Ω π 𝒜 : ZFSet.{u}} (hΩ : Ω ∈ V₀) (hπ : π ∈ V₀)
    (hlev : CaptureGuides.Levels V₀ Ω π)
    (h𝒜max : ∀ C ∈ regions V₀ Ω π, ∃ D ∈ 𝒜,
      ∃ E ∈ regions V₀ Ω π, E ⊆ C ∧ E ⊆ D) :
    ∀ R ∈ regions V₁ Ω π, ∃ D ∈ 𝒜, ∃ E ∈ regions V₁ Ω π, E ⊆ R ∧ E ⊆ D := by
  intro R hR
  obtain ⟨_, _, α, hα, ⟨k, hk, hαk⟩, hfrom⟩ := (mem_regions (hsub hΩ)).mp hR
  have hαm : α ∈ V₀ := TransitiveModel.trans hΩ hα
  have hkm : k ∈ V₀ := TransitiveModel.trans omega_mem hk
  let C := above Ω π α {k}
  have hCm : C ∈ V₀ := above_mem hΩ hπ hαm (singleton_mem hkm)
  have hCsub_n : C ⊆ nodes Ω := fun z hz ↦ by
    obtain ⟨β, hβ, l, hl, rfl⟩ := ZFSet.mem_prod.mp (Filling.pairSep_subset hz)
    exact node_iff.mpr ⟨hβ, hl⟩
  have hCsub_R : C ⊆ R := fun z hz ↦ by
    obtain ⟨β, hβ, l, hl, rfl⟩ := ZFSet.mem_prod.mp (Filling.pairSep_subset hz)
    obtain ⟨-, -, hαβ, hd⟩ := mem_above.mp hz
    rw [ZFSet.mem_singleton] at hd
    exact (hfrom β hβ l hl).mpr ⟨hαβ, hd ▸ hαk⟩
  have hCreg : Region Ω π C := by
    refine ⟨α, hα, ⟨k, hk, mem_above.mpr ⟨hα, hk, fun _ h ↦ h,
      ZFSet.mem_singleton.mpr (hlev.refl α hα k hk)⟩⟩, fun β hβ l hl ↦ ?_⟩
    rw [mem_above, mem_above]
    constructor
    · rintro ⟨-, -, hαβ, hd⟩
      have hdm := hlev.letter hβ hα hαβ hl
      exact ⟨hαβ, hα, hdm, fun _ h ↦ h, by rwa [hlev.refl α hα _ hdm]⟩
    · rintro ⟨hαβ, -, -, -, hd⟩
      have hdm := hlev.letter hβ hα hαβ hl
      rw [hlev.refl α hα _ hdm] at hd
      exact ⟨hβ, hl, hαβ, hd⟩
  obtain ⟨D, hD, E, hE, hEC, hED⟩ := h𝒜max C ((mem_regions hΩ).mpr ⟨hCm, hCsub_n, hCreg⟩)
  obtain ⟨hEm, hEs, hEr⟩ := (mem_regions hΩ).mp hE
  exact ⟨D, hD, E, (mem_regions (hsub hΩ)).mpr ⟨hsub hEm, hEs, hEr⟩, hEC.trans hCsub_R, hED⟩

/-! ### 3. Graph of `(a, u) ↦ (apply e a, remapCondAt P kinds n u)` -/

/-- Graph of the coordinate-wise remapping map between `I₀.poset` and `I₁.poset`. -/
def remapGraph {M : CTM.{u}} {C : Plan M.carrier true} {B₀ B₁ : ForcingPoset M.carrier}
    {δ f₀ f₁ : ZFSet.{u}} (P : TagPartition M) (kinds : ZFSet.{u}) (n : ℕ)
    (I₀ : PairIter C B₀ f₀ δ) (I₁ : PairIter C B₁ f₁ δ) (e : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun x y ↦ ∃ a ∈ B₀.P, ∃ u ∈ C.pool δ,
    x = ZFSet.pair a u ∧ y = ZFSet.pair (apply e a) (remapCondAt P kinds n u))
    I₀.poset.P I₁.poset.P

/-- Evaluation formula for `remapGraph`. -/
theorem apply_remapGraph {M : CTM.{u}} {C : Plan M.carrier true} {B₀ B₁ : ForcingPoset M.carrier}
    {δ f₀ f₁ : ZFSet.{u}} (P : TagPartition M) {kinds : ZFSet.{u}} (hkm : kinds ∈ M.carrier)
    (n : ℕ) (I₀ : PairIter C B₀ f₀ δ) (I₁ : PairIter C B₁ f₁ δ)
    (emb : CompleteEmbedding B₀ B₁)
    {a u : ZFSet.{u}} (ha : a ∈ B₀.P) (hu : u ∈ C.pool δ) :
    apply (remapGraph P kinds n I₀ I₁ emb.fn) (ZFSet.pair a u) =
      ZFSet.pair (apply emb.fn a) (remapCondAt P kinds n u) := by
  have hfun : IsFunction (remapGraph P kinds n I₀ I₁ emb.fn) := by
    refine ⟨fun z hz ↦ ?_, fun x y₁ y₂ h1 h2 ↦ ?_⟩
    · obtain ⟨_, _, _, _, hz, -⟩ := ZFSet.mem_pairSep.mp hz; subst hz; exact ⟨_, _, rfl⟩
    · obtain ⟨a₁, _, u₁, _, hx₁, hy₁⟩ := (Filling.pair_mem_pairSep.mp h1).2.2
      obtain ⟨a₂, _, u₂, _, hx₂, hy₂⟩ := (Filling.pair_mem_pairSep.mp h2).2.2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hx₁.symm.trans hx₂)
      exact hy₁.trans hy₂.symm
  have hrem := mem_pool.mpr (valid_remapCondAt P hkm n (mem_pool.mp hu) I₀.mem)
  exact apply_eq_of_mem hfun (Filling.pair_mem_pairSep.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩,
     ZFSet.pair_mem_prod.mpr ⟨emb.apply_mem_P ha, hrem⟩,
     a, ha, u, hu, rfl, rfl⟩)

/-- `remapGraph` belongs to `M.carrier`. -/
theorem remapGraph_mem {M : CTM.{u}} {C : Plan M.carrier true} {B₀ B₁ : ForcingPoset M.carrier}
    {δ f₀ f₁ : ZFSet.{u}} (P : TagPartition M) {kinds : ZFSet.{u}} (hkm : kinds ∈ M.carrier)
    (n : ℕ) (I₀ : PairIter C B₀ f₀ δ) (I₁ : PairIter C B₁ f₁ δ)
    (emb : CompleteEmbedding B₀ B₁) :
    remapGraph P kinds n I₀ I₁ emb.fn ∈ M.carrier := by
  have _ := B₀.P_mem; have _ := C.pool_mem I₀.mem; have _ := emb.fn_mem; have _ := B₁.P_mem
  have hd := def_remapCondAt_on_pool P (C := C) I₀.mem hkm n
  have hR : Definable2 M.carrier fun x y ↦ ∃ a ∈ B₀.P, ∃ u ∈ C.pool δ,
      x = ZFSet.pair a u ∧ ∃ v ∈ C.pool δ, (u ∈ C.pool δ ∧ v = remapCondAt P kinds n u) ∧
        y = ZFSet.pair (apply emb.fn a) v := by
    zfdef [def_app, app_mem, hd]
  refine pairSep_mem (hR.of_iff fun _ _ ↦
    exists_congr fun a ↦ and_congr_right fun _ ↦
      exists_congr fun u ↦ and_congr_right fun hu ↦ and_congr_right fun _ ↦ ?_)
    I₀.poset.P_mem I₁.poset.P_mem
  have hrem := mem_pool.mpr (valid_remapCondAt P hkm n (mem_pool.mp hu) I₀.mem)
  exact ⟨fun ⟨_, _, ⟨_, hv⟩, hy⟩ ↦ by rw [hv] at hy; exact hy,
    fun hy ↦ ⟨remapCondAt P kinds n u, hrem, ⟨hu, rfl⟩, hy⟩⟩

/-- `remapGraph` is a total function `I₀.poset.P → I₁.poset.P`. -/
theorem remapGraph_func {M : CTM.{u}} {C : Plan M.carrier true} {B₀ B₁ : ForcingPoset M.carrier}
    {δ f₀ f₁ : ZFSet.{u}} (P : TagPartition M) {kinds : ZFSet.{u}} (hkm : kinds ∈ M.carrier)
    (n : ℕ) (I₀ : PairIter C B₀ f₀ δ) (I₁ : PairIter C B₁ f₁ δ)
    (emb : CompleteEmbedding B₀ B₁) :
    ZFSet.IsFunc I₀.poset.P I₁.poset.P (remapGraph P kinds n I₀ I₁ emb.fn) := by
  refine ⟨Filling.pairSep_subset, fun x hx ↦ ?_⟩
  obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hx
  have hrem := mem_pool.mpr (valid_remapCondAt P hkm n (mem_pool.mp hu) I₀.mem)
  refine ⟨ZFSet.pair (apply emb.fn a) (remapCondAt P kinds n u),
    Filling.pair_mem_pairSep.mpr ⟨hx,
      ZFSet.pair_mem_prod.mpr ⟨emb.apply_mem_P ha, hrem⟩,
      a, ha, u, hu, rfl, rfl⟩,
    fun y' hy' ↦ ?_⟩
  obtain ⟨a', _, u', _, hx', hy''⟩ := (Filling.pair_mem_pairSep.mp hy').2.2
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hx'
  exact hy''

/-! ### 4. Universal successor-step predensity of maximal antichains -/

/-- Universal 1-step lifting of maximal-antichain predensity for any successor
coordinate (`tree`, `fan`, or `borel`) along a guide-preserving remapping
map `remapCondAt P kinds n`. -/
theorem predense_max_antichain_succ
    {M : CTM.{u}} {C : Plan M.carrier true} {B₀ B₁ : ForcingPoset M.carrier}
    {j f₀ f₁ kinds : ZFSet.{u}} (P : TagPartition M) (_hkm : kinds ∈ M.carrier) (n : ℕ)
    (K₀ : PairIter C B₀ f₀ (insert j j)) (K₁ : PairIter C B₁ f₁ (insert j j))
    (emb : CompleteEmbedding B₀ B₁)
    (hmono : ∀ x ∈ K₀.poset.P, ∀ y ∈ K₀.poset.P, K₀.poset.Le x y →
      K₁.poset.Le
        (apply (remapGraph P kinds n K₀ K₁ emb.fn) x)
        (apply (remapGraph P kinds n K₀ K₁ emb.fn) y))
    (hincomp : ∀ x ∈ K₀.poset.P, ∀ y ∈ K₀.poset.P, ¬ K₀.poset.Compat x y →
      ¬ K₁.poset.Compat
        (apply (remapGraph P kinds n K₀ K₁ emb.fn) x)
        (apply (remapGraph P kinds n K₀ K₁ emb.fn) y))
    (hred_j : ∀ y ∈ (K₁.stage j (ZFSet.mem_insert j j)).poset.P,
      ∃ x ∈ (K₀.stage j (ZFSet.mem_insert j j)).poset.P,
        ∀ z ∈ (K₀.stage j (ZFSet.mem_insert j j)).poset.P,
          (K₀.stage j (ZFSet.mem_insert j j)).poset.Le z x →
            (K₁.stage j (ZFSet.mem_insert j j)).poset.Compat
              (apply (remapGraph P kinds n (K₀.stage j (ZFSet.mem_insert j j))
                (K₁.stage j (ZFSet.mem_insert j j)) emb.fn) z) y)
    (hfiber_pred : ∀ (𝒜 : ZFSet.{u}), 𝒜 ∈ M.carrier → K₀.poset.IsAntichain 𝒜 →
      (∀ x ∈ K₀.poset.P, ∃ d ∈ 𝒜, K₀.poset.Compat x d) →
      ∀ (b : ZFSet.{u}), b ∈ B₁.P → ∀ (v : ZFSet.{u}), v ∈ C.pool (insert j j) →
      ∃ d ∈ 𝒜, K₁.poset.Compat
        (apply (remapGraph P kinds n K₀ K₁ emb.fn) d) (ZFSet.pair b v)) :
    ∀ 𝒜 ∈ M.carrier, K₀.poset.IsAntichain 𝒜 →
      (∀ x ∈ K₀.poset.P, ∃ d ∈ 𝒜, K₀.poset.Compat x d) →
      ∀ y ∈ K₁.poset.P, ∃ d ∈ 𝒜,
        K₁.poset.Compat (apply (remapGraph P kinds n K₀ K₁ emb.fn) d) y := by
  let _ := hmono; let _ := hincomp; let _ := hred_j
  intro 𝒜 h𝒜m h𝒜ac h𝒜max y hy
  obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp hy
  exact hfiber_pred 𝒜 h𝒜m h𝒜ac h𝒜max b hb v hv

end TopologyByExample.Forcing.CaptureWideModels
