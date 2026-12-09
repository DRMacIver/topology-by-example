/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1090.DowHart
public import TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
public import TopologyByExample.Spaces.CompactHausdorffBatch7ChCorsonVariants

/-!
# Countably tight compact spaces with a `ℙ`-diagonal are metrizable

Cascales, Orihuela and Tkachuk proved in ZFC that a countably tight compact Hausdorff space whose
off-diagonal is covered by a monotone family of compact sets indexed by `ℕ → ℕ` is metrizable.
We follow the proof given by Dow and Guerrero Sánchez: for a finite sequence `t` let `K t` be the
union of the sets `A f` with `f` extending `t`, and for `h : ℕ → ℕ` let `C h` be the intersection
of the sets `K (h ↾ n)`. Countable tightness of `X × X` shows that the closure of `C h` misses the
diagonal, and a fusion argument then shows that some `K (h ↾ n)` has closure missing the diagonal.
The closures of the countably many sets `K t` that miss the diagonal therefore exhibit the
diagonal as a `G_δ` set, and Šneider's theorem applies.

## Main results

* `exists_forall_of_fusion`: a fusion lemma for sequences of functions `ℕ → ℕ`.
* `isGδ_diagonal_of_hasPDiagonal`: a countably tight compact Hausdorff space with a
  `ℙ`-diagonal has a `G_δ` diagonal.
* `metrizableSpace_of_hasPDiagonal_of_countablyTight`: such a space is metrizable.

## References

* B. Cascales, J. Orihuela and V. V. Tkachuk, *Domination by second countable spaces and
  Lindelöf Σ-property*, Topology Appl. 158 (2011) 204–214.
* A. Dow and D. Guerrero Sánchez, *Domination conditions under which a compact space is
  metrisable*, Bull. Aust. Math. Soc. 91 (2015) 502–507, Proposition 2.3.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1090

/-! ## A fusion lemma -/

/-- **Fusion.** Let `Q n` be upward closed properties of functions `ℕ → ℕ`. If every `g ≥ h` can
be enlarged, without changing its values at `i ≤ n`, to a function satisfying `Q n`, then a single
`g ≥ h` satisfies every `Q n`. -/
theorem exists_forall_of_fusion (h : ℕ → ℕ) (Q : ℕ → (ℕ → ℕ) → Prop)
    (hQ : ∀ n f f', Q n f → f ≤ f' → Q n f')
    (hstep : ∀ n g, h ≤ g → ∃ f, g ≤ f ∧ (∀ i ≤ n, f i = g i) ∧ Q n f) :
    ∃ g, h ≤ g ∧ ∀ n, Q n g := by
  classical
  let next : ℕ → (ℕ → ℕ) → (ℕ → ℕ) := fun n g ↦
    if hg : h ≤ g then (hstep n g hg).choose else g
  let H : ℕ → ℕ → ℕ := fun n ↦ Nat.rec h (fun n g ↦ next n g) n
  have hHsucc : ∀ n, H (n + 1) = next n (H n) := fun _ ↦ rfl
  have hHge : ∀ n, h ≤ H n := by
    intro n
    induction n with
    | zero => exact le_rfl
    | succ n ih =>
      rw [hHsucc]
      simp only [next, dite_eq_left_of_eq_true (eq_true ih)]
      exact ih.trans (hstep n _ ih).choose_spec.1
  have hHspec : ∀ n, H n ≤ H (n + 1) ∧ (∀ i ≤ n, H (n + 1) i = H n i) ∧ Q n (H (n + 1)) := by
    intro n
    rw [hHsucc]
    simp only [next, dite_eq_left_of_eq_true (eq_true (hHge n))]
    exact (hstep n _ (hHge n)).choose_spec
  have hHmono : Monotone H := monotone_nat_of_le_succ fun n ↦ (hHspec n).1
  have hHstab : ∀ i m, i ≤ m → H m i = H i i := by
    intro i m him
    induction m, him using Nat.le_induction with
    | base => rfl
    | succ m hm ih => exact ((hHspec m).2.1 i hm).trans ih
  let g : ℕ → ℕ := fun i ↦ H i i
  have hHg : ∀ m, H m ≤ g := by
    intro m i
    rcases le_total m i with hmi | hmi
    · exact hHmono hmi i
    · exact (hHstab i m hmi).le
  exact ⟨g, (hHge 0).trans (hHg 0), fun n ↦ hQ n _ _ (hHspec n).2.2 (hHg (n + 1))⟩

/-! ## The sets `K t` and `C h` -/

section Sets

variable {X : Type*}

/-- The first `n` values of `h`, as a list. -/
def pre (h : ℕ → ℕ) (n : ℕ) : List ℕ := List.ofFn fun i : Fin n ↦ h i

theorem extends_pre_iff {f h : ℕ → ℕ} {n : ℕ} : Extends f (pre h n) ↔ ∀ i < n, f i = h i := by
  simp only [Extends, pre, List.length_ofFn, List.getElem_ofFn]

theorem extends_pre_self (h : ℕ → ℕ) (n : ℕ) : Extends h (pre h n) :=
  extends_pre_iff.2 fun _ _ ↦ rfl

/-- The union of the sets `A f` over the functions `f` extending the finite sequence `t`. -/
def bigK (A : (ℕ → ℕ) → Set (X × X)) (t : List ℕ) : Set (X × X) :=
  ⋃ f, ⋃ (_ : Extends f t), A f

/-- The intersection of the sets `bigK A (pre h n)`. -/
def bigC (A : (ℕ → ℕ) → Set (X × X)) (h : ℕ → ℕ) : Set (X × X) :=
  ⋂ n, bigK A (pre h n)

theorem subset_bigK {A : (ℕ → ℕ) → Set (X × X)} {f : ℕ → ℕ} {t : List ℕ} (hf : Extends f t) :
    A f ⊆ bigK A t :=
  fun _ hp ↦ mem_iUnion₂.2 ⟨f, hf, hp⟩

theorem subset_bigC {A : (ℕ → ℕ) → Set (X × X)} (h : ℕ → ℕ) : A h ⊆ bigC A h :=
  fun _ hp ↦ mem_iInter.2 fun n ↦ subset_bigK (extends_pre_self h n) hp

/-- Raising the values of a prefix enlarges `bigK`. -/
theorem bigK_pre_mono {A : (ℕ → ℕ) → Set (X × X)}
    (hmono : ∀ α β : ℕ → ℕ, (∀ n, α n ≤ β n) → A α ⊆ A β) {h g : ℕ → ℕ} (hhg : h ≤ g)
    (n : ℕ) : bigK A (pre h n) ⊆ bigK A (pre g n) := by
  intro p hp
  obtain ⟨f, hf, hpf⟩ := mem_iUnion₂.1 hp
  rw [extends_pre_iff] at hf
  let f' : ℕ → ℕ := fun i ↦ if i < n then g i else f i
  have hff' : ∀ i, f i ≤ f' i := by
    intro i
    simp only [f']
    split_ifs with hi
    · rw [hf i hi]; exact hhg i
    · exact le_rfl
  refine mem_iUnion₂.2 ⟨f', extends_pre_iff.2 fun i hi ↦ by simp [f', hi], hmono f f' hff' hpf⟩

end Sets

/-! ## The countably tight case -/

section Main

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]
  {A : (ℕ → ℕ) → Set (X × X)} (hA : ∀ α, IsCompact (A α) ∧ ∀ p ∈ A α, p.1 ≠ p.2)
  (hmono : ∀ α β : ℕ → ℕ, (∀ n, α n ≤ β n) → A α ⊆ A β)
include hA hmono

omit [TopologicalSpace X] [CompactSpace X] [T2Space X] hA in
/-- A sequence of points of `bigC A h` lies in a single `A g`. -/
theorem exists_forall_mem_of_mem_bigC {h : ℕ → ℕ} (y : ℕ → X × X) (hy : ∀ n, y n ∈ bigC A h) :
    ∃ g, ∀ n, y n ∈ A g := by
  suffices hstep : ∀ n g, h ≤ g → ∃ f, g ≤ f ∧ (∀ i ≤ n, f i = g i) ∧ y n ∈ A f by
    obtain ⟨g, -, hg⟩ := exists_forall_of_fusion h (fun n f ↦ y n ∈ A f)
      (fun n f f' hf hff' ↦ hmono f f' hff' hf) hstep
    exact ⟨g, hg⟩
  intro n g hhg
  have hyn : y n ∈ bigK A (pre g (n + 1)) :=
    bigK_pre_mono hmono hhg (n + 1) (mem_iInter.1 (hy n) (n + 1))
  obtain ⟨f, hf, hyf⟩ := mem_iUnion₂.1 hyn
  rw [extends_pre_iff] at hf
  refine ⟨f ⊔ g, le_sup_right, fun i hi ↦ ?_, hmono f _ (fun i ↦ le_sup_left) hyf⟩
  simp [hf i (Nat.lt_succ_of_le hi)]

/-- In a countably tight space, the closure of `bigC A h` misses the diagonal. -/
theorem disjoint_closure_bigC [CountablyTightSpace X] (h : ℕ → ℕ) :
    Disjoint (closure (bigC A h)) (diagonal X) := by
  have : CountablyTightSpace (X × X) := CompactHausdorff.product_countablyTight_of_compact_t2
  rw [Set.disjoint_right]
  rintro ⟨x, x'⟩ hxx hcl
  simp only [mem_diagonal_iff] at hxx
  subst hxx
  obtain ⟨D, hDC, hDc, hxD⟩ := CountablyTightSpace.out _ _ hcl
  rcases D.eq_empty_or_nonempty with rfl | hDne
  · simp at hxD
  obtain ⟨y, rfl⟩ := hDc.exists_eq_range hDne
  obtain ⟨g, hg⟩ := exists_forall_mem_of_mem_bigC hmono y fun n ↦ hDC (mem_range_self n)
  have hsub : closure (range y) ⊆ A g :=
    (hA g).1.isClosed.closure_subset_iff.2 (range_subset_iff.2 hg)
  exact (hA g).2 _ (hsub hxD) rfl

/-- If an open set `V` contains `bigC A h`, then some `bigK A (h ↾ n)` lies in `V`. -/
theorem exists_bigK_subset {h : ℕ → ℕ} {V : Set (X × X)} (hV : IsOpen V)
    (hCV : bigC A h ⊆ V) : ∃ n, bigK A (pre h n) ⊆ V := by
  classical
  by_contra hcon
  push Not at hcon
  have hex : ∀ n, ∃ f : ℕ → ℕ, (∀ i < n, f i = h i) ∧ ∃ x ∈ A f, x ∉ V := by
    intro n
    obtain ⟨x, hxK, hxV⟩ := not_subset.1 (hcon n)
    obtain ⟨f, hf, hxf⟩ := mem_iUnion₂.1 hxK
    exact ⟨f, extends_pre_iff.1 hf, x, hxf, hxV⟩
  choose f hf x hxf hxV using hex
  let g : ℕ → ℕ := fun i ↦ max (h i) ((Finset.range (i + 1)).sup fun k ↦ f k i)
  have hfg : ∀ k, f k ≤ g := by
    intro k i
    rcases le_or_gt k i with hki | hki
    · exact le_max_of_le_right (Finset.le_sup (f := fun k ↦ f k i)
        (Finset.mem_range.2 (Nat.lt_succ_of_le hki)))
    · rw [hf k i hki]; exact le_max_left _ _
  let gn : ℕ → ℕ → ℕ := fun n i ↦ if i < n then h i else g i
  have hfgn : ∀ n k, n ≤ k → f k ≤ gn n := by
    intro n k hnk i
    simp only [gn]
    split_ifs with hi
    · exact (hf k i (lt_of_lt_of_le hi hnk)).le
    · exact hfg k i
  have hgnK : ∀ n, A (gn n) ⊆ bigK A (pre h n) := fun n ↦
    subset_bigK (extends_pre_iff.2 fun i hi ↦ by simp [gn, hi])
  obtain ⟨p, -, hp⟩ := isCompact_univ.exists_clusterPt (f := map x atTop)
    (le_principal_iff.2 univ_mem)
  have hpA : ∀ n, p ∈ A (gn n) := by
    intro n
    have hmem : A (gn n) ∈ map x atTop :=
      mem_map.2 (mem_atTop_sets.2 ⟨n, fun k hk ↦ hmono _ _ (hfgn n k hk) (hxf k)⟩)
    exact (hA (gn n)).1.isClosed.closure_subset (hp.mem_closure_of_mem _ hmem)
  have hpV : p ∈ V := hCV (mem_iInter.2 fun n ↦ hgnK n (hpA n))
  have hpVc : p ∈ Vᶜ := by
    have hmem : Vᶜ ∈ map x atTop := mem_map.2 (Filter.Eventually.of_forall hxV)
    exact hV.isClosed_compl.closure_subset (hp.mem_closure_of_mem _ hmem)
  exact hpVc hpV

/-- In a countably tight space, some `bigK A (h ↾ n)` has closure missing the diagonal. -/
theorem exists_disjoint_closure_bigK [CountablyTightSpace X] (h : ℕ → ℕ) :
    ∃ n, Disjoint (closure (bigK A (pre h n))) (diagonal X) := by
  obtain ⟨V, hVo, hCV, hVcl⟩ := normal_exists_closure_subset isClosed_closure
    isClosed_diagonal.isOpen_compl (disjoint_closure_bigC hA hmono h).subset_compl_right
  obtain ⟨n, hn⟩ := exists_bigK_subset hA hmono hVo (subset_closure.trans hCV)
  exact ⟨n, Set.subset_compl_iff_disjoint_right.1 ((closure_mono hn).trans hVcl)⟩

end Main

/-- A countably tight compact Hausdorff space with a `ℙ`-diagonal has a `G_δ` diagonal. -/
theorem isGδ_diagonal_of_hasPDiagonal {X : Type*} [TopologicalSpace X] [CompactSpace X]
    [T2Space X] [CountablyTightSpace X] (hP : HasPDiagonal X) : IsGδ (diagonal X) := by
  obtain ⟨A, hA, hmono, hcov⟩ := hP
  let T : Set (List ℕ) := {t | Disjoint (closure (bigK A t)) (diagonal X)}
  have heq : diagonal X = ⋂ t : T, (closure (bigK A t.val))ᶜ := by
    ext p
    simp only [mem_iInter]
    constructor
    · intro hp t
      exact Set.disjoint_right.1 t.property hp
    · intro hp
      by_contra hpd
      have hp' : p ∈ ⋃ α, A α := by rw [hcov]; exact hpd
      obtain ⟨h, hph⟩ := mem_iUnion.1 hp'
      obtain ⟨n, hn⟩ := exists_disjoint_closure_bigK hA hmono h
      exact hp ⟨pre h n, hn⟩ (subset_closure (subset_bigK (extends_pre_self h n) hph))
  rw [heq]
  exact IsGδ.iInter_of_isOpen fun t ↦ isClosed_closure.isOpen_compl

/-- **Cascales, Orihuela and Tkachuk.** A countably tight compact Hausdorff space with a
`ℙ`-diagonal is metrizable. -/
theorem metrizableSpace_of_hasPDiagonal_of_countablyTight {X : Type*} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] [CountablyTightSpace X] (hP : HasPDiagonal X) :
    TopologicalSpace.MetrizableSpace X :=
  CompactHausdorff.compact_t2_gDelta_diagonal_metrizable (isGδ_diagonal_of_hasPDiagonal hP)

end TopologyByExample.OpenProblems.Solutions.TbeOp1090
