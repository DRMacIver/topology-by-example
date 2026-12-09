/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3

/-!
# Dimension theory of finite Alexandroff `T₀`-spaces

Shared constructions and dimension lemmas for finite posets equipped with their upper-set
(Alexandroff) `T₀` topology, used to resolve Georgiou et al.'s dimension realization problems in
QAGT 42(1) (`TBE-OP-4774` through `TBE-OP-4779`).

## Building blocks

For a partial order `P`, `upperSetTop P` is the Alexandroff `T₀` topology whose open sets are
upper sets. We analyze four families of finite posets:

* `ChainPoset n`: `Fin (n + 1)` with its linear order —
  `ind = n`, `Ind = 0`, `dim = 0`, `dim_q = 0`.
* `FanPoset n`: `Option (Fin (n + 1))` with `none` above all `some i` —
  `ind = 1`, `Ind = 1` (for `n ≥ 1`), `dim = n`, `dim_q = n`; for the subspace of minimal points,
  `dim(Q, X) = 0` and `dim*(Q, X) = r-dim(Q, X) = n`.
* `BotFan n`: `Option (FanPoset n)` with `none` below everything —
  `dim = 0`, `dim_q = n`; for the copy of `FanPoset n`, `dim(Q, X) = dim*(Q, X) = 0` and
  `r-dim(Q, X) = n`.
* `SimplexPoset m`: nonempty subsets of `Fin (m + 1)` ordered by inclusion —
  `Ind = m`, `ind ≤ m`, `dim ≤ m`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.AlexandroffDimensions

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ3
open Set

/-! ### 1. Upper-set Alexandroff topology on a partial order -/

/-- The Alexandroff `T₀` topology on a partial order `P`: open sets are upper sets. -/
@[instance_reducible]
def upperSetTop (P : Type) [PartialOrder P] : TopologicalSpace P where
  IsOpen U := ∀ a ∈ U, ∀ b : P, a ≤ b → b ∈ U
  isOpen_univ _ _ _ _ := trivial
  isOpen_inter _ _ hU hV a ha b hab := ⟨hU a ha.1 b hab, hV a ha.2 b hab⟩
  isOpen_sUnion _ h𝒮 a := by
    rintro ⟨U, hU𝒮, haU⟩ b hab
    exact ⟨U, hU𝒮, h𝒮 U hU𝒮 a haU b hab⟩

lemma isAlexandroffSpace_upperSetTop (P : Type) [PartialOrder P] :
    @IsAlexandroffSpace P (upperSetTop P) := by
  intro 𝒰 h𝒰 a ha b hab U hU𝒰
  exact h𝒰 U hU𝒰 a (ha U hU𝒰) b hab

lemma t0Space_upperSetTop (P : Type) [PartialOrder P] : @T0Space P (upperSetTop P) := by
  let _ : TopologicalSpace P := upperSetTop P
  refine ⟨fun x y h ↦ ?_⟩
  have h1 : IsOpen {z : P | x ≤ z} := fun _ ha _ hab ↦ ha.trans hab
  have h2 : IsOpen {z : P | y ≤ z} := fun _ ha _ hab ↦ ha.trans hab
  have hxy : x ≤ y := ((inseparable_iff_forall_isOpen.mp h) _ h1).mp le_rfl
  have hyx : y ≤ x := ((inseparable_iff_forall_isOpen.mp h) _ h2).mpr le_rfl
  exact le_antisymm hxy hyx

lemma isOpen_Ici_upperSetTop {P : Type} [PartialOrder P] (x : P) :
    @IsOpen P (upperSetTop P) {y : P | x ≤ y} :=
  fun _ ha _ hab ↦ ha.trans hab

lemma isClosed_iff_lower_upperSetTop {P : Type} [PartialOrder P] {F : Set P} :
    @IsClosed P (upperSetTop P) F ↔ ∀ a ∈ F, ∀ b : P, b ≤ a → b ∈ F := by
  let _ : TopologicalSpace P := upperSetTop P
  rw [← isOpen_compl_iff]
  constructor
  · intro h a ha b hba
    by_contra hb
    exact h b hb a hba ha
  · intro h a ha b hab hb
    exact ha (h b hb a hab)

lemma mem_closure_upperSetTop {P : Type} [PartialOrder P] {S : Set P} {x : P} :
    x ∈ @closure P (upperSetTop P) S ↔ ∃ y ∈ S, x ≤ y := by
  let _ : TopologicalSpace P := upperSetTop P
  rw [mem_closure_iff]
  constructor
  · intro h
    obtain ⟨y, hyU, hyS⟩ := h {z : P | x ≤ z} (isOpen_Ici_upperSetTop x) le_rfl
    exact ⟨y, hyS, hyU⟩
  · rintro ⟨y, hyS, hxy⟩ U hUo hxU
    exact ⟨y, hUo x hxU y hxy, hyS⟩

lemma mem_frontier_of_isOpen_upperSetTop {P : Type} [PartialOrder P] {V : Set P}
    (hVo : @IsOpen P (upperSetTop P) V) {x : P} :
    x ∈ @frontier P (upperSetTop P) V ↔ (∃ y ∈ V, x ≤ y) ∧ x ∉ V := by
  let _ : TopologicalSpace P := upperSetTop P
  rw [frontier, hVo.interior_eq]
  exact and_congr_left fun _ ↦ mem_closure_upperSetTop

/-- The subspace topology on a subset `S ⊆ P` induced by `upperSetTop P` equals `upperSetTop ↥S`. -/
lemma subtype_upperSetTop_eq {P : Type} [PartialOrder P] (S : Set P) :
    @instTopologicalSpaceSubtype P (· ∈ S) (upperSetTop P) = upperSetTop ↥S := by
  ext U
  constructor
  · rintro ⟨W, hWo, rfl⟩ a ha b hab
    exact hWo a.val ha b.val hab
  · intro hUo
    refine ⟨{x : P | ∃ a ∈ U, a.val ≤ x}, ?_, ?_⟩
    · rintro _ ⟨a, haU, hax⟩ y hxy
      exact ⟨a, haU, hax.trans hxy⟩
    · ext b
      constructor
      · rintro ⟨a, haU, hab⟩
        exact hUo a haU b hab
      · intro hbU
        exact ⟨b, hbU, le_rfl⟩

/-- An order isomorphism induces a homeomorphism between upper-set topologies. -/
def homeomorphOfOrderIso {P Q : Type} [PartialOrder P] [PartialOrder Q] (e : P ≃o Q) :
    @Homeomorph P Q (upperSetTop P) (upperSetTop Q) := by
  let _ : TopologicalSpace P := upperSetTop P
  let _ : TopologicalSpace Q := upperSetTop Q
  exact
    { toEquiv := e.toEquiv
      continuous_toFun := by
        rw [continuous_def]
        intro U hUo a ha b hab
        exact hUo (e a) ha (e b) (e.monotone hab)
      continuous_invFun := by
        rw [continuous_def]
        intro U hUo a ha b hab
        exact hUo (e.symm a) ha (e.symm b) (e.symm.monotone hab) }

/-! ### 2. General dimension lemmas: emptiness, monotonicity, homeomorphisms, closed sets -/

lemma smallInductiveDimLe_of_isEmpty (k : ℕ) {X : Type} [TopologicalSpace X] (h : IsEmpty X) :
    SmallInductiveDimLe k X := by
  cases k with
  | zero => intro x; exact h.elim x
  | succ _ => intro x; exact h.elim x

lemma largeInductiveDimLe_of_isEmpty :
    ∀ (k : ℕ) {X : Type} [TopologicalSpace X], IsEmpty X → LargeInductiveDimLe k X := by
  intro k
  induction k with
  | zero =>
    intro X _ h F U _ _ _
    exact ⟨∅, isOpen_empty, fun x _ ↦ h.elim x, empty_subset _, by simp⟩
  | succ k ih =>
    intro X _ h F U _ _ _
    exact ⟨∅, isOpen_empty, fun x _ ↦ h.elim x, empty_subset _, ih ⟨fun y ↦ h.elim y.val⟩⟩

lemma smallInductiveDimLe_mono :
    ∀ {k l : ℕ}, k ≤ l → ∀ {X : Type} [TopologicalSpace X],
      SmallInductiveDimLe k X → SmallInductiveDimLe l X := by
  intro k
  induction k with
  | zero =>
    intro l _ X _ h0
    cases l with
    | zero => exact h0
    | succ l' =>
      intro x U hUo hxU
      obtain ⟨V, hVo, hxV, hVU, hfr⟩ := h0 x U hUo hxU
      refine ⟨V, hVo, hxV, hVU, smallInductiveDimLe_of_isEmpty l' ⟨fun y ↦ ?_⟩⟩
      let w : X := y.val
      have hw : w ∈ frontier V := y.property
      rw [hfr] at hw
      exact hw
  | succ k ih =>
    intro l hkl X _ hk
    cases l with
    | zero => omega
    | succ l' =>
      intro x U hUo hxU
      obtain ⟨V, hVo, hxV, hVU, hfr⟩ := hk x U hUo hxU
      exact ⟨V, hVo, hxV, hVU, ih (Nat.le_of_succ_le_succ hkl) hfr⟩

lemma largeInductiveDimLe_mono :
    ∀ {k l : ℕ}, k ≤ l → ∀ {X : Type} [TopologicalSpace X],
      LargeInductiveDimLe k X → LargeInductiveDimLe l X := by
  intro k
  induction k with
  | zero =>
    intro l _ X _ h0
    cases l with
    | zero => exact h0
    | succ l' =>
      intro F U hFc hUo hFU
      obtain ⟨V, hVo, hFV, hVU, hfr⟩ := h0 F U hFc hUo hFU
      refine ⟨V, hVo, hFV, hVU, largeInductiveDimLe_of_isEmpty l' ⟨fun y ↦ ?_⟩⟩
      let w : X := y.val
      have hw : w ∈ frontier V := y.property
      rw [hfr] at hw
      exact hw
  | succ k ih =>
    intro l hkl X _ hk
    cases l with
    | zero => omega
    | succ l' =>
      intro F U hFc hUo hFU
      obtain ⟨V, hVo, hFV, hVU, hfr⟩ := hk F U hFc hUo hFU
      exact ⟨V, hVo, hFV, hVU, ih (Nat.le_of_succ_le_succ hkl) hfr⟩

lemma coveringDimLe_mono {k l : ℕ} (hkl : k ≤ l) {X : Type} [TopologicalSpace X]
    (hk : CoveringDimLe k X) : CoveringDimLe l X := by
  intro r U hUo hUcov
  obtain ⟨m, V, hVref, hVcov, hVord⟩ := hk r U hUo hUcov
  exact ⟨m, V, hVref, hVcov, fun x ↦ (hVord x).trans (Nat.add_le_add_right hkl 1)⟩

lemma quasiCoveringDimLe_mono {k l : ℕ} (hkl : k ≤ l) {X : Type} [TopologicalSpace X]
    (hk : QuasiCoveringDimLe k X) : QuasiCoveringDimLe l X := by
  intro r U hUo hUdense
  obtain ⟨m, V, hVref, hVcov, hVord⟩ := hk r U hUo hUdense
  exact ⟨m, V, hVref, hVcov, fun x ↦ (hVord x).trans (Nat.add_le_add_right hkl 1)⟩

lemma relDimLe_mono {k l : ℕ} (hkl : k ≤ l) {X : Type} [TopologicalSpace X] {Q : Set X}
    (hk : RelDimLe k Q) : RelDimLe l Q := by
  intro r U hUo hUcov
  obtain ⟨m, V, hVref, hVcov, hVord⟩ := hk r U hUo hUcov
  exact ⟨m, V, hVref, hVcov, fun x hx ↦ (hVord x hx).trans (Nat.add_le_add_right hkl 1)⟩

lemma relDimStarLe_mono {k l : ℕ} (hkl : k ≤ l) {X : Type} [TopologicalSpace X] {Q : Set X}
    (hk : RelDimStarLe k Q) : RelDimStarLe l Q := by
  intro r U hUo hUcov
  obtain ⟨m, V, hVref, hVcov, hVord⟩ := hk r U hUo hUcov
  exact ⟨m, V, hVref, hVcov, fun x ↦ (hVord x).trans (Nat.add_le_add_right hkl 1)⟩

lemma relRDimLe_mono {k l : ℕ} (hkl : k ≤ l) {X : Type} [TopologicalSpace X] {Q : Set X}
    (hk : RelRDimLe k Q) : RelRDimLe l Q := by
  intro r U hUo hUcov
  obtain ⟨m, V, hVref, hVcov, hVord⟩ := hk r U hUo hUcov
  exact ⟨m, V, hVref, hVcov, fun x ↦ (hVord x).trans (Nat.add_le_add_right hkl 1)⟩

/-- Restricting a homeomorphism to a subset and its image yields a homeomorphism. -/
def homeomorphRestrict {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) {S : Set X} {T : Set Y} (hST : ∀ x, x ∈ S ↔ e x ∈ T) :
    ↥S ≃ₜ ↥T where
  toFun x := ⟨e x.val, (hST x.val).mp x.property⟩
  invFun y := ⟨e.symm y.val, (hST (e.symm y.val)).mpr (by simp)⟩
  left_inv x := Subtype.ext (e.symm_apply_apply x.val)
  right_inv y := Subtype.ext (e.apply_symm_apply y.val)
  continuous_toFun := (e.continuous.comp continuous_subtypeVal).subtype_mk _
  continuous_invFun := (e.symm.continuous.comp continuous_subtypeVal).subtype_mk _

lemma frontier_preimage_homeomorph {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) (V : Set Y) :
    frontier (e ⁻¹' V) = e ⁻¹' (frontier V) := by
  rw [frontier, frontier, ← e.preimage_closure, ← e.preimage_interior, preimage_sdiff]

lemma smallInductiveDimLe_of_homeomorph :
    ∀ {k : ℕ} {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y],
      (X ≃ₜ Y) → SmallInductiveDimLe k Y → SmallInductiveDimLe k X := by
  intro k
  induction k with
  | zero =>
    intro X Y _ _ e hY x U hUo hxU
    obtain ⟨V, hVo, hxV, hVU, hfr⟩ :=
      hY (e x) (e.symm ⁻¹' U) (hUo.preimage e.symm.continuous) (by simpa using hxU)
    refine ⟨e ⁻¹' V, hVo.preimage e.continuous, hxV, ?_, ?_⟩
    · intro z hz
      have := hVU hz
      simpa using this
    · rw [frontier_preimage_homeomorph, hfr, preimage_empty]
  | succ k ih =>
    intro X Y _ _ e hY x U hUo hxU
    obtain ⟨V, hVo, hxV, hVU, hfr⟩ :=
      hY (e x) (e.symm ⁻¹' U) (hUo.preimage e.symm.continuous) (by simpa using hxU)
    refine ⟨e ⁻¹' V, hVo.preimage e.continuous, hxV, ?_, ?_⟩
    · intro z hz
      have := hVU hz
      simpa using this
    · refine ih (homeomorphRestrict e (fun z ↦ ?_)) hfr
      rw [frontier_preimage_homeomorph, mem_preimage]

lemma largeInductiveDimLe_of_homeomorph :
    ∀ {k : ℕ} {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y],
      (X ≃ₜ Y) → LargeInductiveDimLe k Y → LargeInductiveDimLe k X := by
  intro k
  induction k with
  | zero =>
    intro X Y _ _ e hY F U hFc hUo hFU
    obtain ⟨V, hVo, hFV, hVU, hfr⟩ := hY (e.symm ⁻¹' F) (e.symm ⁻¹' U)
      (hFc.preimage e.symm.continuous) (hUo.preimage e.symm.continuous)
      (preimage_mono hFU)
    refine ⟨e ⁻¹' V, hVo.preimage e.continuous, ?_, ?_, ?_⟩
    · intro z hz
      exact hFV (by simpa using hz)
    · intro z hz
      have := hVU hz
      simpa using this
    · rw [frontier_preimage_homeomorph, hfr, preimage_empty]
  | succ k ih =>
    intro X Y _ _ e hY F U hFc hUo hFU
    obtain ⟨V, hVo, hFV, hVU, hfr⟩ := hY (e.symm ⁻¹' F) (e.symm ⁻¹' U)
      (hFc.preimage e.symm.continuous) (hUo.preimage e.symm.continuous)
      (preimage_mono hFU)
    refine ⟨e ⁻¹' V, hVo.preimage e.continuous, ?_, ?_, ?_⟩
    · intro z hz
      exact hFV (by simpa using hz)
    · intro z hz
      have := hVU hz
      simpa using this
    · refine ih (homeomorphRestrict e (fun z ↦ ?_)) hfr
      rw [frontier_preimage_homeomorph, mem_preimage]

/-- Large inductive dimension is monotone on closed subspaces. -/
lemma largeInductiveDimLe_of_isClosed :
    ∀ {k : ℕ} {X : Type} [TopologicalSpace X] {K : Set X},
      IsClosed K → LargeInductiveDimLe k X → LargeInductiveDimLe k ↥K := by
  intro k
  induction k with
  | zero =>
    intro X _ K hKc hX F U hFc hUo hFU
    have hF'c : IsClosed (Subtype.val '' F : Set X) :=
      hKc.isClosedEmbedding_subtypeVal.isClosedMap F hFc
    obtain ⟨U', hU'o, hU'pre⟩ := isOpen_induced_iff.mp hUo
    have hsub : Subtype.val '' F ⊆ U' := by
      rintro _ ⟨a, haF, rfl⟩
      have : a ∈ Subtype.val ⁻¹' U' := hU'pre.symm ▸ hFU haF
      exact this
    obtain ⟨V', hV'o, hFV', hV'U', hfr'⟩ := hX _ _ hF'c hU'o hsub
    refine ⟨Subtype.val ⁻¹' V', hV'o.preimage continuous_subtypeVal, ?_, ?_, ?_⟩
    · intro a haF
      exact hFV' ⟨a, haF, rfl⟩
    · intro a haV
      have : a ∈ Subtype.val ⁻¹' U' := hV'U' haV
      rwa [hU'pre] at this
    · ext a
      simp only [mem_empty_iff_false, iff_false]
      intro hafr
      have hcl : a.val ∈ closure V' := by
        have := continuous_subtypeVal.closure_preimage_subset V' hafr.1
        exact this
      have hVo : IsOpen (Subtype.val ⁻¹' V' : Set ↥K) := hV'o.preimage continuous_subtypeVal
      have hnot : a.val ∉ V' := fun h ↦ hafr.2 (hVo.interior_eq.symm ▸ h)
      have hmem : a.val ∈ frontier V' := ⟨hcl, hV'o.interior_eq.symm ▸ hnot⟩
      rw [hfr'] at hmem
      exact hmem
  | succ k ih =>
    intro X _ K hKc hX F U hFc hUo hFU
    have hF'c : IsClosed (Subtype.val '' F : Set X) :=
      hKc.isClosedEmbedding_subtypeVal.isClosedMap F hFc
    obtain ⟨U', hU'o, hU'pre⟩ := isOpen_induced_iff.mp hUo
    have hsub : Subtype.val '' F ⊆ U' := by
      rintro _ ⟨a, haF, rfl⟩
      have : a ∈ Subtype.val ⁻¹' U' := hU'pre.symm ▸ hFU haF
      exact this
    obtain ⟨V', hV'o, hFV', hV'U', hfr'⟩ := hX _ _ hF'c hU'o hsub
    let V : Set ↥K := Subtype.val ⁻¹' V'
    have hVo : IsOpen V := hV'o.preimage continuous_subtypeVal
    refine ⟨V, hVo, fun a haF ↦ hFV' ⟨a, haF, rfl⟩, fun a haV ↦ ?_, ?_⟩
    · have : a ∈ Subtype.val ⁻¹' U' := hV'U' haV
      rwa [hU'pre] at this
    · have hfr_sub : ∀ a : ↥(frontier V), a.val.val ∈ frontier V' := fun a ↦ by
        refine ⟨continuous_subtypeVal.closure_preimage_subset V' a.property.1, ?_⟩
        rw [hV'o.interior_eq]
        intro hmem
        exact a.property.2 (hVo.interior_eq.symm ▸ hmem)
      let M : Set ↥(frontier V') :=
        {y : ↥(frontier V') | ∃ a : ↥(frontier V), a.val.val = y.val}
      have hMc : IsClosed M := by
        have hfrV_closed : IsClosed (Subtype.val '' (frontier V) : Set X) :=
          hKc.isClosedEmbedding_subtypeVal.isClosedMap (frontier V) isClosed_frontier
        have hEq : M = Subtype.val ⁻¹' (Subtype.val '' (frontier V) : Set X) := by
          ext y
          simp only [M, mem_ofPred_eq, mem_preimage, mem_image]
          constructor
          · rintro ⟨a, ha⟩
            exact ⟨a.val, a.property, ha⟩
          · rintro ⟨b, hb, hby⟩
            exact ⟨⟨b, hb⟩, hby⟩
        rw [hEq]
        exact hfrV_closed.preimage continuous_subtypeVal
      have hMdim : LargeInductiveDimLe k ↥M := ih hMc hfr'
      let e : ↥(frontier V) ≃ₜ ↥M :=
        { toFun := fun a ↦ ⟨⟨a.val.val, hfr_sub a⟩, ⟨a, rfl⟩⟩
          invFun := fun y ↦ Classical.choose y.property
          left_inv := fun a ↦ by
            have hspec := Classical.choose_spec (show ∃ b : ↥(frontier V), b.val.val = a.val.val
              from ⟨a, rfl⟩)
            exact Subtype.ext (Subtype.ext hspec)
          right_inv := fun y ↦ by
            exact Subtype.ext (Subtype.ext (Classical.choose_spec y.property))
          continuous_toFun :=
            ((continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _).subtype_mk _
          continuous_invFun := by
            have hcomp : (fun y : ↥M ↦ (Classical.choose y.property).val.val) =
                (fun y : ↥M ↦ y.val.val) := by
              funext y
              exact Classical.choose_spec y.property
            have hc1 : Continuous (fun y : ↥M ↦ (Classical.choose y.property).val.val) := by
              rw [hcomp]
              exact continuous_subtypeVal.comp continuous_subtypeVal
            have hc2 : Continuous (fun y : ↥M ↦ (Classical.choose y.property).val) :=
              continuous_induced_rng.mpr hc1
            exact continuous_induced_rng.mpr hc2 }
      exact largeInductiveDimLe_of_homeomorph e hMdim

/-! ### 3. Disjoint union (`Sum`) rules -/

lemma isAlexandroffSpace_sum {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsAlexandroffSpace X) (hY : IsAlexandroffSpace Y) :
    IsAlexandroffSpace (X ⊕ Y) := by
  intro 𝒰 h𝒰
  rw [isOpen_sum_iff]
  constructor
  · have hEq : Sum.inl ⁻¹' ⋂₀ 𝒰 = ⋂₀ ((fun U ↦ Sum.inl ⁻¹' U) '' 𝒰) := by
      ext x
      simp
    rw [hEq]
    refine hX _ ?_
    rintro _ ⟨U, hU𝒰, rfl⟩
    exact (isOpen_sum_iff.mp (h𝒰 U hU𝒰)).1
  · have hEq : Sum.inr ⁻¹' ⋂₀ 𝒰 = ⋂₀ ((fun U ↦ Sum.inr ⁻¹' U) '' 𝒰) := by
      ext y
      simp
    rw [hEq]
    refine hY _ ?_
    rintro _ ⟨U, hU𝒰, rfl⟩
    exact (isOpen_sum_iff.mp (h𝒰 U hU𝒰)).2

lemma frontier_image_inl {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] (V : Set X) :
    frontier (Sum.inl '' V : Set (X ⊕ Y)) = Sum.inl '' (frontier V) := by
  have hcl : closure (Sum.inl '' V : Set (X ⊕ Y)) = Sum.inl '' closure V := by
    apply subset_antisymm
    · refine closure_minimal (image_mono subset_closure) ?_
      rw [← isOpen_compl_iff, isOpen_sum_iff]
      refine ⟨?_, ?_⟩
      · have : Sum.inl ⁻¹' (Sum.inl '' closure V : Set (X ⊕ Y))ᶜ = (closure V)ᶜ := by
          ext x
          simp
        rw [this]
        exact isClosed_closure.isOpen_compl
      · have : Sum.inr ⁻¹' (Sum.inl '' closure V : Set (X ⊕ Y))ᶜ = univ := by
          ext y
          simp
        rw [this]
        exact isOpen_univ
    · exact image_closure_subset_closure_image continuous_inl
  have hint : interior (Sum.inl '' V : Set (X ⊕ Y)) = Sum.inl '' interior V := by
    apply subset_antisymm
    · intro z hz
      have hV : z ∈ Sum.inl '' V := interior_subset hz
      obtain ⟨x, _, rfl⟩ := hV
      refine ⟨x, ?_, rfl⟩
      have hopen : IsOpen (Sum.inl ⁻¹' interior (Sum.inl '' V : Set (X ⊕ Y))) :=
        isOpen_interior.preimage continuous_inl
      have hsub : Sum.inl ⁻¹' interior (Sum.inl '' V : Set (X ⊕ Y)) ⊆ V := by
        intro w hw
        have hw' : Sum.inl w ∈ Sum.inl '' V := interior_subset hw
        simpa using hw'
      exact interior_maximal hsub hopen hz
    · exact interior_maximal (image_mono interior_subset) (isOpenMap_inl _ isOpen_interior)
  rw [frontier, frontier, hcl, hint, image_sdiff Sum.inl_injective]

lemma frontier_image_inr {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] (V : Set Y) :
    frontier (Sum.inr '' V : Set (X ⊕ Y)) = Sum.inr '' (frontier V) := by
  have hcl : closure (Sum.inr '' V : Set (X ⊕ Y)) = Sum.inr '' closure V := by
    apply subset_antisymm
    · refine closure_minimal (image_mono subset_closure) ?_
      rw [← isOpen_compl_iff, isOpen_sum_iff]
      refine ⟨?_, ?_⟩
      · have : Sum.inl ⁻¹' (Sum.inr '' closure V : Set (X ⊕ Y))ᶜ = univ := by
          ext x
          simp
        rw [this]
        exact isOpen_univ
      · have : Sum.inr ⁻¹' (Sum.inr '' closure V : Set (X ⊕ Y))ᶜ = (closure V)ᶜ := by
          ext y
          simp
        rw [this]
        exact isClosed_closure.isOpen_compl
    · exact image_closure_subset_closure_image continuous_inr
  have hint : interior (Sum.inr '' V : Set (X ⊕ Y)) = Sum.inr '' interior V := by
    apply subset_antisymm
    · intro z hz
      have hV : z ∈ Sum.inr '' V := interior_subset hz
      obtain ⟨y, _, rfl⟩ := hV
      refine ⟨y, ?_, rfl⟩
      have hopen : IsOpen (Sum.inr ⁻¹' interior (Sum.inr '' V : Set (X ⊕ Y))) :=
        isOpen_interior.preimage continuous_inr
      have hsub : Sum.inr ⁻¹' interior (Sum.inr '' V : Set (X ⊕ Y)) ⊆ V := by
        intro w hw
        have hw' : Sum.inr w ∈ Sum.inr '' V := interior_subset hw
        simpa using hw'
      exact interior_maximal hsub hopen hz
    · exact interior_maximal (image_mono interior_subset) (isOpenMap_inr _ isOpen_interior)
  rw [frontier, frontier, hcl, hint, image_sdiff Sum.inr_injective]

lemma frontier_union_inl_inr {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (V₁ : Set X) (V₂ : Set Y) :
    frontier ((Sum.inl '' V₁) ∪ (Sum.inr '' V₂)) =
      (Sum.inl '' frontier V₁) ∪ (Sum.inr '' frontier V₂) := by
  have hcl : closure ((Sum.inl '' V₁) ∪ (Sum.inr '' V₂)) =
      (Sum.inl '' closure V₁) ∪ (Sum.inr '' closure V₂) := by
    rw [closure_union]
    have hc1 : closure (Sum.inl '' V₁ : Set (X ⊕ Y)) = Sum.inl '' closure V₁ := by
      apply subset_antisymm
      · refine closure_minimal (image_mono subset_closure) ?_
        rw [← isOpen_compl_iff, isOpen_sum_iff]
        refine ⟨?_, ?_⟩
        · have : Sum.inl ⁻¹' (Sum.inl '' closure V₁ : Set (X ⊕ Y))ᶜ = (closure V₁)ᶜ := by
            ext x; simp
          rw [this]; exact isClosed_closure.isOpen_compl
        · have : Sum.inr ⁻¹' (Sum.inl '' closure V₁ : Set (X ⊕ Y))ᶜ = univ := by ext y; simp
          rw [this]; exact isOpen_univ
      · exact image_closure_subset_closure_image continuous_inl
    have hc2 : closure (Sum.inr '' V₂ : Set (X ⊕ Y)) = Sum.inr '' closure V₂ := by
      apply subset_antisymm
      · refine closure_minimal (image_mono subset_closure) ?_
        rw [← isOpen_compl_iff, isOpen_sum_iff]
        refine ⟨?_, ?_⟩
        · have : Sum.inl ⁻¹' (Sum.inr '' closure V₂ : Set (X ⊕ Y))ᶜ = univ := by ext x; simp
          rw [this]; exact isOpen_univ
        · have : Sum.inr ⁻¹' (Sum.inr '' closure V₂ : Set (X ⊕ Y))ᶜ = (closure V₂)ᶜ := by
            ext y; simp
          rw [this]; exact isClosed_closure.isOpen_compl
      · exact image_closure_subset_closure_image continuous_inr
    rw [hc1, hc2]
  have hint : interior ((Sum.inl '' V₁) ∪ (Sum.inr '' V₂)) =
      (Sum.inl '' interior V₁) ∪ (Sum.inr '' interior V₂) := by
    apply subset_antisymm
    · intro z hz
      cases z with
      | inl x =>
        left
        refine ⟨x, ?_, rfl⟩
        have hopen : IsOpen (Sum.inl ⁻¹' interior ((Sum.inl '' V₁) ∪ (Sum.inr '' V₂))) :=
          isOpen_interior.preimage continuous_inl
        have hsub : Sum.inl ⁻¹' interior ((Sum.inl '' V₁) ∪ (Sum.inr '' V₂)) ⊆ V₁ := by
          intro w hw
          have hw' : Sum.inl w ∈ (Sum.inl '' V₁) ∪ (Sum.inr '' V₂) := interior_subset hw
          simpa using hw'
        exact interior_maximal hsub hopen hz
      | inr y =>
        right
        refine ⟨y, ?_, rfl⟩
        have hopen : IsOpen (Sum.inr ⁻¹' interior ((Sum.inl '' V₁) ∪ (Sum.inr '' V₂))) :=
          isOpen_interior.preimage continuous_inr
        have hsub : Sum.inr ⁻¹' interior ((Sum.inl '' V₁) ∪ (Sum.inr '' V₂)) ⊆ V₂ := by
          intro w hw
          have hw' : Sum.inr w ∈ (Sum.inl '' V₁) ∪ (Sum.inr '' V₂) := interior_subset hw
          simpa using hw'
        exact interior_maximal hsub hopen hz
    · refine interior_maximal (union_subset_union (image_mono interior_subset)
        (image_mono interior_subset)) ?_
      exact (isOpenMap_inl _ isOpen_interior).union (isOpenMap_inr _ isOpen_interior)
  rw [frontier, hcl, hint]
  ext z
  cases z with
  | inl x =>
    simp only [mem_sdiff, mem_union, mem_image, Sum.inl.injEq, exists_eq_right, reduceCtorEq,
      and_false, exists_false, or_false]
    rfl
  | inr y =>
    simp only [mem_sdiff, mem_union, mem_image, reduceCtorEq, and_false, exists_false,
      Sum.inr.injEq, exists_eq_right, false_or]
    rfl

/-- Homeomorphism between a subset `S : Set X` and `Sum.inl '' S ⊆ X ⊕ Y`. -/
def homeomorphInlImage {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] (S : Set X) :
    ↥S ≃ₜ ↥(Sum.inl '' S : Set (X ⊕ Y)) where
  toFun a := ⟨Sum.inl a.val, ⟨a.val, a.property, rfl⟩⟩
  invFun z := ⟨Classical.choose z.property, (Classical.choose_spec z.property).1⟩
  left_inv a := by
    have h := (Classical.choose_spec (show ∃ x ∈ S, Sum.inl x = (Sum.inl a.val : X ⊕ Y)
      from ⟨a.val, a.property, rfl⟩)).2
    exact Subtype.ext (Sum.inl_injective h)
  right_inv z := Subtype.ext (Classical.choose_spec z.property).2
  continuous_toFun := (continuous_inl.comp continuous_subtypeVal).subtype_mk _
  continuous_invFun := by
    rw [continuous_induced_rng, continuous_def]
    intro U hUo
    change IsOpen ((fun z : ↥(Sum.inl '' S : Set (X ⊕ Y)) ↦ Classical.choose z.property) ⁻¹' U)
    have hEq : (fun z : ↥(Sum.inl '' S : Set (X ⊕ Y)) ↦ Classical.choose z.property) ⁻¹' U =
        Subtype.val ⁻¹' (Sum.inl '' U) := by
      ext z
      simp only [mem_preimage, mem_image]
      constructor
      · intro h
        exact ⟨Classical.choose z.property, h, (Classical.choose_spec z.property).2⟩
      · rintro ⟨x, hxU, hxz⟩
        have heq : Classical.choose z.property = x :=
          Sum.inl_injective ((Classical.choose_spec z.property).2.trans hxz.symm)
        rwa [heq]
    rw [hEq]
    exact (isOpenMap_inl U hUo).preimage continuous_subtypeVal

/-- Homeomorphism between a subset `T : Set Y` and `Sum.inr '' T ⊆ X ⊕ Y`. -/
def homeomorphInrImage {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] (T : Set Y) :
    ↥T ≃ₜ ↥(Sum.inr '' T : Set (X ⊕ Y)) where
  toFun b := ⟨Sum.inr b.val, ⟨b.val, b.property, rfl⟩⟩
  invFun z := ⟨Classical.choose z.property, (Classical.choose_spec z.property).1⟩
  left_inv b := by
    have h := (Classical.choose_spec (show ∃ y ∈ T, Sum.inr y = (Sum.inr b.val : X ⊕ Y)
      from ⟨b.val, b.property, rfl⟩)).2
    exact Subtype.ext (Sum.inr_injective h)
  right_inv z := Subtype.ext (Classical.choose_spec z.property).2
  continuous_toFun := (continuous_inr.comp continuous_subtypeVal).subtype_mk _
  continuous_invFun := by
    rw [continuous_induced_rng, continuous_def]
    intro U hUo
    change IsOpen ((fun z : ↥(Sum.inr '' T : Set (X ⊕ Y)) ↦ Classical.choose z.property) ⁻¹' U)
    have hEq : (fun z : ↥(Sum.inr '' T : Set (X ⊕ Y)) ↦ Classical.choose z.property) ⁻¹' U =
        Subtype.val ⁻¹' (Sum.inr '' U) := by
      ext z
      simp only [mem_preimage, mem_image]
      constructor
      · intro h
        exact ⟨Classical.choose z.property, h, (Classical.choose_spec z.property).2⟩
      · rintro ⟨y, hyU, hyz⟩
        have heq : Classical.choose z.property = y :=
          Sum.inr_injective ((Classical.choose_spec z.property).2.trans hyz.symm)
        rwa [heq]
    rw [hEq]
    exact (isOpenMap_inr U hUo).preimage continuous_subtypeVal

/-- Homeomorphism `(↥S ⊕ ↥T) ≃ₜ ↥((Sum.inl '' S) ∪ (Sum.inr '' T))`. -/
def homeomorphSumUnion {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (S : Set X) (T : Set Y) :
    (↥S ⊕ ↥T) ≃ₜ ↥((Sum.inl '' S) ∪ (Sum.inr '' T)) where
  toFun
    | Sum.inl a => ⟨Sum.inl a.val, Or.inl ⟨a.val, a.property, rfl⟩⟩
    | Sum.inr b => ⟨Sum.inr b.val, Or.inr ⟨b.val, b.property, rfl⟩⟩
  invFun z :=
    match h : z.val with
    | Sum.inl x => Sum.inl ⟨x, by
        have hz := z.property
        rw [h] at hz
        simpa using hz⟩
    | Sum.inr y => Sum.inr ⟨y, by
        have hz := z.property
        rw [h] at hz
        simpa using hz⟩
  left_inv x := by cases x <;> rfl
  right_inv z := by
    rcases z with ⟨z, hz⟩
    cases z <;> rfl
  continuous_toFun := by
    rw [continuous_sum_dom]
    refine ⟨?_, ?_⟩
    · exact (continuous_inl.comp continuous_subtypeVal).subtype_mk _
    · exact (continuous_inr.comp continuous_subtypeVal).subtype_mk _
  continuous_invFun := by
    rw [continuous_def]
    intro W hWo
    rw [isOpen_sum_iff] at hWo
    obtain ⟨U₁, hU₁o, hU₁pre⟩ := isOpen_induced_iff.mp hWo.1
    obtain ⟨U₂, hU₂o, hU₂pre⟩ := isOpen_induced_iff.mp hWo.2
    have hEq :
        (fun z : ↥((Sum.inl '' S) ∪ (Sum.inr '' T)) ↦
          match h : z.val with
          | Sum.inl x =>
              Sum.inl ⟨x, by have hz := z.property; rw [h] at hz; simpa using hz⟩
          | Sum.inr y =>
              Sum.inr ⟨y, by have hz := z.property; rw [h] at hz; simpa using hz⟩) ⁻¹' W =
        Subtype.val ⁻¹' ((Sum.inl '' U₁) ∪ (Sum.inr '' U₂)) := by
      ext ⟨z, hz⟩
      cases z with
      | inl x =>
        have hxS : x ∈ S := by simpa using hz
        simp only [mem_preimage, mem_union, mem_image, Sum.inl.injEq, exists_eq_right,
          reduceCtorEq, and_false, exists_false, or_false]
        have : (⟨x, hxS⟩ : ↥S) ∈ Sum.inl ⁻¹' W ↔ (⟨x, hxS⟩ : ↥S) ∈ Subtype.val ⁻¹' U₁ := by
          rw [hU₁pre]
        exact this
      | inr y =>
        have hyT : y ∈ T := by simpa using hz
        simp only [mem_preimage, mem_union, mem_image, reduceCtorEq, and_false, exists_false,
          Sum.inr.injEq, exists_eq_right, false_or]
        have : (⟨y, hyT⟩ : ↥T) ∈ Sum.inr ⁻¹' W ↔ (⟨y, hyT⟩ : ↥T) ∈ Subtype.val ⁻¹' U₂ := by
          rw [hU₂pre]
        exact this
    rw [hEq]
    exact ((isOpenMap_inl _ hU₁o).union (isOpenMap_inr _ hU₂o)).preimage continuous_subtypeVal

lemma smallInductiveDimLe_sum {k : ℕ} {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : SmallInductiveDimLe k X) (hY : SmallInductiveDimLe k Y) :
    SmallInductiveDimLe k (X ⊕ Y) := by
  cases k with
  | zero =>
    intro z U hUo hzU
    cases z with
    | inl x =>
      obtain ⟨V, hVo, hxV, hVU, hfr⟩ := hX x (Sum.inl ⁻¹' U) (hUo.preimage continuous_inl) hzU
      refine ⟨Sum.inl '' V, isOpenMap_inl V hVo, ⟨x, hxV, rfl⟩, ?_, ?_⟩
      · rintro _ ⟨w, hwV, rfl⟩; exact hVU hwV
      · rw [frontier_image_inl, hfr, image_empty]
    | inr y =>
      obtain ⟨V, hVo, hyV, hVU, hfr⟩ := hY y (Sum.inr ⁻¹' U) (hUo.preimage continuous_inr) hzU
      refine ⟨Sum.inr '' V, isOpenMap_inr V hVo, ⟨y, hyV, rfl⟩, ?_, ?_⟩
      · rintro _ ⟨w, hwV, rfl⟩; exact hVU hwV
      · rw [frontier_image_inr, hfr, image_empty]
  | succ k =>
    intro z U hUo hzU
    cases z with
    | inl x =>
      obtain ⟨V, hVo, hxV, hVU, hfr⟩ := hX x (Sum.inl ⁻¹' U) (hUo.preimage continuous_inl) hzU
      refine ⟨Sum.inl '' V, isOpenMap_inl V hVo, ⟨x, hxV, rfl⟩, ?_, ?_⟩
      · rintro _ ⟨w, hwV, rfl⟩; exact hVU hwV
      · rw [frontier_image_inl]
        exact smallInductiveDimLe_of_homeomorph (homeomorphInlImage (frontier V)).symm hfr
    | inr y =>
      obtain ⟨V, hVo, hyV, hVU, hfr⟩ := hY y (Sum.inr ⁻¹' U) (hUo.preimage continuous_inr) hzU
      refine ⟨Sum.inr '' V, isOpenMap_inr V hVo, ⟨y, hyV, rfl⟩, ?_, ?_⟩
      · rintro _ ⟨w, hwV, rfl⟩; exact hVU hwV
      · rw [frontier_image_inr]
        exact smallInductiveDimLe_of_homeomorph (homeomorphInrImage (frontier V)).symm hfr

lemma smallInductiveDimLe_of_sum_left {k : ℕ} {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (h : SmallInductiveDimLe k (X ⊕ Y)) : SmallInductiveDimLe k X := by
  cases k with
  | zero =>
    intro x U hUo hxU
    obtain ⟨V, hVo, hxV, hVU, hfr⟩ := h (Sum.inl x) (Sum.inl '' U) (isOpenMap_inl U hUo)
      ⟨x, hxU, rfl⟩
    refine ⟨Sum.inl ⁻¹' V, hVo.preimage continuous_inl, hxV, ?_, ?_⟩
    · intro w hw
      have := hVU hw
      simpa using this
    · ext w
      simp only [mem_empty_iff_false, iff_false]
      intro hwfr
      have hcl : Sum.inl w ∈ closure V := continuous_inl.closure_preimage_subset V hwfr.1
      have hnot : Sum.inl w ∉ V := fun hwV ↦
        hwfr.2 ((hVo.preimage continuous_inl).interior_eq.symm ▸ hwV)
      have : Sum.inl w ∈ frontier V := ⟨hcl, hVo.interior_eq.symm ▸ hnot⟩
      rw [hfr] at this
      exact this
  | succ k =>
    intro x U hUo hxU
    obtain ⟨V, hVo, hxV, hVU, hfr⟩ := h (Sum.inl x) (Sum.inl '' U) (isOpenMap_inl U hUo)
      ⟨x, hxU, rfl⟩
    have hVsub : V ⊆ range (Sum.inl : X → X ⊕ Y) := fun z hz ↦ by
      obtain ⟨w, _, rfl⟩ := hVU hz
      exact ⟨w, rfl⟩
    have hVEq : V = Sum.inl '' (Sum.inl ⁻¹' V) := by
      ext z
      cases z with
      | inl w => simp
      | inr y =>
        simp only [mem_image, reduceCtorEq, and_false, exists_false, iff_false]
        intro hz
        obtain ⟨w, hw⟩ := hVsub hz
        cases hw
    refine ⟨Sum.inl ⁻¹' V, hVo.preimage continuous_inl, hxV, ?_, ?_⟩
    · intro w hw
      have := hVU hw
      simpa using this
    · have hfrEq : frontier V = Sum.inl '' frontier (Sum.inl ⁻¹' V) := by
        conv_lhs => rw [hVEq]
        exact frontier_image_inl _
      have he : ↥(frontier (Sum.inl ⁻¹' V)) ≃ₜ ↥(frontier V) :=
        (homeomorphInlImage (frontier (Sum.inl ⁻¹' V))).trans
          (Homeomorph.setCongr hfrEq.symm)
      exact smallInductiveDimLe_of_homeomorph he hfr

lemma smallInductiveDimLe_of_sum_right {k : ℕ} {X Y : Type} [TopologicalSpace X]
    [TopologicalSpace Y] (h : SmallInductiveDimLe k (X ⊕ Y)) : SmallInductiveDimLe k Y :=
  smallInductiveDimLe_of_sum_left (smallInductiveDimLe_of_homeomorph (Homeomorph.sumComm Y X) h)

lemma largeInductiveDimLe_sum :
    ∀ {k : ℕ} {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y],
      LargeInductiveDimLe k X → LargeInductiveDimLe k Y → LargeInductiveDimLe k (X ⊕ Y) := by
  intro k
  induction k with
  | zero =>
    intro X Y _ _ hX hY F U hFc hUo hFU
    obtain ⟨V₁, hV₁o, hFV₁, hV₁U, hfr₁⟩ :=
      hX (Sum.inl ⁻¹' F) (Sum.inl ⁻¹' U) (hFc.preimage continuous_inl)
        (hUo.preimage continuous_inl) (preimage_mono hFU)
    obtain ⟨V₂, hV₂o, hFV₂, hV₂U, hfr₂⟩ :=
      hY (Sum.inr ⁻¹' F) (Sum.inr ⁻¹' U) (hFc.preimage continuous_inr)
        (hUo.preimage continuous_inr) (preimage_mono hFU)
    refine ⟨(Sum.inl '' V₁) ∪ (Sum.inr '' V₂),
      (isOpenMap_inl _ hV₁o).union (isOpenMap_inr _ hV₂o), ?_, ?_, ?_⟩
    · intro z hz
      cases z with
      | inl x => exact Or.inl ⟨x, hFV₁ hz, rfl⟩
      | inr y => exact Or.inr ⟨y, hFV₂ hz, rfl⟩
    · rintro z (⟨x, hx, rfl⟩ | ⟨y, hy, rfl⟩)
      · exact hV₁U hx
      · exact hV₂U hy
    · rw [frontier_union_inl_inr, hfr₁, hfr₂, image_empty, image_empty, union_empty]
  | succ k ih =>
    intro X Y _ _ hX hY F U hFc hUo hFU
    obtain ⟨V₁, hV₁o, hFV₁, hV₁U, hfr₁⟩ :=
      hX (Sum.inl ⁻¹' F) (Sum.inl ⁻¹' U) (hFc.preimage continuous_inl)
        (hUo.preimage continuous_inl) (preimage_mono hFU)
    obtain ⟨V₂, hV₂o, hFV₂, hV₂U, hfr₂⟩ :=
      hY (Sum.inr ⁻¹' F) (Sum.inr ⁻¹' U) (hFc.preimage continuous_inr)
        (hUo.preimage continuous_inr) (preimage_mono hFU)
    refine ⟨(Sum.inl '' V₁) ∪ (Sum.inr '' V₂),
      (isOpenMap_inl _ hV₁o).union (isOpenMap_inr _ hV₂o), ?_, ?_, ?_⟩
    · intro z hz
      cases z with
      | inl x => exact Or.inl ⟨x, hFV₁ hz, rfl⟩
      | inr y => exact Or.inr ⟨y, hFV₂ hz, rfl⟩
    · rintro z (⟨x, hx, rfl⟩ | ⟨y, hy, rfl⟩)
      · exact hV₁U hx
      · exact hV₂U hy
    · rw [frontier_union_inl_inr]
      exact largeInductiveDimLe_of_homeomorph (homeomorphSumUnion _ _).symm (ih hfr₁ hfr₂)

lemma largeInductiveDimLe_of_sum_left {k : ℕ} {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (h : LargeInductiveDimLe k (X ⊕ Y)) : LargeInductiveDimLe k X := by
  have hcl : IsClosed (range (Sum.inl : X → X ⊕ Y)) := by
    rw [← isOpen_compl_iff, isOpen_sum_iff]
    refine ⟨?_, ?_⟩
    · have : Sum.inl ⁻¹' (range (Sum.inl : X → X ⊕ Y))ᶜ = ∅ := by ext x; simp
      rw [this]; exact isOpen_empty
    · have : Sum.inr ⁻¹' (range (Sum.inl : X → X ⊕ Y))ᶜ = univ := by ext y; simp
      rw [this]; exact isOpen_univ
  have hsub := largeInductiveDimLe_of_isClosed hcl h
  have he : X ≃ₜ ↥(range (Sum.inl : X → X ⊕ Y)) :=
    { toFun := fun x ↦ ⟨Sum.inl x, ⟨x, rfl⟩⟩
      invFun := fun z ↦ Classical.choose z.property
      left_inv := fun x ↦ Sum.inl_injective (Classical.choose_spec (show ∃ w : X, Sum.inl w =
        (Sum.inl x : X ⊕ Y) from ⟨x, rfl⟩))
      right_inv := fun z ↦ Subtype.ext (Classical.choose_spec z.property)
      continuous_toFun := continuous_inl.subtype_mk _
      continuous_invFun := by
        rw [continuous_def]
        intro U hUo
        have hEq : (fun z : ↥(range (Sum.inl : X → X ⊕ Y)) ↦ Classical.choose z.property) ⁻¹' U =
            Subtype.val ⁻¹' (Sum.inl '' U) := by
          ext z
          simp only [mem_preimage, mem_image]
          constructor
          · intro h
            exact ⟨Classical.choose z.property, h, Classical.choose_spec z.property⟩
          · rintro ⟨x, hxU, hxz⟩
            have heq : Classical.choose z.property = x :=
              Sum.inl_injective ((Classical.choose_spec z.property).trans hxz.symm)
            rwa [heq]
        rw [hEq]
        exact (isOpenMap_inl U hUo).preimage continuous_subtypeVal }
  exact largeInductiveDimLe_of_homeomorph he hsub

lemma largeInductiveDimLe_of_sum_right {k : ℕ} {X Y : Type} [TopologicalSpace X]
    [TopologicalSpace Y] (h : LargeInductiveDimLe k (X ⊕ Y)) : LargeInductiveDimLe k Y :=
  largeInductiveDimLe_of_sum_left (largeInductiveDimLe_of_homeomorph (Homeomorph.sumComm Y X) h)

lemma coveringDimLe_sum {k : ℕ} {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : CoveringDimLe k X) (hY : CoveringDimLe k Y) : CoveringDimLe k (X ⊕ Y) := by
  intro r U hUo hUcov
  have hXcov : (⋃ i, Sum.inl ⁻¹' U i) = univ := by
    ext x
    have hx : Sum.inl x ∈ ⋃ i, U i := by rw [hUcov]; trivial
    simpa using hx
  have hYcov : (⋃ i, Sum.inr ⁻¹' U i) = univ := by
    ext y
    have hy : Sum.inr y ∈ ⋃ i, U i := by rw [hUcov]; trivial
    simpa using hy
  obtain ⟨m₁, V₁, hV₁ref, hV₁cov, hV₁ord⟩ :=
    hX r (fun i ↦ Sum.inl ⁻¹' U i) (fun i ↦ (hUo i).preimage continuous_inl) hXcov
  obtain ⟨m₂, V₂, hV₂ref, hV₂cov, hV₂ord⟩ :=
    hY r (fun i ↦ Sum.inr ⁻¹' U i) (fun i ↦ (hUo i).preimage continuous_inr) hYcov
  let V : Fin (m₁ + m₂) → Set (X ⊕ Y) :=
    Fin.addCases (fun j ↦ Sum.inl '' V₁ j) (fun j ↦ Sum.inr '' V₂ j)
  refine ⟨m₁ + m₂, V, ?_, ?_, ?_⟩
  · intro j
    refine Fin.addCases ?_ ?_ j
    · intro j₁
      simp only [V, Fin.addCases_left]
      obtain ⟨hV₁o, i, hsub⟩ := hV₁ref j₁
      refine ⟨isOpenMap_inl _ hV₁o, i, ?_⟩
      rintro _ ⟨x, hx, rfl⟩
      exact hsub hx
    · intro j₂
      simp only [V, Fin.addCases_right]
      obtain ⟨hV₂o, i, hsub⟩ := hV₂ref j₂
      refine ⟨isOpenMap_inr _ hV₂o, i, ?_⟩
      rintro _ ⟨y, hy, rfl⟩
      exact hsub hy
  · ext z
    simp only [mem_iUnion, mem_univ, iff_true]
    cases z with
    | inl x =>
      have hx : x ∈ ⋃ j, V₁ j := by rw [hV₁cov]; trivial
      obtain ⟨j₁, hj₁⟩ := mem_iUnion.mp hx
      exact ⟨Fin.castAdd m₂ j₁, by simpa [V] using hj₁⟩
    | inr y =>
      have hy : y ∈ ⋃ j, V₂ j := by rw [hV₂cov]; trivial
      obtain ⟨j₂, hj₂⟩ := mem_iUnion.mp hy
      exact ⟨Fin.natAdd m₁ j₂, by simpa [V] using hj₂⟩
  · intro z
    cases z with
    | inl x =>
      have hEq : {j : Fin (m₁ + m₂) | Sum.inl x ∈ V j} =
          (Fin.castAdd m₂) '' {j₁ : Fin m₁ | x ∈ V₁ j₁} := by
        ext j
        refine Fin.addCases ?_ ?_ j
        · intro j₁
          simp [V]
        · intro j₂
          simp only [V, Fin.addCases_right, mem_ofPred_eq, mem_image, reduceCtorEq, and_false,
            exists_false, false_iff, not_exists, not_and]
          intro j₁ _ hEq
          have h1 := congrArg Fin.val hEq
          simp only [Fin.val_castAdd, Fin.val_natAdd] at h1
          omega
      rw [hEq, Set.ncard_image_of_injective _ (Fin.castAdd_injective m₁ m₂)]
      exact hV₁ord x
    | inr y =>
      have hEq : {j : Fin (m₁ + m₂) | Sum.inr y ∈ V j} =
          (Fin.natAdd m₁) '' {j₂ : Fin m₂ | y ∈ V₂ j₂} := by
        ext j
        refine Fin.addCases ?_ ?_ j
        · intro j₁
          simp only [V, Fin.addCases_left, mem_ofPred_eq, mem_image, reduceCtorEq, and_false,
            exists_false, false_iff, not_exists, not_and]
          intro j₂ _ hEq
          have h1 := congrArg Fin.val hEq
          simp only [Fin.val_castAdd, Fin.val_natAdd] at h1
          omega
        · intro j₂
          simp [V]
      rw [hEq, Set.ncard_image_of_injective _ (Fin.natAdd_injective m₂ m₁)]
      exact hV₂ord y

lemma t0Space_sum {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [T0Space X] [T0Space Y] : T0Space (X ⊕ Y) := by
  refine ⟨fun z₁ z₂ h ↦ ?_⟩
  cases z₁ with
  | inl x₁ =>
    cases z₂ with
    | inl x₂ =>
      congr 1
      apply Inseparable.eq
      rw [inseparable_iff_forall_isOpen] at h ⊢
      intro U hUo
      simpa using h (Sum.inl '' U) (isOpenMap_inl U hUo)
    | inr y₂ =>
      exfalso
      have hopen : IsOpen (range (Sum.inl : X → X ⊕ Y)) := isOpen_range_inl
      have hmem := (inseparable_iff_forall_isOpen.mp h _ hopen).mp ⟨x₁, rfl⟩
      rcases hmem with ⟨x, hx⟩
      cases hx
  | inr y₁ =>
    cases z₂ with
    | inl x₂ =>
      exfalso
      have hopen : IsOpen (range (Sum.inr : Y → X ⊕ Y)) := isOpen_range_inr
      have hmem := (inseparable_iff_forall_isOpen.mp h _ hopen).mp ⟨y₁, rfl⟩
      rcases hmem with ⟨y, hy⟩
      cases hy
    | inr y₂ =>
      congr 1
      apply Inseparable.eq
      rw [inseparable_iff_forall_isOpen] at h ⊢
      intro U hUo
      simpa using h (Sum.inr '' U) (isOpenMap_inr U hUo)

lemma coveringDimLe_of_sum_left {k : ℕ} {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (h : CoveringDimLe k (X ⊕ Y)) : CoveringDimLe k X := by
  intro r U hUo hUcov
  by_cases hr : r = 0
  · subst hr
    have hXemp : IsEmpty X := ⟨fun x ↦ by
      have : x ∈ ⋃ i : Fin 0, U i := by rw [hUcov]; trivial
      simp at this⟩
    refine ⟨0, Fin.elim0, fun j ↦ j.elim0, ?_, fun x ↦ hXemp.elim x⟩
    ext x
    exact hXemp.elim x
  · let U' : Fin (r + 1) → Set (X ⊕ Y) :=
      Fin.snoc (fun i ↦ Sum.inl '' U i) (range Sum.inr)
    have hU'o : ∀ i, IsOpen (U' i) := fun i ↦
      Fin.lastCases (by simpa [U'] using isOpen_range_inr)
        (fun i₀ ↦ by simpa [U'] using isOpenMap_inl _ (hUo i₀)) i
    have hU'cov : (⋃ i, U' i) = univ := by
      ext z
      simp only [mem_iUnion, mem_univ, iff_true]
      cases z with
      | inl x =>
        have hx : x ∈ ⋃ i, U i := by rw [hUcov]; trivial
        obtain ⟨i, hi⟩ := mem_iUnion.mp hx
        exact ⟨i.castSucc, by simp [U', hi]⟩
      | inr y => exact ⟨Fin.last r, by simp [U']⟩
    obtain ⟨m, V, hVref, hVcov, hVord⟩ := h (r + 1) U' hU'o hU'cov
    refine ⟨m, fun j ↦ Sum.inl ⁻¹' V j, ?_, ?_, fun x ↦ hVord (Sum.inl x)⟩
    · intro j
      obtain ⟨hVo, i, hVi⟩ := hVref j
      refine ⟨hVo.preimage continuous_inl, ?_⟩
      refine Fin.lastCases ?_ ?_ i hVi
      · intro hsub
        refine ⟨⟨0, Nat.pos_of_ne_zero hr⟩, fun x hx ↦ ?_⟩
        have : Sum.inl x ∈ range (Sum.inr : Y → X ⊕ Y) := by simpa [U'] using hsub hx
        rcases this with ⟨y, hy⟩
        cases hy
      · intro i₀ hsub
        refine ⟨i₀, fun x hx ↦ ?_⟩
        have : (Sum.inl x : X ⊕ Y) ∈ Sum.inl '' U i₀ := by simpa [U'] using hsub hx
        simpa using this
    · ext x
      have hx : Sum.inl x ∈ ⋃ j, V j := by rw [hVcov]; trivial
      simpa using hx

lemma coveringDimLe_of_homeomorph {k : ℕ} {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) (hY : CoveringDimLe k Y) : CoveringDimLe k X := by
  intro r U hUo hUcov
  have hcov : (⋃ i, e.symm ⁻¹' U i) = univ := by
    ext y
    have hy : e.symm y ∈ ⋃ i, U i := by rw [hUcov]; trivial
    simpa using hy
  obtain ⟨m, V, hVref, hVcov, hVord⟩ :=
    hY r (fun i ↦ e.symm ⁻¹' U i) (fun i ↦ (hUo i).preimage e.symm.continuous) hcov
  refine ⟨m, fun j ↦ e ⁻¹' V j, ?_, ?_, fun x ↦ hVord (e x)⟩
  · intro j
    obtain ⟨hVo, i, hsub⟩ := hVref j
    refine ⟨hVo.preimage e.continuous, i, fun x hx ↦ ?_⟩
    have := hsub hx
    simpa using this
  · ext x
    have hx : e x ∈ ⋃ j, V j := by rw [hVcov]; trivial
    simpa using hx

lemma coveringDimLe_of_sum_right {k : ℕ} {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (h : CoveringDimLe k (X ⊕ Y)) : CoveringDimLe k Y :=
  coveringDimLe_of_sum_left (coveringDimLe_of_homeomorph (Homeomorph.sumComm Y X) h)

lemma quasiCoveringDimLe_of_homeomorph {k : ℕ} {X Y : Type} [TopologicalSpace X]
    [TopologicalSpace Y] (e : X ≃ₜ Y) (hY : QuasiCoveringDimLe k Y) :
    QuasiCoveringDimLe k X := by
  intro r U hUo hUdense
  have hdense : Dense (⋃ i, e.symm ⁻¹' U i) := by
    have hEq : (⋃ i, e.symm ⁻¹' U i) = e '' (⋃ i, U i) := by
      ext y
      simp only [mem_iUnion, mem_preimage, mem_image]
      constructor
      · rintro ⟨i, hi⟩
        exact ⟨e.symm y, ⟨i, hi⟩, e.apply_symm_apply y⟩
      · rintro ⟨x, ⟨i, hi⟩, rfl⟩
        exact ⟨i, by simpa using hi⟩
    rw [hEq]
    exact e.surjective.denseRange.dense_image e.continuous hUdense
  obtain ⟨m, V, hVref, hVcov, hVord⟩ :=
    hY r (fun i ↦ e.symm ⁻¹' U i) (fun i ↦ (hUo i).preimage e.symm.continuous) hdense
  refine ⟨m, fun j ↦ e ⁻¹' V j, ?_, ?_, fun x ↦ hVord (e x)⟩
  · intro j
    obtain ⟨hVo, i, hsub⟩ := hVref j
    refine ⟨hVo.preimage e.continuous, i, fun x hx ↦ ?_⟩
    have := hsub hx
    simpa using this
  · ext x
    have hmem : e x ∈ ⋃ j, V j ↔ e x ∈ ⋃ i, e.symm ⁻¹' U i := by rw [hVcov]
    simpa using hmem

lemma quasiCoveringDimLe_sum {k : ℕ} {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : QuasiCoveringDimLe k X) (hY : QuasiCoveringDimLe k Y) :
    QuasiCoveringDimLe k (X ⊕ Y) := by
  intro r U hUo hUdense
  have hXdense : Dense (⋃ i, Sum.inl ⁻¹' U i) := by
    rw [dense_iff_inter_open]
    intro W hWo ⟨x, hxW⟩
    obtain ⟨z, ⟨hzW, hzU⟩⟩ := dense_iff_inter_open.mp hUdense (Sum.inl '' W)
      (isOpenMap_inl W hWo) ⟨Sum.inl x, ⟨x, hxW, rfl⟩⟩
    obtain ⟨w, hwW, rfl⟩ := hzW
    exact ⟨w, hwW, by simpa using hzU⟩
  have hYdense : Dense (⋃ i, Sum.inr ⁻¹' U i) := by
    rw [dense_iff_inter_open]
    intro W hWo ⟨y, hyW⟩
    obtain ⟨z, ⟨hzW, hzU⟩⟩ := dense_iff_inter_open.mp hUdense (Sum.inr '' W)
      (isOpenMap_inr W hWo) ⟨Sum.inr y, ⟨y, hyW, rfl⟩⟩
    obtain ⟨w, hwW, rfl⟩ := hzW
    exact ⟨w, hwW, by simpa using hzU⟩
  obtain ⟨m₁, V₁, hV₁ref, hV₁cov, hV₁ord⟩ :=
    hX r (fun i ↦ Sum.inl ⁻¹' U i) (fun i ↦ (hUo i).preimage continuous_inl) hXdense
  obtain ⟨m₂, V₂, hV₂ref, hV₂cov, hV₂ord⟩ :=
    hY r (fun i ↦ Sum.inr ⁻¹' U i) (fun i ↦ (hUo i).preimage continuous_inr) hYdense
  let V : Fin (m₁ + m₂) → Set (X ⊕ Y) :=
    Fin.addCases (fun j ↦ Sum.inl '' V₁ j) (fun j ↦ Sum.inr '' V₂ j)
  refine ⟨m₁ + m₂, V, ?_, ?_, ?_⟩
  · intro j
    refine Fin.addCases ?_ ?_ j
    · intro j₁
      simp only [V, Fin.addCases_left]
      obtain ⟨hV₁o, i, hsub⟩ := hV₁ref j₁
      exact ⟨isOpenMap_inl _ hV₁o, i, by rintro _ ⟨x, hx, rfl⟩; exact hsub hx⟩
    · intro j₂
      simp only [V, Fin.addCases_right]
      obtain ⟨hV₂o, i, hsub⟩ := hV₂ref j₂
      exact ⟨isOpenMap_inr _ hV₂o, i, by rintro _ ⟨y, hy, rfl⟩; exact hsub hy⟩
  · ext z
    cases z with
    | inl x =>
      constructor
      · rintro ⟨_, ⟨j, rfl⟩, hj⟩
        refine Fin.addCases ?_ ?_ j hj
        · intro j₁ hj₁
          simp only [V, Fin.addCases_left, mem_image, Sum.inl.injEq, exists_eq_right] at hj₁
          have hx : x ∈ ⋃ j, V₁ j := mem_iUnion.mpr ⟨j₁, hj₁⟩
          rw [hV₁cov] at hx
          simpa using hx
        · intro j₂ hj₂
          simp only [V, Fin.addCases_right, mem_image, reduceCtorEq, and_false,
            exists_false] at hj₂
      · intro hx
        have hx' : x ∈ ⋃ i, Sum.inl ⁻¹' U i := by simpa using hx
        rw [← hV₁cov] at hx'
        obtain ⟨j₁, hj₁⟩ := mem_iUnion.mp hx'
        exact mem_iUnion.mpr ⟨Fin.castAdd m₂ j₁, by simpa [V] using hj₁⟩
    | inr y =>
      constructor
      · rintro ⟨_, ⟨j, rfl⟩, hj⟩
        refine Fin.addCases ?_ ?_ j hj
        · intro j₁ hj₁
          simp only [V, Fin.addCases_left, mem_image, reduceCtorEq, and_false,
            exists_false] at hj₁
        · intro j₂ hj₂
          simp only [V, Fin.addCases_right, mem_image, Sum.inr.injEq, exists_eq_right] at hj₂
          have hy : y ∈ ⋃ j, V₂ j := mem_iUnion.mpr ⟨j₂, hj₂⟩
          rw [hV₂cov] at hy
          simpa using hy
      · intro hy
        have hy' : y ∈ ⋃ i, Sum.inr ⁻¹' U i := by simpa using hy
        rw [← hV₂cov] at hy'
        obtain ⟨j₂, hj₂⟩ := mem_iUnion.mp hy'
        exact mem_iUnion.mpr ⟨Fin.natAdd m₁ j₂, by simpa [V] using hj₂⟩
  · intro z
    cases z with
    | inl x =>
      have hEq : {j : Fin (m₁ + m₂) | Sum.inl x ∈ V j} =
          (Fin.castAdd m₂) '' {j₁ : Fin m₁ | x ∈ V₁ j₁} := by
        ext j
        refine Fin.addCases ?_ ?_ j
        · intro j₁; simp [V]
        · intro j₂
          simp only [V, Fin.addCases_right, mem_ofPred_eq, mem_image, reduceCtorEq, and_false,
            exists_false, false_iff, not_exists, not_and]
          intro j₁ _ hEq
          have h1 := congrArg Fin.val hEq
          simp only [Fin.val_castAdd, Fin.val_natAdd] at h1
          omega
      rw [hEq, Set.ncard_image_of_injective _ (Fin.castAdd_injective m₁ m₂)]
      exact hV₁ord x
    | inr y =>
      have hEq : {j : Fin (m₁ + m₂) | Sum.inr y ∈ V j} =
          (Fin.natAdd m₁) '' {j₂ : Fin m₂ | y ∈ V₂ j₂} := by
        ext j
        refine Fin.addCases ?_ ?_ j
        · intro j₁
          simp only [V, Fin.addCases_left, mem_ofPred_eq, mem_image, reduceCtorEq, and_false,
            exists_false, false_iff, not_exists, not_and]
          intro j₂ _ hEq
          have h1 := congrArg Fin.val hEq
          simp only [Fin.val_castAdd, Fin.val_natAdd] at h1
          omega
        · intro j₂; simp [V]
      rw [hEq, Set.ncard_image_of_injective _ (Fin.natAdd_injective m₂ m₁)]
      exact hV₂ord y

lemma quasiCoveringDimLe_of_sum_left {k : ℕ} {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (h : QuasiCoveringDimLe k (X ⊕ Y)) : QuasiCoveringDimLe k X := by
  intro r U hUo hUdense
  by_cases hr : r = 0
  · subst hr
    have hXemp : IsEmpty X := ⟨fun x ↦ by
      obtain ⟨w, _, hw⟩ := dense_iff_inter_open.mp hUdense univ isOpen_univ ⟨x, trivial⟩
      simp at hw⟩
    refine ⟨0, Fin.elim0, fun j ↦ j.elim0, ?_, fun x ↦ hXemp.elim x⟩
    ext x
    exact hXemp.elim x
  · let U' : Fin (r + 1) → Set (X ⊕ Y) :=
      Fin.snoc (fun i ↦ Sum.inl '' U i) (range Sum.inr)
    have hU'o : ∀ i, IsOpen (U' i) := fun i ↦
      Fin.lastCases (by simpa [U'] using isOpen_range_inr)
        (fun i₀ ↦ by simpa [U'] using isOpenMap_inl _ (hUo i₀)) i
    have hU'dense : Dense (⋃ i, U' i) := by
      rw [dense_iff_inter_open]
      intro W hWo ⟨z, hzW⟩
      cases z with
      | inl x =>
        obtain ⟨w, hwW, hwU⟩ := dense_iff_inter_open.mp hUdense (Sum.inl ⁻¹' W)
          (hWo.preimage continuous_inl) ⟨x, hzW⟩
        obtain ⟨i, hi⟩ := mem_iUnion.mp hwU
        exact ⟨Sum.inl w, hwW, mem_iUnion.mpr ⟨i.castSucc, by simp [U', hi]⟩⟩
      | inr y =>
        exact ⟨Sum.inr y, hzW, mem_iUnion.mpr ⟨Fin.last r, by simp [U']⟩⟩
    obtain ⟨m, V, hVref, hVcov, hVord⟩ := h (r + 1) U' hU'o hU'dense
    refine ⟨m, fun j ↦ Sum.inl ⁻¹' V j, ?_, ?_, fun x ↦ hVord (Sum.inl x)⟩
    · intro j
      obtain ⟨hVo, i, hVi⟩ := hVref j
      refine ⟨hVo.preimage continuous_inl, ?_⟩
      refine Fin.lastCases ?_ ?_ i hVi
      · intro hsub
        refine ⟨⟨0, Nat.pos_of_ne_zero hr⟩, fun x hx ↦ ?_⟩
        have : Sum.inl x ∈ range (Sum.inr : Y → X ⊕ Y) := by simpa [U'] using hsub hx
        rcases this with ⟨y, hy⟩
        cases hy
      · intro i₀ hsub
        refine ⟨i₀, fun x hx ↦ ?_⟩
        have : (Sum.inl x : X ⊕ Y) ∈ Sum.inl '' U i₀ := by simpa [U'] using hsub hx
        simpa using this
    · ext x
      have hmem : Sum.inl x ∈ ⋃ j, V j ↔ Sum.inl x ∈ ⋃ i, U' i := by rw [hVcov]
      simp only [mem_iUnion, mem_preimage] at hmem ⊢
      rw [hmem]
      constructor
      · rintro ⟨i, hi⟩
        refine Fin.lastCases ?_ ?_ i hi
        · intro hlast
          simp [U'] at hlast
        · intro i₀ hi₀
          have : (Sum.inl x : X ⊕ Y) ∈ Sum.inl '' U i₀ := by simpa [U'] using hi₀
          exact ⟨i₀, by simpa using this⟩
      · rintro ⟨i, hi⟩
        exact ⟨i.castSucc, by simp [U', hi]⟩

lemma quasiCoveringDimLe_of_sum_right {k : ℕ} {X Y : Type} [TopologicalSpace X]
    [TopologicalSpace Y] (h : QuasiCoveringDimLe k (X ⊕ Y)) : QuasiCoveringDimLe k Y :=
  quasiCoveringDimLe_of_sum_left (quasiCoveringDimLe_of_homeomorph (Homeomorph.sumComm Y X) h)

/-- Helper to combine two `Fin`-indexed refinements on `X` and `Y` into one on `X ⊕ Y`. -/
lemma sum_refinement_ncard_left {X Y : Type} {m₁ m₂ : ℕ}
    (V₁ : Fin m₁ → Set X) (V₂ : Fin m₂ → Set Y) (x : X) :
    {j : Fin (m₁ + m₂) |
      Sum.inl x ∈ Fin.addCases (motive := fun _ ↦ Set (X ⊕ Y))
        (fun j₁ ↦ Sum.inl '' V₁ j₁) (fun j₂ ↦ Sum.inr '' V₂ j₂) j}.ncard =
    {j₁ : Fin m₁ | x ∈ V₁ j₁}.ncard := by
  have hEq : {j : Fin (m₁ + m₂) |
      Sum.inl x ∈ Fin.addCases (motive := fun _ ↦ Set (X ⊕ Y))
        (fun j₁ ↦ Sum.inl '' V₁ j₁) (fun j₂ ↦ Sum.inr '' V₂ j₂) j} =
      (Fin.castAdd m₂) '' {j₁ : Fin m₁ | x ∈ V₁ j₁} := by
    ext j
    refine Fin.addCases ?_ ?_ j
    · intro j₁; simp
    · intro j₂
      simp only [Fin.addCases_right, mem_ofPred_eq, mem_image, reduceCtorEq, and_false,
        exists_false, false_iff, not_exists, not_and]
      intro j₁ _ hEq
      have h1 := congrArg Fin.val hEq
      simp only [Fin.val_castAdd, Fin.val_natAdd] at h1
      omega
  rw [hEq, Set.ncard_image_of_injective _ (Fin.castAdd_injective m₁ m₂)]

lemma sum_refinement_ncard_right {X Y : Type} {m₁ m₂ : ℕ}
    (V₁ : Fin m₁ → Set X) (V₂ : Fin m₂ → Set Y) (y : Y) :
    {j : Fin (m₁ + m₂) |
      Sum.inr y ∈ Fin.addCases (motive := fun _ ↦ Set (X ⊕ Y))
        (fun j₁ ↦ Sum.inl '' V₁ j₁) (fun j₂ ↦ Sum.inr '' V₂ j₂) j}.ncard =
    {j₂ : Fin m₂ | y ∈ V₂ j₂}.ncard := by
  have hEq : {j : Fin (m₁ + m₂) |
      Sum.inr y ∈ Fin.addCases (motive := fun _ ↦ Set (X ⊕ Y))
        (fun j₁ ↦ Sum.inl '' V₁ j₁) (fun j₂ ↦ Sum.inr '' V₂ j₂) j} =
      (Fin.natAdd m₁) '' {j₂ : Fin m₂ | y ∈ V₂ j₂} := by
    ext j
    refine Fin.addCases ?_ ?_ j
    · intro j₁
      simp only [Fin.addCases_left, mem_ofPred_eq, mem_image, reduceCtorEq, and_false,
        exists_false, false_iff, not_exists, not_and]
      intro j₂ _ hEq
      have h1 := congrArg Fin.val hEq
      simp only [Fin.val_castAdd, Fin.val_natAdd] at h1
      omega
    · intro j₂; simp
  rw [hEq, Set.ncard_image_of_injective _ (Fin.natAdd_injective m₂ m₁)]

lemma relDimLe_sum {k : ℕ} {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {Q₁ : Set X} {Q₂ : Set Y} (hX : RelDimLe k Q₁) (hY : RelDimLe k Q₂) :
    RelDimLe k ((Sum.inl '' Q₁) ∪ (Sum.inr '' Q₂)) := by
  intro r U hUo hUcov
  have hXcov : (⋃ i, Sum.inl ⁻¹' U i) = univ := by
    ext x; have hx : Sum.inl x ∈ ⋃ i, U i := by rw [hUcov]; trivial
    simpa using hx
  have hYcov : (⋃ i, Sum.inr ⁻¹' U i) = univ := by
    ext y; have hy : Sum.inr y ∈ ⋃ i, U i := by rw [hUcov]; trivial
    simpa using hy
  obtain ⟨m₁, V₁, hV₁ref, hV₁cov, hV₁ord⟩ :=
    hX r (fun i ↦ Sum.inl ⁻¹' U i) (fun i ↦ (hUo i).preimage continuous_inl) hXcov
  obtain ⟨m₂, V₂, hV₂ref, hV₂cov, hV₂ord⟩ :=
    hY r (fun i ↦ Sum.inr ⁻¹' U i) (fun i ↦ (hUo i).preimage continuous_inr) hYcov
  let V : Fin (m₁ + m₂) → Set (X ⊕ Y) :=
    Fin.addCases (fun j ↦ Sum.inl '' V₁ j) (fun j ↦ Sum.inr '' V₂ j)
  refine ⟨m₁ + m₂, V, ?_, ?_, ?_⟩
  · intro j
    refine Fin.addCases ?_ ?_ j
    · intro j₁
      simp only [V, Fin.addCases_left]
      obtain ⟨hV₁o, i, hsub⟩ := hV₁ref j₁
      refine ⟨isOpenMap_inl _ hV₁o, i, ?_⟩
      rintro z ⟨hzQ, ⟨x, hxV, rfl⟩⟩
      have hxQ : x ∈ Q₁ := by simpa using hzQ
      exact hsub ⟨hxQ, hxV⟩
    · intro j₂
      simp only [V, Fin.addCases_right]
      obtain ⟨hV₂o, i, hsub⟩ := hV₂ref j₂
      refine ⟨isOpenMap_inr _ hV₂o, i, ?_⟩
      rintro z ⟨hzQ, ⟨y, hyV, rfl⟩⟩
      have hyQ : y ∈ Q₂ := by simpa using hzQ
      exact hsub ⟨hyQ, hyV⟩
  · rintro z (⟨x, hxQ, rfl⟩ | ⟨y, hyQ, rfl⟩)
    · obtain ⟨j₁, hj₁⟩ := mem_iUnion.mp (hV₁cov hxQ)
      exact mem_iUnion.mpr ⟨Fin.castAdd m₂ j₁, by simpa [V] using hj₁⟩
    · obtain ⟨j₂, hj₂⟩ := mem_iUnion.mp (hV₂cov hyQ)
      exact mem_iUnion.mpr ⟨Fin.natAdd m₁ j₂, by simpa [V] using hj₂⟩
  · rintro z (⟨x, hxQ, rfl⟩ | ⟨y, hyQ, rfl⟩)
    · rw [sum_refinement_ncard_left]; exact hV₁ord x hxQ
    · rw [sum_refinement_ncard_right]; exact hV₂ord y hyQ

lemma relDimLe_of_sum_left {k : ℕ} {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {Q₁ : Set X} {Q₂ : Set Y} (h : RelDimLe k ((Sum.inl '' Q₁) ∪ (Sum.inr '' Q₂))) :
    RelDimLe k Q₁ := by
  intro r U hUo hUcov
  by_cases hr : r = 0
  · subst hr
    have hXemp : IsEmpty X := ⟨fun x ↦ by
      have : x ∈ ⋃ i : Fin 0, U i := by rw [hUcov]; trivial
      simp at this⟩
    exact ⟨0, Fin.elim0, fun j ↦ j.elim0, fun x _ ↦ hXemp.elim x, fun x _ ↦ hXemp.elim x⟩
  · let U' : Fin (r + 1) → Set (X ⊕ Y) :=
      Fin.snoc (fun i ↦ Sum.inl '' U i) (range Sum.inr)
    have hU'o : ∀ i, IsOpen (U' i) := fun i ↦
      Fin.lastCases (by simpa [U'] using isOpen_range_inr)
        (fun i₀ ↦ by simpa [U'] using isOpenMap_inl _ (hUo i₀)) i
    have hU'cov : (⋃ i, U' i) = univ := by
      ext z
      simp only [mem_iUnion, mem_univ, iff_true]
      cases z with
      | inl x =>
        have hx : x ∈ ⋃ i, U i := by rw [hUcov]; trivial
        obtain ⟨i, hi⟩ := mem_iUnion.mp hx
        exact ⟨i.castSucc, by simp [U', hi]⟩
      | inr y => exact ⟨Fin.last r, by simp [U']⟩
    obtain ⟨m, V, hVref, hVcov, hVord⟩ := h (r + 1) U' hU'o hU'cov
    refine ⟨m, fun j ↦ Sum.inl ⁻¹' V j, ?_, ?_,
      fun x hxQ ↦ hVord (Sum.inl x) (Or.inl ⟨x, hxQ, rfl⟩)⟩
    · intro j
      obtain ⟨hVo, i, hVi⟩ := hVref j
      refine ⟨hVo.preimage continuous_inl, ?_⟩
      refine Fin.lastCases ?_ ?_ i hVi
      · intro hsub
        refine ⟨⟨0, Nat.pos_of_ne_zero hr⟩, fun x ⟨hxQ, hxV⟩ ↦ ?_⟩
        have : Sum.inl x ∈ range (Sum.inr : Y → X ⊕ Y) := by
          simpa [U'] using hsub ⟨Or.inl ⟨x, hxQ, rfl⟩, hxV⟩
        rcases this with ⟨y, hy⟩
        cases hy
      · intro i₀ hsub
        refine ⟨i₀, fun x ⟨hxQ, hxV⟩ ↦ ?_⟩
        have : (Sum.inl x : X ⊕ Y) ∈ Sum.inl '' U i₀ := by
          simpa [U'] using hsub ⟨Or.inl ⟨x, hxQ, rfl⟩, hxV⟩
        simpa using this
    · intro x hxQ
      have hx := hVcov (Or.inl ⟨x, hxQ, rfl⟩)
      simpa using hx

lemma relDimStarLe_sum {k : ℕ} {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {Q₁ : Set X} {Q₂ : Set Y} (hX : RelDimStarLe k Q₁) (hY : RelDimStarLe k Q₂) :
    RelDimStarLe k ((Sum.inl '' Q₁) ∪ (Sum.inr '' Q₂)) := by
  intro r U hUo hUcov
  have hXcov : (⋃ i, Sum.inl ⁻¹' U i) = univ := by
    ext x; have hx : Sum.inl x ∈ ⋃ i, U i := by rw [hUcov]; trivial
    simpa using hx
  have hYcov : (⋃ i, Sum.inr ⁻¹' U i) = univ := by
    ext y; have hy : Sum.inr y ∈ ⋃ i, U i := by rw [hUcov]; trivial
    simpa using hy
  obtain ⟨m₁, V₁, hV₁ref, hV₁cov, hV₁ord⟩ :=
    hX r (fun i ↦ Sum.inl ⁻¹' U i) (fun i ↦ (hUo i).preimage continuous_inl) hXcov
  obtain ⟨m₂, V₂, hV₂ref, hV₂cov, hV₂ord⟩ :=
    hY r (fun i ↦ Sum.inr ⁻¹' U i) (fun i ↦ (hUo i).preimage continuous_inr) hYcov
  let V : Fin (m₁ + m₂) → Set (X ⊕ Y) :=
    Fin.addCases (fun j ↦ Sum.inl '' V₁ j) (fun j ↦ Sum.inr '' V₂ j)
  refine ⟨m₁ + m₂, V, ?_, ?_, ?_⟩
  · intro j
    refine Fin.addCases ?_ ?_ j
    · intro j₁
      simp only [V, Fin.addCases_left]
      obtain ⟨hV₁o, i, hsub⟩ := hV₁ref j₁
      exact ⟨isOpenMap_inl _ hV₁o, i, by rintro _ ⟨x, hx, rfl⟩; exact hsub hx⟩
    · intro j₂
      simp only [V, Fin.addCases_right]
      obtain ⟨hV₂o, i, hsub⟩ := hV₂ref j₂
      exact ⟨isOpenMap_inr _ hV₂o, i, by rintro _ ⟨y, hy, rfl⟩; exact hsub hy⟩
  · rintro z (⟨x, hxQ, rfl⟩ | ⟨y, hyQ, rfl⟩)
    · obtain ⟨j₁, hj₁⟩ := mem_iUnion.mp (hV₁cov hxQ)
      exact mem_iUnion.mpr ⟨Fin.castAdd m₂ j₁, by simpa [V] using hj₁⟩
    · obtain ⟨j₂, hj₂⟩ := mem_iUnion.mp (hV₂cov hyQ)
      exact mem_iUnion.mpr ⟨Fin.natAdd m₁ j₂, by simpa [V] using hj₂⟩
  · intro z
    cases z with
    | inl x => rw [sum_refinement_ncard_left]; exact hV₁ord x
    | inr y => rw [sum_refinement_ncard_right]; exact hV₂ord y

lemma relDimStarLe_of_sum_left {k : ℕ} {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {Q₁ : Set X} {Q₂ : Set Y} (h : RelDimStarLe k ((Sum.inl '' Q₁) ∪ (Sum.inr '' Q₂))) :
    RelDimStarLe k Q₁ := by
  intro r U hUo hUcov
  by_cases hr : r = 0
  · subst hr
    have hXemp : IsEmpty X := ⟨fun x ↦ by
      have : x ∈ ⋃ i : Fin 0, U i := by rw [hUcov]; trivial
      simp at this⟩
    exact ⟨0, Fin.elim0, fun j ↦ j.elim0, fun x _ ↦ hXemp.elim x, fun x ↦ hXemp.elim x⟩
  · let U' : Fin (r + 1) → Set (X ⊕ Y) :=
      Fin.snoc (fun i ↦ Sum.inl '' U i) (range Sum.inr)
    have hU'o : ∀ i, IsOpen (U' i) := fun i ↦
      Fin.lastCases (by simpa [U'] using isOpen_range_inr)
        (fun i₀ ↦ by simpa [U'] using isOpenMap_inl _ (hUo i₀)) i
    have hU'cov : (⋃ i, U' i) = univ := by
      ext z
      simp only [mem_iUnion, mem_univ, iff_true]
      cases z with
      | inl x =>
        have hx : x ∈ ⋃ i, U i := by rw [hUcov]; trivial
        obtain ⟨i, hi⟩ := mem_iUnion.mp hx
        exact ⟨i.castSucc, by simp [U', hi]⟩
      | inr y => exact ⟨Fin.last r, by simp [U']⟩
    obtain ⟨m, V, hVref, hVcov, hVord⟩ := h (r + 1) U' hU'o hU'cov
    refine ⟨m, fun j ↦ Sum.inl ⁻¹' V j, ?_, ?_, fun x ↦ hVord (Sum.inl x)⟩
    · intro j
      obtain ⟨hVo, i, hVi⟩ := hVref j
      refine ⟨hVo.preimage continuous_inl, ?_⟩
      refine Fin.lastCases ?_ ?_ i hVi
      · intro hsub
        refine ⟨⟨0, Nat.pos_of_ne_zero hr⟩, fun x hx ↦ ?_⟩
        have : Sum.inl x ∈ range (Sum.inr : Y → X ⊕ Y) := by simpa [U'] using hsub hx
        rcases this with ⟨y, hy⟩
        cases hy
      · intro i₀ hsub
        refine ⟨i₀, fun x hx ↦ ?_⟩
        have : (Sum.inl x : X ⊕ Y) ∈ Sum.inl '' U i₀ := by simpa [U'] using hsub hx
        simpa using this
    · intro x hxQ
      have hx := hVcov (Or.inl ⟨x, hxQ, rfl⟩)
      simpa using hx

lemma relDimStarLe_of_sum_right {k : ℕ} {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {Q₁ : Set X} {Q₂ : Set Y} (h : RelDimStarLe k ((Sum.inl '' Q₁) ∪ (Sum.inr '' Q₂))) :
    RelDimStarLe k Q₂ := by
  intro r U hUo hUcov
  by_cases hr : r = 0
  · subst hr
    have hYemp : IsEmpty Y := ⟨fun y ↦ by
      have : y ∈ ⋃ i : Fin 0, U i := by rw [hUcov]; trivial
      simp at this⟩
    exact ⟨0, Fin.elim0, fun j ↦ j.elim0, fun y _ ↦ hYemp.elim y, fun y ↦ hYemp.elim y⟩
  · let U' : Fin (r + 1) → Set (X ⊕ Y) :=
      Fin.snoc (fun i ↦ Sum.inr '' U i) (range Sum.inl)
    have hU'o : ∀ i, IsOpen (U' i) := fun i ↦
      Fin.lastCases (by simpa [U'] using isOpen_range_inl)
        (fun i₀ ↦ by simpa [U'] using isOpenMap_inr _ (hUo i₀)) i
    have hU'cov : (⋃ i, U' i) = univ := by
      ext z
      simp only [mem_iUnion, mem_univ, iff_true]
      cases z with
      | inl x => exact ⟨Fin.last r, by simp [U']⟩
      | inr y =>
        have hy : y ∈ ⋃ i, U i := by rw [hUcov]; trivial
        obtain ⟨i, hi⟩ := mem_iUnion.mp hy
        exact ⟨i.castSucc, by simp [U', hi]⟩
    obtain ⟨m, V, hVref, hVcov, hVord⟩ := h (r + 1) U' hU'o hU'cov
    refine ⟨m, fun j ↦ Sum.inr ⁻¹' V j, ?_, ?_, fun y ↦ hVord (Sum.inr y)⟩
    · intro j
      obtain ⟨hVo, i, hVi⟩ := hVref j
      refine ⟨hVo.preimage continuous_inr, ?_⟩
      refine Fin.lastCases ?_ ?_ i hVi
      · intro hsub
        refine ⟨⟨0, Nat.pos_of_ne_zero hr⟩, fun y hy ↦ ?_⟩
        have : Sum.inr y ∈ range (Sum.inl : X → X ⊕ Y) := by simpa [U'] using hsub hy
        rcases this with ⟨x, hx⟩
        cases hx
      · intro i₀ hsub
        refine ⟨i₀, fun y hy ↦ ?_⟩
        have : (Sum.inr y : X ⊕ Y) ∈ Sum.inr '' U i₀ := by simpa [U'] using hsub hy
        simpa using this
    · intro y hyQ
      have hy := hVcov (Or.inr ⟨y, hyQ, rfl⟩)
      simpa using hy

lemma relRDimLe_sum {k : ℕ} {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {Q₁ : Set X} {Q₂ : Set Y} (hX : RelRDimLe k Q₁) (hY : RelRDimLe k Q₂) :
    RelRDimLe k ((Sum.inl '' Q₁) ∪ (Sum.inr '' Q₂)) := by
  intro r U hUo hQcov
  have hQ₁cov : Q₁ ⊆ ⋃ i, Sum.inl ⁻¹' U i := fun x hx ↦ by
    have := hQcov (Or.inl ⟨x, hx, rfl⟩)
    simpa using this
  have hQ₂cov : Q₂ ⊆ ⋃ i, Sum.inr ⁻¹' U i := fun y hy ↦ by
    have := hQcov (Or.inr ⟨y, hy, rfl⟩)
    simpa using this
  obtain ⟨m₁, V₁, hV₁ref, hV₁cov, hV₁ord⟩ :=
    hX r (fun i ↦ Sum.inl ⁻¹' U i) (fun i ↦ (hUo i).preimage continuous_inl) hQ₁cov
  obtain ⟨m₂, V₂, hV₂ref, hV₂cov, hV₂ord⟩ :=
    hY r (fun i ↦ Sum.inr ⁻¹' U i) (fun i ↦ (hUo i).preimage continuous_inr) hQ₂cov
  let V : Fin (m₁ + m₂) → Set (X ⊕ Y) :=
    Fin.addCases (fun j ↦ Sum.inl '' V₁ j) (fun j ↦ Sum.inr '' V₂ j)
  refine ⟨m₁ + m₂, V, ?_, ?_, ?_⟩
  · intro j
    refine Fin.addCases ?_ ?_ j
    · intro j₁
      simp only [V, Fin.addCases_left]
      obtain ⟨hV₁o, i, hsub⟩ := hV₁ref j₁
      exact ⟨isOpenMap_inl _ hV₁o, i, by rintro _ ⟨x, hx, rfl⟩; exact hsub hx⟩
    · intro j₂
      simp only [V, Fin.addCases_right]
      obtain ⟨hV₂o, i, hsub⟩ := hV₂ref j₂
      exact ⟨isOpenMap_inr _ hV₂o, i, by rintro _ ⟨y, hy, rfl⟩; exact hsub hy⟩
  · rintro z (⟨x, hxQ, rfl⟩ | ⟨y, hyQ, rfl⟩)
    · obtain ⟨j₁, hj₁⟩ := mem_iUnion.mp (hV₁cov hxQ)
      exact mem_iUnion.mpr ⟨Fin.castAdd m₂ j₁, by simpa [V] using hj₁⟩
    · obtain ⟨j₂, hj₂⟩ := mem_iUnion.mp (hV₂cov hyQ)
      exact mem_iUnion.mpr ⟨Fin.natAdd m₁ j₂, by simpa [V] using hj₂⟩
  · intro z
    cases z with
    | inl x => rw [sum_refinement_ncard_left]; exact hV₁ord x
    | inr y => rw [sum_refinement_ncard_right]; exact hV₂ord y

lemma relRDimLe_of_sum_right {k : ℕ} {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {Q₁ : Set X} {Q₂ : Set Y} (h : RelRDimLe k ((Sum.inl '' Q₁) ∪ (Sum.inr '' Q₂))) :
    RelRDimLe k Q₂ := by
  intro r U hUo hQ₂cov
  by_cases hr : r = 0
  · subst hr
    have hQ₂emp : Q₂ = ∅ := by
      ext y
      simp only [mem_empty_iff_false, iff_false]
      intro hy
      have := hQ₂cov hy
      simp at this
    refine ⟨0, Fin.elim0, fun j ↦ j.elim0, by rw [hQ₂emp]; exact empty_subset _, fun y ↦ ?_⟩
    have hEmp : {j : Fin 0 | y ∈ (Fin.elim0 : Fin 0 → Set Y) j} = ∅ := by ext j; exact j.elim0
    rw [hEmp, ncard_empty]
    exact Nat.zero_le _
  · let U' : Fin (r + 1) → Set (X ⊕ Y) :=
      Fin.snoc (fun i ↦ Sum.inr '' U i) (range Sum.inl)
    have hU'o : ∀ i, IsOpen (U' i) := fun i ↦
      Fin.lastCases (by simpa [U'] using isOpen_range_inl)
        (fun i₀ ↦ by simpa [U'] using isOpenMap_inr _ (hUo i₀)) i
    have hQcov : (Sum.inl '' Q₁) ∪ (Sum.inr '' Q₂) ⊆ ⋃ i, U' i := by
      rintro z (⟨x, _, rfl⟩ | ⟨y, hyQ, rfl⟩)
      · exact mem_iUnion.mpr ⟨Fin.last r, by simp [U']⟩
      · obtain ⟨i, hi⟩ := mem_iUnion.mp (hQ₂cov hyQ)
        exact mem_iUnion.mpr ⟨i.castSucc, by simp [U', hi]⟩
    obtain ⟨m, V, hVref, hVcov, hVord⟩ := h (r + 1) U' hU'o hQcov
    refine ⟨m, fun j ↦ Sum.inr ⁻¹' V j, ?_, ?_, fun y ↦ hVord (Sum.inr y)⟩
    · intro j
      obtain ⟨hVo, i, hVi⟩ := hVref j
      refine ⟨hVo.preimage continuous_inr, ?_⟩
      refine Fin.lastCases ?_ ?_ i hVi
      · intro hsub
        refine ⟨⟨0, Nat.pos_of_ne_zero hr⟩, fun y hy ↦ ?_⟩
        have : Sum.inr y ∈ range (Sum.inl : X → X ⊕ Y) := by simpa [U'] using hsub hy
        rcases this with ⟨x, hx⟩
        cases hx
      · intro i₀ hsub
        refine ⟨i₀, fun y hy ↦ ?_⟩
        have : (Sum.inr y : X ⊕ Y) ∈ Sum.inr '' U i₀ := by simpa [U'] using hsub hy
        simpa using this
    · intro y hyQ
      have hy := hVcov (Or.inr ⟨y, hyQ, rfl⟩)
      simpa using hy

/-! ### 4. Rank bound for `ind` and `OrderBot` zero-dimensionality bounds -/

/-- If a partial order `P` admits a strictly monotone map into `Fin (k + 1)`, then its upper-set
topology has `ind(P) ≤ k`. -/
lemma smallInductiveDimLe_of_strictMono_fin :
    ∀ {k : ℕ} {P : Type} [PartialOrder P] (r : P → Fin (k + 1)),
      StrictMono r → @SmallInductiveDimLe k P (upperSetTop P) := by
  intro k
  induction k with
  | zero =>
    intro P _ r hr x U hUo hxU
    let _ : TopologicalSpace P := upperSetTop P
    refine ⟨{y : P | x ≤ y}, isOpen_Ici_upperSetTop x, le_rfl,
      fun y hxy ↦ hUo x hxU y hxy, ?_⟩
    ext y
    simp only [mem_empty_iff_false, iff_false]
    intro hyfr
    obtain ⟨⟨z, _, hyz⟩, hynV⟩ := (mem_frontier_of_isOpen_upperSetTop
      (isOpen_Ici_upperSetTop x)).mp hyfr
    have hne : y ≠ z := fun h ↦ hynV (h ▸ (by assumption : x ≤ z))
    have hlt : y < z := lt_of_le_of_ne hyz hne
    have hlt' : (r y).val < (r z).val := hr hlt
    omega
  | succ k ih =>
    intro P _ r hr x U hUo hxU
    let _ : TopologicalSpace P := upperSetTop P
    let V : Set P := {y : P | x ≤ y}
    have hVo : IsOpen V := isOpen_Ici_upperSetTop x
    refine ⟨V, hVo, le_rfl, fun y hxy ↦ hUo x hxU y hxy, ?_⟩
    rw [subtype_upperSetTop_eq (frontier V)]
    let r' : ↥(frontier V) → Fin (k + 1) := fun y ↦
      ⟨(r y.val).val, by
        obtain ⟨⟨z, hzV, hyz⟩, hynV⟩ := (mem_frontier_of_isOpen_upperSetTop hVo).mp y.property
        have hne : y.val ≠ z := fun h ↦ hynV (h ▸ hzV)
        have hlt : (r y.val).val < (r z).val := hr (lt_of_le_of_ne hyz hne)
        have hbound : (r z).val < k + 2 := (r z).isLt
        omega⟩
    have hr' : StrictMono r' := fun a b hab ↦ hr hab
    exact ih r' hr'

/-- Any partial order with a bottom element has `Ind(P) = 0` in the upper-set topology. -/
lemma largeInductiveDimLe_zero_of_bot {P : Type} [PartialOrder P] [OrderBot P] :
    @LargeInductiveDimLe 0 P (upperSetTop P) := by
  let _ : TopologicalSpace P := upperSetTop P
  intro F U hFc hUo hFU
  by_cases hF : F = ∅
  · subst hF
    exact ⟨∅, isOpen_empty, subset_rfl, empty_subset _, by simp⟩
  · obtain ⟨a, haF⟩ := Set.ne_empty_iff_nonempty.mp hF
    have hbotF : (⊥ : P) ∈ F := isClosed_iff_lower_upperSetTop.mp hFc a haF ⊥ bot_le
    have hbotU : (⊥ : P) ∈ U := hFU hbotF
    have hUuniv : U = univ := by
      ext x
      simp only [mem_univ, iff_true]
      exact hUo ⊥ hbotU x bot_le
    rw [hUuniv]
    exact ⟨univ, isOpen_univ, subset_univ _, subset_rfl, by simp⟩

/-- Any partial order with a bottom element has `dim(P) = 0` in the upper-set topology. -/
lemma coveringDimLe_zero_of_bot {P : Type} [PartialOrder P] [OrderBot P] :
    @CoveringDimLe 0 P (upperSetTop P) := by
  let _ : TopologicalSpace P := upperSetTop P
  intro r U hUo hUcov
  have hbot : (⊥ : P) ∈ ⋃ i, U i := by rw [hUcov]; trivial
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp hbot
  have hUuniv : U i₀ = univ := by
    ext x
    simp only [mem_univ, iff_true]
    exact hUo i₀ ⊥ hi₀ x bot_le
  refine ⟨1, fun _ ↦ univ, fun _ ↦ ⟨isOpen_univ, i₀, by rw [hUuniv]⟩, ?_, fun x ↦ ?_⟩
  · ext x; simp
  · calc {j : Fin 1 | x ∈ (fun _ : Fin 1 ↦ (univ : Set P)) j}.ncard
        ≤ (univ : Set (Fin 1)).ncard := Set.ncard_le_ncard (subset_univ _)
      _ = 1 := by simp

/-- Any partial order with a bottom element has `dim(Q, P) = 0` for every subset `Q`. -/
lemma relDimLe_zero_of_bot {P : Type} [PartialOrder P] [OrderBot P] (Q : Set P) :
    @RelDimLe 0 P (upperSetTop P) Q := by
  let _ : TopologicalSpace P := upperSetTop P
  intro r U hUo hUcov
  have hbot : (⊥ : P) ∈ ⋃ i, U i := by rw [hUcov]; trivial
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp hbot
  have hUuniv : U i₀ = univ := by
    ext x
    simp only [mem_univ, iff_true]
    exact hUo i₀ ⊥ hi₀ x bot_le
  refine ⟨1, fun _ ↦ univ, fun _ ↦ ⟨isOpen_univ, i₀, by rw [hUuniv]; exact subset_univ _⟩,
    fun x _ ↦ by simp, fun x _ ↦ ?_⟩
  calc {j : Fin 1 | x ∈ (fun _ : Fin 1 ↦ (univ : Set P)) j}.ncard
      ≤ (univ : Set (Fin 1)).ncard := Set.ncard_le_ncard (subset_univ _)
    _ = 1 := by simp

/-- Any partial order with a bottom element has `dim*(Q, P) = 0` for every subset `Q`. -/
lemma relDimStarLe_zero_of_bot {P : Type} [PartialOrder P] [OrderBot P] (Q : Set P) :
    @RelDimStarLe 0 P (upperSetTop P) Q := by
  let _ : TopologicalSpace P := upperSetTop P
  intro r U hUo hUcov
  have hbot : (⊥ : P) ∈ ⋃ i, U i := by rw [hUcov]; trivial
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp hbot
  have hUuniv : U i₀ = univ := by
    ext x
    simp only [mem_univ, iff_true]
    exact hUo i₀ ⊥ hi₀ x bot_le
  refine ⟨1, fun _ ↦ univ, fun _ ↦ ⟨isOpen_univ, i₀, by rw [hUuniv]⟩,
    fun x _ ↦ by simp, fun x ↦ ?_⟩
  calc {j : Fin 1 | x ∈ (fun _ : Fin 1 ↦ (univ : Set P)) j}.ncard
      ≤ (univ : Set (Fin 1)).ncard := Set.ncard_le_ncard (subset_univ _)
    _ = 1 := by simp

/-! ### 5. Four finite poset building blocks -/

/-! #### 5.1 `ChainPoset n`: linear chain of length `n + 1` -/

/-- The finite linear chain `Fin (n + 1)` (with `ind = n`, `Ind = dim = dim_q = 0`). -/
abbrev ChainPoset (n : ℕ) : Type := Fin (n + 1)

lemma chainPoset_smallInductiveDimLe (n : ℕ) :
    @SmallInductiveDimLe n (ChainPoset n) (upperSetTop (ChainPoset n)) :=
  smallInductiveDimLe_of_strictMono_fin id strictMono_id

lemma chainPoset_not_smallInductiveDimLe_pred :
    ∀ n : ℕ, ¬ @SmallInductiveDimLe n (ChainPoset (n + 1)) (upperSetTop (ChainPoset (n + 1))) := by
  intro n
  induction n with
  | zero =>
    let _ : TopologicalSpace (ChainPoset 1) := upperSetTop (ChainPoset 1)
    intro h0
    have hUo : IsOpen ({Fin.last 1} : Set (ChainPoset 1)) := by
      rintro a rfl b hab
      exact le_antisymm (Fin.le_last b) hab
    obtain ⟨V, hVo, hlastV, hVU, hfr⟩ := h0 (Fin.last 1) {Fin.last 1} hUo rfl
    have hVEq : V = {Fin.last 1} := subset_antisymm hVU (singleton_subset_iff.mpr hlastV)
    have h0fr : (0 : ChainPoset 1) ∈ frontier V := by
      rw [mem_frontier_of_isOpen_upperSetTop hVo, hVEq]
      refine ⟨⟨Fin.last 1, rfl, Fin.zero_le _⟩, ?_⟩
      simp
    rw [hfr] at h0fr
    exact h0fr
  | succ n ih =>
    let _ : TopologicalSpace (ChainPoset (n + 2)) := upperSetTop (ChainPoset (n + 2))
    intro hsucc
    have hUo : IsOpen ({Fin.last (n + 2)} : Set (ChainPoset (n + 2))) := by
      rintro a rfl b hab
      exact le_antisymm (Fin.le_last b) hab
    obtain ⟨V, hVo, hlastV, hVU, hfr⟩ := hsucc (Fin.last (n + 2)) {Fin.last (n + 2)} hUo rfl
    have hVEq : V = {Fin.last (n + 2)} := subset_antisymm hVU (singleton_subset_iff.mpr hlastV)
    have hfrEq : frontier V = {y : ChainPoset (n + 2) | y < Fin.last (n + 2)} := by
      ext y
      rw [mem_frontier_of_isOpen_upperSetTop hVo, hVEq]
      simp only [mem_singleton_iff, exists_eq_left, mem_ofPred_eq]
      exact ⟨fun ⟨hle, hne⟩ ↦ lt_of_le_of_ne hle hne, fun hlt ↦ ⟨le_of_lt hlt, ne_of_lt hlt⟩⟩
    have hfr' : @SmallInductiveDimLe n ↥(frontier V) (upperSetTop ↥(frontier V)) := by
      rwa [← subtype_upperSetTop_eq (frontier V)]
    let e : ChainPoset (n + 1) ≃o ↥(frontier V) :=
      { toFun := fun x ↦ ⟨x.castSucc, by rw [hfrEq]; exact Fin.castSucc_lt_last x⟩
        invFun := fun y ↦ ⟨y.val.val, by
          let w : ChainPoset (n + 2) := y.val
          have hw : w ∈ frontier V := y.property
          rw [hfrEq] at hw
          exact hw⟩
        left_inv := fun x ↦ by ext; rfl
        right_inv := fun y ↦ by ext; rfl
        map_rel_iff' := fun {a b} ↦ Fin.castSucc_le_castSucc_iff }
    exact ih (@smallInductiveDimLe_of_homeomorph n (ChainPoset (n + 1)) ↥(frontier V)
      (upperSetTop (ChainPoset (n + 1))) (upperSetTop ↥(frontier V))
      (homeomorphOfOrderIso e) hfr')

lemma chainPoset_largeInductiveDimLe_zero (n : ℕ) :
    @LargeInductiveDimLe 0 (ChainPoset n) (upperSetTop (ChainPoset n)) :=
  largeInductiveDimLe_zero_of_bot

lemma chainPoset_coveringDimLe_zero (n : ℕ) :
    @CoveringDimLe 0 (ChainPoset n) (upperSetTop (ChainPoset n)) :=
  coveringDimLe_zero_of_bot

lemma chainPoset_quasiCoveringDimLe_zero (n : ℕ) :
    @QuasiCoveringDimLe 0 (ChainPoset n) (upperSetTop (ChainPoset n)) := by
  let _ : TopologicalSpace (ChainPoset n) := upperSetTop (ChainPoset n)
  intro r U hUo _
  by_cases hU : (⋃ i, U i) = ∅
  · refine ⟨0, Fin.elim0, fun j ↦ j.elim0, ?_, fun x ↦ ?_⟩
    · rw [hU]; ext x; simp
    · have hEmp : {j : Fin 0 | x ∈ (Fin.elim0 : Fin 0 → Set (ChainPoset n)) j} = ∅ := by
        ext j; exact j.elim0
      rw [hEmp, ncard_empty]
      exact Nat.zero_le _
  · classical
    let S : Finset (ChainPoset n) := Finset.univ.filter (fun x ↦ x ∈ ⋃ i, U i)
    have hSne : S.Nonempty := by
      obtain ⟨x, hx⟩ := Set.ne_empty_iff_nonempty.mp hU
      exact ⟨x, Finset.mem_filter.mpr ⟨Finset.mem_univ x, hx⟩⟩
    let a : ChainPoset n := S.min' hSne
    have haMem : a ∈ ⋃ i, U i := (Finset.mem_filter.mp (Finset.min'_mem S hSne)).2
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp haMem
    have hEq : U i₀ = ⋃ i, U i := by
      apply subset_antisymm (subset_iUnion U i₀)
      intro x hx
      have hxS : x ∈ S := Finset.mem_filter.mpr ⟨Finset.mem_univ x, hx⟩
      have hax : a ≤ x := Finset.min'_le S x hxS
      exact hUo i₀ a hi₀ x hax
    refine ⟨1, fun _ ↦ U i₀, fun _ ↦ ⟨hUo i₀, i₀, subset_rfl⟩, ?_, fun x ↦ ?_⟩
    · rw [← hEq]; ext x; simp
    · calc {j : Fin 1 | x ∈ (fun _ : Fin 1 ↦ U i₀) j}.ncard
          ≤ (univ : Set (Fin 1)).ncard := Set.ncard_le_ncard (subset_univ _)
        _ = 1 := by simp

/-! #### 5.2 `FanPoset n`: `n + 1` minimal points below a single top point `top` -/

/-- The fan poset of `n + 1` minimal elements (`min i`) below a unique top element (`top`). -/
inductive FanPoset (n : ℕ) : Type
  | min (i : Fin (n + 1)) : FanPoset n
  | top : FanPoset n

instance (n : ℕ) : PartialOrder (FanPoset n) where
  le a b := a = b ∨ b = FanPoset.top
  le_refl _ := Or.inl rfl
  le_trans a b c hab hbc := by
    rcases hab with rfl | rfl
    · exact hbc
    · rcases hbc with rfl | rfl
      · exact Or.inr rfl
      · exact Or.inr rfl
  le_antisymm a b hab hba := by
    rcases hab with rfl | rfl
    · rfl
    · rcases hba with rfl | rfl <;> rfl

/-- The set of `n + 1` minimal points in `FanPoset n`. -/
def fanMins (n : ℕ) : Set (FanPoset n) := range FanPoset.min

lemma fanPoset_smallInductiveDimLe_one (n : ℕ) :
    @SmallInductiveDimLe 1 (FanPoset n) (upperSetTop (FanPoset n)) := by
  let r : FanPoset n → Fin 2
    | FanPoset.min _ => 0
    | FanPoset.top => 1
  refine smallInductiveDimLe_of_strictMono_fin r fun a b hab ↦ ?_
  rcases hab.le with rfl | htop
  · exact False.elim (hab.ne rfl)
  · subst htop
    cases a with
    | top => exact False.elim (hab.ne rfl)
    | min _ => exact Fin.zero_lt_one

lemma fanPoset_largeInductiveDimLe_one (n : ℕ) :
    @LargeInductiveDimLe 1 (FanPoset n) (upperSetTop (FanPoset n)) := by
  let _ : TopologicalSpace (FanPoset n) := upperSetTop (FanPoset n)
  intro F U hFc hUo hFU
  by_cases hF : F = ∅
  · subst hF
    refine ⟨∅, isOpen_empty, subset_rfl, empty_subset _,
      largeInductiveDimLe_of_isEmpty 0 ⟨fun y ↦ by simpa using y.property⟩⟩
  · by_cases htop : (FanPoset.top : FanPoset n) ∈ F
    · have hFuniv : F = univ := by
        ext x
        simp only [mem_univ, iff_true]
        exact isClosed_iff_lower_upperSetTop.mp hFc FanPoset.top htop x (Or.inr rfl)
      have hUuniv : U = univ := univ_subset_iff.mp (hFuniv ▸ hFU)
      rw [hUuniv]
      refine ⟨univ, isOpen_univ, subset_univ _, subset_rfl,
        largeInductiveDimLe_of_isEmpty 0 ⟨fun y ↦ by simpa using y.property⟩⟩
    · let V : Set (FanPoset n) := F ∪ {FanPoset.top}
      have hVo : IsOpen V := by
        intro a ha b hab
        rcases hab with rfl | rfl
        · exact ha
        · exact Or.inr rfl
      have hFV : F ⊆ V := subset_union_left
      have hVU : V ⊆ U := by
        rintro x (hxF | rfl)
        · exact hFU hxF
        · obtain ⟨a, haF⟩ := Set.ne_empty_iff_nonempty.mp hF
          exact hUo a (hFU haF) FanPoset.top (Or.inr rfl)
      refine ⟨V, hVo, hFV, hVU, ?_⟩
      rw [subtype_upperSetTop_eq (frontier V)]
      intro A B _ _ hAB
      have hIsOpen_any : ∀ W : Set ↥(frontier V),
          @IsOpen ↥(frontier V) (upperSetTop ↥(frontier V)) W := by
        intro W a ha b hab
        have hb_ne : b.val ≠ FanPoset.top := fun h ↦
          ((mem_frontier_of_isOpen_upperSetTop hVo).mp b.property).2 (h ▸ Or.inr rfl)
        rcases hab with h | h
        · exact (Subtype.ext h) ▸ ha
        · exact False.elim (hb_ne h)
      refine ⟨A, hIsOpen_any A, subset_rfl, hAB, ?_⟩
      ext x
      simp only [mem_empty_iff_false, iff_false]
      intro hxfr
      obtain ⟨⟨y, hyA, hxy⟩, hxnA⟩ := (mem_frontier_of_isOpen_upperSetTop (hIsOpen_any A)).mp hxfr
      have hy_ne : y.val ≠ FanPoset.top := fun h ↦
        ((mem_frontier_of_isOpen_upperSetTop hVo).mp y.property).2 (h ▸ Or.inr rfl)
      rcases hxy with h | h
      · exact hxnA ((Subtype.ext h).symm ▸ hyA)
      · exact hy_ne h

/-- Any finite open family in `FanPoset n` has a finite open refinement with the same union and
order at most `n + 1`. -/
lemma fanPoset_refine_any (n r : ℕ) (U : Fin r → Set (FanPoset n))
    (hUo : ∀ i, @IsOpen (FanPoset n) (upperSetTop (FanPoset n)) (U i)) :
    ∃ (m : ℕ) (V : Fin m → Set (FanPoset n)),
      (∀ j, @IsOpen (FanPoset n) (upperSetTop (FanPoset n)) (V j) ∧ ∃ i, V j ⊆ U i) ∧
      (⋃ j, V j = ⋃ i, U i) ∧
      ∀ x : FanPoset n, {j : Fin m | x ∈ V j}.ncard ≤ n + 1 := by
  let _ : TopologicalSpace (FanPoset n) := upperSetTop (FanPoset n)
  classical
  by_cases hMin : ∃ i : Fin (n + 1), FanPoset.min i ∈ ⋃ t, U t
  · obtain ⟨i₀, hi₀⟩ := hMin
    obtain ⟨t₀, ht₀⟩ := mem_iUnion.mp hi₀
    let V : Fin (n + 1) → Set (FanPoset n) := fun i ↦
      if FanPoset.min i ∈ ⋃ t, U t then {x : FanPoset n | FanPoset.min i ≤ x} else ∅
    refine ⟨n + 1, V, ?_, ?_, ?_⟩
    · intro i
      by_cases hi : FanPoset.min i ∈ ⋃ t, U t
      · obtain ⟨t, ht⟩ := mem_iUnion.mp hi
        refine ⟨by simp only [V, hi, ↓reduceIte]; exact isOpen_Ici_upperSetTop _, t, fun x hx ↦ ?_⟩
        simp only [V, hi, ↓reduceIte, mem_ofPred_eq] at hx
        exact hUo t (FanPoset.min i) ht x hx
      · refine ⟨by simp only [V, hi, ↓reduceIte]; exact isOpen_empty, t₀, ?_⟩
        simp only [V, hi, ↓reduceIte]
        exact empty_subset _
    · ext x
      constructor
      · intro hx
        obtain ⟨i, hi⟩ := mem_iUnion.mp hx
        by_cases hmem : FanPoset.min i ∈ ⋃ t, U t
        · obtain ⟨t, ht⟩ := mem_iUnion.mp hmem
          simp only [V, hmem, ↓reduceIte, mem_ofPred_eq] at hi
          exact mem_iUnion.mpr ⟨t, hUo t (FanPoset.min i) ht x hi⟩
        · simp only [V, hmem, ↓reduceIte, mem_empty_iff_false] at hi
      · intro hx
        cases x with
        | min i =>
          refine mem_iUnion.mpr ⟨i, ?_⟩
          simp only [V, hx, ↓reduceIte, mem_ofPred_eq]
          exact le_rfl
        | top =>
          exact mem_iUnion.mpr ⟨i₀, by
            simp only [V, hi₀, ↓reduceIte, mem_ofPred_eq]
            exact Or.inr rfl⟩
    · intro x
      calc {i : Fin (n + 1) | x ∈ V i}.ncard
          ≤ (univ : Set (Fin (n + 1))).ncard := Set.ncard_le_ncard (subset_univ _)
        _ = n + 1 := by simp
  · push Not at hMin
    by_cases htop : (FanPoset.top : FanPoset n) ∈ ⋃ t, U t
    · obtain ⟨t₀, ht₀⟩ := mem_iUnion.mp htop
      have htopOpen : IsOpen ({FanPoset.top} : Set (FanPoset n)) := by
        rintro a rfl b (rfl | rfl) <;> rfl
      refine ⟨1, fun _ ↦ {FanPoset.top}, fun _ ↦ ⟨htopOpen, t₀, singleton_subset_iff.mpr ht₀⟩, ?_,
        fun x ↦ ?_⟩
      · ext x
        cases x with
        | top => simp [htop]
        | min i =>
          simp only [mem_iUnion, mem_singleton_iff, reduceCtorEq, exists_const, false_iff]
          exact fun h ↦ hMin i (mem_iUnion.mpr h)
      · calc {j : Fin 1 | x ∈ (fun _ : Fin 1 ↦ ({FanPoset.top} : Set (FanPoset n))) j}.ncard
            ≤ (univ : Set (Fin 1)).ncard := Set.ncard_le_ncard (subset_univ _)
          _ = 1 := by simp
          _ ≤ n + 1 := Nat.succ_le_succ (Nat.zero_le n)
    · refine ⟨0, Fin.elim0, fun j ↦ j.elim0, ?_, fun x ↦ ?_⟩
      · ext x
        cases x with
        | top =>
          simp only [mem_iUnion, IsEmpty.exists_iff, false_iff]
          exact fun h ↦ htop (mem_iUnion.mpr h)
        | min i =>
          simp only [mem_iUnion, IsEmpty.exists_iff, false_iff]
          exact fun h ↦ hMin i (mem_iUnion.mpr h)
      · have hEmp : {j : Fin 0 | x ∈ (Fin.elim0 : Fin 0 → Set (FanPoset n)) j} = ∅ := by
          ext j; exact j.elim0
        rw [hEmp, ncard_empty]
        exact Nat.zero_le _

lemma fanPoset_coveringDimLe (n : ℕ) :
    @CoveringDimLe n (FanPoset n) (upperSetTop (FanPoset n)) := by
  intro r U hUo hUcov
  obtain ⟨m, V, hVref, hVcov, hVord⟩ := fanPoset_refine_any n r U hUo
  exact ⟨m, V, hVref, hVcov.trans hUcov, hVord⟩

lemma fanPoset_quasiCoveringDimLe (n : ℕ) :
    @QuasiCoveringDimLe n (FanPoset n) (upperSetTop (FanPoset n)) := by
  intro r U hUo _
  exact fanPoset_refine_any n r U hUo

lemma fanPoset_relDimLe (n : ℕ) (Q : Set (FanPoset n)) :
    @RelDimLe n (FanPoset n) (upperSetTop (FanPoset n)) Q := by
  intro r U hUo hUcov
  obtain ⟨m, V, hVref, hVcov, hVord⟩ := fanPoset_refine_any n r U hUo
  refine ⟨m, V, fun j ↦ ⟨(hVref j).1, ?_⟩, ?_, fun x _ ↦ hVord x⟩
  · obtain ⟨i, hi⟩ := (hVref j).2
    exact ⟨i, inter_subset_right.trans hi⟩
  · rw [hVcov, hUcov]; exact subset_univ Q

lemma fanPoset_relDimStarLe (n : ℕ) (Q : Set (FanPoset n)) :
    @RelDimStarLe n (FanPoset n) (upperSetTop (FanPoset n)) Q := by
  intro r U hUo hUcov
  obtain ⟨m, V, hVref, hVcov, hVord⟩ := fanPoset_refine_any n r U hUo
  exact ⟨m, V, hVref, by rw [hVcov, hUcov]; exact subset_univ Q, hVord⟩

lemma fanPoset_relRDimLe (n : ℕ) (Q : Set (FanPoset n)) :
    @RelRDimLe n (FanPoset n) (upperSetTop (FanPoset n)) Q := by
  intro r U hUo hQcov
  obtain ⟨m, V, hVref, hVcov, hVord⟩ := fanPoset_refine_any n r U hUo
  exact ⟨m, V, hVref, hVcov.symm ▸ hQcov, hVord⟩

lemma fanPoset_relDimLe_zero_mins (n : ℕ) :
    @RelDimLe 0 (FanPoset n) (upperSetTop (FanPoset n)) (fanMins n) := by
  let _ : TopologicalSpace (FanPoset n) := upperSetTop (FanPoset n)
  intro r U hUo hUcov
  let V : Fin (n + 1) → Set (FanPoset n) := fun i ↦ {x : FanPoset n | FanPoset.min i ≤ x}
  refine ⟨n + 1, V, ?_, ?_, ?_⟩
  · intro i
    have hmem : FanPoset.min i ∈ ⋃ t, U t := by rw [hUcov]; trivial
    obtain ⟨t, ht⟩ := mem_iUnion.mp hmem
    refine ⟨isOpen_Ici_upperSetTop (FanPoset.min i), t, fun x ⟨_, hxV⟩ ↦ ?_⟩
    exact hUo t (FanPoset.min i) ht x hxV
  · rintro _ ⟨i, rfl⟩
    exact mem_iUnion.mpr ⟨i, Or.inl rfl⟩
  · rintro _ ⟨i₀, rfl⟩
    have hEq : {i : Fin (n + 1) | FanPoset.min i₀ ∈ V i} = {i₀} := by
      ext i
      simp only [V, mem_ofPred_eq, mem_singleton_iff]
      constructor
      · rintro (h | h)
        · cases h; rfl
        · cases h
      · rintro rfl
        exact Or.inl rfl
    rw [hEq, ncard_singleton]

/-- Core lower bound for `FanPoset n`: any open refinement of the canonical `(n + 1)`-cover
covering `fanMins n` has order at least `n + 1` at the top point `top`. -/
lemma fanPoset_order_ge (n m : ℕ) (V : Fin m → Set (FanPoset n))
    (hVref : ∀ j, @IsOpen (FanPoset n) (upperSetTop (FanPoset n)) (V j) ∧
      ∃ i : Fin (n + 1), V j ⊆ {x : FanPoset n | FanPoset.min i ≤ x})
    (hVcov : fanMins n ⊆ ⋃ j, V j) :
    n + 1 ≤ {j : Fin m | (FanPoset.top : FanPoset n) ∈ V j}.ncard := by
  have hEx : ∀ i : Fin (n + 1), ∃ j : Fin m, FanPoset.min i ∈ V j := fun i ↦
    mem_iUnion.mp (hVcov ⟨i, rfl⟩)
  let f : Fin (n + 1) → Fin m := fun i ↦ Classical.choose (hEx i)
  have hfMem : ∀ i, FanPoset.min i ∈ V (f i) := fun i ↦ Classical.choose_spec (hEx i)
  have hfSub : ∀ i, V (f i) ⊆ {x : FanPoset n | FanPoset.min i ≤ x} := fun i ↦ by
    obtain ⟨i', hi'⟩ := (hVref (f i)).2
    have hle : FanPoset.min i' ≤ FanPoset.min i := hi' (hfMem i)
    rcases hle with h | h
    · cases h; exact hi'
    · cases h
  have hfInj : Function.Injective f := fun i₁ i₂ heq ↦ by
    have hmem : FanPoset.min i₁ ∈ V (f i₂) := heq ▸ hfMem i₁
    have hle : FanPoset.min i₂ ≤ FanPoset.min i₁ := hfSub i₂ hmem
    rcases hle with h | h
    · cases h; rfl
    · cases h
  have hfTop : range f ⊆ {j : Fin m | (FanPoset.top : FanPoset n) ∈ V j} := by
    rintro _ ⟨i, rfl⟩
    exact (hVref (f i)).1 (FanPoset.min i) (hfMem i) FanPoset.top (Or.inr rfl)
  calc n + 1 = (univ : Set (Fin (n + 1))).ncard := by simp
    _ = (f '' univ).ncard := (Set.ncard_image_of_injective univ hfInj).symm
    _ = (range f).ncard := by rw [image_univ]
    _ ≤ {j : Fin m | (FanPoset.top : FanPoset n) ∈ V j}.ncard := Set.ncard_le_ncard hfTop

lemma fanPoset_canon_cover_univ (n : ℕ) :
    (⋃ i : Fin (n + 1), {x : FanPoset n | FanPoset.min i ≤ x}) = univ := by
  ext x
  simp only [mem_iUnion, mem_ofPred_eq, mem_univ, iff_true]
  cases x with
  | min i => exact ⟨i, Or.inl rfl⟩
  | top => exact ⟨0, Or.inr rfl⟩

lemma fanPoset_not_coveringDimLe_pred {n : ℕ} (hn : 0 < n) :
    ¬ @CoveringDimLe (n - 1) (FanPoset n) (upperSetTop (FanPoset n)) := by
  let _ : TopologicalSpace (FanPoset n) := upperSetTop (FanPoset n)
  intro h
  obtain ⟨m, V, hVref, hVcov, hVord⟩ := h (n + 1)
    (fun i ↦ {x : FanPoset n | FanPoset.min i ≤ x})
    (fun i ↦ isOpen_Ici_upperSetTop (FanPoset.min i))
    (fanPoset_canon_cover_univ n)
  have hge := fanPoset_order_ge n m V hVref (by rw [hVcov]; exact subset_univ _)
  have hle := hVord FanPoset.top
  omega

lemma fanPoset_not_quasiCoveringDimLe_pred {n : ℕ} (hn : 0 < n) :
    ¬ @QuasiCoveringDimLe (n - 1) (FanPoset n) (upperSetTop (FanPoset n)) := by
  let _ : TopologicalSpace (FanPoset n) := upperSetTop (FanPoset n)
  intro h
  obtain ⟨m, V, hVref, hVcov, hVord⟩ := h (n + 1)
    (fun i ↦ {x : FanPoset n | FanPoset.min i ≤ x})
    (fun i ↦ isOpen_Ici_upperSetTop (FanPoset.min i))
    (by rw [fanPoset_canon_cover_univ n]; exact dense_univ)
  have hge := fanPoset_order_ge n m V hVref
    (by rw [hVcov, fanPoset_canon_cover_univ n]; exact subset_univ _)
  have hle := hVord FanPoset.top
  omega

lemma fanPoset_not_relDimLe_pred_univ {n : ℕ} (hn : 0 < n) :
    ¬ @RelDimLe (n - 1) (FanPoset n) (upperSetTop (FanPoset n)) univ := by
  let _ : TopologicalSpace (FanPoset n) := upperSetTop (FanPoset n)
  intro h
  obtain ⟨m, V, hVref, hVcov, hVord⟩ := h (n + 1)
    (fun i ↦ {x : FanPoset n | FanPoset.min i ≤ x})
    (fun i ↦ isOpen_Ici_upperSetTop (FanPoset.min i))
    (fanPoset_canon_cover_univ n)
  have hVref' : ∀ j, IsOpen (V j) ∧ ∃ i, V j ⊆ {x : FanPoset n | FanPoset.min i ≤ x} := fun j ↦ by
    obtain ⟨hVo, i, hsub⟩ := hVref j
    exact ⟨hVo, i, by simpa using hsub⟩
  have hge := fanPoset_order_ge n m V hVref' ((subset_univ _).trans hVcov)
  have hle := hVord FanPoset.top trivial
  omega

lemma fanPoset_not_relDimStarLe_pred_mins {n : ℕ} (hn : 0 < n) :
    ¬ @RelDimStarLe (n - 1) (FanPoset n) (upperSetTop (FanPoset n)) (fanMins n) := by
  let _ : TopologicalSpace (FanPoset n) := upperSetTop (FanPoset n)
  intro h
  obtain ⟨m, V, hVref, hVcov, hVord⟩ := h (n + 1)
    (fun i ↦ {x : FanPoset n | FanPoset.min i ≤ x})
    (fun i ↦ isOpen_Ici_upperSetTop (FanPoset.min i))
    (fanPoset_canon_cover_univ n)
  have hge := fanPoset_order_ge n m V hVref hVcov
  have hle := hVord FanPoset.top
  omega

/-! #### 5.3 `BotFan n`: `FanPoset n` with an added bottom element `bot` -/

/-- `FanPoset n` with an adjoined bottom element (`bot`), giving `dim = 0` and `dim_q = n`. -/
inductive BotFan (n : ℕ) : Type
  | bot : BotFan n
  | lift (x : FanPoset n) : BotFan n

instance (n : ℕ) : PartialOrder (BotFan n) where
  le a b := a = BotFan.bot ∨ ∃ x y : FanPoset n, a = BotFan.lift x ∧ b = BotFan.lift y ∧ x ≤ y
  le_refl a := by
    cases a with
    | bot => exact Or.inl rfl
    | lift x => exact Or.inr ⟨x, x, rfl, rfl, le_rfl⟩
  le_trans a b c hab hbc := by
    rcases hab with rfl | ⟨x, y, rfl, rfl, hxy⟩
    · exact Or.inl rfl
    · rcases hbc with hbot | ⟨y', z, hy, rfl, hyz⟩
      · cases hbot
      · cases hy
        exact Or.inr ⟨x, z, rfl, rfl, hxy.trans hyz⟩
  le_antisymm a b hab hba := by
    rcases hab with rfl | ⟨x, y, rfl, rfl, hxy⟩
    · rcases hba with rfl | ⟨_, _, _, hbot, _⟩
      · rfl
      · cases hbot
    · rcases hba with hbot | ⟨y', x', hy, hx, hyx⟩
      · cases hbot
      · cases hy; cases hx
        exact congrArg BotFan.lift (le_antisymm hxy hyx)

instance (n : ℕ) : OrderBot (BotFan n) where
  bot := BotFan.bot
  bot_le _ := Or.inl rfl

/-- The open dense copy of `FanPoset n` inside `BotFan n`. -/
def botFanTop (n : ℕ) : Set (BotFan n) := range BotFan.lift

lemma botFan_coveringDimLe_zero (n : ℕ) :
    @CoveringDimLe 0 (BotFan n) (upperSetTop (BotFan n)) :=
  coveringDimLe_zero_of_bot

lemma botFan_relDimLe_zero (n : ℕ) (Q : Set (BotFan n)) :
    @RelDimLe 0 (BotFan n) (upperSetTop (BotFan n)) Q :=
  relDimLe_zero_of_bot Q

lemma botFan_relDimStarLe_zero (n : ℕ) (Q : Set (BotFan n)) :
    @RelDimStarLe 0 (BotFan n) (upperSetTop (BotFan n)) Q :=
  relDimStarLe_zero_of_bot Q

lemma isOpen_image_lift_botFan {n : ℕ} {W : Set (FanPoset n)}
    (hWo : @IsOpen (FanPoset n) (upperSetTop (FanPoset n)) W) :
    @IsOpen (BotFan n) (upperSetTop (BotFan n)) (BotFan.lift '' W) := by
  rintro _ ⟨x, hxW, rfl⟩ b (hbot | ⟨x', y, hx, rfl, hxy⟩)
  · cases hbot
  · cases hx
    exact ⟨y, hWo x hxW y hxy, rfl⟩

lemma isOpen_preimage_lift_botFan {n : ℕ} {U : Set (BotFan n)}
    (hUo : @IsOpen (BotFan n) (upperSetTop (BotFan n)) U) :
    @IsOpen (FanPoset n) (upperSetTop (FanPoset n)) (BotFan.lift ⁻¹' U) := by
  intro x hx y hxy
  exact hUo (BotFan.lift x) hx (BotFan.lift y) (Or.inr ⟨x, y, rfl, rfl, hxy⟩)

lemma botFan_refine_any (n r : ℕ) (U : Fin r → Set (BotFan n))
    (hUo : ∀ i, @IsOpen (BotFan n) (upperSetTop (BotFan n)) (U i)) :
    ∃ (m : ℕ) (V : Fin m → Set (BotFan n)),
      (∀ j, @IsOpen (BotFan n) (upperSetTop (BotFan n)) (V j) ∧ ∃ i, V j ⊆ U i) ∧
      (⋃ j, V j = ⋃ i, U i) ∧
      ∀ x : BotFan n, {j : Fin m | x ∈ V j}.ncard ≤ n + 1 := by
  let _ : TopologicalSpace (BotFan n) := upperSetTop (BotFan n)
  by_cases hbot : (BotFan.bot : BotFan n) ∈ ⋃ i, U i
  · obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp hbot
    have hUuniv : U i₀ = univ := by
      ext x
      simp only [mem_univ, iff_true]
      exact hUo i₀ BotFan.bot hi₀ x (Or.inl rfl)
    refine ⟨1, fun _ ↦ univ, fun _ ↦ ⟨isOpen_univ, i₀, by rw [hUuniv]⟩, ?_, fun x ↦ ?_⟩
    · ext x
      simp only [mem_iUnion, mem_univ, exists_const, true_iff]
      exact ⟨i₀, by rw [hUuniv]; trivial⟩
    · calc {j : Fin 1 | x ∈ (fun _ : Fin 1 ↦ (univ : Set (BotFan n))) j}.ncard
          ≤ (univ : Set (Fin 1)).ncard := Set.ncard_le_ncard (subset_univ _)
        _ = 1 := by simp
        _ ≤ n + 1 := Nat.succ_le_succ (Nat.zero_le n)
  · obtain ⟨m, V, hVref, hVcov, hVord⟩ :=
      fanPoset_refine_any n r (fun i ↦ BotFan.lift ⁻¹' U i)
        (fun i ↦ isOpen_preimage_lift_botFan (hUo i))
    refine ⟨m, fun j ↦ BotFan.lift '' V j, ?_, ?_, ?_⟩
    · intro j
      obtain ⟨hVo, i, hsub⟩ := hVref j
      refine ⟨isOpen_image_lift_botFan hVo, i, ?_⟩
      rintro _ ⟨x, hx, rfl⟩
      exact hsub hx
    · ext z
      cases z with
      | bot =>
        simp only [mem_iUnion, mem_image, reduceCtorEq, and_false, exists_false, false_iff]
        exact fun h ↦ hbot (mem_iUnion.mpr h)
      | lift x =>
        have hmem : x ∈ ⋃ j, V j ↔ x ∈ ⋃ i, BotFan.lift ⁻¹' U i := by rw [hVcov]
        simp only [mem_iUnion, mem_image, BotFan.lift.injEq, exists_eq_right, mem_preimage]
          at hmem ⊢
        exact hmem
    · intro z
      cases z with
      | bot =>
        have hEmp : {j : Fin m | (BotFan.bot : BotFan n) ∈ BotFan.lift '' V j} = ∅ := by
          ext j; simp
        rw [hEmp, ncard_empty]
        exact Nat.zero_le _
      | lift x =>
        have hEq : {j : Fin m | BotFan.lift x ∈ BotFan.lift '' V j} =
            {j : Fin m | x ∈ V j} := by
          ext j
          simp only [mem_ofPred_eq, mem_image, BotFan.lift.injEq, exists_eq_right]
        rw [hEq]
        exact hVord x

lemma botFan_quasiCoveringDimLe (n : ℕ) :
    @QuasiCoveringDimLe n (BotFan n) (upperSetTop (BotFan n)) := by
  intro r U hUo _
  exact botFan_refine_any n r U hUo

lemma botFan_relRDimLe (n : ℕ) (Q : Set (BotFan n)) :
    @RelRDimLe n (BotFan n) (upperSetTop (BotFan n)) Q := by
  intro r U hUo hQcov
  obtain ⟨m, V, hVref, hVcov, hVord⟩ := botFan_refine_any n r U hUo
  exact ⟨m, V, hVref, hVcov.symm ▸ hQcov, hVord⟩

lemma botFan_canon_union_eq (n : ℕ) :
    (⋃ i : Fin (n + 1),
      (BotFan.lift '' {x : FanPoset n | FanPoset.min i ≤ x} : Set (BotFan n))) = botFanTop n := by
  ext z
  cases z with
  | bot => simp [botFanTop]
  | lift x =>
    simp only [mem_iUnion, mem_image, BotFan.lift.injEq, exists_eq_right, botFanTop, mem_range,
      exists_apply_eq_apply, iff_true]
    cases x with
    | min i => exact ⟨i, Or.inl rfl⟩
    | top => exact ⟨0, Or.inr rfl⟩

lemma botFan_top_dense (n : ℕ) :
    @Dense (BotFan n) (upperSetTop (BotFan n)) (botFanTop n) := by
  let _ : TopologicalSpace (BotFan n) := upperSetTop (BotFan n)
  intro z
  rw [mem_closure_upperSetTop]
  cases z with
  | bot => exact ⟨BotFan.lift FanPoset.top, ⟨FanPoset.top, rfl⟩, Or.inl rfl⟩
  | lift x => exact ⟨BotFan.lift x, ⟨x, rfl⟩, le_rfl⟩

lemma botFan_not_quasiCoveringDimLe_pred {n : ℕ} (hn : 0 < n) :
    ¬ @QuasiCoveringDimLe (n - 1) (BotFan n) (upperSetTop (BotFan n)) := by
  let _ : TopologicalSpace (BotFan n) := upperSetTop (BotFan n)
  intro h
  let U : Fin (n + 1) → Set (BotFan n) :=
    fun i ↦ BotFan.lift '' {x : FanPoset n | FanPoset.min i ≤ x}
  have hUo : ∀ i, IsOpen (U i) := fun i ↦
    isOpen_image_lift_botFan (isOpen_Ici_upperSetTop (FanPoset.min i))
  have hUdense : Dense (⋃ i, U i) := by
    rw [botFan_canon_union_eq n]
    exact botFan_top_dense n
  obtain ⟨m, V, hVref, hVcov, hVord⟩ := h (n + 1) U hUo hUdense
  have hVref' : ∀ j, @IsOpen (FanPoset n) (upperSetTop (FanPoset n)) (BotFan.lift ⁻¹' V j) ∧
      ∃ i : Fin (n + 1), BotFan.lift ⁻¹' V j ⊆ {x : FanPoset n | FanPoset.min i ≤ x} := fun j ↦ by
    obtain ⟨hVo, i, hsub⟩ := hVref j
    refine ⟨isOpen_preimage_lift_botFan hVo, i, fun x hx ↦ ?_⟩
    have hmem : BotFan.lift x ∈ BotFan.lift '' {y : FanPoset n | FanPoset.min i ≤ y} := hsub hx
    rcases hmem with ⟨y, hy, hyx⟩
    cases hyx
    exact hy
  have hVcov' : fanMins n ⊆ ⋃ j, BotFan.lift ⁻¹' V j := by
    rintro _ ⟨i, rfl⟩
    have hmem : BotFan.lift (FanPoset.min i) ∈ ⋃ j, V j := by
      rw [hVcov, botFan_canon_union_eq n]
      exact ⟨FanPoset.min i, rfl⟩
    obtain ⟨j, hj⟩ := mem_iUnion.mp hmem
    exact mem_iUnion.mpr ⟨j, hj⟩
  have hge := fanPoset_order_ge n m (fun j ↦ BotFan.lift ⁻¹' V j) hVref' hVcov'
  have hle : {j : Fin m | (FanPoset.top : FanPoset n) ∈ BotFan.lift ⁻¹' V j}.ncard ≤
      (n - 1) + 1 := hVord (BotFan.lift FanPoset.top)
  omega

lemma botFan_not_relRDimLe_pred_top {n : ℕ} (hn : 0 < n) :
    ¬ @RelRDimLe (n - 1) (BotFan n) (upperSetTop (BotFan n)) (botFanTop n) := by
  let _ : TopologicalSpace (BotFan n) := upperSetTop (BotFan n)
  intro h
  let U : Fin (n + 1) → Set (BotFan n) :=
    fun i ↦ BotFan.lift '' {x : FanPoset n | FanPoset.min i ≤ x}
  have hUo : ∀ i, IsOpen (U i) := fun i ↦
    isOpen_image_lift_botFan (isOpen_Ici_upperSetTop (FanPoset.min i))
  have hQcov : botFanTop n ⊆ ⋃ i, U i := by rw [botFan_canon_union_eq n]
  obtain ⟨m, V, hVref, hVcov, hVord⟩ := h (n + 1) U hUo hQcov
  have hVref' : ∀ j, @IsOpen (FanPoset n) (upperSetTop (FanPoset n)) (BotFan.lift ⁻¹' V j) ∧
      ∃ i : Fin (n + 1), BotFan.lift ⁻¹' V j ⊆ {x : FanPoset n | FanPoset.min i ≤ x} := fun j ↦ by
    obtain ⟨hVo, i, hsub⟩ := hVref j
    refine ⟨isOpen_preimage_lift_botFan hVo, i, fun x hx ↦ ?_⟩
    have hmem : BotFan.lift x ∈ BotFan.lift '' {y : FanPoset n | FanPoset.min i ≤ y} := hsub hx
    rcases hmem with ⟨y, hy, hyx⟩
    cases hyx
    exact hy
  have hVcov' : fanMins n ⊆ ⋃ j, BotFan.lift ⁻¹' V j := by
    rintro _ ⟨i, rfl⟩
    have hmem : BotFan.lift (FanPoset.min i) ∈ ⋃ j, V j := hVcov ⟨FanPoset.min i, rfl⟩
    obtain ⟨j, hj⟩ := mem_iUnion.mp hmem
    exact mem_iUnion.mpr ⟨j, hj⟩
  have hge := fanPoset_order_ge n m (fun j ↦ BotFan.lift ⁻¹' V j) hVref' hVcov'
  have hle : {j : Fin m | (FanPoset.top : FanPoset n) ∈ BotFan.lift ⁻¹' V j}.ncard ≤
      (n - 1) + 1 := hVord (BotFan.lift FanPoset.top)
  omega

/-! #### 5.4 `SimplexPoset m`: nonempty subsets of `Fin (m + 1)` ordered by inclusion -/

/-- The face poset of the `m`-simplex: nonempty subsets of `Fin (m + 1)` ordered by inclusion.
Satisfies `Ind = m`, `ind ≤ m`, and `dim ≤ m`. -/
abbrev SimplexPoset (m : ℕ) : Type := {S : Finset (Fin (m + 1)) // S.Nonempty}

lemma simplexPoset_smallInductiveDimLe (m : ℕ) :
    @SmallInductiveDimLe m (SimplexPoset m) (upperSetTop (SimplexPoset m)) := by
  let r : SimplexPoset m → Fin (m + 1) := fun S ↦
    ⟨S.val.card - 1, by
      have hpos : 0 < S.val.card := Finset.card_pos.mpr S.property
      have hle : S.val.card ≤ m + 1 := by
        simpa using S.val.card_le_univ
      omega⟩
  refine smallInductiveDimLe_of_strictMono_fin r fun S₁ S₂ hlt ↦ ?_
  have hss : S₁.val ⊂ S₂.val := hlt
  have hcard : S₁.val.card < S₂.val.card := Finset.card_lt_card hss
  have hpos : 0 < S₁.val.card := Finset.card_pos.mpr S₁.property
  change S₁.val.card - 1 < S₂.val.card - 1
  omega

lemma simplexPoset_coveringDimLe (m : ℕ) :
    @CoveringDimLe m (SimplexPoset m) (upperSetTop (SimplexPoset m)) := by
  let _ : TopologicalSpace (SimplexPoset m) := upperSetTop (SimplexPoset m)
  intro r U hUo hUcov
  let V : Fin (m + 1) → Set (SimplexPoset m) := fun i ↦ {S : SimplexPoset m | i ∈ S.val}
  refine ⟨m + 1, V, ?_, ?_, ?_⟩
  · intro i
    have hVo : IsOpen (V i) := fun S₁ h₁ S₂ hle ↦ hle h₁
    have hmem : (⟨{i}, Finset.singleton_nonempty i⟩ : SimplexPoset m) ∈ ⋃ t, U t := by
      rw [hUcov]; trivial
    obtain ⟨t, ht⟩ := mem_iUnion.mp hmem
    refine ⟨hVo, t, fun S hSV ↦ ?_⟩
    exact hUo t ⟨{i}, Finset.singleton_nonempty i⟩ ht S (Finset.singleton_subset_iff.mpr hSV)
  · ext S
    simp only [mem_iUnion, mem_univ, iff_true]
    obtain ⟨i, hi⟩ := S.property
    exact ⟨i, hi⟩
  · intro S
    calc {i : Fin (m + 1) | S ∈ V i}.ncard
        ≤ (univ : Set (Fin (m + 1))).ncard := Set.ncard_le_ncard (subset_univ _)
      _ = m + 1 := by simp

/-- The faces of `SimplexPoset (m + 1)` not containing vertex `j₀` are order-isomorphic to
`SimplexPoset m`. -/
def simplexPosetOrderIsoAvoid (m : ℕ) (j₀ : Fin (m + 2)) :
    ↥{S : SimplexPoset (m + 1) | j₀ ∉ S.val} ≃o SimplexPoset m where
  toFun S :=
    ⟨Finset.univ.filter (fun i : Fin (m + 1) ↦ j₀.succAbove i ∈ S.val.val), by
      obtain ⟨k, hk⟩ := S.val.property
      have hkne : k ≠ j₀ := fun h ↦ S.property (h ▸ hk)
      obtain ⟨i, rfl⟩ := Fin.exists_succAbove_eq hkne
      exact ⟨i, Finset.mem_filter.mpr ⟨Finset.mem_univ i, hk⟩⟩⟩
  invFun T :=
    ⟨⟨T.val.map ⟨j₀.succAbove, j₀.succAbove_right_injective⟩,
        T.property.map⟩, by
      simp only [mem_ofPred_eq, Finset.mem_map, Function.Embedding.coeFn_mk, not_exists, not_and]
      intro i _
      exact j₀.succAbove_ne i⟩
  left_inv S := by
    apply Subtype.ext
    apply Subtype.ext
    ext k
    simp only [Finset.mem_map, Finset.mem_filter, Finset.mem_univ, true_and,
      Function.Embedding.coeFn_mk]
    constructor
    · rintro ⟨i, hi, rfl⟩; exact hi
    · intro hk
      have hkne : k ≠ j₀ := fun h ↦ S.property (h ▸ hk)
      obtain ⟨i, rfl⟩ := Fin.exists_succAbove_eq hkne
      exact ⟨i, hk, rfl⟩
  right_inv T := by
    apply Subtype.ext
    ext i
    simp
  map_rel_iff' := by
    intro S₁ S₂
    constructor
    · intro hsub k hk
      have hkne : k ≠ j₀ := fun h ↦ S₁.property (h ▸ hk)
      obtain ⟨i, rfl⟩ := Fin.exists_succAbove_eq hkne
      have hi : i ∈ Finset.univ.filter (fun i ↦ j₀.succAbove i ∈ S₁.val.val) :=
        Finset.mem_filter.mpr ⟨Finset.mem_univ i, hk⟩
      exact (Finset.mem_filter.mp (hsub hi)).2
    · intro hsub i hi
      exact Finset.mem_filter.mpr ⟨Finset.mem_univ i, hsub (Finset.mem_filter.mp hi).2⟩

lemma simplexPoset_largeInductiveDimLe :
    ∀ m : ℕ, @LargeInductiveDimLe m (SimplexPoset m) (upperSetTop (SimplexPoset m)) := by
  intro m
  induction m with
  | zero =>
    let _ : TopologicalSpace (SimplexPoset 0) := upperSetTop (SimplexPoset 0)
    have hsub : Subsingleton (SimplexPoset 0) := ⟨fun a b ↦ by
      apply Subtype.ext
      ext x
      have hx : x = 0 := Fin.eq_zero x
      subst hx
      obtain ⟨i, hi⟩ := a.property
      obtain ⟨j, hj⟩ := b.property
      rw [Fin.eq_zero i] at hi
      rw [Fin.eq_zero j] at hj
      exact ⟨fun _ ↦ hj, fun _ ↦ hi⟩⟩
    intro F U _ hUo hFU
    refine ⟨U, hUo, hFU, subset_rfl, ?_⟩
    ext x
    simp only [mem_empty_iff_false, iff_false]
    intro hxfr
    obtain ⟨⟨y, hyU, _⟩, hxnU⟩ := (mem_frontier_of_isOpen_upperSetTop hUo).mp hxfr
    exact hxnU (Subsingleton.elim x y ▸ hyU)
  | succ m ih =>
    let _ : TopologicalSpace (SimplexPoset (m + 1)) := upperSetTop (SimplexPoset (m + 1))
    intro F U hFc hUo hFU
    by_cases hF : F = ∅
    · subst hF
      exact ⟨∅, isOpen_empty, subset_rfl, empty_subset _,
        largeInductiveDimLe_of_isEmpty m ⟨fun y ↦ by simpa using y.property⟩⟩
    · obtain ⟨S₀, hS₀F⟩ := Set.ne_empty_iff_nonempty.mp hF
      obtain ⟨j₀, hj₀⟩ := S₀.property
      have hj₀F : (⟨{j₀}, Finset.singleton_nonempty j₀⟩ : SimplexPoset (m + 1)) ∈ F :=
        isClosed_iff_lower_upperSetTop.mp hFc S₀ hS₀F _ (Finset.singleton_subset_iff.mpr hj₀)
      let V : Set (SimplexPoset (m + 1)) := {X | ∃ S ∈ F, S ≤ X}
      have hVo : IsOpen V := by
        rintro _ ⟨S, hSF, hSX⟩ Y hXY
        exact ⟨S, hSF, hSX.trans hXY⟩
      have hFV : F ⊆ V := fun S hSF ↦ ⟨S, hSF, le_rfl⟩
      have hVU : V ⊆ U := by
        rintro X ⟨S, hSF, hSX⟩
        exact hUo S (hFU hSF) X hSX
      refine ⟨V, hVo, hFV, hVU, ?_⟩
      let K : Set (SimplexPoset (m + 1)) := {X | j₀ ∉ X.val}
      have hfrSubK : frontier V ⊆ K := by
        intro X hXfr hmem
        have hXV : X ∈ V := ⟨⟨{j₀}, Finset.singleton_nonempty j₀⟩, hj₀F,
          Finset.singleton_subset_iff.mpr hmem⟩
        exact ((mem_frontier_of_isOpen_upperSetTop hVo).mp hXfr).2 hXV
      have hKdim : LargeInductiveDimLe m ↥K := by
        rw [subtype_upperSetTop_eq K]
        exact @largeInductiveDimLe_of_homeomorph m ↥K (SimplexPoset m)
          (upperSetTop ↥K) (upperSetTop (SimplexPoset m))
          (homeomorphOfOrderIso (simplexPosetOrderIsoAvoid m j₀)) ih
      let M : Set ↥K := {x : ↥K | x.val ∈ frontier V}
      have hMc : IsClosed M := isClosed_frontier.preimage continuous_subtypeVal
      have hMdim : LargeInductiveDimLe m ↥M := largeInductiveDimLe_of_isClosed hMc hKdim
      let e : ↥(frontier V) ≃ₜ ↥M :=
        { toFun := fun a ↦ ⟨⟨a.val, hfrSubK a.property⟩, a.property⟩
          invFun := fun b ↦ ⟨b.val.val, b.property⟩
          left_inv := fun _ ↦ rfl
          right_inv := fun _ ↦ rfl
          continuous_toFun := (continuous_subtypeVal.subtype_mk _).subtype_mk _
          continuous_invFun := (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _ }
      exact largeInductiveDimLe_of_homeomorph e hMdim

lemma simplexPoset_not_largeInductiveDimLe_pred :
    ∀ m : ℕ, ¬ @LargeInductiveDimLe m (SimplexPoset (m + 1))
      (upperSetTop (SimplexPoset (m + 1))) := by
  intro m
  induction m with
  | zero =>
    let _ : TopologicalSpace (SimplexPoset 1) := upperSetTop (SimplexPoset 1)
    intro h0
    let s0 : SimplexPoset 1 := ⟨{0}, Finset.singleton_nonempty 0⟩
    let F : Set (SimplexPoset 1) := {s0}
    let U : Set (SimplexPoset 1) := {S | (0 : Fin 2) ∈ S.val}
    have hFc : IsClosed F := by
      rw [isClosed_iff_lower_upperSetTop]
      rintro _ rfl S hle
      apply Subtype.ext
      apply Finset.Subset.antisymm hle
      obtain ⟨i, hi⟩ := S.property
      have : i = 0 := Finset.mem_singleton.mp (hle hi)
      exact Finset.singleton_subset_iff.mpr (this ▸ hi)
    have hUo : IsOpen U := fun _ h₁ _ hle ↦ hle h₁
    have hFU : F ⊆ U := singleton_subset_iff.mpr (Finset.mem_singleton_self 0)
    obtain ⟨V, hVo, hFV, hVU, hfr⟩ := h0 F U hFc hUo hFU
    have hVEq : V = U := by
      apply subset_antisymm hVU
      intro S hSU
      exact hVo s0 (hFV rfl) S (Finset.singleton_subset_iff.mpr hSU)
    let s1 : SimplexPoset 1 := ⟨{1}, Finset.singleton_nonempty 1⟩
    have hs1fr : s1 ∈ frontier V := by
      rw [mem_frontier_of_isOpen_upperSetTop hVo, hVEq]
      refine ⟨⟨⟨{0, 1}, Finset.insert_nonempty 0 {1}⟩, by simp [U], ?_⟩, ?_⟩
      · intro x hx
        simp only [s1, Finset.mem_singleton] at hx
        simp [hx]
      · simp only [U, s1, mem_ofPred_eq, Finset.mem_singleton]
        decide
    rw [hfr] at hs1fr
    exact hs1fr
  | succ m ih =>
    let _ : TopologicalSpace (SimplexPoset (m + 2)) := upperSetTop (SimplexPoset (m + 2))
    intro hsucc
    let s0 : SimplexPoset (m + 2) := ⟨{0}, Finset.singleton_nonempty 0⟩
    let F : Set (SimplexPoset (m + 2)) := {s0}
    let U : Set (SimplexPoset (m + 2)) := {S | (0 : Fin (m + 3)) ∈ S.val}
    have hFc : IsClosed F := by
      rw [isClosed_iff_lower_upperSetTop]
      rintro _ rfl S hle
      apply Subtype.ext
      apply Finset.Subset.antisymm hle
      obtain ⟨i, hi⟩ := S.property
      have : i = 0 := Finset.mem_singleton.mp (hle hi)
      exact Finset.singleton_subset_iff.mpr (this ▸ hi)
    have hUo : IsOpen U := fun _ h₁ _ hle ↦ hle h₁
    have hFU : F ⊆ U := singleton_subset_iff.mpr (Finset.mem_singleton_self 0)
    obtain ⟨V, hVo, hFV, hVU, hfr⟩ := hsucc F U hFc hUo hFU
    have hVEq : V = U := by
      apply subset_antisymm hVU
      intro S hSU
      exact hVo s0 (hFV rfl) S (Finset.singleton_subset_iff.mpr hSU)
    have hfrEq : frontier V = {S : SimplexPoset (m + 2) | (0 : Fin (m + 3)) ∉ S.val} := by
      ext S
      rw [mem_frontier_of_isOpen_upperSetTop hVo, hVEq]
      simp only [U, mem_ofPred_eq]
      constructor
      · exact fun h ↦ h.2
      · intro hnot
        refine ⟨⟨⟨insert 0 S.val, Finset.insert_nonempty 0 S.val⟩,
          Finset.mem_insert_self 0 S.val, Finset.subset_insert 0 S.val⟩, hnot⟩
    have hfr' : @LargeInductiveDimLe m ↥(frontier V) (upperSetTop ↥(frontier V)) := by
      rwa [← subtype_upperSetTop_eq (frontier V)]
    have he1 : ↥{S : SimplexPoset (m + 2) | (0 : Fin (m + 3)) ∉ S.val} ≃o ↥(frontier V) :=
      { toFun := fun S ↦ ⟨S.val, by rw [hfrEq]; exact S.property⟩
        invFun := fun S ↦ ⟨S.val, by
          let X : SimplexPoset (m + 2) := S.val
          have hX : X ∈ frontier V := S.property
          rw [hfrEq] at hX
          exact hX⟩
        left_inv := fun _ ↦ rfl
        right_inv := fun _ ↦ rfl
        map_rel_iff' := Iff.rfl }
    have he : SimplexPoset (m + 1) ≃o ↥(frontier V) :=
      (simplexPosetOrderIsoAvoid (m + 1) 0).symm.trans he1
    exact ih (@largeInductiveDimLe_of_homeomorph m (SimplexPoset (m + 1)) ↥(frontier V)
      (upperSetTop (SimplexPoset (m + 1))) (upperSetTop ↥(frontier V))
      (homeomorphOfOrderIso he) hfr')

end TopologyByExample.OpenProblems.Solutions.AlexandroffDimensions
