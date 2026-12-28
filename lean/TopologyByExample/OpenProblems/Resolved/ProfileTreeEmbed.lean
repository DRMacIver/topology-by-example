/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfileTreeIdeal
import Mathlib.Tactic

/-!
# Embedding the tree ideal into every positive set

At the leaves use an entire level of the target positive set. Choose
representatives whose labels agree with the input on a set belonging
to the ultrafilter. The left depth of every tree of a given depth is
increased by a constant depending only on that depth, so taking images
and preimages preserves the seed condition.

The recursive embedding adapts the construction of TBE-OP-0738 written
by Codex under the direction of Evgenii Pavlov. This file was written by
Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function

namespace TopologyByExample.OpenProblems.Resolved.ProfileTree

/-- Free ultrafilters on the leaf labels. -/
abbrev Free := {p : Ultrafilter ℕ // (p : Filter ℕ) ≤ cofinite}

/-- The positive sets of trees. -/
abbrev Positive (p : Free) := {A : Set T // ¬ Small p.val A}

variable {p : Free}

private theorem reserve {C : Set ℕ} (h : C ∈ p.val) :
    ∃ u : ℕ → ℕ, Injective u ∧ (∀ i, u i ∈ C) ∧ range u ∉ p.val := by
  have hi : C.Infinite := by
    intro hf
    have hh : Cᶜ ∈ p.val := p.property (mem_cofinite.mpr (by simpa using hf))
    exact Ultrafilter.compl_mem_iff_notMem.mp hh h
  let v (i : ℕ) := (hi.natEmbedding C i).val
  have hv : Injective v := Subtype.val_injective.comp (hi.natEmbedding C).injective
  let u (i : ℕ) := v (2 * i)
  by_cases hu : range u ∈ p.val
  · refine ⟨fun i ↦ v (2 * i + 1), fun i j hij ↦ by have := hv hij; omega,
      fun _ ↦ Subtype.property _, ?_⟩
    intro hh
    obtain ⟨_, ⟨i, rfl⟩, j, hj⟩ := Filter.nonempty_of_mem
      (inter_mem (show range u ∈ (p.val : Filter ℕ) from hu) hh)
    have := hv hj
    omega
  exact ⟨u, fun i j hij ↦ by have := hv hij; omega, fun _ ↦ Subtype.property _, hu⟩

private theorem first {C : Set ℕ} (h : C ∈ p.val) :
    ∃ t : ℕ → ℕ, Injective t ∧ (∀ i, t i ∈ C) ∧
      ∀ᶠ a in (p.val : Filter ℕ), ∀ i, (t i = a ↔ i = a) := by
  classical
  obtain ⟨u, hu, huC, hh⟩ := reserve (p := p) h
  let D := C \ range u
  let t (i : ℕ) := if i ∈ D then i else u i
  have ht : Injective t := by
    intro i j hij
    unfold t at hij
    split_ifs at hij with hi hj hj
    · exact hij
    · exact (hi.2 ⟨j, hij.symm⟩).elim
    · exact (hj.2 ⟨i, hij⟩).elim
    · exact hu hij
  refine ⟨t, ht, fun i ↦ ?_, ?_⟩
  · unfold t
    split
    · exact (by assumption : i ∈ D).1
    exact huC i
  have hd : D ∈ (p.val : Filter ℕ) := inter_mem h (Ultrafilter.compl_mem_iff_notMem.mpr hh)
  filter_upwards [hd] with a ha i
  have hh : t a = a := by simp [t, ha]
  exact ⟨fun h ↦ ht (h.trans hh.symm), fun h ↦ h ▸ hh⟩

private structure Leaves (A : Positive p) where
  d : ℕ
  f : ℕ → T
  inj : Injective f
  inside : ∀ i, f i ∈ A.val
  level : ∀ i, depth (f i) = d
  good : ∀ᶠ a in (p.val : Filter ℕ), ∀ i, (label (f i) = a ↔ i = a)

private theorem leaves_exist (A : Positive p) : Nonempty (Leaves A) := by
  have hs : ¬ Seed p.val A.val := fun h ↦ A.property (.seed h)
  have he : ∃ d, {a | ∃ x ∈ A.val, depth x = d ∧ label x = a} ∈ p.val := by
    by_contra! h
    apply hs
    intro d
    have ht : {a | ∃ x ∈ A.val, depth x = d ∧ label x = a}ᶜ ∈ (p.val : Filter ℕ) :=
      Ultrafilter.compl_mem_iff_notMem.mpr (h d)
    exact (show ∀ᶠ a in (p.val : Filter ℕ), ¬ (∃ x ∈ A.val, depth x = d ∧ label x = a)
      from ht).mono fun _ ha x hx hd hl ↦ ha ⟨x, hx, hd, hl⟩
  obtain ⟨d, hd⟩ := he
  obtain ⟨t, ht, he, hg⟩ := first (p := p) hd
  change ∀ i, ∃ x ∈ A.val, depth x = d ∧ label x = t i at he
  choose f hf hfd hft using he
  exact ⟨⟨d, f, fun i j hij ↦ ht (by rw [← hft i, ← hft j, hij]), hf, hfd,
    hg.mono fun a ha i ↦ by rw [hft, ha]⟩⟩


private def leaves (A : Positive p) := Classical.choice (leaves_exist A)

private def rest (A : Positive p) : Set T := A.val \ {x | depth x ≤ (leaves A).d}

private def outer (A : Positive p) : Positive p := by
  refine ⟨{i | ¬ Small p.val (row (rest A) i)}, fun h ↦ A.property ?_⟩
  refine ((rows_iff.mpr h).union (bounded (leaves A).d)).mono fun x hx ↦ ?_
  exact or_iff_not_imp_right.mpr fun hn ↦ ⟨hx, hn⟩

private def inner (A : Positive p) (i : T) : Positive p := by
  classical
  exact if h : i ∈ (outer A).val then ⟨row (rest A) i, h⟩ else ⟨univ, large_univ⟩

private def embed (A : Positive p) : T → T
  | .leaf n => (leaves A).f n
  | .node x y =>
    let i := embed (outer A) x
    .node i (embed (inner A i) y)

private theorem embed_mem (A : Positive p) (x : T) : embed A x ∈ A.val ∧
    (∀ i j, x = .node i j → (leaves A).d < depth (embed A x)) := by
  induction x generalizing A with
  | leaf n => exact ⟨(leaves A).inside n, by simp⟩
  | node x y hx hy =>
    let i := embed (outer A) x
    have hi : i ∈ (outer A).val := (hx (outer A)).1
    have hh := (hy (inner A i)).1
    have hr : (inner A i).val = row (rest A) i := by simp [inner, hi]
    rw [hr] at hh
    exact ⟨hh.1, fun _ _ _ ↦ lt_of_not_ge hh.2⟩

private theorem embed_injective (A : Positive p) : Injective (embed A) := by
  intro x z h
  induction x generalizing A z with
  | leaf n =>
    cases z with
    | leaf m => exact congrArg T.leaf ((leaves A).inj h)
    | node u v =>
      exact (((embed_mem A _).2 u v rfl).ne (by rw [← h]; exact ((leaves A).level n).symm)).elim
  | node x y hx hy =>
    cases z with
    | leaf n =>
      exact (((embed_mem A _).2 x y rfl).ne (by rw [h]; exact ((leaves A).level n).symm)).elim
    | node u v =>
      simp only [embed, T.node.injEq] at h
      obtain rfl := hx (outer A) h.1
      exact congrArg (T.node x) (hy _ h.2)


private theorem level (A : Positive p) (d : ℕ) :
    ∃ k, d ≤ k ∧ ∀ᶠ a in (p.val : Filter ℕ), ∀ t, depth t = d →
      depth (embed A t) = k ∧ (label (embed A t) = a ↔ label t = a) := by
  induction d generalizing A with
  | zero =>
    refine ⟨(leaves A).d, Nat.zero_le _, ?_⟩
    filter_upwards [(leaves A).good] with a ha t ht
    cases t with
    | leaf i => exact ⟨(leaves A).level i, ha i⟩
    | node x y => simp [depth] at ht
  | succ d ih =>
    obtain ⟨k, hk, hh⟩ := ih (outer A)
    refine ⟨k + 1, Nat.succ_le_succ hk, ?_⟩
    filter_upwards [hh] with a ha t ht
    cases t with
    | leaf i => simp [depth] at ht
    | node x y =>
      have he := ha x (Nat.succ.inj ht)
      exact ⟨congrArg Nat.succ he.1, he.2⟩

private theorem le_depth (A : Positive p) (t : T) : depth t ≤ depth (embed A t) := by
  obtain ⟨k, hk, hh⟩ := level A (depth t)
  obtain ⟨a, ha⟩ := hh.exists
  exact hk.trans_eq (ha t rfl).1.symm

private theorem seed_preimage {D : Set T} (h : Seed p.val D) (A : Positive p) :
    Seed p.val (embed A ⁻¹' D) := by
  intro d
  obtain ⟨k, _, hk⟩ := level A d
  filter_upwards [hk, h k] with a ha hb t ht he hl
  exact hb _ ht (ha t he).1 ((ha t he).2.mpr hl)

private theorem seed_image {D : Set T} (h : Seed p.val D) (A : Positive p) :
    Seed p.val (embed A '' D) := by
  intro k
  have hh : ∀ᶠ a in (p.val : Filter ℕ), ∀ d ∈ Finset.range (k + 1),
      ∀ x ∈ D, depth x = d → label (embed A x) ≠ a := by
    refine (eventually_all_finset _).mpr fun d _ ↦ ?_
    obtain ⟨l, _, hl⟩ := level A d
    filter_upwards [hl, h d] with a ha hb t ht he hh
    exact hb t ht he ((ha t he).2.mp hh)
  filter_upwards [hh] with a ha t ht he
  obtain ⟨x, hx, rfl⟩ := ht
  apply ha (depth x) _ x hx rfl
  exact Finset.mem_range.mpr (Nat.lt_succ_of_le ((le_depth A x).trans_eq he))


private theorem image_row {A : Positive p} {D : Set T} {i y : T}
    (h : y ∈ row (embed A '' (D \ {t | depth t ≤ 0})) i) :
    ∃ x, embed (outer A) x = i ∧ y ∈ embed (inner A i) '' row D x := by
  obtain ⟨t, ⟨ht, hd⟩, he⟩ := h
  cases t with
  | leaf a => exact (hd (Nat.le_refl 0)).elim
  | node x z =>
    simp only [embed, T.node.injEq] at he
    refine ⟨x, he.1, z, ht, ?_⟩
    rw [← he.1]
    exact he.2

private theorem small_image {D : Set T} (h : Small p.val D) (A : Positive p) :
    Small p.val (embed A '' D) := by
  induction h generalizing A with
  | seed h => exact .seed (seed_image h A)
  | @matrix D U _ _ iu ir =>
    have hr : Small p.val (embed A '' (D \ {t | depth t ≤ 0})) := by
      refine .matrix (iu (outer A)) fun i hi ↦ ?_
      by_cases he : ∃ x, embed (outer A) x = i
      · obtain ⟨x, hx⟩ := he
        refine (ir x (fun hu ↦ hi ⟨x, hu, hx⟩) (inner A i)).mono fun y hy ↦ ?_
        obtain ⟨z, hz, hm⟩ := image_row hy
        rwa [embed_injective (outer A) (hz.trans hx.symm)] at hm
      exact Small.empty.mono fun y hy ↦ (he ((image_row hy).imp fun _ hx ↦ hx.1)).elim
    refine (hr.union (bounded (leaves A).d)).mono ?_
    rintro _ ⟨x, hx, rfl⟩
    cases x with
    | leaf a => exact .inr ((leaves A).level a).le
    | node x y => exact .inl ⟨_, ⟨hx, Nat.not_succ_le_zero _⟩, rfl⟩

private theorem small_preimage {D : Set T} (h : Small p.val D) (A : Positive p) :
    Small p.val (embed A ⁻¹' D) := by
  induction h generalizing A with
  | seed h => exact .seed (seed_preimage h A)
  | matrix _ _ iu ir =>
    exact .matrix (iu (outer A)) fun i hi ↦
      ir _ hi (inner A (embed (outer A) i))

/-- Every positive set contains an isomorphic copy of the ideal. -/
theorem embedding (A : Positive p) :
    ∃ j : T → T, Injective j ∧ (∀ x, j x ∈ A.val) ∧
      (∀ D, Small p.val D → Small p.val (j '' D)) ∧
      (∀ D, Small p.val D → Small p.val (j ⁻¹' D)) :=
  ⟨embed A, embed_injective A, fun x ↦ (embed_mem A x).1,
    fun _ h ↦ small_image h A, fun _ h ↦ small_preimage h A⟩

end TopologyByExample.OpenProblems.Resolved.ProfileTree
