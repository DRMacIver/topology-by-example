/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0311.Coordinates

/-!
# Density and continuity of the inverse

The triangular equations recover each parameter continuously from the group
coordinates. To prove density, project the closure of the range to each initial
segment. Varying a single parameter shows that this projection contains full
fibers over its projection onto the preceding coordinates. Compactness then
handles arbitrary initial segments.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Topology TopologicalSpace Set Filter Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0311

variable {I : Type} [LinearOrder I] {G : Type} [Group G] [TopologicalSpace G]
    {M : I → Type} [∀ i, Group (M i)] [∀ i, MetricSpace (M i)]
    (q : ∀ i, G →* M i) (hq : ∀ i, Continuous (q i))
    {D : ∀ i, Set (M i)} {e : ∀ i, D i}
    (f : Param e → G) (s : ∀ i, C(Param e, M i))
    (h : ∀ p i, q i (f p) = s i (truncate e i p) * (p.val i).val)

include hq h

private theorem embedding [WellFoundedLT I] [CompactSpace G] [∀ i, IsTopologicalGroup (M i)]
    (hsep : ∀ x y, (∀ i, q i x = q i y) → x = y) : IsEmbedding f := by
  let b (g : G) (i : I) := q i g
  have hb := (continuous_pi hq).isClosedEmbedding (f := b) fun x y he =>
    hsep x y (congrFun he)
  have hf : Continuous f := by
    apply hb.isEmbedding.continuous_iff.mpr
    refine continuous_pi fun i => ?_
    change Continuous (fun p => q i (f p))
    simp only [h]
    exact ((s i).continuous.comp (continuous_truncate e i)).mul
      (continuous_subtypeVal.comp ((continuous_apply i).comp continuous_subtypeVal))
  apply IsInducing.isEmbedding
  refine isInducing_iff_nhds.mpr fun p =>
    le_antisymm (map_le_iff_le_comap.mp (hf.tendsto p)) ?_
  let L := comap f (𝓝 (f p))
  have ht : Tendsto f L (𝓝 (f p)) := tendsto_comap
  have recover (i : I) : Tendsto (fun t : Param e => t.val i) L (𝓝 (p.val i)) := by
    refine wellFounded_lt.induction
      (C := fun i => Tendsto (fun t : Param e => t.val i) L (𝓝 (p.val i))) i ?_
    intro i ih
    have hr : Tendsto (truncate e i) L (𝓝 (truncate e i p)) := by
      rw [tendsto_subtype_rng, tendsto_pi_nhds]
      intro j
      by_cases hj : j < i
      · simpa [truncate, hj] using ih j hj
      · simpa [truncate, hj] using
          (show Tendsto (fun _ : Param e => e j) L (𝓝 (e j)) from tendsto_const_nhds)
    have hu := (((s i).continuous.tendsto _).comp hr).inv.mul (((hq i).tendsto _).comp ht)
    apply tendsto_subtype_rng.mpr
    simpa only [comp_apply, h, inv_mul_cancel_left] using hu
  exact tendsto_id'.mp (tendsto_subtype_rng.mpr (tendsto_pi_nhds.mpr recover))

variable [CompactSpace G]

private theorem shift [∀ i, IsTopologicalGroup (M i)] (hd : ∀ i, layer q i ⊆ closure (D i))
    (hsub : ∀ i, D i ⊆ layer q i)
    (p : Param e) (i : I) (k : G) (hk : ∀ j < i, q j k = 1) :
    ∃ x ∈ closure (range f), ∀ j ≤ i, q j x = q j (f p * k) := by
  classical
  let A := {x | ∀ j < i, q j x = q j (f p)}
  have hA : IsClosed A := by
    simpa only [A, ofPred_forall] using
      isClosed_iInter fun j => isClosed_iInter fun _ : j < i =>
        isClosed_eq (hq j) (continuous_const (y := q j (f p)))
  let v := s i (truncate e i p)
  let T := q i '' (closure (range f) ∩ A)
  have hc : IsClosed T := ((isClosed_closure.inter hA).isCompact.image (hq i)).isClosed
  have hv : D i ⊆ (fun m => v * m) ⁻¹' T := by
    intro m hm
    let u := update p.val i (⟨m, hm⟩ : D i)
    have hu (j : I) (hj : j ≠ i) : u j = p.val j := update_of_ne hj _ _
    have hfin : {j | u j ≠ e j}.Finite := by
      refine (p.property.insert i).subset fun j hj => ?_
      by_cases he : j = i
      · exact Or.inl he
      · exact Or.inr (show p.val j ≠ e j by rwa [← hu j he])
    let t : Param e := ⟨u, hfin⟩
    have hr (j) (hj : j ≤ i) : truncate e j t = truncate e j p :=
      truncate_congr e j _ _ fun l hl => hu l (hl.trans_le hj).ne
    refine ⟨f t, ⟨subset_closure (mem_range_self t), ?_⟩, ?_⟩
    · intro j hj
      have he : t.val j = p.val j := hu j hj.ne
      rw [h, h, hr j hj.le, he]
    · have he : t.val i = ⟨m, hm⟩ := update_self ..
      rw [h, hr i le_rfl, he]
  have hw : (p.val i).val * q i k ∈ layer q i := by
    obtain ⟨g, hg, he⟩ := hsub i (p.val i).property
    refine ⟨g * k, fun j hj => ?_, by rw [map_mul, he]⟩
    rw [map_mul, hg j hj, hk j hj, one_mul]
  have ht : v * ((p.val i).val * q i k) ∈ T :=
    closure_minimal hv (hc.preimage (continuous_const.mul continuous_id)) (hd i hw)
  obtain ⟨x, ⟨hx, ha⟩, he⟩ := ht
  refine ⟨x, hx, fun j hj => ?_⟩
  rw [map_mul]
  rcases hj.eq_or_lt with rfl | hji
  · rw [he, h, mul_assoc]
  · rw [ha j hji, hk j hji, mul_one]

private theorem dense [WellFoundedLT I] [IsTopologicalGroup G]
    [∀ i, IsTopologicalGroup (M i)] (hd : ∀ i, layer q i ⊆ closure (D i))
    (hsub : ∀ i, D i ⊆ layer q i)
    (hsep : ∀ x y, (∀ i, q i x = q i y) → x = y) : Dense (range f) := by
  let K := closure (range f)
  have hK : IsCompact K := isClosed_closure.isCompact
  have hn : K.Nonempty := by
    let p : Param e := ⟨e, by simp⟩
    exact ⟨f p, subset_closure (mem_range_self p)⟩
  intro g
  have initial (i : I) : ∃ x ∈ K, ∀ j ≤ i, q j x = q j g := by
    refine wellFounded_lt.induction
      (C := fun i => ∃ x ∈ K, ∀ j ≤ i, q j x = q j g) i ?_
    intro i ih
    obtain ⟨y, hy, he⟩ := realize q hK hn hq (Iio i) (fun j => q j g)
      (fun j => by
        obtain ⟨x, hx, hx'⟩ := ih j j.property
        exact ⟨x, hx, fun l hl => hx' l hl⟩)
    let k := y⁻¹ * g
    have hk (j) (hj : j < i) : q j k = 1 := by
      have he' : q j y = q j g := he ⟨j, hj⟩
      simp [k, he']
    let b (x : G) (j : Iic i) := q j x
    have hb : Continuous b := continuous_pi fun j => hq j
    have hv : range f ⊆ (fun z => b (z * k)) ⁻¹' (b '' K) := by
      rintro _ ⟨p, rfl⟩
      obtain ⟨x, hx, hx'⟩ := shift q hq f s h hd hsub p i k hk
      exact ⟨x, hx, funext fun j => hx' j j.property⟩
    have ht : b (y * k) ∈ b '' K := closure_minimal hv
      ((hK.image hb).isClosed.preimage (hb.comp (continuous_id.mul continuous_const))) hy
    obtain ⟨x, hx, hx'⟩ := ht
    rw [show y * k = g by simp [k]] at hx'
    exact ⟨x, hx, fun j hj => congrFun hx' ⟨j, hj⟩⟩
  obtain ⟨x, hx, hx'⟩ := realize q hK hn hq univ (fun j => q j g) (fun i => by
    obtain ⟨x, hx, he⟩ := initial i
    exact ⟨x, hx, fun j hj => he j hj⟩)
  exact hsep x g (fun j => hx' ⟨j, mem_univ _⟩) ▸ hx

omit h in
/-- A compact group separated by continuous homomorphisms to compact metric
groups has a dense Fréchet–Urysohn subspace. -/
theorem frechet_of_coordinates [WellFoundedLT I] [IsTopologicalGroup G]
    [∀ i, CompactSpace (M i)] [∀ i, IsTopologicalGroup (M i)]
    (hsep : ∀ x y, (∀ i, q i x = q i y) → x = y) :
    ∃ X : Set G, Dense X ∧ FrechetUrysohnSpace X := by
  have hD (i : I) : ∃ D : Set (M i), D.Countable ∧ 1 ∈ D ∧
      D ⊆ layer q i ∧ layer q i ⊆ closure D := by
    obtain ⟨U, hu, hd⟩ := exists_countable_dense (layer q i)
    refine ⟨insert 1 (Subtype.val '' U), (hu.image _).insert _, mem_insert _ _, ?_, ?_⟩
    · rintro _ (rfl | ⟨a, -, rfl⟩)
      · exact ⟨1, fun j _ => map_one _, map_one _⟩
      · exact a.property
    · intro a ha
      apply closure_mono (subset_insert _ _)
      exact image_closure_subset_closure_image continuous_subtypeVal
        ⟨⟨a, ha⟩, hd _, rfl⟩
  choose D hc he hsub hd using hD
  let e (i : I) : D i := ⟨1, he i⟩
  let : ∀ i, Countable (D i) := fun i => (hc i).to_subtype
  obtain ⟨u, t, hu⟩ := triangular q hq D e hsub
  have hEmb := embedding q hq u t hu hsep
  exact ⟨range u, dense q hq u t hu hd hsub hsep,
    hEmb.toHomeomorph.symm.isInducing.frechetUrysohnSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0311
