/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.MillerStageCurves
public import TopologyByExample.Theorems.MillerSigmaFlips

/-!
# The key lemma for σ-connected subsets of the planar Miller continuum

Let `K` be the planar Miller continuum and `Y ⊆ K` a subset containing a set `Δ₀` such that the
complement of `Y` is covered by countably many local curves with traces in `Δ₀` and countably
many composants. Then every partition of `Y` into countably many relatively closed sets is
trivial: `Y` lies in one of the parts (`MillerSigma.exists_subset_of_partition`).

The proof follows the arcs `parameterMap ({s} × I)`. For a code `s` outside a meagre set, the arc
is a continuum that meets the overlaps of the parts in no point, and meets the points lying in no
part in a countable set, so Sierpiński's theorem puts it into one part. Arcs related by the flips
of `MillerSigma.Reach` share an apex, hence lie in the same part, and the orbit of a suitable code
is dense.

## Main declarations

* `MillerSigma.exists_forall_mem_of_countable_partition`: Sierpiński's theorem for a continuum
  covered by countably many closed sets and countably many singletons.
* `MillerSigma.KeyData`: the hypotheses of the key lemma.
* `MillerSigma.exists_subset_of_partition`: the key lemma.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section
noncomputable section

open Set Topology unitInterval

namespace TopologyByExample.MillerSigma

open MillerCantor MillerPlane

/-- Sierpiński's theorem in the form needed: a compact connected subset of a Hausdorff space that
is covered by countably many closed sets, whose overlaps miss it, together with countably many
further points, lies in one of the closed sets, provided it has two points. -/
theorem exists_forall_mem_of_countable_partition {X : Type*} [TopologicalSpace X] [T2Space X]
    {A : Set X} (hAc : IsCompact A) (hAp : IsPreconnected A) {G : ℕ → Set X}
    (hG : ∀ n, IsClosed (G n)) (hdis : ∀ x ∈ A, ∀ n m, x ∈ G n → x ∈ G m → n = m)
    (hT : {x | x ∈ A ∧ ∀ n, x ∉ G n}.Countable) {x₁ x₂ : X} (h₁ : x₁ ∈ A) (h₂ : x₂ ∈ A)
    (hne : x₁ ≠ x₂) : ∃ n, ∀ x ∈ A, x ∈ G n := by
  classical
  have : CompactSpace A := isCompact_iff_compactSpace.mp hAc
  have : PreconnectedSpace A := isPreconnected_iff_preconnectedSpace.mp hAp
  have : RadialMore.SigmaConnected A := RadialMore.compact
  obtain ⟨e, he⟩ := Set.countable_iff_exists_injOn.mp hT
  let φ : A → ℕ := fun x ↦ if h : ∃ n, (x : X) ∈ G n then 2 * h.choose else 2 * e x + 1
  have hφeven : ∀ (x : A) n, (x : X) ∈ G n → φ x = 2 * n := by
    intro x n hn
    have h : ∃ n, (x : X) ∈ G n := ⟨n, hn⟩
    simp only [φ, dite_eq_left h]
    congr 1
    exact hdis x x.property _ _ h.choose_spec hn
  have hφodd : ∀ x : A, (¬∃ n, (x : X) ∈ G n) → φ x = 2 * e x + 1 := by
    intro x h
    simp only [φ, dite_eq_right h]
  have hfib : ∀ k, IsClosed {x : A | φ x = k} := by
    intro k
    rcases Nat.even_or_odd' k with ⟨j, rfl | rfl⟩
    · have : {x : A | φ x = 2 * j} = (Subtype.val : A → X) ⁻¹' G j := by
        ext x
        constructor
        · intro hx
          by_cases h : ∃ n, (x : X) ∈ G n
          · obtain ⟨n, hn⟩ := h
            have := hφeven x n hn
            have hnj : n = j := by simp only [mem_ofPred_eq] at hx; omega
            exact hnj ▸ hn
          · have := hφodd x h
            simp only [mem_ofPred_eq] at hx
            omega
        · intro hx
          exact hφeven x j hx
      rw [this]
      exact (hG j).preimage continuous_subtypeVal
    · apply Set.Subsingleton.isClosed
      intro x hx y hy
      have hxn : ¬∃ n, (x : X) ∈ G n := by
        rintro ⟨n, hn⟩
        have := hφeven x n hn
        simp only [mem_ofPred_eq] at hx
        omega
      have hyn : ¬∃ n, (y : X) ∈ G n := by
        rintro ⟨n, hn⟩
        have := hφeven y n hn
        simp only [mem_ofPred_eq] at hy
        omega
      have h1 := hφodd x hxn
      have h2 := hφodd y hyn
      simp only [mem_ofPred_eq] at hx hy
      apply Subtype.ext
      apply he ⟨x.property, fun n hn ↦ hxn ⟨n, hn⟩⟩ ⟨y.property, fun n hn ↦ hyn ⟨n, hn⟩⟩
      omega
  have hconst := RadialMore.SigmaConnected.out φ hfib ⟨x₁, h₁⟩ ⟨x₂, h₂⟩
  have hx₁ : ∃ n, x₁ ∈ G n := by
    by_contra hx₁
    have hx₁' : ¬∃ n, ((⟨x₁, h₁⟩ : A) : X) ∈ G n := hx₁
    have h1 : φ ⟨x₁, h₁⟩ = 2 * e x₁ + 1 := hφodd ⟨x₁, h₁⟩ hx₁'
    have hx₂ : ¬∃ n, x₂ ∈ G n := by
      rintro ⟨n, hn⟩
      have := hφeven ⟨x₂, h₂⟩ n hn
      omega
    have h2 : φ ⟨x₂, h₂⟩ = 2 * e x₂ + 1 := hφodd ⟨x₂, h₂⟩ hx₂
    exact hne (he ⟨h₁, fun n hn ↦ hx₁ ⟨n, hn⟩⟩ ⟨h₂, fun n hn ↦ hx₂ ⟨n, hn⟩⟩ (by omega))
  obtain ⟨n, hn⟩ := hx₁
  have h1 := hφeven ⟨x₁, h₁⟩ n hn
  refine ⟨n, fun x hx ↦ ?_⟩
  have h2 := RadialMore.SigmaConnected.out φ hfib ⟨x, hx⟩ ⟨x₁, h₁⟩
  by_cases h : ∃ m, x ∈ G m
  · obtain ⟨m, hm⟩ := h
    have := hφeven ⟨x, hx⟩ m hm
    have hmn : m = n := by omega
    exact hmn ▸ hm
  · have := hφodd ⟨x, hx⟩ h
    omega


/-! ### Arcs of the planar continuum -/

/-- The point of the planar continuum with code `s` at time `t`. -/
def arcPoint (s : ℕ → Bool) (t : I) : carrier := ⟨parameterMap (s, t), mem_range_self _⟩

theorem arcPoint_val (s : ℕ → Bool) (t : I) : (arcPoint s t).val = parameterMap (s, t) := rfl

theorem continuous_arcPoint (s : ℕ → Bool) : Continuous (arcPoint s) :=
  Continuous.subtype_mk (parameterMap.continuous.comp (continuous_const.prodMk continuous_id)) _

theorem continuous_arcPoint_code (t : I) : Continuous fun s ↦ arcPoint s t :=
  Continuous.subtype_mk (parameterMap.continuous.comp (continuous_id.prodMk continuous_const)) _

/-- The arc of the planar continuum with code `s`. -/
def arc (s : ℕ → Bool) : Set carrier := range (arcPoint s)

theorem isCompact_arc (s : ℕ → Bool) : IsCompact (arc s) :=
  isCompact_range (continuous_arcPoint s)

theorem isPreconnected_arc (s : ℕ → Bool) : IsPreconnected (arc s) :=
  (isConnected_range (continuous_arcPoint s)).isPreconnected

theorem exists_arcPoint_eq (x : carrier) : ∃ s t, arcPoint s t = x := by
  obtain ⟨⟨s, t⟩, h⟩ := x.property
  exact ⟨s, t, Subtype.ext h⟩

theorem arcPoint_of_middle (s : ℕ → Bool) {t : I} (ht : (t : ℝ) ∈ Icc (1 / 4 : ℝ) (3 / 4)) :
    (arcPoint s t).val = (coordinate s, 4 * (t : ℝ) - 2) := by
  rw [arcPoint_val, parameterMap_of_middle (p := (s, t)) ht]
  rfl

/-- A point of an arc in the height band lies in the vertical column of the arc. -/
theorem arcPoint_val_of_height {s : ℕ → Bool} {t : I}
    (h : (arcPoint s t).val.2 ∈ Icc (-1 : ℝ) 1) :
    (arcPoint s t).val = (coordinate s, 4 * (t : ℝ) - 2) :=
  arcPoint_of_middle s (middle_time_of_image_band (s, t) h)

theorem fst_eq_of_mem_arc {s : ℕ → Bool} {x : carrier} (hx : x ∈ arc s)
    (h : x.val.2 ∈ Icc (-1 : ℝ) 1) : x.val.1 = coordinate s := by
  obtain ⟨t, rfl⟩ := hx
  rw [arcPoint_val_of_height h]

/-- The midpoint of the vertical column of the arc. -/
def arcMid (s : ℕ → Bool) : carrier := arcPoint s ⟨1 / 2, by norm_num, by norm_num⟩

theorem arcMid_val (s : ℕ → Bool) : (arcMid s).val = (coordinate s, 0) := by
  rw [arcMid, arcPoint_of_middle s (by constructor <;> norm_num)]
  norm_num

theorem arcMid_mem (s : ℕ → Bool) : arcMid s ∈ arc s := mem_range_self _

theorem arc_ne_univ (s : ℕ → Bool) : arc s ≠ univ := by
  intro h
  have hx : arcMid (flipFirst s) ∈ arc s := h ▸ mem_univ _
  have h1 := fst_eq_of_mem_arc hx (by rw [arcMid_val]; norm_num)
  rw [arcMid_val] at h1
  have h2 := injective_coordinate h1.symm
  have h3 := congrFun h2 0
  simp [flipFirst, prepend] at h3

/-- Every arc lies in a single composant. -/
theorem arc_mem_composant {s : ℕ → Bool} {x y : carrier} (hx : x ∈ arc s) (hy : y ∈ arc s) :
    y ∈ composant x :=
  ⟨arc s, isCompact_arc s, isPreconnected_arc s, arc_ne_univ s, hx, hy⟩

theorem arcPoint_flipFirst_one (s : ℕ → Bool) : arcPoint (flipFirst s) 1 = arcPoint s 1 :=
  Subtype.ext (parameterMap_flipFirst_one s)

theorem arcPoint_low_zero (s : ℕ → Bool) : arcPoint (low s) 0 = arcPoint s 0 :=
  Subtype.ext (parameterMap_low_zero s)

/-! ### The key lemma -/

/-- The hypotheses of the key lemma. -/
structure KeyData {ι : Type*} (Δ₀ Y D : Set carrier) (G : ℕ → Set carrier)
    (J : ι → LocalCurve ((Subtype.val : carrier → ℝ × ℝ) '' Δ₀)) : Prop where
  /-- The subset `Y` contains the trace set `Δ₀`. -/
  seed_subset : Δ₀ ⊆ Y
  /-- The parts are closed in the planar continuum. -/
  isClosed : ∀ n, IsClosed (G n)
  /-- The parts partition `Y`. -/
  existsUnique : ∀ y ∈ Y, ∃! n, y ∈ G n
  /-- The complement of `Y` is covered by the curves and the composants of `D`. -/
  compl_subset : ∀ x, x ∉ Y → (∃ i, x.val ∈ (J i).curve) ∨ ∃ q ∈ D, x ∈ composant q

section

variable {ι : Type*} {Δ₀ Y D : Set carrier} {G : ℕ → Set carrier}
  {J : ι → LocalCurve ((Subtype.val : carrier → ℝ × ℝ) '' Δ₀)}

theorem KeyData.notMem_of_mem_inter (h : KeyData Δ₀ Y D G J) {x : carrier} {n m : ℕ}
    (hnm : n ≠ m) (hn : x ∈ G n) (hm : x ∈ G m) : x ∉ Y := fun hx ↦
  hnm ((h.existsUnique x hx).unique hn hm)

theorem KeyData.notMem_of_forall_notMem (h : KeyData Δ₀ Y D G J) {x : carrier}
    (hx : ∀ n, x ∉ G n) : x ∉ Y := fun hxY ↦
  (h.existsUnique x hxY).exists.elim fun n hn ↦ hx n hn

variable (D G J) in
/-- The vertical columns, indexed by Cantor coordinates, that are bad for the key lemma: those
where some curve meets an overlap of two parts, or that lie in a composant of `D`. -/
def badColumns : Set cantorSet :=
  (⋃ n, ⋃ m, ⋃ i, {x : cantorSet | n ≠ m ∧
    ∃ y : ℝ, ((x : ℝ), y) ∈ (J i).curve ∩ (Subtype.val '' (G n ∩ G m))}) ∪
    stripProjection (⋃ q ∈ D, composant q)

theorem KeyData.isMeagre_badColumns [Countable ι] (h : KeyData Δ₀ Y D G J) (hD : D.Countable) :
    IsMeagre (badColumns D G J) := by
  refine IsMeagre.union ?_ (isMeagre_stripProjection_composants hD)
  refine isMeagre_iUnion fun n ↦ isMeagre_iUnion fun m ↦ isMeagre_iUnion fun i ↦ ?_
  by_cases hnm : n = m
  · convert (IsMeagre.empty : IsMeagre (∅ : Set cantorSet)) using 1
    ext x
    simp [hnm]
  · have hB : IsClosed (Subtype.val '' (G n ∩ G m) : Set (ℝ × ℝ)) :=
      (((h.isClosed n).inter (h.isClosed m)).isCompact.image continuous_subtypeVal).isClosed
    have hdis : Disjoint (Subtype.val '' (G n ∩ G m) : Set (ℝ × ℝ))
        ((Subtype.val : carrier → ℝ × ℝ) '' Δ₀) := by
      rw [disjoint_left]
      rintro _ ⟨x, hx, rfl⟩ ⟨y, hy, hxy⟩
      have : y = x := Subtype.val_injective hxy
      subst this
      exact h.notMem_of_mem_inter hnm hx.1 hx.2 (h.seed_subset hy)
    exact ((J i).nowhereDense_projection hB hdis).isMeagre.mono fun x hx ↦ hx.2

/-- For a good code the arc meets a vertical-column curve point only in a column point. -/
theorem KeyData.exists_curve_of_mem_arc (h : KeyData Δ₀ Y D G J) {s : ℕ → Bool}
    (hs : coordinateHomeomorph s ∉ badColumns D G J) {x : carrier} (hx : x ∈ arc s)
    (hxY : x ∉ Y) : ∃ i, x.val ∈ (J i).curve ∧ x.val.1 = coordinate s := by
  rcases h.compl_subset x hxY with ⟨i, hi⟩ | ⟨q, hq, hxq⟩
  · have hh := (J i).height x.val hi
    exact ⟨i, hi, fst_eq_of_mem_arc hx ⟨hh.1.le, hh.2.le⟩⟩
  · exfalso
    apply hs
    right
    refine ⟨(coordinateHomeomorph s, ⟨0, by norm_num, by norm_num⟩), ?_, rfl⟩
    refine mem_iUnion₂.mpr ⟨q, hq, ?_⟩
    have hv : arcMid s ∈ composant x := arc_mem_composant hx (arcMid_mem s)
    have := indecomposable_carrier.mem_composant_trans hxq hv
    convert this using 1
    apply Subtype.ext
    rw [arcMid_val]
    rfl

theorem KeyData.arc_disjoint (h : KeyData Δ₀ Y D G J) {s : ℕ → Bool}
    (hs : coordinateHomeomorph s ∉ badColumns D G J) :
    ∀ x ∈ arc s, ∀ n m, x ∈ G n → x ∈ G m → n = m := by
  intro x hx n m hn hm
  by_contra hnm
  obtain ⟨i, hi, hcol⟩ := h.exists_curve_of_mem_arc hs hx (h.notMem_of_mem_inter hnm hn hm)
  apply hs
  left
  have hxeq : x.val = (((coordinateHomeomorph s : cantorSet) : ℝ), x.val.2) :=
    Prod.ext hcol rfl
  exact mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨m, mem_iUnion.mpr ⟨i, hnm, x.val.2,
    hxeq ▸ hi, x, ⟨hn, hm⟩, hxeq⟩⟩⟩

theorem KeyData.countable_arc_notMem [Countable ι] (h : KeyData Δ₀ Y D G J) {s : ℕ → Bool}
    (hs : coordinateHomeomorph s ∉ badColumns D G J) :
    {x | x ∈ arc s ∧ ∀ n, x ∉ G n}.Countable := by
  have hsub : {x | x ∈ arc s ∧ ∀ n, x ∉ G n} ⊆ ⋃ i, {x : carrier | x.val.1 = coordinate s ∧
      x.val.2 ∈ {y : ℝ | ((coordinate s : ℝ), y) ∈ (J i).curve}} := by
    rintro x ⟨hx, hxG⟩
    obtain ⟨i, hi, hcol⟩ := h.exists_curve_of_mem_arc hs hx (h.notMem_of_forall_notMem hxG)
    refine mem_iUnion.mpr ⟨i, hcol, ?_⟩
    rw [← hcol]
    exact hi
  refine Countable.mono hsub (countable_iUnion fun i ↦ ?_)
  refine Set.MapsTo.countable_of_injOn (f := fun x : carrier ↦ x.val.2) (fun x hx ↦ hx.2) ?_
    ((J i).countable_fibre (coordinateHomeomorph s))
  intro x hx y hy hxy
  exact Subtype.ext (Prod.ext (hx.1.trans hy.1.symm) hxy)

theorem KeyData.exists_arc_subset [Countable ι] (h : KeyData Δ₀ Y D G J) {s : ℕ → Bool}
    (hs : coordinateHomeomorph s ∉ badColumns D G J) : ∃ n, arc s ⊆ G n := by
  let t₁ : I := ⟨1 / 4, by norm_num, by norm_num⟩
  let t₂ : I := ⟨3 / 4, by norm_num, by norm_num⟩
  have h₁ : (arcPoint s t₁).val.2 = -1 := by
    rw [arcPoint_of_middle s (t := t₁) (by constructor <;> norm_num)]
    norm_num [t₁]
  have h₂ : (arcPoint s t₂).val.2 = 1 := by
    rw [arcPoint_of_middle s (t := t₂) (by constructor <;> norm_num)]
    norm_num [t₂]
  refine exists_forall_mem_of_countable_partition (isCompact_arc s) (isPreconnected_arc s)
    h.isClosed (h.arc_disjoint hs) (h.countable_arc_notMem hs) (x₁ := arcPoint s t₁)
    (x₂ := arcPoint s t₂) ⟨t₁, rfl⟩ ⟨t₂, rfl⟩ ?_
  intro he
  rw [he] at h₁
  rw [h₁] at h₂
  norm_num at h₂

/-- The key lemma: one part of the partition is the whole planar continuum. -/
theorem KeyData.exists_eq_univ [Countable ι] (h : KeyData Δ₀ Y D G J) (hD : D.Countable) :
    ∃ m, ∀ x : carrier, x ∈ G m := by
  have hmeagre : IsMeagre ((coordinateHomeomorph ⁻¹' (badColumns D G J)ᶜ : Set (ℕ → Bool))ᶜ) := by
    rw [← preimage_compl, compl_compl]
    exact (h.isMeagre_badColumns hD).preimage_of_isOpenMap coordinateHomeomorph.continuous
      coordinateHomeomorph.isOpenMap
  obtain ⟨s₀, hs₀⟩ := exists_forall_reach_mem hmeagre
  obtain ⟨m, hm⟩ := h.exists_arc_subset (hs₀ s₀ (Reach.refl s₀))
  have key : ∀ t, Reach s₀ t → arc t ⊆ G m := by
    intro t ht
    unfold Reach at ht
    induction ht with
    | refl => exact hm
    | @tail u v hst hstep ih =>
      have hv : Reach s₀ v := by
        unfold Reach
        exact Relation.ReflTransGen.tail hst hstep
      obtain ⟨n', hn'⟩ := h.exists_arc_subset (hs₀ v hv)
      obtain ⟨q, hqu, hqv⟩ : ∃ q, q ∈ arc u ∧ q ∈ arc v := by
        rcases hstep with rfl | rfl
        · exact ⟨arcPoint u 1, ⟨1, rfl⟩, ⟨1, arcPoint_flipFirst_one u⟩⟩
        · exact ⟨arcPoint u 0, ⟨0, rfl⟩, ⟨0, arcPoint_low_zero u⟩⟩
      have := h.arc_disjoint (hs₀ v hv) q hqv n' m (hn' hqv) (ih hqu)
      exact this ▸ hn'
  refine ⟨m, fun x ↦ ?_⟩
  obtain ⟨s, t, rfl⟩ := exists_arcPoint_eq x
  have hcl := map_mem_closure (continuous_arcPoint_code t) (dense_reach s₀ s)
    (t := G m) fun u hu ↦ key u hu ⟨t, rfl⟩
  rwa [(h.isClosed m).closure_eq] at hcl

/-- The key lemma: if `Δ₀ ⊆ Y` and the complement of `Y` is covered by countably many local curves
with traces in `Δ₀` and countably many composants, then every partition of `Y` into countably many
closed sets of the planar continuum has one part containing all of `Y`. -/
theorem exists_subset_of_partition [Countable ι] {Δ₀ Y D : Set carrier} {G : ℕ → Set carrier}
    {J : ι → LocalCurve ((Subtype.val : carrier → ℝ × ℝ) '' Δ₀)} (hΔ₀Y : Δ₀ ⊆ Y)
    (hD : D.Countable)
    (hcover : ∀ x, x ∉ Y → (∃ i, x.val ∈ (J i).curve) ∨ ∃ q ∈ D, x ∈ composant q)
    (hG : ∀ n, IsClosed (G n)) (hpart : ∀ y ∈ Y, ∃! n, y ∈ G n) : ∃ m, Y ⊆ G m :=
  let ⟨m, hm⟩ := (KeyData.mk hΔ₀Y hG hpart hcover).exists_eq_univ hD
  ⟨m, fun x _ ↦ hm x⟩

end

end TopologyByExample.MillerSigma

end
end
