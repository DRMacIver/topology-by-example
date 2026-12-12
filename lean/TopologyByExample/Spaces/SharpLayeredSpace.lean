/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.Order.UpperLowerSetTopology
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.ConnectednessExtremes
import Mathlib.Topology.Order.UpperLowerSetTopology

/-!
# A uniquely homogeneous T₀ space with nonabelian homeomorphism group

Place eight points indexed by ℤ/8 at each integer level. The point `(n + 1, j)` covers
`(n, i)` when `i + j ∈ {0, 1, 2, 4}` modulo eight. All points separated by at least
two levels are comparable. Give the resulting partial order the topology of upper sets.

The level shift and the rotations that alternate direction between even and odd levels
act transitively. They do not commute. To prove uniqueness, it suffices to show that
the stabilizer of the origin is trivial. Two points on the same level always have a
common cover, so every automorphism fixing the origin preserves integer levels. On
two consecutive levels the incidence relation recovers adjacency in the eight-cycle
with step three: two vertices have a unique common neighbor exactly at difference ±3.
An automorphism fixing zero on one side must therefore preserve or reverse the cycle.
The set of neighbors of zero on the other side excludes reversal. The incidence
relation then fixes the entire second level. This propagates in both directions.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
The additional profile results were written by Codex (OpenAI's AI model) working
under the direction of David R. MacIver, who reviews them and is responsible for them.
-/
@[expose] public section

open Topology TopologicalSpace Set Function

namespace TopologyByExample.Spaces.SharpLayeredSpace

/-- Eight-element cyclic coordinate `ℤ / 8ℤ` on each level. -/
public abbrev C := Fin 8
/-- Incidence relation between consecutive levels in the sharp layered space. -/
public def E (i j : C) : Prop := i + j = 0 ∨ i + j = 1 ∨ i + j = 2 ∨ i + j = 4
private instance (i j : C) : Decidable (E i j) := by unfold E; infer_instance

private theorem E_comm (i j : C) : E i j ↔ E j i := by unfold E; rw [add_comm]

/-- Recognize the edges of an eight-cycle by counting common neighbors. -/
private theorem diff_color : ∀ i j : C,
    (∃! k : C, E i k ∧ E j k) ↔ j = i + 3 ∨ j = i - 3 := by unfold ExistsUnique; decide

/-- Fixing zero on one side of the bipartite incidence graph fixes both sides. -/
private theorem rigid {p q : C → C} (hp : Injective p) (hq : Bijective q)
    (he : ∀ i j, E (p i) (q j) ↔ E i j) (h₀ : p 0 = 0) : (∀ i, p i = i) ∧ ∀ i, q i = i := by
  have step (i j : C) (h : j = i + 3 ∨ j = i - 3) : p j = p i + 3 ∨ p j = p i - 3 := by
    obtain ⟨w, hw, hu⟩ := (diff_color i j).mpr h
    apply (diff_color _ _).mp
    refine ⟨q w, ⟨(he ..).mpr hw.1, (he ..).mpr hw.2⟩, ?_⟩
    intro k hk
    obtain ⟨l, rfl⟩ := hq.surjective k
    exact congrArg q (hu l ⟨(he ..).mp hk.1, (he ..).mp hk.2⟩)
  have next (a b c : C) (h : b = a + 3) (h' : c = b + 3) (ε : C)
      (hn : ε = 1 ∨ ε = -1) (ha : p a = ε * a) (hb : p b = ε * b) : p c = ε * c := by
    have hs := step b c (Or.inl h')
    have hne : p c ≠ p a := fun heq => by
      have := hp heq
      have h3 : ∀ a b c : C, b = a + 3 → c = b + 3 → c ≠ a := by decide
      exact h3 _ _ _ h h' this
    rw [hb] at hs
    rw [ha] at hne
    have test : ∀ (a b c ε v : C), b = a + 3 → c = b + 3 → (ε = 1 ∨ ε = -1) →
        (v = ε * b + 3 ∨ v = ε * b - 3) → v ≠ ε * a → v = ε * c := by decide
    exact test _ _ _ _ _ h h' hn hs hne
  obtain ⟨ε, hε, hp3⟩ : ∃ ε : C, (ε = 1 ∨ ε = -1) ∧ p 3 = ε * 3 := by
    have hh := step 0 3 (Or.inl rfl)
    rw [h₀] at hh
    rcases hh with hh | hh
    · exact ⟨1, Or.inl rfl, by simpa using hh⟩
    · exact ⟨-1, Or.inr rfl, by simpa using hh⟩
  have h0 : p 0 = ε * 0 := by simpa using h₀
  have h6 := next 0 3 6 rfl rfl ε hε h0 hp3
  have h1 := next 3 6 1 rfl rfl ε hε hp3 h6
  have h4 := next 6 1 4 rfl rfl ε hε h6 h1
  have h7 := next 1 4 7 rfl rfl ε hε h1 h4
  have h2 := next 4 7 2 rfl rfl ε hε h4 h7
  have h5 := next 7 2 5 rfl rfl ε hε h7 h2
  have hpε (i : C) : p i = ε * i := by fin_cases i <;> assumption
  have hpi (i : C) : p i = i := by
    rcases hε with rfl | rfl
    · simpa using hpε i
    · exfalso
      have impossible : ∀ j : C, ¬ ∀ t : C, E (-t) j ↔ E t 0 := by decide
      apply impossible (q 0)
      intro t
      simpa [hpε] using he t 0
  refine ⟨hpi, fun j => ?_⟩
  have sep : ∀ a b : C, (∀ t : C, E t a ↔ E t b) → a = b := by decide
  exact sep _ _ (fun t => by simpa only [hpi] using he t j)


/-- The sharp layered space: integer levels of `ℤ/8` with an upper-set order topology. -/
public structure X where
  /-- Integer level index. -/
  n : ℤ
  /-- Cyclic coordinate in `ℤ / 8ℤ`. -/
  i : C
  deriving DecidableEq

private theorem extX {x y : X} (h : x.n = y.n) (h' : x.i = y.i) : x = y := by
  cases x
  cases y
  simp_all

public instance : PartialOrder X where
  le x y := x = y ∨ (y.n = x.n + 1 ∧ E x.i y.i) ∨ x.n + 1 < y.n
  le_refl _ := Or.inl rfl
  le_trans x y z h k := by
    rcases h with rfl | h <;> rcases k with rfl | k
    · exact Or.inl rfl
    · exact Or.inr k
    · exact Or.inr h
    · exact Or.inr (Or.inr (by rcases h with h | h <;> rcases k with k | k <;> omega))
  le_antisymm x y h k := by
    rcases h with h | h
    · exact h
    rcases k with k | k
    · exact k.symm
    rcases h with h | h <;> rcases k with k | k <;> omega

public instance : TopologicalSpace X := Topology.upperSet X
public instance : Topology.IsUpperSet X := ⟨rfl⟩

private theorem mono_of_homeo (f : X ≃ₜ X) : Monotone f := fun _ _ h =>
  Topology.IsUpperSet.specializes_iff_le.mp
    ((Topology.IsUpperSet.specializes_iff_le.mpr h).map f.continuous)

private def Cover (x y : X) : Prop := x ≤ y ∧ x ≠ y ∧
  ∀ z, x ≤ z → z ≤ y → z = x ∨ z = y

private theorem cover_iff (x y : X) : Cover x y ↔ y.n = x.n + 1 ∧ E x.i y.i := by
  constructor
  · rintro ⟨h, hne, hnear⟩
    rcases h with heq | hh | hh
    · exact (hne heq).elim
    · exact hh
    · have common : ∀ i j : C, ∃ k, E i k ∧ E k j := by decide
      obtain ⟨k, hk, hk'⟩ := common x.i y.i
      let z : X := ⟨x.n + 1, k⟩
      have hxz : x ≤ z := Or.inr (Or.inl ⟨rfl, hk⟩)
      have hzy : z ≤ y := by
        by_cases hn : y.n = z.n + 1
        · exact Or.inr (Or.inl ⟨hn, hk'⟩)
        · exact Or.inr (Or.inr (by dsimp [z] at *; omega))
      rcases hnear z hxz hzy with h | h <;> have := congrArg X.n h <;> dsimp [z] at this <;> omega
  · rintro ⟨hn, he⟩
    refine ⟨Or.inr (Or.inl ⟨hn, he⟩), fun h => by have := congrArg X.n h; omega, ?_⟩
    intro z hxz hzy
    rcases hxz with h | h
    · exact Or.inl h.symm
    rcases hzy with h' | h'
    · exact Or.inr h'
    rcases h with h | h <;> rcases h' with h' | h' <;> omega

private theorem map_cover (f : X ≃ₜ X) {x y : X} (h : Cover x y) : Cover (f x) (f y) := by
  refine ⟨mono_of_homeo f h.1, f.injective.ne h.2.1, ?_⟩
  intro z hxz hzy
  have h₁ : x ≤ f.symm z := by simpa using mono_of_homeo f.symm hxz
  have h₂ : f.symm z ≤ y := by simpa using mono_of_homeo f.symm hzy
  rcases h.2.2 _ h₁ h₂ with h | h
  · exact Or.inl (by simpa using congrArg f h)
  · exact Or.inr (by simpa using congrArg f h)

/-- Images of points on one level share a level, because they share an upper cover. -/
private theorem level (f : X ≃ₜ X) (n : ℤ) (i : C) : (f ⟨n, i⟩).n = (f ⟨n, 0⟩).n := by
  have common : ∀ i : C, ∃ j, E i j ∧ E 0 j := by decide
  obtain ⟨j, hij, hj⟩ := common i
  let z : X := ⟨n + 1, j⟩
  have h₁ := ((cover_iff _ _).mp (map_cover f ((cover_iff ⟨n, i⟩ z).mpr ⟨rfl, hij⟩))).1
  have h₂ := ((cover_iff _ _).mp (map_cover f ((cover_iff ⟨n, 0⟩ z).mpr ⟨rfl, hj⟩))).1
  omega

private theorem height (f : X ≃ₜ X) (hf : f ⟨0, 0⟩ = ⟨0, 0⟩) (x : X) : (f x).n = x.n := by
  have add (n : ℤ) : (f ⟨n + 1, 0⟩).n = (f ⟨n, 0⟩).n + 1 := by
    exact ((cover_iff _ _).mp (map_cover f ((cover_iff _ _).mpr ⟨rfl, show E 0 0 by decide⟩))).1
  obtain ⟨n, i⟩ := x
  rw [level f n i]
  change (f ⟨n, 0⟩).n = n
  induction n using Int.inductionOn' with
  | b => exact 0
  | zero => exact congrArg X.n hf
  | succ n _ ih => rw [add, ih]
  | pred n _ ih =>
    have h := add (n - 1)
    simp at h
    omega

private theorem hcard (f : X ≃ₜ X) (hf : f ⟨0, 0⟩ = ⟨0, 0⟩) (n : ℤ) :
    Bijective (fun i : C => (f ⟨n, i⟩).i) := by
  apply Finite.injective_iff_bijective.mp
  intro i j hij
  have hn : (f ⟨n, i⟩).n = (f ⟨n, j⟩).n := (height f hf ⟨n, i⟩).trans (height f hf ⟨n, j⟩).symm
  exact congrArg X.i (f.injective (extX hn hij))

private theorem edges (f : X ≃ₜ X) (hf : f ⟨0, 0⟩ = ⟨0, 0⟩) (n : ℤ) (i j : C) :
    E (f ⟨n, i⟩).i (f ⟨n + 1, j⟩).i ↔ E i j := by
  let a : X := ⟨n, i⟩
  let b : X := ⟨n + 1, j⟩
  change E (f a).i (f b).i ↔ E a.i b.i
  constructor
  · intro h
    have hn : (f b).n = (f a).n + 1 := by rw [height f hf _, height f hf _]
    have hc := map_cover f.symm ((cover_iff _ _).mpr ⟨hn, h⟩)
    have hc' : Cover a b := by simpa using hc
    exact ((cover_iff _ _).mp hc').2
  · intro h
    exact ((cover_iff _ _).mp (map_cover f ((cover_iff a b).mpr ⟨rfl, h⟩))).2

/-- A point stabilizer is trivial. Start at zero and propagate to each neighboring level. -/
private theorem fixes (f : X ≃ₜ X) (hf : f ⟨0, 0⟩ = ⟨0, 0⟩) : ∀ x, f x = x := by
  rintro ⟨n, i⟩
  apply extX (height f hf _)
  suffices H : ∀ i : C, (f ⟨n, i⟩).i = i from H i
  induction n using Int.inductionOn' with
  | b => exact 0
  | zero => exact (rigid (hcard f hf 0).injective (hcard f hf 1) (edges f hf 0)
      (congrArg X.i hf)).1
  | succ n _ hn => exact (rigid (hcard f hf n).injective (hcard f hf (n + 1))
      (edges f hf n) (hn 0)).2
  | pred n _ hn =>
    have he (i j : C) : E (f ⟨n, i⟩).i (f ⟨n - 1, j⟩).i ↔ E i j := by
      rw [E_comm (f ⟨n, i⟩).i _, E_comm i]
      simpa using edges f hf (n - 1) j i
    exact (rigid (hcard f hf n).injective (hcard f hf (n - 1)) he (hn 0)).2

private theorem cont_of_mono {f : X → X} (hf : Monotone f) : Continuous f :=
  continuous_def.mpr fun _ hu => Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
    ((Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hu).preimage hf)

private def shiftF (d : ℤ) (x : X) : X := ⟨x.n + d, x.i⟩

private theorem shift_mono (d : ℤ) : Monotone (shiftF d) := by
  intro a b h
  rcases h with rfl | ⟨h, h'⟩ | h
  · exact le_rfl
  · exact Or.inr (Or.inl ⟨by dsimp [shiftF]; omega, h'⟩)
  · exact Or.inr (Or.inr (by dsimp [shiftF]; omega))

private def shift (d : ℤ) : X ≃ₜ X where
  toFun := shiftF d
  invFun := shiftF (-d)
  left_inv x := extX (by simp [shiftF]) rfl
  right_inv x := extX (by simp [shiftF]) rfl
  continuous_toFun := cont_of_mono (shift_mono _)
  continuous_invFun := cont_of_mono (shift_mono _)

private def twistF (d : C) (x : X) : X := ⟨x.n, x.i + if Even x.n then d else -d⟩

private theorem twist_mono (d : C) : Monotone (twistF d) := by
  intro x y h
  rcases h with rfl | ⟨hn, h'⟩ | h
  · exact le_rfl
  · refine Or.inr (Or.inl ⟨hn, ?_⟩)
    have hh : (twistF d x).i + (twistF d y).i = x.i + y.i := by
      dsimp [twistF]
      simp only [hn, Int.even_add_one]
      by_cases h : Even x.n <;> simp [h] <;> abel
    simpa only [E, hh] using h'
  · exact Or.inr (Or.inr h)

private def twist (d : C) : X ≃ₜ X where
  toFun := twistF d
  invFun := twistF (-d)
  left_inv x := extX rfl (by by_cases h : Even x.n <;> simp [twistF, h])
  right_inv x := extX rfl (by by_cases h : Even x.n <;> simp [twistF, h])
  continuous_toFun := cont_of_mono (twist_mono _)
  continuous_invFun := cont_of_mono (twist_mono _)

private def base := (⟨0, 0⟩ : X)
private def visit (x : X) : X ≃ₜ X := (twist x.i).trans (shift x.n)

private theorem visit_base (x : X) : visit x base = x := by
  apply extX <;> simp [visit, base, twist, shift, twistF, shiftF]

/-- The sharp layered space is uniquely homogeneous. -/
public theorem unique : UniquelyHomogeneousSpace X := by
  refine ⟨fun x y => ⟨(visit x).symm.trans (visit y), ?_, ?_⟩⟩
  · change visit y ((visit x).symm x) = y
    have hh : (visit x).symm x = base := (visit x).symm_apply_eq.mpr (visit_base x).symm
    rw [hh, visit_base]
  · intro g hg
    let f := ((visit x).trans g).trans (visit y).symm
    have hf : f base = base := by
      change (visit y).symm (g (visit x base)) = base
      rw [visit_base, hg]
      exact (visit y).symm_apply_eq.mpr (visit_base y).symm
    apply Homeomorph.ext
    intro z
    have h := fixes f hf ((visit x).symm z)
    simpa [f] using congrArg (visit y) h

/-- The homeomorphism group of the sharp layered space is nonabelian. -/
public theorem noncomm : ¬ AbelianHomeomorphismGroup X := by
  intro h
  have he := congrArg (fun g : X ≃ₜ X => (g base).i) (h.out (shift 1) (twist 1))
  exact (by decide : (7 : C) ≠ 1) he

/-- The sharp layered space is `T₀`. -/
public theorem t0Space : T0Space X :=
  (t0Space_iff_inseparable _).2 fun _ _ hab ↦
    le_antisymm (Topology.IsUpperSet.specializes_iff_le.mp hab.symm.specializes)
      (Topology.IsUpperSet.specializes_iff_le.mp hab.specializes)

/-- There are just eight points on each integer level. -/
public theorem countable : Countable X :=
  Injective.countable (f := fun x : X ↦ (x.n, x.i)) fun _ _ h ↦
    extX (congrArg Prod.fst h) (congrArg Prod.snd h)

/-- Any two nonempty open sets contain all points of each sufficiently high level. -/
public theorem hyperconnected : PreirreducibleSpace X where
  isPreirreducible_univ := by
    rintro U V hu hv ⟨x, -, hx⟩ ⟨y, -, hy⟩
    let z : X := ⟨max x.n y.n + 2, 0⟩
    refine ⟨z, trivial, Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hu ?_ hx,
      Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hv ?_ hy⟩
    · exact Or.inr (Or.inr (by dsimp [z]; omega))
    exact Or.inr (Or.inr (by dsimp [z]; omega))

/-- Any two points have a common lower bound two levels below the lower one. -/
public theorem ultraconnected : UltraconnectedSpace X := by
  apply ultraconnectedSpace_iff_exists_specializes.mpr
  intro x y
  let z : X := ⟨min x.n y.n - 2, 0⟩
  refine ⟨z, ?_, ?_⟩ <;> apply Topology.IsUpperSet.specializes_iff_le.mpr <;>
    exact Or.inr (Or.inr (by dsimp [z]; omega))

/-- The upward shift specialises to the identity but its inverse does not. -/
public theorem not_compactOpenHomeoGroup : ¬ CompactOpenHomeoGroup X := by
  intro h
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  have hi : IsInducing (Homeomorph.toContinuousMap : (X ≃ₜ X) → C(X, X)) := ⟨rfl⟩
  have hs : shift 2 ⤳ Homeomorph.refl X := by
    rw [← hi.specializes_iff, ← ContinuousMap.specializes_coe, specializes_pi]
    intro z
    change shift 2 z ⤳ z
    exact Topology.IsUpperSet.specializes_iff_le.mpr (Or.inr (Or.inr
      (show z.n + 1 < z.n + 2 by omega)))
  have he := hs.map h.continuous_symm
  rw [← hi.specializes_iff, ← ContinuousMap.specializes_coe, specializes_pi] at he
  have hb : base ≤ (shift 2).symm base := Topology.IsUpperSet.specializes_iff_le.mp (he base)
  rcases hb with hh | ⟨hh, -⟩ | hh
  · exact (by decide : (0 : ℤ) ≠ -2) (congrArg X.n hh)
  · exact (by decide : (-2 : ℤ) ≠ 0 + 1) hh
  exact (by decide : ¬(0 : ℤ) + 1 < -2) hh

end TopologyByExample.Spaces.SharpLayeredSpace
