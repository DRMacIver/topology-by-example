/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Theorems.Metacompactness
import Mathlib.Topology.ContinuousMap.Compact
import Mathlib.Order.Filter.Ultrafilter.Basic

/-!
# A coding criterion for metacompactness of `C_p(X)`

Let `X` be compact. Suppose that for each `m` every continuous function `f` on `X` has a code and a
neighbourhood `V m f` in the topology of pointwise convergence, such that functions with the
same `m`-th code are uniformly close, with a bound tending to zero, and every `g` belongs to
`V m f` for functions `f` with only finitely many different `m`-th codes. Then `C_p(X)` is
metacompact.

For an open cover, let `m` be least such that all functions with the same codes as `f` up to the
index `m` lie in one member of the cover. The intersections of these members with the neighbourhoods
of index at most `m` give the refinement. If it were not point-finite, then a compactness
argument would give a uniformly convergent sequence of functions, and the member of the cover
containing its limit would contradict the choice of `m`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.MetacompactCoding

variable {X : Type} [TopologicalSpace X] [CompactSpace X]

omit [CompactSpace X] in
/-- A neighbourhood in the topology of pointwise convergence contains a uniform one. -/
private theorem exists_uniform {U : Set (CpSpace X)} (hU : IsOpen U) {e : CpSpace X}
    (he : e ∈ U) : ∃ r > 0, ∀ f : CpSpace X, (∀ x, |f.val x - e.val x| < r) → f ∈ U := by
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hU
  obtain ⟨F, u, hu, huV⟩ := isOpen_pi_iff.1 hV _ he
  choose! r hr hru using fun x (hx : x ∈ F) ↦ Metric.isOpen_iff.1 (hu x hx).1 _ (hu x hx).2
  rcases F.eq_empty_or_nonempty with rfl | hF
  · exact ⟨1, one_pos, fun f _ ↦ huV fun x hx ↦ by simp at hx⟩
  · exact ⟨F.inf' hF r, (Finset.lt_inf'_iff _).2 hr, fun f hf ↦ huV fun x hx ↦
      hru x hx ((hf x).trans_le (Finset.inf'_le _ hx))⟩

/-- The coding criterion. -/
theorem metacompactSpace_cp {Code : Type} (c : ℕ → CpSpace X → Code)
    (V : ℕ → CpSpace X → Set (CpSpace X)) (hV : ∀ m f, IsOpen (V m f)) (hfV : ∀ m f, f ∈ V m f)
    (hfin : ∀ m g, (c m '' {f | g ∈ V m f}).Finite) {δ : ℕ → ℝ} (hδ : Tendsto δ atTop (𝓝 0))
    (hc : ∀ m f f', c m f = c m f' → ∀ x, |f.val x - f'.val x| ≤ δ m) :
    MetacompactSpace (CpSpace X) := by
  classical
  refine ⟨fun 𝒰 h𝒰 hcov ↦ ?_⟩
  let Good (n : ℕ) (t : ℕ → Code) : Prop := ∃ U ∈ 𝒰, ∀ f, (∀ i ≤ n, c i f = t i) → f ∈ U
  have hgood : ∀ f, ∃ n, Good n fun i ↦ c i f := fun f ↦ by
    obtain ⟨U, hU, hf⟩ := hcov.symm ▸ mem_univ f
    obtain ⟨r, hr, hrU⟩ := exists_uniform (h𝒰 U hU) hf
    obtain ⟨n, hn⟩ := (hδ.eventually (gt_mem_nhds hr)).exists
    exact ⟨n, U, hU, fun f' h ↦ hrU f' fun x ↦ (hc n f' f (h n le_rfl) x).trans_lt hn⟩
  let m (f : CpSpace X) : ℕ := Nat.find (hgood f)
  have hm : ∀ f, Good (m f) fun i ↦ c i f := fun f ↦ Nat.find_spec (hgood f)
  have hmin : ∀ f n, Good n (fun i ↦ c i f) → m f ≤ n := fun f n h ↦ Nat.find_min' _ h
  -- functions for which `g` lies in all relevant neighbourhoods
  let A (g : CpSpace X) : Set (CpSpace X) := {f | ∀ i ≤ m f, g ∈ V i f}
  have hbound : ∀ g, ∃ N, ∀ f ∈ A g, m f < N := by
    intro g
    by_contra hcon
    push Not at hcon
    choose f hfA hfm using hcon
    have hlim : ∀ i, ∃ a, ∀ᶠ k in (hyperfilter ℕ : Filter ℕ), c i (f k) = a := by
      intro i
      have h1 : (⋃ a ∈ c i '' {f | g ∈ V i f}, {k | c i (f k) = a}) ∈ hyperfilter ℕ := by
        have h2 : {k | i ≤ k} ∈ (hyperfilter ℕ : Filter ℕ) :=
          Nat.hyperfilter_le_atTop (eventually_ge_atTop i)
        refine mem_of_superset h2 fun k hk ↦ ?_
        exact mem_iUnion₂.2 ⟨_, ⟨f k, hfA k i (le_trans hk (hfm k)), rfl⟩, rfl⟩
      obtain ⟨a, -, ha⟩ := (Ultrafilter.finite_biUnion_mem_iff (hfin i g)).1 h1
      exact ⟨a, ha⟩
    choose a ha using hlim
    have hk : ∀ n, ∃ k, n < k ∧ ∀ i ≤ n, c i (f k) = a i := by
      intro n
      have h1 : ∀ᶠ k in (hyperfilter ℕ : Filter ℕ), ∀ i ∈ Finset.range (n + 1), c i (f k) = a i :=
        (Finset.eventually_all _).2 fun i _ ↦ ha i
      have h2 : ∀ᶠ k in (hyperfilter ℕ : Filter ℕ), n < k :=
        Nat.hyperfilter_le_atTop (eventually_gt_atTop n)
      obtain ⟨k, hk1, hk2⟩ := (h1.and h2).exists
      exact ⟨k, hk2, fun i hi ↦ hk1 i (Finset.mem_range.2 (Nat.lt_succ_of_le hi))⟩
    choose k hnk hka using hk
    let G : ℕ → C(X, ℝ) := fun n ↦ ⟨(f (k n)).val, (f (k n)).property⟩
    have hδ0 : ∀ n, 0 ≤ max (δ n) 0 := fun _ ↦ le_max_right _ _
    have hδ' : Tendsto (fun n ↦ max (δ n) 0) atTop (𝓝 0) := by
      have h1 := hδ.max (tendsto_const_nhds (x := (0 : ℝ)))
      rwa [max_self] at h1
    have hG : CauchySeq G := by
      refine cauchySeq_of_le_tendsto_0 (fun n ↦ max (δ n) 0) (fun p q n hp hq ↦ ?_) hδ'
      refine (ContinuousMap.dist_le (hδ0 n)).2 fun x ↦ ?_
      rw [Real.dist_eq]
      exact (hc n _ _ ((hka p n hp).trans (hka q n hq).symm) x).trans (le_max_left _ _)
    obtain ⟨e, he⟩ := cauchySeq_tendsto_of_complete hG
    let e' : CpSpace X := ⟨e, e.continuous⟩
    have hGe : ∀ n x, |(f (k n)).val x - e x| ≤ δ n := by
      intro n x
      have h1 : Tendsto (fun p ↦ |(f (k n)).val x - G p x|) atTop
          (𝓝 |(f (k n)).val x - e x|) :=
        (tendsto_const_nhds.sub (((continuous_eval_const x).tendsto e).comp he)).abs
      refine le_of_tendsto h1 ?_
      filter_upwards [eventually_ge_atTop n] with p hp
      exact hc n _ _ ((hka n n le_rfl).trans (hka p n hp).symm) x
    obtain ⟨U, hU, heU⟩ := hcov.symm ▸ mem_univ e'
    obtain ⟨r, hr, hrU⟩ := exists_uniform (h𝒰 U hU) heU
    obtain ⟨n, hn⟩ := (hδ.eventually (gt_mem_nhds (half_pos hr))).exists
    have h1 : m (f (k n)) ≤ n := by
      refine hmin _ _ ⟨U, hU, fun f' h ↦ hrU f' fun x ↦ ?_⟩
      have h2 := abs_le.1 (hc n f' _ (h n le_rfl) x)
      have h3 := abs_le.1 (hGe n x)
      change |f'.val x - e x| < r
      exact abs_lt.2 ⟨by linarith, by linarith⟩
    exact absurd (hfm (k n)) (not_le.2 (h1.trans_lt (hnk n)))
  -- the refinement
  let code (f : CpSpace X) : ℕ × (ℕ → Option Code) :=
    (m f, fun i ↦ if i ≤ m f then some (c i f) else none)
  have hcode : ∀ f f', code f = code f' → m f = m f' ∧ ∀ i ≤ m f, c i f = c i f' := by
    intro f f' h
    obtain ⟨h1, h2⟩ := Prod.ext_iff.1 h
    refine ⟨h1, fun i hi ↦ ?_⟩
    have h3 := congrFun h2 i
    simp only [code] at h3
    rw [ite_eq_left hi, ite_eq_left (hi.trans_eq h1)] at h3
    exact Option.some.inj h3
  choose T hT hTsub using hm
  let R (f : CpSpace X) : CpSpace X := Function.surjInv
    (rangeFactorization_surjective (f := code)) ⟨code f, mem_range_self f⟩
  have hR : ∀ f, code (R f) = code f := fun f ↦
    congrArg Subtype.val (Function.surjInv_eq (rangeFactorization_surjective (f := code))
      ⟨code f, mem_range_self f⟩)
  have hR' : ∀ f f', code f = code f' → R f = R f' := fun f f' h ↦ by
    simp only [R, h]
  have hTR : ∀ f, f ∈ T (R f) := fun f ↦ by
    obtain ⟨h1, h2⟩ := hcode _ _ (hR f)
    exact hTsub (R f) f fun i hi ↦ (h2 i hi).symm
  let N (f : CpSpace X) : Set (CpSpace X) := T (R f) ∩ ⋂ i ∈ Finset.range (m f + 1), V i f
  let W (f : CpSpace X) : Set (CpSpace X) := ⋃ f' ∈ {f' | code f' = code f}, N f'
  have hN : ∀ f, IsOpen (N f) := fun f ↦
    (h𝒰 _ (hT _)).inter (isOpen_biInter_finset fun i _ ↦ hV i f)
  refine ⟨range W, ?_, eq_univ_of_forall fun f ↦ ?_, fun g ↦ ?_, ?_⟩
  · rintro _ ⟨f, rfl⟩
    exact isOpen_biUnion fun f' _ ↦ hN f'
  · exact ⟨W f, mem_range_self f, mem_iUnion₂.2 ⟨f, rfl, hTR f, mem_iInter₂.2 fun i _ ↦ hfV i f⟩⟩
  · obtain ⟨M, hM⟩ := hbound g
    have hAfin : (code '' A g).Finite := by
      let Φ (f : CpSpace X) : ℕ × (Fin M → Option Code) := (m f, fun i ↦ (code f).2 i)
      let Ψ (p : ℕ × (Fin M → Option Code)) : ℕ × (ℕ → Option Code) :=
        (p.1, fun i ↦ if h : i < M then p.2 ⟨i, h⟩ else none)
      have hΨ : ∀ f ∈ A g, Ψ (Φ f) = code f := fun f hf ↦ by
        refine Prod.ext rfl (funext fun i ↦ ?_)
        by_cases hi : i < M
        · simp only [Ψ, Φ, dite_eq_left hi]
        · have h1 : ¬ i ≤ m f := by have := hM f hf; omega
          simp only [Ψ, code, dite_eq_right hi, ite_eq_right h1]
      have hΦ : (Φ '' A g).Finite := by
        have h1 : ∀ i : Fin M, (insert none
            (some '' (c i '' {f | g ∈ V i f})) : Set (Option Code)).Finite :=
          fun i ↦ ((hfin i g).image _).insert _
        refine ((finite_Iio M).prod (Set.Finite.pi h1)).subset ?_
        rintro _ ⟨f, hf, rfl⟩
        refine ⟨hM f hf, fun i _ ↦ ?_⟩
        by_cases hi : (i : ℕ) ≤ m f
        · refine mem_insert_of_mem _ ⟨c i f, ⟨f, hf i hi, rfl⟩, ?_⟩
          simp only [Φ, code, ite_eq_left hi]
        · simp only [Φ, code, ite_eq_right hi, mem_insert_iff, true_or]
      refine (hΦ.image Ψ).subset ?_
      rintro _ ⟨f, hf, rfl⟩
      exact ⟨Φ f, ⟨f, hf, rfl⟩, hΨ f hf⟩
    let W' (s : ℕ × (ℕ → Option Code)) : Set (CpSpace X) := ⋃ f' ∈ {f' | code f' = s}, N f'
    refine Set.Finite.of_finite_image (f := Subtype.val) ((hAfin.image W').subset ?_)
      Subtype.val_injective.injOn
    rintro _ ⟨⟨_, f, rfl⟩, hg, rfl⟩
    obtain ⟨f', hf', hgf'⟩ := mem_iUnion₂.1 hg
    refine ⟨code f', ⟨f', fun i hi ↦ ?_, rfl⟩, ?_⟩
    · exact mem_iInter₂.1 hgf'.2 i (Finset.mem_range.2 (Nat.lt_succ_of_le hi))
    · change (⋃ f'' ∈ {f'' | code f'' = code f'}, N f'') = W f
      rw [show code f' = code f from hf']
  · rintro _ ⟨f, rfl⟩
    refine ⟨T (R f), hT _, iUnion₂_subset fun f' hf' ↦ ?_⟩
    have h1 : R f' = R f := hR' _ _ hf'
    exact h1 ▸ inter_subset_left

end TopologyByExample.OpenProblems.Resolved.MetacompactCoding

end
