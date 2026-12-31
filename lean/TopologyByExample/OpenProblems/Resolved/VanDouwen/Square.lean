/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.VanDouwen.Network
public import TopologyByExample.OpenProblems.Resolved.VanDouwen.Fan

/-!
# A sequential countable group with a nonsequential square

Pair each point of the first array with its counterpart in the second.
The paired array accumulates at the origin. A convergent sequence in
it must revisit some row infinitely often, where the column is then
eventually fixed. Thus its range is sequentially closed without being
closed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.VanDouwen

open TopologicalSpace
open Cardinal hiding univ

open QagtPartQ3

private def pair (i : ℕ × ℕ) := (u i.1 i.2,d i.1 i.2)

private theorem initial_limit {a : ℕ → ℕ × ℕ} {x : G}
    (hx : Tendsto (fun n ↦ u (a n).1 (a n).2) atTop (𝓝 x))
    (hr : Tendsto (fun n ↦ (a n).1) atTop atTop) : x = 0 := by
  refine tendsto_nhds_unique hx (tendsto_subtype_rng.mpr ?_)
  refine Tendsto.prodMk_nhds (tendsto_pi_nhds.mpr ?_) tendsto_const_nhds
  intro i
  refine tendsto_const_nhds.congr' ?_
  filter_upwards [hr.eventually (eventually_gt_atTop i.1)] with n hn
  symm
  exact Pi.single_eq_of_ne (show i ≠ ((a n).1,(a n).2) from fun h ↦
    hn.ne (congrArg Prod.fst h)) _

variable {t : TopologicalSpace G}

private theorem no_escape (h : Example t) {a : ℕ → ℕ × ℕ} {x : G}
    (hx : Tendsto (fun n ↦ u (a n).1 (a n).2) atTop (@nhds G t x)) :
    ¬ Tendsto (fun n ↦ (a n).1) atTop atTop := by
  intro hr
  have he := initial_limit (a := a) (hx.mono_right (nhds_mono h.finer)) hr
  rw [he] at hx
  exact h.diag _ hr (fun n ↦ (a n).2) hx

theorem bad_square (h : Example t) :
    let _ := t
    ¬ SequentialSpace (G × G) := by
  dsimp only
  let _ := t
  have := h.t2
  have hc : (0 : G × G) ∈ closure (range pair) := by
    apply mem_closure_iff_nhds.mpr
    intro U hu
    obtain ⟨V,hv,W,hw,hsub⟩ := mem_nhds_prod_iff.mp hu
    obtain ⟨r,hr⟩ := (h.tails W hw).exists
    obtain ⟨k,hk,hk'⟩ := (hr.and ((h.null r).eventually hv)).exists
    exact ⟨_,hsub (mk_mem_prod hk' hk),mem_range_self (r,k)⟩
  have hs : IsSeqClosed (range pair) := by
    intro z p hz ht
    choose a ha using hz
    have hu : Tendsto (pair ∘ a) atTop (𝓝 p) := ht.congr fun n ↦ (ha n).symm
    have hr : ∃ r, ∃ᶠ n in atTop, (a n).1 = r := by
      by_contra he
      exact no_escape h (a := a) hu.fst_nhds (escapes fun r ↦
        not_frequently.mp (fun h ↦ he ⟨r,h⟩))
    obtain ⟨r,hr⟩ := hr
    let k := column r p.2
    have hk : ∀ᶠ n in atTop, column r (pair (a n)).2 = k :=
      ((continuous_column h.finer r).tendsto p.2 |>.comp hu.snd_nhds).eventually
        ((isOpen_discrete ({k} : Set ℕ)).mem_nhds rfl)
    refine ⟨(r,k),tendsto_nhds_unique_of_frequently_eq tendsto_const_nhds hu ?_⟩
    refine (hr.and_eventually hk).mono fun n hn ↦ congrArg pair ?_
    obtain ⟨hr',hk'⟩ := hn
    change column r (d (a n).1 (a n).2) = k at hk'
    rw [hr',column_d] at hk'
    exact Prod.ext hr'.symm hk'.symm
  intro hseq
  rw [hs.isClosed.closure_eq] at hc
  obtain ⟨i,hi⟩ := hc
  exact u_ne i.1 i.2 (congrArg Prod.fst hi)

/-- Under CH a countable non-Fréchet sequential group has a nonsequential square. -/
theorem op0239 (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) :
    HrusakShibakovCountableNonFrechetSeqGroupNonSeqSquare := by
  obtain ⟨t,h⟩ := example_of_ch hCH
  let _ := t
  have := h.group
  exact ⟨Multiplicative G,inferInstance,inferInstance,(inferInstance : Countable G),
    inferInstance,h.t2,h.seq,not_frechet h,bad_square h⟩

/-- The same group has a strict vD-network at the identity. -/
theorem op1558 (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) :
    HrusakShibakovCountableNonFrechetSeqGroupStrictVDNetwork := by
  obtain ⟨t,h⟩ := example_of_ch hCH
  let _ := t
  have := h.group
  exact ⟨Multiplicative G,inferInstance,inferInstance,network,(inferInstance : Countable G),
    inferInstance,h.t2,h.seq,not_frechet h,(networks h.finer h.t2 h.tails).1⟩

/-- It also has a vD-network in the ordinary sense. -/
theorem op1559 (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) :
    HrusakShibakovCountableNonFrechetSeqGroupVDNetwork := by
  obtain ⟨t,h⟩ := example_of_ch hCH
  let _ := t
  have := h.group
  exact ⟨Multiplicative G,inferInstance,inferInstance,network,(inferInstance : Countable G),
    inferInstance,h.t2,h.seq,not_frechet h,(networks h.finer h.t2 h.tails).2⟩

end TopologyByExample.OpenProblems.Resolved.VanDouwen
