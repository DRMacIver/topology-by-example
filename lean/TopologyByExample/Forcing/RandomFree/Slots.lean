/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations

/-!
# Disjoint finite assignments of probability bounds

A slot is a natural number indexing a probability bound. A promise
exempts a set of points and reserves an initial segment of the slots.
Assignments on successive pieces can be combined when they use
disjoint intervals of slots.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomFree

open TransitiveModel

variable {s r t a d k m : ZFSet.{u}}

/-- Points of `s` outside `t` can use distinct slots in `[k,m)` avoiding `d`. -/
@[expose] def Fits (s d t k m : ZFSet.{u}) : Prop :=
  ∃ f : ZFSet.{u} → ℕ, ∀ x ∈ s, x ∉ t → k ⊆ zfNat (f x) ∧ zfNat (f x) ∈ m ∧
    ZFSet.pair x (zfNat (f x)) ∉ d ∧ ∀ y ∈ s, y ∉ t → f x = f y → x = y

/-- Any finite set admits an injection into a tail of the natural numbers. -/
theorem slots (hs : {x | x ∈ s}.Finite) (hk : k ∈ ZFSet.omega) :
    ∃ f : ZFSet.{u} → ℕ, (∀ x ∈ s, k ⊆ zfNat (f x)) ∧ Set.InjOn f {x | x ∈ s} := by
  classical
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hk
  have := hs.countable.to_subtype
  obtain ⟨g, hg⟩ := Countable.exists_injective_nat {x | x ∈ s}
  let f (x : ZFSet.{u}) := if h : x ∈ s then n + g ⟨x, h⟩ else n
  refine ⟨f, fun x hx ↦ zfNat_subset_iff.mpr ?_, ?_⟩
  · simp [f, hx]
  · intro x hx y hy he
    rw [show f x = n + g ⟨x, hx⟩ from dite_eq_left hx,
      show f y = n + g ⟨y, hy⟩ from dite_eq_left hy] at he
    exact congrArg Subtype.val (hg (Nat.add_left_cancel he))

/-- Restrict an assignment to fewer points. -/
theorem Fits.mono (h : Fits s d t k m) (hr : r ⊆ s) : Fits r d t k m := by
  obtain ⟨f, hf⟩ := h
  refine ⟨f, fun x hx ht ↦ ?_⟩
  obtain ⟨hl, hu, hn, hi⟩ := hf x (hr hx) ht
  exact ⟨hl, hu, hn, fun y hy ↦ hi y (hr hy)⟩

/-- Every assignment on finitely many points fits below some natural number. -/
theorem Fits.bounded (h : Fits s d t k ZFSet.omega) (hs : {x | x ∈ s}.Finite)
    (hk : k ∈ ZFSet.omega) : ∃ m ∈ ZFSet.omega, k ⊆ m ∧ Fits s d t k m := by
  obtain ⟨f, hf⟩ := h
  obtain ⟨m, hm, h⟩ := exists_omega_bound_finite
    ((hs.image (fun x ↦ zfNat (f x))).insert k) fun x hx ↦ by
      rcases hx with rfl | ⟨y, -, rfl⟩
      · exact hk
      · exact zfNat_mem_omega _
  refine ⟨m, hm, (isOrdinal_omega.mem hm).isTransitive _ (h k (.inl rfl)),
    f, fun x hx ht ↦ ?_⟩
  obtain ⟨hl, -, hn, hi⟩ := hf x hx ht
  exact ⟨hl, h _ (.inr ⟨x, hx, rfl⟩), hn, hi⟩

/-- An assignment valid below a cutoff remains valid below any larger cutoff. -/
theorem Fits.widen {n : ZFSet.{u}} (h : Fits s d t k m) (hm : m ⊆ n) : Fits s d t k n := by
  obtain ⟨f, hf⟩ := h
  refine ⟨f, fun x hx ht ↦ ?_⟩
  obtain ⟨hl, hu, hn, hi⟩ := hf x hx ht
  exact ⟨hl, hm hu, hn, hi⟩

/-- Combine an early assignment with a later one, allowing the shared root to be exempt. -/
theorem Fits.union (h : Fits s d t k m) (h' : Fits r d a m ZFSet.omega) (ha : a ⊆ s)
    (hk : k ⊆ m) : Fits (s ∪ r) d t k ZFSet.omega := by
  classical
  obtain ⟨f, hf⟩ := h
  obtain ⟨g, hg⟩ := h'
  have new {x} (hx : x ∈ s ∪ r) (h : x ∉ s) : x ∈ r ∧ x ∉ a :=
    ⟨(ZFSet.mem_union.mp hx).resolve_left h, fun ha' ↦ h (ha ha')⟩
  have disj {x y} (hx : x ∈ s) (ht : x ∉ t) (hy : y ∈ s ∪ r) (h : y ∉ s) :
      f x ≠ g y := by
    obtain ⟨hy, ha⟩ := new hy h
    intro he
    exact ZFSet.mem_irrefl _ ((hg y hy ha).1 (he ▸ (hf x hx ht).2.1))
  refine ⟨fun x ↦ if x ∈ s then f x else g x, fun x hx ht ↦ ?_⟩
  by_cases hxs : x ∈ s
  · simp only [ite_eq_left hxs]
    obtain ⟨hl, -, hn, hi⟩ := hf x hxs ht
    refine ⟨hl, zfNat_mem_omega _, hn, fun y hy hyt he ↦ ?_⟩
    split at he
    · next h => exact hi y h hyt he
    · next h => exact (disj hxs ht hy h he).elim
  · simp only [ite_eq_right hxs]
    obtain ⟨hxr, hxa⟩ := new hx hxs
    obtain ⟨hl, hu, hn, hi⟩ := hg x hxr hxa
    refine ⟨fun _ h ↦ hl (hk h), hu, hn, fun y hy hyt he ↦ ?_⟩
    split at he
    · next h => exact (disj h hyt hx hxs he.symm).elim
    · next h => exact hi y (new hy h).1 (new hy h).2 he

/-- Points outside the support of a promise can always be assigned fresh slots. -/
theorem Fits.extend (h : Fits s d t k ZFSet.omega) (hs : {x | x ∈ s}.Finite)
    (hr : {x | x ∈ r}.Finite) (hk : k ∈ ZFSet.omega)
    (hout : ∀ x ∈ r, x ∉ s → ∀ n ∈ ZFSet.omega, ZFSet.pair x n ∉ d) :
    Fits (s ∪ r) d t k ZFSet.omega := by
  obtain ⟨m, hm, hkm, h⟩ := h.bounded hs hk
  obtain ⟨g, hg, hi⟩ := slots hr hm
  exact h.union (a := s) ⟨g, fun x hx ht ↦ ⟨hg x hx, zfNat_mem_omega _,
    hout x hx ht _ (zfNat_mem_omega _), fun _ hy _ he ↦ hi hx hy he⟩⟩ (fun _ h ↦ h) hkm

/-- An assignment can be certified by a finite relation in the model.
Only the uniqueness of the point using a given slot is needed. -/
theorem fits_iff {V : Set ZFSet.{u}} [TransitiveModel V] {W : ZFSet.{u}}
    (hw : W ∈ V) (hs : s ∈ finSubsetsIn V W) :
    Fits s d t k m ↔ ∃ G ∈ finSubsetsIn V (ZFSet.prod W ZFSet.omega),
      ∀ x ∈ s, x ∉ t → ∃ n ∈ ZFSet.omega, k ⊆ n ∧ n ∈ m ∧ ZFSet.pair x n ∉ d ∧
        ZFSet.pair x n ∈ G ∧ ∀ y ∈ s, y ∉ t → ZFSet.pair y n ∈ G → x = y := by
  classical
  constructor
  · rintro ⟨f, hf⟩
    obtain ⟨G, hg, h⟩ := exists_mem_finSubsetsIn (prod_mem hw omega_mem)
      ((finite_of_mem_finSubsetsIn hw hs).image (fun x ↦ ZFSet.pair x (zfNat (f x))))
      fun _ ⟨x, hx, he⟩ ↦ he ▸ ZFSet.pair_mem_prod.mpr
        ⟨subset_of_mem_finSubsetsIn hw hs hx, zfNat_mem_omega _⟩
    refine ⟨G, hg, fun x hx ht ↦ ?_⟩
    obtain ⟨hl, hu, hn, hi⟩ := hf x hx ht
    refine ⟨_, zfNat_mem_omega _, hl, hu, hn, (h _).mpr ⟨x, hx, rfl⟩, fun y hy hyt hyG ↦ ?_⟩
    obtain ⟨z, -, he⟩ := (h _).mp hyG
    obtain ⟨rfl, hslot⟩ := ZFSet.pair_inj.mp he
    exact hi _ hy hyt (zfNat_injective hslot.symm)
  · rintro ⟨G, -, h⟩
    have hex (x) (hx : x ∈ s) (ht : x ∉ t) : ∃ n : ℕ, k ⊆ zfNat n ∧ zfNat n ∈ m ∧
        ZFSet.pair x (zfNat n) ∉ d ∧ ZFSet.pair x (zfNat n) ∈ G ∧
        ∀ y ∈ s, y ∉ t → ZFSet.pair y (zfNat n) ∈ G → x = y := by
      obtain ⟨n, hn, h⟩ := h x hx ht
      obtain ⟨a, rfl⟩ := mem_omega_iff.mp hn
      exact ⟨a, h⟩
    choose! f hf using hex
    refine ⟨f, fun x hx ht ↦ ?_⟩
    obtain ⟨hl, hu, hn, -, hi⟩ := hf x hx ht
    exact ⟨hl, hu, hn, fun y hy hyt he ↦ hi y hy hyt (he ▸ (hf y hy hyt).2.2.2.1)⟩

end TopologyByExample.Forcing.RandomFree
