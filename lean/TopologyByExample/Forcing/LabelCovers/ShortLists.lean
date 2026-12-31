/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Delta
public import TopologyByExample.Forcing.LabelCovers.Projection

/-!
# Matching one label in a bounded interval of petals

Encode single labels by tuples of length one. After discarding an initial segment each label
has matches in a bounded interval above any prescribed ordinal. Each match can be chosen to
avoid an additional finite set of rows.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.LabelCovers

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {B R H I n J p r k f g j α : ZFSet.{u}}

/-- A bounded interval of petals which supplies a representative of label `j` on each late
distinguished set. The representative may depend on the finite set of rows to be avoided. -/
def HasMatch (V : Set ZFSet.{u}) [TransitiveModel V] (R H I p r f j α η : ZFSet.{u}) : Prop :=
  α ∈ η ∧ ∀ F ∈ finSubsetsIn V (aleph1In V), ∀ d ∈ aleph1In V, d ∉ η →
    ∃ l ∈ I, l ∈ η ∧ apply f j ∩ apply H d = apply f l ∩ apply H d ∧
      apply p l \ r ⊆ η ∧ (∀ x ∈ apply p l \ r, α ∈ x) ∧ Misses R (apply p l \ r) F

theorem def_match (hR : R ∈ V) (hH : H ∈ V) (hI : I ∈ V) (hp : p ∈ V) (hr : r ∈ V)
    (hf : f ∈ V) : Definable3 V (HasMatch V R H I p r f) := by
  have hfin := finSubsetsIn_mem (aleph1In_mem (M := V))
  have hm := def_misses hR
  unfold HasMatch
  zfdef [hm, def_sdiff (V := V), closed_sdiff (V := V)]

private theorem singletons (hB : B ∈ V) (hI : I ∈ V) (hf : f ∈ V)
    (hff : ∀ i ∈ I, apply f i ∈ B) :
    ∃ g ∈ V, ZFSet.IsFunc I (funsIn V (zfNat 1) B) g ∧
      ∀ i ∈ I, apply (apply g i) (zfNat 0) = apply f i := by
  have h1 := trans (omega_mem (M := V)) (zfNat_mem_omega 1)
  refine exists_selector_of_definable hI (funsIn_mem h1 hB)
    (P := fun i a ↦ apply a (zfNat 0) = apply f i) (by zfdef) fun i hi ↦ ?_
  have hiV := trans hI hi
  obtain ⟨a, ha, hfa, h⟩ := exists_selector_of_definable h1 hB
    (P := fun _ b ↦ b = apply f i) (by zfdef) fun _ _ ↦ ⟨_, hff i hi, rfl⟩
  exact ⟨a, (mem_funsIn h1 hB).mpr ⟨ha, hfa⟩, h _ (zfNat_mem_iff.mpr Nat.zero_lt_one)⟩

private theorem Petals.match_of_approx (h : Petals V R I p r k) (ht : Blocks V R)
    (hH : H ∈ V) (hg : g ∈ V)
    (he : ∀ i ∈ I, apply (apply g i) (zfNat 0) = apply f i)
    (hj : j ∈ I) (ha : ∀ γ ∈ aleph1In V, Approx V H (zfNat 1) g (tail I γ) (apply g j))
    (hα : α ∈ aleph1In V) : ∃ η ∈ aleph1In V, HasMatch V R H I p r f j α η := by
  let A (l s : ZFSet.{u}) := s = apply p l \ r ∧ ∀ x ∈ s, α ∈ x
  have hA : Definable2 V A := by
    have hp := h.family
    have hr := h.base
    have hαV := trans aleph1In_mem hα
    zfdef [def_sdiff (V := V), closed_sdiff (V := V)]
  obtain ⟨ξ, hξ, θ, hθ, hw⟩ := ht.projects hH (trans omega_mem (zfNat_mem_omega 1))
    h.mem h.sub hg (apply_mem hg (trans h.mem hj)) h.nat hA fun γ hγ ↦ by
      obtain ⟨β, hβ, hαβ, hγβ⟩ := bound_pair hα hγ
      obtain ⟨δ, hδ, hd⟩ := h.high β hβ
      refine (ha δ hδ).mono fun l hl ↦ ?_
      obtain ⟨hl, hδl⟩ := mem_tail.mp hl
      have hx (x) (he : x ∈ apply p l \ r) := subset_of_mem_finSubsetsIn aleph1In_mem
        (h.finite hl) he
      exact ZFSet.mem_sep.mpr ⟨hl, _, h.finite hl,
        fun x he ↦ ZFSet.mem_asymm (mem_aleph1In_trans (hx x he) hγβ (hd l hl hδl x he)),
        h.size l hl, rfl, fun x he ↦ mem_aleph1In_trans (hx x he) hαβ (hd l hl hδl x he)⟩
  obtain ⟨ν, hν, hξν, hθν⟩ := bound_pair hξ hθ
  obtain ⟨η, hη, hαη, hνη⟩ := bound_pair hα hν
  have hξη := mem_aleph1In_trans hη hξν hνη
  have hθη := mem_aleph1In_trans hη hθν hνη
  refine ⟨η, hη, hαη, fun F hF d hd hdn ↦ ?_⟩
  obtain ⟨l, hl, hlξ, hm, s, -, hs, ⟨rfl, hαs⟩, hmiss⟩ :=
    hw F hF _ (singleton_mem_finSubsetsIn aleph1In_mem hd) fun d' hd' h ↦ by
      obtain rfl := ZFSet.mem_singleton.mp hd'
      exact hdn (mem_aleph1In_trans hη h hθη)
  have heq := hm d (ZFSet.mem_singleton.mpr rfl) _ (zfNat_mem_iff.mpr Nat.zero_lt_one)
  rw [he j hj, he l hl] at heq
  exact ⟨l, hl, mem_aleph1In_trans hη hlξ hξη, heq,
    fun _ hx ↦ mem_aleph1In_trans hη (hs hx) hξη, hαs, hmiss⟩

/-- Every sufficiently late member of the list admits matches above arbitrary bounds. -/
theorem Petals.matches (h : Petals V R I p r k) (ht : Blocks V R) (hb : Good V B H)
    (hf : f ∈ V) (hff : ∀ i ∈ I, apply f i ∈ B) :
    ∃ γ ∈ aleph1In V, ∀ j ∈ tail I γ, ∀ α ∈ aleph1In V,
      ∃ η ∈ aleph1In V, HasMatch V R H I p r f j α η := by
  obtain ⟨g, hg, hgf, he⟩ := singletons hb.mem h.mem hf hff
  obtain ⟨γ, hγ, ha⟩ := (hb.dense _ (zfNat_mem_omega 1)).tails hb.mem hb.marks
    (zfNat_mem_omega 1) h.mem h.sub hg fun _ hi ↦ apply_mem_codomain hgf hi
  refine ⟨γ, hγ, fun j hj α hα ↦ ?_⟩
  obtain ⟨hj, hγj⟩ := mem_tail.mp hj
  exact h.match_of_approx ht hb.marks hg he hj (ha j hj hγj) hα

end TopologyByExample.Forcing.LabelCovers
