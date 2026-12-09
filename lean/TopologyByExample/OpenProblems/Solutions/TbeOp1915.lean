/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.Spaces.SorgenfreyLine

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
