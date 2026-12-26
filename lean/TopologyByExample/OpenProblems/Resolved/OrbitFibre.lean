/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.HigsonCorona
public import TopologyByExample.OpenProblems.Resolved.RemainderPoints

/-!
# The Higson fibre of a P-point is an orbit closure

Let `p` be a P-point in the remainder of `ℕ` and let `G` be a countable group of permutations of
`ℕ`. Then the fibre of `p` in the Higson corona of the coarse structure of `G` is the closure of the
orbit of `p`. This is stated without proof by T. Banakh and I. Protasov (*Set-theoretical problems
in asymptology*, before Problem 5.11). In particular the continuum hypothesis gives a positive
answer to their Problem 5.12. The other half of the independence of this statement, a model without
P-points, is not treated here.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.OrbitFibre

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ3

/-- An increasing sequence of finite sets of permutations which exhausts a countable group. -/
theorem exists_exhaustion {G : Subgroup (Equiv.Perm ℕ)} (hG : (G : Set (Equiv.Perm ℕ)).Countable) :
    ∃ S : ℕ → Finset (Equiv.Perm ℕ), S 0 = {1} ∧ (∀ n, ∀ g ∈ S n, g ∈ G) ∧ Monotone S ∧
      (∀ n, ∀ g ∈ S n, ∀ h ∈ S n, g * h ∈ S (n + 1)) ∧ ∀ g ∈ G, ∃ n, g ∈ S n := by
  classical
  obtain ⟨e, he⟩ := hG.exists_eq_range ⟨1, G.one_mem⟩
  let S : ℕ → Finset (Equiv.Perm ℕ) := fun n ↦
    Nat.rec {1} (fun n T ↦ (T ×ˢ T).image (fun x ↦ x.1 * x.2) ∪ (T ∪ {e n})) n
  have hS (n) : S (n + 1) = (S n ×ˢ S n).image (fun x ↦ x.1 * x.2) ∪ (S n ∪ {e n}) := rfl
  refine ⟨S, rfl, fun n ↦ ?_, monotone_nat_of_le_succ fun n ↦ ?_, fun n ↦ ?_, fun g hg ↦ ?_⟩
  · induction n with
    | zero =>
      intro g hg
      rw [Finset.mem_singleton.1 hg]
      exact G.one_mem
    | succ n ih =>
      intro g hg
      rw [hS, Finset.mem_union, Finset.mem_union, Finset.mem_singleton, Finset.mem_image] at hg
      rcases hg with ⟨a, ha, rfl⟩ | hg | rfl
      · exact G.mul_mem (ih _ (Finset.mem_product.1 ha).1) (ih _ (Finset.mem_product.1 ha).2)
      · exact ih g hg
      · exact (he.symm ▸ mem_range_self n : e n ∈ (G : Set (Equiv.Perm ℕ)))
  · rw [hS]
    exact Finset.subset_union_left.trans Finset.subset_union_right
  · intro g hg h hh
    rw [hS]
    exact Finset.mem_union_left _ (Finset.mem_image.2 ⟨(g, h), Finset.mem_product.2 ⟨hg, hh⟩, rfl⟩)
  · obtain ⟨n, rfl⟩ : g ∈ range e := he ▸ (hg : g ∈ (G : Set (Equiv.Perm ℕ)))
    exact ⟨n + 1, by simp [hS]⟩

theorem inv_apply_self' (g : Equiv.Perm ℕ) (x : ℕ) : g⁻¹ (g x) = x := g.symm_apply_apply x

/-- The set of points which are moved into `A` by the inverse of a member of `S`. -/
def spread (S : ℕ → Finset (Equiv.Perm ℕ)) (A : Set ℕ) (n : ℕ) : Set ℕ :=
  {x | ∃ g ∈ S n, ∃ a ∈ A, g a = x}

open Classical in
/-- The distance from `A` with respect to the sequence `S`. -/
noncomputable def dist (S : ℕ → Finset (Equiv.Perm ℕ)) (A : Set ℕ) (x : ℕ) : ℕ :=
  if h : ∃ n, x ∈ spread S A n then Nat.find h else 0

section

variable {S : ℕ → Finset (Equiv.Perm ℕ)} (hmono : Monotone S)
  (hmul : ∀ n, ∀ g ∈ S n, ∀ h ∈ S n, g * h ∈ S (n + 1)) {A : Set ℕ}

theorem mem_spread_dist {x : ℕ} (h : ∃ n, x ∈ spread S A n) : x ∈ spread S A (dist S A x) := by
  classical
  rw [dist, dite_eq_left h]
  exact Nat.find_spec h

theorem dist_le {x n : ℕ} (h : x ∈ spread S A n) : dist S A x ≤ n := by
  classical
  rw [dist, dite_eq_left ⟨n, h⟩]
  exact Nat.find_min' _ h

include hmono in
theorem spread_mono {m n : ℕ} (h : m ≤ n) : spread S A m ⊆ spread S A n :=
  fun _ ⟨g, hg, a, ha, hx⟩ ↦ ⟨g, hmono h hg, a, ha, hx⟩

include hmono hmul in
theorem apply_mem_spread {g : Equiv.Perm ℕ} {k n x : ℕ} (hg : g ∈ S k) (hx : x ∈ spread S A n) :
    g x ∈ spread S A (max n k + 1) := by
  obtain ⟨h, hh, a, ha, rfl⟩ := hx
  exact ⟨g * h, hmul _ _ (hmono (le_max_right _ _) hg) _
    (hmono (le_max_left _ _) hh), a, ha, rfl⟩

include hmono hmul in
theorem exists_spread_iff {g : Equiv.Perm ℕ} {k x : ℕ} (hg : g ∈ S k) (hg' : g⁻¹ ∈ S k) :
    (∃ n, g x ∈ spread S A n) ↔ ∃ n, x ∈ spread S A n := by
  refine ⟨fun ⟨n, h⟩ ↦ ⟨max n k + 1, ?_⟩,
    fun ⟨n, h⟩ ↦ ⟨_, apply_mem_spread hmono hmul hg h⟩⟩
  · have h1 := apply_mem_spread hmono hmul hg' h
    rwa [inv_apply_self'] at h1

include hmono hmul in
theorem dist_apply_le {g : Equiv.Perm ℕ} {k x : ℕ} (hg : g ∈ S k)
    (hx : ∃ n, x ∈ spread S A n) : dist S A (g x) ≤ dist S A x + (k + 1) := by
  refine (dist_le (apply_mem_spread hmono hmul hg (mem_spread_dist hx))).trans ?_
  omega

include hmono hmul in
theorem abs_dist_sub_le {g : Equiv.Perm ℕ} {k x : ℕ} (hg : g ∈ S k) (hg' : g⁻¹ ∈ S k)
    (hx : ∃ n, x ∈ spread S A n) : |(dist S A (g x) : ℝ) - dist S A x| ≤ k + 1 := by
  have h1 := dist_apply_le hmono hmul hg hx
  have h2 := dist_apply_le hmono hmul hg' ((exists_spread_iff hmono hmul hg hg').2 hx)
  rw [inv_apply_self'] at h2
  have h1' : (dist S A (g x) : ℝ) ≤ dist S A x + (k + 1) := by exact_mod_cast h1
  have h2' : (dist S A x : ℝ) ≤ dist S A (g x) + (k + 1) := by exact_mod_cast h2
  rw [abs_le]
  constructor <;> linarith

open Classical in
/-- A function which is `0` on `A` and `1` on `B`. -/
noncomputable def separator (S : ℕ → Finset (Equiv.Perm ℕ)) (A B : Set ℕ) (x : ℕ) : ℝ :=
  if ∃ n, x ∈ spread S B n then
    if ∃ n, x ∈ spread S A n then (dist S A x : ℝ) / (dist S A x + dist S B x) else 1
  else 0

theorem abs_separator_le (B : Set ℕ) (x : ℕ) : |separator S A B x| ≤ 1 := by
  rw [separator]
  split_ifs
  · rw [abs_of_nonneg (by positivity)]
    exact div_le_one_of_le₀ (le_add_of_nonneg_right (Nat.cast_nonneg _)) (by positivity)
  · simp
  · simp

theorem quotient_bound {a b a' b' K : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hab : 0 < a + b)
    (hab' : 0 < a' + b') (h1 : |a' - a| ≤ K) (h2 : |b' - b| ≤ K) :
    |a' / (a' + b') - a / (a + b)| ≤ K / (a' + b') := by
  have h3 : a' / (a' + b') - a / (a + b) =
      (b * (a' - a) - a * (b' - b)) / ((a + b) * (a' + b')) := by
    field_simp
    ring
  rw [h3, abs_div, abs_of_pos (mul_pos hab hab'), div_le_div_iff₀ (mul_pos hab hab') hab']
  have h4 : |b * (a' - a) - a * (b' - b)| ≤ (a + b) * K := by
    refine (abs_sub _ _).trans ?_
    rw [abs_mul, abs_mul, abs_of_nonneg ha, abs_of_nonneg hb]
    nlinarith [mul_le_mul_of_nonneg_left h1 hb, mul_le_mul_of_nonneg_left h2 ha]
  calc _ ≤ (a + b) * K * (a' + b') := mul_le_mul_of_nonneg_right h4 hab'.le
    _ = _ := by ring

end

/-- If a set `A` and all its images under a countable group `G` meet `B` in finite sets, and
`A ∩ B = ∅`, then there is a slowly oscillating function which is `0` on `A` and `1` on `B`. -/
theorem exists_separator {G : Subgroup (Equiv.Perm ℕ)} (hG : (G : Set (Equiv.Perm ℕ)).Countable)
    {A B : Set ℕ} (hAB : Disjoint A B) (hfin : ∀ g ∈ G, {a ∈ A | g a ∈ B}.Finite) :
    ∃ f : ℕ → ℝ, IsSlowlyOscillatingNat (permGroupCoarse G) f ∧ (∀ x ∈ A, f x = 0) ∧
      ∀ x ∈ B, f x = 1 := by
  classical
  obtain ⟨S, h0, hSG, hmono, hmul, hex⟩ := exists_exhaustion hG
  have h00 {C : Set ℕ} {x : ℕ} : x ∈ spread S C 0 ↔ x ∈ C := by
    simp [spread, h0]
  have hzero {C : Set ℕ} {x : ℕ} (hx : x ∈ C) : dist S C x = 0 :=
    Nat.le_zero.1 (dist_le (h00.2 hx))
  have hpos {x : ℕ} (hA : ∃ n, x ∈ spread S A n) (hB : ∃ n, x ∈ spread S B n) :
      0 < dist S A x + dist S B x := by
    by_contra! h
    have h1 := mem_spread_dist hA
    have h2 := mem_spread_dist hB
    rw [show dist S A x = 0 by omega, h00] at h1
    rw [show dist S B x = 0 by omega, h00] at h2
    exact disjoint_left.1 hAB h1 h2
  have hfew (n : ℕ) : (spread S A n ∩ spread S B n).Finite := by
    have h1 : (⋃ g ∈ S n, ⋃ h ∈ S n, g '' {a ∈ A | (h⁻¹ * g) a ∈ B}).Finite :=
      (S n).finite_toSet.biUnion fun g hg ↦ (S n).finite_toSet.biUnion fun h hh ↦
        (hfin _ (G.mul_mem (G.inv_mem (hSG n h hh)) (hSG n g hg))).image _
    refine h1.subset ?_
    rintro x ⟨⟨g, hg, a, ha, rfl⟩, ⟨h, hh, b, hb, hba⟩⟩
    refine mem_iUnion₂.2 ⟨g, hg, mem_iUnion₂.2 ⟨h, hh, a, ⟨ha, ?_⟩, rfl⟩⟩
    rwa [Equiv.Perm.mul_apply, ← hba, inv_apply_self']
  have hosc (g) (hg : g ∈ G) (ε : ℝ) (hε : 0 < ε) :
      {x | ε ≤ |separator S A B (g x) - separator S A B x|}.Finite := by
    obtain ⟨k₁, hk₁⟩ := hex g hg
    obtain ⟨k₂, hk₂⟩ := hex g⁻¹ (G.inv_mem hg)
    let k := max k₁ k₂
    have hk : g ∈ S k := hmono (le_max_left _ _) hk₁
    have hk' : g⁻¹ ∈ S k := hmono (le_max_right _ _) hk₂
    obtain ⟨N, hN⟩ := exists_nat_gt ((k + 1 : ℝ) / ε)
    refine ((hfew N).preimage g.injective.injOn).subset fun x hx ↦ ?_
    have hA := exists_spread_iff hmono hmul (A := A) (x := x) hk hk'
    have hB := exists_spread_iff hmono hmul (A := B) (x := x) hk hk'
    have hx' : ε ≤ |separator S A B (g x) - separator S A B x| := hx
    by_cases hxB : ∃ n, x ∈ spread S B n
    · by_cases hxA : ∃ n, x ∈ spread S A n
      · have h1 := hpos hxA hxB
        have h2 := hpos (hA.2 hxA) (hB.2 hxB)
        rw [separator, separator, ite_eq_left (hB.2 hxB), ite_eq_left (hA.2 hxA),
          ite_eq_left hxB, ite_eq_left hxA] at hx'
        have h3 := hx'.trans (quotient_bound (Nat.cast_nonneg _) (Nat.cast_nonneg _)
          (by exact_mod_cast h1) (by exact_mod_cast h2) (abs_dist_sub_le hmono hmul hk hk' hxA)
          (abs_dist_sub_le hmono hmul hk hk' hxB))
        have h2' : (0 : ℝ) < dist S A (g x) + dist S B (g x) := by exact_mod_cast h2
        rw [le_div_iff₀ h2'] at h3
        have h4 : (dist S A (g x) + dist S B (g x) : ℝ) < N := by
          refine lt_of_le_of_lt ?_ hN
          rw [le_div_iff₀ hε]
          linarith
        have h5 : dist S A (g x) + dist S B (g x) < N := by exact_mod_cast h4
        exact ⟨spread_mono hmono (by omega) (mem_spread_dist (hA.2 hxA)),
          spread_mono hmono (by omega) (mem_spread_dist (hB.2 hxB))⟩
      · rw [separator, separator, ite_eq_left (hB.2 hxB), ite_eq_right (mt hA.1 hxA),
          ite_eq_left hxB, ite_eq_right hxA, sub_self, abs_zero] at hx'
        exact absurd hx' (not_le.2 hε)
    · rw [separator, separator, ite_eq_right (mt hB.1 hxB), ite_eq_right hxB, sub_self,
        abs_zero] at hx'
      exact absurd hx' (not_le.2 hε)
  refine ⟨separator S A B, ⟨⟨1, abs_separator_le B⟩, fun ε hε E hE ↦ ?_⟩, fun x hx ↦ ?_,
    fun x hx ↦ ?_⟩
  · obtain ⟨F, hF⟩ := hE
    have h1 : (⋃ g ∈ F, {x | ε / 2 ≤ |separator S A B ((g : Equiv.Perm ℕ) x) -
        separator S A B x|}).Finite :=
      F.finite_toSet.biUnion fun g _ ↦ hosc g g.property (ε / 2) (half_pos hε)
    refine ⟨h1.toFinset, fun x hx y z hy hz ↦ ?_⟩
    have h2 (y) (hy : (x, y) ∈ E) : |separator S A B y - separator S A B x| < ε / 2 := by
      rcases hF hy with h3 | ⟨g, hg, h3⟩
      · have h4 : x = y := h3
        rw [h4, sub_self, abs_zero]
        exact half_pos hε
      · have h4 : (g : Equiv.Perm ℕ) x = y := h3
        rw [← h4]
        exact not_le.1 fun h5 ↦ hx (h1.mem_toFinset.2 (mem_iUnion₂.2 ⟨g, hg, h5⟩))
    calc |separator S A B y - separator S A B z| = |(separator S A B y - separator S A B x) -
          (separator S A B z - separator S A B x)| := by congr 1; ring
      _ ≤ _ := abs_sub _ _
      _ < ε / 2 + ε / 2 := add_lt_add (h2 y hy) (h2 z hz)
      _ = ε := add_halves ε
  · rw [separator]
    split_ifs with h1 h2
    · rw [hzero hx]
      simp
    · exact absurd ⟨0, h00.2 hx⟩ h2
    · rfl
  · rw [separator, ite_eq_left ⟨0, h00.2 hx⟩]
    split_ifs with h2
    · have h3 := hpos h2 ⟨0, h00.2 hx⟩
      rw [hzero hx] at h3 ⊢
      have h4 : (dist S A x : ℝ) ≠ 0 := by
        have h5 : dist S A x ≠ 0 := by omega
        exact_mod_cast h5
      simp [h4]
    · rfl

/-- The Higson fibre of a P-point with respect to a countable group is its orbit closure. -/
theorem fibre_eq_closure {p : BetaNatRemainder} (hp : SetTheory.IsPPointUltrafilter p.val)
    {G : Subgroup (Equiv.Perm ℕ)} (hG : (G : Set (Equiv.Perm ℕ)).Countable) {K : Type}
    [TopologicalSpace K] {q : BetaNatRemainder → K}
    (hq : IsHigsonCoronaMap (permGroupCoarse G) K q) :
    {u : BetaNatRemainder | q u = q p} =
      closure {u : BetaNatRemainder | ∃ g ∈ G, u.val = p.val.map (g : ℕ → ℕ)} := by
  obtain ⟨-, hT2, hqc, -, hiff⟩ := hq
  refine Subset.antisymm (fun u hu ↦ ?_) (closure_minimal ?_ (isClosed_singleton.preimage hqc))
  · by_contra hcl
    obtain ⟨B, hBu, hB⟩ := RemainderStars.exists_star_subset isClosed_closure.isOpen_compl hcl
    have hB' (g) (hg : g ∈ G) : {x | g x ∉ B} ∈ p.val := by
      by_contra hcon
      have h1 : {x | g x ∈ B} ∈ p.val := by
        have h2 := Ultrafilter.compl_mem_iff_notMem.2 hcon
        exact mem_of_superset h2 fun x hx ↦ not_not.1 hx
      have hfree : SetTheory.IsFreeUltrafilter (p.val.map (g : ℕ → ℕ)) :=
        (map_mono p.property).trans g.injective.tendsto_cofinite
      exact hB (show (⟨_, hfree⟩ : BetaNatRemainder) ∈ RemainderStars.star B from h1)
        (subset_closure ⟨g, hg, rfl⟩)
    obtain ⟨e, he⟩ := hG.exists_eq_range ⟨1, G.one_mem⟩
    have heG (n) : e n ∈ G :=
      (he.symm ▸ mem_range_self n : e n ∈ (G : Set (Equiv.Perm ℕ)))
    obtain ⟨A, hA, hAfin⟩ := RemainderPoints.exists_almost_subset hp
      (fun n ↦ {x | e n x ∉ B}) fun n ↦ hB' _ (heG n)
    have hA' : A ∩ Bᶜ ∈ p.val := inter_mem hA (hB' 1 G.one_mem)
    obtain ⟨f, hf, hfA, hfB⟩ := exists_separator hG (A := A ∩ Bᶜ) (B := B)
      (disjoint_left.2 fun x hx hxB ↦ hx.2 hxB) fun g hg ↦ by
        obtain ⟨n, rfl⟩ : g ∈ range e := he ▸ (hg : g ∈ (G : Set (Equiv.Perm ℕ)))
        exact (hAfin n).subset fun x hx ↦ ⟨hx.1.1, fun h ↦ h hx.2⟩
    have h0 : Tendsto f (p.val : Filter ℕ) (𝓝 0) :=
      tendsto_const_nhds.congr' (mem_of_superset hA' fun x hx ↦ (hfA x hx).symm)
    have h1 : Tendsto f (u.val : Filter ℕ) (𝓝 1) :=
      tendsto_const_nhds.congr' (mem_of_superset hBu fun x hx ↦ (hfB x hx).symm)
    exact one_ne_zero ((hiff u p).1 hu f hf 1 0 h1 h0)
  · rintro u ⟨g, hg, hu⟩
    refine (hiff u p).2 fun f hf r₁ r₂ h₁ h₂ ↦ ?_
    rw [hu] at h₁
    have h3 : Tendsto (fun x ↦ f x - f (g x)) (p.val : Filter ℕ) (𝓝 (r₂ - r₁)) :=
      h₂.sub (tendsto_map'_iff.1 h₁)
    have h4 : Tendsto (fun x ↦ f x - f (g x)) (p.val : Filter ℕ) (𝓝 0) := by
      refine Metric.tendsto_nhds.2 fun ε hε ↦ ?_
      obtain ⟨F, hF⟩ := hf.2 ε hε {x | x.1 = x.2 ∨ g x.1 = x.2}
        ⟨{⟨g, hg⟩}, fun x hx ↦ hx.imp_right fun h ↦ ⟨_, Finset.mem_singleton_self _, h⟩⟩
      have h5 : {x | x ∉ F} ∈ p.val := p.property (by
        rw [mem_cofinite]
        exact F.finite_toSet.subset fun x hx ↦ not_not.1 hx)
      refine mem_of_superset h5 fun x hx ↦ ?_
      change Dist.dist (f x - f (g x)) 0 < ε
      rw [Real.dist_0_eq_abs]
      exact hF x hx x (g x) (Or.inl rfl) (Or.inr rfl)
    exact (sub_eq_zero.1 (tendsto_nhds_unique h3 h4)).symm

/-- **Problem 5.12 of Banakh and Protasov**, the positive half: under the continuum hypothesis there
is a free ultrafilter whose Higson fibres are orbit closures. -/
theorem op3006_of_ch (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    BanakhProtasovExistsOrbitClosureFiberUltrafilterZfc := by
  obtain ⟨U, hU⟩ := SetTheory.existsPPointUltrafilter_of_ch hCH
  exact ⟨⟨U, hU.1⟩, fun G K _ q hG hq ↦ fibre_eq_closure hU hG hq⟩

end TopologyByExample.OpenProblems.Resolved.OrbitFibre

end
