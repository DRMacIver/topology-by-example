/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Operators.TwoPoleTransfers
public import TopologyByExample.Spaces.LeafBundle013
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.SingularHomologyBase
import TopologyByExample.Theorems.SpecializationContractions
import Mathlib.Tactic.TypeStar

/-!
# Decorated suspensions `S_{A,B}(X) = (A ⊔ B) ⋆ X`

This file introduces the left ordinal sum `OrdinalSumLeft P X` of a preorder `P` with a topological
space `X` and the decorated suspension
`DecoratedSuspension A B X := OrdinalSumLeft (PosetSum A B) X`
for posets `A` and `B` with unique least elements `⊥_A` and `⊥_B`.

* **B1 (Specialization-order step homotopy):** Constructs a continuous strong deformation retraction
  `r : S_{A,B}(X) → S(X)` with section `i : S(X) → S_{A,B}(X)` satisfying `r ∘ i = id` and
  `z ⤳ i (r z)` pointwise, with homotopy relative to `X ∪ {⊥_A, ⊥_B}`. This yields a homotopy
  equivalence `S_{A,B}(X) ≃ S(X)`, transferring `SimplyConnectedSpace`, `TrivialFirstHomologySpace`,
  `AcyclicSpace`, `RationallyAcyclicSpace`, `TorsionFreeHomologySpace`,
  `FinitelyGeneratedHomologySpace`, and `¬EulerCharacteristicZeroSpace` (when `χ(X) = 0`) directly
  from `TwoPoleExtension X`.
* **B2 (Autohomeomorphism group decomposition):** Intrinsically identifies `{⊥_A, ⊥_B}` as the set
  of closed points and `X` as `{z | z ⤳ ⊥_A ∧ z ⤳ ⊥_B}`, yielding a composition-preserving
  equivalence `Homeo(S_{A,B}(X)) ≃ Homeo(X) × OrderIso(A ⊔ B)`.
* **B3 (Three symmetry-breaking instantiations):** Via the crown poset `VPoset n` (a minimum below
  `n` incomparable leaves), instantiates:
  1. `AsymmetricSuspension X` (`A = PUnit`, `B = VPoset 1 ≃o Fin 2`):
     `Homeo ≅ Homeo(X)`, giving `Rigid ↔ Rigid X`, `Abelian ↔ Abelian X`, and `+HFPP`.
  2. `AbelianDecoratedSuspension X` (`A = PUnit`, `B = VPoset 2`):
     `Homeo ≅ Homeo(X) × C₂`, giving `¬Rigid`, `Abelian ↔ Abelian X`, and `+HFPP`.
  3. `S3DecoratedSuspension X` (`A = PUnit`, `B = VPoset 3`):
     `Homeo ≅ Homeo(X) × S₃`, giving `¬Rigid`, `¬Abelian`, `Finite/Countable/Torsion ↔ X`,
     and `+HFPP`.

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample

/-! ### Left ordinal sum `P ⋆ X` -/

/-- The left ordinal sum `P ⋆ X`, placing a preorder `P` below a topological space `X` in the
specialization order (equivalently, opens are opens of `X` together with `X ∪ U` for upper sets
`U ⊆ P`). -/
inductive OrdinalSumLeft (P X : Type*)
  /-- A point of the base space `X`. -/
  | base (x : X)
  /-- A point of the decorating preorder `P`. -/
  | top (p : P)

namespace OrdinalSumLeft

variable {P X : Type*}

/-- Underlying set equivalence `OrdinalSumLeft P X ≃ X ⊕ P`. -/
def equivSum (P X : Type*) : OrdinalSumLeft P X ≃ X ⊕ P where
  toFun
    | base x => Sum.inl x
    | top p => Sum.inr p
  invFun
    | Sum.inl x => base x
    | Sum.inr p => top p
  left_inv := by rintro (x | p) <;> rfl
  right_inv := by rintro (x | p) <;> rfl

instance [Preorder P] [TopologicalSpace X] : TopologicalSpace (OrdinalSumLeft P X) where
  IsOpen U :=
    IsOpen (base ⁻¹' U) ∧ IsUpperSet (top ⁻¹' U) ∧ ∀ p, top p ∈ U → ∀ x, base x ∈ U
  isOpen_univ := ⟨isOpen_univ, isUpperSet_univ, fun _ _ _ ↦ mem_univ _⟩
  isOpen_inter U V hu hv :=
    ⟨hu.1.inter hv.1, hu.2.1.inter hv.2.1,
     fun p hp x ↦ ⟨hu.2.2 p hp.1 x, hv.2.2 p hp.2 x⟩⟩
  isOpen_sUnion S hs := by
    refine ⟨?_, ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hs _ hU).1
    · rw [preimage_sUnion]
      exact isUpperSet_iUnion fun U ↦ isUpperSet_iUnion fun hU ↦ (hs U hU).2.1
    · rintro p ⟨U, hU, hp⟩ x
      exact ⟨U, hU, (hs U hU).2.2 p hp x⟩

variable [Preorder P] [TopologicalSpace X]

/-- The original space `X` embeds as an open subspace of `OrdinalSumLeft P X`. -/
theorem openEmbedding : IsOpenEmbedding (base : X → OrdinalSumLeft P X) := by
  have hi : Function.Injective (base : X → OrdinalSumLeft P X) := fun _ _ h ↦ base.inj h
  refine .of_continuous_injective_isOpenMap (continuous_def.mpr fun _ h ↦ h.1) hi
    fun U hU ↦ ⟨?_, ?_, by simp⟩
  · rwa [preimage_image_eq _ hi]
  · have : top ⁻¹' (base '' U) = (∅ : Set P) := by ext p; simp only [mem_preimage, mem_image,
      reduceCtorEq, and_false, exists_false, mem_empty_iff_false]
    rw [this]
    exact isUpperSet_empty

/-- Every point of `X` specializes to every point of `P`. -/
theorem base_specializes_top (x : X) (p : P) :
    (base x : OrdinalSumLeft P X) ⤳ top p :=
  specializes_iff_forall_open.mpr fun _ hU hp ↦ hU.2.2 p hp x

/-- No point of `P` specializes to any point of `X`. -/
theorem not_top_specializes_base (p : P) (x : X) :
    ¬((top p : OrdinalSumLeft P X) ⤳ base x) := by
  intro h
  have hmem := specializes_iff_forall_open.mp h (range base) openEmbedding.isOpen_range ⟨x, rfl⟩
  rcases hmem with ⟨_, hEq⟩
  nomatch hEq

/-- The specialization order on `top '' univ` is the opposite of the preorder on `P`. -/
theorem top_specializes_top_iff (p q : P) :
    (top q : OrdinalSumLeft P X) ⤳ top p ↔ p ≤ q := by
  constructor
  · intro h
    let U : Set (OrdinalSumLeft P X) := range base ∪ top '' Ici p
    have hUo : IsOpen U := by
      refine ⟨?_, ?_, fun _ _ x ↦ Or.inl ⟨x, rfl⟩⟩
      · have : base ⁻¹' U = univ := by ext x; simp only [preimage_union, preimage_range,
          subset_univ, sup_of_le_left, mem_univ, U]
        rw [this]
        exact isOpen_univ
      · have : top ⁻¹' U = Ici p := by ext r; simp only [preimage_union, mem_union, mem_preimage,
          mem_range, reduceCtorEq, exists_false, mem_image, mem_Ici, top.injEq, exists_eq_right,
          false_or, U]
        rw [this]
        exact IsUpperSet.Ici p
    have hpU : top p ∈ U := Or.inr ⟨p, le_rfl, rfl⟩
    have hqU := specializes_iff_forall_open.mp h U hUo hpU
    rcases hqU with ⟨_, hEq⟩ | ⟨r, hr, hEq⟩
    · nomatch hEq
    · exact top.inj hEq ▸ hr
  · intro hpq
    exact specializes_iff_forall_open.mpr fun _ hU hp ↦ hU.2.1 hpq hp

/-- When `P` is nonempty, no point of `X` forms a closed singleton. -/
theorem not_isClosed_singleton_base [Nonempty P] (x : X) :
    ¬IsClosed ({base x} : Set (OrdinalSumLeft P X)) := by
  intro hc
  obtain ⟨p⟩ := ‹Nonempty P›
  have hmem : (top p : OrdinalSumLeft P X) ∈ ({base x}ᶜ : Set (OrdinalSumLeft P X)) := by simp
  exact (hc.isOpen_compl.2.2 p hmem x) rfl

/-- When `P` is a partial order, `{top p}` is closed iff `p` is minimal in `P`. -/
theorem isClosed_singleton_top_iff {P : Type*} [PartialOrder P] (p : P) :
    IsClosed ({top p} : Set (OrdinalSumLeft P X)) ↔ ∀ q : P, q ≤ p → q = p := by
  rw [← isOpen_compl_iff]
  constructor
  · intro ho q hqp
    by_contra hne
    have hmem : top q ∈ ({top p}ᶜ : Set (OrdinalSumLeft P X)) := by simpa only [mem_compl_iff,
        mem_singleton_iff, top.injEq] using hne
    exact (ho.2.1 hqp hmem) rfl
  · intro hmin
    refine ⟨?_, ?_, fun _ _ _ ↦ by simp⟩
    · have : base ⁻¹' ({top p}ᶜ : Set (OrdinalSumLeft P X)) = univ := by ext x; simp only [
        preimage_compl, mem_compl_iff, mem_preimage, mem_singleton_iff, reduceCtorEq,
        not_false_eq_true, mem_univ]
      rw [this]
      exact isOpen_univ
    · intro a b hab ha
      simp only [mem_preimage, mem_compl_iff, mem_singleton_iff] at ha ⊢
      intro hbp
      have hbp' : b = p := top.inj hbp
      subst hbp'
      exact ha (congrArg top (hmin a hab))

/-- If `P` is nonempty and finite, `OrdinalSumLeft P X` is compact. -/
theorem compact [Finite P] [Nonempty P] : CompactSpace (OrdinalSumLeft P X) := by
  classical
  refine ⟨isCompact_iff_finite_subcover.mpr fun U ho hc ↦ ?_⟩
  have hcov : ∀ p : P, ∃ i, top p ∈ U i := fun p ↦
    mem_iUnion.mp (hc (mem_univ (top p)))
  let f : P → _ := fun p ↦ (hcov p).choose
  let t : Finset _ := (Set.finite_range f).toFinset
  refine ⟨t, fun z _ ↦ ?_⟩
  cases z with
  | top p =>
    refine mem_iUnion₂.mpr ⟨f p, (Set.Finite.mem_toFinset _).mpr ⟨p, rfl⟩, (hcov p).choose_spec⟩
  | base x =>
    obtain ⟨p₀⟩ := ‹Nonempty P›
    refine mem_iUnion₂.mpr ⟨f p₀, (Set.Finite.mem_toFinset _).mpr ⟨p₀, rfl⟩, ?_⟩
    exact (ho (f p₀)).2.2 p₀ (hcov p₀).choose_spec x

/-- For a partial order `P`, `OrdinalSumLeft P X` is `T₀` iff `X` is `T₀`. -/
theorem t0Space_iff {P : Type*} [PartialOrder P] :
    T0Space (OrdinalSumLeft P X) ↔ T0Space X := by
  constructor
  · intro _
    exact (openEmbedding (P := P)).isEmbedding.t0Space
  · intro _
    refine ⟨fun u v h ↦ ?_⟩
    cases u with
    | base x =>
      cases v with
      | base y =>
        exact congrArg base ((openEmbedding (P := P)).isEmbedding.inseparable_iff.mp h).eq
      | top p =>
        exact (not_top_specializes_base p x h.specializes').elim
    | top p =>
      cases v with
      | base x =>
        exact (not_top_specializes_base p x h.specializes).elim
      | top q =>
        have hpq : p ≤ q := (top_specializes_top_iff p q).mp h.specializes'
        have hqp : q ≤ p := (top_specializes_top_iff q p).mp h.specializes
        exact congrArg top (le_antisymm hpq hqp)

/-- `OrdinalSumLeft P X` is Alexandrov discrete iff `X` is. -/
theorem alexandrovDiscrete_iff :
    AlexandrovDiscrete (OrdinalSumLeft P X) ↔ AlexandrovDiscrete X := by
  constructor
  · intro _
    refine ⟨fun S hS ↦ ?_⟩
    have hopen : IsOpen (⋂₀ ((image (base (P := P))) '' S)) :=
      isOpen_sInter (by rintro _ ⟨U, hU, rfl⟩; exact (openEmbedding (P := P)).isOpenMap _ (hS U hU))
    have heq : base (P := P) ⁻¹' (⋂₀ ((image (base (P := P))) '' S)) = ⋂₀ S := by
      ext x
      simp only [mem_preimage, mem_sInter, mem_image, forall_exists_index, and_imp,
        forall_apply_eq_imp_iff₂]
      exact ⟨fun h U hU ↦ by obtain ⟨y, hyU, hyx⟩ := h U hU; exact base.inj hyx ▸ hyU,
        fun h U hU ↦ ⟨x, h U hU, rfl⟩⟩
    rw [← heq]
    exact hopen.1
  · intro _
    refine ⟨fun S hS ↦ ⟨?_, ?_, fun p hp x ↦ ?_⟩⟩
    · rw [preimage_sInter]
      exact isOpen_iInter fun U ↦ isOpen_iInter fun hU ↦ (hS U hU).1
    · rw [preimage_sInter]
      exact isUpperSet_iInter fun U ↦ isUpperSet_iInter fun hU ↦ (hS U hU).2.1
    · rw [mem_sInter] at hp ⊢
      intro U hU
      exact (hS U hU).2.2 p (hp U hU) x

omit [Preorder P] [TopologicalSpace X] in
/-- For finite `P`, `OrdinalSumLeft P X` is finite iff `X` is finite. -/
theorem finite_iff [Finite P] : Finite (OrdinalSumLeft P X) ↔ Finite X := by
  constructor
  · intro _
    exact Finite.of_injective (base (P := P)) fun _ _ h ↦ base.inj h
  · intro _
    exact Finite.of_equiv (X ⊕ P) (equivSum P X).symm

omit [Preorder P] [TopologicalSpace X] in
/-- For countable `P`, `OrdinalSumLeft P X` is countable iff `X` is countable. -/
theorem countable_iff [Countable P] : Countable (OrdinalSumLeft P X) ↔ Countable X := by
  constructor
  · intro _
    exact Function.Injective.countable (f := base (P := P)) fun _ _ h ↦ base.inj h
  · intro _
    exact Countable.of_equiv (X ⊕ P) (equivSum P X).symm

/-- For finite `P`, `OrdinalSumLeft P X` is Noetherian iff `X` is Noetherian. -/
theorem noetherianSpace_iff [Finite P] :
    NoetherianSpace (OrdinalSumLeft P X) ↔ NoetherianSpace X := by
  constructor
  · intro h
    rw [noetherianSpace_iff_isCompact] at h ⊢
    intro s
    exact (openEmbedding (P := P)).isEmbedding.isCompact_iff.mpr (h (base '' s))
  · intro h
    rw [noetherianSpace_iff_isCompact] at h ⊢
    intro s
    have h1 : IsCompact (base (P := P) '' (base ⁻¹' s)) :=
      (h (base ⁻¹' s)).image openEmbedding.continuous
    have h2 : IsCompact (s ∩ range (top : P → OrdinalSumLeft P X)) :=
      ((Set.finite_range top).subset inter_subset_right).isCompact
    have heq : s = (base '' (base ⁻¹' s)) ∪ (s ∩ range (top : P → OrdinalSumLeft P X)) := by
      ext z
      cases z with
      | base x => simp only [mem_union, mem_image, mem_preimage, base.injEq, exists_eq_right,
          mem_inter_iff, mem_range, reduceCtorEq, exists_false, and_false, or_false]
      | top p => simp only [mem_union, mem_image, mem_preimage, reduceCtorEq, and_false,
          exists_false, mem_inter_iff, mem_range, top.injEq, exists_eq, and_true, false_or]
    rw [heq]
    exact h1.union h2

/-- The least open neighbourhood of `top p` in `OrdinalSumLeft P X`. -/
private def upSet (P X : Type*) [Preorder P] (p : P) : Set (OrdinalSumLeft P X) :=
  range base ∪ top '' Ici p

private theorem isOpen_upSet (p : P) : IsOpen (upSet P X p) := by
  refine ⟨?_, ?_, fun _ _ x ↦ Or.inl ⟨x, rfl⟩⟩
  · have : base ⁻¹' upSet P X p = univ := by ext x; simp only [upSet, preimage_union,
      preimage_range, subset_univ, sup_of_le_left, mem_univ]
    rw [this]
    exact isOpen_univ
  · have : top ⁻¹' upSet P X p = Ici p := by ext q; simp only [upSet, preimage_union, mem_union,
      mem_preimage, mem_range, reduceCtorEq, exists_false, mem_image, mem_Ici, top.injEq,
      exists_eq_right, false_or]
    rw [this]
    exact IsUpperSet.Ici p

omit [TopologicalSpace X] in
private theorem top_mem_upSet (p : P) : top p ∈ upSet P X p :=
  Or.inr ⟨p, le_rfl, rfl⟩

private theorem upSet_subset_of_isOpen {U : Set (OrdinalSumLeft P X)} (hU : IsOpen U)
    {p : P} (hp : top p ∈ U) : upSet P X p ⊆ U := by
  rintro (x | q) hz
  · exact hU.2.2 p hp x
  · rcases hz with ⟨_, hEq⟩ | ⟨r, hr, hEq⟩
    · nomatch hEq
    · exact hU.2.1 (top.inj hEq ▸ hr) hp

private theorem nhds_top_eq (p : P) :
    𝓝 (top p : OrdinalSumLeft P X) = 𝓟 (upSet P X p) := by
  refine le_antisymm ?_ ?_
  · exact le_principal_iff.mpr ((isOpen_upSet p).mem_nhds (top_mem_upSet p))
  · intro s hs
    rcases mem_nhds_iff.mp hs with ⟨U, hUs, hUo, hpu⟩
    exact mem_principal.mpr ((upSet_subset_of_isOpen hUo hpu).trans hUs)

private theorem contractible_upSet (p : P) : ContractibleSpace (upSet P X p) := by
  let pt : upSet P X p := ⟨top p, top_mem_upSet p⟩
  refine SpecializationContractions.contractible_of_extremum pt (.inl fun z ↦ ?_)
  apply (subtype_specializes_iff _ _).mpr
  rcases z with ⟨x | q, hz⟩
  · exact base_specializes_top x p
  · rcases hz with ⟨_, hEq⟩ | ⟨r, hr, hEq⟩
    · nomatch hEq
    · exact (top_specializes_top_iff p q).mpr (top.inj hEq ▸ hr)

/-- `OrdinalSumLeft P X` is first countable iff `X` is. -/
theorem firstCountableTopology_iff :
    FirstCountableTopology (OrdinalSumLeft P X) ↔ FirstCountableTopology X := by
  constructor
  · intro _
    exact (openEmbedding (P := P)).isEmbedding.firstCountableTopology
  · intro _
    refine ⟨fun z ↦ ?_⟩
    cases z with
    | base x =>
      rw [← (openEmbedding (P := P)).map_nhds_eq x]
      infer_instance
    | top p =>
      rw [nhds_top_eq p]
      infer_instance

/-- For countable `P`, `OrdinalSumLeft P X` is second countable iff `X` is. -/
theorem secondCountableTopology_iff [Countable P] :
    SecondCountableTopology (OrdinalSumLeft P X) ↔ SecondCountableTopology X := by
  constructor
  · intro _
    exact (openEmbedding (P := P)).isEmbedding.secondCountableTopology
  · intro _
    obtain ⟨B, hBc, _, hBbasis⟩ := TopologicalSpace.exists_countable_basis X
    let S : Set (Set (OrdinalSumLeft P X)) :=
      (image (base (P := P)) '' B) ∪ range (upSet P X)
    refine ⟨⟨S, (hBc.image _).union (Set.countable_range _), ?_⟩⟩
    apply TopologicalSpace.ext_iff.mpr
    intro U
    constructor
    · intro hUo
      let _ := TopologicalSpace.generateFrom S
      have hgen_sub : ∀ V ∈ S, IsOpen[TopologicalSpace.generateFrom S] V :=
        fun V hV ↦ TopologicalSpace.isOpen_generateFrom_of_mem hV
      have hUeq : U = ⋃₀ {V ∈ S | V ⊆ U} := by
        ext z
        simp only [mem_sUnion, mem_ofPred_eq]
        constructor
        · intro hzU
          cases z with
          | base x =>
            obtain ⟨W, hWB, hxW, hWU⟩ := hBbasis.isOpen_iff.mp hUo.1 x hzU
            exact ⟨base '' W, ⟨Or.inl ⟨W, hWB, rfl⟩, image_subset_iff.mpr hWU⟩, ⟨x, hxW, rfl⟩⟩
          | top p =>
            exact ⟨upSet P X p, ⟨Or.inr ⟨p, rfl⟩, upSet_subset_of_isOpen hUo hzU⟩,
              top_mem_upSet p⟩
        · rintro ⟨V, ⟨_, hVU⟩, hzV⟩
          exact hVU hzV
      rw [hUeq]
      exact @isOpen_sUnion _ (TopologicalSpace.generateFrom S) _ fun V hV ↦ hgen_sub V hV.1
    · intro hgen
      induction hgen with
      | basic V hV =>
        rcases hV with ⟨W, hW, rfl⟩ | ⟨p, rfl⟩
        · exact (openEmbedding (P := P)).isOpenMap _ (hBbasis.isOpen hW)
        · exact isOpen_upSet p
      | univ => exact isOpen_univ
      | inter _ _ _ _ ih1 ih2 => exact ih1.inter ih2
      | sUnion _ _ ih => exact isOpen_sUnion ih

/-- For countable `P`, `OrdinalSumLeft P X` is separable iff `X` is. -/
theorem separableSpace_iff [Countable P] :
    SeparableSpace (OrdinalSumLeft P X) ↔ SeparableSpace X := by
  constructor
  · intro _
    obtain ⟨D, hDc, hDd⟩ := exists_countable_dense (OrdinalSumLeft P X)
    refine ⟨⟨base (P := P) ⁻¹' D, hDc.preimage fun _ _ h ↦ base.inj h, ?_⟩⟩
    rw [dense_iff_inter_open]
    intro U hU ⟨x, hx⟩
    obtain ⟨z, hzU, hzD⟩ := dense_iff_inter_open.mp hDd (base '' U)
      ((openEmbedding (P := P)).isOpenMap _ hU) ⟨base x, x, hx, rfl⟩
    rcases hzU with ⟨y, hyU, rfl⟩
    exact ⟨y, hyU, hzD⟩
  · intro _
    obtain ⟨D, hDc, hDd⟩ := exists_countable_dense X
    refine ⟨⟨range (top : P → OrdinalSumLeft P X) ∪ (base '' D),
      (Set.countable_range _).union (hDc.image _), ?_⟩⟩
    rw [dense_iff_inter_open]
    intro U hU ⟨z, hz⟩
    cases z with
    | top p => exact ⟨top p, hz, Or.inl ⟨p, rfl⟩⟩
    | base x =>
      obtain ⟨y, hyU, hyD⟩ := dense_iff_inter_open.mp hDd (base ⁻¹' U) hU.1 ⟨x, hz⟩
      exact ⟨base y, hyU, Or.inr ⟨y, hyD, rfl⟩⟩

/-- If `X` has an isolated point, then so does `OrdinalSumLeft P X`. -/
theorem hasIsolatedPoint_of [h : HasIsolatedPoint X] :
    HasIsolatedPoint (OrdinalSumLeft P X) := by
  obtain ⟨x, hx⟩ := h.exists_isOpen_singleton
  refine ⟨base x, ?_⟩
  simpa only [image_singleton] using (openEmbedding (P := P)).isOpenMap { x } hx

/-- For nonempty `X`, `OrdinalSumLeft P X` has an isolated point iff `X` does. -/
theorem hasIsolatedPoint_iff [Nonempty X] :
    HasIsolatedPoint (OrdinalSumLeft P X) ↔ HasIsolatedPoint X := by
  refine ⟨fun h ↦ ?_, fun _ ↦ hasIsolatedPoint_of⟩
  obtain ⟨z, hz⟩ := h.exists_isOpen_singleton
  cases z with
  | base x =>
    refine ⟨x, ?_⟩
    have heq : base (P := P) ⁻¹' ({base x} : Set (OrdinalSumLeft P X)) = {x} := by
      ext y; simp only [mem_preimage, mem_singleton_iff, base.injEq]
    rw [← heq]
    exact hz.1
  | top p =>
    exfalso
    obtain ⟨x⟩ := ‹Nonempty X›
    have hmem : base x ∈ ({top p} : Set (OrdinalSumLeft P X)) := hz.2.2 p rfl x
    simp only [mem_singleton_iff, reduceCtorEq] at hmem

/-- If `OrdinalSumLeft P X` is hyperconnected, then so is `X`. -/
theorem preirreducibleSpace_of [PreirreducibleSpace (OrdinalSumLeft P X)] :
    PreirreducibleSpace X := by
  refine ⟨fun U V hU hV ⟨x, _, hx⟩ ⟨y, _, hy⟩ ↦ ?_⟩
  obtain ⟨z, _, hzU, hzV⟩ := PreirreducibleSpace.isPreirreducible_univ
    (base (P := P) '' U) (base (P := P) '' V)
    ((openEmbedding (P := P)).isOpenMap _ hU) ((openEmbedding (P := P)).isOpenMap _ hV)
    ⟨base x, mem_univ _, x, hx, rfl⟩ ⟨base y, mem_univ _, y, hy, rfl⟩
  rcases hzU with ⟨w, hwU, rfl⟩
  rcases hzV with ⟨w', hw'V, hww'⟩
  exact ⟨w, mem_univ _, hwU, base.inj hww' ▸ hw'V⟩

/-- For nonempty `X`, `OrdinalSumLeft P X` is hyperconnected iff `X` is. -/
theorem preirreducibleSpace_iff [Nonempty X] :
    PreirreducibleSpace (OrdinalSumLeft P X) ↔ PreirreducibleSpace X := by
  refine ⟨fun _ ↦ preirreducibleSpace_of (P := P),
    fun _ ↦ ⟨fun U V hU hV ⟨u, _, hu⟩ ⟨v, _, hv⟩ ↦ ?_⟩⟩
  have hneU : (univ ∩ base ⁻¹' U).Nonempty := by
    cases u with
    | base x => exact ⟨x, mem_univ _, hu⟩
    | top p =>
      obtain ⟨x⟩ := ‹Nonempty X›
      exact ⟨x, mem_univ _, hU.2.2 p hu x⟩
  have hneV : (univ ∩ base ⁻¹' V).Nonempty := by
    cases v with
    | base x => exact ⟨x, mem_univ _, hv⟩
    | top p =>
      obtain ⟨x⟩ := ‹Nonempty X›
      exact ⟨x, mem_univ _, hV.2.2 p hv x⟩
  obtain ⟨x, _, hxU, hxV⟩ := PreirreducibleSpace.isPreirreducible_univ
    (base ⁻¹' U) (base ⁻¹' V) hU.1 hV.1 hneU hneV
  exact ⟨base x, mem_univ _, hxU, hxV⟩

/-- `OrdinalSumLeft P X` is locally connected iff `X` is. -/
theorem locallyConnectedSpace_iff :
    LocallyConnectedSpace (OrdinalSumLeft P X) ↔ LocallyConnectedSpace X := by
  constructor
  · intro _
    exact (openEmbedding (P := P)).locallyConnectedSpace
  · intro _
    refine locallyConnectedSpace_iff_subsets_isOpen_isConnected.mpr fun z U hU ↦ ?_
    rcases mem_nhds_iff.mp hU with ⟨V, hVU, hVo, hzV⟩
    cases z with
    | base x =>
      obtain ⟨W, hWV, hWo, hxW, hWc⟩ :=
        locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp inferInstance x (base ⁻¹' V)
          (hVo.1.mem_nhds hzV)
      exact ⟨base '' W, (image_subset_iff.mpr hWV).trans hVU,
        (openEmbedding (P := P)).isOpenMap _ hWo,
        ⟨x, hxW, rfl⟩, hWc.image _ openEmbedding.continuous.continuousOn⟩
    | top p =>
      have := contractible_upSet (P := P) (X := X) p
      have hconn : IsConnected (upSet P X p) :=
        isConnected_iff_connectedSpace.mpr inferInstance
      exact ⟨upSet P X p, (upSet_subset_of_isOpen hVo hzV).trans hVU, isOpen_upSet p,
        top_mem_upSet p, hconn⟩

/-- `OrdinalSumLeft P X` is locally path connected iff `X` is. -/
theorem locallyPathConnectedSpace_iff :
    LocallyPathConnectedSpace (OrdinalSumLeft P X) ↔ LocallyPathConnectedSpace X := by
  constructor
  · intro _
    refine ⟨fun x ↦ ⟨fun s ↦ ?_⟩⟩
    constructor
    · intro hs
      have hs' : base (P := P) '' s ∈ 𝓝 (base x) := by
        rw [← (openEmbedding (P := P)).map_nhds_eq x]
        exact Filter.image_mem_map hs
      have ht' : (base (P := P) '' s) ∩ range (base : X → OrdinalSumLeft P X) ∈ 𝓝 (base x) :=
        Filter.inter_mem hs' ((openEmbedding (P := P)).isOpen_range.mem_nhds ⟨x, rfl⟩)
      obtain ⟨U, ⟨hUn, hUpc⟩, hUt⟩ :=
        (LocallyPathConnectedSpace.path_connected_basis (base (P := P) x)).mem_iff.mp ht'
      refine ⟨base ⁻¹' U,
        ⟨(openEmbedding (P := P)).continuous.continuousAt.preimage_mem_nhds hUn, ?_⟩, ?_⟩
      · have hxU : base (P := P) x ∈ U := mem_of_mem_nhds hUn
        refine ⟨x, hxU, fun y hy ↦ ?_⟩
        obtain ⟨γ, hγ⟩ := hUpc.joinedIn (base x) hxU (base y) hy
        have hrange : ∀ τ, ∃ w : X, base (P := P) w = γ τ := fun τ ↦ (hUt (hγ τ)).2
        let γX : unitInterval → X := fun τ ↦ (hrange τ).choose
        have hγX_eq : (base (P := P) ∘ γX) = γ := funext fun τ ↦ (hrange τ).choose_spec
        have hγX_cont : Continuous γX := by
          rw [(openEmbedding (P := P)).isEmbedding.continuous_iff, hγX_eq]
          exact γ.continuous
        refine ⟨{
          toFun := γX
          continuous_toFun := hγX_cont
          source' := base.inj ((hrange 0).choose_spec.trans γ.source)
          target' := base.inj ((hrange 1).choose_spec.trans γ.target)
        }, fun τ ↦ ?_⟩
        change base (γX τ) ∈ U
        have : base (γX τ) = γ τ := congrFun hγX_eq τ
        rw [this]
        exact hγ τ
      · intro y hy
        obtain ⟨w, hws, hwy⟩ := (hUt hy).1
        exact base.inj hwy ▸ hws
    · rintro ⟨W, ⟨hWn, _⟩, hWs⟩
      exact Filter.mem_of_superset hWn hWs
  · intro _
    refine ⟨fun z ↦ ⟨fun s ↦ ?_⟩⟩
    cases z with
    | base x =>
      constructor
      · intro hs
        rcases mem_nhds_iff.mp hs with ⟨U, hUs, hUo, hxU⟩
        obtain ⟨W, ⟨hWn, hWpc⟩, hWU⟩ :=
          (LocallyPathConnectedSpace.path_connected_basis x).mem_iff.mp (hUo.1.mem_nhds hxU)
        refine ⟨base '' W, ⟨?_, hWpc.image' (openEmbedding (P := P)).continuous.continuousOn⟩,
          (image_subset_iff.mpr hWU).trans hUs⟩
        rw [← (openEmbedding (P := P)).map_nhds_eq x]
        exact Filter.image_mem_map hWn
      · rintro ⟨V, ⟨hVn, _⟩, hVs⟩
        exact Filter.mem_of_superset hVn hVs
    | top p =>
      have := contractible_upSet (P := P) (X := X) p
      have hpc : IsPathConnected (upSet P X p) :=
        isPathConnected_iff_pathConnectedSpace.mpr inferInstance
      constructor
      · intro hs
        rcases mem_nhds_iff.mp hs with ⟨U, hUs, hUo, hpU⟩
        exact ⟨upSet P X p, ⟨(isOpen_upSet p).mem_nhds (top_mem_upSet p), hpc⟩,
          (upSet_subset_of_isOpen hUo hpU).trans hUs⟩
      · rintro ⟨V, ⟨hVn, _⟩, hVs⟩
        exact Filter.mem_of_superset hVn hVs

/-- For nonempty `X`, `OrdinalSumLeft P X` is a Baire space iff `X` is. -/
theorem baireSpace_iff [Nonempty X] :
    BaireSpace (OrdinalSumLeft P X) ↔ BaireSpace X := by
  constructor
  · intro _
    refine ⟨fun U hUo hUd ↦ ?_⟩
    have hDo : ∀ n, IsOpen (base (P := P) '' U n) :=
      fun n ↦ (openEmbedding (P := P)).isOpenMap _ (hUo n)
    have hDd : ∀ n, Dense (base (P := P) '' U n) := fun n ↦ by
      rw [dense_iff_inter_open]
      intro W hW ⟨z, hz⟩
      have hneW : (base ⁻¹' W).Nonempty := by
        cases z with
        | base x => exact ⟨x, hz⟩
        | top p =>
          obtain ⟨x⟩ := ‹Nonempty X›
          exact ⟨x, hW.2.2 p hz x⟩
      obtain ⟨x, hxW, hxU⟩ := dense_iff_inter_open.mp (hUd n) (base ⁻¹' W) hW.1 hneW
      exact ⟨base x, hxW, ⟨x, hxU, rfl⟩⟩
    have hInter := BaireSpace.baire_property _ hDo hDd
    rw [dense_iff_inter_open]
    intro W hW ⟨x, hx⟩
    obtain ⟨z, hzW, hzI⟩ := dense_iff_inter_open.mp hInter (base (P := P) '' W)
      ((openEmbedding (P := P)).isOpenMap _ hW) ⟨base x, x, hx, rfl⟩
    rcases hzW with ⟨y, hyW, rfl⟩
    refine ⟨y, hyW, mem_iInter.mpr fun n ↦ ?_⟩
    rcases mem_iInter.mp hzI n with ⟨y', hy'U, hy'y⟩
    exact base.inj hy'y ▸ hy'U
  · intro _
    refine ⟨fun U hUo hUd ↦ ?_⟩
    have hDo : ∀ n, IsOpen (base (P := P) ⁻¹' U n) := fun n ↦ (hUo n).1
    have hDd : ∀ n, Dense (base (P := P) ⁻¹' U n) := fun n ↦ by
      rw [dense_iff_inter_open]
      intro W hW ⟨x, hx⟩
      obtain ⟨z, hzW, hzU⟩ := dense_iff_inter_open.mp (hUd n) (base (P := P) '' W)
        ((openEmbedding (P := P)).isOpenMap _ hW) ⟨base x, x, hx, rfl⟩
      rcases hzW with ⟨y, hyW, rfl⟩
      exact ⟨y, hyW, hzU⟩
    have hInter := BaireSpace.baire_property _ hDo hDd
    rw [dense_iff_inter_open]
    intro W hW ⟨z, hz⟩
    have hneW : (base ⁻¹' W).Nonempty := by
      cases z with
      | base x => exact ⟨x, hz⟩
      | top p =>
        obtain ⟨x⟩ := ‹Nonempty X›
        exact ⟨x, hW.2.2 p hz x⟩
    obtain ⟨x, hxW, hxI⟩ := dense_iff_inter_open.mp hInter (base ⁻¹' W) hW.1 hneW
    exact ⟨base x, hxW, mem_iInter.mpr fun n ↦ mem_iInter.mp hxI n⟩

end OrdinalSumLeft

/-! ### Disjoint union of posets -/

/-- The disjoint union of two posets, with elements of different summands incomparable. -/
inductive PosetSum (A B : Type*)
  /-- An element of the left summand `A`. -/
  | inl (a : A)
  /-- An element of the right summand `B`. -/
  | inr (b : B)
  deriving DecidableEq

namespace PosetSum

variable {A B : Type*}

/-- Underlying set equivalence `PosetSum A B ≃ A ⊕ B`. -/
def equivSum (A B : Type*) : PosetSum A B ≃ A ⊕ B where
  toFun
    | inl a => Sum.inl a
    | inr b => Sum.inr b
  invFun
    | Sum.inl a => inl a
    | Sum.inr b => inr b
  left_inv := by rintro (a | b) <;> rfl
  right_inv := by rintro (a | b) <;> rfl

instance [Finite A] [Finite B] : Finite (PosetSum A B) :=
  Finite.of_equiv (A ⊕ B) (equivSum A B).symm

instance [Countable A] [Countable B] : Countable (PosetSum A B) :=
  Countable.of_equiv (A ⊕ B) (equivSum A B).symm

instance [Nonempty A] : Nonempty (PosetSum A B) := ⟨inl (Classical.arbitrary A)⟩

instance [LE A] [LE B] : LE (PosetSum A B) where
  le
    | inl a₁, inl a₂ => a₁ ≤ a₂
    | inr b₁, inr b₂ => b₁ ≤ b₂
    | _, _ => False

@[simp] theorem inl_le_inl_iff [LE A] [LE B] {a₁ a₂ : A} :
    (inl a₁ : PosetSum A B) ≤ inl a₂ ↔ a₁ ≤ a₂ := Iff.rfl

@[simp] theorem inr_le_inr_iff [LE A] [LE B] {b₁ b₂ : B} :
    (inr b₁ : PosetSum A B) ≤ inr b₂ ↔ b₁ ≤ b₂ := Iff.rfl

@[simp] theorem not_inl_le_inr [LE A] [LE B] (a : A) (b : B) :
    ¬((inl a : PosetSum A B) ≤ inr b) := id

@[simp] theorem not_inr_le_inl [LE A] [LE B] (b : B) (a : A) :
    ¬((inr b : PosetSum A B) ≤ inl a) := id

instance [Preorder A] [Preorder B] : Preorder (PosetSum A B) where
  le_refl := by rintro (a | b) <;> exact le_rfl
  le_trans := by
    rintro (a₁ | b₁) (a₂ | b₂) (a₃ | b₃) h₁ h₂
    · exact le_trans h₁ h₂
    · exact h₂.elim
    · exact h₁.elim
    · exact h₁.elim
    · exact h₁.elim
    · exact h₁.elim
    · exact h₂.elim
    · exact le_trans h₁ h₂

instance [PartialOrder A] [PartialOrder B] : PartialOrder (PosetSum A B) where
  le_antisymm := by
    rintro (a₁ | b₁) (a₂ | b₂) h₁ h₂
    · exact congrArg inl (le_antisymm h₁ h₂)
    · exact h₁.elim
    · exact h₁.elim
    · exact congrArg inr (le_antisymm h₁ h₂)

/-- The minimal elements of `PosetSum A B` when `A` and `B` have least elements are `inl ⊥` and
`inr ⊥`. -/
theorem minimal_iff [PartialOrder A] [OrderBot A] [PartialOrder B] [OrderBot B]
    (p : PosetSum A B) :
    (∀ q : PosetSum A B, q ≤ p → q = p) ↔ p = inl ⊥ ∨ p = inr ⊥ := by
  cases p with
  | inl a =>
    constructor
    · intro h
      left
      exact (h (inl ⊥) bot_le).symm
    · rintro (h | h)
      · cases h
        rintro (a' | b') hle
        · exact congrArg inl (le_bot_iff.mp hle)
        · exact hle.elim
      · nomatch h
  | inr b =>
    constructor
    · intro h
      right
      exact (h (inr ⊥) bot_le).symm
    · rintro (h | h)
      · nomatch h
      · cases h
        rintro (a' | b') hle
        · exact hle.elim
        · exact congrArg inr (le_bot_iff.mp hle)

end PosetSum

/-! ### Decorated suspension `S_{A,B}(X)` -/

/-- The decorated suspension `S_{A,B}(X) = (A ⊔ B) ⋆ X` obtained by placing the disjoint union of
two pointed posets `A` and `B` below `X` in the specialization order. -/
abbrev DecoratedSuspension (A B X : Type*) := OrdinalSumLeft (PosetSum A B) X

namespace DecoratedSuspension

variable {A B : Type} {X : Type*}

/-! ### Programme B1: Specialization-order step homotopy `S_{A,B}(X) ≃ S(X)` -/

section Homotopy

variable [PartialOrder A] [OrderBot A] [PartialOrder B] [OrderBot B] [TopologicalSpace X]

omit [OrderBot A] [OrderBot B] in
/-- The continuous retraction `S_{A,B}(X) → S(X)` collapsing `A` to `pole false` and `B` to
`pole true`. -/
def retract : C(DecoratedSuspension A B X, TwoPoleExtension X) where
  toFun
    | .base x => .base x
    | .top (.inl _) => .pole false
    | .top (.inr _) => .pole true
  continuous_toFun := by
    refine continuous_def.mpr fun U hU ↦ ⟨?_, ?_, ?_⟩
    · exact hU.1
    · rintro (a₁ | b₁) (a₂ | b₂) hle hmem
      · exact hmem
      · exact hle.elim
      · exact hle.elim
      · exact hmem
    · rintro (a | b) hp x
      · exact hU.2 false hp x
      · exact hU.2 true hp x

/-- The continuous section `S(X) → S_{A,B}(X)` sending the two poles to `⊥_A` and `⊥_B`. -/
def incl : C(TwoPoleExtension X, DecoratedSuspension A B X) where
  toFun
    | .base x => .base x
    | .pole false => .top (.inl ⊥)
    | .pole true => .top (.inr ⊥)
  continuous_toFun := by
    refine continuous_def.mpr fun U hU ↦ ⟨hU.1, fun b hb x ↦ ?_⟩
    cases b with
    | false => exact hU.2.2 (.inl ⊥) hb x
    | true => exact hU.2.2 (.inr ⊥) hb x

omit [OrderBot A] [OrderBot B] in
@[simp] theorem retract_base (x : X) :
    retract (A := A) (B := B) (.base x) = .base x := rfl

omit [OrderBot A] [OrderBot B] in
@[simp] theorem retract_top_inl (a : A) :
    retract (A := A) (B := B) (X := X) (.top (.inl a)) = .pole false := rfl

omit [OrderBot A] [OrderBot B] in
@[simp] theorem retract_top_inr (b : B) :
    retract (A := A) (B := B) (X := X) (.top (.inr b)) = .pole true := rfl

@[simp] theorem incl_base (x : X) :
    incl (A := A) (B := B) (.base x) = .base x := rfl

@[simp] theorem incl_pole_false :
    incl (A := A) (B := B) (X := X) (.pole false) = .top (.inl ⊥) := rfl

@[simp] theorem incl_pole_true :
    incl (A := A) (B := B) (X := X) (.pole true) = .top (.inr ⊥) := rfl

/-- `retract ∘ incl = id`. -/
theorem retract_comp_incl :
    (retract (A := A) (B := B) (X := X)).comp incl = ContinuousMap.id _ := by
  ext z
  cases z with
  | base x => rfl
  | pole b => cases b <;> rfl

/-- Pointwise specialization inequality `z ⤳ incl (retract z)`. -/
theorem specializes_incl_comp_retract (z : DecoratedSuspension A B X) :
    z ⤳ incl (retract z) := by
  cases z with
  | base x => exact specializes_rfl
  | top p =>
    cases p with
    | inl a =>
      exact (OrdinalSumLeft.top_specializes_top_iff
        (PosetSum.inl (⊥ : A)) (PosetSum.inl a)).mpr bot_le
    | inr b =>
      exact (OrdinalSumLeft.top_specializes_top_iff
        (PosetSum.inr (⊥ : B)) (PosetSum.inr b)).mpr bot_le

/-- Explicit step homotopy `H : I × S_{A,B}(X) → S_{A,B}(X)` from `id` to `incl ∘ retract`,
stationary on `X ∪ {⊥_A, ⊥_B}`. -/
noncomputable def deformationHomotopy :
    ContinuousMap.Homotopy
      (ContinuousMap.id (DecoratedSuspension A B X))
      ((incl (A := A) (B := B) (X := X)).comp retract) := by
  classical
  let S : Set (unitInterval × DecoratedSuspension A B X) :=
    Prod.fst ⁻¹' ({1} : Set unitInterval)
  have hs : IsClosed S := isClosed_singleton.preimage continuous_fst
  exact
    { toFun := S.piecewise ((incl.comp retract) ∘ Prod.snd) Prod.snd
      continuous_toFun := hs.continuous_piecewise_of_specializes
        ((incl.comp retract).continuous.comp continuous_snd) continuous_snd
        (fun p ↦ specializes_incl_comp_retract p.2)
      map_zero_left := fun z ↦ by simp only [piecewise, mem_preimage, mem_singleton_iff,
          zero_ne_one, ↓reduceIte, ContinuousMap.id_apply, S]
      map_one_left := fun z ↦ by simp [S, Set.piecewise] }

/-- `deformationHomotopy` fixes every point of `X` for all `t ∈ unitInterval`. -/
theorem deformationHomotopy_base (t : unitInterval) (x : X) :
    deformationHomotopy (A := A) (B := B) (t, .base x) = .base x := by
  classical
  change Set.piecewise (Prod.fst ⁻¹' ({1} : Set unitInterval))
    (((incl (A := A) (B := B) (X := X)).comp retract) ∘ Prod.snd) Prod.snd (t, .base x) = .base x
  by_cases ht : t = 1 <;> simp [Set.piecewise, ht]

/-- `deformationHomotopy` fixes `⊥_A` for all `t ∈ unitInterval`. -/
theorem deformationHomotopy_bot_left (t : unitInterval) :
    deformationHomotopy (A := A) (B := B) (X := X) (t, .top (.inl ⊥)) = .top (.inl ⊥) := by
  classical
  change Set.piecewise (Prod.fst ⁻¹' ({1} : Set unitInterval))
    (((incl (A := A) (B := B) (X := X)).comp retract) ∘ Prod.snd) Prod.snd
    (t, .top (.inl ⊥)) = .top (.inl ⊥)
  by_cases ht : t = 1 <;> simp [Set.piecewise, ht]

/-- `deformationHomotopy` fixes `⊥_B` for all `t ∈ unitInterval`. -/
theorem deformationHomotopy_bot_right (t : unitInterval) :
    deformationHomotopy (A := A) (B := B) (X := X) (t, .top (.inr ⊥)) = .top (.inr ⊥) := by
  classical
  change Set.piecewise (Prod.fst ⁻¹' ({1} : Set unitInterval))
    (((incl (A := A) (B := B) (X := X)).comp retract) ∘ Prod.snd) Prod.snd
    (t, .top (.inr ⊥)) = .top (.inr ⊥)
  by_cases ht : t = 1 <;> simp [Set.piecewise, ht]

/-- Homotopy equivalence between the decorated suspension `S_{A,B}(X)` and the two-pole extension
`S(X)`. -/
noncomputable def homotopyEquivTwoPole :
    ContinuousMap.HomotopyEquiv (DecoratedSuspension A B X) (TwoPoleExtension X) where
  toFun := retract
  invFun := incl
  left_inv := ⟨deformationHomotopy.symm⟩
  right_inv := by rw [retract_comp_incl]

private theorem joined_incl_retract (u : DecoratedSuspension A B X) :
    Joined u (incl (retract u)) :=
  ⟨{ toFun := fun t ↦ deformationHomotopy (t, u)
     continuous_toFun :=
       deformationHomotopy.continuous.comp (continuous_id.prodMk continuous_const)
     source' := deformationHomotopy.map_zero_left u
     target' := deformationHomotopy.map_one_left u }⟩

/-- `DecoratedSuspension A B X` is path connected whenever `X` is nonempty. -/
theorem pathConnected [Nonempty X] : PathPreconnectedSpace (DecoratedSuspension A B X) := by
  have : PathPreconnectedSpace (TwoPoleExtension X) := TwoPoleExtension.pathConnected
  have : PathConnectedSpace (TwoPoleExtension X) := PathPreconnectedSpace.pathConnectedSpace
  refine ⟨fun u v ↦ ?_⟩
  have h1 : Joined u (incl (retract u)) := joined_incl_retract u
  have h2 : Joined v (incl (retract v)) := joined_incl_retract v
  have hm : Joined (incl (retract u)) (incl (retract v)) :=
    (PathConnectedSpace.joined (retract u) (retract v)).map
      (incl (A := A) (B := B) (X := X)).continuous
  exact (h1.trans hm).trans h2.symm

/-- `DecoratedSuspension A B X` is simply connected iff `X` is path connected. -/
theorem simplyConnectedSpace_iff_pathConnectedSpace :
    SimplyConnectedSpace (DecoratedSuspension A B X) ↔ PathConnectedSpace X :=
  (homotopyEquivTwoPole (A := A) (B := B) (X := X)).simplyConnectedSpace_iff.trans
    TwoPoleExtension.simplyConnectedSpace_iff_pathConnectedSpace

/-- For nonempty `X`, `DecoratedSuspension A B X` is simply connected iff `X` is path
preconnected. -/
theorem simplyConnectedSpace_iff [Nonempty X] :
    SimplyConnectedSpace (DecoratedSuspension A B X) ↔ PathPreconnectedSpace X :=
  (homotopyEquivTwoPole (A := A) (B := B) (X := X)).simplyConnectedSpace_iff.trans
    TwoPoleExtension.simplyConnectedSpace_iff

/-- `DecoratedSuspension A B X` has trivial first integral homology iff `X` is path
preconnected. -/
theorem trivialFirstHomologySpace_iff :
    TrivialFirstHomologySpace (DecoratedSuspension A B X) ↔ PathPreconnectedSpace X := by
  let e := homotopyEquivSingularHomologyEquiv ℤ
    (homotopyEquivTwoPole (A := A) (B := B) (X := X)) 1
  have h1 : TrivialFirstHomologySpace (DecoratedSuspension A B X) ↔
      TrivialFirstHomologySpace (TwoPoleExtension X) :=
    ⟨fun h ↦ ⟨have := h.out; e.symm.toEquiv.subsingleton⟩,
     fun h ↦ ⟨have := h.out; e.toEquiv.subsingleton⟩⟩
  exact h1.trans TwoPoleExtension.trivialFirstHomologySpace_iff

private theorem pathConnectedSpace_iff_twoPole :
    PathConnectedSpace (DecoratedSuspension A B X) ↔ PathConnectedSpace (TwoPoleExtension X) := by
  constructor
  · intro _
    have hsurj : Function.Surjective (retract (A := A) (B := B) (X := X)) := fun z ↦
      ⟨incl z, ContinuousMap.congr_fun (retract_comp_incl (A := A) (B := B) (X := X)) z⟩
    have huniv : (retract (A := A) (B := B) (X := X)) '' univ = univ := by
      rw [image_univ, hsurj.range_eq]
    rw [pathConnectedSpace_iff_univ, ← huniv]
    exact (pathConnectedSpace_iff_univ.mp inferInstance).image' retract.continuous.continuousOn
  · intro _
    refine ⟨⟨.top (.inl ⊥)⟩, fun u v ↦ ?_⟩
    have h1 : Joined u (incl (retract u)) := joined_incl_retract u
    have h2 : Joined v (incl (retract v)) := joined_incl_retract v
    have hm : Joined (incl (retract u)) (incl (retract v)) :=
      (PathConnectedSpace.joined (retract u) (retract v)).map
        (incl (A := A) (B := B) (X := X)).continuous
    exact (h1.trans hm).trans h2.symm

/-- `DecoratedSuspension A B X` is integrally acyclic iff `X` is. -/
theorem acyclicSpace_iff :
    AcyclicSpace (DecoratedSuspension A B X) ↔ AcyclicSpace X := by
  let he := homotopyEquivTwoPole (A := A) (B := B) (X := X)
  have h : AcyclicSpace (DecoratedSuspension A B X) ↔ AcyclicSpace (TwoPoleExtension X) := by
    constructor
    · intro hD
      refine ⟨pathConnectedSpace_iff_twoPole.mp hD.pathConnected, fun n hn ↦ ?_⟩
      have := hD.vanish n hn
      exact (homotopyEquivSingularHomologyEquiv ℤ he n).symm.toEquiv.subsingleton
    · intro hT
      refine ⟨pathConnectedSpace_iff_twoPole.mpr hT.pathConnected, fun n hn ↦ ?_⟩
      have := hT.vanish n hn
      exact (homotopyEquivSingularHomologyEquiv ℤ he n).toEquiv.subsingleton
  exact h.trans TwoPoleExtension.acyclicSpace_iff

/-- `DecoratedSuspension A B X` is rationally acyclic iff `X` is. -/
theorem rationallyAcyclicSpace_iff :
    RationallyAcyclicSpace (DecoratedSuspension A B X) ↔ RationallyAcyclicSpace X := by
  let he := homotopyEquivTwoPole (A := A) (B := B) (X := X)
  have h : RationallyAcyclicSpace (DecoratedSuspension A B X) ↔
      RationallyAcyclicSpace (TwoPoleExtension X) := by
    constructor
    · intro hD
      refine ⟨pathConnectedSpace_iff_twoPole.mp hD.pathConnected, fun n hn ↦ ?_⟩
      have := hD.vanish n hn
      exact (homotopyEquivSingularHomologyEquiv ℚ he n).symm.toEquiv.subsingleton
    · intro hT
      refine ⟨pathConnectedSpace_iff_twoPole.mpr hT.pathConnected, fun n hn ↦ ?_⟩
      have := hT.vanish n hn
      exact (homotopyEquivSingularHomologyEquiv ℚ he n).toEquiv.subsingleton
  exact h.trans TwoPoleExtension.rationallyAcyclicSpace_iff

/-- `DecoratedSuspension A B X` has torsion-free integral homology iff `X` does. -/
theorem torsionFreeHomologySpace_iff :
    TorsionFreeHomologySpace (DecoratedSuspension A B X) ↔ TorsionFreeHomologySpace X := by
  let he := homotopyEquivTwoPole (A := A) (B := B) (X := X)
  have h : TorsionFreeHomologySpace (DecoratedSuspension A B X) ↔
      TorsionFreeHomologySpace (TwoPoleExtension X) := by
    constructor
    · intro hD
      refine ⟨fun n x k hk hx ↦ ?_⟩
      let e := (homotopyEquivSingularHomologyEquiv ℤ he n).symm
      apply e.injective
      rw [map_zero]
      exact hD.out n (e x) k hk (by rw [← map_nsmul, hx, map_zero])
    · intro hT
      refine ⟨fun n x k hk hx ↦ ?_⟩
      let e := homotopyEquivSingularHomologyEquiv ℤ he n
      apply e.injective
      rw [map_zero]
      exact hT.out n (e x) k hk (by rw [← map_nsmul, hx, map_zero])
  exact h.trans TwoPoleExtension.torsionFreeHomologySpace_iff

/-- `DecoratedSuspension A B X` has finitely generated total homology iff `X` does. -/
theorem finitelyGeneratedHomologySpace_iff :
    FinitelyGeneratedHomologySpace (DecoratedSuspension A B X) ↔
      FinitelyGeneratedHomologySpace X := by
  let he := homotopyEquivTwoPole (A := A) (B := B) (X := X)
  have h : FinitelyGeneratedHomologySpace (DecoratedSuspension A B X) ↔
      FinitelyGeneratedHomologySpace (TwoPoleExtension X) := by
    constructor
    · intro hD
      obtain ⟨N, hN⟩ := hD.bounded
      refine ⟨⟨N, fun n hn ↦ ?_⟩, fun n ↦ ?_⟩
      · have := hN n hn
        exact (homotopyEquivSingularHomologyEquiv ℤ he n).symm.toEquiv.subsingleton
      · have := hD.fg n
        exact Module.Finite.equiv (homotopyEquivSingularHomologyEquiv ℤ he n)
    · intro hT
      obtain ⟨N, hN⟩ := hT.bounded
      refine ⟨⟨N, fun n hn ↦ ?_⟩, fun n ↦ ?_⟩
      · have := hN n hn
        exact (homotopyEquivSingularHomologyEquiv ℤ he n).toEquiv.subsingleton
      · have := hT.fg n
        exact Module.Finite.equiv (homotopyEquivSingularHomologyEquiv ℤ he n).symm
  exact h.trans TwoPoleExtension.finitelyGeneratedHomologySpace_iff

/-- If `X` has Euler characteristic zero, then `DecoratedSuspension A B X` does not. -/
theorem not_eulerCharacteristicZeroSpace [EulerCharacteristicZeroSpace X] :
    ¬EulerCharacteristicZeroSpace (DecoratedSuspension A B X) := by
  intro hD
  let he := homotopyEquivTwoPole (A := A) (B := B) (X := X)
  obtain ⟨N, hvan, hfin, hsum⟩ := hD.out
  have hT : EulerCharacteristicZeroSpace (TwoPoleExtension X) := by
    refine ⟨N, fun n hn ↦ ?_, fun n ↦ ?_, ?_⟩
    · have := hvan n hn
      exact (homotopyEquivSingularHomologyEquiv ℚ he n).symm.toEquiv.subsingleton
    · have := hfin n
      exact Module.Finite.equiv (homotopyEquivSingularHomologyEquiv ℚ he n)
    · convert hsum using 2 with n
      rw [(homotopyEquivSingularHomologyEquiv ℚ he n).finrank_eq]
  exact TwoPoleExtension.not_eulerCharacteristicZeroSpace hT

end Homotopy

/-! ### Programme B2: Intrinsic identification and autohomeomorphism group -/

section HomeoGroup

variable [PartialOrder A] [OrderBot A] [PartialOrder B] [OrderBot B] [TopologicalSpace X]

/-- The closed points of `DecoratedSuspension A B X` are precisely `⊥_A` and `⊥_B`. -/
theorem isClosed_singleton_iff (z : DecoratedSuspension A B X) :
    IsClosed ({z} : Set (DecoratedSuspension A B X)) ↔
      z = .top (.inl ⊥) ∨ z = .top (.inr ⊥) := by
  cases z with
  | base x =>
    have : Nonempty (PosetSum A B) := ⟨.inl ⊥⟩
    simp only [OrdinalSumLeft.not_isClosed_singleton_base x, reduceCtorEq, or_self]
  | top p =>
    rw [OrdinalSumLeft.isClosed_singleton_top_iff, PosetSum.minimal_iff]
    simp only [OrdinalSumLeft.top.injEq]

/-- The base subspace `X` is intrinsically characterized as the set of points specializing to both
closed points `⊥_A` and `⊥_B`. -/
theorem mem_range_base_iff (z : DecoratedSuspension A B X) :
    (∃ x : X, z = .base x) ↔
      (z ⤳ (.top (.inl ⊥) : DecoratedSuspension A B X) ∧
        z ⤳ (.top (.inr ⊥) : DecoratedSuspension A B X)) := by
  cases z with
  | base x =>
    exact ⟨fun _ ↦ ⟨OrdinalSumLeft.base_specializes_top x _,
      OrdinalSumLeft.base_specializes_top x _⟩, fun _ ↦ ⟨x, rfl⟩⟩
  | top p =>
    constructor
    · rintro ⟨x, hEq⟩
      nomatch hEq
    · rintro ⟨h1, h2⟩
      exfalso
      cases p with
      | inl a =>
        exact PosetSum.not_inr_le_inl ⊥ a ((OrdinalSumLeft.top_specializes_top_iff _ _).mp h2)
      | inr b =>
        exact PosetSum.not_inl_le_inr ⊥ b ((OrdinalSumLeft.top_specializes_top_iff _ _).mp h1)

omit [OrderBot A] [OrderBot B] in
/-- Combine an autohomeomorphism of `X` and an order automorphism of `PosetSum A B` into an
autohomeomorphism of `DecoratedSuspension A B X`. -/
def combine (f : X ≃ₜ X) (φ : PosetSum A B ≃o PosetSum A B) :
    DecoratedSuspension A B X ≃ₜ DecoratedSuspension A B X where
  toFun
    | .base x => .base (f x)
    | .top p => .top (φ p)
  invFun
    | .base x => .base (f.symm x)
    | .top p => .top (φ.symm p)
  left_inv := by rintro (x | p) <;> simp
  right_inv := by rintro (x | p) <;> simp
  continuous_toFun := continuous_def.mpr fun U hU ↦
    ⟨by
      have heq : OrdinalSumLeft.base ⁻¹'
          ((fun z : DecoratedSuspension A B X ↦ match z with
            | .base x => .base (f x) | .top p => .top (φ p)) ⁻¹' U) =
          f ⁻¹' (OrdinalSumLeft.base ⁻¹' U) := rfl
      rw [heq]
      exact hU.1.preimage f.continuous,
     fun p q hpq hp ↦ hU.2.1 (φ.monotone hpq) hp,
     fun p hp x ↦ hU.2.2 (φ p) hp (f x)⟩
  continuous_invFun := continuous_def.mpr fun U hU ↦
    ⟨by
      have heq : OrdinalSumLeft.base ⁻¹'
          ((fun z : DecoratedSuspension A B X ↦ match z with
            | .base x => .base (f.symm x) | .top p => .top (φ.symm p)) ⁻¹' U) =
          f.symm ⁻¹' (OrdinalSumLeft.base ⁻¹' U) := rfl
      rw [heq]
      exact hU.1.preimage f.symm.continuous,
     fun p q hpq hp ↦ hU.2.1 (φ.symm.monotone hpq) hp,
     fun p hp x ↦ hU.2.2 (φ.symm p) hp (f.symm x)⟩

omit [OrderBot A] [OrderBot B] in
@[simp] theorem combine_base (f : X ≃ₜ X) (φ : PosetSum A B ≃o PosetSum A B) (x : X) :
    combine f φ (.base x) = .base (f x) := rfl

omit [OrderBot A] [OrderBot B] in
@[simp] theorem combine_top (f : X ≃ₜ X) (φ : PosetSum A B ≃o PosetSum A B) (p : PosetSum A B) :
    combine f φ (.top p) = .top (φ p) := rfl

omit [OrderBot A] [OrderBot B] in
theorem combine_refl :
    combine (Homeomorph.refl X) (OrderIso.refl (PosetSum A B)) = Homeomorph.refl _ := by
  ext z
  cases z <;> rfl

omit [OrderBot A] [OrderBot B] in
theorem combine_trans (f₁ f₂ : X ≃ₜ X) (φ₁ φ₂ : PosetSum A B ≃o PosetSum A B) :
    (combine f₁ φ₁).trans (combine f₂ φ₂) = combine (f₁.trans f₂) (φ₁.trans φ₂) := by
  ext z
  cases z <;> rfl

omit [OrderBot A] [OrderBot B] in
theorem combine_symm (f : X ≃ₜ X) (φ : PosetSum A B ≃o PosetSum A B) :
    (combine f φ).symm = combine f.symm φ.symm := by
  ext z
  cases z <;> rfl

/-- Every autohomeomorphism of `DecoratedSuspension A B X` preserves the pair `{⊥_A, ⊥_B}` of
closed points. -/
theorem homeo_maps_closed_pair
    (h : DecoratedSuspension A B X ≃ₜ DecoratedSuspension A B X) :
    (h (.top (.inl ⊥)) = .top (.inl ⊥) ∧ h (.top (.inr ⊥)) = .top (.inr ⊥)) ∨
    (h (.top (.inl ⊥)) = .top (.inr ⊥) ∧ h (.top (.inr ⊥)) = .top (.inl ⊥)) := by
  have hc1 : IsClosed ({h (.top (.inl ⊥))} : Set (DecoratedSuspension A B X)) := by
    have : h '' ({.top (.inl ⊥)} : Set _) = {h (.top (.inl ⊥))} := image_singleton
    rw [← this]
    exact h.isClosedMap _ ((isClosed_singleton_iff _).mpr (Or.inl rfl))
  have hc2 : IsClosed ({h (.top (.inr ⊥))} : Set (DecoratedSuspension A B X)) := by
    have : h '' ({.top (.inr ⊥)} : Set _) = {h (.top (.inr ⊥))} := image_singleton
    rw [← this]
    exact h.isClosedMap _ ((isClosed_singleton_iff _).mpr (Or.inr rfl))
  rcases (isClosed_singleton_iff _).mp hc1 with h1 | h1 <;>
    rcases (isClosed_singleton_iff _).mp hc2 with h2 | h2
  · exfalso
    have hbad := OrdinalSumLeft.top.inj (h.injective (h1.trans h2.symm))
    nomatch hbad
  · exact Or.inl ⟨h1, h2⟩
  · exact Or.inr ⟨h1, h2⟩
  · exfalso
    have hbad := OrdinalSumLeft.top.inj (h.injective (h1.trans h2.symm))
    nomatch hbad

/-- Every autohomeomorphism of `DecoratedSuspension A B X` maps base points to base points. -/
theorem homeo_maps_base (h : DecoratedSuspension A B X ≃ₜ DecoratedSuspension A B X)
    (x : X) : ∃ y : X, h (.base x) = .base y := by
  rw [mem_range_base_iff]
  have hs1 : h (.base x) ⤳ h (.top (.inl ⊥)) :=
    (OrdinalSumLeft.base_specializes_top x _).map h.continuous
  have hs2 : h (.base x) ⤳ h (.top (.inr ⊥)) :=
    (OrdinalSumLeft.base_specializes_top x _).map h.continuous
  rcases homeo_maps_closed_pair h with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · rw [h1] at hs1; rw [h2] at hs2; exact ⟨hs1, hs2⟩
  · rw [h1] at hs1; rw [h2] at hs2; exact ⟨hs2, hs1⟩

/-- Every autohomeomorphism of `DecoratedSuspension A B X` maps top points to top points. -/
theorem homeo_maps_top (h : DecoratedSuspension A B X ≃ₜ DecoratedSuspension A B X)
    (p : PosetSum A B) : ∃ q : PosetSum A B, h (.top p) = .top q := by
  cases hz : h (.top p) with
  | top q => exact ⟨q, rfl⟩
  | base y =>
    exfalso
    obtain ⟨x, hx⟩ := homeo_maps_base h.symm y
    have h1 : (OrdinalSumLeft.top p : DecoratedSuspension A B X) = .base x := by
      calc .top p = h.symm (h (.top p)) := (h.symm_apply_apply _).symm
        _ = h.symm (.base y) := by rw [hz]
        _ = .base x := hx
    nomatch h1

/-- Extract the induced autohomeomorphism of `X` from an autohomeomorphism of
`DecoratedSuspension A B X`. -/
noncomputable def restrictBase
    (h : DecoratedSuspension A B X ≃ₜ DecoratedSuspension A B X) : X ≃ₜ X where
  toFun x := (homeo_maps_base h x).choose
  invFun y := (homeo_maps_base h.symm y).choose
  left_inv x := by
    have h1 := (homeo_maps_base h x).choose_spec
    have h2 := (homeo_maps_base h.symm ((homeo_maps_base h x).choose)).choose_spec
    have h3 : (OrdinalSumLeft.base x : DecoratedSuspension A B X) =
        .base ((homeo_maps_base h.symm ((homeo_maps_base h x).choose)).choose) := by
      rw [← h2, ← h1, h.symm_apply_apply]
    exact (OrdinalSumLeft.base.inj h3).symm
  right_inv y := by
    have h1 := (homeo_maps_base h.symm y).choose_spec
    have h2 := (homeo_maps_base h ((homeo_maps_base h.symm y).choose)).choose_spec
    have h3 : (OrdinalSumLeft.base y : DecoratedSuspension A B X) =
        .base ((homeo_maps_base h ((homeo_maps_base h.symm y).choose)).choose) := by
      rw [← h2, ← h1, h.apply_symm_apply]
    exact (OrdinalSumLeft.base.inj h3).symm
  continuous_toFun := by
    rw [(OrdinalSumLeft.openEmbedding (P := PosetSum A B)).isEmbedding.continuous_iff]
    have heq : (OrdinalSumLeft.base (P := PosetSum A B) ∘
        fun x ↦ (homeo_maps_base h x).choose) =
        h ∘ OrdinalSumLeft.base := funext fun x ↦ (homeo_maps_base h x).choose_spec.symm
    rw [heq]
    exact h.continuous.comp (OrdinalSumLeft.openEmbedding (P := PosetSum A B)).continuous
  continuous_invFun := by
    rw [(OrdinalSumLeft.openEmbedding (P := PosetSum A B)).isEmbedding.continuous_iff]
    have heq : (OrdinalSumLeft.base (P := PosetSum A B) ∘
        fun y ↦ (homeo_maps_base h.symm y).choose) =
        h.symm ∘ OrdinalSumLeft.base := funext fun y ↦ (homeo_maps_base h.symm y).choose_spec.symm
    rw [heq]
    exact h.symm.continuous.comp (OrdinalSumLeft.openEmbedding (P := PosetSum A B)).continuous

/-- Extract the induced order automorphism of `PosetSum A B` from an autohomeomorphism of
`DecoratedSuspension A B X`. -/
noncomputable def restrictTop
    (h : DecoratedSuspension A B X ≃ₜ DecoratedSuspension A B X) :
    PosetSum A B ≃o PosetSum A B where
  toFun p := (homeo_maps_top h p).choose
  invFun q := (homeo_maps_top h.symm q).choose
  left_inv p := by
    have h1 := (homeo_maps_top h p).choose_spec
    have h2 := (homeo_maps_top h.symm ((homeo_maps_top h p).choose)).choose_spec
    have h3 : (OrdinalSumLeft.top p : DecoratedSuspension A B X) =
        .top ((homeo_maps_top h.symm ((homeo_maps_top h p).choose)).choose) := by
      rw [← h2, ← h1, h.symm_apply_apply]
    exact (OrdinalSumLeft.top.inj h3).symm
  right_inv q := by
    have h1 := (homeo_maps_top h.symm q).choose_spec
    have h2 := (homeo_maps_top h ((homeo_maps_top h.symm q).choose)).choose_spec
    have h3 : (OrdinalSumLeft.top q : DecoratedSuspension A B X) =
        .top ((homeo_maps_top h ((homeo_maps_top h.symm q).choose)).choose) := by
      rw [← h2, ← h1, h.apply_symm_apply]
    exact (OrdinalSumLeft.top.inj h3).symm
  map_rel_iff' := by
    intro p q
    change (homeo_maps_top h p).choose ≤ (homeo_maps_top h q).choose ↔ p ≤ q
    rw [← OrdinalSumLeft.top_specializes_top_iff (X := X),
      ← OrdinalSumLeft.top_specializes_top_iff (X := X),
      ← (homeo_maps_top h p).choose_spec, ← (homeo_maps_top h q).choose_spec]
    exact ⟨fun hs ↦ by simpa using hs.map h.symm.continuous, fun hs ↦ hs.map h.continuous⟩

/-- Decomposition of the autohomeomorphism group of `DecoratedSuspension A B X` as
`Homeo(X) × OrderIso(PosetSum A B)`. -/
noncomputable def homeoEquiv :
    (DecoratedSuspension A B X ≃ₜ DecoratedSuspension A B X) ≃
      (X ≃ₜ X) × (PosetSum A B ≃o PosetSum A B) where
  toFun h := (restrictBase h, restrictTop h)
  invFun p := combine p.1 p.2
  left_inv h := by
    ext z
    cases z with
    | base x =>
      change OrdinalSumLeft.base ((homeo_maps_base h x).choose) = h (.base x)
      exact (homeo_maps_base h x).choose_spec.symm
    | top p =>
      change OrdinalSumLeft.top ((homeo_maps_top h p).choose) = h (.top p)
      exact (homeo_maps_top h p).choose_spec.symm
  right_inv p := by
    rcases p with ⟨f, φ⟩
    ext x
    · change (homeo_maps_base (combine f φ) x).choose = f x
      exact OrdinalSumLeft.base.inj (homeo_maps_base (combine f φ) x).choose_spec.symm
    · change (homeo_maps_top (combine f φ) x).choose = φ x
      exact OrdinalSumLeft.top.inj (homeo_maps_top (combine f φ) x).choose_spec.symm

theorem homeoEquiv_symm_apply (p : (X ≃ₜ X) × (PosetSum A B ≃o PosetSum A B)) :
    homeoEquiv.symm p = combine p.1 p.2 := rfl

theorem homeoEquiv_trans (h₁ h₂ : DecoratedSuspension A B X ≃ₜ DecoratedSuspension A B X) :
    homeoEquiv (h₁.trans h₂) =
      ((homeoEquiv h₁).1.trans (homeoEquiv h₂).1, (homeoEquiv h₁).2.trans (homeoEquiv h₂).2) := by
  apply homeoEquiv.symm.injective
  rw [Equiv.symm_apply_apply, homeoEquiv_symm_apply, ← combine_trans]
  have h1 : combine (homeoEquiv h₁).1 (homeoEquiv h₁).2 = h₁ := homeoEquiv.symm_apply_apply h₁
  have h2 : combine (homeoEquiv h₂).1 (homeoEquiv h₂).2 = h₂ := homeoEquiv.symm_apply_apply h₂
  rw [h1, h2]

omit [OrderBot A] [OrderBot B] in
private theorem combine_iterate_base (f : X ≃ₜ X) (φ : PosetSum A B ≃o PosetSum A B)
    (n : ℕ) (x : X) :
    (combine f φ : DecoratedSuspension A B X → DecoratedSuspension A B X)^[n] (.base x) =
      .base ((f : X → X)^[n] x) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [Function.iterate_succ_apply', Function.iterate_succ_apply', ih]
    rfl

omit [OrderBot A] [OrderBot B] in
private theorem combine_iterate_top (f : X ≃ₜ X) (φ : PosetSum A B ≃o PosetSum A B)
    (n : ℕ) (p : PosetSum A B) :
    (combine f φ : DecoratedSuspension A B X → DecoratedSuspension A B X)^[n] (.top p) =
      .top ((φ : PosetSum A B → PosetSum A B)^[n] p) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [Function.iterate_succ_apply', Function.iterate_succ_apply', ih]
    rfl

/-- For finite `A, B`, `DecoratedSuspension A B X` has a finite homeomorphism group iff `X`
does. -/
theorem finiteHomeomorphismGroup_iff [Finite A] [Finite B] :
    FiniteHomeomorphismGroup (DecoratedSuspension A B X) ↔ FiniteHomeomorphismGroup X := by
  have : Finite (PosetSum A B ≃o PosetSum A B) :=
    Finite.of_injective (fun φ : PosetSum A B ≃o PosetSum A B ↦ (φ : PosetSum A B → PosetSum A B))
      fun _ _ h ↦ OrderIso.ext h
  constructor
  · intro h
    have : Finite ((X ≃ₜ X) × (PosetSum A B ≃o PosetSum A B)) :=
      @Finite.of_equiv _ _ h.out homeoEquiv
    exact ⟨Finite.of_injective (fun f : X ≃ₜ X ↦ (f, OrderIso.refl (PosetSum A B)))
      fun _ _ h ↦ (Prod.mk.inj h).1⟩
  · intro h
    have := h.out
    exact ⟨Finite.of_equiv _ homeoEquiv.symm⟩

/-- For finite `A, B`, `DecoratedSuspension A B X` has a countable homeomorphism group iff `X`
does. -/
theorem countableHomeomorphismGroup_iff [Finite A] [Finite B] :
    CountableHomeomorphismGroup (DecoratedSuspension A B X) ↔ CountableHomeomorphismGroup X := by
  have : Finite (PosetSum A B ≃o PosetSum A B) :=
    Finite.of_injective (fun φ : PosetSum A B ≃o PosetSum A B ↦ (φ : PosetSum A B → PosetSum A B))
      fun _ _ h ↦ OrderIso.ext h
  constructor
  · intro h
    have : Countable ((X ≃ₜ X) × (PosetSum A B ≃o PosetSum A B)) :=
      @Countable.of_equiv _ _ h.out homeoEquiv
    exact ⟨Function.Injective.countable
      (f := fun f : X ≃ₜ X ↦ (f, OrderIso.refl (PosetSum A B)))
      fun _ _ h ↦ (Prod.mk.inj h).1⟩
  · intro h
    have := h.out
    exact ⟨Countable.of_equiv _ homeoEquiv.symm⟩

/-- For finite `A, B`, `DecoratedSuspension A B X` has a torsion homeomorphism group iff `X`
does. -/
theorem torsionHomeomorphismGroup_iff [Finite A] [Finite B] :
    TorsionHomeomorphismGroup (DecoratedSuspension A B X) ↔ TorsionHomeomorphismGroup X := by
  constructor
  · intro _
    refine ⟨fun f ↦ ?_⟩
    obtain ⟨n, hn, hfn⟩ :=
      TorsionHomeomorphismGroup.out (combine f (OrderIso.refl (PosetSum A B)))
    refine ⟨n, hn, funext fun x ↦ ?_⟩
    have hx := congrFun hfn (.base x)
    rw [combine_iterate_base] at hx
    exact OrdinalSumLeft.base.inj hx
  · intro _
    refine ⟨fun h ↦ ?_⟩
    set f := (homeoEquiv h).1
    set φ := (homeoEquiv h).2
    have hEq : h = combine f φ := (homeoEquiv.symm_apply_apply h).symm
    obtain ⟨n, hn, hfn⟩ := TorsionHomeomorphismGroup.out f
    let _ : Fintype (PosetSum A B) := Fintype.ofFinite _
    let σ : Equiv.Perm (PosetSum A B) := φ.toEquiv
    have hpos : 0 < orderOf σ := orderOf_pos σ
    let m : ℕ := orderOf σ
    have hφm : (φ : PosetSum A B → PosetSum A B)^[m] = id := by
      have hpow : σ ^ m = 1 := pow_orderOf_eq_one σ
      funext p
      have : (σ ^ m) p = p := by rw [hpow]; rfl
      simpa [σ, Equiv.Perm.coe_pow] using this
    refine ⟨m * n, Nat.mul_pos hpos hn, funext fun z ↦ ?_⟩
    rw [hEq]
    cases z with
    | base x =>
      rw [combine_iterate_base, mul_comm, Function.iterate_mul, hfn]
      simp only [iterate_id, id_eq]
    | top p =>
      rw [combine_iterate_top, Function.iterate_mul, hφm]
      simp only [iterate_id, id_eq]

/-- For finite `A, B`, `DecoratedSuspension A B X` has finitely many homeomorphism orbits iff `X`
does. -/
theorem finitelyManyOrbitsSpace_iff [Finite A] [Finite B] :
    FinitelyManyOrbitsSpace (DecoratedSuspension A B X) ↔ FinitelyManyOrbitsSpace X := by
  rw [finitelyManyOrbitsSpace_iff_exists_finite_set, finitelyManyOrbitsSpace_iff_exists_finite_set]
  constructor
  · rintro ⟨S, hSf, hScov⟩
    refine ⟨OrdinalSumLeft.base ⁻¹' S,
      hSf.preimage (show Function.Injective (OrdinalSumLeft.base (P := PosetSum A B)) from
        fun _ _ h ↦ OrdinalSumLeft.base.inj h).injOn, fun x ↦ ?_⟩
    obtain ⟨s, hsS, h, hhs⟩ := hScov (.base x)
    cases s with
    | top p =>
      exfalso
      obtain ⟨q, hq⟩ := homeo_maps_top h p
      rw [hq] at hhs
      nomatch hhs
    | base a =>
      refine ⟨a, hsS, (homeoEquiv h).1, OrdinalSumLeft.base.inj (P := PosetSum A B) ?_⟩
      have hEq : h = combine (homeoEquiv h).1 (homeoEquiv h).2 :=
        (homeoEquiv.symm_apply_apply h).symm
      rw [hEq, combine_base] at hhs
      exact hhs
  · rintro ⟨S, hSf, hScov⟩
    refine ⟨(range (OrdinalSumLeft.top : PosetSum A B → DecoratedSuspension A B X)) ∪
        (OrdinalSumLeft.base '' S),
      (Set.finite_range _).union (hSf.image _), fun z ↦ ?_⟩
    cases z with
    | top p =>
      exact ⟨.top p, Or.inl ⟨p, rfl⟩, Homeomorph.refl _, rfl⟩
    | base x =>
      obtain ⟨a, haS, f, hfa⟩ := hScov x
      exact ⟨.base a, Or.inr ⟨a, haS, rfl⟩, combine f (OrderIso.refl _), by simp [hfa]⟩

/-- For nonempty `X`, `DecoratedSuspension A B X` is not homogeneous. -/
theorem not_homogeneousSpace [Nonempty X] :
    ¬HomogeneousSpace (DecoratedSuspension A B X) := by
  intro _
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨h, hh⟩ := HomogeneousSpace.out
    (.top (.inl ⊥) : DecoratedSuspension A B X) (.base x)
  obtain ⟨q, hq⟩ := homeo_maps_top h (.inl ⊥)
  rw [hq] at hh
  nomatch hh

/-- For nonempty `X`, `DecoratedSuspension A B X` does not have open homeomorphism orbits. -/
theorem not_openOrbitsSpace [Nonempty X] :
    ¬OpenOrbitsSpace (DecoratedSuspension A B X) := by
  intro _
  obtain ⟨x⟩ := ‹Nonempty X›
  have hopen := OpenOrbitsSpace.out (.top (.inl ⊥) : DecoratedSuspension A B X)
  have hmem : (.top (.inl ⊥) : DecoratedSuspension A B X) ∈
      {y : DecoratedSuspension A B X |
        ∃ h : DecoratedSuspension A B X ≃ₜ DecoratedSuspension A B X, h (.top (.inl ⊥)) = y} :=
    ⟨Homeomorph.refl _, rfl⟩
  obtain ⟨h, hh⟩ := hopen.2.2 (.inl ⊥) hmem x
  obtain ⟨q, hq⟩ := homeo_maps_top h (.inl ⊥)
  rw [hq] at hh
  nomatch hh

omit [OrderBot B] in
/-- For nonempty `X`, `DecoratedSuspension A B X` is not `T₁`. -/
theorem not_t1Space [Nonempty X] : ¬T1Space (DecoratedSuspension A B X) := by
  intro _
  obtain ⟨x⟩ := ‹Nonempty X›
  have : Nonempty (PosetSum A B) := ⟨.inl ⊥⟩
  exact OrdinalSumLeft.not_isClosed_singleton_base x
    (isClosed_singleton (x := (OrdinalSumLeft.base x : DecoratedSuspension A B X)))

/-- No decorated suspension is ultraconnected, because `⊥_A` and `⊥_B` are disjoint closed
points. -/
theorem not_ultraconnectedSpace : ¬UltraconnectedSpace (DecoratedSuspension A B X) := by
  intro _
  obtain ⟨z, hz1, hz2⟩ :=
    UltraconnectedSpace.closure_inter_closure_nonempty
      (.top (.inl ⊥) : DecoratedSuspension A B X) (.top (.inr ⊥))
  have hc1 : IsClosed ({.top (.inl ⊥)} : Set (DecoratedSuspension A B X)) :=
    (isClosed_singleton_iff _).mpr (Or.inl rfl)
  have hc2 : IsClosed ({.top (.inr ⊥)} : Set (DecoratedSuspension A B X)) :=
    (isClosed_singleton_iff _).mpr (Or.inr rfl)
  rw [hc1.closure_eq, mem_singleton_iff] at hz1
  rw [hc2.closure_eq, mem_singleton_iff] at hz2
  have hbad := OrdinalSumLeft.top.inj (hz1.symm.trans hz2)
  nomatch hbad

/-- Every open cover of `DecoratedSuspension A B X` has a subcover of size at most two. -/
theorem pair_subcover {ι : Type*} (U : ι → Set (DecoratedSuspension A B X))
    (ho : ∀ i, IsOpen (U i)) (hc : (⋃ i, U i) = univ) :
    ∃ i j, U i ∪ U j = univ := by
  obtain ⟨i, hi⟩ := mem_iUnion.mp
    (hc.symm ▸ mem_univ (OrdinalSumLeft.top (PosetSum.inl ⊥) : DecoratedSuspension A B X) :
      (OrdinalSumLeft.top (PosetSum.inl ⊥) : DecoratedSuspension A B X) ∈ ⋃ i, U i)
  obtain ⟨j, hj⟩ := mem_iUnion.mp
    (hc.symm ▸ mem_univ (OrdinalSumLeft.top (PosetSum.inr ⊥) : DecoratedSuspension A B X) :
      (OrdinalSumLeft.top (PosetSum.inr ⊥) : DecoratedSuspension A B X) ∈ ⋃ i, U i)
  refine ⟨i, j, eq_univ_of_forall ?_⟩
  rintro (x | a | b)
  · exact Or.inl ((ho i).2.2 (.inl ⊥) hi x)
  · exact Or.inl ((ho i).2.1 (PosetSum.inl_le_inl_iff.mpr bot_le) hi)
  · exact Or.inr ((ho j).2.1 (PosetSum.inr_le_inr_iff.mpr bot_le) hj)

/-- Every decorated suspension has covering dimension at most one. -/
theorem dimAtMostOneSpace : DimAtMostOneSpace (DecoratedSuspension A B X) := by
  classical
  refine ⟨fun m U ho hc ↦ ?_⟩
  obtain ⟨i, j, h⟩ := pair_subcover U ho hc
  let V (k : Fin m) := if k = i ∨ k = j then U k else ∅
  refine ⟨V, fun k ↦ ?_, fun k ↦ ?_, eq_univ_of_forall fun x ↦ ?_, fun x ↦ ?_⟩
  · unfold V
    split <;> [exact ho k; exact isOpen_empty]
  · unfold V
    split <;> simp
  · rcases (h.symm ▸ mem_univ x : x ∈ U i ∪ U j) with hi | hj
    · exact mem_iUnion.mpr ⟨i, by simpa only [true_or, ↓reduceIte, V] using hi⟩
    · exact mem_iUnion.mpr ⟨j, by simpa only [or_true, ↓reduceIte, V] using hj⟩
  · have hs : ({k : Fin m | x ∈ V k} : Set (Fin m)) ⊆ ({i, j} : Set (Fin m)) := by
      intro k hk
      by_contra hn
      exact (show x ∉ V k from by simp [V, show ¬(k = i ∨ k = j) from hn]) hk
    have hcard : ({k : Fin m | x ∈ V k} : Set (Fin m)).ncard ≤ ({i, j} : Set (Fin m)).ncard :=
      Set.ncard_le_ncard hs
    have h2 : ({i, j} : Set (Fin m)).ncard ≤ 2 := by
      calc ({i, j} : Set (Fin m)).ncard ≤ ({j} : Set (Fin m)).ncard + 1 := Set.ncard_insert_le _ _
        _ = 2 := by simp only [ncard_singleton, Nat.reduceAdd]
    exact le_trans hcard h2

theorem homeoEquiv_symm (h : DecoratedSuspension A B X ≃ₜ DecoratedSuspension A B X) :
    homeoEquiv h.symm = ((homeoEquiv h).1.symm, (homeoEquiv h).2.symm) := by
  apply homeoEquiv.symm.injective
  rw [Equiv.symm_apply_apply, homeoEquiv_symm_apply, ← combine_symm]
  have h1 : combine (homeoEquiv h).1 (homeoEquiv h).2 = h := homeoEquiv.symm_apply_apply h
  rw [h1]

omit [OrderBot A] [OrderBot B] in
private theorem orderIso_eq_of_le [Finite A] [Finite B]
    {φ ψ : PosetSum A B ≃o PosetSum A B} (hle : ∀ p, φ p ≤ ψ p) : ψ = φ := by
  let α : PosetSum A B ≃o PosetSum A B := φ.symm.trans ψ
  have hα : ∀ q, q ≤ α q := fun q ↦ by
    have := hle (φ.symm q)
    simpa only [OrderIso.trans_apply, ge_iff_le, OrderIso.apply_symm_apply, α] using this
  have hiter : ∀ k q, q ≤ (α : PosetSum A B → PosetSum A B)^[k] q := by
    intro k
    induction k with
    | zero => intro q; exact le_rfl
    | succ k ih =>
      intro q
      rw [Function.iterate_succ_apply']
      exact le_trans (ih q) (hα _)
  let _ : Fintype (PosetSum A B) := Fintype.ofFinite _
  let σ : Equiv.Perm (PosetSum A B) := α.toEquiv
  let m : ℕ := orderOf σ
  have hm : 0 < m := orderOf_pos σ
  have hαm : ∀ q, (α : PosetSum A B → PosetSum A B)^[m] q = q := fun q ↦ by
    have hpow : σ ^ m = 1 := pow_orderOf_eq_one σ
    have hq : (σ ^ m) q = q := by rw [hpow]; rfl
    simpa only [Equiv.Perm.coe_pow, RelIso.coe_fn_toEquiv, σ] using hq
  have hαid : ∀ q, α q = q := fun q ↦ by
    apply le_antisymm _ (hα q)
    have h1 := hiter (m - 1) (α q)
    have hm1 : (m - 1).succ = m := Nat.sub_add_cancel hm
    have h2 : (α : PosetSum A B → PosetSum A B)^[m - 1] (α q) = q := by
      rw [← Function.iterate_succ_apply, hm1]
      exact hαm q
    rw [h2] at h1
    exact h1
  ext p
  have := hαid (φ p)
  simpa [α] using this

/-- For finite `A, B`, `DecoratedSuspension A B X` has a compact-open topological homeomorphism
group iff `X` does. -/
theorem compactOpenHomeoGroup_iff [Finite A] [Finite B] :
    CompactOpenHomeoGroup (DecoratedSuspension A B X) ↔ CompactOpenHomeoGroup X := by
  let _ : TopologicalSpace (DecoratedSuspension A B X ≃ₜ DecoratedSuspension A B X) :=
    compactOpenHomeoTopology (DecoratedSuspension A B X)
  let _ : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  let _ : TopologicalSpace (PosetSum A B ≃o PosetSum A B) := ⊥
  have : DiscreteTopology (PosetSum A B ≃o PosetSum A B) := ⟨rfl⟩
  let e : (DecoratedSuspension A B X ≃ₜ DecoratedSuspension A B X) ≃
      (X ≃ₜ X) × (PosetSum A B ≃o PosetSum A B) := homeoEquiv
  have he_base : ∀ (h : DecoratedSuspension A B X ≃ₜ DecoratedSuspension A B X) (x : X),
      OrdinalSumLeft.base ((e h).1 x) = h (.base x) := fun h x ↦
    congrArg (fun k : DecoratedSuspension A B X ≃ₜ DecoratedSuspension A B X ↦ k (.base x))
      (e.symm_apply_apply h)
  have he_top : ∀ (h : DecoratedSuspension A B X ≃ₜ DecoratedSuspension A B X) (p : PosetSum A B),
      OrdinalSumLeft.top ((e h).2 p) = h (.top p) := fun h p ↦
    congrArg (fun k : DecoratedSuspension A B X ≃ₜ DecoratedSuspension A B X ↦ k (.top p))
      (e.symm_apply_apply h)
  have hcont_to1 : Continuous (fun h ↦ (e h).1) := by
    rw [continuous_induced_rng]
    change Continuous (fun h : DecoratedSuspension A B X ≃ₜ DecoratedSuspension A B X ↦
      (e h).1.toContinuousMap)
    rw [ContinuousMap.compactOpen_eq, continuous_generateFrom_iff]
    rintro _ ⟨K, hKc, U, hUo, rfl⟩
    have hUo' : IsOpen (OrdinalSumLeft.base (P := PosetSum A B) '' U) :=
      (OrdinalSumLeft.openEmbedding (P := PosetSum A B)).isOpenMap U hUo
    have heq : (fun h : DecoratedSuspension A B X ≃ₜ DecoratedSuspension A B X ↦
          (e h).1.toContinuousMap) ⁻¹' {f : C(X, X) | MapsTo f K U} =
        Homeomorph.toContinuousMap ⁻¹'
          {g : C(DecoratedSuspension A B X, DecoratedSuspension A B X) |
            MapsTo g (OrdinalSumLeft.base '' K) (OrdinalSumLeft.base '' U)} := by
      ext h
      simp only [mem_preimage, mem_ofPred_eq, MapsTo, Homeomorph.coe_toContinuousMap]
      constructor
      · rintro hh _ ⟨x, hxK, rfl⟩
        exact ⟨(e h).1 x, hh hxK, he_base h x⟩
      · intro hh x hxK
        obtain ⟨y, hyU, hy⟩ := hh ⟨x, hxK, rfl⟩
        exact OrdinalSumLeft.base.inj ((he_base h x).trans hy.symm) ▸ hyU
    rw [heq]
    exact (ContinuousMap.isOpen_setOfPred_mapsTo
      (hKc.image (OrdinalSumLeft.openEmbedding (P := PosetSum A B)).continuous) hUo').preimage
      continuous_induced_dom
  have hcont_to2 : Continuous (fun h ↦ (e h).2) := by
    rw [continuous_discrete_rng]
    intro φ
    let up (q : PosetSum A B) : Set (DecoratedSuspension A B X) :=
      range OrdinalSumLeft.base ∪ OrdinalSumLeft.top '' Ici q
    have hup_open : ∀ q, IsOpen (up q) := fun q ↦ by
      refine ⟨?_, ?_, fun _ _ x ↦ Or.inl ⟨x, rfl⟩⟩
      · have : OrdinalSumLeft.base ⁻¹' up q = univ := by ext x; simp only [preimage_union,
          preimage_range, subset_univ, sup_of_le_left, mem_univ, up]
        rw [this]
        exact isOpen_univ
      · have : OrdinalSumLeft.top ⁻¹' up q = Ici q := by ext r; simp only [preimage_union,
          mem_union, mem_preimage, mem_range, reduceCtorEq, exists_false, mem_image, mem_Ici,
          OrdinalSumLeft.top.injEq, exists_eq_right, false_or, up]
        rw [this]
        exact IsUpperSet.Ici q
    have heq : (fun h : DecoratedSuspension A B X ≃ₜ DecoratedSuspension A B X ↦ (e h).2) ⁻¹' {φ} =
        ⋂ p : PosetSum A B, Homeomorph.toContinuousMap ⁻¹'
          {g : C(DecoratedSuspension A B X, DecoratedSuspension A B X) |
            MapsTo g {.top p} (up (φ p))} := by
      ext h
      simp only [mem_preimage, mem_singleton_iff, mem_iInter, mem_ofPred_eq, MapsTo,
        Homeomorph.coe_toContinuousMap, forall_eq]
      constructor
      · intro hφ p
        rw [← he_top h p, hφ]
        exact Or.inr ⟨φ p, self_mem_Ici, rfl⟩
      · intro hp
        apply orderIso_eq_of_le
        intro p
        have hmem : OrdinalSumLeft.top ((e h).2 p) ∈ up (φ p) := (he_top h p).symm ▸ hp p
        rcases hmem with ⟨_, hEq⟩ | ⟨r, hr, hEq⟩
        · nomatch hEq
        · exact OrdinalSumLeft.top.inj hEq ▸ hr
    rw [heq]
    refine isOpen_iInter_of_finite fun p ↦ ?_
    exact (ContinuousMap.isOpen_setOfPred_mapsTo
      isCompact_singleton (hup_open (φ p))).preimage continuous_induced_dom
  have hcont_inv : Continuous e.symm := by
    rw [continuous_prod_of_discrete_right]
    intro φ
    rw [continuous_induced_rng]
    change Continuous (fun f : X ≃ₜ X ↦ (combine f φ).toContinuousMap)
    rw [ContinuousMap.compactOpen_eq, continuous_generateFrom_iff]
    rintro _ ⟨K, hKc, U, hUo, rfl⟩
    by_cases hpU : ∃ p : PosetSum A B, OrdinalSumLeft.top p ∈ U
    · obtain ⟨p₀, hp₀U⟩ := hpU
      have hbaseU : ∀ x : X, OrdinalSumLeft.base x ∈ U := fun x ↦ hUo.2.2 p₀ hp₀U x
      by_cases hcond : ∀ p : PosetSum A B, OrdinalSumLeft.top p ∈ K →
          OrdinalSumLeft.top (φ p) ∈ U
      · have huniv : (fun f : X ≃ₜ X ↦ (combine f φ).toContinuousMap) ⁻¹'
            {g : C(DecoratedSuspension A B X, DecoratedSuspension A B X) | MapsTo g K U} =
            univ := by
          ext f
          simp only [mem_preimage, mem_ofPred_eq, MapsTo, Homeomorph.coe_toContinuousMap,
            mem_univ, iff_true]
          rintro (x | p) hz
          · exact hbaseU (f x)
          · exact hcond p hz
        rw [huniv]
        exact isOpen_univ
      · have hemp : (fun f : X ≃ₜ X ↦ (combine f φ).toContinuousMap) ⁻¹'
            {g : C(DecoratedSuspension A B X, DecoratedSuspension A B X) | MapsTo g K U} =
            ∅ := by
          ext f
          simp only [mem_preimage, mem_ofPred_eq, MapsTo, Homeomorph.coe_toContinuousMap,
            mem_empty_iff_false, iff_false]
          intro hmap
          exact hcond fun p hpK ↦ hmap hpK
        rw [hemp]
        exact isOpen_empty
    · push Not at hpU
      by_cases hpK : ∃ p : PosetSum A B, OrdinalSumLeft.top p ∈ K
      · obtain ⟨p₀, hp₀K⟩ := hpK
        have hemp : (fun f : X ≃ₜ X ↦ (combine f φ).toContinuousMap) ⁻¹'
            {g : C(DecoratedSuspension A B X, DecoratedSuspension A B X) | MapsTo g K U} =
            ∅ := by
          ext f
          simp only [mem_preimage, mem_ofPred_eq, MapsTo, Homeomorph.coe_toContinuousMap,
            mem_empty_iff_false, iff_false]
          intro hmap
          exact hpU (φ p₀) (hmap hp₀K)
        rw [hemp]
        exact isOpen_empty
      · push Not at hpK
        have hKsub : K = OrdinalSumLeft.base '' (OrdinalSumLeft.base ⁻¹' K) := by
          ext z
          cases z with
          | base x => simp only [mem_image, mem_preimage, OrdinalSumLeft.base.injEq,
              exists_eq_right]
          | top p => simp only [hpK p, mem_image, mem_preimage, reduceCtorEq, and_false,
              exists_false]
        have hK₀c : IsCompact (OrdinalSumLeft.base (P := PosetSum A B) ⁻¹' K) :=
          (OrdinalSumLeft.openEmbedding (P := PosetSum A B)).isEmbedding.isCompact_iff.mpr
            (hKsub ▸ hKc)
        have heq : (fun f : X ≃ₜ X ↦ (combine f φ).toContinuousMap) ⁻¹'
            {g : C(DecoratedSuspension A B X, DecoratedSuspension A B X) | MapsTo g K U} =
            Homeomorph.toContinuousMap ⁻¹'
              {f : C(X, X) | MapsTo f (OrdinalSumLeft.base ⁻¹' K) (OrdinalSumLeft.base ⁻¹' U)} := by
          ext f
          simp only [mem_preimage, mem_ofPred_eq, MapsTo, Homeomorph.coe_toContinuousMap]
          constructor
          · intro hmap x hxK
            exact hmap hxK
          · rintro hmap (x | p) hz
            · exact hmap hz
            · exact (hpK p hz).elim
        rw [heq]
        exact (ContinuousMap.isOpen_setOfPred_mapsTo hK₀c hUo.1).preimage continuous_induced_dom
  constructor
  · intro hco
    refine ⟨?_, ?_⟩
    · have h1 : (fun p : (X ≃ₜ X) × (X ≃ₜ X) ↦ p.1.trans p.2) =
          (fun h ↦ (e h).1) ∘
            (fun q : (DecoratedSuspension A B X ≃ₜ DecoratedSuspension A B X) ×
              (DecoratedSuspension A B X ≃ₜ DecoratedSuspension A B X) ↦ q.1.trans q.2) ∘
            (fun p ↦ (e.symm (p.1, OrderIso.refl _), e.symm (p.2, OrderIso.refl _))) := by
        ext ⟨f, g⟩ x
        simp only [comp_apply, e, homeoEquiv_trans, Equiv.apply_symm_apply]
      rw [h1]
      exact hcont_to1.comp (hco.continuous_comp.comp
        ((hcont_inv.comp (continuous_fst.prodMk continuous_const)).prodMk
          (hcont_inv.comp (continuous_snd.prodMk continuous_const))))
    · have h1 : (fun f : X ≃ₜ X ↦ f.symm) =
          (fun h ↦ (e h).1) ∘ (fun g ↦ g.symm) ∘ (fun f ↦ e.symm (f, OrderIso.refl _)) := by
        ext f x
        simp only [comp_apply, e, homeoEquiv_symm, Equiv.apply_symm_apply]
      rw [h1]
      exact hcont_to1.comp (hco.continuous_symm.comp
        (hcont_inv.comp (continuous_id.prodMk continuous_const)))
  · intro hco
    refine ⟨?_, ?_⟩
    · have h1 : (fun q : (DecoratedSuspension A B X ≃ₜ DecoratedSuspension A B X) ×
          (DecoratedSuspension A B X ≃ₜ DecoratedSuspension A B X) ↦ q.1.trans q.2) =
          e.symm ∘ (fun q ↦ ((e q.1).1.trans (e q.2).1, (e q.1).2.trans (e q.2).2)) := by
        funext ⟨h₁, h₂⟩
        simp only [comp_apply, e, ← homeoEquiv_trans, Equiv.symm_apply_apply]
      rw [h1]
      exact hcont_inv.comp
        ((hco.continuous_comp.comp
            ((hcont_to1.comp continuous_fst).prodMk (hcont_to1.comp continuous_snd))).prodMk
          ((continuous_of_discreteTopology
              (f := fun p : (PosetSum A B ≃o PosetSum A B) × (PosetSum A B ≃o PosetSum A B) ↦
                p.1.trans p.2)).comp
            ((hcont_to2.comp continuous_fst).prodMk (hcont_to2.comp continuous_snd))))
    · have h1 : (fun g : DecoratedSuspension A B X ≃ₜ DecoratedSuspension A B X ↦ g.symm) =
          e.symm ∘ (fun g ↦ ((e g).1.symm, (e g).2.symm)) := by
        funext g
        simp only [comp_apply, e, ← homeoEquiv_symm, Equiv.symm_apply_apply]
      rw [h1]
      exact hcont_inv.comp
        ((hco.continuous_symm.comp hcont_to1).prodMk
          ((continuous_of_discreteTopology
              (f := fun φ : PosetSum A B ≃o PosetSum A B ↦ φ.symm)).comp hcont_to2))

end HomeoGroup

/-! ### Programme B3: Crown posets `VPoset n` and the three instantiations -/

/-- A poset consisting of a unique minimum `bot` below `n` pairwise incomparable leaves. -/
inductive VPoset (n : ℕ)
  /-- The unique minimum element. -/
  | bot
  /-- One of the `n` pairwise incomparable leaves above `bot`. -/
  | leaf (i : Fin n)
  deriving DecidableEq

namespace VPoset

/-- Underlying set equivalence `VPoset n ≃ Option (Fin n)`. -/
def equivOption (n : ℕ) : VPoset n ≃ Option (Fin n) where
  toFun
    | bot => none
    | leaf i => some i
  invFun
    | none => bot
    | some i => leaf i
  left_inv := by rintro (_ | i) <;> rfl
  right_inv := by rintro (_ | i) <;> rfl

instance (n : ℕ) : Finite (VPoset n) :=
  Finite.of_equiv (Option (Fin n)) (equivOption n).symm

instance (n : ℕ) : LE (VPoset n) where
  le
    | bot, _ => True
    | leaf _, bot => False
    | leaf i, leaf j => i = j

instance (n : ℕ) : PartialOrder (VPoset n) where
  le_refl := by
    rintro (_ | i)
    · trivial
    · rfl
  le_trans := by
    rintro (_ | i) (_ | j) (_ | k) h₁ h₂
    · trivial
    · trivial
    · exact h₂.elim
    · trivial
    · exact h₁.elim
    · exact h₁.elim
    · exact h₂.elim
    · exact Eq.trans h₁ h₂
  le_antisymm := by
    rintro (_ | i) (_ | j) h₁ h₂
    · rfl
    · exact h₂.elim
    · exact h₁.elim
    · exact congrArg leaf h₁

instance (n : ℕ) : OrderBot (VPoset n) where
  bot := VPoset.bot
  bot_le := fun _ ↦ trivial

/-- `VPoset 1` is order-isomorphic to the 2-element chain `Fin 2`. -/
def orderIsoFinTwo : VPoset 1 ≃o Fin 2 where
  toFun
    | bot => 0
    | leaf _ => 1
  invFun i := if i = 0 then bot else leaf 0
  left_inv := by
    rintro (_ | i)
    · rfl
    · fin_cases i; rfl
  right_inv := by
    intro i
    fin_cases i <;> rfl
  map_rel_iff' := by
    rintro (_ | i) (_ | j)
    · exact iff_of_true (by decide) trivial
    · fin_cases j; exact iff_of_true (by decide) trivial
    · fin_cases i; exact iff_of_false (by decide) id
    · fin_cases i; fin_cases j; simp only [Fin.isValue, Fin.zero_eta, Equiv.coe_fn_mk, Std.le_refl]

/-- Build an order automorphism of `PosetSum Unit (VPoset n)` from a permutation of `Fin n`. -/
def liftPerm {n : ℕ} (σ : Equiv.Perm (Fin n)) :
    PosetSum Unit (VPoset n) ≃o PosetSum Unit (VPoset n) where
  toFun
    | .inl u => .inl u
    | .inr .bot => .inr .bot
    | .inr (.leaf i) => .inr (.leaf (σ i))
  invFun
    | .inl u => .inl u
    | .inr .bot => .inr .bot
    | .inr (.leaf i) => .inr (.leaf (σ.symm i))
  left_inv := by rintro (u | (_ | i)) <;> simp
  right_inv := by rintro (u | (_ | i)) <;> simp
  map_rel_iff' := by
    rintro (u₁ | (_ | i₁)) (u₂ | (_ | i₂))
    · simp only [Equiv.coe_fn_mk, Std.le_refl]
    · simp only [Equiv.coe_fn_mk, PosetSum.not_inl_le_inr]
    · simp only [Equiv.coe_fn_mk, PosetSum.not_inl_le_inr]
    · simp only [Equiv.coe_fn_mk, PosetSum.not_inr_le_inl]
    · simp only [Equiv.coe_fn_mk, Std.le_refl]
    · exact Iff.rfl
    · simp only [Equiv.coe_fn_mk, PosetSum.not_inr_le_inl]
    · exact Iff.rfl
    · exact σ.injective.eq_iff

/-- Every order automorphism of `PosetSum Unit (VPoset n)` (`n ≥ 1`) fixes `inl ()`. -/
theorem orderIso_fixes_inl {n : ℕ} (hn : 1 ≤ n)
    (φ : PosetSum Unit (VPoset n) ≃o PosetSum Unit (VPoset n)) :
    φ (.inl ()) = .inl () := by
  have hmin : ∀ q, q ≤ φ (.inl ()) → q = φ (.inl ()) := fun q hq ↦ by
    have hpre : φ.symm q ≤ .inl () := φ.symm.monotone hq |> fun h ↦ by simpa only [
        OrderIso.symm_apply_apply] using h
    have heq : φ.symm q = .inl () :=
      ((PosetSum.minimal_iff (.inl ())).mpr (Or.inl rfl)) (φ.symm q) hpre
    simpa only [OrderIso.apply_symm_apply] using congrArg φ heq
  rcases (PosetSum.minimal_iff (φ (.inl ()))).mp hmin with h | h
  · exact h
  · exfalso
    let i₀ : Fin n := ⟨0, by omega⟩
    have hlt : (PosetSum.inr VPoset.bot : PosetSum Unit (VPoset n)) < .inr (.leaf i₀) :=
      lt_of_le_of_ne trivial (by simp)
    have hlt' := φ.symm.strictMono hlt
    have h' : φ (.inl ()) = .inr VPoset.bot := h
    have heq : φ.symm (.inr VPoset.bot) = .inl () := by
      rw [← h', OrderIso.symm_apply_apply]
    rw [heq] at hlt'
    cases hq : φ.symm (.inr (.leaf i₀)) with
    | inl u =>
      cases u
      rw [hq] at hlt'
      exact lt_irrefl _ hlt'
    | inr b =>
      rw [hq] at hlt'
      exact PosetSum.not_inl_le_inr () b hlt'.le

/-- Every order automorphism of `PosetSum Unit (VPoset n)` (`n ≥ 1`) fixes `inr bot`. -/
theorem orderIso_fixes_inr_bot {n : ℕ} (hn : 1 ≤ n)
    (φ : PosetSum Unit (VPoset n) ≃o PosetSum Unit (VPoset n)) :
    φ (.inr .bot) = .inr .bot := by
  have hmin : ∀ q, q ≤ φ (.inr .bot) → q = φ (.inr .bot) := fun q hq ↦ by
    have hpre : φ.symm q ≤ .inr .bot := φ.symm.monotone hq |> fun h ↦ by simpa only [
        OrderIso.symm_apply_apply] using h
    have heq : φ.symm q = .inr .bot :=
      ((PosetSum.minimal_iff (.inr .bot)).mpr (Or.inr rfl)) (φ.symm q) hpre
    simpa only [OrderIso.apply_symm_apply] using congrArg φ heq
  rcases (PosetSum.minimal_iff (φ (.inr .bot))).mp hmin with h | h
  · exfalso
    have h1 := orderIso_fixes_inl hn φ
    have hbad := φ.injective (h.trans h1.symm)
    nomatch hbad
  · exact h

/-- Every order automorphism of `PosetSum Unit (VPoset n)` (`n ≥ 1`) maps leaves to leaves. -/
theorem orderIso_maps_leaf {n : ℕ} (hn : 1 ≤ n)
    (φ : PosetSum Unit (VPoset n) ≃o PosetSum Unit (VPoset n)) (i : Fin n) :
    ∃ j : Fin n, φ (.inr (.leaf i)) = .inr (.leaf j) := by
  cases h : φ (.inr (.leaf i)) with
  | inl u =>
    cases u
    exfalso
    have hbad := φ.injective (h.trans (orderIso_fixes_inl hn φ).symm)
    nomatch hbad
  | inr b =>
    cases b with
    | bot =>
      exfalso
      have hbad := φ.injective (h.trans (orderIso_fixes_inr_bot hn φ).symm)
      cases hbad
    | leaf j => exact ⟨j, rfl⟩

/-- For `n ≥ 1`, the order automorphism group of `PosetSum Unit (VPoset n)` is equivalent to
`Equiv.Perm (Fin n)`. -/
noncomputable def orderIsoEquivPerm {n : ℕ} (hn : 1 ≤ n) :
    (PosetSum Unit (VPoset n) ≃o PosetSum Unit (VPoset n)) ≃ Equiv.Perm (Fin n) where
  toFun φ :=
    { toFun := fun i ↦ (orderIso_maps_leaf hn φ i).choose
      invFun := fun j ↦ (orderIso_maps_leaf hn φ.symm j).choose
      left_inv := fun i ↦ by
        have h1 := (orderIso_maps_leaf hn φ i).choose_spec
        have h2 := (orderIso_maps_leaf hn φ.symm ((orderIso_maps_leaf hn φ i).choose)).choose_spec
        have h3 : (PosetSum.inr (VPoset.leaf i) : PosetSum Unit (VPoset n)) =
            .inr (.leaf ((orderIso_maps_leaf hn φ.symm
              ((orderIso_maps_leaf hn φ i).choose)).choose)) := by
          rw [← h2, ← h1, OrderIso.symm_apply_apply]
        exact (VPoset.leaf.inj (PosetSum.inr.inj h3)).symm
      right_inv := fun j ↦ by
        have h1 := (orderIso_maps_leaf hn φ.symm j).choose_spec
        have h2 := (orderIso_maps_leaf hn φ ((orderIso_maps_leaf hn φ.symm j).choose)).choose_spec
        have h3 : (PosetSum.inr (VPoset.leaf j) : PosetSum Unit (VPoset n)) =
            .inr (.leaf ((orderIso_maps_leaf hn φ
              ((orderIso_maps_leaf hn φ.symm j).choose)).choose)) := by
          rw [← h2, ← h1, OrderIso.apply_symm_apply]
        exact (VPoset.leaf.inj (PosetSum.inr.inj h3)).symm }
  invFun := liftPerm
  left_inv φ := by
    ext p
    cases p with
    | inl u =>
      cases u
      exact (orderIso_fixes_inl hn φ).symm
    | inr b =>
      cases b with
      | bot => exact (orderIso_fixes_inr_bot hn φ).symm
      | leaf i => exact (orderIso_maps_leaf hn φ i).choose_spec.symm
  right_inv σ := by
    refine Equiv.ext fun i ↦ ?_
    exact VPoset.leaf.inj (PosetSum.inr.inj (orderIso_maps_leaf hn (liftPerm σ) i).choose_spec.symm)

theorem liftPerm_trans {n : ℕ} (σ₁ σ₂ : Equiv.Perm (Fin n)) :
    (liftPerm σ₁).trans (liftPerm σ₂) = liftPerm (σ₂ * σ₁) := by
  ext p
  cases p with
  | inl u => rfl
  | inr b => cases b <;> rfl

theorem orderIsoEquivPerm_trans {n : ℕ} (hn : 1 ≤ n)
    (φ₁ φ₂ : PosetSum Unit (VPoset n) ≃o PosetSum Unit (VPoset n)) :
    orderIsoEquivPerm hn (φ₁.trans φ₂) =
      orderIsoEquivPerm hn φ₂ * orderIsoEquivPerm hn φ₁ := by
  apply (orderIsoEquivPerm hn).symm.injective
  rw [Equiv.symm_apply_apply]
  change φ₁.trans φ₂ = liftPerm (orderIsoEquivPerm hn φ₂ * orderIsoEquivPerm hn φ₁)
  rw [← liftPerm_trans]
  have h1 : liftPerm (orderIsoEquivPerm hn φ₁) = φ₁ := (orderIsoEquivPerm hn).symm_apply_apply φ₁
  have h2 : liftPerm (orderIsoEquivPerm hn φ₂) = φ₂ := (orderIsoEquivPerm hn).symm_apply_apply φ₂
  rw [h1, h2]

end VPoset

/-- The `VPoset n`-decorated suspension `(Unit ⊔ VPoset n) ⋆ X`. -/
abbrev VSuspension (n : ℕ) (X : Type*) := DecoratedSuspension Unit (VPoset n) X

section VSuspension

variable [TopologicalSpace X]

/-- Decomposition `Homeo(VSuspension n X) ≃ Homeo(X) × Equiv.Perm (Fin n)` for `n ≥ 1`. -/
noncomputable def vsuspensionHomeoEquiv {n : ℕ} (hn : 1 ≤ n) :
    (VSuspension n X ≃ₜ VSuspension n X) ≃ (X ≃ₜ X) × Equiv.Perm (Fin n) :=
  homeoEquiv.trans (Equiv.prodCongr (Equiv.refl _) (VPoset.orderIsoEquivPerm hn))

theorem vsuspensionHomeoEquiv_trans {n : ℕ} (hn : 1 ≤ n)
    (h₁ h₂ : VSuspension n X ≃ₜ VSuspension n X) :
    vsuspensionHomeoEquiv hn (h₁.trans h₂) =
      ((vsuspensionHomeoEquiv hn h₁).1.trans (vsuspensionHomeoEquiv hn h₂).1,
       (vsuspensionHomeoEquiv hn h₂).2 * (vsuspensionHomeoEquiv hn h₁).2) := by
  simp only [vsuspensionHomeoEquiv, Equiv.trans_apply, Equiv.prodCongr_apply, Equiv.refl_apply,
    Prod.map_apply, homeoEquiv_trans, VPoset.orderIsoEquivPerm_trans hn]
  rfl

/-- For every `n ≥ 1`, `VSuspension n X` has the homeomorphism fixed-point property because
`⊥_A` is fixed by every autohomeomorphism. -/
theorem vsuspension_homeomorphismFixedPointProperty {n : ℕ} (hn : 1 ≤ n) :
    HomeomorphismFixedPointProperty (VSuspension n X) := by
  refine ⟨fun h ↦ ⟨.top (.inl ()), ?_⟩⟩
  have hEq : h = combine (homeoEquiv h).1 (homeoEquiv h).2 :=
    (homeoEquiv.symm_apply_apply h).symm
  rw [hEq, combine_top, VPoset.orderIso_fixes_inl hn]

end VSuspension

/-! #### Instantiation 1: Asymmetric suspension (`A = Unit`, `B = VPoset 1 ≃o Fin 2`) -/

/-- The asymmetric suspension `(Unit ⊔ VPoset 1) ⋆ X`, with `Homeo ≅ Homeo(X)` and a fixed
closed pole. -/
abbrev AsymmetricSuspension (X : Type*) := VSuspension 1 X

section AsymmetricSuspension

variable [TopologicalSpace X]

/-- `Homeo(AsymmetricSuspension X) ≃ Homeo(X)`. -/
noncomputable def asymmetricSuspensionHomeoEquiv :
    (AsymmetricSuspension X ≃ₜ AsymmetricSuspension X) ≃ (X ≃ₜ X) :=
  (vsuspensionHomeoEquiv (X := X) le_rfl).trans
    { toFun := Prod.fst
      invFun := fun f ↦ (f, 1)
      left_inv := fun ⟨f, σ⟩ ↦ by
        refine Prod.ext rfl (Equiv.ext fun i ↦ ?_)
        fin_cases i
        exact Subsingleton.elim _ _
      right_inv := fun _ ↦ rfl }

theorem asymmetricSuspensionHomeoEquiv_trans
    (h₁ h₂ : AsymmetricSuspension X ≃ₜ AsymmetricSuspension X) :
    asymmetricSuspensionHomeoEquiv (h₁.trans h₂) =
      (asymmetricSuspensionHomeoEquiv h₁).trans (asymmetricSuspensionHomeoEquiv h₂) := by
  simp only [asymmetricSuspensionHomeoEquiv, Equiv.trans_apply, vsuspensionHomeoEquiv_trans,
      Equiv.coe_fn_mk]

/-- `AsymmetricSuspension X` is rigid iff `X` is rigid. -/
theorem asymmetricSuspension_rigid_iff :
    RigidSpace (AsymmetricSuspension X) ↔ RigidSpace X := by
  constructor
  · intro _
    refine ⟨fun f ↦ ?_⟩
    have h := RigidSpace.out (combine (A := Unit) (B := VPoset 1) f (OrderIso.refl _))
    ext x
    exact OrdinalSumLeft.base.inj (congrArg (fun k ↦ k (.base x)) h)
  · intro _
    refine ⟨fun h ↦ ?_⟩
    apply asymmetricSuspensionHomeoEquiv.injective
    have hr : asymmetricSuspensionHomeoEquiv h = Homeomorph.refl X := RigidSpace.out _
    have h1 : asymmetricSuspensionHomeoEquiv (Homeomorph.refl (AsymmetricSuspension X)) =
        Homeomorph.refl X := RigidSpace.out _
    rw [hr, h1]

/-- `AsymmetricSuspension X` has an abelian homeomorphism group iff `X` does. -/
theorem asymmetricSuspension_abelian_iff :
    AbelianHomeomorphismGroup (AsymmetricSuspension X) ↔ AbelianHomeomorphismGroup X := by
  constructor
  · intro _
    refine ⟨fun f g ↦ ?_⟩
    have h := AbelianHomeomorphismGroup.out
      (combine (A := Unit) (B := VPoset 1) f (OrderIso.refl _))
      (combine (A := Unit) (B := VPoset 1) g (OrderIso.refl _))
    rw [combine_trans, combine_trans] at h
    have h' := congrArg (fun k ↦ (homeoEquiv k).1) h
    have h1 : (homeoEquiv (combine (A := Unit) (B := VPoset 1) (f.trans g)
        ((OrderIso.refl _).trans (OrderIso.refl _)))).1 = f.trans g :=
      congrArg Prod.fst (homeoEquiv.apply_symm_apply
        (f.trans g, (OrderIso.refl _).trans (OrderIso.refl _)))
    have h2 : (homeoEquiv (combine (A := Unit) (B := VPoset 1) (g.trans f)
        ((OrderIso.refl _).trans (OrderIso.refl _)))).1 = g.trans f :=
      congrArg Prod.fst (homeoEquiv.apply_symm_apply
        (g.trans f, (OrderIso.refl _).trans (OrderIso.refl _)))
    rw [h1, h2] at h'
    exact h'
  · intro _
    refine ⟨fun h₁ h₂ ↦ ?_⟩
    apply asymmetricSuspensionHomeoEquiv.injective
    rw [asymmetricSuspensionHomeoEquiv_trans, asymmetricSuspensionHomeoEquiv_trans,
      AbelianHomeomorphismGroup.out]

/-- `AsymmetricSuspension X` always has the homeomorphism fixed-point property. -/
theorem asymmetricSuspension_hfpp :
    HomeomorphismFixedPointProperty (AsymmetricSuspension X) :=
  vsuspension_homeomorphismFixedPointProperty le_rfl

end AsymmetricSuspension

/-! #### Instantiation 2: Abelian decorated suspension (`A = Unit`, `B = VPoset 2`) -/

/-- The abelian decorated suspension `(Unit ⊔ VPoset 2) ⋆ X`, with `Homeo ≅ Homeo(X) × C₂` and
a fixed closed pole. -/
abbrev AbelianDecoratedSuspension (X : Type*) := VSuspension 2 X

section AbelianDecoratedSuspension

variable [TopologicalSpace X]

private theorem permFin2_comm (σ τ : Equiv.Perm (Fin 2)) : σ * τ = τ * σ := by
  decide +revert

/-- `AbelianDecoratedSuspension X` is never rigid. -/
theorem abelianDecoratedSuspension_not_rigid :
    ¬RigidSpace (AbelianDecoratedSuspension X) := by
  intro _
  let σ : Equiv.Perm (Fin 2) := Equiv.swap 0 1
  have h := RigidSpace.out (combine (Homeomorph.refl X) (VPoset.liftPerm σ))
  have hp := congrArg (fun k ↦ k (.top (.inr (.leaf 0)))) h
  simp only [VPoset.liftPerm, Fin.isValue, Equiv.symm_swap, combine_top, RelIso.coe_fn_mk,
      Equiv.coe_fn_mk, Equiv.swap_apply_left, Homeomorph.refl_apply, id_eq,
      OrdinalSumLeft.top.injEq, PosetSum.inr.injEq, VPoset.leaf.injEq, one_ne_zero, σ] at hp

/-- `AbelianDecoratedSuspension X` has an abelian homeomorphism group iff `X` does. -/
theorem abelianDecoratedSuspension_abelian_iff :
    AbelianHomeomorphismGroup (AbelianDecoratedSuspension X) ↔ AbelianHomeomorphismGroup X := by
  constructor
  · intro _
    refine ⟨fun f g ↦ ?_⟩
    have h := AbelianHomeomorphismGroup.out
      (combine (A := Unit) (B := VPoset 2) f (OrderIso.refl _))
      (combine (A := Unit) (B := VPoset 2) g (OrderIso.refl _))
    rw [combine_trans, combine_trans] at h
    have h' := congrArg (fun k ↦ (homeoEquiv k).1) h
    have h1 : (homeoEquiv (combine (A := Unit) (B := VPoset 2) (f.trans g)
        ((OrderIso.refl _).trans (OrderIso.refl _)))).1 = f.trans g :=
      congrArg Prod.fst (homeoEquiv.apply_symm_apply
        (f.trans g, (OrderIso.refl _).trans (OrderIso.refl _)))
    have h2 : (homeoEquiv (combine (A := Unit) (B := VPoset 2) (g.trans f)
        ((OrderIso.refl _).trans (OrderIso.refl _)))).1 = g.trans f :=
      congrArg Prod.fst (homeoEquiv.apply_symm_apply
        (g.trans f, (OrderIso.refl _).trans (OrderIso.refl _)))
    rw [h1, h2] at h'
    exact h'
  · intro _
    refine ⟨fun h₁ h₂ ↦ ?_⟩
    apply (vsuspensionHomeoEquiv (X := X) (by omega)).injective
    rw [vsuspensionHomeoEquiv_trans, vsuspensionHomeoEquiv_trans,
      AbelianHomeomorphismGroup.out, permFin2_comm]

/-- `AbelianDecoratedSuspension X` always has the homeomorphism fixed-point property. -/
theorem abelianDecoratedSuspension_hfpp :
    HomeomorphismFixedPointProperty (AbelianDecoratedSuspension X) :=
  vsuspension_homeomorphismFixedPointProperty (by omega)

end AbelianDecoratedSuspension

/-! #### Instantiation 3: `S₃`-decorated suspension (`A = Unit`, `B = VPoset 3`) -/

/-- The `S₃`-decorated suspension `(Unit ⊔ VPoset 3) ⋆ X`, with `Homeo ≅ Homeo(X) × S₃` and
a fixed closed pole. -/
abbrev S3DecoratedSuspension (X : Type*) := VSuspension 3 X

section S3DecoratedSuspension

variable [TopologicalSpace X]

/-- `S3DecoratedSuspension X` is never rigid. -/
theorem s3DecoratedSuspension_not_rigid :
    ¬RigidSpace (S3DecoratedSuspension X) := by
  intro _
  let σ : Equiv.Perm (Fin 3) := Equiv.swap 0 1
  have h := RigidSpace.out (combine (Homeomorph.refl X) (VPoset.liftPerm σ))
  have hp := congrArg (fun k ↦ k (.top (.inr (.leaf 0)))) h
  simp only [VPoset.liftPerm, Fin.isValue, Equiv.symm_swap, combine_top, RelIso.coe_fn_mk,
      Equiv.coe_fn_mk, Equiv.swap_apply_left, Homeomorph.refl_apply, id_eq,
      OrdinalSumLeft.top.injEq, PosetSum.inr.injEq, VPoset.leaf.injEq, one_ne_zero, σ] at hp

/-- `S3DecoratedSuspension X` never has an abelian homeomorphism group, because `S₃` embeds into
it. -/
theorem s3DecoratedSuspension_not_abelian :
    ¬AbelianHomeomorphismGroup (S3DecoratedSuspension X) := by
  intro _
  let σ₁ : Equiv.Perm (Fin 3) := Equiv.swap 0 1
  let σ₂ : Equiv.Perm (Fin 3) := Equiv.swap 1 2
  have h := AbelianHomeomorphismGroup.out
    (combine (Homeomorph.refl X) (VPoset.liftPerm σ₁))
    (combine (Homeomorph.refl X) (VPoset.liftPerm σ₂))
  have hp := congrArg (fun k ↦ k (.top (.inr (.leaf 0)))) h
  have hp' : (2 : Fin 3) = (Equiv.swap 0 1) ((Equiv.swap 1 2) (0 : Fin 3)) := by
    simpa [σ₁, σ₂, VPoset.liftPerm] using hp
  exact absurd hp' (by decide)

/-- `S3DecoratedSuspension X` always has the homeomorphism fixed-point property. -/
theorem s3DecoratedSuspension_hfpp :
    HomeomorphismFixedPointProperty (S3DecoratedSuspension X) :=
  vsuspension_homeomorphismFixedPointProperty (by omega)

end S3DecoratedSuspension

end DecoratedSuspension

end TopologyByExample
