/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.K3Pairs
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers

/-!
# A weak Hausdorff space with noncompact intersections of compact sets

In a large power of the one-point compactification of the rationals,
the evaluation points form an infinite discrete set meeting every image
of a compact Hausdorff space in a finite set. Glue two copies along
those points. The result is weak Hausdorff but not coherent.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.EvaluationGlue

/-- A weak Hausdorff target has closed coincidence sets on compact Hausdorff sources. -/
theorem k_two {X : Type*} [TopologicalSpace X] [WeakHausdorffSpace X] :
    CompactTests.KTwoHausdorff X := by
  constructor
  intro K _ _ _ f g hf hg
  let p : K ⊕ K → X := Sum.elim f g
  have hp : Continuous p := continuous_sum_dom.mpr ⟨hf, hg⟩
  have := CompactTests.hausdorff_image hp
  let a : K → range p := rangeFactorization p ∘ Sum.inl
  let b : K → range p := rangeFactorization p ∘ Sum.inr
  have he : {k | f k = g k} = {k | a k = b k} := by
    ext k
    exact ⟨fun h ↦ Subtype.ext h, fun h ↦ congrArg Subtype.val h⟩
  rw [he]
  exact isClosed_eq (hp.rangeFactorization.comp continuous_inl)
    (hp.rangeFactorization.comp continuous_inr)

/-- Arbitrary powers of a weak Hausdorff space are weak Hausdorff. -/
theorem power {X I : Type*} [TopologicalSpace X] [WeakHausdorffSpace X] :
    WeakHausdorffSpace (I → X) := by
  constructor
  intro K _ _ _ f hf
  let g (i : I) (k : K) := f k i
  have hg (i) : Continuous (g i) := (continuous_apply i).comp hf
  have : ∀ i, T2Space (range (g i)) := fun i ↦ CompactTests.hausdorff_image (hg i)
  let h (k : K) (i : I) : range (g i) := rangeFactorization (g i) k
  have hc : Continuous h := continuous_pi fun i ↦ (hg i).rangeFactorization
  let q (u : ∀ i, range (g i)) (i : I) := (u i).val
  have hq : IsClosedEmbedding q := IsClosedEmbedding.piMap fun i ↦
    (WeakHausdorffSpace.isClosed_range (hg i)).isClosedEmbedding_subtypeVal
  rw [show range f = q '' range h from range_comp q h]
  exact hq.isClosedMap _ (isCompact_range hc).isClosed

/-- The ambient power, indexed by all sequences in the given space. -/
abbrev Power (V : Type) := (ℕ → V) → V

/-- The point recording the nth term of every sequence. -/
def ev {V : Type} (n : ℕ) : Power V := fun g ↦ g n

variable {V : Type} [TopologicalSpace V]

/-- Every compact Hausdorff image meets only finitely many evaluations. -/
theorem meets [WeakHausdorffSpace V] [Countable V] (h : ¬ T2Space V)
    {K : Type*} [TopologicalSpace K] [CompactSpace K] [T2Space K]
    {f : K → Power V} (hf : Continuous f) :
    (range f ∩ range ev).Finite := by
  classical
  have : Nonempty V := by
    by_contra hn
    rw [not_nonempty_iff] at hn
    exact h inferInstance
  let A := ev ⁻¹' range f
  suffices A.Finite by
    rw [← image_preimage_eq_inter_range]
    exact this.image _
  by_contra ha
  have : Infinite A := infinite_coe_iff.mpr ha
  obtain ⟨a, hsur⟩ := exists_surjective_nat V
  let b : ℕ → ℕ := Subtype.val ∘ Infinite.natEmbedding A
  have hb : Injective b := Subtype.val_injective.comp (Infinite.natEmbedding A).injective
  let g := a ∘ invFun b
  have hs : Surjective (fun k ↦ f k g) := by
    intro v
    obtain ⟨n, rfl⟩ := hsur v
    obtain ⟨k, hk⟩ := (show ev (b n) ∈ range f from (Infinite.natEmbedding A n).property)
    exact ⟨k, by change f k g = _; rw [hk]; exact congrArg a (leftInverse_invFun hb n)⟩
  have hc : Continuous (fun k ↦ f k g) := (continuous_apply _).comp hf
  have ht := CompactTests.hausdorff_image hc
  rw [hs.range_eq] at ht
  exact h (_root_.Homeomorph.Set.univ V).t2Space

/-- The evaluation points form a noncompact subspace. -/
theorem ev_not_compact [T1Space V] [Nontrivial V] :
    ¬ IsCompact (range (ev (V := V))) := by
  classical
  obtain ⟨a,b,hab⟩ := exists_pair_ne V
  let g (n i : ℕ) := if i = n then a else b
  have hi : Injective (ev (V := V)) := by
    intro i j h
    by_contra hn
    exact hab (by simpa [ev, g, Ne.symm hn] using congrFun h (g i))
  have hd : IsDiscrete (range (ev (V := V))) := by
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    rintro _ ⟨i, rfl⟩
    refine ⟨{x : Power V | x (g i) ≠ b},
      (isClosed_singleton.preimage (continuous_apply _)).isOpen_compl, ?_⟩
    ext x
    constructor
    · rintro ⟨hx, j, rfl⟩
      by_cases he : j = i
      · exact congrArg ev he
      exact False.elim (hx (ite_eq_right he))
    rintro rfl
    exact ⟨by change g i i ≠ b; simpa [g] using hab, mem_range_self _⟩
  exact fun hk ↦ infinite_range_of_injective hi (hk.finite hd)

variable {B : Type} [TopologicalSpace B]

/-- Two copies of a space identified over a given subset. -/
@[ext] structure Double (S : Set B) where
  /-- The projection to the original space. -/
  base : B
  /-- The choice of copy, normalized on the intersection. -/
  side : Bool
  /-- A point on the intersection has a unique representative. -/
  common : base ∈ S → side = false

variable (S : Set B)

/-- The inclusion of either copy into the glued space. -/
def copy (i : Bool) (x : B) : Double S := by
  classical
  exact ⟨x, if x ∈ S then false else i, fun h ↦ ite_eq_left h⟩

instance : TopologicalSpace (Double S) where
  IsOpen U := ∀ i, IsOpen (copy S i ⁻¹' U)
  isOpen_univ _ := isOpen_univ
  isOpen_inter _ _ h g i := (h i).inter (g i)
  isOpen_sUnion U h i := by
    rw [preimage_sUnion]
    exact isOpen_biUnion fun u hu ↦ h u hu i

private theorem closed_iff {U : Set (Double S)} :
    IsClosed U ↔ ∀ i, IsClosed (copy S i ⁻¹' U) := by
  simp_rw [← isOpen_compl_iff]
  rfl

private theorem copy_cont (i : Bool) : Continuous (copy S i) :=
  continuous_def.mpr fun _ h ↦ h i

private theorem base_cont : Continuous (Double.base (S := S)) :=
  continuous_def.mpr fun _ h _ ↦ h

omit [TopologicalSpace B] in
private theorem copied {x : B} (i j : Bool) :
    copy S i x ∈ range (copy S j) ↔ i = j ∨ x ∈ S := by
  classical
  constructor
  · rintro ⟨y, hy⟩
    obtain rfl : y = x := congrArg Double.base hy
    by_cases h : y ∈ S
    · exact Or.inr h
    exact Or.inl (by simpa [copy,h] using congrArg Double.side hy.symm)
  rintro (rfl | h)
  · exact mem_range_self _
  exact ⟨x, Double.ext rfl (by simp [copy,h])⟩

/-- A gluing locus meeting every compact Hausdorff image finitely
preserves weak Hausdorffness on doubling. -/
theorem glued_weak [WeakHausdorffSpace B]
    (hS : ∀ (K : Type) [TopologicalSpace K] [CompactSpace K] [T2Space K]
      (g : K → B), Continuous g → (range g ∩ S).Finite) :
    WeakHausdorffSpace (Double S) := by
  constructor
  intro K _ _ _ f hf
  let g := Double.base ∘ f
  have hg : Continuous g := (base_cont S).comp hf
  have : T1Space B := t1_of_weakHausdorff
  have hc : IsClosed (range g) := WeakHausdorffSpace.isClosed_range hg
  have hd : IsClosed (range g ∩ S) := (hS K g hg).isClosed
  apply (closed_iff S).mpr
  intro i
  let D := Double.base ⁻¹' range g ∩ range (copy S i)
  have hD : IsClosed D := by
    apply (closed_iff S).mpr
    intro j
    have eq : copy S j ⁻¹' D = if j = i then range g else range g ∩ S := by
      ext x
      change x ∈ range g ∧ copy S j x ∈ range (copy S i) ↔ _
      rw [copied]
      split <;> simp_all only [true_or, and_true, false_or, Set.mem_inter_iff]
    rw [eq]
    split <;> assumption
  have he : copy S i ⁻¹' range f = g '' (f ⁻¹' D) := by
    ext x
    constructor
    · rintro ⟨k,hk⟩
      have h : g k = x := congrArg Double.base hk
      exact ⟨k,⟨mem_range_self k, ⟨x,hk.symm⟩⟩,h⟩
    rintro ⟨k,⟨_,x,hx⟩, rfl⟩
    have h : x = g k := congrArg Double.base hx
    exact ⟨k, hx.symm.trans (congrArg (copy S i) h)⟩
  rw [he]
  exact WeakHausdorffSpace.isClosedMap hg _ (hD.preimage hf)

/-- Noncompact identification destroys coherence if the two copies are compact
and the double is weak Hausdorff. -/
theorem not_coherent [CompactSpace B] [WeakHausdorffSpace (Double S)]
    (hS : ¬ IsCompact S) : ¬ CoherentSpace (Double S) := by
  intro _
  have : T1Space (Double S) := t1_of_weakHausdorff
  have sat : ∀ A : Set (Double S), IsSaturated A := fun _ ↦
    isSaturated_iff_forall_specLE.2 fun a ha b hab ↦ by
      have : a = b := by simpa [SpecLE] using hab
      exact this ▸ ha
  have hc := CoherentSpace.isCompact_inter _ _
    (isCompact_range (copy_cont S true)) (sat _) (isCompact_range (copy_cont S false)) (sat _)
  have he : Double.base '' (range (copy S true) ∩ range (copy S false)) = S := by
    ext x
    constructor
    · rintro ⟨_, ⟨⟨y,rfl⟩, hy⟩,rfl⟩
      exact ((copied S _ _).mp hy).resolve_left (by decide)
    intro hx
    exact ⟨copy S true x, ⟨mem_range_self _, (copied S _ _).mpr (Or.inr hx)⟩,rfl⟩
  exact hS (he ▸ hc.image (base_cont S))

/-- The power of the one-point compactification of the rationals indexed by all its sequences. -/
abbrev Ambient := Power (OnePoint ℚ)

/-- The ambient power is weak Hausdorff. -/
theorem ambient_weak : WeakHausdorffSpace Ambient := by
  have : KCSpace (OnePoint ℚ) := OnePoint.kcSpace_of_t2_of_firstCountable
  have : WeakHausdorffSpace (OnePoint ℚ) := weakHausdorff_of_kc
  exact power

/-- The evaluation double for the one-point compactification of the rationals. -/
abbrev Space := Double (range (ev (V := OnePoint ℚ)))

instance : Nontrivial Space := by
  have h : Surjective (Double.base (S := range (ev (V := OnePoint ℚ)))) :=
    fun b ↦ ⟨copy _ true b,rfl⟩
  exact h.nontrivial

/-- The doubled power is weak Hausdorff. -/
theorem weak : WeakHausdorffSpace Space := by
  have : KCSpace (OnePoint ℚ) := OnePoint.kcSpace_of_t2_of_firstCountable
  have : WeakHausdorffSpace (OnePoint ℚ) := weakHausdorff_of_kc
  have : WeakHausdorffSpace Ambient := ambient_weak
  have hn : ¬ T2Space (OnePoint ℚ) := fun _ ↦
    Rationals.not_weaklyLocallyCompactSpace weaklyLocallyCompactSpace_of_t2Space_onePoint
  exact glued_weak _ fun _ _ _ _ _ hg ↦ meets hn hg

/-- The two compact copies have noncompact intersection. -/
theorem fails : ¬ CoherentSpace Space := by
  have : WeakHausdorffSpace Space := weak
  exact not_coherent _ ev_not_compact

/-- Two compact copies cover the glued space. -/
theorem compact [CompactSpace B] : CompactSpace (Double S) := by
  classical
  have he : univ = range (copy S false) ∪ range (copy S true) := by
    refine Set.eq_univ_of_forall (fun x ↦ ?_) |>.symm
    have h : copy S x.side x.base = x := by
      refine Double.ext ?_ ?_
      · rfl
      by_cases hx : x.base ∈ S
      · simpa [copy,hx] using (x.common hx).symm
      simp [copy,hx]
    cases e : x.side
    · exact Or.inl ⟨x.base, e ▸ h⟩
    exact Or.inr ⟨x.base, e ▸ h⟩
  constructor
  rw [he]
  exact (isCompact_range (copy_cont S false)).union (isCompact_range (copy_cont S true))

/-- The evaluation double is compact. -/
theorem compactSpace : CompactSpace Space := compact _

end TopologyByExample.EvaluationGlue
