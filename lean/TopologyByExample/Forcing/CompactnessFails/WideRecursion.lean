/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactnessFails.WideOrder
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Bookkeeping by recursion for finite support iterations of large posets

The order of the stage `α` of an iteration depends only on the names of the earlier iterands. So the
sequence of names can be chosen by recursion, by a definable condition on the order of the stage.

* `Frame.exists_dynamic_book`: a sequence of names which satisfy a definable condition on the
  previous stages.

The definitions and proofs are adapted from `TopologyByExample.Forcing.SmallSplitting.DynamicBook`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

namespace Frame

section

variable {M : Set ZFSet.{u}} [TransitiveModel M] (I : Frame M)

theorem stage_subset {α : ZFSet.{u}} (hα : α ∈ insert I.L I.L) : α ⊆ I.L := by
  rcases ZFSet.mem_insert_iff.mp hα with rfl | h
  exacts [fun _ h ↦ h, I.L_ord.isTransitive _ h]

theorem stage_mem {α : ZFSet.{u}} (hα : α ∈ insert I.L I.L) : α ∈ M := by
  rcases ZFSet.mem_insert_iff.mp hα with rfl | h
  exacts [I.L_mem, trans I.L_mem h]

theorem isFunc_of_mem_names {F : ZFSet.{u}} (hF : F ∈ I.names) :
    ZFSet.IsFunc (ZFSet.prod I.W I.W) (cntSubsetsIn M (I.conds I.L)) F :=
  ((mem_funsIn (prod_mem I.W_mem I.W_mem) (cntSubsetsIn_mem (I.conds_mem I.L_mem))).mp hF).2

/-- Goodness of a name is definable. -/
theorem definable_good : Definable3 M (fun α l F ↦ α ∈ I.L ∧ F ∈ I.names ∧ I.Good α l F) := by
  have hL := I.L_mem
  have hW := I.W_mem
  have hD := I.conds_mem hL
  have hN := I.names_mem
  have h0 := empty_mem M
  have hc := cntSubsetsIn_mem hD
  have hp := prod_mem hW hW
  have h : Definable3 M (fun α l F ↦ α ∈ I.L ∧ F ∈ I.names ∧
      ((∀ ξ ∈ I.W, ∀ q ∈ I.conds I.L, dom q ⊆ α → ZFSet.pair q ∅ ∈ l →
          ∃ r ∈ I.conds I.L, dom r ⊆ α ∧ ZFSet.pair r q ∈ l ∧
            ∃ S ∈ ran F, ZFSet.pair (ZFSet.pair ξ ξ) S ∈ F ∧
              ∃ t ∈ S, t ∈ I.conds I.L ∧ dom t ⊆ α ∧ ZFSet.pair r t ∈ l) ∧
       (∀ ξ ∈ I.W, ∀ q ∈ I.conds I.L, dom q ⊆ α → ZFSet.pair q ∅ ∈ l →
          ∃ r ∈ I.conds I.L, dom r ⊆ α ∧ ZFSet.pair r q ∈ l ∧
            ∃ S ∈ ran F, ZFSet.pair (ZFSet.pair ξ ∅) S ∈ F ∧
              ∃ t ∈ S, t ∈ I.conds I.L ∧ dom t ⊆ α ∧ ZFSet.pair r t ∈ l) ∧
       (∀ p ∈ I.conds I.L, dom p ⊆ α →
          ∀ ξ ∈ I.W, ∀ η ∈ I.W, ∀ ζ ∈ I.W,
          (∀ q ∈ I.conds I.L, dom q ⊆ α → ZFSet.pair q p ∈ l →
            ∃ r ∈ I.conds I.L, dom r ⊆ α ∧ ZFSet.pair r q ∈ l ∧
              ∃ S ∈ ran F, ZFSet.pair (ZFSet.pair ξ η) S ∈ F ∧
                ∃ t ∈ S, t ∈ I.conds I.L ∧ dom t ⊆ α ∧ ZFSet.pair r t ∈ l) →
          (∀ q ∈ I.conds I.L, dom q ⊆ α → ZFSet.pair q p ∈ l →
            ∃ r ∈ I.conds I.L, dom r ⊆ α ∧ ZFSet.pair r q ∈ l ∧
              ∃ S ∈ ran F, ZFSet.pair (ZFSet.pair η ζ) S ∈ F ∧
                ∃ t ∈ S, t ∈ I.conds I.L ∧ dom t ⊆ α ∧ ZFSet.pair r t ∈ l) →
          (∀ q ∈ I.conds I.L, dom q ⊆ α → ZFSet.pair q p ∈ l →
            ∃ r ∈ I.conds I.L, dom r ⊆ α ∧ ZFSet.pair r q ∈ l ∧
              ∃ S ∈ ran F, ZFSet.pair (ZFSet.pair ξ ζ) S ∈ F ∧
                ∃ t ∈ S, t ∈ I.conds I.L ∧ dom t ⊆ α ∧ ZFSet.pair r t ∈ l)))) := by
    have h1 := (pureDelta0_good.reindex (fun | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 3 | 4 => 4 | _ => 5
      )).toDefinable3 (M := M) [I.W, I.conds I.L, ∅] (by simp [hW, hD, h0])
    exact (DefinablePred.and (DefinablePred.mem_const hL 0)
      (DefinablePred.and (DefinablePred.mem_const hN 2) h1)).of_iff fun _ _ ↦ Iff.rfl
  exact h.of_iff fun _ _ ↦ and_congr_right fun hα ↦ and_congr_right fun hF ↦
    (I.good_iff_raw (trans hL hα) (I.L_ord.isTransitive _ hα) hF).symm

/-- The sequence of the orders belongs to the model. -/
theorem exists_graph (b : ZFSet.{u}) (hb : b ∈ M) (hf : ZFSet.IsFunc I.L I.names b) :
    ∃ g ∈ M, ∀ z, z ∈ g ↔ ∃ α ∈ insert I.L I.L, z = ZFSet.pair α (I.le b α) :=
  ⟨_, I.le_graph_mem hb hf, fun _ ↦ mem_wfRecGraph⟩

theorem le_sub (b : ZFSet.{u}) (hb : b ∈ M) (hf : ZFSet.IsFunc I.L I.names b) (α : ZFSet.{u})
    (hα : α ∈ insert I.L I.L) : I.le b α ⊆ ZFSet.prod (I.conds α) (I.conds α) :=
  (I.poset b hb hf α hα).le_subset

theorem le_iff (b : ZFSet.{u}) (_hb : b ∈ M) (_hf : ZFSet.IsFunc I.L I.names b)
    (α : ZFSet.{u}) (hα : α ∈ insert I.L I.L) (p q : ZFSet.{u}) : ZFSet.pair p q ∈ I.le b α ↔
      p ∈ I.conds α ∧ q ∈ I.conds α ∧ dom q ⊆ dom p ∧ ∀ β ∈ dom q,
        I.Good β (I.le b β) (apply b β) →
          FSNameMem (I.conds β) (I.le b β) (apply b β) (restrict p β) (apply p β) (apply q β) :=
  I.mem_le_iff (I.stage_subset hα) (I.stage_mem hα)

/-- The condition `q` is the restriction of `p` to `β`. -/
def Res (β p q : ZFSet.{u}) : Prop :=
  (∀ w ∈ q, w ∈ p ∧ ∃ γ ∈ β, ∃ η ∈ I.W, w = ZFSet.pair γ η) ∧
    ∀ w ∈ p, (∃ γ ∈ β, ∃ η ∈ I.W, w = ZFSet.pair γ η) → w ∈ q

theorem res_iff {α β p q : ZFSet.{u}} (hα : α ∈ M)
    (hp : p ∈ I.conds α) : I.Res β p q ↔ q = restrict p β := by
  have hsub := ((I.mem_conds hα).mp hp).2.1
  constructor
  · refine fun ⟨h1, h2⟩ ↦ ZFSet.ext fun w ↦ ⟨fun hw ↦ ?_, fun hw ↦ ?_⟩
    · obtain ⟨hw, γ, hγ, η, -, rfl⟩ := h1 w hw
      exact mem_restrict.mpr ⟨hw, γ, hγ, η, rfl⟩
    · obtain ⟨hw, γ, hγ, η, rfl⟩ := mem_restrict.mp hw
      exact h2 _ hw ⟨γ, hγ, η, (ZFSet.pair_mem_prod.mp (hsub hw)).2, rfl⟩
  · rintro rfl
    refine ⟨fun w hw ↦ ?_, fun w hw ⟨γ, hγ, η, _, he⟩ ↦ mem_restrict.mpr ⟨hw, γ, hγ, η, he⟩⟩
    obtain ⟨hw, γ, hγ, η, rfl⟩ := mem_restrict.mp hw
    exact ⟨hw, γ, hγ, η, (ZFSet.pair_mem_prod.mp (hsub hw)).2, rfl⟩

/-- The orders belong to the model. -/
theorem order_mem {b α : ZFSet.{u}} (hb : b ∈ M)
    (hf : ZFSet.IsFunc I.L I.names b) (hα : α ∈ insert I.L I.L) : I.le b α ∈ M := by
  obtain ⟨g, hg, h⟩ := I.exists_graph b hb hf
  have hp := trans hg ((h _).mpr ⟨α, hα, rfl⟩)
  have h2 : ({α, I.le b α} : ZFSet.{u}) ∈ M := trans hp (by unfold ZFSet.pair; simp)
  exact trans h2 (by simp)

/-- The order of a stage only depends on the previous values of the bookkeeping function. -/
theorem congr {b b' : ZFSet.{u}} (hb : b ∈ M)
    (hf : ZFSet.IsFunc I.L I.names b) (hb' : b' ∈ M)
    (hf' : ZFSet.IsFunc I.L I.names b') (α : ZFSet.{u}) (hα : α ∈ insert I.L I.L)
    (he : ∀ β ∈ α, apply b β = apply b' β) : I.le b α = I.le b' α := by
  induction α using ZFSet.inductionOn with
  | _ α ih =>
  have hαs : α ⊆ I.L := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h'
    exacts [fun _ h ↦ h, I.L_ord.isTransitive _ h']
  have hαM : α ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h'
    exacts [I.L_mem, trans I.L_mem h']
  have hiff (p q) : ZFSet.pair p q ∈ I.le b α ↔ ZFSet.pair p q ∈ I.le b' α := by
    rw [I.le_iff b hb hf α hα, I.le_iff b' hb' hf' α hα]
    refine and_congr_right fun _ ↦ and_congr_right fun hq ↦ and_congr_right fun _ ↦
      forall₂_congr fun β hβ ↦ ?_
    obtain ⟨η, hη⟩ := mem_dom.mp hβ
    have hβα := (ZFSet.pair_mem_prod.mp (((I.mem_conds hαM).mp hq).2.1 hη)).1
    have hβI.L := hαs hβα
    rw [ih β hβα (ZFSet.mem_insert_of_mem _ hβI.L) fun γ hγ ↦ he γ ?_, he β hβα]
    have hαo : ZFSet.IsOrdinal α := by
      rcases ZFSet.mem_insert_iff.mp hα with rfl | h'
      exacts [I.L_ord, I.L_ord.mem h']
    exact hαo.isTransitive _ hβα hγ
  ext z
  constructor
  · intro hz
    obtain ⟨p, -, q, -, rfl⟩ := ZFSet.mem_prod.mp (I.le_sub b hb hf α hα hz)
    exact (hiff p q).mp hz
  · intro hz
    obtain ⟨p, -, q, -, rfl⟩ := ZFSet.mem_prod.mp (I.le_sub b' hb' hf' α hα hz)
    exact (hiff p q).mpr hz

/-- The recursion for the orders, for a relation `g` with the values `l` at `β` and a pair of
conditions. -/
def Step (b g p q β : ZFSet.{u}) : Prop :=
  ∃ l ∈ powersetIn M (ZFSet.prod (I.conds I.L) (I.conds I.L)), ∃ F ∈ I.names,
    ∃ p' ∈ I.conds I.L, ∃ ξ ∈ I.W, ∃ η ∈ I.W, ZFSet.pair β l ∈ g ∧
      ZFSet.pair β F ∈ b ∧ I.Res β p p' ∧ ZFSet.pair β ξ ∈ p ∧ ZFSet.pair β η ∈ q ∧
      ((β ∈ I.L ∧ F ∈ I.names ∧ I.Good β l F) → ∀ x ∈ I.conds I.L, ZFSet.pair x p' ∈ l →
        ∃ r ∈ I.conds I.L, ZFSet.pair r x ∈ l ∧ ∃ S ∈ cntSubsetsIn M (I.conds I.L),
          (∃ e ∈ ZFSet.prod I.W I.W, e = ZFSet.pair ξ η ∧ ZFSet.pair e S ∈ F) ∧
            ∃ t ∈ S, ZFSet.pair r t ∈ l)

/-- The recursion for the orders, for a relation `g`. -/
def Rec (b g : ZFSet.{u}) : Prop :=
  (∀ α ∈ insert I.L I.L, ∃ l ∈ powersetIn M (ZFSet.prod (I.conds I.L) (I.conds I.L)),
      ZFSet.pair α l ∈ g) ∧
  ∀ α ∈ insert I.L I.L, ∀ l ∈ powersetIn M (ZFSet.prod (I.conds I.L) (I.conds I.L)),
    ZFSet.pair α l ∈ g → ∀ p ∈ I.conds I.L, ∀ q ∈ I.conds I.L, ZFSet.pair p q ∈ l ↔
      (∀ β ∈ dom p, β ∈ α) ∧ (∀ β ∈ dom q, β ∈ dom p) ∧ ∀ β ∈ dom q, I.Step b g p q β

theorem definable2_rec :
    Definable2 M (I.Rec) := by
  have hg := I.definable_good
  have hL := I.L_mem
  have hi := insert_mem hL hL
  have h1 := I.W_mem
  have hD := I.conds_mem hL
  have hN := I.names_mem
  have hP := powersetIn_mem (prod_mem hD hD)
  have hc := cntSubsetsIn_mem hD
  have hpr := prod_mem h1 h1
  unfold Rec Step Res
  zfdef [hg]

/-- The recursion step in terms of the orders. -/
theorem step_iff {b g : ZFSet.{u}} (hb : b ∈ M)
    (hf : ZFSet.IsFunc I.L I.names b) {p q β : ZFSet.{u}} (hp : p ∈ I.conds I.L)
    (hq : q ∈ I.conds I.L) (hβp : β ∈ dom p) (hβq : β ∈ dom q)
    (hex : ∃ l ∈ powersetIn M (ZFSet.prod (I.conds I.L) (I.conds I.L)), ZFSet.pair β l ∈ g)
    (hun : ∀ l ∈ powersetIn M (ZFSet.prod (I.conds I.L) (I.conds I.L)), ZFSet.pair β l ∈ g →
      l = I.le b β) :
    I.Step b g p q β ↔ (I.Good β (I.le b β) (apply b β) →
        FSNameMem (I.conds β) (I.le b β) (apply b β) (restrict p β) (apply p β) (apply q β)) := by
  have hL := I.L_mem
  have h1 := I.W_mem
  obtain ⟨-, hps, hpf, -⟩ := (I.mem_conds hL).mp hp
  obtain ⟨-, hqs, hqf, -⟩ := (I.mem_conds hL).mp hq
  have hξ := pair_apply_mem hpf hβp
  have hη := pair_apply_mem hqf hβq
  obtain ⟨hβI.L, hξ1⟩ := ZFSet.pair_mem_prod.mp (hps hξ)
  have hη1 := (ZFSet.pair_mem_prod.mp (hqs hη)).2
  have hβM := trans hL hβI.L
  have hβs : β ⊆ I.L := I.L_ord.isTransitive _ hβI.L
  have hF : apply b β ∈ I.names := apply_mem_codomain hf hβI.L
  have hbn := isFunction_of_isFunc hf
  have hbβ : ZFSet.pair β (apply b β) ∈ b := pair_apply_mem hbn ((dom_eq_of_isFunc hf).symm ▸ hβI.L)
  have hFf := I.isFunc_of_mem_names hF
  have hFn := isFunction_of_isFunc hFf
  have hz := ZFSet.pair_mem_prod.mpr ⟨hξ1, hη1⟩
  have hFz := pair_apply_mem hFn ((dom_eq_of_isFunc hFf).symm ▸ hz)
  have hls := I.le_sub b hb hf β (ZFSet.mem_insert_of_mem _ hβI.L)
  have hmono := I.conds_mono hβM hL hβs
  have hin {x y} (h : ZFSet.pair x y ∈ I.le b β) := ZFSet.pair_mem_prod.mp (hls h)
  constructor
  · rintro ⟨l, hl, F, hFN, p', hp', ξ, -, η, -, hg, hbF, hr, hξ', hη', H⟩ hG x hx hxp
    obtain rfl := hun l hl hg
    obtain rfl := hbn.2 _ _ _ hbβ hbF
    obtain rfl := (I.res_iff hL hp).mp hr
    obtain ⟨r, -, hrx, S, -, ⟨e, -, rfl, hS⟩, t, ht, hrt⟩ :=
      H ⟨hβI.L, hFN, hG⟩ x (hmono hx) hxp
    refine ⟨r, (hin hrx).1, hrx, t, ?_, (hin hrt).2, hrt⟩
    rwa [apply_eq_of_mem hpf hξ', apply_eq_of_mem hqf hη', apply_eq_of_mem hFn hS]
  · intro H
    obtain ⟨l, hl, hg⟩ := hex
    obtain rfl := hun l hl hg
    refine ⟨_, hl, _, hF, _, hmono (I.restrict_mem_conds hL hβM hβs hp), _, hξ1, _, hη1, hg, hbβ,
      (I.res_iff hL hp).mpr rfl, hξ, hη, fun ⟨_, _, hG⟩ x hx hxp ↦ ?_⟩
    obtain ⟨r, hr, hrx, t, ht, -, hrt⟩ := H hG x (hin hxp).1 hxp
    exact ⟨r, hmono hr, hrx, _, (ZFSet.pair_mem_prod.mp (hFf.1 hFz)).2, ⟨_, hz, rfl, hFz⟩,
      t, ht, hrt⟩

theorem mem_stage_iff {α p : ZFSet.{u}}
    (hα : α ∈ insert I.L I.L) (hp : p ∈ I.conds I.L) :
    p ∈ I.conds α ↔ ∀ β ∈ dom p, β ∈ α := by
  rcases ZFSet.mem_insert_iff.mp hα with rfl | hα
  · refine iff_of_true hp fun β hβ ↦ ?_
    obtain ⟨η, hη⟩ := mem_dom.mp hβ
    exact (ZFSet.pair_mem_prod.mp (((I.mem_conds I.L_mem).mp hp).2.1 hη)).1
  · rw [I.mem_conds_iff (trans I.L_mem hα) I.L_mem (I.L_ord.isTransitive _ hα)]
    exact ⟨fun h β hβ ↦ h.2 hβ, fun h ↦ ⟨hp, fun β hβ ↦ h β hβ⟩⟩

theorem order_iff {b α p q : ZFSet.{u}} (hb : b ∈ M)
    (hf : ZFSet.IsFunc I.L I.names b) (hα : α ∈ insert I.L I.L) (hp : p ∈ I.conds I.L)
    (hq : q ∈ I.conds I.L) : ZFSet.pair p q ∈ I.le b α ↔
      (∀ β ∈ dom p, β ∈ α) ∧ (∀ β ∈ dom q, β ∈ dom p) ∧ ∀ β ∈ dom q,
        I.Good β (I.le b β) (apply b β) → FSNameMem (I.conds β) (I.le b β) (apply b β)
          (restrict p β) (apply p β) (apply q β) := by
  rw [I.le_iff b hb hf α hα, I.mem_stage_iff hα hp, I.mem_stage_iff hα hq]
  exact ⟨fun ⟨h1, _, h3, h4⟩ ↦ ⟨h1, fun β hβ ↦ h3 hβ, h4⟩, fun ⟨h1, h3, h4⟩ ↦
    ⟨h1, fun β hβ ↦ h1 β (h3 β hβ), fun β hβ ↦ h3 β hβ, h4⟩⟩

theorem order_mem_powerset {b α : ZFSet.{u}} (hb : b ∈ M)
    (hf : ZFSet.IsFunc I.L I.names b) (hα : α ∈ insert I.L I.L) :
    I.le b α ∈ powersetIn M (ZFSet.prod (I.conds I.L) (I.conds I.L)) := by
  have hD := I.conds_mem I.L_mem
  refine (mem_powersetIn (prod_mem hD hD)).mpr ⟨I.order_mem hb hf hα, fun z hz ↦ ?_⟩
  obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp (I.le_sub b hb hf α hα hz)
  rcases ZFSet.mem_insert_iff.mp hα with rfl | hα
  · exact ZFSet.pair_mem_prod.mpr ⟨hp, hq⟩
  · have hm := I.conds_mono (trans I.L_mem hα) I.L_mem (I.L_ord.isTransitive _ hα)
    exact ZFSet.pair_mem_prod.mpr ⟨hm hp, hm hq⟩

theorem dom_lt {q β : ZFSet.{u}}
    (hq : q ∈ I.conds I.L) (hβ : β ∈ dom q) : β ∈ I.L :=
  (I.mem_stage_iff (ZFSet.mem_insert _ _) hq).mp hq β hβ

/-- The sequence of the orders satisfies the recursion. -/
theorem exists_rec {b : ZFSet.{u}} (hb : b ∈ M)
    (hf : ZFSet.IsFunc I.L I.names b) : ∃ g ∈ M, I.Rec b g ∧
      ∀ α ∈ insert I.L I.L, ZFSet.pair α (I.le b α) ∈ g := by
  obtain ⟨g, hg, hgm⟩ := I.exists_graph b hb hf
  have hin (α) (hα : α ∈ insert I.L I.L) : ZFSet.pair α (I.le b α) ∈ g := (hgm _).mpr ⟨α, hα, rfl⟩
  have hun {α l} (h : ZFSet.pair α l ∈ g) : l = I.le b α := by
    obtain ⟨α', -, he⟩ := (hgm _).mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rfl
  refine ⟨g, hg, ⟨fun α hα ↦ ⟨_, I.order_mem_powerset hb hf hα, hin α hα⟩,
    fun α hα l _ hαl p hp q hq ↦ ?_⟩, hin⟩
  obtain rfl := hun hαl
  rw [I.order_iff hb hf hα hp hq]
  refine and_congr_right fun _ ↦ and_congr_right fun hd ↦ forall₂_congr fun β hβ ↦ ?_
  have hβ' := ZFSet.mem_insert_of_mem I.L (I.dom_lt hq hβ)
  exact (I.step_iff hb hf hp hq (hd β hβ) hβ ⟨_, I.order_mem_powerset hb hf hβ', hin β hβ'⟩
    fun l _ hl ↦ hun hl).symm

/-- The recursion determines the orders. -/
theorem eq_of_rec {b g : ZFSet.{u}} (hb : b ∈ M)
    (hf : ZFSet.IsFunc I.L I.names b) (hg : I.Rec b g) (α : ZFSet.{u})
    (hα : α ∈ insert I.L I.L) (l : ZFSet.{u})
    (hl : l ∈ powersetIn M (ZFSet.prod (I.conds I.L) (I.conds I.L)))
    (hαl : ZFSet.pair α l ∈ g) : l = I.le b α := by
  have hD := I.conds_mem I.L_mem
  induction α using ZFSet.inductionOn generalizing l with
  | _ α ih =>
  have hiff {p q} (hp : p ∈ I.conds I.L) (hq : q ∈ I.conds I.L) :
      ZFSet.pair p q ∈ l ↔ ZFSet.pair p q ∈ I.le b α := by
    rw [hg.2 α hα l hl hαl p hp q hq, I.order_iff hb hf hα hp hq]
    refine and_congr_right fun hpα ↦ and_congr_right fun hd ↦ forall₂_congr fun β hβ ↦ ?_
    have hβ' := ZFSet.mem_insert_of_mem I.L (I.dom_lt hq hβ)
    exact I.step_iff hb hf hp hq (hd β hβ) hβ (hg.1 β hβ') fun l' hl' h' ↦
      ih β (hpα β (hd β hβ)) hβ' l' hl' h'
  have hs := ((mem_powersetIn (prod_mem hD hD)).mp hl).2
  have hs' := ((mem_powersetIn (prod_mem hD hD)).mp (I.order_mem_powerset hb hf hα)).2
  ext z
  constructor
  · intro hz
    obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp (hs hz)
    exact (hiff hp hq).mp hz
  · intro hz
    obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp (hs' hz)
    exact (hiff hp hq).mpr hz

/-- The order of a stage is definable from the bookkeeping function and the stage. -/
theorem definable3_order : Definable3 M fun b α l ↦
    b ∈ funsIn M I.L I.names ∧ α ∈ I.L ∧ l = I.le b α := by
  have hL := I.L_mem
  have hN := I.names_mem
  have hD := I.conds_mem hL
  have hP := powersetIn_mem (prod_mem hD hD)
  have hfun := funsIn_mem hL hN
  have hR := I.definable2_rec
  have hd : Definable3 M fun b α l ↦ b ∈ funsIn M I.L I.names ∧ α ∈ I.L ∧
      l ∈ powersetIn M (ZFSet.prod (I.conds I.L) (I.conds I.L)) ∧
        ∃ g ∈ M, I.Rec b g ∧ ZFSet.pair α l ∈ g := by zfdef [hR]
  refine hd.of_iff fun ρ _ ↦ and_congr_right fun hb ↦ and_congr_right fun hα ↦ ?_
  obtain ⟨hbM, hbf⟩ := (mem_funsIn hL hN).mp hb
  have hα' := ZFSet.mem_insert_of_mem I.L hα
  constructor
  · rintro ⟨hl, g, -, hr, hm⟩
    exact I.eq_of_rec hbM hbf hr _ hα' _ hl hm
  · intro he
    obtain ⟨g, hg, hr, hm⟩ := I.exists_rec hbM hbf
    exact he ▸ ⟨I.order_mem_powerset hbM hbf hα', g, hg, hr, hm _ hα'⟩

/-- The extension of the relation `r` below `α` by the constant value `F₀`. -/
def Ext (F₀ r α b : ZFSet.{u}) : Prop :=
  ∀ β ∈ I.L, ∀ F ∈ I.names, ZFSet.pair β F ∈ b ↔
    (β ∈ α ∧ ZFSet.pair β F ∈ r) ∨ (β ∉ α ∧ F = F₀)

/-- **Bookkeeping by recursion.** Let `Choose` be a definable condition which is satisfied by a
unique name for each stage and each order. There is a bookkeeping function whose value at each stage
is the name chosen for the order of this stage. -/
theorem exists_dynamic_book {F₀ : ZFSet.{u}}
    (hF₀ : F₀ ∈ I.names) {Choose : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hC : Definable3 M Choose)
    (hu : ∀ α ∈ I.L, ∀ l ∈ M, ∃! F, F ∈ I.names ∧ Choose α l F) :
    ∃ b ∈ M, ZFSet.IsFunc I.L I.names b ∧ ∀ α ∈ I.L, Choose α (I.le b α) (apply b α) := by
  have hL := I.L_mem
  have hN := I.names_mem
  have hF₀M := trans hN hF₀
  have hfun := funsIn_mem hL hN
  have hLd := I.definable3_order
  -- the values of the recursion
  let Gr (α r y : ZFSet.{u}) := α ∈ I.L ∧ y ∈ I.names ∧
    ∃ b ∈ funsIn M I.L I.names, I.Ext F₀ r α b ∧
      ∃ l ∈ M, (b ∈ funsIn M I.L I.names ∧ α ∈ I.L ∧ l = I.le b α) ∧ Choose α l y
  have hGr : Definable3 M Gr := by
    simp only [Gr, Ext]
    zfdef [hLd, hC]
  have hext {r α b b' : ZFSet.{u}} (hb : b ∈ funsIn M I.L I.names)
      (hb' : b' ∈ funsIn M I.L I.names) (he : I.Ext F₀ r α b) (he' : I.Ext F₀ r α b') :
      b = b' := by
    have hs := ((mem_funsIn hL hN).mp hb).2.1
    have hs' := ((mem_funsIn hL hN).mp hb').2.1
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
  have hHN (α r : ZFSet.{u}) : H α r ∈ I.names := by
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
  obtain ⟨f, hfM, hf, hLf⟩ := exists_wfRecApprox_mem (fun α _ r _ ↦ trans hN (hHN α r)) hHd hL
  have hdom {α} (hα : α ∈ I.L) : α ∈ dom f := hf.2.1.mem_trans hα hLf
  have hfv {α} (hα : α ∈ I.L) : apply f α = H α (restrict f α) := hf.2.2 α (hdom hα)
  have hfN {α} (hα : α ∈ I.L) : apply f α ∈ I.names := hfv hα ▸ hHN _ _
  have hfp {α F} (hα : α ∈ I.L) : ZFSet.pair α F ∈ f ↔ F = apply f α :=
    ⟨fun h ↦ (apply_eq_of_mem hf.1 h).symm, fun h ↦ h ▸ pair_apply_mem hf.1 (hdom hα)⟩
  let b := ZFSet.sep (fun z ↦ z ∈ f) (ZFSet.prod I.L I.names)
  have hbM : b ∈ M := sep_mem_of_definable (by zfdef) (prod_mem hL hN)
  have hbf : ZFSet.IsFunc I.L I.names b := by
    refine ⟨ZFSet.sep_subset, fun α hα ↦ ⟨apply f α, ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hfN hα⟩, (hfp hα).mpr rfl⟩, fun F hF ↦
        (hfp hα).mp (ZFSet.mem_sep.mp hF).2⟩⟩
  have hbv {α} (hα : α ∈ I.L) : apply b α = apply f α := apply_eq_of_mem (isFunction_of_isFunc hbf)
    (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hfN hα⟩, (hfp hα).mpr rfl⟩)
  refine ⟨b, hbM, hbf, fun α hα ↦ ?_⟩
  have hαM := trans hL hα
  -- the bookkeeping function below `α`
  let b' := ZFSet.pairSep (fun β F ↦ (β ∈ α ∧ ZFSet.pair β F ∈ f) ∨ (β ∉ α ∧ F = F₀)) I.L
    I.names
  have hb'M : b' ∈ M := pairSep_mem (by zfdef) hL hN
  have hb'm {β F} (hβ : β ∈ I.L) (hF : F ∈ I.names) : ZFSet.pair β F ∈ b' ↔
      (β ∈ α ∧ ZFSet.pair β F ∈ f) ∨ (β ∉ α ∧ F = F₀) := by
    refine ZFSet.mem_pairSep.trans ⟨fun ⟨_, _, _, _, he, h⟩ ↦ ?_, fun h ↦ ⟨β, hβ, F, hF, rfl, h⟩⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  have hb's : b' ⊆ ZFSet.prod I.L I.names := fun z hz ↦ by
    obtain ⟨β, hβ, F, hF, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hβ, hF⟩
  have hb'f : ZFSet.IsFunc I.L I.names b' := by
    refine ⟨hb's, fun β hβ ↦ ?_⟩
    by_cases hβα : β ∈ α
    · refine ⟨apply f β, (hb'm hβ (hfN hβ)).mpr (.inl ⟨hβα, (hfp hβ).mpr rfl⟩), fun F hF ↦ ?_⟩
      rcases (hb'm hβ (ZFSet.pair_mem_prod.mp (hb's hF)).2).mp hF with h | h
      exacts [(hfp hβ).mp h.2, (h.1 hβα).elim]
    · refine ⟨F₀, (hb'm hβ hF₀).mpr (.inr ⟨hβα, rfl⟩), fun F hF ↦ ?_⟩
      rcases (hb'm hβ (ZFSet.pair_mem_prod.mp (hb's hF)).2).mp hF with h | h
      exacts [(hβα h.1).elim, h.2]
  have hLe : I.le b α = I.le b' α := by
    refine I.congr hbM hbf hb'M hb'f α (ZFSet.mem_insert_of_mem _ hα) fun β hβ ↦ ?_
    have hβI.L := I.L_ord.isTransitive _ hα hβ
    rw [hbv hβI.L]
    exact (apply_eq_of_mem (isFunction_of_isFunc hb'f)
      ((hb'm hβI.L (hfN hβI.L)).mpr (.inl ⟨hβ, (hfp hβI.L).mpr rfl⟩))).symm
  have hlM : I.le b' α ∈ M := I.order_mem hb'M hb'f (ZFSet.mem_insert_of_mem _ hα)
  obtain ⟨F, ⟨hF, hc⟩, -⟩ := hu α hα _ hlM
  have hb'F := (mem_funsIn hL hN).mpr ⟨hb'M, hb'f⟩
  have hv : H α (restrict f α) = F := hH1 ⟨hα, hF, b', hb'F, fun β hβ F' hF' ↦ by
    rw [hb'm hβ hF', mem_restrict]
    refine or_congr_left (and_congr_right fun hβα ↦ (and_iff_left ⟨β, hβα, F', rfl⟩).symm),
    _, hlM, ⟨hb'F, hα, rfl⟩, hc⟩
  rw [hbv hα, hfv hα, hv, hLe]
  exact hc


end

end Frame

end TopologyByExample.Forcing
