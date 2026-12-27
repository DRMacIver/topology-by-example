/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ClassNorm
public import Mathlib.Topology.Algebra.Group.Basic
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.Metrizable.Basic

/-!
# Norms on regular paratopological groups

The topology of every regular second countable abelian group with continuous addition is given by a
norm with values in the continuous functions on the one-point compactification of `ℕ`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.ClassNorm

section Chain

variable {G : Type*} [AddCommGroup G]

/-- The cost of a list of steps. -/
noncomputable def cost (l : List (ℕ × G)) : ℝ := (l.map fun p ↦ (1 / 2 : ℝ) ^ p.1).sum

/-- The sum of a list of steps. -/
def total (l : List (ℕ × G)) : G := (l.map Prod.snd).sum

omit [AddCommGroup G] in
theorem cost_cons (p : ℕ × G) (l : List (ℕ × G)) : cost (p :: l) = (1 / 2) ^ p.1 + cost l := by
  simp [cost]

omit [AddCommGroup G] in
theorem cost_append (l l' : List (ℕ × G)) : cost (l ++ l') = cost l + cost l' := by simp [cost]

theorem total_append (l l' : List (ℕ × G)) : total (l ++ l') = total l + total l' := by
  simp [total]

omit [AddCommGroup G] in
theorem cost_nonneg (l : List (ℕ × G)) : 0 ≤ cost l :=
  List.sum_nonneg fun x hx ↦ by
    obtain ⟨p, -, rfl⟩ := List.mem_map.1 hx
    positivity

omit [AddCommGroup G] in
theorem exists_split (l : List (ℕ × G)) (hl : l ≠ []) (s : ℝ) (hs : 0 ≤ s) (hsl : s ≤ cost l) :
    ∃ l₁ p l₂, l = l₁ ++ p :: l₂ ∧ cost l₁ ≤ s ∧ cost l₂ ≤ cost l - s := by
  induction l generalizing s with
  | nil => exact (hl rfl).elim
  | cons p t ih =>
    rw [cost_cons] at hsl
    rcases le_or_gt s ((1 / 2) ^ p.1) with h | h
    · refine ⟨[], p, t, rfl, by simpa [cost] using hs, ?_⟩
      rw [cost_cons]
      linarith
    · have ht : t ≠ [] := by
        rintro rfl
        simp only [cost, List.map_nil, List.sum_nil] at hsl
        linarith
      obtain ⟨l₁, q, l₂, rfl, h1, h2⟩ := ih ht (s - (1 / 2) ^ p.1) (by linarith) (by linarith)
      refine ⟨p :: l₁, q, l₂, rfl, ?_, ?_⟩
      · rw [cost_cons]
        linarith
      · rw [cost_cons]
        linarith

variable {P : ℕ → Set G}

/-- The steps are in the sets of the sequence. -/
def Valid (P : ℕ → Set G) (l : List (ℕ × G)) : Prop := ∀ p ∈ l, p.2 ∈ P p.1

theorem total_mem (h0 : ∀ n, 0 ∈ P n)
    (hP : ∀ n, ∀ x ∈ P (n + 1), ∀ y ∈ P (n + 1), ∀ z ∈ P (n + 1), x + y + z ∈ P n) (k : ℕ) :
    ∀ l : List (ℕ × G), l.length ≤ k → Valid P l → ∀ n, cost l < (1 / 2) ^ n → total l ∈ P n := by
  have hanti : Antitone P := antitone_nat_of_succ_le fun n x hx ↦ by
    simpa using hP n x hx 0 (h0 _) 0 (h0 _)
  induction k with
  | zero =>
    intro l hl _ n _
    rw [List.length_eq_zero_iff.1 (Nat.le_zero.1 hl)]
    exact h0 n
  | succ k ih =>
    intro l hl hv n hn
    by_cases hl0 : l = []
    · rw [hl0]
      exact h0 n
    have hc := cost_nonneg l
    obtain ⟨l₁, p, l₂, rfl, h1, h2⟩ := exists_split l hl0 (cost l / 2) (by linarith) (by linarith)
    have hc1 := cost_nonneg l₁
    have hc2 := cost_nonneg l₂
    have hpow : (1 / 2 : ℝ) ^ (n + 1) = (1 / 2) ^ n / 2 := by ring
    rw [List.length_append, List.length_cons] at hl
    have hp : (1 / 2 : ℝ) ^ p.1 < (1 / 2) ^ n := by
      rw [cost_append, cost_cons] at hn
      linarith
    have hp' : n + 1 ≤ p.1 := (pow_lt_pow_iff_right_of_lt_one₀ (by norm_num) (by norm_num)).1 hp
    have e : total (l₁ ++ p :: l₂) = total l₁ + p.2 + total l₂ := by
      simp [total, add_assoc]
    rw [e]
    refine hP n _ (ih l₁ (by omega) (fun q hq ↦ hv q (by simp [hq])) _ (by linarith)) _
      (hanti hp' (hv p (by simp))) _
      (ih l₂ (by omega) (fun q hq ↦ hv q (by simp [hq])) _ (by linarith))

/-- A quasi-norm from a sequence of neighbourhoods. -/
theorem exists_quasinorm (h0 : ∀ n, 0 ∈ P n) (huniv : P 0 = univ)
    (hP : ∀ n, ∀ x ∈ P (n + 1), ∀ y ∈ P (n + 1), ∀ z ∈ P (n + 1), x + y + z ∈ P n) :
    ∃ N : G → ℝ, (∀ x, 0 ≤ N x) ∧ (∀ x, N x ≤ 1) ∧ N 0 = 0 ∧ (∀ x y, N (x + y) ≤ N x + N y) ∧
      (∀ n x, N x < (1 / 2) ^ n → x ∈ P n) ∧ ∀ n, ∀ x ∈ P n, N x ≤ (1 / 2) ^ n := by
  let C (x : G) : Set ℝ := {c | ∃ l, Valid P l ∧ total l = x ∧ cost l = c}
  have hb (x : G) : BddBelow (C x) := ⟨0, by rintro _ ⟨l, -, -, rfl⟩; exact cost_nonneg l⟩
  have hmem (n : ℕ) (x : G) (hx : x ∈ P n) : (1 / 2 : ℝ) ^ n ∈ C x :=
    ⟨[(n, x)], by simpa [Valid] using hx, by simp [total], by simp [cost]⟩
  have hne (x : G) : (C x).Nonempty := ⟨_, hmem 0 x (huniv ▸ mem_univ x)⟩
  have hpos (x : G) : 0 ≤ sInf (C x) :=
    le_csInf (hne x) (by rintro _ ⟨l, -, -, rfl⟩; exact cost_nonneg l)
  refine ⟨fun x ↦ sInf (C x), hpos, fun x ↦ ?_, ?_, fun x y ↦ ?_, fun n x hx ↦ ?_,
    fun n x hx ↦ csInf_le (hb x) (hmem n x hx)⟩
  · simpa using csInf_le (hb x) (hmem 0 x (huniv ▸ mem_univ x))
  · exact le_antisymm (csInf_le (hb 0) ⟨[], by simp [Valid], by simp [total], by simp [cost]⟩)
      (hpos 0)
  · refine le_of_forall_pos_lt_add fun ε hε ↦ ?_
    obtain ⟨_, ⟨l, hl, hlx, rfl⟩, h1⟩ := exists_lt_of_csInf_lt (hne x)
      (lt_add_of_pos_right (sInf (C x)) (half_pos hε))
    obtain ⟨_, ⟨l', hl', hly, rfl⟩, h2⟩ := exists_lt_of_csInf_lt (hne y)
      (lt_add_of_pos_right (sInf (C y)) (half_pos hε))
    refine (csInf_le (hb _) ⟨l ++ l', fun p hp ↦ ?_, by rw [total_append, hlx, hly],
      cost_append l l'⟩).trans_lt (by linarith)
    exact (List.mem_append.1 hp).elim (hl p) (hl' p)
  · obtain ⟨_, ⟨l, hl, rfl, rfl⟩, h1⟩ := exists_lt_of_csInf_lt (hne x) hx
    exact total_mem h0 hP _ l le_rfl hl n h1

end Chain

theorem dense_range_natCast : Dense (range ((↑) : ℕ → ℕ∞)) := by
  intro t
  induction t with
  | top =>
    exact mem_closure_of_tendsto ENat.tendsto_natCast_nhds_top (Eventually.of_forall mem_range_self)
  | coe k => exact subset_closure (mem_range_self k)

/-- A bounded monotone sequence as a continuous function on the one-point compactification. -/
theorem exists_continuousMap (a : ℕ → ℝ) (ha : Monotone a) (hb : BddAbove (range a)) :
    ∃ f : C(ℕ∞, ℝ), (∀ k : ℕ, f k = a k) ∧ f ⊤ = ⨆ k, a k := by
  let f : ℕ∞ → ℝ := fun t ↦ t.recTopCoe (⨆ k, a k) a
  have hk (k : ℕ) : f k = a k := rfl
  have ht : f ⊤ = ⨆ k, a k := rfl
  refine ⟨⟨f, continuous_iff_continuousAt.2 fun t ↦ ?_⟩, hk, ht⟩
  induction t with
  | top =>
    refine tendsto_order.2 ⟨fun c hc ↦ ?_, fun c hc ↦ .of_forall fun t ↦ ?_⟩
    · obtain ⟨k, hk'⟩ := exists_lt_of_lt_ciSup (ht ▸ hc)
      filter_upwards [Ioi_mem_nhds (ENat.natCast_lt_top k)] with t htk
      induction t with
      | top => exact hc
      | coe m => exact hk'.trans_le (ha (by exact_mod_cast (mem_Ioi.1 htk).le))
    · refine lt_of_le_of_lt ?_ hc
      induction t with
      | top => exact le_rfl
      | coe m => exact le_ciSup hb m
  | coe k =>
    rw [ContinuousAt, ENat.nhds_natCast]
    exact tendsto_pure_nhds _ _

variable {G : Type*} [AddCommGroup G] [TopologicalSpace G]

/-- Every regular second countable topology with continuous addition is given by a norm. -/
theorem exists_norm [ContinuousAdd G] [RegularSpace G] [SecondCountableTopology G] :
    ∃ ν : G → C(ℕ∞, ℝ), IsNorm ν ∧
      ((𝓝 (0 : G)).HasBasis (fun r : ℝ ↦ 0 < r) fun r ↦ {x | ν x ⊤ < r}) := by
  obtain ⟨V, hV⟩ := (𝓝 (0 : G)).exists_antitone_basis
  have hstep (Q : Set G) (hQ : Q ∈ 𝓝 0) (n : ℕ) : ∃ Q' ∈ 𝓝 (0 : G), Q' ⊆ V n ∧
      ∀ x ∈ Q', ∀ y ∈ Q', ∀ z ∈ Q', x + y + z ∈ Q := by
    obtain ⟨W, hW, hWQ⟩ := exists_nhds_zero_half hQ
    obtain ⟨W', hW', hWW⟩ := exists_nhds_zero_half hW
    refine ⟨W ∩ W' ∩ V n, inter_mem (inter_mem hW hW') (hV.toHasBasis.mem_of_mem
      trivial),
      inter_subset_right,
      fun x hx y hy z hz ↦ hWQ _ (hWW x hx.1.2 y hy.1.2) z hz.1.1⟩
  choose! Q hQ hQV hQQ using hstep
  let P : ℕ → Set G := fun n ↦ Nat.rec univ (fun n R ↦ Q R n) n
  have hPn (n : ℕ) : P n ∈ 𝓝 (0 : G) := by
    induction n with
    | zero => exact univ_mem
    | succ n ih => exact hQ _ ih n
  have hPV (n : ℕ) : P (n + 1) ⊆ V n := hQV _ (hPn n) n
  obtain ⟨N, hN0, hN1, hNz, hNadd, hNP, hPN⟩ := exists_quasinorm (P := P)
    (fun n ↦ mem_of_mem_nhds (hPn n)) rfl fun n ↦ hQQ _ (hPn n) n
  let g (k : ℕ) (x a : G) : ℝ := N (x + a) + 2 ^ k * N a
  have hg0 (k x a) : 0 ≤ g k x a := add_nonneg (hN0 _) (mul_nonneg (by positivity) (hN0 _))
  have hbdd (k x) : BddBelow (range (g k x)) := ⟨0, by rintro _ ⟨a, rfl⟩; exact hg0 k x a⟩
  let M (k : ℕ) (x : G) : ℝ := ⨅ a, g k x a
  have hM0 (k x) : 0 ≤ M k x := le_ciInf (hg0 k x)
  have hMle (k x a) : M k x ≤ g k x a := ciInf_le (hbdd k x) a
  have hMN (k x) : M k x ≤ N x := (hMle k x 0).trans (by simp [g, hNz])
  have hmono (x : G) : Monotone fun k ↦ M k x := fun j k hjk ↦
    le_ciInf fun a ↦ (hMle j x a).trans (by
      have : (2 : ℝ) ^ j ≤ 2 ^ k := pow_le_pow_right₀ one_le_two hjk
      exact add_le_add_right (mul_le_mul_of_nonneg_right this (hN0 a)) _)
  have hbd (x : G) : BddAbove (range fun k ↦ M k x) :=
    ⟨1, by rintro _ ⟨k, rfl⟩; exact (hMN k x).trans (hN1 x)⟩
  choose ν hνk hνt using fun x ↦ exists_continuousMap _ (hmono x) (hbd x)
  have hlex (k : ℕ) (x : G) (ε : ℝ) (hε : 0 < ε) : ∃ a, g k x a < M k x + ε :=
    exists_lt_of_ciInf_lt (lt_add_of_pos_right _ hε)
  have hext {p : ℝ → ℝ → ℝ → Prop} (hp : IsClosed {z : ℝ × ℝ × ℝ | p z.1 z.2.1 z.2.2}) (x y z : G)
      (h : ∀ k, p (M k x) (M k y) (M k z)) (t : ℕ∞) : p (ν x t) (ν y t) (ν z t) := by
    refine dense_range_natCast.induction (P := fun t ↦ p (ν x t) (ν y t) (ν z t)) ?_ ?_ t
    · rintro _ ⟨k, rfl⟩
      rw [hνk, hνk, hνk]
      exact h k
    · exact hp.preimage ((ν x).continuous.prodMk ((ν y).continuous.prodMk (ν z).continuous))
  have hνN (x) : ν x ⊤ ≤ N x := by
    rw [hνt]
    exact ciSup_le fun k ↦ hMN k x
  have hν : IsNorm ν := by
    refine ⟨fun x t ↦ ?_, fun x t ↦ ?_, ?_, fun x y t ↦ ?_, fun x k ↦ ?_, fun x t ↦ ?_⟩
    · exact hext (p := fun a _ _ ↦ 0 ≤ a) (isClosed_le continuous_const continuous_fst) x x x
        (fun k ↦ hM0 k x) t
    · exact hext (p := fun a _ _ ↦ a ≤ 1) (isClosed_le continuous_fst continuous_const) x x x
        (fun k ↦ (hMN k x).trans (hN1 x)) t
    · ext t
      exact hext (p := fun a _ _ ↦ a = 0) (isClosed_eq continuous_fst continuous_const) 0 0 0
        (fun k ↦ le_antisymm ((hMN k 0).trans hNz.le) (hM0 k 0)) t
    · refine hext (p := fun a b c ↦ a ≤ b + c) (isClosed_le continuous_fst
        (continuous_snd.fst.add continuous_snd.snd)) (x + y) x y (fun k ↦ ?_) t
      refine le_of_forall_pos_lt_add fun ε hε ↦ ?_
      obtain ⟨a, ha⟩ := hlex k x (ε / 2) (half_pos hε)
      obtain ⟨b, hb⟩ := hlex k y (ε / 2) (half_pos hε)
      refine (hMle k (x + y) (a + b)).trans_lt ?_
      have h1 := hNadd (x + a) (y + b)
      have h2 := mul_le_mul_of_nonneg_left (hNadd a b) (show (0 : ℝ) ≤ 2 ^ k by positivity)
      rw [show x + a + (y + b) = x + y + (a + b) by abel] at h1
      simp only [g] at ha hb ⊢
      linarith
    · rw [hνk, hνk]
      have h2 : (1 : ℝ) ≤ 2 ^ k := one_le_pow₀ one_le_two
      have h2' : (0 : ℝ) < 2 ^ k := by positivity
      rw [← div_le_iff₀' h2']
      refine le_ciInf fun a ↦ ?_
      rw [div_le_iff₀' h2']
      refine (hMle k (-x) (x + a)).trans ?_
      simp only [g, neg_add_cancel_left]
      have h3 := mul_le_mul_of_nonneg_right (one_le_mul_of_one_le_of_one_le h2 h2) (hN0 a)
      linarith
    · induction t with
      | top => exact le_rfl
      | coe k =>
        rw [hνk, hνt]
        exact le_ciSup (hbd x) k
  refine ⟨ν, hν, ⟨fun U ↦ ⟨fun hU ↦ ?_, fun ⟨r, hr, h⟩ ↦ ?_⟩⟩⟩
  · obtain ⟨C, hC, hCc, hCU⟩ := exists_mem_nhds_isClosed_subset hU
    obtain ⟨m, -, hm⟩ := hV.toHasBasis.mem_iff.1 hC
    refine ⟨(1 / 2) ^ (m + 1), by positivity, fun x hx ↦ hCU ?_⟩
    have h1 (k : ℕ) : ∃ a, N (x + a) + 2 ^ k * N a < (1 / 2) ^ (m + 1) :=
      exists_lt_of_ciInf_lt (((le_ciSup (hbd x) k).trans (hνt x).ge).trans_lt hx)
    choose a ha using h1
    have h2 (k : ℕ) : x + a k ∈ C := by
      refine hm (hPV m (hNP _ _ (lt_of_le_of_lt ?_ (ha k))))
      exact le_add_of_nonneg_right (mul_nonneg (by positivity) (hN0 _))
    have h3 (k : ℕ) : a k ∈ P k := by
      refine hNP _ _ ?_
      have h4 : 2 ^ k * N (a k) < 1 := by
        have := ha k
        have h5 : (1 / 2 : ℝ) ^ (m + 1) ≤ 1 := pow_le_one₀ (by norm_num) (by norm_num)
        linarith [hN0 (x + a k)]
      rw [one_div, inv_pow, ← one_div, lt_div_iff₀' (by positivity)]
      exact h4
    have h4 : Tendsto (fun k ↦ x + a (k + 1)) atTop (𝓝 (x + 0)) :=
      tendsto_const_nhds.add (hV.tendsto fun k ↦ hPV k (h3 (k + 1)))
    rw [add_zero] at h4
    exact hCc.mem_of_tendsto h4 (.of_forall fun k ↦ h2 _)
  · obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one hr (one_half_lt_one (α := ℝ))
    exact mem_of_superset (hPn n) fun x hx ↦ h ((hνN x).trans_lt ((hPN n x hx).trans_lt hn))

/-- There is a sequence that is dense for the symmetric length. -/
theorem IsNorm.exists_seq [ContinuousAdd G] [SecondCountableTopology G] {ν : G → C(ℕ∞, ℝ)}
    (h : (𝓝 (0 : G)).HasBasis (fun r : ℝ ↦ 0 < r) fun r ↦ {x | ν x ⊤ < r}) :
    ∃ x : ℕ → G, ∀ y, ∀ r > 0, ∃ k, len ν (y - x k) < r := by
  let φ : G → G × G := fun x ↦ (x, -x)
  have hs : @SeparableSpace G (.induced φ inferInstance) :=
    @SecondCountableTopology.to_separableSpace G (.induced φ inferInstance)
      (secondCountableTopology_induced G (G × G) φ)
  obtain ⟨x, hx⟩ := @exists_dense_seq G (.induced φ inferInstance) hs _
  refine ⟨x, fun y r hr ↦ ?_⟩
  have h1 (z : G) : {w | ν (w - z) ⊤ < r} ∈ 𝓝 z := by
    have h2 : Tendsto (fun w ↦ w - z) (𝓝 z) (𝓝 0) := by
      simpa [sub_eq_add_neg] using (continuous_add_const (-z)).tendsto z
    exact h2 (h.mem_of_mem hr)
  have h3 : φ ⁻¹' ({w | ν (w - y) ⊤ < r} ×ˢ {w | ν (w - -y) ⊤ < r}) ∈
      @nhds G (.induced φ inferInstance) y := by
    rw [nhds_induced]
    exact preimage_mem_comap (prod_mem_nhds (h1 y) (h1 (-y)))
  obtain ⟨_, hk, k, rfl⟩ := @mem_closure_iff_nhds G (.induced φ inferInstance) _ _ |>.1 (hx y) _ h3
  refine ⟨k, max_lt ?_ ?_⟩
  · have := hk.2
    rwa [mem_ofPred_eq, show -x k - -y = y - x k by abel] at this
  · rw [neg_sub]
    exact hk.1

end TopologyByExample.OpenProblems.Resolved.ClassNorm
