/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlmostDisjointMotion.Topology
import Mathlib.Order.Filter.Ultrafilter.Basic
import Mathlib.Tactic

/-!
# A filter for which inversion is discontinuous

The sets whose translates by a finite group all belong to a free ultrafilter form a filter. In the
topology given by this filter the compact sets meet the reserved set in finite sets, and inversion
of homeomorphisms is not continuous for the compact-open topology.

The argument adapts parts of `MotionFrame` and `MotionSpace`, written by Claude Opus 5.6
(Anthropic's AI model) working under the direction of Deklan Webster.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver. Reorganised as a library module by Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace
open scoped Pointwise

namespace TopologyByExample.AlmostDisjointMotion

noncomputable section

namespace Reserve

open Schedules

variable {G X : Type} [Group G] [MulAction G X] {Φ : Relative G X}
  {𝒟 : Set (Set X)} {E : Set X} {F : Filter X}

theorem split {A : Set X} (ha : A.Infinite) (u : Ultrafilter X) :
    ∃ B ⊆ A, B.Infinite ∧ Bᶜ ∈ u := by
  let f := ha.natEmbedding A
  let b (n : ℕ) := (f (2 * n)).val
  let c (n : ℕ) := (f (2 * n + 1)).val
  have hb : Injective b := fun m n e ↦ by
    have he : 2 * m = 2 * n := f.injective (Subtype.ext e)
    omega
  have hc : Injective c := fun m n e ↦ by
    have he : 2 * m + 1 = 2 * n + 1 := f.injective (Subtype.ext e)
    omega
  by_cases h : range b ∈ u
  · refine ⟨range c, range_subset_iff.2 fun _ ↦ (f _).property,
      infinite_range_of_injective hc, mem_of_superset h ?_⟩
    rintro _ ⟨m, rfl⟩ ⟨n, he⟩
    have h1 : 2 * n + 1 = 2 * m := f.injective (Subtype.ext he)
    omega
  · exact ⟨range b, range_subset_iff.2 fun _ ↦ (f _).property,
      infinite_range_of_injective hb, Ultrafilter.compl_mem_iff_notMem.2 h⟩

/-- Every infinite set has an infinite subset whose complement belongs to the filter. -/
def Tall (F : Filter X) : Prop := ∀ A : Set X, A.Infinite → ∃ B ⊆ A, B.Infinite ∧ Bᶜ ∈ F

/-- The sets all of whose translates under the first finite group belong to the ultrafilter. -/
def averaged (Φ : Relative G X) (u : Ultrafilter X) : Filter X where
  sets := {A | ∀ k ∈ Φ.lev 0, (fun x ↦ k • x) ⁻¹' A ∈ u}
  univ_sets := fun _ _ ↦ univ_mem
  sets_of_superset h h' g hg := mem_of_superset (h g hg) (preimage_mono h')
  inter_sets h h' g hg := inter_mem (h g hg) (h' g hg)

theorem tall_avg (Φ : Relative G X) (u : Ultrafilter X) : Tall (averaged Φ u) := by
  have step (S : Set G) (hS : S.Finite) : ∀ A : Set X, A.Infinite →
      ∃ B ⊆ A, B.Infinite ∧ ∀ k ∈ S, (fun x ↦ k • x) ⁻¹' Bᶜ ∈ u := by
    induction S, hS using Set.Finite.induction_on with
    | empty => exact fun A hA ↦ ⟨A, subset_rfl, hA, by simp⟩
    | @insert g S _ _ ih =>
      intro A hA
      obtain ⟨B, hB, hB', h⟩ := ih A hA
      obtain ⟨C, hC, hC', hc⟩ := split hB' (u.map (fun x ↦ g • x))
      refine ⟨C, hC.trans hB, hC', ?_⟩
      rintro k (rfl | hk)
      · exact hc
      · exact mem_of_superset (h k hk) (preimage_mono (compl_subset_compl.2 hC))
  exact step _ (Φ.fin 0)

theorem filter_exists (H : Protected Φ 𝒟 E) :
    ∃ F : Filter X, F.NeBot ∧ E ∈ F ∧ F ≤ cofinite ∧ Invariant Φ F ∧ Tall F := by
  obtain ⟨u, hu⟩ := exists_ultrafilter_iff.2
    (frequently_mem_iff_neBot.1 H.inf.frequently_cofinite)
  have he : E ∈ u := le_principal_iff.1 (hu.trans inf_le_right)
  have h1 : (u : Filter X) ≤ cofinite := hu.trans inf_le_left
  refine ⟨averaged Φ u, ?_, ?_, ?_, ?_, tall_avg Φ u⟩
  · refine neBot_of_le (f := (u : Filter X)) ?_
    intro A hA
    change A ∈ u
    simpa only [one_smul, preimage_id'] using hA 1 (one_mem _)
  · exact fun k hk ↦ mem_of_superset he (fun _ h ↦ H.inv k hk _ h)
  · intro A hA k _
    apply h1
    rw [mem_cofinite, ← preimage_compl]
    exact (mem_cofinite.1 hA).preimage (MulAction.injective k).injOn
  · intro g hg A hA k hk
    have h := hA (g * k) (mul_mem hg hk)
    simpa only [mul_smul, preimage_preimage] using h

theorem compact_finite [t : TopologicalSpace X] (ht : t = motionTopology 𝒟 E F)
    (hF : Tall F) {K : Set X} (hk : IsCompact K) : (K ∩ E).Finite := by
  by_contra h
  obtain ⟨A, ha, hA, hthin⟩ := hF _ h
  have h1 : Thin E F A := ⟨ha.trans inter_subset_right, hthin⟩
  exact hA ((thin_compact ht h1 hk).subset fun x hx ↦ ⟨(ha hx).1, hx⟩)

variable [t : TopologicalSpace X] (H : Protected Φ 𝒟 E) (ht : t = motionTopology 𝒟 E F)
  (hi : Invariant Φ F)
include H ht hi

theorem displace [F.NeBot] (hE : E ∈ F) (hF : F ≤ cofinite)
    {A : Set X} (hA : Thin E F A) (hinf : A.Infinite)
    {C L : Set X} (hC : Small 𝒟 C) (hL : Thin E F L) :
    ∃ f : X ≃ₜ X, ¬MapsTo f.symm Eᶜ Aᶜ ∧
      ∀ K, K ∩ E ⊆ C → ∀ U, Uᶜ ⊆ C ∪ L → K ⊆ U → MapsTo f K U := by
  obtain ⟨y, hy, hyC⟩ := not_subset.1 (show ¬A ⊆ C from fun h ↦
    hinf ((inter_finite H hC).subset (subset_inter h hA.1)))
  obtain ⟨w, ⟨hw, hwC⟩, hw'⟩ := Filter.nonempty_of_mem
    (inter_mem (inter_mem hE (hF (inter_finite H hC).compl_mem_cofinite)) (hA.union hL).2)
  have hwC' : w ∉ C := fun h ↦ hwC ⟨h, hw⟩
  have hwy : w ≠ y := fun h ↦ hw' (.inl (h.symm ▸ hy))
  obtain ⟨z, hzC, hzE⟩ := outside H hC
  obtain ⟨g, hg, hf, he⟩ := H.move C hC w hwC' y hyC
  have hgy : g • y ∉ C := fun h ↦ hyC
    ((show y = g • y from MulAction.injective g (hf _ h).symm) ▸ h)
  have hny : y ≠ g • y := fun e ↦ hwy (MulAction.injective g (hg.trans e))
  obtain ⟨k, hk, hf', he'⟩ := H.move C hC (g • y) hgy z hzC
  let f := moved H ht hi (k * g)
  have hfy : f y = z := (mul_smul k g y).trans hk
  have hfw : f w = y := by
    change (k * g) • w = y
    rw [mul_smul, hg, he' y (hA.1 hy) hny (fun e ↦ hzE (e ▸ hA.1 hy))]
  have hfix (x : X) (hx : x ∈ C ∪ L) (hne : x ≠ y) : f x = x := by
    change (k * g) • x = x
    rw [mul_smul]
    rcases hx with hx | hx
    · rw [hf _ hx, hf' _ hx]
    have hxw : x ≠ w := fun e ↦ hw' (.inr (e ▸ hx))
    have hxe := hL.1 hx
    have h1 := he x hxe hxw hne
    rw [h1, he' x hxe (fun e ↦ hne (MulAction.injective g (h1.trans e)))
      (fun e ↦ hzE (e ▸ hxe))]
  refine ⟨f, fun h ↦ ?_, ?_⟩
  · have h1 := h (show z ∈ Eᶜ from hzE)
    rw [← hfy, f.symm_apply_apply] at h1
    exact h1 hy
  intro K hK U hU hKU x hx
  by_contra hn
  by_cases h : f x = y
  · have e := f.injective (h.trans hfw.symm)
    exact hwC' (hK ⟨e ▸ hx, hw⟩)
  · have e := f.injective (hfix (f x) (hU hn) h)
    exact hn (e.symm ▸ hKU hx)

theorem not_group [F.NeBot] (he : E ∈ F) (hu : F ≤ cofinite)
    (hF : Tall F) : ¬CompactOpenHomeoGroup X := by
  intro hc
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  have hi₀ : Topology.IsInducing (Homeomorph.toContinuousMap : (X ≃ₜ X) → C(X, X)) := ⟨rfl⟩
  obtain ⟨A, ha, hA, htA⟩ := hF _ H.inf
  have hthin : Thin E F A := ⟨ha, htA⟩
  let I := {p : Set X × Set X // Small 𝒟 p.1 ∧ Thin E F p.2}
  have : Nonempty I := ⟨⟨(∅, ∅), small_of_finite _ finite_empty, thin_empty⟩⟩
  have : IsDirectedOrder I := by
    refine ⟨fun i j ↦ ⟨⟨(i.val.1 ∪ j.val.1, i.val.2 ∪ j.val.2),
      i.property.1.union j.property.1, i.property.2.union j.property.2⟩, ?_, ?_⟩⟩
    · exact ⟨subset_union_left, subset_union_left⟩
    · exact ⟨subset_union_right, subset_union_right⟩
  choose f hf hf' using fun i : I ↦ displace H ht hi he hu hthin hA i.property.1 i.property.2
  have hlim : Tendsto f atTop (𝓝 (Homeomorph.refl X)) := by
    apply hi₀.tendsto_nhds_iff.2
    refine ContinuousMap.tendsto_nhds_compactOpen.2 fun K hK U hU hKU ↦ ?_
    rcases K.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
    · exact Eventually.of_forall fun _ _ h ↦ absurd h (notMem_empty _)
    obtain ⟨C, L, hC, hL, -, hs⟩ :=
      cover ht hU.isClosed_compl (x := x) (notMem_compl_iff.2 (hKU hx))
    have h1 := compact_finite ht hF hK
    let j : I := ⟨(C ∪ (K ∩ E), L), hC.union (small_of_finite _ h1), hL⟩
    filter_upwards [eventually_ge_atTop j] with i hi'
    exact hf' i K (subset_union_right.trans hi'.1) U
      (hs.trans (union_subset_union (subset_union_left.trans hi'.1) hi'.2)) hKU
  have hlim' := hi₀.tendsto_nhds_iff.1
    ((hc.continuous_symm.tendsto (Homeomorph.refl X)).comp hlim)
  have hK : IsCompact Eᶜ := compact H ht (by simp)
  obtain ⟨i, hi'⟩ := (ContinuousMap.tendsto_nhds_compactOpen.1 hlim' Eᶜ hK Aᶜ
    (closed_thin ht hthin).isOpen_compl (fun _ hx e ↦ hx (ha e))).exists
  exact hf i hi'

end Reserve

end

end TopologyByExample.AlmostDisjointMotion
