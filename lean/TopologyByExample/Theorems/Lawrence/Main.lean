/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.ENat.Lattice
public import Mathlib.Order.SuccPred.ENat
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Instances.ENat
public import Mathlib.Topology.Order.Compact
public import TopologyByExample.Theorems.Lawrence.Code
public import TopologyByExample.Theorems.SparseTwin008

/-!
# `TopologyByExample.Theorems.Lawrence.Main`

Sparse DAG bundle of 3 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.BoxProduct.OmegaPlusOne
section _Consolidated_001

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
end _Consolidated_001

-- Source: TopologyByExample.Theorems.Lawrence.Closed
section _Consolidated_002

/-!
# The clopen sets of Lawrence's argument

This file is part of the reorganisation of the argument of L. B. Lawrence, *Failure of normality
in the box product of uncountably many real lines*, Trans. Amer. Math. Soc. 348 (1996) 187-203 (no
claim of novelty). It studies, in the box product `Idx → ℕ∞`, the sets attached to a code `c`:

* `U B c`: the points that agree with `pt B c` on the columns `b ∈ u e` of each row
  `e ∈ Lim γ_c`, are at least `M_{c|e}((e, b), n_e) + 1` on the other columns of those rows,
  and differ from `pt B c` on row `0` below `γ_c` only at finitely many isolated positions;
* `V B c`: the points of `U B c` that are at least `pt B c` on row `0` below `γ_c`;
* `D P B c`: the union of the `V B d` over the nodes `d` with `c ≺ d`;
* `W B c`: the intersection of the `U B (c|ε)` over `ε ∈ Lim γ_c`.

The main results are:

* `isOpen_U`, `isClosed_U` (C1): for a node `c`, `U B c` is clopen;
* `pt_mem_V`, `U_subset_U`, `disjoint_U_of_not_le`, `le_of_pt_mem_U` (C2);
* `isOpen_W` (C3);
* `notMem_closure_D` (C4) and `isClosed_D` (C5);
* `isClosed_nodePoints` (C6): the set of points of nodes is closed;
* `isOpen_O`, `mem_O_self`, `disjoint_O_endPoints` and `nodePoints_disjoint_closure_endPoints`
  (C7): the points of nodes are not in the closure of the points of ends.

All topological statements refer to the box topology `boxTopology fun _ : Idx => ℕ∞`.

This file was written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Lawrence

open Order Set Topology
open OmegaOne (toOrd)
open BoxProduct (boxTopology nbhd mem_nbhd_self isOpen_nbhd exists_nbhd_subset eq_of_mem_nbhd
  nbhd_antitone)
open scoped Ordinal

/-- The box topology on `Idx → ℕ∞`. -/
local notation "𝒯" => boxTopology fun _ : Idx => ℕ∞

/-! ### Neighbourhoods in the box product -/

/-- A set is open in the box topology if it contains a basic neighbourhood of each of its
points. -/
theorem isOpen_of_forall_nbhd {S : Set (Idx → ℕ∞)}
    (h : ∀ x ∈ S, ∃ k : Idx → ℕ, nbhd x k ⊆ S) : IsOpen[𝒯] S := by
  let : TopologicalSpace (Idx → ℕ∞) := 𝒯
  refine isOpen_iff_mem_nhds.2 fun x hx => ?_
  obtain ⟨k, hk⟩ := h x hx
  exact Filter.mem_of_superset ((isOpen_nbhd x k).mem_nhds (mem_nbhd_self x k)) hk

/-- A set is closed in the box topology if each point outside it has a basic neighbourhood
missing it. -/
theorem isClosed_of_forall_nbhd {S : Set (Idx → ℕ∞)}
    (h : ∀ x ∉ S, ∃ k : Idx → ℕ, nbhd x k ⊆ Sᶜ) : IsClosed[𝒯] S := by
  let : TopologicalSpace (Idx → ℕ∞) := 𝒯
  exact isOpen_compl_iff.1 (isOpen_of_forall_nbhd h)

/-- Closure in the box topology: every basic neighbourhood meets the set. -/
theorem mem_closure_iff_nbhd {S : Set (Idx → ℕ∞)} {x : Idx → ℕ∞} :
    x ∈ closure[𝒯] S ↔ ∀ k : Idx → ℕ, (nbhd x k ∩ S).Nonempty := by
  let : TopologicalSpace (Idx → ℕ∞) := 𝒯
  rw [mem_closure_iff_nhds]
  refine ⟨fun h k => h _ ((isOpen_nbhd x k).mem_nhds (mem_nbhd_self x k)), fun h t ht => ?_⟩
  obtain ⟨k, hk⟩ := exists_nbhd_subset ht
  exact (h k).mono (inter_subset_inter_left _ hk)

/-- A point of `OmegaOne` at a countable ordinal. -/
theorem exists_toOrd_eq {ε : Ordinal.{0}} (h : ε < ω₁) : ∃ e : OmegaOne, toOrd e = ε :=
  ⟨OmegaOne.mk ⟨ε, h⟩, OmegaOne.toOrd_mk _⟩

/-! ### The sets `U`, `V`, `D` and `W` -/

variable (P : Set (Set OmegaOne)) (B : Set OmegaOne → Idx → ℕ)

/-- The value `M_{c|e}((e, b), n_e)` at column `b` of row `e` (the value of `pt B c` there when
`e ∈ Lim γ_c` and `b ∈ u_c e`). -/
def rowVal (c : Code) (e b : OmegaOne) : ℕ :=
  M B (c.restrict (toOrd e)) (.inr (e, b)) (idx c.r (toOrd e))

/-- The deviation set: the positions of row `0` below `γ_c` where `x` differs from `pt B c`. -/
def dev (c : Code) (x : Idx → ℕ∞) : Set OmegaOne :=
  {y | toOrd y < c.γ ∧ x (.inl y) ≠ pt B c (.inl y)}

/-- Conditions (U1) and (U2): on each row `e ∈ Lim γ_c`, `x` equals `rowVal` at the columns of
`u_c e` and is above it at the others. -/
def RowCond (c : Code) (x : Idx → ℕ∞) : Prop :=
  ∀ e b, toOrd e ∈ Lim c.γ → (b ∈ c.u (toOrd e) → x (.inr (e, b)) = rowVal B c e b) ∧
    (b ∉ c.u (toOrd e) → ((rowVal B c e b + 1 : ℕ) : ℕ∞) ≤ x (.inr (e, b)))

/-- The set `U(c)`: (U1), (U2), and (U3) the deviation set is finite and consists of isolated
ordinals. -/
def U (c : Code) : Set (Idx → ℕ∞) :=
  {x | RowCond B c x ∧ (dev B c x).Finite ∧ ∀ y ∈ dev B c x, ¬ IsSuccLimit (toOrd y)}

/-- The set `V(c)`: the points of `U(c)` that are at least `pt B c` on row `0` below `γ_c`. -/
def V (c : Code) : Set (Idx → ℕ∞) :=
  {x | x ∈ U B c ∧ ∀ y, toOrd y < c.γ → pt B c (.inl y) ≤ x (.inl y)}

/-- The set `D(c)`: the union of the `V(d)` over the nodes `d` with `c ≺ d`. -/
def D (c : Code) : Set (Idx → ℕ∞) :=
  {x | ∃ d, d.IsNode P ∧ c.Lt d ∧ x ∈ V B d}

/-- The set `W(c)`: the intersection of the `U(c|ε)` over `ε ∈ Lim γ_c`. -/
def W (c : Code) : Set (Idx → ℕ∞) :=
  ⋂ ε ∈ Lim c.γ, U B (c.restrict ε)

/-- The neighbourhood code used for `U(c)`: it bounds row `0` by `pt B c + 1` and each column by
`rowVal + 1`. -/
def kU (c : Code) : Idx → ℕ
  | .inl y => (pt B c (.inl y)).toNat + 1
  | .inr (e, b) => rowVal B c e b + 1

/-- The points of the nodes. -/
def nodePoints : Set (Idx → ℕ∞) := {x | ∃ c, c.IsNode P ∧ x = pt B c}

/-- The points of the ends. -/
def endPoints : Set (Idx → ℕ∞) := {x | ∃ c, c.IsEnd P ∧ x = pt B c}

/-- The open set `O_c := U(c) \ D(c)` of C7. -/
def O (c : Code) : Set (Idx → ℕ∞) := U B c \ D P B c

variable {P B}
variable {c d : Code} {x y : Idx → ℕ∞} {k : Idx → ℕ} {ε : Ordinal.{0}}

/-- `pt B c` at a column `b ∈ u e` of a row `e ∈ Lim γ_c` is `rowVal`. -/
theorem pt_inr_eq_rowVal {e b : OmegaOne} (he : toOrd e ∈ Lim c.γ) (hb : b ∈ c.u (toOrd e)) :
    pt B c (.inr (e, b)) = rowVal B c e b :=
  pt_inr_of_mem he hb

/-- `rowVal` agrees for `c ≼ d` on the rows of `c`. -/
theorem Code.Le.rowVal_eq (h : c.Le d) {e : OmegaOne} (he : toOrd e ∈ Lim c.γ) (b : OmegaOne) :
    rowVal B d e b = rowVal B c e b := by
  rw [rowVal, rowVal, h.M_restrict_eq he.2.le, h.idx_eq he]

/-- `V(c) ⊆ U(c)`. -/
theorem V_subset_U : V B c ⊆ U B c := fun _ hx => hx.1

/-- A point of `U(c)` agrees with `pt B c` at the limit positions of row `0` below `γ_c`. -/
theorem eq_pt_of_mem_U (hx : x ∈ U B c) {y : OmegaOne} (hy : toOrd y < c.γ)
    (hl : IsSuccLimit (toOrd y)) : x (.inl y) = pt B c (.inl y) := by
  by_contra hne
  exact hx.2.2 y ⟨hy, hne⟩ hl

/-! ### C1: `U(c)` is clopen -/

/-- (U1), (U2) pass to the points of a neighbourhood whose code dominates `rowVal + 1`. -/
theorem RowCond.of_mem_nbhd (hx : RowCond B c x) (hy : y ∈ nbhd x k)
    (hk : ∀ e b, rowVal B c e b + 1 ≤ k (.inr (e, b))) : RowCond B c y := by
  intro e b he
  obtain ⟨h1, h2⟩ := hx e b he
  refine ⟨fun hb => ?_, fun hb => ?_⟩
  · rw [eq_of_mem_nbhd hy (by rw [h1 hb]; exact ENat.natCast_ne_top _)]
    exact h1 hb
  · by_cases hxt : x (.inr (e, b)) = ⊤
    · exact (Nat.cast_le.2 (hk e b)).trans ((hy _).2 hxt)
    · rw [eq_of_mem_nbhd hy hxt]
      exact h2 hb

/-- (U1), (U2) pass back from the points of a neighbourhood whose code dominates
`rowVal + 1`. -/
theorem RowCond.of_mem_nbhd_rev (hy : RowCond B c y) (hyx : y ∈ nbhd x k)
    (hk : ∀ e b, rowVal B c e b + 1 ≤ k (.inr (e, b))) : RowCond B c x := by
  intro e b he
  obtain ⟨h1, h2⟩ := hy e b he
  refine ⟨fun hb => ?_, fun hb => ?_⟩
  · by_cases hxt : x (.inr (e, b)) = ⊤
    · have := (hyx _).2 hxt
      rw [h1 hb, Nat.cast_le] at this
      exact absurd (hk e b) (by omega)
    · rw [← eq_of_mem_nbhd hyx hxt]
      exact h1 hb
  · by_cases hxt : x (.inr (e, b)) = ⊤
    · rw [hxt]
      exact le_top
    · rw [← eq_of_mem_nbhd hyx hxt]
      exact h2 hb

/-- For a node, the deviation set can only shrink in a basic neighbourhood. -/
theorem dev_subset_of_mem_nbhd (hc : c.IsNode P) (hy : y ∈ nbhd x k) :
    dev B c y ⊆ dev B c x := by
  rintro z ⟨hz, hne⟩
  refine ⟨hz, fun heq => hne ?_⟩
  rw [eq_of_mem_nbhd hy (by rw [heq]; exact pt_inl_ne_top hc hz), heq]

/-- For a node, the deviation set can only grow in a basic neighbourhood whose code dominates
`kU`. -/
theorem dev_subset_of_mem_nbhd_kU (hc : c.IsNode P) (hy : y ∈ nbhd x k) (hk : kU B c ≤ k) :
    dev B c x ⊆ dev B c y := by
  rintro z ⟨hz, hne⟩
  refine ⟨hz, fun heq => ?_⟩
  by_cases hxt : x (.inl z) = ⊤
  · have h1 := (hy (.inl z)).2 hxt
    have h2 : (pt B c (.inl z)).toNat + 1 ≤ k (.inl z) := hk (.inl z)
    obtain ⟨m, hm⟩ := ENat.ne_top_iff_exists.1 (pt_inl_ne_top (B := B) hc hz)
    rw [heq, ← hm, Nat.cast_le] at h1
    rw [← hm, ENat.toNat_natCast] at h2
    omega
  · exact hne (by rw [← eq_of_mem_nbhd hy hxt]; exact heq)

/-- **C1**: for a node `c` and `x ∈ U(c)`, every basic neighbourhood of `x` whose code dominates
`rowVal + 1` lies in `U(c)`. -/
theorem nbhd_subset_U (hc : c.IsNode P) (hx : x ∈ U B c)
    (hk : ∀ e b, rowVal B c e b + 1 ≤ k (.inr (e, b))) : nbhd x k ⊆ U B c :=
  fun _ hy => ⟨hx.1.of_mem_nbhd hy hk, hx.2.1.subset (dev_subset_of_mem_nbhd hc hy),
    fun z hz => hx.2.2 z (dev_subset_of_mem_nbhd hc hy hz)⟩

/-- **C1**: for a node `c` and `x ∉ U(c)`, the basic neighbourhood of `x` with code `kU B c`
misses `U(c)`. -/
theorem nbhd_kU_subset_compl_U (hc : c.IsNode P) (hx : x ∉ U B c) :
    nbhd x (kU B c) ⊆ (U B c)ᶜ := fun _ hy hyU =>
  hx ⟨hyU.1.of_mem_nbhd_rev hy fun _ _ => le_rfl,
    hyU.2.1.subset (dev_subset_of_mem_nbhd_kU hc hy le_rfl),
    fun z hz => hyU.2.2 z (dev_subset_of_mem_nbhd_kU hc hy le_rfl hz)⟩

/-- **C1**: `U(c)` is open for a node `c`. -/
theorem isOpen_U (hc : c.IsNode P) : IsOpen[𝒯] (U B c) :=
  isOpen_of_forall_nbhd fun _ hx => ⟨kU B c, nbhd_subset_U hc hx fun _ _ => le_rfl⟩

/-- **C1**: `U(c)` is closed for a node `c`. -/
theorem isClosed_U (hc : c.IsNode P) : IsClosed[𝒯] (U B c) :=
  isClosed_of_forall_nbhd fun _ hx => ⟨kU B c, nbhd_kU_subset_compl_U hc hx⟩

/-! ### C2: points, inclusions and branching -/

/-- **C2(a)**: if `c ≼ d` with `d` a precode, then `pt B d ∈ V(c)`. (No hypothesis on `c` is
needed; for an end `d` this is step 1 of C7.) -/
theorem pt_mem_V (hd : d.IsPrecode P) (h : c.Le d) : pt B d ∈ V B c := by
  refine ⟨⟨fun e b he => ⟨fun hb => ?_, fun hb => ?_⟩, h.finite_setOf_pt_inl_ne hd,
    fun y hy => h.not_isSuccLimit_of_pt_inl_ne hd hy.1 hy.2⟩, fun y hy => h.pt_inl_le hy⟩
  · rw [h.pt_inr_eq he, pt_inr_eq_rowVal he hb]
  · rw [h.pt_inr_eq he, pt_inr_eq_top_of_notMem_u hb]
    exact le_top

/-- **C2(a)**: if `c ≼ d` with `d` a precode, then `pt B d ∈ U(c)`. -/
theorem pt_mem_U (hd : d.IsPrecode P) (h : c.Le d) : pt B d ∈ U B c :=
  (pt_mem_V hd h).1

/-- **C2(d)**: the point of a precode lies in its own `V`. -/
theorem Code.IsPrecode.pt_mem_V (hc : c.IsPrecode P) : pt B c ∈ V B c :=
  Lawrence.pt_mem_V hc (Code.Le.refl c)

/-- **C2(a)**: if `c ≼ d` with `d` a precode, then `U(d) ⊆ U(c)`. -/
theorem U_subset_U (hd : d.IsPrecode P) (h : c.Le d) : U B d ⊆ U B c := by
  rintro x ⟨hr, hf, hl⟩
  have hsub : dev B c x ⊆
      dev B d x ∪ {y | toOrd y < c.γ ∧ pt B d (.inl y) ≠ pt B c (.inl y)} := by
    rintro y ⟨hy, hne⟩
    by_cases heq : x (.inl y) = pt B d (.inl y)
    · exact Or.inr ⟨hy, fun h' => hne (heq.trans h')⟩
    · exact Or.inl ⟨hy.trans_le h.γ_le, heq⟩
  refine ⟨fun e b he => ?_, (hf.union (h.finite_setOf_pt_inl_ne hd)).subset hsub, fun y hy => ?_⟩
  · obtain ⟨h1, h2⟩ := hr e b (Lim_mono h.γ_le he)
    rw [h.rowVal_eq he, ← h.u_eqOn he] at h1 h2
    exact ⟨h1, h2⟩
  · rcases hsub hy with hy' | hy'
    · exact hl y hy'
    · exact h.not_isSuccLimit_of_pt_inl_ne hd hy'.1 hy'.2

/-- **C2(a)**: if `c ≼ d` with `d` a precode, then `V(d) ⊆ U(c)`. -/
theorem V_subset_U_of_le (hd : d.IsPrecode P) (h : c.Le d) : V B d ⊆ U B c :=
  V_subset_U.trans (U_subset_U hd h)

/-- **C2(b)**: if two precodes `c`, `d` have equivalent restrictions to a common level
`ε ∈ Lim γ_c ∩ Lim γ_d` and disagree at `ε`, then `U(c)` and `U(d)` are disjoint. -/
theorem disjoint_U_of_disagree (hc : c.IsPrecode P) (hd : d.IsPrecode P) (hεc : ε ∈ Lim c.γ)
    (hεd : ε ∈ Lim d.γ) (heq : (c.restrict ε).Equiv (d.restrict ε))
    (hne : c.r ε ≠ d.r ε ∨ c.u ε ≠ d.u ε) : Disjoint (U B c) (U B d) := by
  obtain ⟨e, he⟩ := exists_toOrd_eq (hεc.2.trans hc.lt_omega_one)
  have hM : M B (c.restrict ε) = M B (d.restrict ε) := heq.M_eq
  have hec : toOrd e ∈ Lim c.γ := he ▸ hεc
  have hed : toOrd e ∈ Lim d.γ := he ▸ hεd
  rw [Set.disjoint_left]
  intro x hxc hxd
  by_cases hr : c.r ε = d.r ε
  · have hu : c.u ε ≠ d.u ε := hne.resolve_left (not_not.2 hr)
    have hidx : idx c.r ε = idx d.r ε := idx_congr (heq.le.r_eqOn : EqOn c.r d.r (Lim ε)) hr
    have hrow : ∀ b, rowVal B c e b = rowVal B d e b := fun b => by
      unfold rowVal
      rw [he, hM, hidx]
    obtain ⟨b, hb⟩ : ∃ b, ¬ (b ∈ c.u ε ↔ b ∈ d.u ε) := by
      by_contra h
      push Not at h
      exact hu (Set.ext h)
    by_cases hbc : b ∈ c.u ε
    · have hbd : b ∉ d.u ε := fun h => hb ⟨fun _ => h, fun _ => hbc⟩
      have h1 := (hxc.1 e b hec).1 (by rw [he]; exact hbc)
      have h2 := (hxd.1 e b hed).2 (by rw [he]; exact hbd)
      rw [h1, ← hrow, Nat.cast_le] at h2
      omega
    · have hbd : b ∈ d.u ε := by
        by_contra h
        exact hb ⟨fun h' => absurd h' hbc, fun h' => absurd h' h⟩
      have h1 := (hxd.1 e b hed).1 (by rw [he]; exact hbd)
      have h2 := (hxc.1 e b hec).2 (by rw [he]; exact hbc)
      rw [h1, hrow, Nat.cast_le] at h2
      omega
  · have h1 := eq_pt_of_mem_U hxc hec.2 hec.1
    have h2 := eq_pt_of_mem_U hxd hed.2 hed.1
    rw [pt_inl_of_mem_Lim hc hec] at h1
    rw [pt_inl_of_mem_Lim hd hed, h1, he, hM, Nat.cast_inj] at h2
    have hfd : FiniteFibres (d.restrict ε).γ (d.restrict ε).r :=
      hd.precode.finiteFibres_of_mem ε hεd
    have hi : idx c.r ε = idx d.r ε := M_injective hfd h2
    have hσ : sigma c.r ε = sigma d.r ε := heq.sigma_eq
    refine hr ?_
    rw [← hc.precode.sigma_idx hεc, ← hd.precode.sigma_idx hεd, hσ, hi]

/-- **C2(b)**: the sets `U` of two incomparable precodes are disjoint. -/
theorem disjoint_U_of_not_le (hc : c.IsPrecode P) (hd : d.IsPrecode P)
    (h : ¬ (c.Le d ∨ d.Le c)) : Disjoint (U B c) (U B d) := by
  obtain ⟨ε, hε, hne, -, heq, -⟩ := Code.exists_least_disagreement hc hd h
  exact disjoint_U_of_disagree hc hd (Lim_mono (min_le_left _ _) hε)
    (Lim_mono (min_le_right _ _) hε) heq hne

/-- **C2(c)**: for precodes, `pt B d ∈ U(c)` implies `c ≼ d`. -/
theorem le_of_pt_mem_U (hc : c.IsPrecode P) (hd : d.IsPrecode P) (h : pt B d ∈ U B c) :
    c.Le d := by
  by_contra hcd
  by_cases hdc : d.Le c
  · rcases hdc.γ_le.lt_or_eq with hlt | heq
    · obtain ⟨e, he⟩ := exists_toOrd_eq hd.lt_omega_one
      have hmem : toOrd e ∈ Lim c.γ := he ▸ ⟨hd.isSuccLimit, hlt⟩
      have := eq_pt_of_mem_U h hmem.2 hmem.1
      rw [pt_inl_eq_top (he ▸ le_rfl : d.γ ≤ toOrd e), pt_inl_of_mem_Lim hc hmem] at this
      exact ENat.natCast_ne_top _ this.symm
    · exact hcd ⟨heq.ge, fun x hx => (hdc.r_eqOn (by rwa [heq])).symm,
        fun x hx => (hdc.u_eqOn (by rwa [heq])).symm⟩
  · exact Set.disjoint_left.1 (disjoint_U_of_not_le hc hd (not_or.2 ⟨hcd, hdc⟩)) h
      (pt_mem_U hd (Code.Le.refl d))

/-- **C2(d)**: for precodes, `pt B d ∈ U(c) ↔ c ≼ d`. -/
theorem pt_mem_U_iff (hc : c.IsPrecode P) (hd : d.IsPrecode P) : pt B d ∈ U B c ↔ c.Le d :=
  ⟨le_of_pt_mem_U hc hd, pt_mem_U hd⟩

/-- **C2(d)**: for precodes, `U(d) ⊆ U(c) ↔ c ≼ d`. -/
theorem U_subset_U_iff (hc : c.IsPrecode P) (hd : d.IsPrecode P) : U B d ⊆ U B c ↔ c.Le d :=
  ⟨fun h => le_of_pt_mem_U hc hd (h (pt_mem_U hd (Code.Le.refl d))), U_subset_U hd⟩


/-! ### C3: `W(c)` is open -/

/-- Membership in `W(c)`. -/
theorem mem_W : x ∈ W B c ↔ ∀ ε ∈ Lim c.γ, x ∈ U B (c.restrict ε) := mem_iInter₂

/-- **C3**: `W(c)` is open for every precode `c`. -/
theorem isOpen_W (hc : c.IsPrecode P) : IsOpen[𝒯] (W B c) := by
  refine isOpen_of_forall_nbhd fun x hx => ⟨kU B c, fun y hy => ?_⟩
  rw [mem_W] at hx ⊢
  exact fun ε hε => nbhd_subset_U (hc.restrict hε) (hx ε hε) (fun _ _ => le_rfl) hy

/-- The point of a precode lies in its `W`. -/
theorem pt_mem_W (hc : c.IsPrecode P) : pt B c ∈ W B c :=
  mem_W.2 fun _ hε => pt_mem_U hc (Code.restrict_le hε.2.le)

/-! ### C4 and C5: `D(c)` is closed -/

/-- `D(c) ⊆ U(c)`. -/
theorem D_subset_U : D P B c ⊆ U B c := fun _ ⟨_, hd, hcd, hz⟩ =>
  V_subset_U_of_le hd.toIsPrecode hcd.le hz

/-- If `c ≺ d` with `c` a node and `d` a precode, then `d` lies above the successor of `c` at
level `n_{γ_c}(d)` with column set `u_d γ_c`. -/
theorem Code.IsNode.succ_le (hc : c.IsNode P) (hd : d.IsPrecode P) (h : c.Lt d) :
    (c.succ (idx d.r c.γ) (d.u c.γ)).Le d := by
  have hγ : c.γ ∈ Lim d.γ := ⟨hc.isSuccLimit, h.lt⟩
  refine ⟨add_omega0_le_of_lt hd.isSuccLimit h.lt, fun ε hε => ?_, fun ε hε => ?_⟩
  · rw [Code.succ_γ, Lim_add_omega0 hc.isSuccLimit] at hε
    rcases hε with rfl | hε
    · rw [Code.succ_r, succFun_self, ← hd.precode.sigma_idx hγ]
      exact (congrFun h.le.restrict_equiv.sigma_eq _).symm
    · rw [Code.succ_r, succFun_eqOn _ hε]
      exact h.le.r_eqOn hε
  · rw [Code.succ_γ, Lim_add_omega0 hc.isSuccLimit] at hε
    rcases hε with rfl | hε
    · rw [Code.succ_u_self]
    · rw [Code.succ_u, Function.update_of_ne hε.2.ne]
      exact h.le.u_eqOn hε

/-- For `c ≺ d` with `c` a node and `d` a node, the points of `V(d)` take the value
`M_c(γ_c, n_{γ_c}(d))` at position `γ_c` of row `0`. -/
theorem eq_M_of_mem_V (hc : c.IsNode P) (hd : d.IsNode P) (h : c.Lt d) {g : OmegaOne}
    (hg : toOrd g = c.γ) (hx : x ∈ V B d) : x (.inl g) = M B c (.inl g) (idx d.r c.γ) := by
  rw [eq_pt_of_mem_U hx.1 (hg ▸ h.lt) (hg ▸ hc.isSuccLimit),
    h.pt_inl_eq_M hd.toIsPrecode hc.isSuccLimit hg]

/-- **C4** (Lawrence's Lemma 5): if `c` is a node, `x ∈ U(c)` and `x` is `⊤` at position `γ_c`
of row `0`, then `x` is not in the closure of `D(c)`. -/
theorem notMem_closure_D (hc : c.IsNode P) {g : OmegaOne} (hg : toOrd g = c.γ)
    (hx : x ∈ U B c) (htop : x (.inl g) = ⊤) : x ∉ closure[𝒯] (D P B c) := by
  have hf := hc.finiteFibres
  have hr := hc.precode.toRegressive
  obtain ⟨m, hm⟩ : ∃ m, ∀ j, m ≤ j → ∀ y : OmegaOne, toOrd y = sigma c.r c.γ j →
      x (.inl y) = pt B c (.inl y) := by
    have hfin : {j | sigma c.r c.γ j ∈ toOrd '' dev B c x}.Finite :=
      (hx.2.1.image toOrd).preimage (injective_sigma hf).injOn
    obtain ⟨N, hN⟩ := hfin.bddAbove
    refine ⟨N + 1, fun j hj y hy => ?_⟩
    by_contra hne
    have hj' : j ∈ {j | sigma c.r c.γ j ∈ toOrd '' dev B c x} :=
      ⟨y, ⟨hy ▸ sigma_lt hr hf j, hne⟩, hy⟩
    exact absurd (hN hj') (by omega)
  rw [mem_closure_iff_nbhd]
  intro hcl
  obtain ⟨k, hk⟩ : ∃ k : Idx → ℕ, k (.inl g) = M B c (.inl g) m := ⟨fun _ => _, rfl⟩
  obtain ⟨x', hx'k, d, hd, hcd, hx'V⟩ := hcl k
  have hγ : c.γ ∈ Lim d.γ := ⟨hc.isSuccLimit, hcd.lt⟩
  have h4 := (hx'k (.inl g)).2 htop
  rw [eq_M_of_mem_V hc hd hcd hg hx'V, hk, Nat.cast_le] at h4
  have hmn : m ≤ idx d.r c.γ := (M_strictMono hf).le_iff_le.1 h4
  have hrd : d.r c.γ = sigma c.r c.γ (idx d.r c.γ) := by
    rw [← hd.precode.sigma_idx hγ]
    exact congrFun hcd.le.restrict_equiv.sigma_eq _
  obtain ⟨y, hy⟩ := exists_toOrd_eq ((sigma_lt hr hf (idx d.r c.γ)).trans hc.lt_omega_one)
  have hyc : toOrd y < c.γ := hy ▸ sigma_lt hr hf _
  have h5 : pt B c (.inl y) + 1 ≤ pt B d (.inl y) := by
    rw [hcd.le.pt_inl_eq_add hyc]
    gcongr
    exact Set.one_le_encard_iff_nonempty.2 ⟨c.γ, hγ, le_rfl, hrd.trans hy.symm⟩
  have h6 := hx'V.2 y (hyc.trans hcd.lt)
  have h7 := hm _ hmn y hy
  have hfin := pt_inl_ne_top (B := B) hc hyc
  rw [eq_of_mem_nbhd hx'k (h7 ▸ hfin), h7] at h6
  exact lt_irrefl _ ((ENat.add_one_le_iff hfin).1 (h5.trans h6))

/-- **C5** (Lawrence's Lemma 6): `D(c)` is closed for every node `c`. -/
theorem isClosed_D (hc : c.IsNode P) : IsClosed[𝒯] (D P B c) := by
  let : TopologicalSpace (Idx → ℕ∞) := 𝒯
  refine isClosed_of_closure_subset fun x hxcl => ?_
  have hx := mem_closure_iff_nbhd.1 hxcl
  have hxU : x ∈ U B c := by
    by_contra hxU
    obtain ⟨z, hz, hzD⟩ := hx (kU B c)
    exact nbhd_kU_subset_compl_U hc hxU hz (D_subset_U hzD)
  obtain ⟨g, hg⟩ := exists_toOrd_eq hc.lt_omega_one
  have hfin : x (.inl g) ≠ ⊤ := fun htop => notMem_closure_D hc hg hxU htop hxcl
  obtain ⟨x₀, hx₀, d₀, hd₀, hcd₀, hx₀V⟩ := hx 0
  obtain ⟨n, hn⟩ : ∃ n, n = idx d₀.r c.γ := ⟨_, rfl⟩
  have ha : x (.inl g) = M B c (.inl g) n := by
    rw [← eq_of_mem_nbhd hx₀ hfin, eq_M_of_mem_V hc hd₀ hcd₀ hg hx₀V, hn]
  obtain ⟨v, hv⟩ : ∃ v : Set OmegaOne, v = {b | x (.inr (g, b)) = M B c (.inr (g, b)) n} :=
    ⟨_, rfl⟩
  obtain ⟨k, hk⟩ : ∃ k : Idx → ℕ, ∀ e b, k (.inr (e, b)) = M B c (.inr (e, b)) n + 1 :=
    ⟨Sum.elim (fun _ => 0) fun p => M B c (.inr p) n + 1, fun _ _ => rfl⟩
  have claim : ∀ d, d.IsNode P → c.Lt d → ∀ z ∈ nbhd x k, z ∈ V B d →
      idx d.r c.γ = n ∧ d.u c.γ = v := by
    intro d hd hcd z hzk hzV
    have hi : idx d.r c.γ = n := by
      have := eq_M_of_mem_V hc hd hcd hg hzV
      rw [eq_of_mem_nbhd hzk hfin, ha, Nat.cast_inj] at this
      exact (M_injective hc.finiteFibres this).symm
    refine ⟨hi, Set.ext fun b => ?_⟩
    have hgL : toOrd g ∈ Lim d.γ := hg ▸ (⟨hc.isSuccLimit, hcd.lt⟩ : c.γ ∈ Lim d.γ)
    have hrow : rowVal B d g b = M B c (.inr (g, b)) n := by
      rw [rowVal, hg, hcd.le.restrict_equiv.M_eq, hi]
    obtain ⟨h1, h2⟩ := hzV.1.1 g b hgL
    rw [hrow, hg] at h1 h2
    rw [hv]
    change b ∈ d.u c.γ ↔ x (.inr (g, b)) = M B c (.inr (g, b)) n
    constructor
    · intro hb
      have hz := h1 hb
      by_cases hxt : x (.inr (g, b)) = ⊤
      · have := (hzk (.inr (g, b))).2 hxt
        rw [hz, Nat.cast_le, hk] at this
        omega
      · rw [← eq_of_mem_nbhd hzk hxt]
        exact hz
    · intro hb
      by_contra hbd
      have hz := h2 hbd
      rw [eq_of_mem_nbhd hzk (by rw [hb]; exact ENat.natCast_ne_top _), hb, Nat.cast_le] at hz
      omega
  obtain ⟨x₁, hx₁k, d₁, hd₁, hcd₁, hx₁V⟩ := hx k
  have hvP : v ∈ P := (claim d₁ hd₁ hcd₁ x₁ hx₁k hx₁V).2 ▸ hd₁.mem c.γ ⟨hc.isSuccLimit, hcd₁.lt⟩
  have hg' : (c.succ n v).IsNode P := hc.succ n hvP
  have hle : ∀ d, d.IsNode P → c.Lt d → ∀ z ∈ nbhd x k, z ∈ V B d → (c.succ n v).Le d := by
    intro d hd hcd z hzk hzV
    obtain ⟨hi, hu⟩ := claim d hd hcd z hzk hzV
    rw [← hi, ← hu]
    exact hc.succ_le hd.toIsPrecode hcd
  have hxU' : x ∈ U B (c.succ n v) := by
    by_contra hxU'
    obtain ⟨z, hz, d, hd, hcd, hzV⟩ := hx (k ⊔ kU B (c.succ n v))
    have hzk : z ∈ nbhd x k := nbhd_antitone x le_sup_left hz
    exact nbhd_kU_subset_compl_U hg' hxU' (nbhd_antitone x le_sup_right hz)
      (V_subset_U_of_le hd.toIsPrecode (hle d hd hcd z hzk hzV) hzV)
  refine ⟨c.succ n v, hg', c.lt_succ n v, hxU', fun y hy => ?_⟩
  by_contra hlt
  rw [not_le] at hlt
  obtain ⟨z, hz, d, hd, hcd, hzV⟩ := hx k
  have hgd := hle d hd hcd z hz hzV
  have := (hgd.pt_inl_le hy).trans (hzV.2 y (hy.trans_le hgd.γ_le))
  rw [eq_of_mem_nbhd hz hlt.ne_top] at this
  exact not_le.2 hlt this


/-! ### C6: the points of the nodes form a closed set -/

/-- If `c ≼ d` and all fibres of `d` are finite, so are those of `c`. -/
theorem Code.Le.finiteFibres (h : c.Le d) (hd : FiniteFibres d.γ d.r) : FiniteFibres c.γ c.r :=
  fun β => (hd β).subset (by rw [h.fib_eq_union β]; exact subset_union_left)

/-- An end lies below no node. -/
theorem Code.IsEnd.not_le_node (hc : c.IsEnd P) (hd : d.IsNode P) : ¬ c.Le d := fun h => by
  obtain ⟨β, hβ⟩ := hc.exists_infinite
  exact hβ (h.finiteFibres hd.finiteFibres β)

/-- **C6** (Lawrence's Theorem 6): the set of points of the nodes is closed in the box
product. -/
theorem isClosed_nodePoints : IsClosed[𝒯] (nodePoints P B) := by
  let : TopologicalSpace (Idx → ℕ∞) := 𝒯
  have : T1Space (Idx → ℕ∞) := BoxProduct.t1Space
  refine isClosed_of_closure_subset fun x hxcl => ?_
  have key : ∀ O : Set (Idx → ℕ∞), IsOpen O → x ∈ O → (∀ c, c.IsNode P → pt B c ∉ O) →
      False := by
    intro O hO hxO hmiss
    obtain ⟨z, hzO, c, hc, rfl⟩ := mem_closure_iff.1 hxcl O hO hxO
    exact hmiss c hc hzO
  have hroot := rootCode_isNode P
  have hxroot : x ∈ U B rootCode := by
    by_contra h
    exact key _ (isClosed_U hroot).isOpen_compl h fun c hc hcU =>
      hcU (pt_mem_U hc.toIsPrecode (rootCode_le hc.toIsPrecode))
  -- The nodes whose `U` contains `x` form a chain.
  let C : Set Code := {c | c.IsNode P ∧ x ∈ U B c}
  have hP : ∀ c ∈ C, c.IsPrecode P := fun c hc => hc.1.toIsPrecode
  have hC : ∀ c ∈ C, ∀ d ∈ C, c.Le d ∨ d.Le c := fun c hc d hd => by
    by_contra h
    exact Set.disjoint_left.1 (disjoint_U_of_not_le (hP c hc) (hP d hd) h) hc.2 hd.2
  have hcx := isPrecode_chainSup hP hC ⟨rootCode, hroot, hxroot⟩
  by_cases hatt : ∃ c ∈ C, c.γ = (chainSup C).γ
  · -- The height is attained by some `c`: then `U(c) \ D(c)` meets the node points only in
    -- `pt c`.
    obtain ⟨c, hcC, hcγ⟩ := hatt
    have hc := hcC.1
    by_contra hxT
    refine key ((U B c \ D P B c) \ ({pt B c} : Set (Idx → ℕ∞)))
      (((isOpen_U hc).sdiff (isClosed_D hc)).sdiff isClosed_singleton)
      ⟨⟨hcC.2, ?_⟩, fun h => hxT ⟨c, hc, h⟩⟩ ?_
    · rintro ⟨d, hd, hcd, hxV⟩
      have := γ_le_chainSup hP (⟨hd, hxV.1⟩ : d ∈ C)
      rw [← hcγ] at this
      exact absurd hcd.lt (not_lt.2 this)
    · rintro d hd ⟨⟨hdU, hdD⟩, hdne⟩
      have hcd := le_of_pt_mem_U hc.toIsPrecode hd.toIsPrecode hdU
      rcases hcd.γ_le.lt_or_eq with hlt | heq
      · exact hdD ⟨d, hd, ⟨hcd, hlt⟩, hd.toIsPrecode.pt_mem_V⟩
      · exact hdne (Code.equiv_of_eqOn heq hcd.r_eqOn hcd.u_eqOn).pt_eq.symm
  · -- The height is not attained (repair R1): it is a limit of limits.
    push Not at hatt
    have hlt : ∀ c ∈ C, c.γ < (chainSup C).γ := fun c hc =>
      (γ_le_chainSup hP hc).lt_of_ne (hatt c hc)
    have hR1 : ∀ ε ∈ Lim (chainSup C).γ, ε + ω ∈ Lim (chainSup C).γ := fun ε hε =>
      ⟨Ordinal.isSuccLimit_add ε Ordinal.isSuccLimit_omega0, add_omega0_lt_chainSup hP hlt hε⟩
    -- `x ∈ W(c_x)`.
    have hxW : x ∈ W B (chainSup C) := by
      rw [mem_W]
      intro ε hε
      obtain ⟨c, hcC, hεc⟩ := exists_mem_of_mem_Lim_chainSup hε
      have hle : ((chainSup C).restrict ε).Le c :=
        ⟨hεc.2.le, fun δ hδ => chainSup_r_eq hC hcC (Lim_mono hεc.2.le hδ),
          fun δ hδ => chainSup_u_eq hC hcC (Lim_mono hεc.2.le hδ)⟩
      exact U_subset_U hcC.1.toIsPrecode hle hcC.2
    -- Every node whose point lies in `W(c_x)` lies above `c_x`.
    have habove : ∀ d, d.IsNode P → pt B d ∈ W B (chainSup C) → (chainSup C).Le d := by
      intro d hd hdW
      rw [mem_W] at hdW
      have hle : ∀ ε ∈ Lim (chainSup C).γ, ((chainSup C).restrict (ε + ω)).Le d := fun ε hε =>
        le_of_pt_mem_U (hcx.restrict (hR1 ε hε)).toIsPrecode hd.toIsPrecode (hdW _ (hR1 ε hε))
      have hεmem : ∀ ε ∈ Lim (chainSup C).γ, ε ∈ Lim ((chainSup C).restrict (ε + ω)).γ :=
        fun ε hε => ⟨hε.1, lt_add_of_pos_right ε Ordinal.omega0_pos⟩
      refine ⟨?_, fun ε hε => (hle ε hε).r_eqOn (hεmem ε hε),
        fun ε hε => (hle ε hε).u_eqOn (hεmem ε hε)⟩
      by_contra hγ
      rw [not_le] at hγ
      exact absurd (hle _ ⟨hd.isSuccLimit, hγ⟩).γ_le
        (not_le.2 (lt_add_of_pos_right _ Ordinal.omega0_pos))
    rcases hcx.isNode_or_isEnd with hnode | hend
    · have hxU : x ∉ U B (chainSup C) := fun h => lt_irrefl _ (hlt _ ⟨hnode, h⟩)
      refine (key _ ((isOpen_W hcx).sdiff (isClosed_U hnode)) ⟨hxW, hxU⟩ ?_).elim
      rintro d hd ⟨hdW, hdU⟩
      exact hdU (pt_mem_U hd.toIsPrecode (habove d hd hdW))
    · exact (key _ (isOpen_W hcx) hxW fun d hd hdW => hend.not_le_node hd (habove d hd hdW)).elim

/-! ### C7: the points of the nodes are not in the closure of the points of the ends -/

/-- **C7**: `O_c = U(c) \ D(c)` is open for every node `c`. -/
theorem isOpen_O (hc : c.IsNode P) : IsOpen[𝒯] (O P B c) := by
  let : TopologicalSpace (Idx → ℕ∞) := 𝒯
  exact (isOpen_U hc).sdiff (isClosed_D hc)

/-- **C7**: `pt B c ∈ O_c` for every node `c`. -/
theorem mem_O_self (hc : c.IsNode P) : pt B c ∈ O P B c :=
  ⟨pt_mem_U hc.toIsPrecode (Code.Le.refl c), fun ⟨_, hd, hcd, hV⟩ =>
    absurd (le_of_pt_mem_U hd.toIsPrecode hc.toIsPrecode hV.1).γ_le (not_le.2 hcd.lt)⟩

/-- **C7**: for every node `c`, `O_c` contains no point of an end. -/
theorem disjoint_O_endPoints (hc : c.IsNode P) : Disjoint (O P B c) (endPoints P B) := by
  rw [Set.disjoint_left]
  rintro _ ⟨hU, hD⟩ ⟨e, he, rfl⟩
  have hep := he.toIsPrecode
  by_cases hce : c.Le e
  · -- `c ≺ e|(γ_c + ω)`, whose `V` contains `pt e`.
    have hlt : c.γ < e.γ := hce.γ_le.lt_of_ne fun h =>
      he.not_le_node hc (Code.equiv_of_eqOn h hce.r_eqOn hce.u_eqOn).ge
    obtain ⟨β, hβ⟩ := he.exists_infinite
    have hmem : c.γ + ω ∈ Lim e.γ := hep.precode.add_omega0_mem_Lim hβ ⟨hc.isSuccLimit, hlt⟩
    exact hD ⟨e.restrict (c.γ + ω), hep.restrict hmem,
      ⟨⟨le_self_add, hce.r_eqOn, hce.u_eqOn⟩, lt_add_of_pos_right _ Ordinal.omega0_pos⟩,
      pt_mem_V hep (Code.restrict_le hmem.2.le)⟩
  · by_cases hec : e.Le c
    · exact he.not_le_node hc hec
    · exact Set.disjoint_left.1 (disjoint_U_of_not_le hc.toIsPrecode hep (not_or.2 ⟨hce, hec⟩))
        hU (pt_mem_U hep (Code.Le.refl e))

/-- **C7**: no point of a node lies in the closure of the set of points of the ends. -/
theorem nodePoints_disjoint_closure_endPoints :
    Disjoint (nodePoints P B) (closure[𝒯] (endPoints P B)) := by
  let : TopologicalSpace (Idx → ℕ∞) := 𝒯
  rw [Set.disjoint_left]
  rintro _ ⟨c, hc, rfl⟩ hcl
  obtain ⟨z, hzO, hzE⟩ := mem_closure_iff.1 hcl _ (isOpen_O hc) (mem_O_self hc)
  exact Set.disjoint_left.1 (disjoint_O_endPoints hc) hzO hzE

end TopologyByExample.Lawrence

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.Lawrence.Main
section _Consolidated_003

/-!
# The box product of `ω₁` copies of `ω + 1` is not normal

This file is part of the reorganisation of the argument of L. B. Lawrence, *Failure of normality
in the box product of uncountably many real lines*, Trans. Amer. Math. Soc. 348 (1996) 187-203 (no
claim of novelty). It completes the proof of Lawrence's theorem that the box product of `ω₁`
copies of `ω + 1` is not normal, and of his corollary that, if `2 ^ ℵ₁ = 𝔠`, the subspace of the
functions with countable support is not normal either.

The argument is parametrised by a family `P` of subsets of `ω₁` and a coding map
`B : Set ω₁ → (Idx → ℕ)` subject to two hypotheses: (Pig) for every `e : ω₁ → ℕ` some
`{β | e β ≤ m}` contains a member of `P`, and (Code) every code `k` is `B v` for some member `v` of
`P` inside any given member of `P`.

* `SuccData`, `succChoice`, `csucc` and `le_pt_csucc` (D1): every node `c` and neighbourhood code
  `e` give a successor of `c` whose new finite coordinates dominate `e`.
* `Subordinate` and `exists_isEnd_subordinate` (D2): with the successors chosen as a function of
  the points, some end is subordinate (each of its levels is the chosen successor of the
  previous one).
* `exists_update_mem_nbhd` (D3): a subordinate end and any neighbourhood of its point give a
  node and a point, differing from the point of the end in one coordinate, in both the
  neighbourhood and the chosen neighbourhood of the point of the node.
* `not_normalSpace_of_subset` (D4): a subspace of the box product `Idx → ℕ∞` containing the
  points of the nodes and the ends, and closed under changing one coordinate from `⊤` to a finite
  value, is not normal.
* `not_normalSpace_box_idx` and `not_normalSpace_countableSupport_idx` (E2): the two instances.
* `not_normalSpace_box_omegaPlusOne` and `not_normalSpace_sigma_box_omegaPlusOne` (E3): the
  statements for the box product of `ω₁` copies of `OnePoint ℕ`, and its `Σ`-product.

This file was written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Lawrence

open Order Set Topology
open OmegaOne (toOrd)
open BoxProduct (boxTopology nbhd exists_nbhd_subset)
open scoped Ordinal

/-- The box topology on `Idx → ℕ∞`. -/
local notation "𝒯" => boxTopology fun _ : Idx => ℕ∞

/-! ### D1: the chosen successors -/

variable (P : Set (Set OmegaOne)) (B : Set OmegaOne → Idx → ℕ)

/-- The data `(m, v)` of a successor of a node of height `γ` for the neighbourhood code `e`:
`v ∈ P`, `m` dominates `e` at position `γ` of row `0` and at the columns `b ∈ v` of row `γ`, and
`B v = e`. -/
structure SuccData (γ : Ordinal.{0}) (e : Idx → ℕ) (m : ℕ) (v : Set OmegaOne) : Prop where
  /-- The column set lies in `P`. -/
  mem : v ∈ P
  /-- `m` dominates `e` at position `γ` of row `0`. -/
  le_inl : ∀ x, toOrd x = γ → e (.inl x) ≤ m
  /-- `m` dominates `e` at the columns of `v` in row `γ`. -/
  le_inr : ∀ g b, toOrd g = γ → b ∈ v → e (.inr (g, b)) ≤ m
  /-- The column set codes `e`. -/
  B_eq : B v = e

/-- **D1**: successor data exist, by (Pig) and (Code). -/
theorem exists_succData (hPig : ∀ e : OmegaOne → ℕ, ∃ m, ∃ w ∈ P, w ⊆ {β | e β ≤ m})
    (hCode : ∀ w ∈ P, ∀ k : Idx → ℕ, ∃ v ∈ P, v ⊆ w ∧ B v = k) (γ : Ordinal.{0})
    (e : Idx → ℕ) : ∃ m v, SuccData P B γ e m v := by
  by_cases hg : ∃ g : OmegaOne, toOrd g = γ
  · obtain ⟨g, hg⟩ := hg
    obtain ⟨m₀, w, hw, hwm⟩ := hPig fun b => e (.inr (g, b))
    obtain ⟨v, hv, hvw, hB⟩ := hCode w hw e
    refine ⟨max m₀ (e (.inl g)), v, hv, fun x hx => ?_, fun g' b hg' hb => ?_, hB⟩
    · rw [OmegaOne.toOrd_injective (hx.trans hg.symm)]
      exact le_max_right _ _
    · rw [OmegaOne.toOrd_injective (hg'.trans hg.symm)]
      exact (hwm (hvw hb)).trans (le_max_left _ _)
  · obtain ⟨m₀, w, hw, -⟩ := hPig fun _ => 0
    obtain ⟨v, hv, -, hB⟩ := hCode w hw e
    exact ⟨0, v, hv, fun x hx => absurd ⟨x, hx⟩ hg, fun g _ hg' _ => absurd ⟨g, hg'⟩ hg, hB⟩

/-- The chosen successor data for height `γ` and neighbourhood code `e`. -/
def succChoice (γ : Ordinal.{0}) (e : Idx → ℕ) : ℕ × Set OmegaOne :=
  Classical.epsilon fun p : ℕ × Set OmegaOne => SuccData P B γ e p.1 p.2

/-- The chosen successor data satisfy `SuccData`. -/
theorem succChoice_spec (hPig : ∀ e : OmegaOne → ℕ, ∃ m, ∃ w ∈ P, w ⊆ {β | e β ≤ m})
    (hCode : ∀ w ∈ P, ∀ k : Idx → ℕ, ∃ v ∈ P, v ⊆ w ∧ B v = k) (γ : Ordinal.{0})
    (e : Idx → ℕ) : SuccData P B γ e (succChoice P B γ e).1 (succChoice P B γ e).2 := by
  obtain ⟨m, v, h⟩ := exists_succData P B hPig hCode γ e
  exact Classical.epsilon_spec (p := fun p : ℕ × Set OmegaOne => SuccData P B γ e p.1 p.2)
    ⟨(m, v), h⟩

variable (E : (Idx → ℕ∞) → Idx → ℕ)

/-- The chosen successor of a code `c`, for the neighbourhood code `E (pt B c)` of its point. -/
def csucc (c : Code) : Code :=
  c.succ (succChoice P B c.γ (E (pt B c))).1 (succChoice P B c.γ (E (pt B c))).2

variable {P B E}
variable {c d : Code} {ε : Ordinal.{0}}

/-- The height of the chosen successor. -/
theorem csucc_γ (c : Code) : (csucc P B E c).γ = c.γ + ω := rfl

/-- The column set of the chosen successor at the new level. -/
theorem csucc_u_self (c : Code) :
    (csucc P B E c).u c.γ = (succChoice P B c.γ (E (pt B c))).2 :=
  Code.succ_u_self _ _ _

/-- A code lies below its chosen successor. -/
theorem le_csucc (c : Code) : c.Le (csucc P B E c) := c.le_succ _ _

/-- The chosen successor of a node is a node. -/
theorem csucc_isNode (hPig : ∀ e : OmegaOne → ℕ, ∃ m, ∃ w ∈ P, w ⊆ {β | e β ≤ m})
    (hCode : ∀ w ∈ P, ∀ k : Idx → ℕ, ∃ v ∈ P, v ⊆ w ∧ B v = k) (hc : c.IsNode P) :
    (csucc P B E c).IsNode P :=
  hc.succ _ (succChoice_spec P B hPig hCode _ _).mem

/-- **D1**: if `c` is a node and `(m, v)` are successor data for `e`, every coordinate where
`pt B c` is `⊤` and `pt B (c.succ m v)` is finite has value at least `e`. -/
theorem SuccData.le_pt_succ {e : Idx → ℕ} {m : ℕ} {v : Set OmegaOne} (hc : c.IsNode P)
    (hd : SuccData P B c.γ e m v) {i : Idx} (htop : pt B c i = ⊤)
    (hne : pt B (c.succ m v) i ≠ ⊤) : (e i : ℕ∞) ≤ pt B (c.succ m v) i := by
  rcases pt_succ_cases (B := B) (n := m) (v := v) hc i with h | ⟨x, rfl, -, h⟩ |
    ⟨-, ⟨x, rfl, hx, h⟩ | ⟨x, j, rfl, hx, h⟩ | ⟨g, b, rfl, hg, hb, h⟩⟩
  · exact absurd (h.trans htop) hne
  · rw [h, htop, top_add] at hne
    exact absurd rfl hne
  · rw [h, Nat.cast_le]
    exact (hd.le_inl x hx).trans (le_M c _ m)
  · rw [h, Nat.cast_le, ← hd.B_eq]
    exact le_max_right _ _
  · rw [h, Nat.cast_le]
    exact (hd.le_inr g b hg hb).trans (le_M c _ m)

/-- **D1** for the chosen successor: every coordinate where `pt B c` is `⊤` and
`pt B (csucc P B E c)` is finite has value at least `E (pt B c)`. -/
theorem le_pt_csucc (hPig : ∀ e : OmegaOne → ℕ, ∃ m, ∃ w ∈ P, w ⊆ {β | e β ≤ m})
    (hCode : ∀ w ∈ P, ∀ k : Idx → ℕ, ∃ v ∈ P, v ⊆ w ∧ B v = k) (hc : c.IsNode P) {i : Idx}
    (htop : pt B c i = ⊤) (hne : pt B (csucc P B E c) i ≠ ⊤) :
    (E (pt B c) i : ℕ∞) ≤ pt B (csucc P B E c) i :=
  (succChoice_spec P B hPig hCode _ _).le_pt_succ hc htop hne

/-! ### Invariance of the chosen successor -/

/-- A limit below `γ + ω` other than `γ` is below `γ`. -/
theorem lt_of_mem_Lim_add_omega0 {γ : Ordinal.{0}} (hε : ε ∈ Lim (γ + ω)) (hne : ε ≠ γ) :
    ε < γ :=
  lt_of_not_ge fun hle => (add_omega0_le_of_lt hε.1 (hle.lt_of_ne hne.symm)).not_gt hε.2

/-- Successors of equivalent codes with the same data are equivalent. -/
theorem Code.Equiv.succ (h : c.Equiv d) (n : ℕ) (v : Set OmegaOne) :
    (c.succ n v).Equiv (d.succ n v) := by
  have hγ := h.γ_eq
  refine Code.equiv_of_eqOn (by rw [Code.succ_γ, Code.succ_γ, hγ]) (fun ε hε => ?_)
    (fun ε hε => ?_)
  · simp only [Code.succ_r, succFun]
    rcases eq_or_ne ε c.γ with rfl | hne
    · rw [Function.update_self, ← hγ, Function.update_self]
      exact congrFun (sigma_congr h.le.r_eqOn) n
    · rw [Function.update_of_ne hne, Function.update_of_ne (hγ ▸ hne)]
      exact h.le.r_eqOn ⟨hε.1, lt_of_mem_Lim_add_omega0 hε hne⟩
  · simp only [Code.succ_u]
    rcases eq_or_ne ε c.γ with rfl | hne
    · rw [Function.update_self, ← hγ, Function.update_self]
    · rw [Function.update_of_ne hne, Function.update_of_ne (hγ ▸ hne)]
      exact h.le.u_eqOn ⟨hε.1, lt_of_mem_Lim_add_omega0 hε hne⟩

/-- The chosen successor is invariant under `≈` (it depends only on the height and the
point). -/
theorem csucc_congr (h : c.Equiv d) : (csucc P B E c).Equiv (csucc P B E d) := by
  unfold csucc
  rw [← h.γ_eq, h.pt_eq (B := B)]
  exact h.succ _ _

/-! ### D2: a subordinate end -/

variable (P B E) in
/-- A code is subordinate if each of its levels `ε + ω` is the chosen successor of the level
`ε`: `c|(ε + ω) ≈ csucc (c|ε)` for every `ε ∈ Lim γ_c`. -/
def Subordinate (c : Code) : Prop :=
  ∀ ε ∈ Lim c.γ, (c.restrict (ε + ω)).Equiv (csucc P B E (c.restrict ε))

/-- The root is subordinate. -/
theorem subordinate_rootCode : Subordinate P B E rootCode := fun ε hε => by
  rw [show rootCode.γ = ω from rfl, Lim_omega0] at hε
  exact absurd hε (notMem_empty ε)

/-- The chosen successor of a subordinate node is subordinate. -/
theorem subordinate_csucc (hc : c.IsNode P) (hs : Subordinate P B E c) :
    Subordinate P B E (csucc P B E c) := by
  intro ε hε
  have hle : c.Le (csucc P B E c) := le_csucc c
  rw [csucc_γ, Lim_add_omega0 hc.isSuccLimit] at hε
  rcases hε with rfl | hε
  · exact (csucc_congr (c.succ_restrict_equiv _ _)).symm
  · have hε' : ε + ω ≤ c.γ := add_omega0_le_of_lt hc.isSuccLimit hε.2
    exact (hle.restrict hε').symm.trans ((hs ε hε).trans (csucc_congr (hle.restrict hε.2.le)))

/-- Two subordinate precodes are comparable. -/
theorem Subordinate.le_or_le (hc : c.IsPrecode P) (hd : d.IsPrecode P)
    (hsc : Subordinate P B E c) (hsd : Subordinate P B E d) : c.Le d ∨ d.Le c := by
  by_contra hcd
  obtain ⟨ε, hε, hne, -, heq, -⟩ := Code.exists_least_disagreement hc hd hcd
  have h1 : (c.restrict (ε + ω)).Equiv (d.restrict (ε + ω)) :=
    (hsc ε (Lim_mono (min_le_left _ _) hε)).trans
      ((csucc_congr heq).trans (hsd ε (Lim_mono (min_le_right _ _) hε)).symm)
  have hmem : ε ∈ Lim (c.restrict (ε + ω)).γ :=
    ⟨hε.1, lt_add_of_pos_right ε Ordinal.omega0_pos⟩
  rcases hne with h | h
  · exact h (h1.le.r_eqOn hmem)
  · exact h (h1.le.u_eqOn hmem)

variable (E) in
/-- **D2** (Lawrence's Theorem 7, existence half): there is a subordinate end. -/
theorem exists_isEnd_subordinate (hPig : ∀ e : OmegaOne → ℕ, ∃ m, ∃ w ∈ P, w ⊆ {β | e β ≤ m})
    (hCode : ∀ w ∈ P, ∀ k : Idx → ℕ, ∃ v ∈ P, v ⊆ w ∧ B v = k) :
    ∃ c : Code, c.IsEnd P ∧ Subordinate P B E c := by
  let S : Set Code := {c | c.IsNode P ∧ Subordinate P B E c}
  have hP : ∀ c ∈ S, c.IsPrecode P := fun c hc => hc.1.toIsPrecode
  have hC : ∀ c ∈ S, ∀ d ∈ S, c.Le d ∨ d.Le c := fun c hc d hd =>
    Subordinate.le_or_le hc.1.toIsPrecode hd.1.toIsPrecode hc.2 hd.2
  have hroot : rootCode ∈ S := ⟨rootCode_isNode P, subordinate_rootCode⟩
  have hcS := isPrecode_chainSup hP hC ⟨_, hroot⟩
  have hsub : Subordinate P B E (chainSup S) := by
    intro ε hε
    obtain ⟨c, hcS', hεc⟩ := exists_mem_of_mem_Lim_chainSup hε
    have hle := le_chainSup hP hC hcS'
    have hε' : ε + ω ≤ c.γ := add_omega0_le_of_lt hcS'.1.isSuccLimit hεc.2
    exact (hle.restrict hε').symm.trans
      ((hcS'.2 ε hεc).trans (csucc_congr (hle.restrict hεc.2.le)))
  refine ⟨chainSup S, ?_, hsub⟩
  rcases hcS.isNode_or_isEnd with hn | he
  · have hmem : csucc P B E (chainSup S) ∈ S :=
      ⟨csucc_isNode hPig hCode hn, subordinate_csucc hn hsub⟩
    exact absurd (γ_le_chainSup hP hmem) (not_le.2 (lt_add_of_pos_right _ Ordinal.omega0_pos))
  · exact he

/-! ### D3: the key point -/

/-- A limit `δ ≤ β` is at most the block of `β`. -/
theorem le_block {δ β : Ordinal.{0}} (hδ : IsSuccLimit δ) (h : δ ≤ β) : δ ≤ block β := by
  by_contra hlt
  rw [not_le] at hlt
  have h2 : β < block β + ω := Ordinal.lt_mul_div_add β Ordinal.omega0_ne_zero
  exact absurd (h2.trans_le ((add_omega0_le_of_lt hδ hlt).trans h)) (lt_irrefl β)

/-- The base value at a position with nonzero block is at least `M_{c|ε}(x, n_ε)`, where `ε` is
the block. -/
theorem M_le_base {x : OmegaOne} (h0 : block (toOrd x) ≠ 0) :
    M B (c.restrict (block (toOrd x))) (.inl x) (idx c.r (block (toOrd x))) ≤ base B c x := by
  unfold base
  rw [ite_eq_right h0]
  split_ifs
  · exact le_rfl
  · exact le_max_left _ _

/-- The base value is at most `pt` on row `0` below the height. -/
theorem base_le_pt {x : OmegaOne} (hx : toOrd x < c.γ) : (base B c x : ℕ∞) ≤ pt B c (.inl x) := by
  rw [pt_inl_of_lt hx]
  exact le_self_add

/-- **A5(d)** with **B3(f)**: for a precode `c` with infinite fibre over `l`, an element `γ'` of
the fibre and `ε ∈ Lim γ_c` above it, `B (u γ') ≤ M_{c|ε}(·, n_ε)`. -/
theorem B_le_M_of_mem_fib (hc : c.IsPrecode P) {l γ' : Ordinal.{0}}
    (hl : (fib c.r c.γ l).Infinite) (hγ' : γ' ∈ fib c.r c.γ l) (hε : ε ∈ Lim c.γ)
    (hlt : γ' < ε) (i : Idx) : B (c.u γ') i ≤ M B (c.restrict ε) i (idx c.r ε) := by
  have hlγ' : l < γ' := hγ'.2 ▸ hc.precode.lt γ' hγ'.1
  refine B_le_M (c := c.restrict ε) (hc.precode.finiteFibres_of_mem ε hε) ⟨hγ'.1.1, hlt⟩ ?_
  change c.r γ' ∈ Delta c.r ε (idx c.r ε)
  rw [hγ'.2]
  exact hc.precode.mem_Delta_idx hl hε (hlγ'.trans hlt)

/-- **D3** (Lawrence's Theorem 7, reduced to one level): for a subordinate end `c` and any
neighbourhood code `e`, there are a node `d` and a point, obtained from `pt B c` by changing one
coordinate from `⊤` to a finite value, that lies in the basic neighbourhood of `pt B c` with code
`e` and in that of `pt B d` with code `E (pt B d)`. -/
theorem exists_update_mem_nbhd (hPig : ∀ e : OmegaOne → ℕ, ∃ m, ∃ w ∈ P, w ⊆ {β | e β ≤ m})
    (hCode : ∀ w ∈ P, ∀ k : Idx → ℕ, ∃ v ∈ P, v ⊆ w ∧ B v = k) (hc : c.IsEnd P)
    (hs : Subordinate P B E c) (e : Idx → ℕ) :
    ∃ d : Code, d.IsNode P ∧ ∃ i : Idx, ∃ n : ℕ, pt B c i = ⊤ ∧
      Function.update (pt B c) i (n : ℕ∞) ∈ nbhd (pt B c) e ∩ nbhd (pt B d) (E (pt B d)) := by
  have hp := hc.toIsPrecode
  obtain ⟨l, hl⟩ := hc.exists_infinite
  obtain ⟨g, hg⟩ := exists_toOrd_eq ((hp.precode.lt_of_infinite hl).trans hp.lt_omega_one)
  obtain ⟨γ', hγ', hN⟩ := hp.precode.exists_le_ncard hl (e (.inl g))
  have hdn : (c.restrict γ').IsNode P := hp.restrict hγ'.1
  have hle : (c.restrict γ').Le c := Code.restrict_le hγ'.1.2.le
  have hlγ' : l < γ' := hγ'.2 ▸ hp.precode.lt γ' hγ'.1
  have hgγ' : toOrd g < γ' := hg ▸ hlγ'
  have hfin : pt B (c.restrict γ') (.inl g) ≠ ⊤ := pt_inl_ne_top hdn hgγ'
  have htop : pt B c (.inl g) = ⊤ := pt_inl_eq_top_of_infinite hl hg
  have hn : ((pt B (c.restrict γ') (.inl g)).toNat : ℕ∞) = pt B (c.restrict γ') (.inl g) :=
    ENat.natCast_toNat hfin
  -- The data of the level `γ'`.
  have hsγ' := hs γ' hγ'.1
  have hγ'ω : γ' + ω ≤ c.γ := (hp.precode.add_omega0_lt hl hγ'.1).le
  have hsl : (csucc P B E (c.restrict γ')).Le c := hsγ'.symm.le.trans (Code.restrict_le hγ'ω)
  have hBE : B (c.u γ') = E (pt B (c.restrict γ')) := by
    have hu : c.u γ' = (csucc P B E (c.restrict γ')).u γ' :=
      hsγ'.le.u_eqOn ⟨hγ'.1.1, lt_add_of_pos_right _ Ordinal.omega0_pos⟩
    have hv := csucc_u_self (P := P) (B := B) (E := E) (c.restrict γ')
    rw [Code.restrict_γ] at hv
    rw [hu, hv]
    exact (succChoice_spec P B hPig hCode _ _).B_eq
  have hgt : ∀ ε ∈ Lim c.γ, γ' < ε → ∀ i,
      E (pt B (c.restrict γ')) i ≤ M B (c.restrict ε) i (idx c.r ε) := fun ε hε hlt i => by
    rw [← hBE]
    exact B_le_M_of_mem_fib hp hl hγ' hε hlt i
  have hcs := csucc_isNode (E := E) hPig hCode hdn
  -- Off the support of `pt B (c|γ')`, the finite values of `pt B c` dominate `E`.
  have key : ∀ i, pt B (c.restrict γ') i = ⊤ → pt B c i ≠ ⊤ →
      (E (pt B (c.restrict γ')) i : ℕ∞) ≤ pt B c i := by
    rintro (y | ⟨a, b⟩) hdi hci
    · have hyc : toOrd y < c.γ := by
        by_contra hy
        exact hci (pt_inl_eq_top (not_lt.1 hy))
      have hyγ' : γ' ≤ toOrd y := by
        by_contra hy
        exact pt_inl_ne_top hdn (not_le.1 hy) hdi
      by_cases hyω : toOrd y < γ' + ω
      · exact (le_pt_csucc hPig hCode hdn hdi (pt_inl_ne_top hcs hyω)).trans (hsl.pt_inl_le hyω)
      · have hb : γ' + ω ≤ block (toOrd y) :=
          le_block (Ordinal.isSuccLimit_add γ' Ordinal.isSuccLimit_omega0) (not_lt.1 hyω)
        have hlt : γ' < block (toOrd y) := (lt_add_of_pos_right _ Ordinal.omega0_pos).trans_le hb
        have hb0 : block (toOrd y) ≠ 0 := (hγ'.1.1.pos.trans hlt).ne'
        calc (E (pt B (c.restrict γ')) (.inl y) : ℕ∞)
            ≤ (M B (c.restrict (block (toOrd y))) (.inl y) (idx c.r (block (toOrd y))) : ℕ∞) :=
              Nat.cast_le.2 (hgt _ (block_mem_Lim hyc hb0) hlt _)
          _ ≤ base B c y := Nat.cast_le.2 (M_le_base hb0)
          _ ≤ pt B c (.inl y) := base_le_pt hyc
    · have ha : toOrd a ∈ Lim c.γ ∧ b ∈ c.u (toOrd a) := by
        by_contra ha
        exact hci (pt_inr_eq_top ha)
      have haγ' : γ' ≤ toOrd a := by
        by_contra ha'
        exact hci ((hle.pt_inr_eq ⟨ha.1.1, not_le.1 ha'⟩ b).trans hdi)
      rcases haγ'.eq_or_lt with heq | hlt
      · have hmem : toOrd a ∈ Lim (csucc P B E (c.restrict γ')).γ :=
          ⟨ha.1.1, heq ▸ lt_add_of_pos_right _ Ordinal.omega0_pos⟩
        rw [hsl.pt_inr_eq hmem b] at hci ⊢
        exact le_pt_csucc hPig hCode hdn hdi hci
      · rw [pt_inr_of_mem ha.1 ha.2]
        exact Nat.cast_le.2 (hgt _ ha.1 hlt _)
  refine ⟨c.restrict γ', hdn, .inl g, (pt B (c.restrict γ') (.inl g)).toNat, htop, ?_, ?_⟩
  · intro i
    rcases eq_or_ne i (.inl g) with rfl | hi
    · rw [Function.update_self]
      refine ⟨fun h' => absurd htop h', fun _ => ?_⟩
      rw [hn, pt_inl_of_lt hgγ', hg]
      calc (e (.inl g) : ℕ∞) ≤ ((fib c.r γ' l).ncard : ℕ∞) := Nat.cast_le.2 hN
        _ = (fib c.r γ' l).encard := (hdn.finiteFibres l).cast_ncard_eq
        _ ≤ _ := le_add_self
    · rw [Function.update_of_ne hi]
      exact ⟨fun _ => rfl, fun h' => by rw [h']; exact le_top⟩
  · intro i
    rcases eq_or_ne i (.inl g) with rfl | hi
    · rw [Function.update_self]
      exact ⟨fun _ => hn, fun h' => absurd h' hfin⟩
    rw [Function.update_of_ne hi]
    refine ⟨fun hdi => ?_, fun hdi => ?_⟩
    · rcases i with y | ⟨a, b⟩
      · have hy : toOrd y < γ' := by
          by_contra hy
          exact hdi (pt_inl_eq_top (not_lt.1 hy))
        have hyl : toOrd y ≠ l := fun h' =>
          hi (by rw [OmegaOne.toOrd_injective (h'.trans hg.symm)])
        have h0 := hp.precode.setOf_eq_empty hl hγ' hy hyl
        rw [hle.pt_inl_eq_add hy]
        change pt B (c.restrict γ') (.inl y) + {ε ∈ Lim c.γ | γ' ≤ ε ∧ c.r ε = toOrd y}.encard = _
        rw [h0, encard_empty, add_zero]
      · have ha : toOrd a ∈ Lim γ' := by
          by_contra ha
          exact hdi (pt_inr_eq_top_of_notMem ha b)
        exact hle.pt_inr_eq ha b
    · by_cases hci : pt B c i = ⊤
      · rw [hci]
        exact le_top
      · exact key i hdi hci

/-! ### D4: failure of normality -/

variable (P B) in
/-- **D4** (Lawrence's Main Theorem, non-normality): under (Pig) and (Code), a subspace `Z` of the
box product `Idx → ℕ∞` that contains the points of the nodes and of the ends, and is closed under
changing one coordinate from `⊤` to a finite value, is not normal. -/
theorem not_normalSpace_of_subset (hPig : ∀ e : OmegaOne → ℕ, ∃ m, ∃ w ∈ P, w ⊆ {β | e β ≤ m})
    (hCode : ∀ w ∈ P, ∀ k : Idx → ℕ, ∃ v ∈ P, v ⊆ w ∧ B v = k) (Z : Set (Idx → ℕ∞))
    (hT : nodePoints P B ⊆ Z) (hT' : endPoints P B ⊆ Z)
    (hupd : ∀ x ∈ Z, ∀ i, x i = ⊤ → ∀ n : ℕ, Function.update x i (n : ℕ∞) ∈ Z) :
    ¬ @NormalSpace Z (TopologicalSpace.induced Subtype.val 𝒯) := by
  let : TopologicalSpace (Idx → ℕ∞) := 𝒯
  intro hN
  have hA : IsClosed (Subtype.val ⁻¹' nodePoints P B : Set Z) :=
    isClosed_nodePoints.preimage continuous_subtypeVal
  have hB : IsClosed (Subtype.val ⁻¹' closure (endPoints P B) : Set Z) :=
    isClosed_closure.preimage continuous_subtypeVal
  have hAB : Disjoint (Subtype.val ⁻¹' nodePoints P B : Set Z)
      (Subtype.val ⁻¹' closure (endPoints P B)) :=
    nodePoints_disjoint_closure_endPoints.preimage _
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ := hN.normal _ _ hA hB hAB
  obtain ⟨U', hU', rfl⟩ := isOpen_induced_iff.1 hU
  obtain ⟨V', hV', rfl⟩ := isOpen_induced_iff.1 hV
  classical
  -- The neighbourhood codes of the points of the nodes, chosen as a function of the points.
  let E : (Idx → ℕ∞) → Idx → ℕ := fun x =>
    if hx : x ∈ U' then (exists_nbhd_subset (hU'.mem_nhds hx)).choose else 0
  have hE : ∀ x ∈ U', nbhd x (E x) ⊆ U' := fun x hx => by
    simp only [E, dite_eq_left hx]
    exact (exists_nbhd_subset (hU'.mem_nhds hx)).choose_spec
  obtain ⟨c, hc, hs⟩ := exists_isEnd_subordinate E hPig hCode
  have hcZ : pt B c ∈ Z := hT' ⟨c, hc, rfl⟩
  have hcV : pt B c ∈ V' :=
    hBV (show (⟨pt B c, hcZ⟩ : Z) ∈ Subtype.val ⁻¹' closure (endPoints P B) from
      subset_closure ⟨c, hc, rfl⟩)
  obtain ⟨e, he⟩ := exists_nbhd_subset (hV'.mem_nhds hcV)
  obtain ⟨d, hd, i, n, hi, hx₁, hx₂⟩ := exists_update_mem_nbhd hPig hCode hc hs e
  have hdZ : pt B d ∈ Z := hT ⟨d, hd, rfl⟩
  have hdU : pt B d ∈ U' :=
    hAU (show (⟨pt B d, hdZ⟩ : Z) ∈ Subtype.val ⁻¹' nodePoints P B from ⟨d, hd, rfl⟩)
  have hxZ := hupd _ hcZ i hi n
  exact Set.disjoint_left.1 hUV
    (show (⟨_, hxZ⟩ : Z) ∈ Subtype.val ⁻¹' U' from hE _ hdU hx₂) (he hx₁)

/-! ### E2: the two instances -/

variable (P B) in
/-- Under (Pig) and (Code), the box product `Idx → ℕ∞` is not normal. -/
theorem not_normalSpace_box (hPig : ∀ e : OmegaOne → ℕ, ∃ m, ∃ w ∈ P, w ⊆ {β | e β ≤ m})
    (hCode : ∀ w ∈ P, ∀ k : Idx → ℕ, ∃ v ∈ P, v ⊆ w ∧ B v = k) :
    ¬ @NormalSpace (Idx → ℕ∞) 𝒯 := by
  let : TopologicalSpace (Idx → ℕ∞) := 𝒯
  intro hN
  exact not_normalSpace_of_subset P B hPig hCode univ (subset_univ _) (subset_univ _)
    (fun _ _ _ _ _ => mem_univ _) isClosed_univ.isClosedEmbedding_subtypeVal.normalSpace

/-- **Lawrence's theorem** on the index type `Idx` (ZFC): the box product of `ℵ₁` copies of
`ℕ∞` is not normal. -/
theorem not_normalSpace_box_idx : ¬ @NormalSpace (Idx → ℕ∞) 𝒯 := by
  obtain ⟨B, hB⟩ := coding_uncountable
  exact not_normalSpace_box Puncountable B pigeonhole_uncountable hB

/-- Changing one coordinate keeps the support countable. -/
theorem countable_setOf_update_ne_top {x : Idx → ℕ∞} (hx : {i | x i ≠ ⊤}.Countable) (j : Idx)
    (a : ℕ∞) : {i | Function.update x j a i ≠ ⊤}.Countable := by
  refine (hx.insert j).mono fun i hi => ?_
  rcases eq_or_ne i j with rfl | hne
  · exact mem_insert _ _
  · refine mem_insert_of_mem _ ?_
    change x i ≠ ⊤
    rwa [mem_ofPred_eq, Function.update_of_ne hne] at hi

/-- The points of precodes with countable column sets have countable support. -/
theorem countable_setOf_pt_ne_top_of_isPrecode {c : Code} (hc : c.IsPrecode Pinfinite) :
    {i | pt B c i ≠ ⊤}.Countable :=
  countable_setOf_pt_ne_top hc.lt_omega_one fun ε hε => (hc.mem ε hε).1

/-- **Lawrence's corollary** on the index type `Idx`: if `2 ^ ℵ₁ = 𝔠`, the subspace of the box
product of `ℵ₁` copies of `ℕ∞` consisting of the functions with countable support is not
normal. -/
theorem not_normalSpace_countableSupport_idx
    (h : (2 : Cardinal.{0}) ^ Cardinal.aleph 1 = Cardinal.continuum) :
    ¬ @NormalSpace (BoxProduct.CountableSupport Idx) (BoxProduct.countableSupportTopology Idx) := by
  obtain ⟨B, hB⟩ := coding_infinite h
  exact not_normalSpace_of_subset Pinfinite B pigeonhole_infinite hB
    {x | {i | x i ≠ ⊤}.Countable}
    (fun _ ⟨_, hc, hx⟩ => hx ▸ countable_setOf_pt_ne_top_of_isPrecode hc.toIsPrecode)
    (fun _ ⟨_, hc, hx⟩ => hx ▸ countable_setOf_pt_ne_top_of_isPrecode hc.toIsPrecode)
    fun _ hx j _ n => countable_setOf_update_ne_top hx j n

/-! ### E3: transport to `ω₁` copies of `OnePoint ℕ` -/

/-- If `ℵ₁ ≤ #J`, the box product of `J` copies of `OnePoint ℕ` is not normal. -/
theorem not_normalSpace_box_of_aleph_one_le {J : Type} (hJ : Cardinal.aleph 1 ≤ Cardinal.mk J) :
    ¬ @NormalSpace (J → OnePoint ℕ) (boxTopology fun _ : J => OnePoint ℕ) := by
  rw [← mk_idx] at hJ
  obtain ⟨φ⟩ := Cardinal.le_def _ _ |>.1 hJ
  let : TopologicalSpace (J → OnePoint ℕ) := boxTopology fun _ : J => OnePoint ℕ
  let : TopologicalSpace (Idx → ℕ∞) := 𝒯
  intro hN
  exact not_normalSpace_box_idx (BoxProduct.isClosedEmbedding_transport φ.injective).normalSpace

/-- If `2 ^ ℵ₁ = 𝔠` and `ℵ₁ ≤ #J`, the subspace of the box product of `J` copies of
`OnePoint ℕ` consisting of the functions with countable support is not normal. -/
theorem not_normalSpace_sigma_box_of_aleph_one_le
    (h : (2 : Cardinal.{0}) ^ Cardinal.aleph 1 = Cardinal.continuum) {J : Type}
    (hJ : Cardinal.aleph 1 ≤ Cardinal.mk J) :
    ¬ @NormalSpace {f : J → OnePoint ℕ // {j | f j ≠ OnePoint.infty}.Countable}
      (TopologicalSpace.induced Subtype.val (boxTopology fun _ : J => OnePoint ℕ)) := by
  rw [← mk_idx] at hJ
  obtain ⟨φ⟩ := Cardinal.le_def _ _ |>.1 hJ
  let : TopologicalSpace {f : J → OnePoint ℕ // {j | f j ≠ OnePoint.infty}.Countable} :=
    TopologicalSpace.induced Subtype.val (boxTopology fun _ : J => OnePoint ℕ)
  let : TopologicalSpace (BoxProduct.CountableSupport Idx) :=
    BoxProduct.countableSupportTopology Idx
  intro hN
  exact not_normalSpace_countableSupport_idx h
    (BoxProduct.isClosedEmbedding_sigmaTransport φ.injective).normalSpace

/-- **Lawrence's theorem** (ZFC): the box product of `ω₁` copies of `ω + 1` is not normal. -/
theorem not_normalSpace_box_omegaPlusOne :
    ¬ @NormalSpace (OmegaOne → OnePoint ℕ) (boxTopology fun _ : OmegaOne => OnePoint ℕ) :=
  not_normalSpace_box_of_aleph_one_le mk_omegaOne.ge

/-- **Lawrence's corollary**: if `2 ^ ℵ₁ = 𝔠`, the `Σ`-product of `ω₁` copies of `ω + 1` (the
functions with countable support, as a subspace of the box product) is not normal. -/
theorem not_normalSpace_sigma_box_omegaPlusOne
    (h : (2 : Cardinal.{0}) ^ Cardinal.aleph 1 = Cardinal.continuum) :
    ¬ @NormalSpace {f : OmegaOne → OnePoint ℕ // {α | f α ≠ OnePoint.infty}.Countable}
      (TopologicalSpace.induced Subtype.val (boxTopology fun _ : OmegaOne => OnePoint ℕ)) :=
  not_normalSpace_sigma_box_of_aleph_one_le h mk_omegaOne.ge

end TopologyByExample.Lawrence

end
end _Consolidated_003
