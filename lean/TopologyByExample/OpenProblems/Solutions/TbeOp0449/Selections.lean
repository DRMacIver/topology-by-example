/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0449.Base
public import Mathlib.Data.Finsupp.Basic

/-!
# Continuous selections of the supports of rows

On each fixed support-size stratum, disjoint open neighborhoods of the entries keep
separating them locally. Second countability reduces these neighborhoods to a countable
family. A neighborhood selects continuously on the full set where it singles out an entry.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0449

open TopologicalSpace

variable {P X Y : Type} [TopologicalSpace P] [TopologicalSpace X] [TopologicalSpace Y]

/-- A nonzero evaluation of a test function supported in an open set witnesses that the
row meets that set. Complete regularity supplies a test isolating any prescribed entry. -/
private theorem hits_open [T35Space X]
    (T : CpSpace X → CpSpace Y) (a : Y → X →₀ ℝ)
    (ha : ∀ (f : CpSpace X) (y : Y), (T f).val y = ∑ x ∈ (a y).support, a y x * f.val x)
    (g : P → Y) (hg : Continuous g) (U : Set X) (hu : IsOpen U) :
    IsOpen {p | ∃ x ∈ (a (g p)).support, x ∈ U} := by
  classical
  refine isOpen_iff_forall_mem_open.mpr ?_
  rintro p ⟨x, hx, hxu⟩
  let K : Set X := Uᶜ ∪ ↑((a (g p)).support.erase x)
  have hk : IsClosed K := hu.isClosed_compl.union (Finset.finite_toSet _).isClosed
  obtain ⟨u, huc, hu0, hu1⟩ := CompletelyRegularSpace.completely_regular x K hk (by simp [K, hxu])
  let f : CpSpace X := ⟨fun y => 1 - (u y : ℝ), continuous_const.sub huc.subtypeVal⟩
  have hf (y : X) (hy : y ∈ K) : f.val y = 0 := by
    have e : u y = 1 := hu1 hy
    simp [f, e]
  refine ⟨{q | (T f).val (g q) ≠ 0}, ?_, isOpen_ne_fun ((T f).property.comp hg)
    continuous_const, ?_⟩
  · intro q hq
    by_contra h
    apply hq
    rw [ha]
    exact Finset.sum_eq_zero fun y hy =>
      mul_eq_zero_of_right _ (hf y (.inl (fun h' => h ⟨y, hy, h'⟩)))
  · change (T f).val (g p) ≠ 0
    rw [ha, Finset.sum_eq_single_of_mem x hx]
    · simpa [f, hu0] using Finsupp.mem_support_iff.mp hx
    · intro y hy hyx
      exact mul_eq_zero_of_right _ (hf y (.inr (Finset.mem_erase.mpr ⟨hyx, hy⟩)))

omit [TopologicalSpace X] in
/-- When as many points as disjoint neighborhoods meet them all, there is one per set. -/
private theorem isolate (A B : Finset X) (U : X → Set X)
    (hu : (↑A : Set X).PairwiseDisjoint U) (he : A.card = B.card)
    (hh : ∀ i ∈ A, ∃ x ∈ B, x ∈ U i) (x : X) (hx : x ∈ B) :
    ∃ i ∈ A, x ∈ U i ∧ ∀ y ∈ B, y ∈ U i → y = x := by
  have aux (i : A) : ∃ y : B, y.val ∈ U i := by
    obtain ⟨y, hy, hy'⟩ := hh i i.property
    exact ⟨⟨y, hy⟩, hy'⟩
  choose z hz using aux
  have huniq (i j : A) (h : (z j).val ∈ U i) : i = j :=
    Subtype.ext (hu.elim i.property j.property fun hd =>
      Set.disjoint_left.mp hd h (hz j))
  have hinj : Injective z := fun i j e => huniq i j (e ▸ hz i)
  have hsurj := ((Fintype.bijective_iff_injective_and_card z).mpr
    ⟨hinj, by simpa only [Fintype.card_coe] using he⟩).2
  obtain ⟨i, hi⟩ := hsurj ⟨x, hx⟩
  refine ⟨i, i.property, ?_, ?_⟩
  · simpa only [hi] using hz i
  · intro y hy hy'
    obtain ⟨j, hj⟩ := hsurj ⟨y, hy⟩
    have hij := huniq i j (by simpa only [hj] using hy')
    subst j
    exact congrArg Subtype.val (hj.symm.trans hi)


/-- Choose countably many open sets that isolate all entries of a finite-valued map with
open hit sets. The countable subcover on each stratum only uses centers on that stratum. -/
private theorem separators [SecondCountableTopology P] [T2Space X]
    (F : P → Finset X) (ho : ∀ U : Set X, IsOpen U → IsOpen {p | ∃ x ∈ F p, x ∈ U}) :
    ∃ U : ℕ → Set X, (∀ n, IsOpen (U n)) ∧ ∀ p x, x ∈ F p →
      ∃ n, x ∈ U n ∧ ∀ y ∈ F p, y ∈ U n → y = x := by
  classical
  choose U hu hd using fun p => (F p).finite_toSet.t2_separation
  let V (p : P) : Set P := ⋂ i ∈ F p, {q | ∃ x ∈ F q, x ∈ U p i}
  have hv (p : P) : IsOpen (V p) :=
    isOpen_biInter_finset fun i _ => ho _ (hu p i).2
  let S (n : ℕ) := {p | (F p).card = n}
  have cov (n : ℕ) : S n ⊆ ⋃ p : S n, V p.val := by
    intro p hp
    exact mem_iUnion.mpr ⟨⟨p, hp⟩, mem_iInter₂.mpr fun i hi => ⟨i, hi, (hu p i).1⟩⟩
  choose C hc hcov using fun n =>
    (HereditarilyLindelofSpace.isLindelof (S n)).elim_countable_subcover
      (fun p : S n => V p.val) (fun p => hv p) (cov n)
  let A : Set (Set X) := ⋃ n, ⋃ p ∈ C n, U p.val '' (↑(F p.val) : Set X)
  have ha : A.Countable :=
    countable_iUnion fun n => (hc n).biUnion fun p _ =>
      ((F p.val).finite_toSet.image (U p.val)).countable
  obtain ⟨W, hw⟩ := (ha.insert ∅).exists_eq_range ⟨∅, mem_insert _ _⟩
  refine ⟨W, ?_, ?_⟩
  · intro n
    have h : W n ∈ insert ∅ A := hw.symm ▸ mem_range_self n
    rcases mem_insert_iff.mp h with h | h
    · rw [h]
      exact isOpen_empty
    · obtain ⟨k, hk⟩ := mem_iUnion.mp h
      obtain ⟨p, _, i, _, hi⟩ := mem_iUnion₂.mp hk
      rw [← hi]
      exact (hu p.val i).2
  · intro q x hx
    obtain ⟨p, hp, hq⟩ := mem_iUnion₂.mp (hcov (F q).card (show q ∈ S (F q).card from rfl))
    obtain ⟨i, hi, hxi⟩ := isolate (F p.val) (F q) (U p.val) (hd p.val)
      p.property (mem_iInter₂.mp hq) x hx
    have hA : U p.val i ∈ A := mem_iUnion.mpr
      ⟨(F q).card, mem_iUnion₂.mpr ⟨p, hp, i, hi, rfl⟩⟩
    have hW : U p.val i ∈ range W := hw ▸ mem_insert_of_mem ∅ hA
    obtain ⟨n, hn⟩ := hW
    exact ⟨n, hn.symm ▸ hxi⟩


/-- Along a continuous family parametrized by a second countable space, countably many
continuous partial functions enumerate all the points supporting the rows. -/
theorem selections [SecondCountableTopology P] [T35Space X]
    (T : CpSpace X → CpSpace Y) (a : Y → X →₀ ℝ)
    (ha : ∀ (f : CpSpace X) (y : Y), (T f).val y = ∑ x ∈ (a y).support, a y x * f.val x)
    (g : P → Y) (hg : Continuous g) :
    ∃ (s : ℕ → Set P) (f : ∀ n, s n → X), (∀ n, Continuous (f n)) ∧
      ∀ p x, x ∈ (a (g p)).support → ∃ (n : ℕ) (v : s n), v.val = p ∧ f n v = x := by
  classical
  let F (p : P) := (a (g p)).support
  have ho := hits_open T a ha g hg
  obtain ⟨U, hu, hc⟩ := separators F ho
  let s (n : ℕ) := {p | ∃! x, x ∈ F p ∧ x ∈ U n}
  have hs (n : ℕ) (p : s n) : ∃! x, x ∈ F p.val ∧ x ∈ U n := p.property
  choose f hf using fun n p => (hs n p).exists
  refine ⟨s, f, ?_, ?_⟩
  · intro n
    refine continuous_def.mpr fun V hv => ?_
    have e : f n ⁻¹' V = Subtype.val ⁻¹' {p | ∃ x ∈ F p, x ∈ U n ∩ V} := by
      ext p
      constructor
      · exact fun h => ⟨f n p, (hf n p).1, (hf n p).2, h⟩
      · rintro ⟨x, hx, hxu, hxv⟩
        change f n p ∈ V
        exact ((hs n p).unique ⟨hx, hxu⟩ (hf n p)) ▸ hxv
    rw [e]
    exact (ho _ ((hu n).inter hv)).preimage continuous_subtypeVal
  · intro p x hx
    obtain ⟨n, hx', he⟩ := hc p x hx
    let v : s n := ⟨p, x, ⟨hx, hx'⟩, fun y hy => he y hy.1 hy.2⟩
    exact ⟨n, v, rfl, he _ (hf n v).1 (hf n v).2⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0449
