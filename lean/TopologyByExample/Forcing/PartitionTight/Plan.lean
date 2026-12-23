/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionTight.Transition

/-!
# The plan of the fusion

We collect the parameters of the fusion for limit stages, and carry out one step: the labels on an
antichain are refined according to the current task, and master conditions for them are mixed.

The argument adapts the proof for the hitting sets of the Laver model written by Codex (OpenAI's
AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PartitionTight

open TransitiveModel PPointLimit PPointLimit.Setup CreatureQSet Encodable PartitionForcing

variable {M : CTM.{u}} {κ β k l p q q' r s u v a b x x' z T T₀ C Ω B X F F' H H' n t e W :
  ZFSet.{u}} {S : CSIterSpec M κ} {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ}
  {θ N : ZFSet.{u}} {ℓ : Line.{u}} {w w' w₀ : Node}

/-- The components of a label which refines another one. -/
theorem Fulfils.unpack {O : ZFSet.{u}} (h : Fulfils S hβ O N t x' x) :
    ∃ U D y s T w s' T' w', t = ZFSet.pair U (ZFSet.pair D (nd y)) ∧ x = lab s T w ∧
      x' = lab s' T' w' ∧ (P S hβ).Le s' s ∧ s' ∈ D ∧ y.length ≤ w'.length ∧
      ZFSet.pair s' (nd w') ∈ T' ∧
      Finer S hβ O T' (nd w') T (nd w) ∧ ∃ v : Node, Finer S hβ O T' (nd w') U (nd v) := by
  obtain ⟨U, -, D, -, y, hy, rfl, s, -, T, -, w, hw, rfl, s', -, T', -, w', hw', rfl, h1, h2, h3,
    h0, h4, v, hv, h5⟩ := h
  obtain ⟨y, rfl⟩ := exists_node.mp ⟨y, hy, rfl⟩
  obtain ⟨w, rfl⟩ := exists_node.mp ⟨w, hw, rfl⟩
  obtain ⟨w', rfl⟩ := exists_node.mp ⟨w', hw', rfl⟩
  obtain ⟨v, rfl⟩ := exists_node.mp ⟨v, hv, rfl⟩
  exact ⟨U, D, y, s, T, w, s', T', w', rfl, rfl, rfl, h1, h2, mem_nodeRel.mp h3, h0, h4, v, h5⟩

/-- All parameters of one fusion, including the enumeration of tasks. -/
structure Plan (S : CSIterSpec M κ) (hβ : β ∈ insert κ κ) (C Ω B X θ N : ZFSet.{u})
    (ℓ : Line.{u}) (W e : ZFSet.{u}) : Prop where
  ctx : Ctx S hβ C Ω θ N
  tower : B ∈ N
  param : X ∈ N
  line : IsLine M.carrier C Ω B N ℓ
  mem : W ∈ M.carrier
  func : ZFSet.IsFunc ZFSet.omega (N ∩ β) W
  inc : ∀ i : ℕ, stage W i ∈ stage W (i+1)
  cof : ∀ γ ∈ N, γ ∈ β → ∃ i : ℕ, γ ∈ stage W i
  enum_mem : e ∈ M.carrier
  enum : IsSurjection ZFSet.omega (tasks S hβ C Ω N) e
  earlier : ∀ l (hl : l ∈ insert κ κ), l ∈ β → ExtendsAt S C Ω B X hl

namespace Plan

variable (E : Plan S hβ C Ω B X θ N ℓ W e)

include E

/-- The chosen stages belong to the submodel and to the limit. -/
theorem info (i : ℕ) : stage W i ∈ N ∧ stage W i ∈ β :=
  ZFSet.mem_inter.mp (apply_mem_codomain E.func (zfNat_mem_omega i))

/-- The chosen stages are stages of the iteration. -/
theorem index (i : ℕ) : stage W i ∈ insert κ κ :=
  ZFSet.mem_insert_of_mem κ (csIter_subset_kappa S hβ (E.info i).2)

/-- The chosen stages are contained in the limit. -/
theorem sub (i : ℕ) : stage W i ⊆ β :=
  (csIter_isOrdinal S hβ).isTransitive _ (E.info i).2

/-- The chosen stages increase. -/
theorem grow (i : ℕ) : stage W i ⊆ stage W (i+1) :=
  ((csIter_isOrdinal S hβ).mem (E.info (i+1)).2).isTransitive _ (E.inc i)

/-- The sequence of stages contains the pairs of numbers and chosen stages. -/
theorem entry (i : ℕ) : ZFSet.pair (zfNat i) (stage W i) ∈ W :=
  pair_apply_mem (isFunction_of_isFunc E.func) ((dom_eq_of_isFunc E.func).symm ▸ zfNat_mem_omega i)

/-- The relation given by the line belongs to the model. -/
theorem line_mem : lineRel C ℓ ∈ M.carrier := lineRel_mem E.line.arith

/-- The refined labels are dense. -/
private theorem dense {i : ℕ} (hq : IsNGenericIn M.carrier (P S (E.index i)) N q)
    (hF : FastP S hβ (lineRel C ℓ) (tabs S hβ C Ω N) (stage W i) q)
    (hv : Valid (P S hβ) ∅ ∅ N ∅ (stage W i) n q F)
    (hm : Marked S hβ (lineRel C ℓ) (labs S hβ C Ω N) (stage W i) q F H)
    (ht : t ∈ tasks S hβ C Ω N) (ha : (P S (E.index i)).Le a q) :
    ∃ a', (P S (E.index i)).Le a' a ∧ ∃ x' ∈ labs S hβ C Ω N, (P S (E.index i)).Le a' q ∧
      (∃ s' ∈ (P S hβ).P, ∃ T' ∈ N, ∃ w' ∈ ZFSet.omega.{u}, x' = ZFSet.pair s' (ZFSet.pair T' w') ∧
        (P S hβ).Le a' (restrict s' (stage W i)) ∧
          MeetP S hβ (lineRel C ℓ) (stage W i) T' s' w' a') ∧
      ∃ b ∈ (P S hβ).P, ∃ x ∈ labs S hβ C Ω N, (P S hβ).Le a' b ∧ b = restrict b (stage W i) ∧
        ZFSet.pair b x ∈ H ∧ Fulfils S hβ (lineRel C ℓ) N t x' x := by
  have hk := E.index i
  have hkb := E.sub i
  obtain ⟨b, hba, x, hx, hbx⟩ := (dense_iff hk hkb hq.1).mp hm.dense a ha
  obtain ⟨s, T, w, rfl⟩ := Ctx.exists_lab hx
  obtain ⟨hsP, -, hT, -⟩ := E.ctx.mem_labs.mp hx
  have hb := lift_le hβ hkb hba
  obtain ⟨h1, h2⟩ := hm.label b hb.mem_left s hsP T (E.ctx.trans hT) _ (nd_mem_omega w) hbx
  have h3 := (hv.labels b hb.mem_left s hsP h1).1
  have h4 := (csIter_le_iff_of_mem S hk hβ hkb hba.mem_left (res_mem hk hsP)).mp h3
  obtain ⟨a', h5, s', T', w', h6, h7, h8, -, h9⟩ := exists_finer E.ctx E.line hk hkb (E.info i).1
    hq hF ht hx (hba.trans ha) h4 h2
  obtain ⟨hsP', -, hT', -⟩ := E.ctx.mem_labs.mp h6
  exact ⟨a', h5.trans hba, _, h6, h5.trans (hba.trans ha),
    ⟨s', hsP', T', hT', _, nd_mem_omega w', rfl, lift_le hβ hkb h7, h8⟩, b, hb.mem_left, _, hx,
    lift_le hβ hkb h5, (res_self hba.mem_left).symm, hbx, h9⟩

/-- One step of the fusion. -/
theorem step (i : ℕ) (hq : IsNGenericIn M.carrier (P S (E.index i)) N q)
    (hF : FastP S hβ (lineRel C ℓ) (tabs S hβ C Ω N) (stage W i) q)
    (hFp : F ∈ Pool S hβ) (hHp : H ∈ LabPool S hβ (labs S hβ C Ω N))
    (hv : Valid (P S hβ) ∅ ∅ N ∅ (stage W i) (zfNat i) q F)
    (hm : Marked S hβ (lineRel C ℓ) (labs S hβ C Ω N) (stage W i) q F H) :
    ∃ q' ∈ (P S hβ).P, ∃ z' ∈ ZFSet.prod (Pool S hβ) (LabPool S hβ (labs S hβ C Ω N)),
      Moves S hβ (lineRel C ℓ) (tabs S hβ C Ω N) (labs S hβ C Ω N) N W e (zfNat i) q
        (ZFSet.pair F H) q' z' := by
  let t := apply e (zfNat i)
  have ht : t ∈ tasks S hβ C Ω N := apply_mem_codomain E.enum.1 (zfNat_mem_omega i)
  have hte : ZFSet.pair (zfNat i) t ∈ e := pair_apply_mem (isFunction_of_isFunc E.enum.1)
    ((dom_eq_of_isFunc E.enum.1).symm ▸ zfNat_mem_omega i)
  have hO := E.line_mem
  have hN := E.ctx.arith.model.elem.1
  have htM := E.ctx.trans (ZFSet.mem_sep.mp ht).1
  have hk := E.index i
  have hkb := E.sub i
  have hkM := csIter_mem_M S hk
  have hP := (P S hβ).P_mem
  have hL := E.ctx.labs_mem
  have hle := definable_le (P S hβ)
  have hlk := definable_le (P S hk)
  have hqM := M.model.trans (P S hk).P_mem hq.1
  have hHM : H ∈ M.carrier := ((mem_powersetIn (prod_mem hP hL)).mp hHp).1
  have hful := definable_fulfils (S := S) (hβ := hβ) hN hO
  have hlong : longRel ∈ M.carrier := longRel_mem
  have hdef : Definable2 M.carrier (fun a' x' ↦ (P S hk).Le a' q ∧
      (∃ s' ∈ (P S hβ).P, ∃ T' ∈ N, ∃ w' ∈ ZFSet.omega.{u}, x' = ZFSet.pair s' (ZFSet.pair T' w') ∧
        (P S hβ).Le a' (restrict s' (stage W i)) ∧
          MeetP S hβ (lineRel C ℓ) (stage W i) T' s' w' a') ∧
      ∃ b ∈ (P S hβ).P, ∃ x ∈ labs S hβ C Ω N, (P S hβ).Le a' b ∧ b = restrict b (stage W i) ∧
        ZFSet.pair b x ∈ H ∧ Fulfils S hβ (lineRel C ℓ) N t x' x) := by
    unfold MeetP Wit
    zfdef [hle, hlk, hful]
  obtain ⟨A, hA, ha, hden, hlow, g, hg, hgf, hn⟩ := labelled_antichain hdef hL hq.1 fun a h ↦
    E.dense hq hF hv hm ht h
  obtain ⟨u, hu, hFu, heq, hb⟩ := mix_labels (hk := hk)
    (E.earlier _ (E.index (i+1)) (E.info (i+1)).2) E.ctx E.tower E.param E.line (E.grow i)
    (E.sub (i+1)) (E.info i).1 (E.info (i+1)).1 hq hF hA ha hden hlow hg hgf fun a haA s T w hs ↦ by
      obtain ⟨-, ⟨s', -, T', -, w', -, h1, h2⟩, -⟩ := hn a haA
      rw [hs] at h1
      obtain ⟨rfl, h3⟩ := ZFSet.pair_inj.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h3
      exact h2
  obtain ⟨F', hF', H', hH', hv', hprog, hmark, hfrom⟩ := record (n := zfNat (i+1)) (F := F) E.ctx
    (E.grow i) (E.sub (i+1)) hq.1 hu.1 heq hA ha hden hg hgf (fun a haA s T w hs ↦ by
      obtain ⟨-, -, b, hb, x, hx, h1, h2, h3, h4⟩ := hn a haA
      obtain ⟨_, _, _, s₁, T₁, w₁, s', T', w', -, rfl, h5, h6, -⟩ := h4.unpack
      obtain ⟨rfl, -⟩ := lab_inj (hs.symm.trans h5)
      obtain ⟨hs₁, -, hT₁, -⟩ := E.ctx.mem_labs.mp hx
      exact ⟨b, hb, s₁, hs₁, h1, h2, (hm.label b hb s₁ hs₁ T₁ (E.ctx.trans hT₁) _
        (nd_mem_omega w₁) h3).1, h6⟩) hb
  have hup := ((prefix_iff (S := S) (hβ := hβ) (E.index (i+1)) (E.sub _)).mp hu.1).1
  refine ⟨u, hup, _, ZFSet.pair_mem_prod.mpr ⟨hF', hH'⟩, F, hFp, F', hF', H, hHp, H', hH', rfl, rfl,
    ⟨_, zfNat_mem_omega (i+1), rfl, _, (E.info i).2, E.entry i, _, (E.info (i+1)).2, E.entry (i+1),
      heq.symm, ⟨_, hu⟩, hv', hprog⟩, ⟨_, (E.info (i+1)).2, E.entry (i+1), hFu, hmark⟩,
    t, htM, hte, fun a' _ x' _ h ↦ ?_⟩
  obtain ⟨a, haA, h1, rfl⟩ := hfrom a' x' h
  obtain ⟨-, -, b, hb, x, hx, h2, -, h3, h4⟩ := hn a haA
  exact ⟨b, hb, x, hx, h1.trans h2, h3, h4⟩

/-- The information in a transition. -/
theorem unpack (i : ℕ) (h : Moves S hβ (lineRel C ℓ) (tabs S hβ C Ω N) (labs S hβ C Ω N) N W e
    (zfNat i) q (ZFSet.pair F H) q' (ZFSet.pair F' H')) :
    restrict q' (stage W i) = q ∧ IsNGenericIn M.carrier (P S (E.index (i+1))) N q' ∧
      FastP S hβ (lineRel C ℓ) (tabs S hβ C Ω N) (stage W (i+1)) q' ∧
      Valid (P S hβ) ∅ ∅ N ∅ (stage W (i+1)) (zfNat (i+1)) q' F' ∧
      Progress (P S hβ) (stage W i) (stage W (i+1)) q F q' F' ∧
      Marked S hβ (lineRel C ℓ) (labs S hβ C Ω N) (stage W (i+1)) q' F' H' ∧
      Linked S hβ (lineRel C ℓ) N (labs S hβ C Ω N) (apply e (zfNat i)) H H' := by
  obtain ⟨F₁, -, F₂, -, H₁, -, H₂, -, he₁, he₂, ⟨m, -, rfl, k, -, hk, l, -, hl, heq, ⟨_, hg⟩, hv,
    hp⟩, ⟨l', -, hl', hF, hm⟩, t, -, ht, hlink⟩ := h
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₁
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₂
  have h₁ : stage W i = k := apply_eq_of_mem (isFunction_of_isFunc E.func) hk
  have h₂ : stage W (i+1) = l := apply_eq_of_mem (isFunction_of_isFunc E.func) hl
  have h₃ : stage W (i+1) = l' := apply_eq_of_mem (isFunction_of_isFunc E.func) hl'
  have h₄ := apply_eq_of_mem (isFunction_of_isFunc E.enum.1) ht
  subst k l l' t
  exact ⟨heq.symm, hg, hF, hv, hp, hm, hlink⟩

end Plan

end TopologyByExample.Forcing.PartitionTight
