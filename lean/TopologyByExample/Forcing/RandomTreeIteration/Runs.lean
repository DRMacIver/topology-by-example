/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomTreeIteration.Step
import TopologyByExample.Forcing.Constructible.Axioms
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Layer014
import TopologyByExample.Forcing.Layer028
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.Sacks.Tree
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive

/-!
# Long constant runs

Let `x_ξ` for `ξ < ω₁` be a sequence of points of Cantor space. It has long runs if for every
unbounded set `Y ⊆ ω₁`, every `k` and each `b < 2` there is some `n ≥ k` such that for each `m` one
of the `x_ξ` with `ξ ∈ Y` is constant with value `b` on the interval from `n` to `m`.

This property is an instance of catching families with spines. It holds for a sequence with terms in
a Luzin set, and it implies that `𝔟 = 𝔰 = ℵ₁`.

* The function which sends `n` to the least `i ≥ n` with `x_ξ(i) = 1` exceeds each given bound at
  `n` when `x_ξ` vanishes on a long interval starting at `n`.
* If an infinite set `A` is not split by any of the sets `{i | x_ξ(i) = 1}`, then uncountably many
  `x_ξ` have the same constant value on a set `A \ k`. This contradicts the existence of a run of
  the other value which contains a point of `A \ k`.

The rows of the relation of initial segments of a sequence of reals also have spines.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The sequence `x` of points of Cantor space has long constant runs in the model `N`. -/
@[expose] def HasRuns (N : Set ZFSet.{u}) [TransitiveModel N] (x : ZFSet.{u}) : Prop :=
  ∀ Y ∈ N, Y ⊆ aleph1In N → (∀ β ∈ aleph1In N, ∃ ξ ∈ Y, β ∈ ξ) → ∀ k ∈ ZFSet.omega,
    ∀ b ∈ zfNat.{u} 2, ∃ n ∈ ZFSet.omega, k ⊆ n ∧ ∀ m ∈ ZFSet.omega, ∃ ξ ∈ Y, ∃ y,
      ZFSet.pair ξ y ∈ x ∧ ∀ i ∈ m, n ⊆ i → ZFSet.pair i b ∈ y

/-- The intervals on which the terms of a sequence have the constant value `b`. -/
@[expose] noncomputable def runs (W x b : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun ξ p ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ m ∈ ZFSet.omega.{u}, p = ZFSet.pair n m ∧
    ∃ y ∈ ran x, ZFSet.pair ξ y ∈ x ∧ ∀ i ∈ m, n ⊆ i → ZFSet.pair i b ∈ y)
      W (ZFSet.prod ZFSet.omega ZFSet.omega)

/-- The sets of all intervals which start at a given number `n ≥ k`. -/
@[expose] noncomputable def starts (N : Set ZFSet.{u}) [TransitiveModel N] (k : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun e ↦ ∃ n ∈ ZFSet.omega.{u}, k ⊆ n ∧ (∀ m ∈ ZFSet.omega.{u}, ZFSet.pair n m ∈ e) ∧
    ∀ z ∈ e, ∃ m ∈ ZFSet.omega.{u}, z = ZFSet.pair n m)
      (powersetIn N (ZFSet.prod ZFSet.omega ZFSet.omega))

/-- An interval is in the row of `ξ` when the term `ξ` has the value `b` on it. -/
theorem mem_runs {W x b ξ n m : ZFSet.{u}} : ZFSet.pair ξ (ZFSet.pair n m) ∈ runs W x b ↔
    ξ ∈ W ∧ n ∈ ZFSet.omega ∧ m ∈ ZFSet.omega ∧
      ∃ y, ZFSet.pair ξ y ∈ x ∧ ∀ i ∈ m, n ⊆ i → ZFSet.pair i b ∈ y := by
  rw [runs, Filling.pair_mem_pairSep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨h1, -, n', hn, m', hm, he, y, -, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨h1, hn, hm, y, h⟩
  · rintro ⟨h1, hn, hm, y, hy, h⟩
    exact ⟨h1, ⟨hn, hm⟩, n, hn, m, hm, rfl, y, mem_ran.mpr ⟨ξ, hy⟩, hy, h⟩

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- The relation given by the constant runs belongs to the model. -/
theorem runs_mem {W x b : ZFSet.{u}} (hW : W ∈ N) (hx : x ∈ N) (hb : b ∈ N) : runs W x b ∈ N :=
  pairSep_mem (((PureDelta0.bex 2 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 3).and
    (PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 3 0 6).and (PureDelta0.ball 1
      ((PureDelta0.subset 3 0).imp (PureDelta0.pair_mem 0 8 1)))))))).toDefinable2 (M := N)
        [ZFSet.omega, x, b] (by simp [omega_mem, hx, hb])).of_iff fun _ _ ↦ Iff.rfl)
          hW (prod_mem omega_mem omega_mem)

/-- The families of intervals belong to the model. -/
theorem starts_mem {k : ZFSet.{u}} (hk : k ∈ ZFSet.omega) : starts N k ∈ N :=
  sep_mem_of_definable (((PureDelta0.bex 1 ((PureDelta0.subset 3 0).and ((PureDelta0.ball 2
    (PureDelta0.pair_mem 1 0 2)).and (PureDelta0.ball 1 (PureDelta0.bex 3
      (PureDelta0.isPair 2 0 1)))))).toDefinable1 (M := N) [ZFSet.omega, k] (by
        simp [omega_mem, trans omega_mem hk])).of_iff fun _ _ ↦ Iff.rfl)
          (powersetIn_mem (prod_mem omega_mem omega_mem))

/-- Members of the families consist of pairs of numbers. -/
theorem subset_of_mem_starts {k e : ZFSet.{u}} (he : e ∈ starts N k) :
    e ⊆ ZFSet.prod ZFSet.omega ZFSet.omega :=
  ((mem_powersetIn (prod_mem omega_mem omega_mem)).mp (ZFSet.mem_sep.mp he).1).2

/-- The intervals starting at `n` have a spine. -/
theorem spined_runs {W x b k : ZFSet.{u}} :
    Spined N W (ZFSet.prod ZFSet.omega ZFSet.omega) (runs W x b) (starts N k) := by
  intro e he
  obtain ⟨n, hn, -, h1, h2⟩ := (ZFSet.mem_sep.mp he).2
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  obtain ⟨σ, hσ, hσf, hσs⟩ := exists_selector_of_definable (M := N) (I := ZFSet.omega)
    (B := ZFSet.prod ZFSet.omega ZFSet.omega) (P := fun m p ↦ p = ZFSet.pair n m) hω
    (prod_mem hω hω) (((PureDelta0.isPair 2 0 1).toDefinable2 (M := N) [n]
      (by simp [trans hω hn])).of_iff fun _ _ ↦ Iff.rfl)
    fun m hm ↦ ⟨_, ZFSet.pair_mem_prod.mpr ⟨hn, hm⟩, rfl⟩
  refine ⟨σ, hσ, hσf, fun k hk ↦ (hσs k hk).symm ▸ h1 k hk, fun i hi ↦ ?_⟩
  obtain ⟨m, hm, rfl⟩ := h2 i hi
  refine ⟨m, hm, fun j hj hmj ξ hξ hr ↦ ?_⟩
  rw [hσs j hj, mem_runs] at hr
  obtain ⟨h3, h4, -, y, hy, h5⟩ := hr
  exact mem_runs.mpr ⟨h3, h4, hm, y, hy, fun i hi ↦ h5 i (hmj hi)⟩

/-- A sequence has long runs if the relations of its runs catch the families of intervals. -/
theorem hasRuns_of_catches {N₀ : Set ZFSet.{u}} [TransitiveModel N₀] {x : ZFSet.{u}}
    (h : ∀ k ∈ ZFSet.omega, ∀ b ∈ zfNat.{u} 2,
      Catches (aleph1In N) (runs (aleph1In N) x b) (starts N₀ k) N) : HasRuns N x := by
  intro Y hY hYW hu k hk b hb
  obtain ⟨e, he, hc⟩ := h k hk b hb Y hY hYW hu
  obtain ⟨n, hn, hkn, h1, -⟩ := (ZFSet.mem_sep.mp he).2
  refine ⟨n, hn, hkn, fun m hm ↦ ?_⟩
  obtain ⟨ξ, hξ, hr⟩ := hc _ (h1 m hm)
  exact ⟨ξ, hξ, (mem_runs.mp hr).2.2.2⟩

/-- A finite sequence has an extension of any length by a constant value. -/
private theorem exists_const_extension {s b : ZFSet.{u}} (hs : s ∈ rndBinSeqs.{u})
    (hb : b ∈ zfNat.{u} 2) (m : ℕ) : ∃ t ∈ rndBinSeqs.{u}, s ⊆ t ∧ zfNat.{u} m ⊆ dom t ∧
      ∀ i ∈ dom t, i ∉ dom s → ZFSet.pair i b ∈ t := by
  induction m with
  | zero => exact ⟨s, hs, fun _ h ↦ h, fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
      fun _ h h' ↦ (h' h).elim⟩
  | succ m ih =>
    obtain ⟨t, ht, hst, hmt, hc⟩ := ih
    have htF := rndBinSeqs_subset_finSeqs ht
    have hbω : b ∈ ZFSet.omega.{u} := isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hb
    refine ⟨snoc t b, snoc_mem_rndBinSeqs ht hb, fun _ h ↦ subset_snoc _ _ (hst h),
      fun i hi ↦ ?_, fun i hi his ↦ ?_⟩
    · rw [dom_snoc htF hbω]
      obtain ⟨l, hl⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega htF)
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _
        (zfNat_mem_omega (m + 1)) hi)
      rw [hl] at hmt ⊢
      change zfNat j ∈ zfNat (l + 1)
      rw [zfNat_mem_iff] at hi ⊢
      have := zfNat_subset_iff.mp hmt
      omega
    · rw [dom_snoc htF hbω] at hi
      rcases ZFSet.mem_insert_iff.mp hi with rfl | hi
      · exact mem_snoc.mpr (.inl rfl)
      · exact subset_snoc _ _ (hc i hi his)

/-- If the initial segments of a sequence catch the cones, then the relations of its runs catch the
families of intervals. -/
theorem Catches.runs {x : ZFSet.{u}} (h : Catches (aleph1In N) (segments (aleph1In N) x) cones N)
    {k b : ZFSet.{u}} (hk : k ∈ ZFSet.omega) (hb : b ∈ zfNat.{u} 2) :
    Catches (aleph1In N) (runs (aleph1In N) x b) (starts N k) N := by
  intro Y hY hYW hu
  obtain ⟨e, he, hc⟩ := h Y hY hYW hu
  obtain ⟨s, hs, hse⟩ := (ZFSet.mem_sep.mp he).2
  obtain ⟨l, hl⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega (rndBinSeqs_subset_finSeqs hs))
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  have hn := zfNat_mem_omega.{u} (max k l)
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  refine ⟨ZFSet.prod {zfNat (max k l)} ZFSet.omega, ZFSet.mem_sep.mpr ⟨(mem_powersetIn
    (prod_mem hω hω)).mpr ⟨prod_mem (singleton_mem (trans hω hn)) hω, fun z hz ↦ ?_⟩, _, hn,
      zfNat_subset_iff.mpr (le_max_left k l), fun m hm ↦ ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.mem_singleton.mpr rfl, hm⟩, fun z hz ↦ ?_⟩, fun z hz ↦ ?_⟩
  all_goals obtain ⟨n, hn', m, hm, rfl⟩ := ZFSet.mem_prod.mp hz
  all_goals obtain rfl := ZFSet.mem_singleton.mp hn'
  · exact ZFSet.pair_mem_prod.mpr ⟨hn, hm⟩
  · exact ⟨m, hm, rfl⟩
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨t, ht, hst, hmt, htc⟩ := exists_const_extension hs hb m
  obtain ⟨ξ, hξ, hr⟩ := hc t (hse t ht hst)
  obtain ⟨hξW, -, y, hy, hty⟩ := mem_segments.mp hr
  refine ⟨ξ, hξ, mem_runs.mpr ⟨hξW, hn, hm, y, hy, fun i hi hni ↦
    hty (htc i (hmt hi) fun his ↦ ?_)⟩⟩
  rw [hl] at his
  exact ZFSet.mem_irrefl _ (hni (zfNat_subset_iff.mpr (le_max_right k l) his))

section Cardinals

variable {x : ZFSet.{u}}

/-- Uncountably many terms of a sequence with long runs take the value `1` infinitely often. -/
private theorem HasRuns.exists_good (h : HasRuns N x) (hx : x ∈ N)
    (hxf : ZFSet.IsFunc (aleph1In N) (cantorRealsIn N) x) :
    ∃ A ∈ N, A ⊆ aleph1In N ∧ (∀ β ∈ aleph1In N, ∃ ξ ∈ A, β ∈ ξ) ∧ ∀ ξ ∈ A,
      ∃ y ∈ cantorRealsIn N, ZFSet.pair ξ y ∈ x ∧
        ∀ k ∈ ZFSet.omega, ∃ i ∈ ZFSet.omega, k ⊆ i ∧ ZFSet.pair i (zfNat.{u} 1) ∈ y := by
  have hW := aleph1In_mem (M := N)
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have h1N : zfNat.{u} 1 ∈ N := trans hω (zfNat_mem_omega 1)
  have hxi := isFunction_of_isFunc hxf
  have hxr {ξ y : ZFSet.{u}} (h : ZFSet.pair ξ y ∈ x) := ZFSet.pair_mem_prod.mp (hxf.1 h)
  let A := ZFSet.sep (fun ξ ↦ ∃ y ∈ ran x, ZFSet.pair ξ y ∈ x ∧ ∀ k ∈ ZFSet.omega.{u},
    ∃ i ∈ ZFSet.omega.{u}, k ⊆ i ∧ ZFSet.pair i (zfNat.{u} 1) ∈ y) (aleph1In N)
  have hA : A ∈ N := sep_mem_of_definable (((PureDelta0.bex_ran 1 ((PureDelta0.pair_mem 1 0 2).and
    (PureDelta0.ball 3 (PureDelta0.bex 4 ((PureDelta0.subset 1 0).and
      (PureDelta0.pair_mem 0 6 2)))))).toDefinable1 (M := N) [x, ZFSet.omega, zfNat 1]
        (by simp [hx, hω, h1N])).of_iff fun _ _ ↦ Iff.rfl) hW
  refine ⟨A, hA, ZFSet.sep_subset, ?_, fun ξ hξ ↦ ?_⟩
  swap
  · obtain ⟨-, y, -, hy, h⟩ := ZFSet.mem_sep.mp hξ
    exact ⟨y, (hxr hy).2, hy, h⟩
  by_contra! hno
  obtain ⟨β, hβ, hb⟩ := hno
  have hR : Definable2 N (fun k ξ ↦ ∀ y ∈ ran x, ZFSet.pair ξ y ∈ x → ∀ i ∈ ZFSet.omega.{u},
      k ⊆ i → ZFSet.pair i (zfNat.{u} 1) ∉ y) :=
    ((PureDelta0.ball_ran 2 ((PureDelta0.pair_mem 2 0 3).imp (PureDelta0.ball 4
      ((PureDelta0.subset 2 0).imp (PureDelta0.pair_mem 0 6 1).not)))).toDefinable2 (M := N)
        [x, ZFSet.omega, zfNat 1] (by simp [hx, hω, h1N])).of_iff fun _ _ ↦ Iff.rfl
  have ho := isOrdinal_aleph1In (M := N)
  obtain ⟨k, hk, hku⟩ := exists_unbounded_piece (N := N) hω isCountableIn_omega
    (sdiff_mem hW hA) hR (fun γ hγ ↦ by
      obtain ⟨δ, hδ, hβδ, hγδ⟩ : ∃ δ ∈ aleph1In N, β ∈ δ ∧ γ ∈ δ := by
        rcases (ho.mem hβ).mem_trichotomous (ho.mem hγ) with h | rfl | h
        · exact ⟨_, (isLimitOrdinal_aleph1In (M := N)).2.2 γ hγ, ZFSet.mem_insert_of_mem _ h,
            ZFSet.mem_insert _ _⟩
        · exact ⟨_, (isLimitOrdinal_aleph1In (M := N)).2.2 β hβ, ZFSet.mem_insert _ _,
            ZFSet.mem_insert _ _⟩
        · exact ⟨_, (isLimitOrdinal_aleph1In (M := N)).2.2 β hβ, ZFSet.mem_insert _ _,
            ZFSet.mem_insert_of_mem _ h⟩
      exact ⟨δ, ZFSet.mem_sdiff.mpr ⟨hδ, fun h ↦ hb δ h hβδ⟩, hγδ⟩)
    (fun _ h ↦ (ZFSet.mem_sdiff.mp h).1) fun ξ hξ ↦ by
      obtain ⟨hξ, hξA⟩ := ZFSet.mem_sdiff.mp hξ
      obtain ⟨y, hy, -⟩ := hxf.2 ξ hξ
      by_contra! hno
      refine hξA (ZFSet.mem_sep.mpr ⟨hξ, y, mem_ran.mpr ⟨ξ, hy⟩, hy, fun k hk ↦ ?_⟩)
      obtain ⟨y', -, hy', i, hi, hki, h⟩ := hno k hk
      exact ⟨i, hi, hki, hxi.2 _ _ _ hy' hy ▸ h⟩
  obtain ⟨n, hn, hkn, hr⟩ := h _ (sep_mem_of_definable
    (.of_iff (hR.spec (trans hω hk)) fun _ _ ↦ Iff.rfl) (sdiff_mem hW hA))
    (fun _ h ↦ (ZFSet.mem_sdiff.mp (ZFSet.mem_sep.mp h).1).1) (fun γ hγ ↦ by
      obtain ⟨ξ, hξ, h1, h2⟩ := hku γ hγ
      exact ⟨ξ, ZFSet.mem_sep.mpr ⟨hξ, h1⟩, h2⟩) k hk _ (mem_zfNat_two.mpr (.inr rfl))
  obtain ⟨ξ, hξ, y, hy, hc⟩ := hr _ (ZFSet.omega_succ hn)
  exact (ZFSet.mem_sep.mp hξ).2 y (mem_ran.mpr ⟨ξ, hy⟩) hy n hn hkn
    (hc n (ZFSet.mem_insert _ _) fun _ h ↦ h)

/-- An injective definable correspondence gives an injection. -/
private theorem injects_of_rel {R : ZFSet.{u} → ZFSet.{u} → Prop} {C X : ZFSet.{u}} (hC : C ∈ N)
    (hX : X ∈ N) (hR : Definable2 N R) (h : ∀ A ∈ C, ∃ x ∈ X, R A x)
    (hinj : ∀ A ∈ C, ∀ B ∈ C, ∀ x, R A x → R B x → A = B) : HasInjectionIn N C X := by
  obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable hC hX hR h
  refine ⟨F, hF, hFf, fun A hA B hB x _ hAx hBx ↦ hinj A hA B hB x ?_ ?_⟩
  · exact apply_eq_of_mem (isFunction_of_isFunc hFf) hAx ▸ hFs A hA
  · exact apply_eq_of_mem (isFunction_of_isFunc hFf) hBx ▸ hFs B hB

/-- The least element `i ≥ n` of the support of `y`. -/
private def Next (y n i : ZFSet.{u}) : Prop :=
  n ⊆ i ∧ ZFSet.pair i (zfNat.{u} 1) ∈ y ∧ ∀ j ∈ i, n ⊆ j → ZFSet.pair j (zfNat.{u} 1) ∉ y

private theorem Next.unique {y n i j : ZFSet.{u}} (hi : i ∈ ZFSet.omega) (hj : j ∈ ZFSet.omega)
    (h : Next y n i) (h' : Next y n j) : i = j := by
  rcases (isOrdinal_omega.mem hi).mem_trichotomous (isOrdinal_omega.mem hj) with h1 | h1 | h1
  exacts [(h'.2.2 i h1 h.1 h.2.1).elim, h1, (h.2.2 j h1 h'.1 h'.2.1).elim]

/-- A sequence with long runs shows that `𝔟 = ℵ₁`. -/
theorem HasRuns.boundingNumberEqAleph1In (h : HasRuns N x) (hx : x ∈ N)
    (hxf : ZFSet.IsFunc (aleph1In N) (cantorRealsIn N) x) : BoundingNumberEqAleph1In N := by
  classical
  have hW := aleph1In_mem (M := N)
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have h1N : zfNat.{u} 1 ∈ N := trans hω (zfNat_mem_omega 1)
  have hxi := isFunction_of_isFunc hxf
  obtain ⟨A, hA, hAW, hAu, hAg⟩ := h.exists_good hx hxf
  let R (f ξ : ZFSet.{u}) := ∃ y ∈ ran x, ZFSet.pair ξ y ∈ x ∧ ∀ n ∈ ZFSet.omega.{u},
    ∃ i ∈ ZFSet.omega.{u}, ZFSet.pair n i ∈ f ∧ Next y n i
  have hnext (y n i o : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ρ n ⊆ ρ i ∧
      ZFSet.pair (ρ i) (ρ o) ∈ ρ y ∧ ∀ j ∈ ρ i, ρ n ⊆ j → ZFSet.pair j (ρ o) ∉ ρ y) :=
    (PureDelta0.subset n i).and ((PureDelta0.pair_mem i o y).and (PureDelta0.ball i
      ((PureDelta0.subset (n + 1) 0).imp (PureDelta0.pair_mem 0 (o + 1) (y + 1)).not)))
  have hR : Definable2 N R :=
    ((PureDelta0.bex_ran 2 ((PureDelta0.pair_mem 2 0 3).and (PureDelta0.ball 4 (PureDelta0.bex 5
      ((PureDelta0.pair_mem 1 0 3).and (hnext 2 1 0 7)))))).toDefinable2 (M := N)
        [x, ZFSet.omega, zfNat 1] (by simp [hx, hω, h1N])).of_iff fun _ _ ↦ Iff.rfl
  have hRW : Definable1 N (fun f ↦ ∃ ξ ∈ aleph1In N, R f ξ) :=
    (DefinablePred.bex_const trans hW (hR.reindex (fun | 0 => 1 | _ => 0))).of_iff
      fun _ _ ↦ Iff.rfl
  have hF := sep_mem_of_definable hRW (omegaFunsIn_mem (M := N))
  refine ⟨_, hF, injects_of_rel hF hW hR (fun f hf ↦ (ZFSet.mem_sep.mp hf).2)
    fun f hf g hg ξ hfξ hgξ ↦ ?_, ZFSet.sep_subset, fun g hg ↦ ?_⟩
  · obtain ⟨-, hff⟩ := mem_omegaFunsIn.mp (ZFSet.mem_sep.mp hf).1
    obtain ⟨-, hgf⟩ := mem_omegaFunsIn.mp (ZFSet.mem_sep.mp hg).1
    obtain ⟨y, -, hy, h1⟩ := hfξ
    obtain ⟨y', -, hy', h2⟩ := hgξ
    obtain rfl := hxi.2 _ _ _ hy hy'
    have hsub {f g : ZFSet.{u}} (hff : ZFSet.IsFunc ZFSet.omega ZFSet.omega f)
        (h1 : ∀ n ∈ ZFSet.omega.{u}, ∃ i ∈ ZFSet.omega.{u}, ZFSet.pair n i ∈ f ∧ Next y n i)
        (h2 : ∀ n ∈ ZFSet.omega.{u}, ∃ i ∈ ZFSet.omega.{u}, ZFSet.pair n i ∈ g ∧ Next y n i) :
        f ⊆ g := fun z hz ↦ by
      obtain ⟨n, hn, i, hi, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
      obtain ⟨i', hi', h3, h4⟩ := h1 n hn
      obtain ⟨j, hj, h5, h6⟩ := h2 n hn
      rwa [(isFunction_of_isFunc hff).2 _ _ _ hz h3, h4.unique hi' hj h6]
    exact ZFSet.ext fun z ↦ ⟨fun h ↦ hsub hff h1 h2 h, fun h ↦ hsub hgf h2 h1 h⟩
  by_contra! hno
  obtain ⟨hgN, hgf⟩ := mem_omegaFunsIn.mp hg
  have hgp {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) : ZFSet.pair n (apply g n) ∈ g :=
    pair_apply_mem (isFunction_of_isFunc hgf) ((dom_eq_of_isFunc hgf).symm ▸ hn)
  have hQ : Definable2 N (fun K ξ ↦ ∀ n ∈ ZFSet.omega.{u}, K ⊆ n → ∃ y ∈ ran x,
      ZFSet.pair ξ y ∈ x ∧ ∃ v ∈ ZFSet.omega.{u}, ZFSet.pair n v ∈ g ∧ ∃ i ∈ ZFSet.omega.{u},
        i ⊆ v ∧ n ⊆ i ∧ ZFSet.pair i (zfNat.{u} 1) ∈ y) :=
    ((PureDelta0.ball 2 ((PureDelta0.subset 1 0).imp (PureDelta0.bex_ran 4
      ((PureDelta0.pair_mem 3 0 5).and (PureDelta0.bex 4 ((PureDelta0.pair_mem 2 0 8).and
        (PureDelta0.bex 5 ((PureDelta0.subset 0 1).and ((PureDelta0.subset 3 0).and
          (PureDelta0.pair_mem 0 8 2)))))))))).toDefinable2 (M := N) [ZFSet.omega, x, zfNat 1, g]
            (by simp [hx, hω, h1N, hgN])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨K, hK, hKu⟩ := exists_unbounded_piece (N := N) hω isCountableIn_omega hA hQ hAu hAW
    fun ξ hξ ↦ by
      obtain ⟨y, hyc, hy, hyi⟩ := hAg ξ hξ
      have hyN : y ∈ N := (mem_cantorRealsIn.mp hyc).1
      obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable (M := N) (P := Next y) hω hω
        (((hnext 2 0 1 3).toDefinable2 (M := N) [y, zfNat 1] (by simp [hyN, h1N])).of_iff
          fun _ _ ↦ Iff.rfl) fun n hn ↦ by
        have hex : ∃ i : ℕ, n ⊆ zfNat i ∧ ZFSet.pair (zfNat i) (zfNat.{u} 1) ∈ y := by
          obtain ⟨i, hi, h1, h2⟩ := hyi n hn
          obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
          exact ⟨i, h1, h2⟩
        refine ⟨_, zfNat_mem_omega (Nat.find hex), (Nat.find_spec hex).1, (Nat.find_spec hex).2,
          fun j hj hnj h ↦ ?_⟩
        obtain ⟨j, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega _) hj)
        exact Nat.find_min hex (zfNat_mem_iff.mp hj) ⟨hnj, h⟩
      have hyx := mem_ran.mpr ⟨ξ, hy⟩
      obtain ⟨K, hK, hle⟩ := hno f (ZFSet.mem_sep.mpr ⟨mem_omegaFunsIn.mpr ⟨hf, hff⟩, ξ, hAW hξ, y,
        hyx, hy, fun n hn ↦ ⟨_, apply_mem_codomain hff hn, pair_apply_mem (isFunction_of_isFunc hff)
          ((dom_eq_of_isFunc hff).symm ▸ hn), hfs n hn⟩⟩)
      exact ⟨K, hK, fun n hn hKn ↦ ⟨y, hyx, hy, _, apply_mem_codomain hgf hn, hgp hn, _,
        apply_mem_codomain hff hn, hle n hn hKn, (hfs n hn).1, (hfs n hn).2.1⟩⟩
  obtain ⟨n, hn, hKn, hr⟩ := h _ (sep_mem_of_definable
    (.of_iff (hQ.spec (trans hω hK)) fun _ _ ↦ Iff.rfl) hA)
    (fun _ h ↦ hAW (ZFSet.mem_sep.mp h).1) (fun γ hγ ↦ by
      obtain ⟨ξ, hξ, h1, h2⟩ := hKu γ hγ
      exact ⟨ξ, ZFSet.mem_sep.mpr ⟨hξ, h1⟩, h2⟩) K hK _ (mem_zfNat_two.mpr (.inl rfl))
  have hv := apply_mem_codomain hgf hn
  obtain ⟨ξ, hξ, y, hy, hc⟩ := hr _ (ZFSet.omega_succ hv)
  obtain ⟨y', -, hy', v, -, hv', i, hi, hiv, hni, hi1⟩ := (ZFSet.mem_sep.mp hξ).2 n hn hKn
  obtain rfl := hxi.2 _ _ _ hy hy'
  obtain rfl := (isFunction_of_isFunc hgf).2 _ _ _ (hgp hn) hv'
  have hi0 := hc i (by
    obtain ⟨a, ha⟩ := mem_omega_iff.mp hi
    obtain ⟨b, hb⟩ := mem_omega_iff.mp hv
    rw [ha, hb] at hiv ⊢
    change zfNat a ∈ zfNat (b + 1)
    exact zfNat_mem_iff.mpr (Nat.lt_succ_of_le (zfNat_subset_iff.mp hiv))) hni
  have hyf := isFunction_of_isFunc (mem_cantorRealsIn.mp (ZFSet.pair_mem_prod.mp (hxf.1 hy)).2).2
  exact empty_ne_zfNat_one (hyf.2 _ _ _ hi0 hi1)

/-- A sequence with long runs shows that `𝔰 = ℵ₁`. -/
theorem HasRuns.splittingNumberEqAleph1In (h : HasRuns N x) (hx : x ∈ N)
    (hxf : ZFSet.IsFunc (aleph1In N) (cantorRealsIn N) x) : SplittingNumberEqAleph1In N := by
  have hW := aleph1In_mem (M := N)
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have h1N : zfNat.{u} 1 ∈ N := trans hω (zfNat_mem_omega 1)
  have h2N : zfNat.{u} 2 ∈ N := trans hω (zfNat_mem_omega 2)
  have hxi := isFunction_of_isFunc hxf
  obtain ⟨A, hA, hAW, hAu, hAg⟩ := h.exists_good hx hxf
  let R (S ξ : ZFSet.{u}) := (∀ k ∈ ZFSet.omega.{u}, ∃ i ∈ S, k ∈ i) ∧ ∃ y ∈ ran x,
    ZFSet.pair ξ y ∈ x ∧ ∀ i ∈ ZFSet.omega.{u}, i ∈ S ↔ ZFSet.pair i (zfNat.{u} 1) ∈ y
  have hR : Definable2 N R :=
    (((PureDelta0.ball 3 (PureDelta0.bex 1 (PureDelta0.mem 1 0))).and (PureDelta0.bex_ran 2
      ((PureDelta0.pair_mem 2 0 3).and (PureDelta0.ball 4 ((PureDelta0.mem 0 2).iff
        (PureDelta0.pair_mem 0 6 1)))))).toDefinable2 (M := N) [x, ZFSet.omega, zfNat 1]
          (by simp [hx, hω, h1N])).of_iff fun _ _ ↦ Iff.rfl
  have hRW : Definable1 N (fun f ↦ ∃ ξ ∈ aleph1In N, R f ξ) :=
    (DefinablePred.bex_const trans hW (hR.reindex (fun | 0 => 1 | _ => 0))).of_iff
      fun _ _ ↦ Iff.rfl
  have hS := sep_mem_of_definable hRW (powersetIn_mem hω)
  have hSω {S : ZFSet.{u}} (h : S ∈ powersetIn N ZFSet.omega) := (mem_powersetIn hω).mp h
  refine ⟨_, hS, fun S hS ↦ ?_, injects_of_rel hS hW hR (fun f hf ↦ (ZFSet.mem_sep.mp hf).2)
    fun S hS T hT ξ hSξ hTξ ↦ ?_, fun B hB hBi ↦ ?_⟩
  · obtain ⟨hS, ξ, -, hi, -⟩ := ZFSet.mem_sep.mp hS
    exact ⟨(hSω hS).2, hi⟩
  · obtain ⟨-, y, -, hy, h1⟩ := hSξ
    obtain ⟨-, y', -, hy', h2⟩ := hTξ
    obtain rfl := hxi.2 _ _ _ hy hy'
    ext i
    exact ⟨fun hi ↦ (h2 i ((hSω (ZFSet.mem_sep.mp hS).1).2 hi)).mpr
      ((h1 i ((hSω (ZFSet.mem_sep.mp hS).1).2 hi)).mp hi), fun hi ↦
      (h1 i ((hSω (ZFSet.mem_sep.mp hT).1).2 hi)).mpr
        ((h2 i ((hSω (ZFSet.mem_sep.mp hT).1).2 hi)).mp hi)⟩
  by_contra! hno
  obtain ⟨hBN, hBω⟩ := hSω hB
  -- Uncountably many terms have the same constant value on a final segment of `B`.
  have hQ' (k ξ b w x' B' : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ y ∈ ran (ρ x'),
      ZFSet.pair (ρ ξ) y ∈ ρ x' ∧ ∀ a ∈ ρ B', ρ k ∈ a → ZFSet.pair a (ρ b) ∈ y) :=
    PureDelta0.bex_ran x' ((PureDelta0.pair_mem (ξ + 1) 0 (x' + 1)).and (PureDelta0.ball (B' + 1)
      ((PureDelta0.mem (k + 2) 0).imp (PureDelta0.pair_mem 0 (b + 2) 1))))
  let Q (k b ξ : ZFSet.{u}) := ∃ y ∈ ran x, ZFSet.pair ξ y ∈ x ∧
    ∀ a ∈ B, k ∈ a → ZFSet.pair a b ∈ y
  have hQ1 : Definable2 N (fun k ξ ↦ ∃ b ∈ zfNat.{u} 2, Q k b ξ) :=
    ((PureDelta0.bex 2 (hQ' 1 2 0 0 4 5)).toDefinable2 (M := N) [zfNat 2, x, B]
      (by simp [h2N, hx, hBN])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨k, hk, hku⟩ := exists_unbounded_piece (N := N) hω isCountableIn_omega hA hQ1 hAu hAW
    fun ξ hξ ↦ by
      obtain ⟨y, hyc, hy, hyi⟩ := hAg ξ hξ
      obtain ⟨hyN, hyf⟩ := mem_cantorRealsIn.mp hyc
      have hyx := mem_ran.mpr ⟨ξ, hy⟩
      let S := ZFSet.sep (fun i ↦ ZFSet.pair i (zfNat.{u} 1) ∈ y) ZFSet.omega
      have hSN : S ∈ N := sep_mem_of_definable (((PureDelta0.pair_mem 0 1 2).toDefinable1 (M := N)
        [zfNat 1, y] (by simp [h1N, hyN])).of_iff fun _ _ ↦ Iff.rfl) hω
      have hSm : S ∈ ZFSet.sep (fun f ↦ ∃ ξ ∈ aleph1In N, R f ξ) (powersetIn N ZFSet.omega) :=
        ZFSet.mem_sep.mpr ⟨(mem_powersetIn hω).mpr ⟨hSN, ZFSet.sep_subset⟩, ξ, hAW hξ,
          fun k hk ↦ by
            obtain ⟨i, hi, hki, h⟩ := hyi _ (ZFSet.omega_succ hk)
            exact ⟨i, ZFSet.mem_sep.mpr ⟨hi, h⟩, hki (ZFSet.mem_insert _ _)⟩,
          y, hyx, hy, fun i hi ↦ ZFSet.mem_sep.trans (and_iff_right hi)⟩
      by_cases hi : IsInfiniteSubOmega (B ∩ S)
      · have hn := hno S hSm hi
        obtain ⟨k, hk, hn⟩ : ∃ k ∈ ZFSet.omega.{u}, ∀ a ∈ B \ S, k ∉ a := by
          by_contra! h
          exact hn ⟨fun _ h ↦ hBω (ZFSet.mem_sdiff.mp h).1, h⟩
        refine ⟨k, hk, _, mem_zfNat_two.mpr (.inr rfl), y, hyx, hy, fun a ha hka ↦ ?_⟩
        by_contra h
        exact hn a (ZFSet.mem_sdiff.mpr ⟨ha, fun h' ↦ h (ZFSet.mem_sep.mp h').2⟩) hka
      · obtain ⟨k, hk, hn⟩ : ∃ k ∈ ZFSet.omega.{u}, ∀ a ∈ B ∩ S, k ∉ a := by
          by_contra! h
          exact hi ⟨fun _ h ↦ hBω (ZFSet.mem_inter.mp h).1, h⟩
        refine ⟨k, hk, _, mem_zfNat_two.mpr (.inl rfl), y, hyx, hy, fun a ha hka ↦ ?_⟩
        obtain ⟨b, hb, -⟩ := hyf.2 a (hBω ha)
        rcases mem_zfNat_two.mp (ZFSet.pair_mem_prod.mp (hyf.1 hb)).2 with rfl | rfl
        · exact hb
        · exact (hn a (ZFSet.mem_inter.mpr ⟨ha, ZFSet.mem_sep.mpr ⟨hBω ha, hb⟩⟩) hka).elim
  have hkN := trans hω hk
  have hY : ZFSet.sep (fun ξ ↦ ∃ b ∈ zfNat.{u} 2, Q k b ξ) A ∈ N :=
    sep_mem_of_definable (.of_iff (hQ1.spec hkN) fun _ _ ↦ Iff.rfl) hA
  have hQ2 : Definable2 N (fun b ξ ↦ Q k b ξ) :=
    ((hQ' 2 1 0 0 3 4).toDefinable2 (M := N) [k, x, B] (by simp [hkN, hx, hBN])).of_iff
      fun _ _ ↦ Iff.rfl
  obtain ⟨b, hb, hbu⟩ := exists_unbounded_piece (N := N) h2N
    (hasInjectionIn_of_subset h2N (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2))) hY hQ2
    (fun γ hγ ↦ by
      obtain ⟨ξ, hξ, h1, h2⟩ := hku γ hγ
      exact ⟨ξ, ZFSet.mem_sep.mpr ⟨hξ, h1⟩, h2⟩) (fun _ h ↦ hAW (ZFSet.mem_sep.mp h).1)
    fun ξ hξ ↦ (ZFSet.mem_sep.mp hξ).2
  obtain ⟨c, hc, hbc⟩ : ∃ c ∈ zfNat.{u} 2, b ≠ c := by
    rcases mem_zfNat_two.mp hb with rfl | rfl
    exacts [⟨_, mem_zfNat_two.mpr (.inr rfl), empty_ne_zfNat_one⟩,
      ⟨_, mem_zfNat_two.mpr (.inl rfl), empty_ne_zfNat_one.symm⟩]
  obtain ⟨n, hn, hkn, hr⟩ := h _ (sep_mem_of_definable
    (.of_iff (hQ2.spec (trans h2N hb)) fun _ _ ↦ Iff.rfl) hY)
    (fun _ h ↦ hAW (ZFSet.mem_sep.mp (ZFSet.mem_sep.mp h).1).1) (fun γ hγ ↦ by
      obtain ⟨ξ, hξ, h1, h2⟩ := hbu γ hγ
      exact ⟨ξ, ZFSet.mem_sep.mpr ⟨hξ, h1⟩, h2⟩) k hk c hc
  obtain ⟨a, ha, hna⟩ := hBi.2 n hn
  obtain ⟨ξ, hξ, y, hy, hcy⟩ := hr _ (ZFSet.omega_succ (hBω ha))
  obtain ⟨y', -, hy', hby⟩ := (ZFSet.mem_sep.mp hξ).2
  obtain rfl := hxi.2 _ _ _ hy hy'
  have hna' := (isOrdinal_omega.mem (hBω ha)).isTransitive _ hna
  have hka : k ∈ a := by
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp (hBω ha)
    exact zfNat_mem_iff.mpr ((zfNat_subset_iff.mp hkn).trans_lt (zfNat_mem_iff.mp hna))
  have hyf := isFunction_of_isFunc (mem_cantorRealsIn.mp (ZFSet.pair_mem_prod.mp (hxf.1 hy)).2).2
  exact hbc (hyf.2 _ _ _ (hby a ha hka) (hcy a (ZFSet.mem_insert _ _) hna'))

end Cardinals

/-- The family of rows with index outside `A` belongs to the model. -/
theorem rowsOff_mem {W I r A : ZFSet.{u}} (hW : W ∈ N) (hI : I ∈ N) (hr : r ∈ N) (hA : A ∈ N) :
    rowsOff W I r A ∈ N := by
  have h : rowsOff W I r A = ZFSet.sep (fun e ↦ ∃ j ∈ W, j ∉ A ∧ ∀ i ∈ I, i ∈ e ↔
      ZFSet.pair j i ∈ r) (powersetIn N I) := by
    ext e
    simp only [rowsOff, ZFSet.mem_sep, ZFSet.mem_powerset]
    constructor
    · rintro ⟨-, j, hj, hjA, rfl⟩
      refine ⟨(mem_powersetIn hI).mpr ⟨sep_mem_of_definable (((PureDelta0.pair_mem 1 0
        2).toDefinable1 (M := N) [j, r] (by simp [trans hW hj, hr])).of_iff fun _ _ ↦ Iff.rfl) hI,
        ZFSet.sep_subset⟩, j, hj, hjA, fun i hi ↦ ZFSet.mem_sep.trans (and_iff_right hi)⟩
    · rintro ⟨he, j, hj, hjA, h⟩
      have heI := ((mem_powersetIn hI).mp he).2
      exact ⟨heI, j, hj, hjA, ZFSet.ext fun i ↦ ⟨fun hi ↦ ZFSet.mem_sep.mpr
        ⟨heI hi, (h i (heI hi)).mp hi⟩, fun hi ↦ (h i (ZFSet.mem_sep.mp hi).1).mpr
          (ZFSet.mem_sep.mp hi).2⟩⟩
  rw [h]
  exact sep_mem_of_definable (((PureDelta0.bex 1 ((PureDelta0.mem 0 3).not.and (PureDelta0.ball 4
    ((PureDelta0.mem 0 2).iff (PureDelta0.pair_mem 1 0 6))))).toDefinable1 (M := N) [W, A, I, r]
      (by simp [hW, hA, hI, hr])).of_iff fun _ _ ↦ Iff.rfl) (powersetIn_mem hI)

/-- The initial segments of a real have a spine. -/
theorem spined_rowsOff {W x A : ZFSet.{u}} (hx : ZFSet.IsFunc W (cantorRealsIn N) x) :
    Spined N W rndBinSeqs (segments W x) (rowsOff W rndBinSeqs (segments W x) A) := by
  intro e he
  obtain ⟨j, hj, -, rfl⟩ := (ZFSet.mem_sep.mp he).2
  obtain ⟨y, hy, -⟩ := hx.2 j hj
  have hyc := (ZFSet.pair_mem_prod.mp (hx.1 hy)).2
  obtain ⟨hyN, hyf⟩ := mem_cantorRealsIn.mp hyc
  have hyi := isFunction_of_isFunc hyf
  have hP : Definable2 N (fun k t ↦ t ⊆ y ∧ ∀ i ∈ k, ∃ b ∈ zfNat.{u} 2, ZFSet.pair i b ∈ t) :=
    (((PureDelta0.subset 1 2).and (PureDelta0.ball 0 (PureDelta0.bex 4
      (PureDelta0.pair_mem 1 0 3)))).toDefinable2 (M := N) [y, zfNat 2] (by
        simp [hyN, trans omega_mem (zfNat_mem_omega 2)])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨σ, hσ, hσf, hσs⟩ := exists_selector_of_definable (M := N) omega_mem rndBinSeqs_mem hP
    fun k hk ↦ ⟨restrict y k, by
        obtain ⟨n, rfl⟩ := mem_omega_iff.mp hk
        exact restrict_mem_rndBinSeqs_of_cantor hyf n,
      fun _ h ↦ (mem_restrict.mp h).1, fun i hi ↦ by
        obtain ⟨b, hb, -⟩ := hyf.2 i (isOrdinal_omega.isTransitive _ hk hi)
        exact ⟨b, (ZFSet.pair_mem_prod.mp (hyf.1 hb)).2, pair_mem_restrict.mpr ⟨hb, hi⟩⟩⟩
  refine ⟨σ, hσ, hσf, fun k hk ↦ ZFSet.mem_sep.mpr ⟨apply_mem_codomain hσf hk,
    mem_segments.mpr ⟨hj, apply_mem_codomain hσf hk, y, hy, (hσs k hk).1⟩⟩, fun t ht ↦ ?_⟩
  obtain ⟨ht, htr⟩ := ZFSet.mem_sep.mp ht
  obtain ⟨-, -, y', hy', hty⟩ := mem_segments.mp htr
  obtain rfl := (isFunction_of_isFunc hx).2 _ _ _ hy hy'
  have htF := rndBinSeqs_subset_finSeqs ht
  refine ⟨dom t, finSeqs_dom_mem_omega htF, fun k hk htk ξ hξ hr ↦ ?_⟩
  obtain ⟨-, -, y', hy', hky⟩ := mem_segments.mp hr
  refine mem_segments.mpr ⟨hξ, ht, y', hy', fun z hz ↦ hky ?_⟩
  obtain ⟨i, b, rfl⟩ := (finSeqs_isFunction htF).1 z hz
  obtain ⟨c, -, hc⟩ := (hσs k hk).2 i (htk (mem_dom.mpr ⟨b, hz⟩))
  rwa [hyi.2 _ _ _ (hty hz) ((hσs k hk).1 hc)]

end TopologyByExample.Forcing
