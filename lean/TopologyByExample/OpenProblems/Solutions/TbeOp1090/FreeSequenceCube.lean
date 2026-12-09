/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1090.Cases
public import TopologyByExample.OpenProblems.Solutions.Sapirovskii.Mapping
public import TopologyByExample.Spaces.CompactHausdorffBatch7ScatteredRadial

/-!
# The reduction of Dow and Guerrero Sánchez

A space `X` has a `ℙ`-diagonal if the complement of its diagonal is covered by compact sets
`A f`, `f : ℕ → ℕ`, monotone for the pointwise order (`HasPDiagonal`). Dow and Guerrero Sánchez
showed that a compact Hausdorff space with a `ℙ`-diagonal that contains a free sequence of length
`ω₁` has a closed subset mapping continuously onto the Cantor cube `2^{ω₁}`. With the theorem of
Cascales, Orihuela and Tkachuk for countably tight spaces and Arhangel'skiĭ's free-sequence theorem,
this gives the reduction `ReductionToCantorCube` used in Dow and Hart's solution of the metrization
problem for compact spaces with a `ℙ`-diagonal.

The proof argues by contradiction with Šapirovskiĭ's theorem: if no closed subset maps onto
`2^{ω₁}`, every nonempty closed set has a point with a countable local `π`-base inside that set.
Let `x` be the free sequence and `Y` the union of the closures of its proper initial segments.
A maximal family `𝓕` of nonempty subsets of `Y` containing the closures of their countable
subsets, containing the tails of `x` and closed under binary intersections, is closed under
countable intersections and contains `sig H` (the union of the closures of the countable subsets
of `H`) whenever `H ⊆ Y` meets every member. The original argument then takes a countable
elementary submodel; here it is replaced by an explicit countable closure (`ClosureData`): a
countable set `D` of points and a countable subfamily `𝒜 ⊆ 𝓕` closed under the finitely many
operations the proof uses. The closed set `Z = ⋂_{S ∈ 𝒜} closure (S ∩ D)` is nonempty and misses
`D`. Choosing `y ∈ D` and `z ∈ Z` with `(y, z) ∈ A h₀`, every open set meeting `Z` contains pairs
from members of `𝒜` lying in `bigK A t` for every finite sequence `t` above `h₀` (`exists_pair`).
A recursion along a countable local `π`-base of `Z` at a point `p` then produces pairs in a single
`A h` accumulating at `(p, p)`, contradicting that `A h` is closed and misses the diagonal.

The convergence of the free sequence, obtained in the original from a theorem of Juhász and
Szentmiklóssy, is not needed by this argument.

## Main results

* `false_of_hasPDiagonal_of_freeSequence`: the main lemma, with the conclusion of Šapirovskiĭ's
  theorem as a hypothesis;
* `exists_isClosed_surjective_cantorCube_of_hasPDiagonal_of_freeSequence`: Theorem 2.4 of Dow and
  Guerrero Sánchez, in free-sequence form;
* `reductionToCantorCube`: the proposition `ReductionToCantorCube`.

## References

* A. Dow and D. Guerrero Sánchez, *Domination conditions under which a compact space is
  metrisable*, Bull. Aust. Math. Soc. 91 (2015) 502–507, Theorem 2.4.
* B. E. Šapirovskiĭ, *Maps onto Tikhonov cubes*, Russian Math. Surveys 35:3 (1980) 145–156.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1090

namespace DGS

/-! ## Sets attached to a free sequence -/

section Free

variable {X : Type*} [TopologicalSpace X] (x : OmegaOne → X)

/-- The union of the closures of the proper initial segments of `x`. -/
def initClosure : Set X := ⋃ α, closure (x '' Iio α)

/-- The part of `initClosure x` in the closure of the tail of `x` from `α` on. -/
def tailSet (α : OmegaOne) : Set X := initClosure x ∩ closure (x '' Ici α)

/-- A subset of `initClosure x` containing the closure of each of its countable subsets. -/
def IsBdd (S : Set X) : Prop := S ⊆ initClosure x ∧ ∀ C ⊆ S, C.Countable → closure C ⊆ S

/-- The union of the closures of the countable subsets of `H`. -/
def sig (H : Set X) : Set X := {u | ∃ C ⊆ H, C.Countable ∧ u ∈ closure C}

variable {x}

theorem closure_image_Iio_mono {α β : OmegaOne} (h : α ≤ β) :
    closure (x '' Iio α) ⊆ closure (x '' Iio β) :=
  closure_mono (image_mono (Iio_subset_Iio h))

theorem closure_image_Iio_subset (α : OmegaOne) : closure (x '' Iio α) ⊆ initClosure x :=
  subset_iUnion (fun α ↦ closure (x '' Iio α)) α

/-- A countable subset of `initClosure x` lies in the closure of an initial segment. -/
theorem exists_subset_closure_Iio {C : Set X} (hC : C ⊆ initClosure x) (hc : C.Countable) :
    ∃ β, C ⊆ closure (x '' Iio β) := by
  have h : ∀ c : C, ∃ α, (c : X) ∈ closure (x '' Iio α) := fun c ↦ mem_iUnion.1 (hC c.property)
  choose a ha using h
  have := hc.to_subtype
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable (countable_range a)
  exact ⟨β, fun c hc ↦ closure_image_Iio_mono (hβ (mem_range_self ⟨c, hc⟩)) (ha ⟨c, hc⟩)⟩

theorem closure_subset_initClosure {C : Set X} (hC : C ⊆ initClosure x) (hc : C.Countable) :
    closure C ⊆ initClosure x := by
  obtain ⟨β, hβ⟩ := exists_subset_closure_Iio hC hc
  exact (closure_minimal hβ isClosed_closure).trans (closure_image_Iio_subset β)

theorem isBdd_tailSet (α : OmegaOne) : IsBdd x (tailSet x α) :=
  ⟨inter_subset_left, fun _ hC hc ↦ subset_inter
    (closure_subset_initClosure (hC.trans inter_subset_left) hc)
    (closure_minimal (hC.trans inter_subset_right) isClosed_closure)⟩

theorem mem_tailSet_self (α : OmegaOne) : x α ∈ tailSet x α := by
  obtain ⟨β, hβ⟩ := exists_gt α
  exact ⟨closure_image_Iio_subset β (subset_closure (mem_image_of_mem x hβ)),
    subset_closure (mem_image_of_mem x (mem_Ici.2 le_rfl))⟩

theorem tailSet_anti {α β : OmegaOne} (h : α ≤ β) : tailSet x β ⊆ tailSet x α :=
  inter_subset_inter_right _ (closure_mono (image_mono (Ici_subset_Ici.2 h)))

theorem tailSet_inter (α β : OmegaOne) : tailSet x α ∩ tailSet x β = tailSet x (max α β) := by
  refine Subset.antisymm ?_ (subset_inter (tailSet_anti (le_max_left _ _))
    (tailSet_anti (le_max_right _ _)))
  rcases le_total α β with h | h
  · rw [max_eq_right h]; exact inter_subset_right
  · rw [max_eq_left h]; exact inter_subset_left

theorem exists_not_mem_tailSet
    (hfree : ∀ α, Disjoint (closure (x '' Iio α)) (closure (x '' Ici α)))
    {y : X} (hy : y ∈ initClosure x) : ∃ α, y ∉ tailSet x α := by
  obtain ⟨α, hα⟩ := mem_iUnion.1 hy
  exact ⟨α, fun h ↦ disjoint_left.1 (hfree α) hα h.2⟩

theorem IsBdd.inter {S T : Set X} (hS : IsBdd x S) (hT : IsBdd x T) : IsBdd x (S ∩ T) :=
  ⟨inter_subset_left.trans hS.1, fun C hC hc ↦ subset_inter
    (hS.2 C (hC.trans inter_subset_left) hc) (hT.2 C (hC.trans inter_subset_right) hc)⟩

theorem IsBdd.iInter {S : ℕ → Set X} (hS : ∀ n, IsBdd x (S n)) : IsBdd x (⋂ n, S n) :=
  ⟨(iInter_subset S 0).trans (hS 0).1, fun C hC hc ↦ subset_iInter fun n ↦
    (hS n).2 C (hC.trans (iInter_subset S n)) hc⟩

theorem subset_sig (H : Set X) : H ⊆ sig H :=
  fun u hu ↦ ⟨{u}, singleton_subset_iff.2 hu, countable_singleton u, subset_closure rfl⟩

theorem sig_mono {H H' : Set X} (h : H ⊆ H') : sig H ⊆ sig H' :=
  fun _ ⟨C, hC, hc, hu⟩ ↦ ⟨C, hC.trans h, hc, hu⟩

theorem isBdd_sig {H : Set X} (hH : H ⊆ initClosure x) : IsBdd x (sig H) := by
  have hsub : sig H ⊆ initClosure x := fun u ⟨C, hC, hc, hu⟩ ↦
    closure_subset_initClosure (hC.trans hH) hc hu
  refine ⟨hsub, fun C' hC' hc' ↦ ?_⟩
  have h : ∀ c : C', ∃ C ⊆ H, C.Countable ∧ (c : X) ∈ closure C := fun c ↦ hC' c.property
  choose E hEH hEc hcE using h
  have := hc'.to_subtype
  refine fun u hu ↦ ⟨⋃ c, E c, iUnion_subset hEH, countable_iUnion hEc, ?_⟩
  refine closure_minimal (fun c hc ↦ ?_) isClosed_closure hu
  exact closure_mono (subset_iUnion E ⟨c, hc⟩) (hcE ⟨c, hc⟩)

/-- If a decreasing sequence of nonempty sets each contains the closure of each of its countable
subsets, then in a compact space the sequence has nonempty intersection. -/
theorem nonempty_iInter_of_isBdd [CompactSpace X] {G : ℕ → Set X} (hG : Antitone G)
    (hne : ∀ n, (G n).Nonempty) (hB : ∀ n, IsBdd x (G n)) : (⋂ n, G n).Nonempty := by
  choose g hg using hne
  let K : ℕ → Set X := fun n ↦ closure (g '' Ici n)
  have hK : ∀ n, K n ⊆ G n := fun n ↦ (hB n).2 _
    (by rintro _ ⟨m, hm, rfl⟩; exact hG hm (hg m)) ((Ici n).to_countable.image g)
  have hKne : (⋂ n, K n).Nonempty :=
    IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed K
      (fun n ↦ closure_mono (image_mono (Ici_subset_Ici.2 n.le_succ)))
      (fun n ↦ ⟨g n, subset_closure (mem_image_of_mem g (mem_Ici.2 le_rfl))⟩)
      isClosed_closure.isCompact (fun _ ↦ isClosed_closure)
  exact hKne.mono (iInter_mono hK)

end Free

/-! ## A maximal family of bounded sets -/

section Family

variable {X : Type*} [TopologicalSpace X] (x : OmegaOne → X)

/-- A family of nonempty sets satisfying `IsBdd x`, containing every `tailSet x α` and closed
under binary intersections. -/
def IsGood (𝓕 : Set (Set X)) : Prop :=
  (∀ S ∈ 𝓕, IsBdd x S ∧ S.Nonempty) ∧ (∀ α, tailSet x α ∈ 𝓕) ∧ ∀ S ∈ 𝓕, ∀ T ∈ 𝓕, S ∩ T ∈ 𝓕

/-- `H` meets every member of `𝓕`. -/
def Pos (𝓕 : Set (Set X)) (H : Set X) : Prop := ∀ S ∈ 𝓕, (S ∩ H).Nonempty

variable {x}

omit [TopologicalSpace X] in
theorem Pos.mono {𝓕 : Set (Set X)} {H H' : Set X} (h : Pos 𝓕 H) (hH : H ⊆ H') : Pos 𝓕 H' :=
  fun S hS ↦ (h S hS).mono (inter_subset_inter_right S hH)

omit [TopologicalSpace X] in
theorem exists_inter_eq_empty_of_not_pos {𝓕 : Set (Set X)} {H : Set X} (h : ¬ Pos 𝓕 H) :
    ∃ G ∈ 𝓕, G ∩ H = ∅ := by
  simp only [Pos, not_forall, exists_prop, not_nonempty_iff_eq_empty] at h
  exact h

theorem isGood_range_tailSet : IsGood x (range (tailSet x)) := by
  refine ⟨?_, fun α ↦ mem_range_self α, ?_⟩
  · rintro _ ⟨α, rfl⟩
    exact ⟨isBdd_tailSet α, ⟨x α, mem_tailSet_self α⟩⟩
  · rintro _ ⟨α, rfl⟩ _ ⟨β, rfl⟩
    exact ⟨max α β, (tailSet_inter α β).symm⟩

theorem exists_maximal_isGood : ∃ 𝓕, Maximal (IsGood x) 𝓕 := by
  obtain ⟨m, -, hm⟩ := zorn_subset_nonempty {𝓕 | IsGood x 𝓕} (fun c hc hch hne ↦ by
    refine ⟨⋃₀ c, ⟨?_, fun α ↦ ?_, ?_⟩, fun s hs ↦ subset_sUnion_of_mem hs⟩
    · rintro S ⟨𝓖, h𝓖, hS⟩
      exact (hc h𝓖).1 S hS
    · obtain ⟨𝓖, h𝓖⟩ := hne
      exact ⟨𝓖, h𝓖, (hc h𝓖).2.1 α⟩
    · rintro S ⟨𝓖₁, h₁, hS⟩ T ⟨𝓖₂, h₂, hT⟩
      rcases hch.total h₁ h₂ with h | h
      · exact ⟨𝓖₂, h₂, (hc h₂).2.2 S (h hS) T hT⟩
      · exact ⟨𝓖₁, h₁, (hc h₁).2.2 S hS T (h hT)⟩) _ isGood_range_tailSet
  exact ⟨m, hm⟩

variable {𝓕 : Set (Set X)} [CompactSpace X]

omit [CompactSpace X] in
/-- A bounded set meeting every member of a maximal good family belongs to it. -/
theorem mem_of_maximal (h𝓕 : Maximal (IsGood x) 𝓕) {E : Set X} (hE : IsBdd x E)
    (hpos : Pos 𝓕 E) : E ∈ 𝓕 := by
  obtain ⟨hmem, htail, hinter⟩ := h𝓕.1
  let 𝓕' : Set (Set X) := {S | S ∈ 𝓕 ∨ S = E ∨ ∃ T ∈ 𝓕, S = E ∩ T}
  have hEne : E.Nonempty := (hpos _ (htail ⊥)).mono inter_subset_right
  have hgood : IsGood x 𝓕' := by
    refine ⟨?_, fun α ↦ Or.inl (htail α), ?_⟩
    · rintro S (hS | rfl | ⟨T, hT, rfl⟩)
      · exact hmem S hS
      · exact ⟨hE, hEne⟩
      · exact ⟨hE.inter (hmem T hT).1, by rw [inter_comm]; exact hpos T hT⟩
    · have key : ∀ T ∈ 𝓕, E ∩ T ∈ 𝓕' := fun T hT ↦ Or.inr (Or.inr ⟨T, hT, rfl⟩)
      rintro S (hS | rfl | ⟨T, hT, rfl⟩) S' (hS' | rfl | ⟨T', hT', rfl⟩)
      · exact Or.inl (hinter S hS S' hS')
      · rw [inter_comm]; exact key S hS
      · rw [inter_left_comm]; exact key _ (hinter S hS T' hT')
      · exact key S' hS'
      · rw [inter_self]; exact Or.inr (Or.inl rfl)
      · rw [← inter_assoc, inter_self]; exact key T' hT'
      · rw [inter_assoc]; exact key _ (hinter T hT S' hS')
      · rw [inter_right_comm, inter_self]; exact key T hT
      · rw [← inter_inter_distrib_left]; exact key _ (hinter T hT T' hT')
  exact h𝓕.2 hgood (fun S hS ↦ Or.inl hS) (Or.inr (Or.inl rfl))

/-- A maximal good family is closed under countable intersections. -/
theorem iInter_mem_of_maximal (h𝓕 : Maximal (IsGood x) 𝓕) {S : ℕ → Set X} (hS : ∀ n, S n ∈ 𝓕) :
    ⋂ n, S n ∈ 𝓕 := by
  obtain ⟨hmem, -, hinter⟩ := h𝓕.1
  refine mem_of_maximal h𝓕 (IsBdd.iInter fun n ↦ (hmem _ (hS n)).1) fun T hT ↦ ?_
  let G : ℕ → Set X := fun n ↦ Nat.rec (motive := fun _ ↦ Set X) (T ∩ S 0)
    (fun n G ↦ G ∩ S (n + 1)) n
  have hGmem : ∀ n, G n ∈ 𝓕 := by
    intro n
    induction n with
    | zero => exact hinter T hT _ (hS 0)
    | succ n ih => exact hinter _ ih _ (hS (n + 1))
  have hGanti : Antitone G := antitone_nat_of_succ_le fun n ↦ inter_subset_left
  have hGS : ∀ n, G n ⊆ S n := by
    intro n
    cases n with
    | zero => exact inter_subset_right
    | succ n => exact inter_subset_right
  have hGT : G 0 ⊆ T := inter_subset_left
  refine (nonempty_iInter_of_isBdd hGanti (fun n ↦ (hmem _ (hGmem n)).2)
    (fun n ↦ (hmem _ (hGmem n)).1)).mono fun y hy ↦ ?_
  rw [mem_iInter] at hy
  exact ⟨hGT (hy 0), mem_iInter.2 fun n ↦ hGS n (hy n)⟩

omit [CompactSpace X] in
/-- If `H ⊆ initClosure x` meets every member of a maximal good family, so does `sig H`, which
then belongs to the family. -/
theorem sig_mem_of_maximal (h𝓕 : Maximal (IsGood x) 𝓕) {H : Set X} (hH : H ⊆ initClosure x)
    (hpos : Pos 𝓕 H) : sig H ∈ 𝓕 :=
  mem_of_maximal h𝓕 (isBdd_sig hH) (hpos.mono (subset_sig H))

end Family

/-! ## A countable closure -/

/-- Closing a countable set under countably-valued ternary operations, keeping only elements
satisfying a predicate `p`. -/
theorem exists_countable_closed {T : Type*} (p : T → Prop) (G : T → T → T → Set T)
    (hG : ∀ a b c, (G a b c).Countable) {S₀ : Set T} (hS₀ : S₀.Countable) (hp₀ : ∀ e ∈ S₀, p e) :
    ∃ S : Set T, S.Countable ∧ S₀ ⊆ S ∧ (∀ e ∈ S, p e) ∧
      ∀ a ∈ S, ∀ b ∈ S, ∀ c ∈ S, ∀ e ∈ G a b c, p e → e ∈ S := by
  let step : Set T → Set T := fun s ↦
    s ∪ ⋃ a ∈ s, ⋃ b ∈ s, ⋃ c ∈ s, {e | e ∈ G a b c ∧ p e}
  let s : ℕ → Set T := fun n ↦ Nat.rec (motive := fun _ ↦ Set T) S₀ (fun _ s ↦ step s) n
  have hs : ∀ n, (s n).Countable ∧ ∀ e ∈ s n, p e := by
    intro n
    induction n with
    | zero => exact ⟨hS₀, hp₀⟩
    | succ n ih =>
      refine ⟨ih.1.union (ih.1.biUnion fun a _ ↦ ih.1.biUnion fun b _ ↦ ih.1.biUnion
        fun c _ ↦ (hG a b c).mono fun _ he ↦ he.1), fun e he ↦ ?_⟩
      rcases he with he | he
      · exact ih.2 e he
      · simp only [mem_iUnion, mem_ofPred_eq] at he
        obtain ⟨_, _, _, _, _, _, -, he⟩ := he
        exact he
  have hmono : Monotone s := monotone_nat_of_le_succ fun n ↦ subset_union_left
  refine ⟨⋃ n, s n, countable_iUnion fun n ↦ (hs n).1, subset_iUnion s 0,
    fun e he ↦ ?_, fun a ha b hb c hc e he hpe ↦ ?_⟩
  · obtain ⟨n, hn⟩ := mem_iUnion.1 he
    exact (hs n).2 e hn
  · obtain ⟨i, hi⟩ := mem_iUnion.1 ha
    obtain ⟨j, hj⟩ := mem_iUnion.1 hb
    obtain ⟨k, hk⟩ := mem_iUnion.1 hc
    let N := max i (max j k)
    refine mem_iUnion.2 ⟨N + 1, Or.inr ?_⟩
    simp only [mem_iUnion, mem_ofPred_eq]
    exact ⟨a, hmono (le_max_left _ _) hi, b, hmono ((le_max_left _ _).trans (le_max_right _ _)) hj,
      c, hmono ((le_max_right _ _).trans (le_max_right _ _)) hk, he, hpe⟩

section Closure

variable {X : Type*} [TopologicalSpace X]

/-- The points `z` of `F` with `(y, z) ∈ bigK A t`. -/
def Hs (A : (ℕ → ℕ) → Set (X × X)) (F : Set X) (y : X) (t : List ℕ) : Set X :=
  {z | z ∈ F ∧ (y, z) ∈ bigK A t}

/-- The points `y` of `F` such that `Hs A F y t` meets every member of `𝓕`. -/
def Fdot (A : (ℕ → ℕ) → Set (X × X)) (𝓕 : Set (Set X)) (F : Set X) (t : List ℕ) : Set X :=
  {y | y ∈ F ∧ Pos 𝓕 (Hs A F y t)}

/-- The countable data replacing the countable elementary submodel of Dow and Guerrero Sánchez:
a countable set `D` of points and a countable subfamily `𝒜` of `𝓕`, closed under the operations
used in the proof. -/
structure ClosureData (x : OmegaOne → X) (A : (ℕ → ℕ) → Set (X × X)) (𝓕 : Set (Set X))
    (Ft : List ℕ → Set X) (F₀ : Set X) (D : Set X) (𝒜 : Set (Set X)) : Prop where
  /-- `D` is countable. -/
  countable_D : D.Countable
  /-- `𝒜` is countable. -/
  countable_𝒜 : 𝒜.Countable
  /-- `𝒜` is a subfamily of `𝓕`. -/
  subset_𝓕 : 𝒜 ⊆ 𝓕
  /-- The points of `D` lie in the closure of an initial segment. -/
  D_subset : D ⊆ initClosure x
  /-- `𝒜` is closed under binary intersections. -/
  inter_mem : ∀ S ∈ 𝒜, ∀ T ∈ 𝒜, S ∩ T ∈ 𝒜
  /-- Every member of `𝒜` meets `D`. -/
  nonempty : ∀ S ∈ 𝒜, (S ∩ D).Nonempty
  /-- Every point of `D` lies outside some member of `𝒜`. -/
  avoid : ∀ d ∈ D, ∃ S ∈ 𝒜, d ∉ S
  /-- The sets `Ft t` are in `𝒜`. -/
  Ft_mem : ∀ t, Ft t ∈ 𝒜
  /-- `F₀` is in `𝒜`. -/
  F₀_mem : F₀ ∈ 𝒜
  /-- A witness in `𝒜` that `Hs A (Ft t) y t` does not meet every member of `𝓕`. -/
  witness : ∀ y ∈ D, ∀ t, ¬ Pos 𝓕 (Hs A (Ft t) y t) → ∃ G ∈ 𝒜, G ∩ Hs A (Ft t) y t = ∅
  /-- `sig (Fdot A 𝓕 F t)` is in `𝒜` when it can be. -/
  sig_Fdot : ∀ F ∈ 𝒜, ∀ t, Pos 𝓕 (Fdot A 𝓕 F t) → sig (Fdot A 𝓕 F t) ∈ 𝒜
  /-- `sig (Hs A F y t)` is in `𝒜` when it can be. -/
  sig_Hs : ∀ y ∈ D, ∀ F ∈ 𝒜, ∀ t, Pos 𝓕 (Hs A F y t) → sig (Hs A F y t) ∈ 𝒜
  /-- Points of `D ∩ sig (Fdot A 𝓕 F t)` are in the closure of `D ∩ Fdot A 𝓕 F t`. -/
  closure_Fdot : ∀ F ∈ 𝒜, ∀ t, ∀ u ∈ D, u ∈ sig (Fdot A 𝓕 F t) →
    u ∈ closure (D ∩ Fdot A 𝓕 F t)
  /-- Points of `D ∩ sig (Hs A F y t)` are in the closure of `D ∩ Hs A F y t`. -/
  closure_Hs : ∀ y ∈ D, ∀ F ∈ 𝒜, ∀ t, ∀ u ∈ D, u ∈ sig (Hs A F y t) →
    u ∈ closure (D ∩ Hs A F y t)

theorem exists_closureData {x : OmegaOne → X}
    (hfree : ∀ α, Disjoint (closure (x '' Iio α)) (closure (x '' Ici α)))
    (A : (ℕ → ℕ) → Set (X × X)) {𝓕 : Set (Set X)} (h𝓕 : Maximal (IsGood x) 𝓕)
    {Ft : List ℕ → Set X} (hFt : ∀ t, Ft t ∈ 𝓕) {F₀ : Set X} (hF₀ : F₀ ∈ 𝓕) :
    ∃ D 𝒜, ClosureData x A 𝓕 Ft F₀ D 𝒜 := by
  classical
  have : Nonempty X := ⟨x ⊥⟩
  obtain ⟨hmem, htail, hinter⟩ := h𝓕.1
  let ok : X ⊕ Set X → Prop := Sum.elim (· ∈ initClosure x) (· ∈ 𝓕)
  let pc : Set X → X → Set (X ⊕ Set X) := fun N u ↦
    if h : ∃ C ⊆ N, C.Countable ∧ u ∈ closure C then Sum.inl '' h.choose else ∅
  have hpc : ∀ N u, (pc N u).Countable := by
    intro N u
    simp only [pc]
    split_ifs with h
    · exact h.choose_spec.2.1.image _
    · exact countable_empty
  have hpc_ok : ∀ N u, N ⊆ initClosure x → ∀ e ∈ pc N u, ok e := by
    intro N u hN e he
    simp only [pc] at he
    split_ifs at he with h
    · obtain ⟨c, hc, rfl⟩ := he
      exact hN (h.choose_spec.1 hc)
    · exact absurd he (notMem_empty e)
  have hpc_spec : ∀ N u, u ∈ sig N → ∃ C ⊆ N, u ∈ closure C ∧ Sum.inl '' C ⊆ pc N u := by
    intro N u hu
    have hu' : ∃ C ⊆ N, C.Countable ∧ u ∈ closure C := hu
    refine ⟨_, hu'.choose_spec.1, hu'.choose_spec.2.2, ?_⟩
    simp only [pc, dite_eq_left hu', subset_rfl]
  let G1 : X ⊕ Set X → Set (X ⊕ Set X) := fun a ↦ match a with
    | .inl y => {.inr (tailSet x (Classical.epsilon fun α ↦ y ∉ tailSet x α))} ∪
        ⋃ t, {.inr (Classical.epsilon fun G ↦ G ∈ 𝓕 ∧ G ∩ Hs A (Ft t) y t = ∅)}
    | .inr S => {.inl (Classical.epsilon (· ∈ S))} ∪ ⋃ t, {.inr (sig (Fdot A 𝓕 S t))}
  let G2 : X ⊕ Set X → X ⊕ Set X → Set (X ⊕ Set X) := fun a b ↦ match a, b with
    | .inr S, .inr T => {.inr (S ∩ T)}
    | .inl y, .inr F => ⋃ t, {.inr (sig (Hs A F y t))}
    | .inr F, .inl u => ⋃ t, pc (Fdot A 𝓕 F t) u
    | .inl _, .inl _ => ∅
  let G3 : X ⊕ Set X → X ⊕ Set X → X ⊕ Set X → Set (X ⊕ Set X) := fun a b c ↦
    match a, b, c with
    | .inl y, .inr F, .inl u => ⋃ t, pc (Hs A F y t) u
    | _, _, _ => ∅
  let G : X ⊕ Set X → X ⊕ Set X → X ⊕ Set X → Set (X ⊕ Set X) := fun a b c ↦
    G1 a ∪ G2 a b ∪ G3 a b c
  have hG : ∀ a b c, (G a b c).Countable := by
    intro a b c
    rcases a with y | S <;> rcases b with u | T <;> rcases c with v | U <;>
      simp only [G, G1, G2, G3] <;>
      repeat' first | intro _ | apply Set.Countable.union | apply countable_iUnion |
        exact countable_singleton _ | exact countable_empty | exact hpc _ _
  let S₀ : Set (X ⊕ Set X) := insert (.inr F₀) (range fun t ↦ .inr (Ft t))
  have hS₀ : S₀.Countable := (countable_range _).insert _
  have hok₀ : ∀ e ∈ S₀, ok e := by
    rintro e (rfl | ⟨t, rfl⟩)
    · exact hF₀
    · exact hFt t
  obtain ⟨S, hSc, hS₀S, hSok, hcl⟩ := exists_countable_closed ok G hG hS₀ hok₀
  have h𝒜 : ∀ F, .inr F ∈ S → F ∈ 𝓕 := fun F hF ↦ hSok _ hF
  have hD : ∀ y, .inl y ∈ S → y ∈ initClosure x := fun y hy ↦ hSok _ hy
  have hsub : ∀ F, .inr F ∈ S → F ⊆ initClosure x := fun F hF ↦ (hmem F (h𝒜 F hF)).1.1
  -- points of a named subset `N` of a member are reached
  have hnamed : ∀ N u, N ⊆ initClosure x → u ∈ sig N → pc N u ⊆ S →
      u ∈ closure (Sum.inl ⁻¹' S ∩ N) := by
    intro N u hN hu hpcS
    obtain ⟨C, hCN, huC, hCpc⟩ := hpc_spec N u hu
    exact closure_mono (show C ⊆ Sum.inl ⁻¹' S ∩ N from
      fun c hc ↦ ⟨hpcS (hCpc (mem_image_of_mem _ hc)), hCN hc⟩) huC
  refine ⟨Sum.inl ⁻¹' S, Sum.inr ⁻¹' S, ⟨hSc.preimage Sum.inl_injective,
    hSc.preimage Sum.inr_injective, h𝒜, hD, ?_, ?_, ?_, fun t ↦ hS₀S (Or.inr ⟨t, rfl⟩),
    hS₀S (Or.inl rfl), ?_, ?_, ?_, ?_, ?_⟩⟩
  · intro F hF T hT
    exact hcl _ hF _ hT _ hT _ (Or.inl (Or.inr rfl)) (hinter F (h𝒜 F hF) T (h𝒜 T hT))
  · intro F hF
    have hne := (hmem F (h𝒜 F hF)).2
    have hε : Classical.epsilon (· ∈ F) ∈ F := Classical.epsilon_spec hne
    exact ⟨_, hε, hcl _ hF _ hF _ hF _ (Or.inl (Or.inl (Or.inl rfl))) (hsub F hF hε)⟩
  · intro d hd
    obtain ⟨α, hα⟩ := exists_not_mem_tailSet hfree (hD d hd)
    have hε := Classical.epsilon_spec (p := fun α ↦ d ∉ tailSet x α) ⟨α, hα⟩
    exact ⟨_, hcl _ hd _ hd _ hd _ (Or.inl (Or.inl (Or.inl rfl))) (htail _), hε⟩
  · intro y hy t hpos
    obtain ⟨G', hG'⟩ := exists_inter_eq_empty_of_not_pos hpos
    have hε := Classical.epsilon_spec
      (p := fun G ↦ G ∈ 𝓕 ∧ G ∩ Hs A (Ft t) y t = ∅) ⟨G', hG'⟩
    exact ⟨_, hcl _ hy _ hy _ hy _ (Or.inl (Or.inl (Or.inr (mem_iUnion.2 ⟨t, rfl⟩)))) hε.1, hε.2⟩
  · intro F hF t hpos
    exact hcl _ hF _ hF _ hF _ (Or.inl (Or.inl (Or.inr (mem_iUnion.2 ⟨t, rfl⟩))))
      (sig_mem_of_maximal h𝓕 (fun z hz ↦ hsub F hF hz.1) hpos)
  · intro y hy F hF t hpos
    exact hcl _ hy _ hF _ hF _ (Or.inl (Or.inr (mem_iUnion.2 ⟨t, rfl⟩)))
      (sig_mem_of_maximal h𝓕 (fun z hz ↦ hsub F hF hz.1) hpos)
  · intro F hF t u hu hsig
    have hN : Fdot A 𝓕 F t ⊆ initClosure x := fun z hz ↦ hsub F hF hz.1
    exact hnamed _ u hN hsig fun e he ↦ hcl _ hF _ hu _ hu _
      (Or.inl (Or.inr (mem_iUnion.2 ⟨t, he⟩))) (hpc_ok _ u hN e he)
  · intro y hy F hF t u hu hsig
    have hN : Hs A F y t ⊆ initClosure x := fun z hz ↦ hsub F hF hz.1
    exact hnamed _ u hN hsig fun e he ↦ hcl _ hy _ hF _ hu _
      (Or.inr (mem_iUnion.2 ⟨t, he⟩)) (hpc_ok _ u hN e he)

end Closure

/-! ## The closed set `Z` and the key claim -/

section Key

variable {X : Type*} [TopologicalSpace X] {x : OmegaOne → X} {A : (ℕ → ℕ) → Set (X × X)}
  {𝓕 : Set (Set X)} {Ft : List ℕ → Set X} {F₀ : Set X} {D : Set X} {𝒜 : Set (Set X)}

/-- The intersection of the closures of the sets `S ∩ D`, `S ∈ 𝒜`. -/
def Zset (D : Set X) (𝒜 : Set (Set X)) : Set X := ⋂ S ∈ 𝒜, closure (S ∩ D)

theorem isClosed_Zset : IsClosed (Zset D 𝒜) :=
  isClosed_biInter fun _ _ ↦ isClosed_closure

theorem Zset_subset_closure {S : Set X} (hS : S ∈ 𝒜) : Zset D 𝒜 ⊆ closure (S ∩ D) :=
  biInter_subset_of_mem hS

theorem Zset_subset (h𝓕 : IsGood x 𝓕) (hd : ClosureData x A 𝓕 Ft F₀ D 𝒜) {S : Set X}
    (hS : S ∈ 𝒜) : Zset D 𝒜 ⊆ S :=
  (Zset_subset_closure hS).trans ((h𝓕.1 S (hd.subset_𝓕 hS)).1.2 _ inter_subset_left
    (hd.countable_D.mono inter_subset_right))

theorem not_mem_Zset (h𝓕 : IsGood x 𝓕) (hd : ClosureData x A 𝓕 Ft F₀ D 𝒜) {d : X}
    (hdD : d ∈ D) : d ∉ Zset D 𝒜 := fun hz ↦ by
  obtain ⟨S, hS, hdS⟩ := hd.avoid d hdD
  exact hdS (Zset_subset h𝓕 hd hS hz)

theorem Zset_nonempty [CompactSpace X] (hd : ClosureData x A 𝓕 Ft F₀ D 𝒜) :
    (Zset D 𝒜).Nonempty := by
  have : Nonempty 𝒜 := ⟨⟨F₀, hd.F₀_mem⟩⟩
  have h := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    (fun S : 𝒜 ↦ closure ((S : Set X) ∩ D))
    (fun S T ↦ ⟨⟨_, hd.inter_mem S S.property T T.property⟩,
      closure_mono (inter_subset_inter_left D inter_subset_left),
      closure_mono (inter_subset_inter_left D inter_subset_right)⟩)
    (fun S ↦ (hd.nonempty S S.property).mono subset_closure)
    (fun _ ↦ isClosed_closure.isCompact) (fun _ ↦ isClosed_closure)
  refine h.mono fun z hz ↦ mem_iInter₂.2 fun S hS ↦ ?_
  exact mem_iInter.1 hz ⟨S, hS⟩

/-- An open set meeting `Zset D 𝒜` meets `D ∩ N` whenever `sig N ∈ 𝒜` and every point of
`D ∩ sig N` is in the closure of `D ∩ N`. -/
theorem exists_mem_of_sig_mem {W : Set X} (hW : IsOpen W) (hWZ : (W ∩ Zset D 𝒜).Nonempty)
    {N : Set X} (hN : sig N ∈ 𝒜) (hcl : ∀ u ∈ D, u ∈ sig N → u ∈ closure (D ∩ N)) :
    ∃ w ∈ W, w ∈ D ∩ N := by
  obtain ⟨w, hwW, hwZ⟩ := hWZ
  obtain ⟨u, huW, husig, huD⟩ := mem_closure_iff.1 (Zset_subset_closure hN hwZ) W hW hwW
  obtain ⟨v, hvW, hv⟩ := mem_closure_iff.1 (hcl u huD husig) W hW huW
  exact ⟨v, hvW, hv⟩

/-- **The key claim.** Let `y ∈ D ∩ F₀` and `z ∈ Zset D 𝒜` with `(y, z) ∈ A h₀`. For every finite
sequence `t` dominating `h₀`, every `F ∈ 𝒜` and every open `W` meeting `Zset D 𝒜`, there are
`y₁, y₂ ∈ W ∩ F ∩ D` with `(y₁, y₂) ∈ bigK A t`. -/
theorem exists_pair (h𝓕 : IsGood x 𝓕) (hd : ClosureData x A 𝓕 Ft F₀ D 𝒜)
    (hmono : ∀ α β : ℕ → ℕ, (∀ n, α n ≤ β n) → A α ⊆ A β)
    (hFt : ∀ t, (∃ F ∈ 𝓕, ¬ Pos 𝓕 (Fdot A 𝓕 F t)) → Fdot A 𝓕 (Ft t) t = ∅)
    (hF₀ : ∀ t, F₀ ⊆ Ft t) {y z : X} (hyD : y ∈ D) (hyF₀ : y ∈ F₀) (hz : z ∈ Zset D 𝒜)
    {h₀ : ℕ → ℕ} (hyz : (y, z) ∈ A h₀) {t : List ℕ} (ht : ∀ i (h : i < t.length), h₀ i ≤ t[i])
    {F : Set X} (hF : F ∈ 𝒜) {W : Set X} (hW : IsOpen W) (hWZ : (W ∩ Zset D 𝒜).Nonempty) :
    ∃ y₁ y₂, (y₁ ∈ W ∧ y₁ ∈ F ∧ y₁ ∈ D) ∧ (y₂ ∈ W ∧ y₂ ∈ F ∧ y₂ ∈ D) ∧
      (y₁, y₂) ∈ bigK A t := by
  have hgood : ∀ F ∈ 𝓕, Pos 𝓕 (Fdot A 𝓕 F t) := by
    by_contra hbad
    push Not at hbad
    have hempty := hFt t hbad
    have hyFt : y ∈ Ft t := hF₀ t hyF₀
    have hpos : Pos 𝓕 (Hs A (Ft t) y t) := by
      by_contra hn
      obtain ⟨G, hG, hGe⟩ := hd.witness y hyD t hn
      have hzH : z ∈ Hs A (Ft t) y t :=
        ⟨Zset_subset h𝓕 hd (hd.Ft_mem t) hz,
          subset_bigK (extends_splice t h₀) (hmono h₀ (splice t h₀) (le_splice ht) hyz)⟩
      have : z ∈ G ∩ Hs A (Ft t) y t := ⟨Zset_subset h𝓕 hd hG hz, hzH⟩
      rw [hGe] at this
      exact this
    have : y ∈ Fdot A 𝓕 (Ft t) t := ⟨hyFt, hpos⟩
    rw [hempty] at this
    exact this
  have hF𝓕 := hd.subset_𝓕 hF
  obtain ⟨y₁, hy₁W, hy₁D, hy₁F, hy₁pos⟩ := exists_mem_of_sig_mem hW hWZ
    (hd.sig_Fdot F hF t (hgood F hF𝓕)) (hd.closure_Fdot F hF t)
  obtain ⟨y₂, hy₂W, hy₂D, hy₂F, hy₂K⟩ := exists_mem_of_sig_mem hW hWZ
    (hd.sig_Hs y₁ hy₁D F hF t hy₁pos) (hd.closure_Hs y₁ hy₁D F hF t)
  exact ⟨y₁, y₂, ⟨hy₁W, hy₁F, hy₁D⟩, ⟨hy₂W, hy₂F, hy₂D⟩, hy₂K⟩

/-- A cluster point of a sequence that is eventually in a closed set lies in that set. -/
theorem mem_of_mapClusterPt {Y : Type*} [TopologicalSpace Y] {u : ℕ → Y} {q : Y}
    (hq : MapClusterPt q atTop u) {C : Set Y} (hC : IsClosed C) (hev : ∀ᶠ m in atTop, u m ∈ C) :
    q ∈ C := by
  by_contra hqC
  obtain ⟨m, hm, hm'⟩ :=
    ((mapClusterPt_iff_frequently.1 hq Cᶜ (hC.isOpen_compl.mem_nhds hqC)).and_eventually hev).exists
  exact hm hm'

/-- **The final contradiction.** If `Zset D 𝒜` has a point with a countable local `π`-base,
then a recursion along the key claim produces pairs in a single `A h` accumulating at a point of
the diagonal. -/
theorem false_of_closureData [CompactSpace X] [T2Space X] (h𝓕 : IsGood x 𝓕)
    (hd : ClosureData x A 𝓕 Ft F₀ D 𝒜)
    (hA : ∀ f, IsCompact (A f) ∧ ∀ p ∈ A f, p.1 ≠ p.2)
    (hmono : ∀ α β : ℕ → ℕ, (∀ n, α n ≤ β n) → A α ⊆ A β)
    (hcov : ⋃ f, A f = {p : X × X | p.1 ≠ p.2})
    (hFt : ∀ t, (∃ F ∈ 𝓕, ¬ Pos 𝓕 (Fdot A 𝓕 F t)) → Fdot A 𝓕 (Ft t) t = ∅)
    (hF₀ : ∀ t, F₀ ⊆ Ft t)
    (hπ : ∃ z : Zset D 𝒜, ∃ 𝒱 : Set (Set (Zset D 𝒜)),
      Sapirovskii.IsLocalPiBase z 𝒱 ∧ 𝒱.Countable) : False := by
  obtain ⟨p, 𝒱, ⟨h𝒱open, h𝒱base⟩, h𝒱c⟩ := hπ
  -- the points `y` and `z` and the function `h₀`
  obtain ⟨y, hyF₀, hyD⟩ := hd.nonempty F₀ hd.F₀_mem
  obtain ⟨z, hz⟩ := Zset_nonempty hd
  have hyz : (y, z) ∈ ⋃ f, A f := by
    rw [hcov]
    exact fun h ↦ not_mem_Zset h𝓕 hd hyD (by rw [show y = z from h]; exact hz)
  obtain ⟨h₀, hh₀⟩ := mem_iUnion.1 hyz
  -- an open set `W V` for each member `V` of the `π`-base
  have hV : ∀ V ∈ 𝒱, ∃ W : Set X, IsOpen W ∧ (W ∩ Zset D 𝒜).Nonempty ∧
      ∀ w ∈ closure W, ∀ hw : w ∈ Zset D 𝒜, (⟨w, hw⟩ : Zset D 𝒜) ∈ V := by
    intro V hV
    obtain ⟨hVo, q, hq⟩ := h𝒱open V hV
    obtain ⟨U, hU, rfl⟩ := isOpen_induced_iff.1 hVo
    obtain ⟨c, hc, hcc, hcU⟩ := exists_mem_nhds_isClosed_subset (hU.mem_nhds hq)
    exact ⟨interior c, isOpen_interior, ⟨q, mem_interior_iff_mem_nhds.2 hc, q.property⟩,
      fun w hw _ ↦ hcU (closure_minimal interior_subset hcc hw)⟩
  choose! Wf hWo hWZ hWcl using hV
  obtain ⟨V₀, hV₀, -⟩ := h𝒱base univ isOpen_univ (mem_univ p)
  obtain ⟨e, he⟩ := h𝒱c.exists_eq_range ⟨V₀, hV₀⟩
  obtain ⟨a, ha⟩ := hd.countable_𝒜.exists_eq_range ⟨F₀, hd.F₀_mem⟩
  have ha𝒜 : ∀ j, a j ∈ 𝒜 := fun j ↦ ha ▸ mem_range_self j
  let Fn : ℕ → Set X := fun n ↦ Nat.rec (motive := fun _ ↦ Set X) (a 0)
    (fun n F ↦ F ∩ a (n + 1)) n
  have hFn𝒜 : ∀ n, Fn n ∈ 𝒜 := by
    intro n
    induction n with
    | zero => exact ha𝒜 0
    | succ n ih => exact hd.inter_mem _ ih _ (ha𝒜 (n + 1))
  have hFnanti : Antitone Fn := antitone_nat_of_succ_le fun n ↦ inter_subset_left
  have hFna : ∀ j, Fn j ⊆ a j := by
    intro j
    cases j with
    | zero => exact le_rfl
    | succ j => exact inter_subset_right
  let k : ℕ → Set (Zset D 𝒜) := fun n ↦ e (Nat.unpair n).1
  have hk : ∀ n, k n ∈ 𝒱 := fun n ↦ he ▸ mem_range_self _
  -- the recursion
  obtain ⟨s, -, hs⟩ := exists_seq_of_step (α := (ℕ → ℕ) × (X × X))
    (fun _ q ↦ ∀ i, h₀ i ≤ q.1 i)
    (fun n q q' ↦ (∀ i < n, q'.1 i = q.1 i) ∧ (∀ i, q.1 i ≤ q'.1 i) ∧ q'.2 ∈ A q'.1 ∧
      (q'.2.1 ∈ Wf (k n) ∧ q'.2.1 ∈ Fn n ∧ q'.2.1 ∈ D) ∧
      (q'.2.2 ∈ Wf (k n) ∧ q'.2.2 ∈ Fn n ∧ q'.2.2 ∈ D))
    (h₀, (y, y)) (fun _ ↦ le_rfl) (by
      intro n q hq
      obtain ⟨y₁, y₂, h₁, h₂, hK⟩ := exists_pair h𝓕 hd hmono hFt hF₀ hyD hyF₀ hz hh₀
        (t := pre q.1 n) (by simpa [pre] using fun i _ ↦ hq i) (hFn𝒜 n) (hWo _ (hk n))
        (hWZ _ (hk n))
      obtain ⟨f, hf, hpf⟩ := mem_iUnion₂.1 hK
      rw [extends_pre_iff] at hf
      refine ⟨(fun i ↦ max (f i) (q.1 i), (y₁, y₂)), fun i ↦ (hq i).trans (le_max_right _ _),
        fun i hi ↦ by simp [hf i hi], fun i ↦ le_max_right _ _,
        hmono _ _ (fun i ↦ le_max_left _ _) hpf, ⟨h₁.1, h₁.2.1, h₁.2.2⟩,
        ⟨h₂.1, h₂.2.1, h₂.2.2⟩⟩)
  let g : ℕ → ℕ → ℕ := fun n ↦ (s n).1
  obtain ⟨hω, hhω⟩ := exists_limit_of_stable g fun n ↦ (hs n).2.1
  have hgmono : ∀ m m', m ≤ m' → ∀ i, g m i ≤ g m' i := by
    intro m m' hmm' i
    induction m', hmm' using Nat.le_induction with
    | base => exact le_rfl
    | succ m' _ ih => exact ih.trans ((hs m').2.2.1 i)
  have hgω : ∀ n i, g n i ≤ hω i := by
    intro n i
    rcases le_total n (i + 1) with h | h
    · rw [← hhω (i + 1) i (Nat.lt_succ_self i)]
      exact hgmono _ _ h i
    · exact (hhω n i (by omega)).le
  let pr : ℕ → X × X := fun n ↦ (s (n + 1)).2
  have hpr : ∀ n, pr n ∈ A hω := fun n ↦ hmono _ _ (hgω (n + 1)) (hs n).2.2.2.1
  -- the diagonal point `(p, p)` is in the closure of the pairs
  have hcl : ((p : X), (p : X)) ∈ A hω := by
    by_contra hnot
    obtain ⟨O₁, O₂, hO₁, hO₂, hp₁, hp₂, hO⟩ :=
      isOpen_prod_iff.1 (hA hω).1.isClosed.isOpen_compl _ _ hnot
    obtain ⟨V, hV𝒱, hVO⟩ := h𝒱base ((↑) ⁻¹' (O₁ ∩ O₂))
      ((hO₁.inter hO₂).preimage continuous_subtypeVal) ⟨hp₁, hp₂⟩
    obtain ⟨i, rfl⟩ : V ∈ range e := he ▸ hV𝒱
    let u : ℕ → X × X := fun m ↦ pr (Nat.pair i m)
    obtain ⟨q, hq⟩ := exists_clusterPt_of_compactSpace (map u atTop)
    have hku : ∀ m, k (Nat.pair i m) = e i := fun m ↦ by simp [k]
    have hmemZ : ∀ r ∈ closure (Wf (e i)) ∩ Zset D 𝒜, r ∈ O₁ ∩ O₂ := fun r ⟨hr, hrZ⟩ ↦
      hVO (hWcl _ hV𝒱 r hr hrZ)
    have hcoord : ∀ C : Set X, IsClosed C → (∀ m, (u m).1 ∈ C ∧ (u m).2 ∈ C) →
        q.1 ∈ C ∧ q.2 ∈ C := fun C hC hu ↦
      mem_of_mapClusterPt hq (hC.prod hC) (Eventually.of_forall fun m ↦ hu m)
    have hW : q.1 ∈ closure (Wf (e i)) ∧ q.2 ∈ closure (Wf (e i)) := by
      refine hcoord _ isClosed_closure fun m ↦ ?_
      have h := (hs (Nat.pair i m)).2.2.2.2
      rw [hku] at h
      exact ⟨subset_closure h.1.1, subset_closure h.2.1⟩
    have hZ : q.1 ∈ Zset D 𝒜 ∧ q.2 ∈ Zset D 𝒜 := by
      have hj : ∀ j, q.1 ∈ closure (a j ∩ D) ∧ q.2 ∈ closure (a j ∩ D) := by
        intro j
        refine mem_of_mapClusterPt hq (isClosed_closure.prod isClosed_closure)
          ((eventually_ge_atTop j).mono fun m hm ↦ ?_)
        have h := (hs (Nat.pair i m)).2.2.2.2
        have hle : Fn (Nat.pair i m) ⊆ a j :=
          (hFnanti (hm.trans (Nat.right_le_pair i m))).trans (hFna j)
        exact ⟨subset_closure ⟨hle h.1.2.1, h.1.2.2⟩, subset_closure ⟨hle h.2.2.1, h.2.2.2⟩⟩
      have hall : ∀ r : X, (∀ j, r ∈ closure (a j ∩ D)) → r ∈ Zset D 𝒜 := by
        intro r hr
        refine mem_iInter₂.2 fun S hS ↦ ?_
        obtain ⟨j, rfl⟩ : S ∈ range a := ha ▸ hS
        exact hr j
      exact ⟨hall _ fun j ↦ (hj j).1, hall _ fun j ↦ (hj j).2⟩
    have hq₁ := hmemZ q.1 ⟨hW.1, hZ.1⟩
    have hq₂ := hmemZ q.2 ⟨hW.2, hZ.2⟩
    obtain ⟨m, hm⟩ := (mapClusterPt_iff_frequently.1 hq _
      (prod_mem_nhds ((hO₁.inter hO₂).mem_nhds hq₁) ((hO₁.inter hO₂).mem_nhds hq₂))).exists
    exact hO ⟨hm.1.1, hm.2.2⟩ (hpr _)
  exact (hA hω).2 _ hcl rfl

end Key

end DGS

/-! ## The main results -/

open DGS in
/-- **Main lemma** (Dow and Guerrero Sánchez). In a compact Hausdorff space with a `ℙ`-diagonal
and a free sequence of length `ω₁`, some nonempty closed set has no point with a countable local
`π`-base. No convergence of the free sequence is needed. -/
theorem false_of_hasPDiagonal_of_freeSequence {X : Type} [TopologicalSpace X] [CompactSpace X]
    [T2Space X] (hP : HasPDiagonal X) (x : OmegaOne → X)
    (hfree : ∀ α, Disjoint (closure (x '' Iio α)) (closure (x '' Ici α)))
    (hπ : ∀ F : Set X, IsClosed F → F.Nonempty →
      ∃ z : F, ∃ 𝒱 : Set (Set F), Sapirovskii.IsLocalPiBase z 𝒱 ∧ 𝒱.Countable) : False := by
  classical
  obtain ⟨A, hA, hmono, hcov⟩ := hP
  obtain ⟨𝓕, h𝓕⟩ := exists_maximal_isGood (x := x)
  obtain ⟨-, htail, hinter⟩ := h𝓕.1
  have hFt : ∀ t, ∃ F ∈ 𝓕, (∃ F ∈ 𝓕, ¬ Pos 𝓕 (Fdot A 𝓕 F t)) → Fdot A 𝓕 F t = ∅ := by
    intro t
    by_cases hbad : ∃ F ∈ 𝓕, ¬ Pos 𝓕 (Fdot A 𝓕 F t)
    · obtain ⟨F, hF, hn⟩ := hbad
      obtain ⟨G, hG, hGe⟩ := exists_inter_eq_empty_of_not_pos hn
      refine ⟨F ∩ G, hinter F hF G hG, fun _ ↦ eq_empty_of_subset_empty fun y hy ↦ ?_⟩
      rw [← hGe]
      exact ⟨hy.1.2, hy.1.1, hy.2.mono fun z hz ↦ ⟨hz.1.1, hz.2⟩⟩
    · exact ⟨tailSet x ⊥, htail ⊥, fun h ↦ absurd h hbad⟩
  choose Ft hFt𝓕 hFtbad using hFt
  let F₀ := ⋂ n, Ft (Denumerable.ofNat (List ℕ) n)
  have hF₀ : F₀ ∈ 𝓕 := iInter_mem_of_maximal h𝓕 fun n ↦ hFt𝓕 _
  have hF₀t : ∀ t, F₀ ⊆ Ft t := fun t ↦ by
    simpa using iInter_subset (fun n ↦ Ft (Denumerable.ofNat (List ℕ) n)) (Encodable.encode t)
  obtain ⟨D, 𝒜, hd⟩ := exists_closureData hfree A h𝓕 hFt𝓕 hF₀
  exact false_of_closureData h𝓕.1 hd hA hmono hcov hFtbad hF₀t
    (hπ _ isClosed_Zset (Zset_nonempty hd))

/-- **Dow and Guerrero Sánchez, Theorem 2.4**, free-sequence form: a compact Hausdorff space with
a `ℙ`-diagonal and a free sequence of length `ω₁` has a closed subset mapping continuously onto
the Cantor cube `2^{ω₁}`. -/
theorem exists_isClosed_surjective_cantorCube_of_hasPDiagonal_of_freeSequence {X : Type}
    [TopologicalSpace X] [CompactSpace X] [T2Space X] (hP : HasPDiagonal X) (x : OmegaOne → X)
    (hfree : ∀ α, Disjoint (closure (x '' Iio α)) (closure (x '' Ici α))) :
    ∃ Y : Set X, IsClosed Y ∧ ∃ φ : Y → OmegaOne → Bool, Continuous φ ∧ Function.Surjective φ := by
  by_contra hno
  exact false_of_hasPDiagonal_of_freeSequence hP x hfree fun F hF hne ↦
    Sapirovskii.exists_countable_isLocalPiBase_of_not_surjective_cube_omegaOne
      (Sapirovskii.not_surjective_cube_of_not_isClosed_surjective_cantorCube hno) hF hne

/-- **The reduction of Dow and Guerrero Sánchez**: every non-metrizable compact Hausdorff space
with a `ℙ`-diagonal has a closed subset mapping continuously onto `2^{ω₁}`. -/
theorem reductionToCantorCube : ReductionToCantorCube := by
  intro K _ hK hT hP hM
  by_cases hct : CountablyTightSpace K
  · exact absurd (metrizableSpace_of_hasPDiagonal_of_countablyTight hP) hM
  · obtain ⟨x, hx⟩ := CompactHausdorff.compact_t2_not_countablyTight_exists_free_sequence hct
    exact exists_isClosed_surjective_cantorCube_of_hasPDiagonal_of_freeSequence hP x hx

end TopologyByExample.OpenProblems.Solutions.TbeOp1090
