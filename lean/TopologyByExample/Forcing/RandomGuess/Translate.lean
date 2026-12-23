/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.Merge

/-!
# Good conditions and generic extensions

A condition is good as soon as the names of sequences are avoided and caught in all generic
extensions given by it. We use that statements about a generic set are decided by its members.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PPointLimit PartitionTight

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {T : TestSystem.{u}}
  {θ N R O J K C W D q u : ZFSet.{u}}

namespace Relative

variable {B : ZFSet.{u} → ZFSet.{u} → Prop}

/-- If values of names avoid a set from some index on in every generic extension given by `u`, then
some stronger condition knows such an index. -/
theorem exists_threshold (hC : C ∈ M.carrier) (hK : K ∈ M.carrier)
    (hB : Definable2 M.carrier B)
    (hKC : ∀ w m a, ZFSet.pair w (ZFSet.pair m a) ∈ K → a ∈ C)
    (hu : u ∈ P.P)
    (h : ∀ G, IsGeneric P G → u ∈ G → ∃ k : ℕ, ∀ m ≥ k, ∀ w ∈ G, ∀ a,
      ZFSet.pair w (ZFSet.pair (zfNat m) a) ∈ K → ¬ B w a) :
    ∃ u', P.Le u' u ∧ ∃ k : ℕ, ∀ m ≥ k, ∀ w, P.Le w u' → ∀ a,
      ZFSet.pair w (ZFSet.pair (zfNat m) a) ∈ K → ¬ B w a := by
  by_contra hcon
  obtain ⟨G, hG, huG⟩ := exists_generic M P hu
  obtain ⟨k, hk⟩ := h G hG huG
  have hP := P.P_mem
  have hL := definable_le P
  have hkM : zfNat.{u} k ∈ M.carrier := trans omega_mem (zfNat_mem_omega k)
  obtain ⟨w, hw, ⟨n, hn, hkn, a, ha, hab, hwa⟩, -⟩ :=
    hG.meets_definable_denseBelow huG
    (Q := fun w ↦ ∃ n ∈ ZFSet.omega, n ∉ zfNat k ∧ ∃ a ∈ C, B w a ∧
      ZFSet.pair w (ZFSet.pair n a) ∈ K) (by zfdef [hB]) fun v hv hvu ↦ by
      by_contra hno
      refine hcon ⟨v, hvu, k, fun m hm w hw a ha hab ↦ hno ?_⟩
      exact ⟨w, hw.mem_left, hw, _, zfNat_mem_omega m,
        fun h ↦ (zfNat_mem_iff.mp h).not_ge hm, a, hKC _ _ _ ha, hab, ha⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  exact hk n (not_lt.mp fun h ↦ hkn (zfNat_mem_iff.mpr h)) w hw a hwa hab

/-- **Good conditions from generic extensions.** -/
theorem goodAt_of_generic (hm : Model M.carrier θ N) (hPN : Has N P) (hT : T.Mem N)
    (hI : T.IsIn M.carrier) (hB : Definable2 M.carrier B) (hRN : R ∈ N) (hON : O ∈ N)
    (hJN : J ∈ N) (hJ : MergesR T R O J)
    (hup : ∀ w a b, ZFSet.pair a b ∈ O → B w a → B w b)
    (hdown : ∀ w w' a, P.Le w' w → B w a → B w' a)
    (h : ∀ G, IsGeneric P G → q ∈ G → ∀ ρ ∈ R, ∀ K ∈ N, Table P ZFSet.omega T.A ρ K →
      ∃ k : ℕ, ∀ m ≥ k, ∀ w ∈ G, ∀ a, ZFSet.pair w (ZFSet.pair (zfNat m) a) ∈ K → ¬ B w a)
    (h' : ∀ G, IsGeneric P G → q ∈ G → ∀ t ∈ N, Table P ZFSet.omega T.B T.U t → ∀ k : ℕ,
      ∃ n ≥ k, ∃ b ∈ T.hit, ∃ w ∈ G, ZFSet.pair w (ZFSet.pair (zfNat n) b) ∈ t) :
    GoodAt T B R P N q := by
  refine goodAt_of_rows hm hPN hT hRN hON hJN hJ hup hdown (fun ρ hρ K hK ht u hu ↦ ?_)
    fun t ht htab u hu k ↦ ?_
  · exact exists_threshold hI.A (hm.trans hK) hB (fun _ _ _ h ↦ (ht.mem h).2.2) hu.mem_left
      fun G hG hG' ↦
        h G hG (hG.upward hG' hu.mem_right hu) ρ hρ K hK ht
  · obtain ⟨G, hG, huG⟩ := exists_generic M P hu.mem_left
    obtain ⟨n, hn, b, hb, w, hw, h1⟩ := h' G hG (hG.upward huG hu.mem_right hu) t ht htab k
    obtain ⟨v, -, h2, h3⟩ := hG.directed huG hw
    exact ⟨v, h2, n, hn, b, hb, htab.down h3 h1⟩

end Relative

/-- **Good conditions from generic extensions**, for a set of bad tests in the model. -/
theorem goodAt_of_generic (hm : Model M.carrier θ N) (hPN : Has N P) (hT : T.Mem N)
    (hI : T.IsIn M.carrier) (hRN : R ∈ N) (hON : O ∈ N) (hJN : J ∈ N) (hJ : MergesR T R O J)
    (h : ∀ G, IsGeneric P G → q ∈ G → ∀ ρ ∈ R, ∀ K ∈ N, Table P ZFSet.omega T.A ρ K →
      ∃ k : ℕ, ∀ m ≥ k, ∀ w ∈ G, ∀ a, ZFSet.pair w (ZFSet.pair (zfNat m) a) ∈ K → a ∉ T.bad)
    (h' : ∀ G, IsGeneric P G → q ∈ G → ∀ t ∈ N, Table P ZFSet.omega T.B T.U t → ∀ k : ℕ,
      ∃ n ≥ k, ∃ b ∈ T.hit, ∃ w ∈ G, ZFSet.pair w (ZFSet.pair (zfNat n) b) ∈ t) :
    GoodAt T R P N q := by
  have hbad := hI.bad
  exact goodAt_iff.mpr (Relative.goodAt_of_generic hm hPN hT hI (by zfdef) hRN hON hJN hJ.relative
    (fun _ a b h h1 ↦ not_not.mp fun h2 ↦ hJ.up a b h h2 h1) (fun _ _ _ _ h ↦ h) h h')

end TopologyByExample.Forcing.RandomGuess
