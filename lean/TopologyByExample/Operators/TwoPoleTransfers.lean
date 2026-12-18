/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.LeafBundle013
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.SingularHomologyHurewicz
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import TopologyByExample.Theorems.SpecializationContractions
import TopologyByExample.Theorems.TinyBundle041
import Mathlib.Tactic.TypeStar

/-!
# Transfer theorems for the two-pole extension

This file establishes complete transfer theorems for `TopologyByExample.TwoPoleExtension`:

* **Homeomorphism group transfers (A1):** The autohomeomorphism group decomposes as
  `Homeo(TwoPoleExtension X) ≃ Homeo(X) × Equiv.Perm Bool`, yielding exact `iff` transfers for
  `FiniteHomeomorphismGroup`, `CountableHomeomorphismGroup`, `AbelianHomeomorphismGroup`,
  `TorsionHomeomorphismGroup`, `FinitelyManyOrbitsSpace`, and `HomeomorphismFixedPointProperty`,
  together with forced negations `¬RigidSpace` (unconditional) and `¬HomogeneousSpace`,
  `¬BihomogeneousSpace`, `¬StronglyTwoHomogeneousSpace`, `¬OpenOrbitsSpace` (for nonempty `X`).
* **Homology and homotopy transfers (A2):** Building on Mayer–Vietoris for the contractible
  two-patch cover, proves exact `iff` transfers for `AcyclicSpace`, `RationallyAcyclicSpace`,
  `TorsionFreeHomologySpace`, `FinitelyGeneratedHomologySpace`,
  `TrivialFirstHomologySpace (TwoPoleExtension X) ↔ PathPreconnectedSpace X`,
  `SimplyConnectedSpace (TwoPoleExtension X) ↔ PathConnectedSpace X`, and the Euler
  characteristic anti-transfer `EulerCharacteristicZeroSpace X → ¬EulerCharacteristicZeroSpace _`.
* **Elementary transfers (A4):** Exact `iff` transfers for `T0Space`, `AlexandrovDiscrete`,
  `FirstCountableTopology`, `SecondCountableTopology`, `SeparableSpace`, `Finite`, `Countable`,
  `HasIsolatedPoint` (nonempty), `PreirreducibleSpace` (nonempty), `LocallyConnectedSpace`,
  `LocallyPathConnectedSpace`, `BaireSpace`, `NoetherianSpace`, and forced negations `¬T1Space`
  (nonempty) and `¬UltraconnectedSpace`.

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.TwoPoleExtension

variable {X : Type*} [TopologicalSpace X]

/-! ### Basic structural lemmas -/

/-- Underlying set equivalence `TwoPoleExtension X ≃ X ⊕ Bool`. -/
def equivSumBool (X : Type*) : TwoPoleExtension X ≃ X ⊕ Bool where
  toFun
    | base x => Sum.inl x
    | pole b => Sum.inr b
  invFun
    | Sum.inl x => base x
    | Sum.inr b => pole b
  left_inv := by rintro (x | b) <;> rfl
  right_inv := by rintro (x | b) <;> rfl

/-- The open patch omitting the opposite pole. -/
private def patchSet (X : Type*) (b : Bool) : Set (TwoPoleExtension X) := {pole (!b)}ᶜ

private theorem isOpen_patchSet (b : Bool) : IsOpen (patchSet X b) := by
  refine ⟨?_, by simp [patchSet]⟩
  have he : base ⁻¹' patchSet X b = univ := by
    ext x
    simp only [patchSet, preimage_compl, mem_compl_iff, mem_preimage, mem_singleton_iff,
        reduceCtorEq, not_false_eq_true, mem_univ]
  rw [he]
  exact isOpen_univ

omit [TopologicalSpace X] in
private theorem pole_mem_patchSet (b : Bool) : pole b ∈ patchSet X b := by
  cases b <;> simp [patchSet]

omit [TopologicalSpace X] in
private theorem base_mem_patchSet (b : Bool) (x : X) : base x ∈ patchSet X b := by
  simp only [patchSet, mem_compl_iff, mem_singleton_iff, reduceCtorEq, not_false_eq_true]

private theorem patchSet_subset_of_isOpen {U : Set (TwoPoleExtension X)} (hU : IsOpen U)
    {b : Bool} (hb : pole b ∈ U) : patchSet X b ⊆ U := by
  rintro (x | c) hz
  · exact hU.2 b hb x
  · have hcb : c = b := by
      cases b <;> cases c <;> simp_all [patchSet]
    subst hcb
    exact hb

private theorem nhds_pole_eq (b : Bool) :
    𝓝 (pole b : TwoPoleExtension X) = 𝓟 (patchSet X b) := by
  refine le_antisymm ?_ ?_
  · exact le_principal_iff.mpr ((isOpen_patchSet b).mem_nhds (pole_mem_patchSet b))
  · intro s hs
    rcases mem_nhds_iff.mp hs with ⟨U, hUs, hUo, hbu⟩
    exact mem_principal.mpr ((patchSet_subset_of_isOpen hUo hbu).trans hUs)

omit [TopologicalSpace X] in
private theorem patchSet_cover : patchSet X false ∪ patchSet X true = univ := by
  ext z
  cases z with
  | pole b => cases b <;> simp [patchSet]
  | base _ => simp only [patchSet, Bool.not_false, Bool.not_true, mem_union, mem_compl_iff,
      mem_singleton_iff, reduceCtorEq, not_false_eq_true, or_self, mem_univ]

omit [TopologicalSpace X] in
private theorem patchSet_overlap : patchSet X false ∩ patchSet X true = range base := by
  ext z
  cases z with
  | pole b => cases b <;> simp [patchSet]
  | base x => simp only [patchSet, Bool.not_false, Bool.not_true, mem_inter_iff, mem_compl_iff,
      mem_singleton_iff, reduceCtorEq, not_false_eq_true, and_self, mem_range, base.injEq,
      exists_eq]

private theorem contractible_patchSet (b : Bool) : ContractibleSpace (patchSet X b) := by
  let p : patchSet X b := ⟨pole b, pole_mem_patchSet b⟩
  refine SpecializationContractions.contractible_of_extremum p (.inl fun x ↦ ?_)
  apply (subtype_specializes_iff _ _).mpr
  rcases x with ⟨x | c, hx⟩
  · exact specializes_iff_forall_open.mpr fun U hU hp ↦ hU.2 b hp x
  · have : c = b := by cases c <;> cases b <;> simp_all [patchSet]
    subst c
    exact specializes_rfl

private noncomputable def overlapHomeo (X : Type*) [TopologicalSpace X] :
    (patchSet X false ∩ patchSet X true : Set (TwoPoleExtension X)) ≃ₜ X := by
  have heq : patchSet X false ∩ patchSet X true = range base := patchSet_overlap
  exact (Homeomorph.setCongr heq).trans openEmbedding.isEmbedding.toHomeomorph.symm

/-- Every pole forms a closed singleton. -/
theorem isClosed_singleton_pole (b : Bool) : IsClosed ({pole b} : Set (TwoPoleExtension X)) := by
  rw [← isOpen_compl_iff]
  simpa only [isOpen_compl_iff, patchSet, Bool.not_not] using isOpen_patchSet (X := X) (!b)

/-- No point of the original space forms a closed singleton in the two-pole extension. -/
theorem not_isClosed_singleton_base (x : X) : ¬IsClosed ({base x} : Set (TwoPoleExtension X)) := by
  intro hc
  have ho : IsOpen ({base x}ᶜ : Set (TwoPoleExtension X)) := hc.isOpen_compl
  have hmem : pole true ∈ ({base x}ᶜ : Set (TwoPoleExtension X)) := by simp only [mem_compl_iff,
      mem_singleton_iff, reduceCtorEq, not_false_eq_true]
  exact (ho.2 true hmem x) rfl

/-- The closed points of `TwoPoleExtension X` are precisely the two poles. -/
theorem isClosed_singleton_iff (z : TwoPoleExtension X) :
    IsClosed ({z} : Set (TwoPoleExtension X)) ↔ ∃ b, z = pole b := by
  cases z with
  | base x =>
    simp only [not_isClosed_singleton_base x, reduceCtorEq, exists_const]
  | pole b =>
    simp only [isClosed_singleton_pole b, pole.injEq, exists_eq']

/-- When `X` is nonempty, the embedded copy of `X` is dense in `TwoPoleExtension X`. -/
theorem dense_range_base [Nonempty X] : Dense (range (base : X → TwoPoleExtension X)) := by
  rw [dense_iff_inter_open]
  intro U hU ⟨z, hz⟩
  cases z with
  | base x => exact ⟨base x, hz, ⟨x, rfl⟩⟩
  | pole b =>
    obtain ⟨x⟩ := ‹Nonempty X›
    exact ⟨base x, hU.2 b hz x, ⟨x, rfl⟩⟩

private theorem nonempty_of_connected [ConnectedSpace (TwoPoleExtension X)] : Nonempty X := by
  by_contra hne
  have : IsEmpty X := not_nonempty_iff.mp hne
  have hclopen : IsClopen ({pole true} : Set (TwoPoleExtension X)) := by
    refine ⟨isClosed_singleton_pole true, ?_⟩
    refine ⟨by simp only [isOpen_discrete], fun b hb x ↦ (IsEmpty.false x).elim⟩
  have heq := isClopen_iff.mp hclopen
  rcases heq with h0 | h1
  · exact absurd (Set.mem_singleton (pole true)) (by rw [h0]; simp)
  · have hmem : pole false ∈ ({pole true} : Set (TwoPoleExtension X)) := h1.symm ▸ mem_univ _
    simp only [mem_singleton_iff, pole.injEq, Bool.false_eq_true] at hmem

/-! ### Programme A1: Homeomorphism group decomposition and transfers -/

/-- Combine an autohomeomorphism of `X` and a permutation of the two poles into an
autohomeomorphism of `TwoPoleExtension X`. -/
def combine (f : X ≃ₜ X) (σ : Equiv.Perm Bool) : TwoPoleExtension X ≃ₜ TwoPoleExtension X where
  toFun
    | base x => base (f x)
    | pole b => pole (σ b)
  invFun
    | base x => base (f.symm x)
    | pole b => pole (σ.symm b)
  left_inv := by rintro (x | b) <;> simp
  right_inv := by rintro (x | b) <;> simp
  continuous_toFun := continuous_def.mpr fun U hU ↦
    ⟨by
      have heq : base ⁻¹' ((fun z ↦ match z with
          | base x => base (f x) | pole b => pole (σ b)) ⁻¹' U) =
          f ⁻¹' (base ⁻¹' U) := rfl
      rw [heq]
      exact hU.1.preimage f.continuous,
     fun b hb x ↦ hU.2 (σ b) hb (f x)⟩
  continuous_invFun := continuous_def.mpr fun U hU ↦
    ⟨by
      have heq : base ⁻¹' ((fun z ↦ match z with
          | base x => base (f.symm x) | pole b => pole (σ.symm b)) ⁻¹' U) =
          f.symm ⁻¹' (base ⁻¹' U) := rfl
      rw [heq]
      exact hU.1.preimage f.symm.continuous,
     fun b hb x ↦ hU.2 (σ.symm b) hb (f.symm x)⟩

@[simp]
theorem combine_base (f : X ≃ₜ X) (σ : Equiv.Perm Bool) (x : X) :
    combine f σ (base x) = base (f x) := rfl

@[simp]
theorem combine_pole (f : X ≃ₜ X) (σ : Equiv.Perm Bool) (b : Bool) :
    combine f σ (pole b) = pole (σ b) := rfl

theorem combine_refl : combine (Homeomorph.refl X) (1 : Equiv.Perm Bool) = Homeomorph.refl _ := by
  ext z
  cases z <;> rfl

theorem combine_trans (f₁ f₂ : X ≃ₜ X) (σ₁ σ₂ : Equiv.Perm Bool) :
    (combine f₁ σ₁).trans (combine f₂ σ₂) = combine (f₁.trans f₂) (σ₂ * σ₁) := by
  ext z
  cases z <;> rfl

theorem combine_symm (f : X ≃ₜ X) (σ : Equiv.Perm Bool) :
    (combine f σ).symm = combine f.symm σ⁻¹ := by
  ext z
  cases z <;> rfl

/-- Every autohomeomorphism of `TwoPoleExtension X` maps each pole to a pole. -/
theorem homeo_maps_pole (h : TwoPoleExtension X ≃ₜ TwoPoleExtension X) (b : Bool) :
    ∃ c : Bool, h (pole b) = pole c := by
  have hc : IsClosed ({h (pole b)} : Set (TwoPoleExtension X)) := by
    have : h '' ({pole b} : Set (TwoPoleExtension X)) = {h (pole b)} := image_singleton
    rw [← this]
    exact h.isClosedMap _ (isClosed_singleton_pole b)
  exact (isClosed_singleton_iff (h (pole b))).mp hc

/-- Every autohomeomorphism of `TwoPoleExtension X` maps each base point to a base point. -/
theorem homeo_maps_base (h : TwoPoleExtension X ≃ₜ TwoPoleExtension X) (x : X) :
    ∃ y : X, h (base x) = base y := by
  cases hz : h (base x) with
  | base y => exact ⟨y, rfl⟩
  | pole c =>
    exfalso
    obtain ⟨b, hb⟩ := homeo_maps_pole h.symm c
    have h1 : base x = pole b := by
      calc base x = h.symm (h (base x)) := (h.symm_apply_apply _).symm
        _ = h.symm (pole c) := by rw [hz]
        _ = pole b := hb
    nomatch h1

/-- Extract the induced autohomeomorphism on `X` from an autohomeomorphism of
`TwoPoleExtension X`. -/
noncomputable def restrictBase (h : TwoPoleExtension X ≃ₜ TwoPoleExtension X) : X ≃ₜ X where
  toFun x := (homeo_maps_base h x).choose
  invFun y := (homeo_maps_base h.symm y).choose
  left_inv x := by
    have h1 : h (base x) = base ((homeo_maps_base h x).choose) := (homeo_maps_base h x).choose_spec
    have h2 : h.symm (base ((homeo_maps_base h x).choose)) =
        base ((homeo_maps_base h.symm ((homeo_maps_base h x).choose)).choose) :=
      (homeo_maps_base h.symm _).choose_spec
    have h3 : base x = base ((homeo_maps_base h.symm ((homeo_maps_base h x).choose)).choose) := by
      rw [← h2, ← h1, h.symm_apply_apply]
    exact (base.inj h3).symm
  right_inv y := by
    have h1 : h.symm (base y) = base ((homeo_maps_base h.symm y).choose) :=
      (homeo_maps_base h.symm y).choose_spec
    have h2 : h (base ((homeo_maps_base h.symm y).choose)) =
        base ((homeo_maps_base h ((homeo_maps_base h.symm y).choose)).choose) :=
      (homeo_maps_base h _).choose_spec
    have h3 : base y = base ((homeo_maps_base h ((homeo_maps_base h.symm y).choose)).choose) := by
      rw [← h2, ← h1, h.apply_symm_apply]
    exact (base.inj h3).symm
  continuous_toFun := by
    rw [openEmbedding.isEmbedding.continuous_iff]
    have heq : (base ∘ fun x ↦ (homeo_maps_base h x).choose) = h ∘ base := by
      funext x
      exact (homeo_maps_base h x).choose_spec.symm
    rw [heq]
    exact h.continuous.comp openEmbedding.continuous
  continuous_invFun := by
    rw [openEmbedding.isEmbedding.continuous_iff]
    have heq : (base ∘ fun y ↦ (homeo_maps_base h.symm y).choose) = h.symm ∘ base := by
      funext y
      exact (homeo_maps_base h.symm y).choose_spec.symm
    rw [heq]
    exact h.symm.continuous.comp openEmbedding.continuous

/-- Extract the induced permutation of the two poles from an autohomeomorphism of
`TwoPoleExtension X`. -/
noncomputable def restrictPole (h : TwoPoleExtension X ≃ₜ TwoPoleExtension X) :
    Equiv.Perm Bool where
  toFun b := (homeo_maps_pole h b).choose
  invFun c := (homeo_maps_pole h.symm c).choose
  left_inv b := by
    have h1 := (homeo_maps_pole h b).choose_spec
    have h2 := (homeo_maps_pole h.symm ((homeo_maps_pole h b).choose)).choose_spec
    have h3 : (pole b : TwoPoleExtension X) =
        pole ((homeo_maps_pole h.symm ((homeo_maps_pole h b).choose)).choose) := by
      rw [← h2, ← h1, h.symm_apply_apply]
    exact (pole.inj h3).symm
  right_inv c := by
    have h1 := (homeo_maps_pole h.symm c).choose_spec
    have h2 := (homeo_maps_pole h ((homeo_maps_pole h.symm c).choose)).choose_spec
    have h3 : (pole c : TwoPoleExtension X) =
        pole ((homeo_maps_pole h ((homeo_maps_pole h.symm c).choose)).choose) := by
      rw [← h2, ← h1, h.apply_symm_apply]
    exact (pole.inj h3).symm

/-- Decomposition of the autohomeomorphism group of `TwoPoleExtension X` as
`Homeo(X) × Equiv.Perm Bool`. -/
noncomputable def homeoEquiv :
    (TwoPoleExtension X ≃ₜ TwoPoleExtension X) ≃ (X ≃ₜ X) × Equiv.Perm Bool where
  toFun h := (restrictBase h, restrictPole h)
  invFun p := combine p.1 p.2
  left_inv h := by
    ext z
    cases z with
    | base x =>
      change base ((homeo_maps_base h x).choose) = h (base x)
      exact (homeo_maps_base h x).choose_spec.symm
    | pole b =>
      change pole ((homeo_maps_pole h b).choose) = h (pole b)
      exact (homeo_maps_pole h b).choose_spec.symm
  right_inv p := by
    rcases p with ⟨f, σ⟩
    ext x
    · change (homeo_maps_base (combine f σ) x).choose = f x
      exact base.inj (homeo_maps_base (combine f σ) x).choose_spec.symm
    · change (homeo_maps_pole (combine f σ) x).choose = σ x
      exact pole.inj (homeo_maps_pole (combine f σ) x).choose_spec.symm

theorem homeoEquiv_symm_apply (p : (X ≃ₜ X) × Equiv.Perm Bool) :
    homeoEquiv.symm p = combine p.1 p.2 := rfl

theorem homeoEquiv_trans (h₁ h₂ : TwoPoleExtension X ≃ₜ TwoPoleExtension X) :
    homeoEquiv (h₁.trans h₂) =
      ((homeoEquiv h₁).1.trans (homeoEquiv h₂).1, (homeoEquiv h₂).2 * (homeoEquiv h₁).2) := by
  apply homeoEquiv.symm.injective
  rw [Equiv.symm_apply_apply, homeoEquiv_symm_apply, ← combine_trans]
  have h1 : combine (homeoEquiv h₁).1 (homeoEquiv h₁).2 = h₁ := homeoEquiv.symm_apply_apply h₁
  have h2 : combine (homeoEquiv h₂).1 (homeoEquiv h₂).2 = h₂ := homeoEquiv.symm_apply_apply h₂
  rw [h1, h2]

private theorem permBool_comm (σ τ : Equiv.Perm Bool) : σ * τ = τ * σ := by
  ext b
  have hσ : σ = 1 ∨ σ = Equiv.swap true false := by
    cases h : σ true with
    | true =>
      left
      ext c
      cases c with
      | true => exact h
      | false =>
        cases hf : σ false with
        | false => rfl
        | true => exact absurd (σ.injective (hf.trans h.symm)) (by decide)
    | false =>
      right
      ext c
      cases c with
      | true => simpa only [Equiv.swap_apply_left] using h
      | false =>
        cases hf : σ false with
        | true => simp only [Equiv.swap_apply_right]
        | false => exact absurd (σ.injective (hf.trans h.symm)) (by decide)
  rcases hσ with rfl | rfl
  · simp only [one_mul, mul_one]
  · cases hτ : τ true with
    | true =>
      have hτ1 : τ = 1 := by
        ext c
        cases c with
        | true => exact hτ
        | false =>
          cases hf : τ false with
          | false => rfl
          | true => exact absurd (τ.injective (hf.trans hτ.symm)) (by decide)
      simp only [hτ1, mul_one, one_mul]
    | false =>
      have hτs : τ = Equiv.swap true false := by
        ext c
        cases c with
        | true => simpa only [Equiv.swap_apply_left] using hτ
        | false =>
          cases hf : τ false with
          | true => simp only [Equiv.swap_apply_right]
          | false => exact absurd (τ.injective (hf.trans hτ.symm)) (by decide)
      simp only [hτs, Equiv.swap_mul_self, Equiv.Perm.coe_one, id_eq]

private theorem permBool_sq (σ : Equiv.Perm Bool) (b : Bool) : σ (σ b) = b := by
  cases h : σ true with
  | true =>
    have h1 : σ = 1 := by
      ext c
      cases c with
      | true => exact h
      | false =>
        cases hf : σ false with
        | false => rfl
        | true => exact absurd (σ.injective (hf.trans h.symm)) (by decide)
    simp only [h1, Equiv.Perm.coe_one, id_eq]
  | false =>
    have hs : σ = Equiv.swap true false := by
      ext c
      cases c with
      | true => simpa only [Equiv.swap_apply_left] using h
      | false =>
        cases hf : σ false with
        | true => simp only [Equiv.swap_apply_right]
        | false => exact absurd (σ.injective (hf.trans h.symm)) (by decide)
    rw [hs]
    cases b <;> decide

private theorem combine_iterate_base (f : X ≃ₜ X) (σ : Equiv.Perm Bool) (n : ℕ) (x : X) :
    (combine f σ : TwoPoleExtension X → TwoPoleExtension X)^[n] (base x) =
      base ((f : X → X)^[n] x) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [Function.iterate_succ_apply', Function.iterate_succ_apply', ih]
    rfl

private theorem combine_iterate_pole (f : X ≃ₜ X) (σ : Equiv.Perm Bool) (n : ℕ) (b : Bool) :
    (combine f σ : TwoPoleExtension X → TwoPoleExtension X)^[n] (pole b) =
      pole ((σ : Bool → Bool)^[n] b) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [Function.iterate_succ_apply', Function.iterate_succ_apply', ih]
    rfl

/-- `TwoPoleExtension X` has a finite homeomorphism group iff `X` does. -/
theorem finiteHomeomorphismGroup_iff :
    FiniteHomeomorphismGroup (TwoPoleExtension X) ↔ FiniteHomeomorphismGroup X := by
  constructor
  · intro h
    have : Finite ((X ≃ₜ X) × Equiv.Perm Bool) :=
      @Finite.of_equiv _ _ h.out homeoEquiv
    exact ⟨Finite.of_injective (fun f : X ≃ₜ X ↦ (f, (1 : Equiv.Perm Bool)))
      fun _ _ h ↦ (Prod.mk.inj h).1⟩
  · intro h
    have := h.out
    exact ⟨Finite.of_equiv _ homeoEquiv.symm⟩

/-- `TwoPoleExtension X` has a countable homeomorphism group iff `X` does. -/
theorem countableHomeomorphismGroup_iff :
    CountableHomeomorphismGroup (TwoPoleExtension X) ↔ CountableHomeomorphismGroup X := by
  constructor
  · intro h
    have : Countable ((X ≃ₜ X) × Equiv.Perm Bool) :=
      @Countable.of_equiv _ _ h.out homeoEquiv
    exact ⟨Function.Injective.countable (f := fun f : X ≃ₜ X ↦ (f, (1 : Equiv.Perm Bool)))
      fun _ _ h ↦ (Prod.mk.inj h).1⟩
  · intro h
    have := h.out
    exact ⟨Countable.of_equiv _ homeoEquiv.symm⟩

/-- `TwoPoleExtension X` has an abelian homeomorphism group iff `X` does. -/
theorem abelianHomeomorphismGroup_iff :
    AbelianHomeomorphismGroup (TwoPoleExtension X) ↔ AbelianHomeomorphismGroup X := by
  constructor
  · intro _
    refine ⟨fun f g ↦ ?_⟩
    have h := AbelianHomeomorphismGroup.out (combine f 1) (combine g 1)
    rw [combine_trans, combine_trans] at h
    have h' := congrArg (fun k ↦ (homeoEquiv k).1) h
    change (homeoEquiv (homeoEquiv.symm (f.trans g, (1 : Equiv.Perm Bool) * 1))).1 =
      (homeoEquiv (homeoEquiv.symm (g.trans f, (1 : Equiv.Perm Bool) * 1))).1 at h'
    simpa using h'
  · intro _
    refine ⟨fun h₁ h₂ ↦ ?_⟩
    apply homeoEquiv.injective
    rw [homeoEquiv_trans, homeoEquiv_trans, AbelianHomeomorphismGroup.out, permBool_comm]

/-- `TwoPoleExtension X` has a torsion homeomorphism group iff `X` does. -/
theorem torsionHomeomorphismGroup_iff :
    TorsionHomeomorphismGroup (TwoPoleExtension X) ↔ TorsionHomeomorphismGroup X := by
  constructor
  · intro _
    refine ⟨fun f ↦ ?_⟩
    obtain ⟨n, hn, hfn⟩ := TorsionHomeomorphismGroup.out (combine f 1)
    refine ⟨n, hn, funext fun x ↦ ?_⟩
    have hx := congrFun hfn (base x)
    rw [combine_iterate_base] at hx
    exact base.inj hx
  · intro _
    refine ⟨fun h ↦ ?_⟩
    set f := (homeoEquiv h).1
    set σ := (homeoEquiv h).2
    have hEq : h = combine f σ := (homeoEquiv.symm_apply_apply h).symm
    obtain ⟨n, hn, hfn⟩ := TorsionHomeomorphismGroup.out f
    refine ⟨2 * n, by omega, funext fun z ↦ ?_⟩
    rw [hEq]
    cases z with
    | base x =>
      rw [combine_iterate_base, mul_comm, Function.iterate_mul]
      have hf2 : ((f : X → X)^[n])^[2] x = x := by
        rw [hfn]
        simp
      rw [hf2]
      rfl
    | pole b =>
      rw [combine_iterate_pole, Function.iterate_mul]
      have hσ2 : (σ : Bool → Bool)^[2] = id := funext (permBool_sq σ)
      rw [hσ2]
      simp only [iterate_id, id_eq]

/-- `TwoPoleExtension X` has finitely many homeomorphism orbits iff `X` does. -/
theorem finitelyManyOrbitsSpace_iff :
    FinitelyManyOrbitsSpace (TwoPoleExtension X) ↔ FinitelyManyOrbitsSpace X := by
  rw [finitelyManyOrbitsSpace_iff_exists_finite_set, finitelyManyOrbitsSpace_iff_exists_finite_set]
  constructor
  · rintro ⟨S, hSf, hScov⟩
    refine ⟨base ⁻¹' S,
      hSf.preimage (show Function.Injective (base : X → TwoPoleExtension X) from
        fun _ _ h ↦ base.inj h).injOn, fun x ↦ ?_⟩
    obtain ⟨s, hsS, h, hhs⟩ := hScov (base x)
    cases s with
    | pole b =>
      exfalso
      obtain ⟨c, hc⟩ := homeo_maps_pole h b
      rw [hc] at hhs
      nomatch hhs
    | base a =>
      refine ⟨a, hsS, (homeoEquiv h).1, base.inj ?_⟩
      have hEq : h = combine (homeoEquiv h).1 (homeoEquiv h).2 :=
        (homeoEquiv.symm_apply_apply h).symm
      rw [hEq, combine_base] at hhs
      exact hhs
  · rintro ⟨S, hSf, hScov⟩
    refine ⟨insert (pole true) (base '' S), (hSf.image _).insert _, fun z ↦ ?_⟩
    cases z with
    | pole b =>
      cases b with
      | true => exact ⟨pole true, mem_insert _ _, Homeomorph.refl _, rfl⟩
      | false =>
        exact ⟨pole true, mem_insert _ _, combine (Homeomorph.refl X) (Equiv.swap true false),
          by simp⟩
    | base x =>
      obtain ⟨a, haS, f, hfa⟩ := hScov x
      exact ⟨base a, mem_insert_of_mem _ ⟨a, haS, rfl⟩, combine f 1, by simp [hfa]⟩

/-- `TwoPoleExtension X` has the homeomorphism fixed-point property iff `X` does. -/
theorem homeomorphismFixedPointProperty_iff :
    HomeomorphismFixedPointProperty (TwoPoleExtension X) ↔ HomeomorphismFixedPointProperty X := by
  constructor
  · intro _
    refine ⟨fun f ↦ ?_⟩
    obtain ⟨z, hz⟩ :=
      HomeomorphismFixedPointProperty.out (combine f (Equiv.swap true false))
    cases z with
    | base x => exact ⟨x, base.inj hz⟩
    | pole b =>
      exfalso
      cases b <;> simp at hz
  · intro _
    refine ⟨fun h ↦ ?_⟩
    obtain ⟨x, hx⟩ := HomeomorphismFixedPointProperty.out (homeoEquiv h).1
    refine ⟨base x, ?_⟩
    have hEq : h = combine (homeoEquiv h).1 (homeoEquiv h).2 :=
      (homeoEquiv.symm_apply_apply h).symm
    rw [hEq, combine_base, hx]

/-- No two-pole extension is rigid, since swapping the two poles is a nontrivial
autohomeomorphism. -/
theorem not_rigidSpace : ¬RigidSpace (TwoPoleExtension X) := by
  intro _
  have h := RigidSpace.out (combine (Homeomorph.refl X) (Equiv.swap true false))
  have hp := congrArg (fun k ↦ k (pole true)) h
  simp only [combine_pole, Equiv.swap_apply_left, Homeomorph.refl_apply, id_eq, pole.injEq,
      Bool.false_eq_true] at hp

/-- The two-pole extension of a nonempty space is not homogeneous. -/
theorem not_homogeneousSpace [Nonempty X] : ¬HomogeneousSpace (TwoPoleExtension X) := by
  intro _
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨h, hh⟩ := HomogeneousSpace.out (pole true : TwoPoleExtension X) (base x)
  obtain ⟨c, hc⟩ := homeo_maps_pole h true
  rw [hc] at hh
  nomatch hh

/-- The two-pole extension of a nonempty space is not bihomogeneous. -/
theorem not_bihomogeneousSpace [Nonempty X] : ¬BihomogeneousSpace (TwoPoleExtension X) := by
  intro _
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨h, hh, _⟩ := BihomogeneousSpace.out (pole true : TwoPoleExtension X) (base x)
  obtain ⟨c, hc⟩ := homeo_maps_pole h true
  rw [hc] at hh
  nomatch hh

/-- The two-pole extension of a nonempty space is not strongly 2-homogeneous. -/
theorem not_stronglyTwoHomogeneousSpace [Nonempty X] :
    ¬StronglyTwoHomogeneousSpace (TwoPoleExtension X) := by
  intro _
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨h, hh, _⟩ := StronglyTwoHomogeneousSpace.out
    (pole true : TwoPoleExtension X) (pole false) (base x) (pole false)
    (by simp) (by simp)
  obtain ⟨c, hc⟩ := homeo_maps_pole h true
  rw [hc] at hh
  nomatch hh

/-- The two-pole extension of a nonempty space does not have open homeomorphism orbits. -/
theorem not_openOrbitsSpace [Nonempty X] : ¬OpenOrbitsSpace (TwoPoleExtension X) := by
  intro _
  obtain ⟨x⟩ := ‹Nonempty X›
  have hopen := OpenOrbitsSpace.out (pole true : TwoPoleExtension X)
  have hmem : pole true ∈ {y : TwoPoleExtension X |
      ∃ h : TwoPoleExtension X ≃ₜ TwoPoleExtension X, h (pole true) = y} :=
    ⟨Homeomorph.refl _, rfl⟩
  obtain ⟨h, hh⟩ := hopen.2 true hmem x
  obtain ⟨c, hc⟩ := homeo_maps_pole h true
  rw [hc] at hh
  nomatch hh

theorem homeoEquiv_symm (h : TwoPoleExtension X ≃ₜ TwoPoleExtension X) :
    homeoEquiv h.symm = ((homeoEquiv h).1.symm, (homeoEquiv h).2⁻¹) := by
  apply homeoEquiv.symm.injective
  rw [Equiv.symm_apply_apply, homeoEquiv_symm_apply, ← combine_symm]
  have h1 : combine (homeoEquiv h).1 (homeoEquiv h).2 = h := homeoEquiv.symm_apply_apply h
  rw [h1]

/-- `TwoPoleExtension X` has a compact-open topological homeomorphism group iff `X` does. -/
theorem compactOpenHomeoGroup_iff :
    CompactOpenHomeoGroup (TwoPoleExtension X) ↔ CompactOpenHomeoGroup X := by
  let _ : TopologicalSpace (TwoPoleExtension X ≃ₜ TwoPoleExtension X) :=
    compactOpenHomeoTopology (TwoPoleExtension X)
  let _ : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  let _ : TopologicalSpace (Equiv.Perm Bool) := ⊥
  have : DiscreteTopology (Equiv.Perm Bool) := ⟨rfl⟩
  let e : (TwoPoleExtension X ≃ₜ TwoPoleExtension X) ≃ (X ≃ₜ X) × Equiv.Perm Bool := homeoEquiv
  have he_base : ∀ (h : TwoPoleExtension X ≃ₜ TwoPoleExtension X) (x : X),
      base ((e h).1 x) = h (base x) := fun h x ↦
    congrArg (fun k : TwoPoleExtension X ≃ₜ TwoPoleExtension X ↦ k (base x))
      (e.symm_apply_apply h)
  have he_pole : ∀ (h : TwoPoleExtension X ≃ₜ TwoPoleExtension X) (b : Bool),
      pole ((e h).2 b) = h (pole b) := fun h b ↦
    congrArg (fun k : TwoPoleExtension X ≃ₜ TwoPoleExtension X ↦ k (pole b))
      (e.symm_apply_apply h)
  have hcont_to1 : Continuous (fun h ↦ (e h).1) := by
    rw [continuous_induced_rng]
    change Continuous (fun h : TwoPoleExtension X ≃ₜ TwoPoleExtension X ↦ (e h).1.toContinuousMap)
    rw [ContinuousMap.compactOpen_eq, continuous_generateFrom_iff]
    rintro _ ⟨K, hKc, U, hUo, rfl⟩
    have hUo' : IsOpen (base '' U : Set (TwoPoleExtension X)) := openEmbedding.isOpenMap U hUo
    have heq : (fun h : TwoPoleExtension X ≃ₜ TwoPoleExtension X ↦ (e h).1.toContinuousMap) ⁻¹'
        {f : C(X, X) | MapsTo f K U} =
        Homeomorph.toContinuousMap ⁻¹'
          {g : C(TwoPoleExtension X, TwoPoleExtension X) |
            MapsTo g (base '' K) (base '' U)} := by
      ext h
      simp only [mem_preimage, mem_ofPred_eq, MapsTo, Homeomorph.coe_toContinuousMap]
      constructor
      · rintro hh _ ⟨x, hxK, rfl⟩
        exact ⟨(e h).1 x, hh hxK, he_base h x⟩
      · intro hh x hxK
        obtain ⟨y, hyU, hy⟩ := hh ⟨x, hxK, rfl⟩
        exact base.inj ((he_base h x).trans hy.symm) ▸ hyU
    rw [heq]
    exact (ContinuousMap.isOpen_setOfPred_mapsTo
      (hKc.image openEmbedding.continuous) hUo').preimage continuous_induced_dom
  have hcont_to2 : Continuous (fun h ↦ (e h).2) := by
    rw [continuous_discrete_rng]
    intro σ
    have heq : (fun h : TwoPoleExtension X ≃ₜ TwoPoleExtension X ↦ (e h).2) ⁻¹' {σ} =
        ⋂ b : Bool, Homeomorph.toContinuousMap ⁻¹'
          {g : C(TwoPoleExtension X, TwoPoleExtension X) |
            MapsTo g {pole b} (patchSet X (σ b))} := by
      ext h
      simp only [mem_preimage, mem_singleton_iff, mem_iInter, mem_ofPred_eq, MapsTo,
        Homeomorph.coe_toContinuousMap, forall_eq]
      constructor
      · intro hσ b
        rw [← he_pole h b, hσ]
        exact pole_mem_patchSet (σ b)
      · intro hb
        ext b
        have hmem : pole ((e h).2 b) ∈ patchSet X (σ b) := (he_pole h b).symm ▸ hb b
        cases h1 : (e h).2 b <;> cases h2 : σ b <;> simp_all [patchSet]
    rw [heq]
    refine isOpen_iInter_of_finite fun b ↦ ?_
    exact (ContinuousMap.isOpen_setOfPred_mapsTo
      isCompact_singleton (isOpen_patchSet (σ b))).preimage continuous_induced_dom
  have hcont_inv : Continuous e.symm := by
    rw [continuous_prod_of_discrete_right]
    intro σ
    rw [continuous_induced_rng]
    change Continuous (fun f : X ≃ₜ X ↦ (combine f σ).toContinuousMap)
    rw [ContinuousMap.compactOpen_eq, continuous_generateFrom_iff]
    rintro _ ⟨K, hKc, U, hUo, rfl⟩
    by_cases hpU : ∃ b : Bool, pole b ∈ U
    · obtain ⟨b₀, hb₀U⟩ := hpU
      have hbaseU : ∀ x : X, base x ∈ U := fun x ↦ hUo.2 b₀ hb₀U x
      by_cases hcond : ∀ b : Bool, pole b ∈ K → pole (σ b) ∈ U
      · have huniv : (fun f : X ≃ₜ X ↦ (combine f σ).toContinuousMap) ⁻¹'
            {g : C(TwoPoleExtension X, TwoPoleExtension X) | MapsTo g K U} = univ := by
          ext f
          simp only [mem_preimage, mem_ofPred_eq, MapsTo, Homeomorph.coe_toContinuousMap,
            mem_univ, iff_true]
          rintro (x | b) hz
          · exact hbaseU (f x)
          · exact hcond b hz
        rw [huniv]
        exact isOpen_univ
      · have hemp : (fun f : X ≃ₜ X ↦ (combine f σ).toContinuousMap) ⁻¹'
            {g : C(TwoPoleExtension X, TwoPoleExtension X) | MapsTo g K U} = ∅ := by
          ext f
          simp only [mem_preimage, mem_ofPred_eq, MapsTo, Homeomorph.coe_toContinuousMap,
            mem_empty_iff_false, iff_false]
          intro hmap
          exact hcond fun b hbK ↦ hmap hbK
        rw [hemp]
        exact isOpen_empty
    · push Not at hpU
      by_cases hpK : ∃ b : Bool, pole b ∈ K
      · obtain ⟨b₀, hb₀K⟩ := hpK
        have hemp : (fun f : X ≃ₜ X ↦ (combine f σ).toContinuousMap) ⁻¹'
            {g : C(TwoPoleExtension X, TwoPoleExtension X) | MapsTo g K U} = ∅ := by
          ext f
          simp only [mem_preimage, mem_ofPred_eq, MapsTo, Homeomorph.coe_toContinuousMap,
            mem_empty_iff_false, iff_false]
          intro hmap
          exact hpU (σ b₀) (hmap hb₀K)
        rw [hemp]
        exact isOpen_empty
      · push Not at hpK
        have hKsub : K = base '' (base ⁻¹' K) := by
          ext z
          cases z with
          | base x => simp only [mem_image, mem_preimage, base.injEq, exists_eq_right]
          | pole b => simp only [hpK b, mem_image, mem_preimage, reduceCtorEq, and_false,
              exists_false]
        have hK₀c : IsCompact (base ⁻¹' K) :=
          openEmbedding.isEmbedding.isCompact_iff.mpr (hKsub ▸ hKc)
        have heq : (fun f : X ≃ₜ X ↦ (combine f σ).toContinuousMap) ⁻¹'
            {g : C(TwoPoleExtension X, TwoPoleExtension X) | MapsTo g K U} =
            Homeomorph.toContinuousMap ⁻¹'
              {f : C(X, X) | MapsTo f (base ⁻¹' K) (base ⁻¹' U)} := by
          ext f
          simp only [mem_preimage, mem_ofPred_eq, MapsTo, Homeomorph.coe_toContinuousMap]
          constructor
          · intro hmap x hxK
            exact hmap hxK
          · rintro hmap (x | b) hz
            · exact hmap hz
            · exact (hpK b hz).elim
        rw [heq]
        exact (ContinuousMap.isOpen_setOfPred_mapsTo hK₀c hUo.1).preimage continuous_induced_dom
  constructor
  · intro hco
    refine ⟨?_, ?_⟩
    · have h1 : (fun p : (X ≃ₜ X) × (X ≃ₜ X) ↦ p.1.trans p.2) =
          (fun h ↦ (e h).1) ∘
            (fun q : (TwoPoleExtension X ≃ₜ TwoPoleExtension X) ×
              (TwoPoleExtension X ≃ₜ TwoPoleExtension X) ↦ q.1.trans q.2) ∘
            (fun p ↦ (e.symm (p.1, 1), e.symm (p.2, 1))) := by
        ext ⟨f, g⟩ x
        simp only [comp_apply, e, homeoEquiv_trans, Equiv.apply_symm_apply]
      rw [h1]
      exact hcont_to1.comp (hco.continuous_comp.comp
        ((hcont_inv.comp (continuous_fst.prodMk continuous_const)).prodMk
          (hcont_inv.comp (continuous_snd.prodMk continuous_const))))
    · have h1 : (fun f : X ≃ₜ X ↦ f.symm) =
          (fun h ↦ (e h).1) ∘ (fun g ↦ g.symm) ∘ (fun f ↦ e.symm (f, 1)) := by
        ext f x
        simp only [comp_apply, e, homeoEquiv_symm, Equiv.apply_symm_apply]
      rw [h1]
      exact hcont_to1.comp (hco.continuous_symm.comp
        (hcont_inv.comp (continuous_id.prodMk continuous_const)))
  · intro hco
    refine ⟨?_, ?_⟩
    · have h1 : (fun q : (TwoPoleExtension X ≃ₜ TwoPoleExtension X) ×
          (TwoPoleExtension X ≃ₜ TwoPoleExtension X) ↦ q.1.trans q.2) =
          e.symm ∘ (fun q ↦ ((e q.1).1.trans (e q.2).1, (e q.2).2 * (e q.1).2)) := by
        funext ⟨h₁, h₂⟩
        simp only [comp_apply, e, ← homeoEquiv_trans, Equiv.symm_apply_apply]
      rw [h1]
      exact hcont_inv.comp
        ((hco.continuous_comp.comp
            ((hcont_to1.comp continuous_fst).prodMk (hcont_to1.comp continuous_snd))).prodMk
          ((continuous_of_discreteTopology
              (f := fun p : Equiv.Perm Bool × Equiv.Perm Bool ↦ p.1 * p.2)).comp
            ((hcont_to2.comp continuous_snd).prodMk (hcont_to2.comp continuous_fst))))
    · have h1 : (fun g : TwoPoleExtension X ≃ₜ TwoPoleExtension X ↦ g.symm) =
          e.symm ∘ (fun g ↦ ((e g).1.symm, (e g).2⁻¹)) := by
        funext g
        simp only [comp_apply, e, ← homeoEquiv_symm, Equiv.symm_apply_apply]
      rw [h1]
      exact hcont_inv.comp
        ((hco.continuous_symm.comp hcont_to1).prodMk
          ((continuous_of_discreteTopology (f := fun σ : Equiv.Perm Bool ↦ σ⁻¹)).comp hcont_to2))

/-! ### Programme A2: Homology and homotopy transfers -/

private theorem mem_ker_mayerVietorisIn_zero_iff (R : Type) [CommRing R]
    (a : SingularHomology R (patchSet X false ∩ patchSet X true : Set (TwoPoleExtension X)) 0) :
    a ∈ LinearMap.ker (mayerVietorisIn R (patchSet X false) (patchSet X true) 0) ↔
      singularHomologyZeroAug R (patchSet X false ∩ patchSet X true : Set (TwoPoleExtension X)) a =
        0 := by
  have := contractible_patchSet (X := X) false
  have := contractible_patchSet (X := X) true
  rw [LinearMap.mem_ker, mayerVietorisIn_apply, Prod.mk_eq_zero, neg_eq_zero]
  constructor
  · rintro ⟨h1, _⟩
    have haug := congrArg (singularHomologyZeroAug R (patchSet X false : Set _)) h1
    rw [singularHomologyZeroAug_naturality, map_zero] at haug
    exact haug
  · intro ha
    constructor
    · apply (pathConnectedSingularHomologyZeroEquiv R).injective
      rw [map_zero, pathConnectedSingularHomologyZeroEquiv_apply,
        singularHomologyZeroAug_naturality, ha]
    · apply (pathConnectedSingularHomologyZeroEquiv R).injective
      rw [map_zero, pathConnectedSingularHomologyZeroEquiv_apply,
        singularHomologyZeroAug_naturality, ha]

/-- Over any nontrivial commutative ring `R`, `H_1(TwoPoleExtension X; R)` vanishes iff `X` is
path preconnected. -/
theorem subsingleton_singularHomology_one_iff (R : Type) [CommRing R] [Nontrivial R] :
    Subsingleton (SingularHomology R (TwoPoleExtension X) 1) ↔ PathPreconnectedSpace X := by
  have := contractible_patchSet (X := X) false
  have := contractible_patchSet (X := X) true
  constructor
  · intro hsub
    have hker : Subsingleton
        (LinearMap.ker (mayerVietorisIn R (patchSet X false) (patchSet X true) 0)) :=
      (mayerVietorisH1EquivKerOfContractibleCover R (isOpen_patchSet false)
        (isOpen_patchSet true) patchSet_cover).symm.toEquiv.subsingleton
    have hinjAug : Function.Injective
        (singularHomologyZeroAug R
          (patchSet X false ∩ patchSet X true : Set (TwoPoleExtension X))) := by
      intro a b hab
      have h0 : singularHomologyZeroAug R _ (a - b) = 0 := by rw [map_sub, hab, sub_self]
      have hmem := (mem_ker_mayerVietorisIn_zero_iff R (a - b)).mpr h0
      have heq : (⟨a - b, hmem⟩ :
          LinearMap.ker (mayerVietorisIn R (patchSet X false) (patchSet X true) 0)) = 0 :=
        Subsingleton.elim _ _
      exact sub_eq_zero.mp (congrArg Subtype.val heq)
    let e0 := singularHomologyZeroEquivFinsupp R
      (patchSet X false ∩ patchSet X true : Set (TwoPoleExtension X))
    let φ : (ZerothHomotopy
        (patchSet X false ∩ patchSet X true : Set (TwoPoleExtension X)) →₀ R) →ₗ[R]
        R :=
      (singularHomologyZeroAug R _).comp e0.symm.toLinearMap
    have hφ : Function.Injective φ := hinjAug.comp e0.symm.injective
    have hsubπ0 : Subsingleton
        (ZerothHomotopy (patchSet X false ∩ patchSet X true : Set (TwoPoleExtension X))) := by
      refine ⟨fun p q ↦ ?_⟩
      by_contra hpq
      let v₁ : ZerothHomotopy _ →₀ R := Finsupp.single p (1 : R)
      let v₂ : ZerothHomotopy _ →₀ R := Finsupp.single q (1 : R)
      have h0 : φ (φ v₂ • v₁ - φ v₁ • v₂) = 0 := by
        rw [map_sub, map_smul, map_smul, smul_eq_mul, smul_eq_mul, mul_comm, sub_self]
      have hv : φ v₂ • v₁ - φ v₁ • v₂ = 0 := hφ (by rw [h0, map_zero])
      have hval := congrArg (fun f : ZerothHomotopy _ →₀ R ↦ f p) hv
      simp only [Finsupp.coe_sub, Finsupp.coe_smul, Pi.sub_apply, Pi.smul_apply, smul_eq_mul,
        Finsupp.coe_zero, Pi.zero_apply, v₁, v₂, Finsupp.single_eq_same,
        Finsupp.single_eq_of_ne hpq, mul_one, mul_zero, sub_zero] at hval
      have hv₂0 : v₂ = 0 := hφ (by rw [hval, map_zero])
      have h10 : (1 : R) = 0 := by
        simpa [v₂] using congrArg (fun f : ZerothHomotopy _ →₀ R ↦ f q) hv₂0
      exact one_ne_zero h10
    refine ⟨fun x y ↦ ?_⟩
    let e := (overlapHomeo X).symm
    have hj : Joined (e x) (e y) :=
      Quotient.exact (Subsingleton.elim (ZerothHomotopy.mk (e x)) (ZerothHomotopy.mk (e y)))
    have hj' := hj.map (overlapHomeo X).continuous
    simpa [e] using hj'
  · intro _
    by_cases hne : Nonempty X
    · have : PathConnectedSpace X := PathPreconnectedSpace.pathConnectedSpace
      have : PathConnectedSpace
          (patchSet X false ∩ patchSet X true : Set (TwoPoleExtension X)) := by
        rw [patchSet_overlap]
        exact isPathConnected_iff_pathConnectedSpace.mp
          (isPathConnected_range openEmbedding.continuous)
      exact mayerVietoris_trivial_H1_of_pathConnected_inter R (isOpen_patchSet false)
        (isOpen_patchSet true) patchSet_cover
    · have : IsEmpty X := not_nonempty_iff.mp hne
      have : IsEmpty (patchSet X false ∩ patchSet X true : Set (TwoPoleExtension X)) :=
        ⟨fun ⟨z, hz⟩ ↦ by
          rw [patchSet_overlap] at hz
          rcases hz with ⟨x, _⟩
          exact IsEmpty.false x⟩
      have : Subsingleton
          (SingularHomology R (patchSet X false ∩ patchSet X true : Set (TwoPoleExtension X)) 0) :=
        isEmpty_singularHomology_subsingleton R 0
      have : Subsingleton
          (LinearMap.ker (mayerVietorisIn R (patchSet X false) (patchSet X true) 0)) :=
        ⟨fun ⟨a, _⟩ ⟨b, _⟩ ↦ Subtype.ext (Subsingleton.elim a b)⟩
      exact (mayerVietorisH1EquivKerOfContractibleCover R (isOpen_patchSet false)
        (isOpen_patchSet true) patchSet_cover).toEquiv.subsingleton

/-- `TwoPoleExtension X` has trivial first integral homology iff `X` is path preconnected. -/
theorem trivialFirstHomologySpace_iff :
    TrivialFirstHomologySpace (TwoPoleExtension X) ↔ PathPreconnectedSpace X := by
  constructor
  · intro h
    exact (subsingleton_singularHomology_one_iff ℤ).mp h.out
  · intro h
    exact ⟨(subsingleton_singularHomology_one_iff ℤ).mpr h⟩

/-- `TwoPoleExtension X` is simply connected iff `X` is path connected (nonempty and path
preconnected). -/
theorem simplyConnectedSpace_iff_pathConnectedSpace :
    SimplyConnectedSpace (TwoPoleExtension X) ↔ PathConnectedSpace X := by
  constructor
  · intro _
    have : ConnectedSpace (TwoPoleExtension X) := inferInstance
    have : Nonempty X := nonempty_of_connected
    have : TrivialFirstHomologySpace (TwoPoleExtension X) :=
      simplyConnected_trivialFirstHomology
    have : PathPreconnectedSpace X := trivialFirstHomologySpace_iff.mp inferInstance
    exact PathPreconnectedSpace.pathConnectedSpace
  · intro _
    exact simplyConnected

/-- For nonempty `X`, `TwoPoleExtension X` is simply connected iff `X` is path preconnected. -/
theorem simplyConnectedSpace_iff [Nonempty X] :
    SimplyConnectedSpace (TwoPoleExtension X) ↔ PathPreconnectedSpace X :=
  simplyConnectedSpace_iff_pathConnectedSpace.trans
    ⟨fun _ ↦ inferInstance, fun _ ↦ PathPreconnectedSpace.pathConnectedSpace⟩

/-- `TwoPoleExtension X` is integrally acyclic iff `X` is. -/
theorem acyclicSpace_iff :
    AcyclicSpace (TwoPoleExtension X) ↔ AcyclicSpace X := by
  constructor
  · intro h
    have : PathConnectedSpace (TwoPoleExtension X) := h.pathConnected
    have : Nonempty X := nonempty_of_connected
    have : PathPreconnectedSpace X :=
      (subsingleton_singularHomology_one_iff ℤ).mp (h.vanish 1 le_rfl)
    refine ⟨PathPreconnectedSpace.pathConnectedSpace, fun n hn ↦ ?_⟩
    have : Subsingleton (SingularHomology ℤ (TwoPoleExtension X) (n + 1)) :=
      h.vanish (n + 1) (by omega)
    exact (shifted ℤ X n hn).some.symm.toEquiv.subsingleton
  · intro h
    have : PathConnectedSpace X := h.pathConnected
    have : PathPreconnectedSpace (TwoPoleExtension X) := pathConnected
    refine ⟨PathPreconnectedSpace.pathConnectedSpace, fun n hn ↦ ?_⟩
    cases n with
    | zero => omega
    | succ m =>
      cases m with
      | zero => exact (subsingleton_singularHomology_one_iff ℤ).mpr inferInstance
      | succ k =>
        have : Subsingleton (SingularHomology ℤ X (k + 1)) := h.vanish (k + 1) (by omega)
        exact (shifted ℤ X (k + 1) (by omega)).some.toEquiv.subsingleton

/-- `TwoPoleExtension X` is rationally acyclic iff `X` is. -/
theorem rationallyAcyclicSpace_iff :
    RationallyAcyclicSpace (TwoPoleExtension X) ↔ RationallyAcyclicSpace X := by
  constructor
  · intro h
    have : PathConnectedSpace (TwoPoleExtension X) := h.pathConnected
    have : Nonempty X := nonempty_of_connected
    have : PathPreconnectedSpace X :=
      (subsingleton_singularHomology_one_iff ℚ).mp (h.vanish 1 le_rfl)
    refine ⟨PathPreconnectedSpace.pathConnectedSpace, fun n hn ↦ ?_⟩
    have : Subsingleton (SingularHomology ℚ (TwoPoleExtension X) (n + 1)) :=
      h.vanish (n + 1) (by omega)
    exact (shifted ℚ X n hn).some.symm.toEquiv.subsingleton
  · intro h
    have : PathConnectedSpace X := h.pathConnected
    have : PathPreconnectedSpace (TwoPoleExtension X) := pathConnected
    refine ⟨PathPreconnectedSpace.pathConnectedSpace, fun n hn ↦ ?_⟩
    cases n with
    | zero => omega
    | succ m =>
      cases m with
      | zero => exact (subsingleton_singularHomology_one_iff ℚ).mpr inferInstance
      | succ k =>
        have : Subsingleton (SingularHomology ℚ X (k + 1)) := h.vanish (k + 1) (by omega)
        exact (shifted ℚ X (k + 1) (by omega)).some.toEquiv.subsingleton

/-- Integral homology of `TwoPoleExtension X` is torsion-free whenever `X` has torsion-free
homology. -/
theorem torsionFreeHomologySpace [h : TorsionFreeHomologySpace X] :
    TorsionFreeHomologySpace (TwoPoleExtension X) := by
  have := contractible_patchSet (X := X) false
  have := contractible_patchSet (X := X) true
  refine ⟨fun n x k hk hx ↦ ?_⟩
  cases n with
  | zero =>
    let e := singularHomologyZeroEquivFinsupp ℤ (TwoPoleExtension X)
    apply e.injective
    have hm : k • e x = 0 := by rw [← map_nsmul, hx, map_zero]
    rw [map_zero]
    ext i
    simpa only [Finsupp.coe_zero, Pi.zero_apply, Finsupp.coe_smul, Pi.smul_apply, Int.nsmul_eq_mul,
      mul_eq_zero, Int.natCast_eq_zero, hk, false_or] using
      congrArg (fun v : ZerothHomotopy (TwoPoleExtension X) →₀ ℤ ↦ v i) hm
  | succ m =>
    cases m with
    | zero =>
      let e1 := mayerVietorisH1EquivKerOfContractibleCover ℤ (isOpen_patchSet (X := X) false)
        (isOpen_patchSet true) patchSet_cover
      let e0 := singularHomologyZeroEquivFinsupp ℤ
        (patchSet X false ∩ patchSet X true : Set (TwoPoleExtension X))
      apply e1.injective
      apply Subtype.ext
      apply e0.injective
      have h1 : k • (e1 x).val = 0 := by
        have := congrArg (fun z ↦ (e1 z).val) hx
        simpa only [Nat.reduceAdd, map_nsmul, AddSubmonoidClass.coe_nsmul, map_zero,
            ZeroMemClass.coe_zero] using this
      have hm : k • e0 (e1 x).val = 0 := by rw [← map_nsmul, h1, map_zero]
      rw [map_zero, ZeroMemClass.coe_zero, map_zero]
      ext i
      simpa only [Finsupp.coe_zero, Pi.zero_apply, Finsupp.coe_smul, Pi.smul_apply,
        Int.nsmul_eq_mul, mul_eq_zero, Int.natCast_eq_zero, hk, false_or] using
        congrArg (fun v : ZerothHomotopy _ →₀ ℤ ↦ v i) hm
    | succ r =>
      let e := (shifted ℤ X (r + 1) (by omega)).some
      apply e.injective
      rw [map_zero]
      exact h.out (r + 1) (e x) k hk (by rw [← map_nsmul, hx, map_zero])

/-- `TwoPoleExtension X` has torsion-free homology iff `X` does. -/
theorem torsionFreeHomologySpace_iff :
    TorsionFreeHomologySpace (TwoPoleExtension X) ↔ TorsionFreeHomologySpace X :=
  ⟨fun h ↦ torsionFree h, fun _ ↦ torsionFreeHomologySpace⟩

section FgHomology

attribute [-instance] AddCommGroup.toIntModule

/-- `TwoPoleExtension X` has finitely generated total homology iff `X` does. -/
theorem finitelyGeneratedHomologySpace_iff :
    FinitelyGeneratedHomologySpace (TwoPoleExtension X) ↔ FinitelyGeneratedHomologySpace X := by
  have := contractible_patchSet (X := X) false
  have := contractible_patchSet (X := X) true
  constructor
  · intro h
    obtain ⟨N, hN⟩ := h.bounded
    refine ⟨⟨max N 2, fun n hn ↦ ?_⟩, fun n ↦ ?_⟩
    · have : Subsingleton (SingularHomology ℤ (TwoPoleExtension X) (n + 1)) :=
        hN (n + 1) (by omega)
      exact (shifted ℤ X n (by omega)).some.symm.toEquiv.subsingleton
    · cases n with
      | zero =>
        have : Module.Finite ℤ (SingularHomology ℤ (TwoPoleExtension X) 1) := h.fg 1
        let f := mayerVietorisBoundary ℤ (isOpen_patchSet (X := X) false)
          (isOpen_patchSet true) patchSet_cover 0
        let g := mayerVietorisIn ℤ (patchSet X false) (patchSet X true) 0
        have : Module.Finite ℤ (SingularHomology ℤ (patchSet X false : Set _) 0) :=
          Module.Finite.equiv (pathConnectedSingularHomologyZeroEquiv ℤ).symm
        have : Module.Finite ℤ (SingularHomology ℤ (patchSet X true : Set _) 0) :=
          Module.Finite.equiv (pathConnectedSingularHomologyZeroEquiv ℤ).symm
        have hex : Function.Exact f g.rangeRestrict := by
          intro y
          rw [Subtype.ext_iff]
          exact mayerVietoris_exact_left ℤ (isOpen_patchSet false) (isOpen_patchSet true)
            patchSet_cover 0 y
        have hs : Function.Surjective g.rangeRestrict := by
          rintro ⟨_, a, rfl⟩
          exact ⟨a, rfl⟩
        have : Module.Finite ℤ
            (SingularHomology ℤ (patchSet X false ∩ patchSet X true : Set _) 0) :=
          Module.Finite.of_exact hex hs
        exact Module.Finite.equiv
          (homotopyEquivSingularHomologyEquiv ℤ (overlapHomeo X).toHomotopyEquiv 0)
      | succ m =>
        have : Module.Finite ℤ (SingularHomology ℤ (TwoPoleExtension X) (m + 2)) := h.fg (m + 2)
        exact Module.Finite.equiv (shifted ℤ X (m + 1) (by omega)).some
  · intro h
    obtain ⟨N, hN⟩ := h.bounded
    refine ⟨⟨max N 1 + 1, fun n hn ↦ ?_⟩, fun n ↦ ?_⟩
    · cases n with
      | zero => omega
      | succ m =>
        have : Subsingleton (SingularHomology ℤ X m) := hN m (by omega)
        exact (shifted ℤ X m (by omega)).some.toEquiv.subsingleton
    · cases n with
      | zero =>
        by_cases hne : Nonempty X
        · have : PathPreconnectedSpace (TwoPoleExtension X) := pathConnected
          have : PathConnectedSpace (TwoPoleExtension X) :=
            PathPreconnectedSpace.pathConnectedSpace
          exact Module.Finite.equiv (pathConnectedSingularHomologyZeroEquiv ℤ).symm
        · have : IsEmpty X := not_nonempty_iff.mp hne
          have : Finite (TwoPoleExtension X) :=
            Finite.of_equiv (X ⊕ Bool) (equivSumBool X).symm
          have : Finite (ZerothHomotopy (TwoPoleExtension X)) :=
            Finite.of_surjective ZerothHomotopy.mk ZerothHomotopy.mk_surjective
          exact Module.Finite.equiv (singularHomologyZeroEquivFinsupp ℤ (TwoPoleExtension X)).symm
      | succ m =>
        cases m with
        | zero =>
          have : Module.Finite ℤ (SingularHomology ℤ X 0) := h.fg 0
          have : Module.Finite ℤ
              (SingularHomology ℤ (patchSet X false ∩ patchSet X true : Set _) 0) :=
            Module.Finite.equiv
              (homotopyEquivSingularHomologyEquiv ℤ (overlapHomeo X).symm.toHomotopyEquiv 0)
          have : IsNoetherian ℤ
              (SingularHomology ℤ (patchSet X false ∩ patchSet X true : Set _) 0) :=
            isNoetherian_of_isNoetherianRing_of_finite _ _
          have : Module.Finite ℤ
              (LinearMap.ker (mayerVietorisIn ℤ (patchSet X false) (patchSet X true) 0)) :=
            Module.Finite.iff_fg.mpr (IsNoetherian.noetherian _)
          exact Module.Finite.equiv
            (mayerVietorisH1EquivKerOfContractibleCover ℤ (isOpen_patchSet false)
              (isOpen_patchSet true) patchSet_cover).symm
        | succ k =>
          have : Module.Finite ℤ (SingularHomology ℤ X (k + 1)) := h.fg (k + 1)
          exact Module.Finite.equiv (shifted ℤ X (k + 1) (by omega)).some.symm

end FgHomology

private theorem euler_sum_eq_of_ge {Y : Type*} [TopologicalSpace Y] {N M : ℕ} (hNM : N ≤ M)
    (hvan : ∀ n, N ≤ n → Subsingleton (SingularHomology ℚ Y n)) :
    (∑ n ∈ Finset.range M, (-1 : ℤ) ^ n * (Module.finrank ℚ (SingularHomology ℚ Y n) : ℤ)) =
      (∑ n ∈ Finset.range N, (-1 : ℤ) ^ n * (Module.finrank ℚ (SingularHomology ℚ Y n) : ℤ)) := by
  symm
  refine Finset.sum_subset (Finset.range_mono hNM) fun n _ hn ↦ ?_
  have hge : N ≤ n := by
    simp only [Finset.mem_range, not_lt] at hn
    exact hn
  have := hvan n hge
  simp only [Int.reduceNeg, Module.finrank_zero_of_subsingleton, CharP.cast_eq_zero, mul_zero]

/-- Since `χ(TwoPoleExtension X) = 2 - χ(X)`, a space of Euler characteristic zero never has a
two-pole extension of Euler characteristic zero. -/
theorem not_eulerCharacteristicZeroSpace [hX : EulerCharacteristicZeroSpace X] :
    ¬EulerCharacteristicZeroSpace (TwoPoleExtension X) := by
  intro hS
  obtain ⟨NX, hvanX, hfinX, hsumX⟩ := hX.out
  obtain ⟨NS, hvanS, hfinS, hsumS⟩ := hS.out
  let M : ℕ := max NX NS + 2
  have hM2 : 2 ≤ M := by omega
  have hXsum : (∑ n ∈ Finset.range M,
      (-1 : ℤ) ^ n * (Module.finrank ℚ (SingularHomology ℚ X n) : ℤ)) = 0 := by
    rw [euler_sum_eq_of_ge (by omega : NX ≤ M) hvanX, hsumX]
  have hSsum : (∑ n ∈ Finset.range (M + 1),
      (-1 : ℤ) ^ n * (Module.finrank ℚ (SingularHomology ℚ (TwoPoleExtension X) n) : ℤ)) = 0 := by
    rw [euler_sum_eq_of_ge (by omega : NS ≤ M + 1) hvanS, hsumS]
  by_cases hne : Nonempty X
  · have := contractible_patchSet (X := X) false
    have := contractible_patchSet (X := X) true
    have : PathPreconnectedSpace (TwoPoleExtension X) := pathConnected
    have : PathConnectedSpace (TwoPoleExtension X) := PathPreconnectedSpace.pathConnectedSpace
    have hb0S : Module.finrank ℚ (SingularHomology ℚ (TwoPoleExtension X) 0) = 1 := by
      rw [(pathConnectedSingularHomologyZeroEquiv ℚ).finrank_eq, Module.finrank_self]
    have hsurjAug : Function.Surjective
        (singularHomologyZeroAug ℚ
          (patchSet X false ∩ patchSet X true : Set (TwoPoleExtension X))) := by
      intro r
      obtain ⟨x⟩ := hne
      let c : C(PUnit, (patchSet X false ∩ patchSet X true : Set (TwoPoleExtension X))) :=
        ContinuousMap.const PUnit ⟨base x, base_mem_patchSet false x, base_mem_patchSet true x⟩
      let u : SingularHomology ℚ PUnit 0 := (pathConnectedSingularHomologyZeroEquiv ℚ).symm r
      refine ⟨singularHomologyMap ℚ c 0 u, ?_⟩
      rw [singularHomologyZeroAug_naturality]
      change (pathConnectedSingularHomologyZeroEquiv ℚ (X := PUnit)) u = r
      exact (pathConnectedSingularHomologyZeroEquiv ℚ (X := PUnit)).apply_symm_apply r
    have hkerEq :
        LinearMap.ker (mayerVietorisIn ℚ (patchSet X false) (patchSet X true) 0) =
          LinearMap.ker (singularHomologyZeroAug ℚ
            (patchSet X false ∩ patchSet X true : Set (TwoPoleExtension X))) := by
      ext a
      exact mem_ker_mayerVietorisIn_zero_iff ℚ a
    have : Module.Finite ℚ (SingularHomology ℚ X 0) := hfinX 0
    have : Module.Finite ℚ
        (SingularHomology ℚ (patchSet X false ∩ patchSet X true : Set (TwoPoleExtension X)) 0) :=
      Module.Finite.equiv
        (homotopyEquivSingularHomologyEquiv ℚ (overlapHomeo X).symm.toHomotopyEquiv 0)
    have hrank := LinearMap.finrank_range_add_finrank_ker
      (singularHomologyZeroAug ℚ
        (patchSet X false ∩ patchSet X true : Set (TwoPoleExtension X)))
    have hrange1 : Module.finrank ℚ (LinearMap.range
        (singularHomologyZeroAug ℚ
          (patchSet X false ∩ patchSet X true : Set (TwoPoleExtension X)))) = 1 := by
      rw [LinearMap.range_eq_top.mpr hsurjAug, finrank_top, Module.finrank_self]
    have hb1S : Module.finrank ℚ (SingularHomology ℚ (TwoPoleExtension X) 1) + 1 =
        Module.finrank ℚ (SingularHomology ℚ X 0) := by
      have h1 : Module.finrank ℚ (SingularHomology ℚ (TwoPoleExtension X) 1) =
          Module.finrank ℚ (LinearMap.ker (singularHomologyZeroAug ℚ
            (patchSet X false ∩ patchSet X true : Set (TwoPoleExtension X)))) := by
        rw [(mayerVietorisH1EquivKerOfContractibleCover ℚ (isOpen_patchSet false)
          (isOpen_patchSet true) patchSet_cover).finrank_eq, hkerEq]
      have h0eq : Module.finrank ℚ
          (SingularHomology ℚ (patchSet X false ∩ patchSet X true : Set (TwoPoleExtension X)) 0) =
          Module.finrank ℚ (SingularHomology ℚ X 0) :=
        (homotopyEquivSingularHomologyEquiv ℚ (overlapHomeo X).toHomotopyEquiv 0).finrank_eq
      omega
    have hsplitS :
        (∑ n ∈ Finset.range (M + 1),
          (-1 : ℤ) ^ n * (Module.finrank ℚ (SingularHomology ℚ (TwoPoleExtension X) n) : ℤ)) =
          (Module.finrank ℚ (SingularHomology ℚ (TwoPoleExtension X) 0) : ℤ) -
          (Module.finrank ℚ (SingularHomology ℚ (TwoPoleExtension X) 1) : ℤ) -
          (∑ k ∈ Finset.range (M - 1),
            (-1 : ℤ) ^ (k + 1) * (Module.finrank ℚ (SingularHomology ℚ X (k + 1)) : ℤ)) := by
      have hM1 : M + 1 = (M - 1) + 2 := by omega
      rw [hM1, Finset.sum_range_succ', Finset.sum_range_succ']
      have htail :
          (∑ k ∈ Finset.range (M - 1),
            (-1 : ℤ) ^ (k + 1 + 1) *
              (Module.finrank ℚ (SingularHomology ℚ (TwoPoleExtension X) (k + 1 + 1)) : ℤ)) =
          -(∑ k ∈ Finset.range (M - 1),
            (-1 : ℤ) ^ (k + 1) * (Module.finrank ℚ (SingularHomology ℚ X (k + 1)) : ℤ)) := by
        rw [← Finset.sum_neg_distrib]
        refine Finset.sum_congr rfl fun k _ ↦ ?_
        rw [(shifted ℚ X (k + 1) (by omega)).some.finrank_eq, pow_succ]
        ring
      rw [htail]
      simp only [Int.reduceNeg, zero_add, pow_one, Nat.reduceAdd, neg_mul, one_mul, pow_zero]
      ring
    have hsplitX :
        (∑ n ∈ Finset.range M,
          (-1 : ℤ) ^ n * (Module.finrank ℚ (SingularHomology ℚ X n) : ℤ)) =
          (Module.finrank ℚ (SingularHomology ℚ X 0) : ℤ) +
          (∑ k ∈ Finset.range (M - 1),
            (-1 : ℤ) ^ (k + 1) * (Module.finrank ℚ (SingularHomology ℚ X (k + 1)) : ℤ)) := by
      have hM1 : M = (M - 1) + 1 := by omega
      rw [hM1, Finset.sum_range_succ']
      simp only [Int.reduceNeg, pow_zero, one_mul, add_tsub_cancel_right]
      ring
    rw [hsplitS, hb0S] at hSsum
    rw [hsplitX] at hXsum
    have hb1Sz : (Module.finrank ℚ (SingularHomology ℚ (TwoPoleExtension X) 1) : ℤ) + 1 =
        (Module.finrank ℚ (SingularHomology ℚ X 0) : ℤ) := by exact_mod_cast hb1S
    omega
  · have : IsEmpty X := not_nonempty_iff.mp hne
    have : DiscreteTopology (TwoPoleExtension X) := by
      rw [discreteTopology_iff_forall_isOpen]
      intro s
      exact ⟨by simp only [isOpen_discrete], fun _ _ x ↦ (IsEmpty.false x).elim⟩
    let hbool : TwoPoleExtension X ≃ₜ Bool :=
      { toFun := fun z ↦ match z with | base x => (IsEmpty.false x).elim | pole b => b
        invFun := pole
        left_inv := fun z ↦ match z with | base x => (IsEmpty.false x).elim | pole _ => rfl
        right_inv := fun _ ↦ rfl
        continuous_toFun := continuous_of_discreteTopology
        continuous_invFun := continuous_of_discreteTopology }
    have hzeroth : ZerothHomotopy (TwoPoleExtension X) ≃ Bool :=
      { toFun := Quot.lift hbool fun a b ⟨p⟩ ↦ by
          have hsub := isPreconnected_univ.image (hbool ∘ p)
            (hbool.continuous.comp p.continuous).continuousOn
          have h1 : hbool a ∈ (hbool ∘ p) '' univ := ⟨0, mem_univ _, by simp⟩
          have h2 : hbool b ∈ (hbool ∘ p) '' univ := ⟨1, mem_univ _, by simp⟩
          exact TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _) hsub h1 h2
        invFun := fun b ↦ ZerothHomotopy.mk (pole b)
        left_inv := fun q ↦ Quot.inductionOn q fun z ↦ by
          cases z with
          | base x => exact (IsEmpty.false x).elim
          | pole b => rfl
        right_inv := fun _ ↦ rfl }
    have hb0 : Module.finrank ℚ (SingularHomology ℚ (TwoPoleExtension X) 0) = 2 := by
      let e : SingularHomology ℚ (TwoPoleExtension X) 0 ≃ₗ[ℚ] (Bool → ℚ) :=
        ((singularHomologyZeroEquivFinsupp ℚ (TwoPoleExtension X)).trans
          (Finsupp.domLCongr hzeroth)).trans (Finsupp.linearEquivFunOnFinite ℚ ℚ Bool)
      rw [e.finrank_eq, Module.finrank_pi]
      decide
    have hge1 : ∀ n, 1 ≤ n → Subsingleton (SingularHomology ℚ (TwoPoleExtension X) n) :=
      fun n hn ↦ totallyDisconnected_singularHomology_subsingleton ℚ hn
    have hval := euler_sum_eq_of_ge (Y := TwoPoleExtension X) (N := 1) (M := M + 1) (by omega) hge1
    rw [hSsum] at hval
    simp only [Finset.range_one, Int.reduceNeg, Finset.sum_singleton, pow_zero, hb0,
        Nat.cast_ofNat, one_mul, OfNat.zero_ne_ofNat] at hval

/-! ### Programme A4: Elementary transfers and forced values -/

/-- `TwoPoleExtension X` is `T₀` iff `X` is `T₀`. -/
theorem t0Space_iff : T0Space (TwoPoleExtension X) ↔ T0Space X := by
  constructor
  · intro _
    exact openEmbedding.isEmbedding.t0Space
  · intro _
    refine ⟨fun u v h ↦ ?_⟩
    cases u with
    | base x =>
      cases v with
      | base y =>
        exact congrArg base (openEmbedding.isEmbedding.inseparable_iff.mp h).eq
      | pole b =>
        exfalso
        have hopen : IsOpen (range (base : X → TwoPoleExtension X)) :=
          openEmbedding.isOpen_range
        have hmem : pole b ∈ range (base : X → TwoPoleExtension X) :=
          (h.mem_open_iff hopen).mp ⟨x, rfl⟩
        rcases hmem with ⟨_, hEq⟩
        nomatch hEq
    | pole b =>
      cases v with
      | base x =>
        exfalso
        have hopen : IsOpen (range (base : X → TwoPoleExtension X)) :=
          openEmbedding.isOpen_range
        have hmem : pole b ∈ range (base : X → TwoPoleExtension X) :=
          (h.mem_open_iff hopen).mpr ⟨x, rfl⟩
        rcases hmem with ⟨_, hEq⟩
        nomatch hEq
      | pole c =>
        have hmem : pole c ∈ patchSet X b :=
          (h.mem_open_iff (isOpen_patchSet b)).mp (pole_mem_patchSet b)
        cases b <;> cases c <;> simp_all [patchSet]

/-- `TwoPoleExtension X` is Alexandrov discrete iff `X` is. -/
theorem alexandrovDiscrete_iff :
    AlexandrovDiscrete (TwoPoleExtension X) ↔ AlexandrovDiscrete X := by
  constructor
  · intro _
    refine ⟨fun S hS ↦ ?_⟩
    have hopen : IsOpen (⋂₀ ((image base) '' S)) :=
      isOpen_sInter (by rintro _ ⟨U, hU, rfl⟩; exact openEmbedding.isOpenMap _ (hS U hU))
    have heq : base ⁻¹' (⋂₀ ((image base) '' S)) = ⋂₀ S := by
      ext x
      simp only [mem_preimage, mem_sInter, mem_image, forall_exists_index, and_imp,
        forall_apply_eq_imp_iff₂]
      exact ⟨fun h U hU ↦ by obtain ⟨y, hyU, hyx⟩ := h U hU; exact base.inj hyx ▸ hyU,
        fun h U hU ↦ ⟨x, h U hU, rfl⟩⟩
    rw [← heq]
    exact hopen.1
  · intro _
    refine ⟨fun S hS ↦ ⟨?_, fun b hb x ↦ ?_⟩⟩
    · rw [preimage_sInter]
      exact isOpen_iInter fun U ↦ isOpen_iInter fun hU ↦ (hS U hU).1
    · rw [mem_sInter] at hb ⊢
      intro U hU
      exact (hS U hU).2 b (hb U hU) x

/-- `TwoPoleExtension X` is first countable iff `X` is. -/
theorem firstCountableTopology_iff :
    FirstCountableTopology (TwoPoleExtension X) ↔ FirstCountableTopology X := by
  constructor
  · intro _
    exact openEmbedding.isEmbedding.firstCountableTopology
  · intro _
    refine ⟨fun z ↦ ?_⟩
    cases z with
    | base x =>
      rw [← openEmbedding.map_nhds_eq x]
      infer_instance
    | pole b =>
      rw [nhds_pole_eq b]
      infer_instance

/-- `TwoPoleExtension X` is second countable iff `X` is. -/
theorem secondCountableTopology_iff :
    SecondCountableTopology (TwoPoleExtension X) ↔ SecondCountableTopology X := by
  constructor
  · intro _
    exact openEmbedding.isEmbedding.secondCountableTopology
  · intro _
    obtain ⟨B, hBc, _, hBbasis⟩ := TopologicalSpace.exists_countable_basis X
    let S : Set (Set (TwoPoleExtension X)) :=
      (image base '' B) ∪ {patchSet X false, patchSet X true}
    refine ⟨⟨S, (hBc.image _).union ((countable_singleton _).insert _), ?_⟩⟩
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
          | pole b =>
            refine ⟨patchSet X b, ⟨Or.inr ?_, patchSet_subset_of_isOpen hUo hzU⟩,
              pole_mem_patchSet b⟩
            cases b <;> simp
        · rintro ⟨V, ⟨_, hVU⟩, hzV⟩
          exact hVU hzV
      rw [hUeq]
      exact @isOpen_sUnion _ (TopologicalSpace.generateFrom S) _ fun V hV ↦ hgen_sub V hV.1
    · intro hgen
      induction hgen with
      | basic V hV =>
        rcases hV with ⟨W, hW, rfl⟩ | hP
        · exact openEmbedding.isOpenMap _ (hBbasis.isOpen hW)
        · rcases hP with rfl | rfl
          · exact isOpen_patchSet false
          · exact isOpen_patchSet true
      | univ => exact isOpen_univ
      | inter _ _ _ _ ih1 ih2 => exact ih1.inter ih2
      | sUnion _ _ ih => exact isOpen_sUnion ih

/-- `TwoPoleExtension X` is separable iff `X` is. -/
theorem separableSpace_iff : SeparableSpace (TwoPoleExtension X) ↔ SeparableSpace X := by
  constructor
  · intro _
    obtain ⟨D, hDc, hDd⟩ := exists_countable_dense (TwoPoleExtension X)
    refine ⟨⟨base ⁻¹' D, hDc.preimage fun _ _ h ↦ base.inj h, ?_⟩⟩
    rw [dense_iff_inter_open]
    intro U hU ⟨x, hx⟩
    obtain ⟨z, hzU, hzD⟩ := dense_iff_inter_open.mp hDd (base '' U)
      (openEmbedding.isOpenMap _ hU) ⟨base x, x, hx, rfl⟩
    rcases hzU with ⟨y, hyU, rfl⟩
    exact ⟨y, hyU, hzD⟩
  · intro _
    obtain ⟨D, hDc, hDd⟩ := exists_countable_dense X
    refine ⟨⟨insert (pole true) (insert (pole false) (base '' D)),
      ((hDc.image _).insert _).insert _, ?_⟩⟩
    rw [dense_iff_inter_open]
    intro U hU ⟨z, hz⟩
    cases z with
    | pole b =>
      cases b with
      | true => exact ⟨pole true, hz, mem_insert _ _⟩
      | false => exact ⟨pole false, hz, mem_insert_of_mem _ (mem_insert _ _)⟩
    | base x =>
      obtain ⟨y, hyU, hyD⟩ := dense_iff_inter_open.mp hDd (base ⁻¹' U) hU.1 ⟨x, hz⟩
      exact ⟨base y, hyU, mem_insert_of_mem _ (mem_insert_of_mem _ ⟨y, hyD, rfl⟩)⟩

omit [TopologicalSpace X] in
/-- `TwoPoleExtension X` is finite iff `X` is finite. -/
theorem finite_iff : Finite (TwoPoleExtension X) ↔ Finite X := by
  constructor
  · intro _
    exact Finite.of_injective base fun _ _ h ↦ base.inj h
  · intro _
    exact Finite.of_equiv (X ⊕ Bool) (equivSumBool X).symm

omit [TopologicalSpace X] in
/-- `TwoPoleExtension X` is countable iff `X` is countable. -/
theorem countable_iff : Countable (TwoPoleExtension X) ↔ Countable X := by
  constructor
  · intro _
    exact Function.Injective.countable (f := base) fun _ _ h ↦ base.inj h
  · intro _
    infer_instance

/-- If `X` has an isolated point, then so does `TwoPoleExtension X`. -/
theorem hasIsolatedPoint_of [h : HasIsolatedPoint X] :
    HasIsolatedPoint (TwoPoleExtension X) := by
  obtain ⟨x, hx⟩ := h.exists_isOpen_singleton
  refine ⟨base x, ?_⟩
  simpa only [image_singleton] using openEmbedding.isOpenMap { x } hx

/-- For nonempty `X`, `TwoPoleExtension X` has an isolated point iff `X` does. -/
theorem hasIsolatedPoint_iff [Nonempty X] :
    HasIsolatedPoint (TwoPoleExtension X) ↔ HasIsolatedPoint X := by
  refine ⟨fun h ↦ ?_, fun _ ↦ hasIsolatedPoint_of⟩
  obtain ⟨z, hz⟩ := h.exists_isOpen_singleton
  cases z with
  | base x =>
    refine ⟨x, ?_⟩
    have heq : base ⁻¹' ({base x} : Set (TwoPoleExtension X)) = {x} := by
      ext y
      simp only [mem_preimage, mem_singleton_iff, base.injEq]
    rw [← heq]
    exact hz.1
  | pole b =>
    exfalso
    obtain ⟨x⟩ := ‹Nonempty X›
    have hmem : base x ∈ ({pole b} : Set (TwoPoleExtension X)) := hz.2 b rfl x
    simp only [mem_singleton_iff, reduceCtorEq] at hmem

/-- If `TwoPoleExtension X` is hyperconnected, then so is `X`. -/
theorem preirreducibleSpace_of [PreirreducibleSpace (TwoPoleExtension X)] :
    PreirreducibleSpace X := by
  refine ⟨fun U V hU hV ⟨x, _, hx⟩ ⟨y, _, hy⟩ ↦ ?_⟩
  obtain ⟨z, _, hzU, hzV⟩ := PreirreducibleSpace.isPreirreducible_univ
    (base '' U) (base '' V) (openEmbedding.isOpenMap _ hU) (openEmbedding.isOpenMap _ hV)
    ⟨base x, mem_univ _, x, hx, rfl⟩ ⟨base y, mem_univ _, y, hy, rfl⟩
  rcases hzU with ⟨w, hwU, rfl⟩
  rcases hzV with ⟨w', hw'V, hww'⟩
  exact ⟨w, mem_univ _, hwU, base.inj hww' ▸ hw'V⟩

/-- For nonempty `X`, `TwoPoleExtension X` is hyperconnected iff `X` is. -/
theorem preirreducibleSpace_iff [Nonempty X] :
    PreirreducibleSpace (TwoPoleExtension X) ↔ PreirreducibleSpace X := by
  refine ⟨fun _ ↦ preirreducibleSpace_of, fun _ ↦ ⟨fun U V hU hV ⟨u, _, hu⟩ ⟨v, _, hv⟩ ↦ ?_⟩⟩
  have hneU : (univ ∩ base ⁻¹' U).Nonempty := by
    cases u with
    | base x => exact ⟨x, mem_univ _, hu⟩
    | pole b =>
      obtain ⟨x⟩ := ‹Nonempty X›
      exact ⟨x, mem_univ _, hU.2 b hu x⟩
  have hneV : (univ ∩ base ⁻¹' V).Nonempty := by
    cases v with
    | base x => exact ⟨x, mem_univ _, hv⟩
    | pole b =>
      obtain ⟨x⟩ := ‹Nonempty X›
      exact ⟨x, mem_univ _, hV.2 b hv x⟩
  obtain ⟨x, _, hxU, hxV⟩ := PreirreducibleSpace.isPreirreducible_univ
    (base ⁻¹' U) (base ⁻¹' V) hU.1 hV.1 hneU hneV
  exact ⟨base x, mem_univ _, hxU, hxV⟩

/-- `TwoPoleExtension X` is locally connected iff `X` is. -/
theorem locallyConnectedSpace_iff :
    LocallyConnectedSpace (TwoPoleExtension X) ↔ LocallyConnectedSpace X := by
  constructor
  · intro _
    exact openEmbedding.locallyConnectedSpace
  · intro _
    refine locallyConnectedSpace_iff_subsets_isOpen_isConnected.mpr fun z U hU ↦ ?_
    rcases mem_nhds_iff.mp hU with ⟨V, hVU, hVo, hzV⟩
    cases z with
    | base x =>
      obtain ⟨W, hWV, hWo, hxW, hWc⟩ :=
        locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp inferInstance x (base ⁻¹' V)
          (hVo.1.mem_nhds hzV)
      exact ⟨base '' W, (image_subset_iff.mpr hWV).trans hVU, openEmbedding.isOpenMap _ hWo,
        ⟨x, hxW, rfl⟩, hWc.image _ openEmbedding.continuous.continuousOn⟩
    | pole b =>
      have := contractible_patchSet (X := X) b
      have hconn : IsConnected (patchSet X b) :=
        isConnected_iff_connectedSpace.mpr inferInstance
      exact ⟨patchSet X b, (patchSet_subset_of_isOpen hVo hzV).trans hVU, isOpen_patchSet b,
        pole_mem_patchSet b, hconn⟩

/-- `TwoPoleExtension X` is locally path connected iff `X` is. -/
theorem locallyPathConnectedSpace_iff :
    LocallyPathConnectedSpace (TwoPoleExtension X) ↔ LocallyPathConnectedSpace X := by
  constructor
  · intro _
    refine ⟨fun x ↦ ⟨fun s ↦ ?_⟩⟩
    constructor
    · intro hs
      have hs' : base '' s ∈ 𝓝 (base x) := by
        rw [← openEmbedding.map_nhds_eq x]
        exact Filter.image_mem_map hs
      have ht' : (base '' s) ∩ range (base : X → TwoPoleExtension X) ∈ 𝓝 (base x) :=
        Filter.inter_mem hs' (openEmbedding.isOpen_range.mem_nhds ⟨x, rfl⟩)
      obtain ⟨U, ⟨hUn, hUpc⟩, hUt⟩ :=
        (LocallyPathConnectedSpace.path_connected_basis (base x)).mem_iff.mp ht'
      refine ⟨base ⁻¹' U, ⟨openEmbedding.continuous.continuousAt.preimage_mem_nhds hUn, ?_⟩, ?_⟩
      · have hxU : base x ∈ U := mem_of_mem_nhds hUn
        refine ⟨x, hxU, fun y hy ↦ ?_⟩
        obtain ⟨γ, hγ⟩ := hUpc.joinedIn (base x) hxU (base y) hy
        have hrange : ∀ τ, ∃ w : X, base w = γ τ := fun τ ↦ (hUt (hγ τ)).2
        let γX : unitInterval → X := fun τ ↦ (hrange τ).choose
        have hγX_eq : (base ∘ γX) = γ := funext fun τ ↦ (hrange τ).choose_spec
        have hγX_cont : Continuous γX := by
          rw [openEmbedding.isEmbedding.continuous_iff, hγX_eq]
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
        refine ⟨base '' W, ⟨?_, hWpc.image' openEmbedding.continuous.continuousOn⟩,
          (image_subset_iff.mpr hWU).trans hUs⟩
        rw [← openEmbedding.map_nhds_eq x]
        exact Filter.image_mem_map hWn
      · rintro ⟨V, ⟨hVn, _⟩, hVs⟩
        exact Filter.mem_of_superset hVn hVs
    | pole b =>
      have := contractible_patchSet (X := X) b
      have hpc : IsPathConnected (patchSet X b) :=
        isPathConnected_iff_pathConnectedSpace.mpr inferInstance
      constructor
      · intro hs
        rcases mem_nhds_iff.mp hs with ⟨U, hUs, hUo, hbU⟩
        exact ⟨patchSet X b, ⟨(isOpen_patchSet b).mem_nhds (pole_mem_patchSet b), hpc⟩,
          (patchSet_subset_of_isOpen hUo hbU).trans hUs⟩
      · rintro ⟨V, ⟨hVn, _⟩, hVs⟩
        exact Filter.mem_of_superset hVn hVs

/-- `TwoPoleExtension X` is a Baire space iff `X` is. -/
theorem baireSpace_iff : BaireSpace (TwoPoleExtension X) ↔ BaireSpace X := by
  by_cases hne : Nonempty X
  · constructor
    · intro _
      refine ⟨fun U hUo hUd ↦ ?_⟩
      have hDo : ∀ n, IsOpen (base '' U n) := fun n ↦ openEmbedding.isOpenMap _ (hUo n)
      have hDd : ∀ n, Dense (base '' U n) := fun n ↦ by
        rw [dense_iff_inter_open]
        intro W hW ⟨z, hz⟩
        have hneW : (base ⁻¹' W).Nonempty := by
          cases z with
          | base x => exact ⟨x, hz⟩
          | pole b =>
            obtain ⟨x⟩ := hne
            exact ⟨x, hW.2 b hz x⟩
        obtain ⟨x, hxW, hxU⟩ := dense_iff_inter_open.mp (hUd n) (base ⁻¹' W) hW.1 hneW
        exact ⟨base x, hxW, ⟨x, hxU, rfl⟩⟩
      have hInter := BaireSpace.baire_property _ hDo hDd
      rw [dense_iff_inter_open]
      intro W hW ⟨x, hx⟩
      obtain ⟨z, hzW, hzI⟩ := dense_iff_inter_open.mp hInter (base '' W)
        (openEmbedding.isOpenMap _ hW) ⟨base x, x, hx, rfl⟩
      rcases hzW with ⟨y, hyW, rfl⟩
      refine ⟨y, hyW, mem_iInter.mpr fun n ↦ ?_⟩
      rcases mem_iInter.mp hzI n with ⟨y', hy'U, hy'y⟩
      exact base.inj hy'y ▸ hy'U
    · intro _
      refine ⟨fun U hUo hUd ↦ ?_⟩
      have hDo : ∀ n, IsOpen (base ⁻¹' U n) := fun n ↦ (hUo n).1
      have hDd : ∀ n, Dense (base ⁻¹' U n) := fun n ↦ by
        rw [dense_iff_inter_open]
        intro W hW ⟨x, hx⟩
        obtain ⟨z, hzW, hzU⟩ := dense_iff_inter_open.mp (hUd n) (base '' W)
          (openEmbedding.isOpenMap _ hW) ⟨base x, x, hx, rfl⟩
        rcases hzW with ⟨y, hyW, rfl⟩
        exact ⟨y, hyW, hzU⟩
      have hInter := BaireSpace.baire_property _ hDo hDd
      rw [dense_iff_inter_open]
      intro W hW ⟨z, hz⟩
      have hneW : (base ⁻¹' W).Nonempty := by
        cases z with
        | base x => exact ⟨x, hz⟩
        | pole b =>
          obtain ⟨x⟩ := hne
          exact ⟨x, hW.2 b hz x⟩
      obtain ⟨x, hxW, hxI⟩ := dense_iff_inter_open.mp hInter (base ⁻¹' W) hW.1 hneW
      exact ⟨base x, hxW, mem_iInter.mpr fun n ↦ mem_iInter.mp hxI n⟩
  · have : IsEmpty X := not_nonempty_iff.mp hne
    have : DiscreteTopology (TwoPoleExtension X) := by
      rw [discreteTopology_iff_forall_isOpen]
      intro s
      exact ⟨by simp only [isOpen_discrete], fun _ _ x ↦ (IsEmpty.false x).elim⟩
    have : BaireSpace (TwoPoleExtension X) := inferInstance
    have : BaireSpace X := ⟨fun _ _ _ ↦ by
      rw [dense_iff_inter_open]
      intro _ _ ⟨x, _⟩
      exact (IsEmpty.false x).elim⟩
    exact ⟨fun _ ↦ inferInstance, fun _ ↦ inferInstance⟩

/-- `TwoPoleExtension X` is Noetherian iff `X` is. -/
theorem noetherianSpace_iff : NoetherianSpace (TwoPoleExtension X) ↔ NoetherianSpace X := by
  constructor
  · intro h
    rw [noetherianSpace_iff_isCompact] at h ⊢
    intro s
    exact openEmbedding.isEmbedding.isCompact_iff.mpr (h (base '' s))
  · intro h
    rw [noetherianSpace_iff_isCompact] at h ⊢
    intro s
    have h1 : IsCompact (base '' (base ⁻¹' s)) :=
      (h (base ⁻¹' s)).image openEmbedding.continuous
    have h2 : IsCompact (s ∩ {pole true, pole false}) :=
      ((finite_singleton (pole false)).insert (pole true)).subset inter_subset_right |>.isCompact
    have heq : s = (base '' (base ⁻¹' s)) ∪ (s ∩ {pole true, pole false}) := by
      ext z
      cases z with
      | base x => simp only [mem_union, mem_image, mem_preimage, base.injEq, exists_eq_right,
          mem_inter_iff, mem_insert_iff, reduceCtorEq, mem_singleton_iff, or_self, and_false,
          or_false]
      | pole b => cases b <;> simp
    rw [heq]
    exact h1.union h2

/-- The two-pole extension of a nonempty space is not `T₁`. -/
theorem not_t1Space [Nonempty X] : ¬T1Space (TwoPoleExtension X) := by
  intro _
  obtain ⟨x⟩ := ‹Nonempty X›
  exact not_isClosed_singleton_base x (isClosed_singleton (x := base x))

/-- No two-pole extension is ultraconnected, because the two poles are disjoint closed
singletons. -/
theorem not_ultraconnectedSpace : ¬UltraconnectedSpace (TwoPoleExtension X) := by
  intro _
  obtain ⟨z, hz1, hz2⟩ :=
    UltraconnectedSpace.closure_inter_closure_nonempty
      (pole true : TwoPoleExtension X) (pole false)
  rw [(isClosed_singleton_pole true).closure_eq, mem_singleton_iff] at hz1
  rw [(isClosed_singleton_pole false).closure_eq, mem_singleton_iff] at hz2
  exact absurd (hz1.symm.trans hz2) (by simp)

end TopologyByExample.TwoPoleExtension
