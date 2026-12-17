/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CuratedPruningPass1
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.SparseTwin008
public import TopologyByExample.Theorems.SparseTwin027
public import TopologyByExample.Theorems.TinyBundle056

/-!
# `TopologyByExample.Theorems.TinyBundle064`

Antichain bundle of 3 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.DendriteFiniteTrees
section _Consolidated_001

/-!
# Finite arc hulls and uniform first-point approximation

Joining finitely many points to a fixed root gives a compact connected finite
union of arcs. First-point retractions onto these hulls approximate the identity
uniformly as the chosen finite sets become dense. Adding one new endpoint adds
exactly the arc between that endpoint and its first point on the old hull.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology Metric

namespace TopologyByExample.DendriteTheory

variable {X : Type*} [TopologicalSpace X]

/-- The finite arc hull rooted at a point, including the root for an empty set of endpoints. -/
def finiteArcHull (a : X) (F : Finset X) : Set X := {a} ∪ ⋃ x ∈ F, arcHull a x

/-- The root belongs to every finite arc hull. -/
theorem root_mem_finiteArcHull (a : X) (F : Finset X) : a ∈ finiteArcHull a F := Or.inl rfl

/-- Each chosen endpoint belongs to the finite arc hull. -/
theorem mem_finiteArcHull {a x : X} {F : Finset X} (hx : x ∈ F) :
    x ∈ finiteArcHull a F := Or.inr (mem_iUnion.mpr ⟨x,
      mem_iUnion.mpr ⟨hx, right_mem_arcHull a x⟩⟩)

/-- The finite hull with no chosen endpoints is the root alone. -/
theorem finiteArcHull_empty (a : X) : finiteArcHull a ∅ = {a} := by
  simp [finiteArcHull]

/-- Adding an endpoint adds its arc from the root. -/
theorem finiteArcHull_insert [DecidableEq X] (a b : X) (F : Finset X) :
    finiteArcHull a (insert b F) = arcHull a b ∪ finiteArcHull a F := by
  ext x
  simp only [finiteArcHull, mem_union, mem_singleton_iff, mem_iUnion,
    Finset.mem_insert]
  aesop

/-- Finite arc hulls increase with their endpoint sets. -/
theorem finiteArcHull_mono (a : X) {F G : Finset X} (hFG : F ⊆ G) :
    finiteArcHull a F ⊆ finiteArcHull a G := by
  rintro x (hx | hx)
  · exact Or.inl hx
  · obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp hx
    exact Or.inr (mem_iUnion₂.mpr ⟨y, hFG hy, hxy⟩)

variable [T2Space X] [LocallyPathConnectedSpace X] [InjectivelyPathConnectedSpace X]
variable (hX : NoSimpleClosedCurve X)

include hX in
/-- A finite arc hull is compact. -/
theorem isCompact_finiteArcHull (a : X) (F : Finset X) : IsCompact (finiteArcHull a F) := by
  classical
  induction F using Finset.induction_on with
  | empty => rw [finiteArcHull_empty]; exact isCompact_singleton
  | @insert b F _ ih =>
    rw [finiteArcHull_insert]
    exact (isCompact_arcHull hX a b).union ih

include hX in
/-- A finite arc hull is connected. -/
theorem isPreconnected_finiteArcHull (a : X) (F : Finset X) :
    IsPreconnected (finiteArcHull a F) := by
  classical
  induction F using Finset.induction_on with
  | empty => rw [finiteArcHull_empty]; exact isPreconnected_singleton
  | @insert b F _ ih =>
    rw [finiteArcHull_insert]
    exact (isPreconnected_arcHull hX a b).union a (left_mem_arcHull a b)
      (root_mem_finiteArcHull a F) ih

include hX in
/-- Adjoining an arc from a target to a new point adds only the final gate arc. -/
theorem arcHull_union_eq_gateArc_union {K : Set X} (hK : IsClosed K) (hne : K.Nonempty)
    (hconn : IsPreconnected K) {a : X} (ha : a ∈ K) (x : X) :
    arcHull a x ∪ K = arcHull (gateMap K hK hne x) x ∪ K := by
  let p := gateMap K hK hne x
  have hpK := (gateMap_isGate hK hne x).1
  have hp : p ∈ arcHull a x := by
    rw [arcHull_comm]
    exact gateMap_mem_arcHull hX hK hne hconn x ha
  apply Subset.antisymm
  · rintro z (hz | hz)
    · rcases arcHull_triangle_subset hX a p x hz with hz | hz
      · exact Or.inr (arcHull_subset hconn ha hpK hz)
      · exact Or.inl hz
    · exact Or.inr hz
  · rintro z (hz | hz)
    · exact Or.inl (arcHull_subset_arcHull hX hp (right_mem_arcHull a x) hz)
    · exact Or.inr hz

/-- The actual retraction onto a rooted finite arc hull. -/
def finiteTreeRetraction (a : X) (F : Finset X) : C(X, finiteArcHull a F) :=
  firstPointRetraction hX _ (isCompact_finiteArcHull hX a F).isClosed
    ⟨a, root_mem_finiteArcHull a F⟩ (isPreconnected_finiteArcHull hX a F)

/-- Finite-tree retractions fix every point of the finite hull. -/
theorem finiteTreeRetraction_apply (a : X) (F : Finset X) (x : finiteArcHull a F) :
    finiteTreeRetraction hX a F x.val = x := firstPointRetraction_apply hX _ _ _ x

/-- Each finite-tree retraction is onto. -/
theorem surjective_finiteTreeRetraction (a : X) (F : Finset X) :
    Function.Surjective (finiteTreeRetraction hX a F) :=
  surjective_firstPointRetraction hX _ _ _

/-- Finite-tree retractions commute when the endpoint sets are nested. -/
theorem finiteTreeRetraction_comp (a : X) {F G : Finset X} (hFG : F ⊆ G) (x : X) :
    finiteTreeRetraction hX a F (finiteTreeRetraction hX a G x).val =
      finiteTreeRetraction hX a F x := by
  apply Subtype.ext
  exact gateMap_comp_of_subset hX (isCompact_finiteArcHull hX a F).isClosed
    ⟨a, root_mem_finiteArcHull a F⟩ (isPreconnected_finiteArcHull hX a F)
    (isCompact_finiteArcHull hX a G).isClosed ⟨a, root_mem_finiteArcHull a G⟩
    (isPreconnected_finiteArcHull hX a G) (finiteArcHull_mono a hFG) x

end DendriteTheory

namespace DendriteTheory

variable {X : Type*} [MetricSpace X] [CompactSpace X] [LocallyPathConnectedSpace X]
variable [InjectivelyPathConnectedSpace X] (hX : NoSimpleClosedCurve X)

include hX in
/-- A sufficiently dense target has a uniformly small first-point retraction. -/
theorem exists_small_gate_radius {ε : ℝ} (hε : 0 < ε) :
    ∃ δ > 0, ∀ (K : Set X) (hK : IsClosed K) (hne : K.Nonempty),
      IsPreconnected K → (∀ x : X, ∃ y ∈ K, dist x y < δ) →
        ∀ x : X, dist (gateMap K hK hne x) x < ε := by
  obtain ⟨δ, hδ, hsmall⟩ := Peano.exists_uniform_small_paths (X := X) hε
  refine ⟨δ, hδ, ?_⟩
  intro K hK hne hconn hdense x
  obtain ⟨y, hy, hxy⟩ := hdense x
  obtain ⟨p, hp⟩ := hsmall x y hxy
  have hsub : arcHull x y ⊆ range p := arcHull_subset
    (isPreconnected_range p.continuous) p.source_mem_range p.target_mem_range
  obtain ⟨t, ht⟩ := hsub (gateMap_mem_arcHull hX hK hne hconn x hy)
  rw [← ht]
  exact hp t

/-- Finite arc hulls admit first-point retractions arbitrarily close to the identity. -/
theorem exists_finiteTreeRetraction_close (a : X) {ε : ℝ} (hε : 0 < ε) :
    ∃ F : Finset X, ∀ G : Finset X, F ⊆ G →
      ∀ x : X, dist (finiteTreeRetraction hX a G x).val x < ε := by
  classical
  obtain ⟨δ, hδ, hgate⟩ := exists_small_gate_radius hX hε
  obtain ⟨S, hSf, hSc⟩ := Metric.totallyBounded_iff.mp
    (isCompact_univ : IsCompact (univ : Set X)).totallyBounded δ hδ
  refine ⟨hSf.toFinset, ?_⟩
  intro G hFG x
  apply hgate _ (isCompact_finiteArcHull hX a G).isClosed
    ⟨a, root_mem_finiteArcHull a G⟩ (isPreconnected_finiteArcHull hX a G) ?_ x
  intro z
  obtain ⟨y, hyS, hzy⟩ := mem_iUnion₂.mp (hSc (mem_univ z))
  exact ⟨y, mem_finiteArcHull (hFG (hSf.mem_toFinset.mpr hyS)), hzy⟩

end DendriteTheory
end TopologyByExample
end
end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.CuratedPruningPass3
section _Consolidated_002

/-!
# Curated-100 pruning pass 3 theorems

Four elementary implications resolving high-leverage curated-100 size-3 clusters:

* `TopologyByExample.firstCountable_pSpace_alexandrovDiscrete`: every first-countable P-space is
  Alexandrov.
* `TopologyByExample.firstCountable_pSpace_locallyCompactSpace`: every first-countable P-space is
  locally compact.
* `TopologyByExample.firstCountable_not_hasNontrivialConvergentSequence_anticompact`: every
  first-countable space with no nontrivial convergent sequence is anticompact.
* `TopologyByExample.firstCountable_not_hasNontrivialConvergentSequence_alexandrov`: every
  first-countable space with no nontrivial convergent sequence is Alexandrov.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Filter Set Topology

namespace TopologyByExample

universe u

/-! ### 1. First-countable P-spaces are Alexandrov and locally compact -/

/-- Every first-countable P-space is Alexandrov. -/
theorem firstCountable_pSpace_alexandrovDiscrete {X : Type u} [TopologicalSpace X]
    [FirstCountableTopology X] [hP : PSpace X] : AlexandrovDiscrete X := by
  refine ⟨fun S hS ↦ ?_⟩
  rw [isOpen_iff_mem_nhds]
  intro x hx
  obtain ⟨u, hbasis, _⟩ := exists_antitone_basis (𝓝 x)
  have hopen_n : ∀ n : ℕ, ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ V ⊆ u n := fun n ↦ by
    obtain ⟨V, hVu, hVo, hxV⟩ := mem_nhds_iff.mp (hbasis.mem_iff.mpr ⟨n, trivial, Subset.rfl⟩)
    exact ⟨V, hVo, hxV, hVu⟩
  choose V hVo hxV hVu using hopen_n
  have hIo : IsOpen (⋂ n : ℕ, V n) := hP.isOpen_of_isGδ _ (IsGδ.iInter_of_isOpen hVo)
  have hxI : x ∈ ⋂ n : ℕ, V n := mem_iInter.mpr hxV
  have hIsub : (⋂ n : ℕ, V n) ⊆ ⋂₀ S := by
    intro y hy U hUS
    obtain ⟨n, _, hn⟩ := hbasis.mem_iff.mp ((hS U hUS).mem_nhds (hx U hUS))
    exact hn (hVu n (mem_iInter.mp hy n))
  exact Filter.mem_of_superset (hIo.mem_nhds hxI) hIsub

/-- Every first-countable P-space is locally compact. -/
theorem firstCountable_pSpace_locallyCompactSpace {X : Type u} [TopologicalSpace X]
    [FirstCountableTopology X] [hP : PSpace X] : LocallyCompactSpace X := by
  have hA : AlexandrovDiscrete X := firstCountable_pSpace_alexandrovDiscrete
  refine ⟨fun x s hs ↦ ?_⟩
  let M : Set X := ⋂₀ {U : Set X | IsOpen U ∧ x ∈ U}
  have hMo : IsOpen M := hA.isOpen_sInter _ fun _ h ↦ h.1
  have hxM : x ∈ M := fun _ h ↦ h.2
  have hMsub : ∀ U : Set X, IsOpen U → x ∈ U → M ⊆ U := fun U hUo hxU ↦
    sInter_subset_of_mem ⟨hUo, hxU⟩
  have hMc : IsCompact M := by
    refine isCompact_iff_finite_subcover.mpr fun U hUo hcov ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hxM)
    exact ⟨{i}, fun y hy ↦
      mem_iUnion₂.mpr ⟨i, Finset.mem_singleton_self i, hMsub (U i) (hUo i) hi hy⟩⟩
  obtain ⟨U, hUs, hUo, hxU⟩ := mem_nhds_iff.mp hs
  exact ⟨M, hMo.mem_nhds hxM, (hMsub U hUo hxU).trans hUs, hMc⟩

/-! ### 2. First-countable spaces with no nontrivial convergent sequence -/

/-- In a first-countable space with no nontrivial convergent sequence, every point has a finite
open neighbourhood. -/
private theorem exists_finite_open_nhds_of_firstCountable_not_ncs {X : Type u} [TopologicalSpace X]
    [FirstCountableTopology X] (hncs : ¬ HasNontrivialConvergentSequence X) (x : X) :
    ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ U.Finite := by
  obtain ⟨u, hbasis, hu_anti⟩ := exists_antitone_basis (𝓝 x)
  by_contra hinf
  push Not at hinf
  have hu_inf : ∀ n : ℕ, (u n).Infinite := fun n ↦ by
    obtain ⟨V, hVu, hVo, hxV⟩ := mem_nhds_iff.mp (hbasis.mem_iff.mpr ⟨n, trivial, Subset.rfl⟩)
    exact (hinf V hVo hxV).mono hVu
  -- Recursively choose pairwise distinct points `seq n ∈ u n`.
  let P : ℕ → Type u := fun n ↦ {l : List X // l.length = n ∧ l.Nodup ∧
      ∀ (i : ℕ) (hi : i < l.length), l[i] ∈ u i}
  let build : ∀ n : ℕ, P n := Nat.rec
    ⟨[], rfl, List.nodup_nil, fun _ hi ↦ absurd hi (Nat.not_lt_zero _)⟩
    fun n prev ↦
      let ⟨l, hlen, hnd, hmem⟩ := prev
      have hne : (u n \ {y | y ∈ l}).Nonempty :=
        ((hu_inf n).sdiff l.finite_toSet).nonempty
      let y : X := Classical.choose hne
      have hy : y ∈ u n \ {z | z ∈ l} := Classical.choose_spec hne
      ⟨l ++ [y], by simp [hlen], by
        rw [List.nodup_append]
        refine ⟨hnd, List.nodup_singleton y, fun a ha b hb heq ↦ ?_⟩
        rw [List.mem_singleton] at hb
        subst hb; subst heq
        exact hy.2 ha,
       fun i hi ↦ by
        rw [List.length_append, List.length_singleton, hlen] at hi
        by_cases hlt : i < n
        · have hi' : i < l.length := by omega
          rw [List.getElem_append_left hi']
          exact hmem i hi'
        · have hi_eq : i = n := by omega
          subst hi_eq
          have hget : (l ++ [y])[l.length] = y := by simp
          simpa [hlen] using hy.1⟩
  let seq : ℕ → X := fun n ↦
    (build (n + 1)).val[n]'(by rw [(build (n + 1)).property.1]; omega)
  have hprefix : ∀ (m n : ℕ) (hnm : n < m),
      (build m).val[n]'(by rw [(build m).property.1]; exact hnm) = seq n := by
    intro m
    induction m with
    | zero => intro _ h; exact absurd h (Nat.not_lt_zero _)
    | succ k ih =>
      intro n hnk
      by_cases hlt : n < k
      · have hlen : n < (build k).val.length := by rw [(build k).property.1]; omega
        have h1 : (build (k + 1)).val[n]'(by rw [(build (k + 1)).property.1]; omega) =
            (build k).val[n]'hlen :=
          List.getElem_append_left hlen
        exact h1.trans (ih n hlt)
      · have hkn : n = k := by omega
        subst hkn
        rfl
  have hseq_mem : ∀ n : ℕ, seq n ∈ u n := fun n ↦
    (build (n + 1)).property.2.2 n (by rw [(build (n + 1)).property.1]; omega)
  have hseq_inj : Function.Injective seq := by
    intro i j hij
    let m := max i j + 1
    have hi : i < m := by omega
    have hj : j < m := by omega
    have hi' : i < (build m).val.length := by rw [(build m).property.1]; exact hi
    have hj' : j < (build m).val.length := by rw [(build m).property.1]; exact hj
    have heq : (build m).val[i]'hi' = (build m).val[j]'hj' := by
      rw [hprefix m i hi, hprefix m j hj, hij]
    exact (List.Nodup.getElem_inj_iff (build m).property.2.1).mp heq
  have hseq_tend : Tendsto seq atTop (𝓝 x) := by
    rw [hbasis.tendsto_right_iff]
    intro N _
    rw [eventually_atTop]
    exact ⟨N, fun n hn ↦ hu_anti hn (hseq_mem n)⟩
  exact hncs ⟨seq, x, hseq_inj, hseq_tend⟩

/-- Every first-countable space with no nontrivial convergent sequence is anticompact. -/
theorem firstCountable_not_hasNontrivialConvergentSequence_anticompact {X : Type u}
    [TopologicalSpace X] [FirstCountableTopology X]
    (hncs : ¬ HasNontrivialConvergentSequence X) : AnticompactSpace X := by
  refine ⟨fun K hKc ↦ ?_⟩
  have hcov : ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ U.Finite :=
    exists_finite_open_nhds_of_firstCountable_not_ncs hncs
  choose U hUo hxU hUfin using hcov
  obtain ⟨t, ht⟩ := hKc.elim_finite_subcover U hUo fun x _ ↦ mem_iUnion.mpr ⟨x, hxU x⟩
  exact (t.finite_toSet.biUnion fun x _ ↦ hUfin x).subset ht

/-- Every first-countable space with no nontrivial convergent sequence is Alexandrov. -/
theorem firstCountable_not_hasNontrivialConvergentSequence_alexandrov {X : Type u}
    [TopologicalSpace X] [FirstCountableTopology X]
    (hncs : ¬ HasNontrivialConvergentSequence X) : AlexandrovDiscrete X := by
  refine ⟨fun S hS ↦ ?_⟩
  rw [isOpen_iff_mem_nhds]
  intro x hx
  obtain ⟨U₀, hU₀o, hxU₀, hU₀fin⟩ :=
    exists_finite_open_nhds_of_firstCountable_not_ncs hncs x
  let T : Set (Set X) := (fun W ↦ U₀ ∩ W) '' S
  have hTfin : T.Finite := by
    have hsub : T ⊆ 𝒫 U₀ := by
      rintro _ ⟨W, _, rfl⟩
      exact inter_subset_left
    exact hU₀fin.powerset.subset hsub
  have hTo : ∀ V ∈ T, IsOpen V := by
    rintro _ ⟨W, hWS, rfl⟩
    exact hU₀o.inter (hS W hWS)
  have hIo : IsOpen (U₀ ∩ ⋂₀ T) := hU₀o.inter (hTfin.isOpen_sInter hTo)
  have hxI : x ∈ U₀ ∩ ⋂₀ T := ⟨hxU₀, by rintro _ ⟨W, hWS, rfl⟩; exact ⟨hxU₀, hx W hWS⟩⟩
  have hIsub : U₀ ∩ ⋂₀ T ⊆ ⋂₀ S := fun y ⟨_, hyT⟩ W hWS ↦
    (hyT (U₀ ∩ W) ⟨W, hWS, rfl⟩).2
  exact Filter.mem_of_superset (hIo.mem_nhds hxI) hIsub

end TopologyByExample
end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.CuratedPruningPass2
section _Consolidated_003

/-!
# Curated-100 pruning pass 2 theorems

Three elementary implications resolving high-leverage curated-100 pairs and triples:

* `TopologyByExample.t0_hasDispersionPoint_soberSpace`: every $T_0$ space with a dispersion point
  is sober.
* `TopologyByExample.hasDispersionPoint_wellFilteredSpace`: every space with a dispersion point
  is well-filtered.
* `TopologyByExample.containsBetaNat_not_radialSpace`: no radial space contains a copy of
  $\beta\mathbb{N}$.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Filter Set Topology

namespace TopologyByExample

universe u

/-! ### 1. Every $T_0$ space with a dispersion point is sober -/

/-- Every $T_0$ space with a dispersion point is sober. -/
theorem t0_hasDispersionPoint_soberSpace {X : Type u} [TopologicalSpace X]
    [T0Space X] [HasDispersionPoint X] : SoberSpace X := by
  refine { toT0Space := inferInstance, sober := ?_ }
  intro F hFirr hFcl
  obtain ⟨p, hp⟩ := HasDispersionPoint.exists_point (X := X)
  by_cases hpF : p ∈ F
  · by_cases hFeq : closure ({p} : Set X) = F
    · exact ⟨p, hFeq⟩
    · have hsub : closure ({p} : Set X) ⊆ F :=
        closure_minimal (singleton_subset_iff.mpr hpF) hFcl
      have hne_diff : (F ∩ (closure ({p} : Set X))ᶜ).Nonempty := by
        by_contra hempty
        rw [not_nonempty_iff_eq_empty] at hempty
        apply hFeq
        exact Subset.antisymm hsub fun x hx ↦ by
          by_contra hxcl
          have : x ∈ F ∩ (closure ({p} : Set X))ᶜ := ⟨hx, hxcl⟩
          rw [hempty] at this
          exact this
      have hFU_irr : IsIrreducible (F ∩ (closure ({p} : Set X))ᶜ) := by
        refine ⟨hne_diff, fun U V hUo hVo hU hV ↦ ?_⟩
        have hFpre := hFirr.isPreirreducible
        have hU' : (F ∩ (U ∩ (closure ({p} : Set X))ᶜ)).Nonempty := by
          simpa [inter_assoc, inter_left_comm, inter_comm] using hU
        have hV' : (F ∩ (V ∩ (closure ({p} : Set X))ᶜ)).Nonempty := by
          simpa [inter_assoc, inter_left_comm, inter_comm] using hV
        obtain ⟨z, hzF, ⟨hzU, hzcl⟩, hzV, _⟩ :=
          hFpre (U ∩ (closure ({p} : Set X))ᶜ) (V ∩ (closure ({p} : Set X))ᶜ)
            (hUo.inter isClosed_closure.isOpen_compl)
            (hVo.inter isClosed_closure.isOpen_compl) hU' hV'
        exact ⟨z, ⟨hzF, hzcl⟩, hzU, hzV⟩
      have hFU_sub : F ∩ (closure ({p} : Set X))ᶜ ⊆ ({p} : Set X)ᶜ := fun z hz hzp ↦
        hz.2 (subset_closure (mem_singleton_iff.mpr hzp))
      have hFU_sing : (F ∩ (closure ({p} : Set X))ᶜ).Subsingleton :=
        hp _ hFU_sub hFU_irr.isPreirreducible.isPreconnected
      obtain ⟨y, hyF, hycl⟩ := hne_diff
      refine ⟨y, ?_⟩
      have hy_sub : closure ({y} : Set X) ⊆ F :=
        closure_minimal (singleton_subset_iff.mpr hyF) hFcl
      have hF_cov : F ⊆ closure ({y} : Set X) ∪ closure ({p} : Set X) := by
        intro z hz
        by_cases hzcl : z ∈ closure ({p} : Set X)
        · exact Or.inr hzcl
        · left
          have hzy : z = y := hFU_sing ⟨hz, hzcl⟩ ⟨hyF, hycl⟩
          rw [hzy]
          exact subset_closure rfl
      have hFy : F ⊆ closure ({y} : Set X) := by
        by_contra hnot
        obtain ⟨z, hzF, hzy⟩ := not_subset.mp hnot
        have h1 : (F ∩ (closure ({y} : Set X))ᶜ).Nonempty := ⟨z, hzF, hzy⟩
        have h2 : (F ∩ (closure ({p} : Set X))ᶜ).Nonempty := ⟨y, hyF, hycl⟩
        obtain ⟨w, hwF, hwy, hwp⟩ :=
          hFirr.isPreirreducible _ _ isClosed_closure.isOpen_compl
            isClosed_closure.isOpen_compl h1 h2
        rcases hF_cov hwF with h | h
        · exact hwy h
        · exact hwp h
      exact Subset.antisymm hy_sub hFy
  · have hFsub : F ⊆ ({p} : Set X)ᶜ := fun z hz hzp ↦ hpF (hzp ▸ hz)
    have hFsing : F.Subsingleton := hp F hFsub hFirr.isPreirreducible.isPreconnected
    obtain ⟨y, hyF⟩ := hFirr.nonempty
    refine ⟨y, Subset.antisymm
      (closure_minimal (singleton_subset_iff.mpr hyF) hFcl) (fun z hz ↦ ?_)⟩
    rw [hFsing hz hyF]
    exact subset_closure rfl

/-! ### 2. Every space with a dispersion point is well-filtered -/

/-- Every topological space with a dispersion point is well-filtered. -/
theorem hasDispersionPoint_wellFilteredSpace {X : Type u} [TopologicalSpace X]
    [HasDispersionPoint X] : WellFilteredSpace X := by
  by_cases hT0 : T0Space X
  · have : SoberSpace X := t0_hasDispersionPoint_soberSpace
    exact wellFilteredSpace_of_soberSpace
  · have : IndiscreteTopology X := indiscreteTopology_of_hasDispersionPoint_not_t0 hT0
    have : RegularSpace X := inferInstance
    exact regular_wellFilteredSpace

/-! ### 3. No radial space contains a copy of $\beta\mathbb{N}$ -/

/-- No radial topological space contains a topological copy of `βℕ`. -/
theorem containsBetaNat_not_radialSpace {X : Type u} [TopologicalSpace X]
    [hB : ContainsBetaNat X] : ¬ RadialSpace X := by
  intro hR
  obtain ⟨f, hf⟩ := hB.out
  let u : Ultrafilter ℕ := Ultrafilter.of (Filter.cofinite : Filter ℕ)
  have hu_free : ∀ n : ℕ, u ≠ pure n := by
    intro n h
    have h1 : ({n}ᶜ : Set ℕ) ∈ (Filter.cofinite : Filter ℕ) :=
      (Set.finite_singleton n).compl_mem_cofinite
    have h2 : ({n}ᶜ : Set ℕ) ∈ u := Ultrafilter.of_le _ h1
    rw [h] at h2
    exact h2 rfl
  let A : Set X := range (f ∘ (pure : ℕ → Ultrafilter ℕ))
  have hfu_cl : f u ∈ closure A := by
    have hcl : u ∈ closure (range (pure : ℕ → Ultrafilter ℕ)) := by
      rw [denseRange_pure.closure_eq]
      exact mem_univ u
    have hmap := image_closure_subset_closure_image hf.continuous ⟨u, hcl, rfl⟩
    simpa [A, range_comp] using hmap
  obtain ⟨S, hSne, hSlo, hSwf, hSA, hStend⟩ := hR.out A (f u) hfu_cl
  let : Nonempty S := hSne
  let : LinearOrder S := hSlo
  let : WellFoundedLT S := hSwf
  have hS_no_top : ∀ s : S, ∃ t : S, s < t := by
    intro s
    by_contra hmax
    push Not at hmax
    have hfu_mem : ∀ U : Set X, IsOpen U → f u ∈ U → s.val ∈ U := fun U hUo hU ↦ by
      obtain ⟨a, ha⟩ := eventually_atTop.mp (hStend.eventually (hUo.mem_nhds hU))
      exact ha s (hmax a)
    obtain ⟨n, hn⟩ := hSA s.property
    have hne : (pure n : Ultrafilter ℕ) ≠ u := (hu_free n).symm
    obtain ⟨V, W, _, hWo, hnV, huW, hdisj⟩ := t2_separation hne
    obtain ⟨U, hUo, hUpre⟩ := hf.isInducing.isOpen_iff.mp hWo
    have hfuU : f u ∈ U := by rwa [← mem_preimage, hUpre]
    have hsU : s.val ∈ U := hfu_mem U hUo hfuU
    have hnW : (pure n : Ultrafilter ℕ) ∈ W := by
      rw [← hUpre, mem_preimage]
      have : f (pure n) = s.val := hn
      rwa [this]
    exact Set.disjoint_left.mp hdisj hnV hnW
  have hA_count : A.Countable := countable_range _
  have hS_count : Countable S := (hA_count.mono hSA).to_subtype
  obtain ⟨enum, henum⟩ := exists_surjective_nat S
  let seq : ℕ → S := Nat.rec (enum 0) fun n prev ↦
    Classical.choose (hS_no_top (max prev (enum (n + 1))))
  have hseq_gt : ∀ n : ℕ, seq n < seq (n + 1) := fun n ↦
    lt_of_le_of_lt (le_max_left _ _)
      (Classical.choose_spec (hS_no_top (max (seq n) (enum (n + 1)))))
  have hseq_enum : ∀ n : ℕ, enum n ≤ seq n := by
    intro n
    cases n with
    | zero => exact le_rfl
    | succ k =>
      exact le_of_lt (lt_of_le_of_lt (le_max_right _ _)
        (Classical.choose_spec (hS_no_top (max (seq k) (enum (k + 1))))))
  have hseq_strict : StrictMono seq := strictMono_nat_of_lt_succ hseq_gt
  have hseq_cofinal : Tendsto seq atTop atTop := by
    rw [tendsto_atTop_atTop]
    intro s
    obtain ⟨n, rfl⟩ := henum s
    exact ⟨n, fun m hm ↦ (hseq_enum n).trans (hseq_strict.monotone hm)⟩
  have hval_tend : Tendsto (fun n ↦ (seq n).val) atTop (𝓝 (f u)) :=
    hStend.comp hseq_cofinal
  have hnat : ∀ n : ℕ, ∃ k : ℕ, f (pure k) = (seq n).val := fun n ↦ hSA (seq n).property
  choose g hg using hnat
  have hg_inj : Function.Injective g := by
    intro i j hij
    have h1 : (seq i).val = (seq j).val := by rw [← hg i, ← hg j, hij]
    exact hseq_strict.injective (Subtype.ext h1)
  have hg_tend : Tendsto (fun n ↦ (pure (g n) : Ultrafilter ℕ)) atTop (𝓝 u) := by
    rw [hf.isInducing.tendsto_nhds_iff]
    simpa [Function.comp_def, hg] using hval_tend
  let E : Set ℕ := range (fun n ↦ g (2 * n))
  rcases Ultrafilter.mem_or_compl_mem u E with hE | hEc
  · have hopen : IsOpen {v : Ultrafilter ℕ | E ∈ v} := ultrafilter_isOpen_basic E
    have hev : ∀ᶠ n in atTop, E ∈ (pure (g n) : Ultrafilter ℕ) :=
      hg_tend.eventually (hopen.mem_nhds hE)
    obtain ⟨N, hN⟩ := eventually_atTop.mp hev
    have hmem : g (2 * N + 1) ∈ E := hN (2 * N + 1) (by omega)
    obtain ⟨m, hm⟩ := hmem
    have hEq := hg_inj hm
    omega
  · have hopen : IsOpen {v : Ultrafilter ℕ | Eᶜ ∈ v} := ultrafilter_isOpen_basic Eᶜ
    have hev : ∀ᶠ n in atTop, Eᶜ ∈ (pure (g n) : Ultrafilter ℕ) :=
      hg_tend.eventually (hopen.mem_nhds hEc)
    obtain ⟨N, hN⟩ := eventually_atTop.mp hev
    have hnotmem : g (2 * N) ∉ E := hN (2 * N) (by omega)
    exact hnotmem ⟨N, rfl⟩

end TopologyByExample
end

end _Consolidated_003
