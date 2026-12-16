/-
Copyright (c) 2026 Lucas Wiman, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.Completion
public import TopologyByExample.Spaces.RealAndMetric.Bundle02
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Morita.Bundle01
public import TopologyByExample.Theorems.Morita.Bundle02
public import TopologyByExample.Theorems.Separation.Bundle01

/-!
# `TopologyByExample.Theorems.Morita.Bundle03`

Consolidated from 7 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.Morita.PerfectlyNormal
section _Consolidated_001

/-!
# A space satisfying the hypothesis of Morita's conjecture M(b) is perfectly normal

Let `X` be a `T₁` space and `A ⊆ X` a closed set that is not a countable intersection of open
sets. We show that `X × BingH (Aᶜ)` is not normal, where `BingH (Aᶜ)` is Bing's Example H over
the label set `X \ A`. Since Bing's Example H is a test space for Morita's conjecture M(b) (it is
normal and `T₁`, and its products with metrizable spaces are normal), every normal `T₁` space
satisfying the hypothesis `MoritaBHyp` of M(b) has all its closed sets `G_δ`, so it is perfectly
normal. The same then holds for its square.

The proof shows that the disjoint closed sets `C = {(p, point p) | p ∉ A}` and
`D = A × {point p | p ∉ A}` cannot be separated. Let `O ⊇ C` be open, and for each label `p`
choose a neighbourhood `G p` of `p` and a spike `spike (point p) (r p) (n p)` with
`G p × spike (point p) (r p) (n p) ⊆ O`. Splitting the labels according to the size `i` of the
finite coordinate set `r p` gives countably many pieces. If no piece had a closure point in `A`,
`A` would be the intersection of the complements of the closures of the pieces, hence `G_δ`; so
some piece `P i` accumulates at a point `x₀ ∈ A`. Take an ultrafilter `u` on the labels that
contains `P i` and the traces of all neighbourhoods of `x₀`. The coordinates `q` with
`q ∈ r p` for `u`-almost all `p` form a root of at most `i` elements; fixing the pattern of
membership of the labels in the members of the root on a set in `u`, and avoiding the remaining
coordinates of a given basic neighbourhood of `(x₀, point p*)`, the intersection property of
Bing's Example H yields a point of `O` in that neighbourhood. Hence `(x₀, point p*) ∈ D` lies in
the closure of `O`.

## Main results

* `TopologyByExample.Morita.not_normalSpace_prod_bingH_of_not_isGδ`: the non-normality theorem.
* `TopologyByExample.Morita.perfectlyNormalSpace_of_moritaB_hyp`.
* `TopologyByExample.Morita.perfectlyNormalSpace_prod_self_of_moritaB_hyp`.

## References

* R. H. Bing, *Metrization of topological spaces*, Canad. J. Math. 3 (1951), Example H.
* K. Chiba's 1985 thesis, read; it proves the non-normality statement for Fréchet spaces by a
  subsequence and Δ-system argument, and attributes the general statement to K. Chiba (1976).
* K. Chiba, T. C. Przymusiński and M. E. Rudin, *Normality of product spaces and Morita's
  conjectures*, Topology Appl. 22 (1986), 19–32, Theorem 2: normality of `X × H(κ)` for a
  Bing-type space `H(κ)` with `κ ≥ |X|` implies perfect paracompactness. Our statement uses
  Example H over the label set `X \ A`, and the proof is our own.

The ultrafilter argument and the general statement in this form are our reconstruction of that
ZFC theorem, not claimed to be new. This file is used in the proof of Morita's conjecture M(b)
(catalogue problem TBE-OP-0042) in `TopologyByExample.OpenProblems.Solutions.Morita.ConjecturesBC`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Morita

/-- **Bing–Chiba.** If `A` is a closed set of a `T₁` space `X` that is not `G_δ`, then the
product of `X` with Bing's Example H over the label set `X \ A` is not normal. -/
theorem not_normalSpace_prod_bingH_of_not_isGδ {X : Type} [TopologicalSpace X] [T1Space X]
    {A : Set X} (hA : IsClosed A) (hnot : ¬ IsGδ A) : ¬ NormalSpace (X × BingH ↥(Aᶜ)) := by
  classical
  intro hN
  let C : Set (X × BingH ↥(Aᶜ)) := range fun p : ↥(Aᶜ) ↦ ((p : X), BingH.point p)
  let D : Set (X × BingH ↥(Aᶜ)) := A ×ˢ range BingH.point
  have hD : IsClosed D := hA.prod BingH.isClosed_principals
  have hC : IsClosed C := by
    refine isOpen_compl_iff.1 (isOpen_iff_mem_nhds.2 fun ⟨z1, z2⟩ hz ↦ ?_)
    by_cases hzp : z2 ∈ range BingH.point
    · obtain ⟨p, rfl⟩ := hzp
      have hzp : z1 ≠ p := fun he ↦ hz ⟨p, by rw [he]⟩
      refine mem_of_superset (prod_mem_nhds (isOpen_compl_singleton.mem_nhds hzp)
        ((BingH.isOpen_spike p ∅ 0).mem_nhds (mem_union_left _ rfl))) ?_
      rintro w ⟨hw1, hw2⟩ ⟨p', hp'⟩
      rw [← hp'] at hw1 hw2
      rw [BingH.point_mem_spike_iff] at hw2
      exact hw1 (show (p' : X) = p from congrArg Subtype.val (BingH.point_injective hw2))
    · refine mem_of_superset (prod_mem_nhds univ_mem
        ((BingH.isOpen_singleton_of_not_principal hzp).mem_nhds rfl)) ?_
      rintro w ⟨-, hw2⟩ ⟨p', hp'⟩
      rw [← hp'] at hw2
      exact hzp ⟨p', hw2⟩
  have hCD : Disjoint C D := by
    refine disjoint_left.2 ?_
    rintro _ ⟨p, rfl⟩ ⟨hp, -⟩
    exact p.property hp
  obtain ⟨O, V, hO, hV, hCO, hDV, hOV⟩ := normal_separation hC hD hCD
  -- boxes inside `O` around the points of `C`
  have key : ∀ p : ↥(Aᶜ), ∃ G ∈ 𝓝 (p : X), ∃ a : Finset (Set ↥(Aᶜ)) × ℕ,
      G ×ˢ BingH.spike (BingH.point p) a.1 a.2 ⊆ O := by
    intro p
    have hmem : O ∈ 𝓝 ((p : X), BingH.point p) := hO.mem_nhds (hCO ⟨p, rfl⟩)
    obtain ⟨⟨G, a⟩, ⟨hG0, -⟩, hsub⟩ :=
      ((𝓝 (p : X)).basis_sets.prod_nhds (BingH.nhds_point p)).mem_iff.1 hmem
    exact ⟨G, hG0, a, hsub⟩
  choose G hGp a hsub using key
  -- some piece of the partition by the size of the coordinate set accumulates in `A`
  let Pc : ℕ → Set ↥(Aᶜ) := fun i ↦ {p | (a p).1.card = i}
  obtain ⟨i, x₀, hx₀A, hx₀⟩ : ∃ i, ∃ x₀ ∈ A, x₀ ∈ closure (((↑) : ↥(Aᶜ) → X) '' Pc i) := by
    by_contra hcon
    push Not at hcon
    refine hnot ?_
    have he : A = ⋂ i, (closure (((↑) : ↥(Aᶜ) → X) '' Pc i))ᶜ := by
      ext x
      refine ⟨fun hx ↦ mem_iInter.2 fun i ↦ hcon i x hx, fun hx ↦ ?_⟩
      by_contra hxA
      exact mem_iInter.1 hx (a ⟨x, hxA⟩).1.card
        (subset_closure ⟨⟨x, hxA⟩, rfl, rfl⟩)
    rw [he]
    exact IsGδ.iInter_of_isOpen fun i ↦ isClosed_closure.isOpen_compl
  -- an ultrafilter on the piece, finer than the traces of the neighbourhoods of `x₀`
  let F : Filter ↥(Aᶜ) := comap ((↑) : ↥(Aᶜ) → X) (𝓝 x₀) ⊓ 𝓟 (Pc i)
  have hF : F.NeBot := by
    refine inf_principal_neBot_iff.2 fun W hW ↦ ?_
    obtain ⟨t, ht, htW⟩ := mem_comap.1 hW
    obtain ⟨_, hxt, ⟨p, hp, rfl⟩⟩ := mem_closure_iff_nhds.1 hx₀ t ht
    exact ⟨p, htW hxt, hp⟩
  let u : Ultrafilter ↥(Aᶜ) := Ultrafilter.of F
  have huF : (u : Filter ↥(Aᶜ)) ≤ F := Ultrafilter.of_le F
  have hPu : Pc i ∈ u := huF (mem_inf_of_right (mem_principal_self _))
  have hUu : ∀ U ∈ 𝓝 x₀, ((↑) : ↥(Aᶜ) → X) ⁻¹' U ∈ u := fun U hU ↦
    huF (mem_inf_of_left (preimage_mem_comap hU))
  -- the root: coordinates used by `u`-almost all labels
  let R : Set (Set ↥(Aᶜ)) := {q | {p | q ∈ (a p).1} ∈ u}
  have hR : R.Finite := by
    by_contra hinf
    obtain ⟨t, htR, htc⟩ := Set.Infinite.exists_subset_card_eq hinf (i + 1)
    have hmem : (⋂ q ∈ (t : Set (Set ↥(Aᶜ))), {p | q ∈ (a p).1}) ∩ Pc i ∈ u :=
      inter_mem ((biInter_mem t.finite_toSet).2 fun q hq ↦ htR hq) hPu
    obtain ⟨p, hpt, hpi⟩ := Ultrafilter.nonempty_of_mem hmem
    have hsub : t ⊆ (a p).1 := fun q hq ↦ mem_iInter₂.1 hpt q hq
    have := Finset.card_le_card hsub
    change (a p).1.card = i at hpi
    omega
  -- fix the membership pattern of the labels on the root
  let τ : Set ↥(Aᶜ) → Prop := fun q ↦ q ∈ u
  let Pstar : Set ↥(Aᶜ) := ⋂ q ∈ R, {p | p ∈ q ↔ τ q}
  have hPstar : Pstar ∈ u := by
    refine (biInter_mem hR).2 fun q _ ↦ ?_
    by_cases hq : τ q
    · exact mem_of_superset hq fun p hp ↦ iff_of_true hp hq
    · exact mem_of_superset (Ultrafilter.compl_mem_iff_notMem.2 hq)
        fun p hp ↦ iff_of_false hp hq
  obtain ⟨pstar, hpstar⟩ := Ultrafilter.nonempty_of_mem hPstar
  -- `(x₀, point pstar) ∈ D` lies in the closure of `O`
  have hcl : (x₀, BingH.point pstar) ∈ closure O := by
    refine (mem_closure_iff_nhds_basis
      ((𝓝 x₀).basis_sets.prod_nhds (BingH.nhds_point pstar))).2 ?_
    rintro ⟨U, b⟩ ⟨hU, -⟩
    let S : Set ↥(Aᶜ) :=
      Pstar ∩ ((↑) ⁻¹' U ∩ ⋂ q ∈ (b.1 : Set (Set ↥(Aᶜ))), {p | q ∈ R ∨ q ∉ (a p).1})
    have hS : S ∈ u := by
      refine inter_mem hPstar (inter_mem (hUu U hU) ?_)
      refine (biInter_mem b.1.finite_toSet).2 fun q _ ↦ ?_
      by_cases hq : q ∈ R
      · exact mem_of_superset univ_mem fun p _ ↦ Or.inl hq
      · exact mem_of_superset (Ultrafilter.compl_mem_iff_notMem.2 hq) fun p hp ↦ Or.inr hp
    obtain ⟨p, hpP, hpU, hpb⟩ := Ultrafilter.nonempty_of_mem hS
    have hagree : ∀ q ∈ b.1, q ∈ (a p).1 → (pstar ∈ q ↔ p ∈ q) := by
      intro q hq hqp
      have hqR : q ∈ R := (mem_iInter₂.1 hpb q hq).resolve_right (not_not.2 hqp)
      exact (mem_iInter₂.1 hpstar q hqR).trans (mem_iInter₂.1 hpP q hqR).symm
    obtain ⟨z, hz1, hz2⟩ := BingH.tail_inter_tail_nonempty b.2 (a p).2 hagree
    exact ⟨((p : X), z), hsub p ⟨mem_of_mem_nhds (hGp p), Or.inr hz2⟩, hpU, Or.inr hz1⟩
  obtain ⟨w, hwV, hwO⟩ :=
    mem_closure_iff.1 hcl V hV (hDV ⟨hx₀A, mem_range_self pstar⟩)
  exact disjoint_left.1 hOV hwO hwV

/-- **A space satisfying the hypothesis of M(b) is perfectly normal.** Every closed set of a
normal `T₁` space satisfying `MoritaBHyp` is `G_δ`, since its product with Bing's Example H over
the complement is normal. -/
theorem perfectlyNormalSpace_of_moritaB_hyp {X : Type} [TopologicalSpace X] [NormalSpace X]
    [T1Space X] (hX : MoritaBHyp X) : PerfectlyNormalSpace X where
  closed_gdelta := fun A hA ↦ by
    by_contra hnot
    exact not_normalSpace_prod_bingH_of_not_isGδ hA hnot
      (hX (BingH ↥(Aᶜ)) inferInstance inferInstance fun M _ _ ↦
        BingH.normalSpace_prod_metrizable M)

/-- A normal `T₁` space satisfying `MoritaBHyp` is itself a test space, so its square is
normal. -/
theorem normalSpace_prod_self_of_moritaB_hyp {X : Type} [TopologicalSpace X] [NormalSpace X]
    [T1Space X] (hX : MoritaBHyp X) : NormalSpace (X × X) :=
  hX X inferInstance inferInstance fun M _ _ ↦
    hX M inferInstance inferInstance fun _ _ _ ↦ inferInstance

/-- **The square of a space satisfying the hypothesis of M(b) is perfectly normal.** -/
theorem perfectlyNormalSpace_prod_self_of_moritaB_hyp {X : Type} [TopologicalSpace X]
    [NormalSpace X] [T1Space X] (hX : MoritaBHyp X) : PerfectlyNormalSpace (X × X) :=
  have := normalSpace_prod_self_of_moritaB_hyp hX
  perfectlyNormalSpace_of_moritaB_hyp hX.prod_self

end TopologyByExample.Morita

end
end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.Morita.Statements
section _Consolidated_002

/-!
# Normal product characterizations of metrizability

These definitions were written by Antigravity (Google's AI model) and factored out by
Codex (OpenAI's AI model) under the direction of David R. MacIver, who reviews this file
and is responsible for it.
-/

@[expose] public section

open Set TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.Morita

/-- Morita's conjecture M(b) [van-mill-reed-1990-open-problems, Ch. 10, M(b), p. 189]: is a normal
`T₁` space `X` metrizable whenever `X × Y` is normal for every normal `T₁` space `Y` whose product
with every metrizable space is normal? -/
def MoritaConjectureB : Prop :=
  ∀ (X : Type) [TopologicalSpace X], NormalSpace X → T1Space X →
    (∀ (Y : Type) [TopologicalSpace Y], NormalSpace Y → T1Space Y →
      (∀ (M : Type) [TopologicalSpace M], MetrizableSpace M → NormalSpace (Y × M)) →
      NormalSpace (X × Y)) →
    MetrizableSpace X

/-- Morita's conjecture M(c) [van-mill-reed-1990-open-problems, Ch. 10, M(c), p. 189]: is a normal
`T₁` space `X` metrizable and `σ`-locally compact whenever `X × Y` is normal for every normal `T₁`
countably paracompact space `Y`? -/
def MoritaConjectureC : Prop :=
  ∀ (X : Type) [TopologicalSpace X], NormalSpace X → T1Space X →
    (∀ (Y : Type) [TopologicalSpace Y], NormalSpace Y → T1Space Y →
      CountablyParacompactSpace Y → NormalSpace (X × Y)) →
    MetrizableSpace X ∧
      ∃ F : ℕ → Set X, (∀ n, IsClosed (F n) ∧ LocallyCompactSpace (F n)) ∧ ⋃ n, F n = univ

end TopologyByExample.Morita

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.Morita.Reduction
section _Consolidated_003

/-!
# Morita's conjecture M(b) implies M(c), modulo two classical constructions

K. Morita stated three conjectures on normality of products. This file shows that M(b) implies
M(c), assuming two classical results taken as hypotheses; both are proved in other files, and
`TopologyByExample.OpenProblems.Solutions.Morita.BImpliesC` combines everything into an
implication with no hypotheses.

* `TopologyByExample.Morita.MichaelTypeHyp`: for a subset `A` of a metric space that is not a
  countable union of closed subsets of the ambient space contained in `A`, there is a normal
  `T₁` countably paracompact space `Y` with `A × Y` not normal (a generalised Michael line);
* `TopologyByExample.Morita.HurewiczHyp`: a complete metric space that is not a countable union
  of closed locally compact subspaces contains a closed copy of the irrationals `ℕ → ℕ`
  (a theorem of Hurewicz type).

The argument is as follows. If every product `X × Y` with `Y` normal `T₁` countably paracompact
is normal, then so is every product with `Y` normal `T₁` and normal in product with every
metrizable space, since such `Y` is countably paracompact (its product with the unit interval is
normal). Hence M(b) makes `X` metrizable. Embed `X` densely in its completion `M₀`. If the image
`A` of `X` were not a countable union of `M₀`-closed subsets of `A`, the first hypothesis would
give a `Y` with `X × Y` not normal. So `A` is such a union of complete pieces `Fₙ`. If one piece
were not `σ`-locally compact, the second hypothesis would put a closed copy of the irrationals in
`X`, and then the product of `X` with the Michael line (which is paracompact Hausdorff) would
contain the non-normal closed subspace (irrationals) × (Michael line). So every piece is
`σ`-locally compact, and so is `X`.

## Main results

* `TopologyByExample.Morita.countablyParacompactSpace_of_forall_metrizable_normal`
* `TopologyByExample.Morita.metrizableSpace_of_moritaConjectureB`
* `TopologyByExample.Morita.sigmaLocallyCompact_of_forall_normal_prod`
* `TopologyByExample.Morita.moritaConjectureC_of_moritaConjectureB_of_hyps`

## Status and references

This file does not prove M(b) (catalogue problem TBE-OP-0042) or M(c) (TBE-OP-0066); both are
proved in `TopologyByExample.OpenProblems.Solutions.Morita.ConjecturesBC`.

* K. Morita, "Some problems on normality of products of spaces", Fourth Prague Topological
  Symposium, 1976, Part B (1977), 296–297 (the conjectures; not read).
* M. E. Rudin, "Some conjectures", in Open Problems in Topology (1990), Ch. 10, p. 189 (read;
  reports that Morita proved that M(b) implies M(c)). Morita's own proof was not read; the
  argument here is our own reconstruction and may differ from his. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Morita

/-- The generalised Michael line, as a hypothesis: for a subset `A` of a metric space that is not
covered by countably many closed subsets of the ambient space contained in `A`, some normal `T₁`
countably paracompact space has non-normal product with `A`. -/
def MichaelTypeHyp : Prop :=
  ∀ (M : Type) [MetricSpace M] (A : Set M),
    (¬ ∃ F : ℕ → Set M, (∀ n, IsClosed (F n)) ∧ (∀ n, F n ⊆ A) ∧ A ⊆ ⋃ n, F n) →
    ∃ (Y : Type) (_ : TopologicalSpace Y), NormalSpace Y ∧ T1Space Y ∧
      CountablyParacompactSpace Y ∧ ¬ NormalSpace (A × Y)

/-- The Hurewicz-type theorem, as a hypothesis: a complete metric space that is not a countable
union of closed locally compact subspaces contains a closed copy of the irrationals. -/
def HurewiczHyp : Prop :=
  ∀ (X : Type) [MetricSpace X] [CompleteSpace X],
    (¬ ∃ F : ℕ → Set X, (∀ n, IsClosed (F n) ∧ LocallyCompactSpace (F n)) ∧ ⋃ n, F n = univ) →
    ∃ e : (ℕ → ℕ) → X, IsClosedEmbedding e

/-- A space whose product with every metrizable space is normal is countably paracompact. -/
theorem countablyParacompactSpace_of_forall_metrizable_normal {Y : Type*} [TopologicalSpace Y]
    (h : ∀ (M : Type) [TopologicalSpace M], MetrizableSpace M → NormalSpace (Y × M)) :
    CountablyParacompactSpace Y :=
  have := h unitInterval inferInstance
  countablyParacompactSpace_of_normalSpace_prod_unitInterval

/-- The hypothesis of M(c) implies the hypothesis of M(b). -/
theorem forall_normal_prod_of_forall_countablyParacompact {X : Type} [TopologicalSpace X]
    (hC : ∀ (Y : Type) [TopologicalSpace Y], NormalSpace Y → T1Space Y →
      CountablyParacompactSpace Y → NormalSpace (X × Y)) :
    ∀ (Y : Type) [TopologicalSpace Y], NormalSpace Y → T1Space Y →
      (∀ (M : Type) [TopologicalSpace M], MetrizableSpace M → NormalSpace (Y × M)) →
      NormalSpace (X × Y) := fun Y _ hN hT hM ↦
  hC Y hN hT (countablyParacompactSpace_of_forall_metrizable_normal hM)

/-- Under M(b), a normal `T₁` space whose product with every normal `T₁` countably paracompact
space is normal is metrizable. -/
theorem metrizableSpace_of_moritaConjectureB
    (hB : TopologyByExample.Morita.MoritaConjectureB)
    (X : Type) [TopologicalSpace X] (hN : NormalSpace X) (hT : T1Space X)
    (hC : ∀ (Y : Type) [TopologicalSpace Y], NormalSpace Y → T1Space Y →
      CountablyParacompactSpace Y → NormalSpace (X × Y)) :
    MetrizableSpace X :=
  hB X hN hT (forall_normal_prod_of_forall_countablyParacompact hC)

/-- A space satisfying the hypothesis of M(b) has normal product with every metrizable space,
since metrizable spaces themselves belong to the test class of M(b). -/
theorem normalSpace_prod_metrizable_of_hypB {X : Type} [TopologicalSpace X]
    (hB : ∀ (Y : Type) [TopologicalSpace Y], NormalSpace Y → T1Space Y →
      (∀ (M : Type) [TopologicalSpace M], MetrizableSpace M → NormalSpace (Y × M)) →
      NormalSpace (X × Y))
    (M : Type) [TopologicalSpace M] [MetrizableSpace M] : NormalSpace (X × M) := by
  let := metrizableSpaceMetric M
  refine hB M inferInstance inferInstance fun M' _ _ ↦ ?_
  let := metrizableSpaceMetric M'
  infer_instance

/-- A closed embedding of the irrationals into `X` is incompatible with normality of every
product of `X` with a normal `T₁` countably paracompact space. -/
theorem not_isClosedEmbedding_irrationals {X : Type} [TopologicalSpace X]
    (hC : ∀ (Y : Type) [TopologicalSpace Y], NormalSpace Y → T1Space Y →
      CountablyParacompactSpace Y → NormalSpace (X × Y))
    {g : (ℕ → ℕ) → X} (hg : IsClosedEmbedding g) : False := by
  have := hC MichaelLine inferInstance inferInstance inferInstance
  have : NormalSpace ((ℕ → ℕ) × MichaelLine) :=
    (hg.prodMap IsClosedEmbedding.id).normalSpace
  exact MichaelLineTimesIrrationals.not_normalSpace
    (Homeomorph.prodComm (ℕ → ℕ) MichaelLine).normalSpace

/-- Granting the generalised Michael line and the Hurewicz-type theorem, a metrizable space whose
product with every normal `T₁` countably paracompact space is normal is `σ`-locally compact. -/
theorem sigmaLocallyCompact_of_forall_normal_prod (hM : MichaelTypeHyp) (hH : HurewiczHyp)
    {X : Type} [TopologicalSpace X] [MetrizableSpace X]
    (hC : ∀ (Y : Type) [TopologicalSpace Y], NormalSpace Y → T1Space Y →
      CountablyParacompactSpace Y → NormalSpace (X × Y)) :
    ∃ F : ℕ → Set X, (∀ n, IsClosed (F n) ∧ LocallyCompactSpace (F n)) ∧ ⋃ n, F n = univ := by
  let := metrizableSpaceMetric X
  set M₀ := UniformSpace.Completion X
  have hemb : IsEmbedding ((↑) : X → M₀) := UniformSpace.Completion.isUniformEmbedding_coe X
    |>.isEmbedding
  set A : Set M₀ := range ((↑) : X → M₀)
  by_cases hA : ∃ F : ℕ → Set M₀, (∀ n, IsClosed (F n)) ∧ (∀ n, F n ⊆ A) ∧ A ⊆ ⋃ n, F n
  swap
  · obtain ⟨Y, _, hYN, hYT, hYC, hY⟩ := hM M₀ A hA
    have := hC Y hYN hYT hYC
    exact (hY ((hemb.toHomeomorph.prodCongr (Homeomorph.refl Y)).normalSpace)).elim
  obtain ⟨F, hFc, hFA, hAF⟩ := hA
  by_cases hσ : ∀ n, ∃ G : ℕ → Set (F n),
      (∀ m, IsClosed (G m) ∧ LocallyCompactSpace (G m)) ∧ ⋃ m, G m = univ
  swap
  · push Not at hσ
    obtain ⟨n, hn⟩ := hσ
    have : CompleteSpace (F n) := (hFc n).completeSpace_coe
    obtain ⟨e, he⟩ := hH (F n) (by push Not; exact hn)
    have hx : ∀ f, ∃ x : X, (x : M₀) = e f := fun f ↦ hFA n (e f).property
    choose g hg using hx
    have hcomp : ((↑) : X → M₀) ∘ g = Subtype.val ∘ e := funext hg
    have he' : IsClosedEmbedding (Subtype.val ∘ e) :=
      (hFc n).isClosedEmbedding_subtypeVal.comp he
    refine (not_isClosedEmbedding_irrationals hC (g := g) ⟨⟨?_, ?_⟩, ?_⟩).elim
    · exact (hemb.isInducing.of_comp_iff).1 (hcomp ▸ he'.isInducing)
    · exact fun a b hab ↦ he'.injective (by simp only [Function.comp_apply, ← hg, hab])
    · have : range g = (↑) ⁻¹' range (Subtype.val ∘ e) := by
        ext x
        constructor
        · rintro ⟨f, rfl⟩
          exact ⟨f, (congrFun hcomp f).symm⟩
        · rintro ⟨f, hf⟩
          exact ⟨f, hemb.injective ((congrFun hcomp f).trans hf)⟩
      rw [this]
      exact he'.isClosed_range.preimage hemb.continuous
  choose G hG hGu using hσ
  set P : ℕ → ℕ → Set X := fun n m ↦ (↑) ⁻¹' (Subtype.val '' G n m)
  have hPc : ∀ n m, IsClosed (P n m) := fun n m ↦
    ((hFc n).isClosedEmbedding_subtypeVal.isClosedMap _ (hG n m).1).preimage hemb.continuous
  have hPl : ∀ n m, LocallyCompactSpace (P n m) := by
    intro n m
    have := (hG n m).2
    have hmem : ∀ x : P n m, ∃ y ∈ G n m, (y : M₀) = x.val := fun x ↦ x.property
    choose φ hφG hφ using hmem
    let ψ : P n m → G n m := fun x ↦ ⟨φ x, hφG x⟩
    have hcomp : (Subtype.val ∘ Subtype.val) ∘ ψ = (↑) ∘ Subtype.val := funext hφ
    have hind : IsInducing ((Subtype.val ∘ Subtype.val : G n m → M₀)) :=
      IsInducing.subtypeVal.comp IsInducing.subtypeVal
    have hψ : IsInducing ψ :=
      hind.of_comp_iff.1 (hcomp ▸ hemb.isInducing.comp IsInducing.subtypeVal)
    have hinj : Function.Injective ψ := fun a b hab ↦ Subtype.ext <| hemb.injective <| by
      rw [← hφ, ← hφ]; exact congrArg (fun z : G n m ↦ (z : F n).val) hab
    have hsurj : Function.Surjective ψ := by
      rintro ⟨y, hy⟩
      obtain ⟨x, hx⟩ := hFA n y.property
      refine ⟨⟨x, y, hy, hx.symm⟩, Subtype.ext (Subtype.ext ?_)⟩
      exact (hφ _).trans hx
    exact IsClosedEmbedding.locallyCompactSpace
      ⟨⟨hψ, hinj⟩, by rw [hsurj.range_eq]; exact isClosed_univ⟩
  refine ⟨fun k ↦ P k.unpair.1 k.unpair.2, fun k ↦ ⟨hPc _ _, hPl _ _⟩, ?_⟩
  refine eq_univ_of_forall fun x ↦ ?_
  obtain ⟨n, hn⟩ := mem_iUnion.1 (hAF ⟨x, rfl⟩)
  obtain ⟨m, hm⟩ := mem_iUnion.1 ((hGu n).symm ▸ mem_univ (⟨x, hn⟩ : F n))
  exact mem_iUnion.2 ⟨Nat.pair n m, by simpa using ⟨⟨x, hn⟩, hm, rfl⟩⟩

/-- Granting the generalised Michael line and the Hurewicz-type theorem, Morita's conjecture M(b)
implies his conjecture M(c). -/
theorem moritaConjectureC_of_moritaConjectureB_of_hyps (hM : MichaelTypeHyp) (hH : HurewiczHyp)
    (hB : TopologyByExample.Morita.MoritaConjectureB) :
    TopologyByExample.Morita.MoritaConjectureC := by
  intro X _ hN hT hC
  have := metrizableSpace_of_moritaConjectureB hB X hN hT hC
  exact ⟨inferInstance, sigmaLocallyCompact_of_forall_normal_prod hM hH hC⟩

end TopologyByExample.Morita

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.Morita.BImpliesC
section _Consolidated_004

/-!
# Morita's conjecture M(b) implies M(c)

Morita's conjecture M(b) says that a normal `T₁` space `X` is metrizable whenever `X × Y` is
normal for every normal `T₁` space `Y` whose products with all metrizable spaces are normal; his
conjecture M(c) says that a normal `T₁` space `X` is metrizable and `σ`-locally compact whenever
`X × Y` is normal for every normal `T₁` countably paracompact space `Y`. This file proves, with no
hypotheses, that the statement `TopologyByExample.Morita.MoritaConjectureB` implies the
statement `TopologyByExample.Morita.MoritaConjectureC`
(`TopologyByExample.Morita.moritaConjectureC_of_moritaConjectureB`).

It discharges the two hypotheses of
`TopologyByExample.Morita.moritaConjectureC_of_moritaConjectureB_of_hyps`
(`TopologyByExample.OpenProblems.Solutions.Morita.Reduction`): `MichaelTypeHyp` by the generalised
Michael line of `TopologyByExample.OpenProblems.Solutions.Morita.MichaelType`, and `HurewiczHyp`
by the Hurewicz-type theorem of `TopologyByExample.OpenProblems.Solutions.Morita.Hurewicz`.

## Main results

* `TopologyByExample.Morita.michaelTypeHyp`: the hypothesis `MichaelTypeHyp` holds.
* `TopologyByExample.Morita.hurewiczHyp`: the hypothesis `HurewiczHyp` holds.
* `TopologyByExample.Morita.moritaConjectureC_of_moritaConjectureB`: M(b) implies M(c).

## Status and sources

This file does not prove M(b) itself. M(b) (catalogue problem TBE-OP-0042) is proved in
`TopologyByExample.OpenProblems.Solutions.Morita.ConjecturesBC`, following Chiba, Przymusiński
and Rudin (1986) and Balogh (2001), and combined there with this implication to give M(c)
(TBE-OP-0066).

M. E. Rudin (*Some conjectures*, in Open Problems in Topology, 1990, Ch. 10, p. 189; read)
reports that Morita proved that M(c) follows from M(b). Morita's paper was not read, and the
argument formalized here is our own reconstruction, through a generalised Michael line and a
Hurewicz-type closed embedding of the Baire space; it may well differ from Morita's. Kurosaki's
exposition of Balogh's technique for constructing spaces was also read; it does not treat this
implication. The papers of Chiba, Przymusiński and Rudin (1986) and of Balogh (2001), on M(b)
itself, were read later for the proof of M(b); this file does not use them. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.Morita

/-- The generalised Michael line witnesses `MichaelTypeHyp`. -/
theorem michaelTypeHyp : MichaelTypeHyp := by
  intro M _ A hA
  exact ⟨MichaelType M A, inferInstance, MichaelType.normalSpace A, MichaelType.t1Space,
    MichaelType.countablyParacompactSpace A, MichaelType.not_normalSpace_prod A hA⟩

/-- The Hurewicz-type theorem witnesses `HurewiczHyp`. -/
theorem hurewiczHyp : HurewiczHyp := fun _ _ _ h ↦
  exists_isClosedEmbedding_baire_of_not_isSigmaLocallyCompact h

/-- Morita's conjecture M(b) implies his conjecture M(c). This does not prove either
conjecture. -/
theorem moritaConjectureC_of_moritaConjectureB
    (hB : TopologyByExample.Morita.MoritaConjectureB) :
    TopologyByExample.Morita.MoritaConjectureC :=
  moritaConjectureC_of_moritaConjectureB_of_hyps michaelTypeHyp hurewiczHyp hB

end TopologyByExample.Morita

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.Assembly
section _Consolidated_005

/-!
# Assembling Morita's conjecture M(b) from three statements

This file shows that Morita's conjecture M(b)
(`TopologyByExample.Morita.MoritaConjectureB`), and hence M(c), follows from three
statements:

* `MoritaPTheorem`: the product of a normal Morita P-space with a metrizable space is normal;
* `BaloghSpaces`: for every cardinal `κ ≥ ℵ₁` there is a normal `T₁` Morita P-space with a
  nonshrinking ω₁-cover for `κ`;
* `CprDichotomy`: a normal `T₁` space in the hypothesis class of M(b) is either metrizable or has
  an increasing ω₁-sequence of sets `A α` and a point in the closure of their union but in the
  closure of none of them.

Given such an `X` that is not metrizable, Balogh's space `Z` for `κ = max #X ℵ₁` is a test space
(by `MoritaPTheorem`), so `X × Z`, hence `Z × X`, is normal, contradicting
`not_normalSpace_prod_of_nonshrinking`.

## Main results

* `TopologyByExample.Morita.moritaConjectureB_of`
* `TopologyByExample.Morita.moritaConjectureC_of`

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.Morita

/-- CPR Proposition 1 combined with the facts that a space in the hypothesis class is paracompact,
perfectly normal and has normal product with the modified Bing space: the dichotomy. -/
def CprDichotomy : Prop :=
  ∀ (X : Type) [TopologicalSpace X], NormalSpace X → T1Space X →
    (∀ (Y : Type) [TopologicalSpace Y], NormalSpace Y → T1Space Y →
      (∀ (M : Type) [TopologicalSpace M], MetrizableSpace M → NormalSpace (Y × M)) →
      NormalSpace (X × Y)) →
    MetrizableSpace X ∨ ∃ A : Omega1 → Set X, Monotone A ∧
      ∃ y, y ∈ closure (⋃ α, A α) ∧ ∀ α, y ∉ closure (A α)

/-- Morita's conjecture M(b) follows from Morita's theorem on P-spaces, Balogh's spaces and the
CPR dichotomy. -/
theorem moritaConjectureB_of (hP : MoritaPTheorem) (hB : BaloghSpaces) (hD : CprDichotomy) :
    TopologyByExample.Morita.MoritaConjectureB := by
  intro X _ hN hT hX
  rcases hD X hN hT hX with hM | ⟨A, hA, y, hy, hy'⟩
  · exact hM
  set κ : Cardinal.{0} := max #X ℵ₁
  obtain ⟨Z, _, hZ1, hZN, hZP, ⟨C⟩⟩ := hB κ (le_max_right _ _)
  have hXZ : NormalSpace (X × Z) := hX Z hZN hZ1 fun M _ hM ↦ hP Z hZN hZP M hM
  exact absurd ((Homeomorph.prodComm X Z).normalSpace)
    (not_normalSpace_prod_of_nonshrinking (le_max_right _ _) (le_max_left _ _) C A hA y hy hy')

/-- Morita's conjecture M(c) follows from Morita's theorem on P-spaces, Balogh's spaces and the
CPR dichotomy. -/
theorem moritaConjectureC_of (hP : MoritaPTheorem) (hB : BaloghSpaces) (hD : CprDichotomy) :
    TopologyByExample.Morita.MoritaConjectureC :=
  Morita.moritaConjectureC_of_moritaConjectureB (moritaConjectureB_of hP hB hD)

end TopologyByExample.Morita

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.Prop1
section _Consolidated_006

/-!
# Proposition 1 of Chiba–Przymusiński–Rudin and Morita's conjectures M(b), M(c)

This file proves the dichotomy `CprDichotomy`: a normal `T₁` space `X` whose product with every
normal `T₁` space `Y` with all products `Y × M` (`M` metrizable) normal is itself normal, is
either metrizable, or has an increasing `ω₁`-sequence of sets `A α` and a point in the closure of
their union but in the closure of none of them.

This follows the proof of Proposition 1 of K. Chiba, T. C. Przymusiński and M. E. Rudin, *Normality
of product spaces and Morita's conjectures*, Topology Appl. 22 (1986), 19–32, and is assembled from
lemmas proved in the neighbouring files. The paper assumes only that the product with a Bing-type
space is normal and obtains perfect paracompactness from its Theorem 2; here paracompactness and
perfect normality come from the full hypothesis class (`Paracompact`, `PerfectlyNormal`), and the
first part of the paper's proof (`exists_prop1Facts`) uses only that the product of `X` with the
modified Bing space over the point–open-set pairs of `X` is normal (that space is a test space). If
`X` has the property that closures commute with increasing `ω₁`-unions, the facts of the first part
of the proof of Proposition 1 provide the data of the base construction of its second part, so `X`
is metrizable; otherwise the failure of that property is the second alternative. A finite `X` is
discrete, hence metrizable.

Combined with Morita's theorem on P-spaces (`moritaPTheorem`) and with Balogh's spaces
(`BaloghSpaces`: Z. Balogh, *Nonshrinking open covers and K. Morita's duality conjectures*,
Topology Appl. 115 (2001), 333–341), this gives Morita's conjectures M(b) and M(c). These are
published results; nothing here is claimed to be new.

## Main results

* `TopologyByExample.Morita.cprDichotomy`
* `TopologyByExample.Morita.moritaConjectureB_of_baloghSpaces`
* `TopologyByExample.Morita.moritaConjectureC_of_baloghSpaces`

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample.Morita

open Prop1Facts BingCPR

/-- In a perfectly normal space every open set is a countable union of closed sets. -/
theorem exists_closed_iUnion_of_isOpen {X : Type*} [TopologicalSpace X] [PerfectlyNormalSpace X]
    (U : Set X) (hU : IsOpen U) :
    ∃ C : ℕ → Set X, (∀ n, IsClosed (C n)) ∧ ⋃ n, C n = U := by
  obtain ⟨f, hf, hfU⟩ := isGδ_iff_eq_iInter_nat.1 hU.isClosed_compl.isGδ
  refine ⟨fun n ↦ (f n)ᶜ, fun n ↦ (hf n).isClosed_compl, ?_⟩
  rw [← compl_iInter, ← hfU, compl_compl]

/-- **Dichotomy from CPR Proposition 1.** A normal `T₁` space in the hypothesis class of M(b)
is either metrizable or has an increasing `ω₁`-sequence of sets and a point in the closure of
their union but in the closure of none of them. -/
theorem cprDichotomy : CprDichotomy := by
  intro X _ hN hT hX
  by_cases hstar : Prop1Facts.Star X
  · left
    by_cases hfin : Finite X
    · exact DiscreteTopology.metrizableSpace
    have : Infinite X := not_finite_iff_infinite.1 hfin
    have : Infinite (Pair X) :=
      Infinite.of_injective (fun x : X ↦ (⟨(x, univ), mem_univ x, isOpen_univ⟩ : Pair X))
        fun x y h ↦ congrArg (fun q : Pair X ↦ q.val.1) h
    have hXH : NormalSpace (X × BingCPR (Pair X)) :=
      hX (BingCPR (Pair X)) inferInstance inferInstance fun M _ _ ↦
        normalSpace_prod_metrizable M
    have : ParacompactSpace X := paracompactSpace_of_moritaB_hyp hX
    have : PerfectlyNormalSpace X := perfectlyNormalSpace_of_moritaB_hyp hX
    have : RegularSpace X := inferInstance
    obtain ⟨V, sig, hVo, -, h3, h4, hC⟩ := exists_prop1Facts hXH
    exact metrizableSpace_of_cprBaseData exists_closed_iUnion_of_isOpen
      { size := fun σ ↦ σ.domFinset.card
        V := V
        isOpen_V := hVo
        finite_le := Prop1Facts.finite_le
        sig := sig
        isMinSig_sig := fun x U hU hx ↦ ⟨(h3 x U hx hU).1, (h3 x U hx hU).2.2⟩
        V_sig_subset := fun x U hU hx ↦ subset_closure.trans (h3 x U hx hU).2.1
        not_mem_closure := h4
        countable := hC hstar }
  · right
    simp only [Prop1Facts.Star, not_forall, exists_prop, not_subset] at hstar
    obtain ⟨A, hA, y, hy, hy'⟩ := hstar
    exact ⟨A, hA, y, hy, fun α h ↦ hy' (mem_iUnion.2 ⟨α, h⟩)⟩

/-- **Morita's conjecture M(b)**, from Balogh's spaces: Morita's theorem on P-spaces and CPR
Proposition 1 supply the other two ingredients. -/
theorem moritaConjectureB_of_baloghSpaces (hB : BaloghSpaces) :
    TopologyByExample.Morita.MoritaConjectureB :=
  moritaConjectureB_of moritaPTheorem hB cprDichotomy

/-- **Morita's conjecture M(c)**, from Balogh's spaces. -/
theorem moritaConjectureC_of_baloghSpaces (hB : BaloghSpaces) :
    TopologyByExample.Morita.MoritaConjectureC :=
  moritaConjectureC_of moritaPTheorem hB cprDichotomy

end TopologyByExample.Morita

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.Morita.ConjecturesBC
section _Consolidated_007

/-!
# Morita's conjectures M(b) and M(c)

Morita's conjecture M(b) (catalogue problem TBE-OP-0042) says that a normal `T₁` space `X` is
metrizable if `X × Y` is normal for every normal `T₁` space `Y` whose products with all
metrizable spaces are normal; by Morita's characterization these `Y` are the normal P-spaces.
His conjecture M(c) (TBE-OP-0066) says that `X` is metrizable and a countable union of closed
locally compact subspaces if `X × Y` is normal for every normal `T₁` countably paracompact
space `Y`. Both are proved here, in ZFC.

The proof of M(b) follows two papers.

* K. Chiba, T. C. Przymusiński and M. E. Rudin, "Normality of product spaces and Morita's
  conjectures", Topology Appl. 22 (1986) 19–32. Their Proposition 1 (with a modified Bing space)
  shows that a non-metrizable space of the hypothesis class has an increasing `ω₁`-sequence of
  sets `A α` and a point in the closure of their union but in the closure of no `A α`; their
  Lemma 3 shows that such a space `X` has non-normal product with any space carrying an
  increasing open `ω₁`-cover with no refinement by at most `κ` closed sets, for `κ ≥ #X`. They
  used these, with a space constructed under `V = L`, to prove M(b) (their "Morita's conjecture
  I") under `V = L`.
* Z. Balogh, "Nonshrinking open covers and K. Morita's duality conjectures", Topology Appl. 115
  (2001) 333–341. His Theorem 1 constructs, in ZFC and for every uncountable `κ`, a normal `T₁`
  Morita P-space with such a cover; he notes that with the work of Chiba, Przymusiński and Rudin
  this proves Morita's conjectures.

Given a non-metrizable `X` in the hypothesis class, Balogh's space for `κ = max #X ℵ₁` is a test
space, so its product with `X` is normal, contradicting Lemma 3. M(c) then follows from the
implication M(b) ⇒ M(c) of `TopologyByExample.OpenProblems.Solutions.Morita.BImpliesC`, due to
Morita and formalized earlier by our own reconstruction.

Several cited results are proved by our own arguments:

* Morita's theorem that the product of a normal P-space with a metrizable space is normal
  (K. Morita, Math. Ann. 154 (1964) 365–382; we have not read that paper), in `MoritaP`;
* that members of the hypothesis class are paracompact (one direction of Tamano's theorem, using
  `X × βX`, in `Paracompact`) and perfectly normal (via Bing's Example H, in `PerfectlyNormal`);
* that the product of a perfectly normal space with a metrizable space is perfectly normal
  (`PerfectlyNormalProd`), and the perfect normality of the modified Bing space, which
  Chiba, Przymusiński and Rudin state without proof (`ChibaPrzymusinskiRudin.BingSpace`);
* the Δ-system lemma at a regular uncountable cardinal (`LemmaG`) and the cardinal and `ω₁`
  facts used in Balogh's construction.

In Balogh's argument we use explicit `κ`-closure sets (`Balogh.KappaClosure`, `Balogh.Models`)
in place of elementary submodels. In Lemma 3 we require the cover to be continuous at limit
stages, as Balogh's cover is. None of this is claimed as new, and it has not been checked by a
human.

## Map of the files

* Following Chiba, Przymusiński and Rudin: the files under `ChibaPrzymusinskiRudin/`
  (`BingSpace`, `Prop1Facts`, `Prop1FactsFour`, `Prop1FactsClaim`, `Prop1BaseDefs`,
  `Prop1Base`, `Prop1`, `Lemma3`, `Assembly`).
* Supporting results: `Defs`, `MoritaP`, `Paracompact`, `PerfectlyNormalProd`,
  `PerfectlyNormal`, `BingH`, `LemmaG`, `Pairs`, `Compact`.
* Following Balogh: the files under `Balogh/`.
* The implication M(b) ⇒ M(c): `Reduction`, `BImpliesC`, `MichaelType`, `Hurewicz`,
  `HurewiczBasic`, `HurewiczScheme`.

## Main results

* `TopologyByExample.Morita.baloghSpaces`: Balogh's spaces exist.
* `TopologyByExample.Morita.moritaConjectureB`: M(b).
* `TopologyByExample.Morita.moritaConjectureC`: M(c).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.Morita

open _root_.TopologyByExample.Morita.Balogh

/-- **Balogh.** For every `κ ≥ ℵ₁` there is a normal `T₁` Morita P-space with an increasing
open `ω₁`-cover, continuous at limits, with no refinement by at most `κ` closed sets. -/
theorem baloghSpaces : BaloghSpaces :=
  baloghSpaces_of (fun _ hκ ξs hξ => exists_nbhdSystem hκ ξs hξ) (fun _ hκ => mainLemma hκ)

/-- **Morita's conjecture M(b)** (Chiba–Przymusiński–Rudin and Balogh). -/
theorem moritaConjectureB : TopologyByExample.Morita.MoritaConjectureB :=
  moritaConjectureB_of_baloghSpaces baloghSpaces

/-- **Morita's conjecture M(c)**, from M(b) by Morita's implication. -/
theorem moritaConjectureC : TopologyByExample.Morita.MoritaConjectureC :=
  moritaConjectureC_of_baloghSpaces baloghSpaces

end TopologyByExample.Morita

end

end _Consolidated_007
