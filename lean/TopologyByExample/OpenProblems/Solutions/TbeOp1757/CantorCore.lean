/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1757.CantorCovers

/-!
# Box-null subsets of the Cantor space are null-additive

The sufficiency half of the covering characterization of null-additive subsets of the Cantor
group `({0, 1}^ℕ, xor)`, in the box-counting form `CantorBoxNull`: for every sequence of levels
`ℓ k` and every sequence of bounds `B k → ∞`, the set is a countable union of pieces each of
which, for all large `k`, has at most `B k` restrictions to the first `ℓ k` coordinates. We prove

* `isCantorNull_xor_core`: the Borel–Cantelli core;
* `isCantorNull_xor_of_cantorBoxNull`: if `CantorBoxNull Y`, then `Y ⊕ N` is null for every
  null `N` (with `⊕` the coordinatewise xor, written out as in the catalogue statement of
  TBE-OP-1757).

This is the Cantor-space form of the easy direction of Shelah's characterization of
null-additive sets (S. Shelah, *Every null-additive set is meager-additive*), and corresponds to
(i) ⇒ (ii) of Theorem 5.1 in O. Zindulka, *Null-additive sets and packing measures* (preprint,
arXiv:2610.05283), which argues there through Hausdorff measure of products. The proof here is
our own direct argument, the Cantor-space twin of `TbeOp1003.isNull2_add_core`: from a null set
take one sequence of cylinders with summable measures covering each of its points infinitely
often, cut the indices into finite blocks of measure at most `2⁻ⁿ / (h n + 1)`, and take `ℓ n`
beyond every coordinate fixed by the cylinders of block `n`. A translate of such a cylinder by a
point agreeing with a centre `y` on the first `ℓ n` coordinates is the translate by `y`, so no
enlargement is needed.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Finset
open TopologyByExample.OpenProblems.Opit2Ch01To17
open TopologyByExample.OpenProblems.Solutions.TbeOp1003 (exists_block)

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1757

/-- The xor-sum `Z ⊕ N` of two subsets of the Cantor space, written as in the catalogue
statement of TBE-OP-1757. -/
def xorSet (Z N : Set (ℕ → Bool)) : Set (ℕ → Bool) :=
  {z | ∃ x ∈ Z, ∃ y ∈ N, ∀ n, z n = Bool.xor (x n) (y n)}

/-- `CantorBoxNull Y`: for all levels `ℓ k` and all bounds `B k → ∞`, `Y` is covered by
countably many pieces `S j`, each of which, for all large `k`, is covered by at most `B k`
sequences in the sense of agreement on the first `ℓ k` coordinates. -/
def CantorBoxNull (Y : Set (ℕ → Bool)) : Prop :=
  ∀ ℓ : ℕ → ℕ, ∀ B : ℕ → ℕ, Tendsto B atTop atTop →
    ∃ S : ℕ → Set (ℕ → Bool), Y ⊆ ⋃ j, S j ∧
      ∀ j, ∀ᶠ k in atTop, ∃ F : Finset (ℕ → Bool), F.card ≤ B k ∧
        ∀ x ∈ S j, ∃ y ∈ F, ∀ m < ℓ k, x m = y m

/-- Indexing `i < H`, `k < L` by `i * L + k < H * L`. -/
theorem mul_add_lt_mul {H L i k : ℕ} (hi : i < H) (hk : k < L) : i * L + k < H * L := by
  calc i * L + k < i * L + L := by omega
    _ = (i + 1) * L := by ring
    _ ≤ H * L := Nat.mul_le_mul_right _ hi

/-- A sum over `range (H * L)` of a function of `idx % L` is `H` times the sum over `range L`. -/
theorem sum_range_mul_mod (f : ℕ → ℝ) (H L : ℕ) :
    ∑ idx ∈ range (H * L), f (idx % L) = H * ∑ k ∈ range L, f k := by
  induction H with
  | zero => simp
  | succ H ih =>
    rw [Nat.succ_mul, Finset.sum_range_add, ih]
    have : ∑ x ∈ range L, f ((H * L + x) % L) = ∑ k ∈ range L, f k :=
      Finset.sum_congr rfl fun x hx => by
        rw [Nat.mul_comm, Nat.mul_add_mod, Nat.mod_eq_of_lt (Finset.mem_range.1 hx)]
    rw [this]; push_cast; ring

/-- **The Borel–Cantelli core.** For a null set `N` and a bound `h` there are levels `ℓ n` such
that `Z ⊕ N` is null whenever every point of `Z` agrees, for all large `n`, on the first `ℓ n`
coordinates with one of the points `y n i`, `i < h n`. -/
theorem isCantorNull_xor_core (h : ℕ → ℕ) {N : Set (ℕ → Bool)} (hN : IsCantorNull N) :
    ∃ ℓ : ℕ → ℕ, ∀ (Z : Set (ℕ → Bool)) (y : ℕ → ℕ → ℕ → Bool),
      (∀ z ∈ Z, ∀ᶠ n in atTop, ∃ i < h n, ∀ m < ℓ n, z m = y n i m) →
      IsCantorNull (xorSet Z N) := by
  classical
  obtain ⟨s, v, hsumm, hfreq⟩ := IsCantorNull.exists_frequently hN
  set α : ℕ → ℝ := fun j => (1 / 2 : ℝ) ^ (s j).card with hα_def
  have hα0 : ∀ j, 0 ≤ α j := fun j => by positivity
  -- block boundaries
  set cn : ℕ → ℝ := fun n => (1 / 2 : ℝ) ^ n / ((h n : ℝ) + 1) with hcn_def
  have hcn : ∀ n, 0 < cn n := fun n => by positivity
  have htail : ∀ n, ∃ g : ℕ, ∀ m ≥ g, ∑' k, α (k + m) ≤ cn n := fun n =>
    eventually_atTop.1 ((tendsto_sum_nat_add α).eventually (ge_mem_nhds (hcn n)))
  choose g hg using htail
  set jb : ℕ → ℕ := fun n => n + ∑ i ∈ range (n + 1), g i with hjb_def
  have hjb : StrictMono jb := strictMono_nat_of_lt_succ fun n => by
    simp only [jb, Finset.sum_range_succ _ (n + 1)]; omega
  have hjbg : ∀ n, g n ≤ jb n := fun n => by
    have := Finset.single_le_sum (f := g) (fun i _ => Nat.zero_le _)
      (Finset.self_mem_range_succ n)
    simp only [jb]; omega
  set L : ℕ → ℕ := fun n => jb (n + 1) - jb n with hL_def
  have hblock : ∀ n, ∑ k ∈ range (L n), α (jb n + k) ≤ cn n := by
    intro n
    calc ∑ k ∈ range (L n), α (jb n + k) = ∑ k ∈ range (L n), α (k + jb n) := by
          simp_rw [add_comm (jb n)]
      _ ≤ ∑' k, α (k + jb n) :=
          ((summable_nat_add_iff (jb n)).2 hsumm).sum_le_tsum _ fun k _ => hα0 _
      _ ≤ cn n := hg n (jb n) (hjbg n)
  -- the levels
  set ℓ : ℕ → ℕ := fun n => ((range (L n)).sup fun k => (s (jb n + k)).sup id) + 1 with hℓ_def
  have hℓ : ∀ n, ∀ k < L n, ∀ m ∈ s (jb n + k), m < ℓ n := by
    intro n k hk m hm
    have h1 : m ≤ (s (jb n + k)).sup id := Finset.le_sup (f := id) hm
    have h2 : (s (jb n + k)).sup id ≤ (range (L n)).sup fun k => (s (jb n + k)).sup id :=
      Finset.le_sup (f := fun k => (s (jb n + k)).sup id) (Finset.mem_range.2 hk)
    simp only [ℓ]; omega
  refine ⟨ℓ, fun Z y hy => ?_⟩
  -- the translated cylinders, indexed by `idx = i * L n + k`
  let W : ℕ → Set (ℕ → Bool) := fun n => {z | ∃ i < h n, ∃ k < L n,
    z ∈ cyl (s (jb n + k)) (fun m => Bool.xor (y n i m) (v (jb n + k) m))}
  refine isCantorNull_of_frequently (W := W) (fun n => h n * L n)
    (fun n idx => s (jb n + idx % L n))
    (fun n idx m => Bool.xor (y n (idx / L n) m) (v (jb n + idx % L n) m)) ?_ ?_ ?_
  · rintro n z ⟨i, hi, k, hk, hz⟩
    refine mem_iUnion₂.2 ⟨i * L n + k, Finset.mem_range.2 (mul_add_lt_mul hi hk), ?_⟩
    have hL : 0 < L n := by omega
    have e1 : (i * L n + k) / L n = i := by
      rw [Nat.add_comm, Nat.add_mul_div_right _ _ hL, Nat.div_eq_of_lt hk, zero_add]
    have e2 : (i * L n + k) % L n = k := by
      rw [Nat.add_comm, Nat.add_mul_mod_self_right, Nat.mod_eq_of_lt hk]
    simpa only [e1, e2] using hz
  · intro n
    calc ∑ idx ∈ range (h n * L n), (1 / 2 : ℝ) ^ (s (jb n + idx % L n)).card
        = h n * ∑ k ∈ range (L n), α (jb n + k) :=
          sum_range_mul_mod (fun k => α (jb n + k)) (h n) (L n)
      _ ≤ h n * cn n := by gcongr; exact hblock n
      _ = (1 / 2 : ℝ) ^ n * ((h n : ℝ) / ((h n : ℝ) + 1)) := by
          simp only [cn]; field_simp
      _ ≤ (1 / 2 : ℝ) ^ n :=
          mul_le_of_le_one_right (by positivity) (div_le_one_of_le₀ (by linarith)
            (by positivity))
  · rintro _ ⟨q, hq, t, ht, hzq⟩ n₀
    obtain ⟨N₁, hN₁⟩ := eventually_atTop.1 (hy q hq)
    obtain ⟨j, hj, htj⟩ := hfreq t ht (jb (max n₀ N₁))
    obtain ⟨n, hn, hjn₁, hjn₂⟩ := exists_block hjb hj
    obtain ⟨i, hi, hqy⟩ := hN₁ n ((le_max_right _ _).trans hn)
    have hjk : jb n + (j - jb n) = j := Nat.add_sub_cancel' hjn₁
    have hkL : j - jb n < L n := by simp only [L]; omega
    refine ⟨n, (le_max_left _ _).trans hn, i, hi, j - jb n, hkL, fun m hm => ?_⟩
    rw [hjk] at hm ⊢
    have hm' : m < ℓ n := hℓ n (j - jb n) hkL m (by rwa [hjk])
    rw [hzq m, hqy m hm', htj m hm]

/-- **Box-null subsets of the Cantor space are null-additive.** If `CantorBoxNull Y`, then
`Y ⊕ N` is null for every null set `N`. -/
theorem isCantorNull_xor_of_cantorBoxNull {Y N : Set (ℕ → Bool)} (hY : CantorBoxNull Y)
    (hN : IsCantorNull N) : IsCantorNull (xorSet Y N) := by
  classical
  obtain ⟨ℓ, hcore⟩ := isCantorNull_xor_core (fun k => k + 1) hN
  obtain ⟨S, hYS, hS⟩ := hY ℓ (fun k => k + 1) (tendsto_add_atTop_nat 1)
  have hpiece : ∀ j, IsCantorNull (xorSet (S j) N) := by
    intro j
    obtain ⟨K, hK⟩ := eventually_atTop.1 (hS j)
    have hex : ∀ k, ∃ F : Finset (ℕ → Bool), K ≤ k → F.card ≤ k + 1 ∧
        ∀ x ∈ S j, ∃ y ∈ F, ∀ m < ℓ k, x m = y m := by
      intro k
      by_cases hk : K ≤ k
      · obtain ⟨F, hF⟩ := hK k hk
        exact ⟨F, fun _ => hF⟩
      · exact ⟨∅, fun h' => absurd h' hk⟩
    choose G hG using hex
    refine hcore (S j) (fun k i => (G k).toList.getD i fun _ => false) fun z hz => ?_
    filter_upwards [eventually_ge_atTop K] with k hk
    obtain ⟨w, hw, hzw⟩ := (hG k hk).2 z hz
    obtain ⟨i, hi, rfl⟩ := List.mem_iff_getElem.1 (Finset.mem_toList.2 hw)
    refine ⟨i, lt_of_lt_of_le (by simpa using hi) (hG k hk).1, fun m hm => ?_⟩
    rw [List.getD_eq_getElem _ _ hi]
    exact hzw m hm
  refine IsCantorNull.mono (isCantorNull_iUnion hpiece) ?_
  rintro _ ⟨q, hq, t, ht, hz⟩
  obtain ⟨j, hj⟩ := mem_iUnion.1 (hYS hq)
  exact mem_iUnion.2 ⟨j, q, hj, t, ht, hz⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1757
