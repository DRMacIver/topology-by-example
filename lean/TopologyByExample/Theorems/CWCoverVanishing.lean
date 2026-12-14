/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homotopy.Lifting
public import TopologyByExample.Theorems.CWCompactTheorems

/-!
# Bounded homology of covering spaces of compact CW complexes

For a fixed covering map, consider domains over which all its pullbacks have bounded
homology. This property passes along homotopy equivalences by homotopy lifting, and
through binary open covers by Mayer–Vietoris. This permits cell induction without
imposing any bound on the number of sheets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology CategoryTheory
open scoped unitInterval

namespace TopologyByExample.CWComplexes
namespace CoverVanishing

universe u v w

private def Bounded (Z : Type*) [TopologicalSpace Z] : Prop :=
  ∃ N : ℕ, ∀ n > N, Subsingleton (SingularHomology ℤ Z n)

private theorem dominated {Z W : Type u} [TopologicalSpace Z] [TopologicalSpace W]
    (a : C(Z, W)) (b : C(W, Z)) (h : (ContinuousMap.id Z).Homotopic (b.comp a))
    (hw : Bounded W) : Bounded Z := by
  obtain ⟨N, hN⟩ := hw
  refine ⟨N, fun n hn ↦ ⟨fun x y ↦ ?_⟩⟩
  have := hN n hn
  have he := singularHomologyMap_congr_homotopic ℤ h n
  rw [singularHomologyMap_id, singularHomologyMap_comp] at he
  change (𝟙 (SingularHomology ℤ Z n)) x = (𝟙 (SingularHomology ℤ Z n)) y
  rw [he]
  exact congrArg (singularHomologyMap ℤ b n)
    (Subsingleton.elim (singularHomologyMap ℤ a n x) (singularHomologyMap ℤ a n y))

private abbrev Pull {E B X : Type*} [TopologicalSpace X] [TopologicalSpace B]
    (p : E → B) (f : C(X, B)) := {z : X × E // f z.1 = p z.2}

private def Good {E B : Type*} [TopologicalSpace B] [TopologicalSpace E]
    (p : E → B) (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ f : C(X, B), Bounded (Pull p f)

variable {B : Type*} [TopologicalSpace B]

private theorem transfer {E : Type (max u v w)} [TopologicalSpace E] {p : E → B}
    (hp : IsCoveringMap p) {X : Type v} {Y : Type w} [TopologicalSpace X] [TopologicalSpace Y]
    (e : ContinuousMap.HomotopyEquiv X Y) (hy : Good p Y) : Good p X := by
  intro f
  obtain ⟨H⟩ := e.left_inv
  let F : C(I × Pull p f, B) := ⟨fun z ↦ f (H.symm (z.1, z.2.val.1)), by fun_prop⟩
  let g : C(Pull p f, E) := ⟨fun z ↦ z.val.2, by fun_prop⟩
  have h0 (z : Pull p f) : F (0, z) = p (g z) :=
    (congrArg f (H.symm.map_zero_left z.val.1)).trans z.property
  let L := hp.liftHomotopy F g h0
  have hL (t : I) (z : Pull p f) : f (H.symm (t, z.val.1)) = p (L (t, z)) :=
    (congrFun (hp.liftHomotopy_lifts F g h0) (t, z)).symm
  let a : C(Pull p f, Pull p (f.comp e.invFun)) :=
    ⟨fun z ↦ ⟨(e z.val.1, L (1, z)), (congrArg f (H.symm.map_one_left z.val.1)).symm.trans
      (hL 1 z)⟩, by fun_prop⟩
  let b : C(Pull p (f.comp e.invFun), Pull p f) :=
    ⟨fun z ↦ ⟨(e.invFun z.val.1, z.val.2), z.property⟩, by fun_prop⟩
  refine dominated a b ⟨?_⟩ (hy _)
  exact {
    toFun := fun z ↦ ⟨(H.symm (z.1, z.2.val.1), L z), hL z.1 z.2⟩
    continuous_toFun := by fun_prop
    map_zero_left := fun z ↦ Subtype.ext (Prod.ext (H.symm.map_zero_left z.val.1)
      (hp.liftHomotopy_zero F g h0 z))
    map_one_left := fun z ↦ Subtype.ext (Prod.ext (H.symm.map_one_left z.val.1) rfl) }

variable {E : Type u} [TopologicalSpace E] {p : E → B}

private theorem discrete (hp : IsCoveringMap p) (X : Type v) [TopologicalSpace X]
    [DiscreteTopology X] : Good p X := by
  intro f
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
  exact ⟨0, fun _ hn ↦ totallyDisconnected_singularHomology_subsingleton ℤ hn⟩

private theorem contractible {E : Type (max u v)} [TopologicalSpace E] {p : E → B}
    (hp : IsCoveringMap p) (X : Type v) [TopologicalSpace X]
    [ContractibleSpace X] : Good p X := by
  obtain ⟨e⟩ := ContractibleSpace.hequiv X PUnit.{v+1}
  exact transfer.{u,v,v} hp e (discrete hp _)

private theorem restrict {X : Type v} [TopologicalSpace X] (f : C(X, B)) (U : Set X)
    (h : Good p U) :
    Bounded ((fun z : Pull p f ↦ z.val.1) ⁻¹' U : Set (Pull p f)) := by
  let g := f.comp (⟨Subtype.val, continuous_subtypeVal⟩ : C(U, X))
  let e : ↥((fun z : Pull p f ↦ z.val.1) ⁻¹' U) ≃ₜ Pull p g :=
    { toFun := fun z ↦ ⟨(⟨z.val.val.1, z.property⟩, z.val.val.2), z.val.property⟩
      invFun := fun z ↦ ⟨⟨(z.val.1.val, z.val.2), z.property⟩, z.val.1.property⟩
      left_inv := fun _ ↦ rfl
      right_inv := fun _ ↦ rfl
      continuous_toFun := by fun_prop
      continuous_invFun := by fun_prop }
  obtain ⟨N, hN⟩ := h g
  refine ⟨N, fun n hn ↦ ?_⟩
  have := hN n hn
  exact (Homeomorph.singularHomologyEquiv ℤ e n).toEquiv.subsingleton

private theorem union {X : Type v} [TopologicalSpace X] {U V : Set X}
    (hu : IsOpen U) (hv : IsOpen V) (hc : U ∪ V = univ)
    (hu' : Good p U) (hv' : Good p V) (hi : Good p (U ∩ V : Set X)) : Good p X := by
  intro f
  let π : Pull p f → X := fun z ↦ z.val.1
  have hπ : Continuous π := by unfold π; fun_prop
  have hcov : π ⁻¹' U ∪ π ⁻¹' V = univ := by rw [← preimage_union, hc, preimage_univ]
  obtain ⟨a, ha⟩ := restrict f U hu'
  obtain ⟨b, hb⟩ := restrict f V hv'
  obtain ⟨c, hd⟩ := restrict f (U ∩ V) hi
  refine ⟨a + b + c + 1, fun n hn ↦ ?_⟩
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  have : Subsingleton (SingularHomology ℤ (π ⁻¹' U : Set (Pull p f)) (m+1)) := ha _ (by omega)
  have : Subsingleton (SingularHomology ℤ (π ⁻¹' V : Set (Pull p f)) (m+1)) := hb _ (by omega)
  have : Subsingleton (SingularHomology ℤ (π ⁻¹' U ∩ π ⁻¹' V : Set (Pull p f)) m) := hd m (by omega)
  refine ⟨fun x y ↦ ?_⟩
  obtain ⟨z, hz⟩ := (mayerVietoris_exact_right ℤ (hu.preimage hπ) (hv.preimage hπ)
    hcov m (x - y)).mp (Subsingleton.elim _ _)
  rw [Subsingleton.elim z 0, map_zero] at hz
  exact sub_eq_zero.mp hz.symm

private theorem sphere (hp : IsCoveringMap p) (k : ℕ) : Good p (EuclSphere k) := by
  induction k with
  | zero =>
    have := euclSphereZeroHomeomorphBool.symm.discreteTopology
    exact discrete hp _
  | succ k ih =>
    have := euclSphereLower_contractible k
    have := euclSphereUpper_contractible k
    exact union (isOpen_euclSphereLower k) (isOpen_euclSphereUpper k)
      (euclSphereLower_union_upper k) (contractible.{u,0} hp _) (contractible.{u,0} hp _)
      (transfer.{u,0,0} hp (euclSphereInterHomotopyEquiv k) ih)

private theorem attach (hp : IsCoveringMap p) {Y : Type u} [TopologicalSpace Y] [T2Space Y]
    {A : Set Y} {d : ℕ} (ca : CellAttach Y A d) (hA : Good p A) : Good p Y := by
  have hv := ca.isClosed_A.isOpen_compl
  have := ca.openCell_contractible
  have hg := contractible.{u,u} hp (Aᶜ : Set Y)
  cases d with
  | zero =>
    have hu : IsOpen A := by
      have hc : IsClosed (Aᶜ : Set Y) := by
        rw [ca.compl_eq_singleton_zero]
        exact isClosed_singleton
      simpa using hc.isOpen_compl
    have : IsEmpty ↥(A ∩ Aᶜ : Set Y) := ⟨fun z ↦ z.property.2 z.property.1⟩
    exact union hu hv (union_compl_self A) hA hg (discrete hp _)
  | succ k =>
    have hc : {ca.center}ᶜ ∪ Aᶜ = (univ : Set Y) := by
      refine eq_univ_of_forall fun y ↦ ?_
      by_cases hy : y = ca.center
      · subst y; exact Or.inr ca.center_mem_compl
      exact Or.inl hy
    refine union isClosed_singleton.isOpen_compl hv hc
      (transfer.{u,u,u} hp ca.puncturedHomotopyEquiv hA) hg ?_
    let e := ca.interHomeomorphPuncturedBall.toHomotopyEquiv.trans
      ((puncturedBallHomotopyEquivSphere k).trans (piSphereHomeomorphEuclSphere k).toHomotopyEquiv)
    exact transfer.{u,u,0} hp e (sphere hp k)

private theorem compactCW (hp : IsCoveringMap p) (X : Type u) [TopologicalSpace X]
    [h : CWComplexSpace X] [CompactSpace X] : Good p X := by
  classical
  have := h.t2
  let hCW := h.cw.some
  let : Topology.CWComplex (univ : Set X) := hCW
  have : Finite (Σ n, hCW.cell n) :=
    Topology.CWComplex.finite_iff_finite_cells.mp cw_compact_finiteCells
  let : Fintype (Σ n, hCW.cell n) := Fintype.ofFinite _
  let cells (S : Finset (Σ n, hCW.cell n)) := ⋃ c ∈ S, cwOpenCell c.1 c.2
  have aux : ∀ S, IsClosed (cells S) → Good p (cells S) := by
    intro S
    induction S using Finset.strongInductionOn with
    | _ S ih =>
      intro hc
      rcases S.eq_empty_or_nonempty with rfl | hs
      · have : IsEmpty ↥(cells ∅) := ⟨fun z ↦ by simpa [cells] using z.property⟩
        exact discrete hp _
      obtain ⟨c, hcs, _, hclosed, ⟨ca⟩⟩ := cw_peel_max_cell S hs hc
      have hsub : cells (S.erase c) ⊆ cells S :=
        iUnion₂_subset fun _ ht _ hx ↦ mem_biUnion (Finset.mem_of_mem_erase ht) hx
      apply attach hp ca
      exact transfer.{u,u,u} hp (subcomplexSubtypeHomeomorph hsub).toHomotopyEquiv
        (ih _ (Finset.erase_ssubset hcs) hclosed)
  have hall : cells Finset.univ = univ := by
    have he : (⋃ (n : ℕ) (i : hCW.cell n), cwOpenCell n i) = univ :=
      Topology.CWComplex.iUnion_openCell_eq_complex (C := (univ : Set X))
    refine eq_univ_of_forall fun x ↦ ?_
    have hx : x ∈ ⋃ (n : ℕ) (i : hCW.cell n), cwOpenCell n i := by rw [he]; trivial
    obtain ⟨n, i, hi⟩ := mem_iUnion₂.mp hx
    exact mem_biUnion (Finset.mem_univ (⟨n, i⟩ : Σ n, hCW.cell n)) hi
  let e := (Homeomorph.setCongr hall).trans (Homeomorph.Set.univ X)
  exact transfer.{u,u,u} hp e.symm.toHomotopyEquiv (aux _ (hall.symm ▸ isClosed_univ))

end CoverVanishing

open CoverVanishing
universe u

/-- The integral singular homology of any covering space of a compact CW complex
vanishes in sufficiently high degrees, with no finiteness assumption on the fibres. -/
theorem covering_compact_cw_vanishing {E X : Type u} [TopologicalSpace E] [TopologicalSpace X]
    [CWComplexSpace X] [CompactSpace X] {p : E → X} (hp : IsCoveringMap p) :
    ∃ N : ℕ, ∀ n > N, Subsingleton (SingularHomology ℤ E n) := by
  let e : E ≃ₜ Pull p (ContinuousMap.id X) :=
    { toFun := fun z ↦ ⟨(p z, z), rfl⟩
      invFun := fun z ↦ z.val.2
      left_inv := fun _ ↦ rfl
      right_inv := fun z ↦ Subtype.ext (Prod.ext z.property.symm rfl)
      continuous_toFun := (hp.continuous.prodMk continuous_id).subtype_mk _
      continuous_invFun := by fun_prop }
  obtain ⟨N, hN⟩ := compactCW hp X (ContinuousMap.id X)
  refine ⟨N, fun n hn ↦ ?_⟩
  have := hN n hn
  exact (Homeomorph.singularHomologyEquiv ℤ e n).toEquiv.subsingleton

end TopologyByExample.CWComplexes
