/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWCoverEulerPull

/-!
# Euler characteristic of finite coverings of compact CW complexes

For a fixed target, we compute the Euler characteristic of every pullback of
every finite covering. The calculation starts with finite discrete sets, passes
through binary open covers by Mayer–Vietoris and is invariant under homotopy
equivalence. Peeling the cells one at a time reduces the result to these cases.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.CWComplexes
namespace CoverEuler

universe u v w

private def Good (B : Type u) [TopologicalSpace B] (X : Type v) [TopologicalSpace X] : Prop :=
  ∃ z : ℤ, ∀ {K : Type} [Field K] {E : Type u} [TopologicalSpace E] {p : E → B} {d : ℕ},
    IsCoveringMap p → (∀ b, Nonempty (↥(p ⁻¹' {b}) ≃ Fin d)) →
      ∀ f : C(X, B), HasEulerOver K (Pull p f) (d * z)

private theorem equiv {B : Type (max u v w)} [TopologicalSpace B]
    {X : Type v} {Y : Type w} [TopologicalSpace X] [TopologicalSpace Y]
    (e : ContinuousMap.HomotopyEquiv X Y) (hy : Good B Y) : Good B X := by
  obtain ⟨z, h⟩ := hy
  exact ⟨z, by
    intro K tK E tE p d hp hd f
    exact transfer.{u,v,w,_} hp e f (h hp hd _)⟩

variable {B : Type u} [TopologicalSpace B]

private theorem discrete (X : Type v) [TopologicalSpace X]
    [DiscreteTopology X] [Finite X] : Good B X := by
  classical
  refine ⟨Nat.card X, ?_⟩
  intro K tK E tE p d hp hd f
  have : DiscreteTopology (Pull p f) := by
    refine discreteTopology_iff_isOpen_singleton.mpr fun z ↦ ?_
    have := (hp (p z.val.2)).discreteTopology_fiber
    let y : ↥(p ⁻¹' {p z.val.2}) := ⟨z.val.2, rfl⟩
    obtain ⟨V, hV, hye⟩ := isOpen_induced_iff.mp (isOpen_discrete ({y} : Set (p ⁻¹' {p z.val.2})))
    have heq : ({z} : Set (Pull p f)) = Subtype.val ⁻¹' (({z.val.1} : Set X) ×ˢ V) := by
      ext w
      constructor
      · rintro (rfl : w = z)
        exact ⟨rfl, show y ∈ Subtype.val ⁻¹' V by rw [hye]; exact rfl⟩
      · rintro ⟨hx, hy⟩
        change w.val.1 = z.val.1 at hx
        have h : p w.val.2 = p z.val.2 := w.property.symm.trans ((congrArg f hx).trans z.property)
        have hy' : (⟨w.val.2, h⟩ : ↥(p ⁻¹' {p z.val.2})) ∈ Subtype.val ⁻¹' V := hy
        rw [hye] at hy'
        exact Subtype.ext (Prod.ext hx (congrArg Subtype.val (show _ = y from hy')))
    rw [heq]
    exact ((isOpen_discrete _).prod hV).preimage continuous_subtypeVal
  let e (x : X) := (hd (f x)).some
  let t : Pull p f ≃ X × Fin d :=
    { toFun := fun z ↦ (z.val.1, e z.val.1 ⟨z.val.2, z.property.symm⟩)
      invFun := fun z ↦ ⟨(z.1, ((e z.1).symm z.2).val),
        Eq.symm ((e z.1).symm z.2).property⟩
      left_inv := fun z ↦ by
        apply Subtype.ext
        refine Prod.ext rfl ?_
        exact congrArg (fun a : ↥(p ⁻¹' {f z.val.1}) ↦ a.val)
          ((e z.val.1).symm_apply_apply _)
      right_inv := fun z ↦ Prod.ext rfl ((e z.1).apply_symm_apply _) }
  have : Finite (Pull p f) := Finite.of_equiv _ t.symm
  have he : (Nat.card (Pull p f) : ℤ) = d * (Nat.card X : ℤ) := by
    rw [Nat.card_congr t, Nat.card_prod, Nat.card_fin, Nat.cast_mul, mul_comm]
  rw [← he]
  exact HasEulerOver.of_discrete

private theorem contractible {B : Type (max u v)} [TopologicalSpace B] (X : Type v)
    [TopologicalSpace X] [ContractibleSpace X] : Good B X := by
  obtain ⟨e⟩ := ContractibleSpace.hequiv X PUnit.{v+1}
  exact equiv.{u,v,v} e (discrete _)

private theorem restrict {K : Type} [Field K] {E : Type u} [TopologicalSpace E] {p : E → B}
    {X : Type v} [TopologicalSpace X] (f : C(X, B)) (U : Set X) {z : ℤ}
    (h : ∀ g : C(U, B), HasEulerOver K (Pull p g) z) :
    HasEulerOver K ((fun z : Pull p f ↦ z.val.1) ⁻¹' U : Set (Pull p f)) z := by
  let g := f.comp (⟨Subtype.val, continuous_subtypeVal⟩ : C(U, X))
  let e : ↥((fun z : Pull p f ↦ z.val.1) ⁻¹' U) ≃ₜ Pull p g :=
    { toFun := fun z ↦ ⟨(⟨z.val.val.1, z.property⟩, z.val.val.2), z.val.property⟩
      invFun := fun z ↦ ⟨⟨(z.val.1.val, z.val.2), z.property⟩, z.val.1.property⟩
      left_inv := fun _ ↦ rfl
      right_inv := fun _ ↦ rfl
      continuous_toFun := by fun_prop
      continuous_invFun := by fun_prop }
  exact HasEulerOver.of_homeomorph e (h g)

private theorem union {X : Type v} [TopologicalSpace X] {U V : Set X}
    (hu : IsOpen U) (hv : IsOpen V) (hc : U ∪ V = univ)
    (hu' : Good B U) (hv' : Good B V) (hi : Good B (U ∩ V : Set X)) : Good B X := by
  obtain ⟨a, ha⟩ := hu'
  obtain ⟨b, hb⟩ := hv'
  obtain ⟨c, hc'⟩ := hi
  refine ⟨a + b - c, ?_⟩
  intro K tK E tE p d hp hd f
  let π : Pull p f → X := fun z ↦ z.val.1
  have hπ : Continuous π := by unfold π; fun_prop
  have hcov : π ⁻¹' U ∪ π ⁻¹' V = univ := by rw [← preimage_union, hc, preimage_univ]
  rw [mul_sub, mul_add]
  exact HasEulerOver.union (hu.preimage hπ) (hv.preimage hπ) hcov
    (restrict (K := K) f U (ha hp hd)) (restrict (K := K) f V (hb hp hd))
    (restrict f (U ∩ V) (hc' hp hd))

private theorem sphere (k : ℕ) : Good B (EuclSphere k) := by
  induction k with
  | zero =>
    have := euclSphereZeroHomeomorphBool.symm.discreteTopology
    have : Finite (EuclSphere 0) := Finite.of_equiv Bool euclSphereZeroHomeomorphBool.symm.toEquiv
    exact discrete _
  | succ k ih =>
    have := euclSphereLower_contractible k
    have := euclSphereUpper_contractible k
    exact union (isOpen_euclSphereLower k) (isOpen_euclSphereUpper k)
      (euclSphereLower_union_upper k) (contractible.{u,0} _) (contractible.{u,0} _)
      (equiv.{u,0,0} (euclSphereInterHomotopyEquiv k) ih)

private theorem attach {Y : Type u} [TopologicalSpace Y] [T2Space Y]
    {A : Set Y} {d : ℕ} (ca : CellAttach Y A d) (hA : Good B A) : Good B Y := by
  have hv := ca.isClosed_A.isOpen_compl
  have := ca.openCell_contractible
  have hg := contractible.{u,u} (B := B) (Aᶜ : Set Y)
  cases d with
  | zero =>
    have hu : IsOpen A := by
      have hc : IsClosed (Aᶜ : Set Y) := by
        rw [ca.compl_eq_singleton_zero]
        exact isClosed_singleton
      simpa using hc.isOpen_compl
    have : IsEmpty ↥(A ∩ Aᶜ : Set Y) := ⟨fun z ↦ z.property.2 z.property.1⟩
    exact union hu hv (union_compl_self A) hA hg (discrete _)
  | succ k =>
    have hc : {ca.center}ᶜ ∪ Aᶜ = (univ : Set Y) := by
      refine eq_univ_of_forall fun y ↦ ?_
      by_cases hy : y = ca.center
      · subst y; exact Or.inr ca.center_mem_compl
      exact Or.inl hy
    refine union isClosed_singleton.isOpen_compl hv hc
      (equiv.{u,u,u} ca.puncturedHomotopyEquiv hA) hg ?_
    let e := ca.interHomeomorphPuncturedBall.toHomotopyEquiv.trans
      ((puncturedBallHomotopyEquivSphere k).trans (piSphereHomeomorphEuclSphere k).toHomotopyEquiv)
    exact equiv.{u,u,0} e (sphere k)

private theorem compactCW (X : Type u) [TopologicalSpace X]
    [h : CWComplexSpace X] [CompactSpace X] : Good B X := by
  classical
  have := h.t2
  let hCW := h.cw.some
  let : Topology.CWComplex (univ : Set X) := hCW
  have : Finite (Σ n, hCW.cell n) :=
    Topology.CWComplex.finite_iff_finite_cells.mp cw_compact_finiteCells
  let : Fintype (Σ n, hCW.cell n) := Fintype.ofFinite _
  let cells (S : Finset (Σ n, hCW.cell n)) := ⋃ c ∈ S, cwOpenCell c.1 c.2
  have aux : ∀ S, IsClosed (cells S) → Good B (cells S) := by
    intro S
    induction S using Finset.strongInductionOn with
    | _ S ih =>
      intro hc
      rcases S.eq_empty_or_nonempty with rfl | hs
      · have : IsEmpty ↥(cells ∅) := ⟨fun z ↦ by simpa [cells] using z.property⟩
        exact discrete _
      obtain ⟨c, hcs, _, hclosed, ⟨ca⟩⟩ := cw_peel_max_cell S hs hc
      have hsub : cells (S.erase c) ⊆ cells S :=
        iUnion₂_subset fun _ ht _ hx ↦ mem_biUnion (Finset.mem_of_mem_erase ht) hx
      apply attach ca
      exact equiv.{u,u,u} (subcomplexSubtypeHomeomorph hsub).toHomotopyEquiv
        (ih _ (Finset.erase_ssubset hcs) hclosed)
  have hall : cells Finset.univ = univ := by
    have he : (⋃ (n : ℕ) (i : hCW.cell n), cwOpenCell n i) = univ :=
      Topology.CWComplex.iUnion_openCell_eq_complex (C := (univ : Set X))
    refine eq_univ_of_forall fun x ↦ ?_
    have hx : x ∈ ⋃ (n : ℕ) (i : hCW.cell n), cwOpenCell n i := by rw [he]; trivial
    obtain ⟨n, i, hi⟩ := mem_iUnion₂.mp hx
    exact mem_biUnion (Finset.mem_univ (⟨n, i⟩ : Σ n, hCW.cell n)) hi
  let e := (Homeomorph.setCongr hall).trans (Homeomorph.Set.univ X)
  exact equiv.{u,u,u} e.symm.toHomotopyEquiv (aux _ (hall.symm ▸ isClosed_univ))

private theorem identity {K : Type} [Field K] {E : Type u} [TopologicalSpace E] {p : E → B}
    (hp : IsCoveringMap p) {z : ℤ} (h : HasEulerOver K (Pull p (ContinuousMap.id B)) z) :
    HasEulerOver K E z := by
  let e : E ≃ₜ Pull p (ContinuousMap.id B) :=
    { toFun := fun z ↦ ⟨(p z, z), rfl⟩
      invFun := fun z ↦ z.val.2
      left_inv := fun _ ↦ rfl
      right_inv := fun z ↦ Subtype.ext (Prod.ext z.property.symm rfl)
      continuous_toFun := (hp.continuous.prodMk continuous_id).subtype_mk _
      continuous_invFun := by fun_prop }
  exact HasEulerOver.of_homeomorph e h

end CoverEuler

open CoverEuler

universe u

/-- Euler characteristic is independent of the coefficient field and multiplies by
the number of sheets in every finite covering of a compact CW complex. -/
theorem covering_compact_cw_euler_all (X : Type u) [TopologicalSpace X] [hX : CWComplexSpace X]
    [CompactSpace X] : ∃ z : ℤ, ∀ (K : Type) [Field K], HasEulerOver K X z ∧
      ∀ {E : Type u} [TopologicalSpace E] {p : E → X} {d : ℕ}, IsCoveringMap p →
        (∀ x, Nonempty (↥(p ⁻¹' {x}) ≃ Fin d)) → HasEulerOver K E (d * z) := by
  have := hX.t2
  have hid : IsCoveringMap (id : X → X) :=
    isLocalHomeomorph_iff_isCoveringMap.mp (Homeomorph.refl X).isLocalHomeomorph
  have h1 (x : X) : Nonempty (↥((id : X → X) ⁻¹' {x}) ≃ Fin 1) := by
    have : Unique ↥((id : X → X) ⁻¹' {x}) :=
      ⟨⟨⟨x, rfl⟩⟩, fun z ↦ Subtype.ext z.property⟩
    exact ⟨Equiv.ofUnique _ _⟩
  obtain ⟨z, hz⟩ := compactCW (B := X) X
  refine ⟨z, fun K _ ↦ ⟨?_, fun hp hd ↦ identity hp (hz hp hd (ContinuousMap.id X))⟩⟩
  simpa using identity hid (hz (K := K) hid h1 (ContinuousMap.id X))

/-- A compact CW complex has finite total homology over every field, with Euler
characteristic independent of the coefficient field. -/
theorem cw_compact_hasEuler_all (X : Type u) [TopologicalSpace X] [CWComplexSpace X]
    [CompactSpace X] : ∃ z : ℤ, ∀ (K : Type) [Field K], HasEulerOver K X z := by
  obtain ⟨z, hz⟩ := covering_compact_cw_euler_all X
  exact ⟨z, fun K _ ↦ (hz K).1⟩

/-- A finite covering of a compact CW complex multiplies rational Euler characteristic
by the number of sheets. The covering space need not come equipped with a CW structure. -/
theorem covering_compact_cw_euler {E X : Type u} [TopologicalSpace E] [TopologicalSpace X]
    [CWComplexSpace X] [CompactSpace X] {p : E → X} (hp : IsCoveringMap p) {d : ℕ}
    (hd : ∀ x, Nonempty (↥(p ⁻¹' {x}) ≃ Fin d)) :
    ∃ z : ℤ, HasEuler X z ∧ HasEuler E (d * z) := by
  obtain ⟨z, hz⟩ := covering_compact_cw_euler_all X
  exact ⟨z, (hz ℚ).1, (hz ℚ).2 hp hd⟩

/-- If a rationally acyclic compact CW complex and a finite covering space
are both rationally acyclic, the covering has one sheet. -/
theorem covering_acyclic_card_one {E X : Type u} [TopologicalSpace E] [TopologicalSpace X]
    [CWComplexSpace X] [CompactSpace X] [RationallyAcyclicSpace X] [RationallyAcyclicSpace E]
    {p : E → X} (hp : IsCoveringMap p) {d : ℕ}
    (hd : ∀ x, Nonempty (↥(p ⁻¹' {x}) ≃ Fin d)) : d = 1 := by
  obtain ⟨z, h, k⟩ := covering_compact_cw_euler hp hd
  have := k.unique HasEulerOver.of_acyclic
  rw [h.unique HasEulerOver.of_acyclic, mul_one] at this
  exact_mod_cast this

end TopologyByExample.CWComplexes
