/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.MetricSpace.PiNat
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Topology.Baire.LocallyCompactRegular

/-!
# Promises to split sequences of open sets

Subsets of the natural numbers are treated as points of the Cantor space. A promise consists of a
sequence of open subsets of the Cantor space and a partition of the indices into two parts, and a
point keeps the promise if it lies in infinitely many members with index in each part. With the
Baire category theorem we find, below a given set of natural numbers, an infinite subset that keeps
countably many given promises, and we find new promises that countably many given points keep.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.SplitPromises

/-- The points that agree with the indicator of `t` below `k` and with a subset of `A` from `k`
on. -/
def slab (k : ℕ) (t : Finset ℕ) (A : ℕ → Bool) : Set (ℕ → Bool) :=
  {s | (∀ n < k, s n = decide (n ∈ t)) ∧ ∀ n ≥ k, s n = true → A n = true}

/-- A set in the Cantor space is open if and only if it contains with each point all points with a
common initial segment. -/
theorem isOpen_iff_prefix {V : Set (ℕ → Bool)} :
    IsOpen V ↔ ∀ s ∈ V, ∃ l, ∀ s' : ℕ → Bool, (∀ n < l, s' n = s n) → s' ∈ V := by
  rw [(PiNat.isTopologicalBasis_cylinders fun _ ↦ Bool).isOpen_iff]
  refine forall₂_congr fun s _ ↦ ⟨?_, fun ⟨l, hl⟩ ↦ ⟨_, ⟨s, l, rfl⟩, PiNat.self_mem_cylinder s l,
    fun s' hs' ↦ hl s' (PiNat.mem_cylinder_iff.mp hs')⟩⟩
  rintro ⟨_, ⟨y, l, rfl⟩, hs, hV⟩
  refine ⟨l, fun s' hs' ↦ hV (PiNat.mem_cylinder_iff.mpr fun n hn ↦ ?_)⟩
  exact (hs' n hn).trans (PiNat.mem_cylinder_iff.mp hs n hn)

/-- A set that has a member with every given initial segment is dense. -/
theorem dense_of_prefix {V : Set (ℕ → Bool)}
    (h : ∀ (x : ℕ → Bool) (l : ℕ), ∃ y ∈ V, ∀ n < l, y n = x n) : Dense V := by
  refine dense_iff_inter_open.mpr fun W hW ⟨x, hx⟩ ↦ ?_
  obtain ⟨l, hl⟩ := isOpen_iff_prefix.mp hW x hx
  obtain ⟨y, hy, hyx⟩ := h x l
  exact ⟨y, hl y hyx, hy⟩

/-- The sets `A` whose slab meets a given open set form an open set. -/
theorem isOpen_meets {V : Set (ℕ → Bool)} (hV : IsOpen V) (k : ℕ) (t : Finset ℕ) :
    IsOpen {A | (slab k t A ∩ V).Nonempty} := by
  refine isOpen_iff_prefix.mpr ?_
  rintro A ⟨s, hs, hsV⟩
  obtain ⟨l, hl⟩ := isOpen_iff_prefix.mp hV s hsV
  refine ⟨l, fun A' hA' ↦ ⟨fun n ↦ if n < max k l then s n else false, ⟨fun n hn ↦ ?_,
    fun n hn hs' ↦ ?_⟩, hl _ fun n hn ↦ ite_eq_left (lt_max_of_lt_right hn)⟩⟩
  · exact (ite_eq_left (lt_max_of_lt_left hn)).trans (hs.1 n hn)
  · by_cases h : n < max k l
    · have h1 : s n = true := (ite_eq_left h).symm.trans hs'
      exact (hA' n ((lt_max_iff.mp h).resolve_left hn.not_gt)).trans (hs.2 n hn h1)
    · exact absurd ((ite_eq_right h).symm.trans hs') (by decide)

/-- If a slab and all smaller slabs of `A` meet countably many open sets, then the slab has a point
in all of them. -/
theorem exists_mem_slab {ι : Type*} [Countable ι] {A : ℕ → Bool} {O : ι → Set (ℕ → Bool)}
    (ho : ∀ j, IsOpen (O j)) (h : ∀ j k t, (slab k t A ∩ O j).Nonempty) (k : ℕ) (t : Finset ℕ) :
    ∃ s ∈ slab k t A, ∀ j, s ∈ O j := by
  let g (x : ℕ → Bool) (n : ℕ) : Bool := if n < k then decide (n ∈ t) else x n && A n
  have hg : Continuous g := by
    refine continuous_pi fun n ↦ ?_
    by_cases hn : n < k
    · simp only [g, ite_eq_left hn]
      exact continuous_const
    · simp only [g, ite_eq_right hn]
      exact continuous_of_discreteTopology.comp (continuous_apply n)
  have hgs (x) : g x ∈ slab k t A := by
    refine ⟨fun n hn ↦ ite_eq_left hn, fun n hn hx ↦ ?_⟩
    have h1 : (x n && A n) = true := (ite_eq_right hn.not_gt).symm.trans hx
    exact ((Bool.and_eq_true _ _).mp h1).2
  have hd : Dense (⋂ j, g ⁻¹' O j) := by
    refine dense_iInter_of_isOpen (fun j ↦ (ho j).preimage hg) fun j ↦ dense_of_prefix fun x l ↦ ?_
    obtain ⟨s, hs, hsO⟩ := h j (max k l) ((Finset.range (max k l)).filter fun n ↦ g x n = true)
    have hs1 (n) (hn : n < max k l) : s n = g x n := by
      rw [hs.1 n hn]
      simp [hn]
    refine ⟨fun n ↦ if n < max k l then x n else s n, ?_,
      fun n hn ↦ ite_eq_left (lt_max_of_lt_right hn)⟩
    have : g (fun n ↦ if n < max k l then x n else s n) = s := by
      ext1 n
      by_cases hn : n < max k l
      · simp only [g, ite_eq_left hn]
        exact (hs1 n hn).symm
      · have hk : ¬n < k := fun h ↦ hn (lt_max_of_lt_left h)
        simp only [g, ite_eq_right hn, ite_eq_right hk]
        have := hs.2 n (not_lt.mp hn)
        cases h1 : s n
        · rfl
        · simp [this h1]
    exact (congrArg (· ∈ O j) this).mpr hsO
  obtain ⟨x, hx⟩ := hd.nonempty
  exact ⟨g x, hgs x, fun j ↦ mem_iInter.mp hx j⟩

/-- Countably many compact sets with sequences of open sets that cover them infinitely often have a
common partition of the indices into two parts such that the sequences restricted to each part cover
the compact sets infinitely often. -/
theorem exists_halving {Z ι : Type*} [TopologicalSpace Z] [Countable ι] {K : ι → Set Z}
    {V : ι → ℕ → Set Z} (hK : ∀ j, IsCompact (K j)) (hV : ∀ j i, IsOpen (V j i))
    (h : ∀ j, ∀ z ∈ K j, ∀ m, ∃ i ≥ m, z ∈ V j i) :
    ∃ B : ℕ → Bool, ∀ j, ∀ z ∈ K j, ∀ c m, ∃ i ≥ m, B i = c ∧ z ∈ V j i := by
  let E (q : ι × Bool × ℕ) : Set (ℕ → Bool) :=
    {B | ∃ F : Finset ℕ, (∀ i ∈ F, q.2.2 ≤ i ∧ B i = q.2.1) ∧ K q.1 ⊆ ⋃ i ∈ F, V q.1 i}
  have hd : Dense (⋂ q, E q) := by
    refine dense_iInter_of_isOpen (fun q ↦ isOpen_iff_prefix.mpr ?_) fun q ↦
      dense_of_prefix fun x l ↦ ?_
    · rintro B ⟨F, hF, hFK⟩
      exact ⟨F.sup id + 1, fun B' hB' ↦ ⟨F, fun i hi ↦ ⟨(hF i hi).1,
        (hB' i (Nat.lt_succ_of_le (F.le_sup (f := id) hi))).trans (hF i hi).2⟩, hFK⟩⟩
    · obtain ⟨F, hFs, hF⟩ := (hK q.1).elim_finite_subcover_image (b := {i | max q.2.2 l ≤ i})
        (c := V q.1) (fun i _ ↦ hV q.1 i) fun z hz ↦ by
          obtain ⟨i, hi, hzi⟩ := h q.1 z hz (max q.2.2 l)
          exact mem_iUnion₂.mpr ⟨i, hi, hzi⟩
      refine ⟨fun n ↦ if n < l then x n else q.2.1, ⟨hF.1.toFinset, fun i hi ↦ ?_, ?_⟩,
        fun n hn ↦ ite_eq_left hn⟩
      · have h1 : max q.2.2 l ≤ i := hFs (hF.1.mem_toFinset.mp hi)
        exact ⟨(le_max_left _ _).trans h1, ite_eq_right ((le_max_right _ _).trans h1).not_gt⟩
      · simpa using hF.2
  obtain ⟨B, hB⟩ := hd.nonempty
  refine ⟨B, fun j z hz c m ↦ ?_⟩
  obtain ⟨F, hF, hFK⟩ := mem_iInter.mp hB (j, c, m)
  obtain ⟨i, hi, hzi⟩ := mem_iUnion₂.mp (hFK hz)
  exact ⟨i, (hF i hi).1, (hF i hi).2, hzi⟩

/-- A sequence of sets of points together with a partition of the indices into two parts. -/
abbrev Promise := (ℕ → Set (ℕ → Bool)) × (ℕ → Bool)

/-- A point keeps a promise if it lies in infinitely many sets with index in each part. -/
def Keeps (s : ℕ → Bool) (p : Promise) : Prop := ∀ c m, ∃ i ≥ m, p.2 i = c ∧ s ∈ p.1 i

/-- The sets a slab of which misses almost all members of a promise with index in one part. -/
def miss (p : Promise) (q : Bool × ℕ × ℕ × Finset ℕ) : Set (ℕ → Bool) :=
  {A | ∀ i ≥ q.2.1, p.2 i = q.1 → ¬(slab q.2.2.1 q.2.2.2 A ∩ p.1 i).Nonempty}

/-- The sets below which a promise cannot be kept everywhere. -/
def bad (p : Promise) : Set (ℕ → Bool) := ⋃ q, miss p q

theorem isClosed_miss {p : Promise} (hp : ∀ i, IsOpen (p.1 i)) (q : Bool × ℕ × ℕ × Finset ℕ) :
    IsClosed (miss p q) := by
  simp only [miss, ofPred_forall]
  exact isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦
    (isOpen_meets (hp i) _ _).isClosed_compl

theorem notMem_bad {p : Promise} {A : ℕ → Bool} : A ∉ bad p ↔
    ∀ c m k t, ∃ i ≥ m, p.2 i = c ∧ (slab k t A ∩ p.1 i).Nonempty := by
  simp only [bad, miss, mem_iUnion, not_exists, mem_ofPred_eq, not_forall, not_not, Prod.forall,
    exists_prop]

/-- Below an infinite set that is good for countably many promises there is, with every given
initial segment, an infinite set that keeps all of them. -/
theorem exists_keeps {A : ℕ → Bool} (hA : ∀ m, ∃ n ≥ m, A n = true) {Φ : Set Promise}
    (hΦ : Φ.Countable) (ho : ∀ p ∈ Φ, ∀ i, IsOpen (p.1 i)) (hb : ∀ p ∈ Φ, A ∉ bad p) (k : ℕ)
    (t : Finset ℕ) :
    ∃ s ∈ slab k t A, (∀ m, ∃ n ≥ m, s n = true) ∧ ∀ p ∈ Φ, Keeps s p := by
  have := hΦ.to_subtype
  let O : ℕ ⊕ Φ × Bool × ℕ → Set (ℕ → Bool) :=
    Sum.elim (fun m ↦ ⋃ n ≥ m, {s | s n = true})
      fun q ↦ ⋃ i ≥ q.2.2, ⋃ (_ : q.1.val.2 i = q.2.1), q.1.val.1 i
  have hO : ∀ j, IsOpen (O j) := by
    rintro (m | ⟨p, c, m⟩)
    · change IsOpen (⋃ n ≥ m, {s : ℕ → Bool | s n = true})
      exact isOpen_iUnion fun n ↦ isOpen_iUnion fun _ ↦
        isOpen_iff_prefix.mpr fun s hs ↦ ⟨n + 1, fun s' h ↦ (h n (lt_add_one n)).trans hs⟩
    · change IsOpen (⋃ i ≥ m, ⋃ (_ : p.val.2 i = c), p.val.1 i)
      exact isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ ho p p.property i
  have hm : ∀ j k t, (slab k t A ∩ O j).Nonempty := by
    rintro (m | ⟨p, c, m⟩) k t
    · obtain ⟨n, hn, hAn⟩ := hA (max m k)
      refine ⟨fun j ↦ if j < k then decide (j ∈ t) else A j, ⟨fun j hj ↦ ite_eq_left hj,
        fun j hj h ↦ (ite_eq_right hj.not_gt).symm.trans h⟩, mem_iUnion₂.mpr
          ⟨n, (le_max_left _ _).trans hn, ?_⟩⟩
      exact (ite_eq_right ((le_max_right _ _).trans hn).not_gt).trans hAn
    · obtain ⟨i, hi, hic, s, hs, hsi⟩ := notMem_bad.mp (hb p p.property) c m k t
      exact ⟨s, hs, mem_iUnion₂.mpr ⟨i, hi, mem_iUnion.mpr ⟨hic, hsi⟩⟩⟩
  obtain ⟨s, hs, hsO⟩ := exists_mem_slab hO hm k t
  refine ⟨s, hs, fun m ↦ ?_, fun p hp c m ↦ ?_⟩
  · simpa [O] using hsO (.inl m)
  · simpa [O, and_left_comm] using hsO (.inr (⟨p, hp⟩, c, m))

/-- For countably many points in infinitely many members of a sequence of open sets, and countably
many compact sets of sets of natural numbers all slabs of which meet infinitely many members, there
is a partition of the indices which gives a promise that the points keep and for which the sets are
good. -/
theorem exists_promise {ι : Type*} [Countable ι] {K : ι → Set (ℕ → Bool)}
    (hK : ∀ j, IsClosed (K j)) {U : ℕ → Set (ℕ → Bool)} (hU : ∀ i, IsOpen (U i))
    (h : ∀ j, ∀ A ∈ K j, ∀ k t m, ∃ i ≥ m, (slab k t A ∩ U i).Nonempty) {X : Set (ℕ → Bool)}
    (hX : X.Countable) (hXU : ∀ s ∈ X, ∀ m, ∃ i ≥ m, s ∈ U i) :
    ∃ B : ℕ → Bool, (∀ j, ∀ A ∈ K j, A ∉ bad (U, B)) ∧ ∀ s ∈ X, Keeps s (U, B) := by
  have := hX.to_subtype
  let K' : ι × ℕ × Finset ℕ ⊕ X → Set (ℕ → Bool) := Sum.elim (fun q ↦ K q.1) fun s ↦ {s.val}
  let V : ι × ℕ × Finset ℕ ⊕ X → ℕ → Set (ℕ → Bool) :=
    Sum.elim (fun q i ↦ {A | (slab q.2.1 q.2.2 A ∩ U i).Nonempty}) fun _ ↦ U
  have hK' : ∀ j, IsCompact (K' j) := by
    rintro (q | s)
    · exact (hK q.1).isCompact
    · exact isCompact_singleton
  have hV : ∀ j i, IsOpen (V j i) := by
    rintro (q | s) i
    · exact isOpen_meets (hU i) _ _
    · exact hU i
  have hKV : ∀ j, ∀ z ∈ K' j, ∀ m, ∃ i ≥ m, z ∈ V j i := by
    rintro (q | s) A hA m
    · exact h q.1 A hA _ _ m
    · obtain rfl : A = s := hA
      exact hXU _ s.property m
  obtain ⟨B, hB⟩ := exists_halving hK' hV hKV
  exact ⟨B, fun j A hA ↦ notMem_bad.mpr fun c m k t ↦ hB (.inl (j, k, t)) A hA c m,
    fun s hs c m ↦ hB (.inr ⟨s, hs⟩) s rfl c m⟩

end TopologyByExample.OpenProblems.Resolved.SplitPromises
