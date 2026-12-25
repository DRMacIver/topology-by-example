/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.RetractionSteps
public import TopologyByExample.OpenProblems.Resolved.FamilyEberlein

/-!
# Compact spaces with a pointwise compact separating set of continuous functions

Let `X` be a compact Hausdorff space and let `S` be a set of continuous functions on `X` with values
in `[-1, 1]` which is compact in the topology of pointwise convergence and separates the points of
`X`. Then `X` is Eberlein compact. This is a form of theorems of A. Grothendieck and of D. Amir and
J. Lindenstrauss (The structure of weakly compact sets in Banach spaces, Ann. of Math. 88 (1968)).
The proof uses the system of functions given by countable subsets of `S` which are dense in the
restrictions of `S` to finite sets.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.Retractions

variable {X : Type} [TopologicalSpace X]

omit [TopologicalSpace X] in
/-- A sequence in `S` which is dense in the restrictions of `S` to a finite set. -/
private theorem exists_seq_dense {S : Set (X → ℝ)} (hne : S.Nonempty) (P : Finset X) :
    ∃ a : ℕ → X → ℝ, (∀ n, a n ∈ S) ∧
      ∀ s ∈ S, ∀ ε > 0, ∃ n, ∀ x ∈ P, |a n x - s x| < ε := by
  let r : (X → ℝ) → (P → ℝ) := fun s x ↦ s x
  obtain ⟨c, hcs, hcc, hcd⟩ := (TopologicalSpace.IsSeparable.of_separableSpace
    (r '' S)).exists_countable_dense_subset
  have hcne : c.Nonempty := by
    rw [← closure_nonempty_iff]
    exact (hne.image r).mono hcd
  obtain ⟨b, hb⟩ := hcc.exists_eq_range hcne
  have hbS (n : ℕ) : ∃ s ∈ S, r s = b n := hcs (hb ▸ mem_range_self n)
  choose a haS ha using hbS
  refine ⟨a, haS, fun s hs ε hε ↦ ?_⟩
  obtain ⟨y, hy, hsy⟩ := Metric.mem_closure_iff.1 (hcd (mem_image_of_mem r hs)) ε hε
  rw [hb] at hy
  obtain ⟨n, rfl⟩ := hy
  refine ⟨n, fun x hx ↦ ?_⟩
  have h1 := (dist_pi_lt_iff hε).1 hsy ⟨x, hx⟩
  rw [← ha n, dist_comm, Real.dist_eq] at h1
  exact h1

/-- For `s ∈ S` and `A ⊆ X` there is `s' ∈ S` which agrees with `s` on the closure of `A` and is a
limit of the functions chosen for finite subsets of `A`. -/
private theorem exists_proj {S : Set (X → ℝ)} (hS : IsCompact S) (hc : ∀ s ∈ S, Continuous s)
    {a : Finset X → ℕ → X → ℝ} (haS : ∀ P n, a P n ∈ S)
    (ha : ∀ P, ∀ s ∈ S, ∀ ε > 0, ∃ n, ∀ x ∈ P, |a P n x - s x| < ε) (A : Set X) {s : X → ℝ}
    (hs : s ∈ S) : ∃ s' ∈ S, (∀ x ∈ closure A, s' x = s x) ∧
      ∀ x y, (∀ (P : Finset X) n, (P : Set X) ⊆ A → a P n x = a P n y) → s' x = s' y := by
  classical
  choose N hN using fun (P : Finset X) (m : ℕ) ↦ ha P s hs (1 / ((m : ℝ) + 1)) (by positivity)
  let Q : Finset A × ℕ → Finset X := fun p ↦ p.1.map (Function.Embedding.subtype _)
  have hQ (p) : (Q p : Set X) ⊆ A := by
    intro x hx
    obtain ⟨y, -, rfl⟩ := Finset.mem_map.1 hx
    exact y.property
  let b : Finset A × ℕ → X → ℝ := fun p ↦ a (Q p) (N (Q p) p.2)
  let 𝒲 : Ultrafilter (Finset A × ℕ) := Ultrafilter.of atTop
  have h𝒲 : (𝒲 : Filter (Finset A × ℕ)) ≤ atTop := Ultrafilter.of_le atTop
  obtain ⟨s', hs', hlim⟩ := hS.ultrafilter_le_nhds (𝒲.map b)
    (le_principal_iff.2 (Eventually.of_forall fun p ↦ haS _ _ : ∀ᶠ p in 𝒲, b p ∈ S))
  have hpt (x : X) : Tendsto (fun p ↦ b p x) 𝒲 (𝓝 (s' x)) :=
    ((continuous_apply x).tendsto s').comp hlim
  refine ⟨s', hs', ?_, fun x y hxy ↦ ?_⟩
  · have hA : A ⊆ {x | s' x = s x} := by
      intro x hx
      have h1 : Tendsto (fun p ↦ b p x) 𝒲 (𝓝 (s x)) := by
        rw [Metric.tendsto_nhds]
        intro ε hε
        obtain ⟨m, hm⟩ := exists_nat_one_div_lt hε
        filter_upwards [h𝒲 (eventually_ge_atTop ({⟨x, hx⟩}, m))] with p hp
        have hxQ : x ∈ Q p := Finset.mem_map.2 ⟨⟨x, hx⟩, hp.1 (Finset.mem_singleton_self _), rfl⟩
        rw [Real.dist_eq]
        exact ((hN (Q p) p.2 x hxQ).trans_le (Nat.one_div_le_one_div hp.2)).trans hm
      exact tendsto_nhds_unique (hpt x) h1
    exact fun x hx ↦ closure_minimal hA (isClosed_eq (hc s' hs') (hc s hs)) hx
  · exact tendsto_nhds_unique (hpt x) ((hpt y).congr fun p ↦ (hxy _ _ (hQ p)).symm)

variable [CompactSpace X] [T2Space X]

/-- A compact Hausdorff space is Eberlein compact if its points are separated by a pointwise compact
set of continuous functions with values in `[-1, 1]`. -/
theorem eberleinCompactSpace_of_isCompact {S : Set (X → ℝ)} (hS : IsCompact S)
    (hc : ∀ s ∈ S, Continuous s) (hb : ∀ s ∈ S, ∀ x, |s x| ≤ 1)
    (hsep : ∀ x y, (∀ s ∈ S, s x = s y) → x = y) : EberleinCompactSpace X := by
  classical
  rcases S.eq_empty_or_nonempty with rfl | hne
  · refine eberleinCompactSpace_of_family (Γ := Empty) (f := fun γ ↦ γ.elim) (fun γ ↦ γ.elim)
      (fun γ ↦ γ.elim) (fun u v _ ↦ hsep u v (by simp)) fun ε _ ↦ ⟨fun γ ↦ γ.elim, fun x k ↦ ?_⟩
    exact Set.toFinite _
  choose a haS ha using fun P : Finset X ↦ exists_seq_dense hne P
  let 𝒮 : System X := {
    T := Finset X × ℕ
    fn := fun t ↦ a t.1 t.2
    supp := fun t ↦ t.1
    continuous_fn := fun t ↦ hc _ (haS _ _)
    abs_le := fun t ↦ hb _ (haS _ _)
    countable := fun P ↦ by
      refine ((P.powerset.countable_toSet).prod (countable_univ (α := ℕ))).mono fun t ht ↦ ?_
      exact ⟨Finset.mem_coe.2 (Finset.mem_powerset.2 ht), mem_univ _⟩
    separates := fun A x y hx hy h ↦ hsep x y fun s hs ↦ by
      obtain ⟨s', -, h1, h2⟩ := exists_proj hS hc haS ha A hs
      rw [← h1 x hx, ← h1 y hy]
      exact h2 x y fun P n hP ↦ h (P, n) hP }
  have hproj (A : Set X) (hA : 𝒮.Closed A) (s) (hs : s ∈ S) : ∃ s' ∈ S,
      (∀ x ∈ closure A, s' x = s x) ∧ (∀ x, s' x = s (𝒮.ret A x)) ∧
        ∀ B, 𝒮.Closed B → A ⊆ B → ∀ x, s' (𝒮.ret B x) = s' x := by
    obtain ⟨s', hs', h1, h2⟩ := exists_proj hS hc haS ha A hs
    have h3 (B) (hB : 𝒮.Closed B) (hAB : A ⊆ B) (x) : s' (𝒮.ret B x) = s' x :=
      h2 _ _ fun P n hP ↦ System.fn_ret (𝒮 := 𝒮) hB (t := (P, n)) (hP.trans hAB) x
    exact ⟨s', hs', h1, fun x ↦ by rw [← h1 _ (System.ret_mem hA x), h3 A hA Subset.rfl], h3⟩
  obtain ⟨Φ⟩ := System.nonempty_family (𝒮 := 𝒮)
    (good := fun f ↦ ∀ u v, ∃ s ∈ S, |f u - f v| ≤ |s u - s v|)
    (fun t u v ↦ ⟨_, haS t.1 t.2, le_rfl⟩) (by
      intro L f hL hf u v
      obtain ⟨s, hs, h1⟩ := hf u v
      obtain ⟨s₁, hs₁, h2⟩ := hf (𝒮.ret L u) (𝒮.ret L v)
      obtain ⟨s', hs', -, h3, -⟩ := hproj L hL s₁ hs₁
      rw [← h3, ← h3] at h2
      have h4 : |(f u - f (𝒮.ret L u)) / 2 - (f v - f (𝒮.ret L v)) / 2| ≤
          (|f u - f v| + |f (𝒮.ret L u) - f (𝒮.ret L v)|) / 2 := by
        rw [show (f u - f (𝒮.ret L u)) / 2 - (f v - f (𝒮.ret L v)) / 2 =
          ((f u - f v) - (f (𝒮.ret L u) - f (𝒮.ret L v))) / 2 by ring, abs_div,
          abs_of_pos (by norm_num : (0 : ℝ) < 2)]
        exact div_le_div_of_nonneg_right (abs_sub _ _) (by norm_num)
      rcases le_total |s u - s v| |s' u - s' v| with h5 | h5
      · exact ⟨s', hs', by linarith⟩
      · exact ⟨s, hs, by linarith⟩) (by
      intro A C hA F ε hε
      refine ⟨fun _ ↦ 0, fun x k ↦ ?_⟩
      by_contra hinf
      obtain ⟨α, hα, hmem⟩ := exists_strictMono_of_infinite hinf
      choose γ hγk hγ using hmem
      have hex (i : ℕ) : ∃ s ∈ S,
          2 * ε ≤ |s (𝒮.ret (C.R (α i)) x) - s (𝒮.ret (C.L (α i)) x)| := by
        obtain ⟨s, hs, h1⟩ := (F (α i)).good_f (γ i) (𝒮.ret (C.R (α i)) x) (𝒮.ret (C.L (α i)) x)
        refine ⟨s, hs, le_trans ?_ h1⟩
        have h2 := hγ i
        rw [System.Chain.diff, abs_div, abs_of_pos (by norm_num : (0 : ℝ) < 2)] at h2
        rw [(F (α i)).f_ret]
        linarith
      choose s hsS hs using hex
      choose t htS htA htx htB using fun i ↦ hproj _ (C.closed_R (α i)) (s i) (hsS i)
      choose u huS huA hux huB using fun i ↦ hproj _ (C.closed_L (α i)) (s i) (hsS i)
      let 𝒰 : Ultrafilter ℕ := hyperfilter ℕ
      have hU : 𝒮.Closed (⋃ i, C.L (α i)) :=
        𝒮.closed_iUnion (fun i ↦ C.closed_L _) (C.L_mono.comp hα.monotone).directed_le
      set U := ⋃ i, C.L (α i)
      have hRU (i) : C.R (α i) ⊆ U := (C.R_subset_L (hα i.lt_succ_self)).trans
        (subset_iUnion (fun i ↦ C.L (α i)) (i + 1))
      obtain ⟨t', ht', htl⟩ := hS.ultrafilter_le_nhds (𝒰.map t)
        (le_principal_iff.2 (Eventually.of_forall htS : ∀ᶠ i in 𝒰, t i ∈ S))
      obtain ⟨u', hu', hul⟩ := hS.ultrafilter_le_nhds (𝒰.map u)
        (le_principal_iff.2 (Eventually.of_forall huS : ∀ᶠ i in 𝒰, u i ∈ S))
      have htp (y : X) : Tendsto (fun i ↦ t i y) 𝒰 (𝓝 (t' y)) :=
        ((continuous_apply y).tendsto t').comp htl
      have hup (y : X) : Tendsto (fun i ↦ u i y) 𝒰 (𝓝 (u' y)) :=
        ((continuous_apply y).tendsto u').comp hul
      have hagree : closure U ⊆ {y | t' y = u' y} := by
        refine closure_minimal (fun y hy ↦ ?_) (isClosed_eq (hc _ ht') (hc _ hu'))
        obtain ⟨j, hj⟩ := mem_iUnion.1 hy
        refine tendsto_nhds_unique (htp y) ((hup y).congr' ?_)
        have hge : ∀ᶠ i in 𝒰, j ≤ i := by
          have h : ∀ᶠ i in (atTop : Filter ℕ), j ≤ i := eventually_ge_atTop j
          rw [← Nat.cofinite_eq_atTop] at h
          exact hyperfilter_le_cofinite h
        filter_upwards [hge] with i hi
        have hyL : y ∈ C.L (α i) := C.L_mono (hα.monotone hi) hj
        rw [huA i y (subset_closure hyL), htA i y (subset_closure (C.L_subset_R _ hyL))]
      have h1 : t' (𝒮.ret U x) = t' x :=
        tendsto_nhds_unique (htp _) ((htp x).congr fun i ↦ (htB i U hU (hRU i) x).symm)
      have h2 : u' (𝒮.ret U x) = u' x := tendsto_nhds_unique (hup _) ((hup x).congr fun i ↦
        (huB i U hU ((C.L_subset_R _).trans (hRU i)) x).symm)
      have h3 : t' x = u' x := by
        rw [← h1, ← h2]
        exact hagree (System.ret_mem hU x)
      have h4 : 2 * ε ≤ |t' x - u' x| := by
        refine ge_of_tendsto ((htp x).sub (hup x)).abs (Eventually.of_forall fun i ↦ ?_)
        rw [htx, hux]
        exact hs i
      rw [h3, sub_self, abs_zero] at h4
      linarith) univ 𝒮.closed_univ
  exact eberleinCompactSpace_of_family Φ.continuous_f Φ.abs_le
    (fun u v ↦ Φ.separates u (by simp) v (by simp)) Φ.finite

end TopologyByExample.OpenProblems.Resolved.Retractions

end
