/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.LocallyPathConnected
public import Mathlib.Topology.Separation.Regular
public import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.HomotopyMoreCross
public import TopologyByExample.Spaces.Pseudocircle
public import Mathlib.SetTheory.Cardinal.Continuum
public import TopologyByExample.Slices.FiniteT0.DimensionGroup
import all TopologyByExample.Theorems.LocalHomotopy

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
