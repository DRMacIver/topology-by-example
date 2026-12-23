/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SmallSplitting.IterationData
import TopologyByExample.Forcing.PartitionForcing.Definability
import all TopologyByExample.Forcing.CoherentTree.Iteration

/-!
# Bookkeeping by recursion along an iteration of an arbitrary length

Let `L b α` be the order of the stage `α` of the finite support iteration with the bookkeeping
function `b`. It depends only on the values of `b` below `α`. So the value of a bookkeeping function
at `α` can be chosen by recursion, by a definable condition on the order of the stage `α`.

* `IsIterationOrder`: the recursion which defines the orders of the stages of the iterations of a
  given length.
* `IsIterationOrder.exists_dynamic_book`: a bookkeeping function whose values satisfy a definable
  condition on the previous stages.
* `IsIterationOrder.exists_restricted_book`: a bookkeeping function which only uses names satisfying
  a definable condition, and which uses all names satisfying it at the late stages.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.CoherentTree

open TransitiveModel

/-- `L b α` is the order of the stage `α` of the finite support iteration of the length `Λ` with the
bookkeeping function `b`, where the names which satisfy `Good` are used. -/
structure IsIterationOrder (M : Set ZFSet.{u}) [TransitiveModel M] (Λ : ZFSet.{u})
    (Good : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (L : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}) :
    Prop where
  /-- The length belongs to the model. -/
  mem : Λ ∈ M
  /-- The length is an ordinal. -/
  ord : ZFSet.IsOrdinal Λ
  /-- The condition on the names is definable. -/
  definable : Definable3 M (fun α l F ↦ α ∈ Λ ∧ F ∈ iterNames M Λ ∧ Good α l F)
  /-- The sequence of the orders belongs to the model. -/
  graph : ∀ b ∈ M, ZFSet.IsFunc Λ (iterNames M Λ) b → ∃ g ∈ M, ∀ z, z ∈ g ↔
    ∃ α ∈ insert Λ Λ, z = ZFSet.pair α (L b α)
  /-- The orders are relations on the sets of conditions. -/
  sub : ∀ b ∈ M, ZFSet.IsFunc Λ (iterNames M Λ) b → ∀ α ∈ insert Λ Λ,
    L b α ⊆ ZFSet.prod (fsDomain M α) (fsDomain M α)
  /-- The recursion for the orders. -/
  iff : ∀ b ∈ M, ZFSet.IsFunc Λ (iterNames M Λ) b → ∀ α ∈ insert Λ Λ, ∀ p q,
    ZFSet.pair p q ∈ L b α ↔ p ∈ fsDomain M α ∧ q ∈ fsDomain M α ∧ dom q ⊆ dom p ∧
      ∀ β ∈ dom q, Good β (L b β) (apply b β) →
        FSNameMem (fsDomain M β) (L b β) (apply b β) (restrict p β) (apply p β) (apply q β)

namespace IsIterationOrder

variable {M : Set ZFSet.{u}} [TransitiveModel M] {Λ : ZFSet.{u}}
  {Good : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} {L : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}}

/-- The orders belong to the model. -/
theorem order_mem (h : IsIterationOrder M Λ Good L) {b α : ZFSet.{u}} (hb : b ∈ M)
    (hf : ZFSet.IsFunc Λ (iterNames M Λ) b) (hα : α ∈ insert Λ Λ) : L b α ∈ M := by
  obtain ⟨g, hg, h⟩ := h.graph b hb hf
  have hp := trans hg ((h _).mpr ⟨α, hα, rfl⟩)
  have h2 : ({α, L b α} : ZFSet.{u}) ∈ M := trans hp (by unfold ZFSet.pair; simp)
  exact trans h2 (by simp)

/-- The order of a stage only depends on the previous values of the bookkeeping function. -/
theorem congr (h : IsIterationOrder M Λ Good L) {b b' : ZFSet.{u}} (hb : b ∈ M)
    (hf : ZFSet.IsFunc Λ (iterNames M Λ) b) (hb' : b' ∈ M)
    (hf' : ZFSet.IsFunc Λ (iterNames M Λ) b') (α : ZFSet.{u}) (hα : α ∈ insert Λ Λ)
    (he : ∀ β ∈ α, apply b β = apply b' β) : L b α = L b' α := by
  induction α using ZFSet.inductionOn with
  | _ α ih =>
  have hαs : α ⊆ Λ := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h'
    exacts [fun _ h ↦ h, h.ord.isTransitive _ h']
  have hαM : α ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h'
    exacts [h.mem, trans h.mem h']
  have hiff (p q) : ZFSet.pair p q ∈ L b α ↔ ZFSet.pair p q ∈ L b' α := by
    rw [h.iff b hb hf α hα, h.iff b' hb' hf' α hα]
    refine and_congr_right fun _ ↦ and_congr_right fun hq ↦ and_congr_right fun _ ↦
      forall₂_congr fun β hβ ↦ ?_
    obtain ⟨η, hη⟩ := mem_dom.mp hβ
    have hβα := (ZFSet.pair_mem_prod.mp (((mem_fsDomain hαM).mp hq).2.1 hη)).1
    have hβΛ := hαs hβα
    rw [ih β hβα (ZFSet.mem_insert_of_mem _ hβΛ) fun γ hγ ↦ he γ ?_, he β hβα]
    have hαo : ZFSet.IsOrdinal α := by
      rcases ZFSet.mem_insert_iff.mp hα with rfl | h'
      exacts [h.ord, h.ord.mem h']
    exact hαo.isTransitive _ hβα hγ
  ext z
  constructor
  · intro hz
    obtain ⟨p, -, q, -, rfl⟩ := ZFSet.mem_prod.mp (h.sub b hb hf α hα hz)
    exact (hiff p q).mp hz
  · intro hz
    obtain ⟨p, -, q, -, rfl⟩ := ZFSet.mem_prod.mp (h.sub b' hb' hf' α hα hz)
    exact (hiff p q).mpr hz

/-- The recursion for the orders, for a relation `g` with the values `l` at `β` and a pair of
conditions. -/
private def Step (M : Set ZFSet.{u}) [TransitiveModel M] (Λ : ZFSet.{u})
    (Good : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (b g p q β : ZFSet.{u}) : Prop :=
  ∃ l ∈ powersetIn M (ZFSet.prod (fsDomain M Λ) (fsDomain M Λ)), ∃ F ∈ iterNames M Λ,
    ∃ p' ∈ fsDomain M Λ, ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ZFSet.pair β l ∈ g ∧
      ZFSet.pair β F ∈ b ∧ Res M β p p' ∧ ZFSet.pair β ξ ∈ p ∧ ZFSet.pair β η ∈ q ∧
      ((β ∈ Λ ∧ F ∈ iterNames M Λ ∧ Good β l F) → ∀ x ∈ fsDomain M Λ, ZFSet.pair x p' ∈ l →
        ∃ r ∈ fsDomain M Λ, ZFSet.pair r x ∈ l ∧ ∃ S ∈ cntSubsetsIn M (fsDomain M Λ),
          (∃ e ∈ ZFSet.prod (aleph1In M) (aleph1In M), e = ZFSet.pair ξ η ∧ ZFSet.pair e S ∈ F) ∧
            ∃ t ∈ S, ZFSet.pair r t ∈ l)

/-- The recursion for the orders, for a relation `g`. -/
private def Rec (M : Set ZFSet.{u}) [TransitiveModel M] (Λ : ZFSet.{u})
    (Good : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (b g : ZFSet.{u}) : Prop :=
  (∀ α ∈ insert Λ Λ, ∃ l ∈ powersetIn M (ZFSet.prod (fsDomain M Λ) (fsDomain M Λ)),
      ZFSet.pair α l ∈ g) ∧
  ∀ α ∈ insert Λ Λ, ∀ l ∈ powersetIn M (ZFSet.prod (fsDomain M Λ) (fsDomain M Λ)),
    ZFSet.pair α l ∈ g → ∀ p ∈ fsDomain M Λ, ∀ q ∈ fsDomain M Λ, ZFSet.pair p q ∈ l ↔
      (∀ β ∈ dom p, β ∈ α) ∧ (∀ β ∈ dom q, β ∈ dom p) ∧ ∀ β ∈ dom q, Step M Λ Good b g p q β

private theorem definable2_rec (h : IsIterationOrder M Λ Good L) :
    Definable2 M (Rec M Λ Good) := by
  have hg := h.definable
  have hΛ := h.mem
  have hi := insert_mem hΛ hΛ
  have h1 := aleph1In_mem (M := M)
  have hD := fsDomain_mem hΛ
  have hN := iterNames_mem hΛ
  have hP := powersetIn_mem (prod_mem hD hD)
  have hc := cntSubsetsIn_mem hD
  have hpr := prod_mem h1 h1
  unfold Rec Step Res
  zfdef [hg]

/-- The recursion step in terms of the orders. -/
private theorem step_iff (h : IsIterationOrder M Λ Good L) {b g : ZFSet.{u}} (hb : b ∈ M)
    (hf : ZFSet.IsFunc Λ (iterNames M Λ) b) {p q β : ZFSet.{u}} (hp : p ∈ fsDomain M Λ)
    (hq : q ∈ fsDomain M Λ) (hβp : β ∈ dom p) (hβq : β ∈ dom q)
    (hex : ∃ l ∈ powersetIn M (ZFSet.prod (fsDomain M Λ) (fsDomain M Λ)), ZFSet.pair β l ∈ g)
    (hun : ∀ l ∈ powersetIn M (ZFSet.prod (fsDomain M Λ) (fsDomain M Λ)), ZFSet.pair β l ∈ g →
      l = L b β) :
    Step M Λ Good b g p q β ↔ (Good β (L b β) (apply b β) →
        FSNameMem (fsDomain M β) (L b β) (apply b β) (restrict p β) (apply p β) (apply q β)) := by
  have hΛ := h.mem
  have h1 := aleph1In_mem (M := M)
  obtain ⟨-, hps, hpf, -⟩ := (mem_fsDomain hΛ).mp hp
  obtain ⟨-, hqs, hqf, -⟩ := (mem_fsDomain hΛ).mp hq
  have hξ := pair_apply_mem hpf hβp
  have hη := pair_apply_mem hqf hβq
  obtain ⟨hβΛ, hξ1⟩ := ZFSet.pair_mem_prod.mp (hps hξ)
  have hη1 := (ZFSet.pair_mem_prod.mp (hqs hη)).2
  have hβM := trans hΛ hβΛ
  have hβs : β ⊆ Λ := h.ord.isTransitive _ hβΛ
  have hF : apply b β ∈ iterNames M Λ := apply_mem_codomain hf hβΛ
  have hbn := isFunction_of_isFunc hf
  have hbβ : ZFSet.pair β (apply b β) ∈ b := pair_apply_mem hbn ((dom_eq_of_isFunc hf).symm ▸ hβΛ)
  have hFf := isFunc_of_mem_iterNames hΛ hF
  have hFn := isFunction_of_isFunc hFf
  have hz := ZFSet.pair_mem_prod.mpr ⟨hξ1, hη1⟩
  have hFz := pair_apply_mem hFn ((dom_eq_of_isFunc hFf).symm ▸ hz)
  have hls := h.sub b hb hf β (ZFSet.mem_insert_of_mem _ hβΛ)
  have hmono := fsDomain_mono hβM hΛ hβs
  have hin {x y} (h : ZFSet.pair x y ∈ L b β) := ZFSet.pair_mem_prod.mp (hls h)
  constructor
  · rintro ⟨l, hl, F, hFN, p', hp', ξ, -, η, -, hg, hbF, hr, hξ', hη', H⟩ hG x hx hxp
    obtain rfl := hun l hl hg
    obtain rfl := hbn.2 _ _ _ hbβ hbF
    obtain rfl := (res_iff hΛ hp).mp hr
    obtain ⟨r, -, hrx, S, -, ⟨e, -, rfl, hS⟩, t, ht, hrt⟩ :=
      H ⟨hβΛ, hFN, hG⟩ x (hmono hx) hxp
    refine ⟨r, (hin hrx).1, hrx, t, ?_, (hin hrt).2, hrt⟩
    rwa [apply_eq_of_mem hpf hξ', apply_eq_of_mem hqf hη', apply_eq_of_mem hFn hS]
  · intro H
    obtain ⟨l, hl, hg⟩ := hex
    obtain rfl := hun l hl hg
    refine ⟨_, hl, _, hF, _, hmono (restrict_mem_fsDomain hΛ hβM hβs hp), _, hξ1, _, hη1, hg, hbβ,
      (res_iff hΛ hp).mpr rfl, hξ, hη, fun ⟨_, _, hG⟩ x hx hxp ↦ ?_⟩
    obtain ⟨r, hr, hrx, t, ht, -, hrt⟩ := H hG x (hin hxp).1 hxp
    exact ⟨r, hmono hr, hrx, _, (ZFSet.pair_mem_prod.mp (hFf.1 hFz)).2, ⟨_, hz, rfl, hFz⟩,
      t, ht, hrt⟩

private theorem mem_stage_iff (h : IsIterationOrder M Λ Good L) {α p : ZFSet.{u}}
    (hα : α ∈ insert Λ Λ) (hp : p ∈ fsDomain M Λ) :
    p ∈ fsDomain M α ↔ ∀ β ∈ dom p, β ∈ α := by
  rcases ZFSet.mem_insert_iff.mp hα with rfl | hα
  · refine iff_of_true hp fun β hβ ↦ ?_
    obtain ⟨η, hη⟩ := mem_dom.mp hβ
    exact (ZFSet.pair_mem_prod.mp (((mem_fsDomain h.mem).mp hp).2.1 hη)).1
  · rw [mem_fsDomain_iff_dom_subset (trans h.mem hα) h.mem (h.ord.isTransitive _ hα)]
    exact ⟨fun h β hβ ↦ h.2 hβ, fun h ↦ ⟨hp, fun β hβ ↦ h β hβ⟩⟩

private theorem order_iff (h : IsIterationOrder M Λ Good L) {b α p q : ZFSet.{u}} (hb : b ∈ M)
    (hf : ZFSet.IsFunc Λ (iterNames M Λ) b) (hα : α ∈ insert Λ Λ) (hp : p ∈ fsDomain M Λ)
    (hq : q ∈ fsDomain M Λ) : ZFSet.pair p q ∈ L b α ↔
      (∀ β ∈ dom p, β ∈ α) ∧ (∀ β ∈ dom q, β ∈ dom p) ∧ ∀ β ∈ dom q, Good β (L b β) (apply b β) →
        FSNameMem (fsDomain M β) (L b β) (apply b β) (restrict p β) (apply p β) (apply q β) := by
  rw [h.iff b hb hf α hα, h.mem_stage_iff hα hp, h.mem_stage_iff hα hq]
  exact ⟨fun ⟨h1, _, h3, h4⟩ ↦ ⟨h1, fun β hβ ↦ h3 hβ, h4⟩, fun ⟨h1, h3, h4⟩ ↦
    ⟨h1, fun β hβ ↦ h1 β (h3 β hβ), fun β hβ ↦ h3 β hβ, h4⟩⟩

private theorem order_mem_powerset (h : IsIterationOrder M Λ Good L) {b α : ZFSet.{u}} (hb : b ∈ M)
    (hf : ZFSet.IsFunc Λ (iterNames M Λ) b) (hα : α ∈ insert Λ Λ) :
    L b α ∈ powersetIn M (ZFSet.prod (fsDomain M Λ) (fsDomain M Λ)) := by
  have hD := fsDomain_mem h.mem
  refine (mem_powersetIn (prod_mem hD hD)).mpr ⟨h.order_mem hb hf hα, fun z hz ↦ ?_⟩
  obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp (h.sub b hb hf α hα hz)
  rcases ZFSet.mem_insert_iff.mp hα with rfl | hα
  · exact ZFSet.pair_mem_prod.mpr ⟨hp, hq⟩
  · have hm := fsDomain_mono (trans h.mem hα) h.mem (h.ord.isTransitive _ hα)
    exact ZFSet.pair_mem_prod.mpr ⟨hm hp, hm hq⟩

private theorem dom_lt (h : IsIterationOrder M Λ Good L) {q β : ZFSet.{u}}
    (hq : q ∈ fsDomain M Λ) (hβ : β ∈ dom q) : β ∈ Λ :=
  (h.mem_stage_iff (ZFSet.mem_insert _ _) hq).mp hq β hβ

/-- The sequence of the orders satisfies the recursion. -/
private theorem exists_rec (h : IsIterationOrder M Λ Good L) {b : ZFSet.{u}} (hb : b ∈ M)
    (hf : ZFSet.IsFunc Λ (iterNames M Λ) b) : ∃ g ∈ M, Rec M Λ Good b g ∧
      ∀ α ∈ insert Λ Λ, ZFSet.pair α (L b α) ∈ g := by
  obtain ⟨g, hg, hgm⟩ := h.graph b hb hf
  have hin (α) (hα : α ∈ insert Λ Λ) : ZFSet.pair α (L b α) ∈ g := (hgm _).mpr ⟨α, hα, rfl⟩
  have hun {α l} (h : ZFSet.pair α l ∈ g) : l = L b α := by
    obtain ⟨α', -, he⟩ := (hgm _).mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rfl
  refine ⟨g, hg, ⟨fun α hα ↦ ⟨_, h.order_mem_powerset hb hf hα, hin α hα⟩,
    fun α hα l _ hαl p hp q hq ↦ ?_⟩, hin⟩
  obtain rfl := hun hαl
  rw [h.order_iff hb hf hα hp hq]
  refine and_congr_right fun _ ↦ and_congr_right fun hd ↦ forall₂_congr fun β hβ ↦ ?_
  have hβ' := ZFSet.mem_insert_of_mem Λ (h.dom_lt hq hβ)
  exact (h.step_iff hb hf hp hq (hd β hβ) hβ ⟨_, h.order_mem_powerset hb hf hβ', hin β hβ'⟩
    fun l _ hl ↦ hun hl).symm

/-- The recursion determines the orders. -/
private theorem eq_of_rec (h : IsIterationOrder M Λ Good L) {b g : ZFSet.{u}} (hb : b ∈ M)
    (hf : ZFSet.IsFunc Λ (iterNames M Λ) b) (hg : Rec M Λ Good b g) (α : ZFSet.{u})
    (hα : α ∈ insert Λ Λ) (l : ZFSet.{u})
    (hl : l ∈ powersetIn M (ZFSet.prod (fsDomain M Λ) (fsDomain M Λ)))
    (hαl : ZFSet.pair α l ∈ g) : l = L b α := by
  have hD := fsDomain_mem h.mem
  induction α using ZFSet.inductionOn generalizing l with
  | _ α ih =>
  have hiff {p q} (hp : p ∈ fsDomain M Λ) (hq : q ∈ fsDomain M Λ) :
      ZFSet.pair p q ∈ l ↔ ZFSet.pair p q ∈ L b α := by
    rw [hg.2 α hα l hl hαl p hp q hq, h.order_iff hb hf hα hp hq]
    refine and_congr_right fun hpα ↦ and_congr_right fun hd ↦ forall₂_congr fun β hβ ↦ ?_
    have hβ' := ZFSet.mem_insert_of_mem Λ (h.dom_lt hq hβ)
    exact h.step_iff hb hf hp hq (hd β hβ) hβ (hg.1 β hβ') fun l' hl' h' ↦
      ih β (hpα β (hd β hβ)) hβ' l' hl' h'
  have hs := ((mem_powersetIn (prod_mem hD hD)).mp hl).2
  have hs' := ((mem_powersetIn (prod_mem hD hD)).mp (h.order_mem_powerset hb hf hα)).2
  ext z
  constructor
  · intro hz
    obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp (hs hz)
    exact (hiff hp hq).mp hz
  · intro hz
    obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp (hs' hz)
    exact (hiff hp hq).mpr hz

/-- The order of a stage is definable from the bookkeeping function and the stage. -/
theorem definable3_order (h : IsIterationOrder M Λ Good L) : Definable3 M fun b α l ↦
    b ∈ funsIn M Λ (iterNames M Λ) ∧ α ∈ Λ ∧ l = L b α := by
  have hΛ := h.mem
  have hN := iterNames_mem hΛ
  have hD := fsDomain_mem hΛ
  have hP := powersetIn_mem (prod_mem hD hD)
  have hfun := funsIn_mem hΛ hN
  have hR := h.definable2_rec
  have hd : Definable3 M fun b α l ↦ b ∈ funsIn M Λ (iterNames M Λ) ∧ α ∈ Λ ∧
      l ∈ powersetIn M (ZFSet.prod (fsDomain M Λ) (fsDomain M Λ)) ∧
        ∃ g ∈ M, Rec M Λ Good b g ∧ ZFSet.pair α l ∈ g := by zfdef [hR]
  refine hd.of_iff fun ρ _ ↦ and_congr_right fun hb ↦ and_congr_right fun hα ↦ ?_
  obtain ⟨hbM, hbf⟩ := (mem_funsIn hΛ hN).mp hb
  have hα' := ZFSet.mem_insert_of_mem Λ hα
  constructor
  · rintro ⟨hl, g, -, hr, hm⟩
    exact h.eq_of_rec hbM hbf hr _ hα' _ hl hm
  · intro he
    obtain ⟨g, hg, hr, hm⟩ := h.exists_rec hbM hbf
    exact he ▸ ⟨h.order_mem_powerset hbM hbf hα', g, hg, hr, hm _ hα'⟩

/-- The extension of the relation `r` below `α` by the constant value `F₀`. -/
private def Ext (M : Set ZFSet.{u}) [TransitiveModel M] (Λ F₀ r α b : ZFSet.{u}) : Prop :=
  ∀ β ∈ Λ, ∀ F ∈ iterNames M Λ, ZFSet.pair β F ∈ b ↔
    (β ∈ α ∧ ZFSet.pair β F ∈ r) ∨ (β ∉ α ∧ F = F₀)

/-- **Bookkeeping by recursion.** Let `Choose` be a definable condition which is satisfied by a
unique name for each stage and each order. There is a bookkeeping function whose value at each stage
is the name chosen for the order of this stage. -/
theorem exists_dynamic_book (h : IsIterationOrder M Λ Good L) {F₀ : ZFSet.{u}}
    (hF₀ : F₀ ∈ iterNames M Λ) {Choose : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hC : Definable3 M Choose)
    (hu : ∀ α ∈ Λ, ∀ l ∈ M, ∃! F, F ∈ iterNames M Λ ∧ Choose α l F) :
    ∃ b ∈ M, ZFSet.IsFunc Λ (iterNames M Λ) b ∧ ∀ α ∈ Λ, Choose α (L b α) (apply b α) := by
  have hΛ := h.mem
  have hN := iterNames_mem hΛ
  have hF₀M := trans hN hF₀
  have hfun := funsIn_mem hΛ hN
  have hL := h.definable3_order
  -- the values of the recursion
  let Gr (α r y : ZFSet.{u}) := α ∈ Λ ∧ y ∈ iterNames M Λ ∧
    ∃ b ∈ funsIn M Λ (iterNames M Λ), Ext M Λ F₀ r α b ∧
      ∃ l ∈ M, (b ∈ funsIn M Λ (iterNames M Λ) ∧ α ∈ Λ ∧ l = L b α) ∧ Choose α l y
  have hGr : Definable3 M Gr := by
    simp only [Gr, Ext]
    zfdef [hL, hC]
  have hext {r α b b' : ZFSet.{u}} (hb : b ∈ funsIn M Λ (iterNames M Λ))
      (hb' : b' ∈ funsIn M Λ (iterNames M Λ)) (he : Ext M Λ F₀ r α b) (he' : Ext M Λ F₀ r α b') :
      b = b' := by
    have hs := ((mem_funsIn hΛ hN).mp hb).2.1
    have hs' := ((mem_funsIn hΛ hN).mp hb').2.1
    ext z
    constructor
    · intro hz
      obtain ⟨β, hβ, F, hF, rfl⟩ := ZFSet.mem_prod.mp (hs hz)
      exact (he' β hβ F hF).mpr ((he β hβ F hF).mp hz)
    · intro hz
      obtain ⟨β, hβ, F, hF, rfl⟩ := ZFSet.mem_prod.mp (hs' hz)
      exact (he β hβ F hF).mpr ((he' β hβ F hF).mp hz)
  have huniq {α r y y' : ZFSet.{u}} (hy : Gr α r y) (hy' : Gr α r y') : y = y' := by
    obtain ⟨hα, hyN, b, hb, he, l, hl, ⟨-, -, rfl⟩, hc⟩ := hy
    obtain ⟨-, hyN', b', hb', he', l', -, ⟨-, -, rfl⟩, hc'⟩ := hy'
    obtain rfl := hext hb hb' he he'
    exact (hu α hα _ hl).unique ⟨hyN, hc⟩ ⟨hyN', hc'⟩
  classical
  let H (α r : ZFSet.{u}) : ZFSet.{u} := if h : ∃ y ∈ M, Gr α r y then h.choose else F₀
  have hH1 {α r y : ZFSet.{u}} (hy : Gr α r y) : H α r = y := by
    have hex : ∃ y ∈ M, Gr α r y := ⟨y, trans hN hy.2.1, hy⟩
    simp only [H, hex, ↓reduceDIte]
    exact huniq hex.choose_spec.2 hy
  have hH0 {α r : ZFSet.{u}} (hno : ¬ ∃ y ∈ M, Gr α r y) : H α r = F₀ := by
    simp only [H, hno, ↓reduceDIte]
  have hHN (α r : ZFSet.{u}) : H α r ∈ iterNames M Λ := by
    by_cases hex : ∃ y ∈ M, Gr α r y
    · obtain ⟨y, -, hy⟩ := hex
      exact hH1 hy ▸ hy.2.1
    · exact hH0 hex ▸ hF₀
  have hHd : Definable3 M fun α r y ↦ y = H α r := by
    have hd : Definable3 M fun α r y ↦ Gr α r y ∨ ((¬ ∃ y' ∈ M, Gr α r y') ∧ y = F₀) := by
      zfdef [hGr]
    refine hd.of_iff fun ρ _ ↦ ⟨fun h ↦ ?_, fun h ↦ ?_⟩
    · rcases h with h | ⟨h, h'⟩
      exacts [(hH1 h).symm, h'.trans (hH0 h).symm]
    · by_cases hex : ∃ y ∈ M, Gr (ρ 0) (ρ 1) y
      · obtain ⟨y, -, hy⟩ := hex
        exact .inl (h ▸ (hH1 hy).symm ▸ hy)
      · exact .inr ⟨hex, h.trans (hH0 hex)⟩
  obtain ⟨f, hfM, hf, hΛf⟩ := exists_wfRecApprox_mem (fun α _ r _ ↦ trans hN (hHN α r)) hHd hΛ
  have hdom {α} (hα : α ∈ Λ) : α ∈ dom f := hf.2.1.mem_trans hα hΛf
  have hfv {α} (hα : α ∈ Λ) : apply f α = H α (restrict f α) := hf.2.2 α (hdom hα)
  have hfN {α} (hα : α ∈ Λ) : apply f α ∈ iterNames M Λ := hfv hα ▸ hHN _ _
  have hfp {α F} (hα : α ∈ Λ) : ZFSet.pair α F ∈ f ↔ F = apply f α :=
    ⟨fun h ↦ (apply_eq_of_mem hf.1 h).symm, fun h ↦ h ▸ pair_apply_mem hf.1 (hdom hα)⟩
  let b := ZFSet.sep (fun z ↦ z ∈ f) (ZFSet.prod Λ (iterNames M Λ))
  have hbM : b ∈ M := sep_mem_of_definable (by zfdef) (prod_mem hΛ hN)
  have hbf : ZFSet.IsFunc Λ (iterNames M Λ) b := by
    refine ⟨ZFSet.sep_subset, fun α hα ↦ ⟨apply f α, ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hfN hα⟩, (hfp hα).mpr rfl⟩, fun F hF ↦
        (hfp hα).mp (ZFSet.mem_sep.mp hF).2⟩⟩
  have hbv {α} (hα : α ∈ Λ) : apply b α = apply f α := apply_eq_of_mem (isFunction_of_isFunc hbf)
    (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hfN hα⟩, (hfp hα).mpr rfl⟩)
  refine ⟨b, hbM, hbf, fun α hα ↦ ?_⟩
  have hαM := trans hΛ hα
  -- the bookkeeping function below `α`
  let b' := ZFSet.pairSep (fun β F ↦ (β ∈ α ∧ ZFSet.pair β F ∈ f) ∨ (β ∉ α ∧ F = F₀)) Λ
    (iterNames M Λ)
  have hb'M : b' ∈ M := pairSep_mem (by zfdef) hΛ hN
  have hb'm {β F} (hβ : β ∈ Λ) (hF : F ∈ iterNames M Λ) : ZFSet.pair β F ∈ b' ↔
      (β ∈ α ∧ ZFSet.pair β F ∈ f) ∨ (β ∉ α ∧ F = F₀) := by
    refine ZFSet.mem_pairSep.trans ⟨fun ⟨_, _, _, _, he, h⟩ ↦ ?_, fun h ↦ ⟨β, hβ, F, hF, rfl, h⟩⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  have hb's : b' ⊆ ZFSet.prod Λ (iterNames M Λ) := fun z hz ↦ by
    obtain ⟨β, hβ, F, hF, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hβ, hF⟩
  have hb'f : ZFSet.IsFunc Λ (iterNames M Λ) b' := by
    refine ⟨hb's, fun β hβ ↦ ?_⟩
    by_cases hβα : β ∈ α
    · refine ⟨apply f β, (hb'm hβ (hfN hβ)).mpr (.inl ⟨hβα, (hfp hβ).mpr rfl⟩), fun F hF ↦ ?_⟩
      rcases (hb'm hβ (ZFSet.pair_mem_prod.mp (hb's hF)).2).mp hF with h | h
      exacts [(hfp hβ).mp h.2, (h.1 hβα).elim]
    · refine ⟨F₀, (hb'm hβ hF₀).mpr (.inr ⟨hβα, rfl⟩), fun F hF ↦ ?_⟩
      rcases (hb'm hβ (ZFSet.pair_mem_prod.mp (hb's hF)).2).mp hF with h | h
      exacts [(hβα h.1).elim, h.2]
  have hLe : L b α = L b' α := by
    refine h.congr hbM hbf hb'M hb'f α (ZFSet.mem_insert_of_mem _ hα) fun β hβ ↦ ?_
    have hβΛ := h.ord.isTransitive _ hα hβ
    rw [hbv hβΛ]
    exact (apply_eq_of_mem (isFunction_of_isFunc hb'f)
      ((hb'm hβΛ (hfN hβΛ)).mpr (.inl ⟨hβ, (hfp hβΛ).mpr rfl⟩))).symm
  have hlM : L b' α ∈ M := h.order_mem hb'M hb'f (ZFSet.mem_insert_of_mem _ hα)
  obtain ⟨F, ⟨hF, hc⟩, -⟩ := hu α hα _ hlM
  have hb'F := (mem_funsIn hΛ hN).mpr ⟨hb'M, hb'f⟩
  have hv : H α (restrict f α) = F := hH1 ⟨hα, hF, b', hb'F, fun β hβ F' hF' ↦ by
    rw [hb'm hβ hF', mem_restrict]
    refine or_congr_left (and_congr_right fun hβα ↦ (and_iff_left ⟨β, hβα, F', rfl⟩).symm),
    _, hlM, ⟨hb'F, hα, rfl⟩, hc⟩
  rw [hbv hα, hfv hα, hv, hLe]
  exact hc

/-- **Bookkeeping for restricted iterands.** Let `Acc` be a definable condition on the names at the
stages of an iteration, and let `raw` be a sequence of names in which every name occurs at
arbitrarily late stages. There is a bookkeeping function such that all stages with a name different
from `F₀` satisfy `Acc`, and every name which satisfies `Acc` at all late stages is used at some
late stage. -/
theorem exists_restricted_book (h : IsIterationOrder M Λ Good L) {F₀ raw : ZFSet.{u}}
    (hF₀ : F₀ ∈ iterNames M Λ) (hraw : raw ∈ M) (hrf : ZFSet.IsFunc Λ (iterNames M Λ) raw)
    (hhit : ∀ F ∈ iterNames M Λ, ∀ α₀ ∈ Λ, ∃ α ∈ Λ, α₀ ∈ α ∧ apply raw α = F)
    {Acc : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hAcc : Definable3 M fun α l F ↦ α ∈ Λ ∧ F ∈ iterNames M Λ ∧ Acc α l F) :
    ∃ b ∈ M, ZFSet.IsFunc Λ (iterNames M Λ) b ∧
      (∀ β ∈ Λ, apply b β = F₀ ∨ Acc β (L b β) (apply b β)) ∧
      ∀ F ∈ iterNames M Λ, ∀ α₀ ∈ Λ, (∀ α ∈ Λ, α₀ ∈ α → Acc α (L b α) F) →
        ∃ α ∈ Λ, α₀ ∈ α ∧ apply b α = F := by
  have hN := iterNames_mem h.mem
  have hF₀M := trans hN hF₀
  have hrn := isFunction_of_isFunc hrf
  let Ok (α l F : ZFSet.{u}) :=
    ZFSet.pair α F ∈ raw ∧ (α ∈ Λ ∧ F ∈ iterNames M Λ ∧ Acc α l F)
  have hOk : Definable3 M Ok := by
    simp only [Ok]
    zfdef [hAcc]
  let Choose (α l F : ZFSet.{u}) := Ok α l F ∨ (¬ ∃ F' ∈ M, Ok α l F') ∧ F = F₀
  have hCh : Definable3 M Choose := by
    simp only [Choose]
    zfdef [hOk]
  obtain ⟨b, hb, hbf, hbs⟩ := h.exists_dynamic_book hF₀ hCh fun α _ l _ ↦ by
    by_cases hex : ∃ F ∈ M, Ok α l F
    · obtain ⟨F, hF, hg⟩ := hex
      refine ⟨F, ⟨hg.2.2.1, .inl hg⟩, fun F' ⟨_, h⟩ ↦ ?_⟩
      rcases h with h | h
      · exact hrn.2 _ _ _ h.1 hg.1
      · exact (h.1 ⟨F, hF, hg⟩).elim
    · refine ⟨_, ⟨hF₀, .inr ⟨hex, rfl⟩⟩, fun F ⟨hF, h⟩ ↦ ?_⟩
      rcases h with h | h
      · exact (hex ⟨F, trans hN hF, h⟩).elim
      · exact h.2
  refine ⟨b, hb, hbf, fun β hβ ↦ ?_, fun F hF α₀ hα₀ hall ↦ ?_⟩
  · rcases hbs β hβ with h | h
    exacts [.inr h.2.2.2, .inl h.2]
  · obtain ⟨α, hα, h0, he⟩ := hhit F hF α₀ hα₀
    have hp : ZFSet.pair α F ∈ raw := he ▸ pair_apply_mem hrn ((dom_eq_of_isFunc hrf).symm ▸ hα)
    refine ⟨α, hα, h0, ?_⟩
    rcases hbs α hα with h' | h'
    · exact hrn.2 _ _ _ h'.1 hp
    · exact (h'.1 ⟨F, trans hN hF, hp, hα, hF, hall α hα h0⟩).elim

end IsIterationOrder

end TopologyByExample.Forcing.CoherentTree
