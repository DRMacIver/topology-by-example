/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.Restrict
public import TopologyByExample.Forcing.Laver.Trees
public import TopologyByExample.Forcing.Proper.AlephOne
public import TopologyByExample.Forcing.Proper.AtomicFormulas
public import TopologyByExample.Forcing.Proper.AxiomA
public import TopologyByExample.Forcing.Proper.CheckNames
public import TopologyByExample.Forcing.Proper.Closed
public import TopologyByExample.Forcing.Proper.Decisions
public import TopologyByExample.Forcing.Proper.Definition
public import TopologyByExample.Forcing.Sequence.Append

/-!
# The first successors of the nodes of a Laver tree

Every node above the stem of a Laver tree has infinitely many immediate successors, which are
ordered by their last value. For each `n` we define the set of nodes above the stem, of length at
most `n`, which are reached from the stem by taking at each step one of the first `n` successors.
This set belongs to `M` and increases with `n`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.Forcing

universe u

variable {M : Set ZFSet.{u}} [TransitiveModel M]

section

/-- `IsInitialSuccs T u n f`: `f : n → ω` enumerates in increasing order the last values of the
first `n` immediate successors of `u` in `T`. -/
def IsInitialSuccs (T u n f : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc n ZFSet.omega.{u} f ∧
  (∀ i ∈ n, ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair i k ∈ f → snoc u k ∈ T) ∧
  (∀ i ∈ n, ∀ j ∈ n, i ∈ j → ∀ ki ∈ ZFSet.omega.{u}, ZFSet.pair i ki ∈ f →
    ∀ kj ∈ ZFSet.omega.{u}, ZFSet.pair j kj ∈ f → ki ∈ kj) ∧
  (∀ i ∈ n, ∀ ki ∈ ZFSet.omega.{u}, ZFSet.pair i ki ∈ f →
    ∀ k' ∈ ki, snoc u k' ∈ T → ∃ j ∈ i, ZFSet.pair j k' ∈ f)

/-- `FirstK T u n k`: `k` is among the first `n` immediate successors of `u` in `T`. -/
def FirstK (T u n k : ZFSet.{u}) : Prop :=
  ∃ f ∈ finSeqs ZFSet.omega.{u}, IsInitialSuccs T u n f ∧ ∃ i ∈ n, ZFSet.pair i k ∈ f

/-- `KeepNodes T s n`: nodes `t ∈ T` extending `s` of length `≤ n` whose every branching step
at or above `dom s` picks one of the first `n` immediate successors. -/
def KeepNodes (T s n : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t => s ⊆ t ∧ dom t ∈ insert n n ∧
    ∀ m ∈ dom t, dom s ⊆ m → FirstK T (restrict t m) n (apply t m)) T

theorem IsInitialSuccs.unique {T u n f g : ZFSet.{u}} (hnW : n ∈ ZFSet.omega.{u})
    (hf : IsInitialSuccs T u n f) (hg : IsInitialSuccs T u n g) : f = g := by
  have hAppEq : ∀ j : ℕ, zfNat.{u} j ∈ n → apply f (zfNat.{u} j) = apply g (zfNat.{u} j) := by
    intro j
    induction j using Nat.strong_induction_on with
    | ind j ih =>
      intro hjn
      have hfp := pair_apply_mem (isFunction_of_isFunc hf.1) ((dom_eq_of_isFunc hf.1).symm ▸ hjn)
      have hgp := pair_apply_mem (isFunction_of_isFunc hg.1) ((dom_eq_of_isFunc hg.1).symm ▸ hjn)
      have hfaW := apply_mem_codomain hf.1 hjn
      have hgaW := apply_mem_codomain hg.1 hjn
      have hfaO := isOrdinal_omega.mem hfaW
      have hgaO := isOrdinal_omega.mem hgaW
      rcases hfaO.mem_trichotomous hgaO with hlt | heq | hgt
      · obtain ⟨i, hij, hig⟩ := hg.2.2.2 (zfNat j) hjn _ hgaW hgp _ hlt
          (hf.2.1 (zfNat j) hjn _ hfaW hfp)
        obtain ⟨i', rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive _ (zfNat_mem_omega j) hij)
        have hi'lt : i' < j := zfNat_mem_iff.mp hij
        have hi'n : zfNat.{u} i' ∈ n := (isOrdinal_omega.mem hnW).isTransitive _ hjn hij
        have hEq := ih i' hi'lt hi'n
        have hfi' : apply f (zfNat.{u} i') = apply f (zfNat.{u} j) := by
          rw [hEq]; exact apply_eq_of_mem (isFunction_of_isFunc hg.1) hig
        have hlt' := hf.2.2.1 (zfNat i') hi'n (zfNat j) hjn hij _
          (apply_mem_codomain hf.1 hi'n)
          (pair_apply_mem (isFunction_of_isFunc hf.1) ((dom_eq_of_isFunc hf.1).symm ▸ hi'n))
          _ hfaW hfp
        exact (ZFSet.mem_irrefl _ (hfi' ▸ hlt')).elim
      · exact heq
      · obtain ⟨i, hij, hif⟩ := hf.2.2.2 (zfNat j) hjn _ hfaW hfp _ hgt
          (hg.2.1 (zfNat j) hjn _ hgaW hgp)
        obtain ⟨i', rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive _ (zfNat_mem_omega j) hij)
        have hi'lt : i' < j := zfNat_mem_iff.mp hij
        have hi'n : zfNat.{u} i' ∈ n := (isOrdinal_omega.mem hnW).isTransitive _ hjn hij
        have hEq := ih i' hi'lt hi'n
        have hgi' : apply g (zfNat.{u} i') = apply g (zfNat.{u} j) := by
          rw [← hEq]; exact apply_eq_of_mem (isFunction_of_isFunc hf.1) hif
        have hlt' := hg.2.2.1 (zfNat i') hi'n (zfNat j) hjn hij _
          (apply_mem_codomain hg.1 hi'n)
          (pair_apply_mem (isFunction_of_isFunc hg.1) ((dom_eq_of_isFunc hg.1).symm ▸ hi'n))
          _ hgaW hgp
        exact (ZFSet.mem_irrefl _ (hgi' ▸ hlt')).elim
  ext pr
  constructor
  · intro hpr
    obtain ⟨x, y, rfl⟩ := (isFunction_of_isFunc hf.1).1 pr hpr
    have hxn : x ∈ n := (ZFSet.pair_mem_prod.mp (hf.1.1 hpr)).1
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hnW hxn)
    have hy : y = apply g (zfNat.{u} j) :=
      (apply_eq_of_mem (isFunction_of_isFunc hf.1) hpr).symm.trans (hAppEq j hxn)
    rw [hy]
    exact pair_apply_mem (isFunction_of_isFunc hg.1) ((dom_eq_of_isFunc hg.1).symm ▸ hxn)
  · intro hpr
    obtain ⟨x, y, rfl⟩ := (isFunction_of_isFunc hg.1).1 pr hpr
    have hxn : x ∈ n := (ZFSet.pair_mem_prod.mp (hg.1.1 hpr)).1
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hnW hxn)
    have hy : y = apply f (zfNat.{u} j) :=
      (apply_eq_of_mem (isFunction_of_isFunc hg.1) hpr).symm.trans (hAppEq j hxn).symm
    rw [hy]
    exact pair_apply_mem (isFunction_of_isFunc hf.1) ((dom_eq_of_isFunc hf.1).symm ▸ hxn)

theorem exists_isInitialSuccs {T s u : ZFSet.{u}} (hs : IsLaverStem T s)
    (huT : u ∈ T) (hsu : s ⊆ u) :
    ∀ n : ℕ, ∃ f ∈ finSeqs ZFSet.omega.{u}, IsInitialSuccs T u (zfNat.{u} n) f := by
  intro n
  induction n with
  | zero =>
    refine ⟨∅, empty_mem_finSeqs_omega, ⟨fun _ h => (ZFSet.notMem_empty _ h).elim,
      fun _ h => (ZFSet.notMem_empty _ h).elim⟩,
      fun _ h => (ZFSet.notMem_empty _ h).elim,
      fun _ h => (ZFSet.notMem_empty _ h).elim,
      fun _ h => (ZFSet.notMem_empty _ h).elim⟩
  | succ m ih =>
    obtain ⟨f, hfFin, hf⟩ := ih
    have hdf : dom f = zfNat.{u} m := dom_eq_of_isFunc hf.1
    -- Find the least `k ∈ ω` with `snoc u k ∈ T` and `∀ i < m, f(i) < k`.
    let S : Set ℕ := { k | snoc u (zfNat.{u} k) ∈ T ∧
      ∀ i ∈ zfNat.{u} m, apply f i ∈ zfNat.{u} k }
    have hSNonempty : S.Nonempty := by
      rcases m with _ | m'
      · obtain ⟨k, hkW, _, hsn⟩ := hs.2.2 u huT hsu ∅ ZFSet.omega_zero
        obtain ⟨k', rfl⟩ := mem_omega_iff.mp hkW
        exact ⟨k', hsn, fun _ h => (ZFSet.notMem_empty _ h).elim⟩
      · have hm' : zfNat.{u} m' ∈ zfNat.{u} (m' + 1) := ZFSet.mem_insert _ _
        let bound := apply f (zfNat.{u} m')
        have hbW : bound ∈ ZFSet.omega.{u} := apply_mem_codomain hf.1 hm'
        obtain ⟨k, hkW, hbk, hsn⟩ := hs.2.2 u huT hsu bound hbW
        obtain ⟨k', rfl⟩ := mem_omega_iff.mp hkW
        refine ⟨k', hsn, fun i hi => ?_⟩
        rcases ZFSet.mem_insert_iff.mp hi with rfl | him'
        · exact hbk
        · have hlt := hf.2.2.1 i hi (zfNat m') hm' him' (apply f i) (apply_mem_codomain hf.1 hi)
            (pair_apply_mem (isFunction_of_isFunc hf.1) (hdf.symm ▸ hi))
            bound hbW (pair_apply_mem (isFunction_of_isFunc hf.1) (hdf.symm ▸ hm'))
          exact (isOrdinal_omega.mem hkW).isTransitive _ hbk hlt
    let k₀ : ℕ := WellFounded.min (wellFounded_lt (α := ℕ)) S hSNonempty
    obtain ⟨hk₀T, hk₀Gt⟩ := WellFounded.min_mem (wellFounded_lt (α := ℕ)) S hSNonempty
    have hk₀Min : ∀ k' : ℕ, k' ∈ S → ¬ k' < k₀ :=
      fun k' hk' => WellFounded.not_lt_min (wellFounded_lt (α := ℕ)) S hk'
    have hSnFin := snoc_mem_finSeqs hfFin (zfNat_mem_omega k₀)
    have hSnFunc : ZFSet.IsFunc (zfNat.{u} (m + 1)) ZFSet.omega.{u} (snoc f (zfNat.{u} k₀)) := by
      have hF := finSeqs_isFunc_dom hSnFin
      rwa [dom_snoc hfFin (zfNat_mem_omega k₀), hdf] at hF
    refine ⟨snoc f (zfNat.{u} k₀), hSnFin, hSnFunc, ?_, ?_, ?_⟩
    · intro i hi k hkW hik
      rcases mem_snoc.mp hik with heq | hif
      · obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp heq; exact hk₀T
      · exact hf.2.1 i (ZFSet.pair_mem_prod.mp (hf.1.1 hif)).1 k hkW hif
    · intro i hi j hj hij ki hkiW hiki kj hkjW hjkj
      rcases mem_snoc.mp hjkj with heq | hjf
      · obtain ⟨hjEq, rfl⟩ := ZFSet.pair_inj.mp heq
        rw [hdf] at hjEq
        have him : i ∈ zfNat.{u} m := hjEq ▸ hij
        have hif : ZFSet.pair i ki ∈ f := by
          rcases mem_snoc.mp hiki with heq' | hif
          · exact (ZFSet.mem_irrefl (zfNat m) ((hdf ▸ (ZFSet.pair_inj.mp heq').1) ▸ him)).elim
          · exact hif
        have hkiEq : ki = apply f i := (apply_eq_of_mem (isFunction_of_isFunc hf.1) hif).symm
        exact hkiEq ▸ hk₀Gt i him
      · have hjm : j ∈ zfNat.{u} m := (ZFSet.pair_mem_prod.mp (hf.1.1 hjf)).1
        have him : i ∈ zfNat.{u} m :=
          (isOrdinal_omega.mem (zfNat_mem_omega m)).isTransitive _ hjm hij
        have hif : ZFSet.pair i ki ∈ f := by
          rcases mem_snoc.mp hiki with heq' | hif
          · exact (ZFSet.mem_irrefl (zfNat m) ((hdf ▸ (ZFSet.pair_inj.mp heq').1) ▸ him)).elim
          · exact hif
        exact hf.2.2.1 i him j hjm hij ki hkiW hif kj hkjW hjf
    · intro i hi ki hkiW hiki k' hk'ki hsn'
      rcases mem_snoc.mp hiki with heq | hif
      · obtain ⟨hiEq, rfl⟩ := ZFSet.pair_inj.mp heq
        rw [hdf] at hiEq; subst hiEq
        obtain ⟨k'', rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k₀) hk'ki)
        have hlt : k'' < k₀ := zfNat_mem_iff.mp hk'ki
        have hnotS : ¬ k'' ∈ S := fun h => hk₀Min k'' h hlt
        simp only [S, Set.mem_ofPred_eq, not_and, not_forall] at hnotS
        obtain ⟨j, hjm, hnotlt⟩ := hnotS hsn'
        have hfjW := apply_mem_codomain hf.1 hjm
        have hfjp := pair_apply_mem (isFunction_of_isFunc hf.1) (hdf.symm ▸ hjm)
        rcases (isOrdinal_omega.mem hfjW).mem_trichotomous (isOrdinal_omega.mem
            (zfNat_mem_omega k'')) with h1 | h2 | h3
        · exact (hnotlt h1).elim
        · exact ⟨j, hjm, subset_snoc f (zfNat k₀) (h2 ▸ hfjp)⟩
        · obtain ⟨j', hj'j, hj'f⟩ := hf.2.2.2 j hjm _ hfjW hfjp _ h3 hsn'
          exact ⟨j', (isOrdinal_omega.mem (zfNat_mem_omega m)).isTransitive _ hjm hj'j,
            subset_snoc f (zfNat k₀) hj'f⟩
      · have him : i ∈ zfNat.{u} m := (ZFSet.pair_mem_prod.mp (hf.1.1 hif)).1
        obtain ⟨j, hji, hjf⟩ := hf.2.2.2 i him ki hkiW hif k' hk'ki hsn'
        exact ⟨j, hji, subset_snoc f (zfNat k₀) hjf⟩

theorem IsInitialSuccs.ge_index {T u n f : ZFSet.{u}} (hnW : n ∈ ZFSet.omega.{u})
    (hf : IsInitialSuccs T u n f) :
    ∀ j : ℕ, zfNat.{u} j ∈ n → zfNat.{u} j ⊆ apply f (zfNat.{u} j) := by
  intro j
  induction j with
  | zero => intro _ _ hx; exact (ZFSet.notMem_empty _ hx).elim
  | succ m ih =>
    intro hm1n
    have hmn : zfNat.{u} m ∈ n :=
      (isOrdinal_omega.mem hnW).isTransitive _ hm1n (ZFSet.mem_insert _ _)
    have hSub := ih hmn
    have hfmW := apply_mem_codomain hf.1 hmn
    have hfm1W := apply_mem_codomain hf.1 hm1n
    have hlt := hf.2.2.1 (zfNat m) hmn (zfNat (m + 1)) hm1n (ZFSet.mem_insert _ _)
      (apply f (zfNat m)) hfmW
      (pair_apply_mem (isFunction_of_isFunc hf.1) ((dom_eq_of_isFunc hf.1).symm ▸ hmn))
      (apply f (zfNat (m + 1))) hfm1W
      (pair_apply_mem (isFunction_of_isFunc hf.1) ((dom_eq_of_isFunc hf.1).symm ▸ hm1n))
    intro x hx
    have hO := isOrdinal_omega.mem hfm1W
    rcases ZFSet.mem_insert_iff.mp hx with rfl | hxm
    · -- `zfNat m ⊆ apply f (zfNat m) ∈ apply f (zfNat (m+1))`, so `zfNat m ∈ apply f (zfNat (m+1))`
      have hOm := isOrdinal_omega.mem (zfNat_mem_omega m)
      have hOfm := isOrdinal_omega.mem hfmW
      rcases hOm.mem_trichotomous hOfm with h1 | h2 | h3
      · exact hO.isTransitive _ hlt h1
      · exact h2 ▸ hlt
      · exact (ZFSet.mem_irrefl _ (hSub h3)).elim
    · exact hO.isTransitive _ hlt (hSub hxm)

theorem IsInitialSuccs.restrict_le {T u n m f : ZFSet.{u}}
    (hmW : m ∈ ZFSet.omega.{u}) (hm : m ⊆ n) (hf : IsInitialSuccs T u n f) :
    IsInitialSuccs T u m (restrict f m) := by
  refine ⟨⟨fun pr hpr => ?_, fun x hx => ?_⟩, ?_, ?_, ?_⟩
  · obtain ⟨hprf, a, ham, b, rfl⟩ := mem_restrict.mp hpr
    exact ZFSet.pair_mem_prod.mpr ⟨ham, (ZFSet.pair_mem_prod.mp (hf.1.1 hprf)).2⟩
  · obtain ⟨y, hxy, huniq⟩ := hf.1.2 x (hm hx)
    exact ⟨y, pair_mem_restrict.mpr ⟨hxy, hx⟩, fun y' hy' => huniq y' (pair_mem_restrict.mp hy').1⟩
  · intro i hi k hkW hik
    exact hf.2.1 i (hm hi) k hkW (pair_mem_restrict.mp hik).1
  · intro i hi j hj hij ki hkiW hiki kj hkjW hjkj
    exact hf.2.2.1 i (hm hi) j (hm hj) hij ki hkiW (pair_mem_restrict.mp hiki).1
      kj hkjW (pair_mem_restrict.mp hjkj).1
  · intro i hi ki hkiW hiki k' hk'ki hsn
    obtain ⟨j, hji, hjf⟩ := hf.2.2.2 i (hm hi) ki hkiW (pair_mem_restrict.mp hiki).1 k' hk'ki hsn
    have hjm : j ∈ m := (isOrdinal_omega.mem hmW).isTransitive _ hi hji
    exact ⟨j, hji, pair_mem_restrict.mpr ⟨hjf, hjm⟩⟩

theorem FirstK.snoc_mem {T u n k : ZFSet.{u}} (h : FirstK T u n k) : snoc u k ∈ T := by
  obtain ⟨f, _, hf, i, hi, hik⟩ := h
  exact hf.2.1 i hi k (ZFSet.pair_mem_prod.mp (hf.1.1 hik)).2 hik

theorem FirstK.mem_omega {T u n k : ZFSet.{u}} (h : FirstK T u n k) : k ∈ ZFSet.omega.{u} := by
  obtain ⟨f, _, hf, _, _, hik⟩ := h
  exact (ZFSet.pair_mem_prod.mp (hf.1.1 hik)).2

theorem FirstK.mono {T s u m n k : ZFSet.{u}} (hs : IsLaverStem T s)
    (huT : u ∈ T) (hsu : s ⊆ u) (hmW : m ∈ ZFSet.omega.{u}) (hnW : n ∈ ZFSet.omega.{u})
    (hmn : m ⊆ n) (h : FirstK T u m k) : FirstK T u n k := by
  obtain ⟨f, _, hf, i, him, hik⟩ := h
  obtain ⟨N, rfl⟩ := mem_omega_iff.mp hnW
  obtain ⟨g, hgFin, hg⟩ := exists_isInitialSuccs hs huT hsu N
  have hRes := hg.restrict_le hmW hmn
  have hfEq : f = restrict g m := hf.unique hmW hRes
  exact ⟨g, hgFin, hg, i, hmn him, (pair_mem_restrict.mp (hfEq ▸ hik)).1⟩

theorem FirstK.of_lt {T s u n k : ZFSet.{u}} (hs : IsLaverStem T s)
    (huT : u ∈ T) (hsu : s ⊆ u) (hnW : n ∈ ZFSet.omega.{u})
    (hkn : k ∈ n) (hsn : snoc u k ∈ T) : FirstK T u n k := by
  obtain ⟨N, rfl⟩ := mem_omega_iff.mp hnW
  rcases N with _ | m
  · exact (ZFSet.notMem_empty k hkn).elim
  · obtain ⟨f, hfFin, hf⟩ := exists_isInitialSuccs hs huT hsu (m + 1)
    have hmn : zfNat.{u} m ∈ zfNat.{u} (m + 1) := ZFSet.mem_insert _ _
    have hfmW := apply_mem_codomain hf.1 hmn
    have hfmp := pair_apply_mem (isFunction_of_isFunc hf.1) ((dom_eq_of_isFunc hf.1).symm ▸ hmn)
    have hGe : zfNat.{u} m ⊆ apply f (zfNat.{u} m) := hf.ge_index (zfNat_mem_omega (m + 1)) m hmn
    have hkW : k ∈ ZFSet.omega.{u} := isOrdinal_omega.isTransitive _ (zfNat_mem_omega (m + 1)) hkn
    have hOk := isOrdinal_omega.mem hkW
    have hOfm := isOrdinal_omega.mem hfmW
    have hkle : k ∈ apply f (zfNat.{u} m) ∨ k = apply f (zfNat.{u} m) := by
      rcases ZFSet.mem_insert_iff.mp hkn with rfl | hkm
      · rcases hOk.mem_trichotomous hOfm with h1 | h2 | h3
        · exact Or.inl h1
        · exact Or.inr h2
        · exact (ZFSet.mem_irrefl _ (hGe h3)).elim
      · exact Or.inl (hGe hkm)
    rcases hkle with hlt | heq
    · obtain ⟨j, hjm, hjk⟩ := hf.2.2.2 (zfNat m) hmn _ hfmW hfmp k hlt hsn
      exact ⟨f, hfFin, hf, j, ZFSet.mem_insert_of_mem _ hjm, hjk⟩
    · exact ⟨f, hfFin, hf, zfNat m, hmn, heq ▸ hfmp⟩

theorem FirstK.bounded {T s u n : ZFSet.{u}} (hs : IsLaverStem T s)
    (huT : u ∈ T) (hsu : s ⊆ u) (hnW : n ∈ ZFSet.omega.{u}) :
    ∃ B ∈ ZFSet.omega.{u}, ∀ k, FirstK T u n k → k ∈ B := by
  obtain ⟨N, rfl⟩ := mem_omega_iff.mp hnW
  rcases N with _ | m
  · refine ⟨∅, ZFSet.omega_zero, fun k hk => ?_⟩
    obtain ⟨_, _, _, i, hi, _⟩ := hk
    exact (ZFSet.notMem_empty i hi).elim
  · obtain ⟨f, _, hf⟩ := exists_isInitialSuccs hs huT hsu (m + 1)
    have hmn : zfNat.{u} m ∈ zfNat.{u} (m + 1) := ZFSet.mem_insert _ _
    have hfmW := apply_mem_codomain hf.1 hmn
    have hfmp := pair_apply_mem (isFunction_of_isFunc hf.1) ((dom_eq_of_isFunc hf.1).symm ▸ hmn)
    refine ⟨insert (apply f (zfNat.{u} m)) (apply f (zfNat.{u} m)), ZFSet.omega_succ hfmW,
      fun k hk => ?_⟩
    obtain ⟨g, _, hg, i, hi, hik⟩ := hk
    have hgf : g = f := hg.unique (zfNat_mem_omega (m + 1)) hf
    subst g
    have hkW := (ZFSet.pair_mem_prod.mp (hf.1.1 hik)).2
    rcases ZFSet.mem_insert_iff.mp hi with rfl | him
    · have hkEq : k = apply f (zfNat.{u} m) :=
        (apply_eq_of_mem (isFunction_of_isFunc hf.1) hik).symm
      exact hkEq ▸ ZFSet.mem_insert _ _
    · exact ZFSet.mem_insert_of_mem _
        (hf.2.2.1 i hi (zfNat m) hmn him k hkW hik _ hfmW hfmp)

theorem FirstK.iff_of_subset {T' T s u n : ZFSet.{u}}
    (hTT : T' ⊆ T) (hs : IsLaverStem T s) (huT : u ∈ T) (hsu : s ⊆ u)
    (hnW : n ∈ ZFSet.omega.{u}) (hKeep : ∀ k, FirstK T u n k → snoc u k ∈ T') :
    ∀ k, FirstK T' u n k ↔ FirstK T u n k := by
  obtain ⟨N, rfl⟩ := mem_omega_iff.mp hnW
  obtain ⟨f, hfFin, hf⟩ := exists_isInitialSuccs hs huT hsu N
  have hf' : IsInitialSuccs T' u (zfNat.{u} N) f :=
    ⟨hf.1, fun i hi k _ hik => hKeep k ⟨f, hfFin, hf, i, hi, hik⟩,
     hf.2.2.1, fun i hi ki hkiW hiki k' hk' hsn' => hf.2.2.2 i hi ki hkiW hiki k' hk' (hTT hsn')⟩
  intro k
  constructor
  · rintro ⟨g, _, hg, i, hi, hik⟩
    have hgf : g = f := hg.unique (zfNat_mem_omega N) hf'
    exact ⟨f, hfFin, hf, i, hi, hgf ▸ hik⟩
  · rintro ⟨g, _, hg, i, hi, hik⟩
    have hgf : g = f := hg.unique (zfNat_mem_omega N) hf
    exact ⟨f, hfFin, hf', i, hi, hgf ▸ hik⟩

theorem KeepNodes.subset (T s n : ZFSet.{u}) : KeepNodes T s n ⊆ T := ZFSet.sep_subset

omit [TransitiveModel M] in
theorem KeepNodes.prefix_mem {T s n u t : ZFSet.{u}} (hT : IsLaverTree M T)
    (hnW : n ∈ ZFSet.omega.{u}) (ht : t ∈ KeepNodes T s n)
    (huFin : u ∈ finSeqs ZFSet.omega.{u}) (hsu : s ⊆ u) (hut : u ⊆ t) :
    u ∈ KeepNodes T s n := by
  obtain ⟨htT, _, hdomt, hStep⟩ := ZFSet.mem_sep.mp ht
  have huT : u ∈ T := hT.prefix_mem htT huFin hut
  have hdu : dom u ⊆ dom t := finSeqs_subset_dom_of_subset hut
  have hduIn : dom u ∈ insert n n := by
    have hOu := isOrdinal_omega.mem (finSeqs_dom_mem_omega huFin)
    have hOt := isOrdinal_omega.mem (finSeqs_dom_mem_omega (hT.2.1 htT))
    rcases hOu.mem_trichotomous hOt with hlt | heq | hgt
    · exact (isOrdinal_omega.mem (ZFSet.omega_succ hnW)).isTransitive _ hdomt hlt
    · exact heq ▸ hdomt
    · exact (ZFSet.mem_irrefl _ (hdu hgt)).elim
  refine ZFSet.mem_sep.mpr ⟨huT, hsu, hduIn, fun m hm hsm => ?_⟩
  have hmt : m ∈ dom t := hdu hm
  have hResEq : restrict u m = restrict t m := by
    ext pr; rw [mem_restrict, mem_restrict]
    constructor
    · rintro ⟨hpru, a, ham, b, rfl⟩; exact ⟨hut hpru, a, ham, b, rfl⟩
    · rintro ⟨hprt, a, ham, b, rfl⟩
      have haU := (isOrdinal_omega.mem (finSeqs_dom_mem_omega huFin)).isTransitive _ hm ham
      have hpr := finSeqs_restrict_subset huFin (hT.2.1 htT) hut ▸
        pair_mem_restrict.mpr ⟨hprt, haU⟩
      exact ⟨hpr, a, ham, b, rfl⟩
  have hAppEq : apply u m = apply t m :=
    (apply_eq_of_mem (finSeqs_isFunction (hT.2.1 htT))
      (hut (pair_apply_mem (finSeqs_isFunction huFin) hm))).symm
  rw [hResEq, hAppEq]
  exact hStep m hmt hsm

omit [TransitiveModel M] in
theorem KeepNodes.snoc_mem {T s n t k : ZFSet.{u}} (hT : IsLaverTree M T)
    (hnW : n ∈ ZFSet.omega.{u}) (ht : t ∈ KeepNodes T s n)
    (hdom : dom t ∈ n) (hk : FirstK T t n k) : snoc t k ∈ KeepNodes T s n := by
  obtain ⟨htT, hst, _, hStep⟩ := ZFSet.mem_sep.mp ht
  have htFin := hT.2.1 htT
  have hkW := hk.mem_omega
  have hSnFin := snoc_mem_finSeqs htFin hkW
  have hDomSn : dom (snoc t k) = insert (dom t) (dom t) := dom_snoc htFin hkW
  have hDomIn : dom (snoc t k) ∈ insert n n := by
    rw [hDomSn]
    obtain ⟨m, hm⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega htFin)
    obtain ⟨N, rfl⟩ := mem_omega_iff.mp hnW
    rw [hm] at hdom ⊢
    have hlt : m < N := zfNat_mem_iff.mp hdom
    exact zfNat_mem_iff.mpr (Nat.succ_lt_succ hlt)
  refine ZFSet.mem_sep.mpr ⟨hk.snoc_mem, fun _ h => subset_snoc t k (hst h), hDomIn,
    fun m hm hsm => ?_⟩
  rw [hDomSn] at hm
  rcases ZFSet.mem_insert_iff.mp hm with rfl | hmt
  · rw [restrict_snoc_dom htFin hkW, apply_snoc_dom htFin hkW]
    exact hk
  · have hResEq : restrict (snoc t k) m = restrict t m := by
      ext pr; rw [mem_restrict, mem_restrict]
      constructor
      · rintro ⟨hprs, a, ham, b, rfl⟩
        rcases mem_snoc.mp hprs with heq | hprt
        · have haEq : a = dom t := (ZFSet.pair_inj.mp heq).1
          have hmt' := (isOrdinal_omega.mem (finSeqs_dom_mem_omega htFin)).isTransitive _ hmt
            (haEq ▸ ham)
          exact (ZFSet.mem_irrefl (dom t) hmt').elim
        · exact ⟨hprt, a, ham, b, rfl⟩
      · rintro ⟨hprt, a, ham, b, rfl⟩; exact ⟨subset_snoc t k hprt, a, ham, b, rfl⟩
    have hAppEq : apply (snoc t k) m = apply t m :=
      apply_eq_of_mem (finSeqs_isFunction hSnFin)
        (subset_snoc t k (pair_apply_mem (finSeqs_isFunction htFin) hmt))
    rw [hResEq, hAppEq]
    exact hStep m hmt hsm

omit [TransitiveModel M] in
theorem KeepNodes.eq_of_le {T' T s n : ZFSet.{u}} (hT' : IsLaverTree M T') (hT : IsLaverTree M T)
    (hTT : T' ⊆ T) (hs : IsLaverStem T s) (hnW : n ∈ ZFSet.omega.{u})
    (hKeep : KeepNodes T s n ⊆ T') : KeepNodes T' s n = KeepNodes T s n := by
  have hByLen : ∀ d : ℕ, ∀ t ∈ finSeqs ZFSet.omega.{u}, dom t = zfNat.{u} d →
      (t ∈ KeepNodes T' s n ↔ t ∈ KeepNodes T s n) := by
    intro d
    induction d with
    | zero =>
      intro t htFin hd0
      have hd0' : dom t = ∅ := hd0
      have htEmpty : t = ∅ := by
        ext pr; constructor
        · intro hpr
          obtain ⟨a, b, rfl⟩ := (finSeqs_isFunction htFin).1 pr hpr
          exact (ZFSet.notMem_empty a (hd0' ▸ mem_dom.mpr ⟨b, hpr⟩)).elim
        · intro h; exact (ZFSet.notMem_empty _ h).elim
      subst htEmpty
      constructor
      · intro h
        obtain ⟨htT', hst, hdom, _⟩ := ZFSet.mem_sep.mp h
        exact ZFSet.mem_sep.mpr ⟨hTT htT', hst, hdom,
          fun m hm => (ZFSet.notMem_empty m (hd0' ▸ hm)).elim⟩
      · intro h
        obtain ⟨_, hst, hdom, _⟩ := ZFSet.mem_sep.mp h
        exact ZFSet.mem_sep.mpr ⟨hKeep h, hst, hdom,
          fun m hm => (ZFSet.notMem_empty m (hd0' ▸ hm)).elim⟩
    | succ m ih =>
      intro t htFin hdm1
      have hmIn : zfNat.{u} m ∈ dom t := hdm1 ▸ ZFSet.mem_insert _ _
      let u := restrict t (zfNat.{u} m)
      have hmsub : zfNat.{u} m ⊆ dom t := fun x hx =>
        (isOrdinal_omega.mem (finSeqs_dom_mem_omega htFin)).isTransitive _ hmIn hx
      have huFin : u ∈ finSeqs ZFSet.omega.{u} :=
        restrict_mem_finSeqs htFin hmsub (zfNat_mem_omega m)
      have hdu : dom u = zfNat.{u} m := dom_restrict_of_subset hmsub
      have htSnoc : t = snoc u (apply t (zfNat.{u} m)) := by
        have h1 := restrict_succ_eq_snoc htFin hmIn
        have h2 : restrict t (insert (zfNat.{u} m) (zfNat.{u} m)) = t := by
          have : insert (zfNat.{u} m) (zfNat.{u} m) = dom t := hdm1.symm
          rw [this, finSeqs_restrict_self htFin]
        exact h2.symm.trans h1
      have hKiff : u ∈ KeepNodes T' s n ↔ u ∈ KeepNodes T s n := ih u huFin hdu
      constructor
      · intro htK'
        obtain ⟨htT', hst, hdomt, hStep'⟩ := ZFSet.mem_sep.mp htK'
        have htT : t ∈ T := hTT htT'
        by_cases hsm : dom s ⊆ zfNat.{u} m
        · have hsu : s ⊆ u := by
            intro pr hpr
            obtain ⟨a, b, rfl⟩ := (finSeqs_isFunction (hT.2.1 hs.1)).1 pr hpr
            exact pair_mem_restrict.mpr ⟨hst hpr, hsm (mem_dom.mpr ⟨b, hpr⟩)⟩
          have huK' : u ∈ KeepNodes T' s n :=
            KeepNodes.prefix_mem hT' hnW htK' huFin hsu ZFSet.sep_subset
          have huK : u ∈ KeepNodes T s n := hKiff.mp huK'
          have hduIn : dom u ∈ n := by
            rw [hdu]; rw [hdm1] at hdomt
            obtain ⟨N, rfl⟩ := mem_omega_iff.mp hnW
            exact zfNat_mem_iff.mpr (Nat.lt_of_succ_lt_succ (zfNat_mem_iff.mp hdomt))
          have hFKeq : ∀ k, FirstK T' u n k ↔ FirstK T u n k :=
            FirstK.iff_of_subset hTT hs (KeepNodes.subset T s n huK) hsu hnW
              (fun k hk => hKeep (KeepNodes.snoc_mem hT hnW huK hduIn hk))
          have hAppFK : FirstK T u n (apply t (zfNat.{u} m)) :=
            (hFKeq _).mp (hStep' (zfNat m) hmIn hsm)
          exact htSnoc ▸ KeepNodes.snoc_mem hT hnW huK hduIn hAppFK
        · -- `dom s ⊈ m`, so since `dom s ⊆ m + 1`, we have `dom s = m + 1 = dom t`, so `s = t`!
          have hOs := isOrdinal_omega.mem (finSeqs_dom_mem_omega (hT.2.1 hs.1))
          have hOm := isOrdinal_omega.mem (zfNat_mem_omega m)
          have hdsSub : dom s ⊆ dom t := finSeqs_subset_dom_of_subset hst
          have hdsEq : dom s = dom t := by
            rcases hOs.subset_total hOm with hle | hge
            · exact (hsm hle).elim
            · have hmInS : zfNat.{u} m ∈ dom s := by
                rcases hOm.mem_trichotomous hOs with h1 | h2 | h3
                · exact h1
                · exact (hsm (h2 ▸ fun _ h => h)).elim
                · exact (ZFSet.mem_irrefl _ (hge h3)).elim
              ext x; constructor
              · exact fun hx => hdsSub hx
              · intro hxt; rw [hdm1] at hxt
                rcases ZFSet.mem_insert_iff.mp hxt with rfl | hxm
                · exact hmInS
                · exact hOs.isTransitive _ hmInS hxm
          have hts : t = s := (finSeqs_eq_of_subset_dom_eq (hT.2.1 hs.1) htFin hst hdsEq).symm
          exact ZFSet.mem_sep.mpr ⟨htT, hst, hdomt, fun j hj hjs => by
            rw [← hts] at hjs
            exact (ZFSet.mem_irrefl j (hjs hj)).elim⟩
      · intro htK
        obtain ⟨htT, hst, hdomt, hStep⟩ := ZFSet.mem_sep.mp htK
        have htT' : t ∈ T' := hKeep htK
        by_cases hsm : dom s ⊆ zfNat.{u} m
        · have hsu : s ⊆ u := by
            intro pr hpr
            obtain ⟨a, b, rfl⟩ := (finSeqs_isFunction (hT.2.1 hs.1)).1 pr hpr
            exact pair_mem_restrict.mpr ⟨hst hpr, hsm (mem_dom.mpr ⟨b, hpr⟩)⟩
          have huK : u ∈ KeepNodes T s n :=
            KeepNodes.prefix_mem hT hnW htK huFin hsu ZFSet.sep_subset
          have huK' : u ∈ KeepNodes T' s n := hKiff.mpr huK
          have hduIn : dom u ∈ n := by
            rw [hdu]; rw [hdm1] at hdomt
            obtain ⟨N, rfl⟩ := mem_omega_iff.mp hnW
            exact zfNat_mem_iff.mpr (Nat.lt_of_succ_lt_succ (zfNat_mem_iff.mp hdomt))
          have hFKeq : ∀ k, FirstK T' u n k ↔ FirstK T u n k :=
            FirstK.iff_of_subset hTT hs (KeepNodes.subset T s n huK) hsu hnW
              (fun k hk => hKeep (KeepNodes.snoc_mem hT hnW huK hduIn hk))
          have hAppFK' : FirstK T' u n (apply t (zfNat.{u} m)) :=
            (hFKeq _).mpr (hStep (zfNat m) hmIn hsm)
          exact htSnoc ▸ KeepNodes.snoc_mem hT' hnW huK' hduIn hAppFK'
        · have hOs := isOrdinal_omega.mem (finSeqs_dom_mem_omega (hT.2.1 hs.1))
          have hOm := isOrdinal_omega.mem (zfNat_mem_omega m)
          have hdsSub : dom s ⊆ dom t := finSeqs_subset_dom_of_subset hst
          have hdsEq : dom s = dom t := by
            rcases hOs.subset_total hOm with hle | hge
            · exact (hsm hle).elim
            · have hmInS : zfNat.{u} m ∈ dom s := by
                rcases hOm.mem_trichotomous hOs with h1 | h2 | h3
                · exact h1
                · exact (hsm (h2 ▸ fun _ h => h)).elim
                · exact (ZFSet.mem_irrefl _ (hge h3)).elim
              ext x; constructor
              · exact fun hx => hdsSub hx
              · intro hxt; rw [hdm1] at hxt
                rcases ZFSet.mem_insert_iff.mp hxt with rfl | hxm
                · exact hmInS
                · exact hOs.isTransitive _ hmInS hxm
          have hts : t = s := (finSeqs_eq_of_subset_dom_eq (hT.2.1 hs.1) htFin hst hdsEq).symm
          exact ZFSet.mem_sep.mpr ⟨htT', hst, hdomt, fun j hj hjs => by
            rw [← hts] at hjs
            exact (ZFSet.mem_irrefl j (hjs hj)).elim⟩
  ext t; constructor
  · intro h
    have htFin := hT'.2.1 (KeepNodes.subset T' s n h)
    obtain ⟨d, hd⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega htFin)
    exact (hByLen d t htFin hd).mp h
  · intro h
    have htFin := hT.2.1 (KeepNodes.subset T s n h)
    obtain ⟨d, hd⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega htFin)
    exact (hByLen d t htFin hd).mpr h

omit [TransitiveModel M] in
theorem KeepNodes.mono {T s m n : ZFSet.{u}} (hT : IsLaverTree M T) (hs : IsLaverStem T s)
    (hmW : m ∈ ZFSet.omega.{u}) (hnW : n ∈ ZFSet.omega.{u}) (hmn : m ⊆ n) :
    KeepNodes T s m ⊆ KeepNodes T s n := by
  intro t ht
  obtain ⟨htT, hst, hdom, hStep⟩ := ZFSet.mem_sep.mp ht
  have hdom' : dom t ∈ insert n n := by
    rcases ZFSet.mem_insert_iff.mp hdom with hEq | hlt
    · rw [hEq]
      rcases (isOrdinal_omega.mem hmW).mem_trichotomous (isOrdinal_omega.mem hnW) with h1 | h2 | h3
      · exact ZFSet.mem_insert_of_mem _ h1
      · exact h2 ▸ ZFSet.mem_insert _ _
      · exact (ZFSet.mem_irrefl _ (hmn h3)).elim
    · exact ZFSet.mem_insert_of_mem _ (hmn hlt)
  refine ZFSet.mem_sep.mpr ⟨htT, hst, hdom', fun j hj hsj => ?_⟩
  have hResT : restrict t j ∈ T := hT.2.2.1 t htT j hj
  have hsRes : s ⊆ restrict t j := fun pr hpr => by
    obtain ⟨a, b, rfl⟩ := (finSeqs_isFunction (hT.2.1 hs.1)).1 pr hpr
    exact pair_mem_restrict.mpr ⟨hst hpr, hsj (mem_dom.mpr ⟨b, hpr⟩)⟩
  exact FirstK.mono hs hResT hsRes hmW hnW hmn (hStep j hj hsj)

/-- `PureDelta0` predicate for `IsInitialSuccs (ρ tIdx) (ρ uIdx) (ρ nIdx) (ρ fIdx)`
given `ρ uIdx ∈ finSeqs ω` and `ρ wIdx = ω`. -/
private theorem pureDelta0_isInitialSuccs (wIdx tIdx uIdx nIdx fIdx : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.IsFunc (ρ nIdx) (ρ wIdx) (ρ fIdx) ∧
      (∀ i ∈ ρ nIdx, ∀ k ∈ ρ wIdx, ZFSet.pair i k ∈ ρ fIdx →
        ∃ v ∈ ρ tIdx, ∃ d ∈ ρ wIdx, (∀ a ∈ d, a ∈ dom (ρ uIdx)) ∧ (∀ a ∈ dom (ρ uIdx), a ∈ d) ∧
          (∀ x ∈ v, x = ZFSet.pair d k ∨ x ∈ ρ uIdx) ∧ ZFSet.pair d k ∈ v ∧ ρ uIdx ⊆ v) ∧
      (∀ i ∈ ρ nIdx, ∀ j ∈ ρ nIdx, i ∈ j → ∀ ki ∈ ρ wIdx, ZFSet.pair i ki ∈ ρ fIdx →
        ∀ kj ∈ ρ wIdx, ZFSet.pair j kj ∈ ρ fIdx → ki ∈ kj) ∧
      (∀ i ∈ ρ nIdx, ∀ ki ∈ ρ wIdx, ZFSet.pair i ki ∈ ρ fIdx →
        ∀ k' ∈ ki, (∃ v ∈ ρ tIdx, ∃ d ∈ ρ wIdx, (∀ a ∈ d, a ∈ dom (ρ uIdx)) ∧
            (∀ a ∈ dom (ρ uIdx), a ∈ d) ∧
            (∀ x ∈ v, x = ZFSet.pair d k' ∨ x ∈ ρ uIdx) ∧ ZFSet.pair d k' ∈ v ∧ ρ uIdx ⊆ v) →
          ∃ j ∈ i, ZFSet.pair j k' ∈ ρ fIdx)) :=
  (PureDelta0.isFunc nIdx wIdx fIdx).and
    ((PureDelta0.ball nIdx (PureDelta0.ball (wIdx + 1) ((PureDelta0.pair_mem 1 0 (fIdx + 2)).imp
        (PureDelta0.bex (tIdx + 2) (pureDelta0_isSnoc (wIdx + 3) (uIdx + 3) 1 0))))).and
      ((PureDelta0.ball nIdx (PureDelta0.ball (nIdx + 1) ((PureDelta0.mem 1 0).imp
          (PureDelta0.ball (wIdx + 2) ((PureDelta0.pair_mem 2 0 (fIdx + 3)).imp
            (PureDelta0.ball (wIdx + 3) ((PureDelta0.pair_mem 2 0 (fIdx + 4)).imp
              (PureDelta0.mem 1 0)))))))).and
        (PureDelta0.ball nIdx (PureDelta0.ball (wIdx + 1) ((PureDelta0.pair_mem 1 0 (fIdx + 2)).imp
          (PureDelta0.ball 0 (((PureDelta0.bex (tIdx + 3)
              (pureDelta0_isSnoc (wIdx + 4) (uIdx + 4) 1 0))).imp
            (PureDelta0.bex 2 (PureDelta0.pair_mem 0 1 (fIdx + 4))))))))))

private theorem isInitialSuccs_iff_pureDelta0 {T u n f : ZFSet.{u}}
    (huFin : u ∈ finSeqs ZFSet.omega.{u}) :
    (ZFSet.IsFunc n ZFSet.omega.{u} f ∧
      (∀ i ∈ n, ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair i k ∈ f →
        ∃ v ∈ T, ∃ d ∈ ZFSet.omega.{u}, (∀ a ∈ d, a ∈ dom u) ∧ (∀ a ∈ dom u, a ∈ d) ∧
          (∀ x ∈ v, x = ZFSet.pair d k ∨ x ∈ u) ∧ ZFSet.pair d k ∈ v ∧ u ⊆ v) ∧
      (∀ i ∈ n, ∀ j ∈ n, i ∈ j → ∀ ki ∈ ZFSet.omega.{u}, ZFSet.pair i ki ∈ f →
        ∀ kj ∈ ZFSet.omega.{u}, ZFSet.pair j kj ∈ f → ki ∈ kj) ∧
      (∀ i ∈ n, ∀ ki ∈ ZFSet.omega.{u}, ZFSet.pair i ki ∈ f →
        ∀ k' ∈ ki, (∃ v ∈ T, ∃ d ∈ ZFSet.omega.{u}, (∀ a ∈ d, a ∈ dom u) ∧
            (∀ a ∈ dom u, a ∈ d) ∧
            (∀ x ∈ v, x = ZFSet.pair d k' ∨ x ∈ u) ∧ ZFSet.pair d k' ∈ v ∧ u ⊆ v) →
          ∃ j ∈ i, ZFSet.pair j k' ∈ f)) ↔
    IsInitialSuccs T u n f := by
  unfold IsInitialSuccs
  have hSn : ∀ k, (∃ v ∈ T, ∃ d ∈ ZFSet.omega.{u}, (∀ a ∈ d, a ∈ dom u) ∧
      (∀ a ∈ dom u, a ∈ d) ∧ (∀ x ∈ v, x = ZFSet.pair d k ∨ x ∈ u) ∧
      ZFSet.pair d k ∈ v ∧ u ⊆ v) ↔ snoc u k ∈ T := fun k =>
    ⟨fun ⟨v, hvT, h⟩ => (isSnoc_iff_pureDelta0 huFin).mp h ▸ hvT,
     fun hsnT => ⟨snoc u k, hsnT, (isSnoc_iff_pureDelta0 huFin).mpr rfl⟩⟩
  simp_rw [hSn]

/-- `PureDelta0` predicate for `FirstK (ρ tIdx) (ρ uIdx) (ρ nIdx) (ρ kIdx)`
given `ρ uIdx ∈ finSeqs ω`, `ρ fsIdx = finSeqs ω`, `ρ wIdx = ω`. -/
private theorem pureDelta0_firstK (fsIdx wIdx tIdx uIdx nIdx kIdx : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ f ∈ ρ fsIdx,
        (ZFSet.IsFunc (ρ nIdx) (ρ wIdx) f ∧
          (∀ i ∈ ρ nIdx, ∀ k ∈ ρ wIdx, ZFSet.pair i k ∈ f →
            ∃ v ∈ ρ tIdx, ∃ d ∈ ρ wIdx, (∀ a ∈ d, a ∈ dom (ρ uIdx)) ∧
              (∀ a ∈ dom (ρ uIdx), a ∈ d) ∧
              (∀ x ∈ v, x = ZFSet.pair d k ∨ x ∈ ρ uIdx) ∧ ZFSet.pair d k ∈ v ∧ ρ uIdx ⊆ v) ∧
          (∀ i ∈ ρ nIdx, ∀ j ∈ ρ nIdx, i ∈ j → ∀ ki ∈ ρ wIdx, ZFSet.pair i ki ∈ f →
            ∀ kj ∈ ρ wIdx, ZFSet.pair j kj ∈ f → ki ∈ kj) ∧
          (∀ i ∈ ρ nIdx, ∀ ki ∈ ρ wIdx, ZFSet.pair i ki ∈ f →
            ∀ k' ∈ ki, (∃ v ∈ ρ tIdx, ∃ d ∈ ρ wIdx, (∀ a ∈ d, a ∈ dom (ρ uIdx)) ∧
                (∀ a ∈ dom (ρ uIdx), a ∈ d) ∧
                (∀ x ∈ v, x = ZFSet.pair d k' ∨ x ∈ ρ uIdx) ∧
                ZFSet.pair d k' ∈ v ∧ ρ uIdx ⊆ v) →
              ∃ j ∈ i, ZFSet.pair j k' ∈ f)) ∧
        ∃ i ∈ ρ nIdx, ZFSet.pair i (ρ kIdx) ∈ f) :=
  PureDelta0.bex fsIdx
    ((pureDelta0_isInitialSuccs (wIdx + 1) (tIdx + 1) (uIdx + 1) (nIdx + 1) 0).and
      (PureDelta0.bex (nIdx + 1) (PureDelta0.pair_mem 0 (kIdx + 2) 1)))

/-- `PureDelta0` predicate for `ρ xIdx ∈ KeepNodes (ρ tIdx) (ρ sIdx) (ρ nIdx)`
given `ρ tIdx ⊆ finSeqs ω`, `ρ fsIdx = finSeqs ω`, `ρ wIdx = ω`. -/
theorem pureDelta0_mem_keepNodes (fsIdx wIdx tIdx sIdx nIdx xIdx : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ xIdx ∈ ρ tIdx ∧ ρ sIdx ⊆ ρ xIdx ∧
      (∃ d ∈ ρ wIdx, (d ∈ ρ nIdx ∨ d = ρ nIdx) ∧
        (∀ a ∈ d, a ∈ dom (ρ xIdx)) ∧ (∀ a ∈ dom (ρ xIdx), a ∈ d)) ∧
      ∀ m ∈ dom (ρ xIdx), (∀ a ∈ dom (ρ sIdx), a ∈ m) →
        ∃ u ∈ ρ tIdx, u = restrict (ρ xIdx) m ∧
          ∃ k ∈ ρ wIdx, ZFSet.pair m k ∈ ρ xIdx ∧
            ∃ f ∈ ρ fsIdx,
              (ZFSet.IsFunc (ρ nIdx) (ρ wIdx) f ∧
                (∀ i ∈ ρ nIdx, ∀ k' ∈ ρ wIdx, ZFSet.pair i k' ∈ f →
                  ∃ v ∈ ρ tIdx, ∃ d ∈ ρ wIdx, (∀ a ∈ d, a ∈ dom u) ∧ (∀ a ∈ dom u, a ∈ d) ∧
                    (∀ x ∈ v, x = ZFSet.pair d k' ∨ x ∈ u) ∧ ZFSet.pair d k' ∈ v ∧ u ⊆ v) ∧
                (∀ i ∈ ρ nIdx, ∀ j ∈ ρ nIdx, i ∈ j → ∀ ki ∈ ρ wIdx, ZFSet.pair i ki ∈ f →
                  ∀ kj ∈ ρ wIdx, ZFSet.pair j kj ∈ f → ki ∈ kj) ∧
                (∀ i ∈ ρ nIdx, ∀ ki ∈ ρ wIdx, ZFSet.pair i ki ∈ f →
                  ∀ k' ∈ ki, (∃ v ∈ ρ tIdx, ∃ d ∈ ρ wIdx, (∀ a ∈ d, a ∈ dom u) ∧
                      (∀ a ∈ dom u, a ∈ d) ∧
                      (∀ x ∈ v, x = ZFSet.pair d k' ∨ x ∈ u) ∧ ZFSet.pair d k' ∈ v ∧ u ⊆ v) →
                    ∃ j ∈ i, ZFSet.pair j k' ∈ f)) ∧
              ∃ i ∈ ρ nIdx, ZFSet.pair i k ∈ f) :=
  (PureDelta0.mem xIdx tIdx).and
    ((PureDelta0.subset sIdx xIdx).and
      ((PureDelta0.bex wIdx (((PureDelta0.mem 0 (nIdx + 1)).or (PureDelta0.eq 0 (nIdx + 1))).and
          ((PureDelta0.ball 0 (PureDelta0.mem_dom 0 (xIdx + 2))).and
            (PureDelta0.ball_dom (xIdx + 1) (PureDelta0.mem 0 1))))).and
        (PureDelta0.ball_dom xIdx ((PureDelta0.ball_dom (sIdx + 1) (PureDelta0.mem 0 1)).imp
          (PureDelta0.bex (tIdx + 1) ((pureDelta0_isRestrict 0 (xIdx + 2) 1).and
            (PureDelta0.bex (wIdx + 2) ((PureDelta0.pair_mem 2 0 (xIdx + 3)).and
              (pureDelta0_firstK (fsIdx + 3) (wIdx + 3) (tIdx + 3) 1 (nIdx + 3) 0)))))))))

omit [TransitiveModel M] in
theorem mem_keepNodes_iff_pureDelta0 {T s n t : ZFSet.{u}} (hT : IsLaverTree M T) :
    (t ∈ T ∧ s ⊆ t ∧
      (∃ d ∈ ZFSet.omega.{u}, (d ∈ n ∨ d = n) ∧
        (∀ a ∈ d, a ∈ dom t) ∧ (∀ a ∈ dom t, a ∈ d)) ∧
      ∀ m ∈ dom t, (∀ a ∈ dom s, a ∈ m) →
        ∃ u ∈ T, u = restrict t m ∧
          ∃ k ∈ ZFSet.omega.{u}, ZFSet.pair m k ∈ t ∧
            ∃ f ∈ finSeqs ZFSet.omega.{u},
              (ZFSet.IsFunc n ZFSet.omega.{u} f ∧
                (∀ i ∈ n, ∀ k' ∈ ZFSet.omega.{u}, ZFSet.pair i k' ∈ f →
                  ∃ v ∈ T, ∃ d ∈ ZFSet.omega.{u}, (∀ a ∈ d, a ∈ dom u) ∧ (∀ a ∈ dom u, a ∈ d) ∧
                    (∀ x ∈ v, x = ZFSet.pair d k' ∨ x ∈ u) ∧ ZFSet.pair d k' ∈ v ∧ u ⊆ v) ∧
                (∀ i ∈ n, ∀ j ∈ n, i ∈ j → ∀ ki ∈ ZFSet.omega.{u}, ZFSet.pair i ki ∈ f →
                  ∀ kj ∈ ZFSet.omega.{u}, ZFSet.pair j kj ∈ f → ki ∈ kj) ∧
                (∀ i ∈ n, ∀ ki ∈ ZFSet.omega.{u}, ZFSet.pair i ki ∈ f →
                  ∀ k' ∈ ki, (∃ v ∈ T, ∃ d ∈ ZFSet.omega.{u}, (∀ a ∈ d, a ∈ dom u) ∧
                      (∀ a ∈ dom u, a ∈ d) ∧
                      (∀ x ∈ v, x = ZFSet.pair d k' ∨ x ∈ u) ∧ ZFSet.pair d k' ∈ v ∧ u ⊆ v) →
                    ∃ j ∈ i, ZFSet.pair j k' ∈ f)) ∧
              ∃ i ∈ n, ZFSet.pair i k ∈ f) ↔
    t ∈ KeepNodes T s n := by
  unfold KeepNodes
  rw [ZFSet.mem_sep]
  refine and_congr_right fun htT => and_congr_right fun _ => ?_
  have htFin := hT.2.1 htT
  have hDomIff : (∃ d ∈ ZFSet.omega.{u}, (d ∈ n ∨ d = n) ∧
      (∀ a ∈ d, a ∈ dom t) ∧ (∀ a ∈ dom t, a ∈ d)) ↔ dom t ∈ insert n n := by
    rw [ZFSet.mem_insert_iff]
    constructor
    · rintro ⟨d, _, hd, h1, h2⟩
      have heq : d = dom t := ZFSet.ext fun a => ⟨h1 a, h2 a⟩
      exact heq ▸ hd.symm
    · intro h
      exact ⟨dom t, finSeqs_dom_mem_omega htFin, h.symm, fun _ hx => hx, fun _ hx => hx⟩
  refine and_congr hDomIff (forall_congr' fun m => imp_congr_right fun hm =>
    imp_congr_right fun _ => ?_)
  constructor
  · rintro ⟨u, huT, rfl, k, _, hmk, f, hfFin, hfRaw, hi⟩
    have hkEq : k = apply t m := (apply_eq_of_mem (finSeqs_isFunction htFin) hmk).symm
    rw [← hkEq]
    exact ⟨f, hfFin, (isInitialSuccs_iff_pureDelta0 (hT.2.1 huT)).mp hfRaw, hi⟩
  · rintro ⟨f, hfFin, hf, hi⟩
    have hResT : restrict t m ∈ T := hT.2.2.1 t htT m hm
    exact ⟨restrict t m, hResT, rfl, apply t m, finSeqs_apply_mem_omega htFin hm,
      pair_apply_mem (finSeqs_isFunction htFin) hm, f, hfFin,
      (isInitialSuccs_iff_pureDelta0 (hT.2.1 hResT)).mpr hf, hi⟩

theorem KeepNodes.mem_M {T s n : ZFSet.{u}} (hT : IsLaverTree M T)
    (hsM : s ∈ M) (hnM : n ∈ M) : KeepNodes T s n ∈ M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hFS : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem hW
  have hD1 := (pureDelta0_mem_keepNodes 1 2 3 4 5 0).toDefinable1 (M := M)
    [finSeqs ZFSet.omega.{u}, ZFSet.omega.{u}, T, s, n] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl
      · exact hFS
      · exact hW
      · exact hT.1
      · exact hsM
      · exact hnM)
  have hEq : KeepNodes T s n = ZFSet.sep (fun t => t ∈ KeepNodes T s n) T := by
    ext t; rw [ZFSet.mem_sep]
    exact ⟨fun h => ⟨KeepNodes.subset T s n h, h⟩, fun h => h.2⟩
  rw [hEq]
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    exact mem_keepNodes_iff_pureDelta0 hT) hT.1

end

end TopologyByExample.Forcing
