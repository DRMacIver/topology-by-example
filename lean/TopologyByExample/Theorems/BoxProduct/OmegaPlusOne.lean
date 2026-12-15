/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BoxProduct.Basic
public import Mathlib.Topology.Instances.ENat
public import Mathlib.Order.SuccPred.ENat
public import Mathlib.Topology.Order.Compact
public import Mathlib.Data.ENat.Lattice
public import Mathlib.Topology.Compactification.OnePoint.Basic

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
