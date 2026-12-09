/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.Solutions.Sapirovskii.Mapping
public import TopologyByExample.OpenProblems.Solutions.Sapirovskii.Converse

/-!
# TBE-OP-2647: compacta containing `ℕ*` or a point of countable `π`-character

TBE-OP-2647 (Rudin's problem B3, attributed to Smirnov) asks whether every nonempty compact
Hausdorff space contains a copy of `ℕ* = βℕ ∖ ℕ` or a point of countable `π`-character; the
catalogue records it as the question whether this is consistent with ZFC. The statement is
equivalent to the continuum hypothesis. Šapirovskiĭ (Russian Math. Surveys 35:3 (1980),
Corollary 1′) states this equivalence with `βℕ` in place of `ℕ*`; the two forms agree, since each
of `βℕ` and `ℕ*` embeds in the other.

* Under CH it holds: this is Šapirovskiĭ's theorem, through his mapping theorem onto
  `[0,1]^{ω₁}` (`of_ch`).
* Without CH it fails: the Cantor cube `2^{ω₁}` has no point of countable `π`-character, and it
  contains no copy of `ℕ*`, since an almost disjoint family of size `𝔠` gives `𝔠` pairwise
  disjoint nonempty open subsets of `ℕ*`, each containing the trace of a different basic open
  subset of the cube, while the cube has only `ℵ₁` basic open sets (`not_of_not_ch`). This is a
  direct argument for the `ℕ*` form of this half of Šapirovskiĭ's equivalence.

So the statement is equivalent to CH (`iff_ch`), and through the library's certificate for CH it is
expressed, in the ambient universe `ZFSet.{0}`, by a sentence of set theory independent of ZFC
(`independentOfZFC`). In particular the consistency question has a positive answer.

## Main results

* `continuum_le_mk_of_isEmbedding`: if `ℕ*` embeds in a Cantor cube `ι → Bool` with `ι` infinite,
  then `𝔠 ≤ #ι`.
* `of_ch`, `not_of_not_ch`, `iff_ch`.
* `independentOfZFC`, `consistentWithZFC`, `split`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2647

open Set Topology Cardinal TopologyByExample.Forcing TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.PearlTopologyProceedings2

/-! ### An almost disjoint family of size continuum -/

/-- The codes of the finite initial segments of a binary sequence `x`. For distinct `x` these sets
are almost disjoint. -/
def prefixCodes (x : ℕ → Bool) : Set ℕ :=
  range fun n : ℕ ↦ Encodable.encode (List.ofFn fun i : Fin n ↦ x i)

/-- Each set `prefixCodes x` is infinite. -/
theorem prefixCodes_infinite (x : ℕ → Bool) : (prefixCodes x).Infinite := by
  refine infinite_range_of_injective fun n m h ↦ ?_
  simpa using congrArg List.length (Encodable.encode_injective h)

/-- For distinct `x` and `y`, `prefixCodes x` and `prefixCodes y` have finite intersection. -/
theorem prefixCodes_inter_finite {x y : ℕ → Bool} (hxy : x ≠ y) :
    (prefixCodes x ∩ prefixCodes y).Finite := by
  obtain ⟨k, hk⟩ := Function.ne_iff.1 hxy
  refine ((Finset.range (k + 1)).finite_toSet.image
    fun n : ℕ ↦ Encodable.encode (List.ofFn fun i : Fin n ↦ x i)).subset ?_
  rintro _ ⟨⟨n, rfl⟩, ⟨m, hm⟩⟩
  refine ⟨n, ?_, rfl⟩
  have h := Encodable.encode_injective hm
  have hnm : m = n := by simpa using congrArg List.length h
  subst hnm
  have hfun := List.ofFn_injective h
  simp only [Finset.coe_range, mem_Iio]
  by_contra hlt
  exact hk (congrFun hfun ⟨k, by omega⟩).symm

/-! ### `ℕ*` -/

/-- An infinite subset of `ℕ` belongs to some free ultrafilter. -/
theorem exists_mem_of_infinite {A : Set ℕ} (hA : A.Infinite) :
    ∃ u : BetaNatRemainder, A ∈ (u.val : Filter ℕ) := by
  have : (Filter.cofinite ⊓ Filter.principal A).NeBot :=
    Filter.cofinite_inf_principal_neBot_iff.2 hA
  have hle := Ultrafilter.of_le (Filter.cofinite ⊓ Filter.principal A)
  exact ⟨⟨Ultrafilter.of _, hle.trans inf_le_left⟩,
    Filter.le_principal_iff.1 (hle.trans inf_le_right)⟩

/-- Two sets with finite intersection do not both belong to a free ultrafilter. -/
theorem not_mem_and_mem_of_inter_finite {A B : Set ℕ} (hAB : (A ∩ B).Finite)
    (u : BetaNatRemainder) : ¬ (A ∈ (u.val : Filter ℕ) ∧ B ∈ (u.val : Filter ℕ)) := by
  rintro ⟨hA, hB⟩
  have hc : (A ∩ B)ᶜ ∈ (u.val : Filter ℕ) := u.property hAB.compl_mem_cofinite
  obtain ⟨n, ⟨hnA, hnB⟩, hn⟩ :=
    Filter.nonempty_of_mem (Filter.inter_mem (Filter.inter_mem hA hB) hc)
  exact hn ⟨hnA, hnB⟩

/-- The sets `{u ∈ ℕ* | A ∈ u}` are open. -/
theorem isOpen_setOf_mem (A : Set ℕ) :
    IsOpen {u : BetaNatRemainder | A ∈ (u.val : Filter ℕ)} :=
  (ultrafilter_isOpen_basic A).preimage continuous_subtypeVal

/-! ### `ℕ*` does not embed in a small Cantor cube -/

/-- The basic clopen subset of a Cantor cube fixing the coordinates listed in `G`. -/
def cylinder {ι : Type} (G : Finset (ι × Bool)) : Set (ι → Bool) :=
  {y | ∀ p ∈ G, y p.1 = p.2}

/-- If `ℕ*` embeds in the Cantor cube `ι → Bool` with `ι` infinite, then `𝔠 ≤ #ι`: the `𝔠`
pairwise disjoint nonempty open sets of `ℕ*` coming from an almost disjoint family give
distinct basic open sets of the cube. -/
theorem continuum_le_mk_of_isEmbedding {ι : Type} [Infinite ι] {e : BetaNatRemainder → ι → Bool}
    (he : IsEmbedding e) : 𝔠 ≤ #ι := by
  classical
  have key : ∀ x : ℕ → Bool, ∃ G : Finset (ι × Bool), ∃ u : BetaNatRemainder,
      e u ∈ cylinder G ∧ e ⁻¹' cylinder G ⊆ {v | prefixCodes x ∈ (v.val : Filter ℕ)} := by
    intro x
    obtain ⟨u, hu⟩ := exists_mem_of_infinite (prefixCodes_infinite x)
    obtain ⟨V, hV, hVe⟩ := he.isInducing.isOpen_iff.1 (isOpen_setOf_mem (prefixCodes x))
    have heu : e u ∈ V := by
      change u ∈ e ⁻¹' V
      rw [hVe]
      exact hu
    obtain ⟨I, w, hw, hIV⟩ := isOpen_pi_iff.1 hV (e u) heu
    refine ⟨I.image fun i ↦ (i, e u i), u, ?_, ?_⟩
    · intro p hp
      obtain ⟨i, -, rfl⟩ := Finset.mem_image.1 hp
      rfl
    · intro v hv
      rw [← hVe]
      refine hIV fun i hi ↦ ?_
      have := hv (i, e u i) (Finset.mem_image.2 ⟨i, hi, rfl⟩)
      simp only at this
      rw [this]
      exact (hw i hi).2
  choose g u hu hsub using key
  have hinj : Function.Injective g := by
    intro x y hxy
    by_contra hne
    refine not_mem_and_mem_of_inter_finite (prefixCodes_inter_finite hne) (u x) ⟨?_, ?_⟩
    · exact hsub x (hu x)
    · exact hsub y (show e (u x) ∈ cylinder (g y) from hxy ▸ hu x)
  calc 𝔠 = #(ℕ → Bool) := by simp
    _ ≤ #(Finset (ι × Bool)) := mk_le_of_injective hinj
    _ = #ι := by
      rw [mk_finset_of_infinite, mk_prod, lift_id, lift_id, mk_bool]
      exact Cardinal.mul_eq_left (aleph0_le_mk ι)
        (Cardinal.ofNat_lt_aleph0.le.trans (aleph0_le_mk ι)) two_ne_zero

/-! ### The equivalence with CH -/

/-- The type `OmegaOne` of countable ordinals has cardinality `ℵ₁`. -/
theorem mk_omegaOne : #OmegaOne = aleph 1 := by
  change #(Ordinal.omega 1).ToType = _
  rw [mk_toType, Ordinal.card_omega]

/-- Under CH every nonempty compact Hausdorff space contains `ℕ*` or a point of countable
`π`-character (Šapirovskiĭ). -/
theorem of_ch (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    RudinB3CompactContainsBetaNatRemainderOrCountablePiChar := by
  intro X _ hne _ _
  exact Sapirovskii.exists_isEmbedding_betaNatRemainder_or_topPiCharacterAt_le_aleph0 h

/-- Without CH the Cantor cube `2^{ω₁}` contains neither `ℕ*` nor a point of countable
`π`-character. -/
theorem not_of_not_ch (h : ¬ Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ RudinB3CompactContainsBetaNatRemainderOrCountablePiChar := by
  intro hP
  have hlt : ℵ₀ < #OmegaOne := mk_omegaOne ▸ aleph0_lt_aleph_one
  rcases hP (OmegaOne → Bool) ⟨fun _ ↦ false⟩ inferInstance inferInstance with ⟨e, he⟩ | ⟨x, hx⟩
  · have : Infinite OmegaOne := infinite_iff.2 hlt.le
    exact h (le_antisymm (mk_omegaOne ▸ continuum_le_mk_of_isEmbedding he)
      aleph_one_le_continuum)
  · exact absurd (hx.trans_lt hlt)
      (not_lt.2 (Sapirovskii.le_topPiCharacterAt_cantorCube hlt x))

/-- TBE-OP-2647 is equivalent to the continuum hypothesis. -/
theorem iff_ch :
    RudinB3CompactContainsBetaNatRemainderOrCountablePiChar ↔
      Cardinal.continuum.{0} = Cardinal.aleph 1 :=
  ⟨fun hP ↦ by_contra fun h ↦ not_of_not_ch h hP, of_ch⟩

/-- TBE-OP-2647 is expressed, in the ambient universe `ZFSet.{0}`, by a sentence of set theory
(the library's sentence for CH) that holds in one countable transitive model of ZFC and fails in
another. -/
def independentOfZFC :
    IndependentOfZFC RudinB3CompactContainsBetaNatRemainderOrCountablePiChar :=
  chIndependentOfZFC.congr iff_ch.symm

/-- TBE-OP-2647 is expressed, in the ambient universe `ZFSet.{0}`, by a sentence of set theory
that holds in a countable transitive model of ZFC: the consistency question has a positive
answer. -/
def consistentWithZFC :
    ConsistentWithZFC RudinB3CompactContainsBetaNatRemainderOrCountablePiChar :=
  independentOfZFC.toConsistentWithZFC

/-- TBE-OP-2647 holds under CH and fails under its negation, both certified consistent with
ZFC. -/
def split :
    SplitByConsistentHypotheses RudinB3CompactContainsBetaNatRemainderOrCountablePiChar :=
  .ofIndependent chIndependentOfZFC of_ch not_of_not_ch

end TopologyByExample.OpenProblems.Solutions.TbeOp2647
