/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Centers.Passage
public import MLC.Centers.RayDynamics

@[expose] public section

/-! # Centers, Pairs

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

section
open Set Filter Topology Metric Complex MeasureTheory
open scoped Real ENNReal NNReal unitInterval

namespace MLC.Centers
open MLC.Delay MLC.FinOrb

/-! ## Pairs and their lengths at a center (Definition 9.1) -/

/-- `(i, φ, ϑ)` is a **pair** (Definition 9.1): `φ ≠ 0` (modulo 1) is periodic under doubling, and the internal ray of angle `φ` in `D_i`
and the external ray of angle `ϑ` land at the same point; the internal ray lands at `B_i(e^{2πiφ})`. -/
structure IsPair (Y : ℂ → ℂ → ℂ) (c : ℂ) (n : ℕ) (B : ℕ → ℂ → ℂ) (i : ℕ) (φ ϑ : ℝ) : Prop where
  lt : i < n
  ne : ∀ m : ℤ, φ ≠ m
  per : ∃ l : ℕ, 0 < l ∧ ∃ m : ℤ, 2 ^ l * φ - φ = m
  land : Lands Y c ϑ (B i (uc φ))

/-- **the pair `(i, φ, ϑ)` has length at most `K` at depth `d`**, `l(d) ≤ K` (Definition 9.1): `l(d)` is the infimum of the hyperbolic
lengths in `X = ℂ \ W` of the admissible paths that are homotopic in `X`, with fixed endpoints, to the path `bf` of the pair (the internal ray
from internal modulus `1/2`, then the external ray to depth `d`). The paths are locally Lipschitz, which does not change the infimum. -/
def LenLE (Y : ℂ → ℂ → ℂ) (c : ℂ) (n : ℕ) (B : ℕ → ℂ → ℂ) (i : ℕ) (φ ϑ d K : ℝ) : Prop :=
  ∀ K' > K, ∃ (x y : ℂ) (β : Path x y), (∀ t, β t = bf Y c ϑ d (B i) (uc φ) t) ∧
    ShortA (Sys.marks n B)ᶜ (Adm c n B) (Cusp.lam (Sys.marks n B)ᶜ) β K'

lemma LenLE.mono {Y : ℂ → ℂ → ℂ} {c : ℂ} {n : ℕ} {B : ℕ → ℂ → ℂ} {i : ℕ} {φ ϑ d K K' : ℝ} (h : LenLE Y c n B i φ ϑ d K) (hK : K ≤ K') :
    LenLE Y c n B i φ ϑ d K' := fun K'' h' => h K'' (hK.trans_lt h')

/-- at the center `c` every pair has length at most `K` at depth `d` -/
def Bound (Y : ℂ → ℂ → ℂ) (c : ℂ) (n : ℕ) (d K : ℝ) : Prop := ∀ B, Coord c n B → ∀ i φ ϑ, IsPair Y c n B i φ ϑ → LenLE Y c n B i φ ϑ d K

lemma Bound.mono {Y : ℂ → ℂ → ℂ} {c : ℂ} {n : ℕ} {d K K' : ℝ} (h : Bound Y c n d K) (hK : K ≤ K') : Bound Y c n d K' :=
  fun B hc i φ ϑ hp => (h B hc i φ ϑ hp).mono hK

/-- the number of steps `j` of Lemma 10.1 from phase `i` to phase `0` -/
def js (n i : ℕ) : ℕ := if i = 0 then 0 else n - i

/-! ## The forward steps -/

variable {Y : ℂ → ℂ → ℂ} {c : ℂ} {n : ℕ} {B : ℕ → ℂ → ℂ}

/-- `f` on the path of a pair, away from the step of degree two -/
lemma f_bf (hY : Ext Y) (h0 : Gr c 0 = 0) (hB : Coord c n B) {i : ℕ} (hi : i < n) (hi0 : i ≠ 0) (ϑ d : ℝ) {u : ℂ} (hu : ‖u‖ = 1) (t : I) :
    f c (bf Y c ϑ d (B i) u t) = bf Y c (2 * ϑ) (d - 1) (B ((i + 1) % n)) u t := by
  have hd : ∀ b ∈ closedBall (0 : ℂ) 1, f c (B i b) = B ((i + 1) % n) b := fun b hb => by rw [hB.dyn i hi b hb, ite_eq_right hi0]
  rw [bf, bf]
  split_ifs with ht
  · exact hd _ (rd_mem (by norm_num) (by norm_num) hu ⟨2 * t, by linarith [t.2.1], by linarith⟩)
  · rw [rfun, rfun]
    split_ifs with ht'
    · exact hd _ (mem_closedBall_zero_iff.2 hu.le)
    · rw [f_ray hY h0]; congr 1; ring

lemma c_mem_marks (hB : Coord c n B) (hc : IsCycle c n 0 0) : c ∈ Sys.marks n B := by
  have hn := hc.pos
  refine ⟨1 % n, Nat.mod_lt _ hn, ?_⟩
  rw [hB.zero _ (Nat.mod_lt _ hn)]
  have h1 : (f c)^[1] 0 = c := by simp [f]
  rcases Nat.lt_or_ge 1 n with h | h
  · rw [Nat.mod_eq_of_lt h, h1]
  · have hn1 : n = 1 := by omega
    subst hn1
    have := hc.fix
    rw [h1] at this
    rw [Nat.mod_self, Function.iterate_zero, id, this]

lemma f_marks (hB : Coord c n B) {z : ℂ} (hz : z ∈ Sys.marks n B) : f c z ∈ Sys.marks n B := by
  obtain ⟨i, hi, rfl⟩ := hz
  have hn : 0 < n := by omega
  refine ⟨(i + 1) % n, Nat.mod_lt _ hn, ?_⟩
  rw [hB.dyn i hi 0 (by simp)]
  split_ifs <;> simp

lemma f_adm (hB : Coord c n B) {z : ℂ} (hz : f c z ∈ Adm c n B) : z ∈ Adm c n B := by
  obtain ⟨h1, h2⟩ := hz
  refine ⟨?_, fun i hi b hb he => ?_⟩
  · rw [Gr_f] at h1; linarith [Gr_nonneg c z]
  · have hn : 0 < n := by omega
    have h3 := hB.dyn i hi b (mem_closedBall_zero_iff.2 (by linarith))
    rw [he] at h3
    refine h2 _ (Nat.mod_lt _ hn) _ ?_ h3.symm
    split_ifs
    · rw [norm_pow]; nlinarith [norm_nonneg b]
    · exact hb

/-- "A bound for the image at depth `d'` pulls back unchanged to the pair at depth `d`": one step -/
lemma LenLE.step (hY : Ext Y) (h0 : Gr c 0 = 0) (hc : IsCycle c n 0 0) (hB : Coord c n B) {i : ℕ} (hi : i < n) (hi0 : i ≠ 0) {φ ϑ d K : ℝ}
    (hl : Lands Y c ϑ (B i (uc φ))) (h : LenLE Y c n B ((i + 1) % n) φ (2 * ϑ) (d - 1) K) : LenLE Y c n B i φ ϑ d K := by
  intro K' hK'
  obtain ⟨x', y', β', h1, h2⟩ := h K' hK'
  let β : Path (B i ((1 / 2 : ℝ) * uc φ)) (ray Y c ϑ d) := ((hB.chart i hi).rad (q := 1 / 2) (by norm_num) (by norm_num) (norm_uc φ)).trans (rpath hY h0 hl d)
  have hβ : ∀ t, β t = bf Y c ϑ d (B i) (uc φ) t := fun t => by
    change ((((hB.chart i hi).rad (q := 1 / 2) (by norm_num) (by norm_num) (norm_uc φ)).trans (rpath hY h0 hl d) : Path _ _) : I → ℂ) t = _
    rw [Path.trans_apply, bf]; split_ifs <;> rfl
  refine ⟨_, _, β, hβ, ?_⟩
  exact pull_step (marks_finite n B).isClosed.isOpen_compl (fun h => h (c_mem_marks hB hc)) (fun w hw h => hw (f_marks hB h)) (fun w hw => f_adm hB hw)
    (fun t => by rw [h1, hβ, f_bf hY h0 hB hi hi0 ϑ d (norm_uc φ)]) h2

/-- **the reduction to the basin of `0`** (Section 10.1): `f^j` takes the pair `(i, φ, ϑ)` to the pair `(0, φ, 2^j ϑ)`, and a bound for the image at
depth `d - j` pulls back unchanged -/
lemma to_zero (hY : Ext Y) (h0 : Gr c 0 = 0) (hc : IsCycle c n 0 0) (hB : Coord c n B) : ∀ (j i : ℕ) (φ ϑ : ℝ), i < n → j = js n i →
    IsPair Y c n B i φ ϑ → IsPair Y c n B 0 φ (2 ^ j * ϑ) ∧ ∀ d K, LenLE Y c n B 0 φ (2 ^ j * ϑ) (d - j) K → LenLE Y c n B i φ ϑ d K := by
  intro j
  induction j with
  | zero =>
    intro i φ ϑ hi hj hp
    have : i = 0 := by unfold js at hj; split_ifs at hj <;> omega
    subst this
    rw [pow_zero, one_mul]
    exact ⟨hp, fun d K h => by simpa using h⟩
  | succ j ih =>
    intro i φ ϑ hi hj hp
    have hi0 : i ≠ 0 := by rintro rfl; simp [js] at hj
    rw [js, ite_eq_right hi0] at hj
    have hm : (i + 1) % n < n := Nat.mod_lt _ (by omega)
    have hj' : j = js n ((i + 1) % n) := by
      rcases Nat.lt_or_ge (i + 1) n with h | h
      · rw [Nat.mod_eq_of_lt h, js, ite_eq_right (by omega)]; omega
      · have : i + 1 = n := by omega
        rw [this, Nat.mod_self, js, ite_eq_left rfl]; omega
    have hl := hp.land.f hY h0
    rw [hB.dyn i hi _ (mem_closedBall_zero_iff.2 (norm_uc φ).le), ite_eq_right hi0] at hl
    obtain ⟨h1, h2⟩ := ih _ φ (2 * ϑ) hm hj' ⟨hm, hp.ne, hp.per, hl⟩
    have e : (2 : ℝ) ^ j * (2 * ϑ) = 2 ^ (j + 1) * ϑ := by rw [pow_succ]; ring
    rw [e] at h1 h2
    refine ⟨h1, fun d K h => LenLE.step hY h0 hc hB hi hi0 hp.land (h2 (d - 1) K ?_)⟩
    convert h using 1; push_cast; ring

/-! ## Lemma 10.1 -/

/-- **[Jas26b, Section 10.2 with Lemma 10.2 and Lemma 10.3]**, proved below (`L103_of`) from `RaysLand` and `RootFacts`: the external ray of a pair of `H` in the basin of `0` can be followed from the center of
`H⁻` through the root to the center of `H`; see the structure `Follow` for the list of facts. -/
def L103 (κ C₁ : ℝ) : Prop := ∀ (Y : ℂ → ℂ → ℂ), Ext Y → ∀ (p : ℕ) (ψp ψ : ℂ → ℂ) (nm k : ℕ), Chain κ C₁ p ψp nm → Sat κ C₁ ψp ψ nm k → k ≤ p →
  ∀ ξ : ℂ, IsPrimitiveRoot ξ k → ψ 1 = ψp ξ → ∀ ap Bp a B, Charts ψp nm ap Bp → Charts ψ (k * nm) a B → ∀ B₁, Coord (ψ 0) (k * nm) B₁ →
  ∀ φ ϑ, IsPair Y (ψ 0) (k * nm) B₁ 0 φ ϑ → ∃ x Φ₀ vs, Follow Y ψp ψ nm k ξ Bp B ϑ x Φ₀ vs

/-- **[Jas26b, Lemma 10.1(a)]** for one component `H` (chart `ψ`, period `k nm`) and its parent `H⁻` (chart `ψp`, period `nm`) -/
def L101a (Y : ℂ → ℂ → ℂ) (ψp ψ : ℂ → ℂ) (nm k : ℕ) : Prop := ∀ B B', Coord (ψ 0) (k * nm) B → Coord (ψp 0) nm B' →
  ∀ i φ ϑ, IsPair Y (ψ 0) (k * nm) B i φ ϑ → ∃ φ', IsPair Y (ψp 0) nm B' 0 φ' (2 ^ js (k * nm) i * ϑ)

/-- **[Jas26b, Lemma 10.1(b)]** for one component `H` and its parent `H⁻` -/
def L101b (Y : ℂ → ℂ → ℂ) (C₁₅ : ℝ) (ψp ψ : ℂ → ℂ) (nm k : ℕ) : Prop := ∀ B B', Coord (ψ 0) (k * nm) B → Coord (ψp 0) nm B' →
  ∀ i φ ϑ φ', IsPair Y (ψ 0) (k * nm) B i φ ϑ → IsPair Y (ψp 0) nm B' 0 φ' (2 ^ js (k * nm) i * ϑ) →
    ∀ d K : ℝ, ((k * nm : ℕ) : ℝ) ≤ d → 0 ≤ K → LenLE Y (ψp 0) nm B' 0 φ' (2 ^ js (k * nm) i * ϑ) (d - js (k * nm) i) K →
      LenLE Y (ψ 0) (k * nm) B i φ ϑ d (C₁₅ * (2 + k + d / nm) ^ C₁₅ * Real.exp (C₁₅ * K))

/-- **[Jas26b, Lemma 10.1(c)]** for one component `H` whose parent is the main cardioid -/
def L101c (Y : ℂ → ℂ → ℂ) (C₁₅ : ℝ) (ψ : ℂ → ℂ) (k : ℕ) : Prop := ∀ B, Coord (ψ 0) (k * 1) B →
  ∀ i φ ϑ, IsPair Y (ψ 0) (k * 1) B i φ ϑ → ∀ d : ℝ, ((k * 1 : ℕ) : ℝ) ≤ d →
    LenLE Y (ψ 0) (k * 1) B i φ ϑ d (C₁₅ * (2 + k + d) ^ C₁₅)

/-- **[Jas26b, Lemma 10.1]**: the parts (a), (b), (c) with a constant `C₁₅` for all satellite components in a chain, whatever its length and
its denominators. -/
def Lemma_10_1 (κ C₁ C₁₅ : ℝ) : Prop := ∀ (Y : ℂ → ℂ → ℂ), Ext Y → ∀ (p : ℕ) (ψp ψ : ℂ → ℂ) (nm k : ℕ), Chain κ C₁ p ψp nm → Sat κ C₁ ψp ψ nm k → k ≤ p →
  (1 < nm → L101a Y ψp ψ nm k ∧ L101b Y C₁₅ ψp ψ nm k) ∧ (nm = 1 → L101c Y C₁₅ ψ k)

lemma js_lt {n i : ℕ} (hn : 0 < n) (hi : i < n) : js n i < n := by unfold js; split_ifs <;> omega

lemma exists_uc {u : ℂ} (hu : ‖u‖ = 1) : ∃ φ : ℝ, uc φ = u := by
  refine ⟨arg u / (2 * π), ?_⟩
  have h1 := norm_mul_exp_arg_mul_I u
  rw [hu, ofReal_one, one_mul] at h1
  rw [uc, ← h1]; congr 1
  have := Real.pi_pos.ne'
  rw [h1]; push_cast; field_simp

lemma uc_eq_one {φ : ℝ} {m : ℤ} (h : φ = m) : uc φ = 1 := by
  rw [uc, h, exp_eq_one_iff]; exact ⟨m, by push_cast; ring⟩

lemma uc_pow (φ : ℝ) (e : ℕ) : uc φ ^ e = uc (e * φ) := by
  rw [uc, uc, ← exp_natCast_mul]; congr 1; push_cast; ring

lemma uc_eq {a b : ℝ} (h : uc a = uc b) : ∃ m : ℤ, a - b = m := by
  rw [uc, uc, exp_eq_exp_iff_exists_int] at h
  obtain ⟨m, hm⟩ := h
  refine ⟨m, ?_⟩
  have hp : (2 * π * Complex.I : ℂ) ≠ 0 := by simp [Real.pi_ne_zero]
  have h1 : (2 * π * Complex.I : ℂ) * (a - b - m) = 0 := by linear_combination hm
  have h2 := (mul_eq_zero.1 h1).resolve_left hp
  have h3 : ((a - b - m : ℝ) : ℂ) = 0 := by push_cast; exact h2
  have := ofReal_eq_zero.1 h3
  linarith

/-- the return map at a center: `fⁿ(B_0(b)) = B_0(b²)` -/
lemma center_ret (hB : Coord c n B) (hn : 0 < n) {b : ℂ} (hb : ‖b‖ ≤ 1) (l : ℕ) : (f c)^[l * n] (B 0 b) = B 0 (b ^ 2 ^ l) := by
  have hb2 : ∀ b : ℂ, ‖b‖ ≤ 1 → ‖b ^ 2‖ ≤ 1 := fun b hb => by rw [norm_pow]; exact pow_le_one₀ (norm_nonneg _) hb
  have h1 : ∀ b : ℂ, ‖b‖ ≤ 1 → (f c)^[n] (B 0 b) = B 0 (b ^ 2) := fun b hb => by
    have key : ∀ i < n, (f c)^[i + 1] (B 0 b) = B ((i + 1) % n) (b ^ 2) := by
      intro i
      induction i with
      | zero => intro _; simpa using hB.dyn 0 hn b (mem_closedBall_zero_iff.2 hb)
      | succ i ih =>
        intro hi
        rw [Function.iterate_succ_apply', ih (by omega), Nat.mod_eq_of_lt hi, hB.dyn _ hi _ (mem_closedBall_zero_iff.2 (hb2 b hb)), ite_eq_right (by omega)]
    have := key (n - 1) (by omega)
    rwa [Nat.sub_add_cancel hn, Nat.mod_self] at this
  induction l generalizing b with
  | zero => simp
  | succ l ih => rw [Nat.succ_mul, Function.iterate_add_apply, h1 b hb, ih (hb2 b hb), ← pow_mul, ← pow_succ']

/-- the pair of `H⁻`, from the landing point at `s = -1` -/
lemma Follow.pair {ψp ψ : ℂ → ℂ} {nm k : ℕ} {ξ : ℂ} {Bp B : ℂ → ℕ → ℂ → ℂ} {ϑ : ℝ} {x : ℝ → ℂ} {Φ₀ : ℂ → ℂ} {vs : ℝ}
    (F : Follow Y ψp ψ nm k ξ Bp B ϑ x Φ₀ vs) (hnm : 0 < nm) (hk : 0 < k) {B' : ℕ → ℂ → ℂ} (hB' : Coord (ψp 0) nm B') :
    ∃ φ', IsPair Y (ψp 0) nm B' 0 φ' ϑ := by
  have hm : (-1 : ℝ) ∈ Icc (-1 : ℝ) 1 := by constructor <;> norm_num
  have hcc : cc ψp ψ ξ (-1) = ψp 0 := by
    rw [cc_neg zero_le_one, show rs 1 = 0 by simp [rs], ofReal_zero, zero_mul]
  have h1 := F.bdry _ hm
  obtain ⟨h2, l, hl, h3⟩ := F.per _ hm
  have h4 := F.land _ hm
  rw [hcc] at h1 h2 h3 h4
  obtain ⟨u, hu, hxu⟩ := bdry_coord (hB'.chart 0 hnm) (hB'.img 0 hnm) h1
  obtain ⟨φ, rfl⟩ := exists_uc hu
  rw [hxu] at h2 h3 h4
  have hpow : ∀ e : ℕ, uc φ ^ e ∈ closedBall (0 : ℂ) 1 := fun e => by rw [mem_closedBall_zero_iff, norm_pow, hu, one_pow]
  refine ⟨φ, hnm, fun m hmφ => h2 ?_, ⟨l * k, by positivity, ?_⟩, h4⟩
  · rw [center_ret hB' hnm hu.le, uc_eq_one hmφ, one_pow]
  · rw [← mul_assoc, center_ret hB' hnm hu.le] at h3
    have h5 := (hB'.chart 0 hnm).inj (hpow _) (by simpa using hpow 1) h3
    rw [uc_pow] at h5
    obtain ⟨m, h6⟩ := uc_eq h5
    exact ⟨m, by rw [← h6]; push_cast; ring⟩

lemma chain_pos {κ C₁ : ℝ} {p : ℕ} {ψ : ℂ → ℂ} {n : ℕ} (h : Chain κ C₁ p ψ n) : 0 < n := h.comp.n_pos

lemma chain_one {κ C₁ : ℝ} {p : ℕ} {ψ : ℂ → ℂ} {n : ℕ} (h : Chain κ C₁ p ψ n) (hn : n = 1) : ψ = Chart.cardioid := by
  cases h with
  | cardioid => rfl
  | @sat ψp _ nm k h1 S _ => have := S.lt; omega

lemma chain_touch {κ C₁ : ℝ} {p : ℕ} {ψ : ℂ → ℂ} {n : ℕ} (h : Chain κ C₁ p ψ n) (hn : 1 < n) :
    ∃ i, 0 < i ∧ i < n ∧ (closure (basin (ψ 0) 0) ∩ closure (basin (ψ 0) i)).Nonempty := by
  cases h with
  | cardioid => omega
  | sat _ S _ => exact S.touch

/-- the constant of (10.1) -/
lemma final_const {K₀ A X K N : ℝ} {E : ℕ} (hK₀ : 1 ≤ K₀) (hA : 0 ≤ A) (hX : 1 ≤ X) (hK : 0 ≤ K) (hN0 : 0 ≤ N) (hN : N ≤ 2 * X) {C : ℝ}
    (hC : K₀ * 2 ^ E * (1 + A * Real.exp 2) + E + 2 ≤ C) : K₀ * N ^ E * (1 + A * Real.exp (2 * (K + 1))) ≤ C * X ^ C * Real.exp (C * K) := by
  have h0 : (0 : ℝ) ≤ E := Nat.cast_nonneg _
  have h1 : 0 ≤ K₀ * 2 ^ E * (1 + A * Real.exp 2) := by positivity
  have h2 : (N : ℝ) ^ E ≤ 2 ^ E * X ^ C := by
    calc N ^ E ≤ (2 * X) ^ E := by gcongr
      _ = 2 ^ E * X ^ (E : ℝ) := by rw [mul_pow, Real.rpow_natCast]
      _ ≤ _ := mul_le_mul_of_nonneg_left (Real.rpow_le_rpow_of_exponent_le hX (by linarith)) (by positivity)
  have h3 : 1 + A * Real.exp (2 * (K + 1)) ≤ (1 + A * Real.exp 2) * Real.exp (C * K) := by
    have e1 : Real.exp (2 * (K + 1)) = Real.exp 2 * Real.exp (2 * K) := by rw [← Real.exp_add]; ring_nf
    have e2 : Real.exp (2 * K) ≤ Real.exp (C * K) := Real.exp_le_exp.2 (by nlinarith)
    have e3 : 1 ≤ Real.exp (C * K) := Real.one_le_exp (by nlinarith)
    have e4 : A * Real.exp 2 * Real.exp (2 * K) ≤ A * Real.exp 2 * Real.exp (C * K) := by gcongr
    rw [e1]; nlinarith
  have hXp : 0 ≤ X ^ C := Real.rpow_nonneg (by linarith) _
  calc _ ≤ K₀ * (2 ^ E * X ^ C) * ((1 + A * Real.exp 2) * Real.exp (C * K)) := by gcongr
    _ = (K₀ * 2 ^ E * (1 + A * Real.exp 2)) * X ^ C * Real.exp (C * K) := by ring
    _ ≤ _ := by gcongr; linarith

set_option maxHeartbeats 1000000 in
/-- **Lemma 10.1.** The constant depends only on `κ`, `ε_F` (Lemma 4.1) and the constants of the accepted facts, and not on the component, on the
chain, on `k`, `n`, `n₋`, `p`, or on the pair and the depth. -/
theorem lemma_10_1 (hQ : QSmall) (hM : MotionExt) (hD : QcDisk) (hH : Cusp.HempelBound) (hcc : HasCharts) (hco : CenterCoord)
    {κ C₁ εF : ℝ} (hκ : 0 < κ) (hε0 : 0 < εF) (hεκ : εF ≤ κ) (hε1 : εF ≤ 1 / 2) (h41 : L41 κ εF) (h103 : L103 κ C₁) :
    ∃ C₁₅ : ℝ, 2 ≤ C₁₅ ∧ Lemma_10_1 κ C₁ C₁₅ := by
  obtain ⟨K₀, E, hK₀, hpass⟩ := pass hQ hM hD hκ hε0 hεκ hε1 h41
  have hA0 := A0_pos
  set A : ℝ := A0 + 8 with hA
  have hAp : 0 ≤ A := by linarith
  set C : ℝ := K₀ * 2 ^ E * (1 + A * Real.exp 2) + E + 2 with hC
  have hE0 : (0 : ℝ) ≤ E := Nat.cast_nonneg _
  have hCp : 0 ≤ K₀ * 2 ^ E * (1 + A * Real.exp 2) := by positivity
  refine ⟨C, by linarith, fun Y hY p ψp ψ nm k hch S hkp => ?_⟩
  obtain ⟨ξ, Z, m, W, At⟩ := S.att
  have hk := S.two_le
  have hk0 : (2 : ℝ) ≤ k := by exact_mod_cast hk
  have hnm : 0 < nm := S.lt.1
  have hnm0 : (0 : ℝ) < nm := by exact_mod_cast hnm
  have hn : 0 < k * nm := by positivity
  obtain ⟨ap, Bp, hBp⟩ := hcc κ ψp nm hκ S.par
  obtain ⟨a, Bs, hBs⟩ := hcc κ ψ (k * nm) hκ S.comp
  have hcy := center_cycle S.comp
  have hG : Gr (ψ 0) 0 = 0 := G_zero hε0 h41 S.comp (by simp)
  -- the passage for a pair of phase `i`, given a bound at the center of `H⁻`
  have main : ∀ B₁, Coord (ψ 0) (k * nm) B₁ → ∀ B₀, Coord (ψp 0) nm B₀ → ∀ i φ ϑ, IsPair Y (ψ 0) (k * nm) B₁ i φ ϑ → ∀ d : ℝ, ((k * nm : ℕ) : ℝ) ≤ d →
      ∀ u₀ : ℂ, ‖u₀‖ = 1 → Lands Y (ψp 0) (2 ^ js (k * nm) i * ϑ) (B₀ 0 u₀) → ∀ ℓ : ℝ, 0 ≤ ℓ →
      Cls (Sys.marks nm B₀)ᶜ (ed (Sys.marks nm B₀)) (bf Y (ψp 0) (2 ^ js (k * nm) i * ϑ) (d - js (k * nm) i) (B₀ 0) u₀) ℓ →
      ∃ N : ℝ, 0 ≤ N ∧ N ≤ 2 * (2 + k + d / nm) ∧ LenLE Y (ψ 0) (k * nm) B₁ i φ ϑ d (K₀ * N ^ E * (1 + ℓ)) := by
    intro B₁ hB₁ B₀ hB₀ i φ ϑ hp d hd u₀ hu₀ hl₀ ℓ hℓ hS
    obtain ⟨hp0, hback⟩ := to_zero hY hG hcy hB₁ _ i φ ϑ hp.lt rfl hp
    set j := js (k * nm) i with hj
    have hj' : (j : ℝ) < ((k * nm : ℕ) : ℝ) := by exact_mod_cast js_lt hn hp.lt
    have hd' : 0 ≤ d - j := by linarith
    obtain ⟨x, Φ₀, vs, F⟩ := h103 Y hY p ψp ψ nm k hch S hkp ξ At.prim At.root ap Bp a Bs hBp hBs B₁ hB₁ φ _ hp0
    obtain ⟨y, y', β, h1, h2⟩ := hpass Y hY ψp ψ nm k ξ hk S.par S.comp At.prim At.root ap Bp a Bs hBp hBs B₀ hB₀ B₁ hB₁ _ x Φ₀ vs F (d - j) u₀ (uc φ) hd'
      hu₀ (norm_uc φ) hl₀ hp0.land ℓ hℓ hS
    refine ⟨((k + ⌈(d - j) / nm⌉₊ + 3 : ℕ) : ℝ), by positivity, ?_, hback d _ fun K' hK' => ?_⟩
    · have h3 : (⌈(d - j) / nm⌉₊ : ℝ) < (d - j) / nm + 1 := Nat.ceil_lt_add_one (by positivity)
      have h4 : (d - j) / nm ≤ d / nm := by gcongr; linarith [(Nat.cast_nonneg j : (0 : ℝ) ≤ j)]
      have h5 : 0 ≤ d / nm := div_nonneg (by linarith) hnm0.le
      push_cast; linarith
    · obtain ⟨γ, k1, k2, k3, k4⟩ := h2
      exact ⟨y, y', β, h1, γ, k1, k2, k3, k4.trans (ENNReal.ofReal_le_ofReal hK'.le)⟩
  refine ⟨fun hnm1 => ⟨?_, ?_⟩, fun hnm1 => ?_⟩
  · -- (a)
    intro B₁ B₀ hB₁ hB₀ i φ ϑ hp
    obtain ⟨hp0, -⟩ := to_zero hY hG hcy hB₁ _ i φ ϑ hp.lt rfl hp
    obtain ⟨x, Φ₀, vs, F⟩ := h103 Y hY p ψp ψ nm k hch S hkp ξ At.prim At.root ap Bp a Bs hBp hBs B₁ hB₁ φ _ hp0
    exact F.pair hnm (by omega) hB₀
  · -- (b)
    intro B₁ B₀ hB₁ hB₀ i φ ϑ φ' hp hp' d K hd hK h
    obtain ⟨x, y, β, h1, h2⟩ := h (K + 1) (by linarith)
    have h3 := start_sat hH hco (center_cycle S.par) (chain_touch hch hnm1) hB₀ (norm_uc φ') h1 (by linarith) h2
    obtain ⟨N, hN0, hN, h4⟩ := main B₁ hB₁ B₀ hB₀ i φ ϑ hp d hd (uc φ') (norm_uc φ') hp'.land _ (by positivity) h3
    have hdn : 0 ≤ d / nm := div_nonneg ((Nat.cast_nonneg _).trans hd) hnm0.le
    exact h4.mono (final_const hK₀ hAp (by linarith) hK hN0 hN le_rfl)
  · -- (c)
    subst hnm1
    intro B₁ hB₁ i φ ϑ hp d hd
    obtain rfl := chain_one hch rfl
    have hc0 : Chart.cardioid 0 = 0 := by simp [Chart.cardioid]
    obtain ⟨B₀, hB₀⟩ := hco _ _ (center_cycle S.par)
    obtain ⟨hp0, -⟩ := to_zero hY hG hcy hB₁ _ i φ ϑ hp.lt rfl hp
    obtain ⟨x, Φ₀, vs, F⟩ := h103 Y hY p _ ψ 1 k hch S hkp ξ At.prim At.root ap Bp a Bs hBp hBs B₁ hB₁ φ _ hp0
    obtain ⟨φ', hp'⟩ := F.pair hnm (by omega) hB₀
    have hj' : (js (k * 1) i : ℝ) < ((k * 1 : ℕ) : ℝ) := by exact_mod_cast js_lt hn hp.lt
    have h3 : Cls (Sys.marks 1 B₀)ᶜ (ed (Sys.marks 1 B₀)) (bf Y (Chart.cardioid 0) (2 ^ js (k * 1) i * ϑ) (d - js (k * 1) i) (B₀ 0) (uc φ')) 6 := by
      have hl := hp'.land
      have hm : Sys.marks 1 B₀ = {0} := by
        ext z; constructor
        · rintro ⟨i, hi, rfl⟩
          obtain rfl : i = 0 := by omega
          exact hB₀.zero 0 one_pos
        · rintro h; exact ⟨0, one_pos, (mem_singleton_iff.1 h).trans (hB₀.zero 0 one_pos).symm⟩
      rw [hm]
      rw [hc0] at hB₀ hl ⊢
      exact start_zero hY hB₀ (by linarith) (norm_uc φ') hl
    obtain ⟨N, hN0, hN, h4⟩ := main B₁ hB₁ B₀ hB₀ i φ ϑ hp d hd (uc φ') (norm_uc φ') hp'.land 6 (by norm_num) h3
    rw [Nat.cast_one, div_one] at hN
    have hd0 : 0 ≤ d := (Nat.cast_nonneg _).trans hd
    have hfc := final_const (E := E) (C := C) hK₀ hAp (X := 2 + k + d) (by linarith) le_rfl hN0 hN le_rfl
    rw [mul_zero, Real.exp_zero, mul_one] at hfc
    refine h4.mono (le_trans ?_ hfc)
    gcongr
    have h8 : 8 ≤ A := by linarith
    have : 1 ≤ Real.exp (2 * (0 + 1)) := Real.one_le_exp (by norm_num)
    nlinarith

end MLC.Centers
end

section
open Set Filter Topology Metric Complex MeasureTheory
open scoped Real ENNReal NNReal unitInterval

namespace MLC.Centers
open MLC.Cusp MLC.Delay MLC.FinOrb

/-! ## Proposition 10.7 -/

/-- **NEW, PROVED where used (`ArmTen.prop_9_5_b`): [Jas26b, Proposition 9.5(b)]**, with the constant `B₀ ≥ 2` of Lemma 9.4 and `C₁₄` for charts with the constants `κ`, `C₁`. `H` is a
satellite component in a chain with denominators at most `p`, and `L = log (10p)`. -/
def Prop_9_5_b (κ C₁ B₀ C₁₄ : ℝ) : Prop := ∀ (Y : ℂ → ℂ → ℂ), Ext Y → ∀ (p : ℕ) (ψ : ℂ → ℂ) (n : ℕ), 1 < n → Chain κ C₁ p ψ n →
  ∀ K x₁ x₂ : ℝ, 2 ≤ K → 0 ≤ x₁ → x₁ < x₂ → (∀ d : ℝ, n * x₁ ≤ d → d ≤ n * x₂ → Bound Y (ψ 0) n d K) →
    ∀ d : ℝ, n * (x₁ + 2 * tau B₀ (LL p) K + 1) ≤ d → d ≤ n * x₂ → Bound Y (ψ 0) n d (C₁₄ * (LL p + √K))

/-- the first bound of the proof: `C₁₅ (2 + k + kx)^{C₁₅} e^{C₁₅ D L} ≤ (10p(2+x))^{E₁}` with `E₁ = C₁₅ (D + 2)` -/
lemma first_bound {C D : ℝ} (hC : 2 ≤ C) (hD : 0 ≤ D) {p k : ℕ} (hk : 2 ≤ k) (hkp : k ≤ p) {x u : ℝ} (hx : 0 ≤ x) (hu0 : 0 ≤ u)
    (hu : u ≤ k * x) : C * (2 + k + u) ^ C * Real.exp (C * (D * LL p)) ≤ Real.exp (C * (D + 2) * (LL p + Real.log (2 + x))) := by
  have hk0 : (2 : ℝ) ≤ k := by exact_mod_cast hk
  have hp0 : (k : ℝ) ≤ p := by exact_mod_cast hkp
  have hlx : 0 ≤ Real.log (2 + x) := Real.log_nonneg (by linarith)
  have h1 : Real.log (2 + k + u) ≤ LL p + Real.log (2 + x) := by
    rw [LL, ← Real.log_mul (by linarith) (by linarith)]
    exact Real.log_le_log (by linarith) (by nlinarith)
  have h2 : C ≤ Real.exp (C * (LL p + Real.log (2 + x))) := by
    have h3 : 1 ≤ LL p := by
      have := Real.exp_one_lt_d9
      rw [LL, Real.le_log_iff_exp_le (by linarith)]; linarith
    have h4 := Real.add_one_le_exp (C * (LL p + Real.log (2 + x)))
    nlinarith
  have h5 : (2 + k + u) ^ C = Real.exp (C * Real.log (2 + k + u)) := by
    rw [Real.rpow_def_of_pos (by linarith), mul_comm]
  rw [h5]
  calc _ ≤ Real.exp (C * (LL p + Real.log (2 + x))) * Real.exp (C * (LL p + Real.log (2 + x))) * Real.exp (C * (D * LL p)) := by
        gcongr
    _ = Real.exp (C * (2 * (LL p + Real.log (2 + x)) + D * LL p)) := by rw [← Real.exp_add, ← Real.exp_add]; ring_nf
    _ ≤ _ := Real.exp_le_exp.2 (by nlinarith [mul_nonneg hD hlx])

/-- **Proposition 10.7**, deduced from Lemma 10.1 and Proposition 9.5(b). There are absolute constants `D_⋆` and `p_⋆`, which depend only on
the constants of these two results, such that for `p ≥ p_⋆` and every satellite component in a chain with denominators at most `p`, of
any length, every pair has length at most `D_⋆ L` at every real depth `d ≥ n L²`. -/
theorem prop_10_7 (hco : CenterCoord) {κ C₁ B₀ C₁₄ C₁₅ : ℝ} (hB₀ : 2 ≤ B₀) (h95 : Prop_9_5_b κ C₁ B₀ C₁₄) (hC₁₅ : 2 ≤ C₁₅)
    (h101 : Lemma_10_1 κ C₁ C₁₅) : ∃ (D : ℝ) (p₀ : ℕ), ∀ (Y : ℂ → ℂ → ℂ), Ext Y → ∀ p : ℕ, p₀ ≤ p → ∀ (ψ : ℂ → ℂ) (n : ℕ), 1 < n → Chain κ C₁ p ψ n →
      ∀ d : ℝ, n * LL p ^ 2 ≤ d → Bound Y (ψ 0) n d (D * LL p) := by
  set C := max 1 C₁₄ with hC
  have hC1 : 1 ≤ C := le_max_left _ _
  set D := (2 * C) ^ 4 with hD
  have hD0 : 0 ≤ D := by positivity
  set A := 4 * (6 * B₀ + 5) * (C₁₅ * (D + 2)) with hA
  have hA0 : 0 ≤ A := by positivity
  obtain ⟨L₀, hL₀, hsurv⟩ := survives A hA0
  refine ⟨D, max 2 ⌈Real.exp L₀⌉₊, fun Y hY p hp ψ n hn hch => ?_⟩
  have hp2 : 2 ≤ p := (le_max_left _ _).trans hp
  have hp2' : (2 : ℝ) ≤ p := by exact_mod_cast hp2
  have hL : L₀ ≤ LL p := by
    have h1 : Real.exp L₀ ≤ p := (Nat.le_ceil _).trans (by exact_mod_cast (le_max_right _ _).trans hp)
    rw [LL, Real.le_log_iff_exp_le (by linarith)]; linarith
  have hL1 : 1 ≤ LL p := hL₀.trans hL
  clear hp
  induction hch with
  | cardioid => omega
  | @sat ψp ψ nm k hch S hkp ih =>
    intro d hd
    have hnm : 0 < nm := chain_pos hch
    have hk := S.two_le
    have hn' : 0 < k * nm := by positivity
    have hk0 : (2 : ℝ) ≤ k := by exact_mod_cast hk
    have hnm0 : (0 : ℝ) < nm := by exact_mod_cast hnm
    have hnn : ((k * nm : ℕ) : ℝ) = k * nm := by push_cast; ring
    have hn0 : (0 : ℝ) < ((k * nm : ℕ) : ℝ) := by exact_mod_cast hn'
    set x := d / ((k * nm : ℕ) : ℝ) with hx
    have hdx : d = ((k * nm : ℕ) : ℝ) * x := by rw [hx]; field_simp
    have hxL : LL p ^ 2 ≤ x := by rw [hx, le_div_iff₀ hn0]; linarith
    have hx0 : 0 ≤ x := (sq_nonneg _).trans hxL
    set E := C₁₅ * (D + 2) * (LL p + Real.log (2 + x)) with hE
    have hlx : 0 ≤ Real.log (2 + x) := Real.log_nonneg (by linarith)
    have hE0 : 0 ≤ E := by positivity
    have hsx := hsurv (LL p) x hL hxL
    -- the first bound, on `[1 + L²/k, x]`
    have hfirst : ∀ d' : ℝ, ((k * nm : ℕ) : ℝ) * (1 + LL p ^ 2 / k) ≤ d' → d' ≤ ((k * nm : ℕ) : ℝ) * x →
        Bound Y (ψ 0) (k * nm) d' (Real.exp E) := by
      intro d' h1 h2 B hBr i φ ϑ hpair
      have h3 : ((k * nm : ℕ) : ℝ) + nm * LL p ^ 2 ≤ d' := by
        refine le_trans (le_of_eq ?_) h1
        rw [hnn]; field_simp
      have h4 : ((k * nm : ℕ) : ℝ) ≤ d' := by have : 0 ≤ (nm : ℝ) * LL p ^ 2 := by positivity
                                              linarith
      have h5 : d' / nm ≤ k * x := by rw [div_le_iff₀ hnm0]; rw [hnn] at h2; linarith
      have h50 : 0 ≤ d' / nm := div_nonneg (hn0.le.trans h4) hnm0.le
      have hj : (js (k * nm) i : ℝ) < ((k * nm : ℕ) : ℝ) := by exact_mod_cast js_lt hn' hpair.lt
      obtain ⟨hab, hcc⟩ := h101 Y hY p ψp ψ nm k hch S hkp
      rcases Nat.lt_or_ge 1 nm with hnm1 | hnm1
      · obtain ⟨ha, hb⟩ := hab hnm1
        obtain ⟨B', hBr'⟩ := hco (ψp 0) nm (center_cycle hch.comp)
        obtain ⟨φ', hφ'⟩ := ha B B' hBr hBr' i φ ϑ hpair
        have h6 := ih hnm1 (d' - js (k * nm) i) (by linarith) B' hBr' 0 φ' _ hφ'
        exact (hb B B' hBr hBr' i φ ϑ φ' hpair hφ' d' _ h4 (by positivity) h6).mono
          (first_bound hC₁₅ hD0 hk hkp hx0 h50 h5)
      · obtain rfl : nm = 1 := by omega
        have h6 := hcc rfl B hBr i φ ϑ hpair d' h4
        have h7 := first_bound hC₁₅ hD0 hk hkp hx0 h50 h5
        rw [Nat.cast_one, div_one] at h7
        have h8 : 0 ≤ C₁₅ * (2 + k + d') ^ C₁₅ := by
          have := Real.rpow_nonneg (show (0:ℝ) ≤ 2 + k + d' by linarith) C₁₅; positivity
        exact h6.mono ((le_mul_of_one_le_right h8 (Real.one_le_exp (by positivity))).trans h7)
    -- the iteration
    set Bd : ℝ → ℝ → Prop := fun K x₁ => ∀ d' : ℝ, ((k * nm : ℕ) : ℝ) * x₁ ≤ d' → d' ≤ ((k * nm : ℕ) : ℝ) * x →
      Bound Y (ψ 0) (k * nm) d' K with hBd
    have hx1 : (0 : ℝ) ≤ 1 + LL p ^ 2 / k := by positivity
    have hx1' : 1 + LL p ^ 2 / k ≤ 1 + LL p ^ 2 / 2 := by gcongr
    have h1n : 1 < k * nm := by nlinarith
    obtain ⟨m, hm⟩ : ∃ m : ℕ, E ≤ (4 / 3) ^ m * Real.log 2 := by
      obtain ⟨m, hm⟩ := pow_unbounded_of_one_lt (E / Real.log 2) (show (1 : ℝ) < 4 / 3 by norm_num)
      exact ⟨m, by rw [← div_le_iff₀ (Real.log_pos one_lt_two)]; exact hm.le⟩
    have hdis : 4 * (6 * B₀ + 5) * E = A * (LL p + Real.log (2 + x)) := by rw [hA, hE]; ring
    obtain ⟨x₂, -, h2, h3⟩ := iterate (C := C) (B₀ := B₀) (L := LL p) (x := x) hC1 (by linarith) hL1 (Bd := Bd)
      (fun K x₁ hK h0 hlt h => fun d' h1 h2 => (h95 Y hY p ψ _ h1n (Chain.sat hch S hkp) K x₁ x hK h0 hlt h d' h1 h2).mono (by
        have := Real.sqrt_nonneg K
        gcongr; exact le_max_right _ _))
      (fun K K' x₁ hK h => fun d' h1 h2 => (h d' h1 h2).mono hK) m (Real.exp E) (1 + LL p ^ 2 / k) (Real.exp_pos _) hx1 hfirst
      (by rw [Real.log_exp]; exact hm) (by rw [Real.log_exp, max_eq_right hE0, hdis]; linarith)
    rw [Real.log_exp, max_eq_right hE0, hdis] at h2
    exact h3 d (by rw [hdx]; gcongr; linarith) hdx.le

/-- **Section 10, assembled**: Lemma 10.1 and Proposition 10.7 from accepted facts and two NEW inputs, `L103` (Section 10.2, Lemma 10.2(b), Lemma 10.3) and
Proposition 9.5(b). Lemma 4.1 is taken from the project (`Delay.exists_L41`). -/
theorem section_10 (hQ : QSmall) (hM : MotionExt) (hD : QcDisk) (hH : HempelBound) (hcc : HasCharts) (hco : CenterCoord) (hU : CuspUniformization)
    (hGB : GaussBonnet) {κ C₁ B₀ C₁₄ : ℝ} (hκ : κ ∈ Ioo (0 : ℝ) (1 / 2)) (h103 : L103 κ C₁) (hB₀ : 2 ≤ B₀) (h95 : Prop_9_5_b κ C₁ B₀ C₁₄) :
    (∃ C₁₅ : ℝ, 2 ≤ C₁₅ ∧ Lemma_10_1 κ C₁ C₁₅) ∧
    ∃ (D : ℝ) (p₀ : ℕ), ∀ (Y : ℂ → ℂ → ℂ), Ext Y → ∀ p : ℕ, p₀ ≤ p → ∀ (ψ : ℂ → ℂ) (n : ℕ), 1 < n → Chain κ C₁ p ψ n →
      ∀ d : ℝ, n * LL p ^ 2 ≤ d → Bound Y (ψ 0) n d (D * LL p) := by
  obtain ⟨εF, h1, h2, h3⟩ := exists_L41 hU hGB hκ
  obtain ⟨C₁₅, h4, h5⟩ := lemma_10_1 hQ hM hD hH hcc hco hκ.1 h1 (by linarith [hκ.1]) (by linarith [hκ.2]) h3 h103
  exact ⟨⟨C₁₅, h4, h5⟩, prop_10_7 hco hB₀ h95 h4 h5⟩

end MLC.Centers
end
