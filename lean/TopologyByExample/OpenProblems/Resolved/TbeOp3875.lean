/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpTheoryAndFunctionSpacesPart02
public import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242

/-!
# Covering dimension of linear topological factors of `C_p(X)`

This resolves `TBE-OP-3875`: if `C_p(Y)` is a linear topological factor of `C_p(X)` and
`dim X ≤ n`, then `dim Y ≤ n`. With `D = ℕ × X` and `L` the kernel of the projection,
`C_p(D) ≅ C_p(Y)^ℕ × L^ℕ ≅ C_p(Y ⊕ D)`. The result then follows from the invariance of covering
dimension under `t`-equivalence, a countable sum theorem for the Stone–Čech compactification of
`ℕ × X`, and a retraction of `β(Y ⊕ D)` onto `βY`.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Topology
open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Resolved.TbeOp3875

/-- Countably many copies of a space whose Stone–Čech compactification has dimension at most `n`
again have this property. -/
theorem cozeroCoveringDimLe_nat_prod {X : Type} [TopologicalSpace X] {n : ℕ}
    (h : CozeroCoveringDimLe n X) : CozeroCoveringDimLe n (ℕ × X) := by
  apply Solutions.TbeOp1242.coveringDimLe_of_coveringDimLe_shrink
  have hX := Solutions.TbeOp1242.coveringDimLe_shrink_of_coveringDimLe h
  intro m U hU hcov
  obtain ⟨W, hWcov, hW, hWU⟩ := exists_iUnion_eq_closure_subset hU (fun _ ↦ toFinite _) hcov
  have hinc (j : ℕ) : Continuous fun x : X ↦ stoneCechUnit (j, x) :=
    continuous_stoneCechUnit.comp (Continuous.prodMk_right j)
  let ι (j : ℕ) : StoneCech X → StoneCech (ℕ × X) := stoneCechExtend (hinc j)
  have hι (j : ℕ) (x : X) : ι j (stoneCechUnit x) = stoneCechUnit (j, x) :=
    stoneCechExtend_stoneCechUnit (hinc j) x
  have key (j : ℕ) : ∃ f : Fin m → C(StoneCech X, ℝ),
      (∀ i z, f i z ∈ Icc (0 : ℝ) 1) ∧ (∀ i z, f i z ≠ 0 → ι j z ∈ W i) ∧
      (∀ z, ∃ i, f i z = 1) ∧ ∀ z, {i | f i z ≠ 0}.ncard ≤ n + 1 := by
    obtain ⟨V, hV, hVW, hVcov, hord⟩ := hX m (fun i ↦ ι j ⁻¹' W i)
      (fun i ↦ (hW i).preimage (continuous_stoneCechExtend (hinc j)))
      (by rw [← preimage_iUnion, hWcov, preimage_univ])
    obtain ⟨F, hFcov, hF, hFV⟩ := exists_iUnion_eq_closed_subset hV (fun _ ↦ toFinite _) hVcov
    have hur (i : Fin m) := exists_continuous_zero_one_of_isClosed (hV i).isClosed_compl (hF i)
      (disjoint_compl_left_iff_subset.2 (hFV i))
    choose f hf0 hf1 hfI using hur
    have hsupp (i : Fin m) (z : StoneCech X) (hz : f i z ≠ 0) : z ∈ V i := by
      by_contra hc
      exact hz (hf0 i hc)
    refine ⟨f, hfI, fun i z hz ↦ hVW i (hsupp i z hz), fun z ↦ ?_, fun z ↦ ?_⟩
    · obtain ⟨i, hi⟩ := mem_iUnion.1 (hFcov.symm ▸ mem_univ z)
      exact ⟨i, hf1 i hi⟩
    · exact (ncard_le_ncard (fun i hi ↦ hsupp i z hi) (toFinite _)).trans (hord z)
  choose f hfI hfW hfone hford using key
  have hg (i : Fin m) : Continuous fun p : ℕ × X ↦
      (⟨f p.1 i (stoneCechUnit p.2), hfI _ _ _⟩ : Icc (0 : ℝ) 1) := by
    refine Continuous.subtype_mk ?_ _
    exact continuous_prod_of_discrete_left.2 fun j ↦ (f j i).continuous.comp
      continuous_stoneCechUnit
  let G (i : Fin m) (q : StoneCech (ℕ × X)) : ℝ := (stoneCechExtend (hg i) q).val
  have hG (i : Fin m) : Continuous (G i) :=
    continuous_subtypeVal.comp (continuous_stoneCechExtend (hg i))
  have hGunit (i : Fin m) (p : ℕ × X) : G i (stoneCechUnit p) = f p.1 i (stoneCechUnit p.2) :=
    congrArg Subtype.val (stoneCechExtend_stoneCechUnit (hg i) p)
  have dense_closed (C : Set (StoneCech (ℕ × X))) (hC : IsClosed C)
      (hsub : ∀ p : ℕ × X, stoneCechUnit p ∈ C) (q : StoneCech (ℕ × X)) : q ∈ C := by
    have : closure (range (stoneCechUnit : ℕ × X → _)) ⊆ C :=
      closure_minimal (range_subset_iff.2 hsub) hC
    exact this (denseRange_stoneCechUnit q)
  refine ⟨fun i ↦ {q | G i q ≠ 0}, fun i ↦ isOpen_ne_fun (hG i) continuous_const,
    fun i q hq ↦ ?_, ?_, fun q ↦ ?_⟩
  · apply hWU i
    have hq' := (denseRange_stoneCechUnit (α := ℕ × X)).open_subset_closure_inter
      (isOpen_ne_fun (hG i) continuous_const) hq
    refine closure_mono ?_ hq'
    rintro _ ⟨hz, p, rfl⟩
    have hz' : f p.1 i (stoneCechUnit p.2) ≠ 0 := by rwa [← hGunit]
    rw [← hι]
    exact hfW _ _ _ hz'
  · refine eq_univ_of_forall fun q ↦ ?_
    have hq : q ∈ ⋃ i, {q | G i q = 1} := by
      refine dense_closed _ (isClosed_iUnion_of_finite fun i ↦
        isClosed_eq (hG i) continuous_const) (fun p ↦ ?_) q
      obtain ⟨i, hi⟩ := hfone p.1 (stoneCechUnit p.2)
      exact mem_iUnion.2 ⟨i, (hGunit i p).trans hi⟩
    obtain ⟨i, hi⟩ := mem_iUnion.1 hq
    exact mem_iUnion.2 ⟨i, show G i q ≠ 0 by rw [show G i q = 1 from hi]; exact one_ne_zero⟩
  · change {i | G i q ≠ 0}.ncard ≤ n + 1
    by_contra hc
    obtain ⟨J, hJ, hJcard⟩ := exists_subset_card_eq (s := {i | G i q ≠ 0}) (n := n + 2)
      (by omega)
    have hJfin : J.Finite := toFinite _
    have hq : q ∈ ⋃ i ∈ J, {q | G i q = 0} := by
      refine dense_closed _ (hJfin.isClosed_biUnion fun i _ ↦
        isClosed_eq (hG i) continuous_const) (fun p ↦ ?_) q
      by_contra hp
      have hsub : J ⊆ {i | f p.1 i (stoneCechUnit p.2) ≠ 0} := fun i hi h0 ↦
        hp (mem_iUnion₂.2 ⟨i, hi, (hGunit i p).trans h0⟩)
      have := (ncard_le_ncard hsub (toFinite _)).trans (hford p.1 (stoneCechUnit p.2))
      omega
    obtain ⟨i, hi, h0⟩ := mem_iUnion₂.1 hq
    exact hJ hi h0

/-- The bound on the dimension of the compactification passes to a clopen summand. -/
theorem cozeroCoveringDimLe_of_sum {Y Z : Type} [TopologicalSpace Y] [TopologicalSpace Z] {n : ℕ}
    (h : CozeroCoveringDimLe n (Y ⊕ Z)) : CozeroCoveringDimLe n Y := by
  intro k U hU hcov
  rcases isEmpty_or_nonempty Y with hY | ⟨⟨y₀⟩⟩
  · have : IsEmpty (StoneCech Y) :=
      ⟨fun q ↦ by
        have := denseRange_stoneCechUnit (α := Y) q
        rw [range_eq_empty, closure_empty] at this
        exact this⟩
    exact ⟨0, fun j ↦ j.elim0, fun j ↦ j.elim0, Subsingleton.elim _ _, fun x ↦ isEmptyElim x⟩
  have hr : Continuous (Sum.elim stoneCechUnit fun _ : Z ↦ stoneCechUnit y₀) :=
    continuous_stoneCechUnit.sumElim continuous_const
  have hs : Continuous fun y : Y ↦ stoneCechUnit (Sum.inl y : Y ⊕ Z) :=
    continuous_stoneCechUnit.comp continuous_inl
  let r := stoneCechExtend hr
  let s := stoneCechExtend hs
  have hrs : r ∘ s = id := by
    refine stoneCech_hom_ext ((continuous_stoneCechExtend hr).comp
      (continuous_stoneCechExtend hs)) continuous_id (funext fun y ↦ ?_)
    change r (s (stoneCechUnit y)) = stoneCechUnit y
    rw [show s (stoneCechUnit y) = stoneCechUnit (Sum.inl y) from
      stoneCechExtend_stoneCechUnit hs y]
    exact stoneCechExtend_stoneCechUnit hr (Sum.inl y)
  obtain ⟨m, V, hV, hVcov, hord⟩ := h k (fun i ↦ r ⁻¹' U i)
    (fun i ↦ (hU i).preimage (continuous_stoneCechExtend hr))
    (by rw [← preimage_iUnion, hcov, preimage_univ])
  refine ⟨m, fun j ↦ s ⁻¹' V j, fun j ↦ ?_, by rw [← preimage_iUnion, hVcov, preimage_univ],
    fun x ↦ hord (s x)⟩
  obtain ⟨hVo, i, hi⟩ := hV j
  refine ⟨hVo.preimage (continuous_stoneCechExtend hs), i, fun x hx ↦ ?_⟩
  have : r (s x) ∈ U i := hi hx
  rwa [show r (s x) = x from congrFun hrs x] at this

/-- Evaluation at a point is continuous on `C_p(X)`. -/
theorem continuous_eval {X : Type} [TopologicalSpace X] (x : X) :
    Continuous fun f : CpSpace X ↦ f.val x :=
  (continuous_apply x).comp continuous_subtypeVal

/-- A map into `C_p(X)` is continuous when all of its evaluations are. -/
theorem continuous_cp {X A : Type} [TopologicalSpace X] [TopologicalSpace A] {f : A → CpSpace X}
    (hf : ∀ x, Continuous fun a ↦ (f a).val x) : Continuous f :=
  continuous_induced_rng.2 (continuous_pi hf)

/-- Restriction to the two summands. -/
def cpSum (Y Z : Type) [TopologicalSpace Y] [TopologicalSpace Z] :
    CpSpace (Y ⊕ Z) ≃ₜ CpSpace Y × CpSpace Z where
  toFun f := (⟨fun y ↦ f.val (.inl y), f.property.comp continuous_inl⟩,
    ⟨fun z ↦ f.val (.inr z), f.property.comp continuous_inr⟩)
  invFun g := ⟨Sum.elim g.1.val g.2.val, g.1.property.sumElim g.2.property⟩
  left_inv f := by
    apply Subtype.ext
    funext p
    cases p <;> rfl
  right_inv _ := rfl
  continuous_toFun :=
    (continuous_cp fun y ↦ continuous_eval (Sum.inl y)).prodMk
    (continuous_cp fun z ↦ continuous_eval (Sum.inr z))
  continuous_invFun := by
    refine continuous_cp fun p ↦ ?_
    cases p with
    | inl y => exact (continuous_eval y).comp continuous_fst
    | inr z => exact (continuous_eval z).comp continuous_snd

/-- Restriction to the countably many copies. -/
def cpNatProd (X : Type) [TopologicalSpace X] : CpSpace (ℕ × X) ≃ₜ (ℕ → CpSpace X) where
  toFun f j := ⟨fun x ↦ f.val (j, x), f.property.comp (Continuous.prodMk_right j)⟩
  invFun g := ⟨fun p ↦ (g p.1).val p.2,
    continuous_prod_of_discrete_left.2 fun j ↦ (g j).property⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := continuous_pi fun j ↦ continuous_cp fun x ↦ continuous_eval (j, x)
  continuous_invFun := continuous_cp fun p ↦ (continuous_eval p.2).comp (continuous_apply p.1)

/-- Splitting off the first term of a sequence. -/
def natCons (A : Type) [TopologicalSpace A] : (ℕ → A) ≃ₜ A × (ℕ → A) where
  toFun f := (f 0, fun j ↦ f (j + 1))
  invFun p j := Nat.casesOn j p.1 p.2
  left_inv f := by
    funext j
    cases j <;> rfl
  right_inv _ := rfl
  continuous_toFun := (continuous_apply 0).prodMk (continuous_pi fun j ↦ continuous_apply (j + 1))
  continuous_invFun := by
    refine continuous_pi fun j ↦ ?_
    cases j with
    | zero => exact continuous_fst
    | succ j => exact (continuous_apply j).comp continuous_snd

/-- A sequence of pairs is a pair of sequences. -/
def seqProd (A B : Type) [TopologicalSpace A] [TopologicalSpace B] :
    (ℕ → A × B) ≃ₜ (ℕ → A) × (ℕ → B) where
  toFun f := (fun j ↦ (f j).1, fun j ↦ (f j).2)
  invFun p j := (p.1 j, p.2 j)
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun :=
    (continuous_pi fun j ↦ continuous_fst.comp (continuous_apply j)).prodMk
    (continuous_pi fun j ↦ continuous_snd.comp (continuous_apply j))
  continuous_invFun :=
    continuous_pi fun j ↦ ((continuous_apply j).comp continuous_fst).prodMk
      ((continuous_apply j).comp continuous_snd)

/-- The sum `f + c g` in `C_p(X)`. -/
def addMul {X : Type} [TopologicalSpace X] (f : CpSpace X) (c : ℝ) (g : CpSpace X) : CpSpace X :=
  ⟨fun x ↦ f.val x + c * g.val x, f.property.add (continuous_const.mul g.property)⟩

theorem continuous_addMul {X A : Type} [TopologicalSpace X] [TopologicalSpace A]
    {f g : A → CpSpace X} (hf : Continuous f) (hg : Continuous g) (c : ℝ) :
    Continuous fun a ↦ addMul (f a) c (g a) :=
  continuous_cp fun x ↦
    ((continuous_eval x).comp hf).add (continuous_const.mul ((continuous_eval x).comp hg))

/-- A linear factor splits `C_p(X)` as a product. -/
theorem exists_splitting {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (T : CpSpace X → CpSpace Y) (S : CpSpace Y → CpSpace X) (hT : Continuous T)
    (hS : Continuous S) (hTS : ∀ g, T (S g) = g)
    (hlin : ∀ (f g : CpSpace X) (c : ℝ), T (addMul f c g) = addMul (T f) c (T g)) :
    ∃ (L : Type) (_ : TopologicalSpace L), Nonempty (CpSpace X ≃ₜ CpSpace Y × L) := by
  let zero : CpSpace Y := ⟨fun _ ↦ 0, continuous_const⟩
  have hker (f : CpSpace X) : T (addMul f (-1) (S (T f))) = zero := by
    rw [hlin, hTS]
    apply Subtype.ext
    funext y
    change (T f).val y + -1 * (T f).val y = 0
    ring
  have hsum (g : CpSpace Y) (l : {f : CpSpace X // T f = zero}) : T (addMul (S g) 1 l.val) = g := by
    rw [hlin, hTS, l.property]
    apply Subtype.ext
    funext y
    change g.val y + 1 * 0 = g.val y
    ring
  refine ⟨{f : CpSpace X // T f = zero}, inferInstance, ⟨
    { toFun := fun f ↦ (T f, ⟨addMul f (-1) (S (T f)), hker f⟩)
      invFun := fun p ↦ addMul (S p.1) 1 p.2.val
      left_inv := fun f ↦ ?_
      right_inv := fun p ↦ ?_
      continuous_toFun :=
        hT.prodMk (Continuous.subtype_mk (continuous_addMul continuous_id (hS.comp hT) _) _)
      continuous_invFun := continuous_addMul (hS.comp continuous_fst)
        (continuous_subtypeVal.comp continuous_snd) _ }⟩⟩
  · apply Subtype.ext
    funext x
    change (S (T f)).val x + 1 * (f.val x + -1 * (S (T f)).val x) = f.val x
    ring
  · refine Prod.ext (hsum p.1 p.2) (Subtype.ext ?_)
    change addMul (addMul (S p.1) 1 p.2.val) (-1) (S (T (addMul (S p.1) 1 p.2.val))) = p.2.val
    rw [hsum]
    apply Subtype.ext
    funext x
    change (S p.1).val x + 1 * p.2.val.val x + -1 * (S p.1).val x = p.2.val.val x
    ring

/-- Covering dimension is monotone under passing to linear topological factors of `C_p`. -/
theorem proved : CpTheoryAndFunctionSpaces.LinearFactorCoveringDimMonotone := by
  intro X Y _ _ n _ _ ⟨T, S, hT, hS, hTS, hadd, hsmul, _, _⟩ hd
  have hlin (f g : CpSpace X) (c : ℝ) : T (addMul f c g) = addMul (T f) c (T g) := by
    apply Subtype.ext
    funext y
    refine (hadd f ⟨fun x ↦ c * g.val x, continuous_const.mul g.property⟩ y).trans ?_
    exact congrArg ((T f).val y + ·) (hsmul c g y)
  obtain ⟨L, _, ⟨e⟩⟩ := exists_splitting T S hT hS hTS hlin
  have h₁ : CpSpace (ℕ × X) ≃ₜ (ℕ → CpSpace Y) × (ℕ → L) :=
    (cpNatProd X).trans ((Homeomorph.piCongrRight fun _ ↦ e).trans (seqProd _ _))
  have h₂ : CpSpace (ℕ × X) ≃ₜ CpSpace (Y ⊕ (ℕ × X)) :=
    h₁.trans <| ((natCons (CpSpace Y)).prodCongr (Homeomorph.refl _)).trans <|
      (Homeomorph.prodAssoc _ _ _).trans <|
      ((Homeomorph.refl _).prodCongr h₁.symm).trans (cpSum Y (ℕ × X)).symm
  have hD : T35Space (ℕ × X) := inferInstance
  have hsum : T35Space (Y ⊕ (ℕ × X)) := ⟨⟩
  exact cozeroCoveringDimLe_of_sum (Z := ℕ × X)
    (Solutions.TbeOp0015.proved (ℕ × X) (Y ⊕ (ℕ × X)) n hD hsum ⟨h₂⟩
      (cozeroCoveringDimLe_nat_prod hd))

end TopologyByExample.OpenProblems.Resolved.TbeOp3875
