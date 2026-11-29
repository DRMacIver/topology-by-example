/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Order.WithTop
public import TopologyByExample.Spaces.OmegaOnePower

/-!
# Normality of `ω₁^ℕ`

The countable power `ω₁^ℕ` of the first uncountable ordinal is normal, but not completely
normal.

Normality is proved directly, without the theory of normality of products of ordinals. The space
`ω₁^ℕ` maps coordinatewise into `(ω₁ + 1)^ℕ` (`ℕ → WithTop OmegaOne`), which is compact Hausdorff
and so normal. Two disjoint closed subsets `A` and `B` of `ω₁^ℕ` have disjoint closures there: if
`p` lies in both closures, one picks points alternately from `A` and `B` converging, coordinate by
coordinate, to a single point `q` of `ω₁^ℕ` (it agrees with `p` where `p` is a countable ordinal,
and is the supremum of a countable increasing sequence of countable ordinals where `p` is `⊤`), so
`q ∈ A ∩ B`. The only property of `ω₁` used is that countable sets of countable ordinals are
bounded. A general lemma then separates the two closures in `(ω₁ + 1)^ℕ` and pulls the separating
open sets back.

Complete normality fails by Katětov's argument in a copy of `ω₁ × (ω + 1)` sitting in the first
two coordinates. It rests on the fact that a closed subset of `ω₁` consisting of isolated points
is bounded (an unbounded closed set contains the supremum of a strictly increasing sequence of its
points, which is not isolated).

`ω₁` itself is completely normal, hence normal, by Mathlib's instance for order topologies
(`OrderTopology.completelyNormalSpace`).

## Main statements

* `Continuous.normalSpace_of_disjoint_closure_image`: a space mapping continuously into a normal
  space, so that the images of disjoint closed sets have disjoint closures, is normal.
* `TopologyByExample.OmegaOnePower.exists_mem_inter_of_mem_closure`: closed subsets of `ω₁^ℕ`
  whose closures in `(ω₁ + 1)^ℕ` meet must meet.
* `TopologyByExample.OmegaOnePower.instNormalSpace`: `ω₁^ℕ` is normal.
* `TopologyByExample.OmegaOnePower.not_completelyNormalSpace`: `ω₁^ℕ` is not completely normal.
* `TopologyByExample.OmegaOne.isOpen_singleton_succ`,
  `TopologyByExample.OmegaOne.exists_tendsto_of_not_bddAbove`,
  `TopologyByExample.OmegaOne.bddAbove_of_isClosed`: isolated points and unbounded closed sets of
  `ω₁`.

## Tags

normal space, completely normal, first uncountable ordinal, countable product

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Filter Set Topology

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A space `X` is normal if it maps continuously into a normal space `Y` so that the images of
any two disjoint closed subsets of `X` have disjoint closures in `Y`: disjoint neighbourhoods of
the two closures pull back to disjoint neighbourhoods of the two sets. -/
theorem Continuous.normalSpace_of_disjoint_closure_image [NormalSpace Y] {f : X → Y}
    (hf : Continuous f)
    (h : ∀ s t : Set X, IsClosed s → IsClosed t → Disjoint s t →
      Disjoint (closure (f '' s)) (closure (f '' t))) : NormalSpace X where
  normal s t hs ht hst := by
    obtain ⟨U, V, hU, hV, hsU, htV, hUV⟩ :=
      normal_separation isClosed_closure isClosed_closure (h s t hs ht hst)
    exact ⟨f ⁻¹' U, f ⁻¹' V, hU.preimage hf, hV.preimage hf,
      fun x hx ↦ hsU (subset_closure (mem_image_of_mem f hx)),
      fun x hx ↦ htV (subset_closure (mem_image_of_mem f hx)), hUV.preimage f⟩

namespace TopologyByExample.OmegaOne

/-- Every successor `a + 1` is an isolated point of `ω₁`: `{a + 1}` is the open set
`(a, a + 1]`. -/
theorem isOpen_singleton_succ (a : OmegaOne) : IsOpen {Order.succ a} := by
  have : {Order.succ a} = Ioi a ∩ Iic (Order.succ a) := by
    ext x
    simp only [mem_singleton_iff, mem_inter_iff, mem_Ioi, mem_Iic]
    constructor
    · rintro rfl
      exact ⟨Order.lt_succ a, le_rfl⟩
    · rintro ⟨h₁, h₂⟩
      exact le_antisymm h₂ (Order.succ_le_of_lt h₁)
  rw [this]
  exact isOpen_Ioi.inter (isOpen_Iic _)

/-- An unbounded closed subset `C` of `ω₁` contains the limit `l` of a sequence strictly below
`l`: the supremum of a strictly increasing sequence in `C`. -/
theorem exists_tendsto_of_not_bddAbove {C : Set OmegaOne} (hC : IsClosed C)
    (hCb : ¬BddAbove C) : ∃ c : ℕ → OmegaOne, ∃ l ∈ C, Tendsto c atTop (𝓝 l) ∧ ∀ n, c n < l := by
  rw [not_bddAbove_iff] at hCb
  choose f hfC hf using hCb
  let c : ℕ → OmegaOne := fun n ↦ Nat.rec (f ⊥) (fun _ d ↦ f d) n
  have hc : StrictMono c := strictMono_nat_of_lt_succ fun n ↦ hf (c n)
  have hbdd := bddAbove_of_countable (countable_range c)
  have hlim := tendsto_atTop_ciSup hc.monotone hbdd
  refine ⟨c, _, hC.mem_of_tendsto hlim (.of_forall fun n ↦ ?_), hlim,
    fun n ↦ (hc (Nat.lt_succ_self n)).trans_le (le_ciSup hbdd (n + 1))⟩
  cases n <;> exact hfC _

/-- A closed subset of `ω₁` all of whose points are isolated is bounded. -/
theorem bddAbove_of_isClosed {C : Set OmegaOne} (hC : IsClosed C) (h : ∀ x ∈ C, IsOpen {x}) :
    BddAbove C := by
  by_contra hb
  obtain ⟨c, l, hl, hlim, hcl⟩ := exists_tendsto_of_not_bddAbove hC hb
  obtain ⟨n, hn⟩ := (hlim.eventually ((h l hl).mem_nhds rfl)).exists
  exact (hcl n).ne hn

/-- Above any countable ordinal `δ` and any sequence `x` of countable ordinals there is a
countable ordinal strictly greater than `δ` and than every term of `x`. -/
theorem exists_gt_and_forall_gt (δ : OmegaOne) (x : ℕ → OmegaOne) : ∃ b, δ < b ∧ ∀ i, x i < b := by
  obtain ⟨b, hb⟩ := bddAbove_of_countable ((countable_range x).insert δ)
  exact ⟨Order.succ b, (hb (mem_insert _ _)).trans_lt (Order.lt_succ b),
    fun i ↦ (hb (mem_insert_of_mem _ (mem_range_self i))).trans_lt (Order.lt_succ b)⟩

example : CompletelyNormalSpace OmegaOne := inferInstance

end TopologyByExample.OmegaOne

namespace TopologyByExample.OmegaOnePower

/-- If a point `p` of `(ω₁ + 1)^ℕ` lies in the closures of the images of two closed subsets `A`
and `B` of `ω₁^ℕ`, then `A` and `B` meet.

We choose points `x 0, x 1, …` alternately in `A` and `B`, and countable ordinals
`δ 0 < δ 1 < ⋯`, so that `x n` is close to `p` in the coordinates `i < n` where `p i` is a
countable ordinal, and lies strictly between `δ n` and `δ (n + 1)` in the coordinates `i < n`
where `p i = ⊤`. Both subsequences then converge to the point that agrees with `p` where `p` is
countable and equals the supremum of the `δ n` elsewhere. -/
theorem exists_mem_inter_of_mem_closure {A B : Set (ℕ → OmegaOne)} (hA : IsClosed A)
    (hB : IsClosed B) {p : ℕ → WithTop OmegaOne}
    (hpA : p ∈ closure ((fun x i ↦ (x i : WithTop OmegaOne)) '' A))
    (hpB : p ∈ closure ((fun x i ↦ (x i : WithTop OmegaOne)) '' B)) : (A ∩ B).Nonempty := by
  classical
  choose V hV using fun c : OmegaOne ↦ (𝓝 c).exists_antitone_basis
  -- The neighbourhood of `p` used at stage `n`, above `δ`.
  let N : ℕ → OmegaOne → Set (ℕ → WithTop OmegaOne) := fun n δ ↦
    (Iio n).pi fun i ↦
      if h : p i = ⊤ then Ioi (δ : WithTop OmegaOne) else (↑) '' V ((p i).untop h) n
  have hN : ∀ n δ, N n δ ∈ 𝓝 p := fun n δ ↦ set_pi_mem_nhds (finite_Iio n) fun i _ ↦ by
    split_ifs with h
    · rw [h]
      exact Ioi_mem_nhds (WithTop.coe_lt_top δ)
    · have := image_mem_map (m := ((↑) : OmegaOne → WithTop OmegaOne))
        ((hV ((p i).untop h)).mem n)
      rwa [← WithTop.nhds_coe, WithTop.coe_untop] at this
  have hpt : ∀ n δ, ∃ x ∈ (if Even n then A else B),
      (fun i ↦ (x i : WithTop OmegaOne)) ∈ N n δ := by
    intro n δ
    split_ifs
    · obtain ⟨_, hN', x, hx, rfl⟩ := mem_closure_iff_nhds.1 hpA _ (hN n δ)
      exact ⟨x, hx, hN'⟩
    · obtain ⟨_, hN', x, hx, rfl⟩ := mem_closure_iff_nhds.1 hpB _ (hN n δ)
      exact ⟨x, hx, hN'⟩
  choose pt hptC hptN using hpt
  choose bnd hbnd₁ hbnd₂ using OmegaOne.exists_gt_and_forall_gt
  let δ : ℕ → OmegaOne := fun n ↦ Nat.rec ⊥ (fun n d ↦ bnd d (pt n d)) n
  have hδ_succ : ∀ n, δ (n + 1) = bnd (δ n) (pt n (δ n)) := fun n ↦ rfl
  let x : ℕ → ℕ → OmegaOne := fun n ↦ pt n (δ n)
  have hδ : StrictMono δ := strictMono_nat_of_lt_succ fun n ↦ hδ_succ n ▸ hbnd₁ _ _
  have hlim : Tendsto δ atTop (𝓝 (⨆ n, δ n)) :=
    tendsto_atTop_ciSup hδ.monotone (OmegaOne.bddAbove_of_countable (countable_range δ))
  let q : ℕ → OmegaOne := fun i ↦ if h : p i = ⊤ then ⨆ n, δ n else (p i).untop h
  have hx : Tendsto x atTop (𝓝 q) := by
    rw [tendsto_pi_nhds]
    intro i
    by_cases h : p i = ⊤
    · have hq : q i = ⨆ n, δ n := dite_eq_left h
      rw [hq]
      refine tendsto_of_tendsto_of_tendsto_of_le_of_le' hlim
        (hlim.comp (tendsto_add_atTop_nat 1)) ?_ (.of_forall fun n ↦ (hbnd₂ _ _ i).le)
      filter_upwards [eventually_gt_atTop i] with n hn
      have := hptN n (δ n) i hn
      dsimp only at this
      rw [dite_eq_left h] at this
      exact (WithTop.coe_lt_coe.1 this).le
    · have hq : q i = (p i).untop h := dite_eq_right h
      rw [hq, (hV _).tendsto_right_iff]
      intro k _
      filter_upwards [eventually_gt_atTop i, eventually_ge_atTop k] with n hn hkn
      have := hptN n (δ n) i hn
      dsimp only at this
      rw [dite_eq_right h] at this
      obtain ⟨y, hy, hyx⟩ := this
      obtain rfl := WithTop.coe_injective hyx
      exact (hV _).antitone hkn hy
  refine ⟨q, hA.mem_of_tendsto (b := atTop) (hx.comp (f := fun k ↦ 2 * k) ?_)
    (.of_forall fun k ↦ ?_), hB.mem_of_tendsto (b := atTop) (hx.comp (f := fun k ↦ 2 * k + 1) ?_)
    (.of_forall fun k ↦ ?_)⟩
  · exact StrictMono.tendsto_atTop fun a b h ↦ by omega
  · simpa [even_two_mul] using hptC (2 * k) (δ (2 * k))
  · exact StrictMono.tendsto_atTop fun a b h ↦ by omega
  · simpa [Nat.not_even_two_mul_add_one] using hptC (2 * k + 1) (δ (2 * k + 1))

/-- The countable power `ω₁^ℕ` of the first uncountable ordinal is normal. It sits in the
compact Hausdorff, hence normal, space `(ω₁ + 1)^ℕ`, and disjoint closed subsets of `ω₁^ℕ` have
disjoint closures there (`exists_mem_inter_of_mem_closure`). -/
instance instNormalSpace : NormalSpace (ℕ → OmegaOne) :=
  Continuous.normalSpace_of_disjoint_closure_image (f := fun x i ↦ (x i : WithTop OmegaOne))
    (continuous_pi fun i ↦ WithTop.continuous_coe.comp (continuous_apply i))
    fun _ _ hs ht hst ↦ Set.disjoint_left.2 fun _ hps hpt ↦
      (exists_mem_inter_of_mem_closure hs ht hps hpt).ne_empty hst.inter_eq

/-- The countable power `ω₁^ℕ` is not completely normal.

Its first two coordinates contain a copy of `ω₁ × (w + 1)`, where `w` is a limit of a sequence
`u n < w` (for instance `w = ω`). The set `s` of points whose first coordinate is isolated and
whose second is `w`, and the set `t` of points whose first coordinate is not isolated and whose
second is not `w`, are separated. If open sets `U ⊇ s` and `V ⊇ t` were disjoint, then for each
`n` the closure of the set `W n` of `β` with `(β, u m) ∈ U` for all `m ≥ n` would consist of
isolated points, so would be bounded; but every isolated `β` lies in some `W n`, and a successor
above all these bounds does not. -/
theorem not_completelyNormalSpace : ¬CompletelyNormalSpace (ℕ → OmegaOne) := by
  intro hcn
  obtain ⟨u, w, -, hu, huw⟩ := OmegaOne.exists_tendsto_of_not_bddAbove isClosed_univ
    (not_bddAbove_univ (α := OmegaOne))
  let P : OmegaOne → OmegaOne → ℕ → OmegaOne := fun β γ i ↦ if i = 1 then γ else β
  have hP₀ : ∀ β γ, P β γ 0 = β := fun _ _ ↦ ite_eq_right zero_ne_one
  have hP₁ : ∀ β γ, P β γ 1 = γ := fun _ _ ↦ ite_eq_left rfl
  have hPc₁ : ∀ γ, Continuous fun β ↦ P β γ := fun γ ↦ continuous_pi fun i ↦ by
    by_cases h : i = 1
    · simp only [P, h, ite_true]
      exact continuous_const
    · simp only [P, h, ite_false]
      exact continuous_id
  have hPc₂ : ∀ β, Continuous (P β) := fun β ↦ continuous_pi fun i ↦ by
    by_cases h : i = 1
    · simp only [P, h, ite_true]
      exact continuous_id
    · simp only [P, h, ite_false]
      exact continuous_const
  let s := {x : ℕ → OmegaOne | IsOpen {x 0} ∧ x 1 = w}
  let t := {x : ℕ → OmegaOne | ¬IsOpen {x 0} ∧ x 1 ≠ w}
  have hst : Disjoint (closure s) t := by
    have : closure s ⊆ {x | x 1 = w} :=
      closure_minimal (fun x hx ↦ hx.2) (isClosed_eq (continuous_apply 1) continuous_const)
    exact disjoint_left.2 fun x hx hxt ↦ hxt.2 (this hx)
  have hts : Disjoint s (closure t) := by
    refine disjoint_left.2 fun x hx hxt ↦ ?_
    have ho : IsOpen ((fun y : ℕ → OmegaOne ↦ y 0) ⁻¹' {x 0}) :=
      hx.1.preimage (continuous_apply 0)
    obtain ⟨y, hy, hyt⟩ := mem_closure_iff_nhds.1 hxt _ (ho.mem_nhds rfl)
    exact hyt.1 (by rw [show y 0 = x 0 from hy]; exact hx.1)
  obtain ⟨U, V, hU, hV, hsU, htV, hUV⟩ :=
    separatedNhds_iff_disjoint.2 (hcn.completely_normal hst hts)
  let W : ℕ → Set OmegaOne := fun n ↦ {β | ∀ m ≥ n, P β (u m) ∈ U}
  have hW : ∀ β : OmegaOne, IsOpen {β} → ∃ n, β ∈ W n := fun β hβ ↦
    eventually_atTop.1 <| ((hPc₂ β).tendsto w).comp hu |>.eventually <|
      hU.mem_nhds (hsU ⟨by rwa [hP₀], hP₁ β w⟩)
  have hWiso : ∀ n, ∀ x ∈ closure (W n), IsOpen {x} := by
    intro n x hx
    by_contra hxo
    have hxV : P x (u n) ∈ V := htV ⟨by rwa [hP₀], by rw [hP₁]; exact (huw n).ne⟩
    obtain ⟨β, hβV, hβW⟩ := mem_closure_iff_nhds.1 hx _
      ((hV.preimage (hPc₁ (u n))).mem_nhds hxV)
    exact disjoint_left.1 hUV (hβW n le_rfl) hβV
  choose b hb using fun n ↦ OmegaOne.bddAbove_of_isClosed isClosed_closure (hWiso n)
  obtain ⟨b', hb'⟩ := OmegaOne.bddAbove_of_countable (countable_range b)
  obtain ⟨n, hn⟩ := hW _ (OmegaOne.isOpen_singleton_succ b')
  exact (Order.lt_succ b').not_ge
    (((hb n) (subset_closure hn)).trans (hb' (mem_range_self n)))

end TopologyByExample.OmegaOnePower

