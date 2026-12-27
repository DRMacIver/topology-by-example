/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.BetaRows

/-!
# The finite row test and its image

Each test has finite support, hence the resulting sequence depends
continuously on the input in the pointwise topology. Finite sets of
prescribed successes can be realized while respecting any finite input
test which misses those rows. The reserved principal points then
switch off the remaining unwanted successes.

This file was written by Codex (OpenAI's GPT-6 model) under the direction
of Evgenii Pavlov.
-/

open Set Function Filter Topology

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.CpBoolean

/-- Binary sequences with finite support. -/
abbrev Y := {y : ℕ → Bool // {n | y n = true}.Finite}

namespace Tests

variable (d : Tests)

/-- The row succeeds if the principal point is switched on and all
sampled values equal their prescribed bits. -/
def hit (f : D) (n : ℕ) : Prop :=
  f.val (pure n) = true ∧ ∀ i ≤ n, ∀ b : Bool, f.val (d.p (n, i, b)) = b

private theorem finite (f : D) : {n | d.hit f n}.Finite := by
  obtain ⟨N, hN⟩ := eventually_atTop.mp (d.same f)
  refine (finite_Iio N).subset fun n hn ↦ ?_
  by_contra h
  obtain ⟨i, hi, he⟩ := hN n (le_of_not_gt h)
  rw [hn.2 i hi false, hn.2 i hi true] at he
  contradiction

open Classical in
/-- The map records successes. -/
def bits (f : D) : Y := ⟨fun n ↦ decide (d.hit f n), by simpa using d.finite f⟩

theorem bits_iff (f : D) (n : ℕ) : (d.bits f).val n = true ↔ d.hit f n := by
  classical
  exact decide_eq_true_iff

/-- Exactly the points tested by this row. -/
def probes (n : ℕ) : Set B :=
  insert (pure n) (d.p '' ({n} ×ˢ Iic n ×ˢ univ))

theorem probes_finite (n : ℕ) : (d.probes n).Finite :=
  (((finite_singleton n).prod ((finite_Iic n).prod finite_univ)).image d.p).insert _

private theorem memA (n : ℕ) : pure n ∈ d.probes n := mem_insert _ _

private theorem memP (n i : ℕ) (hi : i ≤ n) (b : Bool) : d.p (n, i, b) ∈ d.probes n :=
  .inr ⟨(n, i, b), ⟨rfl, hi, trivial⟩, rfl⟩

theorem agree {n : ℕ} {f g : D} (h : EqOn f.val g.val (d.probes n)) :
    (d.bits f).val n = (d.bits g).val n := by
  rw [Bool.eq_iff_iff, bits_iff, bits_iff]
  have ht (i : ℕ) (hi : i ≤ n) (b : Bool) := h (d.memP n i hi b)
  constructor
  · rintro ⟨ha, hb⟩
    exact ⟨(h (d.memA n)).symm.trans ha, fun i hi b ↦ (ht i hi b).symm.trans (hb i hi b)⟩
  · rintro ⟨ha, hb⟩
    exact ⟨(h (d.memA n)).trans ha, fun i hi b ↦ (ht i hi b).trans (hb i hi b)⟩

private theorem indices (n : ℕ) {x : B} (hx : x ∈ d.probes n) :
    x = pure n ∨ ∃ i b, x = d.p (n, i, b) := by
  rcases hx with h | ⟨⟨m, i, b⟩, hm, rfl⟩
  · exact Or.inl h
  · have h : m = n := hm.1
    exact Or.inr ⟨i, b, by rw [h]⟩

private theorem disj {n m : ℕ} (hne : n ≠ m) : Disjoint (d.probes n) (d.probes m) := by
  apply disjoint_left.mpr
  intro x hx hy
  rcases d.indices n hx with rfl | ⟨i, b, rfl⟩ <;>
    rcases d.indices m hy with h | ⟨j, c, h⟩
  · exact hne (Ultrafilter.pure_injective h)
  · exact d.free _ _ h.symm
  · exact d.free _ _ h
  · exact hne (Prod.mk.inj (d.inj h)).1

theorem cutoff {F : Set B} (hf : F.Finite) :
    ∃ N : ℕ, ∀ n ≥ N, Disjoint (d.probes n) F := by
  obtain ⟨M, hm⟩ := (hf.preimage Ultrafilter.pure_injective.injOn).bddAbove
  obtain ⟨N, hn⟩ := ((hf.preimage d.inj.injOn).image Prod.fst).bddAbove
  refine ⟨max M N + 1, fun n h ↦ disjoint_left.mpr fun x hx hy ↦ ?_⟩
  rcases d.indices n hx with rfl | ⟨i, b, rfl⟩
  · have : n ≤ M := hm hy
    omega
  · have : n ≤ N := hn ⟨(n, i, b), hy, rfl⟩
    omega

private theorem realize {F : Set B} (hf : F.Finite) (f : D) {A : Set ℕ}
    (ha : A.Finite) (hd : ∀ n ∈ A, Disjoint (d.probes n) F) :
    ∃ g : D, EqOn g.val f.val F ∧ ∀ n ∈ A, (d.bits g).val n = true := by
  classical
  let u : B → Bool := Function.extend d.p (fun l ↦ l.2.2) (fun _ ↦ true)
  obtain ⟨g, hg⟩ := interpolate (hf.union (ha.biUnion fun n _ ↦ d.probes_finite n))
    (F.piecewise f.val u)
  refine ⟨g, fun _ hx ↦ (hg (Or.inl hx)).trans (piecewise_eq_of_mem _ _ _ hx), ?_⟩
  intro n hn
  have h (x : B) (hx : x ∈ d.probes n) : g.val x = u x :=
    (hg (Or.inr (mem_biUnion hn hx))).trans
      (piecewise_eq_of_notMem _ _ _ (disjoint_left.mp (hd n hn) hx))
  refine (d.bits_iff g n).mpr ⟨(h _ (d.memA n)).trans ?_, fun i hi b ↦
    (h _ (d.memP n i hi b)).trans (d.inj.extend_apply _ _ _)⟩
  exact Function.extend_apply' _ _ _ (by rintro ⟨i, hi⟩; exact d.free i n hi)

private theorem kill (g : D) {y : Y} (F : Set B)
    (h : ∀ n, pure n ∈ F → (d.bits g).val n = y.val n)
    (h' : ∀ n, y.val n = true → (d.bits g).val n = true) :
    ∃ u : D, EqOn u.val g.val F ∧ d.bits u = y := by
  let A := {n | (d.bits g).val n = true ∧ y.val n ≠ true}
  have ha : A.Finite := (d.bits g).property.subset fun _ hn ↦ hn.1
  obtain ⟨u, h₀, hu⟩ := erase ha g
  refine ⟨u, ?_, Subtype.ext (funext fun n ↦ ?_)⟩
  · intro x hx
    apply hu
    rintro ⟨n, hn, rfl⟩
    exact hn.2 ((h n hx).symm.trans hn.1)
  · by_cases hn : n ∈ A
    · rw [Bool.eq_iff_iff, bits_iff]
      exact iff_of_false (fun k ↦ Bool.false_ne_true ((h₀ n hn).symm.trans k.1)) hn.2
    · have he : EqOn u.val g.val (d.probes n) := by
        intro x hx
        apply hu
        rintro ⟨m, hm, rfl⟩
        exact disjoint_left.mp (d.disj (fun e : n = m ↦ hn (e.symm ▸ hm))) hx (d.memA m)
      rw [d.agree he, Bool.eq_iff_iff]
      exact ⟨fun ht ↦ Classical.byContradiction fun hf ↦ hn ⟨ht, hf⟩, h' n⟩

theorem lift {F : Set B} (hf : F.Finite) (f : D) {N : ℕ}
    (hN : ∀ n ≥ N, Disjoint (d.probes n) F)
    (y : Y) (hy : ∀ n < N, y.val n = (d.bits f).val n) :
    ∃ g : D, EqOn g.val f.val F ∧ d.bits g = y := by
  let H := F ∪ ⋃ m ∈ Iio N, d.probes m
  let A := {n | y.val n = true ∧ N ≤ n}
  have ha : A.Finite := y.property.subset fun _ hn ↦ hn.1
  have hh : H.Finite := hf.union ((finite_Iio N).biUnion fun m _ ↦ d.probes_finite m)
  have hd (n : ℕ) (hn : n ∈ A) : Disjoint (d.probes n) H := by
    rw [disjoint_left]
    rintro x hx (h | h)
    · exact disjoint_left.mp (hN n hn.2) hx h
    · obtain ⟨m, hm, he⟩ := mem_iUnion₂.mp h
      exact disjoint_left.mp (d.disj ((show m < N from hm).trans_le hn.2).ne') hx he
  obtain ⟨g, hg, ht⟩ := d.realize hh f ha hd
  have he (n : ℕ) (hn : n < N) : (d.bits g).val n = y.val n :=
    (d.agree (hg.mono (fun _ hx ↦ Or.inr (mem_iUnion₂.mpr ⟨n, hn, hx⟩)))).trans (hy n hn).symm
  obtain ⟨u, hu, hb⟩ := d.kill g (y := y) F
    (fun n h ↦ he n (lt_of_not_ge (fun hge ↦ disjoint_left.mp (hN n hge) (d.memA n) h)))
    (fun n h ↦ (lt_or_ge n N).elim (fun hn ↦ (he n hn).trans h) (fun hn ↦ ht n ⟨h, hn⟩))
  exact ⟨u, fun _ hx ↦ (hu hx).trans (hg (.inl hx)), hb⟩

end Tests

end TopologyByExample.OpenProblems.Resolved.CpBoolean
