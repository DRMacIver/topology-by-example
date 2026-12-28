/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
import TopologyByExample.Spaces.PengWuPowers.Normal
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CpExtraDensity
import TopologyByExample.OpenProblems.Resolved.GenericCube

/-!
# A hereditarily separable countably compact group whose function space is not normal

Under the Continuum Hypothesis we construct a countably compact subgroup `G` of the power of the
two-element group with exponent `ω₁`. It is hereditarily finally dense in the sense of Hajnal and
Juhász, so it is hereditarily separable and completely normal, and it is not compact.

For every countable ordinal `ξ` the group contains two elements `z ξ` and `z' ξ` which vanish at
all `ν ≤ ξ` and are such that at every `ν > ξ` at least one of them is not zero. For this reason
the coordinate functions form an uncountable closed discrete subset of the space of continuous real
functions on `G` with the topology of pointwise convergence. That space is dense in a separable
power of the real line, and a well-known argument shows that it is not normal. So it is not
Lindelöf either.

## References

* A. Hajnal, I. Juhász, *A separable normal topological group need not be Lindelöf*, General
  Topology Appl. 6 (1976), 199–205.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.HfdGroup

open FinallyDense GenericCube

/-- A set of three functions on which every nontrivial sum of coordinates takes both values. -/
theorem ample : Ample {v : Fin 3 → ZMod 2 | v 1 = 1 ∨ v 2 = 1} := by
  refine ⟨⟨fun _ ↦ 1, Or.inl rfl⟩, ?_⟩
  simp only [mem_ofPred_eq]
  decide

/-- The generic subgroup under the Continuum Hypothesis. -/
theorem exists_subgroup (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ∃ G : AddSubgroup Cube, HFD (G : Set Cube) ∧ #G ≤ ℵ₁ ∧
      (∀ (β : OmegaOne) (u : Cube), ∃ x ∈ G, ∀ ν < β, x ν = u ν) ∧
      ∀ ξ : OmegaOne, ∃ z ∈ G, ∃ z' ∈ G, (∀ ν ≤ ξ, z ν = 0 ∧ z' ν = 0) ∧
        ∀ ν > ξ, z ν = 1 ∨ z' ν = 1 := by
  obtain ⟨y, hy⟩ := exists_book hCH
  obtain ⟨x, hx, hxΛ, hH⟩ := exists_generic hCH ample.splits
    fun ξ ν j ↦ if j = 0 then y ξ ν else 0
  refine ⟨(totalHom x).range, hfd_range fun w hw ↦ hH 1 w ⟨rfl, hw⟩, ?_, fun β u ↦ ?_, fun ξ ↦ ?_⟩
  · refine mk_range_le.trans ?_
    obtain ⟨E, hE⟩ := exists_enumeration (J := Fin 3) hCH
    rw [← mk_omegaOne]
    exact mk_le_of_surjective (f := fun η ↦ E η 0) fun w ↦ by
      obtain ⟨η, hη⟩ := hE fun _ ↦ w
      exact ⟨η, congrFun hη 0⟩
  · obtain ⟨ξ, hβ, hξ⟩ := hy β u
    refine ⟨_, ⟨Finsupp.single ξ (Pi.single 0 1), rfl⟩, fun ν hν ↦ ?_⟩
    change total x _ ν = _
    rw [total_single, hx ξ ν (hν.le.trans hβ), ← hξ ν hν]
    rfl
  · refine ⟨_, ⟨Finsupp.single ξ (Pi.single 1 1), rfl⟩, _, ⟨Finsupp.single ξ (Pi.single 2 1), rfl⟩,
      fun ν hν ↦ ⟨?_, ?_⟩, fun ν hν ↦ ?_⟩
    · change total x _ ν = _
      rw [total_single, hx ξ ν hν]
      rfl
    · change total x _ ν = _
      rw [total_single, hx ξ ν hν]
      rfl
    · change total x _ ν = _ ∨ total x _ ν = _
      rw [total_single, total_single]
      exact hxΛ ξ ν hν

section FunctionSpace

variable (G : AddSubgroup Cube)

/-- The real value of an element of the group with two elements. -/
private def real (u : ZMod 2) : ℝ := if u = 1 then 1 else 0

/-- A coordinate as a continuous real function on the group. -/
private def coord (ν : OmegaOne) : CpSpace (Multiplicative G) :=
  ⟨fun g ↦ real (g.toAdd.val ν), (continuous_of_discreteTopology (f := real)).comp
    ((continuous_apply ν).comp (continuous_subtypeVal.comp continuous_toAdd))⟩

private theorem isOpen_eval (g : Multiplicative G) {U : Set ℝ} (hU : IsOpen U) :
    IsOpen {f : CpSpace (Multiplicative G) | f.val g ∈ U} :=
  hU.preimage ((continuous_apply g).comp continuous_subtypeVal)

variable {G}

/-- The coordinates form a locally finite family of points of the function space. -/
private theorem locallyFinite_coord
    (hp : ∀ (β : OmegaOne) (u : Cube), ∃ x ∈ G, ∀ ν < β, x ν = u ν)
    (hz : ∀ ξ : OmegaOne, ∃ z ∈ G, ∃ z' ∈ G, (∀ ν ≤ ξ, z ν = 0 ∧ z' ν = 0) ∧
        ∀ ν > ξ, z ν = 1 ∨ z' ν = 1) :
    LocallyFinite fun ν : OmegaOne ↦ ({coord G ν} : Set (CpSpace (Multiplicative G))) := by
  intro f
  by_cases h0 : f.val 1 = 0
  swap
  · refine ⟨{g | g.val 1 ∈ ({0} : Set ℝ)ᶜ},
      (isOpen_eval G 1 isClosed_singleton.isOpen_compl).mem_nhds h0, ?_⟩
    refine finite_empty.subset fun ν ⟨g, hg, hgU⟩ ↦ ?_
    rw [mem_singleton_iff.mp hg] at hgU
    exact hgU (show real 0 = 0 by simp [real])
  -- a neighbourhood of the neutral element on which `f` is small
  have hsmall : {g : Multiplicative G | |f.val g| < 1 / 2} ∈ 𝓝 1 := by
    refine (isOpen_lt (continuous_abs.comp f.property) continuous_const).mem_nhds ?_
    change |f.val 1| < 1 / 2
    rw [h0]
    norm_num
  obtain ⟨V, hV, hVf⟩ : ∃ V ∈ 𝓝 (0 : Cube), ∀ g : G, g.val ∈ V → |f.val (.ofAdd g)| < 1 / 2 := by
    have h1 : {g : G | |f.val (.ofAdd g)| < 1 / 2} ∈ 𝓝 (0 : G) := hsmall
    obtain ⟨V, hV, hs⟩ := (mem_nhds_subtype _ _ _).mp h1
    exact ⟨V, hV, fun g hg ↦ hs hg⟩
  obtain ⟨a, ha⟩ := exists_cyl hV
  obtain ⟨ξ, hξ⟩ := a.finite_toSet.bddAbove
  obtain ⟨z, hzG, z', hz'G, hz0, hz1⟩ := hz ξ
  obtain ⟨δ, hδ⟩ := exists_gt ξ
  obtain ⟨x, hxG, hx⟩ := hp δ fun ν ↦ if ν ∈ a then 0 else 1
  have hzf : |f.val (.ofAdd ⟨z, hzG⟩)| < 1 / 2 := hVf _ (ha fun ν hν ↦ (hz0 ν (hξ hν)).1)
  have hzf' : |f.val (.ofAdd ⟨z', hz'G⟩)| < 1 / 2 := hVf _ (ha fun ν hν ↦ (hz0 ν (hξ hν)).2)
  have hxf : |f.val (.ofAdd ⟨x, hxG⟩)| < 1 / 2 := hVf _ (ha fun ν hν ↦ by
    exact (hx ν ((hξ hν).trans_lt hδ)).trans (ite_eq_left hν))
  have hU : IsOpen {t : ℝ | |t| < 1 / 2} := isOpen_lt continuous_abs continuous_const
  refine ⟨_, ((isOpen_eval G (.ofAdd ⟨z, hzG⟩) hU).inter
    ((isOpen_eval G (.ofAdd ⟨z', hz'G⟩) hU).inter
      (isOpen_eval G (.ofAdd ⟨x, hxG⟩) hU))).mem_nhds ⟨hzf, hzf', hxf⟩, ?_⟩
  refine a.finite_toSet.subset fun ν ⟨g, hg, hg1, hg2, hg3⟩ ↦ ?_
  rw [mem_singleton_iff.mp hg] at hg1 hg2 hg3
  have hone {u : ZMod 2} (h : |real u| < 1 / 2) : u ≠ 1 := fun h1 ↦ by
    rw [h1, real, ite_eq_left rfl] at h
    norm_num at h
  have hνξ : ν ≤ ξ := not_lt.mp fun h ↦ (hz1 ν h).elim (hone hg1) (hone hg2)
  by_contra hν
  refine hone hg3 ?_
  change x ν = 1
  exact (hx ν (hνξ.trans_lt hδ)).trans (ite_eq_right hν)

/-- The function space of the group is not normal. -/
theorem not_normal (hc : #G ≤ ℵ₁)
    (hp : ∀ (β : OmegaOne) (u : Cube), ∃ x ∈ G, ∀ ν < β, x ν = u ν)
    (hz : ∀ ξ : OmegaOne, ∃ z ∈ G, ∃ z' ∈ G, (∀ ν ≤ ξ, z ν = 0 ∧ z' ν = 0) ∧
        ∀ ν > ξ, z ν = 1 ∨ z' ν = 1) :
    ¬ NormalSpace (CpSpace (Multiplicative G)) := by
  have hinj : Function.Injective (coord G) := fun μ ν h ↦ by
    by_contra hne
    obtain ⟨δ, hδ⟩ := exists_gt (max μ ν)
    obtain ⟨x, hxG, hx⟩ := hp δ fun κ ↦ if κ = μ then 1 else 0
    have h1 := congrFun (congrArg Subtype.val h) (.ofAdd ⟨x, hxG⟩)
    change real (x μ) = real (x ν) at h1
    rw [hx μ ((le_max_left _ _).trans_lt hδ), hx ν ((le_max_right _ _).trans_lt hδ),
      ite_eq_left rfl,
      ite_eq_right (Ne.symm hne)] at h1
    simp [real] at h1
  have : T1Space (CpSpace (Multiplicative G)) :=
    inferInstanceAs (T1Space {f : Multiplicative G → ℝ // Continuous f})
  have : CompletelyRegularSpace (Multiplicative G) := inferInstanceAs (CompletelyRegularSpace G)
  have hcl (S : Set OmegaOne) : IsClosed (coord G '' S) := by
    have := ((locallyFinite_coord hp hz).comp_injective
      (Subtype.val_injective (p := (· ∈ S)))).isClosed_iUnion fun _ ↦ isClosed_singleton
    convert this using 1
    ext f
    simp [eq_comm]
  -- the group has as many elements as there are countable ordinals
  have hcard : #G = ℵ₁ := by
    refine hc.antisymm ?_
    choose x hxG hx using fun ν : OmegaOne ↦
      hp (Order.succ ν) fun κ ↦ if κ = ν then (1 : ZMod 2) else 0
    rw [← mk_omegaOne]
    refine mk_le_of_injective (f := fun ν ↦ (⟨x ν, hxG ν⟩ : G)) ?_
    have hlt {μ ν : OmegaOne} (hμν : μ < ν) : (⟨x μ, hxG μ⟩ : G) ≠ ⟨x ν, hxG ν⟩ := ?_
    · intro μ ν h
      exact le_antisymm (not_lt.1 fun hlt' ↦ hlt hlt' h.symm) (not_lt.1 fun hlt' ↦ hlt hlt' h)
    intro h
    have h1 : x μ μ = x ν μ := congrFun (congrArg Subtype.val h) μ
    rw [hx μ μ (Order.lt_succ μ), hx ν μ (hμν.trans (Order.lt_succ ν)), ite_eq_left rfl,
      ite_eq_right hμν.ne] at h1
    exact one_ne_zero h1
  obtain ⟨e⟩ : Nonempty (OmegaOne ≃ Multiplicative G) := by
    rw [← Cardinal.eq, mk_omegaOne]
    exact hcard.symm
  have hsep : SeparableSpace (OmegaOne → ℝ) := by
    have h : #OmegaOne ≤ #(ℕ → Bool) := by
      rw [mk_omegaOne, mk_arrow, lift_id, lift_id, mk_bool, mk_eq_aleph0, two_power_aleph0]
      exact aleph_one_le_continuum
    obtain ⟨i⟩ := h
    exact OpenProblems.Solutions.CompactAbelian.separableSpace_pi_of_injective i i.injective
  let h : (Multiplicative G → ℝ) ≃ₜ (OmegaOne → ℝ) :=
    (Homeomorph.piCongrLeft (Y := fun _ ↦ ℝ) e).symm
  have hemb : IsEmbedding fun f : CpSpace (Multiplicative G) ↦ h f.val :=
    h.isEmbedding.comp IsEmbedding.subtypeVal
  have hdense : DenseRange fun f : CpSpace (Multiplicative G) ↦ h f.val := by
    refine h.surjective.denseRange.comp ?_ h.continuous
    refine (PointwiseFunctionSpace.denseRange_toFun (X := Multiplicative G) (Y := ℝ)).mono ?_
    rintro _ ⟨g, rfl⟩
    exact ⟨⟨g.toFun, g.toContinuousMap.continuous⟩, rfl⟩
  exact PengWuPowers.not_normal_of_discrete hemb hdense hinj hcl

end FunctionSpace

/-- Under the Continuum Hypothesis there is a hereditarily separable, completely normal, countably
compact group which is not compact and whose function space is not normal. -/
theorem exists_group (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G), IsTopologicalGroup G ∧ T2Space G ∧
      HereditarilySeparableSpace G ∧ CompletelyNormalSpace G ∧ CountablyCompactSpace G ∧
      ¬ CompactSpace G ∧ ¬ NormalSpace (CpSpace G) := by
  obtain ⟨G, hH, hc, hp, hz⟩ := exists_subgroup hCH
  exact ⟨Multiplicative G, inferInstance, inferInstance, inferInstance, inferInstance,
    hH.hereditarilySeparable, hH.completelyNormal, hH.countablyCompact hp, hH.not_compact hp,
    not_normal hc hp hz⟩

private theorem normal_of_lindelof {G : Type} [TopologicalSpace G] (h : LindelofSpace (CpSpace G)) :
    NormalSpace (CpSpace G) := by
  have : RegularSpace (CpSpace G) :=
    inferInstanceAs (RegularSpace {f : G → ℝ // Continuous f})
  infer_instance

/-- Under the Continuum Hypothesis there is a completely normal countably compact Hausdorff group
which is not compact. -/
public theorem op0312 (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ArhangelskiiTkachenkoGroups1.At421ZfcHereditarilyNormalCountablyCompactNonCompactGroup := by
  obtain ⟨G, _, _, hG, _, -, _, hcc, hn, -⟩ := exists_group hCH
  exact ⟨G, inferInstance, inferInstance, hG, { }, hcc, hn⟩

/-- Under the Continuum Hypothesis the function space of a hereditarily separable countably compact
Hausdorff group need not be normal. -/
public theorem op2809_not (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ ArhangelskiiTkachenkoGroups2.HereditarilySeparableCountablyCompactGroupCpNormal := by
  obtain ⟨G, _, _, hG, h2, hs, -, hcc, -, hn⟩ := exists_group hCH
  exact fun h ↦ hn (h G hG h2 hs hcc)

/-- Under the Continuum Hypothesis the function space of a hereditarily separable countably compact
Hausdorff group need not be Lindelöf. -/
public theorem op2808_not (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ ArhangelskiiTkachenkoGroups2.HereditarilySeparableCountablyCompactGroupCpLindelof := by
  obtain ⟨G, _, _, hG, h2, hs, -, hcc, -, hn⟩ := exists_group hCH
  exact fun h ↦ hn (normal_of_lindelof (h G hG h2 hs hcc))

/-- Under the Continuum Hypothesis the function space of a countably tight countably compact
Hausdorff group need not be normal. -/
public theorem op2363_not (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ ArhangelskiiTkachenkoGroups2.CountablyCompactCountablyTightGroupCpNormal := by
  obtain ⟨G, _, _, hG, h2, hs, -, hcc, -, hn⟩ := exists_group hCH
  exact fun h ↦ hn (h G hG h2 hcc CompactHausdorff.hereditarilySeparable_countablyTight)

/-- Under the Continuum Hypothesis the function space of a countably tight countably compact
Hausdorff group need not be Lindelöf. -/
public theorem op2362_not (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ ArhangelskiiTkachenkoGroups2.CountablyCompactCountablyTightGroupCpLindelof := by
  obtain ⟨G, _, _, hG, h2, hs, -, hcc, -, hn⟩ := exists_group hCH
  exact fun h ↦ hn (normal_of_lindelof
    (h G hG h2 hcc CompactHausdorff.hereditarilySeparable_countablyTight))

end TopologyByExample.OpenProblems.Resolved.HfdGroup
