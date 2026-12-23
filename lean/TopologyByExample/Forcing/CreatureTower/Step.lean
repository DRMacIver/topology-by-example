/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureTower.Real
public import TopologyByExample.Forcing.CreatureTower.Tower
public import TopologyByExample.Forcing.CreatureTower.Proper
public import TopologyByExample.Forcing.ProperIteration.Iterands
public import TopologyByExample.Forcing.ProperModels.Reals

/-!
# Extending a tower by a generic set

The range of the generic real of Mathias forcing relative to the coideal of a tower is almost
contained in all members of the tower. It decides all decreasing sequences of the ground model,
and it is split by no set of the ground model. Its enumeration dominates the ground model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CreatureTower

open TransitiveModel Mathias ProperIteration

section Function

variable {d Y Z m : ZFSet.{u}}

/-- The members of the range of a function on `ω`. -/
theorem mem_ran_iff (hd : ZFSet.IsFunc ZFSet.omega ZFSet.omega d) {y : ZFSet.{u}} :
    y ∈ ran d ↔ ∃ n : ℕ, y = apply d (zfNat n) := by
  have hdi := isFunction_of_isFunc hd
  rw [mem_ran]
  constructor
  · rintro ⟨n, hn⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hd.1 hn)).1
    exact ⟨n, (apply_eq_of_mem hdi hn).symm⟩
  · rintro ⟨n, rfl⟩
    exact ⟨_, pair_apply_mem hdi ((dom_eq_of_isFunc hd).symm ▸ zfNat_mem_omega n)⟩

/-- The range of an increasing function is infinite, and a property of almost all values holds for
all large members of the range. -/
theorem exists_enum (hd : ZFSet.IsFunc ZFSet.omega ZFSet.omega d)
    (hi : ∀ i j : ℕ, i < j → apply d (zfNat i) ∈ apply d (zfNat j)) :
    IsInfiniteSubOmega (ran d) ∧ ∀ (m : ℕ) (R : ZFSet.{u} → Prop),
      (∀ n : ℕ, m ≤ n → R (apply d (zfNat n))) → ∀ k ∈ ran d, apply d (zfNat m) ∈ k → R k := by
  have hG (n : ℕ) : ∃ a : ℕ, apply d (zfNat n) = zfNat a :=
    mem_omega_iff.mp (apply_mem_codomain hd (zfNat_mem_omega n))
  choose G hG using hG
  have hGm : StrictMono G := strictMono_nat_of_lt_succ fun n ↦ by
    have := hi n (n + 1) n.lt_succ_self
    rw [hG, hG] at this
    exact zfNat_mem_iff.mp this
  refine ⟨⟨fun y hy ↦ ?_, fun n hn ↦ ?_⟩, fun m R h k hk hmk ↦ ?_⟩
  · obtain ⟨n, rfl⟩ := (mem_ran_iff hd).mp hy
    exact hG n ▸ zfNat_mem_omega _
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    refine ⟨_, (mem_ran_iff hd).mpr ⟨n + 1, rfl⟩, ?_⟩
    rw [hG]
    exact zfNat_mem_iff.mpr (hGm.le_apply)
  · obtain ⟨n, rfl⟩ := (mem_ran_iff hd).mp hk
    refine h n ?_
    rw [hG, hG] at hmk
    exact (hGm.lt_iff_lt.mp (zfNat_mem_iff.mp hmk)).le

end Function

section Filter

variable {N : Set ZFSet.{u}} [TransitiveModel N] {G : Set ZFSet.{u}} {H T Z f : ZFSet.{u}}
  {hH : Coideal N H}

/-- The range of the generic real. -/
@[expose] noncomputable def towerSet (N G : Set ZFSet.{u}) : ZFSet.{u} := ran (real N G)

private theorem enum (hG : IsGeneric (towerPoset hH) G) :
    IsInfiniteSubOmega (towerSet N G) ∧ ∀ (m : ℕ) (R : ZFSet.{u} → Prop),
      (∀ n : ℕ, m ≤ n → R (apply (real N G) (zfNat n))) →
        ∀ k ∈ towerSet N G, apply (real N G) (zfNat m) ∈ k → R k :=
  exists_enum (isFunc_real hG) fun _ j hij ↦
    real_strictMono hG (zfNat_mem_omega j) (zfNat_mem_iff.mpr hij)

/-- The generic set is infinite. -/
theorem towerSet_inf (hG : IsGeneric (towerPoset hH) G) :
    IsInfiniteSubOmega (towerSet N G) := (enum hG).1

/-- A property which holds for almost all values of the generic real holds for all large members of
the generic set. -/
theorem towerSet_almost (hG : IsGeneric (towerPoset hH) G) {R : ZFSet.{u} → Prop}
    {m : ZFSet.{u}} (hm : m ∈ ZFSet.omega)
    (h : ∀ n ∈ ZFSet.omega, m ⊆ n → R (apply (real N G) n)) :
    ∃ a ∈ ZFSet.omega, ∀ k ∈ towerSet N G, a ∈ k → R k := by
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  exact ⟨_, apply_mem_codomain (isFunc_real hG) hm, (enum hG).2 m R fun n hn ↦
    h _ (zfNat_mem_omega n) (zfNat_subset_iff.mpr hn)⟩

/-- No set of the ground model splits the generic set. -/
theorem towerSet_unsplit (hG : IsGeneric (towerPoset hH) G) (hZ : Z ∈ N) :
    ¬ (IsInfiniteSubOmega (towerSet N G ∩ Z) ∧ IsInfiniteSubOmega (towerSet N G \ Z)) := by
  rintro ⟨h1, h2⟩
  obtain ⟨m, hm, h | h⟩ := real_homogeneous hG hZ
  · obtain ⟨a, ha, h⟩ := towerSet_almost hG hm h
    obtain ⟨k, hk, hak⟩ := h2.2 a ha
    exact (ZFSet.mem_sdiff.mp hk).2 (h k (ZFSet.mem_sdiff.mp hk).1 hak)
  · obtain ⟨a, ha, h⟩ := towerSet_almost (R := (· ∉ Z)) hG hm h
    obtain ⟨k, hk, hak⟩ := h1.2 a ha
    exact h k (ZFSet.mem_inter.mp hk).1 hak (ZFSet.mem_inter.mp hk).2

/-- The generic set is almost contained in each set which meets the members of the coideal in
members of the coideal. -/
theorem towerSet_almostSubset (hG : IsGeneric (towerPoset hH) G) (hZ : Z ∈ N)
    (h : ∀ X ∈ H, X ∩ Z ∈ H) : AlmostSubset (towerSet N G) Z := by
  obtain ⟨m, hm, h⟩ := real_almost_mem hG hZ h
  exact towerSet_almost hG hm h

/-- The generic set is a diagonal intersection of a decreasing sequence of the ground model, or
has a finite intersection with a member of the sequence. -/
theorem towerSet_decides (hG : IsGeneric (towerPoset hH) G) (hf : f ∈ N)
    (hff : ZFSet.IsFunc ZFSet.omega (powersetIn N ZFSet.omega) f)
    (hdec : ∀ n : ℕ, apply f (zfNat (n + 1)) ⊆ apply f (zfNat n)) :
    (∃ n : ℕ, ¬ IsInfiniteSubOmega (apply f (zfNat n) ∩ towerSet N G)) ∨
      ∃ m ∈ ZFSet.omega, Diagonal f m (towerSet N G) := by
  have hfi := isFunction_of_isFunc hff
  have hfd := dom_eq_of_isFunc hff
  have hrf := ran_mem hf
  have hmemf {n : ℕ} : apply f (zfNat n) ∈ N :=
    trans (powersetIn_mem omega_mem) (apply_mem_codomain hff (zfNat_mem_omega n))
  have hp {n : ℕ} : ZFSet.pair (zfNat n) (apply f (zfNat n)) ∈ f :=
    pair_apply_mem hfi (hfd.symm ▸ zfNat_mem_omega n)
  let R (Y : ZFSet.{u}) := (∃ n ∈ ZFSet.omega, ∀ X ∈ ran f, ZFSet.pair n X ∈ f →
      ∀ k ∈ Y, k ∉ X) ∨ (∀ X ∈ ran f, ZFSet.pair ∅ X ∈ f → Y ⊆ X) ∧
      ∀ a ∈ Y, ∀ k ∈ Y, a ∈ k → ∀ X ∈ ran f, ZFSet.pair (insert a a) X ∈ f → k ∈ X
  obtain ⟨m, hm, Y, hY, hR, h⟩ := real_almost hG (R := R) (by unfold R; zfdef) fun X hX ↦ by
    by_cases hall : ∀ n : ℕ, X ∩ apply f (zfNat n) ∈ H
    · have hXN := hH.trans_mem hX
      have hHN := hH.mem
      let g := ZFSet.pairSep (fun n Y ↦ ∃ Z ∈ ran f, ZFSet.pair n Z ∈ f ∧ (∀ k ∈ Y, k ∈ X ∧ k ∈ Z) ∧
        ∀ k ∈ X, k ∈ Z → k ∈ Y) ZFSet.omega H
      have hg : g ∈ N := pairSep_mem (by zfdef) omega_mem hHN
      have hgi (n : ℕ) (Y) : ZFSet.pair (zfNat n) Y ∈ g ↔ Y = X ∩ apply f (zfNat n) := by
        constructor
        · intro hz
          obtain ⟨_, -, _, -, he, Z, -, hZ, h1, h2⟩ := ZFSet.mem_pairSep.mp hz
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
          obtain rfl := apply_eq_of_mem hfi hZ
          exact ZFSet.ext fun k ↦ ⟨fun hk ↦ ZFSet.mem_inter.mpr (h1 k hk), fun hk ↦
            h2 k (ZFSet.mem_inter.mp hk).1 (ZFSet.mem_inter.mp hk).2⟩
        · rintro rfl
          exact ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega n, _, hall n, rfl, _,
            mem_ran.mpr ⟨_, hp⟩, hp, fun k hk ↦ ZFSet.mem_inter.mp hk, fun k h1 h2 ↦
              ZFSet.mem_inter.mpr ⟨h1, h2⟩⟩
      have hgf : ZFSet.IsFunc ZFSet.omega H g := by
        refine ⟨fun z hz ↦ ?_, fun n hn ↦ ?_⟩
        · obtain ⟨n, hn, Y, hY, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
          exact ZFSet.pair_mem_prod.mpr ⟨hn, hY⟩
        · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
          exact ⟨_, (hgi n _).mpr rfl, fun Y hY ↦ (hgi n Y).mp hY⟩
      have hga (n : ℕ) : apply g (zfNat n) = X ∩ apply f (zfNat n) :=
        apply_eq_of_mem (isFunction_of_isFunc hgf) ((hgi n _).mpr rfl)
      obtain ⟨B, hB, hB0, hBd⟩ := hH.diag g hg hgf fun n k hk ↦ by
        rw [hga] at hk ⊢
        obtain ⟨h1, h2⟩ := ZFSet.mem_inter.mp hk
        exact ZFSet.mem_inter.mpr ⟨h1, hdec n h2⟩
      have hB0' : B ⊆ X ∩ apply f (zfNat 0) := fun k hk ↦ hga 0 ▸ hB0 hk
      refine ⟨B, hB, fun k hk ↦ (ZFSet.mem_inter.mp (hB0' hk)).1, .inr ⟨fun Z _ hZ k hk ↦ ?_,
        fun a ha k hk hak Z _ hZ ↦ ?_⟩⟩
      · exact apply_eq_of_mem hfi hZ ▸ (ZFSet.mem_inter.mp (hB0' hk)).2
      · obtain ⟨a, rfl⟩ := mem_omega_iff.mp ((hH.inf B hB).1 ha)
        have := hBd a ha k hk hak
        rw [hga] at this
        exact apply_eq_of_mem hfi hZ ▸ (ZFSet.mem_inter.mp this).2
    · push Not at hall
      obtain ⟨n, hn⟩ := hall
      refine ⟨_, (hH.split X hX _ hmemf).resolve_left hn, fun k hk ↦ (ZFSet.mem_sdiff.mp hk).1,
        .inl ⟨_, zfNat_mem_omega n, fun Z _ hZ k hk hkZ ↦ (ZFSet.mem_sdiff.mp hk).2 ?_⟩⟩
      exact (apply_eq_of_mem hfi hZ).symm ▸ hkZ
  obtain ⟨a, ha, h⟩ := towerSet_almost hG hm h
  rcases hR with ⟨n, hn, hR⟩ | ⟨hR0, hR⟩
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    refine .inl ⟨n, fun hi ↦ ?_⟩
    obtain ⟨k, hk, hak⟩ := hi.2 a ha
    obtain ⟨h1, h2⟩ := ZFSet.mem_inter.mp hk
    exact hR _ (mem_ran.mpr ⟨_, hp⟩) hp k (h k h2 hak) h1
  · refine .inr ⟨a, ha, fun k hk hak ↦ hR0 _ (mem_ran.mpr ⟨_, hp (n := 0)⟩) (hp (n := 0))
      (h k hk hak), fun b hb hab k hk hbk ↦ ?_⟩
    have hko := (towerSet_inf hG).1 hk
    obtain ⟨b, rfl⟩ := mem_omega_iff.mp ((towerSet_inf hG).1 hb)
    exact hR _ (h _ hb hab) k (h k hk (mem_trans_omega hko hab hbk)) hbk _
      (mem_ran.mpr ⟨_, hp (n := b + 1)⟩) (hp (n := b + 1))

end Filter

section Extension

variable (M : CTM.{u}) {H : ZFSet.{u}} (hH : Coideal M.carrier H)

/-- The generic real belongs to the extension. -/
theorem real_mem_extend {G : Set ZFSet.{u}} (hG : IsGeneric (towerPoset hH) G) :
    real M.carrier G ∈ omegaFunsIn (M.extend _ hG).carrier := by
  refine mem_omegaFunsIn.mpr ⟨?_, isFunc_real hG⟩
  have : TransitiveModel (genericExtension M.carrier (towerPoset hH).P G) :=
    (M.extend _ hG).model
  have hGs := genericSet_mem_genericExtension (towerPoset hH) hG.toIsFilter
  have he : real M.carrier G = ZFSet.sep (fun x ↦ ∃ p ∈ genericSet (towerPoset hH) G,
      ∃ s ∈ finSeqs ZFSet.omega, CodeOn p s ZFSet.omega ∧ x ∈ s)
        (ZFSet.prod ZFSet.omega ZFSet.omega) := by
    ext x
    rw [real, ZFSet.mem_sep, ZFSet.mem_sep]
    refine and_congr_right fun _ ↦ ⟨?_, ?_⟩
    · rintro ⟨s, A, h, hs, hx⟩
      exact ⟨_, (mem_genericSet hG.subset).mpr hs, s, h.seq,
        (codeOn_iff (trans (towerPoset hH).P_mem (hG.subset hs)) h.seq).mpr ⟨A, h, rfl⟩, hx⟩
    · rintro ⟨p, hp, s, hs, hc, hx⟩
      have hp := (mem_genericSet hG.subset).mp hp
      obtain ⟨A, h, rfl⟩ := (codeOn_iff (trans (towerPoset hH).P_mem (hG.subset hp)) hs).mp hc
      exact ⟨s, A, h, hp, hx⟩
  rw [he]
  exact sep_mem_of_definable ((((PureDelta0.bex 2 (PureDelta0.bex 1
    ((delta0_codeOn 1 0 3).and (PureDelta0.mem 5 0)))).toDefinablePred.spec
      (finSeqs_mem_of_mem omega_mem) |>.spec omega_mem).spec hGs).of_iff
        fun _ _ ↦ by simp only [envCons_zero, envCons_succ]) (prod_mem omega_mem omega_mem)

/-- The generic set belongs to the extension. -/
theorem towerSet_mem {G : Set ZFSet.{u}} (hG : IsGeneric (towerPoset hH) G) :
    towerSet M.carrier G ∈ (M.extend _ hG).carrier :=
  ran_mem (mem_omegaFunsIn.mp (real_mem_extend M hH hG)).1

/-- The poset adds a dominating function. -/
theorem addsDominating_towerPoset : AddsDominating M (towerPoset hH) := fun G hG ↦
  ⟨_, real_mem_extend M hH hG, fun f hf ↦ by
    obtain ⟨m, hm, h⟩ := real_dominates hG hf
    exact ⟨m, hm, fun n hn hmn ↦ (isOrdinal_omega.mem (apply_mem_codomain (isFunc_real hG)
      hn)).isTransitive _ (h n hn hmn)⟩⟩

/-- The poset adds an unsplit set. -/
theorem addsUnsplit_towerPoset : AddsUnsplit M (towerPoset hH) := fun _ hG ↦
  ⟨_, towerSet_mem M hH hG, towerSet_inf hG, fun _ hS ↦ towerSet_unsplit hG hS⟩

/-- The poset satisfies the isomorphism condition. -/
theorem towerPoset_isPicIn {V : Set ZFSet.{u}} [TransitiveModel V] (hH : Coideal V H) :
    IsPicIn V (towerPoset hH) :=
  isPicIn_of_finSeqs (towerPoset_isProper hH) fun p hp ↦ by
    obtain ⟨s, A, -, rfl⟩ := (mem_towerP hH).mp hp
    exact ZFSet.sep_subset

end Extension

end TopologyByExample.Forcing.CreatureTower
