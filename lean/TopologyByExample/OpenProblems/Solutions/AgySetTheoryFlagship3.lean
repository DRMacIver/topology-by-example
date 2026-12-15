/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.FrontierMined.Questions
public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.OpenProblems.SetTheoreticFlagship
public import TopologyByExample.Spaces.BoxRealPower
public import TopologyByExample.Theorems.FullNormalCountableParacompact
public import TopologyByExample.Theorems.FullNormality

/-!
# Box Product Covering and Normality Resolutions under CH (Batch 3)

This module resolves nine open problems on countable box products `□ℝ^ω` and `□(ω+1)^ω` from
M. E. Rudin's 1972 Continuum Hypothesis theorem (`BoxRealPower.paracompact_of_ch`), paired with
`TopologyByExample.Forcing.chIndependentOfZFC`:

1. `TBE-OP-0095` (`RealBoxProductParacompact`, `consistent` under CH): direct from
   `BoxRealPower.paracompact_of_ch`.
2. `TBE-OP-0062` (`RealBoxProductNormal`, `consistent` under CH): paracompact Hausdorff implies
   normal.
3. `TBE-OP-4880` (`RealBoxProductFullyNormal`, `consistent` under CH): normal paracompact implies
   fully `T₄`.
4. `TBE-OP-4943` (`BoxRealPowerCountablyParacompact`, `consistent` under CH): fully `T₄` implies
   countably paracompact.
5. `TBE-OP-4881` (`RealBoxProductCountablyMetacompact`, `consistent` under CH): countably
   paracompact implies countably metacompact.
6. `TBE-OP-4942` (`BoxRealPowerMetacompact`, `consistent` under CH): paracompact implies
   metacompact (locally finite refinements are point-finite).
7. `TBE-OP-0037` (`BoxOmegaPlusOneOmegaParacompact`, `consistent` under CH): `OnePoint ℕ` embeds
   as a closed subspace `{0} ∪ {1 / (n + 1)}` of `ℝ`, inducing a closed embedding of `□(ω+1)^ω`
   into `□ℝ^ω`, and paracompactness passes to closed subspaces.
8. `TBE-OP-0125` (`BoxOmegaPlusOneOmegaNormalZfc`, `consistent` under CH): paracompact Hausdorff
   implies normal.
9. `TBE-OP-0358` (`RudinVaughanBoxOmegaPlusOneOmegaNormal`, `equivalent` to `TBE-OP-0125`):
   definitionally identical statement.

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.AgySetTheoryFlagship3

open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.SetTheoreticFlagship
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.EncyclopediaAndHandbook
open TopologyByExample.OpenProblems.Opit1SetTheoretic

private theorem t2Space_boxRealPower : T2Space BoxRealPower.Space := by
  refine ⟨fun x y hxy => ?_⟩
  have hcoord : ∃ n : ℕ, x.coord n ≠ y.coord n := by
    by_contra h
    push Not at h
    exact hxy (BoxRealPower.Space.ext (funext h))
  obtain ⟨n, hn⟩ := hcoord
  obtain ⟨U, V, hUo, hVo, hxU, hyV, hUV⟩ := t2_separation hn
  exact ⟨(fun z : BoxRealPower.Space => z.coord n) ⁻¹' U,
    (fun z : BoxRealPower.Space => z.coord n) ⁻¹' V,
    hUo.preimage (BoxRealPower.continuous_coord n),
    hVo.preimage (BoxRealPower.continuous_coord n),
    hxU, hyV, hUV.preimage _⟩

/-- Under CH, `□ℝ^ω` is paracompact (`TBE-OP-0095`, M. E. Rudin 1972). -/
theorem realBoxProductParacompact_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    RealBoxProductParacompact :=
  BoxRealPower.paracompact_of_ch hCH

/-- Under CH, `□ℝ^ω` is normal (`TBE-OP-0062`, M. E. Rudin 1972). -/
theorem realBoxProductNormal_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    RealBoxProductNormal := by
  have : ParacompactSpace BoxRealPower.Space := BoxRealPower.paracompact_of_ch hCH
  have : T2Space BoxRealPower.Space := t2Space_boxRealPower
  change NormalSpace BoxRealPower.Space
  infer_instance

/-- Under CH, `□ℝ^ω` is fully normal `T₁` (`TBE-OP-4880`, M. E. Rudin 1972). -/
theorem realBoxProductFullyNormal_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    RealBoxProductFullyNormal := by
  have : ParacompactSpace BoxRealPower.Space := BoxRealPower.paracompact_of_ch hCH
  have : T2Space BoxRealPower.Space := t2Space_boxRealPower
  have : NormalSpace BoxRealPower.Space := inferInstance
  exact ⟨fullyT4Space_of_normalSpace_of_paracompactSpace, inferInstance⟩

/-- Under CH, `□ℝ^ω` is countably paracompact (`TBE-OP-4943`, M. E. Rudin 1972). -/
theorem boxRealPowerCountablyParacompact_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    BoxRealPowerCountablyParacompact := by
  have : FullyT4Space BoxRealPower.Space := (realBoxProductFullyNormal_of_ch hCH).1
  exact FullyT4Space.countablyParacompactSpace

/-- Under CH, `□ℝ^ω` is countably metacompact (`TBE-OP-4881`, M. E. Rudin 1972). -/
theorem realBoxProductCountablyMetacompact_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    RealBoxProductCountablyMetacompact := by
  have : CountablyParacompactSpace BoxRealPower.Space :=
    boxRealPowerCountablyParacompact_of_ch hCH
  change CountablyMetacompactSpace BoxRealPower.Space
  infer_instance

/-- Under CH, `□ℝ^ω` is metacompact (`TBE-OP-4942`, M. E. Rudin 1972). -/
theorem boxRealPowerMetacompact_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    BoxRealPowerMetacompact := by
  have : ParacompactSpace BoxRealPower.Space := BoxRealPower.paracompact_of_ch hCH
  constructor
  intro U hUo hUcov
  obtain ⟨β, V, hVo, hVcov, hVlf, hVref⟩ :=
    ParacompactSpace.locallyFinite_refinement (↥U) (fun u : U => (u : Set BoxRealPower.Space))
      (fun u => hUo u u.property)
      (by simpa only [iUnion_subtype, sUnion_eq_biUnion] using hUcov)
  refine ⟨range V, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨b, rfl⟩; exact hVo b
  · rw [sUnion_range]; exact hVcov
  · intro x
    have hfin := hVlf.point_finite x
    have hsub : {W ∈ range V | x ∈ W} ⊆ V '' {b : β | x ∈ V b} := by
      rintro _ ⟨⟨b, rfl⟩, hxb⟩
      exact ⟨b, hxb, rfl⟩
    have hEq : {v : ↥(range V) | x ∈ (v : Set BoxRealPower.Space)} =
        Subtype.val ⁻¹' {W ∈ range V | x ∈ W} := by
      ext ⟨W, hW⟩
      simp only [mem_ofPred_eq, mem_preimage]
      exact ⟨fun hx => ⟨hW, hx⟩, fun h => h.2⟩
    rw [hEq]
    exact ((hfin.image V).subset hsub).preimage Subtype.val_injective.injOn
  · rintro _ ⟨b, rfl⟩
    obtain ⟨u, hu⟩ := hVref b
    exact ⟨u.val, u.property, hu⟩

/-! ### Closed embedding of `□(ω+1)^ω` into `□ℝ^ω` -/

/-- Closed embedding of `OnePoint ℕ` into `ℝ` sending `∞ ↦ 0` and `n ↦ 1 / (n + 1)`. -/
private def embOnePoint : OnePoint ℕ → ℝ
  | OnePoint.infty => 0
  | OnePoint.some n => 1 / ((n : ℝ) + 1)

private theorem injective_embOnePoint : Function.Injective embOnePoint := by
  intro x y h
  cases x with
  | infty =>
    cases y with
    | infty => rfl
    | coe n =>
      exfalso
      have hpos : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
      change (0 : ℝ) = 1 / ((n : ℝ) + 1) at h
      linarith
  | coe m =>
    cases y with
    | infty =>
      exfalso
      have hpos : (0 : ℝ) < 1 / ((m : ℝ) + 1) := by positivity
      change 1 / ((m : ℝ) + 1) = (0 : ℝ) at h
      linarith
    | coe n =>
      change 1 / ((m : ℝ) + 1) = 1 / ((n : ℝ) + 1) at h
      rw [one_div, one_div, inv_inj] at h
      have hnat : (m : ℝ) = (n : ℝ) := by linarith
      exact congrArg OnePoint.some (Nat.cast_injective hnat)

private theorem continuous_embOnePoint : Continuous embOnePoint := by
  rw [continuous_iff_continuousAt]
  intro x
  cases x with
  | infty =>
    change Filter.Tendsto embOnePoint (𝓝 (OnePoint.infty : OnePoint ℕ))
      (𝓝 (embOnePoint OnePoint.infty))
    rw [Metric.tendsto_nhds]
    intro ε hε
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
    let U : Set (OnePoint ℕ) := ({x : OnePoint ℕ | ∃ k < N, x = (k : OnePoint ℕ)})ᶜ
    have hinftyU : OnePoint.infty ∈ U := by
      rintro ⟨k, -, hk⟩
      exact OnePoint.infty_ne_coe k hk
    have hUopen : IsOpen U := by
      rw [OnePoint.isOpen_iff_of_mem hinftyU]
      have hpre : ((↑) : ℕ → OnePoint ℕ) ⁻¹' U = (Finset.range N : Set ℕ)ᶜ := by
        ext k
        simp only [mem_preimage, U, mem_compl_iff, mem_ofPred_eq, Finset.mem_coe, Finset.mem_range,
          OnePoint.coe_eq_coe]
        constructor
        · intro h hk
          exact h ⟨k, hk, rfl⟩
        · rintro h ⟨j, hj, rfl⟩
          exact h hj
      rw [hpre, compl_compl]
      exact ⟨isClosed_discrete _, (Finset.finite_toSet (Finset.range N)).isCompact⟩
    filter_upwards [hUopen.mem_nhds hinftyU] with y hy
    cases y with
    | infty => simpa [embOnePoint] using hε
    | coe k =>
      have hk : N ≤ k := by
        by_contra hlt
        exact hy ⟨k, not_le.mp hlt, rfl⟩
      have hle : (1 : ℝ) / ((k : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1) := by gcongr
      rw [Real.dist_eq]
      change |1 / ((k : ℝ) + 1) - 0| < ε
      rw [sub_zero, abs_of_pos (by positivity)]
      exact hle.trans_lt hN
  | coe n =>
    have hopen : IsOpen ({(n : OnePoint ℕ)} : Set (OnePoint ℕ)) := by
      have : ({(n : OnePoint ℕ)} : Set (OnePoint ℕ)) = ((↑) : ℕ → OnePoint ℕ) '' {n} := by
        ext y
        simp
      rw [this]
      exact OnePoint.isOpenEmbedding_coe.isOpenMap _ (isOpen_discrete {n})
    change Filter.Tendsto embOnePoint (𝓝 (n : OnePoint ℕ)) (𝓝 (embOnePoint (n : OnePoint ℕ)))
    rw [tendsto_nhds]
    intro s hso hsn
    exact Filter.mem_of_superset (hopen.mem_nhds rfl) (by rintro _ rfl; exact hsn)

private theorem isClosedEmbedding_embOnePoint : IsClosedEmbedding embOnePoint :=
  continuous_embOnePoint.isClosedEmbedding injective_embOnePoint

/-- The box product topology on `ℕ → OnePoint ℕ`. -/
private abbrev boxOmegaTop : TopologicalSpace (ℕ → OnePoint ℕ) :=
  generateFrom {S : Set (ℕ → OnePoint ℕ) |
    ∃ U : ℕ → Set (OnePoint ℕ), (∀ n, IsOpen (U n)) ∧ S = Set.pi univ U}

/-- Coordinatewise closed embedding of `□(ω+1)^ω` into `□ℝ^ω`. -/
private def embBox (f : ℕ → OnePoint ℕ) : BoxRealPower.Space :=
  ⟨fun n => embOnePoint (f n)⟩

private theorem isClosedEmbedding_embBox :
    @IsClosedEmbedding (ℕ → OnePoint ℕ) BoxRealPower.Space boxOmegaTop _ embBox := by
  let : TopologicalSpace (ℕ → OnePoint ℕ) := boxOmegaTop
  have hinj : Function.Injective embBox := fun f g h =>
    funext fun n => injective_embOnePoint (congrFun (congrArg BoxRealPower.Space.coord h) n)
  have hcont : Continuous embBox := by
    apply BoxRealPower.basis.continuous_iff.mpr
    rintro _ ⟨U, hUo, rfl⟩
    have hpre : embBox ⁻¹' BoxRealPower.box U =
        Set.pi univ (fun n => embOnePoint ⁻¹' U n) := by
      ext f
      change (∀ n, embOnePoint (f n) ∈ U n) ↔ ∀ i ∈ univ, embOnePoint (f i) ∈ U i
      simp
    rw [hpre]
    exact isOpen_generateFrom_of_mem
      ⟨fun n => embOnePoint ⁻¹' U n, fun n => (hUo n).preimage continuous_embOnePoint, rfl⟩
  have hind : IsInducing embBox := by
    refine ⟨le_antisymm hcont.le_induced ?_⟩
    refine le_generateFrom ?_
    rintro _ ⟨U, hUo, rfl⟩
    have hex : ∀ n, ∃ V : Set ℝ, IsOpen V ∧ embOnePoint ⁻¹' V = U n := fun n =>
      isOpen_induced_iff.mp (isClosedEmbedding_embOnePoint.isInducing.eq_induced ▸ hUo n)
    choose V hVo hVU using hex
    refine ⟨BoxRealPower.box V, BoxRealPower.isOpen_box hVo, ?_⟩
    ext f
    change (∀ n, embOnePoint (f n) ∈ V n) ↔ ∀ n ∈ univ, f n ∈ U n
    simp only [mem_univ, forall_true_left]
    refine forall_congr' fun n => ?_
    rw [← hVU n]
    rfl
  have hclosed : IsClosed (range embBox) := by
    have hrng : range embBox =
        ⋂ n : ℕ, (fun x : BoxRealPower.Space => x.coord n) ⁻¹' range embOnePoint := by
      ext x
      simp only [mem_range, mem_iInter, mem_preimage]
      constructor
      · rintro ⟨f, rfl⟩ n
        exact ⟨f n, rfl⟩
      · intro hx
        choose f hf using hx
        exact ⟨f, BoxRealPower.Space.ext (funext hf)⟩
    rw [hrng]
    exact isClosed_iInter fun n =>
      isClosedEmbedding_embOnePoint.isClosed_range.preimage (BoxRealPower.continuous_coord n)
  exact ⟨⟨hind, hinj⟩, hclosed⟩

private theorem paracompactSpace_of_isClosedEmbedding {X Y : Type}
    [TopologicalSpace X] [TopologicalSpace Y] [ParacompactSpace Y]
    {f : X → Y} (hf : IsClosedEmbedding f) : ParacompactSpace X := by
  classical
  constructor
  intro ι U hUo hUcov
  have hex : ∀ i, ∃ W : Set Y, IsOpen W ∧ f ⁻¹' W = U i := fun i =>
    isOpen_induced_iff.mp (hf.isInducing.eq_induced ▸ hUo i)
  choose W hWo hWU using hex
  let cov : Option ι → Set Y
    | none => (range f)ᶜ
    | some i => W i
  have hcov_open : ∀ o, IsOpen (cov o) := by
    rintro (_ | i)
    · exact hf.isClosed_range.isOpen_compl
    · exact hWo i
  have hcov_univ : ⋃ o, cov o = univ := by
    apply eq_univ_iff_forall.mpr
    intro y
    by_cases hy : y ∈ range f
    · obtain ⟨x, rfl⟩ := hy
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hUcov.symm ▸ mem_univ x)
      refine mem_iUnion.mpr ⟨some i, ?_⟩
      change x ∈ f ⁻¹' W i
      rw [hWU i]
      exact hi
    · exact mem_iUnion.mpr ⟨none, hy⟩
  obtain ⟨β, V, hVo, hVcov, hVlf, hVref⟩ :=
    ParacompactSpace.locallyFinite_refinement (Option ι) cov hcov_open hcov_univ
  let β' := {b : β // ∃ i : ι, V b ⊆ W i}
  refine ⟨β', fun b => f ⁻¹' V b.val, fun b => (hVo b.val).preimage hf.continuous, ?_, ?_, ?_⟩
  · apply eq_univ_iff_forall.mpr
    intro x
    obtain ⟨b, hb⟩ := mem_iUnion.mp (hVcov.symm ▸ mem_univ (f x))
    obtain ⟨o, ho⟩ := hVref b
    cases o with
    | none => exact (ho hb ⟨x, rfl⟩).elim
    | some i => exact mem_iUnion.mpr ⟨⟨b, i, ho⟩, hb⟩
  · intro x
    obtain ⟨N, hNnhds, hNfin⟩ := hVlf (f x)
    refine ⟨f ⁻¹' N, hf.continuous.continuousAt.preimage_mem_nhds hNnhds, ?_⟩
    have hsub : {b : β' | ((f ⁻¹' V b.val) ∩ (f ⁻¹' N)).Nonempty} ⊆
        Subtype.val ⁻¹' {b : β | (V b ∩ N).Nonempty} := by
      rintro b ⟨z, hzV, hzN⟩
      exact ⟨f z, hzV, hzN⟩
    exact (hNfin.preimage Subtype.val_injective.injOn).subset hsub
  · intro b
    obtain ⟨i, hi⟩ := b.property
    exact ⟨i, (preimage_mono hi).trans (hWU i).subset⟩

/-- Under CH, `□(ω+1)^ω` is paracompact (`TBE-OP-0037`, M. E. Rudin 1972). -/
theorem boxOmegaPlusOneOmegaParacompact_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    BoxOmegaPlusOneOmegaParacompact := by
  have : ParacompactSpace BoxRealPower.Space := BoxRealPower.paracompact_of_ch hCH
  exact @paracompactSpace_of_isClosedEmbedding _ _ boxOmegaTop _ _ _ isClosedEmbedding_embBox

/-- Under CH, `□(ω+1)^ω` is normal (`TBE-OP-0125`, M. E. Rudin 1972). -/
theorem boxOmegaPlusOneOmegaNormalZfc_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    BoxOmegaPlusOneOmegaNormalZfc := by
  let : TopologicalSpace (ℕ → OnePoint ℕ) := boxOmegaTop
  have : ParacompactSpace (ℕ → OnePoint ℕ) := boxOmegaPlusOneOmegaParacompact_of_ch hCH
  have : T2Space BoxRealPower.Space := t2Space_boxRealPower
  have : T2Space (ℕ → OnePoint ℕ) := isClosedEmbedding_embBox.isEmbedding.t2Space
  change NormalSpace (ℕ → OnePoint ℕ)
  infer_instance

/-- `RudinVaughanBoxOmegaPlusOneOmegaNormal` (`TBE-OP-0358`) is equivalent to
`BoxOmegaPlusOneOmegaNormalZfc` (`TBE-OP-0125`). -/
theorem rudinVaughanBoxOmegaPlusOneOmegaNormal_iff :
    RudinVaughanBoxOmegaPlusOneOmegaNormal ↔ BoxOmegaPlusOneOmegaNormalZfc :=
  Iff.rfl

end TopologyByExample.OpenProblems.Solutions.AgySetTheoryFlagship3
