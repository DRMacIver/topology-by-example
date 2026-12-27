/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperIteration.Pic
public import TopologyByExample.Forcing.TreePoset.Params
import TopologyByExample.Forcing.CohenSymmetry.Finite

/-!
# Isomorphisms of submodels acting on nodes and conditions

Let `h : K₁ ≅ K₂` be an isomorphism of countable elementary submodels fixing the set of nodes, for
instance because it fixes the set of conditions. A node `(T, x)` in `K₁` is mapped to the node
`(h T, x)`. If `T` and `h S` are the same tree, for `T` and `S` in `K₁`, then `S = T`, because `S`
and `h S` have the same elements in `K₁`. Promises and conditions in `K₁` are mapped to promises
and conditions.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.ProperIteration.IsoPair

open TransitiveModel PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ K₁ K₂ h x y a : ZFSet.{u}}

section
variable (H : IsoPair V θ K₁ K₂ h)
include H

/-- The domain of an isomorphism pair is a submodel as in `Model`. -/
theorem model₁ : Model V θ K₁ := ⟨H.mem, H.regular, H.large, H.left⟩

/-- The range of an isomorphism pair is a submodel as in `Model`. -/
theorem model₂ : Model V θ K₂ := ⟨H.mem, H.regular, H.large, H.right⟩

/-- The isomorphism preserves membership in both directions. -/
theorem mem_iff (hx : x ∈ K₁) (hy : y ∈ K₁) : x ∈ y ↔ apply h x ∈ apply h y := H.iso.2 x hx y hy

/-- The graph of the isomorphism contains each point with its value. -/
theorem pair_mem (hx : x ∈ K₁) : ZFSet.pair x (apply h x) ∈ h :=
  pair_apply_mem (isFunction_of_isFunc H.iso.1.1.1) ((dom_eq_of_isFunc H.iso.1.1.1).symm ▸ hx)

/-- The graph of the isomorphism in terms of its values. -/
theorem pair_mem_iff : ZFSet.pair x y ∈ h ↔ x ∈ K₁ ∧ apply h x = y := by
  constructor
  · intro hxy
    exact ⟨(ZFSet.pair_mem_prod.mp (H.iso.1.1.1.1 hxy)).1,
      apply_eq_of_mem (isFunction_of_isFunc H.iso.1.1.1) hxy⟩
  · rintro ⟨hx, rfl⟩
    exact H.pair_mem hx

/-- The isomorphism is injective. -/
theorem inj (hx : x ∈ K₁) (hy : y ∈ K₁) (he : apply h x = apply h y) : x = y :=
  H.iso.1.1.2 x hx y hy _ (H.image hy) (he ▸ H.pair_mem hx) (H.pair_mem hy)

/-- The inverse isomorphism. -/
theorem symm : ∃ i, IsoPair V θ K₂ K₁ i ∧ ∀ x ∈ K₁, apply i (apply h x) = x := by
  have hK₁ := H.left.1
  have hK₂ := H.right.1
  have hm {y x : ZFSet.{u}} : ZFSet.pair y x ∈ invFunc K₁ K₂ h ↔ x ∈ K₁ ∧ apply h x = y := by
    rw [pair_mem_invFunc, H.pair_mem_iff]
    constructor
    · exact fun h ↦ h.2.2
    · rintro ⟨hx, rfl⟩
      exact ⟨hx, H.image hx, hx, rfl⟩
  have hf : ZFSet.IsFunc K₂ K₁ (invFunc K₁ K₂ h) := by
    refine ⟨fun p hp ↦ (ZFSet.mem_sep.mp hp).1, fun y hy ↦ ?_⟩
    obtain ⟨x, hx, rfl⟩ := H.preimage hy
    refine ⟨x, hm.mpr ⟨hx, rfl⟩, fun z hz ↦ ?_⟩
    obtain ⟨hz, he⟩ := hm.mp hz
    exact H.inj hz hx he
  have ha (x) (hx : x ∈ K₁) : apply (invFunc K₁ K₂ h) (apply h x) = x :=
    apply_eq_of_mem (isFunction_of_isFunc hf) (hm.mpr ⟨hx, rfl⟩)
  refine ⟨_, ⟨H.mem, H.regular, H.large, H.right, H.left, invFunc_mem hK₁ hK₂ H.map_mem,
    ⟨⟨hf, ?_⟩, hf, fun x hx ↦ ⟨_, H.image hx, hm.mpr ⟨hx, rfl⟩⟩⟩, ?_⟩, ha⟩
  · intro x _ y _ z _ h₁ h₂
    exact (hm.mp h₁).2.symm.trans (hm.mp h₂).2
  · intro x' hx' y' hy'
    obtain ⟨x, hx, rfl⟩ := H.preimage hx'
    obtain ⟨y, hy, rfl⟩ := H.preimage hy'
    rw [ha x hx, ha y hy]
    exact (H.mem_iff hx hy).symm

/-- Hereditarily countable elements of the first submodel are in the second. -/
theorem mem_right (hx : x ∈ K₁) (hc : x ∈ heredCardLtIn V (aleph1In V)) : x ∈ K₂ :=
  H.fix hx hc ▸ H.image hx

/-- Hereditarily countable elements of the second submodel are in the first. -/
theorem mem_left (hx : x ∈ K₂) (hc : x ∈ heredCardLtIn V (aleph1In V)) : x ∈ K₁ := by
  obtain ⟨i, hi, -⟩ := H.symm
  exact hi.mem_right hx hc

/-- The submodels have the same countable ordinals. -/
theorem height_eq : Model.height V K₁ = Model.height V K₂ := by
  ext x
  have hx (h : x ∈ aleph1In V) :=
    ordinal_mem_heredCardLtIn (M := V) aleph1In_mem isCardinalIn_aleph1In h
  constructor <;> intro h <;> obtain ⟨h₁, h₂⟩ := ZFSet.mem_inter.mp h
  exacts [ZFSet.mem_inter.mpr ⟨H.mem_right h₁ (hx h₂), h₂⟩,
    ZFSet.mem_inter.mpr ⟨H.mem_left h₁ (hx h₂), h₂⟩]

/-- Transfer of a bounded statement with listed parameters. -/
theorem transfer_list {R : (ℕ → ZFSet.{u}) → Prop} (hR : PureDelta0 R) (l : List ZFSet.{u})
    (hl : ∀ x ∈ l, x ∈ K₁) (hx : x ∈ K₁) :
    R (envOfList l) ↔ R (envOfList (l.map (apply h))) := by
  have h0 : (∅ : ZFSet.{u}) ∈ K₁ :=
    elemSubmodel_empty_mem H.mem H.regular H.omega H.left.2.2 ⟨x, hx⟩
  have hf : apply h (∅ : ZFSet.{u}) = ∅ := H.fix h0
    (empty_mem_heredCardLtIn aleph1In_mem isCardinalIn_aleph1In omega_mem_aleph1In)
  have hl' (i) : envOfList l i ∈ K₁ := by
    unfold envOfList
    by_cases hj : i < l.length
    · simp only [List.getD, hj, getElem?_pos, Option.getD_some, hl _ (List.getElem_mem hj)]
    simpa only [List.getD, List.getElem?_eq_none (Nat.le_of_not_gt hj), Option.getD_none] using h0
  rw [H.transfer hR hl']
  refine iff_of_eq (congrArg R (funext fun i ↦ ?_))
  unfold envOfList
  by_cases hj : i < l.length
  · simp [List.getD, hj]
  · simp [List.getD, List.getElem?_eq_none (Nat.le_of_not_gt hj), hf]

/-- The isomorphism commutes with pairs. -/
theorem map_pair (hx : x ∈ K₁) (hy : y ∈ K₁) :
    apply h (ZFSet.pair x y) = ZFSet.pair (apply h x) (apply h y) :=
  (H.transfer_list (PureDelta0.isPair 1 2 0) [ZFSet.pair x y, x, y]
    (by simp [hx, hy, H.model₁.pair hx hy]) hx).mp rfl

/-- The elements of the image of a countable set are the images of its elements. -/
theorem mem_image (ha : a ∈ K₁) (hc : IsCountableIn V a) :
    y ∈ apply h a ↔ ∃ x ∈ a, apply h x = y := by
  have hs := H.model₁.countable_subset ha hc
  have hs' := H.model₂.countable_subset (H.image ha) (H.countable_image ha hc)
  constructor
  · intro hy
    obtain ⟨x, hx, rfl⟩ := H.preimage (hs' hy)
    exact ⟨x, (H.mem_iff hx ha).mpr hy, rfl⟩
  · rintro ⟨x, hx, rfl⟩
    exact (H.mem_iff (hs hx) ha).mp hx

end

end TopologyByExample.Forcing.ProperIteration.IsoPair

namespace TopologyByExample.Forcing.TreePoset

open TransitiveModel PPointLimit ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {θ K₁ K₂ h T S x c d s a A B C F p Z : ZFSet.{u}}

/-- Nodes are hereditarily countable functions. -/
theorem node_hered (hT : T ∈ trees V) (hx : x ∈ T) : x ∈ heredCardLtIn V (aleph1In V) := by
  obtain ⟨hTV, hS⟩ := mem_trees.mp hT
  obtain ⟨α, hα, hf⟩ := hS.1 x hx
  have h1 : aleph1In V ∈ V := aleph1In_mem
  have hc := isCardinalIn_aleph1In (M := V)
  have h2 : zfNat.{u} 2 ∈ aleph1In V := isOrdinal_aleph1In.isTransitive _ omega_mem_aleph1In
    (zfNat_mem_omega 2)
  exact subset_mem_heredCardLtIn_of_mem h1 hc (trans hTV hx)
    (prod_mem_heredCardLtIn h1 isRegularCardinalIn_aleph1In omega_mem_aleph1In
      (ordinal_mem_heredCardLtIn h1 hc hα) (ordinal_mem_heredCardLtIn h1 hc h2)) hf.1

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

/-- An isomorphism which fixes a set of conditions containing every node fixes the set of nodes. -/
theorem map_nodes_of_iff (hC : ∀ c, c ∈ nodes V ↔ ∃ p ∈ C, ∃ a F, p = ZFSet.pair a F ∧
    ∃ Z ∈ F, ∃ z ∈ Z, ∃ β s, z = ZFSet.pair β s ∧ c ∈ s) (hCK : C ∈ K₁) (hh : apply h C = C) :
    apply h (nodes V) = nodes V := by
  have hn := model_nodes_mem_of_iff H.model₁ hCK hC
  refine eq_of_model H.model₂ (H.image hn) (model_nodes_mem_of_iff H.model₂ (hh ▸ H.image hCK) hC)
    fun y hy ↦ ?_
  obtain ⟨x, hx, rfl⟩ := H.preimage hy
  rw [← H.mem_iff hx hn, hC, hC]
  have ht := H.transfer_list (pureDelta0_nodes 0 1) [x, C] (by simp [hx, hCK]) hx
  simp only [List.map_cons, List.map_nil, hh] at ht
  exact ht

/-- An isomorphism which fixes the set of conditions fixes the set of nodes. -/
theorem map_nodes (hP : conds V ∈ K₁) (hh : apply h (conds V) = conds V) :
    apply h (nodes V) = nodes V :=
  map_nodes_of_iff H (fun _ ↦ mem_nodes_iff) hP hh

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
theorem map_nodes_iff (hc : c ∈ K₁) : c ∈ nodes V ↔ apply h c ∈ nodes V := by
  have := H.mem_iff hc hP
  rwa [hh] at this

/-- The isomorphism moves the tree of a node and keeps its sequence. -/
theorem map_node (hc : ZFSet.pair T x ∈ nodes V) (hcK : ZFSet.pair T x ∈ K₁) :
    ZFSet.pair (apply h T) x ∈ nodes V ∧ apply h (ZFSet.pair T x) = ZFSet.pair (apply h T) x := by
  obtain ⟨hTK, hxK⟩ := H.model₁.unpair hcK
  obtain ⟨hT, hx⟩ := pair_mem_nodes.mp hc
  have he : apply h (ZFSet.pair T x) = ZFSet.pair (apply h T) x := by
    rw [H.map_pair hTK hxK, H.fix hxK (node_hered hT hx)]
  exact ⟨he ▸ (map_nodes_iff H hP hh hcK).mp hc, he⟩

/-- Every node of the second submodel comes from a node of the first with the same function. -/
theorem exists_node_preimage (hc : ZFSet.pair S x ∈ nodes V) (hcK : ZFSet.pair S x ∈ K₂) :
    ∃ T, ZFSet.pair T x ∈ nodes V ∧ ZFSet.pair T x ∈ K₁ ∧ apply h T = S := by
  obtain ⟨c, hcK', he⟩ := H.preimage hcK
  have hc' := (map_nodes_iff H hP hh hcK').mpr (he ▸ hc)
  obtain ⟨T, hT, y, hy, rfl⟩ := mem_nodes.mp hc'
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((map_node H hP hh hc' hcK').2.symm.trans he)
  exact ⟨T, hc', hcK', rfl⟩

/-- Finite sets of nodes are mapped to finite sets of nodes. -/
private theorem map_fin (hs : s ∈ fins V) (hsK : s ∈ K₁) : apply h s ∈ fins V := by
  obtain ⟨hn, hf⟩ := mem_fins.mp hs
  have hsc := isCountableIn_of_isFiniteIn (trans fins_mem hs)
    (CohenSymmetry.finite_in (trans fins_mem hs) hf)
  have hsub := H.model₁.countable_subset hsK hsc
  refine mem_fins.mpr ⟨fun c hc ↦ ?_, (hf.image (apply h)).subset fun c hc ↦ ?_⟩ <;>
    obtain ⟨d, hd, rfl⟩ := (H.mem_image hsK hsc).mp hc
  · exact (map_nodes_iff H hP hh (hsub hd)).mp (hn hd)
  · exact ⟨d, hd, rfl⟩

/-- The isomorphism fixes the set of finite sets of nodes. -/
theorem map_fins : apply h (fins V) = fins V := by
  have hfK := model_finSubsets_mem H.model₁ hP
  have hP₂ : nodes V ∈ K₂ := hh ▸ H.image hP
  refine eq_of_model H.model₂ (H.image hfK) (model_finSubsets_mem H.model₂ hP₂) fun y hy ↦ ?_
  constructor
  · intro hs
    obtain ⟨s, hs', rfl⟩ := H.preimage hy
    exact map_fin H hP hh ((H.mem_iff hs' hfK).mpr hs) hs'
  · intro hs
    obtain ⟨i, I, hi⟩ := H.symm
    have hsy := map_fin I hP₂ (by have := hi _ hP; rwa [hh] at this) hs hy
    have h' := (H.mem_iff (I.image hy) hfK).mp hsy
    obtain ⟨s, hs', rfl⟩ := H.preimage hy
    rwa [hi s hs'] at h'

omit hP hh in
/-- A tree of the first submodel which is the image of a tree of the first submodel is fixed. -/
theorem tree_eq (hT : T ∈ trees V) (hTK : T ∈ K₁) (hS : S ∈ trees V) (hSK : S ∈ K₁)
    (he : T = apply h S) : S = T :=
  eq_of_model H.model₁ hSK hTK fun y hy ↦
    ⟨fun hyS ↦ he ▸ H.fix hy (node_hered hS hyS) ▸ (H.mem_iff hy hSK).mp hyS,
      fun hyT ↦ (H.mem_iff hy hSK).mpr (by rwa [H.fix hy (node_hered hT hyT), ← he])⟩

/-- Promises are mapped to promises. -/
theorem map_promise (hZ : Z ∈ proms V) (hZK : Z ∈ K₁) : apply h Z ∈ proms V := by
  have hK := H.model₁
  have h1K := hK.aleph1 hZK
  have hfK := model_finSubsets_mem hK hP
  have h1 := map_aleph1 H hZK
  have hf := map_fins H hP hh
  obtain ⟨-, hZW, hZp⟩ := mem_proms.mp hZ
  have hR : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ z ∈ ρ 0, ∃ β ∈ ρ 1, ∃ s ∈ ρ 2,
      z = ZFSet.pair β s) := .ball 0 (.bex 2 (.bex 4 (PureDelta0.isPair 1 0 2)))
  have hW := (H.transfer_list hR [Z, aleph1In V, fins V] (by simp [hZK, h1K, hfK]) hZK).mp
    fun z hz ↦ ZFSet.mem_prod.mp (hZW hz)
  have hp := (H.transfer_list (pureDelta0_isPromise 1 2 0) [Z, aleph1In V, fins V]
    (by simp [hZK, h1K, hfK]) hZK).mp hZp
  simp only [List.map_cons, List.map_nil, h1, hf] at hW hp
  exact mem_proms.mpr ⟨H.model₂.trans (H.image hZK), fun z hz ↦ ZFSet.mem_prod.mpr (hW z hz), hp⟩

/-- The isomorphism maps conditions to conditions, component by component. -/
theorem map_cond (hp : ZFSet.pair a F ∈ conds V) (hpK : ZFSet.pair a F ∈ K₁) :
    apply h (ZFSet.pair a F) = ZFSet.pair (apply h a) (apply h F) ∧
      ZFSet.pair (apply h a) (apply h F) ∈ conds V ∧
        ZFSet.pair (apply h a) (apply h F) ∈ K₂ := by
  have hK := H.model₁
  have hK' := H.model₂
  obtain ⟨ha, hF⟩ := hK.unpair hpK
  have he := H.map_pair ha hF
  have h1K := hK.aleph1 ha
  have hfK := model_finSubsets_mem hK hP
  have h1 := map_aleph1 H ha
  have hf := map_fins H hP hh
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
  refine ⟨he, pair_mem_conds.mpr ⟨⟨hK'.trans (H.image ha), fun c hc ↦ ?_,
    H.countable_image ha hac⟩, ⟨hK'.trans (H.image hF), fun Z hZ ↦ ?_,
      H.countable_image hF hFc⟩, ht⟩, he ▸ H.image hpK⟩
  · obtain ⟨d, hd, rfl⟩ := (H.mem_image ha hac).mp hc
    exact (map_nodes_iff H hP hh (haK hd)).mp (han hd)
  · obtain ⟨Y, hY, rfl⟩ := (H.mem_image hF hFc).mp hZ
    exact map_promise H hP hh (hFp hY) (hFK hY)

end

end TopologyByExample.Forcing.TreePoset
