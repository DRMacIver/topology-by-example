/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Sequence.NaturalNumbers
public import TopologyByExample.Forcing.TestSystems.Selection

/-!
# Merging tests

If finitely many tests can be united to one test, then a double sequence of tests can be replaced by
one sequence: its term with index `m` unites the finitely many terms of the double sequence whose
indices lie in a finite set `J_m`. Hence a condition is good as soon as names of single sequences
avoid the bad tests.

It also suffices that these names are avoided and caught in all generic extensions given by the
condition, since statements about a generic set are decided by its members.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PPointLimit PartitionTight

/-! ## Tests with a common upper bound -/

section Merging

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V} {T : TestSystem.{u}}
  {θ N R O J ρ H q : ZFSet.{u}}

/-- Tests can be merged: the set `O` consists of pairs `(a, b)` for which `b` is bad whenever `a` is
bad. The sections of `J` are finite sets of pairs `(i, n)`, and almost all pairs with `i ≤ n` lie in
sections with large index. Tests indexed by a section `J_m` which are small for a rate have a common
upper bound which is small of order `m` for another rate. -/
structure MergesR (T : TestSystem.{u}) (R O J : ZFSet.{u}) : Prop where
  up : ∀ a b, ZFSet.pair a b ∈ O → b ∉ T.bad → a ∉ T.bad
  finite : ∀ m : ℕ, ∃ l : ℕ, ∀ i n : ℕ,
    ZFSet.pair (zfNat m) (ZFSet.pair (zfNat i) (zfNat n)) ∈ J → i < l ∧ n < l
  cover : ∀ j : ℕ, ∃ l : ℕ, ∀ n ≥ l, ∀ i ≤ n, ∃ m ≥ j,
    ZFSet.pair (zfNat m) (ZFSet.pair (zfNat i) (zfNat n)) ∈ J
  merge : ∀ ρ ∈ R, ∃ ρ' ∈ R, ∀ (m : ℕ) (g : ℕ → ℕ → ZFSet.{u}),
    (∀ i n : ℕ, ZFSet.pair (zfNat m) (ZFSet.pair (zfNat i) (zfNat n)) ∈ J →
      g i n ∈ T.A ∧ ZFSet.pair (zfNat n) (g i n) ∈ ρ) →
    ∃ b ∈ T.A, ZFSet.pair (zfNat m) b ∈ ρ' ∧ ∀ i n : ℕ,
      ZFSet.pair (zfNat m) (ZFSet.pair (zfNat i) (zfNat n)) ∈ J → ZFSet.pair (g i n) b ∈ O

/-- Tests can be merged for the only rate of the system. -/
abbrev TestSystem.Merges (T : TestSystem.{u}) (O J : ZFSet.{u}) : Prop := MergesR T {T.W} O J

namespace Relative

/-- Tests can be merged. The rate `ρ'` which belongs to a rate `ρ` need only be large enough for
almost all sections, and allows some test at the other places. -/
structure MergesR (T : TestSystem.{u}) (R O J : ZFSet.{u}) : Prop where
  finite : ∀ m : ℕ, ∃ l : ℕ, ∀ i n : ℕ,
    ZFSet.pair (zfNat m) (ZFSet.pair (zfNat i) (zfNat n)) ∈ J → i < l ∧ n < l
  cover : ∀ j : ℕ, ∃ l : ℕ, ∀ n ≥ l, ∀ i ≤ n, ∃ m ≥ j,
    ZFSet.pair (zfNat m) (ZFSet.pair (zfNat i) (zfNat n)) ∈ J
  merge : ∀ ρ ∈ R, ∃ ρ' ∈ R, ∃ k : ℕ, (∀ m < k, ∃ b ∈ T.A, ZFSet.pair (zfNat m) b ∈ ρ') ∧
    ∀ m ≥ k, ∀ g : ℕ → ℕ → ZFSet.{u},
      (∀ i n : ℕ, ZFSet.pair (zfNat m) (ZFSet.pair (zfNat i) (zfNat n)) ∈ J →
        g i n ∈ T.A ∧ ZFSet.pair (zfNat n) (g i n) ∈ ρ) →
      ∃ b ∈ T.A, ZFSet.pair (zfNat m) b ∈ ρ' ∧ ∀ i n : ℕ,
        ZFSet.pair (zfNat m) (ZFSet.pair (zfNat i) (zfNat n)) ∈ J → ZFSet.pair (g i n) b ∈ O

variable {B : ZFSet.{u} → ZFSet.{u} → Prop}

/-- **Names of double sequences are bounded by names of sequences.** -/
theorem exists_merged (hm : Model V θ N) (hPN : Has N P) (hT : T.Mem N) (hRN : R ∈ N) (hON : O ∈ N)
    (hJN : J ∈ N) (hJ : MergesR T R O J) (hρ : ρ ∈ R) (hH : Table P natPairs T.A (wide T.A ρ) H)
    (hHN : H ∈ N) : ∃ ρ' ∈ R, ∃ K ∈ N, ∃ k : ℕ, Table P ZFSet.omega T.A ρ' K ∧
      ∀ u, ∀ m ≥ k, ∀ b, ZFSet.pair u (ZFSet.pair (zfNat m) b) ∈ K → ∀ y ∈ natPairs,
        ZFSet.pair (zfNat m) y ∈ J →
          ∃ a ∈ T.A, ZFSet.pair u (ZFSet.pair y a) ∈ H ∧ ZFSet.pair a b ∈ O := by
  classical
  have hω := omega_in hm hPN
  have hne : ∃ a, a ∈ N := ⟨_, hω⟩
  have hg := grid_in hm hPN
  have hA := hT.A
  have hωA := Model.prod_mem hm hω hA
  obtain ⟨hPc, hPo⟩ := hPN
  obtain ⟨ρ', hρ', k, hdef, hmerge⟩ := hJ.merge ρ hρ
  have hkN : zfNat k ∈ N := elemSubmodel_omega_subset hm.mem hm.regular hm.omega hm.elem.2.2 hne
    (zfNat_mem_omega k)
  have hkV := hm.trans hkN
  have hρV := trans (hm.trans hRN) hρ'
  have hAV := hm.trans hA
  have hHV := hm.trans hHN
  have hOV := hm.trans hON
  have hJV := hm.trans hJN
  have hgV := hm.trans hg
  obtain ⟨K, hK, h1, h2⟩ := exists_table (P := P) (W := ρ') (omega_mem (M := V)) hAV
    (R := fun u m b ↦ ZFSet.pair m b ∈ ρ' ∧ (m ∉ zfNat k → ∀ y ∈ natPairs, ZFSet.pair m y ∈ J →
      ∃ a ∈ T.A, ZFSet.pair u (ZFSet.pair y a) ∈ H ∧ ZFSet.pair a b ∈ O))
    (by zfdef) (fun _ _ _ h ↦ h.1) fun s hs m hm' ↦ by
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm'
      by_cases hmk : m < k
      · obtain ⟨b, hb, h1⟩ := hdef m hmk
        exact ⟨s, .refl hs, b, hb, h1, fun h ↦ (h (zfNat_mem_iff.mpr hmk)).elim⟩
      obtain ⟨l, hl⟩ := hJ.finite m
      obtain ⟨u, hu, hd⟩ := hH.exists_decides (zfNat_mem_omega l) hs
      let g (i n : ℕ) : ZFSet.{u} := if h : i < l ∧ n < l then
        (hd _ (zfNat_mem_iff.mpr h.1) _ (zfNat_mem_iff.mpr h.2)).choose else ∅
      have hg' {i n : ℕ} (h : i < l ∧ n < l) : g i n ∈ T.A ∧
          ZFSet.pair u (ZFSet.pair (ZFSet.pair (zfNat i) (zfNat n)) (g i n)) ∈ H := by
        unfold g
        rw [dite_eq_left h]
        exact (hd _ (zfNat_mem_iff.mpr h.1) _ (zfNat_mem_iff.mpr h.2)).choose_spec
      obtain ⟨b, hb, h1, h2⟩ := hmerge m (not_lt.mp hmk) g fun i n h ↦
        ⟨(hg' (hl i n h)).1, (mem_wide.mp (hH.small (hg' (hl i n h)).2)).2.2.2⟩
      refine ⟨u, hu, b, hb, h1, fun _ y hy h ↦ ?_⟩
      obtain ⟨i, hi, n, hn, rfl⟩ := ZFSet.mem_prod.mp hy
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      exact ⟨_, (hg' (hl i n h)).1, (hg' (hl i n h)).2, h2 i n h⟩
  -- Choose the rate and the table in the submodel.
  obtain ⟨K, hK, σ, hσ, h3, h4⟩ := exists_mem_model hm (Model.prod_mem hm hPc hωA) (R :=
    fun K ↦ ∃ σ ∈ R,
    TableB P.P P.le (ZFSet.prod P.P (ZFSet.prod ZFSet.omega T.A)) ZFSet.omega T.A σ K ∧
    ∀ u ∈ P.P, ∀ m ∈ ZFSet.omega, ∀ b ∈ T.A, ZFSet.pair u (ZFSet.pair m b) ∈ K →
      m ∉ zfNat k → ∀ y ∈ natPairs, ZFSet.pair m y ∈ J →
        ∃ a ∈ T.A, ZFSet.pair u (ZFSet.pair y a) ∈ H ∧ ZFSet.pair a b ∈ O)
    (by
      have := Model.prod_mem hm hPc hωA
      unfold TableB
      bdef hne) hK h1.sub ⟨ρ', hρ', tableB_iff.mpr h1, fun u _ m _ b _ h hk y hy hy' ↦ by
        obtain ⟨v, h5, -, h6⟩ := h2 u m b h
        obtain ⟨a, ha, h7, h8⟩ := h6 hk y hy hy'
        exact ⟨a, ha, hH.down h5 h7, h8⟩⟩
  have h3 := tableB_iff.mp h3
  refine ⟨σ, hσ, K, hK, k, h3, fun u m hmk b h ↦ ?_⟩
  obtain ⟨h5, h6, h7⟩ := h3.mem h
  exact h4 u h5 _ h6 b h7 h fun h ↦ (zfNat_mem_iff.mp h).not_ge hmk

/-- A condition is good if names of single sequences avoid the bad tests. -/
theorem goodAt_of_rows (hm : Model V θ N) (hPN : Has N P) (hT : T.Mem N) (hRN : R ∈ N) (hON : O ∈ N)
    (hJN : J ∈ N) (hJ : MergesR T R O J)
    (hup : ∀ w a b, ZFSet.pair a b ∈ O → B w a → B w b)
    (hdown : ∀ w w' a, P.Le w' w → B w a → B w' a)
    (h : ∀ ρ ∈ R, ∀ K ∈ N, Table P ZFSet.omega T.A ρ K → ∀ u, P.Le u q → ∃ u', P.Le u' u ∧
      ∃ k : ℕ, ∀ m ≥ k, ∀ w, P.Le w u' → ∀ a, ZFSet.pair w (ZFSet.pair (zfNat m) a) ∈ K →
        ¬ B w a)
    (h' : ∀ t ∈ N, Table P ZFSet.omega T.B T.U t → ∀ u, P.Le u q → ∀ k : ℕ, ∃ u', P.Le u' u ∧
      ∃ n ≥ k, ∃ b ∈ T.hit, ZFSet.pair u' (ZFSet.pair (zfNat n) b) ∈ t) : GoodAt T B R P N q := by
  refine ⟨fun ρ hρ H hHN hH u hu ↦ ?_, h'⟩
  obtain ⟨ρ', hρ', K, hKN, k', hK, hKH⟩ := exists_merged hm hPN hT hRN hON hJN hJ hρ hH hHN
  obtain ⟨u', hu', k, hk⟩ := h ρ' hρ' K hKN hK u hu
  obtain ⟨l, hl⟩ := hJ.cover (max k k')
  refine ⟨u', hu', l, fun i hi m hm w hw a ha ↦ ?_⟩
  obtain ⟨m', hm', h1⟩ := hl m (le_trans hi hm) i hm
  obtain ⟨w', b, h2, h3⟩ := hK.dense w hw.mem_left _ (zfNat_mem_omega m')
  obtain ⟨a', -, h4, h5⟩ := hKH _ _ ((le_max_right _ _).trans hm') _ h3 _
    (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i, zfNat_mem_omega m⟩) h1
  obtain rfl := hH.unique h4 (hH.down h2 ha)
  exact fun h ↦ hk m' ((le_max_left _ _).trans hm') w' (h2.trans hw) b h3
    (hup _ _ _ h5 (hdown _ _ _ h2 h))

end Relative

/-- Merging for all sections is a special case. -/
theorem MergesR.relative (h : MergesR T R O J) : Relative.MergesR T R O J where
  finite := h.finite
  cover := h.cover
  merge ρ hρ := by
    obtain ⟨ρ', hρ', h1⟩ := h.merge ρ hρ
    exact ⟨ρ', hρ', 0, fun _ h ↦ (Nat.not_lt_zero _ h).elim, fun m _ ↦ h1 m⟩

/-- A condition is good if names of single sequences avoid the bad tests of the system. -/
theorem goodAt_of_rows (hm : Model V θ N) (hPN : Has N P) (hT : T.Mem N) (hRN : R ∈ N) (hON : O ∈ N)
    (hJN : J ∈ N) (hJ : MergesR T R O J)
    (h : ∀ ρ ∈ R, ∀ K ∈ N, Table P ZFSet.omega T.A ρ K → ∀ u, P.Le u q → ∃ u', P.Le u' u ∧
      ∃ k : ℕ, ∀ m ≥ k, ∀ w, P.Le w u' → ∀ a, ZFSet.pair w (ZFSet.pair (zfNat m) a) ∈ K →
        a ∉ T.bad)
    (h' : ∀ t ∈ N, Table P ZFSet.omega T.B T.U t → ∀ u, P.Le u q → ∀ k : ℕ, ∃ u', P.Le u' u ∧
      ∃ n ≥ k, ∃ b ∈ T.hit, ZFSet.pair u' (ZFSet.pair (zfNat n) b) ∈ t) : GoodAt T R P N q :=
  Relative.goodAt_of_rows hm hPN hT hRN hON hJN hJ.relative
    (fun _ a b h h1 ↦ not_not.mp fun h2 ↦ hJ.up a b h h2 h1) (fun _ _ _ _ h ↦ h) h h'

end Merging

/-! ## Good conditions and generic extensions -/

section Extensions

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
  exact Relative.goodAt_of_generic hm hPN hT hI (by zfdef) hRN hON hJN hJ.relative
    (fun _ a b h h1 ↦ not_not.mp fun h2 ↦ hJ.up a b h h2 h1) (fun _ _ _ _ h ↦ h) h h'

end Extensions

end TopologyByExample.Forcing.RandomGuess
