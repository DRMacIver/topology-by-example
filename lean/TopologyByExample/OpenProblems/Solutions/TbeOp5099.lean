/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesKeller

/-!
# Solution to TBE-OP-5099

Resolves `HomeomorphismGroupsRowMUA3x086BihomogeneousAndHomeomorphismFixedPointPropH322326` in the
affirmative by constructing the countable-support `Σ`-product `SigmaCube` of `ℕ → Bool` copies of
the Hilbert cube `ℕ → unitInterval`.

* `SigmaCube` is a dense proper subspace of the compact Hausdorff product
  `(ℕ → Bool) → HilbertCube`, hence is `T2` (and `T0`) and non-compact.
* Coordinatewise application of Keller's theorem (`hilbertCube_bihomogeneous`) on the countable
  union of supports shows `SigmaCube` is bihomogeneous.
* Every continuous self-map `f : SigmaCube → SigmaCube` leaves invariant a closed subcube supported
  on a countably infinite coordinate set `Ainf`, which is homeomorphic to the Hilbert cube and
  therefore has the fixed-point property by Brouwer/Tychonoff (`fixedPointProperty_hilbertCube`).

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5099

open Set Filter Topology Function
open TopologyByExample.OpenProblems.FrontierMined

namespace SigmaHilbertCube

/-- Uncountable index type `ℕ → Bool` in `Type`. -/
abbrev Idx : Type := ℕ → Bool

/-- The Hilbert cube fiber `ℕ → unitInterval`. -/
abbrev Fiber : Type := ℕ → unitInterval

/-- Basepoint `0` in `Fiber`. -/
def basePt : Fiber := fun _ ↦ 0

/-- Constant-`1` point in `Fiber`, distinct from `basePt`. -/
def onePt : Fiber := fun _ ↦ 1

private theorem onePt_ne_basePt : onePt ≠ basePt := by
  intro h
  have h0 : (1 : unitInterval) = 0 := congrFun h 0
  have h1 : (1 : ℝ) = 0 := congrArg Subtype.val h0
  norm_num at h1

private theorem not_countable_idx : ¬(univ : Set Idx).Countable := by
  intro hc
  have : Countable Idx := Set.countable_univ_iff.1 hc
  obtain ⟨e, he⟩ := exists_surjective_nat Idx
  let d : Idx := fun n ↦ !(e n n)
  obtain ⟨n, hn⟩ := he d
  have hnn : e n n = !(e n n) := congrFun hn n
  cases h : e n n <;> simp [h] at hnn

/-- The `Σ`-product of `Idx` copies of the Hilbert cube: functions with countable support. -/
abbrev SigmaCube : Type :=
  {f : Idx → Fiber // {i : Idx | f i ≠ basePt}.Countable}

/-- `SigmaCube` is not compact, being a dense proper subspace of the compact Hausdorff cube. -/
theorem not_compact : ¬CompactSpace SigmaCube := by
  classical
  intro hcomp
  let p1 : Idx → Fiber := fun _ ↦ onePt
  have hrange_compact : IsCompact (range (Subtype.val : SigmaCube → (Idx → Fiber))) :=
    isCompact_range continuous_subtypeVal
  have hrange_closed : IsClosed (range (Subtype.val : SigmaCube → (Idx → Fiber))) :=
    hrange_compact.isClosed
  have hp1_not_mem : p1 ∉ range (Subtype.val : SigmaCube → (Idx → Fiber)) := by
    rintro ⟨⟨f, hf⟩, hfeq⟩
    have hsup : {i : Idx | f i ≠ basePt} = univ := by
      ext i
      have hi : f i = onePt := congrFun hfeq i
      simp [hi, onePt_ne_basePt]
    rw [hsup] at hf
    exact not_countable_idx hf
  have hp1_mem_clos : p1 ∈ closure (range (Subtype.val : SigmaCube → (Idx → Fiber))) := by
    rw [mem_closure_iff]
    intro U hUo hp1U
    rw [isOpen_pi_iff] at hUo
    obtain ⟨F, V, hV, hFV⟩ := hUo p1 hp1U
    let g : Idx → Fiber := fun i ↦ if i ∈ F then onePt else basePt
    have hg_cnt : {i : Idx | g i ≠ basePt}.Countable := by
      refine F.countable_toSet.mono fun i hi ↦ ?_
      by_contra hni
      have hni' : i ∉ F := by simpa using hni
      exact hi (by simp [g, hni'])
    refine ⟨g, hFV fun i hi ↦ ?_, ⟨⟨g, hg_cnt⟩, rfl⟩⟩
    change g i ∈ V i
    have hi' : i ∈ F := by simpa using hi
    rw [show g i = onePt by simp [g, hi']]
    exact (hV i hi').2
  exact hp1_not_mem (hrange_closed.closure_eq ▸ hp1_mem_clos)

/-- `SigmaCube` is bihomogeneous via coordinatewise Hilbert-cube homeomorphisms on the countable
union of supports. -/
theorem bihomogeneous : BihomogeneousSpace SigmaCube := by
  classical
  refine ⟨fun x y ↦ ?_⟩
  let S : Set Idx := {i | x.val i ≠ basePt} ∪ {i | y.val i ≠ basePt}
  have hS : S.Countable := x.property.union y.property
  have hex : ∀ i : Idx, ∃ hi : Fiber ≃ₜ Fiber,
      hi (x.val i) = y.val i ∧ hi (y.val i) = x.val i ∧
      (i ∉ S → hi = Homeomorph.refl Fiber) := by
    intro i
    by_cases hi : i ∈ S
    · obtain ⟨h, hxy, hyx⟩ := PolishSpaces.hilbertCube_bihomogeneous.out (x.val i) (y.val i)
      exact ⟨h, hxy, hyx, fun hni ↦ (hni hi).elim⟩
    · have hx0 : x.val i = basePt := by
        by_contra hne; exact hi (Or.inl hne)
      have hy0 : y.val i = basePt := by
        by_contra hne; exact hi (Or.inr hne)
      exact ⟨Homeomorph.refl Fiber, by simp [hx0, hy0], by simp [hx0, hy0], fun _ ↦ rfl⟩
  choose h hhxy hhyx hhid using hex
  have hsupp : ∀ z : SigmaCube, {i : Idx | h i (z.val i) ≠ basePt}.Countable := fun z ↦ by
    refine (hS.union z.property).mono fun i hi ↦ ?_
    by_cases hiS : i ∈ S
    · exact Or.inl hiS
    · right
      change h i (z.val i) ≠ basePt at hi
      rwa [hhid i hiS] at hi
  have hsupp_inv : ∀ z : SigmaCube, {i : Idx | (h i).symm (z.val i) ≠ basePt}.Countable :=
      fun z ↦ by
    refine (hS.union z.property).mono fun i hi ↦ ?_
    by_cases hiS : i ∈ S
    · exact Or.inl hiS
    · right
      change (h i).symm (z.val i) ≠ basePt at hi
      rwa [hhid i hiS] at hi
  let toF : SigmaCube → SigmaCube := fun z ↦ ⟨fun i ↦ h i (z.val i), hsupp z⟩
  let invF : SigmaCube → SigmaCube := fun z ↦ ⟨fun i ↦ (h i).symm (z.val i), hsupp_inv z⟩
  have hleft : LeftInverse invF toF := fun z ↦
    Subtype.ext <| funext fun i ↦ (h i).symm_apply_apply _
  have hright : RightInverse invF toF := fun z ↦
    Subtype.ext <| funext fun i ↦ (h i).apply_symm_apply _
  have hcont : Continuous toF :=
    Continuous.subtype_mk (continuous_pi fun i ↦
      (h i).continuous.comp ((continuous_apply i).comp continuous_subtypeVal)) _
  have hcont_inv : Continuous invF :=
    Continuous.subtype_mk (continuous_pi fun i ↦
      (h i).symm.continuous.comp ((continuous_apply i).comp continuous_subtypeVal)) _
  refine ⟨⟨⟨toF, invF, hleft, hright⟩, hcont, hcont_inv⟩, ?_, ?_⟩
  · exact Subtype.ext <| funext fun i ↦ hhxy i
  · exact Subtype.ext <| funext fun i ↦ hhyx i

/-- Subcube of `SigmaCube` supported on a given subset `A ⊆ Idx`. -/
def subcube (A : Set Idx) : Set SigmaCube :=
  {z : SigmaCube | ∀ i ∉ A, z.val i = basePt}

private theorem isClosed_subcube (A : Set Idx) : IsClosed (subcube A) := by
  have heq : subcube A = ⋂ i : {i : Idx // i ∉ A},
      {z : SigmaCube | z.val i.val = basePt} := by
    ext z
    simp [subcube]
  rw [heq]
  exact isClosed_iInter fun i ↦
    isClosed_eq ((continuous_apply i.val).comp continuous_subtypeVal) continuous_const

open Classical in
/-- Homeomorphism between `A → Fiber` and `subcube A` for any countable `A ⊆ Idx`. -/
noncomputable def subcubeEquiv (A : Set Idx) (hA : A.Countable) :
    (A → Fiber) ≃ₜ subcube A where
  toFun g :=
    ⟨⟨fun i ↦ if hi : i ∈ A then g ⟨i, hi⟩ else basePt, hA.mono fun i hi ↦ by
      simp only [Set.mem_ofPred_eq] at hi
      by_contra hni
      simp [hni] at hi⟩,
      fun i hni ↦ by simp [hni]⟩
  invFun z i := z.val.val i.val
  left_inv g := funext fun ⟨i, hi⟩ ↦ by simp [hi]
  right_inv z := Subtype.ext <| Subtype.ext <| funext fun i ↦ by
    by_cases hi : i ∈ A
    · simp [hi]
    · simp [hi, z.property i hi]
  continuous_toFun := by
    refine Continuous.subtype_mk (Continuous.subtype_mk (continuous_pi fun i ↦ ?_) _) _
    by_cases hi : i ∈ A
    · simp only [hi, ↓reduceDIte]
      exact continuous_apply (⟨i, hi⟩ : A)
    · simp only [hi, ↓reduceDIte]
      exact continuous_const
  continuous_invFun := continuous_pi fun i ↦
    (continuous_apply i.val).comp (continuous_subtypeVal.comp continuous_subtypeVal)

private theorem exists_countable_dense_subcube (A : Set Idx) (hA : A.Countable) :
    ∃ D : Set SigmaCube, D.Countable ∧ D ⊆ subcube A ∧ subcube A ⊆ closure D := by
  have : Countable A := hA.to_subtype
  have : TopologicalSpace.SeparableSpace (A → Fiber) := inferInstance
  obtain ⟨D0, hD0c, hD0d⟩ := TopologicalSpace.exists_countable_dense (A → Fiber)
  let e := subcubeEquiv A hA
  let D : Set SigmaCube := (Subtype.val ∘ e) '' D0
  refine ⟨D, hD0c.image _, ?_, ?_⟩
  · rintro _ ⟨g, _, rfl⟩
    exact (e g).property
  · intro z hz
    rw [mem_closure_iff]
    intro U hUo hzU
    have hVopen : IsOpen ((Subtype.val ∘ e) ⁻¹' U) :=
      hUo.preimage (continuous_subtypeVal.comp e.continuous)
    have hVne : ((Subtype.val ∘ e) ⁻¹' U).Nonempty := by
      refine ⟨e.symm ⟨z, hz⟩, ?_⟩
      change (e (e.symm ⟨z, hz⟩)).val ∈ U
      simpa using hzU
    obtain ⟨g, hgU, hgD0⟩ := hD0d.inter_open_nonempty _ hVopen hVne
    exact ⟨e g, hgU, g, hgD0, rfl⟩

/-- Countably infinite base subset of `Idx`. -/
def baseIdxSet : Set Idx :=
  range fun n : ℕ ↦ fun k : ℕ ↦ decide (k = n)

private theorem baseIdxSet_countable : baseIdxSet.Countable :=
  countable_range _

private theorem baseIdxSet_infinite : baseIdxSet.Infinite := by
  refine infinite_range_of_injective fun m n h ↦ ?_
  have hm : decide (m = m) = decide (m = n) := congrFun h m
  simpa using hm

/-- `SigmaCube` has the fixed-point property (for all continuous self-maps). -/
theorem fixedPointProperty : FixedPointProperty SigmaCube := by
  classical
  refine ⟨fun f hf ↦ ?_⟩
  let step : {A : Set Idx // A.Countable} →
      {A : Set Idx // A.Countable} × {D : Set SigmaCube // D.Countable} := fun ⟨A, hA⟩ ↦
    let hD := Classical.choose_spec (exists_countable_dense_subcube A hA)
    let D := Classical.choose (exists_countable_dense_subcube A hA)
    let A' : Set Idx := A ∪ ⋃ z ∈ D, {i : Idx | (f z).val i ≠ basePt}
    have hA' : A'.Countable := hA.union (hD.1.biUnion fun z _ ↦ (f z).property)
    (⟨A', hA'⟩, ⟨D, hD.1⟩)
  let recA : ℕ → {A : Set Idx // A.Countable} :=
    Nat.rec ⟨baseIdxSet, baseIdxSet_countable⟩ fun _ cur ↦ (step cur).1
  let A : ℕ → Set Idx := fun n ↦ (recA n).val
  let D : ℕ → Set SigmaCube := fun n ↦ (step (recA n)).2.val
  have hA_cnt : ∀ n, (A n).Countable := fun n ↦ (recA n).property
  have hA_mono_step : ∀ n, A n ⊆ A (n + 1) := fun n ↦ subset_union_left
  have hA_mono : Monotone A := monotone_nat_of_le_succ hA_mono_step
  have hD_clos : ∀ n, subcube (A n) ⊆ closure (D n) := fun n ↦
    (Classical.choose_spec (exists_countable_dense_subcube (A n) (hA_cnt n))).2.2
  have hD_map : ∀ n, ∀ z ∈ D n, ∀ i ∉ A (n + 1), (f z).val i = basePt := fun n z hz i hi ↦ by
    by_contra hne
    exact hi (Or.inr (mem_biUnion hz hne))
  let Ainf : Set Idx := ⋃ n, A n
  have hAinf_cnt : Ainf.Countable := countable_iUnion hA_cnt
  have hAinf_inf : Ainf.Infinite :=
    baseIdxSet_infinite.mono (subset_iUnion A 0)
  let Dinf : Set SigmaCube := ⋃ n, D n
  have hK_clos : subcube Ainf ⊆ closure Dinf := by
    intro z hz
    rw [mem_closure_iff]
    intro U hUo hzU
    rw [isOpen_induced_iff] at hUo
    obtain ⟨W, hWo, rfl⟩ := hUo
    obtain ⟨F, V, hV, hFV⟩ := (isOpen_pi_iff.1 hWo) z.val hzU
    have hexN : ∀ i ∈ F, ∃ n : ℕ, i ∈ Ainf → i ∈ A n := fun i _ ↦ by
      by_cases hi : i ∈ Ainf
      · obtain ⟨n, hn⟩ := mem_iUnion.1 hi
        exact ⟨n, fun _ ↦ hn⟩
      · exact ⟨0, fun h ↦ (hi h).elim⟩
    choose idxN hidxN using hexN
    let N : ℕ := F.attach.sup fun x ↦ idxN x.val x.property
    have hFN : ∀ i ∈ F, i ∈ Ainf → i ∈ A N := fun i hiF hiInf ↦ by
      have hle : idxN i hiF ≤ N :=
        Finset.le_sup (f := fun x : {x // x ∈ F} ↦ idxN x.val x.property)
          (Finset.mem_attach F ⟨i, hiF⟩)
      exact hA_mono hle (hidxN i hiF hiInf)
    let zN : SigmaCube :=
      ⟨fun i ↦ if i ∈ A N then z.val i else basePt,
        (hA_cnt N).mono fun i hi ↦ by
          by_contra hni
          exact hi (by simp [hni])⟩
    have hzN_sub : zN ∈ subcube (A N) := fun i hni ↦ by simp [zN, hni]
    have hzN_U : zN ∈ Subtype.val ⁻¹' W := by
      refine hFV fun i hiF ↦ ?_
      change zN.val i ∈ V i
      by_cases hiInf : i ∈ Ainf
      · have hiN : i ∈ A N := hFN i hiF hiInf
        simp only [zN, hiN, ↓reduceIte]
        exact (hV i hiF).2
      · have hzi : z.val i = basePt := hz i hiInf
        have hniN : i ∉ A N := fun h ↦ hiInf (mem_iUnion.2 ⟨N, h⟩)
        simp only [zN, hniN, ↓reduceIte, ← hzi]
        exact (hV i hiF).2
    have hzN_cl : zN ∈ closure (D N) := hD_clos N hzN_sub
    obtain ⟨d, hdU, hdD⟩ := mem_closure_iff.1 hzN_cl (Subtype.val ⁻¹' W)
      (hWo.preimage continuous_subtypeVal) hzN_U
    exact ⟨d, hdU, mem_iUnion.2 ⟨N, hdD⟩⟩
  have hf_inv : ∀ z ∈ subcube Ainf, f z ∈ subcube Ainf := fun z hz ↦ by
    have hfD : f '' Dinf ⊆ subcube Ainf := by
      rintro _ ⟨d, hd, rfl⟩ i hni
      obtain ⟨n, hdn⟩ := mem_iUnion.1 hd
      exact hD_map n d hdn i fun h ↦ hni (mem_iUnion.2 ⟨n + 1, h⟩)
    have hcl : f z ∈ closure (f '' Dinf) :=
      image_closure_subset_closure_image hf ⟨z, hK_clos hz, rfl⟩
    exact (isClosed_subcube Ainf).closure_eq ▸ closure_mono hfD hcl
  let fK : subcube Ainf → subcube Ainf := fun z ↦ ⟨f z.val, hf_inv z.val z.property⟩
  have hfK_cont : Continuous fK :=
    Continuous.subtype_mk (hf.comp continuous_subtypeVal) _
  have : Infinite Ainf := hAinf_inf.to_subtype
  have : Countable Ainf := hAinf_cnt.to_subtype
  let : Encodable Ainf := Encodable.ofCountable Ainf
  let : Denumerable Ainf := Denumerable.ofEncodableOfInfinite Ainf
  let e1 : (Ainf → Fiber) ≃ₜ subcube Ainf := subcubeEquiv Ainf hAinf_cnt
  let e2 : Ainf ≃ ℕ := Denumerable.eqv Ainf
  let e3 : (Ainf × ℕ) ≃ ℕ := (Equiv.prodCongr e2 (Equiv.refl ℕ)).trans Nat.pairEquiv
  let eProd : (ℕ → unitInterval) ≃ₜ (Ainf → Fiber) :=
    { toFun := fun g a n ↦ g (e3 (a, n))
      invFun := fun g k ↦ g (e3.symm k).1 (e3.symm k).2
      left_inv := fun g ↦ funext fun k ↦ by simp
      right_inv := fun g ↦ funext fun a ↦ funext fun n ↦ by simp
      continuous_toFun := continuous_pi fun a ↦ continuous_pi fun n ↦ continuous_apply _
      continuous_invFun := continuous_pi fun k ↦
        (continuous_apply (e3.symm k).2).comp (continuous_apply (e3.symm k).1) }
  let e : (ℕ → unitInterval) ≃ₜ subcube Ainf := eProd.trans e1
  let g : (ℕ → unitInterval) → (ℕ → unitInterval) := fun x ↦ e.symm (fK (e x))
  have hg_cont : Continuous g := e.symm.continuous.comp (hfK_cont.comp e.continuous)
  obtain ⟨x, hx⟩ := PolishSpaces.fixedPointProperty_hilbertCube.out g hg_cont
  refine ⟨(e x).val, ?_⟩
  have heq : fK (e x) = e x := by
    have := congrArg e hx
    simpa [g] using this
  exact congrArg Subtype.val heq

end SigmaHilbertCube

/-- TBE-OP-5099 holds: the `Σ`-product `SigmaHilbertCube.SigmaCube` is a non-compact, `T0`,
bihomogeneous space with the fixed-point property (hence the homeomorphism fixed-point property). -/
theorem proved :
    HomeomorphismGroupsRowMUA3x086BihomogeneousAndHomeomorphismFixedPointPropH322326 := by
  have : FixedPointProperty SigmaHilbertCube.SigmaCube := SigmaHilbertCube.fixedPointProperty
  exact ⟨SigmaHilbertCube.SigmaCube, inferInstance,
    SigmaHilbertCube.bihomogeneous,
    SigmaHilbertCube.not_compact,
    HomeoGroups.fixedPointProperty_hfpp,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5099
