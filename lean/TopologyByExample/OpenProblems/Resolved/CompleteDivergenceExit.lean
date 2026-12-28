/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompleteDivergenceCover

/-!
# Reflection of unbounded sets of exits

Following A. Dow's *Compact C-closed spaces need not be sequential*, redirect
one exit above all the small heights to meet any alleged finite obstruction
to positivity at the cut.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Dow.Run

open TopologyByExample.Forcing TransitiveModel Iteration Slots Vote

variable (W : Run.{u}) {a b d J r Y : ZFSet.{u}}

/-- A natural number is a countable ordinal. -/
theorem nat_lt : ZFSet.omega ⊆ W.O :=
  isOrdinal_aleph1In.isTransitive _ omega_mem_aleph1In

private theorem large_above (hb : b ∈ W.κ) (hy : ∀ x ∈ W.O, ∃ i ∈ W.r b, x ∈ i) :
    W.Large fun N ↦ ∀ x ∈ W.cut N, ∃ i ∈ W.cut N, x ∈ i ∧
      W.Secures N.toSet (fun U ↦ i ∈ U.r b) := by
  have hh := W.large_handles (Z := ZFSet.prod W.κ W.O) (X := W.O)
    (prod_mem aleph2In_mem aleph1In_mem) aleph1In_mem
    (PureDelta0.bex_pair 1 ((PureDelta0.mem 0 2).and
      (delta_column 9 5 1 2 0))).toPureFormula
    (R := fun U z i ↦ ∃ c x, z = ZFSet.pair c x ∧ x ∈ i ∧ i ∈ U.r c) (by
      intro H z hz i hi
      obtain ⟨c, hc, x, -, rfl⟩ := ZFSet.mem_prod.mp hz
      change (∃ e l, ZFSet.pair c x = ZFSet.pair e l ∧ l ∈ i ∧
        Column W.D.S.f (W.change H).g e i 0) ↔ _
      simp only [ZFSet.pair_inj, and_assoc, exists_and_left, exists_eq_left']
      exact and_congr Iff.rfl ((W.change H).column hc hi))
  refine (hh.and (W.large_mem (trans aleph2In_mem hb))).mono ?_
  rintro N hn ⟨h, hbn⟩ x hx
  obtain ⟨hxn, hx'⟩ := ZFSet.mem_inter.mp hx
  obtain ⟨i, hi, hxi⟩ := hy _ hx'
  obtain ⟨j, hj, hjn, p, hp, hn', hr⟩ := h _ (ZFSet.pair_mem_prod.mpr ⟨hb, hx'⟩)
    (hn.pair hbn hxn) ⟨_, (W.branch hb).2 hi, b, x, rfl, hxi, hi⟩
  have ht (H : W.Alternative) (hm : p ∈ H.val) : x ∈ j ∧ j ∈ (W.change H).r b := by
    obtain ⟨c, k, he, hv⟩ := hr H hm
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact hv
  exact ⟨_, ZFSet.mem_inter.mpr ⟨hjn, hj⟩, (ht ⟨W.G, W.generic⟩ hp).1,
    _, hp, hn', fun H hm ↦ (ht H hm).2⟩

private theorem obstruct (ha : a ∈ W.κ) (hb : b ∈ W.κ) (hd : d ∈ W.O)
    (hj : J ⊆ W.O) (hf : J.toSet.Finite)
    (hn : ¬∃ i ∈ d, i ∈ W.r b ∧ ∀ j ∈ J, W.passes a i j) :
    W.Secures Set.univ (fun U ↦ ¬∃ i ∈ d, i ∈ U.r b ∧ ∀ j ∈ J, U.passes a i j) := by
  have hm : J ∈ W.M.carrier := trans (b3FinSubsetsIn_mem aleph1In_mem)
    ((mem_finSubsetsIn_iff aleph1In_mem).mpr ⟨hj, hf⟩)
  apply W.secure (T := fun U ↦ ¬∃ i ∈ d, i ∈ U.r b ∧ ∀ j ∈ J, U.passes a i j)
    (pair_mem (trans aleph2In_mem ha) (trans aleph2In_mem hb))
    (pair_mem (trans aleph1In_mem hd) hm)
    (PureFormula.bex_pair 1 (PureFormula.bex_pair 2 (PureFormula.bex 1
      ((delta_column 12 8 3 0 0).toPureFormula.and
        (PureFormula.ball 1 (uniform 10 9 5 1 0)))))).not _ hn
  intro H
  let U := W.change H
  change (¬∃ a' b', ZFSet.pair a b = ZFSet.pair a' b' ∧
    ∃ d' J', ZFSet.pair d J = ZFSet.pair d' J' ∧ ∃ i ∈ d', Column U.D.S.f U.g b' i 0 ∧
    ∀ j ∈ J', test U.N.carrier U.D.param U.g a' i j) ↔ _
  simp only [ZFSet.pair_inj, and_assoc, exists_and_left, exists_eq_left']
  refine not_congr (exists_congr fun i ↦ and_congr_right fun hi ↦
    and_congr (U.column hb (isOrdinal_aleph1In.isTransitive _ hd hi)) ?_)
  exact forall_congr' fun j ↦ forall_congr' fun hj' ↦
    U.test_pass ha (isOrdinal_aleph1In.isTransitive _ hd hi) (hj hj')

private theorem ceiling {N p : ZFSet.{u}} (h : Hull W.Q N) (hp : p ∈ W.G) :
    ∃ x ∈ W.cut N, ∀ j ∈ W.small N p, j ∈ x ∨ j = x := by
  have aux (S : Set ZFSet.{u}) (hf : S.Finite) (hs : ∀ j ∈ S, j ∈ W.cut N) :
      ∃ x ∈ W.cut N, ∀ j ∈ S, j ∈ x ∨ j = x := by
    induction S, hf using Set.Finite.induction_on with
    | empty =>
      exact ⟨_, ZFSet.mem_inter.mpr ⟨h.nat ZFSet.omega_zero, W.nat_lt ZFSet.omega_zero⟩,
        fun _ h ↦ h.elim⟩
    | @insert j S _ _ ih =>
      obtain ⟨x, hx, hu⟩ := ih (fun _ ht ↦ hs _ (.inr ht))
      have hj := hs j (.inl rfl)
      have ho := isOrdinal_aleph1In.mem h.cut
      rcases ZFSet.IsOrdinal.mem_trichotomous (ho.mem hx) (ho.mem hj) with ht | ht | ht
      · refine ⟨_, hj, fun i hi ↦ ?_⟩
        rcases hi with rfl | hi
        · exact .inr rfl
        exact .inl ((hu i hi).elim (fun h ↦ (ho.mem hj).isTransitive _ ht h) (fun he ↦ he ▸ ht))
      · exact ⟨_, hx, fun i hi ↦ hi.elim (fun he ↦ .inr (he.trans ht.symm)) (hu i)⟩
      · exact ⟨_, hx, fun i hi ↦ hi.elim (fun he ↦ .inl (he ▸ ht)) (hu i)⟩
  exact aux _ (W.finite_small N hp) (fun _ hj ↦ hj.1)

/-- An unbounded internal set has a bounded positive initial segment. -/
theorem reflects (hr : W.Branch r) (hy : W.Branch Y)
    (hu : ∀ x ∈ W.O, ∃ i ∈ Y, x ∈ i) :
    ∃ d ∈ W.O, Promise.Positive W.N.carrier W.O (W.R r) (Y ∩ d) := by
  classical
  obtain ⟨a, ha, rfl⟩ := W.scheduled hr
  obtain ⟨b, hb, rfl⟩ := W.scheduled hy
  obtain ⟨N, h, hR, han, hw⟩ := (W.large_ready.and
    ((W.large_mem (trans aleph2In_mem ha)).and (W.large_above hb hu))).get
  refine ⟨_, h.cut, fun J hJ ↦ ?_⟩
  have ho : W.O ∈ W.N.carrier := subset_genericExtension _ W.generic.one_mem aleph1In_mem
  obtain ⟨hs, hf⟩ := (mem_finSubsetsIn_iff ho).mp hJ
  by_contra hn
  have hn' : ¬∃ i ∈ W.cut N, i ∈ W.r b ∧ ∀ j ∈ J, W.passes a i j :=
    fun ⟨i, hi, hy, ht⟩ ↦ hn ⟨_, ZFSet.mem_inter.mpr ⟨hy, hi⟩, ht⟩
  obtain ⟨p, hp, hd, ht⟩ := (W.obstruct ha hb h.cut hs hf hn').target ha hf (fun _ hj ↦ hs hj)
  obtain ⟨x, hx, hx'⟩ := W.ceiling h hp
  obtain ⟨i, hi, hxi, he⟩ := hw _ hx
  have hb' (j) (hj : j ∈ W.small N p) : j ∈ i :=
    (hx' j hj).elim (fun h ↦
      (isOrdinal_aleph1In.mem (ZFSet.mem_inter.mp hi).2).isTransitive _ hxi h)
      (fun he ↦ he ▸ hxi)
  obtain ⟨C, H, -, hc, hm, hi', u, hg, hv⟩ := hR.redirect hp hd he 0 {i}
    (by simpa using hi) (by simpa using hb')
  obtain ⟨hF, hsp⟩ := hc i (Finset.mem_singleton_self _)
  obtain ⟨hn'', ht'⟩ := ht H hm
  refine hn'' ⟨_, hi, hi', fun j hj ↦ ?_⟩
  have hl := ht' j hj
  exact (Request.replay hR.toCut hp hd hv hg ha han hF (fun hh ↦ (hh hsp).elim)
    (hs hj) hl (hl.earlier hm)).mpr (.inl hsp)

end TopologyByExample.OpenProblems.Resolved.Dow.Run
