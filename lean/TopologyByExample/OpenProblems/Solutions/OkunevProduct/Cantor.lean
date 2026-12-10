/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.MetricSpace.PiNat
public import Mathlib.SetTheory.Cardinal.Continuum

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
  simp [Cantor, two_power_aleph0]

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
