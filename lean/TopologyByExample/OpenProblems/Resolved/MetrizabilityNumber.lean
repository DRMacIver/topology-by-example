/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.OpenProblems.RecentProgress3Part2
import Mathlib.Topology.Compactification.OnePoint.Basic
import Mathlib.Topology.Separation.PerfectlyNormal

/-!
# Two formulations of Szymański's problem for compact spaces

To pass from countable covers to a source of metrizability number exactly ℵ₀,
we construct a compact Hausdorff space of that metrizability number. The key
is that in the one-point compactification of an uncountable sum of compacta,
a metrizable subspace containing infinity misses an entire summand.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.MetrizabilityNumber

open RecentProgress2 RecentProgress3Part2

private def Layers (X : Type) [TopologicalSpace X] : Prop :=
  ∃ D : ℕ → Set X, (∀ n, IsDiscrete (D n)) ∧ ∀ x, ∃ n, x ∈ D n

private def Needs (X : Type) [TopologicalSpace X] (n : ℕ) : Prop :=
  ∀ (J : Type) [Fintype J] (M : J → Set X), (∀ j, MetrizableSpace (M j)) →
    (∀ x, ∃ j, x ∈ M j) → n ≤ Fintype.card J

variable {ι : Type} {X : ι → Type} [∀ i, TopologicalSpace (X i)]

private theorem layers (h : ∀ i, Layers (X i)) : Layers (OnePoint (Σ i, X i)) := by
  choose D hd hx using h
  let S (n : ℕ) : Set (Σ i, X i) := {z | z.2 ∈ D z.1 n}
  have hs (n : ℕ) : IsDiscrete (S n) := by
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    rintro ⟨i, x⟩ h
    obtain ⟨U, ho, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp (hd i n) x h
    refine ⟨Sigma.mk i '' U, isOpenMap_sigmaMk _ ho, ?_⟩
    apply eq_singleton_iff_unique_mem.mpr
    refine ⟨⟨mem_image_of_mem _ (he.ge rfl).1, h⟩, ?_⟩
    rintro _ ⟨⟨y, hy, rfl⟩, h'⟩
    exact congrArg (Sigma.mk i) (show y = x from he.le ⟨hy, h'⟩)
  let E : ℕ → Set (OnePoint (Σ i, X i))
    | 0 => {OnePoint.infty}
    | n + 1 => OnePoint.some '' S n
  refine ⟨E, ?_, OnePoint.forall.mpr ⟨⟨0, rfl⟩, ?_⟩⟩
  · rintro (_ | n)
    · rw [isDiscrete_iff_discreteTopology]
      exact inferInstanceAs (DiscreteTopology ↥({OnePoint.infty} : Set (OnePoint (Σ i, X i))))
    · exact (hs n).image OnePoint.isOpenEmbedding_coe.isInducing
  · rintro ⟨i, x⟩
    obtain ⟨n, hn⟩ := hx i x
    exact ⟨n + 1, ⟨⟨i, x⟩, hn, rfl⟩⟩

private theorem misses [Uncountable ι] {S : Set (OnePoint (Σ i, X i))}
    (hm : MetrizableSpace S) (hi : OnePoint.infty ∈ S) :
    ∃ i, ∀ x : X i, OnePoint.some (Sigma.mk i x) ∉ S := by
  let p : S := ⟨OnePoint.infty, hi⟩
  obtain ⟨U, ho, he⟩ := (isClosed_singleton (x := p)).isGδ.eq_iInter_nat
  have cut (n : ℕ) : ∃ A : Set ι, A.Finite ∧
      ∀ (i : ι), i ∉ A → ∀ (x : X i) (h : OnePoint.some (Sigma.mk i x) ∈ S),
        (⟨_, h⟩ : S) ∈ U n := by
    obtain ⟨V, hv, hV⟩ := isOpen_induced_iff.mp (ho n)
    have hp : OnePoint.infty ∈ V := by
      change p ∈ Subtype.val ⁻¹' V
      rw [hV]
      exact mem_iInter.mp (he.le rfl) n
    obtain ⟨A, T, ha, -, ht⟩ :=
      IsCompact.sigma_exists_finite_sigma_eq _ ((OnePoint.isOpen_iff_of_mem hp).mp hv).2
    refine ⟨A, ha, fun i h x hx ↦ ?_⟩
    rw [← hV]
    by_contra hn
    exact h (show Sigma.mk i x ∈ A.sigma T from ht.ge hn).1
  choose A ha hf using cut
  obtain ⟨i, -, hi'⟩ := not_subset.mp
    (fun h ↦ not_countable_univ ((countable_iUnion fun n ↦ (ha n).countable).mono h))
  refine ⟨i, fun x hx ↦ ?_⟩
  have eq : (⟨_, hx⟩ : S) = p := he.ge (mem_iInter.mpr fun n ↦
    hf n i (fun h ↦ hi' (mem_iUnion.mpr ⟨n, h⟩)) x hx)
  exact OnePoint.coe_ne_infty _ (congrArg Subtype.val eq)

private instance [∀ i, CompactSpace (X i)] : WeaklyLocallyCompactSpace (Σ i, X i) where
  exists_compact_mem_nhds := by
    rintro ⟨i, x⟩
    refine ⟨Sigma.mk i '' univ, isCompact_univ.image continuous_sigmaMk, ?_⟩
    exact (isOpenMap_sigmaMk _ isOpen_univ).mem_nhds (mem_image_of_mem _ (mem_univ x))

private theorem pieces (n : ℕ) :
    ∃ (Z : Type) (_ : TopologicalSpace Z), CompactSpace Z ∧ T2Space Z ∧ Layers Z ∧ Needs Z n := by
  classical
  induction n with
  | zero =>
    exact ⟨Unit, inferInstance, inferInstance, inferInstance,
      ⟨fun _ ↦ univ, fun _ ↦ isDiscrete_iff_discreteTopology.mpr inferInstance,
        fun _ ↦ ⟨0, trivial⟩⟩, fun _ _ _ _ _ ↦ Nat.zero_le _⟩
  | succ n ih =>
    obtain ⟨Z, t, hc, ht, hl, hn⟩ := ih
    let W := OnePoint (Σ _ : ℝ, Z)
    refine ⟨W, inferInstance, inferInstance, inferInstance, layers (fun _ ↦ hl), ?_⟩
    intro J _ M hm h
    obtain ⟨j, hj⟩ := h OnePoint.infty
    obtain ⟨i, hi⟩ := misses (hm j) hj
    let f : Z → W := fun z ↦ OnePoint.some (Sigma.mk i z)
    have hf : IsEmbedding f := OnePoint.isOpenEmbedding_coe.isEmbedding.comp IsEmbedding.sigmaMk
    let J' := {k : J // k ≠ j}
    have H : n ≤ Fintype.card J' := by
      refine hn J' (fun k ↦ f ⁻¹' M k.val) (fun k ↦ ?_) (fun z ↦ ?_)
      · have ht' : MapsTo f (f ⁻¹' M k.val) (M k.val) := fun _ h ↦ h
        have := hm k.val
        exact (hf.restrict ht').metrizableSpace
      · obtain ⟨k, hk⟩ := h (f z)
        exact ⟨⟨k, by rintro rfl; exact hi z hk⟩, hk⟩
    exact Nat.succ_le_of_lt (H.trans_lt (Fintype.card_subtype_lt (x := j) (not_not.mpr rfl)))

private theorem example_space :
    ∃ (Z : Type) (_ : TopologicalSpace Z), CompactSpace Z ∧ T2Space Z ∧ Layers Z ∧
      ∀ n, Needs Z n := by
  choose Z t hc ht hl hn using pieces
  refine ⟨OnePoint (Σ i, Z i), inferInstance, inferInstance, inferInstance, layers hl, ?_⟩
  intro n J _ M hm h
  let f : Z n → OnePoint (Σ i, Z i) := fun z ↦ OnePoint.some (Sigma.mk n z)
  have hf : IsEmbedding f := OnePoint.isOpenEmbedding_coe.isEmbedding.comp IsEmbedding.sigmaMk
  refine hn n J (fun j ↦ f ⁻¹' M j) (fun j ↦ ?_) (fun z ↦ h (f z))
  have h' : MapsTo f (f ⁻¹' M j) (M j) := fun _ h ↦ h
  have := hm j
  exact (hf.restrict h').metrizableSpace


variable {A B : Type} [TopologicalSpace A] [TopologicalSpace B]

private theorem attained (Y : Type) [TopologicalSpace Y] :
    ∃ (J : Type) (M : J → Set Y), #J = metrizabilityNum Y ∧
      (∀ j, MetrizableSpace (M j)) ∧ ⋃ j, M j = Set.univ := by
  apply csInf_mem (s := {κ : Cardinal.{0} | ∃ (J : Type) (M : J → Set Y), #J = κ ∧
    (∀ j, MetrizableSpace (M j)) ∧ ⋃ j, M j = Set.univ})
  exact ⟨#Y, Y, fun y ↦ {y}, rfl, fun y ↦ inferInstance,
    eq_univ_of_forall fun y ↦ mem_iUnion.mpr ⟨y, rfl⟩⟩

private theorem coincide (Y : Type) [TopologicalSpace Y] :
    metrizabilityNumber Y = metrizabilityNum Y := by
  unfold metrizabilityNumber metrizabilityNum
  congr 1
  ext
  simp only [mem_ofPred_eq]
  exact exists_congr fun _ ↦ exists_congr fun _ ↦ and_congr_right fun _ ↦ and_comm

private theorem enlarged (hm : metrizabilityNum A ≤ ℵ₀) (hl : Layers B)
    (hb : ∀ n, Needs B n) : metrizabilityNum (A ⊕ B) = ℵ₀ := by
  apply le_antisymm
  · obtain ⟨J, M, hj, hM, h⟩ := attained A
    have : Countable J := mk_le_aleph0_iff.mp (hj.le.trans hm)
    obtain ⟨D, hd, hx⟩ := hl
    let N : J ⊕ ℕ → Set (A ⊕ B) := Sum.elim (fun j ↦ Sum.inl '' M j) (fun n ↦ Sum.inr '' D n)
    refine le_trans ?_ (mk_le_aleph0 (α := J ⊕ ℕ))
    apply csInf_le'
    refine ⟨J ⊕ ℕ, N, rfl, ?_, eq_univ_of_forall ?_⟩
    · rintro (j | n)
      · have := hM j
        exact ((IsEmbedding.inl (Y := B)).homeomorphImage (M j)).symm.isEmbedding.metrizableSpace
      · have := (hd n).image (IsEmbedding.inr (X := A)).isInducing
        have : DiscreteTopology ↥(Sum.inr '' D n : Set (A ⊕ B)) :=
          isDiscrete_iff_discreteTopology.mp this
        exact inferInstanceAs (MetrizableSpace ↥(Sum.inr '' D n : Set (A ⊕ B)))
    · rintro (a | b)
      · obtain ⟨j, ha⟩ := mem_iUnion.mp (h.ge (mem_univ a))
        exact mem_iUnion.mpr ⟨.inl j, mem_image_of_mem _ ha⟩
      · obtain ⟨n, hn⟩ := hx b
        exact mem_iUnion.mpr ⟨.inr n, mem_image_of_mem _ hn⟩
  · by_contra! h
    obtain ⟨J, M, hj, hM, h⟩ := attained (A ⊕ B)
    have : Finite J := mk_lt_aleph0_iff.mp (hj.le.trans_lt ‹metrizabilityNum (A ⊕ B) < ℵ₀›)
    let := Fintype.ofFinite J
    apply Nat.not_succ_le_self (Fintype.card J)
    refine hb _ J (fun j ↦ Sum.inr ⁻¹' M j) (fun j ↦ ?_) (fun b ↦ ?_)
    · have h' : MapsTo Sum.inr (Sum.inr ⁻¹' M j) (M j) := fun _ h ↦ h
      have := hM j
      exact (IsEmbedding.inr.restrict h').metrizableSpace
    · obtain ⟨j, hj⟩ := mem_iUnion.mp (h.ge (mem_univ (Sum.inr b)))
      exact ⟨j, hj⟩

/-- TBE-OP-3490 is equivalent to a negative answer to TBE-OP-0814. -/
public theorem op3490_iff_not_op0814 :
    IsmailSzymanskiPerfectMapRaisesCompactCountableMetrizabilityNumber ↔
      ¬ SzymanskiCompactCountableUnionMetrizableContinuousImage := by
  constructor
  · rintro ⟨P, Q, _, _, f, hc, ht, ht', hf, hs, hp, hq⟩ h
    rw [coincide] at hp hq
    exact hq.not_ge (h P Q f hc ht ht' hf.1 hs hp.le)
  · intro h
    unfold SzymanskiCompactCountableUnionMetrizableContinuousImage at h
    push Not at h
    obtain ⟨P, Q, t, t', f, hc, ht, ht', hf, hs, hp, hq⟩ := h
    have : Nonempty Q := by
      by_contra! hn
      apply hq.not_ge
      refine le_trans ?_ (mk_le_aleph0 (α := Q))
      exact csInf_le' ⟨Q, fun y ↦ {y}, rfl, fun y ↦ inferInstance,
        eq_univ_of_forall fun y ↦ isEmptyElim y⟩
    obtain ⟨Z, _, hc', ht'', hl, hn⟩ := example_space
    let g : P ⊕ Z → Q := Sum.elim f (fun _ ↦ Classical.arbitrary Q)
    have hg : Continuous g := hf.sumElim continuous_const
    have hgs : Function.Surjective g := by
      intro y
      obtain ⟨x, rfl⟩ := hs y
      exact ⟨.inl x, rfl⟩
    refine ⟨P ⊕ Z, Q, inferInstance, t', g, inferInstance, inferInstance, ht',
      ⟨hg, hg.isClosedMap, hgs, fun _ ↦ (isClosed_singleton.preimage hg).isCompact⟩,
      hgs, ?_, ?_⟩
    · rw [coincide]
      exact enlarged hp hl hn
    · rwa [coincide]

end TopologyByExample.OpenProblems.Resolved.MetrizabilityNumber
