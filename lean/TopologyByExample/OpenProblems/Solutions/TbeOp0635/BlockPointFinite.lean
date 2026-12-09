/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0635.CantorBendixson
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.Order.Extension.Well
public import Mathlib.Order.OrderIsoNat

/-!
# Point-countable families of sets with σ-compact traces are block-point-finite

Let `X` be a scattered subset of a Hausdorff space and let `𝒰` be a family of sets such that each
point of `X` lies in only countably many members of `𝒰`, and each trace `U ∩ X` is σ-compact.
Then `𝒰` splits into countable blocks whose unions form a family that is point-finite on `X`.

This is Lemma 2.4 of Avilés and Krupski, in the special case of their proof where the refinement
`V` is `𝒰` itself (their construction always returns `V = 𝒰`: the base case takes `V = 𝒰` and
the inductive step returns the union of the families obtained for the pieces `W_β`, whose union
is `𝒰`). We follow their proof: induction on the cardinality `κ` of `𝒰`; for uncountable `κ`
enumerate `𝒰` in order type `κ` and close initial segments under the operation which adds every
member of `𝒰` meeting the set `Z(𝒲')` of top Cantor–Bendixson levels of finite intersections of
the compact pieces of members of `𝒲`. Instead of their recursively defined chain `U_β` we use the
closures of the initial segments `{U_j : j ≤ i}` directly, and take as pieces the differences
`cl {U_j : j ≤ i} \ ⋃_{j < i} cl {U_j : j ≤ j'}`; the rest of the argument (Claims 1–2 and the
final contradiction via a stabilising sequence of Cantor–Bendixson heights) is theirs.

## References

* A. Avilés and M. Krupski, *Every Lindelöf scattered subspace of a Σ-product of real lines is
  σ-compact*, Topology Appl. 363 (2025) 109234 (arXiv:2411.10035), Lemma 2.4.
* K. Alster, *Some remarks on Eberlein compacts*, Fund. Math. 104 (1979) 43–46 (not read; cited
  by Avilés and Krupski as the model for the argument).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0635

variable {K : Type} [TopologicalSpace K]

/-- The hypotheses of Lemma 2.4 for a family `𝒰`, with a chosen decomposition `k U n` of each
trace `U ∩ X` into compact pieces. -/
structure AlsterData (X : Set K) (𝒰 : Set (Set K)) (k : Set K → ℕ → Set K) : Prop where
  /-- `X` is scattered. -/
  scattered : IsScatteredSet X
  /-- `𝒰` is point-countable on `X`. -/
  countable : ∀ x ∈ X, {U ∈ 𝒰 | x ∈ U}.Countable
  /-- The pieces are compact. -/
  compact : ∀ U ∈ 𝒰, ∀ n, IsCompact (k U n)
  /-- The pieces lie in the trace. -/
  subset : ∀ U ∈ 𝒰, ∀ n, k U n ⊆ U ∩ X
  /-- The pieces cover the trace. -/
  cover : ∀ U ∈ 𝒰, U ∩ X ⊆ ⋃ n, k U n

namespace AlsterData

variable {X : Set K} {𝒰 : Set (Set K)} {k : Set K → ℕ → Set K}

/-- The hypotheses pass to subfamilies. -/
theorem mono (h : AlsterData X 𝒰 k) {𝒲 : Set (Set K)} (h𝒲 : 𝒲 ⊆ 𝒰) : AlsterData X 𝒲 k where
  scattered := h.scattered
  countable x hx := (h.countable x hx).mono fun U (hU : U ∈ 𝒲 ∧ x ∈ U) ↦
    (⟨h𝒲 hU.1, hU.2⟩ : U ∈ 𝒰 ∧ x ∈ U)
  compact U hU := h.compact U (h𝒲 hU)
  subset U hU := h.subset U (h𝒲 hU)
  cover U hU := h.cover U (h𝒲 hU)

end AlsterData

/-- The compact pieces of the members of `𝒲` (the family `𝒲'` of Avilés and Krupski). -/
def pieces (k : Set K → ℕ → Set K) (𝒲 : Set (Set K)) : Set (Set K) :=
  ⋃ U ∈ 𝒲, range (k U)

/-- The union of the top Cantor–Bendixson levels of the nonempty finite intersections of members
of `𝒜` (the set `Z(𝒜)` of Avilés and Krupski). -/
def zSet (𝒜 : Set (Set K)) : Set K :=
  ⋃ l : List 𝒜, ⋃ (_ : l ≠ []), cbTop (⋂ A ∈ l, (A : Set K))

/-- One step of the closure: add the members of `𝒰` meeting `Z(𝒜')`. -/
def cstep (𝒰 : Set (Set K)) (k : Set K → ℕ → Set K) (𝒜 : Set (Set K)) : Set (Set K) :=
  𝒜 ∪ {U ∈ 𝒰 | (U ∩ zSet (pieces k 𝒜)).Nonempty}

/-- The closure of `𝒜` under `cstep`. -/
def clo (𝒰 : Set (Set K)) (k : Set K → ℕ → Set K) (𝒜 : Set (Set K)) : Set (Set K) :=
  ⋃ n : ℕ, (cstep 𝒰 k)^[n] 𝒜

variable {X : Set K} {𝒰 : Set (Set K)} {k : Set K → ℕ → Set K}

omit [TopologicalSpace K] in
/-- `pieces` is monotone. -/
theorem pieces_mono {𝒜 ℬ : Set (Set K)} (h : 𝒜 ⊆ ℬ) : pieces k 𝒜 ⊆ pieces k ℬ :=
  biUnion_subset_biUnion_left h

/-- `zSet` is monotone. -/
theorem zSet_mono {𝒜 ℬ : Set (Set K)} (h : 𝒜 ⊆ ℬ) : zSet 𝒜 ⊆ zSet ℬ := by
  intro z hz
  simp only [zSet, mem_iUnion] at hz ⊢
  obtain ⟨l, hl, hz⟩ := hz
  refine ⟨l.map (inclusion h), by simpa using hl, ?_⟩
  convert hz using 2
  ext x
  simp only [mem_iInter, List.mem_map]
  constructor
  · intro H A hA
    exact H _ ⟨A, hA, rfl⟩
  · rintro H B ⟨A, hA, rfl⟩
    exact H A hA

/-- `cstep` is monotone. -/
theorem cstep_mono {𝒜 ℬ : Set (Set K)} (h : 𝒜 ⊆ ℬ) : cstep 𝒰 k 𝒜 ⊆ cstep 𝒰 k ℬ :=
  union_subset_union h fun _ hU ↦
    ⟨hU.1, hU.2.mono (inter_subset_inter_right _ (zSet_mono (pieces_mono h)))⟩

/-- `cstep` is inflationary. -/
theorem subset_cstep (𝒜 : Set (Set K)) : 𝒜 ⊆ cstep 𝒰 k 𝒜 := subset_union_left

/-- The iterates of `cstep` are monotone. -/
theorem iterate_mono (n : ℕ) {𝒜 ℬ : Set (Set K)} (h : 𝒜 ⊆ ℬ) :
    (cstep 𝒰 k)^[n] 𝒜 ⊆ (cstep 𝒰 k)^[n] ℬ := by
  induction n generalizing 𝒜 ℬ with
  | zero => exact h
  | succ n ih => exact ih (cstep_mono h)

/-- The iterates of `cstep` increase. -/
theorem iterate_le {m n : ℕ} (hmn : m ≤ n) (𝒜 : Set (Set K)) :
    (cstep 𝒰 k)^[m] 𝒜 ⊆ (cstep 𝒰 k)^[n] 𝒜 := by
  induction hmn with
  | refl => exact le_rfl
  | step _ ih =>
    rw [Function.iterate_succ_apply']
    exact ih.trans (subset_cstep _)

/-- `clo` is inflationary. -/
theorem subset_clo (𝒜 : Set (Set K)) : 𝒜 ⊆ clo 𝒰 k 𝒜 :=
  subset_iUnion_of_subset 0 le_rfl

/-- `clo` is monotone. -/
theorem clo_mono {𝒜 ℬ : Set (Set K)} (h : 𝒜 ⊆ ℬ) : clo 𝒰 k 𝒜 ⊆ clo 𝒰 k ℬ :=
  iUnion_mono fun n ↦ iterate_mono n h

/-- The closure of a subfamily of `𝒰` stays in `𝒰`. -/
theorem clo_subset {𝒜 : Set (Set K)} (h : 𝒜 ⊆ 𝒰) : clo 𝒰 k 𝒜 ⊆ 𝒰 := by
  refine iUnion_subset fun n ↦ ?_
  induction n with
  | zero => exact h
  | succ n ih =>
    rw [Function.iterate_succ_apply']
    exact union_subset ih fun _ hU ↦ hU.1

/-- The closure is closed: a member of `𝒰` meeting `Z` of its pieces belongs to it. -/
theorem mem_clo_of_meets {𝒜 : Set (Set K)} {U : Set K} (hU : U ∈ 𝒰)
    (hmeet : (U ∩ zSet (pieces k (clo 𝒰 k 𝒜))).Nonempty) : U ∈ clo 𝒰 k 𝒜 := by
  classical
  obtain ⟨z, hzU, hz⟩ := hmeet
  simp only [zSet, mem_iUnion] at hz
  obtain ⟨l, hl, hz⟩ := hz
  -- each member of `l` is a piece of some iterate
  have hmem : ∀ A : pieces k (clo 𝒰 k 𝒜), ∃ n, (A : Set K) ∈
      pieces k ((cstep 𝒰 k)^[n] 𝒜) := by
    rintro ⟨A, hA⟩
    simp only [pieces, clo, mem_iUnion, mem_range] at hA
    obtain ⟨V, ⟨n, hV⟩, m, rfl⟩ := hA
    exact ⟨n, mem_biUnion hV (mem_range_self m)⟩
  choose N hN using hmem
  set M := (l.map N).foldr max 0 with hM
  have hle : ∀ A ∈ l, N A ≤ M := by
    intro A hA
    rw [hM]
    clear hM hz hl
    induction l with
    | nil => simp at hA
    | cons a l ih =>
      simp only [List.mem_cons] at hA
      simp only [List.map_cons, List.foldr_cons]
      rcases hA with rfl | hA
      · exact le_max_left _ _
      · exact (ih hA).trans (le_max_right _ _)
  have hsub : ∀ A ∈ l, (A : Set K) ∈ pieces k ((cstep 𝒰 k)^[M] 𝒜) := fun A hA ↦
    pieces_mono (iterate_le (hle A hA) 𝒜) (hN A)
  have hzM : z ∈ zSet (pieces k ((cstep 𝒰 k)^[M] 𝒜)) := by
    simp only [zSet, mem_iUnion]
    refine ⟨l.attach.map fun A ↦ ⟨A.val.val, hsub A.val A.property⟩, by simpa using hl, ?_⟩
    convert hz using 2
    ext x
    simp only [List.mem_map, List.mem_attach, true_and, Subtype.exists, mem_iInter]
    constructor
    · intro h A hA
      exact h _ ⟨_, A.property, hA, rfl⟩
    · rintro h B ⟨A, hA, hAl, rfl⟩
      exact h ⟨A, hA⟩ hAl
  refine mem_iUnion.2 ⟨M + 1, ?_⟩
  rw [Function.iterate_succ_apply']
  exact Or.inr ⟨hU, z, hzU, hzM⟩

/-! ### Cardinality bounds (Claim 2) -/

/-- A union of at most `μ` sets of size at most `μ` has size at most `μ`, for infinite `μ`. -/
theorem mk_biUnion_le_of {α ι : Type} {μ : Cardinal} (hμ : ℵ₀ ≤ μ) {s : Set ι}
    {A : ι → Set α} (hs : #s ≤ μ) (hA : ∀ x ∈ s, #(A x) ≤ μ) :
    #(⋃ x ∈ s, A x) ≤ μ :=
  (mk_biUnion_le A s).trans <| mul_le_of_le hμ hs (ciSup_le' fun x ↦ hA x x.property)

/-- The pieces of a subfamily of `𝒰` are compact subsets of `X`. -/
theorem pieces_subset (h : AlsterData X 𝒰 k) {𝒜 : Set (Set K)} (h𝒜 : 𝒜 ⊆ 𝒰) :
    ∀ A ∈ pieces k 𝒜, IsCompact A ∧ A ⊆ X := by
  intro A hA
  simp only [pieces, mem_iUnion, mem_range] at hA
  obtain ⟨U, hU, n, rfl⟩ := hA
  exact ⟨h.compact U (h𝒜 hU) n, (h.subset U (h𝒜 hU) n).trans inter_subset_right⟩

/-- `Z(𝒜)` lies in `X` and has size at most `μ` when `𝒜` does (Claim 2). -/
theorem zSet_subset_and_mk [T2Space K] (h : AlsterData X 𝒰 k) {𝒜 : Set (Set K)}
    (h𝒜 : ∀ A ∈ 𝒜, IsCompact A ∧ A ⊆ X) {μ : Cardinal} (hμ : ℵ₀ ≤ μ) (hcard : #𝒜 ≤ μ) :
    zSet 𝒜 ⊆ X ∧ #(zSet 𝒜) ≤ μ := by
  constructor
  · intro z hz
    simp only [zSet, mem_iUnion] at hz
    obtain ⟨l, hl, hz⟩ := hz
    obtain ⟨A, hA⟩ := List.exists_mem_of_ne_nil l hl
    exact (h𝒜 A A.property).2 (iInter₂_subset A hA (cbTop_subset _ hz))
  · have hfin : ∀ l : List 𝒜, (⋃ (_ : l ≠ []), cbTop (⋂ A ∈ l, (A : Set K))).Finite := by
      intro l
      by_cases hl : l = []
      · simp [hl]
      · simp only [ne_eq, hl, not_false_eq_true, iUnion_true]
        obtain ⟨A₀, hA₀⟩ := List.exists_mem_of_ne_nil l hl
        have hc : IsCompact (⋂ A ∈ l, (A : Set K)) :=
          (h𝒜 A₀ A₀.property).1.of_isClosed_subset
            (isClosed_iInter fun A ↦ isClosed_iInter fun _ ↦ (h𝒜 A A.property).1.isClosed)
            (iInter₂_subset A₀ hA₀)
        refine cbTop_finite hc (h.scattered.mono ?_)
        exact (iInter₂_subset A₀ hA₀).trans (h𝒜 A₀ A₀.property).2
    refine (mk_iUnion_le _).trans (mul_le_of_le hμ ?_ (ciSup_le' fun l ↦ ?_))
    · exact (mk_list_le_max _).trans (max_le hμ hcard)
    · exact ((lt_aleph0_iff_set_finite.2 (hfin l)).le).trans hμ

/-- One closure step does not increase an infinite bound on the size (Claim 2). -/
theorem mk_cstep_le [T2Space K] (h : AlsterData X 𝒰 k) {𝒜 : Set (Set K)} (h𝒜 : 𝒜 ⊆ 𝒰) {μ : Cardinal}
    (hμ : ℵ₀ ≤ μ) (hcard : #𝒜 ≤ μ) : #(cstep 𝒰 k 𝒜) ≤ μ := by
  have hp : #(pieces k 𝒜) ≤ μ := mk_biUnion_le_of hμ hcard fun U _ ↦
    (mk_range_le.trans (mk_le_aleph0)).trans hμ
  obtain ⟨hZX, hZ⟩ := zSet_subset_and_mk h (pieces_subset h h𝒜) hμ hp
  have hsub : {U ∈ 𝒰 | (U ∩ zSet (pieces k 𝒜)).Nonempty} ⊆
      ⋃ z ∈ zSet (pieces k 𝒜), {U ∈ 𝒰 | z ∈ U} := by
    rintro U ⟨hU, z, hzU, hz⟩
    exact mem_biUnion hz ⟨hU, hzU⟩
  refine (mk_union_le _ _).trans (add_le_of_le hμ hcard ((mk_le_mk_of_subset hsub).trans ?_))
  exact mk_biUnion_le_of hμ hZ fun z hz ↦ (h.countable z (hZX hz)).le_aleph0.trans hμ

/-- The closure does not increase an infinite bound on the size (Claim 2). -/
theorem mk_clo_le [T2Space K] (h : AlsterData X 𝒰 k) {𝒜 : Set (Set K)} (h𝒜 : 𝒜 ⊆ 𝒰) {μ : Cardinal}
    (hμ : ℵ₀ ≤ μ) (hcard : #𝒜 ≤ μ) : #(clo 𝒰 k 𝒜) ≤ μ := by
  have hit : ∀ n, (cstep 𝒰 k)^[n] 𝒜 ⊆ 𝒰 ∧ #((cstep 𝒰 k)^[n] 𝒜) ≤ μ := by
    intro n
    induction n with
    | zero => exact ⟨h𝒜, hcard⟩
    | succ n ih =>
      rw [Function.iterate_succ_apply']
      exact ⟨union_subset ih.1 fun _ hU ↦ hU.1, mk_cstep_le h ih.1 hμ ih.2⟩
  refine (mk_iUnion_le _).trans (mul_le_of_le hμ (by simpa using hμ) (ciSup_le' fun n ↦ ?_))
  exact (hit n).2

/-! ### Well-foundedness helpers -/

/-- A sequence in a well-founded order has a step that does not decrease. -/
theorem exists_not_lt_succ {α : Type*} [Preorder α] [WellFoundedLT α] (f : ℕ → α) :
    ∃ n, ¬ f (n + 1) < f n := by
  obtain ⟨_, ⟨n, rfl⟩, hmin⟩ := wellFounded_lt.has_min (range f) ⟨f 0, 0, rfl⟩
  exact ⟨n, hmin _ ⟨n + 1, rfl⟩⟩

/-- An infinite subset of a well-order contains a strictly increasing sequence. -/
theorem exists_strictMono_of_infinite {α : Type*} [LinearOrder α] [WellFoundedLT α]
    {T : Set α} (hT : T.Infinite) : ∃ β : ℕ → α, StrictMono β ∧ ∀ n, β n ∈ T := by
  let f : ℕ → α := fun n ↦ (hT.natEmbedding T n : α)
  have hf : Function.Injective f := fun a b hab ↦
    (hT.natEmbedding T).injective (Subtype.ext hab)
  obtain ⟨g, hg⟩ := exists_increasing_or_nonincreasing_subseq (· < ·) f
  rcases hg with hg | hg
  · exact ⟨fun n ↦ f (g n), strictMono_nat_of_lt_succ fun n ↦ hg n (n + 1) n.lt_succ_self,
      fun n ↦ (hT.natEmbedding T (g n)).property⟩
  · exfalso
    obtain ⟨n, hn⟩ := exists_not_lt_succ fun n ↦ f (g n)
    have h1 : f (g (n + 1)) ≤ f (g n) := not_lt.1 (hg n (n + 1) n.lt_succ_self)
    have h2 : f (g (n + 1)) ≠ f (g n) := fun h ↦
      (g.lt_iff_lt.2 n.lt_succ_self).ne' (hf h)
    exact hn (lt_of_le_of_ne h1 h2)

/-! ### Lemma 2.4 -/

/-- **Avilés–Krupski, Lemma 2.4** (in the form `V = 𝒰`). If `X` is a scattered subset of a
Hausdorff space and `𝒰` is a point-countable family on `X` whose traces on `X` are σ-compact (with
the chosen compact pieces `k`), then `𝒰` is the union of countable blocks such that each point of
`X` lies in the union of only finitely many blocks. -/
theorem exists_blocks [T2Space K] (𝒰 : Set (Set K)) (h : AlsterData X 𝒰 k) :
    ∃ B : Set (Set (Set K)), (∀ b ∈ B, b.Countable ∧ b ⊆ 𝒰) ∧ (∀ U ∈ 𝒰, ∃ b ∈ B, U ∈ b) ∧
      ∀ x ∈ X, {b ∈ B | x ∈ ⋃₀ b}.Finite := by
  suffices H : ∀ κ : Cardinal.{0}, ∀ 𝒰 : Set (Set K), #𝒰 = κ → AlsterData X 𝒰 k →
      ∃ B : Set (Set (Set K)), (∀ b ∈ B, b.Countable ∧ b ⊆ 𝒰) ∧
        (∀ U ∈ 𝒰, ∃ b ∈ B, U ∈ b) ∧ ∀ x ∈ X, {b ∈ B | x ∈ ⋃₀ b}.Finite from
    H _ 𝒰 rfl h
  intro κ
  induction κ using WellFoundedLT.induction with
  | _ κ ih =>
  intro 𝒰 hκ h
  by_cases hc : κ ≤ ℵ₀
  · refine ⟨{𝒰}, ?_, fun U hU ↦ ⟨𝒰, rfl, hU⟩, fun x _ ↦
      (finite_singleton 𝒰).subset (sep_subset _ _)⟩
    rintro b (rfl : b = 𝒰)
    exact ⟨le_aleph0_iff_set_countable.1 (hκ ▸ hc), subset_rfl⟩
  rw [not_le] at hc
  -- enumerate `𝒰` in order type `κ`
  let I := κ.ord.ToType
  have hIio : ∀ i : I, #(Iio i) < κ := fun i ↦ by
    have := mk_Iio_lt (α := I) i (by simp [I])
    rwa [mk_ord_toType] at this
  obtain ⟨eq⟩ : Nonempty (I ≃ 𝒰) := Cardinal.eq.1 ((mk_ord_toType κ).trans hκ.symm)
  let E : I → Set K := fun i ↦ (eq i : Set K)
  have hE : ∀ i, E i ∈ 𝒰 := fun i ↦ (eq i).property
  have hEI : ∀ i, E '' Iic i ⊆ 𝒰 := fun i ↦ by
    rintro _ ⟨j, -, rfl⟩
    exact hE j
  -- the closed initial segments and the pieces `W i`
  let D : I → Set (Set K) := fun i ↦ clo 𝒰 k (E '' Iic i)
  have hD𝒰 : ∀ i, D i ⊆ 𝒰 := fun i ↦ clo_subset (hEI i)
  have hDmono : ∀ {i j : I}, i ≤ j → D i ⊆ D j := fun hij ↦
    clo_mono (image_mono (Iic_subset_Iic.2 hij))
  let Wf : I → Set (Set K) := fun i ↦ D i \ ⋃ j ∈ Iio i, D j
  have hWcard : ∀ i, #(Wf i) < κ := by
    intro i
    have hIic : #(Iic i) < κ := by
      rw [← insert_Iio]
      exact mk_insert_le.trans_lt (add_lt_of_lt hc.le (hIio i) (one_lt_aleph0.trans hc))
    have hcl := mk_clo_le h (hEI i) (le_max_right #(Iic i) ℵ₀)
      (mk_image_le.trans (le_max_left _ _))
    exact (mk_le_mk_of_subset sdiff_subset).trans_lt (hcl.trans_lt (max_lt hIic hc))
  have IH : ∀ i, ∃ B : Set (Set (Set K)), (∀ b ∈ B, b.Countable ∧ b ⊆ Wf i) ∧
      (∀ U ∈ Wf i, ∃ b ∈ B, U ∈ b) ∧ ∀ x ∈ X, {b ∈ B | x ∈ ⋃₀ b}.Finite :=
    fun i ↦ ih _ (hWcard i) (Wf i) rfl (h.mono (sdiff_subset.trans (hD𝒰 i)))
  choose B hBc hBcov hBfin using IH
  refine ⟨⋃ i, B i, ?_, ?_, ?_⟩
  · intro b hb
    obtain ⟨i, hb⟩ := mem_iUnion.1 hb
    exact ⟨(hBc i b hb).1, (hBc i b hb).2.trans (sdiff_subset.trans (hD𝒰 i))⟩
  · intro U hU
    have hex : ∃ i, U ∈ D i :=
      ⟨eq.symm ⟨U, hU⟩, subset_clo _ ⟨eq.symm ⟨U, hU⟩, mem_Iic.2 le_rfl, by simp [E]⟩⟩
    obtain ⟨i, hi, hmin⟩ := wellFounded_lt.has_min {i | U ∈ D i} hex
    have hUW : U ∈ Wf i := ⟨hi, fun hU' ↦ by
      obtain ⟨j, hj, hUj⟩ := mem_iUnion₂.1 hU'
      exact hmin j hUj hj⟩
    obtain ⟨b, hb, hUb⟩ := hBcov i U hUW
    exact ⟨b, mem_iUnion.2 ⟨i, hb⟩, hUb⟩
  · intro x hx
    by_contra hinf
    set S := {b ∈ ⋃ i, B i | x ∈ ⋃₀ b} with hS
    have hidx : ∀ b ∈ S, ∃ i, b ∈ B i := fun b hb ↦ mem_iUnion.1 hb.1
    have : Nonempty I := by
      rw [← mk_ne_zero_iff, mk_ord_toType]
      exact (aleph0_pos.trans hc).ne'
    choose! idx hidx using hidx
    have hT : (idx '' S).Infinite := by
      intro hfin
      apply hinf
      refine (hfin.biUnion fun i _ ↦ hBfin i x hx).subset ?_
      intro b hb
      exact mem_biUnion (mem_image_of_mem idx hb) ⟨hidx b hb, hb.2⟩
    obtain ⟨β, hβ, hβT⟩ := exists_strictMono_of_infinite hT
    have hpick : ∀ n, ∃ W ∈ Wf (β n), ∃ m, x ∈ k W m := by
      intro n
      obtain ⟨b, hbS, hbi⟩ := hβT n
      obtain ⟨V, hVb, hxV⟩ := hbS.2
      have hVW : V ∈ Wf (β n) := (hBc _ b (hbi ▸ hidx b hbS)).2 hVb
      obtain ⟨m, hm⟩ := mem_iUnion.1 (h.cover V (hD𝒰 _ hVW.1) ⟨hxV, hx⟩)
      exact ⟨V, hVW, m, hm⟩
    choose W hW m hm using hpick
    have hW𝒰 : ∀ n, W n ∈ 𝒰 := fun n ↦ hD𝒰 _ (hW n).1
    let A : ℕ → Set K := fun n ↦ k (W n) (m n)
    have hAc : ∀ n, IsCompact (A n) := fun n ↦ h.compact _ (hW𝒰 n) _
    have hAX : ∀ n, A n ⊆ W n ∩ X := fun n ↦ h.subset _ (hW𝒰 n) _
    have hApiece : ∀ n j, j ≤ n → A j ∈ pieces k (D (β n)) := fun n j hj ↦
      mem_biUnion (hDmono (hβ.monotone hj) (hW j).1) (mem_range_self _)
    let C : ℕ → Set K := fun n ↦ ⋂ j ∈ List.range (n + 1), A j
    have hC0 : ∀ n, C n ⊆ A 0 := fun n ↦ iInter₂_subset 0 (by simp)
    have hxC : ∀ n, x ∈ C n := fun n ↦ mem_iInter₂.2 fun j _ ↦ hm j
    have hCc : ∀ n, IsCompact (C n) := fun n ↦ (hAc 0).of_isClosed_subset
      (isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦ (hAc j).isClosed) (hC0 n)
    have hCX : ∀ n, C n ⊆ X := fun n ↦ (hC0 n).trans ((hAX 0).trans inter_subset_right)
    have hCanti : ∀ n, C (n + 1) ⊆ C n := fun n ↦
      iInter₂_mono' fun j hj ↦ ⟨j, by simp only [List.mem_range] at hj ⊢; omega, subset_rfl⟩
    -- the Cantor–Bendixson heights stabilise
    obtain ⟨n, hn⟩ := exists_not_lt_succ fun n ↦ cbHeight (C n)
    have heq : cbHeight (C (n + 1)) = cbHeight (C n) :=
      le_antisymm (cbHeight_mono (hCanti n) (h.scattered.mono (hCX n))) (not_lt.1 hn)
    obtain ⟨z, hz⟩ := cbTop_nonempty (hCc (n + 1)) ⟨x, hxC _⟩
    have hzW : z ∈ W (n + 1) := ((iInter₂_subset (n + 1) (by simp)).trans
      ((hAX _).trans inter_subset_left)) (cbTop_subset _ hz)
    have hzZ : z ∈ zSet (pieces k (D (β n))) := by
      simp only [zSet, mem_iUnion]
      refine ⟨(List.range (n + 1)).attach.map fun j ↦ ⟨A j.val, hApiece n j.val (by
        have := j.property
        simp only [List.mem_range] at this
        omega)⟩, by simp, ?_⟩
      convert cbTop_mono (hCanti n) heq hz using 2
      ext y
      simp only [mem_iInter, List.mem_map, List.mem_attach, true_and, Subtype.exists, C]
      constructor
      · intro H j hj
        exact H _ ⟨j, hj, rfl⟩
      · rintro H B ⟨j, hj, rfl⟩
        exact H j hj
    have hmem : W (n + 1) ∈ D (β n) := mem_clo_of_meets (hW𝒰 _) ⟨z, hzW, hzZ⟩
    exact (hW (n + 1)).2 (mem_iUnion₂.2 ⟨β n, hβ n.lt_succ_self, hmem⟩)

end TopologyByExample.OpenProblems.Solutions.TbeOp0635
