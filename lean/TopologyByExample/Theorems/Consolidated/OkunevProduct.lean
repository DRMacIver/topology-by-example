/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Instances.ZMod
public import TopologyByExample.Theorems.SparseTwin022
public import TopologyByExample.Theorems.CompactHausdorffProperties
import Batteries.Linter.Basic
import Batteries.Linter.Misc
import Mathlib.Tactic.TypeStar

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.OkunevProduct`

Consolidated from 5 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: OkunevProduct/Cantor.lean
section _Consolidated_001

/-!
# Closed sets of tuples that are not covered by countably many coordinate slices

Write `C = 2^ℕ` for the Cantor space. A set `S` of `n`-tuples from `C` is *small* if there is a
countable `T ⊆ C` such that every member of `S` has some coordinate in `T`, that is, if `S` is
covered by countably many coordinate slices `{x | x j = t}`.

The main result, `exists_forall_not_mem`, says that a closed set of tuples that is not small is
not covered by fewer than continuum many slices either: for every `R ⊆ C` with `|R| < 𝔠` it
contains a tuple with no coordinate in `R`. The proof removes the small part of the set, so that
every nonempty relatively open piece of what remains is not small, and then builds a Cantor
scheme of clopen boxes whose two halves at each split have disjoint coordinate values. Distinct
branches then give continuum many tuples with pairwise disjoint sets of coordinate values.

This is the combinatorial core of the construction of a subset of the Cantor set all of whose
finite powers of the associated "isolate the complement" space are Lindelöf, used for Okunev's
example of a countably tight group whose product with a countable group is not countably tight.

The outline of this argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) and
checked by the agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal PiNat

namespace TopologyByExample.OpenProblems.Solutions.OkunevProduct

/-- The Cantor space `2^ℕ`. -/
abbrev Cantor : Type := ℕ → Bool

variable {n : ℕ}

/-- A set of `n`-tuples is *small* if countably many points of the Cantor space meet every
member of it as a coordinate. -/
def Small (S : Set (Fin n → Cantor)) : Prop :=
  ∃ T : Set Cantor, T.Countable ∧ ∀ x ∈ S, ∃ j, x j ∈ T

theorem Small.mono {S S' : Set (Fin n → Cantor)} (h : Small S') (hs : S ⊆ S') : Small S :=
  let ⟨T, hT, hS⟩ := h
  ⟨T, hT, fun x hx ↦ hS x (hs hx)⟩

theorem Small.union {S S' : Set (Fin n → Cantor)} (h : Small S) (h' : Small S') :
    Small (S ∪ S') := by
  obtain ⟨T, hT, hS⟩ := h
  obtain ⟨T', hT', hS'⟩ := h'
  refine ⟨T ∪ T', hT.union hT', ?_⟩
  rintro x (hx | hx)
  · obtain ⟨j, hj⟩ := hS x hx
    exact ⟨j, Or.inl hj⟩
  · obtain ⟨j, hj⟩ := hS' x hx
    exact ⟨j, Or.inr hj⟩

/-- A countable union of small sets is small. -/
theorem small_biUnion {α : Type*} {I : Set α} (hI : I.Countable)
    {f : α → Set (Fin n → Cantor)} (h : ∀ i ∈ I, Small (f i)) : Small (⋃ i ∈ I, f i) := by
  choose! T hT hS using h
  refine ⟨⋃ i ∈ I, T i, hI.biUnion hT, ?_⟩
  intro x hx
  obtain ⟨i, hi, hx⟩ := mem_iUnion₂.mp hx
  obtain ⟨j, hj⟩ := hS i hi x hx
  exact ⟨j, mem_iUnion₂.mpr ⟨i, hi, hj⟩⟩

/-- Every closed set that is not small contains a nonempty closed set every nonempty relatively
open part of which is not small. -/
theorem exists_kernel {F : Set (Fin n → Cantor)} (hF : IsClosed F) (hns : ¬ Small F) :
    ∃ P ⊆ F, IsClosed P ∧ P.Nonempty ∧
      ∀ O, IsOpen O → (P ∩ O).Nonempty → ¬ Small (P ∩ O) := by
  obtain ⟨b, hbc, -, hb⟩ := exists_countable_basis (Fin n → Cantor)
  set 𝒮 := {U ∈ b | Small (F ∩ U)}
  set W := ⋃ U ∈ 𝒮, U
  have hWo : IsOpen W := isOpen_biUnion fun U hU ↦ hb.isOpen hU.1
  have hW : Small (F ∩ W) := by
    refine (small_biUnion (I := 𝒮) (f := fun U ↦ F ∩ U)
      (Countable.mono (fun U (hU : U ∈ 𝒮) ↦ hU.1) hbc) (fun U (hU : U ∈ 𝒮) ↦ hU.2)).mono ?_
    rintro x ⟨hxF, hxW⟩
    obtain ⟨U, hU, hxU⟩ := mem_iUnion₂.mp hxW
    exact mem_iUnion₂.mpr ⟨U, hU, hxF, hxU⟩
  refine ⟨F \ W, sdiff_subset, hF.sdiff hWo, ?_, ?_⟩
  · by_contra hne
    rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hne
    exact hns (hW.mono fun x hx ↦ ⟨hx, hne hx⟩)
  · rintro O hO ⟨x, ⟨hxF, hxW⟩, hxO⟩ hs
    obtain ⟨U, hUb, hxU, hUO⟩ := hb.exists_subset_of_mem_open hxO hO
    have hU : Small (F ∩ U) := by
      refine (hs.union hW).mono ?_
      rintro y ⟨hyF, hyU⟩
      by_cases hyW : y ∈ W
      · exact Or.inr ⟨hyF, hyW⟩
      · exact Or.inl ⟨⟨hyF, hyW⟩, hUO hyU⟩
    exact hxW (mem_iUnion₂.mpr ⟨U, ⟨hUb, hU⟩, hxU⟩)

/-- The clopen box of tuples agreeing with `p` in the first `N` entries of every coordinate. -/
def box (p : Fin n → Cantor) (N : ℕ) : Set (Fin n → Cantor) :=
  univ.pi fun i ↦ cylinder (p i) N

theorem isClopen_box (p : Fin n → Cantor) (N : ℕ) : IsClopen (box p N) := by
  refine ⟨isClosed_set_pi fun i _ ↦ ?_, isOpen_set_pi finite_univ fun i _ ↦
    isOpen_cylinder _ _ _⟩
  rw [cylinder_eq_pi]
  exact isClosed_set_pi fun _ _ ↦ isClosed_discrete _

theorem box_anti (p : Fin n → Cantor) {N M : ℕ} (h : N ≤ M) : box p M ⊆ box p N :=
  fun _ hx i _ ↦ cylinder_anti _ h (hx i trivial)

theorem self_mem_box (p : Fin n → Cantor) (N : ℕ) : p ∈ box p N :=
  fun _ _ ↦ self_mem_cylinder _ _

/-- The boxes around a tuple form a neighbourhood basis. -/
theorem exists_box_subset {p : Fin n → Cantor} {O : Set (Fin n → Cantor)} (hO : O ∈ 𝓝 p) :
    ∃ N, box p N ⊆ O := by
  rw [nhds_pi, mem_pi'] at hO
  obtain ⟨I, t, ht, hIt⟩ := hO
  have hN (i : Fin n) : ∃ N, cylinder (p i) N ⊆ t i := by
    obtain ⟨s, ⟨x, N, rfl⟩, hs, hst⟩ :=
      ((isTopologicalBasis_cylinders fun _ : ℕ ↦ Bool).mem_nhds_iff).mp (ht i)
    exact ⟨N, (mem_cylinder_iff_eq.mp hs).symm ▸ hst⟩
  choose N hN using hN
  refine ⟨Finset.univ.sup N, fun x hx ↦ hIt fun i _ ↦ hN i ?_⟩
  exact cylinder_anti _ (Finset.le_sup (Finset.mem_univ i)) (hx i trivial)

/-- Two tuples with disjoint sets of coordinate values have boxes around them whose coordinate
values stay disjoint. -/
theorem exists_box_separated {p q : Fin n → Cantor} (h : ∀ i j, p i ≠ q j) :
    ∃ N, ∀ x ∈ box p N, ∀ y ∈ box q N, ∀ i j, x i ≠ y j := by
  refine ⟨Finset.univ.sup fun ij : Fin n × Fin n ↦ firstDiff (p ij.1) (q ij.2) + 1, ?_⟩
  intro x hx y hy i j he
  have hle : firstDiff (p i) (q j) + 1 ≤ Finset.univ.sup
      fun ij : Fin n × Fin n ↦ firstDiff (p ij.1) (q ij.2) + 1 :=
    Finset.le_sup (f := fun ij : Fin n × Fin n ↦ firstDiff (p ij.1) (q ij.2) + 1)
      (Finset.mem_univ (i, j))
  have hk : firstDiff (p i) (q j) < _ := Nat.lt_of_succ_le hle
  have h1 := mem_cylinder_iff.mp (hx i trivial) _ hk
  have h2 := mem_cylinder_iff.mp (hy j trivial) _ hk
  exact apply_firstDiff_ne (h i j) (h1.symm.trans (he ▸ h2))

/-- A clopen set meeting `P`; the pieces of the Cantor scheme. -/
structure Piece (P : Set (Fin n → Cantor)) where
  /-- The underlying set. -/
  carrier : Set (Fin n → Cantor)
  isClopen : IsClopen carrier
  nonempty : (P ∩ carrier).Nonempty

/-- The splitting step of the Cantor scheme. -/
theorem exists_split {P : Set (Fin n → Cantor)}
    (hP : ∀ O, IsOpen O → (P ∩ O).Nonempty → ¬ Small (P ∩ O)) (V : Piece P) :
    ∃ V₀ V₁ : Piece P, V₀.carrier ⊆ V.carrier ∧ V₁.carrier ⊆ V.carrier ∧
      ∀ x ∈ V₀.carrier, ∀ y ∈ V₁.carrier, ∀ i j, x i ≠ y j := by
  obtain ⟨p, hpP, hpV⟩ := V.nonempty
  have hq : ∃ q ∈ P ∩ V.carrier, ∀ j, q j ∉ range p := by
    by_contra hn
    push Not at hn
    exact hP V.carrier V.isClopen.isOpen V.nonempty ⟨range p, countable_range p, hn⟩
  obtain ⟨q, ⟨hqP, hqV⟩, hq⟩ := hq
  obtain ⟨N₀, hN₀⟩ := exists_box_separated (p := p) (q := q)
    fun i j he ↦ hq j ⟨i, he⟩
  obtain ⟨N₁, hN₁⟩ := exists_box_subset (V.isClopen.isOpen.mem_nhds hpV)
  obtain ⟨N₂, hN₂⟩ := exists_box_subset (V.isClopen.isOpen.mem_nhds hqV)
  set N := max N₀ (max N₁ N₂)
  refine ⟨⟨box p N, isClopen_box p N, ⟨p, hpP, self_mem_box p N⟩⟩,
    ⟨box q N, isClopen_box q N, ⟨q, hqP, self_mem_box q N⟩⟩,
    (box_anti p (by omega)).trans hN₁, (box_anti q (by omega)).trans hN₂, ?_⟩
  intro x hx y hy
  exact hN₀ x (box_anti p (by omega) hx) y (box_anti q (by omega) hy)

/-- A closed set of tuples that is not small contains continuum many tuples with pairwise
disjoint sets of coordinate values, indexed by the Cantor space. -/
theorem exists_disjoint_family {F : Set (Fin n → Cantor)} (hF : IsClosed F) (hns : ¬ Small F) :
    ∃ pt : Cantor → Fin n → Cantor, (∀ β, pt β ∈ F) ∧
      ∀ β β', β ≠ β' → ∀ i j, pt β i ≠ pt β' j := by
  classical
  obtain ⟨P, hPF, hPc, ⟨p₀, hp₀⟩, hP⟩ := exists_kernel hF hns
  choose V₀ V₁ h₀ h₁ hd using exists_split hP
  let sp (V : Piece P) (b : Bool) : Piece P := if b then V₁ V else V₀ V
  have hsp (V : Piece P) (b : Bool) : (sp V b).carrier ⊆ V.carrier := by
    cases b
    · exact h₀ V
    · exact h₁ V
  have hspd (V : Piece P) {b b' : Bool} (hb : b ≠ b') :
      ∀ x ∈ (sp V b).carrier, ∀ y ∈ (sp V b').carrier, ∀ i j, x i ≠ y j := by
    cases b <;> cases b'
    · exact absurd rfl hb
    · exact hd V
    · exact fun x hx y hy i j he ↦ hd V y hy x hx j i he.symm
    · exact absurd rfl hb
  let root : Piece P := ⟨univ, isClopen_univ, ⟨p₀, hp₀, trivial⟩⟩
  let seq (β : Cantor) : ℕ → Piece P := fun m ↦ Nat.rec root (fun k V ↦ sp V (β k)) m
  have hseq (β : Cantor) (m : ℕ) : seq β (m + 1) = sp (seq β m) (β m) := rfl
  have hcongr (β β' : Cantor) (m : ℕ) (h : ∀ k < m, β k = β' k) : seq β m = seq β' m := by
    induction m with
    | zero => rfl
    | succ m ih =>
      rw [hseq, hseq, ih fun k hk ↦ h k (by omega), h m (by omega)]
  have hne (β : Cantor) : (⋂ m, P ∩ (seq β m).carrier).Nonempty := by
    refine IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed _
      (fun m ↦ ?_) (fun m ↦ (seq β m).nonempty) (hPc.inter isClosed_univ).isCompact
      (fun m ↦ hPc.inter (seq β m).isClopen.isClosed)
    rw [hseq]
    exact inter_subset_inter_right _ (hsp _ _)
  choose pt hpt using hne
  refine ⟨pt, fun β ↦ hPF (mem_iInter.mp (hpt β) 0).1, ?_⟩
  intro β β' hββ'
  have hex : ∃ k, β k ≠ β' k := by
    by_contra hn
    push Not at hn
    exact hββ' (funext hn)
  have hm := Nat.find_spec hex
  have hlt : ∀ k < Nat.find hex, β k = β' k := fun k hk ↦ by
    by_contra h
    exact Nat.find_min hex hk h
  have h1 := (mem_iInter.mp (hpt β) (Nat.find hex + 1)).2
  have h2 := (mem_iInter.mp (hpt β') (Nat.find hex + 1)).2
  rw [hseq] at h1 h2
  rw [hcongr β β' _ hlt] at h1
  exact hspd _ hm _ h1 _ h2

/-- The Cantor space has cardinality continuum. -/
theorem mk_cantor : #Cantor = 𝔠 := by
  simp only [Cantor, mk_pi, mk_fintype, Fintype.card_bool, Nat.cast_ofNat, prod_const, lift_eq_id,
      id_eq, mk_eq_aleph0, two_power_aleph0]

/-- **Main lemma.** A closed set of tuples that is not small has a member none of whose
coordinates lies in a prescribed set of cardinality below the continuum. -/
theorem exists_forall_not_mem {F : Set (Fin n → Cantor)} (hF : IsClosed F) (hns : ¬ Small F)
    {R : Set Cantor} (hR : #R < 𝔠) : ∃ x ∈ F, ∀ j, x j ∉ R := by
  obtain ⟨pt, hpt, hd⟩ := exists_disjoint_family hF hns
  by_contra hn
  push Not at hn
  choose g hg using fun β ↦ hn (pt β) (hpt β)
  have hinj : Function.Injective fun β : Cantor ↦ (⟨pt β (g β), hg β⟩ : R) := by
    intro β β' he
    by_contra hne
    exact hd β β' hne (g β) (g β') (congrArg Subtype.val he)
  have := mk_le_of_injective hinj
  rw [mk_cantor] at this
  exact hR.not_ge this

end TopologyByExample.OpenProblems.Solutions.OkunevProduct

end
end _Consolidated_001

-- Source: OkunevProduct/Partition.lean
section _Consolidated_002

/-!
# An uncountable subset of the Cantor set avoided by no large closed set of tuples

We build, by a transfinite recursion of length continuum, an uncountable set `B` in the Cantor
space such that every closed set of `n`-tuples (for any `n`) each of whose members has some
coordinate in `B` is small, that is, covered by countably many coordinate slices. Writing
`A` for the complement of `B`, this says that every closed set of tuples missing `Aⁿ` is small.

The recursion lists all closed sets of tuples of all lengths (there are continuum many). At each
stage it marks for `A` the coordinates of one tuple of the current closed set, if that set is not
small, avoiding the points already reserved for `B` (possible by `exists_forall_not_mem`), and
reserves one fresh point for `B`. Okunev obtains a set with Lindelöf finite powers of `X_B`
from results of L. B. Lawrence; the direct recursion here was written for this development.

The outline of this argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) and
checked by the agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Cardinal TopologicalSpace TopologyByExample.BernsteinRecursion

namespace TopologyByExample.OpenProblems.Solutions.OkunevProduct

/-- Every power of the Cantor space has a sequence of open sets of which every open set is a
union. -/
theorem exists_enum (n : ℕ) : ∃ f : ℕ → Set (Fin n → Cantor), (∀ k, IsOpen (f k)) ∧
    ∀ O, IsOpen O → O = ⋃ k ∈ {k | f k ⊆ O}, f k := by
  obtain ⟨b, hbc, -, hb⟩ := exists_countable_basis (Fin n → Cantor)
  obtain ⟨f, hf⟩ := (hbc.insert ∅).exists_eq_range (insert_nonempty _ _)
  have hmem (k : ℕ) : f k ∈ insert ∅ b := hf ▸ mem_range_self k
  refine ⟨f, fun k ↦ ?_, fun O hO ↦ ?_⟩
  · rcases hmem k with h | h
    · exact h ▸ isOpen_empty
    · exact hb.isOpen h
  · refine Subset.antisymm (fun x hx ↦ ?_) (iUnion₂_subset fun k hk ↦ hk)
    obtain ⟨U, hU, hxU, hUO⟩ := hb.exists_subset_of_mem_open hx hO
    obtain ⟨k, hk⟩ : U ∈ range f := hf ▸ mem_insert_of_mem _ hU
    exact mem_iUnion₂.mpr ⟨k, by rw [mem_ofPred_eq, hk]; exact hUO, by rw [hk]; exact hxU⟩

/-- A fixed enumeration of open sets generating all open sets of the `n`-th power. -/
def enum (n : ℕ) : ℕ → Set (Fin n → Cantor) := (exists_enum n).choose

/-- The closed set of tuples coded by `p = (n, S)`: the complement of the union of the coded
open sets indexed by `S`. -/
def closedOf (p : ℕ × Set ℕ) : Set (Fin p.1 → Cantor) := (⋃ k ∈ p.2, enum p.1 k)ᶜ

theorem isClosed_closedOf (p : ℕ × Set ℕ) : IsClosed (closedOf p) :=
  (isOpen_biUnion fun k _ ↦ (exists_enum p.1).choose_spec.1 k).isClosed_compl

theorem closedOf_eq {n : ℕ} {F : Set (Fin n → Cantor)} (hF : IsClosed F) :
    closedOf (n, {k | enum n k ⊆ Fᶜ}) = F := by
  have h : (⋃ k ∈ {k | enum n k ⊆ Fᶜ}, enum n k) = Fᶜ :=
    ((exists_enum n).choose_spec.2 _ hF.isOpen_compl).symm
  change (⋃ k ∈ {k | enum n k ⊆ Fᶜ}, enum n k)ᶜ = F
  rw [h, compl_compl]

/-- The data chosen at one stage: a tuple whose coordinates are marked, and a reserved point. -/
abbrev Data : Type := (Σ m : ℕ, Fin m → Cantor) × Cantor

/-- The points marked at a stage. -/
def marks (d : Data) : Set Cantor := range d.1.2

theorem marks_countable (d : Data) : (marks d).Countable := countable_range _

theorem exists_not_mem {Q : Set Cantor} (h : #Q < 𝔠) : ∃ y, y ∉ Q := by
  by_contra hn
  push Not at hn
  have := mk_le_mk_of_subset (fun y (_ : y ∈ (univ : Set Cantor)) ↦ hn y)
  rw [mk_univ, mk_cantor] at this
  exact h.not_ge this

/-- A fixed bijection between the stages and the codes of closed sets. -/
def code : Index ≃ ℕ × Set ℕ :=
  Classical.choice <| Cardinal.eq.mp <| by
    rw [cardinal_index, mk_prod, lift_id, lift_id, mk_set, mk_nat, two_power_aleph0,
      aleph0_mul_continuum]

/-- One stage of the recursion. -/
theorem exists_stage (a : Index) (old : ∀ c, c < a → Data) :
    ∃ d : Data, (¬ Small (closedOf (code a)) → ∃ x ∈ closedOf (code a), ∀ j, x j ∈ marks d) ∧
      (∀ c (hc : c < a), (old c hc).2 ∉ marks d) ∧ d.2 ∉ marks d ∧
      (∀ c (hc : c < a), d.2 ∉ marks (old c hc)) ∧ ∀ c (hc : c < a), d.2 ≠ (old c hc).2 := by
  classical
  set R : Set Cantor := range fun c : Iio a ↦ (old c c.property).2
  have hR : #R < 𝔠 := mk_range_le.trans_lt (cardinal_initial a)
  have hx : ∃ t : Σ m : ℕ, Fin m → Cantor, (¬ Small (closedOf (code a)) →
      ∃ x ∈ closedOf (code a), ∀ j, x j ∈ range t.2) ∧ ∀ y ∈ range t.2, y ∉ R := by
    by_cases hs : Small (closedOf (code a))
    · exact ⟨⟨0, Fin.elim0⟩, fun h ↦ (h hs).elim, by rintro _ ⟨j, -⟩; exact j.elim0⟩
    · obtain ⟨x, hxF, hxR⟩ := exists_forall_not_mem (isClosed_closedOf _) hs hR
      exact ⟨⟨_, x⟩, fun _ ↦ ⟨x, hxF, fun j ↦ ⟨j, rfl⟩⟩, by rintro _ ⟨j, rfl⟩; exact hxR j⟩
  obtain ⟨t, ht, htR⟩ := hx
  set Q : Set Cantor := R ∪ (⋃ c : Iio a, marks (old c c.property)) ∪ range t.2
  have hQ : #Q < 𝔠 := by
    have h1 : #(⋃ c : Iio a, marks (old c c.property)) < 𝔠 := by
      refine (mk_iUnion_le _).trans_lt (mul_lt_of_lt aleph0_le_continuum (cardinal_initial a)
        ((ciSup_le' fun c ↦ (marks_countable _).le_aleph0).trans_lt aleph0_lt_continuum))
    have h2 : #(range t.2) < 𝔠 := (countable_range _).le_aleph0.trans_lt aleph0_lt_continuum
    exact (mk_union_le _ _).trans_lt (add_lt_of_lt aleph0_le_continuum
      ((mk_union_le _ _).trans_lt (add_lt_of_lt aleph0_le_continuum hR h1)) h2)
  obtain ⟨b, hb⟩ := exists_not_mem hQ
  refine ⟨(t, b), ht, fun c hc hm ↦ htR _ hm ⟨⟨c, hc⟩, rfl⟩, fun hm ↦ hb (Or.inr hm),
    fun c hc hm ↦ hb (Or.inl (Or.inr (mem_iUnion.mpr ⟨⟨c, hc⟩, hm⟩))),
    fun c hc he ↦ hb (Or.inl (Or.inl ⟨⟨c, hc⟩, he.symm⟩))⟩

/-- The recursion. -/
def stage : Index → Data :=
  wellFounded_lt.fix fun a old ↦ (exists_stage a old).choose

theorem stage_spec (a : Index) :
    (¬ Small (closedOf (code a)) → ∃ x ∈ closedOf (code a), ∀ j, x j ∈ marks (stage a)) ∧
      (∀ c < a, (stage c).2 ∉ marks (stage a)) ∧ (stage a).2 ∉ marks (stage a) ∧
      (∀ c < a, (stage a).2 ∉ marks (stage c)) ∧ ∀ c < a, (stage a).2 ≠ (stage c).2 := by
  rw [stage, WellFounded.fix_eq]
  exact (exists_stage a fun c _ ↦ stage c).choose_spec

/-- The reserved set `B`. -/
def reserved : Set Cantor := range fun a ↦ (stage a).2

theorem marks_disjoint_reserved (a : Index) : ∀ y ∈ marks (stage a), y ∉ reserved := by
  rintro y hy ⟨c, rfl⟩
  rcases lt_trichotomy c a with h | rfl | h
  · exact (stage_spec a).2.1 c h hy
  · exact (stage_spec c).2.2.1 hy
  · exact (stage_spec c).2.2.2.1 a h hy

theorem not_countable_reserved : ¬ reserved.Countable := by
  intro h
  have hinj : Function.Injective fun a ↦ (stage a).2 := by
    intro a c he
    rcases lt_trichotomy a c with h | h | h
    · exact ((stage_spec c).2.2.2.2 a h he.symm).elim
    · exact h
    · exact ((stage_spec a).2.2.2.2 c h he).elim
  have h1 := mk_range_eq _ hinj
  rw [cardinal_index] at h1
  have h2 := h.le_aleph0
  rw [reserved, h1] at h2
  exact aleph0_lt_continuum.not_ge h2

/-- **The partition.** There is an uncountable set `B` in the Cantor space such that every
closed set of tuples, each member of which has a coordinate in `B`, is small. -/
theorem exists_reserved : ∃ B : Set Cantor, ¬ B.Countable ∧ ∀ (n : ℕ)
    (F : Set (Fin n → Cantor)), IsClosed F → (∀ x ∈ F, ∃ j, x j ∈ B) → Small F := by
  refine ⟨reserved, not_countable_reserved, fun n F hF hB ↦ ?_⟩
  by_contra hs
  rw [← closedOf_eq hF] at hs hB
  have h := (stage_spec (code.symm (n, {k | enum n k ⊆ Fᶜ}))).1
  rw [Equiv.apply_symm_apply] at h
  obtain ⟨x, hxF, hx⟩ := h hs
  obtain ⟨j, hj⟩ := hB x hxF
  exact marks_disjoint_reserved _ _ (hx j) hj

end TopologyByExample.OpenProblems.Solutions.OkunevProduct

end
end _Consolidated_002

-- Source: OkunevProduct/Space.lean
section _Consolidated_003

/-!
# Okunev's countably tight group with a non-countably-tight product

Let `B` be a subset of the Cantor space `C`, and let `X_B` be `C` with the points of `B` made
isolated (the other points keep their usual neighbourhoods). Suppose every closed set of tuples
missing `Aⁿ`, where `A = C \ B`, is covered by countably many coordinate slices (such a `B`,
uncountable, is built in `Partition`). Then every finite power of `X_B` is Lindelöf
(`isLindelof_univ_pow`), and consequently the group `K = C_p(X_B, 2)` of continuous maps
`X_B → ℤ/2` with the topology of pointwise convergence has countable tightness
(`countablyTightSpace_K`).

Let `H` be the countable group of restrictions to `B` of the maps `C → ℤ/2` depending on
finitely many coordinates, again with pointwise convergence. Following O. Okunev, *A remark on
the tightness of products*, Comment. Math. Univ. Carolin. 37 (1996), proof of Theorem 1, the
pairs `(f_{F,U}, 1_U|_B)` (`F ⊆ B` finite, `U` a clopen set missing `F`, `f_{F,U}` vanishing
exactly on `U ∪ F`) accumulate at zero in `K × H`, while no countable family of them does, since
it misses the test at both copies of a point of `B` outside the countably many sets `F` used. So
`K × H` does not have countable tightness (`not_countablyTightSpace_prod`), provided `B` is
uncountable.

The proof that the finite powers of `X_B` are Lindelöf, and the derivation of countable
tightness of `C_p(X_B, 2)` from it, are short direct arguments written for this file (the latter
is the easy half of a theorem of Arhangel'skiĭ and Pytkeev).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Solutions.OkunevProduct

variable (B : Set Cantor)

/-- The Cantor space with the points of `B` made isolated. -/
@[nolint unusedArguments]
def XB (_B : Set Cantor) : Type := Cantor

instance : TopologicalSpace (XB B) :=
  generateFrom ({U : Set (XB B) | IsOpen[(inferInstance : TopologicalSpace Cantor)] U} ∪
    {U | ∃ b ∈ B, U = {b}})

variable {B}

/-- The identity map from `X_B` to the Cantor space. -/
def toC (x : XB B) : Cantor := x

/-- The identity map from the Cantor space to `X_B`. -/
def ofC (x : Cantor) : XB B := x

/-- The identity map on tuples. -/
def toCn {n : ℕ} (t : Fin n → XB B) : Fin n → Cantor := fun i ↦ toC (t i)

theorem isOpen_preimage_toC {U : Set Cantor} (hU : IsOpen U) : IsOpen (toC (B := B) ⁻¹' U) :=
  GenerateOpen.basic _ (Or.inl hU)

theorem continuous_toC : Continuous (toC (B := B)) :=
  continuous_def.mpr fun _ hU ↦ isOpen_preimage_toC hU

theorem isOpen_singleton_XB {b : Cantor} (hb : b ∈ B) : IsOpen ({ofC b} : Set (XB B)) :=
  GenerateOpen.basic _ (Or.inr ⟨b, hb, rfl⟩)

/-- At a point outside `B`, the neighbourhoods in `X_B` are the usual ones. -/
theorem exists_of_mem_nhds_XB {x : XB B} (hx : toC x ∉ B) {O : Set (XB B)} (hO : O ∈ 𝓝 x) :
    ∃ V ∈ 𝓝 (toC x), toC ⁻¹' V ⊆ O := by
  have hle : comap toC (𝓝 (toC x)) ≤ 𝓝 x := by
    rw [nhds_generateFrom]
    refine le_iInf₂ fun s hs ↦ ?_
    rcases hs.2 with h | ⟨b, hb, rfl⟩
    · exact le_principal_iff.mpr (mem_comap.mpr ⟨s, h.mem_nhds hs.1, subset_rfl⟩)
    · exact absurd (mem_singleton_iff.mp hs.1 ▸ hb) hx
  exact mem_comap.mp (hle hO)

/-- At a tuple with no coordinate in `B`, the neighbourhoods in `X_Bⁿ` contain usual open
neighbourhoods. -/
theorem exists_of_mem_nhds_pow {n : ℕ} {t : Fin n → XB B} (ht : ∀ j, toC (t j) ∉ B)
    {O : Set (Fin n → XB B)} (hO : O ∈ 𝓝 t) :
    ∃ V, IsOpen V ∧ toCn t ∈ V ∧ toCn ⁻¹' V ⊆ O := by
  rw [nhds_pi, mem_pi'] at hO
  obtain ⟨I, s, hs, hIs⟩ := hO
  choose V hV hVs using fun j ↦ exists_of_mem_nhds_XB (ht j) (hs j)
  have hmem : (I : Set (Fin n)).pi V ∈ 𝓝 (toCn t) :=
    set_pi_mem_nhds I.finite_toSet fun j _ ↦ hV j
  obtain ⟨W, hWV, hWo, htW⟩ := mem_nhds_iff.mp hmem
  exact ⟨W, hWo, htW, fun y hy ↦ hIs fun j hj ↦ hVs j (hWV hy j hj)⟩

variable (B) in
/-- The hypothesis on `B` provided by `exists_reserved`. -/
def Good : Prop :=
  ∀ (n : ℕ) (F : Set (Fin n → Cantor)), IsClosed F → (∀ x ∈ F, ∃ j, x j ∈ B) → Small F

/-- **Every finite power of `X_B` is Lindelöf.** -/
theorem isLindelof_univ_pow (hB : Good B) : ∀ n, IsLindelof (univ : Set (Fin n → XB B))
  | 0 => finite_univ.isLindelof
  | n + 1 => by
    refine isLindelof_of_countable_subcover fun {ι} U hUo hcov ↦ ?_
    let 𝒱 : Set (Set (Fin (n + 1) → Cantor)) := {V | IsOpen V ∧ ∃ i, toCn ⁻¹' V ⊆ U i}
    obtain ⟨T, hTc, hT𝒱, hTeq⟩ := isOpen_sUnion_countable 𝒱 fun V hV ↦ hV.1
    choose idx hidx using fun V (hV : V ∈ 𝒱) ↦ hV.2
    have hA (t : Fin (n + 1) → XB B) (ht : ∀ j, toC (t j) ∉ B) : toCn t ∈ ⋃₀ 𝒱 := by
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (mem_univ t))
      obtain ⟨V, hVo, htV, hVU⟩ := exists_of_mem_nhds_pow ht ((hUo i).mem_nhds hi)
      exact ⟨V, ⟨hVo, i, hVU⟩, htV⟩
    have hF : IsClosed (⋃₀ 𝒱)ᶜ := (isOpen_sUnion (s := 𝒱) fun V hV ↦ hV.1).isClosed_compl
    obtain ⟨Tc, hTcc, hTcov⟩ := hB (n + 1) _ hF fun x hx ↦ by
      by_contra hn
      push Not at hn
      exact hx (hA (fun i ↦ ofC (x i)) hn)
    let sl (p : Fin (n + 1) × Cantor) : Set (Fin (n + 1) → XB B) :=
      range fun y : Fin n → XB B ↦ Fin.insertNth p.1 (ofC p.2) y
    have hsl : IsLindelof (⋃ p ∈ (univ : Set (Fin (n + 1))) ×ˢ Tc, sl p) := by
      refine ((finite_univ.countable).prod hTcc).isLindelof_biUnion fun p _ ↦ ?_
      simp only [sl, ← image_univ]
      exact (isLindelof_univ_pow hB n).image (continuous_const.finInsertNth p.1 continuous_id)
    obtain ⟨r, hrc, hr⟩ := hsl.elim_countable_subcover U hUo
      (fun x _ ↦ hcov (mem_univ x))
    have : Countable T := hTc.to_subtype
    refine ⟨range (fun V : T ↦ idx V.val (hT𝒱 V.property)) ∪ r,
      (countable_range _).union hrc, fun x _ ↦ ?_⟩
    by_cases hx : toCn x ∈ ⋃₀ 𝒱
    · rw [← hTeq] at hx
      obtain ⟨V, hVT, hxV⟩ := hx
      exact mem_iUnion₂.mpr ⟨_, Or.inl ⟨⟨V, hVT⟩, rfl⟩, (hidx V (hT𝒱 hVT)) hxV⟩
    · obtain ⟨j, hj⟩ := hTcov _ hx
      have hxs : x ∈ ⋃ p ∈ (univ : Set (Fin (n + 1))) ×ˢ Tc, sl p :=
        mem_iUnion₂.mpr ⟨(j, toCn x j), ⟨trivial, hj⟩, j.removeNth x,
          Fin.insertNth_self_removeNth j x⟩
      obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hr hxs)
      exact mem_iUnion₂.mpr ⟨i, Or.inr hi, hxi⟩

/-! ### Pointwise convergence -/

/-- A neighbourhood of a map in a product space contains all maps agreeing with it on some finite
set. -/
theorem exists_finset_of_mem_nhds {Y Z : Type*} [TopologicalSpace Z]
    {f : Y → Z} {N : Set (Y → Z)} (hN : N ∈ 𝓝 f) :
    ∃ I : Finset Y, ∀ g : Y → Z, (∀ y ∈ I, g y = f y) → g ∈ N := by
  rw [nhds_pi, mem_pi'] at hN
  obtain ⟨I, t, ht, hIt⟩ := hN
  exact ⟨I, fun g hg ↦ hIt fun y hy ↦ hg y hy ▸ mem_of_mem_nhds (ht y)⟩

/-- A countable space has countable tightness. -/
theorem countablyTightSpace_of_countable {Y : Type*} [TopologicalSpace Y] [Countable Y] :
    CountablyTightSpace Y :=
  ⟨fun A _ hx ↦ ⟨A, subset_rfl, to_countable A, hx⟩⟩

/-- Countable tightness is hereditary. -/
theorem countablyTightSpace_subtype {Y : Type*} [TopologicalSpace Y] [h : CountablyTightSpace Y]
    (S : Set Y) : CountablyTightSpace S := ⟨fun A x hx ↦ by
  rw [closure_subtype] at hx
  obtain ⟨C, hCA, hc, hxC⟩ := h.out _ _ hx
  refine ⟨Subtype.val ⁻¹' C, ?_, hc.preimage Subtype.val_injective, ?_⟩
  · intro a ha
    obtain ⟨b, hb, he⟩ := hCA ha
    exact (Subtype.ext he : b = a) ▸ hb
  · rw [closure_subtype, image_preimage_eq_of_subset]
    · exact hxC
    · exact hCA.trans (image_subset_range _ _)⟩

/-! ### The group `K = C_p(X_B, 2)` -/

/-- The continuous maps from `X_B` to `ℤ/2`. -/
def Kgrp (B : Set Cantor) : AddSubgroup (XB B → ZMod 2) where
  carrier := {f | Continuous f}
  zero_mem' := continuous_const
  add_mem' {f g} (hf : Continuous f) (hg : Continuous g) :=
    (continuous_of_discreteTopology (f := fun p : ZMod 2 × ZMod 2 ↦ p.1 + p.2)).comp
      (hf.prodMk hg)
  neg_mem' {f} (hf : Continuous f) :=
    (continuous_of_discreteTopology (f := fun a : ZMod 2 ↦ -a)).comp hf

/-- **`C_p(X_B, 2)` has countable tightness.** -/
theorem countablyTightSpace_K (hB : Good B) : CountablyTightSpace (Kgrp B) := by
  refine ⟨fun A f hf ↦ ?_⟩
  have hcov (n : ℕ) : (univ : Set (Fin n → XB B)) ⊆
      ⋃ g : A, {t | ∀ j, (g : XB B → ZMod 2) (t j) = (f : XB B → ZMod 2) (t j)} := by
    intro t _
    let N : Set (Kgrp B) := {g | ∀ j, (g : XB B → ZMod 2) (t j) = (f : XB B → ZMod 2) (t j)}
    have hN : IsOpen N := by
      simp only [N, ofPred_forall]
      refine isOpen_iInter_of_finite fun j ↦ ?_
      have hc : Continuous fun g : Kgrp B ↦ (g : XB B → ZMod 2) (t j) :=
        (continuous_apply _).comp continuous_subtypeVal
      exact (isOpen_discrete {(f : XB B → ZMod 2) (t j)}).preimage hc
    obtain ⟨g, hgN, hgA⟩ := mem_closure_iff.mp hf N hN fun j ↦ rfl
    exact mem_iUnion.mpr ⟨⟨g, hgA⟩, hgN⟩
  have hopen (n : ℕ) (g : A) :
      IsOpen {t : Fin n → XB B | ∀ j, (g : XB B → ZMod 2) (t j) =
        (f : XB B → ZMod 2) (t j)} := by
    simp only [ofPred_forall]
    refine isOpen_iInter_of_finite fun j ↦ ?_
    have hg : Continuous ((g : Kgrp B) : XB B → ZMod 2) := (g : Kgrp B).property
    have hf' : Continuous (f : XB B → ZMod 2) := f.property
    exact (isOpen_discrete {p : ZMod 2 × ZMod 2 | p.1 = p.2}).preimage
      ((hg.comp (continuous_apply j)).prodMk (hf'.comp (continuous_apply j)))
  choose r hrc hr using fun n ↦
    (isLindelof_univ_pow hB n).elim_countable_subcover _ (hopen n) (hcov n)
  refine ⟨⋃ n, Subtype.val '' r n, ?_, countable_iUnion fun n ↦ (hrc n).image _, ?_⟩
  · simp only [iUnion_subset_iff]
    rintro n _ ⟨g, -, rfl⟩
    exact g.property
  · rw [mem_closure_iff_nhds]
    intro N hN
    rw [nhds_subtype, mem_comap] at hN
    obtain ⟨N', hN', hN'N⟩ := hN
    obtain ⟨I, hI⟩ := exists_finset_of_mem_nhds hN'
    obtain ⟨g, hgr, hg⟩ := mem_iUnion₂.mp
      (hr I.card (mem_univ fun j ↦ (I.equivFin.symm j : XB B)))
    refine ⟨g, hN'N (hI _ fun y hy ↦ ?_), mem_iUnion.mpr ⟨I.card, g, hgr, rfl⟩⟩
    simpa using hg (I.equivFin ⟨y, hy⟩)

end TopologyByExample.OpenProblems.Solutions.OkunevProduct

end
end _Consolidated_003

-- Source: OkunevProduct/Lift.lean
section _Consolidated_004

/-!
# Lifting a group to one with `G_δ` points by an open homomorphism

For a topological abelian group `K`, let `E(K)` be the subgroup of `K × K_d^ℕ` (where `K_d` is
`K` with the discrete topology) of the pairs `(k, s)` with `s` eventually equal to `k`. The
projection `E(K) → K` is a continuous open surjective homomorphism (`isOpenMap_proj`), every
point of `E(K)` is a `G_δ`-set (its second coordinate determines it), and `E(K)` has countable
tightness whenever `K` does, because a countably tight space times a first-countable space is
countably tight (`countablyTightSpace_prod_of_firstCountable`). Open continuous surjections
preserve countable tightness (`CountablyTightSpace.of_isOpenMap`).

This construction was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by the
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Solutions.OkunevProduct

/-- A countably tight space times a first-countable space is countably tight. -/
theorem countablyTightSpace_prod_of_firstCountable {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [hX : CountablyTightSpace X] [FirstCountableTopology Y] :
    CountablyTightSpace (X × Y) := by
  refine ⟨fun A p hp ↦ ?_⟩
  obtain ⟨V, hV⟩ := (𝓝 p.2).exists_antitone_basis
  have hcl (n : ℕ) : p.1 ∈ closure (Prod.fst '' {a ∈ A | a.2 ∈ V n}) := by
    rw [mem_closure_iff_nhds]
    intro U hU
    obtain ⟨a, haUV, haA⟩ := mem_closure_iff_nhds.mp hp _
      (prod_mem_nhds hU (hV.mem n))
    exact ⟨a.1, haUV.1, a, ⟨haA, haUV.2⟩, rfl⟩
  choose C hCA hCc hC using fun n ↦ hX.out _ _ (hcl n)
  choose lift hlift hlift1 using fun n (c : X) (hc : c ∈ C n) ↦ hCA n hc
  have hcount (n : ℕ) : Countable (C n) := (hCc n).to_subtype
  refine ⟨⋃ n, range fun c : C n ↦ lift n c.val c.property, ?_,
    countable_iUnion fun n ↦ countable_range _, ?_⟩
  · simp only [iUnion_subset_iff]
    rintro n _ ⟨c, rfl⟩
    exact (hlift n c.val c.property).1
  · rw [mem_closure_iff_nhds]
    intro W hW
    obtain ⟨U, hU, W', hW', hUW⟩ := mem_nhds_prod_iff.mp hW
    obtain ⟨m, -, hm⟩ := hV.toHasBasis.mem_iff.mp hW'
    obtain ⟨c, hcU, hcC⟩ := mem_closure_iff_nhds.mp (hC m) U hU
    refine ⟨lift m c hcC, hUW ⟨?_, hm (hlift m c hcC).2⟩, mem_iUnion.mpr ⟨m, ⟨c, hcC⟩, rfl⟩⟩
    rw [hlift1 m c hcC]
    exact hcU

/-- Continuous open surjections preserve countable tightness. -/
theorem CountablyTightSpace.of_isOpenMap {Y Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z]
    [hY : CountablyTightSpace Y] {f : Y → Z} (hc : Continuous f) (ho : IsOpenMap f)
    (hs : Surjective f) : CountablyTightSpace Z := by
  refine ⟨fun A z hz ↦ ?_⟩
  obtain ⟨y, rfl⟩ := hs z
  obtain ⟨C, hCA, hCc, hC⟩ := hY.out _ _ (ho.preimage_closure_subset_closure_preimage hz)
  exact ⟨f '' C, image_subset_iff.mpr hCA, hCc.image f, mem_closure_image hc.continuousAt hC⟩

/-- A type with the discrete topology. -/
def Disc (K : Type) : Type := K

instance (K : Type) [AddCommGroup K] : AddCommGroup (Disc K) := inferInstanceAs (AddCommGroup K)

instance (K : Type) : TopologicalSpace (Disc K) := ⊥

instance (K : Type) : DiscreteTopology (Disc K) := ⟨rfl⟩

variable {K : Type} [AddCommGroup K] [TopologicalSpace K]

/-- The identity map to the discrete copy. -/
def toDisc (k : K) : Disc K := k

/-- The identity map from the discrete copy. -/
def ofDisc (k : Disc K) : K := k

variable (K) in
/-- The group `E(K)`: pairs `(k, s)` with `s` eventually equal to `k`. -/
def Egrp : AddSubgroup (K × (ℕ → Disc K)) where
  carrier := {p | ∃ m, ∀ k, m ≤ k → ofDisc (p.2 k) = p.1}
  zero_mem' := ⟨0, fun _ _ ↦ rfl⟩
  add_mem' := by
    rintro p q ⟨m, hm⟩ ⟨m', hm'⟩
    refine ⟨max m m', fun k hk ↦ ?_⟩
    change ofDisc (p.2 k) + ofDisc (q.2 k) = p.1 + q.1
    rw [hm k (le_of_max_le_left hk), hm' k (le_of_max_le_right hk)]
  neg_mem' := by
    rintro p ⟨m, hm⟩
    refine ⟨m, fun k hk ↦ ?_⟩
    change -ofDisc (p.2 k) = -p.1
    rw [hm k hk]

/-- The projection `E(K) → K`. -/
def proj (e : Egrp K) : K := (e : K × (ℕ → Disc K)).1

theorem continuous_proj : Continuous (proj (K := K)) :=
  continuous_fst.comp continuous_subtypeVal

omit [TopologicalSpace K] in
theorem surjective_proj : Surjective (proj (K := K)) :=
  fun k ↦ ⟨⟨(k, fun _ ↦ toDisc k), 0, fun _ _ ↦ rfl⟩, rfl⟩

theorem isOpenMap_proj : IsOpenMap (proj (K := K)) := by
  classical
  intro O hO
  rw [isOpen_iff_mem_nhds]
  rintro _ ⟨e, he, rfl⟩
  have h := hO.mem_nhds he
  rw [nhds_subtype, mem_comap] at h
  obtain ⟨N, hN, hNO⟩ := h
  rw [nhds_prod_eq, mem_prod_iff] at hN
  obtain ⟨N₁, hN₁, N₂, hN₂, hN⟩ := hN
  obtain ⟨I, hI⟩ := exists_finset_of_mem_nhds hN₂
  refine mem_of_superset hN₁ fun k hk ↦ ?_
  let s : ℕ → Disc K := fun j ↦ if j ∈ I then (e : K × (ℕ → Disc K)).2 j else toDisc k
  have hsE : ((k, s) : K × (ℕ → Disc K)) ∈ Egrp K := by
    refine ⟨I.sup id + 1, fun j hj ↦ ?_⟩
    have hjI : j ∉ I := fun hjI ↦ by
      have := Finset.le_sup (f := id) hjI
      simp only [id] at this
      omega
    simp only [s, hjI, ↓reduceIte]
    rfl
  refine ⟨⟨(k, s), hsE⟩, hNO (hN ⟨hk, hI _ fun j hj ↦ ?_⟩), rfl⟩
  simp only [s, hj, ↓reduceIte]

omit [TopologicalSpace K] in
/-- The second coordinate determines a point of `E(K)`. -/
theorem injective_snd : Injective fun e : Egrp K ↦ (e : K × (ℕ → Disc K)).2 := by
  rintro ⟨⟨k, s⟩, m, hm⟩ ⟨⟨k', s'⟩, m', hm'⟩ he
  simp only at he
  subst he
  have h1 := hm (max m m') (le_max_left _ _)
  have h2 := hm' (max m m') (le_max_right _ _)
  simp only at h1 h2
  exact Subtype.ext (Prod.ext (h1.symm.trans h2) rfl)

/-- Every point of `E(K)` is a `G_δ`-set. -/
theorem isGδ_singleton_E (e : Egrp K) : IsGδ ({e} : Set (Egrp K)) := by
  set s := (e : K × (ℕ → Disc K)).2
  have hs : IsGδ ({s} : Set (ℕ → Disc K)) := by
    have : ({s} : Set (ℕ → Disc K)) = ⋂ j, {t | t j = s j} := by
      ext t
      simp only [mem_singleton_iff, mem_iInter, mem_ofPred_eq]
      exact ⟨fun h j ↦ h ▸ rfl, fun h ↦ funext h⟩
    rw [this]
    exact IsGδ.iInter_of_isOpen fun j ↦
      (isOpen_discrete {s j}).preimage (continuous_apply (A := fun _ : ℕ ↦ Disc K) j)
  have hpre : ({e} : Set (Egrp K)) =
      (fun e : Egrp K ↦ (e : K × (ℕ → Disc K)).2) ⁻¹' {s} := by
    ext e'
    simp only [mem_singleton_iff, mem_preimage]
    exact ⟨fun h ↦ h ▸ rfl, fun h ↦ injective_snd h⟩
  rw [hpre]
  exact hs.preimage (continuous_snd.comp continuous_subtypeVal)

theorem countablyTightSpace_E [CountablyTightSpace K] : CountablyTightSpace (Egrp K) := by
  have : CountablyTightSpace (K × (ℕ → Disc K)) := countablyTightSpace_prod_of_firstCountable
  exact countablyTightSpace_subtype _

end TopologyByExample.OpenProblems.Solutions.OkunevProduct

end
end _Consolidated_004

-- Source: OkunevProduct/Product.lean
section _Consolidated_005

/-!
# The countable factor and the failure of countable tightness in Okunev's product

For `B` in the Cantor space, `Hgrp B` is the group of restrictions to `B` of the maps
`C → ℤ/2` depending on finitely many coordinates, with the topology of pointwise convergence on
`B`. It is countable. Following Okunev (Comment. Math. Univ. Carolin. 37 (1996), proof of
Theorem 1), when `B` is uncountable the product `C_p(X_B, 2) × Hgrp B` does not have countable
tightness (`not_countablyTightSpace_prod`): the pairs `(f_{F,U}, 1_U|_B)`, for `F ⊆ B` finite
and `U` a clopen cylinder missing `F`, where `f_{F,U}` vanishes exactly on `U ∪ F`, accumulate at
zero, but no countable family of them does.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function PiNat

namespace TopologyByExample.OpenProblems.Solutions.OkunevProduct

/-- The maps from the Cantor space to `ℤ/2` depending only on finitely many coordinates. -/
def LC : AddSubgroup (Cantor → ZMod 2) where
  carrier := {f | ∃ N, ∀ x y : Cantor, (∀ k < N, x k = y k) → f x = f y}
  zero_mem' := ⟨0, fun _ _ _ ↦ rfl⟩
  add_mem' := by
    rintro f g ⟨N, hN⟩ ⟨M, hM⟩
    refine ⟨max N M, fun x y h ↦ ?_⟩
    simp only [Pi.add_apply]
    rw [hN x y fun k hk ↦ h k (by omega), hM x y fun k hk ↦ h k (by omega)]
  neg_mem' := by
    rintro f ⟨N, hN⟩
    exact ⟨N, fun x y h ↦ by simp only [Pi.neg_apply, hN x y h]⟩

/-- The tail extension by `false` of a finite word. -/
def extend {N : ℕ} (σ : Fin N → Bool) (k : ℕ) : Bool := if h : k < N then σ ⟨k, h⟩ else false

theorem countable_LC : (LC : Set (Cantor → ZMod 2)).Countable := by
  refine (countable_iUnion fun N : ℕ ↦ countable_range
    fun g : (Fin N → Bool) → ZMod 2 ↦ fun x : Cantor ↦ g fun k ↦ x k).mono ?_
  rintro f ⟨N, hN⟩
  refine mem_iUnion.mpr ⟨N, fun σ ↦ f (extend σ), funext fun x ↦ ?_⟩
  exact hN _ _ fun k hk ↦ by simp only [extend, hk, ↓reduceDIte]

/-- Restriction of maps on the Cantor space to `B`. -/
def resB (B : Set Cantor) : (Cantor → ZMod 2) →+ (B → ZMod 2) where
  toFun f b := f b
  map_zero' := rfl
  map_add' _ _ := rfl

/-- The countable factor `H`. -/
def Hgrp (B : Set Cantor) : AddSubgroup (B → ZMod 2) := LC.map (resB B)

instance (B : Set Cantor) : Countable (Hgrp B) := by
  have : ((Hgrp B : Set (B → ZMod 2))).Countable := by
    rw [Hgrp, AddSubgroup.coe_map]
    exact countable_LC.image _
  exact this.to_subtype

/-- The clopen cylinder determined by a set of words of length `N`. -/
def cyl (N : ℕ) (S : Set (Fin N → Bool)) : Set Cantor := {x | (fun k : Fin N ↦ x k) ∈ S}

theorem isClopen_cyl (N : ℕ) (S : Set (Fin N → Bool)) : IsClopen (cyl N S) := by
  have hc : Continuous fun x : Cantor ↦ fun k : Fin N ↦ x k :=
    continuous_pi fun k ↦ continuous_apply _
  exact ⟨(isClosed_discrete S).preimage hc, (isOpen_discrete S).preimage hc⟩

/-- Disjoint finite sets of the Cantor space are separated by a cylinder. -/
theorem exists_cyl {P Q : Finset Cantor} (h : ∀ p ∈ P, p ∉ Q) :
    ∃ N S, (∀ p ∈ P, p ∈ cyl N S) ∧ ∀ q ∈ Q, q ∉ cyl N S := by
  set N := (P ×ˢ Q).sup fun pq ↦ firstDiff pq.1 pq.2 + 1
  refine ⟨N, (fun p : Cantor ↦ fun k : Fin N ↦ p k) '' P, fun p hp ↦ ⟨p, hp, rfl⟩, ?_⟩
  rintro q hq ⟨p, hp, he⟩
  have hpq : p ≠ q := fun he' ↦ h p hp (he' ▸ hq)
  have hle : firstDiff p q + 1 ≤ N :=
    Finset.le_sup (f := fun pq : Cantor × Cantor ↦ firstDiff pq.1 pq.2 + 1) (b := (p, q))
      (Finset.mem_product.mpr ⟨hp, hq⟩)
  exact apply_firstDiff_ne hpq (congr_fun he ⟨firstDiff p q, by omega⟩)

theorem continuous_ite_of_isClopen {Y : Type*} [TopologicalSpace Y] {S : Set Y}
    [DecidablePred (· ∈ S)] (hS : IsClopen S) (a b : ZMod 2) :
    Continuous fun y ↦ if y ∈ S then a else b := by
  have h := (continuous_boolIndicator_iff_isClopen S).mpr hS
  have he : (fun y ↦ if y ∈ S then a else b) = (fun c : Bool ↦ if c then a else b) ∘
      S.boolIndicator := by
    funext y
    by_cases hy : y ∈ S <;> simp [Set.boolIndicator, hy]
  rw [he]
  exact continuous_of_discreteTopology.comp h

variable {B : Set Cantor}

/-- The data of one member of Okunev's family. -/
structure Idx (B : Set Cantor) where
  /-- The finite set `F ⊆ B`. -/
  F : Finset Cantor
  hF : (F : Set Cantor) ⊆ B
  /-- The length of the cylinder words. -/
  N : ℕ
  /-- The words of the cylinder `U`. -/
  S : Set (Fin N → Bool)
  hd : ∀ x ∈ F, x ∉ cyl N S

instance : Nonempty (Idx B) :=
  ⟨⟨∅, by simp, 0, ∅, by simp⟩⟩

open Classical in
/-- The first coordinate `f_{F,U}`: zero exactly on `U ∪ F`. -/
def fFU (i : Idx B) (x : XB B) : ZMod 2 :=
  if toC x ∈ cyl i.N i.S ∪ (i.F : Set Cantor) then 0 else 1

open Classical in
/-- The indicator of the cylinder `U` on the Cantor space. -/
def indU (i : Idx B) (x : Cantor) : ZMod 2 := if x ∈ cyl i.N i.S then 1 else 0

theorem continuous_fFU (i : Idx B) : Continuous (fFU i) := by
  classical
  have hS : IsClopen (toC (B := B) ⁻¹' (cyl i.N i.S ∪ (i.F : Set Cantor))) := by
    refine ⟨?_, ?_⟩
    · rw [← isOpen_compl_iff, ← preimage_compl]
      exact isOpen_preimage_toC ((isClopen_cyl _ _).isClosed.union
        i.F.finite_toSet.isClosed).isOpen_compl
    · rw [preimage_union]
      refine (isOpen_preimage_toC (isClopen_cyl _ _).isOpen).union ?_
      have : toC (B := B) ⁻¹' (i.F : Set Cantor) = ⋃ x ∈ i.F, {ofC x} := by
        ext y
        refine ⟨fun hy ↦ mem_iUnion₂.mpr ⟨toC y, hy, rfl⟩, fun hy ↦ ?_⟩
        obtain ⟨x, hx, hy⟩ := mem_iUnion₂.mp hy
        rw [mem_singleton_iff.mp hy]
        exact hx
      rw [this]
      exact isOpen_biUnion fun x hx ↦ isOpen_singleton_XB (i.hF hx)
  refine (continuous_ite_of_isClopen hS (0 : ZMod 2) 1).congr fun x ↦ ?_
  by_cases h : toC x ∈ cyl i.N i.S ∪ (i.F : Set Cantor)
  · simp only [fFU, mem_preimage, h, ↓reduceIte]
  · simp only [fFU, mem_preimage, h, ↓reduceIte]

theorem indU_mem (i : Idx B) : indU i ∈ LC :=
  ⟨i.N, fun x y h ↦ by
    have : (fun k : Fin i.N ↦ x k) = fun k : Fin i.N ↦ y k := funext fun k ↦ h k k.isLt
    have hxy : x ∈ cyl i.N i.S ↔ y ∈ cyl i.N i.S := by
      simp only [cyl, mem_ofPred_eq, this]
    by_cases hx : x ∈ cyl i.N i.S
    · simp only [indU, hx, hxy.mp hx, ↓reduceIte]
    · simp only [indU, hx, mt hxy.mpr hx, ↓reduceIte]⟩

/-- The member of Okunev's family indexed by `i`. -/
def elt (i : Idx B) : Kgrp B × Hgrp B :=
  (⟨fFU i, continuous_fFU i⟩, ⟨resB B (indU i), AddSubgroup.mem_map_of_mem _ (indU_mem i)⟩)

theorem zero_mem_closure : (0 : Kgrp B × Hgrp B) ∈ closure (range (elt (B := B))) := by
  classical
  rw [mem_closure_iff_nhds]
  intro t ht
  rw [nhds_prod_eq, mem_prod_iff] at ht
  obtain ⟨t₁, ht₁, t₂, ht₂, ht⟩ := ht
  rw [nhds_subtype, mem_comap] at ht₁ ht₂
  obtain ⟨N₁, hN₁, hN₁t⟩ := ht₁
  obtain ⟨N₂, hN₂, hN₂t⟩ := ht₂
  obtain ⟨I₁, hI₁⟩ := exists_finset_of_mem_nhds hN₁
  obtain ⟨I₂, hI₂⟩ := exists_finset_of_mem_nhds hN₂
  set F : Finset Cantor := (I₁.image toC).filter (· ∈ B) ∪ I₂.image Subtype.val
  set P : Finset Cantor := (I₁.image toC).filter (· ∉ B)
  have hFB : (F : Set Cantor) ⊆ B := by
    intro x hx
    simp only [F, Finset.coe_union, Finset.coe_filter, Finset.coe_image, mem_union,
      mem_ofPred_eq, mem_image] at hx
    rcases hx with ⟨-, h⟩ | ⟨b, -, rfl⟩
    · exact h
    · exact b.property
  obtain ⟨N, S, hP, hF⟩ := exists_cyl (P := P) (Q := F) fun p hp hpF ↦ by
    simp only [P, Finset.mem_filter] at hp
    exact hp.2 (hFB hpF)
  let i : Idx B := ⟨F, hFB, N, S, hF⟩
  refine ⟨elt i, ht ⟨hN₁t (hI₁ _ fun x hx ↦ ?_), hN₂t (hI₂ _ fun b hb ↦ ?_)⟩, i, rfl⟩
  · change fFU i x = 0
    by_cases hxB : toC x ∈ B
    · have : toC x ∈ F := Finset.mem_union_left _
        (Finset.mem_filter.mpr ⟨Finset.mem_image_of_mem _ hx, hxB⟩)
      simp only [fFU, mem_union, SetLike.mem_coe, this, or_true, ↓reduceIte, i]
    · have : toC x ∈ cyl N S := hP _ (Finset.mem_filter.mpr ⟨Finset.mem_image_of_mem _ hx, hxB⟩)
      simp only [fFU, mem_union, this, SetLike.mem_coe, true_or, ↓reduceIte, i]
  · change indU i b = 0
    have : (b : Cantor) ∉ cyl N S := hF _ (Finset.mem_union_right _ (Finset.mem_image_of_mem _ hb))
    simp only [indU, this, ↓reduceIte, i]

/-- **Okunev's product is not countably tight.** -/
theorem not_countablyTightSpace_prod (hB : ¬ B.Countable) :
    ¬ CountablyTightSpace (Kgrp B × Hgrp B) := by
  classical
  intro h
  obtain ⟨C, hCS, hCc, hC⟩ := h.out _ _ (zero_mem_closure (B := B))
  choose! g hg using fun c (hc : c ∈ C) ↦ hCS hc
  have hFs : (⋃ c ∈ C, ((g c).F : Set Cantor)).Countable :=
    hCc.biUnion fun c _ ↦ (g c).F.finite_toSet.countable
  obtain ⟨b, hbB, hbF⟩ : ∃ b ∈ B, b ∉ ⋃ c ∈ C, ((g c).F : Set Cantor) := by
    by_contra hn
    push Not at hn
    exact hB (hFs.mono hn)
  let O : Set (Kgrp B × Hgrp B) :=
    {t | (t.1 : XB B → ZMod 2) (ofC b) = 0 ∧ (t.2 : B → ZMod 2) ⟨b, hbB⟩ = 0}
  have hO : IsOpen O := by
    have h1 : Continuous fun t : Kgrp B × Hgrp B ↦ (t.1 : XB B → ZMod 2) (ofC b) :=
      (continuous_apply _).comp (continuous_subtypeVal.comp continuous_fst)
    have h2 : Continuous fun t : Kgrp B × Hgrp B ↦ (t.2 : B → ZMod 2) ⟨b, hbB⟩ :=
      (continuous_apply _).comp (continuous_subtypeVal.comp continuous_snd)
    exact ((isOpen_discrete {0}).preimage h1).inter ((isOpen_discrete {0}).preimage h2)
  obtain ⟨c, ⟨hc1, hc2⟩, hcC⟩ := mem_closure_iff.mp hC O hO ⟨rfl, rfl⟩
  rw [← hg c hcC] at hc1 hc2
  have hbF' : b ∉ ((g c).F : Set Cantor) := fun hb ↦ hbF (mem_iUnion₂.mpr ⟨c, hcC, hb⟩)
  change fFU (g c) (ofC b) = 0 at hc1
  change indU (g c) b = 0 at hc2
  by_cases hbU : b ∈ cyl (g c).N (g c).S
  · simp only [indU, hbU, ↓reduceIte, one_ne_zero] at hc2
  · have : toC (ofC (B := B) b) ∉ cyl (g c).N (g c).S ∪ ((g c).F : Set Cantor) :=
      fun h ↦ h.elim hbU hbF'
    simp only [fFU, this, ↓reduceIte, one_ne_zero] at hc1

end TopologyByExample.OpenProblems.Solutions.OkunevProduct

end
end _Consolidated_005
