/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.CountableUnions
public import TopologyByExample.Forcing.Cardinals.Hessenberg
public import TopologyByExample.Forcing.Cardinals.PartialFunctions
public import TopologyByExample.Forcing.Cardinals.Powerset
import TopologyByExample.Forcing.Definability.Choice

/-!
# Counting families of small sets inside a transitive model

Given a small subset S of X, enumerate the set obtained by adjoining X
itself to S. This gives a uniform code even for the empty set. Extensionality
recovers S by restricting the range to X. The only power hypothesis is the
bound on the number of sequences in the target cardinal.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

universe u

open ZFSet TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {μ θ X F A B p : ZFSet.{u}}

theorem insert_bound (ht : θ ∈ M) (hc : IsCardinalIn M θ) (hw : omega ⊆ θ)
    (ha : A ∈ M) (hb : B ∈ M) (hi : HasInjectionIn M B θ) :
    HasInjectionIn M (insert A B) θ := by
  have hω : omega ∈ M := omega_mem
  rw [ZFSet.insert_eq]
  exact hasInjectionIn_union_of_card ht hc hw (singleton_mem ha) hb
    (hasInjectionIn_trans (singleton_mem ha) hω ht (isCountableIn_singleton ha)
      (hasInjectionIn_of_subset hω hw)) hi

theorem family_encoding_at (hw : μ ∈ M) (hu : IsCardinalIn M μ) (hi : omega ⊆ μ)
    (hf : F ∈ M) (hx : X ∈ M) (hs : ∀ S ∈ F, S ⊆ X) (hc : ∀ S ∈ F, HasInjectionIn M S μ) :
    HasInjectionIn M F (funsIn M μ (insert X X)) := by
  have hy := insert_mem hx hx
  let R (S f : ZFSet.{u}) := ∀ x ∈ X, x ∈ S ↔ ∃ n ∈ μ, pair n x ∈ f
  have hr : Definable2 M R := (Delta0Pred.ball_const trans hx
    ((Delta0Pred.mem nonempty 0 1).iff (Delta0Pred.bex_const trans hw
      (Delta0Pred.pair_mem trans nonempty 0 1 3)))).toDefinable
  have he (S) (h : S ∈ F) : ∃ f ∈ funsIn M μ (insert X X), R S f := by
    have hm := trans hf h
    obtain ⟨f, hfm, hu, hv⟩ := hasSurjectionIn_of_hasInjectionIn
      (insert_mem hx hm) hw (mem_insert _ _) (insert_bound hw hu hi hx hm (hc S h))
    refine ⟨f, (mem_funsIn hw hy).mpr ⟨hfm, fun z hz => ?_, hu.2⟩, fun x hx' => ?_⟩
    · obtain ⟨n, hn, x, hx, rfl⟩ := mem_prod.mp (hu.1 hz)
      exact pair_mem_prod.mpr ⟨hn, mem_insert_iff.mpr ((mem_insert_iff.mp hx).imp_right
        fun h' => hs S h h')⟩
    · refine ⟨fun h' => hv _ (mem_insert_of_mem _ h'), ?_⟩
      rintro ⟨n, _, hnx⟩
      exact (mem_insert_iff.mp (pair_mem_prod.mp (hu.1 hnx)).2).resolve_left
        (fun e => mem_irrefl _ (e ▸ hx'))
  obtain ⟨g, hg, hu, h⟩ := exists_selector_of_definable hf (funsIn_mem hw hy) hr he
  refine ⟨g, hg, hu, fun S hS T hT f _ hsf htf => ?_⟩
  have h₁ := h S hS
  have h₂ := h T hT
  rw [apply_eq_of_mem (isFunction_of_isFunc hu) hsf] at h₁
  rw [apply_eq_of_mem (isFunction_of_isFunc hu) htf] at h₂
  exact ZFSet.ext fun x =>
    ⟨fun h => (h₂ x (hs S hS h)).mpr ((h₁ x (hs S hS h)).mp h),
     fun h => (h₁ x (hs T hT h)).mpr ((h₂ x (hs T hT h)).mp h)⟩

theorem family_size_at (hm : μ ∈ M) (hu : IsCardinalIn M μ) (hwμ : omega ⊆ μ)
    (ht : θ ∈ M) (hc : IsCardinalIn M θ) (hw : omega ⊆ θ)
    (hp : HasInjectionIn M (funsIn M μ θ) θ)
    (hf : F ∈ M) (hx : X ∈ M) (hi : HasInjectionIn M X θ)
    (hs : ∀ S ∈ F, S ⊆ X) (hb : ∀ S ∈ F, HasInjectionIn M S μ) :
    HasInjectionIn M F θ := by
  have hy := insert_mem hx hx
  have hj := insert_bound ht hc hw hx hx hi
  exact hasInjectionIn_trans hf (funsIn_mem hm hy) ht (family_encoding_at hm hu hwμ hf hx hs hb)
    (hasInjectionIn_trans (funsIn_mem hm hy) (funsIn_mem hm ht) ht
      (hasInjectionIn_funsIn_of_codomain hm hy ht hj) hp)

theorem family_size (ht : θ ∈ M) (hc : IsCardinalIn M θ) (hw : omega ⊆ θ)
    (hp : HasInjectionIn M (funsIn M omega θ) θ)
    (hf : F ∈ M) (hx : X ∈ M) (hi : HasInjectionIn M X θ)
    (hs : ∀ S ∈ F, S ⊆ X) (hb : ∀ S ∈ F, IsCountableIn M S) :
    HasInjectionIn M F θ :=
  family_size_at omega_mem (isCardinalIn_alephNatIn 0) (fun _ h => h) ht hc hw hp hf hx hi hs hb

theorem graph_injection (hp : p ∈ M) (hu : IsFunction p) :
    HasInjectionIn M p (dom p) := by
  have he : Definable2 M (fun z i => ∃ y ∈ ran p, z = pair i y) :=
    (DefinablePred.bex_const trans (ran_mem hp)
      (PureDelta0.isPair 2 0 1).toDefinablePred).of_iff fun _ _ => Iff.rfl
  obtain ⟨g, hg, hg', h⟩ := exists_selector_of_definable hp (dom_mem hp) he fun z hz => by
    obtain ⟨x, y, rfl⟩ := hu.1 z hz
    exact ⟨x, mem_dom.mpr ⟨y, hz⟩, y, mem_ran.mpr ⟨x, hz⟩, rfl⟩
  refine ⟨g, hg, hg', fun z hz z' hz' i _ hi hi' => ?_⟩
  obtain ⟨y, _, hy⟩ := h _ hz
  obtain ⟨y', _, hy'⟩ := h _ hz'
  rw [apply_eq_of_mem (isFunction_of_isFunc hg') hi] at hy
  rw [apply_eq_of_mem (isFunction_of_isFunc hg') hi'] at hy'
  exact hy.trans ((congrArg (pair i) (hu.2 i y y' (hy ▸ hz) (hy' ▸ hz'))).trans hy'.symm)

theorem graph_countable (hp : p ∈ M) (hu : IsFunction p) (hc : IsCountableIn M (dom p)) :
    IsCountableIn M p :=
  isCountableIn_of_hasInjectionIn hp (dom_mem hp) (graph_injection hp hu) hc

theorem countable_partials_size (ht : θ ∈ M) (hc : IsCardinalIn M θ) (hw : omega ⊆ θ)
    (hp : HasInjectionIn M (funsIn M omega θ) θ)
    (ha : A ∈ M) (hb : B ∈ M) (hi : HasInjectionIn M A θ) (hj : HasInjectionIn M B θ) :
    HasInjectionIn M (cntPartialFunsIn M A B) θ := by
  refine family_size ht hc hw hp (cntPartialFunsIn_mem ha hb) (prod_mem ha hb)
    (hasInjectionIn_prod_of_bounds ht hc hw ha hb hi hj)
    (fun _ hs => ((mem_cntPartialFunsIn ha hb).mp hs).2.1) (fun _ hs => ?_)
  obtain ⟨hm, _, hu, hd⟩ := (mem_cntPartialFunsIn ha hb).mp hs
  exact graph_countable hm hu hd

end TopologyByExample.Forcing.Reflection
