/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBranches.Embeds
public import TopologyByExample.Forcing.HereditaryRows.FreeCopy

/-!
# Pulling free sets back along an embedding

A directed set of conditions meeting every dense subset of the copied order in the original
model suffices. This applies both to generic filters and to individual stages of an iteration.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeBranches

open TransitiveModel FreePoset

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {S e U : ZFSet.{u}}

private theorem extend (hu : Thin V U) (h : Embeds V S e U)
    {γ s F : ZFSet.{u}} (hγ : γ ∈ aleph1In V) (hs : s ∈ freeParts V U)
    (hF : F ∈ promises V U) :
    ∃ t ∈ freeParts V U, FLe t F s F ∧ ∃ β ∈ aleph1In V, γ ∈ β ∧ ∃ y ∈ t, ZFSet.pair β y ∈ e := by
  obtain ⟨δ, hδ, hb⟩ := hu.exists_bound hF hs
  obtain ⟨hsV, hsw, hsf, hfree⟩ := mem_freeParts.mp hs
  obtain ⟨β, hβ, y, hy, he, hβ', hy', havoid⟩ := h.above s hsV
    ((finitePartIn_iff hsV).mpr ⟨hsw, hsf⟩) _ (union_mem_of_isOrdinal isOrdinal_aleph1In hγ hδ)
  have hγβ := (isOrdinal_aleph1In.mem hγ).mem_of_subset_of_mem (isOrdinal_aleph1In.mem hβ)
    (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) hβ'
  have hδy := (isOrdinal_aleph1In.mem hδ).mem_of_subset_of_mem (isOrdinal_aleph1In.mem hy)
    (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) hy'
  have hlt {x} (hx : x ∈ s) : x ∈ y := mem_aleph1In_trans hy (hb x (.inl hx)) hδy
  refine ⟨insert y s, mem_freeParts.mpr ⟨insert_mem (trans aleph1In_mem hy) hsV, ?_,
    (hsf.insert y).subset fun _ h ↦ ZFSet.mem_insert_iff.mp h, ?_⟩,
    ⟨fun _ h ↦ ZFSet.mem_insert_of_mem _ h, fun _ h ↦ h, ?_⟩, β, hβ, hγβ, y,
      ZFSet.mem_insert _ _, he⟩
  · intro x hx
    rcases ZFSet.mem_insert_iff.mp hx with rfl | hs
    exacts [hy, hsw hs]
  · intro x hx z hz hxz
    rcases ZFSet.mem_insert_iff.mp hx with rfl | hxs <;>
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hzs
    exacts [(ZFSet.mem_irrefl _ hxz).elim, (ZFSet.mem_asymm hxz (hlt hzs)).elim, havoid x hxs,
      hfree x hxs z hzs hxz]
  · intro x hx hxs z hz hxz
    obtain rfl := (ZFSet.mem_insert_iff.mp hx).resolve_right hxs
    exact ZFSet.mem_asymm (hb x (.inr ⟨z, hz, hxz⟩)) hδy

/-- The domain of an embedding into the empty relation is already cofinal and free. -/
theorem Embeds.free_of_empty (hemb : Embeds V S e ∅) :
    dom e ⊆ aleph1In V ∧ (∀ γ ∈ aleph1In V, ∃ α ∈ dom e, γ ∈ α) ∧
      ∀ α ∈ dom e, ∀ β ∈ dom e, α ∈ β → ZFSet.pair α β ∉ S := by
  refine ⟨fun _ h ↦ ?_, fun γ hγ ↦ ?_, fun α hα β hβ h h' ↦ ?_⟩
  · obtain ⟨_, hx⟩ := mem_dom.mp h
    exact (ZFSet.pair_mem_prod.mp (hemb.sub hx)).1
  · obtain ⟨β, -, y, -, hy, hlt, -⟩ := hemb.above ∅ (empty_mem _)
      ((finitePartIn_iff (empty_mem _)).mpr ⟨ZFSet.empty_subset _, by simp⟩) γ hγ
    exact ⟨β, mem_dom.mpr ⟨y, hy⟩, hlt⟩
  · obtain ⟨_, hx⟩ := mem_dom.mp hα
    obtain ⟨_, hy⟩ := mem_dom.mp hβ
    exact ZFSet.notMem_empty _ ((hemb.step hx hy h).2 h')

/-- The preimage of the union of the finite free sets in the filter is cofinal and free. -/
theorem Embeds.free_of_filter {R c H : ZFSet.{u}} (hemb : Embeds V S e U)
    (hsub : V ⊆ W) (he : e ∈ V) (hu : Thin V U) (hcm : c ∈ V)
    (hcopy : IsCopy (freeParts V U) (promises V U) R (aleph1In V) c)
    (hH : H ∈ W) (hHW : H ⊆ aleph1In V)
    (hd : ∀ ξ ∈ H, ∀ η ∈ H, ∃ ζ ∈ H, ZFSet.pair ζ ξ ∈ R ∧ ZFSet.pair ζ η ∈ R)
    (hm : ∀ D ∈ V, (∀ ζ ∈ aleph1In V, ∃ η ∈ D, η ∈ aleph1In V ∧ ZFSet.pair η ζ ∈ R) →
      ∃ ξ ∈ H, ξ ∈ D) :
    ∃ A ∈ W, A ⊆ aleph1In V ∧ (∀ γ ∈ aleph1In V, ∃ α ∈ A, γ ∈ α) ∧
      ∀ α ∈ A, ∀ β ∈ A, α ∈ β → ZFSet.pair α β ∉ S := by
  have hw := aleph1In_mem (M := V)
  have hf := freeParts_mem hu.mem
  have hp := promises_mem hu.mem
  let A := ZFSet.sep (fun α ↦ ∃ q ∈ H, ∃ s ∈ freeParts V U, ∃ F ∈ promises V U,
    ZFSet.pair q (ZFSet.pair s F) ∈ c ∧ ∃ x ∈ s, ZFSet.pair α x ∈ e) (aleph1In V)
  have ha : A ∈ W := by
    have hc' := hsub hcm
    have he' := hsub he
    have hf' := hsub hf
    have hp' := hsub hp
    unfold A
    generalize freeParts V U = Fr at hf'
    generalize promises V U = Pm at hp'
    exact sep_mem_of_definable (by zfdef) (hsub hw)
  refine ⟨A, ha, ZFSet.sep_subset, fun γ hγ ↦ ?_, fun α hα β hβ hab hed ↦ ?_⟩
  · have hγV := TransitiveModel.trans hw hγ
    obtain ⟨q, hq, hqD⟩ := hm
      (ZFSet.sep (fun q ↦ ∃ s ∈ freeParts V U, ∃ F ∈ promises V U,
        ZFSet.pair q (ZFSet.pair s F) ∈ c ∧ ∃ β ∈ aleph1In V, γ ∈ β ∧
          ∃ y ∈ s, ZFSet.pair β y ∈ e) (aleph1In V)) (by
            generalize freeParts V U = Fr at hf
            generalize promises V U = Pm at hp
            exact sep_mem_of_definable (by zfdef) hw) fun p hpW ↦ by
        obtain ⟨t, ht, P, hP, hpc⟩ := hcopy.total p hpW
        obtain ⟨s, hsf, hle, hnew⟩ := extend hu hemb hγ ht hP
        obtain ⟨q, hq, hqc⟩ := hcopy.surj _ hsf P hP
        exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, s, hsf, P, hP, hqc, hnew⟩, hq,
          (hcopy.le_iff q hq p hpW _ hsf t ht P hP P hP hqc hpc).mpr hle⟩
    obtain ⟨-, s, hsf, F, hF, hqc, β, hβ, hγβ, y, hy, hey⟩ := ZFSet.mem_sep.mp hqD
    exact ⟨β, ZFSet.mem_sep.mpr ⟨hβ, q, hq, s, hsf, F, hF, hqc, y, hy, hey⟩, hγβ⟩
  · obtain ⟨-, p, hpH, s, hs, F, hF, hpc, x, hx, hex⟩ := ZFSet.mem_sep.mp hα
    obtain ⟨-, q, hqH, t, ht, P, hP, hqc, y, hy, hey⟩ := ZFSet.mem_sep.mp hβ
    obtain ⟨r, hr, hrp, hrq⟩ := hd p hpH q hqH
    have hrW := hHW hr
    obtain ⟨u, hu', L, hL, hrc⟩ := hcopy.total r hrW
    have hsu := ((hcopy.le_iff r hrW p (hHW hpH) u hu' s hs L hL F hF hrc hpc).mp hrp).1
    have htu := ((hcopy.le_iff r hrW q (hHW hqH) u hu' t ht L hL P hP hrc hqc).mp hrq).1
    obtain ⟨hxy, hedge⟩ := hemb.step hex hey hab
    exact (mem_freeParts.mp hu').2.2.2 x (hsu hx) y (htu hy) hxy (hedge hed)

end TopologyByExample.Forcing.FreeBranches
