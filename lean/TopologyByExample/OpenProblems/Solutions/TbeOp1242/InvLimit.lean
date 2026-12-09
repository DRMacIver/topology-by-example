/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1242.InvLimitTools

/-!
# Covering dimension of the supremum of a decreasing sequence of topologies

Let `t 0 ≥ t 1 ≥ ⋯` be topologies on a set `X` (in Mathlib's order, so each `t (m + 1)` is
finer than `t m`), each metrizable of covering dimension at most `n`, and let
`τ = ⨅ m, t m` be their supremum in the usual sense (the coarsest topology finer than all of
them). If `τ` is normal, then `τ` also has covering dimension at most `n`
(`coveringDimLe_iInf_of_antitone`; the case `n = 1` is `coveringDimLe_one_iInf_of_antitone`).

Charalambous (*Resolving a question of Arkhangel'skiĭ's*, Fund. Math. 192 (2006) 67–76) uses at
this point his inverse-limit theorem (Proc. Amer. Math. Soc. 58 (1976), Prop. 1), which we have
not read. The argument below is our own, not taken from the source. Sketch: every `τ`-open
set `U i` is the increasing union of its `t m`-interiors `V i m`; write `O m = ⋃ i, V i m`.
Cozero functions for the `O m` give `t m`-open sets `K m` and `t m`-closed sets `C m` with
`K m ⊆ C m ⊆ K (m + 1) ∩ O (m + 1)`, `C m ⊆ O m` and `⋃ m, K m = X`. The "rings"
`R m = C m \ ⋃ j < m, K j` are `t m`-closed, cover `X`, form a `τ`-locally finite family, and
only consecutive rings meet. On each ring we choose, inductively and with the extension lemma
of `InvLimitTools.lean` (applied in `t (m + 1)`), closed sets `F m i ⊆ R m ∩ V i m` covering
the ring, of order at most `n + 1`, such that near the seam `R m ∩ R (m + 1)` the two
consecutive families together still have order at most `n + 1`. The unions `⋃ m, F m i` are
`τ`-closed, lie in `U i`, cover `X` and have order at most `n + 1`; a swelling in the normal
space `(X, τ)` turns them into the required open refinement.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1242

universe u

variable {X : Type u}

/-- An open set of a coarser topology is open in a finer one. -/
theorem isOpen_of_le {t₁ t₂ : TopologicalSpace X} (h : t₁ ≤ t₂) {s : Set X}
    (hs : IsOpen[t₂] s) : IsOpen[t₁] s :=
  TopologicalSpace.le_def.1 h s hs

/-- A closed set of a coarser topology is closed in a finer one. -/
theorem isClosed_of_le {t₁ t₂ : TopologicalSpace X} (h : t₁ ≤ t₂) {s : Set X}
    (hs : IsClosed[t₂] s) : IsClosed[t₁] s :=
  @IsClosed.mk X t₁ s (isOpen_of_le h (@IsClosed.isOpen_compl X t₂ s hs))

/-- A point of a set open in the supremum of a decreasing sequence of topologies lies in the
interior of that set for one of the topologies. -/
theorem exists_mem_interior_of_isOpen_iInf (t : ℕ → TopologicalSpace X) (ht : Antitone t)
    {U : Set X} (hU : IsOpen[⨅ m, t m] U) {x : X} (hx : x ∈ U) :
    ∃ m, x ∈ @interior X (t m) U := by
  have h : U ∈ @nhds X (⨅ m, t m) x := @IsOpen.mem_nhds X (⨅ m, t m) _ _ hU hx
  rw [nhds_iInf, Filter.mem_iInf_of_directed] at h
  · obtain ⟨m, hm⟩ := h
    exact ⟨m, (@mem_interior_iff_mem_nhds X (t m) _ _).2 hm⟩
  · intro a b
    exact ⟨max a b, nhds_mono (ht (le_max_left a b)), nhds_mono (ht (le_max_right a b))⟩

/-- In a metrizable space every open set is a cozero set. -/
theorem exists_cozero {Y : Type*} [TopologicalSpace Y] [MetrizableSpace Y] {O : Set Y}
    (hO : IsOpen O) : ∃ φ : Y → ℝ, Continuous φ ∧ ∀ x, 0 < φ x ↔ x ∈ O := by
  let _ := metrizableSpaceMetric Y
  by_cases h : Oᶜ.Nonempty
  · refine ⟨fun x ↦ Metric.infDist x Oᶜ, Metric.continuous_infDist_pt _, fun x ↦ ?_⟩
    rw [← Metric.infDist_pos_iff_notMem_closure h, hO.isClosed_compl.closure_eq,
      mem_compl_iff, not_not]
  · have hO' : O = univ := by simpa [not_nonempty_iff_eq_empty] using h
    exact ⟨fun _ ↦ 1, continuous_const, fun x ↦ by simp [hO']⟩

/-- Exhaustion of a decreasing sequence of metrizable topologies by nested sets. Given
increasing sets `O m`, `t m`-open and covering `X`, there are `t m`-open `K m` and
`t m`-closed `C m` with `K m ⊆ C m ⊆ K (m + 1)`, `C m ⊆ O m` and `⋃ m, K m = X`. -/
theorem exists_exhaustion (t : ℕ → TopologicalSpace X) (ht : Antitone t)
    (hmet : ∀ m, @MetrizableSpace X (t m)) (O : ℕ → Set X) (hO : ∀ m, IsOpen[t m] (O m))
    (hOmono : Monotone O) (hOcov : ⋃ m, O m = univ) :
    ∃ K C : ℕ → Set X, (∀ m, IsOpen[t m] (K m)) ∧ (∀ m, IsClosed[t m] (C m)) ∧
      (∀ m, K m ⊆ C m) ∧ (∀ m, C m ⊆ K (m + 1)) ∧ (∀ m, C m ⊆ O m) ∧ ⋃ m, K m = univ := by
  have hφ := fun m ↦ @exists_cozero X (t m) (hmet m) (O m) (hO m)
  choose φ hφc hφpos using hφ
  let ψ : ℕ → X → ℝ := fun m ↦ Nat.rec (φ 0) (fun j ψj x ↦ max (ψj x) (φ (j + 1) x)) m
  have hψs : ∀ m x, ψ (m + 1) x = max (ψ m x) (φ (m + 1) x) := fun _ _ ↦ rfl
  have hψc : ∀ m, Continuous[t m, _] (ψ m) := by
    intro m
    induction m with
    | zero => exact hφc 0
    | succ m ih =>
      have h1 : Continuous[t (m + 1), _] (ψ m) := continuous_le_dom (ht m.le_succ) ih
      let _ := t (m + 1)
      exact h1.max (hφc (m + 1))
  have hψO : ∀ m x, 0 < ψ m x → x ∈ O m := by
    intro m
    induction m with
    | zero => exact fun x hx ↦ (hφpos 0 x).1 hx
    | succ m ih =>
      intro x hx
      rw [hψs] at hx
      rcases lt_max_iff.1 hx with h | h
      · exact hOmono m.le_succ (ih x h)
      · exact (hφpos (m + 1) x).1 h
  have hψmono : ∀ x, Monotone fun m ↦ ψ m x := fun x ↦
    monotone_nat_of_le_succ fun m ↦ by rw [hψs]; exact le_max_left _ _
  have hφψ : ∀ m x, φ m x ≤ ψ m x := by
    intro m x
    cases m with
    | zero => exact le_rfl
    | succ m => rw [hψs]; exact le_max_right _ _
  refine ⟨fun m ↦ {x | 1 / ((m : ℝ) + 1) < ψ m x}, fun m ↦ {x | 1 / ((m : ℝ) + 1) ≤ ψ m x},
    fun m ↦ ?_, fun m ↦ ?_, fun m x hx ↦ ?_, fun m x hx ↦ ?_, fun m x hx ↦ ?_, ?_⟩
  · let _ := t m
    exact isOpen_lt continuous_const (hψc m)
  · let _ := t m
    exact isClosed_le continuous_const (hψc m)
  · change 1 / ((m : ℝ) + 1) < ψ m x at hx
    change 1 / ((m : ℝ) + 1) ≤ ψ m x
    exact hx.le
  · change 1 / (((m + 1 : ℕ) : ℝ) + 1) < ψ (m + 1) x
    have h1 : 1 / (((m + 1 : ℕ) : ℝ) + 1) < 1 / ((m : ℝ) + 1) := by
      push_cast
      exact one_div_lt_one_div_of_lt (by positivity) (by linarith)
    exact h1.trans_le (hx.trans (hψmono x m.le_succ))
  · exact hψO m x (lt_of_lt_of_le (by positivity) hx)
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨j, hj⟩ := mem_iUnion.1 (hOcov ▸ mem_univ x)
    have hpos := (hφpos j x).2 hj
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt hpos
    refine mem_iUnion.2 ⟨max N j, ?_⟩
    change 1 / (((max N j : ℕ) : ℝ) + 1) < ψ (max N j) x
    have h1 : 1 / (((max N j : ℕ) : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1) := by
      gcongr
      exact_mod_cast le_max_left N j
    exact h1.trans_lt (hN.trans_le ((hφψ j x).trans (hψmono x (le_max_right N j))))

/-- The conditions on the `m`-th stage of the inductive construction: closed sets of `t m`
inside the ring `R m` and the open sets `V i m`, covering the ring, of order at most
`n + 1`. -/
def StageOK (t : ℕ → TopologicalSpace X) (R : ℕ → Set X) {k : ℕ} (V : Fin k → ℕ → Set X)
    (n m : ℕ) (F : Fin k → Set X) : Prop :=
  (∀ i, IsClosed[t m] (F i)) ∧ (∀ i, F i ⊆ R m ∩ V i m) ∧ R m ⊆ (⋃ i, F i) ∧
    ∀ x, {i : Fin k | x ∈ F i}.ncard ≤ n + 1

/-- The inductive construction on the rings. -/
theorem exists_stages {n k : ℕ} (t : ℕ → TopologicalSpace X) (ht : Antitone t)
    (hnorm : ∀ m, @NormalSpace X (t m)) (hdim : ∀ m, @TopologyByExample.CoveringDimLe X (t m) n)
    (R : ℕ → Set X) (hR : ∀ m, IsClosed[t m] (R m)) (V : Fin k → ℕ → Set X)
    (hV : ∀ i m, IsOpen[t m] (V i m)) (hVmono : ∀ i, Monotone (V i))
    (hRV : ∀ m, R m ⊆ ⋃ i, V i m) :
    ∃ F : ℕ → Fin k → Set X, (∀ m, StageOK t R V n m (F m)) ∧
      ∀ m, ∀ x ∈ R m ∩ R (m + 1), {i : Fin k | x ∈ F m i ∨ x ∈ F (m + 1) i}.ncard ≤ n + 1 := by
  have step : ∀ m (F : Fin k → Set X), StageOK t R V n m F → ∃ F' : Fin k → Set X,
      StageOK t R V n (m + 1) F' ∧
      ∀ x ∈ R m ∩ R (m + 1), {i : Fin k | x ∈ F i ∨ x ∈ F' i}.ncard ≤ n + 1 := by
    intro m F ⟨hFc, hFsub, hFcov, hFord⟩
    have hle : t (m + 1) ≤ t m := ht m.le_succ
    have hT : IsClosed[t (m + 1)] (R m ∩ R (m + 1)) := by
      let _ := t (m + 1)
      exact (isClosed_of_le hle (hR m)).inter (hR (m + 1))
    have hH : ∀ i, IsClosed[t (m + 1)] (F i ∩ R (m + 1)) := fun i ↦ by
      let _ := t (m + 1)
      exact (isClosed_of_le hle (hFc i)).inter (hR (m + 1))
    obtain ⟨F', hF'c, hF'sub, hF'cov, hF'ord, hseam⟩ :=
      @exists_closed_extension X (t (m + 1)) (hnorm (m + 1)) n (hdim (m + 1)) (R (m + 1))
        (R m ∩ R (m + 1)) (hR (m + 1)) hT inter_subset_right k (fun i ↦ V i (m + 1))
        (fun i ↦ F i ∩ R (m + 1)) (fun i ↦ hV i (m + 1)) (hRV (m + 1)) hH
        (fun i x hx ↦ ⟨((hFsub i) hx.1).1, hx.2⟩)
        (fun i x hx ↦ hVmono i m.le_succ ((hFsub i) hx.1).2)
        (fun x hx ↦ by
          obtain ⟨i, hi⟩ := mem_iUnion.1 (hFcov hx.1)
          exact mem_iUnion.2 ⟨i, hi, hx.2⟩)
        (fun x ↦ (ncard_le_ncard (fun i hi ↦ (show x ∈ F i ∩ R (m + 1) from hi).1)
          (toFinite _)).trans (hFord x))
    refine ⟨F', ⟨hF'c, hF'sub, hF'cov, hF'ord⟩, fun x hx ↦ ?_⟩
    refine (ncard_le_ncard ?_ (toFinite _)).trans (hseam x hx)
    intro i hi
    rcases hi with h | h
    · exact Or.inl ⟨h, hx.2⟩
    · exact Or.inr h
  have init : ∃ F : Fin k → Set X, StageOK t R V n 0 F := by
    obtain ⟨S, hSc, hSsub, hScov, hSord⟩ :=
      @exists_closed_shrink_rel X (t 0) (hnorm 0) n (hdim 0) (R 0) (hR 0) k (fun i ↦ V i 0)
        (fun i ↦ hV i 0) (hRV 0)
    exact ⟨S, hSc, hSsub, hScov, hSord⟩
  obtain ⟨F0, hF0⟩ := init
  choose! nxt hnxt using step
  let F : ℕ → Fin k → Set X := fun m ↦ Nat.rec F0 (fun j Fj ↦ nxt j Fj) m
  have hFs : ∀ m, F (m + 1) = nxt m (F m) := fun _ ↦ rfl
  have hFok : ∀ m, StageOK t R V n m (F m) := by
    intro m
    induction m with
    | zero => exact hF0
    | succ m ih => rw [hFs]; exact (hnxt m (F m) ih).1
  exact ⟨F, hFok, fun m x hx ↦ by rw [hFs]; exact (hnxt m (F m) (hFok m)).2 x hx⟩

/-- **Covering dimension of the supremum of a decreasing sequence of topologies.** If
`t (m + 1) ≤ t m` for all `m`, each `t m` is metrizable with covering dimension at most `n`,
and the supremum `⨅ m, t m` is normal, then it has covering dimension at most `n`. -/
theorem coveringDimLe_iInf_of_antitone {n : ℕ} (t : ℕ → TopologicalSpace X)
    (hmono : ∀ m, t (m + 1) ≤ t m) (hmet : ∀ m, @MetrizableSpace X (t m))
    (hdim : ∀ m, @OpenProblems.CoveringDimLe n X (t m))
    (hnorm : @NormalSpace X (⨅ m, t m)) : @OpenProblems.CoveringDimLe n X (⨅ m, t m) := by
  have ht : Antitone t := antitone_nat_of_succ_le hmono
  have hτ : ∀ m, (⨅ m, t m) ≤ t m := iInf_le t
  intro k U hUo hUcov
  -- the `t m`-interiors of the members of the cover
  let V : Fin k → ℕ → Set X := fun i m ↦ @interior X (t m) (U i)
  have hV : ∀ i m, IsOpen[t m] (V i m) := fun i m ↦ @isOpen_interior X (t m) _
  have hVU : ∀ i m, V i m ⊆ U i := fun i m ↦ @interior_subset X (t m) _
  have hVmono : ∀ i, Monotone (V i) := fun i a b hab ↦
    @interior_maximal X (t b) _ _ (hVU i a) (isOpen_of_le (ht hab) (hV i a))
  let O : ℕ → Set X := fun m ↦ ⋃ i, V i m
  have hO : ∀ m, IsOpen[t m] (O m) := fun m ↦ @isOpen_iUnion X _ (t m) _ fun i ↦ hV i m
  have hOmono : Monotone O := fun a b hab ↦ iUnion_mono fun i ↦ hVmono i hab
  have hOcov : ⋃ m, O m = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hUcov ▸ mem_univ x)
    obtain ⟨m, hm⟩ := exists_mem_interior_of_isOpen_iInf t ht (hUo i) hi
    exact mem_iUnion.2 ⟨m, mem_iUnion.2 ⟨i, hm⟩⟩
  obtain ⟨K, C, hK, hC, hKC, hCK, hCO, hKcov⟩ := exists_exhaustion t ht hmet O hO hOmono hOcov
  -- the rings
  let R : ℕ → Set X := fun m ↦ C m ∩ ⋂ (j : ℕ) (_ : j < m), (K j)ᶜ
  have hR : ∀ m, IsClosed[t m] (R m) := by
    intro m
    let _ := t m
    exact (hC m).inter (isClosed_iInter fun j ↦ isClosed_iInter fun hj ↦
      (isOpen_of_le (ht (le_of_lt hj)) (hK j)).isClosed_compl)
  have hRcov : ∀ x, ∃ m, x ∈ R m := by
    intro x
    have hex : ∃ m, x ∈ C m := by
      obtain ⟨m, hm⟩ := mem_iUnion.1 (hKcov ▸ mem_univ x)
      exact ⟨m, hKC m hm⟩
    classical
    refine ⟨Nat.find hex, Nat.find_spec hex, mem_iInter₂.2 fun j hj hxj ↦ ?_⟩
    exact Nat.find_min hex hj (hKC j hxj)
  have hRdisj : ∀ m m' x, m + 2 ≤ m' → x ∈ R m → x ∉ R m' := by
    intro m m' x hmm' hx hx'
    exact mem_iInter₂.1 hx'.2 (m + 1) (by omega) (hCK m hx.1)
  have hKR : ∀ m m' x, m < m' → x ∈ K m → x ∉ R m' := fun m m' x hmm' hx hx' ↦
    mem_iInter₂.1 hx'.2 m hmm' hx
  have hRV : ∀ m, R m ⊆ ⋃ i, V i m := fun m x hx ↦ hCO m hx.1
  have hnorm' : ∀ m, @NormalSpace X (t m) := fun m ↦ by
    let _ := t m
    have _ := hmet m
    infer_instance
  have hdim' : ∀ m, @TopologyByExample.CoveringDimLe X (t m) n := fun m ↦
    @coveringDimLe_shrink_of_coveringDimLe X (t m) n (hdim m)
  obtain ⟨F, hFok, hFseam⟩ := exists_stages t ht hnorm' hdim' R hR V hV hVmono hRV
  -- the glued closed cover
  let E : Fin k → Set X := fun i ↦ ⋃ m, F m i
  have hFR : ∀ m i, F m i ⊆ R m := fun m i x hx ↦ ((hFok m).2.1 i hx).1
  have hEc : ∀ i, IsClosed[⨅ m, t m] (E i) := by
    intro i
    refine @LocallyFinite.isClosed_iUnion ℕ X (⨅ m, t m) _ ?_
      fun m ↦ isClosed_of_le (hτ m) ((hFok m).1 i)
    intro x
    obtain ⟨m₀, hm₀⟩ := mem_iUnion.1 (hKcov ▸ mem_univ x)
    refine ⟨K m₀, @IsOpen.mem_nhds X (⨅ m, t m) _ _ (isOpen_of_le (hτ m₀) (hK m₀)) hm₀,
      (finite_Iic m₀).subset fun m hm ↦ ?_⟩
    obtain ⟨y, hyF, hyK⟩ := hm
    by_contra hlt
    exact hKR m₀ m y (lt_of_not_ge hlt) hyK (hFR m i hyF)
  have hEU : ∀ i, E i ⊆ U i := fun i ↦ iUnion_subset fun m x hx ↦
    hVU i m ((hFok m).2.1 i hx).2
  have hEcov : ∀ x, ∃ i, x ∈ E i := by
    intro x
    obtain ⟨m, hm⟩ := hRcov x
    obtain ⟨i, hi⟩ := mem_iUnion.1 ((hFok m).2.2.1 hm)
    exact ⟨i, mem_iUnion.2 ⟨m, hi⟩⟩
  have hEord : ∀ x, {i : Fin k | x ∈ E i}.ncard ≤ n + 1 := by
    intro x
    classical
    have hex : ∃ m, x ∈ R m := hRcov x
    set m₀ := Nat.find hex with hm₀def
    have hx₀ : x ∈ R m₀ := Nat.find_spec hex
    have hrange : ∀ m i, x ∈ F m i → m = m₀ ∨ m = m₀ + 1 := by
      intro m i hxm
      have hxR := hFR m i hxm
      have h1 : m₀ ≤ m := Nat.find_min' hex hxR
      have h2 : m ≤ m₀ + 1 := by
        by_contra h
        exact hRdisj m₀ m x (by omega) hx₀ hxR
      omega
    by_cases h1 : x ∈ R (m₀ + 1)
    · refine (ncard_le_ncard ?_ (toFinite _)).trans (hFseam m₀ x ⟨hx₀, h1⟩)
      intro i hi
      obtain ⟨m, hm⟩ := mem_iUnion.1 hi
      rcases hrange m i hm with rfl | rfl
      · exact Or.inl hm
      · exact Or.inr hm
    · refine (ncard_le_ncard ?_ (toFinite _)).trans ((hFok m₀).2.2.2 x)
      intro i hi
      obtain ⟨m, hm⟩ := mem_iUnion.1 hi
      rcases hrange m i hm with rfl | rfl
      · exact hm
      · exact absurd (hFR _ i hm) h1
  -- swell in the normal space `(X, ⨅ m, t m)`
  obtain ⟨G, hGo, hEG, hGU, hGord⟩ :=
    @exists_open_swelling_order X (⨅ m, t m) hnorm k (n + 1) E U hEc hUo hEU hEord
  refine ⟨k, G, fun j ↦ ⟨hGo j, j, fun x hx ↦ hGU j ((@subset_closure X (⨅ m, t m) (G j)) hx)⟩,
    ?_, fun x ↦ ?_⟩
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨i, hi⟩ := hEcov x
    exact mem_iUnion.2 ⟨i, hEG i hi⟩
  · exact (ncard_le_ncard (fun i hi ↦ (@subset_closure X (⨅ m, t m) (G i)) hi) (toFinite _)).trans
      (hGord x)

/-- **B1.** The supremum of a decreasing sequence of metrizable topologies of covering
dimension at most `1` has covering dimension at most `1`, provided it is normal. -/
theorem coveringDimLe_one_iInf_of_antitone (t : ℕ → TopologicalSpace X)
    (hmono : ∀ m, t (m + 1) ≤ t m) (hmet : ∀ m, @MetrizableSpace X (t m))
    (hdim : ∀ m, @OpenProblems.CoveringDimLe 1 X (t m))
    (hnorm : @NormalSpace X (⨅ m, t m)) : @OpenProblems.CoveringDimLe 1 X (⨅ m, t m) :=
  coveringDimLe_iInf_of_antitone t hmono hmet hdim hnorm

end TopologyByExample.OpenProblems.Solutions.TbeOp1242
