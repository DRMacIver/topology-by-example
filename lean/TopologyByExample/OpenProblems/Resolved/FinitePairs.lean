/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Axioms.LeafBundle001
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.Theorems.ClosedLindelof
import TopologyByExample.Theorems.LiphamGeneral
import TopologyByExample.Theorems.SparseTwin007

/-!
# A Lindelöf ccc first countable `p`-space that is not separable

Let `E` be the set of binary sequences and give the set `M` of finite subsets of `E` the topology
in which `A` and `B` are close when they have the same set of initial segments of length `n` for
a large `n`. This is a separable metrizable space. Let `X` be the set of pairs `(A, x)` with `A`
in `M` and `x ⊆ A`, as a subspace of `M × 2^E`. Then

* `X` is closed in `M × 2^E`, so its projection to `M` is a perfect map: `X` is a Lindelöf
  paracompact `p`-space;
* `X` is first countable, since on the pairs `(B, y)` with `B` close to `A` and `y ∩ A = x` the
  second coordinate converges to `x` as `B` converges to `A`;
* the family of nonempty open sets is a countable union of centred families, since two basic open
  sets given by the same traces on `M`, and by finite conditions satisfied by the same member of a
  countable dense subset of `2^E`, meet: take the union of two finite sets. So `X` is ccc;
* `X` is not separable, as a countable set of pairs mentions only countably many points of `E`.

So the statement that Lindelöf ccc `p`-spaces of countable tightness are separable is false in
ZFC, and in particular Martin's axiom with the negation of the continuum hypothesis does not
imply it.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology TopologicalSpace Filter Cardinal

namespace TopologyByExample.OpenProblems.Resolved.FinitePairs

/-- The index set, the binary sequences. -/
abbrev E : Type := ℕ → Bool

/-- The initial segment of length `n`. -/
def cut (n : ℕ) (x : E) : Fin n → Bool := fun i ↦ x i

/-- The finite subsets of `E`, to carry the topology of their traces. -/
structure M : Type where
  /-- The finite set. -/
  set : Finset E

/-- The sequence of traces of a finite set. -/
def trace (A : M) : ∀ n : ℕ, Finset (Fin n → Bool) := fun n ↦ A.set.image (cut n)

instance (n : ℕ) : TopologicalSpace (Finset (Fin n → Bool)) := ⊥

instance (n : ℕ) : DiscreteTopology (Finset (Fin n → Bool)) := ⟨rfl⟩

instance : TopologicalSpace M := TopologicalSpace.induced trace inferInstance

theorem exists_cut {A : Finset E} {x : E} (hx : x ∉ A) : ∃ n, cut n x ∉ A.image (cut n) := by
  classical
  have h (a : E) : ∃ n, a ∈ A → a n ≠ x n := by
    by_cases ha : a ∈ A
    · obtain ⟨n, hn⟩ := Function.ne_iff.mp (show a ≠ x from fun h ↦ hx (h ▸ ha))
      exact ⟨n, fun _ ↦ hn⟩
    · exact ⟨0, fun h ↦ absurd h ha⟩
  choose n hn using h
  refine ⟨A.sup n + 1, fun h ↦ ?_⟩
  obtain ⟨a, ha, he⟩ := Finset.mem_image.mp h
  exact hn a ha (congrFun he ⟨n a, Nat.lt_succ_of_le (Finset.le_sup ha)⟩)

theorem isEmbedding_trace : IsEmbedding trace := by
  refine ⟨⟨rfl⟩, fun A B h ↦ ?_⟩
  have key {A B : M} (h : trace A = trace B) : A.set ⊆ B.set := by
    intro x hx
    by_contra hn
    obtain ⟨n, hn⟩ := exists_cut hn
    refine hn ?_
    rw [← show trace A n = B.set.image (cut n) from congrFun h n]
    exact Finset.mem_image_of_mem _ hx
  cases A; cases B
  exact congrArg M.mk (Finset.Subset.antisymm (key h) (key h.symm))

instance : MetrizableSpace M := isEmbedding_trace.metrizableSpace

instance : SecondCountableTopology M := isEmbedding_trace.secondCountableTopology

theorem isOpen_eq {S T : Type} [TopologicalSpace S] [TopologicalSpace T] [DiscreteTopology T]
    {f : S → T} (hf : Continuous f) (c : T) : IsOpen {x | f x = c} :=
  (isOpen_discrete ({c} : Set T)).preimage hf

/-- The sets with a given trace form an open set. -/
theorem isOpen_trace (n : ℕ) (t : Finset (Fin n → Bool)) : IsOpen {A : M | trace A n = t} :=
  (isOpen_discrete ({t} : Set (Finset (Fin n → Bool)))).preimage
    ((continuous_apply n).comp isEmbedding_trace.continuous)

/-- Pairs of a finite set and a subset of it. -/
abbrev X : Type := {p : M × (E → Bool) // ∀ i, p.2 i = true → i ∈ p.1.set}

theorem isClosed_pairs : IsClosed {p : M × (E → Bool) | ∀ i, p.2 i = true → i ∈ p.1.set} := by
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  rintro ⟨A, x⟩ h
  simp only [mem_compl_iff, mem_ofPred_eq, not_forall] at h
  obtain ⟨i, hi, hA⟩ := h
  obtain ⟨n, hn⟩ := exists_cut hA
  have ho : IsOpen {y : E → Bool | y i = true} :=
    isOpen_eq (continuous_apply (A := fun _ : E ↦ Bool) i) true
  refine ⟨{A' | trace A' n = trace A n} ×ˢ {y : E → Bool | y i = true}, ?_,
    (isOpen_trace _ _).prod ho,
    rfl, hi⟩
  rintro ⟨B, y⟩ ⟨hB, hy⟩ h
  refine hn ?_
  rw [← show trace B n = A.set.image (cut n) from hB]
  exact Finset.mem_image_of_mem _ (h i hy)

/-- The projection to the finite sets. -/
def proj (p : X) : M := p.val.1

theorem isPerfectMap_proj : IsPerfectMap proj := by
  have hc : IsClosedEmbedding (Subtype.val : X → M × (E → Bool)) :=
    isClosed_pairs.isClosedEmbedding_subtypeVal
  have hp : IsProperMap proj :=
    (isProperMap_fst_of_compactSpace (X := M) (Y := E → Bool)).comp hc.isProperMap
  refine ⟨hp.continuous, hp.isClosedMap, fun A ↦ ⟨⟨(A, fun _ ↦ false), fun _ h ↦ ?_⟩, rfl⟩,
    fun A ↦ hp.isCompact_preimage isCompact_singleton⟩
  exact absurd h Bool.false_ne_true

theorem isParacompactPSpace : PearlTopologyProceedings2.IsParacompactPSpace X :=
  ⟨inferInstance, M, inferInstance, proj, inferInstance, isPerfectMap_proj⟩

instance : LindelofSpace X := by
  obtain ⟨-, hm, -, hk⟩ := isPerfectMap_proj
  exact lindelofSpace_of_closedMap hm fun y ↦ (hk y).isLindelof

/-- The members of a countable base at a pair. -/
def nbhd (p : X) (n : ℕ) : Set X :=
  {q | trace q.val.1 n = trace p.val.1 n ∧ ∀ i ∈ p.val.1.set, q.val.2 i = p.val.2 i}

theorem isOpen_nbhd (p : X) (n : ℕ) : IsOpen (nbhd p n) := by
  have hf : Continuous fun q : X ↦ q.val.1 := continuous_fst.comp continuous_subtypeVal
  have he : nbhd p n = {q : X | trace q.val.1 n = trace p.val.1 n} ∩
      {q : X | ∀ i ∈ p.val.1.set, q.val.2 i = p.val.2 i} := by
    ext
    rfl
  rw [he]
  refine ((isOpen_trace n (trace p.val.1 n)).preimage hf).inter ?_
  have : {q : X | ∀ i ∈ p.val.1.set, q.val.2 i = p.val.2 i} =
      ⋂ i ∈ p.val.1.set, {q : X | q.val.2 i = p.val.2 i} := by
    ext
    simp
  rw [this]
  exact isOpen_biInter_finset fun i _ ↦
    isOpen_eq ((continuous_apply (A := fun _ : E ↦ Bool) i).comp
      (continuous_snd.comp continuous_subtypeVal)) _

/-- Agreement of longer traces gives agreement of shorter ones. -/
theorem trace_mono {A B : M} {m n : ℕ} (h : m ≤ n) (he : trace A n = trace B n) :
    trace A m = trace B m := by
  have key (A : M) : trace A m = (trace A n).image fun s i ↦ s (Fin.castLE h i) := by
    rw [trace, trace, Finset.image_image]
    rfl
  rw [key A, key B, he]

theorem nhds_eq (p : X) : 𝓝 p = ⨅ n, 𝓟 (nbhd p n) := by
  refine le_antisymm (le_iInf fun n ↦ le_principal_iff.mpr
    ((isOpen_nbhd p n).mem_nhds ⟨rfl, fun _ _ ↦ rfl⟩)) ?_
  have hn (n : ℕ) : nbhd p n ∈ ⨅ n, 𝓟 (nbhd p n) :=
    mem_iInf_of_mem n (mem_principal_self _)
  rw [nhds_subtype_eq_comap, ← tendsto_iff_comap, nhds_prod_eq]
  refine Tendsto.prodMk ?_ ?_
  · rw [isEmbedding_trace.toIsInducing.nhds_eq_comap, tendsto_comap_iff, tendsto_pi_nhds]
    intro n
    rw [nhds_discrete, tendsto_pure]
    exact mem_of_superset (hn n) fun q hq ↦ hq.1
  · rw [tendsto_pi_nhds]
    intro i
    rw [nhds_discrete, tendsto_pure]
    by_cases hi : i ∈ p.val.1.set
    · exact mem_of_superset (hn 0) fun q hq ↦ hq.2 i hi
    · obtain ⟨n, h⟩ := exists_cut hi
      refine mem_of_superset (hn n) fun q hq ↦ ?_
      have h₁ : p.val.2 i = false := by
        by_contra h'
        exact hi (p.prop i (Bool.eq_true_of_not_eq_false h'))
      have h₂ : q.val.2 i = false := by
        by_contra h'
        refine h ?_
        rw [← show trace q.val.1 n = p.val.1.set.image (cut n) from hq.1]
        exact Finset.mem_image_of_mem _ (q.prop i (Bool.eq_true_of_not_eq_false h'))
      exact h₂.trans h₁.symm

instance : FirstCountableTopology X :=
  ⟨fun p ↦ nhds_eq p ▸ isCountablyGenerated_seq _⟩

/-- The open sets are a countable union of centred families: here two sets with the same code
meet. -/
theorem countable_of_pairwiseDisjoint (S : Set (Set X)) (hS : ∀ s ∈ S, IsOpen s ∧ s.Nonempty)
    (hd : S.PairwiseDisjoint id) : S.Countable := by
  classical
  have : SeparableSpace (E → Bool) :=
    OpenProblems.Solutions.CompactAbelian.separableSpace_pi_of_injective id fun _ _ h ↦ h
  obtain ⟨D, hD⟩ := exists_dense_seq (E → Bool)
  have h (s : S) : ∃ p : X, ∃ n, nbhd p n ⊆ s.val := by
    obtain ⟨p, hp⟩ := (hS _ s.prop).2
    have := (hS _ s.prop).1.mem_nhds hp
    rw [nhds_eq] at this
    refine ⟨p, ?_⟩
    have hb : (⨅ n, 𝓟 (nbhd p n)).HasBasis (fun _ ↦ True) (nbhd p) :=
      hasBasis_iInf_principal (directed_of_isDirected_le fun m n hmn q hq ↦
        ⟨trace_mono hmn hq.1, hq.2⟩)
    obtain ⟨n, -, hn⟩ := hb.mem_iff.mp this
    exact ⟨n, hn⟩
  choose p n hp using h
  have hd' (s : S) : ∃ m, ∀ i ∈ (p s).val.1.set, D m i = (p s).val.2 i := by
    have ho : IsOpen (⋂ i ∈ (p s).val.1.set, {y : E → Bool | y i = (p s).val.2 i}) :=
      isOpen_biInter_finset fun i _ ↦
        isOpen_eq (continuous_apply i) _
    obtain ⟨m, hm⟩ := hD.exists_mem_open ho ⟨(p s).val.2, by simp⟩
    exact ⟨m, by simpa using hm⟩
  choose m hm using hd'
  let code (s : S) : (Σ n, Finset (Fin n → Bool)) × ℕ := (⟨n s, trace (p s).val.1 (n s)⟩, m s)
  have hc : Function.Injective code := by
    intro s t h
    have hn : n s = n t := congrArg (fun c ↦ c.1.1) h
    have hm' : m s = m t := congrArg Prod.snd h
    have ht : trace (p s).val.1 (n s) = trace (p t).val.1 (n s) := by
      have := (Prod.ext_iff.mp h).1
      simp only [code] at this
      rw [Sigma.mk.injEq] at this
      obtain ⟨_, h₂⟩ := this
      revert h₂
      rw [← hn]
      exact eq_of_heq
    by_contra hne
    have hdis := hd s.prop t.prop fun h ↦ hne (Subtype.ext h)
    let q : X := ⟨(⟨(p s).val.1.set ∪ (p t).val.1.set⟩,
      fun i ↦ (p s).val.2 i || (p t).val.2 i), by
        intro i hi
        rcases Bool.or_eq_true_iff.mp hi with h | h
        · exact Finset.mem_union_left _ ((p s).prop i h)
        · exact Finset.mem_union_right _ ((p t).prop i h)⟩
    have hq : trace q.val.1 (n s) = trace (p s).val.1 (n s) := by
      change ((p s).val.1.set ∪ (p t).val.1.set).image (cut (n s)) = _
      rw [Finset.image_union]
      change trace (p s).val.1 (n s) ∪ trace (p t).val.1 (n s) = _
      rw [← ht, Finset.union_self]
    have hf {r : S} (i : E) (h : (p r).val.2 i = true) : D (m r) i = true := by
      rw [hm r i ((p r).prop i h), h]
    refine disjoint_left.mp hdis (hp s ⟨hq, fun i hi ↦ ?_⟩)
      (hp t ⟨by rw [← hn, hq, ht], fun i hi ↦ ?_⟩)
    · change ((p s).val.2 i || (p t).val.2 i) = _
      cases h : (p t).val.2 i
      · rw [Bool.or_false]
      · have := hf i h
        rw [← hm', hm s i hi] at this
        rw [this, Bool.or_true]
    · change ((p s).val.2 i || (p t).val.2 i) = _
      cases h : (p s).val.2 i
      · rw [Bool.false_or]
      · have := hf i h
        rw [hm', hm t i hi] at this
        rw [this, Bool.or_true]
  exact countable_coe_iff.mp hc.countable

theorem topCellularity_le : topCellularity X ≤ ℵ₀ := by
  refine csSup_le' ?_
  rintro κ ⟨𝒰, h𝒰, hd, rfl⟩
  exact le_aleph0_iff_set_countable.2 (countable_of_pairwiseDisjoint 𝒰 h𝒰 hd)

theorem not_separable : ¬SeparableSpace X := by
  classical
  intro h
  obtain ⟨C, hC, hd⟩ := exists_countable_dense X
  have hc : (⋃ p ∈ C, (p.val.1.set : Set E)).Countable :=
    hC.biUnion fun p _ ↦ p.val.1.set.countable_toSet
  obtain ⟨i, hi⟩ := (ne_univ_iff_exists_notMem (⋃ p ∈ C, (p.val.1.set : Set E))).mp fun h ↦ by
    rw [h] at hc
    have hE : #E ≤ ℵ₀ := mk_le_aleph0_iff.mpr (countable_univ_iff.mp hc)
    rw [show #E = 𝔠 by simp [E]] at hE
    exact hE.not_gt aleph0_lt_continuum
  have ho : IsOpen {p : X | p.val.2 i = true} :=
    isOpen_eq ((continuous_apply (A := fun _ : E ↦ Bool) i).comp
      (continuous_snd.comp continuous_subtypeVal)) _
  obtain ⟨p, hp, hpC⟩ := hd.inter_open_nonempty _ ho
    ⟨⟨(⟨{i}⟩, fun j ↦ decide (j = i)), fun j hj ↦
      Finset.mem_singleton.mpr (of_decide_eq_true hj)⟩, decide_eq_true rfl⟩
  exact hi (mem_biUnion hpC (p.prop i hp))

/-- Lindelöf ccc paracompact `p`-spaces of countable tightness need not be separable. -/
public theorem op3412 :
    ¬PearlTopologyProceedings2.ArhangelskiiS32MaNotChLindelofCccPSpaceCountablyTightSeparable := by
  intro h
  exact not_separable (h X inferInstance isParacompactPSpace topCellularity_le
    countablyTightSpace_of_firstCountableTopology)

open PearlTopologyProceedings2 in
/-- Under Martin's axiom and `𝔠 = ℵ₂` the hypotheses of the conditional question hold, and its
conclusion fails. -/
public theorem op11183 (h : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1) ∧
    Cardinal.continuum.{0} = Cardinal.aleph 2) :
    ¬ArhangelskiiS32MaNotChLindelofCccPSpaceCountablyTightSeparableConditional := by
  intro h'
  obtain ⟨h₁, h₂⟩ := Forcing.martinsAxiom_and_not_ch_of_maAleph1_continuumEqAleph2 h
  exact op3412 (h' h₁ h₂)

end TopologyByExample.OpenProblems.Resolved.FinitePairs
