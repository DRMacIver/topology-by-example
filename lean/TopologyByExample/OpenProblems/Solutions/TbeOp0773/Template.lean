/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1756

/-!
# Meagre-additive sets of reals and periodic bands

For `a : ℕ`, `c ε : ℝ`, the *band* `band a c ε` is the periodic set of reals lying within `ε` to
the right of a point of the lattice `c + 2^{-a} ℤ`. We say that `X ⊆ ℝ` has the *Weiss property*
if for every strictly increasing `f : ℕ → ℕ` there are a strictly increasing `G` (grouping the
indices into the finite intervals `[G n, G (n + 1))`) and offsets `c k` such that every `x ∈ X`
lies, for all large `n`, in a band `band (f k) (c k) 2^{-f (k + 1)}` with `k` in the `n`-th group.

The main result, `weissProp_of_meagreAdditive`, says that every meagre-additive subset of `ℝ` has
the Weiss property. It is a real-line form of one direction of the Bartoszyński–Judah–Shelah
characterization of meagre-additive sets (Bartoszyński–Judah, *Set Theory*, Theorem 2.7.17), as it
is used by T. Weiss (*On meager additive and null additive sets in the Cantor space `2^ω` and in
`ℝ`*, Bull. Pol. Acad. Sci. Math. 57 (2009), 91–99, proofs of Theorems 1 and 10; read directly).
The proof reduces to `[0, 1)` by fractional parts, transfers to binary expansions with Weiss's
transfer theorem (`TbeOp1756.transfer`), applies the combinatorial template
`TbeOp1756.exists_template` (the needed direction of the characterization, proved for
TBE-OP-1756 without consulting Bartoszyński and Judah's book), and reads the agreeing binary block
as membership in a band. The band formulation `WeissProp` is our own packaging of the sets
`X_n^f` in Weiss's proof of Theorem 1.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0773

open TbeOp1756

/-- The periodic band of reals lying at most `ε` to the right of a point of `c + 2^{-a} ℤ`. -/
def band (a : ℕ) (c ε : ℝ) : Set ℝ :=
  {x | ∃ j : ℤ, c + j / 2 ^ a ≤ x ∧ x ≤ c + j / 2 ^ a + ε}

/-- The *Weiss property* of a set of reals: for every strictly increasing `f` there are groups
`[G n, G (n + 1))` and offsets `c k` such that each point of `X` eventually lies, in every group,
in one of the bands `band (f k) (c k) 2^{-f (k + 1)}`. -/
def WeissProp (X : Set ℝ) : Prop :=
  ∀ f : ℕ → ℕ, StrictMono f → ∃ G : ℕ → ℕ, StrictMono G ∧ ∃ c : ℕ → ℝ, ∀ x ∈ X,
    ∀ᶠ n in atTop, ∃ k, G n ≤ k ∧ k < G (n + 1) ∧ x ∈ band (f k) (c k) ((1 / 2) ^ f (k + 1))

/-- Bands are invariant under integer translations. -/
lemma add_int_mem_band {a : ℕ} {c ε x : ℝ} (hx : x ∈ band a c ε) (m : ℤ) :
    x + m ∈ band a c ε := by
  obtain ⟨j, h₁, h₂⟩ := hx
  have h2 : (0 : ℝ) < 2 ^ a := by positivity
  have hm : ((j + m * 2 ^ a : ℤ) : ℝ) / 2 ^ a = j / 2 ^ a + m := by
    push_cast; field_simp
  exact ⟨j + m * 2 ^ a, by rw [hm]; linarith, by rw [hm]; linarith⟩

/-- An expansion agreeing with `h` on the block `[a, a + len)` places its value in the band with
offset `blk h a len / 2 ^ (a + len)`. -/
lemma mem_band_of_block {w h : ℕ → Bool} {r : ℝ} (hw : IsExp w r) (a len : ℕ)
    (hag : ∀ i, a ≤ i → i < a + len → w i = h i) :
    r ∈ band a ((blk h a len : ℝ) / 2 ^ (a + len)) ((1 / 2) ^ (a + len)) := by
  have hblk : blk w a len = blk h a len :=
    blk_eq_iff.2 fun i hi => hag (a + i) (by omega) (by omega)
  have hsplit : blk w 0 (a + len) = 2 ^ len * blk w 0 a + blk h a len := by
    rw [blk_add, zero_add, hblk]
  obtain ⟨h₁, h₂⟩ := hw (a + len)
  rw [hsplit] at h₁ h₂
  push_cast at h₁ h₂
  have ha : (0 : ℝ) < 2 ^ a := by positivity
  have hl : (0 : ℝ) < 2 ^ len := by positivity
  set N : ℝ := (blk w 0 a : ℝ)
  set H : ℝ := (blk h a len : ℝ)
  rw [pow_add] at h₁ h₂
  have e1 : H / 2 ^ (a + len) + ((blk w 0 a : ℤ) : ℝ) / 2 ^ a =
      (2 ^ len * N + H) / (2 ^ a * 2 ^ len) := by
    rw [pow_add]; push_cast; field_simp; ring
  have e2 : H / 2 ^ (a + len) + ((blk w 0 a : ℤ) : ℝ) / 2 ^ a + (1 / 2) ^ (a + len) =
      (2 ^ len * N + H + 1) / (2 ^ a * 2 ^ len) := by
    rw [pow_add, div_pow, one_pow]; push_cast; field_simp; ring
  refine ⟨(blk w 0 a : ℤ), ?_, ?_⟩
  · rw [e1, div_le_iff₀ (by positivity)]; linarith
  · rw [e2, le_div_iff₀ (by positivity)]; linarith

/-- Fractional parts of a meagre-additive set form a meagre-additive set. -/
lemma meagreAdditive_fract {X : Set ℝ}
    (hadd : ∀ M : Set ℝ, IsMeagre M → IsMeagre (addSet X M)) {M : Set ℝ} (hM : IsMeagre M) :
    IsMeagre (addSet (Int.fract '' X) M) := by
  have hsub : addSet (Int.fract '' X) M ⊆
      ⋃ n : ℤ, addSet X ((Homeomorph.addRight (n : ℝ)) ⁻¹' M) := by
    rintro z ⟨_, ⟨x, hx, rfl⟩, m, hm, rfl⟩
    refine mem_iUnion.2 ⟨⌊x⌋, x, hx, m - ⌊x⌋, ?_, ?_⟩
    · change m - ⌊x⌋ + (⌊x⌋ : ℝ) ∈ M
      simpa using hm
    · rw [← Int.self_sub_floor]; ring
  exact IsMeagre.mono hsub (isMeagre_iUnion fun n => hadd _
    (isMeagre_preimage_homeomorph hM _))

/-- **Meagre-additive sets of reals have the Weiss property.** -/
theorem weissProp_of_meagreAdditive {X : Set ℝ}
    (hadd : ∀ M : Set ℝ, IsMeagre M → IsMeagre (addSet X M)) : WeissProp X := by
  intro f hf
  set X' : Set ℝ := Int.fract '' X with hX'
  have hX'01 : X' ⊆ Icc 0 1 := by
    rintro _ ⟨x, -, rfl⟩
    exact ⟨Int.fract_nonneg x, (Int.fract_lt_one x).le⟩
  have hmeag : IsMeagre (xorSet {w | ∃ r ∈ X', IsExp w r} (B f zeroSeq)) :=
    transfer hX'01 (fun M hM => meagreAdditive_fract hadd hM) (isMeagre_B hf zeroSeq)
  obtain ⟨G, hG, h, hT⟩ := exists_template hf hmeag
  refine ⟨G, hG, fun k => (blk h (f k) (f (k + 1) - f k) : ℝ) / 2 ^ f (k + 1), fun x hx => ?_⟩
  have hw : greedy (Int.fract x) ∈ {w | ∃ r ∈ X', IsExp w r} :=
    ⟨Int.fract x, ⟨x, hx, rfl⟩, isExp_greedy (Int.fract_nonneg x) (Int.fract_lt_one x)⟩
  filter_upwards [hT _ hw] with n ⟨k, hk₁, hk₂, hag⟩
  refine ⟨k, hk₁, hk₂, ?_⟩
  have hlt : f k < f (k + 1) := hf (Nat.lt_succ_self k)
  have hsum : f k + (f (k + 1) - f k) = f (k + 1) := by omega
  have hmem := mem_band_of_block
    (isExp_greedy (Int.fract_nonneg x) (Int.fract_lt_one x)) (f k) (f (k + 1) - f k)
    (fun i hi₁ hi₂ => hag i hi₁ (by omega))
  rw [hsum] at hmem
  have := add_int_mem_band hmem ⌊x⌋
  rwa [Int.fract_add_floor] at this

end TopologyByExample.OpenProblems.Solutions.TbeOp0773
