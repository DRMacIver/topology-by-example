/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.LineBooks
public import TopologyByExample.OpenProblems.Resolved.Separation
import all TopologyByExample.OpenProblems.Resolved.Separation
import all TopologyByExample.OpenProblems.Resolved.NoIrreducible
import all TopologyByExample.OpenProblems.Resolved.FanProducts
import all TopologyByExample.OpenProblems.Resolved.Transfer
import all TopologyByExample.OpenProblems.Resolved.ThreePoints
import all TopologyByExample.OpenProblems.Resolved.PairBound
import all TopologyByExample.OpenProblems.Resolved.SymmetricProducts
import Mathlib.Tactic

/-!
# Images of the pairs with a fixed vertex: corners

Let `Φ` be a homeomorphism of `F_n(X)` onto `F_n(Y)` for dendrites `X` and `Y`, where `n` is `2` or
`3`, such that `Φ` and its inverse map the pairs with a vertex of a simple triod to sets with at
most two elements (`IsGood`). Let `r` be a vertex in `X` and suppose that `Φ {r, x} = {a, b}` for a
point `x ≠ r` and different vertices `a` and `b`. Then `x` is a vertex (`not_pair_vertices`), and
the images of the pairs `{r, z}` with `z` near `x` do not contain `a` on one side of `x` and `b` on
another side (`not_corner`).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace unitInterval Metric
open TopologyByExample.DendriteTheory

namespace TopologyByExample.OpenProblems.Resolved.SymmetricProducts

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {n : ℕ}

/-- The homeomorphism and its inverse map pairs with a vertex to sets with at most two elements,
and pairs are large sets. -/
public structure IsGood [T1Space X] [T1Space Y]
    (Φ : SymmetricProductSpace X (n + 2) ≃ₜ SymmetricProductSpace Y (n + 2)) : Prop where
  /-- The symmetric product of the line embeds in the space of the same dimension. -/
  line : LineEmbeds (n + 1)
  /-- Pairs are large. -/
  large : IsLarge 2 (n + 2)
  /-- The images of pairs with a vertex have at most two elements. -/
  bound : ∀ r, IsVertex r → ∀ x, (pts (Φ (pair n r x))).ncard ≤ 2
  /-- The images of pairs with a vertex under the inverse map have at most two elements. -/
  bound' : ∀ a, IsVertex a → ∀ y, (pts (Φ.symm (pair n a y))).ncard ≤ 2

public theorem IsGood.symm [T1Space X] [T1Space Y]
    {Φ : SymmetricProductSpace X (n + 2) ≃ₜ SymmetricProductSpace Y (n + 2)} (h : IsGood Φ) :
    IsGood Φ.symm := ⟨h.line, h.large, h.bound', h.bound⟩

/-- The set with the elements `y` and `z`, depending on both elements. -/
def duo [T1Space X] (n : ℕ) (y z : X) : SymmetricProductSpace X (n + 2) :=
  tuple (Fin.cons y fun _ ↦ z)

theorem pts_duo [T1Space X] (y z : X) : pts (duo n y z) = {y, z} := by
  rw [duo, pts_tuple, Fin.range_cons, range_const]

theorem continuous_duo [T1Space X] {Z : Type} [TopologicalSpace Z] {f g : Z → X}
    (hf : Continuous f) (hg : Continuous g) : Continuous fun z ↦ duo n (f z) (g z) := by
  refine continuous_tuple.comp (continuous_pi fun l ↦ ?_)
  induction l using Fin.cases with
  | zero => exact hf
  | succ l => exact hg

/-- A set with at most two elements which contains two given points. -/
theorem eq_duo [T1Space X] {A : SymmetricProductSpace X (n + 2)} (hA : (pts A).ncard ≤ 2) {a b : X}
    (hab : a ≠ b) (ha : a ∈ pts A) (hb : b ∈ pts A) : duo n a b = A :=
  pts_injective ((pts_duo a b).trans (eq_of_subset_of_ncard_le
    (insert_subset ha (singleton_subset_iff.2 hb)) (by rwa [ncard_pair hab]) (pts_finite A)))

theorem pair_eq_duo [T1Space X] (a b : X) : pair n a b = duo n a b :=
  pts_injective ((pts_pair a b).trans (pts_duo a b).symm)

/-- The image of a pair of a vertex and another inner point contains a vertex. -/
theorem IsGood.exists_vertex [T2Space X] [T2Space Y] (hX : DendriteSpace X) (hY : DendriteSpace Y)
    {Φ : SymmetricProductSpace X (n + 2) ≃ₜ SymmetricProductSpace Y (n + 2)} (hΦ : IsGood Φ)
    {r x : X} (hr : IsVertex r) (hx : r ≠ x) (hxm : IsMiddle x) :
    ∃ v ∈ pts (Φ (pair n r x)), IsVertex v := by
  obtain ⟨k, ℓ, h, -⟩ := exists_fanSystem_arcs hX (injective_pair hx) (fun j ↦ by
    fin_cases j
    · exact hr.isMiddle
    · exact hxm) (E := ∅) finite_empty
  have hA : pts (pair n r x) = range ![r, x] := (pts_pair r x).trans (range_pair r x).symm
  obtain ⟨v, hv, hvv, -⟩ := (eventually_vertex hΦ.line hY Φ h hA hΦ.large).self_of_nhds (by
    rw [hA]
    rintro _ ⟨j, rfl⟩
    exact mem_iUnion.2 ⟨j, ⟨0, by have := h.two j; omega⟩, 0, le_rfl, (h.fan j).zero _⟩) 0 hr
    (hA ▸ mem_range_self 0)
  exact ⟨v, hv, hvv⟩

/-- The image of a pair of a vertex and an inner point which is not a vertex is not a pair of
vertices. -/
public theorem IsGood.not_pair_vertices [T2Space X] [T2Space Y] (hX : DendriteSpace X)
    {Φ : SymmetricProductSpace X (n + 2) ≃ₜ SymmetricProductSpace Y (n + 2)}
    (hY : DendriteSpace Y) (hΦ : IsGood Φ)
    {r x : X} (hx : r ≠ x) (hxv : ¬ IsVertex x) {a b : Y} (hab : a ≠ b)
    (ha : IsVertex a) (hb : IsVertex b) : Φ (pair n r x) ≠ pair n a b := by
  intro hq
  have := hX.1
  have := hX.2.1
  have hA : pts (pair n r x) = range ![r, x] := (pts_pair r x).trans (range_pair r x).symm
  have hB : pts (pair n a b) = range ![a, b] := (pts_pair a b).trans (range_pair a b).symm
  have hq' : Φ.symm (pair n a b) = pair n r x := by rw [← hq, Φ.symm_apply_apply]
  obtain ⟨k', ℓ', h', -⟩ := exists_fanSystem_arcs hY (injective_pair hab) (fun j ↦ by
    fin_cases j
    · exact ha.isMiddle
    · exact hb.isMiddle) (E := ∅) finite_empty
  obtain ⟨k, ℓ, h, hT⟩ := exists_image_fans hX Φ.symm h' hB hΦ.large (injective_pair hx)
    (by rw [hq', hA])
  have hΨ : Tendsto Φ.symm (𝓝 (pair n a b)) (𝓝 (pair n r x)) := by
    have h1 := Φ.symm.continuous.tendsto (pair n a b)
    rwa [hq'] at h1
  have hev := hT.and ((eventually_vertex hΦ.line hX Φ.symm h' hB hΦ.large).and
    (hΨ.eventually (h.eventually_shortLegs hA)))
  have h1 := ((isBookCenter_pair (n := n) a (h'.fan 1) (h'.three 1 hb)).inter_nhds hev).map
    (ψ := Φ.symm) Φ.symm.continuous.continuousOn Φ.symm.injective.injOn
  change IsBookCenter 0 _ (Φ.symm (pair n a b)) at h1
  rw [hq'] at h1
  have hxs : x ∈ shortLegs ℓ :=
    ⟨1, ⟨0, by have := h.two 1; omega⟩, 0, le_rfl, one_pos, (h.fan 1).zero _⟩
  refine not_isBookCenter_fixed (m := 0) h (r := r) (by omega) (u := fun _ ↦ x)
    (fun i j _ ↦ Subsingleton.elim (α := Fin 1) i j) (fun _ ↦ hx.symm) (fun _ ↦ hxs)
    (fun _ j hj hjx ↦ hxv (hjx ▸ hj)) (by rw [pts_pair, range_const]) (h1.mono ?_)
  rintro _ ⟨_, ⟨⟨y, hy, rfl⟩, g1, g2, g3⟩, rfl⟩
  have hyℓ : pts (pair n a y) ⊆ ⋃ j, legs (ℓ' j) := by
    rw [pts_pair]
    exact insert_subset (mem_iUnion.2 ⟨0, ⟨0, by have := h'.two 0; omega⟩, 0, le_rfl,
      (h'.fan 0).zero _⟩) (singleton_subset_iff.2 (mem_iUnion.2 ⟨1, hy⟩))
  refine ⟨?_, fun z hz ↦ ?_, hΦ.bound' a ha y⟩
  · obtain ⟨v, hv, hvv, hvC⟩ := g2 hyℓ 0 ha (Or.inl rfl)
    rw [pts_pair] at hv
    rcases hv with rfl | hv
    · exact hvC
    · exact (hxv ((mem_singleton_iff.1 hv) ▸ hvv)).elim
  · obtain ⟨j, i, t, ht, ht1, rfl⟩ := g3 (g1 hyℓ) hz
    exact ⟨j, i, t, ht, ht1.le, rfl⟩

/-- The images of the pairs `{r, z}` with `z` near `x` do not contain `a` on one side of `x` and
`b` on another side. -/
public theorem IsGood.not_corner [T2Space X] [T2Space Y] (hX : DendriteSpace X)
    (hY : DendriteSpace Y)
    {Φ : SymmetricProductSpace X (n + 2) ≃ₜ SymmetricProductSpace Y (n + 2)} (hΦ : IsGood Φ)
    {r x : X} (hr : IsVertex r) (hx : r ≠ x) (hxv : IsVertex x) {a b : Y} (hab : a ≠ b)
    (hq : Φ (pair n r x) = pair n a b)
    {k : Fin 2 → ℕ} {ℓ : ∀ j, Fin (k j) → ℝ → X} (h : IsFanSystem ℓ ![r, x])
    (hz : ∀ N ∈ 𝓝 x, ∃ z₁ ∈ N, ∃ z₂ ∈ N, z₁ ≠ x ∧ z₂ ≠ x ∧ x ∈ arcHull z₁ z₂ ∧
      z₁ ∈ legs (ℓ 1) ∧ z₂ ∈ legs (ℓ 1) ∧ a ∈ pts (Φ (pair n r z₁)) ∧
      b ∈ pts (Φ (pair n r z₂))) : False := by
  have hA : pts (pair n r x) = range ![r, x] := (pts_pair r x).trans (range_pair r x).symm
  have hB : pts (pair n a b) = range ![a, b] := (pts_pair a b).trans (range_pair a b).symm
  have hq' : Φ.symm (pair n a b) = pair n r x := by rw [← hq, Φ.symm_apply_apply]
  obtain ⟨k', ℓ', h', hT⟩ := exists_image_fans hY Φ h hA hΦ.large (injective_pair hab)
    (by rw [hq, hB])
  obtain ⟨k₂, ℓ₂, h₂, hT₂⟩ := exists_image_fans hX Φ.symm h' hB hΦ.large (injective_pair hx)
    (by rw [hq', hA])
  have hΨ : Tendsto Φ.symm (𝓝 (pair n a b)) (𝓝 (pair n r x)) := by
    have h1 := Φ.symm.continuous.tendsto (pair n a b)
    rwa [hq'] at h1
  have hev := hT₂.and (hΨ.eventually (eventually_vertex hΦ.line hY Φ h₂ hA hΦ.large))
  -- the small pairs near `{a, b}`
  let G : Fin (k' 0) → Fin (k' 1) → ℝ × ℝ → SymmetricProductSpace Y (n + 2) := fun i j z ↦
    duo n (ℓ' 0 i z.1) (ℓ' 1 j z.2)
  have ha0 : ∀ i, ℓ' 0 i 0 = a := (h'.fan 0).zero
  have hb0 : ∀ j, ℓ' 1 j 0 = b := (h'.fan 1).zero
  have hG : ∀ i j, Continuous (G i j) := fun i j ↦
    continuous_duo (((h'.fan 0).continuous i).comp continuous_fst)
      (((h'.fan 1).continuous j).comp continuous_snd)
  have hG0 : ∀ i j, G i j 0 = pair n a b := fun i j ↦ by
    change duo n (ℓ' 0 i 0) (ℓ' 1 j 0) = _
    rw [ha0, hb0, pair_eq_duo]
  have hev' : ∀ᶠ z in 𝓝 (0 : ℝ × ℝ), ∀ i j, _ := eventually_all.2 fun i ↦ eventually_all.2 fun j ↦
    ((hG0 i j ▸ (hG i j).tendsto 0 : Tendsto (G i j) (𝓝 0) (𝓝 (pair n a b)))).eventually hev
  obtain ⟨ε, hε, hεG⟩ := Metric.eventually_nhds_iff.1 hev'
  have hΦr : Tendsto (fun z ↦ Φ (pair n r z)) (𝓝 x) (𝓝 (pair n a b)) := by
    have h1 := (Φ.continuous.comp (continuous_pair (n := n) r)).tendsto x
    change Tendsto _ _ (𝓝 (Φ (pair n r x))) at h1
    rwa [hq] at h1
  obtain ⟨U, hU, hℓU, hd⟩ := h₂.sep
  have hrU : r ∈ U 0 := by
    have h8 : ℓ₂ 0 ⟨0, by have := h₂.two 0; omega⟩ 0 = r := (h₂.fan 0).zero _
    rw [← h8]
    exact hℓU _ _ _
  have hxU : x ∈ U 1 := by
    have h8 : ℓ₂ 1 ⟨0, by have := h₂.two 1; omega⟩ 0 = x := (h₂.fan 1).zero _
    rw [← h8]
    exact hℓU _ _ _
  obtain ⟨z₁, hz₁, z₂, hz₂, hz₁x, hz₂x, hxz, hz₁ℓ, hz₂ℓ, ha, hb⟩ := hz _
    ((((continuous_pair (n := n) r).tendsto x).eventually hT).and
      ((hΦr.eventually ((h'.eventually_meets hB).and (h'.eventually_lt hB hε))).and
        ((hU 1).mem_nhds hxU)))
  have hrℓ : ∀ z ∈ legs (ℓ 1), pts (pair n r z) ⊆ ⋃ j, legs (ℓ j) := fun z hz ↦ by
    rw [pts_pair]
    exact insert_subset (mem_iUnion.2 ⟨0, ⟨0, by have := h.two 0; omega⟩, 0, le_rfl,
      (h.fan 0).zero _⟩) (singleton_subset_iff.2 (mem_iUnion.2 ⟨1, hz⟩))
  obtain ⟨U', hU', hℓU', hd'⟩ := h'.sep
  have hne : ∀ i j s t, ℓ' 0 i s ≠ ℓ' 1 j t := fun i j s t h1 ↦
    disjoint_left.1 (hd' 0 1 (by decide)) (hℓU' 0 i s) (h1 ▸ hℓU' 1 j t)
  obtain ⟨j, τ, hτ, hj⟩ := hz₁.2.1.1 (hz₁.1 (hrℓ z₁ hz₁ℓ)) 1
  obtain ⟨i, ρ, hρ, hi⟩ := hz₂.2.1.1 (hz₂.1 (hrℓ z₂ hz₂ℓ)) 0
  have hτε := hz₁.2.1.2 _ _ _ hτ hj
  have hρε := hz₂.2.1.2 _ _ _ hρ hi
  have e1 : G i j (0, τ) = Φ (pair n r z₁) := by
    change duo n (ℓ' 0 i 0) (ℓ' 1 j τ) = _
    exact eq_duo (hΦ.bound r hr z₁) (hne _ _ _ _) (by rwa [ha0]) hj
  have e2 : G i j (ρ, 0) = Φ (pair n r z₂) := by
    change duo n (ℓ' 0 i ρ) (ℓ' 1 j 0) = _
    exact eq_duo (hΦ.bound r hr z₂) (hne _ _ _ _) hi (by rwa [hb0])
  have hinj : ∀ z, Φ (pair n r z) = G i j 0 → z = x := fun z h1 ↦
    pair_injective (n := n) r (Φ.injective (h1.trans ((hG0 i j).trans hq.symm)))
  have hτ0 : 0 < τ := lt_of_le_of_ne hτ fun h1 ↦ hz₁x (hinj _ (by rw [← e1, ← h1]; rfl))
  have hρ0 : 0 < ρ := lt_of_le_of_ne hρ fun h1 ↦ hz₂x (hinj _ (by rw [← e2, ← h1]; rfl))
  -- the connected family of sets which avoid `x`
  let S : Set (ℝ × ℝ) := insert (ρ, 0) (insert (0, τ) (Ioc 0 ρ ×ˢ Ioc 0 τ))
  have hS : IsPreconnected S := by
    refine (isPreconnected_Ioc.prod isPreconnected_Ioc).subset_closure
      (fun z hz ↦ Or.inr (Or.inr hz)) ?_
    rw [closure_prod_eq, closure_Ioc hρ0.ne, closure_Ioc hτ0.ne]
    exact insert_subset ⟨right_mem_Icc.2 hρ, left_mem_Icc.2 hτ⟩
      (insert_subset ⟨left_mem_Icc.2 hρ, right_mem_Icc.2 hτ⟩
        (prod_mono Ioc_subset_Icc_self Ioc_subset_Icc_self))
  have hSI : ∀ z ∈ S, 0 ≤ z.1 ∧ z.1 < ε ∧ 0 ≤ z.2 ∧ z.2 < ε := by
    rintro z (rfl | rfl | hz)
    · exact ⟨hρ, hρε, le_rfl, hε⟩
    · exact ⟨le_rfl, hε, hτ, hτε⟩
    · exact ⟨hz.1.1.le, hz.1.2.trans_lt hρε, hz.2.1.le, hz.2.2.trans_lt hτε⟩
  have hSG : ∀ z ∈ S, pts (Φ.symm (G i j z)) ⊆ ⋃ j, legs (ℓ₂ j) ∧ _ := fun z hz ↦ by
    obtain ⟨a1, a2, a3, a4⟩ := hSI z hz
    obtain ⟨g1, g2⟩ := hεG (y := z) (by
      rw [dist_zero_right, Prod.norm_def, Real.norm_eq_abs, Real.norm_eq_abs, abs_of_nonneg a1,
        abs_of_nonneg a3]
      exact max_lt a2 a4) i j
    have g3 : pts (Φ.symm (G i j z)) ⊆ ⋃ j, legs (ℓ₂ j) := g1 (by
      rw [pts_duo]
      exact insert_subset (mem_iUnion.2 ⟨0, i, _, a1, rfl⟩) (singleton_subset_iff.2
        (mem_iUnion.2 ⟨1, j, _, a3, rfl⟩)))
    exact ⟨g3, g2 g3⟩
  have hxS : ∀ z ∈ S, x ∉ pts (Φ.symm (G i j z)) := by
    intro z hz hxz'
    have g1 := (hSG z hz).2 1 hxv hxz'
    rcases hz with rfl | rfl | hz
    · rw [e2, Φ.symm_apply_apply, pts_pair] at hxz'
      exact hxz'.elim (fun h1 ↦ hx h1.symm) fun h1 ↦ hz₂x h1.symm
    · rw [e1, Φ.symm_apply_apply, pts_pair] at hxz'
      exact hxz'.elim (fun h1 ↦ hx h1.symm) fun h1 ↦ hz₁x h1.symm
    · obtain ⟨v, hv, -, hvC⟩ := g1
      rw [Φ.apply_symm_apply, pts_duo] at hvC
      rw [hq, pts_pair] at hv
      rcases hv with hv | hv
      · rcases hvC with h1 | h1
        · exact hz.1.1.ne' ((h'.fan 0).inj i i _ 0 hz.1.1.le le_rfl
            (h1.symm.trans (hv.trans (ha0 i).symm))).1
        · exact hne i j 0 z.2 ((ha0 i).trans (hv.symm.trans h1))
      · have hv' : v = b := hv
        rcases hvC with h1 | h1
        · exact hne i j z.1 0 (h1.symm.trans (hv'.trans (hb0 j).symm))
        · have h1' : v = ℓ' 1 j z.2 := h1
          exact hz.2.1.ne' ((h'.fan 1).inj j j _ 0 hz.2.1.le le_rfl
            (h1'.symm.trans (hv'.trans (hb0 j).symm))).1
  obtain ⟨z, hz, hzU, hzx, hz'⟩ := exists_sameSide hX (b := x) (y := z₁)
    (D := (fun z ↦ Φ.symm (G i j z)) '' S) (B₁ := pair n r z₁) (B₂ := pair n r z₂)
    (hS.image _ (Φ.symm.continuous.comp (hG i j)).continuousOn)
    (Or.inl (by
      rintro _ ⟨z, hz, rfl⟩
      exact hxS z hz)) (hU 1) (hU 0) (hd 1 0 (by decide)) (by
      rintro _ ⟨z, hz, rfl⟩ w hw
      obtain ⟨l, i, t, -, rfl⟩ := mem_iUnion.1 ((hSG z hz).1 hw)
      fin_cases l
      · exact Or.inr (hℓU _ _ _)
      · exact Or.inl (hℓU _ _ _))
    ⟨(0, τ), Or.inr (Or.inl rfl), by
      change Φ.symm (G i j (0, τ)) = _
      rw [e1, Φ.symm_apply_apply]⟩
    ⟨(ρ, 0), Or.inl rfl, by
      change Φ.symm (G i j (ρ, 0)) = _
      rw [e2, Φ.symm_apply_apply]⟩ (Or.inr rfl) hz₁.2.2 hz₁x
  rcases hz with hz | hz
  · exact disjoint_left.1 (hd 0 1 (by decide)) hrU (hz ▸ hzU)
  · exact hz' (by rwa [mem_singleton_iff.1 hz])

end TopologyByExample.OpenProblems.Resolved.SymmetricProducts
