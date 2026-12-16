/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Data.Nat.Nth
public import Mathlib.SetTheory.Cardinal.Arithmetic
import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.Order.Basic
public import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Topology.TietzeExtension
public import TopologyByExample.Operators.Sum
import TopologyByExample.Spaces.CantorSet
import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.General.Bundle17
public import TopologyByExample.Spaces.General.Bundle01
public import TopologyByExample.Spaces.General.Bundle06
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle05
import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.NovakInvolution
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle02
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Spaces.CompactHausdorff.Bundle01
import TopologyByExample.Spaces.OrderAndOrdinal.Bundle07
public import TopologyByExample.Spaces.General.Bundle09
import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Theorems.CompactHausdorff.Bundle02
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.Polish.Bundle07
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SetTheoretic.Bundle01
import TopologyByExample.Theorems.SetTheoretic.Bundle07

/-!
# `TopologyByExample.Theorems.CompactHausdorff.Bundle03`

Consolidated from 7 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.CompactHausdorffTransfers
section _Consolidated_001

/-!
# General Compact Hausdorff theorems and operator transfers

This file proves four additional general ZFC implications for compact Hausdorff spaces:

* `finite_t1_linearlyOrderable`: every finite `T₁` space is linearly orderable.
* `linearlyOrderable_countablyTight_firstCountable`: every countably tight linearly orderable
  space is first countable.
* `dyadic_infinite_hasNontrivialConvergentSequence`: every infinite dyadic space contains a
  nontrivial convergent sequence.
* `dyadic_firstCountable_metrizable`: every first-countable dyadic space is metrizable
  (Arhangel'skiĭ–Efimov).

It also establishes exact disjoint-sum (`X ⊕ Y`) transfer theorems for all twelve compact
Hausdorff study properties, together with high-leverage product (`X × Y`) transfers.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal TopologicalSpace Function

namespace TopologyByExample.CompactHausdorff

universe u v

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-! ### Helper embeddings -/

private theorem isEmbedding_prodMkLeft (y₀ : Y) :
    IsEmbedding (fun x : X ↦ (x, y₀)) :=
  { eq_induced := by
      have h : induced (fun x : X ↦ (x, y₀)) (inferInstance : TopologicalSpace (X × Y)) =
          induced (Prod.fst ∘ fun x : X ↦ (x, y₀)) ‹TopologicalSpace X› ⊓
          induced (Prod.snd ∘ fun x : X ↦ (x, y₀)) ‹TopologicalSpace Y› := by
        rw [instTopologicalSpaceProd, induced_inf, induced_compose, induced_compose]
      rw [h]
      have h1 : induced (Prod.fst ∘ fun x : X ↦ (x, y₀)) ‹TopologicalSpace X› =
          ‹TopologicalSpace X› := induced_id
      have h2 : induced (Prod.snd ∘ fun x : X ↦ (x, y₀)) ‹TopologicalSpace Y› = ⊤ :=
        induced_const
      rw [h1, h2, inf_top_eq]
    injective := fun _ _ h ↦ (Prod.mk.inj h).1 }

/-- Right slice embedding `y ↦ (x₀, y)` into `X × Y`. -/
theorem isEmbedding_prodMkRight (x₀ : X) :
    IsEmbedding (fun y : Y ↦ (x₀, y)) :=
  { eq_induced := by
      have h : induced (fun y : Y ↦ (x₀, y)) (inferInstance : TopologicalSpace (X × Y)) =
          induced (Prod.fst ∘ fun y : Y ↦ (x₀, y)) ‹TopologicalSpace X› ⊓
          induced (Prod.snd ∘ fun y : Y ↦ (x₀, y)) ‹TopologicalSpace Y› := by
        rw [instTopologicalSpaceProd, induced_inf, induced_compose, induced_compose]
      rw [h]
      have h1 : induced (Prod.fst ∘ fun y : Y ↦ (x₀, y)) ‹TopologicalSpace X› = ⊤ :=
        induced_const
      have h2 : induced (Prod.snd ∘ fun y : Y ↦ (x₀, y)) ‹TopologicalSpace Y› =
          ‹TopologicalSpace Y› := induced_id
      rw [h1, h2, top_inf_eq]
    injective := fun _ _ h ↦ (Prod.mk.inj h).2 }

private theorem isTopologicalBasis_preimage_inducing {A B : Type u}
    [TopologicalSpace A] [TopologicalSpace B] {f : A → B} (hf : IsInducing f)
    {C : Set (Set B)} (hC : IsTopologicalBasis C) :
    IsTopologicalBasis ((fun U ↦ f ⁻¹' U) '' C) := by
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · rintro _ ⟨U, hUC, rfl⟩
    exact (hC.isOpen hUC).preimage hf.continuous
  · intro a W haW hWo
    rw [hf.isOpen_iff] at hWo
    obtain ⟨V, hVo, rfl⟩ := hWo
    obtain ⟨U, hUC, haU, hUV⟩ := hC.isOpen_iff.1 hVo (f a) haW
    exact ⟨f ⁻¹' U, ⟨U, hUC, rfl⟩, haU, preimage_mono hUV⟩

/-! ### Four additional general ZFC theorems -/

/-- Every finite `T₁` space is discrete and therefore carries an order topology for any linear
order on its underlying set (pulled back along an equivalence with `Fin n`). -/
theorem finite_t1_linearlyOrderable [Finite X] [T1Space X] :
    ∃ o : LinearOrder X, letI := o; OrderTopology X := by
  have hdiscX : DiscreteTopology X := inferInstance
  obtain ⟨n, ⟨e⟩⟩ := Finite.exists_equiv_fin X
  let o : LinearOrder X := LinearOrder.lift' e e.injective
  refine ⟨o, ?_⟩
  let _ : LinearOrder X := o
  have hdisc_order : @DiscreteTopology X (Preorder.topology X) := by
    let _ : TopologicalSpace X := Preorder.topology X
    have : OrderTopology X := ⟨rfl⟩
    have : T1Space X := inferInstance
    infer_instance
  refine ⟨?_⟩
  have h1 : (‹TopologicalSpace X› : TopologicalSpace X) = ⊥ :=
    @DiscreteTopology.eq_bot X ‹TopologicalSpace X› hdiscX
  have h2 : Preorder.topology X = ⊥ :=
    @DiscreteTopology.eq_bot X (Preorder.topology X) hdisc_order
  exact h1.trans h2.symm

/-- Every countably tight linearly orderable space is first countable: for each point `x`, both the
left open rays `{y | y < x}` and the right open rays `{y | x < y}` yield countable one-sided
neighbourhood bases at `x`. -/
theorem linearlyOrderable_countablyTight_firstCountable
    (hLO : ∃ o : LinearOrder X, letI := o; OrderTopology X) [CountablyTightSpace X] :
    FirstCountableTopology X := by
  rcases hLO with ⟨o, hOrd⟩
  let _ : LinearOrder X := o
  have : OrderTopology X := hOrd
  refine ⟨fun x ↦ ?_⟩
  have hleft : ∃ L : Set (Set X), L.Countable ∧ (∀ U ∈ L, U ∈ 𝓝 x) ∧
      ∀ a < x, ∃ U ∈ L, U ⊆ Ioi a := by
    by_cases hx : x ∈ closure (Iio x)
    · obtain ⟨A, hAsub, hAc, hxA⟩ := CountablyTightSpace.out (Iio x) x hx
      refine ⟨(fun a ↦ Ioi a) '' A, hAc.image _, ?_, ?_⟩
      · rintro _ ⟨a, haA, rfl⟩
        exact isOpen_Ioi.mem_nhds (hAsub haA)
      · intro a ha
        obtain ⟨b, hba, hbA⟩ := mem_closure_iff.1 hxA (Ioi a) isOpen_Ioi ha
        exact ⟨Ioi b, ⟨b, hbA, rfl⟩, Ioi_subset_Ioi (le_of_lt hba)⟩
    · refine ⟨{Ici x}, countable_singleton _, ?_, ?_⟩
      · intro U hU
        rw [mem_singleton_iff.1 hU]
        have hopen : IsOpen (closure (Iio x))ᶜ := isClosed_closure.isOpen_compl
        refine Filter.mem_of_superset (hopen.mem_nhds hx) ?_
        intro y hy
        change x ≤ y
        by_contra hlt
        exact hy (subset_closure (lt_of_not_ge hlt))
      · intro a ha
        exact ⟨Ici x, rfl, fun y (hy : x ≤ y) ↦ lt_of_lt_of_le ha hy⟩
  have hright : ∃ R : Set (Set X), R.Countable ∧ (∀ V ∈ R, V ∈ 𝓝 x) ∧
      ∀ b, x < b → ∃ V ∈ R, V ⊆ Iio b := by
    by_cases hx : x ∈ closure (Ioi x)
    · obtain ⟨B, hBsub, hBc, hxB⟩ := CountablyTightSpace.out (Ioi x) x hx
      refine ⟨(fun b ↦ Iio b) '' B, hBc.image _, ?_, ?_⟩
      · rintro _ ⟨b, hbB, rfl⟩
        exact isOpen_Iio.mem_nhds (hBsub hbB)
      · intro b hb
        obtain ⟨c, hcb, hcB⟩ := mem_closure_iff.1 hxB (Iio b) isOpen_Iio hb
        exact ⟨Iio c, ⟨c, hcB, rfl⟩, Iio_subset_Iio (le_of_lt hcb)⟩
    · refine ⟨{Iic x}, countable_singleton _, ?_, ?_⟩
      · intro V hV
        rw [mem_singleton_iff.1 hV]
        have hopen : IsOpen (closure (Ioi x))ᶜ := isClosed_closure.isOpen_compl
        refine Filter.mem_of_superset (hopen.mem_nhds hx) ?_
        intro y hy
        change y ≤ x
        by_contra hgt
        exact hy (subset_closure (lt_of_not_ge hgt))
      · intro b hb
        exact ⟨Iic x, rfl, fun y (hy : y ≤ x) ↦ lt_of_le_of_lt hy hb⟩
  obtain ⟨L, hLc, hLn, hLcov⟩ := hleft
  obtain ⟨R, hRc, hRn, hRcov⟩ := hright
  let L' : Set (Set X) := insert Set.univ L
  let R' : Set (Set X) := insert Set.univ R
  have hL'c : L'.Countable := hLc.insert _
  have hR'c : R'.Countable := hRc.insert _
  let B : Set (Set X) := (fun p : Set X × Set X ↦ p.fst ∩ p.snd) '' (L' ×ˢ R')
  have hBc : B.Countable := (hL'c.prod hR'c).image _
  have hBn : ∀ W ∈ B, W ∈ 𝓝 x := by
    rintro _ ⟨⟨U, V⟩, ⟨hU, hV⟩, rfl⟩
    have hUn : U ∈ 𝓝 x := by
      rcases mem_insert_iff.1 hU with rfl | hUL
      · exact Filter.univ_mem
      · exact hLn U hUL
    have hVn : V ∈ 𝓝 x := by
      rcases mem_insert_iff.1 hV with rfl | hVR
      · exact Filter.univ_mem
      · exact hRn V hVR
    exact Filter.inter_mem hUn hVn
  have hbasis : (𝓝 x).HasBasis (fun W ↦ W ∈ B) id := by
    refine ⟨fun s ↦ ⟨fun hs ↦ ?_, fun ⟨W, hWB, hWs⟩ ↦ Filter.mem_of_superset (hBn W hWB) hWs⟩⟩
    obtain ⟨U, hUs, hUo, hxU⟩ := mem_nhds_iff.1 hs
    have htop : ‹TopologicalSpace X› =
        TopologicalSpace.generateFrom {t : Set X | ∃ a, t = Ioi a ∨ t = Iio a} :=
      OrderTopology.topology_eq_generate_intervals (α := X)
    have hbas := isTopologicalBasis_of_subbasis htop
    obtain ⟨t, ⟨S, ⟨hSf, hSr⟩, rfl⟩, hxt, htU⟩ := hbas.isOpen_iff.1 hUo x hxU
    have hSmem : ∀ r ∈ S, x ∈ r ∧ ∃ a : X, r = Ioi a ∨ r = Iio a :=
      fun r hr ↦ ⟨mem_sInter.1 hxt r hr, hSr hr⟩
    let A : Set X := {a | a < x ∧ Ioi a ∈ S}
    let C : Set X := {b | x < b ∧ Iio b ∈ S}
    have hAf : A.Finite := by
      refine (hSf.preimage ?_).subset (fun a ha ↦ ha.2)
      intro a₁ _ a₂ _ h
      by_contra hne
      rcases lt_or_gt_of_ne hne with hlt | hgt
      · have : a₂ ∈ Ioi a₁ := hlt
        rw [h] at this
        exact lt_irrefl a₂ this
      · have : a₁ ∈ Ioi a₂ := hgt
        rw [← h] at this
        exact lt_irrefl a₁ this
    have hCf : C.Finite := by
      refine (hSf.preimage ?_).subset (fun b hb ↦ hb.2)
      intro b₁ _ b₂ _ h
      by_contra hne
      rcases lt_or_gt_of_ne hne with hlt | hgt
      · have : b₁ ∈ Iio b₂ := hlt
        rw [← h] at this
        exact lt_irrefl b₁ this
      · have : b₂ ∈ Iio b₁ := hgt
        rw [h] at this
        exact lt_irrefl b₂ this
    have hUleft : ∃ U₀ ∈ L', ∀ a ∈ A, U₀ ⊆ Ioi a := by
      by_cases hAne : A.Nonempty
      · obtain ⟨a₀, ha₀A, ha₀max⟩ := hAf.exists_maximal hAne
        obtain ⟨U₀, hU₀L, hU₀sub⟩ := hLcov a₀ ha₀A.1
        refine ⟨U₀, mem_insert_of_mem _ hU₀L, fun a ha ↦ ?_⟩
        have hle : a ≤ a₀ := by
          by_contra hlt
          exact not_le.2 (lt_of_not_ge hlt) (ha₀max ha (le_of_lt (lt_of_not_ge hlt)))
        exact hU₀sub.trans (Ioi_subset_Ioi hle)
      · exact ⟨Set.univ, mem_insert _ _, fun a ha ↦ False.elim (hAne ⟨a, ha⟩)⟩
    have hVright : ∃ V₀ ∈ R', ∀ b ∈ C, V₀ ⊆ Iio b := by
      by_cases hCne : C.Nonempty
      · obtain ⟨b₀, hb₀C, hb₀min⟩ := hCf.exists_minimal hCne
        obtain ⟨V₀, hV₀R, hV₀sub⟩ := hRcov b₀ hb₀C.1
        refine ⟨V₀, mem_insert_of_mem _ hV₀R, fun b hb ↦ ?_⟩
        have hle : b₀ ≤ b := by
          by_contra hlt
          exact not_le.2 (lt_of_not_ge hlt) (hb₀min hb (le_of_lt (lt_of_not_ge hlt)))
        exact hV₀sub.trans (Iio_subset_Iio hle)
      · exact ⟨Set.univ, mem_insert _ _, fun b hb ↦ False.elim (hCne ⟨b, hb⟩)⟩
    obtain ⟨U₀, hU₀, hU₀A⟩ := hUleft
    obtain ⟨V₀, hV₀, hV₀C⟩ := hVright
    refine ⟨U₀ ∩ V₀, ⟨⟨U₀, V₀⟩, ⟨hU₀, hV₀⟩, rfl⟩, fun y hy ↦ hUs (htU ?_)⟩
    intro r hrS
    obtain ⟨hxr, a, rfl | rfl⟩ := hSmem r hrS
    · exact hU₀A a ⟨hxr, hrS⟩ hy.1
    · exact hV₀C a ⟨hxr, hrS⟩ hy.2
  have hcb : (𝓝 x).HasCountableBasis (fun W ↦ W ∈ B) id := ⟨hbasis, hBc⟩
  exact hcb.isCountablyGenerated

/-- Helper: the finite-support points in a Cantor cube `ι → Bool` are dense. -/
private theorem dense_finiteSupport_cantor (ι : Type u) :
    Dense {z : ι → Bool | {i : ι | z i = true}.Finite} := by
  classical
  rw [dense_iff_inter_open]
  intro U hUo ⟨x, hxU⟩
  rw [isOpen_pi_iff] at hUo
  obtain ⟨S, u, hux, hSU⟩ := hUo x hxU
  let z : ι → Bool := fun i ↦ if i ∈ S then x i else false
  refine ⟨z, ?_, ?_⟩
  · refine hSU ?_
    intro i hiS
    have hzi : z i = x i := by simp only [z, Finset.mem_coe.1 hiS, ite_true]
    rw [hzi]
    exact (hux i hiS).2
  · refine S.finite_toSet.subset ?_
    intro i hi
    by_contra hiS
    have hiS' : i ∉ S := fun h ↦ hiS (Finset.mem_coe.2 h)
    have hzi : z i = false := by simp only [z, hiS', ite_false]
    change z i = true at hi
    rw [hzi] at hi
    exact Bool.false_ne_true hi

/-- Every infinite dyadic space contains a nontrivial convergent sequence. -/
theorem dyadic_infinite_hasNontrivialConvergentSequence [DyadicSpace X] (hinf : ¬Finite X) :
    HasNontrivialConvergentSequence X := by
  classical
  have : Infinite X := not_finite_iff_infinite.1 hinf
  obtain ⟨hComp, hT2, hdyad⟩ := DyadicSpace.out (X := X)
  rcases hdyad with hemp | ⟨ι, f, hf_cont, hf_surj⟩
  · exact False.elim (hemp.false (Classical.arbitrary X))
  let D : Set (ι → Bool) := {z | {i : ι | z i = true}.Finite}
  have hD_dense : Dense D := dense_finiteSupport_cantor ι
  have hIm_inf : (f '' D).Infinite := by
    intro hfin
    have hcl : IsClosed (f '' D) := hfin.isClosed
    have hsub : range f ⊆ f '' D := by
      have h1 : f '' (Set.univ : Set (ι → Bool)) ⊆ closure (f '' D) := by
        rw [← hD_dense.closure_eq]
        exact image_closure_subset_closure_image hf_cont
      rw [image_univ, hcl.closure_eq] at h1
      exact h1
    have huniv : (Set.univ : Set X) ⊆ f '' D := by
      rwa [hf_surj.range_eq] at hsub
    exact hinf (Set.finite_univ_iff.1 (hfin.subset huniv))
  let emb := hIm_inf.natEmbedding
  choose d hdD hfd using fun n : ℕ ↦ (emb n).property
  have hfd_inj : Injective (fun n ↦ f (d n)) := by
    intro m n hmn
    exact emb.injective (Subtype.ext ((hfd m).symm.trans (hmn.trans (hfd n))))
  let J : Set ι := ⋃ n : ℕ, {i : ι | d n i = true}
  have hJc : J.Countable := countable_iUnion fun n ↦ (hdD n).countable
  have : Countable J := hJc.to_subtype
  let ιMap : (J → Bool) → (ι → Bool) := fun g i ↦ if h : i ∈ J then g ⟨i, h⟩ else false
  have hι_cont : Continuous ιMap := by
    refine continuous_pi fun i ↦ ?_
    by_cases hi : i ∈ J
    · have : (fun g : J → Bool ↦ ιMap g i) = fun g ↦ g ⟨i, hi⟩ := by
        funext g; simp [ιMap, hi]
      rw [this]
      exact continuous_apply (⟨i, hi⟩ : J)
    · have : (fun g : J → Bool ↦ ιMap g i) = fun _ ↦ false := by
        funext g; simp [ιMap, hi]
      rw [this]
      exact continuous_const
  let g : ℕ → (J → Bool) := fun n j ↦ d n j.val
  have hιg' : ∀ n, ιMap (g n) = d n := by
    intro n
    funext i
    by_cases hi : i ∈ J
    · simp [ιMap, hi, g]
    · have hfalse : d n i = false := by
        cases hval : d n i with
        | false => rfl
        | true => exact False.elim (hi (mem_iUnion.2 ⟨n, hval⟩))
      rw [hfalse]
      simp [ιMap, hi]
  have : SecondCountableTopology (J → Bool) := inferInstance
  have : CompactSpace (J → Bool) := inferInstance
  have : SeqCompactSpace (J → Bool) := inferInstance
  obtain ⟨z, _, φ, hφ_mono, hφ_tend⟩ := isSeqCompact_univ (x := g) (fun _ ↦ trivial)
  have hftend : Tendsto (fun n ↦ f (d (φ n))) atTop (𝓝 (f (ιMap z))) := by
    have hcomp_tend := (hf_cont.comp hι_cont).continuousAt.tendsto.comp hφ_tend
    simpa only [Function.comp_def, hιg'] using hcomp_tend
  exact ⟨⟨fun n ↦ f (d (φ n)), f (ιMap z), hfd_inj.comp hφ_mono.injective, hftend⟩⟩

/-- Every continuous surjection from a compact second-countable space onto a Hausdorff space makes
the target second-countable. -/
private theorem secondCountable_of_compact_surj {K : Type u} [TopologicalSpace K] [CompactSpace K]
    [SecondCountableTopology K] [T2Space X] (g : K → X) (hg : Continuous g)
    (hsurj : Surjective g) : SecondCountableTopology X := by
  obtain ⟨B₀, hB₀c, _, hB₀bas⟩ := exists_countable_basis K
  let B : Set (Set K) := (fun F : Finset B₀ ↦ ⋃ U ∈ F, U.val) '' Set.univ
  have : Countable B₀ := hB₀c.to_subtype
  have hBc : B.Countable := (countable_univ (α := Finset B₀)).image _
  let V : Set (Set X) := (fun U : Set K ↦ (g '' Uᶜ)ᶜ) '' B
  have hVc : V.Countable := hBc.image _
  refine ⟨⟨V, hVc, ?_⟩⟩
  refine IsTopologicalBasis.eq_generateFrom ?_
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · rintro _ ⟨U, ⟨F, _, rfl⟩, rfl⟩
    have hUo : IsOpen (⋃ W ∈ F, W.val) :=
      isOpen_biUnion fun W _ ↦ hB₀bas.isOpen W.property
    exact (hUo.isClosed_compl.isCompact.image hg).isClosed.isOpen_compl
  · intro x W hxW hWo
    have hfib : IsCompact (g ⁻¹' {x}) := (isClosed_singleton.preimage hg).isCompact
    have hsub : g ⁻¹' {x} ⊆ g ⁻¹' W := fun k hk ↦ by
      rw [mem_preimage, mem_singleton_iff.1 hk]
      exact hxW
    have hcov : ∀ k ∈ g ⁻¹' {x}, ∃ U : B₀, k ∈ U.val ∧ U.val ⊆ g ⁻¹' W := by
      intro k hk
      obtain ⟨U, hUB, hkU, hUW⟩ := hB₀bas.isOpen_iff.1 (hWo.preimage hg) k (hsub hk)
      exact ⟨⟨U, hUB⟩, hkU, hUW⟩
    choose U hUmem hUsub using hcov
    obtain ⟨F, hFcov⟩ := hfib.elim_finite_subcover
      (fun k : g ⁻¹' {x} ↦ (U k.val k.property).val)
      (fun k ↦ hB₀bas.isOpen (U k.val k.property).property)
      (fun k hk ↦ mem_iUnion.2 ⟨⟨k, hk⟩, hUmem k hk⟩)
    let F' : Finset B₀ := F.image fun k ↦ U k.val k.property
    let U₀ : Set K := ⋃ T ∈ F', T.val
    have hU₀B : U₀ ∈ B := ⟨F', trivial, rfl⟩
    have hfibU₀ : g ⁻¹' {x} ⊆ U₀ := by
      intro k hk
      obtain ⟨j, hjF, hkj⟩ := mem_iUnion₂.1 (hFcov hk)
      exact mem_iUnion₂.2 ⟨U j.val j.property, Finset.mem_image_of_mem _ hjF, hkj⟩
    have hU₀W : U₀ ⊆ g ⁻¹' W := by
      intro k hk
      obtain ⟨T, hTF', hkT⟩ := mem_iUnion₂.1 hk
      obtain ⟨j, _, rfl⟩ := Finset.mem_image.1 hTF'
      exact hUsub j.val j.property hkT
    refine ⟨(g '' U₀ᶜ)ᶜ, ⟨U₀, hU₀B, rfl⟩, ?_, ?_⟩
    · rintro ⟨k, hkU₀c, hgk⟩
      exact hkU₀c (hfibU₀ hgk)
    · intro y hy
      obtain ⟨k, rfl⟩ := hsurj y
      have hkU₀ : k ∈ U₀ := by
        by_contra hkc
        exact hy ⟨k, hkc, rfl⟩
      exact hU₀W hkU₀

/-- Every first-countable dyadic compactum is metrizable (Arhangel'skiĭ–Efimov): each fibre
`f ⁻¹' {x}` is a closed `G_δ` in `ι → Bool` and hence depends on countably many coordinates;
closing under finite-support points produces a countable coordinate set `J ⊆ ι` on which `f`
already surjects onto `X`. -/
theorem dyadic_firstCountable_metrizable [DyadicSpace X] [FirstCountableTopology X] :
    MetrizableSpace X := by
  classical
  obtain ⟨hComp, hT2, hdyad⟩ := DyadicSpace.out (X := X)
  rcases hdyad with hemp | ⟨ι, f, hf_cont, hf_surj⟩
  · have : SecondCountableTopology X := inferInstance
    exact metrizableSpace_of_t3_secondCountable X
  -- Step 1: Every point fibre `f ⁻¹' {x}` depends on countably many coordinates `C x ⊆ ι`.
  have hdep : ∀ x : X, ∃ C : Set ι, C.Countable ∧
      ∀ y z : ι → Bool, f y = x → (∀ i ∈ C, z i = y i) → f z = x := by
    intro x
    obtain ⟨S, hS_bas, _⟩ := Filter.exists_antitone_basis (𝓝 x)
    have hUex : ∀ n : ℕ, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ U ⊆ S n := fun n ↦ by
      obtain ⟨U, hUS, hUo, hxU⟩ := mem_nhds_iff.1 (hS_bas.mem_of_mem (i := n) trivial)
      exact ⟨U, hUo, hxU, hUS⟩
    choose U hUo hxU hUS using hUex
    have hUeq : (⋂ n : ℕ, U n) = {x} := by
      ext y
      simp only [mem_iInter, mem_singleton_iff]
      constructor
      · intro hy
        by_contra hne
        obtain ⟨W, hWo, hxW, hyW⟩ :=
          t1Space_iff_exists_open.1 (inferInstance : T1Space X) (Ne.symm hne)
        obtain ⟨n, _, hnW⟩ := hS_bas.mem_iff.1 (hWo.mem_nhds hxW)
        exact hyW (hnW (hUS n (hy n)))
      · rintro rfl n
        exact hxU n
    have hstep : ∀ n : ℕ, ∃ T : Finset ι,
        ∀ y z : ι → Bool, f y = x → (∀ i ∈ T, z i = y i) → f z ∈ U n := by
      intro n
      have hfib : IsCompact (f ⁻¹' {x}) := (isClosed_singleton.preimage hf_cont).isCompact
      have hopen : IsOpen (f ⁻¹' U n) := (hUo n).preimage hf_cont
      have hsub : f ⁻¹' {x} ⊆ f ⁻¹' U n := fun y hy ↦ by
        have hfx : f y = x := hy
        change f y ∈ U n
        rw [hfx]
        exact hxU n
      have hloc : ∀ y ∈ f ⁻¹' {x}, ∃ F : Finset ι,
          ∀ z : ι → Bool, (∀ i ∈ F, z i = y i) → f z ∈ U n := by
        intro y hy
        obtain ⟨F, u, huy, hFU⟩ := (isOpen_pi_iff.1 hopen) y (hsub hy)
        refine ⟨F, fun z hz ↦ hFU ?_⟩
        intro i hiF
        rw [hz i hiF]
        exact (huy i hiF).2
      choose F hF using hloc
      let W : (f ⁻¹' {x}) → Set (ι → Bool) :=
        fun y ↦ {z : ι → Bool | ∀ i ∈ F y.val y.property, z i = y.val i}
      have hWo : ∀ y, IsOpen (W y) := fun y ↦ by
        have : W y = ⋂ i ∈ F y.val y.property,
            (fun z : ι → Bool ↦ z i) ⁻¹' ({y.val i} : Set Bool) := by
          ext z; simp [W]
        rw [this]
        exact isOpen_biInter_finset fun i _ ↦
          (isOpen_discrete ({y.val i} : Set Bool)).preimage (continuous_apply i)
      obtain ⟨G, hGcov⟩ := hfib.elim_finite_subcover W hWo
        (fun y hy ↦ mem_iUnion.2 ⟨⟨y, hy⟩, fun _ _ ↦ rfl⟩)
      refine ⟨G.biUnion (fun y ↦ F y.val y.property), fun y z hfy hzy ↦ ?_⟩
      obtain ⟨w, hwG, hyw⟩ := mem_iUnion₂.1 (hGcov hfy)
      refine hF w.val w.property z fun i hiF ↦ ?_
      have hiT : i ∈ G.biUnion (fun y ↦ F y.val y.property) :=
        Finset.mem_biUnion.2 ⟨w, hwG, hiF⟩
      rw [hzy i hiT, hyw i hiF]
    choose T hT using hstep
    refine ⟨⋃ n : ℕ, (T n : Set ι), countable_iUnion fun n ↦ (T n).countable_toSet,
      fun y z hfy hzy ↦ ?_⟩
    have hmem : f z ∈ ⋂ n, U n := mem_iInter.2 fun n ↦
      hT n y z hfy fun i hi ↦ hzy i (mem_iUnion.2 ⟨n, hi⟩)
    rwa [hUeq, mem_singleton_iff] at hmem
  choose C hCc hCdep using hdep
  -- Step 2: Close a countable coordinate set `J` under finite-support points.
  let suppPoint : Finset ι → (ι → Bool) := fun F i ↦ decide (i ∈ F)
  let J : ℕ → Set ι := Nat.rec ∅ (fun _ Jn ↦
    Jn ∪ ⋃ F ∈ {F : Finset ι | (F : Set ι) ⊆ Jn}, C (f (suppPoint F)))
  have hJc : ∀ n, (J n).Countable := by
    intro n
    induction n with
    | zero => exact countable_empty
    | succ n ih =>
      have hfin_c : {F : Finset ι | (F : Set ι) ⊆ J n}.Countable := by
        have h1 : {s : Set ι | s.Finite ∧ s ⊆ J n}.Countable :=
          Set.countable_ofPred_finite_subset ih
        refine (h1.preimage (f := fun F : Finset ι ↦ (F : Set ι)) Finset.coe_injective).mono ?_
        intro F hF
        exact ⟨F.finite_toSet, hF⟩
      exact ih.union (hfin_c.biUnion fun F _ ↦ hCc (f (suppPoint F)))
  have hJmono : ∀ n, J n ⊆ J (n + 1) := fun _ ↦ subset_union_left
  have hJle : ∀ {m n}, m ≤ n → J m ⊆ J n := by
    intro m n hmn
    induction hmn with
    | refl => exact Subset.rfl
    | step _ ih => exact ih.trans (hJmono _)
  let Jinf : Set ι := ⋃ n, J n
  have hJinf_c : Jinf.Countable := countable_iUnion hJc
  let r : (ι → Bool) → (ι → Bool) := fun z i ↦ if i ∈ Jinf then z i else false
  have hr_cont : Continuous r := by
    refine continuous_pi fun i ↦ ?_
    by_cases hi : i ∈ Jinf
    · have : (fun z : ι → Bool ↦ r z i) = fun z ↦ z i := by funext z; simp [r, hi]
      rw [this]
      exact continuous_apply i
    · have : (fun z : ι → Bool ↦ r z i) = fun _ ↦ false := by funext z; simp [r, hi]
      rw [this]
      exact continuous_const
  let E : Set (ι → Bool) := {z | {i : ι | r z i = true}.Finite}
  have hE_dense : Dense E := by
    refine (dense_finiteSupport_cantor ι).mono ?_
    intro z hz
    refine hz.subset ?_
    intro i hi
    change r z i = true at hi
    by_cases hJ : i ∈ Jinf
    · have hri : r z i = z i := by simp [r, hJ]
      change z i = true
      rw [← hri]
      exact hi
    · have hri : r z i = false := by simp [r, hJ]
      rw [hri] at hi
      exact False.elim (Bool.false_ne_true hi)
  have hagree : ∀ z ∈ E, f z = f (r z) := by
    intro z hz
    let F : Finset ι := hz.toFinset
    have hFsub : (F : Set ι) ⊆ Jinf := by
      intro i hi
      have hri : r z i = true := hz.mem_toFinset.1 hi
      by_contra hnot
      have hrf : r z i = false := by simp [r, hnot]
      rw [hrf] at hri
      exact Bool.false_ne_true hri
    have hF_in_n : ∃ n : ℕ, (F : Set ι) ⊆ J n := by
      have hchoose : ∀ i ∈ F, ∃ n, i ∈ J n := fun i hi ↦ mem_iUnion.1 (hFsub hi)
      choose idx hidx using hchoose
      let N : ℕ := F.attach.sup (fun i ↦ idx i.val i.property)
      refine ⟨N, fun i hi ↦ hJle (Finset.le_sup (f := fun j : F ↦ idx j.val j.property)
        (Finset.mem_attach F ⟨i, hi⟩)) (hidx i hi)⟩
    obtain ⟨n, hn⟩ := hF_in_n
    have hr_eq : r z = suppPoint F := by
      funext i
      by_cases hi : i ∈ F
      · have hri : r z i = true := hz.mem_toFinset.1 hi
        simp [hri, suppPoint, hi]
      · have hri : r z i = false := by
          cases hval : r z i with
          | false => rfl
          | true => exact False.elim (hi (hz.mem_toFinset.2 hval))
        simp [hri, suppPoint, hi]
    have hCsub : C (f (r z)) ⊆ Jinf := by
      rw [hr_eq]
      refine Subset.trans ?_ (subset_iUnion J (n + 1))
      refine Subset.trans ?_ subset_union_right
      exact subset_biUnion_of_mem (u := fun G : Finset ι ↦ C (f (suppPoint G))) hn
    refine hCdep (f (r z)) (r z) z rfl fun i hiC ↦ ?_
    have hiJ : i ∈ Jinf := hCsub hiC
    simp [r, hiJ]
  have hfr : f = f ∘ r := Continuous.ext_on hE_dense hf_cont (hf_cont.comp hr_cont) hagree
  -- Step 3: Factor `f` through the compact second-countable cube `Jinf → Bool`.
  have : Countable Jinf := hJinf_c.to_subtype
  let ιMap : (Jinf → Bool) → (ι → Bool) := fun g i ↦ if h : i ∈ Jinf then g ⟨i, h⟩ else false
  have hι_cont : Continuous ιMap := by
    refine continuous_pi fun i ↦ ?_
    by_cases hi : i ∈ Jinf
    · have : (fun g : Jinf → Bool ↦ ιMap g i) = fun g ↦ g ⟨i, hi⟩ := by
        funext g; simp [ιMap, hi]
      rw [this]
      exact continuous_apply (⟨i, hi⟩ : Jinf)
    · have : (fun g : Jinf → Bool ↦ ιMap g i) = fun _ ↦ false := by
        funext g; simp [ιMap, hi]
      rw [this]
      exact continuous_const
  have hsurj' : Surjective (f ∘ ιMap) := by
    intro x
    obtain ⟨z, rfl⟩ := hf_surj x
    refine ⟨fun j ↦ z j.val, ?_⟩
    have hrz : ιMap (fun j ↦ z j.val) = r z := by
      funext i
      by_cases hi : i ∈ Jinf <;> simp [ιMap, r, hi]
    change f (ιMap (fun j ↦ z j.val)) = f z
    rw [hrz]
    exact (congrFun hfr z).symm
  have : SecondCountableTopology (Jinf → Bool) := inferInstance
  have : CompactSpace (Jinf → Bool) := inferInstance
  have : SecondCountableTopology X :=
    secondCountable_of_compact_surj (f ∘ ιMap) (hf_cont.comp hι_cont) hsurj'
  exact metrizableSpace_of_t3_secondCountable X

/-! ### Disjoint-sum (`X ⊕ Y`) transfer theorems -/

omit [TopologicalSpace X] [TopologicalSpace Y] in
private theorem cardinalityAtMostContinuum_sum_iff_sameUniv :
    #(X ⊕ Y) ≤ 𝔠 ↔ #X ≤ 𝔠 ∧ #Y ≤ 𝔠 := by
  rw [Cardinal.mk_sum, Cardinal.lift_id, Cardinal.lift_id]
  constructor
  · intro h
    exact ⟨le_self_add.trans h, le_add_self.trans h⟩
  · rintro ⟨hX, hY⟩
    exact (add_le_add hX hY).trans (by
      rw [Cardinal.add_eq_self (le_of_lt Cardinal.aleph0_lt_continuum)])

private theorem weightAtMostContinuum_sum_iff_sameUniv :
    WeightAtMostContinuum (X ⊕ Y) ↔ WeightAtMostContinuum X ∧ WeightAtMostContinuum Y := by
  constructor
  · intro ⟨⟨B, hBbas, hBcard⟩⟩
    refine ⟨⟨⟨(fun U ↦ Sum.inl ⁻¹' U) '' B,
        isTopologicalBasis_preimage_inducing (IsEmbedding.inl (Y := Y)).isInducing hBbas,
        Cardinal.mk_image_le.trans hBcard⟩⟩,
      ⟨⟨(fun U ↦ Sum.inr ⁻¹' U) '' B,
        isTopologicalBasis_preimage_inducing (IsEmbedding.inr (X := X)).isInducing hBbas,
        Cardinal.mk_image_le.trans hBcard⟩⟩⟩
  · rintro ⟨⟨⟨BX, hBX, hBXc⟩⟩, ⟨⟨BY, hBY, hBYc⟩⟩⟩
    let B : Set (Set (X ⊕ Y)) :=
      ((fun U ↦ Sum.inl '' U) '' BX) ∪ ((fun V ↦ Sum.inr '' V) '' BY)
    refine ⟨⟨B, ?_, ?_⟩⟩
    · refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
      · rintro _ (⟨U, hU, rfl⟩ | ⟨V, hV, rfl⟩)
        · exact (IsOpenEmbedding.inl (Y := Y)).isOpenMap _ (hBX.isOpen hU)
        · exact (IsOpenEmbedding.inr (X := X)).isOpenMap _ (hBY.isOpen hV)
      · rintro (x | y) W hxW hWo
        · obtain ⟨U, hUB, hxU, hUW⟩ := hBX.isOpen_iff.1 (hWo.preimage continuous_inl) x hxW
          refine ⟨Sum.inl '' U, Or.inl ⟨U, hUB, rfl⟩, ⟨x, hxU, rfl⟩, ?_⟩
          rintro _ ⟨z, hzU, rfl⟩; exact hUW hzU
        · obtain ⟨V, hVB, hyV, hVW⟩ := hBY.isOpen_iff.1 (hWo.preimage continuous_inr) y hxW
          refine ⟨Sum.inr '' V, Or.inr ⟨V, hVB, rfl⟩, ⟨y, hyV, rfl⟩, ?_⟩
          rintro _ ⟨z, hzV, rfl⟩; exact hVW hzV
    · calc
        #B ≤ #((fun U : Set X ↦ Sum.inl '' U) '' BX) + #((fun V : Set Y ↦ Sum.inr '' V) '' BY) :=
          Cardinal.mk_union_le _ _
        _ ≤ #BX + #BY := add_le_add Cardinal.mk_image_le Cardinal.mk_image_le
        _ ≤ 𝔠 + 𝔠 := add_le_add hBXc hBYc
        _ = 𝔠 := Cardinal.add_eq_self (le_of_lt Cardinal.aleph0_lt_continuum)

private theorem countablyTightSpace_sum_iff_sameUniv :
    CountablyTightSpace (X ⊕ Y) ↔ CountablyTightSpace X ∧ CountablyTightSpace Y := by
  have hinl := (IsEmbedding.inl (X := X) (Y := Y)).isInducing
  have hinr := (IsEmbedding.inr (X := X) (Y := Y)).isInducing
  constructor
  · intro ⟨h⟩
    refine ⟨⟨fun A x hx ↦ ?_⟩, ⟨fun B y hy ↦ ?_⟩⟩
    · have hx' : Sum.inl x ∈ closure (Sum.inl '' A : Set (X ⊕ Y)) := by
        rw [hinl.closure_eq_preimage_closure_image] at hx
        exact hx
      obtain ⟨C, hCsub, hCc, hxC⟩ := h (Sum.inl '' A) (Sum.inl x) hx'
      refine ⟨Sum.inl ⁻¹' C, fun a ha ↦ ?_, hCc.preimage Sum.inl_injective, ?_⟩
      · obtain ⟨b, hbA, hba⟩ := hCsub ha
        exact Sum.inl.inj hba ▸ hbA
      · rw [hinl.closure_eq_preimage_closure_image]
        have heq : Sum.inl '' (Sum.inl ⁻¹' C) = C := by
          ext z
          constructor
          · rintro ⟨a, ha, rfl⟩; exact ha
          · intro hz
            obtain ⟨a, _, rfl⟩ := hCsub hz
            exact ⟨a, hz, rfl⟩
        change Sum.inl x ∈ closure (Sum.inl '' (Sum.inl ⁻¹' C))
        rwa [heq]
    · have hy' : Sum.inr y ∈ closure (Sum.inr '' B : Set (X ⊕ Y)) := by
        rw [hinr.closure_eq_preimage_closure_image] at hy
        exact hy
      obtain ⟨C, hCsub, hCc, hyC⟩ := h (Sum.inr '' B) (Sum.inr y) hy'
      refine ⟨Sum.inr ⁻¹' C, fun b hb ↦ ?_, hCc.preimage Sum.inr_injective, ?_⟩
      · obtain ⟨a, haB, hab⟩ := hCsub hb
        exact Sum.inr.inj hab ▸ haB
      · rw [hinr.closure_eq_preimage_closure_image]
        have heq : Sum.inr '' (Sum.inr ⁻¹' C) = C := by
          ext z
          constructor
          · rintro ⟨b, hb, rfl⟩; exact hb
          · intro hz
            obtain ⟨b, _, rfl⟩ := hCsub hz
            exact ⟨b, hz, rfl⟩
        change Sum.inr y ∈ closure (Sum.inr '' (Sum.inr ⁻¹' C))
        rwa [heq]
  · rintro ⟨⟨hX⟩, ⟨hY⟩⟩
    refine ⟨fun A z hz ↦ ?_⟩
    cases z with
    | inl x =>
      have hx : x ∈ closure (Sum.inl ⁻¹' A) := by
        rw [mem_closure_iff] at hz ⊢
        intro U hUo hxU
        obtain ⟨w, hwU, hwA⟩ := hz (Sum.inl '' U)
          ((IsOpenEmbedding.inl (Y := Y)).isOpenMap _ hUo) ⟨x, hxU, rfl⟩
        obtain ⟨a, haU, rfl⟩ := hwU
        exact ⟨a, haU, hwA⟩
      obtain ⟨C, hCsub, hCc, hxC⟩ := hX (Sum.inl ⁻¹' A) x hx
      refine ⟨Sum.inl '' C, image_subset_iff.2 hCsub, hCc.image _, ?_⟩
      rw [hinl.closure_eq_preimage_closure_image] at hxC
      exact hxC
    | inr y =>
      have hy : y ∈ closure (Sum.inr ⁻¹' A) := by
        rw [mem_closure_iff] at hz ⊢
        intro V hVo hyV
        obtain ⟨w, hwV, hwA⟩ := hz (Sum.inr '' V)
          ((IsOpenEmbedding.inr (X := X)).isOpenMap _ hVo) ⟨y, hyV, rfl⟩
        obtain ⟨b, hbV, rfl⟩ := hwV
        exact ⟨b, hbV, hwA⟩
      obtain ⟨C, hCsub, hCc, hyC⟩ := hY (Sum.inr ⁻¹' A) y hy
      refine ⟨Sum.inr '' C, image_subset_iff.2 hCsub, hCc.image _, ?_⟩
      rw [hinr.closure_eq_preimage_closure_image] at hyC
      exact hyC

private theorem radialSpace_sum_iff_sameUniv :
    RadialSpace (X ⊕ Y) ↔ RadialSpace X ∧ RadialSpace Y := by
  have hinl := (IsEmbedding.inl (X := X) (Y := Y)).isInducing
  have hinr := (IsEmbedding.inr (X := X) (Y := Y)).isInducing
  constructor
  · intro ⟨h⟩
    refine ⟨⟨fun A x hx ↦ ?_⟩, ⟨fun B y hy ↦ ?_⟩⟩
    · have hx' : Sum.inl x ∈ closure (Sum.inl '' A : Set (X ⊕ Y)) := by
        rw [hinl.closure_eq_preimage_closure_image] at hx
        exact hx
      obtain ⟨S, hSne, hSlo, hSwf, hSsub, hStend⟩ := h (Sum.inl '' A) (Sum.inl x) hx'
      let _ : LinearOrder S := hSlo
      have : WellFoundedLT S := hSwf
      have : Nonempty S := hSne
      have hmem : ∀ s : S, ∃ a ∈ A, Sum.inl a = s.val := fun s ↦ hSsub s.property
      choose f hfA hfeq using hmem
      refine exists_wellOrdered_subset_of_net (I := S) (f := f) hfA ?_
      rw [hinl.tendsto_nhds_iff]
      simpa only [Function.comp_def, hfeq] using hStend
    · have hy' : Sum.inr y ∈ closure (Sum.inr '' B : Set (X ⊕ Y)) := by
        rw [hinr.closure_eq_preimage_closure_image] at hy
        exact hy
      obtain ⟨S, hSne, hSlo, hSwf, hSsub, hStend⟩ := h (Sum.inr '' B) (Sum.inr y) hy'
      let _ : LinearOrder S := hSlo
      have : WellFoundedLT S := hSwf
      have : Nonempty S := hSne
      have hmem : ∀ s : S, ∃ b ∈ B, Sum.inr b = s.val := fun s ↦ hSsub s.property
      choose f hfB hfeq using hmem
      refine exists_wellOrdered_subset_of_net (I := S) (f := f) hfB ?_
      rw [hinr.tendsto_nhds_iff]
      simpa only [Function.comp_def, hfeq] using hStend
  · rintro ⟨⟨hX⟩, ⟨hY⟩⟩
    refine ⟨fun A z hz ↦ ?_⟩
    cases z with
    | inl x =>
      have hx : x ∈ closure (Sum.inl ⁻¹' A) := by
        rw [mem_closure_iff] at hz ⊢
        intro U hUo hxU
        obtain ⟨w, hwU, hwA⟩ := hz (Sum.inl '' U)
          ((IsOpenEmbedding.inl (Y := Y)).isOpenMap _ hUo) ⟨x, hxU, rfl⟩
        obtain ⟨a, haU, rfl⟩ := hwU
        exact ⟨a, haU, hwA⟩
      obtain ⟨S, hSne, hSlo, hSwf, hSsub, hStend⟩ := hX (Sum.inl ⁻¹' A) x hx
      let _ : LinearOrder S := hSlo
      have : WellFoundedLT S := hSwf
      have : Nonempty S := hSne
      exact exists_wellOrdered_subset_of_net (I := S) (f := fun s : S ↦ Sum.inl s.val)
        (fun s ↦ hSsub s.property) (continuous_inl.continuousAt.tendsto.comp hStend)
    | inr y =>
      have hy : y ∈ closure (Sum.inr ⁻¹' A) := by
        rw [mem_closure_iff] at hz ⊢
        intro V hVo hyV
        obtain ⟨w, hwV, hwA⟩ := hz (Sum.inr '' V)
          ((IsOpenEmbedding.inr (X := X)).isOpenMap _ hVo) ⟨y, hyV, rfl⟩
        obtain ⟨b, hbV, rfl⟩ := hwV
        exact ⟨b, hbV, hwA⟩
      obtain ⟨S, hSne, hSlo, hSwf, hSsub, hStend⟩ := hY (Sum.inr ⁻¹' A) y hy
      let _ : LinearOrder S := hSlo
      have : WellFoundedLT S := hSwf
      have : Nonempty S := hSne
      exact exists_wellOrdered_subset_of_net (I := S) (f := fun s : S ↦ Sum.inr s.val)
        (fun s ↦ hSsub s.property) (continuous_inr.continuousAt.tendsto.comp hStend)

private theorem hasNontrivialConvergentSequence_sum_iff_sameUniv :
    HasNontrivialConvergentSequence (X ⊕ Y) ↔
      HasNontrivialConvergentSequence X ∨ HasNontrivialConvergentSequence Y := by
  have hinl := (IsEmbedding.inl (X := X) (Y := Y)).isInducing
  have hinr := (IsEmbedding.inr (X := X) (Y := Y)).isInducing
  constructor
  · intro ⟨⟨f, z, hfinj, hftend⟩⟩
    cases z with
    | inl x =>
      have hev : ∀ᶠ n in atTop, f n ∈ range (Sum.inl : X → X ⊕ Y) :=
        (tendsto_nhds.1 hftend) _ (IsOpenEmbedding.inl (Y := Y)).isOpen_range ⟨x, rfl⟩
      obtain ⟨N, hN⟩ := eventually_atTop.1 hev
      choose g hg using fun n : ℕ ↦ hN (n + N) (Nat.le_add_left N n)
      refine Or.inl ⟨⟨g, x, ?_, ?_⟩⟩
      · intro m n hmn
        have : f (m + N) = f (n + N) := by rw [← hg m, ← hg n, hmn]
        exact Nat.add_right_cancel (hfinj this)
      · rw [hinl.tendsto_nhds_iff]
        have hshift : Tendsto (fun n ↦ f (n + N)) atTop (𝓝 (Sum.inl x)) :=
          hftend.comp (tendsto_add_atTop_nat N)
        simpa only [Function.comp_def, hg] using hshift
    | inr y =>
      have hev : ∀ᶠ n in atTop, f n ∈ range (Sum.inr : Y → X ⊕ Y) :=
        (tendsto_nhds.1 hftend) _ (IsOpenEmbedding.inr (X := X)).isOpen_range ⟨y, rfl⟩
      obtain ⟨N, hN⟩ := eventually_atTop.1 hev
      choose g hg using fun n : ℕ ↦ hN (n + N) (Nat.le_add_left N n)
      refine Or.inr ⟨⟨g, y, ?_, ?_⟩⟩
      · intro m n hmn
        have : f (m + N) = f (n + N) := by rw [← hg m, ← hg n, hmn]
        exact Nat.add_right_cancel (hfinj this)
      · rw [hinr.tendsto_nhds_iff]
        have hshift : Tendsto (fun n ↦ f (n + N)) atTop (𝓝 (Sum.inr y)) :=
          hftend.comp (tendsto_add_atTop_nat N)
        simpa only [Function.comp_def, hg] using hshift
  · rintro (⟨⟨f, x, hfinj, hftend⟩⟩ | ⟨⟨g, y, hginj, hgtend⟩⟩)
    · exact ⟨⟨Sum.inl ∘ f, Sum.inl x, Sum.inl_injective.comp hfinj,
        continuous_inl.continuousAt.tendsto.comp hftend⟩⟩
    · exact ⟨⟨Sum.inr ∘ g, Sum.inr y, Sum.inr_injective.comp hginj,
        continuous_inr.continuousAt.tendsto.comp hgtend⟩⟩

/-- Helper: `Ultrafilter.map q` is a topological embedding when `q : ℕ → ℕ` is injective. -/
private theorem isEmbedding_ultrafilter_map {q : ℕ → ℕ} (hq : Injective q) :
    IsEmbedding (Ultrafilter.map q) := by
  obtain ⟨r, hr⟩ := hq.hasLeftInverse
  have hcont : Continuous (Ultrafilter.map q) := StoneCechNaturals.continuous_map_nat q
  have hinj : Injective (Ultrafilter.map q) := fun u v huv ↦ by
    have h1 := congrArg (Ultrafilter.map r) huv
    simpa only [Ultrafilter.map_map, hr.comp_eq_id, Ultrafilter.map_id] using h1
  exact (hcont.isClosedEmbedding hinj).isEmbedding

private theorem containsBetaNat_sum_iff_sameUniv :
    ContainsBetaNat (X ⊕ Y) ↔ ContainsBetaNat X ∨ ContainsBetaNat Y := by
  constructor
  · intro ⟨⟨e, he⟩⟩
    let A : Set ℕ := {n : ℕ | e (pure n) ∈ range (Sum.inl : X → X ⊕ Y)}
    have hinf : A.Infinite ∨ Aᶜ.Infinite := by
      by_contra h
      push Not at h
      have : (Set.univ : Set ℕ).Finite := by
        rw [← union_compl_self A]
        exact h.1.union h.2
      exact infinite_univ this
    rcases hinf with hAinf | hAcinf
    · let embA := Set.Infinite.natEmbedding A hAinf
      let q : ℕ → ℕ := fun n ↦ (embA n).val
      have hq_inj : Injective q := fun m n h ↦ embA.injective (Subtype.ext h)
      have hq_mem : ∀ n, e (pure (q n)) ∈ range (Sum.inl : X → X ⊕ Y) := fun n ↦
        (embA n).property
      have hmap_emb : IsEmbedding (Ultrafilter.map q) := isEmbedding_ultrafilter_map hq_inj
      have hsub : range (e ∘ Ultrafilter.map q) ⊆ range (Sum.inl : X → X ⊕ Y) := by
        rintro _ ⟨u, rfl⟩
        have hu_mem : u ∈ closure (range (pure : ℕ → Ultrafilter ℕ)) :=
          (denseRange_pure (α := ℕ)).closure_eq.symm ▸ trivial
        have hmap_mem : Ultrafilter.map q u ∈ closure (Ultrafilter.map q '' range pure) :=
          image_closure_subset_closure_image hmap_emb.continuous ⟨u, hu_mem, rfl⟩
        have he_mem : e (Ultrafilter.map q u) ∈
            closure (e '' (Ultrafilter.map q '' range pure)) :=
          image_closure_subset_closure_image he.continuous ⟨_, hmap_mem, rfl⟩
        have him_sub : e '' (Ultrafilter.map q '' range pure) ⊆
            range (Sum.inl : X → X ⊕ Y) := by
          rintro _ ⟨_, ⟨_, ⟨n, rfl⟩, rfl⟩, rfl⟩
          simpa only [Ultrafilter.map_pure] using hq_mem n
        exact ((IsClosedEmbedding.inl (Y := Y)).isClosed_range.closure_subset_iff.2 him_sub) he_mem
      choose g hg using fun u : Ultrafilter ℕ ↦ hsub ⟨u, rfl⟩
      refine Or.inl ⟨⟨g, ?_⟩⟩
      have hcomp : Sum.inl ∘ g = e ∘ Ultrafilter.map q := funext hg
      exact (IsEmbedding.inl (Y := Y)).of_comp_iff.1 (hcomp ▸ he.comp hmap_emb)
    · let embAc := Set.Infinite.natEmbedding Aᶜ hAcinf
      let q : ℕ → ℕ := fun n ↦ (embAc n).val
      have hq_inj : Injective q := fun m n h ↦ embAc.injective (Subtype.ext h)
      have hq_mem : ∀ n, e (pure (q n)) ∈ range (Sum.inr : Y → X ⊕ Y) := fun n ↦ by
        cases hval : e (pure (q n)) with
        | inl x =>
          exact False.elim ((embAc n).property ⟨x, hval.symm⟩)
        | inr y => exact ⟨y, rfl⟩
      have hmap_emb : IsEmbedding (Ultrafilter.map q) := isEmbedding_ultrafilter_map hq_inj
      have hsub : range (e ∘ Ultrafilter.map q) ⊆ range (Sum.inr : Y → X ⊕ Y) := by
        rintro _ ⟨u, rfl⟩
        have hu_mem : u ∈ closure (range (pure : ℕ → Ultrafilter ℕ)) :=
          (denseRange_pure (α := ℕ)).closure_eq.symm ▸ trivial
        have hmap_mem : Ultrafilter.map q u ∈ closure (Ultrafilter.map q '' range pure) :=
          image_closure_subset_closure_image hmap_emb.continuous ⟨u, hu_mem, rfl⟩
        have he_mem : e (Ultrafilter.map q u) ∈
            closure (e '' (Ultrafilter.map q '' range pure)) :=
          image_closure_subset_closure_image he.continuous ⟨_, hmap_mem, rfl⟩
        have him_sub : e '' (Ultrafilter.map q '' range pure) ⊆
            range (Sum.inr : Y → X ⊕ Y) := by
          rintro _ ⟨_, ⟨_, ⟨n, rfl⟩, rfl⟩, rfl⟩
          simpa only [Ultrafilter.map_pure] using hq_mem n
        exact ((IsClosedEmbedding.inr (X := X)).isClosed_range.closure_subset_iff.2 him_sub) he_mem
      choose g hg using fun u : Ultrafilter ℕ ↦ hsub ⟨u, rfl⟩
      refine Or.inr ⟨⟨g, ?_⟩⟩
      have hcomp : Sum.inr ∘ g = e ∘ Ultrafilter.map q := funext hg
      exact (IsEmbedding.inr (X := X)).of_comp_iff.1 (hcomp ▸ he.comp hmap_emb)
  · rintro (⟨⟨e, he⟩⟩ | ⟨⟨e, he⟩⟩)
    · exact ⟨⟨Sum.inl ∘ e, (IsEmbedding.inl (Y := Y)).comp he⟩⟩
    · exact ⟨⟨Sum.inr ∘ e, (IsEmbedding.inr (X := X)).comp he⟩⟩

/-- Helper: every subspace `S ⊆ X ⊕ Y` is homeomorphic to `(Sum.inl ⁻¹' S) ⊕ (Sum.inr ⁻¹' S)`. -/
private def subtypeSumHomeomorph (S : Set (X ⊕ Y)) :
    S ≃ₜ ((Sum.inl ⁻¹' S : Set X) ⊕ (Sum.inr ⁻¹' S : Set Y)) where
  toFun s := match h : s.val with
    | Sum.inl x => Sum.inl ⟨x, by simpa only [mem_preimage, ← h] using s.property⟩
    | Sum.inr y => Sum.inr ⟨y, by simpa only [mem_preimage, ← h] using s.property⟩
  invFun t := match t with
    | Sum.inl x => ⟨Sum.inl x.val, x.property⟩
    | Sum.inr y => ⟨Sum.inr y.val, y.property⟩
  left_inv s := by
    rcases s with ⟨x | y, hs⟩ <;> rfl
  right_inv t := by
    rcases t with ⟨x, hx⟩ | ⟨y, hy⟩ <;> rfl
  continuous_toFun := by
    rw [continuous_def]
    intro W hWo
    rw [isOpen_sum_iff] at hWo
    obtain ⟨U, hUo, hUeq⟩ := isOpen_induced_iff.1 hWo.1
    obtain ⟨V, hVo, hVeq⟩ := isOpen_induced_iff.1 hWo.2
    rw [isOpen_induced_iff]
    refine ⟨Sum.inl '' U ∪ Sum.inr '' V,
      ((IsOpenEmbedding.inl (Y := Y)).isOpenMap _ hUo).union
        ((IsOpenEmbedding.inr (X := X)).isOpenMap _ hVo), ?_⟩
    ext ⟨x | y, hs⟩
    · simp only [mem_preimage, mem_union, mem_image, Sum.inl.injEq, reduceCtorEq, exists_eq_right,
        and_false, exists_false, or_false]
      change x ∈ U ↔ Sum.inl (⟨x, hs⟩ : (Sum.inl ⁻¹' S : Set X)) ∈ W
      have : (⟨x, hs⟩ : (Sum.inl ⁻¹' S : Set X)) ∈ Subtype.val ⁻¹' U ↔
          (⟨x, hs⟩ : (Sum.inl ⁻¹' S : Set X)) ∈ Sum.inl ⁻¹' W := by
        rw [hUeq]
      exact this
    · simp only [mem_preimage, mem_union, mem_image, reduceCtorEq, and_false, exists_false,
        Sum.inr.injEq, exists_eq_right, false_or]
      change y ∈ V ↔ Sum.inr (⟨y, hs⟩ : (Sum.inr ⁻¹' S : Set Y)) ∈ W
      have : (⟨y, hs⟩ : (Sum.inr ⁻¹' S : Set Y)) ∈ Subtype.val ⁻¹' V ↔
          (⟨y, hs⟩ : (Sum.inr ⁻¹' S : Set Y)) ∈ Sum.inr ⁻¹' W := by
        rw [hVeq]
      exact this
  continuous_invFun := by
    refine continuous_sum_dom.2 ⟨?_, ?_⟩
    · exact Continuous.subtype_mk (continuous_inl.comp continuous_subtypeVal) _
    · exact Continuous.subtype_mk (continuous_inr.comp continuous_subtypeVal) _

/-- Helper: `S ≃ₜ (Sum.inl '' S : Set (X ⊕ Y))`. -/
private def subtypeInlImageHomeomorph (S : Set X) :
    S ≃ₜ (Sum.inl '' S : Set (X ⊕ Y)) where
  toFun x := ⟨Sum.inl x.val, ⟨x.val, x.property, rfl⟩⟩
  invFun z := ⟨match h : z.val with
    | Sum.inl x => x
    | Sum.inr _ => False.elim (by
        rcases z.property with ⟨a, _, ha⟩
        exact Sum.inl_ne_inr (ha.trans h)),
    by
      rcases z with ⟨zval, a, ha, rfl⟩
      exact ha⟩
  left_inv _ := rfl
  right_inv z := by
    rcases z with ⟨zval, a, ha, rfl⟩
    rfl
  continuous_toFun := Continuous.subtype_mk (continuous_inl.comp continuous_subtypeVal) _
  continuous_invFun := by
    rw [continuous_def]
    intro W hWo
    obtain ⟨U, hUo, rfl⟩ := isOpen_induced_iff.1 hWo
    rw [isOpen_induced_iff]
    refine ⟨Sum.inl '' U, (IsOpenEmbedding.inl (Y := Y)).isOpenMap _ hUo, ?_⟩
    ext ⟨zval, a, ha, rfl⟩
    simp only [mem_preimage, mem_image, Sum.inl.injEq, exists_eq_right]

/-- Helper: `T ≃ₜ (Sum.inr '' T : Set (X ⊕ Y))`. -/
private def subtypeInrImageHomeomorph (T : Set Y) :
    T ≃ₜ (Sum.inr '' T : Set (X ⊕ Y)) where
  toFun y := ⟨Sum.inr y.val, ⟨y.val, y.property, rfl⟩⟩
  invFun z := ⟨match h : z.val with
    | Sum.inr y => y
    | Sum.inl _ => False.elim (by
        rcases z.property with ⟨b, _, hb⟩
        exact Sum.inr_ne_inl (hb.trans h)),
    by
      rcases z with ⟨zval, b, hb, rfl⟩
      exact hb⟩
  left_inv _ := rfl
  right_inv z := by
    rcases z with ⟨zval, b, hb, rfl⟩
    rfl
  continuous_toFun := Continuous.subtype_mk (continuous_inr.comp continuous_subtypeVal) _
  continuous_invFun := by
    rw [continuous_def]
    intro W hWo
    obtain ⟨V, hVo, rfl⟩ := isOpen_induced_iff.1 hWo
    rw [isOpen_induced_iff]
    refine ⟨Sum.inr '' V, (IsOpenEmbedding.inr (X := X)).isOpenMap _ hVo, ?_⟩
    ext ⟨zval, b, hb, rfl⟩
    simp only [mem_preimage, mem_image, Sum.inr.injEq, exists_eq_right]

private theorem hereditarilyParacompactSpace_sum_iff_sameUniv :
    HereditarilyParacompactSpace (X ⊕ Y) ↔
      HereditarilyParacompactSpace X ∧ HereditarilyParacompactSpace Y := by
  constructor
  · intro ⟨h⟩
    refine ⟨⟨fun S ↦ ?_⟩, ⟨fun T ↦ ?_⟩⟩
    · have : ParacompactSpace (Sum.inl '' S : Set (X ⊕ Y)) := h (Sum.inl '' S)
      exact (Homeomorph.paracompactSpace_iff (subtypeInlImageHomeomorph (Y := Y) S)).2 inferInstance
    · have : ParacompactSpace (Sum.inr '' T : Set (X ⊕ Y)) := h (Sum.inr '' T)
      exact (Homeomorph.paracompactSpace_iff (subtypeInrImageHomeomorph (X := X) T)).2 inferInstance
  · rintro ⟨⟨hX⟩, ⟨hY⟩⟩
    refine ⟨fun S ↦ ?_⟩
    have : ParacompactSpace (Sum.inl ⁻¹' S : Set X) := hX _
    have : ParacompactSpace (Sum.inr ⁻¹' S : Set Y) := hY _
    have : ParacompactSpace ((Sum.inl ⁻¹' S : Set X) ⊕ (Sum.inr ⁻¹' S : Set Y)) :=
      paracompactSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩
    exact (Homeomorph.paracompactSpace_iff (subtypeSumHomeomorph S)).2 inferInstance

private theorem hereditarilySeparableSpace_sum_iff_sameUniv :
    HereditarilySeparableSpace (X ⊕ Y) ↔
      HereditarilySeparableSpace X ∧ HereditarilySeparableSpace Y := by
  constructor
  · intro ⟨h⟩
    refine ⟨⟨fun S ↦ ?_⟩, ⟨fun T ↦ ?_⟩⟩
    · have : SeparableSpace (Sum.inl '' S : Set (X ⊕ Y)) := h (Sum.inl '' S)
      exact (Homeomorph.separableSpace_iff (subtypeInlImageHomeomorph (Y := Y) S)).2 inferInstance
    · have : SeparableSpace (Sum.inr '' T : Set (X ⊕ Y)) := h (Sum.inr '' T)
      exact (Homeomorph.separableSpace_iff (subtypeInrImageHomeomorph (X := X) T)).2 inferInstance
  · rintro ⟨⟨hX⟩, ⟨hY⟩⟩
    refine ⟨fun S ↦ ?_⟩
    have : SeparableSpace (Sum.inl ⁻¹' S : Set X) := hX _
    have : SeparableSpace (Sum.inr ⁻¹' S : Set Y) := hY _
    have : SeparableSpace ((Sum.inl ⁻¹' S : Set X) ⊕ (Sum.inr ⁻¹' S : Set Y)) :=
      separableSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩
    exact (Homeomorph.separableSpace_iff (subtypeSumHomeomorph S)).2 inferInstance

private theorem fSpace_sum_iff_sameUniv :
    FSpace (X ⊕ Y) ↔ FSpace X ∧ FSpace Y := by
  have hinl := (IsEmbedding.inl (X := X) (Y := Y)).isInducing
  have hinr := (IsEmbedding.inr (X := X) (Y := Y)).isInducing
  constructor
  · intro ⟨h⟩
    refine ⟨⟨fun f g hdisj ↦ ?_⟩, ⟨fun f g hdisj ↦ ?_⟩⟩
    · let f' : C(X ⊕ Y, ℝ) := ⟨Sum.elim f (fun _ ↦ 0), f.continuous.sumElim continuous_const⟩
      let g' : C(X ⊕ Y, ℝ) := ⟨Sum.elim g (fun _ ↦ 0), g.continuous.sumElim continuous_const⟩
      have hdisj' : Disjoint {z | f' z ≠ 0} {z | g' z ≠ 0} := by
        rw [disjoint_left]
        rintro (x | y) hf hg
        · exact (disjoint_left.1 hdisj) hf hg
        · exact hf rfl
      have hcl := h f' g' hdisj'
      rw [disjoint_left]
      intro x hxf hxg
      have h1 : Sum.inl x ∈ closure {z | f' z ≠ 0} := by
        have hsub : Sum.inl '' {a | f a ≠ 0} ⊆ {z | f' z ≠ 0} := by
          rintro _ ⟨a, ha, rfl⟩; exact ha
        rw [hinl.closure_eq_preimage_closure_image] at hxf
        exact closure_mono hsub hxf
      have h2 : Sum.inl x ∈ closure {z | g' z ≠ 0} := by
        have hsub : Sum.inl '' {a | g a ≠ 0} ⊆ {z | g' z ≠ 0} := by
          rintro _ ⟨a, ha, rfl⟩; exact ha
        rw [hinl.closure_eq_preimage_closure_image] at hxg
        exact closure_mono hsub hxg
      exact (disjoint_left.1 hcl) h1 h2
    · let f' : C(X ⊕ Y, ℝ) := ⟨Sum.elim (fun _ ↦ 0) f, continuous_const.sumElim f.continuous⟩
      let g' : C(X ⊕ Y, ℝ) := ⟨Sum.elim (fun _ ↦ 0) g, continuous_const.sumElim g.continuous⟩
      have hdisj' : Disjoint {z | f' z ≠ 0} {z | g' z ≠ 0} := by
        rw [disjoint_left]
        rintro (x | y) hf hg
        · exact hf rfl
        · exact (disjoint_left.1 hdisj) hf hg
      have hcl := h f' g' hdisj'
      rw [disjoint_left]
      intro y hyf hyg
      have h1 : Sum.inr y ∈ closure {z | f' z ≠ 0} := by
        have hsub : Sum.inr '' {b | f b ≠ 0} ⊆ {z | f' z ≠ 0} := by
          rintro _ ⟨b, hb, rfl⟩; exact hb
        rw [hinr.closure_eq_preimage_closure_image] at hyf
        exact closure_mono hsub hyf
      have h2 : Sum.inr y ∈ closure {z | g' z ≠ 0} := by
        have hsub : Sum.inr '' {b | g b ≠ 0} ⊆ {z | g' z ≠ 0} := by
          rintro _ ⟨b, hb, rfl⟩; exact hb
        rw [hinr.closure_eq_preimage_closure_image] at hyg
        exact closure_mono hsub hyg
      exact (disjoint_left.1 hcl) h1 h2
  · rintro ⟨⟨hX⟩, ⟨hY⟩⟩
    refine ⟨fun f g hdisj ↦ ?_⟩
    rw [disjoint_left]
    rintro (x | y) hxf hxg
    · let fx : C(X, ℝ) := ⟨f ∘ Sum.inl, f.continuous.comp continuous_inl⟩
      let gx : C(X, ℝ) := ⟨g ∘ Sum.inl, g.continuous.comp continuous_inl⟩
      have hdx : Disjoint {a | fx a ≠ 0} {a | gx a ≠ 0} := by
        rw [disjoint_left]
        intro a ha1 ha2
        exact (disjoint_left.1 hdisj) ha1 ha2
      have hx1 : x ∈ closure {a | fx a ≠ 0} := by
        rw [mem_closure_iff] at hxf ⊢
        intro U hUo hxU
        obtain ⟨z, hzU, hzf⟩ := hxf (Sum.inl '' U)
          ((IsOpenEmbedding.inl (Y := Y)).isOpenMap _ hUo) ⟨x, hxU, rfl⟩
        obtain ⟨a, haU, rfl⟩ := hzU
        exact ⟨a, haU, hzf⟩
      have hx2 : x ∈ closure {a | gx a ≠ 0} := by
        rw [mem_closure_iff] at hxg ⊢
        intro U hUo hxU
        obtain ⟨z, hzU, hzg⟩ := hxg (Sum.inl '' U)
          ((IsOpenEmbedding.inl (Y := Y)).isOpenMap _ hUo) ⟨x, hxU, rfl⟩
        obtain ⟨a, haU, rfl⟩ := hzU
        exact ⟨a, haU, hzg⟩
      exact (disjoint_left.1 (hX fx gx hdx)) hx1 hx2
    · let fy : C(Y, ℝ) := ⟨f ∘ Sum.inr, f.continuous.comp continuous_inr⟩
      let gy : C(Y, ℝ) := ⟨g ∘ Sum.inr, g.continuous.comp continuous_inr⟩
      have hdy : Disjoint {b | fy b ≠ 0} {b | gy b ≠ 0} := by
        rw [disjoint_left]
        intro b hb1 hb2
        exact (disjoint_left.1 hdisj) hb1 hb2
      have hy1 : y ∈ closure {b | fy b ≠ 0} := by
        rw [mem_closure_iff] at hxf ⊢
        intro V hVo hyV
        obtain ⟨z, hzV, hzf⟩ := hxf (Sum.inr '' V)
          ((IsOpenEmbedding.inr (X := X)).isOpenMap _ hVo) ⟨y, hyV, rfl⟩
        obtain ⟨b, hbV, rfl⟩ := hzV
        exact ⟨b, hbV, hzf⟩
      have hy2 : y ∈ closure {b | gy b ≠ 0} := by
        rw [mem_closure_iff] at hxg ⊢
        intro V hVo hyV
        obtain ⟨z, hzV, hzg⟩ := hxg (Sum.inr '' V)
          ((IsOpenEmbedding.inr (X := X)).isOpenMap _ hVo) ⟨y, hyV, rfl⟩
        obtain ⟨b, hbV, rfl⟩ := hzV
        exact ⟨b, hbV, hzg⟩
      exact (disjoint_left.1 (hY fy gy hdy)) hy1 hy2

private theorem dyadicSpace_sum_iff_sameUniv :
    DyadicSpace (X ⊕ Y) ↔ DyadicSpace X ∧ DyadicSpace Y := by
  classical
  have hinl := (IsEmbedding.inl (X := X) (Y := Y)).isInducing
  have hinr := (IsEmbedding.inr (X := X) (Y := Y)).isInducing
  constructor
  · intro ⟨⟨hComp, hT2, hdyad⟩⟩
    have : CompactSpace (X ⊕ Y) := hComp
    have : T2Space (X ⊕ Y) := hT2
    have hCompX : CompactSpace X :=
      ⟨hinl.isCompact_iff.2 (by
        simpa only [image_univ] using (IsClosedEmbedding.inl (Y := Y)).isClosed_range.isCompact)⟩
    have hCompY : CompactSpace Y :=
      ⟨hinr.isCompact_iff.2 (by
        simpa only [image_univ] using (IsClosedEmbedding.inr (X := X)).isClosed_range.isCompact)⟩
    have hT2X : T2Space X := (IsEmbedding.inl (Y := Y)).t2Space
    have hT2Y : T2Space Y := (IsEmbedding.inr (X := X)).t2Space
    rcases hdyad with hemp | ⟨ι, f, hf_cont, hf_surj⟩
    · exact ⟨⟨⟨hCompX, hT2X, Or.inl ⟨fun x ↦ hemp.false (Sum.inl x)⟩⟩⟩,
        ⟨⟨hCompY, hT2Y, Or.inl ⟨fun y ↦ hemp.false (Sum.inr y)⟩⟩⟩⟩
    · refine ⟨⟨⟨hCompX, hT2X, ?_⟩⟩, ⟨⟨hCompY, hT2Y, ?_⟩⟩⟩
      · by_cases hXne : Nonempty X
        · rcases hXne with ⟨x₀⟩
          let U : Set (ι → Bool) := f ⁻¹' range (Sum.inl : X → X ⊕ Y)
          have hUo : IsOpen U := (IsOpenEmbedding.inl (Y := Y)).isOpen_range.preimage hf_cont
          have hUc : IsClosed U := (IsClosedEmbedding.inl (Y := Y)).isClosed_range.preimage hf_cont
          let g : (ι → Bool) → X := fun z ↦ match f z with
            | Sum.inl x => x
            | Sum.inr _ => x₀
          have hg_cont : Continuous g := by
            rw [continuous_iff_continuousAt]
            intro z
            by_cases hz : z ∈ U
            · obtain ⟨x, hx⟩ := hz
              have hev : (fun w ↦ Sum.inl (g w) : (ι → Bool) → X ⊕ Y) =ᶠ[𝓝 z] f := by
                filter_upwards [hUo.mem_nhds ⟨x, hx⟩] with w ⟨a, ha⟩
                simp only [g, ← ha]
              rw [ContinuousAt, hinl.tendsto_nhds_iff]
              have hval : Sum.inl (g z) = f z := by simp only [g, ← hx]
              rw [hval]
              exact hf_cont.continuousAt.tendsto.congr' hev.symm
            · have hev : g =ᶠ[𝓝 z] fun _ ↦ x₀ := by
                filter_upwards [hUc.isOpen_compl.mem_nhds hz] with w hw
                cases hfw : f w with
                | inl a => exact False.elim (hw ⟨a, hfw.symm⟩)
                | inr b => simp only [g, hfw]
              exact continuousAt_const.congr hev.symm
          have hg_surj : Surjective g := fun x ↦ by
            obtain ⟨z, hz⟩ := hf_surj (Sum.inl x)
            exact ⟨z, by simp only [g, hz]⟩
          exact Or.inr ⟨ι, g, hg_cont, hg_surj⟩
        · exact Or.inl (not_nonempty_iff.1 hXne)
      · by_cases hYne : Nonempty Y
        · rcases hYne with ⟨y₀⟩
          let V : Set (ι → Bool) := f ⁻¹' range (Sum.inr : Y → X ⊕ Y)
          have hVo : IsOpen V := (IsOpenEmbedding.inr (X := X)).isOpen_range.preimage hf_cont
          have hVc : IsClosed V := (IsClosedEmbedding.inr (X := X)).isClosed_range.preimage hf_cont
          let g : (ι → Bool) → Y := fun z ↦ match f z with
            | Sum.inl _ => y₀
            | Sum.inr y => y
          have hg_cont : Continuous g := by
            rw [continuous_iff_continuousAt]
            intro z
            by_cases hz : z ∈ V
            · obtain ⟨y, hy⟩ := hz
              have hev : (fun w ↦ Sum.inr (g w) : (ι → Bool) → X ⊕ Y) =ᶠ[𝓝 z] f := by
                filter_upwards [hVo.mem_nhds ⟨y, hy⟩] with w ⟨b, hb⟩
                simp only [g, ← hb]
              rw [ContinuousAt, hinr.tendsto_nhds_iff]
              have hval : Sum.inr (g z) = f z := by simp only [g, ← hy]
              rw [hval]
              exact hf_cont.continuousAt.tendsto.congr' hev.symm
            · have hev : g =ᶠ[𝓝 z] fun _ ↦ y₀ := by
                filter_upwards [hVc.isOpen_compl.mem_nhds hz] with w hw
                cases hfw : f w with
                | inl a => simp only [g, hfw]
                | inr b => exact False.elim (hw ⟨b, hfw.symm⟩)
              exact continuousAt_const.congr hev.symm
          have hg_surj : Surjective g := fun y ↦ by
            obtain ⟨z, hz⟩ := hf_surj (Sum.inr y)
            exact ⟨z, by simp only [g, hz]⟩
          exact Or.inr ⟨ι, g, hg_cont, hg_surj⟩
        · exact Or.inl (not_nonempty_iff.1 hYne)
  · rintro ⟨⟨⟨hCX, hT2X, hDX⟩⟩, ⟨⟨hCY, hT2Y, hDY⟩⟩⟩
    have : CompactSpace X := hCX
    have : CompactSpace Y := hCY
    have : T2Space X := hT2X
    have : T2Space Y := hT2Y
    refine ⟨⟨inferInstance, inferInstance, ?_⟩⟩
    rcases hDX with hempX | ⟨ιX, fX, hfXc, hfXs⟩
    · rcases hDY with hempY | ⟨ιY, fY, hfYc, hfYs⟩
      · exact Or.inl inferInstance
      · exact Or.inr ⟨ιY, Sum.inr ∘ fY, continuous_inr.comp hfYc, fun z ↦ match z with
          | Sum.inl x => hempX.elim x
          | Sum.inr y => by obtain ⟨w, rfl⟩ := hfYs y; exact ⟨w, rfl⟩⟩
    · rcases hDY with hempY | ⟨ιY, fY, hfYc, hfYs⟩
      · exact Or.inr ⟨ιX, Sum.inl ∘ fX, continuous_inl.comp hfXc, fun z ↦ match z with
          | Sum.inl x => by obtain ⟨w, rfl⟩ := hfXs x; exact ⟨w, rfl⟩
          | Sum.inr y => hempY.elim y⟩
      · let f1 : (Option (ιX ⊕ ιY) → Bool) → X ⊕ Y :=
          fun h ↦ Sum.inl (fX fun i ↦ h (some (Sum.inl i)))
        let f2 : (Option (ιX ⊕ ιY) → Bool) → X ⊕ Y :=
          fun h ↦ Sum.inr (fY fun j ↦ h (some (Sum.inr j)))
        let f : (Option (ιX ⊕ ιY) → Bool) → X ⊕ Y := fun h ↦ if h none then f1 h else f2 h
        have hf1_cont : Continuous f1 :=
          continuous_inl.comp (hfXc.comp (continuous_pi fun i ↦
            continuous_apply (some (Sum.inl i))))
        have hf2_cont : Continuous f2 :=
          continuous_inr.comp (hfYc.comp (continuous_pi fun j ↦
            continuous_apply (some (Sum.inr j))))
        have hf_cont : Continuous f := by
          rw [continuous_iff_continuousAt]
          intro h
          by_cases hn : h none = true
          · have hopen : IsOpen
                ((fun w : Option (ιX ⊕ ιY) → Bool ↦ w none) ⁻¹' ({true} : Set Bool)) :=
              (isOpen_discrete ({true} : Set Bool)).preimage (continuous_apply none)
            have hev : f =ᶠ[𝓝 h] f1 := by
              filter_upwards [hopen.mem_nhds hn] with w hw
              have hwt : w none = true := hw
              simp [f, hwt]
            exact hf1_cont.continuousAt.congr hev.symm
          · have hfalse : h none = false := Bool.eq_false_iff.2 hn
            have hopen : IsOpen
                ((fun w : Option (ιX ⊕ ιY) → Bool ↦ w none) ⁻¹' ({false} : Set Bool)) :=
              (isOpen_discrete ({false} : Set Bool)).preimage (continuous_apply none)
            have hev : f =ᶠ[𝓝 h] f2 := by
              filter_upwards [hopen.mem_nhds hfalse] with w hw
              have hwf : w none = false := hw
              simp [f, hwf]
            exact hf2_cont.continuousAt.congr hev.symm
        have hf_surj : Surjective f := by
          rintro (x | y)
          · obtain ⟨w, rfl⟩ := hfXs x
            refine ⟨fun k ↦ match k with
              | none => true
              | some (Sum.inl i) => w i
              | some (Sum.inr _) => false, ?_⟩
            simp [f, f1]
          · obtain ⟨w, rfl⟩ := hfYs y
            refine ⟨fun k ↦ match k with
              | none => false
              | some (Sum.inl _) => false
              | some (Sum.inr j) => w j, ?_⟩
            simp [f, f2]
        exact Or.inr ⟨Option (ιX ⊕ ιY), f, hf_cont, hf_surj⟩

private theorem eberleinCompactSpace_sum_iff_sameUniv :
    EberleinCompactSpace (X ⊕ Y) ↔ EberleinCompactSpace X ∧ EberleinCompactSpace Y := by
  have hinl := (IsEmbedding.inl (X := X) (Y := Y)).isInducing
  have hinr := (IsEmbedding.inr (X := X) (Y := Y)).isInducing
  constructor
  · intro ⟨⟨hComp, hT2, Γ, e, he, hc0⟩⟩
    have : CompactSpace (X ⊕ Y) := hComp
    have : T2Space (X ⊕ Y) := hT2
    have hCompX : CompactSpace X :=
      ⟨hinl.isCompact_iff.2 (by
        simpa only [image_univ] using (IsClosedEmbedding.inl (Y := Y)).isClosed_range.isCompact)⟩
    have hCompY : CompactSpace Y :=
      ⟨hinr.isCompact_iff.2 (by
        simpa only [image_univ] using (IsClosedEmbedding.inr (X := X)).isClosed_range.isCompact)⟩
    exact ⟨⟨⟨hCompX, (IsEmbedding.inl (Y := Y)).t2Space, Γ, e ∘ Sum.inl,
        he.comp (IsEmbedding.inl (Y := Y)), fun x ε hε ↦ hc0 (Sum.inl x) ε hε⟩⟩,
      ⟨⟨hCompY, (IsEmbedding.inr (X := X)).t2Space, Γ, e ∘ Sum.inr,
        he.comp (IsEmbedding.inr (X := X)), fun y ε hε ↦ hc0 (Sum.inr y) ε hε⟩⟩⟩
  · rintro ⟨⟨⟨hCX, hT2X, ΓX, eX, heX, hc0X⟩⟩, ⟨⟨hCY, hT2Y, ΓY, eY, heY, hc0Y⟩⟩⟩
    have : CompactSpace X := hCX
    have : CompactSpace Y := hCY
    have : T2Space X := hT2X
    have : T2Space Y := hT2Y
    let e : (X ⊕ Y) → (Option (ΓX ⊕ ΓY) → ℝ) := fun z k ↦ match z, k with
      | Sum.inl _, none => 0
      | Sum.inl x, some (Sum.inl γ) => eX x γ
      | Sum.inl _, some (Sum.inr _) => 0
      | Sum.inr _, none => 1
      | Sum.inr _, some (Sum.inl _) => 0
      | Sum.inr y, some (Sum.inr γ) => eY y γ
    have he_cont : Continuous e := by
      refine continuous_pi fun k ↦ ?_
      cases k with
      | none =>
        refine continuous_sum_dom.2 ⟨continuous_const, continuous_const⟩
      | some k' =>
        cases k' with
        | inl γ =>
          refine continuous_sum_dom.2 ⟨(continuous_apply γ).comp heX.continuous, continuous_const⟩
        | inr γ =>
          refine continuous_sum_dom.2 ⟨continuous_const, (continuous_apply γ).comp heY.continuous⟩
    have he_inj : Injective e := by
      rintro (x₁ | y₁) (x₂ | y₂) h
      · congr 1
        refine heX.injective (funext fun γ ↦ ?_)
        exact congrFun h (some (Sum.inl γ))
      · have h01 : (0 : ℝ) = 1 := congrFun h none
        exact False.elim (zero_ne_one h01)
      · have h10 : (1 : ℝ) = 0 := congrFun h none
        exact False.elim (one_ne_zero h10)
      · congr 1
        refine heY.injective (funext fun γ ↦ ?_)
        exact congrFun h (some (Sum.inr γ))
    have hc0 : ∀ (z : X ⊕ Y) (ε : ℝ), 0 < ε → {k | ε ≤ |e z k|}.Finite := by
      rintro (x | y) ε hε
      · refine ((hc0X x ε hε).image (fun γ ↦ some (Sum.inl γ))).subset ?_
        rintro (k | k') hk
        · have : ε ≤ |(0 : ℝ)| := hk
          rw [abs_zero] at this
          exact False.elim (not_lt_of_ge this hε)
        · cases k' with
          | inl γ => exact ⟨γ, hk, rfl⟩
          | inr γ =>
            have : ε ≤ |(0 : ℝ)| := hk
            rw [abs_zero] at this
            exact False.elim (not_lt_of_ge this hε)
      · refine (((hc0Y y ε hε).image (fun γ ↦ some (Sum.inr γ))).insert none).subset ?_
        rintro (k | k') hk
        · exact mem_insert _ _
        · cases k' with
          | inl γ =>
            have : ε ≤ |(0 : ℝ)| := hk
            rw [abs_zero] at this
            exact False.elim (not_lt_of_ge this hε)
          | inr γ => exact mem_insert_of_mem _ ⟨γ, hk, rfl⟩
    exact ⟨⟨inferInstance, inferInstance, Option (ΓX ⊕ ΓY), e,
      (he_cont.isClosedEmbedding he_inj).isEmbedding, hc0⟩⟩

private theorem corsonCompactSpace_sum_iff_sameUniv :
    CorsonCompactSpace (X ⊕ Y) ↔ CorsonCompactSpace X ∧ CorsonCompactSpace Y := by
  have hinl := (IsEmbedding.inl (X := X) (Y := Y)).isInducing
  have hinr := (IsEmbedding.inr (X := X) (Y := Y)).isInducing
  constructor
  · intro ⟨⟨hComp, hT2, Γ, e, he, hsupp⟩⟩
    have : CompactSpace (X ⊕ Y) := hComp
    have : T2Space (X ⊕ Y) := hT2
    have hCompX : CompactSpace X :=
      ⟨hinl.isCompact_iff.2 (by
        simpa only [image_univ] using (IsClosedEmbedding.inl (Y := Y)).isClosed_range.isCompact)⟩
    have hCompY : CompactSpace Y :=
      ⟨hinr.isCompact_iff.2 (by
        simpa only [image_univ] using (IsClosedEmbedding.inr (X := X)).isClosed_range.isCompact)⟩
    exact ⟨⟨⟨hCompX, (IsEmbedding.inl (Y := Y)).t2Space, Γ, e ∘ Sum.inl,
        he.comp (IsEmbedding.inl (Y := Y)), fun x ↦ hsupp (Sum.inl x)⟩⟩,
      ⟨⟨hCompY, (IsEmbedding.inr (X := X)).t2Space, Γ, e ∘ Sum.inr,
        he.comp (IsEmbedding.inr (X := X)), fun y ↦ hsupp (Sum.inr y)⟩⟩⟩
  · rintro ⟨⟨⟨hCX, hT2X, ΓX, eX, heX, hsuppX⟩⟩, ⟨⟨hCY, hT2Y, ΓY, eY, heY, hsuppY⟩⟩⟩
    have : CompactSpace X := hCX
    have : CompactSpace Y := hCY
    have : T2Space X := hT2X
    have : T2Space Y := hT2Y
    let e : (X ⊕ Y) → (Option (ΓX ⊕ ΓY) → ℝ) := fun z k ↦ match z, k with
      | Sum.inl _, none => 0
      | Sum.inl x, some (Sum.inl γ) => eX x γ
      | Sum.inl _, some (Sum.inr _) => 0
      | Sum.inr _, none => 1
      | Sum.inr _, some (Sum.inl _) => 0
      | Sum.inr y, some (Sum.inr γ) => eY y γ
    have he_cont : Continuous e := by
      refine continuous_pi fun k ↦ ?_
      cases k with
      | none =>
        refine continuous_sum_dom.2 ⟨continuous_const, continuous_const⟩
      | some k' =>
        cases k' with
        | inl γ =>
          refine continuous_sum_dom.2 ⟨(continuous_apply γ).comp heX.continuous, continuous_const⟩
        | inr γ =>
          refine continuous_sum_dom.2 ⟨continuous_const, (continuous_apply γ).comp heY.continuous⟩
    have he_inj : Injective e := by
      rintro (x₁ | y₁) (x₂ | y₂) h
      · congr 1
        refine heX.injective (funext fun γ ↦ ?_)
        exact congrFun h (some (Sum.inl γ))
      · exact False.elim (zero_ne_one (congrFun h none))
      · exact False.elim (one_ne_zero (congrFun h none))
      · congr 1
        refine heY.injective (funext fun γ ↦ ?_)
        exact congrFun h (some (Sum.inr γ))
    have hsupp : ∀ z : X ⊕ Y, {k | e z k ≠ 0}.Countable := by
      rintro (x | y)
      · refine ((hsuppX x).image (fun γ ↦ some (Sum.inl γ))).mono ?_
        rintro (k | k') hk
        · exact False.elim (hk rfl)
        · cases k' with
          | inl γ => exact ⟨γ, hk, rfl⟩
          | inr γ => exact False.elim (hk rfl)
      · refine (((hsuppY y).image (fun γ ↦ some (Sum.inr γ))).insert none).mono ?_
        rintro (k | k') hk
        · exact mem_insert _ _
        · cases k' with
          | inl γ => exact False.elim (hk rfl)
          | inr γ => exact mem_insert_of_mem _ ⟨γ, hk, rfl⟩
    exact ⟨⟨inferInstance, inferInstance, Option (ΓX ⊕ ΓY), e,
      (he_cont.isClosedEmbedding he_inj).isEmbedding, hsupp⟩⟩

/-! ### Product (`X × Y`) transfer theorems -/

omit [TopologicalSpace X] [TopologicalSpace Y] in
private theorem cardinalityAtMostContinuum_prod_sameUniv (hX : #X ≤ 𝔠) (hY : #Y ≤ 𝔠) :
    #(X × Y) ≤ 𝔠 := by
  rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id]
  exact (mul_le_mul' hX hY).trans (by
    rw [Cardinal.mul_eq_self (le_of_lt Cardinal.aleph0_lt_continuum)])

omit [TopologicalSpace X] [TopologicalSpace Y] in
private theorem cardinalityAtMostContinuum_prod_iff_sameUniv [Nonempty X] [Nonempty Y] :
    #(X × Y) ≤ 𝔠 ↔ #X ≤ 𝔠 ∧ #Y ≤ 𝔠 := by
  refine ⟨fun h ↦ ?_, fun ⟨hX, hY⟩ ↦ cardinalityAtMostContinuum_prod_sameUniv hX hY⟩
  obtain ⟨x₀⟩ := ‹Nonempty X›
  obtain ⟨y₀⟩ := ‹Nonempty Y›
  exact ⟨(Cardinal.mk_le_of_injective (f := fun x : X ↦ (x, y₀)) fun _ _ h ↦
      (Prod.mk.inj h).1).trans h,
    (Cardinal.mk_le_of_injective (f := fun y : Y ↦ (x₀, y)) fun _ _ h ↦
      (Prod.mk.inj h).2).trans h⟩

private theorem weightAtMostContinuum_prod_sameUniv [WeightAtMostContinuum X]
    [WeightAtMostContinuum Y] :
    WeightAtMostContinuum (X × Y) := by
  obtain ⟨BX, hBX, hBXc⟩ := WeightAtMostContinuum.out (X := X)
  obtain ⟨BY, hBY, hBYc⟩ := WeightAtMostContinuum.out (X := Y)
  refine ⟨⟨image2 (· ×ˢ ·) BX BY, hBX.prod hBY, ?_⟩⟩
  have hle : #(image2 (· ×ˢ ·) BX BY) ≤ #(↑BX × ↑BY) := by
    have hsurj : Surjective (fun p : ↑BX × ↑BY ↦
        (⟨p.fst.val ×ˢ p.snd.val, ⟨p.fst.val, p.fst.property, p.snd.val, p.snd.property, rfl⟩⟩ :
          image2 (· ×ˢ ·) BX BY)) := by
      rintro ⟨_, U, hU, V, hV, rfl⟩
      exact ⟨⟨⟨U, hU⟩, ⟨V, hV⟩⟩, rfl⟩
    exact Cardinal.mk_le_of_surjective hsurj
  calc
    #(image2 (· ×ˢ ·) BX BY) ≤ #(↑BX × ↑BY) := hle
    _ = #BX * #BY := by rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id]
    _ ≤ 𝔠 * 𝔠 := mul_le_mul' hBXc hBYc
    _ = 𝔠 := Cardinal.mul_eq_self (le_of_lt Cardinal.aleph0_lt_continuum)

private theorem weightAtMostContinuum_prod_iff_sameUniv [Nonempty X] [Nonempty Y] :
    WeightAtMostContinuum (X × Y) ↔ WeightAtMostContinuum X ∧ WeightAtMostContinuum Y := by
  refine ⟨fun ⟨⟨B, hB, hBc⟩⟩ ↦ ?_, fun ⟨_, _⟩ ↦ weightAtMostContinuum_prod_sameUniv⟩
  obtain ⟨x₀⟩ := ‹Nonempty X›
  obtain ⟨y₀⟩ := ‹Nonempty Y›
  have h1 : IsEmbedding (fun x : X ↦ (x, y₀)) := isEmbedding_prodMkLeft y₀
  have h2 : IsEmbedding (fun y : Y ↦ (x₀, y)) := isEmbedding_prodMkRight x₀
  refine ⟨⟨⟨(fun U ↦ (fun x : X ↦ (x, y₀)) ⁻¹' U) '' B,
      isTopologicalBasis_preimage_inducing h1.isInducing hB,
      Cardinal.mk_image_le.trans hBc⟩⟩,
    ⟨⟨(fun U ↦ (fun y : Y ↦ (x₀, y)) ⁻¹' U) '' B,
      isTopologicalBasis_preimage_inducing h2.isInducing hB,
      Cardinal.mk_image_le.trans hBc⟩⟩⟩

private theorem dyadicSpace_prod_sameUniv [DyadicSpace X] [DyadicSpace Y] :
    DyadicSpace (X × Y) := by
  obtain ⟨hCX, hT2X, hDX⟩ := DyadicSpace.out (X := X)
  obtain ⟨hCY, hT2Y, hDY⟩ := DyadicSpace.out (X := Y)
  have : CompactSpace X := hCX
  have : CompactSpace Y := hCY
  have : T2Space X := hT2X
  have : T2Space Y := hT2Y
  refine ⟨⟨inferInstance, inferInstance, ?_⟩⟩
  rcases hDX with hempX | ⟨ιX, fX, hfXc, hfXs⟩
  · exact Or.inl ⟨fun p ↦ hempX.false p.fst⟩
  · rcases hDY with hempY | ⟨ιY, fY, hfYc, hfYs⟩
    · exact Or.inl ⟨fun p ↦ hempY.false p.snd⟩
    · let f : ((ιX ⊕ ιY) → Bool) → X × Y := fun h ↦
        (fX (fun i ↦ h (Sum.inl i)), fY (fun j ↦ h (Sum.inr j)))
      have hf_cont : Continuous f :=
        (hfXc.comp (continuous_pi fun i ↦ continuous_apply (Sum.inl i))).prodMk
          (hfYc.comp (continuous_pi fun j ↦ continuous_apply (Sum.inr j)))
      have hf_surj : Surjective f := fun ⟨x, y⟩ ↦ by
        obtain ⟨u, rfl⟩ := hfXs x
        obtain ⟨v, rfl⟩ := hfYs y
        exact ⟨Sum.elim u v, rfl⟩
      exact Or.inr ⟨ιX ⊕ ιY, f, hf_cont, hf_surj⟩

private theorem dyadicSpace_prod_iff_sameUniv [Nonempty X] [Nonempty Y] :
    DyadicSpace (X × Y) ↔ DyadicSpace X ∧ DyadicSpace Y := by
  refine ⟨fun ⟨⟨hComp, hT2, hdyad⟩⟩ ↦ ?_, fun ⟨_, _⟩ ↦ dyadicSpace_prod_sameUniv⟩
  have : CompactSpace (X × Y) := hComp
  have : T2Space (X × Y) := hT2
  obtain ⟨x₀⟩ := ‹Nonempty X›
  obtain ⟨y₀⟩ := ‹Nonempty Y›
  have hCX : CompactSpace X := ⟨by
    have heq : (Prod.fst '' (Set.univ : Set (X × Y))) = Set.univ := by
      ext x; exact ⟨fun _ ↦ trivial, fun _ ↦ ⟨(x, y₀), trivial, rfl⟩⟩
    exact heq ▸ isCompact_univ.image continuous_fst⟩
  have hCY : CompactSpace Y := ⟨by
    have heq : (Prod.snd '' (Set.univ : Set (X × Y))) = Set.univ := by
      ext y; exact ⟨fun _ ↦ trivial, fun _ ↦ ⟨(x₀, y), trivial, rfl⟩⟩
    exact heq ▸ isCompact_univ.image continuous_snd⟩
  have hT2X : T2Space X := (isEmbedding_prodMkLeft y₀).t2Space
  have hT2Y : T2Space Y := (isEmbedding_prodMkRight x₀).t2Space
  rcases hdyad with hemp | ⟨ι, f, hf_cont, hf_surj⟩
  · exact False.elim (hemp.false (x₀, y₀))
  · exact ⟨⟨⟨hCX, hT2X, Or.inr ⟨ι, Prod.fst ∘ f, continuous_fst.comp hf_cont,
        Prod.fst_surjective.comp hf_surj⟩⟩⟩,
      ⟨⟨hCY, hT2Y, Or.inr ⟨ι, Prod.snd ∘ f, continuous_snd.comp hf_cont,
        Prod.snd_surjective.comp hf_surj⟩⟩⟩⟩

private theorem eberleinCompactSpace_prod_sameUniv [EberleinCompactSpace X]
    [EberleinCompactSpace Y] :
    EberleinCompactSpace (X × Y) := by
  obtain ⟨hCX, hT2X, ΓX, eX, heX, hc0X⟩ := EberleinCompactSpace.out (X := X)
  obtain ⟨hCY, hT2Y, ΓY, eY, heY, hc0Y⟩ := EberleinCompactSpace.out (X := Y)
  have : CompactSpace X := hCX
  have : CompactSpace Y := hCY
  have : T2Space X := hT2X
  have : T2Space Y := hT2Y
  let e : (X × Y) → ((ΓX ⊕ ΓY) → ℝ) := fun p k ↦ match k with
    | Sum.inl γ => eX p.fst γ
    | Sum.inr γ => eY p.snd γ
  have he_cont : Continuous e := by
    refine continuous_pi fun k ↦ ?_
    cases k with
    | inl γ => exact ((continuous_apply γ).comp heX.continuous).comp continuous_fst
    | inr γ => exact ((continuous_apply γ).comp heY.continuous).comp continuous_snd
  have he_inj : Injective e := fun p q h ↦ Prod.ext
    (heX.injective (funext fun γ ↦ congrFun h (Sum.inl γ)))
    (heY.injective (funext fun γ ↦ congrFun h (Sum.inr γ)))
  have hc0 : ∀ (p : X × Y) (ε : ℝ), 0 < ε → {k | ε ≤ |e p k|}.Finite := fun p ε hε ↦ by
    refine (((hc0X p.fst ε hε).image Sum.inl).union ((hc0Y p.snd ε hε).image Sum.inr)).subset ?_
    rintro (γ | γ) hγ
    · exact Or.inl ⟨γ, hγ, rfl⟩
    · exact Or.inr ⟨γ, hγ, rfl⟩
  exact ⟨⟨inferInstance, inferInstance, ΓX ⊕ ΓY, e,
    (he_cont.isClosedEmbedding he_inj).isEmbedding, hc0⟩⟩

private theorem eberleinCompactSpace_prod_iff_sameUniv [Nonempty X] [Nonempty Y] :
    EberleinCompactSpace (X × Y) ↔ EberleinCompactSpace X ∧ EberleinCompactSpace Y := by
  refine ⟨fun ⟨⟨hComp, hT2, Γ, e, he, hc0⟩⟩ ↦ ?_,
    fun ⟨_, _⟩ ↦ eberleinCompactSpace_prod_sameUniv⟩
  have : CompactSpace (X × Y) := hComp
  have : T2Space (X × Y) := hT2
  obtain ⟨x₀⟩ := ‹Nonempty X›
  obtain ⟨y₀⟩ := ‹Nonempty Y›
  have h1 : IsEmbedding (fun x : X ↦ (x, y₀)) := isEmbedding_prodMkLeft y₀
  have h2 : IsEmbedding (fun y : Y ↦ (x₀, y)) := isEmbedding_prodMkRight x₀
  have hCX : CompactSpace X := ⟨by
    have heq : (Prod.fst '' (Set.univ : Set (X × Y))) = Set.univ := by
      ext x; exact ⟨fun _ ↦ trivial, fun _ ↦ ⟨(x, y₀), trivial, rfl⟩⟩
    exact heq ▸ isCompact_univ.image continuous_fst⟩
  have hCY : CompactSpace Y := ⟨by
    have heq : (Prod.snd '' (Set.univ : Set (X × Y))) = Set.univ := by
      ext y; exact ⟨fun _ ↦ trivial, fun _ ↦ ⟨(x₀, y), trivial, rfl⟩⟩
    exact heq ▸ isCompact_univ.image continuous_snd⟩
  exact ⟨⟨⟨hCX, h1.t2Space, Γ, e ∘ fun x ↦ (x, y₀), he.comp h1, fun x ε hε ↦ hc0 (x, y₀) ε hε⟩⟩,
    ⟨⟨hCY, h2.t2Space, Γ, e ∘ fun y ↦ (x₀, y), he.comp h2, fun y ε hε ↦ hc0 (x₀, y) ε hε⟩⟩⟩

private theorem corsonCompactSpace_prod_sameUniv [CorsonCompactSpace X] [CorsonCompactSpace Y] :
    CorsonCompactSpace (X × Y) := by
  obtain ⟨hCX, hT2X, ΓX, eX, heX, hsuppX⟩ := CorsonCompactSpace.out (X := X)
  obtain ⟨hCY, hT2Y, ΓY, eY, heY, hsuppY⟩ := CorsonCompactSpace.out (X := Y)
  have : CompactSpace X := hCX
  have : CompactSpace Y := hCY
  have : T2Space X := hT2X
  have : T2Space Y := hT2Y
  let e : (X × Y) → ((ΓX ⊕ ΓY) → ℝ) := fun p k ↦ match k with
    | Sum.inl γ => eX p.fst γ
    | Sum.inr γ => eY p.snd γ
  have he_cont : Continuous e := by
    refine continuous_pi fun k ↦ ?_
    cases k with
    | inl γ => exact ((continuous_apply γ).comp heX.continuous).comp continuous_fst
    | inr γ => exact ((continuous_apply γ).comp heY.continuous).comp continuous_snd
  have he_inj : Injective e := fun p q h ↦ Prod.ext
    (heX.injective (funext fun γ ↦ congrFun h (Sum.inl γ)))
    (heY.injective (funext fun γ ↦ congrFun h (Sum.inr γ)))
  have hsupp : ∀ p : X × Y, {k | e p k ≠ 0}.Countable := fun p ↦ by
    refine (((hsuppX p.fst).image Sum.inl).union ((hsuppY p.snd).image Sum.inr)).mono ?_
    rintro (γ | γ) hγ
    · exact Or.inl ⟨γ, hγ, rfl⟩
    · exact Or.inr ⟨γ, hγ, rfl⟩
  exact ⟨⟨inferInstance, inferInstance, ΓX ⊕ ΓY, e,
    (he_cont.isClosedEmbedding he_inj).isEmbedding, hsupp⟩⟩

private theorem corsonCompactSpace_prod_iff_sameUniv [Nonempty X] [Nonempty Y] :
    CorsonCompactSpace (X × Y) ↔ CorsonCompactSpace X ∧ CorsonCompactSpace Y := by
  refine ⟨fun ⟨⟨hComp, hT2, Γ, e, he, hsupp⟩⟩ ↦ ?_, fun ⟨_, _⟩ ↦ corsonCompactSpace_prod_sameUniv⟩
  have : CompactSpace (X × Y) := hComp
  have : T2Space (X × Y) := hT2
  obtain ⟨x₀⟩ := ‹Nonempty X›
  obtain ⟨y₀⟩ := ‹Nonempty Y›
  have h1 : IsEmbedding (fun x : X ↦ (x, y₀)) := isEmbedding_prodMkLeft y₀
  have h2 : IsEmbedding (fun y : Y ↦ (x₀, y)) := isEmbedding_prodMkRight x₀
  have hCX : CompactSpace X := ⟨by
    have heq : (Prod.fst '' (Set.univ : Set (X × Y))) = Set.univ := by
      ext x; exact ⟨fun _ ↦ trivial, fun _ ↦ ⟨(x, y₀), trivial, rfl⟩⟩
    exact heq ▸ isCompact_univ.image continuous_fst⟩
  have hCY : CompactSpace Y := ⟨by
    have heq : (Prod.snd '' (Set.univ : Set (X × Y))) = Set.univ := by
      ext y; exact ⟨fun _ ↦ trivial, fun _ ↦ ⟨(x₀, y), trivial, rfl⟩⟩
    exact heq ▸ isCompact_univ.image continuous_snd⟩
  exact ⟨⟨⟨hCX, h1.t2Space, Γ, e ∘ fun x ↦ (x, y₀), he.comp h1, fun x ↦ hsupp (x, y₀)⟩⟩,
    ⟨⟨hCY, h2.t2Space, Γ, e ∘ fun y ↦ (x₀, y), he.comp h2, fun y ↦ hsupp (x₀, y)⟩⟩⟩

private theorem containsBetaNat_prod_left_sameUniv [Nonempty Y] [ContainsBetaNat X] :
    ContainsBetaNat (X × Y) := by
  obtain ⟨y₀⟩ := ‹Nonempty Y›
  obtain ⟨e, he⟩ := ContainsBetaNat.out (X := X)
  exact ⟨⟨(fun x ↦ (x, y₀)) ∘ e, (isEmbedding_prodMkLeft y₀).comp he⟩⟩

private theorem containsBetaNat_prod_right_sameUniv [Nonempty X] [ContainsBetaNat Y] :
    ContainsBetaNat (X × Y) := by
  obtain ⟨x₀⟩ := ‹Nonempty X›
  obtain ⟨e, he⟩ := ContainsBetaNat.out (X := Y)
  exact ⟨⟨(fun y ↦ (x₀, y)) ∘ e, (isEmbedding_prodMkRight x₀).comp he⟩⟩

private theorem hasNontrivialConvergentSequence_prod_iff_sameUniv [Nonempty X] [Nonempty Y] :
    HasNontrivialConvergentSequence (X × Y) ↔
      HasNontrivialConvergentSequence X ∨ HasNontrivialConvergentSequence Y := by
  classical
  obtain ⟨x₀⟩ := ‹Nonempty X›
  obtain ⟨y₀⟩ := ‹Nonempty Y›
  constructor
  · intro ⟨⟨f, ⟨x, y⟩, hfinj, hftend⟩⟩
    have hf1 : Tendsto (fun n ↦ (f n).fst) atTop (𝓝 x) :=
      continuous_fst.continuousAt.tendsto.comp hftend
    have hf2 : Tendsto (fun n ↦ (f n).snd) atTop (𝓝 y) :=
      continuous_snd.continuousAt.tendsto.comp hftend
    by_cases hinf1 : (range (fun n ↦ (f n).fst)).Infinite
    · have hex : ∀ N : ℕ, ∃ m > N, ∀ k ≤ N, (f m).fst ≠ (f k).fst := by
        intro N
        let used : Set X := (fun k ↦ (f k).fst) '' Iic N
        have hused_fin : used.Finite := (finite_Iic N).image _
        obtain ⟨a, ⟨m, rfl⟩, ha_not⟩ := (hinf1.sdiff hused_fin).nonempty
        refine ⟨m, ?_, fun k hk heq ↦ ha_not ⟨k, hk, heq.symm⟩⟩
        by_contra hle
        exact ha_not ⟨m, not_lt.1 hle, rfl⟩
      choose next hnext_gt hnext_ne using hex
      let φ : ℕ → ℕ := Nat.rec 0 (fun _ prev ↦ next prev)
      have hφ_mono : StrictMono φ := strictMono_nat_of_lt_succ fun n ↦ hnext_gt (φ n)
      refine Or.inl ⟨⟨fun n ↦ (f (φ n)).fst, x, ?_, hf1.comp hφ_mono.tendsto_atTop⟩⟩
      intro m n hmn
      rcases lt_trichotomy m n with hlt | rfl | hgt
      · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_lt hlt
        have hle : φ m ≤ φ (m + k) := hφ_mono.monotone (Nat.le_add_right m k)
        exact False.elim (hnext_ne (φ (m + k)) (φ m) hle hmn.symm)
      · rfl
      · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_lt hgt
        have hle : φ n ≤ φ (n + k) := hφ_mono.monotone (Nat.le_add_right n k)
        exact False.elim (hnext_ne (φ (n + k)) (φ n) hle hmn)
    · have hfin1 : (range (fun n ↦ (f n).fst)).Finite := not_infinite.1 hinf1
      have : Finite (range (fun n ↦ (f n).fst)) := hfin1.to_subtype
      obtain ⟨a, hfib_inf⟩ := Finite.exists_infinite_fiber (f := fun n ↦
        (⟨(f n).fst, ⟨n, rfl⟩⟩ : range (fun n ↦ (f n).fst)))
      let S : Set ℕ := {n | (f n).fst = a.val}
      have hSinf : S.Infinite := by
        refine (Set.infinite_coe_iff.1 hfib_inf).mono ?_
        intro n hn
        exact congrArg Subtype.val hn
      let φ : ℕ → ℕ := Nat.nth (· ∈ S)
      have hφ_mono : StrictMono φ := Nat.nth_strictMono hSinf
      have hφ_mem : ∀ n, (f (φ n)).fst = a.val := fun n ↦ Nat.nth_mem_of_infinite hSinf n
      refine Or.inr ⟨⟨fun n ↦ (f (φ n)).snd, y, ?_, hf2.comp hφ_mono.tendsto_atTop⟩⟩
      intro m n hmn
      have hprod : f (φ m) = f (φ n) := Prod.ext ((hφ_mem m).trans (hφ_mem n).symm) hmn
      exact hφ_mono.injective (hfinj hprod)
  · rintro (⟨⟨f, x, hfinj, hftend⟩⟩ | ⟨⟨g, y, hginj, hgtend⟩⟩)
    · refine ⟨⟨fun n ↦ (f n, y₀), (x, y₀), fun m n h ↦ hfinj (Prod.mk.inj h).1,
        hftend.prodMk_nhds tendsto_const_nhds⟩⟩
    · refine ⟨⟨fun n ↦ (x₀, g n), (x₀, y), fun m n h ↦ hginj (Prod.mk.inj h).2,
        tendsto_const_nhds.prodMk_nhds hgtend⟩⟩

/-! ### Universe-polymorphic wrappers for disjoint sums and products -/

section CrossUniverse

variable {A : Type u} {B : Type v} [TopologicalSpace A] [TopologicalSpace B]

private def uliftSumHomeomorph : (ULift.{v} A ⊕ ULift.{u} B) ≃ₜ (A ⊕ B) :=
  Homeomorph.sumCongr Homeomorph.ulift Homeomorph.ulift

private def uliftProdHomeomorph : (ULift.{v} A × ULift.{u} B) ≃ₜ (A × B) :=
  Homeomorph.prodCongr Homeomorph.ulift Homeomorph.ulift

omit [TopologicalSpace A] [TopologicalSpace B] in
/-- `#(A ⊕ B) ≤ 𝔠 ↔ #A ≤ 𝔠 ∧ #B ≤ 𝔠`. -/
theorem cardinalityAtMostContinuum_sum_iff :
    #(A ⊕ B) ≤ 𝔠 ↔ #A ≤ 𝔠 ∧ #B ≤ 𝔠 := by
  let _ : TopologicalSpace A := ⊥
  let _ : TopologicalSpace B := ⊥
  rw [← cardinalityAtMostContinuum_iff (uliftSumHomeomorph (A := A) (B := B)),
    cardinalityAtMostContinuum_sum_iff_sameUniv,
    cardinalityAtMostContinuum_iff (Homeomorph.ulift (X := A)),
    cardinalityAtMostContinuum_iff (Homeomorph.ulift (X := B))]

/-- Weight at most `𝔠` is preserved and reflected by disjoint sums. -/
theorem weightAtMostContinuum_sum_iff :
    WeightAtMostContinuum (A ⊕ B) ↔ WeightAtMostContinuum A ∧ WeightAtMostContinuum B := by
  rw [← Homeomorph.weightAtMostContinuum_iff (uliftSumHomeomorph (A := A) (B := B)),
    weightAtMostContinuum_sum_iff_sameUniv,
    Homeomorph.weightAtMostContinuum_iff (Homeomorph.ulift (X := A)),
    Homeomorph.weightAtMostContinuum_iff (Homeomorph.ulift (X := B))]

/-- Countable tightness is preserved and reflected by disjoint sums. -/
theorem countablyTightSpace_sum_iff :
    CountablyTightSpace (A ⊕ B) ↔ CountablyTightSpace A ∧ CountablyTightSpace B := by
  rw [← Homeomorph.countablyTightSpace_iff (uliftSumHomeomorph (A := A) (B := B)),
    countablyTightSpace_sum_iff_sameUniv,
    Homeomorph.countablyTightSpace_iff (Homeomorph.ulift (X := A)),
    Homeomorph.countablyTightSpace_iff (Homeomorph.ulift (X := B))]

/-- Radiality is preserved and reflected by disjoint sums. -/
theorem radialSpace_sum_iff :
    RadialSpace (A ⊕ B) ↔ RadialSpace A ∧ RadialSpace B := by
  rw [← Homeomorph.radialSpace_iff (uliftSumHomeomorph (A := A) (B := B)),
    radialSpace_sum_iff_sameUniv,
    Homeomorph.radialSpace_iff (Homeomorph.ulift (X := A)),
    Homeomorph.radialSpace_iff (Homeomorph.ulift (X := B))]

/-- A disjoint sum has a nontrivial convergent sequence iff at least one summand does. -/
theorem hasNontrivialConvergentSequence_sum_iff :
    HasNontrivialConvergentSequence (A ⊕ B) ↔
      HasNontrivialConvergentSequence A ∨ HasNontrivialConvergentSequence B := by
  rw [← Homeomorph.hasNontrivialConvergentSequence_iff (uliftSumHomeomorph (A := A) (B := B)),
    hasNontrivialConvergentSequence_sum_iff_sameUniv,
    Homeomorph.hasNontrivialConvergentSequence_iff (Homeomorph.ulift (X := A)),
    Homeomorph.hasNontrivialConvergentSequence_iff (Homeomorph.ulift (X := B))]

/-- A disjoint sum contains a copy of `βℕ` iff at least one summand does. -/
theorem containsBetaNat_sum_iff :
    ContainsBetaNat (A ⊕ B) ↔ ContainsBetaNat A ∨ ContainsBetaNat B := by
  rw [← Homeomorph.containsBetaNat_iff (uliftSumHomeomorph (A := A) (B := B)),
    containsBetaNat_sum_iff_sameUniv,
    Homeomorph.containsBetaNat_iff (Homeomorph.ulift (X := A)),
    Homeomorph.containsBetaNat_iff (Homeomorph.ulift (X := B))]

/-- Hereditary paracompactness is preserved and reflected by disjoint sums. -/
theorem hereditarilyParacompactSpace_sum_iff :
    HereditarilyParacompactSpace (A ⊕ B) ↔
      HereditarilyParacompactSpace A ∧ HereditarilyParacompactSpace B := by
  rw [← Homeomorph.hereditarilyParacompactSpace_iff (uliftSumHomeomorph (A := A) (B := B)),
    hereditarilyParacompactSpace_sum_iff_sameUniv,
    Homeomorph.hereditarilyParacompactSpace_iff (Homeomorph.ulift (X := A)),
    Homeomorph.hereditarilyParacompactSpace_iff (Homeomorph.ulift (X := B))]

/-- Hereditary separability is preserved and reflected by disjoint sums. -/
theorem hereditarilySeparableSpace_sum_iff :
    HereditarilySeparableSpace (A ⊕ B) ↔
      HereditarilySeparableSpace A ∧ HereditarilySeparableSpace B := by
  rw [← Homeomorph.hereditarilySeparableSpace_iff (uliftSumHomeomorph (A := A) (B := B)),
    hereditarilySeparableSpace_sum_iff_sameUniv,
    Homeomorph.hereditarilySeparableSpace_iff (Homeomorph.ulift (X := A)),
    Homeomorph.hereditarilySeparableSpace_iff (Homeomorph.ulift (X := B))]

/-- Being an F-space is preserved and reflected by disjoint sums. -/
theorem fSpace_sum_iff :
    FSpace (A ⊕ B) ↔ FSpace A ∧ FSpace B := by
  rw [← Homeomorph.fSpace_iff (uliftSumHomeomorph (A := A) (B := B)),
    fSpace_sum_iff_sameUniv,
    Homeomorph.fSpace_iff (Homeomorph.ulift (X := A)),
    Homeomorph.fSpace_iff (Homeomorph.ulift (X := B))]

/-- Dyadicity is preserved and reflected by disjoint sums. -/
theorem dyadicSpace_sum_iff :
    DyadicSpace (A ⊕ B) ↔ DyadicSpace A ∧ DyadicSpace B := by
  rw [← Homeomorph.dyadicSpace_iff (uliftSumHomeomorph (A := A) (B := B)),
    dyadicSpace_sum_iff_sameUniv,
    Homeomorph.dyadicSpace_iff (Homeomorph.ulift (X := A)),
    Homeomorph.dyadicSpace_iff (Homeomorph.ulift (X := B))]

/-- Eberlein compactness is preserved and reflected by disjoint sums. -/
theorem eberleinCompactSpace_sum_iff :
    EberleinCompactSpace (A ⊕ B) ↔ EberleinCompactSpace A ∧ EberleinCompactSpace B := by
  rw [← Homeomorph.eberleinCompactSpace_iff (uliftSumHomeomorph (A := A) (B := B)),
    eberleinCompactSpace_sum_iff_sameUniv,
    Homeomorph.eberleinCompactSpace_iff (Homeomorph.ulift (X := A)),
    Homeomorph.eberleinCompactSpace_iff (Homeomorph.ulift (X := B))]

/-- Corson compactness is preserved and reflected by disjoint sums. -/
theorem corsonCompactSpace_sum_iff :
    CorsonCompactSpace (A ⊕ B) ↔ CorsonCompactSpace A ∧ CorsonCompactSpace B := by
  rw [← Homeomorph.corsonCompactSpace_iff (uliftSumHomeomorph (A := A) (B := B)),
    corsonCompactSpace_sum_iff_sameUniv,
    Homeomorph.corsonCompactSpace_iff (Homeomorph.ulift (X := A)),
    Homeomorph.corsonCompactSpace_iff (Homeomorph.ulift (X := B))]

omit [TopologicalSpace A] [TopologicalSpace B] in
/-- The product of two spaces of cardinality at most `𝔠` has cardinality at most `𝔠`. -/
theorem cardinalityAtMostContinuum_prod (hA : #A ≤ 𝔠) (hB : #B ≤ 𝔠) :
    #(A × B) ≤ 𝔠 := by
  let _ : TopologicalSpace A := ⊥
  let _ : TopologicalSpace B := ⊥
  rw [← cardinalityAtMostContinuum_iff (uliftProdHomeomorph (A := A) (B := B))]
  exact cardinalityAtMostContinuum_prod_sameUniv
    ((cardinalityAtMostContinuum_iff (Homeomorph.ulift (X := A))).2 hA)
    ((cardinalityAtMostContinuum_iff (Homeomorph.ulift (X := B))).2 hB)

omit [TopologicalSpace A] [TopologicalSpace B] in
/-- For nonempty spaces, `#(A × B) ≤ 𝔠 ↔ #A ≤ 𝔠 ∧ #B ≤ 𝔠`. -/
theorem cardinalityAtMostContinuum_prod_iff [Nonempty A] [Nonempty B] :
    #(A × B) ≤ 𝔠 ↔ #A ≤ 𝔠 ∧ #B ≤ 𝔠 := by
  let _ : TopologicalSpace A := ⊥
  let _ : TopologicalSpace B := ⊥
  rw [← cardinalityAtMostContinuum_iff (uliftProdHomeomorph (A := A) (B := B)),
    cardinalityAtMostContinuum_prod_iff_sameUniv,
    cardinalityAtMostContinuum_iff (Homeomorph.ulift (X := A)),
    cardinalityAtMostContinuum_iff (Homeomorph.ulift (X := B))]

/-- The product of two spaces of weight at most `𝔠` has weight at most `𝔠`. -/
theorem weightAtMostContinuum_prod [WeightAtMostContinuum A] [WeightAtMostContinuum B] :
    WeightAtMostContinuum (A × B) := by
  have : WeightAtMostContinuum (ULift.{v} A) :=
    (Homeomorph.weightAtMostContinuum_iff (Homeomorph.ulift (X := A))).2 inferInstance
  have : WeightAtMostContinuum (ULift.{u} B) :=
    (Homeomorph.weightAtMostContinuum_iff (Homeomorph.ulift (X := B))).2 inferInstance
  exact (Homeomorph.weightAtMostContinuum_iff (uliftProdHomeomorph (A := A) (B := B))).1
    weightAtMostContinuum_prod_sameUniv

/-- For nonempty spaces, `WeightAtMostContinuum (A × B) ↔ WeightAtMostContinuum A ∧
WeightAtMostContinuum B`. -/
theorem weightAtMostContinuum_prod_iff [Nonempty A] [Nonempty B] :
    WeightAtMostContinuum (A × B) ↔ WeightAtMostContinuum A ∧ WeightAtMostContinuum B := by
  rw [← Homeomorph.weightAtMostContinuum_iff (uliftProdHomeomorph (A := A) (B := B)),
    weightAtMostContinuum_prod_iff_sameUniv,
    Homeomorph.weightAtMostContinuum_iff (Homeomorph.ulift (X := A)),
    Homeomorph.weightAtMostContinuum_iff (Homeomorph.ulift (X := B))]

/-- The product of two dyadic spaces is dyadic. -/
theorem dyadicSpace_prod [DyadicSpace A] [DyadicSpace B] : DyadicSpace (A × B) := by
  have : DyadicSpace (ULift.{v} A) :=
    (Homeomorph.dyadicSpace_iff (Homeomorph.ulift (X := A))).2 inferInstance
  have : DyadicSpace (ULift.{u} B) :=
    (Homeomorph.dyadicSpace_iff (Homeomorph.ulift (X := B))).2 inferInstance
  exact (Homeomorph.dyadicSpace_iff (uliftProdHomeomorph (A := A) (B := B))).1
    dyadicSpace_prod_sameUniv

/-- For nonempty spaces, `DyadicSpace (A × B) ↔ DyadicSpace A ∧ DyadicSpace B`. -/
theorem dyadicSpace_prod_iff [Nonempty A] [Nonempty B] :
    DyadicSpace (A × B) ↔ DyadicSpace A ∧ DyadicSpace B := by
  rw [← Homeomorph.dyadicSpace_iff (uliftProdHomeomorph (A := A) (B := B)),
    dyadicSpace_prod_iff_sameUniv,
    Homeomorph.dyadicSpace_iff (Homeomorph.ulift (X := A)),
    Homeomorph.dyadicSpace_iff (Homeomorph.ulift (X := B))]

/-- The product of two Eberlein compacta is Eberlein compact. -/
theorem eberleinCompactSpace_prod [EberleinCompactSpace A] [EberleinCompactSpace B] :
    EberleinCompactSpace (A × B) := by
  have : EberleinCompactSpace (ULift.{v} A) :=
    (Homeomorph.eberleinCompactSpace_iff (Homeomorph.ulift (X := A))).2 inferInstance
  have : EberleinCompactSpace (ULift.{u} B) :=
    (Homeomorph.eberleinCompactSpace_iff (Homeomorph.ulift (X := B))).2 inferInstance
  exact (Homeomorph.eberleinCompactSpace_iff (uliftProdHomeomorph (A := A) (B := B))).1
    eberleinCompactSpace_prod_sameUniv

/-- For nonempty spaces, `EberleinCompactSpace (A × B) ↔ EberleinCompactSpace A ∧
EberleinCompactSpace B`. -/
theorem eberleinCompactSpace_prod_iff [Nonempty A] [Nonempty B] :
    EberleinCompactSpace (A × B) ↔ EberleinCompactSpace A ∧ EberleinCompactSpace B := by
  rw [← Homeomorph.eberleinCompactSpace_iff (uliftProdHomeomorph (A := A) (B := B)),
    eberleinCompactSpace_prod_iff_sameUniv,
    Homeomorph.eberleinCompactSpace_iff (Homeomorph.ulift (X := A)),
    Homeomorph.eberleinCompactSpace_iff (Homeomorph.ulift (X := B))]

/-- The product of two Corson compacta is Corson compact. -/
theorem corsonCompactSpace_prod [CorsonCompactSpace A] [CorsonCompactSpace B] :
    CorsonCompactSpace (A × B) := by
  have : CorsonCompactSpace (ULift.{v} A) :=
    (Homeomorph.corsonCompactSpace_iff (Homeomorph.ulift (X := A))).2 inferInstance
  have : CorsonCompactSpace (ULift.{u} B) :=
    (Homeomorph.corsonCompactSpace_iff (Homeomorph.ulift (X := B))).2 inferInstance
  exact (Homeomorph.corsonCompactSpace_iff (uliftProdHomeomorph (A := A) (B := B))).1
    corsonCompactSpace_prod_sameUniv

/-- For nonempty spaces, `CorsonCompactSpace (A × B) ↔ CorsonCompactSpace A ∧
CorsonCompactSpace B`. -/
theorem corsonCompactSpace_prod_iff [Nonempty A] [Nonempty B] :
    CorsonCompactSpace (A × B) ↔ CorsonCompactSpace A ∧ CorsonCompactSpace B := by
  rw [← Homeomorph.corsonCompactSpace_iff (uliftProdHomeomorph (A := A) (B := B)),
    corsonCompactSpace_prod_iff_sameUniv,
    Homeomorph.corsonCompactSpace_iff (Homeomorph.ulift (X := A)),
    Homeomorph.corsonCompactSpace_iff (Homeomorph.ulift (X := B))]

/-- If `A` contains `βℕ` and `B` is nonempty, then `A × B` contains `βℕ`. -/
theorem containsBetaNat_prod_left [Nonempty B] [ContainsBetaNat A] :
    ContainsBetaNat (A × B) := by
  have : ContainsBetaNat (ULift.{v} A) :=
    (Homeomorph.containsBetaNat_iff (Homeomorph.ulift (X := A))).2 inferInstance
  exact (Homeomorph.containsBetaNat_iff (uliftProdHomeomorph (A := A) (B := B))).1
    containsBetaNat_prod_left_sameUniv

/-- If `B` contains `βℕ` and `A` is nonempty, then `A × B` contains `βℕ`. -/
theorem containsBetaNat_prod_right [Nonempty A] [ContainsBetaNat B] :
    ContainsBetaNat (A × B) := by
  have : ContainsBetaNat (ULift.{u} B) :=
    (Homeomorph.containsBetaNat_iff (Homeomorph.ulift (X := B))).2 inferInstance
  exact (Homeomorph.containsBetaNat_iff (uliftProdHomeomorph (A := A) (B := B))).1
    containsBetaNat_prod_right_sameUniv

/-- For nonempty spaces, `A × B` has a nontrivial convergent sequence iff `A` or `B` does. -/
theorem hasNontrivialConvergentSequence_prod_iff [Nonempty A] [Nonempty B] :
    HasNontrivialConvergentSequence (A × B) ↔
      HasNontrivialConvergentSequence A ∨ HasNontrivialConvergentSequence B := by
  rw [← Homeomorph.hasNontrivialConvergentSequence_iff (uliftProdHomeomorph (A := A) (B := B)),
    hasNontrivialConvergentSequence_prod_iff_sameUniv,
    Homeomorph.hasNontrivialConvergentSequence_iff (Homeomorph.ulift (X := A)),
    Homeomorph.hasNontrivialConvergentSequence_iff (Homeomorph.ulift (X := B))]

end CrossUniverse

end TopologyByExample.CompactHausdorff

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.CompactHausdorffExamples
section _Consolidated_002

/-!
# Evaluations of Compact Hausdorff spaces on the study properties

This file establishes the study properties for the core compact Hausdorff spaces in the library:

* `onePoint_not_hereditarilyParacompact_of_not_paracompact`: transfer showing that a one-point
  compactification of a non-paracompact space is not hereditarily paracompact.
* `unitInterval_linearlyOrderable`, `circle_not_linearlyOrderable`: orderability of `[0, 1]` and
  `S¹`.
* `fort_eberleinCompact`, `fort_hereditarilyParacompact`: one-point compactification of any
  discrete space (in particular `fort-uncountable`).
* `continuumCube_dyadic`, `continuumCube_containsBetaNat`: `[0, 1]^𝔠`.
* `stoneCechRemainder_fSpace`, `stoneCechRemainder_weightAtMostContinuum`: `βℕ \ ℕ`.
* `omegaOnePlusOne_cardinalityAtMostContinuum`,
  `omegaOnePlusOnePlusReverseOmega_cardinalityAtMostContinuum`,
  `omegaOnePlusOnePlusReverseOmega_not_hereditarilyParacompact`,
  `tychonoffPlank_not_countablyTight`.
* `concentricCircles_eberleinCompact`, `concentricCircles_hereditarilyParacompact`,
  `concentricCircles_not_linearlyOrderable`.
* `compactUncountableStar_*` and `uncountablePetalBouquet_*`: Eberlein compactness, cardinality
  `≤ 𝔠`, failure of ccc and first countability, and hereditary paracompactness.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal TopologicalSpace Function OnePoint

namespace TopologyByExample.CompactHausdorff

universe u

/-! ### Helper for `not_countable_real` and `OnePoint` embeddings -/

private theorem not_countable_real : ¬Countable ℝ := fun _ ↦
  Cardinal.aleph0_lt_continuum.not_ge (Cardinal.mk_real ▸ Cardinal.mk_le_aleph0)

/-! ### One-point compactification transfer for hereditary paracompactness -/

/-- If `X` is not paracompact, then its one-point compactification `OnePoint X` is not
hereditarily paracompact (since `X` embeds into `OnePoint X`). -/
theorem onePoint_not_hereditarilyParacompact_of_not_paracompact
    {X : Type u} [TopologicalSpace X] (h : ¬ParacompactSpace X) :
    ¬HereditarilyParacompactSpace (OnePoint X) := fun ⟨hHP⟩ ↦ by
  have : ParacompactSpace (range (OnePoint.some : X → OnePoint X)) := hHP _
  let e : X ≃ₜ (range (OnePoint.some : X → OnePoint X)) :=
    (OnePoint.isOpenEmbedding_coe (X := X)).isEmbedding.toHomeomorph
  exact h ((Homeomorph.paracompactSpace_iff e).2 inferInstance)

/-- Characterization of open sets in `WithTop ℕ` with its order topology. -/
private theorem isOpen_withTopNat_iff (U : Set (WithTop ℕ)) :
    @IsOpen (WithTop ℕ) (Preorder.topology (WithTop ℕ)) U ↔
      (⊤ ∈ U → {n : ℕ | (n : WithTop ℕ) ∉ U}.Finite) := by
  let _ : TopologicalSpace (WithTop ℕ) := Preorder.topology (WithTop ℕ)
  have : OrderTopology (WithTop ℕ) := ⟨rfl⟩
  constructor
  · intro hUo htop
    have hnhds : U ∈ 𝓝 (⊤ : WithTop ℕ) := hUo.mem_nhds htop
    rw [nhds_top_order] at hnhds
    have hbas : (⨅ l ∈ (Iio (⊤ : WithTop ℕ)), 𝓟 (Ioi l)).HasBasis (· ∈ Iio (⊤ : WithTop ℕ)) Ioi :=
      Filter.hasBasis_biInf_principal
        (fun a ha b hb ↦ ⟨max a b, mem_Iio.2 (max_lt (mem_Iio.1 ha) (mem_Iio.1 hb)),
          Ioi_subset_Ioi le_sup_left, Ioi_subset_Ioi le_sup_right⟩)
        ⟨((0 : ℕ) : WithTop ℕ), mem_Iio.2 (WithTop.coe_lt_top 0)⟩
    obtain ⟨a, ha_lt, ha_sub⟩ := hbas.mem_iff.1 hnhds
    rcases a with _ | N
    · exact False.elim (lt_irrefl (⊤ : WithTop ℕ) ha_lt)
    · refine (finite_Iic N).subset fun n hn ↦ ?_
      change n ≤ N
      by_contra hgt
      have hlt : ((N : ℕ) : WithTop ℕ) < (n : WithTop ℕ) :=
        WithTop.coe_lt_coe.2 (lt_of_not_ge hgt)
      exact hn (ha_sub hlt)
  · intro hfin
    rw [isOpen_iff_forall_mem_open]
    intro x hxU
    cases x with
    | top =>
      let F : Set ℕ := {n : ℕ | (n : WithTop ℕ) ∉ U}
      have hFfin : F.Finite := hfin hxU
      let N : ℕ := hFfin.toFinset.sup id
      refine ⟨Ioi (N : WithTop ℕ), ?_, isOpen_Ioi, WithTop.coe_lt_top N⟩
      intro y hy
      cases y with
      | top => exact hxU
      | coe m =>
        have hlt : N < m := WithTop.coe_lt_coe.1 hy
        by_contra hm
        have hle : m ≤ N := Finset.le_sup (f := id) (hFfin.mem_toFinset.2 hm)
        exact not_lt_of_ge hle hlt
    | coe n =>
      cases n with
      | zero =>
        refine ⟨Iio ((1 : ℕ) : WithTop ℕ), ?_, isOpen_Iio, WithTop.coe_lt_coe.2 Nat.zero_lt_one⟩
        intro y hy
        cases y with
        | top => exact False.elim ((WithTop.coe_lt_top 1).not_gt hy)
        | coe m =>
          have hm : m = 0 := Nat.lt_one_iff.1 (WithTop.coe_lt_coe.1 hy)
          subst hm
          exact hxU
      | succ k =>
        refine ⟨Ioo ((k : ℕ) : WithTop ℕ) ((k + 2 : ℕ) : WithTop ℕ), ?_, isOpen_Ioo,
          ⟨WithTop.coe_lt_coe.2 (Nat.lt_succ_self k),
            WithTop.coe_lt_coe.2 (Nat.lt_succ_self (k + 1))⟩⟩
        intro y hy
        cases y with
        | top => exact False.elim ((WithTop.coe_lt_top (k + 2)).not_gt hy.2)
        | coe m =>
          have h1 : k < m := WithTop.coe_lt_coe.1 hy.1
          have h2 : m < k + 2 := WithTop.coe_lt_coe.1 hy.2
          have hm : m = k + 1 := by omega
          subst hm
          exact hxU

/-- The one-point compactification of a countable discrete space is linearly orderable. -/
theorem onePoint_countable_discrete_linearlyOrderable
    {X : Type u} [TopologicalSpace X] [Countable X] [DiscreteTopology X] :
    ∃ o : LinearOrder (OnePoint X), @OrderTopology (OnePoint X) _ o.toPreorder := by
  by_cases hfin : Finite X
  · have : Finite (OnePoint X) := inferInstanceAs (Finite (Option X))
    have : T1Space (OnePoint X) := inferInstance
    exact finite_t1_linearlyOrderable
  · have : Infinite X := not_finite_iff_infinite.1 hfin
    have hcard : #X = #(ULift.{u} ℕ) := by
      rw [Cardinal.mk_uLift, Cardinal.mk_nat, Cardinal.lift_aleph0]
      exact le_antisymm Cardinal.mk_le_aleph0 (Cardinal.aleph0_le_mk X)
    obtain ⟨eU⟩ := Cardinal.eq.1 hcard
    let eX : X ≃ ℕ := eU.trans Equiv.ulift
    let _ : TopologicalSpace (WithTop ℕ) := Preorder.topology (WithTop ℕ)
    have : OrderTopology (WithTop ℕ) := ⟨rfl⟩
    let e : OnePoint X ≃ₜ WithTop ℕ :=
      { toFun := fun z ↦ match z with
          | ∞ => ⊤
          | OnePoint.some x => (eX x : WithTop ℕ)
        invFun := fun w ↦ match w with
          | ⊤ => ∞
          | (n : ℕ) => OnePoint.some (eX.symm n)
        left_inv := fun z ↦ by
          cases z with
          | infty => rfl
          | coe x => simp [eX.symm_apply_apply]
        right_inv := fun w ↦ by
          cases w with
          | top => rfl
          | coe n => simp [eX.apply_symm_apply]
        continuous_toFun := by
          rw [continuous_def]
          intro U hUo
          have hUfin : ⊤ ∈ U → {n : ℕ | (n : WithTop ℕ) ∉ U}.Finite :=
            (isOpen_withTopNat_iff U).1 hUo
          by_cases htop : ⊤ ∈ U
          · rw [OnePoint.isOpen_iff_of_mem (show ∞ ∈ (fun z ↦ match z with
                | ∞ => ⊤ | OnePoint.some x => (eX x : WithTop ℕ)) ⁻¹' U from htop)]
            refine ⟨isClosed_discrete _, ?_⟩
            have hfin' : ((OnePoint.some ⁻¹' (fun z ↦ match z with
                | ∞ => ⊤ | OnePoint.some x => (eX x : WithTop ℕ)) ⁻¹' U)ᶜ : Set X).Finite := by
              have heq : (OnePoint.some ⁻¹' (fun z ↦ match z with
                  | ∞ => ⊤ | OnePoint.some x => (eX x : WithTop ℕ)) ⁻¹' U)ᶜ =
                  eX.symm '' {n : ℕ | (n : WithTop ℕ) ∉ U} := by
                ext x
                simp only [mem_compl_iff, mem_preimage, mem_image, mem_ofPred_eq]
                constructor
                · intro hx; exact ⟨eX x, hx, eX.symm_apply_apply x⟩
                · rintro ⟨n, hn, rfl⟩; simpa [eX.apply_symm_apply] using hn
              rw [heq]
              exact (hUfin htop).image _
            exact hfin'.isCompact
          · rw [OnePoint.isOpen_iff_of_notMem (show ∞ ∉ (fun z ↦ match z with
                | ∞ => ⊤ | OnePoint.some x => (eX x : WithTop ℕ)) ⁻¹' U from htop)]
            exact isOpen_discrete _
        continuous_invFun := by
          rw [continuous_def]
          intro V hVo
          rw [isOpen_withTopNat_iff]
          intro hinf
          have hinf' : ∞ ∈ V := hinf
          have hcomp : IsCompact (OnePoint.some ⁻¹' V)ᶜ :=
            ((OnePoint.isOpen_iff_of_mem hinf').1 hVo).2
          have hfinX : ((OnePoint.some ⁻¹' V)ᶜ : Set X).Finite := hcomp.finite_of_discrete
          have heq : {n : ℕ | (n : WithTop ℕ) ∉ (fun w ↦ match w with
              | ⊤ => ∞ | (n : ℕ) => OnePoint.some (eX.symm n)) ⁻¹' V} =
              eX '' (OnePoint.some ⁻¹' V)ᶜ := by
            ext n
            simp only [mem_ofPred_eq, mem_preimage, mem_image, mem_compl_iff]
            constructor
            · intro hn; exact ⟨eX.symm n, hn, eX.apply_symm_apply n⟩
            · rintro ⟨x, hx, rfl⟩; simpa [eX.symm_apply_apply] using hx
          rw [heq]
          exact hfinX.image _ }
    exact (Homeomorph.linearlyOrderable_iff e).2 ⟨inferInstance, inferInstance⟩

/-! ### Unit interval, Cantor set, and Circle -/

/-- The unit interval `[0, 1]` is linearly orderable. -/
theorem unitInterval_linearlyOrderable :
    ∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder :=
  ⟨inferInstance, inferInstance⟩

/-- If a space contains a connected subspace `C` with at least three points such that `C \ {b}`
is connected for every `b ∈ C`, then the space is not linearly orderable. -/
theorem not_linearlyOrderable_of_connected_no_cutPoint {X : Type u} [TopologicalSpace X]
    {C : Set X} {a b c : X} (haC : a ∈ C) (hbC : b ∈ C) (hcC : c ∈ C)
    (hab : a ≠ b) (hbc : b ≠ c) (hac : a ≠ c)
    (hcut : ∀ p ∈ C, IsPreconnected (C \ {p})) :
    ¬∃ o : LinearOrder X, letI := o; OrderTopology X := by
  rintro ⟨o, hOrd⟩
  let _ : LinearOrder X := o
  have : OrderTopology X := hOrd
  have hmid : ∃ l m r, l ∈ C ∧ m ∈ C ∧ r ∈ C ∧ l < m ∧ m < r := by
    rcases lt_or_gt_of_ne hab with h1 | h1 <;>
    rcases lt_or_gt_of_ne hbc with h2 | h2 <;>
    rcases lt_or_gt_of_ne hac with h3 | h3
    · exact ⟨a, b, c, haC, hbC, hcC, h1, h2⟩
    · exact False.elim (lt_asymm (h1.trans h2) h3)
    · exact ⟨a, c, b, haC, hcC, hbC, h3, h2⟩
    · exact ⟨c, a, b, hcC, haC, hbC, h3, h1⟩
    · exact ⟨b, a, c, hbC, haC, hcC, h1, h3⟩
    · exact ⟨b, c, a, hbC, hcC, haC, h2, h3⟩
    · exact False.elim (lt_asymm (h2.trans h1) h3)
    · exact ⟨c, b, a, hcC, hbC, haC, h2, h1⟩
  obtain ⟨l, m, r, hlC, hmC, hrC, hlm, hmr⟩ := hmid
  have hconn := hcut m hmC
  have hcov : C \ {m} ⊆ Iio m ∪ Ioi m := fun x hx ↦
    lt_or_gt_of_ne (by simpa only [Set.mem_sdiff, mem_singleton_iff] using hx.2)
  have hne1 : ((C \ {m}) ∩ Iio m).Nonempty := ⟨l, ⟨hlC, ne_of_lt hlm⟩, hlm⟩
  have hne2 : ((C \ {m}) ∩ Ioi m).Nonempty := ⟨r, ⟨hrC, ne_of_gt hmr⟩, hmr⟩
  obtain ⟨x, _, hlt, hgt⟩ := hconn (Iio m) (Ioi m) isOpen_Iio isOpen_Ioi hcov hne1 hne2
  exact lt_asymm hlt hgt

/-- Helper: `Circle.exp x = Circle.exp y` implies `∃ k : ℤ, x - y = k * (2 * π)`. -/
private theorem circle_exp_eq_iff (x y : ℝ) :
    Circle.exp x = Circle.exp y ↔ ∃ k : ℤ, x = y + (k : ℝ) * (2 * Real.pi) := by
  constructor
  · intro h
    have h1 : Complex.exp (x * Complex.I) = Complex.exp (y * Complex.I) := congrArg Subtype.val h
    rw [Complex.exp_eq_exp_iff_exists_int] at h1
    obtain ⟨k, hk⟩ := h1
    refine ⟨k, ?_⟩
    have him := congrArg Complex.im hk
    have him' : x = y + (k : ℝ) * (2 * Real.pi) := by
      simpa [Complex.mul_re, Complex.mul_im, Complex.add_im, Complex.ofReal_re, Complex.ofReal_im,
        Complex.I_re, Complex.I_im, Complex.intCast_re, Complex.intCast_im] using him
    exact him'
  · rintro ⟨k, rfl⟩
    apply Subtype.ext
    change Complex.exp (((y + (k : ℝ) * (2 * Real.pi)) : ℝ) * Complex.I) =
      Complex.exp (y * Complex.I)
    rw [Complex.exp_eq_exp_iff_exists_int]
    refine ⟨k, ?_⟩
    push_cast
    ring

/-- Removing any point from `Circle` leaves a connected subspace. -/
private theorem isPreconnected_circle_sdiff_singleton (p : Circle) :
    IsPreconnected ((Set.univ : Set Circle) \ {p}) := by
  obtain ⟨θ, rfl⟩ := Circle.exp_surjective p
  let f : Set.Ioo (θ : ℝ) (θ + 2 * Real.pi) → Circle := fun t ↦ Circle.exp t.val
  have hf_cont : Continuous f := Circle.exp.continuous.comp continuous_subtypeVal
  have hf_range : range f = (Set.univ : Set Circle) \ {Circle.exp θ} := by
    ext z
    constructor
    · rintro ⟨⟨t, ht1, ht2⟩, rfl⟩
      refine ⟨trivial, fun h ↦ ?_⟩
      obtain ⟨k, hk⟩ := (circle_exp_eq_iff t θ).1 h
      have hpos : (0 : ℝ) < (k : ℝ) * (2 * Real.pi) := by linarith
      have hlt : (k : ℝ) * (2 * Real.pi) < 2 * Real.pi := by linarith
      have hk_pos : (0 : ℝ) < (k : ℝ) := by nlinarith [Real.pi_pos]
      have hk_lt : (k : ℝ) < 1 := by nlinarith [Real.pi_pos]
      have hk1 : (0 : ℤ) < k := Int.cast_pos.1 hk_pos
      have hk2 : k < (1 : ℤ) := Int.cast_lt.1 (by simpa using hk_lt)
      omega
    · rintro ⟨_, hne⟩
      obtain ⟨φ, rfl⟩ := Circle.exp_surjective z
      let k : ℤ := Int.floor ((φ - θ) / (2 * Real.pi))
      let t : ℝ := φ - (k : ℝ) * (2 * Real.pi)
      have hpi2 : (0 : ℝ) < 2 * Real.pi := by linarith [Real.pi_pos]
      have hfloor_le : (k : ℝ) ≤ (φ - θ) / (2 * Real.pi) := Int.floor_le _
      have hlt_floor : (φ - θ) / (2 * Real.pi) < (k : ℝ) + 1 := Int.lt_floor_add_one _
      have ht_ge : θ ≤ t := by
        have := (le_div_iff₀ hpi2).1 hfloor_le
        linarith
      have ht_lt : t < θ + 2 * Real.pi := by
        have := (div_lt_iff₀ hpi2).1 hlt_floor
        linarith
      have hexp : Circle.exp t = Circle.exp φ :=
        (circle_exp_eq_iff t φ).2 ⟨-k, by push_cast; ring⟩
      have ht_gt : θ < t := by
        refine lt_of_le_of_ne ht_ge fun heq ↦ hne ?_
        change Circle.exp φ = Circle.exp θ
        rw [← hexp, ← heq]
      exact ⟨⟨t, ht_gt, ht_lt⟩, hexp⟩
  rw [← hf_range]
  have hIoo_conn : IsPreconnected (Set.Ioo (θ : ℝ) (θ + 2 * Real.pi)) := isPreconnected_Ioo
  have : PreconnectedSpace (Set.Ioo (θ : ℝ) (θ + 2 * Real.pi)) :=
    Subtype.preconnectedSpace hIoo_conn
  have hImg := (isPreconnected_univ (α := Set.Ioo (θ : ℝ) (θ + 2 * Real.pi))).image
    f hf_cont.continuousOn
  rw [image_univ] at hImg
  exact hImg

private theorem circle_three_distinct :
    Circle.exp 0 ≠ Circle.exp (2 * Real.pi / 3) ∧
    Circle.exp (2 * Real.pi / 3) ≠ Circle.exp (4 * Real.pi / 3) ∧
    Circle.exp 0 ≠ Circle.exp (4 * Real.pi / 3) := by
  have hne : ∀ a b : ℝ, 0 < b - a → b - a < 2 * Real.pi → Circle.exp a ≠ Circle.exp b := by
    intro a b h1 h2 h
    obtain ⟨k, hk⟩ := (circle_exp_eq_iff a b).1 h
    have hpi : (0 : ℝ) < Real.pi := Real.pi_pos
    have hk1 : (-1 : ℝ) < (k : ℝ) := by nlinarith
    have hk2 : (k : ℝ) < 0 := by nlinarith
    have h1' : (-1 : ℤ) < k := by exact_mod_cast hk1
    have h2' : k < (0 : ℤ) := by exact_mod_cast hk2
    omega
  exact ⟨hne _ _ (by linarith [Real.pi_pos]) (by linarith [Real.pi_pos]),
    hne _ _ (by linarith [Real.pi_pos]) (by linarith [Real.pi_pos]),
    hne _ _ (by linarith [Real.pi_pos]) (by linarith [Real.pi_pos])⟩

/-- The circle `S¹` is not linearly orderable. -/
theorem circle_not_linearlyOrderable :
    ¬∃ o : LinearOrder Circle, letI := o; OrderTopology Circle := by
  obtain ⟨h1, h2, h3⟩ := circle_three_distinct
  exact not_linearlyOrderable_of_connected_no_cutPoint (C := Set.univ)
    trivial trivial trivial h1 h2 h3 (fun p _ ↦ isPreconnected_circle_sdiff_singleton p)

/-! ### Fort spaces (`OnePoint` of any discrete space, including `fort-uncountable`) -/

/-- The one-point compactification of any discrete space is Eberlein compact (embedding into
`c₀(X)` via `some x ↦ e_x`, `∞ ↦ 0`). -/
theorem fort_eberleinCompact {X : Type u} [TopologicalSpace X] [DiscreteTopology X] :
    EberleinCompactSpace (OnePoint X) := by
  classical
  have : CompactSpace (OnePoint X) := inferInstance
  have : T2Space (OnePoint X) := inferInstance
  let e : OnePoint X → (X → ℝ) := fun z x ↦ match z with
    | OnePoint.infty => 0
    | OnePoint.some a => if a = x then 1 else 0
  have he_cont : Continuous e := by
    refine continuous_pi fun x ↦ ?_
    rw [continuous_iff_continuousAt]
    rintro (_ | a)
    · have hopen : IsOpen ({OnePoint.some x}ᶜ : Set (OnePoint X)) :=
        isClosed_singleton.isOpen_compl
      have hinf : (OnePoint.infty : OnePoint X) ∈ ({OnePoint.some x}ᶜ : Set (OnePoint X)) :=
        fun h ↦ OnePoint.coe_ne_infty x h.symm
      have hev : (fun z ↦ e z x) =ᶠ[𝓝 (OnePoint.infty : OnePoint X)] fun _ ↦ (0 : ℝ) := by
        filter_upwards [hopen.mem_nhds hinf] with z hz
        cases z with
        | infty => rfl
        | coe b =>
          have hbx : b ≠ x := fun h ↦ hz (congrArg OnePoint.some h)
          simp only [e, hbx, ite_false]
      exact continuousAt_const.congr hev.symm
    · have hopen : IsOpen ({OnePoint.some a} : Set (OnePoint X)) := by
        have h1 := OnePoint.isOpenEmbedding_coe.isOpenMap ({a} : Set X) (isOpen_discrete {a})
        simpa only [image_singleton] using h1
      have hev : (fun z ↦ e z x) =ᶠ[𝓝 (OnePoint.some a)] fun _ ↦ e (OnePoint.some a) x := by
        filter_upwards [hopen.mem_nhds rfl] with z hz
        rw [mem_singleton_iff.1 hz]
      exact continuousAt_const.congr hev.symm
  have he_inj : Injective e := by
    rintro (_ | a) (_ | b) h
    · rfl
    · have := congrFun h b
      simp only [e, ite_true] at this
      exact False.elim (zero_ne_one this)
    · have := congrFun h a
      simp only [e, ite_true] at this
      exact False.elim (one_ne_zero this)
    · by_contra hne
      have hab : a ≠ b := fun h' ↦ hne (congrArg OnePoint.some h')
      have := congrFun h a
      simp only [e, ite_true, hab.symm, ite_false] at this
      exact one_ne_zero this
  have hc0 : ∀ (z : OnePoint X) (ε : ℝ), 0 < ε → {x | ε ≤ |e z x|}.Finite := by
    rintro (_ | a) ε hε
    · refine finite_empty.subset fun x hx ↦ ?_
      have : ε ≤ |(0 : ℝ)| := hx
      rw [abs_zero] at this
      exact False.elim (not_lt_of_ge this hε)
    · refine (finite_singleton a).subset fun x hx ↦ ?_
      by_contra hne
      have hax : a ≠ x := Ne.symm hne
      have : ε ≤ |(0 : ℝ)| := by simpa only [mem_ofPred_eq, e, hax, ite_false] using hx
      rw [abs_zero] at this
      exact not_lt_of_ge this hε
  exact ⟨⟨inferInstance, inferInstance, X, e,
    (he_cont.isClosedEmbedding he_inj).isEmbedding, hc0⟩⟩

/-- The one-point compactification of any discrete space is hereditarily paracompact: every
subspace is either discrete (if it omits `∞`) or compact (if it contains `∞`). -/
theorem fort_hereditarilyParacompact {X : Type u} [TopologicalSpace X] [DiscreteTopology X] :
    HereditarilyParacompactSpace (OnePoint X) := ⟨fun S ↦ by
  classical
  by_cases hinf : (OnePoint.infty : OnePoint X) ∈ S
  · have hcomp : IsCompact S := by
      rw [isCompact_iff_finite_subcover]
      intro ι U hUo hUcov
      obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hUcov hinf)
      have hfin : (S \ U i₀).Finite := by
        have hKc : IsCompact ((OnePoint.some : X → OnePoint X) ⁻¹' (U i₀)ᶜ) :=
          ((OnePoint.isOpen_iff_of_mem hi₀).1 (hUo i₀)).2
        have hfin_pre : ((OnePoint.some : X → OnePoint X) ⁻¹' (U i₀)ᶜ).Finite :=
          hKc.finite_of_discrete
        refine (hfin_pre.image OnePoint.some).subset ?_
        rintro (_ | a) ⟨_, haU⟩
        · exact False.elim (haU hi₀)
        · exact ⟨a, haU, rfl⟩
      have hcov_rem : ∀ x ∈ S \ U i₀, ∃ i, x ∈ U i := fun x hx ↦ mem_iUnion.1 (hUcov hx.1)
      choose idx hidx using hcov_rem
      let F : Finset ι := insert i₀ (hfin.toFinset.attach.image fun x ↦
        idx x.val (hfin.mem_toFinset.1 x.property))
      refine ⟨F, fun x hxS ↦ ?_⟩
      by_cases hx0 : x ∈ U i₀
      · exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self _ _, hx0⟩
      · have hxm : x ∈ hfin.toFinset := hfin.mem_toFinset.2 ⟨hxS, hx0⟩
        exact mem_iUnion₂.2 ⟨idx x ⟨hxS, hx0⟩,
          Finset.mem_insert_of_mem (Finset.mem_image.2 ⟨⟨x, hxm⟩, Finset.mem_attach _ _, rfl⟩),
          hidx x ⟨hxS, hx0⟩⟩
    have : CompactSpace S := isCompact_iff_compactSpace.1 hcomp
    infer_instance
  · have hdiscS : DiscreteTopology S := by
      rw [discreteTopology_iff_isOpen_singleton]
      rintro ⟨_ | a, haS⟩
      · exact False.elim (hinf haS)
      · rw [isOpen_induced_iff]
        refine ⟨{OnePoint.some a}, ?_, ?_⟩
        · have h1 := OnePoint.isOpenEmbedding_coe.isOpenMap ({a} : Set X) (isOpen_discrete {a})
          simpa only [image_singleton] using h1
        · ext ⟨z, hz⟩
          change z ∈ ({OnePoint.some a} : Set (OnePoint X)) ↔
            (⟨z, hz⟩ : S) ∈ ({⟨OnePoint.some a, haS⟩} : Set S)
          simp only [mem_singleton_iff, Subtype.ext_iff]
    refine paracompactSpace_iff_sets.2 fun U _ hUcov ↦ ?_
    refine ⟨(fun s : S ↦ {s}) '' Set.univ,
      by rintro _ ⟨s, _, rfl⟩; exact isOpen_discrete _,
      by ext s; exact ⟨fun _ ↦ trivial, fun _ ↦ mem_sUnion.2 ⟨{s}, ⟨s, trivial, rfl⟩, rfl⟩⟩,
      fun s ↦ ⟨{s}, (isOpen_discrete _).mem_nhds rfl,
        ((Set.finite_singleton ({s} : Set S)).preimage Subtype.val_injective.injOn).subset
          fun ⟨v, t, _, hvt⟩ ⟨x, hxv, hxs⟩ ↦ by
            have hv' : {t} = v := hvt
            have hxv' : x ∈ v := hxv
            rw [← hv'] at hxv'
            have hts : t = s := (mem_singleton_iff.1 hxv').symm.trans (mem_singleton_iff.1 hxs)
            change v = {s}
            rw [← hv', hts]⟩,
      by
        rintro _ ⟨s, _, rfl⟩
        have hs : s ∈ ⋃₀ U := by rw [hUcov]; trivial
        obtain ⟨u, huU, hsu⟩ := mem_sUnion.1 hs
        exact ⟨u, huU, singleton_subset_iff.2 hsu⟩⟩⟩

/-! ### Continuum cube (`[0, 1]^𝔠`) -/

/-- The continuum cube `[0, 1]^𝔠` is dyadic. -/
theorem continuumCube_dyadic : DyadicSpace ContinuumCube := by
  have hI : DyadicSpace unitInterval := compact_metrizable_dyadic
  obtain ⟨_, _, hdyad⟩ := hI.out
  rcases hdyad with hemp | ⟨ι, g, hg_cont, hg_surj⟩
  · exact False.elim (hemp.false 0)
  let f : ((unitInterval × ι) → Bool) → ContinuumCube := fun h t ↦ g (fun i ↦ h (t, i))
  have hf_cont : Continuous f :=
    continuous_pi fun t ↦ hg_cont.comp (continuous_pi fun i ↦ continuous_apply (t, i))
  have hf_surj : Surjective f := fun φ ↦ by
    choose ψ hψ using fun t : unitInterval ↦ hg_surj (φ t)
    exact ⟨fun p ↦ ψ p.fst p.snd, funext hψ⟩
  exact ⟨⟨inferInstance, inferInstance, Or.inr ⟨unitInterval × ι, f, hf_cont, hf_surj⟩⟩⟩

/-- The continuum cube `[0, 1]^𝔠` contains a copy of `βℕ`. -/
theorem continuumCube_containsBetaNat : ContainsBetaNat ContinuumCube := by
  classical
  have hcard : #(Set ℕ) = #unitInterval := by
    rw [Cardinal.mk_set, Cardinal.mk_nat, Cardinal.two_power_aleph0, mk_unitInterval]
  obtain ⟨eIdx⟩ := Cardinal.eq.1 hcard
  let emb : Ultrafilter ℕ → ContinuumCube :=
    fun u t ↦ if eIdx.symm t ∈ u then (1 : unitInterval) else 0
  have hemb_cont : Continuous emb := by
    refine continuous_pi fun t ↦ ?_
    let S : Set ℕ := eIdx.symm t
    have hclopen : IsClopen {u : Ultrafilter ℕ | S ∈ u} :=
      ⟨ultrafilter_isClosed_basic S, ultrafilter_isOpen_basic S⟩
    rw [continuous_iff_continuousAt]
    intro u
    by_cases hu : S ∈ u
    · have hev : (fun v ↦ emb v t) =ᶠ[𝓝 u] fun _ ↦ (1 : unitInterval) := by
        filter_upwards [hclopen.isOpen.mem_nhds hu] with v hv
        simp only [emb, S, hv, ite_true]
      exact continuousAt_const.congr hev.symm
    · have hev : (fun v ↦ emb v t) =ᶠ[𝓝 u] fun _ ↦ (0 : unitInterval) := by
        filter_upwards [hclopen.isClosed.isOpen_compl.mem_nhds hu] with v hv
        have hv' : eIdx.symm t ∉ v := hv
        simp only [emb, hv', ite_false]
      exact continuousAt_const.congr hev.symm
  have hemb_inj : Injective emb := by
    intro u v huv
    apply Ultrafilter.coe_injective
    ext S
    have hval := congrFun huv (eIdx S)
    simp only [emb, Equiv.symm_apply_apply] at hval
    by_cases hu : S ∈ u <;> by_cases hv : S ∈ v
    · exact iff_of_true hu hv
    · simp only [hu, hv, ite_true, ite_false] at hval
      exact False.elim (one_ne_zero (congrArg Subtype.val hval))
    · simp only [hu, hv, ite_true, ite_false] at hval
      exact False.elim (zero_ne_one (congrArg Subtype.val hval))
    · exact iff_of_false hu hv
  exact ⟨⟨emb, (hemb_cont.isClosedEmbedding hemb_inj).isEmbedding⟩⟩

/-! ### Stone–Čech remainder `βℕ \ ℕ` -/

/-- Every closed subspace of a normal F-space is an F-space (by Tietze extension of `|f| - |g|`). -/
theorem closed_fSpace_of_normal_fSpace {X : Type u} [TopologicalSpace X] [NormalSpace X]
    [FSpace X] {F : Set X} (hFc : IsClosed F) : FSpace F := ⟨fun f g hdisj ↦ by
  let h : C(F, ℝ) := ⟨fun x ↦ |f x| - |g x|, f.continuous.abs.sub g.continuous.abs⟩
  obtain ⟨H, _, hHext⟩ := h.exists_restrict_eq_forall_mem_of_closed (t := Set.univ)
    (fun _ ↦ trivial) ⟨0, trivial⟩ hFc
  let Fext : C(X, ℝ) := ⟨fun x ↦ max (H x) 0, H.continuous.max continuous_const⟩
  let Gext : C(X, ℝ) := ⟨fun x ↦ max (-H x) 0, H.continuous.neg.max continuous_const⟩
  have hdisj_ext : Disjoint {x : X | Fext x ≠ 0} {x : X | Gext x ≠ 0} := by
    rw [disjoint_left]
    intro x hxF hxG
    have hpos : 0 < H x := by
      by_contra hle
      exact hxF (max_eq_right (not_lt.1 hle))
    have hneg : 0 < -H x := by
      by_contra hle
      exact hxG (max_eq_right (not_lt.1 hle))
    linarith
  have hcl_disj := FSpace.out Fext Gext hdisj_ext
  have hsubF : Subtype.val '' {x : F | f x ≠ 0} ⊆ {x : X | Fext x ≠ 0} := by
    rintro _ ⟨x, hfx, rfl⟩
    have hgx : g x = 0 := by
      by_contra hne
      exact (disjoint_left.1 hdisj) hfx hne
    have hHx : H x.val = |f x| := by
      have h1 : H x.val = h x := congrArg (fun φ : C(F, ℝ) ↦ φ x) hHext
      simpa only [h, ContinuousMap.coe_mk, hgx, abs_zero, sub_zero] using h1
    have hpos : 0 < H x.val := by rw [hHx]; exact abs_pos.2 hfx
    change max (H x.val) 0 ≠ 0
    rw [max_eq_left (le_of_lt hpos)]
    exact ne_of_gt hpos
  have hsubG : Subtype.val '' {x : F | g x ≠ 0} ⊆ {x : X | Gext x ≠ 0} := by
    rintro _ ⟨x, hgx, rfl⟩
    have hfx : f x = 0 := by
      by_contra hne
      exact (disjoint_left.1 hdisj) hne hgx
    have hHx : H x.val = -|g x| := by
      have h1 : H x.val = h x := congrArg (fun φ : C(F, ℝ) ↦ φ x) hHext
      simpa only [h, ContinuousMap.coe_mk, hfx, abs_zero, zero_sub] using h1
    have hpos : 0 < -H x.val := by rw [hHx, neg_neg]; exact abs_pos.2 hgx
    change max (-H x.val) 0 ≠ 0
    rw [max_eq_left (le_of_lt hpos)]
    exact ne_of_gt hpos
  rw [disjoint_left]
  intro x hx1 hx2
  have hsubInd : IsInducing (Subtype.val : F → X) := IsInducing.subtypeVal
  have hcl1 := hsubInd.closure_eq_preimage_closure_image (s := {z : F | f z ≠ 0})
  have hcl2 := hsubInd.closure_eq_preimage_closure_image (s := {z : F | g z ≠ 0})
  rw [hcl1] at hx1
  rw [hcl2] at hx2
  have h1 : x.val ∈ closure {y : X | Fext y ≠ 0} := closure_mono hsubF hx1
  have h2 : x.val ∈ closure {y : X | Gext y ≠ 0} := closure_mono hsubG hx2
  exact (disjoint_left.1 hcl_disj) h1 h2⟩

/-- `βℕ \ ℕ` is an F-space (it is a closed subspace of the normal F-space `βℕ`). -/
theorem stoneCechRemainder_fSpace : FSpace StoneCechRemainder := by
  have : ExtremallyDisconnected (Ultrafilter ℕ) := StoneCechNaturals.extremallyDisconnected
  have : FSpace (Ultrafilter ℕ) := extremallyDisconnected_fSpace
  have hopen : IsOpen (range (pure : ℕ → Ultrafilter ℕ)) := by
    rw [isOpen_iff_forall_mem_open]
    rintro _ ⟨n, rfl⟩
    refine ⟨{u : Ultrafilter ℕ | ({n} : Set ℕ) ∈ u}, ?_, ultrafilter_isOpen_basic {n}, ?_⟩
    · intro u hu
      have heq : u = pure n := Ultrafilter.eq_of_le (Filter.le_pure_iff.2 hu)
      exact ⟨n, heq.symm⟩
    · exact mem_singleton n
  exact closed_fSpace_of_normal_fSpace hopen.isClosed_compl

/-- `βℕ \ ℕ` has weight at most `𝔠`. -/
theorem stoneCechRemainder_weightAtMostContinuum : WeightAtMostContinuum StoneCechRemainder := by
  have : SeparableSpace (Ultrafilter ℕ) := StoneCechNaturals.separableSpace
  have hβ : WeightAtMostContinuum (Ultrafilter ℕ) := separable_regular_weightAtMostContinuum
  obtain ⟨B, hB, hBc⟩ := hβ.out
  refine ⟨⟨(fun U ↦ Subtype.val ⁻¹' U) '' B, ?_, Cardinal.mk_image_le.trans hBc⟩⟩
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · rintro _ ⟨U, hUB, rfl⟩
    exact (hB.isOpen hUB).preimage continuous_subtypeVal
  · intro x W hxW hWo
    obtain ⟨V, hVo, rfl⟩ := isOpen_induced_iff.1 hWo
    obtain ⟨U, hUB, hxU, hUV⟩ := hB.isOpen_iff.1 hVo x.val hxW
    exact ⟨Subtype.val ⁻¹' U, ⟨U, hUB, rfl⟩, hxU, preimage_mono hUV⟩

/-! ### Ordinal spaces and Tychonoff plank -/

/-- `|ω₁ + 1| ≤ 𝔠` (in ZFC, `ℵ₁ ≤ 𝔠`). -/
theorem omegaOnePlusOne_cardinalityAtMostContinuum :
    #(OnePoint OmegaOne) ≤ 𝔠 := by
  have hω1 : #OmegaOne = Cardinal.aleph 1 := by
    change Cardinal.mk (Ordinal.omega 1 : Ordinal.{0}).ToType = Cardinal.aleph 1
    rw [Cardinal.mk_toType, Ordinal.card_omega]
  have h1 : #(OnePoint OmegaOne) = Cardinal.aleph 1 + 1 := by
    have heq : OnePoint OmegaOne ≃ Option OmegaOne := Equiv.refl _
    rw [Cardinal.mk_congr heq, Cardinal.mk_option, hω1]
  rw [h1]
  have hle : Cardinal.aleph 1 ≤ 𝔠 := Cardinal.aleph_one_le_continuum
  have h1c : (1 : Cardinal) ≤ 𝔠 :=
    le_of_lt (Cardinal.one_lt_aleph0.trans Cardinal.aleph0_lt_continuum)
  exact (add_le_add hle h1c).trans
    (by rw [Cardinal.add_eq_self (le_of_lt Cardinal.aleph0_lt_continuum)])

/-- `|ω₁ + 1 + ω*| ≤ 𝔠`. -/
theorem omegaOnePlusOnePlusReverseOmega_cardinalityAtMostContinuum :
    #OmegaOnePlusOnePlusReverseOmega ≤ 𝔠 := by
  have hω1 : #(WithTop OmegaOne) ≤ 𝔠 := omegaOnePlusOne_cardinalityAtMostContinuum
  have hnat : #ℕᵒᵈ ≤ 𝔠 := by
    rw [Cardinal.mk_congr OrderDual.ofDual, Cardinal.mk_nat]
    exact le_of_lt Cardinal.aleph0_lt_continuum
  have heq : OmegaOnePlusOnePlusReverseOmega ≃ WithTop OmegaOne ⊕ ℕᵒᵈ := Equiv.refl _
  rw [Cardinal.mk_congr heq]
  exact cardinalityAtMostContinuum_sum_iff.2 ⟨hω1, hnat⟩

/-- `ω₁ + 1 + ω*` is not hereditarily paracompact (it contains `ω₁` as an open subspace). -/
theorem omegaOnePlusOnePlusReverseOmega_not_hereditarilyParacompact :
    ¬HereditarilyParacompactSpace OmegaOnePlusOnePlusReverseOmega := fun ⟨hHP⟩ ↦ by
  classical
  let emb : OmegaOne → OmegaOnePlusOnePlusReverseOmega := fun α ↦
    OmegaOnePlusOnePlusReverseOmega.ofTop (α : WithTop OmegaOne)
  have hemb_inj : Injective emb := fun α β h ↦ by
    have h1 := OmegaOnePlusOnePlusReverseOmega.ofTop_inj.1 h
    exact WithTop.coe_injective h1
  have hcont : Continuous emb := by
    refine continuous_generateFrom_iff.2 ?_
    rintro _ ⟨a, rfl | rfl⟩
    · rcases OmegaOnePlusOnePlusReverseOmega.eq_ofTop_or_eq_ofNat a with ⟨b, rfl⟩ | ⟨n, rfl⟩
      · cases b with
        | top =>
          have : emb ⁻¹' Ioi (OmegaOnePlusOnePlusReverseOmega.ofTop ⊤) = ∅ := by
            ext α
            simp only [emb, mem_preimage, mem_Ioi, OmegaOnePlusOnePlusReverseOmega.ofTop_lt_ofTop,
              not_top_lt, mem_empty_iff_false]
          rw [this]; exact isOpen_empty
        | coe β =>
          have : emb ⁻¹' Ioi (OmegaOnePlusOnePlusReverseOmega.ofTop (β : WithTop OmegaOne)) =
              Ioi β := by
            ext α
            simp only [emb, mem_preimage, mem_Ioi, OmegaOnePlusOnePlusReverseOmega.ofTop_lt_ofTop,
              WithTop.coe_lt_coe]
          rw [this]; exact isOpen_Ioi
      · have : emb ⁻¹' Ioi (OmegaOnePlusOnePlusReverseOmega.ofNat n) = ∅ := by
          ext α
          simp only [emb, mem_preimage, mem_Ioi,
            OmegaOnePlusOnePlusReverseOmega.not_ofNat_lt_ofTop, mem_empty_iff_false]
        rw [this]; exact isOpen_empty
    · rcases OmegaOnePlusOnePlusReverseOmega.eq_ofTop_or_eq_ofNat a with ⟨b, rfl⟩ | ⟨n, rfl⟩
      · cases b with
        | top =>
          have : emb ⁻¹' Iio (OmegaOnePlusOnePlusReverseOmega.ofTop ⊤) = Set.univ := by
            ext α
            simp only [emb, mem_preimage, mem_Iio, OmegaOnePlusOnePlusReverseOmega.ofTop_lt_ofTop,
              WithTop.coe_lt_top, mem_univ]
          rw [this]; exact isOpen_univ
        | coe β =>
          have : emb ⁻¹' Iio (OmegaOnePlusOnePlusReverseOmega.ofTop (β : WithTop OmegaOne)) =
              Iio β := by
            ext α
            simp only [emb, mem_preimage, mem_Iio, OmegaOnePlusOnePlusReverseOmega.ofTop_lt_ofTop,
              WithTop.coe_lt_coe]
          rw [this]; exact isOpen_Iio
      · have : emb ⁻¹' Iio (OmegaOnePlusOnePlusReverseOmega.ofNat n) = Set.univ := by
          ext α
          simp only [emb, mem_preimage, mem_Iio, OmegaOnePlusOnePlusReverseOmega.ofTop_lt_ofNat,
            mem_univ]
        rw [this]; exact isOpen_univ
  have hopen : IsOpenMap emb := by
    intro U hUo
    rw [isOpen_iff_mem_nhds]
    rintro _ ⟨α, hαU, rfl⟩
    have hbas := isTopologicalBasis_of_subbasis
      (OrderTopology.topology_eq_generate_intervals (α := OmegaOne))
    obtain ⟨t, ⟨S, ⟨hSf, hSr⟩, rfl⟩, hαt, htU⟩ := hbas.isOpen_iff.1 hUo α hαU
    let liftRay : Set OmegaOne → Set OmegaOnePlusOnePlusReverseOmega := fun r ↦
      if h : ∃ β, r = Ioi β then Ioi (emb h.choose)
      else if h' : ∃ β, r = Iio β then Iio (emb h'.choose)
      else Set.univ
    let W : Set OmegaOnePlusOnePlusReverseOmega :=
      Iio (OmegaOnePlusOnePlusReverseOmega.ofTop ⊤) ∩ ⋂ r ∈ hSf.toFinset, liftRay r
    have hWo : IsOpen W :=
      isOpen_Iio.inter (isOpen_biInter_finset fun r _ ↦ by
        dsimp only [liftRay]
        split_ifs
        · exact isOpen_Ioi
        · exact isOpen_Iio
        · exact isOpen_univ)
    have hαW : emb α ∈ W := by
      refine ⟨?_, mem_iInter₂.2 fun r hrF ↦ ?_⟩
      · exact OmegaOnePlusOnePlusReverseOmega.ofTop_lt_ofTop.2 (WithTop.coe_lt_top α)
      · have hrS : r ∈ S := hSf.mem_toFinset.1 hrF
        have hαr : α ∈ r := mem_sInter.1 hαt r hrS
        dsimp only [liftRay]
        split_ifs with h1 h2
        · rw [h1.choose_spec] at hαr
          exact OmegaOnePlusOnePlusReverseOmega.ofTop_lt_ofTop.2 (WithTop.coe_lt_coe.2 hαr)
        · rw [h2.choose_spec] at hαr
          exact OmegaOnePlusOnePlusReverseOmega.ofTop_lt_ofTop.2 (WithTop.coe_lt_coe.2 hαr)
        · trivial
    refine Filter.mem_of_superset (hWo.mem_nhds hαW) ?_
    intro x hx
    rcases OmegaOnePlusOnePlusReverseOmega.eq_ofTop_or_eq_ofNat x with ⟨b, rfl⟩ | ⟨n, rfl⟩
    · cases b with
      | top =>
        have hlt : OmegaOnePlusOnePlusReverseOmega.ofTop ⊤ <
            OmegaOnePlusOnePlusReverseOmega.ofTop ⊤ := hx.1
        exact False.elim (lt_irrefl _ hlt)
      | coe γ =>
        refine ⟨γ, htU fun r hrS ↦ ?_, rfl⟩
        have hγ := mem_iInter₂.1 hx.2 r (hSf.mem_toFinset.2 hrS)
        dsimp only [liftRay] at hγ
        split_ifs at hγ with h1 h2
        · have hlt : h1.choose < γ :=
            WithTop.coe_lt_coe.1 (OmegaOnePlusOnePlusReverseOmega.ofTop_lt_ofTop.1 hγ)
          have : γ ∈ Ioi h1.choose := hlt
          rwa [← h1.choose_spec] at this
        · have hlt : γ < h2.choose :=
            WithTop.coe_lt_coe.1 (OmegaOnePlusOnePlusReverseOmega.ofTop_lt_ofTop.1 hγ)
          have : γ ∈ Iio h2.choose := hlt
          rwa [← h2.choose_spec] at this
        · rcases hSr hrS with ⟨β, rfl | rfl⟩
          · exact False.elim (h1 ⟨β, rfl⟩)
          · exact False.elim (h2 ⟨β, rfl⟩)
    · exact False.elim (not_lt_of_ge (le_of_lt (OmegaOnePlusOnePlusReverseOmega.ofTop_lt_ofNat ⊤ n))
        hx.1)
  have hemb : IsEmbedding emb :=
    (Topology.IsOpenEmbedding.of_continuous_injective_isOpenMap hcont hemb_inj hopen).isEmbedding
  have : ParacompactSpace (range emb) := hHP _
  have : ParacompactSpace OmegaOne :=
    (Homeomorph.paracompactSpace_iff hemb.toHomeomorph).2 inferInstance
  have : CountablyCompactSpace OmegaOne := inferInstance
  exact OmegaOne.not_compactSpace compactSpace_of_paracompactSpace_of_countablyCompactSpace

/-- The Tychonoff plank `(ω₁ + 1) × (ω + 1)` does not have countable tightness. -/
theorem tychonoffPlank_not_countablyTight :
    ¬CountablyTightSpace (OnePoint OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := by
  intro ⟨hCT⟩
  let y₀ : Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}) :=
    ⟨0, Ordinal.omega0_pos.trans OrdinalSpace.omega0_lt_omega0_add_one⟩
  let A : Set (OnePoint OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) :=
    (fun α : OmegaOne ↦ (OnePoint.some α, y₀)) '' Set.univ
  have hmem : (OnePoint.infty, y₀) ∈ closure A := by
    rw [mem_closure_iff]
    intro U hUo hU
    obtain ⟨V, W, hVo, hWo, hVinf, hyW, hVW⟩ := isOpen_prod_iff.1 hUo OnePoint.infty y₀ hU
    have hcomp : IsCompact ((OnePoint.some : OmegaOne → OnePoint OmegaOne) ⁻¹' Vᶜ) :=
      ((OnePoint.isOpen_iff_of_mem hVinf).1 hVo).2
    have hne : ((OnePoint.some : OmegaOne → OnePoint OmegaOne) ⁻¹' V).Nonempty := by
      by_contra hemp
      rw [not_nonempty_iff_eq_empty] at hemp
      have huniv : ((OnePoint.some : OmegaOne → OnePoint OmegaOne) ⁻¹' Vᶜ) = Set.univ := by
        ext α
        simp only [mem_preimage, mem_compl_iff, mem_univ, iff_true]
        intro hαV
        exact absurd (show α ∈ (OnePoint.some ⁻¹' V) from hαV) (by rw [hemp]; exact notMem_empty α)
      have : CompactSpace OmegaOne := ⟨huniv ▸ hcomp⟩
      exact OmegaOne.not_compactSpace this
    obtain ⟨α, hαV⟩ := hne
    exact ⟨(OnePoint.some α, y₀), hVW ⟨hαV, hyW⟩, ⟨α, trivial, rfl⟩⟩
  obtain ⟨C, hCsub, hCc, hinfC⟩ := hCT A (OnePoint.infty, y₀) hmem
  let S : Set OmegaOne := {α | (OnePoint.some α, y₀) ∈ C}
  have hSc : S.Countable := hCc.preimage (fun _ _ h ↦ OnePoint.coe_injective (Prod.mk.inj h).1)
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable hSc
  let V : Set (OnePoint OmegaOne) := (OnePoint.some '' Iic β)ᶜ
  have hVo : IsOpen V :=
    ((OmegaOne.isCompact_Iic β).image OnePoint.continuous_coe).isClosed.isOpen_compl
  have hVinf : (OnePoint.infty : OnePoint OmegaOne) ∈ V := by
    rintro ⟨α, _, h⟩; exact OnePoint.coe_ne_infty α h
  obtain ⟨p, hpU, hpC⟩ := mem_closure_iff.1 hinfC (V ×ˢ Set.univ) (hVo.prod isOpen_univ)
    ⟨hVinf, trivial⟩
  obtain ⟨α, _, rfl⟩ := hCsub hpC
  exact hpU.1 ⟨α, hβ hpC, rfl⟩

/-! ### Concentric circles (Alexandroff duplicate of `S¹`) -/

/-- Concentric circles is not linearly orderable (it contains a copy of `S¹`). -/
theorem concentricCircles_not_linearlyOrderable :
    ¬∃ o : LinearOrder ConcentricCircles, letI := o; OrderTopology ConcentricCircles := by
  intro ⟨o, hOrd⟩
  let _ : LinearOrder ConcentricCircles := o
  have : OrderTopology ConcentricCircles := hOrd
  let emb : Circle → ConcentricCircles := AlexandroffDuplicate.inner
  have hemb : IsEmbedding emb :=
    (AlexandroffDuplicate.continuous_inner.isClosedEmbedding fun _ _ h ↦
      AlexandroffDuplicate.inner_inj.1 h).isEmbedding
  let C : Set ConcentricCircles := range emb
  obtain ⟨hc1, hc2, hc3⟩ := circle_three_distinct
  have h1 : emb (Circle.exp 0) ≠ emb (Circle.exp (2 * Real.pi / 3)) :=
    fun h ↦ hc1 (hemb.injective h)
  have h2 : emb (Circle.exp (2 * Real.pi / 3)) ≠ emb (Circle.exp (4 * Real.pi / 3)) :=
    fun h ↦ hc2 (hemb.injective h)
  have h3 : emb (Circle.exp 0) ≠ emb (Circle.exp (4 * Real.pi / 3)) :=
    fun h ↦ hc3 (hemb.injective h)
  refine not_linearlyOrderable_of_connected_no_cutPoint (C := C)
    ⟨_, rfl⟩ ⟨_, rfl⟩ ⟨_, rfl⟩ h1 h2 h3 ?_ ⟨o, hOrd⟩
  rintro _ ⟨p, rfl⟩
  have heq : C \ {emb p} = emb '' ((Set.univ : Set Circle) \ {p}) := by
    ext z
    constructor
    · rintro ⟨⟨q, rfl⟩, hne⟩
      exact ⟨q, ⟨trivial, fun hqp ↦ hne (congrArg emb hqp)⟩, rfl⟩
    · rintro ⟨q, ⟨_, hne⟩, rfl⟩
      exact ⟨⟨q, rfl⟩, fun h ↦ hne (hemb.injective h)⟩
  rw [heq]
  exact (isPreconnected_circle_sdiff_singleton p).image emb hemb.continuous.continuousOn

/-- Concentric circles is Eberlein compact: map `inner p` to `(re p, im p, 0)` and `outer p`
to `(re p, im p, e_p)` in `c₀(Fin 2 ⊕ Circle)`. -/
theorem concentricCircles_eberleinCompact : EberleinCompactSpace ConcentricCircles := by
  classical
  have : CompactSpace ConcentricCircles := ConcentricCircles.compactSpace
  have : T2Space ConcentricCircles := ConcentricCircles.t2Space
  let e : ConcentricCircles → (Fin 2 ⊕ Circle → ℝ) := fun z k ↦ match k with
    | Sum.inl 0 => ((AlexandroffDuplicate.fst z : Circle) : ℂ).re
    | Sum.inl 1 => ((AlexandroffDuplicate.fst z : Circle) : ℂ).im
    | Sum.inr q => if z = AlexandroffDuplicate.outer q then 1 else 0
  have he_cont : Continuous e := by
    refine continuous_pi fun k ↦ ?_
    cases k with
    | inl i =>
      fin_cases i
      · exact Complex.continuous_re.comp (continuous_subtypeVal.comp
          AlexandroffDuplicate.continuous_fst)
      · exact Complex.continuous_im.comp (continuous_subtypeVal.comp
          AlexandroffDuplicate.continuous_fst)
    | inr q =>
      rw [continuous_iff_continuousAt]
      intro z
      by_cases hzq : z = AlexandroffDuplicate.outer q
      · subst hzq
        have hev : (fun w ↦ e w (Sum.inr q)) =ᶠ[𝓝 (AlexandroffDuplicate.outer q)]
            fun _ ↦ (1 : ℝ) := by
          filter_upwards [(AlexandroffDuplicate.isOpen_singleton_outer q).mem_nhds rfl] with w hw
          have hw' : w = AlexandroffDuplicate.outer q := hw
          simp only [e, hw', ite_true]
        exact continuousAt_const.congr hev.symm
      · have hev : (fun w ↦ e w (Sum.inr q)) =ᶠ[𝓝 z] fun _ ↦ (0 : ℝ) := by
          filter_upwards [(AlexandroffDuplicate.isOpen_compl_singleton_outer q).mem_nhds hzq]
            with w hw
          have hw' : w ≠ AlexandroffDuplicate.outer q := hw
          simp only [e, hw', ite_false]
        exact continuousAt_const.congr hev.symm
  have he_inj : Injective e := by
    intro z₁ z₂ h
    have hre : ((AlexandroffDuplicate.fst z₁ : Circle) : ℂ).re =
        ((AlexandroffDuplicate.fst z₂ : Circle) : ℂ).re := congrFun h (Sum.inl 0)
    have him : ((AlexandroffDuplicate.fst z₁ : Circle) : ℂ).im =
        ((AlexandroffDuplicate.fst z₂ : Circle) : ℂ).im := congrFun h (Sum.inl 1)
    have hfst : AlexandroffDuplicate.fst z₁ = AlexandroffDuplicate.fst z₂ :=
      Subtype.ext (Complex.ext hre him)
    revert h hfst
    refine AlexandroffDuplicate.induction (fun p₁ ↦ ?_) (fun p₁ ↦ ?_) z₁
    · refine AlexandroffDuplicate.induction (fun p₂ h hfst ↦ ?_) (fun p₂ h hfst ↦ ?_) z₂
      · exact congrArg AlexandroffDuplicate.inner hfst
      · have hp : p₁ = p₂ := hfst
        subst hp
        have hq := congrFun h (Sum.inr p₁)
        have h1 : e (AlexandroffDuplicate.inner p₁) (Sum.inr p₁) = 0 := by
          simp only [e, AlexandroffDuplicate.inner_ne_outer, ite_false]
        have h2 : e (AlexandroffDuplicate.outer p₁) (Sum.inr p₁) = 1 := by
          simp only [e, ite_true]
        rw [h1, h2] at hq
        exact False.elim (zero_ne_one hq)
    · refine AlexandroffDuplicate.induction (fun p₂ h hfst ↦ ?_) (fun p₂ h hfst ↦ ?_) z₂
      · have hp : p₁ = p₂ := hfst
        subst hp
        have hq := congrFun h (Sum.inr p₁)
        have h1 : e (AlexandroffDuplicate.outer p₁) (Sum.inr p₁) = 1 := by
          simp only [e, ite_true]
        have h2 : e (AlexandroffDuplicate.inner p₁) (Sum.inr p₁) = 0 := by
          simp only [e, AlexandroffDuplicate.inner_ne_outer, ite_false]
        rw [h1, h2] at hq
        exact False.elim (one_ne_zero hq)
      · exact congrArg AlexandroffDuplicate.outer hfst
  have hc0 : ∀ (z : ConcentricCircles) (ε : ℝ), 0 < ε → {k | ε ≤ |e z k|}.Finite := by
    intro z ε hε
    let F : Set (Fin 2 ⊕ Circle) := {Sum.inl 0, Sum.inl 1, Sum.inr (AlexandroffDuplicate.fst z)}
    have hFf : F.Finite := ((finite_singleton _).insert _).insert _
    refine hFf.subset ?_
    rintro (i | q) hk
    · fin_cases i
      · exact Or.inl rfl
      · exact Or.inr (Or.inl rfl)
    · by_contra hnot
      have hne : z ≠ AlexandroffDuplicate.outer q := fun heq ↦
        hnot (Or.inr (Or.inr (by rw [heq]; rfl)))
      have : ε ≤ |(0 : ℝ)| := by simpa only [mem_ofPred_eq, e, hne, ite_false] using hk
      rw [abs_zero] at this
      exact not_lt_of_ge this hε
  exact ⟨⟨inferInstance, inferInstance, Fin 2 ⊕ Circle, e,
    (he_cont.isClosedEmbedding he_inj).isEmbedding, hc0⟩⟩

/-- Concentric circles is hereditarily paracompact (via Michael's σ-locally finite criterion). -/
theorem concentricCircles_hereditarilyParacompact :
    HereditarilyParacompactSpace ConcentricCircles := ⟨fun S ↦ by
  classical
  have : CompactSpace ConcentricCircles := ConcentricCircles.compactSpace
  have : T2Space ConcentricCircles := ConcentricCircles.t2Space
  have : RegularSpace S := inferInstance
  refine paracompactSpace_of_sigma_locallyFinite fun U hUo hUcov ↦ ?_
  let innerS : Set S := {s : S | ∃ p : Circle, s.val = AlexandroffDuplicate.inner p}
  have hemb_inner : IsEmbedding (AlexandroffDuplicate.inner : Circle → ConcentricCircles) :=
    (AlexandroffDuplicate.continuous_inner.isClosedEmbedding fun _ _ h ↦
      AlexandroffDuplicate.inner_inj.1 h).isEmbedding
  have hinner_emb : IsEmbedding (fun s : innerS ↦ AlexandroffDuplicate.fst s.val.val) := by
    have heq : (AlexandroffDuplicate.inner : Circle → ConcentricCircles) ∘
        (fun s : innerS ↦ AlexandroffDuplicate.fst s.val.val) =
        (Subtype.val : S → ConcentricCircles) ∘ (Subtype.val : innerS → S) := by
      funext ⟨s, p, hp⟩
      change AlexandroffDuplicate.inner (AlexandroffDuplicate.fst s.val) = s.val
      rw [hp]
      rfl
    have hcomp : IsEmbedding ((AlexandroffDuplicate.inner : Circle → ConcentricCircles) ∘
        (fun s : innerS ↦ AlexandroffDuplicate.fst s.val.val)) := by
      rw [heq]
      exact IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal
    exact hemb_inner.of_comp_iff.1 hcomp
  have : SecondCountableTopology innerS := hinner_emb.isInducing.secondCountableTopology
  have : LindelofSpace innerS := inferInstance
  have hinner_lin : IsLindelof innerS := isLindelof_iff_lindelofSpace.2 inferInstance
  obtain ⟨Usub, hUsub_sub, hUsub_c, hUsub_cov⟩ :=
    hinner_lin.elim_countable_subcover_image (c := id) hUo (by
      simpa only [id_eq, ← sUnion_eq_biUnion, hUcov] using subset_univ innerS)
  have hUsub_cov' : innerS ⊆ ⋃₀ Usub := by
    simpa only [id_eq, ← sUnion_eq_biUnion] using hUsub_cov
  let covered : Set S := ⋃₀ Usub
  let outRem : Set S := {s : S | s ∉ covered}
  have hout_iso : ∀ s ∈ outRem, IsOpen ({s} : Set S) := by
    rintro ⟨z, hzS⟩ hs
    revert hzS hs
    refine AlexandroffDuplicate.induction (fun p hzS hs ↦ ?_) (fun p hzS hs ↦ ?_) z
    · exact False.elim (hs (hUsub_cov' ⟨p, rfl⟩))
    · rw [isOpen_induced_iff]
      refine ⟨{AlexandroffDuplicate.outer p}, AlexandroffDuplicate.isOpen_singleton_outer p, ?_⟩
      ext ⟨w, hwS⟩
      change w ∈ ({AlexandroffDuplicate.outer p} : Set ConcentricCircles) ↔
        (⟨w, hwS⟩ : S) ∈ ({⟨AlexandroffDuplicate.outer p, hzS⟩} : Set S)
      simp only [mem_singleton_iff, Subtype.ext_iff]
  let V : ℕ → Set (Set S) := fun n ↦ match n with
    | 0 => (fun s : S ↦ {s}) '' outRem
    | k + 1 =>
      if h : Usub.Nonempty then {((hUsub_c.exists_surjective h).choose k).val} else ∅
  refine ⟨V, ?_, ?_, ?_, ?_⟩
  · intro n W hW
    cases n with
    | zero =>
      obtain ⟨s, hs, rfl⟩ := hW
      exact hout_iso s hs
    | succ k =>
      by_cases h : Usub.Nonempty
      · simp only [V, h, dite_true, mem_singleton_iff] at hW
        rw [hW]
        exact hUo _ (hUsub_sub ((hUsub_c.exists_surjective h).choose k).property)
      · simp only [V, h, dite_false, mem_empty_iff_false] at hW
  · ext s
    simp only [mem_iUnion, mem_sUnion, mem_univ, iff_true]
    by_cases hs : s ∈ covered
    · obtain ⟨u, huUsub, hsu⟩ := mem_sUnion.1 hs
      have hne : Usub.Nonempty := ⟨u, huUsub⟩
      obtain ⟨k, hk⟩ := (hUsub_c.exists_surjective hne).choose_spec ⟨u, huUsub⟩
      refine ⟨k + 1, u, ?_, hsu⟩
      have hkeq : ((hUsub_c.exists_surjective hne).choose k).val = u := congrArg Subtype.val hk
      simp only [V, hne, dite_true, mem_singleton_iff, hkeq]
    · exact ⟨0, {s}, ⟨s, hs, rfl⟩, rfl⟩
  · intro n s
    cases n with
    | zero =>
      by_cases hs : s ∈ covered
      · obtain ⟨u, huUsub, hsu⟩ := mem_sUnion.1 hs
        refine ⟨u, (hUo u (hUsub_sub huUsub)).mem_nhds hsu, finite_empty.subset ?_⟩
        rintro ⟨W, t, ht, rfl⟩ ⟨x, hxt, hxu⟩
        rw [mem_singleton_iff.1 hxt] at hxu
        exact ht (mem_sUnion.2 ⟨u, huUsub, hxu⟩)
      · refine ⟨{s}, (hout_iso s hs).mem_nhds rfl, ?_⟩
        have hsub : {v : V 0 | (v.val ∩ {s}).Nonempty} ⊆
            {v : V 0 | v.val = {s}} := by
          rintro ⟨W, t, _, rfl⟩ ⟨x, hxt, hxs⟩
          change ({t} : Set S) = {s}
          rw [mem_singleton_iff.1 hxt] at hxs
          rw [mem_singleton_iff.1 hxs]
        refine Set.Finite.subset ?_ hsub
        exact (Set.finite_singleton ({s} : Set S)).preimage Subtype.val_injective.injOn
    | succ k =>
      refine ⟨Set.univ, Filter.univ_mem, ?_⟩
      by_cases h : Usub.Nonempty
      · refine ((Set.finite_singleton
            (((hUsub_c.exists_surjective h).choose k).val)).preimage
            Subtype.val_injective.injOn).subset fun v _ ↦ by
            have hv := v.property
            change v.val = ((hUsub_c.exists_surjective h).choose k).val
            simpa only [V, h, dite_true, mem_singleton_iff] using hv
      · exact finite_empty.subset fun v _ ↦ by
          have hv := v.property
          simp only [V, h, dite_false, mem_empty_iff_false] at hv
  · intro n W hW
    cases n with
    | zero =>
      obtain ⟨s, _, rfl⟩ := hW
      have hs : s ∈ ⋃₀ U := by rw [hUcov]; trivial
      obtain ⟨u, huU, hsu⟩ := mem_sUnion.1 hs
      exact ⟨u, huU, singleton_subset_iff.2 hsu⟩
    | succ k =>
      by_cases h : Usub.Nonempty
      · simp only [V, h, dite_true, mem_singleton_iff] at hW
        rw [hW]
        exact ⟨_, hUsub_sub ((hUsub_c.exists_surjective h).choose k).property, Subset.rfl⟩
      · simp only [V, h, dite_false, mem_empty_iff_false] at hW⟩

/-! ### Compact uncountable star & uncountable petal bouquet -/

/-- The compact uncountable star is Eberlein compact (`some (r, t) ↦ (1 - t) · e_r`, `∞ ↦ 0`). -/
theorem compactUncountableStar_eberleinCompact :
    EberleinCompactSpace CompactUncountableStar := by
  classical
  have hdisc : DiscreteTopology (WithTopology ℝ ⊥) := ⟨rfl⟩
  have : CompactSpace CompactUncountableStar := CompactUncountableStar.compactSpace
  have : T2Space CompactUncountableStar := CompactUncountableStar.t2Space
  let toR : WithTopology ℝ ⊥ ≃ ℝ := WithTopology.equiv ℝ ⊥
  let e : CompactUncountableStar → (ℝ → ℝ) := fun z γ ↦ match z with
    | OnePoint.infty => 0
    | OnePoint.some ⟨r, t⟩ => if toR r = γ then 1 - t.val else 0
  have he_cont : Continuous e := by
    refine continuous_pi fun γ ↦ ?_
    rw [continuous_iff_continuousAt]
    rintro (_ | ⟨r, t⟩)
    · change Tendsto (fun z ↦ e z γ) (𝓝 OnePoint.infty) (𝓝 (e OnePoint.infty γ))
      rw [tendsto_nhds]
      intro U hUo h0U
      obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hUo 0 h0U
      let J : Set (Set.Ico (0 : ℝ) 1) := {b | b.val ≤ 1 - ε / 2}
      have hJc : IsCompact J := by
        have hsub : Subtype.val '' J = Set.Icc 0 (1 - ε / 2) := by
          ext x
          simp only [J, mem_image, mem_ofPred_eq, mem_Icc, Subtype.exists, mem_Ico]
          constructor
          · rintro ⟨a, ⟨ha0, _⟩, ha1, rfl⟩; exact ⟨ha0, ha1⟩
          · rintro ⟨hx0, hx1⟩; exact ⟨x, ⟨hx0, by linarith⟩, hx1, rfl⟩
        rw [IsInducing.subtypeVal.isCompact_iff, hsub]
        exact isCompact_Icc
      let K : Set UncountableHalfOpenIntervals := ({toR.symm γ} : Set (WithTopology ℝ ⊥)) ×ˢ J
      have hKc : IsCompact K := isCompact_singleton.prod hJc
      let W : Set CompactUncountableStar := (OnePoint.some '' K)ᶜ
      have hWo : IsOpen W := (hKc.image OnePoint.continuous_coe).isClosed.isOpen_compl
      have hWinf : (OnePoint.infty : CompactUncountableStar) ∈ W := by
        rintro ⟨p, _, h⟩; exact OnePoint.coe_ne_infty p h
      refine Filter.mem_of_superset (hWo.mem_nhds hWinf) ?_
      rintro (_ | ⟨a, b⟩) hw
      · exact h0U
      · by_cases hαγ : toR a = γ
        · have ha_eq : a = toR.symm γ := by rw [← hαγ, Equiv.symm_apply_apply]
          have hgt : 1 - ε / 2 < b.val := by
            by_contra hle
            exact hw ⟨(a, b), ⟨ha_eq, not_lt.1 hle⟩, rfl⟩
          have hval : e (OnePoint.some (a, b)) γ = 1 - b.val := by
            simp only [e, hαγ, ite_true]
          change e (OnePoint.some (a, b)) γ ∈ U
          rw [hval]
          refine hball ?_
          rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_of_pos (by linarith [b.property.2])]
          linarith
        · have hval : e (OnePoint.some (a, b)) γ = 0 := by
            simp only [e, hαγ, ite_false]
          change e (OnePoint.some (a, b)) γ ∈ U
          rw [hval]
          exact h0U
    · have hcomp : ContinuousAt (fun p : UncountableHalfOpenIntervals ↦ e (OnePoint.some p) γ)
          (r, t) := by
        have hopenP : IsOpen (({r} : Set (WithTopology ℝ ⊥)) ×ˢ
            (Set.univ : Set (Set.Ico (0 : ℝ) 1))) :=
          (isOpen_discrete {r}).prod isOpen_univ
        have hev : (fun p : UncountableHalfOpenIntervals ↦ e (OnePoint.some p) γ) =ᶠ[𝓝 (r, t)]
            fun p ↦ if toR r = γ then 1 - p.snd.val else 0 := by
          filter_upwards [hopenP.mem_nhds ⟨rfl, trivial⟩] with ⟨a, b⟩ ⟨har, _⟩
          have ha : a = r := har
          rw [ha]
        refine ContinuousAt.congr ?_ hev.symm
        by_cases hrg : toR r = γ
        · simp only [hrg, ite_true]
          exact (continuous_const.sub (continuous_subtypeVal.comp continuous_snd)).continuousAt
        · simp only [hrg, ite_false]
          exact continuousAt_const
      exact (OnePoint.isOpenEmbedding_coe.continuousAt_iff (x := (r, t))).1 hcomp
  have he_inj : Injective e := by
    rintro (_ | ⟨r₁, t₁⟩) (_ | ⟨r₂, t₂⟩) h
    · rfl
    · have h0 := congrFun h (toR r₂)
      simp only [e, ite_true] at h0
      linarith [t₂.property.2]
    · have h0 := congrFun h (toR r₁)
      simp only [e, ite_true] at h0
      linarith [t₁.property.2]
    · have h1 := congrFun h (toR r₁)
      simp only [e, ite_true] at h1
      have hr : toR r₁ = toR r₂ := by
        by_contra hne
        simp only [Ne.symm hne, ite_false] at h1
        linarith [t₁.property.2]
      have hr' : r₁ = r₂ := toR.injective hr
      have ht : t₁ = t₂ := by
        simp only [hr.symm, ite_true] at h1
        exact Subtype.ext (by linarith)
      rw [hr', ht]
  have hc0 : ∀ (z : CompactUncountableStar) (ε : ℝ), 0 < ε → {γ | ε ≤ |e z γ|}.Finite := by
    rintro (_ | ⟨r, t⟩) ε hε
    · refine finite_empty.subset fun γ hγ ↦ ?_
      have : ε ≤ |(0 : ℝ)| := hγ
      rw [abs_zero] at this
      exact False.elim (not_lt_of_ge this hε)
    · refine (finite_singleton (toR r)).subset fun γ hγ ↦ ?_
      by_contra hne
      have : ε ≤ |(0 : ℝ)| := by
        simpa only [mem_ofPred_eq, e, Ne.symm hne, ite_false] using hγ
      rw [abs_zero] at this
      exact not_lt_of_ge this hε
  exact ⟨⟨inferInstance, inferInstance, ℝ, e,
    (he_cont.isClosedEmbedding he_inj).isEmbedding, hc0⟩⟩

/-- The compact uncountable star has cardinality at most `𝔠`. -/
theorem compactUncountableStar_cardinalityAtMostContinuum :
    #CompactUncountableStar ≤ 𝔠 := by
  have h1 : #(WithTopology ℝ ⊥) ≤ 𝔠 := by
    rw [Cardinal.mk_congr (WithTopology.equiv ℝ ⊥), Cardinal.mk_real]
  have h2 : #(Set.Ico (0 : ℝ) 1) ≤ 𝔠 :=
    (Cardinal.mk_le_of_injective Subtype.val_injective).trans (by rw [Cardinal.mk_real])
  have hprod : #UncountableHalfOpenIntervals ≤ 𝔠 :=
    cardinalityAtMostContinuum_prod h1 h2
  have heq : CompactUncountableStar ≃ Option UncountableHalfOpenIntervals := Equiv.refl _
  rw [Cardinal.mk_congr heq, Cardinal.mk_option]
  have h1c : (1 : Cardinal) ≤ 𝔠 :=
    le_of_lt (Cardinal.one_lt_aleph0.trans Cardinal.aleph0_lt_continuum)
  exact (add_le_add hprod h1c).trans
    (by rw [Cardinal.add_eq_self (le_of_lt Cardinal.aleph0_lt_continuum)])

/-- The compact uncountable star does not satisfy the countable chain condition. -/
theorem compactUncountableStar_not_ccc :
    ¬∀ S : Set (Set CompactUncountableStar),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := fun hccc ↦ by
  have hdisc : DiscreteTopology (WithTopology ℝ ⊥) := ⟨rfl⟩
  let toR : WithTopology ℝ ⊥ ≃ ℝ := WithTopology.equiv ℝ ⊥
  let U : ℝ → Set CompactUncountableStar := fun r ↦
    OnePoint.some '' (({toR.symm r} : Set (WithTopology ℝ ⊥)) ×ˢ Set.univ)
  have hU_inj : Injective U := by
    intro r₁ r₂ h
    have hmem : OnePoint.some (toR.symm r₁, ⟨0, left_mem_Ico.2 zero_lt_one⟩) ∈ U r₂ := by
      rw [← h]
      exact ⟨(toR.symm r₁, ⟨0, left_mem_Ico.2 zero_lt_one⟩), ⟨rfl, trivial⟩, rfl⟩
    obtain ⟨⟨a, _⟩, ⟨ha, _⟩, heq⟩ := hmem
    have h1 : a = toR.symm r₁ := (Prod.mk.inj (OnePoint.coe_injective heq)).1
    exact toR.symm.injective (h1.symm.trans ha)
  have hS_c : (range U).Countable := by
    refine hccc (range U) ?_ ?_
    · rintro _ ⟨r, rfl⟩
      refine ⟨OnePoint.isOpenEmbedding_coe.isOpenMap _ ((isOpen_discrete {toR.symm r}).prod
        isOpen_univ),
        ⟨OnePoint.some (toR.symm r, ⟨0, left_mem_Ico.2 zero_lt_one⟩),
          ⟨(toR.symm r, ⟨0, left_mem_Ico.2 zero_lt_one⟩), ⟨rfl, trivial⟩, rfl⟩⟩⟩
    · rintro _ ⟨r₁, rfl⟩ _ ⟨r₂, rfl⟩ hne
      rw [Function.onFun, id_eq, id_eq, disjoint_left]
      rintro _ ⟨⟨a, _⟩, ⟨ha, _⟩, rfl⟩ ⟨⟨c, _⟩, ⟨hc, _⟩, heq⟩
      have hac : c = a := (Prod.mk.inj (OnePoint.coe_injective heq)).1
      exact hne (congrArg U (toR.symm.injective (ha.symm.trans (hac.symm.trans hc))))
  have hU_univ : (Set.univ : Set ℝ).Countable := by
    simpa only [preimage_range] using hS_c.preimage hU_inj
  exact not_countable_real (Set.countable_univ_iff.1 hU_univ)

/-- The compact uncountable star is not first countable (at `∞`). -/
theorem compactUncountableStar_not_firstCountable :
    ¬FirstCountableTopology CompactUncountableStar := fun _ ↦ by
  have hdisc : DiscreteTopology (WithTopology ℝ ⊥) := ⟨rfl⟩
  let toR : WithTopology ℝ ⊥ ≃ ℝ := WithTopology.equiv ℝ ⊥
  obtain ⟨S, hS_bas, _⟩ := Filter.exists_antitone_basis
    (𝓝 (OnePoint.infty : CompactUncountableStar))
  have hfin : ∀ n : ℕ, ∃ F : Finset ℝ,
      ∀ r : ℝ, r ∉ F →
        OnePoint.some (toR.symm r, ⟨0, left_mem_Ico.2 zero_lt_one⟩) ∈ S n := by
    intro n
    obtain ⟨U, hUS, hUo, hinfU⟩ := mem_nhds_iff.1 (hS_bas.mem_of_mem (i := n) trivial)
    have hKc : IsCompact
        ((OnePoint.some : UncountableHalfOpenIntervals → CompactUncountableStar) ⁻¹' Uᶜ) :=
      ((OnePoint.isOpen_iff_of_mem hinfU).1 hUo).2
    have hfin_set : (toR '' (Prod.fst '' ((OnePoint.some : UncountableHalfOpenIntervals →
        CompactUncountableStar) ⁻¹' Uᶜ))).Finite :=
      ((hKc.image continuous_fst).finite_of_discrete).image toR
    refine ⟨hfin_set.toFinset, fun r hr ↦ hUS ?_⟩
    by_contra hnot
    refine hr (hfin_set.mem_toFinset.2 ⟨toR.symm r,
      ⟨(toR.symm r, ⟨0, left_mem_Ico.2 zero_lt_one⟩), hnot, rfl⟩, Equiv.apply_symm_apply _ _⟩)
  choose F hF using hfin
  have hUc : (⋃ n : ℕ, (F n : Set ℝ)).Countable :=
    countable_iUnion fun n ↦ (F n).countable_toSet
  have hne : ((⋃ n : ℕ, (F n : Set ℝ))ᶜ).Nonempty := by
    by_contra hemp
    rw [not_nonempty_iff_eq_empty, compl_empty_iff] at hemp
    exact not_countable_real (Set.countable_univ_iff.1 (hemp ▸ hUc))
  obtain ⟨r, hr⟩ := hne
  let p : UncountableHalfOpenIntervals := (toR.symm r, ⟨0, left_mem_Ico.2 zero_lt_one⟩)
  let W : Set CompactUncountableStar := ({OnePoint.some p})ᶜ
  have hWo : IsOpen W := isClosed_singleton.isOpen_compl
  have hWinf : (OnePoint.infty : CompactUncountableStar) ∈ W := fun h ↦
    OnePoint.coe_ne_infty p h.symm
  obtain ⟨n, _, hnW⟩ := hS_bas.mem_iff.1 (hWo.mem_nhds hWinf)
  have hrFn : r ∉ F n := fun h ↦ hr (mem_iUnion.2 ⟨n, h⟩)
  exact hnW (hF n r hrFn) rfl

/-- The compact uncountable star is hereditarily paracompact. -/
theorem compactUncountableStar_hereditarilyParacompact :
    HereditarilyParacompactSpace CompactUncountableStar := ⟨fun S ↦ by
  classical
  have hdisc : DiscreteTopology (WithTopology ℝ ⊥) := ⟨rfl⟩
  have : CompactSpace CompactUncountableStar := CompactUncountableStar.compactSpace
  have : T2Space CompactUncountableStar := CompactUncountableStar.t2Space
  have : RegularSpace S := inferInstance
  refine paracompactSpace_of_sigma_locallyFinite fun U hUo hUcov ↦ ?_
  by_cases hinf : (OnePoint.infty : CompactUncountableStar) ∈ S
  · have hmem_inf : (⟨OnePoint.infty, hinf⟩ : S) ∈ ⋃₀ U := by rw [hUcov]; trivial
    obtain ⟨u₀, hu₀U, hinf_u₀⟩ := mem_sUnion.1 hmem_inf
    obtain ⟨W, hWo, hWeq⟩ := isOpen_induced_iff.1 (hUo u₀ hu₀U)
    have hinfW : (OnePoint.infty : CompactUncountableStar) ∈ W := by
      have : (⟨OnePoint.infty, hinf⟩ : S) ∈ Subtype.val ⁻¹' W := hWeq.symm ▸ hinf_u₀
      exact this
    have hKc : IsCompact (OnePoint.some ⁻¹' Wᶜ : Set UncountableHalfOpenIntervals) :=
      ((OnePoint.isOpen_iff_of_mem hinfW).1 hWo).2
    have hF_fin : (Prod.fst '' (OnePoint.some ⁻¹' Wᶜ : Set UncountableHalfOpenIntervals)).Finite :=
      (hKc.image continuous_fst).finite_of_discrete
    let F : Finset (WithTopology ℝ ⊥) := hF_fin.toFinset
    let R : Set S := {s : S | ∃ r ∈ F, ∃ t : Set.Ico (0 : ℝ) 1, s.val = OnePoint.some (r, t)}
    have hrem_sub : u₀ᶜ ⊆ R := by
      rintro ⟨_ | ⟨r, t⟩, hs⟩ hnot
      · exact False.elim (hnot hinf_u₀)
      · have hnotW : OnePoint.some (r, t) ∉ W := fun hW ↦ hnot (by
          change (⟨OnePoint.some (r, t), hs⟩ : S) ∈ u₀
          rw [← hWeq]; exact hW)
        exact ⟨r, hF_fin.mem_toFinset.2 ⟨(r, t), hnotW, rfl⟩, t, rfl⟩
    let proj : R → (F × Set.Ico (0 : ℝ) 1) := fun x ↦
      ⟨⟨x.property.choose, x.property.choose_spec.1⟩, x.property.choose_spec.2.choose⟩
    have hproj_emb : IsEmbedding proj := by
      let back : (F × Set.Ico (0 : ℝ) 1) → CompactUncountableStar :=
        fun p ↦ OnePoint.some (p.fst.val, p.snd)
      have hback : back ∘ proj = fun x : R ↦ x.val.val := by
        funext x; exact x.property.choose_spec.2.choose_spec.symm
      have hemb_back : IsEmbedding back :=
        OnePoint.isOpenEmbedding_coe.isEmbedding.comp
          (IsEmbedding.subtypeVal.prodMap IsEmbedding.id)
      have hcomp_emb : IsEmbedding (back ∘ proj) := by
        rw [hback]; exact IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal
      exact hemb_back.of_comp_iff.1 hcomp_emb
    have : SecondCountableTopology R := hproj_emb.isInducing.secondCountableTopology
    have : LindelofSpace R := inferInstance
    have hR_lin : IsLindelof R := isLindelof_iff_lindelofSpace.2 inferInstance
    obtain ⟨Usub, hUsub_sub, hUsub_c, hUsub_cov⟩ :=
      hR_lin.elim_countable_subcover_image (c := id) hUo (by
        simpa only [id_eq, ← sUnion_eq_biUnion, hUcov] using subset_univ R)
    have hUsub_cov' : R ⊆ ⋃₀ Usub := by
      simpa only [id_eq, ← sUnion_eq_biUnion] using hUsub_cov
    let Usub' : Set (Set S) := insert u₀ Usub
    have hUsub'_c : Usub'.Countable := hUsub_c.insert u₀
    have hUsub'_ne : Usub'.Nonempty := ⟨u₀, mem_insert _ _⟩
    let V : ℕ → Set (Set S) := fun n ↦ {((hUsub'_c.exists_surjective hUsub'_ne).choose n).val}
    refine ⟨V, ?_, ?_, ?_, ?_⟩
    · intro n v hv
      rw [mem_singleton_iff.1 hv]
      have hmem := ((hUsub'_c.exists_surjective hUsub'_ne).choose n).property
      rcases mem_insert_iff.1 hmem with hmem0 | hmem'
      · rw [hmem0]; exact hUo u₀ hu₀U
      · exact hUo _ (hUsub_sub hmem')
    · ext s
      simp only [mem_iUnion, mem_sUnion, mem_univ, iff_true]
      by_cases hs0 : s ∈ u₀
      · obtain ⟨n, hn⟩ := (hUsub'_c.exists_surjective hUsub'_ne).choose_spec ⟨u₀, mem_insert _ _⟩
        exact ⟨n, u₀, by simp [V, congrArg Subtype.val hn], hs0⟩
      · obtain ⟨u, huUsub, hsu⟩ := mem_sUnion.1 (hUsub_cov' (hrem_sub hs0))
        obtain ⟨n, hn⟩ := (hUsub'_c.exists_surjective hUsub'_ne).choose_spec
          ⟨u, mem_insert_of_mem _ huUsub⟩
        exact ⟨n, u, by simp [V, congrArg Subtype.val hn], hsu⟩
    · intro n s
      refine ⟨Set.univ, Filter.univ_mem, ?_⟩
      exact ((Set.finite_singleton
        (((hUsub'_c.exists_surjective hUsub'_ne).choose n).val)).preimage
        Subtype.val_injective.injOn).subset fun v _ ↦ by
          change v.val = ((hUsub'_c.exists_surjective hUsub'_ne).choose n).val
          exact v.property
    · intro n v hv
      rw [mem_singleton_iff.1 hv]
      have hmem := ((hUsub'_c.exists_surjective hUsub'_ne).choose n).property
      rcases mem_insert_iff.1 hmem with hmem0 | hmem'
      · rw [hmem0]; exact ⟨u₀, hu₀U, Subset.rfl⟩
      · exact ⟨_, hUsub_sub hmem', Subset.rfl⟩
  · let ray : WithTopology ℝ ⊥ → Set S := fun r ↦ {s : S | ∃ t : Set.Ico (0 : ℝ) 1,
      s.val = OnePoint.some (r, t)}
    have hray_open : ∀ r, IsOpen (ray r) := fun r ↦ by
      rw [isOpen_induced_iff]
      refine ⟨OnePoint.some '' (({r} : Set (WithTopology ℝ ⊥)) ×ˢ Set.univ),
        OnePoint.isOpenEmbedding_coe.isOpenMap _ ((isOpen_discrete {r}).prod isOpen_univ), ?_⟩
      ext ⟨z, hs⟩
      cases z with
      | none =>
        simp only [ray, mem_preimage, mem_ofPred_eq]
        constructor
        · rintro ⟨p, _, h⟩; exact False.elim (OnePoint.coe_ne_infty p h)
        · rintro ⟨t, h⟩; exact False.elim (OnePoint.coe_ne_infty _ h.symm)
      | some p =>
        rcases p with ⟨a, b⟩
        simp only [ray, mem_preimage, mem_ofPred_eq]
        constructor
        · rintro ⟨⟨c, d⟩, ⟨hcr, _⟩, h⟩
          have h' := Prod.mk.inj (OnePoint.coe_injective h)
          have hcr' : c = r := hcr
          exact ⟨b, congrArg OnePoint.some (Prod.ext (h'.1.symm.trans hcr') rfl)⟩
        · rintro ⟨t, h⟩
          have h' := Prod.mk.inj (OnePoint.coe_injective h)
          exact ⟨(r, t), ⟨rfl, trivial⟩, congrArg OnePoint.some (Prod.ext h'.1.symm h'.2.symm)⟩
    have hray_lin : ∀ r, IsLindelof (ray r) := fun r ↦ by
      let proj : ray r → Set.Ico (0 : ℝ) 1 := fun x ↦ x.property.choose
      have hproj_emb : IsEmbedding proj := by
        have hback : (fun t : Set.Ico (0 : ℝ) 1 ↦ OnePoint.some (r, t)) ∘ proj =
            fun x : ray r ↦ x.val.val := by
          funext x; exact x.property.choose_spec.symm
        have hemb_back : IsEmbedding (fun t : Set.Ico (0 : ℝ) 1 ↦ OnePoint.some (r, t)) :=
          OnePoint.isOpenEmbedding_coe.isEmbedding.comp (isEmbedding_prodMkRight r)
        have hcomp : IsEmbedding ((fun t : Set.Ico (0 : ℝ) 1 ↦ OnePoint.some (r, t)) ∘ proj) := by
          rw [hback]; exact IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal
        exact hemb_back.of_comp_iff.1 hcomp
      have : SecondCountableTopology (ray r) := hproj_emb.isInducing.secondCountableTopology
      have : LindelofSpace (ray r) := inferInstance
      exact isLindelof_iff_lindelofSpace.2 inferInstance
    let subCover := fun r ↦ (hray_lin r).elim_countable_subcover_image (c := id) hUo
      (by simpa only [id_eq, ← sUnion_eq_biUnion, hUcov] using subset_univ (ray r))
    have hSubNe : ∀ r, (ray r).Nonempty → (subCover r).choose.Nonempty := fun r ⟨s, hs⟩ ↦ by
      obtain ⟨u, hu, _⟩ := mem_iUnion₂.1 ((subCover r).choose_spec.2.2 hs)
      exact ⟨u, hu⟩
    let pick (r : WithTopology ℝ ⊥) (hne : (ray r).Nonempty) (n : ℕ) : Set S :=
      (((subCover r).choose_spec.2.1.exists_surjective (hSubNe r hne)).choose n).val
    let V : ℕ → Set (Set S) := fun n ↦
      {W | ∃ r : WithTopology ℝ ⊥, ∃ hne : (ray r).Nonempty, W = ray r ∩ pick r hne n}
    refine ⟨V, ?_, ?_, ?_, ?_⟩
    · rintro n _ ⟨r, hne, rfl⟩
      exact (hray_open r).inter (hUo _ ((subCover r).choose_spec.1
        (((subCover r).choose_spec.2.1.exists_surjective (hSubNe r hne)).choose n).property))
    · ext s
      simp only [mem_iUnion, mem_sUnion, mem_univ, iff_true]
      rcases s with ⟨z, hs⟩
      cases z with
      | none => exact False.elim (hinf hs)
      | some p =>
        rcases p with ⟨r, t⟩
        have hsr : (⟨OnePoint.some (r, t), hs⟩ : S) ∈ ray r := ⟨t, rfl⟩
        have hne : (ray r).Nonempty := ⟨_, hsr⟩
        obtain ⟨u, hu, hsu⟩ := mem_iUnion₂.1 ((subCover r).choose_spec.2.2 hsr)
        obtain ⟨n, hn⟩ :=
          ((subCover r).choose_spec.2.1.exists_surjective (hSubNe r hne)).choose_spec ⟨u, hu⟩
        refine ⟨n, ray r ∩ u, ⟨r, hne, ?_⟩, ⟨hsr, hsu⟩⟩
        have hpeq : pick r hne n = u := congrArg Subtype.val hn
        rw [hpeq]
    · intro n s
      rcases s with ⟨z, hs⟩
      cases z with
      | none => exact False.elim (hinf hs)
      | some p =>
        rcases p with ⟨r, t⟩
        refine ⟨ray r, (hray_open r).mem_nhds ⟨t, rfl⟩, ?_⟩
        have hsub : {v : V n | (v.val ∩ ray r).Nonempty} ⊆
            {v : V n | ∃ hne : (ray r).Nonempty, v.val = ray r ∩ pick r hne n} := by
          rintro ⟨W, r', hne', rfl⟩ ⟨⟨z', _⟩, ⟨⟨_, heq1⟩, _⟩, ⟨_, heq2⟩⟩
          have hrr' : r' = r :=
            (Prod.mk.inj (OnePoint.coe_injective (heq1.symm.trans heq2))).1
          subst hrr'
          exact ⟨hne', rfl⟩
        refine Set.Finite.subset ?_ hsub
        have hfin_set :
            {W : Set S | ∃ hne : (ray r).Nonempty, W = ray r ∩ pick r hne n}.Finite := by
          by_cases hne : (ray r).Nonempty
          · refine (Set.finite_singleton (ray r ∩ pick r hne n)).subset ?_
            rintro W ⟨_, rfl⟩
            rfl
          · exact finite_empty.subset fun W ⟨h, _⟩ ↦ hne h
        exact hfin_set.preimage Subtype.val_injective.injOn
    · rintro n _ ⟨r, hne, rfl⟩
      exact ⟨pick r hne n, (subCover r).choose_spec.1
        (((subCover r).choose_spec.2.1.exists_surjective (hSubNe r hne)).choose n).property,
        inter_subset_right⟩⟩

/-- The uncountable petal bouquet is Eberlein compact (`some ⟨α, t⟩ ↦ t · e_α`, `∞ ↦ 0`). -/
theorem uncountablePetalBouquet_eberleinCompact :
    EberleinCompactSpace UncountablePetalBouquet := by
  classical
  have : CompactSpace UncountablePetalBouquet := UncountablePetalBouquet.compactSpace
  have : T2Space UncountablePetalBouquet := UncountablePetalBouquet.t2Space
  let e : UncountablePetalBouquet → (OmegaOne → ℝ) := fun z γ ↦ match z with
    | OnePoint.infty => 0
    | OnePoint.some ⟨α, t⟩ => if α = γ then t.val else 0
  have he_cont : Continuous e := by
    refine continuous_pi fun γ ↦ ?_
    rw [continuous_iff_continuousAt]
    rintro (_ | ⟨α, t⟩)
    · change Tendsto (fun z ↦ e z γ) (𝓝 OnePoint.infty) (𝓝 (e OnePoint.infty γ))
      rw [tendsto_nhds]
      intro U hUo h0U
      obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hUo 0 h0U
      let J : Set (Ioc (0 : ℝ) 1) := {b | ε / 2 ≤ b.val}
      have hJc : IsCompact J := by
        have hsub : Subtype.val '' J = Set.Icc (ε / 2) 1 := by
          ext x
          simp only [J, mem_image, mem_ofPred_eq, mem_Icc, Subtype.exists, mem_Ioc]
          constructor
          · rintro ⟨a, ⟨_, ha1⟩, ha0, rfl⟩; exact ⟨ha0, ha1⟩
          · rintro ⟨hx0, hx1⟩; exact ⟨x, ⟨by linarith, hx1⟩, hx0, rfl⟩
        rw [IsInducing.subtypeVal.isCompact_iff, hsub]
        exact isCompact_Icc
      let K : Set PetalBase := (UncountablePetalBouquet.petalMk γ) '' J
      have hKc : IsCompact K := hJc.image
        (@Topology.IsOpenEmbedding.sigmaMk OmegaOne (fun _ ↦ Ioc (0 : ℝ) 1) _ γ).continuous
      let W : Set UncountablePetalBouquet := (OnePoint.some '' K)ᶜ
      have hWo : IsOpen W := (hKc.image OnePoint.continuous_coe).isClosed.isOpen_compl
      have hWinf : (OnePoint.infty : UncountablePetalBouquet) ∈ W := by
        rintro ⟨p, _, h⟩; exact OnePoint.coe_ne_infty p h
      refine Filter.mem_of_superset (hWo.mem_nhds hWinf) ?_
      rintro (_ | ⟨a, b⟩) hw
      · exact h0U
      · by_cases ha : a = γ
        · subst ha
          have hlt : b.val < ε / 2 := by
            by_contra hge
            exact hw ⟨⟨a, b⟩, ⟨b, not_lt.1 hge, rfl⟩, rfl⟩
          have hval : e (OnePoint.some ⟨a, b⟩) a = b.val := by simp [e]
          change e (OnePoint.some ⟨a, b⟩) a ∈ U
          rw [hval]
          refine hball ?_
          rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_of_pos b.property.1]
          linarith
        · have hval : e (OnePoint.some ⟨a, b⟩) γ = 0 := by simp [e, ha]
          change e (OnePoint.some ⟨a, b⟩) γ ∈ U
          rw [hval]
          exact h0U
    · have hcomp : ContinuousAt (fun p : PetalBase ↦ e (OnePoint.some p) γ) ⟨α, t⟩ := by
        have hopenP : IsOpen (range (UncountablePetalBouquet.petalMk α)) :=
          (@Topology.IsOpenEmbedding.sigmaMk OmegaOne (fun _ ↦ Ioc (0 : ℝ) 1) _ α).isOpen_range
        have hev : (fun p : PetalBase ↦ e (OnePoint.some p) γ) =ᶠ[𝓝 ⟨α, t⟩]
            fun p ↦ if α = γ then p.snd.val else 0 := by
          filter_upwards [hopenP.mem_nhds ⟨t, rfl⟩] with p ⟨b, hb⟩
          subst hb
          rfl
        refine ContinuousAt.congr ?_ hev.symm
        by_cases hαγ : α = γ
        · simp only [hαγ, ite_true]
          have hc : Continuous (fun p : PetalBase ↦ p.snd.val) :=
            continuous_sigma_iff.2 fun _ ↦ continuous_subtypeVal
          exact hc.continuousAt
        · simp only [hαγ, ite_false]
          exact continuousAt_const
      exact (OnePoint.isOpenEmbedding_coe.continuousAt_iff (x := (⟨α, t⟩ : PetalBase))).1 hcomp
  have he_inj : Injective e := by
    rintro (_ | ⟨α₁, t₁⟩) (_ | ⟨α₂, t₂⟩) h
    · rfl
    · have h0 := congrFun h α₂
      simp only [e, ite_true] at h0
      linarith [t₂.property.1]
    · have h0 := congrFun h α₁
      simp only [e, ite_true] at h0
      linarith [t₁.property.1]
    · have h1 := congrFun h α₁
      simp only [e, ite_true] at h1
      have hα : α₁ = α₂ := by
        by_contra hne
        simp only [Ne.symm hne, ite_false] at h1
        linarith [t₁.property.1]
      subst hα
      simp only [ite_true] at h1
      exact congrArg OnePoint.some (Sigma.ext rfl (heq_of_eq (Subtype.ext h1)))
  have hc0 : ∀ (z : UncountablePetalBouquet) (ε : ℝ), 0 < ε → {γ | ε ≤ |e z γ|}.Finite := by
    rintro (_ | ⟨α, t⟩) ε hε
    · refine finite_empty.subset fun γ hγ ↦ ?_
      have : ε ≤ |(0 : ℝ)| := hγ
      rw [abs_zero] at this
      exact False.elim (not_lt_of_ge this hε)
    · refine (finite_singleton α).subset fun γ hγ ↦ ?_
      by_contra hne
      have : ε ≤ |(0 : ℝ)| := by simpa only [mem_ofPred_eq, e, Ne.symm hne, ite_false] using hγ
      rw [abs_zero] at this
      exact not_lt_of_ge this hε
  exact ⟨⟨inferInstance, inferInstance, OmegaOne, e,
    (he_cont.isClosedEmbedding he_inj).isEmbedding, hc0⟩⟩

/-- The uncountable petal bouquet has cardinality at most `𝔠`. -/
theorem uncountablePetalBouquet_cardinalityAtMostContinuum :
    #UncountablePetalBouquet ≤ 𝔠 := by
  have hω1 : #OmegaOne ≤ 𝔠 := by
    change Cardinal.mk (Ordinal.omega 1 : Ordinal.{0}).ToType ≤ 𝔠
    rw [Cardinal.mk_toType, Ordinal.card_omega]
    exact Cardinal.aleph_one_le_continuum
  have hI : #(Ioc (0 : ℝ) 1) ≤ 𝔠 :=
    (Cardinal.mk_le_of_injective Subtype.val_injective).trans (by rw [Cardinal.mk_real])
  have hbase : #PetalBase ≤ 𝔠 := by
    have heq : PetalBase ≃ OmegaOne × Ioc (0 : ℝ) 1 := Equiv.sigmaEquivProd _ _
    rw [Cardinal.mk_congr heq]
    exact cardinalityAtMostContinuum_prod hω1 hI
  have heq : UncountablePetalBouquet ≃ Option PetalBase := Equiv.refl _
  rw [Cardinal.mk_congr heq, Cardinal.mk_option]
  have h1c : (1 : Cardinal) ≤ 𝔠 :=
    le_of_lt (Cardinal.one_lt_aleph0.trans Cardinal.aleph0_lt_continuum)
  exact (add_le_add hbase h1c).trans
    (by rw [Cardinal.add_eq_self (le_of_lt Cardinal.aleph0_lt_continuum)])

/-- The uncountable petal bouquet does not satisfy the countable chain condition. -/
theorem uncountablePetalBouquet_not_ccc :
    ¬∀ S : Set (Set UncountablePetalBouquet),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := fun hccc ↦ by
  let U : OmegaOne → Set UncountablePetalBouquet := fun α ↦
    OnePoint.some '' range (UncountablePetalBouquet.petalMk α)
  have hU_inj : Injective U := by
    intro α₁ α₂ h
    have hmem : OnePoint.some (⟨α₁, ⟨1, right_mem_Ioc.2 zero_lt_one⟩⟩ : PetalBase) ∈ U α₂ := by
      rw [← h]
      exact ⟨⟨α₁, ⟨1, right_mem_Ioc.2 zero_lt_one⟩⟩, ⟨_, rfl⟩, rfl⟩
    obtain ⟨_, ⟨_, rfl⟩, heq⟩ := hmem
    exact (congrArg Sigma.fst (OnePoint.coe_injective heq)).symm
  have hS_c : (range U).Countable := by
    refine hccc (range U) ?_ ?_
    · rintro _ ⟨α, rfl⟩
      refine ⟨OnePoint.isOpenEmbedding_coe.isOpenMap _
          (@Topology.IsOpenEmbedding.sigmaMk OmegaOne (fun _ ↦ Ioc (0 : ℝ) 1) _ α).isOpen_range,
        ⟨OnePoint.some ⟨α, ⟨1, right_mem_Ioc.2 zero_lt_one⟩⟩,
          ⟨⟨α, ⟨1, right_mem_Ioc.2 zero_lt_one⟩⟩, ⟨_, rfl⟩, rfl⟩⟩⟩
    · rintro _ ⟨α₁, rfl⟩ _ ⟨α₂, rfl⟩ hne
      rw [Function.onFun, id_eq, id_eq, disjoint_left]
      rintro _ ⟨_, ⟨_, rfl⟩, rfl⟩ ⟨_, ⟨_, rfl⟩, heq⟩
      exact hne (congrArg U (congrArg Sigma.fst (OnePoint.coe_injective heq)).symm)
  have hU_univ : (Set.univ : Set OmegaOne).Countable := by
    simpa only [preimage_range] using hS_c.preimage hU_inj
  exact (not_countable_iff.2 OmegaOne.instUncountable) (Set.countable_univ_iff.1 hU_univ)

/-- The uncountable petal bouquet is not first countable (at `∞`). -/
theorem uncountablePetalBouquet_not_firstCountable :
    ¬FirstCountableTopology UncountablePetalBouquet := fun _ ↦ by
  obtain ⟨S, hS_bas, _⟩ := Filter.exists_antitone_basis
    (𝓝 (OnePoint.infty : UncountablePetalBouquet))
  have hfin : ∀ n : ℕ, ∃ F : Finset OmegaOne,
      ∀ α : OmegaOne, α ∉ F →
        OnePoint.some (⟨α, ⟨1, right_mem_Ioc.2 zero_lt_one⟩⟩ : PetalBase) ∈ S n := by
    intro n
    obtain ⟨U, hUS, hUo, hinfU⟩ := mem_nhds_iff.1 (hS_bas.mem_of_mem (i := n) trivial)
    have hKc : IsCompact ((OnePoint.some : PetalBase → UncountablePetalBouquet) ⁻¹' Uᶜ) :=
      ((OnePoint.isOpen_iff_of_mem hinfU).1 hUo).2
    have hfin_set :
        (Sigma.fst '' ((OnePoint.some : PetalBase → UncountablePetalBouquet) ⁻¹' Uᶜ)).Finite := by
      obtain ⟨F, hFcov⟩ := hKc.elim_finite_subcover
        (fun α : OmegaOne ↦ range (UncountablePetalBouquet.petalMk α))
        (fun α ↦
          (@Topology.IsOpenEmbedding.sigmaMk OmegaOne (fun _ ↦ Ioc (0 : ℝ) 1) _ α).isOpen_range)
        (fun ⟨α, t⟩ _ ↦ mem_iUnion.2 ⟨α, ⟨t, rfl⟩⟩)
      refine F.finite_toSet.subset ?_
      rintro _ ⟨⟨α, t⟩, hp, rfl⟩
      obtain ⟨β, hβF, ⟨_, hEq⟩⟩ := mem_iUnion₂.1 (hFcov hp)
      have hαβ : β = α := congrArg Sigma.fst hEq
      exact hαβ ▸ hβF
    refine ⟨hfin_set.toFinset, fun α hα ↦ hUS ?_⟩
    by_contra hnot
    exact hα (hfin_set.mem_toFinset.2 ⟨⟨α, ⟨1, right_mem_Ioc.2 zero_lt_one⟩⟩, hnot, rfl⟩)
  choose F hF using hfin
  have hUc : (⋃ n : ℕ, (F n : Set OmegaOne)).Countable :=
    countable_iUnion fun n ↦ (F n).countable_toSet
  have hne : ((⋃ n : ℕ, (F n : Set OmegaOne))ᶜ).Nonempty := by
    by_contra hemp
    rw [not_nonempty_iff_eq_empty, compl_empty_iff] at hemp
    have hc : Countable OmegaOne := Set.countable_univ_iff.1 (hemp ▸ hUc)
    exact (not_countable_iff.2 OmegaOne.instUncountable) hc
  obtain ⟨α, hα⟩ := hne
  let p : PetalBase := ⟨α, ⟨1, right_mem_Ioc.2 zero_lt_one⟩⟩
  let W : Set UncountablePetalBouquet := ({OnePoint.some p})ᶜ
  have hWo : IsOpen W := isClosed_singleton.isOpen_compl
  have hWinf : (OnePoint.infty : UncountablePetalBouquet) ∈ W := fun h ↦
    OnePoint.coe_ne_infty p h.symm
  obtain ⟨n, _, hnW⟩ := hS_bas.mem_iff.1 (hWo.mem_nhds hWinf)
  have hαFn : α ∉ F n := fun h ↦ hα (mem_iUnion.2 ⟨n, h⟩)
  exact hnW (hF n α hαFn) rfl

private theorem uncountablePetalBouquet_subspace_paracompact_of_mem_infty
    (S : Set UncountablePetalBouquet) (hinf : (OnePoint.infty : UncountablePetalBouquet) ∈ S) :
    ParacompactSpace S := by
  classical
  have : CompactSpace UncountablePetalBouquet := UncountablePetalBouquet.compactSpace
  have : T2Space UncountablePetalBouquet := UncountablePetalBouquet.t2Space
  have : RegularSpace S := inferInstance
  refine paracompactSpace_of_sigma_locallyFinite fun U hUo hUcov ↦ ?_
  have hmem_inf : (⟨OnePoint.infty, hinf⟩ : S) ∈ ⋃₀ U := by rw [hUcov]; trivial
  obtain ⟨u₀, hu₀U, hinf_u₀⟩ := mem_sUnion.1 hmem_inf
  obtain ⟨W, hWo, hWeq⟩ := isOpen_induced_iff.1 (hUo u₀ hu₀U)
  have hinfW : (OnePoint.infty : UncountablePetalBouquet) ∈ W := by
    have : (⟨OnePoint.infty, hinf⟩ : S) ∈ Subtype.val ⁻¹' W := hWeq.symm ▸ hinf_u₀
    exact this
  have hKc : IsCompact (OnePoint.some ⁻¹' Wᶜ : Set PetalBase) :=
    ((OnePoint.isOpen_iff_of_mem hinfW).1 hWo).2
  obtain ⟨F, hFcov⟩ := hKc.elim_finite_subcover
    (fun α : OmegaOne ↦ range (UncountablePetalBouquet.petalMk α))
    (fun α ↦
      (@Topology.IsOpenEmbedding.sigmaMk OmegaOne (fun _ ↦ Ioc (0 : ℝ) 1) _ α).isOpen_range)
    (fun ⟨α, t⟩ _ ↦ mem_iUnion.2 ⟨α, ⟨t, rfl⟩⟩)
  let R : Set S := {s : S | ∃ α ∈ F, ∃ t : Ioc (0 : ℝ) 1,
    s.val = OnePoint.some ⟨α, t⟩}
  have hrem_sub : u₀ᶜ ⊆ R := by
    rintro ⟨_ | ⟨α, t⟩, hs⟩ hnot
    · exact False.elim (hnot hinf_u₀)
    · have hnotW : OnePoint.some ⟨α, t⟩ ∉ W := fun hW ↦ hnot (by
        change (⟨OnePoint.some ⟨α, t⟩, hs⟩ : S) ∈ u₀
        rw [← hWeq]; exact hW)
      obtain ⟨β, hβF, ⟨_, hEq⟩⟩ := mem_iUnion₂.1 (hFcov hnotW)
      have hαβ : β = α := congrArg Sigma.fst hEq
      exact ⟨α, hαβ ▸ hβF, t, rfl⟩
  let proj : R → (F × Ioc (0 : ℝ) 1) := fun x ↦
    ⟨⟨x.property.choose, x.property.choose_spec.1⟩, x.property.choose_spec.2.choose⟩
  have hproj_emb : IsEmbedding proj := by
    let back : (F × Ioc (0 : ℝ) 1) → UncountablePetalBouquet :=
      fun p ↦ OnePoint.some ⟨p.fst.val, p.snd⟩
    have hback : back ∘ proj = fun x : R ↦ x.val.val := by
      funext x; exact x.property.choose_spec.2.choose_spec.symm
    have hemb_back : IsEmbedding back := by
      refine OnePoint.isOpenEmbedding_coe.isEmbedding.comp ?_
      have hcont : Continuous (fun p : F × Ioc (0 : ℝ) 1 ↦ (⟨p.fst.val, p.snd⟩ : PetalBase)) := by
        rw [continuous_iff_continuousAt]
        rintro ⟨⟨α, hαF⟩, t⟩
        have hopen : IsOpen (({⟨α, hαF⟩} : Set F) ×ˢ (Set.univ : Set (Ioc (0 : ℝ) 1))) :=
          (isOpen_discrete _).prod isOpen_univ
        have hev : (fun p : F × Ioc (0 : ℝ) 1 ↦ (⟨p.fst.val, p.snd⟩ : PetalBase)) =ᶠ[𝓝
            (⟨α, hαF⟩, t)] fun p ↦ ⟨α, p.snd⟩ := by
          filter_upwards [hopen.mem_nhds ⟨rfl, trivial⟩] with ⟨a, b⟩ ⟨ha, _⟩
          have ha' : a = ⟨α, hαF⟩ := ha
          rw [ha']
        exact (continuous_sigmaMk.comp continuous_snd).continuousAt.congr hev.symm
      have hopen : IsOpenMap (fun p : F × Ioc (0 : ℝ) 1 ↦ (⟨p.fst.val, p.snd⟩ : PetalBase)) := by
        intro V hVo
        rw [isOpen_sigma_iff]
        intro α
        by_cases hαF : α ∈ F
        · have : (UncountablePetalBouquet.petalMk α) ⁻¹'
              ((fun p : F × Ioc (0 : ℝ) 1 ↦ (⟨p.fst.val, p.snd⟩ : PetalBase)) '' V) =
              (fun t ↦ (⟨α, hαF⟩, t)) ⁻¹' V := by
            ext t
            simp only [mem_preimage, mem_image]
            constructor
            · rintro ⟨⟨⟨β, hβF⟩, s⟩, hmem, hEq⟩
              have hβα : β = α := congrArg Sigma.fst hEq
              subst hβα
              have hst : s = t := eq_of_heq (Sigma.mk.inj_iff.1 hEq).2
              subst hst
              exact hmem
            · intro hmem
              exact ⟨(⟨α, hαF⟩, t), hmem, rfl⟩
          change IsOpen ((UncountablePetalBouquet.petalMk α) ⁻¹' _)
          rw [this]
          exact hVo.preimage (continuous_const.prodMk continuous_id)
        · have : (UncountablePetalBouquet.petalMk α) ⁻¹'
              ((fun p : F × Ioc (0 : ℝ) 1 ↦ (⟨p.fst.val, p.snd⟩ : PetalBase)) '' V) = ∅ := by
            ext t
            simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false]
            rintro ⟨⟨⟨β, hβF⟩, _⟩, _, hEq⟩
            have hβα : β = α := congrArg Sigma.fst hEq
            exact hαF (hβα ▸ hβF)
          change IsOpen ((UncountablePetalBouquet.petalMk α) ⁻¹' _)
          rw [this]
          exact isOpen_empty
      have hinj : Injective (fun p : F × Ioc (0 : ℝ) 1 ↦ (⟨p.fst.val, p.snd⟩ : PetalBase)) := by
        rintro ⟨⟨α₁, _⟩, t₁⟩ ⟨⟨α₂, _⟩, t₂⟩ hEq
        have hα : α₁ = α₂ := congrArg Sigma.fst hEq
        subst hα
        have ht : t₁ = t₂ := eq_of_heq (Sigma.mk.inj_iff.1 hEq).2
        rw [ht]
      exact (Topology.IsOpenEmbedding.of_continuous_injective_isOpenMap
        hcont hinj hopen).isEmbedding
    have hcomp : IsEmbedding (back ∘ proj) := by
      rw [hback]; exact IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal
    exact hemb_back.of_comp_iff.1 hcomp
  have : SecondCountableTopology R := hproj_emb.isInducing.secondCountableTopology
  have : LindelofSpace R := inferInstance
  have hR_lin : IsLindelof R := isLindelof_iff_lindelofSpace.2 inferInstance
  obtain ⟨Usub, hUsub_sub, hUsub_c, hUsub_cov⟩ :=
    hR_lin.elim_countable_subcover_image (c := id) hUo (by
      simpa only [id_eq, ← sUnion_eq_biUnion, hUcov] using subset_univ R)
  have hUsub_cov' : R ⊆ ⋃₀ Usub := by
    simpa only [id_eq, ← sUnion_eq_biUnion] using hUsub_cov
  let Usub' : Set (Set S) := insert u₀ Usub
  have hUsub'_c : Usub'.Countable := hUsub_c.insert u₀
  have hUsub'_ne : Usub'.Nonempty := ⟨u₀, mem_insert _ _⟩
  let V : ℕ → Set (Set S) := fun n ↦ {((hUsub'_c.exists_surjective hUsub'_ne).choose n).val}
  refine ⟨V, ?_, ?_, ?_, ?_⟩
  · intro n v hv
    rw [mem_singleton_iff.1 hv]
    have hmem := ((hUsub'_c.exists_surjective hUsub'_ne).choose n).property
    rcases mem_insert_iff.1 hmem with hmem0 | hmem'
    · rw [hmem0]; exact hUo u₀ hu₀U
    · exact hUo _ (hUsub_sub hmem')
  · ext s
    simp only [mem_iUnion, mem_sUnion, mem_univ, iff_true]
    by_cases hs0 : s ∈ u₀
    · obtain ⟨n, hn⟩ := (hUsub'_c.exists_surjective hUsub'_ne).choose_spec ⟨u₀, mem_insert _ _⟩
      exact ⟨n, u₀, by simp [V, congrArg Subtype.val hn], hs0⟩
    · obtain ⟨u, huUsub, hsu⟩ := mem_sUnion.1 (hUsub_cov' (hrem_sub hs0))
      obtain ⟨n, hn⟩ := (hUsub'_c.exists_surjective hUsub'_ne).choose_spec
        ⟨u, mem_insert_of_mem _ huUsub⟩
      exact ⟨n, u, by simp [V, congrArg Subtype.val hn], hsu⟩
  · intro n s
    refine ⟨Set.univ, Filter.univ_mem, ?_⟩
    exact ((Set.finite_singleton
      (((hUsub'_c.exists_surjective hUsub'_ne).choose n).val)).preimage
      Subtype.val_injective.injOn).subset fun v _ ↦ by
        change v.val = ((hUsub'_c.exists_surjective hUsub'_ne).choose n).val
        exact v.property
  · intro n v hv
    rw [mem_singleton_iff.1 hv]
    have hmem := ((hUsub'_c.exists_surjective hUsub'_ne).choose n).property
    rcases mem_insert_iff.1 hmem with hmem0 | hmem'
    · rw [hmem0]; exact ⟨u₀, hu₀U, Subset.rfl⟩
    · exact ⟨_, hUsub_sub hmem', Subset.rfl⟩

private theorem uncountablePetalBouquet_subspace_paracompact_of_notMem_infty
    (S : Set UncountablePetalBouquet) (hinf : (OnePoint.infty : UncountablePetalBouquet) ∉ S) :
    ParacompactSpace S := by
  classical
  have : CompactSpace UncountablePetalBouquet := UncountablePetalBouquet.compactSpace
  have : T2Space UncountablePetalBouquet := UncountablePetalBouquet.t2Space
  have : RegularSpace S := inferInstance
  refine paracompactSpace_of_sigma_locallyFinite fun U hUo hUcov ↦ ?_
  let petal : OmegaOne → Set S := fun α ↦ {s : S | ∃ t : Ioc (0 : ℝ) 1,
    s.val = OnePoint.some ⟨α, t⟩}
  have hpetal_open : ∀ α, IsOpen (petal α) := fun α ↦ by
    rw [isOpen_induced_iff]
    refine ⟨OnePoint.some '' range (UncountablePetalBouquet.petalMk α),
      OnePoint.isOpenEmbedding_coe.isOpenMap _
        (@Topology.IsOpenEmbedding.sigmaMk OmegaOne (fun _ ↦ Ioc (0 : ℝ) 1) _ α).isOpen_range,
      ?_⟩
    ext ⟨z, hs⟩
    cases z with
    | none =>
      simp only [petal, mem_preimage, mem_ofPred_eq]
      constructor
      · rintro ⟨p, _, h⟩; exact False.elim (OnePoint.coe_ne_infty p h)
      · rintro ⟨t, h⟩; exact False.elim (OnePoint.coe_ne_infty _ h.symm)
    | some p =>
      rcases p with ⟨β, t⟩
      simp only [petal, mem_preimage, mem_ofPred_eq]
      constructor
      · rintro ⟨_, ⟨s, rfl⟩, h⟩
        have h' := OnePoint.coe_injective h
        exact ⟨s, congrArg OnePoint.some h'.symm⟩
      · rintro ⟨s, h⟩
        exact ⟨UncountablePetalBouquet.petalMk α s, ⟨s, rfl⟩, h.symm⟩
  have hpetal_lin : ∀ α, IsLindelof (petal α) := fun α ↦ by
    let proj : petal α → Ioc (0 : ℝ) 1 := fun x ↦ x.property.choose
    have hproj_emb : IsEmbedding proj := by
      have hback : (fun t : Ioc (0 : ℝ) 1 ↦ OnePoint.some (⟨α, t⟩ : PetalBase)) ∘ proj =
          fun x : petal α ↦ x.val.val := by
        funext x; exact x.property.choose_spec.symm
      have hemb_back :
          IsEmbedding (fun t : Ioc (0 : ℝ) 1 ↦ OnePoint.some (⟨α, t⟩ : PetalBase)) :=
        OnePoint.isOpenEmbedding_coe.isEmbedding.comp
          (@Topology.IsOpenEmbedding.sigmaMk OmegaOne (fun _ ↦ Ioc (0 : ℝ) 1) _ α).isEmbedding
      have hcomp : IsEmbedding ((fun t : Ioc (0 : ℝ) 1 ↦ OnePoint.some (⟨α, t⟩ : PetalBase)) ∘
          proj) := by
        rw [hback]; exact IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal
      exact hemb_back.of_comp_iff.1 hcomp
    have : SecondCountableTopology (petal α) := hproj_emb.isInducing.secondCountableTopology
    have : LindelofSpace (petal α) := inferInstance
    exact isLindelof_iff_lindelofSpace.2 inferInstance
  let subCover := fun α ↦ (hpetal_lin α).elim_countable_subcover_image (c := id) hUo
    (by simpa only [id_eq, ← sUnion_eq_biUnion, hUcov] using subset_univ (petal α))
  have hSubNe : ∀ α, (petal α).Nonempty → (subCover α).choose.Nonempty := fun α ⟨s, hs⟩ ↦ by
    obtain ⟨u, hu, _⟩ := mem_iUnion₂.1 ((subCover α).choose_spec.2.2 hs)
    exact ⟨u, hu⟩
  let pick (α : OmegaOne) (hne : (petal α).Nonempty) (n : ℕ) : Set S :=
    (((subCover α).choose_spec.2.1.exists_surjective (hSubNe α hne)).choose n).val
  let V : ℕ → Set (Set S) := fun n ↦
    {W | ∃ α : OmegaOne, ∃ hne : (petal α).Nonempty, W = petal α ∩ pick α hne n}
  refine ⟨V, ?_, ?_, ?_, ?_⟩
  · rintro n _ ⟨α, hne, rfl⟩
    exact (hpetal_open α).inter (hUo _ ((subCover α).choose_spec.1
      (((subCover α).choose_spec.2.1.exists_surjective (hSubNe α hne)).choose n).property))
  · ext s
    simp only [mem_iUnion, mem_sUnion, mem_univ, iff_true]
    rcases s with ⟨z, hs⟩
    cases z with
    | none => exact False.elim (hinf hs)
    | some p =>
      rcases p with ⟨α, t⟩
      have hsp : (⟨OnePoint.some ⟨α, t⟩, hs⟩ : S) ∈ petal α := ⟨t, rfl⟩
      have hne : (petal α).Nonempty := ⟨_, hsp⟩
      obtain ⟨u, hu, hsu⟩ := mem_iUnion₂.1 ((subCover α).choose_spec.2.2 hsp)
      obtain ⟨n, hn⟩ :=
        ((subCover α).choose_spec.2.1.exists_surjective (hSubNe α hne)).choose_spec ⟨u, hu⟩
      refine ⟨n, petal α ∩ u, ⟨α, hne, ?_⟩, ⟨hsp, hsu⟩⟩
      have hpeq : pick α hne n = u := congrArg Subtype.val hn
      rw [hpeq]
  · intro n s
    rcases s with ⟨z, hs⟩
    cases z with
    | none => exact False.elim (hinf hs)
    | some p =>
      rcases p with ⟨α, t⟩
      refine ⟨petal α, (hpetal_open α).mem_nhds ⟨t, rfl⟩, ?_⟩
      have hsub : {v : V n | (v.val ∩ petal α).Nonempty} ⊆
          {v : V n | ∃ hne : (petal α).Nonempty, v.val = petal α ∩ pick α hne n} := by
        rintro ⟨W, α', hne', rfl⟩ ⟨⟨z', _⟩, ⟨⟨_, heq1⟩, _⟩, ⟨_, heq2⟩⟩
        have hα' : α' = α :=
          congrArg Sigma.fst (OnePoint.coe_injective (heq1.symm.trans heq2))
        subst hα'
        exact ⟨hne', rfl⟩
      refine Set.Finite.subset ?_ hsub
      have hfin_set :
          {W : Set S | ∃ hne : (petal α).Nonempty, W = petal α ∩ pick α hne n}.Finite := by
        by_cases hne : (petal α).Nonempty
        · refine (Set.finite_singleton (petal α ∩ pick α hne n)).subset ?_
          rintro W ⟨_, rfl⟩
          rfl
        · exact finite_empty.subset fun W ⟨h, _⟩ ↦ hne h
      exact hfin_set.preimage Subtype.val_injective.injOn
  · rintro n _ ⟨α, hne, rfl⟩
    exact ⟨pick α hne n, (subCover α).choose_spec.1
      (((subCover α).choose_spec.2.1.exists_surjective (hSubNe α hne)).choose n).property,
      inter_subset_right⟩

/-- The uncountable petal bouquet is hereditarily paracompact. -/
theorem uncountablePetalBouquet_hereditarilyParacompact :
    HereditarilyParacompactSpace UncountablePetalBouquet := ⟨fun S ↦ by
  by_cases hinf : (OnePoint.infty : UncountablePetalBouquet) ∈ S
  · exact uncountablePetalBouquet_subspace_paracompact_of_mem_infty S hinf
  · exact uncountablePetalBouquet_subspace_paracompact_of_notMem_infty S hinf⟩

end TopologyByExample.CompactHausdorff

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.StoneCechConstruction
section _Consolidated_003

/-!
# The evaluation-cube construction of the Stone–Čech compactification

For a Tychonoff space, evaluation into the cube indexed by its continuous
unit-interval functions embeds the space. The closure of that image is identified
with Mathlib's ultrafilter-quotient construction by a homeomorphism commuting
with the canonical maps.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology unitInterval
namespace TopologyByExample.StoneCechConstruction

variable (X : Type*) [TopologicalSpace X]

/-- The cube indexed by the continuous unit-interval functions on a space. -/
abbrev Cube := C(X, I) → I

/-- Evaluation at all continuous unit-interval functions. -/
def evaluation (x : X) : Cube X := fun f ↦ f x

/-- The closure of the evaluation image, with its subspace topology. -/
def EvaluationClosure := closure (range (evaluation X))

/-- Evaluation is continuous coordinate by coordinate. -/
theorem continuous_evaluation : Continuous (evaluation X) :=
  continuous_pi fun f ↦ f.continuous

/-- Extend every evaluation coordinate to Mathlib's Stone–Čech compactification. -/
def extendedEvaluation (p : StoneCech X) : Cube X :=
  fun f ↦ stoneCechExtend f.continuous p

/-- The extended evaluation map is continuous. -/
theorem continuous_extendedEvaluation : Continuous (extendedEvaluation X) :=
  continuous_pi fun f ↦ continuous_stoneCechExtend f.continuous

/-- The extended map agrees with evaluation on the original space. -/
@[simp] theorem extendedEvaluation_unit (x : X) :
    extendedEvaluation X (stoneCechUnit x) = evaluation X x := by
  funext f
  exact stoneCechExtend_stoneCechUnit f.continuous x

/-- The extended unit-interval coordinates distinguish points of the compactification. -/
theorem extendedEvaluation_injective : Function.Injective (extendedEvaluation X) := by
  intro p q hpq
  by_contra hpq'
  obtain ⟨g, hg, hneq⟩ := separatesPoints_continuous_of_t35Space_Icc hpq'
  let f : C(X, I) := ⟨g ∘ stoneCechUnit, hg.comp continuous_stoneCechUnit⟩
  have hext : stoneCechExtend f.continuous = g :=
    stoneCech_hom_ext (continuous_stoneCechExtend f.continuous) hg
      (stoneCechExtend_extends f.continuous)
  apply hneq
  have h := congrFun hpq f
  change stoneCechExtend f.continuous p = stoneCechExtend f.continuous q at h
  simpa only [hext] using h

/-- The extended evaluation map has exactly the closure of the original evaluation image. -/
theorem range_extendedEvaluation :
    range (extendedEvaluation X) = closure (range (evaluation X)) := by
  apply Subset.antisymm
  · rintro _ ⟨p, rfl⟩
    have hp : p ∈ closure (range (stoneCechUnit : X → StoneCech X)) :=
      denseRange_stoneCechUnit p
    have h := image_closure_subset_closure_image (continuous_extendedEvaluation X)
      (mem_image_of_mem (extendedEvaluation X) hp)
    simpa only [← range_comp, Function.comp_def, extendedEvaluation_unit] using h
  · apply closure_minimal
    · rintro _ ⟨x, rfl⟩
      exact ⟨stoneCechUnit x, extendedEvaluation_unit X x⟩
    · exact (isCompact_range (continuous_extendedEvaluation X)).isClosed

/-- The comparison map from Mathlib's construction to the evaluation closure. -/
def toEvaluationClosure (p : StoneCech X) : EvaluationClosure X :=
  ⟨extendedEvaluation X p, by
    change extendedEvaluation X p ∈ closure (range (evaluation X))
    rw [← range_extendedEvaluation]
    exact mem_range_self p⟩

/-- The comparison map is continuous. -/
theorem continuous_toEvaluationClosure : Continuous (toEvaluationClosure X) :=
  (continuous_extendedEvaluation X).subtype_mk _

/-- The comparison map is bijective. -/
theorem toEvaluationClosure_bijective : Function.Bijective (toEvaluationClosure X) := by
  constructor
  · intro p q h
    exact extendedEvaluation_injective X (congrArg Subtype.val h)
  · intro y
    have hy : y.val ∈ range (extendedEvaluation X) := by
      rw [range_extendedEvaluation]
      exact y.property
    obtain ⟨p, hp⟩ := hy
    exact ⟨p, Subtype.ext hp⟩

/-- The evaluation closure and Mathlib's Stone–Čech construction are homeomorphic. -/
def evaluationClosureHomeomorph : StoneCech X ≃ₜ EvaluationClosure X :=
  Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective (toEvaluationClosure X)
    (toEvaluationClosure_bijective X)) (continuous_toEvaluationClosure X)

/-- The evaluation map with codomain restricted to its closure. -/
def unit (x : X) : EvaluationClosure X := ⟨evaluation X x, subset_closure (mem_range_self x)⟩

/-- The comparison homeomorphism commutes with the canonical maps from the original space. -/
@[simp] theorem evaluationClosureHomeomorph_unit (x : X) :
    evaluationClosureHomeomorph X (stoneCechUnit x) = unit X x :=
  Subtype.ext (extendedEvaluation_unit X x)

/-- The evaluation closure is compact. -/
instance : CompactSpace (EvaluationClosure X) :=
  isCompact_iff_compactSpace.mp isClosed_closure.isCompact

/-- The evaluation closure is Hausdorff. -/
instance : T2Space (EvaluationClosure X) := inferInstanceAs (T2Space (closure _))

/-- For a Tychonoff space, the evaluation map into its closure is a dense embedding. -/
theorem isDenseEmbedding_unit [T35Space X] : IsDenseEmbedding (unit X) := by
  have hcomp : unit X = evaluationClosureHomeomorph X ∘ stoneCechUnit := by
    funext x
    exact (evaluationClosureHomeomorph_unit X x).symm
  rw [hcomp]
  exact {
    toIsInducing := (evaluationClosureHomeomorph X).isInducing.comp isInducing_stoneCechUnit
    injective := (evaluationClosureHomeomorph X).injective.comp injective_stoneCechUnit_of_t35Space
    dense := (evaluationClosureHomeomorph X).surjective.denseRange.comp
      denseRange_stoneCechUnit (evaluationClosureHomeomorph X).continuous }

/-- The evaluation closure is a compact Hausdorff compactification of a Tychonoff space. -/
theorem evaluation_compactification [T35Space X] :
    CompactSpace (EvaluationClosure X) ∧ T2Space (EvaluationClosure X) ∧
      IsDenseEmbedding (unit X) :=
  ⟨inferInstance, inferInstance, isDenseEmbedding_unit X⟩

variable {X} {Y : Type*} [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]

/-- Every continuous map into a compact Hausdorff space extends uniquely to the
evaluation closure. -/
theorem existsUnique_extension {f : X → Y} (hf : Continuous f) :
    ∃! g : EvaluationClosure X → Y, Continuous g ∧ g ∘ unit X = f := by
  let g : EvaluationClosure X → Y :=
    stoneCechExtend hf ∘ (evaluationClosureHomeomorph X).symm
  have hg : Continuous g :=
    (continuous_stoneCechExtend hf).comp (evaluationClosureHomeomorph X).symm.continuous
  have he : g ∘ unit X = f := by
    funext x
    simp only [g, Function.comp_apply, ← evaluationClosureHomeomorph_unit,
      Homeomorph.symm_apply_apply, stoneCechExtend_stoneCechUnit]
  refine ⟨g, ⟨hg, he⟩, ?_⟩
  intro k hk
  have hkg : k ∘ evaluationClosureHomeomorph X = g ∘ evaluationClosureHomeomorph X := by
    apply stoneCech_hom_ext (hk.1.comp (evaluationClosureHomeomorph X).continuous)
      (hg.comp (evaluationClosureHomeomorph X).continuous)
    ext x
    simpa only [Function.comp_apply, evaluationClosureHomeomorph_unit] using
      (congrFun hk.2 x).trans (congrFun he x).symm
  funext y
  obtain ⟨p, rfl⟩ := (evaluationClosureHomeomorph X).surjective y
  exact congrFun hkg p

end TopologyByExample.StoneCechConstruction

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.StoneCechHomeoFixed
section _Consolidated_004

/-!
# Fixed-point-free homeomorphisms of spaces of ultrafilters

Swapping two equipotent parts of an infinite set induces an involution interchanging
complementary clopen subsets of the ultrafilter space. On the natural numbers the
adjacent-integer swap also restricts to a fixed-point-free involution of the remainder.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set

namespace TopologyByExample.HomeoGroups

/-- The Stone–Čech compactification of any infinite discrete space admits an involution
without fixed points. -/
theorem ultrafilter_exists_free_involution (X : Type*) [Infinite X] :
    ∃ h : Ultrafilter X ≃ₜ Ultrafilter X, Function.Involutive h ∧ ∀ u, h u ≠ u := by
  obtain ⟨e⟩ : Nonempty (X ⊕ X ≃ X) := by
    rw [← Cardinal.eq, ← Cardinal.add_def, Cardinal.add_mk_eq_self]
  let f : X → X := fun x ↦ e (e.symm x).swap
  have hf : f ∘ f = id := by
    funext x
    simp [f]
  have hi : Function.Involutive (Ultrafilter.map f) := by
    intro u
    rw [Ultrafilter.map_map, hf, Ultrafilter.map_id]
  have hc := NovakInvolution.continuous_map f
  let h : Ultrafilter X ≃ₜ Ultrafilter X :=
    ⟨⟨Ultrafilter.map f, Ultrafilter.map f, hi, hi⟩, hc, hc⟩
  refine ⟨h, hi, fun u hu ↦ ?_⟩
  let A : Set X := {x | (e.symm x).isLeft}
  have hs : f ⁻¹' A = Aᶜ := by
    ext x
    simp only [mem_preimage, A, mem_ofPred_eq, mem_compl_iff, f, e.symm_apply_apply]
    cases e.symm x <;> simp
  have hm : A ∈ h u ↔ A ∉ u := by
    change f ⁻¹' A ∈ u ↔ A ∉ u
    rw [hs, Ultrafilter.compl_mem_iff_notMem]
  rw [hu] at hm
  exact iff_not_self hm

/-- The ultrafilter space on an infinite set fails the homeomorphism fixed-point property. -/
theorem ultrafilter_not_homeomorphismFixedPointProperty {X : Type*} [Infinite X] :
    ¬HomeomorphismFixedPointProperty (Ultrafilter X) := by
  obtain ⟨h, _, hfree⟩ := ultrafilter_exists_free_involution X
  intro he
  obtain ⟨u, hu⟩ := he.out h
  exact hfree u hu

/-- The adjacent-integer swap has no fixed ultrafilter on the naturals. -/
theorem stoneCechNaturals_not_homeomorphismFixedPointProperty :
    ¬HomeomorphismFixedPointProperty (Ultrafilter ℕ) := by
  intro h
  obtain ⟨u, hu⟩ := h.out NovakInvolution.homeomorph
  exact NovakInvolution.extension_ne u hu

open NovakInvolution

/-- The adjacent-integer involution preserves the nonprincipal ultrafilters. -/
theorem extension_nonprincipal_iff (u : Ultrafilter ℕ) :
    u ∉ range (pure : ℕ → Ultrafilter ℕ) ↔ extension u ∉ range (pure : ℕ → Ultrafilter ℕ) := by
  apply not_congr
  constructor
  · rintro ⟨n, rfl⟩
    exact ⟨swap n, (extension_pure n).symm⟩
  · rintro ⟨n, hn⟩
    exact ⟨swap n, (extension_pure n).symm.trans
      ((congrArg extension hn).trans (extension_involutive u))⟩

/-- The restriction of the adjacent-integer swap witnesses failure of the homeomorphism
fixed-point property for the remainder of the naturals. -/
theorem stoneCechRemainder_not_homeomorphismFixedPointProperty :
    ¬HomeomorphismFixedPointProperty StoneCechRemainder := by
  intro h
  let e : StoneCechRemainder ≃ₜ StoneCechRemainder :=
    homeomorph.subtype extension_nonprincipal_iff
  obtain ⟨u, hu⟩ := h.out e
  exact extension_ne u.val (congrArg Subtype.val hu)

end TopologyByExample.HomeoGroups

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.StoneCechNotCDH
section _Consolidated_005

/-!
# `βℕ` is compact, sequentially discrete and not countable dense homogeneous

The Stone–Čech compactification `βℕ` (`Ultrafilter ℕ`) is compact and, being extremally
disconnected and Hausdorff, sequentially discrete. It is not countable dense homogeneous: the set
`D₁` of principal ultrafilters and `D₂ = D₁ ∪ {p}`, for a free ultrafilter `p`, are countable and
dense, but every point of `D₁` is isolated while `p` is not, so no autohomeomorphism maps `D₁`
onto `D₂`.

The declarations are in the namespace `TopologyByExample.StoneCechNotCDH`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology
open TopologyByExample TopologyByExample.StoneCechNaturals

namespace TopologyByExample.StoneCechNotCDH

/-- `βℕ` is not countable dense homogeneous. -/
theorem not_countableDenseHomogeneousSpace_ultrafilter :
    ¬ CountableDenseHomogeneousSpace (Ultrafilter ℕ) := by
  intro hCDH
  let D₁ : Set (Ultrafilter ℕ) := range (pure : ℕ → Ultrafilter ℕ)
  let p : Ultrafilter ℕ := branchUltrafilter fun _ ↦ false
  have hD₁c : D₁.Countable := countable_range _
  have hD₁d : Dense D₁ := denseRange_pure
  obtain ⟨h, hh⟩ := hCDH.out D₁ (insert p D₁) hD₁c hD₁d (hD₁c.insert p)
    (hD₁d.mono (subset_insert p D₁))
  obtain ⟨q, ⟨n, rfl⟩, hqp⟩ : p ∈ h '' D₁ := hh.symm ▸ mem_insert p D₁
  have hq : IsOpen ({pure n} : Set (Ultrafilter ℕ)) := by
    have hpre : {u : Ultrafilter ℕ | ({n} : Set ℕ) ∈ u} = {pure n} := by
      ext u
      simp only [mem_ofPred_eq, mem_singleton_iff]
      constructor
      · intro hu
        obtain ⟨m, hm, hum⟩ := Ultrafilter.eq_pure_of_finite_mem (finite_singleton n) hu
        rw [mem_singleton_iff] at hm
        exact hm ▸ hum
      · rintro rfl
        simp
    exact hpre ▸ ultrafilter_isOpen_basic {n}
  have hp : IsOpen ({p} : Set (Ultrafilter ℕ)) := by
    rw [← hqp, ← image_singleton]
    exact h.isOpenMap _ hq
  obtain ⟨z, hz, m, rfl⟩ := (mem_closure_iff.1 (hD₁d p)) {p} hp rfl
  rw [mem_singleton_iff] at hz
  have hmem : ({m} : Set ℕ) ∈ p := by rw [← hz]; simp
  exact notMem_branchUltrafilter_of_finite _ (finite_singleton m) hmem

end TopologyByExample.StoneCechNotCDH

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.StoneCechRemainder
section _Consolidated_006

/-!
# Countable intersections in the Stone–Čech remainder

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample.StoneCechRemainder

/-- A member of a free ultrafilter is infinite. -/
theorem infinite_of_mem {p : Ultrafilter ℕ} (hp : (p : Filter ℕ) ≤ cofinite)
    {A : Set ℕ} (hA : A ∈ p) : A.Infinite := by
  intro hf
  exact (Ultrafilter.compl_mem_iff_notMem.mp (hp hf.compl_mem_cofinite)) hA

/-- Almost inclusion preserves membership in a free ultrafilter. -/
theorem mem_of_almostSubset {p : Ultrafilter ℕ} (hp : (p : Filter ℕ) ≤ cofinite)
    {A B : Set ℕ} (hA : A ∈ p) (hAB : AlmostSubset A B) : B ∈ p := by
  have hc : (A \ B)ᶜ ∈ p := hp hAB.compl_mem_cofinite
  exact mem_of_superset (inter_mem hA hc) fun _ hx ↦ by
    by_contra hn
    exact hx.2 ⟨hx.1, hn⟩

/-- Countably many basic neighbourhoods of a free ultrafilter contain a common
nonempty basic open subset of the remainder. The subset need not contain that point. -/
theorem exists_infinite_common_support {p : Ultrafilter ℕ}
    (hp : (p : Filter ℕ) ≤ cofinite) {A : ℕ → Set ℕ} (hA : ∀ n, A n ∈ p) :
    ∃ B : Set ℕ, B.Infinite ∧ ∀ q : Ultrafilter ℕ,
      (q : Filter ℕ) ≤ cofinite → B ∈ q → ∀ n, A n ∈ q := by
  have hi : ∀ n, (⋂ k ≤ n, A k).Infinite := by
    intro n
    apply infinite_of_mem hp
    exact (biInter_mem (finite_Iic n)).mpr (fun k _ ↦ hA k)
  obtain ⟨B, hB, hBA⟩ := exists_infinite_forall_almostSubset_of_nat hi
  exact ⟨B, hB, fun q hq hBq n ↦ mem_of_almostSubset hq hBq (hBA n)⟩

/-- Two countable families whose cross-intersections are finite can be separated
modulo finite sets by a single subset of the naturals. -/
theorem exists_almost_separator (A B : ℕ → Set ℕ)
    (h : ∀ n m, (A n ∩ B m).Finite) :
    ∃ C : Set ℕ, (∀ n, AlmostSubset (A n) C) ∧
      ∀ m, AlmostSubset (B m) Cᶜ := by
  classical
  let C : Set ℕ := ⋃ n, A n \ ⋃ k ≤ n, B k
  refine ⟨C, ?_, ?_⟩
  · intro n
    have hf : (⋃ k ∈ Iic n, A n ∩ B k).Finite :=
      (finite_Iic n).biUnion (fun k _ ↦ h n k)
    apply hf.subset
    rintro x ⟨hx, hxc⟩
    have hm : x ∈ ⋃ k ≤ n, B k := by
      by_contra hn
      exact hxc (mem_iUnion.mpr ⟨n, hx, hn⟩)
    obtain ⟨k, hk, hxb⟩ := mem_iUnion₂.mp hm
    exact mem_iUnion₂.mpr ⟨k, hk, hx, hxb⟩
  · intro m
    have hf : (⋃ n ∈ Iio m, A n ∩ B m).Finite :=
      (finite_Iio m).biUnion (fun n _ ↦ h n m)
    apply hf.subset
    rintro x ⟨hxb, hxc⟩
    have hxc' : x ∈ C := Classical.not_not.mp hxc
    obtain ⟨n, hxa, hxnot⟩ := mem_iUnion.mp hxc'
    have hnm : n < m := by
      by_contra hn
      exact hxnot (mem_iUnion₂.mpr ⟨m, Nat.le_of_not_gt hn, hxb⟩)
    exact mem_iUnion₂.mpr ⟨n, hnm, hxa, hxb⟩

/-- The free-ultrafilter remainder of beta N. -/
abbrev Carrier := {p : Ultrafilter ℕ // (p : Filter ℕ) ≤ cofinite}

/-- A basic clopen subset of the remainder. -/
def basic (A : Set ℕ) : Set Carrier := {p | A ∈ p.val}

/-- The basic sets in the remainder are clopen. -/
theorem isClopen_basic (A : Set ℕ) : IsClopen (basic A) :=
  ⟨(ultrafilter_isClosed_basic A).preimage continuous_subtypeVal,
    (ultrafilter_isOpen_basic A).preimage continuous_subtypeVal⟩

/-- An infinite support gives a nonempty basic set in the remainder. -/
theorem basic_nonempty_iff (A : Set ℕ) : (basic A).Nonempty ↔ A.Infinite := by
  constructor
  · rintro ⟨p, hp⟩
    exact infinite_of_mem p.property hp
  · intro hA
    have := hA.cofinite_inf_principal_neBot
    let p := Ultrafilter.of (cofinite ⊓ 𝓟 A)
    have hp : (p : Filter ℕ) ≤ cofinite ⊓ 𝓟 A := Ultrafilter.of_le _
    exact ⟨⟨p, hp.trans inf_le_left⟩, (hp.trans inf_le_right) (mem_principal_self A)⟩

/-- Finite cross-intersections characterize disjoint basic sets in the remainder. -/
theorem disjoint_basic_iff (A B : Set ℕ) :
    Disjoint (basic A) (basic B) ↔ (A ∩ B).Finite := by
  constructor
  · intro hd
    by_contra hi
    obtain ⟨p, hp⟩ := (basic_nonempty_iff (A ∩ B)).mpr hi
    exact disjoint_left.mp hd (mem_of_superset hp inter_subset_left)
      (mem_of_superset hp inter_subset_right)
  · intro hf
    apply disjoint_left.mpr
    intro p hA hB
    exact infinite_of_mem p.property (inter_mem hA hB) hf

/-- Countable disjoint unions of basic sets admit a clopen separator. -/
theorem exists_clopen_separator (A B : ℕ → Set ℕ)
    (hd : Disjoint (⋃ n, basic (A n)) (⋃ n, basic (B n))) :
    ∃ C : Set Carrier, IsClopen C ∧ (⋃ n, basic (A n)) ⊆ C ∧
      (⋃ n, basic (B n)) ⊆ Cᶜ := by
  have hi : ∀ n m, (A n ∩ B m).Finite := by
    intro n m
    apply (disjoint_basic_iff (A n) (B m)).mp
    exact hd.mono (subset_iUnion (fun k ↦ basic (A k)) n)
      (subset_iUnion (fun k ↦ basic (B k)) m)
  obtain ⟨C, hAC, hBC⟩ := exists_almost_separator A B hi
  refine ⟨basic C, isClopen_basic C, ?_, ?_⟩
  · rintro p hp
    obtain ⟨n, hn⟩ := mem_iUnion.mp hp
    exact mem_of_almostSubset p.property hn (hAC n)
  · rintro p hp
    obtain ⟨n, hn⟩ := mem_iUnion.mp hp
    exact Ultrafilter.compl_mem_iff_notMem.mp (mem_of_almostSubset p.property hn (hBC n))

end TopologyByExample.StoneCechRemainder

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.StoneCechButterflyStep
section _Consolidated_007

/-!
# The countable extension step for butterfly wings

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample.StoneCechRemainder

/-- Basic complements agree with complements of supports. -/
theorem basic_compl (A : Set ℕ) : basic Aᶜ = (basic A)ᶜ := by
  ext p
  exact Ultrafilter.compl_mem_iff_notMem

/-- Basic intersections agree with intersections of supports. -/
theorem basic_inter (A B : Set ℕ) : basic (A ∩ B) = basic A ∩ basic B := by
  ext p
  exact inter_mem_iff

/-- Basic unions agree with unions of supports. -/
theorem basic_union (A B : Set ℕ) : basic (A ∪ B) = basic A ∪ basic B := by
  ext p
  exact Ultrafilter.union_mem_iff

/-- Basic differences agree with differences of supports. -/
theorem basic_sdiff (A B : Set ℕ) : basic (A \ B) = basic A \ basic B := by
  simp only [sdiff_eq_compl_inter, basic_inter, basic_compl]

/-- Countably many basic neighbourhoods have two disjoint nonempty basic subsets,
both avoiding the original point. -/
theorem exists_two_common_basics (p : Carrier) (A : ℕ → Set ℕ)
    (hA : ∀ n, p ∈ basic (A n)) :
    ∃ E F : Set ℕ, (basic E).Nonempty ∧ (basic F).Nonempty ∧
      Disjoint (basic E) (basic F) ∧ p ∉ basic E ∧ p ∉ basic F ∧
      (∀ n, basic E ⊆ basic (A n)) ∧ (∀ n, basic F ⊆ basic (A n)) := by
  obtain ⟨S, hS, hSA⟩ := exists_infinite_common_support p.property hA
  obtain ⟨T, hTS, hT, hTp⟩ := exists_infinite_subset_notMem hS p.val
  let e := hT.natEmbedding
  let E : Set ℕ := range (fun n ↦ (e (2 * n)).val)
  let F : Set ℕ := range (fun n ↦ (e (2 * n + 1)).val)
  have hi (k : ℕ) : Function.Injective (fun n ↦ (e (2 * n + k)).val) := by
    intro m n he
    have := e.injective (Subtype.ext he)
    omega
  have hET : E ⊆ T := by
    rintro _ ⟨n, rfl⟩; exact (e _).property
  have hFT : F ⊆ T := by
    rintro _ ⟨n, rfl⟩; exact (e _).property
  have hEF : Disjoint E F := by
    apply disjoint_left.mpr
    rintro _ ⟨m, rfl⟩ ⟨n, hn⟩
    have := e.injective (Subtype.ext hn)
    omega
  have hEI : E.Infinite := by
    simpa only [Nat.add_zero] using infinite_range_of_injective (hi 0)
  refine ⟨E, F, (basic_nonempty_iff E).mpr hEI,
    (basic_nonempty_iff F).mpr (infinite_range_of_injective (hi 1)), ?_, ?_, ?_, ?_, ?_⟩
  · apply (disjoint_basic_iff E F).mpr
    rw [hEF.inter_eq]
    exact finite_empty
  · exact fun hp ↦ hTp (mem_of_superset hp hET)
  · exact fun hp ↦ hTp (mem_of_superset hp hFT)
  · intro n q hq
    exact hSA q.val q.property (mem_of_superset hq (hET.trans hTS)) n
  · intro n q hq
    exact hSA q.val q.property (mem_of_superset hq (hFT.trans hTS)) n

/-- Extend two countable disjoint wings while covering the complement of a prescribed
basic neighbourhood and meeting that neighbourhood on both sides. -/
theorem butterfly_step (p : Carrier) (A B : ℕ → Set ℕ)
    (hA : ∀ n, p ∉ basic (A n)) (hB : ∀ n, p ∉ basic (B n))
    (hd : Disjoint (⋃ n, basic (A n)) (⋃ n, basic (B n)))
    (N : Set ℕ) (hN : p ∈ basic N) :
    ∃ U V : Set ℕ,
      Disjoint ((⋃ n, basic (A n)) ∪ basic U) ((⋃ n, basic (B n)) ∪ basic V) ∧
      p ∉ basic U ∧ p ∉ basic V ∧
      (basic N)ᶜ ⊆ basic U ∪ basic V ∧
      (basic U ∩ basic N).Nonempty ∧ (basic V ∩ basic N).Nonempty := by
  classical
  have hi : ∀ n m, (A n ∩ B m).Finite := by
    intro n m
    apply (disjoint_basic_iff (A n) (B m)).mp
    exact hd.mono (subset_iUnion (fun k ↦ basic (A k)) n)
      (subset_iUnion (fun k ↦ basic (B k)) m)
  obtain ⟨C, hAC, hBC⟩ := exists_almost_separator A B hi
  have hAK : (⋃ n, basic (A n)) ⊆ basic C := by
    rintro q hq
    obtain ⟨n, hn⟩ := mem_iUnion.mp hq
    exact mem_of_almostSubset q.property hn (hAC n)
  have hBK : (⋃ n, basic (B n)) ⊆ (basic C)ᶜ := by
    rintro q hq
    obtain ⟨n, hn⟩ := mem_iUnion.mp hq
    exact Ultrafilter.compl_mem_iff_notMem.mp (mem_of_almostSubset q.property hn (hBC n))
  let T : ℕ → Set ℕ := fun n ↦ (N ∩ (A n)ᶜ) ∩ (B n)ᶜ
  have hT : ∀ n, p ∈ basic (T n) := by
    intro n
    exact inter_mem (inter_mem hN (Ultrafilter.compl_mem_iff_notMem.mpr (hA n)))
      (Ultrafilter.compl_mem_iff_notMem.mpr (hB n))
  obtain ⟨E, F, hE, hF, hEF, hpE, hpF, hET, hFT⟩ := exists_two_common_basics p T hT
  have he (q : Carrier) (hq : q ∈ basic E) :
      q ∈ basic N ∧ q ∉ ⋃ n, basic (A n) ∧ q ∉ ⋃ n, basic (B n) := by
    have ht (n) := hET n hq
    simp only [T, basic_inter, basic_compl, mem_inter_iff, mem_compl_iff] at ht
    exact ⟨(ht 0).1.1, fun ha ↦ by
      obtain ⟨n, hn⟩ := mem_iUnion.mp ha
      exact (ht n).1.2 hn, fun hb ↦ by
      obtain ⟨n, hn⟩ := mem_iUnion.mp hb
      exact (ht n).2 hn⟩
  have hf (q : Carrier) (hq : q ∈ basic F) :
      q ∈ basic N ∧ q ∉ ⋃ n, basic (A n) ∧ q ∉ ⋃ n, basic (B n) := by
    have ht (n) := hFT n hq
    simp only [T, basic_inter, basic_compl, mem_inter_iff, mem_compl_iff] at ht
    exact ⟨(ht 0).1.1, fun ha ↦ by
      obtain ⟨n, hn⟩ := mem_iUnion.mp ha
      exact (ht n).1.2 hn, fun hb ↦ by
      obtain ⟨n, hn⟩ := mem_iUnion.mp hb
      exact (ht n).2 hn⟩
  refine ⟨(C \ N) ∪ E, (Cᶜ \ N) ∪ F, ?_⟩
  simp only [basic_union, basic_sdiff, basic_compl]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · apply disjoint_left.mpr
    intro q hqA hqB
    rcases hqA with ha | ha | ha
    · rcases hqB with hb | hb | hb
      · exact hBK hb (hAK ha)
      · exact hb.1 (hAK ha)
      · exact (hf q hb).2.1 ha
    · rcases hqB with hb | hb | hb
      · exact hBK hb ha.1
      · exact hb.1 ha.1
      · exact ha.2 (hf q hb).1
    · rcases hqB with hb | hb | hb
      · exact (he q ha).2.2 hb
      · exact hb.2 (he q ha).1
      · exact disjoint_left.mp hEF ha hb
  · simp only [mem_union, Set.mem_sdiff]
    exact fun h ↦ h.elim (fun h ↦ h.2 hN) hpE
  · simp only [mem_union, Set.mem_sdiff]
    exact fun h ↦ h.elim (fun h ↦ h.2 hN) hpF
  · intro q hq
    by_cases hc : q ∈ basic C
    · exact Or.inl (Or.inl ⟨hc, hq⟩)
    · exact Or.inr (Or.inl ⟨hc, hq⟩)
  · obtain ⟨q, hq⟩ := hE
    exact ⟨q, Or.inr hq, (he q hq).1⟩
  · obtain ⟨q, hq⟩ := hF
    exact ⟨q, Or.inr hq, (hf q hq).1⟩

/-- The butterfly extension step also applies to an arbitrary countable set of
previous stages, including an empty initial segment. -/
theorem butterfly_step_countable {ι : Type*} [Countable ι] (p : Carrier)
    (A B : ι → Set ℕ)
    (hA : ∀ i, p ∉ basic (A i)) (hB : ∀ i, p ∉ basic (B i))
    (hd : Disjoint (⋃ i, basic (A i)) (⋃ i, basic (B i)))
    (N : Set ℕ) (hN : p ∈ basic N) :
    ∃ U V : Set ℕ,
      Disjoint ((⋃ i, basic (A i)) ∪ basic U) ((⋃ i, basic (B i)) ∪ basic V) ∧
      p ∉ basic U ∧ p ∉ basic V ∧
      (basic N)ᶜ ⊆ basic U ∪ basic V ∧
      (basic U ∩ basic N).Nonempty ∧ (basic V ∩ basic N).Nonempty := by
  obtain ⟨e, he⟩ := exists_surjective_nat (Option ι)
  have heq (D : ι → Set ℕ) :
      (⋃ n, basic ((e n).elim ∅ D)) = ⋃ i, basic (D i) := by
    ext q
    constructor
    · intro hq
      obtain ⟨n, hn⟩ := mem_iUnion.mp hq
      cases hen : e n with
      | none => simp [hen, basic] at hn
      | some i => exact mem_iUnion.mpr ⟨i, by simpa [hen] using hn⟩
    · intro hq
      obtain ⟨i, hi⟩ := mem_iUnion.mp hq
      obtain ⟨n, hn⟩ := he (some i)
      exact mem_iUnion.mpr ⟨n, by simpa [hn] using hi⟩
  have ha : ∀ n, p ∉ basic ((e n).elim ∅ A) := by
    intro n
    cases hen : e n with
    | none => simp [basic]
    | some i => exact hA i
  have hb : ∀ n, p ∉ basic ((e n).elim ∅ B) := by
    intro n
    cases hen : e n with
    | none => simp [basic]
    | some i => exact hB i
  have hd' : Disjoint (⋃ n, basic ((e n).elim ∅ A))
      (⋃ n, basic ((e n).elim ∅ B)) := by
    simpa only [heq] using hd
  simpa only [heq] using butterfly_step p _ _ ha hb hd' N hN

end TopologyByExample.StoneCechRemainder

end

end _Consolidated_007
