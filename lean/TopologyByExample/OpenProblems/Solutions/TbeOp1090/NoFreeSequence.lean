/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1090.CountablyTight
public import TopologyByExample.Spaces.CompactHausdorffBatch7ScatteredRadial

/-!
# Compact spaces with a `ℙ`-diagonal are metrizable

This file proves the theorem of Dow and Hart: a compact Hausdorff space whose off-diagonal is
covered by a monotone family of compact sets indexed by `ℕ → ℕ` (a `ℙ`-diagonal) is metrizable.
This answers the catalogue question
`RecentProgress3Part1.CompactOffDiagonalDominatedByIrrationalsMetrizable`.

The argument avoids case distinctions. By the theorem of Cascales, Orihuela and Tkachuk
(`metrizableSpace_of_hasPDiagonal_of_countablyTight`) it suffices to show that the space is
countably tight, and by Arhangel'skiĭ's theorem it suffices to show that it contains no free
sequence of length `ω₁`. The proof that there is no such sequence does not follow Dow and Hart;
it is a cofinal-slice argument suggested by the abstract of Guerrero Sánchez's paper on
`M`-diagonals and by his talk slides on it (the paper's proof was not read); the argument was
sketched from that idea with the help of OpenAI Codex and then checked and formalized. It is not
claimed as new, and we have not checked whether it coincides with a published argument. Given a free
sequence `x`, call a subset `S` of the union of the closures of the proper initial segments of `x`
*large* if it contains the closure of each of its countable subsets and meets the closure of every
tail of `x`. With `K t` the union of the sets `A f`, `f` extending a finite sequence `t`, and `C h`
the intersection of the sets `K (h ↾ n)`, we show:

* every point `y` and large set `B` admit `h` and a large `B' ⊆ B` with `{y} × B' ⊆ C h`;
* thinning along an enumeration of the finite sequences, there is a large set `Z` and `h₀` such
  that the previous step can be carried out inside any large subset of `Z` with `h` extending any
  prescribed initial segment of `h₀`;
* a recursion then produces points `y m` and functions `h m ≥ h₀ ↾ m` with `(y i, y j) ∈ C (h i)`
  for `i < j`; all these pairs lie in a single `C h*`, which is closed under closures of countable
  subsets, so it contains `(p, p)` for a cluster point `p` of `y`. This is impossible since `C h*`
  misses the diagonal.

## Main results

* `NoFree.false_of_freeSequence`: a compact Hausdorff space with a `ℙ`-diagonal has no free
  sequence of length `ω₁`.
* `countablyTightSpace_of_hasPDiagonal`: such a space is countably tight.
* `metrizableSpace_of_hasPDiagonal`: such a space is metrizable.
* `compactOffDiagonalDominatedByIrrationalsMetrizable`: the catalogue statement.

## References

* A. Dow and K. P. Hart, *Compact spaces with a ℙ-diagonal*, Indag. Math. 27 (2016) 721–726.
* D. Guerrero Sánchez, *Spaces with an M-diagonal*, Rev. R. Acad. Cienc. Exactas Fís. Nat. Ser.
  A Mat. RACSAM 114 (2020), Theorem 2.3 (only the abstract was consulted), and his talk slides
  *Spaces with an M-diagonal*, Summer Conference on Topology, Coimbra, 2024.
* B. Cascales, J. Orihuela and V. V. Tkachuk, *Domination by second countable spaces and
  Lindelöf Σ-property*, Topology Appl. 158 (2011) 204–214.
* A. V. Arhangel'skiĭ, *On bicompacta hereditarily satisfying Suslin's condition. Tightness and
  free sequences*, Soviet Math. Dokl. 12 (1971) 1253–1257.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1090

namespace NoFree

/-! ## Sets attached to a free sequence -/

section Free

variable {X : Type*} [TopologicalSpace X] (x : OmegaOne → X)

/-- The union of the closures of the proper initial segments of `x`. -/
def initClosure : Set X := ⋃ α, closure (x '' Iio α)

/-- The part of `initClosure x` in the closure of the tail of `x` from `α` on. -/
def tailSet (α : OmegaOne) : Set X := initClosure x ∩ closure (x '' Ici α)

/-- A subset of `initClosure x` containing the closure of each of its countable subsets. -/
def IsBdd (S : Set X) : Prop := S ⊆ initClosure x ∧ ∀ C ⊆ S, C.Countable → closure C ⊆ S

/-- A set satisfying `IsBdd x` that meets every `tailSet x α`. -/
def IsLarge (S : Set X) : Prop := IsBdd x S ∧ ∀ α, (S ∩ tailSet x α).Nonempty

variable {x}

theorem closure_image_Iio_subset (α : OmegaOne) : closure (x '' Iio α) ⊆ initClosure x :=
  subset_iUnion (fun α ↦ closure (x '' Iio α)) α

/-- A countable subset of `initClosure x` has closure inside `initClosure x`. -/
theorem closure_subset_initClosure {C : Set X} (hC : C ⊆ initClosure x) (hc : C.Countable) :
    closure C ⊆ initClosure x := by
  have h : ∀ c : C, ∃ α, (c : X) ∈ closure (x '' Iio α) := fun c ↦ mem_iUnion.1 (hC c.property)
  choose a ha using h
  have := hc.to_subtype
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable (countable_range a)
  have hsub : C ⊆ closure (x '' Iio β) := fun c hc ↦
    closure_mono (image_mono (Iio_subset_Iio (hβ (mem_range_self ⟨c, hc⟩)))) (ha ⟨c, hc⟩)
  exact (closure_minimal hsub isClosed_closure).trans (closure_image_Iio_subset β)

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

/-- For a free sequence, each point of `initClosure x` lies outside some `tailSet x α`. -/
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

/-- In a compact space, a decreasing sequence of nonempty sets satisfying `IsBdd x` has nonempty
intersection. -/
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

theorem isLarge_initClosure : IsLarge x (initClosure x) :=
  ⟨⟨subset_rfl, fun _ hC hc ↦ closure_subset_initClosure hC hc⟩,
    fun α ↦ ⟨x α, (isBdd_tailSet α).1 (mem_tailSet_self α), mem_tailSet_self α⟩⟩

theorem IsLarge.nonempty {S : Set X} (hS : IsLarge x S) : S.Nonempty :=
  (hS.2 ⊥).mono inter_subset_left

theorem IsLarge.inter_tailSet {S : Set X} (hS : IsLarge x S) (α : OmegaOne) :
    IsLarge x (S ∩ tailSet x α) :=
  ⟨hS.1.inter (isBdd_tailSet α), fun β ↦ by rw [inter_assoc, tailSet_inter]; exact hS.2 _⟩

/-- In a compact space, a decreasing sequence of large sets has large intersection. -/
theorem isLarge_iInter [CompactSpace X] {S : ℕ → Set X} (hanti : Antitone S)
    (hS : ∀ n, IsLarge x (S n)) : IsLarge x (⋂ n, S n) := by
  refine ⟨IsBdd.iInter fun n ↦ (hS n).1, fun α ↦ ?_⟩
  have hne := nonempty_iInter_of_isBdd (G := fun n ↦ S n ∩ tailSet x α)
    (fun _ _ hmn ↦ inter_subset_inter_left _ (hanti hmn)) (fun n ↦ (hS n).2 α)
    (fun n ↦ (hS n).1.inter (isBdd_tailSet α))
  refine hne.mono fun y hy ↦ ?_
  rw [mem_iInter] at hy
  exact ⟨mem_iInter.2 fun n ↦ (hy n).1, (hy 0).2⟩

end Free

/-! ## The sets `bigC A h` -/

section Enlarge

variable {X : Type*} [TopologicalSpace X] {A : (ℕ → ℕ) → Set (X × X)}

theorem ne_of_mem_bigK (hA : ∀ α, IsCompact (A α) ∧ ∀ p ∈ A α, p.1 ≠ p.2) {t : List ℕ}
    {p : X × X} (hp : p ∈ bigK A t) : p.1 ≠ p.2 := by
  obtain ⟨f, -, hpf⟩ := mem_iUnion₂.1 hp
  exact (hA f).2 p hpf

omit [TopologicalSpace X] in
theorem bigC_mono (hmono : ∀ α β : ℕ → ℕ, (∀ n, α n ≤ β n) → A α ⊆ A β) {h g : ℕ → ℕ}
    (hhg : h ≤ g) : bigC A h ⊆ bigC A g :=
  iInter_mono fun n ↦ bigK_pre_mono hmono hhg n

omit [TopologicalSpace X] in
/-- If `z n ∈ bigK A (h ↾ n)` for every `n`, then for each `m` the points `z n`, `n ≥ m`, lie in a
single `A g` with `g` extending `h ↾ m`. -/
theorem exists_extends_forall_mem (hmono : ∀ α β : ℕ → ℕ, (∀ n, α n ≤ β n) → A α ⊆ A β)
    {h : ℕ → ℕ} (z : ℕ → X × X) (hz : ∀ n, z n ∈ bigK A (pre h n)) (m : ℕ) :
    ∃ g, Extends g (pre h m) ∧ ∀ n, m ≤ n → z n ∈ A g := by
  classical
  have hex : ∀ n, ∃ f : ℕ → ℕ, (∀ i < n, f i = h i) ∧ z n ∈ A f := by
    intro n
    obtain ⟨f, hf, hzf⟩ := mem_iUnion₂.1 (hz n)
    exact ⟨f, extends_pre_iff.1 hf, hzf⟩
  choose f hf hzf using hex
  let g : ℕ → ℕ := fun i ↦
    if i < m then h i else max (h i) ((Finset.range (i + 1)).sup fun k ↦ f k i)
  refine ⟨g, extends_pre_iff.2 fun i hi ↦ by simp [g, hi],
    fun n hmn ↦ hmono _ _ (fun i ↦ ?_) (hzf n)⟩
  simp only [g]
  split_ifs with hi
  · exact (hf n i (lt_of_lt_of_le hi hmn)).le
  · rcases le_or_gt n i with hni | hni
    · exact le_max_of_le_right (Finset.le_sup (f := fun k ↦ f k i)
        (Finset.mem_range.2 (Nat.lt_succ_of_le hni)))
    · rw [hf n i hni]; exact le_max_left _ _

/-- A cluster point of a sequence with `z n ∈ bigK A (h ↾ n)` lies in `bigC A h`. -/
theorem mem_bigC_of_mapClusterPt (hA : ∀ α, IsCompact (A α) ∧ ∀ p ∈ A α, p.1 ≠ p.2)
    (hmono : ∀ α β : ℕ → ℕ, (∀ n, α n ≤ β n) → A α ⊆ A β) [T2Space X] {h : ℕ → ℕ}
    {z : ℕ → X × X} (hz : ∀ n, z n ∈ bigK A (pre h n)) {p : X × X}
    (hp : MapClusterPt p atTop z) : p ∈ bigC A h := by
  refine mem_iInter.2 fun m ↦ ?_
  obtain ⟨g, hg, hzg⟩ := exists_extends_forall_mem hmono z hz m
  have hmem : A g ∈ map z atTop := mem_map.2 (mem_atTop_sets.2 ⟨m, hzg⟩)
  exact subset_bigK hg ((hA g).1.isClosed.closure_subset (ClusterPt.mem_closure_of_mem hp _ hmem))

/-- `bigC A h` contains the closure of each of its countable subsets. -/
theorem closure_subset_bigC (hA : ∀ α, IsCompact (A α) ∧ ∀ p ∈ A α, p.1 ≠ p.2)
    (hmono : ∀ α β : ℕ → ℕ, (∀ n, α n ≤ β n) → A α ⊆ A β) [T2Space X] {h : ℕ → ℕ}
    {S : Set (X × X)} (hS : S ⊆ bigC A h) (hc : S.Countable) : closure S ⊆ bigC A h := by
  rcases S.eq_empty_or_nonempty with rfl | hne
  · simp
  obtain ⟨s, rfl⟩ := hc.exists_eq_range hne
  refine subset_iInter fun m ↦ ?_
  have hz : ∀ n, s (n - m) ∈ bigK A (pre h n) := fun n ↦ mem_iInter.1 (hS (mem_range_self _)) n
  obtain ⟨g, hg, hsg⟩ := exists_extends_forall_mem hmono (fun n ↦ s (n - m)) hz m
  have hsub : range s ⊆ A g := by
    rintro _ ⟨j, rfl⟩
    simpa using hsg (j + m) (Nat.le_add_left m j)
  exact ((hA g).1.isClosed.closure_subset_iff.2 hsub).trans (subset_bigK hg)

end Enlarge

/-! ## The slice lemma -/

section Slice

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]
  {A : (ℕ → ℕ) → Set (X × X)} {x : OmegaOne → X}

/-- **Slice lemma.** For a point `y` of `initClosure x` and a large set `B` there are `h` and a
large `B' ⊆ B` with `(y, z) ∈ bigC A h` for every `z ∈ B'`. -/
theorem exists_slice (hA : ∀ α, IsCompact (A α) ∧ ∀ p ∈ A α, p.1 ≠ p.2)
    (hmono : ∀ α β : ℕ → ℕ, (∀ n, α n ≤ β n) → A α ⊆ A β)
    (hcov : ⋃ α, A α = {p : X × X | p.1 ≠ p.2})
    (hfree : ∀ α, Disjoint (closure (x '' Iio α)) (closure (x '' Ici α)))
    {y : X} (hy : y ∈ initClosure x) {B : Set X} (hB : IsLarge x B) :
    ∃ h, ∃ B' ⊆ B, IsLarge x B' ∧ ∀ z ∈ B', (y, z) ∈ bigC A h := by
  classical
  obtain ⟨α, hα⟩ := exists_not_mem_tailSet hfree hy
  have hB₁ : IsLarge x (B ∩ tailSet x α) := hB.inter_tailSet α
  have hoff : ∀ z ∈ B ∩ tailSet x α, ∃ f, (y, z) ∈ A f := fun z hz ↦
    mem_iUnion.1 (by rw [hcov]; exact fun hyz ↦ hα (by rw [show y = z from hyz]; exact hz.2))
  have hclaim : ∃ h : ℕ → ℕ, ∀ n γ, ∃ z ∈ B ∩ tailSet x α,
      (y, z) ∈ bigK A (pre h n) ∧ z ∈ tailSet x γ := by
    by_contra hcon
    push Not at hcon
    choose n γ hγ using hcon
    let N : (ℕ → ℕ) → List ℕ := fun h ↦ pre h (n h)
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range (γ ∘ Function.invFun N))
    obtain ⟨z, hzB, hzb⟩ := hB₁.2 b
    obtain ⟨f, hf⟩ := hoff z hzB
    have hh' : N (Function.invFun N (N f)) = N f := Function.invFun_eq ⟨f, rfl⟩
    have hK : (y, z) ∈ bigK A (N (Function.invFun N (N f))) := by
      rw [hh']; exact subset_bigK (extends_pre_self f _) hf
    exact hγ _ z hzB hK (tailSet_anti (hb (mem_range_self (N f))) hzb)
  obtain ⟨h, hh⟩ := hclaim
  have hcont : Continuous fun z : X ↦ (y, z) := Continuous.prodMk_right y
  refine ⟨h, {z | z ∈ B ∩ tailSet x α ∧ (y, z) ∈ bigC A h}, fun z hz ↦ hz.1.1,
    ⟨⟨fun z hz ↦ hB₁.1.1 hz.1, fun C hC hc ↦ ?_⟩, fun γ ↦ ?_⟩, fun z hz ↦ hz.2⟩
  · intro w hw
    refine ⟨hB₁.1.2 C (fun z hz ↦ (hC hz).1) hc hw, ?_⟩
    have h1 : (y, w) ∈ closure ((fun z ↦ (y, z)) '' C) :=
      image_closure_subset_closure_image hcont (mem_image_of_mem _ hw)
    exact closure_subset_bigC hA hmono (by rintro _ ⟨z, hz, rfl⟩; exact (hC hz).2)
      (hc.image _) h1
  · choose z hzB hzK hzγ using hh
    have hD : IsBdd x (B ∩ tailSet x α ∩ tailSet x γ) := hB₁.1.inter (isBdd_tailSet γ)
    have hrange : range (fun n ↦ z n γ) ⊆ B ∩ tailSet x α ∩ tailSet x γ := by
      rintro _ ⟨n, rfl⟩; exact ⟨hzB n γ, hzγ n γ⟩
    obtain ⟨p, hp⟩ : ∃ p, MapClusterPt p atTop (fun n ↦ z n γ) :=
      exists_clusterPt_of_compactSpace _
    have hpcl : p ∈ closure (range fun n ↦ z n γ) :=
      ClusterPt.mem_closure_of_mem hp _ (mem_map.2 (univ_mem' fun n ↦ mem_range_self n))
    have hpD := hD.2 _ hrange (countable_range _) hpcl
    exact ⟨p, ⟨hpD.1, mem_bigC_of_mapClusterPt hA hmono (z := fun n ↦ (y, z n γ))
      (fun n ↦ hzK n γ) (hp.tendsto_comp (hcont.tendsto p))⟩, hpD.2⟩

end Slice

/-! ## The main argument -/

/-- `Good A x t B`: some point `y ∈ B`, some `h` extending `t` and some large `B' ⊆ B` satisfy
`(y, z) ∈ bigC A h` for every `z ∈ B'`. -/
def Good {X : Type*} [TopologicalSpace X] (A : (ℕ → ℕ) → Set (X × X)) (x : OmegaOne → X)
    (t : List ℕ) (B : Set X) : Prop :=
  ∃ y ∈ B, ∃ h, Extends h t ∧ ∃ B' ⊆ B, IsLarge x B' ∧ ∀ z ∈ B', (y, z) ∈ bigC A h

/-- A compact Hausdorff space with a `ℙ`-diagonal has no free sequence of length `ω₁`. -/
theorem false_of_freeSequence {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    (hP : HasPDiagonal X) (x : OmegaOne → X)
    (hfree : ∀ α, Disjoint (closure (x '' Iio α)) (closure (x '' Ici α))) : False := by
  classical
  obtain ⟨A, hA, hmono, hcov⟩ := hP
  obtain ⟨e, he⟩ := exists_surjective_nat (List ℕ)
  -- Thinning along the enumeration `e` of the finite sequences.
  obtain ⟨next, hnext⟩ : ∃ next : ℕ → Set X → Set X, ∀ n W, next n W ⊆ W ∧
      (IsLarge x W → IsLarge x (next n W)) ∧
      ((∃ B ⊆ W, IsLarge x B ∧ ¬ Good A x (e n) B) → ¬ Good A x (e n) (next n W)) := by
    refine ⟨fun n W ↦ if hex : ∃ B ⊆ W, IsLarge x B ∧ ¬ Good A x (e n) B then hex.choose else W,
      fun n W ↦ ?_⟩
    dsimp only
    split_ifs with hex
    · exact ⟨hex.choose_spec.1, fun _ ↦ hex.choose_spec.2.1, fun _ ↦ hex.choose_spec.2.2⟩
    · exact ⟨subset_rfl, id, fun h ↦ absurd h hex⟩
  obtain ⟨Z, hZ0, hZsucc⟩ : ∃ Z : ℕ → Set X, Z 0 = initClosure x ∧ ∀ n, Z (n + 1) = next n (Z n) :=
    ⟨fun n ↦ Nat.rec (motive := fun _ ↦ Set X) (initClosure x) next n, rfl, fun _ ↦ rfl⟩
  have hZlarge : ∀ n, IsLarge x (Z n) := by
    intro n
    induction n with
    | zero => rw [hZ0]; exact isLarge_initClosure
    | succ n ih => rw [hZsucc]; exact (hnext n _).2.1 ih
  have hZanti : Antitone Z :=
    antitone_nat_of_succ_le fun n ↦ by rw [hZsucc]; exact (hnext n _).1
  have hZω : IsLarge x (⋂ n, Z n) := isLarge_iInter hZanti hZlarge
  obtain ⟨y, hy⟩ := hZω.nonempty
  obtain ⟨h₀, Ast, hAstZ, hAst, hyAst⟩ := exists_slice hA hmono hcov hfree (hZω.1.1 hy) hZω
  have hclaim : ∀ m B, B ⊆ ⋂ n, Z n → IsLarge x B → Good A x (pre h₀ m) B := by
    intro m B hBZ hB
    obtain ⟨n, hn⟩ := he (pre h₀ m)
    by_contra hPB
    rw [← hn] at hPB
    have hnot := (hnext n (Z n)).2.2 ⟨B, hBZ.trans (iInter_subset Z n), hB, hPB⟩
    rw [← hZsucc] at hnot
    exact hnot ⟨y, iInter_subset Z (n + 1) hy, h₀, hn ▸ extends_pre_self h₀ m, Ast,
      hAstZ.trans (iInter_subset Z (n + 1)), hAst, hyAst⟩
  -- The final recursion.
  have hstep : ∀ (m : ℕ) (B : Set X), ∃ (y : X) (h : ℕ → ℕ) (B' : Set X),
      (B ⊆ ⋂ n, Z n ∧ IsLarge x B) → (B' ⊆ B ∧ IsLarge x B' ∧ y ∈ B ∧
        Extends h (pre h₀ m) ∧ ∀ z ∈ B', (y, z) ∈ bigC A h) := by
    intro m B
    by_cases hB : B ⊆ ⋂ n, Z n ∧ IsLarge x B
    · obtain ⟨y, hyB, h, hh, B', hB'B, hB', hyB'⟩ := hclaim m B hB.1 hB.2
      exact ⟨y, h, B', fun _ ↦ ⟨hB'B, hB', hyB, hh, hyB'⟩⟩
    · exact ⟨x ⊥, h₀, ∅, fun hB' ↦ absurd hB' hB⟩
  choose ys hs Bn hBn using hstep
  obtain ⟨Bs, hBs0, hBsucc⟩ : ∃ Bs : ℕ → Set X, Bs 0 = ⋂ n, Z n ∧
      ∀ m, Bs (m + 1) = Bn m (Bs m) :=
    ⟨fun m ↦ Nat.rec (motive := fun _ ↦ Set X) (⋂ n, Z n) Bn m, rfl, fun _ ↦ rfl⟩
  have hQ : ∀ m, Bs m ⊆ ⋂ n, Z n ∧ IsLarge x (Bs m) := by
    intro m
    induction m with
    | zero => rw [hBs0]; exact ⟨subset_rfl, hZω⟩
    | succ m ih =>
      rw [hBsucc]
      have h' := hBn m _ ih
      exact ⟨h'.1.trans ih.1, h'.2.1⟩
  have hspec := fun m ↦ hBn m (Bs m) (hQ m)
  set y' : ℕ → X := fun m ↦ ys m (Bs m)
  set h' : ℕ → ℕ → ℕ := fun m ↦ hs m (Bs m)
  have hanti : Antitone Bs :=
    antitone_nat_of_succ_le fun m ↦ by rw [hBsucc]; exact (hspec m).1
  have hpair : ∀ i j, i < j → (y' i, y' j) ∈ bigC A (h' i) := by
    intro i j hij
    have hj : y' j ∈ Bs (i + 1) := hanti hij (hspec j).2.2.1
    rw [hBsucc] at hj
    exact (hspec i).2.2.2.2 _ hj
  let hs' : ℕ → ℕ := fun i ↦ max (h₀ i) ((Finset.range (i + 1)).sup fun m ↦ h' m i)
  have hle : ∀ m, h' m ≤ hs' := by
    intro m i
    rcases le_or_gt m i with hmi | hmi
    · exact le_max_of_le_right (Finset.le_sup (f := fun m ↦ h' m i)
        (Finset.mem_range.2 (Nat.lt_succ_of_le hmi)))
    · change hs m (Bs m) i ≤ hs' i
      rw [extends_pre_iff.1 (hspec m).2.2.2.1 i hmi]; exact le_max_left _ _
  let S : Set (X × X) := (fun q : ℕ × ℕ ↦ (y' q.1, y' q.2)) '' {q | q.1 < q.2}
  have hS : S ⊆ bigC A hs' := by
    rintro _ ⟨q, hq, rfl⟩
    exact bigC_mono hmono (hle q.1) (hpair q.1 q.2 hq)
  obtain ⟨p, hp⟩ : ∃ p, MapClusterPt p atTop y' := exists_clusterPt_of_compactSpace _
  have hpp : (p, p) ∈ closure S := by
    rw [mem_closure_iff_nhds]
    intro U hU
    obtain ⟨u, hu, v, hv, huv⟩ := mem_nhds_prod_iff.1 hU
    have hfr := frequently_atTop.1 (hp.frequently (inter_mem hu hv))
    obtain ⟨i, -, hi⟩ := hfr 0
    obtain ⟨j, hj, hj'⟩ := hfr (i + 1)
    exact ⟨(y' i, y' j), huv ⟨hi.1, hj'.2⟩, ⟨(i, j), show i < j by omega, rfl⟩⟩
  have hpC := closure_subset_bigC hA hmono hS ({q : ℕ × ℕ | q.1 < q.2}.to_countable.image _) hpp
  exact ne_of_mem_bigK hA (mem_iInter.1 hpC 0) rfl

end NoFree

/-- A compact Hausdorff space with a `ℙ`-diagonal is countably tight. -/
theorem countablyTightSpace_of_hasPDiagonal {X : Type*} [TopologicalSpace X] [CompactSpace X]
    [T2Space X] (hP : HasPDiagonal X) : CountablyTightSpace X := by
  by_contra hnt
  obtain ⟨x, hx⟩ := CompactHausdorff.compact_t2_not_countablyTight_exists_free_sequence hnt
  exact NoFree.false_of_freeSequence hP x hx

/-- **Dow and Hart.** A compact Hausdorff space with a `ℙ`-diagonal is metrizable. -/
theorem metrizableSpace_of_hasPDiagonal {X : Type*} [TopologicalSpace X] [CompactSpace X]
    [T2Space X] (hP : HasPDiagonal X) : TopologicalSpace.MetrizableSpace X :=
  have := countablyTightSpace_of_hasPDiagonal hP
  metrizableSpace_of_hasPDiagonal_of_countablyTight hP

/-- The catalogue statement: a compact Hausdorff space whose off-diagonal is dominated by `ℕ^ℕ` is
metrizable. -/
theorem compactOffDiagonalDominatedByIrrationalsMetrizable :
    OpenProblems.RecentProgress3Part1.CompactOffDiagonalDominatedByIrrationalsMetrizable := by
  intro K _ _ _ hP
  exact metrizableSpace_of_hasPDiagonal hP

end TopologyByExample.OpenProblems.Solutions.TbeOp1090
