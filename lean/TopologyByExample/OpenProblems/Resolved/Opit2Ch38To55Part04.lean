/-
Copyright (c) 2026 Deklan Webster, Lucas Wiman, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, Lucas Wiman, Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55
public import TopologyByExample.OpenProblems.Resolved.Opit2Ch38To55Part02
public import TopologyByExample.OpenProblems.Resolved.Opit2Ch38To55Part03
public import TopologyByExample.Theorems.Consolidated.Bohr
public import TopologyByExample.Theorems.Consolidated.BohrPart02
public import TopologyByExample.Theorems.Consolidated.GeneralLayer024

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.Opit2Ch38To55Part04`

Consolidated from 7 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0879.lean
section _Consolidated_001

/-!
# Pestov's question on discrete unitary groups and metric compacta (TBE-OP-0879)

The affirmative answer is stated explicitly in T. Tsankov, *Automatic continuity for
the unitary group*, Proc. Amer. Math. Soc. 141 (2013), 3673–3680, p. 3674, before
Corollary 2. It combines automatic continuity with extreme amenability.

Here we prove automatic continuity for the actions in the question using small
subgroups on infinite blocks, finite frame stabilizers and finite-dimensional
unitary dilations. The fixed-point argument uses independent Haar rotations of
orthogonal blocks to obtain concentration for finite sets of test vectors.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.PestovUnitary

open TopologyByExample.OpenProblems.Opit2Ch38To55
open TopologyByExample.OpenProblems.Solutions.IsometryGroups
open UnitarySOT

variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
  [CompleteSpace H] [TopologicalSpace.SeparableSpace H]

/-- Any displacement admitting countable covers by sets of arbitrarily small diameter
is small near the identity in the strong operator topology. -/
theorem displacement_near_one (hi : ¬FiniteDimensional ℂ H)
    (L : Displacement (UnitarySOT H)) {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ g : UnitarySOT H in 𝓝 1, L.len g < ε := by
  obtain ⟨p⟩ := countable_basis hi
  have hδ : 0 < ε / 73 := by positivity
  obtain ⟨A, hA, ha, hb, h⟩ := small_block p L hδ
  obtain ⟨D, E, hD, hd, he, hf, h₁, h₂, hs⟩ := overlap L hδ A hA ha hb h
  have hE (g : UnitarySOT H) (hg : ∀ x ∈ E, g x = x) : L.len g ≤ 9 * (ε / 73) := by
    obtain ⟨a, b, c, d, e, ha', hb', hc', hd', he', rfl⟩ :=
      generate_stabilizer A D E hA hD hd he hf h₁ h₂ g hg
    linarith [h a ha', h b hb', h c hc', hs d hd', hs e he', L.mul a d, L.mul (a * d) b,
      L.mul (a * d * b) e, L.mul (a * d * b * e) c]
  filter_upwards [small_neighborhood hi L (by positivity) E hE] with g hg
  linarith

/-- For the full unitary group of a separable infinite-dimensional complex Hilbert space,
an abstract action by homeomorphisms on a compact metric space is jointly continuous. -/
theorem continuous_action {X : Type} [MetricSpace X] [CompactSpace X] [Nonempty X]
    (hi : ¬FiniteDimensional ℂ H) (act : UnitarySOT H → X → X)
    (hc : ∀ u, Continuous (act u)) (ho : ∀ x, act 1 x = x)
    (hm : ∀ u v x, act (u * v) x = act u (act v x)) :
    Continuous (Function.uncurry act) := by
  obtain ⟨L, hL⟩ := displacement_for_action act hc ho hm
  refine continuous_iff_continuousAt.mpr fun ⟨g, x⟩ => Metric.tendsto_nhds.mpr fun ε hε => ?_
  have hq : Tendsto (fun p : UnitarySOT H × X => p.1 * g⁻¹) (𝓝 (g, x)) (𝓝 1) := by
    have h : Continuous (fun p : UnitarySOT H × X => p.1 * g⁻¹) := by fun_prop
    simpa only [mul_inv_cancel] using h.tendsto (g, x)
  have ha : Tendsto (fun p : UnitarySOT H × X => act g p.2) (𝓝 (g, x)) (𝓝 (act g x)) :=
    ((hc g).comp continuous_snd).tendsto _
  filter_upwards [hq.eventually (displacement_near_one hi L (half_pos hε)),
    Metric.tendsto_nhds.mp ha _ (half_pos hε)] with p hp hx
  have h := (hL (p.1 * g⁻¹) (act g p.2)).trans_lt hp
  rw [← hm, inv_mul_cancel_right] at h
  exact (dist_triangle _ (act g p.2) _).trans_lt
    ((add_lt_add h hx).trans_eq (add_halves ε))

/-- Every abstract action of the full unitary group of a separable infinite-dimensional
complex Hilbert space on a nonempty compact metrizable space by homeomorphisms has a
common fixed point. -/
theorem proved : PestovDiscreteUnitaryHilbertFixedPointMetricCompacta := by
  intro H _ _ _ _ hseq U _ e h₁ h₂ X _ act _ _ _ hc ho hm
  obtain ⟨b, hnorm, horth⟩ := hseq
  have hb : Orthonormal ℂ b := ⟨hnorm, fun i j h => horth i j h⟩
  have hi : ¬FiniteDimensional ℂ H := by
    intro h
    have := hb.linearIndependent.finite
    exact not_finite ℕ
  let := TopologicalSpace.metrizableSpaceMetric X
  let q : UnitarySOT H ≃ U := (unitarySOTHomeomorph H).toEquiv.trans e.symm
  have hq (g) : (e (q g)).val = ⇑g := by simp [q]
  have hq₁ : q 1 = 1 := by
    apply e.injective
    exact Subtype.ext (by rw [hq]; exact (funext h₁).symm)
  have hq₂ (g h) : q (g * h) = q g * q h := by
    apply e.injective
    apply Subtype.ext
    funext x
    rw [h₂, hq, hq, hq, UnitarySOT.mul_apply]
  let a : UnitarySOT H → X → X := fun g => act (q g)
  have ha₁ (x) : a 1 x = x := by simp [a, hq₁, ho]
  have ha₂ (g h x) : a (g * h) x = a g (a h x) := by simp [a, hq₂, hm]
  obtain ⟨x, hx⟩ := fixed_of_continuous hb a ha₁ ha₂
    (continuous_action hi a (fun g => hc (q g)) ha₁ ha₂)
  exact ⟨x, fun g => by simpa [a] using hx (q.symm g)⟩

end TopologyByExample.OpenProblems.Solutions.PestovUnitary

end
end
end _Consolidated_001

-- Source: TbeOp0320.lean
section _Consolidated_002

/-!
# Not every Banach space is reflexively representable

Problem TBE-OP-0320 (Megrelishvili, Question 6.4 in *Open Problems in Topology II*) asks whether
the additive topological group of every real Banach space is reflexively representable:
topologically isomorphic to a group of linear isometries of a reflexive Banach space with the
strong operator topology. Ferri and Galindo answered in the negative: the Banach space `c₀` is a
counterexample (Theorem 2.4 of their paper; `not_isReflexivelyRep_multiplicative_cZero`).

## Main result

* `disproved`: the negation of the problem.

Ferri and Galindo's paper (Studia Math. 193 (2009), 99–108) was read directly in writing this
file; the general machinery it rests on is in `ReflexiveRepresentability/`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems.Opit2Ch38To55 TopologyByExample.ReflexiveRepresentability

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0320

/-- **TBE-OP-0320** fails: the Banach space `c₀` is not reflexively representable as an additive
group (Ferri and Galindo). -/
theorem disproved : ¬ MegrelishviliEveryBanachSpaceReflexivelyRepresentable := fun h =>
  not_isReflexivelyRep_multiplicative_cZero
    (h cZeroSubmodule inferInstance (Multiplicative cZeroSubmodule) inferInstance
      ⟨Homeomorph.ofAdd.symm, fun _ _ => rfl⟩)

end TopologyByExample.OpenProblems.Solutions.TbeOp0320

end
end _Consolidated_002

-- Source: TbeOp0672.lean
section _Consolidated_003

/-!
# The additive group of `C([0, 1])` is not reflexively representable

Problem TBE-OP-0672 (Megrelishvili, Question 6.7(b) in *Open Problems in Topology II*) asks whether
the additive group of the Banach space `C([0, 1])` is reflexively representable: topologically
isomorphic to a group of linear isometries of a reflexive Banach space with the strong operator
topology. The answer is no. Ferri and Galindo proved it for `c₀` (Theorem 2.4 of their paper),
and `c₀` is isometric to a subspace of `C([0, 1])`. We apply their argument directly to
`C([0, 1])` (`not_isReflexivelyRep_of_continuousMap_unitInterval`), with increasing ramp
functions in place of the indicators of initial segments of `ℕ`.

## Main result

* `disproved`: the negation of the problem.

Ferri and Galindo's paper (Studia Math. 193 (2009), 99–108) was read directly in writing this
file; the general machinery it rests on is in `ReflexiveRepresentability/`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems.Opit2Ch38To55 TopologyByExample.ReflexiveRepresentability

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0672

/-- **TBE-OP-0672** fails: `C([0, 1])` is not reflexively representable. -/
theorem disproved : ¬ MegrelishviliCUnitIntervalReflexivelyRepresentable := fun h =>
  not_isReflexivelyRep_of_continuousMap_unitInterval
    (G := Multiplicative C(Set.Icc (0 : ℝ) 1, ℝ)) Multiplicative.toAdd
    Homeomorph.ofAdd.symm.isEmbedding (fun _ _ => rfl) Multiplicative.toAdd.surjective
    (h _ inferInstance ⟨Homeomorph.ofAdd.symm, fun _ _ => rfl⟩)

end TopologyByExample.OpenProblems.Solutions.TbeOp0672

end
end _Consolidated_003

-- Source: TbeOp0673.lean
section _Consolidated_004

/-!
# The additive group of `c₀` is not reflexively representable

Problem TBE-OP-0673 (Megrelishvili, Question 6.7(a) in *Open Problems in Topology II*) asks whether
the additive group of the Banach space `c₀`, realized as the continuous real functions on
`OnePoint ℕ` vanishing at infinity, is reflexively representable: topologically isomorphic to a
group of linear isometries of a reflexive Banach space with the strong operator topology. Ferri
and Galindo answered in the negative (Theorem 2.4 of their paper). The proof is
`not_isReflexivelyRep_multiplicative_cZero`: a shuffle property of groups of isometries of
reflexive spaces, obtained from limits in the weak operator topology, fails for the alternating
sums of the indicators of initial segments of `ℕ`.

## Main result

* `disproved`: the negation of the problem.

Ferri and Galindo's paper (Studia Math. 193 (2009), 99–108) was read directly in writing this
file; the general machinery it rests on is in `ReflexiveRepresentability/`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems.Opit2Ch38To55 TopologyByExample.ReflexiveRepresentability

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0673

/-- **TBE-OP-0673** fails: `c₀` is not reflexively representable (Ferri and Galindo). -/
theorem disproved : ¬ MegrelishviliCZeroReflexivelyRepresentable := fun h =>
  not_isReflexivelyRep_multiplicative_cZero
    (h (Multiplicative cZeroSubmodule) inferInstance ⟨Homeomorph.ofAdd.symm, fun _ _ => rfl⟩)

end TopologyByExample.OpenProblems.Solutions.TbeOp0673

end
end _Consolidated_004

-- Source: TbeOp1150.lean
section _Consolidated_005

/-!
# Quotients of reflexively representable groups need not be reflexively representable

Problem TBE-OP-1150 (Megrelishvili, Question 6.12 in *Open Problems in Topology II*) asks whether
every Hausdorff quotient of a reflexively representable Hausdorff topological group is reflexively
representable. Ferri and Galindo answered in the negative (Remark 2.5 of their paper): `c₀` is a
quotient of `ℓ₁`, which is reflexively representable, but `c₀` is not. We take for the group the
finitely supported functions on the unit sphere of `c₀` with the `ℓ₁` topology, which is
reflexively representable through the positive definite function `exp (-‖·‖₁)`
(`isReflexivelyRep_expL1Group`), and for the quotient map `x ↦ ∑ₛ x s • s` (`sphereSum`).

## Main result

* `disproved`: the negation of the problem.

Ferri and Galindo's paper (Studia Math. 193 (2009), 99–108) was read directly in writing this
file; the general machinery it rests on is in `ReflexiveRepresentability/`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Function
open TopologyByExample.OpenProblems.Opit2Ch38To55 TopologyByExample.ReflexiveRepresentability

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1150

/-- **TBE-OP-1150** fails: `c₀` is a non-reflexively-representable quotient of a reflexively
representable group (Ferri and Galindo). -/
theorem disproved : ¬ MegrelishviliReflexivelyRepresentableClosedUnderQuotients := fun h =>
  not_isReflexivelyRep_multiplicative_cZero <|
    h (Multiplicative (ExpL1Group (Metric.sphere (0 : cZeroSubmodule) 1)))
      (Multiplicative cZeroSubmodule) (AddMonoidHom.toMultiplicative (sphereSum _))
      inferInstance inferInstance (ExpL1Group.isReflexivelyRep_expL1Group _) inferInstance
      inferInstance (continuous_ofAdd.comp (continuous_sphereSum.comp continuous_toAdd))
      (Homeomorph.ofAdd.isOpenMap.comp (isOpenMap_sphereSum.comp
        Homeomorph.ofAdd.symm.isOpenMap))
      (Multiplicative.ofAdd.surjective.comp (surjective_sphereSum.comp
        Multiplicative.toAdd.surjective))

end TopologyByExample.OpenProblems.Solutions.TbeOp1150

end
end _Consolidated_005

-- Source: TbeOp0163.lean
section _Consolidated_006

/-!
# The discrete free group `F₂` does not satisfy Chu duality

Problem TBE-OP-0163 (Chu; Galindo–Hernández–Wu, *Open Problems in Topology II*, Chapter 42,
Question 5) asks whether the discrete free group `F₂` satisfies Chu duality, equivalently whether
the evaluation map `F₂ → F₂^{xx}` into the Chu quasi-dual is surjective. A. Thom answered no
(*Convergent sequences in discrete groups*, Canad. Math. Bull. 56 (2013), Corollary 4.1 and
Remark 4.4), as a consequence of his Proposition 3.1 (formalized in `TbeOp0461`).

* `exists_not_eval`: if a countable topological group `G` has a sequence `z` with
  `‖1 - π(z j)‖ ≤ C(n) 2⁻ʲ` for all `n`-dimensional unitary representations `π`, and each `z j`
  is moved by some finite-dimensional unitary representation, then some element of the Chu
  quasi-dual of `G` is not an evaluation.
* `disproved`: the negation of the catalogue statement, for `F₂` with the discrete topology,
  using Thom's sequence (`thom_uniform`) and the maximal almost periodicity of `F₂`
  (`exists_unitary_ne_one`).

Thom's Remark 4.4 deduces non-surjectivity from the Baire category theorem (via a result of Heyer).
We argue directly instead: along a sparse subsequence `w` of Thom's sequence, the infinite
products `∏_{j ∈ S} w j`, for `S ⊆ ℕ`, define continuum many distinct elements of the quasi-dual
(`chuElem`, `chuElem_ne`), while there are only countably many evaluations.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology FreeGroup
open scoped Matrix.Norms.L2Operator
open TopologyByExample.OpenProblems.Opit2Ch38To55 TopologyByExample.OpenProblems.Solutions.TbeOp0461

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0163

/-! ### A sparse subsequence -/

/-- The sparse sequence `k 0 = 0`, `k (j + 1) = k j + j + 1 + M (k j)`. -/
def sparse (M : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | j + 1 => sparse M j + j + 1 + M (sparse M j)

/-- The sparse sequence is strictly increasing. -/
theorem sparse_strictMono (M : ℕ → ℕ) : StrictMono (sparse M) :=
  strictMono_nat_of_lt_succ fun j => by simp only [sparse]; omega

/-- The sparse sequence dominates the identity. -/
theorem le_sparse (M : ℕ → ℕ) (j : ℕ) : j ≤ sparse M j := (sparse_strictMono M).le_apply

/-- If `M` dominates `T` on initial segments, later terms of the sparse sequence exceed
`j + T (k i)`. -/
theorem add_le_sparse {M T : ℕ → ℕ} (hMT : ∀ m m', m' ≤ m → T m' ≤ M m) {i j : ℕ} (hij : i < j) :
    j + T (sparse M i) ≤ sparse M j := by
  obtain ⟨j', rfl⟩ : ∃ j', j = j' + 1 := ⟨j - 1, by omega⟩
  have h1 := hMT (sparse M j') (sparse M i) ((sparse_strictMono M).monotone (by omega))
  simp only [sparse]
  omega

/-! ### The general argument -/

variable {G : Type} [Group G] [TopologicalSpace G]

/-- **Non-surjectivity of the evaluation map.** Let `G` be countable, with a sequence `z` that
decays uniformly in each dimension and whose terms are each moved by some finite-dimensional
unitary representation. Then some element of the Chu quasi-dual of `G` is not an evaluation. -/
theorem exists_not_eval [Countable G] {z : ℕ → G} (hz : Decays z)
    (hdet : ∀ j, ∃ d, ∃ π : FinUnitaryRep G d, repHom π (z j) ≠ 1) :
    ∃ p : ChuQuasiDual G, ∀ g : G, ¬ ∀ (n : ℕ) (π : FinUnitaryRep G n), p.val n π = π.val g := by
  choose d πd hπd using hdet
  have hc : ∀ m, 0 < uLen (repHom (πd m) (z m)) := fun m => uLen_pos (hπd m)
  choose C hC using fun m => hz (d m)
  have hT : ∀ m, ∃ t : ℕ, (1 / 2 : ℝ) ^ t <
      uLen (repHom (πd m) (z m)) / (8 * max (C m) 1) := fun m =>
    exists_pow_lt_of_lt_one (by have := hc m; positivity) (by norm_num)
  choose T hT using hT
  set M : ℕ → ℕ := fun m => (Finset.range (m + 1)).sup T
  have hMT : ∀ m m', m' ≤ m → T m' ≤ M m := fun m m' h =>
    Finset.le_sup (f := T) (Finset.mem_range.2 (by omega))
  set k := sparse M
  set w : ℕ → G := fun j => z (k j)
  have hw : Decays w := by
    intro n
    obtain ⟨C₀, hC₀⟩ := hz n
    refine ⟨max C₀ 0, fun π j => (hC₀ π (k j)).trans ?_⟩
    calc C₀ * (1 / 2 : ℝ) ^ k j ≤ max C₀ 0 * (1 / 2) ^ k j := by gcongr; exact le_max_left _ _
      _ ≤ max C₀ 0 * (1 / 2) ^ j := mul_le_mul_of_nonneg_left
          (pow_le_pow_of_le_one (by norm_num) (by norm_num) (le_sparse M j)) (le_max_right _ _)
  have htail : ∀ i j, i < j → uLen (repHom (πd (k i)) (w j)) ≤
      uLen (repHom (πd (k i)) (w i)) / 8 * (1 / 2) ^ j := by
    intro i j hij
    set m := k i
    set c := uLen (repHom (πd m) (z m))
    have hc0 := hc m
    have hC1 : (0 : ℝ) < max (C m) 1 := lt_of_lt_of_le one_pos (le_max_right _ _)
    have hk := add_le_sparse hMT hij
    calc uLen (repHom (πd m) (z (k j))) ≤ C m * (1 / 2 : ℝ) ^ k j := hC m _ _
      _ ≤ max (C m) 1 * (1 / 2) ^ (j + T m) := mul_le_mul (le_max_left _ _)
          (pow_le_pow_of_le_one (by norm_num) (by norm_num) hk) (by positivity) hC1.le
      _ = max (C m) 1 * (1 / 2) ^ T m * (1 / 2) ^ j := by rw [pow_add]; ring
      _ ≤ max (C m) 1 * (c / (8 * max (C m) 1)) * (1 / 2) ^ j := by
          gcongr; exact (hT m).le
      _ = c / 8 * (1 / 2) ^ j := by field_simp
  by_contra hcon
  push Not at hcon
  choose g hg using hcon
  have hinj : Function.Injective fun S : Set ℕ => g (chuElem hw S) := by
    intro S T hST
    have heq : ∀ (n : ℕ) (π : FinUnitaryRep G n),
        (chuElem hw S).val n π = (chuElem hw T).val n π := fun n π => by
      rw [hg, hg]; exact congrArg (fun x => π.val x) hST
    by_contra hne
    have hex : ∃ j, ¬ (j ∈ S ↔ j ∈ T) := by
      by_contra h
      push Not at h
      exact hne (Set.ext fun j => (h j))
    classical
    set i := Nat.find hex
    have hi : ¬ (i ∈ S ↔ i ∈ T) := Nat.find_spec hex
    have hlt : ∀ j < i, j ∈ S ↔ j ∈ T := fun j hj => by
      by_contra h; exact Nat.find_min hex hj h
    by_cases hiS : i ∈ S
    · have hiT : i ∉ T := fun h => hi ⟨fun _ => h, fun _ => hiS⟩
      exact chuElem_ne hw hlt hiS hiT (πd (k i)) (hc _) (htail i) (heq _ _)
    · have hiT : i ∈ T := by tauto
      exact chuElem_ne hw (fun j hj => (hlt j hj).symm) hiT hiS (πd (k i)) (hc _) (htail i)
        (heq _ _).symm
  obtain ⟨e, he⟩ := Countable.exists_injective_nat G
  exact Function.cantor_injective _ (he.comp hinj)

/-! ### The discrete free group -/

/-- The free group on two generators, with the discrete topology. -/
def DF2 : Type := FreeGroup (Fin 2)

/-- `DF2` is the group `F₂`. -/
instance : Group DF2 := inferInstanceAs (Group (FreeGroup (Fin 2)))

/-- The discrete topology on `DF2`. -/
instance : TopologicalSpace DF2 := ⊥

/-- `DF2` is discrete. -/
instance : DiscreteTopology DF2 := ⟨rfl⟩

/-- `DF2` is countable. -/
instance : Countable DF2 := Function.Injective.countable (toWord_injective (α := Fin 2))

/-- The identity map `F₂ → DF2`. -/
def toDF2 : FreeGroup (Fin 2) →* DF2 := MonoidHom.id _

/-- The identity map `DF2 → F₂`. -/
def ofDF2 : DF2 →* FreeGroup (Fin 2) := MonoidHom.id _

/-- `DF2` is a free group on two generators in the sense of the catalogue. -/
theorem isFreeGroupTwo_DF2 : IsFreeGroupTwo DF2 := by
  refine ⟨toDF2 (of 0), toDF2 (of 1), fun H _ x y => ?_⟩
  refine ⟨(FreeGroup.lift ![x, y] : FreeGroup (Fin 2) →* H),
    ⟨by change FreeGroup.lift ![x, y] (of 0) = x; simp,
      by change FreeGroup.lift ![x, y] (of 1) = y; simp⟩,
    fun φ ⟨h0, h1⟩ => ?_⟩
  have : φ.comp toDF2 = FreeGroup.lift ![x, y] := by
    ext i
    fin_cases i
    · simpa using h0
    · simpa using h1
  exact this

/-- The catalogue representation of `DF2` given by a homomorphism into `U(d)`. -/
noncomputable def homRep {d : ℕ} (ρ : DF2 →* Matrix.unitaryGroup (Fin d) ℂ) :
    FinUnitaryRep DF2 d :=
  ⟨⟨fun g => ⟨fun i j => (ρ g : Matrix (Fin d) (Fin d) ℂ) i j, fun i j => by
      have := congrFun (congrFun (Matrix.mem_unitaryGroup_iff.1 (ρ g).property) i) j
      simpa [Matrix.mul_apply, Matrix.one_apply] using this⟩, continuous_of_discreteTopology⟩,
    by
      have := congrArg (fun u : Matrix.unitaryGroup (Fin d) ℂ => (u : Matrix (Fin d) (Fin d) ℂ))
        (map_one ρ)
      ext i j
      simp only [ContinuousMap.coe_mk]
      rw [this]
      simp [Matrix.one_apply],
    fun g h => by
      ext i j
      simp only [ContinuousMap.coe_mk]
      rw [_root_.map_mul, Submonoid.coe_mul, Matrix.mul_apply]⟩

/-- `homRep` and `repHom` are inverse. -/
theorem repHom_homRep {d : ℕ} (ρ : DF2 →* Matrix.unitaryGroup (Fin d) ℂ) :
    repHom (homRep ρ) = ρ := by
  ext g i j
  rfl

/-- Thom's sequence decays uniformly in each dimension. -/
theorem decays_thomSeq : Decays (G := DF2) fun j => toDF2 (thomSeq j) := by
  intro n
  obtain ⟨Q, hQ⟩ := thom_uniform n
  refine ⟨2 ^ (Q + 1), fun π j => ?_⟩
  have h2 : (2 : ℝ) ^ (Q + 1) * (1 / 2) ^ Q = 2 := by
    rw [pow_succ, mul_comm, ← mul_assoc, ← mul_pow]; norm_num
  rcases le_or_gt Q j with hj | hj
  · have h1 : ((2 : ℝ) ^ 12)⁻¹ ≤ 2 ^ (Q + 1) :=
      le_trans (by norm_num) (one_le_pow₀ (by norm_num : (1 : ℝ) ≤ 2))
    calc uLen (repHom π (toDF2 (thomSeq j))) ≤ ((2 : ℝ) ^ 12)⁻¹ / 2 ^ j :=
          hQ ((repHom π).comp toDF2) j hj
      _ ≤ 2 ^ (Q + 1) / 2 ^ j := div_le_div_of_nonneg_right h1 (by positivity)
      _ = 2 ^ (Q + 1) * (1 / 2) ^ j := by rw [one_div_pow, mul_one_div]
  · refine (isThomLength_uLen.le_two _).trans ?_
    calc (2 : ℝ) = 2 ^ (Q + 1) * (1 / 2) ^ Q := h2.symm
      _ ≤ 2 ^ (Q + 1) * (1 / 2) ^ j := mul_le_mul_of_nonneg_left
          (pow_le_pow_of_le_one (by norm_num) (by norm_num) hj.le) (by positivity)

/-- **TBE-OP-0163** (Thom). The discrete free group on two generators does not satisfy Chu
duality: some element of its Chu quasi-dual is not an evaluation. -/
theorem disproved : ¬ ChuFreeGroupTwoGeneratorsSatisfiesChuDuality := by
  intro h
  obtain ⟨p, hp⟩ := exists_not_eval (G := DF2) decays_thomSeq fun j => by
    obtain ⟨d, ρ, hρ⟩ := exists_unitary_ne_one (thomSeq_ne_one j)
    exact ⟨d, homRep (ρ.comp ofDF2), by rw [repHom_homRep]; exact hρ⟩
  obtain ⟨g, hg⟩ := h DF2 inferInstance isFreeGroupTwo_DF2 p
  exact hp g hg

end TopologyByExample.OpenProblems.Solutions.TbeOp0163

end
end _Consolidated_006

-- Source: Bohr.lean
section _Consolidated_007

/-!
# TBE-OP-0050: a syndetic set whose differences contain no Bohr neighbourhood

We follow *A Bohr recurrent set of integers with a finitely colorable
distance graph*, [Hexagon 2612.01885v1](https://hexagonmath.org/2612.01885v1),
submitted by Ryan Alweiss (2026). The preprint reports generation by OpenAI
Codex GPT-6.3 Astra Persistent. Its Corollary 2 is the conclusion needed here.

The modules in the Bohr directory give a self-contained variant of the argument.
A mixed-radix construction transfers finite cyclic colourings to the integers.
The cyclic examples are built from products with one exceptional axis per level.
A common offset choice controls the size of connected level slices, which can
therefore be coloured by the local rule. We use a different local rule, based
on a quaternion polynomial and contraction, in place of the obstruction
argument in §7. Other changes include sparse approximation by lifting into
Euclidean space in §5.1, deterministic step selection in §5.3 and four-point
offsets with a direct counting proof of anti-concentration in §6.1.

The target only asks for a syndetic set. The resulting palette has 192
colours at the finite cyclic stage. The proof makes no computability claim.

This formalization was developed with Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.Bohr
noncomputable section


/-- Each rotation test has a sufficiently large finite cyclic product with
one permitted exceptional axis at each level. -/
public theorem axis_tests {n d : ℕ} (hn : 0 < n) {δ : ℝ} (hδ : 0 < δ) : AxisTests n d δ := by
  classical
  obtain ⟨L,m,_,hfamily⟩ := family (n := n) (d := d) hδ
  obtain ⟨K,hK⟩ := parameters n d L m
  obtain ⟨N,hN⟩ := small_colors K
  obtain ⟨p,hp,⟨s⟩⟩ := hK N
  obtain ⟨V,hg,hf,hc,B,θ,hodd,hcop,htests,hcard,hB,hl,hθ⟩ :=
    hfamily p s.b s.w s.hw s.hsep s.hb s.hslots s.hdim s.hg s.hm s.ha
  let X := (i : Fin n) → V i
  have hv : n * Fintype.card X < 2 ^ s.T := by
    rw [Fintype.card_pi]
    exact (Nat.mul_le_mul_left _ (Finset.prod_le_prod (fun i _ => hcard i))).trans_lt s.hv
  have hb (k : Fin n) (x : X) :
      Nat.card {y // Reach (IntervalEdge B 0 k.val) (2 * n + 1) x y} ≤ s.D k := by
    obtain ⟨M,hM,hle⟩ := s.hprefix k
    exact (ball_size B (fun i hi => (hB i).trans (hM i hi)) x _).trans hle
  have hsmall (k : Fin n) (x : X) (i : Fin n) (hi : k.val ≤ i.val + 1) :
      Nat.card {u // Reach (IntervalEdge B k.val (i.val + 1)) n x u} * (n * (2 * (s.D k) ^ 2)) *
        (2 * (n * (2 * L + 2)) + 1) ≤ s.w i := by
    have hstep (j : Fin n) (hj : j.val < i.val + 1) : (B j).card ≤ (s.b i) ^ (6 + 2 * L) := by
      refine (hB j).trans (Nat.pow_le_pow_left ?_ _)
      rcases (show j ≤ i by omega).eq_or_lt with rfl | h
      · exact le_rfl
      have := s.hsep j i h
      omega
    exact (Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _
      (ball_size B hstep x n))).trans (s.hsmall k i hi)
  obtain ⟨F,R,hR,hs,ha⟩ := choose_waves B (L := L) s.w s.D θ s.ht s.hd s.hw hv hb hsmall hθ
  have hball (x : X) (k : Fin n) :
      Nat.card {y // Reach (IntervalEdge B 0 k.val) n x y} ≤ s.T := by
    have hh : {y : X | Reach (IntervalEdge B 0 k.val) n x y} ⊆
        {y | Reach (IntervalEdge B 0 k.val) (2 * n + 1) x y} :=
      fun _ h => Reach.mono h (by omega)
    exact (Nat.card_mono (Set.toFinite _) hh).trans ((hb k x).trans (s.hdT k))
  obtain ⟨t,c,he⟩ := colour_slices hn B F R hR hs (fun k _ => ha k) hball hl
    (fun Y _ r hY => hN p hp Y r (hY.trans s.hp))
  exact ⟨V,hg,hf,hc,(fun i => B i),t,c,hodd,hcop,htests,he⟩

/-- The difference set of a syndetic set of integers need not be a Bohr
neighbourhood of zero. -/
public theorem op0050 : ¬ Opit2Ch38To55.PestovSyndeticDifferenceSetBohrNeighborhood :=
  not_syndetic_of_cyclic (cyclic_of_axes (fun _ _ _ hn hδ => axis_tests hn hδ))

end
end TopologyByExample.OpenProblems.Solutions.Bohr

end _Consolidated_007
