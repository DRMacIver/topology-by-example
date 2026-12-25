/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.PerfectFilter
public import TopologyByExample.Axioms.ProperForcingAxiom
import Mathlib.Data.Nat.Pairing
import Mathlib.Data.Set.Countable
import Mathlib.Topology.Bases

/-!
# A partial order for closed threads

Let `f : X → ω₁` be a continuous unbounded map such that the preimages of the initial segments are
compact and have countable bases. We define a partial order whose conditions consist of a closed
bounded set on which `f` is injective, and of countably many promises. A promise is a set `D` which
meets all sets of a fixed maximal filter, together with a neighbourhood `v x` for each `x ∈ D`. When
the closed set is extended by a set `N` of new points, then the set of all `x ∈ D` with `N ⊆ v x`
still has to meet all sets of the filter.

The partial order is proper. In fact below each condition and for countably many dense sets there is
a condition which extends an element of each of the dense sets. The definition and the proof are
those of T. Eisworth and P. Nyikos, *First countable, countably compact spaces and the continuum
hypothesis*, with small changes.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter Order

namespace TopologyByExample.OpenProblems.Resolved.ThreadPFA

open TopologyByExample.SetTheory

variable {X : Type}

/-- A set of points together with neighbourhoods of its points. -/
abbrev Promise (X : Type) : Type := Set X × (X → Set X)

/-- The points whose neighbourhoods contain the given set. -/
def cut (φ : Promise X) (N : Set X) : Promise X := ({x ∈ φ.1 | N ⊆ φ.2 x}, φ.2)

theorem cut_empty (φ : Promise X) : cut φ ∅ = φ :=
  Prod.ext (Set.ext fun _ ↦ ⟨fun h ↦ h.1, fun h ↦ ⟨h, empty_subset _⟩⟩) rfl

theorem cut_cut (φ : Promise X) (N N' : Set X) : cut (cut φ N) N' = cut φ (N ∪ N') :=
  Prod.ext (Set.ext fun _ ↦ ⟨fun h ↦ ⟨h.1.1, union_subset h.1.2 h.2⟩,
    fun h ↦ ⟨⟨h.1, subset_union_left.trans h.2⟩, subset_union_right.trans h.2⟩⟩) rfl

variable [TopologicalSpace X]

/-- The set is large and the neighbourhoods are open. -/
def IsPromise (F : Set (Set X)) (φ : Promise X) : Prop :=
  Pos F φ.1 ∧ ∀ x ∈ φ.1, IsOpen (φ.2 x) ∧ x ∈ φ.2 x

/-- A bounded closed set on which the map is injective, with countably many promises. -/
structure Cond (f : X → OmegaOne) (F : Set (Set X)) where
  /-- The closed set. -/
  K : Set X
  /-- The promises. -/
  P : Set (Promise X)
  closed : IsClosed K
  bdd : ∃ α, ∀ x ∈ K, f x ≤ α
  inj : InjOn f K
  countable : P.Countable
  prom : ∀ φ ∈ P, IsPromise F φ

variable {f : X → OmegaOne} {F : Set (Set X)}

omit [TopologicalSpace X] in
theorem diff_union {A B C : Set X} (h : A ⊆ B) (h' : B ⊆ C) : B \ A ∪ C \ B = C \ A := by
  ext x
  constructor
  · rintro (h1 | h1)
    · exact ⟨h' h1.1, h1.2⟩
    · exact ⟨h1.1, fun h2 ↦ h1.2 (h h2)⟩
  · intro h1
    by_cases h2 : x ∈ B
    · exact .inl ⟨h2, h1.2⟩
    · exact .inr ⟨h1.1, h2⟩

/-- A stronger condition has more points, which have larger values, and it keeps the promises. -/
instance : Preorder (Cond f F) where
  le p q := p.K ⊆ q.K ∧ (∀ x ∈ q.K \ p.K, ∀ y ∈ p.K, f y < f x) ∧
    ∀ φ ∈ p.P, cut φ (q.K \ p.K) ∈ q.P
  le_refl p := ⟨subset_rfl, fun x hx ↦ (hx.2 hx.1).elim, fun φ hφ ↦ by
    rwa [Set.sdiff_self, cut_empty]⟩
  le_trans p q r h h' := by
    refine ⟨h.1.trans h'.1, fun x hx y hy ↦ ?_, fun φ hφ ↦ ?_⟩
    · by_cases hxq : x ∈ q.K
      · exact h.2.1 x ⟨hxq, hx.2⟩ y hy
      · exact h'.2.1 x ⟨hx.1, hxq⟩ y (h.1 hy)
    · have h1 := h'.2.2 _ (h.2.2 φ hφ)
      rwa [cut_cut, diff_union h.1 h'.1] at h1

theorem Cond.le_def {p q : Cond f F} : p ≤ q ↔ p.K ⊆ q.K ∧
    (∀ x ∈ q.K \ p.K, ∀ y ∈ p.K, f y < f x) ∧ ∀ φ ∈ p.P, cut φ (q.K \ p.K) ∈ q.P := Iff.rfl

instance : Nonempty (Cond f F) :=
  ⟨⟨∅, ∅, isClosed_empty, ⟨⊥, fun _ h ↦ h.elim⟩, injOn_empty f, countable_empty,
    fun _ h ↦ h.elim⟩⟩

theorem IsPromise.cut {φ : Promise X} (h : IsPromise F φ) {N : Set X}
    (hN : Pos F {x ∈ φ.1 | N ⊆ φ.2 x}) : IsPromise F (cut φ N) :=
  ⟨hN, fun x hx ↦ h.2 x hx.1⟩

/-- A condition can be extended by a point with a large value. -/
theorem Cond.exists_ge [T1Space X] (hF : Big f F) (h : Layered f) (p : Cond f F) (α : OmegaOne) :
    ∃ q, p ≤ q ∧ ∃ x ∈ q.K, α < f x := by
  have h1 : ∀ φ : Promise X, ∃ A ∈ F, φ ∈ p.P → ∀ z ∈ A, Pos F {x ∈ φ.1 | z ∈ φ.2 x} := by
    intro φ
    by_cases hφ : φ ∈ p.P
    · obtain ⟨A, hA, h2⟩ := (p.prom φ hφ).1.exists_good hF h (p.prom φ hφ).2
      exact ⟨A, hA, fun _ ↦ h2⟩
    · exact ⟨_, hF.univ, fun h ↦ (hφ h).elim⟩
  choose A hA hA' using h1
  obtain ⟨β, hβ⟩ := p.bdd
  obtain ⟨z, hz, hzα⟩ := hF.unb _ (hF.sInter h (p.countable.image A) (by
    rintro _ ⟨φ, -, rfl⟩
    exact hA φ)) (α ⊔ β)
  have h2 : ∀ y ∈ p.K, f y < f z := fun y hy ↦ ((hβ y hy).trans le_sup_right).trans_lt hzα
  have h3 : z ∉ p.K := fun h ↦ lt_irrefl _ (h2 z h)
  have h4 : insert z p.K \ p.K = {z} := by
    ext y
    constructor
    · rintro ⟨rfl | hy, hy'⟩
      · rfl
      · exact (hy' hy).elim
    · rintro rfl
      exact ⟨mem_insert _ _, h3⟩
  refine ⟨⟨insert z p.K, (fun φ ↦ cut φ {z}) '' p.P, ?_, ⟨f z, ?_⟩, ?_, p.countable.image _, ?_⟩,
    ⟨subset_insert _ _, ?_, ?_⟩, z, mem_insert _ _, le_sup_left.trans_lt hzα⟩
  · exact isClosed_singleton.union p.closed
  · rintro y (rfl | hy)
    · exact le_rfl
    · exact (h2 y hy).le
  · refine (injOn_insert h3).2 ⟨p.inj, ?_⟩
    rintro ⟨y, hy, h5⟩
    exact (h2 y hy).ne h5
  · rintro _ ⟨φ, hφ, rfl⟩
    refine (p.prom φ hφ).cut ((hA' φ hφ z (hz _ ⟨φ, hφ, rfl⟩)).mono fun x hx ↦ ?_)
    exact ⟨hx.1, singleton_subset_iff.2 hx.2⟩
  · intro x hx y hy
    obtain rfl : x = z := h4.subset hx
    exact h2 y hy
  · intro φ hφ
    change cut φ (insert z p.K \ p.K) ∈ _
    rw [h4]
    exact ⟨φ, hφ, rfl⟩

/-- For most points `z` there are extensions in the dense set with new points only near `z`. -/
theorem Cond.exists_near (hF : Big f F) (p : Cond f F) {D : Set (Cond f F)} (hD : IsCofinal D) :
    ∃ A ∈ F, ∀ z ∈ A, ∀ V, IsOpen V → z ∈ V → ∃ q ∈ D, p ≤ q ∧ q.K \ p.K ⊆ V := by
  let S : Set X := {z | ∃ V, IsOpen V ∧ z ∈ V ∧ ¬ ∃ q ∈ D, p ≤ q ∧ q.K \ p.K ⊆ V}
  by_cases hS : Pos F S
  · exfalso
    have h1 : ∀ z, ∃ V, z ∈ S → IsOpen V ∧ z ∈ V ∧ ¬ ∃ q ∈ D, p ≤ q ∧ q.K \ p.K ⊆ V := by
      intro z
      by_cases hz : z ∈ S
      · obtain ⟨V, hV⟩ := hz
        exact ⟨V, fun _ ↦ hV⟩
      · exact ⟨∅, fun h ↦ (hz h).elim⟩
    choose v hv using h1
    let p' : Cond f F := ⟨p.K, insert (S, v) p.P, p.closed, p.bdd, p.inj, p.countable.insert _, by
      rintro φ (rfl | hφ)
      · exact ⟨hS, fun x hx ↦ ⟨(hv x hx).1, (hv x hx).2.1⟩⟩
      · exact p.prom φ hφ⟩
    have hp : p ≤ p' := ⟨subset_rfl, fun x hx ↦ (hx.2 hx.1).elim, fun φ hφ ↦ by
      change cut φ (p.K \ p.K) ∈ insert (S, v) p.P
      rw [Set.sdiff_self, cut_empty]
      exact .inr hφ⟩
    obtain ⟨q, hq, hpq⟩ := hD p'
    have h2 := (q.prom _ (hpq.2.2 _ (mem_insert _ _))).1
    obtain ⟨z, -, hz, hz'⟩ := h2 _ hF.univ
    exact (hv z hz).2.2 ⟨q, hq, hp.trans hpq, hz'⟩
  · simp only [Pos, not_forall, not_nonempty_iff_eq_empty] at hS
    obtain ⟨A, hA, h1⟩ := hS
    refine ⟨A, hA, fun z hz V hV hzV ↦ ?_⟩
    by_contra h2
    exact notMem_empty z (h1 ▸ ⟨hz, V, hV, hzV, h2⟩)

/-- An increasing sequence of conditions whose new points converge has an upper bound, if the
promises are kept in the limit. -/
theorem Cond.exists_limit [T2Space X] {p : ℕ → Cond f F} (hp : Monotone p) {x : X}
    (h1 : ∀ n, ∀ y ∈ (p n).K, f y < f x)
    (h2 : ∀ O, IsOpen O → x ∈ O → ∃ m, ∀ j ≥ m, (p j).K \ (p m).K ⊆ O)
    (h3 : ∀ n, ∀ φ ∈ (p n).P, ∃ m ≥ n, ∃ O, x ∈ O ∧ (∀ j ≥ m, (p j).K \ (p m).K ⊆ O) ∧
      Pos F {y ∈ φ.1 | (p m).K \ (p n).K ⊆ φ.2 y ∧ O ⊆ φ.2 y}) : ∃ q, ∀ n, p n ≤ q := by
  let K : Set X := insert x (⋃ n, (p n).K)
  have hK : IsClosed K := by
    refine isOpen_compl_iff.1 (isOpen_iff_mem_nhds.2 fun y hy ↦ ?_)
    have hyx : y ≠ x := fun h ↦ hy (.inl h)
    obtain ⟨U, V, hU, hV, hyU, hxV, hUV⟩ := t2_separation hyx
    obtain ⟨m, hm⟩ := h2 V hV hxV
    have hym : y ∉ (p m).K := fun h ↦ hy (.inr (mem_iUnion.2 ⟨m, h⟩))
    filter_upwards [hU.mem_nhds hyU, (p m).closed.isOpen_compl.mem_nhds hym] with z hz hz'
    rintro (rfl | hzK)
    · exact disjoint_left.1 hUV hz hxV
    · obtain ⟨n, hn⟩ := mem_iUnion.1 hzK
      refine disjoint_left.1 hUV hz (hm (n ⊔ m) le_sup_right ⟨?_, hz'⟩)
      exact (hp le_sup_left).1 hn
  have hinj : InjOn f K := by
    have h4 : ∀ y ∈ ⋃ n, (p n).K, f y < f x := fun y hy ↦
      let ⟨n, hn⟩ := mem_iUnion.1 hy
      h1 n y hn
    refine (injOn_insert fun h ↦ lt_irrefl _ (h4 x h)).2 ⟨?_, ?_⟩
    · intro y hy z hz hyz
      obtain ⟨n, hn⟩ := mem_iUnion.1 hy
      obtain ⟨m, hm⟩ := mem_iUnion.1 hz
      exact (p (n ⊔ m)).inj ((hp le_sup_left).1 hn) ((hp le_sup_right).1 hm) hyz
    · rintro ⟨y, hy, h5⟩
      exact (h4 y hy).ne h5
  refine ⟨⟨K, ⋃ n, (fun φ ↦ cut φ (K \ (p n).K)) '' (p n).P, hK, ⟨f x, ?_⟩, hinj,
    countable_iUnion fun n ↦ (p n).countable.image _, ?_⟩, fun n ↦ ⟨?_, ?_, fun φ hφ ↦ ?_⟩⟩
  · rintro y (rfl | hy)
    · exact le_rfl
    · obtain ⟨n, hn⟩ := mem_iUnion.1 hy
      exact (h1 n y hn).le
  · intro ψ hψ
    obtain ⟨n, φ, hφ, rfl⟩ := mem_iUnion.1 hψ
    obtain ⟨m, hmn, O, hxO, hO, h4⟩ := h3 n φ hφ
    refine ((p n).prom φ hφ).cut (h4.mono fun y hy ↦ ⟨hy.1, ?_⟩)
    rintro z ⟨rfl | hz, hzn⟩
    · exact hy.2.2 hxO
    · obtain ⟨j, hj⟩ := mem_iUnion.1 hz
      by_cases hzm : z ∈ (p m).K
      · exact hy.2.1 ⟨hzm, hzn⟩
      · exact hy.2.2 (hO (j ⊔ m) le_sup_right ⟨(hp le_sup_left).1 hj, hzm⟩)
  · exact fun y hy ↦ .inr (mem_iUnion.2 ⟨n, hy⟩)
  · rintro y ⟨rfl | hy, hyn⟩ z hz
    · exact h1 n z hz
    · obtain ⟨j, hj⟩ := mem_iUnion.1 hy
      exact (hp (le_sup_left : n ≤ n ⊔ j)).2.1 y ⟨(hp le_sup_right).1 hj, hyn⟩ z hz
  · exact mem_iUnion.2 ⟨n, φ, hφ, rfl⟩

end TopologyByExample.OpenProblems.Resolved.ThreadPFA
