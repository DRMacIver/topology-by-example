/-
Adapted from DifferentialGeometry v1.0.0 for Topology by Example.
Separate subdivision and omit alternative arguments with permuted flags.
Modified by Codex (OpenAI) under the direction of David R. MacIver.
-/
/-
Copyright (c) 2026 DifferentialGeometry contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: DifferentialGeometry contributors
-/
module

public import DifferentialGeometry.Topology.PiecewiseLinear.Orientation.Relative
public import DifferentialGeometry.Topology.PiecewiseLinear.AffineOrientation
import all Mathlib.Algebra.CharZero.Defs
import all Mathlib.Algebra.Group.Action.Pi
import all Mathlib.Algebra.Group.Basic
import all Mathlib.Algebra.Group.Int.Defs
import all Mathlib.Algebra.Group.Nat.Defs
import all Mathlib.Algebra.Group.Nat.Even
import all Mathlib.Algebra.Group.Semigroup
import all Mathlib.Algebra.GroupWithZero.Defs
import all Mathlib.Algebra.GroupWithZero.Nat
import all Mathlib.Algebra.GroupWithZero.Units.Fintype
import all Mathlib.Algebra.Module.Defs
import all Mathlib.Algebra.Module.Pi
import all Mathlib.Algebra.Module.Prod
import all Mathlib.Algebra.Notation.Defs
import all Mathlib.Algebra.Notation.Prod
import all Mathlib.Algebra.Order.Group.Defs
import all Mathlib.Algebra.Order.Group.Int
import all Mathlib.Algebra.Order.Group.Nat
import all Mathlib.Algebra.Order.IsBotOne
import all Mathlib.Algebra.Order.Monoid.Defs
import all Mathlib.Algebra.Order.Ring.Defs
import all Mathlib.Algebra.Order.Ring.Int
import all Mathlib.Algebra.Order.Ring.Nat
import all Mathlib.Algebra.Ring.Commute
import all Mathlib.Algebra.Ring.Defs
import all Mathlib.Algebra.Ring.Int.Defs
import all Mathlib.Algebra.Ring.Nat
import all Mathlib.Algebra.Ring.Units
import all Mathlib.Analysis.Normed.Group.Constructions
import all Mathlib.Analysis.Normed.Group.Defs
import all Mathlib.Analysis.Normed.Group.Real
import all Mathlib.Analysis.Normed.Group.Uniform
import all Mathlib.Analysis.RCLike.Lemmas
import all Mathlib.Data.Finset.BooleanAlgebra
import all Mathlib.Data.Finset.Lattice.Basic
import all Mathlib.Data.Finset.SDiff
import all Mathlib.Basic.FunLike.Basic
import all Mathlib.Basic.FunLike.Embedding
import all Mathlib.Basic.FunLike.Equiv
import all Mathlib.Data.Int.Basic
import all Mathlib.Data.Int.Order.Basic
import all Mathlib.Data.Nat.Basic
import all Mathlib.Order.Prod.Lex.Basic
import all Mathlib.Data.Set.BooleanAlgebra
import all Mathlib.Data.Set.Image
import all Mathlib.Data.ZMod.IntUnitsPower
import all Mathlib.GroupTheory.GroupAction.Ring
import all Mathlib.Order.BooleanAlgebra.Basic
import all Mathlib.Order.BourbakiWitt
import all Mathlib.Order.Interval.Finset.Fin
import all Mathlib.Order.Interval.Finset.Nat
import all Mathlib.Order.Notation
import all Mathlib.RingTheory.Finiteness.Prod
import all Mathlib.Tactic.Linarith.Lemmas
import all Mathlib.Tactic.LinearCombination.Lemmas
import all Mathlib.Tactic.NormNum.Basic
import all Mathlib.Tactic.NormNum.Eq
import all Mathlib.Tactic.NormNum.Result
import all Mathlib.Tactic.Ring.Basic
import all Mathlib.Tactic.Ring.Common
import all Mathlib.Topology.Algebra.Group.Defs

@[expose] public section

open Set

namespace DifferentialGeometry.Topology.PiecewiseLinear

variable {E : Type*}

section

variable {E F G : Type*}
  [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]
  [NormedAddCommGroup G] [NormedSpace ℝ G]

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

open Classical in
theorem relDerived_bot_eq_barycentricSubdivision
    (K : Geometry.SimplicialComplex ℝ E) :
    relDerived (show (⊥ : Geometry.SimplicialComplex ℝ E).faces ⊆ K.faces by
          rw [Geometry.SimplicialComplex.faces_bot]
          exact Set.empty_subset K.faces)
        (IsSubdivision.refl (⊥ : Geometry.SimplicialComplex ℝ E))
        (centroid_mem_openSimplex_of_mem_faces K) =
      barycentricSubdivision K := by
  apply Geometry.SimplicialComplex.ext
  ext f
  constructor
  · rintro ⟨τ, d, h, rfl⟩
    have hτ : τ = ∅ := by
      rcases h.base with hτ | hτ
      · exact hτ
      · rw [Geometry.SimplicialComplex.faces_bot] at hτ
        exact False.elim (Set.notMem_empty τ hτ)
    have hd : d.Nonempty := by
      rcases h.nonempty with hτne | hd
      · exact False.elim (hτne.ne_empty hτ)
      · exact hd
    rw [hτ, Finset.empty_union]
    exact ⟨d, h.flag, hd, rfl⟩
  · rintro ⟨d, hd, hdne, rfl⟩
    refine ⟨∅, d, ?_, by simp⟩
    exact {
      base := Or.inl rfl
      flag := hd
      notMem := by
        intro s hs
        rw [Geometry.SimplicialComplex.faces_bot]
        exact Set.notMem_empty s
      subset := by simp
      nonempty := Or.inr hdne }

open Classical in
noncomputable def CoherentOrientation.barycentricSubdivision
    [FiniteDimensional ℝ E]
    {n : ℕ} {K : Geometry.SimplicialComplex ℝ E} [Finite K.faces]
    (o : CoherentOrientation (n + 1) K)
    (hK : IsCombinatorialManifoldWithBoundary (n + 1) K) :
    CoherentOrientation (n + 1) (PiecewiseLinear.barycentricSubdivision K) := by
  let L : Geometry.SimplicialComplex ℝ E := ⊥
  let hLK : L.faces ⊆ K.faces := by
    intro s hs
    change s ∈ (⊥ : Geometry.SimplicialComplex ℝ E).faces at hs
    rw [Geometry.SimplicialComplex.faces_bot] at hs
    exact False.elim (Set.notMem_empty s hs)
  let hLcard : ∀ s ∈ L.faces, s.card ≤ n + 1 := by
    intro s hs
    change s ∈ (⊥ : Geometry.SimplicialComplex ℝ E).faces at hs
    rw [Geometry.SimplicialComplex.faces_bot] at hs
    exact False.elim (Set.notMem_empty s hs)
  let hLfinite : Finite L.faces := by
    change Finite (↥(⊥ : Geometry.SimplicialComplex ℝ E).faces)
    rw [Geometry.SimplicialComplex.faces_bot]
    exact Set.finite_empty.to_subtype
  let _ : Finite L.faces := hLfinite
  let R := relDerived hLK (IsSubdivision.refl L)
    (centroid_mem_openSimplex_of_mem_faces K)
  let oR := o.relativeSubdivision hK hLK hLcard
  have hR : R = PiecewiseLinear.barycentricSubdivision K := by
    change relDerived hLK (IsSubdivision.refl L)
        (centroid_mem_openSimplex_of_mem_faces K) =
          PiecewiseLinear.barycentricSubdivision K
    have hLK' : hLK = (show (⊥ : Geometry.SimplicialComplex ℝ E).faces ⊆ K.faces by
        rw [Geometry.SimplicialComplex.faces_bot]
        exact Set.empty_subset K.faces) := Subsingleton.elim _ _
    rw [hLK']
    exact relDerived_bot_eq_barycentricSubdivision K
  have hR' : relDerived hLK (IsSubdivision.refl L)
      (centroid_mem_openSimplex_of_mem_faces K) =
        PiecewiseLinear.barycentricSubdivision K := hR
  refine {
    vertexOrder := oR.vertexOrder
    sign := oR.sign
    sign_top := ?_
    coherent := ?_ }
  · intro s hs hscard
    apply oR.sign_top s
    · rw [hR']
      exact hs
    · exact hscard
  · intro t ht htcard hne
    have htR : t ∈ R.faces := by
      rw [hR]
      exact ht
    have hneR :
        (faceCofaces (relDerived hLK (IsSubdivision.refl L)
          (centroid_mem_openSimplex_of_mem_faces K)) t ((n + 1) + 1)).card ≠ 1 := by
      simpa only [hR'] using hne
    have hzero := oR.coherent t htR htcard hneR
    simpa only [hR'] using hzero

open Classical in
theorem IsOrientable.barycentricSubdivision
    [FiniteDimensional ℝ E]
    {n : ℕ} {K : Geometry.SimplicialComplex ℝ E} [Finite K.faces]
    (h : IsOrientable (n + 1) K)
    (hK : IsCombinatorialManifoldWithBoundary (n + 1) K) :
    IsOrientable (n + 1) (PiecewiseLinear.barycentricSubdivision K) := by
  obtain ⟨o⟩ := h
  exact ⟨o.barycentricSubdivision hK⟩

end

noncomputable def orderChangePermutation
    (r₁ r₂ : LinearOrder E) (s : Finset E) : Equiv.Perm (Fin s.card) := by
  let e₁ : Fin s.card ≃ s := by
    let _ := r₁
    exact (Finset.orderIsoOfFin s rfl).toEquiv
  let e₂ : Fin s.card ≃ s := by
    let _ := r₂
    exact (Finset.orderIsoOfFin s rfl).toEquiv
  exact e₁.trans e₂.symm

noncomputable def orderChangeSign
    (r₁ r₂ : LinearOrder E) (s : Finset E) : ℤ :=
  (Equiv.Perm.sign (orderChangePermutation r₁ r₂ s) : ℤ)

open Classical in
theorem orderIsoOfFin_symm_eq_incidenceIndex
    (r : LinearOrder E) (s : Finset E) {v : E} (hv : v ∈ s) :
    (((Finset.orderIsoOfFin s rfl).symm ⟨v, hv⟩ : Fin s.card) : ℕ) =
      Homology.incidenceIndex r s v := by
  let _ := r
  let e := Finset.orderIsoOfFin s rfl
  let p : Fin s.card := e.symm ⟨v, hv⟩
  have hfilter : s.filter (fun w => w < v) =
      (Finset.Iio p).image (fun i => (e i).1) := by
    ext w
    simp only [Finset.mem_filter, Finset.mem_image, Finset.mem_Iio]
    constructor
    · rintro ⟨hw, hwv⟩
      let i : Fin s.card := e.symm ⟨w, hw⟩
      refine ⟨i, ?_, ?_⟩
      · apply (e.lt_iff_lt).mp
        change (e i).1 < (e p).1
        simpa [i, p] using hwv
      · simp [i]
    · rintro ⟨i, hip, rfl⟩
      refine ⟨(e i).2, ?_⟩
      have hlt : e i < e p := e.strictMono hip
      change (e i).1 < (e p).1 at hlt
      simpa [p] using hlt
  change _ = (s.filter fun w => w < v).card
  rw [hfilter, Finset.card_image_of_injective]
  · exact (Fin.card_Iio p).symm
  · exact Subtype.val_injective.comp e.injective

private noncomputable def orderChangePermutationOfCard
    (r₁ r₂ : LinearOrder E) (s : Finset E) {N : ℕ} (h : s.card = N) :
    Equiv.Perm (Fin N) := by
  let e₁ : Fin N ≃ s := by
    let _ := r₁
    exact (Finset.orderIsoOfFin s h).toEquiv
  let e₂ : Fin N ≃ s := by
    let _ := r₂
    exact (Finset.orderIsoOfFin s h).toEquiv
  exact e₁.trans e₂.symm

private noncomputable def orderChangeSignOfCard
    (r₁ r₂ : LinearOrder E) (s : Finset E) {N : ℕ} (h : s.card = N) : ℤ :=
  (Equiv.Perm.sign (orderChangePermutationOfCard r₁ r₂ s h) : ℤ)

open Classical in
private theorem orderChangeSignOfCard_eq
    (r₁ r₂ : LinearOrder E) (s : Finset E) {N : ℕ} (h : s.card = N) :
    orderChangeSignOfCard r₁ r₂ s h = orderChangeSign r₁ r₂ s := by
  subst N
  rfl

open Classical in
private theorem orderEmbOfFin_erase_apply
    (r : LinearOrder E) (s : Finset E) {n : ℕ} (hs : s.card = n + 1)
    {v : E} (hv : v ∈ s)
    (ht : (@Finset.erase E (Classical.decEq E) s v).card = n) (i : Fin n) :
    let p := (Finset.orderIsoOfFin s hs).symm ⟨v, hv⟩
    Finset.orderEmbOfFin (@Finset.erase E (Classical.decEq E) s v) ht i =
      Finset.orderEmbOfFin s hs
        (Fin.cycleIcc p (Fin.last n) i.castSucc) := by
  let _ := r
  let e := Finset.orderEmbOfFin s hs
  let p := (Finset.orderIsoOfFin s hs).symm ⟨v, hv⟩
  have hp : p ≤ Fin.last n := Fin.le_last p
  have hcycle (j : Fin n) :
      Fin.cycleIcc p (Fin.last n) j.castSucc = p.succAbove j := by
    simpa [Function.comp_apply] using congrFun
      (Fin.cycleIcc_comp_succAbove p (Fin.last n) hp) j
  have hmem (j : Fin n) :
      e (p.succAbove j) ∈ @Finset.erase E (Classical.decEq E) s v := by
    apply (@Finset.mem_erase E (Classical.decEq E) (e (p.succAbove j)) v s).mpr
    refine ⟨?_, Finset.orderEmbOfFin_mem s hs _⟩
    intro heq
    have hpval : e p = v := by
      change ((Finset.orderIsoOfFin s hs) p).1 = v
      simp [p]
    have := e.injective (heq.trans hpval.symm)
    exact Fin.succAbove_ne p j this
  have heq : (fun j : Fin n => e (p.succAbove j)) =
      Finset.orderEmbOfFin (@Finset.erase E (Classical.decEq E) s v) ht := by
    apply Finset.orderEmbOfFin_unique ht hmem
    exact e.strictMono.comp (Fin.strictMono_succAbove p)
  change Finset.orderEmbOfFin (@Finset.erase E (Classical.decEq E) s v) ht i =
    e (Fin.cycleIcc p (Fin.last n) i.castSucc)
  rw [hcycle]
  exact congrFun heq i |>.symm

noncomputable def orderPositionOfCard
    (r : LinearOrder E) (s : Finset E) {N : ℕ} (h : s.card = N)
    (v : E) (hv : v ∈ s) : Fin N := by
  let _ := r
  exact (Finset.orderIsoOfFin s h).symm ⟨v, hv⟩

open Classical in
private theorem orderChangePermutationOfCard_apply_orderPosition
    (r₁ r₂ : LinearOrder E) (s : Finset E) {N : ℕ} (h : s.card = N)
    (v : E) (hv : v ∈ s) :
    orderChangePermutationOfCard r₁ r₂ s h
        (orderPositionOfCard r₁ s h v hv) =
      orderPositionOfCard r₂ s h v hv := by
  unfold orderChangePermutationOfCard orderPositionOfCard
  simp

private noncomputable def normalizedOrderChangePermutation
    (r₁ r₂ : LinearOrder E) (s : Finset E) {n : ℕ} (h : s.card = n + 1)
    (v : E) (hv : v ∈ s) : Equiv.Perm (Fin (n + 1)) :=
  let p₁ := orderPositionOfCard r₁ s h v hv
  let p₂ := orderPositionOfCard r₂ s h v hv
  ((Fin.cycleIcc p₁ (Fin.last n)).trans
    (orderChangePermutationOfCard r₁ r₂ s h)).trans
      (Fin.cycleIcc p₂ (Fin.last n)).symm

open Classical in
private theorem normalizedOrderChangePermutation_last
    (r₁ r₂ : LinearOrder E) (s : Finset E) {n : ℕ} (h : s.card = n + 1)
    (v : E) (hv : v ∈ s) :
    normalizedOrderChangePermutation r₁ r₂ s h v hv (Fin.last n) =
      Fin.last n := by
  unfold normalizedOrderChangePermutation
  simp only [Equiv.trans_apply]
  rw [Fin.cycleIcc_of_last (Fin.le_last _),
    orderChangePermutationOfCard_apply_orderPosition]
  apply (Fin.cycleIcc (orderPositionOfCard r₂ s h v hv) (Fin.last n)).injective
  rw [Equiv.apply_symm_apply, Fin.cycleIcc_of_last (Fin.le_last _)]

private noncomputable def orderValueOfCard
    (r : LinearOrder E) (s : Finset E) {N : ℕ} (h : s.card = N)
    (i : Fin N) : E := by
  let _ := r
  exact Finset.orderEmbOfFin s h i

open Classical in
private theorem orderValueOfCard_orderChangePermutation
    (r₁ r₂ : LinearOrder E) (s : Finset E) {N : ℕ} (h : s.card = N)
    (i : Fin N) :
    orderValueOfCard r₂ s h (orderChangePermutationOfCard r₁ r₂ s h i) =
      orderValueOfCard r₁ s h i := by
  let e₁ : Fin N ≃ s := by
    let _ := r₁
    exact (Finset.orderIsoOfFin s h).toEquiv
  let e₂ : Fin N ≃ s := by
    let _ := r₂
    exact (Finset.orderIsoOfFin s h).toEquiv
  unfold orderValueOfCard orderChangePermutationOfCard
  change (e₂ (e₂.symm (e₁ i))).1 = (e₁ i).1
  rw [Equiv.apply_symm_apply]

open Classical in
private theorem orderValueOfCard_erase_apply
    (r : LinearOrder E) (s : Finset E) {n : ℕ} (hs : s.card = n + 1)
    {v : E} (hv : v ∈ s)
    (ht : (@Finset.erase E (Classical.decEq E) s v).card = n) (i : Fin n) :
    orderValueOfCard r (@Finset.erase E (Classical.decEq E) s v) ht i =
      orderValueOfCard r s hs
        (Fin.cycleIcc (orderPositionOfCard r s hs v hv) (Fin.last n) i.castSucc) := by
  let _ := r
  exact orderEmbOfFin_erase_apply r s hs hv ht i

open Classical in
private theorem normalizedOrderChangePermutation_apply_castSucc
    (r₁ r₂ : LinearOrder E) (s : Finset E) {n : ℕ} (hs : s.card = n + 1)
    (v : E) (hv : v ∈ s)
    (ht : (@Finset.erase E (Classical.decEq E) s v).card = n) (i : Fin n) :
    normalizedOrderChangePermutation r₁ r₂ s hs v hv i.castSucc =
      (orderChangePermutationOfCard r₁ r₂
        (@Finset.erase E (Classical.decEq E) s v) ht i).castSucc := by
  let p₁ := orderPositionOfCard r₁ s hs v hv
  let p₂ := orderPositionOfCard r₂ s hs v hv
  let q₁ := Fin.cycleIcc p₁ (Fin.last n)
  let q₂ := Fin.cycleIcc p₂ (Fin.last n)
  let σ := orderChangePermutationOfCard r₁ r₂ s hs
  let t := @Finset.erase E (Classical.decEq E) s v
  let τ := orderChangePermutationOfCard r₁ r₂ t ht
  have hq₁ (j : Fin n) : q₁ j.castSucc = p₁.succAbove j := by
    simpa [q₁, Function.comp_apply] using congrFun
      (Fin.cycleIcc_comp_succAbove p₁ (Fin.last n) (Fin.le_last _)) j
  have hq₂ (j : Fin n) : q₂ j.castSucc = p₂.succAbove j := by
    simpa [q₂, Function.comp_apply] using congrFun
      (Fin.cycleIcc_comp_succAbove p₂ (Fin.last n) (Fin.le_last _)) j
  change q₂.symm (σ (q₁ i.castSucc)) = (τ i).castSucc
  apply q₂.injective
  rw [Equiv.apply_symm_apply, hq₂]
  apply (show Function.Injective (orderValueOfCard r₂ s hs) by
    unfold orderValueOfCard
    let _ := r₂
    exact (Finset.orderEmbOfFin s hs).injective)
  calc
    orderValueOfCard r₂ s hs (σ (q₁ i.castSucc)) =
        orderValueOfCard r₁ s hs (q₁ i.castSucc) :=
      orderValueOfCard_orderChangePermutation r₁ r₂ s hs _
    _ = orderValueOfCard r₁ t ht i := by
      simpa [t, p₁, q₁] using
        (orderValueOfCard_erase_apply r₁ s hs hv ht i).symm
    _ = orderValueOfCard r₂ t ht (τ i) := by
      exact (orderValueOfCard_orderChangePermutation r₁ r₂ t ht i).symm
    _ = orderValueOfCard r₂ s hs (p₂.succAbove (τ i)) := by
      calc
        orderValueOfCard r₂ t ht (τ i) =
            orderValueOfCard r₂ s hs (q₂ (τ i).castSucc) := by
          simpa [t, p₂, q₂] using
            orderValueOfCard_erase_apply r₂ s hs hv ht (τ i)
        _ = _ := by rw [hq₂]

open Classical in
private theorem eraseLastPermutation_normalizedOrderChangePermutation
    (r₁ r₂ : LinearOrder E) (s : Finset E) {n : ℕ} (hs : s.card = n + 1)
    (v : E) (hv : v ∈ s)
    (ht : (@Finset.erase E (Classical.decEq E) s v).card = n) :
    SphereSeparation.eraseLastPermutation
        (normalizedOrderChangePermutation r₁ r₂ s hs v hv) =
      orderChangePermutationOfCard r₁ r₂
        (@Finset.erase E (Classical.decEq E) s v) ht := by
  apply Equiv.ext
  intro i
  have h := SphereSeparation.succAbove_eraseLastPermutation
    (normalizedOrderChangePermutation r₁ r₂ s hs v hv) i
  rw [normalizedOrderChangePermutation_last] at h
  simp only [Fin.succAbove_last_apply] at h
  rw [normalizedOrderChangePermutation_apply_castSucc r₁ r₂ s hs v hv ht i] at h
  exact Fin.castSucc_injective _ h

private theorem negOne_pow_tsub_mul_negOne_pow_tsub
    {n a b : ℕ} (ha : a ≤ n) (hb : b ≤ n) :
    (-1 : ℤˣ) ^ (n - a) * (-1 : ℤˣ) ^ (n - b) =
      (-1 : ℤˣ) ^ (a + b) := by
  let A : ℤˣ := (-1 : ℤˣ) ^ (n - a) * (-1 : ℤˣ) ^ (n - b)
  let C : ℤˣ := (-1 : ℤˣ) ^ (a + b)
  have hsum : (n - a) + (n - b) + (a + b) = 2 * n := by omega
  have hAC : A * C = 1 := by
    dsimp only [A, C]
    rw [← pow_add, ← pow_add, hsum]
    rw [pow_mul]
    norm_num
  have hCC : C * C = 1 := by
    dsimp only [C]
    rw [← pow_add, ← two_mul, pow_mul]
    norm_num
  calc
    A = A * 1 := (mul_one A).symm
    _ = A * (C * C) := by rw [hCC]
    _ = (A * C) * C := by ac_rfl
    _ = 1 * C := by rw [hAC]
    _ = C := one_mul C

open Classical in
private theorem orderPositionOfCard_eq_incidenceIndex
    (r : LinearOrder E) (s : Finset E) {N : ℕ} (h : s.card = N)
    (v : E) (hv : v ∈ s) :
    (orderPositionOfCard r s h v hv : ℕ) = Homology.incidenceIndex r s v := by
  subst N
  exact orderIsoOfFin_symm_eq_incidenceIndex r s hv

open Classical in
private theorem sign_orderChangePermutationOfCard_erase
    (r₁ r₂ : LinearOrder E) (s : Finset E) {n : ℕ} (hs : s.card = n + 1)
    (v : E) (hv : v ∈ s)
    (ht : (@Finset.erase E (Classical.decEq E) s v).card = n) :
    Equiv.Perm.sign (orderChangePermutationOfCard r₁ r₂ s hs) =
      Equiv.Perm.sign (orderChangePermutationOfCard r₁ r₂
          (@Finset.erase E (Classical.decEq E) s v) ht) *
        (-1 : ℤˣ) ^ (Homology.incidenceIndex r₁ s v + Homology.incidenceIndex r₂ s v) := by
  let p₁ := orderPositionOfCard r₁ s hs v hv
  let p₂ := orderPositionOfCard r₂ s hs v hv
  let q₁ := Fin.cycleIcc p₁ (Fin.last n)
  let q₂ := Fin.cycleIcc p₂ (Fin.last n)
  let σ := orderChangePermutationOfCard r₁ r₂ s hs
  let τ := orderChangePermutationOfCard r₁ r₂
    (@Finset.erase E (Classical.decEq E) s v) ht
  let ρ := normalizedOrderChangePermutation r₁ r₂ s hs v hv
  have hρτ : Equiv.Perm.sign ρ = Equiv.Perm.sign τ := by
    rw [SphereSeparation.sign_eq_sign_eraseLastPermutation_mul]
    rw [eraseLastPermutation_normalizedOrderChangePermutation r₁ r₂ s hs v hv ht]
    rw [normalizedOrderChangePermutation_last r₁ r₂ s hs v hv]
    simp only [Fin.val_last, tsub_self, pow_zero, mul_one]
    congr
  have hρ : Equiv.Perm.sign ρ =
      Equiv.Perm.sign q₂ * Equiv.Perm.sign σ * Equiv.Perm.sign q₁ := by
    dsimp only [ρ, normalizedOrderChangePermutation, p₁, p₂, q₁, q₂, σ]
    rw [Equiv.Perm.sign_trans, Equiv.Perm.sign_trans, Equiv.Perm.sign_symm]
    exact (mul_assoc _ _ _).symm
  have hq₁ : Equiv.Perm.sign q₁ =
      (-1 : ℤˣ) ^ (n - (p₁ : ℕ)) := by
    exact Fin.sign_cycleIcc_of_le (Fin.le_last p₁)
  have hq₂ : Equiv.Perm.sign q₂ =
      (-1 : ℤˣ) ^ (n - (p₂ : ℕ)) := by
    exact Fin.sign_cycleIcc_of_le (Fin.le_last p₂)
  let C : ℤˣ := (-1 : ℤˣ) ^ ((p₁ : ℕ) + (p₂ : ℕ))
  have hfactor : Equiv.Perm.sign q₁ * Equiv.Perm.sign q₂ = C := by
    rw [hq₁, hq₂]
    exact negOne_pow_tsub_mul_negOne_pow_tsub
      (Fin.le_last p₁) (Fin.le_last p₂)
  have hC : C * C = 1 := by
    dsimp only [C]
    rw [← pow_add, ← two_mul, pow_mul]
    norm_num
  have hτ : Equiv.Perm.sign τ = C * Equiv.Perm.sign σ := by
    calc
      Equiv.Perm.sign τ = Equiv.Perm.sign ρ := hρτ.symm
      _ = Equiv.Perm.sign q₂ * Equiv.Perm.sign σ * Equiv.Perm.sign q₁ := hρ
      _ = (Equiv.Perm.sign q₁ * Equiv.Perm.sign q₂) *
          Equiv.Perm.sign σ := by ac_rfl
      _ = C * Equiv.Perm.sign σ := by rw [hfactor]
  change Equiv.Perm.sign σ = Equiv.Perm.sign τ * _
  have hp₁ : (p₁ : ℕ) = Homology.incidenceIndex r₁ s v :=
    orderPositionOfCard_eq_incidenceIndex r₁ s hs v hv
  have hp₂ : (p₂ : ℕ) = Homology.incidenceIndex r₂ s v :=
    orderPositionOfCard_eq_incidenceIndex r₂ s hs v hv
  rw [← hp₁, ← hp₂]
  change Equiv.Perm.sign σ = Equiv.Perm.sign τ * C
  calc
    Equiv.Perm.sign σ = 1 * Equiv.Perm.sign σ := (one_mul _).symm
    _ = (C * C) * Equiv.Perm.sign σ := by rw [hC]
    _ = C * (C * Equiv.Perm.sign σ) := by ac_rfl
    _ = C * Equiv.Perm.sign τ := by rw [hτ]
    _ = Equiv.Perm.sign τ * C := mul_comm _ _

theorem incidenceSign_mul_self
    (r : LinearOrder E) (s : Finset E) (v : E) :
    Homology.incidenceSign r s v * Homology.incidenceSign r s v = 1 := by
  unfold Homology.incidenceSign
  rw [← pow_add, ← two_mul, pow_mul]
  norm_num

open Classical in
private theorem orderChangeSignOfCard_erase
    (r₁ r₂ : LinearOrder E) (s : Finset E) {n : ℕ} (hs : s.card = n + 1)
    (v : E) (hv : v ∈ s)
    (ht : (@Finset.erase E (Classical.decEq E) s v).card = n) :
    orderChangeSignOfCard r₁ r₂ s hs =
      orderChangeSignOfCard r₁ r₂
          (@Finset.erase E (Classical.decEq E) s v) ht *
        Homology.incidenceSign r₁ s v * Homology.incidenceSign r₂ s v := by
  have h := congrArg (fun z : ℤˣ => (z : ℤ))
    (sign_orderChangePermutationOfCard_erase r₁ r₂ s hs v hv ht)
  simpa only [orderChangeSignOfCard, Units.val_mul, Units.val_pow_eq_pow_val,
    Units.val_neg, Units.val_one, pow_add, Homology.incidenceSign, mul_assoc] using h

open Classical in
theorem orderChangeSign_mul_simplexBoundaryCoefficient
    (r₁ r₂ : LinearOrder E) {s t : Finset E}
    (hts : t ⊆ s) (hcard : t.card + 1 = s.card) :
    orderChangeSign r₁ r₂ s * Homology.simplexBoundaryCoefficient r₂ s t =
      orderChangeSign r₁ r₂ t * Homology.simplexBoundaryCoefficient r₁ s t := by
  obtain ⟨v, hvt, hsv⟩ := Finset.exists_eq_insert_iff.mpr ⟨hts, hcard⟩
  have hv : v ∈ s := hsv ▸ Finset.mem_insert_self v t
  have erase_eq (d : DecidableEq E) : @Finset.erase E d s v = t := by
    rw [← hsv]
    ext w
    simp only [Finset.mem_erase, Finset.mem_insert]
    constructor
    · rintro ⟨hwv, hwv' | hwt⟩
      · exact False.elim (hwv hwv')
      · exact hwt
    · intro hwt
      exact ⟨fun hwv => hvt (hwv ▸ hwt), Or.inr hwt⟩
  have herase : @Finset.erase E (Classical.decEq E) s v = t := erase_eq _
  have hs : s.card = t.card + 1 := hcard.symm
  have ht : (@Finset.erase E (Classical.decEq E) s v).card = t.card := by
    rw [herase]
  have hsign := orderChangeSignOfCard_erase r₁ r₂ s hs v hv ht
  rw [orderChangeSignOfCard_eq, orderChangeSignOfCard_eq, herase] at hsign
  have hcoefficient₁ : Homology.simplexBoundaryCoefficient r₁ s t = Homology.incidenceSign r₁ s v := by
    calc
      Homology.simplexBoundaryCoefficient r₁ s t =
          Homology.simplexBoundaryCoefficient r₁ s (@Finset.erase E r₁.toDecidableEq s v) := by
        rw [erase_eq r₁.toDecidableEq]
      _ = Homology.incidenceSign r₁ s v := Homology.simplexBoundaryCoefficient_erase r₁ hv
  have hcoefficient₂ : Homology.simplexBoundaryCoefficient r₂ s t = Homology.incidenceSign r₂ s v := by
    calc
      Homology.simplexBoundaryCoefficient r₂ s t =
          Homology.simplexBoundaryCoefficient r₂ s (@Finset.erase E r₂.toDecidableEq s v) := by
        rw [erase_eq r₂.toDecidableEq]
      _ = Homology.incidenceSign r₂ s v := Homology.simplexBoundaryCoefficient_erase r₂ hv
  rw [hcoefficient₁, hcoefficient₂, hsign]
  calc
    (orderChangeSign r₁ r₂ t * Homology.incidenceSign r₁ s v *
          Homology.incidenceSign r₂ s v) * Homology.incidenceSign r₂ s v =
        orderChangeSign r₁ r₂ t * Homology.incidenceSign r₁ s v *
          (Homology.incidenceSign r₂ s v * Homology.incidenceSign r₂ s v) := by ring
    _ = orderChangeSign r₁ r₂ t * Homology.incidenceSign r₁ s v := by
      rw [incidenceSign_mul_self, mul_one]

theorem orderChangeSign_eq_one_or_neg_one
    (r₁ r₂ : LinearOrder E) (s : Finset E) :
    orderChangeSign r₁ r₂ s = 1 ∨ orderChangeSign r₁ r₂ s = -1 := by
  rcases Int.units_eq_one_or (Equiv.Perm.sign (orderChangePermutation r₁ r₂ s)) with h | h
  · left
    unfold orderChangeSign
    rw [h]
    rfl
  · right
    unfold orderChangeSign
    rw [h]
    rfl

open Classical in
noncomputable def CoherentOrientation.changeVertexOrder
    [AddCommGroup E] [Module ℝ E]
    {n : ℕ} {K : Geometry.SimplicialComplex ℝ E} [Finite K.faces]
    (o : CoherentOrientation n K) (r : LinearOrder E) :
    CoherentOrientation n K where
  vertexOrder := r
  sign := fun s => o.sign s * orderChangeSign o.vertexOrder r s
  sign_top := by
    intro s hs hscard
    rcases o.sign_top s hs hscard with hs | hs <;>
      rcases orderChangeSign_eq_one_or_neg_one o.vertexOrder r s with hc | hc <;>
        simp [hs, hc]
  coherent := by
    intro t ht htcard hnotone
    rw [orientedBoundary_eq_sum_faceCofaces]
    have hold := o.coherent t ht htcard hnotone
    rw [orientedBoundary_eq_sum_faceCofaces] at hold
    calc
      (∑ s ∈ faceCofaces K t (n + 1),
          (o.sign s * orderChangeSign o.vertexOrder r s) *
            Homology.simplexBoundaryCoefficient r s t) =
          ∑ s ∈ faceCofaces K t (n + 1),
            orderChangeSign o.vertexOrder r t *
              (o.sign s * Homology.simplexBoundaryCoefficient o.vertexOrder s t) := by
        apply Finset.sum_congr rfl
        intro s hs
        obtain ⟨hsK, hscard, hts⟩ := (mem_faceCofaces K).mp hs
        rw [mul_assoc, orderChangeSign_mul_simplexBoundaryCoefficient
          o.vertexOrder r hts (by omega)]
        ring
      _ = orderChangeSign o.vertexOrder r t *
          (∑ s ∈ faceCofaces K t (n + 1),
            o.sign s * Homology.simplexBoundaryCoefficient o.vertexOrder s t) := by
        rw [Finset.mul_sum]
      _ = 0 := by rw [hold, mul_zero]

open Classical in
theorem sign_cycleIcc_orderPosition_mul_simplexBoundaryCoefficient
    (r : LinearOrder E) {s t : Finset E} {n : ℕ}
    (hs : s.card = n + 2) {v : E} (hv : v ∈ s)
    (herase : @Finset.erase E (Classical.decEq E) s v = t) :
    let q := Fin.cycleIcc (orderPositionOfCard r s hs v hv) (Fin.last (n + 1))
    (Equiv.Perm.sign q : ℤ) * Homology.simplexBoundaryCoefficient r s t =
      (-1 : ℤ) ^ (n + 1) := by
  intro q
  let p := orderPositionOfCard r s hs v hv
  have hp : (p : ℕ) = Homology.incidenceIndex r s v :=
    orderPositionOfCard_eq_incidenceIndex r s hs v hv
  have hpLe : (p : ℕ) ≤ n + 1 := Fin.le_last p
  have hqUnits : Equiv.Perm.sign q = (-1 : ℤˣ) ^ (n + 1 - (p : ℕ)) := by
    exact Fin.sign_cycleIcc_of_le (Fin.le_last p)
  have hq := congrArg (fun z : ℤˣ => (z : ℤ)) hqUnits
  have hqInt : (Equiv.Perm.sign q : ℤ) =
      (-1 : ℤ) ^ (n + 1 - (p : ℕ)) := by
    simpa only [Units.val_pow_eq_pow_val, Units.val_neg, Units.val_one] using hq
  have hdec : r.toDecidableEq = Classical.decEq E := Subsingleton.elim _ _
  have heraseR : @Finset.erase E r.toDecidableEq s v = t := by
    rw [hdec]
    exact herase
  have hcoefficient : Homology.simplexBoundaryCoefficient r s t = Homology.incidenceSign r s v := by
    rw [← heraseR]
    exact Homology.simplexBoundaryCoefficient_erase r hv
  rw [hqInt, hcoefficient]
  unfold Homology.incidenceSign
  rw [← hp, ← pow_add, Nat.sub_add_cancel hpLe]

open Classical in
theorem CoherentOrientation.pair_cancel_of_faceCofaces_eq
    [AddCommGroup E] [Module ℝ E]
    {K : Geometry.SimplicialComplex ℝ E} [Finite K.faces] {n : ℕ}
    (o : CoherentOrientation n K) {t s p : Finset E}
    (htK : t ∈ K.faces) (ht : t.card = n) (hsp : s ≠ p)
    (hpair : faceCofaces K t (n + 1) = {s, p}) :
    o.sign s * Homology.simplexBoundaryCoefficient o.vertexOrder s t +
      o.sign p * Homology.simplexBoundaryCoefficient o.vertexOrder p t = 0 := by
  have hnotone : (faceCofaces K t (n + 1)).card ≠ 1 := by
    rw [hpair]
    simp [hsp]
  have hzero := o.coherent t htK ht hnotone
  rw [orientedBoundary_eq_sum_faceCofaces, hpair] at hzero
  simpa only [Finset.sum_insert, Finset.sum_singleton, Finset.mem_singleton,
    hsp, not_false_eq_true] using hzero

open Classical in
theorem CoherentOrientation.sign_mul_sign_eq_of_dualGraph_adj
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    {K : Geometry.SimplicialComplex ℝ E} [Finite K.faces] {n : ℕ}
    (hK : IsCombinatorialManifoldWithBoundary n K)
    (o o' : CoherentOrientation n K) (horder : o'.vertexOrder = o.vertexOrder)
    {s t : {s : Finset E // s ∈ K.faces ∧ s.card = n + 1}}
    (hadj : (dualGraph n K).Adj s t) :
    o.sign s.1 * o'.sign s.1 = o.sign t.1 * o'.sign t.1 := by
  obtain ⟨hne, f, hf, hcard, hfs, hft⟩ := hadj
  have hst : s.1 ≠ t.1 := fun h => hne (Subtype.ext h)
  cases n with
  | zero =>
    exact ((K.nonempty_of_mem_faces hf).ne_empty (Finset.card_eq_zero.mp hcard)).elim
  | succ n =>
    have hsco : s.1 ∈ faceCofaces K f (n + 2) :=
      (mem_faceCofaces K).mpr ⟨s.2.1, s.2.2, hfs⟩
    have htco : t.1 ∈ faceCofaces K f (n + 2) :=
      (mem_faceCofaces K).mpr ⟨t.2.1, t.2.2, hft⟩
    have hsub : ({s.1, t.1} : Finset (Finset E)) ⊆ faceCofaces K f (n + 2) := by
      simp only [Finset.insert_subset_iff, Finset.singleton_subset_iff]
      exact ⟨hsco, htco⟩
    have hcardge : 2 ≤ (faceCofaces K f (n + 2)).card := by
      simpa only [Finset.card_pair hst] using Finset.card_le_card hsub
    have htwo : (faceCofaces K f (n + 2)).card = 2 :=
      (hK.card_faceCofaces_eq_one_or_two K hf hcard).resolve_left (by omega)
    have hpair : faceCofaces K f (n + 2) = {s.1, t.1} := by
      apply (Finset.eq_of_subset_of_card_le hsub ?_).symm
      rw [htwo, Finset.card_pair hst]
    have hcancel := o.pair_cancel_of_faceCofaces_eq hf hcard hst hpair
    have hcancel' := o'.pair_cancel_of_faceCofaces_eq hf hcard hst hpair
    rw [horder] at hcancel'
    have hcs : Homology.simplexBoundaryCoefficient o.vertexOrder s.1 f *
        Homology.simplexBoundaryCoefficient o.vertexOrder s.1 f = 1 := by
      rcases simplexBoundaryCoefficient_eq_one_or_neg_one o.vertexOrder hfs
        (by rw [hcard, s.2.2]) with h | h <;> rw [h] <;> norm_num
    have hct : Homology.simplexBoundaryCoefficient o.vertexOrder t.1 f *
        Homology.simplexBoundaryCoefficient o.vertexOrder t.1 f = 1 := by
      rcases simplexBoundaryCoefficient_eq_one_or_neg_one o.vertexOrder hft
        (by rw [hcard, t.2.2]) with h | h <;> rw [h] <;> norm_num
    calc
      o.sign s.1 * o'.sign s.1 =
          (o.sign s.1 * Homology.simplexBoundaryCoefficient o.vertexOrder s.1 f) *
            (o'.sign s.1 * Homology.simplexBoundaryCoefficient o.vertexOrder s.1 f) := by
        rw [mul_mul_mul_comm, hcs, mul_one]
      _ = (o.sign t.1 * Homology.simplexBoundaryCoefficient o.vertexOrder t.1 f) *
            (o'.sign t.1 * Homology.simplexBoundaryCoefficient o.vertexOrder t.1 f) := by
        rw [eq_neg_of_add_eq_zero_left hcancel, eq_neg_of_add_eq_zero_left hcancel', neg_mul_neg]
      _ = o.sign t.1 * o'.sign t.1 := by rw [mul_mul_mul_comm, hct, mul_one]

open Classical in
theorem CoherentOrientation.sign_mul_sign_eq_of_dualGraph_reachable
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    {K : Geometry.SimplicialComplex ℝ E} [Finite K.faces] {n : ℕ}
    (hK : IsCombinatorialManifoldWithBoundary n K)
    (o o' : CoherentOrientation n K) (horder : o'.vertexOrder = o.vertexOrder)
    {s t : {s : Finset E // s ∈ K.faces ∧ s.card = n + 1}}
    (hreach : (dualGraph n K).Reachable s t) :
    o.sign s.1 * o'.sign s.1 = o.sign t.1 * o'.sign t.1 := by
  obtain ⟨w⟩ := hreach
  induction w with
  | nil => rfl
  | cons h _ ih =>
    exact (o.sign_mul_sign_eq_of_dualGraph_adj hK o' horder h).trans ih

open Classical in
theorem coherentOrientation_eq_or_eq_neg
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    {K : Geometry.SimplicialComplex ℝ E} [Finite K.faces] {n : ℕ}
    (hK : IsCombinatorialManifoldWithBoundary n K) (hconn : (dualGraph n K).Preconnected)
    (o o' : CoherentOrientation n K) :
    (∀ s ∈ K.faces, s.card = n + 1 →
      o.sign s = (o'.changeVertexOrder o.vertexOrder).sign s) ∨
    (∀ s ∈ K.faces, s.card = n + 1 →
      o.sign s = -(o'.changeVertexOrder o.vertexOrder).sign s) := by
  by_cases htop : ∃ s ∈ K.faces, s.card = n + 1
  · obtain ⟨s₀, hs₀, hs₀card⟩ := htop
    let q := o'.changeVertexOrder o.vertexOrder
    have hformula : ∀ s ∈ K.faces, s.card = n + 1 →
        o.sign s = (o.sign s₀ * q.sign s₀) * q.sign s := by
      intro s hs hscard
      have hratio := o.sign_mul_sign_eq_of_dualGraph_reachable hK q rfl
        (hconn ⟨s₀, hs₀, hs₀card⟩ ⟨s, hs, hscard⟩)
      have hsq : q.sign s * q.sign s = 1 := by
        rcases q.sign_top s hs hscard with h | h <;> rw [h] <;> norm_num
      calc
        o.sign s = (o.sign s * q.sign s) * q.sign s := by rw [mul_assoc, hsq, mul_one]
        _ = (o.sign s₀ * q.sign s₀) * q.sign s := by rw [← hratio]
    have hprod : o.sign s₀ * q.sign s₀ = 1 ∨ o.sign s₀ * q.sign s₀ = -1 := by
      rcases o.sign_top s₀ hs₀ hs₀card with h | h <;>
        rcases q.sign_top s₀ hs₀ hs₀card with h' | h' <;> simp only [h, h'] <;> norm_num
    rcases hprod with hprod | hprod
    · left
      intro s hs hscard
      simpa only [hprod, one_mul] using hformula s hs hscard
    · right
      intro s hs hscard
      simpa only [hprod, neg_one_mul] using hformula s hs hscard
  · left
    intro s hs hscard
    exact (htop ⟨s, hs, hscard⟩).elim

open Classical in
theorem faceCofaces_simplexComplex
    [NormedAddCommGroup E] [NormedSpace ℝ E]
    (T : Finset E) (hT : AffineIndependent ℝ ((↑) : T → E))
    (hne : T.Nonempty) {s : Finset E} (hs : s ⊆ T) :
    letI := (simplexComplex_faces_finite T hT).to_subtype
    faceCofaces (simplexComplex T hT) s T.card = {T} := by
  let _ := (simplexComplex_faces_finite T hT).to_subtype
  ext t
  rw [mem_faceCofaces, Finset.mem_singleton]
  constructor
  · rintro ⟨ht, hcard, _⟩
    exact Finset.eq_of_subset_of_card_le ht.2 hcard.ge
  · rintro rfl
    exact ⟨⟨hne, subset_rfl⟩, rfl, hs⟩

open Classical in
noncomputable def CoherentOrientation.simplex
    [NormedAddCommGroup E] [NormedSpace ℝ E]
    (r : LinearOrder E) (T : Finset E) (hT : AffineIndependent ℝ ((↑) : T → E))
    {n : ℕ} (hcard : T.card = n + 1) :
    letI := (simplexComplex_faces_finite T hT).to_subtype
    CoherentOrientation n (simplexComplex T hT) := by
  letI := (simplexComplex_faces_finite T hT).to_subtype
  refine {
    vertexOrder := r
    sign := fun _ => 1
    sign_top := fun _ _ _ => Or.inl rfl
    coherent := ?_ }
  intro s hs _ hnotone
  have hne : T.Nonempty := Finset.card_pos.mp (by omega)
  have hcofaces := faceCofaces_simplexComplex T hT hne hs.2
  rw [hcard] at hcofaces
  exact (hnotone (by rw [hcofaces, Finset.card_singleton])).elim

open Classical in
theorem isOrientable_simplexComplex
    [NormedAddCommGroup E] [NormedSpace ℝ E]
    (T : Finset E) (hT : AffineIndependent ℝ ((↑) : T → E))
    {n : ℕ} (hcard : T.card = n + 1) :
    letI := (simplexComplex_faces_finite T hT).to_subtype
    IsOrientable n (simplexComplex T hT) := by
  exact ⟨CoherentOrientation.simplex (linearOrderOfSTO WellOrderingRel) T hT hcard⟩

open Classical in
noncomputable def CoherentOrientation.simplexBoundary
    [NormedAddCommGroup E] [NormedSpace ℝ E]
    (r : LinearOrder E) (T : Finset E) (hT : AffineIndependent ℝ ((↑) : T → E))
    {n : ℕ} (hcard : T.card = n + 2) :
    letI := (simplexBoundary_faces_finite T hT).to_subtype
    CoherentOrientation n (PiecewiseLinear.simplexBoundary T hT) := by
  letI := (simplexComplex_faces_finite T hT).to_subtype
  letI := (simplexBoundary_faces_finite T hT).to_subtype
  refine {
    vertexOrder := r
    sign := Homology.simplexBoundaryCoefficient r T
    sign_top := ?_
    coherent := ?_ }
  · intro s hs hscard
    exact simplexBoundaryCoefficient_eq_one_or_neg_one r hs.1 (by omega)
  · intro s _ _ _
    have hfaces :
        SimplicialComplex.facesOfCard
          (PiecewiseLinear.simplexBoundary T hT).toPreAbstractSimplicialComplex (n + 1) =
        SimplicialComplex.facesOfCard
          (simplexComplex T hT).toPreAbstractSimplicialComplex (n + 1) := by
      ext t
      rw [SimplicialComplex.mem_facesOfCard, SimplicialComplex.mem_facesOfCard]
      constructor
      · rintro ⟨ht, htcard⟩
        exact ⟨⟨ht.2.1, ht.1⟩, htcard⟩
      · rintro ⟨ht, htcard⟩
        refine ⟨⟨ht.2, ht.1, ?_⟩, htcard⟩
        intro heq
        have := congrArg Finset.card heq
        omega
    rw [orientedBoundary, hfaces]
    exact sum_simplexBoundaryCoefficient_comp_eq_zero r (simplexComplex T hT)
      ⟨Finset.card_pos.mp (by omega), subset_rfl⟩ hcard

open Classical in
theorem isOrientable_simplexBoundary
    [NormedAddCommGroup E] [NormedSpace ℝ E]
    (T : Finset E) (hT : AffineIndependent ℝ ((↑) : T → E))
    {n : ℕ} (hcard : T.card = n + 2) :
    letI := (simplexBoundary_faces_finite T hT).to_subtype
    IsOrientable n (simplexBoundary T hT) := by
  exact ⟨CoherentOrientation.simplexBoundary (linearOrderOfSTO WellOrderingRel) T hT hcard⟩

private theorem det_mul_dotProduct_eq_of_rows_eq_except
    {ι : Type*} [Fintype ι] [DecidableEq ι]
    (A B : Matrix ι ι ℝ) (hA : A.det ≠ 0) (i₀ : ι)
    (hrow : ∀ i, i ≠ i₀ → B i = A i) (v : ι → ℝ)
    (hv : ∀ i, i ≠ i₀ → dotProduct (A i) v = 0) :
    B.det * dotProduct (A i₀) v = A.det * dotProduct (B i₀) v := by
  obtain ⟨c, hc⟩ := Matrix.vecMul_surjective_iff_isUnit.mpr
    (A.isUnit_iff_isUnit_det.mpr (isUnit_iff_ne_zero.mpr hA)) (B i₀)
  have hsum : ∑ i, c i • A i = B i₀ := by
    funext j
    simpa only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Matrix.vecMul, dotProduct]
      using congrFun hc j
  have hB : B = A.updateRow i₀ (B i₀) := by
    ext i j
    by_cases hi : i = i₀
    · subst i
      rw [Matrix.updateRow_self]
    · rw [Matrix.updateRow_ne hi, hrow i hi]
  have hdet : B.det = c i₀ * A.det := by
    rw [hB, ← hsum, Matrix.det_updateRow_sum, smul_eq_mul]
  have hvalue : dotProduct (B i₀) v = c i₀ * dotProduct (A i₀) v := by
    rw [← hc, ← Matrix.dotProduct_mulVec]
    change (∑ i, c i * dotProduct (A i) v) = _
    apply Finset.sum_eq_single i₀
    · intro i _ hi
      rw [hv i hi, mul_zero]
    · simp only [Finset.mem_univ, not_true_eq_false, IsEmpty.forall_iff]
  rw [hdet, hvalue]
  ring

private theorem sign_det_permute
    {ι : Type*} [Fintype ι] [DecidableEq ι]
    (q : Equiv.Perm ι) (A : Matrix ι ι ℝ) :
    (SignType.sign (A.submatrix q id).det : ℤ) =
      (Equiv.Perm.sign q : ℤ) * (SignType.sign A.det : ℤ) := by
  rw [Matrix.det_permute]
  rcases Int.units_eq_one_or (Equiv.Perm.sign q) with h | h <;>
    simp [h, Left.sign_neg, SignType.coe_neg]

open Classical in
private theorem sign_permuted_simplexCoordinateMatrix_mul_boundary
    [AddCommGroup E] [Module ℝ E]
    (r : LinearOrder E) {n : ℕ} {s t u : Finset E}
    (hs : s.card = n + 2) (hu : u.card = n + 2) {v : E} (hv : v ∈ s)
    (herase : @Finset.erase E (Classical.decEq E) s v = t) :
    let q := Fin.cycleIcc (orderPositionOfCard r s hs v hv) (Fin.last (n + 1))
    (SignType.sign ((simplexCoordinateMatrix r hs hu).submatrix q id).det : ℤ) *
        (-1 : ℤ) ^ (n + 1) =
      affineSimplexOrientationSign r hs hu * Homology.simplexBoundaryCoefficient r s t := by
  intro q
  have hq := sign_cycleIcc_orderPosition_mul_simplexBoundaryCoefficient r hs hv herase
  change (Equiv.Perm.sign q : ℤ) * Homology.simplexBoundaryCoefficient r s t = _ at hq
  rw [sign_det_permute, ← hq]
  unfold affineSimplexOrientationSign
  rcases Int.units_eq_one_or (Equiv.Perm.sign q) with h | h <;>
    simp [h]

open Classical in
theorem affineSimplexOrientationSign_pair_cancel
    [NormedAddCommGroup E] [NormedSpace ℝ E]
    (r : LinearOrder E) (K : Geometry.SimplicialComplex ℝ E)
    {n : ℕ} {s t f u : Finset E} (hs : s ∈ K.faces) (ht : t ∈ K.faces)
    (hst : s ≠ t) (hfs : f ⊆ s) (hft : f ⊆ t)
    (hfcard : f.card = n + 1) (hscard : s.card = n + 2)
    (htcard : t.card = n + 2) (hucard : u.card = n + 2)
    (hsu : convexHull ℝ (s : Set E) ⊆ convexHull ℝ (u : Set E))
    (htu : convexHull ℝ (t : Set E) ⊆ convexHull ℝ (u : Set E)) :
    affineSimplexOrientationSign r hscard hucard * Homology.simplexBoundaryCoefficient r s f +
      affineSimplexOrientationSign r htcard hucard * Homology.simplexBoundaryCoefficient r t f = 0 := by
  let _ := r
  obtain ⟨a, haf, has⟩ := Finset.exists_eq_insert_iff.mpr ⟨hfs, by omega⟩
  obtain ⟨b, hbf, hbt⟩ := Finset.exists_eq_insert_iff.mpr ⟨hft, by omega⟩
  have ha : a ∈ s := has ▸ Finset.mem_insert_self a f
  have hb : b ∈ t := hbt ▸ Finset.mem_insert_self b f
  have hab : a ≠ b := fun h => hst (has.symm.trans (h ▸ hbt))
  have hsErase : @Finset.erase E (Classical.decEq E) s a = f := by
    have hdec : Classical.decEq E = r.toDecidableEq := Subsingleton.elim _ _
    rw [hdec, ← has, Finset.erase_insert haf]
  have htErase : @Finset.erase E (Classical.decEq E) t b = f := by
    have hdec : Classical.decEq E = r.toDecidableEq := Subsingleton.elim _ _
    rw [hdec, ← hbt, Finset.erase_insert hbf]
  let x := f.centroid ℝ id
  have hfK : f ∈ K.faces := K.down_closed hs hfs (Finset.card_pos.mp (by omega))
  have hx : x ∈ Analysis.Convex.openSimplex f := centroid_mem_openSimplex_of_mem_faces K f hfK
  obtain ⟨ℓ, hℓf, hℓa, hℓb⟩ := exists_linearMap_separating_cofaces K hx haf hbf hab
    (by
      let _ := Classical.decEq E
      have has' : insert a f = s := by
        ext z
        simpa only [Finset.mem_insert] using Finset.ext_iff.mp has z
      rw [has']
      exact hs)
    (by
      let _ := Classical.decEq E
      have hbt' : insert b f = t := by
        ext z
        simpa only [Finset.mem_insert] using Finset.ext_iff.mp hbt z
      rw [hbt']
      exact ht)
  let qS := Fin.cycleIcc (orderPositionOfCard r s hscard a ha) (Fin.last (n + 1))
  let qT := Fin.cycleIcc (orderPositionOfCard r t htcard b hb) (Fin.last (n + 1))
  let A := (simplexCoordinateMatrix r hscard hucard).submatrix qS id
  let B := (simplexCoordinateMatrix r htcard hucard).submatrix qT id
  let v := fun j : Fin (n + 2) => ℓ (((Finset.orderIsoOfFin u hucard) j).1 - x)
  have hsEnum (i : Fin (n + 1)) :
      orderValueOfCard r s hscard (qS i.castSucc) = orderValueOfCard r f hfcard i := by
    have h := orderValueOfCard_erase_apply r s hscard ha (hsErase.symm ▸ hfcard) i
    simpa only [hsErase] using h.symm
  have htEnum (i : Fin (n + 1)) :
      orderValueOfCard r t htcard (qT i.castSucc) = orderValueOfCard r f hfcard i := by
    have h := orderValueOfCard_erase_apply r t htcard hb (htErase.symm ▸ hfcard) i
    simpa only [htErase] using h.symm
  have hsLast : orderValueOfCard r s hscard (qS (Fin.last (n + 1))) = a := by
    dsimp only [qS]
    rw [Fin.cycleIcc_of_last (Fin.le_last _)]
    change ((Finset.orderIsoOfFin s hscard)
      ((Finset.orderIsoOfFin s hscard).symm ⟨a, ha⟩)).1 = a
    simp only [OrderIso.apply_symm_apply]
  have htLast : orderValueOfCard r t htcard (qT (Fin.last (n + 1))) = b := by
    dsimp only [qT]
    rw [Fin.cycleIcc_of_last (Fin.le_last _)]
    change ((Finset.orderIsoOfFin t htcard)
      ((Finset.orderIsoOfFin t htcard).symm ⟨b, hb⟩)).1 = b
    simp only [OrderIso.apply_symm_apply]
  have hrows : ∀ i, i ≠ Fin.last (n + 1) → B i = A i := by
    intro i hi
    obtain ⟨j, rfl⟩ := Fin.eq_castSucc_of_ne_last hi
    funext k
    change weights u (orderValueOfCard r t htcard (qT j.castSucc))
      ((Finset.orderIsoOfFin u hucard) k).1 =
      weights u (orderValueOfCard r s hscard (qS j.castSucc))
        ((Finset.orderIsoOfFin u hucard) k).1
    rw [hsEnum, htEnum]
  have hAeval (i : Fin (n + 2)) :
      dotProduct (A i) v = ℓ (orderValueOfCard r s hscard (qS i) - x) :=
    congrFun (simplexCoordinateMatrix_mulVec r hscard hucard hsu ℓ x) (qS i)
  have hBeval (i : Fin (n + 2)) :
      dotProduct (B i) v = ℓ (orderValueOfCard r t htcard (qT i) - x) :=
    congrFun (simplexCoordinateMatrix_mulVec r htcard hucard htu ℓ x) (qT i)
  have hzero : ∀ i, i ≠ Fin.last (n + 1) → dotProduct (A i) v = 0 := by
    intro i hi
    obtain ⟨j, rfl⟩ := Fin.eq_castSucc_of_ne_last hi
    rw [hAeval, hsEnum]
    apply hℓf
    have hy : orderValueOfCard r f hfcard j ∈ affineSpan ℝ (f : Set E) :=
      mem_affineSpan ℝ (Finset.orderEmbOfFin_mem f hfcard j)
    have hxspan : x ∈ affineSpan ℝ (f : Set E) :=
      convexHull_subset_affineSpan (f : Set E) (DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull f hx)
    simpa only [direction_affineSpan, vsub_eq_sub] using
      AffineSubspace.vsub_mem_direction hy hxspan
  have hA : A.det ≠ 0 := by
    dsimp only [A]
    rw [Matrix.det_permute]
    apply mul_ne_zero
    · exact_mod_cast (Units.ne_zero (Equiv.Perm.sign qS))
    · exact simplexCoordinateMatrix_det_ne_zero r hscard hucard (K.indep hs) hsu
  have hdet := det_mul_dotProduct_eq_of_rows_eq_except A B hA (Fin.last (n + 1)) hrows v hzero
  rw [hAeval, hBeval, hsLast, htLast, hℓa, mul_one] at hdet
  have hsign : (SignType.sign B.det : ℤ) = -(SignType.sign A.det : ℤ) := by
    rw [hdet, sign_mul, sign_neg hℓb, SignType.coe_mul, SignType.coe_neg_one, mul_neg_one]
  have hS := sign_permuted_simplexCoordinateMatrix_mul_boundary r hscard hucard ha hsErase
  have hT := sign_permuted_simplexCoordinateMatrix_mul_boundary r htcard hucard hb htErase
  change (SignType.sign A.det : ℤ) * (-1 : ℤ) ^ (n + 1) = _ at hS
  change (SignType.sign B.det : ℤ) * (-1 : ℤ) ^ (n + 1) = _ at hT
  rw [← hS, ← hT, hsign, neg_mul, add_neg_cancel]

open Classical in
noncomputable def CoherentOrientation.ofConvexHull
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    (r : LinearOrder E) (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces]
    {n : ℕ} (hK : IsCombinatorialManifoldWithBoundary (n + 1) K)
    (T : Finset E) (hTcard : T.card = n + 2)
    (hsub : K.space ⊆ convexHull ℝ (T : Set E)) : CoherentOrientation (n + 1) K where
  vertexOrder := r
  sign s := if hs : s.card = n + 2 then affineSimplexOrientationSign r hs hTcard else 0
  sign_top := by
    intro s hs hscard
    simp only [dite_eq_left hscard]
    exact affineSimplexOrientationSign_eq_one_or_neg_one r hscard hTcard (K.indep hs)
      ((K.convexHull_subset_space hs).trans hsub)
  coherent := by
    intro f hf hfcard hnotone
    have htwo : (faceCofaces K f (n + 2)).card = 2 :=
      (hK.card_faceCofaces_eq_one_or_two K hf hfcard).resolve_left hnotone
    obtain ⟨s, t, hst, hcofaces⟩ := Finset.card_eq_two.mp htwo
    have hsco : s ∈ faceCofaces K f (n + 2) := by
      rw [hcofaces]
      exact Finset.mem_insert_self s {t}
    have htco : t ∈ faceCofaces K f (n + 2) := by
      rw [hcofaces]
      exact Finset.mem_insert_of_mem (Finset.mem_singleton_self t)
    obtain ⟨hs, hscard, hfs⟩ := (mem_faceCofaces K).mp hsco
    obtain ⟨ht, htcard, hft⟩ := (mem_faceCofaces K).mp htco
    rw [orientedBoundary_eq_sum_faceCofaces, hcofaces]
    simp only [Finset.sum_insert, Finset.sum_singleton, Finset.mem_singleton,
      hst, not_false_eq_true, dite_eq_left hscard, dite_eq_left htcard]
    exact affineSimplexOrientationSign_pair_cancel r K hs ht hst hfs hft hfcard hscard htcard
      hTcard ((K.convexHull_subset_space hs).trans hsub) ((K.convexHull_subset_space ht).trans hsub)

open Classical in
theorem isOrientable_of_space_subset_convexHull
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces]
    {n : ℕ} (hK : IsCombinatorialManifoldWithBoundary n K)
    (T : Finset E) (hTcard : T.card = n + 1)
    (hsub : K.space ⊆ convexHull ℝ (T : Set E)) : IsOrientable n K := by
  cases n with
  | zero => exact isOrientable_zero K
  | succ n =>
    exact ⟨CoherentOrientation.ofConvexHull (linearOrderOfSTO WellOrderingRel) K hK T hTcard hsub⟩

open Classical in
theorem isOrientable_of_isSubdivision_simplexComplex
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    {K : Geometry.SimplicialComplex ℝ E} [Finite K.faces]
    {T : Finset E} (hT : AffineIndependent ℝ ((↑) : T → E))
    {n : ℕ} (hTcard : T.card = n + 1) (h : IsSubdivision K (simplexComplex T hT)) :
    IsOrientable n K := by
  have hTne : T.Nonempty := Finset.card_pos.mp (by omega)
  have hspace : K.space = convexHull ℝ (T : Set E) :=
    h.space_eq.trans (simplexComplex_space T hT hTne)
  have hball : IsPLBall n K.space := by
    rw [hspace]
    exact isPLBall_convexHull_of_affineIndependent T hT hTcard
  cases n with
  | zero => exact isOrientable_zero K
  | succ n =>
    exact isOrientable_of_space_subset_convexHull K hball.isCombinatorialManifoldWithBoundary
      T hTcard hspace.subset

open Classical in
private theorem orderValueOfCard_cycleIcc_last
    (r : LinearOrder E) {s : Finset E} {n : ℕ} (hs : s.card = n + 1)
    {a : E} (ha : a ∈ s) :
    orderValueOfCard r s hs
      (Fin.cycleIcc (orderPositionOfCard r s hs a ha) (Fin.last n) (Fin.last n)) = a := by
  let _ := r
  rw [Fin.cycleIcc_of_last (Fin.le_last _)]
  change ((Finset.orderIsoOfFin s hs) ((Finset.orderIsoOfFin s hs).symm ⟨a, ha⟩)).1 = a
  simp only [OrderIso.apply_symm_apply]

open Classical in
private theorem orderValueOfCard_cycleIcc_castSucc
    (r : LinearOrder E) {s f : Finset E} {n : ℕ}
    (hs : s.card = n + 1) (hf : f.card = n) {a : E} (ha : a ∈ s)
    (herase : @Finset.erase E (Classical.decEq E) s a = f) (i : Fin n) :
    orderValueOfCard r s hs
      (Fin.cycleIcc (orderPositionOfCard r s hs a ha) (Fin.last n) i.castSucc) =
      orderValueOfCard r f hf i := by
  have h := orderValueOfCard_erase_apply r s hs ha (herase.symm ▸ hf) i
  simpa only [herase] using h.symm

open Classical in
private theorem simplexCoordinateMatrix_det_facet
    [NormedAddCommGroup E] [NormedSpace ℝ E]
    (r : LinearOrder E) {n : ℕ} {s f u g : Finset E}
    (hs : s.card = n + 2) (hf : f.card = n + 1)
    (hu : u.card = n + 2) (hg : g.card = n + 1)
    {a b : E} (ha : a ∈ s) (hb : b ∈ u)
    (hsErase : @Finset.erase E (Classical.decEq E) s a = f)
    (huErase : @Finset.erase E (Classical.decEq E) u b = g)
    (hindep : AffineIndependent ℝ ((↑) : u → E))
    (hfg : convexHull ℝ (f : Set E) ⊆ convexHull ℝ (g : Set E)) :
    let qS := Fin.cycleIcc (orderPositionOfCard r s hs a ha) (Fin.last (n + 1))
    let qU := Fin.cycleIcc (orderPositionOfCard r u hu b hb) (Fin.last (n + 1))
    ((simplexCoordinateMatrix r hs hu).submatrix qS qU).det =
      weights u a b * (simplexCoordinateMatrix r hf hg).det := by
  let _ := r
  intro qS qU
  let C := (simplexCoordinateMatrix r hs hu).submatrix qS qU
  have huEraseR : @Finset.erase E r.toDecidableEq u b = g := by
    rw [show r.toDecidableEq = Classical.decEq E from Subsingleton.elim _ _]
    exact huErase
  have hgu : g ⊆ u := huEraseR ▸ Finset.erase_subset b u
  have hbg : b ∉ g := huEraseR ▸ Finset.notMem_erase b u
  have hsEnum (i : Fin (n + 1)) :
      orderValueOfCard r s hs (qS i.castSucc) = orderValueOfCard r f hf i :=
    orderValueOfCard_cycleIcc_castSucc r hs hf ha hsErase i
  have huEnum (i : Fin (n + 1)) :
      orderValueOfCard r u hu (qU i.castSucc) = orderValueOfCard r g hg i :=
    orderValueOfCard_cycleIcc_castSucc r hu hg hb huErase i
  have hsLast : orderValueOfCard r s hs (qS (Fin.last (n + 1))) = a :=
    orderValueOfCard_cycleIcc_last r hs ha
  have huLast : orderValueOfCard r u hu (qU (Fin.last (n + 1))) = b :=
    orderValueOfCard_cycleIcc_last r hu hb
  have hminor : C.submatrix Fin.castSucc Fin.castSucc = simplexCoordinateMatrix r hf hg := by
    ext i j
    change weights u (orderValueOfCard r s hs (qS i.castSucc))
      (orderValueOfCard r u hu (qU j.castSucc)) =
      weights g (orderValueOfCard r f hf i) (orderValueOfCard r g hg j)
    rw [hsEnum, huEnum]
    exact weights_eq_of_subset_of_mem hindep hgu
      (hfg (subset_convexHull ℝ _ (Finset.orderEmbOfFin_mem f hf i)))
      (Finset.orderEmbOfFin_mem g hg j)
  have hcol : ∀ i, i ≠ Fin.last (n + 1) → C i (Fin.last (n + 1)) = 0 := by
    intro i hi
    obtain ⟨j, rfl⟩ := Fin.eq_castSucc_of_ne_last hi
    change weights u (orderValueOfCard r s hs (qS j.castSucc))
      (orderValueOfCard r u hu (qU (Fin.last (n + 1)))) = 0
    rw [hsEnum, huLast]
    exact weights_eq_zero_of_subset_of_notMem hindep hgu
      (hfg (subset_convexHull ℝ _ (Finset.orderEmbOfFin_mem f hf j))) hb hbg
  have hcorner : C (Fin.last (n + 1)) (Fin.last (n + 1)) = weights u a b := by
    change weights u (orderValueOfCard r s hs (qS (Fin.last (n + 1))))
      (orderValueOfCard r u hu (qU (Fin.last (n + 1)))) = _
    rw [hsLast, huLast]
  change C.det = _
  rw [Matrix.det_succ_column C (Fin.last (n + 1)), Finset.sum_eq_single (Fin.last (n + 1))]
  · have hminor' : C.submatrix (Fin.last (n + 1)).succAbove (Fin.last (n + 1)).succAbove =
        simplexCoordinateMatrix r hf hg := by
      ext i j
      simpa only [Matrix.submatrix_apply, Fin.succAbove_last_apply] using
        congrFun (congrFun hminor i) j
    rw [hcorner, hminor']
    norm_num [Fin.val_last, ← two_mul, pow_mul]
  · intro i _ hi
    rw [hcol i hi, mul_zero, zero_mul]
  · simp only [Finset.mem_univ, not_true_eq_false, IsEmpty.forall_iff]

private theorem sign_det_permute_columns
    {ι : Type*} [Fintype ι] [DecidableEq ι]
    (q : Equiv.Perm ι) (A : Matrix ι ι ℝ) :
    (SignType.sign (A.submatrix id q).det : ℤ) =
      (Equiv.Perm.sign q : ℤ) * (SignType.sign A.det : ℤ) := by
  rw [Matrix.det_permute']
  rcases Int.units_eq_one_or (Equiv.Perm.sign q) with h | h <;>
    simp [h, Left.sign_neg, SignType.coe_neg]

open Classical in
theorem affineSimplexOrientationSign_mul_simplexBoundaryCoefficient
    [NormedAddCommGroup E] [NormedSpace ℝ E]
    (r : LinearOrder E) {n : ℕ} {s f u g : Finset E}
    (hs : s.card = n + 2) (hf : f.card = n + 1)
    (hu : u.card = n + 2) (hg : g.card = n + 1)
    (hsindep : AffineIndependent ℝ ((↑) : s → E))
    (huindep : AffineIndependent ℝ ((↑) : u → E))
    (hfs : f ⊆ s) (hgu : g ⊆ u)
    (hsu : convexHull ℝ (s : Set E) ⊆ convexHull ℝ (u : Set E))
    (hfg : convexHull ℝ (f : Set E) ⊆ convexHull ℝ (g : Set E)) :
    affineSimplexOrientationSign r hs hu * Homology.simplexBoundaryCoefficient r s f =
      affineSimplexOrientationSign r hf hg * Homology.simplexBoundaryCoefficient r u g := by
  obtain ⟨a, haf, has⟩ := Finset.exists_eq_insert_iff.mpr ⟨hfs, by omega⟩
  obtain ⟨b, hbg, hbu⟩ := Finset.exists_eq_insert_iff.mpr ⟨hgu, by omega⟩
  have ha : a ∈ s := has ▸ Finset.mem_insert_self a f
  have hb : b ∈ u := hbu ▸ Finset.mem_insert_self b g
  have hsErase : @Finset.erase E (Classical.decEq E) s a = f := by
    have hdec : Classical.decEq E = r.toDecidableEq := Subsingleton.elim _ _
    rw [hdec, ← has, Finset.erase_insert haf]
  have huErase : @Finset.erase E (Classical.decEq E) u b = g := by
    have hdec : Classical.decEq E = r.toDecidableEq := Subsingleton.elim _ _
    rw [hdec, ← hbu, Finset.erase_insert hbg]
  let qS := Fin.cycleIcc (orderPositionOfCard r s hs a ha) (Fin.last (n + 1))
  let qU := Fin.cycleIcc (orderPositionOfCard r u hu b hb) (Fin.last (n + 1))
  let A := (simplexCoordinateMatrix r hs hu).submatrix qS id
  let C := A.submatrix id qU
  have hdet : C.det = weights u a b * (simplexCoordinateMatrix r hf hg).det :=
    simplexCoordinateMatrix_det_facet r hs hf hu hg ha hb hsErase huErase huindep hfg
  have hC : C.det ≠ 0 := by
    dsimp only [C, A]
    rw [Matrix.det_permute', Matrix.det_permute]
    apply mul_ne_zero
    · exact_mod_cast (Units.ne_zero (Equiv.Perm.sign qU))
    · apply mul_ne_zero
      · exact_mod_cast (Units.ne_zero (Equiv.Perm.sign qS))
      · exact simplexCoordinateMatrix_det_ne_zero r hs hu hsindep hsu
  have hpos : 0 < weights u a b := by
    have hne : weights u a b ≠ 0 := by
      intro hz
      exact hC (by rw [hdet, hz, zero_mul])
    exact lt_of_le_of_ne (weights_nonneg (hsu (subset_convexHull ℝ _ ha)) hb) hne.symm
  have hsignC : (SignType.sign C.det : ℤ) = affineSimplexOrientationSign r hf hg := by
    rw [hdet, sign_mul, sign_pos hpos, one_mul]
    rfl
  have hU := sign_cycleIcc_orderPosition_mul_simplexBoundaryCoefficient r hu hb huErase
  change (Equiv.Perm.sign qU : ℤ) * Homology.simplexBoundaryCoefficient r u g = _ at hU
  have hS := sign_permuted_simplexCoordinateMatrix_mul_boundary r hs hu ha hsErase
  change (SignType.sign A.det : ℤ) * (-1 : ℤ) ^ (n + 1) = _ at hS
  calc
    affineSimplexOrientationSign r hs hu * Homology.simplexBoundaryCoefficient r s f =
        (SignType.sign A.det : ℤ) * (-1 : ℤ) ^ (n + 1) := hS.symm
    _ = ((Equiv.Perm.sign qU : ℤ) * (SignType.sign A.det : ℤ)) *
        Homology.simplexBoundaryCoefficient r u g := by rw [← hU]; ring
    _ = (SignType.sign C.det : ℤ) * Homology.simplexBoundaryCoefficient r u g := by
      rw [show (SignType.sign C.det : ℤ) = _ from sign_det_permute_columns qU A]
    _ = affineSimplexOrientationSign r hf hg * Homology.simplexBoundaryCoefficient r u g := by rw [hsignC]

theorem subdivision_carrierFace_spec
    [NormedAddCommGroup E] [NormedSpace ℝ E]
    {K K' : Geometry.SimplicialComplex ℝ E} (h : IsSubdivision K' K)
    {s : Finset E} (hs : s ∈ K'.faces) :
    carrierFace K (s.centroid ℝ id) ∈ K.faces ∧
      convexHull ℝ (s : Set E) ⊆
        convexHull ℝ ((carrierFace K (s.centroid ℝ id) : Finset E) : Set E) := by
  have hx : s.centroid ℝ id ∈ Analysis.Convex.openSimplex s := centroid_mem_openSimplex_of_mem_faces K' s hs
  have hxK : s.centroid ℝ id ∈ K.space :=
    h.space_eq ▸ K'.convexHull_subset_space hs (DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull s hx)
  exact ⟨carrierFace_mem hxK,
    h.convexHull_subset_of_mem_openSimplex (carrierFace_mem hxK) hs hx (mem_convexHull_carrierFace
        hxK)⟩

theorem subdivision_carrierFace_card
    [NormedAddCommGroup E] [NormedSpace ℝ E]
    {K K' : Geometry.SimplicialComplex ℝ E} (h : IsSubdivision K' K)
    {N : ℕ} (hcard : ∀ t ∈ K.faces, t.card ≤ N)
    {s : Finset E} (hs : s ∈ K'.faces) (hscard : s.card = N) :
    (carrierFace K (s.centroid ℝ id)).card = N := by
  obtain ⟨ht, hst⟩ := subdivision_carrierFace_spec h hs
  have hle := (K'.indep hs).card_le_card_of_subset_affineSpan
    ((subset_convexHull ℝ _).trans (hst.trans (convexHull_subset_affineSpan _)))
  exact le_antisymm (hcard _ ht) (hscard ▸ hle)

noncomputable def subdivisionOrientationSign
    [NormedAddCommGroup E] [NormedSpace ℝ E]
    {K : Geometry.SimplicialComplex ℝ E} [Finite K.faces] {n : ℕ}
    (o : CoherentOrientation n K) (s : Finset E) : ℤ :=
  if hs : s.card = n + 1 then
    let t := carrierFace K (s.centroid ℝ id)
    if ht : t.card = n + 1 then
      affineSimplexOrientationSign o.vertexOrder hs ht * o.sign t
    else 0
  else 0

theorem subdivisionOrientationSign_eq
    [NormedAddCommGroup E] [NormedSpace ℝ E]
    {K : Geometry.SimplicialComplex ℝ E} [Finite K.faces] {n : ℕ}
    (o : CoherentOrientation n K) {s : Finset E} (hs : s.card = n + 1)
    (ht : (carrierFace K (s.centroid ℝ id)).card = n + 1) :
    subdivisionOrientationSign o s =
      affineSimplexOrientationSign o.vertexOrder hs ht * o.sign (carrierFace K (s.centroid ℝ id)) :=
          by
  simp only [subdivisionOrientationSign, dite_eq_left hs, dite_eq_left ht]

open Classical in
theorem subdivisionOrientationSign_eq_one_or_neg_one
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    {K K' : Geometry.SimplicialComplex ℝ E} [Finite K.faces] {n : ℕ}
    (hK : IsCombinatorialManifoldWithBoundary n K) (o : CoherentOrientation n K)
    (h : IsSubdivision K' K) {s : Finset E} (hs : s ∈ K'.faces) (hscard : s.card = n + 1) :
    subdivisionOrientationSign o s = 1 ∨ subdivisionOrientationSign o s = -1 := by
  obtain ⟨ht, hst⟩ := subdivision_carrierFace_spec h hs
  have hbound : ∀ t ∈ K.faces, t.card ≤ n + 1 := by
    cases n with
    | zero => exact fun _ ht => hK.card_le_one ht
    | succ n => exact fun _ ht => hK.card_le K ht
  have htcard := subdivision_carrierFace_card h hbound hs hscard
  rw [subdivisionOrientationSign_eq o hscard htcard]
  rcases affineSimplexOrientationSign_eq_one_or_neg_one o.vertexOrder hscard htcard
      (K'.indep hs) hst with hsign | hsign <;>
    rcases o.sign_top _ ht htcard with ho | ho <;> simp [hsign, ho]

open Classical in
private theorem coface_intersection_of_convexHull_subset
    [NormedAddCommGroup E] [NormedSpace ℝ E]
    (K : Geometry.SimplicialComplex ℝ E) {n : ℕ} {S T f : Finset E}
    (hS : S ∈ K.faces) (hT : T ∈ K.faces) (hST : S ≠ T)
    (hScard : S.card = n + 2) (hTcard : T.card = n + 2)
    (hf : AffineIndependent ℝ ((↑) : f → E)) (hfcard : f.card = n + 1)
    (hfS : convexHull ℝ (f : Set E) ⊆ convexHull ℝ (S : Set E))
    (hfT : convexHull ℝ (f : Set E) ⊆ convexHull ℝ (T : Set E)) :
    S ∩ T ∈ K.faces ∧ (S ∩ T).card = n + 1 ∧
      convexHull ℝ (f : Set E) ⊆ convexHull ℝ ((S ∩ T : Finset E) : Set E) := by
  have hsub : convexHull ℝ (f : Set E) ⊆ convexHull ℝ ((S ∩ T : Finset E) : Set E) := by
    rw [Finset.coe_inter]
    exact fun _ hx => K.inter_subset_convexHull hS hT ⟨hfS hx, hfT hx⟩
  have hle := hf.card_le_card_of_subset_affineSpan
    ((subset_convexHull ℝ _).trans (hsub.trans (convexHull_subset_affineSpan _)))
  have hproper : S ∩ T ⊂ S := by
    refine Finset.ssubset_iff_subset_ne.mpr ⟨Finset.inter_subset_left, ?_⟩
    intro hEq
    apply hST
    exact Finset.eq_of_subset_of_card_le
      (by rw [← hEq]; exact Finset.inter_subset_right) (by rw [hScard, hTcard])
  have hlt := Finset.card_lt_card hproper
  have hcard : (S ∩ T).card = n + 1 := by omega
  exact ⟨K.down_closed hS Finset.inter_subset_left (Finset.card_pos.mp (by omega)), hcard, hsub⟩

open Classical in
theorem CoherentOrientation.affine_coface_pair_cancel
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    {K : Geometry.SimplicialComplex ℝ E} [Finite K.faces] {n : ℕ}
    (hK : IsCombinatorialManifoldWithBoundary (n + 1) K) (o : CoherentOrientation (n + 1) K)
    (K' : Geometry.SimplicialComplex ℝ E) {s t f S T : Finset E}
    (hs : s ∈ K'.faces) (ht : t ∈ K'.faces) (hst : s ≠ t)
    (hfs : f ⊆ s) (hft : f ⊆ t) (hfcard : f.card = n + 1)
    (hscard : s.card = n + 2) (htcard : t.card = n + 2)
    (hS : S ∈ K.faces) (hT : T ∈ K.faces)
    (hScard : S.card = n + 2) (hTcard : T.card = n + 2)
    (hsS : convexHull ℝ (s : Set E) ⊆ convexHull ℝ (S : Set E))
    (htT : convexHull ℝ (t : Set E) ⊆ convexHull ℝ (T : Set E)) :
    (affineSimplexOrientationSign o.vertexOrder hscard hScard * o.sign S) *
        Homology.simplexBoundaryCoefficient o.vertexOrder s f +
      (affineSimplexOrientationSign o.vertexOrder htcard hTcard * o.sign T) *
        Homology.simplexBoundaryCoefficient o.vertexOrder t f = 0 := by
  by_cases hST : S = T
  · subst T
    have hcancel := affineSimplexOrientationSign_pair_cancel o.vertexOrder K' hs ht hst hfs hft
      hfcard hscard htcard hScard hsS htT
    calc
      _ = (affineSimplexOrientationSign o.vertexOrder hscard hScard *
          Homology.simplexBoundaryCoefficient o.vertexOrder s f +
        affineSimplexOrientationSign o.vertexOrder htcard hScard *
          Homology.simplexBoundaryCoefficient o.vertexOrder t f) * o.sign S := by ring
      _ = 0 := by rw [hcancel, zero_mul]
  · have hfK' : f ∈ K'.faces := K'.down_closed hs hfs (Finset.card_pos.mp (by omega))
    obtain ⟨hF, hFcard, hfF⟩ := coface_intersection_of_convexHull_subset K hS hT hST hScard hTcard
      (K'.indep hfK') hfcard ((convexHull_mono (Finset.coe_subset.mpr hfs)).trans hsS)
      ((convexHull_mono (Finset.coe_subset.mpr hft)).trans htT)
    have hSCo : S ∈ faceCofaces K (S ∩ T) (n + 2) :=
      (mem_faceCofaces K).mpr ⟨hS, hScard, Finset.inter_subset_left⟩
    have hTCo : T ∈ faceCofaces K (S ∩ T) (n + 2) :=
      (mem_faceCofaces K).mpr ⟨hT, hTcard, Finset.inter_subset_right⟩
    have hpairSub : ({S, T} : Finset (Finset E)) ⊆ faceCofaces K (S ∩ T) (n + 2) := by
      simp only [Finset.insert_subset_iff, Finset.singleton_subset_iff]
      exact ⟨hSCo, hTCo⟩
    have htwo : (faceCofaces K (S ∩ T) (n + 2)).card = 2 := by
      have hge := Finset.card_le_card hpairSub
      rw [Finset.card_pair hST] at hge
      exact (hK.card_faceCofaces_eq_one_or_two K hF hFcard).resolve_left (by omega)
    have hpair : faceCofaces K (S ∩ T) (n + 2) = {S, T} := by
      apply (Finset.eq_of_subset_of_card_le hpairSub ?_).symm
      rw [htwo, Finset.card_pair hST]
    have hcancel := o.pair_cancel_of_faceCofaces_eq hF hFcard hST hpair
    have hcompatS := affineSimplexOrientationSign_mul_simplexBoundaryCoefficient o.vertexOrder
      hscard hfcard hScard hFcard (K'.indep hs) (K.indep hS) hfs Finset.inter_subset_left hsS hfF
    have hcompatT := affineSimplexOrientationSign_mul_simplexBoundaryCoefficient o.vertexOrder
      htcard hfcard hTcard hFcard (K'.indep ht) (K.indep hT) hft Finset.inter_subset_right htT hfF
    calc
      _ = o.sign S * (affineSimplexOrientationSign o.vertexOrder hscard hScard *
          Homology.simplexBoundaryCoefficient o.vertexOrder s f) +
        o.sign T * (affineSimplexOrientationSign o.vertexOrder htcard hTcard *
          Homology.simplexBoundaryCoefficient o.vertexOrder t f) := by ring
      _ = o.sign S * (affineSimplexOrientationSign o.vertexOrder hfcard hFcard *
          Homology.simplexBoundaryCoefficient o.vertexOrder S (S ∩ T)) +
        o.sign T * (affineSimplexOrientationSign o.vertexOrder hfcard hFcard *
          Homology.simplexBoundaryCoefficient o.vertexOrder T (S ∩ T)) := by rw [hcompatS, hcompatT]
      _ = affineSimplexOrientationSign o.vertexOrder hfcard hFcard *
        (o.sign S * Homology.simplexBoundaryCoefficient o.vertexOrder S (S ∩ T) +
          o.sign T * Homology.simplexBoundaryCoefficient o.vertexOrder T (S ∩ T)) := by ring
      _ = 0 := by rw [hcancel, mul_zero]

open Classical in
noncomputable def CoherentOrientation.subdivision
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    {K K' : Geometry.SimplicialComplex ℝ E} [Finite K.faces] [Finite K'.faces] {n : ℕ}
    (o : CoherentOrientation (n + 1) K) (hK : IsCombinatorialManifoldWithBoundary (n + 1) K)
    (h : IsSubdivision K' K) : CoherentOrientation (n + 1) K' where
  vertexOrder := o.vertexOrder
  sign := subdivisionOrientationSign o
  sign_top := fun _ hs hscard => subdivisionOrientationSign_eq_one_or_neg_one hK o h hs hscard
  coherent := by
    intro f hf hfcard hnotone
    have hK' := hK.of_isSubdivision h
    have htwo : (faceCofaces K' f (n + 2)).card = 2 :=
      (hK'.card_faceCofaces_eq_one_or_two K' hf hfcard).resolve_left hnotone
    obtain ⟨s, t, hst, hcofaces⟩ := Finset.card_eq_two.mp htwo
    have hsco : s ∈ faceCofaces K' f (n + 2) := by
      rw [hcofaces]
      exact Finset.mem_insert_self s {t}
    have htco : t ∈ faceCofaces K' f (n + 2) := by
      rw [hcofaces]
      exact Finset.mem_insert_of_mem (Finset.mem_singleton_self t)
    obtain ⟨hs, hscard, hfs⟩ := (mem_faceCofaces K').mp hsco
    obtain ⟨ht, htcard, hft⟩ := (mem_faceCofaces K').mp htco
    obtain ⟨hS, hsS⟩ := subdivision_carrierFace_spec h hs
    obtain ⟨hT, htT⟩ := subdivision_carrierFace_spec h ht
    have hScard := subdivision_carrierFace_card h (fun u hu => hK.card_le K hu) hs hscard
    have hTcard := subdivision_carrierFace_card h (fun u hu => hK.card_le K hu) ht htcard
    rw [orientedBoundary_eq_sum_faceCofaces, hcofaces]
    simp only [Finset.sum_insert, Finset.sum_singleton, Finset.mem_singleton, hst,
        not_false_eq_true]
    rw [subdivisionOrientationSign_eq o hscard hScard, subdivisionOrientationSign_eq o htcard
        hTcard]
    exact o.affine_coface_pair_cancel hK K' hs ht hst hfs hft hfcard hscard htcard
      hS hT hScard hTcard hsS htT

open Classical in
theorem IsOrientable.subdivision
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    {K K' : Geometry.SimplicialComplex ℝ E} [Finite K.faces] [Finite K'.faces] {n : ℕ}
    (ho : IsOrientable n K) (hK : IsCombinatorialManifoldWithBoundary n K)
    (h : IsSubdivision K' K) : IsOrientable n K' := by
  cases n with
  | zero => exact isOrientable_zero K'
  | succ n =>
    obtain ⟨o⟩ := ho
    exact ⟨o.subdivision hK h⟩

private theorem subdivision_restrict_convexHull_space
    [NormedAddCommGroup E] [NormedSpace ℝ E]
    {K K' : Geometry.SimplicialComplex ℝ E} (h : IsSubdivision K' K)
    {S : Finset E} (hS : S ∈ K.faces) :
    (restrict K' (convexHull ℝ (S : Set E))).space = convexHull ℝ (S : Set E) :=
  restrict_space_of_eq_biUnion K' _ (h.convexHull_eq_biUnion hS)

theorem IsSubdivision.exists_face_card_eq_convexHull_subset
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    {K K' : Geometry.SimplicialComplex ℝ E} [Finite K'.faces]
    (h : IsSubdivision K' K) {S : Finset E} (hS : S ∈ K.faces) :
    ∃ s ∈ K'.faces, s.card = S.card ∧ convexHull ℝ (s : Set E) ⊆ convexHull ℝ (S : Set E) := by
  classical
  let R := PiecewiseLinear.restrict K' (convexHull ℝ (S : Set E))
  let _ : Finite R.faces := (restrict_faces_finite K' _).to_subtype
  have hspace : R.space = convexHull ℝ (S : Set E) :=
    subdivision_restrict_convexHull_space h hS
  have hpos := Finset.card_pos.mpr (K.nonempty_of_mem_faces hS)
  have hball : IsPLBall (S.card - 1) R.space := by
    rw [hspace]
    exact isPLBall_convexHull_of_affineIndependent S (K.indep hS) (by omega)
  obtain ⟨x, hx⟩ := hball.nonempty
  obtain ⟨f, hf, _⟩ := R.mem_space_iff.mp hx
  obtain ⟨s, hs, _, hcard⟩ := exists_face_superset_card_eq_of_isPLBall R hball hf
  exact ⟨s, hs.1, by omega, hs.2⟩

open Classical in
theorem exists_orientationSign_on_subdivision_face
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    {K K' : Geometry.SimplicialComplex ℝ E} [Finite K'.faces] {n : ℕ}
    (hK' : IsCombinatorialManifoldWithBoundary (n + 1) K')
    (o : CoherentOrientation (n + 1) K') (h : IsSubdivision K' K)
    {S : Finset E} (hS : S ∈ K.faces) (hScard : S.card = n + 2) :
    ∃ ε : ℤ, (ε = 1 ∨ ε = -1) ∧ ∀ s ∈ K'.faces, ∀ hs : s.card = n + 2,
      convexHull ℝ (s : Set E) ⊆ convexHull ℝ (S : Set E) →
        o.sign s = affineSimplexOrientationSign o.vertexOrder hs hScard * ε := by
  classical
  let R := restrict K' (convexHull ℝ (S : Set E))
  let _ : Finite R.faces := (restrict_faces_finite K' _).to_subtype
  have hspace : R.space = convexHull ℝ (S : Set E) :=
    subdivision_restrict_convexHull_space h hS
  have hball : IsPLBall (n + 1) R.space := by
    rw [hspace]
    exact isPLBall_convexHull_of_affineIndependent S (K.indep hS) hScard
  have hR := hball.isCombinatorialManifoldWithBoundary
  let q := o.restrict K' R (restrict_faces_subset K' _) hK' hR
  let c := CoherentOrientation.ofConvexHull o.vertexOrder R hR S hScard hspace.subset
  obtain ⟨s₀, hs₀, hcard₀, hsub₀⟩ := h.exists_face_card_eq_convexHull_subset hS
  have hcard₀' : s₀.card = n + 2 := hcard₀.trans hScard
  have hs₀R : s₀ ∈ R.faces := ⟨hs₀, hsub₀⟩
  refine ⟨q.sign s₀ * c.sign s₀, ?_, ?_⟩
  · rcases q.sign_top s₀ hs₀R hcard₀' with hq | hq <;>
      rcases c.sign_top s₀ hs₀R hcard₀' with hc | hc <;> simp [hq, hc]
  · intro s hs hscard hsub
    have hsR : s ∈ R.faces := ⟨hs, hsub⟩
    have hratio := q.sign_mul_sign_eq_of_dualGraph_reachable hR c rfl
      (hR.dualGraph_preconnected (by rw [hspace]; exact (convex_convexHull ℝ _).isPreconnected)
        ⟨s, hsR, hscard⟩ ⟨s₀, hs₀R, hcard₀'⟩)
    change o.sign s * (if hs : s.card = n + 2 then
      affineSimplexOrientationSign o.vertexOrder hs hScard else 0) =
        q.sign s₀ * c.sign s₀ at hratio
    rw [dite_eq_left hscard] at hratio
    rcases affineSimplexOrientationSign_eq_one_or_neg_one o.vertexOrder hscard hScard
      (K'.indep hs) hsub with hsign | hsign <;> rw [hsign] at hratio ⊢ <;> linarith

private theorem exists_subdivision_coface_in_parent
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    {K K' : Geometry.SimplicialComplex ℝ E} [Finite K'.faces] {n : ℕ}
    (h : IsSubdivision K' K) {S f : Finset E} (hS : S ∈ K.faces)
    (hScard : S.card = n + 2) (hf : f ∈ K'.faces)
    (hfS : convexHull ℝ (f : Set E) ⊆ convexHull ℝ (S : Set E)) :
    ∃ s ∈ K'.faces, f ⊆ s ∧ s.card = n + 2 ∧
      convexHull ℝ (s : Set E) ⊆ convexHull ℝ (S : Set E) := by
  let R := restrict K' (convexHull ℝ (S : Set E))
  let _ : Finite R.faces := (restrict_faces_finite K' _).to_subtype
  have hball : IsPLBall (n + 1) R.space := by
    rw [show R.space = convexHull ℝ (S : Set E) from subdivision_restrict_convexHull_space h hS]
    exact isPLBall_convexHull_of_affineIndependent S (K.indep hS) hScard
  obtain ⟨s, hs, hfs, hscard⟩ :=
    exists_face_superset_card_eq_of_isPLBall R hball (show f ∈ R.faces from ⟨hf, hfS⟩)
  exact ⟨s, hs.1, hfs, hscard, hs.2⟩

theorem IsSubdivision.exists_adjacent_faces
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    {K K' : Geometry.SimplicialComplex ℝ E} [Finite K'.faces] {n : ℕ}
    (h : IsSubdivision K' K) {S T F : Finset E}
    (hS : S ∈ K.faces) (hT : T ∈ K.faces) (hF : F ∈ K.faces) (hST : S ≠ T)
    (hScard : S.card = n + 2) (hTcard : T.card = n + 2) (hFcard : F.card = n + 1)
    (hFS : F ⊆ S) (hFT : F ⊆ T) :
    ∃ f ∈ K'.faces, ∃ s ∈ K'.faces, ∃ t ∈ K'.faces,
      f.card = n + 1 ∧ s.card = n + 2 ∧ t.card = n + 2 ∧ s ≠ t ∧ f ⊆ s ∧ f ⊆ t ∧
      convexHull ℝ (f : Set E) ⊆ convexHull ℝ (F : Set E) ∧
      convexHull ℝ (s : Set E) ⊆ convexHull ℝ (S : Set E) ∧
      convexHull ℝ (t : Set E) ⊆ convexHull ℝ (T : Set E) := by
  classical
  obtain ⟨f, hf, hfcard, hfF⟩ := h.exists_face_card_eq_convexHull_subset hF
  obtain ⟨s, hs, hfs, hscard, hsS⟩ := exists_subdivision_coface_in_parent h hS hScard hf
    (hfF.trans (convexHull_mono (Finset.coe_subset.mpr hFS)))
  obtain ⟨t, ht, hft, htcard, htT⟩ := exists_subdivision_coface_in_parent h hT hTcard hf
    (hfF.trans (convexHull_mono (Finset.coe_subset.mpr hFT)))
  refine ⟨f, hf, s, hs, t, ht, hfcard.trans hFcard, hscard, htcard, ?_, hfs, hft, hfF, hsS, htT⟩
  intro heq
  have hsub : convexHull ℝ (s : Set E) ⊆ convexHull ℝ ((S ∩ T : Finset E) : Set E) := by
    rw [Finset.coe_inter]
    intro x hx
    exact K.inter_subset_convexHull hS hT ⟨hsS hx, htT (heq ▸ hx)⟩
  have hle := (K'.indep hs).card_le_card_of_subset_affineSpan
    ((subset_convexHull ℝ _).trans (hsub.trans (convexHull_subset_affineSpan _)))
  have hproper : S ∩ T ⊂ S := by
    refine Finset.ssubset_iff_subset_ne.mpr ⟨Finset.inter_subset_left, ?_⟩
    intro hinter
    apply hST
    exact Finset.eq_of_subset_of_card_le
      (by rw [← hinter]; exact Finset.inter_subset_right) (by rw [hScard, hTcard])
  have hlt := Finset.card_lt_card hproper
  omega

open Classical in
noncomputable def CoherentOrientation.ofSubdivision
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    {K K' : Geometry.SimplicialComplex ℝ E} [Finite K.faces] [Finite K'.faces] {n : ℕ}
    (o : CoherentOrientation (n + 1) K') (hK : IsCombinatorialManifoldWithBoundary (n + 1) K)
    (h : IsSubdivision K' K) : CoherentOrientation (n + 1) K := by
  classical
  have hK' := hK.of_isSubdivision h
  let g (S : Finset E) : ℤ := if hs : S ∈ K.faces ∧ S.card = n + 2 then
    (exists_orientationSign_on_subdivision_face hK' o h hs.1 hs.2).choose else 0
  have hg (S : Finset E) (hS : S ∈ K.faces) (hScard : S.card = n + 2) :
      (g S = 1 ∨ g S = -1) ∧ ∀ s ∈ K'.faces, ∀ hs : s.card = n + 2,
        convexHull ℝ (s : Set E) ⊆ convexHull ℝ (S : Set E) →
          o.sign s = affineSimplexOrientationSign o.vertexOrder hs hScard * g S := by
    dsimp only [g]
    rw [dite_eq_left ⟨hS, hScard⟩]
    exact (exists_orientationSign_on_subdivision_face hK' o h hS hScard).choose_spec
  refine {
    vertexOrder := o.vertexOrder
    sign := g
    sign_top := fun S hS hScard => (hg S hS hScard).1
    coherent := ?_ }
  intro F hF hFcard hnotone
  have htwo : (faceCofaces K F (n + 2)).card = 2 :=
    (hK.card_faceCofaces_eq_one_or_two K hF hFcard).resolve_left hnotone
  obtain ⟨S, T, hST, hcofaces⟩ := Finset.card_eq_two.mp htwo
  have hSCo : S ∈ faceCofaces K F (n + 2) := by
    rw [hcofaces]
    exact Finset.mem_insert_self S {T}
  have hTCo : T ∈ faceCofaces K F (n + 2) := by
    rw [hcofaces]
    exact Finset.mem_insert_of_mem (Finset.mem_singleton_self T)
  obtain ⟨hS, hScard, hFS⟩ := (mem_faceCofaces K).mp hSCo
  obtain ⟨hT, hTcard, hFT⟩ := (mem_faceCofaces K).mp hTCo
  obtain ⟨f, hf, s, hs, t, ht, hfcard, hscard, htcard, hst, hfs, hft, hfF, hsS, htT⟩ :=
    h.exists_adjacent_faces hS hT hF hST hScard hTcard hFcard hFS hFT
  have hsub : ({s, t} : Finset (Finset E)) ⊆ faceCofaces K' f (n + 2) := by
    simp only [Finset.insert_subset_iff, Finset.singleton_subset_iff]
    exact ⟨(mem_faceCofaces K').mpr ⟨hs, hscard, hfs⟩,
      (mem_faceCofaces K').mpr ⟨ht, htcard, hft⟩⟩
  have htwo' : (faceCofaces K' f (n + 2)).card = 2 := by
    have hge := Finset.card_le_card hsub
    rw [Finset.card_pair hst] at hge
    exact (hK'.card_faceCofaces_eq_one_or_two K' hf hfcard).resolve_left (by omega)
  have hpair : faceCofaces K' f (n + 2) = {s, t} := by
    apply (Finset.eq_of_subset_of_card_le hsub ?_).symm
    rw [htwo', Finset.card_pair hst]
  have hcancel := o.pair_cancel_of_faceCofaces_eq hf hfcard hst hpair
  rw [(hg S hS hScard).2 s hs hscard hsS, (hg T hT hTcard).2 t ht htcard htT] at hcancel
  have hcompatS := affineSimplexOrientationSign_mul_simplexBoundaryCoefficient o.vertexOrder
    hscard hfcard hScard hFcard (K'.indep hs) (K.indep hS) hfs hFS hsS hfF
  have hcompatT := affineSimplexOrientationSign_mul_simplexBoundaryCoefficient o.vertexOrder
    htcard hfcard hTcard hFcard (K'.indep ht) (K.indep hT) hft hFT htT hfF
  have hprod : affineSimplexOrientationSign o.vertexOrder hfcard hFcard *
      (g S * Homology.simplexBoundaryCoefficient o.vertexOrder S F +
        g T * Homology.simplexBoundaryCoefficient o.vertexOrder T F) = 0 := by
    calc
      _ = g S * (affineSimplexOrientationSign o.vertexOrder hfcard hFcard *
          Homology.simplexBoundaryCoefficient o.vertexOrder S F) +
        g T * (affineSimplexOrientationSign o.vertexOrder hfcard hFcard *
          Homology.simplexBoundaryCoefficient o.vertexOrder T F) := by ring
      _ = g S * (affineSimplexOrientationSign o.vertexOrder hscard hScard *
          Homology.simplexBoundaryCoefficient o.vertexOrder s f) +
        g T * (affineSimplexOrientationSign o.vertexOrder htcard hTcard *
          Homology.simplexBoundaryCoefficient o.vertexOrder t f) := by rw [hcompatS, hcompatT]
      _ = 0 := by linear_combination hcancel
  have hfac : affineSimplexOrientationSign o.vertexOrder hfcard hFcard ≠ 0 := by
    rcases affineSimplexOrientationSign_eq_one_or_neg_one o.vertexOrder hfcard hFcard
      (K'.indep hf) hfF with hsign | hsign <;> rw [hsign] <;> norm_num
  rw [orientedBoundary_eq_sum_faceCofaces, hcofaces]
  simp only [Finset.sum_insert, Finset.sum_singleton, Finset.mem_singleton, hST, not_false_eq_true]
  exact (mul_eq_zero.mp hprod).resolve_left hfac

open Classical in
theorem IsOrientable.of_isSubdivision
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    {K K' : Geometry.SimplicialComplex ℝ E} [Finite K.faces] [Finite K'.faces] {n : ℕ}
    (ho : IsOrientable n K') (hK : IsCombinatorialManifoldWithBoundary n K)
    (h : IsSubdivision K' K) : IsOrientable n K := by
  cases n with
  | zero => exact isOrientable_zero K
  | succ n =>
    obtain ⟨o⟩ := ho
    exact ⟨o.ofSubdivision hK h⟩

open Classical in
theorem isOrientable_iff_of_isSubdivision
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    {K K' : Geometry.SimplicialComplex ℝ E} [Finite K.faces] [Finite K'.faces] {n : ℕ}
    (hK : IsCombinatorialManifoldWithBoundary n K) (h : IsSubdivision K' K) :
    IsOrientable n K' ↔ IsOrientable n K :=
  ⟨fun ho => ho.of_isSubdivision hK h, fun ho => ho.subdivision hK h⟩

open Classical in
theorem isOrientable_iff_of_isPLHomeomorphOn
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F]
    {K : Geometry.SimplicialComplex ℝ E} {L : Geometry.SimplicialComplex ℝ F}
    [Finite K.faces] [Finite L.faces] {n : ℕ} {f : E → F}
    (hK : IsCombinatorialManifoldWithBoundary n K) (hf : IsPLHomeomorphOn f K.space L.space) :
    IsOrientable n K ↔ IsOrientable n L := by
  obtain ⟨K₁, L₁, _, hK₁, hK₁fin, hL₁, hL₁fin, hiso, _⟩ :=
    exists_isGlueIso_of_isPLHomeomorphOn K L hf
  let _ : Finite K₁.faces := hK₁fin.to_subtype
  let _ : Finite L₁.faces := hL₁fin.to_subtype
  exact (isOrientable_iff_of_isSubdivision hK hK₁).symm.trans
    ((isOrientable_iff_of_isGlueIso hiso).trans
      (isOrientable_iff_of_isSubdivision (hK.of_isPLHomeomorphOn hf) hL₁))

theorem isOrientable_of_isPLBall
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    {K : Geometry.SimplicialComplex ℝ E} [Finite K.faces] {n : ℕ}
    (h : IsPLBall n K.space) : IsOrientable n K := by
  classical
  cases n with
  | zero => exact isOrientable_zero K
  | succ n =>
    let S := simplexComplex (stdVertices n) (stdVertices_affineIndependent n)
    let _ : Finite S.faces := (simplexComplex_faces_finite _ _).to_subtype
    have hspace : S.space = Convexity.StdSimplex.coordinateSet ℝ (Fin (n + 2)) := by
      rw [simplexComplex_space _ _ (Finset.card_pos.mp (by rw [card_stdVertices]; omega)),
        convexHull_stdVertices]
    have hS : IsPLBall (n + 1) S.space := by
      rw [simplexComplex_space _ _ (Finset.card_pos.mp (by rw [card_stdVertices]; omega))]
      exact isPLBall_convexHull_of_affineIndependent _ (stdVertices_affineIndependent n)
        (card_stdVertices n)
    obtain ⟨f, hf⟩ := h
    have hf' : IsPLHomeomorphOn f S.space K.space := by rwa [hspace]
    exact (isOrientable_iff_of_isPLHomeomorphOn hS.isCombinatorialManifoldWithBoundary hf').mp
      (isOrientable_simplexComplex _ (stdVertices_affineIndependent n) (card_stdVertices n))

theorem isOrientable_of_isPLSphere
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    {K : Geometry.SimplicialComplex ℝ E} [Finite K.faces] {n : ℕ}
    (h : IsPLSphere n K.space) : IsOrientable n K := by
  classical
  cases n with
  | zero => exact isOrientable_zero K
  | succ n =>
    let S := simplexBoundary (stdVertices (n + 1)) (stdVertices_affineIndependent (n + 1))
    let _ : Finite S.faces := (simplexBoundary_faces_finite _ _).to_subtype
    have hS : IsPLSphere (n + 1) S.space := isPLSphere_simplexBoundary_std (n + 1)
    obtain ⟨f, hf⟩ := h
    obtain ⟨g, hg⟩ := hS
    exact (isOrientable_iff_of_isPLHomeomorphOn
      (isPLSphere_simplexBoundary_std (n +
          1)).isCombinatorialManifold.isCombinatorialManifoldWithBoundary
      (hg.symm.trans hf)).mp
        (isOrientable_simplexBoundary _ (stdVertices_affineIndependent (n + 1))
          (card_stdVertices (n + 1)))

end DifferentialGeometry.Topology.PiecewiseLinear
