/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Zero
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.ProjectCodes
import TopologyByExample.Forcing.Cardinals.FiniteMaps
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Completeness at the initial Cohen stage

A code from the smaller alphabet has the same interpretation in both
orders. Restricting a decoded condition to the smaller set of columns gives
a reduction. This transfers every predense set, including external ones.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Zero

open Forcing Forcing.TransitiveModel Atoms SplitOrder.Project

variable {V : Set ZFSet.{u}} [TransitiveModel V] {I L I₀ L₀ p q x y B : ZFSet.{u}}

theorem mem_poset (hi : I ∈ V) : p ∈ (poset hi).P ↔
    p ⊆ digits (aleph1In V) I ∧ {z | z ∈ p}.Finite ∧ IsFunction p := by
  rw [poset, show (cohenPoset V _ (prod_mem hi aleph1In_mem)).P =
    finPartialFunsIn V (ZFSet.prod (ZFSet.prod I (aleph1In V)) ZFSet.omega) (zfNat 2) from rfl]
  rw [mem_finPartialFunsIn_iff (prod_mem (prod_mem hi aleph1In_mem) omega_mem) zfNat_two_mem,
    mem_finSubsetsIn_iff (prod_mem (prod_mem (prod_mem hi aleph1In_mem) omega_mem)
      zfNat_two_mem), and_assoc]
  rfl

theorem digit_in_frame (hi : I ∈ V) (hl : L ∈ V) (hx : digit (aleph1In V) x ∈ (frame hi hl).W) :
    x ∈ digits (aleph1In V) I := by
  have ha := alphabet_mem aleph1In_mem hi hl
  rcases Syntax.cases_mem ha hx with hm | ⟨hc, _⟩
  · exact (mem_digit isOrdinal_aleph1In).1 hm
  have hd := trans (Syntax.W_mem ha) hx
  exact (not_isCountableIn_aleph1In (isCountableIn_of_subset aleph1In_mem hd
    (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hc)).elim

theorem finite_code (hi : I ∈ V) (hp : p ∈ (poset hi).P) :
    {z | z ∈ code (aleph1In V) p}.Finite :=
  (((mem_poset hi).1 hp).2.1.image (digit (aleph1In V))).subset fun _ h ↦ mem_code.1 h

theorem mem_small (hi₀ : I₀ ∈ V) (hl₀ : L₀ ∈ V) (hi : I ∈ V) (hp : p ∈ (poset hi).P)
    (hc : code (aleph1In V) p ∈ (frame hi₀ hl₀).W) : p ∈ (poset hi₀).P := by
  have ha := alphabet_mem aleph1In_mem hi₀ hl₀
  have hm := trans (Syntax.W_mem ha) hc
  have hn := fun h ↦ large hi₀ hl₀ _ h (isCountableIn_of_isFiniteIn hm
    (isFiniteIn_of_finite hm (finite_code hi hp)))
  refine (mem_poset hi₀).2 ⟨?_, ((mem_poset hi).1 hp).2⟩
  intro a h
  exact digit_in_frame hi₀ hl₀ (Syntax.subset_of_not_atom ha hc hn
    ((digit_mem_code isOrdinal_aleph1In).2 h))

theorem decode_small (hi₀ : I₀ ∈ V) (hl₀ : L₀ ∈ V) (hi : I ∈ V) (hs : I₀ ⊆ I)
    (hx : x ∈ (frame hi₀ hl₀).W) : decode hi x = decode hi₀ x := by
  rcases decode_cases hi x with ⟨hp, he⟩ | ⟨he, hn⟩
  · have hp' := mem_small hi₀ hl₀ hi hp (he.symm ▸ hx)
    exact (decode_code hi₀ hp').symm.trans (congrArg (decode hi₀) he)
  rcases decode_cases hi₀ x with ⟨hp, he'⟩ | ⟨he', _⟩
  · obtain ⟨hsub, hfin, hf⟩ := (mem_poset hi₀).1 hp
    exact (hn ⟨_, (mem_poset hi).2 ⟨hsub.trans (digits_mono _ hs), hfin, hf⟩, he'⟩).elim
  exact he.trans he'.symm

/-- The order on small codes is the restriction of the order on all codes. -/
theorem order_iff (hi₀ : I₀ ∈ V) (hl₀ : L₀ ∈ V) (hi : I ∈ V) (hl : L ∈ V)
    (hs : I₀ ⊆ I) (ht : L₀ ⊆ L) (hx : x ∈ (frame hi₀ hl₀).W) (hy : y ∈ (frame hi₀ hl₀).W) :
    ZFSet.pair x y ∈ rel hi (frame hi hl).W ↔ ZFSet.pair x y ∈ rel hi₀ (frame hi₀ hl₀).W := by
  have hm := frame_mono hi₀ hl₀ hi hl hs ht
  rw [mem_rel, mem_rel, and_iff_right (hm hx), and_iff_right (hm hy),
    and_iff_right hx, and_iff_right hy, decode_small hi₀ hl₀ hi hs hx,
    decode_small hi₀ hl₀ hi hs hy]

/-- Compatibility is agreement of the decoded partial functions. -/
theorem joined_iff_agree (hi : I ∈ V) (hl : L ∈ V) (hx : x ∈ (frame hi hl).W)
    (hy : y ∈ (frame hi hl).W) :
    Joined (frame hi hl).W (rel hi (frame hi hl).W) x y ↔
      ∀ a b c, ZFSet.pair a b ∈ decode hi x → ZFSet.pair a c ∈ decode hi y → b = c := by
  constructor
  · rintro ⟨z, _, hzx, hzy⟩ a b c h h'
    exact ((mem_poset hi).1 (decode_mem hi z)).2.2.2 a b c
      (((mem_rel hi).1 hzx).2.2 h) (((mem_rel hi).1 hzy).2.2 h')
  intro ha
  obtain ⟨r, hr, h1, h2⟩ := cohenPoset_union_compat (prod_mem hi aleph1In_mem)
    (decode_mem hi x) (decode_mem hi y) ha
  have hm := code_mem hi hl hr
  refine ⟨_, hm, (mem_rel hi).2 ⟨hm, hx, ?_⟩, (mem_rel hi).2 ⟨hm, hy, ?_⟩⟩
  · rw [decode_code hi hr]
    exact ((cohenPoset_le_iff _).1 h1).2.2
  rw [decode_code hi hr]
  exact ((cohenPoset_le_iff _).1 h2).2.2

/-- A pair of small codes has the same compatibility in both orders. -/
theorem joined (hi₀ : I₀ ∈ V) (hl₀ : L₀ ∈ V) (hi : I ∈ V) (hl : L ∈ V)
    (hs : I₀ ⊆ I) (ht : L₀ ⊆ L) (hx : x ∈ (frame hi₀ hl₀).W) (hy : y ∈ (frame hi₀ hl₀).W) :
    Joined (frame hi hl).W (rel hi (frame hi hl).W) x y ↔
      Joined (frame hi₀ hl₀).W (rel hi₀ (frame hi₀ hl₀).W) x y := by
  have hm := frame_mono hi₀ hl₀ hi hl hs ht
  rw [joined_iff_agree hi hl (hm hx) (hm hy), joined_iff_agree hi₀ hl₀ hx hy,
    decode_small hi₀ hl₀ hi hs hx, decode_small hi₀ hl₀ hi hs hy]

/-- Restricting the assignments of y to the smaller set of columns suffices. -/
theorem predense (hi₀ : I₀ ∈ V) (hl₀ : L₀ ∈ V) (hi : I ∈ V) (hl : L ∈ V)
    (hs : I₀ ⊆ I) (ht : L₀ ⊆ L) (hb : B ⊆ (frame hi₀ hl₀).W)
    (hpre : ∀ y ∈ (frame hi₀ hl₀).W, ∃ b ∈ B,
      Joined (frame hi₀ hl₀).W (rel hi₀ (frame hi₀ hl₀).W) b y) :
    ∀ y ∈ (frame hi hl).W, ∃ b ∈ B, Joined (frame hi hl).W (rel hi (frame hi hl).W) b y := by
  intro y hy
  let p := decode hi y ∩ digits (aleph1In V) I₀
  obtain ⟨hsub, hfin, hf⟩ := (mem_poset hi).1 (decode_mem hi y)
  have hp : p ∈ (poset hi₀).P := (mem_poset hi₀).2 ⟨fun _ h ↦ (ZFSet.mem_inter.1 h).2,
    hfin.subset fun _ h ↦ (ZFSet.mem_inter.1 h).1, fun _ h ↦ hf.1 _ (ZFSet.mem_inter.1 h).1,
    fun a b c h h' ↦ hf.2 a b c (ZFSet.mem_inter.1 h).1 (ZFSet.mem_inter.1 h').1⟩
  have hm := code_mem hi₀ hl₀ hp
  obtain ⟨b, hB, hj⟩ := hpre _ hm
  have ha := (joined_iff_agree hi₀ hl₀ (hb hB) hm).1 hj
  rw [decode_code hi₀ hp] at ha
  refine ⟨b, hB, (joined_iff_agree hi hl (frame_mono hi₀ hl₀ hi hl hs ht (hb hB)) hy).2 ?_⟩
  rw [decode_small hi₀ hl₀ hi hs (hb hB)]
  intro a u v hu hv
  have hsmall := ((mem_poset hi₀).1 (decode_mem hi₀ b)).1 hu
  exact ha a u v hu (ZFSet.mem_inter.2 ⟨hv, ZFSet.pair_mem_prod.2
    ⟨(ZFSet.pair_mem_prod.1 hsmall).1, (ZFSet.pair_mem_prod.1 (hsub hv)).2⟩⟩)

assert_standard_axioms predense

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Zero
