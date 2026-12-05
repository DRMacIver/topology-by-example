import Engelking.Glossary.Ch3
import Engelking.Ch2.S2_1.I2_1_10
import Engelking.Ch3.S3_3.I3_3_9
open Set Topology
namespace Engelking

/-- Engelking 3.6.19 (LOCAL DEF): the remainder `βℕ ∖ ℕ` of the Čech–Stone compactification of `ℕ`, as a
subspace of `βℕ` (`betaCompactification ℕ hN`, with the embedding `c` of `ℕ`). -/
noncomputable abbrev BetaNRemainder (hN : IsTychonoff ℕ) : Type :=
  {p : (betaCompactification ℕ hN).Y // p ∉ Set.range (betaCompactification ℕ hN).c}

/-- Engelking 3.6.19 (LOCAL DEF): the set `X = ℕ ∪ {x_t : t ∈ I}` inside `βℕ`, for a choice `x` of one point
`x_t` for each index `t`. The space of the example is this set with the subspace topology. -/
noncomputable def exampleSpaceSet (hN : IsTychonoff ℕ) (x : unitInterval → BetaNRemainder hN) :
    Set (betaCompactification ℕ hN).Y :=
  Set.range (betaCompactification ℕ hN).c ∪ Set.range (fun t => (x t).1)

/-! Auxiliary facts (private). -/

/-- The copy of `ℕ` is open in `βℕ`: it is locally compact, hence (3.3.9) open in its closure `βℕ`. -/
private theorem range_c_isOpen (K : Compactification ℕ) : IsOpen (Set.range K.c) := by
  have hhom : ℕ ≃ₜ Set.range K.c := K.isEmbedding.toHomeomorph
  have hM : LocallyCompactSpace ↥(Set.range K.c) :=
    (Homeomorph.locallyCompactSpace_iff hhom).1 inferInstance
  obtain ⟨F, V, hF, hV, heq⟩ :=
    exists_isClosed_isOpen_eq_inter_of_isLocallyCompactSpace (Set.range K.c)
      (isLocallyCompactSpace_iff_locallyCompactSpace.2 hM)
  have hsub : Set.range K.c ⊆ F := by
    rw [heq]
    exact inter_subset_left
  have hFu : F = univ := by
    apply eq_univ_of_univ_subset
    rw [← K.dense.closure_range]
    exact closure_minimal hsub hF
  rw [hFu, univ_inter] at heq
  rw [heq]
  exact hV

private theorem xt_mem_exampleSpaceSet {hN : IsTychonoff ℕ} (x : unitInterval → BetaNRemainder hN)
    (t : unitInterval) : (x t).1 ∈ exampleSpaceSet hN x :=
  Set.mem_union_right _ ⟨t, rfl⟩

/-- A point of `X ∖ ℕ` is one of the chosen points `x_t`. -/
private theorem exists_xt_eq {hN : IsTychonoff ℕ} (x : unitInterval → BetaNRemainder hN)
    (p : ↥(exampleSpaceSet hN x)) (hp : p.1 ∉ Set.range (betaCompactification ℕ hN).c) :
    ∃ t, (x t).1 = p.1 := by
  obtain h | ⟨t, ht⟩ := p.2
  · exact absurd h hp
  · exact ⟨t, ht⟩

/-- Distinct members of the disjoint family cannot share a point. -/
private theorem eq_of_xs_mem_U {hN : IsTychonoff ℕ} {U : unitInterval → Set (BetaNRemainder hN)}
    (hU_disjoint : Pairwise fun s t => Disjoint (U s) (U t))
    {x : unitInterval → BetaNRemainder hN} (hx : ∀ t, x t ∈ U t) {s t : unitInterval}
    (h : x s ∈ U t) : s = t := by
  by_contra hne
  exact Set.disjoint_left.1 (hU_disjoint hne) (hx s) h

/-- `ℕ` is dense in `X`. -/
private theorem dense_nat_aux {hN : IsTychonoff ℕ} (x : unitInterval → BetaNRemainder hN) :
    Dense {p : ↥(exampleSpaceSet hN x) | p.1 ∈ Set.range (betaCompactification ℕ hN).c} := by
  rw [dense_iff_closure_eq]
  have himg : Subtype.val '' {p : ↥(exampleSpaceSet hN x) | p.1 ∈ Set.range (betaCompactification ℕ hN).c}
      = Set.range (betaCompactification ℕ hN).c := by
    ext y
    constructor
    · rintro ⟨p, hp, rfl⟩
      exact hp
    · intro hy
      exact ⟨⟨y, Set.mem_union_left _ hy⟩, hy, rfl⟩
  rw [Topology.IsInducing.subtypeVal.closure_eq_preimage_closure_image, himg,
    (betaCompactification ℕ hN).dense.closure_range, preimage_univ]

/-- `X` is separable. -/
private theorem separable_aux {hN : IsTychonoff ℕ} (x : unitInterval → BetaNRemainder hN) :
    Engelking.Separable ↥(exampleSpaceSet hN x) := by
  apply separable_iff.2
  have hc : {p : ↥(exampleSpaceSet hN x) | p.1 ∈ Set.range (betaCompactification ℕ hN).c}.Countable := by
    have heq : {p : ↥(exampleSpaceSet hN x) | p.1 ∈ Set.range (betaCompactification ℕ hN).c}
        = Set.range (fun n : ℕ => (⟨(betaCompactification ℕ hN).c n,
            Set.mem_union_left _ (Set.mem_range_self n)⟩ : ↥(exampleSpaceSet hN x))) := by
      ext p
      constructor
      · intro hp
        obtain ⟨n, hn⟩ := hp
        exact ⟨n, Subtype.ext hn⟩
      · rintro ⟨n, rfl⟩
        exact Set.mem_range_self n
    rw [heq]
    exact countable_range _
  exact ⟨⟨_, hc, dense_nat_aux x⟩⟩

/-- The remainder `X ∖ ℕ` is closed in `X`. -/
private theorem remainder_closed_aux {hN : IsTychonoff ℕ} (x : unitInterval → BetaNRemainder hN) :
    IsClosed {p : ↥(exampleSpaceSet hN x) | p.1 ∉ Set.range (betaCompactification ℕ hN).c} :=
  ((range_c_isOpen (betaCompactification ℕ hN)).preimage continuous_subtype_val).isClosed_compl

/-- The remainder `X ∖ ℕ` has cardinality `𝔠`, via `t ↦ x_t`. -/
private theorem remainder_card_aux {hN : IsTychonoff ℕ} {U : unitInterval → Set (BetaNRemainder hN)}
    (hU_disjoint : Pairwise fun s t => Disjoint (U s) (U t))
    (x : unitInterval → BetaNRemainder hN) (hx : ∀ t, x t ∈ U t) :
    Cardinal.mk {p : ↥(exampleSpaceSet hN x) // p.1 ∉ Set.range (betaCompactification ℕ hN).c} =
      Cardinal.continuum := by
  let f : unitInterval → {p : ↥(exampleSpaceSet hN x) // p.1 ∉ Set.range (betaCompactification ℕ hN).c} :=
    fun t => ⟨⟨(x t).1, xt_mem_exampleSpaceSet x t⟩, (x t).2⟩
  have hf : Function.Bijective f := by
    constructor
    · intro s t hst
      have h1 : (x s).1 = (x t).1 := congrArg (fun p => p.1.1) hst
      have h2 : x s = x t := Subtype.ext h1
      exact eq_of_xs_mem_U hU_disjoint hx (by rw [h2]; exact hx t)
    · rintro ⟨⟨y, hy⟩, hyc⟩
      obtain ⟨t, ht⟩ := exists_xt_eq x ⟨y, hy⟩ hyc
      exact ⟨t, Subtype.ext (Subtype.ext ht)⟩
  rw [← Cardinal.mk_unitInterval]
  exact Cardinal.mk_congr (Equiv.ofBijective f hf).symm

/-- The remainder `X ∖ ℕ` is a discrete subspace: each of its points is isolated in it. -/
private theorem remainder_discrete_aux {hN : IsTychonoff ℕ} {U : unitInterval → Set (BetaNRemainder hN)}
    (hU_open : ∀ t, IsOpen (U t))
    (hU_disjoint : Pairwise fun s t => Disjoint (U s) (U t))
    (x : unitInterval → BetaNRemainder hN) (hx : ∀ t, x t ∈ U t) :
    DiscreteTopology
      ↥{p : ↥(exampleSpaceSet hN x) | p.1 ∉ Set.range (betaCompactification ℕ hN).c} := by
  rw [discreteTopology_iff_isOpen_singleton]
  rintro ⟨q, hq⟩
  obtain ⟨t, ht⟩ := exists_xt_eq x q hq
  obtain ⟨W, hW, hpre⟩ := isOpen_induced_iff.1 (hU_open t)
  have hmem : ∀ r : BetaNRemainder hN, r.1 ∈ W ↔ r ∈ U t := fun r => by
    rw [← hpre]
    exact Iff.rfl
  have hcont : Continuous (fun a : ↥{p : ↥(exampleSpaceSet hN x) |
      p.1 ∉ Set.range (betaCompactification ℕ hN).c} => a.1.1) :=
    continuous_subtype_val.comp continuous_subtype_val
  have hset : ({⟨q, hq⟩} : Set ↥{p : ↥(exampleSpaceSet hN x) |
      p.1 ∉ Set.range (betaCompactification ℕ hN).c}) = (fun a => a.1.1) ⁻¹' W := by
    ext a
    change a = ⟨q, hq⟩ ↔ a.1.1 ∈ W
    constructor
    · rintro rfl
      show q.1 ∈ W
      rw [← ht]
      exact (hmem (x t)).2 (hx t)
    · intro h
      obtain ⟨s, hs⟩ := exists_xt_eq x a.1 a.2
      have hr : (⟨a.1.1, a.2⟩ : BetaNRemainder hN) = x s := Subtype.ext hs.symm
      have h2 : x s ∈ U t := by
        rw [← hr]
        exact (hmem ⟨a.1.1, a.2⟩).1 h
      have hst : s = t := eq_of_xs_mem_U hU_disjoint hx h2
      rw [hst] at hs
      apply Subtype.ext
      apply Subtype.ext
      exact hs.symm.trans ht
  rw [hset]
  exact hW.preimage hcont

set_option linter.unusedVariables false in
/-- Engelking 3.6.19. The space `X = ℕ ∪ {x_t}` is a Tychonoff space. Here `{U_t}_{t ∈ I}` is the family of
pairwise disjoint non-empty open subsets of `βℕ ∖ ℕ` from 3.6.18, and each `x_t` is a chosen point of `U_t`. -/
theorem exampleSpace_isTychonoff (hN : IsTychonoff ℕ) (U : unitInterval → Set (BetaNRemainder hN))
    (hU_open : ∀ t, IsOpen (U t)) (hU_nonempty : ∀ t, (U t).Nonempty)
    (hU_disjoint : Pairwise fun s t => Disjoint (U s) (U t))
    (x : unitInterval → BetaNRemainder hN) (hx : ∀ t, x t ∈ U t) :
    IsTychonoff ↥(exampleSpaceSet hN x) := by
  exact Engelking.isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩

set_option linter.unusedVariables false in
/-- Engelking 3.6.19. The space `X = ℕ ∪ {x_t}` is not normal. Same hypotheses as in
`exampleSpace_isTychonoff`. -/
theorem exampleSpace_not_isNormalSpace (hN : IsTychonoff ℕ) (U : unitInterval → Set (BetaNRemainder hN))
    (hU_open : ∀ t, IsOpen (U t)) (hU_nonempty : ∀ t, (U t).Nonempty)
    (hU_disjoint : Pairwise fun s t => Disjoint (U s) (U t))
    (x : unitInterval → BetaNRemainder hN) (hx : ∀ t, x t ∈ U t) :
    ¬ IsNormalSpace ↥(exampleSpaceSet hN x) := by
  intro hNorm
  exact not_exists_isClosed_discrete_card_eq_continuum (separable_aux x) hNorm
    ⟨_, remainder_closed_aux x, remainder_discrete_aux hU_open hU_disjoint x hx,
      remainder_card_aux hU_disjoint x hx⟩

set_option linter.unusedVariables false in
/-- Engelking 3.6.19 (proof step). In `X = ℕ ∪ {x_t}`, the set `X ∖ ℕ` is closed. Same hypotheses as in
`exampleSpace_isTychonoff`. -/
theorem exampleSpace_remainder_isClosed (hN : IsTychonoff ℕ) (U : unitInterval → Set (BetaNRemainder hN))
    (hU_open : ∀ t, IsOpen (U t)) (hU_nonempty : ∀ t, (U t).Nonempty)
    (hU_disjoint : Pairwise fun s t => Disjoint (U s) (U t))
    (x : unitInterval → BetaNRemainder hN) (hx : ∀ t, x t ∈ U t) :
    IsClosed {p : ↥(exampleSpaceSet hN x) | p.1 ∉ Set.range (betaCompactification ℕ hN).c} := by
  exact remainder_closed_aux x

set_option linter.unusedVariables false in
/-- Engelking 3.6.19 (proof step). In `X = ℕ ∪ {x_t}`, the space `X ∖ ℕ` consists of isolated points, i.e. it
is a discrete subspace. Same hypotheses as in `exampleSpace_isTychonoff`. (Corrected, D4: the points are
isolated in `X ∖ ℕ`, not in `X`.) -/
theorem exampleSpace_remainder_isolated (hN : IsTychonoff ℕ) (U : unitInterval → Set (BetaNRemainder hN))
    (hU_open : ∀ t, IsOpen (U t)) (hU_nonempty : ∀ t, (U t).Nonempty)
    (hU_disjoint : Pairwise fun s t => Disjoint (U s) (U t))
    (x : unitInterval → BetaNRemainder hN) (hx : ∀ t, x t ∈ U t) :
    DiscreteTopology
      ↥{p : ↥(exampleSpaceSet hN x) | p.1 ∉ Set.range (betaCompactification ℕ hN).c} :=
  remainder_discrete_aux hU_open hU_disjoint x hx

set_option linter.unusedVariables false in
/-- Engelking 3.6.19 (proof step). The set `X ∖ ℕ` has cardinality `𝔠`, so it is homeomorphic to the discrete
space `D(𝔠)` (the discreteness is `exampleSpace_remainder_isolated`). Same hypotheses as in
`exampleSpace_isTychonoff`. -/
theorem exampleSpace_remainder_mk (hN : IsTychonoff ℕ) (U : unitInterval → Set (BetaNRemainder hN))
    (hU_open : ∀ t, IsOpen (U t)) (hU_nonempty : ∀ t, (U t).Nonempty)
    (hU_disjoint : Pairwise fun s t => Disjoint (U s) (U t))
    (x : unitInterval → BetaNRemainder hN) (hx : ∀ t, x t ∈ U t) :
    Cardinal.mk {p : ↥(exampleSpaceSet hN x) // p.1 ∉ Set.range (betaCompactification ℕ hN).c} =
      Cardinal.continuum := by
  exact remainder_card_aux hU_disjoint x hx

set_option linter.unusedVariables false in
/-- Engelking 3.6.19 (proof step). The copy of `ℕ` in `X = ℕ ∪ {x_t}` is dense in `X`. Same hypotheses as in
`exampleSpace_isTychonoff`. -/
theorem exampleSpace_nat_dense (hN : IsTychonoff ℕ) (U : unitInterval → Set (BetaNRemainder hN))
    (hU_open : ∀ t, IsOpen (U t)) (hU_nonempty : ∀ t, (U t).Nonempty)
    (hU_disjoint : Pairwise fun s t => Disjoint (U s) (U t))
    (x : unitInterval → BetaNRemainder hN) (hx : ∀ t, x t ∈ U t) :
    Dense {p : ↥(exampleSpaceSet hN x) | p.1 ∈ Set.range (betaCompactification ℕ hN).c} := by
  exact dense_nat_aux x

end Engelking
