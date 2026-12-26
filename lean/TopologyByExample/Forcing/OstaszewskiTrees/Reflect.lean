/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OstaszewskiPreservation.Escape
public import TopologyByExample.Forcing.TreePoset.Model
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.HechlerIteration.Ground
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Layer010
import TopologyByExample.Forcing.TreePoset.Promise
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base

/-!
# Reflection of dense systems of neighbourhoods

Let `T` be a dense system of neighbourhoods in a model, let `K` be a countable elementary submodel
of height `δ` and let `Y` be an uncountable set in `K`. Then every point from `δ` on belongs to the
closure of `Y ∩ δ`.

Otherwise for each `β` there is a point `y ≥ β` of `Y` with a neighbourhood which misses `Y ∩ β`.
Iterate this along a closed unbounded set. This gives an uncountable subset `Z` of `Y` and
arbitrarily late points outside the closure of `Z`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski

open TransitiveModel PPointLimit CanjarIteration

variable {N : Set ZFSet.{u}} [TransitiveModel N] {T Y θ K : ZFSet.{u}}

/-- A set of the model which is unbounded in `ω₁` is uncountable. -/
theorem not_isCountableIn_of_unbounded {A : ZFSet.{u}} (hA : A ∈ N)
    (hAs : A ⊆ aleph1In N) (h : ∀ b ∈ aleph1In N, ∃ c ∈ A, b ∈ c) : ¬ IsCountableIn N A :=
  fun hc ↦ by
    obtain ⟨b, hb, hAb⟩ := exists_bound_of_isCountableIn_aleph1 hA hAs hc
    obtain ⟨c, hc, hbc⟩ := h b hb
    exact ZFSet.mem_asymm hbc (hAb c hc)

namespace IsDenseSystemIn

variable (h : IsDenseSystemIn N T)

include h

/-- The sets of the system are open. -/
theorem exists_nb_subset {a b : ZFSet.{u}} {n : ℕ} (hab : Nb T a (zfNat n) b) :
    ∃ m : ℕ, ∀ x, Nb T b (zfNat m) x → Nb T a (zfNat n) x := by
  have hWo := isOrdinal_aleph1In (M := N)
  obtain ⟨ha, hb⟩ := h.nb_mem hab
  obtain ⟨a, -, rfl⟩ := exists_toZFSet_eq (hWo.toZFSet_rank_eq.symm ▸ ha)
  obtain ⟨b, -, rfl⟩ := exists_toZFSet_eq (hWo.toZFSet_rank_eq.symm ▸ hb)
  let _ := NeighbourhoodSystem.topology (sys T) h.2.2.1
  obtain ⟨m, -, hm⟩ := (h.2.2.1.hasBasis b).mem_iff.mp
    ((h.2.2.1.isOpen a n).mem_nhds (show b ∈ sys T a n from .inr hab))
  refine ⟨m, fun x hx ↦ ?_⟩
  obtain ⟨x, -, rfl⟩ := exists_toZFSet_eq (hWo.toZFSet_rank_eq.symm ▸ (h.nb_mem hx).2)
  rcases hm (show x ∈ sys T b m from .inr hx) with rfl | hx
  exacts [h.2.1 _ ha _ (zfNat_mem_omega n), hx]

/-- For some countable ordinal `β` the closure of `Y ∩ β` contains all points from `β` on. -/
theorem exists_height (hT : T ∈ N) (hY : Y ∈ N) (hYs : Y ⊆ aleph1In N)
    (hYc : ¬ IsCountableIn N Y) : ∃ β ∈ aleph1In N, ∀ a ∈ aleph1In N, a ∉ β →
      ∀ n ∈ ZFSet.omega.{u}, ∃ b ∈ Y, b ∈ β ∧ Nb T a n b := by
  have hW := aleph1In_mem (M := N)
  have hWo := isOrdinal_aleph1In (M := N)
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hr : ran T ∈ N := ran_mem hT
  have hs {c : ZFSet.{u}} (hc : c ∈ aleph1In N) : insert c c ∈ aleph1In N :=
    isLimitOrdinal_aleph1In.2.2 c hc
  by_contra! hno
  obtain ⟨c, hc, hd⟩ := h.2.2.2 Y hY hYs hYc
  -- late points of `Y` with neighbourhoods missing the earlier points
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable (M := N)
    (P := fun β y ↦ y ∈ Y ∧ y ∉ β ∧ ∃ k ∈ ZFSet.omega.{u}, ∀ z ∈ Y, z ∈ β → ¬ Nb T y k z)
    hW hW (by unfold Definable2 Nb; definable_terms) fun β hβ ↦ by
      obtain ⟨β', hβ', hββ, hcβ⟩ : ∃ β' ∈ aleph1In N, β ⊆ β' ∧ c ∈ β' := by
        rcases (hWo.mem hβ).mem_trichotomous (hWo.mem (hs hc)) with h' | h' | h'
        · exact ⟨_, hs hc, (hWo.mem (hs hc)).isTransitive _ h', ZFSet.mem_insert _ _⟩
        · exact ⟨_, hs hc, h' ▸ subset_rfl, ZFSet.mem_insert _ _⟩
        · exact ⟨_, hβ, subset_rfl, (hWo.mem hβ).isTransitive.mem_trans
            (ZFSet.mem_insert _ _) h'⟩
      obtain ⟨a, ha, haβ, n, hn, h₁⟩ := hno β' hβ'
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      have hca : c ∈ a := by
        rcases (hWo.mem ha).mem_trichotomous (hWo.mem hβ') with h' | rfl | h'
        exacts [(haβ h').elim, hcβ, (hWo.mem ha).isTransitive.mem_trans hcβ h']
      obtain ⟨b, hb, hab⟩ := hd a ha hca _ hn
      obtain ⟨m, hm⟩ := h.exists_nb_subset hab
      exact ⟨b, hYs hb, hb, fun hbβ ↦ h₁ b hb (hββ hbβ) hab, _, zfNat_mem_omega m,
        fun z hz hzβ hbz ↦ h₁ z hz (hββ hzβ) (hm z hbz)⟩
  have hgi := isFunction_of_isFunc hgf
  have hgp {β : ZFSet.{u}} (hβ : β ∈ aleph1In N) : ZFSet.pair β (apply g β) ∈ g :=
    pair_apply_mem hgi ((dom_eq_of_isFunc hgf).symm ▸ hβ)
  have hgW {β : ZFSet.{u}} (hβ : β ∈ aleph1In N) := apply_mem_codomain hgf hβ
  -- the values at the closure points
  let C := ZFSet.sep (fun β ↦ ∀ γ ∈ β, ∀ v ∈ aleph1In N, ZFSet.pair γ v ∈ g →
    ∀ s ∈ aleph1In N, v ∈ s → (∀ z ∈ s, z ∈ v ∨ z = v) → ∀ a ∈ aleph1In N, ZFSet.pair s a ∈ g →
      a ∈ β) (aleph1In N)
  have hC : C ∈ N := sep_mem' hW (by definable_terms)
  have hCm {β γ : ZFSet.{u}} (hβ : β ∈ C) (hγ : γ ∈ β) :
      apply g (insert (apply g γ) (apply g γ)) ∈ β := by
    obtain ⟨hβW, h'⟩ := ZFSet.mem_sep.mp hβ
    have hγW := hWo.isTransitive.mem_trans hγ hβW
    have hv := hs (hgW hγW)
    exact h' γ hγ _ (hgW hγW) (hgp hγW) _ hv (ZFSet.mem_insert _ _)
      (fun z hz ↦ (ZFSet.mem_insert_iff.mp hz).symm) _ (hgW hv) (hgp hv)
  let Z := ZFSet.sep (fun z ↦ ∃ β ∈ C, ZFSet.pair β z ∈ g) (aleph1In N)
  have hZ : Z ∈ N := sep_mem' hW (by definable_terms)
  have hZm {β : ZFSet.{u}} (hβ : β ∈ C) : apply g β ∈ Z :=
    ZFSet.mem_sep.mpr ⟨hgW (ZFSet.sep_subset hβ), β, hβ, hgp (ZFSet.sep_subset hβ)⟩
  have hnot {x y : ZFSet.{u}} (hx : x ∈ aleph1In N) (hy : y ∈ aleph1In N) (hxy : x ∉ y) :
      y ⊆ x := by
    rcases (hWo.mem hx).mem_trichotomous (hWo.mem hy) with h' | rfl | h'
    exacts [(hxy h').elim, subset_rfl, (hWo.mem hx).isTransitive _ h']
  have hCu : ∀ b ∈ aleph1In N, ∃ β ∈ C, b ∈ β := fun b hb ↦ by
    obtain ⟨θ, K, hK, hl⟩ := TreePoset.exists_model_list (V := N) [g, b] (by
      simp only [List.mem_cons, List.not_mem_nil, or_false]
      rintro _ (rfl | rfl)
      exacts [hg, trans hW hb])
    simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hl
    refine ⟨Model.height N K, ZFSet.mem_sep.mpr ⟨hK.height_mem, fun γ hγ v hv hγv s hsW hvs hsv
      a ha hsa ↦ ?_⟩, ZFSet.mem_inter.mpr ⟨hl.2, hb⟩⟩
    have happ {x y : ZFSet.{u}} (hx : x ∈ K) (hxy : ZFSet.pair x y ∈ g) : y ∈ K := by
      obtain ⟨z, hz, hzW, hxz⟩ := hK.witness (hK.aleph1 hl.1) (P := fun y ↦ ZFSet.pair x y ∈ g)
        (PureDelta0.pair_mem 1 0 2) [x, g] (by simp [hx, hl.1]) (fun _ _ ↦ Iff.rfl)
          ⟨y, (ZFSet.pair_mem_prod.mp (hgf.1 hxy)).2, hxy⟩
      exact hgi.2 _ _ _ hxz hxy ▸ hz
    have hvK := happ (ZFSet.mem_inter.mp hγ).1 hγv
    have he : s = insert v v := ZFSet.ext fun z ↦ by
      rw [ZFSet.mem_insert_iff]
      refine ⟨fun hz ↦ (hsv z hz).symm, fun hz ↦ hz.elim (· ▸ hvs) fun hz ↦
        (hWo.mem hsW).isTransitive.mem_trans hz hvs⟩
    exact ZFSet.mem_inter.mpr ⟨happ (he ▸ elemSubmodel_insert_mem hK.mem hK.regular hK.omega
      hK.elem.2.2 hvK hvK) hsa, ha⟩
  have hZc : ¬ IsCountableIn N Z := not_isCountableIn_of_unbounded hZ ZFSet.sep_subset fun b hb ↦ by
    obtain ⟨β, hβ, hbβ⟩ := hCu b hb
    exact ⟨_, hZm hβ, hnot (hgW (ZFSet.sep_subset hβ)) (ZFSet.sep_subset hβ)
      (hgs β (ZFSet.sep_subset hβ)).2.1 hbβ⟩
  -- a late point which is not in the closure
  obtain ⟨c', hc', hd'⟩ := h.2.2.2 Z hZ ZFSet.sep_subset hZc
  obtain ⟨β, hβ, hcβ⟩ := hCu c' hc'
  have hβW := ZFSet.sep_subset hβ
  have hv := hs (hgW hβW)
  obtain ⟨-, hav, k, hk, hak⟩ := hgs _ hv
  have hβg := hnot (hgW hβW) hβW (hgs β hβW).2.1
  have hga := hnot (hgW hv) hv hav
  obtain ⟨z, hz, haz⟩ := hd' _ (hgW hv) (hga (ZFSet.mem_insert_of_mem _ (hβg hcβ))) k hk
  obtain ⟨hzW, β', hβ', hz'⟩ := ZFSet.mem_sep.mp hz
  obtain rfl := apply_eq_of_mem hgi hz'
  have hβW' := ZFSet.sep_subset hβ'
  refine hak _ (hgs β' hβW').1 ?_ haz
  rcases (hWo.mem hβW').mem_trichotomous (hWo.mem hβW) with h' | rfl | h'
  · have hz'' := hnot (hgW (hs (hgW hβW'))) (hs (hgW hβW')) (hgs _ (hs (hgW hβW'))).2.1
    exact ZFSet.mem_insert_of_mem _ (hβg ((hWo.mem hβW).isTransitive.mem_trans
      (hz'' (ZFSet.mem_insert _ _)) (hCm hβ h')))
  · exact ZFSet.mem_insert _ _
  · have h₁ := hnot (hgW hβW') hβW' (hgs β' hβW').2.1 (hCm hβ' h')
    rcases h.nb_le hk haz with he | h₂
    · exact (ZFSet.mem_irrefl _ (he ▸ h₁)).elim
    · exact (ZFSet.mem_asymm h₁ h₂).elim

/-- **Reflection.** Points from the height of a countable elementary submodel on belong to the
closure of the part of each uncountable set of the submodel which lies in the submodel. -/
theorem reflect (hK : Model N θ K) (hT : T ∈ K) (hY : Y ∈ K) (hYs : Y ⊆ aleph1In N)
    (hYc : ¬ IsCountableIn N Y) {a n : ZFSet.{u}} (ha : a ∈ aleph1In N)
    (haK : a ∉ Model.height N K) (hn : n ∈ ZFSet.omega.{u}) :
    ∃ b ∈ Y, b ∈ K ∧ Nb T a n b := by
  have hWo := isOrdinal_aleph1In (M := N)
  have hWK := hK.aleph1 hT
  obtain ⟨β, hβK, hβW, hβ⟩ := hK.witness hWK (P := fun β ↦ ∀ a ∈ aleph1In N, a ∉ β →
      ∀ n ∈ ZFSet.omega.{u}, ∃ b ∈ Y, b ∈ β ∧ Nb T a n b)
    (.ball 1 ((PureDelta0.mem 0 1).not.imp (.ball 5 (.bex 4 ((PureDelta0.mem 0 3).and
      (delta0_nb 6 2 1 0)))))) [aleph1In N, Y, T, ZFSet.omega]
    (by simp [hWK, hY, hT, hK.omega_mem hT]) (fun _ _ ↦ Iff.rfl)
    (h.exists_height (hK.trans hT) (hK.trans hY) hYs hYc)
  have hβδ : β ∈ Model.height N K := ZFSet.mem_inter.mpr ⟨hβK, hβW⟩
  have hδ := hWo.mem hK.height_mem
  obtain ⟨b, hb, hbβ, hab⟩ := hβ a ha (fun haβ ↦ haK (hδ.isTransitive.mem_trans haβ hβδ)) n hn
  exact ⟨b, hb, (ZFSet.mem_inter.mp (hδ.isTransitive.mem_trans hbβ hβδ)).1, hab⟩

end IsDenseSystemIn

end TopologyByExample.Forcing.SubOstaszewski
