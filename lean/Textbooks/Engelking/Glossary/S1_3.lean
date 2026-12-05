module

public import Mathlib
public import Engelking.Glossary.S1_1
public import Engelking.Glossary.S1_2

@[expose] public section

/-!
# Glossary for Engelking, Section 1.3 (Boundary, derived set, dense sets, Borel sets)

Conventions as in `S1_1`.  Item ids refer to `items/1.3.json`.

Summary of choices:
* boundary `Fr A` is Mathlib's `frontier A`;
* dense is Mathlib's `Dense`;
* accumulation point / derived set are redefined (`IsAccPt`, `derived`) in Engelking's wording
  `x ∈ closure (A \ {x})`, with bridges to Mathlib's `AccPt`/`derivedSet`;
* co-dense / nowhere dense / dense in itself / density / separable are defined as in the book,
  with bridges to `IsNowhereDense`, `SeparableSpace`;
* Borel sets: the least family satisfying (BS1)-(BS3), bridged to `MeasurableSet[borel X]`;
* `F_σ` is new (`IsFsigma`), `G_δ` is Mathlib's `IsGδ` with a sequence-form bridge.
-/

open Set Filter Topology TopologicalSpace

namespace Engelking

universe u

variable {X : Type u} [TopologicalSpace X]

/-! ### Boundary -/

section Boundary

/-- Engelking 1.3.D.boundary: the boundary `Fr A` is Mathlib's `frontier A`.  Both formulas of the
book are available as `frontier_eq_closure_inter_closure` (`closure s ∩ closure sᶜ`) and
`self_diff_frontier`/`closure_diff_interior` (`closure s \ interior s`). -/
theorem fr_eq_closure_inter_closure_compl (A : Set X) :
    frontier A = closure A ∩ closure (univ \ A) := by
  rw [frontier_eq_closure_inter_closure, compl_eq_univ_sdiff]

/-- Engelking 1.3.D.boundary: `Fr A = closure A \ Int A`. -/
theorem fr_eq_closure_diff_interior (A : Set X) : frontier A = closure A \ interior A := rfl

/-- Engelking 1.3.1 (neighbourhood form, in Engelking's sense of open neighbourhood):
`x ∈ Fr A` iff every neighbourhood of `x` meets both `A` and its complement. -/
theorem mem_frontier_iff_forall_isNbhd {x : X} {A : Set X} :
    x ∈ frontier A ↔ ∀ U, IsNbhd x U → (U ∩ A).Nonempty ∧ (U \ A).Nonempty := by
  rw [frontier_eq_closure_inter_closure, mem_inter_iff, mem_closure_iff_forall_isNbhd,
    mem_closure_iff_forall_isNbhd]
  constructor
  · rintro ⟨h1, h2⟩ U hU
    exact ⟨h1 U hU, by simpa [sdiff_eq] using h2 U hU⟩
  · intro h
    exact ⟨fun U hU => (h U hU).1, fun U hU => by simpa [sdiff_eq] using (h U hU).2⟩

end Boundary

/-! ### Accumulation points and the derived set -/

section Derived

/-- Engelking 1.3.D.accumulation-point: `x` is an *accumulation point* of `A` iff
`x ∈ closure (A \ {x})`. -/
def IsAccPt (x : X) (A : Set X) : Prop := x ∈ closure (A \ {x})

/-- Engelking 1.3.D.accumulation-point: the *derived set* `A^d` of `A`, the set of all accumulation
points of `A`. -/
def derived (A : Set X) : Set X := {x | IsAccPt x A}

/-- Engelking 1.3.D.accumulation-point: membership unfolding for the derived set. -/
theorem mem_derived_iff {x : X} {A : Set X} : x ∈ derived A ↔ x ∈ closure (A \ {x}) := Iff.rfl

/-- Engelking 1.3.D.accumulation-point (bridge): Engelking's derived set is Mathlib's `derivedSet`. -/
theorem derived_eq_derivedSet (A : Set X) : derived A = derivedSet A := by
  ext x
  rw [mem_derived_iff, mem_derivedSet, mem_closure_iff_nhds, accPt_iff_nhds]
  constructor
  · intro h U hU
    obtain ⟨y, hy1, hy2⟩ := h U hU
    exact ⟨y, ⟨hy1, hy2.1⟩, hy2.2⟩
  · intro h U hU
    obtain ⟨y, ⟨hy1, hy2⟩, hy3⟩ := h U hU
    exact ⟨y, hy1, hy2, hy3⟩

/-- Engelking 1.3.D.accumulation-point (bridge, pointwise): `IsAccPt x A ↔ AccPt x (𝓟 A)`. -/
theorem isAccPt_iff_accPt {x : X} {A : Set X} : IsAccPt x A ↔ AccPt x (𝓟 A) := by
  have := congrArg (x ∈ ·) (derived_eq_derivedSet A)
  simpa [derived, IsAccPt] using this

/-- Engelking 1.3.D.accumulation-point: `x` is an *isolated point of the set `A`* iff
`x ∈ A \ A^d`. -/
def IsIsolatedPointOf (x : X) (A : Set X) : Prop := x ∈ A \ derived A

/-- Engelking 1.3.D.accumulation-point / 1.3.D.isolated-point-space: an *isolated point of the space
`X*` is an isolated point of the set `X` (i.e. of `univ`). -/
def IsIsolatedPoint (x : X) : Prop := IsIsolatedPointOf x (univ : Set X)

/-- Engelking 1.3.D.isolated-point-space: `x` is an isolated point of the space iff `{x}` is open. -/
theorem isIsolatedPoint_iff_isOpen_singleton {x : X} : IsIsolatedPoint x ↔ IsOpen ({x} : Set X) := by
  unfold IsIsolatedPoint IsIsolatedPointOf
  simp only [Set.mem_sdiff, mem_univ, true_and, mem_derived_iff]
  constructor
  · intro h
    rw [← isClosed_compl_iff]
    refine isClosed_of_closure_subset fun y hy hyx => ?_
    have hyx' : y = x := hyx
    subst hyx'
    exact h (by simpa [compl_eq_univ_sdiff] using hy)
  · intro h hx
    have hc : IsClosed ({x}ᶜ : Set X) := h.isClosed_compl
    rw [← compl_eq_univ_sdiff, hc.closure_eq] at hx
    exact hx rfl

/-- Engelking 1.3.3 (bridge to open neighbourhoods): `x ∈ A^d` iff every neighbourhood of `x`
contains a point of `A` distinct from `x`. -/
theorem mem_derived_iff_forall_isNbhd {x : X} {A : Set X} :
    x ∈ derived A ↔ ∀ U, IsNbhd x U → ∃ y ∈ U ∩ A, y ≠ x := by
  rw [mem_derived_iff, mem_closure_iff_forall_isNbhd]
  constructor
  · intro h U hU
    obtain ⟨y, hy1, hy2, hy3⟩ := h U hU
    exact ⟨y, ⟨hy1, hy2⟩, hy3⟩
  · intro h U hU
    obtain ⟨y, ⟨hy1, hy2⟩, hy3⟩ := h U hU
    exact ⟨y, hy1, hy2, hy3⟩

/-- Engelking 1.3.ex.C: the `n`-th derived set `A^{(n)}` (`n ≥ 1`): `A^{(1)} = A^d` and
`A^{(n)} = (A^{(n-1)})^d`.  Implemented as `derivedN n A` with `derivedN 0 A = A`, so that
`derivedN 1 A = derived A`, and `derivedN (n+1) A = derived (derivedN n A)`. -/
def derivedN : ℕ → Set X → Set X
  | 0, A => A
  | n + 1, A => derived (derivedN n A)

/-- Engelking 1.3.ex.C: `A^{(1)} = A^d`. -/
@[simp] theorem derivedN_one (A : Set X) : derivedN 1 A = derived A := rfl

/-- Engelking 1.3.ex.C: `A^{(n+1)} = (A^{(n)})^d`. -/
@[simp] theorem derivedN_succ (n : ℕ) (A : Set X) : derivedN (n + 1) A = derived (derivedN n A) :=
  rfl

end Derived

/-! ### Dense, co-dense, nowhere dense, dense in itself -/

section Dense

/-- Engelking 1.3.D.dense: `A` is *dense in `X`* iff `closure A = X`; this is Mathlib's `Dense A`
(definitionally `∀ x, x ∈ closure A`). -/
theorem dense_iff_closure_eq_univ' {A : Set X} : Dense A ↔ closure A = univ :=
  dense_iff_closure_eq

/-- Engelking 1.3.D.co-dense: `A` is *co-dense* iff `X \ A` is dense. -/
def CoDense (A : Set X) : Prop := Dense (univ \ A)

/-- Engelking 1.3.D.co-dense (bridge): `CoDense A ↔ Dense Aᶜ`, and `↔ interior A = ∅`. -/
theorem coDense_iff_dense_compl {A : Set X} : CoDense A ↔ Dense Aᶜ := by
  rw [CoDense, ← compl_eq_univ_sdiff]

/-- Engelking 1.3.D.co-dense (bridge): `A` is co-dense iff it has empty interior. -/
theorem coDense_iff_interior_eq_empty {A : Set X} : CoDense A ↔ interior A = ∅ := by
  rw [coDense_iff_dense_compl, interior_eq_empty_iff_dense_compl]

/-- Engelking 1.3.D.nowhere-dense: `A` is *nowhere dense* iff `closure A` is co-dense. -/
def NowhereDense (A : Set X) : Prop := CoDense (closure A)

/-- Engelking 1.3.D.nowhere-dense (bridge): Engelking's nowhere dense is Mathlib's
`IsNowhereDense` (`interior (closure A) = ∅`). -/
theorem nowhereDense_iff_isNowhereDense {A : Set X} : NowhereDense A ↔ IsNowhereDense A := by
  rw [NowhereDense, coDense_iff_interior_eq_empty]
  rfl

/-- Engelking 1.3.D.dense-in-itself: `A` is *dense in itself* iff `A ⊆ A^d`. -/
def DenseInItself (A : Set X) : Prop := A ⊆ derived A

/-- Engelking 1.3.D.dense-in-itself (bridge): `A` is dense in itself iff `A` has no isolated
points (as a set). -/
theorem denseInItself_iff_forall_not_isIsolatedPointOf {A : Set X} :
    DenseInItself A ↔ ∀ x, ¬ IsIsolatedPointOf x A := by
  constructor
  · intro h x hx
    exact hx.2 (h hx.1)
  · intro h x hx
    by_contra hd
    exact h x ⟨hx, hd⟩

end Dense

/-! ### Density and separability -/

section Density

/-- Engelking 1.3.D.density-separable: the *density* `d(X)`, the least cardinality of a dense
subset of `X`. -/
noncomputable def density (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  sInf {κ | ∃ A : Set X, Dense A ∧ κ = Cardinal.mk A}

/-- Engelking 1.3.D.density-separable: the density is attained by some dense set. -/
theorem exists_dense_mk_eq_density : ∃ A : Set X, Dense A ∧ Cardinal.mk A = density X := by
  have h : density X ∈ {κ | ∃ A : Set X, Dense A ∧ κ = Cardinal.mk A} :=
    csInf_mem ⟨_, univ, dense_univ, rfl⟩
  obtain ⟨A, hA, e⟩ := h
  exact ⟨A, hA, e.symm⟩

/-- Engelking 1.3.D.density-separable: `d(X) ≤ |A|` for every dense `A`. -/
theorem density_le_mk {A : Set X} (hA : Dense A) : density X ≤ Cardinal.mk A :=
  csInf_le' ⟨A, hA, rfl⟩

/-- Engelking 1.3.D.density-separable: `d(X) ≤ m` iff some dense set has cardinality at most `m`. -/
theorem density_le_iff {m : Cardinal.{u}} :
    density X ≤ m ↔ ∃ A : Set X, Dense A ∧ Cardinal.mk A ≤ m := by
  constructor
  · intro h
    obtain ⟨A, hA, e⟩ := exists_dense_mk_eq_density (X := X)
    exact ⟨A, hA, e ▸ h⟩
  · rintro ⟨A, hA, h⟩
    exact (density_le_mk hA).trans h

/-- Engelking 1.3.D.density-separable: `X` is *separable* iff `d(X) ≤ ℵ₀`. -/
def Separable (X : Type u) [TopologicalSpace X] : Prop := density X ≤ Cardinal.aleph0

/-- Engelking 1.3.D.density-separable (bridge): Engelking's separability is Mathlib's
`SeparableSpace`. -/
theorem separable_iff : Separable X ↔ SeparableSpace X := by
  rw [Separable, density_le_iff, separableSpace_iff]
  constructor
  · rintro ⟨A, hA, h⟩
    exact ⟨A, Cardinal.mk_le_aleph0_iff.1 h, hA⟩
  · rintro ⟨A, hA, h⟩
    exact ⟨A, h, Cardinal.mk_le_aleph0_iff.2 hA⟩

end Density

/-! ### Borel sets -/

section Borel

/-- Engelking 1.3.D.BS1-BS3: the three conditions on a family `S` of subsets of `X`:
(BS1) `S` contains all open sets, (BS2) `S` is closed under complements,
(BS3) `S` is closed under countable unions (sequences `A₀, A₁, …`; the book indexes from 1). -/
structure BSConditions (S : Set (Set X)) : Prop where
  /-- (BS1) -/
  bs1 : ∀ U : Set X, IsOpen U → U ∈ S
  /-- (BS2) -/
  bs2 : ∀ A : Set X, A ∈ S → univ \ A ∈ S
  /-- (BS3) -/
  bs3 : ∀ A : ℕ → Set X, (∀ i, A i ∈ S) → (⋃ i, A i) ∈ S

/-- Engelking 1.3.D.BS1'-BS3': the primed conditions: (BS1') `S` contains all closed sets,
(BS2) as before, (BS3') `S` is closed under countable intersections. -/
structure BSConditions' (S : Set (Set X)) : Prop where
  /-- (BS1') -/
  bs1' : ∀ F : Set X, IsClosed F → F ∈ S
  /-- (BS2) -/
  bs2 : ∀ A : Set X, A ∈ S → univ \ A ∈ S
  /-- (BS3') -/
  bs3' : ∀ A : ℕ → Set X, (∀ i, A i ∈ S) → (⋂ i, A i) ∈ S

/-- Engelking 1.3.D.BS-replacements: the unprimed and primed conditions are equivalent. -/
theorem bsConditions_iff (S : Set (Set X)) : BSConditions S ↔ BSConditions' S := by
  constructor
  · intro h
    refine ⟨fun F hF => ?_, h.bs2, fun A hA => ?_⟩
    · have := h.bs2 _ (h.bs1 _ hF.isOpen_compl)
      simpa [compl_eq_univ_sdiff] using this
    · have := h.bs2 _ (h.bs3 (fun i => univ \ A i) fun i => h.bs2 _ (hA i))
      simpa [sdiff_iUnion, Set.sdiff_sdiff_cancel_left (subset_univ _)] using this
  · intro h
    refine ⟨fun U hU => ?_, h.bs2, fun A hA => ?_⟩
    · have := h.bs2 _ (h.bs1' _ hU.isClosed_compl)
      simpa [compl_eq_univ_sdiff] using this
    · have := h.bs2 _ (h.bs3' (fun i => univ \ A i) fun i => h.bs2 _ (hA i))
      simpa [sdiff_iInter, Set.sdiff_sdiff_cancel_left (subset_univ _)] using this

/-- Engelking 1.3.D.borel-sets: the family of *Borel sets* of `X`, the smallest family satisfying
(BS1)-(BS3), concretely the intersection of all such families (1.3.D.borel-well-defined). -/
def borelSets (X : Type u) [TopologicalSpace X] : Set (Set X) :=
  ⋂₀ {S | BSConditions S}

/-- Engelking 1.3.D.borel-sets: `A` is a Borel set. -/
def IsBorel (A : Set X) : Prop := A ∈ borelSets X

/-- Engelking 1.3.D.borel-well-defined: the Borel sets satisfy (BS1)-(BS3). -/
theorem bsConditions_borelSets : BSConditions (borelSets X) :=
  ⟨fun U hU _S hS => hS.bs1 U hU, fun A hA S hS => hS.bs2 A (hA S hS),
    fun A hA S hS => hS.bs3 A fun i => hA i S hS⟩

/-- Engelking 1.3.D.borel-sets, 1.3.D.borel-well-defined: the Borel sets form the *smallest*
family satisfying (BS1)-(BS3). -/
theorem borelSets_subset {S : Set (Set X)} (hS : BSConditions S) : borelSets X ⊆ S :=
  fun _ hA => hA S hS

/-- Engelking 1.3.D.BS-replacements: the Borel sets are also the smallest family satisfying the
primed conditions. -/
theorem borelSets_eq_sInter' : borelSets X = ⋂₀ {S | BSConditions' S} := by
  unfold borelSets
  congr 1
  ext S
  exact bsConditions_iff S

/-- Engelking 1.3.D.BS-replacements: the Borel sets satisfy (BS1')-(BS3'). -/
theorem bsConditions'_borelSets : BSConditions' (borelSets X) :=
  (bsConditions_iff _).1 bsConditions_borelSets

/-- Engelking 1.3.D.borel-sets (bridge): Borel sets are exactly the measurable sets of Mathlib's
`borel X` σ-algebra (usable as `MeasurableSet[borel X]`, or `MeasurableSet` when `[BorelSpace X]`). -/
theorem isBorel_iff_measurableSet {A : Set X} :
    IsBorel A ↔ @MeasurableSet X (borel X) A := by
  let : MeasurableSpace X := borel X
  constructor
  · intro h
    refine h {S | MeasurableSet S} ⟨fun U hU => ?_, fun A hA => ?_, fun A hA => ?_⟩
    · exact MeasurableSpace.measurableSet_generateFrom hU
    · exact (hA.compl : @MeasurableSet X (borel X) Aᶜ) |>.congr (by simp [compl_eq_univ_sdiff])
    · exact MeasurableSet.iUnion (f := A) hA
  · intro h
    induction h with
    | basic u hu => exact bsConditions_borelSets.bs1 u hu
    | empty => exact bsConditions_borelSets.bs1 _ isOpen_empty
    | compl t _ ih => simpa [IsBorel, compl_eq_univ_sdiff] using bsConditions_borelSets.bs2 t ih
    | iUnion f _ ih => exact bsConditions_borelSets.bs3 f ih

end Borel

/-! ### F_σ and G_δ -/

section FsigmaGdelta

/-- Engelking 1.3.D.F-sigma-G-delta: an *`F_σ`-set* is a countable union of closed sets
(sequences `F₀, F₁, …`). -/
def IsFsigma (A : Set X) : Prop := ∃ F : ℕ → Set X, (∀ n, IsClosed (F n)) ∧ A = ⋃ n, F n

/-- Engelking 1.3.D.F-sigma-G-delta: a *`G_δ`-set* is a countable intersection of open sets.
This is Mathlib's `IsGδ`; the sequence form is this bridge lemma. -/
theorem isGδ_iff_exists_seq {A : Set X} : IsGδ A ↔ ∃ U : ℕ → Set X, (∀ n, IsOpen (U n)) ∧ A = ⋂ n, U n :=
  isGδ_iff_eq_iInter_nat

/-- Engelking 1.3.D.complement-F-G: `A` is `F_σ` iff its complement is `G_δ`. -/
theorem isFsigma_iff_isGδ_compl {A : Set X} : IsFsigma A ↔ IsGδ Aᶜ := by
  rw [isGδ_iff_exists_seq]
  constructor
  · rintro ⟨F, hF, rfl⟩
    exact ⟨fun n => (F n)ᶜ, fun n => (hF n).isOpen_compl, by simp⟩
  · rintro ⟨U, hU, h⟩
    refine ⟨fun n => (U n)ᶜ, fun n => (hU n).isClosed_compl, ?_⟩
    rw [← compl_iInter, ← h, compl_compl]

/-- Engelking 1.3.D.complement-F-G: `A` is `G_δ` iff its complement is `F_σ`. -/
theorem isGδ_iff_isFsigma_compl {A : Set X} : IsGδ A ↔ IsFsigma Aᶜ := by
  rw [isFsigma_iff_isGδ_compl, compl_compl]

/-- Engelking 1.3.D.F-sigma-G-delta: closed sets are `F_σ`. -/
theorem IsClosed.isFsigma {A : Set X} (h : IsClosed A) : IsFsigma A :=
  ⟨fun _ => A, fun _ => h, (iUnion_const A).symm⟩

/-- Engelking 1.3.D.F-sigma-G-delta: every `F_σ` set is Borel. -/
theorem IsFsigma.isBorel {A : Set X} (h : IsFsigma A) : IsBorel A := by
  obtain ⟨F, hF, rfl⟩ := h
  exact bsConditions_borelSets.bs3 F fun n => bsConditions'_borelSets.bs1' _ (hF n)

/-- Engelking 1.3.D.F-sigma-G-delta: every `G_δ` set is Borel. -/
theorem IsGδ.isBorel {A : Set X} (h : IsGδ A) : IsBorel A := by
  obtain ⟨U, hU, rfl⟩ := isGδ_iff_exists_seq.1 h
  exact bsConditions'_borelSets.bs3' U fun n => bsConditions_borelSets.bs1 _ (hU n)

end FsigmaGdelta

/-! ### Subsets of the Niemytzki plane used in Example 1.3.9 -/

section NiemytzkiParts

/-- Engelking 1.3.9 (and 1.2.4): the line `L₁ = {(a, 0)}` of the Niemytzki plane. -/
def niemytzkiL1 : Set NiemytzkiPlane := {z | z.1.2 = 0}

/-- Engelking 1.3.9 (and 1.2.4): `L₂ = L \ L₁`, the open half-plane `b > 0` of the Niemytzki plane. -/
def niemytzkiL2 : Set NiemytzkiPlane := {z | 0 < z.1.2}

end NiemytzkiParts

end Engelking

end
