/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Spaces.CompactHausdorffBatch6CorEb
public import TopologyByExample.Theorems.General.Bundle07

/-!
# `TopologyByExample.Spaces.VanMillPolBaire.Bundle01`

Consolidated from 3 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.VanMillPolBaire.Basic
section _Consolidated_001

/-!
# Spaces of countable-ordinal sequences with prescribed supremum

This file sets up the vocabulary for a Baire space whose square is not a Baire space.

* `DOmega`: the countable ordinals with the discrete topology (a copy of
  `TopologyByExample.OmegaOne`, with `DOmega.toOmega` the identity equivalence).
* `seqSup f`: the supremum in `OmegaOne` of a sequence `f : ℕ → DOmega`.
* `SupSpace S`: the subspace of the product `ℕ → DOmega` of the sequences whose supremum lies
  in `S ⊆ OmegaOne`.
* `cyl s`: the cylinder of the sequences that begin with the finite list `s`; `pref g m`: the
  list of the first `m` terms of `g`. Cylinders are open and form a neighbourhood base.
* `extend s α`: the sequence that begins with `s` and is constant `α` afterwards; its supremum
  is `α` when `α` bounds `s`. Hence, when `S` is unbounded, every cylinder meets `SupSpace S`.
* Stationary subsets of `OmegaOne` (in the sense of
  `TopologyByExample.FirstCountableCorsonNonEberlein.IsStationary`) are unbounded. The same fact
  is proved, as a private lemma, in the file defining that notion; it is restated here.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.StationaryBaire

/-- The countable ordinals with the discrete topology. -/
def DOmega : Type := OmegaOne

/-- The identity equivalence between `DOmega` and `OmegaOne`. -/
def DOmega.toOmega : DOmega ≃ OmegaOne := Equiv.refl _

instance : TopologicalSpace DOmega := ⊥

instance : DiscreteTopology DOmega := ⟨rfl⟩

instance : Nonempty DOmega := ⟨DOmega.toOmega.symm ⊥⟩

open DOmega

/-- The supremum, in `OmegaOne`, of a sequence of countable ordinals. -/
noncomputable def seqSup (f : ℕ → DOmega) : OmegaOne := ⨆ n, toOmega (f n)

theorem bddAbove_range (f : ℕ → DOmega) : BddAbove (range fun n ↦ toOmega (f n)) :=
  OmegaOne.bddAbove_of_countable (countable_range _)

theorem le_seqSup (f : ℕ → DOmega) (n : ℕ) : toOmega (f n) ≤ seqSup f :=
  le_ciSup (bddAbove_range f) n

theorem seqSup_le {f : ℕ → DOmega} {a : OmegaOne} (h : ∀ n, toOmega (f n) ≤ a) :
    seqSup f ≤ a :=
  ciSup_le h

theorem lt_seqSup_iff {f : ℕ → DOmega} {a : OmegaOne} : a < seqSup f ↔ ∃ n, a < toOmega (f n) :=
  lt_ciSup_iff (bddAbove_range f)

/-- The sequences of countable ordinals whose supremum lies in `S`, as a subspace of the product
of countably many discrete copies of `ω₁`. -/
abbrev SupSpace (S : Set OmegaOne) : Type := {f : ℕ → DOmega // seqSup f ∈ S}

/-- The cylinder of the sequences that begin with the list `s`. -/
def cyl (s : List OmegaOne) : Set (ℕ → DOmega) :=
  {g | ∀ i (h : i < s.length), toOmega (g i) = s[i]}

/-- The list of the first `m` terms of a sequence. -/
def pref (g : ℕ → DOmega) (m : ℕ) : List OmegaOne := List.ofFn fun i : Fin m ↦ toOmega (g i)

@[simp] theorem length_pref (g : ℕ → DOmega) (m : ℕ) : (pref g m).length = m :=
  List.length_ofFn

theorem getElem_pref (g : ℕ → DOmega) (m i : ℕ) (h : i < (pref g m).length) :
    (pref g m)[i] = toOmega (g i) := by
  simp [pref]

theorem isOpen_cyl (s : List OmegaOne) : IsOpen (cyl s) := by
  have : cyl s = ⋂ i : Fin s.length,
      (fun g : ℕ → DOmega ↦ g i) ⁻¹' {toOmega.symm s[(i : ℕ)]} := by
    ext g
    simp only [mem_iInter, mem_preimage, mem_singleton_iff]
    constructor
    · intro h i
      rw [← h i i.isLt]
      simp
    · intro h i hi
      have := h ⟨i, hi⟩
      simp only at this
      simp [this]
  rw [this]
  exact isOpen_iInter_of_finite fun i ↦ (isOpen_discrete _).preimage (continuous_apply _)

theorem mem_cyl_pref (g : ℕ → DOmega) (m : ℕ) : g ∈ cyl (pref g m) := fun i h ↦
  (getElem_pref g m i h).symm

theorem cyl_pref_eq_of_mem {g : ℕ → DOmega} {s : List OmegaOne} (hg : g ∈ cyl s) :
    pref g s.length = s := by
  apply List.ext_getElem (by simp)
  intro i h₁ h₂
  rw [getElem_pref, hg i h₂]

/-- Cylinders are antitone along list prefixes. -/
theorem cyl_subset_of_prefix {s t : List OmegaOne} (hst : s <+: t) : cyl t ⊆ cyl s := by
  intro g hg i hi
  rw [hg i (hi.trans_le hst.length_le), hst.getElem hi]

theorem pref_prefix_pref (g : ℕ → DOmega) {m m' : ℕ} (h : m ≤ m') : pref g m <+: pref g m' := by
  rw [List.prefix_iff_eq_take]
  apply List.ext_getElem (by simp [h])
  intro i h₁ h₂
  simp only [List.getElem_take, getElem_pref]

theorem cyl_pref_mono (g : ℕ → DOmega) {m m' : ℕ} (h : m ≤ m') :
    cyl (pref g m') ⊆ cyl (pref g m) :=
  cyl_subset_of_prefix (pref_prefix_pref g h)

/-- Cylinders around a point form a neighbourhood base. -/
theorem exists_cyl_subset {V : Set (ℕ → DOmega)} (hV : IsOpen V) {g : ℕ → DOmega} (hg : g ∈ V) :
    ∃ m, cyl (pref g m) ⊆ V := by
  obtain ⟨I, u, hu, hIu⟩ := isOpen_pi_iff.1 hV g hg
  refine ⟨I.sup id + 1, fun h hh ↦ hIu fun i hi ↦ ?_⟩
  have hi' : i < (pref g (I.sup id + 1)).length := by
    rw [length_pref]
    exact Nat.lt_succ_of_le (Finset.le_sup (f := id) hi)
  have := hh i hi'
  rw [getElem_pref] at this
  have heq : h i = g i := toOmega.injective this
  exact heq ▸ (hu i hi).2

/-- Every list of countable ordinals has an upper bound. -/
theorem exists_forall_le (s : List OmegaOne) : ∃ M : OmegaOne, ∀ x ∈ s, x ≤ M := by
  induction s with
  | nil => exact ⟨⊥, by simp⟩
  | cons a s ih =>
    obtain ⟨M, hM⟩ := ih
    exact ⟨max a M, by
      simp only [List.mem_cons, forall_eq_or_imp]
      exact ⟨le_max_left _ _, fun x hx ↦ (hM x hx).trans (le_max_right _ _)⟩⟩

/-- A subset of `OmegaOne` is unbounded if it has elements above every countable ordinal. -/
def Unbounded (S : Set OmegaOne) : Prop := ∀ M : OmegaOne, ∃ x ∈ S, M < x

theorem Unbounded.exists_gt_list {S : Set OmegaOne} (hS : Unbounded S) (s : List OmegaOne)
    (M : OmegaOne) : ∃ α ∈ S, M < α ∧ ∀ x ∈ s, x < α := by
  obtain ⟨N, hN⟩ := exists_forall_le s
  obtain ⟨α, hα, hlt⟩ := hS (max M N)
  exact ⟨α, hα, (le_max_left _ _).trans_lt hlt,
    fun x hx ↦ (hN x hx).trans_lt ((le_max_right _ _).trans_lt hlt)⟩

open FirstCountableCorsonNonEberlein in
/-- A stationary subset of `OmegaOne` is unbounded. -/
theorem unbounded_of_isStationary {S : Set OmegaOne}
    (hS : FirstCountableCorsonNonEberlein.IsStationary S) : Unbounded S := by
  intro M
  have hC : FirstCountableCorsonNonEberlein.IsClub (Ioi M) := by
    refine ⟨?_, fun ⟨N, hN⟩ ↦ ?_⟩
    · have heq : Ioi M = (Iic M)ᶜ := by ext x; simp
      rw [heq]
      exact (OmegaOne.isOpen_Iic M).isClosed_compl
    · obtain ⟨β, hβ⟩ := exists_gt (max M N)
      exact not_lt_of_ge (hN ((le_max_left M N).trans_lt hβ)) ((le_max_right M N).trans_lt hβ)
  obtain ⟨x, hx1, hx2⟩ := hS _ hC
  exact ⟨x, hx2, hx1⟩

/-- The sequence that begins with `s` and is constant `α` afterwards. -/
def extend (s : List OmegaOne) (α : OmegaOne) : ℕ → DOmega := fun i ↦
  if h : i < s.length then toOmega.symm s[i] else toOmega.symm α

theorem extend_mem_cyl (s : List OmegaOne) (α : OmegaOne) : extend s α ∈ cyl s := by
  intro i h
  simp [extend, h]

theorem extend_length (s : List OmegaOne) (α : OmegaOne) : toOmega (extend s α s.length) = α := by
  simp [extend]

theorem seqSup_extend {s : List OmegaOne} {α : OmegaOne} (h : ∀ x ∈ s, x ≤ α) :
    seqSup (extend s α) = α := by
  refine le_antisymm (seqSup_le fun n ↦ ?_) ?_
  · unfold extend
    split_ifs with hn
    · simpa using h _ (List.getElem_mem hn)
    · simp
  · calc α = toOmega (extend s α s.length) := (extend_length s α).symm
      _ ≤ _ := le_seqSup _ _

/-- If `S` is unbounded, every cylinder meets `SupSpace S`. -/
theorem exists_mem_cyl {S : Set OmegaOne} (hS : Unbounded S) (s : List OmegaOne) :
    ∃ f ∈ cyl s, seqSup f ∈ S := by
  obtain ⟨α, hα, -, hs⟩ := hS.exists_gt_list s ⊥
  exact ⟨extend s α, extend_mem_cyl s α, (seqSup_extend fun x hx ↦ (hs x hx).le).symm ▸ hα⟩

end TopologyByExample.OpenProblems.Solutions.StationaryBaire

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.VanMillPolBaire.BaireStationary
section _Consolidated_002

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

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.VanMillPolBaire.Product
section _Consolidated_003

/-!
# Products of sequence spaces with disjoint supremum sets are not Baire

Let `S` and `T` be disjoint unbounded subsets of `ω₁`. We show that the product
`SupSpace S × SupSpace T` is not a Baire space. The open sets
`D n = {(f, g) | g n < f i for some i, and f n < g j for some j}` are dense, but a pair in every
`D n` would have `sup g ≤ sup f` and `sup f ≤ sup g`, so the common supremum would lie in
`S ∩ T`.

Consequently, writing `X = SupSpace S ⊕ SupSpace T`, the countable power `ℕ → X` is not a Baire
space. The map `x ↦ (x 0, x 1)` is an open quotient map onto `X × X`, and `X × X` contains
`SupSpace S × SupSpace T` as an open subspace.

W. G. Fleissner and K. Kunen, *Barely Baire spaces*, Fund. Math. 101 (1978), 229–240, constructed a
Baire space whose square is not Baire (as recorded by J. van Mill and R. Pol, Topology Appl. 22
(1986), which was read); the Fleissner–Kunen paper was not read. The argument here was worked out by
the agents and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology Function

namespace TopologyByExample.OpenProblems.Solutions.StationaryBaire

open DOmega

/-- The interleaving sets: each sequence eventually exceeds the `n`-th term of the other. -/
def interleave (S T : Set OmegaOne) (n : ℕ) : Set (SupSpace S × SupSpace T) :=
  {p | (∃ i, toOmega (p.snd.val n) < toOmega (p.fst.val i)) ∧
    ∃ j, toOmega (p.fst.val n) < toOmega (p.snd.val j)}

theorem isOpen_interleave (S T : Set OmegaOne) (n : ℕ) : IsOpen (interleave S T n) := by
  have hq : IsOpen {q : DOmega × DOmega | toOmega q.fst < toOmega q.snd} := isOpen_discrete _
  have hv : ∀ k, Continuous fun p : SupSpace S × SupSpace T ↦ p.fst.val k := fun k ↦
    (continuous_apply k).comp (continuous_subtypeVal.comp continuous_fst)
  have hw : ∀ k, Continuous fun p : SupSpace S × SupSpace T ↦ p.snd.val k := fun k ↦
    (continuous_apply k).comp (continuous_subtypeVal.comp continuous_snd)
  have h1 : ∀ i, IsOpen {p : SupSpace S × SupSpace T | toOmega (p.snd.val n) <
      toOmega (p.fst.val i)} := fun i ↦ hq.preimage ((hw n).prodMk (hv i))
  have h2 : ∀ j, IsOpen {p : SupSpace S × SupSpace T | toOmega (p.fst.val n) <
      toOmega (p.snd.val j)} := fun j ↦ hq.preimage ((hv n).prodMk (hw j))
  have : interleave S T n = (⋃ i, {p : SupSpace S × SupSpace T |
      toOmega (p.snd.val n) < toOmega (p.fst.val i)}) ∩
      ⋃ j, {p : SupSpace S × SupSpace T | toOmega (p.fst.val n) < toOmega (p.snd.val j)} := by
    ext p
    simp [interleave]
  rw [this]
  exact (isOpen_iUnion h1).inter (isOpen_iUnion h2)

/-- Modify `f` from position `m` on to the constant sequence `α`; when `α` bounds the first `m`
terms, the supremum becomes `α` and the first `m` terms are kept. -/
theorem exists_modify {f : ℕ → DOmega} {m : ℕ} {S : Set OmegaOne} (hS : Unbounded S)
    (M : OmegaOne) : ∃ f' ∈ cyl (pref f m), seqSup f' ∈ S ∧ M < toOmega (f' m) := by
  obtain ⟨α, hα, hMα, hlt⟩ := hS.exists_gt_list (pref f m) M
  refine ⟨extend (pref f m) α, extend_mem_cyl _ _, ?_, ?_⟩
  · rw [seqSup_extend fun x hx ↦ (hlt x hx).le]
    exact hα
  · have := extend_length (pref f m) α
    rw [length_pref] at this
    rw [this]
    exact hMα

theorem dense_interleave {S T : Set OmegaOne} (hS : Unbounded S) (hT : Unbounded T) (n : ℕ) :
    Dense (interleave S T n) := by
  rw [dense_iff_inter_open]
  rintro U hU ⟨⟨⟨f, hf⟩, ⟨g, hg⟩⟩, hpU⟩
  have hemb : IsEmbedding (Prod.map (Subtype.val : SupSpace S → ℕ → DOmega)
      (Subtype.val : SupSpace T → ℕ → DOmega)) :=
    IsEmbedding.subtypeVal.prodMap IsEmbedding.subtypeVal
  obtain ⟨V, hV, rfl⟩ := hemb.isInducing.isOpen_iff.1 hU
  obtain ⟨A, B, hA, hB, hfA, hgB, hAB⟩ := isOpen_prod_iff.1 hV f g hpU
  obtain ⟨m₁, hm₁⟩ := exists_cyl_subset hA hfA
  obtain ⟨m₂, hm₂⟩ := exists_cyl_subset hB hgB
  set m := max (max m₁ m₂) (n + 1)
  have hm₁m : m₁ ≤ m := (le_max_left _ _).trans (le_max_left _ _)
  have hm₂m : m₂ ≤ m := (le_max_right _ _).trans (le_max_left _ _)
  have hnm : n < m := Nat.lt_of_succ_le (le_max_right _ _)
  obtain ⟨f', hf'c, hf'S, hf'm⟩ := exists_modify (f := f) (m := m) hS (toOmega (g n))
  obtain ⟨g', hg'c, hg'T, hg'm⟩ := exists_modify (f := g) (m := m) hT (toOmega (f n))
  have hfn : toOmega (f' n) = toOmega (f n) := by
    rw [hf'c n (by simpa using hnm), getElem_pref]
  have hgn : toOmega (g' n) = toOmega (g n) := by
    rw [hg'c n (by simpa using hnm), getElem_pref]
  refine ⟨(⟨f', hf'S⟩, ⟨g', hg'T⟩), ?_, ⟨m, ?_⟩, ⟨m, ?_⟩⟩
  · exact hAB ⟨hm₁ (cyl_pref_mono f hm₁m hf'c), hm₂ (cyl_pref_mono g hm₂m hg'c)⟩
  · simp only
    rw [hgn]
    exact hf'm
  · simp only
    rw [hfn]
    exact hg'm

theorem iInter_interleave_eq_empty {S T : Set OmegaOne} (hST : Disjoint S T) :
    ⋂ n, interleave S T n = ∅ := by
  refine eq_empty_iff_forall_notMem.2 fun ⟨⟨f, hf⟩, ⟨g, hg⟩⟩ hp ↦ ?_
  simp only [mem_iInter, interleave, mem_ofPred_eq] at hp
  have h1 : seqSup g ≤ seqSup f := seqSup_le fun n ↦ by
    obtain ⟨i, hi⟩ := (hp n).1
    exact hi.le.trans (le_seqSup f i)
  have h2 : seqSup f ≤ seqSup g := seqSup_le fun n ↦ by
    obtain ⟨j, hj⟩ := (hp n).2
    exact hj.le.trans (le_seqSup g j)
  have heq := le_antisymm h1 h2
  exact disjoint_left.1 hST hf (heq ▸ hg)

/-- For disjoint unbounded `S, T ⊆ ω₁`, the product `SupSpace S × SupSpace T` is not Baire. -/
theorem not_baireSpace_prod {S T : Set OmegaOne} (hS : Unbounded S) (hT : Unbounded T)
    (hST : Disjoint S T) : ¬BaireSpace (SupSpace S × SupSpace T) := by
  intro _
  obtain ⟨f, -, hf⟩ := exists_mem_cyl hS []
  obtain ⟨g, -, hg⟩ := exists_mem_cyl hT []
  have : Nonempty (SupSpace S × SupSpace T) := ⟨(⟨f, hf⟩, ⟨g, hg⟩)⟩
  have hd := dense_iInter_of_isOpen_nat (isOpen_interleave S T) (dense_interleave hS hT)
  rw [iInter_interleave_eq_empty hST] at hd
  exact not_nonempty_empty hd.nonempty

/-- The map `x ↦ (x 0, x 1)` from a countable power onto the square is an open quotient map. -/
theorem isOpenQuotientMap_zero_one (X : Type*) [TopologicalSpace X] [Nonempty X] :
    IsOpenQuotientMap fun x : ℕ → X ↦ (x 0, x 1) := by
  refine ⟨fun ⟨a, b⟩ ↦ ?_, by fun_prop, ?_⟩
  · inhabit X
    refine ⟨update (update (fun _ ↦ default) 0 a) 1 b, ?_⟩
    simp
  · intro O hO
    rw [isOpen_iff_forall_mem_open]
    rintro _ ⟨x, hxO, rfl⟩
    obtain ⟨I, u, hu, hIu⟩ := isOpen_pi_iff.1 hO x hxO
    refine ⟨(⋂ _ : 0 ∈ I, u 0) ×ˢ ⋂ _ : 1 ∈ I, u 1, ?_, ?_, ?_⟩
    · rintro ⟨a, b⟩ ⟨ha, hb⟩
      simp only [mem_iInter] at ha hb
      refine ⟨update (update x 0 a) 1 b, hIu fun i hi ↦ ?_, by simp⟩
      rcases eq_or_ne i 1 with rfl | h1
      · simpa using hb hi
      rcases eq_or_ne i 0 with rfl | h0
      · simpa using ha hi
      simpa [h0, h1] using (hu i hi).2
    · exact (isOpen_iInter_of_finite fun h ↦ (hu 0 h).1).prod
        (isOpen_iInter_of_finite fun h ↦ (hu 1 h).1)
    · simp only [mem_prod, mem_iInter]
      exact ⟨fun h ↦ (hu 0 h).2, fun h ↦ (hu 1 h).2⟩

/-- For disjoint unbounded `S, T ⊆ ω₁`, the countable power of `SupSpace S ⊕ SupSpace T` is not
a Baire space. -/
theorem not_baireSpace_pi_sum {S T : Set OmegaOne} (hS : Unbounded S) (hT : Unbounded T)
    (hST : Disjoint S T) : ¬BaireSpace (ℕ → SupSpace S ⊕ SupSpace T) := by
  intro h
  obtain ⟨f, -, hf⟩ := exists_mem_cyl hS []
  have : Nonempty (SupSpace S ⊕ SupSpace T) := ⟨Sum.inl ⟨f, hf⟩⟩
  have : BaireSpace ((SupSpace S ⊕ SupSpace T) × (SupSpace S ⊕ SupSpace T)) :=
    (isOpenQuotientMap_zero_one _).baireSpace
  exact not_baireSpace_prod hS hT hST
    ((IsOpenEmbedding.inl (X := SupSpace S) (Y := SupSpace T)).prodMap
      (IsOpenEmbedding.inr (X := SupSpace S) (Y := SupSpace T))).baireSpace

end TopologyByExample.OpenProblems.Solutions.StationaryBaire

end

end _Consolidated_003
