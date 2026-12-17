/-
Copyright (c) 2026 Lucas Wiman, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Deklan Webster
-/
module

public import Mathlib.Analysis.CStarAlgebra.Classes
import Mathlib.Algebra.Field.ZMod
public import TopologyByExample.Theorems.Consolidated.TbeOp0473
public import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242
public import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242Part02
public import TopologyByExample.OpenProblems.Resolved.RecentProgress2

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.RecentProgress2Part02`

Consolidated from 3 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp3091.lean
section _Consolidated_001

/-!
# TBE-OP-3091: a compatible metric with a σ-discrete base of open balls

We prove `RecentProgress2.NagataMetrizableSigmaDiscreteOpenBallBase`. At stage `n` a locally
finite open cover with discrete colour classes, small for the current distance, and with a private
centre in each member is chosen (`colored_cover_exists`); bounded peak functions give a
pseudometric `gauge` whose unit ball at each centre is exactly the member (`gauge_ball`). The
stages are combined as `max (D n) (radius n * gauge)` and the final metric is their supremum
(`finalMetric`); later corrections are smaller than `radius n`, so the stage-`n` members remain
open balls of radius `radius n` (`exact_ball`), and the members of all stages form a base.

The construction was proposed by OpenAI's Codex; no published source recording this answer was
found. It is not claimed as new.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3091

open Set Filter Topology TopologicalSpace Function

noncomputable section

open RecentProgress2

/-- Every metrizable space admits a compatible metric with a σ-discrete open-ball basis. -/
theorem proved : NagataMetrizableSigmaDiscreteOpenBallBase := by
  classical
  intro X t h
  let := metrizableSpaceMetric X
  let C (n : ℕ) := nextCover (stage X n) n
  let B (n k : ℕ) := {(C n).U i | (i : (C n).I) (_ : (C n).color i = k)}
  let family (j : ℕ) := B (Nat.unpair j).1 (Nat.unpair j).2
  refine ⟨finalMetric X, family, final_spec.1, ?_, ?_, ?_⟩
  · intro j x
    let n := (Nat.unpair j).1
    let k := (Nat.unpair j).2
    obtain ⟨W, ho, hx, hw⟩ := (C n).discrete k x
    refine ⟨W, ho, hx, fun u v hu hv ↦ ?_⟩
    obtain ⟨i, hi, hei⟩ := u.property
    obtain ⟨l, hl, hel⟩ := v.property
    have eqi := hw i l hi hl (hei.symm ▸ hu) (hel.symm ▸ hv)
    exact Subtype.ext (hei.symm.trans (eqi ▸ hel))
  · rintro j U ⟨i, -, rfl⟩
    let n := (Nat.unpair j).1
    refine ⟨(C n).center i, radius n, radius_pos n, ?_⟩
    ext x
    change x ∈ (C n).U i ↔ @dist X (finalMetric X).toDist ((C n).center i) x < radius n
    rw [final_spec.2]
    exact (exact_ball n i x).symm
  · apply isTopologicalBasis_of_isOpen_of_nhds
    · intro U hU
      obtain ⟨j, hj⟩ := mem_iUnion.mp hU
      obtain ⟨i, -, rfl⟩ := hj
      exact (C _).opened i
    · intro x U hx ho
      obtain ⟨n, i, hi, hs⟩ := cover_basis ho hx
      refine ⟨(C n).U i, mem_iUnion.mpr ⟨Nat.pair n ((C n).color i), ?_⟩, hi, hs⟩
      simp only [family, Nat.unpair_pair]
      exact ⟨i, rfl, rfl⟩

end

end TopologyByExample.OpenProblems.Solutions.TbeOp3091

end
end _Consolidated_001

-- Source: TbeOp0473/Sequences.lean
section _Consolidated_002

/-!
# Sequences on countable sets of rows

Restriction to a countable set reduces the neighborhood basis to countably many
possible degree and test constraints. Countable tightness then yields the Fréchet
property. The same basis lets us interleave tails of convergent sequences.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0473

open Set Topology MooreLSpace TbeOp0326

open Filter

variable {d : Ω → ℕ} {c : Ω → Ω → Color}

private theorem countable_weights (hc : CountableColumns c) (δ : Ω) :
    (range (fun β ↦ fun α : Iio δ ↦ weight c α β)).Countable := by
  refine (((OmegaOne.countable_Iio δ).image (fun β ↦ fun α : Iio δ ↦ weight c α β)).union
    ((hc δ).image (fun u (α : Iio δ) ↦ (u α).val))).mono ?_
  rintro _ ⟨β, rfl⟩
  rcases lt_or_ge β δ with hb | hb
  · exact Or.inl ⟨β, hb, rfl⟩
  refine Or.inr ⟨_, ⟨β, rfl⟩, ?_⟩
  exact funext fun α ↦ (ite_eq_left (α.property.trans_le hb)).symm

/-- Every countable set admits a countable relative neighborhood basis, even when
the point is outside the set. -/
theorem countable_neighborhoods (d : Ω → ℕ) (hc : CountableColumns c) :
    letI := (kernelBasis d c).topology
    ∀ x : Rows, ∀ C : Set Rows, C.Countable → (𝓝[C] x).IsCountablyGenerated := by
  let := (kernelBasis d c).topology
  intro x C hC
  let A : Set Ω := ⋃ y ∈ C, ((y - x).support : Set Ω)
  have hA : A.Countable := hC.biUnion fun y _ ↦ (y - x).support.finite_toSet.countable
  obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable hA
  obtain ⟨δ, hδ⟩ := exists_gt γ
  let col := fun β ↦ fun α : Iio δ ↦ weight c α β
  classical
  let : Countable (range col) := (countable_weights hc δ).to_subtype
  let q : Ω → range col := fun β ↦ ⟨_, mem_range_self (f := col) β⟩
  let r : range col → Ω := fun u ↦ u.property.choose
  have hr (β : Ω) : col (r (q β)) = col β := (q β).property.choose_spec
  let V : ℕ × Finset (range col) → Set Rows := fun p ↦
    ((fun z ↦ x + z) '' (rowKernel d c p.1 (p.2.image r) : Set Rows)) ∩ C
  have basis : (𝓝[C] x).HasBasis (fun _ ↦ True) V := by
    refine (((kernelBasis d c).nhds_hasBasis x).inf_principal C).to_hasBasis ?_ ?_
    · rintro _ ⟨n, F, rfl⟩
      refine ⟨(n, F.image q), trivial, ?_⟩
      rintro _ ⟨⟨z, hz, rfl⟩, hy⟩
      refine ⟨⟨z, ⟨hz.1, ?_⟩, rfl⟩, hy⟩
      intro β hβ α
      by_cases hα : α ∈ z.support
      · have ha : α < δ := by
          apply lt_of_le_of_lt _ hδ
          apply hγ
          exact mem_biUnion hy (by simpa only [add_sub_cancel_left, Finset.mem_coe] using hα)
        have e : weight c α (r (q β)) = weight c α β := congrFun (hr β) ⟨α, ha⟩
        rw [← e]
        exact hz.2 _ (Finset.mem_image_of_mem r (Finset.mem_image_of_mem q hβ)) α
      rw [Finsupp.notMem_support_iff.mp hα, map_zero]
    · exact fun p _ ↦ ⟨_, ⟨p.1, p.2.image r, rfl⟩, Subset.rfl⟩
  exact basis.isCountablyGenerated

/-- Countable tightness suffices here because every countable witness has countably
generated trace of the neighborhood filter. -/
theorem frechet_kernel (hp : RowConstant d c) (hc : CountableColumns c) :
    @FrechetUrysohnSpace Rows (kernelBasis d c).topology := by
  let := (kernelBasis d c).topology
  refine ⟨fun A x hx ↦ ?_⟩
  obtain ⟨C, hC, hcnt, hcl⟩ := (countablyTight_kernel hp).out A x hx
  have := countable_neighborhoods d hc x C hcnt
  have := mem_closure_iff_nhdsWithin_neBot.mp hcl
  obtain ⟨u, hu⟩ := exists_seq_tendsto (𝓝[C] x)
  obtain ⟨N, hN⟩ := tendsto_atTop'.mp hu C self_mem_nhdsWithin
  exact ⟨fun n ↦ u (n + N), fun n ↦ hC (hN _ (Nat.le_add_left N n)),
    (hu.mono_right nhdsWithin_le_nhds).comp (tendsto_add_atTop_nat N)⟩

/-- A decreasing countable basis permits the tails of countably many sequences to
be interleaved into a single convergent sequence. -/
theorem alpha1_of_countable_neighborhoods {X : Type} [TopologicalSpace X]
    (hc : ∀ x : X, ∀ C : Set X, C.Countable → (𝓝[C] x).IsCountablyGenerated) :
    RecentProgress2.IsAlpha1Space X := by
  intro x s hs
  let C := ⋃ n, range (s n)
  have := hc x C (countable_iUnion fun n ↦ countable_range _)
  have hsc (n) : Tendsto (s n) atTop (𝓝[C] x) :=
    tendsto_nhdsWithin_iff.mpr ⟨hs n, Eventually.of_forall fun k ↦
      mem_iUnion.mpr ⟨n, mem_range_self k⟩⟩
  obtain ⟨V, hV⟩ := (𝓝[C] x).exists_antitone_basis
  choose N hN using fun n ↦ tendsto_atTop'.mp (hsc n) (V n) (hV.mem n)
  let u : ℕ × ℕ → X := fun p ↦ s p.1 (p.2 + N p.1)
  let e := Nat.pairEquiv
  refine ⟨u ∘ e.symm, ?_, ?_⟩
  · refine Tendsto.mono_right (y := 𝓝[C] x) ?_ nhdsWithin_le_nhds
    intro U hU
    obtain ⟨m, -, hm⟩ := hV.toHasBasis.mem_iff.mp hU
    choose M hM using fun n ↦ tendsto_atTop'.mp (hsc n) U hU
    have hbad : {p : ℕ × ℕ | u p ∉ U}.Finite := by
      refine ((finite_Iio m).biUnion fun n _ ↦
        (finite_Iio (M n)).image (fun k ↦ (n, k))).subset ?_
      rintro ⟨n, k⟩ hnk
      have hn : n < m := lt_of_not_ge fun he ↦
        hnk (hm (hV.antitone he (hN n _ (Nat.le_add_left _ _))))
      have hk : k < M n := lt_of_not_ge fun he ↦
        hnk (hM n _ (he.trans (Nat.le_add_right _ _)))
      exact mem_biUnion (x := n) hn ⟨k, hk, rfl⟩
    change ∀ᶠ k in atTop, u (e.symm k) ∈ U
    rw [← Nat.cofinite_eq_atTop, eventually_cofinite]
    exact hbad.preimage e.symm.injective.injOn
  · intro n
    refine ⟨N n, fun k hk ↦ ⟨e (n, k - N n), ?_⟩⟩
    simp only [Function.comp_apply, Equiv.symm_apply_apply, u, Nat.sub_add_cancel hk]

end TopologyByExample.OpenProblems.Solutions.TbeOp0473

end
end
end _Consolidated_002

-- Source: TbeOp1242.lean
section _Consolidated_003

/-!
# TBE-OP-1242: a ZFC cosmic space with `dim = 1` and `ind = Ind = 2`

We prove `RecentProgress2.DelistathisWatsonZfcCosmicSpaceDimOneIndTwo`: there is a cosmic space
`X` with covering dimension `1` and small and large inductive dimensions `2`. This is the
answer given by M. G. Charalambous, *Resolving a question of Arkhangel'skiĭ's*, Fund. Math. 192
(2006) 67–76, to Arkhangel'skiĭ's question whether `dim = ind = Ind` on cosmic spaces, in the
form asked by Delistathis and Watson and recorded by Pol and Toruńczyk.

The space is the paper's: the subspace `A` of the plane (the complement of a countable dense
set missing every rational circle) with the topology generated by the euclidean topology and
functions `g_α`, one for each proper continuum `K_α`, given by the paper's Theorem 1
(`thmOne`). The lower bounds follow the paper's Lemma 5 and Proposition 3
(`not_largeInductiveDimLe_one`, `not_smallInductiveDimLe_one`, `not_coveringDimLe_zero`).

Departures from the paper, each described in the docstring of the file concerned:

* upper bounds (`Upper.largeInductiveDimLe_two`, `Upper.smallInductiveDimLe_two`,
  `Upper.coveringDimLe_one`): the appeals to the Urysohn inequality and the countable sum
  theorems are replaced by a separation lemma for zero-dimensional Lindelöf subspaces of
  completely normal spaces (`DimTools/Separation`, `DimTools/Covering`), and the appeal to
  Charalambous's inverse-limit theorem (Proc. Amer. Math. Soc. 58 (1976), Prop. 1, not read)
  by an argument written for this formalization for suprema of families of topologies
  (`InvLimit`, `InvLimitFamily`);
* plane geometry: the countable dense set is a shifted rational grid (`PlaneGrid`), and the
  fact that a partition between concentric circles contains a nondegenerate continuum, which
  the paper uses without proof, is derived from the library's essentiality theorem for the
  square (`PlanePartition`);
* inside Theorem 1: the function `g` is obtained by Tietze's theorem without the paper's
  Lemma 4, the closed set `F` is replaced by a closure whose fibres are computed along the tree
  of discs, `E` is shown zero-dimensional directly, and item (v) uses only complete
  normality (`ThmOne/*`).

These replacement arguments are standard in kind but were written for this formalization; they
are not taken from a published source and are not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1242

/-- The closed unit disc is a proper continuum, so the index type of proper continua is
nonempty. -/
theorem exists_properContinuum : ∃ L : Set ℂ, IsCompact L ∧ IsConnected L ∧ L.Nontrivial :=
  ⟨Metric.closedBall 0 1, isCompact_closedBall 0 1,
    (convex_closedBall (0 : ℂ) 1).isConnected (Metric.nonempty_closedBall.2 zero_le_one),
    ⟨0, Metric.mem_closedBall_self zero_le_one, 1, by simp, zero_ne_one⟩⟩

/-- **TBE-OP-1242** (Charalambous 2006): a cosmic space with `dim X = 1` and
`ind X = Ind X = 2` exists in ZFC. -/
theorem proved : RecentProgress2.DelistathisWatsonZfcCosmicSpaceDimOneIndTwo := by
  obtain ⟨ι, K, a, hF⟩ := exists_familyHyp
  obtain ⟨L, hLc, hLconn, hLn⟩ := exists_properContinuum
  obtain ⟨α₀, -⟩ := hF.surj L hLc hLconn hLn
  have : Nonempty ι := ⟨α₀⟩
  let data : ∀ α, ThmOneData (K α) Cgrid (a α) := fun α =>
    Classical.choice (thmOne (K α) Cgrid (hF.compact α) (hF.connected α) (hF.nontrivial α)
      Cgrid_countable Cgrid_disjoint_P (a α) (hF.strictMono α) (hF.pos α))
  exact ⟨CSpace data, inferInstance, isCosmicSpace_CSpace data, Upper.coveringDimLe_one data,
    not_coveringDimLe_zero data hF, Upper.smallInductiveDimLe_two data,
    not_smallInductiveDimLe_one data hF, Upper.largeInductiveDimLe_two data,
    not_largeInductiveDimLe_one data hF⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1242

end
end _Consolidated_003
