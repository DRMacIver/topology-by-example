/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55
public import TopologyByExample.OpenProblems.Solutions.DieudonneComplete

/-!
# Extreme amenability forces dense difference sets

If finitely many translates of a set have dense union and its differences miss
an open set, a right uniformly continuous function separates the set from one
of its translates. The closure of the orbit of this function in the product
of unit intervals is a compact flow without a fixed point.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Filter Topology
open scoped Uniformity
open TopologyByExample.OpenProblems.Opit2Ch38To55
open TopologyByExample.OpenProblems.Solutions.DieudonneComplete

namespace TopologyByExample.Glasner

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- A common modulus of continuity with respect to right translation. -/
private def RightUniform (f : G → unitInterval) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ V ∈ 𝓝 (1 : G), ∀ x y : G, y * x⁻¹ ∈ V → dist (f y) (f x) ≤ ε

private theorem RightUniform.continuous {f : G → unitInterval} (hf : RightUniform f) :
    Continuous f := by
  refine continuous_iff_continuousAt.mpr fun x ↦ Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
  obtain ⟨V, hv, h⟩ := hf _ (half_pos hε)
  have hc : Continuous (fun y ↦ y * x⁻¹) := continuous_mul_const _
  filter_upwards [hc.continuousAt (x := x) |>.preimage_mem_nhds
    (show V ∈ 𝓝 (x * x⁻¹) by simpa using hv)] with y hy
  exact lt_of_le_of_lt (h x y hy) (half_lt_self hε)

/-- Right uniform continuity keeps the action jointly continuous after taking the
pointwise closure of all translates. -/
private theorem constant_in_closure (he : IsExtremelyAmenable G)
    {f : G → unitInterval} (hf : RightUniform f) :
    ∃ c : unitInterval, (fun _ : G ↦ c) ∈ closure (range (fun t x : G ↦ f (x * t))) := by
  let orbit (t x : G) := f (x * t)
  let K := closure (range orbit)
  have hc : IsClosed K := isClosed_closure
  have : CompactSpace K := isCompact_iff_compactSpace.mp hc.isCompact
  have : Nonempty K := ⟨⟨orbit 1, subset_closure (mem_range_self _)⟩⟩
  let shift (g : G) (b : G → unitInterval) (x : G) := b (x * g)
  have hs (g : G) : MapsTo (shift g) K K := by
    have hcont : Continuous (shift g) := continuous_pi fun x ↦ continuous_apply (x * g)
    change closure (range orbit) ⊆ shift g ⁻¹' K
    apply closure_minimal _ (hc.preimage hcont)
    rintro _ ⟨t, rfl⟩
    exact subset_closure (show shift g (orbit t) ∈ range orbit from
      ⟨g * t, funext fun x ↦ by simp [shift, orbit, mul_assoc]⟩)
  let act (g : G) (b : K) : K := ⟨shift g b.val, hs g b.property⟩
  have hjoint : Continuous (fun p : G × K ↦ act p.1 p.2) := by
    apply Continuous.subtype_mk
    refine continuous_pi fun x ↦ continuous_iff_continuousAt.mpr fun p ↦ ?_
    refine Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
    obtain ⟨V, hv, h⟩ := hf _ (half_pos hε)
    have hmod (u v : G) (hvu : v * u⁻¹ ∈ V) (b : K) :
        dist (b.val v) (b.val u) ≤ ε / 2 := by
      have hsub : range orbit ⊆ {F : G → unitInterval | dist (F v) (F u) ≤ ε / 2} := by
        rintro _ ⟨t, rfl⟩
        exact h (u * t) (v * t) (by simpa [mul_assoc] using hvu)
      exact closure_minimal hsub (isClosed_le ((continuous_apply _).dist
        (continuous_apply _)) continuous_const) b.property
    let y := x * p.1
    have hc₁ : Continuous (fun q : G × K ↦ x * q.1 * y⁻¹) :=
      (continuous_const.mul continuous_fst).mul continuous_const
    have hc₂ : Continuous (fun q : G × K ↦ q.2.val y) :=
      (continuous_apply _).comp (continuous_subtypeVal.comp continuous_snd)
    filter_upwards [hc₁.continuousAt (x := p) |>.preimage_mem_nhds
      (show V ∈ 𝓝 (x * p.1 * y⁻¹) by simpa [y] using hv),
      Metric.tendsto_nhds.mp (hc₂.continuousAt (x := p)) _ (half_pos hε)] with q hq hdist
    refine (dist_triangle (q.2.val (x * q.1)) (q.2.val y) (p.2.val y)).trans_lt ?_
    exact (add_lt_add_of_le_of_lt (hmod y (x * q.1) hq q.2) hdist).trans_eq (add_halves _)
  have hG : IsGAction act := by
    refine ⟨hjoint, ?_, ?_⟩
    · intro b
      exact Subtype.ext (funext fun x ↦ congrArg b.val (mul_one x))
    · intro g h b
      exact Subtype.ext (funext fun x ↦ congrArg b.val (mul_assoc x g h).symm)
  obtain ⟨b, hb⟩ := he K act inferInstance inferInstance inferInstance hG
  have hconst : (fun _ : G ↦ b.val 1) = b.val := by
    funext x
    have hh : b.val (1 * x) = b.val 1 := congrArg (fun c : K ↦ c.val 1) (hb x)
    simpa using hh.symm
  exact ⟨b.val 1, hconst.symm ▸ b.property⟩

/-- Outside the closure of the differences, the original set and the corresponding
translate can be separated by a right uniformly continuous function. -/
private theorem separator {S : Set G} (hs : S.Nonempty) {g : G}
    (hg : g ∉ closure {d : G | ∃ x ∈ S, ∃ y ∈ S, d = x * y⁻¹}) :
    ∃ f : G → unitInterval, RightUniform f ∧ ∀ x ∈ S, f x = 0 ∧ f (g * x) = 1 := by
  let D := {d : G | ∃ x ∈ S, ∃ y ∈ S, d = x * y⁻¹}
  let V := (fun x : G ↦ x⁻¹ * g) ⁻¹' (closure D)ᶜ
  have hopen : IsOpen V :=
    isClosed_closure.isOpen_compl.preimage (continuous_inv.mul continuous_const)
  have hv : (1 : G) ∈ V := by simpa [V, D] using hg
  let u := IsTopologicalGroup.rightUniformSpace G
  have hE : {p : G × G | p.2 * p.1⁻¹ ∈ V} ∈ @uniformity G u := by
    change _ ∈ Filter.comap (fun p : G × G ↦ p.2 * p.1⁻¹) (𝓝 1)
    exact Filter.mem_comap.mpr ⟨V, hopen.mem_nhds hv, subset_rfl⟩
  obtain ⟨ρ, self, symm, tri, bnd, uc, sep⟩ :=
    @exists_bounded_pseudometric_of_mem_uniformity G u _ hE
  have := hs.to_subtype
  let d (x : G) := ⨅ y : S, ρ y.val x
  have low (x : G) : BddBelow (range fun y : S ↦ ρ y.val x) :=
    ⟨0, by rintro _ ⟨y, rfl⟩; exact (bnd _ _).1⟩
  have le (x : G) (y : S) : d x ≤ ρ y.val x := ciInf_le (low x) y
  obtain ⟨z, hz⟩ := hs
  let f (x : G) : unitInterval :=
    ⟨d x, le_ciInf fun _ ↦ (bnd _ _).1, (le x ⟨z, hz⟩).trans (bnd _ _).2⟩
  have step (x y : G) : d x - d y ≤ ρ x y := by
    rw [sub_le_comm]
    refine le_ciInf fun w ↦ ?_
    have ht := tri w.val y x
    rw [symm y x] at ht
    exact sub_le_iff_le_add.mpr ((le x w).trans ht)
  refine ⟨f, ?_, fun x hx ↦ ⟨?_, ?_⟩⟩
  · intro ε hε
    have h : {p : G × G | ρ p.1 p.2 < ε} ∈
        Filter.comap (fun p : G × G ↦ p.2 * p.1⁻¹) (𝓝 1) := uc ε hε
    obtain ⟨W, hw, hsub⟩ := Filter.mem_comap.mp h
    refine ⟨W, hw, fun x y hyx ↦ ?_⟩
    have hxy : ρ x y < ε := hsub (show (x, y) ∈ _ from hyx)
    rw [Subtype.dist_eq, Real.dist_eq, abs_sub_le_iff]
    exact ⟨(step y x).trans (by rw [symm]; exact hxy.le), (step x y).trans hxy.le⟩
  · apply Subtype.ext
    exact le_antisymm ((le x ⟨x, hx⟩).trans_eq (self x)) (f x).property.1
  · apply Subtype.ext
    refine le_antisymm (f (g * x)).property.2 (le_ciInf fun y ↦ le_of_not_gt fun ht ↦ ?_)
    have hmem : g * x * y.val⁻¹ ∈ V := sep _ _ ht
    apply hmem
    apply subset_closure
    exact ⟨y.val, y.property, x, hx, by group⟩

/-- If finitely many left translates of a set have dense union in an extremely amenable
group, the differences of two elements of the set form a dense subset. -/
theorem dense_differences_of_translates {ι : Type*} [Finite ι]
    (he : IsExtremelyAmenable G) (S : Set G) (p : ι → G)
    (hd : Dense {x : G | ∃ i, p i * x ∈ S}) :
    Dense {d : G | ∃ x ∈ S, ∃ y ∈ S, d = x * y⁻¹} := by
  intro g
  by_contra hg
  obtain ⟨y, i, hi⟩ := hd.nonempty
  obtain ⟨f, hf, hs⟩ := separator ⟨p i * y, hi⟩ hg
  let K := ⋃ i, {b : G → unitInterval | b (p i) = 0 ∧ b (g * p i) = 1}
  have hK : IsClosed K := isClosed_iUnion_of_finite fun _ ↦
    (isClosed_eq (continuous_apply _) continuous_const).inter
      (isClosed_eq (continuous_apply _) continuous_const)
  let orbit (t x : G) := f (x * t)
  have ho : Continuous orbit := continuous_pi fun x ↦
    hf.continuous.comp (continuous_const.mul continuous_id)
  have hr : range orbit ⊆ K := by
    rintro _ ⟨t, rfl⟩
    refine closure_minimal ?_ (hK.preimage ho) (hd t)
    rintro z ⟨j, hj⟩
    obtain ⟨h₁, h₂⟩ := hs _ hj
    exact mem_iUnion.mpr ⟨j, h₁, by simpa only [orbit, mul_assoc] using h₂⟩
  obtain ⟨c, hc⟩ := constant_in_closure he hf
  obtain ⟨_, h₀, h₁⟩ := mem_iUnion.mp (closure_minimal hr hK hc)
  exact zero_ne_one (α := unitInterval) (h₀.symm.trans h₁)

/-- For a dense cyclic subgroup of an extremely amenable group, the powers indexed by
the difference set of any syndetic set of integers are dense. -/
theorem dense_differences_of_extremely (a : G) (ha : Dense {g : G | ∃ k : ℤ, g = a ^ k})
    (he : IsExtremelyAmenable G) (S : Set ℤ)
    (hS : ∃ F : Finset ℤ, ∀ n : ℤ, ∃ f ∈ F, n - f ∈ S) :
    Dense ((fun n : ℤ ↦ a ^ n) '' {d : ℤ | ∃ x ∈ S, ∃ y ∈ S, d = x - y}) := by
  obtain ⟨F, hF⟩ := hS
  let A := (fun n : ℤ ↦ a ^ n) '' S
  have h : Dense {t : G | ∃ i : F, a ^ (-i.val) * t ∈ A} := by
    apply ha.mono
    rintro _ ⟨n, rfl⟩
    obtain ⟨i, hi, hn⟩ := hF n
    exact ⟨⟨i, hi⟩, n - i, hn, by rw [← zpow_add, show n - i = -i + n by omega]⟩
  apply (dense_differences_of_translates he A (fun i : F ↦ a ^ (-i.val)) h).mono
  rintro _ ⟨_, ⟨x, hx, rfl⟩, _, ⟨y, hy, rfl⟩, rfl⟩
  exact ⟨x - y, ⟨x, hx, y, hy, rfl⟩, by simp only [sub_eq_add_neg, zpow_add, zpow_neg]⟩

end TopologyByExample.Glasner
