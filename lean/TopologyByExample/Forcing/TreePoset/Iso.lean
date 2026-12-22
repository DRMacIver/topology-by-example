/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TreePoset.Main
public import TopologyByExample.Forcing.ProperIteration.Pic

/-!
# Isomorphisms of submodels acting on nodes and conditions

Let `h : K₁ ≅ K₂` be an isomorphism of countable elementary submodels fixing the set of
conditions. A node `(T, x)` in `K₁` is mapped to the node `(h T, x)`. If `T` and `h S` are the
same tree, for `T` and `S` in `K₁`, then `S = T`, because `S` and `h S` have the same elements in
`K₁`.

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
variable {θ K₁ K₂ h T S x c d a F p Z : ZFSet.{u}}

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

section
variable (H : IsoPair V θ K₁ K₂ h) (hP : conds V ∈ K₁) (hh : apply h (conds V) = conds V)
include H hP hh

/-- The isomorphism preserves being a node, in both directions. -/
theorem map_nodes_iff (hc : c ∈ K₁) : c ∈ nodes V ↔ apply h c ∈ nodes V := by
  rw [mem_nodes_iff, mem_nodes_iff]
  have ht := H.transfer_list (pureDelta0_nodes 0 1) [c, conds V] (by simp [hc, hP]) hc
  simp only [List.map_cons, List.map_nil, hh] at ht
  exact ht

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

/-- The isomorphism maps Souslin trees to Souslin trees. -/
theorem map_tree (hT : T ∈ trees V) (hTK : T ∈ K₁) : apply h T ∈ trees V := by
  obtain ⟨x, hxK, hx⟩ := H.model₁.pick hTK
    ((ZFSet.eq_empty_or_nonempty T).resolve_left (mem_trees.mp hT).2.2.1)
  exact (pair_mem_nodes.mp (map_node H hP hh (pair_mem_nodes.mpr ⟨hT, hx⟩)
    (H.model₁.pair hTK hxK)).1).1

omit hP hh in
/-- A tree of the first submodel which is the image of a tree of the first submodel is fixed. -/
theorem tree_eq (hT : T ∈ trees V) (hTK : T ∈ K₁) (hS : S ∈ trees V) (hSK : S ∈ K₁)
    (he : T = apply h S) : S = T := by
  have hsub {A B : ZFSet.{u}} (hA : A ∈ K₁) (hB : B ∈ K₁) (hAB : ∀ x ∈ K₁, x ∈ A → x ∈ B) :
      A ⊆ B := fun x hx ↦ by
    by_contra hn
    obtain ⟨y, hy, hyA, hyB⟩ := H.model₁.witness hA (P := fun x ↦ x ∉ B)
      (PureDelta0.mem 0 1).not [B] (by simpa using hB) (fun _ _ ↦ Iff.rfl) ⟨x, hx, hn⟩
    exact hyB (hAB y hy hyA)
  refine ZFSet.ext fun x ↦ ⟨fun hx ↦ hsub hSK hTK (fun y hy hyS ↦ ?_) hx,
    fun hx ↦ hsub hTK hSK (fun y hy hyT ↦ ?_) hx⟩
  · exact he ▸ H.fix hy (node_hered hS hyS) ▸ (H.mem_iff hy hSK).mp hyS
  · refine (H.mem_iff hy hSK).mpr ?_
    rw [H.fix hy (node_hered hT hyT), ← he]
    exact hyT

/-- The isomorphism maps conditions to conditions, component by component. -/
theorem map_cond (hp : ZFSet.pair a F ∈ conds V) (hpK : ZFSet.pair a F ∈ K₁) :
    apply h (ZFSet.pair a F) = ZFSet.pair (apply h a) (apply h F) ∧
      ZFSet.pair (apply h a) (apply h F) ∈ conds V ∧ ZFSet.pair (apply h a) (apply h F) ∈ K₂ := by
  obtain ⟨ha, hF⟩ := H.model₁.unpair hpK
  have he := H.map_pair ha hF
  exact ⟨he, he ▸ hh ▸ (H.mem_iff hpK hP).mp hp, he ▸ H.image hpK⟩

end

end TopologyByExample.Forcing.TreePoset
