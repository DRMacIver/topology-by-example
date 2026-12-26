/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.QagtPartQ1
import TopologyByExample.OpenProblems.Resolved.RowCompact
import TopologyByExample.OpenProblems.Resolved.UltrafilterChoice

/-!
# Strong `C`-compactness of `C`-compact sets without strong boundedness of bounded sets

The space consists of isolated points in countably many rows, of the limits `a n` of the rows, and
of limits of sequences that meet each row at most once, taken along ultrafilters. The set of the
points `a n` is bounded. For a second space of the same kind, made with other ultrafilters, the
function with value `n` on the product of the `n`-th rows and `0` elsewhere is continuous, so the
product of the two sets of limits of rows is not bounded. All `C`-compact sets of the space are
strongly `C`-compact.

This answers a question of M. Sanchis (Question 2.25 in *Problems on bounded subsets*, Questions and
Answers in General Topology 28).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.RowSpace

open QagtPartQ1 UltrafilterChoice Sp

/-- The index set: strictly increasing sequences, each repeated uncountably often. -/
private abbrev Idx : Type := {f : ℕ → ℕ // StrictMono f} × Set ℕ

/-- The sequence of an index. -/
private abbrev sq (ξ : Idx) : ℕ → ℕ := ξ.1.val

private theorem sq_inj (ξ : Idx) : Function.Injective (sq ξ) := ξ.1.property.injective

/-- The limits of the rows form a bounded set. -/
private theorem isBounded_a {u : Idx → Ultrafilter ℕ} (hu : ∀ ξ, (u ξ : Filter ℕ) ≤ cofinite) :
    IsBoundedSubset (range (a : ℕ → Sp sq u)) := by
  intro g
  by_contra! hcon
  have h1 (N : ℕ) : ∃ n > N, (N : ℝ) < |g (a n)| := by
    obtain ⟨M, hM⟩ := ((finite_Iic N).image fun n ↦ |g (a n)|).bddAbove
    obtain ⟨_, ⟨n, rfl⟩, hn⟩ := hcon (max M N)
    refine ⟨n, ?_, (le_max_right _ _).trans_lt hn⟩
    by_contra hle
    exact absurd (hM ⟨n, not_lt.mp hle, rfl⟩) (not_le.mpr ((le_max_left _ _).trans_lt hn))
  choose c hc hcg using h1
  obtain ⟨f, hf0, hf⟩ : ∃ f : ℕ → ℕ, f 0 = 0 ∧ ∀ k, f (k + 1) = c (f k) :=
    ⟨fun k ↦ Nat.rec 0 (fun _ m ↦ c m) k, rfl, fun _ ↦ rfl⟩
  have hmono : StrictMono f := strictMono_nat_of_lt_succ fun k ↦ by
    rw [hf]
    exact hc _
  let S : {f : ℕ → ℕ // StrictMono f} := ⟨fun k ↦ f (k + 1), fun i j h ↦ hmono (by omega)⟩
  have hcount : (⋃ n, Prod.fst '' {p : Idx × ℕ | sq p.1 p.2 = n ∧
      1 ≤ |g (t p.1 p.2) - g (a n)|}).Countable := by
    refine countable_iUnion fun n ↦ (Finite.countable ?_).image _
    have h1 := Metric.tendsto_nhds.mp ((continuous_iff.mp g.continuous).1 n) 1 one_pos
    refine (mem_cofinite.mp (mem_inf_principal.mp h1)).subset ?_
    rintro p ⟨hp, hp'⟩ hcon
    have hcon : dist (g (t p.1 p.2)) (g (a n)) < 1 := hcon hp
    rw [Real.dist_eq] at hcon
    exact absurd hp' (not_le.mpr hcon)
  obtain ⟨A, hA⟩ : ∃ A : Set ℕ, (S, A) ∉ ⋃ n, Prod.fst '' {p : Idx × ℕ | sq p.1 p.2 = n ∧
      1 ≤ |g (t p.1 p.2) - g (a n)|} := by
    by_contra! hall
    have h2 : (univ : Set (Set ℕ)).Countable :=
      ((hcount.preimage (f := fun A ↦ (S, A)) (Prod.mk_right_injective S)).mono
        fun A _ ↦ hall A)
    have h3 : Uncountable (Set ℕ) := by
      rw [← aleph0_lt_mk_iff]
      simp [aleph0_lt_continuum]
    exact not_countable_univ h2
  have hfar (k : ℕ) : (k : ℝ) - 1 ≤ |g (t (S, A) k)| := by
    have h1 : |g (t (S, A) k) - g (a (f (k + 1)))| < 1 := by
      by_contra hle
      exact hA (mem_iUnion.mpr ⟨f (k + 1), ((S, A), k), ⟨rfl, not_lt.mp hle⟩, rfl⟩)
    have h2 := hcg (f k)
    rw [← hf] at h2
    have h3 : (k : ℝ) ≤ f k := Nat.cast_le.mpr hmono.le_apply
    have h4 := abs_sub_abs_le_abs_sub (g (a (f (k + 1)))) (g (t (S, A) k))
    rw [abs_sub_comm] at h4
    linarith
  have h5 := ((continuous_iff.mp g.continuous).2 (S, A)).abs
  have h6 : Tendsto (fun k ↦ |g (t (S, A) k)|) (u (S, A)) atTop := by
    refine tendsto_atTop_mono hfar (Tendsto.mono_left ?_ (hu _))
    rw [Nat.cofinite_eq_atTop]
    exact tendsto_atTop_add_const_right _ _ tendsto_natCast_atTop_atTop
  exact not_tendsto_nhds_of_tendsto_atTop h6 _ h5

variable {u v : Idx → Ultrafilter ℕ}

/-- The function with value `n` on the product of the `n`-th rows. -/
private def diag (p : Sp sq u × Sp sq v) : ℝ :=
  match row p.1, row p.2 with
  | some n, some m => if n = m then n else 0
  | _, _ => 0

private theorem continuous_row_eq {u : Idx → Ultrafilter ℕ}
    (hu : ∀ ξ, (u ξ : Filter ℕ) ≤ cofinite) (n : ℕ) :
    IsClopen {p : Sp sq u | row p = some n} := by
  classical
  have h : Continuous fun p : Sp sq u ↦ if row p = some n then (1 : ℝ) else 0 := by
    refine continuous_of_eventually (fun m ↦ ?_) fun ξ ↦ ?_
    · refine finite_empty.subset ?_
      rintro p ⟨hp, hp'⟩
      simp [row, hp] at hp'
    · filter_upwards [(tendsto_row sq_inj hu ξ).eventually_gt_atTop n] with j hj
      simp [row, hj.ne']
  have h1 : {p : Sp sq u | row p = some n} =
      (fun p : Sp sq u ↦ if row p = some n then (1 : ℝ) else 0) ⁻¹' {1} := by
    ext p
    by_cases hp : row p = some n <;> simp [hp]
  have h2 : {p : Sp sq u | row p = some n} =
      (fun p : Sp sq u ↦ if row p = some n then (1 : ℝ) else 0) ⁻¹' {0}ᶜ := by
    ext p
    by_cases hp : row p = some n <;> simp [hp]
  constructor
  · rw [h1]
    exact isClosed_singleton.preimage h
  · rw [h2]
    exact isOpen_compl_singleton.preimage h

private theorem continuous_diag (hu : ∀ ξ, (u ξ : Filter ℕ) ≤ cofinite)
    (hv : ∀ ξ, (v ξ : Filter ℕ) ≤ cofinite)
    (huv : ∀ ξ η, (u ξ).map (sq ξ) ≠ (v η).map (sq η)) :
    Continuous (diag : Sp sq u × Sp sq v → ℝ) := by
  refine continuous_iff_continuousAt.mpr ?_
  rintro ⟨p, q⟩
  cases hp : row p with
  | some n =>
    have h1 : ∀ᶠ p' in 𝓝 p, row p' = some n := (continuous_row_eq hu n).isOpen.mem_nhds hp
    by_cases hq : row q = some n
    · have h2 : ∀ᶠ q' in 𝓝 q, row q' = some n := (continuous_row_eq hv n).isOpen.mem_nhds hq
      refine tendsto_nhds_of_eventually_eq (mem_of_superset (prod_mem_nhds h1 h2) ?_)
      rintro ⟨p', q'⟩ ⟨hp', hq'⟩
      have hp' : row p' = some n := hp'
      have hq' : row q' = some n := hq'
      change diag (p', q') = diag (p, q)
      simp only [diag, hp, hq, hp', hq']
    · have h2 : ∀ᶠ q' in 𝓝 q, row q' ≠ some n :=
        (continuous_row_eq hv n).compl.isOpen.mem_nhds hq
      have key (p' : Sp sq u) (q' : Sp sq v) (hp' : row p' = some n) (hq' : row q' ≠ some n) :
          diag (p', q') = 0 := by
        cases hm : row q' with
        | none => simp only [diag, hp', hm]
        | some m =>
          have : n ≠ m := fun h ↦ hq' (by rw [hm, h])
          simp only [diag, hp', hm, this, ite_false]
      refine tendsto_nhds_of_eventually_eq (mem_of_superset (prod_mem_nhds h1 h2) ?_)
      rintro ⟨p', q'⟩ ⟨hp', hq'⟩
      change diag (p', q') = diag (p, q)
      rw [key p' q' hp' hq', key p q hp hq]
  | none =>
    cases hq : row q with
    | some n =>
      have h1 : ∀ᶠ p' in 𝓝 p, row p' ≠ some n :=
        (continuous_row_eq hu n).compl.isOpen.mem_nhds (by simp [hp])
      have h2 : ∀ᶠ q' in 𝓝 q, row q' = some n := (continuous_row_eq hv n).isOpen.mem_nhds hq
      have key (p' : Sp sq u) (q' : Sp sq v) (hp' : row p' ≠ some n) (hq' : row q' = some n) :
          diag (p', q') = 0 := by
        cases hm : row p' with
        | none => simp only [diag, hq', hm]
        | some m =>
          have : m ≠ n := fun h ↦ hp' (by rw [hm, h])
          simp only [diag, hq', hm, this, ite_false]
      refine tendsto_nhds_of_eventually_eq (mem_of_superset (prod_mem_nhds h1 h2) ?_)
      rintro ⟨p', q'⟩ ⟨hp', hq'⟩
      change diag (p', q') = diag (p, q)
      rw [key p' q' hp' hq', key p q (by simp [hp]) hq]
    | none =>
      obtain ⟨ξ, rfl⟩ : ∃ ξ, p = x ξ := by
        cases p with
        | x ξ => exact ⟨ξ, rfl⟩
        | _ => simp [row] at hp
      obtain ⟨η, rfl⟩ : ∃ η, q = x η := by
        cases q with
        | x ξ => exact ⟨ξ, rfl⟩
        | _ => simp [row] at hq
      obtain ⟨Q, hQ, hQ'⟩ : ∃ Q ∈ (u ξ).map (sq ξ), Q ∉ (v η).map (sq η) := by
        by_contra! hcon
        exact huv ξ η (Ultrafilter.eq_of_le fun Q hQ ↦ by
          by_contra hQ'
          exact (Ultrafilter.compl_mem_iff_notMem.mp
            (hcon _ (Ultrafilter.compl_mem_iff_notMem.mpr hQ'))) hQ)
      have h1 : ∀ᶠ p' in 𝓝 (x ξ : Sp sq u), ∀ n, row p' = some n → n ∈ Q := by
        rw [Sp.nhds_eq]
        refine ⟨?_, mem_map.mpr (mem_of_superset hQ ?_)⟩
        · intro n hn
          simp [row] at hn
        · rintro j hj n hn
          rw [← Option.some.inj hn]
          exact hj
      have h2 : ∀ᶠ q' in 𝓝 (x η : Sp sq v), ∀ n, row q' = some n → n ∉ Q := by
        rw [Sp.nhds_eq]
        refine ⟨?_, mem_map.mpr (mem_of_superset (Ultrafilter.compl_mem_iff_notMem.mpr hQ') ?_)⟩
        · intro n hn
          simp [row] at hn
        · rintro j hj n hn
          rw [← Option.some.inj hn]
          exact hj
      refine tendsto_nhds_of_eventually_eq (mem_of_superset (prod_mem_nhds h1 h2) ?_)
      rintro ⟨p', q'⟩ ⟨hp', hq'⟩
      have h0 : diag ((x ξ : Sp sq u), (x η : Sp sq v)) = 0 := by simp only [diag, row]
      change diag (p', q') = _
      rw [h0]
      cases hn : row p' with
      | none => simp only [diag, hn]
      | some n =>
        cases hm : row q' with
        | none => simp only [diag, hn, hm]
        | some m =>
          have : n ≠ m := fun h ↦ hq' m hm (h ▸ hp' n hn)
          simp only [diag, hn, hm, this, ite_false]

private theorem mk_idx : #(Idx × Bool) ≤ 𝔠 := by
  have h1 : #{f : ℕ → ℕ // StrictMono f} ≤ 𝔠 := (mk_subtype_le _).trans (by simp)
  have h2 : #(Set ℕ) ≤ 𝔠 := by simp
  have h3 : #Bool ≤ 𝔠 := (lt_aleph0_of_finite Bool).le.trans aleph0_le_continuum
  rw [mk_prod, mk_prod, lift_id, lift_id, lift_id, lift_id]
  exact (mul_le_mul' ((mul_le_mul' h1 h2).trans_eq continuum_mul_self) h3).trans_eq
    continuum_mul_self

/-- There is a Tychonoff space with property (c), every `C`-compact subset is strongly
`C`-compact, that fails to have property (b), every bounded subset is strongly bounded. -/
public theorem op4352 : SanchisPropertyCWithoutPropertyB := by
  obtain ⟨w, hw, hw'⟩ := exists_ultrafilters (κ := fun _ ↦ Unit) mk_idx (fun i _ ↦ sq i.1)
    (fun i _ ↦ sq_inj i.1) (fun _ _ _ h ↦ absurd rfl h)
  let u (ξ : Idx) := w (ξ, true)
  let v (ξ : Idx) := w (ξ, false)
  have hu (ξ) : (u ξ : Filter ℕ) ≤ cofinite := hw _
  have hv (ξ) : (v ξ : Filter ℕ) ≤ cofinite := hw _
  have huv (ξ η) : (u ξ).map (sq ξ) ≠ (v η).map (sq η) := fun h ↦ by
    simpa using hw'.1 (ξ, true) (η, false) () () h
  refine ⟨Sp sq u, inferInstance, ⟨Sp.t35Space sq_inj hu, fun B hB ↦
    stronglyCCompact sq_inj hu hB⟩, fun hB ↦ ?_⟩
  obtain ⟨M, hM⟩ := (hB.2 _ (isBounded_a hu)).2 (Sp sq v) (Sp.t35Space sq_inj hv) _
    (isBounded_a hv) ⟨diag, continuous_diag hu hv huv⟩
  obtain ⟨n, hn⟩ := exists_nat_gt M
  have h1 := hM (a n, a n) ⟨⟨n, rfl⟩, ⟨n, rfl⟩⟩
  have h2 : diag ((a n : Sp sq u), (a n : Sp sq v)) = n := by simp [diag, row]
  have h3 : |diag ((a n : Sp sq u), (a n : Sp sq v))| ≤ M := h1
  rw [h2, Nat.abs_cast] at h3
  exact absurd h3 (not_le.mpr hn)

end TopologyByExample.OpenProblems.Resolved.RowSpace
