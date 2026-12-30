/-
Copyright (c) 2026 Deklan Webster, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
public import TopologyByExample.OpenProblems.Opit2Ch57To70
import TopologyByExample.OpenProblems.Resolved.MultiCatLayer073
import TopologyByExample.OpenProblems.Resolved.ContinuumTools
import TopologyByExample.OpenProblems.Resolved.MultiCatLayer065
import TopologyByExample.Spaces.CantorSet
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.Consolidated.TbeOp0932
import Mathlib.Tactic

/-!
# Hereditarily strongly infinite-dimensional compacta and their finite powers

We use the diagonal construction of Rubin and Walsh. A Cantor parameter records a sequence
of disjoint open refinements. This permits one to apply the thinning construction to arbitrary
subspaces. The block argument adapts code from `CoverTests.thin_covers` written by Codex
under the direction of Lucas Wiman.

The fourth power of every nondegenerate metric continuum contains a one-dimensional
continuum. We prove this directly by approximating continua in the fourth power by
continua covered by two disjoint families of small open sets. The key is a family
of disjoint zero-dimensional compacta in the square, each meeting every product of
two sufficiently large subcontinua. These give a choice of connected crosses near
each point of the fourth power. Baire's theorem in the hyperspace then gives the
dimension bound at all scales.

This suffices for the questions of Fedorchuk and Pol. Either the compactum from
the diagonal construction gives the desired counterexample to closure under
squaring or its square does. For the related result on products of three
hereditarily infinite-dimensional compacta, see M. Levin, *A dimensional property
of Cartesian product*, Fund. Math. 220 (2013), 281–286.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.TbeOp2504

open CoverTests Solutions.TbeOp1242 Opit2Ch57To70 Opit1GeneralContinuaAlgCp

variable {X : Type} [TopologicalSpace X] [MetrizableSpace X]

omit [MetrizableSpace X] in
/-- A Cantor parameter codes any sequence of pairs of open sets. -/
private theorem universal [SecondCountableTopology X] [Nonempty X] :
    ∃ W : ℕ → Bool → Set (cantorSet × X), (∀ n i, IsOpen (W n i)) ∧
      ∀ V : ℕ → Bool → Set X, (∀ n i, IsOpen (V n i)) →
        ∃ c : cantorSet, ∀ n i x, (c, x) ∈ W n i ↔ x ∈ V n i := by
  classical
  obtain ⟨B, hb, -, hbase⟩ := exists_countable_basis X
  have : Countable B := hb.to_subtype
  have : Nonempty B := by
    obtain ⟨x⟩ := ‹Nonempty X›
    obtain ⟨V, hv, -⟩ := hbase.exists_subset_of_mem_open (mem_univ x) isOpen_univ
    exact ⟨⟨V, hv⟩⟩
  obtain ⟨e, he⟩ := exists_surjective_nat B
  obtain ⟨q, hq, hs⟩ := CantorSet.exists_continuous_surjective_of_compactSpace
    (ℕ → Bool → ℕ → Bool)
  let f := q ∘ cantorSetHomeomorphNatToBool
  have hf : Continuous f := hq.comp cantorSetHomeomorphNatToBool.continuous
  let W (n : ℕ) (i : Bool) := ⋃ k : ℕ,
    {p : cantorSet × X | f p.1 n i k = true} ∩ Prod.snd ⁻¹' (e k).val
  refine ⟨W, fun n i ↦ isOpen_iUnion fun k ↦ ?_, fun V hV ↦ ?_⟩
  · have hc : Continuous (fun p : cantorSet × X ↦ f p.1 n i k) :=
      (continuous_apply k).comp ((continuous_apply i).comp
        ((continuous_apply n).comp (hf.comp continuous_fst)))
    exact ((isOpen_discrete ({true} : Set Bool)).preimage hc).inter
      ((hbase.isOpen (e k).property).preimage continuous_snd)
  · obtain ⟨c, hc⟩ := (hs.comp cantorSetHomeomorphNatToBool.surjective)
      (fun n i k ↦ decide ((e k).val ⊆ V n i))
    change f c = _ at hc
    refine ⟨c, fun n i x ↦ ?_⟩
    simp only [W, mem_iUnion, mem_inter_iff, mem_ofPred_eq, hc, decide_eq_true_eq, mem_preimage]
    refine ⟨fun ⟨k, h, h'⟩ ↦ h h', fun hx ↦ ?_⟩
    obtain ⟨D, hd, hxD, hsub⟩ := hbase.exists_subset_of_mem_open hx (hV n i)
    obtain ⟨k, hk⟩ := he ⟨D, hd⟩
    exact ⟨k, by rw [hk]; exact hsub, by rw [hk]; exact hxD⟩

private theorem select_levels [SecondCountableTopology X] [Nonempty X]
    {U : ℕ → Bool → Set X} (hu : Rows U) {t : X → ℝ} (ht : Continuous t) :
    ∃ V : ℕ → Bool → Set X, (∀ n i, IsOpen (V n i) ∧ V n i ⊆ U n i) ∧
      (∀ n, Pairwise fun i j ↦ Disjoint (V n i) (V n j)) ∧
      ∀ K : Set X, IsWeaklyInfiniteDimensional K →
        ∃ c ∈ Icc (0 : ℝ) 1, ∀ x ∈ K, t x = c → ∃ n i, x ∈ V n i := by
  obtain ⟨W, ho, hcode⟩ := universal (X := X)
  let S := {x : X | ∃ hc : t x ∈ cantorSet,
    ∀ n, Pairwise fun i j ↦ (⟨t x, hc⟩, x) ∈ W n i → (⟨t x, hc⟩, x) ∉ W n j}
  let u (x : S) : cantorSet := ⟨t x.val, x.property.choose⟩
  have hc : Continuous u := (ht.comp continuous_subtypeVal).subtype_mk _
  let Z (n : ℕ) (i : Bool) := (Subtype.val ⁻¹' U n i : Set S) ∩
    (fun x ↦ (u x, x.val)) ⁻¹' W n i
  have hz (n i) : IsOpen (Z n i) ∧ Z n i ⊆ Subtype.val ⁻¹' U n i :=
    ⟨(((hu n).1 i).preimage continuous_subtypeVal).inter
      ((ho n i).preimage (hc.prodMk continuous_subtypeVal)), inter_subset_left⟩
  have hd (n) : Pairwise fun i j ↦ Disjoint (Z n i) (Z n j) :=
    fun _ _ hij ↦ disjoint_left.mpr fun x hi hj ↦ x.property.choose_spec n hij hi.2 hj.2
  choose V hv hdis using fun n ↦ extend_row (hu n).1 (Z n) (hz n) (hd n)
  refine ⟨V, fun n i ↦ ⟨(hv n i).1, (hv n i).2.1⟩, hdis, fun K hw ↦ ?_⟩
  obtain ⟨A, ha, had, hcov⟩ := ambient_selections (S := K) hu
    (binary_screens_of_weak hw fun n ↦
      ⟨fun i ↦ ((hu n).1 i).preimage continuous_subtypeVal, fun x ↦ (hu n).2 x.val⟩)
  obtain ⟨c, he⟩ := hcode A (fun n i ↦ (ha n i).1)
  refine ⟨c, cantorSet_subset_unitInterval c.property, fun x hx htx ↦ ?_⟩
  have hm : t x ∈ cantorSet := htx.symm ▸ c.property
  have heq : (⟨t x, hm⟩ : cantorSet) = c := Subtype.ext htx
  have hxS : x ∈ S := by
    refine ⟨hm, fun n i j hij ↦ ?_⟩
    simp only [heq, he]
    exact fun hi hj ↦ disjoint_left.mp (had n hij) hi hj
  obtain ⟨n, i, hi⟩ := hcov x hx
  refine ⟨n, i, (hv n i).2.2 (show (⟨x, hxS⟩ : S) ∈ Z n i from ⟨(ha n i).2 hi, ?_⟩)⟩
  change ((⟨t x, hm⟩ : cantorSet), x) ∈ W n i
  exact heq.symm ▸ (he n i x).mpr hi

/-- Countably many functions separating a point from the complement of any neighbourhood. -/
private theorem test_functions [SecondCountableTopology X] [Nonempty X] :
    ∃ t : ℕ → X → ℝ, (∀ n, Continuous (t n)) ∧
      ∀ x : X, ∀ O : Set X, IsOpen O → x ∈ O →
        ∃ n, t n x < 0 ∧ ∀ y ∉ O, 1 < t n y := by
  obtain ⟨B, hb, -, hbase⟩ := exists_countable_basis X
  have : Countable B := hb.to_subtype
  let A := {p : B × B // closure p.1.val ⊆ p.2.val}
  have haux (x : X) (O : Set X) (ho : IsOpen O) (hx : x ∈ O) :
      ∃ a : A, x ∈ closure a.val.1.val ∧ a.val.2.val ⊆ O := by
    obtain ⟨D, hd, hxd, hdO⟩ := hbase.exists_subset_of_mem_open hx ho
    obtain ⟨E, he, hxe, heD⟩ := hbase.exists_closure_subset ((hbase.isOpen hd).mem_nhds hxd)
    exact ⟨⟨(⟨E, he⟩, ⟨D, hd⟩), heD⟩, subset_closure hxe, hdO⟩
  have : Nonempty A := by
    obtain ⟨x⟩ := ‹Nonempty X›
    exact (haux x univ isOpen_univ (mem_univ _)).nonempty
  obtain ⟨e, he⟩ := exists_surjective_nat A
  choose f hf hg _ using fun a : A ↦
    exists_continuous_zero_one_of_isClosed isClosed_closure
      (hbase.isOpen a.val.2.property).isClosed_compl
      (disjoint_compl_right_iff_subset.mpr a.property)
  refine ⟨fun n x ↦ 3 * f (e n) x - 1, fun n ↦
    (continuous_const.mul (f (e n)).continuous).sub continuous_const, fun x O ho hx ↦ ?_⟩
  obtain ⟨a, ha, ha'⟩ := haux x O ho hx
  obtain ⟨n, rfl⟩ := he a
  refine ⟨n, ?_, fun y hy ↦ ?_⟩
  · norm_num [hf _ ha]
  · norm_num [hg _ (show y ∈ (e n).val.2.valᶜ from fun h ↦ hy (ha' h))]

private theorem thin [SecondCountableTopology X] [Nonempty X]
    {U : ℕ → Bool → Set X} (hu : Rows U) (hn : ¬ Screens U) :
    ∃ S : Set X, IsClosed S ∧ ¬ IsWeaklyInfiniteDimensional S ∧
      ∀ K : Set S, IsWeaklyInfiniteDimensional K → CoveringDimLe 0 K := by
  obtain ⟨t, ht, hsep⟩ := test_functions (X := X)
  let B (r n : ℕ) := U (Nat.pair r n)
  choose W ho hd hc using fun r ↦
    select_levels (U := B (r + 1)) (fun n ↦ hu _) (ht r)
  let S := (⋃ r, ⋃ n, ⋃ i, W r n i)ᶜ
  have hs : IsClosed S := (isOpen_iUnion fun r ↦ isOpen_iUnion fun n ↦
    isOpen_iUnion fun i ↦ (ho r n i).1).isClosed_compl
  refine ⟨S, hs, ?_, ?_⟩
  · intro hw
    apply hn
    obtain ⟨V, hv, hvd, hcov⟩ := ambient_selections (S := S) (U := B 0) (fun n ↦ hu _)
      (binary_screens_of_weak hw fun n ↦
        ⟨fun i ↦ ((hu _).1 i).preimage continuous_subtypeVal, fun x ↦ (hu _).2 x.val⟩)
    let Z : ℕ × ℕ → Bool → Set X
      | (0, n) => V n
      | (r + 1, n) => W r n
    refine ⟨fun n ↦ Z (Nat.unpair n), ?_, ?_, fun x ↦ ?_⟩
    · intro n
      obtain ⟨⟨r, j⟩, rfl⟩ := Nat.pairEquiv.surjective n
      change ∀ i, IsOpen (Z (Nat.unpair (Nat.pair r j)) i) ∧
        Z (Nat.unpair (Nat.pair r j)) i ⊆ U (Nat.pair r j) i
      rw [Nat.unpair_pair]
      cases r
      · exact hv j
      · exact ho _ j
    · intro n
      dsimp only
      cases Nat.unpair n with
      | mk r j =>
        cases r
        · exact hvd j
        · exact hd _ j
    · by_cases hx : x ∈ S
      · obtain ⟨n, i, hi⟩ := hcov x hx
        exact ⟨Nat.pair 0 n, i, by simpa only [Nat.unpair_pair] using hi⟩
      · obtain ⟨r, hr⟩ := mem_iUnion.mp (not_not.mp hx)
        obtain ⟨n, i, hi⟩ := mem_iUnion₂.mp hr
        exact ⟨Nat.pair (r + 1) n, i, by simpa only [Nat.unpair_pair] using hi⟩
  · intro K hw
    let f (x : K) : X := x.val.val
    have hf : IsEmbedding f := IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal
    have hwr := (weak_iff_of_homeomorph hf.toHomeomorph).mp hw
    have : ZeroDimensionalSpace K := by
      rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
      refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.2) ?_
      intro x O hx ho'
      obtain ⟨D, hD, rfl⟩ := hf.isInducing.isOpen_iff.mp ho'
      obtain ⟨r, h₀, h₁⟩ := hsep (f x) D hD hx
      obtain ⟨c, hcc, hl⟩ := hc r _ hwr
      have hne (y : K) : t r (f y) ≠ c := by
        intro he
        obtain ⟨n, i, hi⟩ := hl _ (mem_range_self y) he
        exact y.val.property (mem_iUnion.mpr ⟨r, mem_iUnion₂.mpr ⟨n, i, hi⟩⟩)
      have hct : Continuous (fun y ↦ t r (f y)) := (ht r).comp hf.continuous
      refine ⟨{y | t r (f y) < c}, ⟨?_, isOpen_lt hct continuous_const⟩, h₀.trans_le hcc.1,
        fun y hy ↦ by_contra fun hn' ↦ (not_lt_of_ge (hcc.2.trans (h₁ _ hn').le)) hy⟩
      have he : {y | t r (f y) < c} = {y | t r (f y) ≤ c} :=
        Set.ext fun y ↦ (lt_iff_le_and_ne.trans (and_iff_left (hne y)))
      rw [he]
      exact isClosed_le hct continuous_const
    exact coveringDimLe_of_coveringDimLe_shrink
      (PolishSpaces.zeroDimensional_lindelof_coveringDimLe_zero (X := ↥K))

/-- A strongly infinite-dimensional compactum all of whose weakly infinite-dimensional
subspaces have dimension zero. -/
public theorem exists_compactum :
    ∃ (H : Type) (_ : TopologicalSpace H), CompactSpace H ∧ MetrizableSpace H ∧
      ¬ IsWeaklyInfiniteDimensional H ∧
      ∀ K : Set H, IsWeaklyInfiniteDimensional K → CoveringDimLe 0 K := by
  have hn : ¬ IsWeaklyInfiniteDimensional (ℕ → unitInterval) := fun hw ↦
    PolishSpaces.not_weaklyInfiniteDimensionalSpace_hilbertCube
      (weak_iff_weaklyInfiniteDimensionalSpace.mp hw)
  rw [weak_iff_binary_screens] at hn
  push Not at hn
  obtain ⟨_, hu, hbad⟩ := hn
  obtain ⟨S, hs, hS, ht⟩ := thin hu hbad
  exact ⟨↥S, inferInstance, isCompact_iff_compactSpace.mp hs.isCompact, inferInstance, hS, ht⟩

private theorem propertyC_of_dim [SecondCountableTopology X] {n : ℕ} (h : CoveringDimLe n X) :
    IsCSpace X := by
  have : FiniteDimensionalSpace X := ⟨n, coveringDimLe_shrink_of_coveringDimLe h⟩
  have : CountableDimensionalSpace X :=
    PolishSpaces.finiteDimensional_secondCountable_regular_countableDimensional
  exact opit_C_iff.mpr propertyC_of_countableDimensional

private theorem weak_of_C (h : IsCSpace X) : IsWeaklyInfiniteDimensional X :=
  weak_iff_binary_screens.mpr fun _ hu ↦ screens_of_propertyC (opit_C_iff.mp h) hu

private theorem square_strong [CompactSpace X] (h : ¬ IsWeaklyInfiniteDimensional X) :
    ¬ IsWeaklyInfiniteDimensional (X × X) := by
  let f (x : X) := (x, x)
  have hc : Continuous f := continuous_id.prodMk continuous_id
  have he : IsClosedEmbedding f := hc.isClosedEmbedding fun _ _ h ↦ congrArg Prod.fst h
  exact fun hw ↦ h ((weak_iff_of_homeomorph he.isEmbedding.toHomeomorph).mpr
    (weak_of_isClosed hw he.isClosed_range))

/-- Suppose a strongly infinite-dimensional compactum with no positive-dimensional weakly
infinite-dimensional subspace has a one-dimensional subspace in its fourth power. Then
some compactum with no one-dimensional subspaces has one in its square. -/
private theorem square_example [CompactSpace X] (hX : ¬ IsWeaklyInfiniteDimensional X)
    (hS : ∀ S : Set X, IsWeaklyInfiniteDimensional S → CoveringDimLe 0 S)
    (hF : ∃ F : Set ((X × X) × (X × X)), CoveringDimLe 1 F ∧ ¬ CoveringDimLe 0 F) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), CompactSpace Y ∧ MetrizableSpace Y ∧
      (∀ n, ¬ CoveringDimLe n Y) ∧
      (∀ S : Set Y, ¬ (CoveringDimLe 1 S ∧ ¬ CoveringDimLe 0 S)) ∧
      ∃ T : Set (Y × Y), CoveringDimLe 1 T ∧ ¬ CoveringDimLe 0 T := by
  by_cases h : ∃ T : Set (X × X), CoveringDimLe 1 T ∧ ¬ CoveringDimLe 0 T
  · exact ⟨X, inferInstance, inferInstance, inferInstance, fun _ d ↦ hX (weak_of_coveringDimLe d),
      fun S d ↦ d.2 (hS S (weak_of_C (propertyC_of_dim d.1))), h⟩
  · exact ⟨X × X, inferInstance, inferInstance, inferInstance,
      fun _ d ↦ square_strong hX (weak_of_coveringDimLe d), fun S d ↦ h ⟨S, d⟩, hF⟩

/-- The arbitrary-subspace questions follow from one witness in a fourth power. -/
private theorem arbitrary_subspaces [CompactSpace X] (hX : ¬ IsWeaklyInfiniteDimensional X)
    (hS : ∀ S : Set X, IsWeaklyInfiniteDimensional S → CoveringDimLe 0 S)
    (hF : ∃ F : Set ((X × X) × (X × X)), CoveringDimLe 1 F ∧ ¬ CoveringDimLe 0 F) :
    ¬ FedorchukStronglyHereditarilyNonOneDimSquare ∧
      PolInfiniteDimSeparableMetricNoOneDimSquareHasOneDim ∧
      ¬ FedorchukStronglyHereditarilyNonCSquare := by
  obtain ⟨Y, t, hc, hm, hd, hs, T, ht, hn⟩ := square_example hX hS hF
  refine ⟨fun h ↦ ?_, ⟨Y, t, inferInstance, hm, hd, hs, T, ht, hn⟩, fun h ↦ ?_⟩
  · have h' := h Y hc hm ⟨hd 1, fun S ↦ or_iff_not_imp_left.mpr fun h₀ h₁ ↦
      hs S ⟨h₁, h₀⟩⟩
    exact (h' T).resolve_left hn ht
  · have h' := h X inferInstance inferInstance ⟨fun h ↦ hX (weak_of_C h),
      fun S ↦ or_iff_not_imp_left.mpr fun h₀ h₁ ↦ h₀ (hS S (weak_of_C h₁))⟩
    obtain ⟨F, h₁, h₀⟩ := hF
    exact ((h (X × X) inferInstance inferInstance h').2 F).resolve_left h₀ (propertyC_of_dim h₁)

/-- A closed one-dimensional witness in a fourth power also refutes the product statements
that test only closed subspaces. -/
private theorem closed_subspaces [CompactSpace X] (hX : ¬ IsWeaklyInfiniteDimensional X)
    (hS : ∀ S : Set X, IsClosed S → IsWeaklyInfiniteDimensional S → CoveringDimLe 0 S)
    {F : Set ((X × X) × (X × X))} (hf : IsClosed F)
    (h₁ : CoveringDimLe 1 F) (h₀ : ¬ CoveringDimLe 0 F) :
    ¬ FedorchukHereditarilyNonOneDimProduct ∧ ¬ FedorchukHereditarilyNonWidProduct ∧
      ¬ FedorchukHereditarilyNonCProduct := by
  refine ⟨fun h ↦ ?_, fun h ↦ ?_, fun h ↦ ?_⟩
  · have hp : ¬ CoveringDimLe 1 X ∧
        ∀ S : Set X, IsClosed S → CoveringDimLe 0 S ∨ ¬ CoveringDimLe 1 S :=
      ⟨fun d ↦ hX (weak_of_coveringDimLe d), fun S hs ↦ or_iff_not_imp_left.mpr
        fun hn hd ↦ hn (hS S hs (weak_of_C (propertyC_of_dim hd)))⟩
    have h' := h X X inferInstance inferInstance inferInstance inferInstance hp hp
    have hn : ¬ CoveringDimLe 1 (X × X) :=
      fun d ↦ square_strong hX (weak_of_coveringDimLe d)
    exact (h _ _ inferInstance inferInstance inferInstance inferInstance
      ⟨hn, h'⟩ ⟨hn, h'⟩ F hf).resolve_left h₀ h₁
  · have hp : ¬ IsWeaklyInfiniteDimensional X ∧ ∀ S : Set X, IsClosed S →
        CoveringDimLe 0 S ∨ ¬ IsWeaklyInfiniteDimensional S :=
      ⟨hX, fun S hs ↦ or_iff_not_imp_left.mpr fun hn hw ↦ hn (hS S hs hw)⟩
    have h' := h X X inferInstance inferInstance inferInstance inferInstance hp hp
    have hh := h _ _ inferInstance inferInstance inferInstance inferInstance h' h'
    exact (hh.2 F hf).resolve_left h₀ (weak_of_C (propertyC_of_dim h₁))
  · have hp : ¬ IsCSpace X ∧ ∀ S : Set X, IsClosed S → CoveringDimLe 0 S ∨ ¬ IsCSpace S :=
      ⟨fun hc ↦ hX (weak_of_C hc), fun S hs ↦ or_iff_not_imp_left.mpr
        fun hn hc ↦ hn (hS S hs (weak_of_C hc))⟩
    have h' := h X X inferInstance inferInstance inferInstance inferInstance hp hp
    have hh := h _ _ inferInstance inferInstance inferInstance inferInstance h' h'
    exact (hh.2 F hf).resolve_left h₀ (propertyC_of_dim h₁)

/-! ### Zero-dimensional transversals in a product

Given two continuous functions, a transversal must meet every product of a point
and two continua on which the respective functions take both values zero and one.
The first coordinate can be fixed to obtain a transversal in the square.
At each stage we replace a closed box with finitely many pairwise disjoint smaller
boxes. A continuum crossing a band attains a prescribed level inside it. At such
a point we can select a small ball from a fixed finite cover. A bump function on
the intersection of the band and the ball supplies the next crossing test. -/

section Transversal

variable {M : Type} [MetricSpace M]

private abbrev Box (M : Type) := M × M × M

private def Cross (A : Set M) (f : C(M, ℝ)) : Prop :=
  IsPreconnected A ∧ (∃ x ∈ A, f x = 0) ∧ (∃ x ∈ A, f x = 1)

private theorem bands (I : Type) [Finite I] :
    ∃ t : I → ℝ, ∃ U : I → Set ℝ, (∀ i, t i ∈ U i ∧ IsOpen (U i) ∧ U i ⊆ Ioo 0 1) ∧
      Pairwise fun i j ↦ Disjoint (U i) (U j) := by
  obtain ⟨e⟩ := nonempty_encodable I
  let a (i : I) : ℝ := 1 / ((Encodable.encode i : ℝ) + 1)
  let b (i : I) : ℝ := 1 / ((Encodable.encode i : ℝ) + 2)
  have h (i : I) : b i < a i :=
    one_div_lt_one_div_of_lt (by positivity) (by linarith)
  choose t ht using fun i ↦ exists_between (h i)
  have hd (i j : I) (h : Encodable.encode i < Encodable.encode j) :
      Disjoint (Ioo (b i) (a i)) (Ioo (b j) (a j)) := by
    have hh : (Encodable.encode i : ℝ) + 1 ≤ Encodable.encode j := by exact_mod_cast h
    have : a j ≤ b i := one_div_le_one_div_of_le (by positivity) (by linarith)
    exact disjoint_left.mpr fun _ hi hj ↦ (this.not_gt (hi.1.trans hj.2))
  refine ⟨t, fun i ↦ Ioo (b i) (a i), fun i ↦ ⟨ht i, isOpen_Ioo,
    Ioo_subset_Ioo (by unfold b; positivity) ?_⟩, fun i j hij ↦ ?_⟩
  · exact (div_le_self (by norm_num) (by simp))
  · exact (lt_or_gt_of_ne (Encodable.encode_injective.ne hij)).elim (hd i j)
      (fun h ↦ (hd j i h).symm)

private structure Tile (M : Type) [MetricSpace M] where
  A : Set M
  B : Set M
  C' : Set M
  closedA : IsClosed A
  closedB : IsClosed B
  closedC : IsClosed C'
  f : C(M, ℝ)
  g : C(M, ℝ)
  sf : ∀ y, f y ≠ 0 → y ∈ B
  sg : ∀ z, g z ≠ 0 → z ∈ C'

private def Tile.body (R : Tile M) := R.A ×ˢ R.B ×ˢ R.C'

private def Tile.accepts (R : Tile M) (x : M) (D E : Set M) :=
  x ∈ R.A ∧ Cross D R.f ∧ Cross E R.g

private theorem Tile.closed (R : Tile M) : IsClosed R.body :=
  R.closedA.prod (R.closedB.prod R.closedC)

private theorem Tile.meets (R : Tile M) {x : M} {D E : Set M} (h : R.accepts x D E) :
    (R.body ∩ ({x} ×ˢ D ×ˢ E)).Nonempty := by
  obtain ⟨hx, ⟨-, -, y, hy, hfy⟩, -, -, z, hz, hgz⟩ := h
  exact ⟨(x, y, z), ⟨hx, R.sf y (hfy ▸ one_ne_zero), R.sg z (hgz ▸ one_ne_zero)⟩, rfl, hy, hz⟩

private theorem refine_axis (f : C(M, ℝ)) {B : Set M} (sf : ∀ y, f y ≠ 0 → y ∈ B)
    (I : Type) [Finite I] {T : Type} (K : T → Set M) (hk : ∀ i, IsClosed (K i))
    (L : T → Set M) (hl : ∀ i, IsClosed (L i))
    (hlk : ∀ i, L i ⊆ interior (K i)) (hcov : ∀ y, ∃ i, y ∈ L i) :
    ∃ U : I → Set ℝ, ∃ J : I → T → Set M, ∃ g : I → T → C(M, ℝ),
      (Pairwise fun i j ↦ Disjoint (U i) (U j)) ∧
      (∀ i a, IsClosed (J i a) ∧ J i a ⊆ B ∧ J i a ⊆ K a ∧ J i a ⊆ f ⁻¹' U i ∧
        ∀ y, g i a y ≠ 0 → y ∈ J i a) ∧
      ∀ D : Set M, Cross D f → ∀ i, ∃ a, Cross D (g i a) := by
  obtain ⟨t, O, ht, ho⟩ := bands I
  obtain ⟨P, hp, hp', hP⟩ : ∃ P : I → Set ℝ, (∀ i, IsOpen (P i)) ∧
      (∀ i, t i ∈ P i) ∧ ∀ i, closure (P i) ⊆ O i := by
    choose P h h' h'' using fun i ↦ normal_exists_closure_subset isClosed_singleton
      (ht i).2.1 (singleton_subset_iff.mpr (ht i).1)
    exact ⟨P, h, fun i ↦ h' i (mem_singleton _), h''⟩
  let J (i : I) (a : T) := K a ∩ (f ⁻¹' closure (P i))
  have hc (i a) : IsClosed (J i a) := (hk a).inter (isClosed_closure.preimage f.continuous)
  have hsub (i a) : J i a ⊆ f ⁻¹' O i :=
    fun _ h ↦ hP i h.2
  have hfb (i a) : J i a ⊆ B :=
    fun y h ↦ sf y ((ht i).2.2 (hsub i a h)).1.ne'
  let R (i : I) (a : T) := interior (K a) ∩ (f ⁻¹' P i)
  have hor (i a) : IsOpen (R i a) := isOpen_interior.inter ((hp i).preimage f.continuous)
  have hr (i a) : R i a ⊆ J i a := inter_subset_inter interior_subset (preimage_mono subset_closure)
  choose g h0 h1 _ using fun i a ↦
    exists_continuous_zero_one_of_isClosed (hor i a).isClosed_compl
      ((hl a).inter ((isClosed_singleton (x := t i)).preimage f.continuous))
      (disjoint_compl_left_iff_subset.mpr (by
        intro x hx
        exact ⟨hlk a hx.1, show f x ∈ P i by rw [show f x = t i from hx.2]; exact hp' i⟩))
  refine ⟨O, J, g, ho, fun i a ↦ ⟨hc i a, hfb i a, inter_subset_left, hsub i a,
    fun y hy ↦ hr i a (by_contra fun hn ↦ hy (h0 i a hn))⟩, fun D hD i ↦ ?_⟩
  obtain ⟨hd, ⟨u, hu, hu'⟩, ⟨v, hv, hv'⟩⟩ := hD
  obtain ⟨y, hy, he⟩ := hd.intermediate_value hu hv f.continuous.continuousOn
    (show t i ∈ Icc (f u) (f v) by
      rw [hu', hv']
      exact Ioo_subset_Icc_self ((ht i).2.2 (ht i).1))
  obtain ⟨a, ha⟩ := hcov y
  refine ⟨a, hd, ⟨u, hu, h0 i a fun h ↦ ?_⟩, y, hy, h1 i a ⟨ha, he⟩⟩
  exact ((ht i).2.2 (hsub i a (hr i a h))).1.ne' hu'

open Metric

private def Tile.small (R : Tile M) (ε : ℝ) : Prop :=
  ∀ x ∈ R.body, ∀ y ∈ R.body, dist x y ≤ ε

/-- Finite prediction. The first coordinate chooses a block. Within each block the column
is the complete tuple of row colors, and the row is the selected column's color. -/
private theorem split [CompactSpace M] (R : Tile M) {ε : ℝ} (hε : 0 < ε) :
    ∃ (I : Type) (_ : Finite I) (T : I → Tile M),
      (∀ i, (T i).body ⊆ R.body ∧ (T i).small ε) ∧
      (Pairwise fun i j ↦ Disjoint (T i).body (T j).body) ∧
      ∀ x D E, R.accepts x D E → ∃ i, (T i).accepts x D E := by
  obtain ⟨A, -, ha, hcov⟩ := finite_cover_balls_of_compact (X := M) isCompact_univ
    (show 0 < ε / 4 by positivity)
  have : Finite A := ha.to_subtype
  let K (a : A) := closedBall a.val (ε / 2)
  let L (a : A) := closedBall a.val (ε / 4)
  have hl (a : A) : L a ⊆ interior (K a) :=
    (closedBall_subset_ball (by linarith)).trans ball_subset_interior_closedBall
  have hc (x : M) : ∃ a, x ∈ L a := by
    obtain ⟨a, h, hx⟩ := mem_iUnion₂.mp (hcov (mem_univ x))
    exact ⟨⟨a, h⟩, ball_subset_closedBall hx⟩
  have hd (a : A) (x y : M) (hx : x ∈ K a) (hy : y ∈ K a) : dist x y ≤ ε := by
    linarith [dist_triangle_right x y a.val, mem_closedBall.mp hx, mem_closedBall.mp hy]
  obtain ⟨U, J, f, hu, hj, hD⟩ := refine_axis R.f R.sf (A × A) K (fun _ ↦ isClosed_closedBall)
    L (fun _ ↦ isClosed_closedBall) hl hc
  obtain ⟨V, P, g, hv, hp, hE⟩ := refine_axis R.g R.sg (A → A) K (fun _ ↦ isClosed_closedBall)
    L (fun _ ↦ isClosed_closedBall) hl hc
  let I := (A × A) × (A → A)
  let T (i : I) : Tile M :=
    ⟨R.A ∩ K i.1.1, J i.1 (i.2 i.1.2), P i.2 i.1.2, R.closedA.inter isClosed_closedBall,
      (hj _ _).1, (hp _ _).1, f i.1 (i.2 i.1.2), g i.2 i.1.2,
      (hj _ _).2.2.2.2, (hp _ _).2.2.2.2⟩
  refine ⟨I, inferInstance, T, fun i ↦ ⟨?_, ?_⟩, fun i j hij ↦ ?_, fun x D E h ↦ ?_⟩
  · exact fun _ h ↦ ⟨h.1.1, (hj _ _).2.1 h.2.1, (hp _ _).2.1 h.2.2⟩
  · intro x hx y hy
    rw [Prod.dist_eq, Prod.dist_eq]
    exact max_le (hd _ _ _ hx.1.2 hy.1.2) (max_le
      (hd _ _ _ ((hj _ _).2.2.1 hx.2.1) ((hj _ _).2.2.1 hy.2.1))
      (hd _ _ _ ((hp _ _).2.2.1 hx.2.2) ((hp _ _).2.2.1 hy.2.2)))
  · refine disjoint_left.mpr fun p hi hj' ↦ hij (Prod.ext ?_ ?_)
    · exact by_contra fun hn ↦ disjoint_left.mp (hu hn)
        ((hj _ _).2.2.2.1 hi.2.1) ((hj _ _).2.2.2.1 hj'.2.1)
    · exact by_contra fun hn ↦ disjoint_left.mp (hv hn)
        ((hp _ _).2.2.2.1 hi.2.2) ((hp _ _).2.2.2.1 hj'.2.2)
  · obtain ⟨a, ha⟩ := hc x
    choose v hv' using fun b ↦ hD D h.2.1 (a, b)
    obtain ⟨b, hb⟩ := hE E h.2.2 v
    exact ⟨((a, b), v), ⟨h.1, interior_subset (hl a ha)⟩, hv' b, hb⟩

private def Stage (R : Tile M) (F : Set (Box M)) : Prop :=
  ∃ (I : Type) (_ : Finite I) (T : I → Tile M), F = ⋃ i, (T i).body ∧
    (Pairwise fun i j ↦ Disjoint (T i).body (T j).body) ∧
    ∀ x D E, R.accepts x D E → ∃ i, (T i).accepts x D E

private theorem Stage.closed {R : Tile M} {F : Set (Box M)} (h : Stage R F) : IsClosed F := by
  obtain ⟨I, _, T, rfl, -⟩ := h
  exact isClosed_iUnion_of_finite fun i ↦ (T i).closed

private theorem Stage.meets {R : Tile M} {F : Set (Box M)} (h : Stage R F)
    {x : M} {D E : Set M} (ha : R.accepts x D E) :
    (F ∩ ({x} ×ˢ D ×ˢ E)).Nonempty := by
  obtain ⟨I, _, T, rfl, -, ht⟩ := h
  obtain ⟨i, hi⟩ := ht x D E ha
  exact ((T i).meets hi).mono (inter_subset_inter_left _ (subset_iUnion _ i))

private theorem Stage.next [CompactSpace M] {R : Tile M} {F : Set (Box M)} (h : Stage R F)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ G ⊆ F, Stage R G ∧ ∀ S ⊆ G, IsPreconnected S →
      ∀ x ∈ S, ∀ y ∈ S, dist x y ≤ ε := by
  classical
  obtain ⟨I, _, T, rfl, hd, ht⟩ := h
  choose J hJ P hp hdis hhit using fun i ↦ split (T i) hε
  let Q (a : Σ i, J i) := P a.1 a.2
  have hq (a : Σ i, J i) : (Q a).body ⊆ (T a.1).body := (hp _ _).1
  have hq' : Pairwise fun a b ↦ Disjoint (Q a).body (Q b).body := by
    rintro ⟨i, u⟩ ⟨j, v⟩ h
    by_cases he : i = j
    · subst j
      exact hdis i fun e ↦ h (by change u = v at e; rw [e])
    · exact (hd he).mono (hq _) (hq _)
  refine ⟨⋃ a, (Q a).body,
    iUnion_subset fun a ↦ (hq a).trans (subset_iUnion (fun i ↦ (T i).body) a.1),
    ⟨_, inferInstance, Q, rfl, hq', ?_⟩, fun S hS hs x hx y hy ↦ ?_⟩
  · intro x D E ha
    obtain ⟨i, hi⟩ := ht x D E ha
    obtain ⟨j, hj⟩ := hhit i x D E hi
    exact ⟨⟨i, j⟩, hj⟩
  · obtain ⟨a, ha⟩ := mem_iUnion.mp (hS hx)
    let B := ⋃ b : {b // a ≠ b}, (Q b.val).body
    have hB : IsClosed B := isClosed_iUnion_of_finite fun b ↦ (Q b.val).closed
    have hcov : S ⊆ (Q a).body ∪ B := by
      intro u hu
      obtain ⟨b, hb⟩ := mem_iUnion.mp (hS hu)
      by_cases he : a = b
      · exact Or.inl (he.symm ▸ hb)
      · exact Or.inr (mem_iUnion.mpr ⟨⟨b, he⟩, hb⟩)
    have hd' : Disjoint (Q a).body B := disjoint_iUnion_right.mpr fun b ↦ hq' b.property
    have hh := (isPreconnected_iff_subset_of_disjoint_closed.mp hs _ _
      (Q a).closed hB hcov (by rw [hd'.inter_eq, inter_empty])).resolve_right
      (fun hn ↦ disjoint_left.mp hd' ha (hn hx))
    exact (hp a.1 a.2).2 x ha y (hh hy)

private theorem transversal [CompactSpace M] (f g : C(M, ℝ)) :
    ∃ T : Set (Box M), IsClosed T ∧ IsTotallyDisconnected T ∧
      ∀ x : M, ∀ D E : Set M, IsClosed D → IsClosed E → Cross D f → Cross E g →
        ∃ y ∈ D, ∃ z ∈ E, (x, y, z) ∈ T := by
  let R : Tile M := ⟨univ, univ, univ, isClosed_univ, isClosed_univ, isClosed_univ, f, g,
    fun _ _ ↦ mem_univ _, fun _ _ ↦ mem_univ _⟩
  let A := {F : Set (Box M) // Stage R F}
  have init : Stage R R.body :=
    ⟨Unit, inferInstance, fun _ ↦ R, (iUnion_const _).symm,
      fun _ _ h ↦ (h (Subsingleton.elim _ _)).elim,
      fun _ _ _ h ↦ ⟨(), h⟩⟩
  have step (n : ℕ) (F : A) : ∃ G : A, G.val ⊆ F.val ∧
      ∀ S ⊆ G.val, IsPreconnected S → ∀ x ∈ S, ∀ y ∈ S, dist x y ≤ 1 / (n + 1 : ℝ) := by
    obtain ⟨G, hs, hG, h⟩ := F.property.next (show 0 < 1 / (n + 1 : ℝ) by positivity)
    exact ⟨⟨G, hG⟩, hs, h⟩
  choose p hp hd using step
  let a : ℕ → A := Nat.rec ⟨R.body, init⟩ p
  let B (n : ℕ) := (a n).val
  refine ⟨⋂ n, B n, isClosed_iInter fun n ↦ (a n).property.closed,
    fun S hS hs x hx y hy ↦ ?_, fun x D E hc he hD hE ↦ ?_⟩
  · by_contra hn
    obtain ⟨n, h⟩ := exists_nat_one_div_lt (dist_pos.mpr hn)
    exact h.not_ge (hd n (a n) S (hS.trans (iInter_subset B (n + 1))) hs x hx y hy)
  · let F := {x} ×ˢ D ×ˢ E
    have hf : IsClosed F := isClosed_singleton.prod (hc.prod he)
    have hcl (n) : IsClosed (B n ∩ F) := (a n).property.closed.inter hf
    obtain ⟨⟨u, y, z⟩, h⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
      (fun n ↦ B n ∩ F) (fun n ↦ inter_subset_inter_left _ (hp n (a n)))
      (fun n ↦ (a n).property.meets ⟨mem_univ x, hD, hE⟩) (hcl 0).isCompact hcl
    have hu : u = x := (mem_iInter.mp h 0).2.1
    subst u
    exact ⟨y, (mem_iInter.mp h 0).2.2.1, z, (mem_iInter.mp h 0).2.2.2,
      mem_iInter.mpr fun n ↦ (mem_iInter.mp h n).1⟩

end Transversal


/-! ### Disjoint compact transversals

An existing finite union of zero-dimensional compacta misses some point in every
product of two nondegenerate continua. Around that point choose a product box
disjoint from the union. Boundary bumping produces crossing tests in this box
which work throughout a neighbourhood of the pair of continua in the hyperspace.
For continua above a fixed size, compactness gives a finite subcover. -/

section Tags

open Metric Filter

variable {M : Type} [MetricSpace M] [CompactSpace M]

private abbrev Cont (M : Type) [MetricSpace M] :=
  {K : NonemptyCompacts M // IsConnected (K : Set M)}

private instance : CompactSpace (Cont M) :=
  isCompact_iff_compactSpace.mp Solutions.TbeOp0932.isClosed_connected_compacts.isCompact

private def Big (r : ℝ) (M : Type) [MetricSpace M] :=
  {K : Cont M | ∀ x, ¬ (K.val : Set M) ⊆ ball x r}

private instance (r : ℝ) : CompactSpace ↥(Big r M) := by
  apply isCompact_iff_compactSpace.mp
  apply IsClosed.isCompact
  have he : Big r M = ⋂ x : M, {K : Cont M | (K.val : Set M) ⊆ ball x r}ᶜ := by
    ext K
    rw [mem_iInter]
    rfl
  rw [he]
  exact isClosed_iInter fun x ↦ ((NonemptyCompacts.isOpen_subsets_of_isOpen
    (show IsOpen (ball x r) from isOpen_ball)).preimage continuous_subtypeVal).isClosed_compl

private theorem zero_join {I : Type} [Countable I] (T : I → Set M)
    (hc : ∀ i, IsClosed (T i)) (hd : ∀ i, IsTotallyDisconnected (T i)) :
    IsTotallyDisconnected (⋃ i, T i) := by
  let S := ⋃ i, T i
  have : ZeroDimensionalSpace S := by
    refine zeroDimensionalSpace_of_iUnion_closed_countable
      (fun i ↦ (Subtype.val : S → M) ⁻¹' T i)
      (fun i ↦ (hc i).preimage continuous_subtypeVal) ?_ fun i ↦ ?_
    · rw [← preimage_iUnion]
      exact eq_univ_of_forall fun x ↦ x.property
    · have : CompactSpace ↥(T i) := isCompact_iff_compactSpace.mp (hc i).isCompact
      have : TotallyDisconnectedSpace ↥(T i) := totallyDisconnectedSpace_subtype_iff.mpr (hd i)
      let f (x : ↥((Subtype.val : S → M) ⁻¹' T i)) : T i := ⟨x.val.val, x.property⟩
      exact TopologyByExample.zeroDimensionalSpace_of_isInducing (f := f)
        (IsInducing.subtypeVal.of_comp_iff.mp (show IsInducing
          (fun x : ↥((Subtype.val : S → M) ⁻¹' T i) ↦ x.val.val) from
          IsInducing.subtypeVal.comp IsInducing.subtypeVal))
  exact totallyDisconnectedSpace_subtype_iff.mp inferInstance

omit [CompactSpace M] in
private theorem crossing_near {A : Set M} {p : Cont M} {x : M} (hx : x ∈ p.val)
    (ha : A ∈ 𝓝 x) (h : ¬ (p.val : Set M) ⊆ A) :
    ∃ f : C(M, ℝ), ∃ V : Set (Cont M), IsOpen V ∧ p ∈ V ∧
      ∀ q ∈ V, ∃ D ⊆ (q.val : Set M) ∩ A, IsClosed D ∧ Cross D f := by
  obtain ⟨W, hwo, hw, hsub⟩ := normal_exists_closure_subset
    isClosed_singleton isOpen_interior (singleton_subset_iff.mpr (mem_interior_iff_mem_nhds.mpr ha))
  obtain ⟨g, hg, hg', -⟩ := exists_continuous_zero_one_of_isClosed isClosed_singleton
    hwo.isClosed_compl (disjoint_compl_right_iff_subset.mpr hw)
  let f : C(M, ℝ) := ⟨fun y ↦ 3 * g y - 1, by fun_prop⟩
  have ha' : closure W ⊆ A := hsub.trans interior_subset
  have hf (y : M) (hy : y ∉ W) : 1 < f y := by
    change 1 < 3 * g y - 1
    norm_num [hg' hy]
  let U := {y | f y < 0}
  let Z := {y | 1 < f y}
  have hu : IsOpen U := isOpen_lt f.continuous continuous_const
  have hz : IsOpen Z := isOpen_lt continuous_const f.continuous
  obtain ⟨y, hy, hy'⟩ := not_subset.mp h
  refine ⟨f, {q | ((q.val : Set M) ∩ U).Nonempty ∧ ((q.val : Set M) ∩ Z).Nonempty},
    ((NonemptyCompacts.isOpen_inter_nonempty_of_isOpen hu).preimage continuous_subtypeVal).inter
      ((NonemptyCompacts.isOpen_inter_nonempty_of_isOpen hz).preimage continuous_subtypeVal),
    ⟨⟨x, hx, ?_⟩, y, hy, hf y fun h ↦ hy' (ha' (subset_closure h))⟩, ?_⟩
  · change 3 * g x - 1 < 0
    norm_num [hg (mem_singleton x)]
  · rintro q ⟨⟨z, hqz, h₁⟩, w, hqw, h₂⟩
    change f z < 0 at h₁
    change 1 < f w at h₂
    let O := {u | f u < 1}
    obtain ⟨D, hD, hc, hd, hzD, a, haD, hfa⟩ := ContinuumTools.bump q.val.isCompact q.property
      (show IsOpen O from isOpen_lt f.continuous continuous_const) (fun h ↦ h₂.not_gt (h hqw))
      hqz (h₁.trans zero_lt_one)
    have hO : O ⊆ W := fun u hu ↦ by_contra fun h ↦ (hf _ h).not_gt hu
    have he (t : ℝ) (ht : t ∈ Icc (0 : ℝ) 1) : ∃ y ∈ D, f y = t :=
      hd.isPreconnected.intermediate_value hzD haD f.continuous.continuousOn
        ⟨h₁.le.trans ht.1, ht.2.trans (le_of_not_gt hfa)⟩
    exact ⟨D, fun u hu ↦ ⟨(hD hu).2, ha' (closure_mono hO (hD hu).1)⟩,
      hc.isClosed, hd.isPreconnected, he 0 (left_mem_Icc.mpr zero_le_one),
      he 1 (right_mem_Icc.mpr zero_le_one)⟩

private abbrev prodSet {r : ℝ} (p : ↥(Big r M) × ↥(Big r M)) : Set (M × M) :=
  (p.1.val.val : Set M) ×ˢ (p.2.val.val : Set M)

private theorem local_tag {r : ℝ} (hr : 0 < r) {Z : Set (M × M)}
    (hz : IsClosed Z) (ht : IsTotallyDisconnected Z) (p : ↥(Big r M) × ↥(Big r M)) :
    ∃ V : Set (↥(Big r M) × ↥(Big r M)), ∃ F : Set (M × M), IsOpen V ∧ p ∈ V ∧
      IsClosed F ∧ IsTotallyDisconnected F ∧ Disjoint F Z ∧
      ∀ q ∈ V, (prodSet q ∩ F).Nonempty := by
  have h : ¬ prodSet p ⊆ Z := by
    intro h
    have hh := ht _ h (p.1.val.property.isPreconnected.prod p.2.val.property.isPreconnected)
    obtain ⟨x, hx⟩ := p.1.val.val.nonempty
    obtain ⟨y, hy⟩ := p.2.val.val.nonempty
    refine p.1.property x fun u hu ↦ ?_
    have he : u = x := congrArg Prod.fst (hh (x := (u, y)) (y := (x, y)) ⟨hu, hy⟩ ⟨hx, hy⟩)
    exact he.symm ▸ mem_ball_self hr
  obtain ⟨⟨x,y⟩, ⟨hx, hy⟩, hxy⟩ := not_subset.mp h
  obtain ⟨A, ha, B, hb, hsub⟩ := mem_nhds_prod_iff.mp (hz.isOpen_compl.mem_nhds hxy)
  obtain ⟨C, hc, hc', hCA⟩ := exists_mem_nhds_isClosed_subset (inter_mem ha (ball_mem_nhds x hr))
  obtain ⟨D, hd, hd', hDB⟩ := exists_mem_nhds_isClosed_subset (inter_mem hb (ball_mem_nhds y hr))
  obtain ⟨f, U, hu, hpu, h₁⟩ := crossing_near (p := p.1.val) hx hc
    (fun h ↦ p.1.property x (h.trans (hCA.trans inter_subset_right)))
  obtain ⟨g, V, hv, hpv, h₂⟩ := crossing_near (p := p.2.val) hy hd
    (fun h ↦ p.2.property y (h.trans (hDB.trans inter_subset_right)))
  obtain ⟨T, ht', htd, hT⟩ := transversal f g
  let i (q : M × M) := (x, q)
  have hi : IsEmbedding i := (continuous_const.prodMk continuous_id).isClosedEmbedding
    (fun _ _ he ↦ congrArg Prod.snd he) |>.isEmbedding
  let F := i ⁻¹' T ∩ (C ×ˢ D)
  refine ⟨(Subtype.val ⁻¹' U) ×ˢ (Subtype.val ⁻¹' V), F,
    (hu.preimage continuous_subtypeVal).prod (hv.preimage continuous_subtypeVal),
    ⟨hpu, hpv⟩, (ht'.preimage hi.continuous).inter (hc'.prod hd'),
    hi.isTotallyDisconnected (fun s hs ↦ htd s (hs.trans (image_subset_iff.mpr inter_subset_left))),
    ?_, fun q hq ↦ ?_⟩
  · exact disjoint_left.mpr fun _ h ↦
      hsub ⟨(hCA h.2.1).1, (hDB h.2.2).1⟩
  · obtain ⟨E, he, he', he''⟩ := h₁ _ hq.1
    obtain ⟨G, hg, hg', hg''⟩ := h₂ _ hq.2
    obtain ⟨a, ha, b, hb, hm⟩ := hT x E G he' hg' he'' hg''
    exact ⟨(a,b), ⟨(he ha).1, (hg hb).1⟩, hm, (he ha).2, (hg hb).2⟩

private theorem tags {r : ℝ} (hr : 0 < r) (n : ℕ) :
    ∃ T : Fin n → Set (M × M),
      (∀ i, IsClosed (T i) ∧ IsTotallyDisconnected (T i) ∧
        ∀ p : ↥(Big r M) × ↥(Big r M), (prodSet p ∩ T i).Nonempty) ∧
      Pairwise fun i j ↦ Disjoint (T i) (T j) := by
  induction n with
  | zero => exact ⟨Fin.elim0, fun i ↦ i.elim0, fun i ↦ i.elim0⟩
  | succ n ih =>
    obtain ⟨T, ht, hd⟩ := ih
    let Z := ⋃ i, T i
    have hz : IsClosed Z := isClosed_iUnion_of_finite fun i ↦ (ht i).1
    have hz' : IsTotallyDisconnected Z := zero_join T (fun i ↦ (ht i).1) (fun i ↦ (ht i).2.1)
    choose V F hv hmem hc htd hdis hhit using local_tag hr hz hz'
    obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover V hv
      (fun x _ ↦ mem_iUnion.mpr ⟨x, hmem x⟩)
    let K := ⋃ i : s, F i.val
    have hk : Disjoint K Z := disjoint_iUnion_left.mpr fun i ↦ hdis i.val
    refine ⟨Fin.cons K T, ?_, ?_⟩
    · refine Fin.cases ?_ (fun i ↦ by simpa using ht i)
      rw [Fin.cons_zero]
      refine ⟨isClosed_iUnion_of_finite fun i ↦ hc _,
        zero_join (fun i : s ↦ F i.val) (fun _ ↦ hc _) (fun _ ↦ htd _), fun p ↦ ?_⟩
      obtain ⟨i, hi, h⟩ := mem_iUnion₂.mp (hs (mem_univ p))
      obtain ⟨u, hu, hu'⟩ := hhit i p h
      exact ⟨u, hu, mem_iUnion.mpr ⟨⟨i,hi⟩, hu'⟩⟩
    · intro i j
      induction i using Fin.cases <;> induction j using Fin.cases
      · exact fun h ↦ (h rfl).elim
      · exact fun _ ↦ hk.mono_right (subset_iUnion T _)
      · exact fun _ ↦ (hk.mono_right (subset_iUnion T _)).symm
      · exact fun h ↦ hd fun e ↦ h (congrArg Fin.succ e)

end Tags

section Crosses

open Metric Filter

variable {M : Type} [MetricSpace M]

private theorem cross_connected {A B S T : Set M} (ha : IsPreconnected A)
    (hb : IsPreconnected B) (hs : (A ∩ S).Nonempty) (ht : (B ∩ T).Nonempty) :
    IsConnected {p : M × M | p.1 ∈ A ∧ p.2 ∈ B ∧ (p.1 ∈ S ∨ p.2 ∈ T)} := by
  obtain ⟨a, ha', hs⟩ := hs
  obtain ⟨b, hb', ht⟩ := ht
  let R (x : M) := ({x} : Set M) ×ˢ B
  let C (y : M) := A ×ˢ ({y} : Set M)
  have hR (x : M) : IsPreconnected (R x) := isPreconnected_singleton.prod hb
  have hC (y : M) : IsPreconnected (C y) := ha.prod isPreconnected_singleton
  refine ⟨⟨(a,b), ha', hb', Or.inl hs⟩, isPreconnected_of_forall (a,b) ?_⟩
  rintro ⟨x,y⟩ ⟨hx,hy,h | h⟩
  · refine ⟨C b ∪ R x, ?_, Or.inl ⟨ha', rfl⟩, Or.inr ⟨rfl, hy⟩,
      (hC b).union' ⟨(x,b), ⟨hx, rfl⟩, rfl, hb'⟩ (hR x)⟩
    rintro ⟨u,v⟩ (⟨hu,hv⟩|⟨hu,hv⟩)
    · change v = b at hv
      subst v
      exact ⟨hu, hb', Or.inr ht⟩
    · change u = x at hu
      subst u
      exact ⟨hx, hv, Or.inl h⟩
  · refine ⟨R a ∪ C y, ?_, Or.inl ⟨rfl, hb'⟩, Or.inr ⟨hx, rfl⟩,
      (hR a).union' ⟨(a,y), ⟨rfl, hy⟩, ha', rfl⟩ (hC y)⟩
    rintro ⟨u,v⟩ (⟨hu,hv⟩|⟨hu,hv⟩)
    · change u = a at hu
      subst u
      exact ⟨ha', hv, Or.inl hs⟩
    · change v = y at hv
      subst v
      exact ⟨hu, hy, Or.inr h⟩

variable [CompactSpace M]

private theorem closed_union (F : M → Set M) (hF : IsClosed {p : M × M | p.2 ∈ F p.1})
    {K : Set M} (hk : IsClosed K) : IsClosed (⋃ p ∈ K, F p) := by
  have he : (⋃ p ∈ K, F p) = Prod.snd '' ((Prod.fst ⁻¹' K) ∩ {p : M × M | p.2 ∈ F p.1}) := by
    ext y
    rw [mem_iUnion₂]
    exact ⟨fun ⟨x, hx, h⟩ ↦ ⟨(x,y), ⟨hx, h⟩, rfl⟩,
      fun ⟨p, h, e⟩ ↦ ⟨p.1, h.1, e ▸ h.2⟩⟩
  rw [he]
  exact (((hk.preimage continuous_fst).inter hF).isCompact.image continuous_snd).isClosed

private theorem connected_union (F : M → Set M) (hF : IsClosed {p : M × M | p.2 ∈ F p.1})
    (hc : ∀ p, IsConnected (F p)) {K : Set M} (hk : IsConnected K) :
    IsConnected (⋃ p ∈ K, F p) := by
  obtain ⟨a, ha⟩ := hk.nonempty
  obtain ⟨b, hb⟩ := (hc a).nonempty
  refine ⟨⟨b, mem_iUnion₂.mpr ⟨a, ha, hb⟩⟩, isPreconnected_closed_iff.mpr ?_⟩
  rintro U V hu hv hsub ⟨x, hx, hx'⟩ ⟨y, hy, hy'⟩
  let G (U : Set M) := {p | (F p ∩ U).Nonempty}
  have hG (W : Set M) (hw : IsClosed W) : IsClosed (G W) := by
    have he : G W = Prod.fst '' ({p : M × M | p.2 ∈ F p.1} ∩ Prod.snd ⁻¹' W) := by
      ext u
      exact ⟨fun ⟨t, ht⟩ ↦ ⟨(u,t), ht, rfl⟩, fun ⟨q, h, e⟩ ↦ e ▸ ⟨q.2,h⟩⟩
    rw [he]
    exact ((hF.inter (hw.preimage continuous_snd)).isCompact.image continuous_fst).isClosed
  have sub (p) (hp : p ∈ K) : F p ⊆ U ∪ V :=
    fun _ h ↦ hsub (mem_iUnion₂.mpr ⟨p,hp,h⟩)
  have cover : K ⊆ G U ∪ G V := by
    intro p hp
    obtain ⟨t, ht⟩ := (hc p).nonempty
    exact (sub p hp ht).imp (fun h ↦ ⟨t, ht, h⟩) (fun h ↦ ⟨t, ht, h⟩)
  obtain ⟨p, hp, hpx⟩ := mem_iUnion₂.mp hx
  obtain ⟨q, hq, hqy⟩ := mem_iUnion₂.mp hy
  obtain ⟨w, hw, hw₁, hw₂⟩ := isPreconnected_closed_iff.mp hk.isPreconnected
    _ _ (hG U hu) (hG V hv) cover ⟨p, hp, x, hpx, hx'⟩ ⟨q, hq, y, hqy, hy'⟩
  obtain ⟨t, ht, ht'⟩ := isPreconnected_closed_iff.mp (hc w).isPreconnected
    _ _ hu hv (sub w hw) hw₁ hw₂
  exact ⟨t, mem_iUnion₂.mpr ⟨w, hw, ht⟩, ht'⟩

private noncomputable def comp (r : ℝ) (x : M) := connectedComponentIn (closedBall x r) x

private theorem comp_closed {r : ℝ} (hr : 0 < r) :
    IsClosed {p : M × M | p.2 ∈ comp r p.1} := by
  refine isClosed_of_closure_subset fun x hx ↦ ?_
  obtain ⟨w, hw, he⟩ := mem_closure_iff_seq_limit.mp hx
  let U : Ultrafilter ℕ := hyperfilter ℕ
  have hU : (U : Filter ℕ) ≤ atTop := Nat.hyperfilter_le_atTop
  have ht : Tendsto (fun i ↦ (w i).1) U (𝓝 x.1) :=
    (continuous_fst.continuousAt.tendsto.comp he).mono_left hU
  have hh (i) : (w i).1 ∈ comp r (w i).1 :=
    mem_connectedComponentIn (mem_closedBall_self hr.le)
  obtain ⟨K, -, hk, hm, hs⟩ := ContinuumTools.exists_limit U
    (fun i ↦ comp r (w i).1)
    (Eventually.of_forall fun _ ↦ isPreconnected_connectedComponentIn)
    (Eventually.of_forall hh) ht
  have hsub : K ⊆ closedBall x.1 r := by
    intro y hy
    rw [mem_closedBall]
    by_contra! h
    obtain ⟨s, hrs, hsy⟩ := exists_between h
    apply hsy.not_ge
    refine hs _ isClosed_closedBall ?_ hy
    filter_upwards [ht.eventually (ball_mem_nhds x.1 (sub_pos.mpr hrs))] with i hi
    intro z hz
    have h₁ := mem_closedBall.mp (connectedComponentIn_subset _ _ hz)
    have h₂ := mem_ball.mp hi
    exact mem_closedBall.mpr (by linarith [dist_triangle z (w i).1 x.1])
  exact hk.isPreconnected.subset_connectedComponentIn (hm _ _ (Eventually.of_forall hh) ht) hsub
    (hm _ _ (Eventually.of_forall hw) ((continuous_snd.continuousAt.tendsto.comp he).mono_left hU))

private theorem comp_big [PreconnectedSpace M] {r : ℝ} (hr : 0 < r)
    (hbig : ∀ x : M, ∃ y, r < dist y x) (x : M) :
    ∃ p : ↥(Big (r / 2) M), (p.val.val : Set M) = comp r x := by
  have hx : x ∈ comp r x := mem_connectedComponentIn (mem_closedBall_self hr.le)
  obtain ⟨a, ha⟩ := hbig x
  obtain ⟨C, hC, -, hc, hxC, y, hy, hy'⟩ := ContinuumTools.bump isCompact_univ
    ⟨⟨x, mem_univ _⟩, isPreconnected_univ⟩ (isOpen_ball (x := x) (ε := r))
    (fun h ↦ ha.not_gt (h (mem_univ a))) (mem_univ x) (mem_ball_self hr)
  have hyc : y ∈ comp r x := hc.isPreconnected.subset_connectedComponentIn hxC
    (hC.trans (inter_subset_left.trans closure_ball_subset_closedBall)) hy
  have hcl : IsClosed (comp r x) := ContinuumTools.isClosed_component isClosed_closedBall _
  let p : Cont M := ⟨⟨⟨_, hcl.isCompact⟩, x, hx⟩, ⟨x, hx⟩, isPreconnected_connectedComponentIn⟩
  refine ⟨⟨p, fun u h ↦ ?_⟩, rfl⟩
  apply hy'
  exact mem_ball.mpr (by
    linarith [dist_triangle_right y x u, mem_ball.mp (h hx), mem_ball.mp (h hyc)])

end Crosses

/-! ### Approximating continua

For a net of small closed balls covering the fourth power choose one compact
transversal per ball. At a point of the continuum take the component of each
coordinate in a small closed ball about it. In their product keep the points
for which at least one pair of coordinates lies in a transversal assigned to
a net ball containing the original point. This is a connected cross. The closed
graph of these crosses gives a connected compact union. Each pair of coordinates
supplies one disjoint family in a small open cover of the union. -/

section Approximation

open Metric

variable {M : Type} [MetricSpace M]

private theorem thicken {I : Type} [Finite I] {T : I → Set M}
    (ht : ∀ i, IsClosed (T i)) (hd : Pairwise fun i j ↦ Disjoint (T i) (T j)) :
    ∃ U : I → Set M, (∀ i, IsOpen (U i) ∧ T i ⊆ U i) ∧
      Pairwise fun i j ↦ Disjoint (U i) (U j) := by
  let S := ⋃ i, T i
  let V (i) := (Subtype.val : S → M) ⁻¹' T i
  have hv (i) : IsOpen (V i) := by
    have he : (V i)ᶜ = ⋃ j : {j // i ≠ j}, V j.val := by
      ext p
      constructor
      · intro hp
        obtain ⟨j, hj⟩ := mem_iUnion.mp p.property
        exact mem_iUnion.mpr ⟨⟨j, fun he ↦ hp (he.symm ▸ hj)⟩, hj⟩
      · intro hp h
        obtain ⟨j,hj⟩ := mem_iUnion.mp hp
        exact disjoint_left.mp (hd j.property) h hj
    rw [← isClosed_compl_iff, he]
    exact isClosed_iUnion_of_finite fun j ↦ (ht j.val).preimage continuous_subtypeVal
  obtain ⟨U, hu, hd'⟩ := extend_row (U := fun _ ↦ univ) (fun _ ↦ isOpen_univ) V
    (fun i ↦ ⟨hv i, fun _ _ ↦ mem_univ _⟩) (fun _ _ h ↦ (hd h).preimage _)
  exact ⟨U, fun i ↦ ⟨(hu i).1, fun x hx ↦ (hu i).2.2
    (show (⟨x, mem_iUnion.mpr ⟨i,hx⟩⟩ : S) ∈ V i from hx)⟩, hd'⟩

private def Fine (ε : ℝ) (K : Set M) : Prop :=
  ∃ (n : ℕ) (U : Bool → Fin n → Set M),
    (∀ b i, IsOpen (U b i) ∧ ∀ x ∈ U b i, ∀ y ∈ U b i, dist x y < ε) ∧
    (∀ b, Pairwise fun i j ↦ Disjoint (U b i) (U b j)) ∧
    K ⊆ ⋃ b, ⋃ i, U b i

private theorem fine_open (ε : ℝ) : IsOpen {K : Cont M | Fine ε (K.val : Set M)} := by
  apply isOpen_iff_mem_nhds.mpr
  rintro K ⟨n, U, ho, hd, h⟩
  have hh := NonemptyCompacts.isOpen_subsets_of_isOpen (isOpen_iUnion fun b ↦ isOpen_iUnion
    fun i ↦ (ho b i).1)
  exact Filter.mem_of_superset ((hh.preimage (continuous_subtypeVal (p := fun K :
    NonemptyCompacts M ↦ IsConnected (K : Set M)))).mem_nhds h) fun _ h ↦ ⟨n,U,ho,hd,h⟩

private abbrev Quad (M : Type) := (M × M) × (M × M)

private noncomputable def cell (r : ℝ) (p : M × M) := comp r p.1 ×ˢ comp r p.2

private theorem cell_close {p q : M × M} {r : ℝ} (h : q ∈ cell r p) : dist q p ≤ r := by
  rw [Prod.dist_eq]
  exact max_le (mem_closedBall.mp (connectedComponentIn_subset _ _ h.1))
    (mem_closedBall.mp (connectedComponentIn_subset _ _ h.2))

private theorem cell_connected (r : ℝ) (p : M × M) : IsPreconnected (cell r p) :=
  isPreconnected_connectedComponentIn.prod isPreconnected_connectedComponentIn

variable [CompactSpace M]

private theorem cell_closed {r : ℝ} (hr : 0 < r) :
    IsClosed {p : (M × M) × M × M | p.2 ∈ cell r p.1} :=
  ((comp_closed hr).preimage (show Continuous (fun p : (M × M) × M × M ↦
    (p.1.1, p.2.1)) by fun_prop)).inter
    ((comp_closed hr).preimage (show Continuous (fun p : (M × M) × M × M ↦
      (p.1.2, p.2.2)) by fun_prop))

private theorem small_net {ε : ℝ} (hε : 0 < ε) :
    ∃ (n : ℕ) (p : Fin n → M), ∀ x, ∃ i, dist x (p i) ≤ ε := by
  obtain ⟨s, -, hs, hc⟩ := finite_cover_balls_of_compact (X := M) isCompact_univ hε
  have : Finite s := hs.to_subtype
  obtain ⟨n, ⟨e⟩⟩ := Finite.exists_equiv_fin s
  refine ⟨n, fun i ↦ (e.symm i).val, fun x ↦ ?_⟩
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hc (mem_univ x))
  exact ⟨e ⟨y,hy⟩, by simpa using (mem_ball.mp hxy).le⟩

variable [PreconnectedSpace M] [Nontrivial M]

private theorem approximate (K : Cont (Quad M)) {ε η : ℝ} (hε : 0 < ε) (hη : 0 < η) :
    ∃ L : Cont (Quad M), dist L K < η ∧ Fine ε (L.val : Set (Quad M)) := by
  obtain ⟨a,b,hab⟩ := exists_pair_ne M
  let r := min (min (ε / 8) (η / 2)) (dist a b / 4)
  have hr : 0 < r := by have := dist_pos.mpr hab; unfold r; positivity
  have hrε : r ≤ ε / 8 := (min_le_left _ _).trans (min_le_left _ _)
  have hrη : r < η := lt_of_le_of_lt ((min_le_left _ _).trans (min_le_right _ _)) (half_lt_self hη)
  have hbig (x : M) : ∃ y, r < dist y x := by
    by_contra! hn
    have h : r ≤ dist a b / 4 := min_le_right _ _
    linarith [hn a, hn b, dist_triangle_right a b x, dist_pos.mpr hab]
  obtain ⟨n,c,hc⟩ := small_net (M := Quad M) hr
  obtain ⟨T, ht, hd⟩ := tags (M := M) (half_pos hr) n
  obtain ⟨U,hu,hu'⟩ := thicken (fun i ↦ (ht i).1) hd
  have hhit (x : M × M) (i) : (cell r x ∩ T i).Nonempty := by
    obtain ⟨p,hp⟩ := comp_big hr hbig x.1
    obtain ⟨q,hq⟩ := comp_big hr hbig x.2
    have he : prodSet (p,q) = cell r x := by unfold prodSet cell; rw [hp,hq]
    rw [← he]
    exact (ht i).2.2 (p,q)
  let Z (x : Quad M) : Set (M × M) := {y | ∃ i, dist x (c i) ≤ r ∧ y ∈ T i}
  have hZ (p : Quad M) (x : M × M) : (cell r x ∩ Z p).Nonempty := by
    obtain ⟨i,hi⟩ := hc p
    obtain ⟨y,hy,h⟩ := hhit x i
    exact ⟨y,hy,i,hi,h⟩
  let F (x : Quad M) := {y : Quad M | y.1 ∈ cell r x.1 ∧ y.2 ∈ cell r x.2 ∧
    (y.1 ∈ Z x ∨ y.2 ∈ Z x)}
  have hF (x) : IsConnected (F x) :=
    cross_connected (cell_connected _ _) (cell_connected _ _) (hZ x x.1) (hZ x x.2)
  have hclZ : IsClosed {p : Quad M × M × M | p.2 ∈ Z p.1} := by
    have he : {p : Quad M × M × M | p.2 ∈ Z p.1} = ⋃ i,
        {p : Quad M × M × M | dist p.1 (c i) ≤ r} ∩ Prod.snd ⁻¹' T i := by
      ext x
      rw [mem_iUnion]
      rfl
    rw [he]
    exact isClosed_iUnion_of_finite fun i ↦
      (isClosed_le (continuous_fst.dist continuous_const) continuous_const).inter
        ((ht i).1.preimage continuous_snd)
  have hclF : IsClosed {p : Quad M × Quad M | p.2 ∈ F p.1} :=
    ((cell_closed (M := M) hr).preimage (show Continuous (fun p : Quad M × Quad M ↦
      (p.1.1,p.2.1)) by fun_prop)).inter <|
    ((cell_closed (M := M) hr).preimage (show Continuous (fun p : Quad M × Quad M ↦
      (p.1.2,p.2.2)) by fun_prop)).inter <|
    ((hclZ.preimage (show Continuous (fun p : Quad M × Quad M ↦ (p.1,p.2.1)) by fun_prop)).union
      (hclZ.preimage (show Continuous (fun p : Quad M × Quad M ↦ (p.1,p.2.2)) by fun_prop)))
  let L := ⋃ x ∈ (K.val : Set (Quad M)), F x
  have hl : IsClosed L := closed_union F hclF K.val.isCompact.isClosed
  have hl' : IsConnected L := connected_union F hclF hF K.property
  have hdist {x y} (h : y ∈ F x) : dist y x ≤ r := by
    rw [Prod.dist_eq]
    exact max_le (cell_close h.1) (cell_close h.2.1)
  refine ⟨⟨⟨⟨L, hl.isCompact⟩, hl'.nonempty⟩, hl'⟩, ?_, ?_⟩
  · change hausdorffDist L (K.val : Set (Quad M)) < η
    refine lt_of_le_of_lt (hausdorffDist_le_of_mem_dist hr.le ?_ ?_) hrη
    · intro y hy
      obtain ⟨x,hx,h⟩ := mem_iUnion₂.mp hy
      exact ⟨x,hx,hdist h⟩
    · intro x hx
      obtain ⟨y,hy⟩ := (hF x).nonempty
      exact ⟨y, mem_iUnion₂.mpr ⟨x,hx,hy⟩, by rw [dist_comm]; exact hdist hy⟩
  · let p (b : Bool) : Quad M → M × M := if b then Prod.fst else Prod.snd
    have hp (b) : Continuous (p b) := by
      cases b
      · exact continuous_snd
      · exact continuous_fst
    let V (b : Bool) (i : Fin n) := (p b ⁻¹' U i) ∩ ball (c i) (ε / 2)
    refine ⟨n, V, fun b i ↦ ⟨((hu i).1.preimage (hp b)).inter isOpen_ball,
      fun x hx y hy ↦ ?_⟩, fun b i j h ↦ ((hu' h).preimage (p b)).mono
        inter_subset_left inter_subset_left, ?_⟩
    · linarith [dist_triangle_right x y (c i), mem_ball.mp hx.2, mem_ball.mp hy.2]
    · intro y hy
      obtain ⟨x,hx,h⟩ := mem_iUnion₂.mp (show y ∈ L from hy)
      have hnear (i) (hi : dist x (c i) ≤ r) : y ∈ ball (c i) (ε / 2) :=
        mem_ball.mpr (by linarith [hdist h, dist_triangle y x (c i)])
      rcases h.2.2 with ⟨i,hi,hy⟩ | ⟨i,hi,hy⟩
      · exact mem_iUnion₂.mpr ⟨true,i,(hu i).2 hy,hnear i hi⟩
      · exact mem_iUnion₂.mpr ⟨false,i,(hu i).2 hy,hnear i hi⟩

end Approximation

section Curve

open Metric

variable {M : Type} [MetricSpace M] [CompactSpace M]

omit [CompactSpace M] in
private theorem dim_of_fine {K : Set M} (hK : IsCompact K) (hKne : K.Nonempty)
    (h : ∀ n : ℕ, Fine (1 / (n + 1 : ℝ)) K) :
    CoveringDimLe 1 K := by
  have : CompactSpace ↥K := isCompact_iff_compactSpace.mp hK
  apply coveringDimLe_of_finite_refinement
  intro k U ho hc
  obtain ⟨δ, hδ, hsub⟩ := lebesgue_number_lemma_of_metric isCompact_univ ho hc.ge
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hδ
  obtain ⟨m, V, hv, hd, hcov⟩ := h n
  let W (i : Bool × Fin m) := (Subtype.val : K → M) ⁻¹' V i.1 i.2
  refine ⟨Bool × Fin m, inferInstance, W, fun i ↦
    ⟨(hv _ _).1.preimage continuous_subtypeVal, ?_⟩, ?_, fun x ↦ ?_⟩
  · by_cases hne : (W i).Nonempty
    · obtain ⟨x,hx⟩ := hne
      obtain ⟨j,hj⟩ := hsub x (mem_univ _)
      exact ⟨j, fun y hy ↦ hj (mem_ball.mpr (((hv _ _).2 y.val hy x.val hx).trans hn))⟩
    · obtain ⟨x, hx⟩ := hKne
      obtain ⟨j, -⟩ := hsub ⟨x,hx⟩ (mem_univ _)
      exact ⟨j, fun y hy ↦ (hne ⟨y, hy⟩).elim⟩
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨b,i,hi⟩ := mem_iUnion₂.mp (hcov x.property)
    exact mem_iUnion.mpr ⟨(b,i),hi⟩
  · have he : (univ : Set Bool).ncard = 1 + 1 := by simp
    rw [← he]
    refine ncard_le_ncard_of_injOn Prod.fst (fun _ _ ↦ mem_univ _) ?_
    rintro ⟨b,i⟩ hi ⟨c,j⟩ hj (hbc : b = c)
    subst c
    exact Prod.ext rfl (by_contra fun h ↦ disjoint_left.mp (hd b h) hi hj)

/-- The fourth power of a nondegenerate metric continuum contains a compact connected
one-dimensional subspace. -/
public theorem fourth_power_curve [PreconnectedSpace M] [Nontrivial M] :
    ∃ S : Set ((M × M) × (M × M)), IsClosed S ∧ IsConnected S ∧
      CoveringDimLe 1 S ∧ ¬ CoveringDimLe 0 S := by
  let G (n : ℕ) := {K : Cont (Quad M) | Fine (1 / (n + 1 : ℝ)) (K.val : Set (Quad M))}
  have hG : Dense (⋂ n, G n) := by
    refine dense_iInter_of_isOpen (fun n ↦ fine_open _) fun n ↦ Metric.dense_iff.mpr ?_
    intro K η hη
    obtain ⟨L, hL, h⟩ := approximate K (show 0 < 1 / (n + 1 : ℝ) by positivity) hη
    exact ⟨L,hL,h⟩
  obtain ⟨a,b,hab⟩ := exists_pair_ne (Quad M)
  have h (x : Quad M) : IsOpen {K : Cont (Quad M) | ((K.val : Set (Quad M)) ∩
      ball x (dist a b / 2)).Nonempty} :=
    (NonemptyCompacts.isOpen_inter_nonempty_of_isOpen isOpen_ball).preimage continuous_subtypeVal
  have hpos := half_pos (dist_pos.mpr hab)
  let K : Cont (Quad M) := ⟨⟨⟨univ, isCompact_univ⟩, univ_nonempty⟩,
    univ_nonempty, isPreconnected_univ⟩
  obtain ⟨L, hL, ⟨x,hx,hx'⟩, ⟨y,hy,hy'⟩⟩ := hG.exists_mem_open ((h a).inter (h b))
    ⟨K, ⟨a,mem_univ _,mem_ball_self hpos⟩, b,mem_univ _,mem_ball_self hpos⟩
  have hne : x ≠ y := by
    rintro rfl
    linarith [dist_triangle a x b, dist_comm a x, mem_ball.mp hx', mem_ball.mp hy']
  let S : Set (Quad M) := L.val
  refine ⟨S, L.val.isCompact.isClosed, L.property,
    dim_of_fine L.val.isCompact L.val.nonempty (mem_iInter.mp hL), fun h₀ ↦ ?_⟩
  have : ZeroDimensionalSpace S := zeroDimensionalSpace_of_largeInductiveDimLe_zero
    (largeInductiveDimLe_zero_of_coveringDimLe_zero h₀)
  have htd : IsTotallyDisconnected S := totallyDisconnectedSpace_subtype_iff.mp inferInstance
  exact hne (htd S Subset.rfl L.property.isPreconnected hx hy)

end Curve

private theorem fourth [CompactSpace X] (h : ¬ IsWeaklyInfiniteDimensional X) :
    ∃ F : Set ((X × X) × (X × X)), IsClosed F ∧ CoveringDimLe 1 F ∧ ¬ CoveringDimLe 0 F := by
  let _ : MetricSpace X := metrizableSpaceMetric X
  have hn : ¬ TotallyDisconnectedSpace X := by
    intro _
    exact h (weak_of_coveringDimLe (coveringDimLe_of_coveringDimLe_shrink
      (PolishSpaces.zeroDimensional_lindelof_coveringDimLe_zero (X := X))))
  rw [totallyDisconnectedSpace_iff_connectedComponent_subsingleton] at hn
  push Not at hn
  obtain ⟨x, hx⟩ := hn
  let M := connectedComponent x
  have : CompactSpace ↥M := isCompact_iff_compactSpace.mp isClosed_connectedComponent.isCompact
  have : PreconnectedSpace ↥M := isPreconnected_iff_preconnectedSpace.mp
    isPreconnected_connectedComponent
  have : Nontrivial ↥M := by
    obtain ⟨a, ha, b, hb, he⟩ := hx
    exact ⟨⟨a, ha⟩, ⟨b, hb⟩, fun e ↦ he (congrArg Subtype.val e)⟩
  obtain ⟨S, hs, -, h₁, h₀⟩ := fourth_power_curve (M := ↥M)
  have hi : IsClosedEmbedding (Subtype.val : M → X) :=
    isClosed_connectedComponent.isClosedEmbedding_subtypeVal
  have he := ((hi.prodMap hi).prodMap (hi.prodMap hi)).comp hs.isClosedEmbedding_subtypeVal
  let e := he.isEmbedding.toHomeomorph
  exact ⟨_, he.isClosed_range, coveringDimLe_of_homeomorph e h₁,
    fun h ↦ h₀ (coveringDimLe_of_homeomorph e.symm h)⟩

private theorem answers :
    ¬ FedorchukHereditarilyNonOneDimProduct ∧
      ¬ FedorchukStronglyHereditarilyNonOneDimSquare ∧
      PolInfiniteDimSeparableMetricNoOneDimSquareHasOneDim ∧
      ¬ FedorchukHereditarilyNonWidProduct ∧ ¬ FedorchukHereditarilyNonCProduct ∧
      ¬ FedorchukStronglyHereditarilyNonCSquare := by
  obtain ⟨X, _, _, _, h, hs⟩ := exists_compactum
  obtain ⟨S, hc, h₁, h₀⟩ := fourth h
  obtain ⟨a, d, e⟩ := closed_subspaces h (fun S _ ↦ hs S) hc h₁ h₀
  obtain ⟨b, c, f⟩ := arbitrary_subspaces h hs ⟨S, h₁, h₀⟩
  exact ⟨a, b, c, d, e, f⟩

/-- Compacta without one-dimensional closed subspaces may have a product containing one. -/
public theorem disproved2504 : ¬ FedorchukHereditarilyNonOneDimProduct := answers.1

/-- A compact metrizable space with no one-dimensional subspaces may have one in its square. -/
public theorem disproved2061 : ¬ FedorchukStronglyHereditarilyNonOneDimSquare := answers.2.1

/-- The example answering Pol's question can be taken compact. -/
public theorem proved2891 : PolInfiniteDimSeparableMetricNoOneDimSquareHasOneDim := answers.2.2.1

/-- The closed-subspace test for strong infinite dimension does not pass to products. -/
public theorem disproved2914 : ¬ FedorchukHereditarilyNonWidProduct := answers.2.2.2.1

/-- The closed-subspace test for failure of property C does not pass to products. -/
public theorem disproved3633 : ¬ FedorchukHereditarilyNonCProduct := answers.2.2.2.2.1

/-- The arbitrary-subspace test for failure of property C does not pass to squares. -/
public theorem disproved3634 : ¬ FedorchukStronglyHereditarilyNonCSquare := answers.2.2.2.2.2

end TopologyByExample.OpenProblems.Resolved.TbeOp2504
