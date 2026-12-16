/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactification.StoneCech
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.SparseTwin005

/-!
# `βℕ` with an open point over two free ultrafilters

`TopologyByExample.BetaNWithOpenPoint` is `βℕ` (the space `Ultrafilter ℕ`) with one extra point `r`.
Fix two free ultrafilters `p` (containing the even numbers) and `q` (containing the odd numbers).
A set `O` is open when its trace on `βℕ` is open and `r ∈ O` whenever `p ∈ O` or `q ∈ O`. So `{r}`
is open, and `r` lies in every neighbourhood of `p` and of `q`.

Every continuous real function takes the same value at `p`, `q` and `r`, which makes the space
non-T₁ and keeps the two cozero sets built from the even and odd numbers from being separated by
zero sets, although they have disjoint closures (the space is an F-space).

## Main results

* `BetaNWithOpenPoint.compactSpace`, `BetaNWithOpenPoint.t0Space`, `BetaNWithOpenPoint.not_t1Space`
* `BetaNWithOpenPoint.fSpace`, `BetaNWithOpenPoint.not_zeroSetFSpace`

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample

/-- The even numbers are infinite. -/
theorem infinite_even : {n : ℕ | Even n}.Infinite :=
  Set.infinite_of_forall_exists_gt fun a ↦ ⟨2 * (a + 1), ⟨a + 1, by ring⟩, by omega⟩

/-- The odd numbers are infinite. -/
theorem infinite_odd : {n : ℕ | ¬ Even n}.Infinite :=
  Set.infinite_of_forall_exists_gt fun a ↦ ⟨2 * (a + 1) + 1, by simp, by omega⟩

/-- The cofinite filter restricted to an infinite set is nontrivial. -/
theorem neBot_cofinite_inf {A : Set ℕ} (hA : A.Infinite) :
    (cofinite ⊓ 𝓟 A : Filter ℕ).NeBot := by
  rw [inf_principal_neBot_iff]
  intro U hU
  obtain ⟨x, hxA, hxU⟩ := (hA.sdiff hU).nonempty
  exact ⟨x, not_not.1 hxU, hxA⟩

/-- The free ultrafilter `p` of the construction, containing the even numbers. -/
def betaNP : Ultrafilter ℕ :=
  have := neBot_cofinite_inf infinite_even
  Ultrafilter.of (cofinite ⊓ 𝓟 {n : ℕ | Even n})

/-- The free ultrafilter `q` of the construction, containing the odd numbers. -/
def betaNQ : Ultrafilter ℕ :=
  have := neBot_cofinite_inf infinite_odd
  Ultrafilter.of (cofinite ⊓ 𝓟 {n : ℕ | ¬ Even n})

theorem betaNP_le_cofinite : (betaNP : Filter ℕ) ≤ cofinite :=
  have := neBot_cofinite_inf infinite_even
  (Ultrafilter.of_le _).trans inf_le_left

theorem betaNQ_le_cofinite : (betaNQ : Filter ℕ) ≤ cofinite :=
  have := neBot_cofinite_inf infinite_odd
  (Ultrafilter.of_le _).trans inf_le_left

theorem even_mem_betaNP : {n : ℕ | Even n} ∈ betaNP :=
  have := neBot_cofinite_inf infinite_even
  Ultrafilter.of_le _ (mem_inf_of_right (mem_principal_self _))

theorem odd_mem_betaNQ : {n : ℕ | ¬ Even n} ∈ betaNQ :=
  have := neBot_cofinite_inf infinite_odd
  Ultrafilter.of_le _ (mem_inf_of_right (mem_principal_self _))

/-- `βℕ` with an added point `r` that is open and lies in every neighbourhood of the two free
ultrafilters `betaNP` and `betaNQ`. -/
inductive BetaNWithOpenPoint : Type
  /-- A point of `βℕ`. -/
  | pt : Ultrafilter ℕ → BetaNWithOpenPoint
  /-- The added open point. -/
  | r : BetaNWithOpenPoint

namespace BetaNWithOpenPoint

instance instTopologicalSpace : TopologicalSpace BetaNWithOpenPoint where
  IsOpen s := IsOpen (pt ⁻¹' s) ∧ (pt betaNP ∈ s ∨ pt betaNQ ∈ s → r ∈ s)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ trivial⟩
  isOpen_inter s t hs ht :=
    ⟨hs.1.inter ht.1, fun h ↦ ⟨hs.2 (h.imp (·.1) (·.1)), ht.2 (h.imp (·.2) (·.2))⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨by
      rw [preimage_sUnion]
      exact isOpen_biUnion fun s hs ↦ (hS s hs).1, ?_⟩
    rintro (⟨s, hs, h⟩ | ⟨s, hs, h⟩)
    · exact ⟨s, hs, (hS s hs).2 (Or.inl h)⟩
    · exact ⟨s, hs, (hS s hs).2 (Or.inr h)⟩

theorem isOpen_iff {s : Set BetaNWithOpenPoint} :
    IsOpen s ↔ IsOpen (pt ⁻¹' s) ∧ (pt betaNP ∈ s ∨ pt betaNQ ∈ s → r ∈ s) := Iff.rfl

instance : Nonempty BetaNWithOpenPoint := ⟨r⟩

instance : Nontrivial BetaNWithOpenPoint :=
  ⟨⟨r, pt betaNP, by simp⟩⟩

theorem continuous_pt : Continuous pt := continuous_def.2 fun _ hs ↦ hs.1

/-- The set whose trace on `βℕ` is `T` and which contains `r` exactly when `b` holds. -/
def ext (T : Set (Ultrafilter ℕ)) (b : Prop) : Set BetaNWithOpenPoint :=
  {x | match x with
    | pt u => u ∈ T
    | r => b}

theorem isOpen_ext {T : Set (Ultrafilter ℕ)} {b : Prop} (hT : IsOpen T)
    (hb : betaNP ∈ T ∨ betaNQ ∈ T → b) : IsOpen (ext T b) :=
  ⟨hT, hb⟩

theorem isOpen_singleton_r : IsOpen ({r} : Set BetaNWithOpenPoint) := by
  refine ⟨?_, ?_⟩
  · have : pt ⁻¹' ({r} : Set BetaNWithOpenPoint) = ∅ := by ext; simp
    rw [this]; exact isOpen_empty
  · rintro (h | h) <;> simp at h

instance compactSpace : CompactSpace BetaNWithOpenPoint := ⟨by
  have : (univ : Set BetaNWithOpenPoint) = range pt ∪ {r} := by
    ext x; cases x <;> simp
  rw [this]
  exact (isCompact_range continuous_pt).union isCompact_singleton⟩

theorem specializes_r_p : r ⤳ pt betaNP :=
  specializes_iff_forall_open.2 fun _ hs h ↦ hs.2 (Or.inl h)

theorem specializes_r_q : r ⤳ pt betaNQ :=
  specializes_iff_forall_open.2 fun _ hs h ↦ hs.2 (Or.inr h)

/-- A continuous real function takes the same value at `p`, `q` and `r`. -/
theorem eq_of_continuous {f : BetaNWithOpenPoint → ℝ} (hf : Continuous f) :
    f r = f (pt betaNP) ∧ f r = f (pt betaNQ) :=
  ⟨(specializes_r_p.map hf).eq, (specializes_r_q.map hf).eq⟩

instance t0Space : T0Space BetaNWithOpenPoint := by
  refine ⟨fun x y h ↦ ?_⟩
  rw [inseparable_iff_forall_isOpen] at h
  cases x with
  | pt u =>
    cases y with
    | pt v =>
      have : Inseparable u v := inseparable_iff_forall_isOpen.2 fun U hU ↦
        h (ext U (betaNP ∈ U ∨ betaNQ ∈ U)) (isOpen_ext hU id)
      exact congrArg pt this.eq
    | r =>
      have := (h {r} isOpen_singleton_r).2 rfl
      simp at this
  | r =>
    cases y with
    | pt v =>
      have := (h {r} isOpen_singleton_r).1 rfl
      simp at this
    | r => rfl

theorem not_t1Space : ¬ T1Space BetaNWithOpenPoint := by
  intro h
  have hc : IsClosed ({r} : Set BetaNWithOpenPoint) := isClosed_singleton
  have ho : IsOpen ({r} : Set BetaNWithOpenPoint)ᶜ := hc.isOpen_compl
  have := ho.2 (Or.inl (by simp))
  simp at this

/-! ### The F-space property -/

/-- For an open set `U` of the space not containing `r` (or at a point other than `p`, `q`),
a point of `βℕ` in the closure of `U` lies in the closure of its trace. -/
theorem mem_closure_trace {U : Set BetaNWithOpenPoint} {y : Ultrafilter ℕ}
    (hy : (y ≠ betaNP ∧ y ≠ betaNQ) ∨ r ∉ U) (h : pt y ∈ closure U) :
    y ∈ closure (pt ⁻¹' U) := by
  rw [mem_closure_iff]
  intro W hW hyW
  rcases hy with ⟨hp, hq⟩ | hr
  · have hT : IsOpen (W \ {betaNP, betaNQ}) := hW.sdiff (Set.toFinite _).isClosed
    obtain ⟨x, hx, hxU⟩ := mem_closure_iff.1 h (ext (W \ {betaNP, betaNQ}) False)
      (isOpen_ext hT (by rintro (h | h) <;> simp at h)) ⟨hyW, by simp [hp, hq]⟩
    cases x with
    | pt z => exact ⟨z, hx.1, hxU⟩
    | r => exact absurd hx id
  · obtain ⟨x, hx, hxU⟩ := mem_closure_iff.1 h (ext W (betaNP ∈ W ∨ betaNQ ∈ W))
      (isOpen_ext hW id) hyW
    cases x with
    | pt z => exact ⟨z, hx, hxU⟩
    | r => exact absurd hxU hr

/-- The space is an F-space. -/
theorem fSpace : FSpace BetaNWithOpenPoint := by
  have : ExtremallyDisconnected (Ultrafilter ℕ) := extremallyDisconnected_ultrafilter ℕ
  have hF : FSpace (Ultrafilter ℕ) := CompactHausdorff.extremallyDisconnected_fSpace
  refine ⟨fun f g hd ↦ ?_⟩
  rw [disjoint_left]
  intro x hxf hxg
  have hU : IsOpen {x | f x ≠ 0} := isOpen_ne_fun f.continuous continuous_const
  have hV : IsOpen {x | g x ≠ 0} := isOpen_ne_fun g.continuous continuous_const
  cases x with
  | r =>
    obtain ⟨z, hz, hzf⟩ := mem_closure_iff.1 hxf {r} isOpen_singleton_r rfl
    obtain ⟨w, hw, hwg⟩ := mem_closure_iff.1 hxg {r} isOpen_singleton_r rfl
    rw [mem_singleton_iff] at hz hw
    subst hz; subst hw
    exact disjoint_left.1 hd hzf hwg
  | pt y =>
    have hdis := hF.out (f.comp ⟨pt, continuous_pt⟩) (g.comp ⟨pt, continuous_pt⟩)
      (disjoint_left.2 fun u h1 h2 ↦ disjoint_left.1 hd h1 h2)
    have hfp := eq_of_continuous f.continuous
    have hgp := eq_of_continuous g.continuous
    by_cases hy : y ≠ betaNP ∧ y ≠ betaNQ
    · have h1 := mem_closure_trace (U := {x | f x ≠ 0}) (Or.inl hy) hxf
      have h2 := mem_closure_trace (U := {x | g x ≠ 0}) (Or.inl hy) hxg
      exact disjoint_left.1 hdis h1 h2
    · -- `y` is `p` or `q`; `f` and `g` have the same value there as at `r`
      have hyv : pt y ∈ {x | f x ≠ 0} ↔ r ∈ {x | f x ≠ 0} := by
        simp only [mem_ofPred_eq]
        rw [not_and_or, not_not, not_not] at hy
        rcases hy with rfl | rfl
        · rw [hfp.1]
        · rw [hfp.2]
      have hyw : pt y ∈ {x | g x ≠ 0} ↔ r ∈ {x | g x ≠ 0} := by
        simp only [mem_ofPred_eq]
        rw [not_and_or, not_not, not_not] at hy
        rcases hy with rfl | rfl
        · rw [hgp.1]
        · rw [hgp.2]
      by_cases hrf : r ∈ {x | f x ≠ 0}
      · obtain ⟨z, hz, hzg⟩ := mem_closure_iff.1 hxg _ hU (hyv.2 hrf)
        exact disjoint_left.1 hd hz hzg
      · by_cases hrg : r ∈ {x | g x ≠ 0}
        · obtain ⟨z, hz, hzf⟩ := mem_closure_iff.1 hxf _ hV (hyw.2 hrg)
          exact disjoint_left.1 hd hzf hz
        · exact disjoint_left.1 hdis (mem_closure_trace (Or.inr hrf) hxf)
            (mem_closure_trace (Or.inr hrg) hxg)

/-! ### Failure of the zero-set F-property -/

open Classical in
/-- The function on `βℕ` into `[0, 1]` that is `1 / (n + 1)` at `n ∈ A` and `0` elsewhere. -/
def gI (A : Set ℕ) (n : ℕ) : Icc (0 : ℝ) 1 :=
  ⟨if n ∈ A then 1 / ((n : ℝ) + 1) else 0, by
    split_ifs
    · refine ⟨by positivity, ?_⟩
      rw [div_le_one (by positivity)]
      linarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)]
    · exact ⟨le_rfl, zero_le_one⟩⟩

/-- The continuous extension of `gI A` to `βℕ`, as a real function. -/
def FA (A : Set ℕ) (u : Ultrafilter ℕ) : ℝ :=
  ((Ultrafilter.extend (gI A) u : Icc (0 : ℝ) 1) : ℝ)

theorem continuous_FA (A : Set ℕ) : Continuous (FA A) :=
  continuous_subtypeVal.comp (continuous_ultrafilter_extend _)

open Classical in
/-- The value of `FA A` at a principal ultrafilter. -/
theorem FA_pure (A : Set ℕ) (n : ℕ) :
    FA A (pure n) = if n ∈ A then 1 / ((n : ℝ) + 1) else 0 := by
  simp [FA, gI]

theorem FA_of_notMem {A : Set ℕ} {u : Ultrafilter ℕ} (h : A ∉ u) : FA A u = 0 := by
  have : Ultrafilter.extend (gI A) u = ⟨0, le_rfl, zero_le_one⟩ := by
    rw [ultrafilter_extend_eq_iff]
    have : Tendsto (gI A) (u : Filter ℕ) (𝓝 ⟨0, le_rfl, zero_le_one⟩) := by
      refine tendsto_const_nhds.congr' ?_
      filter_upwards [(Ultrafilter.compl_mem_iff_notMem.2 h : Aᶜ ∈ u)] with n hn
      exact Subtype.ext (by simp [gI, show n ∉ A from hn])
    exact this
  simp [FA, this]

theorem FA_of_le_cofinite {A : Set ℕ} {u : Ultrafilter ℕ} (h : (u : Filter ℕ) ≤ cofinite) :
    FA A u = 0 := by
  have : Ultrafilter.extend (gI A) u = ⟨0, le_rfl, zero_le_one⟩ := by
    rw [ultrafilter_extend_eq_iff]
    have : Tendsto (gI A) (cofinite : Filter ℕ) (𝓝 ⟨0, le_rfl, zero_le_one⟩) := by
      rw [tendsto_subtype_rng]
      rw [Nat.cofinite_eq_atTop]
      refine squeeze_zero (fun n ↦ (gI A n).property.1) (fun n ↦ ?_)
        tendsto_one_div_add_atTop_nhds_zero_nat
      simp only [gI]
      split_ifs
      · exact le_rfl
      · positivity
    exact this.mono_left h
  simp [FA, this]

/-- A continuous real function on the space that agrees with `FA A` on `βℕ` and is `0` at `r`. -/
def fn (A : Set ℕ) : BetaNWithOpenPoint → ℝ
  | pt u => FA A u
  | r => 0

theorem continuous_fn (A : Set ℕ) : Continuous (fn A) := by
  refine continuous_def.2 fun V hV ↦ ⟨(continuous_FA A).isOpen_preimage V hV, ?_⟩
  have hp : FA A betaNP = 0 := FA_of_le_cofinite betaNP_le_cofinite
  have hq : FA A betaNQ = 0 := FA_of_le_cofinite betaNQ_le_cofinite
  rintro (h | h)
  · simpa [fn, hp] using h
  · simpa [fn, hq] using h

theorem fn_pt_ne_zero {A : Set ℕ} {u : Ultrafilter ℕ} (h : fn A (pt u) ≠ 0) : A ∈ u := by
  by_contra h'
  exact h (FA_of_notMem h')

/-- The space is not an F-space in the zero-set sense. -/
theorem not_zeroSetFSpace : ¬ ZeroSetFSpace BetaNWithOpenPoint := by
  intro hZ
  set E : Set ℕ := {n | Even n} with hE
  have hcoz : ∀ A : Set ℕ, ZeroSets.IsZeroSet ({x | fn A x ≠ 0}ᶜ : Set BetaNWithOpenPoint) :=
    fun A ↦ ⟨fn A, continuous_fn A, by ext; simp⟩
  have hdisj : Disjoint {x | fn E x ≠ 0} {x | fn Eᶜ x ≠ 0} := by
    rw [disjoint_left]
    intro x hx hx'
    cases x with
    | r => exact hx (by simp [fn])
    | pt u =>
      have h1 := fn_pt_ne_zero hx
      have h2 := fn_pt_ne_zero hx'
      exact (Ultrafilter.compl_mem_iff_notMem.1 h2) h1
  obtain ⟨A, B, ⟨a, ha, rfl⟩, ⟨b, hb, rfl⟩, hUA, hVB, hAB⟩ :=
    ZeroSetFSpace.out _ _ (hcoz E) (hcoz Eᶜ) hdisj
  have hden : ∀ x, |a x| + |b x| ≠ 0 := by
    intro x h0
    have h1 : |a x| = 0 := le_antisymm (by linarith [abs_nonneg (b x)]) (abs_nonneg _)
    have h2 : |b x| = 0 := le_antisymm (by linarith [abs_nonneg (a x)]) (abs_nonneg _)
    exact disjoint_left.1 hAB (show a x = 0 from abs_eq_zero.1 h1)
      (show b x = 0 from abs_eq_zero.1 h2)
  set h : BetaNWithOpenPoint → ℝ := fun x ↦ |a x| / (|a x| + |b x|) with hh
  have hc : Continuous h :=
    (continuous_abs.comp ha).div ((continuous_abs.comp ha).add (continuous_abs.comp hb)) hden
  have hp0 : ∀ n ∈ E, h (pt (pure n)) = 0 := by
    intro n hn
    have : pt (pure n) ∈ a ⁻¹' {0} := hUA (by
      simp [fn, FA_pure, hn, Nat.cast_add_one_ne_zero])
    simp [hh, show a (pt (pure n)) = 0 from this]
  have hq1 : ∀ n ∈ Eᶜ, h (pt (pure n)) = 1 := by
    intro n hn
    have hb0 : b (pt (pure n)) = 0 := hVB (by
      simp [fn, FA_pure, hn, Nat.cast_add_one_ne_zero])
    have ha0 : a (pt (pure n)) ≠ 0 := fun h0 ↦
      disjoint_left.1 hAB h0 hb0
    simp only [hh, hb0, abs_zero, add_zero]
    exact div_self (abs_ne_zero.2 ha0)
  have hcp : Continuous (h ∘ pt) := hc.comp continuous_pt
  have hlim : ∀ (S : Set ℕ) (c : ℝ) (u : Ultrafilter ℕ), S ∈ u →
      (∀ n ∈ S, h (pt (pure n)) = c) → h (pt u) = c := by
    intro S c u hS hSc
    have hcl : IsClosed {v : Ultrafilter ℕ | h (pt v) = c} := isClosed_eq hcp continuous_const
    refine hcl.mem_of_tendsto (Ultrafilter.tendsto_pure_self u) ?_
    filter_upwards [hS] with n hn using hSc n hn
  have hhp : h (pt betaNP) = 0 := hlim E 0 betaNP even_mem_betaNP hp0
  have hhq : h (pt betaNQ) = 1 := hlim Eᶜ 1 betaNQ odd_mem_betaNQ hq1
  have hre := eq_of_continuous hc
  have : (0 : ℝ) = 1 := by rw [← hhp, ← hhq, ← hre.1, ← hre.2]
  exact zero_ne_one this

end BetaNWithOpenPoint

end TopologyByExample
