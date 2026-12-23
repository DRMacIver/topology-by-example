/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Decide
public import TopologyByExample.Forcing.PartitionForcing.OneStepSlalom
import all TopologyByExample.Forcing.PartitionForcing.OneStepSlalom
import Mathlib.Data.Set.Card
import Mathlib.Data.Set.Finite.Powerset

/-!
# The slalom property of the coding forcing

A condition obtained by fusion decides the `n`-th of a sequence of names for ordinals or other
elements of the ground model up to `2 ^ n` possibilities, one for each function on a set of `n`
numbers. Hence the coding forcing has the slalom property.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.BoundedQSet

open TransitiveModel PartitionForcing PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {B A e Y p q F D X γ : ZFSet.{u}}

namespace Setting

variable (S : Setting V B A e Y)

include S

/-- If all extensions of `r` defined on a set of `n` numbers decide a value, then the extensions of
`r` decide at most `2 ^ n` values. -/
private theorem count_values {r : ZFSet.{u}} (hr : r ∈ Cnd V B A e Y) (hF : F ∈ V) {m n : ℕ}
    (hFm : F ⊆ zfNat m) (hn : size F ≤ n) (hf : ∀ k ∈ F, Free e r k)
    {K : ZFSet.{u} → ZFSet.{u} → Prop}
    (hdown : ∀ s t x, K s x → t ∈ Cnd V B A e Y → t ⊆ s → K t x)
    (huniq : ∀ s x y, K s x → K s y → x = y)
    (hdec : ∀ s ∈ Cnd V B A e Y, s ⊆ r → (∀ k ∈ F, ¬Free e s k) → ∃ x, K s x) :
    {x | ∃ s ∈ Cnd V B A e Y, s ⊆ r ∧ K s x}.encard ≤ (2 ^ n : ℕ) := by
  have key : ∀ x ∈ {x | ∃ s ∈ Cnd V B A e Y, s ⊆ r ∧ K s x}, ∃ s ∈ Cnd V B A e Y, s ⊆ r ∧
      (∀ k ∈ F, ¬Free e s k) ∧ K s x := by
    rintro x ⟨s, hs, hsr, hx⟩
    obtain ⟨t, ht, hts, h⟩ := S.exists_total hs m
    exact ⟨t, ht, fun _ h ↦ hsr (hts h), fun k hk ↦ h k (hFm hk), hdown s t x hx ht hts⟩
  choose! s hs hsr hsF hsK using key
  have hfin : {k | k ∈ F}.Finite :=
    Set.encard_ne_top_iff.mp (ne_top_of_le_ne_top (ENat.natCast_ne_top n) hn)
  refine (Set.encard_le_encard_of_injOn (t := 𝒫 {k | k ∈ F})
    (f := fun x ↦ {k | k ∈ F ∧ Has e (s x) k (zfNat 1)}) (fun x _ k hk ↦ hk.1) ?_).trans ?_
  · intro x hx y hy hxy
    obtain ⟨c, hc, hcr, hcF, hmin⟩ := S.exists_corner hr hF (S.values_mem (hs x hx) hF) hFm hf
    obtain ⟨z, hz⟩ := hdec c hc hcr hcF
    have hsx : s x ⊆ c := hmin _ (hs x hx) (hsr x hx) fun k hk ↦
      ⟨hsF x hx k hk, ZFSet.mem_sep.trans (and_iff_right hk)⟩
    have hsy : s y ⊆ c := hmin _ (hs y hy) (hsr y hy) fun k hk ↦
      ⟨hsF y hy k hk, ZFSet.mem_sep.trans ((and_iff_right hk).trans
        ⟨fun h ↦ (hxy.le ⟨hk, h⟩ : _ ∧ _).2, fun h ↦ (hxy.ge ⟨hk, h⟩ : _ ∧ _).2⟩)⟩
    exact (huniq _ _ _ (hsK x hx) (hdown _ _ _ hz (hs x hx) hsx)).trans
      (huniq _ _ _ (hsK y hy) (hdown _ _ _ hz (hs y hy) hsy)).symm
  · rw [← hfin.powerset.cast_ncard_eq, Set.ncard_powerset _ hfin]
    refine Nat.cast_le.mpr (Nat.pow_le_pow_right (by omega) ?_)
    exact_mod_cast hfin.cast_ncard_eq.trans_le hn

/-- Tables for the coding forcing hit slaloms of any width. -/
private theorem exists_hit {Q : ForcingPoset V}
    (hle : ∀ s t, Q.Le s t ↔ s ∈ Cnd V B A e Y ∧ t ∈ Cnd V B A e Y ∧ s ⊆ t) {c : ℕ → ℕ}
    (hc : Width V c γ) (hg : Grows c) (h1 : ∀ n, 1 ≤ c n) (hD : Table Q p X D)
    (hp : p ∈ Cnd V B A e Y) :
    ∃ q, Q.Le q p ∧ ∃ Z, Slim V X c Z ∧ ∀ n ∈ ZFSet.omega, Hit Q D q Z n := by
  obtain ⟨r, ρ, hr, hrg, hrc⟩ := hc.exists_log hg h1
  have hDm := hD.mem
  have hX := hD.set
  have hC := S.memC
  have hω := omega_mem (M := V)
  have hρ := hr.mem
  have hpV := trans hC hp
  let P j s := s ⊆ p ∧ ∀ i ∈ ZFSet.omega.{u}, ∀ a ∈ ZFSet.omega.{u}, ZFSet.pair i a ∈ ρ → a ⊆ j →
      ∃ x ∈ X, ZFSet.pair s (ZFSet.pair i x) ∈ D
  let E := ZFSet.pairSep P ZFSet.omega (Cnd V B A e Y)
  have hE : E ∈ V := pairSep_mem (by unfold P; zfdef) hω hC
  have hEi {j s} : ZFSet.pair j s ∈ E ↔ j ∈ ZFSet.omega ∧ s ∈ Cnd V B A e Y ∧ P j s := by
    constructor
    · intro h
      obtain ⟨_, hj, _, hs, heq, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact ⟨hj, hs, h⟩
    · rintro ⟨hj, hs, h⟩
      exact ZFSet.mem_pairSep.mpr ⟨_, hj, _, hs, rfl, h⟩
  obtain ⟨c₀, hc₀, hstep⟩ := exists_stepCode hC S.memA S.memB S.meme
  obtain ⟨θ, N, hm, hN⟩ := exists_model (V := V) (xs := [Cnd V B A e Y, E, p, c₀]) (by
    simp [hC, hE, hpV, hc₀])
  have hCN := hN (Cnd V B A e Y) (by simp)
  have hEN := hN E (by simp)
  have hpN := hN p (by simp)
  have hopen (n : ℕ) : Open (Cnd V B A e Y) p
      (ZFSet.sep (fun s ↦ ZFSet.pair (zfNat n) s ∈ E) (Cnd V B A e Y)) := by
    refine ⟨ZFSet.sep_subset, fun s hs t ht hts ↦ ?_, fun s hs hsp ↦ ?_⟩
    · obtain ⟨hs, h⟩ := ZFSet.mem_sep.mp hs
      obtain ⟨hn, -, hsp, h⟩ := hEi.mp h
      refine ZFSet.mem_sep.mpr ⟨ht, hEi.mpr ⟨hn, ht, fun _ h ↦ hsp (hts h), fun i hi a ha hia haj ↦
        ?_⟩⟩
      obtain ⟨x, hx, hxD⟩ := h i hi a ha hia haj
      exact ⟨x, hx, hD.down _ _ _ _ hxD ((hle _ _).mpr ⟨ht, hs, hts⟩)⟩
    · obtain ⟨m, hm⟩ := hrg (n+1)
      obtain ⟨t, hts, hd⟩ := hD.decide_many ((hle _ _).mpr ⟨hs, hp, hsp⟩) m
      obtain ⟨ht, -, hts⟩ := (hle _ _).mp hts
      refine ⟨t, ZFSet.mem_sep.mpr ⟨ht, hEi.mpr ⟨zfNat_mem_omega n, ht, fun _ h ↦ hsp (hts h),
        fun i hi a _ ha haj ↦ ?_⟩⟩, hts⟩
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      obtain rfl := hr.eq ha
      have hlt := zfNat_subset_iff.mp haj
      obtain ⟨x, hx⟩ := hd i (by by_contra h; have := hm i (not_lt.mp h); omega)
      exact ⟨x, (hD.sub _ _ _ hx).2.2, hx⟩
  obtain ⟨q, hq, hqp, hfus⟩ := S.fusion hm (hstep θ N hm (hN c₀ (by simp))) hE hp hpN
    fun n s hsN hs hsp F hF m hFm hf ↦ S.meets (hopen n)
      (hm.section_mem hCN hEN (elemSubmodel_omega_subset hm.mem hm.regular hm.omega hm.elem.2.2
        ⟨_, hpN⟩ (zfNat_mem_omega n))) (fun _ h ↦ (ZFSet.mem_sep.mp h).2) hs hsp hF hFm hf
  have hqV := trans hC hq
  let K i x := ∃ s ∈ Cnd V B A e Y, s ⊆ q ∧ ZFSet.pair s (ZFSet.pair i x) ∈ D
  let Z := ZFSet.pairSep K ZFSet.omega X
  have hZ : Z ∈ V := pairSep_mem (by unfold K; zfdef) hω hX
  have hZi {i x} : ZFSet.pair i x ∈ Z ↔ i ∈ ZFSet.omega ∧ x ∈ X ∧ K i x := by
    constructor
    · intro h
      obtain ⟨_, hj, _, hs, heq, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact ⟨hj, hs, h⟩
    · rintro ⟨hj, hs, h⟩
      exact ZFSet.mem_pairSep.mpr ⟨_, hj, _, hs, rfl, h⟩
  have hdecide (i : ℕ) {s} (h : ZFSet.pair (zfNat (r i)) s ∈ E) :
      ∃ x ∈ X, ZFSet.pair s (ZFSet.pair (zfNat i) x) ∈ D :=
    (hEi.mp h).2.2.2 _ (zfNat_mem_omega i) _ (zfNat_mem_omega _) (hr.val i) fun _ h ↦ h
  refine ⟨q, (hle _ _).mpr ⟨hq, hp, hqp⟩, Z, ⟨hZ, fun z hz ↦ ?_, fun i ↦ ?_⟩, fun i hi s hs ↦ ?_⟩
  · obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩
  · obtain ⟨F, hF, m, hFm, hsize, t, -, ht, hqt, htF, hdec⟩ := hfus (r i)
    refine (Set.encard_le_encard fun x hx ↦ ?_).trans ((S.count_values ht hF hFm hsize htF
      (K := fun s x ↦ s ∈ Cnd V B A e Y ∧ ZFSet.pair s (ZFSet.pair (zfNat i) x) ∈ D)
      (fun s t x hs ht hts ↦ ⟨ht, hD.down _ _ _ _ hs.2 ((hle _ _).mpr ⟨ht, hs.1, hts⟩)⟩)
      (fun s x y hx hy ↦ hD.uniq _ _ _ _ hx.2 hy.2) fun s hs hst hsF ↦ ?_).trans ?_)
    · obtain ⟨-, -, s, hs, hsq, h⟩ := hZi.mp hx
      exact ⟨s, hs, fun _ h ↦ hqt (hsq h), hs, h⟩
    · obtain ⟨x, -, hx⟩ := hdecide i (hdec s hs hst hsF)
      exact ⟨x, hs, hx⟩
    · exact_mod_cast hrc i
  · obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨F, hF, m, hFm, -, t, -, ht, hqt, -, hdec⟩ := hfus (r i)
    obtain ⟨hs, -, hsq⟩ := (hle _ _).mp hs
    obtain ⟨v, hv, hvs, hvF⟩ := S.exists_total hs m
    obtain ⟨x, hx, hxD⟩ := hdecide i (hdec v hv (fun _ h ↦ hqt (hsq (hvs h)))
      fun k hk ↦ hvF k (hFm hk))
    exact ⟨v, (hle _ _).mpr ⟨hv, hs, hvs⟩, x, hxD, hZi.mpr ⟨hi, hx, v, hv,
      fun _ h ↦ hsq (hvs h), hxD⟩⟩

end Setting

/-- **The coding forcing has the slalom property.** -/
theorem codePoset_slalom {hB : B ∈ V} {hA : A ∈ V} {he : e ∈ V} {hY : Y ∈ V}
    {G : Set ZFSet.{u}} (hG : IsGeneric (codePoset V aleph1In_mem hB hA he hY) G) :
    Slalom V (genericExtension V (codePoset V aleph1In_mem hB hA he hY).P G) := by
  by_cases h : IsCode e ∧ IsTower V (aleph1In V) B A
  · have S : Setting V B A e Y := ⟨hB, hA, he, hY, h.1, h.2⟩
    exact slalom_of_hit hG fun _ _ hc hg h1 _ _ _ hD hp ↦
      S.exists_hit (fun _ _ ↦ codePoset_le) hc hg h1 hD hp
  · exact (codePoset_single h).slalom hG

end TopologyByExample.Forcing.BoundedQSet
