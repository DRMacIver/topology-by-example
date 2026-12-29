/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBranches.Embeds
public import TopologyByExample.Forcing.FreeBranches.Requirement
import TopologyByExample.Forcing.FreeBranches.RowTests
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.HereditaryRows.FreeCopy
import TopologyByExample.Forcing.Proper.Closed

/-!
# Free sets from a single thin relation

Forcing with finite free sets of the common relation adds an unbounded free set for each
embedded relation. Pull back the generic union along the partial map. To show that this preimage
is unbounded, choose a new graph entry above the bound on all current promises.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeBranches

open TransitiveModel FreePoset ProperIteration ProperPreservation

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S e U : ZFSet.{u}}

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

variable {R c : ZFSet.{u}}

private noncomputable def order (hr : R ∈ V)
    (hs : R ⊆ ZFSet.prod (aleph1In V) (aleph1In V))
    (h : IsCopy (freeParts V U) (promises V U) R (aleph1In V) c) : ForcingPoset V where
  P := aleph1In V
  le := R
  one := ∅
  P_mem := aleph1In_mem
  le_mem := hr
  one_mem := empty_mem _
  one_mem_P := omega_subset_aleph1In ZFSet.omega_zero
  le_subset := hs
  le_refl _ := h.refl
  le_one _ := h.le_zero
  le_trans _ _ _ h1 h2 := by
    obtain ⟨ha, hb⟩ := ZFSet.pair_mem_prod.mp (hs h1)
    exact h.trans ha hb (ZFSet.pair_mem_prod.mp (hs h2)).2 h1 h2

private theorem pic (hu : Thin V U) (hr : R ∈ V)
    (hs : R ⊆ ZFSet.prod (aleph1In V) (aleph1In V)) (hc : c ∈ V)
    (h : IsCopy (freeParts V U) (promises V U) R (aleph1In V) c) :
    IsPicIn V (order hr hs h) := by
  have hccc : HasCCC V (order hr hs h) := fun _ ha hanti ↦
    h.countable_antichain hu hc ha hanti.1 hanti.2
  exact isPicIn_of_countable (isProperIn_of_hasCCC _ hccc) fun _ hp ↦
    ordinal_mem_heredCardLtIn aleph1In_mem isCardinalIn_aleph1In hp

/-- Under CH one poset satisfying the proper isomorphism condition adds an unbounded free set
for each of the relations embedded in `U`. -/
theorem successor (N : CTM.{u}) (hc : CHIn N.carrier) {I U rows r : ZFSet.{u}}
    (hrows : rows ∈ N.carrier) (hr' : r ∈ N.carrier) (ha : Admissible N.carrier rows r)
    (hu : Thin N.carrier U) (h : ∀ S ∈ I, ∃ e ∈ N.carrier, Embeds N.carrier S e U) :
    ∃ Q : ForcingPoset N.carrier, Q.one = ∅ ∧ IsPicIn N.carrier Q ∧ HasTests N.carrier Q rows r ∧
      ∀ S ∈ I, ∀ G (hg : IsGeneric Q G), ∃ A ∈ (N.extend Q hg).carrier,
        A ⊆ aleph1In N.carrier ∧ (∀ γ ∈ aleph1In N.carrier, ∃ α ∈ A, γ ∈ α) ∧
          ∀ α ∈ A, ∀ β ∈ A, α ∈ β → ZFSet.pair α β ∉ S := by
  obtain ⟨R, hr, hs, c, hcm, hcopy⟩ := hu.exists_isCopy hc
  refine ⟨order hr hs hcopy, rfl, pic hu hr hs hcm hcopy, ?_, ?_⟩
  · rcases ha with hdir | ⟨p, hpV, hp, rfl, rfl⟩
    · exact directedTests rfl hcopy hu hcm hrows hr' hdir
    exact intervalTests rfl hcopy hu hcm hpV hp
  intro S hS G hg
  obtain ⟨e, he, hemb⟩ := h S hS
  let H := genericSet (order hr hs hcopy) G
  have hH : H ∈ (N.extend _ hg).carrier := genericSet_mem_genericExtension _ hg.toIsFilter
  have hsub : N.carrier ⊆ (N.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  have hw := aleph1In_mem (M := N.carrier)
  have hf := freeParts_mem hu.mem
  have hp := promises_mem hu.mem
  let A := ZFSet.sep (fun α ↦ ∃ q ∈ H, ∃ s ∈ freeParts N.carrier U, ∃ F ∈ promises N.carrier U,
    ZFSet.pair q (ZFSet.pair s F) ∈ c ∧ ∃ x ∈ s, ZFSet.pair α x ∈ e) (aleph1In N.carrier)
  have ha : A ∈ (N.extend _ hg).carrier := by
    have hc' := hsub hcm
    have he' := hsub he
    have hf' := hsub hf
    have hp' := hsub hp
    unfold A
    generalize freeParts N.carrier U = Fr at hf'
    generalize promises N.carrier U = Pm at hp'
    exact sep_mem_of_definable (by zfdef) (hsub hw)
  refine ⟨A, ha, ZFSet.sep_subset, fun γ hγ ↦ ?_, fun α hα β hβ hab hed ↦ ?_⟩
  · have hγN := TransitiveModel.trans hw hγ
    obtain ⟨q, hq, s, hsf, F, hF, hqc, β, hβ, hγβ, y, hy, hey⟩ := hg.meets_of_refinements
      (F := fun q ↦ ∃ s ∈ freeParts N.carrier U, ∃ F ∈ promises N.carrier U,
        ZFSet.pair q (ZFSet.pair s F) ∈ c ∧ ∃ β ∈ aleph1In N.carrier, γ ∈ β ∧
          ∃ y ∈ s, ZFSet.pair β y ∈ e) (by
            generalize freeParts N.carrier U = Fr at hf
            generalize promises N.carrier U = Pm at hp
            zfdef) fun p hpG ↦ by
        have hpW := hg.subset hpG
        obtain ⟨t, ht, P, hP, hpc⟩ := hcopy.total p hpW
        obtain ⟨s, hsf, hle, hnew⟩ := extend hu hemb hγ ht hP
        obtain ⟨q, hq, hqc⟩ := hcopy.surj _ hsf P hP
        exact ⟨q, hq, (hcopy.le_iff q hq p hpW _ hsf t ht P hP P hP hqc hpc).mpr hle,
          s, hsf, P, hP, hqc, hnew⟩
    exact ⟨β, ZFSet.mem_sep.mpr ⟨hβ, q, (mem_genericSet hg.subset).mpr hq,
      s, hsf, F, hF, hqc, y, hy, hey⟩, hγβ⟩
  · obtain ⟨-, p, hpH, s, hs, F, hF, hpc, x, hx, hex⟩ := ZFSet.mem_sep.mp hα
    obtain ⟨-, q, hqH, t, ht, P, hP, hqc, y, hy, hey⟩ := ZFSet.mem_sep.mp hβ
    have hpG := (mem_genericSet hg.subset).mp hpH
    have hqG := (mem_genericSet hg.subset).mp hqH
    obtain ⟨r, hrG, hrp, hrq⟩ := hg.directed hpG hqG
    have hrW := hg.subset hrG
    obtain ⟨u, hu', L, hL, hrc⟩ := hcopy.total r hrW
    have hsu := ((hcopy.le_iff r hrW p (hg.subset hpG) u hu' s hs L hL F hF hrc hpc).mp hrp).1
    have htu := ((hcopy.le_iff r hrW q (hg.subset hqG) u hu' t ht L hL P hP hrc hqc).mp hrq).1
    obtain ⟨hxy, hedge⟩ := hemb.step hex hey hab
    exact (mem_freeParts.mp hu').2.2.2 x (hsu hx) y (htu hy) hxy (hedge hed)

assert_standard_axioms successor

end TopologyByExample.Forcing.FreeBranches
