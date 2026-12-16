/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0ReducedTrace
public import TopologyByExample.Slices.FiniteT0.HomologyCertificatesPart02

/-!
# Fixed points from the support of a top cycle

Suppose the only free block in an augmented homology certificate is in top
degree. If each vertex occurs in some simplex with nonzero coefficient in
its cycle, a self-map missing a vertex kills reduced rational homology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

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
