/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.FinalRows.DecodeBox

/-!
# Coding robust clopen tests

For each time, cover the test by finitely many cylinders. The pairs
of times and corresponding finite patterns form a countable accessible
list. Encode the assignment of tests to a finite set of rows as another
finite partial function.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.FinalRows

open Set Function Filter TransitiveModel FarRelationRows CantorTree UniverseCode

namespace Decode

open TopologyByExample.OpenProblems.Resolved.FinalRows (Robust)

variable {I : Type} {X : ZFSet.{0}} (c : UniverseCode I X)

theorem list_code {U : ℕ → Set (I → ℕ → Bool)} (hu : ∀ n, IsClopen (U n))
    (hr : Robust U) :
    ∃ L ∈ lists V (cubes X), ∀ a ∈ L, ∀ n : ℕ, fst a = zfNat n →
      snd a ∈ cubes X ∧ box c (snd a) ⊆ U n := by
  choose K s hs hcover using fun n ↦ box_cover c (hu n)
  let test (p : Σ n : ℕ, ↥(K n)) := ZFSet.pair (zfNat p.1) (s p.1 p.2)
  have htest (p) : test p ∈ ZFSet.prod ZFSet.omega (cubes X) :=
    ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, (hs _ _).1⟩
  refine ⟨ZFSet.range test, ZFSet.mem_sep.mpr ⟨countable_range_mem htest, ?_⟩, ?_⟩
  · intro q hq
    obtain ⟨k, hk⟩ := eventually_atTop.1
      (hr (box c q) (box_open c hq) (box_nonempty c hq))
    refine ⟨zfNat k, zfNat_mem_omega _, ?_⟩
    intro m hm hkm
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨x, hx, hx'⟩ := hk n (zfNat_mem_iff.mp hkm).le
    obtain ⟨i, hi, hi'⟩ := hcover n x hx'
    let p : Σ n : ℕ, ↥(K n) := ⟨n, i, hi⟩
    refine ⟨test p, ZFSet.mem_range.mpr ⟨p, rfl⟩, ?_, q ∪ s n i,
      union_mem c hq (hs n i).1 hx hi', fun _ h ↦ ZFSet.mem_union.mpr (.inl h), ?_⟩
    · exact fst_pair
    · simp only [test, snd_pair]
      exact fun _ h ↦ ZFSet.mem_union.mpr (.inr h)
  · intro a ha n hn
    obtain ⟨⟨k, i⟩, rfl⟩ := ZFSet.mem_range.mp ha
    simp only [test, fst_pair, snd_pair] at hn ⊢
    obtain rfl := zfNat_injective hn
    exact hs k i

private theorem active [Nonempty I] (x : OmegaOne → I → ℕ → Bool) (i : OmegaOne) :
    Active (matrix c x) (rows.enc i) := by
  obtain ⟨j⟩ := ‹Nonempty I›
  let p : I × ℕ := (j, 0)
  exact ⟨_, (entry c (i := i) (p := p) (x := x)).mpr rfl, by rw [fst_pair, fst_pair]⟩

theorem simultaneous [Nonempty I] {x : OmegaOne → I → ℕ → Bool}
    (hv : ∀ A ∈ cntSubsetsIn V (lists V (cubes X)), ∃ E ∈ cntSubsetsIn V (aleph1In V),
      Valid (assignments V (ZFSet.prod X ZFSet.omega)) (matrix c x) {ZFSet.pair E A})
    (U : ℕ → ℕ → Set (I → ℕ → Bool)) (hu : ∀ z n, IsClopen (U z n))
    (hr : ∀ z, Robust (U z)) :
    ∃ J : Set OmegaOne, J.Countable ∧
      ∀ F : Finset OmegaOne, (∀ α ∈ F, α ∉ J) → ∀ g : OmegaOne → ℕ,
        ∃ᶠ n in atTop, ∀ i ∈ F, x i ∈ U (g i) n := by
  choose L hL hbox using fun z ↦ list_code c (hu z) (hr z)
  obtain ⟨E, hE, hvalid⟩ := hv _ (countable_range_mem hL)
  obtain ⟨J, hJ, rfl⟩ := decode_countable rows hE
  refine ⟨J, hJ, ?_⟩
  intro F hF g
  let a := part rows (F : Set OmegaOne) (L ∘ g)
  have ha : a ∈ assignments V (ZFSet.prod X ZFSet.omega) :=
    part_mem rows F.finite_toSet fun i ↦ hL (g i)
  have he : Eligible (matrix c x) (ZFSet.pair (rows.subsetCode J) (ZFSet.range L)) a := by
    intro z hz
    obtain ⟨i, hi, rfl⟩ := (mem_part rows).mp hz
    rw [fst_pair, snd_pair, fst_pair, snd_pair]
    exact ⟨active c x i, fun h ↦ hF i hi (rows.enc_mem.mp h), ZFSet.mem_range.mpr ⟨g i, rfl⟩⟩
  have ht := hvalid _ (ZFSet.mem_singleton.mpr rfl) a ha he
  have often : ∃ᶠ n in atTop, Hit (matrix c x) a (zfNat n) :=
    Nat.frequently_atTop_iff_infinite.mpr (nat_often_iff.mp ht)
  refine often.mono fun n hn i hi ↦ ?_
  obtain ⟨v, hv, hw, hs⟩ := hn _ ((mem_part rows).mpr ⟨i, hi, rfl⟩)
  rw [snd_pair] at hv
  rw [fst_pair] at hs
  obtain ⟨hpat, hsub⟩ := hbox (g i) v hv n hw
  exact hsub (contains c hpat hs)

end Decode

end TopologyByExample.Forcing.FinalRows
