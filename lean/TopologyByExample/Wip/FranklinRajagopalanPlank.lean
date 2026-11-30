/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.GDelta.MetrizableSpace
public import Mathlib.Topology.Metrizable.Basic
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.Product
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Wip.PlankNotNormal

/-!
# The product of the Franklin–Rajagopalan space with its one-point compactification

Let `FR` be the Franklin–Rajagopalan space and `FR⁺ = OnePoint FR` its one-point
compactification. The product `FR × FR⁺` is a separable, sequentially compact (so countably
compact), weakly locally compact, completely regular Hausdorff space that is **not normal**, in
ZFC.

*Non-normality.* This is the plank argument
(`TopologyByExample.not_normalSpace_prod_of_forall_exists_tendsto`) with `e : FR → FR⁺` the
inclusion and `y = ∞`: the graph of the inclusion (the diagonal) and `FR × {∞}` cannot be
separated. A neighbourhood of `∞` contains the complement of a compact set
of `FR`, and a compact set of `FR` has its indices bounded (the indices form a closed copy of
the well order `𝔱`, and a compact set of a well order is bounded). So given neighbourhoods `N x`
of `∞`, a strictly increasing sequence of indices `c n` can be chosen with `c (n + 1)` in
`N (c n)`; it converges to its supremum.

*The other values.* Both factors are separable, Hausdorff, completely regular, Urysohn, weakly
locally compact and sequentially compact. For `FR⁺` this needs that the one-point
compactification of a sequentially compact space is sequentially compact
(`TopologyByExample.seqCompactSpace_onePoint`: a sequence either is infinitely often `∞` or has a
subsequence in `X`). A product of two sequentially compact spaces is sequentially compact
(`TopologyByExample.instSeqCompactSpaceProd`). The product is not compact, since `FR` is not;
being countably compact, it is then not Lindelöf, so not σ-compact nor second countable. It is not
first countable, in ZFC (whatever `𝔱` is): if `∞` had a countable neighbourhood basis in `FR⁺`,
then `FR` would be σ-compact
(`TopologyByExample.sigmaCompactSpace_of_isCountablyGenerated_nhds_infty`), hence Lindelöf,
hence compact. Not being normal, it is neither completely nor perfectly normal, nor metrizable.

## Main statements

* `TopologyByExample.FranklinRajagopalan.not_normalSpace_prod_onePoint`: `FR × FR⁺` is not
  normal.
* `TopologyByExample.FranklinRajagopalan.not_firstCountableTopology_onePoint`: `FR⁺` is not first
  countable.
* `TopologyByExample.FranklinRajagopalan.exists_forall_le_of_isCompact`: a compact set of `FR`
  has its indices bounded.
* `TopologyByExample.seqCompactSpace_onePoint`, `TopologyByExample.instSeqCompactSpaceProd`,
  `TopologyByExample.sigmaCompactSpace_of_isCountablyGenerated_nhds_infty`: general facts used.
* The values of `FR × FR⁺` on the other properties, in the namespace
  `TopologyByExample.FranklinRajagopalan` (`not_compactSpace_prod_onePoint`,
  `not_lindelofSpace_prod_onePoint`, `not_firstCountableTopology_prod_onePoint`, ...).

## Tags

Franklin–Rajagopalan space, one-point compactification, product, normal space, plank

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample

/-! ### General facts -/

section General

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The one-point compactification of a sequentially compact space is sequentially compact: a
sequence either takes the value `∞` infinitely often, or eventually lies in `X` and has a
subsequence converging in `X`. -/
instance seqCompactSpace_onePoint [SeqCompactSpace X] : SeqCompactSpace (OnePoint X) := by
  refine ⟨fun u _ ↦ ?_⟩
  by_cases hinf : ∃ᶠ n in atTop, u n = ∞
  · obtain ⟨φ, hφ, hu⟩ := extraction_of_frequently_atTop hinf
    exact ⟨∞, mem_univ _, φ, hφ, tendsto_const_nhds.congr fun n ↦ (hu n).symm⟩
  · have hX : ∀ᶠ n in atTop, ∃ x : X, u n = x := (not_frequently.1 hinf).mono fun n hn ↦ by
      cases h : u n with
      | infty => exact absurd h hn
      | coe x => exact ⟨x, rfl⟩
    obtain ⟨φ, hφ, hu⟩ := extraction_of_eventually_atTop hX
    choose v hv using hu
    obtain ⟨a, -, ψ, hψ, ha⟩ := (isSeqCompact_univ : IsSeqCompact (univ : Set X))
      (fun n ↦ mem_univ (v n))
    refine ⟨a, mem_univ _, φ ∘ ψ, hφ.comp hψ, ((continuous_coe.tendsto a).comp ha).congr
      fun n ↦ ?_⟩
    simp [hv]

/-- A product of two sequentially compact sets is sequentially compact. -/
theorem IsSeqCompact.prod {s : Set X} {t : Set Y} (hs : IsSeqCompact s) (ht : IsSeqCompact t) :
    IsSeqCompact (s ×ˢ t) := by
  intro u hu
  obtain ⟨a, ha, φ, hφ, hua⟩ := hs fun n ↦ (hu n).1
  obtain ⟨b, hb, ψ, hψ, hub⟩ := ht fun n ↦ (hu (φ n)).2
  exact ⟨(a, b), ⟨ha, hb⟩, φ ∘ ψ, hφ.comp hψ,
    (hua.comp hψ.tendsto_atTop).prodMk_nhds hub⟩

/-- A product of two sequentially compact spaces is sequentially compact. -/
instance instSeqCompactSpaceProd [SeqCompactSpace X] [SeqCompactSpace Y] :
    SeqCompactSpace (X × Y) :=
  ⟨univ_prod_univ (α := X) (β := Y) ▸ IsSeqCompact.prod isSeqCompact_univ isSeqCompact_univ⟩

/-- If the point at infinity of the one-point compactification of a T₁ space `X` has a countable
neighbourhood basis, then `X` is σ-compact: the complements of the basic neighbourhoods are
compact sets of `X`, and every point of `X` lies in one of them, since `{x}ᶜ` is a neighbourhood
of `∞`. -/
theorem sigmaCompactSpace_of_isCountablyGenerated_nhds_infty [T1Space X]
    [(𝓝 (∞ : OnePoint X)).IsCountablyGenerated] : SigmaCompactSpace X := by
  obtain ⟨K, hK, hKb⟩ := (hasBasis_nhds_infty (X := X)).exists_antitone_subbasis
  refine ⟨⟨K, fun n ↦ (hK n).2, eq_univ_of_forall fun x ↦ ?_⟩⟩
  obtain ⟨n, -, hn⟩ := hKb.toHasBasis.mem_iff.1
    (isClosed_singleton.isOpen_compl.mem_nhds (OnePoint.coe_ne_infty x).symm :
      ({(x : OnePoint X)}ᶜ : Set (OnePoint X)) ∈ 𝓝 ∞)
  refine mem_iUnion.2 ⟨n, ?_⟩
  by_contra hx
  exact hn (Or.inl ⟨x, hx, rfl⟩) rfl

end General

namespace FranklinRajagopalan

/-! ### Compact sets and the one-point compactification -/

/-- A compact set of the Franklin–Rajagopalan space has its indices bounded: they form a compact
set of the well order of indices, with its order topology. -/
theorem exists_forall_le_of_isCompact {K : Set FranklinRajagopalan} (hK : IsCompact K) :
    ∃ α, ∀ j, index j ∈ K → j ≤ α := by
  let := Preorder.topology Index
  have : OrderTopology Index := ⟨rfl⟩
  obtain ⟨α, hα⟩ := (isClosedEmbedding_index.isCompact_preimage hK).bddAbove
  exact ⟨α, fun j hj ↦ hα hj⟩

/-- The Franklin–Rajagopalan space is not σ-compact: otherwise it would be Lindelöf, and a
countably compact Lindelöf space is compact. -/
theorem not_sigmaCompactSpace : ¬SigmaCompactSpace FranklinRajagopalan := fun _ ↦
  not_compactSpace LindelofSpace.compactSpace

/-- **The one-point compactification of the Franklin–Rajagopalan space is not first countable**,
whatever the tower number: a countable neighbourhood basis at `∞` would make the space
σ-compact. -/
theorem not_firstCountableTopology_onePoint :
    ¬FirstCountableTopology (OnePoint FranklinRajagopalan) := fun _ ↦
  not_sigmaCompactSpace sigmaCompactSpace_of_isCountablyGenerated_nhds_infty

/-- The one-point compactification of the Franklin–Rajagopalan space is compact. -/
example : CompactSpace (OnePoint FranklinRajagopalan) := inferInstance

/-- The one-point compactification of the Franklin–Rajagopalan space is Hausdorff. -/
example : T2Space (OnePoint FranklinRajagopalan) := inferInstance

/-- The one-point compactification of the Franklin–Rajagopalan space is separable. -/
example : SeparableSpace (OnePoint FranklinRajagopalan) := inferInstance

/-- The one-point compactification of the Franklin–Rajagopalan space is sequentially compact. -/
example : SeqCompactSpace (OnePoint FranklinRajagopalan) := inferInstance

/-! ### Non-normality of the product -/

/-- **`FR × FR⁺` is not normal.** The diagonal `{(x, x)}` and `FR × {∞}` are disjoint closed
sets without disjoint neighbourhoods: given neighbourhoods `N x` of `∞`, choose a strictly
increasing sequence of indices `c n` with `c (n + 1) ∈ N (c n)` (each `N x` contains all indices
above a bound, since a compact set has bounded indices); it converges to an index. -/
theorem not_normalSpace_prod_onePoint :
    ¬NormalSpace (FranklinRajagopalan × OnePoint FranklinRajagopalan) := by
  refine not_normalSpace_prod_of_forall_exists_tendsto continuous_coe (y := ∞)
    (fun x ↦ OnePoint.coe_ne_infty x) fun N hN ↦ ?_
  have hb (x : FranklinRajagopalan) : ∃ α, ∀ j, α < j → ((index j : FranklinRajagopalan) :
      OnePoint FranklinRajagopalan) ∈ N x := by
    obtain ⟨K, ⟨-, hK⟩, hKN⟩ := hasBasis_nhds_infty.mem_iff.1 (hN x)
    obtain ⟨α, hα⟩ := exists_forall_le_of_isCompact hK
    exact ⟨α, fun j hj ↦ hKN (Or.inl ⟨index j, fun h ↦ (hα j h).not_gt hj, rfl⟩)⟩
  choose b hb using hb
  choose f hf using fun i : Index ↦ exists_gt (max i (b (index i)))
  obtain ⟨i₀⟩ := (inferInstance : Nonempty Index)
  let c : ℕ → Index := fun n ↦ Nat.rec i₀ (fun _ d ↦ f d) n
  have hsucc (n : ℕ) : c (n + 1) = f (c n) := rfl
  have hc : StrictMono c := strictMono_nat_of_lt_succ fun n ↦
    (le_max_left _ _).trans_lt (hsucc n ▸ hf (c n))
  obtain ⟨s, -, hs⟩ := exists_tendsto_of_strictMono hc
  refine ⟨fun n ↦ index (c n), index s, hs, fun n ↦ ?_⟩
  simp only [hsucc]
  exact hb _ _ ((le_max_right _ _).trans_lt (hf (c n)))

/-! ### The other values of the product -/

/-- `FR × FR⁺` is Hausdorff. -/
theorem t2Space_prod_onePoint : T2Space (FranklinRajagopalan × OnePoint FranklinRajagopalan) :=
  inferInstance

/-- `FR × FR⁺` is Urysohn. -/
theorem t25Space_prod_onePoint :
    T25Space (FranklinRajagopalan × OnePoint FranklinRajagopalan) :=
  inferInstance

/-- `FR × FR⁺` is completely regular. -/
theorem completelyRegularSpace_prod_onePoint :
    CompletelyRegularSpace (FranklinRajagopalan × OnePoint FranklinRajagopalan) :=
  inferInstance

/-- `FR × FR⁺` is separable. -/
theorem separableSpace_prod_onePoint :
    SeparableSpace (FranklinRajagopalan × OnePoint FranklinRajagopalan) :=
  inferInstance

/-- `FR × FR⁺` is sequentially compact. -/
theorem seqCompactSpace_prod_onePoint :
    SeqCompactSpace (FranklinRajagopalan × OnePoint FranklinRajagopalan) :=
  inferInstance

/-- `FR × FR⁺` is countably compact. -/
theorem countablyCompactSpace_prod_onePoint :
    CountablyCompactSpace (FranklinRajagopalan × OnePoint FranklinRajagopalan) :=
  inferInstance

/-- `FR × FR⁺` is weakly locally compact. -/
theorem weaklyLocallyCompactSpace_prod_onePoint :
    WeaklyLocallyCompactSpace (FranklinRajagopalan × OnePoint FranklinRajagopalan) :=
  inferInstance

/-- `FR × FR⁺` is not compact, since its continuous image `FR` is not. -/
theorem not_compactSpace_prod_onePoint :
    ¬CompactSpace (FranklinRajagopalan × OnePoint FranklinRajagopalan) := fun h ↦
  not_compactSpace (compactSpace_prod_iff.1 h).1

/-- `FR × FR⁺` is not Lindelöf: it is countably compact and not compact. -/
theorem not_lindelofSpace_prod_onePoint :
    ¬LindelofSpace (FranklinRajagopalan × OnePoint FranklinRajagopalan) := fun _ ↦
  not_compactSpace_prod_onePoint LindelofSpace.compactSpace

/-- `FR × FR⁺` is not σ-compact. -/
theorem not_sigmaCompactSpace_prod_onePoint :
    ¬SigmaCompactSpace (FranklinRajagopalan × OnePoint FranklinRajagopalan) := fun _ ↦
  not_lindelofSpace_prod_onePoint inferInstance

/-- `FR × FR⁺` is not first countable, since its factor `FR⁺` is not. -/
theorem not_firstCountableTopology_prod_onePoint :
    ¬FirstCountableTopology (FranklinRajagopalan × OnePoint FranklinRajagopalan) := fun _ ↦
  not_firstCountableTopology_onePoint (isEmbedding_prodMkRight (nat 0)).firstCountableTopology

/-- `FR × FR⁺` is not second countable. -/
theorem not_secondCountableTopology_prod_onePoint :
    ¬SecondCountableTopology (FranklinRajagopalan × OnePoint FranklinRajagopalan) := fun _ ↦
  not_firstCountableTopology_prod_onePoint inferInstance

/-- `FR × FR⁺` is not metrizable. -/
theorem not_metrizableSpace_prod_onePoint :
    ¬MetrizableSpace (FranklinRajagopalan × OnePoint FranklinRajagopalan) := fun _ ↦
  not_normalSpace_prod_onePoint inferInstance

/-- `FR × FR⁺` is not completely normal. -/
theorem not_completelyNormalSpace_prod_onePoint :
    ¬CompletelyNormalSpace (FranklinRajagopalan × OnePoint FranklinRajagopalan) := fun _ ↦
  not_normalSpace_prod_onePoint inferInstance

/-- `FR × FR⁺` is not perfectly normal. -/
theorem not_perfectlyNormalSpace_prod_onePoint :
    ¬PerfectlyNormalSpace (FranklinRajagopalan × OnePoint FranklinRajagopalan) := fun h ↦
  not_normalSpace_prod_onePoint h.toNormalSpace

end FranklinRajagopalan

end TopologyByExample
