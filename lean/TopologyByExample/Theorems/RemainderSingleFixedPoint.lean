/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LeafBundle033
public import TopologyByExample.Theorems.SparseTwin006
public import TopologyByExample.Theorems.TinyBundle022

/-!
# An autohomeomorphism of `ℕ*` with exactly one fixed point, under CH

Let `σ` be the autohomeomorphism of `ℕ* = βℕ \ ℕ` induced by swapping `2n` and `2n + 1`. It is an
involution without fixed points. Let `p` be a P-point. The pair `{p, σ p}` is a nowhere dense closed
P-set, so under CH the space obtained by collapsing it to a point is again homeomorphic to `ℕ*`.
Since `σ` preserves the pair, it induces an autohomeomorphism of the quotient, whose only fixed
point is the collapsed one.

By Katětov's theorem a self-map of `ℕ` that fixes an ultrafilter is the identity on one of its
members. If the ultrafilter is free, the map fixes infinitely many free ultrafilters. So the
autohomeomorphism is not induced by any self-map of `ℕ`.

## Main results

* `StoneCechRemainder.exists_homeomorph_unique_fixed_of_ch`
* `StoneCechRemainder.exists_homeomorph_not_map_of_ch`

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology Cardinal
open scoped OnePoint

namespace TopologyByExample.StoneCechRemainder

/-- The autohomeomorphism of `ℕ*` induced by the swap of adjacent integers. -/
private noncomputable def swapHomeo : StoneCechRemainder ≃ₜ StoneCechRemainder :=
  NovakInvolution.homeomorph.subtype HomeoGroups.extension_nonprincipal_iff

private theorem swapHomeo_ne (p : StoneCechRemainder) : swapHomeo p ≠ p :=
  fun h ↦ NovakInvolution.extension_ne p.val (congrArg Subtype.val h)

private theorem swapHomeo_swapHomeo (p : StoneCechRemainder) : swapHomeo (swapHomeo p) = p :=
  Subtype.ext (NovakInvolution.extension_involutive p.val)

/-- An infinite member of a free ultrafilter belongs to two different free ultrafilters. -/
private theorem exists_ne_mem (p : StoneCechRemainder) {W : Set ℕ} (hW : W ∈ p.val) :
    ∃ q : StoneCechRemainder, q ≠ p ∧ W ∈ q.val := by
  have hfree := (not_mem_range_pure_iff_le_cofinite p.val).1 p.property
  have hinf : W.Infinite := fun hf ↦
    Ultrafilter.compl_notMem_iff.2 hW (hfree hf.compl_mem_cofinite)
  obtain ⟨A, hA, B, hB, hd, hu⟩ : ∃ A : Set ℕ, A.Infinite ∧ ∃ B : Set ℕ, B.Infinite ∧
      Disjoint A B ∧ A ∪ B = W := by
    let e := hinf.natEmbedding
    let A : Set ℕ := range fun n ↦ (e (2 * n) : ℕ)
    have hAW : A ⊆ W := by rintro _ ⟨n, rfl⟩; exact (e _).property
    refine ⟨A, infinite_range_of_injective fun a b h ↦ ?_, W \ A, ?_, disjoint_sdiff_right,
      union_sdiff_cancel hAW⟩
    · have := e.injective (Subtype.ext h)
      omega
    · refine (infinite_range_of_injective (f := fun n ↦ (e (2 * n + 1) : ℕ)) fun a b h ↦ ?_).mono ?_
      · have := e.injective (Subtype.ext h)
        omega
      · rintro _ ⟨n, rfl⟩
        refine ⟨(e _).property, ?_⟩
        rintro ⟨m, hm⟩
        have := e.injective (Subtype.ext hm)
        omega
  have key : ∀ C : Set ℕ, C.Infinite → C ⊆ W → C ∉ p.val →
      ∃ q : StoneCechRemainder, q ≠ p ∧ W ∈ q.val := by
    intro C hC hCW hCp
    have := hC.cofinite_inf_principal_neBot
    let u := Ultrafilter.of (cofinite ⊓ 𝓟 C)
    have hu : (u : Filter ℕ) ≤ cofinite ⊓ 𝓟 C := Ultrafilter.of_le _
    have hCu : C ∈ u := hu (mem_inf_of_right (mem_principal_self C))
    refine ⟨⟨u, (not_mem_range_pure_iff_le_cofinite u).2 (hu.trans inf_le_left)⟩, ?_,
      mem_of_superset hCu hCW⟩
    rintro rfl
    exact hCp hCu
  by_cases hAp : A ∈ p.val
  · refine key B hB (hu ▸ subset_union_right) fun hBp ↦ ?_
    have := inter_mem hAp hBp
    rw [hd.inter_eq] at this
    exact p.val.empty_notMem this
  · exact key A hA (hu ▸ subset_union_left) hAp

/-- `ℕ*` has no isolated points. -/
private theorem interior_pair (p q : StoneCechRemainder) :
    interior ({p, q} : Set StoneCechRemainder) = ∅ := by
  have : ∀ x : StoneCechRemainder, (𝓝[≠] x).NeBot := by
    intro x
    rw [← mem_closure_iff_nhdsWithin_neBot, closure_compl, mem_compl_iff,
      mem_interior_iff_mem_nhds]
    intro hx
    obtain ⟨S, hS, hSx⟩ := (mem_nhds_induced Subtype.val x _).1 hx
    obtain ⟨T, ⟨W, rfl⟩, hxT, hTS⟩ := ultrafilterBasis_is_basis.mem_nhds_iff.1 hS
    obtain ⟨y, hy, hyW⟩ := exists_ne_mem x hxT
    exact hy (hSx (hTS hyW))
  rw [interior_eq_empty_iff_dense_compl, compl_eq_univ_sdiff]
  exact dense_univ.sdiff_finite (toFinite _)

/-- Assuming CH, there is an autohomeomorphism of `ℕ*` with exactly one fixed point. -/
theorem exists_homeomorph_unique_fixed_of_ch (hCH : continuum.{0} = aleph 1) :
    ∃ h : StoneCechRemainder ≃ₜ StoneCechRemainder, ∃! p, h p = p := by
  obtain ⟨p, hp, -⟩ := exists_pPoint_nonnormal_puncture hCH
  let F : Set StoneCechRemainder := {p, swapHomeo p}
  have hF : IsClosed F := (Set.toFinite F).isClosed
  have hn : F.Nonempty := ⟨p, Or.inl rfl⟩
  have hP : SpecialPoints.IsPSet F := by
    have h1 : CountableInterFilter (𝓝 p) := hp
    have h2 : CountableInterFilter (𝓝 (swapHomeo p)) := hp.homeomorph swapHomeo
    change CountableInterFilter (𝓝ˢ ({p, swapHomeo p} : Set _))
    rw [nhdsSet_insert, nhdsSet_singleton]
    infer_instance
  obtain ⟨⟨e⟩, -⟩ := ClosedSetCollapse.exists_homeomorph_remainder hCH hF hn hP
    (interior_pair _ _)
  have hmem : ∀ x, x ∈ Fᶜ ↔ swapHomeo x ∈ Fᶜ := by
    intro x
    refine not_congr ⟨?_, ?_⟩
    · rintro (rfl | rfl)
      · exact Or.inr rfl
      · exact Or.inl (swapHomeo_swapHomeo p)
    · rintro (h | h)
      · exact Or.inr (by rw [← h]; exact (swapHomeo_swapHomeo x).symm)
      · exact Or.inl (swapHomeo.injective h)
  let s : ↥(Fᶜ) ≃ₜ ↥(Fᶜ) := swapHomeo.subtype hmem
  let t : ClosedSetCollapse.Space F ≃ₜ ClosedSetCollapse.Space F := s.onePointCongr
  have ht : ∀ y, t y = y ↔ y = ∞ := by
    intro y
    induction y using OnePoint.rec with
    | infty => simp [t]
    | coe y =>
      refine iff_of_false (fun h ↦ ?_) (OnePoint.coe_ne_infty y)
      exact swapHomeo_ne y.val (congrArg Subtype.val (OnePoint.coe_injective h))
  refine ⟨(e.symm.trans t).trans e, e ∞, ?_, fun q hq ↦ ?_⟩
  · simp [(ht ∞).2 rfl]
  · have hq' : t (e.symm q) = e.symm q := e.injective (by simpa using hq)
    rw [← (ht _).1 hq', e.apply_symm_apply]

/-- Assuming CH, some autohomeomorphism of `ℕ*` is not induced by any self-map of `ℕ`. -/
theorem exists_homeomorph_not_map_of_ch (hCH : continuum.{0} = aleph 1) :
    ∃ h : StoneCechRemainder ≃ₜ StoneCechRemainder,
      ∀ g : ℕ → ℕ, ∃ u : StoneCechRemainder, (h u).val ≠ u.val.map g := by
  obtain ⟨h, p, hp, huniq⟩ := exists_homeomorph_unique_fixed_of_ch hCH
  refine ⟨h, fun g ↦ ?_⟩
  by_contra! hg
  have hW : {n | g n = n} ∈ p.val :=
    KatetovUltrafilter.fixed_mem ((hg p).symm.trans (congrArg Subtype.val hp))
  obtain ⟨q, hqp, hq⟩ := exists_ne_mem p hW
  refine hqp (huniq q (Subtype.ext ((hg q).trans (Ultrafilter.ext fun S ↦ ?_))))
  rw [Ultrafilter.mem_map]
  constructor <;> intro hS <;> filter_upwards [hS, hq] with n h1 h2
  · rwa [mem_preimage, show g n = n from h2] at h1
  · rwa [mem_preimage, show g n = n from h2]

end TopologyByExample.StoneCechRemainder
