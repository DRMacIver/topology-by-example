/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
import TopologyByExample.OpenProblems.Solutions.RealPowerBasis
import Mathlib.SetTheory.Cardinal.Subfield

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
not a derivation in ZFC (see `TopologyByExample.Forcing.Bridge.Basic`).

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
  simp [a, hv, hne] at hi

private theorem neg_part {I : Type} (m : S I ↪ I) (v : S I) (b : Bool) (i : I) :
    (part m v b).val i < 0 ↔ i = m v := by
  classical
  by_cases h : i = m v
  · simp only [part, h, ↓reduceIte, iff_true]
    cases b <;> simp only [Bool.false_eq_true, ↓reduceIte] <;>
      rw [sub_neg, max_lt_iff] <;> constructor <;>
      linarith [le_abs_self (v.val (m v)), neg_le_abs (v.val (m v)), abs_nonneg (v.val (m v))]
  · simp [part, h, not_lt_of_ge (le_max_right _ (0 : ℝ))]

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
      simp [f, hne] at hj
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
