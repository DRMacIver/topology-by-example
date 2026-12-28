/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CohenBranchTrace

/-!
# Lifting simultaneous finite tests

We order failures by the latest node tested in either tree. If that
node is outside the subtree, the earlier tests in the opposite tree
can be imposed by packets. Accumulation in the remaining projection
then survives the last split.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CohenProducts

open Topology

variable {X N T ι : Type}

/-- The common language of raw observations in the two trees. -/
structure Tree (X N T : Type) where
  /-- Strict ancestors. -/
  cone : N → Set N
  /-- Nodes needed to distinguish two branches. -/
  mark : X → X → Set N
  /-- Actual next choices along a branch. -/
  raw : X → N × T → Prop
  /-- Ordering of splits in the two trees. -/
  time : Bool × N ↪ Time
  /-- Earlier observations on the same path use ancestors. -/
  line : ∀ b x q r, raw x q → raw x r → time (b, q.1) < time (b, r.1) → q.1 ∈ cone r.1
  /-- A node has countably many ancestors. -/
  short : ∀ t, (cone t).Countable
  /-- Countably many distinguishing nodes suffice. -/
  few : ∀ x y, (mark x y).Countable

/-- The topological and splitting properties of one coloured factor. -/
structure Factor (B : Tree X N T) (d : Plan N T) (b : Bool) (f : N → Ink) where
  /-- The induced topology on the branch set. -/
  top : TopologicalSpace X
  /-- Actual tests, defined also off the path. -/
  test : X → N × T → Prop
  /-- A raw observation implies the corresponding test. -/
  along : ∀ x q, B.raw x q → test x q
  /-- Tests are open. -/
  op : ∀ q, @IsOpen X top {x | test x q}
  /-- Finite tests along a path form a neighbourhood base. -/
  base : ∀ x U, @IsOpen X top U → x ∈ U →
    ∃ F, Holds B.raw x F ∧ ∀ y, Holds test y F → y ∈ U
  /-- An omitted split provides an alternative continuation. -/
  change : ∀ x (K : Set N), K.Countable → ∃ y q r, B.raw y q ∧ B.raw x r ∧
    q.1 ∉ K ∧ (∀ z, test z q → ¬ test z r) ∧
    ∀ u, B.raw y u → B.time (b, u.1) < B.time (b, q.1) → B.raw x u
  /-- Visible observations suffice apart from finite exceptions. -/
  adequate : Adequate d f B.raw test B.mark
  /-- Accumulation in a selected projection survives a split. -/
  split : ∀ Y K, Marked B.mark Y K → ∀ t ∉ K,
    Bright (f t) (outputs (d.dir f t) B.raw Y K) →
    ∀ z, (∀ F, Holds B.raw z F → (∀ q ∈ F, B.time (b, q.1) < B.time (b, t)) →
      {y ∈ Y | Holds test y F}.Infinite) →
    ∀ F, Holds B.raw z F → (∀ q ∈ F, B.time (b, q.1) ≤ B.time (b, t)) →
      (∃ q ∈ F, q.1 = t) → {y ∈ Y | Holds test y F}.Infinite

variable {B : Tree X N T} {d : Plan N T} {f : Bool → N → Ink}

/-- A selection with the projected directions already split. -/
structure Selection (B : Tree X N T) (d : Plan N T) (f : Bool → N → Ink)
    (x : Bool → ι → X) (C : Set ι) (K : Set N) : Prop where
  /-- The selection is countable. -/
  small : C.Countable
  /-- The subtree is countable. -/
  narrow : K.Countable
  /-- Closed under ancestors. -/
  down : ∀ t ∈ K, B.cone t ⊆ K
  /-- The subtree distinguishes selected branches. -/
  marked : ∀ b, Marked B.mark (x b '' C) K
  /-- Splits after imposing sufficient observations on the opposite side. -/
  bright : ∀ b t, t ∉ K → ∀ F, (∀ q ∈ F, B.time (!b, q.1) < B.time (b, t)) →
    Bright (f b t) (outputs (d.dir (f b) t) B.raw
      (x b '' {i ∈ C | keeps d (f !b) B.raw K F (x (!b) i)}) K)

variable {x : Bool → ι → X} {C : Set ι} {K : Set N}
    (V : ∀ b, Factor B d b (f b))

/-- The finite tests on both coordinates are passed infinitely often. -/
def Hits (x : Bool → ι → X) (C : Set ι) (F : Bool → Finset (N × T)) : Prop :=
  {i ∈ C | ∀ b, Holds (V b).test (x b i) (F b)}.Infinite

private theorem flip {P : Bool → Prop} (b : Bool) (h : P b) (h' : P (!b)) : ∀ u, P u := by
  cases b <;> intro u <;> cases u <;> assumption

private theorem lift_step (hx : ∀ b, Injective (x b)) (h : Selection B d f x C K)
    (z : Bool → X) (F : Bool → Finset (N × T)) (hv : ∀ u, Holds B.raw (z u) (F u))
    (b : Bool) (t : N) (ht : t ∉ K) (hm : ∃ q ∈ F b, q.1 = t)
    (hb : ∀ q ∈ F b, B.time (b, q.1) ≤ B.time (b, t))
    (ho : ∀ q ∈ F (!b), B.time (!b, q.1) < B.time (b, t))
    (ih : ∀ G : Bool → Finset (N × T), (∀ u, Holds B.raw (z u) (G u)) →
      (∀ u q, q ∈ G u → B.time (u, q.1) < B.time (b, t)) → G (!b) = F (!b) → Hits V x C G) :
    Hits V x C F := by
  let J := {i ∈ C | keeps d (f !b) B.raw K (F !b) (x (!b) i)}
  let Y := x b '' J
  have hy : Marked B.mark Y K :=
    fun _ hi _ hj ↦ h.marked b _ (image_mono (sep_subset _ _) hi)
      _ (image_mono (sep_subset _ _) hj)
  have hpre (G : Finset (N × T)) (hg : Holds B.raw (z b) G)
      (hl : ∀ q ∈ G, B.time (b, q.1) < B.time (b, t)) :
      {y ∈ Y | Holds (V b).test y G}.Infinite := by
    let H := update F b G
    have h₁ : H b = G := update_self _ _ _
    have h₂ : H (!b) = F (!b) := update_of_ne (by cases b <;> decide) _ _
    have hi := ih H (flip b (by rwa [h₁]) (by rw [h₂]; exact hv _))
      (flip b (by rw [h₁]; exact hl) (by rw [h₂]; exact ho)) h₂
    have hloss := (V (!b)).adequate.loss (hx (!b)) (h.marked (!b)) (F !b)
    apply ((hi.sdiff hloss).image (hx b).injOn).mono
    rintro _ ⟨i, ⟨⟨hi, hi'⟩, hn⟩, rfl⟩
    exact ⟨⟨i, ⟨hi, by_contra fun hk ↦ hn ⟨hi, h₂ ▸ hi' (!b), hk⟩⟩, rfl⟩, h₁ ▸ hi' b⟩
  have hi := (V b).split Y K hy t ht (h.bright b t ht _ ho) (z b) hpre (F b) (hv b) hb hm
  apply Infinite.of_image (x b)
  apply hi.mono
  rintro _ ⟨⟨i, ⟨hi, hk⟩, rfl⟩, htest⟩
  exact ⟨i, ⟨hi, flip b htest ((V (!b)).adequate.passes hk)⟩, rfl⟩

/-- Lift any collection of requests closed under replacing the tests on
one side by earlier ones. The base cases use a visible side. -/
theorem lift_hits (hx : ∀ b, Injective (x b)) (h : Selection B d f x C K)
    (z : Bool → X) (active : Bool → Prop)
    (base : ∀ F, (∀ u, Holds B.raw (z u) (F u)) → (∀ u, F u ≠ ∅ → active u) →
      (∀ u, active u → Visible K (F u)) ∨
      (∀ u, active u) ∧ (∃ u, Visible K (F u)) → Hits V x C F)
    (F : Bool → Finset (N × T)) (hv : ∀ u, Holds B.raw (z u) (F u))
    (ha : ∀ u, F u ≠ ∅ → active u) : Hits V x C F := by
  classical
  by_contra hn
  let bad (G : Bool → Finset (N × T)) := (∀ u, Holds B.raw (z u) (G u)) ∧
    (∀ u, G u ≠ ∅ → active u) ∧ ¬ Hits V x C G
  let Top (G : Bool → Finset (N × T)) (a : Time) :=
    (∃ b, ∃ q ∈ G b, B.time (b, q.1) = a) ∧ (∀ b q, q ∈ G b → B.time (b, q.1) ≤ a)
  have hidden (G) (hg : bad G) (u : Bool) (hu : active u) : ¬ Visible K (G u) := by
    intro hV
    apply hg.2.2 (base G hg.1 hg.2.1 ?_)
    by_cases hb : active (!u)
    · exact Or.inr ⟨flip u hu hb, u, hV⟩
    exact Or.inl (flip u (fun _ ↦ hV) fun h ↦ (hb h).elim)
  have top (G) (hg : bad G) : ∃ a, Top G a := by
    let A := Finset.univ.biUnion fun u : Bool ↦ (G u).image fun q ↦ B.time (u, q.1)
    have hA : A.Nonempty := by
      by_contra he
      apply hg.2.2 (base G hg.1 hg.2.1 (Or.inl ?_))
      exact fun u _ q hq ↦ (he ⟨_, Finset.mem_biUnion.mpr
        ⟨u, Finset.mem_univ _, Finset.mem_image_of_mem _ hq⟩⟩).elim
    obtain ⟨b, _, hb⟩ := Finset.mem_biUnion.mp (A.max'_mem hA)
    obtain ⟨q, hq, he⟩ := Finset.mem_image.mp hb
    exact ⟨_, ⟨b, q, hq, he⟩, fun u r hr ↦ Finset.le_max' A _ (Finset.mem_biUnion.mpr
      ⟨u, Finset.mem_univ _, Finset.mem_image_of_mem _ hr⟩)⟩
  let U := {a | ∃ G, bad G ∧ Top G a}
  obtain ⟨a, ha'⟩ := top F ⟨hv, ha, hn⟩
  have hu : U.Nonempty := ⟨a, F, ⟨hv, ha, hn⟩, ha'⟩
  obtain ⟨G, hg, ⟨b, q, hq, he⟩, hmax⟩ := wellFounded_lt.min_mem U hu
  rw [← he] at hmax
  have ht : q.1 ∉ K := by
    intro hk
    apply hidden G hg b (hg.2.1 b (Finset.ne_empty_of_mem hq))
    intro r hr
    rcases (hmax b r hr).lt_or_eq with hl | hl
    · exact h.down _ hk (B.line b _ _ _ (hg.1 b r hr) (hg.1 b q hq) hl)
    exact (show q.1 = r.1 from (Prod.mk.inj (B.time.injective hl)).2.symm) ▸ hk
  apply hg.2.2 (lift_step V hx h z G hg.1 b q.1 ht ⟨q, hq, rfl⟩
    (hmax b) (fun r hr ↦ (hmax (!b) r hr).lt_of_ne fun h' ↦
      (show (!b) ≠ b by cases b <;> decide) (Prod.mk.inj (B.time.injective h')).1) ?_)
  intro H hv' hl heq
  have ha' : ∀ u, H u ≠ ∅ → active u :=
    flip b (fun _ ↦ hg.2.1 b (Finset.ne_empty_of_mem hq))
      (fun hn' ↦ hg.2.1 (!b) (heq ▸ hn'))
  by_contra hf
  have hh : bad H := ⟨hv', ha', hf⟩
  obtain ⟨c, hc⟩ := top H hh
  obtain ⟨u, r, hr, her⟩ := hc.1
  exact wellFounded_lt.not_lt_min U (show c ∈ U from ⟨H, hh, hc⟩)
    (her ▸ he ▸ hl u r hr)

end TopologyByExample.OpenProblems.Resolved.CohenProducts
