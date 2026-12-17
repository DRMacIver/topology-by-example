/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.BundlePart11
public import TopologyByExample.Slices.FiniteT0.HomologyCertificatesPart01
public import TopologyByExample.Slices.FiniteT0.PromotedCorePart03
public import TopologyByExample.Slices.FiniteT0.BundlePart04
public import TopologyByExample.Slices.FiniteT0.BundlePart09
public import TopologyByExample.Slices.FiniteT0.PromotedCorePart02
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Slices.FiniteT0.PromotedCorePart06Base`

Shared helper lemmas split out of `PromotedCorePart06`.

This file was refactored by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset

theorem Code.orderFixedPointProperty_of_embedCheck {c k : Code} {emb : List ℕ} {t : ℕ}
    (h : c.embedCheck k emb t = true) (hf : OrderFixedPointProperty k.Space) :
    OrderFixedPointProperty (c.maskSet t) := by
  obtain ⟨e, he⟩ := exists_equiv_of_embedCheck h
  exact orderFixedPointProperty_of_equiv e he hf

end TopologyByExample.FinitePoset
namespace TopologyByExample.GroupCert.Examples

/-- A two-generator presentation from an edge-path group. -/
def finiteAlt1 : Pres := groupCert% "[2, [[1, 1], [3, 3], [3, 0, 3, 0, 3, 0]]]"

/-- A derivation for `finiteAlt1`. -/
def finiteAlt1Deriv : Derivation :=
  groupCert% "[[
    [
      [1, 1], [3, 3], [3, 0, 3, 0, 3, 0], [1, 1], [3, 3], [0, 0], [2, 2], [2, 0, 2, 0, 2, 0],
      [2, 0, 2, 0, 2, 1], [2, 0, 2, 0, 3, 1], [2, 0, 2, 1, 3, 1]]],
  [
    [[[0], 0, false]], [[[2], 1, false]], [[[0], 3, true]], [[[2], 4, true]],
    [[[2, 0, 2, 0], 4, true], [[2, 0], 4, true], [[], 4, true], [[], 2, false]],
    [[[2, 0, 2, 0, 2], 5, true], [[], 7, false]], [[[2, 0, 2, 0], 6, true], [[], 8, false]],
    [[[2, 0, 2], 5, true], [[], 9, false]]]]"

theorem finiteAlt1Deriv_check : finiteAlt1Deriv.check finiteAlt1 = true := by decide +kernel

/-- The normal forms of `finiteAlt1`, closed under right multiplication. -/
def finiteAlt1Table : CosetTable :=
  ⟨[
    [], [0], [2], [0, 2], [2, 0], [0, 2, 0]],
  [
    [
      (1, []), (2, [])], [
      (0, [⟨[], 5, false⟩]), (3, [])],
    [
      (4, []), (0, [⟨[], 6, false⟩])], [
      (5, []), (1, [⟨[0], 6, false⟩])],
    [
      (2, [⟨[2], 5, false⟩]), (5, [⟨[], 10, false⟩])],
    [
      (3, [⟨[0, 2], 5, false⟩]), (4, [⟨[0], 10, false⟩, ⟨[], 5, false⟩])]]⟩

/-- The regular representation of `finiteAlt1`. -/
def finiteAlt1Regular : PermRep :=
  ⟨6, 3,
  [
    109313, 152090],
  [
    109313, 152090]⟩

theorem finiteAlt1Regular_check : finiteAlt1Regular.check finiteAlt1 = true := by decide +kernel

/-- A transitivity tree for `finiteAlt1Regular`. -/
def finiteAlt1Tree : List (ℕ × ℕ) :=
  [
    (0, 0), (0, 2), (1, 2), (2, 0), (3, 0)]

theorem finiteAlt1_card : Finite finiteAlt1.Group ∧ Nat.card finiteAlt1.Group = 6 :=
  card_eq_of_cosetTable_permRep finiteAlt1Deriv_check (T := finiteAlt1Table) (by decide +kernel)
    finiteAlt1Regular_check (tree := finiteAlt1Tree) (by decide +kernel) (by decide +kernel)

theorem finiteAlt1_not_commute :
    finiteAlt1.elem [0] * finiteAlt1.elem [2] ≠ finiteAlt1.elem [2] * finiteAlt1.elem [0] :=
  PermRep.not_commute finiteAlt1Regular_check (i := 0) (by decide) (by decide +kernel)

theorem finiteAlt1_not_torsionFree : ¬ TorsionFree finiteAlt1.Group :=
  PermRep.not_torsionFree finiteAlt1Regular_check finiteAlt1Deriv_check (w := [0]) (e := 2)
    (by decide) (fs := [⟨[], 5, false⟩])
    (by decide +kernel) (i := 0) (by decide) (by decide +kernel)

end TopologyByExample.GroupCert.Examples
open Module LinearMap

namespace TopologyByExample.FiniteT0.Lefschetz

variable {K : Type*} [Field K]
variable {V : ℕ → Type*} [∀ n, AddCommGroup (V n)] [∀ n, Module K (V n)]
  [∀ n, FiniteDimensional K (V n)]

/-- The alternating trace vanishes if the induced maps on homology vanish. -/
theorem sum_alternating_trace_of_boundaries (d : ∀ n, V (n + 1) →ₗ[K] V n)
    (hd₀ : Function.Surjective (d 0))
    (hdd : ∀ n, d n ∘ₗ d (n + 1) = 0)
    (φ : ∀ n, Module.End K (V n)) (hφ : ∀ n, d n ∘ₗ φ (n + 1) = φ n ∘ₗ d n)
    (hex : ∀ n x, d n x = 0 → φ (n + 1) x ∈ LinearMap.range (d (n + 1)))
    (N : ℕ) (hN : Subsingleton (V N)) :
    ∑ n ∈ Finset.range N, (-1 : K) ^ n * trace K (V n) (φ n) = 0 := by
  choose σ hσ using fun n ↦ exists_comp_comp_eq (d n)
  let a : ℕ → K := fun n ↦ trace K (V (n + 1)) (φ (n + 1) ∘ₗ σ n ∘ₗ d n)
  -- `tr (φ n ∘ d n ∘ σ n) = a n`
  have hP (n : ℕ) : trace K (V n) (φ n ∘ₗ d n ∘ₗ σ n) = a n := by
    have : φ n ∘ₗ d n ∘ₗ σ n = d n ∘ₗ (φ (n + 1) ∘ₗ σ n) := by
      rw [← LinearMap.comp_assoc, ← hφ, LinearMap.comp_assoc]
    rw [this, ← trace_comp_comm', LinearMap.comp_assoc]
  have h₀ : trace K (V 0) (φ 0) = a 0 := by
    have hds : d 0 ∘ₗ σ 0 = LinearMap.id := by
      ext x
      obtain ⟨y, rfl⟩ := hd₀ x
      exact congr($(hσ 0) y)
    rw [← hP, hds, LinearMap.comp_id]
  have hsucc (n : ℕ) : trace K (V (n + 1)) (φ (n + 1)) = a (n + 1) + a n := by
    set P := d (n + 1) ∘ₗ σ (n + 1)
    set Q := σ n ∘ₗ d n
    have hcycles : P ∘ₗ φ (n + 1) ∘ₗ (LinearMap.id - Q) =
        φ (n + 1) ∘ₗ (LinearMap.id - Q) := by
      ext x
      change P (φ (n + 1) (x - Q x)) = φ (n + 1) (x - Q x)
      obtain ⟨y, hy⟩ := hex n (x - Q x) (by
        rw [map_sub, show d n (Q x) = d n x from congr($(hσ n) x), sub_self])
      rw [← hy]
      exact congr($(hσ (n + 1)) y)
    have hPQ : Q ∘ₗ P = 0 := by
      ext x
      change σ n (d n (d (n + 1) (σ (n + 1) x))) = 0
      have hzero : d n (d (n + 1) (σ (n + 1) x)) = 0 := congr($(hdd n) _)
      rw [hzero, map_zero]
    have hsplit : φ (n + 1) = φ (n + 1) ∘ₗ (LinearMap.id - Q) + φ (n + 1) ∘ₗ Q := by
      rw [← LinearMap.comp_add, sub_add_cancel, LinearMap.comp_id]
    have hrest : trace K (V (n + 1)) (φ (n + 1) ∘ₗ (LinearMap.id - Q)) = a (n + 1) := by
      calc
        _ = trace K (V (n + 1)) (P ∘ₗ φ (n + 1) ∘ₗ (LinearMap.id - Q)) := by rw [hcycles]
        _ = trace K (V (n + 1)) ((LinearMap.id - Q) ∘ₗ P ∘ₗ φ (n + 1)) := by
          rw [← LinearMap.comp_assoc, trace_comp_comm']
        _ = trace K (V (n + 1)) (P ∘ₗ φ (n + 1)) := by
          rw [← LinearMap.comp_assoc, LinearMap.sub_comp, LinearMap.id_comp, hPQ, sub_zero]
        _ = a (n + 1) := by rw [trace_comp_comm', hP]
    rw [hsplit, map_add, hrest]
  have key (M : ℕ) : ∑ n ∈ Finset.range (M + 1), (-1 : K) ^ n * trace K (V n) (φ n) =
      (-1) ^ M * a M := by
    induction M with
    | zero => simp [h₀]
    | succ M ih =>
      rw [Finset.sum_range_succ, ih, hsucc, pow_succ]
      ring
  cases N with
  | zero => simp
  | succ M =>
    rw [key]
    have : a M = 0 := by
      have h0 : φ (M + 1) ∘ₗ σ M ∘ₗ d M = 0 := Subsingleton.elim _ _
      simp only [a, h0, map_zero]
    simp [this]

/-- A monotone map killing all reduced homology classes has a fixed point. -/
theorem exists_fixedPoint_of_boundaries {α : Type*} [PartialOrder α] [Finite α]
    (h₀ : Function.Surjective (boundary α 0)) {f : α → α} (hf : Monotone f)
    (h : ∀ n x, boundary α n x = 0 →
      chainMap f (n + 1) x ∈ LinearMap.range (boundary α (n + 1))) :
    ∃ x, f x = x := by
  by_contra hno
  simp only [not_exists] at hno
  have := Fintype.ofFinite α
  have : Subsingleton (ChainSpace α (Fintype.card α + 1)) := by
    have := isEmpty_chain_of_lt (α := α) (Nat.lt_succ_self (Fintype.card α))
    infer_instance
  have hsum := sum_alternating_trace_of_boundaries (V := ChainSpace α) (boundary α)
    h₀ boundary_comp_boundary (chainMap f)
    (boundary_comp_chainMap hf) h (Fintype.card α + 1) this
  rw [Finset.sum_range_succ'] at hsum
  simp only [trace_chainMap_eq_zero hf hno, mul_zero, Finset.sum_const_zero, zero_add,
    trace_chainMap_zero, pow_zero, mul_one] at hsum
  exact one_ne_zero hsum

end TopologyByExample.FiniteT0.Lefschetz
namespace TopologyByExample.FinitePoset.HomologyCert

open Code OrderHomologyR

variable {c : Code} {C : Cert} {k : ℕ} {a : Cell}

/-- Projection onto the simplex with the given mask. -/
def coordinate (m t : ℕ) : ℤ := if m = t then 1 else 0

theorem coordinate_missing {f : c.Space → c.Space} {v : c.Space}
    (hv : ∀ y, f y ≠ v) {m : ℕ} (hm : m.testBit v.val = true)
    (x : ChainSpace ℚ c.Space k) :
    cochain ℚ (coordinate m) k (FiniteT0.Lefschetz.chainMap f k x) = 0 := by
  have h : cochain (c := c) ℚ (coordinate m) k ∘ₗ FiniteT0.Lefschetz.chainMap f k = 0 := by
    classical
    ext s
    simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, LinearMap.zero_apply,
      FiniteT0.Lefschetz.chainMap_single]
    have hne (inst : DecidableEq c.Space) : m ≠ cm (s.carrier.image f) := by
      intro he
      rw [he, testBit_cm, decide_eq_true_eq] at hm
      obtain ⟨z, hz, heq⟩ := hm
      obtain ⟨y, _, rfl⟩ := Finset.mem_image.mp hz
      exact hv y (val_injective heq)
    unfold FiniteT0.Lefschetz.vec
    split
    · simp only [cochain, Finsupp.linearCombination_single, one_smul, coordinate]
      rw [ite_eq_right (hne _), Int.cast_zero]
    · exact map_zero _
  exact congr($h x)

theorem top_cycle_multiple (h : C.Sound c (k + 2))
    (ha : C.blocks.filter Block.isFree = [.free (k + 1) a])
    (x : ChainSpace ℚ c.Space (k + 1)) (hx : boundary ℚ c.Space k x = 0) :
    x = cochain ℚ a.φ (k + 1) x • cycle (c := c) ℚ (k + 1) a.z := by
  have hmem : Block.free (k + 1) a ∈ C.blocks :=
    (List.mem_filter.mp (ha.symm ▸ List.mem_singleton_self _ :
      Block.free (k + 1) a ∈ C.blocks.filter Block.isFree)).1
  obtain ⟨hz, _, hpair⟩ := Block.sound_free (h.blocks _ hmem)
  apply sub_eq_zero.mp
  have hk : boundary ℚ c.Space k
      (x - cochain ℚ a.φ (k + 1) x • cycle (c := c) ℚ (k + 1) a.z) = 0 := by
    rw [map_sub, hx, map_smul, boundary_cycle hz]
    simp
  have hr := mem_range_succ h _ hk (fun b hb ↦ by
    have hb' : Block.free (k + 1) b ∈ C.blocks.filter Block.isFree :=
      List.mem_filter.mpr ⟨hb, rfl⟩
    rw [ha, List.mem_singleton] at hb'
    cases hb'
    rw [map_sub, map_smul, cochain_cycle_eq_one (validSum_of_chainSound hz) hpair]
    simp) (fun v b d hb ↦ by
      exact isUnit_iff_ne_zero.mpr (by exact_mod_cast (Block.sound_pair (h.blocks _ hb)).1))
  obtain ⟨y, hy⟩ := hr
  have := isEmpty_chain h le_rfl
  rw [← hy, eq_zero_of_isEmpty y, map_zero]

/-- A nonsurjective self-map has a fixed point when the unique free block is in
top degree and its cycle involves every vertex. -/
theorem fixed_of_missing_vertex (h : C.Sound c (k + 2))
    (ha : C.blocks.filter Block.isFree = [.free (k + 1) a])
    (hs : ∀ v : c.Space, ∃ m : ℕ, m.testBit v.val = true ∧
      pairing (coordinate m) (masks a.z) ≠ 0)
    {f : c.Space → c.Space} (hf : Monotone f) (hn : ¬Function.Surjective f) :
    ∃ x, f x = x := by
  have hfree (l : ℕ) (b : Cell) (hb : Block.free l b ∈ C.blocks) : l = k + 1 ∧ b = a := by
    have hb' : Block.free l b ∈ C.blocks.filter Block.isFree :=
      List.mem_filter.mpr ⟨hb, rfl⟩
    simpa only [ha, List.mem_singleton, Block.free.injEq] using hb'
  have hunit (l : ℕ) (v : ℤ) (b d : Cell) (hb : Block.pair l v b d ∈ C.blocks) :
      IsUnit (v : ℚ) :=
    isUnit_iff_ne_zero.mpr (by exact_mod_cast (Block.sound_pair (h.blocks _ hb)).1)
  have h₀ := surjective_zero h (fun b hb ↦ Nat.succ_ne_zero k (hfree _ b hb).1.symm) (hunit 0)
  refine FiniteT0.Lefschetz.exists_fixedPoint_of_boundaries h₀ hf fun n x hx ↦ ?_
  have hy : boundary ℚ c.Space n (FiniteT0.Lefschetz.chainMap f (n + 1) x) = 0 := by
    change FiniteT0.Lefschetz.boundary c.Space n _ = 0
    have hh := congr($(FiniteT0.Lefschetz.boundary_comp_chainMap hf n) x)
    simp only [LinearMap.comp_apply, hx, map_zero] at hh
    exact hh
  refine mem_range_succ h _ hy (fun b hb ↦ ?_) (hunit _)
  obtain ⟨hdeg, rfl⟩ := hfree _ b hb
  obtain rfl := Nat.succ.inj hdeg
  unfold Function.Surjective at hn
  push Not at hn
  obtain ⟨v, hv⟩ := hn
  obtain ⟨m, hm, hm'⟩ := hs v
  have hz := coordinate_missing hv hm (k := n + 1) x
  have he := top_cycle_multiple h ha _ hy
  have hvalid := validSum_of_chainSound (Block.sound_free (h.blocks _ hb)).1
  rw [he, map_smul, cochain_cycle _ hvalid, smul_eq_mul] at hz
  exact (mul_eq_zero.mp hz).resolve_right (by exact_mod_cast hm')

theorem preservesOrder_of_monotone_perm {α : Type*} [Preorder α] [Finite α]
    (e : Equiv.Perm α) (he : Monotone e) : PreservesOrder e := by
  let S := {p : α × α // p.1 ≤ p.2}
  let g : S → S := fun p ↦ ⟨(e p.val.1, e p.val.2), he p.property⟩
  have hinj : Function.Injective g := by
    intro p q hp
    exact Subtype.ext (Prod.ext (e.injective (congrArg (fun z : S ↦ z.val.1) hp))
      (e.injective (congrArg (fun z : S ↦ z.val.2) hp)))
  intro x y
  refine ⟨fun h ↦ ?_, fun h ↦ he h⟩
  obtain ⟨⟨⟨u, v⟩, huv⟩, heq⟩ := Finite.surjective_of_injective hinj ⟨(e x, e y), h⟩
  have hx : u = x := e.injective (congrArg (fun z : S ↦ z.val.1) heq)
  have hy : v = y := e.injective (congrArg (fun z : S ↦ z.val.2) heq)
  exact hx ▸ hy ▸ (huv : u ≤ v)

/-- For each vertex supply a mask of a simplex supporting the top cycle. -/
def topSupport (c : Code) (k : ℕ) (C : Cert) (ms : List ℕ) : Bool :=
  match C.blocks.filter Block.isFree with
  | [.free l b] => l == k + 1 && decide (∀ v : c.Space,
      (ms[v.val]?.getD 0).testBit v.val = true ∧
        pairing (coordinate (ms[v.val]?.getD 0)) (masks b.z) ≠ 0)
  | _ => false

theorem fixedPointProperty_of_topSupport (h : C.Sound c (k + 2)) {ms : List ℕ}
    (hs : topSupport c k C ms = true) (haut : OrderAutomorphismFixedPointProperty c.Space) :
    OrderFixedPointProperty c.Space := by
  intro f hf
  by_cases hn : Function.Surjective f
  · let e := Equiv.ofBijective f ⟨Finite.injective_iff_surjective.mpr hn, hn⟩
    exact haut e (preservesOrder_of_monotone_perm e (fun x y ↦ hf x y))
  unfold topSupport at hs
  split at hs
  · rename_i l b hb
    rw [Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at hs
    rw [hs.1] at hb
    exact fixed_of_missing_vertex h hb (fun v ↦ ⟨_, hs.2 v⟩) (fun x y ↦ hf x y) hn
  · contradiction

end TopologyByExample.FinitePoset.HomologyCert
