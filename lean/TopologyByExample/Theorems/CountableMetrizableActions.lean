/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import Mathlib.Topology.Metrizable.Basic
import TopologyByExample.Theorems.HomeomorphismGroupExamples2
import TopologyByExample.Theorems.HomeomorphismGroupOperators
import TopologyByExample.Theorems.SierpinskiRationals

/-!
# Homeomorphisms of infinite countable metrizable spaces

An infinite countable metrizable space with infinitely many isolated points contains a sequence of
isolated points that converges or is closed and discrete. Every permutation of its terms extends to
a homeomorphism that fixes all other points. If there are finitely many isolated points, the other
points form a clopen copy of the rationals. In both cases the homeomorphism group is uncountable and
nonabelian and has an element of infinite order.

## Main statements

* `CountableMetrizable.finite_of_countable`, `CountableMetrizable.finite_of_torsion` and
  `CountableMetrizable.finite_of_abelian`: a countable metrizable space whose homeomorphism group is
  countable, torsion or abelian is finite.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.CountableMetrizable

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Every permutation of the terms of the sequence extends to a homeomorphism. -/
private def Permutable (a : ℕ → X) : Prop :=
  Function.Injective a ∧ ∀ σ : Equiv.Perm ℕ, ∃ f : X ≃ₜ X, ∀ n, f (a n) = a (σ n)

private theorem permutable_of_isOpen {a : ℕ → X} (ha : Function.Injective a)
    (ho : ∀ n, IsOpen ({a n} : Set X))
    (hx : ∀ x, x ∉ range a → Tendsto a atTop (𝓝 x) ∨ ∃ V ∈ 𝓝 x, ∀ n, a n ∉ V)
    [T1Space X] : Permutable a := by
  classical
  let e : ℕ ≃ {x // x ∈ range a} := Equiv.ofInjective a ha
  have hv (σ : Equiv.Perm ℕ) (n : ℕ) : σ.extendDomain e (a n) = a (σ n) :=
    σ.extendDomain_apply_image e n
  have hn (σ : Equiv.Perm ℕ) (x : X) (h : x ∉ range a) : σ.extendDomain e x = x :=
    σ.extendDomain_apply_not_subtype e h
  have hc (σ : Equiv.Perm ℕ) : Continuous (σ.extendDomain e) := by
    refine continuous_iff_continuousAt.mpr fun x ↦ ?_
    by_cases h : x ∈ range a
    · obtain ⟨n, rfl⟩ := h
      rw [ContinuousAt, isOpen_singleton_iff_nhds_eq_pure _ |>.mp (ho n)]
      exact tendsto_pure_nhds _ _
    rw [ContinuousAt, hn σ x h]
    rcases hx x h with ht | ⟨V, hV, hVa⟩
    · intro V hV
      have hf : {n | a (σ n) ∉ V}.Finite := by
        have := (ht.comp σ.injective.nat_tendsto_atTop).eventually hV
        rw [← Nat.cofinite_eq_atTop] at this
        exact this
      have hO : (a '' {n | a (σ n) ∉ V})ᶜ ∈ 𝓝 x :=
        (hf.image a).isClosed.isOpen_compl.mem_nhds fun ⟨n, _, hn⟩ ↦ h ⟨n, hn⟩
      rw [mem_map]
      filter_upwards [hV, hO] with y hy hyO
      by_cases hya : y ∈ range a
      · obtain ⟨n, rfl⟩ := hya
        rw [mem_preimage, hv]
        by_contra hn
        exact hyO ⟨n, hn, rfl⟩
      · rwa [mem_preimage, hn σ y hya]
    · refine tendsto_id.congr' ?_
      filter_upwards [hV] with y hy
      exact (hn σ y fun ⟨n, h⟩ ↦ hVa n (h ▸ hy)).symm
  exact ⟨ha, fun σ ↦ ⟨⟨σ.extendDomain e, hc σ, hc σ.symm⟩, hv σ⟩⟩

private theorem exists_permutable [MetrizableSpace X] {S : Set X} (hS : S.Infinite)
    (ho : ∀ x ∈ S, IsOpen ({x} : Set X)) : ∃ a : ℕ → X, Permutable a := by
  let := metrizableSpaceMetric X
  by_cases h : ∃ p, p ∈ closure (S \ {p})
  · obtain ⟨p, hp⟩ := h
    obtain ⟨u, hu, hup⟩ := mem_closure_iff_seq_limit.mp hp
    have hpos (n : ℕ) : 0 < dist (u n) p := dist_pos.mpr (hu n).2
    have hd : Tendsto (fun n ↦ (dist (u n) p)⁻¹) atTop atTop := by
      refine tendsto_inv_nhdsGT_zero.comp (tendsto_nhdsWithin_iff.mpr ⟨?_, .of_forall hpos⟩)
      exact tendsto_iff_dist_tendsto_zero.mp hup
    obtain ⟨φ, hφ, hm⟩ := strictMono_subseq_of_tendsto_atTop hd
    have hlim : Tendsto (u ∘ φ) atTop (𝓝 p) := hup.comp hφ.tendsto_atTop
    refine ⟨u ∘ φ, permutable_of_isOpen (fun m n hmn ↦ hm.injective ?_) (fun n ↦ ho _ (hu _).1)
      fun x hx ↦ ?_⟩
    · simp only [Function.comp_apply] at hmn ⊢
      rw [hmn]
    · by_cases hxp : x = p
      · exact Or.inl (hxp ▸ hlim)
      refine Or.inr ⟨(insert p (range (u ∘ φ)))ᶜ, ?_, fun n h ↦ h (Or.inr ⟨n, rfl⟩)⟩
      exact hlim.isCompact_insert_range.isClosed.isOpen_compl.mem_nhds
        (by rintro (h | h); exacts [hxp h, hx h])
  · push Not at h
    let a := hS.natEmbedding
    refine ⟨fun n ↦ a n, permutable_of_isOpen (Subtype.val_injective.comp a.injective)
      (fun n ↦ ho _ (a n).prop) fun x hx ↦ Or.inr ⟨_, isClosed_closure.isOpen_compl.mem_nhds (h x),
        fun n hn ↦ hn (subset_closure ⟨(a n).prop, fun hxn ↦ hx ⟨n, hxn⟩⟩)⟩⟩

private theorem dichotomy [Countable X] [MetrizableSpace X] [Infinite X] :
    (∃ a : ℕ → X, Permutable a) ∨ ∃ F : Set X, Nonempty (X ≃ₜ F ⊕ ℚ) := by
  classical
  let S : Set X := {x | IsOpen ({x} : Set X)}
  by_cases hS : S.Infinite
  · exact Or.inl (exists_permutable hS fun _ h ↦ h)
  have hF : S.Finite := not_infinite.mp hS
  have hcl : IsClopen S := ⟨hF.isClosed, by
    rw [← biUnion_of_singleton S]; exact isOpen_biUnion fun x hx ↦ hx⟩
  have hinf : Sᶜ.Infinite := hF.infinite_compl
  have : Nonempty ↥Sᶜ := hinf.nonempty.to_subtype
  obtain ⟨e⟩ := SierpinskiRationals.nonempty_homeomorph_rat (X := ↥Sᶜ) fun x hx ↦ x.prop <| by
    have := hcl.compl.isOpen.isOpenMap_subtypeVal _ hx
    rwa [image_singleton] at this
  have hc : Continuous (Equiv.Set.sumCompl S) :=
    continuous_sum_dom.mpr ⟨continuous_subtypeVal, continuous_subtypeVal⟩
  have ho : IsOpenMap (Equiv.Set.sumCompl S) :=
    isOpenMap_sum.mpr ⟨hcl.isOpen.isOpenMap_subtypeVal, hcl.compl.isOpen.isOpenMap_subtypeVal⟩
  exact Or.inr ⟨S, ⟨((Equiv.Set.sumCompl S).toHomeomorphOfContinuousOpen hc ho).symm.trans
    ((Homeomorph.refl S).sumCongr e)⟩⟩

variable [Countable X] [MetrizableSpace X]

/-- A countable metrizable space with a countable homeomorphism group is finite. -/
theorem finite_of_countable [CountableHomeomorphismGroup X] : Finite X := by
  by_contra h
  have : Infinite X := not_finite_iff_infinite.mp h
  rcases dichotomy (X := X) with ⟨a, ha, h⟩ | ⟨F, ⟨e⟩⟩
  · choose Φ hΦ using h
    have hi : Function.Injective Φ := fun σ τ hst ↦ Equiv.ext fun n ↦ ha <| by
      rw [← hΦ, ← hΦ, hst]
    have := CountableHomeomorphismGroup.out (X := X)
    have := hi.countable
    let e : ℕ × Bool ≃ ℕ := (Equiv.prodComm _ _).trans Equiv.boolProdNatEquivNat
    let g (s : ℕ → Bool) : Equiv.Perm ℕ := e.permCongr <|
      Function.Involutive.toPerm (fun z ↦ (z.1, z.2 ^^ s z.1)) fun z ↦ by simp
    have hg : Function.Injective g := fun s t hst ↦ funext fun n ↦ by
      have := congrArg (fun σ : Equiv.Perm ℕ ↦ (e.symm (σ (e (n, false)))).2) hst
      simp only [g, Equiv.permCongr_apply, Equiv.symm_apply_apply] at this
      have h : (false ^^ s n) = (false ^^ t n) := this
      simpa using h
    have hu : ¬ Countable (ℕ → Bool) := by
      rw [← Cardinal.mk_le_aleph0_iff, not_le]
      simpa using Cardinal.cantor Cardinal.aleph0
    exact hu hg.countable
  · have := (Homeomorph.countableHomeomorphismGroup_iff e).mp inferInstance
    exact HomeoGroups.rat_not_countableHomeo (HomeoGroups.sum_countableHomeo_reflects (X := F)).2

/-- A countable metrizable space with a torsion homeomorphism group is finite. -/
theorem finite_of_torsion [TorsionHomeomorphismGroup X] : Finite X := by
  by_contra h
  have : Infinite X := not_finite_iff_infinite.mp h
  rcases dichotomy (X := X) with ⟨a, ha, h⟩ | ⟨F, ⟨e⟩⟩
  · let σ : Equiv.Perm ℕ := Equiv.intEquivNat.permCongr (Equiv.addRight 1)
    obtain ⟨f, hf⟩ := h σ
    obtain ⟨n, hn, hfn⟩ := TorsionHomeomorphismGroup.out f
    have key (m : ℕ) : f^[m] (a (Equiv.intEquivNat 0)) = a (Equiv.intEquivNat m) := by
      induction m with
      | zero => simp
      | succ m ih =>
        rw [Function.iterate_succ_apply', ih, hf]
        simp [σ, Equiv.permCongr_apply]
    have := key n
    rw [hfn, id] at this
    have := Equiv.intEquivNat.injective (ha this)
    lia
  · have := (Homeomorph.torsionHomeomorphismGroup_iff e).mp inferInstance
    exact HomeoGroups.rat_not_torsion (HomeoGroups.sum_torsion_reflects (X := F)).2

/-- A countable metrizable space with an abelian homeomorphism group is finite. -/
theorem finite_of_abelian [AbelianHomeomorphismGroup X] : Finite X := by
  by_contra h
  have : Infinite X := not_finite_iff_infinite.mp h
  rcases dichotomy (X := X) with ⟨a, ha, h⟩ | ⟨F, ⟨e⟩⟩
  · obtain ⟨f, hf⟩ := h (Equiv.swap 0 1)
    obtain ⟨g, hg⟩ := h (Equiv.swap 1 2)
    have := congrArg (fun k : X ≃ₜ X ↦ k (a 0)) (AbelianHomeomorphismGroup.out f g)
    simp only [Homeomorph.trans_apply, hf, hg] at this
    exact absurd (ha this) (by decide)
  · have := (Homeomorph.abelianHomeomorphismGroup_iff e).mp inferInstance
    have h := (HomeoGroups.sum_abelian_reflects (X := F) (Y := ℚ)).2.out
    have := congrArg (fun k : ℚ ≃ₜ ℚ ↦ k 0)
      (h (Homeomorph.addRight 1) (Homeomorph.mulLeft₀ 2 two_ne_zero))
    norm_num at this

end TopologyByExample.CountableMetrizable
