/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.StationaryBaire.Basic

/-!
# The space of sequences with stationary supremum is a Baire space

Let `S ⊆ ω₁` be stationary. We prove that `SupSpace S`, the subspace of `ω₁ ^ ℕ` (with `ω₁`
discrete) of the sequences whose supremum lies in `S`, is a Baire space.

Given open dense sets `U k` and a nonempty open set `O`, every cylinder `cyl s` can be extended
to a cylinder `cyl (φ k s)` whose trace on `SupSpace S` lies in `U k`, and some cylinder
`cyl s₀` has its trace inside `O`. The countable ordinals `δ` above the entries of `s₀` that are
closed under the extension maps (every entry of `φ k s` is below `δ` when every entry of `s`
is) form a club. Picking `δ` in this club and in `S`, and enumerating the ordinals below `δ`
as `β 0, β 1, …`, the nodes `t 0 = s₀`, `t (k + 1) = φ k (t k ++ [β k])` converge to a
sequence with supremum exactly `δ`, which lies in `O` and in every `U k`.

The closure condition is encoded through a monotone map `bound` with `bound a` above the
entries of every `φ k s` with entries at most `a`; the club is then an intersection of sets
`Iic a ∪ Ici (bound a)`, closed in the order topology.

W. G. Fleissner and K. Kunen, *Barely Baire spaces*, Fund. Math. 101 (1978), 229–240, constructed a
Baire space whose square is not Baire (as recorded by J. van Mill and R. Pol, Topology Appl. 22
(1986), which was read); the Fleissner–Kunen paper was not read. The argument here was worked out by
the agents and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology Order

namespace TopologyByExample.OpenProblems.Solutions.StationaryBaire

open DOmega FirstCountableCorsonNonEberlein

/-! ### Cylinders inside open sets of `SupSpace S` -/

/-- Every point of an open subset of `SupSpace S` has a cylinder neighbourhood inside it. -/
theorem exists_cyl_mem_of_isOpen {S : Set OmegaOne} {U : Set (SupSpace S)} (hU : IsOpen U)
    {x : SupSpace S} (hx : x ∈ U) :
    ∃ m, ∀ f (h : seqSup f ∈ S), f ∈ cyl (pref x.val m) → (⟨f, h⟩ : SupSpace S) ∈ U := by
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hU
  obtain ⟨m, hm⟩ := exists_cyl_subset hV hx
  exact ⟨m, fun f _ hf ↦ hm hf⟩

/-- If `S` is unbounded and `U` is open dense in `SupSpace S`, every list extends to a list whose
cylinder meets `SupSpace S` inside `U`. -/
theorem exists_extension {S : Set OmegaOne} (hS : Unbounded S) {U : Set (SupSpace S)}
    (hUo : IsOpen U) (hUd : Dense U) (s : List OmegaOne) :
    ∃ t, s <+: t ∧ ∀ f (h : seqSup f ∈ S), f ∈ cyl t → (⟨f, h⟩ : SupSpace S) ∈ U := by
  obtain ⟨g, hgs, hgS⟩ := exists_mem_cyl hS s
  have hW : IsOpen {x : SupSpace S | x.val ∈ cyl s} :=
    (isOpen_cyl s).preimage continuous_subtypeVal
  obtain ⟨x, hxs, hxU⟩ := dense_iff_inter_open.1 hUd _ hW ⟨⟨g, hgS⟩, hgs⟩
  obtain ⟨m, hm⟩ := exists_cyl_mem_of_isOpen hUo hxU
  refine ⟨pref x.val (max m s.length), ?_,
    fun f h hf ↦ hm f h (cyl_pref_mono _ (le_max_left _ _) hf)⟩
  have h2 := pref_prefix_pref x.val (le_max_right m s.length)
  rwa [cyl_pref_eq_of_mem (hxs : x.val ∈ cyl s)] at h2

/-! ### The club of closure points -/

/-- The lists of countable ordinals all of whose entries are at most `a`. -/
def boundedLists (a : OmegaOne) : Set (List OmegaOne) := {s | ∀ x ∈ s, x ≤ a}

theorem countable_boundedLists (a : OmegaOne) : (boundedLists a).Countable := by
  have : Countable (Iic a) := (OmegaOne.countable_Iic a).to_subtype
  refine (countable_range (List.map (Subtype.val : Iic a → OmegaOne))).mono ?_
  intro s hs
  refine ⟨s.attach.map fun x ↦ ⟨x.val, hs x.val x.property⟩, ?_⟩
  simp

variable (φ : ℕ → List OmegaOne → List OmegaOne)

/-- The ordinals that `bound φ a` must exceed: `succ a`, and the entries of the lists `φ k s` for
all `k` and all lists `s` with entries at most `a`. -/
noncomputable def bset (a : OmegaOne) : Set OmegaOne :=
  insert (succ a) (⋃ k, ⋃ s ∈ boundedLists a, {y | y ∈ φ k s})

theorem countable_bset (a : OmegaOne) : (bset φ a).Countable :=
  (countable_iUnion fun k ↦ (countable_boundedLists a).biUnion fun s _ ↦
    (List.finite_toSet (φ k s)).countable).insert _

theorem bddAbove_bset (a : OmegaOne) : BddAbove (bset φ a) :=
  OmegaOne.bddAbove_of_countable (countable_bset φ a)

theorem mem_bset {a : OmegaOne} {k : ℕ} {s : List OmegaOne} (hs : ∀ x ∈ s, x ≤ a)
    {y : OmegaOne} (hy : y ∈ φ k s) : y ∈ bset φ a :=
  mem_insert_of_mem _ (mem_iUnion.2 ⟨k, mem_iUnion₂.2 ⟨s, hs, hy⟩⟩)

theorem le_sSup_bset {a y : OmegaOne} (hy : y ∈ bset φ a) : y ≤ sSup (bset φ a) :=
  le_csSup (bddAbove_bset φ a) hy

/-- A countable ordinal above `succ a` and above the entries of every list `φ k s` whose entries
are at most `a`. -/
noncomputable def bound (a : OmegaOne) : OmegaOne := succ (sSup (bset φ a))

theorem succ_lt_bound (a : OmegaOne) : succ a < bound φ a :=
  (le_sSup_bset φ (mem_insert _ _)).trans_lt (lt_succ _)

theorem lt_bound_of_mem {a : OmegaOne} {k : ℕ} {s : List OmegaOne} (hs : ∀ x ∈ s, x ≤ a)
    {y : OmegaOne} (hy : y ∈ φ k s) : y < bound φ a :=
  (le_sSup_bset φ (mem_bset φ hs hy)).trans_lt (lt_succ _)

theorem bound_mono {a b : OmegaOne} (hab : a ≤ b) : bound φ a ≤ bound φ b := by
  refine succ_le_succ (csSup_le ⟨_, mem_insert _ _⟩ fun y hy ↦ ?_)
  rcases hy with rfl | hy
  · exact (succ_le_succ hab).trans (le_sSup_bset φ (mem_insert _ _))
  · simp only [mem_iUnion, exists_prop] at hy
    obtain ⟨k, s, hs, hy⟩ := hy
    exact le_sSup_bset φ (mem_bset φ (fun x hx ↦ (hs x hx).trans hab) hy)

/-- The countable ordinals above `m₀` that are closed under the extension maps `φ k`. -/
noncomputable def club (m₀ : OmegaOne) : Set OmegaOne :=
  Ici (succ m₀) ∩ ⋂ a, (Iic a ∪ Ici (bound φ a))

theorem isClosed_club (m₀ : OmegaOne) : IsClosed (club φ m₀) :=
  isClosed_Ici.inter (isClosed_iInter fun _ ↦ isClosed_Iic.union isClosed_Ici)

theorem not_bddAbove_club (m₀ : OmegaOne) : ¬BddAbove (club φ m₀) := by
  rintro ⟨N, hN⟩
  let α : ℕ → OmegaOne := fun j ↦ (bound φ)^[j] (max (succ N) m₀)
  have hα : ∀ j, α (j + 1) = bound φ (α j) := fun j ↦ Function.iterate_succ_apply' _ _ _
  have hbdd : BddAbove (range α) := OmegaOne.bddAbove_of_countable (countable_range α)
  have hle : ∀ j, α j ≤ ⨆ j, α j := le_ciSup hbdd
  have hlt : ∀ j, α j < α (j + 1) := fun j ↦ by
    rw [hα]
    exact (lt_succ _).trans (succ_lt_bound φ _)
  have h0 : max (succ N) m₀ ≤ ⨆ j, α j := hle 0
  have hmem : (⨆ j, α j) ∈ club φ m₀ := by
    refine ⟨succ_le_iff.2 ((le_max_right _ _).trans_lt ((hlt 0).trans_le (hle 1))),
      mem_iInter.2 fun a ↦ ?_⟩
    by_cases ha : a < ⨆ j, α j
    · obtain ⟨j, hj⟩ := (lt_ciSup_iff hbdd).1 ha
      right
      refine (bound_mono φ hj.le).trans ?_
      rw [← hα]
      exact hle _
    · exact Or.inl (not_lt.1 ha)
  exact absurd ((lt_succ N).trans_le ((le_max_left _ _).trans h0)) (not_lt_of_ge (hN hmem))

theorem lt_of_mem_club {m₀ δ : OmegaOne} (hδ : δ ∈ club φ m₀) : m₀ < δ :=
  succ_le_iff.1 hδ.1

theorem bound_le_of_mem_club {m₀ δ : OmegaOne} (hδ : δ ∈ club φ m₀) {a : OmegaOne}
    (ha : a < δ) : bound φ a ≤ δ := by
  rcases mem_iInter.1 hδ.2 a with h | h
  · exact absurd ha (not_lt_of_ge h)
  · exact h

theorem succ_lt_of_mem_club {m₀ δ : OmegaOne} (hδ : δ ∈ club φ m₀) {a : OmegaOne}
    (ha : a < δ) : succ a < δ :=
  (succ_lt_bound φ a).trans_le (bound_le_of_mem_club φ hδ ha)

/-- A list of ordinals below `δ` is bounded by a single ordinal below `δ`. -/
theorem exists_bound_lt {δ m₀ : OmegaOne} (hm : m₀ < δ) :
    ∀ s : List OmegaOne, (∀ x ∈ s, x < δ) → ∃ a < δ, ∀ x ∈ s, x ≤ a
  | [], _ => ⟨m₀, hm, by simp⟩
  | x :: s, h => by
    obtain ⟨a, ha, hs⟩ := exists_bound_lt hm s fun y hy ↦ h y (List.mem_cons_of_mem _ hy)
    refine ⟨max x a, max_lt (h x (by simp)) ha, ?_⟩
    simp only [List.mem_cons, forall_eq_or_imp]
    exact ⟨le_max_left _ _, fun y hy ↦ (hs y hy).trans (le_max_right _ _)⟩

theorem lt_of_mem_club_of_mem {m₀ δ : OmegaOne} (hδ : δ ∈ club φ m₀) {k : ℕ}
    {s : List OmegaOne} (hs : ∀ x ∈ s, x < δ) {y : OmegaOne} (hy : y ∈ φ k s) : y < δ := by
  obtain ⟨a, ha, has⟩ := exists_bound_lt (lt_of_mem_club φ hδ) s hs
  exact (lt_bound_of_mem φ has hy).trans_le (bound_le_of_mem_club φ hδ ha)

/-! ### The convergent sequence of nodes -/

/-- The nodes `t 0 = s₀` and `t (k + 1) = φ k (t k ++ [β k])`. -/
def nodes (s₀ : List OmegaOne) (β : ℕ → OmegaOne) : ℕ → List OmegaOne
  | 0 => s₀
  | k + 1 => φ k (nodes s₀ β k ++ [β k])

variable {φ} (hφ : ∀ k s, s <+: φ k s) (s₀ : List OmegaOne) (β : ℕ → OmegaOne)
include hφ

theorem append_prefix_nodes (k : ℕ) : nodes φ s₀ β k ++ [β k] <+: nodes φ s₀ β (k + 1) :=
  hφ _ _

theorem nodes_prefix_succ (k : ℕ) : nodes φ s₀ β k <+: nodes φ s₀ β (k + 1) :=
  (List.prefix_append _ _).trans (append_prefix_nodes hφ s₀ β k)

theorem nodes_prefix_of_le {k k' : ℕ} (h : k ≤ k') : nodes φ s₀ β k <+: nodes φ s₀ β k' := by
  induction h with
  | refl => exact List.prefix_refl _
  | step _ ih => exact ih.trans (nodes_prefix_succ hφ s₀ β _)

theorem le_length_nodes (k : ℕ) : k ≤ (nodes φ s₀ β k).length := by
  induction k with
  | zero => exact Nat.zero_le _
  | succ k ih =>
    have := (append_prefix_nodes hφ s₀ β k).length_le
    simp only [List.length_append, List.length_singleton] at this
    omega

omit hφ in
theorem nodes_lt {m₀ δ : OmegaOne} (hδ : δ ∈ club φ m₀) (h₀ : ∀ x ∈ s₀, x < δ)
    (hβ : ∀ k, β k < δ) (k : ℕ) : ∀ x ∈ nodes φ s₀ β k, x < δ := by
  induction k with
  | zero => exact h₀
  | succ k ih =>
    refine fun x hx ↦ lt_of_mem_club_of_mem φ hδ (s := nodes φ s₀ β k ++ [β k]) ?_ hx
    intro y hy
    simp only [List.mem_append, List.mem_singleton] at hy
    rcases hy with hy | rfl
    exacts [ih y hy, hβ k]

omit hφ in
/-- The limit of the nodes: its `n`-th term is the `n`-th entry of `t (n + 1)`. -/
noncomputable def limSeq : ℕ → DOmega := fun n ↦ toOmega.symm ((nodes φ s₀ β (n + 1)).getD n ⊥)

theorem toOmega_limSeq (n : ℕ) :
    toOmega (limSeq s₀ β (φ := φ) n) =
      (nodes φ s₀ β (n + 1))[n]'(le_length_nodes hφ s₀ β (n + 1)) := by
  simp only [limSeq, Equiv.apply_symm_apply]
  rw [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem (le_length_nodes hφ s₀ β (n + 1))]
  rfl

theorem limSeq_mem_cyl (k : ℕ) : limSeq s₀ β (φ := φ) ∈ cyl (nodes φ s₀ β k) := by
  intro i hi
  rw [toOmega_limSeq hφ, (nodes_prefix_of_le hφ s₀ β (le_max_left k (i + 1))).getElem hi,
    (nodes_prefix_of_le hφ s₀ β (le_max_right k (i + 1))).getElem]

theorem toOmega_limSeq_length (k : ℕ) :
    toOmega (limSeq s₀ β (φ := φ) (nodes φ s₀ β k).length) = β k := by
  rw [limSeq_mem_cyl hφ s₀ β (k + 1) _ ((append_prefix_nodes hφ s₀ β k).length_le.trans_lt'
      (by simp)), ← (append_prefix_nodes hφ s₀ β k).getElem (by simp)]
  simp

/-! ### The Baire property -/

omit hφ

/-- If `S ⊆ ω₁` is stationary, the space of sequences of countable ordinals with supremum in `S`
is a Baire space. -/
theorem baireSpace_supSpace {S : Set OmegaOne}
    (hS : FirstCountableCorsonNonEberlein.IsStationary S) : BaireSpace (SupSpace S) := by
  have hSu := unbounded_of_isStationary hS
  refine ⟨fun U hUo hUd ↦ dense_iff_inter_open.2 fun O hOo ⟨x₀, hx₀⟩ ↦ ?_⟩
  choose φ hφ hφU using fun k s ↦ exists_extension hSu (hUo k) (hUd k) s
  obtain ⟨m, hm⟩ := exists_cyl_mem_of_isOpen hOo hx₀
  obtain ⟨m₀, hm₀⟩ := exists_forall_le (pref x₀.val m)
  obtain ⟨δ, hδC, hδS⟩ := hS _ ⟨isClosed_club φ m₀, not_bddAbove_club φ m₀⟩
  have hm₀δ := lt_of_mem_club φ hδC
  have hβ : ∀ k, OmegaOne.enumIio δ k < δ := OmegaOne.enumIio_lt ⟨m₀, hm₀δ⟩
  have hlt := nodes_lt (pref x₀.val m) (OmegaOne.enumIio δ) hδC
    (fun x hx ↦ (hm₀ x hx).trans_lt hm₀δ) hβ
  have hfδ : seqSup (limSeq (pref x₀.val m) (OmegaOne.enumIio δ) (φ := φ)) = δ := by
    refine le_antisymm (seqSup_le fun n ↦ ?_) ?_
    · rw [toOmega_limSeq hφ]
      exact (hlt (n + 1) _ (List.getElem_mem _)).le
    · by_contra h
      rw [not_le] at h
      obtain ⟨k, hk⟩ := OmegaOne.exists_enumIio_eq (succ_lt_of_mem_club φ hδC h)
      have := le_seqSup (limSeq (pref x₀.val m) (OmegaOne.enumIio δ) (φ := φ))
        (nodes φ (pref x₀.val m) (OmegaOne.enumIio δ) k).length
      rw [toOmega_limSeq_length hφ, hk] at this
      exact absurd this (not_le.2 (lt_succ _))
  have hfS := hfδ ▸ hδS
  exact ⟨⟨_, hfS⟩, hm _ hfS (limSeq_mem_cyl hφ _ _ 0),
    mem_iInter.2 fun k ↦ hφU k _ _ hfS (limSeq_mem_cyl hφ _ _ (k + 1))⟩

end TopologyByExample.OpenProblems.Solutions.StationaryBaire
