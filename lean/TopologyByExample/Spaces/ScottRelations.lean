/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ScottCodes
public import TopologyByExample.Theorems.DomainTheoryProperties
public import Mathlib.Topology.Order.ScottTopology

/-!
# The order on the tower of Cantor codes

Each level is ordered by cutting codes. One can move to the level
immediately below by jumping to a term or the centre of a code.
Finite composition gives the order between levels.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Order TopologicalSpace

namespace TopologyByExample.ScottTower

/-- Make n jumps, then take an arbitrary cut. -/
def Walk : ℕ → C → C → Prop
  | 0, x, y => Cut x y
  | n + 1, x, y => ∃ z, Jump x z ∧ Walk n z y

private theorem walk_of_cut {n : ℕ} {x y z : C} (h : Cut x y) (g : Walk n y z) : Walk n x z := by
  cases n with
  | zero => exact cut_trans h g
  | succ m =>
    obtain ⟨p, hp, hq⟩ := g
    exact ⟨p, jump_of_cut h hp, hq⟩

theorem walk_add {n m : ℕ} {x y z : C} (h : Walk n x y) (g : Walk m y z) : Walk (n + m) x z := by
  induction n generalizing x with
  | zero =>
    rw [zero_add]
    exact walk_of_cut h g
  | succ n ih =>
    rw [Nat.succ_add]
    obtain ⟨p, hp, hq⟩ := h
    exact ⟨p, hp, ih hq⟩

theorem countable_walk (n : ℕ) (x : C) : {y | Walk n x y}.Countable := by
  induction n generalizing x with
  | zero => exact countable_cut _
  | succ n ih =>
    refine ((countable_jump x).biUnion (fun z _ ↦ ih z)).mono ?_
    rintro _ ⟨z, hz, hy⟩
    exact mem_iUnion₂.mpr ⟨z, hz, hy⟩

theorem isClosed_walk (n : ℕ) : IsClosed {p : C × C | Walk n p.1 p.2} := by
  induction n with
  | zero => exact isClosed_cut
  | succ n ih =>
    let S := {p : C × C × C | Jump p.1 p.2.1} ∩ {p | Walk n p.2.1 p.2.2}
    have closed : IsClosed S :=
      (isClosed_jump.preimage (continuous_fst.prodMk (continuous_fst.comp continuous_snd))).inter
        (ih.preimage continuous_snd)
    have eq : {p : C × C | Walk (n + 1) p.1 p.2} = (fun p ↦ (p.1, p.2.2)) '' S := by
      ext ⟨x, y⟩
      constructor
      · rintro ⟨z, hz, hy⟩
        exact ⟨(x, z, y), ⟨hz, hy⟩, rfl⟩
      rintro ⟨⟨x, z, y⟩, hp, h⟩
      cases h
      exact ⟨z, hp.1, hp.2⟩
    rw [eq]
    exact (closed.isCompact.image (by fun_prop)).isClosed

/-- Points are Cantor codes in numbered levels. -/
@[ext] structure Space where
  /-- Index of the level. -/
  level : ℕ
  /-- The code in that level. -/
  val : C

instance : PartialOrder Space where
  le x y := y.level ≤ x.level ∧ Walk (x.level - y.level) x.val y.val
  le_refl x := ⟨le_rfl, by rw [Nat.sub_self]; exact cut_refl x.val⟩
  le_trans x y z h g := by
    obtain ⟨hy, hxy⟩ := h
    obtain ⟨hz, hyz⟩ := g
    refine ⟨le_trans hz hy, ?_⟩
    rw [show x.level - z.level = (x.level - y.level) + (y.level - z.level) by omega]
    exact walk_add hxy hyz
  le_antisymm x y h g := by
    obtain ⟨hy, hxy⟩ := h
    obtain ⟨hx, hyx⟩ := g
    have he := le_antisymm hx hy
    rw [he, Nat.sub_self] at hxy hyx
    exact Space.ext he (cut_antisymm hxy hyx)

instance : TopologicalSpace Space := Topology.scott _ univ
instance : Topology.IsScott Space univ := ⟨rfl⟩

private theorem spec {x y : Space} : SpecLE x y ↔ x ≤ y := by
  rw [SpecLE, Topology.IsScott.closure_singleton]
  exact Iff.rfl

instance : ScottTopologySpace Space where
  isOpen_iff_isScottOpenSpec U := by
    rw [Topology.IsScott.isOpen_iff_isUpperSet_and_dirSupInaccOn (D := univ),
      dirSupInaccOn_univ, IsScottOpenSpec, isSaturated_iff_forall_specLE]
    have hd (D : Set Space) : DirectedOn SpecLE D ↔ DirectedOn (· ≤ ·) D := by
      simp only [DirectedOn, spec]
    have hl (D : Set Space) (s : Space) : IsSpecLUB D s ↔ IsLUB D s := by
      simp only [IsSpecLUB, spec]
      exact Iff.rfl
    simp only [hd, hl, spec]
    exact and_congr ⟨fun h _ hx _ hy ↦ h hy hx, fun h _ _ hy hx ↦ h _ hx _ hy⟩ Iff.rfl

instance : Nonempty Space := ⟨⟨0, blank⟩⟩
instance : Nontrivial Space := ⟨⟨0, blank⟩, ⟨1, blank⟩, by simp⟩

theorem level_le {x y : Space} (h : x ≤ y) : y.level ≤ x.level := h.1

theorem le_iff {m n : ℕ} {x y : C} :
    Space.mk m x ≤ ⟨n, y⟩ ↔ n ≤ m ∧ Walk (m - n) x y := Iff.rfl

@[simp] theorem le_same_iff {n : ℕ} {x y : C} :
    Space.mk n x ≤ ⟨n, y⟩ ↔ Cut x y := by simp [le_iff, Walk]

theorem le_of_jump {n : ℕ} {x y : C} (h : Jump x y) : Space.mk (n + 1) x ≤ ⟨n, y⟩ := by
  rw [le_iff, show n + 1 - n = 1 by omega]
  exact ⟨Nat.le_succ _, y, h, cut_refl _⟩

theorem isClosed_le (m n : ℕ) :
    IsClosed {p : C × C | Space.mk m p.1 ≤ ⟨n, p.2⟩} := by
  simp only [le_iff, ofPred_and]
  exact (isClosed_const).inter (isClosed_walk _)

theorem countable_above (n : ℕ) (p : Space) : {x : C | p ≤ ⟨n, x⟩}.Countable :=
  (countable_walk (p.level - n) p.val).mono fun _ h ↦ h.2

theorem cut_mono (n : ℕ) (x : C) : Monotone fun i ↦ Space.mk n (cut i x) := by
  intro i j hij
  exact le_same_iff.mpr (.inr ⟨j, by simp [max_eq_left hij]⟩)

theorem le_end (n : ℕ) (x : C) (k : ℕ) :
    Space.mk n (cut k x) ≤ ⟨n, endCode (centre x)⟩ :=
  le_same_iff.mpr (.inl (by simp))

theorem end_lub (n : ℕ) (x : C) :
    IsLUB (range fun k ↦ Space.mk n (cut k x)) ⟨n, endCode (centre x)⟩ := by
  constructor
  · rintro _ ⟨k, rfl⟩
    exact le_end _ _ _
  rintro ⟨m, y⟩ hy
  exact (isClosed_le n m).mem_of_tendsto
    ((tendsto_cut x).prodMk_nhds tendsto_const_nhds) (.of_forall fun k ↦ hy (mem_range_self k))

/-- To check Scott openness of an upper set it suffices to test the
successive cuts of each code at a single level. -/
theorem open_of_cuts {U : Set Space} (hu : IsUpperSet U)
    (hc : ∀ (n : ℕ) (x : C), Space.mk n (endCode (centre x)) ∈ U →
      ∃ k, Space.mk n (cut k x) ∈ U) : IsOpen U := by
  classical
  apply (Topology.IsScott.isOpen_iff_isUpperSet_and_dirSupInaccOn (D := univ)).mpr
  refine ⟨hu, ?_⟩
  intro D _ hd hdir s hs hsu
  have least : ∃ p ∈ D, ∀ q ∈ D, p.level ≤ q.level := by
    have h : ∃ n, ∃ p ∈ D, p.level = n := ⟨_, hd.choose, hd.choose_spec, rfl⟩
    obtain ⟨p, hp, he⟩ := Nat.find_spec h
    exact ⟨p, hp, fun q hq ↦ he.symm ▸ Nat.find_min' h ⟨q, hq, rfl⟩⟩
  obtain ⟨⟨n, x⟩, hp, hmin⟩ := least
  have over (q : Space) (hq : q ∈ D) (h : Space.mk n x ≤ q) :
      ∃ y, q = Space.mk n y ∧ Cut x y := by
    obtain ⟨m, y⟩ := q
    have : n = m := le_antisymm (hmin _ hq) (level_le h)
    subst m
    exact ⟨y, rfl, le_same_iff.mp h⟩
  have he : s ≤ Space.mk n (endCode (centre x)) := by
    apply hs.2
    intro p hp'
    obtain ⟨q, hq, h, h'⟩ := hdir _ hp _ hp'
    obtain ⟨y, rfl, hxy⟩ := over _ hq h
    exact h'.trans (le_same_iff.mpr (.inl (congrArg endCode (centre_eq_of_cut hxy))))
  obtain ⟨k, hk⟩ := hc n x (hu he hsu)
  by_contra h
  have more (p : Space) (hp : p ∈ D) : ∃ q ∈ D, p < q := by
    have hex : ∃ q ∈ D, ¬q ≤ p := by
      by_contra! hle
      exact h ⟨p, hp, hu (hs.2 (fun q hq ↦ hle q hq)) hsu⟩
    obtain ⟨q, hq, hn⟩ := hex
    obtain ⟨r, hr, hpr, hqr⟩ := hdir _ hp _ hq
    exact ⟨r, hr, lt_of_le_not_ge hpr fun hrp ↦ hn (hqr.trans hrp)⟩
  have step (i : ℕ) : ∃ q ∈ D, Space.mk n (cut i x) ≤ q := by
    induction i with
    | zero => exact ⟨_, hp, by simp⟩
    | succ i ih =>
      obtain ⟨p, hp', hle⟩ := ih
      obtain ⟨q, hq, hlt⟩ := more p hp'
      have hx : Space.mk n x ≤ Space.mk n (cut i x) := le_same_iff.mpr (.inr ⟨_, rfl⟩)
      obtain ⟨y, rfl, hxy⟩ := over _ hq (hx.trans (hle.trans hlt.le))
      refine ⟨_, hq, ?_⟩
      rcases hxy with rfl | ⟨j, rfl⟩
      · exact le_end _ _ _
      exact cut_mono _ _ (show i < j from lt_of_not_ge fun hj ↦
        hlt.not_ge ((cut_mono _ _ hj).trans hle))
  obtain ⟨q, hq, hle⟩ := step k
  exact h ⟨q, hq, hu hle hk⟩

end TopologyByExample.ScottTower
