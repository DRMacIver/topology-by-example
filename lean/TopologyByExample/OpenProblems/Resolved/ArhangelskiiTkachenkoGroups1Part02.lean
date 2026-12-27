/-
Copyright (c) 2026 Lucas Wiman, David R. MacIver, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, David R. MacIver, Evgenii Pavlov
-/
module

public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.MinimalAxioms
public import Mathlib.Analysis.Normed.Lp.lpSpace
public import Mathlib.GroupTheory.FreeGroup.Basic
public import Mathlib.SetTheory.Cardinal.Arithmetic
import Mathlib.SetTheory.Cardinal.Subfield
public import Mathlib.Topology.Algebra.IsUniformGroup.Defs
public import Mathlib.Topology.Metrizable.Uniformity
public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.OpenProblems.Resolved.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer005
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer006
public import TopologyByExample.Theorems.Consolidated.GeneralLayer011
public import TopologyByExample.Theorems.Consolidated.GeneralLayer029
public import TopologyByExample.Theorems.Consolidated.GeneralLayer033
public import TopologyByExample.Theorems.Consolidated.GeneralLayer038

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.ArhangelskiiTkachenkoGroups1Part02`

Consolidated from 36 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp1915.lean
section _Consolidated_001

/-!
# TBE-OP-1915: an open homomorphism with metrizable kernel and range from a non-metrizable group

We disprove `ArhangelskiiTkachenkoGroups1.At338OpenHomParaMetrizableKernelAndRangeMetrizable`
(Arhangel'skii–Tkachenko, *Topological Groups and Related Structures*, Open Problem 3.3.8): a
Hausdorff paratopological group `G` admitting an open continuous homomorphism onto a metrizable
paratopological group with metrizable kernel need not be metrizable.

## The witness

Let `ℚₗ` be the rationals with the topology inherited from the Sorgenfrey line `ℝₗ`, let
`G = ℝₗ × ℚₗ`, and let `d : G → ℝ`, `d (x, q) = x - q`, where `ℝ` carries its usual topology.

* `d` is continuous, since the Sorgenfrey topology is finer than the usual one.
* `d` is open: if `[x, w) × ([q, w') ∩ ℚ)` lies in an open set `W`, then `d '' W` contains the
  interval `(x - q - (w' - q), x - q + (w - x))`. Values `z ≥ x - q` are reached with second
  coordinate `q`, values `z < x - q` with a rational second coordinate in
  `(x - z, min (w - z) w')`.
* The kernel `{(q, q) : q ∈ ℚ}` is countable, first countable and regular, hence second countable
  and metrizable. (It is homeomorphic to `ℚₗ`, a metrizable paratopological group that is not a
  topological group.)
* `G` is not metrizable, since it contains the copy `ℝₗ × {0}` of the Sorgenfrey line.

Here `G` is even regular and the range `ℝ` is a topological group. A short argument (not
formalized) shows why the kernel has to be a non-topological group: if the kernel and the range
of an open homomorphism are topological groups, then inversion in `G` is continuous, and a
Hausdorff topological group with first countable kernel and range is first countable, hence
metrizable.

## Sources

M. Tkachenko, *Report on solutions to open problems from the book "Topological groups and related
structures"*, Questions Answers Gen. Topology 37 (2019) 47–64, item 14 (and item 43 for the
variant with `G` regular and the range a metrizable topological group), records that the answer
is negative by Example 3.6 of P. Y. Li, L. Mou and S. Wang, *Notes on questions about spaces with
algebraic structures*, Topology Appl. 159 (2012) 3619–3623. Tkachenko's report was read; the
paper of Li, Mou and Wang was not obtained or read, so the witness and the argument here are the
agents' own and may differ from theirs. The result is not claimed as new, and this proof has not
been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped TopologyByExample.SorgenfreyLine

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1915

open ArhangelskiiTkachenkoGroups1 TopologyByExample.SorgenfreyLine

/-- The rationals as an additive subgroup of the Sorgenfrey line. -/
def ratSub : AddSubgroup ℝₗ := (Rat.castHom ℝₗ).toAddMonoidHom.range

/-- The rational points of the Sorgenfrey line, as an element of `ratSub`. -/
def ratPt (r : ℚ) : ratSub := ⟨(r : ℝₗ), r, rfl⟩

/-- Every element of `ratSub` is a rational point. -/
theorem surjective_ratPt : Function.Surjective ratPt := by
  rintro ⟨x, r, rfl⟩
  exact ⟨r, rfl⟩

instance : Countable ratSub := surjective_ratPt.countable

instance : FirstCountableTopology ratSub :=
  inferInstanceAs (FirstCountableTopology (ratSub : Set ℝₗ))

instance : ContinuousAdd ratSub :=
  ⟨((continuous_subtypeVal.comp continuous_fst).add
    (continuous_subtypeVal.comp continuous_snd)).subtype_mk _⟩

/-- The additive group `ℝₗ × ℚₗ`. -/
abbrev X : Type := ℝₗ × ratSub

/-- The group `ℝₗ × ℚₗ`, written multiplicatively. -/
abbrev G : Type := Multiplicative X

/-- The real line with its usual topology, written multiplicatively. -/
abbrev F : Type := Multiplicative ℝ

/-- The difference map `(x, q) ↦ x - q` from `ℝₗ × ℚₗ` to the real line. -/
def diffAdd : X →+ ℝ :=
  toReal.toAddMonoidHom.comp (AddMonoidHom.fst ℝₗ ratSub) -
    toReal.toAddMonoidHom.comp (ratSub.subtype.comp (AddMonoidHom.snd ℝₗ ratSub))

/-- `diffAdd (x, q) = x - q`, computed in `ℝ`. -/
theorem diffAdd_apply (p : X) : diffAdd p = toReal p.1 - toReal (p.2 : ℝₗ) := rfl

/-- The difference map, as a homomorphism of multiplicative groups. -/
def diff : G →* F := diffAdd.toMultiplicative

/-- The difference map `ℝₗ × ℚₗ → ℝ` is continuous. -/
theorem continuous_diffAdd : Continuous diffAdd :=
  (continuous_toReal.comp continuous_fst).sub
    (continuous_toReal.comp (continuous_subtypeVal.comp continuous_snd))

/-- The difference map `ℝₗ × ℚₗ → ℝ` is open. -/
theorem isOpenMap_diffAdd : IsOpenMap diffAdd := by
  intro W hW
  rw [isOpen_iff_mem_nhds]
  rintro _ ⟨⟨x, q⟩, hp, rfl⟩
  obtain ⟨u, v, hu, hv, hxu, hqv, huv⟩ := isOpen_prod_iff.1 hW x q hp
  obtain ⟨w, hxw, hw⟩ := SorgenfreyLine.isOpen_iff.1 hu x hxu
  obtain ⟨t, ht, rfl⟩ := isOpen_induced_iff.1 hv
  obtain ⟨w', hqw', hw'⟩ := SorgenfreyLine.isOpen_iff.1 ht q.val hqv
  set a := toReal x
  set b := toReal q.val
  have hxw : a < toReal w := toReal_lt_toReal.2 hxw
  have hqw' : b < toReal w' := toReal_lt_toReal.2 hqw'
  refine mem_of_superset (Ioo_mem_nhds (a := a - b - (toReal w' - b))
    (b := a - b + (toReal w - a)) (by rw [diffAdd_apply]; linarith)
    (by rw [diffAdd_apply]; linarith)) fun z hz => ?_
  rcases le_or_gt (a - b) z with hle | hlt
  · refine ⟨(toReal.symm (z + b), q), huv ⟨hw ⟨?_, ?_⟩, hqv⟩, ?_⟩
    · rw [← toReal_le_toReal, RingEquiv.apply_symm_apply]; linarith
    · rw [← toReal_lt_toReal, RingEquiv.apply_symm_apply]; linarith [hz.2]
    · rw [diffAdd_apply, RingEquiv.apply_symm_apply]; ring
  · obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn (lt_min (a := a - z) (b := toReal w - z)
      (c := toReal w') (by linarith) (by linarith [hz.1]))
    have hr3 := hr2.trans_le (min_le_left _ _)
    have hr4 := hr2.trans_le (min_le_right _ _)
    have hrr : toReal ((r : ℝₗ)) = (r : ℝ) := map_ratCast toReal r
    refine ⟨(toReal.symm (z + r), ratPt r), huv ⟨hw ⟨?_, ?_⟩, hw' ⟨?_, ?_⟩⟩, ?_⟩
    · rw [← toReal_le_toReal, RingEquiv.apply_symm_apply]; linarith
    · rw [← toReal_lt_toReal, RingEquiv.apply_symm_apply]; linarith
    · change q.val ≤ (r : ℝₗ)
      rw [← toReal_le_toReal, hrr]; linarith
    · change (r : ℝₗ) < w'
      rw [← toReal_lt_toReal, hrr]; linarith
    · change toReal (toReal.symm (z + r)) - toReal ((r : ℝₗ)) = z
      rw [RingEquiv.apply_symm_apply, hrr]; ring

instance : T2Space G := inferInstanceAs (T2Space X)

instance : T3Space G := inferInstanceAs (T3Space X)

instance : FirstCountableTopology G := inferInstanceAs (FirstCountableTopology X)

/-- `ℝₗ × ℚₗ` is a paratopological group. -/
theorem isParatopologicalGroup_G : IsParatopologicalGroup G := continuous_mul

/-- The real line is a paratopological group. -/
theorem isParatopologicalGroup_F : IsParatopologicalGroup F := continuous_mul

instance : MetrizableSpace F := inferInstanceAs (MetrizableSpace ℝ)

/-- `diff` is continuous. -/
theorem continuous_diff : Continuous (diff : G → F) := continuous_diffAdd

/-- `diff` is an open map. -/
theorem isOpenMap_diff : IsOpenMap (diff : G → F) := isOpenMap_diffAdd

/-- `diff` is surjective. -/
theorem surjective_diff : Function.Surjective (diff : G → F) := fun y =>
  ⟨Multiplicative.ofAdd (toReal.symm (Multiplicative.toAdd y), 0), by
    change Multiplicative.ofAdd (diffAdd _) = y
    rw [diffAdd_apply]
    simp⟩

/-- The kernel of `diff` is countable. -/
instance : Countable ((diff : G → F) ⁻¹' {1}) := by
  refine Function.Injective.countable
    (f := fun p : ((diff : G → F) ⁻¹' {1}) => (Multiplicative.toAdd p.val).2) ?_
  rintro ⟨⟨x, q⟩, hp⟩ ⟨⟨y, q'⟩, hp'⟩ h
  change q = q' at h
  subst h
  have hx : diffAdd (x, q) = 0 := congrArg Multiplicative.toAdd hp
  have hy : diffAdd (y, q) = 0 := congrArg Multiplicative.toAdd hp'
  rw [diffAdd_apply] at hx hy
  have : x = y := toReal.injective (by linarith)
  subst this
  rfl

/-- The kernel of `diff` is metrizable. -/
theorem metrizableSpace_kernel : MetrizableSpace ((diff : G → F) ⁻¹' {1}) := inferInstance

/-- `ℝₗ × ℚₗ` is not metrizable: it contains a copy of the Sorgenfrey line. -/
theorem not_metrizableSpace_G : ¬MetrizableSpace G := fun _ =>
  not_metrizableSpace ((isEmbedding_prodMkLeft (0 : ratSub)).metrizableSpace (Y := G))

/-- Open Problem 3.3.8 of Arhangel'skii–Tkachenko has a negative answer: the difference map
`ℝₗ × ℚₗ → ℝ` is an open continuous surjective homomorphism onto a metrizable group with
metrizable kernel, but `ℝₗ × ℚₗ` is not metrizable. -/
theorem disproved : ¬At338OpenHomParaMetrizableKernelAndRangeMetrizable := fun H =>
  not_metrizableSpace_G (H G F diff isParatopologicalGroup_G inferInstance
    isParatopologicalGroup_F inferInstance continuous_diff isOpenMap_diff surjective_diff
    metrizableSpace_kernel)

end TopologyByExample.OpenProblems.Solutions.TbeOp1915

end
end _Consolidated_001

-- Source: TbeOp1916.lean
section _Consolidated_002

/-!
# TBE-OP-1916: first-countable `ω`-narrow paratopological groups are separable

We prove `ArhangelskiiTkachenkoGroups1.At341FirstCountableOmegaNarrowHausdorffParaSeparable`
(Open Problem 3.4.1 of Arhangel'skii and Tkachenko, *Topological Groups and Related Structures*,
Hausdorff case): every first-countable `ω`-narrow Hausdorff paratopological group is separable.
The answer was known: M. Tkachenko, *Report on solutions to open problems from the book
"Topological groups and related structures"*, Questions Answers Gen. Topology 37 (2019), item 17,
records it as a consequence of A. Ravsky's inequality `d(G) ≤ In(G) · πχ(G)` for paratopological
groups (Mat. Stud. 17 (2002)), extended by P. Y. Li, L. Mou and S. Wang (Topology Appl. 159
(2012), Theorem 4.2) to semitopological groups; F. Lin and C. Liu, *On paratopological groups*
(arXiv:1302.4190), Theorem 3.5, quote the separability statement directly.

The hypothesis used is one-sided: every neighbourhood `U` of `1` satisfies `C U = G` for some
countable `C`. No separation axiom is needed (`separableSpace_of_isLeftOmegaNarrow`), so the same
lemma also gives the regular case `TbeOp1493` and, since separable spaces are ccc, Open Problem
3.4.2 (`TbeOp1917`).

## Proof

Let `(Bₙ)` be a countable neighbourhood base at `1` and `Cₙ` countable with `Cₙ Bₙ = G`. Then
`D = (⋃ₙ Cₙ)⁻¹` is dense: given `x` and a neighbourhood of `x`, it contains `Bₙ x` for some `n`,
because right translation by `x` is continuous; writing `x⁻¹ = c v` with `c ∈ Cₙ`, `v ∈ Bₙ` gives
`c⁻¹ = v x ∈ Bₙ x`. Inversion is not assumed continuous anywhere.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1916

open Set Filter Topology TopologicalSpace
open scoped Pointwise
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

/-- A first-countable left `ω`-narrow group with jointly continuous multiplication is separable:
the inverses of the countably many translating points are dense. -/
theorem separableSpace_of_isLeftOmegaNarrow (G : Type*) [Group G] [TopologicalSpace G]
    [FirstCountableTopology G] (hpara : IsParatopologicalGroup G) (hn : IsLeftOmegaNarrow G) :
    SeparableSpace G := by
  obtain ⟨B, hB⟩ := (𝓝 (1 : G)).exists_antitone_basis
  choose C hCc hCcov using fun n ↦
    hn (interior (B n)) isOpen_interior (mem_interior_iff_mem_nhds.2 (hB.mem n))
  refine ⟨⟨(⋃ n, C n)⁻¹, (countable_iUnion hCc).preimage inv_injective, ?_⟩⟩
  rw [dense_iff_inter_open]
  rintro U hU ⟨x, hx⟩
  have hcont : Continuous fun v : G ↦ v * x :=
    hpara.comp (continuous_id.prodMk continuous_const)
  have hW : {v : G | v * x ∈ U} ∈ 𝓝 (1 : G) :=
    (hU.preimage hcont).mem_nhds (by simpa only [mem_preimage, one_mul] using hx)
  obtain ⟨n, -, hn'⟩ := hB.toHasBasis.mem_iff.1 hW
  have hxi : x⁻¹ ∈ ⋃ g ∈ C n, (fun y ↦ g * y) '' interior (B n) := by
    rw [hCcov n]; trivial
  simp only [mem_iUnion, mem_image] at hxi
  obtain ⟨a, ha, v, hv, hav⟩ := hxi
  have ha' : a⁻¹ = v * x := by
    rw [← inv_inv x, ← hav]; group
  refine ⟨a⁻¹, ha' ▸ hn' (interior_subset hv), ?_⟩
  simp only [Set.mem_inv, inv_inv, mem_iUnion]
  exact ⟨n, ha⟩

/-- **TBE-OP-1916**: every first-countable `ω`-narrow Hausdorff paratopological group is
separable. -/
theorem proved : At341FirstCountableOmegaNarrowHausdorffParaSeparable :=
  fun G _ _ hp _ _ hn ↦ separableSpace_of_isLeftOmegaNarrow G hp hn

end TopologyByExample.OpenProblems.Solutions.TbeOp1916

end
end _Consolidated_002

-- Source: TbeOp1931.lean
section _Consolidated_003

/-!
# TBE-OP-1931: a `σ`-compact group of uncountable `δ`-tightness

We disprove `ArhangelskiiTkachenkoGroups1.At532SigmaCompactGroupDeltaTight` (Open Problem 5.3.2
of Arhangel'skii and Tkachenko, *Topological Groups and Related Structures*, `σ`-compact case):
a `σ`-compact Hausdorff topological group need not have countable `δ`-tightness. The same group is
a Lindelöf `Σ`-space, which disproves the Lindelöf `Σ` case as well (`TbeOp2350`).

The `δ`-tightness used is the book's (p. 48): `t_δ(X) ≤ ℵ₀` when every point in the closure of a
union of `G_δ`-sets lies in the closure of a countable subset of that union. The printed wording of
the problem and of this definition was checked against the book. For the question as printed the
answer is elementary.

## The example

Let `C2` be the two-element discrete group and `G` the subgroup of `C2 ^ ℝ` (product topology) of
the functions that are constant off a finite set (`G`).

* `G` is `σ`-compact: it is the union of the closed, hence compact, sets `K n` of functions taking
  one value off at most `n` coordinates.
* For `m : ℕ` let `D m` be the set of `x ∈ G` with `x k = gen` for every natural number `k ≥ m`;
  it is a `G_δ`-set. The identity lies in the closure of `⋃ D m`.
* An element of some `D m` differs from `gen` only on a finite set. So the coordinates where some
  element of a countable `M ⊆ ⋃ D m` differs from `gen` form a countable set, and for a real `j`
  outside it the neighbourhood `{x | x j = 1}` of the identity misses `M`.

The example and the argument were proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) and
checked by the agents and by Lean. No published source recording this answer was found; it is not
claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1931

open Set Topology TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

/-- The two-element group, with the discrete topology. -/
def C2 : Type := Multiplicative (ZMod 2)

instance : CommGroup C2 := inferInstanceAs (CommGroup (Multiplicative (ZMod 2)))

instance : DecidableEq C2 := inferInstanceAs (DecidableEq (Multiplicative (ZMod 2)))

instance : Finite C2 := inferInstanceAs (Finite (Multiplicative (ZMod 2)))

instance : TopologicalSpace C2 := ⊥

instance : DiscreteTopology C2 := ⟨rfl⟩

/-- The generator of `C2`. -/
def gen : C2 := Multiplicative.ofAdd (1 : ZMod 2)

theorem gen_ne_one : gen ≠ 1 := by decide

/-- The subgroup of `C2 ^ ℝ` of the functions that are constant off a finite set. -/
def G : Subgroup (ℝ → C2) where
  carrier := {x | ∃ c, {i | x i ≠ c}.Finite}
  mul_mem' := by
    rintro x y ⟨c, hc⟩ ⟨d, hd⟩
    refine ⟨c * d, (hc.union hd).subset fun i hi ↦ ?_⟩
    by_contra h
    simp only [mem_union, mem_ofPred_eq, not_or, not_not] at h
    exact hi (by simp only [Pi.mul_apply, h.1, h.2])
  one_mem' := ⟨1, by simp only [Pi.one_apply, ne_eq, not_true_eq_false, ofPred_false, finite_empty]⟩
  inv_mem' := by
    rintro x ⟨c, hc⟩
    exact ⟨c⁻¹, hc.subset fun i hi ↦ by simpa using hi⟩

/-- `K n`: the functions in `C2 ^ ℝ` that take a single value off at most `n` coordinates. -/
def K (n : ℕ) : Set (ℝ → C2) :=
  {x | ∃ c, ∀ s : Finset ℝ, s.card = n + 1 → ∃ i ∈ s, x i = c}

theorem isClosed_K (n : ℕ) : IsClosed (K n) := by
  have : K n = ⋃ c, ⋂ s : Finset ℝ, ⋂ (_ : s.card = n + 1), ⋃ i ∈ s, {x | x i = c} := by
    ext x
    simp only [K, mem_ofPred_eq, mem_iUnion, mem_iInter, exists_prop]
  rw [this]
  exact isClosed_iUnion_of_finite fun c ↦ isClosed_iInter fun s ↦ isClosed_iInter fun _ ↦
    isClosed_biUnion_finset fun i _ ↦ isClosed_eq (continuous_apply i) continuous_const

theorem K_subset (n : ℕ) : K n ⊆ G := by
  rintro x ⟨c, hx⟩
  refine ⟨c, ?_⟩
  by_contra hinf
  obtain ⟨s, hs, hcard⟩ := Set.Infinite.exists_subset_card_eq hinf (n + 1)
  obtain ⟨i, hi, hxi⟩ := hx s hcard
  exact hs hi hxi

theorem exists_mem_K {x : ℝ → C2} (hx : x ∈ G) : ∃ n, x ∈ K n := by
  obtain ⟨c, hc⟩ := hx
  refine ⟨hc.toFinset.card, c, fun s hs ↦ ?_⟩
  by_contra! h
  have hsub : s ⊆ hc.toFinset := fun i hi ↦ by simpa using h i hi
  have := Finset.card_le_card hsub
  omega

instance : SigmaCompactSpace G := by
  refine SigmaCompactSpace.of_countable (range fun n ↦ ((↑) : G → ℝ → C2) ⁻¹' K n)
    (countable_range _) ?_ ?_
  · rintro _ ⟨n, rfl⟩
    change IsCompact (((↑) : G → ℝ → C2) ⁻¹' K n)
    rw [Subtype.isCompact_iff,
      image_preimage_eq_of_subset fun x hx ↦ ⟨⟨x, K_subset n hx⟩, rfl⟩]
    exact (isClosed_K n).isCompact
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨n, h⟩ := exists_mem_K x.property
    exact mem_sUnion.2 ⟨_, ⟨n, rfl⟩, h⟩

/-- `G` is a Lindelöf `Σ`-space: the continuous image of the closed subset
`{(x, n) | x ∈ K n}` of the compact space `C2 ^ ℝ` times `ℕ`. -/
theorem isLindelofSigmaSpace_G : IsLindelofSigmaSpace G := by
  have hF : IsClosed {p : (ℝ → C2) × ℕ | p.1 ∈ K p.2} := by
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro p hp
    refine ⟨(K p.2)ᶜ ×ˢ {p.2}, ?_, (isClosed_K _).isOpen_compl.prod (isOpen_discrete _), hp, rfl⟩
    rintro q ⟨hq1, hq2⟩
    rw [mem_singleton_iff] at hq2
    change q.1 ∉ K q.2
    rw [hq2]
    exact hq1
  refine ⟨inferInstance, ℝ → C2, ℕ, inferInstance, inferInstance, _,
    fun p ↦ ⟨p.val.1, K_subset _ p.property⟩, inferInstance, inferInstance, inferInstance,
    inferInstance, hF, (continuous_fst.comp continuous_subtypeVal).subtype_mk _, fun x ↦ ?_⟩
  obtain ⟨n, h⟩ := exists_mem_K x.property
  exact ⟨⟨(x.val, n), h⟩, rfl⟩

/-- `D m`: the elements of `G` equal to `gen` at every natural number `k ≥ m`. -/
def D (m : ℕ) : Set G := ⋂ k : ℕ, {x | x.val ((m + k : ℕ) : ℝ) = gen}

theorem isGδ_D (m : ℕ) : IsGδ (D m) :=
  IsGδ.iInter_of_isOpen fun k ↦
    show IsOpen ((fun x : G ↦ x.val ((m + k : ℕ) : ℝ)) ⁻¹' {gen}) from
      (isOpen_discrete {gen}).preimage ((continuous_apply _).comp continuous_subtypeVal)

theorem one_mem_closure : (1 : G) ∈ closure (⋃₀ range D) := by
  rw [mem_closure_iff]
  intro U hU h1
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hU
  obtain ⟨s, u, hu, hsub⟩ := isOpen_pi_iff.1 hV _ h1
  obtain ⟨m, hm⟩ : ∃ m : ℕ, ∀ k : ℕ, m ≤ k → (k : ℝ) ∉ s := by
    obtain ⟨B, hB⟩ := (Set.Finite.preimage Nat.cast_injective.injOn s.finite_toSet).bddAbove
    exact ⟨B + 1, fun k hk hks ↦ by have := hB hks; omega⟩
  let y : ℝ → C2 := fun i ↦ if i ∈ s then 1 else gen
  have hyG : y ∈ G := ⟨gen, s.finite_toSet.subset fun i hi ↦ by
    by_contra h
    have h' : i ∉ s := h
    exact hi (by simp only [y, h', ↓reduceIte])⟩
  refine ⟨⟨y, hyG⟩, hsub fun i hi ↦ ?_, mem_sUnion.2 ⟨D m, mem_range_self m, ?_⟩⟩
  · change y i ∈ u i
    have hi' : i ∈ s := hi
    simp only [y, hi', ↓reduceIte]
    exact (hu i hi).2
  · refine mem_iInter.2 fun k ↦ ?_
    have hk := hm _ (Nat.le_add_right m k)
    change y ((m + k : ℕ) : ℝ) = gen
    simp only [y, hk, ↓reduceIte]

/-- `G` does not have countable `δ`-tightness. -/
theorem not_isDeltaTight : ¬ IsDeltaTight G := by
  intro h
  obtain ⟨M, hMsub, hMc, hM1⟩ :=
    h (range D) 1 (by rintro _ ⟨m, rfl⟩; exact isGδ_D m) one_mem_closure
  have hfin : ∀ x ∈ M, {i | x.val i ≠ gen}.Finite := by
    intro x hx
    obtain ⟨_, ⟨m, rfl⟩, hxm⟩ := mem_sUnion.1 (hMsub hx)
    obtain ⟨c, hc⟩ := x.property
    have hcg : c = gen := by
      by_contra hne
      refine (infinite_of_injective_forall_mem (f := fun k : ℕ ↦ ((m + k : ℕ) : ℝ)) ?_ ?_) hc
      · intro a b hab
        simpa only [Nat.cast_add, add_right_inj, Nat.cast_inj] using hab
      · intro k
        change x.val _ ≠ c
        rw [mem_iInter.1 hxm k]
        exact Ne.symm hne
    rwa [← hcg]
  have hS : (⋃ x ∈ M, {i | x.val i ≠ gen}).Countable :=
    hMc.biUnion fun x hx ↦ (hfin x hx).countable
  obtain ⟨j, hj⟩ : ∃ j, j ∉ ⋃ x ∈ M, {i | x.val i ≠ gen} := by
    by_contra! hall
    exact Cardinal.not_countable_real (hS.mono fun j _ ↦ hall j)
  obtain ⟨x, hxW, hxM⟩ := mem_closure_iff.1 hM1 {x : G | x.val j = 1}
    ((isOpen_discrete {1}).preimage ((continuous_apply j).comp continuous_subtypeVal))
    (show (1 : G).val j = 1 from rfl)
  have hxj : x.val j = gen := by
    by_contra hne
    exact hj (mem_biUnion hxM hne)
  exact gen_ne_one (hxj.symm.trans hxW)

/-- A `σ`-compact Hausdorff topological group need not have countable `δ`-tightness. -/
theorem disproved : ¬ At532SigmaCompactGroupDeltaTight := fun h ↦
  not_isDeltaTight (h G inferInstance inferInstance inferInstance)

end TopologyByExample.OpenProblems.Solutions.TbeOp1931

end
end _Consolidated_003

-- Source: TbeOp2332.lean
section _Consolidated_004

/-!
# TBE-OP-2332: the discrete group `ℤ` cancels from products of abelian topological groups

We disprove `ArhangelskiiTkachenkoGroups1.At132AbelianCancellationDiscreteInt`
(Arhangel'skii–Tkachenko, *Topological Groups and Related Structures*, Open Problem 1.3.2), which
asks for Hausdorff abelian topological groups `G` and `H` that are not topologically isomorphic
although `G × ℤ` and `H × ℤ` are (with `ℤ` discrete). There are none: if `G × ℤ ≅ H × ℤ` then
`G ≅ H`, and no separation axiom is needed.

The result is due to De Kui Peng and Wei He, *On cancellable abelian groups*, Topology Appl. 235
(2018) 346–351, as recorded in M. Tkachenko's *Report on solutions to open problems from the book
"Topological groups and related structures"*, Questions Answers Gen. Topology 37 (2019), item 2
(read). We could not obtain Peng and He's paper and saw only its abstract and the zbMATH review,
so the argument below is not taken from it: it is an independent elementary proof, written out
with OpenAI Codex during a literature search and checked and rearranged here.

## The proof

Let `F : G × ℤ → H × ℤ` be a topological isomorphism and `f = pr₂ ∘ F : G × ℤ → ℤ`, a continuous
surjective homomorphism; `F` restricts to a topological isomorphism of `ker f` onto `H × 0`. Write
`f (g, n) = φ g + a n`. It remains to identify `ker f` with `G`.

* If `φ = 0` then `a = ±1` and `ker f = G × 0`.
* Otherwise `φ(G) = dℤ` with `d ≠ 0`; put `r = φ / d`, a continuous homomorphism `G → ℤ`, and fix
  `u` with `r u = 1`. Surjectivity of `f` gives integers `x`, `y` with `x a + y d = 1`. The maps
  `Θ g = (g + (a - 1) r(g) u, -d r(g))` and `Ψ (g, n) = g + ((x - 1) r(g) - y n) u` are continuous
  homomorphisms; `Θ` maps into `ker f`, `Ψ ∘ Θ = id`, and `Θ ∘ Ψ = id` on `ker f`. (This packages
  the decomposition `G ≅ ker r × ℤ` and the kernel `{(a t, -d t)}` of `(m, n) ↦ d m + a n` used in
  the written-out proof.)

The isomorphism `G → H` is then `g ↦ pr₁ (F (Θ g))`, with inverse `h ↦ Ψ (F⁻¹ (h, 0))`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2332

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

section Kernel

variable {G : Type} [AddCommGroup G] [TopologicalSpace G] [IsTopologicalAddGroup G]

/-- For a continuous surjective homomorphism `f : G × ℤ → ℤ` (with `ℤ` discrete), continuous
homomorphisms `Θ : G → G × ℤ` and `Ψ : G × ℤ → G` that identify `G` with `ker f`. -/
theorem exists_kernel_equiv :
    letI : TopologicalSpace ℤ := ⊥
    ∀ f : G × ℤ →+ ℤ, Continuous f → Function.Surjective f →
      ∃ (Θ : G →+ G × ℤ) (Ψ : G × ℤ →+ G), Continuous Θ ∧ Continuous Ψ ∧
        (∀ g, f (Θ g) = 0) ∧ (∀ g, Ψ (Θ g) = g) ∧ (∀ p, f p = 0 → Θ (Ψ p) = p) := by
  let : TopologicalSpace ℤ := ⊥
  intro f hf hsurj
  have : DiscreteTopology ℤ := ⟨rfl⟩
  set a : ℤ := f (0, 1) with ha
  let φ : G →+ ℤ := f.comp (AddMonoidHom.inl G ℤ)
  have hφc : Continuous φ := hf.comp (continuous_id.prodMk continuous_const)
  have hfφ : ∀ p : G × ℤ, f p = φ p.1 + a * p.2 := by
    intro p
    have : p = (p.1, 0) + p.2 • ((0 : G), (1 : ℤ)) := by ext <;> simp
    rw [this, map_add, map_zsmul]
    simp only [Int.zsmul_eq_mul, Prod.smul_mk, smul_zero, mul_one, Prod.mk_add_mk, add_zero,
        zero_add, Prod.mk.eta, AddMonoidHom.coe_comp, Function.comp_apply, AddMonoidHom.inl_apply,
        ha, mul_comm, φ]
  by_cases hφ0 : ∀ g, φ g = 0
  · -- the case `φ = 0`
    obtain ⟨p, hp⟩ := hsurj 1
    rw [hfφ, hφ0, zero_add] at hp
    have ha0 : a ≠ 0 := by rintro h; rw [h, zero_mul] at hp; exact zero_ne_one hp
    refine ⟨AddMonoidHom.inl G ℤ, AddMonoidHom.fst G ℤ, continuous_id.prodMk continuous_const,
      continuous_fst, fun g => ?_, fun g => rfl, fun p hp0 => ?_⟩
    · rw [hfφ]; simp only [AddMonoidHom.inl_apply, hφ0, mul_zero, add_zero]
    · rw [hfφ, hφ0, zero_add] at hp0
      have h2 : p.2 = 0 := (mul_eq_zero.mp hp0).resolve_left ha0
      ext <;> simp [h2]
  · push Not at hφ0
    obtain ⟨d, hd⟩ := (AddSubgroup.isAddCyclic φ.range).exists_generator
    have hdvd : ∀ g, (d : ℤ) ∣ φ g := by
      intro g
      obtain ⟨k, hk⟩ := AddSubgroup.mem_zmultiples_iff.mp (hd ⟨φ g, g, rfl⟩)
      refine ⟨k, ?_⟩
      have := congrArg Subtype.val hk
      simp only [AddSubgroup.coe_zsmul, smul_eq_mul] at this
      rw [← this, mul_comm]
    obtain ⟨u, hu⟩ := d.property
    have hd0 : (d : ℤ) ≠ 0 := by
      intro h0
      obtain ⟨g, hg⟩ := hφ0
      obtain ⟨k, hk⟩ := hdvd g
      exact hg (by rw [hk, h0, zero_mul])
    let r : G →+ ℤ := AddMonoidHom.mk' (fun g => φ g / d) (fun g h => by
      simp only [map_add]
      exact Int.add_ediv_of_dvd_left (hdvd g))
    have hr : ∀ g, φ g = d * r g := fun g => (Int.mul_ediv_cancel' (hdvd g)).symm
    have hrc : Continuous r := (continuous_of_discreteTopology (f := fun n : ℤ => n / d)).comp hφc
    have hru : r u = 1 := by
      change φ u / d = 1
      rw [hu]; exact Int.ediv_self hd0
    obtain ⟨p₀, hp₀⟩ := hsurj 1
    set x : ℤ := p₀.2
    set y : ℤ := r p₀.1
    have hxy : x * a + y * (d : ℤ) = 1 := by
      rw [hfφ, hr] at hp₀; linear_combination hp₀
    set D : ℤ := (d : ℤ)
    let Θ : G →+ G × ℤ := AddMonoidHom.mk'
      (fun g => (g + ((a - 1) * r g) • u, -(D * r g))) (fun g h => by
        ext
        · simp only [map_add, Prod.fst_add, mul_add, add_zsmul]; abel
        · simp only [map_add, Prod.snd_add]; ring)
    let Ψ : G × ℤ →+ G := AddMonoidHom.mk'
      (fun p => p.1 + ((x - 1) * r p.1 - y * p.2) • u) (fun p q => by
        simp only [Prod.fst_add, Prod.snd_add, map_add]
        rw [show (x - 1) * (r p.1 + r q.1) - y * (p.2 + q.2) =
          ((x - 1) * r p.1 - y * p.2) + ((x - 1) * r q.1 - y * q.2) by ring, add_zsmul]
        abel)
    have hrsmul : ∀ (g : G) (c : ℤ), r (g + c • u) = r g + c := by
      intro g c; rw [map_add, map_zsmul, hru, smul_eq_mul, mul_one]
    have hΘc : Continuous Θ := by
      refine Continuous.prodMk ?_ ?_
      · exact continuous_id.add
          ((continuous_of_discreteTopology (f := fun n : ℤ => n • u)).comp
            ((continuous_of_discreteTopology (f := fun n : ℤ => (a - 1) * n)).comp hrc))
      · exact (continuous_of_discreteTopology (f := fun n : ℤ => -(D * n))).comp hrc
    have hΨc : Continuous Ψ := by
      refine continuous_fst.add ?_
      exact (continuous_of_discreteTopology (f := fun n : ℤ => n • u)).comp
        (continuous_of_discreteTopology (f := fun q : ℤ × ℤ => (x - 1) * q.1 - y * q.2) |>.comp
          ((hrc.comp continuous_fst).prodMk continuous_snd))
    refine ⟨Θ, Ψ, hΘc, hΨc, fun g => ?_, fun g => ?_, fun p hp => ?_⟩
    · change f (g + ((a - 1) * r g) • u, -(D * r g)) = 0
      rw [hfφ]
      simp only [hr, hrsmul]
      ring
    · change g + ((a - 1) * r g) • u +
          ((x - 1) * r (g + ((a - 1) * r g) • u) - y * -(D * r g)) • u = g
      rw [hrsmul, add_assoc, ← add_zsmul]
      have : (a - 1) * r g + ((x - 1) * (r g + (a - 1) * r g) - y * -(D * r g)) = 0 := by
        linear_combination (r g) * hxy
      rw [this, zero_zsmul, add_zero]
    · rw [hfφ, hr] at hp
      obtain ⟨g, n⟩ := p
      simp only at hp
      change (g + ((x - 1) * r g - y * n) • u +
          ((a - 1) * r (g + ((x - 1) * r g - y * n) • u)) • u,
          -(D * r (g + ((x - 1) * r g - y * n) • u))) = (g, n)
      rw [hrsmul]
      ext
      · simp only
        rw [add_assoc, ← add_zsmul]
        have : (x - 1) * r g - y * n + (a - 1) * (r g + ((x - 1) * r g - y * n)) = 0 := by
          linear_combination (r g) * hxy - y * hp
        rw [this, zero_zsmul, add_zero]
      · simp only
        linear_combination n * hxy - x * hp

end Kernel

/-- **TBE-OP-2332** is false: if `G × ℤ` and `H × ℤ` are topologically isomorphic (with `ℤ`
discrete), so are `G` and `H` (Peng–He, 2018). -/
theorem disproved : ¬ At132AbelianCancellationDiscreteInt := by
  let : TopologicalSpace ℤ := ⊥
  rintro ⟨G, H, _, _, _, _, hG, -, hH, -, ⟨F, hF⟩, hne⟩
  apply hne
  let f : G × ℤ →+ ℤ := AddMonoidHom.mk' (fun p => (F p).2) (fun p q => by
    simp only [hF, Prod.snd_add])
  have hfc : Continuous f := continuous_snd.comp F.continuous
  have hfs : Function.Surjective f := fun n => ⟨F.symm (0, n), by simp [f]⟩
  obtain ⟨Θ, Ψ, hΘ, hΨ, hfΘ, hΨΘ, hΘΨ⟩ := exists_kernel_equiv f hfc hfs
  have hF0 : ∀ p, f p = 0 → F p = ((F p).1, 0) := fun p hp => Prod.ext rfl hp
  have hFsymm : ∀ z, F.symm (z + 0) = F.symm z := fun z => by rw [add_zero]
  refine ⟨⟨⟨fun g => (F (Θ g)).1, fun h => Ψ (F.symm (h, 0)), fun g => ?_, fun h => ?_⟩,
    continuous_fst.comp (F.continuous.comp hΘ),
    hΨ.comp (F.symm.continuous.comp (continuous_id.prodMk continuous_const))⟩, fun g g' => ?_⟩
  · change Ψ (F.symm ((F (Θ g)).1, 0)) = g
    rw [← hF0 _ (hfΘ g), Homeomorph.symm_apply_apply, hΨΘ]
  · change (F (Θ (Ψ (F.symm (h, 0))))).1 = h
    have hk : f (F.symm (h, 0)) = 0 := by simp only [AddMonoidHom.mk'_apply,
        Homeomorph.apply_symm_apply, f]
    rw [hΘΨ _ hk, Homeomorph.apply_symm_apply]
  · change (F (Θ (g + g'))).1 = (F (Θ g)).1 + (F (Θ g')).1
    rw [map_add, hF]
    rfl

end TopologyByExample.OpenProblems.Solutions.TbeOp2332

end
end _Consolidated_004

-- Source: TbeOp3222.lean
section _Consolidated_005

/-!
# 2-pseudocompact paratopological groups of countable pseudocharacter are topological groups

We prove `ArhangelskiiTkachenkoGroups1.At232TwoPseudocompactT1ParaCountablePseudocharIsGroup`,
Open Problem 2.3.2 of Arhangel'skii--Tkachenko (Question B of Alas--Sanchis): every
2-pseudocompact `T₁` paratopological group `G` of countable pseudocharacter is a topological
group. The result and the argument below are due to Ravsky.

## Proof

Only continuity of inversion needs proof, and it suffices to prove it at `1`.

* For every open `V ∋ 1` we have `closure V⁻¹ ⊆ (V * V)⁻¹`: if `z ∈ closure V⁻¹`, the open
  neighbourhood `z V` of `z` meets `V⁻¹`, so `z⁻¹ ∈ V * V`.
* Countable pseudocharacter at `1` gives open sets `Pₙ ∋ 1` with `⋂ Pₙ = {1}`. Choose open
  `Vₙ ∋ 1` with `V₀ = P₀` and `Vₙ₊₁ * Vₙ₊₁ ⊆ Vₙ ∩ Pₙ₊₁`. By the previous point,
  `⋂ closure Vₙ⁻¹ = {1}`.
* If inversion is not continuous at `1`, there is an open `U ∋ 1` such that `U⁻¹` is not a
  neighbourhood of `1`. Pick an open `W ∋ 1` with `W * W ⊆ U`, so `closure W⁻¹ ⊆ U⁻¹`. The
  sets `Oₙ = Vₙ \ closure W⁻¹` are open, decreasing and nonempty, so by 2-pseudocompactness some
  `y` lies in the closure of every `Oₙ` for the conjugate topology; that is, `y⁻¹` lies in every
  `closure Oₙ⁻¹ ⊆ closure Vₙ⁻¹`. Hence `y⁻¹ = 1`, but the neighbourhood `W` of `1` misses
  `O₀⁻¹`, a contradiction.

## References

* A. Ravsky, *The topological and algebraical properties of paratopological groups*,
  arXiv:1003.5343v1, Proposition 5.
* T. Banakh, A. Ravsky, arXiv:1003.5343v9, Proposition 3.24.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Cardinal Pointwise

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3222

open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

variable {G : Type*} [Group G] [TopologicalSpace G]

/-- In a group with continuous multiplication, `closure V⁻¹ ⊆ (V * V)⁻¹` for every open
`V ∋ 1`. -/
theorem closure_inv_subset_inv_mul [ContinuousMul G] {V : Set G} (hV : IsOpen V)
    (h1 : (1 : G) ∈ V) : closure V⁻¹ ⊆ (V * V)⁻¹ := by
  intro z hz
  have ho : IsOpen ((fun x ↦ z⁻¹ * x) ⁻¹' V) := hV.preimage (continuous_const.mul continuous_id)
  obtain ⟨x, hxV, hxinv⟩ :=
    mem_closure_iff.1 hz _ ho (by simpa only [mem_preimage, inv_mul_cancel] using h1)
  rw [Set.mem_inv]
  exact ⟨_, hxV, _, Set.mem_inv.1 hxinv, by group⟩

/-- In a group with continuous multiplication, inversion is continuous as soon as it is
continuous at `1`. -/
theorem continuous_inv_of_tendsto_one [ContinuousMul G]
    (h : Tendsto (fun x : G ↦ x⁻¹) (𝓝 1) (𝓝 1)) : Continuous (fun x : G ↦ x⁻¹) := by
  refine continuous_iff_continuousAt.2 fun x ↦ ?_
  have h₁ : Tendsto (fun y : G ↦ x⁻¹ * y) (𝓝 x) (𝓝 1) := by
    have h : Tendsto (fun y : G ↦ x⁻¹ * y) (𝓝 x) (𝓝 (x⁻¹ * x)) :=
      tendsto_const_nhds.mul tendsto_id
    rwa [inv_mul_cancel] at h
  have h₂ := (h.comp h₁).mul_const x⁻¹
  rw [one_mul] at h₂
  refine h₂.congr fun y ↦ ?_
  simp only [Function.comp_apply]
  group

/-- A `T₁` space of countable pseudocharacter: the point `1` is the intersection of a sequence of
open sets. -/
theorem exists_seq_of_topPseudocharacter_le [T1Space G]
    (h : topPseudocharacter G ≤ ℵ₀) :
    ∃ P : ℕ → Set G, (∀ n, IsOpen (P n)) ∧ (⋂ n, P n) = {1} := by
  set S : Set Cardinal := {κ | ∃ 𝒰 : Set (Set G), (∀ U ∈ 𝒰, IsOpen U) ∧ ⋂₀ 𝒰 = {1} ∧ #𝒰 = κ}
  have hS : S.Nonempty := by
    refine ⟨_, {U | ∃ y : G, y ≠ 1 ∧ U = {y}ᶜ}, ?_, ?_, rfl⟩
    · rintro U ⟨y, -, rfl⟩
      exact isOpen_compl_singleton
    · ext x
      simp only [mem_sInter, mem_ofPred_eq, mem_singleton_iff]
      refine ⟨fun hx ↦ ?_, ?_⟩
      · by_contra hx1
        exact hx _ ⟨x, hx1, rfl⟩ rfl
      · rintro rfl U ⟨y, hy, rfl⟩
        exact (mem_compl_singleton_iff).2 hy.symm
  have hle : sInf S ≤ ℵ₀ :=
    (le_ciSup (Cardinal.bddAbove_of_small) (1 : G)).trans h
  obtain ⟨𝒰, hopen, hinter, hcard⟩ := csInf_mem hS
  have hcount : (insert Set.univ 𝒰).Countable :=
    (Cardinal.le_aleph0_iff_set_countable.1 (hcard.trans_le hle)).insert Set.univ
  obtain ⟨P, hP⟩ := hcount.exists_eq_range (insert_nonempty _ _)
  refine ⟨P, fun n ↦ ?_, ?_⟩
  · have hn : P n ∈ insert Set.univ 𝒰 := hP ▸ mem_range_self n
    rcases hn with hn | hn
    · exact hn ▸ isOpen_univ
    · exact hopen _ hn
  · rw [← sInter_range, ← hP, sInter_insert, univ_inter, hinter]

/-- The answer to Open Problem 2.3.2 of Arhangel'skii--Tkachenko is positive. -/
theorem proved : At232TwoPseudocompactT1ParaCountablePseudocharIsGroup := by
  intro G _ _ hmul _ h2pc hψ
  have : ContinuousMul G := ⟨hmul⟩
  obtain ⟨P, hPo, hPinter⟩ := exists_seq_of_topPseudocharacter_le hψ
  -- a square root of every open neighbourhood of `1`
  have hsq : ∀ U : Set G, ∃ W : Set G, IsOpen W ∧ (1 : G) ∈ W ∧
      (IsOpen U ∧ (1 : G) ∈ U → W * W ⊆ U) := by
    intro U
    by_cases hU : IsOpen U ∧ (1 : G) ∈ U
    · obtain ⟨W, hWo, hW1, hWW⟩ := exists_open_nhds_one_mul_subset (hU.1.mem_nhds hU.2)
      exact ⟨W, hWo, hW1, fun _ ↦ hWW⟩
    · exact ⟨univ, isOpen_univ, mem_univ _, fun h ↦ absurd h hU⟩
  choose sq hsqo hsq1 hsqsq using hsq
  have hP1 : ∀ n, (1 : G) ∈ P n := fun n ↦ by
    have : (1 : G) ∈ ⋂ n, P n := hPinter ▸ rfl
    exact mem_iInter.1 this n
  let V : ℕ → Set G := fun n ↦ Nat.rec (P 0) (fun n Vn ↦ sq (Vn ∩ P (n + 1))) n
  have hV : ∀ n, IsOpen (V n) ∧ (1 : G) ∈ V n := by
    intro n
    induction n with
    | zero => exact ⟨hPo 0, hP1 0⟩
    | succ n ih => exact ⟨hsqo _, hsq1 _⟩
  have hVsq : ∀ n, V (n + 1) * V (n + 1) ⊆ V n ∩ P (n + 1) := fun n ↦
    hsqsq _ ⟨(hV n).1.inter (hPo _), (hV n).2, hP1 _⟩
  have hself : ∀ {A : Set G}, (1 : G) ∈ A → A ⊆ A * A := fun h1 x hx ↦
    ⟨x, hx, 1, h1, mul_one x⟩
  have hVanti : Antitone V := antitone_nat_of_succ_le fun n ↦
    (hself (hV (n + 1)).2).trans ((hVsq n).trans inter_subset_left)
  have hVP : ∀ n, V n ⊆ P n := fun n ↦ by
    cases n with
    | zero => exact subset_rfl
    | succ n => exact (hself (hV (n + 1)).2).trans ((hVsq n).trans inter_subset_right)
  -- the closures of the `Vₙ⁻¹` meet in `{1}`
  have hVinter : ∀ z : G, (∀ n, z ∈ closure (V n)⁻¹) → z = 1 := by
    intro z hz
    have : z⁻¹ ∈ ⋂ n, P n := mem_iInter.2 fun n ↦ by
      have h := closure_inv_subset_inv_mul (hV (n + 1)).1 (hV (n + 1)).2 (hz (n + 1))
      exact hVP n (((hVsq n).trans inter_subset_left) (Set.mem_inv.1 h))
    rw [hPinter, mem_singleton_iff] at this
    exact inv_eq_one.1 this
  -- inversion is continuous at `1`
  have hinv1 : Tendsto (fun x : G ↦ x⁻¹) (𝓝 1) (𝓝 1) := by
    refine tendsto_nhds.2 fun U hUo hU1 ↦ ?_
    by_contra hU
    obtain ⟨W, hWo, hW1, hWW⟩ := exists_open_nhds_one_mul_subset (hUo.mem_nhds hU1)
    set C := closure W⁻¹
    have hCU : C ⊆ U⁻¹ := (closure_inv_subset_inv_mul hWo hW1).trans (inv_subset_inv.2 hWW)
    let O : ℕ → Set G := fun n ↦ V n \ C
    have hO : ∀ n, IsOpen (O n) ∧ (O n).Nonempty := fun n ↦ by
      refine ⟨(hV n).1.sdiff isClosed_closure, ?_⟩
      by_contra hne
      rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hne
      exact hU (mem_of_superset ((hV n).1.mem_nhds (hV n).2) (hne.trans hCU))
    obtain ⟨y, hy⟩ := h2pc.1 O (fun m n hmn ↦ sdiff_subset_sdiff_left (hVanti hmn)) hO
    rw [mem_iInter] at hy
    have hyc : ∀ n, y⁻¹ ∈ closure ((fun x : G ↦ x⁻¹) '' O n) := fun n ↦
      closure_induced.1 (hy n)
    have hy1 : y⁻¹ = 1 := hVinter _ fun n ↦ closure_mono (by
      rw [image_inv_eq_inv]
      exact inv_subset_inv.2 sdiff_subset) (hyc n)
    obtain ⟨w, hwW, x, ⟨-, hxC⟩, rfl⟩ :=
      mem_closure_iff.1 (hyc 0) W hWo (hy1 ▸ hW1)
    exact hxC (subset_closure (by simpa only [Set.mem_inv] using hwW))
  exact { toContinuousMul := ⟨hmul⟩
          toContinuousInv := ⟨continuous_inv_of_tendsto_one hinv1⟩ }

end TopologyByExample.OpenProblems.Solutions.TbeOp3222

end
end _Consolidated_005

-- Source: TbeOp3223.lean
section _Consolidated_006

/-!
# TBE-OP-3223: a locally strongly paracompact group that is not strongly paracompact

Answer to Arhangel'skii–Tkachenko Open Problem 3.2.1 (negative, following Antonyan's Remark 1.8):
the abelian group `ℝ × D^ℕ`, with `D` an uncountable discrete group, is locally strongly
paracompact but not strongly paracompact.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Topology PiNat
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1 (IsStronglyParacompact)

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3223

/-- A discrete copy of the additive group `ℝ` (only its uncountability matters). -/
def D : Type := ℝ

instance : AddCommGroup D := inferInstanceAs (AddCommGroup ℝ)
instance : TopologicalSpace D := ⊥
instance : DiscreteTopology D := ⟨rfl⟩
instance : Uncountable D := inferInstanceAs (Uncountable ℝ)

/-- The Baire-type space `D^ℕ`. -/
abbrev B : Type := ℕ → D

/-- Transfer of strong paracompactness along a homeomorphism. -/
theorem sp_of_homeomorph {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y)
    (h : IsStronglyParacompact Y) : IsStronglyParacompact X := by
  intro 𝒰 hUo hUc
  obtain ⟨𝒱, hV, hVc, hsf⟩ := h ((fun U => e.symm ⁻¹' U) '' 𝒰)
    (by rintro _ ⟨U, hU, rfl⟩; exact (hUo U hU).preimage e.symm.continuous)
    (by
      rw [sUnion_image, ← preimage_iUnion₂, ← sUnion_eq_biUnion, hUc, preimage_univ])
  refine ⟨(fun V => e ⁻¹' V) '' 𝒱, ?_, ?_, ?_⟩
  · rintro _ ⟨V, hV', rfl⟩
    obtain ⟨hVo, _, ⟨U, hU, rfl⟩, hVU⟩ := hV V hV'
    refine ⟨hVo.preimage e.continuous, U, hU, fun x hx => ?_⟩
    have := hVU hx
    simpa only [mem_preimage, Homeomorph.symm_apply_apply] using this
  · rw [sUnion_image, ← preimage_iUnion₂, ← sUnion_eq_biUnion, hVc, preimage_univ]
  · rintro _ ⟨V, hV', rfl⟩
    refine ((hsf V hV').image (fun V => e ⁻¹' V)).subset ?_
    rintro _ ⟨⟨W, hW, rfl⟩, ⟨x, hx1, hx2⟩⟩
    exact ⟨W, ⟨hW, e x, hx1, hx2⟩, rfl⟩

/-- The key criterion: a space mapping continuously to `D^ℕ` such that every open cover is
finitely refined over some cylinder around each point is strongly paracompact. -/
theorem sp_of_cylinder {Y : Type} [TopologicalSpace Y] (f : Y → B) (hf : Continuous f)
    (H : ∀ 𝒰 : Set (Set Y), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ → ∀ x : B, ∃ n : ℕ,
      ∃ F : Finset (Set Y), (↑F ⊆ 𝒰) ∧ f ⁻¹' cylinder x n ⊆ ⋃₀ ↑F) :
    IsStronglyParacompact Y := by
  intro 𝒰 hUo hUc
  classical
  let good : B → ℕ → Prop := fun x n =>
    ∃ F : Finset (Set Y), (↑F ⊆ 𝒰) ∧ f ⁻¹' cylinder x n ⊆ ⋃₀ ↑F
  have hgood : ∀ x, ∃ n, good x n := H 𝒰 hUo hUc
  let m : B → ℕ := fun x => Nat.find (hgood x)
  let M : B → Set B := fun x => cylinder x (m x)
  have key : ∀ x y, y ∈ M x → M y = M x := by
    intro x y hy
    have h1 : cylinder y (m x) = cylinder x (m x) := mem_cylinder_iff_eq.1 hy
    have gy : good y (m x) := by
      change ∃ F : Finset (Set Y), (↑F ⊆ 𝒰) ∧ f ⁻¹' cylinder y (m x) ⊆ ⋃₀ ↑F
      rw [h1]; exact Nat.find_spec (hgood x)
    have le1 : m y ≤ m x := Nat.find_min' (hgood y) gy
    have hx : x ∈ cylinder y (m y) :=
      cylinder_anti y le1 (by rw [h1]; exact self_mem_cylinder x _)
    have h2 : cylinder x (m y) = cylinder y (m y) := mem_cylinder_iff_eq.1 hx
    have gx : good x (m y) := by
      change ∃ F : Finset (Set Y), (↑F ⊆ 𝒰) ∧ f ⁻¹' cylinder x (m y) ⊆ ⋃₀ ↑F
      rw [h2]; exact Nat.find_spec (hgood y)
    have le2 : m x ≤ m y := Nat.find_min' (hgood x) gx
    have : m x = m y := le_antisymm le2 le1
    change cylinder y (m y) = cylinder x (m x)
    rw [← this, h1]
  have disj : ∀ x y, (M x ∩ M y).Nonempty → M x = M y := by
    rintro x y ⟨z, hzx, hzy⟩
    rw [← key x z hzx, key y z hzy]
  let rep : Set B → B := fun C => Classical.epsilon (fun z => M z = C)
  have hrep : ∀ x, M (rep (M x)) = M x := fun x =>
    Classical.epsilon_spec (p := fun z => M z = M x) ⟨x, rfl⟩
  let F : B → Finset (Set Y) := fun x => Classical.choose (Nat.find_spec (hgood x))
  have hF : ∀ x, (↑(F x) ⊆ 𝒰) ∧ f ⁻¹' M x ⊆ ⋃₀ ↑(F x) := fun x =>
    Classical.choose_spec (Nat.find_spec (hgood x))
  have hF' : ∀ x, f ⁻¹' M x ⊆ ⋃₀ ↑(F (rep (M x))) := by
    intro x
    have := (hF (rep (M x))).2
    rwa [hrep x] at this
  let 𝒱 : Set (Set Y) := {V | ∃ x, ∃ U ∈ F (rep (M x)), V = U ∩ f ⁻¹' M x}
  refine ⟨𝒱, ?_, ?_, ?_⟩
  · rintro _ ⟨x, U, hU, rfl⟩
    have hU𝒰 : U ∈ 𝒰 := (hF _).1 hU
    exact ⟨(hUo U hU𝒰).inter ((isOpen_cylinder _ _ _).preimage hf), U, hU𝒰, inter_subset_left⟩
  · apply eq_univ_of_forall
    intro p
    have hp : p ∈ f ⁻¹' M (f p) := self_mem_cylinder (f p) _
    obtain ⟨U, hU, hpU⟩ := hF' (f p) hp
    exact ⟨U ∩ f ⁻¹' M (f p), ⟨f p, U, hU, rfl⟩, hpU, hp⟩
  · rintro _ ⟨x0, U0, hU0, rfl⟩
    refine ((F (rep (M x0))).finite_toSet.image (fun U => U ∩ f ⁻¹' M x0)).subset ?_
    rintro _ ⟨⟨x, U, hU, rfl⟩, ⟨q, hq0, hq⟩⟩
    have hMM : M x = M x0 := disj x x0 ⟨f q, hq.2, hq0.2⟩
    refine ⟨U, ?_, ?_⟩
    · rw [← hMM]; exact hU
    · simp only [hMM]

/-- `K × D^ℕ` is strongly paracompact for compact `K`. -/
theorem sp_prod {K : Type} [TopologicalSpace K] [CompactSpace K] :
    IsStronglyParacompact (K × B) := by
  refine sp_of_cylinder Prod.snd continuous_snd ?_
  intro 𝒰 hUo hUc x
  classical
  have hc : IsCompact ((univ : Set K) ×ˢ ({x} : Set B)) := isCompact_univ.prod isCompact_singleton
  have hcov : (univ : Set K) ×ˢ ({x} : Set B) ⊆ ⋃ U : 𝒰, (U : Set (K × B)) := by
    rw [← sUnion_eq_iUnion, hUc]; exact subset_univ _
  obtain ⟨F, hF⟩ := hc.elim_finite_subcover (fun U : 𝒰 => (U : Set (K × B)))
    (fun U => hUo U U.property) hcov
  have hn : IsOpen (⋃ U ∈ F, (U : Set (K × B))) := isOpen_biUnion fun U _ => hUo U U.property
  obtain ⟨u, v, hu, hv, hKu, hxv, huv⟩ :=
    generalized_tube_lemma isCompact_univ isCompact_singleton hn hF
  obtain ⟨c, ⟨z, n, rfl⟩, hxc, hcv⟩ :=
    (isTopologicalBasis_cylinders (fun _ : ℕ => D)).exists_subset_of_mem_open
      (hxv (mem_singleton x)) hv
  refine ⟨n, F.image Subtype.val, ?_, ?_⟩
  · intro U hU
    simp only [Finset.coe_image, mem_image] at hU
    obtain ⟨U', -, rfl⟩ := hU
    exact U'.property
  rw [← mem_cylinder_iff_eq.1 hxc] at hcv
  rintro ⟨k, y⟩ hy
  have := huv ⟨hKu (mem_univ k), hcv hy⟩
  simp only [mem_iUnion] at this
  obtain ⟨U, hU, hkU⟩ := this
  exact ⟨U, by simp only [Finset.coe_image, mem_image]; exact ⟨U, hU, rfl⟩, hkU⟩

/-- The ambient additive group `ℝ × D^ℕ`. -/
abbrev P : Type := ℝ × B

theorem sp_closure (a b : ℝ) (hab : a < b) :
    IsStronglyParacompact ↥(closure (Ioo a b ×ˢ (univ : Set B))) := by
  have hcl : closure (Ioo a b ×ˢ (univ : Set B)) = Icc a b ×ˢ (univ : Set B) := by
    rw [closure_prod_eq, closure_Ioo hab.ne, closure_univ]
  let e : ↥(closure (Ioo a b ×ˢ (univ : Set B))) ≃ₜ (Icc a b × B) :=
    ((Homeomorph.setCongr hcl).trans (Homeomorph.Set.prod _ _)).trans
      ((Homeomorph.refl _).prodCongr (Homeomorph.Set.univ B))
  exact sp_of_homeomorph e sp_prod

/-- `ℝ × D^ℕ` is not strongly paracompact. -/
theorem not_sp : ¬ IsStronglyParacompact P := by
  intro hsp
  classical
  let A : ℤ × B → Set P := fun i =>
    Ioo ((i.1 : ℝ) - 1) ((i.1 : ℝ) + 1) ×ˢ cylinder i.2 i.1.natAbs
  have hAc : ⋃₀ range A = univ := by
    apply eq_univ_of_forall
    rintro ⟨r, y⟩
    refine ⟨A (round r, y), mem_range_self _, ?_, self_mem_cylinder _ _⟩
    have h := abs_sub_round r
    rw [abs_le] at h
    constructor <;> linarith
  obtain ⟨𝒱, hV, hVc, hsf⟩ := hsp (range A)
    (by rintro _ ⟨i, rfl⟩; exact isOpen_Ioo.prod (isOpen_cylinder _ _ _)) hAc
  have hmem : ∀ p : P, ∃ V ∈ 𝒱, p ∈ V := by
    intro p
    have h : p ∈ ⋃₀ 𝒱 := by rw [hVc]; trivial
    exact h
  -- some member containing a base point
  obtain ⟨V0, hV0, hp0⟩ := hmem ((0 : ℝ), (fun _ => (0 : D)))
  let reach : ℕ → Set (Set P) := fun k =>
    Nat.rec {V0} (fun _ S => {V | V ∈ 𝒱 ∧ ∃ V' ∈ S, (V' ∩ V).Nonempty}) k
  have reach_succ : ∀ k, reach (k + 1) = {V | V ∈ 𝒱 ∧ ∃ V' ∈ reach k, (V' ∩ V).Nonempty} :=
    fun k => rfl
  have reach_sub : ∀ k, reach k ⊆ 𝒱 := by
    intro k
    cases k with
    | zero => intro V hV; rw [show V = V0 from hV]; exact hV0
    | succ k => rw [reach_succ]; exact fun V hV => hV.1
  have reach_fin : ∀ k, (reach k).Finite := by
    intro k
    induction k with
    | zero => exact Set.finite_singleton V0
    | succ k ih =>
      rw [reach_succ]
      refine (ih.biUnion fun V' hV' => hsf V' (reach_sub k hV')).subset ?_
      rintro V ⟨hV, V', hV', hne⟩
      exact mem_biUnion hV' ⟨hV, hne⟩
  let Cl : Set (Set P) := ⋃ k, reach k
  have hCl : Cl.Countable := countable_iUnion fun k => (reach_fin k).countable
  let E : Set P := ⋃ V ∈ Cl, V
  have hEo : IsOpen E := isOpen_biUnion fun V hVC => by
    obtain ⟨k, hk⟩ := mem_iUnion.1 hVC
    exact (hV V (reach_sub k hk)).1
  have hEc : IsClosed E := by
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro p hp
    obtain ⟨V, hV𝒱, hpV⟩ := hmem p
    refine ⟨V, ?_, (hV V hV𝒱).1, hpV⟩
    intro q hq hqE
    simp only [E, mem_iUnion] at hqE
    obtain ⟨V', hV', hqV'⟩ := hqE
    obtain ⟨k, hk⟩ := mem_iUnion.1 hV'
    apply hp
    simp only [E, mem_iUnion]
    refine ⟨V, mem_iUnion.2 ⟨k + 1, ?_⟩, hpV⟩
    rw [reach_succ]
    exact ⟨hV𝒱, V', hk, q, hqV', hq⟩
  -- E is a union of horizontal lines
  have line : ∀ (y : B) (r r' : ℝ), ((r, y) : P) ∈ E → ((r', y) : P) ∈ E := by
    intro y r r' hr
    have hcl : IsClopen ((fun s : ℝ => ((s, y) : P)) ⁻¹' E) :=
      ⟨hEc.preimage (by fun_prop), hEo.preimage (by fun_prop)⟩
    rcases isClopen_iff.1 hcl with h | h
    · have : r ∈ (fun s : ℝ => ((s, y) : P)) ⁻¹' E := hr
      rw [h] at this; exact absurd this (notMem_empty _)
    · have : r' ∈ (fun s : ℝ => ((s, y) : P)) ⁻¹' E := by rw [h]; trivial
      exact this
  -- a cylinder inside V0 around the base point
  have hW0 : V0 ∈ 𝓝 (((0 : ℝ), (fun _ => (0 : D))) : P) := ((hV V0 hV0).1).mem_nhds hp0
  rw [mem_nhds_prod_iff] at hW0
  obtain ⟨u, hu, v, hv, huv⟩ := hW0
  obtain ⟨v', hv'v, hv'o, hyv'⟩ := mem_nhds_iff.1 hv
  obtain ⟨c, ⟨z, n0, rfl⟩, hxc, hcv⟩ :=
    (isTopologicalBasis_cylinders (fun _ : ℕ => D)).exists_subset_of_mem_open hyv' hv'o
  rw [← mem_cylinder_iff_eq.1 hxc] at hcv
  -- choice of cover indices
  have hR : ∀ V ∈ 𝒱, ∃ i : ℤ × B, V ⊆ A i := by
    intro V hV𝒱
    obtain ⟨-, _, ⟨i, rfl⟩, hVi⟩ := hV V hV𝒱
    exact ⟨i, hVi⟩
  choose! g hg using hR
  have hCl𝒱 : Cl ⊆ 𝒱 := by
    intro V hV
    obtain ⟨k, hk⟩ := mem_iUnion.1 hV
    exact reach_sub k hk
  have main : ∀ d : D, ∃ V ∈ Cl, (g V).2 n0 = d := by
    intro d
    let y : B := Function.update (fun _ => (0 : D)) n0 d
    have hy : y ∈ cylinder (fun _ => (0 : D)) n0 := update_mem_cylinder _ _ _
    have h0 : (((0 : ℝ), y) : P) ∈ E := by
      simp only [E, mem_iUnion]
      exact ⟨V0, mem_iUnion.2 ⟨0, rfl⟩, huv ⟨mem_of_mem_nhds hu, hv'v (hcv hy)⟩⟩
    have h1 := line y 0 ((n0 : ℝ) + 1) h0
    simp only [E, mem_iUnion] at h1
    obtain ⟨V, hVC, hmV⟩ := h1
    refine ⟨V, hVC, ?_⟩
    have hmA := hg V (hCl𝒱 hVC) hmV
    simp only [A, mem_prod, mem_Ioo] at hmA
    obtain ⟨⟨h1, h2⟩, hcyl⟩ := hmA
    have hint : (g V).1 = (n0 : ℤ) + 1 := by
      have a1 : ((g V).1 : ℝ) < ((n0 : ℤ) : ℝ) + 2 := by push_cast; linarith
      have a2 : ((n0 : ℤ) : ℝ) < ((g V).1 : ℝ) := by push_cast; linarith
      have b1 : (g V).1 < (n0 : ℤ) + 2 := by exact_mod_cast a1
      have b2 : (n0 : ℤ) < (g V).1 := by exact_mod_cast a2
      omega
    rw [hint] at hcyl
    have hlt : n0 < ((n0 : ℤ) + 1).natAbs := by omega
    have := (mem_cylinder_iff.1 hcyl) n0 hlt
    simp only [y, Function.update_self] at this
    exact this.symm
  choose φ hφC hφ using main
  have hinj : Function.Injective (fun d : D => (⟨φ d, hφC d⟩ : Cl)) := by
    intro d d' h
    have : φ d = φ d' := congrArg Subtype.val h
    rw [← hφ d, ← hφ d', this]
  have : Countable Cl := hCl.to_subtype
  exact not_countable hinj.countable

/-- The group: `ℝ × D^ℕ`, written multiplicatively. -/
abbrev G : Type := Multiplicative P

open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1 in
/-- Verified resolution of TBE-OP-3223. -/
public theorem disproved : ¬ At321LocallyStronglyParacompactGroupStronglyParacompact := by
  intro h
  have := h G inferInstance (inferInstanceAs (T2Space P)) ?_
  · exact not_sp this
  · intro x
    refine ⟨Ioo ((Multiplicative.toAdd x).1 - 1) ((Multiplicative.toAdd x).1 + 1) ×ˢ (univ : Set B),
      isOpen_Ioo.prod isOpen_univ, ?_, ?_⟩
    · change (Multiplicative.toAdd x) ∈ _
      exact ⟨⟨by linarith, by linarith⟩, mem_univ _⟩
    · exact sp_closure _ _ (by linarith)

end TopologyByExample.OpenProblems.Solutions.TbeOp3223

end _Consolidated_006

-- Source: TbeOp3919.lean
section _Consolidated_007

/-!
# TBE-OP-3919: a Hausdorff ultrafilter topology from a non-idempotent ultrafilter

We prove `ArhangelskiiTkachenkoGroups1.At221NonIdempotentUltrafilterTopologyHausdorff`: there is
an infinite group `G` with a free ultrafilter `p` that is not an idempotent of `βG` and for which
the left-invariant ultrafilter topology `𝒯_p` is Hausdorff. This answers the second question of
Open Problem 2.2.1 of Arhangel'skii and Tkachenko's *Topological Groups and Related Structures*
(whether `𝒯_p` can be Hausdorff for a non-idempotent `p`; the first question, when `𝒯_p` is
Hausdorff, is not addressed). That question is answered (in a much stronger form) by Theorem 1
of I. V. Protasov, *Topologies on groups determined by right cancellable ultrafilters*, Comment.
Math. Univ. Carolin. 50 (2009), and explicitly by Example 2.4 of Li, Mou and Wang, Topology
Appl. 159 (2012). The existence statement has the short direct proof below.

## Proof

Take `G = ℤ` (written multiplicatively) and `p` the image of a free ultrafilter on `ℕ` under
`n ↦ 4ⁿ`, so that `p` contains `S = {4ⁿ}` and every tail `{4ⁿ : n ≥ N}`.

* Every residue class `a + 4ᴺℤ` is open in `𝒯_p`: for `v` in it, the translate
  `{x | v + x ∈ a + 4ᴺℤ}` is `4ᴺℤ`, which contains a tail of `S`. Distinct integers lie in
  distinct classes modulo `4ᴺ` once `4ᴺ` exceeds their distance, so `𝒯_p` is Hausdorff.
* `S ∩ (S + S) = ∅`, because `4ⁱ + 4ʲ` is never a power of `4`. Hence for `x ∈ S` the set
  `{y | x + y ∈ S}` misses `S` and is not in `p`; so `{x | {y | x + y ∈ S} ∈ p}` misses `S` and
  is not in `p`, although `S ∈ p`. Thus `p` is not idempotent.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3919

/-- A sum of two powers of `4` is never a power of `4`. -/
theorem four_pow_add_four_pow_ne (i j k : ℕ) : 4 ^ i + 4 ^ j ≠ 4 ^ k := by
  wlog hij : i ≤ j generalizing i j
  · rw [add_comm]; exact this j i (by omega)
  intro h
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hij
  have hik : i < k := by
    have : 4 ^ i < 4 ^ k := by
      have := pow_pos (by norm_num : (0:ℕ) < 4) (i + d)
      omega
    exact (Nat.pow_lt_pow_iff_right (by norm_num)).1 this
  obtain ⟨e, rfl⟩ := Nat.exists_eq_add_of_lt hik
  have h' : 1 + 4 ^ d = 4 * 4 ^ e := by
    have h4 : 0 < 4 ^ i := pow_pos (by norm_num : (0:ℕ) < 4) i
    apply Nat.eq_of_mul_eq_mul_left h4
    calc 4 ^ i * (1 + 4 ^ d) = 4 ^ i + 4 ^ (i + d) := by ring
      _ = 4 ^ (i + e + 1) := h
      _ = 4 ^ i * (4 * 4 ^ e) := by ring
  rcases d with _ | d
  · simp only [pow_zero, Nat.reduceAdd] at h'; omega
  · rw [pow_succ] at h'; omega

/-- The map `n ↦ 4ⁿ` from `ℕ` into the multiplicative group of integers. -/
def four (n : ℕ) : Multiplicative ℤ := Multiplicative.ofAdd ((4 : ℤ) ^ n)

/-- The map `n ↦ 4ⁿ` is injective. -/
theorem four_injective : Function.Injective four := by
  intro m n h
  have h' : ((4 ^ m : ℕ) : ℤ) = ((4 ^ n : ℕ) : ℤ) := by
    have := congrArg Multiplicative.toAdd h
    simpa only [Nat.cast_pow, Nat.cast_ofNat, Nat.ofNat_pos, ne_eq, OfNat.ofNat_ne_one,
        not_false_eq_true, pow_right_inj₀, four, toAdd_ofAdd] using this
  exact Nat.pow_right_injective (by norm_num : 2 ≤ 4) (by exact_mod_cast h')

/-- The ultrafilter `p`: the image of a free ultrafilter on `ℕ` under `n ↦ 4ⁿ`. -/
def p : Ultrafilter (Multiplicative ℤ) := (hyperfilter ℕ).map four

/-- `p` is free. -/
theorem p_ne_pure (g : Multiplicative ℤ) : p ≠ pure g := by
  intro h
  have hmem : ({g} : Set (Multiplicative ℤ)) ∈ p := by rw [h]; exact Ultrafilter.mem_pure.2 rfl
  have hfin : (four ⁻¹' {g}).Finite :=
    (Set.subsingleton_singleton.preimage four_injective).finite
  exact notMem_hyperfilter_of_finite hfin (Ultrafilter.mem_map.1 hmem)

/-- Every tail `{4ⁿ : n ≥ N}` of `S` belongs to `p`, in the form: a set containing it is in `p`. -/
theorem mem_p_of_tail {A : Set (Multiplicative ℤ)} (N : ℕ) (hA : ∀ n ≥ N, four n ∈ A) :
    A ∈ p :=
  Ultrafilter.mem_map.2 <|
    mem_of_superset (Nat.hyperfilter_le_atTop (Ici_mem_atTop N)) fun n hn => hA n hn

/-- The residue class of `a` modulo `4ᴺ`. -/
def resClass (a : Multiplicative ℤ) (N : ℕ) : Set (Multiplicative ℤ) :=
  {x | (4 : ℤ) ^ N ∣ Multiplicative.toAdd x - Multiplicative.toAdd a}

/-- Residue classes modulo `4ᴺ` are open in `𝒯_p`. -/
theorem isOpen_resClass (a : Multiplicative ℤ) (N : ℕ) :
    @IsOpen _ (ultrafilterLeftTopology p) (resClass a N) := by
  apply TopologicalSpace.isOpen_generateFrom_of_mem
  intro v hv
  refine mem_p_of_tail N fun n hn => ?_
  have hdvd : (4 : ℤ) ^ N ∣ (4 : ℤ) ^ n := pow_dvd_pow 4 hn
  simp only [resClass, mem_ofPred_eq, four, toAdd_mul, toAdd_ofAdd] at hv ⊢
  have : Multiplicative.toAdd v + 4 ^ n - Multiplicative.toAdd a =
      (Multiplicative.toAdd v - Multiplicative.toAdd a) + 4 ^ n := by ring
  rw [this]
  exact dvd_add hv hdvd

/-- `𝒯_p` is Hausdorff. -/
theorem t2Space : @T2Space _ (ultrafilterLeftTopology p) := by
  let _i := ultrafilterLeftTopology p
  refine ⟨fun x y hxy => ?_⟩
  set N := (Multiplicative.toAdd x - Multiplicative.toAdd y).natAbs
  refine ⟨resClass x N, resClass y N, isOpen_resClass x N, isOpen_resClass y N, by simp [resClass],
    by simp [resClass], Set.disjoint_left.2 fun z hzx hzy => hxy ?_⟩
  simp only [resClass, mem_ofPred_eq] at hzx hzy
  have hd : (4 : ℤ) ^ N ∣ Multiplicative.toAdd x - Multiplicative.toAdd y := by
    have := dvd_sub hzy hzx
    rwa [show Multiplicative.toAdd z - Multiplicative.toAdd y -
      (Multiplicative.toAdd z - Multiplicative.toAdd x) =
      Multiplicative.toAdd x - Multiplicative.toAdd y by ring] at this
  have hlt : (Multiplicative.toAdd x - Multiplicative.toAdd y).natAbs < ((4 : ℤ) ^ N).natAbs := by
    rw [Int.natAbs_pow]
    exact Nat.lt_pow_self (by norm_num)
  have h0 := Int.eq_zero_of_dvd_of_natAbs_lt_natAbs hd hlt
  have : Multiplicative.toAdd x = Multiplicative.toAdd y := by omega
  exact Multiplicative.toAdd.injective this

/-- `p` is not an idempotent of `βG`. -/
theorem not_isIdempotentUltrafilter : ¬ IsIdempotentUltrafilter p := by
  intro h
  have hS : range four ∈ p := mem_p_of_tail 0 fun n _ => mem_range_self n
  obtain ⟨x, ⟨i, rfl⟩, hx⟩ := Ultrafilter.nonempty_of_mem (Filter.inter_mem hS ((h _).1 hS))
  obtain ⟨y, ⟨j, rfl⟩, k, hk⟩ := Ultrafilter.nonempty_of_mem (Filter.inter_mem hS hx)
  apply four_pow_add_four_pow_ne i j k
  have := congrArg Multiplicative.toAdd hk
  simp only [four, toAdd_mul, toAdd_ofAdd] at this
  exact_mod_cast this.symm

/-- The answer to Open Problem 2.2.1 of Arhangel'skii and Tkachenko is positive. -/
theorem proved : At221NonIdempotentUltrafilterTopologyHausdorff :=
  ⟨Multiplicative ℤ, inferInstance, p,
    Infinite.of_injective _ Multiplicative.ofAdd.injective, p_ne_pure,
    not_isIdempotentUltrafilter, t2Space⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3919

end
end _Consolidated_007

-- Source: TbeOp4163.lean
section _Consolidated_008

/-!
# The product of two `ω`-narrow subsets of a paratopological group is `ω`-narrow

We prove `ArhangelskiiTkachenkoGroups1.At519ProductTwoOmegaNarrowSubsetsParaOmegaNarrow`, Open
Problem 5.1.9 of Arhangel'skii and Tkachenko: if `A` and `B` are `ω`-narrow subsets of a
(Hausdorff) paratopological group `G`, then `A · B` is `ω`-narrow in `G`. This is Theorem 3.2 of
F. Lin and R. Shen, *On rectifiable spaces and paratopological groups*, Topology Appl. 158 (2011);
the Hausdorff hypothesis is not used.

## Proof

Let `U` be an open neighbourhood of `1` and choose an open `V ∋ 1` with `V · V ⊆ U`.

* Left translates. Cover `B` by countably many sets `c V`, `c ∈ C`. For each `c`, the set
  `W_c = {x | c⁻¹ x c ∈ V}` is an open neighbourhood of `1`; cover `A` by countably many sets
  `d W_c`, `d ∈ K_c`. If `a ∈ d W_c` and `b ∈ c V`, then `a b = d c (c⁻¹ (d⁻¹ a) c) (c⁻¹ b)` lies
  in `(d c) V V ⊆ (d c) U`. So the countable set `⋃_c K_c c` works.
* Right translates, symmetrically: cover `A` by sets `V c`, put `W'_c = {x | c x c⁻¹ ∈ V}`,
  cover `B` by sets `W'_c d`, and observe that `a b ∈ V V (c d) ⊆ U (c d)`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4163

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

variable {G : Type} [Group G] [TopologicalSpace G]

/-- In a paratopological group, every open neighbourhood `U` of `1` contains `V · V` for some
open neighbourhood `V` of `1`. -/
theorem exists_open_mul_subset (hG : IsParatopologicalGroup G) {U : Set G} (hU : IsOpen U)
    (h1 : (1 : G) ∈ U) : ∃ V : Set G, IsOpen V ∧ (1 : G) ∈ V ∧ ∀ x ∈ V, ∀ y ∈ V, x * y ∈ U := by
  have : ContinuousMul G := ⟨hG⟩
  obtain ⟨V, hVo, hV1, hVU⟩ := exists_open_nhds_one_mul_subset (hU.mem_nhds h1)
  exact ⟨V, hVo, hV1, fun x hx y hy ↦ hVU (Set.mul_mem_mul hx hy)⟩

/-- In a paratopological group, `{x | g * x * h ∈ V}` is open whenever `V` is. -/
theorem isOpen_preimage_mul_mul (hG : IsParatopologicalGroup G) (g h : G) {V : Set G}
    (hV : IsOpen V) : IsOpen {x : G | g * x * h ∈ V} := by
  have : ContinuousMul G := ⟨hG⟩
  exact hV.preimage ((continuous_const.mul continuous_id).mul continuous_const)

/-- The product of two `ω`-narrow subsets of a paratopological group is covered by countably
many left translates of each open neighbourhood of `1`. -/
theorem left_cover (hG : IsParatopologicalGroup G) {A B : Set G} (hA : IsOmegaNarrowSubset A)
    (hB : IsOmegaNarrowSubset B) {U : Set G} (hU : IsOpen U) (h1 : (1 : G) ∈ U) :
    ∃ C : Set G, C.Countable ∧
      {g : G | ∃ a ∈ A, ∃ b ∈ B, g = a * b} ⊆ ⋃ g ∈ C, (fun x => g * x) '' U := by
  obtain ⟨V, hVo, hV1, hVU⟩ := exists_open_mul_subset hG hU h1
  obtain ⟨C, hC, hBC⟩ := (hB V hVo hV1).1
  have hW : ∀ c : G, ∃ K : Set G, K.Countable ∧
      A ⊆ ⋃ d ∈ K, (fun x => d * x) '' {x : G | c⁻¹ * x * c ∈ V} := fun c ↦
    (hA _ (isOpen_preimage_mul_mul hG c⁻¹ c hVo) (by simpa using hV1)).1
  choose K hK hAK using hW
  refine ⟨⋃ c ∈ C, (fun d => d * c) '' K c, hC.biUnion fun c _ ↦ (hK c).image _, ?_⟩
  rintro _ ⟨a, ha, b, hb, rfl⟩
  obtain ⟨c, hcC, v, hv, rfl⟩ := mem_iUnion₂.1 (hBC hb)
  obtain ⟨d, hdK, w, hw, rfl⟩ := mem_iUnion₂.1 (hAK c ha)
  simp only [mem_iUnion, mem_image, exists_prop]
  refine ⟨d * c, ⟨c, hcC, d, hdK, rfl⟩, c⁻¹ * w * c * v, hVU _ hw _ hv, by group⟩

/-- The product of two `ω`-narrow subsets of a paratopological group is covered by countably
many right translates of each open neighbourhood of `1`. -/
theorem right_cover (hG : IsParatopologicalGroup G) {A B : Set G} (hA : IsOmegaNarrowSubset A)
    (hB : IsOmegaNarrowSubset B) {U : Set G} (hU : IsOpen U) (h1 : (1 : G) ∈ U) :
    ∃ D : Set G, D.Countable ∧
      {g : G | ∃ a ∈ A, ∃ b ∈ B, g = a * b} ⊆ ⋃ g ∈ D, (fun x => x * g) '' U := by
  obtain ⟨V, hVo, hV1, hVU⟩ := exists_open_mul_subset hG hU h1
  obtain ⟨C, hC, hAC⟩ := (hA V hVo hV1).2
  have hW : ∀ c : G, ∃ P : Set G, P.Countable ∧
      B ⊆ ⋃ d ∈ P, (fun x => x * d) '' {x : G | c * x * c⁻¹ ∈ V} := fun c ↦
    (hB _ (isOpen_preimage_mul_mul hG c c⁻¹ hVo) (by simpa using hV1)).2
  choose P hP hBP using hW
  refine ⟨⋃ c ∈ C, (fun d => c * d) '' P c, hC.biUnion fun c _ ↦ (hP c).image _, ?_⟩
  rintro _ ⟨a, ha, b, hb, rfl⟩
  obtain ⟨c, hcC, v, hv, rfl⟩ := mem_iUnion₂.1 (hAC ha)
  obtain ⟨d, hdP, w, hw, rfl⟩ := mem_iUnion₂.1 (hBP c hb)
  simp only [mem_iUnion, mem_image, exists_prop]
  refine ⟨c * d, ⟨c, hcC, d, hdP, rfl⟩, v * (c * w * c⁻¹), hVU _ hv _ hw, by group⟩

/-- Open Problem 5.1.9 of Arhangel'skii and Tkachenko has a positive answer: the product of two
`ω`-narrow subsets of a Hausdorff paratopological group is `ω`-narrow. -/
theorem proved : ArhangelskiiTkachenkoGroups1.At519ProductTwoOmegaNarrowSubsetsParaOmegaNarrow :=
  fun _ _ _ _ _ hG _ hA hB _ hU h1 ↦ ⟨left_cover hG hA hB hU h1, right_cover hG hA hB hU h1⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4163

end
end _Consolidated_008

-- Source: TbeOp4402.lean
section _Consolidated_009

/-!
# TBE-OP-4402: punctured groups contain infinite closed separable homogeneous subspaces

We prove `ArhangelskiiTkachenkoGroups1.At142PuncturedGroupClosedSeparableHomogeneous`
(Arhangel'skii–Tkachenko, *Topological Groups and Related Structures*, Open Problem 1.4.2): for
every infinite Hausdorff topological group `G`, the punctured space `G \ {1}` contains an
infinite closed separable homogeneous subspace.

M. Tkachenko's 2019 status report on the open problems of that book records that the question
was answered affirmatively by M. M. Choban (Topology Appl. 221 (2017), Theorem 3.9): every
infinite Hausdorff topological group `G` has an infinite separable subspace of `G \ {e}`, closed
in `G`, that is homeomorphic to a topological group. Choban's paper was not available to us (its
statement is known to us only through the report and the zbMATH review). The argument below is
a reconstruction, not taken from Choban's paper: its first two cases follow an independent proof
written out with OpenAI Codex during a literature search, and the third case replaces that
proof's Cantor-set construction by a simpler sequence argument. It yields a subspace that is
closed in `G \ {1}` (not always in `G`), which is what the statement asks.

Choose `g ≠ 1` and closed symmetric neighbourhoods `V n` of `1` with `V 0 * V 0 ⊆ G \ {g}` and
`V (n + 1) * V (n + 1) ⊆ V n`; their intersection `H` is a closed subgroup not containing `g`.

* If `{1}` is open, `G` is discrete and any countably infinite subset of `G \ {1}` works.
* If `H` is infinite, let `A ≤ H` be the subgroup generated by a sequence of distinct elements of
  `H` and `K` its closure. Then `g K` is infinite, closed, separable and homeomorphic to the
  topological group `K`, and misses `1`.
* If `H` is finite, choose closed symmetric neighbourhoods `W n` of `1` with `W 0` missing
  `H \ {1}` and `W (n + 1) * W (n + 1) ⊆ W n ∩ V n`, so that `⋂ W n = {1}`. If the `W n` form a
  neighbourhood base at `1`, points `x n ∈ W n \ {1}` converge to `1`; otherwise there is a
  neighbourhood `O` of `1` and points `z n ∈ W n \ O`. In both cases the sequence is locally
  finite in `G \ {1}`, so its range is an infinite countable closed discrete subspace there.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4402

open TopologyByExample.OpenProblems Topology Set Pointwise

/-- Homogeneity transfers along a homeomorphism. -/
theorem isHomogeneousSpace_of_homeomorph {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) (h : IsHomogeneousSpace Y) : IsHomogeneousSpace X := fun x y => by
  obtain ⟨f, hf⟩ := h (e x) (e y)
  exact ⟨(e.trans f).trans e.symm, by simp [hf]⟩

/-- A topological group is homogeneous. -/
theorem isHomogeneousSpace_of_group (M : Type*) [Group M] [TopologicalSpace M]
    [IsTopologicalGroup M] : IsHomogeneousSpace M := fun x y =>
  ⟨Homeomorph.mulLeft (y * x⁻¹), by simp only [Homeomorph.coe_mulLeft, inv_mul_cancel_right]⟩

/-- A discrete space is homogeneous. -/
theorem isHomogeneousSpace_of_discrete (X : Type*) [TopologicalSpace X] [DiscreteTopology X] :
    IsHomogeneousSpace X := fun x y => by
  classical
  exact ⟨⟨Equiv.swap x y, continuous_of_discreteTopology, continuous_of_discreteTopology⟩,
    Equiv.swap_apply_left x y⟩

/-- For `t ⊆ p`, the preimage of `t` in the subspace `p` is homeomorphic to `t`. -/
def preimageValHomeomorph {X : Type*} [TopologicalSpace X] {p t : Set X} (h : t ⊆ p) :
    (Subtype.val ⁻¹' t : Set p) ≃ₜ t where
  toFun s := ⟨s.val.val, s.property⟩
  invFun s := ⟨⟨s.val, h s.property⟩, s.property⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _
  continuous_invFun := (continuous_subtypeVal.subtype_mk _).subtype_mk _

/-- If a sequence avoiding `e` is locally finite at every point other than `e`, its range is an
infinite closed separable homogeneous subspace of `X \ {e}`. -/
theorem exists_of_locallyFinite {X : Type*} [TopologicalSpace X] [T1Space X] (e : X)
    (z : ℕ → X) (hz : ∀ n, z n ≠ e)
    (hlf : ∀ p, p ≠ e → ∃ t ∈ 𝓝 p, {n | z n ∈ t}.Finite) :
    ∃ S : Set {x : X // x ≠ e}, S.Infinite ∧ IsClosed S ∧
      TopologicalSpace.SeparableSpace S ∧ IsHomogeneousSpace S := by
  classical
  let z' : ℕ → {x : X // x ≠ e} := fun n => ⟨z n, hz n⟩
  have hlf' : LocallyFinite (fun n => ({z' n} : Set {x : X // x ≠ e})) := by
    intro y
    obtain ⟨t, ht, hfin⟩ := hlf y.val y.property
    refine ⟨Subtype.val ⁻¹' t, continuous_subtypeVal.continuousAt.preimage_mem_nhds ht,
      hfin.subset ?_⟩
    rintro n ⟨w, hw1, hw2⟩
    rw [mem_singleton_iff] at hw1
    subst hw1
    exact hw2
  refine ⟨range z', ?_, ?_, ?_, ?_⟩
  · intro hfin
    have : Finite (range z') := hfin.to_subtype
    obtain ⟨y, hy⟩ := Finite.exists_infinite_fiber (rangeFactorization z')
    obtain ⟨t, ht, hfin2⟩ := hlf' y.val
    refine (Set.infinite_coe_iff.1 hy) (hfin2.subset ?_)
    intro n hn
    refine ⟨z' n, rfl, ?_⟩
    have : z' n = y.val := congrArg Subtype.val hn
    rw [this]
    exact mem_of_mem_nhds ht
  · rw [← iUnion_singleton_eq_range]
    exact hlf'.isClosed_iUnion fun _ => isClosed_singleton
  · have : Countable (range z') := (countable_range z').to_subtype
    infer_instance
  · have : DiscreteTopology (range z') := by
      rw [discreteTopology_iff_isOpen_singleton]
      rintro ⟨_, n, rfl⟩
      let C : Set {x : X // x ≠ e} :=
        ⋃ m, if z' m = z' n then (∅ : Set {x : X // x ≠ e}) else {z' m}
      have hC : IsClosed C := by
        refine LocallyFinite.isClosed_iUnion (hlf'.subset fun m => ?_) fun m => ?_
        · split_ifs <;> simp
        · split_ifs
          · exact isClosed_empty
          · exact isClosed_singleton
      refine ⟨Cᶜ, hC.isOpen_compl, ?_⟩
      ext ⟨_, m, rfl⟩
      simp only [mem_preimage, mem_compl_iff, mem_singleton_iff, C, mem_iUnion, not_exists,
        Subtype.ext_iff]
      constructor
      · intro h
        by_contra hne
        exact h m (by simp only [ne_eq, hne, ↓reduceIte, mem_singleton_iff])
      · intro h k
        split_ifs with hk
        · exact notMem_empty _
        · rw [mem_singleton_iff]
          exact fun h' => hk (h' ▸ h)
    exact isHomogeneousSpace_of_discrete _

/-- From a sequence of neighbourhoods `U n` of `1`, build closed symmetric neighbourhoods `V n`
of `1` with `V 0 * V 0 ⊆ U 0` and `V (n + 1) * V (n + 1) ⊆ V n ∩ U (n + 1)`. -/
theorem exists_closed_seq {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    (U : ℕ → Set G) (hU : ∀ n, U n ∈ 𝓝 (1 : G)) :
    ∃ V : ℕ → Set G, (∀ n, V n ∈ 𝓝 (1 : G)) ∧ (∀ n, IsClosed (V n)) ∧ (∀ n, (V n)⁻¹ = V n) ∧
      V 0 * V 0 ⊆ U 0 ∧ ∀ n, V (n + 1) * V (n + 1) ⊆ V n ∩ U (n + 1) := by
  choose f hf using fun (W : Set G) (hW : W ∈ 𝓝 (1 : G)) =>
    exists_closed_nhds_one_inv_eq_mul_subset hW
  let V : ℕ → {W : Set G // W ∈ 𝓝 (1 : G)} := fun n =>
    Nat.rec ⟨f (U 0) (hU 0), (hf _ _).1⟩
      (fun k v => ⟨f (v.val ∩ U (k + 1)) (Filter.inter_mem v.property (hU _)), (hf _ _).1⟩) n
  refine ⟨fun n => (V n).val, fun n => (V n).property, fun n => ?_, fun n => ?_, (hf _ _).2.2.2,
    fun n => (hf _ _).2.2.2⟩
  · cases n <;> exact (hf _ _).2.1
  · cases n <;> exact (hf _ _).2.2.1

/-- **TBE-OP-4402** holds: every infinite punctured Hausdorff topological group contains an
infinite closed separable homogeneous subspace. -/
theorem proved : ArhangelskiiTkachenkoGroups1.At142PuncturedGroupClosedSeparableHomogeneous := by
  intro G _ _ hG _ _
  by_cases hiso : IsOpen ({1} : Set G)
  · -- `G` is discrete.
    have : DiscreteTopology G := discreteTopology_of_isOpen_singleton_one hiso
    have : Infinite {x : G // x ≠ 1} :=
      Set.infinite_coe_iff.2 (by simpa only using (finite_singleton (1 : G)).infinite_compl)
    let a := Infinite.natEmbedding {x : G // x ≠ 1}
    refine exists_of_locallyFinite 1 (fun n => (a n).val) (fun n => (a n).property) fun p _ =>
      ⟨{p}, isOpen_discrete _ |>.mem_nhds rfl, Set.Subsingleton.finite ?_⟩
    intro m hm n hn
    exact a.injective (Subtype.ext (hm.trans hn.symm))
  obtain ⟨g, hg⟩ := exists_ne (1 : G)
  obtain ⟨V, hVn, hVc, hVi, hV0, hVs⟩ := exists_closed_seq (fun _ => ({g}ᶜ : Set G))
    fun _ => isOpen_compl_singleton.mem_nhds hg.symm
  have hV1 : ∀ n, (1 : G) ∈ V n := fun n => mem_of_mem_nhds (hVn n)
  let Hs : Subgroup G :=
    { carrier := ⋂ n, V n
      one_mem' := mem_iInter.2 hV1
      mul_mem' := fun {a b} ha hb => mem_iInter.2 fun n =>
        ((hVs n) (mul_mem_mul (mem_iInter.1 ha (n + 1)) (mem_iInter.1 hb (n + 1)))).1
      inv_mem' := fun {a} ha => mem_iInter.2 fun n => by
        rw [← hVi n]; exact inv_mem_inv.2 (mem_iInter.1 ha n) }
  have hHs : (Hs : Set G) = ⋂ n, V n := rfl
  have hHc : IsClosed (Hs : Set G) := hHs ▸ isClosed_iInter hVc
  have hgH : g ∉ Hs := fun h => by
    have : g * 1 ∈ ({g}ᶜ : Set G) := hV0 (mul_mem_mul (mem_iInter.1 h 0) (hV1 0))
    simp only [mul_one, mem_compl_iff, mem_singleton_iff, not_true_eq_false] at this
  by_cases hHfin : (Hs : Set G).Finite
  · -- The neighbourhood intersection is finite.
    have hU0 : ((Hs : Set G) \ {1})ᶜ ∈ 𝓝 (1 : G) :=
      (hHfin.subset sdiff_subset).isClosed.isOpen_compl.mem_nhds (by simp)
    obtain ⟨W, hWn, hWc, -, hW0, hWs⟩ := exists_closed_seq
      (fun n => Nat.casesOn n (((Hs : Set G) \ {1})ᶜ) fun m => V m)
      fun n => by cases n <;> simp [hU0, hVn]
    have hW1 : ∀ n, (1 : G) ∈ W n := fun n => mem_of_mem_nhds (hWn n)
    have hWsub : ∀ n, W (n + 1) ⊆ W n ∩ V n := fun n x hx =>
      (hWs n) (by simpa only [mul_one] using mul_mem_mul hx (hW1 _))
    have hWanti : Antitone W := antitone_nat_of_succ_le fun n => fun x hx => (hWsub n hx).1
    have hWinter : ∀ x, (∀ n, x ∈ W n) → x = 1 := by
      intro x hx
      have hxH : x ∈ (Hs : Set G) := mem_iInter.2 fun n => (hWsub n (hx (n + 1))).2
      have hx0 : x ∈ ((Hs : Set G) \ {1})ᶜ := hW0 (by simpa using mul_mem_mul (hx 0) (hW1 0))
      by_contra hne
      exact hx0 ⟨hxH, hne⟩
    by_cases hbase : ∀ O ∈ 𝓝 (1 : G), ∃ n, W n ⊆ O
    · have hex : ∀ n, ∃ x ∈ W n, x ≠ 1 := by
        intro n
        by_contra hcon
        push Not at hcon
        apply hiso
        refine isOpen_iff_mem_nhds.2 fun x hx => ?_
        rw [mem_singleton_iff] at hx
        subst hx
        exact Filter.mem_of_superset (hWn n) hcon
      choose x hxW hx1 using hex
      refine exists_of_locallyFinite 1 x hx1 fun p hp => ?_
      obtain ⟨u, v, hu, hv, hpu, h1v, huv⟩ := t2_separation hp
      obtain ⟨N, hN⟩ := hbase v (hv.mem_nhds h1v)
      refine ⟨u, hu.mem_nhds hpu, (finite_Iio N).subset fun n hn => ?_⟩
      by_contra hle
      simp only [mem_Iio, not_lt] at hle
      exact huv.notMem_of_mem_left hn (hN (hWanti hle (hxW n)))
    · push Not at hbase
      obtain ⟨O, hO, hnot⟩ := hbase
      choose z hzW hzO using fun n => not_subset.1 (hnot n)
      refine exists_of_locallyFinite 1 z (fun n h => hzO n (h ▸ mem_of_mem_nhds hO))
        fun p hp => ?_
      obtain ⟨m, hm⟩ : ∃ m, p ∉ W m := by
        by_contra hcon
        push Not at hcon
        exact hp (hWinter p hcon)
      refine ⟨(W m)ᶜ, (hWc m).isOpen_compl.mem_nhds hm, (finite_Iio m).subset fun n hn => ?_⟩
      by_contra hle
      simp only [mem_Iio, not_lt] at hle
      exact hn (hWanti hle (hzW n))
  · -- The neighbourhood intersection is infinite.
    have : Infinite Hs := Set.infinite_coe_iff.2 hHfin
    let a := Infinite.natEmbedding Hs
    let f : ℕ → G := fun n => (a n : G)
    have hfinj : Function.Injective f := Subtype.val_injective.comp a.injective
    let A : Subgroup G := (FreeGroup.lift f).range
    have : Countable (FreeGroup ℕ) :=
      Function.Surjective.countable (f := FreeGroup.mk) fun x => Quot.exists_rep x
    have hAeq : A = Subgroup.closure (range f) := FreeGroup.range_lift_eq_closure
    have hAc : (A : Set G).Countable := by
      rw [MonoidHom.coe_range]; exact countable_range _
    have hAH : A ≤ Hs := by
      rw [hAeq, Subgroup.closure_le]
      exact range_subset_iff.2 fun n => (a n).property
    let K : Subgroup G := A.topologicalClosure
    have hKH : K ≤ Hs := A.topologicalClosure_minimal hAH hHc
    have hfA : range f ⊆ (A : Set G) := by
      rw [hAeq]; exact Subgroup.subset_closure
    have hKinf : (K : Set G).Infinite :=
      (infinite_range_of_injective hfinj).mono (hfA.trans A.le_topologicalClosure)
    let T : Set G := Homeomorph.mulLeft g '' (K : Set G)
    have hT1 : T ⊆ {x : G | x ≠ 1} := by
      rintro _ ⟨k, hk, rfl⟩ h
      rw [Homeomorph.coe_mulLeft] at h
      exact hgH (hKH (by rw [eq_inv_of_mul_eq_one_left h]; exact K.inv_mem hk))
    have hTc : IsClosed T := (Homeomorph.mulLeft g).isClosedMap _ A.isClosed_topologicalClosure
    let e : (Subtype.val ⁻¹' T : Set {x : G // x ≠ 1}) ≃ₜ K :=
      (preimageValHomeomorph hT1).trans ((Homeomorph.mulLeft g).image (K : Set G)).symm
    have : Countable A := hAc.to_subtype
    have : TopologicalSpace.SeparableSpace K := by
      refine TopologicalSpace.SeparableSpace.of_denseRange (ι := A)
        (inclusion A.le_topologicalClosure) ((denseRange_inclusion_iff _).2 ?_)
      rw [Subgroup.topologicalClosure_coe]
    refine ⟨Subtype.val ⁻¹' T, Infinite.preimage' ?_, hTc.preimage continuous_subtypeVal,
      e.symm.surjective.denseRange.separableSpace e.symm.continuous,
      isHomogeneousSpace_of_homeomorph e (isHomogeneousSpace_of_group K)⟩
    rw [Subtype.range_coe_subtype, inter_eq_left.2 hT1]
    exact hKinf.image (Homeomorph.mulLeft g).injective.injOn

end TopologyByExample.OpenProblems.Solutions.TbeOp4402

end
end _Consolidated_009

-- Source: UniversalPGroup.lean
section _Consolidated_010

/-!
# A universal Lindelöf P-group for continuous images

Take the restricted direct sum of a family of representatives of all the
groups under consideration, with the topology inherited from the countable
box product. Each projection is continuous and onto. To see that the sum is
Lindelöf, observe that the identity and all the coordinate subgroups form
a Lindelöf generating set. Every neighbourhood of the identity contains all
but countably many coordinate subgroups. In a topological P-group the
subgroup generated by a Lindelöf set is Lindelöf, by the product theorem
proved below.

The weight bound in TBE-OP-2344 applies to the targets. We make no estimate
on the weight of the universal group.

The proof was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Function Topology TopologicalSpace
open scoped Cardinal
namespace TopologyByExample.OpenProblems.Solutions.UniversalPGroup
noncomputable section

section Product

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private theorem open_inter (hX : IsPSpace X) {I : Type} {s : Set I} (hc : s.Countable)
    (U : I → Set X) (ho : ∀ i, IsOpen (U i)) : IsOpen (⋂ i ∈ s, U i) := by
  rcases s.eq_empty_or_nonempty with rfl | hn
  · simp only [mem_empty_iff_false, iInter_of_empty, iInter_univ, isOpen_univ]
  have : Nonempty s := hn.to_subtype
  have : Countable s := hc.to_subtype
  obtain ⟨f, hf⟩ := exists_surjective_nat s
  have he : (⋂ i ∈ s, U i) = ⋂ n, U (f n) := by
    ext x
    constructor
    · exact fun hx => mem_iInter.mpr fun n => mem_iInter₂.mp hx _ (f n).property
    intro hx
    apply mem_iInter₂.mpr
    intro i hi
    obtain ⟨n, hn⟩ := hf ⟨i, hi⟩
    simpa only [hn] using mem_iInter.mp hx n
  rw [he]
  exact hX _ (fun n => ho _)

private theorem prod_p (hp : IsPSpace X) (hq : IsPSpace Y) : IsPSpace (X × Y) := by
  intro U hU
  rw [isOpen_prod_iff]
  intro x y h
  choose a b ha hb hx hy hs using fun n => isOpen_prod_iff.mp (hU n) x y (mem_iInter.mp h n)
  exact ⟨⋂ n, a n, ⋂ n, b n, hp a ha, hq b hb, mem_iInter.mpr hx, mem_iInter.mpr hy,
    fun z hz => mem_iInter.mpr fun n => hs n ⟨mem_iInter.mp hz.1 n, mem_iInter.mp hz.2 n⟩⟩

private theorem lindelof_prod (hp : IsPSpace X) {s : Set X} {t : Set Y}
    (hs : IsLindelof s) (ht : IsLindelof t) : IsLindelof (s ×ˢ t) := by
  refine isLindelof_of_countable_subcover fun {ι} U ho hc => ?_
  have htube (x : s) : ∃ u : Set X, IsOpen u ∧ x.val ∈ u ∧
      ∃ F : Set ι, F.Countable ∧ u ×ˢ t ⊆ ⋃ i ∈ F, U i := by
    have hrect (y : t) : ∃ (u : Set X) (v : Set Y) (i : ι),
        IsOpen u ∧ IsOpen v ∧ x.val ∈ u ∧ y.val ∈ v ∧ u ×ˢ v ⊆ U i := by
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (mk_mem_prod x.property y.property))
      obtain ⟨u, v, huv⟩ := isOpen_prod_iff.mp (ho i) _ _ hi
      exact ⟨u, v, i, huv⟩
    choose u v i hu hv hx hy hsub using hrect
    obtain ⟨S, hS, hcov⟩ := ht.elim_countable_subcover v hv fun y hy' =>
      mem_iUnion.mpr ⟨⟨y, hy'⟩, hy _⟩
    refine ⟨_, open_inter hp hS u hu, mem_iInter₂.mpr (fun y _ => hx y),
      i '' S, hS.image _, ?_⟩
    intro z hz
    obtain ⟨y, hyS, hyz⟩ := mem_iUnion₂.mp (hcov hz.2)
    exact mem_iUnion₂.mpr ⟨i y, ⟨y, hyS, rfl⟩, hsub y ⟨mem_iInter₂.mp hz.1 y hyS, hyz⟩⟩
  choose u hu hx F hF hsub using htube
  obtain ⟨R, hR, hcov⟩ := hs.elim_countable_subcover u hu fun x h =>
    mem_iUnion.mpr ⟨⟨x, h⟩, hx _⟩
  refine ⟨⋃ x ∈ R, F x, hR.biUnion (fun x _ => hF x), ?_⟩
  intro z hz
  obtain ⟨x, hxr, hzx⟩ := mem_iUnion₂.mp (hcov hz.1)
  obtain ⟨i, hi, hiz⟩ := mem_iUnion₂.mp (hsub x (a := z) ⟨hzx, hz.2⟩)
  exact mem_iUnion₂.mpr ⟨i, mem_iUnion₂.mpr ⟨x, hxr, hi⟩, hiz⟩

end Product

private theorem generated {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    (hp : IsPSpace G) {s : Set G} (hs : IsLindelof s) :
    IsLindelof (Subgroup.closure s : Set G) := by
  let S : ℕ → Set G := Nat.rec (s ∪ {1}) fun _ A =>
    A ∪ ((fun x => x⁻¹) '' A ∪ (fun p => p.1 * p.2) '' (A ×ˢ A))
  have hmono : Monotone S := monotone_nat_of_le_succ fun _ => subset_union_left
  have hL (n : ℕ) : IsLindelof (S n) := by
    induction n with
    | zero => exact hs.union isLindelof_singleton
    | succ n ih =>
      exact ih.union ((ih.image continuous_inv).union
        ((lindelof_prod hp ih ih).image continuous_mul))
  have he : (Subgroup.closure s : Set G) = ⋃ n, S n := by
    apply Subset.antisymm
    · intro x hx
      change x ∈ Subgroup.closure s at hx
      induction hx using Subgroup.closure_induction with
      | mem y hy => exact mem_iUnion.mpr ⟨0, Or.inl hy⟩
      | one => exact mem_iUnion.mpr ⟨0, Or.inr rfl⟩
      | mul y z _ _ hy hz =>
        obtain ⟨n, hn⟩ := mem_iUnion.mp hy
        obtain ⟨m, hm⟩ := mem_iUnion.mp hz
        exact mem_iUnion.mpr ⟨max n m + 1, Or.inr (Or.inr ⟨(y, z),
          ⟨hmono (le_max_left _ _) hn, hmono (le_max_right _ _) hm⟩, rfl⟩)⟩
      | inv y _ hy =>
        obtain ⟨n, hn⟩ := mem_iUnion.mp hy
        exact mem_iUnion.mpr ⟨n + 1, Or.inr (Or.inl ⟨y, hn, rfl⟩)⟩
    apply iUnion_subset
    intro n
    induction n with
    | zero =>
      exact union_subset Subgroup.subset_closure
        (singleton_subset_iff.mpr (Subgroup.closure s).one_mem)
    | succ n ih =>
      refine union_subset ih (union_subset ?_ ?_)
      · rintro _ ⟨x, hx, rfl⟩
        exact (Subgroup.closure s).inv_mem (ih hx)
      rintro _ ⟨⟨x, y⟩, ⟨hx, hy⟩, rfl⟩
      exact (Subgroup.closure s).mul_mem (ih hx) (ih hy)
  rw [he]
  exact isLindelof_iUnion hL

section Box

variable {I : Type} (V : I → Type) [∀ i, TopologicalSpace (V i)]

private abbrev Tests := Σ i, Opens (V i)
private def tube (s : Set (Tests V)) : Set (∀ i, V i) :=
  {x | ∀ a ∈ s, x a.1 ∈ a.2}

private abbrev boxTop : TopologicalSpace (∀ i, V i) where
  IsOpen W := ∀ x ∈ W, ∃ s : Set (Tests V), s.Countable ∧ x ∈ tube V s ∧ tube V s ⊆ W
  isOpen_univ _ _ := ⟨∅, countable_empty, fun _ h => h.elim, subset_univ _⟩
  isOpen_inter U W hu hw x hx := by
    obtain ⟨s, hs, hxs, hsu⟩ := hu _ hx.1
    obtain ⟨t, ht, hxt, htw⟩ := hw _ hx.2
    refine ⟨s ∪ t, hs.union ht, ?_, ?_⟩
    · intro a ha
      exact ha.elim (hxs a) (hxt a)
    exact fun y hy => ⟨hsu (fun a ha => hy a (Or.inl ha)), htw (fun a ha => hy a (Or.inr ha))⟩
  isOpen_sUnion U hu x hx := by
    obtain ⟨w, hw, hx⟩ := hx
    obtain ⟨s, hs, hxs, hsw⟩ := hu _ hw x hx
    exact ⟨s, hs, hxs, hsw.trans (subset_sUnion_of_mem hw)⟩

private theorem box_p : @IsPSpace _ (boxTop V) := by
  intro U hU x hx
  choose s hs hxs hsub using fun n => hU n x (mem_iInter.mp hx n)
  refine ⟨⋃ n, s n, countable_iUnion hs, ?_, ?_⟩
  · intro a ha
    obtain ⟨n, hn⟩ := mem_iUnion.mp ha
    exact hxs n a hn
  exact fun y hy => mem_iInter.mpr fun n => hsub n (fun a ha => hy a (mem_iUnion.mpr ⟨n, ha⟩))

private theorem proj (i : I) : @Continuous _ _ (boxTop V) _ (fun x => x i) := by
  rw [continuous_def]
  intro W hW x hx
  let a : Tests V := ⟨i, ⟨W, hW⟩⟩
  refine ⟨{a}, countable_singleton a, ?_, fun y hy => hy a rfl⟩
  rintro _ (rfl : _ = a)
  exact hx

private theorem to_box {X : Type} [TopologicalSpace X] (hp : IsPSpace X)
    (f : X → ∀ i, V i) (hf : ∀ i, Continuous (fun x => f x i)) :
    @Continuous _ _ _ (boxTop V) f := by
  let := boxTop V
  rw [continuous_def]
  intro W hW
  rw [isOpen_iff_forall_mem_open]
  intro x hx
  obtain ⟨s, hs, hxs, hsub⟩ := hW _ hx
  let U (a : Tests V) := (fun y => f y a.1) ⁻¹' (a.2 : Set (V a.1))
  refine ⟨_, ?_, open_inter hp hs U (fun a => a.2.isOpen.preimage (hf a.1)), ?_⟩
  · intro y hy
    exact hsub (fun a ha => mem_iInter₂.mp hy a ha)
  exact mem_iInter₂.mpr hxs

variable [∀ i, Group (V i)] [∀ i, IsTopologicalGroup (V i)]
  [∀ i, T2Space (V i)] [∀ i, LindelofSpace (V i)]

private theorem sum_exists (hp : ∀ i, IsPSpace (V i)) :
    ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
      IsTopologicalGroup G ∧ T2Space G ∧ LindelofSpace G ∧ IsPSpace G ∧
      ∀ i, ∃ f : G → V i, Continuous f ∧ Surjective f := by
  classical
  let := boxTop V
  let X := ∀ i, V i
  have hP : IsPSpace X := box_p V
  have hT : IsTopologicalGroup X := {
    continuous_mul := to_box V (prod_p hP hP) (fun p => p.1 * p.2)
      (fun i => ((proj V i).comp continuous_fst).mul ((proj V i).comp continuous_snd))
    continuous_inv := to_box V hP (fun x => x⁻¹) (fun i => (proj V i).inv) }
  have hsep : T2Space X := by
    constructor
    intro x y he
    obtain ⟨i, hi⟩ : ∃ i, x i ≠ y i := Classical.byContradiction fun h => he
      (funext fun i => not_not.mp fun hn => h ⟨i, hn⟩)
    obtain ⟨U, W, hu, hw, hx, hy, hd⟩ := t2_separation hi
    exact ⟨_, _, hu.preimage (proj V i), hw.preimage (proj V i), hx, hy, hd.preimage _⟩
  let e (i : I) : V i → X := Pi.mulSingle i
  have he (i : I) : Continuous (e i) := by
    apply to_box V (hp i)
    intro j
    by_cases h : j = i
    · subst j
      simp only [e, Pi.mulSingle_eq_same]
      exact continuous_id
    simp only [e, Pi.mulSingle_eq_of_ne h]
    exact continuous_const
  let A : Set X := insert 1 (⋃ i, range (e i))
  have hA : IsLindelof A := by
    refine isLindelof_of_countable_subcover fun {ι} U ho hc => ?_
    obtain ⟨a, ha⟩ := mem_iUnion.mp (hc (mem_insert 1 _))
    obtain ⟨s, hs, hs1, hsub⟩ := ho a _ ha
    let r : Set I := Sigma.fst '' s
    have hr : r.Countable := hs.image _
    have : Countable r := hr.to_subtype
    have hL : IsLindelof (⋃ i : r, range (e i)) :=
      isLindelof_iUnion fun i => isLindelof_range (he i)
    obtain ⟨S, hS, hcov⟩ := hL.elim_countable_subcover U ho fun x hx => by
      obtain ⟨i, hi⟩ := mem_iUnion.mp hx
      exact hc (Or.inr (mem_iUnion.mpr ⟨i, hi⟩))
    refine ⟨insert a S, hS.insert _, ?_⟩
    rintro x (hx | hx)
    · exact mem_iUnion₂.mpr ⟨a, mem_insert _ _, hx.symm ▸ ha⟩
    obtain ⟨i, y, rfl⟩ := mem_iUnion.mp hx
    by_cases hi : i ∈ r
    · obtain ⟨b, hb, hy⟩ := mem_iUnion₂.mp (hcov (mem_iUnion.mpr
        ⟨⟨i, hi⟩, ⟨y, rfl⟩⟩))
      exact mem_iUnion₂.mpr ⟨b, Or.inr hb, hy⟩
    refine mem_iUnion₂.mpr ⟨a, mem_insert _ _, hsub ?_⟩
    intro t ht
    have hne : t.1 ≠ i := fun h => hi ⟨t, ht, h⟩
    simp only [e, Pi.mulSingle_eq_of_ne hne]
    exact hs1 t ht
  let G := Subgroup.closure A
  refine ⟨G, inferInstance, inferInstance, inferInstance, inferInstance,
    isLindelof_iff_lindelofSpace.mp (generated hP hA), ?_, ?_⟩
  · intro U hU
    choose W hW hw using hU
    simp_rw [← hw]
    rw [← preimage_iInter]
    exact (hP W hW).preimage (continuous_subtypeVal (p := fun x : X => x ∈ G))
  intro i
  refine ⟨_, (proj V i).comp continuous_subtypeVal, ?_⟩
  intro x
  exact ⟨⟨e i x, Subgroup.subset_closure (Or.inr (mem_iUnion.mpr ⟨i, x, rfl⟩))⟩,
    Pi.mulSingle_eq_same i x⟩

end Box

private theorem small {G : Type} [TopologicalSpace G] [T2Space G] {τ : Cardinal}
    (hw : topWeight G ≤ τ) : ∃ s : Set (Set τ.out), ∃ _ : TopologicalSpace s,
      Nonempty (G ≃ₜ s) := by
  have hn : {κ : Cardinal | ∃ B : Set (Set G), IsTopologicalBasis B ∧ #B = κ}.Nonempty :=
    ⟨#{U : Set G | IsOpen U}, {U : Set G | IsOpen U}, isTopologicalBasis_opens, rfl⟩
  obtain ⟨B, hb, he⟩ := csInf_mem hn
  obtain ⟨j⟩ := (Cardinal.le_def B τ.out).mp (by rw [Cardinal.mk_out, he]; exact hw)
  let f (x : G) : Set τ.out := j '' {b : B | x ∈ b.val}
  have hi : Injective f := by
    intro x y h
    by_contra hne
    obtain ⟨U, hU, hx, hu⟩ := hb.exists_subset_of_mem_open (show x ∈ {y}ᶜ from hne)
      isClosed_singleton.isOpen_compl
    have hm : j ⟨U, hU⟩ ∈ f y := h ▸ (show j ⟨U, hU⟩ ∈ f x from ⟨_, hx, rfl⟩)
    obtain ⟨b, hy, he⟩ := hm
    have hyU : y ∈ U := by
      change y ∈ b.val at hy
      rw [j.injective he] at hy
      exact hy
    exact hu hyU rfl
  let e := Equiv.ofInjective f hi
  let t := TopologicalSpace.coinduced e ‹TopologicalSpace G›
  exact ⟨range f, t, ⟨e.toHomeomorph fun _ => Iff.rfl⟩⟩

/-- One label for each homeomorphism type suffices. Pick the group structures
after reducing the underlying spaces to a set of representatives. -/
private structure Label (τ : Cardinal) where
  s : Set (Set τ.out)
  t : TopologicalSpace s
  repr : ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
    IsTopologicalGroup G ∧ T2Space G ∧ LindelofSpace G ∧ IsPSpace G ∧
    Nonempty (@Homeomorph G s _ t)

/-- There is a Hausdorff Lindelöf P-group mapping continuously onto every
Hausdorff Lindelöf P-group of weight at most the given uncountable cardinal. -/
public theorem op2344 :
    ArhangelskiiTkachenkoGroups1.At446UniversalContinuousImageLindelofPGroupWeight := by
  intro τ _
  choose V grp top htop hsep hL hP hhome using fun a : Label τ => a.repr
  obtain ⟨U, _, _, ht, hs, hl, hp, hU⟩ := sum_exists V hP
  refine ⟨U, inferInstance, inferInstance, ht, hs, hl, hp, ?_⟩
  intro G _ _ hg hgh hl' hp' hw
  obtain ⟨s, t, ⟨e⟩⟩ := small hw
  let a : Label τ := ⟨s, t,
    ⟨G, inferInstance, inferInstance, hg, hgh, hl', hp', ⟨e⟩⟩⟩
  obtain ⟨g, hcg, hsg⟩ := hU a
  obtain ⟨f⟩ := hhome a
  exact ⟨_, e.symm.continuous.comp (f.continuous.comp hcg),
    e.symm.surjective.comp (f.surjective.comp hsg)⟩

end
end TopologyByExample.OpenProblems.Solutions.UniversalPGroup

end _Consolidated_010

-- Source: AvoidTopology/Bounded.lean
section _Consolidated_011

/-!
# The bounded subgroup of `ℤ^I` with the coordinate-avoidance topology

Let `H_I` be the subgroup of bounded functions in `Avoid I` (the group `ℤ^I` with the
coordinate-avoidance topology of
`TopologyByExample.OpenProblems.Solutions.AvoidTopology.Basic`). We prove:

* `Avoid.dense_bounded`: `H_I` is dense. A basic open set fixes `p` on a finite set `F` and
  avoids finitely many functions `f₁, …, f_k`, each avoided by `p`; the function equal to `p`
  on `F` and, off `F`, to a value in `{0, …, k}` other than every `f_j(i)` is bounded and lies
  in the basic set.
* `Avoid.isLeftKappaNarrow_bounded`: `H_I` is left `ω`-narrow for every `I`. Given a basic
  neighbourhood of `1` as above, for `n ∈ ℕ` and `u : F → ℤ` let `b` be `u` on `F` and, off `F`,
  a value in `{0, …, k(2n+1)}` outside `{s - f_j(i) : |s| ≤ n}`. Then `x - b` lies in the
  neighbourhood whenever `|x| ≤ n` and `x = u` on `F`, and there are countably many `b`.
* `Avoid.topPseudocharacter_bounded_le`: `ψ(H_I) ≤ ω`, since `{x}` is the intersection of the
  open sets `B(x + k)` over the constants `k ≠ 0`.
* `Avoid.two_pow_le_mk_bounded`: `#H_I ≥ 2^#I`, by indicator functions; for `I = Set ℕ` this
  exceeds `2^ℵ₀` (`Avoid.two_pow_aleph0_lt_mk_bounded`).
* `isQuasitopologicalGroup_subgroup`: a subgroup of a quasitopological group, with the subspace
  topology, is a quasitopological group.

The examples were proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by the
agents and by Lean. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Solutions.AvoidTopology

open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

/-- A subgroup of a quasitopological group, with the subspace topology, is a quasitopological
group. -/
theorem isQuasitopologicalGroup_subgroup {G : Type*} [Group G] [TopologicalSpace G]
    (h : IsQuasitopologicalGroup G) (H : Subgroup G) : IsQuasitopologicalGroup H :=
  ⟨⟨fun g => ((h.1.1 g).comp continuous_subtypeVal).subtype_mk fun x =>
        H.mul_mem g.property x.property,
      fun g => ((h.1.2 g).comp continuous_subtypeVal).subtype_mk fun x =>
        H.mul_mem x.property g.property⟩,
    (h.2.comp continuous_subtypeVal).subtype_mk fun x => H.inv_mem x.property⟩

/-- Every finite set of integers misses some `t` with `0 ≤ t ≤` its cardinality. -/
theorem exists_nonneg_notMem (T : Finset ℤ) : ∃ t : ℤ, 0 ≤ t ∧ t ≤ T.card ∧ t ∉ T := by
  obtain ⟨e, he, heT⟩ :=
    Finset.exists_mem_notMem_of_card_lt_card (s := T) (t := Finset.Icc (0 : ℤ) T.card)
      (by simp)
  exact ⟨e, (Finset.mem_Icc.1 he).1, (Finset.mem_Icc.1 he).2, heT⟩

namespace Avoid

variable {I : Type}

/-- The subgroup of bounded functions in `Avoid I`. -/
def bounded (I : Type) : Subgroup (Avoid I) where
  carrier := {x | ∃ n : ℕ, ∀ i, |x i| ≤ n}
  mul_mem' := by
    rintro x y ⟨m, hm⟩ ⟨n, hn⟩
    refine ⟨m + n, fun i => ?_⟩
    simp only [mul_apply, Nat.cast_add]
    exact (abs_add_le _ _).trans (add_le_add (hm i) (hn i))
  one_mem' := ⟨0, by simp only [one_apply, abs_zero, CharP.cast_eq_zero, Std.le_refl, implies_true]⟩
  inv_mem' := by
    rintro x ⟨n, hn⟩
    exact ⟨n, fun i => by simpa only [inv_apply, abs_neg] using hn i⟩

/-- The bounded functions are dense in `Avoid I`. -/
theorem dense_bounded : Dense (bounded I : Set (Avoid I)) := by
  classical
  refine dense_iff_inter_open.2 fun U hU ⟨p, hp⟩ => ?_
  obtain ⟨F, S, hpS, hFS⟩ := exists_basic (hU.mem_nhds hp)
  choose t ht0 htc htT using fun i => exists_nonneg_notMem (S.image fun f => f i)
  let b : Avoid I := mk fun i => if i ∈ F then p i else t i
  refine ⟨b, hFS b (fun i hi => by simp [b, hi]) (fun f hf i => ?_), ?_⟩
  · by_cases hi : i ∈ F
    · simpa [b, hi] using hpS f hf i
    · simp only [b, mk_apply, hi, ↓reduceIte]
      exact fun h => htT i (Finset.mem_image.2 ⟨f, hf, h.symm⟩)
  · refine ⟨F.sup (fun i => (p i).natAbs) + S.card, fun i => ?_⟩
    by_cases hi : i ∈ F
    · have h₁ : (p i).natAbs ≤ F.sup (fun i => (p i).natAbs) :=
        Finset.le_sup (f := fun i => (p i).natAbs) hi
      simp only [b, mk_apply, hi, ↓reduceIte, Nat.cast_add, Int.abs_eq_natAbs]
      omega
    · have h₁ := (Finset.card_image_le (s := S) (f := fun f => f i))
      have h₂ := htc i
      have h₃ := ht0 i
      simp only [b, mk_apply, hi, ↓reduceIte, Nat.cast_add, abs_of_nonneg h₃]
      omega

/-- The subgroup of bounded functions in `Avoid I` is left `ω`-narrow. -/
theorem isLeftKappaNarrow_bounded : IsLeftKappaNarrow (bounded I) ℵ₀ := by
  classical
  intro U hU h1
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hU
  obtain ⟨F, S, hS, hFS⟩ := exists_basic (hV.mem_nhds h1)
  choose t ht0 htc htT using fun (n : ℕ) (i : I) =>
    exists_nonneg_notMem ((Finset.Icc (-(n : ℤ)) n ×ˢ S).image fun q => q.1 - q.2 i)
  let b : ℕ × (F → ℤ) → Avoid I := fun q =>
    mk fun i => if h : i ∈ F then q.2 ⟨i, h⟩ else t q.1 i
  refine ⟨Subtype.val ⁻¹' range b,
    ((countable_range b).preimage Subtype.val_injective).le_aleph0, ?_⟩
  refine eq_univ_of_forall fun x => ?_
  obtain ⟨n, hn⟩ := x.property
  let u : F → ℤ := fun j => x.val j
  have hb : b (n, u) ∈ bounded I := by
    refine ⟨n + (2 * n + 1) * S.card, fun i => ?_⟩
    by_cases hi : i ∈ F
    · simp only [b, u, mk_apply, hi, ↓reduceDIte]
      exact (hn i).trans (by push_cast; nlinarith)
    · have h₁ := Finset.card_image_le (s := Finset.Icc (-(n : ℤ)) n ×ˢ S)
        (f := fun q => q.1 - q.2 i)
      have h₂ := htc n i
      have h₃ := ht0 n i
      simp only [b, mk_apply, hi, ↓reduceDIte, abs_of_nonneg h₃]
      rw [Finset.card_product, Int.card_Icc] at h₁
      have h₄ : (n + 1 - -(n : ℤ)).toNat = 2 * n + 1 := by omega
      rw [h₄] at h₁
      have hc : ((Finset.image (fun q => q.1 - q.2 i)
          (Finset.Icc (-(n : ℤ)) n ×ˢ S)).card : ℤ) ≤ (2 * n + 1) * S.card := by
        exact_mod_cast h₁
      push_cast
      linarith
  let g : bounded I := ⟨b (n, u), hb⟩
  refine mem_iUnion₂.2 ⟨g, ⟨(n, u), rfl⟩, g⁻¹ * x, ?_, mul_inv_cancel_left g x⟩
  change ((g⁻¹ * x : bounded I) : Avoid I) ∈ V
  refine hFS _ (fun i hi => ?_) (fun f hf i => ?_)
  · simp [g, b, u, hi]
  · by_cases hi : i ∈ F
    · simpa [g, b, u, hi] using hS f hf i
    · simp only [Subgroup.coe_mul, Subgroup.coe_inv, mul_apply, inv_apply, g, b, mk_apply, hi,
        ↓reduceDIte]
      intro h
      refine htT n i (Finset.mem_image.2 ⟨(x.val i, f), Finset.mem_product.2
        ⟨Finset.mem_Icc.2 (abs_le.1 (hn i)), hf⟩, ?_⟩)
      simp only
      omega

/-- The bounded subgroup of `Avoid I` has countable pseudocharacter. -/
theorem topPseudocharacter_bounded_le : topPseudocharacter (bounded I) ≤ ℵ₀ := by
  refine ciSup_le' fun x => ?_
  let 𝒰 : Set (Set (bounded I)) :=
    range fun k : {k : ℤ // k ≠ 0} => Subtype.val ⁻¹' bset (coords x.val + fun _ => k.val)
  refine (csInf_le' (s := {κ : Cardinal | ∃ 𝒰 : Set (Set (bounded I)),
    (∀ U ∈ 𝒰, IsOpen U) ∧ ⋂₀ 𝒰 = {x} ∧ #𝒰 = κ}) ⟨𝒰, ?_, ?_, rfl⟩).trans
    (mk_range_le.trans Cardinal.mk_le_aleph0)
  · rintro _ ⟨k, rfl⟩
    exact (isOpen_bset _).preimage continuous_subtypeVal
  · ext y
    simp only [𝒰, sInter_range, mem_iInter, mem_preimage, bset, mem_ofPred_eq, Pi.add_apply,
      coords_apply, mem_singleton_iff]
    refine ⟨fun h => Subtype.ext (ext fun i => ?_), ?_⟩
    · by_contra hne
      exact h ⟨y.val i - x.val i, sub_ne_zero.2 hne⟩ i (by ring)
    · rintro rfl k i
      have := k.property
      omega

/-- The bounded subgroup of `Avoid I` has at least `2 ^ #I` elements. -/
theorem two_pow_le_mk_bounded : (2 : Cardinal) ^ #I ≤ #(bounded I) := by
  classical
  rw [← Cardinal.mk_set]
  refine mk_le_of_injective (f := fun s : Set I =>
    (⟨mk fun i => if i ∈ s then 1 else 0,
      ⟨1, fun i => by simp only [mk_apply]; split_ifs <;> simp⟩⟩ : bounded I)) ?_
  intro s s' h
  ext i
  have := congrArg (fun g : bounded I => g.val i) h
  simp only [mk_apply] at this
  split_ifs at this with h₁ h₂ h₂ <;> simp_all

/-- For `I = Set ℕ` the bounded subgroup has more than `2 ^ ℵ₀` elements. -/
theorem two_pow_aleph0_lt_mk_bounded : (2 : Cardinal) ^ ℵ₀ < #(bounded (Set ℕ)) := by
  refine (cantor _).trans_le ?_
  have h := two_pow_le_mk_bounded (I := Set ℕ)
  rwa [Cardinal.mk_set, Cardinal.mk_nat] at h

end Avoid

end TopologyByExample.OpenProblems.Solutions.AvoidTopology

end
end _Consolidated_011

-- Source: TbeOp1504.lean
section _Consolidated_012

/-!
# A narrow regular `T₁` paratopological group of countable pseudocharacter and size above `2^ℵ₀`

We disprove `ArhangelskiiTkachenkoGroups1.At523KappaNarrowRegularParaPseudocharCardBound`,
the regular `T₁` case of Open Problem 5.2.3 of A. V. Arhangel'skii and M. Tkachenko,
*Topological Groups and Related Structures* (2008), p. 302 (the book was not read; the
statement is taken from the catalogue).

Take `τ = ℵ₀` and let `G` be the group of bounded functions `Set ℕ → ℤ` with the cone
topology. It is a regular `T₁` (hence Hausdorff) paratopological group, it is left
`ℵ₀`-narrow and has countable pseudocharacter, but its cardinality exceeds `2^ℵ₀`, since the
indicator functions of subsets of `Set ℕ` are bounded and pairwise distinct. The group is
abelian, so it is also narrow with respect to right translates.

The examples were proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by the
agents and by Lean. The topology is the cone topology of T. Banakh and A. Ravsky, *On the
submetrizability number and i-weight of quasi-uniform spaces and paratopological groups*,
Topology Proc. 47 (2016), 221–259 (arXiv:1503.04278, §7.1, read), restricted here to bounded
functions. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Cardinal
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
open TopologyByExample.OpenProblems.Solutions.BoundedCone

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1504

/-- The answer to Open Problem 5.2.3 of Arhangel'skii--Tkachenko (regular `T₁` case) is
negative. -/
theorem disproved : ¬ At523KappaNarrowRegularParaPseudocharCardBound := fun h =>
  (Cone.two_pow_aleph0_lt_mk_bdd).not_ge <|
    h ℵ₀ (Cone.bdd (Set ℕ)) le_rfl Cone.bdd_isParatopologicalGroup inferInstance inferInstance
      Cone.bdd_isLeftKappaNarrow Cone.bdd_topPseudocharacter_le

end TopologyByExample.OpenProblems.Solutions.TbeOp1504

end
end _Consolidated_012

-- Source: TbeOp1929.lean
section _Consolidated_013

/-!
# A narrow Hausdorff paratopological group of countable pseudocharacter and size above `2^ℵ₀`

We disprove `ArhangelskiiTkachenkoGroups1.At523KappaNarrowHausdorffParaPseudocharCardBound`,
the Hausdorff case of Open Problem 5.2.3 of A. V. Arhangel'skii and M. Tkachenko,
*Topological Groups and Related Structures* (2008), p. 302 (the book was not read; the
statement is taken from the catalogue).

Take `τ = ℵ₀` and let `G` be the group of bounded functions `Set ℕ → ℤ` with the cone
topology. It is a regular `T₁` (hence Hausdorff) paratopological group, it is left
`ℵ₀`-narrow and has countable pseudocharacter, but its cardinality exceeds `2^ℵ₀`, since the
indicator functions of subsets of `Set ℕ` are bounded and pairwise distinct. The group is
abelian, so it is also narrow with respect to right translates.

The examples were proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by the
agents and by Lean. The topology is the cone topology of T. Banakh and A. Ravsky, *On the
submetrizability number and i-weight of quasi-uniform spaces and paratopological groups*,
Topology Proc. 47 (2016), 221–259 (arXiv:1503.04278, §7.1, read), restricted here to bounded
functions. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Cardinal
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
open TopologyByExample.OpenProblems.Solutions.BoundedCone

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1929

/-- The answer to Open Problem 5.2.3 of Arhangel'skii--Tkachenko (Hausdorff case) is
negative. -/
theorem disproved : ¬ At523KappaNarrowHausdorffParaPseudocharCardBound := fun h =>
  (Cone.two_pow_aleph0_lt_mk_bdd).not_ge <|
    h ℵ₀ (Cone.bdd (Set ℕ)) le_rfl Cone.bdd_isParatopologicalGroup inferInstance
      Cone.bdd_isLeftKappaNarrow Cone.bdd_topPseudocharacter_le

end TopologyByExample.OpenProblems.Solutions.TbeOp1929

end
end _Consolidated_013

-- Source: TbeOp1914.lean
section _Consolidated_014

/-!
# TBE-OP-1914: Locally Dieudonné-complete topological groups are Dieudonné-complete

We prove `ArhangelskiiTkachenkoGroups1.At322LocallyDieudonneCompleteGroupDieudonneComplete`,
Open Problem 3.2.2 of Arhangel'skii and Tkachenko (*Topological Groups and Related Structures*,
2008, p. 151): every locally Dieudonné-complete Hausdorff topological group is Dieudonné-complete.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1914

open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.DieudonneComplete

/-- **TBE-OP-1914** holds: every locally Dieudonné-complete Hausdorff topological group is
Dieudonné-complete. -/
theorem proved :
    ArhangelskiiTkachenkoGroups1.At322LocallyDieudonneCompleteGroupDieudonneComplete := by
  intro G _ _ hG hT2 hloc
  have hCR : CompletelyRegularSpace G :=
    CompletelyRegularSpace.of_exists_uniformSpace ⟨IsTopologicalGroup.rightUniformSpace G, rfl⟩
  have hT35 : T35Space G := ⟨⟩
  obtain ⟨U, hUo, h1U, _, u₀, hu₀, hComp₀⟩ := hloc (1 : G)
  exact ⟨hT35, fineUniformSpace G, toTopologicalSpace_fineUniformSpace G,
    completeSpace_fineUniformSpace_of_locally_dieudonne_group G ⟨U, hUo, h1U, u₀, hu₀, hComp₀⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1914

end
end _Consolidated_014

-- Source: TbeOp2343.lean
section _Consolidated_015

/-!
# TBE-OP-2343: no non-discrete Lindelöf `P`-group is maximal among crowded topologies

We disprove
`ArhangelskiiTkachenkoGroups1.At445NonDiscreteLindelofPGroupMaximalNoIsolatedStrongerTopology`,
the "all topologies" reading of Open Problem 4.4.5 of Arhangel'skii and Tkachenko, *Topological
Groups and Related Structures* (2008), p. 254: there is no non-discrete Hausdorff Lindelöf
`P`-group `G` such that every strictly finer topology on `G` has an isolated point. (The reading
for strictly finer *group* topologies is a separate catalogue entry and is not addressed here.)

The argument has two steps.

* `exists_isOpen_not_isOpen_closure`: a non-discrete `T₁` Lindelöf `P`-group is not extremally
  disconnected. In the book this follows from Proposition 6.2.1 and Corollary 6.2.9 (or 6.2.7),
  proved there through Ulam-measurable cardinals. We give a direct argument instead. In a
  non-discrete `P`-group every open subgroup contains a strictly smaller one, so by transfinite
  recursion on `ω₁` there are open subgroups `L α` with `L α` strictly inside
  `D α = ⋂ β < α, L β` (open, as a countable intersection). The sets `Q α = D α \ L α` are
  nonempty, open and pairwise disjoint, they cover the complement of `K = ⋂ α, L α`, and they are
  invariant under right multiplication by `K`. By the Lindelöf property, an open set containing
  `K` contains all but countably many `Q α`. Splitting `ω₁` into two uncountable sets `A`, `Aᶜ`
  and putting `U = ⋃ α ∈ A, Q α`, the identity lies in the closure of `U`, and if that closure
  were open it would contain some `Q α` with `α ∉ A`, which is disjoint from `U`.
* `exists_lt_forall_not_isOpen_singleton`: if `U` is open and `closure U` is not open in a space
  without isolated points, then adding `closure U` as an open set gives a strictly finer topology
  without isolated points (the classical argument behind Hewitt's maximal spaces).

The overall route was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by the
agents and by Lean; the printed wording of the problem was checked against the book.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Filter Topology Cardinal
open scoped Pointwise

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2343

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
open TopologyByExample.DowkerAlephTwo (Omega1 countable_Iio_omega1 mk_omega1)

section PSpace

variable {X : Type*} [TopologicalSpace X]

/-- In a `P`-space, the intersection of a countable family of open sets is open. -/
theorem isOpen_biInter_of_isPSpace (hP : IsPSpace X) {ι : Type*} {s : Set ι} (hs : s.Countable)
    {f : ι → Set X} (hf : ∀ i ∈ s, IsOpen (f i)) : IsOpen (⋂ i ∈ s, f i) := by
  rcases s.eq_empty_or_nonempty with rfl | hne
  · simp only [mem_empty_iff_false, iInter_of_empty, iInter_univ, isOpen_univ]
  obtain ⟨e, rfl⟩ := hs.exists_eq_range hne
  rw [biInter_range]
  exact hP _ fun n ↦ hf _ (mem_range_self n)

end PSpace

section Group

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- In a `P`-group, every neighbourhood of the identity contains an open subgroup. -/
theorem exists_openSubgroup_subset (hP : IsPSpace G) {V : Set G} (hV : V ∈ 𝓝 (1 : G)) :
    ∃ L : Subgroup G, IsOpen (L : Set G) ∧ (L : Set G) ⊆ V := by
  have key : ∀ W : {W : Set G // W ∈ 𝓝 (1 : G)}, ∃ O : {W : Set G // W ∈ 𝓝 (1 : G)},
      IsOpen O.val ∧ (∀ x ∈ O.val, x⁻¹ ∈ O.val) ∧ ∀ x ∈ O.val, ∀ y ∈ O.val, x * y ∈ W.val := by
    rintro ⟨W, hW⟩
    obtain ⟨V₁, hV₁, hmul⟩ := exists_nhds_one_split hW
    obtain ⟨O, hOV, hOo, hO1⟩ := mem_nhds_iff.1 hV₁
    refine ⟨⟨O ∩ O⁻¹, inter_mem (hOo.mem_nhds hO1) (inv_mem_nhds_one G (hOo.mem_nhds hO1))⟩,
      hOo.inter hOo.inv, ?_, ?_⟩
    · rintro x ⟨hx, hx'⟩
      exact ⟨hx', by simpa only [Set.mem_inv, inv_inv] using hx⟩
    · rintro x ⟨hx, -⟩ y ⟨hy, -⟩
      exact hmul x (hOV hx) y (hOV hy)
  choose nx hnx using key
  let W : ℕ → {W : Set G // W ∈ 𝓝 (1 : G)} := fun n ↦ Nat.rec ⟨V, hV⟩ (fun _ w ↦ nx w) n
  have hW : ∀ n, W (n + 1) = nx (W n) := fun n ↦ rfl
  refine ⟨{ carrier := ⋂ n, (W (n + 1)).val
            one_mem' := mem_iInter.2 fun n ↦ mem_of_mem_nhds (W (n + 1)).property
            mul_mem' := ?_
            inv_mem' := ?_ }, ?_, ?_⟩
  · intro x y hx hy
    refine mem_iInter.2 fun n ↦ ?_
    have hx' := mem_iInter.1 hx (n + 1)
    have hy' := mem_iInter.1 hy (n + 1)
    rw [hW (n + 1)] at hx' hy'
    exact (hnx (W (n + 1))).2.2 x hx' y hy'
  · intro x hx
    refine mem_iInter.2 fun n ↦ ?_
    have hx' := mem_iInter.1 hx n
    rw [hW n] at hx' ⊢
    exact (hnx (W n)).2.1 x hx'
  · change IsOpen (⋂ n, (W (n + 1)).val)
    exact hP _ fun n ↦ by rw [hW n]; exact (hnx (W n)).1
  · intro x hx
    have hx' : x ∈ (nx (W 0)).val := by rw [← hW 0]; exact mem_iInter.1 hx 0
    have h1 : (1 : G) ∈ (nx (W 0)).val := mem_of_mem_nhds (nx (W 0)).property
    have h2 := (hnx (W 0)).2.2 x hx' 1 h1
    rw [mul_one] at h2
    exact h2

/-- In a non-discrete `T₁` `P`-group, every open subgroup contains a strictly smaller open
subgroup. -/
theorem exists_openSubgroup_lt [T1Space G] (hP : IsPSpace G) (hnd : ¬ DiscreteTopology G)
    (N : Subgroup G) (hN : IsOpen (N : Set G)) :
    ∃ L : Subgroup G, IsOpen (L : Set G) ∧ L < N := by
  have hx : ∃ x ∈ N, x ≠ 1 := by
    by_contra h
    push Not at h
    apply hnd
    apply discreteTopology_of_isOpen_singleton_one
    convert hN using 1
    ext x
    simp only [mem_singleton_iff, SetLike.mem_coe]
    exact ⟨fun hx ↦ hx ▸ N.one_mem, h x⟩
  obtain ⟨x, hxN, hx1⟩ := hx
  obtain ⟨L, hLo, hLV⟩ := exists_openSubgroup_subset hP
    ((isOpen_compl_singleton (x := x)).mem_nhds (by simpa using hx1.symm))
  refine ⟨L ⊓ N, hLo.inter hN, lt_of_le_of_ne inf_le_right fun h ↦ ?_⟩
  have hxLN : x ∈ L ⊓ N := by rw [h]; exact hxN
  exact hLV hxLN.1 rfl

/-- An uncountable subset and an uncountable complement in `ω₁`. -/
theorem exists_split_omega1 : ∃ A : Set Omega1, ¬ A.Countable ∧ ¬ Aᶜ.Countable := by
  have huncount : ¬ (univ : Set Omega1).Countable := by
    intro h
    have : Countable Omega1 := countable_univ_iff.1 h
    have h1 : #Omega1 ≤ ℵ₀ := Cardinal.mk_le_aleph0
    rw [mk_omega1] at h1
    exact absurd h1 (not_le.2 aleph0_lt_aleph_one)
  have hinf : ℵ₀ ≤ #Omega1 := by rw [mk_omega1]; exact aleph0_lt_aleph_one.le
  obtain ⟨e⟩ : Nonempty (Omega1 ⊕ Omega1 ≃ Omega1) :=
    Cardinal.eq.1 ((Cardinal.add_def _ _).symm.trans (add_eq_self hinf))
  refine ⟨range (e ∘ Sum.inl), fun h ↦ huncount ?_, fun h ↦ huncount ?_⟩
  · simpa only [preimage_range] using h.preimage (e.injective.comp Sum.inl_injective)
  · have h2 : range (e ∘ Sum.inr) ⊆ (range (e ∘ Sum.inl))ᶜ := by
      rintro _ ⟨b, rfl⟩ ⟨a, ha⟩
      exact Sum.inl_ne_inr (e.injective ha)
    simpa only [preimage_range] using (h.mono h2).preimage (e.injective.comp Sum.inr_injective)

/-- A non-discrete `T₁` Lindelöf `P`-group is not extremally disconnected: some open set has a
closure that is not open. -/
theorem exists_isOpen_not_isOpen_closure [T1Space G] [LindelofSpace G] (hP : IsPSpace G)
    (hnd : ¬ DiscreteTopology G) : ∃ U : Set G, IsOpen U ∧ ¬ IsOpen (closure U) := by
  classical
  let step : Subgroup G → Subgroup G := fun N ↦
    if h : IsOpen (N : Set G) then (exists_openSubgroup_lt hP hnd N h).choose else ⊤
  have step_open : ∀ N : Subgroup G, IsOpen (step N : Set G) := by
    intro N
    by_cases h : IsOpen (N : Set G)
    · simp only [step, h, ↓reduceDIte]
      exact (exists_openSubgroup_lt hP hnd N h).choose_spec.1
    · simp only [step, h, ↓reduceDIte, Subgroup.coe_top]
      exact isOpen_univ
  have step_lt : ∀ N : Subgroup G, IsOpen (N : Set G) → step N < N := by
    intro N h
    simp only [step, h, ↓reduceDIte]
    exact (exists_openSubgroup_lt hP hnd N h).choose_spec.2
  let seq : Omega1 → Subgroup G :=
    wellFounded_lt.fix fun α rec ↦ step (⨅ (β : Omega1) (h : β < α), rec β h)
  have seq_eq : ∀ α, seq α = step (⨅ (β : Omega1) (_ : β < α), seq β) :=
    fun α ↦ wellFounded_lt.fix_eq _ α
  have seq_open : ∀ α, IsOpen (seq α : Set G) := fun α ↦ by rw [seq_eq α]; exact step_open _
  let D : Omega1 → Subgroup G := fun α ↦ ⨅ (β : Omega1) (_ : β < α), seq β
  have mem_D : ∀ α x, x ∈ D α ↔ ∀ β < α, x ∈ seq β := by
    intro α x
    simp only [Subgroup.mem_iInf, D]
  have D_open : ∀ α, IsOpen (D α : Set G) := by
    intro α
    have hD : (D α : Set G) = ⋂ β ∈ Iio α, (seq β : Set G) := by
      ext x
      simp only [SetLike.mem_coe, mem_D, mem_iInter, mem_Iio]
    rw [hD]
    exact isOpen_biInter_of_isPSpace hP (countable_Iio_omega1 α) fun β _ ↦ seq_open β
  have seq_lt : ∀ α, seq α < D α := fun α ↦ by rw [seq_eq α]; exact step_lt _ (D_open α)
  let Q : Omega1 → Set G := fun α ↦ (D α : Set G) \ seq α
  have Q_nonempty : ∀ α, (Q α).Nonempty := by
    intro α
    obtain ⟨-, x, hx, hx'⟩ := lt_iff_le_and_exists_mem_notMem.1 (seq_lt α)
    exact ⟨x, hx, hx'⟩
  have Q_open : ∀ α, IsOpen (Q α) := fun α ↦
    (D_open α).sdiff (Subgroup.isClosed_of_isOpen _ (seq_open α))
  have Q_disj : ∀ {α γ}, α ≠ γ → Disjoint (Q α) (Q γ) := by
    have key : ∀ {α γ}, α < γ → Disjoint (Q α) (Q γ) := by
      intro α γ hαγ
      refine disjoint_left.2 fun x hxα hxγ ↦ hxα.2 ?_
      exact (mem_D γ x).1 hxγ.1 α hαγ
    intro α γ hne
    rcases hne.lt_or_gt with h | h
    · exact key h
    · exact (key h).symm
  let K : Set G := ⋂ α, (seq α : Set G)
  have K_mem : ∀ {k}, k ∈ K → ∀ α, k ∈ seq α := fun hk α ↦ mem_iInter.1 hk α
  have cover : ∀ x ∉ K, ∃ α, x ∈ Q α := by
    intro x hx
    have hex : ∃ α, x ∉ seq α := by
      by_contra h
      push Not at h
      exact hx (mem_iInter.2 h)
    let α₀ := wellFounded_lt.min {α | x ∉ seq α} hex
    refine ⟨α₀, (mem_D α₀ x).2 fun β hβ ↦ ?_, wellFounded_lt.min_mem {α | x ∉ seq α} hex⟩
    by_contra h
    exact wellFounded_lt.not_lt_min {α | x ∉ seq α} h hβ
  have Q_sat : ∀ {α x k}, x ∈ Q α → k ∈ K → x * k ∈ Q α := by
    intro α x k hx hk
    refine ⟨(mem_D α _).2 fun β hβ ↦ (seq β).mul_mem ((mem_D α x).1 hx.1 β hβ) (K_mem hk β),
      fun h ↦ hx.2 ?_⟩
    simpa only [SetLike.mem_coe,
        mul_inv_cancel_right] using (seq α).mul_mem h ((seq α).inv_mem (K_mem hk α))
  have K_inv : ∀ {k}, k ∈ K → k⁻¹ ∈ K := fun hk ↦ mem_iInter.2 fun α ↦ (seq α).inv_mem (K_mem hk α)
  -- An open set containing `K` contains all but countably many of the `Q α`.
  have hbad : ∀ O : Set G, IsOpen O → K ⊆ O → {α | ¬ Q α ⊆ O}.Countable := by
    intro O hO hKO
    obtain ⟨r, hr, hcov⟩ := isLindelof_univ.elim_countable_subcover
      (fun i : Option Omega1 ↦ i.elim O Q) (by rintro (_ | α); exacts [hO, Q_open α]) (by
        intro x _
        by_cases hx : x ∈ K
        · exact mem_iUnion.2 ⟨none, hKO hx⟩
        · obtain ⟨α, hα⟩ := cover x hx
          exact mem_iUnion.2 ⟨some α, hα⟩)
    refine (hr.preimage (Option.some_injective _)).mono ?_
    intro α hα
    obtain ⟨x, hxQ, hxO⟩ := not_subset.1 hα
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (hcov (mem_univ x))
    rcases i with _ | β
    · exact absurd hxi hxO
    · have hβ : β = α := by
        by_contra hne
        exact disjoint_left.1 (Q_disj hne) hxi hxQ
      subst hβ
      exact hi
  have exists_good : ∀ (S : Set Omega1), ¬ S.Countable → ∀ O : Set G, IsOpen O → K ⊆ O →
      ∃ α ∈ S, Q α ⊆ O := by
    intro S hS O hO hKO
    by_contra h
    push Not at h
    exact hS ((hbad O hO hKO).mono fun α hα ↦ h α hα)
  obtain ⟨A, hA, hAc⟩ := exists_split_omega1
  refine ⟨⋃ α ∈ A, Q α, isOpen_biUnion fun α _ ↦ Q_open α, fun hcl ↦ ?_⟩
  set U := ⋃ α ∈ A, Q α with hU
  have U_sat : ∀ {x k}, x ∈ U → k ∈ K → x * k ∈ U := by
    intro x k hx hk
    obtain ⟨α, hα, hxα⟩ := mem_iUnion₂.1 hx
    exact mem_iUnion₂.2 ⟨α, hα, Q_sat hxα hk⟩
  have one_mem : (1 : G) ∈ closure U := by
    rw [mem_closure_iff]
    intro W hWo hW1
    obtain ⟨α, hαA, hαW⟩ := exists_good A hA (W * K) hWo.mul_right
      (fun k hk ↦ ⟨1, hW1, k, hk, one_mul k⟩)
    obtain ⟨y, hy⟩ := Q_nonempty α
    obtain ⟨w, hw, k, hk, rfl⟩ := hαW hy
    refine ⟨w, hw, ?_⟩
    have := U_sat (mem_iUnion₂.2 ⟨α, hαA, hy⟩) (K_inv hk)
    simpa only [mul_inv_cancel_right] using this
  have K_sub : K ⊆ closure U := by
    intro k hk
    have := map_mem_closure (continuous_id.mul continuous_const) one_mem fun x hx ↦ U_sat hx hk
    simpa only [Pi.mul_apply, id_eq, one_mul] using this
  obtain ⟨α, hαA, hαU⟩ := exists_good Aᶜ hAc (closure U) hcl K_sub
  obtain ⟨y, hy⟩ := Q_nonempty α
  obtain ⟨z, hzQ, hzU⟩ := mem_closure_iff.1 (hαU hy) (Q α) (Q_open α) hy
  obtain ⟨β, hβA, hzβ⟩ := mem_iUnion₂.1 hzU
  have hne : α ≠ β := fun h ↦ hαA (h ▸ hβA)
  exact disjoint_left.1 (Q_disj hne) hzQ hzβ

end Group

/-- If `U` is open and `closure U` is not open in a space without isolated points, then the
topology obtained by adding `closure U` as an open set is strictly finer and still has no
isolated points. -/
theorem exists_lt_forall_not_isOpen_singleton {X : Type*} [t : TopologicalSpace X]
    (hiso : ∀ x : X, ¬ IsOpen ({x} : Set X)) {U : Set X} (hUo : IsOpen U)
    (hU : ¬ IsOpen (closure U)) :
    ∃ t' : TopologicalSpace X, t' < t ∧ ∀ x : X, ¬ IsOpen[t'] {x} := by
  refine ⟨t ⊓ TopologicalSpace.generateFrom {closure U}, lt_of_le_of_ne inf_le_left ?_, ?_⟩
  · intro h
    apply hU
    have hF : IsOpen[t ⊓ TopologicalSpace.generateFrom {closure U}] (closure U) :=
      TopologicalSpace.le_def.1 inf_le_right _
        (TopologicalSpace.isOpen_generateFrom_of_mem rfl)
    rw [h] at hF
    exact hF
  · intro x hx
    have hmem := @IsOpen.mem_nhds X (t ⊓ TopologicalSpace.generateFrom {closure U}) x {x} hx rfl
    rw [nhds_inf] at hmem
    apply hiso x
    by_cases hxF : x ∈ closure U
    · have hle : 𝓟 (closure U) ≤ @nhds X (TopologicalSpace.generateFrom {closure U}) x := by
        rw [TopologicalSpace.nhds_generateFrom]
        refine le_iInf₂ fun s hs ↦ ?_
        rw [mem_singleton_iff.1 hs.2]
      have h1 := inf_le_inf_left _ hle hmem
      rw [mem_inf_principal] at h1
      obtain ⟨A, hAsub, hAo, hxA⟩ := mem_nhds_iff.1 h1
      obtain ⟨y, hyA, hyU⟩ := mem_closure_iff.1 hxF A hAo hxA
      have hy : y = x := hAsub hyA (subset_closure hyU)
      have hAU : A ∩ U = {x} := by
        refine Subset.antisymm (fun z hz ↦ hAsub hz.1 (subset_closure hz.2)) ?_
        rintro z rfl
        exact ⟨hxA, hy ▸ hyU⟩
      rw [← hAU]
      exact hAo.inter hUo
    · have hle : (⊤ : Filter X) ≤ @nhds X (TopologicalSpace.generateFrom {closure U}) x := by
        rw [TopologicalSpace.nhds_generateFrom]
        refine le_iInf₂ fun s hs ↦ ?_
        exact absurd (mem_singleton_iff.1 hs.2 ▸ hs.1) hxF
      have h1 := inf_le_inf_left _ hle hmem
      rw [inf_top_eq] at h1
      exact isOpen_iff_mem_nhds.2 fun y hy ↦ (mem_singleton_iff.1 hy) ▸ h1

/-- **TBE-OP-2343** (Arhangel'skii–Tkachenko, Open Problem 4.4.5, all topologies): there is no
non-discrete Hausdorff Lindelöf `P`-group such that every strictly finer topology has an isolated
point. -/
theorem disproved : ¬ At445NonDiscreteLindelofPGroupMaximalNoIsolatedStrongerTopology := by
  rintro ⟨G, _, t, htg, ht2, hnd, hlin, hP, hmax⟩
  have hiso : ∀ x : G, ¬ IsOpen ({x} : Set G) := by
    intro x hx
    apply hnd
    apply discreteTopology_of_isOpen_singleton_one
    have h := (continuous_const_mul x).isOpen_preimage _ hx
    convert h using 1
    ext y
    simp only [mem_singleton_iff, preimage_mul_left_singleton, inv_mul_cancel]
  obtain ⟨U, hUo, hU⟩ := exists_isOpen_not_isOpen_closure hP hnd
  obtain ⟨t', hlt, ht'⟩ := exists_lt_forall_not_isOpen_singleton hiso hUo hU
  obtain ⟨x, hx⟩ := hmax t' hlt
  exact ht' x hx

end TopologyByExample.OpenProblems.Solutions.TbeOp2343

end
end
end _Consolidated_015

-- Source: TbeOp2787.lean
section _Consolidated_016

/-!
# TBE-OP-2787: a compact set in a regular group generating a non-ccc subsemigroup

We disprove `ArhangelskiiTkachenkoGroups1.At535CompactGeneratedSubsemigroupRegularParaCcc`
(Open Problem 5.3.5 of Arhangel'skii and Tkachenko, *Topological Groups and Related Structures*,
regular case): the subsemigroup generated by a compact subset of a regular `T₁` paratopological
group need not have countable cellularity, even in a topological group.

M. Tkachenko and A. Tomita (Topology Appl. 192 (2015), 188–197, Example 3.1) answered the
problem in the negative, even for topological groups, with the free abelian topological group over
the one-point compactification of an uncountable discrete space; this is recorded in M.
Tkachenko's report (Questions Answers Gen. Topology 37 (2019), item 34), which we read. Their
paper itself we know only through a summary prepared by OpenAI's Codex. The witness here is our
own: the concrete group `ℤ × ℤ^ℝ` of `CompactSemigroup`, with a degree (coefficient-sum) argument
of the same kind as theirs; see that file.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2787

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
open TopologyByExample.FreeGroups.CompactSemigroup

/-- The subsemigroup generated by a compact subset of a regular `T₁` paratopological group need
not have countable cellularity. -/
theorem disproved : ¬ At535CompactGeneratedSubsemigroupRegularParaCcc := fun h =>
  (h G F isParatopologicalGroup_G inferInstance inferInstance isCompact_F).not_gt
    aleph0_lt_topCellularity

end TopologyByExample.OpenProblems.Solutions.TbeOp2787

end
end _Consolidated_016

-- Source: TbeOp3233.lean
section _Consolidated_017

/-!
# TBE-OP-3233: a compact set in a Hausdorff group generating a non-ccc subsemigroup

We disprove `ArhangelskiiTkachenkoGroups1.At535CompactGeneratedSubsemigroupHausdorffParaCcc`
(Open Problem 5.3.5 of Arhangel'skii and Tkachenko, *Topological Groups and Related Structures*,
Hausdorff case): the subsemigroup generated by a compact subset of a Hausdorff paratopological
group need not have countable cellularity, even in a topological group.

M. Tkachenko and A. Tomita (Topology Appl. 192 (2015), 188–197, Example 3.1) answered the
problem in the negative, even for topological groups, with the free abelian topological group over
the one-point compactification of an uncountable discrete space; this is recorded in M.
Tkachenko's report (Questions Answers Gen. Topology 37 (2019), item 34), which we read. Their
paper itself we know only through a summary prepared by OpenAI's Codex. The witness here is our
own: the concrete group `ℤ × ℤ^ℝ` of `CompactSemigroup`, with a degree (coefficient-sum) argument
of the same kind as theirs; see that file.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3233

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
open TopologyByExample.FreeGroups.CompactSemigroup

/-- The subsemigroup generated by a compact subset of a Hausdorff paratopological group need not
have countable cellularity. -/
theorem disproved : ¬ At535CompactGeneratedSubsemigroupHausdorffParaCcc := fun h =>
  (h G F isParatopologicalGroup_G inferInstance isCompact_F).not_gt aleph0_lt_topCellularity

end TopologyByExample.OpenProblems.Solutions.TbeOp3233

end
end _Consolidated_017

-- Source: TbeOp1506.lean
section _Consolidated_018

/-!
# TBE-OP-1506: subgroups of a `Σ`-product of copies of `ℤ` have countable cellularity

We prove `ArhangelskiiTkachenkoGroups1.At547SigmaProductDiscreteIntSubgroupsCcc` (Open Problem
5.4.7 of Arhangel'skii and Tkachenko, *Topological Groups and Related Structures*): every subgroup
`H` of the `Σ`-product of copies of the discrete group `ℤ` (the elements of `ℤ ^ I` with countable
support, with the product topology) has countable cellularity. The printed wording of the problem
was checked against the book. The book proves the corresponding statement for `σ`-products of
second-countable groups (Exercise 5.4.b) and records a subgroup of the full product `ℤ ^ 𝔠` of
cellularity `𝔠` (Problem 5.4.D, due to Uspenskij). For the question as printed the answer is
elementary: a `Δ`-system argument.

## Proof

Suppose `H` has an uncountable family of pairwise disjoint nonempty open sets `U`. Choose `x_U ∈ U`
and a finite set `F_U` of coordinates such that every element of `H` that agrees with `x_U` on
`F_U` lies in `U`. Passing to an uncountable subfamily, the `F_U` form a `Δ`-system with root `R`
(`TopologyByExample.Morita.exists_deltaSystem`) and all `x_U` agree on `R`.

Fix one member `U = i` of the subfamily. For each of the countably many patterns `t : F_i → ℤ`
that some element of `H` realises, choose such an element `h_t`. The supports of the `h_t` are
countable, so their union `S` is countable. As the sets `F_U \ R` are pairwise disjoint, some
`j ≠ i` in the subfamily has `F_j \ R` disjoint from `S`. Let `h` be the chosen element realising
the pattern of `x_i - x_j` on `F_i`; it vanishes on `R` and off `S`. Then `x_j + h ∈ H` agrees with
`x_i` on `F_i` and with `x_j` on `F_j`, so it lies in both `i` and `j`, a contradiction.

The countability of supports is used only to make `S` countable. The argument works for any
countable group in place of `ℤ`, with any topology on it (`countable_of_pairwiseDisjoint`).

The proof route was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by the
agents and by Lean. No published source recording this answer was found; it is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1506

open Set Cardinal TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

variable {I Z : Type} [TopologicalSpace Z]

/-- An open set of a subspace of `Z ^ I` contains, with each of its points `x`, all points of the
subspace that agree with `x` on some finite set of coordinates. -/
theorem exists_finset_of_isOpen {A : Set (I → Z)} {U : Set A}
    (hU : IsOpen U) {x : A} (hx : x ∈ U) :
    ∃ F : Finset I, ∀ y : A, (∀ k ∈ F, y.val k = x.val k) → y ∈ U := by
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hU
  obtain ⟨F, u, hu, hsub⟩ := isOpen_pi_iff.1 hV _ hx
  refine ⟨F, fun y hy ↦ hsub fun k hk ↦ ?_⟩
  change y.val k ∈ u k
  rw [hy k hk]
  exact (hu k hk).2

/-- In a subgroup of `Z ^ I`, with `Z` a countable group carrying any topology (the discrete one
being the finest), whose elements have countable support, every family of pairwise disjoint
nonempty open sets is countable. -/
theorem countable_of_pairwiseDisjoint [AddCommGroup Z] [Countable Z]
    (H : AddSubgroup (I → Z)) (hH : ∀ f ∈ H, {i : I | f i ≠ 0}.Countable)
    (𝒰 : Set (Set ↥(H : Set (I → Z))))
    (h𝒰 : ∀ U ∈ 𝒰, IsOpen U ∧ U.Nonempty) (hdisj : 𝒰.PairwiseDisjoint id) : 𝒰.Countable := by
  classical
  by_contra hc
  -- a point and a finite support of a basic neighbourhood in each member
  have hx : ∀ U : Set ↥(H : Set (I → Z)), ∃ x : ↥(H : Set (I → Z)), ∃ F : Finset I, U ∈ 𝒰 →
      x ∈ U ∧ ∀ y : ↥(H : Set (I → Z)), (∀ k ∈ F, y.val k = x.val k) → y ∈ U := by
    intro U
    by_cases hU : U ∈ 𝒰
    · obtain ⟨x, hxU⟩ := (h𝒰 U hU).2
      obtain ⟨F, hF⟩ := exists_finset_of_isOpen (h𝒰 U hU).1 hxU
      exact ⟨x, F, fun _ ↦ ⟨hxU, hF⟩⟩
    · exact ⟨0, ∅, fun h ↦ (hU h).elim⟩
  choose x F hxF using hx
  -- a `Δ`-system
  have h𝒰1 : ℵ_ 1 ≤ #𝒰 := by
    rw [← succ_aleph0]
    exact Order.succ_le_of_lt (lt_of_not_ge (mt le_aleph0_iff_set_countable.1 hc))
  obtain ⟨T, hT𝒰, hT1, R, hRF, hTdisj⟩ :=
    TopologyByExample.Morita.exists_deltaSystem isRegular_aleph_one aleph0_lt_aleph_one h𝒰1 F
  have hTc : ¬ T.Countable := fun h ↦
    (le_aleph0_iff_set_countable.2 h).not_gt (aleph0_lt_aleph_one.trans_le hT1)
  -- the points agree on the root
  obtain ⟨r, hr⟩ : ∃ r : ↥R → Z, ¬ {U ∈ T | (fun k : ↥R ↦ (x U).val k) = r}.Countable := by
    by_contra! h
    refine hTc ((countable_iUnion h).mono fun U hU ↦ ?_)
    exact mem_iUnion.2 ⟨fun k : ↥R ↦ (x U).val k, hU, rfl⟩
  set T' := {U ∈ T | (fun k : ↥R ↦ (x U).val k) = r}
  obtain ⟨i, hi⟩ : T'.Nonempty := by
    by_contra h
    exact hr (not_nonempty_iff_eq_empty.1 h ▸ countable_empty)
  -- representatives of the patterns on `F i`
  have hrep : ∀ t : ↥(F i) → Z, ∃ h ∈ H, (∃ h' ∈ H, ∀ k : ↥(F i), h' k = t k) →
      ∀ k : ↥(F i), h k = t k := by
    intro t
    by_cases ht : ∃ h' ∈ H, ∀ k : ↥(F i), h' k = t k
    · obtain ⟨h', hh'H, hh'⟩ := ht
      exact ⟨h', hh'H, fun _ ↦ hh'⟩
    · exact ⟨0, H.zero_mem, fun h ↦ (ht h).elim⟩
  choose g hgH hg using hrep
  set S := ⋃ t, {k : I | g t k ≠ 0}
  have hSc : S.Countable := countable_iUnion fun t ↦ hH _ (hgH t)
  -- the members whose new coordinates meet `S`
  set B := {U ∈ T' | ∃ k ∈ S, k ∈ F U ∧ k ∉ R}
  have hBc : B.Countable := by
    refine (hSc.biUnion fun k _ ↦ (?_ : {U ∈ T | k ∈ F U ∧ k ∉ R}.Subsingleton).countable).mono ?_
    · rintro U ⟨hUT, hkU, hkR⟩ V ⟨hVT, hkV, hkR'⟩
      by_contra hUV
      exact Finset.disjoint_left.1 (hTdisj hUT hVT hUV) (Finset.mem_sdiff.2 ⟨hkU, hkR⟩)
        (Finset.mem_sdiff.2 ⟨hkV, hkR'⟩)
    · rintro U ⟨hUT', k, hkS, hkU, hkR⟩
      exact mem_biUnion hkS ⟨hUT'.1, hkU, hkR⟩
  obtain ⟨j, hjT', hjB⟩ : ∃ j ∈ T', j ∉ B ∪ {i} := by
    by_contra! h
    exact hr ((hBc.union (countable_singleton i)).mono h)
  have hji : j ≠ i := fun h ↦ hjB (Or.inr h)
  have hi𝒰 : i ∈ 𝒰 := hT𝒰 hi.1
  have hj𝒰 : j ∈ 𝒰 := hT𝒰 hjT'.1
  -- the common point
  set d : I → Z := (x i).val - (x j).val
  have hdR : ∀ k ∈ R, d k = 0 := by
    intro k hk
    have h := congrFun (hi.2.trans hjT'.2.symm) ⟨k, hk⟩
    simp only at h
    simp only [Pi.sub_apply, h, sub_self, d]
  set t : ↥(F i) → Z := fun k ↦ d k
  have hgt : ∀ k : ↥(F i), g t k = d k :=
    hg t ⟨d, H.sub_mem (x i).property (x j).property, fun _ ↦ rfl⟩
  let y : ↥(H : Set (I → Z)) := ⟨(x j).val + g t, H.add_mem (x j).property (hgH t)⟩
  have hyi : y ∈ i := (hxF i hi𝒰).2 y fun k hk ↦ by
    change (x j).val k + g t k = (x i).val k
    rw [hgt ⟨k, hk⟩]
    simp only [Pi.sub_apply, add_sub_cancel, d]
  have hyj : y ∈ j := (hxF j hj𝒰).2 y fun k hk ↦ by
    change (x j).val k + g t k = (x j).val k
    suffices g t k = 0 by rw [this, add_zero]
    by_contra hne
    by_cases hkR : k ∈ R
    · exact hne ((hgt ⟨k, hRF i hi.1 hkR⟩).trans (hdR k hkR))
    · exact hjB (Or.inl ⟨hjT', k, mem_iUnion.2 ⟨t, hne⟩, hk, hkR⟩)
  exact Set.disjoint_left.1 (hdisj hj𝒰 hi𝒰 hji) hyj hyi

end TopologyByExample.OpenProblems.Solutions.TbeOp1506

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1506

open Cardinal TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

/-- Every subgroup of the `Σ`-product of copies of the discrete group `ℤ` has countable
cellularity. -/
theorem proved : At547SigmaProductDiscreteIntSubgroupsCcc := by
  let _ : TopologicalSpace ℤ := ⊥
  intro I H hH
  refine csSup_le' ?_
  rintro κ ⟨𝒰, h𝒰, hdisj, rfl⟩
  exact le_aleph0_iff_set_countable.2 (countable_of_pairwiseDisjoint H hH 𝒰 h𝒰 hdisj)

end TopologyByExample.OpenProblems.Solutions.TbeOp1506

end
end _Consolidated_018

-- Source: TbeOp3225.lean
section _Consolidated_019

/-!
# TBE-OP-3225: an open homomorphism with discrete kernel that is not locally perfect

We disprove `ArhangelskiiTkachenkoGroups1.At326OpenHomParaLocallyCompactKernelLocallyPerfect`
(Arhangel'skii–Tkachenko, *Topological Groups and Related Structures*, Open Problem 3.2.6): an open
continuous homomorphism of Hausdorff paratopological groups with locally compact kernel need not
be locally perfect.

The witness is the sum map `(x, y) ↦ x + y` of the Sorgenfrey plane onto the Sorgenfrey line
(`SorgenfreySumHom.sum`). It is open and continuous, and its kernel, the antidiagonal through the
origin, is discrete. If `U` is an open neighbourhood of the identity, then `closure U` contains a
square `[0, δ) × [0, δ)`, so for `0 < c < δ` the fibre of `sum` restricted to `closure U` over `c`
contains the infinite segment `{(t, c - t) : 0 ≤ t ≤ c}` of a closed discrete set and is not
compact.

M. Tkachenko, *Report on solutions to open problems from the book "Topological groups and related
structures"*, Questions Answers Gen. Topology 37 (2019) 47–64, item 11, records that the answer is
negative by Example 3.3 of P. Y. Li, L. Mou and S. Wang, *Notes on questions about spaces with
algebraic structures*, Topology Appl. 159 (2012) 3619–3623. Tkachenko's report was read; the
paper of Li, Mou and Wang was not obtained or read, so the witness and the argument here are the
agents' own and may differ from theirs. The result is not claimed as new, and this proof has not
been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3225

open ArhangelskiiTkachenkoGroups1 SorgenfreySumHom

/-- Open Problem 3.2.6 of Arhangel'skii–Tkachenko has a negative answer: the sum map of the
Sorgenfrey plane onto the Sorgenfrey line is open, continuous and has discrete kernel, but it is
not locally perfect. -/
theorem disproved : ¬At326OpenHomParaLocallyCompactKernelLocallyPerfect := by
  intro H
  obtain ⟨U, hU, h1, -, hperf⟩ := H Plane Line sum isParatopologicalGroup_plane inferInstance
    isParatopologicalGroup_line inferInstance continuous_sum isOpenMap_sum surjective_sum
    (locallyCompactSpace_fibre 1)
  obtain ⟨c, hcU, hc⟩ := not_isCompact_fibre_closure hU h1
  have hy : sum (Multiplicative.ofAdd (c, 0)) ∈ (sum : Plane → Line) '' closure U :=
    ⟨_, subset_closure hcU, rfl⟩
  apply hc
  have hK := (hperf.2.2.2 ⟨_, hy⟩).image continuous_subtypeVal
  have e : Subtype.val '' ((fun x : closure U =>
      (⟨sum x.val, ⟨x.val, x.property, rfl⟩⟩ : ↥((sum : Plane → Line) '' closure U))) ⁻¹'
        {⟨_, hy⟩}) = {p : Plane | p ∈ closure U ∧
          (Multiplicative.toAdd p).1 + (Multiplicative.toAdd p).2 = c} := by
    ext p
    constructor
    · rintro ⟨q, hq, rfl⟩
      simp only [mem_preimage, mem_singleton_iff, Subtype.mk.injEq, sum_apply] at hq
      exact ⟨q.property, by simpa using congrArg Multiplicative.toAdd hq⟩
    · rintro ⟨hp, hpc⟩
      refine ⟨⟨p, hp⟩, ?_, rfl⟩
      simp only [mem_preimage, mem_singleton_iff, Subtype.mk.injEq, sum_apply]
      simp only [hpc, toAdd_ofAdd, add_zero]
  rw [e] at hK
  exact hK

end TopologyByExample.OpenProblems.Solutions.TbeOp3225

end
end _Consolidated_019

-- Source: TbeOp3922.lean
section _Consolidated_020

/-!
# TBE-OP-3922: an open homomorphism onto a paracompact group with discrete fibres

We disprove `ArhangelskiiTkachenkoGroups1.At327OpenHomParaOntoParacompactLocallyCompactFibers`
(Arhangel'skii–Tkachenko, *Topological Groups and Related Structures*, Open Problem 3.2.7): a
Hausdorff paratopological group admitting an open continuous homomorphism with locally compact
fibres onto a paracompact Hausdorff paratopological group need not be locally paracompact.

The witness is the sum map `(x, y) ↦ x + y` of the Sorgenfrey plane onto the Sorgenfrey line
(`SorgenfreySumHom.sum`). The Sorgenfrey line is regular and Lindelöf, hence paracompact; the
fibres of `sum` are antidiagonals, which are discrete. If `U` is an open neighbourhood of the
identity of the plane, then `closure U` contains a clopen square `[0, δ) × [0, δ)`; this square is
separable and contains a closed discrete set of cardinality `𝔠` (a segment of an antidiagonal),
so it is not normal by Jones' lemma, and therefore `closure U` is not paracompact.

M. Tkachenko, *Report on solutions to open problems from the book "Topological groups and related
structures"*, Questions Answers Gen. Topology 37 (2019) 47–64, item 12, records that the answer is
negative by Example 3.3 of P. Y. Li, L. Mou and S. Wang, *Notes on questions about spaces with
algebraic structures*, Topology Appl. 159 (2012) 3619–3623. Tkachenko's report was read; the
paper of Li, Mou and Wang was not obtained or read, so the witness and the argument here are the
agents' own and may differ from theirs. The result is not claimed as new, and this proof has not
been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open scoped TopologyByExample.SorgenfreyLine

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3922

open ArhangelskiiTkachenkoGroups1 SorgenfreySumHom

/-- The Sorgenfrey line, written multiplicatively, is paracompact. -/
theorem paracompactSpace_line : ParacompactSpace Line :=
  have : RegularSpace Line := inferInstanceAs (RegularSpace ℝₗ)
  have : LindelofSpace Line := inferInstanceAs (LindelofSpace ℝₗ)
  paracompactSpace_of_regularSpace_of_lindelofSpace

/-- Open Problem 3.2.7 of Arhangel'skii–Tkachenko has a negative answer: the sum map of the
Sorgenfrey plane onto the (paracompact) Sorgenfrey line is open and continuous with discrete
fibres, but no open neighbourhood of the identity of the plane has paracompact closure. -/
theorem disproved : ¬At327OpenHomParaOntoParacompactLocallyCompactFibers := by
  intro H
  obtain ⟨U, hU, h1, hpara⟩ := H Plane Line sum isParatopologicalGroup_plane inferInstance
    isParatopologicalGroup_line inferInstance paracompactSpace_line continuous_sum isOpenMap_sum
    surjective_sum locallyCompactSpace_fibre 1
  exact not_paracompactSpace_closure hU h1 hpara

end TopologyByExample.OpenProblems.Solutions.TbeOp3922

end
end _Consolidated_020

-- Source: TbeOp1125.lean
section _Consolidated_021

/-!
# TBE-OP-1125: Hausdorff Lindelöf P-space paratopological groups are topological groups

Open Problem 4.4.4 of Arhangel'skiĭ and Tkachenko, *Topological Groups and Related Structures*
(2008), asks whether a regular paratopological group that is a Lindelöf `P`-space must be a
topological group. M. Sanchis and M. Tkachenko proved that it is, even for Hausdorff
paratopological groups (*Totally Lindelöf and totally ω-narrow paratopological groups*,
Topology Appl. 155 (2008), Theorem 5.4), as reported in M. Tkachenko's report on solutions to the
book's open problems (Questions Answers Gen. Topology 37 (2019), item 26).

The proof here needs only Hausdorffness. Let `U` be an open neighbourhood of the identity.
For every `x ∉ U`, Hausdorffness gives an open `V_x ∋ 1` with `x V_x ∩ V_x = ∅`, and continuity
of multiplication an open `W_x ∋ 1` with `W_x W_x ⊆ V_x`. The closed set `G ∖ U` is Lindelöf, so
countably many translates `x W_x` cover it, and since `G` is a `P`-space the intersection `W`
of the corresponding `W_x` is an open neighbourhood of `1`. If `w ∈ W` and `w⁻¹ ∉ U`, then
`w⁻¹ = x w'` with `w' ∈ W_x`, so `x (w' w) = 1` while both `w' w` and `1` lie in `V_x`, a
contradiction. Hence `W⁻¹ ⊆ U`: inversion is continuous at the identity, and therefore
everywhere.

The paper of Sanchis and Tkachenko was not obtained; its theorem number is taken from
Tkachenko's report (read). I. Sánchez Romero's doctoral thesis (*Grupos paratopológicos*,
Universidad Autónoma Metropolitana, 2013, Proposition 2.1.8, read) credits the Hausdorff case
to Sanchis and Tkachenko and proves the result under the weaker hypothesis `T₁`, by bounding
the symmetry number of the group. The direct argument above is our own and is not taken
from either source.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1125

open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.ParatopologicalSubmetrizable

/-- In a `P`-space, the intersection of a countable family of open sets is open. -/
theorem isOpen_biInter_of_isPSpace {X ι : Type*} [TopologicalSpace X] (hP : IsPSpace X)
    {r : Set ι} (hr : r.Countable) {f : ι → Set X} (hf : ∀ i ∈ r, IsOpen (f i)) :
    IsOpen (⋂ i ∈ r, f i) := by
  rcases r.eq_empty_or_nonempty with rfl | hne
  · simp only [mem_empty_iff_false, iInter_of_empty, iInter_univ, isOpen_univ]
  obtain ⟨g, rfl⟩ := hr.exists_eq_range hne
  rw [biInter_range]
  exact hP _ fun n ↦ hf _ (mem_range_self n)

section

variable {G : Type*} [Group G] [TopologicalSpace G] (hG : IsParatopologicalGroup G)
include hG

/-- In a Hausdorff paratopological group, every `x ≠ 1` has an open neighbourhood `V` of `1`
with `x V ∩ V = ∅`. -/
theorem exists_open_disjoint_translate [T2Space G] {x : G} (hx : x ≠ 1) :
    ∃ V : Set G, IsOpen V ∧ (1 : G) ∈ V ∧ ∀ v ∈ V, x * v ∉ V := by
  obtain ⟨A, B, hA, hB, hxA, h1B, hAB⟩ := t2_separation hx
  refine ⟨B ∩ (x * ·) ⁻¹' A, hB.inter (hA.preimage (continuous_mul_left' hG x)),
    ⟨h1B, by simpa only [mem_preimage, mul_one] using hxA⟩, fun v hv h ↦ ?_⟩
  exact Set.disjoint_left.1 hAB hv.2 h.1

/-- For every `x ≠ 1` there is an open neighbourhood `W` of `1` such that `x * (a * b) ≠ 1`
whenever `a, b ∈ W`. -/
theorem exists_open_mul_ne_one [T2Space G] {x : G} (hx : x ≠ 1) :
    ∃ W : Set G, IsOpen W ∧ (1 : G) ∈ W ∧ ∀ a ∈ W, ∀ b ∈ W, x * (a * b) ≠ 1 := by
  obtain ⟨V, hVo, h1V, hV⟩ := exists_open_disjoint_translate hG hx
  obtain ⟨W, hW, hWV⟩ := exists_mul_subset hG (hVo.mem_nhds h1V)
  refine ⟨interior W, isOpen_interior, mem_interior_iff_mem_nhds.2 hW, fun a ha b hb h ↦ ?_⟩
  exact hV _ (hWV a (interior_subset ha) b (interior_subset hb)) (h ▸ h1V)

/-- **Sanchis–Tkachenko.** In a Hausdorff paratopological group that is a Lindelöf `P`-space,
every neighbourhood of the identity contains the inverses of some neighbourhood of the
identity. -/
theorem exists_inv_subset [T2Space G] [LindelofSpace G] (hP : IsPSpace G) {U : Set G}
    (hU : U ∈ 𝓝 (1 : G)) : ∃ W ∈ 𝓝 (1 : G), ∀ w ∈ W, w⁻¹ ∈ U := by
  wlog hUo : IsOpen U generalizing U
  · obtain ⟨W, hW, hWU⟩ := this (interior_mem_nhds.2 hU) isOpen_interior
    exact ⟨W, hW, fun w hw ↦ interior_subset (hWU w hw)⟩
  have hne : ∀ x : ↥Uᶜ, (x : G) ≠ 1 := fun x h ↦ x.property (h ▸ mem_of_mem_nhds hU)
  choose W hWo h1W hW using fun x : ↥Uᶜ ↦ exists_open_mul_ne_one hG (hne x)
  obtain ⟨r, hr, hcover⟩ := hUo.isClosed_compl.isLindelof.elim_countable_subcover
    (fun x : ↥Uᶜ ↦ ((x : G)⁻¹ * ·) ⁻¹' W x)
    (fun x ↦ (hWo x).preimage (continuous_mul_left' hG _))
    (fun y hy ↦ mem_iUnion.2 ⟨⟨y, hy⟩, by simpa using h1W ⟨y, hy⟩⟩)
  refine ⟨⋂ x ∈ r, W x, (isOpen_biInter_of_isPSpace hP hr fun x _ ↦ hWo x).mem_nhds
    (mem_iInter₂.2 fun x _ ↦ h1W x), fun w hw ↦ ?_⟩
  by_contra hwU
  obtain ⟨x, hxr, hx⟩ := mem_iUnion₂.1 (hcover hwU)
  apply hW x _ hx w (mem_iInter₂.1 hw x hxr)
  simp only [mul_assoc, inv_mul_cancel, mul_one, mul_inv_cancel]

/-- **Sanchis–Tkachenko.** A Hausdorff paratopological group that is a Lindelöf `P`-space is a
topological group. -/
theorem isTopologicalGroup [T2Space G] [LindelofSpace G] (hP : IsPSpace G) :
    IsTopologicalGroup G := by
  have : ContinuousMul G := ⟨hG⟩
  have hleft : ∀ x₀ : G, 𝓝 x₀ = map (fun x ↦ x₀ * x) (𝓝 1) := fun x₀ ↦ by
    simpa only [Homeomorph.coe_mulLeft, mul_one] using ((Homeomorph.mulLeft x₀).map_nhds_eq 1).symm
  have hright : ∀ x₀ : G, 𝓝 x₀ = map (fun x ↦ x * x₀) (𝓝 1) := fun x₀ ↦ by
    simpa only [Homeomorph.coe_mulRight,
        one_mul] using ((Homeomorph.mulRight x₀).map_nhds_eq 1).symm
  refine IsTopologicalGroup.of_nhds_one' ?_ ?_ hleft hright
  · rw [← nhds_prod_eq]
    change Tendsto (fun p : G × G ↦ p.1 * p.2) _ _
    simpa only [mul_one] using hG.tendsto ((1 : G), (1 : G))
  · intro U hU
    obtain ⟨W, hW, hWU⟩ := exists_inv_subset hG hP hU
    exact mem_map.2 (mem_of_superset hW fun w hw ↦ hWU w hw)

end

/-- **TBE-OP-1125** holds: a regular `T₁` paratopological group that is a Lindelöf `P`-space
is a topological group. -/
theorem proved : ArhangelskiiTkachenkoGroups1.At444RegularLindelofPParaIsGroup := by
  intro G _ _ hG _ _ _ hP
  exact isTopologicalGroup hG hP

end TopologyByExample.OpenProblems.Solutions.TbeOp1125

end
end _Consolidated_021

-- Source: RealPowerGenerators.lean
section _Consolidated_022

/-!
# Locally compact generators in powers of the real line

A locally compact subspace of an infinite power of the reals can be covered by as many compact
sets as there are coordinates. Compact sets have bounded projections. The subgroup generated by
such a cover is bounded by finite sums of the resulting coordinate bounds. A diagonal function
exceeds each such sum somewhere.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section
open Set Filter Function Topology TopologicalSpace Cardinal
open scoped Cardinal
namespace TopologyByExample.OpenProblems.Solutions.RealPowerGenerators

private abbrev SmallBounds {I : Type} (S : Set (I → ℝ)) :=
  ∃ b : I → I → ℝ, ∀ x ∈ S, ∃ j, ∀ i, |x i| ≤ b j i

private theorem smallBounds_of_index {I J : Type} {S : Set (I → ℝ)}
    (hJ : #J ≤ #I) (b : J → I → ℝ) (hb : ∀ x ∈ S, ∃ j, ∀ i, |x i| ≤ b j i) :
    SmallBounds S := by
  classical
  obtain ⟨e⟩ := hJ
  let b' (t : I) (i : I) := if h : ∃ j, e j = t then b h.choose i else 0
  refine ⟨b', fun x hx => ?_⟩
  obtain ⟨j, hj⟩ := hb x hx
  refine ⟨e j, fun i => ?_⟩
  have h : ∃ k, e k = e j := ⟨j, rfl⟩
  simpa only [b', dite_eq_left h, e.injective h.choose_spec] using hj i

private theorem locCompact_smallBounds {I : Type} [Infinite I] {S : Set (I → ℝ)}
    [LocallyCompactSpace S] : SmallBounds S := by
  classical
  obtain ⟨B, hB, hsize⟩ := RealPowerBasis.realPowerBasis I
  let u (j : B) := (Subtype.val : S → I → ℝ) ⁻¹' j.val
  let K (j : B) := if IsCompact (closure (u j)) then closure (u j) else ∅
  have hc (j : B) : IsCompact (K j) := by dsimp [K]; split <;> simp_all
  have covers (x : S) : ∃ j, x ∈ K j := by
    obtain ⟨C, hC, hx⟩ := exists_compact_mem_nhds x
    obtain ⟨W, ⟨V, hV, rfl⟩, hw, hsub⟩ :=
      (hB.induced (Subtype.val : S → I → ℝ)).mem_nhds_iff.mp hx
    let j : B := ⟨V, hV⟩
    have hclose : IsCompact (closure (u j)) :=
      hC.of_isClosed_subset isClosed_closure (closure_minimal hsub hC.isClosed)
    exact ⟨j, by simpa only [hclose, ↓reduceIte, K] using (subset_closure hw : x ∈ closure (u j))⟩
  choose b hb using fun (j : B) (i : I) => (hc j).bddAbove_image
    (f := fun x : S => |x.val i|) ((continuous_apply i).comp continuous_subtypeVal).abs.continuousOn
  apply smallBounds_of_index hsize b
  intro x hx
  obtain ⟨j, hj⟩ := covers ⟨x, hx⟩
  exact ⟨j, fun i => hb j i (mem_image_of_mem _ hj)⟩

private theorem smallBounds_union {I : Type} [Infinite I] {A B : Set (I → ℝ)}
    (ha : SmallBounds A) (hb : SmallBounds B) : SmallBounds (A ∪ B) := by
  obtain ⟨a, ha⟩ := ha
  obtain ⟨b, hb⟩ := hb
  apply smallBounds_of_index (J := I ⊕ I) (by simp [Cardinal.mk_sum, Cardinal.add_eq_self])
    (Sum.elim a b)
  intro x hx
  rcases hx with h | h
  · obtain ⟨j, hj⟩ := ha _ h
    exact ⟨Sum.inl j, hj⟩
  · obtain ⟨j, hj⟩ := hb _ h
    exact ⟨Sum.inr j, hj⟩

private def bound {I : Type} (b : I → I → ℝ) (w : List I) (i : I) : ℝ :=
  (w.map (fun j => b j i)).sum

private theorem smallBounds_proper {I : Type} [Infinite I] {A : Set (I → ℝ)}
    (hA : SmallBounds A) :
    ∃ H : AddSubgroup (I → ℝ), A ⊆ H ∧ ∃ g, g ∉ H := by
  classical
  obtain ⟨b, hb⟩ := hA
  let H : AddSubgroup (I → ℝ) := {
    carrier := {x | ∃ w : List I, ∀ i, |x i| ≤ bound b w i}
    zero_mem' := ⟨[], fun i => by simp [bound]⟩
    neg_mem' := by
      rintro x ⟨w, hw⟩
      exact ⟨w, by simpa only [Pi.neg_apply, abs_neg] using hw⟩
    add_mem' := by
      rintro x y ⟨s, hs⟩ ⟨t, ht⟩
      refine ⟨s ++ t, fun i => ?_⟩
      simpa [bound] using (abs_add_le (x i) (y i)).trans (add_le_add (hs i) (ht i)) }
  refine ⟨H, fun x hx => ?_, ?_⟩
  · obtain ⟨j, hj⟩ := hb _ hx
    exact ⟨[j], by simpa [bound] using hj⟩
  · let e : I ≃ List I := (Cardinal.eq.mp (Cardinal.mk_list_eq_mk I).symm).some
    let g (i : I) := |bound b (e i) i| + 1
    refine ⟨g, ?_⟩
    rintro ⟨w, hw⟩
    let i := e.symm w
    have he : e i = w := e.apply_symm_apply _
    have hnon : 0 ≤ g i := by dsimp only [g]; positivity
    have hh := hw i
    rw [abs_of_nonneg hnon] at hh
    simp only [g, he] at hh
    linarith [le_abs_self (bound b w i)]



private theorem countablyCompact_smallBounds {I : Type} [Infinite I] {S : Set (I → ℝ)}
    [CountablyCompactSpace S] : SmallBounds S := by
  classical
  have hS : IsCountablyCompact S := isCountablyCompact_iff_countablyCompactSpace.mpr inferInstance
  have hc (i : I) : IsCompact ((fun x : I → ℝ => |x i|) '' S) := by
    apply IsLindelof.isCompact (hS.image (continuous_apply i).abs)
    exact HereditarilyLindelofSpace.isLindelof _
  choose b hb using fun i => (hc i).bddAbove
  exact ⟨fun _ => b, fun x hx => ⟨Classical.arbitrary I, fun i => hb i (mem_image_of_mem _ hx)⟩⟩

private theorem notSum {I : Type} [Infinite I] {A B : Set (I → ℝ)}
    (ha : SmallBounds A) (hb : SmallBounds B) :
    ¬ ∀ g : I → ℝ, ∃ a ∈ A, ∃ b ∈ B, a + b = g := by
  obtain ⟨H, hH, g, hg⟩ := smallBounds_proper (smallBounds_union ha hb)
  intro h
  obtain ⟨a, ha, b, hb, rfl⟩ := h g
  exact hg (H.add_mem (hH (Or.inl ha)) (hH (Or.inr hb)))

open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

private abbrev Index := (aleph.{0} 1).out
private theorem infiniteIndex : Infinite Index := Cardinal.infinite_iff.mpr (by
  simpa only [Index, Cardinal.mk_out] using aleph0_le_aleph (1 : Ordinal))
attribute [local instance] infiniteIndex

/-- No discrete subspace has a countably compact grasp in the indicated power. -/
theorem noDiscreteCountablyCompactGrasp :
    ¬ At462RealPowerOmegaOneDiscreteSubspaceCountablyCompactGrasp := by
  intro h
  obtain ⟨A, B, hd, hB, hsum⟩ := h Index (mk_out _)
  have := isDiscrete_iff_discreteTopology.mp hd
  exact notSum (locCompact_smallBounds (S := A)) (countablyCompact_smallBounds (S := B)) hsum

/-- Two discrete subsets cannot sum to the real power. -/
theorem noDiscreteSum : ¬ At463RealPowerOmegaOneDiscreteSubspaceDiscreteGrasp := by
  intro h
  obtain ⟨A, B, hd, hd', hsum⟩ := h Index (mk_out _)
  have := isDiscrete_iff_discreteTopology.mp hd
  have := isDiscrete_iff_discreteTopology.mp hd'
  exact notSum (locCompact_smallBounds (S := A)) (locCompact_smallBounds (S := B)) hsum

/-- No discrete subspace has a locally compact grasp in the real power. -/
theorem noDiscreteLocallyCompactGrasp :
    ¬ At464RealPowerOmegaOneDiscreteSubspaceLocallyCompactGrasp := by
  intro h
  obtain ⟨A, B, hd, hB, hsum⟩ := h Index (mk_out _)
  have := isDiscrete_iff_discreteTopology.mp hd
  exact notSum (locCompact_smallBounds (S := A)) (locCompact_smallBounds (S := B)) hsum

/-- A locally compact subspace cannot generate the real power algebraically. -/
theorem noLocallyCompactGenerators : ¬ At465RealPowerOmegaOneLocallyCompactGeneratingSubspace := by
  intro h
  obtain ⟨A, hA, hgen⟩ := h Index (mk_out _)
  obtain ⟨H, hH, g, hg⟩ := smallBounds_proper (locCompact_smallBounds (S := A))
  exact hg (hgen H hH g)

/-- A discrete subspace cannot generate the real power algebraically. -/
theorem noDiscreteGenerators : ¬ At465RealPowerOmegaOneDiscreteGeneratingSubspace := by
  intro h
  obtain ⟨A, hd, hgen⟩ := h Index (mk_out _)
  have := isDiscrete_iff_discreteTopology.mp hd
  obtain ⟨H, hH, g, hg⟩ := smallBounds_proper (locCompact_smallBounds (S := A))
  exact hg (hgen H hH g)

/-- Two locally compact subspaces cannot sum to the real power. -/
theorem noLocallyCompactSum : ¬ At466RealPowerOmegaOneLocallyCompactSelfGrasp := by
  intro h
  obtain ⟨A, B, hA, hB, hsum⟩ := h Index (mk_out _)
  exact notSum (locCompact_smallBounds (S := A)) (locCompact_smallBounds (S := B)) hsum

end TopologyByExample.OpenProblems.Solutions.RealPowerGenerators

end
end _Consolidated_022

-- Source: TbeOp4161.lean
section _Consolidated_023

/-!
# TBE-OP-4161: discrete generators of the real Σ-product, and CH

TBE-OP-4161 is the discrete instance of Open Problem 4.6.8 of Arhangel'skii and Tkachenko,
*Topological Groups and Related Structures* (Sec. 4.6, p. 272): for an index set `I` of
cardinality `ℵ₁`, does the `Σ`-product `Σ` of `I` copies of `ℝ` (the functions `I → ℝ` with
countable support, with the product topology) contain a discrete subspace that algebraically
generates it? The printed 4.6.8 asks the reader to consider analogues of Problems 4.6.5–4.6.7
for the `Σ`-product; the catalogue records this instance, the analogue of the discrete case of
4.6.5, as a question open in ZFC.

As formalized, the statement is equivalent to CH (`iff_continuumHypothesis`), so it has no
answer in ZFC.

* Necessity. The product has a base of cardinality `ℵ₁`, so a discrete subspace `A` has
  cardinality at most `ℵ₁`. The values of the members of `A` at one fixed coordinate generate
  `ℝ` as a group (every real occurs at that coordinate in some member of `Σ`), and even the
  subfield they generate has cardinality at most `max(#A, ℵ₀)`; hence `𝔠 ≤ ℵ₁`.
* Sufficiency. Under CH, `#Σ ≤ 𝔠 = #I`, so each `v ∈ Σ` can be given its own coordinate
  `m(v)`. Write `v` as the difference of its positive and negative parts and subtract
  `|v(m(v))| + 1` from both at `m(v)`. The two resulting vectors are the only members of the
  family that are negative at `m(v)`, so the family of all such pairs is discrete, and it
  generates `Σ`.

Through the library's certificate for CH, the statement is expressed, in the ambient universe
`ZFSet.{0}`, by a sentence of set theory that holds in one countable transitive model of ZFC and
fails in another (`independentOfZFC`). What is certified is precisely this: the sentence for CH,
which in `ZFSet.{0}` is equivalent to `𝔠 = ℵ₁`, is independent of ZFC; and
`iff_continuumHypothesis` is a theorem of Lean's type theory linking the topological statement to
CH. No first-order encoding of the topological statement itself is given, and the equivalence is
not a derivation in ZFC (see `TopologyByExample.Forcing.Certificates.Basic`).

No published source recording this equivalence was found, and it is not claimed as new. The
equivalence and its Lean proof were written by an AI model (OpenAI's Codex, GPT-6.2 Astra), and
were checked by Claude agents and by Lean; they have not been checked by a human. The library's
`SigmaRealGrasp` treats the metrizable instances with a different marker construction.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Cardinal Set Function TopologicalSpace
open scoped Cardinal
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4161

private abbrev S (I : Type) := SigmaProduct I ℝ 0

private theorem size_sigma {I : Type} (hI : #I ≤ 𝔠) : #(S I) ≤ 𝔠 := by
  let graph (f : S I) : Set (I × ℝ) := (fun i => (i, f.val i)) '' {i | f.val i ≠ 0}
  have hg (f : S I) : (graph f).Countable := f.property.image _
  let code (f : S I) : {s : Set (I × ℝ) // #s ≤ ℵ₀} :=
    ⟨graph f, mk_le_aleph0_iff.mpr (hg f).to_subtype⟩
  have hinj : Injective code := by
    intro f g h
    have he : graph f = graph g := congrArg Subtype.val h
    have hz (u v : S I) (huv : graph u = graph v) (i : I) (hi : u.val i ≠ 0) :
        u.val i = v.val i := by
      have hm : (i, u.val i) ∈ graph v := huv ▸ mem_image_of_mem _ hi
      obtain ⟨j, _, hj⟩ := hm
      have hji : j = i := congrArg Prod.fst hj
      subst j
      exact congrArg Prod.snd hj.symm
    apply Subtype.ext
    funext i
    by_cases hf : f.val i = 0
    · by_cases hgi : g.val i = 0
      · exact hf.trans hgi.symm
      · exact (hz g f he.symm i hgi).symm
    · exact hz f g he i hf
  have hp : #(I × ℝ) ≤ 𝔠 := by
    rw [mk_prod, lift_id, lift_id, mk_real]
    exact (mul_le_mul' hI le_rfl).trans_eq continuum_mul_self
  exact (mk_le_of_injective hinj).trans ((mk_bounded_set_le (I × ℝ) ℵ₀).trans
    ((power_le_power_right (max_le hp aleph0_le_continuum)).trans_eq continuum_power_aleph0))

private def part {I : Type} (m : S I ↪ I) (v : S I) (b : Bool) : S I := by
  classical
  let a (i : I) := max (if b then v.val i else -v.val i) 0 -
    (if i = m v then |v.val i| + 1 else 0)
  refine ⟨a, (v.property.insert (m v)).mono ?_⟩
  intro i hi
  by_contra hn
  have hne : i ≠ m v := fun he => hn (Or.inl he)
  have hv : v.val i = 0 := by
    by_contra hzero
    exact hn (Or.inr hzero)
  simp only [ne_eq, mem_ofPred_eq, hv, neg_zero, ite_self, max_self, hne, ↓reduceIte, sub_self,
      not_true_eq_false, a] at hi

private theorem neg_part {I : Type} (m : S I ↪ I) (v : S I) (b : Bool) (i : I) :
    (part m v b).val i < 0 ↔ i = m v := by
  classical
  by_cases h : i = m v
  · simp only [part, h, ↓reduceIte, iff_true]
    cases b <;> simp only [Bool.false_eq_true, ↓reduceIte] <;>
      rw [sub_neg, max_lt_iff] <;> constructor <;>
      linarith [le_abs_self (v.val (m v)), neg_le_abs (v.val (m v)), abs_nonneg (v.val (m v))]
  · simp only [ne_eq, part, h, ↓reduceIte, sub_zero, not_lt_of_ge (le_max_right _ (0 : ℝ))]

private def pieces {I : Type} (m : S I ↪ I) : Set (S I) :=
  {x | ∃ v b, part m v b = x}

private theorem discrete_pieces {I : Type} (m : S I ↪ I) : IsDiscrete (pieces m) := by
  classical
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro _ ⟨v, b, rfl⟩
  let x := part m v b
  let pair : Finset (S I) := {part m v true, part m v false}
  let U : Set (S I) := {z | z.val (m v) < 0}
  have hU : IsOpen U :=
    isOpen_lt ((continuous_apply _).comp continuous_subtypeVal) continuous_const
  refine ⟨U \ (↑(pair.erase x) : Set (S I)), hU.sdiff (pair.erase x).finite_toSet.isClosed, ?_⟩
  ext z
  constructor
  · rintro ⟨⟨hz, hkeep⟩, u, c, rfl⟩
    have he : v = u := m.injective ((neg_part m u c (m v)).mp hz)
    subst u
    have hm : part m v c ∈ pair := by cases c <;> simp [pair]
    by_contra hne
    exact hkeep (Finset.mem_erase.mpr ⟨hne, hm⟩)
  · rintro rfl
    exact ⟨⟨(neg_part m v b _).mpr rfl, Finset.notMem_erase _ _⟩, v, b, rfl⟩

/-- Under CH, each vector has its own marker coordinate and is a difference of two generators. -/
theorem of_continuum_eq_alephOne (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    At468SigmaProductRealsOmegaOneDiscreteGeneratingSubspace := by
  intro I hI
  obtain ⟨m⟩ : Nonempty (S I ↪ I) :=
    (size_sigma (hI.trans h.symm).le).trans_eq (h.trans hI.symm)
  refine ⟨pieces m, discrete_pieces m, ?_⟩
  intro H hH v
  have hd := H.sub_mem (hH _ ⟨v, true, rfl⟩) (hH _ ⟨v, false, rfl⟩)
  convert hd using 1
  funext i
  simp only [Pi.sub_apply, part, ↓reduceIte, Bool.false_eq_true]
  grind

/-- A discrete generating subspace forces the continuum to equal the first uncountable cardinal. -/
theorem continuum_eq_alephOne_of_generators
    (h : At468SigmaProductRealsOmegaOneDiscreteGeneratingSubspace) : (𝔠 : Cardinal.{0}) = ℵ₁ := by
  classical
  let I := (ℵ₁ : Cardinal.{0}).out
  have hI : #I = ℵ₁ := mk_out _
  have : Infinite I := infinite_iff.mpr (hI ▸ aleph0_lt_aleph_one.le)
  obtain ⟨A, ha, hgen⟩ := h I hI
  obtain ⟨B, hB, hsize⟩ := RealPowerBasis.realPowerBasis I
  let C := (preimage ((↑) : S I → I → ℝ)) '' B
  have hc := (hB.induced ((↑) : S I → I → ℝ)).induced ((↑) : A → S I)
  let : DiscreteTopology A := isDiscrete_iff_discreteTopology.mp ha
  have hsingle (x : A) : {x} ∈ (preimage ((↑) : A → S I)) '' C := by
    obtain ⟨V, hV, hx, hsub⟩ := hc.exists_subset_of_mem_open (mem_singleton x) (isOpen_discrete _)
    rwa [Subset.antisymm hsub (singleton_subset_iff.mpr hx)] at hV
  have hcard : #A ≤ ℵ₁ :=
    (mk_le_of_injective (f := fun x : A => (⟨{x}, hsingle x⟩ :
      (preimage ((↑) : A → S I)) '' C)) (fun x y e => singleton_injective (congrArg Subtype.val e)))
      |>.trans (mk_image_le.trans (mk_image_le.trans (hsize.trans_eq hI)))
  let i : I := Classical.ofNonempty
  let ev := Pi.evalAddMonoidHom (fun _ : I => ℝ) i
  let D := range (fun a : A => a.val.val i)
  let K := Subfield.closure D
  have hall (r : ℝ) : r ∈ K := by
    let f : I → ℝ := fun j => if j = i then r else 0
    have hs : {j | f j ≠ 0} ⊆ {i} := fun j hj => by
      change j = i
      by_contra hne
      simp only [ne_eq, ite_eq_right_iff, not_imp, mem_ofPred_eq, hne, false_and, f] at hj
    have hv := hgen (K.toAddSubgroup.comap ev) (fun a ha =>
      Subfield.subset_closure (mem_range_self (⟨a, ha⟩ : A))) ⟨f, (countable_singleton i).mono hs⟩
    change f i ∈ K at hv
    simpa [f] using hv
  have hreal : #ℝ ≤ #K := mk_le_of_injective (f := fun r => (⟨r, hall r⟩ : K))
    (fun _ _ e => congrArg Subtype.val e)
  apply le_antisymm _ aleph_one_le_continuum
  rw [← mk_real]
  exact hreal.trans ((Subfield.cardinalMk_closure_le_max D).trans
    (max_le (mk_range_le.trans hcard) aleph0_lt_aleph_one.le))

/-- The discrete generating-set case of Problem 4.6.8 is equivalent to CH. -/
theorem iff_continuumHypothesis :
    At468SigmaProductRealsOmegaOneDiscreteGeneratingSubspace ↔ (𝔠 : Cardinal.{0}) = ℵ₁ :=
  ⟨continuum_eq_alephOne_of_generators, of_continuum_eq_alephOne⟩

/-- TBE-OP-4161 is expressed, in the ambient universe `ZFSet.{0}`, by a sentence of set theory (the
library's sentence for CH) that holds in one countable transitive model of ZFC and fails in
another. This certifies the independence of that sentence; the link to the topological statement
is the Lean equivalence `iff_continuumHypothesis`. -/
def independentOfZFC :
    Forcing.IndependentOfZFC At468SigmaProductRealsOmegaOneDiscreteGeneratingSubspace :=
  Forcing.chIndependentOfZFC.congr iff_continuumHypothesis.symm

end TopologyByExample.OpenProblems.Solutions.TbeOp4161

end
end _Consolidated_023

-- Source: TbeOp4406/Necessary.lean
section _Consolidated_024

/-!
# Locally compact generators imply a small dominating family

The Lean proof in this file was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and
checked by Claude agents and by Lean; it has not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4406

open ArhangelskiiTkachenkoGroups1

/-- A pointwise dominating family indexed by the first uncountable cardinal. -/
def SmallDom : Prop :=
  ∃ b : (ℵ₁ : Cardinal.{0}).out → ℕ → ℕ, ∀ g : ℕ → ℕ, ∃ j, ∀ n, g n ≤ b j n

private theorem bounded_cover {I : Type} [Infinite I] (A : Set (SigmaProduct I ℝ 0))
    [LocallyCompactSpace A] :
    ∃ (J : Type) (_ : #J ≤ #I) (b : J → I → ℝ), ∀ x : A, ∃ j, ∀ i, |x.val.val i| ≤ b j i := by
  obtain ⟨B, base, size⟩ := RealPowerBasis.realPowerBasis I
  let f (a : A) := a.val.val
  have he : IsInducing (Subtype.val : SigmaProduct I ℝ 0 → I → ℝ) := ⟨rfl⟩
  have emb : IsInducing f := he.comp (show IsInducing (Subtype.val : A → _) from ⟨rfl⟩)
  let J := {V : B // IsCompact (closure (f ⁻¹' V.val))}
  have bounds (j : J) (i : I) : BddAbove
      ((fun a : A ↦ |f a i|) '' closure (f ⁻¹' j.val.val)) :=
    j.property.bddAbove_image (((continuous_apply i).comp emb.continuous).abs.continuousOn)
  choose b hb using bounds
  refine ⟨J, (mk_le_of_injective Subtype.val_injective).trans size, b, fun a ↦ ?_⟩
  obtain ⟨C, hc, ha⟩ := exists_compact_mem_nhds a
  obtain ⟨_, ⟨V, hV, rfl⟩, hav, hsub⟩ :=
    (emb.isTopologicalBasis base).mem_nhds_iff.mp ha
  let j : J := ⟨⟨V, hV⟩, hc.of_isClosed_subset isClosed_closure
    (closure_minimal hsub hc.isClosed)⟩
  exact ⟨j, fun i ↦ hb j i (mem_image_of_mem _ (subset_closure hav))⟩

/-- Restriction to countably many coordinates turns finite sums of compact-set bounds
into a dominating family for Baire space. -/
theorem necessary (h : At468SigmaProductRealsOmegaOneLocallyCompactGeneratingSubspace) :
    SmallDom := by
  classical
  let I := (ℵ₁ : Cardinal.{0}).out
  have size : #I = ℵ₁ := mk_out _
  have : Infinite I := aleph0_le_mk_iff.mp (size ▸ aleph0_lt_aleph_one.le)
  obtain ⟨A, _, gen⟩ := h I size
  obtain ⟨J, hJ, b, cover⟩ := bounded_cover A
  let e := Infinite.natEmbedding I
  let B (w : List J) (n : ℕ) := (w.map (fun j ↦ b j (e n))).sum
  let H : AddSubgroup (I → ℝ) := {
    carrier := {x | ∃ w, ∀ n, |x (e n)| ≤ B w n}
    zero_mem' := ⟨[], by simp [B]⟩
    neg_mem' := by rintro x ⟨w, hw⟩; exact ⟨w, by simpa only [Pi.neg_apply, abs_neg] using hw⟩
    add_mem' := by
      rintro x y ⟨u, hu⟩ ⟨v, hv⟩
      refine ⟨u ++ v, fun n ↦ ?_⟩
      simpa [B] using (abs_add_le (x (e n)) (y (e n))).trans (add_le_add (hu n) (hv n)) }
  have incl : ∀ a ∈ A, a.val ∈ H := by
    intro a ha
    obtain ⟨j, hj⟩ := cover ⟨a, ha⟩
    exact ⟨[j], fun n ↦ by simpa [B] using hj (e n)⟩
  have hj : #(List J) ≤ #I := (mk_list_le_max _).trans (max_le (aleph0_le_mk I) hJ)
  obtain ⟨key⟩ := hj
  let bound (i : I) (n : ℕ) := if h : ∃ w, key w = i then ⌈B h.choose n⌉₊ else 0
  refine ⟨bound, fun g ↦ ?_⟩
  let x (i : I) := if h : ∃ n, e n = i then (g h.choose : ℝ) else 0
  have hx (n : ℕ) : x (e n) = g n := by
    simp only [EmbeddingLike.apply_eq_iff_eq, exists_eq, ↓reduceDIte, Classical.choose_eq, x]
  have count : {i | x i ≠ 0}.Countable := (countable_range e).mono (by
    intro i hi
    by_contra hn
    exact hi (dite_eq_right hn))
  obtain ⟨w, hw⟩ := gen H incl ⟨x, count⟩
  refine ⟨key w, fun n ↦ ?_⟩
  have he : ∃ v, key v = key w := ⟨w, rfl⟩
  simp only [bound, dite_eq_left he, key.injective he.choose_spec]
  have hh := hw n
  change |x (e n)| ≤ B w n at hh
  rw [hx, abs_of_nonneg (Nat.cast_nonneg _)] at hh
  exact_mod_cast hh.trans (Nat.le_ceil _)

end TopologyByExample.OpenProblems.Solutions.TbeOp4406

end
end _Consolidated_024

-- Source: TbeOp2338.lean
section _Consolidated_025

/-!
# A normal Hausdorff paratopological group containing a nonclosed Sorgenfrey line

Arhangel'skii and Tkachenko, *Topological Groups and Related Structures*, Problem 3.6.5,
p. 193, ask about Hausdorff and regular ambient groups. Lin and Liu, *On paratopological
groups*, Theorem 6.2, give the Hausdorff case. Tkachenko's 2019 report, item 22,
explicitly distinguishes that case. Here the ambient group is abelian, normal and Hausdorff.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public section

open Set Function Topology
open scoped TopologyByExample.SorgenfreyLine

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2338

/-- The Sorgenfrey line embeds as a nonclosed subgroup of a normal Hausdorff abelian
paratopological group. -/
theorem exists_normal_extension :
    ∃ (G : Type) (_ : AddCommGroup G) (_ : TopologicalSpace G) (_ : ContinuousAdd G)
      (_ : T4Space G) (e : ℝₗ →+ G), IsEmbedding e ∧ ¬ IsClosed (range e) := by
  obtain ⟨H, _, _, _, _, _, ι, hi, hn⟩ := SorgenfreyExtension.exists_discrete_nonclosed_cyclic
  exact SorgenfreySubgroup.of_cyclic ι hi hn

/-- The regular case of Arhangel'skii–Tkachenko Problem 3.6.5 has a negative answer. -/
theorem disproved : ¬ ArhangelskiiTkachenkoGroups1.At365SorgenfreyLineClosedInRegularParaGroup := by
  obtain ⟨G, _, _, _, _, e, he, hn⟩ := exists_normal_extension
  intro h
  exact hn (h (Multiplicative G) (fun t ↦ Multiplicative.ofAdd (e t)) (continuous_add (M := G))
    (inferInstanceAs (RegularSpace G)) (inferInstanceAs (T1Space G)) he e.map_add)

end TopologyByExample.OpenProblems.Solutions.TbeOp2338

end
end _Consolidated_025

-- Source: TbeOp0651.lean
section _Consolidated_026

/-!
# TBE-OP-0651: a Hausdorff paratopological group need not condense onto a Hausdorff group

We disprove `At242GuranHausdorffParaContinuousIsoToGroup` (Guran's question, Open Problem 2.4.2
of Arhangel'skii and Tkachenko, Hausdorff case). Ravsky's group `RavskyGroup` is a Hausdorff (indeed
regular) paratopological group, yet no continuous homomorphism from it into a Hausdorff
topological group is injective. See `TopologyByExample.OpenProblems.Solutions.TbeOp0652.Ravsky`.

Ravsky's Example 4.1 (Mat. Stud. 16 (2001), p. 47) and its proof, and Guran's Problem 5 (Mat.
Stud. 10 (1998), p. 224), were read directly. The book of Arhangel'skii and Tkachenko was not read
directly: the wording of its Open Problem 2.4.2 was checked only through Tkachenko's 2019 report on
the book's problems and an earlier literature search made with OpenAI's Codex.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0651

open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
open TopologyByExample.OpenProblems.Solutions.TbeOp0652

/-- **TBE-OP-0651** fails: Ravsky's Hausdorff paratopological group admits no continuous
isomorphism onto a Hausdorff topological group. -/
theorem disproved : ¬ At242GuranHausdorffParaContinuousIsoToGroup := by
  intro h
  obtain ⟨H, _, _, f, _, _, hf, hbij⟩ := h RavskyGroup isParatopologicalGroup inferInstance
  exact not_injective f hf hbij.1

end TopologyByExample.OpenProblems.Solutions.TbeOp0651

end
end _Consolidated_026

-- Source: TbeOp0652.lean
section _Consolidated_027

/-!
# TBE-OP-0652: a regular paratopological group need not condense onto a Hausdorff group

We disprove `At242GuranRegularParaContinuousIsoToGroup` (Guran's question, Open Problem 2.4.2 of
Arhangel'skii and Tkachenko, regular case). Ravsky's group `RavskyGroup` is a regular `T₁`
paratopological group, yet no continuous homomorphism from it into a Hausdorff topological group is
injective: a central element `c ≠ 1` lies in `(V V⁻¹)²` for every neighbourhood `V` of the
identity, so any such homomorphism kills it. See
`TopologyByExample.OpenProblems.Solutions.TbeOp0652.Ravsky`.

Ravsky's Example 4.1 (Mat. Stud. 16 (2001), p. 47) and its proof, and Guran's Problem 5 (Mat.
Stud. 10 (1998), p. 224), were read directly. The book of Arhangel'skii and Tkachenko was not read
directly: the wording of its Open Problem 2.4.2 was checked only through Tkachenko's 2019 report on
the book's problems and an earlier literature search made with OpenAI's Codex.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0652

open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

/-- **TBE-OP-0652** fails: Ravsky's regular `T₁` paratopological group admits no continuous
isomorphism onto a Hausdorff topological group. -/
theorem disproved : ¬ At242GuranRegularParaContinuousIsoToGroup := by
  intro h
  obtain ⟨H, _, _, f, _, _, hf, hbij⟩ :=
    h RavskyGroup isParatopologicalGroup inferInstance inferInstance
  exact not_injective f hf hbij.1

end TopologyByExample.OpenProblems.Solutions.TbeOp0652

end
end _Consolidated_027

-- Source: TbeOp1913.lean
section _Consolidated_028

/-!
# TBE-OP-1913: a countable Hausdorff paratopological group with no coarser Hausdorff group topology

We disprove `At231SigmaCompactParaGroupContinuousIsoToGroup` (Open Problem 2.3.1 of
Arhangel'skii and Tkachenko): there is a `σ`-compact Hausdorff paratopological group admitting no
continuous isomorphism onto a Hausdorff topological group.

The witness is a countable subgroup `S` of the library's version of Ravsky's group
`TopologyByExample.OpenProblems.Solutions.TbeOp0652.RavskyGroup`: the subgroup generated by the
central element `c` and the elements `a` and `b` placed in each coordinate `n`. Being countable,
`S` is `σ`-compact; as a subspace it is Hausdorff and paratopological. Its neighbourhoods of `1`
are traces of the tail submonoids, each of which contains the coordinate-`n` copies of `a` and
`b` for some `n`, so `c` lies in `(V V⁻¹)²` for every neighbourhood `V` of `1` in `S`. Hence every
continuous homomorphism from `S` into a `T₁` topological group kills `c ≠ 1`.

**Sources.** O. V. Ravsky, *Paratopological groups I*, Mat. Stud. 16 (2001) 37–48, Example 4.1
(p. 47) and its proof, was read directly. Ravsky's group `G'` is the image, under a homomorphism
into `ℤ/3 × ∏ₙ Fₙ`, of the group of finite products `w₁ ⋯ wₙ` with `wᵢ` in the `i`-th of countably
many free groups of rank two, where `Fₙ` is the quotient of the `n`-th free group `⟨xₙ, yₙ⟩` by the
relation `(xₙ yₙ⁻¹)² = 1`. Ravsky proves that `G'` is a Hausdorff zero-dimensional paratopological
group whose topology cannot be weakened to a Hausdorff group topology, which is the same as
admitting no continuous isomorphism onto a Hausdorff topological group. He does not remark that
`G'` is countable, but it is by its definition, and a countable space is `σ`-compact; so his
example is already a negative answer to Problem 2.3.1. No published reference recording this
answer was found: Ravsky does not mention the problem, and M. Tkachenko's 2019 report on the
book's problems (Questions Answers Gen. Topology 37, read directly) cites the example as the
answer to Problem 2.4.2 only and does not discuss Problem 2.3.1. The book of Arhangel'skii and
Tkachenko was not read directly; the wording of Problem 2.3.1 is taken from the catalogue.

**The witness here is not Ravsky's group itself.** The library's `RavskyGroup` follows Ravsky's
construction with a lamplighter-type group in place of `Fₙ`: there `a` and `b` generate the
lamplighter group `ℤ/2 ≀ ℤ`, a proper quotient of `Fₙ ≅ ℤ ∗ ℤ/2`, while the coordinates allow
arbitrary lamp configurations, so `RavskyGroup` is uncountable. The subgroup `S` is the image of
Ravsky's `G'` under the homomorphism induced by `xₙ ↦ a`, `yₙ ↦ b`; this homomorphism is not
injective on `G'`, so `S` is a proper quotient of Ravsky's group, with the analogous tail
topology. The argument that `S` admits no continuous injective homomorphism into a `T₁`
topological group is Ravsky's.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1913

open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
open TopologyByExample.OpenProblems.Solutions.TbeOp0652
open TopologyByExample.OpenProblems.Solutions.TbeOp0652.Lamplighter

/-- The generators of the countable subgroup: the central element and the coordinate copies of
the two lamplighter generators. -/
def gens : Set RavskyGroup :=
  {central} ∪ range (fun n => single n genA) ∪ range (fun n => single n genB)

/-- The countable subgroup of Ravsky's group generated by `gens`. -/
def S : Subgroup RavskyGroup := Subgroup.closure gens

/-- The generating set is countable. -/
theorem gens_countable : gens.Countable :=
  ((countable_singleton _).union (countable_range _)).union (countable_range _)

instance : Countable S := by
  have h : ((FreeGroup.lift (Subtype.val : gens → RavskyGroup)).range : Set RavskyGroup) = S := by
    rw [FreeGroup.range_lift_eq_closure, Subtype.range_coe]; rfl
  have : Countable gens := gens_countable.to_subtype
  have : Countable (FreeGroup gens) :=
    Function.Surjective.countable (f := (FreeGroup.mk : List (gens × Bool) → FreeGroup gens))
      Quot.mk_surjective
  have hc : (S : Set RavskyGroup).Countable := by
    rw [← h, MonoidHom.coe_range]; exact countable_range _
  exact hc.to_subtype

/-- `S` is a paratopological group in the subspace topology. -/
theorem isParatopologicalGroup_S : IsParatopologicalGroup S :=
  ((isParatopologicalGroup.comp
    ((continuous_subtypeVal : Continuous (Subtype.val : S → RavskyGroup)).prodMap
      (continuous_subtypeVal : Continuous (Subtype.val : S → RavskyGroup)))).subtype_mk _ :)

instance : SigmaCompactSpace S :=
  SigmaCompactSpace.of_countable (range fun x : S => ({x} : Set S)) (countable_range _)
    (forall_mem_range.2 fun _ => isCompact_singleton) (by ext x; simp)

/-- No continuous homomorphism from `S` into a `T₁` topological group is injective. -/
theorem not_injective_S {H : Type} [Group H] [TopologicalSpace H] [IsTopologicalGroup H]
    [T1Space H] (f : S →* H) (hf : Continuous f) : ¬ Injective f := by
  intro hinj
  have hA : ∀ n, single n genA ∈ S := fun n =>
    Subgroup.subset_closure (Or.inl (Or.inr ⟨n, rfl⟩))
  have hB : ∀ n, single n genB ∈ S := fun n => Subgroup.subset_closure (Or.inr ⟨n, rfl⟩)
  have hc : central ∈ S := Subgroup.subset_closure (Or.inl (Or.inl rfl))
  have key : f ⟨central, hc⟩ = 1 := by
    by_contra hne
    let φ : S × S → H := fun p => (f p.1 * (f p.2)⁻¹) ^ 2
    have hφ : Continuous φ := by fun_prop
    have h1 : φ (1, 1) ∈ ({f ⟨central, hc⟩}ᶜ : Set H) := by
      simp only [φ, map_one, inv_one, mul_one, one_pow, mem_compl_iff, mem_singleton_iff]
      exact Ne.symm hne
    have hO : φ ⁻¹' {f ⟨central, hc⟩}ᶜ ∈ 𝓝 ((1 : S), (1 : S)) :=
      hφ.continuousAt.preimage_mem_nhds (isOpen_compl_singleton.mem_nhds h1)
    have hb1 : (𝓝 (1 : RavskyGroup)).HasBasis (fun _ => True) tail := by
      simpa only [one_mul, image_id'] using hasTailBasis 1
    have hbS : (𝓝 (1 : S)).HasBasis (fun _ => True) (fun n => Subtype.val ⁻¹' tail n) := by
      rw [nhds_subtype]; exact hb1.comap _
    rw [nhds_prod_eq] at hO
    obtain ⟨n, -, hn⟩ := hbS.prod_self.mem_iff.1 hO
    have := hn (Set.mk_mem_prod
      (show (⟨_, hA n⟩ : S) ∈ Subtype.val ⁻¹' tail n from single_mem_tail n isPositive_genA)
      (show (⟨_, hB n⟩ : S) ∈ Subtype.val ⁻¹' tail n from single_mem_tail n isPositive_genB))
    simp only [mem_preimage, mem_compl_iff, mem_singleton_iff, φ] at this
    apply this
    rw [← map_inv, ← map_mul, ← map_pow]
    congr 1
    exact Subtype.ext (by
      simp only [Subgroup.coe_pow, Subgroup.coe_mul, Subgroup.coe_inv]
      exact sq_single_mul_inv n)
  exact central_ne_one (congrArg Subtype.val (hinj (key.trans (map_one f).symm)))

/-- **TBE-OP-1913** fails: a countable (hence `σ`-compact) Hausdorff paratopological group need
not admit a continuous isomorphism onto a Hausdorff topological group. -/
theorem disproved : ¬ At231SigmaCompactParaGroupContinuousIsoToGroup := by
  intro h
  obtain ⟨H, _, _, f, _, _, hf, hbij⟩ := h S isParatopologicalGroup_S inferInstance inferInstance
  exact not_injective_S f hf hbij.1

end TopologyByExample.OpenProblems.Solutions.TbeOp1913

end
end _Consolidated_028

-- Source: TbeOp1491.lean
section _Consolidated_029

/-!
# No uncountable power of the Sorgenfrey line is homeomorphic to a topological group

Problem TBE-OP-1491 (Arhangel'skii–Tkachenko, Open Problem 3.3.10) asks whether some power `S^τ`,
`τ > ω`, of the Sorgenfrey line `S` is homeomorphic to a topological group. It is not: Ridderbos
proved that no power of `S` is even rectifiable (Bull. Pol. Acad. Sci. Math. 55 (2007),
Corollary 2.4). We give the argument specialised to groups. A continuous map from a power of `S`
to `S` depends on countably many coordinates
(`TopologyByExample.OpenProblems.Solutions.TbeOp1491.exists_countable_dependsOn_of_continuous`),
so a group structure on `S^I` descends to a group structure on `S^A` for a nonempty countable set
`A` of coordinates. That group is first countable and Hausdorff, hence metrizable
(Birkhoff–Kakutani), but contains a copy of `S`, which is not metrizable.

## Main results

* `metrizableSpace_of_group_ops`: Birkhoff–Kakutani, for continuous group operations.
* `homeomorph_isTopologicalGroup_false`: no nonempty power of `S` is homeomorphic to a
  topological group.
* `disproved`: the negation of the catalogue statement.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function TopologicalSpace
open scoped TopologyByExample.SorgenfreyLine

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1491

open TopologyByExample.SorgenfreyLine

/-- Birkhoff–Kakutani, in the form used here: a first-countable Hausdorff space carrying
continuous group operations is metrizable. -/
theorem metrizableSpace_of_group_ops {T : Type*} [TopologicalSpace T] [FirstCountableTopology T]
    [T2Space T] (mul : T → T → T) (inv : T → T) (one : T)
    (hmul : Continuous fun p : T × T => mul p.1 p.2) (hinv : Continuous inv)
    (assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c)) (one_mul : ∀ a, mul one a = a)
    (inv_mul : ∀ a, mul (inv a) a = one) : MetrizableSpace T := by
  let : Mul T := ⟨mul⟩
  let : Inv T := ⟨inv⟩
  let : One T := ⟨one⟩
  let : Group T := Group.ofLeftAxioms assoc one_mul inv_mul
  have : IsTopologicalGroup T := { continuous_mul := hmul, continuous_inv := hinv }
  let := IsTopologicalGroup.rightUniformSpace T
  have : (uniformity T).IsCountablyGenerated := Filter.comap.isCountablyGenerated _ _
  exact UniformSpace.metrizableSpace

/-- No nonempty power of the Sorgenfrey line is homeomorphic to a topological group.

Transport the group operations to `I → ℝₗ`. Each output coordinate of multiplication and
inversion depends on countably many input coordinates, so some nonempty countable set `A` of
coordinates is closed under these supports, and the operations descend to `A → ℝₗ` through the
restriction map (with the section that is `0` off `A`). There they form a first-countable
Hausdorff topological group, which is metrizable; but `A → ℝₗ` contains a copy of `ℝₗ`. -/
theorem homeomorph_isTopologicalGroup_false {I G : Type*} [Nonempty I] [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G] (e : (I → ℝₗ) ≃ₜ G) : False := by
  classical
  set m : (I → ℝₗ) → (I → ℝₗ) → (I → ℝₗ) := fun x y => e.symm (e x * e y)
  set n : (I → ℝₗ) → (I → ℝₗ) := fun x => e.symm (e x)⁻¹
  have hmc : Continuous fun p : (I → ℝₗ) × (I → ℝₗ) => m p.1 p.2 :=
    e.symm.continuous.comp
      ((e.continuous.comp continuous_fst).mul (e.continuous.comp continuous_snd))
  have hnc : Continuous n := e.symm.continuous.comp (e.continuous.inv)
  -- countable supports of the output coordinates of `m` and `n`
  have hD : ∀ i, ∃ D : Set I, D.Countable ∧ ∀ x x' y y' : I → ℝₗ, (∀ j ∈ D, x j = x' j) →
      (∀ j ∈ D, y j = y' j) → m x y i = m x' y' i := by
    intro i
    have hc : Continuous fun z : I ⊕ I → ℝₗ =>
        m (fun k => z (.inl k)) (fun k => z (.inr k)) i := by
      have h2 : Continuous fun z : I ⊕ I → ℝₗ => ((fun k => z (.inl k)), (fun k => z (.inr k))) :=
        by fun_prop
      exact (continuous_apply i).comp (hmc.comp h2)
    obtain ⟨D', hD', hdep⟩ := exists_countable_dependsOn_of_continuous hc
    refine ⟨Sum.inl ⁻¹' D' ∪ Sum.inr ⁻¹' D',
      (hD'.preimage Sum.inl_injective).union (hD'.preimage Sum.inr_injective), ?_⟩
    intro x x' y y' hx hy
    have := @hdep (Sum.elim x y) (Sum.elim x' y') (by
      rintro (k | k) hk
      · exact hx k (Or.inl hk)
      · exact hy k (Or.inr hk))
    simpa only [Sum.elim_inl, Sum.elim_inr] using this
  have hE : ∀ i, ∃ E : Set I, E.Countable ∧ ∀ x x' : I → ℝₗ, (∀ j ∈ E, x j = x' j) →
      n x i = n x' i := by
    intro i
    obtain ⟨E, hE, hdep⟩ := exists_countable_dependsOn_of_continuous ((continuous_apply i).comp hnc)
    exact ⟨E, hE, fun x x' h => hdep h⟩
  choose D hDc hDdep using hD
  choose E hEc hEdep using hE
  -- close a countable set of coordinates under the supports
  obtain ⟨i₀⟩ := ‹Nonempty I›
  let seq : ℕ → Set I := fun k => Nat.rec {i₀} (fun _ S => S ∪ ⋃ i ∈ S, (D i ∪ E i)) k
  have hseq : ∀ k, (seq k).Countable := by
    intro k
    induction k with
    | zero => exact countable_singleton _
    | succ k ih => exact ih.union (ih.biUnion fun i _ => (hDc i).union (hEc i))
  set A := ⋃ k, seq k
  have hA : A.Countable := countable_iUnion hseq
  have hAD : ∀ i ∈ A, D i ⊆ A := by
    intro i hi j hj
    obtain ⟨k, hk⟩ := mem_iUnion.1 hi
    exact mem_iUnion.2 ⟨k + 1, Or.inr (mem_biUnion hk (Or.inl hj))⟩
  have hAE : ∀ i ∈ A, E i ⊆ A := by
    intro i hi j hj
    obtain ⟨k, hk⟩ := mem_iUnion.1 hi
    exact mem_iUnion.2 ⟨k + 1, Or.inr (mem_biUnion hk (Or.inr hj))⟩
  have hi₀ : i₀ ∈ A := mem_iUnion.2 ⟨0, rfl⟩
  -- descent to `A → ℝₗ`
  have : Countable A := hA.to_subtype
  let p : (I → ℝₗ) → (A → ℝₗ) := fun x a => x a
  let s : (A → ℝₗ) → (I → ℝₗ) := fun y i => if h : i ∈ A then y ⟨i, h⟩ else 0
  have hp : Continuous p := continuous_pi fun a => continuous_apply _
  have hs : Continuous s := continuous_pi fun i => by
    by_cases h : i ∈ A
    · simp only [s, h, dite_true]; exact continuous_apply _
    · simp only [s, h, dite_false]; exact continuous_const
  have hps : ∀ y, p (s y) = y := fun y => funext fun a => by simp only [a.prop, ↓reduceDIte,
      Subtype.coe_eta, p, s]
  have hsp : ∀ x, ∀ j ∈ A, s (p x) j = x j := fun x j hj => by simp only [hj, ↓reduceDIte, s, p]
  have hpm : ∀ x x' y y', p x = p x' → p y = p y' → p (m x y) = p (m x' y') := by
    intro x x' y y' hx hy
    funext a
    exact hDdep a x x' y y' (fun j hj => congrFun hx ⟨j, hAD a a.prop hj⟩)
      (fun j hj => congrFun hy ⟨j, hAD a a.prop hj⟩)
  have hpn : ∀ x x', p x = p x' → p (n x) = p (n x') := by
    intro x x' hx
    funext a
    exact hEdep a x x' (fun j hj => congrFun hx ⟨j, hAE a a.prop hj⟩)
  have hpsp : ∀ x, p (s (p x)) = p x := fun x => hps (p x)
  let mul : (A → ℝₗ) → (A → ℝₗ) → (A → ℝₗ) := fun y z => p (m (s y) (s z))
  let inv : (A → ℝₗ) → (A → ℝₗ) := fun y => p (n (s y))
  have hmulp : ∀ x y, p (m x y) = mul (p x) (p y) :=
    fun x y => hpm _ _ _ _ (hpsp x).symm (hpsp y).symm
  have hinvp : ∀ x, p (n x) = inv (p x) := fun x => hpn _ _ (hpsp x).symm
  have hmetr : MetrizableSpace (A → ℝₗ) := by
    refine metrizableSpace_of_group_ops mul inv (p (e.symm 1)) ?_ ?_ ?_ ?_ ?_
    · exact hp.comp (hmc.comp ((hs.comp continuous_fst).prodMk (hs.comp continuous_snd)))
    · exact hp.comp (hnc.comp hs)
    · intro a b c
      rw [← hps a, ← hps b, ← hps c]
      calc mul (mul (p (s a)) (p (s b))) (p (s c)) = p (m (m (s a) (s b)) (s c)) := by
            rw [hmulp, hmulp]
        _ = p (m (s a) (m (s b) (s c))) := by simp only [Homeomorph.apply_symm_apply, mul_assoc, m]
        _ = _ := by rw [hmulp, hmulp]
    · intro a
      rw [← hps a]
      calc mul (p (e.symm 1)) (p (s a)) = p (m (e.symm 1) (s a)) := by rw [hmulp]
        _ = p (s a) := by simp only [Homeomorph.apply_symm_apply, one_mul,
            Homeomorph.symm_apply_apply, m]
    · intro a
      rw [← hps a]
      calc mul (inv (p (s a))) (p (s a)) = p (m (n (s a)) (s a)) := by rw [hmulp, hinvp]
        _ = p (e.symm 1) := by simp only [Homeomorph.apply_symm_apply, inv_mul_cancel, m, n]
  -- the diagonal copy of `ℝₗ`
  have hemb : Topology.IsEmbedding (fun t : ℝₗ => fun _ : A => t) :=
    Function.LeftInverse.isEmbedding (f := fun y : A → ℝₗ => y ⟨i₀, hi₀⟩) (fun _ => rfl)
      (continuous_apply _) (continuous_pi fun _ => continuous_id)
  exact not_metrizableSpace hemb.metrizableSpace

/-- **TBE-OP-1491** fails: no power `S^I` of the Sorgenfrey line with `I` uncountable (indeed
with `I` nonempty) is homeomorphic to a topological group. -/
theorem disproved : ¬ ArhangelskiiTkachenkoGroups1.At3310UncountablePowerSorgenfreyHomeoGroup := by
  rintro ⟨I, G, _, _, hI, _, _, ⟨e⟩⟩
  have : Nonempty I := Cardinal.mk_ne_zero_iff.1 (Cardinal.aleph0_pos.trans hI).ne'
  exact homeomorph_isTopologicalGroup_false e

end TopologyByExample.OpenProblems.Solutions.TbeOp1491

end
end _Consolidated_029

-- Source: TbeOp1912.lean
section _Consolidated_030

/-!
# The join of two sequential group topologies need not be sequential

We refute `At161JoinSequentialGroupTopologiesSequential`: the join of two Hausdorff sequential
group topologies on a group need not be sequential. This Prop is the catalogue's reading of
A. V. Arhangel'skii and M. G. Tkachenko, *Topological Groups and Related Structures* (2008),
Open Problem 1.6.1 (sequential case), p. 61, whose text was not read here; the match of the Prop
to the book's wording is unverified.

A negative answer to this Prop is given by T. Banakh, "Topologies on groups determined by sequences:
answers to several questions of I. Protasov and E. Zelenyuk", Mat. Stud. 15 (2001), 145–150 (read in
its arXiv version, arXiv:1011.4554). His Theorem 6 gives, on a countable abelian group, a group
topology determined by a T-sequence (a countable `k_ω` group topology, which is sequential) and a
metrizable group topology whose supremum is non-discrete with no nontrivial convergent sequences,
hence not sequential; his Remark 5 states that the suprema of his Theorem 5 are not sequential. Here
we use a related witness: the box topology on the direct sum of countably many Cantor groups, joined
with the topology making each summand discrete (see `Solutions.TbeOp1912.Construction`). The idea of
such a join was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this
problem and was checked by the agents and by Lean; the box-topology form and the sequentiality proof
are the agents' own. Not claimed as new. Not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1912

/-- The join of two Hausdorff sequential group topologies need not be sequential: the box
topology and the summandwise-discrete topology on the direct sum of countably many Cantor groups
are a counterexample. -/
theorem disproved :
    ¬ ArhangelskiiTkachenkoGroups1.At161JoinSequentialGroupTopologiesSequential := by
  intro H
  have hjoin : ArhangelskiiTkachenkoGroups1.joinTopology t₁ t₂ = t₁ ⊓ t₂ :=
    generateFrom_union_isOpen t₁ t₂
  have h₁ : @IsTopologicalGroup (Multiplicative Mat) t₁ _ := by
    let := t₁
    have := isTopologicalAddGroup_t₁
    exact (inferInstance : IsTopologicalGroup (Multiplicative Mat))
  have h₂ : @IsTopologicalGroup (Multiplicative Mat) t₂ _ := by
    let := t₂
    have := isTopologicalAddGroup_t₂
    exact (inferInstance : IsTopologicalGroup (Multiplicative Mat))
  have := H (Multiplicative Mat) t₁ t₂ h₁ t2Space_t₁ sequentialSpace_t₁ h₂ t2Space_t₂
    sequentialSpace_t₂
  have h' : @SequentialSpace Mat (ArhangelskiiTkachenkoGroups1.joinTopology t₁ t₂) := this
  rw [hjoin] at h'
  exact not_sequentialSpace_inf h'

end TopologyByExample.OpenProblems.Solutions.TbeOp1912

end
end _Consolidated_030

-- Source: TbeOp1493.lean
section _Consolidated_031

/-!
# TBE-OP-1493: first-countable `ω`-narrow regular paratopological groups are separable

We prove `ArhangelskiiTkachenkoGroups1.At341FirstCountableOmegaNarrowRegularParaSeparable`
(Open Problem 3.4.1 of Arhangel'skii and Tkachenko, *Topological Groups and Related Structures*,
regular case): every first-countable `ω`-narrow regular `T₁` paratopological group is separable.
The answer was known (see `TbeOp1916` for the references: Ravsky, Li–Mou–Wang, and Tkachenko's
2019 report on the book's problems). The argument of `TbeOp1916` uses no separation axiom, so it
applies verbatim.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1493

open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

/-- **TBE-OP-1493**: every first-countable `ω`-narrow regular `T₁` paratopological group is
separable. -/
theorem proved : At341FirstCountableOmegaNarrowRegularParaSeparable :=
  fun G _ _ hp _ _ _ hn ↦ TbeOp1916.separableSpace_of_isLeftOmegaNarrow G hp hn

end TopologyByExample.OpenProblems.Solutions.TbeOp1493

end
end _Consolidated_031

-- Source: TbeOp1917.lean
section _Consolidated_032

/-!
# TBE-OP-1917: first-countable `ω`-narrow paratopological groups have countable cellularity

We prove `ArhangelskiiTkachenkoGroups1.At342FirstCountableOmegaNarrowParaCcc` (Open Problem 3.4.2
of Arhangel'skii and Tkachenko, *Topological Groups and Related Structures*): every
first-countable `ω`-narrow Hausdorff paratopological group has countable cellularity. Such a
group is separable (`TbeOp1916`), and a separable space has countable cellularity: each member of
a disjoint family of nonempty open sets contains its own point of a fixed countable dense set.
The answer was known: M. Tkachenko's 2019 report on the book's problems (Questions Answers Gen.
Topology 37, item 18) records it as a consequence of the separability results of A. Ravsky and of
P. Y. Li, L. Mou and S. Wang.

The book states the problem without a separation axiom; the catalogue adds `T₂`, but the proof
does not use it (`topCellularity_le_aleph0_of_isLeftOmegaNarrow`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1917

open Set TopologicalSpace
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

/-- A separable space has countable cellularity. -/
theorem topCellularity_le_aleph0 (X : Type) [TopologicalSpace X] [SeparableSpace X] :
    topCellularity X ≤ Cardinal.aleph0 := by
  refine csSup_le' ?_
  rintro κ ⟨𝒰, hopen, hdisj, rfl⟩
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense X
  have hpick (U : 𝒰) : ∃ d ∈ D, d ∈ (U : Set X) := by
    obtain ⟨d, hd⟩ := hDd.inter_open_nonempty U (hopen U U.property).1 (hopen U U.property).2
    exact ⟨d, hd.2, hd.1⟩
  choose f hfD hfU using hpick
  have hinj : Function.Injective fun U : 𝒰 ↦ (⟨f U, hfD U⟩ : D) := by
    intro U V h
    simp only [Subtype.mk.injEq] at h
    by_contra hne
    have hne' : (U : Set X) ≠ V := fun h' ↦ hne (Subtype.ext h')
    exact Set.disjoint_left.1 (hdisj U.property V.property hne') (hfU U) (h ▸ hfU V)
  calc Cardinal.mk 𝒰 ≤ Cardinal.mk D := Cardinal.mk_le_of_injective hinj
    _ ≤ Cardinal.aleph0 := Cardinal.mk_le_aleph0_iff.2 hDc.to_subtype

/-- A first-countable left `ω`-narrow paratopological group, with no separation axiom, has
countable cellularity. -/
theorem topCellularity_le_aleph0_of_isLeftOmegaNarrow (G : Type) [Group G] [TopologicalSpace G]
    [FirstCountableTopology G] (hp : IsParatopologicalGroup G) (hn : IsLeftOmegaNarrow G) :
    topCellularity G ≤ Cardinal.aleph0 :=
  have := TbeOp1916.separableSpace_of_isLeftOmegaNarrow G hp hn
  topCellularity_le_aleph0 G

/-- **TBE-OP-1917**: every first-countable `ω`-narrow Hausdorff paratopological group has
countable cellularity. -/
theorem proved : At342FirstCountableOmegaNarrowParaCcc := fun G _ _ hp _ _ hn ↦
  topCellularity_le_aleph0_of_isLeftOmegaNarrow G hp hn

end TopologyByExample.OpenProblems.Solutions.TbeOp1917

end
end _Consolidated_032

-- Source: TbeOp1918.lean
section _Consolidated_033

/-!
# TBE-OP-1918: a connected topological group not homeomorphic to any `ω`-narrow group

We disprove `ArhangelskiiTkachenkoGroups1.At346ConnectedGroupHomeoOmegaNarrowGroup` (Open Problem
3.4.6 of Arhangel'skii and Tkachenko, *Topological Groups and Related Structures*): not every
connected Hausdorff topological group is homeomorphic to an `ω`-narrow Hausdorff topological
group.

The negative answer is due to H. Wang and W. He, *Notes on K-topological groups and
homeomorphisms of topological groups*, Bull. Aust. Math. Soc. 87 (2013), 493–502, Theorem 2.3
(its abstract, introduction and Section 2 were read directly). Their witness is the
Hartman–Mycielski group of step functions `[0, 1) → ℝ_discrete`, a connected metrizable group of
weight at least `𝔠`; a first-countable `ω`-narrow topological group is second countable
(Arhangel'skii–Tkachenko, Proposition 3.4.5), and second countability passes along
homeomorphisms.

Our witness is different and simpler but works by the same mechanism: the additive group of the
Banach space `ℓ^∞(ℝ)` of bounded real functions on `ℝ` with the supremum norm (written
multiplicatively). It is connected (a real normed space is path connected) and metrizable, but
not separable: the indicator functions of the singletons are pairwise at distance `1`, so the
open balls of radius `1/2` about them form an uncountable disjoint family of open sets. Instead
of second countability we transport separability: a homeomorphic copy `H` would be a
first-countable `ω`-narrow group, hence separable by
`TbeOp1916.separableSpace_of_isLeftOmegaNarrow`, and then so would `ℓ^∞(ℝ)` be.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1918

open Set TopologicalSpace ENNReal
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

/-- The Banach space `ℓ^∞(ℝ)` of bounded real functions on `ℝ` with the supremum norm. -/
abbrev LInfty : Type := lp (fun _ : ℝ => ℝ) ∞

/-- The indicator functions of distinct singletons are at distance at least `1` in `ℓ^∞(ℝ)`. -/
theorem one_le_dist_single {i j : ℝ} (hij : i ≠ j) :
    1 ≤ dist (lp.single ∞ i (1 : ℝ) : LInfty) (lp.single ∞ j 1) := by
  rw [dist_eq_norm]
  have h := lp.norm_apply_le_norm ENNReal.top_ne_zero
    ((lp.single ∞ i (1 : ℝ) : LInfty) - lp.single ∞ j 1) i
  rw [lp.coeFn_sub, Pi.sub_apply, lp.single_apply_self, lp.single_apply_ne ∞ j _ hij] at h
  simpa only [ge_iff_le, sub_zero, norm_one] using h

/-- `ℓ^∞(ℝ)` is not separable. -/
theorem not_separableSpace_lInfty : ¬ SeparableSpace LInfty := by
  intro hsep
  have hc : (univ : Set ℝ).Countable := by
    refine Set.PairwiseDisjoint.countable_of_isOpen
      (s := fun i : ℝ ↦ Metric.ball (lp.single ∞ i (1 : ℝ) : LInfty) (1 / 2))
      ?_ (fun _ _ ↦ Metric.isOpen_ball) (fun _ _ ↦ Metric.nonempty_ball.2 (by norm_num))
    intro i _ j _ hij
    refine Metric.ball_disjoint_ball ?_
    have := one_le_dist_single hij
    linarith
  exact Cardinal.not_countable_real (by simpa only using hc)

/-- The witness group: `ℓ^∞(ℝ)` written multiplicatively. -/
abbrev G : Type := Multiplicative LInfty

instance : ConnectedSpace G := inferInstanceAs (ConnectedSpace LInfty)

instance : FirstCountableTopology G := inferInstanceAs (FirstCountableTopology LInfty)

/-- The witness group is not separable. -/
theorem not_separableSpace_G : ¬ SeparableSpace G := not_separableSpace_lInfty

/-- A topological group homeomorphic to a first-countable non-separable space is not `ω`-narrow.
-/
theorem not_isOmegaNarrowGroup_of_homeomorph (X : Type) [TopologicalSpace X]
    [FirstCountableTopology X] (hX : ¬ SeparableSpace X) (H : Type) [Group H]
    [TopologicalSpace H] (e : X ≃ₜ H) : ¬ IsOmegaNarrowGroup H := by
  rintro ⟨htop, hn⟩
  have : FirstCountableTopology H := e.symm.isInducing.firstCountableTopology
  have : SeparableSpace H :=
    TbeOp1916.separableSpace_of_isLeftOmegaNarrow H htop.continuous_mul hn
  exact hX (e.symm.surjective.denseRange.separableSpace e.symm.continuous)

/-- **TBE-OP-1918**: not every connected Hausdorff topological group is homeomorphic to an
`ω`-narrow Hausdorff topological group. -/
theorem disproved : ¬ At346ConnectedGroupHomeoOmegaNarrowGroup := by
  intro h
  obtain ⟨H, _, _, hn, -, ⟨e⟩⟩ := h G inferInstance inferInstance inferInstance
  exact not_isOmegaNarrowGroup_of_homeomorph G not_separableSpace_G H e hn

end TopologyByExample.OpenProblems.Solutions.TbeOp1918

end
end _Consolidated_033

-- Source: TbeOp2350.lean
section _Consolidated_034

/-!
# TBE-OP-2350: a Lindelöf `Σ`-group of uncountable `δ`-tightness

We disprove `ArhangelskiiTkachenkoGroups1.At532LindelofSigmaGroupDeltaTight` (Open Problem 5.3.2
of Arhangel'skii and Tkachenko, *Topological Groups and Related Structures*, Lindelöf `Σ` case):
a Lindelöf `Σ`-group need not have countable `δ`-tightness.

The witness is the group of `TbeOp1931`: the subgroup of `C2 ^ ℝ` of the functions that are
constant off a finite set. It is `σ`-compact, hence a Lindelöf `Σ`-space
(`TbeOp1931.isLindelofSigmaSpace_G`), and its `δ`-tightness is uncountable
(`TbeOp1931.not_isDeltaTight`). The `δ`-tightness used is the book's (p. 48), and the printed
wording was checked against the book. For the question as printed the answer is elementary.

The example and the argument were proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) and
checked by the agents and by Lean. No published source recording this answer was found; it is not
claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2350

open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
open TopologyByExample.OpenProblems.Solutions.TbeOp1931

/-- A Lindelöf `Σ`-group need not have countable `δ`-tightness. -/
theorem disproved : ¬ At532LindelofSigmaGroupDeltaTight := fun h ↦
  not_isDeltaTight (h G inferInstance inferInstance isLindelofSigmaSpace_G)

end TopologyByExample.OpenProblems.Solutions.TbeOp2350

end
end _Consolidated_034

-- Source: TbeOp1121/Coordinates.lean
section _Consolidated_035

/-!
# Countable dependence on real powers

Restrict a real-valued function to the compact cubes of bounded height. The union of
their countable supports determines the function everywhere by coordinatewise truncation.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1121

private abbrev Interval (n : ℕ) := Icc (-(n : ℝ)) (n : ℝ)

private def clamp (n : ℕ) (r : ℝ) : Interval n :=
  ⟨max (-(n : ℝ)) (min r n), le_max_left _ _, max_le (by linarith) (min_le_right _ _)⟩

private theorem tendsto_clamp {I : Type} (x : I → ℝ) :
    Tendsto (fun n i => (clamp n (x i)).val) atTop (𝓝 x) := by
  apply tendsto_pi_nhds.mpr
  intro i
  obtain ⟨m, hm⟩ := exists_nat_ge |x i|
  apply tendsto_const_nhds.congr'
  filter_upwards [eventually_ge_atTop m] with n hn
  have h := abs_le.mp (hm.trans (Nat.cast_le.mpr hn))
  simp only [clamp, min_eq_left h.2, max_eq_right h.1]

/-- A continuous real function on any power of the real line depends on countably many
coordinates, including at unbounded elements of the product. -/
theorem countable_dependence {I : Type} {f : (I → ℝ) → ℝ} (hf : Continuous f) :
    ∃ S : Set I, S.Countable ∧ DependsOn f S := by
  let g (n : ℕ) (x : I → Interval n) := f (fun i => (x i).val)
  have hg (n : ℕ) : Continuous (g n) :=
    hf.comp (continuous_pi fun i => continuous_subtypeVal.comp (continuous_apply i))
  choose S hc hs using fun n =>
    CompleteInvariance.exists_countable_dependsOn_of_compactSpace (g n) (hg n)
  refine ⟨⋃ n, S n, countable_iUnion hc, fun x y he => ?_⟩
  have heq (n : ℕ) : g n (fun i => clamp n (x i)) = g n (fun i => clamp n (y i)) :=
    hs n (fun i hi => congrArg (clamp n) (he i (mem_iUnion.mpr ⟨n, hi⟩)))
  exact tendsto_nhds_unique (hf.continuousAt.tendsto.comp (tendsto_clamp x))
    ((hf.continuousAt.tendsto.comp (tendsto_clamp y)).congr (fun n => (heq n).symm))

/-- For a continuous binary operation with real values one countable set controls both
input vectors. -/
theorem binary_dependence {I : Type} {f : (I → ℝ) × (I → ℝ) → ℝ} (hf : Continuous f) :
    ∃ S : Set I, S.Countable ∧ ∀ x y : (I → ℝ) × (I → ℝ),
      (∀ i ∈ S, x.1 i = y.1 i) → (∀ i ∈ S, x.2 i = y.2 i) → f x = f y := by
  let split (u : I ⊕ I → ℝ) := (fun i => u (.inl i), fun i => u (.inr i))
  have hsplit : Continuous split :=
    (continuous_pi fun i => continuous_apply (Sum.inl i : I ⊕ I)).prodMk
      (continuous_pi fun i => continuous_apply (Sum.inr i : I ⊕ I))
  obtain ⟨A, hc, ha⟩ := countable_dependence (hf.comp hsplit)
  let S := (Sum.elim id id : I ⊕ I → I) '' A
  refine ⟨S, hc.image _, fun x y h₁ h₂ => ?_⟩
  apply ha (x := Sum.elim x.1 x.2) (y := Sum.elim y.1 y.2)
  rintro (i | i) hi
  · exact h₁ i (mem_image_of_mem _ hi)
  · exact h₂ i (mem_image_of_mem _ hi)

end TopologyByExample.OpenProblems.Solutions.TbeOp1121

end
end _Consolidated_035

-- Source: TbeOp2348.lean
section _Consolidated_036

/-!
# TBE-OP-2348: a large `ω`-narrow quasitopological group of countable pseudocharacter (Tychonoff)

We disprove `ArhangelskiiTkachenkoGroups1.At524KappaNarrowTychonoffQuasiPseudocharCardBound`,
Open Problem 5.2.4 of Arhangel'skii--Tkachenko in the Tychonoff case.
Let `I = Set ℕ` and give `ℤ^I` the topology generated by the cylinders `{x | x i = c}` and
the sets `{x | ∀ i, x i ≠ f i}`. The subgroup `G` of bounded functions is a Tychonoff
quasitopological group, left `ω`-narrow, of countable pseudocharacter (`{x}` is the
intersection of the sets `{y | ∀ i, y i ≠ x i + k}`, `k ≠ 0`), and `#G ≥ 2^𝔠 > 2^ω`. The group
is abelian, so the same example refutes the two-sided reading of narrowness.

Source: A. V. Arhangel'skii and M. Tkachenko, *Topological Groups and Related Structures* (2008),
Open Problems 5.2.2-5.2.4, p. 302; the book was not read (statements from the catalogue).

The examples were proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by the
agents and by Lean. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2348

open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
  TopologyByExample.OpenProblems.Solutions.AvoidTopology

/-- The answer to Open Problem 5.2.4 of Arhangel'skii--Tkachenko (Tychonoff case) is negative. -/
theorem disproved : ¬ At524KappaNarrowTychonoffQuasiPseudocharCardBound := fun h =>
  (Avoid.two_pow_aleph0_lt_mk_bounded.not_ge (h ℵ₀ (Avoid.bounded (Set ℕ)) le_rfl
    (isQuasitopologicalGroup_subgroup Avoid.isQuasitopologicalGroup _) inferInstance
    Avoid.isLeftKappaNarrow_bounded Avoid.topPseudocharacter_bounded_le))

end TopologyByExample.OpenProblems.Solutions.TbeOp2348

end
end _Consolidated_036
