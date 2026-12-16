/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.AlgebraicTopology.FundamentalGroupoid.Product
public import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Data.Nat.Pairing
public import Mathlib.NumberTheory.PrimeCounting
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Topology.Connected.LocallyPathConnected
public import Mathlib.Topology.Separation.Regular
public import TopologyByExample.Operators.ConsolidatedPart02
public import TopologyByExample.Operators.ConsolidatedPart03
public import TopologyByExample.Slices.FiniteT0.BundlePart02
public import TopologyByExample.Spaces.General.Bundle17
public import TopologyByExample.Theorems.AlgebraicTopology.Bundle03
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DomainTheory.Bundle03
public import TopologyByExample.Theorems.DomainTheory.Bundle04
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.General.Bundle02
public import TopologyByExample.Theorems.General.Bundle10
public import TopologyByExample.Theorems.General.Bundle14
public import TopologyByExample.Theorems.General.Bundle18
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.Separation.Bundle01

/-!
# `TopologyByExample.Spaces.SetTheoretic.Bundle11`

Consolidated from 7 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.BabelCube
section _Consolidated_001

/-!
# The Babel cube

A *code* is a natural number `n` together with a T₀ topology on `Fin (n + 1)`; it describes a
nonempty finite T₀ space. Two codes are equivalent when their spaces are homeomorphic, and
`BabelCube.Index` is the set of equivalence classes, the homeomorphism classes of nonempty finite
T₀ spaces. Each class has a chosen representative, `BabelCube.Factor i`.

* `TopologyByExample.BabelCube` is the product of one copy of each nonempty finite T₀ space;
* `TopologyByExample.ConnectedBabelCube` is the product of one copy of each nonempty connected
  finite T₀ space.

There are only finitely many topologies on each `Fin (n + 1)`, so both products have countably
many factors.

## The values

* compact (by instance), second countable (`secondCountableTopology`,
  `connected_secondCountableTopology`) and T₀ (`t0Space`, a product of T₀ spaces);
* every nonempty finite T₀ space is a retract of the Babel cube, and every nonempty connected
  finite T₀ space a retract of the connected Babel cube (`exists_retract`,
  `connected_exists_retract`);
* hence neither is T₁ (the Sierpiński space, the chain `Chain 1`) or normal (the pseudocircle),
  the connected cube is not simply connected (the pseudocircle), and the Babel cube is not
  preconnected (the discrete two-point space);
* the Babel cube is not locally connected: infinitely many factors are disconnected;
* the connected cube is path connected and locally path connected (products of finite connected
  spaces), and it is not semilocally simply connected: for each `n` the product of the
  pseudocircle with the chain `Chain n` of `n + 1` points is a factor, so every neighbourhood of
  a point leaves free a factor that carries a loop which is not nullhomotopic.

## Results

* `BabelCube.Chain n`: the chain with `n + 1` points and the upper set topology, a connected,
  contractible finite T₀ space used to pad factors;
* `ConnectedBabelCube.eq_of_t1Space`: every continuous map from the connected Babel cube to a
  T₁ space is constant.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample

namespace BabelCube

/-! ### Codes for finite spaces -/

/-- A code for a nonempty finite T₀ space: a natural number `n` and a T₀ topology on
`Fin (n + 1)`. -/
def Code : Type := Σ n : ℕ, {t : TopologicalSpace (Fin (n + 1)) // @T0Space _ t}

/-- The space described by a code. -/
def Code.Space (c : Code) : Type := Fin (c.1 + 1)

instance (c : Code) : TopologicalSpace c.Space := c.2.val
instance (c : Code) : T0Space c.Space := c.2.property
instance (c : Code) : Fintype c.Space := inferInstanceAs (Fintype (Fin _))
instance (c : Code) : DecidableEq c.Space := inferInstanceAs (DecidableEq (Fin _))
instance (c : Code) : Nonempty c.Space := inferInstanceAs (Nonempty (Fin _))

instance (n : ℕ) : Finite (TopologicalSpace (Fin (n + 1))) :=
  Finite.of_injective (fun t : TopologicalSpace (Fin (n + 1)) ↦ t.IsOpen)
    fun _ _ h ↦ TopologicalSpace.ext h

instance : Countable Code :=
  inferInstanceAs (Countable (Σ n : ℕ, {t : TopologicalSpace (Fin (n + 1)) // @T0Space _ t}))

/-- Codes are equivalent when their spaces are homeomorphic. -/
instance setoid : Setoid Code where
  r c d := Nonempty (c.Space ≃ₜ d.Space)
  iseqv := ⟨fun _ ↦ ⟨.refl _⟩, fun ⟨e⟩ ↦ ⟨e.symm⟩, fun ⟨e⟩ ⟨f⟩ ↦ ⟨e.trans f⟩⟩

/-- The homeomorphism classes of nonempty finite T₀ spaces. -/
def Index : Type := Quotient setoid

instance : Countable Index := inferInstanceAs (Countable (Quotient setoid))

/-- The chosen representative of a homeomorphism class. -/
def Factor (i : Index) : Type := (Quotient.out i : Code).Space

instance (i : Index) : TopologicalSpace (Factor i) :=
  inferInstanceAs (TopologicalSpace (Quotient.out i : Code).Space)
instance (i : Index) : Fintype (Factor i) := inferInstanceAs (Fintype (Quotient.out i : Code).Space)
instance (i : Index) : Finite (Factor i) := Finite.of_fintype _
instance (i : Index) : Nonempty (Factor i) :=
  inferInstanceAs (Nonempty (Quotient.out i : Code).Space)
instance (i : Index) : T0Space (Factor i) := inferInstanceAs (T0Space (Quotient.out i : Code).Space)

/-- Every nonempty finite T₀ space is homeomorphic to a factor. -/
theorem exists_homeomorph (Y : Type*) [TopologicalSpace Y] [T0Space Y] [Finite Y] [Nonempty Y] :
    ∃ i : Index, Nonempty (Y ≃ₜ Factor i) := by
  have hpos : 0 < Nat.card Y := Nat.card_pos
  let e : Y ≃ Fin (Nat.card Y - 1 + 1) :=
    (Finite.equivFin Y).trans (finCongr (Nat.succ_pred_eq_of_pos hpos).symm)
  let t : TopologicalSpace (Fin (Nat.card Y - 1 + 1)) := TopologicalSpace.induced e.symm ‹_›
  have ht : @T0Space _ t := by
    let _ := t
    exact IsEmbedding.t0Space (f := e.symm) ⟨⟨rfl⟩, e.symm.injective⟩
  let c : Code := ⟨Nat.card Y - 1, t, ht⟩
  let h : c.Space ≃ₜ Y :=
    @Equiv.toHomeomorphOfIsInducing c.Space Y t _ e.symm (@IsInducing.mk _ _ t _ _ rfl)
  let i : Index := Quotient.mk setoid c
  obtain ⟨f⟩ : Quotient.out i ≈ c := Quotient.mk_out c
  exact ⟨i, ⟨h.symm.trans f.symm⟩⟩

/-- A factor homeomorphic to `Y` has the cardinality of `Y`. -/
theorem card_factor {Y : Type*} [TopologicalSpace Y] {i : Index} (e : Y ≃ₜ Factor i) :
    Nat.card (Factor i) = Nat.card Y :=
  (Nat.card_congr e.toEquiv).symm

/-- Classes containing spaces of pairwise different cardinalities, one for each `n`, form an
infinite set of classes. -/
theorem infinite_of_card {Y : ℕ → Type*} [∀ n, TopologicalSpace (Y n)] [∀ n, T0Space (Y n)]
    [∀ n, Finite (Y n)] [∀ n, Nonempty (Y n)] (hY : Injective fun n ↦ Nat.card (Y n))
    {p : Index → Prop} (hp : ∀ n i, Nonempty (Y n ≃ₜ Factor i) → p i) : {i | p i}.Infinite := by
  choose idx hidx using fun n ↦ exists_homeomorph (Y n)
  refine Set.infinite_of_injective_forall_mem (f := idx) (fun m n h ↦ hY ?_)
    fun n ↦ hp n _ (hidx n)
  have := card_factor (hidx m).some
  have := card_factor (hidx n).some
  grind

end BabelCube

open BabelCube

/-- The **Babel cube**: the product of one copy of each nonempty finite T₀ space. -/
def BabelCube : Type := ∀ i : Index, Factor i

instance : TopologicalSpace BabelCube := Pi.topologicalSpace

/-- The classes of nonempty connected finite T₀ spaces. -/
abbrev BabelCube.ConnectedIndex : Type := {i : Index // ConnectedSpace (Factor i)}

instance : Countable ConnectedIndex :=
  inferInstanceAs (Countable {i : Index // ConnectedSpace (Factor i)})

instance (i : ConnectedIndex) : ConnectedSpace (Factor i.val) := i.property

/-- The **connected Babel cube**: the product of one copy of each nonempty connected finite T₀
space. -/
def ConnectedBabelCube : Type := ∀ i : ConnectedIndex, Factor i.val

instance : TopologicalSpace ConnectedBabelCube := Pi.topologicalSpace

namespace BabelCube

/-! ### Retracts of products -/

section Retract

variable {ι : Type*} {Z : ι → Type*} [∀ i, TopologicalSpace (Z i)]
  {Y : Type*} [TopologicalSpace Y]

/-- A space homeomorphic to a connected space is connected. -/
theorem connectedSpace_of_homeomorph {A B : Type*} [TopologicalSpace A] [TopologicalSpace B]
    [ConnectedSpace A] (e : A ≃ₜ B) : ConnectedSpace B :=
  @ConnectedSpace.mk _ _
    ⟨by simpa [e.surjective.range_eq] using isPreconnected_range e.continuous⟩
    ⟨e (Classical.arbitrary A)⟩

/-- If `Y` is homeomorphic to a factor of a product with a point `z`, then `Y` is a retract of the
product: the inclusion through `z` and the coordinate projection. -/
theorem retract_of_homeomorph (z : ∀ i, Z i) (j : ι) (e : Y ≃ₜ Z j) :
    ∃ s : C(Y, ∀ i, Z i), ∃ r : C(∀ i, Z i, Y), ∀ y, r (s y) = y := by
  classical
  refine ⟨⟨fun y ↦ update z j (e y), continuous_const.update j e.continuous⟩,
    ⟨fun x ↦ e.symm (x j), e.symm.continuous.comp (continuous_apply j)⟩, fun y ↦ ?_⟩
  change e.symm (update z j (e y) j) = y
  rw [update_self, Homeomorph.symm_apply_apply]

variable {X : Type*} [TopologicalSpace X]

/-- A space with a retract that is not T₀ is not T₀. -/
theorem not_t0Space_of_retract (s : C(Y, X)) (r : C(X, Y)) (h : ∀ y, r (s y) = y)
    (hY : ¬T0Space Y) : ¬T0Space X := fun hX ↦ hY <| by
  have := hX
  exact (IsEmbedding.of_leftInverse (f := r) (g := s) h r.continuous s.continuous).t0Space

/-- A space with a retract that is not T₁ is not T₁. -/
theorem not_t1Space_of_retract (s : C(Y, X)) (r : C(X, Y)) (h : ∀ y, r (s y) = y)
    (hY : ¬T1Space Y) : ¬T1Space X := fun hX ↦ hY <| by
  have := hX
  exact (IsEmbedding.of_leftInverse (f := r) (g := s) h r.continuous s.continuous).t1Space

/-- A space with a retract that is not normal is not normal. -/
theorem not_normalSpace_of_retract (s : C(Y, X)) (r : C(X, Y)) (h : ∀ y, r (s y) = y)
    (hY : ¬NormalSpace Y) : ¬NormalSpace X := fun hX ↦ hY ⟨fun A B hA hB hAB ↦ by
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ := hX.normal _ _ (hA.preimage r.continuous)
    (hB.preimage r.continuous) (hAB.preimage r)
  refine ⟨s ⁻¹' U, s ⁻¹' V, hU.preimage s.continuous, hV.preimage s.continuous,
    fun a ha ↦ hAU (show r (s a) ∈ A by rwa [h]), fun b hb ↦ hBV (show r (s b) ∈ B by rwa [h]),
    hUV.preimage s⟩⟩

/-- A space with a retract that is not preconnected is not preconnected. -/
theorem not_preconnectedSpace_of_retract (s : C(Y, X)) (r : C(X, Y)) (h : ∀ y, r (s y) = y)
    (hY : ¬PreconnectedSpace Y) : ¬PreconnectedSpace X := fun _ ↦ hY <| by
  have hr : Surjective r := fun y ↦ ⟨s y, h y⟩
  exact ⟨by simpa [hr.range_eq] using isPreconnected_range r.continuous⟩

/-- Homotopy of paths descends along a retraction. -/
theorem homotopic_of_retract (s : C(Y, X)) (r : C(X, Y)) (h : ∀ y, r (s y) = y) {a b : Y}
    (p q : Path a b) (hpq : (p.map s.continuous).Homotopic (q.map s.continuous)) :
    p.Homotopic q := by
  have key : ∀ (a' b' : Y) (ha : a' = a) (hb : b' = b) (p' q' : Path a' b'),
      (∀ t, p' t = p t) → (∀ t, q' t = q t) → p'.Homotopic q' → p.Homotopic q := by
    intro a' b' ha hb p' q' hp hq hh
    subst ha hb
    obtain rfl : p' = p := Path.ext (funext hp)
    obtain rfl : q' = q := Path.ext (funext hq)
    exact hh
  exact key _ _ (h a) (h b) _ _ (fun t ↦ h (p t)) (fun t ↦ h (q t)) (hpq.map r)

/-- A space with a path-connected retract that is not simply connected is not simply
connected. -/
theorem not_simplyConnectedSpace_of_retract [PathConnectedSpace Y] (s : C(Y, X)) (r : C(X, Y))
    (h : ∀ y, r (s y) = y) (hY : ¬SimplyConnectedSpace Y) : ¬SimplyConnectedSpace X :=
  fun _ ↦ hY <| simply_connected_iff_paths_homotopic'.2
    ⟨inferInstance, fun p q ↦
      homotopic_of_retract s r h p q (SimplyConnectedSpace.paths_homotopic _ _)⟩

end Retract

/-- A product is not semilocally simply connected at `x` if, outside every finite set of indices,
some factor carries a loop at the coordinate of `x` that is not nullhomotopic. -/
theorem not_semiSimple_pi {ι : Type*} {Z : ι → Type*} [∀ i, TopologicalSpace (Z i)]
    (x : ∀ i, Z i)
    (hx : ∀ I : Set ι, I.Finite → ∃ j ∉ I, ∃ p : Path (x j) (x j), ¬p.Homotopic (Path.refl _)) :
    ¬LocalHomotopy.SemiSimple (∀ i, Z i) := by
  classical
  intro hS
  unfold LocalHomotopy.SemiSimple at hS
  obtain ⟨S, hSx, hloops⟩ := hS x
  rw [nhds_pi, Filter.mem_pi] at hSx
  obtain ⟨I, hI, t, ht, hsub⟩ := hSx
  obtain ⟨j, hj, p, hp⟩ := hx I hI
  have hc : Continuous fun a : Z j ↦ update x j a := continuous_const.update j continuous_id
  let q : Path x x := (p.map hc).cast (update_eq_self j x).symm (update_eq_self j x).symm
  have hq : ∀ t', q t' ∈ S := fun t' ↦ hsub fun i hi ↦ by
    have hij : i ≠ j := fun h ↦ hj (h ▸ hi)
    change update x j (p t') i ∈ t i
    rw [update_of_ne hij]
    exact mem_of_mem_nhds (ht i)
  have hmap := (hloops q hq).map (ContinuousMap.eval j)
  have h1 : q.map (ContinuousMap.eval j).continuous = p :=
    Path.ext (funext fun t' ↦ update_self j (p t') x)
  have h2 : (Path.refl x).map (ContinuousMap.eval j).continuous = Path.refl (x j) := rfl
  rw [h1, h2] at hmap
  exact hp hmap

/-! ### Small spaces used as retracts -/

/-- The chain with `n + 1` points `0 < 1 < ⋯ < n`, whose open sets are the upper sets. -/
def Chain (n : ℕ) : Type := Fin (n + 1)

instance (n : ℕ) : LinearOrder (Chain n) := inferInstanceAs (LinearOrder (Fin (n + 1)))
instance (n : ℕ) : OrderBot (Chain n) := inferInstanceAs (OrderBot (Fin (n + 1)))
instance (n : ℕ) : TopologicalSpace (Chain n) := Topology.upperSet (Chain n)
instance (n : ℕ) : Topology.IsUpperSet (Chain n) := ⟨rfl⟩
instance (n : ℕ) : Fintype (Chain n) := inferInstanceAs (Fintype (Fin _))
instance (n : ℕ) : Finite (Chain n) := Finite.of_fintype _
instance (n : ℕ) : Nonempty (Chain n) := inferInstanceAs (Nonempty (Fin _))
instance (n : ℕ) : T0Space (Chain n) := Topology.IsUpperSet.t0Space

/-- Every point of a chain specialises to its least point. -/
theorem specializes_bot_chain {n : ℕ} (x : Chain n) : x ⤳ ⊥ :=
  Topology.IsUpperSet.specializes_iff_le.2 bot_le

instance (n : ℕ) : ContractibleSpace (Chain n) :=
  FinitePoset.contractibleSpace_of_forall_specializes ⊥ specializes_bot_chain

instance (n : ℕ) : ConnectedSpace (Chain n) := inferInstance

/-- The chain `Chain n` has `n + 1` points. -/
theorem card_chain (n : ℕ) : Nat.card (Chain n) = n + 1 :=
  Nat.card_eq_fintype_card.trans (Fintype.card_fin _)

/-- The two-point chain, the Sierpiński space, is not T₁. -/
theorem not_t1Space_chain : ¬T1Space (Chain 1) := fun h ↦ by
  have hne : (show Chain 1 from (1 : Fin 2)) ≠ ⊥ := by decide
  exact hne (specializes_bot_chain _).eq

instance : ConnectedSpace Pseudocircle :=
  @ConnectedSpace.mk _ _ Pseudocircle.preconnectedSpace inferInstance

instance : PathConnectedSpace Pseudocircle := .of_locallyPathConnectedSpace

/-- For each `n`, a connected finite T₀ space with `4 (n + 1)` points that is not simply
connected. -/
abbrev Loop (n : ℕ) : Type := Pseudocircle × Chain n

instance (n : ℕ) : PathConnectedSpace (Loop n) := .of_locallyPathConnectedSpace

/-- The loop `Loop n` is not simply connected: the pseudocircle is a retract. -/
theorem not_simplyConnectedSpace_loop (n : ℕ) : ¬SimplyConnectedSpace (Loop n) :=
  not_simplyConnectedSpace_of_retract (X := Loop n)
    ⟨fun y ↦ (y, (⊥ : Chain n)), by fun_prop⟩
    ⟨Prod.fst, continuous_fst⟩ (fun _ ↦ rfl) HomotopyMore.pseudo

/-- The loop `Loop n` has `4 (n + 1)` points. -/
theorem card_loop (n : ℕ) : Nat.card (Loop n) = 4 * (n + 1) := by
  rw [Nat.card_prod, card_chain, Nat.card_eq_fintype_card]
  rfl

/-- The discrete space with `n + 2` points. -/
abbrev Discrete (n : ℕ) : Type := Fin (n + 2)

/-- The discrete space with `n + 2` points is not preconnected. -/
theorem not_preconnectedSpace_discrete (n : ℕ) : ¬PreconnectedSpace (Discrete n) := fun h ↦ by
  have := (h.isPreconnected_univ).subsingleton
  exact absurd (this (mem_univ (0 : Fin (n + 2))) (mem_univ 1)) (by simp)

/-- A continuous map from a product of finite preconnected spaces to a T₁ space is constant. -/
theorem pi_eq_of_t1Space {ι : Type*} {Z : ι → Type*} [∀ i, TopologicalSpace (Z i)]
    [∀ i, Finite (Z i)] [∀ i, PreconnectedSpace (Z i)] {T : Type*} [TopologicalSpace T]
    [T1Space T] (f : (∀ i, Z i) → T) (hf : Continuous f) (x y : ∀ i, Z i) : f x = f y := by
  classical
  -- changing one coordinate does not change the value
  have one : ∀ (z : ∀ i, Z i) (j : ι) (a : Z j), f (update z j a) = f z := by
    intro z j a
    let g : Z j → T := fun b ↦ f (update z j b)
    have hg : Continuous g := hf.comp (continuous_const.update j continuous_id)
    have hconst := (hg.rangeFactorization).isConst_of_preconnectedSpace
    have := congrArg Subtype.val (hconst a (z j))
    simpa [g] using this
  -- hence finitely many coordinates do not change it
  have fin : ∀ (s : Finset ι) (z : ∀ i, Z i), f (s.piecewise y z) = f z := by
    intro s
    induction s using Finset.induction_on with
    | empty => intro z; simp
    | insert j s hj ih =>
      intro z
      rw [Finset.piecewise_insert, one, ih]
  -- the value at `x` is attained on a dense set, and the fibre is closed
  have hclosed : IsClosed (f ⁻¹' {f x}) := isClosed_singleton.preimage hf
  have hy : y ∈ closure (f ⁻¹' {f x}) := by
    rw [mem_closure_iff_nhds]
    intro U hU
    rw [nhds_pi, Filter.mem_pi] at hU
    obtain ⟨I, hI, t, ht, hsub⟩ := hU
    refine ⟨hI.toFinset.piecewise y x, hsub fun i hi ↦ ?_, ?_⟩
    · rw [Finset.piecewise_eq_of_mem _ _ _ (hI.mem_toFinset.2 hi)]
      exact mem_of_mem_nhds (ht i)
    · exact fin _ x
  exact (hclosed.closure_subset hy : f y = f x).symm

/-- A countable product of nonempty finite spaces, infinitely many with at least two points,
has the cardinality of the continuum. -/
theorem mk_pi_eq_continuum {ι : Type} [Countable ι] {Z : ι → Type} [∀ i, Finite (Z i)]
    [∀ i, Nonempty (Z i)] (h : {i | 2 ≤ Nat.card (Z i)}.Infinite) :
    Cardinal.mk (∀ i, Z i) = Cardinal.continuum := by
  classical
  apply le_antisymm
  · rw [Cardinal.mk_pi]
    calc Cardinal.prod (fun i ↦ Cardinal.mk (Z i))
      _ ≤ Cardinal.prod fun _ : ι ↦ Cardinal.aleph0 :=
          Cardinal.prod_le_prod _ _ fun i ↦ Cardinal.mk_le_aleph0
      _ = Cardinal.aleph0 ^ Cardinal.mk ι := Cardinal.prod_const' _ _
      _ ≤ Cardinal.aleph0 ^ Cardinal.aleph0 :=
          Cardinal.power_le_power_left Cardinal.aleph0_ne_zero Cardinal.mk_le_aleph0
      _ = _ := Cardinal.aleph0_power_aleph0
  · let R := {i | 2 ≤ Nat.card (Z i)}
    have : Infinite R := h.to_subtype
    have hsurj : Surjective fun (w : ∀ i, Z i) (i : R) ↦ w i := fun g ↦
      ⟨fun i ↦ if hi : i ∈ R then g ⟨i, hi⟩ else Classical.arbitrary _, funext fun i ↦ by
        simp [i.property]⟩
    refine le_trans ?_ (Cardinal.mk_le_of_surjective hsurj)
    rw [Cardinal.mk_pi, ← Cardinal.two_power_aleph0, ← Cardinal.mk_eq_aleph0 R,
      ← Cardinal.prod_const']
    refine Cardinal.prod_le_prod _ _ fun i ↦ ?_
    rw [← Nat.cast_card]
    exact_mod_cast i.property

end BabelCube

/-! ### The Babel cube -/

namespace BabelCube

instance : CompactSpace BabelCube := inferInstanceAs (CompactSpace (∀ i : Index, Factor i))

/-- The Babel cube is second countable. -/
theorem secondCountableTopology : SecondCountableTopology BabelCube :=
  inferInstanceAs (SecondCountableTopology (∀ i : Index, Factor i))

instance : Nonempty BabelCube := inferInstanceAs (Nonempty (∀ i : Index, Factor i))

/-- Every nonempty finite T₀ space is a retract of the Babel cube. -/
theorem exists_retract (Y : Type*) [TopologicalSpace Y] [T0Space Y] [Finite Y] [Nonempty Y] :
    ∃ s : C(Y, BabelCube), ∃ r : C(BabelCube, Y), ∀ y, r (s y) = y := by
  obtain ⟨i, ⟨e⟩⟩ := exists_homeomorph Y
  exact retract_of_homeomorph (Z := Factor) (Classical.arbitrary _) i e

instance : LocallyCompactSpace BabelCube :=
  inferInstanceAs (LocallyCompactSpace (∀ i : Index, Factor i))

/-- The Babel cube is locally compact. -/
theorem locallyCompactSpace : LocallyCompactSpace BabelCube := inferInstance

/-- The Babel cube has the cardinality of the continuum. -/
theorem mk_eq_continuum : Cardinal.mk BabelCube = Cardinal.continuum :=
  mk_pi_eq_continuum (Z := Factor) (infinite_of_card (Y := Discrete) (fun m n hmn ↦ by
    simpa using hmn) fun n i ⟨e⟩ ↦ by
      rw [card_factor e]
      simp)

/-- The Babel cube is T₀: it is a product of T₀ spaces. -/
instance t0Space : T0Space BabelCube := inferInstanceAs (T0Space (∀ i : Index, Factor i))

/-- The Babel cube is not T₁: the Sierpiński space is a retract. -/
theorem not_t1Space : ¬T1Space BabelCube := by
  obtain ⟨s, r, h⟩ := exists_retract (Chain 1)
  exact not_t1Space_of_retract s r h not_t1Space_chain

/-- The Babel cube is not normal: the pseudocircle is a retract. -/
theorem not_normalSpace : ¬NormalSpace BabelCube := by
  obtain ⟨s, r, h⟩ := exists_retract Pseudocircle
  exact not_normalSpace_of_retract s r h Pseudocircle.not_normalSpace

/-- The Babel cube is not preconnected: a two-point discrete space is a retract. -/
theorem not_preconnectedSpace : ¬PreconnectedSpace BabelCube := by
  obtain ⟨s, r, h⟩ := exists_retract (Discrete 0)
  exact not_preconnectedSpace_of_retract s r h (not_preconnectedSpace_discrete 0)

/-- Infinitely many factors are disconnected, so the product is not locally connected. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace BabelCube := by
  intro h
  rcases Pi.locallyConnectedSpace_iff.1 h with he | ⟨-, hfin⟩
  · exact he.false (Classical.arbitrary _)
  refine infinite_of_card (Y := Discrete) (fun m n hmn ↦ ?_) (p := fun i ↦ ¬PreconnectedSpace
    (Factor i)) (fun n i ⟨e⟩ ↦ not_preconnectedSpace_of_retract (X := Factor i) e.toContinuousMap
      e.symm.toContinuousMap
      (fun y ↦ e.symm_apply_apply y) (not_preconnectedSpace_discrete n)) hfin
  simpa using hmn

end BabelCube

/-! ### The connected Babel cube -/

namespace ConnectedBabelCube

instance : CompactSpace ConnectedBabelCube :=
  inferInstanceAs (CompactSpace (∀ i : ConnectedIndex, Factor i.val))

instance : Nonempty ConnectedBabelCube :=
  inferInstanceAs (Nonempty (∀ i : ConnectedIndex, Factor i.val))

/-- The connected Babel cube is second countable. -/
theorem secondCountableTopology : SecondCountableTopology ConnectedBabelCube :=
  inferInstanceAs (SecondCountableTopology (∀ i : ConnectedIndex, Factor i.val))

instance (i : ConnectedIndex) : PathConnectedSpace (Factor i.val) := .of_locallyPathConnectedSpace

instance : PathConnectedSpace ConnectedBabelCube :=
  inferInstanceAs (PathConnectedSpace (∀ i : ConnectedIndex, Factor i.val))

/-- The connected Babel cube is path preconnected. -/
theorem pathPreconnectedSpace : PathPreconnectedSpace ConnectedBabelCube :=
  ⟨fun x y ↦ PathConnectedSpace.joined x y⟩

/-- The connected Babel cube is locally path connected. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace ConnectedBabelCube :=
  inferInstanceAs (LocallyPathConnectedSpace (∀ i : ConnectedIndex, Factor i.val))

/-- Every nonempty connected finite T₀ space is a retract of the connected Babel cube. -/
theorem exists_retract (Y : Type*) [TopologicalSpace Y] [T0Space Y] [Finite Y]
    [ConnectedSpace Y] :
    ∃ s : C(Y, ConnectedBabelCube), ∃ r : C(ConnectedBabelCube, Y), ∀ y, r (s y) = y := by
  obtain ⟨i, ⟨e⟩⟩ := exists_homeomorph Y
  have : ConnectedSpace (Factor i) := connectedSpace_of_homeomorph e
  exact retract_of_homeomorph (Z := fun j : ConnectedIndex ↦ Factor j.val)
    (Classical.arbitrary _) ⟨i, this⟩ e

/-- The connected Babel cube is locally compact. -/
theorem locallyCompactSpace : LocallyCompactSpace ConnectedBabelCube :=
  inferInstanceAs (LocallyCompactSpace (∀ i : ConnectedIndex, Factor i.val))

/-- The connected Babel cube has the cardinality of the continuum. -/
theorem mk_eq_continuum : Cardinal.mk ConnectedBabelCube = Cardinal.continuum := by
  refine mk_pi_eq_continuum (Z := fun i : ConnectedIndex ↦ Factor i.val) ?_
  have hinf := infinite_of_card (Y := fun n ↦ Chain (n + 1)) (fun m n hmn ↦ by
    have h : Nat.card (Chain (m + 1)) = Nat.card (Chain (n + 1)) := hmn
    rw [card_chain, card_chain] at h
    omega)
    (p := fun i ↦ ∃ h : ConnectedSpace (Factor i), 2 ≤ Nat.card (Factor i))
    fun n i ⟨e⟩ ↦ ⟨connectedSpace_of_homeomorph e, by rw [card_factor e, card_chain]; omega⟩
  intro hfin
  refine hinf ((hfin.image Subtype.val).subset ?_)
  rintro i ⟨hc, h2⟩
  exact ⟨⟨i, hc⟩, h2, rfl⟩

/-- The connected Babel cube is T₀: it is a product of T₀ spaces. -/
instance t0Space : T0Space ConnectedBabelCube :=
  inferInstanceAs (T0Space (∀ i : ConnectedIndex, Factor i.val))

/-- The connected Babel cube is not T₁: the Sierpiński space is a retract. -/
theorem not_t1Space : ¬T1Space ConnectedBabelCube := by
  obtain ⟨s, r, h⟩ := exists_retract (Chain 1)
  exact not_t1Space_of_retract s r h not_t1Space_chain

/-- The connected Babel cube is not normal: the pseudocircle is a retract. -/
theorem not_normalSpace : ¬NormalSpace ConnectedBabelCube := by
  obtain ⟨s, r, h⟩ := exists_retract Pseudocircle
  exact not_normalSpace_of_retract s r h Pseudocircle.not_normalSpace

/-- The connected Babel cube is not simply connected: the pseudocircle is a retract. -/
theorem not_simplyConnectedSpace : ¬SimplyConnectedSpace ConnectedBabelCube := by
  obtain ⟨s, r, h⟩ := exists_retract Pseudocircle
  exact not_simplyConnectedSpace_of_retract s r h HomotopyMore.pseudo

/-- Every neighbourhood of every point leaves free a factor carrying a loop that is not
nullhomotopic, so the connected Babel cube is not semilocally simply connected. -/
theorem not_semiSimple : ¬LocalHomotopy.SemiSimple ConnectedBabelCube := by
  classical
  let x : ConnectedBabelCube := fun i ↦
    if h : ∃ a : Factor i.val, ∃ p : Path a a, ¬p.Homotopic (Path.refl a) then h.choose
    else Classical.arbitrary _
  refine not_semiSimple_pi (Z := fun j : ConnectedIndex ↦ Factor j.val) x fun I hI ↦ ?_
  have hinf := infinite_of_card (Y := Loop) (fun m n hmn ↦ by
    have h : 4 * (m + 1) = 4 * (n + 1) := by rw [← card_loop, ← card_loop]; exact hmn
    omega)
    (p := fun i ↦ ∃ h : ConnectedSpace (Factor i), ¬SimplyConnectedSpace (Factor i))
    fun n i ⟨e⟩ ↦ ⟨connectedSpace_of_homeomorph e, fun hs ↦ not_simplyConnectedSpace_loop n
      (haveI := hs; e.toHomotopyEquiv.simplyConnectedSpace)⟩
  obtain ⟨i, ⟨hc, hns⟩, hiI⟩ := (hinf.sdiff (hI.image Subtype.val)).nonempty
  have : PathConnectedSpace (Factor i) := .of_locallyPathConnectedSpace
  have h : ∃ a : Factor i, ∃ p : Path a a, ¬p.Homotopic (Path.refl a) := by
    by_contra! hall
    exact hns (simply_connected_iff_loops_nullhomotopic.2 ⟨inferInstance, hall⟩)
  refine ⟨⟨i, hc⟩, fun hm ↦ hiI ⟨_, hm, rfl⟩, ?_⟩
  have hxj : x ⟨i, hc⟩ = h.choose := by simp [x, h]
  rw [hxj]
  exact h.choose_spec

/-- The pseudocircle is a retract, and its disjoint open points `b₀` and `b₁` pull back to
disjoint nonempty open sets. -/
theorem not_preirreducibleSpace : ¬PreirreducibleSpace ConnectedBabelCube := fun h ↦ by
  obtain ⟨s, r, hsr⟩ := exists_retract Pseudocircle
  have hr : Surjective r := fun y ↦ ⟨s y, hsr y⟩
  exact Pseudocircle.not_preirreducibleSpace ⟨by
    simpa [hr.range_eq] using h.isPreirreducible_univ.image _ r.continuous.continuousOn⟩

/-! ### Maps to T₁ spaces -/

/-- Every continuous map from the connected Babel cube to a T₁ space is constant. -/
theorem eq_of_t1Space {T : Type*} [TopologicalSpace T] [T1Space T] (f : C(ConnectedBabelCube, T))
    (x y : ConnectedBabelCube) : f x = f y :=
  pi_eq_of_t1Space (Z := fun i : ConnectedIndex ↦ Factor i.val) f f.continuous x y

/-- Every continuous real function on the connected Babel cube is constant. -/
theorem stronglyConnectedSpace : StronglyConnectedSpace ConnectedBabelCube :=
  ⟨fun f x y ↦ eq_of_t1Space f x y⟩

end ConnectedBabelCube

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.BabelCubeHomotopy
section _Consolidated_002

/-!
# The fundamental group of the connected Babel cube

For a product `∏ i, Z i` of spaces and a point `x`:

* `BabelCube.fundamentalGroupPiMulEquiv`: `π₁(∏ i, Z i, x) ≃* ∏ i, π₁(Z i, x i)`;
* `BabelCube.imageSubgroup U x hx`: the image of `π₁(U, x)` in `π₁(∏ i, Z i, x)` under the
  inclusion of a subset `U` containing `x`;
* `BabelCube.trivialOnSubgroup x E`: the elements trivial on the coordinates in `E`, a direct
  factor (`BabelCube.map_trivialOnSubgroup`) isomorphic to the product of the fundamental groups
  of the remaining factors (`BabelCube.trivialOnSubgroupMulEquiv`);
* `BabelCube.exists_trivialOnSubgroup_le_imageSubgroup`: for every neighbourhood `U` of `x` there
  is a finite set `E` with `trivialOnSubgroup x E ≤ imageSubgroup U x _`;
* `BabelCube.iInf_imageSubgroup_eq_bot`: when every factor is Alexandrov discrete (for instance
  finite), the images of the fundamental groups of the open neighbourhoods of `x` meet in the
  trivial group. The key fact is `BabelCube.homotopic_refl_of_mem_nhdsKer`: a loop that stays in
  the least neighbourhood of its base point is nullhomotopic, by the homotopy that is the base point
  at time `0` and the loop afterwards.

These are specialised to `TopologyByExample.ConnectedBabelCube`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample

namespace BabelCube

variable {Y : Type*} [TopologicalSpace Y]

/-- A loop all of whose points specialise to the base point is nullhomotopic. -/
theorem homotopic_refl_of_mem_nhdsKer {y : Y} (γ : Path y y) (h : ∀ s, γ s ∈ nhdsKer {y}) :
    (Path.refl y).Homotopic γ := by
  classical
  refine ⟨{ toFun := fun p ↦ if p.1 = 0 then y else γ p.2
            continuous_toFun := ?_
            map_zero_left := fun s ↦ by simp
            map_one_left := fun s ↦ by simp
            prop' := ?_ }⟩
  · rw [continuous_def]
    intro W hW
    by_cases hy : y ∈ W
    · convert isOpen_univ
      ext p
      simp only [mem_preimage, mem_univ, iff_true]
      split_ifs
      · exact hy
      · exact mem_nhdsKer.1 (h p.2) W hW (singleton_subset_iff.2 hy)
    · have : (fun p : unitInterval × unitInterval ↦ if p.1 = 0 then y else γ p.2) ⁻¹' W =
          {p | p.1 ≠ 0} ∩ Prod.snd ⁻¹' (γ ⁻¹' W) := by
        ext p
        simp only [mem_preimage, mem_inter_iff, mem_ofPred_eq]
        split_ifs with h0 <;> simp [h0, hy]
      rw [this]
      exact (isOpen_ne.preimage continuous_fst).inter
        ((hW.preimage γ.continuous).preimage continuous_snd)
  · intro t s hs
    rcases hs with rfl | rfl <;> simp


section Pi

variable {ι : Type*} {Z : ι → Type*} [∀ i, TopologicalSpace (Z i)]

/-- The fundamental group of a product is the product of the fundamental groups of the
factors: the isomorphism sends a loop to its coordinate loops. -/
def fundamentalGroupPiMulEquiv (x : ∀ i, Z i) :
    FundamentalGroup (∀ i, Z i) x ≃* ∀ i, FundamentalGroup (Z i) (x i) where
  toFun g i := FundamentalGroup.map (ContinuousMap.eval i) x g
  invFun g := .of (Path.Homotopic.pi fun i ↦ (g i).toPath)
  left_inv g := by
    ext1
    exact Path.Homotopic.pi_proj g.toPath
  right_inv g := by
    funext i
    ext1
    exact Path.Homotopic.proj_pi i _
  map_mul' g h := by
    funext i
    exact map_mul (FundamentalGroup.map (ContinuousMap.eval i) x) g h

/-- The coordinates of an element of `π₁(∏ Z i, x)` are its images under the projections. -/
@[simp]
theorem fundamentalGroupPiMulEquiv_apply (x : ∀ i, Z i) (g : FundamentalGroup (∀ i, Z i) x)
    (i : ι) :
    fundamentalGroupPiMulEquiv x g i = FundamentalGroup.map (ContinuousMap.eval i) x g :=
  rfl

/-- The image in `π₁(∏ Z i, x)` of the fundamental group of a subset `U` containing `x`, under
the map induced by the inclusion. -/
def imageSubgroup (U : Set (∀ i, Z i)) (x : ∀ i, Z i) (hx : x ∈ U) :
    Subgroup (FundamentalGroup (∀ i, Z i) x) :=
  (FundamentalGroup.map ⟨Subtype.val, continuous_subtypeVal⟩ (⟨x, hx⟩ : U)).range

/-- If every coordinate of the points of `U` lies in the least neighbourhood of the corresponding
coordinate of `x`, the image of `π₁(U, x)` in `Z j` is trivial. -/
theorem fundamentalGroupPiMulEquiv_eq_one_of_mem_imageSubgroup {U : Set (∀ i, Z i)}
    {x : ∀ i, Z i} {hx : x ∈ U} {j : ι} (hU : ∀ w ∈ U, w j ∈ nhdsKer {x j})
    {g : FundamentalGroup (∀ i, Z i) x} (hg : g ∈ imageSubgroup U x hx) :
    fundamentalGroupPiMulEquiv x g j = 1 := by
  obtain ⟨⟨q⟩, rfl⟩ := hg
  induction q using Quotient.inductionOn with | h γ => ?_
  symm
  ext1
  refine Quotient.sound (homotopic_refl_of_mem_nhdsKer _ fun s ↦ ?_)
  exact hU _ (γ s).property

/-- In a product of Alexandrov-discrete spaces (for instance, finite spaces), the images of the
fundamental groups of the open neighbourhoods of `x` have trivial intersection. -/
theorem iInf_imageSubgroup_eq_bot [∀ i, AlexandrovDiscrete (Z i)] (x : ∀ i, Z i) :
    ⨅ (U : Set (∀ i, Z i)) (hU : IsOpen U ∧ x ∈ U), imageSubgroup U x hU.2 = ⊥ := by
  refine (Subgroup.eq_bot_iff_forall _).2 fun g hg ↦ ?_
  refine (fundamentalGroupPiMulEquiv x).injective (funext fun j ↦ ?_)
  rw [map_one]
  let U : Set (∀ i, Z i) := (fun w ↦ w j) ⁻¹' nhdsKer {x j}
  have hU : IsOpen U ∧ x ∈ U :=
    ⟨isOpen_nhdsKer.preimage (continuous_apply j), subset_nhdsKer (mem_singleton (x j))⟩
  have hgU : g ∈ imageSubgroup U x hU.2 := Subgroup.mem_iInf.1 (Subgroup.mem_iInf.1 hg U) hU
  exact fundamentalGroupPiMulEquiv_eq_one_of_mem_imageSubgroup (fun w hw ↦ hw) hgU

/-- The elements of `π₁(∏ Z i, x)` whose coordinates indexed by `E` are trivial. -/
def trivialOnSubgroup (x : ∀ i, Z i) (E : Set ι) : Subgroup (FundamentalGroup (∀ i, Z i) x) :=
  (Subgroup.pi E fun _ ↦ ⊥).comap (fundamentalGroupPiMulEquiv x).toMonoidHom

/-- An element lies in `trivialOnSubgroup x E` when its coordinates indexed by `E` are trivial. -/
theorem mem_trivialOnSubgroup {x : ∀ i, Z i} {E : Set ι} {g : FundamentalGroup (∀ i, Z i) x} :
    g ∈ trivialOnSubgroup x E ↔ ∀ i ∈ E, fundamentalGroupPiMulEquiv x g i = 1 :=
  Iff.rfl

/-- For each neighbourhood `U` of `x` there is a finite set `E` of indices such that every
element of `π₁(∏ Z i, x)` that is trivial on the coordinates in `E` comes from `π₁(U, x)`.
-/
theorem exists_trivialOnSubgroup_le_imageSubgroup {U : Set (∀ i, Z i)} {x : ∀ i, Z i}
    (hU : U ∈ 𝓝 x) :
    ∃ E : Finset ι, trivialOnSubgroup x E ≤ imageSubgroup U x (mem_of_mem_nhds hU) := by
  classical
  rw [nhds_pi, Filter.mem_pi'] at hU
  obtain ⟨E, t, ht, hEU⟩ := hU
  refine ⟨E, fun g hg ↦ ?_⟩
  rw [mem_trivialOnSubgroup] at hg
  let γ : ∀ i, Path (x i) (x i) := fun i ↦
    if i ∈ E then Path.refl (x i) else (fundamentalGroupPiMulEquiv x g i).toPath.out
  have hγ : ∀ s, Path.pi γ s ∈ U := fun s ↦ hEU fun i hi ↦ by
    have : γ i = Path.refl (x i) := ite_eq_left (Finset.mem_coe.1 hi)
    simp only [Path.pi_coe, this, Path.refl_apply]
    exact mem_of_mem_nhds (ht i)
  let δ : Path (⟨x, mem_of_mem_nhds hU⟩ : U) ⟨x, mem_of_mem_nhds hU⟩ :=
    { toFun s := ⟨Path.pi γ s, hγ s⟩
      continuous_toFun := (Path.pi γ).continuous.subtype_mk _
      source' := by ext1; simp
      target' := by ext1; simp }
  refine ⟨.of ⟦δ⟧, (fundamentalGroupPiMulEquiv x).injective (funext fun i ↦ ?_)⟩
  ext1
  change (⟦γ i⟧ : Path.Homotopic.Quotient _ _) = _
  by_cases hi : i ∈ E
  · rw [hg i hi]
    change (⟦γ i⟧ : Path.Homotopic.Quotient _ _) = ⟦Path.refl (x i)⟧
    rw [show γ i = Path.refl (x i) from ite_eq_left hi]
  · rw [show γ i = _ from ite_eq_right hi]
    exact Quotient.out_eq _

/-- The splitting of `π₁(∏ Z i, x)` into the product of the fundamental groups of the factors
indexed by `E` and of those indexed by the complement of `E`. -/
def fundamentalGroupPiSubtypeProdMulEquiv (x : ∀ i, Z i) (E : Set ι) [DecidablePred (· ∈ E)] :
    FundamentalGroup (∀ i, Z i) x ≃*
      (∀ i : {i // i ∈ E}, FundamentalGroup (Z i.val) (x i.val)) ×
        ∀ i : {i // i ∉ E}, FundamentalGroup (Z i.val) (x i.val) :=
  (fundamentalGroupPiMulEquiv x).trans
    { Equiv.piEquivPiSubtypeProd (· ∈ E) fun i ↦ FundamentalGroup (Z i) (x i) with
      map_mul' _ _ := rfl }

/-- The two components of the splitting are the restrictions of the coordinates. -/
@[simp]
theorem fundamentalGroupPiSubtypeProdMulEquiv_apply (x : ∀ i, Z i) (E : Set ι)
    [DecidablePred (· ∈ E)] (g : FundamentalGroup (∀ i, Z i) x) :
    fundamentalGroupPiSubtypeProdMulEquiv x E g =
      (fun i : {i // i ∈ E} ↦ fundamentalGroupPiMulEquiv x g i.val,
        fun i : {i // i ∉ E} ↦ fundamentalGroupPiMulEquiv x g i.val) :=
  rfl

/-- Under the splitting `fundamentalGroupPiSubtypeProdMulEquiv`, the elements trivial on `E` are
those whose first component is trivial: `trivialOnSubgroup x E` is the second direct factor. -/
theorem mem_trivialOnSubgroup_iff_fst_eq_one {x : ∀ i, Z i} {E : Set ι}
    [DecidablePred (· ∈ E)]
    {g : FundamentalGroup (∀ i, Z i) x} :
    g ∈ trivialOnSubgroup x E ↔ (fundamentalGroupPiSubtypeProdMulEquiv x E g).1 = 1 := by
  rw [mem_trivialOnSubgroup, fundamentalGroupPiSubtypeProdMulEquiv_apply, funext_iff]
  exact ⟨fun h i ↦ h i.val i.property, fun h i hi ↦ h ⟨i, hi⟩⟩

/-- The image of `trivialOnSubgroup x E` under the splitting is the second factor. -/
theorem map_trivialOnSubgroup (x : ∀ i, Z i) (E : Set ι) [DecidablePred (· ∈ E)] :
    (trivialOnSubgroup x E).map (fundamentalGroupPiSubtypeProdMulEquiv x E).toMonoidHom =
      (⊥ : Subgroup (∀ i : {i // i ∈ E}, FundamentalGroup (Z i.val) (x i.val))).prod ⊤ := by
  ext ⟨a, b⟩
  simp only [Subgroup.mem_map, MulEquiv.coe_toMonoidHom, Subgroup.mem_prod, Subgroup.mem_bot,
    Subgroup.mem_top, and_true]
  constructor
  · rintro ⟨g, hg, h⟩
    rw [← show (fundamentalGroupPiSubtypeProdMulEquiv x E g).1 = a from congrArg Prod.fst h]
    exact mem_trivialOnSubgroup_iff_fst_eq_one.1 hg
  · rintro rfl
    refine ⟨(fundamentalGroupPiSubtypeProdMulEquiv x E).symm (1, b), ?_, by simp⟩
    rw [mem_trivialOnSubgroup_iff_fst_eq_one, MulEquiv.apply_symm_apply]

/-- The elements trivial on `E` form a group isomorphic to the product of the fundamental groups
of the factors indexed by the complement of `E`. -/
def trivialOnSubgroupMulEquiv (x : ∀ i, Z i) (E : Set ι) [DecidablePred (· ∈ E)] :
    trivialOnSubgroup x E ≃* ∀ i : {i // i ∉ E}, FundamentalGroup (Z i.val) (x i.val) where
  toFun g := (fundamentalGroupPiSubtypeProdMulEquiv x E g.val).2
  invFun b := ⟨(fundamentalGroupPiSubtypeProdMulEquiv x E).symm (1, b), by
    rw [mem_trivialOnSubgroup_iff_fst_eq_one, MulEquiv.apply_symm_apply]⟩
  left_inv g := by
    ext1
    refine (fundamentalGroupPiSubtypeProdMulEquiv x E).symm_apply_eq.2 ?_
    exact Prod.ext (mem_trivialOnSubgroup_iff_fst_eq_one.1 g.property).symm rfl
  right_inv b := by simp
  map_mul' g h := by
    simp only [Subgroup.coe_mul, map_mul]
    rfl

/-- In a product of Alexandrov-discrete spaces, the images of the fundamental groups of the
neighbourhoods of `x` have trivial intersection. -/
theorem iInf_imageSubgroup_nhds_eq_bot [∀ i, AlexandrovDiscrete (Z i)] (x : ∀ i, Z i) :
    ⨅ (U : Set (∀ i, Z i)) (hU : U ∈ 𝓝 x),
      imageSubgroup U x (mem_of_mem_nhds hU) = ⊥ := by
  refine eq_bot_iff.2 fun g hg ↦ ?_
  have h := iInf_imageSubgroup_eq_bot x
  refine h ▸ Subgroup.mem_iInf.2 fun U ↦ Subgroup.mem_iInf.2 fun hU ↦ ?_
  exact Subgroup.mem_iInf.1 (Subgroup.mem_iInf.1 hg U) (hU.1.mem_nhds hU.2)

end Pi

end BabelCube

/-! ### The connected Babel cube -/

namespace ConnectedBabelCube

open BabelCube

/-- The fundamental group of the connected Babel cube is the product of the fundamental groups of
the factors. -/
def fundamentalGroupMulEquiv (x : ConnectedBabelCube) :
    FundamentalGroup ConnectedBabelCube x ≃*
      ∀ i : ConnectedIndex, FundamentalGroup (Factor i.val) (x i) :=
  fundamentalGroupPiMulEquiv (Z := fun i : ConnectedIndex ↦ Factor i.val) x

/-- In the connected Babel cube, the images of the fundamental groups of the open neighbourhoods
of a point have trivial intersection. -/
theorem iInf_imageSubgroup_eq_bot (x : ConnectedBabelCube) :
    ⨅ (U : Set ConnectedBabelCube) (hU : IsOpen U ∧ x ∈ U),
      imageSubgroup (Z := fun i : ConnectedIndex ↦ Factor i.val) U x hU.2 = ⊥ :=
  BabelCube.iInf_imageSubgroup_eq_bot (Z := fun i : ConnectedIndex ↦ Factor i.val) x

/-- In the connected Babel cube, the image of the fundamental group of any neighbourhood `U` of a
point contains the elements trivial on some finite set of coordinates. -/
theorem exists_trivialOnSubgroup_le_imageSubgroup {U : Set ConnectedBabelCube}
    {x : ConnectedBabelCube} (hU : U ∈ 𝓝 x) :
    ∃ E : Finset ConnectedIndex,
      BabelCube.trivialOnSubgroup (Z := fun i : ConnectedIndex ↦ Factor i.val)
        x E ≤ imageSubgroup U x (mem_of_mem_nhds hU) :=
  BabelCube.exists_trivialOnSubgroup_le_imageSubgroup (Z := fun i : ConnectedIndex ↦ Factor i.val)
    hU

/-- The fundamental group of the connected Babel cube at any point is isomorphic to the product
of the fundamental groups of the factors. -/
theorem nonempty_fundamentalGroup_mulEquiv (x : ConnectedBabelCube) :
    Nonempty (FundamentalGroup ConnectedBabelCube x ≃*
      ∀ i : ConnectedIndex, FundamentalGroup (Factor i.val) (x i)) :=
  ⟨fundamentalGroupMulEquiv x⟩

/-- In the connected Babel cube, the image of the fundamental group of any neighbourhood `U` of a
point contains the subgroup of elements trivial on some finite set `E` of coordinates, and that
subgroup is isomorphic to the product of the fundamental groups of the factors outside `E`. -/
theorem exists_directFactor_le_imageSubgroup {U : Set ConnectedBabelCube}
    {x : ConnectedBabelCube} (hU : U ∈ 𝓝 x) :
    ∃ E : Finset ConnectedIndex,
      BabelCube.trivialOnSubgroup (Z := fun i : ConnectedIndex ↦ Factor i.val) x E ≤
        imageSubgroup U x (mem_of_mem_nhds hU) ∧
      Nonempty (BabelCube.trivialOnSubgroup (Z := fun i : ConnectedIndex ↦ Factor i.val) x E ≃*
        ∀ i : {i // i ∉ (E : Set ConnectedIndex)},
          FundamentalGroup (Factor i.val.val) (x i.val)) := by
  classical
  obtain ⟨E, hE⟩ := exists_trivialOnSubgroup_le_imageSubgroup hU
  exact ⟨E, hE,
    ⟨BabelCube.trivialOnSubgroupMulEquiv (Z := fun i : ConnectedIndex ↦ Factor i.val) x E⟩⟩

end ConnectedBabelCube

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.BabelCubePeano
section _Consolidated_003

/-!
# The connected Babel cube is a Peano space

The connected Babel cube is a continuous image of the unit interval. Each finite path connected
space is the image of a path through all of its points; a product of countably many such images
is an image of the Hilbert cube, which is itself an image of the interval by the
Hahn–Mazurkiewicz theorem.

## Results

* `TopologyByExample.ConnectedBabelCube.exists_surjective_path`

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample

/-- A finite nonempty path connected space is a continuous image of the unit interval. -/
theorem exists_surjective_path_of_finite {X : Type*} [TopologicalSpace X] [Finite X]
    [PathConnectedSpace X] : ∃ f : C(unitInterval, X), Function.Surjective f := by
  classical
  have := Fintype.ofFinite X
  obtain ⟨a⟩ := (inferInstance : Nonempty X)
  have key : ∀ s : Finset X, ∃ γ : Path a a, (s : Set X) ⊆ range γ := by
    intro s
    induction s using Finset.induction_on with
    | empty => exact ⟨Path.refl a, by simp⟩
    | insert z s _ ih =>
      obtain ⟨γ, hγ⟩ := ih
      let p : Path a z := PathConnectedSpace.somePath a z
      refine ⟨(p.trans p.symm).trans γ, ?_⟩
      rw [Finset.coe_insert, Path.trans_range, Path.trans_range, Set.insert_subset_iff]
      exact ⟨Or.inl (Or.inl ⟨1, p.target⟩), hγ.trans (Set.subset_union_right)⟩
  obtain ⟨γ, hγ⟩ := key Finset.univ
  refine ⟨⟨γ, γ.continuous⟩, fun x ↦ ?_⟩
  exact hγ (by simp)

namespace ConnectedBabelCube

open BabelCube

/-- The connected Babel cube is a continuous image of the unit interval. -/
theorem exists_surjective_path :
    ∃ f : C(unitInterval, ConnectedBabelCube), Function.Surjective f := by
  have hf : ∀ i : ConnectedIndex, ∃ f : C(unitInterval, Factor i.val), Function.Surjective f :=
    fun i ↦ exists_surjective_path_of_finite
  choose f hf using hf
  let H := ConnectedIndex → unitInterval
  have : Nonempty H := ⟨fun _ ↦ 0⟩
  have : LocallyPathConnectedSpace unitInterval :=
    (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  have : LocallyConnectedSpace unitInterval := inferInstance
  have hlc : LocallyConnectedSpace H := inferInstance
  obtain ⟨g, hg⟩ := (Peano.hahn_mazurkiewicz (X := H)).2
    ⟨inferInstance, inferInstance, inferInstance, inferInstance, hlc⟩
  let F : C(H, ConnectedBabelCube) :=
    ⟨fun t i ↦ f i (t i), continuous_pi fun i ↦ (f i).continuous.comp (continuous_apply i)⟩
  refine ⟨F.comp g, fun y ↦ ?_⟩
  choose t ht using fun i ↦ hf i (y i)
  obtain ⟨s, hs⟩ := hg t
  exact ⟨s, by funext i; subst hs; exact ht i⟩

end ConnectedBabelCube

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.BabelCubeSelfSimilar
section _Consolidated_004

/-!
# Self-similarity of the Babel cubes

The *normal form* of the Babel cube is the product `∏_{(i, n) : Index × ℕ} Factor i`, in which
every homeomorphism class of nonempty finite T₀ spaces occurs countably infinitely often.

* `BabelCube.nonempty_homeomorph_normalForm_of_infinite`: a countable product of nonempty finite
  T₀ spaces in which every class occurs infinitely often is homeomorphic to the normal form;
* `BabelCube.nonempty_homeomorph_tail`: the product of the factors outside a finite set of
  classes is homeomorphic to the normal form, and so is the Babel cube itself;
* `BabelCube.nonempty_homeomorph_prod`, `BabelCube.nonempty_homeomorph_pi_nat`: the Babel cube
  absorbs countable products of nonempty finite T₀ spaces, and is homeomorphic to its countable
  power;
* `BabelCube.exists_open_homeomorph`: the Babel cube has a basis of open sets homeomorphic to it;
* `BabelCube.nonempty_homeomorph_of_isCompact_isOpen`: every nonempty compact open subset of the
  Babel cube is homeomorphic to it.

The same holds for the connected Babel cube, with connected finite T₀ spaces throughout.

The key step for the tails is that, for each pair `p = (i, n)`, the class of
`Factor i × Chain (q - 1)` for a suitable prime `q = q p` lies outside the finite set, and
these classes are pairwise different: their cardinalities `|Factor i| * q` are, by primality,
when each `q p` exceeds the cardinality of `Factor i`. The chain `Chain (q - 1)` has `q` points
and is connected and T₀, so the padded spaces are again (connected) finite T₀ spaces.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

universe u

namespace TopologyByExample

namespace BabelCube

/-! ### Homeomorphisms of products -/

section Homeomorphs

/-- A product of binary products is the binary product of the products. -/
def piProdHomeomorph {P : Type*} (A B : P → Type*) [∀ p, TopologicalSpace (A p)]
    [∀ p, TopologicalSpace (B p)] : (∀ p, A p × B p) ≃ₜ (∀ p, A p) × ∀ p, B p where
  toFun f := (fun p ↦ (f p).1, fun p ↦ (f p).2)
  invFun g p := (g.1 p, g.2 p)
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := by fun_prop
  continuous_invFun := by fun_prop

/-- Currying of products: a product of products is a product over pairs of indices. -/
def piCurryHomeomorph {M P : Type*} (G : P → Type*) [∀ p, TopologicalSpace (G p)] :
    (M → ∀ p, G p) ≃ₜ ∀ q : M × P, G q.2 where
  toFun f q := f q.1 q.2
  invFun g m p := g (m, p)
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := continuous_pi fun q ↦ (continuous_apply q.2).comp (continuous_apply q.1)
  continuous_invFun := continuous_pi fun m ↦ continuous_pi fun p ↦ continuous_apply (m, p)

/-- The topologies on the factors of a family indexed by a sum, given by two families. -/
@[instance_reducible]
def sumElimTopology {S T : Type*} {A : S → Type u} {B : T → Type u} [∀ s, TopologicalSpace (A s)]
    [∀ t, TopologicalSpace (B t)] : ∀ x, TopologicalSpace (Sum.elim A B x)
  | .inl s => inferInstanceAs (TopologicalSpace (A s))
  | .inr t => inferInstanceAs (TopologicalSpace (B t))

attribute [local instance] sumElimTopology

end Homeomorphs

/-! ### Normal forms for an abstract family of classes -/

section Generic

attribute [local instance] sumElimTopology

variable {ι : Type} {F : ι → Type} [∀ i, TopologicalSpace (F i)]

/-- A product in which each factor is homeomorphic to `F (c k)` and every fibre of `c` is
infinite is homeomorphic to `∏_{(i, n)} F i`. -/
theorem nonempty_homeomorph_pi_prod_of_fibre {K : Type} [Countable K] (Y : K → Type)
    [∀ k, TopologicalSpace (Y k)] (c : K → ι) (hc : ∀ k, Nonempty (Y k ≃ₜ F (c k)))
    (hinf : ∀ i, {k | c k = i}.Infinite) :
    Nonempty ((∀ k, Y k) ≃ₜ ∀ p : ι × ℕ, F p.1) := by
  have e1 : ∀ i, {k // c k = i} ≃ ℕ := fun i ↦
    have : Infinite {k // c k = i} := (hinf i).to_subtype
    (nonempty_denumerable {k // c k = i}).some.eqv
  let e : K ≃ ι × ℕ :=
    (Equiv.sigmaFiberEquiv c).symm.trans ((Equiv.sigmaCongrRight e1).trans
      (Equiv.sigmaEquivProd ι ℕ))
  exact ⟨Homeomorph.piCongr e fun k ↦ (hc k).some⟩

/-- A countable product in which every factor is homeomorphic to some `F i` and every class
occurs infinitely often is homeomorphic to `∏_{(i, n)} F i`. -/
theorem nonempty_homeomorph_pi_prod (huniq : ∀ i j, Nonempty (F i ≃ₜ F j) → i = j) {K : Type}
    [Countable K] (Y : K → Type) [∀ k, TopologicalSpace (Y k)]
    (hex : ∀ k, ∃ i, Nonempty (Y k ≃ₜ F i)) (h : ∀ i, {k | Nonempty (Y k ≃ₜ F i)}.Infinite) :
    Nonempty ((∀ k, Y k) ≃ₜ ∀ p : ι × ℕ, F p.1) := by
  choose c hc using hex
  exact nonempty_homeomorph_pi_prod_of_fibre Y c hc fun i ↦
    (h i).mono fun k hk ↦ huniq _ _ ⟨(hc k).some.symm.trans (Nonempty.some hk)⟩

/-- `∏_{(i, n)} F i` absorbs a countable product of spaces each homeomorphic to some `F i`. -/
theorem nonempty_homeomorph_pi_prod_prod [Countable ι]
    (huniq : ∀ i j, Nonempty (F i ≃ₜ F j) → i = j) {K : Type} [Countable K] (Y : K → Type)
    [∀ k, TopologicalSpace (Y k)] (hex : ∀ k, ∃ i, Nonempty (Y k ≃ₜ F i)) :
    Nonempty (((∀ p : ι × ℕ, F p.1) × ∀ k, Y k) ≃ₜ ∀ p : ι × ℕ, F p.1) := by
  obtain ⟨f⟩ := nonempty_homeomorph_pi_prod huniq (Sum.elim (fun p : ι × ℕ ↦ F p.1) Y)
    (by
      rintro (p | k)
      · exact ⟨p.1, ⟨.refl _⟩⟩
      · exact hex k)
    fun i ↦ Set.infinite_of_injective_forall_mem (f := fun n : ℕ ↦ Sum.inl (i, n))
      (fun m n h ↦ by simpa using h) fun n ↦ ⟨Homeomorph.refl (F i)⟩
  exact ⟨(Homeomorph.sumPiEquivProdPi _ _ _).symm.trans f⟩

/-- For a finite set `E` of classes there is an injective assignment `p ↦ φ p` of classes outside
`E` such that `F (φ p)` is homeomorphic to `F p.1 × Chain (n p)`. -/
theorem exists_injective_prod_chain [Countable ι] [∀ i, Finite (F i)] [∀ i, Nonempty (F i)]
    (hmul : ∀ (i : ι) (n : ℕ), ∃ j, Nonempty (F j ≃ₜ F i × Chain n)) (E : Finset ι) :
    ∃ φ : ι × ℕ → ι, Injective φ ∧ (∀ p, φ p ∉ E) ∧
      ∃ n : ι × ℕ → ℕ, ∀ p, Nonempty (F (φ p) ≃ₜ F p.1 × Chain (n p)) := by
  obtain ⟨enc, henc⟩ := Countable.exists_injective_nat (ι × ℕ)
  let s : ι × ℕ → ℕ := fun p ↦ Nat.card (F p.1)
  let M : ℕ := E.sup fun e ↦ Nat.card (F e)
  let q : ι × ℕ → ℕ := fun p ↦ Nat.nth Nat.Prime (Nat.pair (enc p) (s p) + M)
  have hq : ∀ p, (q p).Prime := fun p ↦ Nat.prime_nth_prime _
  have hqs : ∀ p, s p < q p ∧ M < q p := fun p ↦ by
    have := Nat.add_two_le_nth_prime (Nat.pair (enc p) (s p) + M)
    have := Nat.right_le_pair (enc p) (s p)
    simp only [q]
    constructor <;> omega
  have hqinj : Injective q := fun p p' h ↦ henc
    (Nat.pair_eq_pair.1 (Nat.add_right_cancel (Nat.nth_injective Nat.infinite_setOfPred_prime h))).1
  have hspos : ∀ p, 0 < s p := fun p ↦ Nat.card_pos
  choose φ hφ using fun p : ι × ℕ ↦ hmul p.1 (q p - 1)
  have hcard : ∀ p, Nat.card (F (φ p)) = s p * q p := fun p ↦ by
    rw [Nat.card_congr (hφ p).some.toEquiv, Nat.card_prod, card_chain]
    have := (hq p).two_le
    congr 1
    omega
  refine ⟨φ, fun p p' h ↦ ?_, fun p hp ↦ ?_, _, hφ⟩
  · by_contra hne
    have hqne : q p ≠ q p' := hqinj.ne hne
    have heq : s p * q p = s p' * q p' := by rw [← hcard, ← hcard, h]
    have h1 : q p ∣ s p' := ((hq p).dvd_mul.1 (heq ▸ dvd_mul_left _ _)).resolve_right
      fun hd ↦ hqne ((Nat.prime_dvd_prime_iff_eq (hq p) (hq p')).1 hd)
    have h2 : q p' ∣ s p := ((hq p').dvd_mul.1 (heq ▸ dvd_mul_left _ _)).resolve_right
      fun hd ↦ hqne ((Nat.prime_dvd_prime_iff_eq (hq p') (hq p)).1 hd).symm
    have := Nat.le_of_dvd (hspos p') h1
    have := Nat.le_of_dvd (hspos p) h2
    have := (hqs p).1
    have := (hqs p').1
    omega
  · have hle : Nat.card (F (φ p)) ≤ M := Finset.le_sup (f := fun e ↦ Nat.card (F e)) hp
    rw [hcard] at hle
    have := Nat.le_mul_of_pos_left (q p) (hspos p)
    have := (hqs p).2
    omega

/-- The product of the factors outside a finite set of classes is homeomorphic to
`∏_{(i, n)} F i`. -/
theorem nonempty_homeomorph_pi_prod_tail [Countable ι] [∀ i, Finite (F i)] [∀ i, Nonempty (F i)]
    (huniq : ∀ i j, Nonempty (F i ≃ₜ F j) → i = j)
    (hmul : ∀ (i : ι) (n : ℕ), ∃ j, Nonempty (F j ≃ₜ F i × Chain n))
    (hind : ∀ n, ∃ i, Nonempty (Chain n ≃ₜ F i)) (E : Finset ι) :
    Nonempty ((∀ i : {i : ι // i ∉ E}, F i.val) ≃ₜ ∀ p : ι × ℕ, F p.1) := by
  classical
  obtain ⟨φ, hinj, hE, n, hφ⟩ := exists_injective_prod_chain hmul E
  let φ' : ι × ℕ → {i : ι // i ∉ E} := fun p ↦ ⟨φ p, hE p⟩
  have hinj' : Injective φ' := fun p p' h ↦ hinj (congrArg Subtype.val h)
  let R : Type := {j : {i : ι // i ∉ E} // j ∉ range φ'}
  let h1 := Homeomorph.piEquivPiSubtypeProd (fun j ↦ j ∈ range φ')
    (fun j : {i : ι // i ∉ E} ↦ F j.val)
  let h2 : (∀ j : {j : {i : ι // i ∉ E} // j ∈ range φ'}, F j.val.val) ≃ₜ ∀ p, F (φ p) :=
    (Homeomorph.piCongrLeft (Y := fun j : {j : {i : ι // i ∉ E} // j ∈ range φ'} ↦ F j.val.val)
      (Equiv.ofInjective φ' hinj')).symm
  let h3 : (∀ p, F (φ p)) ≃ₜ (∀ p : ι × ℕ, F p.1) × ∀ p, Chain (n p) :=
    (Homeomorph.piCongrRight fun p ↦ (hφ p).some).trans (piProdHomeomorph _ _)
  obtain ⟨f⟩ := nonempty_homeomorph_pi_prod_prod huniq
    (Sum.elim (fun p : ι × ℕ ↦ Chain (n p)) (fun j : R ↦ F j.val.val)) (by
      rintro (p | j)
      · exact hind (n p)
      · exact ⟨j.val.val, ⟨.refl _⟩⟩)
  exact ⟨h1.trans ((h2.trans h3).prodCongr (.refl _) |>.trans <| (Homeomorph.prodAssoc _ _ _).trans
    <| ((Homeomorph.refl _).prodCongr (Homeomorph.sumPiEquivProdPi _ _ _).symm).trans f)⟩

/-! ### Cylinders -/

/-- A set of points determined by their coordinates in a finite set `E` of indices is the
product of the set of their restrictions to `E` with the product of the other factors. -/
theorem nonempty_homeomorph_cylinder (E : Finset ι) (A : Set (∀ i : E, F i.val))
    (V : Set (∀ i, F i)) (hV : ∀ x, x ∈ V ↔ (fun i : E ↦ x i.val) ∈ A) :
    Nonempty (V ≃ₜ A × ∀ i : {i : ι // i ∉ E}, F i.val) := by
  classical
  let e := Homeomorph.piEquivPiSubtypeProd (fun i ↦ i ∈ E) F
  exact ⟨(e.subtype (p := (· ∈ V))
    (q := (· ∈ A ×ˢ (univ : Set (∀ i : {i : ι // i ∉ E}, F i.val)))) fun x ↦ by
      simp [e, hV]).trans
    ((Homeomorph.Set.prod _ _).trans ((Homeomorph.refl _).prodCongr (Homeomorph.Set.univ _)))⟩

/-- The points whose coordinates in `E` lie in the least neighbourhoods of those of `x`. -/
def cylinder (x : ∀ i, F i) (E : Finset ι) : Set (∀ i, F i) :=
  {y | ∀ i ∈ E, y i ∈ nhdsKer {x i}}

/-- A point lies in each of its cylinders. -/
theorem mem_cylinder (x : ∀ i, F i) (E : Finset ι) : x ∈ cylinder x E :=
  fun i _ ↦ subset_nhdsKer (mem_singleton (x i))

/-- Cylinders in a product of Alexandrov-discrete spaces are open. -/
theorem isOpen_cylinder [∀ i, AlexandrovDiscrete (F i)] (x : ∀ i, F i) (E : Finset ι) :
    IsOpen (cylinder x E) := by
  have : cylinder x E = ⋂ i ∈ E, (fun y : ∀ i, F i ↦ y i) ⁻¹' nhdsKer {x i} := by
    ext y
    simp [cylinder]
  rw [this]
  exact isOpen_biInter_finset fun i _ ↦ isOpen_nhdsKer.preimage (continuous_apply i)

/-- In a product of Alexandrov-discrete spaces the cylinders of a point form a basis of its
neighbourhoods. -/
theorem exists_cylinder_subset [∀ i, AlexandrovDiscrete (F i)] (x : ∀ i, F i) {U : Set (∀ i, F i)}
    (hU : U ∈ 𝓝 x) : ∃ E : Finset ι, cylinder x E ⊆ U := by
  rw [nhds_pi, Filter.mem_pi] at hU
  obtain ⟨I, hI, t, ht, hsub⟩ := hU
  refine ⟨hI.toFinset, fun y hy ↦ hsub fun i hi ↦ ?_⟩
  exact nhdsKer_singleton_subset_iff_mem_nhds.2 (ht i) (hy i (hI.mem_toFinset.2 hi))

/-- A point lies in a cylinder exactly when its restriction to `E` lies in the product of the
least neighbourhoods. -/
theorem mem_cylinder_iff (x : ∀ i, F i) (E : Finset ι) (y : ∀ i, F i) :
    y ∈ cylinder x E ↔
      (fun i : E ↦ y i.val) ∈ (univ : Set E).pi fun i : E ↦ nhdsKer {x i.val} := by
  simp [cylinder]

/-- A compact open set of a product of Alexandrov-discrete spaces depends only on finitely many
coordinates. -/
theorem exists_finset_of_isCompact_isOpen [∀ i, AlexandrovDiscrete (F i)] {K : Set (∀ i, F i)}
    (hK : IsCompact K) (ho : IsOpen K) :
    ∃ E : Finset ι, ∀ y ∈ K, ∀ z : ∀ i, F i, (∀ i ∈ E, z i = y i) → z ∈ K := by
  choose E hE using fun x : K ↦ exists_cylinder_subset x.val (ho.mem_nhds x.property)
  obtain ⟨S, hS⟩ := hK.elim_finite_subcover (fun x : K ↦ cylinder x.val (E x))
    (fun x ↦ isOpen_cylinder _ _) fun y hy ↦ mem_iUnion.2 ⟨⟨y, hy⟩, mem_cylinder _ _⟩
  classical
  refine ⟨S.biUnion E, fun y hy z hz ↦ ?_⟩
  obtain ⟨x, hxS, hyx⟩ := mem_iUnion₂.1 (hS hy)
  refine hE x fun i hi ↦ ?_
  rw [hz i (Finset.mem_biUnion.2 ⟨x, hxS, hi⟩)]
  exact hyx i hi

/-- Least neighbourhoods are path connected. -/
theorem isPathConnected_nhdsKer {X : Type*} [TopologicalSpace X] (a : X) :
    IsPathConnected (nhdsKer {a}) := by
  refine ⟨a, subset_nhdsKer (mem_singleton a), fun {y} hy ↦ ?_⟩
  exact (Specializes.joinedIn (mem_nhdsKer_singleton.1 hy) hy
    (subset_nhdsKer (mem_singleton a))).symm

end Generic

/-! ### The Babel cube -/

/-- Different classes have non-homeomorphic factors. -/
theorem eq_of_homeomorph {i j : Index} (h : Nonempty (Factor i ≃ₜ Factor j)) : i = j := by
  rw [← Quotient.out_eq i, ← Quotient.out_eq j]
  exact Quotient.sound h

/-- The product of a factor with a chain is homeomorphic to a factor. -/
theorem exists_homeomorph_prod_chain (i : Index) (n : ℕ) :
    ∃ j, Nonempty (Factor j ≃ₜ Factor i × Chain n) := by
  obtain ⟨j, ⟨e⟩⟩ := exists_homeomorph (Factor i × Chain n)
  exact ⟨j, ⟨e.symm⟩⟩

/-- The normal form of the Babel cube: every class occurs countably infinitely often. -/
def NormalForm : Type := ∀ p : Index × ℕ, Factor p.1

instance : TopologicalSpace NormalForm := Pi.topologicalSpace

/-- A countable product of nonempty finite T₀ spaces in which every homeomorphism class occurs
infinitely often is homeomorphic to the normal form. -/
theorem nonempty_homeomorph_normalForm_of_infinite {K : Type} [Countable K] (Y : K → Type)
    [∀ k, TopologicalSpace (Y k)] [∀ k, T0Space (Y k)] [∀ k, Finite (Y k)] [∀ k, Nonempty (Y k)]
    (h : ∀ i : Index, {k | Nonempty (Y k ≃ₜ Factor i)}.Infinite) :
    Nonempty ((∀ k, Y k) ≃ₜ NormalForm) :=
  nonempty_homeomorph_pi_prod (fun _ _ ↦ eq_of_homeomorph) Y (fun k ↦ exists_homeomorph (Y k)) h

/-- The product of the factors outside a finite set of classes is homeomorphic to the normal
form. -/
theorem nonempty_homeomorph_tail (E : Finset Index) :
    Nonempty ((∀ i : {i : Index // i ∉ E}, Factor i.val) ≃ₜ NormalForm) :=
  nonempty_homeomorph_pi_prod_tail (fun _ _ ↦ eq_of_homeomorph) exists_homeomorph_prod_chain
    (fun n ↦ exists_homeomorph (Chain n)) E

/-- The Babel cube is homeomorphic to its normal form. -/
theorem nonempty_homeomorph_normalForm : Nonempty (BabelCube ≃ₜ NormalForm) := by
  obtain ⟨f⟩ := nonempty_homeomorph_tail ∅
  exact ⟨(Homeomorph.piCongrLeft (Y := Factor)
    (Equiv.subtypeUnivEquiv fun i ↦ Finset.notMem_empty i)).symm.trans f⟩

/-- The normal form absorbs a countable product of nonempty finite T₀ spaces. -/
theorem nonempty_homeomorph_normalForm_prod {K : Type} [Countable K] (Y : K → Type)
    [∀ k, TopologicalSpace (Y k)] [∀ k, T0Space (Y k)] [∀ k, Finite (Y k)] [∀ k, Nonempty (Y k)] :
    Nonempty ((NormalForm × ∀ k, Y k) ≃ₜ NormalForm) :=
  nonempty_homeomorph_pi_prod_prod (fun _ _ ↦ eq_of_homeomorph) Y fun k ↦ exists_homeomorph (Y k)

/-- The Babel cube absorbs a countable product of nonempty finite T₀ spaces. -/
theorem nonempty_homeomorph_prod {K : Type} [Countable K] (Y : K → Type)
    [∀ k, TopologicalSpace (Y k)] [∀ k, T0Space (Y k)] [∀ k, Finite (Y k)] [∀ k, Nonempty (Y k)] :
    Nonempty ((BabelCube × ∀ k, Y k) ≃ₜ BabelCube) := by
  obtain ⟨e⟩ := nonempty_homeomorph_normalForm
  obtain ⟨f⟩ := nonempty_homeomorph_normalForm_prod Y
  exact ⟨(e.prodCongr (.refl _)).trans (f.trans e.symm)⟩

/-- The Babel cube absorbs a nonempty finite T₀ space. -/
theorem nonempty_homeomorph_prod_finite (A : Type) [TopologicalSpace A] [T0Space A] [Finite A]
    [Nonempty A] :
    Nonempty ((BabelCube × A) ≃ₜ BabelCube) := by
  obtain ⟨f⟩ := nonempty_homeomorph_prod fun _ : Unit ↦ A
  exact ⟨((Homeomorph.refl _).prodCongr (Homeomorph.funUnique Unit A).symm).trans f⟩

/-- The Babel cube is homeomorphic to its countable power. -/
theorem nonempty_homeomorph_pi_nat : Nonempty ((ℕ → BabelCube) ≃ₜ BabelCube) := by
  obtain ⟨e⟩ := nonempty_homeomorph_normalForm
  obtain ⟨f⟩ := nonempty_homeomorph_normalForm_of_infinite
    (fun q : ℕ × (Index × ℕ) ↦ Factor q.2.1) fun i ↦
      Set.infinite_of_injective_forall_mem (f := fun m : ℕ ↦ (m, (i, 0)))
        (fun m m' h ↦ by simpa using h) fun m ↦ ⟨Homeomorph.refl (Factor i)⟩
  exact ⟨(Homeomorph.piCongrRight fun _ ↦ e).trans
    ((piCurryHomeomorph (fun p : Index × ℕ ↦ Factor p.1)).trans (f.trans e.symm))⟩

/-- A set determined by finitely many coordinates, through a nonempty set of restrictions, is
homeomorphic to the Babel cube. -/
theorem nonempty_homeomorph_of_cylinder (E : Finset Index) (A : Set (∀ i : E, Factor i.val))
    (hA : A.Nonempty) (V : Set BabelCube) (hV : ∀ x, x ∈ V ↔ (fun i : E ↦ x i.val) ∈ A) :
    Nonempty (V ≃ₜ BabelCube) := by
  obtain ⟨e⟩ := nonempty_homeomorph_cylinder (F := Factor) E A V hV
  obtain ⟨t⟩ := nonempty_homeomorph_tail E
  obtain ⟨g⟩ := nonempty_homeomorph_normalForm
  have : Nonempty A := hA.to_subtype
  obtain ⟨h⟩ := nonempty_homeomorph_prod_finite A
  exact ⟨e.trans (((Homeomorph.refl _).prodCongr (t.trans g.symm)).trans
    ((Homeomorph.prodComm _ _).trans h))⟩

/-- The Babel cube has a basis of open sets homeomorphic to it. -/
theorem exists_open_homeomorph (x : BabelCube) {U : Set BabelCube} (hU : U ∈ 𝓝 x) :
    ∃ V ⊆ U, IsOpen V ∧ x ∈ V ∧ Nonempty (V ≃ₜ BabelCube) := by
  obtain ⟨E, hE⟩ := exists_cylinder_subset (F := Factor) x hU
  refine ⟨cylinder (F := Factor) x E, hE, isOpen_cylinder (F := Factor) x E,
    mem_cylinder (F := Factor) x E, nonempty_homeomorph_of_cylinder E _ ?_ _
      (mem_cylinder_iff (F := Factor) x E)⟩
  exact ⟨fun i ↦ x i.val, (mem_cylinder_iff (F := Factor) x E x).1 (mem_cylinder _ _)⟩

/-- Every nonempty compact open subset of the Babel cube is homeomorphic to it. -/
theorem nonempty_homeomorph_of_isCompact_isOpen {K : Set BabelCube} (hK : IsCompact K)
    (ho : IsOpen K) (hne : K.Nonempty) : Nonempty (K ≃ₜ BabelCube) := by
  obtain ⟨E, hE⟩ := exists_finset_of_isCompact_isOpen (F := Factor) hK ho
  refine nonempty_homeomorph_of_cylinder E ((fun y (i : E) ↦ y i.val) '' K) (hne.image _) K
    fun z ↦ ⟨fun hz ↦ ⟨z, hz, rfl⟩, ?_⟩
  rintro ⟨y, hy, hyz⟩
  exact hE y hy z fun i hi ↦ (congrFun hyz ⟨i, hi⟩).symm

end BabelCube

/-! ### The connected Babel cube -/

namespace ConnectedBabelCube

open BabelCube

/-- Different connected classes have non-homeomorphic factors. -/
theorem eq_of_homeomorph {i j : ConnectedIndex} (h : Nonempty (Factor i.val ≃ₜ Factor j.val)) :
    i = j :=
  Subtype.ext (BabelCube.eq_of_homeomorph h)

/-- Every nonempty connected finite T₀ space is homeomorphic to a connected factor. -/
theorem exists_homeomorph (Y : Type*) [TopologicalSpace Y] [T0Space Y] [Finite Y]
    [ConnectedSpace Y] :
    ∃ i : ConnectedIndex, Nonempty (Y ≃ₜ Factor i.val) := by
  obtain ⟨i, ⟨e⟩⟩ := BabelCube.exists_homeomorph Y
  exact ⟨⟨i, connectedSpace_of_homeomorph e⟩, ⟨e⟩⟩

/-- The product of a connected factor with a chain is homeomorphic to a connected factor. -/
theorem exists_homeomorph_prod_chain (i : ConnectedIndex) (n : ℕ) :
    ∃ j : ConnectedIndex, Nonempty (Factor j.val ≃ₜ Factor i.val × Chain n) := by
  obtain ⟨j, ⟨e⟩⟩ := exists_homeomorph (Factor i.val × Chain n)
  exact ⟨j, ⟨e.symm⟩⟩

/-- The normal form of the connected Babel cube: every connected class occurs countably
infinitely often. -/
def NormalForm : Type := ∀ p : ConnectedIndex × ℕ, Factor p.1.val

instance : TopologicalSpace NormalForm := Pi.topologicalSpace

/-- A countable product of nonempty connected finite T₀ spaces in which every connected class
occurs infinitely often is homeomorphic to the normal form. -/
theorem nonempty_homeomorph_normalForm_of_infinite {K : Type} [Countable K] (Y : K → Type)
    [∀ k, TopologicalSpace (Y k)] [∀ k, T0Space (Y k)] [∀ k, Finite (Y k)]
    [∀ k, ConnectedSpace (Y k)]
    (h : ∀ i : ConnectedIndex, {k | Nonempty (Y k ≃ₜ Factor i.val)}.Infinite) :
    Nonempty ((∀ k, Y k) ≃ₜ NormalForm) :=
  nonempty_homeomorph_pi_prod (F := fun i : ConnectedIndex ↦ Factor i.val)
    (fun _ _ ↦ eq_of_homeomorph) Y (fun k ↦ exists_homeomorph (Y k)) h

/-- The product of the connected factors outside a finite set of classes is homeomorphic to the
normal form. -/
theorem nonempty_homeomorph_tail (E : Finset ConnectedIndex) :
    Nonempty ((∀ i : {i : ConnectedIndex // i ∉ E}, Factor i.val.val) ≃ₜ NormalForm) :=
  nonempty_homeomorph_pi_prod_tail (F := fun i : ConnectedIndex ↦ Factor i.val)
    (fun _ _ ↦ eq_of_homeomorph) exists_homeomorph_prod_chain
    (fun n ↦ exists_homeomorph (Chain n)) E

/-- The connected Babel cube is homeomorphic to its normal form. -/
theorem nonempty_homeomorph_normalForm : Nonempty (ConnectedBabelCube ≃ₜ NormalForm) := by
  obtain ⟨f⟩ := nonempty_homeomorph_tail ∅
  exact ⟨(Homeomorph.piCongrLeft (Y := fun i : ConnectedIndex ↦ Factor i.val)
    (Equiv.subtypeUnivEquiv fun i ↦ Finset.notMem_empty i)).symm.trans f⟩

/-- The normal form absorbs a countable product of nonempty connected finite T₀ spaces. -/
theorem nonempty_homeomorph_normalForm_prod {K : Type} [Countable K] (Y : K → Type)
    [∀ k, TopologicalSpace (Y k)] [∀ k, T0Space (Y k)] [∀ k, Finite (Y k)]
    [∀ k, ConnectedSpace (Y k)] :
    Nonempty ((NormalForm × ∀ k, Y k) ≃ₜ NormalForm) :=
  nonempty_homeomorph_pi_prod_prod (F := fun i : ConnectedIndex ↦ Factor i.val)
    (fun _ _ ↦ eq_of_homeomorph) Y fun k ↦ exists_homeomorph (Y k)

/-- The connected Babel cube absorbs a countable product of nonempty connected finite T₀
spaces. -/
theorem nonempty_homeomorph_prod {K : Type} [Countable K] (Y : K → Type)
    [∀ k, TopologicalSpace (Y k)] [∀ k, T0Space (Y k)] [∀ k, Finite (Y k)]
    [∀ k, ConnectedSpace (Y k)] :
    Nonempty ((ConnectedBabelCube × ∀ k, Y k) ≃ₜ ConnectedBabelCube) := by
  obtain ⟨e⟩ := nonempty_homeomorph_normalForm
  obtain ⟨f⟩ := nonempty_homeomorph_normalForm_prod Y
  exact ⟨(e.prodCongr (.refl _)).trans (f.trans e.symm)⟩

/-- The connected Babel cube absorbs a nonempty connected finite T₀ space. -/
theorem nonempty_homeomorph_prod_finite (A : Type) [TopologicalSpace A] [T0Space A] [Finite A]
    [ConnectedSpace A] : Nonempty ((ConnectedBabelCube × A) ≃ₜ ConnectedBabelCube) := by
  obtain ⟨f⟩ := nonempty_homeomorph_prod fun _ : Unit ↦ A
  exact ⟨((Homeomorph.refl _).prodCongr (Homeomorph.funUnique Unit A).symm).trans f⟩

/-- The connected Babel cube is homeomorphic to its countable power. -/
theorem nonempty_homeomorph_pi_nat :
    Nonempty ((ℕ → ConnectedBabelCube) ≃ₜ ConnectedBabelCube) := by
  obtain ⟨e⟩ := nonempty_homeomorph_normalForm
  obtain ⟨f⟩ := nonempty_homeomorph_normalForm_of_infinite
    (fun q : ℕ × (ConnectedIndex × ℕ) ↦ Factor q.2.1.val) fun i ↦
      Set.infinite_of_injective_forall_mem (f := fun m : ℕ ↦ (m, (i, 0)))
        (fun m m' h ↦ by simpa using h) fun m ↦ ⟨Homeomorph.refl (Factor i.val)⟩
  exact ⟨(Homeomorph.piCongrRight fun _ ↦ e).trans
    ((piCurryHomeomorph (fun p : ConnectedIndex × ℕ ↦ Factor p.1.val)).trans (f.trans e.symm))⟩

/-- A set determined by finitely many coordinates, through a nonempty connected set of
restrictions, is homeomorphic to the connected Babel cube. -/
theorem nonempty_homeomorph_of_cylinder (E : Finset ConnectedIndex)
    (A : Set (∀ i : E, Factor i.val.val)) (hA : IsConnected A) (V : Set ConnectedBabelCube)
    (hV : ∀ x, x ∈ V ↔ (fun i : E ↦ x i.val) ∈ A) : Nonempty (V ≃ₜ ConnectedBabelCube) := by
  obtain ⟨e⟩ := nonempty_homeomorph_cylinder (F := fun i : ConnectedIndex ↦ Factor i.val) E A V hV
  obtain ⟨t⟩ := nonempty_homeomorph_tail E
  obtain ⟨g⟩ := nonempty_homeomorph_normalForm
  have : ConnectedSpace A := isConnected_iff_connectedSpace.1 hA
  obtain ⟨h⟩ := nonempty_homeomorph_prod_finite A
  exact ⟨e.trans (((Homeomorph.refl _).prodCongr (t.trans g.symm)).trans
    ((Homeomorph.prodComm _ _).trans h))⟩

/-- The connected Babel cube has a basis of open sets homeomorphic to it. -/
theorem exists_open_homeomorph (x : ConnectedBabelCube) {U : Set ConnectedBabelCube}
    (hU : U ∈ 𝓝 x) : ∃ V ⊆ U, IsOpen V ∧ x ∈ V ∧ Nonempty (V ≃ₜ ConnectedBabelCube) := by
  let F := fun i : ConnectedIndex ↦ Factor i.val
  obtain ⟨E, hE⟩ := exists_cylinder_subset (F := F) x hU
  refine ⟨cylinder (F := F) x E, hE, isOpen_cylinder (F := F) x E, mem_cylinder (F := F) x E,
    nonempty_homeomorph_of_cylinder E _ ?_ _ (mem_cylinder_iff (F := F) x E)⟩
  refine ⟨⟨fun i ↦ x i.val, (mem_cylinder_iff (F := F) x E x).1 (mem_cylinder _ _)⟩,
    isPreconnected_univ_pi fun i ↦ (isPathConnected_nhdsKer _).isConnected.isPreconnected⟩

end ConnectedBabelCube

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.BabelCubeFull
section _Consolidated_005

/-!
# The products of all nonempty finite spaces

`FullBabelCube` is the product of one copy of each nonempty finite topological space, one for
each homeomorphism class, and `FullConnectedBabelCube` the product over the classes of connected
spaces. Writing `I` for the indiscrete space `ℕ → WithTopology Bool ⊤`:

* `FullBabelCube.nonempty_homeomorph_prod`: `FullBabelCube` is homeomorphic to `BabelCube × I`;
* `FullConnectedBabelCube.nonempty_homeomorph_prod`: `FullConnectedBabelCube` is homeomorphic to
  `ConnectedBabelCube × I`.

Every inseparability class of the product is a product of inseparability classes of the factors,
and infinitely many factors are indiscrete with at least two points, so every class has the
cardinality of the continuum and the product splits as its Kolmogorov quotient times `I`. The
Kolmogorov quotient is the product of the Kolmogorov quotients of the factors, a countable product
of nonempty finite T₀ spaces in which every class occurs infinitely often (the quotient of
`T × J` is `T` for every indiscrete `J`), hence the (connected) Babel cube.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Function

namespace TopologyByExample

namespace FullBabelCube

/-! ### Codes for all nonempty finite spaces -/

/-- A code for a nonempty finite topological space: a natural number `n` and a topology on
`Fin (n + 1)`. -/
def FullCode : Type := Σ n : ℕ, TopologicalSpace (Fin (n + 1))

/-- The space described by a code. -/
def FullCode.Space (c : FullCode) : Type := Fin (c.1 + 1)

instance (c : FullCode) : TopologicalSpace c.Space := c.2
instance (c : FullCode) : Fintype c.Space := inferInstanceAs (Fintype (Fin _))
instance (c : FullCode) : Nonempty c.Space := inferInstanceAs (Nonempty (Fin _))

instance : Countable FullCode :=
  inferInstanceAs (Countable (Σ n : ℕ, TopologicalSpace (Fin (n + 1))))

/-- Codes are equivalent when their spaces are homeomorphic. -/
instance setoid : Setoid FullCode where
  r c d := Nonempty (c.Space ≃ₜ d.Space)
  iseqv := ⟨fun _ ↦ ⟨.refl _⟩, fun ⟨e⟩ ↦ ⟨e.symm⟩, fun ⟨e⟩ ⟨f⟩ ↦ ⟨e.trans f⟩⟩

/-- The homeomorphism classes of nonempty finite topological spaces. -/
def FullIndex : Type := Quotient setoid

instance : Countable FullIndex := inferInstanceAs (Countable (Quotient setoid))

/-- The chosen representative of a homeomorphism class. -/
def FullFactor (i : FullIndex) : Type := (Quotient.out i : FullCode).Space

instance (i : FullIndex) : TopologicalSpace (FullFactor i) :=
  inferInstanceAs (TopologicalSpace (Quotient.out i : FullCode).Space)
instance (i : FullIndex) : Fintype (FullFactor i) :=
  inferInstanceAs (Fintype (Quotient.out i : FullCode).Space)
instance (i : FullIndex) : Finite (FullFactor i) := Finite.of_fintype _
instance (i : FullIndex) : Nonempty (FullFactor i) :=
  inferInstanceAs (Nonempty (Quotient.out i : FullCode).Space)

/-- Every nonempty finite space is homeomorphic to a factor. -/
theorem exists_homeomorph (Y : Type*) [TopologicalSpace Y] [Finite Y] [Nonempty Y] :
    ∃ i : FullIndex, Nonempty (Y ≃ₜ FullFactor i) := by
  have hpos : 0 < Nat.card Y := Nat.card_pos
  let e : Y ≃ Fin (Nat.card Y - 1 + 1) :=
    (Finite.equivFin Y).trans (finCongr (Nat.succ_pred_eq_of_pos hpos).symm)
  let c : FullCode := ⟨Nat.card Y - 1, TopologicalSpace.induced e.symm ‹_›⟩
  let h : c.Space ≃ₜ Y :=
    @Equiv.toHomeomorphOfIsInducing c.Space Y c.2 _ e.symm (@IsInducing.mk _ _ c.2 _ _ rfl)
  let i : FullIndex := Quotient.mk setoid c
  obtain ⟨f⟩ : Quotient.out i ≈ c := Quotient.mk_out c
  exact ⟨i, ⟨h.symm.trans f.symm⟩⟩


/-! ### Generic lemmas -/

section Generic

/-- Homeomorphic spaces have homeomorphic separation quotients. -/
def separationQuotientCongr {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) : SeparationQuotient X ≃ₜ SeparationQuotient Y where
  toFun := SeparationQuotient.lift (SeparationQuotient.mk ∘ e) fun _ _ h ↦
    SeparationQuotient.mk_eq_mk.2 (h.map e.continuous)
  invFun := SeparationQuotient.lift (SeparationQuotient.mk ∘ e.symm) fun _ _ h ↦
    SeparationQuotient.mk_eq_mk.2 (h.map e.symm.continuous)
  left_inv c := by
    obtain ⟨x, rfl⟩ := SeparationQuotient.surjective_mk c
    simp
  right_inv c := by
    obtain ⟨x, rfl⟩ := SeparationQuotient.surjective_mk c
    simp
  continuous_toFun := SeparationQuotient.continuous_lift
    (SeparationQuotient.continuous_mk.comp e.continuous)
  continuous_invFun := SeparationQuotient.continuous_lift
    (SeparationQuotient.continuous_mk.comp e.symm.continuous)

/-- Any two points of an indiscrete space are inseparable. -/
theorem inseparable_of_indiscreteTopology {J : Type*} [TopologicalSpace J] [IndiscreteTopology J]
    (a b : J) : Inseparable a b :=
  SeparationQuotient.mk_eq_mk.1 (Subsingleton.elim _ _)

/-- The separation quotient of the product of a T₀ space with a nonempty indiscrete space is
homeomorphic to the T₀ space. -/
def separationQuotientProdIndiscrete (T J : Type*) [TopologicalSpace T] [T0Space T]
    [TopologicalSpace J] [IndiscreteTopology J] [Nonempty J] :
    SeparationQuotient (T × J) ≃ₜ T :=
  letI : Unique (SeparationQuotient J) := uniqueOfSubsingleton (Classical.arbitrary _)
  SeparationQuotient.prodHomeomorph.trans
    ((SeparationQuotient.homeomorphOfT0Space.symm.prodCongr (.refl _)).trans
      (Homeomorph.prodUnique _ _))

/-- In a space homeomorphic to an indiscrete space, the inseparability class of every point is
the whole space. -/
theorem card_inseparable_of_homeomorph {J Y : Type*} [TopologicalSpace J] [IndiscreteTopology J]
    [TopologicalSpace Y] (e : J ≃ₜ Y) (a : Y) : Nat.card {b // Inseparable a b} = Nat.card J := by
  have h : ∀ b, Inseparable a b := fun b ↦ by
    rw [← e.symm.isInducing.inseparable_iff]
    exact inseparable_of_indiscreteTopology _ _
  rw [Nat.card_congr (Equiv.subtypeUnivEquiv h), Nat.card_congr e.toEquiv]

/-- The inseparability class of a point of a product is the product of the classes of its
coordinates. -/
def inseparableSubtypePiEquiv {ι : Type*} {Z : ι → Type*} [∀ i, TopologicalSpace (Z i)]
    (x : ∀ i, Z i) : {y // Inseparable x y} ≃ ∀ i, {b // Inseparable (x i) b} :=
  (Equiv.subtypeEquivRight fun _ ↦ inseparable_pi).trans Equiv.subtypePiEquivPi

/-- The countable power of the two-point indiscrete space has the cardinality of the
continuum. -/
theorem mk_pi_nat_indiscretePair :
    Cardinal.mk (ℕ → WithTopology Bool ⊤) = Cardinal.continuum := by
  have : Cardinal.mk (ℕ → WithTopology Bool ⊤) = Cardinal.mk (ℕ → Bool) :=
    Cardinal.mk_congr (Equiv.arrowCongr (.refl ℕ) (WithTopology.equiv Bool ⊤))
  rw [this, ← Cardinal.power_def, Cardinal.mk_bool, Cardinal.mk_nat, Cardinal.two_power_aleph0]

variable {ι : Type} [Countable ι] {Z : ι → Type} [∀ i, TopologicalSpace (Z i)]
  [∀ i, Finite (Z i)]

/-- In a countable product of finite spaces in which infinitely many factors have only
inseparability classes with at least two points, every inseparability class has the cardinality
of the continuum. -/
theorem mk_inseparable_pi
    (hbig : {i | ∀ a : Z i, 2 ≤ Nat.card {b // Inseparable a b}}.Infinite) (x : ∀ i, Z i) :
    Cardinal.mk {y // Inseparable x y} = Cardinal.continuum := by
  rw [Cardinal.mk_congr (inseparableSubtypePiEquiv x)]
  have : ∀ i, Nonempty {b // Inseparable (x i) b} := fun i ↦ ⟨⟨x i, .refl _⟩⟩
  have hsub : {i | ∀ a : Z i, 2 ≤ Nat.card {b // Inseparable a b}} ⊆
      {i | 2 ≤ Nat.card {b // Inseparable (x i) b}} := fun i hi ↦ hi (x i)
  exact BabelCube.mk_pi_eq_continuum (Z := fun i ↦ {b // Inseparable (x i) b}) (hbig.mono hsub)

/-- A countable product of finite spaces in which infinitely many factors have only
inseparability classes with at least two points is homeomorphic to the product of the separation
quotients of the factors times the indiscrete space `ℕ → WithTopology Bool ⊤`. -/
theorem nonempty_homeomorph_pi_prod_indiscrete
    (hbig : {i | ∀ a : Z i, 2 ≤ Nat.card {b // Inseparable a b}}.Infinite) :
    Nonempty ((∀ i, Z i) ≃ₜ
      (∀ i, SeparationQuotient (Z i)) × (ℕ → WithTopology Bool ⊤)) := by
  obtain ⟨e⟩ := SeparationQuotient.nonempty_homeomorph_prod_of_lift_mk_eq (X := ∀ i, Z i)
    (K := ℕ → WithTopology Bool ⊤) fun x ↦ by
      simp only [Cardinal.lift_id, mk_inseparable_pi hbig, mk_pi_nat_indiscretePair]
  exact ⟨e.trans (SeparationQuotient.piHomeomorph.prodCongr (.refl _))⟩

end Generic

end FullBabelCube

open BabelCube FullBabelCube

/-- The product of one copy of each nonempty finite space. -/
def FullBabelCube : Type := ∀ i : FullIndex, FullFactor i

instance : TopologicalSpace FullBabelCube := Pi.topologicalSpace

/-- The classes of nonempty connected finite spaces. -/
abbrev FullBabelCube.FullConnectedIndex : Type := {i : FullIndex // ConnectedSpace (FullFactor i)}

instance (i : FullConnectedIndex) : ConnectedSpace (FullFactor i.val) := i.property

/-- The product of one copy of each nonempty connected finite space. -/
def FullConnectedBabelCube : Type := ∀ i : FullConnectedIndex, FullFactor i.val

instance : TopologicalSpace FullConnectedBabelCube := Pi.topologicalSpace

namespace FullBabelCube

/-- The indiscrete space with `n + 1` points. -/
abbrev Indiscrete (n : ℕ) : Type := WithTopology (Fin (n + 1)) ⊤

/-- The indiscrete space `Indiscrete n` has `n + 1` points. -/
theorem card_indiscrete (n : ℕ) : Nat.card (Indiscrete n) = n + 1 := by
  rw [Nat.card_congr (WithTopology.equiv (Fin (n + 1)) ⊤), Nat.card_fin]

/-- For each `n` a factor homeomorphic to the indiscrete space with `n + 2` points. -/
theorem exists_indiscrete (n : ℕ) :
    ∃ j : FullIndex, Nonempty (Indiscrete (n + 1) ≃ₜ FullFactor j) :=
  exists_homeomorph _

/-- The factors homeomorphic to `Indiscrete (n + 1)`, for the various `n`, are pairwise
different, and their inseparability classes have at least two points. -/
theorem indiscrete_index_spec :
    ∃ j : ℕ → FullIndex, Injective j ∧ (∀ n, Nonempty (Indiscrete (n + 1) ≃ₜ FullFactor (j n))) ∧
      ∀ n (a : FullFactor (j n)), 2 ≤ Nat.card {b // Inseparable a b} := by
  choose j hj using exists_indiscrete
  refine ⟨j, fun m n hmn ↦ ?_, hj, fun n a ↦ ?_⟩
  · have hm := Nat.card_congr (hj m).some.toEquiv
    have hn := Nat.card_congr (hj n).some.toEquiv
    rw [hmn, ← hn, card_indiscrete, card_indiscrete] at hm
    omega
  · rw [card_inseparable_of_homeomorph (hj n).some, card_indiscrete]
    omega

/-- For each class `i` of finite T₀ spaces, the factors whose separation quotient is homeomorphic
to `Factor i` form an infinite set: `Factor i × Indiscrete n` is one, for every `n`. -/
theorem exists_prod_indiscrete_index (i : Index) :
    ∃ j : ℕ → FullIndex, Injective j ∧
      ∀ n, Nonempty (Factor i × Indiscrete n ≃ₜ FullFactor (j n)) := by
  choose j hj using fun n ↦ exists_homeomorph (Factor i × Indiscrete n)
  refine ⟨j, fun m n hmn ↦ ?_, hj⟩
  have hm := Nat.card_congr (hj m).some.toEquiv
  have hn := Nat.card_congr (hj n).some.toEquiv
  rw [hmn, ← hn, Nat.card_prod, Nat.card_prod, card_indiscrete, card_indiscrete] at hm
  have hpos : 0 < Nat.card (Factor i) := Nat.card_pos
  have := Nat.eq_of_mul_eq_mul_left hpos hm
  omega

/-- The separation quotient of a factor homeomorphic to `T × Indiscrete n`, `T` T₀, is
homeomorphic to `T`. -/
theorem nonempty_separationQuotient_homeomorph {T Y : Type*} [TopologicalSpace T] [T0Space T]
    [TopologicalSpace Y] {n : ℕ} (e : T × Indiscrete n ≃ₜ Y) :
    Nonempty (SeparationQuotient Y ≃ₜ T) :=
  ⟨(separationQuotientCongr e).symm.trans (separationQuotientProdIndiscrete T (Indiscrete n))⟩

/-- The product of all nonempty finite spaces is homeomorphic to the Babel cube times the
indiscrete space `ℕ → WithTopology Bool ⊤`. -/
theorem nonempty_homeomorph_prod :
    Nonempty (FullBabelCube ≃ₜ BabelCube × (ℕ → WithTopology Bool ⊤)) := by
  obtain ⟨j, hj, -, hbig⟩ := indiscrete_index_spec
  obtain ⟨e⟩ := nonempty_homeomorph_pi_prod_indiscrete (Z := FullFactor)
    (Set.infinite_of_injective_forall_mem hj hbig)
  obtain ⟨f⟩ := BabelCube.nonempty_homeomorph_normalForm_of_infinite
    (fun k : FullIndex ↦ SeparationQuotient (FullFactor k)) fun i ↦ by
      obtain ⟨j', hj', hj'e⟩ := exists_prod_indiscrete_index i
      exact Set.infinite_of_injective_forall_mem hj' fun n ↦
        nonempty_separationQuotient_homeomorph (hj'e n).some
  obtain ⟨g⟩ := BabelCube.nonempty_homeomorph_normalForm
  exact ⟨e.trans ((f.trans g.symm).prodCongr (.refl _))⟩

/-- The Babel cube times the indiscrete space `ℕ → WithTopology Bool ⊤` is coherent: it is a
product of finite spaces. -/
theorem coherentSpace_prod : CoherentSpace (BabelCube × (ℕ → WithTopology Bool ⊤)) :=
  have : CoherentSpace FullBabelCube := coherentSpace_pi_of_finite (Z := FullFactor)
  (Homeomorph.coherentSpace_iff nonempty_homeomorph_prod.some).1 this

end FullBabelCube

namespace FullConnectedBabelCube

/-- The product of all nonempty connected finite spaces is homeomorphic to the connected Babel
cube times the indiscrete space `ℕ → WithTopology Bool ⊤`. -/
theorem nonempty_homeomorph_prod :
    Nonempty (FullConnectedBabelCube ≃ₜ ConnectedBabelCube × (ℕ → WithTopology Bool ⊤)) := by
  obtain ⟨j, hj, hje, hbig⟩ := indiscrete_index_spec
  let jc : ℕ → FullConnectedIndex := fun n ↦
    ⟨j n, connectedSpace_of_homeomorph (hje n).some⟩
  obtain ⟨e⟩ := nonempty_homeomorph_pi_prod_indiscrete
    (Z := fun k : FullConnectedIndex ↦ FullFactor k.val)
    (Set.infinite_of_injective_forall_mem (f := jc)
      (fun m n h ↦ hj (congrArg Subtype.val h)) fun n ↦ hbig n)
  obtain ⟨f⟩ := ConnectedBabelCube.nonempty_homeomorph_normalForm_of_infinite
    (fun k : FullConnectedIndex ↦ SeparationQuotient (FullFactor k.val)) fun i ↦ by
      obtain ⟨j', hj', hj'e⟩ := exists_prod_indiscrete_index i.val
      let jc' : ℕ → FullConnectedIndex := fun n ↦
        ⟨j' n, connectedSpace_of_homeomorph (hj'e n).some⟩
      exact Set.infinite_of_injective_forall_mem (f := jc')
        (fun m n h ↦ hj' (congrArg Subtype.val h)) fun n ↦
          nonempty_separationQuotient_homeomorph (hj'e n).some
  obtain ⟨g⟩ := ConnectedBabelCube.nonempty_homeomorph_normalForm
  exact ⟨e.trans ((f.trans g.symm).prodCongr (.refl _))⟩

/-- The connected Babel cube times the indiscrete space `ℕ → WithTopology Bool ⊤` is coherent:
it is a product of finite spaces. -/
theorem coherentSpace_prod : CoherentSpace (ConnectedBabelCube × (ℕ → WithTopology Bool ⊤)) :=
  have : CoherentSpace FullConnectedBabelCube :=
    coherentSpace_pi_of_finite (Z := fun k : FullConnectedIndex ↦ FullFactor k.val)
  (Homeomorph.coherentSpace_iff nonempty_homeomorph_prod.some).1 this

end FullConnectedBabelCube

end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.BabelCubeProperties
section _Consolidated_006

/-!
# More properties of the Babel cubes

Further values of `TopologyByExample.BabelCube` and `TopologyByExample.ConnectedBabelCube`, the
products of one copy of each nonempty (connected) finite T₀ space.

## The values

* both are coherent (`coherentSpace`) and Baire, hence of the second category in themselves
  (`baireSpace`, `not_isMeagre_univ`): general facts about products of finite spaces
  (`TopologyByExample.coherentSpace_pi_of_finite`, `TopologyByExample.baireSpace_pi_of_finite`);
* both are sober, quasi-sober and spectral (`soberSpace`, `quasiSober`, `spectralSpace`):
  products of finite T₀ spaces;
* neither is semiregular nor extremally disconnected (`not_semiregularSpace`,
  `not_extremallyDisconnected`): the pseudocircle is a factor;
* neither has a countable dispersion set (`not_hasCountableDispersionSet`): the Sierpiński space
  is a factor and the products are uncountable;
* a point is a T_D point (its singleton is locally closed) exactly when all but finitely many of
  its coordinates are closed points of their factors (`isLocallyClosed_singleton_iff`); infinitely
  many factors are not T₁, so neither cube is T_D (`not_tdSpace`), homogeneous
  (`not_homogeneousSpace`), countable dense homogeneous (`not_countableDenseHomogeneousSpace`) or a
  door space (`not_doorSpace`);
* neither is scattered (`not_scatteredSpace`): no point is isolated;
* neither is rigid nor has the fixed-point property (`not_rigidSpace`,
  `not_fixedPointProperty`): the pseudocircle has a fixed-point-free self-homeomorphism;
* neither is biconnected (`not_biconnectedSpace`): the connected cube has two disjoint
  specialisation pairs;
* the connected cube is arc connected and locally arc connected (`arcConnectedSpace`,
  `locallyArcConnectedSpace`), and two of its points are joined by an embedded arc exactly when
  neither lies in the closure of the other (`exists_isEmbedding_path_iff`).

## Results

* `BabelCube.not_semiregularSpace_pi`, `BabelCube.not_extremallyDisconnected_pi`,
  `BabelCube.not_hasCountableDispersionSet_pi`: obstructions coming from one factor;
* `BabelCube.isLocallyClosed_singleton_pi_iff`: the T_D points of a product of finite T₀ spaces;
* `BabelCube.exists_path_pi_gadgets`, `BabelCube.exists_injective_path_pi`,
  `BabelCube.exists_isEmbedding_path_pi`: paths in a product with infinitely many factors that
  have a generic point and at least three closed points (such as `Lam k`) and infinitely many that
  have a point in the closure of every point and at least three open points (such as `Fan k`).
  The first factors control the path near its ends, the second separate the interior points.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Function unitInterval

namespace TopologyByExample

namespace BabelCube

/-! ### Extremal disconnectedness -/

section Extremal

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The pseudocircle is not extremally disconnected: the closure of `{b₀}` is `{a₀, a₁, b₀}`,
which is not open. -/
theorem not_extremallyDisconnected_pseudocircle : ¬ExtremallyDisconnected Pseudocircle := by
  intro h
  have ho := h.open_closure {Pseudocircle.b₀}
    (Pseudocircle.isOpen_iff.2 fun x y hxy hx ↦ by revert x y; decide)
  rw [Topology.IsUpperSet.closure_eq_lowerClosure, Pseudocircle.isOpen_iff] at ho
  have hb : Pseudocircle.b₁ ∈ (lowerClosure ({Pseudocircle.b₀} : Set Pseudocircle) : Set _) :=
    ho (show Pseudocircle.a₀ ≤ Pseudocircle.b₁ by decide)
      (mem_lowerClosure.2 ⟨Pseudocircle.b₀, rfl, by decide⟩)
  obtain ⟨z, hz, hle⟩ := mem_lowerClosure.1 hb
  rw [mem_singleton_iff] at hz
  subst hz
  exact absurd hle (by decide)

/-- A product of nonempty spaces with a factor that is not extremally disconnected is not
extremally disconnected: the product splits as that factor times a nonempty space. -/
theorem not_extremallyDisconnected_pi {ι : Type*} {Z : ι → Type*} [∀ i, TopologicalSpace (Z i)]
    [∀ i, Nonempty (Z i)] (j : ι) (h : ¬ExtremallyDisconnected (Z j)) :
    ¬ExtremallyDisconnected (∀ i, Z i) := fun hX ↦ by
  classical
  have := (Homeomorph.extremallyDisconnected_iff (Homeomorph.piSplitAt j Z)).1 hX
  exact h (extremallyDisconnected_of_prod_left (Y := ∀ i : {i // i ≠ j}, Z i))

end Extremal

/-! ### Semiregularity -/

section Semiregular

variable {ι : Type*} {Z : ι → Type*} [∀ i, TopologicalSpace (Z i)] [∀ i, Nonempty (Z i)]

/-- If some factor has a point `a` all of whose neighbourhoods are dense, and a neighbourhood of
`a` other than the whole factor, then the product is not semiregular. -/
theorem not_semiregularSpace_pi (j : ι) {a : Z j} (hd : ∀ s ∈ 𝓝 a, Dense s) {U : Set (Z j)}
    (hU : U ∈ 𝓝 a) (hne : U ≠ univ) : ¬SemiregularSpace (∀ i, Z i) := by
  classical
  intro h
  let x : ∀ i, Z i := update (fun _ ↦ Classical.arbitrary _) j a
  have hxj : x j = a := update_self _ _ _
  have hS : eval j ⁻¹' U ∈ 𝓝 x := (continuous_apply j).continuousAt.preimage_mem_nhds (hxj ▸ hU)
  obtain ⟨W, hW, hxW, hWS⟩ := h.isTopologicalBasis.mem_nhds_iff.1 hS
  have hW' : interior (closure W) = W := hW
  have hWo : IsOpen W := hW' ▸ isOpen_interior
  have hWn := hWo.mem_nhds hxW
  rw [nhds_pi, Filter.mem_pi] at hWn
  obtain ⟨s₀, hs₀, t, ht, hIW⟩ := hWn
  obtain ⟨b, hb⟩ : ∃ b, b ∉ U := by
    by_contra! hall
    exact hne (eq_univ_of_forall hall)
  let y := update x j b
  have hV : IsOpen ((s₀ \ {j}).pi fun i ↦ interior (t i)) :=
    isOpen_set_pi (hs₀.sdiff) fun _ _ ↦ isOpen_interior
  have hyV : y ∈ (s₀ \ {j}).pi fun i ↦ interior (t i) := fun i hi ↦ by
    have hij : i ≠ j := hi.2
    change update x j b i ∈ interior (t i)
    rw [update_of_ne hij]
    exact mem_interior_iff_mem_nhds.2 (ht i)
  have hVW : ((s₀ \ {j}).pi fun i ↦ interior (t i)) ⊆ closure W := by
    refine Subset.trans ?_ (closure_mono hIW)
    rw [closure_pi_set]
    intro z hz i hi
    by_cases hij : i = j
    · subst hij
      change z i ∈ closure (t i)
      rw [(hd _ (hxj ▸ ht i)).closure_eq]
      exact mem_univ _
    · exact subset_closure (interior_subset (hz i ⟨hi, hij⟩))
  have hyW : y ∈ W := hW' ▸ interior_maximal hVW hV hyV
  have := hWS hyW
  simp only [mem_preimage, eval, y, update_self] at this
  exact hb this

end Semiregular

/-! ### Countable dispersion sets -/

section Dispersion

variable {ι : Type*} {Z : ι → Type*} [∀ i, TopologicalSpace (Z i)]

/-- An uncountable product with a finite factor that has two distinct points `a ⤳ b` has no
countable dispersion set: changing that coordinate only, the projection forgetting it has
uncountable range, and outside a countable set a Sierpiński pair of points remains. -/
theorem not_hasCountableDispersionSet_pi (j : ι) [Finite (Z j)] {a b : Z j} (hab : a ≠ b)
    (hspec : a ⤳ b) (hunc : ¬Countable (∀ i, Z i)) :
    ¬HasCountableDispersionSet (∀ i, Z i) := by
  classical
  rintro ⟨D, hD, htd⟩
  let f : (∀ i, Z i) → (∀ i, Z i) := fun w ↦ update w j a
  have hrange : ¬(range f).Countable := by
    intro hc
    have : Countable (range f) := hc.to_subtype
    refine hunc (Function.Injective.countable (f := fun w ↦ ((⟨f w, w, rfl⟩ : range f), w j)) ?_)
    intro w w' hww
    simp only [Prod.mk.injEq] at hww
    funext i
    by_cases hij : i = j
    · subst hij
      exact hww.2
    · have := congrFun (congrArg Subtype.val hww.1) i
      simpa [f, update_of_ne hij] using this
  obtain ⟨r, ⟨w, rfl⟩, hr⟩ : (range f \ f '' D).Nonempty := by
    by_contra h
    rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at h
    exact hrange ((hD.image f).mono h)
  have hff : f (f w) = f w := update_idem _ _ _
  let r' := update (f w) j b
  have hfr' : f r' = f w := by simp only [f, r', update_idem]
  have h1 : f w ∉ D := fun h ↦ hr ⟨f w, h, hff⟩
  have h2 : r' ∉ D := fun h ↦ hr ⟨r', h, hfr'⟩
  have hspec' : f w ⤳ r' := by
    refine specializes_pi.2 fun i ↦ ?_
    by_cases hij : i = j
    · subst hij
      simpa [f, r'] using hspec
    · simp only [r', update_of_ne hij]
      rfl
  have hpre : IsPreconnected ({f w, r'} : Set (∀ i, Z i)) :=
    isPreconnected_singleton.subset_closure (singleton_subset_iff.2 (mem_insert _ _))
      (insert_subset_iff.2 ⟨subset_closure rfl, singleton_subset_iff.2
        (specializes_iff_mem_closure.1 hspec')⟩)
  have hsub : ({f w, r'} : Set (∀ i, Z i)) ⊆ Dᶜ :=
    insert_subset_iff.2 ⟨h1, singleton_subset_iff.2 h2⟩
  have heq : f w = r' := htd _ hsub hpre (mem_insert _ _) (mem_insert_of_mem _ rfl)
  have := congrFun heq j
  simp only [f, r', update_self] at this
  exact hab this

end Dispersion

/-- A product of nonempty finite spaces is of the second category in itself. -/
theorem not_isMeagre_univ_pi {ι : Type*} {Z : ι → Type*} [∀ i, TopologicalSpace (Z i)]
    [∀ i, Finite (Z i)] [∀ i, Nonempty (Z i)] : ¬IsMeagre (univ : Set (∀ i, Z i)) := by
  have := baireSpace_pi_of_finite (Z := Z)
  exact not_isMeagre_of_isOpen isOpen_univ univ_nonempty

/-! ### Sobriety and spectrality -/

section Spectral

variable {ι : Type*} {Z : ι → Type*} [∀ i, TopologicalSpace (Z i)] [∀ i, Finite (Z i)]
  [∀ i, T0Space (Z i)]

/-- A product of finite T₀ spaces is sober. -/
theorem soberSpace_pi_of_finite : SoberSpace (∀ i, Z i) :=
  have : ∀ i, SoberSpace (Z i) := fun _ ↦ soberSpace_of_finite_of_t0Space
  soberSpace_pi

/-- A product of finite T₀ spaces is spectral: it is compact and sober, its compact open sets form
a basis, and it is coherent. -/
theorem spectralSpace_pi_of_finite : SpectralSpace (∀ i, Z i) :=
  have := soberSpace_pi_of_finite (Z := Z)
  have := coherentSpace_pi_of_finite (Z := Z)
  have : PrespectralSpace (∀ i, Z i) := prespectralSpace_pi_of_compact
  { inter_isCompact := fun U V hU hUc hV hVc ↦
      CoherentSpace.isCompact_inter U V hUc (IsOpen.isSaturated hU) hVc (IsOpen.isSaturated hV) }

end Spectral

/-! ### Closed points and T_D points of products -/

section TD

variable {ι : Type*} {Z : ι → Type*} [∀ i, TopologicalSpace (Z i)]

/-- If infinitely many coordinates of `x` specialise to a different point, then `{x}` is not
locally closed. -/
theorem not_isLocallyClosed_singleton_pi {x : ∀ i, Z i}
    (hx : {i | ∃ d, x i ⤳ d ∧ d ≠ x i}.Infinite) : ¬IsLocallyClosed ({x} : Set (∀ i, Z i)) := by
  classical
  rintro ⟨U, F, hU, hF, hxUF⟩
  have hx' : x ∈ U ∩ F := hxUF ▸ mem_singleton x
  have hUn := hU.mem_nhds hx'.1
  rw [nhds_pi, Filter.mem_pi] at hUn
  obtain ⟨s₀, hs₀, t, ht, hsub⟩ := hUn
  obtain ⟨j, ⟨d, hd, hne⟩, hjI⟩ := (hx.sdiff hs₀).nonempty
  have hspec : x ⤳ update x j d := specializes_pi.2 fun i ↦ by
    by_cases hij : i = j
    · subst hij
      simpa using hd
    · rw [update_of_ne hij]
  have hy : update x j d ∈ U ∩ F := ⟨hsub fun i hi ↦ by
    rw [update_of_ne (ne_of_mem_of_not_mem hi hjI)]
    exact mem_of_mem_nhds (ht i), hspec.mem_closed hF hx'.2⟩
  rw [← hxUF, mem_singleton_iff] at hy
  have := congrFun hy j
  rw [update_self] at this
  exact hne this

/-- In a product of finite T₀ spaces, if all but finitely many coordinates of `x` are closed
points, then `{x}` is locally closed. -/
theorem isLocallyClosed_singleton_pi [∀ i, Finite (Z i)] [∀ i, T0Space (Z i)] {x : ∀ i, Z i}
    (hx : {i | ∃ d, x i ⤳ d ∧ d ≠ x i}.Finite) : IsLocallyClosed ({x} : Set (∀ i, Z i)) := by
  refine ⟨⋂ i ∈ hx.toFinset, eval i ⁻¹' nhdsKer {x i}, closure {x},
    isOpen_biInter_finset fun i _ ↦ isOpen_nhdsKer.preimage (continuous_apply i),
    isClosed_closure, ?_⟩
  ext y
  constructor
  · rintro rfl
    exact ⟨mem_iInter₂.2 fun i _ ↦ subset_nhdsKer (mem_singleton _), subset_closure rfl⟩
  · rintro ⟨hU, hC⟩
    have hxy := specializes_pi.1 (specializes_iff_mem_closure.2 hC)
    refine funext fun i ↦ ?_
    by_cases hi : i ∈ hx.toFinset
    · have hyx : y i ⤳ x i := mem_nhdsKer_singleton.1 (mem_iInter₂.1 hU i hi)
      exact (hxy i).antisymm hyx |>.eq.symm
    · by_contra hne
      exact hi (hx.mem_toFinset.2 ⟨y i, hxy i, hne⟩)

/-- **The T_D points of a product of finite T₀ spaces**: `{x}` is locally closed exactly when all
but finitely many coordinates of `x` are closed points of their factors. -/
theorem isLocallyClosed_singleton_pi_iff [∀ i, Finite (Z i)] [∀ i, T0Space (Z i)]
    (x : ∀ i, Z i) :
    IsLocallyClosed ({x} : Set (∀ i, Z i)) ↔ {i | ∃ d, x i ⤳ d ∧ d ≠ x i}.Finite :=
  ⟨fun h ↦ by_contra fun h' ↦ not_isLocallyClosed_singleton_pi h' h,
    isLocallyClosed_singleton_pi⟩

/-- A product of nonempty spaces of which infinitely many are not T₁ has a point infinitely many
of whose coordinates specialise to a different point. -/
theorem exists_infinite_specializes_ne [∀ i, Nonempty (Z i)]
    (h : {i | ¬T1Space (Z i)}.Infinite) :
    ∃ x : ∀ i, Z i, {i | ∃ d, x i ⤳ d ∧ d ≠ x i}.Infinite := by
  classical
  have hex : ∀ i ∈ {i | ¬T1Space (Z i)}, ∃ a d : Z i, a ⤳ d ∧ d ≠ a := fun i hi ↦ by
    by_contra! hall
    exact hi (t1Space_iff_specializes_imp_eq.2 fun a d had ↦ (hall a d had).symm)
  let x : ∀ i, Z i := fun i ↦
    if hi : ∃ a d : Z i, a ⤳ d ∧ d ≠ a then hi.choose else Classical.arbitrary _
  refine ⟨x, h.mono fun i hi ↦ ?_⟩
  have hi' := hex i hi
  have hxi : x i = hi'.choose := by simp only [x, dite_eq_left hi']
  rw [mem_ofPred_eq, hxi]
  exact hi'.choose_spec

/-- A product of nonempty finite T₀ spaces has a point all of whose coordinates are closed
points. -/
theorem exists_forall_closed [∀ i, Finite (Z i)] [∀ i, T0Space (Z i)] [∀ i, Nonempty (Z i)] :
    ∃ m : ∀ i, Z i, ∀ i d, m i ⤳ d → d = m i := by
  have h : ∀ i, ∃ a : Z i, IsClosed ({a} : Set (Z i)) := fun i ↦ by
    obtain ⟨a, -, ha⟩ := isClosed_univ.exists_closed_singleton (X := Z i) univ_nonempty
    exact ⟨a, ha⟩
  choose m hm using h
  exact ⟨m, fun i d hd ↦ hd.mem_closed (hm i) rfl⟩

/-- A product of nonempty spaces, infinitely many not T₁, is not T_D. -/
theorem not_tdSpace_pi [∀ i, Nonempty (Z i)] (h : {i | ¬T1Space (Z i)}.Infinite) :
    ¬TDSpace (∀ i, Z i) := fun hT ↦ by
  obtain ⟨x, hx⟩ := exists_infinite_specializes_ne h
  exact not_isLocallyClosed_singleton_pi hx (hT.isLocallyClosed_singleton x)

/-- A product of nonempty finite T₀ spaces, infinitely many not T₁, is not homogeneous: a
homeomorphism maps T_D points to T_D points. -/
theorem not_homogeneousSpace_pi [∀ i, Finite (Z i)] [∀ i, T0Space (Z i)] [∀ i, Nonempty (Z i)]
    (h : {i | ¬T1Space (Z i)}.Infinite) : ¬HomogeneousSpace (∀ i, Z i) := fun hH ↦ by
  obtain ⟨m, hm⟩ := exists_forall_closed (Z := Z)
  obtain ⟨M, hM⟩ := exists_infinite_specializes_ne h
  obtain ⟨e, he⟩ := hH.out m M
  have hm' : IsLocallyClosed ({m} : Set (∀ i, Z i)) :=
    isLocallyClosed_singleton_pi (Set.finite_empty.subset fun i ⟨d, hd, hne⟩ ↦ hne (hm i d hd))
  have hpre : e.symm ⁻¹' {m} = {M} := by
    ext z
    rw [mem_preimage, mem_singleton_iff, mem_singleton_iff, e.symm_apply_eq, he]
  exact not_isLocallyClosed_singleton_pi hM (hpre ▸ hm'.preimage e.symm.continuous)

/-- A countable product of nonempty finite T₀ spaces, infinitely many not T₁, is not countable
dense homogeneous: the points that differ from a point `m` with closed coordinates in finitely
many coordinates form a countable dense set of T_D points, and the points that differ from a
point `M` with infinitely many non-closed coordinates in finitely many coordinates form a
countable dense set without T_D points. -/
theorem not_countableDenseHomogeneousSpace_pi [Countable ι] [∀ i, Finite (Z i)]
    [∀ i, T0Space (Z i)] [∀ i, Nonempty (Z i)] (h : {i | ¬T1Space (Z i)}.Infinite) :
    ¬CountableDenseHomogeneousSpace (∀ i, Z i) := fun hC ↦ by
  classical
  let D : (∀ i, Z i) → Set (∀ i, Z i) := fun w ↦ {y | {i | y i ≠ w i}.Finite}
  have hcount : ∀ w, (D w).Countable := fun w ↦ by
    have : D w ⊆ ⋃ E : Finset ι, range fun g : (∀ i : E, Z i) ↦
        fun i ↦ if hi : i ∈ E then g ⟨i, hi⟩ else w i := fun y hy ↦ by
      refine mem_iUnion.2 ⟨hy.toFinset, fun i ↦ y i.val, funext fun i ↦ ?_⟩
      by_cases hi : i ∈ hy.toFinset
      · simp [hi]
      · simp only [hi, dite_false]
        by_contra hne
        exact hi (hy.mem_toFinset.2 (Ne.symm hne))
    exact (countable_iUnion fun E ↦ (finite_range _).countable).mono this
  have hdense : ∀ w, Dense (D w) := fun w ↦ dense_iff_inter_open.2 fun U hU ⟨z, hz⟩ ↦ by
    have hUn := hU.mem_nhds hz
    rw [nhds_pi, Filter.mem_pi] at hUn
    obtain ⟨s₀, hs₀, t, ht, hsub⟩ := hUn
    refine ⟨fun i ↦ if i ∈ s₀ then z i else w i, hsub fun i hi ↦ ?_, hs₀.subset fun i hi ↦ ?_⟩
    · simp only [hi, ite_true]
      exact mem_of_mem_nhds (ht i)
    · by_contra hiI
      exact hi (by simp [hiI])
  obtain ⟨m, hm⟩ := exists_forall_closed (Z := Z)
  obtain ⟨M, hM⟩ := exists_infinite_specializes_ne h
  obtain ⟨e, he⟩ := hC.out (D m) (D M) (hcount m) (hdense m) (hcount M) (hdense M)
  have hmD : m ∈ D m := by simp [D]
  have hemD : e m ∈ D M := he ▸ mem_image_of_mem e hmD
  have hm' : IsLocallyClosed ({m} : Set (∀ i, Z i)) :=
    isLocallyClosed_singleton_pi (Set.finite_empty.subset fun i ⟨d, hd, hne⟩ ↦ hne (hm i d hd))
  have hpre : e.symm ⁻¹' {m} = {e m} := by
    ext z
    rw [mem_preimage, mem_singleton_iff, mem_singleton_iff, e.symm_apply_eq]
  refine not_isLocallyClosed_singleton_pi ?_ (hpre ▸ hm'.preimage e.symm.continuous)
  refine (hM.sdiff (show {i | e m i ≠ M i}.Finite from hemD)).mono fun i hi ↦ ?_
  obtain ⟨⟨d, hd, hne⟩, hi⟩ := hi
  have hi' : e m i = M i := not_not.1 hi
  exact ⟨d, hi' ▸ hd, hi' ▸ hne⟩

/-- A product of nonempty spaces, infinitely many not T₁, is not a door space: a point with
infinitely many coordinates specialising to a different point is neither open nor closed. -/
theorem not_doorSpace_pi [∀ i, Nonempty (Z i)] (h : {i | ¬T1Space (Z i)}.Infinite) :
    ¬DoorSpace (∀ i, Z i) := fun hD ↦ by
  classical
  obtain ⟨x, hx⟩ := exists_infinite_specializes_ne h
  rcases hD.out {x} with ho | hc
  · exact not_isLocallyClosed_singleton_pi hx ho.isLocallyClosed
  · exact not_isLocallyClosed_singleton_pi hx hc.isLocallyClosed

/-- A product of nonempty spaces, infinitely many with two points or more, is not scattered: no
point is isolated. -/
theorem not_scatteredSpace_pi [∀ i, Nonempty (Z i)] (h : {i | Nontrivial (Z i)}.Infinite) :
    ¬ScatteredSpace (∀ i, Z i) := fun hS ↦ by
  classical
  have hp : Preperfect (univ : Set (∀ i, Z i)) := preperfect_iff_nhds.2 fun x _ U hU ↦ by
    rw [nhds_pi, Filter.mem_pi] at hU
    obtain ⟨s₀, hs₀, t, ht, hsub⟩ := hU
    obtain ⟨j, hj, hjI⟩ := (h.sdiff hs₀).nonempty
    have : Nontrivial (Z j) := hj
    obtain ⟨a, ha⟩ := exists_ne (x j)
    refine ⟨update x j a, ⟨hsub fun i hi ↦ ?_, mem_univ _⟩, fun he ↦ ha ?_⟩
    · rw [update_of_ne (ne_of_mem_of_not_mem hi hjI)]
      exact mem_of_mem_nhds (ht i)
    · simpa using congrFun he j
  exact (univ_nonempty (α := ∀ i, Z i)).ne_empty (hS.eq_empty_of_preperfect _ hp)

/-- A product with a factor carrying two distinct points `A ⤳ B` and another factor with two
distinct points is not biconnected: it contains two disjoint specialisation pairs. -/
theorem not_biconnectedSpace_pi [∀ i, Nonempty (Z i)] {j k : ι} (hjk : j ≠ k)
    {A B : Z j} (hAB : A ⤳ B) (hne : A ≠ B) {C D : Z k} (hCD : C ≠ D) :
    ¬BiconnectedSpace (∀ i, Z i) := by
  classical
  let z : ∀ i, Z i := fun _ ↦ Classical.arbitrary _
  let pt : Z j → Z k → ∀ i, Z i := fun u v ↦ update (update z j u) k v
  have hj : ∀ u v, pt u v j = u := fun u v ↦ by simp [pt, update_of_ne hjk]
  have hk : ∀ u v, pt u v k = v := fun u v ↦ by simp [pt]
  have hspec : ∀ v, pt A v ⤳ pt B v := fun v ↦ specializes_pi.2 fun i ↦ by
    by_cases hik : i = k
    · subst hik
      rw [hk, hk]
    by_cases hij : i = j
    · subst hij
      rw [hj, hj]
      exact hAB
    · simp only [pt, update_of_ne hik, update_of_ne hij]
      rfl
  have h1 : ∀ v v', pt A v ≠ pt B v' := fun v v' h ↦ hne (by simpa [hj] using congrFun h j)
  have h2 : ∀ u u', pt u C ≠ pt u' D := fun u u' h ↦ hCD (by simpa [hk] using congrFun h k)
  refine not_biconnected_of_specialization_pairs (hspec C) (hspec D) ?_
  simp [h1, h2]

/-- A product of nonempty spaces with a factor that has a fixed-point-free self-homeomorphism has
a fixed-point-free self-homeomorphism. -/
theorem exists_homeomorph_pi_ne (j : ι) (τ : Z j ≃ₜ Z j) (hτ : ∀ a, τ a ≠ a) :
    ∃ h : (∀ i, Z i) ≃ₜ ∀ i, Z i, ∀ x, h x ≠ x := by
  classical
  let e := Homeomorph.piSplitAt j Z
  refine ⟨e.trans ((τ.prodCongr (Homeomorph.refl _)).trans e.symm), fun x hx ↦ hτ (x j) ?_⟩
  have := congrArg (fun w ↦ (e w).1) hx
  simpa [e] using this

/-- A product of nonempty spaces with a factor that has a fixed-point-free self-homeomorphism does
not have the fixed-point property. -/
theorem not_fixedPointProperty_pi (j : ι) (τ : Z j ≃ₜ Z j) (hτ : ∀ a, τ a ≠ a) :
    ¬FixedPointProperty (∀ i, Z i) := fun hF ↦ by
  obtain ⟨h, hh⟩ := exists_homeomorph_pi_ne j τ hτ
  obtain ⟨x, hx⟩ := hF.out h h.continuous
  exact hh x hx

/-- A nonempty product of spaces with a factor that has a fixed-point-free self-homeomorphism is
not rigid. -/
theorem not_rigidSpace_pi [Nonempty (∀ i, Z i)] (j : ι) (τ : Z j ≃ₜ Z j)
    (hτ : ∀ a, τ a ≠ a) : ¬RigidSpace (∀ i, Z i) := fun hR ↦ by
  obtain ⟨h, hh⟩ := exists_homeomorph_pi_ne j τ hτ
  obtain ⟨x⟩ := ‹Nonempty (∀ i, Z i)›
  exact hh x (congrArg (fun g : (∀ i, Z i) ≃ₜ ∀ i, Z i ↦ g x) (hR.out h))

end TD

/-! ### The pseudocircle has a fixed-point-free self-homeomorphism -/

/-- The involution of the pseudocircle exchanging `a₀` with `a₁` and `b₀` with `b₁`. -/
def pseudocircleSwap : Pseudocircle → Pseudocircle
  | .a₀ => .a₁
  | .a₁ => .a₀
  | .b₀ => .b₁
  | .b₁ => .b₀

/-- The involution of the pseudocircle exchanging `a₀` with `a₁` and `b₀` with `b₁`, an order
automorphism and so a homeomorphism. -/
def pseudocircleSwapHomeomorph : Pseudocircle ≃ₜ Pseudocircle where
  toFun := pseudocircleSwap
  invFun := pseudocircleSwap
  left_inv x := by cases x <;> rfl
  right_inv x := by cases x <;> rfl
  continuous_toFun := Topology.IsUpperSet.monotone_iff_continuous.1 fun a b h ↦ by
    revert a b
    decide
  continuous_invFun := Topology.IsUpperSet.monotone_iff_continuous.1 fun a b h ↦ by
    revert a b
    decide

/-- The swap of the pseudocircle has no fixed point. -/
theorem pseudocircleSwapHomeomorph_ne (a : Pseudocircle) : pseudocircleSwapHomeomorph a ≠ a := by
  cases a <;> decide

/-- A space homeomorphic to the pseudocircle has a fixed-point-free self-homeomorphism. -/
theorem exists_homeomorph_ne_of_pseudocircle {Y : Type*} [TopologicalSpace Y]
    (e : Pseudocircle ≃ₜ Y) : ∃ τ : Y ≃ₜ Y, ∀ a, τ a ≠ a :=
  ⟨e.symm.trans (pseudocircleSwapHomeomorph.trans e), fun a h ↦
    pseudocircleSwapHomeomorph_ne (e.symm a) (e.injective (by simpa using h))⟩

/-! ### Fans and their duals -/

/-- The fan `Fan k`: a bottom point `none` below the `k` tips `some j`; the open sets are the
upper sets, so the tips are open points and the only open set containing `none` is the whole
space. -/
def Fan (k : ℕ) : Type := Option (Fin k)

instance (k : ℕ) : PartialOrder (Fan k) where
  le a b := a = none ∨ a = b
  le_refl _ := Or.inr rfl
  le_trans a b c hab hbc := by
    rcases hab with rfl | rfl
    · exact Or.inl rfl
    · exact hbc
  le_antisymm a b hab hba := by
    rcases hab with rfl | h
    · rcases hba with h | h <;> exact h.symm
    · exact h

instance (k : ℕ) : TopologicalSpace (Fan k) := Topology.upperSet (Fan k)
instance (k : ℕ) : Topology.IsUpperSet (Fan k) := ⟨rfl⟩
instance (k : ℕ) : Fintype (Fan k) := inferInstanceAs (Fintype (Option (Fin k)))
instance (k : ℕ) : Finite (Fan k) := Finite.of_fintype _
instance (k : ℕ) : T0Space (Fan k) := Topology.IsUpperSet.t0Space

/-- The dual fan `Lam k`: the `k` points `some j` below one top point `none`; the open sets are
the upper sets, so `none` lies in every nonempty open set and the points `some j` are closed. -/
def Lam (k : ℕ) : Type := Option (Fin k)

instance (k : ℕ) : PartialOrder (Lam k) where
  le a b := b = none ∨ a = b
  le_refl _ := Or.inr rfl
  le_trans a b c hab hbc := by
    rcases hbc with h | rfl
    · exact Or.inl h
    · exact hab
  le_antisymm a b hab hba := by
    rcases hab with h | h
    · rcases hba with h' | h'
      · exact h'.trans h.symm
      · exact h'.symm
    · exact h

instance (k : ℕ) : TopologicalSpace (Lam k) := Topology.upperSet (Lam k)
instance (k : ℕ) : Topology.IsUpperSet (Lam k) := ⟨rfl⟩
instance (k : ℕ) : Fintype (Lam k) := inferInstanceAs (Fintype (Option (Fin k)))
instance (k : ℕ) : Finite (Lam k) := Finite.of_fintype _
instance (k : ℕ) : T0Space (Lam k) := Topology.IsUpperSet.t0Space

/-- The bottom point of the fan. -/
def Fan.bot (k : ℕ) : Fan k := Option.none

/-- The top point of the dual fan. -/
def Lam.top (k : ℕ) : Lam k := Option.none

/-- The tip `some j` of the fan. -/
def Fan.tip {k : ℕ} (j : Fin k) : Fan k := Option.some j

/-- The point `some j` of the dual fan. -/
def Lam.pt {k : ℕ} (j : Fin k) : Lam k := Option.some j

/-- Every point of a fan specialises to the bottom point. -/
theorem Fan.specializes_bot {k : ℕ} (z : Fan k) : z ⤳ Fan.bot k :=
  Topology.IsUpperSet.specializes_iff_le.2 (show Fan.bot k ≤ z from Or.inl rfl)

/-- The top point of a dual fan specialises to every point. -/
theorem Lam.top_specializes {k : ℕ} (z : Lam k) : Lam.top k ⤳ z :=
  Topology.IsUpperSet.specializes_iff_le.2 (show z ≤ Lam.top k from Or.inl rfl)

instance (k : ℕ) : PathConnectedSpace (Fan k) where
  nonempty := ⟨Fan.bot k⟩
  joined x y := ((Fan.specializes_bot x).joinedIn (mem_univ _) (mem_univ _)).joined.trans
    ((Fan.specializes_bot y).joinedIn (mem_univ _) (mem_univ _)).joined.symm

instance (k : ℕ) : PathConnectedSpace (Lam k) where
  nonempty := ⟨Lam.top k⟩
  joined x y := ((Lam.top_specializes x).joinedIn (mem_univ _) (mem_univ _)).joined.symm.trans
    ((Lam.top_specializes y).joinedIn (mem_univ _) (mem_univ _)).joined

/-- The fan `Fan k` has `k + 1` points. -/
theorem Fan.card (k : ℕ) : Nat.card (Fan k) = k + 1 := by
  rw [Nat.card_eq_fintype_card]
  exact (Fintype.card_option).trans (by rw [Fintype.card_fin])

/-- The dual fan `Lam k` has `k + 1` points. -/
theorem Lam.card (k : ℕ) : Nat.card (Lam k) = k + 1 := by
  rw [Nat.card_eq_fintype_card]
  exact (Fintype.card_option).trans (by rw [Fintype.card_fin])

/-- With `k ≥ 3`, some `some j : Option (Fin k)` avoids any two given values. -/
theorem exists_fin_some_ne {k : ℕ} (hk : 3 ≤ k) (a b : Option (Fin k)) :
    ∃ j : Fin k, some j ≠ a ∧ some j ≠ b := by
  classical
  have hcard : ({a, b} : Finset (Option (Fin k))).card <
      (Finset.univ.map ⟨some, Option.some_injective _⟩ : Finset (Option (Fin k))).card := by
    rw [Finset.card_map, Finset.card_univ, Fintype.card_fin]
    exact Finset.card_le_two.trans_lt (by omega)
  obtain ⟨c, hc, hcab⟩ := Finset.exists_mem_notMem_of_card_lt_card hcard
  obtain ⟨j, -, rfl⟩ := Finset.mem_map.1 hc
  simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hcab
  exact ⟨j, hcab⟩

/-- In a fan, the tips are open points. -/
theorem Fan.isOpen_singleton_tip {k : ℕ} (j : Fin k) :
    IsOpen ({Fan.tip j} : Set (Fan k)) := by
  rw [Topology.IsUpperSet.isOpen_iff_isUpperSet]
  intro a b hab ha
  rw [mem_singleton_iff] at ha ⊢
  subst ha
  rcases hab with h | h
  · exact absurd h (Option.some_ne_none j)
  · exact h.symm

/-- In a dual fan, the points `some j` are closed points. -/
theorem Lam.eq_of_pt_specializes {k : ℕ} (j : Fin k) {z : Lam k}
    (h : Lam.pt j ⤳ z) : z = Lam.pt j := by
  rcases Topology.IsUpperSet.specializes_iff_le.1 h with h | h
  · exact absurd h (Option.some_ne_none j)
  · exact h

/-! ### Step paths -/

section StepPaths

variable {X : Type*} [TopologicalSpace X]

/-- A map all of whose values near any point `t` specialise to its value at `t` is continuous. -/
theorem continuous_of_eventually_specializes {Y : Type*} [TopologicalSpace Y] {f : Y → X}
    (h : ∀ t, ∀ᶠ s in 𝓝 t, f s ⤳ f t) : Continuous f :=
  continuous_iff_continuousAt.2 fun t ↦ (nhds_basis_opens (f t)).tendsto_right_iff.2
    fun _ hV ↦ (h t).mono fun _ hs ↦ hs.mem_open hV.2 hV.1

/-- The step function with value `x` at `0`, `c` on `(0, a)`, `d` on `[a, b]`, `c` on `(b, 1)` and
`y` at `1`. -/
def upDownFun (x c d y : X) (a b t : ℝ) : X :=
  if t ≤ 0 then x else if t < a then c else if t ≤ b then d else if t < 1 then c else y

/-- The step function with value `x` on `[0, r)`, `e` at `r`, `q` on `(r, s)`, `e` at `s` and `y`
on `(s, 1]`. -/
def downUpFun (x e q y : X) (r s t : ℝ) : X :=
  if t < r then x else if t ≤ r then e else if t < s then q else if t ≤ s then e else y

/-- `upDownFun` is continuous on the unit interval when `c` specialises to `x`, `d` and `y`. -/
theorem continuous_upDownFun {x c d y : X} (hx : c ⤳ x) (hd : c ⤳ d) (hy : c ⤳ y) {a b : ℝ}
    (ha : 0 < a) (hab : a ≤ b) (hb : b < 1) :
    Continuous fun t : I ↦ upDownFun x c d y a b t := by
  refine continuous_of_eventually_specializes fun t ↦ ?_
  have lt : ∀ {r : ℝ}, (t : ℝ) < r → ∀ᶠ s : I in 𝓝 t, (s : ℝ) < r := fun h ↦
    (continuous_subtypeVal.tendsto t).eventually (eventually_lt_nhds h)
  have gt : ∀ {r : ℝ}, r < (t : ℝ) → ∀ᶠ s : I in 𝓝 t, r < (s : ℝ) := fun h ↦
    (continuous_subtypeVal.tendsto t).eventually (eventually_gt_nhds h)
  have hs0 : ∀ s : I, 0 ≤ (s : ℝ) := fun s ↦ s.property.1
  have hs1 : ∀ s : I, (s : ℝ) ≤ 1 := fun s ↦ s.property.2
  rcases le_or_gt (t : ℝ) 0 with h0 | h0
  · filter_upwards [lt (show (t : ℝ) < a by linarith)] with s hs
    have := hs0 s
    simp only [upDownFun]
    split_ifs <;> first | exact specializes_rfl | exact hx
  rcases lt_or_ge (t : ℝ) a with ha' | ha'
  · filter_upwards [gt h0, lt ha'] with s hs hs'
    simp only [upDownFun]
    split_ifs <;> first | exact specializes_rfl | (exfalso; linarith)
  rcases le_or_gt (t : ℝ) b with hb' | hb'
  · filter_upwards [gt h0, lt (show (t : ℝ) < 1 by linarith)] with s hs hs'
    simp only [upDownFun]
    split_ifs <;> first | exact specializes_rfl | exact hd | (exfalso; linarith)
  rcases lt_or_ge (t : ℝ) 1 with h1 | h1
  · filter_upwards [gt hb', lt h1] with s hs hs'
    simp only [upDownFun]
    split_ifs <;> first | exact specializes_rfl | (exfalso; linarith)
  · filter_upwards [gt hb'] with s hs
    have := hs1 s
    simp only [upDownFun]
    split_ifs <;> first | exact specializes_rfl | exact hy | (exfalso; linarith)

/-- `downUpFun` is continuous on the unit interval when `x`, `q` and `y` specialise to `e`. -/
theorem continuous_downUpFun {x e q y : X} (hx : x ⤳ e) (hq : q ⤳ e) (hy : y ⤳ e) {r s : ℝ}
    (hrs : r < s) : Continuous fun t : I ↦ downUpFun x e q y r s t := by
  refine continuous_of_eventually_specializes fun t ↦ ?_
  have lt : ∀ {r : ℝ}, (t : ℝ) < r → ∀ᶠ u : I in 𝓝 t, (u : ℝ) < r := fun h ↦
    (continuous_subtypeVal.tendsto t).eventually (eventually_lt_nhds h)
  have gt : ∀ {r : ℝ}, r < (t : ℝ) → ∀ᶠ u : I in 𝓝 t, r < (u : ℝ) := fun h ↦
    (continuous_subtypeVal.tendsto t).eventually (eventually_gt_nhds h)
  rcases lt_trichotomy (t : ℝ) r with hr | hr | hr
  · filter_upwards [lt hr] with u hu
    simp only [downUpFun]
    split_ifs
    exact specializes_rfl
  · filter_upwards [lt (show (t : ℝ) < s by linarith)] with u hu
    simp only [downUpFun]
    split_ifs <;> first | exact specializes_rfl | exact hx | exact hq | (exfalso; linarith)
  rcases lt_trichotomy (t : ℝ) s with hs | hs | hs
  · filter_upwards [gt hr, lt hs] with u hu hu'
    simp only [downUpFun]
    split_ifs <;> first | exact specializes_rfl | (exfalso; linarith)
  · filter_upwards [gt hr] with u hu
    simp only [downUpFun]
    split_ifs <;> first | exact specializes_rfl | exact hq | exact hy | (exfalso; linarith)
  · filter_upwards [gt hs] with u hu
    simp only [downUpFun]
    split_ifs <;> first | exact specializes_rfl | (exfalso; linarith)

end StepPaths

/-! ### Injective and embedded paths in products -/

section Arc

variable {ι : Type} {Z : ι → Type} [∀ i, TopologicalSpace (Z i)]

/-- **Paths in a product with enough gadget factors.** Let `P` and `R` be disjoint infinite sets
of indices, both disjoint from `S`. Suppose every factor indexed by `P` has a point specialising to
every point and, outside any two points, a closed point; and every factor indexed by `R` has a
point to which every point specialises and, outside any two points, an open point. Then any two
points `x` and `y` are joined by a path `γ` such that

* for every `ε > 0` some coordinate of `γ t` specialises neither to the coordinate of `x` nor to
  that of `y` when `ε ≤ t ≤ 1 - ε`;
* every interior time `t` has arbitrarily small neighbourhoods `O` cut out by a coordinate: an open
  point `q` of a factor with `γ t` equal to `q` there, and `γ s` not equal to `q` there for `s`
  outside `O`;
* in the coordinates of `S`, `γ` stays at `x` until time `1 / 3` and at `y` from time `2 / 3`. -/
theorem exists_path_pi_gadgets [Countable ι] [∀ i, PathConnectedSpace (Z i)] (P R S : Set ι)
    (hPR : Disjoint P R) (hPS : Disjoint P S) (hRS : Disjoint R S) (hP : P.Infinite)
    (hR : R.Infinite) (hPtop : ∀ i ∈ P, ∃ c : Z i, ∀ z, c ⤳ z)
    (hPcl : ∀ i ∈ P, ∀ a b : Z i, ∃ d, d ≠ a ∧ d ≠ b ∧ ∀ z, d ⤳ z → z = d)
    (hRbot : ∀ i ∈ R, ∃ e : Z i, ∀ z, z ⤳ e)
    (hRop : ∀ i ∈ R, ∀ a b : Z i, ∃ q, q ≠ a ∧ q ≠ b ∧ IsOpen ({q} : Set (Z i)))
    (x y : ∀ i, Z i) :
    ∃ γ : Path x y,
      (∀ ε : ℝ, 0 < ε → ∃ i, ∀ t : I, ε ≤ (t : ℝ) → (t : ℝ) ≤ 1 - ε →
        ¬γ t i ⤳ x i ∧ ¬γ t i ⤳ y i) ∧
      (∀ t : I, 0 < (t : ℝ) → (t : ℝ) < 1 → ∀ O ∈ 𝓝 t, ∃ i, ∃ q : Z i,
        IsOpen ({q} : Set (Z i)) ∧ γ t i = q ∧ ∀ s, γ s i = q → s ∈ O) ∧
      (∀ i ∈ S, ∀ t : I, (t : ℝ) ≤ 1 / 3 → γ t i = x i) ∧
      (∀ i ∈ S, ∀ t : I, 2 / 3 ≤ (t : ℝ) → γ t i = y i) := by
  classical
  choose c hc using hPtop
  choose d hdx hdy hdcl using fun i (hi : i ∈ P) ↦ hPcl i hi (x i) (y i)
  choose e he using hRbot
  choose q hqx hqy hqo using fun i (hi : i ∈ R) ↦ hRop i hi (x i) (y i)
  have hqe : ∀ i (hi : i ∈ R), q i hi ≠ e i hi := fun i hi h ↦ by
    have := (he i hi (x i)).mem_open (hqo i hi) (h ▸ mem_singleton _)
    exact hqx i hi (mem_singleton_iff.1 this).symm
  obtain ⟨ν, hν⟩ := Countable.exists_injective_nat ι
  let Ival := {p : ℚ × ℚ // 0 < p.1 ∧ p.1 < p.2 ∧ p.2 < 1}
  have : Nonempty Ival := ⟨⟨(1 / 3, 2 / 3), by norm_num⟩⟩
  obtain ⟨f, hf⟩ := exists_surjective_nat Ival
  have : Infinite R := hR.to_subtype
  let eR : R ≃ ℕ := (nonempty_denumerable R).some.eqv
  let J : ∀ i, i ∈ R → Ival := fun i hi ↦ f (eR ⟨i, hi⟩)
  have hJ : ∀ v : Ival, ∃ i, ∃ hi : i ∈ R, J i hi = v := fun v ↦ by
    obtain ⟨n, hn⟩ := hf v
    exact ⟨(eR.symm n).val, (eR.symm n).property, by simp [J, hn]⟩
  let δ : ι → ℝ := fun i ↦ 1 / ((ν i : ℝ) + 3)
  have hδ0 : ∀ i, 0 < δ i := fun i ↦ by positivity
  have hδ3 : ∀ i, δ i ≤ 1 / 3 := fun i ↦ by
    simp only [δ]
    gcongr
    linarith [(Nat.cast_nonneg (ν i) : (0 : ℝ) ≤ ν i)]
  let p : ∀ i, Path (x i) (y i) := fun i ↦ (PathConnectedSpace.joined (x i) (y i)).somePath
  let g : ∀ i, I → Z i := fun i t ↦
    if hi : i ∈ P then upDownFun (x i) (c i hi) (d i hi) (y i) (δ i) (1 - δ i) t
    else if hi' : i ∈ R then
      downUpFun (x i) (e i hi') (q i hi') (y i) ((J i hi').val.1 : ℝ) ((J i hi').val.2 : ℝ) t
    else if i ∈ S then (p i).extend (3 * t - 1) else p i t
  have hg : ∀ i, Continuous (g i) := fun i ↦ by
    by_cases hi : i ∈ P
    · simp only [g, dite_eq_left hi]
      exact continuous_upDownFun (hc i hi _) (hc i hi _) (hc i hi _) (hδ0 i)
        (by linarith [hδ3 i]) (by linarith [hδ0 i])
    by_cases hi' : i ∈ R
    · simp only [g, dite_eq_right hi, dite_eq_left hi']
      exact continuous_downUpFun (he i hi' _) (he i hi' _) (he i hi' _)
        (by exact_mod_cast (J i hi').property.2.1)
    by_cases hS : i ∈ S
    · simp only [g, dite_eq_right hi, dite_eq_right hi', ite_eq_left hS]
      exact (p i).continuous_extend.comp (by fun_prop)
    · simp only [g, dite_eq_right hi, dite_eq_right hi', ite_eq_right hS]
      exact (p i).continuous
  have hJ0 : ∀ i (hi : i ∈ R), (0 : ℝ) < (J i hi).val.1 := fun i hi ↦ by
    exact_mod_cast (J i hi).property.1
  have hJ1 : ∀ i (hi : i ∈ R), ((J i hi).val.2 : ℝ) < 1 := fun i hi ↦ by
    exact_mod_cast (J i hi).property.2.2
  have hJ12 : ∀ i (hi : i ∈ R), ((J i hi).val.1 : ℝ) < (J i hi).val.2 := fun i hi ↦ by
    exact_mod_cast (J i hi).property.2.1
  have h0 : ∀ i, g i 0 = x i := fun i ↦ by
    by_cases hi : i ∈ P
    · simp [g, hi, upDownFun]
    by_cases hi' : i ∈ R
    · simp [g, hi, hi', downUpFun, hJ0 i hi']
    by_cases hS : i ∈ S
    · simp only [g, hi, hi', hS, dite_eq_right, not_false_eq_true, ite_true]
      exact (p i).extend_of_le_zero (by simp)
    · simp [g, hi, hi', hS]
  have h1 : ∀ i, g i 1 = y i := fun i ↦ by
    by_cases hi : i ∈ P
    · have := hδ0 i
      have := hδ3 i
      simp only [g, dite_eq_left hi, upDownFun, Set.Icc.coe_one]
      split_ifs <;> first | rfl | (exfalso; linarith)
    by_cases hi' : i ∈ R
    · have := hJ1 i hi'
      have := hJ12 i hi'
      simp only [g, dite_eq_right hi, dite_eq_left hi', downUpFun, Set.Icc.coe_one]
      split_ifs <;> first | rfl | (exfalso; linarith)
    by_cases hS : i ∈ S
    · simp only [g, hi, hi', hS, dite_eq_right, not_false_eq_true, ite_true]
      exact (p i).extend_of_one_le (by simp; norm_num)
    · simp [g, hi, hi', hS]
  refine ⟨⟨⟨fun t i ↦ g i t, continuous_pi hg⟩, funext h0, funext h1⟩, ?_, ?_, ?_, ?_⟩
  · -- the ends
    intro ε hε
    obtain ⟨i, ⟨hiP, hiN⟩⟩ := (hP.sdiff ((Set.finite_Iio ⌈1 / ε⌉₊).preimage hν.injOn)).nonempty
    simp only [mem_preimage, mem_Iio, not_lt] at hiN
    have hδε : δ i < ε := by
      have h1ε : 1 / ε ≤ ν i := (Nat.le_ceil _).trans (by exact_mod_cast hiN)
      simp only [δ]
      rw [div_lt_iff₀ (by positivity)]
      rw [div_le_iff₀ hε] at h1ε
      nlinarith
    refine ⟨i, fun t ht1 ht2 ↦ ?_⟩
    have hgt : g i t = d i hiP := by
      simp only [g, dite_eq_left hiP, upDownFun]
      split_ifs <;> first | rfl | (exfalso; linarith)
    change ¬g i t ⤳ x i ∧ ¬g i t ⤳ y i
    rw [hgt]
    exact ⟨fun h ↦ hdx i hiP (hdcl i hiP _ h).symm, fun h ↦ hdy i hiP (hdcl i hiP _ h).symm⟩
  · -- the interior
    intro t ht0 ht1 O hO
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hO
    obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn (max_lt ht0 (sub_lt_self (t : ℝ) hε))
    obtain ⟨s, hs1, hs2⟩ := exists_rat_btwn (lt_min ht1 (lt_add_of_pos_right (t : ℝ) hε))
    have hr0 : (0 : ℝ) < r := (le_max_left _ _).trans_lt hr1
    have hrε : (t : ℝ) - ε < r := (le_max_right _ _).trans_lt hr1
    have hs1' : (s : ℝ) < 1 := hs2.trans_le (min_le_left _ _)
    have hsε : (s : ℝ) < t + ε := hs2.trans_le (min_le_right _ _)
    obtain ⟨i, hiR, hJi⟩ := hJ ⟨(r, s), by exact_mod_cast hr0, by exact_mod_cast hr2.trans hs1,
      by exact_mod_cast hs1'⟩
    have hiP : i ∉ P := fun h ↦ hPR.ne_of_mem h hiR rfl
    have hval : ∀ u : I, g i u =
        downUpFun (x i) (e i hiR) (q i hiR) (y i) (r : ℝ) (s : ℝ) u := fun u ↦ by
      simp only [g, dite_eq_right hiP, dite_eq_left hiR, hJi]
    refine ⟨i, q i hiR, hqo i hiR, ?_, fun u hu ↦ hball ?_⟩
    · change g i t = q i hiR
      rw [hval]
      simp only [downUpFun]
      rw [ite_eq_right (by linarith), ite_eq_right (by linarith), ite_eq_left hs1]
    · change g i u = q i hiR at hu
      rw [hval] at hu
      simp only [downUpFun] at hu
      split_ifs at hu with g1 g2 g3
      · exact absurd hu.symm (hqx i hiR)
      · exact absurd hu.symm (hqe i hiR)
      · rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_sub_lt_iff]
        constructor <;> linarith
      · exact absurd hu.symm (hqe i hiR)
      · exact absurd hu.symm (hqy i hiR)
  · intro i hi t ht
    have hiP : i ∉ P := fun h ↦ hPS.ne_of_mem h hi rfl
    have hiR : i ∉ R := fun h ↦ hRS.ne_of_mem h hi rfl
    change g i t = x i
    simp only [g, dite_eq_right hiP, dite_eq_right hiR, ite_eq_left hi]
    exact (p i).extend_of_le_zero (by linarith)
  · intro i hi t ht
    have hiP : i ∉ P := fun h ↦ hPS.ne_of_mem h hi rfl
    have hiR : i ∉ R := fun h ↦ hRS.ne_of_mem h hi rfl
    change g i t = y i
    simp only [g, dite_eq_right hiP, dite_eq_right hiR, ite_eq_left hi]
    exact (p i).extend_of_one_le (by linarith)

/-- Under the hypotheses of `exists_path_pi_gadgets`, any two distinct points of the product are
joined by an injective path. -/
theorem exists_injective_path_pi [Countable ι] [∀ i, PathConnectedSpace (Z i)] (P R : Set ι)
    (hPR : Disjoint P R) (hP : P.Infinite) (hR : R.Infinite)
    (hPtop : ∀ i ∈ P, ∃ c : Z i, ∀ z, c ⤳ z)
    (hPcl : ∀ i ∈ P, ∀ a b : Z i, ∃ d, d ≠ a ∧ d ≠ b ∧ ∀ z, d ⤳ z → z = d)
    (hRbot : ∀ i ∈ R, ∃ e : Z i, ∀ z, z ⤳ e)
    (hRop : ∀ i ∈ R, ∀ a b : Z i, ∃ q, q ≠ a ∧ q ≠ b ∧ IsOpen ({q} : Set (Z i)))
    {x y : ∀ i, Z i} (hxy : x ≠ y) : ∃ γ : Path x y, Injective γ := by
  obtain ⟨γ, hend, hint, -, -⟩ := exists_path_pi_gadgets P R ∅ hPR (disjoint_empty P)
    (disjoint_empty R) hP hR hPtop hPcl hRbot hRop x y
  have key : ∀ s t : I, s < t → γ s ≠ γ t := by
    intro s t hst heq
    have hst' : (s : ℝ) < t := hst
    by_cases hs0 : (s : ℝ) ≤ 0
    · have hs : s = 0 := Subtype.ext (le_antisymm hs0 s.property.1)
      subst hs
      rw [γ.source] at heq
      by_cases ht1 : 1 ≤ (t : ℝ)
      · have ht : t = 1 := Subtype.ext (le_antisymm t.property.2 ht1)
        subst ht
        exact hxy (heq.trans γ.target)
      · push Not at ht1
        obtain ⟨i, hi⟩ := hend (min t (1 - t)) (lt_min hst' (by linarith))
        exact (hi t (min_le_left _ _) (by linarith [min_le_right (t : ℝ) (1 - t)])).1
          (heq ▸ specializes_rfl)
    · push Not at hs0
      have hs1 : (s : ℝ) < 1 := hst'.trans_le t.property.2
      obtain ⟨i, q, -, hq, hall⟩ := hint s hs0 hs1 {u | u ≠ t}
        (isOpen_ne.mem_nhds (ne_of_lt hst))
      exact hall t (heq ▸ hq) rfl
  refine ⟨γ, fun s t h ↦ ?_⟩
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hlt
  · exact key s t hlt h
  · exact key t s hlt h.symm

/-- Under the hypotheses of `exists_path_pi_gadgets`, for Alexandrov-discrete factors, two points
neither of which specialises to the other are joined by an embedded path. -/
theorem exists_isEmbedding_path_pi [Countable ι] [∀ i, PathConnectedSpace (Z i)]
    [∀ i, AlexandrovDiscrete (Z i)] (P R : Set ι)
    (hPR : Disjoint P R) (hP : P.Infinite) (hR : R.Infinite)
    (hPtop : ∀ i ∈ P, ∃ c : Z i, ∀ z, c ⤳ z)
    (hPcl : ∀ i ∈ P, ∀ a b : Z i, ∃ d, d ≠ a ∧ d ≠ b ∧ ∀ z, d ⤳ z → z = d)
    (hRbot : ∀ i ∈ R, ∃ e : Z i, ∀ z, z ⤳ e)
    (hRop : ∀ i ∈ R, ∀ a b : Z i, ∃ q, q ≠ a ∧ q ≠ b ∧ IsOpen ({q} : Set (Z i)))
    {x y : ∀ i, Z i} (hxy : ¬x ⤳ y) (hyx : ¬y ⤳ x) : ∃ γ : Path x y, IsEmbedding γ := by
  obtain ⟨j, hj⟩ : ∃ j, ¬x j ⤳ y j := by
    by_contra! h
    exact hxy (specializes_pi.2 h)
  obtain ⟨k, hk⟩ : ∃ k, ¬y k ⤳ x k := by
    by_contra! h
    exact hyx (specializes_pi.2 h)
  let S : Set ι := {j, k}
  have hSf : S.Finite := toFinite S
  obtain ⟨γ, hend, hint, hS0, hS1⟩ := exists_path_pi_gadgets (P \ S) (R \ S) S
    (hPR.mono sdiff_subset sdiff_subset) disjoint_sdiff_left disjoint_sdiff_left
    (hP.sdiff hSf) (hR.sdiff hSf) (fun i hi ↦ hPtop i hi.1) (fun i hi ↦ hPcl i hi.1)
    (fun i hi ↦ hRbot i hi.1) (fun i hi ↦ hRop i hi.1) x y
  refine ⟨γ, IsInducing.isEmbedding (isInducing_iff_nhds.2 fun t ↦ ?_)⟩
  refine le_antisymm (γ.continuous.tendsto t).le_comap fun O hO ↦ Filter.mem_comap.2 ?_
  by_cases ht0 : (t : ℝ) ≤ 0
  · have ht : t = 0 := Subtype.ext (le_antisymm ht0 t.property.1)
    subst ht
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hO
    obtain ⟨i, hi⟩ := hend (min ε (1 / 3)) (lt_min hε (by norm_num))
    refine ⟨eval i ⁻¹' nhdsKer {x i} ∩ eval k ⁻¹' nhdsKer {x k},
      ((isOpen_nhdsKer.preimage (continuous_apply i)).inter
        (isOpen_nhdsKer.preimage (continuous_apply k))).mem_nhds ?_, fun s hs ↦ hball ?_⟩
    · rw [γ.source]
      exact ⟨subset_nhdsKer (mem_singleton _), subset_nhdsKer (mem_singleton _)⟩
    · obtain ⟨hs1, hs2⟩ := hs
      have hs1' : γ s i ⤳ x i := mem_nhdsKer_singleton.1 hs1
      have hs2' : γ s k ⤳ x k := mem_nhdsKer_singleton.1 hs2
      have hlt : (s : ℝ) < 2 / 3 := by
        by_contra! h
        rw [hS1 k (by simp [S]) s h] at hs2'
        exact hk hs2'
      have hsε : (s : ℝ) < min ε (1 / 3) := by
        by_contra! h
        exact (hi s h (by linarith [min_le_right ε (1 / 3)])).1 hs1'
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, Set.Icc.coe_zero, sub_zero,
        abs_of_nonneg s.property.1]
      exact hsε.trans_le (min_le_left _ _)
  by_cases ht1 : 1 ≤ (t : ℝ)
  · have ht : t = 1 := Subtype.ext (le_antisymm t.property.2 ht1)
    subst ht
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hO
    obtain ⟨i, hi⟩ := hend (min ε (1 / 3)) (lt_min hε (by norm_num))
    refine ⟨eval i ⁻¹' nhdsKer {y i} ∩ eval j ⁻¹' nhdsKer {y j},
      ((isOpen_nhdsKer.preimage (continuous_apply i)).inter
        (isOpen_nhdsKer.preimage (continuous_apply j))).mem_nhds ?_, fun s hs ↦ hball ?_⟩
    · rw [γ.target]
      exact ⟨subset_nhdsKer (mem_singleton _), subset_nhdsKer (mem_singleton _)⟩
    · obtain ⟨hs1, hs2⟩ := hs
      have hs1' : γ s i ⤳ y i := mem_nhdsKer_singleton.1 hs1
      have hs2' : γ s j ⤳ y j := mem_nhdsKer_singleton.1 hs2
      have hgt : 1 / 3 < (s : ℝ) := by
        by_contra! h
        rw [hS0 j (by simp [S]) s h] at hs2'
        exact hj hs2'
      have hsε : 1 - min ε (1 / 3) < (s : ℝ) := by
        by_contra! h
        exact (hi s (by linarith [min_le_right ε (1 / 3)]) h).2 hs1'
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, Set.Icc.coe_one, abs_sub_lt_iff]
      constructor <;> linarith [min_le_left ε (1 / 3), s.property.2]
  push Not at ht0 ht1
  obtain ⟨i, q, hq, hγt, hall⟩ := hint t ht0 ht1 O hO
  exact ⟨eval i ⁻¹' {q}, (hq.preimage (continuous_apply i)).mem_nhds hγt, fun s hs ↦ hall s hs⟩

end Arc

/-! ### The pseudocircle -/

/-- Every neighbourhood of `a₀` in the pseudocircle is dense. -/
theorem pseudocircle_dense_of_mem_nhds {s : Set Pseudocircle} (hs : s ∈ 𝓝 Pseudocircle.a₀) :
    Dense s := by
  rw [Topology.IsUpperSet.nhds_eq_principal_Ici, mem_principal] at hs
  refine dense_iff_closure_eq.2 (eq_univ_of_forall fun y ↦ ?_)
  rw [Topology.IsUpperSet.closure_eq_lowerClosure]
  cases y
  · exact mem_lowerClosure.2 ⟨.b₀, hs (show Pseudocircle.a₀ ≤ .b₀ by decide), by decide⟩
  · exact mem_lowerClosure.2 ⟨.b₀, hs (show Pseudocircle.a₀ ≤ .b₀ by decide), by decide⟩
  · exact mem_lowerClosure.2 ⟨.b₀, hs (show Pseudocircle.a₀ ≤ .b₀ by decide), le_rfl⟩
  · exact mem_lowerClosure.2 ⟨.b₁, hs (show Pseudocircle.a₀ ≤ .b₁ by decide), le_rfl⟩

/-- A product of nonempty spaces with a factor homeomorphic to the pseudocircle is not
semiregular. -/
theorem not_semiregularSpace_pi_of_homeomorph {ι : Type*} {Z : ι → Type*}
    [∀ i, TopologicalSpace (Z i)] [∀ i, Nonempty (Z i)] (j : ι) (e : Pseudocircle ≃ₜ Z j) :
    ¬SemiregularSpace (∀ i, Z i) := by
  refine not_semiregularSpace_pi j (a := e .a₀) (fun s hs ↦ ?_)
    (U := e.symm ⁻¹' Ici .a₀) (e.symm.continuous.continuousAt.preimage_mem_nhds ?_) fun h ↦ ?_
  · have hd := pseudocircle_dense_of_mem_nhds (e.continuous.continuousAt.preimage_mem_nhds hs)
    simpa [image_preimage_eq s e.surjective] using
      e.surjective.denseRange.dense_image e.continuous hd
  · rw [e.symm_apply_apply]
    exact (Pseudocircle.isOpen_iff.2 (IsUpperSet.Ici _)).mem_nhds self_mem_Ici
  · have : e .a₁ ∈ e.symm ⁻¹' Ici Pseudocircle.a₀ := h ▸ mem_univ (e .a₁)
    rw [mem_preimage, e.symm_apply_apply] at this
    exact absurd this (by decide)

/-! ### Factors that are not T₁ -/

/-- The chains with at least two points are not T₁. -/
theorem not_t1Space_chain_succ (n : ℕ) : ¬T1Space (Chain (n + 1)) := fun h ↦ by
  have hne : (show Chain (n + 1) from Fin.last (n + 1)) ≠ ⊥ := by
    change Fin.last (n + 1) ≠ 0
    exact Fin.last_pos.ne'
  exact hne (specializes_bot_chain _).eq

/-- A space homeomorphic to a space that is not T₁ is not T₁. -/
theorem not_t1Space_of_homeomorph {A B : Type*} [TopologicalSpace A] [TopologicalSpace B]
    (e : A ≃ₜ B) (h : ¬T1Space A) : ¬T1Space B := fun _ ↦ h e.isEmbedding.t1Space

end BabelCube

/-! ### The Babel cube -/

namespace BabelCube

/-- Infinitely many factors of the Babel cube are not T₁: the chains. -/
theorem infinite_not_t1Space : {i : Index | ¬T1Space (Factor i)}.Infinite :=
  infinite_of_card (Y := fun n ↦ Chain (n + 1)) (fun m n hmn ↦ by
    have h : Nat.card (Chain (m + 1)) = Nat.card (Chain (n + 1)) := hmn
    rw [card_chain, card_chain] at h
    omega) fun n _ ⟨e⟩ ↦ not_t1Space_of_homeomorph e (not_t1Space_chain_succ n)

/-- The Babel cube is not extremally disconnected: the pseudocircle is a factor. -/
theorem not_extremallyDisconnected : ¬ExtremallyDisconnected BabelCube := by
  obtain ⟨j, ⟨e⟩⟩ := exists_homeomorph Pseudocircle
  refine not_extremallyDisconnected_pi (Z := Factor) j fun h ↦ ?_
  exact not_extremallyDisconnected_pseudocircle
    ((Homeomorph.extremallyDisconnected_iff e).2 h)

/-- The Babel cube is not semiregular: the pseudocircle is a factor. -/
theorem not_semiregularSpace : ¬SemiregularSpace BabelCube := by
  obtain ⟨j, ⟨e⟩⟩ := exists_homeomorph Pseudocircle
  exact not_semiregularSpace_pi_of_homeomorph (Z := Factor) j e

/-- The Babel cube is uncountable. -/
theorem not_countable : ¬Countable BabelCube := fun h ↦ by
  have := Cardinal.mk_le_aleph0_iff.2 h
  rw [mk_eq_continuum] at this
  exact absurd this (not_le.2 Cardinal.aleph0_lt_continuum)

/-- The Babel cube has no countable dispersion set: a factor is the Sierpiński space. -/
theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet BabelCube := by
  obtain ⟨j, ⟨e⟩⟩ := exists_homeomorph (Chain 1)
  exact not_hasCountableDispersionSet_pi (Z := Factor) j
    (a := e (show Chain 1 from (1 : Fin 2))) (b := e ⊥)
    (fun h ↦ absurd (e.injective h) (by change (1 : Fin 2) ≠ 0; decide))
    ((specializes_bot_chain _).map e.continuous) not_countable

/-- The Babel cube is a Baire space. -/
theorem baireSpace : BaireSpace BabelCube := baireSpace_pi_of_finite (Z := Factor)

/-- The Babel cube is of the second category in itself. -/
theorem not_isMeagre_univ : ¬IsMeagre (univ : Set BabelCube) := not_isMeagre_univ_pi (Z := Factor)

/-- The Babel cube is coherent. -/
theorem coherentSpace : CoherentSpace BabelCube := coherentSpace_pi_of_finite (Z := Factor)

/-- The Babel cube is sober: a product of finite T₀ spaces. -/
theorem soberSpace : SoberSpace BabelCube := soberSpace_pi_of_finite (Z := Factor)

/-- The Babel cube is quasi-sober. -/
theorem quasiSober : QuasiSober BabelCube := soberSpace.toQuasiSober

/-- The Babel cube is spectral: a product of finite T₀ spaces. -/
theorem spectralSpace : SpectralSpace BabelCube := spectralSpace_pi_of_finite (Z := Factor)

/-- **The T_D points of the Babel cube**: `{x}` is locally closed exactly when all but finitely
many coordinates of `x` are closed points of their factors. -/
theorem isLocallyClosed_singleton_iff (x : BabelCube) :
    IsLocallyClosed ({x} : Set BabelCube) ↔ {i | ∃ d, x i ⤳ d ∧ d ≠ x i}.Finite :=
  isLocallyClosed_singleton_pi_iff (Z := Factor) x

/-- The Babel cube is not T_D. -/
theorem not_tdSpace : ¬TDSpace BabelCube := not_tdSpace_pi (Z := Factor) infinite_not_t1Space

/-- The Babel cube is not homogeneous: no self-homeomorphism maps a T_D point to a point that is
not T_D. -/
theorem not_homogeneousSpace : ¬HomogeneousSpace BabelCube :=
  not_homogeneousSpace_pi (Z := Factor) infinite_not_t1Space

/-- The Babel cube is not countable dense homogeneous. -/
theorem not_countableDenseHomogeneousSpace : ¬CountableDenseHomogeneousSpace BabelCube :=
  not_countableDenseHomogeneousSpace_pi (Z := Factor) infinite_not_t1Space

/-- The Babel cube is not a door space. -/
theorem not_doorSpace : ¬DoorSpace BabelCube := not_doorSpace_pi (Z := Factor) infinite_not_t1Space

/-- The Babel cube is not scattered: no point is isolated. -/
theorem not_scatteredSpace : ¬ScatteredSpace BabelCube :=
  not_scatteredSpace_pi (Z := Factor) (infinite_not_t1Space.mono fun _ hi ↦ by
    by_contra h
    exact hi (by
      have : Subsingleton (Factor _) := not_nontrivial_iff_subsingleton.1 h
      infer_instance))

/-- The Babel cube is not biconnected: it is not connected. -/
theorem not_biconnectedSpace : ¬BiconnectedSpace BabelCube := fun h ↦
  not_preconnectedSpace h.toPreconnectedSpace

/-- The Babel cube does not have the fixed-point property: the swap of the pseudocircle factor
has no fixed point. -/
theorem not_fixedPointProperty : ¬FixedPointProperty BabelCube := by
  classical
  obtain ⟨j, ⟨e⟩⟩ := exists_homeomorph Pseudocircle
  obtain ⟨τ, hτ⟩ := exists_homeomorph_ne_of_pseudocircle e
  exact not_fixedPointProperty_pi (Z := Factor) j τ hτ

/-- The Babel cube is not rigid. -/
theorem not_rigidSpace : ¬RigidSpace BabelCube := by
  classical
  obtain ⟨j, ⟨e⟩⟩ := exists_homeomorph Pseudocircle
  obtain ⟨τ, hτ⟩ := exists_homeomorph_ne_of_pseudocircle e
  exact not_rigidSpace_pi (Z := Factor) j τ hτ

end BabelCube

/-! ### The connected Babel cube -/

namespace ConnectedBabelCube

open BabelCube

/-- Connected T₀ spaces of pairwise different cardinalities, one for each `n`, are homeomorphic to
infinitely many factors of the connected Babel cube. -/
theorem infinite_of_card {Y : ℕ → Type} [∀ n, TopologicalSpace (Y n)] [∀ n, T0Space (Y n)]
    [∀ n, Finite (Y n)] [∀ n, ConnectedSpace (Y n)] (hY : Injective fun n ↦ Nat.card (Y n)) :
    {i : ConnectedIndex | ∃ n, Nonempty (Y n ≃ₜ Factor i.val)}.Infinite := by
  have hinf := BabelCube.infinite_of_card hY
    (p := fun i ↦ ∃ _ : ConnectedSpace (Factor i), ∃ n, Nonempty (Y n ≃ₜ Factor i))
    fun n i ⟨e⟩ ↦ ⟨connectedSpace_of_homeomorph e, n, ⟨e⟩⟩
  intro hfin
  refine hinf ((hfin.image Subtype.val).subset ?_)
  rintro i ⟨hc, h⟩
  exact ⟨⟨i, hc⟩, h, rfl⟩

/-- Infinitely many factors of the connected Babel cube are not T₁: the chains. -/
theorem infinite_not_t1Space : {i : ConnectedIndex | ¬T1Space (Factor i.val)}.Infinite :=
  (infinite_of_card (Y := fun n ↦ Chain (n + 1)) fun m n hmn ↦ by
    have h : Nat.card (Chain (m + 1)) = Nat.card (Chain (n + 1)) := hmn
    rw [card_chain, card_chain] at h
    omega).mono fun _ hi ↦ by
      obtain ⟨n, ⟨e⟩⟩ := hi
      exact not_t1Space_of_homeomorph e (not_t1Space_chain_succ n)

/-- The connected Babel cube is not extremally disconnected: the pseudocircle is a factor. -/
theorem not_extremallyDisconnected : ¬ExtremallyDisconnected ConnectedBabelCube := by
  obtain ⟨j, ⟨e⟩⟩ := exists_homeomorph Pseudocircle
  refine not_extremallyDisconnected_pi (Z := fun i : ConnectedIndex ↦ Factor i.val)
    ⟨j, connectedSpace_of_homeomorph e⟩ fun h ↦ ?_
  exact not_extremallyDisconnected_pseudocircle
    ((Homeomorph.extremallyDisconnected_iff e).2 h)

/-- The connected Babel cube is not semiregular: the pseudocircle is a factor. -/
theorem not_semiregularSpace : ¬SemiregularSpace ConnectedBabelCube := by
  obtain ⟨j, ⟨e⟩⟩ := exists_homeomorph Pseudocircle
  exact not_semiregularSpace_pi_of_homeomorph (Z := fun i : ConnectedIndex ↦ Factor i.val)
    ⟨j, connectedSpace_of_homeomorph e⟩ e

/-- The connected Babel cube is uncountable. -/
theorem not_countable : ¬Countable ConnectedBabelCube := fun h ↦ by
  have := Cardinal.mk_le_aleph0_iff.2 h
  rw [mk_eq_continuum] at this
  exact absurd this (not_le.2 Cardinal.aleph0_lt_continuum)

/-- The connected Babel cube has no countable dispersion set: a factor is the Sierpiński
space. -/
theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet ConnectedBabelCube := by
  obtain ⟨j, ⟨e⟩⟩ := exists_homeomorph (Chain 1)
  exact not_hasCountableDispersionSet_pi (Z := fun i : ConnectedIndex ↦ Factor i.val)
    ⟨j, connectedSpace_of_homeomorph e⟩
    (a := e (show Chain 1 from (1 : Fin 2))) (b := e ⊥)
    (fun h ↦ absurd (e.injective h) (by change (1 : Fin 2) ≠ 0; decide))
    ((specializes_bot_chain _).map e.continuous) not_countable

/-- The connected Babel cube is a Baire space. -/
theorem baireSpace : BaireSpace ConnectedBabelCube :=
  baireSpace_pi_of_finite (Z := fun i : ConnectedIndex ↦ Factor i.val)

/-- The connected Babel cube is of the second category in itself. -/
theorem not_isMeagre_univ : ¬IsMeagre (univ : Set ConnectedBabelCube) :=
  not_isMeagre_univ_pi (Z := fun i : ConnectedIndex ↦ Factor i.val)

/-- The connected Babel cube is coherent. -/
theorem coherentSpace : CoherentSpace ConnectedBabelCube :=
  coherentSpace_pi_of_finite (Z := fun i : ConnectedIndex ↦ Factor i.val)

/-- The connected Babel cube is sober: a product of finite T₀ spaces. -/
theorem soberSpace : SoberSpace ConnectedBabelCube :=
  soberSpace_pi_of_finite (Z := fun i : ConnectedIndex ↦ Factor i.val)

/-- The connected Babel cube is quasi-sober. -/
theorem quasiSober : QuasiSober ConnectedBabelCube := soberSpace.toQuasiSober

/-- The connected Babel cube is spectral: a product of finite T₀ spaces. -/
theorem spectralSpace : SpectralSpace ConnectedBabelCube :=
  spectralSpace_pi_of_finite (Z := fun i : ConnectedIndex ↦ Factor i.val)

/-- **The T_D points of the connected Babel cube**: `{x}` is locally closed exactly when all but
finitely many coordinates of `x` are closed points of their factors. -/
theorem isLocallyClosed_singleton_iff (x : ConnectedBabelCube) :
    IsLocallyClosed ({x} : Set ConnectedBabelCube) ↔ {i | ∃ d, x i ⤳ d ∧ d ≠ x i}.Finite :=
  isLocallyClosed_singleton_pi_iff (Z := fun i : ConnectedIndex ↦ Factor i.val) x

/-- The connected Babel cube is not T_D. -/
theorem not_tdSpace : ¬TDSpace ConnectedBabelCube :=
  not_tdSpace_pi (Z := fun i : ConnectedIndex ↦ Factor i.val) infinite_not_t1Space

/-- The connected Babel cube is not homogeneous: no self-homeomorphism maps a T_D point to a
point that is not T_D. -/
theorem not_homogeneousSpace : ¬HomogeneousSpace ConnectedBabelCube :=
  not_homogeneousSpace_pi (Z := fun i : ConnectedIndex ↦ Factor i.val) infinite_not_t1Space

/-- The connected Babel cube is not countable dense homogeneous. -/
theorem not_countableDenseHomogeneousSpace :
    ¬CountableDenseHomogeneousSpace ConnectedBabelCube :=
  not_countableDenseHomogeneousSpace_pi (Z := fun i : ConnectedIndex ↦ Factor i.val)
    infinite_not_t1Space

/-- The connected Babel cube is not a door space. -/
theorem not_doorSpace : ¬DoorSpace ConnectedBabelCube :=
  not_doorSpace_pi (Z := fun i : ConnectedIndex ↦ Factor i.val) infinite_not_t1Space

/-- The connected Babel cube is not scattered: no point is isolated. -/
theorem not_scatteredSpace : ¬ScatteredSpace ConnectedBabelCube :=
  not_scatteredSpace_pi (Z := fun i : ConnectedIndex ↦ Factor i.val)
    (infinite_not_t1Space.mono fun _ hi ↦ by
      by_contra h
      exact hi (by
        have : Subsingleton (Factor _) := not_nontrivial_iff_subsingleton.1 h
        infer_instance))

/-- The connected Babel cube is not biconnected: changing a Sierpiński coordinate and, separately,
a coordinate in a chain of three points gives two disjoint specialisation pairs. -/
theorem not_biconnectedSpace : ¬BiconnectedSpace ConnectedBabelCube := by
  classical
  obtain ⟨j, ⟨e⟩⟩ := exists_homeomorph (Chain 1)
  obtain ⟨k, ⟨e'⟩⟩ := exists_homeomorph (Chain 2)
  have hjk : j ≠ k := by
    rintro rfl
    have := (Nat.card_congr e.toEquiv).trans (Nat.card_congr e'.toEquiv).symm
    rw [card_chain, card_chain] at this
    omega
  exact not_biconnectedSpace_pi (Z := fun i : ConnectedIndex ↦ Factor i.val) hjk
    ((specializes_bot_chain (show Chain 1 from (1 : Fin 2))).map e.continuous)
    (fun h ↦ absurd (e.injective h) (by change (1 : Fin 2) ≠ 0; decide))
    (C := e' ⊥) (D := e' (show Chain 2 from (1 : Fin 3)))
    (fun h ↦ absurd (e'.injective h) (by change (0 : Fin 3) ≠ 1; decide))

/-- The connected Babel cube does not have the fixed-point property: the swap of the
pseudocircle factor has no fixed point. -/
theorem not_fixedPointProperty : ¬FixedPointProperty ConnectedBabelCube := by
  classical
  obtain ⟨j, ⟨e⟩⟩ := exists_homeomorph Pseudocircle
  obtain ⟨τ, hτ⟩ := exists_homeomorph_ne_of_pseudocircle e
  exact not_fixedPointProperty_pi (Z := fun i : ConnectedIndex ↦ Factor i.val)
    ⟨j, connectedSpace_of_homeomorph e⟩ τ hτ

/-- The connected Babel cube is not rigid. -/
theorem not_rigidSpace : ¬RigidSpace ConnectedBabelCube := by
  classical
  obtain ⟨j, ⟨e⟩⟩ := exists_homeomorph Pseudocircle
  obtain ⟨τ, hτ⟩ := exists_homeomorph_ne_of_pseudocircle e
  exact not_rigidSpace_pi (Z := fun i : ConnectedIndex ↦ Factor i.val)
    ⟨j, connectedSpace_of_homeomorph e⟩ τ hτ

/-! ### Arcs in the connected Babel cube -/

/-- The factors homeomorphic to a dual fan `Lam (2 n + 4)`. -/
def lamIndices : Set ConnectedIndex :=
  {i | ∃ n, Nonempty (Lam (2 * n + 4) ≃ₜ Factor i.val)}

/-- The factors homeomorphic to a fan `Fan (2 n + 3)`. -/
def fanIndices : Set ConnectedIndex :=
  {i | ∃ n, Nonempty (Fan (2 * n + 3) ≃ₜ Factor i.val)}

/-- No factor is both a dual fan `Lam (2 m + 4)` and a fan `Fan (2 n + 3)`: their cardinalities
have different parities. -/
theorem disjoint_lamIndices_fanIndices : Disjoint lamIndices fanIndices := by
  refine Set.disjoint_left.2 fun i ⟨m, ⟨e⟩⟩ ⟨n, ⟨e'⟩⟩ ↦ ?_
  have := (Nat.card_congr e.toEquiv).trans (Nat.card_congr e'.toEquiv).symm
  rw [Lam.card, Fan.card] at this
  omega

/-- Infinitely many factors are dual fans. -/
theorem infinite_lamIndices : lamIndices.Infinite :=
  infinite_of_card (Y := fun n ↦ Lam (2 * n + 4)) fun m n h ↦ by
    have h' : Nat.card (Lam (2 * m + 4)) = Nat.card (Lam (2 * n + 4)) := h
    rw [Lam.card, Lam.card] at h'
    omega

/-- Infinitely many factors are fans. -/
theorem infinite_fanIndices : fanIndices.Infinite :=
  infinite_of_card (Y := fun n ↦ Fan (2 * n + 3)) fun m n h ↦ by
    have h' : Nat.card (Fan (2 * m + 3)) = Nat.card (Fan (2 * n + 3)) := h
    rw [Fan.card, Fan.card] at h'
    omega

/-- A dual-fan factor has a point specialising to every point. -/
theorem lamIndices_top : ∀ i ∈ lamIndices, ∃ c : Factor i.val, ∀ z, c ⤳ z := by
  rintro i ⟨n, ⟨e⟩⟩
  refine ⟨e (Lam.top _), fun z ↦ ?_⟩
  simpa using (Lam.top_specializes (e.symm z)).map e.continuous

/-- A dual-fan factor has, outside any two given points, a closed point. -/
theorem lamIndices_closed : ∀ i ∈ lamIndices, ∀ a b : Factor i.val,
    ∃ d, d ≠ a ∧ d ≠ b ∧ ∀ z, d ⤳ z → z = d := by
  rintro i ⟨n, ⟨e⟩⟩ a b
  obtain ⟨j, hja, hjb⟩ := exists_fin_some_ne (k := 2 * n + 4) (by omega) (e.symm a) (e.symm b)
  refine ⟨e (Lam.pt j), fun h ↦ hja (by rw [← h, e.symm_apply_apply]; rfl),
    fun h ↦ hjb (by rw [← h, e.symm_apply_apply]; rfl), fun z hz ↦ ?_⟩
  have hz' : Lam.pt j ⤳ e.symm z := by
    rw [← e.isInducing.specializes_iff, e.apply_symm_apply]
    exact hz
  rw [← Lam.eq_of_pt_specializes j hz', e.apply_symm_apply]

/-- A fan factor has a point to which every point specialises. -/
theorem fanIndices_bot : ∀ i ∈ fanIndices, ∃ e : Factor i.val, ∀ z, z ⤳ e := by
  rintro i ⟨n, ⟨e⟩⟩
  refine ⟨e (Fan.bot _), fun z ↦ ?_⟩
  simpa using (Fan.specializes_bot (e.symm z)).map e.continuous

/-- A fan factor has, outside any two given points, an open point. -/
theorem fanIndices_open : ∀ i ∈ fanIndices, ∀ a b : Factor i.val,
    ∃ q, q ≠ a ∧ q ≠ b ∧ IsOpen ({q} : Set (Factor i.val)) := by
  rintro i ⟨n, ⟨e⟩⟩ a b
  obtain ⟨j, hja, hjb⟩ := exists_fin_some_ne (k := 2 * n + 3) (by omega) (e.symm a) (e.symm b)
  refine ⟨e (Fan.tip j), fun h ↦ hja (by rw [← h, e.symm_apply_apply]; rfl),
    fun h ↦ hjb (by rw [← h, e.symm_apply_apply]; rfl), ?_⟩
  rw [← image_singleton]
  exact e.isOpenMap _ (Fan.isOpen_singleton_tip j)

/-- Any two distinct points of the connected Babel cube are joined by an injective path. -/
theorem exists_injective_path {x y : ConnectedBabelCube} (hxy : x ≠ y) :
    ∃ γ : Path x y, Injective γ :=
  exists_injective_path_pi (Z := fun i : ConnectedIndex ↦ Factor i.val) lamIndices fanIndices
    disjoint_lamIndices_fanIndices infinite_lamIndices infinite_fanIndices lamIndices_top
    lamIndices_closed fanIndices_bot fanIndices_open hxy

/-- The connected Babel cube is injectively path connected: distinct points are joined by injective
paths. -/
theorem arcConnectedSpace : InjectivelyPathConnectedSpace ConnectedBabelCube :=
  ⟨fun _ _ ↦ exists_injective_path⟩

/-- The connected Babel cube is locally injectively path connected: it has a basis of open sets
homeomorphic to it. -/
theorem locallyArcConnectedSpace : LocallyInjectivelyPathConnectedSpace ConnectedBabelCube := by
  refine ⟨fun x U hU hx ↦ ?_⟩
  obtain ⟨V, hVU, hV, hxV, ⟨e⟩⟩ := exists_open_homeomorph x (hU.mem_nhds hx)
  exact ⟨V, hV, hxV, hVU, injectivelyPathConnectedSpace_of_homeomorph e.symm arcConnectedSpace⟩

/-- **Embedded arcs in the connected Babel cube.** Two points are joined by an embedded arc
exactly when neither lies in the closure of the other. -/
theorem exists_isEmbedding_path_iff (x y : ConnectedBabelCube) :
    (∃ γ : Path x y, IsEmbedding γ) ↔ ¬x ⤳ y ∧ ¬y ⤳ x := by
  constructor
  · rintro ⟨γ, hγ⟩
    have h01 : ∀ {s t : I}, γ s ⤳ γ t → s = t := fun h ↦ (hγ.isInducing.specializes_iff.1 h).eq
    refine ⟨fun h ↦ ?_, fun h ↦ ?_⟩
    · exact zero_ne_one (h01 (γ.source.symm ▸ γ.target.symm ▸ h))
    · exact zero_ne_one (h01 (γ.source.symm ▸ γ.target.symm ▸ h)).symm
  · rintro ⟨hxy, hyx⟩
    exact exists_isEmbedding_path_pi (Z := fun i : ConnectedIndex ↦ Factor i.val) lamIndices
      fanIndices disjoint_lamIndices_fanIndices infinite_lamIndices infinite_fanIndices
      lamIndices_top lamIndices_closed fanIndices_bot fanIndices_open hxy hyx

end ConnectedBabelCube

end TopologyByExample

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.BabelCubeUniversal
section _Consolidated_007

/-!
# Universality of the Babel cubes

The spaces that embed in the connected Babel cube `ConnectedBabelCube` are exactly the second
countable T₀ spaces, and the same holds for the Babel cube `BabelCube`.

A second countable T₀ space `X` embeds in a countable power of Sierpiński space `Prop`, by
recording membership in the sets of a countable basis: the map induces the topology of `X`, and
it is injective because `X` is T₀. Sierpiński space is a connected finite T₀ space, so both cubes
absorb its countable powers, and the power embeds in them. Conversely both cubes are second
countable and T₀, and both properties pass to subspaces.

* `BabelCube.connectedSpace_prop`: Sierpiński space is connected;
* `BabelCube.exists_isEmbedding_prop`: the embedding into a power of Sierpiński space;
* `ConnectedBabelCube.nonempty_isEmbedding_iff`, `BabelCube.nonempty_isEmbedding_iff`: the
  universal embeddings;
* `BabelCube.exists_isEmbedding_connectedBabelCube`,
  `ConnectedBabelCube.exists_isEmbedding_babelCube`,
  `BabelCube.not_nonempty_homeomorph_connectedBabelCube`: each cube embeds in the other, and they
  are not homeomorphic (the Babel cube is not connected).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample

namespace BabelCube

/-- Sierpiński space is connected. -/
theorem connectedSpace_prop : ConnectedSpace Prop := by
  have hd : closure ({True} : Set Prop) = univ := by
    ext p
    simp only [mem_univ, iff_true]
    rw [mem_closure_iff_nhds]
    intro U hU
    by_cases hp : p
    · obtain rfl : p = True := eq_true hp
      exact ⟨True, mem_of_mem_nhds hU, rfl⟩
    · obtain rfl : p = False := eq_false hp
      rw [nhds_false] at hU
      exact ⟨True, by rw [Filter.mem_top.1 hU]; trivial, rfl⟩
  have hirr : IsIrreducible (univ : Set Prop) := by
    rw [← hd]
    exact isIrreducible_singleton.closure
  have : IrreducibleSpace Prop := (irreducibleSpace_def Prop).2 hirr
  infer_instance

/-- A second countable space maps inducingly into a countable power of Sierpiński space, by
recording membership in the sets of a countable basis. -/
theorem exists_isInducing_prop (X : Type) [TopologicalSpace X] [SecondCountableTopology X] :
    ∃ (K : Type) (_ : Countable K) (g : X → K → Prop), IsInducing g := by
  obtain ⟨b, hbc, -, hb⟩ := TopologicalSpace.exists_countable_basis X
  have : Countable b := hbc.to_subtype
  refine ⟨b, inferInstance, fun x k ↦ x ∈ (k : Set X), ?_⟩
  have hcont : Continuous fun (x : X) (k : b) ↦ x ∈ (k : Set X) := by
    refine continuous_pi fun k ↦ continuous_Prop.2 ?_
    exact hb.isOpen k.property
  refine ⟨le_antisymm hcont.le_induced ?_⟩
  intro U hU
  rw [hb.isOpen_iff] at hU
  choose! V hV hxV hVU using hU
  have : U = ⋃ x ∈ U, V x := by
    refine Subset.antisymm (fun x hx ↦ mem_biUnion hx (hxV x hx)) ?_
    exact iUnion₂_subset hVU
  rw [isOpen_induced_iff]
  refine ⟨⋃ x : U, {P : b → Prop | P ⟨V x, hV x x.property⟩}, isOpen_iUnion fun x ↦ ?_, ?_⟩
  · have : {P : b → Prop | P ⟨V x, hV x x.property⟩} =
        (fun P : b → Prop ↦ P ⟨V x, hV x x.property⟩) ⁻¹' {True} := by
      ext P
      simp
    rw [this]
    exact isOpen_singleton_true.preimage (continuous_apply _)
  · conv_rhs => rw [this]
    ext y
    simp [iUnion_subtype]

/-- A second countable T₀ space embeds in a countable power of Sierpiński space. -/
theorem exists_isEmbedding_prop (X : Type) [TopologicalSpace X] [T0Space X]
    [SecondCountableTopology X] :
    ∃ (K : Type) (_ : Countable K) (g : X → K → Prop), IsEmbedding g := by
  obtain ⟨K, hK, g, hg⟩ := exists_isInducing_prop X
  exact ⟨K, hK, g, hg.isEmbedding⟩

/-- A space absorbing a factor `A` in a product admits an embedding of `A`. -/
theorem exists_isEmbedding_of_prod {C A : Type} [TopologicalSpace C] [TopologicalSpace A]
    [Nonempty C] (e : (C × A) ≃ₜ C) :
    ∃ f : A → C, IsEmbedding f := by
  obtain ⟨c⟩ := ‹Nonempty C›
  exact ⟨fun a ↦ e (c, a), e.isEmbedding.comp (isEmbedding_prodMkRight c)⟩

/-- Every second countable T₀ space embeds in the Babel cube. -/
theorem exists_isEmbedding (X : Type) [TopologicalSpace X] [T0Space X]
    [SecondCountableTopology X] : ∃ f : X → BabelCube, IsEmbedding f := by
  obtain ⟨K, hK, g, hg⟩ := exists_isEmbedding_prop X
  obtain ⟨e⟩ := nonempty_homeomorph_prod (K := K) fun _ ↦ Prop
  obtain ⟨u, hu⟩ := exists_isEmbedding_of_prod e
  exact ⟨u ∘ g, hu.comp hg⟩

/-- A space that embeds in the Babel cube is second countable and T₀. -/
theorem secondCountableTopology_and_t0Space_of_isEmbedding {X : Type} [TopologicalSpace X]
    {f : X → BabelCube} (hf : IsEmbedding f) : SecondCountableTopology X ∧ T0Space X := by
  have := secondCountableTopology
  exact ⟨hf.isInducing.secondCountableTopology, hf.t0Space⟩

/-- The spaces that embed in the Babel cube are exactly the second countable T₀ spaces. -/
theorem nonempty_isEmbedding_iff (X : Type) [TopologicalSpace X] :
    (∃ f : X → BabelCube, IsEmbedding f) ↔ SecondCountableTopology X ∧ T0Space X :=
  ⟨fun ⟨_, hf⟩ ↦ secondCountableTopology_and_t0Space_of_isEmbedding hf,
    fun ⟨_, _⟩ ↦ exists_isEmbedding X⟩

end BabelCube

namespace ConnectedBabelCube

/-- Every second countable T₀ space embeds in the connected Babel cube. -/
theorem exists_isEmbedding (X : Type) [TopologicalSpace X] [T0Space X]
    [SecondCountableTopology X] : ∃ f : X → ConnectedBabelCube, IsEmbedding f := by
  have := BabelCube.connectedSpace_prop
  obtain ⟨K, hK, g, hg⟩ := BabelCube.exists_isEmbedding_prop X
  obtain ⟨e⟩ := nonempty_homeomorph_prod (K := K) fun _ ↦ Prop
  obtain ⟨u, hu⟩ := BabelCube.exists_isEmbedding_of_prod e
  exact ⟨u ∘ g, hu.comp hg⟩

/-- A space that embeds in the connected Babel cube is second countable and T₀. -/
theorem secondCountableTopology_and_t0Space_of_isEmbedding {X : Type} [TopologicalSpace X]
    {f : X → ConnectedBabelCube} (hf : IsEmbedding f) :
    SecondCountableTopology X ∧ T0Space X := by
  have := secondCountableTopology
  exact ⟨hf.isInducing.secondCountableTopology, hf.t0Space⟩

/-- A space that embeds in the connected Babel cube is second countable and has at most
continuum many points. -/
theorem secondCountableTopology_and_mk_le_of_isEmbedding {X : Type} [TopologicalSpace X]
    {f : X → ConnectedBabelCube} (hf : IsEmbedding f) :
    SecondCountableTopology X ∧ Cardinal.mk X ≤ Cardinal.continuum := by
  have := secondCountableTopology
  exact ⟨hf.isInducing.secondCountableTopology,
    (Cardinal.mk_le_of_injective hf.injective).trans mk_eq_continuum.le⟩

/-- The spaces that embed in the connected Babel cube are exactly the second countable T₀
spaces. -/
theorem nonempty_isEmbedding_iff (X : Type) [TopologicalSpace X] :
    (∃ f : X → ConnectedBabelCube, IsEmbedding f) ↔ SecondCountableTopology X ∧ T0Space X :=
  ⟨fun ⟨_, hf⟩ ↦ secondCountableTopology_and_t0Space_of_isEmbedding hf,
    fun ⟨_, _⟩ ↦ exists_isEmbedding X⟩

/-- The Babel cube embeds in the connected Babel cube. -/
theorem exists_isEmbedding_babelCube : ∃ f : BabelCube → ConnectedBabelCube, IsEmbedding f := by
  have := BabelCube.secondCountableTopology
  exact exists_isEmbedding BabelCube

end ConnectedBabelCube

namespace BabelCube

/-- The connected Babel cube embeds in the Babel cube. -/
theorem exists_isEmbedding_connectedBabelCube :
    ∃ f : ConnectedBabelCube → BabelCube, IsEmbedding f := by
  have := ConnectedBabelCube.secondCountableTopology
  exact exists_isEmbedding ConnectedBabelCube

/-- The Babel cube and the connected Babel cube are not homeomorphic: the first is not connected,
the second is. -/
theorem not_nonempty_homeomorph_connectedBabelCube :
    ¬Nonempty (BabelCube ≃ₜ ConnectedBabelCube) := fun ⟨e⟩ ↦
  not_preconnectedSpace ⟨by simpa using
    (isPreconnected_univ (α := ConnectedBabelCube)).image e.symm e.symm.continuous.continuousOn⟩

end BabelCube

end TopologyByExample

end

end _Consolidated_007
