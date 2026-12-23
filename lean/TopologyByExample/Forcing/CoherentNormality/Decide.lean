/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentNormality.Internal
public import TopologyByExample.Forcing.CoherentNormality.Reading
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.SouslinExtension.Basic
import TopologyByExample.Forcing.SouslinExtension.Cardinals
import TopologyByExample.Forcing.TreePoset.Nodes

/-!
# Nodes deciding the sections of a relation

Consider a relation in the extension by a branch of a Souslin tree `S` which satisfies the
hypotheses of the colouring principle, and a set `E` of the ground model from which each branch
through a node `s₀` reads such a relation. The section of the relation at a countable ordinal `a` is
a countable set, so it belongs to the ground model, and each branch through `s₀` has a node which
decides it. We consider the set `nodes` of the pairs of an ordinal `a` and a minimal node deciding
the section at `a`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.CoherentNormality

open TransitiveModel CoherentTree SouslinPair

/-- A relation in the ground model which gives a relation with the hypotheses of the colouring
principle for each branch through the node `s₀`. -/
structure ColourReading (N : CTM.{u}) {S : ZFSet.{u}} (hS : S ∈ N.carrier)
    (hT : IsBinarySouslinTreeIn N.carrier S) (E s₀ : ZFSet.{u}) (R : Set ZFSet.{u} → ZFSet.{u}) :
    Prop extends
    Reading N hS hT (ZFSet.prod (ZFSet.prod (aleph1In N.carrier) ZFSet.omega) (aleph1In N.carrier))
      E R where
  node : s₀ ∈ S
  hyp : ∀ b (hb : IsGeneric (b3SouslinTreePoset S hS hT) b), s₀ ∈ b →
    ColouringHypotheses (N.extend _ hb).carrier (aleph1In N.carrier) ZFSet.omega (R b)

/-- The node `s` puts the triple of `a`, `m` and `c` into the relation read from `E`. -/
@[expose] def Puts (E s a m c : ZFSet.{u}) : Prop :=
  ZFSet.pair s (ZFSet.pair (ZFSet.pair a m) c) ∈ E

/-- The node `s` decides the section at `a`. -/
@[expose] def DecidesSection (N : CTM.{u}) (S E s₀ s a : ZFSet.{u}) : Prop :=
  s₀ ⊆ s ∧ a ⊆ dom s ∧ ∀ m ∈ ZFSet.omega, ∀ c ∈ aleph1In N.carrier,
    Puts E s a m c ∨ ∀ t ∈ S, s ⊆ t → ¬ Puts E t a m c

/-- Pairs of an ordinal `a` and a minimal node deciding the section at `a`. -/
@[expose] def nodes (N : CTM.{u}) (S E s₀ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun x ↦ ∃ a ∈ aleph1In N.carrier, ∃ s ∈ S, x = ZFSet.pair a s ∧
    DecidesSection N S E s₀ s a ∧ ∀ t ∈ S, t ⊆ s → DecidesSection N S E s₀ t a → t = s)
    (ZFSet.prod (aleph1In N.carrier) S)

/-- Membership in the set of nodes. -/
theorem mem_nodes {N : CTM.{u}} {S E s₀ a s : ZFSet.{u}} : ZFSet.pair a s ∈ nodes N S E s₀ ↔
    a ∈ aleph1In N.carrier ∧ s ∈ S ∧ DecidesSection N S E s₀ s a ∧
      ∀ t ∈ S, t ⊆ s → DecidesSection N S E s₀ t a → t = s := by
  refine ZFSet.mem_sep.trans ⟨fun ⟨_, a', ha, s', hs, he, h⟩ ↦ ?_, fun ⟨ha, hs, h⟩ ↦
    ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hs⟩, a, ha, s, hs, rfl, h⟩⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨ha, hs, h⟩

variable {N : CTM.{u}} {S : ZFSet.{u}} {hS : S ∈ N.carrier}
  {hT : IsBinarySouslinTreeIn N.carrier S} {b : Set ZFSet.{u}}

/-- A branch has nodes of each length above each of its nodes. -/
theorem exists_above (hb : IsGeneric (b3SouslinTreePoset S hS hT) b) {s₀ α : ZFSet.{u}}
    (hs₀ : s₀ ∈ b) (hα : α ∈ aleph1In N.carrier) : ∃ s ∈ b, s₀ ⊆ s ∧ α ⊆ dom s := by
  have hbr := isBranch_of_isGeneric hS hT hb
  obtain ⟨t, ht, hαt⟩ := hbr.cofinal α hα
  rcases hbr.chain s₀ hs₀ t ht with h | h
  · exact ⟨t, ht, h, hαt⟩
  refine ⟨s₀, hs₀, fun _ h ↦ h, fun x hx ↦ ?_⟩
  obtain ⟨y, hy⟩ := mem_dom.mp (hαt hx)
  exact mem_dom.mpr ⟨y, h hy⟩

/-- A node of a branch whose length is less than that of another node is contained in it. -/
theorem subset_of_dom_mem (hb : IsGeneric (b3SouslinTreePoset S hS hT) b) {s t α : ZFSet.{u}}
    (hs : s ∈ b) (ht : t ∈ b) (hα : dom s ∈ α) (hαt : α ⊆ dom t) : s ⊆ t := by
  rcases (isBranch_of_isGeneric hS hT hb).chain s hs t ht with h | h
  · exact h
  obtain ⟨y, hy⟩ := mem_dom.mp (hαt hα)
  exact (ZFSet.mem_irrefl _ (mem_dom.mpr ⟨y, h hy⟩)).elim

namespace ColourReading

variable {E s₀ : ZFSet.{u}} {R : Set ZFSet.{u} → ZFSet.{u}} (r : ColourReading N hS hT E s₀ R)

local notation "κ" => aleph1In N.carrier

/-- The code of a triple belongs to the set of codes. -/
theorem triple_mem {a m c : ZFSet.{u}} (ha : a ∈ κ) (hm : m ∈ ZFSet.omega) (hc : c ∈ κ) :
    ZFSet.pair (ZFSet.pair a m) c ∈ ZFSet.prod (ZFSet.prod κ ZFSet.omega) κ :=
  ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hm⟩, hc⟩

include r

/-- The relation at a triple is read from the set `E`. -/
theorem rel_iff (hb : IsGeneric (b3SouslinTreePoset S hS hT) b) {a m c : ZFSet.{u}} (ha : a ∈ κ)
    (hm : m ∈ ZFSet.omega) (hc : c ∈ κ) : Rel (R b) a m c ↔ ∃ s ∈ b, Puts E s a m c :=
  r.read b hb _ (triple_mem ha hm hc)

/-- A node decides the relation correctly at the ordinals whose section it decides. -/
theorem rel_iff_of_decides (hb : IsGeneric (b3SouslinTreePoset S hS hT) b) {s a m c : ZFSet.{u}}
    (hs : s ∈ b) (hd : DecidesSection N S E s₀ s a) (ha : a ∈ κ) (hm : m ∈ ZFSet.omega)
    (hc : c ∈ κ) : Rel (R b) a m c ↔ Puts E s a m c :=
  r.mem_iff hb hs (triple_mem ha hm hc) (hd.2.2 m hm c hc)

/-- The rows of the relation read from a branch are countable. -/
theorem countable_row (hb : IsGeneric (b3SouslinTreePoset S hS hT) b) (hs₀ : s₀ ∈ b)
    {a m : ZFSet.{u}} (ha : a ∈ κ) (hm : m ∈ ZFSet.omega) :
    IsCountableIn (N.extend _ hb).carrier (ZFSet.sep (fun c ↦ Rel (R b) a m c) κ) := by
  have hNK : N.carrier ⊆ (N.extend _ hb).carrier := subset_genericExtension _ hb.one_mem
  have hκ := hNK aleph1In_mem
  have hR := r.val_mem b hb
  have haK := trans hκ ha
  have hmK : m ∈ (N.extend _ hb).carrier := trans omega_mem hm
  refine (r.hyp b hb hs₀).1 _ (sep_mem_of_definable (by unfold Rel; zfdef) hκ) ZFSet.sep_subset
    fun H _ hH _ ↦ ⟨a, ha, m, hm, fun c hc ↦ (ZFSet.mem_sep.mp (hH hc)).2⟩

/-- The rows given by a node are countable. -/
theorem countable_puts {s a m : ZFSet.{u}} (hs : s ∈ S) (hs₀ : s₀ ⊆ s) (ha : a ∈ κ)
    (hm : m ∈ ZFSet.omega) :
    IsCountableIn N.carrier (ZFSet.sep (fun c ↦ Puts E s a m c) κ) := by
  obtain ⟨b, hb, h⟩ := exists_branch hS hT hs
  have hκ : κ ∈ N.carrier := aleph1In_mem
  have hE := r.mem
  have hsN := trans hS hs
  have haN := trans hκ ha
  have hmN : m ∈ N.carrier := trans omega_mem hm
  have hX : ZFSet.sep (fun c ↦ Puts E s a m c) κ ∈ N.carrier :=
    sep_mem_of_definable (by unfold Puts; zfdef) hκ
  have hNK : N.carrier ⊆ (N.extend _ hb).carrier := subset_genericExtension _ hb.one_mem
  have hR := r.val_mem b hb
  have haK := hNK haN
  have hmK := hNK hmN
  refine (souslinTree_hasInjectionIn_iff N hS hT hb hX omega_mem).mp (isCountableIn_of_subset
    (hNK hX) (sep_mem_of_definable (by unfold Rel; zfdef) (hNK hκ)) (fun c hc ↦ ?_)
    (r.countable_row hb (h _ r.node hs₀) ha hm))
  obtain ⟨hc, hp⟩ := ZFSet.mem_sep.mp hc
  exact ZFSet.mem_sep.mpr ⟨hc, (r.rel_iff hb ha hm hc).mpr ⟨s, h s hs fun _ h ↦ h, hp⟩⟩

/-- Every branch through `s₀` has a node which decides the section at a given ordinal. -/
theorem exists_decides (hb : IsGeneric (b3SouslinTreePoset S hS hT) b) (hs₀ : s₀ ∈ b)
    {a : ZFSet.{u}} (ha : a ∈ κ) : ∃ s ∈ b, DecidesSection N S E s₀ s a := by
  let K := (N.extend _ hb).carrier
  have hNK : N.carrier ⊆ K := subset_genericExtension _ hb.one_mem
  have h1 : aleph1In K = κ := ccc_aleph1In_eq N _ (b3SouslinTreePoset_hasCCC S hS hT) hb
  have hκN : κ ∈ N.carrier := aleph1In_mem
  have hκ : κ ∈ K := hNK hκN
  have hw : ZFSet.omega.{u} ∈ K := omega_mem
  have hR : R b ∈ K := r.val_mem b hb
  have hE := r.mem
  have hEK := hNK hE
  have haN := trans hκN ha
  have haK := hNK haN
  -- the section is bounded, so it belongs to the ground model
  obtain ⟨α, hα, hαb⟩ := exists_countable_bound (N := K) hw isCountableIn_omega
    (R := fun m γ ↦ ∀ c ∈ κ, Rel (R b) a m c → c ∈ γ) (by unfold Rel; zfdef) fun m hm ↦ by
      have hmK : m ∈ K := trans hw hm
      obtain ⟨β, hβ, h⟩ := exists_bound_of_isCountableIn_aleph1 (M := K)
        (A := ZFSet.sep (fun c ↦ Rel (R b) a m c) κ)
        (sep_mem_of_definable (by unfold Rel; zfdef) hκ) (h1.symm ▸ ZFSet.sep_subset)
        (r.countable_row hb hs₀ ha hm)
      exact ⟨β, hβ, fun c hc h' ↦ h c (ZFSet.mem_sep.mpr ⟨hc, h'⟩)⟩
  have hακ : α ∈ κ := h1 ▸ hα
  have hακ' : α ⊆ κ := isOrdinal_aleph1In.isTransitive _ hακ
  have hαN := trans hκN hακ
  let I := ZFSet.prod ZFSet.omega α
  have hI : I ∈ N.carrier := prod_mem omega_mem hαN
  let Y := ZFSet.sep (fun z ↦ ∃ m ∈ ZFSet.omega, ∃ c ∈ α, z = ZFSet.pair m c ∧ Rel (R b) a m c) I
  have hαK := hNK hαN
  have hYK : Y ∈ K := sep_mem_of_definable (by unfold Rel; zfdef) (hNK hI)
  have hY : Y ∈ N.carrier := souslinTree_subset_mem N hS hT hb hYK hI
    (isCountableIn_prod omega_mem hαN isCountableIn_omega (isCountableIn_of_mem_aleph1In hακ))
    ZFSet.sep_subset
  have hYm {m c} (hm : m ∈ ZFSet.omega) (hc : c ∈ κ) :
      ZFSet.pair m c ∈ Y ↔ Rel (R b) a m c := by
    refine ⟨fun h ↦ ?_, fun h ↦ ?_⟩
    · obtain ⟨-, m', -, c', -, he, h⟩ := ZFSet.mem_sep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact h
    · obtain ⟨γ, hγ, h'⟩ := hαb m hm
      have hcα := (isOrdinal_aleph1In.mem hα).isTransitive _ hγ (h' c hc h)
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hm, hcα⟩, m, hm, c, hcα, rfl, h⟩
  -- one node puts all members of the section into the relation
  let g := genericSet (b3SouslinTreePoset S hS hT) b
  have hg : g ∈ K := genericSet_mem_genericExtension _ hb.toIsFilter
  have hgm {z} : z ∈ g ↔ z ∈ b := mem_genericSet hb.subset
  obtain ⟨α', hα', hαb'⟩ := exists_countable_bound (N := K) hYK
    (isCountableIn_of_subset hYK (prod_mem hw hαK) ZFSet.sep_subset
      (isCountableIn_prod hw hαK isCountableIn_omega (isCountableIn_of_mem_aleph1In hα)))
    (R := fun z γ ↦ ∃ s ∈ g, dom s = γ ∧ ∃ m ∈ ZFSet.omega, ∃ c ∈ κ, z = ZFSet.pair m c ∧
      Puts E s a m c) (by unfold Puts; zfdef) fun z hz ↦ by
      obtain ⟨-, m, hm, c, hc, rfl, h⟩ := ZFSet.mem_sep.mp hz
      obtain ⟨s, hs, h⟩ := (r.rel_iff hb ha hm (hακ' hc)).mp h
      exact ⟨dom s, h1 ▸ hT.isOrdinal_dom (hb.subset hs), s, hgm.mpr hs, rfl, m, hm, c, hακ' hc,
        rfl, h⟩
  obtain ⟨s₁, hs₁, h₀₁, hd₁⟩ := exists_above hb hs₀ ha
  obtain ⟨s₂, hs₂, h₁₂, hd₂⟩ := exists_above hb hs₁ (h1 ▸ hα' : α' ∈ κ)
  have hput {m c} (hm : m ∈ ZFSet.omega) (hc : c ∈ κ) (h : ZFSet.pair m c ∈ Y) :
      Puts E s₂ a m c := by
    obtain ⟨γ, hγ, s, hs, rfl, m', -, c', -, he, h⟩ := hαb' _ h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    have hs := hgm.mp hs
    exact r.mono s (hb.subset hs) s₂ (hb.subset hs₂) (subset_of_dom_mem hb hs hs₂ hγ hd₂) _ h
  -- a further node excludes all other members
  rcases meets_or_avoids hb hs₂ (Q := fun t ↦ ∃ m ∈ ZFSet.omega, ∃ c ∈ κ, ZFSet.pair m c ∉ Y ∧
    Puts E t a m c) (by unfold Puts; zfdef) with ⟨t, ht, m, hm, c, hc, hn, h⟩ | ⟨s, hs, h₂, h⟩
  · exact (hn ((hYm hm hc).mpr ((r.rel_iff hb ha hm hc).mpr ⟨t, ht, h⟩))).elim
  refine ⟨s, hs, fun _ hx ↦ h₂ (h₁₂ (h₀₁ hx)), fun x hx ↦ ?_, fun m hm c hc ↦ ?_⟩
  · obtain ⟨y, hy⟩ := mem_dom.mp (hd₁ hx)
    exact mem_dom.mpr ⟨y, h₂ (h₁₂ hy)⟩
  by_cases hz : ZFSet.pair m c ∈ Y
  · exact .inl (r.mono s₂ (hb.subset hs₂) s (hb.subset hs) h₂ _ (hput hm hc hz))
  · exact .inr fun t ht hst hp ↦ h t ht hst ⟨m, hm, c, hc, hz, hp⟩

/-- Every branch through `s₀` contains a minimal node deciding the section at a given ordinal. -/
theorem exists_node (hb : IsGeneric (b3SouslinTreePoset S hS hT) b) (hs₀ : s₀ ∈ b)
    {a : ZFSet.{u}} (ha : a ∈ κ) : ∃ s ∈ b, ZFSet.pair a s ∈ nodes N S E s₀ := by
  obtain ⟨s, hs, hd⟩ := r.exists_decides hb hs₀ ha
  have hbr := isBranch_of_isGeneric hS hT hb
  have ho := isOrdinal_aleph1In (M := N.carrier)
  obtain ⟨m, ⟨hm, hmd⟩, hmin⟩ := (InvImage.wf (fun s : ZFSet.{u} ↦ dom s)
    ZFSet.mem_wf).has_min {s | s ∈ b ∧ DecidesSection N S E s₀ s a} ⟨s, hs, hd⟩
  have hmS := hb.subset hm
  refine ⟨m, hm, mem_nodes.mpr ⟨ha, hmS, hmd, fun t ht h htd ↦ ?_⟩⟩
  have hn := hmin t ⟨hbr.down m hm t ht h, htd⟩
  have hds : dom m ⊆ dom t := by
    have hdt := ho.mem (hT.isOrdinal_dom ht)
    rcases hdt.mem_trichotomous (ho.mem (hT.isOrdinal_dom hmS)) with h' | h' | h'
    · exact (hn h').elim
    · exact h' ▸ fun _ h ↦ h
    · exact hdt.isTransitive _ h'
  exact ZFSet.ext fun z ↦ ⟨fun hz ↦ h hz, fun hz ↦ TreePoset.subset_of_dom
    (TreePoset.tree_isFunction hT hmS) (fun _ h ↦ h) h hds hz⟩

/-- The set of nodes belongs to the ground model. -/
theorem nodes_mem : nodes N S E s₀ ∈ N.carrier := by
  have hE := r.mem
  have hκ : κ ∈ N.carrier := aleph1In_mem
  have hs₀ := trans hS r.node
  have hd : Definable2 N.carrier (DecidesSection N S E s₀) := by
    unfold DecidesSection Puts
    zfdef
  exact sep_mem_of_definable (by zfdef [hd]) (prod_mem hκ hS)

/-- Only countably many ordinals are paired with a given node. -/
theorem countable_ordinals {s : ZFSet.{u}} (hs : s ∈ S) :
    IsCountableIn N.carrier (ZFSet.sep (fun a ↦ ZFSet.pair a s ∈ nodes N S E s₀) κ) := by
  have hX := r.nodes_mem
  have hsN := trans hS hs
  have hd := hT.isOrdinal_dom hs
  have hdN := trans aleph1In_mem hd
  have ho := isOrdinal_aleph1In (M := N.carrier)
  refine isCountableIn_of_subset (sep_mem_of_definable (by zfdef) aleph1In_mem)
    (insert_mem hdN hdN) (fun a ha ↦ ?_)
    (isCountableIn_insert hdN hdN (isCountableIn_of_mem_aleph1In hd))
  obtain ⟨ha, h⟩ := ZFSet.mem_sep.mp ha
  have had := (mem_nodes.mp h).2.2.1.2.1
  rcases (ho.mem ha).mem_trichotomous (ho.mem hd) with h' | h' | h'
  · exact ZFSet.mem_insert_of_mem _ h'
  · exact h' ▸ ZFSet.mem_insert _ _
  · exact (ZFSet.mem_irrefl _ (had h')).elim

/-- Only countably many nodes are paired with a given ordinal. -/
theorem countable_nodes {a : ZFSet.{u}} (ha : a ∈ κ) :
    IsCountableIn N.carrier (ZFSet.sep (fun s ↦ ZFSet.pair a s ∈ nodes N S E s₀) S) := by
  have hX := r.nodes_mem
  have haN := trans aleph1In_mem ha
  refine hT.2.2.2.2.2 _ (sep_mem_of_definable (by zfdef) hS) ZFSet.sep_subset
    fun s hs t ht hne h ↦ hne ?_
  obtain ⟨hs, h₁⟩ := ZFSet.mem_sep.mp hs
  obtain ⟨-, h₂⟩ := ZFSet.mem_sep.mp ht
  exact (mem_nodes.mp h₂).2.2.2 s hs h (mem_nodes.mp h₁).2.2.1

end ColourReading

end TopologyByExample.Forcing.CoherentNormality
