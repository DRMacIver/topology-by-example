/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Poset
public import TopologyByExample.Forcing.PartitionForcing.Table

/-!
# The slalom property of finitely decisive posets

A finitely decisive poset meets the `j`-th of a sequence of requirements by at most `2 ^ j`
conditions. Requiring the `j`-th of these to decide finitely many values of a given function, we
obtain a slalom of the ground model of any width tending to infinity which captures the function.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PartitionForcing

open TransitiveModel PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
  {X D p s : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- The condition `s` decides all values of index below `m` for which the predicate holds. -/
theorem Table.decide_many (hD : Table Q p X D) (hs : Q.Le s p) (m : ℕ) :
    ∃ t, Q.Le t s ∧ ∀ i < m, ∃ x, ZFSet.pair t (ZFSet.pair (zfNat i) x) ∈ D := by
  induction m with
  | zero => exact ⟨s, .refl hs.mem_left, fun i hi ↦ (Nat.not_lt_zero i hi).elim⟩
  | succ m ih =>
    obtain ⟨t, ht, h⟩ := ih
    obtain ⟨r, hr, x, hx⟩ := hD.dense _ (zfNat_mem_omega m) t (ht.trans hs)
    refine ⟨r, hr.trans ht, fun i hi ↦ ?_⟩
    rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hi | rfl
    · obtain ⟨y, hy⟩ := h i hi
      exact ⟨y, hD.down _ _ _ _ hy hr⟩
    · exact ⟨x, hx⟩

/-- Tables of finitely decisive posets hit slaloms of any width. -/
theorem FinitelyDecisive.exists_hit (hQ : FinitelyDecisive V Q) {c : ℕ → ℕ} {γ : ZFSet.{u}}
    (hc : Width V c γ) (hg : Grows c) (h1 : ∀ n, 1 ≤ c n) (hD : Table Q p X D) (hp : p ∈ Q.P) :
    ∃ q, Q.Le q p ∧ ∃ S, Slim V X c S ∧ ∀ n ∈ ZFSet.omega, Hit Q D q S n := by
  obtain ⟨r, ρ, hr, hrg, hrc⟩ := hc.exists_log hg h1
  have hDm := hD.mem
  have hX := hD.set
  have hP := Q.P_mem
  have hρ := hr.mem
  have hpV := trans hP hp
  have hle := definable_le Q
  let R j s := (¬ ∃ t ∈ Q.P, Q.Le t s ∧ Q.Le t p) ∨ (Q.Le s p ∧ ∀ i ∈ ZFSet.omega.{u},
    ∀ a ∈ ZFSet.omega.{u}, ZFSet.pair i a ∈ ρ → a ⊆ j →
      ∃ x ∈ X, ZFSet.pair s (ZFSet.pair i x) ∈ D)
  have hR : Definable2 V R := by unfold R; zfdef [hle]
  let E := ZFSet.pairSep R ZFSet.omega Q.P
  have hE : E ∈ V := pairSep_mem hR omega_mem hP
  have hEi {j s} : ZFSet.pair j s ∈ E ↔ j ∈ ZFSet.omega ∧ s ∈ Q.P ∧ R j s := by
    constructor
    · intro h
      obtain ⟨_, hj, _, hs, heq, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact ⟨hj, hs, h⟩
    · rintro ⟨hj, hs, h⟩
      exact ZFSet.mem_pairSep.mpr ⟨_, hj, _, hs, rfl, h⟩
  have hdense (j : ℕ) (v) (hv : v ∈ Q.P) : ∃ s, Q.Le s v ∧ R (zfNat j) s := by
    by_cases h : ∃ t ∈ Q.P, Q.Le t v ∧ Q.Le t p
    · obtain ⟨t, ht, htv, htp⟩ := h
      obtain ⟨m, hm⟩ := hrg (j+1)
      obtain ⟨s, hs, hd⟩ := hD.decide_many htp m
      refine ⟨s, hs.trans htv, .inr ⟨hs.trans htp, fun i hi a _ ha haj ↦ ?_⟩⟩
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      obtain rfl := hr.eq ha
      have hlt := zfNat_subset_iff.mp haj
      obtain ⟨x, hx⟩ := hd i (by by_contra h; have := hm i (not_lt.mp h); omega)
      exact ⟨x, (hD.sub _ _ _ hx).2.2, hx⟩
    · exact ⟨v, .refl hv, .inl h⟩
  obtain ⟨θ, N, hm, hN⟩ := exists_model (V := V) (xs := [Q.P, Q.le, E, p]) (by
    simp only [List.mem_cons, List.not_mem_nil, or_false]
    rintro x (rfl | rfl | rfl | rfl)
    exacts [hP, Q.le_mem, hE, hpV])
  have hPN := hN Q.P (by simp)
  have hLN := hN Q.le (by simp)
  have hEN := hN E (by simp)
  have hpN := hN p (by simp)
  have hNV := hm.elem.1
  let D' := ZFSet.pairSep (fun j s ↦ s ∈ N ∧ ZFSet.pair j s ∈ E) ZFSet.omega Q.P
  have hD' : D' ∈ V := pairSep_mem (by zfdef) omega_mem hP
  have hDi {j s} (h : ZFSet.pair j s ∈ D') : s ∈ N ∧ ZFSet.pair j s ∈ E := by
    obtain ⟨_, _, _, _, heq, h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    exact h
  obtain ⟨q, hqp, A, hA, hAD, hAs⟩ := hQ θ N hm hPN hLN D' hD'
    (fun n a h ↦ ⟨(hDi h).1, (hEi.mp (hDi h).2).2.1⟩) (fun n hn v hvN hv ↦ by
      have hnN := elemSubmodel_omega_subset hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hPN⟩ hn
      have hs := hm.section_mem hPN hEN hnN
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨a, ha, haN, hav⟩ := elemSubmodel_dense_witness hm.mem hm.regular hm.elem.2.2 Q
        hPN hLN hs (fun v hv ↦ by
          obtain ⟨s, hs, h⟩ := hdense n v hv
          exact ⟨s, ZFSet.mem_sep.mpr ⟨hs.mem_left, hEi.mpr ⟨hn, hs.mem_left, h⟩⟩, hs⟩) hv hvN
      exact ⟨a, ZFSet.mem_pairSep.mpr ⟨_, hn, _, hav.mem_left, rfl, haN, (ZFSet.mem_sep.mp ha).2⟩,
        hav⟩) p hpN hp
  let F i x := ∃ s ∈ Q.P, ∃ a ∈ ZFSet.omega.{u}, ZFSet.pair i a ∈ ρ ∧ ZFSet.pair a s ∈ A ∧
    ZFSet.pair s (ZFSet.pair i x) ∈ D
  let S := ZFSet.pairSep F ZFSet.omega X
  have hS : S ∈ V := pairSep_mem (by unfold F; zfdef) omega_mem hX
  have hSi {i x} : ZFSet.pair i x ∈ S ↔ i ∈ ZFSet.omega ∧ x ∈ X ∧ F i x := by
    constructor
    · intro h
      obtain ⟨_, hj, _, hs, heq, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact ⟨hj, hs, h⟩
    · rintro ⟨hj, hs, h⟩
      exact ZFSet.mem_pairSep.mpr ⟨_, hj, _, hs, rfl, h⟩
  refine ⟨q, hqp, S, ⟨hS, fun z hz ↦ ?_, fun i ↦ ?_⟩, fun i hi s hs ↦ ?_⟩
  · obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩
  · have key : ∀ x ∈ slice S i, ∃ s, ZFSet.pair (zfNat (r i)) s ∈ A ∧
        ZFSet.pair s (ZFSet.pair (zfNat i) x) ∈ D := fun x hx ↦ by
      obtain ⟨-, -, s, -, a, -, ha, h⟩ := hSi.mp hx
      obtain rfl := hr.eq ha
      exact ⟨s, h⟩
    choose! g hg using key
    refine (Set.encard_le_encard_of_injOn (f := g) (fun x hx ↦ (hg x hx).1)
      fun x hx y hy he ↦ hD.uniq _ _ _ _ (hg x hx).2 (he ▸ (hg y hy).2)).trans
        ((hAs (r i)).1.trans ?_)
    exact_mod_cast hrc i
  · obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨a, ha, v, hv, hvs, hva⟩ := (hAs (r i)).2 s hs
    obtain ⟨-, haP, h⟩ := hEi.mp (hDi (hAD ha)).2
    rcases h with h | ⟨-, h⟩
    · exact (h ⟨v, hv, hva, hvs.trans (hs.trans hqp)⟩).elim
    · obtain ⟨x, hx, hxD⟩ := h _ hi _ (zfNat_mem_omega _) (hr.val i) fun _ h ↦ h
      exact ⟨v, hvs, x, hD.down _ _ _ _ hxD hva, hSi.mpr ⟨hi, hx, a, haP, _, zfNat_mem_omega _,
        hr.val i, ha, hxD⟩⟩

/-- Forcing with a finitely decisive poset gives an extension with the slalom property. -/
theorem FinitelyDecisive.slalom (hQ : FinitelyDecisive V Q) (hG : IsGeneric Q G) :
    Slalom V (genericExtension V Q.P G) :=
  slalom_of_hit hG fun _ _ hc hg h1 _ _ _ hD hp ↦ hQ.exists_hit hc hg h1 hD hp

end TopologyByExample.Forcing.PartitionForcing
