/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.GradedFull.SmallPoset
public import TopologyByExample.Forcing.TreePoset.Iso
import TopologyByExample.Forcing.TreePoset.Promise
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.SymmetricSystems.Operations

/-!
# Isomorphisms of submodels and small conditions

Let `h : K₁ ≅ K₂` be an isomorphism of countable elementary submodels which fixes the set of nodes.
Then `h` maps small conditions in `K₁` to small conditions in `K₂`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.PartitionForcing.SmallTrees

open TransitiveModel PPointLimit ProperIteration TreePoset
open SymmetricSystems (hered_of_countable)

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {θ K₁ K₂ h T S x c d a A B F p Z s : ZFSet.{u}}

/-- Elements of a submodel with the same elements in the submodel are equal. -/
theorem eq_of_model {K : ZFSet.{u}} (hK : Model V θ K) (hA : A ∈ K) (hB : B ∈ K)
    (h : ∀ x ∈ K, x ∈ A ↔ x ∈ B) : A = B := by
  have hsub {A B : ZFSet.{u}} (hA : A ∈ K) (hB : B ∈ K) (hAB : ∀ x ∈ K, x ∈ A → x ∈ B) :
      A ⊆ B := fun x hx ↦ by
    by_contra hn
    obtain ⟨y, hy, hyA, hyB⟩ := hK.witness hA (P := fun x ↦ x ∉ B)
      (PureDelta0.mem 0 1).not [B] (by simpa using hB) (fun _ _ ↦ Iff.rfl) ⟨x, hx, hn⟩
    exact hyB (hAB y hy hyA)
  exact ZFSet.ext fun x ↦ ⟨fun hx ↦ hsub hA hB (fun y hy ↦ (h y hy).mp) hx,
    fun hx ↦ hsub hB hA (fun y hy ↦ (h y hy).mpr) hx⟩

section
variable (H : IsoPair V θ K₁ K₂ h)
include H

/-- The isomorphism fixes `ω₁`. -/
theorem map_aleph1 (hx : x ∈ K₁) : apply h (aleph1In V) = aleph1In V := by
  have h1 := H.model₁.aleph1 hx
  refine eq_of_model H.model₂ (H.image h1) (H.model₂.aleph1 (H.image hx)) fun y hy ↦ ?_
  have hh {ξ} (h : ξ ∈ aleph1In V) :=
    ordinal_mem_heredCardLtIn (M := V) aleph1In_mem isCardinalIn_aleph1In h
  constructor
  · intro h
    obtain ⟨ξ, hξ, rfl⟩ := H.preimage hy
    have hξ1 := (H.mem_iff hξ h1).mpr h
    rwa [H.fix hξ (hh hξ1)]
  · intro h
    have hy1 := H.mem_left hy (hh h)
    exact H.fix hy1 (hh h) ▸ (H.mem_iff hy1 h1).mp h

variable (hP : nodes V ∈ K₁) (hh : apply h (nodes V) = nodes V)
include hP hh

/-- The isomorphism preserves being a node, in both directions. -/
theorem move_nodes_iff (hc : c ∈ K₁) : c ∈ nodes V ↔ apply h c ∈ nodes V := by
  have := H.mem_iff hc hP
  rwa [hh] at this

/-- The isomorphism moves the tree of a node and keeps its sequence. -/
theorem move_node (hc : ZFSet.pair T x ∈ nodes V) (hcK : ZFSet.pair T x ∈ K₁) :
    ZFSet.pair (apply h T) x ∈ nodes V ∧ apply h (ZFSet.pair T x) = ZFSet.pair (apply h T) x := by
  obtain ⟨hTK, hxK⟩ := H.model₁.unpair hcK
  obtain ⟨hT, hx⟩ := pair_mem_nodes.mp hc
  have he : apply h (ZFSet.pair T x) = ZFSet.pair (apply h T) x := by
    rw [H.map_pair hTK hxK, H.fix hxK (node_hered hT hx)]
  exact ⟨he ▸ (move_nodes_iff H hP hh hcK).mp hc, he⟩

/-- Every node of the second submodel comes from a node of the first with the same function. -/
theorem exists_preimage (hc : ZFSet.pair S x ∈ nodes V) (hcK : ZFSet.pair S x ∈ K₂) :
    ∃ T, ZFSet.pair T x ∈ nodes V ∧ ZFSet.pair T x ∈ K₁ ∧ apply h T = S := by
  obtain ⟨c, hcK', he⟩ := H.preimage hcK
  have hc' := (move_nodes_iff H hP hh hcK').mpr (he ▸ hc)
  obtain ⟨T, hT, y, hy, rfl⟩ := mem_nodes.mp hc'
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((move_node H hP hh hc' hcK').2.symm.trans he)
  exact ⟨T, hc', hcK', rfl⟩

/-- Finite sets of nodes are mapped to finite sets of nodes. -/
private theorem move_fin (hs : s ∈ fins V) (hsK : s ∈ K₁) : apply h s ∈ fins V := by
  obtain ⟨hn, hf⟩ := mem_fins.mp hs
  have hsc := isCountableIn_of_isFiniteIn (trans fins_mem hs)
    (CohenSymmetry.finite_in (trans fins_mem hs) hf)
  have hsub := H.model₁.countable_subset hsK hsc
  refine mem_fins.mpr ⟨fun c hc ↦ ?_, (hf.image (apply h)).subset fun c hc ↦ ?_⟩ <;>
    obtain ⟨d, hd, rfl⟩ := (H.mem_image hsK hsc).mp hc
  · exact (move_nodes_iff H hP hh (hsub hd)).mp (hn hd)
  · exact ⟨d, hd, rfl⟩

/-- The isomorphism fixes the set of finite sets of nodes. -/
theorem map_fins : apply h (fins V) = fins V := by
  have hfK := model_finSubsets_mem H.model₁ hP
  have hP₂ : nodes V ∈ K₂ := hh ▸ H.image hP
  refine eq_of_model H.model₂ (H.image hfK) (model_finSubsets_mem H.model₂ hP₂) fun y hy ↦ ?_
  constructor
  · intro hs
    obtain ⟨s, hs', rfl⟩ := H.preimage hy
    exact move_fin H hP hh ((H.mem_iff hs' hfK).mpr hs) hs'
  · intro hs
    obtain ⟨i, I, hi⟩ := H.symm
    have hsy := move_fin I hP₂ (by have := hi _ hP; rwa [hh] at this) hs hy
    have h' := (H.mem_iff (I.image hy) hfK).mp hsy
    obtain ⟨s, hs', rfl⟩ := H.preimage hy
    rwa [hi s hs'] at h'

/-- Small promises are mapped to small promises. -/
theorem move_promise (hZ : Z ∈ proms V) (hZs : Z ∈ Small V) (hZK : Z ∈ K₁) :
    apply h Z ∈ proms V ∧ apply h Z ∈ Small V := by
  have hK := H.model₁
  have hK' := H.model₂
  have h1K := hK.aleph1 hZK
  have hfK := model_finSubsets_mem hK hP
  have h1 := map_aleph1 H hZK
  have hf := map_fins H hP hh
  obtain ⟨hZV, hZW, hZp⟩ := mem_proms.mp hZ
  have hV := hK'.trans (H.image hZK)
  have hR : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ z ∈ ρ 0, ∃ β ∈ ρ 1, ∃ s ∈ ρ 2,
      z = ZFSet.pair β s) := .ball 0 (.bex 2 (.bex 4 (PureDelta0.isPair 1 0 2)))
  have hW := (H.transfer_list hR [Z, aleph1In V, fins V] (by simp [hZK, h1K, hfK]) hZK).mp
    fun z hz ↦ ZFSet.mem_prod.mp (hZW hz)
  have hp := (H.transfer_list (pureDelta0_isPromise 1 2 0) [Z, aleph1In V, fins V]
    (by simp [hZK, h1K, hfK]) hZK).mp hZp
  simp only [List.map_cons, List.map_nil, h1, hf] at hW hp
  have hW' : apply h Z ⊆ ZFSet.prod (aleph1In V) (fins V) := fun z hz ↦ ZFSet.mem_prod.mpr (hW z hz)
  refine ⟨mem_proms.mpr ⟨hV, hW', hp⟩, ?_⟩
  -- the size
  have hi : HasInjectionIn V Z (aleph1In V) := by
    obtain ⟨e, he, hei⟩ := small_size hZs
    exact hasInjectionIn_trans hZV (tc_mem hZV) aleph1In_mem
      (hasInjectionIn_of_subset hZV (subset_tc Z)) ⟨e, he, hei⟩
  obtain ⟨f, hf, hfi⟩ := hi
  have hfH : f ∈ heredCardLtIn V θ := subset_mem_heredCardLtIn_of_mem H.mem H.regular.1 hf
    (prod_mem_heredCardLtIn H.mem H.regular H.omega (hK.hered hZK) (hK.hered h1K)) hfi.1.1
  have hS : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ IsInjection (ρ 1) (ρ 2) (ρ 0)) :=
    ((PureDelta0.isFunc 1 2 0).and (PureDelta0.ball 1 (PureDelta0.ball 2 (PureDelta0.ball 4
      ((PureDelta0.pair_mem 2 0 3).imp ((PureDelta0.pair_mem 1 0 3).imp
        (PureDelta0.eq 2 1))))))).of_iff fun _ ↦ Iff.rfl
  obtain ⟨φ, hφ', hφ⟩ := hS
  let ρ : ℕ → ZFSet.{u} := fun | 0 => Z | _ => aleph1In V
  have hρ (i) : ρ i ∈ K₁ := by cases i <;> assumption
  obtain ⟨g, hg, hr⟩ := elemSubmodel_witness H.left.2.2 hρ (φ := φ) ⟨f, hfH,
    (hφ _ H.trans_hered _ fun i ↦ by
      rcases i with _ | i
      · exact hfH
      · exact H.left.2.2.1 (hρ i)).mpr hfi⟩
  have hg' : IsInjection Z (aleph1In V) g := (hφ _ H.trans_hered _ fun i ↦ by
    rcases i with _ | i
    · exact H.left.2.2.1 hg
    · exact H.left.2.2.1 (hρ i)).mp hr
  have ht := (H.transfer_list ⟨φ, hφ', hφ⟩ [g, Z, aleph1In V] (by simp [hg, hZK, h1K]) hZK).mp hg'
  simp only [List.map_cons, List.map_nil, h1] at ht
  refine small_of_subset hV (fun z hz ↦ ?_) ⟨_, hK'.trans (H.image hg), ht⟩
  obtain ⟨β, hβ, s, hs, rfl⟩ := ZFSet.mem_prod.mp (hW' hz)
  refine small_pair (ordinal_mem_heredCardLtIn aleph2In_mem isCardinalIn_aleph2In
    (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In hβ)) ?_
  have hsV := trans fins_mem hs
  exact hered_of_countable hsV (fun c hc ↦ node_small ((mem_fins.mp hs).1 hc))
    (isCountableIn_of_isFiniteIn hsV (CohenSymmetry.finite_in hsV (mem_fins.mp hs).2))

/-- The isomorphism maps small conditions to small conditions, component by component. -/
theorem move_cond (hp : ZFSet.pair a F ∈ conds' V) (hpK : ZFSet.pair a F ∈ K₁) :
    apply h (ZFSet.pair a F) = ZFSet.pair (apply h a) (apply h F) ∧
      ZFSet.pair (apply h a) (apply h F) ∈ conds' V ∧
        ZFSet.pair (apply h a) (apply h F) ∈ K₂ := by
  have hK := H.model₁
  have hK' := H.model₂
  obtain ⟨ha, hF⟩ := hK.unpair hpK
  have he := H.map_pair ha hF
  have h1K := hK.aleph1 ha
  have hfK := model_finSubsets_mem hK hP
  have h1 := map_aleph1 H ha
  have hf := map_fins H hP hh
  obtain ⟨hp, hFs⟩ := pair_mem_conds'.mp hp
  obtain ⟨⟨haV, han, hac⟩, ⟨hFV, hFp, hFc⟩, hg⟩ := pair_mem_conds.mp hp
  have haK := hK.countable_subset ha hac
  have hFK := hK.countable_subset hF hFc
  have hR : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      (∀ c ∈ ρ 0, ∀ d ∈ ρ 0, NodeLe c d → c = d) ∧ (∀ c ∈ ρ 0, ∃ Z ∈ ρ 1, Watches Z c) ∧
      ∃ α ∈ ρ 2, (∀ c ∈ ρ 0, LevLe c α) ∧ ∀ Z ∈ ρ 1, ∀ E ∈ ρ 3, ∃ s ∈ ρ 3,
        ZFSet.pair α s ∈ Z ∧ (∀ c ∈ s, c ∉ E) ∧ Free s (ρ 0)) :=
    (PureDelta0.ball 0 (PureDelta0.ball 1 ((pureDelta0_nodeLe 1 0).imp
      (PureDelta0.eq 1 0)))).and ((PureDelta0.ball 0 (PureDelta0.bex 2
        (pureDelta0_watches 0 1))).and (PureDelta0.bex 2 ((PureDelta0.ball 1
          (pureDelta0_levLe 0 1)).and (pureDelta0_spread 4 1 2 0))))
  have ht := (H.transfer_list hR [a, F, aleph1In V, fins V] (by simp [ha, hF, h1K, hfK]) ha).mp hg
  simp only [List.map_cons, List.map_nil, h1, hf] at ht
  have hm (Z) (hZ : Z ∈ apply h F) : Z ∈ proms V ∧ Z ∈ Small V := by
    obtain ⟨Y, hY, rfl⟩ := (H.mem_image hF hFc).mp hZ
    exact move_promise H hP hh (hFp hY) (hFs Y hY) (hFK hY)
  refine ⟨he, pair_mem_conds'.mpr ⟨pair_mem_conds.mpr ⟨⟨hK'.trans (H.image ha), fun c hc ↦ ?_,
    H.countable_image ha hac⟩, ⟨hK'.trans (H.image hF), fun Z hZ ↦ (hm Z hZ).1,
      H.countable_image hF hFc⟩, ht⟩, fun Z hZ ↦ (hm Z hZ).2⟩, he ▸ H.image hpK⟩
  obtain ⟨d, hd, rfl⟩ := (H.mem_image ha hac).mp hc
  exact (move_nodes_iff H hP hh (haK hd)).mp (han hd)

end

end TopologyByExample.Forcing.PartitionForcing.SmallTrees
