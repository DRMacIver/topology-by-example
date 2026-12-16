/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EmbeddedArcs
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Operators.ConsolidatedPart01

/-!
# Local connectedness by embedded arcs of one-point compactifications of real TVSs

If `E` is a Hausdorff real topological vector space that is not locally compact, then its
one-point compactification `OnePoint E` is locally connected by embedded arcs.

* At finite points `x : E`, balanced open neighbourhoods of `0` translate to star-shaped open
  neighbourhoods of `x` in `E` (open in `OnePoint E`), which are connected by embedded arcs
  using one or two line segments.
* At `∞`, every open neighbourhood `U = (E \ C) ∪ {∞}` (with `C ⊆ E` compact) is itself
  connected by embedded arcs: because `E` is not locally compact, from any `p ∉ C` there is a
  ray `{p + s • v : s ≥ 0}` avoiding `C`. Such a ray together with `∞` is an embedded arc in
  `OnePoint E`. Two finite points of `U` are joined either by two segments in `E \ C` (if their
  rays meet) or by the concatenation of their two rays through `∞` (if their rays are disjoint).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology OnePoint

namespace TopologyByExample.SatW1

section RealTVS

variable {E : Type*} [TopologicalSpace E] [AddCommGroup E] [Module ℝ E]
  [IsTopologicalAddGroup E] [ContinuousSMul ℝ E]

omit [IsTopologicalAddGroup E] in
/-- Every neighbourhood of `0` in a real topological vector space contains a balanced open
neighbourhood of `0`. -/
private theorem exists_balanced_open_nhds {U : Set E} (hU : U ∈ 𝓝 (0 : E)) :
    ∃ B : Set E, IsOpen B ∧ (0 : E) ∈ B ∧ B ⊆ U ∧
      ∀ r : ℝ, |r| ≤ 1 → ∀ x ∈ B, r • x ∈ B := by
  have hcont : ContinuousAt (fun p : ℝ × E ↦ p.1 • p.2) (0, 0) :=
    continuous_smul.continuousAt
  have hpre : (fun p : ℝ × E ↦ p.1 • p.2) ⁻¹' U ∈ 𝓝 ((0 : ℝ), (0 : E)) := by
    apply hcont
    simpa only [zero_smul] using hU
  rw [nhds_prod_eq, Filter.mem_prod_iff] at hpre
  obtain ⟨A, hA, V, hV, hAV⟩ := hpre
  obtain ⟨δ, hδ, hball⟩ := Metric.mem_nhds_iff.mp hA
  obtain ⟨W, hWV, hWo, h0W⟩ := mem_nhds_iff.mp hV
  let B : Set E := ⋃ (r : ℝ) (_ : 0 < |r| ∧ |r| < δ), (fun x : E ↦ r • x) '' W
  refine ⟨B, ?_, ?_, ?_, ?_⟩
  · refine isOpen_iUnion fun r ↦ isOpen_iUnion fun hr ↦ ?_
    have hr0 : r ≠ 0 := abs_pos.mp hr.1
    exact (Homeomorph.smulOfNeZero r hr0).isOpenMap W hWo
  · refine mem_iUnion.mpr ⟨δ / 2, mem_iUnion.mpr ⟨⟨by
      rw [abs_of_pos (half_pos hδ)]; exact half_pos hδ,
      by rw [abs_of_pos (half_pos hδ)]; exact half_lt_self hδ⟩, 0, h0W, smul_zero _⟩⟩
  · rintro y hy
    obtain ⟨r, hr⟩ := mem_iUnion.mp hy
    obtain ⟨hrb, w, hwW, rfl⟩ := mem_iUnion.mp hr
    have hrA : r ∈ A := hball (by simpa [Metric.mem_ball, Real.dist_eq] using hrb.2)
    exact hAV (show (r, w) ∈ A ×ˢ V from ⟨hrA, hWV hwW⟩)
  · intro a ha x hx
    by_cases ha0 : a = 0
    · subst ha0
      rw [zero_smul]
      exact mem_iUnion.mpr ⟨δ / 2, mem_iUnion.mpr ⟨⟨by
        rw [abs_of_pos (half_pos hδ)]; exact half_pos hδ,
        by rw [abs_of_pos (half_pos hδ)]; exact half_lt_self hδ⟩, 0, h0W, smul_zero _⟩⟩
    · obtain ⟨r, hr⟩ := mem_iUnion.mp hx
      obtain ⟨⟨hr1, hr2⟩, w, hwW, rfl⟩ := mem_iUnion.mp hr
      refine mem_iUnion.mpr ⟨a * r, mem_iUnion.mpr ⟨⟨?_, ?_⟩, w, hwW, mul_smul a r w⟩⟩
      · rw [abs_mul]
        exact mul_pos (abs_pos.mpr ha0) hr1
      · rw [abs_mul]
        calc |a| * |r| ≤ 1 * |r| := mul_le_mul_of_nonneg_right ha (abs_nonneg r)
          _ = |r| := one_mul _
          _ < δ := hr2

/-- A closed line segment `[a, b]` inside `S` gives an injective path from `a` to `b`. -/
private theorem exists_injective_path_segment {S : Set E} {a b : E}
    (ha : a ∈ S) (hb : b ∈ S) (hab : a ≠ b)
    (hseg : ∀ t ∈ Icc (0 : ℝ) 1, (1 - t) • a + t • b ∈ S) :
    ∃ γ : Path (⟨a, ha⟩ : S) ⟨b, hb⟩, Function.Injective γ := by
  let f : unitInterval → S := fun t ↦ ⟨(1 - t.val) • a + t.val • b, hseg t.val t.property⟩
  have hf : Continuous f :=
    (((continuous_const.sub continuous_subtypeVal).smul continuous_const).add
      (continuous_subtypeVal.smul continuous_const)).subtype_mk _
  refine ⟨⟨⟨f, hf⟩, Subtype.ext (by simp [f]), Subtype.ext (by simp [f])⟩, fun s t hst ↦ ?_⟩
  have hval : (1 - s.val) • a + s.val • b = (1 - t.val) • a + t.val • b :=
    congrArg Subtype.val hst
  have hdiff : (s.val - t.val) • (b - a) = 0 := by
    have h1 : (s.val - t.val) • (b - a) =
        ((1 - s.val) • a + s.val • b) - ((1 - t.val) • a + t.val • b) := by module
    rw [h1, hval, sub_self]
  rcases smul_eq_zero.mp hdiff with h0 | h0
  · exact Subtype.ext (sub_eq_zero.mp h0)
  · exact False.elim (hab (sub_eq_zero.mp h0).symm)

/-- If a subset `S` of a Hausdorff real TVS contains the two closed segments `[x₀, a]` and
`[x₀, b]`, then `a` and `b` (when distinct) are joined by an embedded arc in `S`. -/
private theorem exists_embedded_arc_two_segments [T2Space E] {S : Set E}
    {x₀ a b : E} (ha : a ∈ S) (hb : b ∈ S) (hab : a ≠ b)
    (hsegA : ∀ t ∈ Icc (0 : ℝ) 1, (1 - t) • x₀ + t • a ∈ S)
    (hsegB : ∀ t ∈ Icc (0 : ℝ) 1, (1 - t) • x₀ + t • b ∈ S) :
    ∃ γ : Path (⟨a, ha⟩ : S) ⟨b, hb⟩, IsEmbedding γ := by
  suffices h : ∃ γ : Path (⟨a, ha⟩ : S) ⟨b, hb⟩, Function.Injective γ by
    obtain ⟨γ, hγ⟩ := h
    exact ⟨γ, (γ.continuous.isClosedEmbedding hγ).isEmbedding⟩
  by_cases hax : a = x₀
  · subst hax; exact exists_injective_path_segment ha hb hab hsegB
  · by_cases hbx : b = x₀
    · subst hbx
      refine exists_injective_path_segment ha hb hab fun t ht ↦ ?_
      have := hsegA (1 - t) ⟨sub_nonneg.mpr ht.2, sub_le_self 1 ht.1⟩
      simpa [sub_sub_cancel, add_comm] using this
    · by_cases hcol : ∃ c : ℝ, 0 < c ∧ b - x₀ = c • (a - x₀)
      · obtain ⟨c, hcpos, hc⟩ := hcol
        have hcne : c ≠ 1 := by
          intro h1
          rw [h1, one_smul] at hc
          exact hab (sub_left_injective hc).symm
        let g : unitInterval → E := fun t ↦ x₀ + ((1 - t.val) + t.val * c) • (a - x₀)
        have hgS : ∀ t : unitInterval, g t ∈ S := fun t ↦ by
          set lam : ℝ := (1 - t.val) + t.val * c
          have hlam_pos : 0 < lam := by
            have ht0 := t.property.1
            have ht1 := t.property.2
            by_cases h : t.val = 0
            · simp [lam, h]
            · have : 0 < t.val := lt_of_le_of_ne ht0 (Ne.symm h)
              nlinarith
          by_cases hlam1 : lam ≤ 1
          · have hmem := hsegA lam ⟨hlam_pos.le, hlam1⟩
            have heq : g t = (1 - lam) • x₀ + lam • a := by
              change x₀ + lam • (a - x₀) = (1 - lam) • x₀ + lam • a
              module
            rw [heq]
            exact hmem
          · have h1lt : 1 < (1 - t.val) + t.val * c := not_le.mp hlam1
            have hlam_le_c : lam ≤ c := by
              change (1 - t.val) + t.val * c ≤ c
              have ht0 := t.property.1
              have ht1 := t.property.2
              have hc1 : 1 < c := by nlinarith
              nlinarith
            have hdiv : lam / c ∈ Icc (0 : ℝ) 1 :=
              ⟨div_nonneg hlam_pos.le hcpos.le, (div_le_one hcpos).mpr hlam_le_c⟩
            have hmem := hsegB (lam / c) hdiv
            have heq : g t = (1 - lam / c) • x₀ + (lam / c) • b := by
              change x₀ + lam • (a - x₀) = (1 - lam / c) • x₀ + (lam / c) • b
              have h1 : (lam / c) • (b - x₀) = lam • (a - x₀) := by
                rw [hc, smul_smul, div_mul_cancel₀ _ hcpos.ne']
              rw [← h1]
              module
            rw [heq]
            exact hmem
        let f : unitInterval → S := fun t ↦ ⟨g t, hgS t⟩
        have hf : Continuous f :=
          (continuous_const.add
            (((continuous_const.sub continuous_subtypeVal).add
              (continuous_subtypeVal.mul continuous_const)).smul continuous_const)).subtype_mk _
        refine ⟨⟨⟨f, hf⟩, Subtype.ext ?_, Subtype.ext ?_⟩, fun s t hst ↦ ?_⟩
        · change x₀ + ((1 - (0 : ℝ)) + 0 * c) • (a - x₀) = a
          simp
        · change x₀ + ((1 - (1 : ℝ)) + 1 * c) • (a - x₀) = b
          simp [← hc]
        · have hval : g s = g t := congrArg Subtype.val hst
          have hdiff : ((s.val - t.val) * (c - 1)) • (a - x₀) = 0 := by
            have h1 : ((s.val - t.val) * (c - 1)) • (a - x₀) = g s - g t := by
              dsimp only [g]
              module
            rw [h1, hval, sub_self]
          rcases smul_eq_zero.mp hdiff with h0 | h0
          · rcases mul_eq_zero.mp h0 with hst' | hc1
            · exact Subtype.ext (sub_eq_zero.mp hst')
            · exact False.elim (hcne (sub_eq_zero.mp hc1))
          · exact False.elim (hax (sub_eq_zero.mp h0))
      · let g : unitInterval → E := fun t ↦
          if t.val ≤ 1 / 2 then (2 * t.val) • x₀ + (1 - 2 * t.val) • a
          else (2 - 2 * t.val) • x₀ + (2 * t.val - 1) • b
        have hg_cont : Continuous g := by
          refine Continuous.if_le
            (((continuous_const.mul continuous_subtypeVal).smul continuous_const).add
              ((continuous_const.sub (continuous_const.mul continuous_subtypeVal)).smul
                continuous_const))
            (((continuous_const.sub (continuous_const.mul continuous_subtypeVal)).smul
              continuous_const).add
              (((continuous_const.mul continuous_subtypeVal).sub continuous_const).smul
                continuous_const))
            continuous_subtypeVal continuous_const fun t ht ↦ ?_
          rw [ht]
          norm_num
        have hgS : ∀ t : unitInterval, g t ∈ S := fun t ↦ by
          dsimp only [g]
          split_ifs with h
          · have := hsegA (1 - 2 * t.val) ⟨by linarith, by linarith [t.property.1]⟩
            have heq : (2 * t.val) • x₀ + (1 - 2 * t.val) • a =
                (1 - (1 - 2 * t.val)) • x₀ + (1 - 2 * t.val) • a := by module
            rw [heq]
            exact this
          · have := hsegB (2 * t.val - 1) ⟨by linarith, by linarith [t.property.2]⟩
            have heq : (2 - 2 * t.val) • x₀ + (2 * t.val - 1) • b =
                (1 - (2 * t.val - 1)) • x₀ + (2 * t.val - 1) • b := by module
            rw [heq]
            exact this
        let f : unitInterval → S := fun t ↦ ⟨g t, hgS t⟩
        have hf : Continuous f := hg_cont.subtype_mk _
        refine ⟨⟨⟨f, hf⟩, Subtype.ext ?_, Subtype.ext ?_⟩, fun s t hst ↦ ?_⟩
        · change g 0 = a
          simp [g]
        · change g 1 = b
          have h1 : ¬ ((1 : ℝ) ≤ 1 / 2) := by norm_num
          have hcoe : (1 : unitInterval).val = 1 := rfl
          simp only [g, hcoe, h1, ↓reduceIte]
          norm_num
        · have hval : g s = g t := congrArg Subtype.val hst
          by_cases hs : s.val ≤ 1 / 2 <;> by_cases ht : t.val ≤ 1 / 2
          · simp only [g, hs, ht, ↓reduceIte] at hval
            have hdiff : (2 * (t.val - s.val)) • (a - x₀) = 0 := by
              have h1 : (2 * (t.val - s.val)) • (a - x₀) =
                  ((2 * s.val) • x₀ + (1 - 2 * s.val) • a) -
                  ((2 * t.val) • x₀ + (1 - 2 * t.val) • a) := by module
              rw [h1, hval, sub_self]
            rcases smul_eq_zero.mp hdiff with h0 | h0
            · exact Subtype.ext (by linarith)
            · exact False.elim (hax (sub_eq_zero.mp h0))
          · simp only [g, hs, ht, ↓reduceIte] at hval
            have ht' : 1 / 2 < t.val := not_le.mp ht
            have hrel : (2 * t.val - 1) • (b - x₀) = (1 - 2 * s.val) • (a - x₀) := by
              have h1 : (2 * t.val - 1) • (b - x₀) - (1 - 2 * s.val) • (a - x₀) =
                  ((2 - 2 * t.val) • x₀ + (2 * t.val - 1) • b) -
                  ((2 * s.val) • x₀ + (1 - 2 * s.val) • a) := by module
              rw [← hval, sub_self] at h1
              exact sub_eq_zero.mp h1
            by_cases hs' : s.val = 1 / 2
            · rw [hs'] at hrel
              have h0 : (2 * t.val - 1) • (b - x₀) = 0 := by simpa using hrel
              rcases smul_eq_zero.mp h0 with h1 | h1
              · linarith
              · exact False.elim (hbx (sub_eq_zero.mp h1))
            · have hslt : s.val < 1 / 2 := lt_of_le_of_ne hs hs'
              refine False.elim (hcol ⟨(1 - 2 * s.val) / (2 * t.val - 1),
                div_pos (by linarith) (by linarith), ?_⟩)
              have h2 : (2 * t.val - 1) ≠ 0 := by linarith
              calc b - x₀ = (2 * t.val - 1)⁻¹ • ((2 * t.val - 1) • (b - x₀)) := by
                    rw [smul_smul, inv_mul_cancel₀ h2, one_smul]
                _ = (2 * t.val - 1)⁻¹ • ((1 - 2 * s.val) • (a - x₀)) := by rw [hrel]
                _ = ((1 - 2 * s.val) / (2 * t.val - 1)) • (a - x₀) := by
                    rw [smul_smul, div_eq_inv_mul]
          · simp only [g, hs, ht, ↓reduceIte] at hval
            have hs' : 1 / 2 < s.val := not_le.mp hs
            have hrel : (2 * s.val - 1) • (b - x₀) = (1 - 2 * t.val) • (a - x₀) := by
              have h1 : (2 * s.val - 1) • (b - x₀) - (1 - 2 * t.val) • (a - x₀) =
                  ((2 - 2 * s.val) • x₀ + (2 * s.val - 1) • b) -
                  ((2 * t.val) • x₀ + (1 - 2 * t.val) • a) := by module
              rw [hval, sub_self] at h1
              exact sub_eq_zero.mp h1
            by_cases ht' : t.val = 1 / 2
            · rw [ht'] at hrel
              have h0 : (2 * s.val - 1) • (b - x₀) = 0 := by simpa using hrel
              rcases smul_eq_zero.mp h0 with h1 | h1
              · linarith
              · exact False.elim (hbx (sub_eq_zero.mp h1))
            · have htlt : t.val < 1 / 2 := lt_of_le_of_ne ht ht'
              refine False.elim (hcol ⟨(1 - 2 * t.val) / (2 * s.val - 1),
                div_pos (by linarith) (by linarith), ?_⟩)
              have h2 : (2 * s.val - 1) ≠ 0 := by linarith
              calc b - x₀ = (2 * s.val - 1)⁻¹ • ((2 * s.val - 1) • (b - x₀)) := by
                    rw [smul_smul, inv_mul_cancel₀ h2, one_smul]
                _ = (2 * s.val - 1)⁻¹ • ((1 - 2 * t.val) • (a - x₀)) := by rw [hrel]
                _ = ((1 - 2 * t.val) / (2 * s.val - 1)) • (a - x₀) := by
                    rw [smul_smul, div_eq_inv_mul]
          · simp only [g, hs, ht, ↓reduceIte] at hval
            have hdiff : (2 * (s.val - t.val)) • (b - x₀) = 0 := by
              have h1 : (2 * (s.val - t.val)) • (b - x₀) =
                  ((2 - 2 * s.val) • x₀ + (2 * s.val - 1) • b) -
                  ((2 - 2 * t.val) • x₀ + (2 * t.val - 1) • b) := by module
              rw [h1, hval, sub_self]
            rcases smul_eq_zero.mp hdiff with h0 | h0
            · exact Subtype.ext (by linarith)
            · exact False.elim (hbx (sub_eq_zero.mp h0))

/-- In a Hausdorff real TVS that is not locally compact, from any point outside a compact set
there is a nonzero direction whose ray misses the compact set. -/
private theorem exists_ray_disjoint_compact [T2Space E] (hnlc : ¬ LocallyCompactSpace E)
    {C : Set E} (hC : IsCompact C) {p : E} (hp : p ∉ C) :
    ∃ v : E, v ≠ 0 ∧ ∀ s : ℝ, 0 ≤ s → p + s • v ∉ C := by
  by_cases hCe : C = ∅
  · subst hCe
    have hnt : Nontrivial E := by
      by_contra h
      rw [not_nontrivial_iff_subsingleton] at h
      exact hnlc inferInstance
    obtain ⟨v, hv⟩ := exists_ne (0 : E)
    exact ⟨v, hv, fun _ _ h ↦ h⟩
  · obtain ⟨c₀, hc₀⟩ := Set.ne_empty_iff_nonempty.mp hCe
    by_contra hcon
    push Not at hcon
    let C' : Set E := (fun x ↦ x - p) '' C
    have hC' : IsCompact C' := hC.image (continuous_id.sub continuous_const)
    have h0C' : (0 : E) ∉ C' := by
      rintro ⟨c, hc, hcp⟩
      exact hp (sub_eq_zero.mp hcp ▸ hc)
    obtain ⟨B, hBo, h0B, hBC', hBbal⟩ :=
      exists_balanced_open_nhds (hC'.isClosed.isOpen_compl.mem_nhds h0C')
    let K : Set E := (fun q : ℝ × E ↦ q.1 • q.2) '' (Icc (0 : ℝ) 1 ×ˢ C')
    have hKcomp : IsCompact K := (isCompact_Icc.prod hC').image continuous_smul
    have hBK : B ⊆ K := by
      intro y hyB
      by_cases hy0 : y = 0
      · subst hy0
        exact ⟨(0, c₀ - p), ⟨⟨le_rfl, zero_le_one⟩, ⟨c₀, hc₀, rfl⟩⟩, zero_smul ℝ _⟩
      · obtain ⟨s, hs0, hsC⟩ := hcon y hy0
        have hsC' : s • y ∈ C' := ⟨p + s • y, hsC, by simp⟩
        have hspos : 0 < s := by
          rcases lt_or_eq_of_le hs0 with h | h
          · exact h
          · subst h; rw [zero_smul] at hsC'; exact False.elim (h0C' hsC')
        have hsgt : 1 < s := by
          by_contra hle
          push Not at hle
          have hmem : s • y ∈ B := hBbal s (by rw [abs_of_pos hspos]; exact hle) y hyB
          exact hBC' hmem hsC'
        refine ⟨(s⁻¹, s • y), ⟨⟨inv_nonneg.mpr hspos.le, inv_le_one_of_one_le₀ hsgt.le⟩, hsC'⟩, ?_⟩
        dsimp only
        rw [smul_smul, inv_mul_cancel₀ hspos.ne', one_smul]
    have hKnhds : K ∈ 𝓝 (0 : E) := mem_of_superset (hBo.mem_nhds h0B) hBK
    have : WeaklyLocallyCompactSpace E :=
      ⟨fun x ↦ ⟨(Homeomorph.addLeft x) '' K, hKcomp.image (continuous_const.add continuous_id), by
        simpa using (Homeomorph.addLeft x).isOpenMap.image_mem_nhds hKnhds⟩⟩
    exact hnlc inferInstance

/-- In a Hausdorff real TVS, a nonzero ray `{p + s • v : s ≥ 0}` eventually leaves every compact
set. -/
private theorem eventually_ray_not_mem_compact [T2Space E] {p v : E} (hv : v ≠ 0)
    {K : Set E} (hK : IsCompact K) :
    ∃ M : ℝ, 0 < M ∧ ∀ s : ℝ, M < s → p + s • v ∉ K := by
  let K' : Set E := (fun x ↦ x - p) '' K
  have hK' : IsCompact K' := hK.image (continuous_id.sub continuous_const)
  have hU : ({v}ᶜ : Set E) ∈ 𝓝 (0 : E) := isClosed_singleton.isOpen_compl.mem_nhds hv.symm
  have hcover : ∀ x ∈ K', ∃ δ : ℝ, 0 < δ ∧ ∃ W : Set E, IsOpen W ∧ x ∈ W ∧
      ∀ r : ℝ, |r| < δ → ∀ y ∈ W, r • y ≠ v := by
    intro x _
    have hpre : (fun q : ℝ × E ↦ q.1 • q.2) ⁻¹' {v}ᶜ ∈ 𝓝 ((0 : ℝ), x) := by
      apply continuous_smul.continuousAt
      simpa only [zero_smul] using hU
    rw [nhds_prod_eq, Filter.mem_prod_iff] at hpre
    obtain ⟨A, hA, V, hV, hAV⟩ := hpre
    obtain ⟨δ, hδ, hball⟩ := Metric.mem_nhds_iff.mp hA
    obtain ⟨W, hWV, hWo, hxW⟩ := mem_nhds_iff.mp hV
    refine ⟨δ, hδ, W, hWo, hxW, fun r hr y hyW ↦ ?_⟩
    have hrA : r ∈ A := hball (by simpa [Metric.mem_ball, Real.dist_eq] using hr)
    exact hAV (show (r, y) ∈ A ×ˢ V from ⟨hrA, hWV hyW⟩)
  choose! δ hδ W hWo hxW hW using hcover
  obtain ⟨F, hcov⟩ := hK'.elim_finite_subcover (fun x : K' ↦ W x.val)
    (fun x ↦ hWo x.val x.property) fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, hxW x hx⟩
  by_cases hFe : F.Nonempty
  · let δ₀ : ℝ := F.inf' hFe (fun x : K' ↦ δ x.val)
    have hδ₀ : 0 < δ₀ := (Finset.lt_inf'_iff hFe).mpr fun x _ ↦ hδ x.val x.property
    refine ⟨1 / δ₀, one_div_pos.mpr hδ₀, fun s hs hmem ↦ ?_⟩
    have hspos : 0 < s := (one_div_pos.mpr hδ₀).trans hs
    have hmem' : s • v ∈ K' := ⟨p + s • v, hmem, by simp⟩
    obtain ⟨x, hxF, hxW'⟩ := mem_iUnion₂.mp (hcov hmem')
    have hinv_lt : |s⁻¹| < δ x.val := by
      rw [abs_of_pos (inv_pos.mpr hspos)]
      calc s⁻¹ < δ₀ := (inv_lt_comm₀ hspos hδ₀).mpr (by simpa [one_div] using hs)
        _ ≤ δ x.val := Finset.inf'_le (fun y : K' ↦ δ y.val) hxF
    have hne := hW x.val x.property s⁻¹ hinv_lt (s • v) hxW'
    rw [smul_smul, inv_mul_cancel₀ hspos.ne', one_smul] at hne
    exact hne rfl
  · rw [Finset.not_nonempty_iff_eq_empty] at hFe
    refine ⟨1, zero_lt_one, fun s _ hmem ↦ ?_⟩
    have hmem' : s • v ∈ K' := ⟨p + s • v, hmem, by simp⟩
    have := hcov hmem'
    simp [hFe] at this

/-- In a Hausdorff real TVS, every nonzero ray `{p + s • v : s ≥ 0}` is closed. -/
private theorem isClosed_ray [T2Space E] (p : E) {v : E} (hv : v ≠ 0) :
    IsClosed ((fun s : ℝ ↦ p + s • v) '' Ici (0 : ℝ)) := by
  let f : ℝ → E := fun s ↦ p + s • v
  have hf : Continuous f := continuous_const.add (continuous_id.smul continuous_const)
  rw [← closure_subset_iff_isClosed]
  intro x hx
  have hpre : (fun q : E × E ↦ q.1 + q.2) ⁻¹' {v}ᶜ ∈ 𝓝 ((0 : E), (0 : E)) := by
    apply continuous_add.continuousAt
    simpa only [add_zero] using isClosed_singleton.isOpen_compl.mem_nhds hv.symm
  rw [nhds_prod_eq, Filter.mem_prod_iff] at hpre
  obtain ⟨U₁, hU₁, U₂, hU₂, hU₁₂⟩ := hpre
  obtain ⟨B, hBo, h0B, hBU, hBbal⟩ := exists_balanced_open_nhds (inter_mem hU₁ hU₂)
  let N : Set E := (fun y ↦ x + y) '' B
  have hNo : IsOpen N := (Homeomorph.addLeft x).isOpenMap B hBo
  have hxN : x ∈ N := ⟨0, h0B, add_zero x⟩
  obtain ⟨y₁, hy₁N, ⟨s₁, hs₁, rfl⟩⟩ := mem_closure_iff.mp hx N hNo hxN
  have hsub : N ∩ f '' Ici (0 : ℝ) ⊆ f '' Icc (0 : ℝ) (s₁ + 1) := by
    rintro _ ⟨⟨b, hbB, hbx⟩, ⟨s, hs0, rfl⟩⟩
    obtain ⟨b₁, hb₁B, hb₁x⟩ := hy₁N
    have hlt : |s - s₁| < 1 := by
      by_contra hge
      push Not at hge
      have hne : s - s₁ ≠ 0 := by
        intro h0; rw [h0, abs_zero] at hge; linarith
      have hinv1 : |(s - s₁)⁻¹| ≤ 1 := by
        rw [abs_inv]; exact inv_le_one_of_one_le₀ hge
      have hinv2 : |-(s - s₁)⁻¹| ≤ 1 := by
        rw [abs_neg]; exact hinv1
      have h1 : (s - s₁)⁻¹ • b ∈ U₁ := (hBU (hBbal _ hinv1 b hbB)).1
      have h2 : (-(s - s₁)⁻¹) • b₁ ∈ U₂ := (hBU (hBbal _ hinv2 b₁ hb₁B)).2
      have hsum : (s - s₁)⁻¹ • b + (-(s - s₁)⁻¹) • b₁ = v := by
        have hb_eq : b = f s - x := eq_sub_of_add_eq' hbx
        have hb₁_eq : b₁ = f s₁ - x := eq_sub_of_add_eq' hb₁x
        have hdiff : b - b₁ = (s - s₁) • v := by
          rw [hb_eq, hb₁_eq]
          dsimp only [f]
          module
        calc (s - s₁)⁻¹ • b + (-(s - s₁)⁻¹) • b₁
            = (s - s₁)⁻¹ • (b - b₁) := by module
          _ = (s - s₁)⁻¹ • ((s - s₁) • v) := by rw [hdiff]
          _ = v := by rw [smul_smul, inv_mul_cancel₀ hne, one_smul]
      exact hU₁₂ (show (_, _) ∈ U₁ ×ˢ U₂ from ⟨h1, h2⟩) hsum
    exact ⟨s, ⟨hs0, by linarith [(abs_lt.mp hlt).2]⟩, rfl⟩
  have hcl : IsClosed (f '' Icc (0 : ℝ) (s₁ + 1)) := (isCompact_Icc.image hf).isClosed
  have hxcl : x ∈ closure (f '' Icc (0 : ℝ) (s₁ + 1)) := by
    rw [mem_closure_iff]
    intro O hOo hxO
    obtain ⟨z, hz, hzO⟩ := mem_closure_iff.mp hx (O ∩ N) (hOo.inter hNo) ⟨hxO, hxN⟩
    exact ⟨z, hz.1, hsub ⟨hz.2, hzO⟩⟩
  rw [hcl.closure_eq] at hxcl
  obtain ⟨s, hs, rfl⟩ := hxcl
  exact ⟨s, hs.1, rfl⟩

/-- Around any point on a nonzero line `s ↦ p + s • v` in a Hausdorff real TVS, there is an open
neighbourhood in `E` whose preimage on the line lies inside any prescribed open interval. -/
private theorem exists_open_nhds_ray_param [T2Space E] (p : E) {v : E} (hv : v ≠ 0)
    (s₀ : ℝ) {η : ℝ} (hη : 0 < η) :
    ∃ W : Set E, IsOpen W ∧ p + s₀ • v ∈ W ∧ ∀ s : ℝ, p + s • v ∈ W → |s - s₀| < η := by
  have hne : η • v ≠ 0 := smul_ne_zero hη.ne' hv
  obtain ⟨B, hBo, h0B, hBsub, hBbal⟩ :=
    exists_balanced_open_nhds (isClosed_singleton.isOpen_compl.mem_nhds hne.symm)
  let W : Set E := (fun y ↦ (p + s₀ • v) + y) '' B
  refine ⟨W, (Homeomorph.addLeft (p + s₀ • v)).isOpenMap B hBo, ⟨0, h0B, add_zero _⟩, ?_⟩
  rintro s ⟨b, hbB, hbeq⟩
  by_contra hge
  push Not at hge
  have hdiff_ne : s - s₀ ≠ 0 := by
    intro h0; rw [h0, abs_zero] at hge; linarith
  have hb_eq : b = (s - s₀) • v := by
    have h1 : b = (p + s • v) - (p + s₀ • v) := eq_sub_of_add_eq' hbeq
    rw [h1]
    module
  have hle : |η / (s - s₀)| ≤ 1 := by
    rw [abs_div, abs_of_pos hη]
    exact (div_le_one (hη.trans_le hge)).mpr hge
  have hmem : (η / (s - s₀)) • b ∈ B := hBbal _ hle b hbB
  rw [hb_eq, smul_smul, div_mul_cancel₀ _ hdiff_ne] at hmem
  exact hBsub hmem rfl

/-- Helper: a ray `p + (t / (1 - t)) • v` (for `t < 1`) together with `∞` at `t = 1` is an
embedded arc in `OnePoint E`. -/
private theorem exists_embedded_arc_ray_to_infty [T2Space E] (p : E) {v : E} (hv : v ≠ 0) :
    ∃ γ : Path (p : OnePoint E) ∞, IsEmbedding γ ∧
      ∀ t : unitInterval, t.val < 1 → γ t = (p + (t.val / (1 - t.val)) • v : E) := by
  let f : unitInterval → OnePoint E := fun t ↦
    if t.val < 1 then (p + (t.val / (1 - t.val)) • v : E) else ∞
  have hf_cont : Continuous f := by
    rw [continuous_iff_continuousAt]
    intro t
    by_cases ht : t.val < 1
    · have hopen : IsOpen {s : unitInterval | s.val < 1} :=
        isOpen_lt continuous_subtypeVal continuous_const
      have hcont_on : ContinuousOn (fun s : unitInterval ↦
          (p + (s.val / (1 - s.val)) • v : OnePoint E)) {s : unitInterval | s.val < 1} := by
        refine continuous_coe.comp_continuousOn ?_
        refine continuousOn_const.add ?_
        refine ContinuousOn.smul ?_ continuousOn_const
        refine continuous_subtypeVal.continuousOn.div
          (continuousOn_const.sub continuous_subtypeVal.continuousOn) fun s hs ↦ ?_
        exact sub_ne_zero.mpr (ne_of_gt hs)
      have heq : f =ᶠ[𝓝 t] fun s : unitInterval ↦ (p + (s.val / (1 - s.val)) • v : OnePoint E) :=
        Filter.eventuallyEq_of_mem (hopen.mem_nhds ht) fun s hs ↦ by
          change (if s.val < 1 then _ else _) = _
          simp only [show s.val < 1 from hs, ↓reduceIte]
      exact (hcont_on.continuousAt (hopen.mem_nhds ht)).congr heq.symm
    · have ht1 : t = 1 := Subtype.ext (le_antisymm t.property.2 (not_lt.mp ht))
      subst ht1
      rw [ContinuousAt, show f 1 = ∞ by simp [f]]
      rw [tendsto_nhds]
      intro U hUo hUinf
      have hK : IsCompact (((↑) ⁻¹' U : Set E)ᶜ) := ((isOpen_iff_of_mem hUinf).mp hUo).2
      obtain ⟨M, hM, hMray⟩ := eventually_ray_not_mem_compact (p := p) hv hK
      have hlt : M / (1 + M) < 1 := by
        rw [div_lt_one (by linarith)]
        linarith
      refine mem_of_superset ((isOpen_lt continuous_const continuous_subtypeVal).mem_nhds hlt)
        fun s hs ↦ ?_
      change M / (1 + M) < s.val at hs
      change f s ∈ U
      by_cases hs1 : s.val < 1
      · simp only [f, hs1, ↓reduceIte]
        have hgt : M < s.val / (1 - s.val) := by
          rw [lt_div_iff₀ (by linarith)]
          have h1 : M < s.val * (1 + M) := (div_lt_iff₀ (by linarith)).mp hs
          linarith
        exact not_not.mp (hMray _ hgt)
      · simp only [f, hs1, ↓reduceIte]
        exact hUinf
  have hf_inj : Function.Injective f := by
    intro a b hab
    by_cases ha : a.val < 1 <;> by_cases hb : b.val < 1
    · simp only [f, ha, hb, ↓reduceIte] at hab
      have hval := OnePoint.coe_injective hab
      have hdiff : (a.val / (1 - a.val) - b.val / (1 - b.val)) • v = 0 := by
        have h1 : (a.val / (1 - a.val) - b.val / (1 - b.val)) • v =
            (p + (a.val / (1 - a.val)) • v) - (p + (b.val / (1 - b.val)) • v) := by module
        rw [h1, hval, sub_self]
      have hrat : a.val / (1 - a.val) = b.val / (1 - b.val) :=
        sub_eq_zero.mp ((smul_eq_zero.mp hdiff).resolve_right hv)
      have h1a : 1 - a.val ≠ 0 := by linarith
      have h1b : 1 - b.val ≠ 0 := by linarith
      rw [div_eq_div_iff h1a h1b] at hrat
      exact Subtype.ext (by linarith)
    · simp only [f, ha, hb, ↓reduceIte] at hab
      exact False.elim (OnePoint.coe_ne_infty _ hab)
    · simp only [f, ha, hb, ↓reduceIte] at hab
      exact False.elim (OnePoint.coe_ne_infty _ hab.symm)
    · exact Subtype.ext (le_antisymm a.property.2 (not_lt.mp ha) |>.trans
        (le_antisymm b.property.2 (not_lt.mp hb)).symm)
  have hf_ind : IsInducing f := by
    rw [isInducing_iff_nhds]
    intro t
    refine le_antisymm hf_cont.continuousAt.tendsto.le_comap ?_
    intro U hU
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp hU
    rw [Filter.mem_comap]
    by_cases ht : t.val < 1
    · let s₀ := t.val / (1 - t.val)
      have hcont_inv : ContinuousAt (fun s : ℝ ↦ s / (1 + s)) s₀ :=
        continuousAt_id.div (continuousAt_const.add continuousAt_id) (by
          have : 0 ≤ s₀ := div_nonneg t.property.1 (by linarith)
          linarith)
      have hinv_eq : s₀ / (1 + s₀) = t.val := by
        have h1t : 1 - t.val ≠ 0 := by linarith
        dsimp only [s₀]
        field_simp
        ring
      obtain ⟨η, hη, hηball⟩ := Metric.continuousAt_iff.mp hcont_inv ε hε
      obtain ⟨W, hWo, hs₀W, hWparam⟩ := exists_open_nhds_ray_param p hv s₀ hη
      refine ⟨((↑) : E → OnePoint E) '' W,
        (isOpenEmbedding_coe.isOpenMap W hWo).mem_nhds ?_, fun r hr ↦ hball ?_⟩
      · simp only [f, ht, ↓reduceIte]
        exact mem_image_of_mem _ hs₀W
      · change f r ∈ ((↑) : E → OnePoint E) '' W at hr
        by_cases hr1 : r.val < 1
        · simp only [f, hr1, ↓reduceIte] at hr
          obtain ⟨w, hwW, hweq⟩ := hr
          have hw : p + (r.val / (1 - r.val)) • v ∈ W := OnePoint.coe_injective hweq ▸ hwW
          have hdist : dist (r.val / (1 - r.val)) s₀ < η := by
            rw [Real.dist_eq]; exact hWparam _ hw
          have hlt := hηball hdist
          have hreq : (r.val / (1 - r.val)) / (1 + r.val / (1 - r.val)) = r.val := by
            have h1r : 1 - r.val ≠ 0 := by linarith
            field_simp
            ring
          rw [hreq, hinv_eq] at hlt
          simpa [Metric.mem_ball, Subtype.dist_eq] using hlt
        · simp only [f, hr1, ↓reduceIte] at hr
          obtain ⟨w, -, hweq⟩ := hr
          exact False.elim (OnePoint.coe_ne_infty w hweq)
    · have ht1 : t = 1 := Subtype.ext (le_antisymm t.property.2 (not_lt.mp ht))
      subst ht1
      let t₀ : ℝ := max 0 (1 - ε / 2)
      have ht₀_lt : t₀ < 1 := max_lt zero_lt_one (by linarith)
      let K : Set E := (fun s : ℝ ↦ p + s • v) '' Icc 0 (t₀ / (1 - t₀))
      have hKcomp : IsCompact K :=
        isCompact_Icc.image (continuous_const.add (continuous_id.smul continuous_const))
      let W : Set (OnePoint E) := (((↑) : E → OnePoint E) '' K)ᶜ
      have hWo : IsOpen W := by
        rw [isOpen_iff_of_mem (by simp [W])]
        have hpre : (((↑) : E → OnePoint E) ⁻¹' W)ᶜ = K := by
          ext x; simp [W, OnePoint.coe_injective.eq_iff]
        rw [hpre]
        exact ⟨hKcomp.isClosed, hKcomp⟩
      refine ⟨W, hWo.mem_nhds (by simp [W, f]), fun r hr ↦ hball ?_⟩
      change f r ∈ W at hr
      by_cases hr1 : r.val < 1
      · simp only [f, hr1, ↓reduceIte] at hr
        have hrgt : t₀ < r.val := by
          by_contra hle
          push Not at hle
          apply hr
          refine ⟨p + (r.val / (1 - r.val)) • v, ⟨r.val / (1 - r.val),
            ⟨div_nonneg r.property.1 (by linarith), ?_⟩, rfl⟩, rfl⟩
          rw [div_le_div_iff₀ (by linarith) (by linarith)]
          nlinarith
        have hcoe : (1 : unitInterval).val = 1 := rfl
        rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, hcoe,
          abs_of_neg (by linarith [r.property.2])]
        have : 1 - ε / 2 ≤ t₀ := le_max_right _ _
        linarith
      · have hr_eq : r = 1 := Subtype.ext (le_antisymm r.property.2 (not_lt.mp hr1))
        subst hr_eq
        exact Metric.mem_ball_self hε
  refine ⟨⟨⟨f, hf_cont⟩, ?_, ?_⟩, ⟨hf_ind, hf_inj⟩, fun t ht ↦ by
    change f t = _
    simp only [f, ht, ↓reduceIte]⟩
  · change f 0 = (p : OnePoint E)
    simp [f]
  · change f 1 = ∞
    simp [f]

/-- Helper: two disjoint rays `p + s • v_p` and `q + s • v_q` (`s ≥ 0`) concatenate through `∞`
to form an embedded arc from `p` to `q` in `OnePoint E`. -/
private theorem exists_embedded_arc_two_rays_via_infty [T2Space E]
    (p q : E) {vp vq : E} (hvp : vp ≠ 0) (hvq : vq ≠ 0)
    (hdisj : Disjoint ((fun s : ℝ ↦ p + s • vp) '' Ici (0 : ℝ))
      ((fun s : ℝ ↦ q + s • vq) '' Ici (0 : ℝ))) :
    ∃ γ : Path (p : OnePoint E) (q : OnePoint E), IsEmbedding γ ∧
      (∀ t : unitInterval, t.val < 1 / 2 → γ t = (p + (2 * t.val / (1 - 2 * t.val)) • vp : E)) ∧
      (∀ t : unitInterval, t.val = 1 / 2 → γ t = ∞) ∧
      (∀ t : unitInterval, 1 / 2 < t.val →
        γ t = (q + (2 * (1 - t.val) / (2 * t.val - 1)) • vq : E)) := by
  obtain ⟨γp, hγp_emb, hγp_eq⟩ := exists_embedded_arc_ray_to_infty p hvp
  obtain ⟨γq, hγq_emb, hγq_eq⟩ := exists_embedded_arc_ray_to_infty q hvq
  let h₁ : unitInterval → unitInterval := fun t ↦
    ⟨min 1 (2 * t.val), le_min zero_le_one (by linarith [t.property.1]), min_le_left _ _⟩
  let h₂ : unitInterval → unitInterval := fun t ↦
    ⟨min 1 (2 * (1 - t.val)), le_min zero_le_one (by linarith [t.property.2]), min_le_left _ _⟩
  have hh₁ : Continuous h₁ :=
    (continuous_const.min (continuous_const.mul continuous_subtypeVal)).subtype_mk _
  have hh₂ : Continuous h₂ :=
    (continuous_const.min
      (continuous_const.mul (continuous_const.sub continuous_subtypeVal))).subtype_mk _
  let f : unitInterval → OnePoint E := fun t ↦
    if t.val ≤ 1 / 2 then γp (h₁ t) else γq (h₂ t)
  have hf_cont : Continuous f := by
    refine Continuous.if_le (γp.continuous.comp hh₁) (γq.continuous.comp hh₂)
      continuous_subtypeVal continuous_const fun t ht ↦ ?_
    have h1 : h₁ t = 1 := Subtype.ext (by simp [h₁, ht])
    have h2 : h₂ t = 1 := Subtype.ext (by simp [h₂, ht]; norm_num)
    rw [h1, h2, γp.target, γq.target]
  have hf_lt : ∀ t : unitInterval, t.val < 1 / 2 →
      f t = (p + (2 * t.val / (1 - 2 * t.val)) • vp : E) := fun t ht ↦ by
    have h1val : (h₁ t).val = 2 * t.val := min_eq_right (by linarith)
    have h1lt : (h₁ t).val < 1 := by linarith
    simp only [f, ht.le, ↓reduceIte]
    rw [hγp_eq (h₁ t) h1lt, h1val]
  have hf_eq : ∀ t : unitInterval, t.val = 1 / 2 → f t = ∞ := fun t ht ↦ by
    have h1 : h₁ t = 1 := Subtype.ext (by simp [h₁, ht])
    simp only [f, ht.le, ↓reduceIte, h1, γp.target]
  have hf_gt : ∀ t : unitInterval, 1 / 2 < t.val →
      f t = (q + (2 * (1 - t.val) / (2 * t.val - 1)) • vq : E) := fun t ht ↦ by
    have h2val : (h₂ t).val = 2 * (1 - t.val) := min_eq_right (by linarith)
    have h2lt : (h₂ t).val < 1 := by linarith
    simp only [f, not_le.mpr ht, ↓reduceIte]
    rw [hγq_eq (h₂ t) h2lt, h2val]
    have hsub : 1 - 2 * (1 - t.val) = 2 * t.val - 1 := by ring
    rw [hsub]
  have hf_inj : Function.Injective f := by
    intro a b hab
    rcases lt_trichotomy a.val (1 / 2) with ha | ha | ha <;>
    rcases lt_trichotomy b.val (1 / 2) with hb | hb | hb
    · have h2 := congrArg Subtype.val (hγp_emb.injective
        (by simpa only [f, ha.le, hb.le, ↓reduceIte] using hab))
      exact Subtype.ext (by
        have ha' : (h₁ a).val = 2 * a.val := min_eq_right (by linarith)
        have hb' : (h₁ b).val = 2 * b.val := min_eq_right (by linarith); linarith)
    · rw [hf_lt a ha, hf_eq b hb] at hab; exact absurd hab (OnePoint.coe_ne_infty _)
    · rw [hf_lt a ha, hf_gt b hb] at hab
      exact absurd (⟨_, div_nonneg (by linarith [b.property.2]) (by linarith),
        (OnePoint.coe_injective hab).symm⟩) (disjoint_left.mp hdisj
        ⟨_, div_nonneg (by linarith [a.property.1]) (by linarith), rfl⟩)
    · rw [hf_eq a ha, hf_lt b hb] at hab; exact absurd hab.symm (OnePoint.coe_ne_infty _)
    · exact Subtype.ext (ha.trans hb.symm)
    · rw [hf_eq a ha, hf_gt b hb] at hab; exact absurd hab.symm (OnePoint.coe_ne_infty _)
    · rw [hf_gt a ha, hf_lt b hb] at hab
      exact absurd (⟨_, div_nonneg (by linarith [a.property.2]) (by linarith),
        OnePoint.coe_injective hab⟩) (disjoint_left.mp hdisj
        ⟨_, div_nonneg (by linarith [b.property.1]) (by linarith), rfl⟩)
    · rw [hf_gt a ha, hf_eq b hb] at hab; exact absurd hab (OnePoint.coe_ne_infty _)
    · have h2 := congrArg Subtype.val (hγq_emb.injective
        (by simpa only [f, not_le.mpr ha, not_le.mpr hb, ↓reduceIte] using hab))
      exact Subtype.ext (by
        have ha' : (h₂ a).val = 2 * (1 - a.val) := min_eq_right (by linarith)
        have hb' : (h₂ b).val = 2 * (1 - b.val) := min_eq_right (by linarith); linarith)
  have hf_ind : IsInducing f := by
    rw [isInducing_iff_nhds]
    intro t
    refine le_antisymm hf_cont.continuousAt.tendsto.le_comap ?_
    intro U hU
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp hU
    rw [Filter.mem_comap]
    rcases lt_trichotomy t.val (1 / 2) with ht | ht | ht
    · -- t < 1/2: intersect γp's open neighbourhood with the complement of the closed ray R_q
      let Rp : Set E := (fun s : ℝ ↦ p + s • vp) '' Ici (0 : ℝ)
      let Rq : Set E := (fun s : ℝ ↦ q + s • vq) '' Ici (0 : ℝ)
      have hRq_cl : IsClosed Rq := isClosed_ray q hvq
      have h1val : (h₁ t).val = 2 * t.val := min_eq_right (by linarith)
      have h1_ball : Metric.ball (h₁ t) (min (2 * ε) (1 - 2 * t.val)) ∈ 𝓝 (h₁ t) :=
        Metric.ball_mem_nhds _ (lt_min (by linarith) (by linarith))
      rw [hγp_emb.isInducing.nhds_eq_comap, Filter.mem_comap] at h1_ball
      obtain ⟨V₁, hV₁nhds, hV₁sub⟩ := h1_ball
      have hft_not_Rq : p + (2 * t.val / (1 - 2 * t.val)) • vp ∉ Rq :=
        disjoint_left.mp hdisj
          ⟨2 * t.val / (1 - 2 * t.val), div_nonneg (by linarith [t.property.1]) (by linarith), rfl⟩
      let V₂ : Set (OnePoint E) := ((↑) : E → OnePoint E) '' Rqᶜ
      have hV₂o : IsOpen V₂ := isOpenEmbedding_coe.isOpenMap _ hRq_cl.isOpen_compl
      have hV₂nhds : V₂ ∈ 𝓝 (f t) := by
        rw [hf_lt t ht]
        exact hV₂o.mem_nhds (mem_image_of_mem _ hft_not_Rq)
      have hV₁nhds' : V₁ ∈ 𝓝 (f t) := by
        have : f t = γp (h₁ t) := by simp only [f, ht.le, ↓reduceIte]
        rw [this]
        exact hV₁nhds
      refine ⟨V₁ ∩ V₂, inter_mem hV₁nhds' hV₂nhds, fun r ⟨hr1, hr2⟩ ↦ hball ?_⟩
      rcases lt_trichotomy r.val (1 / 2) with hr | hr | hr
      · have hfr : γp (h₁ r) ∈ V₁ := by
          rwa [show f r = γp (h₁ r) by simp only [f, hr.le, ↓reduceIte]] at hr1
        have hdist := hV₁sub hfr
        have hr1val : (h₁ r).val = 2 * r.val := min_eq_right (by linarith)
        rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, hr1val, h1val] at hdist
        have hlt : |2 * r.val - 2 * t.val| < 2 * ε := hdist.trans_le (min_le_left _ _)
        rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
        rw [show 2 * r.val - 2 * t.val = 2 * (r.val - t.val) by ring,
          abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 2)] at hlt
        linarith
      · rw [hf_eq r hr] at hr2
        obtain ⟨w, -, hweq⟩ := hr2; exact absurd hweq (OnePoint.coe_ne_infty w)
      · rw [hf_gt r hr] at hr2
        obtain ⟨w, hw, hweq⟩ := hr2
        exact False.elim (hw (OnePoint.coe_injective hweq ▸
          ⟨_, div_nonneg (by linarith [r.property.2]) (by linarith), rfl⟩))
    · have hε' : 0 < min (2 * ε) 1 := lt_min (by linarith) zero_lt_one
      have hp_nhds : Metric.ball (1 : unitInterval) (min (2 * ε) 1) ∈ 𝓝 (1 : unitInterval) :=
        Metric.ball_mem_nhds _ hε'
      have hq_nhds := hp_nhds
      rw [hγp_emb.isInducing.nhds_eq_comap, γp.target, Filter.mem_comap] at hp_nhds
      rw [hγq_emb.isInducing.nhds_eq_comap, γq.target, Filter.mem_comap] at hq_nhds
      obtain ⟨Vp, hVp, hVpsub⟩ := hp_nhds
      obtain ⟨Vq, hVq, hVqsub⟩ := hq_nhds
      refine ⟨Vp ∩ Vq, ?_, fun r ⟨hrp, hrq⟩ ↦ hball ?_⟩
      · rw [hf_eq t ht]; exact inter_mem hVp hVq
      · rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, ht]
        rcases lt_trichotomy r.val (1 / 2) with hr | hr | hr
        · have hfr : γp (h₁ r) ∈ Vp := by
            rwa [show f r = γp (h₁ r) by simp only [f, hr.le, ↓reduceIte]] at hrp
          have hdist := hVpsub hfr
          have hr1val : (h₁ r).val = 2 * r.val := min_eq_right (by linarith)
          rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq,
            show (1 : unitInterval).val = 1 from rfl, hr1val] at hdist
          have hlt : |2 * r.val - 1| < 2 * ε := hdist.trans_le (min_le_left _ _)
          rw [show 2 * r.val - 1 = 2 * (r.val - 1 / 2) by ring,
            abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 2)] at hlt
          linarith
        · rw [hr, sub_self, abs_zero]; exact hε
        · have hfr : γq (h₂ r) ∈ Vq := by
            rwa [show f r = γq (h₂ r) by simp only [f, not_le.mpr hr, ↓reduceIte]] at hrq
          have hdist := hVqsub hfr
          have hr2val : (h₂ r).val = 2 * (1 - r.val) := min_eq_right (by linarith)
          rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq,
            show (1 : unitInterval).val = 1 from rfl, hr2val] at hdist
          have hlt : |2 * (1 - r.val) - 1| < 2 * ε := hdist.trans_le (min_le_left _ _)
          rw [show 2 * (1 - r.val) - 1 = -(2 * (r.val - 1 / 2)) by ring,
            abs_neg, abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 2)] at hlt
          linarith
    · -- t > 1/2: symmetric, intersect γq's neighbourhood with complement of closed ray R_p
      let Rp : Set E := (fun s : ℝ ↦ p + s • vp) '' Ici (0 : ℝ)
      have hRp_cl : IsClosed Rp := isClosed_ray p hvp
      have h2val : (h₂ t).val = 2 * (1 - t.val) := min_eq_right (by linarith)
      have h2_ball : Metric.ball (h₂ t) (min (2 * ε) (2 * t.val - 1)) ∈ 𝓝 (h₂ t) :=
        Metric.ball_mem_nhds _ (lt_min (by linarith) (by linarith))
      rw [hγq_emb.isInducing.nhds_eq_comap, Filter.mem_comap] at h2_ball
      obtain ⟨V₁, hV₁nhds, hV₁sub⟩ := h2_ball
      have hft_not_Rp : q + (2 * (1 - t.val) / (2 * t.val - 1)) • vq ∉ Rp :=
        disjoint_right.mp hdisj
          ⟨2 * (1 - t.val) / (2 * t.val - 1),
            div_nonneg (by linarith [t.property.2]) (by linarith), rfl⟩
      let V₂ : Set (OnePoint E) := ((↑) : E → OnePoint E) '' Rpᶜ
      have hV₂o : IsOpen V₂ := isOpenEmbedding_coe.isOpenMap _ hRp_cl.isOpen_compl
      have hV₂nhds : V₂ ∈ 𝓝 (f t) := by
        rw [hf_gt t ht]
        exact hV₂o.mem_nhds (mem_image_of_mem _ hft_not_Rp)
      have hV₁nhds' : V₁ ∈ 𝓝 (f t) := by
        have : f t = γq (h₂ t) := by simp only [f, not_le.mpr ht, ↓reduceIte]
        rw [this]
        exact hV₁nhds
      refine ⟨V₁ ∩ V₂, inter_mem hV₁nhds' hV₂nhds, fun r ⟨hr1, hr2⟩ ↦ hball ?_⟩
      rcases lt_trichotomy r.val (1 / 2) with hr | hr | hr
      · rw [hf_lt r hr] at hr2
        obtain ⟨w, hw, hweq⟩ := hr2
        exact False.elim (hw (OnePoint.coe_injective hweq ▸
          ⟨_, div_nonneg (by linarith [r.property.1]) (by linarith), rfl⟩))
      · rw [hf_eq r hr] at hr2
        obtain ⟨w, -, hweq⟩ := hr2
        exact False.elim (OnePoint.coe_ne_infty w hweq)
      · have hfr : γq (h₂ r) ∈ V₁ := by
          rwa [show f r = γq (h₂ r) by simp only [f, not_le.mpr hr, ↓reduceIte]] at hr1
        have hdist := hV₁sub hfr
        have hr2val : (h₂ r).val = 2 * (1 - r.val) := min_eq_right (by linarith)
        rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, hr2val, h2val] at hdist
        have hlt : |2 * (1 - r.val) - 2 * (1 - t.val)| < 2 * ε :=
          hdist.trans_le (min_le_left _ _)
        rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
        have hrew : 2 * (1 - r.val) - 2 * (1 - t.val) = -(2 * (r.val - t.val)) := by ring
        rw [hrew, abs_neg, abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 2)] at hlt
        linarith
  refine ⟨⟨⟨f, hf_cont⟩, ?_, ?_⟩, ⟨hf_ind, hf_inj⟩, hf_lt, hf_eq, hf_gt⟩
  · change f 0 = (p : OnePoint E)
    rw [hf_lt 0 (by norm_num)]
    simp
  · change f 1 = (q : OnePoint E)
    rw [hf_gt 1 (by norm_num)]
    simp

/-- Helper: reverse an embedded path. -/
private theorem isEmbedding_path_symm {Y : Type*} [TopologicalSpace Y] {a b : Y}
    {γ : Path a b} (hγ : IsEmbedding γ) : IsEmbedding γ.symm := by
  have hcont : Continuous (unitInterval.symm : unitInterval → unitInterval) :=
    (continuous_const.sub continuous_subtypeVal).subtype_mk _
  let hsymm : Homeomorph unitInterval unitInterval :=
    { toFun := unitInterval.symm
      invFun := unitInterval.symm
      left_inv := unitInterval.symm_symm
      right_inv := unitInterval.symm_symm
      continuous_toFun := hcont
      continuous_invFun := hcont }
  have heq : (γ.symm : unitInterval → Y) = γ ∘ hsymm := funext fun t ↦ Path.symm_apply γ t
  rw [heq]
  exact hγ.comp hsymm.isEmbedding

/-- Lift an embedded path in `Y` whose image lies in `U` to an embedded path in the subtype `U`. -/
private theorem lift_embedded_path {Y : Type*} [TopologicalSpace Y] {U : Set Y}
    {a b : U} {γ : Path a.val b.val} (hγ : IsEmbedding γ) (hU : ∀ t, γ t ∈ U) :
    ∃ γ' : Path a b, IsEmbedding γ' := by
  let γ' : Path a b :=
    { toFun := fun t ↦ ⟨γ t, hU t⟩
      continuous_toFun := γ.continuous.subtype_mk hU
      source' := Subtype.ext γ.source
      target' := Subtype.ext γ.target }
  exact ⟨γ', IsEmbedding.of_comp γ'.continuous continuous_subtypeVal hγ⟩

/-- The one-point compactification of a non-locally-compact Hausdorff real TVS is locally
connected by embedded arcs. -/
private theorem local_onePoint_tvs [T2Space E] (hnlc : ¬ LocallyCompactSpace E) :
    LocallyArcConnectedSpace (OnePoint E) := by
  refine ⟨fun z U hUo hzU ↦ ?_⟩
  cases z with
  | coe x =>
    have hU0 : ((↑) : E → OnePoint E) ⁻¹' U ∈ 𝓝 x :=
      (hUo.preimage continuous_coe).mem_nhds hzU
    have hU0' : (fun y ↦ x + y) ⁻¹' (((↑) : E → OnePoint E) ⁻¹' U) ∈ 𝓝 (0 : E) := by
      have hcont : ContinuousAt (fun y : E ↦ x + y) 0 :=
        (continuous_const.add continuous_id).continuousAt
      apply hcont
      simpa using hU0
    obtain ⟨B, hBo, h0B, hBsub, hBbal⟩ := exists_balanced_open_nhds hU0'
    let V₀ : Set E := (fun y ↦ x + y) '' B
    have hV₀o : IsOpen V₀ := (Homeomorph.addLeft x).isOpenMap B hBo
    have hxV₀ : x ∈ V₀ := ⟨0, h0B, add_zero x⟩
    have hV₀sub : ((↑) : E → OnePoint E) '' V₀ ⊆ U := by
      rintro _ ⟨_, ⟨b, hbB, rfl⟩, rfl⟩
      exact hBsub hbB
    have hV₀star : ∀ y ∈ V₀, ∀ t ∈ Icc (0 : ℝ) 1, (1 - t) • x + t • y ∈ V₀ := by
      rintro _ ⟨b, hbB, rfl⟩ t ⟨ht0, ht1⟩
      refine ⟨t • b, hBbal t (by rw [abs_of_nonneg ht0]; exact ht1) b hbB, ?_⟩
      module
    have hV₀conn : ArcConnectedSpace V₀ := by
      refine ⟨fun a b hab ↦ ?_⟩
      exact exists_embedded_arc_two_segments a.property b.property
        (fun h ↦ hab (Subtype.ext h)) (hV₀star a.val a.property) (hV₀star b.val b.property)
    let e : V₀ ≃ₜ (((↑) : E → OnePoint E) '' V₀) :=
      isOpenEmbedding_coe.isEmbedding.homeomorphImage V₀
    exact ⟨((↑) : E → OnePoint E) '' V₀, isOpenEmbedding_coe.isOpenMap V₀ hV₀o,
      mem_image_of_mem _ hxV₀, hV₀sub, (EmbeddedArcs.connected_iff e).mp hV₀conn⟩
  | infty =>
    -- U itself is connected by embedded arcs!
    let C : Set E := (((↑) : E → OnePoint E) ⁻¹' U)ᶜ
    have hCcomp : IsCompact C := ((isOpen_iff_of_mem hzU).mp hUo).2
    refine ⟨U, hUo, hzU, Subset.rfl, ⟨fun u w huw ↦ ?_⟩⟩
    rcases u with ⟨u, huU⟩
    rcases w with ⟨w, hwU⟩
    cases u with
    | infty =>
      cases w with
      | infty => exact False.elim (huw rfl)
      | coe q =>
        have hqC : q ∉ C := fun h ↦ h hwU
        obtain ⟨vq, hvq, hrayQ⟩ := exists_ray_disjoint_compact hnlc hCcomp hqC
        obtain ⟨γ, hγ_emb, hγ_eq⟩ := exists_embedded_arc_ray_to_infty q hvq
        have hγU : ∀ t : unitInterval, γ t ∈ U := fun t ↦ by
          by_cases ht : t.val < 1
          · rw [hγ_eq t ht]
            exact not_not.mp (hrayQ _ (div_nonneg t.property.1 (by linarith)))
          · have ht1 : t = 1 := Subtype.ext (le_antisymm t.property.2 (not_lt.mp ht))
            rw [ht1, γ.target]
            exact hzU
        exact lift_embedded_path (isEmbedding_path_symm hγ_emb) fun t ↦ hγU (unitInterval.symm t)
    | coe p =>
      cases w with
      | infty =>
        have hpC : p ∉ C := fun h ↦ h huU
        obtain ⟨vp, hvp, hrayP⟩ := exists_ray_disjoint_compact hnlc hCcomp hpC
        obtain ⟨γ, hγ_emb, hγ_eq⟩ := exists_embedded_arc_ray_to_infty p hvp
        have hγU : ∀ t : unitInterval, γ t ∈ U := fun t ↦ by
          by_cases ht : t.val < 1
          · rw [hγ_eq t ht]
            exact not_not.mp (hrayP _ (div_nonneg t.property.1 (by linarith)))
          · have ht1 : t = 1 := Subtype.ext (le_antisymm t.property.2 (not_lt.mp ht))
            rw [ht1, γ.target]
            exact hzU
        exact lift_embedded_path hγ_emb hγU
      | coe q =>
        have hpq : p ≠ q := fun h ↦ huw (Subtype.ext (congrArg OnePoint.some h))
        have hpC : p ∉ C := fun h ↦ h huU
        have hqC : q ∉ C := fun h ↦ h hwU
        obtain ⟨vp, hvp, hrayP⟩ := exists_ray_disjoint_compact hnlc hCcomp hpC
        obtain ⟨vq, hvq, hrayQ⟩ := exists_ray_disjoint_compact hnlc hCcomp hqC
        let Rp : Set E := (fun s : ℝ ↦ p + s • vp) '' Ici (0 : ℝ)
        let Rq : Set E := (fun s : ℝ ↦ q + s • vq) '' Ici (0 : ℝ)
        by_cases hdisj : Disjoint Rp Rq
        · obtain ⟨γ, hγ_emb, hlt, heq, hgt⟩ :=
            exists_embedded_arc_two_rays_via_infty p q hvp hvq hdisj
          refine lift_embedded_path hγ_emb fun t ↦ ?_
          rcases lt_trichotomy t.val (1 / 2) with ht | ht | ht
          · rw [hlt t ht]
            exact not_not.mp (hrayP _ (div_nonneg (by linarith [t.property.1]) (by linarith)))
          · rw [heq t ht]
            exact hzU
          · rw [hgt t ht]
            exact not_not.mp (hrayQ _ (div_nonneg (by linarith [t.property.2]) (by linarith)))
        · rw [Set.not_disjoint_iff] at hdisj
          obtain ⟨x₀, ⟨s₀, hs₀, hx₀p⟩, ⟨t₀, ht₀, hx₀q⟩⟩ := hdisj
          have hsegP : ∀ t ∈ Icc (0 : ℝ) 1, (1 - t) • x₀ + t • p ∈ Cᶜ := fun t ⟨ht1, ht2⟩ ↦ by
            have heq : (1 - t) • x₀ + t • p = p + ((1 - t) * s₀) • vp := by
              rw [← hx₀p]; module
            rw [heq]
            exact hrayP _ (mul_nonneg (sub_nonneg.mpr ht2) hs₀)
          have hsegQ : ∀ t ∈ Icc (0 : ℝ) 1, (1 - t) • x₀ + t • q ∈ Cᶜ := fun t ⟨ht1, ht2⟩ ↦ by
            have heq : (1 - t) • x₀ + t • q = q + ((1 - t) * t₀) • vq := by
              rw [← hx₀q]; module
            rw [heq]
            exact hrayQ _ (mul_nonneg (sub_nonneg.mpr ht2) ht₀)
          obtain ⟨γ₀, hγ₀_emb⟩ := exists_embedded_arc_two_segments hpC hqC hpq hsegP hsegQ
          let γ : Path (p : OnePoint E) (q : OnePoint E) :=
            (γ₀.map continuous_subtypeVal).map continuous_coe
          have hγ_emb : IsEmbedding γ :=
            isOpenEmbedding_coe.isEmbedding.comp (IsEmbedding.subtypeVal.comp hγ₀_emb)
          exact lift_embedded_path hγ_emb fun t ↦ not_not.mp (γ₀ t).property

end RealTVS

/-- The one-point compactification of a non-locally-compact Hausdorff real topological vector space
is locally connected by embedded arcs. -/
theorem locallyArcConnected_onePoint_of_realVectorTopologySpace
    {X : Type*} [TopologicalSpace X] [h : RealVectorTopologySpace X] [T2Space X]
    (hnlc : ¬ LocallyCompactSpace X) :
    LocallyArcConnectedSpace (OnePoint X) := by
  obtain ⟨_, _, _, _⟩ := h.out
  exact local_onePoint_tvs hnlc

end TopologyByExample.SatW1
