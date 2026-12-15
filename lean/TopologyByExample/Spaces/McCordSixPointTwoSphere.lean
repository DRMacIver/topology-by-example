/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Continuum
public import TopologyByExample.Slices.FiniteT0.Aspherical.Acyclicity
public import TopologyByExample.Slices.FiniteT0.VanKampen
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.FiniteT0
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris

/-!
# McCord's six-point two-sphere

McCord's six-point finite model of the two-sphere is the six-element poset
`{a₀±, a₁±, a₂±}` ordered by `aᵢ± < aⱼ±` whenever `i < j`, endowed with the Alexandroff upper-set
topology (equivalently, the iterated non-Hausdorff suspension of the two-point discrete space `S⁰`).

Covering the space by the two principal upper sets `U₀ = ↑(0, false)` and `U₁ = ↑(0, true)`
gives a contractible open cover whose intersection is the four-point finite circle `S¹`, which in
turn is covered by two contractible principal upper sets intersecting in the two-point discrete
space `S⁰`. Mayer–Vietoris yields `H₀ ≅ ℤ`, `H₁ = 0`, `H₂ ≅ ℤ`, and `Hₙ = 0` for `n ≥ 3`. The
open-cover induction on the fundamental groupoid gives simple connectedness, and together with
`H₂ ≠ 0` this shows the space is not aspherical.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public section

open CategoryTheory Set Topology TopologicalSpace
open scoped Cardinal unitInterval

namespace TopologyByExample.McCordSixPointTwoSphere

/-- A point of McCord's six-point model of `S²`: a level `0, 1, 2` and a side `false, true`. -/
@[ext]
structure Space where
  /-- Level in `{0, 1, 2}`. -/
  level : Fin 3
  /-- Side in `{false, true}`. -/
  side : Bool
  deriving DecidableEq

/-- Equivalence between `Space` and `Fin 3 × Bool`. -/
def equivProd : Space ≃ Fin 3 × Bool where
  toFun p := (p.level, p.side)
  invFun p := ⟨p.1, p.2⟩
  left_inv _ := rfl
  right_inv _ := rfl

instance : Fintype Space := Fintype.ofEquiv _ equivProd.symm

instance : Nonempty Space := ⟨⟨0, false⟩⟩

instance : Nontrivial Space := ⟨⟨⟨0, false⟩, ⟨0, true⟩, by decide⟩⟩

/-- The strict-level partial order on `Space`: `x ≤ y` iff `x = y` or `x.level < y.level`. -/
instance : PartialOrder Space where
  le x y := x = y ∨ x.level < y.level
  le_refl x := Or.inl rfl
  le_trans x y z hxy hyz := by
    rcases hxy with rfl | hxy
    · exact hyz
    · rcases hyz with rfl | hyz
      · exact Or.inr hxy
      · exact Or.inr (lt_trans hxy hyz)
  le_antisymm x y hxy hyx := by
    rcases hxy with rfl | hxy
    · rfl
    · rcases hyx with rfl | hyx
      · rfl
      · exact absurd (lt_trans hxy hyx) (lt_irrefl _)

/-- The upper-set (Alexandroff) topology on `Space`. -/
instance : TopologicalSpace Space := Topology.upperSet Space

instance : Topology.IsUpperSet Space := ⟨rfl⟩

theorem isOpen_iff {U : Set Space} : IsOpen U ↔ IsUpperSet U :=
  Topology.IsUpperSet.isOpen_iff_isUpperSet

/-! ### Contractibility of subspaces with a least element -/

/-- Any subspace of `Space` that has a least element is contractible. -/
theorem contractibleSpace_of_exists_bot {A : Set Space} (b : A) (hb : ∀ x : A, b.val ≤ x.val) :
    ContractibleSpace A := by
  let H : ContinuousMap.Homotopy (ContinuousMap.id A) (ContinuousMap.const A b) :=
    { toFun := fun p ↦ if p.1 = 1 then b else p.2
      continuous_toFun := by
        rw [continuous_def]
        intro V hVo
        obtain ⟨W, hWo, rfl⟩ := isOpen_induced_iff.mp hVo
        have hWup : IsUpperSet W := isOpen_iff.mp hWo
        by_cases hbW : b.val ∈ W
        · have hpre : (fun p : I × A ↦ if p.1 = 1 then b else p.2) ⁻¹'
              (Subtype.val ⁻¹' W) = univ := by
            ext ⟨t, x⟩
            simp only [mem_preimage, mem_univ, iff_true]
            by_cases ht : t = 1
            · simp [ht, hbW]
            · simp only [ht, ↓reduceIte]
              exact hWup (hb x) hbW
          rw [hpre]
          exact isOpen_univ
        · have hpre : (fun p : I × A ↦ if p.1 = 1 then b else p.2) ⁻¹'
              (Subtype.val ⁻¹' W) = Iio (1 : I) ×ˢ (Subtype.val ⁻¹' W) := by
            ext ⟨t, x⟩
            simp only [mem_preimage, mem_prod, mem_Iio]
            by_cases ht : t = 1
            · simp [ht, hbW]
            · have hlt : t < 1 := lt_of_le_of_ne t.property.2 ht
              simp [ht, hlt]
          rw [hpre]
          exact isOpen_Iio.prod (hWo.preimage continuous_subtypeVal)
      map_zero_left := fun x ↦ by
        have : (0 : I) ≠ 1 := zero_ne_one
        simp [this]
      map_one_left := fun x ↦ by simp }
  exact ⟨⟨ContinuousMap.const A (), ContinuousMap.const Unit b, ⟨H.symm⟩,
    ContinuousMap.Homotopic.refl _⟩⟩

/-- A comparable pair `x ≤ y` in any subspace of `Space` is joined by a path inside that
subspace. -/
theorem joined_of_le {A : Set Space} {x y : A} (hxy : x.val ≤ y.val) : Joined x y := by
  refine ⟨{ toFun := fun t ↦ if t = 0 then x else y
            continuous_toFun := ?_
            source' := by simp
            target' := by
              have : (1 : I) ≠ 0 := one_ne_zero
              simp [this] }⟩
  rw [continuous_def]
  intro V hVo
  obtain ⟨W, hWo, rfl⟩ := isOpen_induced_iff.mp hVo
  have hWup : IsUpperSet W := isOpen_iff.mp hWo
  by_cases hxW : x.val ∈ W
  · have hyW : y.val ∈ W := hWup hxy hxW
    have hpre : (fun t : I ↦ if t = 0 then x else y) ⁻¹' (Subtype.val ⁻¹' W) = univ := by
      ext t; by_cases ht : t = 0 <;> simp [ht, hxW, hyW]
    rw [hpre]; exact isOpen_univ
  · by_cases hyW : y.val ∈ W
    · have hpre : (fun t : I ↦ if t = 0 then x else y) ⁻¹' (Subtype.val ⁻¹' W) = Ioi (0 : I) := by
        ext t
        simp only [mem_preimage, mem_Ioi]
        by_cases ht : t = 0
        · simp [ht, hxW]
        · have hgt : 0 < t := lt_of_le_of_ne t.property.1 (Ne.symm ht)
          simp [ht, hyW, hgt]
      rw [hpre]; exact isOpen_Ioi
    · have hpre : (fun t : I ↦ if t = 0 then x else y) ⁻¹' (Subtype.val ⁻¹' W) = ∅ := by
        ext t; by_cases ht : t = 0 <;> simp [ht, hxW, hyW]
      rw [hpre]; exact isOpen_empty

/-! ### Open cover of `Space` and its four-point circle equator `S1` -/

/-- The lower-left contractible cone `U₀ = ↑(0, false)`. -/
def coneFalse : Set Space := {x | (⟨0, false⟩ : Space) ≤ x}

/-- The lower-right contractible cone `U₁ = ↑(0, true)`. -/
def coneTrue : Set Space := {x | (⟨0, true⟩ : Space) ≤ x}

theorem isOpen_coneFalse : IsOpen coneFalse :=
  isOpen_iff.mpr fun _ _ hxy hx ↦ le_trans hx hxy

theorem isOpen_coneTrue : IsOpen coneTrue :=
  isOpen_iff.mpr fun _ _ hxy hx ↦ le_trans hx hxy

theorem coneFalse_union_coneTrue : coneFalse ∪ coneTrue = univ := by
  ext ⟨l, s⟩
  simp only [mem_union, coneFalse, coneTrue, mem_ofPred_eq, mem_univ, iff_true]
  fin_cases l
  · cases s
    · exact Or.inl (Or.inl rfl)
    · exact Or.inr (Or.inl rfl)
  · exact Or.inl (Or.inr (show (0 : Fin 3) < 1 by decide))
  · exact Or.inl (Or.inr (show (0 : Fin 3) < 2 by decide))

instance : ContractibleSpace (coneFalse : Set Space) :=
  contractibleSpace_of_exists_bot ⟨⟨0, false⟩, Or.inl rfl⟩ fun x ↦ x.property

instance : ContractibleSpace (coneTrue : Set Space) :=
  contractibleSpace_of_exists_bot ⟨⟨0, true⟩, Or.inl rfl⟩ fun x ↦ x.property

/-- The equator `coneFalse ∩ coneTrue` is the four-point finite circle (levels 1 and 2). -/
abbrev Equator : Type := (coneFalse ∩ coneTrue : Set Space)

theorem mem_equator_iff (x : Space) : x ∈ coneFalse ∩ coneTrue ↔ x.level ≠ 0 := by
  rcases x with ⟨l, s⟩
  fin_cases l <;> cases s <;> simp [coneFalse, coneTrue, LE.le]

/-- The equator is path-connected. -/
instance : PathConnectedSpace Equator := by
  let p1 : Equator := ⟨⟨1, false⟩, (mem_equator_iff _).mpr (by decide)⟩
  let p2f : Equator := ⟨⟨2, false⟩, (mem_equator_iff _).mpr (by decide)⟩
  let p2t : Equator := ⟨⟨2, true⟩, (mem_equator_iff _).mpr (by decide)⟩
  have hbase (x : Equator) : Joined p2f x := by
    rcases x with ⟨⟨l, s⟩, hx⟩
    have hl : l ≠ 0 := (mem_equator_iff _).mp hx
    have h12f : Joined p1 p2f :=
      joined_of_le (A := coneFalse ∩ coneTrue) (x := p1) (y := p2f) (Or.inr (by decide))
    have h12t : Joined p1 p2t :=
      joined_of_le (A := coneFalse ∩ coneTrue) (x := p1) (y := p2t) (Or.inr (by decide))
    fin_cases l
    · exact absurd rfl hl
    · exact (joined_of_le (A := coneFalse ∩ coneTrue) (x := ⟨⟨1, s⟩, hx⟩) (y := p2f)
        (Or.inr (show (1 : Fin 3) < 2 by decide))).symm
    · cases s
      · exact Joined.refl _
      · exact h12f.symm.trans h12t
  exact ⟨⟨p2f⟩, fun x y ↦ (hbase x).symm.trans (hbase y)⟩

/-- `Space` itself is path-connected. -/
instance : PathConnectedSpace Space := by
  let p0 : Space := ⟨0, false⟩
  let p2f : Space := ⟨2, false⟩
  let p2t : Space := ⟨2, true⟩
  have hbase (x : Space) : Joined p2f x := by
    rcases x with ⟨l, s⟩
    have h02f : Joined p0 p2f :=
      (joined_of_le (A := univ) (x := ⟨p0, trivial⟩) (y := ⟨p2f, trivial⟩)
        (Or.inr (by decide))).map continuous_subtypeVal
    fin_cases l
    · exact ((joined_of_le (A := univ) (x := ⟨⟨0, s⟩, trivial⟩) (y := ⟨p2f, trivial⟩)
        (Or.inr (show (0 : Fin 3) < 2 by decide))).map continuous_subtypeVal).symm
    · exact ((joined_of_le (A := univ) (x := ⟨⟨1, s⟩, trivial⟩) (y := ⟨p2f, trivial⟩)
        (Or.inr (show (1 : Fin 3) < 2 by decide))).map continuous_subtypeVal).symm
    · cases s
      · exact Joined.refl _
      · have h02t : Joined p0 p2t :=
          (joined_of_le (A := univ) (x := ⟨p0, trivial⟩) (y := ⟨p2t, trivial⟩)
            (Or.inr (by decide))).map continuous_subtypeVal
        exact h02f.symm.trans h02t
  exact ⟨⟨p2f⟩, fun x y ↦ (hbase x).symm.trans (hbase y)⟩

/-! ### Singular homology of the equator `S¹` and `Space` -/

/-- The left contractible half of the equator: `↑(1, false)`. -/
def eqConeFalse : Set Equator := {x | (⟨1, false⟩ : Space) ≤ x.val}

/-- The right contractible half of the equator: `↑(1, true)`. -/
def eqConeTrue : Set Equator := {x | (⟨1, true⟩ : Space) ≤ x.val}

theorem isOpen_eqConeFalse : IsOpen eqConeFalse := by
  have h : IsOpen {x : Space | (⟨1, false⟩ : Space) ≤ x} :=
    isOpen_iff.mpr fun _ _ hxy hx ↦ le_trans hx hxy
  exact h.preimage continuous_subtypeVal

theorem isOpen_eqConeTrue : IsOpen eqConeTrue := by
  have h : IsOpen {x : Space | (⟨1, true⟩ : Space) ≤ x} :=
    isOpen_iff.mpr fun _ _ hxy hx ↦ le_trans hx hxy
  exact h.preimage continuous_subtypeVal

theorem eqConeFalse_union_eqConeTrue : eqConeFalse ∪ eqConeTrue = univ := by
  ext ⟨⟨l, s⟩, hx⟩
  simp only [mem_union, eqConeFalse, eqConeTrue, mem_ofPred_eq, mem_univ, iff_true]
  have hl : l ≠ 0 := (mem_equator_iff _).mp hx
  fin_cases l
  · exact absurd rfl hl
  · cases s
    · exact Or.inl (Or.inl rfl)
    · exact Or.inr (Or.inl rfl)
  · exact Or.inl (Or.inr (show (1 : Fin 3) < 2 by decide))

/-- Homeomorphism between `eqConeFalse` and `{x : Space | (1, false) ≤ x}`. -/
def eqConeFalseHomeomorph :
    (eqConeFalse : Set Equator) ≃ₜ {x : Space | (⟨1, false⟩ : Space) ≤ x} where
  toFun x := ⟨x.val.val, x.property⟩
  invFun x := ⟨⟨x.val, (mem_equator_iff x.val).mpr (by
    rcases x with ⟨⟨l, s⟩, hx⟩
    fin_cases l
    · rcases hx with h | h <;> cases h
    · exact show (1 : Fin 3) ≠ 0 by decide
    · exact show (2 : Fin 3) ≠ 0 by decide)⟩, x.property⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _
  continuous_invFun := (continuous_subtypeVal.subtype_mk _).subtype_mk _

/-- Homeomorphism between `eqConeTrue` and the subspace `{x : Space | (1, true) ≤ x}`. -/
def eqConeTrueHomeomorph : (eqConeTrue : Set Equator) ≃ₜ {x : Space | (⟨1, true⟩ : Space) ≤ x} where
  toFun x := ⟨x.val.val, x.property⟩
  invFun x := ⟨⟨x.val, (mem_equator_iff x.val).mpr (by
    rcases x with ⟨⟨l, s⟩, hx⟩
    fin_cases l
    · rcases hx with h | h <;> cases h
    · exact show (1 : Fin 3) ≠ 0 by decide
    · exact show (2 : Fin 3) ≠ 0 by decide)⟩, x.property⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _
  continuous_invFun := (continuous_subtypeVal.subtype_mk _).subtype_mk _

instance : ContractibleSpace (eqConeFalse : Set Equator) := by
  have : ContractibleSpace {x : Space | (⟨1, false⟩ : Space) ≤ x} :=
    contractibleSpace_of_exists_bot ⟨⟨1, false⟩, Or.inl rfl⟩ fun x ↦ x.property
  exact eqConeFalseHomeomorph.toHomotopyEquiv.contractibleSpace

instance : ContractibleSpace (eqConeTrue : Set Equator) := by
  have : ContractibleSpace {x : Space | (⟨1, true⟩ : Space) ≤ x} :=
    contractibleSpace_of_exists_bot ⟨⟨1, true⟩, Or.inl rfl⟩ fun x ↦ x.property
  exact eqConeTrueHomeomorph.toHomotopyEquiv.contractibleSpace

/-- The intersection `eqConeFalse ∩ eqConeTrue` consists of `(2, false)` and `(2, true)` with the
discrete topology, so it is homeomorphic to `Bool`. -/
def eqInterHomeomorphBool : (eqConeFalse ∩ eqConeTrue : Set Equator) ≃ₜ Bool where
  toFun x := x.val.val.side
  invFun b :=
    ⟨⟨⟨2, b⟩, (mem_equator_iff _).mpr (show (2 : Fin 3) ≠ 0 by decide)⟩,
      Or.inr (show (1 : Fin 3) < 2 by decide), Or.inr (show (1 : Fin 3) < 2 by decide)⟩
  left_inv x := by
    rcases x with ⟨⟨⟨l, s⟩, hx⟩, h1, h2⟩
    apply Subtype.ext
    apply Subtype.ext
    fin_cases l
    · rcases h1 with h | h <;> cases h
    · cases s
      · rcases h2 with h | h
        · cases h
        · exact absurd h (show ¬ (1 : Fin 3) < 1 by decide)
      · rcases h1 with h | h
        · cases h
        · exact absurd h (show ¬ (1 : Fin 3) < 1 by decide)
    · rfl
  right_inv _ := rfl
  continuous_toFun := by
    rw [continuous_def]
    intro U _
    have hopen (b : Bool) : IsOpen {x : Space | x = ⟨2, b⟩} := by
      rw [isOpen_iff]
      rintro x y hxy rfl
      rcases hxy with rfl | hlt
      · rfl
      · rcases y with ⟨l, s⟩
        fin_cases l
        · exact absurd hlt (show ¬ (2 : Fin 3) < 0 by decide)
        · exact absurd hlt (show ¬ (2 : Fin 3) < 1 by decide)
        · exact absurd hlt (show ¬ (2 : Fin 3) < 2 by decide)
    have hpre : (fun x : (eqConeFalse ∩ eqConeTrue : Set Equator) ↦ x.val.val.side) ⁻¹' U =
        (Subtype.val ∘ Subtype.val) ⁻¹' (⋃ b ∈ U, {x : Space | x = ⟨2, b⟩}) := by
      ext ⟨⟨⟨l, s⟩, hx⟩, h1, h2⟩
      have hl2 : l = 2 := by
        fin_cases l
        · rcases h1 with h | h <;> cases h
        · cases s
          · rcases h2 with h | h
            · cases h
            · exact absurd h (show ¬ (1 : Fin 3) < 1 by decide)
          · rcases h1 with h | h
            · cases h
            · exact absurd h (show ¬ (1 : Fin 3) < 1 by decide)
        · rfl
      subst hl2
      simp
    rw [hpre]
    exact (isOpen_biUnion fun b _ ↦ hopen b).preimage
      (continuous_subtypeVal.comp continuous_subtypeVal)
  continuous_invFun := continuous_of_discreteTopology

/-- `H₁(Equator; ℤ) ≃ₗ[ℤ] ℤ`. -/
noncomputable def equatorH1Equiv : SingularHomology ℤ Equator 1 ≃ₗ[ℤ] ℤ :=
  mayerVietorisH1OfBoolInter ℤ isOpen_eqConeFalse isOpen_eqConeTrue
    eqConeFalse_union_eqConeTrue eqInterHomeomorphBool.toHomotopyEquiv

/-- `Hₙ(Equator; ℤ) = 0` for all `n ≥ 2`. -/
theorem equatorHigherHomology_subsingleton {n : ℕ} (hn : 2 ≤ n) :
    Subsingleton (SingularHomology ℤ Equator n) := by
  obtain ⟨k, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
  have hk : 1 ≤ k := by omega
  let e1 := mayerVietorisIsoOfContractibleCover ℤ isOpen_eqConeFalse isOpen_eqConeTrue
    eqConeFalse_union_eqConeTrue hk
  let e2 := homotopyEquivSingularHomologyEquiv ℤ eqInterHomeomorphBool.toHomotopyEquiv k
  have : Subsingleton (SingularHomology ℤ Bool k) :=
    totallyDisconnected_singularHomology_subsingleton ℤ hk
  exact (e1.trans e2).toEquiv.subsingleton

/-- `H₀(Space; ℤ) ≃ₗ[ℤ] ℤ`. -/
noncomputable def h0Equiv : SingularHomology ℤ Space 0 ≃ₗ[ℤ] ℤ :=
  pathConnectedSingularHomologyZeroEquiv ℤ

/-- `H₁(Space; ℤ) = 0`. -/
theorem h1_subsingleton : Subsingleton (SingularHomology ℤ Space 1) :=
  mayerVietoris_trivial_H1_of_pathConnected_inter ℤ isOpen_coneFalse isOpen_coneTrue
    coneFalse_union_coneTrue

/-- `H₂(Space; ℤ) ≃ₗ[ℤ] ℤ`. -/
noncomputable def h2Equiv : SingularHomology ℤ Space 2 ≃ₗ[ℤ] ℤ :=
  (mayerVietorisIsoOfContractibleCover ℤ isOpen_coneFalse isOpen_coneTrue
    coneFalse_union_coneTrue (n := 1) le_rfl).trans equatorH1Equiv

/-- `Hₙ(Space; ℤ) = 0` for all `n ≥ 3`. -/
theorem hGe3_subsingleton {n : ℕ} (hn : 3 ≤ n) : Subsingleton (SingularHomology ℤ Space n) := by
  obtain ⟨k, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
  have hk : 2 ≤ k := by omega
  let e := mayerVietorisIsoOfContractibleCover ℤ isOpen_coneFalse isOpen_coneTrue
    coneFalse_union_coneTrue (by omega : 1 ≤ k)
  have : Subsingleton (SingularHomology ℤ Equator k) := equatorHigherHomology_subsingleton hk
  exact e.toEquiv.subsingleton

/-- McCord's six-point two-sphere is not acyclic (`H₂ ≅ ℤ ≠ 0`). -/
theorem not_acyclicSpace : ¬ AcyclicSpace Space := by
  intro h
  have : Subsingleton (SingularHomology ℤ Space 2) := h.vanish 2 (by omega)
  have h01 : (0 : ℤ) = 1 := by
    have := Subsingleton.elim (h2Equiv.symm 0) (h2Equiv.symm 1)
    exact h2Equiv.symm.injective this
  exact zero_ne_one h01

/-- McCord's six-point two-sphere has finitely generated total singular homology. -/
theorem finitelyGeneratedHomologySpace : FinitelyGeneratedHomologySpace Space where
  bounded := ⟨3, fun _ hn ↦ hGe3_subsingleton hn⟩
  fg n := by
    match n with
    | 0 => exact Module.Finite.equiv h0Equiv.symm
    | 1 =>
      have : Subsingleton (SingularHomology ℤ Space 1) := h1_subsingleton
      infer_instance
    | 2 => exact Module.Finite.equiv h2Equiv.symm
    | k + 3 =>
      have : Subsingleton (SingularHomology ℤ Space (k + 3)) := hGe3_subsingleton (by omega)
      infer_instance

/-- McCord's six-point two-sphere has torsion-free singular homology. -/
theorem torsionFreeHomologySpace : TorsionFreeHomologySpace Space where
  out n x k hk hkx := by
    match n with
    | 0 =>
      apply h0Equiv.injective
      have h : (k : ℤ) * h0Equiv x = 0 := by
        have := congrArg h0Equiv hkx
        simpa [map_nsmul, map_zero] using this
      rcases mul_eq_zero.mp h with hk0 | hx0
      · exact absurd (Nat.cast_eq_zero.mp hk0) hk
      · simpa [map_zero] using hx0
    | 1 =>
      have : Subsingleton (SingularHomology ℤ Space 1) := h1_subsingleton
      exact Subsingleton.elim x 0
    | 2 =>
      apply h2Equiv.injective
      have h : (k : ℤ) * h2Equiv x = 0 := by
        have := congrArg h2Equiv hkx
        simpa [map_nsmul, map_zero] using this
      rcases mul_eq_zero.mp h with hk0 | hx0
      · exact absurd (Nat.cast_eq_zero.mp hk0) hk
      · simpa [map_zero] using hx0
    | m + 3 =>
      have : Subsingleton (SingularHomology ℤ Space (m + 3)) := hGe3_subsingleton (by omega)
      exact Subsingleton.elim x 0

/-! ### Simple connectedness and non-asphericity -/

/-- Van Kampen for a cover by two contractible open sets with path-connected intersection. -/
theorem simplyConnectedSpace_of_contractible_open_cover {X : Type*} [TopologicalSpace X]
    {U V : Set X} (hU : IsOpen U) (hV : IsOpen V) (hUV : U ∪ V = univ)
    [ContractibleSpace (U : Set X)] [ContractibleSpace (V : Set X)]
    [hUV_pc : PathConnectedSpace (U ∩ V : Set X)] :
    SimplyConnectedSpace X := by
  classical
  obtain ⟨⟨x₀, hx₀U, hx₀V⟩⟩ := hUV_pc.nonempty
  have hchoose (x : X) : ∃ γ : Path x₀ x,
      (x ∈ U → range γ ⊆ U) ∧ (x ∈ V → range γ ⊆ V) := by
    by_cases hxu : x ∈ U
    · by_cases hxv : x ∈ V
      · obtain ⟨p⟩ := hUV_pc.joined ⟨x₀, hx₀U, hx₀V⟩ ⟨x, hxu, hxv⟩
        refine ⟨p.map continuous_subtypeVal, ?_, ?_⟩
        · rintro _ _ ⟨t, rfl⟩; exact (p t).property.1
        · rintro _ _ ⟨t, rfl⟩; exact (p t).property.2
      · obtain ⟨p⟩ := (inferInstance : PathConnectedSpace (U : Set X)).joined
          ⟨x₀, hx₀U⟩ ⟨x, hxu⟩
        refine ⟨p.map continuous_subtypeVal, ?_, fun h ↦ absurd h hxv⟩
        rintro _ _ ⟨t, rfl⟩; exact (p t).property
    · have hxv : x ∈ V := by
        have : x ∈ U ∪ V := hUV ▸ mem_univ x
        exact this.resolve_left hxu
      obtain ⟨p⟩ := (inferInstance : PathConnectedSpace (V : Set X)).joined
        ⟨x₀, hx₀V⟩ ⟨x, hxv⟩
      refine ⟨p.map continuous_subtypeVal, fun h ↦ absurd h hxu, ?_⟩
      rintro _ _ ⟨t, rfl⟩; exact (p t).property
  choose p hpU hpV using hchoose
  let arrow {a b : X} (γ : Path a b) :
      FundamentalGroupoid.mk a ⟶ FundamentalGroupoid.mk b :=
    FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ)
  have hbase {W : Set X} [ContractibleSpace (W : Set X)] {a b : X}
      (γ : Path a b) (haW : a ∈ W) (hbW : b ∈ W) (hγW : range γ ⊆ W)
      (hpaW : range (p a) ⊆ W) (hpbW : range (p b) ⊆ W) :
      arrow γ = arrow (p a).symm ≫ arrow (p b) := by
    have : SimplyConnectedSpace (W : Set X) := inferInstance
    let paW : Path (⟨x₀, hpaW ⟨0, (p a).source⟩⟩ : W) ⟨a, haW⟩ :=
      { toFun := fun t ↦ ⟨p a t, hpaW ⟨t, rfl⟩⟩
        continuous_toFun := (p a).continuous.subtype_mk _
        source' := Subtype.ext (p a).source
        target' := Subtype.ext (p a).target }
    let pbW : Path (⟨x₀, hpaW ⟨0, (p a).source⟩⟩ : W) ⟨b, hbW⟩ :=
      { toFun := fun t ↦ ⟨p b t, hpbW ⟨t, rfl⟩⟩
        continuous_toFun := (p b).continuous.subtype_mk _
        source' := Subtype.ext (p b).source
        target' := Subtype.ext (p b).target }
    let γW : Path (⟨a, haW⟩ : W) ⟨b, hbW⟩ :=
      { toFun := fun t ↦ ⟨γ t, hγW ⟨t, rfl⟩⟩
        continuous_toFun := γ.continuous.subtype_mk _
        source' := Subtype.ext γ.source
        target' := Subtype.ext γ.target }
    have hhomW : (paW.trans γW).Homotopic pbW := SimplyConnectedSpace.paths_homotopic _ _
    have hhomX : ((p a).trans γ).Homotopic (p b) := by
      have h1 := hhomW.map ⟨Subtype.val, continuous_subtypeVal⟩
      have hmap_pa : paW.map continuous_subtypeVal = p a := by ext t; rfl
      have hmap_pb : pbW.map continuous_subtypeVal = p b := by ext t; rfl
      have hmap_γ : γW.map continuous_subtypeVal = γ := by ext t; rfl
      simpa [Path.map_trans, hmap_pa, hmap_pb, hmap_γ] using h1
    have hcomp : arrow (p a) ≫ arrow γ = arrow (p b) :=
      Quotient.sound hhomX
    have hcancel : arrow (p a).symm ≫ arrow (p a) = 𝟙 (FundamentalGroupoid.mk a) :=
      Quotient.sound (Path.Homotopic.symm_trans (p a))
    calc
      arrow γ = 𝟙 (FundamentalGroupoid.mk a) ≫ arrow γ := (Category.id_comp _).symm
      _ = (arrow (p a).symm ≫ arrow (p a)) ≫ arrow γ := by rw [hcancel]
      _ = arrow (p a).symm ≫ (arrow (p a) ≫ arrow γ) := Category.assoc _ _ _
      _ = arrow (p a).symm ≫ arrow (p b) := by rw [hcomp]
  have hall : ∀ {x y : FundamentalGroupoid X} (f : x ⟶ y),
      f = arrow (p x.as).symm ≫ arrow (p y.as) := by
    let cov : Bool → Set X := fun b ↦ if b then V else U
    have hcov_open : ∀ b, IsOpen (cov b) := fun b ↦ by cases b <;> simpa [cov] using ‹_›
    have hcov_univ : (⋃ b, cov b) = univ := by
      ext z
      simp only [mem_iUnion, cov, mem_univ, iff_true]
      have hz : z ∈ U ∪ V := hUV ▸ mem_univ z
      rcases hz with hzU | hzV
      · exact ⟨false, hzU⟩
      · exact ⟨true, hzV⟩
    intro x y f
    refine FinitePoset.fundamentalGroupoid_openCover_induction cov hcov_open hcov_univ
      (fun {x y} f ↦ f = arrow (p x.as).symm ≫ arrow (p y.as)) ?_ ?_ ?_ f
    · intro x
      exact (Quotient.sound (Path.Homotopic.symm_trans (p x.as))).symm
    · intro x y z f g hf hg
      have hcancel : arrow (p y.as) ≫ arrow (p y.as).symm = 𝟙 (FundamentalGroupoid.mk x₀) :=
        Quotient.sound (Path.Homotopic.trans_symm (p y.as))
      rw [hf, hg, Category.assoc, ← Category.assoc (arrow (p y.as)), hcancel, Category.id_comp]
    · intro b a c γ hγ
      cases b
      · have hγU : range γ ⊆ U := hγ
        have haU : a ∈ U := hγU ⟨0, γ.source⟩
        have hcU : c ∈ U := hγU ⟨1, γ.target⟩
        exact hbase γ haU hcU hγU (hpU a haU) (hpU c hcU)
      · have hγV : range γ ⊆ V := hγ
        have haV : a ∈ V := hγV ⟨0, γ.source⟩
        have hcV : c ∈ V := hγV ⟨1, γ.target⟩
        exact hbase γ haV hcV hγV (hpV a haV) (hpV c hcV)
  have hpc : PathConnectedSpace X := ⟨⟨x₀⟩, fun x y ↦ ⟨(p x).symm.trans (p y)⟩⟩
  rw [simply_connected_iff_paths_homotopic]
  refine ⟨hpc, fun a b ↦ ⟨fun q₁ q₂ ↦ ?_⟩⟩
  refine Quotient.inductionOn₂ q₁ q₂ fun γ₁ γ₂ ↦ ?_
  have h1 : arrow γ₁ = arrow γ₂ := by
    rw [hall (arrow γ₁), hall (arrow γ₂)]
  exact h1

/-- McCord's six-point two-sphere is simply connected. -/
theorem simplyConnectedSpace : SimplyConnectedSpace Space :=
  simplyConnectedSpace_of_contractible_open_cover isOpen_coneFalse isOpen_coneTrue
    coneFalse_union_coneTrue

/-- McCord's six-point two-sphere is not aspherical (it is simply connected but not acyclic). -/
theorem not_asphericalSpace : ¬ AsphericalSpace Space := by
  intro hA
  have : SimplyConnectedSpace Space := simplyConnectedSpace
  exact not_acyclicSpace (TopologyByExample.acyclic_of_simplyConnected_aspherical hA)

/-! ### General-topology properties -/

/-- McCord's six-point two-sphere has cardinality `6 < 𝔠`. -/
theorem cardinality_lt_continuum : Cardinal.mk Space < Cardinal.continuum := by
  calc
    Cardinal.mk Space < Cardinal.aleph0 := Cardinal.lt_aleph0_of_finite Space
    _ < Cardinal.continuum := Cardinal.aleph0_lt_continuum

/-- McCord's six-point two-sphere has an isolated point, namely `(2, false)`. -/
theorem hasIsolatedPoint : HasIsolatedPoint Space := by
  refine ⟨⟨2, false⟩, isOpen_iff.mpr ?_⟩
  rintro x y hxy rfl
  rcases hxy with rfl | hlt
  · rfl
  · rcases y with ⟨l, s⟩
    fin_cases l
    · exact absurd hlt (show ¬ (2 : Fin 3) < 0 by decide)
    · exact absurd hlt (show ¬ (2 : Fin 3) < 1 by decide)
    · exact absurd hlt (show ¬ (2 : Fin 3) < 2 by decide)

/-- McCord's six-point two-sphere is not `T₁`. -/
theorem not_t1Space : ¬ T1Space Space := by
  intro h
  have hopen2 : IsOpen ({(⟨2, false⟩ : Space)}ᶜ : Set Space) :=
    (isClosed_singleton).isOpen_compl
  have hmem2 : (⟨0, false⟩ : Space) ∈ ({(⟨2, false⟩ : Space)}ᶜ : Set Space) := by
    simp
  exact isOpen_iff.mp hopen2 (Or.inr (by decide) : (⟨0, false⟩ : Space) ≤ ⟨2, false⟩) hmem2 rfl

/-- McCord's six-point two-sphere is a `k₂`-space (compactly generated), being finite and hence
first countable. -/
theorem compactlyGeneratedSpace : CompactlyGeneratedSpace Space := by
  have : FirstCountableTopology Space := by
    constructor
    intro x
    refine ⟨{Ici x}, Set.countable_singleton _, ?_⟩
    apply Filter.ext
    intro s
    rw [Filter.generate_singleton, Filter.mem_principal, mem_nhds_iff]
    constructor
    · rintro ⟨U, hUs, hUo, hxU⟩ y hy
      exact hUs (isOpen_iff.mp hUo hy hxU)
    · intro hsub
      exact ⟨Ici x, hsub, isOpen_iff.mpr (IsUpperSet.Ici x), self_mem_Ici⟩
  infer_instance

/-- McCord's six-point two-sphere is not a `k₃`-space: every Hausdorff subspace of a finite space
is discrete, so every subset passes the `k₃` closedness test, yet `Space` is not discrete. -/
theorem not_k3Space : ¬ CompactTests.KThree Space := by
  intro hk3
  have hclosed : IsClosed ({(⟨2, false⟩ : Space)} : Set Space) := by
    apply hk3.out
    intro K _ hK
    have : Finite K := Subtype.finite
    have : DiscreteTopology K := Finite.instDiscreteTopology
    exact isClosed_discrete _
  have hopen : IsOpen ({(⟨2, false⟩ : Space)}ᶜ : Set Space) := hclosed.isOpen_compl
  have hmem : (⟨0, false⟩ : Space) ∈ ({(⟨2, false⟩ : Space)}ᶜ : Set Space) := by simp
  exact isOpen_iff.mp hopen (Or.inr (by decide) : (⟨0, false⟩ : Space) ≤ ⟨2, false⟩) hmem rfl

end TopologyByExample.McCordSixPointTwoSphere
