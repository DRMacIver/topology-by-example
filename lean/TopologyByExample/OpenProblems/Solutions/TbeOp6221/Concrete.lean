/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp6221.Graph

/-!
# TBE-OP-6221: the concrete labelled graph

\`A = ℤ →₀ ZMod 2\` (Laurent polynomials over \`F₂\`, discrete), shift \`Sh\` and swap \`Sw\`.
Graph: theta graph on \`0..5\` (edges \`01,12,23,34,45,50,03\`) with a ray \`1–6–7–⋯\`. Edge indices
\`0..6\` the core in this order, edge \`7 = (1,6)\`, edge \`k = (k-2, k-1)\` for \`k ≥ 8\`. Labels:
\`lab 6 = Sh\` (edge \`(0,3)\`), \`lab 4 = Sw\` (edge \`(4,5)\`), identity elsewhere.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6221

open Set

/-- Laurent polynomials over \`F₂\`. -/
abbrev LA : Type := ℤ →₀ ZMod 2

instance : TopologicalSpace LA := ⊥
instance : DiscreteTopology LA := ⟨rfl⟩

/-- Multiplication by \`x\`. -/
noncomputable def Sh : LA ≃+ LA := Finsupp.domCongr (Equiv.addRight (1 : ℤ))
/-- Swap of \`x⁰\` and \`x¹\`. -/
noncomputable def Sw : LA ≃+ LA := Finsupp.domCongr (Equiv.swap (0 : ℤ) 1)

theorem LA_boolean (a : LA) : a + a = 0 := by
  ext i
  simp only [Finsupp.coe_add, Pi.add_apply, Finsupp.coe_zero, Pi.zero_apply]
  generalize a i = x
  revert x
  decide

/-- Edges of the concrete graph. -/
def cedge : ℕ → ℕ × ℕ
  | 0 => (0, 1)
  | 1 => (1, 2)
  | 2 => (2, 3)
  | 3 => (3, 4)
  | 4 => (4, 5)
  | 5 => (5, 0)
  | 6 => (0, 3)
  | 7 => (1, 6)
  | k + 8 => (k + 6, k + 7)

@[simp] theorem cedge_add_eight (k : ℕ) : cedge (k + 8) = (k + 6, k + 7) := rfl

/-- The neighbours of each vertex of the concrete graph. -/
def nbrs : ℕ → List ℕ
  | 0 => [1, 5, 3]
  | 1 => [0, 2, 6]
  | 2 => [1, 3]
  | 3 => [2, 4, 0]
  | 4 => [3, 5]
  | 5 => [4, 0]
  | 6 => [1, 7]
  | n + 7 => [n + 6, n + 8]

@[simp] theorem nbrs_add_seven (n : ℕ) : nbrs (n + 7) = [n + 6, n + 8] := rfl

/-- Explicit description of adjacency in the concrete graph. -/
theorem cadj_iff (a b : ℕ) : (∃ k, cedge k = (a, b) ∨ cedge k = (b, a)) ↔ b ∈ nbrs a := by
  constructor
  · rintro ⟨k, hk | hk⟩
    · rcases k with _ | _ | _ | _ | _ | _ | _ | _ | k <;>
        simp only [cedge, Prod.mk.injEq] at hk <;>
        obtain ⟨rfl, rfl⟩ := hk <;> try decide
      rcases k with _ | k
      · decide
      · change k + 8 ∈ nbrs (k + 7)
        simp
    · rcases k with _ | _ | _ | _ | _ | _ | _ | _ | k <;>
        simp only [cedge, Prod.mk.injEq] at hk <;>
        obtain ⟨rfl, rfl⟩ := hk <;> simp [nbrs]
  · intro hb
    rcases a with _ | _ | _ | _ | _ | _ | _ | a <;>
      simp only [nbrs, List.mem_cons, List.not_mem_nil, or_false] at hb
    · rcases hb with rfl | rfl | rfl
      exacts [⟨0, by simp [cedge]⟩, ⟨5, by simp [cedge]⟩, ⟨6, by simp [cedge]⟩]
    · rcases hb with rfl | rfl | rfl
      exacts [⟨0, by simp [cedge]⟩, ⟨1, by simp [cedge]⟩, ⟨7, by simp [cedge]⟩]
    · rcases hb with rfl | rfl
      exacts [⟨1, by simp [cedge]⟩, ⟨2, by simp [cedge]⟩]
    · rcases hb with rfl | rfl | rfl
      exacts [⟨2, by simp [cedge]⟩, ⟨3, by simp [cedge]⟩, ⟨6, by simp [cedge]⟩]
    · rcases hb with rfl | rfl
      exacts [⟨3, by simp [cedge]⟩, ⟨4, by simp [cedge]⟩]
    · rcases hb with rfl | rfl
      exacts [⟨4, by simp [cedge]⟩, ⟨5, by simp [cedge]⟩]
    · rcases hb with rfl | rfl
      exacts [⟨7, by simp [cedge]⟩, ⟨8, by simp [cedge]⟩]
    · rcases hb with rfl | rfl
      · exact ⟨a + 8, Or.inr (by simp)⟩
      · exact ⟨a + 9, Or.inl rfl⟩

/-- Adjacent vertices of the concrete graph have different parities. -/
theorem cadj_parity {a b : ℕ} (h : b ∈ nbrs a) : a % 2 ≠ b % 2 := by
  rcases a with _ | _ | _ | _ | _ | _ | _ | a <;>
    simp only [nbrs, List.mem_cons, List.not_mem_nil, or_false] at h <;>
    omega

/-- Neighbours in the concrete graph are not much larger. -/
theorem cadj_lt {a b : ℕ} (h : b ∈ nbrs a) : b < a + 8 := by
  rcases a with _ | _ | _ | _ | _ | _ | _ | a <;>
    simp only [nbrs, List.mem_cons, List.not_mem_nil, or_false] at h <;>
    omega

/-- `v` has three pairwise distinct neighbours. -/
def Deg3 (v : ℕ) : Prop :=
  ∃ x y z, x ≠ y ∧ x ≠ z ∧ y ≠ z ∧ x ∈ nbrs v ∧ y ∈ nbrs v ∧ z ∈ nbrs v

/-- Only `0`, `1` and `3` have three neighbours. -/
theorem eq_of_deg3 {v : ℕ} (h : Deg3 v) : v = 0 ∨ v = 1 ∨ v = 3 := by
  obtain ⟨x, y, z, hxy, hxz, hyz, hx, hy, hz⟩ := h
  rcases v with _ | _ | _ | _ | _ | _ | _ | v <;>
    simp only [nbrs, List.mem_cons, List.not_mem_nil, or_false] at hx hy hz <;> omega

/-- Among `0, 1, 3`, only `0` is adjacent to two others. -/
theorem nbrs_key0 (p q r : ℕ) (hp : p = 0 ∨ p = 1 ∨ p = 3) (hq : q = 0 ∨ q = 1 ∨ q = 3)
    (hr : r = 0 ∨ r = 1 ∨ r = 3) (hqr : q ≠ r) (h1 : q ∈ nbrs p) (h2 : r ∈ nbrs p) : p = 0 := by
  rcases hp with rfl | rfl | rfl <;> rcases hq with rfl | rfl | rfl <;>
    rcases hr with rfl | rfl | rfl <;> simp_all [nbrs]

/-- No path `1, w, u, 0` with `w, u` of degree two. -/
theorem nbrs_key1 (w u : ℕ) (hw : w ∈ nbrs 1) (hu : u ∈ nbrs w) (h0 : 0 ∈ nbrs u)
    (hw0 : w ≠ 0) (hu1 : u ≠ 1) (hu3 : u ≠ 3) : False := by
  simp only [nbrs, List.mem_cons, List.not_mem_nil, or_false] at hw
  rcases hw with rfl | rfl | rfl
  · exact hw0 rfl
  · simp only [nbrs, List.mem_cons, List.not_mem_nil, or_false] at hu; omega
  · simp only [nbrs, List.mem_cons, List.not_mem_nil, or_false] at hu
    rcases hu with rfl | rfl
    · exact hu1 rfl
    · simp [nbrs] at h0

/-- Lemma 1.1: the concrete graph has no nontrivial automorphism. -/
theorem nbrs_asym (π : ℕ ≃ ℕ) (h : ∀ a b, b ∈ nbrs a → π b ∈ nbrs (π a)) :
    π = Equiv.refl ℕ := by
  have inj := π.injective
  have d : ∀ v, Deg3 v → Deg3 (π v) := by
    rintro v ⟨x, y, z, hxy, hxz, hyz, hx, hy, hz⟩
    exact ⟨π x, π y, π z, inj.ne hxy, inj.ne hxz, inj.ne hyz, h _ _ hx, h _ _ hy, h _ _ hz⟩
  have d0 := eq_of_deg3 (d 0 ⟨1, 5, 3, by decide⟩)
  have d1 := eq_of_deg3 (d 1 ⟨0, 2, 6, by decide⟩)
  have d3 := eq_of_deg3 (d 3 ⟨2, 4, 0, by decide⟩)
  have e0 : π 0 = 0 := nbrs_key0 _ _ _ d0 d1 d3 (inj.ne (by decide))
    (h _ _ (by decide)) (h _ _ (by decide))
  have n01 := inj.ne (show (0 : ℕ) ≠ 1 by decide)
  have n03 := inj.ne (show (0 : ℕ) ≠ 3 by decide)
  have n13 := inj.ne (show (1 : ℕ) ≠ 3 by decide)
  rw [e0] at n01 n03
  have e1 : π 1 = 1 := by
    by_contra hne
    have e1 : π 1 = 3 := by omega
    have e3 : π 3 = 1 := by omega
    have h4 := h 3 4 (by decide)
    have h5 := h 4 5 (by decide)
    have h0 := h 5 0 (by decide)
    rw [e3] at h4
    rw [e0] at h0
    have n40 := inj.ne (show (4 : ℕ) ≠ 0 by decide)
    have n51 := inj.ne (show (5 : ℕ) ≠ 1 by decide)
    have n53 := inj.ne (show (5 : ℕ) ≠ 3 by decide)
    rw [e0] at n40
    rw [e1] at n51
    rw [e3] at n53
    exact nbrs_key1 _ _ h4 h5 h0 n40 (by omega) (by omega)
  have e3 : π 3 = 3 := by omega
  have nb : ∀ {a b c : ℕ}, b ∈ nbrs a → π a = a → b ≠ c → π c = c → π b ∈ nbrs a ∧ π b ≠ c :=
    fun {a b c} hab ha hbc hc => ⟨ha ▸ h _ _ hab, hc ▸ inj.ne hbc⟩
  have e2 : π 2 = 2 := by
    obtain ⟨h1, h1'⟩ := nb (show 2 ∈ nbrs 1 by decide) e1 (show 2 ≠ 0 by decide) e0
    obtain ⟨h3, -⟩ := nb (show 2 ∈ nbrs 3 by decide) e3 (show 2 ≠ 0 by decide) e0
    simp only [nbrs, List.mem_cons, List.not_mem_nil, or_false] at h1 h3; omega
  have e4 : π 4 = 4 := by
    obtain ⟨h1, h1'⟩ := nb (show 4 ∈ nbrs 3 by decide) e3 (show 4 ≠ 0 by decide) e0
    obtain ⟨-, h2'⟩ := nb (show 4 ∈ nbrs 3 by decide) e3 (show 4 ≠ 2 by decide) e2
    simp only [nbrs, List.mem_cons, List.not_mem_nil, or_false] at h1; omega
  have e5 : π 5 = 5 := by
    obtain ⟨h1, h1'⟩ := nb (show 5 ∈ nbrs 4 by decide) e4 (show 5 ≠ 3 by decide) e3
    simp only [nbrs, List.mem_cons, List.not_mem_nil, or_false] at h1; omega
  have e6 : π 6 = 6 := by
    obtain ⟨h1, h1'⟩ := nb (show 6 ∈ nbrs 1 by decide) e1 (show 6 ≠ 0 by decide) e0
    obtain ⟨-, h2'⟩ := nb (show 6 ∈ nbrs 1 by decide) e1 (show 6 ≠ 2 by decide) e2
    simp only [nbrs, List.mem_cons, List.not_mem_nil, or_false] at h1; omega
  have ray : ∀ n, π (n + 6) = n + 6 ∧ π (n + 7) = n + 7 := by
    intro n
    induction n with
    | zero =>
      refine ⟨e6, show π 7 = 7 from ?_⟩
      obtain ⟨h1, h1'⟩ := nb (show 7 ∈ nbrs 6 by decide) e6 (show 7 ≠ 1 by decide) e1
      simp only [nbrs, List.mem_cons, List.not_mem_nil, or_false] at h1; omega
    | succ n ih =>
      refine ⟨ih.2, show π (n + 8) = n + 8 from ?_⟩
      obtain ⟨h1, h1'⟩ := nb (show n + 8 ∈ nbrs (n + 7) by simp) ih.2
        (show n + 8 ≠ n + 6 by omega) ih.1
      simp only [nbrs_add_seven, List.mem_cons, List.not_mem_nil, or_false] at h1; omega
  ext m
  simp only [Equiv.refl_apply]
  rcases m with _ | _ | _ | _ | _ | _ | m
  exacts [e0, e1, e2, e3, e4, e5, (ray m).1]

/-- The labels of the concrete graph. -/
noncomputable def clab (k : ℕ) : LA ≃+ LA :=
  if k = 6 then Sh else if k = 4 then Sw else AddEquiv.refl _

/-- The concrete graph. -/
noncomputable def concrete : LGraph LA where
  edge := cedge
  lab := clab
  ne k := by
    rcases k with _ | _ | _ | _ | _ | _ | _ | _ | k <;> simp [cedge]
  simple k l h := by
    rw [Set.pair_eq_pair_iff] at h
    rcases k with _ | _ | _ | _ | _ | _ | _ | _ | k <;>
      rcases l with _ | _ | _ | _ | _ | _ | _ | _ | l <;>
      simp [cedge] at h ⊢
    omega
  trifree a b c hab hbc hac := by
    have h1 := cadj_parity ((cadj_iff a b).1 hab)
    have h2 := cadj_parity ((cadj_iff b c).1 hbc)
    have h3 := cadj_parity ((cadj_iff a c).1 hac)
    omega
  locfin i := (Set.finite_lt_nat (i + 8)).subset fun j hj => cadj_lt ((cadj_iff i j).1 hj)
  deg2 i := by
    simp only [cadj_iff]
    rcases i with _ | _ | _ | _ | _ | _ | _ | i
    exacts [⟨1, 5, by simp [nbrs]⟩, ⟨0, 2, by simp [nbrs]⟩, ⟨1, 3, by simp [nbrs]⟩,
      ⟨2, 4, by simp [nbrs]⟩, ⟨3, 5, by simp [nbrs]⟩, ⟨4, 0, by simp [nbrs]⟩,
      ⟨1, 7, by simp [nbrs]⟩, ⟨i + 6, i + 8, by simp⟩]

/-- Adjacency in the concrete graph. -/
@[simp] theorem concrete_adj_iff (a b : ℕ) : concrete.Adj a b ↔ b ∈ nbrs a := cadj_iff a b

theorem concrete_asym (π : ℕ ≃ ℕ) (h : ∀ a b, concrete.Adj a b ↔ concrete.Adj (π a) (π b)) :
    π = Equiv.refl ℕ :=
  nbrs_asym π fun a b hab => (concrete_adj_iff _ _).1 ((h a b).1 ((concrete_adj_iff _ _).2 hab))

end TopologyByExample.OpenProblems.Solutions.TbeOp6221
