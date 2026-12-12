/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0718.Trees
public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.Theorems.SeparatedRealSubsets

/-!
# Local real charts on a finite arc hull

For each ordered pair of arcs mark the last point of the first that
belongs to the second. Their intersection is an initial segment by
hereditary unicoherence. Away from the marks and the root, a point on
an arc therefore has a neighborhood in that arc open in the whole tree.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology unitInterval
open TopologyByExample.OpenProblems.Solutions.TbeOp0058

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0718

variable {X : Type} [MetricSpace X]

private theorem chart_of_arc {Z : Type} [TopologicalSpace Z] {q : I → Z}
    (hq : IsEmbedding q) {t : I} (ht₀ : t ≠ 0) (ht₁ : t ≠ 1)
    {O : Set Z} (ho : IsOpen O) (ht : q t ∈ O) (hs : O ⊆ range q) :
    ∃ U : Set Z, IsOpen U ∧ q t ∈ U ∧ Nonempty (U ≃ₜ ℝ) := by
  obtain ⟨V, hv, he⟩ := IsInducing.subtypeVal.isOpen_iff.mp (ho.preimage hq.continuous)
  have htV : t.val ∈ V := show t ∈ (Subtype.val : I → ℝ) ⁻¹' V by rw [he]; exact ht
  have hm : t.val ∈ Ioo (0 : ℝ) 1 :=
    ⟨unitInterval.pos_iff_ne_zero.mpr ht₀, unitInterval.lt_one_iff_ne_one.mpr ht₁⟩
  obtain ⟨a, b, hab, hsub⟩ := mem_nhds_iff_exists_Ioo_subset.mp
    ((hv.inter isOpen_Ioo).mem_nhds (show t.val ∈ V ∩ Ioo (0 : ℝ) 1 from ⟨htV, hm⟩))
  let J := (Subtype.val : I → ℝ) ⁻¹' Ioo a b
  have hJ : J ⊆ q ⁻¹' O := by
    rw [← he]
    exact fun _ hu ↦ (hsub hu).1
  obtain ⟨W, hw, heW⟩ := hq.isInducing.isOpen_iff.mp
    (show IsOpen J from isOpen_Ioo.preimage continuous_subtypeVal)
  have hU : q '' J = W ∩ O := by
    ext z
    constructor
    · rintro ⟨u, hu, rfl⟩
      exact ⟨show u ∈ q ⁻¹' W by rw [heW]; exact hu, hJ hu⟩
    · rintro ⟨hzw, hzo⟩
      obtain ⟨u, rfl⟩ := hs hzo
      exact ⟨u, by rw [← heW]; exact hzw, rfl⟩
  have hreal : (Subtype.val : I → ℝ) '' J = Ioo a b := by
    apply image_preimage_eq_of_subset
    intro x hx
    exact ⟨⟨x, Ioo_subset_Icc_self ((hsub hx).2)⟩, rfl⟩
  refine ⟨q '' J, hU.symm ▸ hw.inter ho, mem_image_of_mem _ hab, ⟨?_⟩⟩
  exact (hq.homeomorphImage J).symm.trans ((IsEmbedding.subtypeVal.homeomorphImage J).trans
    ((Homeomorph.setCongr hreal).trans
      (SeparatedRealSubsets.intervalReal a b (hab.1.trans hab.2))))

private theorem intersection_initial (T : TreeMap X) (hX : IsDendroid X)
    (j i : T.index) :
    ∃ m : I, T.path j ⁻¹' range (T.path i) = Iic m := by
  let S := T.path j ⁻¹' range (T.path i)
  have h₀ : (0 : I) ∈ S := ⟨0, (T.source i).trans (T.source j).symm⟩
  have hs : IsClosed S := (isCompact_range (T.cont i)).isClosed.preimage (T.cont j)
  obtain ⟨m, hm, hmax⟩ := hs.isCompact.exists_isGreatest ⟨0, h₀⟩
  refine ⟨m, Subset.antisymm (fun _ hx ↦ hmax hx) ?_⟩
  intro t ht
  rcases T.simple j with hj | hj
  · have h : IsPreconnected S := hj.isInducing.isPreconnected_image.mp (by
      unfold S
      rw [image_preimage_eq_inter_range]
      exact hereditary hX _ _ (isCompact_range (T.cont i)) (isPreconnected_range (T.cont i))
        (isCompact_range (T.cont j)) (isPreconnected_range (T.cont j)))
    exact h.ordConnected.out h₀ hm ⟨bot_le, ht⟩
  · change T.path j t ∈ range (T.path i)
    rw [hj t]
    exact h₀

/-- A finite rooted family of arcs in a dendroid admits local real charts
except at a finite set of vertices. -/
theorem TreeMap.charts (T : TreeMap X) (hX : IsDendroid X) :
    ∃ F : Set T.carrier, F.Finite ∧ ∀ x : T.carrier, x ∉ F →
      ∃ U : Set T.carrier, IsOpen U ∧ x ∈ U ∧ Nonempty (U ≃ₜ ℝ) := by
  let : Finite T.index := T.finite
  choose m hm using intersection_initial T hX
  let mark (p : T.index × T.index) := T.path p.1 (m p.1 p.2)
  let F := insert T.root (range mark)
  refine ⟨Subtype.val ⁻¹' F, ((finite_range mark).insert _).preimage Subtype.val_injective.injOn,
    ?_⟩
  intro x hx
  have hroot : x.val ≠ T.root := fun e ↦ hx (.inl e)
  have hmark (j i : T.index) : T.path j (m j i) ≠ x.val :=
    fun e ↦ hx (.inr ⟨(j, i), e⟩)
  obtain ⟨i, t, ht⟩ := mem_iUnion.mp (show x.val ∈ ⋃ i, range (T.path i) by
    rw [← T.cover]; exact x.property)
  have hi : IsEmbedding (T.path i) :=
    (T.simple i).resolve_right fun h ↦ hroot (ht.symm.trans ((h t).trans (T.source i)))
  have h₀ : t ≠ 0 := by
    rintro rfl
    exact hroot (ht.symm.trans (T.source i))
  have ht' (j : T.index) (u : I) (hu : T.path j u = x.val) : u ≤ m j i := by
    change u ∈ Iic (m j i)
    rw [← hm j i]
    exact ⟨t, ht.trans hu.symm⟩
  have h₁ : t ≠ 1 := by
    intro he
    have hti := (ht' i t ht).antisymm (he.symm ▸ (le_top : m i i ≤ (1 : I)))
    exact hmark i i (hti ▸ ht)
  let B := ⋃ j, T.path j '' Ici (m j i)
  have hb : IsClosed B := isClosed_iUnion_of_finite fun j ↦
    (T.cont j).isClosedMap _ isClosed_Ici
  have hxb : x.val ∉ B := by
    intro h
    obtain ⟨j, u, hu, he⟩ := mem_iUnion.mp h
    exact hmark j i ((ht' j u he).antisymm hu ▸ he)
  have hs (s : I) : T.path i s ∈ T.carrier := by
    rw [T.cover]
    exact mem_iUnion.mpr ⟨i, mem_range_self s⟩
  let q := codRestrict (T.path i) T.carrier hs
  have hqx : q t = x := Subtype.ext ht
  have hsub : (Subtype.val : T.carrier → X) ⁻¹' Bᶜ ⊆ range q := by
    intro y hy
    obtain ⟨j, u, he⟩ := mem_iUnion.mp (show y.val ∈ ⋃ j, range (T.path j) by
      rw [← T.cover]; exact y.property)
    have hu : u < m j i := lt_of_not_ge fun h ↦ hy (mem_iUnion.mpr ⟨j, u, h, he⟩)
    have hy' : u ∈ T.path j ⁻¹' range (T.path i) := by
      rw [hm j i]
      exact hu.le
    obtain ⟨s, he'⟩ := hy'
    exact ⟨s, Subtype.ext (he'.trans he)⟩
  rw [← hqx]
  exact chart_of_arc (hi.codRestrict _ hs) h₀ h₁
    (hb.isOpen_compl.preimage continuous_subtypeVal)
    (show q t ∈ Subtype.val ⁻¹' Bᶜ by rw [hqx]; exact hxb) hsub

/-- The encyclopedia formulation of a finite tree holds for every
nondegenerate finite arc hull in a dendroid. -/
theorem TreeMap.encyclopedia (T : TreeMap X) (hX : IsDendroid X)
    (hnt : Nontrivial T.carrier) : EncyclopediaAndHandbook.IsFiniteTree T.carrier := by
  obtain ⟨hk, hm, hc, hl, hn⟩ := T.tree.1
  refine ⟨⟨⟨⟨hnt, hk, hc, inferInstance⟩, hm⟩, hl⟩, hm, ?_, T.charts hX⟩
  rintro ⟨e, he⟩
  let f : Circle → EncyclopediaAndHandbook.UnitSphere 1 := fun z ↦
    ⟨![(z : ℂ).re, (z : ℂ).im], by
      rw [Fin.sum_univ_two]
      change (z : ℂ).re ^ 2 + (z : ℂ).im ^ 2 = 1
      rw [sq, sq, ← Complex.normSq_apply, Complex.normSq_eq_norm_sq, Circle.norm_coe, one_pow]⟩
  have hf : Continuous f := by
    refine Continuous.subtype_mk (continuous_pi fun i ↦ ?_) _
    fin_cases i
    · exact Complex.continuous_re.comp continuous_subtypeVal
    · exact Complex.continuous_im.comp continuous_subtypeVal
  apply hn ⟨e ∘ f, he.continuous.comp hf⟩
  apply he.injective.comp (f := f)
  intro z w h
  exact Circle.ext (Complex.ext (congrArg (fun x ↦ x.val 0) h)
    (congrArg (fun x ↦ x.val 1) h))

end TopologyByExample.OpenProblems.Solutions.TbeOp0718
