/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
import TopologyByExample.OpenProblems.Resolved.TentParameters
import TopologyByExample.Theorems.IrreducibleBetween
import Mathlib.Tactic
import Mathlib.Topology.Order.IntermediateValue

/-!
# A composant of a tent map inverse limit without complicated subcontinua

Raines asked whether every composant of the inverse limit of a tent map with a dense critical
orbit contains a copy of every inverse limit of a tent map. The answer is negative for each such
map `f` with slope at least `19/10`. Let `r > c` be the fixed point of `f` and `p = (r, r, …)`. If
a subcontinuum `A` contains `p`, and if infinitely many of its projections contain `c`, then these
contain `[c, r]`, which is mapped onto the whole interval by some iterate of `f`; so `A` is the
whole inverse limit. Hence the projections of a proper subcontinuum `A ∋ p` are finally contained in
`(c, 1]`, where `f` is injective, and one of the projections is injective on `A`. So a continuum
which is embedded in the composant of `p` can be embedded in the line. But the inverse limit of the
full tent map cannot be embedded in the line, since the shift on it has a point of period three.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology

namespace TopologyByExample.OpenProblems.Resolved.TentComposants

/-- The tent map with slope `s`, rescaled to the unit interval. -/
private noncomputable def tent (s : ℝ) (hs : s ∈ Icc (19 / 10 : ℝ) 2) (x : unitInterval) :
    unitInterval :=
  ⟨1 - |s * x.val - s + 1|, by
    have h1 : |s * x.val - s + 1| ≤ 1 := abs_le.2
      ⟨by nlinarith [hs.1, hs.2, x.property.1], by nlinarith [hs.1, x.property.2]⟩
    exact ⟨by linarith, by linarith [abs_nonneg (s * x.val - s + 1)]⟩⟩

private theorem continuous_tent {s : ℝ} (hs : s ∈ Icc (19 / 10 : ℝ) 2) :
    Continuous (tent s hs) := by
  unfold tent
  fun_prop

/-- The inverse limit of a self-map of the unit interval. -/
private abbrev Lim (f : unitInterval → unitInterval) : Type :=
  {x : ℕ → unitInterval // ∀ n, f (x (n + 1)) = x n}

section Lim

variable {f : unitInterval → unitInterval}

private theorem iterate_coord (x : Lim f) (n k : ℕ) : f^[k] (x.val (n + k)) = x.val n := by
  induction k with
  | zero => rfl
  | succ k ih => rw [iterate_succ_apply, ← add_assoc, x.property, ih]

private theorem isClosed_lim (hf : Continuous f) :
    IsClosed {x : ℕ → unitInterval | ∀ n, f (x (n + 1)) = x n} := by
  simp only [ofPred_forall]
  exact isClosed_iInter fun n ↦ isClosed_eq (hf.comp (continuous_apply _)) (continuous_apply _)

private theorem compactSpace_lim (hf : Continuous f) : CompactSpace (Lim f) :=
  isCompact_iff_compactSpace.1 (isClosed_lim hf).isCompact

private theorem connectedSpace_lim (hf : Continuous f) (hne : Nonempty (Lim f)) :
    ConnectedSpace (Lim f) := by
  let S (N : ℕ) : Set (ℕ → unitInterval) := {x | ∀ n < N, f (x (n + 1)) = x n}
  have hS (N) : IsClosed (S N) := by
    simp only [S, ofPred_forall]
    exact isClosed_iInter fun n ↦ isClosed_iInter fun _ ↦
      isClosed_eq (hf.comp (continuous_apply _)) (continuous_apply _)
  have hSp (N) : IsPreconnected (S N) := by
    let F (x : ℕ → unitInterval) (n : ℕ) : unitInterval := if n ≤ N then f^[N - n] (x N) else x n
    have hF : Continuous F := continuous_pi fun n ↦ by
      by_cases h : n ≤ N
      · simp only [F, h, ite_true]; exact (hf.iterate _).comp (continuous_apply _)
      · simp only [F, h, ite_false]; exact continuous_apply _
    have h1 : range F = S N := by
      refine Subset.antisymm ?_ fun x hx ↦ ⟨x, funext fun n ↦ ?_⟩
      · rintro _ ⟨x, rfl⟩ n hn
        have h2 : n + 1 ≤ N := hn
        simp only [F, h2, hn.le, ite_true]
        rw [← iterate_succ_apply' f, show (N - (n + 1)).succ = N - n by omega]
      · by_cases h : n ≤ N
        · simp only [F, h, ite_true]
          have h3 : ∀ k, n + k ≤ N → f^[k] (x (n + k)) = x n := by
            intro k
            induction k with
            | zero => exact fun _ ↦ rfl
            | succ k ih =>
              intro hk
              rw [iterate_succ_apply, ← add_assoc, hx (n + k) (by omega), ih (by omega)]
          have h4 := h3 (N - n) (by omega)
          rwa [show n + (N - n) = N by omega] at h4
        · simp only [F, h, ite_false]
    rw [← h1]
    exact isPreconnected_range hF
  have hanti : Directed (· ⊇ ·) S := fun i j ↦
    ⟨max i j, fun x hx n hn ↦ hx n (hn.trans_le (le_max_left _ _)),
      fun x hx n hn ↦ hx n (hn.trans_le (le_max_right _ _))⟩
  have h1 : {x : ℕ → unitInterval | ∀ n, f (x (n + 1)) = x n} = ⋂ N, S N := by
    ext x
    simp only [mem_iInter]
    exact ⟨fun h N n _ ↦ h n, fun h n ↦ h (n + 1) n (Nat.lt_succ_self n)⟩
  have h2 : IsConnected {x : ℕ → unitInterval | ∀ n, f (x (n + 1)) = x n} := by
    refine ⟨hne.elim fun x ↦ ⟨x.val, x.property⟩, ?_⟩
    rw [h1]
    exact isPreconnected_iInter_of_directed hS hSp hanti
  exact isConnected_iff_connectedSpace.1 h2

/-- The inverse limit of a map with a point of period three cannot be embedded in the line. -/
private theorem not_injective_real (hf : Continuous f) {a : unitInterval} (ha : f^[3] a = a)
    (ha' : f a ≠ a) {φ : Lim f → ℝ} (hφ : Continuous φ) : ¬ Injective φ := by
  intro hinj
  -- the periodic point of the shift
  have hper (n : ℕ) : f^[n + 3] a = f^[n] a := by rw [iterate_add_apply, ha]
  let z : Lim f := ⟨fun n ↦ f^[2 * n] a, fun n ↦ by
    rw [← iterate_succ_apply' f, show (2 * (n + 1)).succ = 2 * n + 3 by omega, hper]⟩
  have := compactSpace_lim hf
  have := connectedSpace_lim hf ⟨z⟩
  let h (x : Lim f) : Lim f := ⟨fun n ↦ x.val (n + 1), fun n ↦ x.property (n + 1)⟩
  have hh : Continuous h := by
    refine Continuous.subtype_mk (continuous_pi fun n ↦ ?_) _
    exact (continuous_apply (n + 1)).comp continuous_subtypeVal
  have hhi : Injective h := by
    intro x y hxy
    have h1 (n) : x.val (n + 1) = y.val (n + 1) := congrFun (congrArg Subtype.val hxy) n
    exact Subtype.ext (funext fun n ↦ by rw [← x.property, ← y.property, h1])
  have hz3 : h (h (h z)) = z := by
    refine Subtype.ext (funext fun n ↦ ?_)
    change f^[2 * (n + 1 + 1 + 1)] a = f^[2 * n] a
    rw [show 2 * (n + 1 + 1 + 1) = 2 * n + 3 + 3 by ring, hper, hper]
  have hz1 : h z ≠ z := by
    intro h1
    have h2 : h (h z) = z := by rw [h1, h1]
    have h3 : f^[2 * 2] a = f^[2 * 0] a := congrFun (congrArg Subtype.val h2) 0
    rw [show 2 * 2 = 1 + 3 by rfl, hper] at h3
    exact ha' h3
  -- the shift, transferred to an interval
  have hemb : IsClosedEmbedding φ := hφ.isClosedEmbedding hinj
  let ψ : ℝ → ℝ := φ ∘ h ∘ invFun φ
  have hinv (x) : invFun φ (φ x) = x := leftInverse_invFun hinj x
  have hψ (x) : ψ (φ x) = φ (h x) := by simp only [ψ, comp_apply, hinv]
  have hψc : ContinuousOn ψ (range φ) := by
    refine (hφ.comp hh).comp_continuousOn (hemb.isInducing.continuousOn_iff.2 ?_)
    refine continuousOn_id.congr ?_
    rintro _ ⟨x, rfl⟩
    simp only [comp_apply, hinv, id]
  have hψi : InjOn ψ (range φ) := by
    rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ hxy
    rw [hψ, hψ] at hxy
    rw [hhi (hinj hxy)]
  obtain ⟨u, v, huv⟩ : ∃ u v, range φ = Icc u v :=
    ⟨_, _, eq_Icc_of_connected_compact (isConnected_range hφ) (isCompact_range hφ)⟩
  have hle : u ≤ v := by
    have : φ z ∈ Icc u v := huv ▸ mem_range_self z
    exact this.1.trans this.2
  have hz : φ (h z) ≠ φ z := fun h' ↦ hz1 (hinj h')
  have hr (x) : φ x ∈ Icc u v := huv ▸ mem_range_self x
  rw [huv] at hψc hψi
  have step1 := hψ z
  have step2 := hψ (h z)
  have step3 : ψ (φ (h (h z))) = φ z := by rw [hψ, hz3]
  rcases hψc.strictMonoOn_of_injOn_Icc' hle hψi with hm | hm
  · rcases lt_or_gt_of_ne hz with h0 | h0
    · have h1 := hm (hr _) (hr _) h0
      rw [step1, step2] at h1
      have h2 := hm (hr _) (hr _) h1
      rw [step2, step3] at h2
      linarith
    · have h1 := hm (hr _) (hr _) h0
      rw [step1, step2] at h1
      have h2 := hm (hr _) (hr _) h1
      rw [step2, step3] at h2
      linarith
  · rcases lt_or_gt_of_ne hz with h0 | h0
    · have h1 := hm (hr _) (hr _) h0
      rw [step1, step2] at h1
      have h2 := hm (hr _) (hr _) h1
      rw [step2, step3] at h2
      have h3 := hm (hr _) (hr _) h2
      rw [step1, step3] at h3
      linarith
    · have h1 := hm (hr _) (hr _) h0
      rw [step1, step2] at h1
      have h2 := hm (hr _) (hr _) h1
      rw [step2, step3] at h2
      have h3 := hm (hr _) (hr _) h2
      rw [step1, step3] at h3
      linarith

/-- A subcontinuum which contains the constant point `r` is everything if infinitely many of its
projections meet `[0, c]`. -/
private theorem eq_univ_of_frequently {c r : unitInterval}
    (honto : ∃ K, 1 ≤ K ∧ ∀ y, ∃ x ∈ Icc c r, f^[K] x = y) {p : Lim f} (hp : ∀ n, p.val n = r)
    {A : Set (Lim f)} (hA : IsCompact A) (hA' : IsPreconnected A) (hpA : p ∈ A)
    (hfr : ∀ N, ∃ n ≥ N, ∃ x ∈ A, x.val n ≤ c) : A = univ := by
  obtain ⟨K, hK, H⟩ := honto
  have hsurj : Surjective f := by
    intro y
    obtain ⟨x, -, hx⟩ := H y
    obtain ⟨K, rfl⟩ := Nat.exists_eq_add_of_le' hK
    exact ⟨_, by rwa [iterate_succ_apply'] at hx⟩
  have hfull (m : ℕ) (y : unitInterval) : ∃ a ∈ A, a.val m = y := by
    obtain ⟨n, hn, x, hx, hxc⟩ := hfr (m + K)
    obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le hn
    obtain ⟨y', rfl⟩ := (hsurj.iterate j) y
    obtain ⟨z, hz, rfl⟩ := H y'
    have h1 : IsPreconnected ((fun x : Lim f ↦ x.val (m + K + j)) '' A) :=
      hA'.image _ ((continuous_apply _).comp continuous_subtypeVal).continuousOn
    obtain ⟨a, ha, haz⟩ := h1.ordConnected.out ⟨x, hx, rfl⟩ ⟨p, hpA, hp _⟩
      ⟨hxc.trans hz.1, hz.2⟩
    have haz : a.val (m + K + j) = z := haz
    refine ⟨a, ha, ?_⟩
    rw [← iterate_add_apply, ← haz, add_assoc, add_comm K j, iterate_coord]
  refine eq_univ_of_forall fun x ↦ ?_
  choose a ha hax using fun m ↦ hfull m (x.val m)
  have hlim : Filter.Tendsto a Filter.atTop (𝓝 x) := by
    refine tendsto_subtype_rng.2 (tendsto_pi_nhds.2 fun n ↦ ?_)
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [Filter.eventually_ge_atTop n] with m hm
    obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le hm
    rw [← iterate_coord x n j, ← hax (n + j), iterate_coord]
  exact hA.isClosed.mem_of_tendsto hlim (Filter.Eventually.of_forall ha)

end Lim

/-! ### The tent maps -/

section Tent

variable {s : ℝ} (hs : s ∈ Icc (19 / 10 : ℝ) 2)

private theorem coord_tent (x : unitInterval) :
    s * (tent s hs x).val - s + 1 = Q s (s * x.val - s + 1) := by
  unfold tent Q
  ring

private theorem coord_iterate (x : unitInterval) (n : ℕ) :
    s * ((tent s hs)^[n] x).val - s + 1 = (Q s)^[n] (s * x.val - s + 1) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [iterate_succ_apply', iterate_succ_apply', coord_tent, ih]

private theorem tent_formula (x : unitInterval) :
    (x.val ≤ 1 - 1 / s → (tent s hs x).val = s * x.val + 2 - s) ∧
      (1 - 1 / s ≤ x.val → (tent s hs x).val = s - s * x.val) := by
  have hs0 : 0 < s := by linarith [hs.1]
  have h1 : s * (1 - 1 / s) = s - 1 := by field_simp
  constructor
  · intro h
    have h2 := mul_le_mul_of_nonneg_left h hs0.le
    unfold tent
    dsimp only
    rw [abs_of_nonpos (by linarith)]
    ring
  · intro h
    have h2 := mul_le_mul_of_nonneg_left h hs0.le
    unfold tent
    dsimp only
    rw [abs_of_nonneg (by linarith)]
    ring

/-- The point with the coordinate `w` in the core. -/
private noncomputable def pt (w : ℝ) (hw : w ∈ Icc (1 - s) 1) : unitInterval :=
  ⟨(w + s - 1) / s, by
    have hs0 : 0 < s := by linarith [hs.1]
    exact ⟨div_nonneg (by linarith [hw.1]) hs0.le, by
      rw [div_le_one hs0]; linarith [hw.2]⟩⟩

private theorem coord_pt (w : ℝ) (hw : w ∈ Icc (1 - s) 1) :
    s * (pt hs w hw).val - s + 1 = w := by
  have hs0 : 0 < s := by linarith [hs.1]
  unfold pt
  field_simp
  ring

include hs in
private theorem coord_le {x y : unitInterval} :
    x ≤ y ↔ s * x.val - s + 1 ≤ s * y.val - s + 1 := by
  have hs0 : 0 < s := by linarith [hs.1]
  rw [← Subtype.coe_le_coe]
  constructor
  · intro h; have := mul_le_mul_of_nonneg_left h hs0.le; linarith
  · intro h; exact le_of_mul_le_mul_left (by linarith) hs0

include hs in
private theorem coord_inj {x y : unitInterval} (h : s * x.val - s + 1 = s * y.val - s + 1) :
    x = y :=
  le_antisymm ((coord_le hs).2 h.le) ((coord_le hs).2 h.ge)

end Tent

/-- Not every composant of the inverse limit of a tent map with a dense critical orbit contains a
copy of every inverse limit of a tent map. -/
public theorem op2057 :
    ¬ Opit2Ch18To37.RainesTentCoreDenseOrbitEveryComposantUniversal := by
  intro H
  obtain ⟨s, hs, hdense⟩ := exists_dense_orbit
  have hs0 : 0 < s := by linarith [hs.1]
  have h2 : (2 : ℝ) ∈ Icc (19 / 10 : ℝ) 2 := by norm_num
  let f := tent s hs
  have hf : Continuous f := continuous_tent hs
  let c := pt hs 0 ⟨by linarith [hs.1], zero_le_one⟩
  have hr0 : 0 < 1 / (1 + s) := by positivity
  have hr1 : 1 / (1 + s) ≤ 1 := by rw [div_le_one (by positivity)]; linarith
  let r := pt hs (1 / (1 + s)) ⟨by linarith [hs.1], hr1⟩
  have hc : s * c.val - s + 1 = 0 := coord_pt _ _ _
  have hr : s * r.val - s + 1 = 1 / (1 + s) := coord_pt _ _ _
  have hfr : f r = r := coord_inj hs (by
    rw [coord_tent, hr]
    unfold Q
    rw [abs_of_pos hr0]
    field_simp
    ring)
  have honto : ∃ K, 1 ≤ K ∧ ∀ y, ∃ x ∈ Icc c r, f^[K] x = y := by
    obtain ⟨K, -, hK, h⟩ := exists_onto hs hr0 0
    refine ⟨K, hK, fun y ↦ ?_⟩
    obtain ⟨w, hw, hwy⟩ := h (s * y.val - s + 1)
      ⟨by nlinarith [y.property.1], by nlinarith [y.property.2]⟩
    refine ⟨pt hs w ⟨by linarith [hs.1, hw.1], hw.2.trans hr1⟩, ⟨?_, ?_⟩, ?_⟩
    · rw [coord_le hs, hc, coord_pt]; exact hw.1
    · rw [coord_le hs, hr, coord_pt]; exact hw.2
    · refine coord_inj hs ?_
      rw [coord_iterate, coord_pt, hwy]
  let p : Lim f := ⟨fun _ ↦ r, fun _ ↦ hfr⟩
  -- the point of period two on both sides of the turning point
  let a := pt hs ((1 - s) / (1 + s ^ 2)) ⟨by
    rw [le_div_iff₀ (by positivity)]; nlinarith [hs.1, sq_nonneg s], by
    rw [div_le_one (by positivity)]; nlinarith [hs.1]⟩
  have ha : s * a.val - s + 1 = (1 - s) / (1 + s ^ 2) := coord_pt _ _ _
  have haneg : (1 - s) / (1 + s ^ 2) < 0 :=
    div_neg_of_neg_of_pos (by linarith [hs.1]) (by positivity)
  have ha2 : f^[2] a = a := coord_inj hs (by
    have h1 : Q s ((1 - s) / (1 + s ^ 2)) = (1 + s) / (1 + s ^ 2) := by
      unfold Q
      rw [abs_of_neg haneg]
      field_simp
      ring
    have h3 : 0 < (1 + s) / (1 + s ^ 2) := by positivity
    rw [coord_iterate, ha, iterate_succ_apply, iterate_one, h1]
    unfold Q
    rw [abs_of_pos h3]
    field_simp
    ring)
  let q : Lim f := ⟨fun n ↦ f^[n] a, fun n ↦ by
    rw [← iterate_succ_apply' f, show (n + 1).succ = n + 2 by rfl, iterate_add_apply, ha2]⟩
  have hq (N : ℕ) : q.val (2 * N) ≤ c := by
    have h1 : f^[2 * N] a = a := by
      rw [iterate_mul]; exact iterate_fixed ha2 N
    change f^[2 * N] a ≤ c
    rw [h1, coord_le hs, ha, hc]
    exact haneg.le
  have hproper {A : Set (Lim f)} (hA : IsCompact A) (hA' : IsPreconnected A) (hpA : p ∈ A)
      (hqA : q ∈ A) : A = univ :=
    eq_univ_of_frequently honto (fun _ ↦ rfl) hA hA' hpA
      fun N ↦ ⟨2 * N, by omega, q, hqA, hq N⟩
  -- the limit set of the turning point
  have hω : (⋂ n : ℕ, closure {y : unitInterval | ∃ k : ℕ, n ≤ k ∧ f^[k] c = y}) = univ := by
    refine eq_univ_of_forall fun y ↦ mem_iInter.2 fun N ↦ Metric.mem_closure_iff.2 fun ε hε ↦ ?_
    obtain ⟨n, hn, h⟩ := hdense y.val y.property ε hε N
    refine ⟨f^[n] c, ⟨n, hn, rfl⟩, ?_⟩
    rw [dist_comm, Subtype.dist_eq, Real.dist_eq]
    have h1 := coord_iterate hs c n
    rw [hc] at h1
    have h3 : (f^[n] c).val = ((Q s)^[n] 0 + s - 1) / s := by
      rw [← h1, eq_div_iff hs0.ne']; ring
    rwa [h3]
  obtain ⟨e, he⟩ := H s f (by linarith [hs.1]) hs.2 hf (tent_formula hs) c
    (by change (0 + s - 1) / s = 1 - 1 / s; field_simp; ring) hω p 2 (tent 2 h2) one_lt_two le_rfl
    (continuous_tent h2) (tent_formula h2)
  -- the point of period three of the full tent map
  let b : unitInterval := ⟨2 / 7, by norm_num, by norm_num⟩
  have hb1 : tent 2 h2 b = ⟨4 / 7, by norm_num, by norm_num⟩ := Subtype.ext (by
    rw [(tent_formula h2 b).1 (by norm_num [b])]; norm_num [b])
  have hb2 : tent 2 h2 ⟨4 / 7, by norm_num, by norm_num⟩ = ⟨6 / 7, by norm_num, by norm_num⟩ :=
    Subtype.ext (by rw [(tent_formula h2 _).2 (by norm_num)]; norm_num)
  have hb3 : tent 2 h2 ⟨6 / 7, by norm_num, by norm_num⟩ = b :=
    Subtype.ext (by rw [(tent_formula h2 _).2 (by norm_num)]; norm_num [b])
  have hb : (tent 2 h2)^[3] b = b := by
    rw [iterate_succ_apply, iterate_succ_apply, iterate_one, hb1, hb2, hb3]
  have hb' : tent 2 h2 b ≠ b := by
    rw [hb1]
    intro h
    have := congrArg Subtype.val h
    norm_num [b] at this
  have hf2 := continuous_tent h2
  let z : Lim (tent 2 h2) := ⟨fun n ↦ (tent 2 h2)^[2 * n] b, fun n ↦ by
    rw [← iterate_succ_apply' (tent 2 h2), show (2 * (n + 1)).succ = 2 * n + 3 by omega,
      iterate_add_apply, hb]⟩
  have := compactSpace_lim hf2
  have := connectedSpace_lim hf2 ⟨z⟩
  have hec : Continuous fun y ↦ (e y).val := continuous_subtypeVal.comp he.continuous
  obtain ⟨K, hK, hKc, hKu, hpK, hzK⟩ := (e z).property
  -- the image together with a continuum which joins it to `p`
  let A : Set (Lim f) := range (fun y ↦ (e y).val) ∪ K
  have hA : IsCompact A := (isCompact_range hec).union hK
  have hA' : IsPreconnected A := (isPreconnected_range hec).union (e z).val ⟨z, rfl⟩ hzK
    hKc.isPreconnected
  have hqA : q ∉ A := by
    rintro (⟨y, hy⟩ | h)
    · obtain ⟨K', hK', hKc', hKu', hpK', hyK'⟩ := (e y).property
      exact hKu' (hproper hK' hKc'.isPreconnected hpK' (hy ▸ hyK'))
    · exact hKu (hproper hK hKc.isPreconnected hpK h)
  obtain ⟨N, hN⟩ : ∃ N, ∀ n ≥ N, ∀ x ∈ A, c < x.val n := by
    by_contra! h
    exact hqA (eq_univ_of_frequently honto (fun _ ↦ rfl) hA hA' (Or.inr hpK) h ▸ mem_univ q)
  have hinj {x y : Lim f} (hx : x ∈ A) (hy : y ∈ A) (hxy : x.val N = y.val N) : x = y := by
    have h1 (k : ℕ) : x.val (N + k) = y.val (N + k) := by
      induction k with
      | zero => exact hxy
      | succ k ih =>
        rw [← add_assoc]
        rw [← x.property, ← y.property] at ih
        have h3 (u : Lim f) (hu : u ∈ A) : 0 < s * (u.val (N + k + 1)).val - s + 1 := by
          have := hN (N + k + 1) (by omega) u hu
          have := mul_lt_mul_of_pos_left (Subtype.coe_lt_coe.2 this) hs0
          linarith
        have h4 := coord_tent hs (x.val (N + k + 1))
        have h5 := coord_tent hs (y.val (N + k + 1))
        have h6 : Q s (s * (x.val (N + k + 1)).val - s + 1) =
            Q s (s * (y.val (N + k + 1)).val - s + 1) := by
          rw [← h4, ← h5]
          exact congrArg (fun t : unitInterval ↦ s * t.val - s + 1) ih
        unfold Q at h6
        rw [abs_of_pos (h3 x hx), abs_of_pos (h3 y hy)] at h6
        exact coord_inj hs (mul_left_cancel₀ hs0.ne' (by linarith))
    refine Subtype.ext (funext fun n ↦ ?_)
    rw [← iterate_coord x n N, ← iterate_coord y n N, add_comm n N, h1]
  refine not_injective_real hf2 hb hb' (φ := fun y ↦ ((e y).val.val N).val)
    (continuous_subtypeVal.comp ((continuous_apply N).comp (continuous_subtypeVal.comp hec)))
    fun y y' h ↦ he.injective (Subtype.ext ?_)
  exact hinj (Or.inl ⟨y, rfl⟩) (Or.inl ⟨y', rfl⟩) (Subtype.ext h)

end TopologyByExample.OpenProblems.Resolved.TentComposants
