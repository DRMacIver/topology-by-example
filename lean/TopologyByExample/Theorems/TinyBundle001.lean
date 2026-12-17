/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Complex.Cardinality
public import Mathlib.SetTheory.Cardinal.Cofinality.Club
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.SetTheory.Cardinal.Regular
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Connected.TotallyDisconnected
public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.DenseEmbedding
public import Mathlib.Topology.ExtremallyDisconnected
public import Mathlib.Topology.Separation.Regular
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.SparseTwin002
public import TopologyByExample.Theorems.SparseTwin005
public import TopologyByExample.Theorems.SparseTwin007
public import TopologyByExample.Theorems.SparseTwin008
public import TopologyByExample.Theorems.SparseTwin009
public import TopologyByExample.Theorems.SparseTwin010
public import TopologyByExample.Theorems.SparseTwin012

/-!
# `TopologyByExample.Theorems.TinyBundle001`

Antichain bundle of 9 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.BanachCK.ContinuousFunctions
section _Consolidated_001

/-!
# Functoriality of `C(K, ℝ)` and complemented embeddings

For compact spaces `K`, `L`, a continuous map `φ : L → K` induces the composition operator
`φ* : C(K, ℝ) →L C(L, ℝ)`, `f ↦ f ∘ φ`, of norm at most `1`. We record its functoriality, the fact
that a homeomorphism induces a continuous linear equivalence, and the three standard sources of
complemented embeddings `C(A) ◁ C(B)`:

* `ComplementedEmbedding.ofSectionRetraction`: a section–retraction pair `A → B → A`
  (`r ∘ s = id`) gives `C(A) ◁ C(B)`;
* `ComplementedEmbedding.ofAveraging`: a surjection-like `φ : Z → K` with an *averaging operator*
  `u : C(Z) →L C(K)` satisfying `u (g ∘ φ) = g` gives `C(K) ◁ C(Z)`;
* `ComplementedEmbedding.ofExtension`: a map `s : A → K` with an *extension operator*
  `E : C(A) →L C(K)` satisfying `(E f) ∘ s = f` gives `C(A) ◁ C(K)`.

Finally `sumEquivProd`, the splitting `C(K ⊕ L, ℝ) ≃L C(K, ℝ) × C(L, ℝ)`.

## References

These are standard; see A. Pełczyński, *Linear extensions, linear averagings, and their applications
to linear topological classification of spaces of continuous functions*, Dissertationes Math. 58
(1968).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample

namespace BanachCK

noncomputable section

open ContinuousMap

variable {K L A B Z : Type*} [TopologicalSpace K] [TopologicalSpace L] [TopologicalSpace A]
  [TopologicalSpace B] [TopologicalSpace Z]
  [CompactSpace K] [CompactSpace L] [CompactSpace A] [CompactSpace B] [CompactSpace Z]

/-- The composition operator `f ↦ f ∘ φ` of a continuous map `φ : L → K`, as a continuous linear
map `C(K, ℝ) →L[ℝ] C(L, ℝ)` of norm at most `1`. -/
def compCLM (φ : C(L, K)) : C(K, ℝ) →L[ℝ] C(L, ℝ) :=
  LinearMap.mkContinuous
    { toFun := fun f => f.comp φ
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl } 1
    (fun f => by
      rw [one_mul]
      exact (ContinuousMap.norm_le _ (norm_nonneg _)).2 fun x => norm_coe_le_norm f (φ x))

@[simp] theorem compCLM_apply (φ : C(L, K)) (f : C(K, ℝ)) : compCLM φ f = f.comp φ := rfl

theorem norm_compCLM_le (φ : C(L, K)) : ‖compCLM φ‖ ≤ 1 :=
  LinearMap.mkContinuous_norm_le _ zero_le_one _

@[simp] theorem compCLM_id : compCLM (ContinuousMap.id K) = ContinuousLinearMap.id ℝ C(K, ℝ) :=
  rfl

theorem compCLM_comp (φ : C(L, K)) (ψ : C(A, L)) :
    compCLM (φ.comp ψ) = (compCLM ψ).comp (compCLM φ) := rfl

/-- A homeomorphism `L ≃ₜ K` induces a continuous linear equivalence `C(K, ℝ) ≃L C(L, ℝ)`. -/
def compEquiv (e : L ≃ₜ K) : C(K, ℝ) ≃L[ℝ] C(L, ℝ) :=
  .ofContinuousLinearMap (compCLM e.toContinuousMap) (compCLM e.symm.toContinuousMap)
    (by ext f x; simp)
    (by ext f x; simp)

@[simp] theorem compEquiv_apply (e : L ≃ₜ K) (f : C(K, ℝ)) :
    compEquiv e f = f.comp e.toContinuousMap := rfl

namespace ComplementedEmbedding

/-- (Section–retraction.) If `s : A → B` and `r : B → A` are continuous with `r ∘ s = id`, then
`C(A, ℝ)` is complemented in `C(B, ℝ)`, via `f ↦ f ∘ r` and `g ↦ g ∘ s`. -/
def ofSectionRetraction (s : C(A, B)) (r : C(B, A)) (h : ∀ a, r (s a) = a) :
    ComplementedEmbedding ℝ C(A, ℝ) C(B, ℝ) where
  embed := compCLM r
  proj := compCLM s
  proj_comp_embed := by
    ext f a
    simp [h]

/-- (Averaging.) If `φ : Z → K` is continuous and `u : C(Z) →L C(K)` satisfies
`u (g ∘ φ) = g` for all `g`, then `C(K, ℝ)` is complemented in `C(Z, ℝ)`. -/
def ofAveraging (φ : C(Z, K)) (u : C(Z, ℝ) →L[ℝ] C(K, ℝ))
    (hu : ∀ g : C(K, ℝ), u (g.comp φ) = g) : ComplementedEmbedding ℝ C(K, ℝ) C(Z, ℝ) where
  embed := compCLM φ
  proj := u
  proj_comp_embed := by
    ext g x
    simp [hu]

/-- (Extension.) If `s : A → K` is continuous and `E : C(A) →L C(K)` satisfies `(E f) ∘ s = f`,
then `C(A, ℝ)` is complemented in `C(K, ℝ)`. -/
def ofExtension (s : C(A, K)) (E : C(A, ℝ) →L[ℝ] C(K, ℝ))
    (hE : ∀ f : C(A, ℝ), (E f).comp s = f) : ComplementedEmbedding ℝ C(A, ℝ) C(K, ℝ) where
  embed := E
  proj := compCLM s
  proj_comp_embed := by
    ext f a
    simp [hE]

end ComplementedEmbedding

/-- A homeomorphism gives a complemented embedding (indeed an equivalence) of the function
spaces. -/
theorem hasComplementedEmbedding_of_homeomorph (e : L ≃ₜ K) :
    HasComplementedEmbedding ℝ C(K, ℝ) C(L, ℝ) :=
  HasComplementedEmbedding.of_equiv (compEquiv e)

/-- `C(K ⊕ L, ℝ) ≃L C(K, ℝ) × C(L, ℝ)`. -/
def sumEquivProd : C(K ⊕ L, ℝ) ≃L[ℝ] (C(K, ℝ) × C(L, ℝ)) :=
  (LinearEquiv.toContinuousLinearEquivOfBounds
    { toFun := fun f => (f.comp ⟨Sum.inl, continuous_inl⟩, f.comp ⟨Sum.inr, continuous_inr⟩)
      invFun := fun p => ⟨Sum.elim p.1 p.2, p.1.continuous.sumElim p.2.continuous⟩
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl
      left_inv := fun f => by ext (x | x) <;> rfl
      right_inv := fun p => by ext x <;> rfl } 1 1
    (fun f => by
      rw [one_mul, Prod.norm_def, max_le_iff]
      exact ⟨(ContinuousMap.norm_le _ (norm_nonneg _)).2 fun x => norm_coe_le_norm f _,
        (ContinuousMap.norm_le _ (norm_nonneg _)).2 fun x => norm_coe_le_norm f _⟩)
    (fun p => by
      rw [one_mul]
      refine (ContinuousMap.norm_le _ (norm_nonneg _)).2 ?_
      rintro (x | x)
      · exact (norm_coe_le_norm p.1 x).trans (le_max_left _ _)
      · exact (norm_coe_le_norm p.2 x).trans (le_max_right _ _)))

end

end BanachCK

end TopologyByExample
end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.SplittingNumber
section _Consolidated_002

/-!
# Splitting families and the splitting number

The splitting number is the least size of a family that splits every infinite
subset of the naturals. Countable families fail by a decreasing-set recursion
and the canonical countable pseudointersection lemma. The small-family
interface returns an actual infinite set almost contained in or almost
disjoint from each member, as needed in countably compact extensions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.CardinalCharacteristics

/-- A subset splits another set when both resulting pieces are infinite. -/
def Splits (S A : Set ℕ) : Prop := (A ∩ S).Infinite ∧ (A \ S).Infinite

/-- Every infinite set is split by some member of the family. -/
def IsSplitting (𝒮 : Set (Set ℕ)) : Prop :=
  ∀ A : Set ℕ, A.Infinite → ∃ S ∈ 𝒮, Splits S A

/-- A splitter must itself be infinite. -/
theorem Splits.infinite_left {S A : Set ℕ} (h : Splits S A) : S.Infinite :=
  h.1.mono inter_subset_right

/-- The family of all infinite subsets splits every infinite set. -/
theorem isSplitting_infinite : IsSplitting {S : Set ℕ | S.Infinite} := by
  intro A hA
  obtain ⟨S, hSA, hS, hAS⟩ := exists_infinite_subset_infinite_sdiff hA
  refine ⟨S, hS, ?_, hAS⟩
  exact hS.mono (fun _ h ↦ ⟨hSA h, h⟩)

/-- Discarding finite members preserves a splitting family. -/
theorem IsSplitting.infinite_members {𝒮 : Set (Set ℕ)} (h : IsSplitting 𝒮) :
    IsSplitting {S ∈ 𝒮 | S.Infinite} := by
  intro A hA
  obtain ⟨S, hS, hs⟩ := h A hA
  exact ⟨S, ⟨hS, hs.infinite_left⟩, hs⟩

namespace SplittingNumber

/-- Select an infinite side of a two-part division. -/
def side (A S : Set ℕ) : Set ℕ := by
  classical
  exact if (A ∩ S).Infinite then A ∩ S else A \ S

/-- The selected side is a subset of the original set. -/
theorem side_subset (A S : Set ℕ) : side A S ⊆ A := by
  classical
  unfold side
  split_ifs <;> exact fun _ h ↦ h.1

/-- Dividing an infinite set always leaves an infinite selected side. -/
theorem infinite_side {A : Set ℕ} (hA : A.Infinite) (S : Set ℕ) : (side A S).Infinite := by
  classical
  unfold side
  split_ifs with h
  · exact h
  · have hf : (A ∩ S).Finite := not_infinite.mp h
    apply (hA.sdiff hf).mono
    rintro x ⟨hxA, hx⟩
    exact ⟨hxA, fun hxS ↦ hx ⟨hxA, hxS⟩⟩

/-- Successively decide the sides of an enumerated family. -/
def decisions (S : ℕ → Set ℕ) : ℕ → Set ℕ
  | 0 => univ
  | n + 1 => side (decisions S n) (S n)

/-- Every decision set is infinite. -/
theorem infinite_decisions (S : ℕ → Set ℕ) (n : ℕ) : (decisions S n).Infinite := by
  induction n with
  | zero => exact infinite_univ
  | succ n ih => exact infinite_side ih (S n)

/-- Decision sets decrease with their index. -/
theorem antitone_decisions (S : ℕ → Set ℕ) : Antitone (decisions S) :=
  antitone_nat_of_succ_le (fun _ ↦ side_subset _ _)

/-- A countable sequence of subsets misses an infinite set it can split. -/
theorem exists_unsplit_sequence (S : ℕ → Set ℕ) :
    ∃ A : Set ℕ, A.Infinite ∧ ∀ n, ¬Splits (S n) A := by
  classical
  obtain ⟨A, hA, ha⟩ := exists_infinite_forall_almostSubset
    (infinite_decisions S) (fun _ _ h ↦ almostSubset_of_subset (antitone_decisions S h))
  refine ⟨A, hA, ?_⟩
  intro n hs
  have hsub := ha (n + 1)
  change (A \ side (decisions S n) (S n)).Finite at hsub
  unfold side at hsub
  split_ifs at hsub with h
  · exact hs.2 (hsub.subset (fun x hx ↦ ⟨hx.1, fun h' ↦ hx.2 h'.2⟩))
  · exact hs.1 (hsub.subset (fun x hx ↦ ⟨hx.1, fun h' ↦ h'.2 hx.2⟩))

end SplittingNumber

/-- No countable family is splitting. -/
theorem not_isSplitting_of_countable {𝒮 : Set (Set ℕ)} (h𝒮 : 𝒮.Countable) :
    ¬IsSplitting 𝒮 := by
  classical
  intro hs
  obtain ⟨S, hS, _⟩ := hs univ infinite_univ
  let : Nonempty 𝒮 := ⟨⟨S, hS⟩⟩
  let : Countable 𝒮 := h𝒮.to_subtype
  obtain ⟨e, he⟩ := exists_surjective_nat 𝒮
  obtain ⟨A, hA, ha⟩ := SplittingNumber.exists_unsplit_sequence (fun n ↦ (e n).val)
  obtain ⟨T, hT, ht⟩ := hs A hA
  obtain ⟨n, hn⟩ := he ⟨T, hT⟩
  exact ha n (by simpa only [hn] using ht)

/-- The least cardinality of a splitting family. -/
def splittingNumber : Cardinal := sInf {κ | ∃ 𝒮 : Set (Set ℕ), IsSplitting 𝒮 ∧ #𝒮 = κ}

/-- A splitting family attains the defining minimum. -/
theorem exists_splitting_cardinal_eq :
    ∃ 𝒮 : Set (Set ℕ), IsSplitting 𝒮 ∧ #𝒮 = splittingNumber := by
  change splittingNumber ∈ {κ | ∃ 𝒮 : Set (Set ℕ), IsSplitting 𝒮 ∧ #𝒮 = κ}
  exact csInf_mem ⟨_, {S | S.Infinite}, isSplitting_infinite, rfl⟩

/-- Every splitting family has size at least the splitting number. -/
theorem IsSplitting.splittingNumber_le {𝒮 : Set (Set ℕ)} (h𝒮 : IsSplitting 𝒮) :
    splittingNumber ≤ #𝒮 := csInf_le' ⟨𝒮, h𝒮, rfl⟩

/-- The splitting number is uncountable. -/
theorem aleph0_lt_splittingNumber : ℵ₀ < splittingNumber := by
  obtain ⟨𝒮, h𝒮, hc⟩ := exists_splitting_cardinal_eq
  rw [← hc]
  by_contra! h
  exact not_isSplitting_of_countable (le_aleph0_iff_set_countable.mp h) h𝒮

/-- The splitting number is at least aleph one. -/
theorem aleph_one_le_splittingNumber : aleph 1 ≤ splittingNumber := by
  rw [← succ_aleph0]
  exact Order.succ_le_of_lt aleph0_lt_splittingNumber

/-- The splitting number does not exceed the continuum. -/
theorem splittingNumber_le_continuum : splittingNumber ≤ continuum := by
  apply isSplitting_infinite.splittingNumber_le.trans
  exact (mk_set_le _).trans (by simp)

/-- A small family has an infinite set almost lying on one side of each member. -/
theorem exists_unsplit_of_cardinal_lt {𝒮 : Set (Set ℕ)} (h𝒮 : #𝒮 < splittingNumber) :
    ∃ A : Set ℕ, A.Infinite ∧ ∀ S ∈ 𝒮, A ⊆* S ∨ A ⊆* Sᶜ := by
  have hn : ¬IsSplitting 𝒮 := fun h ↦ h𝒮.not_ge h.splittingNumber_le
  simp only [IsSplitting, not_forall, not_exists, not_and] at hn
  obtain ⟨A, hA, hs⟩ := hn
  refine ⟨A, hA, ?_⟩
  intro S hS
  have h := hs S hS
  by_cases hfin : (A \ S).Finite
  · exact Or.inl hfin
  · right
    have hf : (A ∩ S).Finite := by
      by_contra hn
      exact h ⟨hn, hfin⟩
    exact hf.subset (fun x hx ↦ ⟨hx.1, not_not.mp hx.2⟩)

/-- CH identifies the splitting number with the continuum. -/
theorem splittingNumber_eq_of_ch (hCH : continuum.{0} = aleph 1) :
    splittingNumber = continuum := by
  apply splittingNumber_le_continuum.antisymm
  rw [hCH]
  exact aleph_one_le_splittingNumber

end TopologyByExample.CardinalCharacteristics
end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.MADPositive
section _Consolidated_003

/-!
# `TopologyByExample.Theorems.MADPositive`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.MADDiagonal
section _Consolidated_001

/-!
# A countable diagonal meeting prescribed sets infinitely

This is the sequential form of the diagonal selection in van Douwen,
*An anti-Hausdorff Fréchet space in which convergent sequences have unique
limits*, Lemma 7.2. Unlike an ordinary pseudointersection, the selected set
must still meet every one of countably many compatible test sets infinitely.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set

namespace TopologyByExample.MADSlicing

/-- A decreasing sequence admits a pseudointersection meeting every compatible test set. -/
theorem exists_almostSubset_meeting_infinite {Q K : ℕ → Set ℕ}
    (hQ : Antitone Q) (hK : ∀ k n, (K k ∩ Q n).Infinite) :
    ∃ E : Set ℕ, (∀ n, E ⊆* Q n) ∧ ∀ k, (K k ∩ E).Infinite := by
  classical
  choose a ha hlarge using fun (n : ℕ) (k : Fin (n + 1)) ↦ (hK k.val n).exists_gt n
  let E : Set ℕ := ⋃ n, range (a n)
  refine ⟨E, ?_, ?_⟩
  · intro m
    apply ((finite_Iio m).biUnion fun n _ ↦ finite_range (a n)).subset
    rintro x ⟨hx, hnot⟩
    obtain ⟨n, k, rfl⟩ := mem_iUnion.mp hx
    have hnm : n < m := lt_of_not_ge fun hmn ↦ hnot (hQ hmn (ha n k).2)
    exact mem_iUnion₂.mpr ⟨n, hnm, mem_range_self k⟩
  · intro k
    apply infinite_of_forall_exists_gt
    intro b
    let n := max b k
    let i : Fin (n + 1) := ⟨k, Nat.lt_succ_of_le (le_max_right b k)⟩
    exact ⟨a n i, ⟨(ha n i).1, mem_iUnion.mpr ⟨n, mem_range_self i⟩⟩,
      (le_max_left b k).trans_lt (hlarge n i)⟩

end TopologyByExample.MADSlicing

end
end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.MADPositive
section _Consolidated_002

/-!
# Positive sets for an almost-disjoint family

A set is positive when infinitely many family members meet it infinitely.
The definitions retain the actual sets and the existing almost-disjoint
family interface. Maximality controls the complementary finite-support case.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set

namespace TopologyByExample.MADSlicing

/-- Family members meeting a given set infinitely. -/
def support (𝒜 : Set (Set ℕ)) (S : Set ℕ) : Set (Set ℕ) :=
  {A | A ∈ 𝒜 ∧ (A ∩ S).Infinite}

/-- Positivity means infinitely many members have infinite intersection. -/
def Positive (𝒜 : Set (Set ℕ)) (S : Set ℕ) : Prop := (support 𝒜 S).Infinite

/-- Supported members belong to the original family. -/
theorem support_subset (𝒜 : Set (Set ℕ)) (S : Set ℕ) : support 𝒜 S ⊆ 𝒜 :=
  fun _ h ↦ h.1

/-- Enlarging the tested set preserves each infinite intersection. -/
theorem support_mono {𝒜 : Set (Set ℕ)} {S T : Set ℕ} (hST : S ⊆ T) :
    support 𝒜 S ⊆ support 𝒜 T :=
  fun _ h ↦ ⟨h.1, h.2.mono (inter_subset_inter_right _ hST)⟩

/-- Almost inclusion also preserves each supported member. -/
theorem support_mono_almost {𝒜 : Set (Set ℕ)} {S T : Set ℕ} (hST : S ⊆* T) :
    support 𝒜 S ⊆ support 𝒜 T := by
  intro A hA
  refine ⟨hA.1, AlmostSubset.infinite ?_ hA.2⟩
  exact hST.subset (by intro x hx; exact ⟨hx.1.2, fun h ↦ hx.2 ⟨hx.1.1, h⟩⟩)

/-- Positivity is upward closed under almost inclusion. -/
theorem Positive.mono_almost {𝒜 : Set (Set ℕ)} {S T : Set ℕ}
    (hS : Positive 𝒜 S) (hST : S ⊆* T) : Positive 𝒜 T :=
  hS.mono (support_mono_almost hST)

/-- The whole underlying set is positive for any infinite family of infinite sets. -/
theorem positive_univ {𝒜 : Set (Set ℕ)} (h𝒜 : IsAlmostDisjointFamily 𝒜)
    (hInf : 𝒜.Infinite) : Positive 𝒜 univ := by
  have he : support 𝒜 univ = 𝒜 := by
    ext A
    simp only [support, mem_ofPred_eq, inter_univ]
    exact ⟨And.left, fun h ↦ ⟨h, h𝒜.infinite_members A h⟩⟩
  simpa only [Positive, he] using hInf

/-- A positive tested set is infinite. -/
theorem Positive.infinite {𝒜 : Set (Set ℕ)} {S : Set ℕ}
    (hS : Positive 𝒜 S) : S.Infinite := by
  obtain ⟨A, hA⟩ := hS.nonempty
  exact hA.2.mono inter_subset_right

/-- The supported members cover all but finitely many points for a maximal family. -/
theorem almostSubset_sUnion_support {𝒜 : Set (Set ℕ)}
    (h𝒜 : IsMaximalAlmostDisjointFamily 𝒜) (S : Set ℕ) : S ⊆* ⋃₀ support 𝒜 S := by
  by_contra h
  obtain ⟨A, hA, hAS⟩ := h𝒜.meets_infinite (S \ ⋃₀ support 𝒜 S) h
  have hmem : A ∈ support 𝒜 S :=
    ⟨hA, hAS.mono (inter_subset_inter_right _ sdiff_subset)⟩
  have he : A ∩ (S \ ⋃₀ support 𝒜 S) = ∅ := by
    apply eq_empty_iff_forall_notMem.mpr
    rintro x ⟨hxA, _, hx⟩
    exact hx (mem_sUnion.mpr ⟨A, hmem, hxA⟩)
  exact hAS (he ▸ finite_empty)

end TopologyByExample.MADSlicing

end
end
end _Consolidated_002

end _Consolidated_003

-- Source: TopologyByExample.Theorems.RealCardinalities
section _Consolidated_004

/-!
# Cardinalities of real lines and planes with different topologies

Changing the topology on the reals or adjoining finitely many points preserves their
cardinality. The real plane has the same cardinality as the real line.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.RealCardinalities

/-- The real numbers with any specified topology have continuum cardinality. -/
theorem withTopology_real {t : TopologicalSpace ℝ} : CardinalityContinuum (WithTopology ℝ t) :=
  (mk_congr (WithTopology.equiv _ _)).trans mk_real

/-- Adjoining a single point preserves continuum cardinality. -/
theorem option {X : Type*} (h : CardinalityContinuum X) : CardinalityContinuum (Option X) := by
  change #(Option X) = 𝔠
  rw [mk_option, show #X = 𝔠 from h]
  exact continuum_add_nat 1

/-- Adjoining two points preserves continuum cardinality. -/
theorem sum_bool {X : Type} (h : CardinalityContinuum X) : CardinalityContinuum (X ⊕ Bool) := by
  change #(X ⊕ Bool) = 𝔠
  rw [mk_sum, lift_id, lift_id, mk_bool, show #X = 𝔠 from h]
  exact continuum_add_ofNat

/-- The Cartesian plane has continuum cardinality. -/
theorem real_plane : CardinalityContinuum (ℝ × ℝ) := by
  change #(ℝ × ℝ) = 𝔠
  rw [mk_prod, lift_id, mk_real, continuum_mul_self]

end TopologyByExample.RealCardinalities
end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.CollapseDispersion
section _Consolidated_005

/-!
# Dispersion points in collapse quotients

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section
open Set Topology
namespace TopologyByExample.Collapse
variable {X : Type*} [TopologicalSpace X] {A : Set X}

/-- Away from a closed collapsed set, the quotient map is an open embedding. -/
theorem isOpenEmbedding_compl (hA : IsClosed A) :
    IsOpenEmbedding (fun x : ↥(Aᶜ) => mk A x.val) := by
  refine .of_continuous_injective_isOpenMap
    (continuous_mk.comp continuous_subtypeVal) ?_ ?_
  · intro x y h
    exact Subtype.ext (eq_of_mk_eq_mk_of_notMem h x.property)
  · intro U hU
    have ho := hA.isOpen_compl.isOpenEmbedding_subtypeVal.isOpenMap U hU
    have hs : ∀ x ∈ Subtype.val '' U, x ∈ A → A ⊆ Subtype.val '' U := by
      rintro x ⟨y, _, rfl⟩ hx
      exact (y.property hx).elim
    simpa only [Set.image_image] using isOpen_image_mk ho hs

omit [TopologicalSpace X] in
/-- The image of the uncollapsed points is the complement of the collapsed point. -/
theorem range_compl {p : X} (hp : p ∈ A) :
    Set.range (fun x : ↥(Aᶜ) => mk A x.val) = ({mk A p} : Set (Collapse A))ᶜ := by
  ext y
  constructor
  · rintro ⟨x, rfl⟩ h
    exact x.property (mem_of_mk_eq_mk_of_mem h hp)
  · intro hy
    obtain ⟨x, rfl⟩ := surjective_mk y
    have hx : x ∉ A := fun hx => hy (mk_eq_mk_of_mem hx hp)
    exact ⟨⟨x, hx⟩, rfl⟩

/-- Collapsing a closed set containing a dispersion point preserves that property. -/
theorem isTotallyDisconnected_compl_collapsed (hA : IsClosed A) {p : X}
    (hp : p ∈ A) (hd : IsTotallyDisconnected ({p}ᶜ : Set X)) :
    IsTotallyDisconnected ({mk A p}ᶜ : Set (Collapse A)) := by
  have hsub : Aᶜ ⊆ ({p}ᶜ : Set X) := by
    intro x hx he
    exact hx (he ▸ hp)
  have htd : TotallyDisconnectedSpace ↥(Aᶜ) :=
    totallyDisconnectedSpace_subtype_iff.mpr (fun t ht hc => hd t (ht.trans hsub) hc)
  rw [← range_compl hp]
  exact (isOpenEmbedding_compl hA).isEmbedding.isTotallyDisconnected_range.mpr htd

end TopologyByExample.Collapse
end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.CompactCharacter
section _Consolidated_006

/-!
# Character of singleton intersections in compact spaces

In a compact Hausdorff space, a singleton expressed as an intersection of
kappa many open sets has character at most kappa, for infinite kappa. Closed
neighbourhood refinements and compactness produce the required local base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology Cardinal

namespace TopologyByExample.CardinalFunctions

universe u

/-- Finite subsets of a type of size at most an infinite cardinal satisfy the same bound. -/
theorem cardinal_finset_le {ι : Type u} {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ) (hι : #ι ≤ κ) :
    #(Finset ι) ≤ κ := by
  have : Infinite κ.out := infinite_iff.mpr (by simpa only [mk_out] using hκ)
  obtain ⟨e⟩ : Nonempty (ι ↪ κ.out) := by
    apply (Cardinal.le_def ι κ.out).mp
    simpa only [mk_out] using hι
  exact (Finset.mapEmbedding e).toEmbedding.cardinal_le.trans_eq
    (by simp only [mk_finset_of_infinite, mk_out])

variable {X : Type u} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    {x : X} {ι : Type u} {κ : Cardinal.{u}}

/-- A small open family isolating a point bounds its character in a compact Hausdorff space. -/
theorem localCharacter_le_of_iInter_eq_singleton (hκ : ℵ₀ ≤ κ) (hι : #ι ≤ κ)
    (U : ι → Set X) (hU : ∀ i, IsOpen (U i)) (heq : ⋂ i, U i = {x}) :
    localCharacter x ≤ κ := by
  classical
  have hxU (i : ι) : x ∈ U i := mem_iInter.mp (heq.symm ▸ mem_singleton x) i
  choose V hxV hVc hVU using
    fun i => exists_mem_nhds_isClosed_subset ((hU i).mem_nhds (hxU i))
  let F : Finset ι → Set X := fun a => ⋂ i ∈ a, V i
  have hFn (a : Finset ι) : F a ∈ 𝓝 x :=
    (biInter_mem a.finite_toSet).mpr fun i _ => hxV i
  have hFc (a : Finset ι) : IsClosed (F a) := isClosed_biInter fun i _ => hVc i
  have hdir : Directed (· ⊇ ·) F := by
    intro a b
    refine ⟨a ∪ b, ?_, ?_⟩
    · intro y hy
      exact mem_iInter₂.mpr fun i hi => mem_iInter₂.mp hy i (Finset.mem_union_left b hi)
    · intro y hy
      exact mem_iInter₂.mpr fun i hi => mem_iInter₂.mp hy i (Finset.mem_union_right a hi)
  have hFi : ⋂ a, F a = {x} := by
    apply Subset.antisymm
    · intro y hy
      rw [← heq]
      apply mem_iInter.mpr
      intro i
      exact hVU i (mem_iInter₂.mp (mem_iInter.mp hy {i}) i (Finset.mem_singleton_self i))
    · rintro y (rfl : y = x)
      exact mem_iInter.mpr fun a => mem_of_mem_nhds (hFn a)
  have hB : IsLocalBase x (range F) := by
    refine ⟨?_, ?_⟩
    · rintro W ⟨a, rfl⟩
      exact hFn a
    · intro W hW
      have hW' : W ∈ 𝓝ˢ (⋂ a, F a) := by rwa [hFi, nhdsSet_singleton]
      obtain ⟨a, ha⟩ := exists_subset_nhds_of_isCompact' hdir
        (fun a => (hFc a).isCompact) hFc hW'
      exact ⟨F a, mem_range_self a, ha⟩
  exact hB.localCharacter_le.trans (mk_range_le.trans (cardinal_finset_le hκ hι))

end TopologyByExample.CardinalFunctions
end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.DenseSubspaces
section _Consolidated_007

/-!
# Two properties inherited by dense subspaces

The countable chain condition and extremal disconnectedness pass to dense
subspaces. Open extensions of disjoint relative open sets remain disjoint,
since an open intersection would meet the dense subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}

/-- The countable chain condition passes to a dense subspace. -/
theorem ccc_of_isDenseInducing (hf : IsDenseInducing f)
    (hY : ∀ S : Set (Set Y), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  classical
  intro S hS hd
  choose U hU hpre using fun s : S ↦ hf.isInducing.isOpen_iff.1 (hS s.val s.property).1
  have hne (s : S) : (U s).Nonempty := by
    obtain ⟨x, hx⟩ := (hS s.val s.property).2
    exact ⟨f x, by simpa only [← hpre s, mem_preimage] using hx⟩
  have hinj : Function.Injective U := by
    intro s t he
    apply Subtype.ext
    rw [← hpre s, ← hpre t, he]
  have hdisj : Pairwise (fun s t : S ↦ Disjoint (U s) (U t)) := by
    intro s t hst
    apply disjoint_iff_inter_eq_empty.2
    apply eq_empty_iff_forall_notMem.2
    intro y hy
    obtain ⟨x, hx⟩ := hf.dense.exists_mem_open ((hU s).inter (hU t)) ⟨y, hy⟩
    exact disjoint_left.1 (hd s.property t.property (fun h ↦ hst (Subtype.ext h)))
      (by simpa only [← hpre s, id_eq, mem_preimage] using hx.1)
      (by simpa only [← hpre t, id_eq, mem_preimage] using hx.2)
  have hc := hY (range U) (by
    rintro _ ⟨s, rfl⟩
    exact ⟨hU s, hne s⟩) (by
    rintro _ ⟨s, rfl⟩ _ ⟨t, rfl⟩ hst
    exact hdisj (fun he ↦ hst (he ▸ rfl)))
  have hc' : (univ : Set S).Countable :=
    countable_of_injective_of_countable_image hinj.injOn (by simpa using hc)
  have : Countable S := countable_univ_iff.1 hc'
  exact to_countable S

/-- Extremal disconnectedness passes to a dense subspace. -/
theorem extremallyDisconnected_of_isDenseInducing (hf : IsDenseInducing f)
    [ExtremallyDisconnected Y] : ExtremallyDisconnected X where
  open_closure U hU := by
    obtain ⟨V, hV, rfl⟩ := hf.isInducing.isOpen_iff.1 hU
    have he : closure (f '' (f ⁻¹' V)) = closure V := by
      apply le_antisymm (closure_mono (image_preimage_subset _ _))
      exact closure_minimal (hf.dense.subset_closure_image_preimage_of_isOpen hV) isClosed_closure
    rw [hf.isInducing.closure_eq_preimage_closure_image, he]
    exact (ExtremallyDisconnected.open_closure V hV).preimage hf.continuous

end TopologyByExample
end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.HomotopyGroupInseparable
section _Consolidated_008

/-!
# Homotopy groups and inseparable points

Homotopy groups are insensitive to replacing a space by its Kolmogorov quotient:

* `genLoop_homotopic_of_inseparable`: generalized loops with pointwise inseparable values are
  homotopic relative to the boundary;
* `homotopyGroupMap_bijective_of_inseparable`, `homotopyGroupMulEquivOfInseparable`: a map with
  a right inverse `g` such that `g ∘ f` moves every point to an inseparable point induces
  isomorphisms of homotopy groups;
* `homotopyGroupMulEquivOfHomeomorph`, `homotopyGroupProdIndiscreteMulEquiv`,
  `homotopyGroupSeparationQuotientMulEquiv`: homeomorphisms, the projection from a product with
  an indiscrete space and the Kolmogorov quotient map induce isomorphisms of homotopy groups.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Function Topology unitInterval

namespace TopologyByExample

section Inseparable

variable {N X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Two generalized loops whose values are pointwise inseparable are homotopic relative to the
boundary: the homotopy is the first loop at time `0` and the second loop afterwards. -/
theorem genLoop_homotopic_of_inseparable {x : X} {p q : GenLoop N X x}
    (h : ∀ t, Inseparable (p t) (q t)) : GenLoop.Homotopic p q := by
  classical
  refine ⟨{ toFun := fun s ↦ if s.1 = 0 then p s.2 else q s.2
            continuous_toFun := ?_
            map_zero_left := fun t ↦ by simp
            map_one_left := fun t ↦ by simp
            prop' := fun τ t ht ↦ ?_ }⟩
  · rw [continuous_def]
    intro W hW
    convert (hW.preimage p.val.continuous).preimage continuous_snd using 1
    ext s
    simp only [mem_preimage]
    split_ifs
    · rfl
    · exact ((h s.2).mem_open_iff hW).symm
  · change (if τ = 0 then p t else q t) = p t
    split_ifs
    · rfl
    · exact (q.property t ht).trans (p.property t ht).symm

/-- The generalized loop obtained by composing a generalized loop at `x` with a continuous map
`f`, as a generalized loop at a point `y` equal to `f x`. -/
def genLoopMapOfEq (f : C(X, Y)) {x : X} {y : Y} (h : f x = y) (p : GenLoop N X x) :
    GenLoop N Y y :=
  ⟨f.comp p.val, fun t ht ↦ by rw [ContinuousMap.comp_apply, p.property t ht, h]⟩

@[simp]
theorem genLoopMapOfEq_apply (f : C(X, Y)) {x : X} {y : Y} (h : f x = y) (p : GenLoop N X x)
    (t : N → I) : genLoopMapOfEq f h p t = f (p t) :=
  rfl

/-- If `f ∘ g` is the identity and `g ∘ f` moves every point to an inseparable point, then `f`
induces a bijection of homotopy groups. -/
theorem homotopyGroupMap_bijective_of_inseparable (f : C(X, Y)) (g : C(Y, X)) {x : X}
    (hx : g (f x) = x) (hfg : ∀ y, f (g y) = y) (hgf : ∀ z, Inseparable (g (f z)) z) :
    Bijective (homotopyGroupMap (N := N) f x) := by
  refine ⟨fun a b hab ↦ ?_, fun b ↦ ?_⟩
  · induction a using Quotient.inductionOn with | h p => ?_
    induction b using Quotient.inductionOn with | h q => ?_
    have hab' : (⟦genLoopMap f x p⟧ : HomotopyGroup N Y (f x)) = ⟦genLoopMap f x q⟧ := hab
    have h : GenLoop.Homotopic (genLoopMap f x p) (genLoopMap f x q) := Quotient.exact hab'
    have h' : GenLoop.Homotopic (genLoopMapOfEq g hx (genLoopMap f x p))
        (genLoopMapOfEq g hx (genLoopMap f x q)) :=
      ContinuousMap.HomotopicRel.comp_continuousMap h g
    exact Quotient.sound <|
      ((genLoop_homotopic_of_inseparable fun t ↦ (hgf (p t)).symm).trans h').trans
        (genLoop_homotopic_of_inseparable fun t ↦ hgf (q t))
  · induction b using Quotient.inductionOn with | h q => ?_
    refine ⟨⟦genLoopMapOfEq g hx q⟧, ?_⟩
    exact congrArg (fun r ↦ (⟦r⟧ : HomotopyGroup N Y (f x)))
      (GenLoop.ext _ _ fun t ↦ hfg (q t))

/-- The bijection of homotopy groups induced by a map `f` with a right inverse `g` such that
`g ∘ f` moves every point to an inseparable point. -/
def homotopyGroupEquivOfInseparable (f : C(X, Y)) (g : C(Y, X)) {x : X} (hx : g (f x) = x)
    (hfg : ∀ y, f (g y) = y) (hgf : ∀ z, Inseparable (g (f z)) z) :
    HomotopyGroup N X x ≃ HomotopyGroup N Y (f x) :=
  Equiv.ofBijective _ (homotopyGroupMap_bijective_of_inseparable f g hx hfg hgf)

/-- The isomorphism of homotopy groups induced by a map `f` with a right inverse `g` such that
`g ∘ f` moves every point to an inseparable point. -/
def homotopyGroupMulEquivOfInseparable [DecidableEq N] [Nonempty N] (f : C(X, Y))
    (g : C(Y, X)) {x : X} (hx : g (f x) = x) (hfg : ∀ y, f (g y) = y)
    (hgf : ∀ z, Inseparable (g (f z)) z) :
    HomotopyGroup N X x ≃* HomotopyGroup N Y (f x) :=
  MulEquiv.ofBijective (homotopyGroupMapHom f x)
    (homotopyGroupMap_bijective_of_inseparable f g hx hfg hgf)

@[simp]
theorem homotopyGroupMulEquivOfInseparable_apply [DecidableEq N] [Nonempty N] (f : C(X, Y))
    (g : C(Y, X)) {x : X} (hx : g (f x) = x) (hfg : ∀ y, f (g y) = y)
    (hgf : ∀ z, Inseparable (g (f z)) z) (a : HomotopyGroup N X x) :
    homotopyGroupMulEquivOfInseparable f g hx hfg hgf a = homotopyGroupMap f x a :=
  rfl

/-- A homeomorphism induces an isomorphism of homotopy groups. -/
def homotopyGroupMulEquivOfHomeomorph [DecidableEq N] [Nonempty N] (e : X ≃ₜ Y) (x : X) :
    HomotopyGroup N X x ≃* HomotopyGroup N Y (e x) :=
  homotopyGroupMulEquivOfInseparable e.toContinuousMap e.symm.toContinuousMap
    (e.symm_apply_apply x) e.apply_symm_apply fun z ↦ congrArg 𝓝 (e.symm_apply_apply z)

/-- The projection from the product with an indiscrete space induces an isomorphism of
homotopy groups. -/
def homotopyGroupProdIndiscreteMulEquiv [DecidableEq N] [Nonempty N] {Z : Type*}
    [TopologicalSpace Z] [IndiscreteTopology Z] (y : Y) (z : Z) :
    HomotopyGroup N (Y × Z) (y, z) ≃* HomotopyGroup N Y y :=
  homotopyGroupMulEquivOfInseparable (ContinuousMap.fst : C(Y × Z, Y))
    ⟨fun y' ↦ (y', z), by fun_prop⟩ rfl (fun _ ↦ rfl)
    fun _ ↦ Inseparable.prod (Inseparable.refl _) (Inseparable.all _ _)

end Inseparable

/-! ### The Kolmogorov quotient -/

section SeparationQuotient

variable {X : Type*} [TopologicalSpace X]

open SeparationQuotient

open Classical in
/-- A section of the Kolmogorov quotient map sending the class of `x` to `x`. -/
def separationQuotientSection (x : X) : SeparationQuotient X → X := fun z ↦
  if z = mk x then x else surjInv surjective_mk z

theorem mk_separationQuotientSection (x : X) (z : SeparationQuotient X) :
    mk (separationQuotientSection x z) = z := by
  unfold separationQuotientSection
  split_ifs with h
  · exact h.symm
  · exact surjInv_eq surjective_mk z

@[simp]
theorem separationQuotientSection_mk (x : X) : separationQuotientSection x (mk x) = x := by
  simp [separationQuotientSection]

/-- Every section of the Kolmogorov quotient map is continuous; in particular
`separationQuotientSection x` is. -/
theorem continuous_separationQuotientSection (x : X) :
    Continuous (separationQuotientSection x) := by
  rw [continuous_def]
  intro U hU
  convert isOpenMap_mk U hU using 1
  ext z
  constructor
  · intro hz
    exact ⟨_, hz, mk_separationQuotientSection x z⟩
  · rintro ⟨u, hu, rfl⟩
    exact ((mk_eq_mk.1 (mk_separationQuotientSection x (mk u))).mem_open_iff hU).2 hu

/-- The section `separationQuotientSection x` as a continuous map. -/
def separationQuotientSectionMap (x : X) : C(SeparationQuotient X, X) :=
  ⟨separationQuotientSection x, continuous_separationQuotientSection x⟩

/-- The Kolmogorov quotient map induces a bijection of homotopy groups in every degree. -/
def homotopyGroupSeparationQuotientEquiv (n : ℕ) (x : X) :
    HomotopyGroup.Pi n X x ≃ HomotopyGroup.Pi n (SeparationQuotient X) (mk x) :=
  homotopyGroupEquivOfInseparable ⟨mk, continuous_mk⟩ (separationQuotientSectionMap x)
    (separationQuotientSection_mk x) (mk_separationQuotientSection x)
    fun _ ↦ mk_eq_mk.1 (mk_separationQuotientSection x _)

/-- The Kolmogorov quotient map induces an isomorphism `π_{n+1}(X, x) ≃* π_{n+1}(X/~, [x])`. -/
def homotopyGroupSeparationQuotientMulEquiv (n : ℕ) (x : X) :
    HomotopyGroup.Pi (n + 1) X x ≃* HomotopyGroup.Pi (n + 1) (SeparationQuotient X) (mk x) :=
  homotopyGroupMulEquivOfInseparable ⟨mk, continuous_mk⟩ (separationQuotientSectionMap x)
    (separationQuotientSection_mk x) (mk_separationQuotientSection x)
    fun _ ↦ mk_eq_mk.1 (mk_separationQuotientSection x _)

@[simp]
theorem homotopyGroupSeparationQuotientMulEquiv_apply (n : ℕ) (x : X)
    (a : HomotopyGroup.Pi (n + 1) X x) :
    homotopyGroupSeparationQuotientMulEquiv n x a = homotopyGroupMap ⟨mk, continuous_mk⟩ x a :=
  rfl

end SeparationQuotient

end TopologyByExample
end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.Lawrence.PressingDown
section _Consolidated_009

/-!
# Pressing down on the limit ordinals below `ω₁`

This file is part of the reorganisation of the argument of L. B. Lawrence, *Failure of normality
in the box product of uncountably many real lines*, Trans. Amer. Math. Soc. 348 (1996) 187-203.
It proves the consequence A6 of Fodor's pressing-down lemma used there: a function `r` on the
limit ordinals below `ω₁` with `r ε < ε` has an infinite fibre `fib r ε β` below some limit
`ε < ω₁` (`exists_infinite_fib_of_regressive`).

The proof transports `r` to the well order `(ω₁).ToType`, where the limit points form a club
(`isClub_limit`), hence a stationary set; Mathlib's Fodor lemma gives a stationary, hence
uncountable, fibre, and a countably infinite part of that fibre lies below a later point of it.

This file was written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.Lawrence

open Order Set
open scoped Ordinal Cardinal

/-- The well order of the countable ordinals, as a small type. -/
private abbrev Ω₁ : Type := (ω₁ : Ordinal.{0}).ToType

private lemma cof_omega_one : (ω₁ : Ordinal.{0}).cof = ℵ₁ := by
  simp

private noncomputable instance : IsRegularCardinalOrder Ω₁ where
  type_lt_le_ord_cof := by
    rw [Ordinal.type_toType, Ordinal.cof_toType, cof_omega_one]
    simp

private lemma cof_Ω₁_ne : Order.cof Ω₁ ≠ ℵ₀ := by
  rw [Ordinal.cof_toType, cof_omega_one]
  exact Cardinal.aleph0_lt_aleph_one.ne'

/-- The ordinal denoted by a point of `Ω₁`. -/
private noncomputable def ord (x : Ω₁) : Ordinal.{0} := (Ordinal.ToType.mk.symm x).val

private lemma ord_lt (x : Ω₁) : ord x < ω₁ := (Ordinal.ToType.mk.symm x).property

private lemma ord_lt_ord {x y : Ω₁} : ord x < ord y ↔ x < y :=
  Ordinal.ToType.mk.symm.lt_iff_lt (x := x) (y := y)

private lemma ord_injective : Function.Injective ord := fun _ _ h =>
  Ordinal.ToType.mk.symm.injective (Subtype.ext h)

/-- The point of `Ω₁` denoting an ordinal below `ω₁`. -/
private noncomputable def pt (o : Ordinal.{0}) (h : o < ω₁) : Ω₁ :=
  Ordinal.ToType.mk ⟨o, h⟩

private lemma ord_pt (o : Ordinal.{0}) (h : o < ω₁) : ord (pt o h) = o := by
  simp [ord, pt]

private lemma succ_lt_omega_one {o : Ordinal.{0}} (h : o < ω₁) : Order.succ o < ω₁ :=
  (Cardinal.isSuccLimit_omega 1).succ_lt h

private lemma cof_Ω₁ : Order.cof Ω₁ = ℵ₁ := by
  rw [Ordinal.cof_toType, cof_omega_one]

private lemma lt_pt_succ (x : Ω₁) :
    x < pt (Order.succ (ord x)) (succ_lt_omega_one (ord_lt x)) := by
  rw [← ord_lt_ord, ord_pt]
  exact Order.lt_succ _

private instance : Nonempty Ω₁ := ⟨pt 0 (Cardinal.isSuccLimit_omega 1).pos⟩

private instance : NoMaxOrder Ω₁ := ⟨fun x => ⟨_, lt_pt_succ x⟩⟩

/-- The limit points of `Ω₁` form a club. -/
private lemma isClub_limit : IsClub {x : Ω₁ | IsSuccLimit (ord x)} := by
  have hc : IsClub {a : Ω₁ | ∀ b < a,
      a ∈ Ioi (pt (Order.succ (ord b)) (succ_lt_omega_one (ord_lt b)))} :=
    IsClub.diag cof_Ω₁_ne (fun b => isClub_Ioi _)
  have hz : IsClub (Ioi (pt 0 (Cardinal.isSuccLimit_omega 1).pos)) := isClub_Ioi _
  convert hc.inter cof_Ω₁_ne hz using 1
  ext a
  simp only [mem_ofPred_eq, mem_inter_iff, mem_Ioi, ← ord_lt_ord, ord_pt,
    Ordinal.isSuccLimit_iff, isSuccPrelimit_iff_succ_lt]
  constructor
  · rintro ⟨h0, h⟩
    exact ⟨fun b hb => h _ hb, pos_iff_ne_zero.2 h0⟩
  · rintro ⟨h, h0⟩
    refine ⟨h0.ne', fun o ho => ?_⟩
    have := h (pt o (ho.trans (ord_lt a))) (by rw [ord_pt]; exact ho)
    rwa [ord_pt] at this

/-- A countable subset of `Ω₁` has a strict upper bound. -/
private lemma exists_gt_of_countable {A : Set Ω₁} (hA : A.Countable) :
    ∃ c, ∀ x ∈ A, x < c := by
  rw [← not_isCofinal_iff]
  intro h
  have h1 := Order.cof_le h
  rw [cof_Ω₁] at h1
  exact absurd (h1.trans (Cardinal.mk_le_aleph0_iff.2 hA.to_subtype))
    (not_le.2 Cardinal.aleph0_lt_aleph_one)

/-- **Pressing down on the limit ordinals below `ω₁`.** A function `r` with `r ε < ε` on the
limit ordinals `ε < ω₁` has an infinite fibre `fib r ε β` below some limit ordinal
`ε < ω₁`. -/
theorem exists_infinite_fib_of_regressive (r : Ordinal.{0} → Ordinal.{0})
    (hr : ∀ ε, Order.IsSuccLimit ε → ε < ω₁ → r ε < ε) :
    ∃ ε ∈ Lim ω₁, ∃ β, (fib r ε β).Infinite := by
  classical
  let S : Set Ω₁ := {x | IsSuccLimit (ord x)}
  let f : Ω₁ → Ω₁ := fun x =>
    if h : IsSuccLimit (ord x) then pt (r (ord x)) ((hr _ h (ord_lt x)).trans (ord_lt x)) else x
  have hS : IsStationary S := isClub_limit.isStationary cof_Ω₁_ne
  have hf : ∀ x ∈ S, f x < x := by
    intro x hx
    simp only [f, ↓reduceDIte, show IsSuccLimit (ord x) from hx]
    rw [← ord_lt_ord, ord_pt]
    exact hr _ hx (ord_lt x)
  obtain ⟨b, hb⟩ := exists_isStationary_preimage_singleton cof_Ω₁_ne hS hf
  have hFinf : (S ∩ f ⁻¹' {b}).Infinite := by
    intro hfin
    obtain ⟨c, hc⟩ := exists_gt_of_countable hfin.countable
    obtain ⟨x, hx, hcx⟩ := hb (isClub_Ioi c)
    exact (hc x hx).not_gt hcx
  let e := Set.Infinite.natEmbedding _ hFinf
  obtain ⟨c, hc⟩ := exists_gt_of_countable
    (Set.countable_range (fun n : ℕ => (e n).val))
  obtain ⟨ε, hε, hcε⟩ := hb (isClub_Ioi c)
  have hεlim : IsSuccLimit (ord ε) := hε.1
  refine ⟨ord ε, ⟨hεlim, ord_lt ε⟩, ord b, ?_⟩
  have hsub : (fun n : ℕ => ord (e n).val) '' univ ⊆ fib r (ord ε) (ord b) := by
    rintro _ ⟨n, -, rfl⟩
    have hn := (e n).property
    have hlt : (e n).val < ε :=
      (hc _ ⟨n, rfl⟩).trans hcε
    refine ⟨⟨hn.1, ord_lt_ord.2 hlt⟩, ?_⟩
    have h1 : f (e n).val = b := hn.2
    simp only [f, ↓reduceDIte, show IsSuccLimit (ord (e n).val) from hn.1] at h1
    have h2 := congrArg ord h1
    rw [ord_pt] at h2
    exact h2
  refine Set.Infinite.mono hsub (Set.infinite_image_iff ?_ |>.2 Set.infinite_univ)
  exact fun m _ n _ h => e.injective (Subtype.ext (ord_injective h))

end TopologyByExample.Lawrence
end

end _Consolidated_009
