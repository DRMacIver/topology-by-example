/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.ENat.Lattice
public import Mathlib.Order.SuccPred.ENat
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.Instances.ENat
public import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.Separation.Regular

/-!
# `TopologyByExample.Theorems.BoxProduct.Bundle01`

Consolidated from 2 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.BoxProduct.Basic
section _Consolidated_001

/-!
# The box topology

The box topology on an indexed product `∀ i, X i` has as a basis all products `Set.pi univ U` of
open sets `U i`, one for each coordinate. It is finer than the product topology, and Mathlib does
not define it. This file defines it and proves the small amount of theory that the box products
below need.

* `TopologyByExample.BoxProduct.boxTopology`: the topology.
* `isOpen_pi`, `isTopologicalBasis`, `mem_nhds_iff`: boxes form a basis.
* `boxTopology_le_pi`: the box topology is finer than the product topology; hence it is `T₁` and
  `T₂` when the factors are.
* `continuous_iff`, `isInducing_of_forall_exists_eq_preimage`: criteria for continuity into a box
  product and for being inducing, in terms of boxes only.
* `isClosedEmbedding_map`: coordinatewise closed embeddings induce a closed embedding of box
  products.
* `isClosedEmbedding_extend`: extending a family `ι → Z` along an injection `ι → J` by a constant
  is a closed embedding of box products (for `T₁` `Z`). In particular reindexing along an injection
  of the index set.

The definition has the same body as the local copies used in the problem statements, so those
agree with it definitionally.

This file was written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.BoxProduct

universe u v w

/-- The box product topology on an indexed product `∀ i, X i`. -/
abbrev boxTopology {ι : Type u} (X : ι → Type v) [∀ i, TopologicalSpace (X i)] :
    TopologicalSpace (∀ i, X i) :=
  generateFrom {S : Set (∀ i, X i) |
    ∃ U : ∀ i, Set (X i), (∀ i, IsOpen (U i)) ∧ S = Set.pi univ U}

section Basic

variable {ι : Type u} {X : ι → Type v} [∀ i, TopologicalSpace (X i)]

/-- A box of open sets is open in the box topology. -/
theorem isOpen_pi {U : ∀ i, Set (X i)} (hU : ∀ i, IsOpen (U i)) :
    IsOpen[boxTopology X] (Set.pi univ U) :=
  isOpen_generateFrom_of_mem ⟨U, hU, rfl⟩

/-- The boxes of open sets form a basis of the box topology. -/
theorem isTopologicalBasis :
    @IsTopologicalBasis _ (boxTopology X)
      {S : Set (∀ i, X i) | ∃ U : ∀ i, Set (X i), (∀ i, IsOpen (U i)) ∧ S = Set.pi univ U} := by
  refine @IsTopologicalBasis.mk _ (boxTopology X) _ ?_ ?_ rfl
  · rintro t₁ ⟨U, hU, rfl⟩ t₂ ⟨V, hV, rfl⟩ x hx
    refine ⟨Set.pi univ fun i => U i ∩ V i, ⟨_, fun i => (hU i).inter (hV i), rfl⟩, ?_, ?_⟩
    · rwa [Set.pi_inter_distrib]
    · rw [Set.pi_inter_distrib]
  · refine Set.eq_univ_of_forall fun x =>
      ⟨Set.pi univ fun _ => univ, ⟨_, fun _ => isOpen_univ, rfl⟩, by simp⟩

/-- Neighbourhoods in the box topology: every neighbourhood of `x` contains a box of open sets
containing `x`. -/
theorem mem_nhds_iff {x : ∀ i, X i} {s : Set (∀ i, X i)} :
    s ∈ @nhds _ (boxTopology X) x ↔
      ∃ U : ∀ i, Set (X i), (∀ i, IsOpen (U i)) ∧ x ∈ Set.pi univ U ∧ Set.pi univ U ⊆ s := by
  rw [@IsTopologicalBasis.mem_nhds_iff _ (boxTopology X) _ _ _ isTopologicalBasis]
  constructor
  · rintro ⟨t, ⟨U, hU, rfl⟩, hx, hs⟩
    exact ⟨U, hU, hx, hs⟩
  · rintro ⟨U, hU, hx, hs⟩
    exact ⟨_, ⟨U, hU, rfl⟩, hx, hs⟩

/-- The box topology is finer than the product topology. -/
theorem boxTopology_le_pi :
    boxTopology X ≤ (Pi.topologicalSpace : TopologicalSpace (∀ i, X i)) := by
  refine continuous_id_iff_le.1 ?_
  refine @continuous_pi (∀ i, X i) ι X (boxTopology X) _ _ fun i => ?_
  rw [@continuous_def]
  intro V hV
  classical
  change IsOpen[boxTopology X] ((fun f : ∀ i, X i => f i) ⁻¹' V)
  have : (fun f : ∀ i, X i => f i) ⁻¹' V =
      Set.pi univ (Function.update (fun _ => (univ : Set _)) i V) := by
    ext f
    simp only [mem_preimage, mem_pi, mem_univ, true_implies]
    constructor
    · intro h j
      by_cases hj : j = i
      · subst hj; simpa using h
      · simp [hj]
    · intro h
      simpa using h i
  rw [this]
  refine isOpen_pi fun j => ?_
  by_cases hj : j = i
  · subst hj; simpa using hV
  · simp [hj]

/-- The identity from the box topology to the product topology is continuous. -/
theorem continuous_id_pi :
    Continuous[boxTopology X, Pi.topologicalSpace] (id : (∀ i, X i) → ∀ i, X i) :=
  continuous_id_iff_le.2 boxTopology_le_pi

/-- Each coordinate projection is continuous for the box topology. -/
theorem continuous_eval (i : ι) :
    Continuous[boxTopology X, _] (fun f : ∀ i, X i => f i) :=
  @Continuous.comp (∀ i, X i) (∀ i, X i) (X i) (boxTopology X) Pi.topologicalSpace _ _ _
    (continuous_apply i) continuous_id_pi

/-- The box topology on a product of `T₁` spaces is `T₁`. -/
theorem t1Space [∀ i, T1Space (X i)] : @T1Space _ (boxTopology X) :=
  @T1Space.mk _ (boxTopology X) fun x =>
    (isClosed_singleton (x := x) (X := ∀ i, X i)).mono boxTopology_le_pi

/-- The box topology on a product of Hausdorff spaces is Hausdorff. -/
theorem t2Space [∀ i, T2Space (X i)] : @T2Space _ (boxTopology X) :=
  @T2Space.of_injective_continuous _ _ (boxTopology X) _ _ id injective_id continuous_id_pi

/-- A map into a box product is continuous as soon as the preimage of every box is open. -/
theorem continuous_iff {Y : Type w} {tY : TopologicalSpace Y} {f : Y → ∀ i, X i} :
    Continuous[tY, boxTopology X] f ↔
      ∀ U : ∀ i, Set (X i), (∀ i, IsOpen (U i)) → IsOpen[tY] (f ⁻¹' Set.pi univ U) := by
  rw [continuous_generateFrom_iff]
  constructor
  · intro h U hU
    exact h _ ⟨U, hU, rfl⟩
  · rintro h _ ⟨U, hU, rfl⟩
    exact h U hU

/-- A map between box products that is continuous, and such that every box of the domain is the
preimage of a box of the codomain, is inducing. -/
theorem isInducing_of_forall_exists_eq_preimage {A : ι → Type w} [∀ i, TopologicalSpace (A i)]
    {J : Type*} {Y : J → Type*} [∀ j, TopologicalSpace (Y j)] {f : (∀ i, A i) → ∀ j, Y j}
    (hf : Continuous[boxTopology A, boxTopology Y] f)
    (h : ∀ O : ∀ i, Set (A i), (∀ i, IsOpen (O i)) →
      ∃ W : ∀ j, Set (Y j), (∀ j, IsOpen (W j)) ∧ f ⁻¹' Set.pi univ W = Set.pi univ O) :
    @IsInducing _ _ (boxTopology A) (boxTopology Y) f := by
  refine @IsInducing.mk _ _ (boxTopology A) (boxTopology Y) _ ?_
  rw [induced_generateFrom_eq]
  refine le_antisymm ?_ ?_
  · rw [le_generateFrom_iff_subset_isOpen]
    rintro _ ⟨_, ⟨W, hW, rfl⟩, rfl⟩
    exact continuous_iff.1 hf W hW
  · refine generateFrom_anti ?_
    rintro _ ⟨O, hO, rfl⟩
    obtain ⟨W, hW, hWO⟩ := h O hO
    exact ⟨_, ⟨W, hW, rfl⟩, hWO⟩

/-- Coordinatewise closed embeddings give a closed embedding of box products. -/
theorem isClosedEmbedding_map {A : ι → Type w} [∀ i, TopologicalSpace (A i)] {e : ∀ i, A i → X i}
    (he : ∀ i, IsClosedEmbedding (e i)) :
    @IsClosedEmbedding _ _ (boxTopology A) (boxTopology X) (Pi.map e) := by
  have hcont : Continuous[boxTopology A, boxTopology X] (Pi.map e) := by
    rw [continuous_iff]
    intro U hU
    have : Pi.map e ⁻¹' Set.pi univ U = Set.pi univ fun i => e i ⁻¹' U i := by
      ext f; simp [Pi.map]
    rw [this]
    exact isOpen_pi fun i => (hU i).preimage (he i).continuous
  have hind : @IsInducing _ _ (boxTopology A) (boxTopology X) (Pi.map e) := by
    refine isInducing_of_forall_exists_eq_preimage hcont fun O hO => ?_
    have : ∀ i, ∃ W : Set (X i), IsOpen W ∧ e i ⁻¹' W = O i := fun i =>
      (he i).isInducing.isOpen_iff.1 (hO i)
    choose W hW hWO using this
    refine ⟨W, hW, ?_⟩
    ext f; simp [Pi.map, ← hWO]
  have hrange : range (Pi.map e) = Set.pi univ fun i => range (e i) := by
    ext g
    constructor
    · rintro ⟨f, rfl⟩ i _
      exact ⟨f i, rfl⟩
    · intro hg
      choose f hf using fun i => hg i (mem_univ i)
      exact ⟨f, funext hf⟩
  have hinj : Injective (Pi.map e) := fun f g h =>
    funext fun i => (he i).injective (congrFun h i)
  refine @IsClosedEmbedding.mk _ _ (boxTopology A) (boxTopology X) _ ?_ ?_
  · exact @IsEmbedding.mk _ _ (boxTopology A) (boxTopology X) _ hind hinj
  · rw [hrange]
    exact (isClosed_set_pi fun i _ => (he i).isClosed_range).mono boxTopology_le_pi

end Basic

section Extend

variable {ι : Type u} {J : Type v} {Z : Type w} [TopologicalSpace Z]

/-- Extending a family `ι → Z` along an injection `φ : ι → J` by a constant is a closed embedding
of box products, when `Z` is `T₁`. (When `φ` is a bijection this is the homeomorphism induced by
reindexing.) -/
theorem isClosedEmbedding_extend [T1Space Z] {φ : ι → J} (hφ : Injective φ) (c : Z) :
    @IsClosedEmbedding _ _ (boxTopology fun _ : ι => Z) (boxTopology fun _ : J => Z)
      (fun f => Function.extend φ f fun _ => c) := by
  classical
  have hcont : Continuous[boxTopology fun _ : ι => Z, boxTopology fun _ : J => Z]
      (fun f => Function.extend φ f fun _ => c) := by
    rw [continuous_iff]
    intro W hW
    by_cases H : ∀ j, j ∉ range φ → c ∈ W j
    · have : (fun f : ι → Z => Function.extend φ f fun _ => c) ⁻¹' Set.pi univ W =
          Set.pi univ fun α => W (φ α) := by
        ext f
        simp only [mem_preimage, mem_pi, mem_univ, true_implies]
        constructor
        · intro h α
          simpa [hφ.extend_apply] using h (φ α)
        · intro h j
          by_cases hj : ∃ α, φ α = j
          · obtain ⟨α, rfl⟩ := hj
            simpa [hφ.extend_apply] using h α
          · rw [Function.extend_apply' _ _ _ hj]
            exact H j hj
      rw [this]
      exact isOpen_pi fun α => hW (φ α)
    · have : (fun f : ι → Z => Function.extend φ f fun _ => c) ⁻¹' Set.pi univ W = ∅ := by
        ext f
        simp only [mem_preimage, mem_pi, mem_univ, true_implies, mem_empty_iff_false, iff_false]
        intro h
        apply H
        intro j hj
        simpa [Function.extend_apply' _ _ _ hj] using h j
      rw [this]
      exact @isOpen_empty _ (boxTopology fun _ : ι => Z)
  have hind : @IsInducing _ _ (boxTopology fun _ : ι => Z) (boxTopology fun _ : J => Z)
      (fun f => Function.extend φ f fun _ => c) := by
    refine isInducing_of_forall_exists_eq_preimage hcont fun O hO => ?_
    refine ⟨Function.extend φ O fun _ => univ, fun j => ?_, ?_⟩
    · by_cases hj : ∃ α, φ α = j
      · obtain ⟨α, rfl⟩ := hj
        rw [hφ.extend_apply]
        exact hO α
      · rw [Function.extend_apply' _ _ _ hj]
        exact isOpen_univ
    · ext f
      simp only [mem_preimage, mem_pi, mem_univ, true_implies]
      constructor
      · intro h α
        have := h (φ α)
        rwa [hφ.extend_apply, hφ.extend_apply] at this
      · intro h j
        by_cases hj : ∃ α, φ α = j
        · obtain ⟨α, rfl⟩ := hj
          rw [hφ.extend_apply, hφ.extend_apply]
          exact h α
        · rw [Function.extend_apply' _ _ _ hj, Function.extend_apply' _ _ _ hj]
          trivial
  have hinj : Injective fun f : ι → Z => Function.extend φ f fun _ => c := fun f g h =>
    funext fun α => by simpa [hφ.extend_apply] using congrFun h (φ α)
  have hrange : range (fun f : ι → Z => Function.extend φ f fun _ => c) =
      Set.pi univ (Function.extend φ (fun _ => (univ : Set Z)) fun _ => ({c} : Set Z)) := by
    ext g
    constructor
    · rintro ⟨f, rfl⟩ j _
      by_cases hj : ∃ α, φ α = j
      · obtain ⟨α, rfl⟩ := hj
        simp [hφ.extend_apply]
      · simp [Function.extend_apply' _ _ _ hj]
    · intro hg
      refine ⟨fun α => g (φ α), funext fun j => ?_⟩
      by_cases hj : ∃ α, φ α = j
      · obtain ⟨α, rfl⟩ := hj
        simp [hφ.extend_apply]
      · have := hg j (mem_univ j)
        rw [Function.extend_apply' _ _ _ hj] at this
        change Function.extend φ _ _ j = g j
        rw [Function.extend_apply' _ _ _ hj]
        exact (mem_singleton_iff.1 this).symm
  refine @IsClosedEmbedding.mk _ _ (boxTopology fun _ : ι => Z) (boxTopology fun _ : J => Z) _
    (@IsEmbedding.mk _ _ (boxTopology fun _ : ι => Z) (boxTopology fun _ : J => Z) _ hind hinj) ?_
  rw [hrange]
  refine (isClosed_set_pi fun j _ => ?_).mono boxTopology_le_pi
  by_cases hj : ∃ α, φ α = j
  · obtain ⟨α, rfl⟩ := hj
    rw [hφ.extend_apply]
    exact isClosed_univ
  · rw [Function.extend_apply' _ _ _ hj]
    exact isClosed_singleton

end Extend

end TopologyByExample.BoxProduct

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.BoxProduct.OmegaPlusOne
section _Consolidated_002

/-!
# Box products of `ω + 1`

The space `ω + 1` is modelled in two ways: as `ℕ∞` (Mathlib's order topology, where order and
addition are available) and as `OnePoint ℕ`, which is how the problem statements write it. This file
relates the two and collects the facts about neighbourhoods in a box product of copies of `ℕ∞` that
the proof of Lawrence's theorem uses.

* `enatHomeomorphOnePoint`: `ℕ∞ ≃ₜ OnePoint ℕ`, sending `⊤` to `∞`.
* `nbhd x k`: the basic neighbourhood of `x : I → ℕ∞` that freezes the finite coordinates of `x` and
  asks coordinate `i` to be at least `k i` where `x i = ⊤`. It is open, contains `x`, and every
  neighbourhood of `x` contains one.
* `isClosedEmbedding_transport`: a closed embedding of `□^I ℕ∞` into `□^J (OnePoint ℕ)` along an
  injection `I → J`, extending by `∞`; and the same for the subspaces of functions with countable
  support (`isClosedEmbedding_sigmaTransport`), which are the `Σ`-products.

This file was written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.BoxProduct

universe u v

/-- `ℕ∞` and `OnePoint ℕ` are homeomorphic, by `⊤ ↔ ∞` and `n ↔ n`. -/
noncomputable def enatHomeomorphOnePoint : OnePoint ℕ ≃ₜ ℕ∞ :=
  OnePoint.equivOfIsEmbeddingOfRangeEq (⊤ : ℕ∞) (Nat.cast : ℕ → ℕ∞) ENat.isEmbedding_natCast
    (by rw [ENat.range_natCast]; ext x; simp [lt_top_iff_ne_top])

@[simp] theorem enatHomeomorphOnePoint_infty : enatHomeomorphOnePoint OnePoint.infty = ⊤ := rfl

@[simp] theorem enatHomeomorphOnePoint_coe (n : ℕ) : enatHomeomorphOnePoint (n : OnePoint ℕ) = n :=
  rfl

theorem enatHomeomorphOnePoint_symm_eq_infty_iff (x : ℕ∞) :
    enatHomeomorphOnePoint.symm x = OnePoint.infty ↔ x = ⊤ := by
  rw [Homeomorph.symm_apply_eq]
  rfl

section Nbhd

variable {I : Type u}

/-- The basic neighbourhood of `x` in the box product of copies of `ℕ∞`: finite coordinates of `x`
are frozen, and where `x i = ⊤` the coordinate must be at least `k i`. -/
def nbhd (x : I → ℕ∞) (k : I → ℕ) : Set (I → ℕ∞) :=
  {y | ∀ i, (x i ≠ ⊤ → y i = x i) ∧ (x i = ⊤ → (k i : ℕ∞) ≤ y i)}

theorem mem_nbhd_self (x : I → ℕ∞) (k : I → ℕ) : x ∈ nbhd x k := fun i =>
  ⟨fun _ => rfl, fun h => by simp [h]⟩

theorem nbhd_antitone (x : I → ℕ∞) {k k' : I → ℕ} (h : k ≤ k') : nbhd x k' ⊆ nbhd x k :=
  fun _ hy i => ⟨(hy i).1, fun hx => (Nat.cast_le.2 (h i)).trans ((hy i).2 hx)⟩

theorem eq_of_mem_nbhd {x y : I → ℕ∞} {k : I → ℕ} (hy : y ∈ nbhd x k) {i : I} (hi : x i ≠ ⊤) :
    y i = x i :=
  (hy i).1 hi

theorem isOpen_Ici_natCast (k : ℕ) : IsOpen (Ici (k : ℕ∞)) := by
  cases k with
  | zero => simp
  | succ k =>
    have : Ici ((k + 1 : ℕ) : ℕ∞) = Ioi (k : ℕ∞) := by
      ext y
      simp only [mem_Ici, mem_Ioi]
      rw [Nat.cast_add_one]
      exact ENat.add_one_le_iff (ENat.natCast_ne_top k)
    rw [this]
    exact isOpen_Ioi

theorem exists_Ici_subset {U : Set ℕ∞} (hU : IsOpen U) (h : ⊤ ∈ U) :
    ∃ k : ℕ, Ici (k : ℕ∞) ⊆ U := by
  obtain ⟨a, ha, hsub⟩ := (nhds_top_basis (α := ℕ∞)).mem_iff.1 (hU.mem_nhds h)
  obtain ⟨n, rfl⟩ := ENat.ne_top_iff_exists.1 ha.ne
  refine ⟨n + 1, fun y hy => hsub ?_⟩
  rw [mem_Ioi]
  rw [mem_Ici, Nat.cast_add_one] at hy
  exact (ENat.add_one_le_iff (ENat.natCast_ne_top n)).1 hy

/-- `nbhd x k` is a box of open sets. -/
theorem nbhd_eq_pi (x : I → ℕ∞) (k : I → ℕ) :
    nbhd x k = Set.pi univ fun i => if x i = ⊤ then Ici (k i : ℕ∞) else {x i} := by
  ext y
  simp only [nbhd, mem_ofPred_eq, Set.mem_pi, mem_univ, true_implies]
  refine forall_congr' fun i => ?_
  by_cases h : x i = ⊤ <;> simp [h]

theorem isOpen_nbhd (x : I → ℕ∞) (k : I → ℕ) :
    IsOpen[boxTopology fun _ : I => ℕ∞] (nbhd x k) := by
  rw [nbhd_eq_pi]
  refine isOpen_pi fun i => ?_
  by_cases h : x i = ⊤
  · simpa [h] using isOpen_Ici_natCast (k i)
  · simpa [h] using ENat.isOpen_singleton h

theorem exists_nbhd_subset {x : I → ℕ∞} {s : Set (I → ℕ∞)}
    (hs : s ∈ @nhds _ (boxTopology fun _ : I => ℕ∞) x) : ∃ k : I → ℕ, nbhd x k ⊆ s := by
  obtain ⟨U, hU, hx, hsub⟩ := mem_nhds_iff.1 hs
  have : ∀ i, ∃ k : ℕ, x i = ⊤ → Ici (k : ℕ∞) ⊆ U i := fun i => by
    by_cases h : x i = ⊤
    · obtain ⟨k, hk⟩ := exists_Ici_subset (hU i) (h ▸ hx i (mem_univ i))
      exact ⟨k, fun _ => hk⟩
    · exact ⟨0, fun h' => absurd h' h⟩
  choose k hk using this
  refine ⟨k, fun y hy => hsub fun i _ => ?_⟩
  by_cases h : x i = ⊤
  · exact hk i h ((hy i).2 h)
  · rw [(hy i).1 h]
    exact hx i (mem_univ i)

end Nbhd

section Transport

variable {I : Type u} {J : Type v}

/-- The map `□^I ℕ∞ → □^J (OnePoint ℕ)` that applies the homeomorphism coordinatewise and extends
along `φ : I → J` by `∞`. -/
noncomputable def transport (φ : I → J) (f : I → ℕ∞) : J → OnePoint ℕ :=
  Function.extend φ (fun i => enatHomeomorphOnePoint.symm (f i)) fun _ => OnePoint.infty

theorem transport_apply {φ : I → J} (hφ : Injective φ) (f : I → ℕ∞) (i : I) :
    transport φ f (φ i) = enatHomeomorphOnePoint.symm (f i) :=
  hφ.extend_apply _ _ _

theorem transport_apply_of_notMem {φ : I → J} (f : I → ℕ∞) {j : J} (hj : j ∉ range φ) :
    transport φ f j = OnePoint.infty :=
  Function.extend_apply' _ _ _ hj

theorem transport_injective {φ : I → J} (hφ : Injective φ) : Injective (transport φ) :=
  fun f g h => funext fun i => enatHomeomorphOnePoint.symm.injective <| by
    simpa [transport_apply hφ] using congrFun h (φ i)

/-- Transport along an injection is a closed embedding of box products. -/
theorem isClosedEmbedding_transport {φ : I → J} (hφ : Injective φ) :
    @IsClosedEmbedding _ _ (boxTopology fun _ : I => ℕ∞) (boxTopology fun _ : J => OnePoint ℕ)
      (transport φ) := by
  have h1 : @IsClosedEmbedding _ _ (boxTopology fun _ : I => ℕ∞)
      (boxTopology fun _ : I => OnePoint ℕ)
      (Pi.map fun _ : I => (enatHomeomorphOnePoint.symm : ℕ∞ → OnePoint ℕ)) :=
    isClosedEmbedding_map fun _ => enatHomeomorphOnePoint.symm.isClosedEmbedding
  have h2 := isClosedEmbedding_extend (Z := OnePoint ℕ) hφ OnePoint.infty
  let : TopologicalSpace (I → ℕ∞) := boxTopology fun _ : I => ℕ∞
  let : TopologicalSpace (I → OnePoint ℕ) := boxTopology fun _ : I => OnePoint ℕ
  let : TopologicalSpace (J → OnePoint ℕ) := boxTopology fun _ : J => OnePoint ℕ
  exact h2.comp h1

/-- The support of the transport is the image of the support. -/
theorem transport_ne_infty_iff {φ : I → J} (hφ : Injective φ) (f : I → ℕ∞) (j : J) :
    transport φ f j ≠ OnePoint.infty ↔ ∃ i, φ i = j ∧ f i ≠ ⊤ := by
  by_cases hj : ∃ i, φ i = j
  · obtain ⟨i, rfl⟩ := hj
    rw [transport_apply hφ, Ne, enatHomeomorphOnePoint_symm_eq_infty_iff]
    exact ⟨fun h => ⟨i, rfl, h⟩, fun ⟨i', hi', h⟩ => hφ hi' ▸ h⟩
  · rw [transport_apply_of_notMem f hj]
    simp only [ne_eq, not_true_eq_false, false_iff, not_exists, not_and]
    exact fun i hi => absurd ⟨i, hi⟩ hj

/-- The `Σ`-product of copies of `ℕ∞`: functions with countable support (the coordinates that are
not `⊤`), with the subspace topology of the box product. -/
abbrev CountableSupport (I : Type u) : Type u := {f : I → ℕ∞ // {i | f i ≠ ⊤}.Countable}

/-- The topology of `CountableSupport I`, induced from the box topology. -/
abbrev countableSupportTopology (I : Type u) : TopologicalSpace (CountableSupport I) :=
  induced Subtype.val (boxTopology fun _ : I => ℕ∞)

/-- Transport maps countable-support functions to countable-support functions. -/
noncomputable def sigmaTransport {φ : I → J} (hφ : Injective φ) (f : CountableSupport I) :
    {g : J → OnePoint ℕ // {j | g j ≠ OnePoint.infty}.Countable} :=
  ⟨transport φ f.val, by
    refine (f.property.image φ).mono ?_
    intro j hj
    obtain ⟨i, hi, hfi⟩ := (transport_ne_infty_iff hφ f.val j).1 hj
    exact ⟨i, hfi, hi⟩⟩

/-- Transport restricts to a closed embedding of the `Σ`-products (countable-support subspaces of
the box products). -/
theorem isClosedEmbedding_sigmaTransport {φ : I → J} (hφ : Injective φ) :
    @IsClosedEmbedding _ _ (countableSupportTopology I)
      (induced Subtype.val (boxTopology fun _ : J => OnePoint ℕ)) (sigmaTransport hφ) := by
  let tI : TopologicalSpace (CountableSupport I) := countableSupportTopology I
  let tJ : TopologicalSpace {g : J → OnePoint ℕ // {j | g j ≠ OnePoint.infty}.Countable} :=
    induced Subtype.val (boxTopology fun _ : J => OnePoint ℕ)
  have hG := isClosedEmbedding_transport hφ
  have hval : Continuous[tJ, boxTopology fun _ : J => OnePoint ℕ]
      (Subtype.val : {g : J → OnePoint ℕ // {j | g j ≠ OnePoint.infty}.Countable} → _) :=
    continuous_induced_dom
  have hvalI : @IsInducing _ _ tI (boxTopology fun _ : I => ℕ∞)
      (Subtype.val : CountableSupport I → _) :=
    @IsInducing.mk _ _ tI (boxTopology fun _ : I => ℕ∞) _ rfl
  let : TopologicalSpace (I → ℕ∞) := boxTopology fun _ : I => ℕ∞
  let : TopologicalSpace (J → OnePoint ℕ) := boxTopology fun _ : J => OnePoint ℕ
  have hcomp : IsInducing (Subtype.val ∘ sigmaTransport hφ) := hG.isInducing.comp hvalI
  have hF : Continuous[tI, tJ] (sigmaTransport hφ) := continuous_induced_rng.2 hcomp.continuous
  have hinj : Injective (sigmaTransport hφ) := fun f g h =>
    Subtype.ext (transport_injective hφ (congrArg Subtype.val h))
  have hrange : range (sigmaTransport hφ) = Subtype.val ⁻¹' range (transport φ) := by
    ext g
    constructor
    · rintro ⟨f, rfl⟩
      exact ⟨f.val, rfl⟩
    · rintro ⟨f, hf⟩
      have hc : {i | f i ≠ ⊤}.Countable := by
        refine (g.property.preimage hφ).mono fun i hi => ?_
        have : transport φ f (φ i) ≠ OnePoint.infty := by
          rw [transport_apply hφ, Ne, enatHomeomorphOnePoint_symm_eq_infty_iff]
          exact hi
        simpa [hf] using this
      exact ⟨⟨f, hc⟩, Subtype.ext hf⟩
  refine @IsClosedEmbedding.mk _ _ tI tJ _
    (@IsEmbedding.mk _ _ tI tJ _ (IsInducing.of_comp hF hval hcomp) hinj) ?_
  rw [hrange]
  exact hG.isClosed_range.preimage hval

end Transport

end TopologyByExample.BoxProduct

end

end _Consolidated_002
