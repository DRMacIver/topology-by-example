/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: A. Dabrowski, Lucas Wiman
-/
module

public import HSFormal.Layer091
public import HSFormal.Layer095
public import HSFormal.Layer099
public import HSFormal.Layer100

/-!
# `HSFormal.Layer103`

DAG-level consolidated bundle of 2 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: HSFormal.Cubical.CubeLevels
section _Consolidated_001

@[expose] public section

/-!
# The levels of the cube cut flag as controlled Poincaré complexes (cubical module C8)

For the radius `r ∈ (0, 1]` of the cut cube and the germ meshes `M_i = germMesh i`, the
`j`-dimensional top face of the box of the cut is the controlled sequence
`K_j = I_{m_i+1}^{⊗j} ⊗ CPcell` (`m_i = mBox r M_i`) labelled by `cubeLabel` (`faceSeq`).

* Labels: the face points are the arc labels of the box padded by the constant top coordinates,
  so propagation bounds in the arc labels (`PinchControl`, `CubeFaceBased`) carry over
  (`edist_facePt_le`, `HtpyEquiv.PropLE.facePt`), and through the uniformly continuous
  `germCollapse` to `Sⁿ` (`ControlledSeq.HtpyEquiv.ofPropLE`).
* `facePair j`: the controlled based pair `(K_j, ∂K_j)` with top `cubeTop` (a `SeqPair`), whose
  relative cap is a controlled equivalence (`facePair_hrel`, from `cubePair_relEquiv`).
* **`levelPoincare`**: the boundary `∂K_j` with the boundary structure `cubeCP.bdHom` (the
  `(j-1)`-th level of the flag) is Poincaré in the prequotient.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

namespace HSFormal.Cubical.BasedComplex.CubeGeom

open Filter Matrix Metric Topology HSFormal.RoundSphere HSFormal.LTheory CategoryTheory
open scoped ENNReal
open ControlledSeq

variable {r : ℝ}

/-! ### Face labels -/

section Labels

variable {M : ℕ} [NeZero M]

/-- The arc labels of the sides of the box at mesh `M`. -/
abbrev arcs (hr : 0 < r) (hM : 2 ≤ M) (j : ℕ) :
    Fin j → (interval (mBox r M + 1)).X → AddCircle (16 : ℝ) :=
  fun _ ↦ interval.arcLabel 16 M (mBox r M) (mBox_lt hr hM) (aBox r M)

/-- The face points are the arc labels padded by constant coordinates: `1`-Lipschitz. -/
theorem edist_facePt_le (hr : 0 < r) (hM : 2 ≤ M) {n j : ℕ} (hj : j ≤ n)
    (x y : (cube (mBox r M + 1) j).X) :
    edist (facePt r M n j x) (facePt r M n j y) ≤
      edist (prodLabel j (arcs hr hM j) x) (prodLabel j (arcs hr hM j) y) := by
  refine edist_pi_le_iff.mpr fun t ↦ ?_
  by_cases h : n - j ≤ t.val
  · have ht : (⟨t.val - (n - j) + (n - j), by omega⟩ : Fin n) = t := Fin.ext (by simp only; omega)
    have ex := prodLabel_arcLabel_eq hr hM hj x ⟨t.val - (n - j), by omega⟩
    have ey := prodLabel_arcLabel_eq hr hM hj y ⟨t.val - (n - j), by omega⟩
    rw [ht] at ex ey
    rw [← ex, ← ey]
    exact edist_le_pi_edist _ _ _
  · have : facePt r M n j x t = facePt r M n j y t := by
      simp only [facePt, cubeCoords, dite_eq_right h]
    rw [this, edist_self]
    exact zero_le

/-- Propagation in face points is bounded by propagation in arc labels. -/
theorem prop_facePt_le (hr : 0 < r) (hM : 2 ≤ M) {n j : ℕ} (hj : j ≤ n) {A B : Type*}
    {u : Matrix B A ℚ} (α : A → (cube (mBox r M + 1) j).X) (β : B → (cube (mBox r M + 1) j).X) :
    prop u (fun x ↦ facePt r M n j (α x)) (fun x ↦ facePt r M n j (β x)) ≤
      prop u (fun x ↦ prodLabel j (arcs hr hM j) (α x))
        (fun x ↦ prodLabel j (arcs hr hM j) (β x)) :=
  prop_le_iff.mpr fun _ _ h ↦ (edist_facePt_le hr hM hj _ _).trans
    (edist_le_prop (source := fun x ↦ prodLabel j (arcs hr hM j) (α x))
      (target := fun x ↦ prodLabel j (arcs hr hM j) (β x)) h)

/-- Radii of homotopy equivalences carry over from arc labels to face points. -/
theorem _root_.HSFormal.Cubical.BasedComplex.HtpyEquiv.PropLE.facePt (hr : 0 < r) (hM : 2 ≤ M)
    {n j : ℕ} (hj : j ≤ n) {C D : BasedComplex} {e : HtpyEquiv C D}
    {α : C.X → (cube (mBox r M + 1) j).X} {β : D.X → (cube (mBox r M + 1) j).X} {ρ s : ℝ≥0∞}
    (he : e.PropLE (fun x ↦ prodLabel j (arcs hr hM j) (α x))
      (fun x ↦ prodLabel j (arcs hr hM j) (β x)) ρ s) :
    e.PropLE (fun x ↦ facePt r M n j (α x)) (fun x ↦ facePt r M n j (β x)) ρ s :=
  ⟨(prop_facePt_le hr hM hj α β).trans he.hom, (prop_facePt_le hr hM hj β α).trans he.inv,
    (prop_facePt_le hr hM hj α α).trans he.homInv, (prop_facePt_le hr hM hj β β).trans he.invHom⟩

theorem prop_cellInj_d_le {C D : BasedComplex} (f : CellInj C D) {E : Type*}
    [PseudoEMetricSpace E] (lab : D.X → E) :
    prop C.d (lab ∘ f.toFun) (lab ∘ f.toFun) ≤ prop D.d lab lab :=
  prop_le_iff.mpr fun κ σ h ↦ edist_le_prop (u := D.d) (by rwa [f.d_eq])

/-- The box inclusion `K_j → Tʲ ⊗ CPcell`. -/
abbrev boxCP (hr : 0 < r) (hM : 2 ≤ M) (j : ℕ) :
    CellInj ((cube (mBox r M + 1) j).tensor CPcell) (torusCP M j) :=
  (torus.boxInj M (mBox r M) (mBox_lt hr hM) fun _ ↦ aBox r M).tensor (CellInj.id CPcell)

theorem prodLabel_arcs_eq_center (hr : 0 < r) (hM : 2 ≤ M) (j : ℕ)
    (q : ((cube (mBox r M + 1) j).tensor CPcell).X) :
    prodLabel j (arcs hr hM j) q.1 = torus.center 16 M j ((boxCP hr hM j).toFun q).1 :=
  torus.prodLabel_boxInj 16 M (mBox r M) (mBox_lt hr hM) j _ q.1

/-- The boundary of `K_j` has radius `η/2` in the arc labels. -/
theorem prop_faceCP_d_le (hr : 0 < r) (hM : 2 ≤ M) (j : ℕ) :
    prop ((cube (mBox r M + 1) j).tensor CPcell).d (fun q ↦ prodLabel j (arcs hr hM j) q.1)
      (fun q ↦ prodLabel j (arcs hr hM j) q.1) ≤ ENNReal.ofReal (mesh 16 M / 2) := by
  have e : (fun q : ((cube (mBox r M + 1) j).tensor CPcell).X ↦ prodLabel j (arcs hr hM j) q.1) =
      (fun q ↦ torus.center 16 M j q.1) ∘ (boxCP hr hM j).toFun :=
    funext (prodLabel_arcs_eq_center hr hM j)
  rw [e]
  exact (prop_cellInj_d_le _ _).trans (torusCP.prop_d_le 16 M j)

/-- The cube top has radius `η/2` in the arc labels (it is the torus duality on the box). -/
theorem prop_cubeTop_le (hr : 0 < r) (hM : 2 ≤ M) (j : ℕ) :
    prop (cubeTop (mBox r M) j) (fun q ↦ prodLabel j (arcs hr hM j) q.1)
      (fun q ↦ prodLabel j (arcs hr hM j) q.1) ≤ ENNReal.ofReal (mesh 16 M / 2) := by
  classical
  have hP := (torusCP.isSub_WB M j (fun _ ↦ aBox r M) (fun _ ↦ mBox r M + 1)
    fun _ ↦ mBox_lt hr hM).isLocallyClosed
  refine prop_le_iff.mpr fun x y hxy ↦ ?_
  rw [← torusCP.cutTop_boxIso (mBox r M) M (mBox_lt hr hM) (fun _ ↦ aBox r M) hP] at hxy
  rw [prodLabel_arcs_eq_center hr hM j x, prodLabel_arcs_eq_center hr hM j y]
  exact (edist_le_prop (u := (torusCP.duality M j).hom.f)
    (source := fun q ↦ torus.center 16 M j q.1) (target := fun q ↦ torus.center 16 M j q.1)
    hxy).trans (torusCP.propLE 16 M j).hom

end Labels

/-! ### The face sequences and pairs -/

section Faces

variable (hr : 0 < r) (n : ℕ)

theorem ucont_germCollapse : UniformContinuous (germCollapse n) :=
  CompactSpace.uniformContinuous_of_continuous (germCollapse n).continuous

theorem tendsto_halfMesh :
    Tendsto (fun i ↦ ENNReal.ofReal (mesh 16 (germMesh i) / 2)) atTop (𝓝 0) :=
  tendsto_zero_of_le (tendsto_ofReal_mesh 16 tendsto_germMesh) fun _ ↦ interval.half_le_mesh

/-- **The `j`-dimensional top face** `K_j = I^j ⊗ CPcell` of the box, labelled by `cubeLabel`. -/
def faceSeq (j : ℕ) (hj : j ≤ n) : ControlledSeq (RoundSphere n) where
  C i := (cube (mBox r (germMesh i) + 1) j).tensor CPcell
  label i q := cubeLabel r (germMesh i) n j q.1
  tendsto_d := PropTendsto.of_uniformContinuous (ucont_germCollapse n)
    (a := fun i (q : ((cube (mBox r (germMesh i) + 1) j).tensor CPcell).X) ↦
      facePt r (germMesh i) n j q.1)
    (b := fun i (q : ((cube (mBox r (germMesh i) + 1) j).tensor CPcell).X) ↦
      facePt r (germMesh i) n j q.1)
    (tendsto_zero_of_le (tendsto_halfMesh) fun i ↦
      (prop_facePt_le hr (two_le_germMesh i) hj
        (u := ((cube (mBox r (germMesh i) + 1) j).tensor CPcell).d) Prod.fst Prod.fst).trans
        (prop_faceCP_d_le hr (two_le_germMesh i) j))

/-- **The based cube pair** `(K_j, ∂K_j)` with top `cubeTop`. -/
def facePair (j : ℕ) (hj : j ≤ n) : SeqPair (RoundSphere n) where
  D := faceSeq hr n j hj
  N := j + 3
  hD _ := cubeTop_dimLE _ j
  S i x := cube.Bdry (mBox r (germMesh i) + 1) x.1
  hS _ := cubeCP.isSub_bdry _ j
  hSN _ σ hσ := cubeCP.dimLE_bdry _ j ⟨σ, hσ⟩
  T _ := cubeTop _ j
  T_deg _ _ _ h := cubeTop_deg _ j h
  T_symm _ σ τ := cubeTop_symm _ j σ τ
  T_tendsto := PropTendsto.of_uniformContinuous (ucont_germCollapse n)
    (a := fun i (q : ((cube (mBox r (germMesh i) + 1) j).tensor CPcell).X) ↦
      facePt r (germMesh i) n j q.1)
    (b := fun i (q : ((cube (mBox r (germMesh i) + 1) j).tensor CPcell).X) ↦
      facePt r (germMesh i) n j q.1)
    (tendsto_zero_of_le (tendsto_halfMesh) fun i ↦
      (prop_facePt_le hr (two_le_germMesh i) hj (u := cubeTop _ j) Prod.fst Prod.fst).trans
        (prop_cubeTop_le hr (two_le_germMesh i) j))
  supp _ _ _ h := cubeTop_defect_supp _ j h

/-- The relative cap of the face pair as a controlled equivalence (`cubePair_relEquiv`). -/
def facePair_relEquiv (j : ℕ) (hj : j ≤ n) :
    ControlledSeq.HtpyEquiv ((facePair hr n j hj).Rel.dual ((facePair hr n j hj).N + 1)
      (facePair hr n j hj).hRel) (facePair hr n j hj).D :=
  ControlledSeq.HtpyEquiv.ofPropLE (fun i ↦ cubePair_relEquiv (mBox r (germMesh i)) j)
    (ucont_germCollapse n)
    (a := fun i (q : {x : ((cube (mBox r (germMesh i) + 1) j).tensor CPcell).X //
      ¬cube.Bdry (mBox r (germMesh i) + 1) x.1}) ↦ facePt r (germMesh i) n j q.1.1)
    (b := fun i (q : ((cube (mBox r (germMesh i) + 1) j).tensor CPcell).X) ↦
      facePt r (germMesh i) n j q.1) (fun _ ↦ rfl) (fun _ ↦ rfl)
    (tendsto_halfMesh) (tendsto_ofReal_mesh 16 tendsto_germMesh) fun i ↦
      (cubePair_relEquiv_propLE (mBox r (germMesh i)) 16 (germMesh i)
        (mBox_lt hr (two_le_germMesh i)) j fun _ ↦ aBox r (germMesh i)).facePt hr
        (two_le_germMesh i) hj

variable {H : Type} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
  (π : ∀ i, G i →* H) [MulAction H (RoundSphere n)]
  [@IsIsometricSMul H (RoundSphere n) _ (@SemigroupAction.toSMul _ _ _ MulAction.toSemigroupAction)]

theorem facePair_hrel (j : ℕ) (hj : j ≤ n) :
    IsKarEquiv (𝟙 _) (𝟙 _) (dualityMap π (facePair hr n j hj).hRel (facePair hr n j hj).relHom) := by
  have h := ControlledSeq.isKarEquiv_dualityMap π (facePair hr n j hj).hRel
    (facePair_relEquiv hr n j hj)
  rwa [ControlledSeq.dualityMap_congr π _ fun i ↦
    (cubePair_relEquiv_hom_f (mBox r (germMesh i)) j).trans
      ((facePair hr n j hj).relHom_f i).symm] at h

/-- **The levels of the flag are Poincaré**: `∂K_j` with the boundary structure of the face pair. -/
theorem levelPoincare (j : ℕ) (hj : j ≤ n) :
    IsKarEquiv (𝟙 _) (𝟙 _)
      (dualityMap π (facePair hr n j hj).hBd (facePair hr n j hj).bdHom) := by
  have h := ((facePair hr n j hj).toSymPair π (facePair_hrel hr n π j hj)).bd.poincare
  rw [isPoincare_iff] at h
  simpa only [SeqPair.toSymPair_bd_C, SeqPair.toSymPair_bd_p, Compression.dualHom_id,
      SeqPair.toSymPair_bd_φ] using h

end Faces

/-! ### Supports of the levels -/

section Supports

variable (hr : 0 < r) (hr1 : r ≤ 1) (n : ℕ)

include hr hr1 in
/-- Labels of cells carried to face cells satisfying `P` approach `chartV '' T` (G4). -/
theorem labelsNear_of_face {A : ControlledSeq (RoundSphere n)} {j : ℕ}
    (f : ∀ i, (A.C i).X → (cube (mBox r (germMesh i) + 1) j).X)
    (hf : ∀ i σ, A.label i σ = cubeLabel r (germMesh i) n j (f i σ))
    (P : ∀ i, (cube (mBox r (germMesh i) + 1) j).X → Prop) (hP : ∀ i σ, P i (f i σ))
    (T : Set (Fin n → ℝ))
    (hT : ∀ᶠ i in atTop, ∀ x, P i x → clampV r (cubeCoords r (germMesh i) n j x) ∈ T) :
    A.LabelsNear (chartV '' T) :=
  tendsto_zero_of_le (tendsto_cubeLabel hr hr1 n j P T hT) fun i ↦ iSup_le fun σ ↦ by
    rw [hf]
    exact le_iSup₂_of_le (f := fun x (_ : P i x) ↦
      infEDist (cubeLabel r (germMesh i) n j x) (chartV '' T)) (f i σ) (hP i σ) le_rfl

include hr1 in
/-- **The level `∂K_j` lies near `∂Φ_j`** (G6). -/
theorem labelsNear_bd (j : ℕ) (hj : j ≤ n) :
    (facePair hr n j hj).Bd.LabelsNear (chartV '' cubeBdryV r (n - j)) :=
  labelsNear_of_face hr hr1 n (A := (facePair hr n j hj).Bd) (j := j) (fun _ σ ↦ σ.1.1)
    (fun _ _ ↦ rfl)
    (fun i x ↦ cube.Bdry (mBox r (germMesh i) + 1) x) (fun _ σ ↦ σ.2) _
    (clampV_mem_bdry hr hr1 hj)

end Supports

end HSFormal.Cubical.BasedComplex.CubeGeom

end
end

end _Consolidated_001

-- Source: HSFormal.LTheory.Model.UnionRelSplit
section _Consolidated_002

@[expose] public section

/-!
# The U-turn: the kernel of the boundary map

The boundary map `j = f_a ⊕ f_b : U_a ⊕ U_b ⟶ W'` of `Model/UnionRelTurn.lean` is degreewise split
surjective (`UTurn.split`), with kernel

  `K = Cone(v : C_Q ⟶ D_X ⊕ (D_Z ⊕ C_B))`,  `v = (β, (j_Z ∘ pr₁, c))`,

included by `k(x, y, e, c) = ((x, y, (e, j_Z c - e)), (-x, -y, -c))`; the degreewise retraction is
`t(a, b) = (-x_b, -y_b, -e₂ - j_Z c_b, -c_b)` and the section `s(x, y, e) = ((x, y, (e, 0)), 0)`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex homotopyCofiber
  HSFormal.Compression

noncomputable section

attribute [local implicit_reducible] PairOn.toPair SymPair.neg SymPair.toPairOn PairOn.union PairOn.glue
  SymPair.closedOfIsZero IsStrictSymm PairOn.sum SymPoincare.HomotopyIsometry.cylinder

universe v u

variable {V : Type u} [Category.{v} V] [Preadditive V] {J : StrictInvolution V} {N : ℤ}

variable [HasBinaryBiproducts V] [HasFiniteBiproducts V] [Linear ℚ V]

namespace UTurn

open _root_.HSFormal.LTheory.Union

variable {B : SymPoincare J N} {b : ∀ r, BinaryBicone (B.C.X r) (B.C.X r)} (Z : PairOn B.neg)
  (X : PairOn (Q b))

/-! ### The kernel `K` -/

/-- The bicones of `D_Z ⊕ C_B`. -/
abbrev bB (r : ℤ) : BinaryBicone (Z.D.X r) (B.C.X r) := BinaryBiproduct.bicone _ _

/-- `D_Z ⊕ C_B`. -/
abbrev SB : ChainComplex V ℤ := sumComplex (bB Z)

/-- The bicones of `D_X ⊕ (D_Z ⊕ C_B)`. -/
abbrev bK (r : ℤ) : BinaryBicone (X.D.X r) ((SB Z).X r) := BinaryBiproduct.bicone _ _

/-- `D_X ⊕ (D_Z ⊕ C_B)`. -/
abbrev SK : ChainComplex V ℤ := sumComplex (bK Z X)

variable (b) in
/-- The first projection `C_Q ⟶ C_B`. -/
def fstQ : (Q b).C ⟶ B.C := sumFst b

variable (b) in
/-- `v_B = (j_Z ∘ pr₁, c) : C_Q ⟶ D_Z ⊕ C_B`. -/
def vB : (Q b).C ⟶ SB Z := (fstQ b ≫ kZ Z) ≫ sumInl (bB Z) + cJ b ≫ sumInr (bB Z)

/-- `v = (β, v_B) : C_Q ⟶ D_X ⊕ (D_Z ⊕ C_B)`. -/
def v : (Q b).C ⟶ SK Z X := Glue.β (σ (Q b)) X ≫ sumInl (bK Z X) + vB b Z ≫ sumInr (bK Z X)

/-- **The kernel** `K = Cone(v)`. -/
abbrev K : ChainComplex V ℤ := cone (v Z X)

/-- The idempotent `p_Z ⊕ p_B` of `D_Z ⊕ C_B`. -/
def pSB : SB Z ⟶ SB Z :=
  sumFst (bB Z) ≫ Z.pD ≫ sumInl (bB Z) + sumSnd (bB Z) ≫ B.p ≫ sumInr (bB Z)

/-- The idempotent of `D_X ⊕ (D_Z ⊕ C_B)`. -/
def pSK : SK Z X ⟶ SK Z X :=
  sumFst (bK Z X) ≫ X.pD ≫ sumInl (bK Z X) + sumSnd (bK Z X) ≫ pSB Z ≫ sumInr (bK Z X)

omit [HasBinaryBiproducts V] [HasFiniteBiproducts V] [Linear ℚ V] in
lemma Qp_fst : (Q b).p ≫ fstQ b = fstQ b ≫ B.p := by simp only [SymPoincare.neg_C, fstQ, add_comp,
    assoc, sumInl_sumFst, comp_id, sumInr_sumFst, comp_zero, add_zero]

omit [HasFiniteBiproducts V] [Linear ℚ V] in
@[reassoc]
lemma vB_comm : (Q b).p ≫ vB b Z = vB b Z ≫ pSB Z := by
  simp (config := {proj := false}) only [vB, pSB, comp_add, add_comp, assoc, sumInl_sumFst_assoc, sumInl_sumSnd_assoc,
    sumInr_sumFst_assoc, sumInr_sumSnd_assoc, zero_comp, comp_zero, add_zero, zero_add,
    kZ_pD_assoc]
  rw [← assoc (Q b).p, Qp_fst, assoc, B_p_kZ_assoc]
  simp only [SymPoincare.neg_C, cJ, add_comp, assoc, comp_add, sumInl_sumFst_assoc,
      SymPoincare.p_idem_assoc, sumInr_sumFst_assoc, zero_comp, comp_zero, add_zero,
      sumInl_sumSnd_assoc, sumInr_sumSnd_assoc, zero_add]

omit [Linear ℚ V] in
lemma v_comm : (Q b).p ≫ v Z X = v Z X ≫ pSK Z X := by
  simp (config := {proj := false}) only [v, pSK, comp_add, add_comp, assoc, sumInl_sumFst_assoc, sumInl_sumSnd_assoc,
    sumInr_sumFst_assoc, sumInr_sumSnd_assoc, zero_comp, comp_zero, add_zero, zero_add,
    reassoc_of% (Qp_β X), reassoc_of% (β_pD X)]
  rw [vB_comm_assoc]

/-- The idempotent of `K`. -/
abbrev pK : K Z X ⟶ K Z X := coneMap (Q b).p (pSK Z X) (v_comm Z X)

omit [HasFiniteBiproducts V] [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma biprod_inl_fold_f (n : ℤ) : (biprod.inl : Z.D.X n ⟶ _) ≫ (fold Z).f n = Z.pD.f n :=
  inl_fold_f Z n

omit [HasFiniteBiproducts V] [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma biprod_inr_fold_f (n : ℤ) : (biprod.inr : (Zn Z).D.X n ⟶ _) ≫ (fold Z).f n = Z.pD.f n :=
  inr_fold_f Z n

/-! ### The inclusion `k : K ⟶ U_a ⊕ U_b` -/

/-- The second inclusion `D_Z ⟶ D_Z ⊕ D_Z`, typed on `D_Z`. -/
def inrD : Z.D ⟶ PairSum.D Z (Zn Z) := sumInr (PairSum.bD Z (Zn Z))

omit [HasFiniteBiproducts V] [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma inrD_fold : inrD Z ≫ fold Z = Z.pD := inr_fold Z

/-- `m_B : (e, c) ↦ (e, j_Z c - e) : D_Z ⊕ C_B ⟶ D_Z ⊕ D_Z`. -/
def mB : SB Z ⟶ PairSum.D Z (Zn Z) :=
  sumFst (bB Z) ≫ Z.pD ≫ (sumInl (PairSum.bD Z (Zn Z)) - inrD Z) + sumSnd (bB Z) ≫ kZ Z ≫ inrD Z

/-- `(y, e, c) ↦ (y, (e, j_Z c - e))`. -/
def nka : SK Z X ⟶ Glue.S X (uturn b Z) :=
  sumFst (bK Z X) ≫ X.pD ≫ sumInl (Glue.bS X (uturn b Z)) +
    sumSnd (bK Z X) ≫ mB Z ≫ sumInr (Glue.bS X (uturn b Z))

/-- `(y, e, c) ↦ -(y, c)`. -/
def nkb : SK Z X ⟶ Glue.S X (cyl b) :=
  -(sumFst (bK Z X) ≫ X.pD ≫ sumInl (Glue.bS X (cyl b)) +
    sumSnd (bK Z X) ≫ sumSnd (bB Z) ≫ B.p ≫ sumInr (Glue.bS X (cyl b)))

omit [Linear ℚ V] in
lemma Qp_uj : (Q b).p ≫ (uturn b Z).j = (uturn b Z).j := (uturn b Z).p_comp_j

omit [HasBinaryBiproducts V] [HasFiniteBiproducts V] [Linear ℚ V] in
@[reassoc]
lemma cJ_Bp : cJ b ≫ B.p = cJ b := by simp only [SymPoincare.neg_C, cJ, add_comp, assoc,
    SymPoincare.p_idem]

omit [Linear ℚ V] in
lemma vB_mB : vB b Z ≫ mB Z = (uturn b Z).j := by
  have h : B.p ≫ Z.j = Z.j := Z.p_comp_j
  simp [vB, mB, uturn, PairSum.j, inrD, cJ, fstQ, comp_add, add_comp, comp_sub, kZ,
    reassoc_of% h]
  abel

omit [Linear ℚ V] in
lemma hka : (Q b).p ≫ Glue.u (σ (Q b)) X (uturn b Z) = v Z X ≫ nka Z X := by
  simp (config := {proj := false}) only [Glue.u, v, nka, comp_add, add_comp, assoc, sumInl_sumFst_assoc, sumInl_sumSnd_assoc,
    sumInr_sumFst_assoc, sumInr_sumSnd_assoc, zero_comp, comp_zero, add_zero, zero_add,
    reassoc_of% (Qp_β X), reassoc_of% (β_pD X), Glue.jY]
  rw [← assoc (Q b).p, Qp_uj, ← assoc (vB b Z), vB_mB]

lemma hkb : (-(Q b).p) ≫ Glue.u (σ (Q b)) X (cyl b) = v Z X ≫ nkb Z X := by
  simp (config := {proj := false}) only [Glue.u, v, nkb, comp_add, add_comp, assoc, sumInl_sumFst_assoc, sumInl_sumSnd_assoc,
    sumInr_sumFst_assoc, sumInr_sumSnd_assoc, zero_comp, comp_zero, add_zero, zero_add,
    reassoc_of% (β_pD X), Glue.jY, neg_comp, comp_neg, cyl_j]
  rw [← assoc (Q b).p, Qp_β, ← assoc (Q b).p, Qp_cJ]
  simp only [SymPoincare.neg_C, vB, assoc, add_comp, sumInl_sumSnd_assoc, zero_comp, comp_zero,
      sumInr_sumSnd_assoc, cJ_Bp_assoc, zero_add, neg_add_rev]
  abel

/-- `k_a : K ⟶ U_a`. -/
def ka : K Z X ⟶ Glue.U (σ (Q b)) X (uturn b Z) := coneMap (Q b).p (nka Z X) (hka Z X)

/-- `k_b : K ⟶ U_b`. -/
def kb : K Z X ⟶ Glue.U (σ (Q b)) X (cyl b) := coneMap (-(Q b).p) (nkb Z X) (hkb Z X)

/-- **The kernel inclusion** `k = (k_a, k_b) : K ⟶ U_a ⊕ U_b`. -/
def kK : K Z X ⟶ (bd Z X).C := ka Z X ≫ sumInl (bb Z X) + kb Z X ≫ sumInr (bb Z X)

/-! ### The degreewise retraction `t` and section `s` -/

/-- `u_a`, the gluing map of `U_a`. -/
abbrev ua := Glue.u (σ (Q b)) X (uturn b Z)

/-- `u_b`, the gluing map of `U_b`. -/
abbrev ub := Glue.u (σ (Q b)) X (cyl b)

/-- `t_a : U_a ⟶ K`, `(x, y, (e₁, e₂)) ↦ (0, 0, -e₂, 0)`. -/
def ta (n : ℤ) : (Glue.U (σ (Q b)) X (uturn b Z)).X n ⟶ (K Z X).X n :=
  -(sndX (ua Z X) n ≫ (sumSnd (Glue.bS X (uturn b Z))).f n ≫ (sndD Z).f n ≫ Z.pD.f n ≫
    (sumInl (bB Z)).f n ≫ (sumInr (bK Z X)).f n ≫ inrX (v Z X) n)

/-- `t_b : U_b ⟶ K`, `(x, y, c) ↦ -(x, y, j_Z c, c)`. -/
def tb (n : ℤ) : (Glue.U (σ (Q b)) X (cyl b)).X n ⟶ (K Z X).X n :=
  -(fstX (ub X) n (n - 1) (down_rel_pred n) ≫ (Q b).p.f (n - 1) ≫
      inlX (v Z X) (n - 1) n (down_rel_pred n)) -
    sndX (ub X) n ≫ (sumFst (Glue.bS X (cyl b))).f n ≫ X.pD.f n ≫ (sumInl (bK Z X)).f n ≫
      inrX (v Z X) n -
    sndX (ub X) n ≫ (sumSnd (Glue.bS X (cyl b))).f n ≫ B.p.f n ≫
      ((kZ Z).f n ≫ (sumInl (bB Z)).f n + (sumInr (bB Z)).f n) ≫ (sumInr (bK Z X)).f n ≫
        inrX (v Z X) n

/-- **The degreewise retraction** `t : U_a ⊕ U_b ⟶ K`. -/
def tS (n : ℤ) : (bd Z X).C.X n ⟶ (K Z X).X n :=
  (sumFst (bb Z X)).f n ≫ ta Z X n + (sumSnd (bb Z X)).f n ≫ tb Z X n

/-- `s_a : W' ⟶ U_a`, `(x, y, e) ↦ (x, y, (e, 0))`. -/
def sW (n : ℤ) : (W' Z X).X n ⟶ (Glue.U (σ (Q b)) X (uturn b Z)).X n :=
  fstX (w Z X) n (n - 1) (down_rel_pred n) ≫ (Q b).p.f (n - 1) ≫
      inlX (ua Z X) (n - 1) n (down_rel_pred n) +
    sndX (w Z X) n ≫ (sumFst (bW Z X)).f n ≫ X.pD.f n ≫
      (sumInl (Glue.bS X (uturn b Z))).f n ≫ inrX (ua Z X) n +
    sndX (w Z X) n ≫ (sumSnd (bW Z X)).f n ≫ Z.pD.f n ≫ (sumInl (PairSum.bD Z (Zn Z))).f n ≫
      (sumInr (Glue.bS X (uturn b Z))).f n ≫ inrX (ua Z X) n

/-- **The degreewise section** `s : W' ⟶ U_a ⊕ U_b`. -/
def sS (n : ℤ) : (W' Z X).X n ⟶ (bd Z X).C.X n := sW Z X n ≫ (sumInl (bb Z X)).f n

lemma sq (n : ℤ) : sS Z X n ≫ (jj Z X).f n = (pW Z X).f n := by
  have e : (sumInl (bb Z X)).f n ≫ (jj Z X).f n = (fa Z X).f n := by rw [← comp_f, inl_jj]
  rw [sS, assoc, e]
  apply ext_from_X (w Z X) (n - 1) n (down_rel_pred n)
  · simp only [SymPoincare.neg_C, sumComplex_X, homotopyCofiber_X, sW, add_f_apply, comp_f,
      sumFst_f, sumInl_f, sumSnd_f, sumInr_f, add_comp, assoc, comp_add,
      BinaryBiproduct.bicone_fst, BinaryBiproduct.bicone_inl, BinaryBiproduct.bicone_snd,
      BinaryBiproduct.bicone_inr, fa, inlX_coneMap_f, BinaryBicone.inl_fst_assoc,
      BinaryBicone.inl_snd_assoc, zero_comp, add_zero, SymPoincare.p_idem, idem_f_assoc,
      BinaryBicone.inr_fst_assoc, BinaryBicone.inr_snd_assoc, zero_add, inrX_coneMap_f,
      inlX_fstX_assoc, inlX_sndX_assoc]
  · simp only [sW, fa, inrX_coneMap_f]
    apply biprod.hom_ext' <;> simp [na, pSW]

omit [HasBinaryBiproducts V] [HasFiniteBiproducts V] [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma Qp_f_idem (n : ℤ) : (Q b).p.f n ≫ (Q b).p.f n = (Q b).p.f n := by
  rw [← comp_f, (Q b).p_idem]

lemma it (n : ℤ) : (kK Z X).f n ≫ tS Z X n = (pK Z X).f n := by
  simp only [kK, tS, add_f_apply, comp_f, add_comp, comp_add, assoc, sumInl_f_sumFst_f_assoc,
    sumInl_f_sumSnd_f_assoc, sumInr_f_sumFst_f_assoc, sumInr_f_sumSnd_f_assoc, zero_comp,
    comp_zero, add_zero, zero_add]
  apply ext_from_X (v Z X) (n - 1) n (down_rel_pred n)
  · simp only [SymPoincare.neg_C, sumComplex_X, homotopyCofiber_X, ka, ta, sumSnd_f,
      BinaryBiproduct.bicone_snd, sumInl_f, BinaryBiproduct.bicone_inl, sumInr_f,
      BinaryBiproduct.bicone_inr, comp_neg, coneMap_f_sndX_assoc, kb, neg_add_rev, tb, add_f_apply,
      comp_f, sumFst_f, add_comp, assoc, comp_add, BinaryBiproduct.bicone_fst, B_p_kZ_f_assoc,
      comp_sub, coneMap_f_fstX_assoc, neg_f_apply, neg_comp, BinaryBicone.inr_snd_assoc,
      SymPoincare.p_idem, idem_f_assoc, BinaryBicone.inl_snd_assoc, zero_comp, comp_zero, neg_zero,
      add_zero, neg_neg, BinaryBicone.inr_fst_assoc, BinaryBicone.inl_fst_assoc, zero_add,
      inlX_sndX_assoc, inlX_fstX_assoc, sub_zero, inlX_coneMap_f]
    abel
  · simp only [ka, kb, ta, tb, comp_add, inrX_coneMap_f_assoc, comp_neg, comp_sub,
      inrX_coneMap_f]
    apply biprod.hom_ext'
    · simp only [homotopyCofiber_X, SymPoincare.neg_C, nka, add_f_apply, sumComplex_X, comp_f,
        sumFst_f, BinaryBiproduct.bicone_fst, sumInl_f, BinaryBiproduct.bicone_inl, sumSnd_f,
        BinaryBiproduct.bicone_snd, sumInr_f, BinaryBiproduct.bicone_inr, inrX_sndX_assoc,
        add_comp, assoc, BinaryBicone.inl_snd_assoc, zero_comp, comp_zero,
        BinaryBicone.inr_snd_assoc, zero_add, nkb, neg_add_rev, neg_f_apply, comp_add,
        inrX_fstX_assoc, add_zero, neg_zero, neg_comp, BinaryBicone.inr_fst_assoc,
        BinaryBicone.inl_fst_assoc, PairOn.pD_idem', idem_f_assoc, sub_neg_eq_add, B_p_kZ_f_assoc,
        SymPoincare.p_idem, comp_neg, comp_sub, sub_zero, pSK]
    · apply biprod.hom_ext' <;> simp [nka, nkb, pSK, pSB, mB, inrD, sndD]

@[reassoc (attr := simp)]
lemma inl_bd_p_f (n : ℤ) : (sumInl (bb Z X)).f n ≫ (bd Z X).p.f n =
    (Glue.pU (σ (Q b)) X (uturn b Z)).f n ≫ (sumInl (bb Z X)).f n := by
  simp only [SymPoincare.neg_C, sumComplex_X, sumInl_f, BinaryBiproduct.bicone_inl, union_p,
      add_f_apply, comp_f, sumFst_f, BinaryBiproduct.bicone_fst, sumSnd_f,
      BinaryBiproduct.bicone_snd, sumInr_f, BinaryBiproduct.bicone_inr, comp_add,
      BinaryBicone.inl_fst_assoc, BinaryBicone.inl_snd_assoc, zero_comp, add_zero,
      homotopyCofiber_X]

@[reassoc (attr := simp)]
lemma inr_bd_p_f (n : ℤ) : (sumInr (bb Z X)).f n ≫ (bd Z X).p.f n =
    (Glue.pU (σ (Q b)) X (cyl b)).f n ≫ (sumInr (bb Z X)).f n := by
  simp only [SymPoincare.neg, union_p, sumComplex_X, sumInr_f, BinaryBiproduct.bicone_inr,
      add_f_apply, comp_f, sumFst_f, BinaryBiproduct.bicone_fst, sumInl_f,
      BinaryBiproduct.bicone_inl, sumSnd_f, BinaryBiproduct.bicone_snd, comp_add,
      BinaryBicone.inr_fst_assoc, zero_comp, BinaryBicone.inr_snd_assoc, zero_add,
      homotopyCofiber_X, SymPoincare.neg_C]

omit [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma uturn_pD_sndD_f (n : ℤ) : (uturn b Z).pD.f n ≫ (sndD Z).f n = (sndD Z).f n ≫ Z.pD.f n := by
  simp only [uturn, PairSum.pD, Double.Xn_pD, SymPoincare.neg_C, SymPoincare.sum_φ,
      SymPoincare.neg_φ, sumComplex_X, add_f_apply, comp_f, sumFst_f, BinaryBiproduct.bicone_fst,
      sumInl_f, BinaryBiproduct.bicone_inl, sumSnd_f, BinaryBiproduct.bicone_snd, sumInr_f,
      BinaryBiproduct.bicone_inr, sndD, add_comp, assoc, BinaryBicone.inl_snd, comp_zero,
      BinaryBicone.inr_snd, comp_id, zero_add]

omit [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma inlD_uturn_pD_f (n : ℤ) : (sumInl (PairSum.bD Z (Zn Z))).f n ≫ (uturn b Z).pD.f n =
    Z.pD.f n ≫ (sumInl (PairSum.bD Z (Zn Z))).f n := by
  simp only [uturn, PairSum.pD, Double.Xn_pD, SymPoincare.neg_C, SymPoincare.sum_φ,
      SymPoincare.neg_φ, sumComplex_X, sumInl_f, BinaryBiproduct.bicone_inl, add_f_apply, comp_f,
      sumFst_f, BinaryBiproduct.bicone_fst, sumSnd_f, BinaryBiproduct.bicone_snd, sumInr_f,
      BinaryBiproduct.bicone_inr, comp_add, BinaryBicone.inl_fst_assoc, BinaryBicone.inl_snd_assoc,
      zero_comp, add_zero]

omit [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma biprod_inl_uturn_pD_f (n : ℤ) : (biprod.inl : Z.D.X n ⟶ _) ≫ (uturn b Z).pD.f n =
    Z.pD.f n ≫ biprod.inl :=
  inlD_uturn_pD_f Z n

omit [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma biprod_inr_uturn_pD_f (n : ℤ) : (biprod.inr : (Zn Z).D.X n ⟶ _) ≫ (uturn b Z).pD.f n =
    Z.pD.f n ≫ biprod.inr := by
  simp only [uturn, PairSum.pD, Double.Xn_pD, SymPoincare.neg_C, SymPoincare.sum_φ,
      SymPoincare.neg_φ, sumComplex_X, add_f_apply, comp_f, sumFst_f, BinaryBiproduct.bicone_fst,
      sumInl_f, BinaryBiproduct.bicone_inl, sumSnd_f, BinaryBiproduct.bicone_snd, sumInr_f,
      BinaryBiproduct.bicone_inr, comp_add, BinaryBicone.inr_fst_assoc, zero_comp,
      BinaryBicone.inr_snd_assoc, zero_add]
  rfl

omit [Linear ℚ V] in
lemma ta_kar (n : ℤ) : (Glue.pU (σ (Q b)) X (uturn b Z)).f n ≫ ta Z X n ≫ (pK Z X).f n =
    ta Z X n := by
  simp only [homotopyCofiber_X, SymPoincare.neg_C, ta, sumComplex_X, sumSnd_f,
      BinaryBiproduct.bicone_snd, sumInl_f, BinaryBiproduct.bicone_inl, sumInr_f,
      BinaryBiproduct.bicone_inr, neg_comp, assoc, inrX_coneMap_f, pSK, pSB, add_comp, comp_add,
      add_f_apply, comp_f, sumFst_f, BinaryBiproduct.bicone_fst, BinaryBicone.inr_fst_assoc,
      zero_comp, BinaryBicone.inr_snd_assoc, zero_add, BinaryBicone.inl_fst_assoc,
      BinaryBicone.inl_snd_assoc, add_zero, PairOn.pD_idem', idem_f_assoc, comp_neg,
      coneMap_f_sndX_assoc, Glue.pS, comp_zero, uturn_pD_sndD_f_assoc]

lemma tb_kar (n : ℤ) : (Glue.pU (σ (Q b)) X (cyl b)).f n ≫ tb Z X n ≫ (pK Z X).f n =
    tb Z X n := by
  simp only [homotopyCofiber_X, SymPoincare.neg_C, tb, sumComplex_X, add_f_apply, comp_f, sumFst_f,
      sumInl_f, sumSnd_f, sumInr_f, add_comp, assoc, comp_add, neg_add_rev,
      BinaryBiproduct.bicone_fst, BinaryBiproduct.bicone_inl, BinaryBiproduct.bicone_snd,
      BinaryBiproduct.bicone_inr, B_p_kZ_f_assoc, sub_comp, neg_comp, inlX_coneMap_f,
      BinaryBicone.inr_fst_assoc, zero_comp, BinaryBicone.inr_snd_assoc, zero_add,
      SymPoincare.p_idem, idem_f_assoc, BinaryBicone.inl_fst_assoc, BinaryBicone.inl_snd_assoc,
      add_zero, inrX_coneMap_f, pSK, pSB, PairOn.pD_idem', kZ_pD_f_assoc, comp_sub, comp_neg,
      coneMap_f_fstX_assoc, comp_zero, coneMap_f_sndX_assoc, Glue.pS, cyl_pD]

lemma t_kar (n : ℤ) : (bd Z X).p.f n ≫ tS Z X n ≫ (pK Z X).f n = tS Z X n := by
  refine biprod.hom_ext' _ _ ?_ ?_
  · change (sumInl (bb Z X)).f n ≫ _ = (sumInl (bb Z X)).f n ≫ _
    simp only [tS, inl_bd_p_f_assoc, comp_add, sumInl_f_sumFst_f_assoc, sumInl_f_sumSnd_f_assoc,
      zero_comp, add_zero, add_comp, assoc, comp_zero]
    exact ta_kar Z X n
  · change (sumInr (bb Z X)).f n ≫ _ = (sumInr (bb Z X)).f n ≫ _
    simp only [tS, inr_bd_p_f_assoc, comp_add, sumInr_f_sumFst_f_assoc, sumInr_f_sumSnd_f_assoc,
      zero_comp, zero_add, add_comp, assoc, comp_zero]
    exact tb_kar Z X n

omit [Linear ℚ V] in
lemma sW_kar (n : ℤ) : (pW Z X).f n ≫ sW Z X n ≫ (Glue.pU (σ (Q b)) X (uturn b Z)).f n =
    sW Z X n := by
  simp only [homotopyCofiber_X, SymPoincare.neg_C, sW, sumComplex_X, add_f_apply, comp_f, sumFst_f,
      sumInl_f, sumSnd_f, sumInr_f, add_comp, assoc, comp_add, BinaryBiproduct.bicone_fst,
      BinaryBiproduct.bicone_inl, BinaryBiproduct.bicone_snd, BinaryBiproduct.bicone_inr,
      inlX_coneMap_f, BinaryBicone.inl_fst_assoc, BinaryBicone.inl_snd_assoc, zero_comp, add_zero,
      SymPoincare.p_idem, idem_f_assoc, BinaryBicone.inr_fst_assoc, BinaryBicone.inr_snd_assoc,
      zero_add, inrX_coneMap_f, Glue.pS, PairOn.pD_idem', biprod_inl_uturn_pD_f_assoc,
      coneMap_f_fstX_assoc, comp_zero, coneMap_f_sndX_assoc, pSW]

lemma s_kar (n : ℤ) : (pW Z X).f n ≫ sS Z X n ≫ (bd Z X).p.f n = sS Z X n := by
  simp (config := {proj := false}) only [sS, assoc, inl_bd_p_f]
  rw [← assoc, ← assoc, assoc _ (sW Z X n), sW_kar]

omit [Linear ℚ V] in
lemma totA (n : ℤ) : ta Z X n ≫ (ka Z X).f n + (fa Z X).f n ≫ sW Z X n =
    (Glue.pU (σ (Q b)) X (uturn b Z)).f n := by
  apply ext_from_X (ua Z X) (n - 1) n (down_rel_pred n)
  · simp only [SymPoincare.neg_C, sumComplex_X, homotopyCofiber_X, ta, sumSnd_f,
      BinaryBiproduct.bicone_snd, sumInl_f, BinaryBiproduct.bicone_inl, sumInr_f,
      BinaryBiproduct.bicone_inr, ka, neg_comp, assoc, inrX_coneMap_f, fa, sW, add_f_apply, comp_f,
      sumFst_f, add_comp, comp_add, BinaryBiproduct.bicone_fst, coneMap_f_fstX_assoc,
      BinaryBicone.inl_fst_assoc, SymPoincare.p_idem, idem_f_assoc, BinaryBicone.inr_fst_assoc,
      zero_comp, comp_zero, add_zero, BinaryBicone.inl_snd_assoc, BinaryBicone.inr_snd_assoc,
      zero_add, coneMap_f_sndX_assoc, comp_neg, inlX_sndX_assoc, neg_zero, inlX_fstX_assoc,
      inlX_coneMap_f]
  · simp only [ta, ka, fa, sW, comp_add, inrX_coneMap_f_assoc, assoc, comp_neg, inrX_coneMap_f, neg_comp, inrX_sndX_assoc, inrX_fstX_assoc, zero_comp]
    apply biprod.hom_ext'
    · simp only [homotopyCofiber_X, SymPoincare.neg_C, sumSnd_f, BinaryBiproduct.bicone_snd,
        sumInl_f, BinaryBiproduct.bicone_inl, sumInr_f, sumComplex_X, BinaryBiproduct.bicone_inr,
        nka, add_f_apply, comp_f, sumFst_f, BinaryBiproduct.bicone_fst, add_comp, assoc, comp_add,
        BinaryBicone.inr_fst_assoc, zero_comp, BinaryBicone.inr_snd_assoc, zero_add, na, comp_zero,
        BinaryBicone.inl_fst_assoc, PairOn.pD_idem', idem_f_assoc, add_zero,
        BinaryBicone.inl_snd_assoc, comp_neg, neg_zero, Glue.pS]
    · apply biprod.hom_ext' <;> simp [nka, na, Glue.pS, mB, inrD, sndD, fold]; rfl

lemma totB (n : ℤ) : ta Z X n ≫ (kb Z X).f n = 0 := by
  simp only [homotopyCofiber_X, SymPoincare.neg_C, ta, sumComplex_X, sumSnd_f,
      BinaryBiproduct.bicone_snd, sumInl_f, BinaryBiproduct.bicone_inl, sumInr_f,
      BinaryBiproduct.bicone_inr, kb, neg_add_rev, nkb, neg_comp, assoc, inrX_coneMap_f,
      add_f_apply, neg_f_apply, comp_f, sumFst_f, BinaryBiproduct.bicone_fst, add_comp, comp_add,
      comp_neg, BinaryBicone.inr_snd_assoc, BinaryBicone.inr_fst_assoc, zero_comp, neg_zero,
      add_zero, BinaryBicone.inl_snd_assoc, comp_zero]

lemma totC (n : ℤ) : tb Z X n ≫ (ka Z X).f n + (fb Z X).f n ≫ sW Z X n = 0 := by
  apply ext_from_X (ub X) (n - 1) n (down_rel_pred n)
  · simp only [SymPoincare.neg_C, sumComplex_X, homotopyCofiber_X, tb, add_f_apply, comp_f,
      sumFst_f, sumInl_f, sumSnd_f, sumInr_f, add_comp, assoc, comp_add, neg_add_rev,
      BinaryBiproduct.bicone_fst, BinaryBiproduct.bicone_inl, BinaryBiproduct.bicone_snd,
      BinaryBiproduct.bicone_inr, B_p_kZ_f_assoc, ka, sub_comp, neg_comp, inlX_coneMap_f,
      BinaryBicone.inr_fst_assoc, zero_comp, BinaryBicone.inr_snd_assoc, zero_add,
      SymPoincare.p_idem, idem_f_assoc, BinaryBicone.inl_fst_assoc, BinaryBicone.inl_snd_assoc,
      add_zero, inrX_coneMap_f, fb, sW, coneMap_f_fstX_assoc, comp_zero, coneMap_f_sndX_assoc,
      comp_sub, comp_neg, inlX_fstX_assoc, inlX_sndX_assoc, sub_zero, add_neg_add_add_cancel,
      neg_add_cancel]
  · simp only [tb, ka, fb, sW, comp_add, inrX_coneMap_f_assoc, assoc, comp_neg, add_comp,
      inrX_coneMap_f, neg_comp, inrX_sndX_assoc, inrX_fstX_assoc, zero_comp, comp_sub,
      sub_comp]
    apply biprod.hom_ext' <;> simp [nka, nb, mB, inrD]

lemma totD (n : ℤ) : tb Z X n ≫ (kb Z X).f n = (Glue.pU (σ (Q b)) X (cyl b)).f n := by
  apply ext_from_X (ub X) (n - 1) n (down_rel_pred n)
  · simp only [SymPoincare.neg_C, sumComplex_X, homotopyCofiber_X, tb, add_f_apply, comp_f,
      sumFst_f, sumInl_f, sumSnd_f, sumInr_f, add_comp, assoc, comp_add, neg_add_rev,
      BinaryBiproduct.bicone_fst, BinaryBiproduct.bicone_inl, BinaryBiproduct.bicone_snd,
      BinaryBiproduct.bicone_inr, B_p_kZ_f_assoc, kb, sub_comp, neg_comp, inlX_coneMap_f,
      neg_f_apply, comp_neg, BinaryBicone.inr_snd_assoc, BinaryBicone.inr_fst_assoc, zero_comp,
      neg_zero, add_zero, SymPoincare.p_idem, idem_f_assoc, neg_neg, BinaryBicone.inl_snd_assoc,
      BinaryBicone.inl_fst_assoc, zero_add, inrX_coneMap_f, comp_sub, inlX_fstX_assoc,
      inlX_sndX_assoc, sub_zero]
    abel
  · simp only [tb, kb, comp_add, assoc, comp_neg, add_comp,
      inrX_coneMap_f, neg_comp, inrX_sndX_assoc, inrX_fstX_assoc, zero_comp, comp_sub,
      sub_comp]
    apply biprod.hom_ext' <;> simp [nkb, Glue.pS, cyl_pD]

@[reassoc (attr := simp)]
lemma inl_jj_f (n : ℤ) : (sumInl (bb Z X)).f n ≫ (jj Z X).f n = (fa Z X).f n := by
  rw [← comp_f, inl_jj]

@[reassoc (attr := simp)]
lemma inr_jj_f (n : ℤ) : (sumInr (bb Z X)).f n ≫ (jj Z X).f n = (fb Z X).f n := by
  rw [← comp_f, inr_jj]

lemma total (n : ℤ) : tS Z X n ≫ (kK Z X).f n + (jj Z X).f n ≫ sS Z X n = (bd Z X).p.f n := by
  refine biprod.hom_ext' _ _ ?_ ?_
  · change (sumInl (bb Z X)).f n ≫ _ = (sumInl (bb Z X)).f n ≫ _
    have e : (sumInl (bb Z X)).f n ≫ (tS Z X n ≫ (kK Z X).f n + (jj Z X).f n ≫ sS Z X n) =
        (ta Z X n ≫ (ka Z X).f n + (fa Z X).f n ≫ sW Z X n) ≫ (sumInl (bb Z X)).f n +
          (ta Z X n ≫ (kb Z X).f n) ≫ (sumInr (bb Z X)).f n := by
      simp only [tS, sS, kK, comp_add, add_comp, assoc, sumInl_f_sumFst_f_assoc,
        sumInl_f_sumSnd_f_assoc, zero_comp, add_zero, add_f_apply, comp_f, inl_jj_f_assoc]
      abel
    rw [e, totA, totB, zero_comp, add_zero, inl_bd_p_f]
  · change (sumInr (bb Z X)).f n ≫ _ = (sumInr (bb Z X)).f n ≫ _
    have e : (sumInr (bb Z X)).f n ≫ (tS Z X n ≫ (kK Z X).f n + (jj Z X).f n ≫ sS Z X n) =
        (tb Z X n ≫ (ka Z X).f n + (fb Z X).f n ≫ sW Z X n) ≫ (sumInl (bb Z X)).f n +
          (tb Z X n ≫ (kb Z X).f n) ≫ (sumInr (bb Z X)).f n := by
      simp only [tS, sS, kK, comp_add, add_comp, assoc, sumInr_f_sumFst_f_assoc,
        sumInr_f_sumSnd_f_assoc, zero_comp, zero_add, add_f_apply, comp_f, inr_jj_f_assoc]
      abel
    rw [e, totC, totD, zero_comp, zero_add, inr_bd_p_f]

/-- **The U-turn kernel sequence** `0 → K → U_a ⊕ U_b → W' → 0`, Kar degreewise split. -/
def split : KarSplit (pK Z X) (bd Z X).p (pW Z X) (kK Z X) (jj Z X) where
  t := tS Z X
  s := sS Z X
  t_kar := t_kar Z X
  s_kar := s_kar Z X
  it := it Z X
  sq := sq Z X
  total := total Z X

end UTurn

end

end HSFormal.LTheory

end

end _Consolidated_002
