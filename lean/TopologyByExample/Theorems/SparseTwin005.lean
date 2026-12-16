/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman, Deklan Webster,
  Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman, Deklan Webster, Vinicius de Oliveira Rodrigues
-/
module

public import Mathlib.Analysis.PSeries
public import Mathlib.Analysis.SpecificLimits.Normed
public import Mathlib.Data.Set.Card
public import Mathlib.Order.CompleteBooleanAlgebra
public import Mathlib.Order.ConditionallyCompleteLattice.Finset
public import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Order.OrderIsoNat
public import Mathlib.Order.PrimeIdeal
public import Mathlib.Order.Sublattice
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.SetTheory.Cardinal.Basic
public import Mathlib.SetTheory.Cardinal.Ordinal
public import Mathlib.SetTheory.Ordinal.Arithmetic
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Algebra.Ring.Real
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Compactification.StoneCech
public import Mathlib.Topology.Compactness.Paracompact
public import Mathlib.Topology.Connected.Clopen
import Mathlib.Topology.ContinuousMap.Algebra
public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.EMetricSpace.Paracompact
public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Metrizable.Uniformity
public import Mathlib.Topology.Neighborhoods
public import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.Order.MonotoneContinuity
public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.UnitInterval
public import Mathlib.Topology.UrysohnsLemma

/-!
# `TopologyByExample.Theorems.SparseTwin005`

Sparse DAG bundle of 11 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.ClosuresMeet
section _Consolidated_001

/-!
# Spaces in which the closures of any two nonempty open sets meet

Several classical countable connected Hausdorff spaces (the Golomb space, the Kirch space, the
irrational slope topology) are connected for the same reason: the closures of any two nonempty
open sets meet. In this file we record what that condition gives.

## Main statements

* `TopologyByExample.closure_inter_closure_nonempty_of_mem_nhds`: under the condition, the closures
  of a neighbourhood of `x` and of a neighbourhood of `y` meet.
* `TopologyByExample.preconnectedSpace_and_not_t25_of_closure_inter_closure`: under the condition,
  the space is preconnected, no two points have neighbourhoods with disjoint closures, and it is
  Urysohn (T₂½) only if it has at most one point.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- If the closures of any two nonempty open sets meet, then the closures of any neighbourhood
of `x` and any neighbourhood of `y` meet. -/
theorem closure_inter_closure_nonempty_of_mem_nhds
    (h : ∀ U V : Set X, IsOpen U → IsOpen V → U.Nonempty → V.Nonempty →
      (closure U ∩ closure V).Nonempty)
    {x y : X} {s t : Set X} (hs : s ∈ 𝓝 x) (ht : t ∈ 𝓝 y) : (closure s ∩ closure t).Nonempty :=
  (h _ _ isOpen_interior isOpen_interior ⟨x, mem_interior_iff_mem_nhds.2 hs⟩
    ⟨y, mem_interior_iff_mem_nhds.2 ht⟩).mono
    (inter_subset_inter (closure_mono interior_subset) (closure_mono interior_subset))

/-- If the closures of any two nonempty open sets meet, then the space is preconnected. -/
theorem preconnectedSpace_of_closure_inter_closure
    (h : ∀ U V : Set X, IsOpen U → IsOpen V → U.Nonempty → V.Nonempty →
      (closure U ∩ closure V).Nonempty) : PreconnectedSpace X := by
  refine preconnectedSpace_iff_clopen.2 fun u hu ↦ ?_
  rw [or_iff_not_imp_left, ← ne_eq, ne_empty_iff_nonempty]
  intro hne
  by_contra hne'
  have hc : uᶜ.Nonempty := by
    by_contra h'
    exact hne' (by simpa [not_nonempty_iff_eq_empty] using h')
  obtain ⟨z, hz, hz'⟩ := h u uᶜ hu.isOpen hu.compl.isOpen hne hc
  rw [hu.isClosed.closure_eq, hu.compl.isClosed.closure_eq] at *
  exact hz' hz

/-- **The closures of any two nonempty open sets meet.** In a space where the closures of any two
nonempty open sets meet, the space is preconnected, the closures of a neighbourhood of any point
and a neighbourhood of any point meet, and the space is Urysohn (T₂½) only if it has at most one
point. -/
theorem preconnectedSpace_and_not_t25_of_closure_inter_closure
    (h : ∀ U V : Set X, IsOpen U → IsOpen V → U.Nonempty → V.Nonempty →
      (closure U ∩ closure V).Nonempty) :
    PreconnectedSpace X ∧
      (∀ x y : X, ∀ s ∈ 𝓝 x, ∀ t ∈ 𝓝 y, (closure s ∩ closure t).Nonempty) ∧
      (T25Space X → Subsingleton X) := by
  refine ⟨preconnectedSpace_of_closure_inter_closure h,
    fun x y s hs t ht ↦ closure_inter_closure_nonempty_of_mem_nhds h hs ht, fun _ ↦ ?_⟩
  refine ⟨fun x y ↦ ?_⟩
  by_contra hxy
  obtain ⟨s, hs, t, ht, hst⟩ := exists_nhds_disjoint_closure hxy
  exact (closure_inter_closure_nonempty_of_mem_nhds h hs ht).ne_empty hst.inter_eq

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.DenseIntervalHomeomorphisms
section _Consolidated_002

/-!
# Prescribing a countable dense set on an arc

An order isomorphism between dense subsets of the unit interval extends by
lower cuts to an order isomorphism of the whole interval. Cantor's countable
dense-order theorem then supplies endpoint-preserving homeomorphisms mapping
any prescribed countable dense interior set onto another.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology unitInterval

namespace TopologyByExample.DendriteTheory

/-- Extend an order isomorphism of dense interval subsets using lower cuts. -/
def denseOrderExtension {D E : Set I} (e : D ≃o E) (x : I) : I :=
  sSup {y | ∃ d : D, d.val ≤ x ∧ (e d).val = y}

/-- The lower-cut extension is monotone. -/
theorem monotone_denseOrderExtension {D E : Set I} (e : D ≃o E) :
    Monotone (denseOrderExtension e) := by
  intro x y hxy
  apply sSup_le_sSup
  rintro z ⟨d, hd, rfl⟩
  exact ⟨d, hd.trans hxy, rfl⟩

/-- The lower-cut extension agrees with the original order isomorphism. -/
theorem denseOrderExtension_apply {D E : Set I} (e : D ≃o E) (d : D) :
    denseOrderExtension e d.val = (e d).val := by
  apply le_antisymm
  · apply sSup_le
    rintro y ⟨b, hb, rfl⟩
    exact e.monotone hb
  · exact le_sSup ⟨d, le_rfl, rfl⟩

/-- Density of the original domain makes the lower-cut extension strictly increasing. -/
theorem strictMono_denseOrderExtension {D E : Set I} (e : D ≃o E) (hD : Dense D) :
    StrictMono (denseOrderExtension e) := by
  intro x y hxy
  obtain ⟨d, hd, hxd, hdy⟩ := hD.exists_between hxy
  obtain ⟨b, hb, hdb, hby⟩ := hD.exists_between hdy
  calc
    denseOrderExtension e x ≤ denseOrderExtension e d :=
      monotone_denseOrderExtension e hxd.le
    _ = (e ⟨d, hd⟩).val := denseOrderExtension_apply e ⟨d, hd⟩
    _ < (e ⟨b, hb⟩).val := e.strictMono hdb
    _ = denseOrderExtension e b := (denseOrderExtension_apply e ⟨b, hb⟩).symm
    _ ≤ denseOrderExtension e y := monotone_denseOrderExtension e hby.le

/-- The range of the extension contains the prescribed dense target set. -/
theorem denseRange_denseOrderExtension {D E : Set I} (e : D ≃o E) (hE : Dense E) :
    DenseRange (denseOrderExtension e) := by
  apply hE.mono
  intro y hy
  refine ⟨(e.symm ⟨y, hy⟩).val, ?_⟩
  rw [denseOrderExtension_apply]
  simp

/-- A monotone lower-cut extension with dense target is continuous. -/
theorem continuous_denseOrderExtension {D E : Set I} (e : D ≃o E) (hE : Dense E) :
    Continuous (denseOrderExtension e) :=
  (monotone_denseOrderExtension e).continuous_of_denseRange
    (denseRange_denseOrderExtension e hE)

/-- Compactness and density make the lower-cut extension onto the whole interval. -/
theorem surjective_denseOrderExtension {D E : Set I} (e : D ≃o E) (hE : Dense E) :
    Function.Surjective (denseOrderExtension e) := by
  apply range_eq_univ.mp
  rw [← (isCompact_range (continuous_denseOrderExtension e hE)).isClosed.closure_eq]
  exact (denseRange_denseOrderExtension e hE).closure_eq

/-- The actual order isomorphism extending an isomorphism of dense interval subsets. -/
def intervalOrderIso {D E : Set I} (e : D ≃o E) (hD : Dense D) (hE : Dense E) : I ≃o I :=
  StrictMono.orderIsoOfSurjective (denseOrderExtension e)
    (strictMono_denseOrderExtension e hD) (surjective_denseOrderExtension e hE)

/-- The extended interval isomorphism carries the specified set exactly onto its target. -/
theorem intervalOrderIso_image {D E : Set I} (e : D ≃o E) (hD : Dense D) (hE : Dense E) :
    intervalOrderIso e hD hE '' D = E := by
  ext y
  constructor
  · rintro ⟨x, hx, rfl⟩
    change denseOrderExtension e x ∈ E
    rw [denseOrderExtension_apply e ⟨x, hx⟩]
    exact (e ⟨x, hx⟩).property
  · intro hy
    refine ⟨(e.symm ⟨y, hy⟩).val, (e.symm ⟨y, hy⟩).property, ?_⟩
    change denseOrderExtension e _ = y
    rw [denseOrderExtension_apply]
    simp

/-- A dense subset of the interval inherits a dense linear order. -/
theorem denselyOrdered_dense_subset {D : Set I} (hD : Dense D) : DenselyOrdered D := by
  constructor
  intro x y hxy
  obtain ⟨z, hz, hxz, hzy⟩ := hD.exists_between hxy
  exact ⟨⟨z, hz⟩, hxz, hzy⟩

/-- A dense interval subset omitting the left endpoint has no least element. -/
theorem noMinOrder_dense_subset {D : Set I} (hD : Dense D)
    (hzero : ∀ x ∈ D, 0 < x) : NoMinOrder D := by
  constructor
  intro x
  obtain ⟨y, hy, _, hyx⟩ := hD.exists_between (hzero x.val x.property)
  exact ⟨⟨y, hy⟩, hyx⟩

/-- A dense interval subset omitting the right endpoint has no greatest element. -/
theorem noMaxOrder_dense_subset {D : Set I} (hD : Dense D)
    (hone : ∀ x ∈ D, x < 1) : NoMaxOrder D := by
  constructor
  intro x
  obtain ⟨y, hy, hxy, _⟩ := hD.exists_between (hone x.val x.property)
  exact ⟨⟨y, hy⟩, hxy⟩

/-- Two countable dense interior sets can be matched by an increasing interval homeomorphism. -/
theorem exists_interval_homeomorph_countable_dense {D E : Set I}
    (hDc : D.Countable) (hEc : E.Countable) (hD : Dense D) (hE : Dense E)
    (hDint : ∀ x ∈ D, 0 < x ∧ x < 1) (hEint : ∀ x ∈ E, 0 < x ∧ x < 1) :
    ∃ e : I ≃ₜ I, e 0 = 0 ∧ e 1 = 1 ∧ e '' D = E := by
  let : Countable D := hDc.to_subtype
  let : Countable E := hEc.to_subtype
  let : Nonempty D := hD.nonempty.to_subtype
  let : Nonempty E := hE.nonempty.to_subtype
  let : DenselyOrdered D := denselyOrdered_dense_subset hD
  let : DenselyOrdered E := denselyOrdered_dense_subset hE
  let : NoMinOrder D := noMinOrder_dense_subset hD (fun x hx ↦ (hDint x hx).1)
  let : NoMinOrder E := noMinOrder_dense_subset hE (fun x hx ↦ (hEint x hx).1)
  let : NoMaxOrder D := noMaxOrder_dense_subset hD (fun x hx ↦ (hDint x hx).2)
  let : NoMaxOrder E := noMaxOrder_dense_subset hE (fun x hx ↦ (hEint x hx).2)
  obtain ⟨e⟩ := Order.iso_of_countable_dense D E
  refine ⟨(intervalOrderIso e hD hE).toHomeomorph, ?_, ?_, intervalOrderIso_image e hD hE⟩
  · exact (intervalOrderIso e hD hE).map_bot
  · exact (intervalOrderIso e hD hE).map_top

end TopologyByExample.DendriteTheory

end
end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.Lawrence.Regressive
section _Consolidated_003

/-!
# Gap-preserving regressive functions on the limit ordinals

This file formalises Part A of the reorganisation of Lawrence's argument that the box product of
`ω₁` copies of `ω + 1` is not normal (L. B. Lawrence, *Failure of normality in the box product of
uncountably many real lines*, Trans. Amer. Math. Soc. 348 (1996) 187-203). Part A consists of the
purely ordinal-combinatorial lemmas about the gap-preserving regressive functions `r` that code
the nodes and maximal branches of Lawrence's tree.

For an ordinal `γ`, `Lim γ` is the set of limit ordinals below `γ` (in Mathlib's sense, so `0` is
not a limit; an ordinal that is not a limit is called *isolated*), and `fib r γ β` is the set of
`ε ∈ Lim γ` with `r ε = β`.

* `Regressive γ r`: `γ` is a limit; on `Lim γ`, `r ε < ε` and `r ε` is isolated; and `r` is
  *gap preserving*: for `δ < ε` in `Lim γ`, `r ε ≤ r δ` or `δ < r ε`.
* `Precode γ r`: moreover every proper restriction has finite fibres. `IsNode γ r`: moreover all
  fibres `fib r γ β` are finite. `IsEnd γ r`: a precode with an infinite fibre.
* `tau γ r`, `sigma r γ`, `Delta r γ n`: for a node, `tau γ r` is the range of the strictly
  increasing sequence `sigma r γ` (`range_sigma`), which is cofinal in `γ`.
* `idx r ε`: the index `n` with `sigma r ε n = r ε`, for `ε ∈ Lim γ` of a precode.

The main statements are `finite_image_antitoneSet` and `finite_antitoneSet` (A1);
`sigma_mem_tau`, `strictMono_sigma`, `notMem_tau_of_lt_of_lt`, `iSup_sigma`, `range_sigma` and
`mem_Delta_of_mem_tau` (A2); `Regressive.mem_tau` and `Precode.sigma_idx` (A3); `IsNode.succ` and
`IsNode.idx_succFun` (A4); and `IsEnd.existsUnique`, `Precode.exists_mem_fib_gt`,
`Precode.le_of_infinite`, `Precode.lt_of_notMem_fib`, `Precode.mem_Delta_idx`,
`Precode.exists_le_ncard` and `Precode.ne_of_mem_fib_le` (A5).

This file was written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.Lawrence

open Order Set
open scoped Ordinal

/-! ### Limits below an ordinal and fibres -/

/-- The limit ordinals below `γ` (`0` is not a limit). -/
def Lim (γ : Ordinal.{0}) : Set Ordinal.{0} := {ε | IsSuccLimit ε ∧ ε < γ}

/-- The fibre of `r` over `β` among the limits below `γ`. -/
def fib (r : Ordinal.{0} → Ordinal.{0}) (γ β : Ordinal.{0}) : Set Ordinal.{0} :=
  {ε ∈ Lim γ | r ε = β}

/-- All fibres of `r` among the limits below `γ` are finite. -/
def FiniteFibres (γ : Ordinal.{0}) (r : Ordinal.{0} → Ordinal.{0}) : Prop :=
  ∀ β, (fib r γ β).Finite

variable {γ γ' ε δ β : Ordinal.{0}} {r r' : Ordinal.{0} → Ordinal.{0}}

/-- Membership in `Lim γ`. -/
theorem mem_Lim : ε ∈ Lim γ ↔ IsSuccLimit ε ∧ ε < γ := Iff.rfl

/-- Membership in a fibre. -/
theorem mem_fib : ε ∈ fib r γ β ↔ ε ∈ Lim γ ∧ r ε = β := Iff.rfl

/-- `Lim` is monotone. -/
theorem Lim_mono (h : γ ≤ γ') : Lim γ ⊆ Lim γ' := fun _ hε => ⟨hε.1, hε.2.trans_le h⟩

/-- `fib` is monotone in the bound. -/
theorem fib_mono (h : γ ≤ γ') : fib r γ β ⊆ fib r γ' β := fun _ hε => ⟨Lim_mono h hε.1, hε.2⟩

/-- A fibre consists of limits below `γ`. -/
theorem fib_subset_Lim : fib r γ β ⊆ Lim γ := fun _ hε => hε.1

/-- Restricting a fibre to the limits below a smaller bound. -/
theorem fib_inter_Lim (h : γ' ≤ γ) : fib r γ β ∩ Lim γ' = fib r γ' β := by
  ext ε
  exact ⟨fun hε => ⟨hε.2, hε.1.2⟩, fun hε => ⟨fib_mono h hε, hε.1⟩⟩

/-- Fibres depend only on the values of `r` on `Lim γ`. -/
theorem fib_congr (h : EqOn r r' (Lim γ)) : fib r γ β = fib r' γ β := by
  ext ε
  exact ⟨fun hε => ⟨hε.1, (h hε.1).symm.trans hε.2⟩, fun hε => ⟨hε.1, (h hε.1).trans hε.2⟩⟩

/-- Finiteness of fibres passes to smaller bounds. -/
theorem FiniteFibres.mono (hf : FiniteFibres γ r) (h : γ' ≤ γ) : FiniteFibres γ' r :=
  fun β => (hf β).subset (fib_mono h)

/-- `FiniteFibres` depends only on the values on `Lim γ`. -/
theorem FiniteFibres.congr (hf : FiniteFibres γ r) (h : EqOn r r' (Lim γ)) :
    FiniteFibres γ r' := fun β => fib_congr h ▸ hf β

/-- There are no limits below `ω`. -/
theorem Lim_omega0 : Lim ω = ∅ :=
  eq_empty_of_forall_notMem fun _ hε => (Ordinal.omega0_le_of_isSuccLimit hε.1).not_gt hε.2

/-- A limit `ε` lies above `δ + ω` when `δ < ε`. -/
theorem add_omega0_le_of_lt (hε : IsSuccLimit ε) (h : δ < ε) : δ + ω ≤ ε := by
  rw [← Ordinal.add_sub_cancel_of_le h.le] at hε ⊢
  rcases Ordinal.isSuccLimit_add_iff.1 hε with hd | ⟨hd, -⟩
  · exact add_le_add_right (Ordinal.omega0_le_of_isSuccLimit hd) δ
  · have : ε = δ := by rw [← Ordinal.add_sub_cancel_of_le h.le, hd, add_zero]
    exact absurd h (this ▸ lt_irrefl δ)

/-- The limits below `γ + ω` are `γ` (if it is a limit) and the limits below `γ`. -/
theorem Lim_add_omega0 (hγ : IsSuccLimit γ) : Lim (γ + ω) = insert γ (Lim γ) := by
  ext ε
  constructor
  · rintro ⟨hε, hlt⟩
    rcases lt_trichotomy ε γ with h | rfl | h
    · exact Or.inr ⟨hε, h⟩
    · exact Or.inl rfl
    · exact absurd hlt (not_lt.2 (add_omega0_le_of_lt hε h))
  · rintro (rfl | hε)
    · exact ⟨hγ, lt_add_of_pos_right ε Ordinal.omega0_pos⟩
    · exact Lim_mono (le_self_add) hε

/-! ### Blocks -/

/-- The block `ω * (β / ω)` of `β`: the greatest limit or `0` that is at most `β`. -/
noncomputable def block (β : Ordinal.{0}) : Ordinal.{0} := ω * (β / ω)

/-- `β` is its block plus `β % ω`. -/
theorem block_add_mod (β : Ordinal.{0}) : block β + β % ω = β := Ordinal.div_add_mod β ω

/-- The remainder `β % ω` is finite. -/
theorem mod_omega0_lt (β : Ordinal.{0}) : β % ω < ω := Ordinal.mod_lt β Ordinal.omega0_ne_zero

/-- The block of `β` is at most `β`. -/
theorem block_le (β : Ordinal.{0}) : block β ≤ β := Ordinal.mul_div_le β ω

/-- The block of `β` is `0` or a limit. -/
theorem block_eq_zero_or_isSuccLimit (β : Ordinal.{0}) : block β = 0 ∨ IsSuccLimit (block β) := by
  rcases eq_or_ne (β / ω) 0 with h | h
  · left
    simp [block, h]
  · exact Or.inr (Ordinal.isSuccLimit_mul_left Ordinal.isSuccLimit_omega0
      (pos_iff_ne_zero.2 h))

/-- The block of `β < γ` is below `γ`. -/
theorem block_lt (h : β < γ) : block β < γ := (block_le β).trans_lt h

/-! ### A1: antitone values -/

/-- `r` is gap preserving on the limits below `γ`. -/
def GapPreserving (γ : Ordinal.{0}) (r : Ordinal.{0} → Ordinal.{0}) : Prop :=
  ∀ δ ∈ Lim γ, ∀ ε ∈ Lim γ, δ < ε → r ε ≤ r δ ∨ δ < r ε

/-- The limits `ε ≥ δ` below `γ` with `r ε < δ`. -/
def antitoneSet (r : Ordinal.{0} → Ordinal.{0}) (γ δ : Ordinal.{0}) : Set Ordinal.{0} :=
  {ε ∈ Lim γ | δ ≤ ε ∧ r ε < δ}

/-- An infinite set of ordinals contains a strictly increasing sequence. -/
theorem exists_strictMono_of_infinite {s : Set Ordinal.{0}} (hs : s.Infinite) :
    ∃ f : ℕ → Ordinal.{0}, StrictMono f ∧ ∀ n, f n ∈ s := by
  have := hs.to_subtype
  obtain ⟨f, hf | hf⟩ := Infinite.exists_strictMono_or_strictAnti s
  · exact ⟨fun n => (f n).val, fun _ _ h => hf h, fun n => (f n).property⟩
  · exact (not_strictAnti_of_wellFoundedLT f hf).elim

/-- On `antitoneSet r γ δ`, a gap-preserving `r` is antitone. -/
theorem GapPreserving.antitoneOn (hg : GapPreserving γ r) :
    AntitoneOn r (antitoneSet r γ δ) := by
  intro ε hε ε' hε' h
  rcases h.eq_or_lt with rfl | h
  · exact le_rfl
  rcases hg ε hε.1 ε' hε'.1 h with h' | h'
  · exact h'
  · exact absurd (h'.trans hε'.2.2) (not_lt.2 hε.2.1)

/-- **A1**: a gap-preserving `r` takes only finitely many values below `δ` at limits `ε ≥ δ`. -/
theorem finite_image_antitoneSet (hg : GapPreserving γ r) (δ : Ordinal.{0}) :
    (r '' antitoneSet r γ δ).Finite := by
  by_contra hinf
  obtain ⟨a, ha, haR⟩ := exists_strictMono_of_infinite hinf
  choose e he hre using haR
  refine not_strictAnti_of_wellFoundedLT e fun k l hkl => ?_
  by_contra hle
  rw [not_lt] at hle
  have := hg.antitoneOn (he k) (he l) hle
  rw [hre, hre] at this
  exact (ha hkl).not_ge this

/-- **A1**: if moreover all fibres are finite, then `antitoneSet r γ δ` is finite. -/
theorem finite_antitoneSet (hg : GapPreserving γ r) (hf : FiniteFibres γ r)
    (δ : Ordinal.{0}) : (antitoneSet r γ δ).Finite := by
  refine ((finite_image_antitoneSet hg δ).biUnion fun b _ => hf b).subset fun ε hε => ?_
  exact mem_biUnion (mem_image_of_mem r hε) ⟨hε.1, rfl⟩

/-! ### Regressive functions, precodes, nodes and ends -/

/-- Conditions PC1-PC3: `γ` is a limit, and on `Lim γ`, `r ε < ε`, `r ε` is isolated, and `r` is
gap preserving. -/
structure Regressive (γ : Ordinal.{0}) (r : Ordinal.{0} → Ordinal.{0}) : Prop where
  /-- `γ` is a limit ordinal. -/
  isSuccLimit : IsSuccLimit γ
  /-- `r` is regressive on `Lim γ`. -/
  lt : ∀ ε ∈ Lim γ, r ε < ε
  /-- The values of `r` on `Lim γ` are isolated. -/
  not_isSuccLimit : ∀ ε ∈ Lim γ, ¬ IsSuccLimit (r ε)
  /-- `r` is gap preserving on `Lim γ`. -/
  gap : GapPreserving γ r

/-- A precode: `Regressive` and every proper restriction has finite fibres (PC4). -/
structure Precode (γ : Ordinal.{0}) (r : Ordinal.{0} → Ordinal.{0}) : Prop
    extends Regressive γ r where
  /-- PC4: the restriction to each `ε ∈ Lim γ` has finite fibres. -/
  finiteFibres_of_mem : ∀ ε ∈ Lim γ, FiniteFibres ε r

/-- A node: a precode all of whose fibres are finite. -/
structure IsNode (γ : Ordinal.{0}) (r : Ordinal.{0} → Ordinal.{0}) : Prop
    extends Precode γ r where
  /-- All fibres of `r` on `Lim γ` are finite. -/
  finiteFibres : FiniteFibres γ r

/-- An end: a precode with an infinite fibre. -/
structure IsEnd (γ : Ordinal.{0}) (r : Ordinal.{0} → Ordinal.{0}) : Prop
    extends Precode γ r where
  /-- Some fibre of `r` on `Lim γ` is infinite. -/
  exists_infinite : ∃ β, (fib r γ β).Infinite

/-- Gap preservation passes to smaller bounds. -/
theorem GapPreserving.mono (hg : GapPreserving γ r) (h : γ' ≤ γ) : GapPreserving γ' r :=
  fun δ hδ ε hε => hg δ (Lim_mono h hδ) ε (Lim_mono h hε)

/-- Gap preservation depends only on the values on `Lim γ`. -/
theorem GapPreserving.congr (hg : GapPreserving γ r) (h : EqOn r r' (Lim γ)) :
    GapPreserving γ r' := by
  intro δ hδ ε hε hlt
  rw [← h hδ, ← h hε]
  exact hg δ hδ ε hε hlt

/-- Restricting a regressive function to a smaller limit. -/
theorem Regressive.mono (hr : Regressive γ r) (hγ' : IsSuccLimit γ') (h : γ' ≤ γ) :
    Regressive γ' r where
  isSuccLimit := hγ'
  lt ε hε := hr.lt ε (Lim_mono h hε)
  not_isSuccLimit ε hε := hr.not_isSuccLimit ε (Lim_mono h hε)
  gap := hr.gap.mono h

/-- The restriction to some `ε ∈ Lim γ`. -/
theorem Regressive.restrict (hr : Regressive γ r) (hε : ε ∈ Lim γ) : Regressive ε r :=
  hr.mono hε.1 hε.2.le

/-- `Regressive` depends only on the values on `Lim γ`. -/
theorem Regressive.congr (hr : Regressive γ r) (h : EqOn r r' (Lim γ)) : Regressive γ r' where
  isSuccLimit := hr.isSuccLimit
  lt ε hε := h hε ▸ hr.lt ε hε
  not_isSuccLimit ε hε := h hε ▸ hr.not_isSuccLimit ε hε
  gap := hr.gap.congr h

/-- A regressive function with finite fibres is a node (PC4 is then automatic). -/
theorem IsNode.of_finiteFibres (hr : Regressive γ r) (hf : FiniteFibres γ r) : IsNode γ r where
  toRegressive := hr
  finiteFibres_of_mem _ hε := hf.mono hε.2.le
  finiteFibres := hf

/-- The restriction of a precode to some `ε ∈ Lim γ` is a node. -/
theorem Precode.restrict (hc : Precode γ r) (hε : ε ∈ Lim γ) : IsNode ε r :=
  IsNode.of_finiteFibres (hc.toRegressive.restrict hε) (hc.finiteFibres_of_mem ε hε)

/-- The restriction of a node to a smaller limit is a node. -/
theorem IsNode.mono (hc : IsNode γ r) (hγ' : IsSuccLimit γ') (h : γ' ≤ γ) : IsNode γ' r :=
  IsNode.of_finiteFibres (hc.toRegressive.mono hγ' h) (hc.finiteFibres.mono h)

/-- `IsNode` depends only on the values on `Lim γ`. -/
theorem IsNode.congr (hc : IsNode γ r) (h : EqOn r r' (Lim γ)) : IsNode γ r' :=
  IsNode.of_finiteFibres (hc.toRegressive.congr h) (hc.finiteFibres.congr h)

/-- Every precode is a node or an end. -/
theorem Precode.isNode_or_isEnd (hc : Precode γ r) : IsNode γ r ∨ IsEnd γ r := by
  by_cases h : ∃ β, (fib r γ β).Infinite
  · exact Or.inr ⟨hc, h⟩
  · exact Or.inl ⟨hc, fun β => Set.not_infinite.1 fun hi => h ⟨β, hi⟩⟩

/-- `ω` with any `r` is a node (there are no limits below `ω`). -/
theorem isNode_omega0 (r : Ordinal.{0} → Ordinal.{0}) : IsNode ω r :=
  IsNode.of_finiteFibres
    { isSuccLimit := Ordinal.isSuccLimit_omega0
      lt := by simp [Lim_omega0]
      not_isSuccLimit := by simp [Lim_omega0]
      gap := by simp [GapPreserving, Lim_omega0] }
    fun β => (finite_empty).subset fun ε hε => by simpa [Lim_omega0] using hε.1

/-- The supremum of a bounded strictly increasing sequence of ordinals is a limit. -/
theorem isSuccLimit_iSup_of_strictMono {f : ℕ → Ordinal.{0}} (hf : StrictMono f)
    (hb : BddAbove (range f)) : IsSuccLimit (⨆ j, f j) := by
  refine Ordinal.isSuccLimit_iff.2 ⟨?_, isSuccPrelimit_of_succ_lt fun t ht => ?_⟩
  · exact ((zero_le.trans_lt (hf (Nat.lt_succ_self 0))).trans_le (le_ciSup hb 1)).ne'
  · obtain ⟨j, hj⟩ := (lt_ciSup_iff hb).1 ht
    exact (succ_le_of_lt hj).trans_lt ((hf (Nat.lt_succ_self j)).trans_le (le_ciSup hb (j + 1)))

/-! ### A2: the sets `tau` and the sequences `sigma` -/

/-- `τ`: the isolated `δ < γ` with `δ ≤ r ε` for every `ε ∈ Lim γ` above `δ`. -/
def tau (γ : Ordinal.{0}) (r : Ordinal.{0} → Ordinal.{0}) : Set Ordinal.{0} :=
  {δ | δ < γ ∧ ¬ IsSuccLimit δ ∧ ∀ ε ∈ Lim γ, δ < ε → δ ≤ r ε}

/-- `λ`: the largest element of `{b} ∪ fib r γ b`. -/
noncomputable def lam (r : Ordinal.{0} → Ordinal.{0}) (γ b : Ordinal.{0}) : Ordinal.{0} :=
  sSup (insert b (fib r γ b))

/-- `σ`: `σ 0 = 0` and `σ (j + 1) = λ (σ j) + 1`. -/
noncomputable def sigma (r : Ordinal.{0} → Ordinal.{0}) (γ : Ordinal.{0}) : ℕ → Ordinal.{0}
  | 0 => 0
  | n + 1 => lam r γ (sigma r γ n) + 1

/-- `Δ n`: the first `n + 1` values of `σ`. -/
noncomputable def Delta (r : Ordinal.{0} → Ordinal.{0}) (γ : Ordinal.{0}) (n : ℕ) :
    Set Ordinal.{0} :=
  sigma r γ '' Iic n

/-- `σ 0 = 0`. -/
@[simp] theorem sigma_zero : sigma r γ 0 = 0 := rfl

/-- The recursion step of `σ`. -/
theorem sigma_succ (n : ℕ) : sigma r γ (n + 1) = lam r γ (sigma r γ n) + 1 := rfl

/-- `τ` depends only on the values on `Lim γ`. -/
theorem tau_congr (h : EqOn r r' (Lim γ)) : tau γ r = tau γ r' := by
  ext δ
  refine and_congr_right fun _ => and_congr_right fun _ => ?_
  exact forall₂_congr fun ε hε => by rw [h hε]

/-- `λ` depends only on the values on `Lim γ`. -/
theorem lam_congr (h : EqOn r r' (Lim γ)) (b : Ordinal.{0}) : lam r γ b = lam r' γ b := by
  rw [lam, lam, fib_congr h]

/-- `σ` depends only on the values on `Lim γ`. -/
theorem sigma_congr (h : EqOn r r' (Lim γ)) : sigma r γ = sigma r' γ := by
  funext n
  induction n with
  | zero => rfl
  | succ n ih => rw [sigma_succ, sigma_succ, ih, lam_congr h]

/-- `Δ` depends only on the values on `Lim γ`. -/
theorem Delta_congr (h : EqOn r r' (Lim γ)) (n : ℕ) : Delta r γ n = Delta r' γ n := by
  rw [Delta, Delta, sigma_congr h]

section lam

variable {b : Ordinal.{0}} (hb : (fib r γ b).Finite)
include hb

/-- For a finite fibre, `λ b` is `b` or an element of the fibre over `b`. -/
theorem lam_mem : lam r γ b = b ∨ lam r γ b ∈ fib r γ b :=
  (insert_nonempty b _).csSup_mem (hb.insert b)

/-- `b ≤ λ b` for a finite fibre. -/
theorem le_lam : b ≤ lam r γ b := le_csSup (hb.insert b).bddAbove (mem_insert b _)

/-- Every element of a finite fibre over `b` is at most `λ b`. -/
theorem le_lam_of_mem (h : ε ∈ fib r γ b) : ε ≤ lam r γ b :=
  le_csSup (hb.insert b).bddAbove (mem_insert_of_mem b h)

/-- `λ b < γ` when `b < γ` and the fibre over `b` is finite. -/
theorem lam_lt (h : b < γ) : lam r γ b < γ := by
  rcases lam_mem hb with h' | h'
  · rw [h']
    exact h
  · exact h'.1.2

end lam

/-- `0` is not a limit. -/
theorem not_isSuccLimit_zero : ¬ IsSuccLimit (0 : Ordinal.{0}) := fun h => h.pos.ne' rfl

section A2

variable (hr : Regressive γ r) (hf : FiniteFibres γ r)
include hr

/-- `0 ∈ τ`. -/
theorem zero_mem_tau : (0 : Ordinal.{0}) ∈ tau γ r :=
  ⟨hr.isSuccLimit.pos, not_isSuccLimit_zero, fun _ _ _ => zero_le⟩

include hf

/-- The successor step of **A2(b)**: if `b ∈ τ` then `λ b + 1 ∈ τ`. -/
theorem lam_add_one_mem_tau {b : Ordinal.{0}} (hb : b ∈ tau γ r) : lam r γ b + 1 ∈ tau γ r := by
  refine ⟨hr.isSuccLimit.add_one_lt (lam_lt (hf b) hb.1), not_isSuccLimit_add_one _,
    fun ε hε hlt => ?_⟩
  rw [Order.add_one_le_iff]
  have hlam : lam r γ b < ε := (Order.lt_add_one_iff.2 le_rfl).trans hlt
  have hbε : b < r ε := by
    refine (hb.2.2 ε hε ((le_lam (hf b)).trans_lt hlam)).lt_of_ne fun heq => ?_
    exact (le_lam_of_mem (hf b) ⟨hε, heq.symm⟩).not_gt hlam
  rcases lam_mem (hf b) with h | h
  · rw [h]
    exact hbε
  · rcases hr.gap _ h.1 ε hε hlam with h' | h'
    · rw [h.2] at h'
      exact absurd hbε (not_lt.2 h')
    · exact h'

/-- **A2(b)**: `σ j ∈ τ`. -/
theorem sigma_mem_tau (j : ℕ) : sigma r γ j ∈ tau γ r := by
  induction j with
  | zero => exact zero_mem_tau hr
  | succ j ih => exact lam_add_one_mem_tau hr hf ih

/-- **A2(a)**: `σ j < γ`. -/
theorem sigma_lt (j : ℕ) : sigma r γ j < γ := (sigma_mem_tau hr hf j).1

/-- **A2(a)**: `σ j` is isolated. -/
theorem not_isSuccLimit_sigma (j : ℕ) : ¬ IsSuccLimit (sigma r γ j) :=
  (sigma_mem_tau hr hf j).2.1

omit hr hf in
/-- `λ (σ j) < σ (j + 1)`. -/
theorem lam_sigma_lt_sigma_succ (j : ℕ) : lam r γ (sigma r γ j) < sigma r γ (j + 1) :=
  Order.lt_add_one_iff.2 le_rfl

omit hr in
/-- **A2(c)**: `σ` is strictly increasing. -/
theorem strictMono_sigma : StrictMono (sigma r γ) :=
  strictMono_nat_of_lt_succ fun j =>
    (le_lam (hf _)).trans_lt (lam_sigma_lt_sigma_succ j)

omit hr in
/-- **A2(c)**: `σ` is injective. -/
theorem injective_sigma : Function.Injective (sigma r γ) := (strictMono_sigma hf).injective

omit hr in
/-- **A2(d)**: no element of `τ` lies strictly between `σ j` and `σ (j + 1)`. -/
theorem notMem_tau_of_lt_of_lt {j : ℕ} (h₁ : sigma r γ j < δ) (h₂ : δ < sigma r γ (j + 1)) :
    δ ∉ tau γ r := by
  intro hδ
  rw [sigma_succ, Order.lt_add_one_iff] at h₂
  rcases lam_mem (hf (sigma r γ j)) with h | h
  · exact absurd (h₂.trans h.le) (not_le.2 h₁)
  · rcases h₂.eq_or_lt with rfl | h₂
    · exact hδ.2.1 h.1.1
    · have := hδ.2.2 _ h.1 h₂
      rw [h.2] at this
      exact absurd h₁ (not_lt.2 this)

/-- **A2(e)**: `σ` is cofinal in `γ`. -/
theorem exists_lt_sigma (hδ : δ < γ) : ∃ j, δ < sigma r γ j := by
  by_contra hcon
  push Not at hcon
  have hbdd : BddAbove (range (sigma r γ)) := ⟨δ, forall_mem_range.2 hcon⟩
  have hs := isSuccLimit_iSup_of_strictMono (strictMono_sigma hf) hbdd
  have hsγ : (⨆ j, sigma r γ j) < γ := (ciSup_le hcon).trans_lt hδ
  obtain ⟨j, hj⟩ := (lt_ciSup_iff hbdd).1 (hr.lt _ ⟨hs, hsγ⟩)
  have hjs : sigma r γ j < ⨆ j, sigma r γ j :=
    (strictMono_sigma hf (Nat.lt_succ_self j)).trans_le (le_ciSup hbdd (j + 1))
  exact (not_le.2 hj) ((sigma_mem_tau hr hf j).2.2 _ ⟨hs, hsγ⟩ hjs)

/-- **A2(e)**: the supremum of `σ` is `γ`. -/
theorem iSup_sigma : ⨆ j, sigma r γ j = γ := by
  refine le_antisymm (ciSup_le fun j => (sigma_lt hr hf j).le) (le_of_forall_lt fun δ hδ => ?_)
  obtain ⟨j, hj⟩ := exists_lt_sigma hr hf hδ
  exact hj.trans_le (le_ciSup ⟨γ, forall_mem_range.2 fun j => (sigma_lt hr hf j).le⟩ j)

/-- **A2(f)**: `τ` is the range of `σ`. -/
theorem range_sigma : range (sigma r γ) = tau γ r := by
  classical
  refine Subset.antisymm (range_subset_iff.2 (sigma_mem_tau hr hf)) fun δ hδ => ?_
  have h : ∃ j, δ < sigma r γ j := exists_lt_sigma hr hf hδ.1
  obtain ⟨i, hi⟩ : ∃ i, Nat.find h = i + 1 := Nat.exists_eq_succ_of_ne_zero fun h0 => by
    have := Nat.find_spec h
    rw [h0, sigma_zero] at this
    exact (not_lt.2 zero_le) this
  have hlt : δ < sigma r γ (i + 1) := hi ▸ Nat.find_spec h
  have hle : sigma r γ i ≤ δ := not_lt.1 (Nat.find_min h (by rw [hi]; exact Nat.lt_succ_self i))
  rcases hle.eq_or_lt with heq | hlt'
  · exact ⟨i, heq⟩
  · exact absurd hδ (notMem_tau_of_lt_of_lt hf hlt' hlt)

/-- **A2(f)**: membership in `τ`. -/
theorem mem_tau_iff : δ ∈ tau γ r ↔ ∃ j, sigma r γ j = δ := by
  rw [← range_sigma hr hf, mem_range]

/-- **A2(g)**: an element of `τ` that is at most `σ n` lies in `Δ n`. -/
theorem mem_Delta_of_mem_tau {n : ℕ} (hδ : δ ∈ tau γ r) (hle : δ ≤ sigma r γ n) :
    δ ∈ Delta r γ n := by
  obtain ⟨j, rfl⟩ := (mem_tau_iff hr hf).1 hδ
  exact ⟨j, mem_Iic.2 ((strictMono_sigma hf).le_iff_le.1 hle), rfl⟩

omit hr in
/-- **A2(g)**: only finitely many limits below `γ` take a value of `r` in `Δ n`. -/
theorem finite_setOf_mem_Delta (n : ℕ) : {ε ∈ Lim γ | r ε ∈ Delta r γ n}.Finite := by
  refine ((finite_Iic n).biUnion fun j _ => hf (sigma r γ j)).subset ?_
  rintro ε ⟨hε, j, hj, hrε⟩
  exact mem_biUnion hj ⟨hε, hrε.symm⟩

end A2

/-- **A2(g)**: `Δ n` is finite. -/
theorem finite_Delta (n : ℕ) : (Delta r γ n).Finite := (finite_Iic n).image _

/-- `σ j ∈ Δ n` for `j ≤ n`. -/
theorem sigma_mem_Delta {j n : ℕ} (h : j ≤ n) : sigma r γ j ∈ Delta r γ n := ⟨j, mem_Iic.2 h, rfl⟩

/-- `Δ n ⊆ τ`. -/
theorem Delta_subset_tau (hr : Regressive γ r) (hf : FiniteFibres γ r) (n : ℕ) :
    Delta r γ n ⊆ tau γ r := by
  rintro _ ⟨j, -, rfl⟩
  exact sigma_mem_tau hr hf j

/-- `Δ` is monotone. -/
theorem Delta_mono {m n : ℕ} (h : m ≤ n) : Delta r γ m ⊆ Delta r γ n :=
  image_mono (Iic_subset_Iic.2 h)

/-- **A2(h)**: if there are no limits below `γ`, then `σ j = j`. -/
theorem sigma_eq_of_Lim_eq_empty (h : Lim γ = ∅) (j : ℕ) : sigma r γ j = j := by
  have hfib : ∀ b, fib r γ b = ∅ := fun b => subset_empty_iff.1 (h ▸ fib_subset_Lim)
  induction j with
  | zero => rfl
  | succ j ih => rw [sigma_succ, lam, hfib, insert_empty_eq, csSup_singleton, ih, Nat.cast_succ]

/-- **A2(h)** for the root: `σ j = j` when `γ = ω`. -/
theorem sigma_omega0 (j : ℕ) : sigma r ω j = j := sigma_eq_of_Lim_eq_empty Lim_omega0 j

/-! ### A3: the values of `r` lie in `τ` of the restriction -/

/-- **A3**: for `ε ∈ Lim γ`, `r ε ∈ τ` of the restriction of `r` to `ε`. -/
theorem Regressive.mem_tau (hr : Regressive γ r) (hε : ε ∈ Lim γ) : r ε ∈ tau ε r := by
  refine ⟨hr.lt ε hε, hr.not_isSuccLimit ε hε, fun δ hδ hlt => ?_⟩
  rcases hr.gap δ (Lim_mono hε.2.le hδ) ε hε hδ.2 with h | h
  · exact h
  · exact absurd h (not_lt.2 hlt.le)

/-- **A3**: for a precode and `ε ∈ Lim γ` there is exactly one `n` with `σ n = r ε`, where `σ`
is the sequence of the restriction to `ε`. -/
theorem Precode.existsUnique_sigma_eq (hc : Precode γ r) (hε : ε ∈ Lim γ) :
    ∃! n, sigma r ε n = r ε := by
  have hn := hc.restrict hε
  obtain ⟨n, hn'⟩ := (mem_tau_iff hn.toRegressive hn.finiteFibres).1 (hc.mem_tau hε)
  exact ⟨n, hn', fun m hm => injective_sigma hn.finiteFibres (hm.trans hn'.symm)⟩

/-- The index `n_ε`: the `n` with `sigma r ε n = r ε` (it exists and is unique for `ε ∈ Lim γ`
of a precode; see `sigma_idx`, `idx_eq_iff`). -/
noncomputable def idx (r : Ordinal.{0} → Ordinal.{0}) (ε : Ordinal.{0}) : ℕ :=
  Classical.epsilon fun n => sigma r ε n = r ε

/-- If some `σ n` equals `r ε`, then `σ (idx r ε) = r ε`. -/
theorem sigma_idx_of_exists (h : ∃ n, sigma r ε n = r ε) : sigma r ε (idx r ε) = r ε :=
  Classical.epsilon_spec h

/-- With finite fibres below `ε`, `idx r ε` is the unique index of `r ε`. -/
theorem idx_eq_of_sigma_eq {n : ℕ} (hf : FiniteFibres ε r) (h : sigma r ε n = r ε) :
    idx r ε = n :=
  injective_sigma hf ((sigma_idx_of_exists ⟨n, h⟩).trans h.symm)

/-- **A3**: `σ (n_ε) = r ε`. -/
theorem Precode.sigma_idx (hc : Precode γ r) (hε : ε ∈ Lim γ) : sigma r ε (idx r ε) = r ε :=
  sigma_idx_of_exists (hc.existsUnique_sigma_eq hε).exists

/-- **A3**: `n_ε` is the unique index of `r ε`. -/
theorem Precode.idx_eq_iff (hc : Precode γ r) (hε : ε ∈ Lim γ) {n : ℕ} :
    idx r ε = n ↔ sigma r ε n = r ε :=
  ⟨fun h => h ▸ hc.sigma_idx hε, idx_eq_of_sigma_eq (hc.finiteFibres_of_mem ε hε)⟩

/-! ### A4: successors of nodes are nodes -/

/-- The function of the successor of `(γ, r)` at level `n`: `r` updated at `γ` to `σ n`. -/
noncomputable def succFun (r : Ordinal.{0} → Ordinal.{0}) (γ : Ordinal.{0}) (n : ℕ) :
    Ordinal.{0} → Ordinal.{0} :=
  Function.update r γ (sigma r γ n)

/-- The successor function takes the value `σ n` at `γ`. -/
theorem succFun_self (n : ℕ) : succFun r γ n γ = sigma r γ n := Function.update_self _ _ _

/-- The successor function agrees with `r` on `Lim γ`. -/
theorem succFun_eqOn (n : ℕ) : EqOn (succFun r γ n) r (Lim γ) :=
  fun _ hε => Function.update_of_ne hε.2.ne _ _

/-- The successor function has the same `σ` at `γ` as `r`. -/
theorem sigma_succFun (n : ℕ) : sigma (succFun r γ n) γ = sigma r γ :=
  sigma_congr (succFun_eqOn n)

/-- **A4**: the successor of a node at any level is a node. -/
theorem IsNode.succ (hc : IsNode γ r) (n : ℕ) : IsNode (γ + ω) (succFun r γ n) := by
  have hL := Lim_add_omega0 hc.isSuccLimit
  have hτ := sigma_mem_tau hc.toRegressive hc.finiteFibres n
  refine IsNode.of_finiteFibres
    ⟨Ordinal.isSuccLimit_add γ Ordinal.isSuccLimit_omega0, ?_, ?_, ?_⟩ ?_
  · intro ε hε
    rw [hL] at hε
    rcases hε with rfl | hε
    · rw [succFun_self]
      exact hτ.1
    · rw [succFun_eqOn n hε]
      exact hc.lt ε hε
  · intro ε hε
    rw [hL] at hε
    rcases hε with rfl | hε
    · rw [succFun_self]
      exact hτ.2.1
    · rw [succFun_eqOn n hε]
      exact hc.not_isSuccLimit ε hε
  · intro δ hδ ε hε hlt
    rw [hL] at hδ hε
    rcases hδ with rfl | hδ
    · rcases hε with rfl | hε
      · exact absurd hlt (lt_irrefl _)
      · exact absurd (hlt.trans hε.2) (lt_irrefl _)
    rw [succFun_eqOn n hδ]
    rcases hε with hεγ | hε
    · rw [hεγ, succFun_self]
      by_cases h : sigma r γ n < δ
      · exact Or.inl (hτ.2.2 δ hδ h)
      · refine Or.inr ((not_lt.1 h).lt_of_ne fun heq => ?_)
        exact hτ.2.1 (heq ▸ hδ.1)
    · rw [succFun_eqOn n hε]
      exact hc.gap δ hδ ε hε hlt
  · intro β
    refine ((hc.finiteFibres β).insert γ).subset fun ε hε => ?_
    have hε' := hε.1
    rw [hL] at hε'
    rcases hε' with rfl | hε'
    · exact mem_insert _ _
    · exact mem_insert_of_mem _ ⟨hε', (succFun_eqOn n hε').symm.trans hε.2⟩

/-- **A4**: the restriction of the successor to `γ` has the same fibres. -/
theorem fib_succFun (n : ℕ) (β : Ordinal.{0}) : fib (succFun r γ n) γ β = fib r γ β :=
  fib_congr (succFun_eqOn n)

/-- **A4**: the index of the successor at the new level `γ` is `n`. -/
theorem IsNode.idx_succFun (hc : IsNode γ r) (n : ℕ) : idx (succFun r γ n) γ = n :=
  idx_eq_of_sigma_eq (hc.finiteFibres.congr (succFun_eqOn n).symm)
    (by rw [sigma_succFun, succFun_self])

/-! ### A5: ends -/

/-- The supremum of a nonempty bounded set of limits is a limit. -/
theorem isSuccLimit_csSup {s : Set Ordinal.{0}} (hne : s.Nonempty) (hb : BddAbove s)
    (hs : ∀ a ∈ s, IsSuccLimit a) : IsSuccLimit (sSup s) := by
  obtain ⟨a, ha⟩ := hne
  refine Ordinal.isSuccLimit_iff.2 ⟨((hs a ha).pos.trans_le (le_csSup hb ha)).ne',
    isSuccPrelimit_of_succ_lt fun t ht => ?_⟩
  obtain ⟨b, hb', htb⟩ := (lt_csSup_iff hb ⟨a, ha⟩).1 ht
  exact ((hs b hb').succ_lt htb).trans_le (le_csSup hb hb')

section A5

variable {l l' : Ordinal.{0}} (hc : Precode γ r) (hl : (fib r γ l).Infinite)
include hc hl

/-- **A5(a)**: an infinite fibre of a precode is cofinal in `γ`. -/
theorem Precode.exists_mem_fib_gt (hδ : δ < γ) : ∃ ε ∈ fib r γ l, δ < ε := by
  have hne := hl.nonempty
  have hb : BddAbove (fib r γ l) := ⟨γ, fun x hx => hx.1.2.le⟩
  have hsγ : sSup (fib r γ l) = γ := by
    refine (csSup_le hne fun x hx => hx.1.2.le).antisymm (not_lt.1 fun hlt => hl ?_)
    have hs := isSuccLimit_csSup hne hb fun x hx => hx.1.1
    refine ((hc.finiteFibres_of_mem _ ⟨hs, hlt⟩ l).insert (sSup (fib r γ l))).subset ?_
    intro x hx
    rcases (le_csSup hb hx).eq_or_lt with h | h
    · exact h ▸ mem_insert _ _
    · exact mem_insert_of_mem _ ⟨⟨hx.1.1, h⟩, hx.2⟩
  rw [← hsγ] at hδ
  exact (lt_csSup_iff hb hne).1 hδ

/-- **A5(a)**: `γ` is a limit of limits: `ε + ω < γ` for every `ε ∈ Lim γ`. -/
theorem Precode.add_omega0_lt (hε : ε ∈ Lim γ) : ε + ω < γ := by
  obtain ⟨x, hx, hεx⟩ := hc.exists_mem_fib_gt hl hε.2
  exact (add_omega0_le_of_lt hx.1.1 hεx).trans_lt hx.1.2

/-- **A5(a)**: `ε + ω ∈ Lim γ` for every `ε ∈ Lim γ`. -/
theorem Precode.add_omega0_mem_Lim (hε : ε ∈ Lim γ) : ε + ω ∈ Lim γ :=
  ⟨Ordinal.isSuccLimit_add ε Ordinal.isSuccLimit_omega0, hc.add_omega0_lt hl hε⟩

/-- The value of an infinite fibre is below `γ`. -/
theorem Precode.lt_of_infinite : l < γ := by
  obtain ⟨x, hx⟩ := hl.nonempty
  exact hx.2 ▸ (hc.lt x hx.1).trans hx.1.2

/-- The value of an infinite fibre is isolated. -/
theorem Precode.not_isSuccLimit_of_infinite : ¬ IsSuccLimit l := by
  obtain ⟨x, hx⟩ := hl.nonempty
  exact hx.2 ▸ hc.not_isSuccLimit x hx.1

/-- **A5(b)**: for `ε ∈ Lim γ` above `l`, `l ≤ r ε`. -/
theorem Precode.le_of_infinite (hε : ε ∈ Lim γ) (hlt : l < ε) : l ≤ r ε := by
  obtain ⟨x, hx, hεx⟩ := hc.exists_mem_fib_gt hl hε.2
  rcases hc.gap ε hε x hx.1 hεx with h | h
  · exact hx.2 ▸ h
  · exact absurd (hx.2 ▸ h) (not_lt.2 hlt.le)

/-- **A5(c)**: if `ε ∈ Lim γ` is not in the infinite fibre and `γ'` is an element of the fibre
below `ε`, then `γ' < r ε`. -/
theorem Precode.lt_of_notMem_fib (hε : ε ∈ Lim γ) (hnot : ε ∉ fib r γ l)
    (hγ' : γ' ∈ fib r γ l) (hlt : γ' < ε) : γ' < r ε := by
  rcases hc.gap γ' hγ'.1 ε hε hlt with h | h
  · rw [hγ'.2] at h
    have hlγ' : l < γ' := hγ'.2 ▸ hc.lt γ' hγ'.1
    exact absurd ⟨hε, h.antisymm (hc.le_of_infinite hl hε (hlγ'.trans hlt))⟩ hnot
  · exact h

/-- **A5(d)**: for `ε ∈ Lim γ` above `l`, `l ∈ Δ (n_ε)` of the restriction to `ε`. -/
theorem Precode.mem_Delta_idx (hε : ε ∈ Lim γ) (hlt : l < ε) : l ∈ Delta r ε (idx r ε) := by
  have hn := hc.restrict hε
  refine mem_Delta_of_mem_tau hn.toRegressive hn.finiteFibres
    ⟨hlt, hc.not_isSuccLimit_of_infinite hl, fun ε' hε' hlt' =>
      hc.le_of_infinite hl (Lim_mono hε.2.le hε') hlt'⟩ ?_
  rw [hc.sigma_idx hε]
  exact hc.le_of_infinite hl hε hlt

/-- **A5(e)**: the infinite fibre has elements with arbitrarily many elements of the fibre below
them. -/
theorem Precode.exists_le_ncard (N : ℕ) : ∃ γ' ∈ fib r γ l, N ≤ (fib r γ' l).ncard := by
  obtain ⟨T, hT, hTf, hTN⟩ := hl.exists_subset_ncard_eq (N + 1)
  have hTne : T.Nonempty := nonempty_of_ncard_ne_zero (by omega)
  have hm := hTne.csSup_mem hTf
  refine ⟨sSup T, hT hm, ?_⟩
  have hsub : T \ {sSup T} ⊆ fib r (sSup T) l := by
    rintro x ⟨hx, hxm⟩
    exact ⟨⟨(hT hx).1.1, (le_csSup hTf.bddAbove hx).lt_of_ne hxm⟩, (hT hx).2⟩
  have := ncard_sdiff_singleton_add_one hm hTf
  calc N = (T \ {sSup T}).ncard := by omega
    _ ≤ _ := ncard_le_ncard hsub (hc.finiteFibres_of_mem _ (hT hm).1 l)

/-- **A5(f)**: above an element `γ'` of the infinite fibre, `r` never takes a value `β < γ'`
other than `l`. -/
theorem Precode.ne_of_mem_fib_le (hγ' : γ' ∈ fib r γ l) (hβ : β < γ') (hne : β ≠ l)
    (hε : ε ∈ Lim γ) (hle : γ' ≤ ε) : r ε ≠ β := by
  by_cases hεF : ε ∈ fib r γ l
  · exact hεF.2 ▸ hne.symm
  · have hlt : γ' < ε := hle.lt_of_ne fun h => hεF (h ▸ hγ')
    exact (hβ.trans (hc.lt_of_notMem_fib hl hε hεF hγ' hlt)).ne'

/-- **A5(f)**, as a set. -/
theorem Precode.setOf_eq_empty (hγ' : γ' ∈ fib r γ l) (hβ : β < γ') (hne : β ≠ l) :
    {ε ∈ Lim γ | γ' ≤ ε ∧ r ε = β} = ∅ :=
  eq_empty_of_forall_notMem fun _ hε => hc.ne_of_mem_fib_le hl hγ' hβ hne hε.1 hε.2.1 hε.2.2

end A5

/-- **A5(a)**: two infinite fibres of a precode have the same value. -/
theorem Precode.eq_of_infinite {l l' : Ordinal.{0}} (hc : Precode γ r)
    (hl : (fib r γ l).Infinite) (hl' : (fib r γ l').Infinite) : l = l' := by
  have key : ∀ {a b : Ordinal.{0}}, (fib r γ a).Infinite → (fib r γ b).Infinite → ¬ a < b := by
    intro a b ha hb hab
    obtain ⟨x, hx, hbx⟩ := hc.exists_mem_fib_gt ha (hc.lt_of_infinite hb)
    obtain ⟨y, hy, hxy⟩ := hc.exists_mem_fib_gt hb hx.1.2
    rcases hc.gap x hx.1 y hy.1 hxy with h | h
    · rw [hx.2, hy.2] at h
      exact absurd hab (not_lt.2 h)
    · rw [hy.2] at h
      exact absurd hbx (not_lt.2 h.le)
  exact le_antisymm (not_lt.1 (key hl' hl)) (not_lt.1 (key hl hl'))

/-- **A5(a)**: an end has exactly one infinite fibre. -/
theorem IsEnd.existsUnique (hc : IsEnd γ r) : ∃! l, (fib r γ l).Infinite := by
  obtain ⟨l, hl⟩ := hc.exists_infinite
  exact ⟨l, hl, fun l' hl' => (hc.toPrecode.eq_of_infinite hl hl').symm⟩

end TopologyByExample.Lawrence

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.Morita.Paracompact
section _Consolidated_004

/-!
# A normal space whose product with its Stone–Čech compactification is normal is paracompact

We prove that a normal `T₁` space `X` such that `X × βX` is normal is paracompact. This is one
direction of Tamano's classical theorem (a Tychonoff space `X` is paracompact if and only if
`X × βX` is normal). The argument is written up here from our own reconstruction of the standard
proof; nothing in it is claimed to be new.

Let `ι : X → βX` be the canonical embedding, let `(U i)` be an open cover of `X`, and choose open
sets `V i` of `βX` with `ι ⁻¹' V i = U i`. The compact set `K = βX ∖ ⋃ i, V i` misses the image of
`ι`, so the graph of `ι` (closed, since `βX` is Hausdorff) is disjoint from the closed set `X × K`.
Urysohn's lemma in `X × βX` gives `f : X × βX → [0, 1]` vanishing on the graph and equal to `1` on
`X × K`. The curried map `φ : X → C(βX, ℝ)` is continuous for the sup metric, and its range is a
metric space, hence paracompact. Pulling back a locally finite refinement of the cover of the range
by balls of radius `1 / 3` about the points `φ x` gives a locally finite open cover `(O s)` of `X`
such that `f (x s, ι x') < 1 / 3` whenever `x' ∈ O s`. The compact set
`{y | f (x s, y) ≤ 1 / 3}` misses `K`, so it is covered by finitely many `V i`, and therefore each
`O s` is covered by finitely many `U i`. Intersecting each `O s` with those finitely many `U i`
gives the required locally finite open refinement.

As a consequence, a normal `T₁` space whose product with every normal `T₁` space `Y` is normal,
provided `Y × M` is normal for every metrizable `M`, is paracompact: apply the hypothesis to the
compact Hausdorff space `Y = βX`, whose product with any metrizable (hence paracompact) space is
paracompact and Hausdorff, hence normal. This hypothesis is the one in Morita's conjecture M(b)
(catalogue problem TBE-OP-0042), and this file is used in the proof of that conjecture in
`TopologyByExample.OpenProblems.Solutions.Morita.ConjecturesBC`.

## Main results

* `TopologyByExample.Morita.paracompactSpace_of_locallyFinite_finiteCover`: a space in which every
  open cover has a locally finite open cover each of whose members lies in a finite union of
  members of the original cover is paracompact.
* `TopologyByExample.Morita.paracompactSpace_of_normalSpace_prod_stoneCech`: the Tamano-type
  theorem.
* `TopologyByExample.Morita.paracompactSpace_of_moritaB_hyp`: the hypothesis of Morita's
  conjecture M(b) implies paracompactness.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.Morita

universe u

/-- If every open cover of `X` has a locally finite open cover each of whose members is contained
in a finite union of members of the original cover, then `X` is paracompact. -/
theorem paracompactSpace_of_locallyFinite_finiteCover {X : Type u} [TopologicalSpace X]
    (H : ∀ (ι : Type u) (U : ι → Set X), (∀ i, IsOpen (U i)) → ⋃ i, U i = univ →
      ∃ (β : Type u) (O : β → Set X), (∀ b, IsOpen (O b)) ∧ ⋃ b, O b = univ ∧
        LocallyFinite O ∧ ∀ b, ∃ F : Finset ι, O b ⊆ ⋃ i ∈ F, U i) :
    ParacompactSpace X where
  locallyFinite_refinement ι U hU hcov := by
    obtain ⟨β, O, hO, hOcov, hlf, hF⟩ := H ι U hU hcov
    choose F hF using hF
    refine ⟨Σ b, {i // i ∈ F b}, fun p => O p.fst ∩ U p.snd.val,
      fun p => (hO p.fst).inter (hU p.snd.val),
      ?_, ?_, fun p => ⟨p.snd.val, inter_subset_right⟩⟩
    · refine eq_univ_of_forall fun x => ?_
      obtain ⟨b, hb⟩ := mem_iUnion.1 (hOcov ▸ mem_univ x : x ∈ ⋃ b, O b)
      obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (hF b hb)
      exact mem_iUnion.2 ⟨⟨b, i, hi⟩, hb, hxi⟩
    · intro x
      obtain ⟨n, hn, hfin⟩ := hlf x
      refine ⟨n, hn, ?_⟩
      have hsub : {p : Σ b, {i // i ∈ F b} | (O p.fst ∩ U p.snd.val ∩ n).Nonempty} ⊆
          Sigma.fst ⁻¹' {b | (O b ∩ n).Nonempty} := fun p ⟨y, ⟨hy, _⟩, hyn⟩ => ⟨y, hy, hyn⟩
      refine Set.Finite.subset (hfin.preimage' fun b _ => ?_) hsub
      refine (finite_range (Sigma.mk (β := fun b => {i // i ∈ F b}) b)).subset ?_
      rintro ⟨b', i⟩ (rfl : b' = b)
      exact ⟨i, rfl⟩

/-- **Tamano-type theorem.** A normal `T₁` space whose product with its Stone–Čech
compactification is normal is paracompact. -/
theorem paracompactSpace_of_normalSpace_prod_stoneCech {X : Type u} [TopologicalSpace X]
    [NormalSpace X] [T1Space X] (h : NormalSpace (X × StoneCech X)) : ParacompactSpace X := by
  refine paracompactSpace_of_locallyFinite_finiteCover fun ι U hU hcov => ?_
  let e : X → StoneCech X := stoneCechUnit
  have he : Topology.IsInducing e := isInducing_stoneCechUnit
  have hec : Continuous e := continuous_stoneCechUnit
  choose V hV hVU using fun i => he.isOpen_iff.1 (hU i)
  let K : Set (StoneCech X) := (⋃ i, V i)ᶜ
  have hK : IsClosed K := (isOpen_iUnion hV).isClosed_compl
  have hΔ : IsClosed {p : X × StoneCech X | e p.1 = p.2} :=
    isClosed_eq (hec.comp continuous_fst) continuous_snd
  have hXK : IsClosed (Prod.snd ⁻¹' K : Set (X × StoneCech X)) := hK.preimage continuous_snd
  have hdisj : Disjoint {p : X × StoneCech X | e p.1 = p.2} (Prod.snd ⁻¹' K) := by
    rw [Set.disjoint_left]
    rintro ⟨x, y⟩ (hxy : e x = y) (hy : y ∈ K)
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov ▸ mem_univ x : x ∈ ⋃ i, U i)
    rw [← hVU i] at hi
    exact hy (mem_iUnion.2 ⟨i, hxy ▸ hi⟩)
  obtain ⟨f, hf0, hf1, -⟩ := exists_continuous_zero_one_of_isClosed hΔ hXK hdisj
  -- the curried map into the metric space `C(βX, ℝ)` and its range
  let φ : C(X, C(StoneCech X, ℝ)) := f.curry
  let ψ : X → range φ := rangeFactorization φ
  have hψ : Continuous ψ := φ.continuous.subtype_mk _
  obtain ⟨β, G, hGo, hGcov, hGlf, hGsub⟩ :=
    ParacompactSpace.locallyFinite_refinement (X := range φ) X
      (fun x => {z | dist (z : C(StoneCech X, ℝ)) (φ x) < 1 / 3})
      (fun x => isOpen_lt (continuous_subtypeVal.dist continuous_const) continuous_const)
      (eq_univ_of_forall fun z => by
        obtain ⟨x, hx⟩ := z.property
        exact mem_iUnion.2 ⟨x, by simp [← hx]⟩)
  choose c hc using hGsub
  refine ⟨β, fun b => ψ ⁻¹' G b, fun b => (hGo b).preimage hψ, ?_,
    hGlf.preimage_continuous hψ, fun b => ?_⟩
  · simp only [← preimage_iUnion, hGcov, preimage_univ]
  -- the compact set where `f (c b, ·) ≤ 1 / 3` lies in a finite union of the `V i`
  let C : Set (StoneCech X) := {y | f (c b, y) ≤ 1 / 3}
  have hCc : IsCompact C :=
    (isClosed_le (f.continuous.comp (Continuous.prodMk_right (c b))) continuous_const).isCompact
  have hCV : C ⊆ ⋃ i, V i := by
    intro y hy
    by_contra hyK
    have h1 : f (c b, y) = 1 := hf1 (show (c b, y).2 ∈ K from hyK)
    have : f (c b, y) ≤ 1 / 3 := hy
    linarith
  obtain ⟨F, hF⟩ := hCc.elim_finite_subcover V hV hCV
  refine ⟨F, fun x hx => ?_⟩
  have h' := hc b hx
  have hdist : dist (φ x) (φ (c b)) < 1 / 3 := by exact h'
  have hle : dist (f (x, e x)) (f (c b, e x)) < 1 / 3 :=
    lt_of_le_of_lt (ContinuousMap.dist_apply_le_dist (f := φ x) (g := φ (c b)) (e x)) hdist
  have h0 : f (x, e x) = 0 := hf0 (show e (x, e x).1 = (x, e x).2 from rfl)
  rw [h0, Real.dist_eq, zero_sub, abs_neg] at hle
  have hxC : e x ∈ C := (le_abs_self _).trans hle.le
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (hF hxC)
  exact mem_iUnion₂.2 ⟨i, hi, by rw [← hVU i]; exact hxi⟩

/-- The product of a compact Hausdorff space with a metrizable space is normal. -/
theorem normalSpace_prod_of_metrizable (K M : Type*) [TopologicalSpace K] [CompactSpace K]
    [T2Space K] [TopologicalSpace M] [TopologicalSpace.MetrizableSpace M] :
    NormalSpace (K × M) := by
  let := TopologicalSpace.metrizableSpaceMetric M
  infer_instance

/-- The hypothesis of Morita's conjecture M(b) implies paracompactness: if `X` is a normal `T₁`
space whose product with every normal `T₁` space `Y` is normal, as long as `Y × M` is normal for
every metrizable `M`, then `X` is paracompact. -/
theorem paracompactSpace_of_moritaB_hyp {X : Type} [TopologicalSpace X] [NormalSpace X]
    [T1Space X]
    (hX : ∀ (Y : Type) [TopologicalSpace Y], NormalSpace Y → T1Space Y →
      (∀ (M : Type) [TopologicalSpace M], TopologicalSpace.MetrizableSpace M →
        NormalSpace (Y × M)) →
      NormalSpace (X × Y)) : ParacompactSpace X :=
  paracompactSpace_of_normalSpace_prod_stoneCech
    (hX (StoneCech X) inferInstance inferInstance fun M _ _ =>
      normalSpace_prod_of_metrizable (StoneCech X) M)

end TopologyByExample.Morita

end
end _Consolidated_004

-- Source: TopologyByExample.Theorems.PowerWeight
section _Consolidated_005

/-!
# Weight of powers

A power of a Hausdorff space with two points has weight at least the size of the index set: with
`b`, `a` separated by disjoint open sets `U ∋ a`, and `xⁱ` the point equal to `b` except for `a` at
coordinate `i`, a basic set containing `xⁱ` inside `{z | zᵢ ∈ U}` determines `i`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology Function TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.PowerWeight

universe u

variable {I Y : Type u} [TopologicalSpace Y]

/-- A power of a Hausdorff space with two points has weight at least the size of the index. -/
theorem mk_le_of_isTopologicalBasis [T2Space Y] {a b : Y} (hab : a ≠ b)
    {B : Set (Set (I → Y))} (hB : IsTopologicalBasis B) : #I ≤ #B := by
  classical
  obtain ⟨U, V, hU, hV, haU, hbV, hUV⟩ := t2_separation hab
  have hx : ∀ i, ∃ s ∈ B, update (fun _ => b) i a ∈ s ∧ s ⊆ (fun z : I → Y => z i) ⁻¹' U :=
    fun i => hB.exists_subset_of_mem_open (by simpa using haU)
      (hU.preimage (continuous_apply i))
  choose s hsB hxs hsU using hx
  refine Cardinal.mk_le_of_injective (f := fun i => (⟨s i, hsB i⟩ : B)) fun i j hij => ?_
  by_contra hne
  have hs : s i = s j := congrArg Subtype.val hij
  have h := hsU i (hs ▸ hxs j)
  simp only [mem_preimage, update_of_ne hne] at h
  exact hUV.le_bot ⟨h, hbV⟩

end TopologyByExample.PowerWeight

end
end _Consolidated_005

-- Source: TopologyByExample.Theorems.RearrangementNumber.Relations
section _Consolidated_006

/-!
# Relation norms and Galois–Tukey morphisms

The definitions and inequalities in the preliminary section of the manuscript.
The direction of a morphism agrees with that section: a morphism from `A` to `B`
gives `B.norm ≤ A.norm`.

## Provenance

Adapted from the Lean 4 companion of V. de O. Rodrigues, *Determining the Rearrangement Number*
(arXiv:2607.18726, preprint), repository
https://github.com/vo-rodrigues/rr-equals-nonmeager-paper,
commit `a8e74a91fe0b9f3534194910172349c9926e3b3b`,
file `lean/NonMRR/Relations.lean`, released under the
Apache License 2.0. Changes: ported from Lean 4.30 to this repository's pinned Lean and Mathlib
and to the module system; namespace `NonMRR` moved to
`TopologyByExample.RearrangementNumber`.

Ported by Gemini (Google's AI model) working under the direction of David R. MacIver, who reviews
it and is responsible for it.
-/

@[expose] public section

open Cardinal Set

universe u

namespace TopologyByExample.RearrangementNumber

/-- A relation whose every challenge has a response. -/
structure Relation where
  /-- The type of challenges. -/
  Challenge : Type u
  /-- The type of responses. -/
  Response : Type u
  /-- The relation specifying when a response solves a challenge. -/
  relates : Challenge → Response → Prop
  total : ∀ x, ∃ y, relates x y

namespace Relation

/-- A family of responses solving every challenge. -/
def Dominating (A : Relation.{u}) (s : Set A.Response) : Prop :=
  ∀ x, ∃ y ∈ s, A.relates x y

/-- The least cardinality of a dominating family. -/
noncomputable def norm (A : Relation.{u}) : Cardinal.{u} :=
  sInf {κ | ∃ s : Set A.Response, A.Dominating s ∧ #s = κ}

theorem dominating_univ (A : Relation.{u}) : A.Dominating univ := by
  intro x
  obtain ⟨y, hy⟩ := A.total x
  exact ⟨y, mem_univ _, hy⟩

theorem norm_le (A : Relation.{u}) {s : Set A.Response} (hs : A.Dominating s) :
    A.norm ≤ #s :=
  csInf_le' ⟨s, hs, rfl⟩

theorem exists_dominating_of_norm (A : Relation.{u}) :
    ∃ s : Set A.Response, A.Dominating s ∧ #s = A.norm := by
  change sInf {κ | ∃ s : Set A.Response, A.Dominating s ∧ #s = κ} ∈
    {κ | ∃ s : Set A.Response, A.Dominating s ∧ #s = κ}
  apply csInf_mem
  exact ⟨#(univ : Set A.Response), univ, A.dominating_univ, rfl⟩

/-- The contravariant challenge map and covariant response map of a morphism. -/
structure Morphism (A B : Relation.{u}) where
  /-- Contravariant map on challenges. -/
  challenge : B.Challenge → A.Challenge
  /-- Covariant map on responses. -/
  response : A.Response → B.Response
  map_rel : ∀ x y, A.relates (challenge x) y → B.relates x (response y)

theorem Morphism.dominating_image {A B : Relation.{u}} (f : Morphism A B)
    {s : Set A.Response} (hs : A.Dominating s) : B.Dominating (f.response '' s) := by
  intro x
  obtain ⟨y, hys, hy⟩ := hs (f.challenge x)
  exact ⟨f.response y, mem_image_of_mem _ hys, f.map_rel x y hy⟩

/-- Morphisms reverse the ordering of norms. -/
theorem Morphism.norm_le {A B : Relation.{u}} (f : Morphism A B) : B.norm ≤ A.norm := by
  obtain ⟨s, hs, hcard⟩ := A.exists_dominating_of_norm
  calc
    B.norm ≤ #(f.response '' s) := B.norm_le (f.dominating_image hs)
    _ ≤ #s := Cardinal.mk_image_le
    _ = A.norm := hcard

/-- The second challenge in a sequential composition depends on the first response. -/
def sequential (A B : Relation.{u}) : Relation.{u} where
  Challenge := A.Challenge × (A.Response → B.Challenge)
  Response := A.Response × B.Response
  relates x y := A.relates x.1 y.1 ∧ B.relates (x.2 y.1) y.2
  total x := by
    obtain ⟨a, ha⟩ := A.total x.1
    obtain ⟨b, hb⟩ := B.total (x.2 a)
    exact ⟨(a, b), ha, hb⟩

theorem dominating_product {A B : Relation.{u}} {s : Set A.Response}
    {t : Set B.Response} (hs : A.Dominating s) (ht : B.Dominating t) :
    (A.sequential B).Dominating (s ×ˢ t) := by
  intro x
  obtain ⟨a, has, ha⟩ := hs x.1
  obtain ⟨b, hbt, hb⟩ := ht (x.2 a)
  exact ⟨(a, b), ⟨has, hbt⟩, ha, hb⟩

/-- The upper bound for sequential composition used in the manuscript. -/
theorem sequential_norm_le (A B : Relation.{u}) :
    (A.sequential B).norm ≤ A.norm * B.norm := by
  obtain ⟨s, hs, hsc⟩ := A.exists_dominating_of_norm
  obtain ⟨t, ht, htc⟩ := B.exists_dominating_of_norm
  calc
    (A.sequential B).norm ≤ #(s ×ˢ t) :=
      (A.sequential B).norm_le (dominating_product hs ht)
    _ = #s * #t := by
      simpa only [Cardinal.mk_prod, Cardinal.lift_id] using
        Cardinal.mk_congr (Equiv.Set.prod s t)
    _ = A.norm * B.norm := by rw [hsc, htc]

/-- The purely cardinal final step of the argument. -/
theorem norm_le_of_sequential_morphism {A B C : Relation.{u}}
    (f : Morphism (A.sequential B) C) (hB : ℵ₀ ≤ B.norm) (hAB : A.norm ≤ B.norm) :
    C.norm ≤ B.norm := by
  calc
    C.norm ≤ (A.sequential B).norm := f.norm_le
    _ ≤ A.norm * B.norm := sequential_norm_le A B
    _ ≤ B.norm * B.norm := mul_le_mul_left hAB _
    _ = B.norm := Cardinal.mul_eq_self hB

end Relation

end TopologyByExample.RearrangementNumber

end
end _Consolidated_006

-- Source: TopologyByExample.Theorems.RearrangementNumber.Series
section _Consolidated_007

/-!
# The rearrangement number

Convergence is taken along the natural partial sums. In particular, ordinary
`Summable a` would be the wrong definition of conditional convergence over `ℝ`.
We use mathlib's `SummationFilter.conditional ℕ` explicitly.

## Provenance

Adapted from the Lean 4 companion of V. de O. Rodrigues, *Determining the Rearrangement Number*
(arXiv:2607.18726, preprint), repository
https://github.com/vo-rodrigues/rr-equals-nonmeager-paper,
commit `a8e74a91fe0b9f3534194910172349c9926e3b3b`,
file `lean/NonMRR/Series.lean`, released under the
Apache License 2.0. Changes: ported from Lean 4.30 to this repository's pinned Lean and Mathlib
and to the module system; namespace `NonMRR` moved to
`TopologyByExample.RearrangementNumber`.

Ported by Gemini (Google's AI model) working under the direction of David R. MacIver, who reviews
it and is responsible for it.
-/

@[expose] public section

open Filter Finset Cardinal
open scoped Topology

namespace TopologyByExample.RearrangementNumber

/-- The sum of the first `n` terms. -/
def partialSum (a : ℕ → ℝ) (n : ℕ) : ℝ := ∑ i ∈ range n, a i

theorem hasSum_conditional_iff {a : ℕ → ℝ} {s : ℝ} :
    HasSum a s (SummationFilter.conditional ℕ) ↔
      Tendsto (partialSum a) atTop (𝓝 s) := by
  simp only [HasSum, SummationFilter.conditional_filter_eq_map_range, tendsto_map'_iff]
  rfl

/-- A real series together with its unique natural sum and conditional convergence proofs. -/
structure ConditionalSeries where
  /-- The sequence of real terms of the series. -/
  term : ℕ → ℝ
  /-- The conditional sum of the series. -/
  sum : ℝ
  converges : HasSum term sum (SummationFilter.conditional ℕ)
  not_absolute : ¬ Summable (fun n ↦ |term n|)

/-- A permutation rearranges a series when it fails to preserve its natural sum. -/
def Rearranges (a : ConditionalSeries) (π : Equiv.Perm ℕ) : Prop :=
  ¬ HasSum (a.term ∘ π) a.sum (SummationFilter.conditional ℕ)

/-- A family which rearranges every conditionally convergent real series. -/
def IsRearranging (s : Set (Equiv.Perm ℕ)) : Prop :=
  ∀ a : ConditionalSeries, ∃ π ∈ s, Rearranges a π

/-- The rearrangement number, with the cardinal-minimum definition in the manuscript. -/
noncomputable def rr : Cardinal :=
  sInf {κ | ∃ s : Set (Equiv.Perm ℕ), IsRearranging s ∧ #s = κ}

theorem rr_le_cardinal {s : Set (Equiv.Perm ℕ)} (hs : IsRearranging s) : rr ≤ #s :=
  csInf_le' ⟨s, hs, rfl⟩

/-- A common preserved series witnesses that a family is not rearranging. -/
theorem not_isRearranging_of_preserves {s : Set (Equiv.Perm ℕ)} (a : ConditionalSeries)
    (h : ∀ π ∈ s, HasSum (a.term ∘ π) a.sum (SummationFilter.conditional ℕ)) :
    ¬ IsRearranging s := by
  intro hs
  obtain ⟨π, hπ, hbad⟩ := hs a
  exact hbad (h π hπ)

/-- A witness whose natural and rearranged sums are zero has the required semantics. -/
theorem not_isRearranging_of_zero_witness {s : Set (Equiv.Perm ℕ)} {a : ℕ → ℝ}
    (ha : Tendsto (partialSum a) atTop (𝓝 0))
    (hab : ¬ Summable (fun n ↦ |a n|))
    (hπ : ∀ π ∈ s, Tendsto (partialSum (a ∘ π)) atTop (𝓝 0)) :
    ¬ IsRearranging s := by
  let series : ConditionalSeries := ⟨a, 0, hasSum_conditional_iff.mpr ha, hab⟩
  apply not_isRearranging_of_preserves series
  intro π hmem
  exact hasSum_conditional_iff.mpr (hπ π hmem)

/-- The alternating harmonic series supplies an actual challenge. -/
theorem conditionalSeries_nonempty : Nonempty ConditionalSeries := by
  have hanti : Antitone (fun n : ℕ ↦ 1 / ((n : ℝ) + 1)) := by
    intro m n hmn
    apply one_div_le_one_div_of_le
    · positivity
    · exact_mod_cast Nat.add_le_add_right hmn 1
  obtain ⟨s, hs⟩ := hanti.tendsto_alternating_series_of_tendsto_zero
    tendsto_one_div_add_atTop_nhds_zero_nat
  refine ⟨⟨(fun n ↦ (-1 : ℝ) ^ n * (1 / ((n : ℝ) + 1))), s,
    hasSum_conditional_iff.mpr hs, ?_⟩⟩
  have heq (n : ℕ) : |(-1 : ℝ) ^ n * (1 / ((n : ℝ) + 1))| =
      1 / ((n : ℝ) + 1) := by
    rw [abs_mul, abs_pow, abs_neg, abs_one, one_pow, one_mul]
    exact abs_of_nonneg (by positivity)
  simp only [heq]
  intro hab
  apply Real.not_summable_one_div_natCast
  apply (summable_nat_add_iff 1).mp
  simpa only [Nat.cast_add, Nat.cast_one] using hab

end TopologyByExample.RearrangementNumber

end
end _Consolidated_007

-- Source: TopologyByExample.Theorems.RegularOpenAlgebra
section _Consolidated_008

/-!
# The complete Boolean algebra of regular open sets

For a topological space `X`, `RegOpen X` is the type of regular open subsets of `X`, the sets `U`
with `interior (closure U) = U`, ordered by inclusion. This file makes it a complete Boolean
algebra. Joins are regularized unions, `⨆ S = int (cl (⋃ S))`; meets are interiors of
intersections (binary meets are intersections); the complement of `U` is the interior of its
set-theoretic complement.

The order of `RegOpen X` is the order of the subtype `{U : Set X // interior (closure U) = U}`
(`RegOpen.subtypeOrderIso` is the identity), so the algebra may equally be presented as that
subtype of sets.

This is a standard fact, recalled in Xi–Shen–Zhao (arXiv:2608.00408, preprint, §2.3). Mathlib
provides a `BooleanAlgebra` instance on Heyting-regular elements of a Heyting
algebra, but not this complete Boolean algebra on the subtype of sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set

namespace TopologyByExample

variable (X : Type*) [TopologicalSpace X]

/-- The regular open subsets of `X`: the sets equal to the interior of their closure. -/
def RegOpen : Type _ := {U : Set X // interior (closure U) = U}

variable {X}

namespace RegOpen

instance : PartialOrder (RegOpen X) := Subtype.partialOrder _

@[ext]
theorem ext {U V : RegOpen X} (h : U.val = V.val) : U = V := Subtype.ext h

theorem le_def {U V : RegOpen X} : U ≤ V ↔ U.val ⊆ V.val := Iff.rfl

theorem isOpen (U : RegOpen X) : IsOpen U.val := by
  rw [← U.property]; exact isOpen_interior

/-- The interior of the closure of a set is regular open. -/
theorem interior_closure_interior_closure (A : Set X) :
    interior (closure (interior (closure A))) = interior (closure A) := by
  refine subset_antisymm (interior_mono ?_) ?_
  · exact closure_minimal interior_subset isClosed_closure
  · exact isOpen_interior.subset_interior_iff.2 (subset_closure)

/-- The interior of a closed set is regular open. -/
theorem interior_closure_interior_of_isClosed {F : Set X} (hF : IsClosed F) :
    interior (closure (interior F)) = interior F := by
  refine subset_antisymm (interior_mono ?_) ?_
  · exact closure_minimal interior_subset hF
  · exact isOpen_interior.subset_interior_iff.2 subset_closure

/-- The regularization `int (cl A)` of a set `A`. -/
def reg (A : Set X) : RegOpen X := ⟨interior (closure A), interior_closure_interior_closure A⟩

@[simp] theorem reg_val (A : Set X) : (reg A).val = interior (closure A) := rfl

theorem subset_reg {A : Set X} (hA : IsOpen A) : A ⊆ (reg A).val :=
  hA.subset_interior_iff.2 subset_closure

theorem reg_le {A : Set X} {V : RegOpen X} (h : A ⊆ V.val) : reg A ≤ V := by
  change interior (closure A) ⊆ V.val
  rw [← V.property]; exact interior_mono (closure_mono h)

/-- For open `U`, `U ∩ int (cl A) ⊆ int (cl (U ∩ A))`. -/
theorem inter_interior_closure_subset {U : Set X} (hU : IsOpen U) (A : Set X) :
    U ∩ interior (closure A) ⊆ interior (closure (U ∩ A)) := by
  have h : U ∩ interior (closure A) ⊆ closure (U ∩ A) := fun x hx ↦
    IsOpen.inter_closure hU ⟨hx.1, interior_subset hx.2⟩
  exact (hU.inter isOpen_interior).subset_interior_iff.2 h

/-- The intersection of two regular open sets is regular open. -/
theorem inter_regular (U V : RegOpen X) :
    interior (closure (U.val ∩ V.val)) = U.val ∩ V.val := by
  refine subset_antisymm (subset_inter ?_ ?_) ((U.isOpen.inter V.isOpen).subset_interior_iff.2
    subset_closure)
  · conv_rhs => rw [← U.property]
    exact interior_mono (closure_mono inter_subset_left)
  · conv_rhs => rw [← V.property]
    exact interior_mono (closure_mono inter_subset_right)

/-- The interior of an intersection of regular open sets is regular open. -/
theorem interior_sInter_regular (S : Set (RegOpen X)) :
    interior (closure (interior (⋂ U ∈ S, U.val))) = interior (⋂ U ∈ S, U.val) := by
  refine subset_antisymm ?_ (isOpen_interior.subset_interior_iff.2 subset_closure)
  refine isOpen_interior.subset_interior_iff.2 (subset_iInter₂ fun U hU ↦ ?_)
  rw [← U.property]
  exact interior_mono (closure_mono (interior_subset.trans (biInter_subset_of_mem hU)))

/-- The complement of a regular open set `U`: the interior of `Uᶜ`. -/
def compl' (U : RegOpen X) : RegOpen X :=
  ⟨interior U.valᶜ, interior_closure_interior_of_isClosed U.isOpen.isClosed_compl⟩

instance : CompleteBooleanAlgebra (RegOpen X) where
  sup U V := reg (U.val ∪ V.val)
  le_sup_left U V := subset_union_left.trans (subset_reg (U.isOpen.union V.isOpen))
  le_sup_right U V := subset_union_right.trans (subset_reg (U.isOpen.union V.isOpen))
  sup_le U V W hU hV := reg_le (union_subset hU hV)
  inf U V := ⟨U.val ∩ V.val, inter_regular U V⟩
  inf_le_left U V := inter_subset_left
  inf_le_right U V := inter_subset_right
  le_inf U V W hV hW := subset_inter hV hW
  le_sup_inf U V W := by
    -- distributivity: `(U ⊔ V) ⊓ (U ⊔ W) ≤ U ⊔ (V ⊓ W)`
    change interior (closure (U.val ∪ V.val)) ∩ interior (closure (U.val ∪ W.val)) ⊆
      interior (closure (U.val ∪ V.val ∩ W.val))
    have h1 := inter_interior_closure_subset (isOpen_interior (s := closure (U.val ∪ V.val)))
      (U.val ∪ W.val)
    refine h1.trans (interior_mono ?_)
    refine closure_minimal ?_ isClosed_closure
    rintro x ⟨hx1, hx2 | hx2⟩
    · exact subset_closure (Or.inl hx2)
    · -- `x ∈ int (cl (U ∪ V)) ∩ W`
      have hW : IsOpen W.val := W.isOpen
      have h2 : W.val ∩ closure (U.val ∪ V.val) ⊆ closure (W.val ∩ (U.val ∪ V.val)) :=
        IsOpen.inter_closure hW
      have h3 : closure (W.val ∩ (U.val ∪ V.val)) ⊆ closure (U.val ∪ V.val ∩ W.val) :=
        closure_mono (by
          rintro y ⟨hyW, hyU | hyV⟩
          · exact Or.inl hyU
          · exact Or.inr ⟨hyV, hyW⟩)
      exact h3 (h2 ⟨hx2, interior_subset hx1⟩)
  sSup S := reg (⋃ U ∈ S, U.val)
  isLUB_sSup S := ⟨fun U hU ↦ (subset_biUnion_of_mem (u := fun V : RegOpen X ↦ V.val) hU).trans
      (subset_reg (isOpen_biUnion fun V _ ↦ V.isOpen)),
    fun W h ↦ reg_le (iUnion₂_subset h)⟩
  sInf S := ⟨interior (⋂ U ∈ S, U.val), interior_sInter_regular S⟩
  isGLB_sInf S := ⟨fun U hU ↦ interior_subset.trans (biInter_subset_of_mem hU),
    fun W h ↦ W.isOpen.subset_interior_iff.2 (subset_iInter₂ h)⟩
  top := ⟨univ, by simp⟩
  bot := ⟨∅, by simp⟩
  le_top U := subset_univ _
  bot_le U := empty_subset _
  compl := compl'
  inf_compl_le_bot U := by
    change U.val ∩ interior U.valᶜ ⊆ ∅
    rintro x ⟨hx, hx'⟩
    exact interior_subset hx' hx
  top_le_sup_compl U := by
    change univ ⊆ interior (closure (U.val ∪ interior U.valᶜ))
    have : closure (U.val ∪ interior U.valᶜ) = univ := by
      refine eq_univ_of_forall fun x ↦ ?_
      rw [closure_union]
      by_cases hx : x ∈ closure U.val
      · exact Or.inl hx
      · refine Or.inr (subset_closure ?_)
        rw [← compl_compl (interior U.valᶜ), ← closure_compl, compl_compl]
        exact hx
    rw [this, interior_univ]

@[simp] theorem val_inf (U V : RegOpen X) : (U ⊓ V).val = U.val ∩ V.val := rfl

@[simp] theorem val_sup (U V : RegOpen X) :
    (U ⊔ V).val = interior (closure (U.val ∪ V.val)) := rfl

@[simp] theorem val_compl (U : RegOpen X) : Uᶜ.val = interior U.valᶜ := rfl

@[simp] theorem val_bot : (⊥ : RegOpen X).val = ∅ := rfl

@[simp] theorem val_top : (⊤ : RegOpen X).val = univ := rfl

theorem val_sSup (S : Set (RegOpen X)) :
    (sSup S).val = interior (closure (⋃ U ∈ S, U.val)) := rfl

theorem val_sInf (S : Set (RegOpen X)) : (sInf S).val = interior (⋂ U ∈ S, U.val) := rfl

theorem eq_bot_iff' {U : RegOpen X} : U = ⊥ ↔ U.val = ∅ :=
  ⟨fun h ↦ h ▸ rfl, fun h ↦ ext h⟩

/-- The identity order isomorphism between the subtype of regular open sets (with its subtype
order) and `RegOpen X`. -/
def subtypeOrderIso : {U : Set X // interior (closure U) = U} ≃o RegOpen X where
  toEquiv := Equiv.refl _
  map_rel_iff' := Iff.rfl

end RegOpen

end TopologyByExample

end
end
end _Consolidated_008

-- Source: TopologyByExample.Theorems.SuccessorCardinalStages
section _Consolidated_009

/-!
# Small families of stages below a successor cardinal

The initial ordinal of kappa-plus has initial segments of size at most kappa.
The union of kappa many such segments still has size at most kappa, so every
kappa-sized family of stages has a strict upper bound. This is the precise
boundedness fact needed by the closing-off argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Cardinal Ordinal Order

namespace TopologyByExample.CardinalFunctions.SuccessorStages

universe u

/-- A small-universe representative of the initial ordinal of kappa-plus. -/
abbrev Stage (κ : Cardinal.{u}) := (succ κ).ord.ToType

/-- The stage type has exactly successor cardinality. -/
theorem cardinal_stage (κ : Cardinal.{u}) : #(Stage κ) = succ κ :=
  mk_ord_toType _

/-- The order on stages has the initial ordinal of its cardinality as order type. -/
theorem initial_order (κ : Cardinal.{u}) : (Cardinal.ord #(Stage κ)) = typeLT (Stage κ) := by
  rw [cardinal_stage, type_toType]

/-- Every proper initial segment has at most kappa elements. -/
theorem cardinal_Iio_le {κ : Cardinal.{u}} (a : Stage κ) : #(Iio a) ≤ κ := by
  have h := mk_Iio_lt a (initial_order κ)
  rw [cardinal_stage] at h
  exact le_of_lt_succ h

/-- For infinite kappa, a closed initial segment also has at most kappa elements. -/
theorem cardinal_Iic_le {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ) (a : Stage κ) :
    #(Iic a) ≤ κ := by
  have h := mk_Iic_lt a (initial_order κ)
    (by simpa only [cardinal_stage] using hκ.trans (le_succ κ))
  rw [cardinal_stage] at h
  exact le_of_lt_succ h

/-- A family of at most kappa stages has a strict upper bound below kappa-plus. -/
theorem exists_strict_upper_bound {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ)
    {ι : Type u} (hι : #ι ≤ κ) (f : ι → Stage κ) : ∃ a, ∀ i, f i < a := by
  classical
  let S : Set (Stage κ) := ⋃ i, Iic (f i)
  have hS : #S ≤ κ := by
    calc
      #S ≤ #ι * ⨆ i, #(Iic (f i)) := mk_iUnion_le _
      _ ≤ κ * κ := mul_le_mul' hι (ciSup_le' fun i => cardinal_Iic_le hκ (f i))
      _ = κ := mul_eq_self hκ
  have hne : S ≠ Set.univ := by
    intro he
    have hle : succ κ ≤ κ := by simpa only [he, mk_univ, cardinal_stage] using hS
    exact (lt_succ κ).not_ge hle
  obtain ⟨a, ha⟩ := not_forall.mp (fun hh => hne (eq_univ_of_forall hh))
  refine ⟨a, fun i => lt_of_not_ge ?_⟩
  intro hai
  exact ha (mem_iUnion.mpr ⟨i, hai⟩)

/-- There is at least one stage for every infinite cardinal. -/
theorem nonempty_stage {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ) : Nonempty (Stage κ) := by
  obtain ⟨a, _⟩ := exists_strict_upper_bound hκ
    (show #(PEmpty.{u + 1}) ≤ κ by simp) PEmpty.elim
  exact ⟨a⟩

/-- Every stage has a strictly later stage. -/
theorem exists_later {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ) (a : Stage κ) :
    ∃ b, a < b := by
  obtain ⟨b, hb⟩ := exists_strict_upper_bound hκ
    (show #(PUnit.{u + 1}) ≤ κ by simpa using one_le_aleph0.trans hκ) (fun _ => a)
  exact ⟨b, hb PUnit.unit⟩

end TopologyByExample.CardinalFunctions.SuccessorStages

end
end _Consolidated_009

-- Source: TopologyByExample.Theorems.TopologicalGroupDefinitions
section _Consolidated_010

/-!
# Completeness, minimality and factorisation predicates for topological groups

* `TopologyByExample.TotallyMinimalGroup`: every continuous surjective homomorphism onto a
  Hausdorff topological group is open;
* `TopologyByExample.RaikovCompleteGroup`: the group is closed in every Hausdorff topological
  group containing it as a topological subgroup;
* `TopologyByExample.RFactorizableGroup`: Tkachenko's `ℝ`-factorisable groups.

These definitions were written by Antigravity (Google's AI model) and factored out by
Claude (Anthropic's AI model) under the direction of David R. MacIver, who reviews this file
and is responsible for it.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample

universe u

/-- A topological group `G` is *`ℝ`-factorizable* (Tkachenko) if every continuous `f : G → ℝ`
factors as `g ∘ π` for a continuous homomorphism `π : G → H` onto a second-countable Hausdorff
topological group `H` and continuous `g : H → ℝ`. -/
def RFactorizableGroup (G : Type u) [Group G] [TopologicalSpace G] : Prop :=
  ∀ f : G → ℝ, Continuous f →
    ∃ (H : Type u) (_ : Group H) (_ : TopologicalSpace H) (π : G →* H) (g : H → ℝ),
      IsTopologicalGroup H ∧ T2Space H ∧ SecondCountableTopology H ∧
      Continuous π ∧ Surjective π ∧ Continuous g ∧ ∀ x : G, f x = g (π x)

/-- A Hausdorff topological group `G` is *totally minimal* if every continuous surjective
homomorphism `G → H` onto a Hausdorff topological group is an open map. -/
def TotallyMinimalGroup (G : Type u) [Group G] [TopologicalSpace G] : Prop :=
  IsTopologicalGroup G ∧ T2Space G ∧
    ∀ (H : Type u) [Group H] [TopologicalSpace H] (φ : G →* H),
      IsTopologicalGroup H → T2Space H → Continuous φ → Surjective φ → IsOpenMap φ

/-- A Hausdorff topological group `G` is *Raĭkov-complete* if it is closed in every Hausdorff
topological group containing it as a topological subgroup. -/
def RaikovCompleteGroup (G : Type u) [Group G] [TopologicalSpace G] : Prop :=
  IsTopologicalGroup G ∧ T2Space G ∧
    ∀ (H : Type u) [Group H] [TopologicalSpace H] (φ : G →* H),
      IsTopologicalGroup H → T2Space H → IsEmbedding (φ : G → H) → IsClosed (range φ)

end TopologyByExample

end
end _Consolidated_010

-- Source: TopologyByExample.Theorems.ZeroSets
section _Consolidated_011

/-!
# Zero-sets and maximal zero-set filters

Zero-sets form a bounded distributive lattice. Maximal proper filters on this
lattice are distinct from arbitrary traces of ordinary ultrafilters.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample.ZeroSets

variable {X : Type*} [TopologicalSpace X]

/-- A zero-set is the zero fibre of a continuous real-valued function. -/
def IsZeroSet (s : Set X) : Prop := ∃ f : X → ℝ, Continuous f ∧ f ⁻¹' {0} = s

/-- Zero-sets are closed. -/
theorem IsZeroSet.isClosed {s : Set X} (hs : IsZeroSet s) : IsClosed s := by
  obtain ⟨f, hf, rfl⟩ := hs
  exact isClosed_singleton.preimage hf

/-- The empty set is a zero-set. -/
theorem isZeroSet_empty : IsZeroSet (∅ : Set X) := by
  refine ⟨fun _ ↦ 1, continuous_const, ?_⟩
  ext x
  simp

/-- The whole space is a zero-set. -/
theorem isZeroSet_univ : IsZeroSet (univ : Set X) := by
  refine ⟨fun _ ↦ 0, continuous_const, ?_⟩
  ext x
  simp

/-- The union of two zero-sets is a zero-set. -/
theorem IsZeroSet.union {s t : Set X} (hs : IsZeroSet s) (ht : IsZeroSet t) :
    IsZeroSet (s ∪ t) := by
  obtain ⟨f, hf, rfl⟩ := hs
  obtain ⟨g, hg, rfl⟩ := ht
  refine ⟨fun x ↦ f x * g x, hf.mul hg, ?_⟩
  ext x
  simp [mul_eq_zero]

/-- The intersection of two zero-sets is a zero-set. -/
theorem IsZeroSet.inter {s t : Set X} (hs : IsZeroSet s) (ht : IsZeroSet t) :
    IsZeroSet (s ∩ t) := by
  obtain ⟨f, hf, rfl⟩ := hs
  obtain ⟨g, hg, rfl⟩ := ht
  refine ⟨fun x ↦ f x ^ 2 + g x ^ 2, (hf.pow 2).add (hg.pow 2), ?_⟩
  ext x
  simp only [mem_preimage, mem_singleton_iff, mem_inter_iff]
  rw [add_eq_zero_iff_of_nonneg (sq_nonneg _) (sq_nonneg _)]
  simp

/-- Zero-sets are preserved by continuous inverse images. -/
theorem IsZeroSet.preimage {Y : Type*} [TopologicalSpace Y] {f : X → Y}
    (hf : Continuous f) {s : Set Y} (hs : IsZeroSet s) : IsZeroSet (f ⁻¹' s) := by
  obtain ⟨g, hg, rfl⟩ := hs
  exact ⟨g ∘ f, hg.comp hf, rfl⟩

/-- The sublattice of zero-sets. -/
def zeroSetSublattice (X : Type*) [TopologicalSpace X] : Sublattice (Set X) where
  carrier := {s | IsZeroSet s}
  supClosed' := fun _ hs _ ht ↦ hs.union ht
  infClosed' := fun _ hs _ ht ↦ hs.inter ht

/-- Bundled zero-sets of a space. -/
abbrev ZeroSet (X : Type*) [TopologicalSpace X] := zeroSetSublattice X

namespace ZeroSet

/-- The zero-set represented by a bundled element. -/
theorem isZeroSet (s : ZeroSet X) : IsZeroSet (s : Set X) := s.property

/-- A bundled zero-set is closed. -/
theorem isClosed (s : ZeroSet X) : IsClosed (s : Set X) := (isZeroSet s).isClosed

instance : OrderBot (ZeroSet X) where
  bot := ⟨∅, isZeroSet_empty⟩
  bot_le _ := empty_subset _

instance : OrderTop (ZeroSet X) where
  top := ⟨univ, isZeroSet_univ⟩
  le_top _ := subset_univ _

/-- The underlying set of the bottom zero-set. -/
@[simp] theorem coe_bot : ((⊥ : ZeroSet X) : Set X) = ∅ := rfl

/-- The underlying set of the top zero-set. -/
@[simp] theorem coe_top : ((⊤ : ZeroSet X) : Set X) = univ := rfl

/-- Intersection is the meet of zero-sets. -/
@[simp] theorem coe_inf (s t : ZeroSet X) :
    ((s ⊓ t : ZeroSet X) : Set X) = (s : Set X) ∩ (t : Set X) := rfl

/-- Union is the join of zero-sets. -/
@[simp] theorem coe_sup (s t : ZeroSet X) :
    ((s ⊔ t : ZeroSet X) : Set X) = (s : Set X) ∪ (t : Set X) := rfl

end ZeroSet

/-- The trace of an ordinary filter on the lattice of zero-sets. -/
def trace (F : Filter X) : Order.PFilter (ZeroSet X) :=
  (Order.IsPFilter.of_def (F := {s : ZeroSet X | (s : Set X) ∈ F})
    ⟨⊤, univ_mem⟩
    (fun s hs t ht ↦ ⟨s ⊓ t, inter_mem hs ht, inf_le_left, inf_le_right⟩)
    (fun h hs ↦ mem_of_superset hs h)).toPFilter

/-- Membership in the trace is ordinary filter membership. -/
@[simp] theorem mem_trace (F : Filter X) (s : ZeroSet X) : s ∈ trace F ↔ (s : Set X) ∈ F := Iff.rfl

/-- A nontrivial ordinary filter has a proper zero-set trace. -/
theorem trace_proper (F : Filter X) [NeBot F] : (trace F).dual.IsProper :=
  Order.Ideal.isProper_of_notMem (p := OrderDual.toDual (⊥ : ZeroSet X))
    (by change (∅ : Set X) ∉ F; exact empty_notMem F)

/-- Every proper zero-set filter has a maximal proper extension. -/
theorem exists_maximal_extension (F : Order.PFilter (ZeroSet X)) (hF : F.dual.IsProper) :
    ∃ G : Order.PFilter (ZeroSet X), F ≤ G ∧ G.dual.IsMaximal := by
  obtain ⟨J, hJ, hm⟩ := hF.exists_le_maximal
  exact ⟨⟨J⟩, hJ, hm⟩

/-- A maximal proper filter of zero-sets. -/
abbrev ZUltrafilter (X : Type*) [TopologicalSpace X] :=
  {F : Order.PFilter (ZeroSet X) // F.dual.IsMaximal}

namespace ZUltrafilter

/-- Maximal zero-set filters contain the whole space. -/
theorem top_mem (F : ZUltrafilter X) : (⊤ : ZeroSet X) ∈ F.val := Order.PFilter.top_mem

/-- Maximal zero-set filters omit the empty set. -/
theorem bot_notMem (F : ZUltrafilter X) : (⊥ : ZeroSet X) ∉ F.val :=
  F.property.toIsProper.top_notMem

/-- Maximal zero-set filters are prime for finite unions. -/
theorem sup_mem_iff (F : ZUltrafilter X) (s t : ZeroSet X) :
    s ⊔ t ∈ F.val ↔ s ∈ F.val ∨ t ∈ F.val := by
  let := F.property
  constructor
  · exact Order.Ideal.IsPrime.mem_or_mem (Order.Ideal.IsMaximal.isPrime (I := F.val.dual))
  · rintro (hs | ht)
    · exact Order.PFilter.mem_of_le le_sup_left hs
    · exact Order.PFilter.mem_of_le le_sup_right ht

/-- A zero-set outside a maximal filter is disjoint from some member of that filter. -/
theorem exists_disjoint_of_notMem (F : ZUltrafilter X) {s : ZeroSet X} (hs : s ∉ F.val) :
    ∃ t ∈ F.val, Disjoint (s : Set X) (t : Set X) := by
  let I := F.val.dual
  have hlt : I < I ⊔ Order.Ideal.principal (OrderDual.toDual s) :=
    Order.Ideal.lt_sup_principal_of_notMem hs
  have he := F.property.maximal_proper hlt
  have hm : OrderDual.toDual (⊥ : ZeroSet X) ∈ I ⊔ Order.Ideal.principal (OrderDual.toDual s) := by
    rw [← SetLike.mem_coe, he]
    exact mem_univ _
  obtain ⟨t, ht, u, hu, htu⟩ := Order.Ideal.mem_sup.mp hm
  refine ⟨t, ht, disjoint_left.mpr ?_⟩
  intro x hx hxt
  exact htu ⟨hxt, hu hx⟩

/-- The ordinary filter generated by the zero-sets in a maximal zero-set filter. -/
def toFilter (F : ZUltrafilter X) : Filter X where
  sets := {s | ∃ Z ∈ F.val, (Z : Set X) ⊆ s}
  univ_sets := ⟨⊤, F.top_mem, subset_rfl⟩
  sets_of_superset := by
    rintro s t ⟨Z, hZ, hZs⟩ hst
    exact ⟨Z, hZ, hZs.trans hst⟩
  inter_sets := by
    rintro s t ⟨Z, hZ, hZs⟩ ⟨W, hW, hWt⟩
    exact ⟨Z ⊓ W, Order.PFilter.inf_mem hZ hW, inter_subset_inter hZs hWt⟩

/-- The ordinary generated filter is proper. -/
instance (F : ZUltrafilter X) : NeBot F.toFilter := by
  refine ⟨fun he ↦ ?_⟩
  have hm : (∅ : Set X) ∈ F.toFilter := empty_mem_iff_bot.mpr he
  obtain ⟨Z, hZ, hZe⟩ := hm
  have he : Z = ⊥ := Subtype.ext (hZe.antisymm (empty_subset _))
  exact F.bot_notMem (he ▸ hZ)

/-- Every maximal zero-set filter is exactly the zero-set trace of an ordinary ultrafilter. -/
theorem exists_ultrafilter_trace (F : ZUltrafilter X) :
    ∃ u : Ultrafilter X, ∀ Z : ZeroSet X, (Z : Set X) ∈ u ↔ Z ∈ F.val := by
  let u := Ultrafilter.of F.toFilter
  refine ⟨u, fun Z ↦ ⟨?_, ?_⟩⟩
  · intro hZ
    by_contra hn
    obtain ⟨W, hW, hd⟩ := F.exists_disjoint_of_notMem hn
    have hWu : (W : Set X) ∈ u := Ultrafilter.of_le _ ⟨W, hW, subset_rfl⟩
    exact u.empty_notMem ((disjoint_iff_inter_eq_empty.mp hd) ▸ (inter_mem hZ hWu))
  · intro hZ
    exact Ultrafilter.of_le _ ⟨Z, hZ, subset_rfl⟩

/-- The ordinary ultrafilter used to represent a maximal zero-set filter. -/
def representingUltrafilter (F : ZUltrafilter X) : Ultrafilter X :=
  F.exists_ultrafilter_trace.choose

/-- Representation preserves precisely the zero-set membership data. -/
@[simp] theorem mem_representingUltrafilter (F : ZUltrafilter X) (Z : ZeroSet X) :
    (Z : Set X) ∈ F.representingUltrafilter ↔ Z ∈ F.val :=
  F.exists_ultrafilter_trace.choose_spec Z

/-- The maximal zero-set filter containing all zero-sets through a point. -/
def pure (x : X) : ZUltrafilter X :=
  let h := exists_maximal_extension (trace ((Pure.pure x : Filter X))) (trace_proper _)
  ⟨h.choose, h.choose_spec.2⟩

/-- The zero-set filter of a point consists exactly of zero-sets containing it. -/
@[simp] theorem mem_pure (x : X) (Z : ZeroSet X) : Z ∈ (pure x).val ↔ x ∈ (Z : Set X) := by
  have hle : trace ((Pure.pure x : Filter X)) ≤ (pure x).val :=
    (exists_maximal_extension (trace ((Pure.pure x : Filter X))) (trace_proper _)).choose_spec.1
  constructor
  · intro hZ
    by_contra hx
    obtain ⟨f, hf, he⟩ := Z.property
    have hfx : f x ≠ 0 := by simpa only [← he, mem_preimage, mem_singleton_iff] using hx
    let W : ZeroSet X := ⟨{y | f y = f x}, ⟨fun y ↦ f y - f x,
      hf.sub continuous_const, by ext y; simp [sub_eq_zero]⟩⟩
    have hW : W ∈ (pure x).val := hle (by change f x = f x; rfl)
    have hbot : Z ⊓ W = ⊥ := by
      apply Subtype.ext
      ext y
      constructor
      · rintro ⟨hyZ, hyW⟩
        have hfy : f y = 0 := by simpa only [← he, mem_preimage, mem_singleton_iff] using hyZ
        exact hfx (hyW.symm.trans hfy)
      · exact False.elim
    exact (pure x).bot_notMem (hbot ▸ Order.PFilter.inf_mem hZ hW)
  · exact fun hx ↦ hle hx

end ZUltrafilter
end TopologyByExample.ZeroSets

end
end _Consolidated_011
