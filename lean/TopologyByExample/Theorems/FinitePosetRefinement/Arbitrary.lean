/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.FinitePosetRefinement.Components
import TopologyByExample.Theorems.FinitePosetRefinement.SelectInfinite
import TopologyByExample.Theorems.FinitePosetRefinement.CantorProduct

/-!
# The direct-factor test with disconnected factors

Select distinct indices for all the factors of a connected universal product. Their
product absorbs a second copy of itself. Distribute that extra copy over the original
finite factors and absorb each of their connected summands separately. This produces
an explicit trivialization over the product of the component sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.FinitePoset.Refinement

open Set

variable {I : Type} [Countable I] {Y : I → PrimeOrder}
  (X : ℕ → Type) [∀ n, TopologicalSpace (X n)] [∀ n, Finite (X n)]
  [∀ n, Nonempty (X n)] [∀ n, T0Space (X n)]

private theorem extract (h : AllFactors (∀ i, X i)) (Y : I → PrimeOrder) :
    Factor (∀ i, X i) (∀ j, (Y j).carrier) := by
  classical
  obtain ⟨f, hf⟩ := selectInfinite (fun j ↦ {i | Factor (X i) (Y j).carrier})
    (fun j ↦ infinitely_many_factors X h (Y j))
  change ∀ j, Factor (X (f j)) (Y j).carrier at hf
  unfold Factor at hf
  choose R t he using hf
  let g := (Homeomorph.piCongrRight fun j ↦ (he j).some).trans (distribute _ R)
  let l := Homeomorph.piEquivPiSubtypeProd (· ∈ range f) X
  let k := Homeomorph.piCongrLeft (Y := fun i : range f ↦ X i.val) (Equiv.ofInjective f f.injective)
  let r := l.trans ((k.symm.trans g).prodCongr (Homeomorph.refl _))
  exact ⟨((∀ j, R j) × ∀ i : {i // i ∉ range f}, X i.val), inferInstance,
    ⟨r.trans (Homeomorph.prodAssoc _ _ _)⟩⟩

private theorem power (hy : Abundant Y) :
    Nonempty ((∀ j, (Y j).carrier) ≃ₜ (ℕ → ∀ j, (Y j).carrier)) := by
  let Z := fun p : ℕ × I ↦ Y p.2
  have hz : Abundant Z := by
    intro D
    have := hy D
    let g : {i // Nonempty ((Y i).carrier ≃o D.carrier)} →
        {k // Nonempty ((Z k).carrier ≃o D.carrier)} := fun i ↦ ⟨(0, i.val), i.property⟩
    apply Infinite.of_injective g
    intro a b h
    have t := congrArg (fun p : {k // Nonempty ((Z k).carrier ≃o D.carrier)} ↦ p.val.2) h
    exact Subtype.ext t
  obtain ⟨e⟩ := abundant_homeomorph hy hz
  let k : (∀ p, (Z p).carrier) ≃ₜ (ℕ → ∀ i, (Y i).carrier) :=
    { toFun := fun f n i ↦ f (n, i)
      invFun := fun f p ↦ f p.1 p.2
      left_inv := fun _ ↦ rfl
      right_inv := fun _ ↦ rfl
      continuous_toFun := continuous_pi fun n ↦ continuous_pi fun i ↦ continuous_apply (n, i)
      continuous_invFun := continuous_pi fun p ↦
        (continuous_apply p.2).comp (continuous_apply p.1) }
  exact ⟨e.trans k⟩

private theorem one_space (hy : Abundant Y) (A : Type) [TopologicalSpace A] [Finite A]
    [T0Space A] :
    Nonempty ((A × (∀ j, (Y j).carrier)) ≃ₜ ConnectedComponents A × (∀ j, (Y j).carrier)) := by
  have : Finite (ConnectedComponents A) := Finite.of_surjective _ ConnectedComponents.surjective_coe
  let C := ∀ j, (Y j).carrier
  obtain ⟨f, ⟨e⟩⟩ := sum_components A
  have t (i) : Nonempty ((connectedComponent (f i) × C) ≃ₜ Unit × C) := by
    have : ConnectedSpace (connectedComponent (f i)) :=
      isConnected_iff_connectedSpace.mp isConnected_connectedComponent
    obtain ⟨k⟩ := connected_absorption (fun j ↦ (Y j).carrier)
      (fun _ : Unit ↦ connectedComponent (f i)) (by
        intro D n
        obtain ⟨l⟩ := absorb hy (fun _ : Fin n ↦ D)
        exact ⟨C, inferInstance, ⟨l⟩⟩)
    let g := (Homeomorph.piUnique (fun _ : Unit ↦ connectedComponent (f i))).prodCongr
      (Homeomorph.refl C)
    exact ⟨(k.trans g).symm.trans (Homeomorph.uniqueProd Unit C).symm⟩
  let r := (e.prodCongr (Homeomorph.refl C)).trans Homeomorph.sigmaProdDistrib
  let s := (r.trans (mapSum fun i ↦ (t i).some)).trans Homeomorph.sigmaProdDistrib.symm
  let l := Homeomorph.ofDiscrete (Equiv.sigmaEquivProd (ConnectedComponents A) Unit)
  exact ⟨s.trans ((l.trans (Homeomorph.prodUnique _ _)).prodCongr (Homeomorph.refl _))⟩

private theorem trivialize (hy : Abundant Y) (h : AllFactors (∀ i, X i)) :
    Nonempty ((∀ i, X i) ≃ₜ (∀ i, ConnectedComponents (X i)) × (∀ j, (Y j).carrier)) := by
  let C := ∀ j, (Y j).carrier
  obtain ⟨R, _, ⟨e⟩⟩ := extract X h Y
  obtain ⟨g⟩ := absorb hy Y
  obtain ⟨k⟩ := power hy
  let l : (∀ i, X i) ≃ₜ (∀ i, X i) × C :=
    ((((e.trans (g.prodCongr (Homeomorph.refl R))).trans (Homeomorph.prodAssoc C C R)).trans
      ((Homeomorph.refl C).prodCongr e.symm)).trans (Homeomorph.prodComm _ _))
  let u := (l.trans ((Homeomorph.refl _).prodCongr k)).trans
    (distribute X (fun _ ↦ C)).symm
  let v := Homeomorph.piCongrRight fun i ↦ (one_space hy (X i)).some
  exact ⟨((u.trans v).trans (distribute _ _)).trans ((Homeomorph.refl _).prodCongr k.symm)⟩

private theorem infinite_discrete {A B C : Type} [TopologicalSpace A] [TopologicalSpace B]
    [TopologicalSpace C] [ConnectedSpace C] [Nonempty A] (h : AllFactors A) (e : A ≃ₜ B × C) :
    Infinite B := by
  by_contra! hf
  let n := Nat.card B + 1
  obtain ⟨R, _, ⟨g⟩⟩ := h (Fin n)
  let f := e.symm.trans g
  obtain ⟨c⟩ : Nonempty C := inferInstance
  obtain ⟨a⟩ : Nonempty A := inferInstance
  have surj : Function.Surjective (fun b ↦ (f (b, c)).1) := by
    intro i
    obtain ⟨⟨b, d⟩, t⟩ := f.surjective (i, (g a).2)
    have cont : Continuous fun x ↦ (f (b, x)).1 :=
      (f.continuous.comp (continuous_const.prodMk continuous_id)).fst
    have eq := IsPreconnected.constant isPreconnected_univ cont.continuousOn
      (mem_univ c) (mem_univ d)
    exact ⟨b, eq.trans (by rw [t])⟩
  have t := Nat.card_le_card_of_surjective _ surj
  rw [Nat.card_fin] at t
  exact Nat.not_succ_le_self _ t

private theorem many_discrete (K : ℕ → Type) [∀ i, Finite (K i)] (h : Infinite (∀ i, K i)) :
    Infinite {i // Nontrivial (K i)} := by
  by_contra! hf
  let g := fun x : (∀ i, K i) ↦ fun i : {i // Nontrivial (K i)} ↦ x i.val
  have hg : Function.Injective g := by
    intro x y t
    funext i
    rcases subsingleton_or_nontrivial (K i) with k | k
    · exact Subsingleton.elim _ _
    · exact congrFun t ⟨i, k⟩
  have := Finite.of_injective _ hg
  exact not_finite (∀ i, K i)

/-- A countable product of nonempty finite T₀ spaces with all finite factors is the
product of Cantor space and any countable abundant connected product. -/
theorem cantor_times_abundant (h : AllFactors (∀ i, X i)) (hy : Abundant Y) :
    Nonempty ((∀ i, X i) ≃ₜ (ℕ → Bool) × (∀ j, (Y j).carrier)) := by
  let K := fun i ↦ ConnectedComponents (X i)
  have : ∀ i, Finite (K i) := fun _ ↦ Finite.of_surjective _ ConnectedComponents.surjective_coe
  have : ∀ i, Nonempty (K i) := fun i ↦ ⟨ConnectedComponents.mk (Classical.arbitrary (X i))⟩
  obtain ⟨e⟩ := trivialize X hy h
  obtain ⟨k⟩ := cantorProduct K (many_discrete K (infinite_discrete h e))
  exact ⟨e.trans (k.prodCongr (Homeomorph.refl _))⟩

/-- For the two universal cubes, the unrestricted one is homeomorphic to the
product of Cantor space and the connected one. -/
theorem cantor_times_connected (h : AllFactors (∀ i, X i))
    (U : I → Type) [∀ i, TopologicalSpace (U i)] [∀ i, Finite (U i)]
    [∀ i, ConnectedSpace (U i)] [∀ i, T0Space (U i)] (hu : UniversalFactors (∀ i, U i)) :
    Nonempty ((∀ i, X i) ≃ₜ (ℕ → Bool) × (∀ i, U i)) := by
  obtain ⟨J, V, hj, hv, ⟨e⟩⟩ := abundant_representation U hu.powers
  obtain ⟨g⟩ := cantor_times_abundant X h hv
  exact ⟨g.trans ((Homeomorph.refl _).prodCongr e.symm)⟩

/-- Direct-factor classification relative to any product of nonempty finite T₀ spaces
having all nonempty finite T₀ spaces as direct factors. -/
theorem arbitrary_classification (Z : ℕ → Type) [∀ n, TopologicalSpace (Z n)]
    [∀ n, Nonempty (Z n)] [∀ n, Finite (Z n)] [∀ n, T0Space (Z n)]
    (hz : AllFactors (∀ i, Z i)) :
    AllFactors (∀ i, X i) ↔ Nonempty ((∀ i, X i) ≃ₜ ∀ i, Z i) := by
  constructor
  · intro h
    obtain ⟨z⟩ : Nonempty (∀ i, Z i) := inferInstance
    have : ∀ i, ConnectedSpace (connectedComponent (z i)) :=
      fun _ ↦ isConnected_iff_connectedSpace.mp isConnected_connectedComponent
    have hu := component_splitting Z hz z
    obtain ⟨e⟩ := cantor_times_connected X h _ hu
    obtain ⟨f⟩ := cantor_times_connected Z hz _ hu
    exact ⟨e.trans f.symm⟩
  · rintro ⟨e⟩ F _ _ _ _
    obtain ⟨R, _, ⟨g⟩⟩ := hz F
    exact ⟨R, inferInstance, ⟨e.trans g⟩⟩

omit [∀ n, Finite (X n)] [∀ n, Nonempty (X n)] [∀ n, T0Space (X n)] in
/-- A product containing a representative of every nonempty finite T₀ space has
every such space as a direct factor. -/
theorem allFactors_of_representatives
    (h : ∀ (F : Type) [TopologicalSpace F] [Finite F] [Nonempty F] [T0Space F],
      ∃ j, Nonempty (X j ≃ₜ F)) : AllFactors (∀ j, X j) := by
  classical
  intro F _ _ _ _
  obtain ⟨j, ⟨e⟩⟩ := h F
  exact ⟨(∀ k : {k // k ≠ j}, X k), inferInstance,
    ⟨(Homeomorph.piSplitAt j X).trans (e.prodCongr (Homeomorph.refl _))⟩⟩

end TopologyByExample.FinitePoset.Refinement
