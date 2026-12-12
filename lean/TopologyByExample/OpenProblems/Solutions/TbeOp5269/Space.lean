/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp5269.Ramps
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Compactness.Lindelof

/-!
# A ray compactification with an ordinally ordered remainder

The closure of the ray graph is compact. Deleting its all-zero endpoint leaves a
locally compact, separable, connected space with a closed remainder whose
coordinate cuts run through the countable ordinals.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped NNReal OnePoint

namespace TopologyByExample.RayCompactification

/-- The product in which the ray graph is compactified. -/
abbrev Ambient := OnePoint ℝ≥0 × (OmegaOne → unitInterval)

private def ramps (t : ℝ≥0) : OmegaOne → unitInterval := fun a ↦ ramp a t

private theorem continuous_ramps : Continuous ramps :=
  continuous_pi fun a ↦ (lipschitz_ramp a).continuous

/-- The ray graph in the ambient product. -/
def graph (t : ℝ≥0) : Ambient := (t, ramps t)

private theorem continuous_graph : Continuous graph :=
  OnePoint.isOpenEmbedding_coe.continuous.prodMk continuous_ramps

/-- The compactification endpoint removed from the final space. -/
def omitted : Ambient := (∞, fun _ ↦ 0)

/-- The compact closure of the graph. -/
abbrev Compactification := closure (range graph)

/-- The graph compactification with the all-zero remainder point removed. -/
abbrev Space := {p : Compactification // p.val ≠ omitted}

/-- Inclusion of the punctured compactification into the ambient product. -/
def ambient (p : Space) : Ambient := p.val.val

private theorem ambient_embedding : IsEmbedding ambient :=
  IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal

private theorem ambient_continuous : Continuous ambient := ambient_embedding.continuous

instance : CompactSpace Compactification :=
  isCompact_iff_compactSpace.1 (isClosed_closure.isCompact)

private theorem open_puncture : IsOpen ({p : Compactification | p.val ≠ omitted}) :=
  (isClosed_singleton.preimage continuous_subtypeVal).isOpen_compl

instance : LocallyCompactSpace Space :=
  open_puncture.isOpenEmbedding_subtypeVal.locallyCompactSpace

/-- The dense ray in the punctured compactification. -/
def ray (t : ℝ≥0) : Space :=
  ⟨⟨graph t, subset_closure (mem_range_self t)⟩, fun h ↦
    OnePoint.coe_ne_infty t (congrArg Prod.fst h)⟩

private theorem ray_continuous : Continuous ray :=
  (continuous_graph.subtype_mk _).subtype_mk _

private theorem isEmbedding_graph_ray : IsEmbedding graph :=
  .of_comp continuous_graph continuous_fst OnePoint.isOpenEmbedding_coe.isEmbedding

private theorem ray_embedding : IsEmbedding ray :=
  (IsEmbedding.of_comp_iff ambient_embedding).1 isEmbedding_graph_ray

private theorem ray_dense : DenseRange ray := by
  intro p
  rw [ambient_embedding.isInducing.closure_eq_preimage_closure_image]
  have he : ambient '' range ray = range graph := by
    rw [← range_comp]
    rfl
  rw [he]
  exact p.val.property

private theorem coe_fst_mem_closure_range_graph {t : ℝ≥0} {v : OmegaOne → unitInterval}
    (h : ((t : OnePoint ℝ≥0), v) ∈ closure (range graph)) : v = ramps t := by
  let j : ℝ≥0 × (OmegaOne → unitInterval) → Ambient := Prod.map (↑) id
  have hj : IsOpenEmbedding j := OnePoint.isOpenEmbedding_coe.prodMap IsOpenEmbedding.id
  have hh : (t, v) ∈ j ⁻¹' closure (range graph) := h
  rw [hj.isOpenMap.preimage_closure_eq_closure_preimage hj.continuous] at hh
  have he : j ⁻¹' range graph = {p | p.2 = ramps p.1} := by
    ext p
    change (∃ a, graph a = j p) ↔ p.2 = ramps p.1
    constructor
    · rintro ⟨s, hs⟩
      have hs₁ : s = p.1 := OnePoint.coe_injective (congrArg Prod.fst hs)
      have hs₂ : p.2 = ramps s := (congrArg Prod.snd hs).symm
      rwa [hs₁] at hs₂
    · intro hp
      exact ⟨p.1, Prod.ext rfl hp.symm⟩
  have hclosed : IsClosed {p : ℝ≥0 × (OmegaOne → unitInterval) | p.2 = ramps p.1} :=
    isClosed_eq continuous_snd (continuous_ramps.comp continuous_fst)
  rwa [he, hclosed.closure_eq] at hh

private theorem range_ray_eq : range ray = {p : Space | (ambient p).1 ≠ ∞} := by
  ext p
  rcases p with ⟨⟨⟨x, v⟩, hp⟩, hne⟩
  induction x using OnePoint.rec with
  | infty =>
    exact ⟨by rintro ⟨s, h⟩; exact (OnePoint.coe_ne_infty s (congrArg (Prod.fst ∘ ambient) h)).elim,
      fun h ↦ (h rfl).elim⟩
  | coe t =>
    obtain rfl := coe_fst_mem_closure_range_graph hp
    exact ⟨fun _ ↦ OnePoint.coe_ne_infty t, fun _ ↦ ⟨t, rfl⟩⟩

private theorem open_range_ray : IsOpen (range ray) := by
  rw [range_ray_eq]
  exact (isClosed_singleton.preimage (continuous_fst.comp ambient_continuous)).isOpen_compl

private theorem ray_openEmbedding : IsOpenEmbedding ray :=
  ⟨ray_embedding, open_range_ray⟩

private theorem remainder_fst {p : Space} (hp : p ∉ range ray) : (ambient p).1 = ∞ := by
  by_contra h
  exact hp (range_ray_eq.symm ▸ h)

private theorem tail_tendsto :
    Tendsto ((↑) : ℝ≥0 → OnePoint ℝ≥0) atTop (𝓝 ∞) := by
  simpa only [coclosedCompact_eq_cocompact, cocompact_eq_atTop] using
    (OnePoint.tendsto_coe_infty (X := ℝ≥0))

private def cut (a : OmegaOne) : OmegaOne → unitInterval := fun b ↦ if a ≤ b then 1 else 0

private theorem tendsto_sample (a : OmegaOne) :
    Tendsto (graph ∘ rampSample a) atTop (𝓝 (∞, cut a)) := by
  refine (tail_tendsto.comp (tendsto_rampSample_atTop a)).prodMk_nhds (tendsto_pi_nhds.2 fun b ↦ ?_)
  apply tendsto_const_nhds.congr'
  rcases lt_trichotomy b a with h | h | h
  · simp only [cut, ite_eq_right (not_le.2 h)]
    exact (eventually_ramp_rampSample_before h).mono fun _ he ↦ he.symm
  · subst b
    simp only [cut, ite_eq_left le_rfl]
    exact (eventually_ramp_rampSample_self a).mono fun _ he ↦ he.symm
  · simp only [cut, ite_eq_left h.le]
    exact (eventually_ramp_rampSample_after h).mono fun _ he ↦ he.symm

/-- The remainder contains the cut beginning at every countable ordinal. -/
def cutPoint (a : OmegaOne) : Space :=
  ⟨⟨(∞, cut a), mem_closure_of_tendsto (tendsto_sample a)
      (.of_forall fun n ↦ mem_range_self (rampSample a n))⟩, by
    intro h
    have h' := congrArg (fun p : Ambient ↦ p.2 a) h
    change cut a a = 0 at h'
    simp [cut] at h'⟩

private theorem cutPoint_coord (a b : OmegaOne) :
    (ambient (cutPoint a)).2 b = if a ≤ b then 1 else 0 := rfl

private theorem ordered_remainder_coords {p : Space} (hp : p ∉ range ray)
    {a b : OmegaOne} (hab : a < b) : (ambient p).2 a = 0 ∨ (ambient p).2 b = 1 := by
  obtain ⟨N, hN⟩ := eventually_atTop.1 (eventually_ramp_eq_zero_or_eq_one hab)
  let F := graph '' Iic N
  let Q : Set Ambient := {q | q.2 a = 0 ∨ q.2 b = 1}
  have hNc : IsCompact (Iic N) := by
    simpa only [Icc_bot] using (isCompact_Icc (a := (⊥ : ℝ≥0)) (b := N))
  have hF : IsClosed F := (hNc.image continuous_graph).isClosed
  have hQ : IsClosed Q :=
    (isClosed_eq ((continuous_apply a).comp continuous_snd) continuous_const).union
      (isClosed_eq ((continuous_apply b).comp continuous_snd) continuous_const)
  have hcover : range graph ⊆ F ∪ Q := by
    rintro _ ⟨t, rfl⟩
    by_cases h : t ≤ N
    · exact Or.inl ⟨t, h, rfl⟩
    · exact Or.inr (hN t (le_of_not_ge h))
  have h := closure_minimal hcover (hF.union hQ) p.val.property
  refine h.resolve_left ?_
  rintro ⟨t, _, ht⟩
  exact OnePoint.coe_ne_infty t ((congrArg Prod.fst ht).trans (remainder_fst hp))

private theorem remainder_positive_coord {p : Space} (hp : p ∉ range ray) :
    ∃ a : OmegaOne, 0 < (ambient p).2 a := by
  by_contra! h
  apply p.property
  refine Prod.ext (remainder_fst hp) (funext fun a ↦ ?_)
  exact le_antisymm (h a) (unitInterval.nonneg _)

/-- The punctured compactification is connected in the sense of having no nontrivial
clopen sets. -/
theorem preconnectedSpace : PreconnectedSpace Space := ray_dense.preconnectedSpace ray_continuous

/-- The punctured compactification is separable. -/
theorem separableSpace : SeparableSpace Space := ray_dense.separableSpace ray_continuous

/-- No countable family of initial-coordinate neighbourhoods covers the remainder. -/
theorem not_lindelofSpace : ¬ LindelofSpace Space := by
  intro hL
  let U : OmegaOne → Set Space := fun a ↦ range ray ∪ {p | 0 < (ambient p).2 a}
  have hU (a : OmegaOne) : IsOpen (U a) := open_range_ray.union
    (isOpen_lt continuous_const
      ((continuous_apply a).comp (continuous_snd.comp ambient_continuous)))
  have hcov : (univ : Set Space) ⊆ ⋃ a, U a := by
    intro p _
    by_cases hp : p ∈ range ray
    · exact mem_iUnion.2 ⟨⊥, Or.inl hp⟩
    · obtain ⟨a, ha⟩ := remainder_positive_coord hp
      exact mem_iUnion.2 ⟨a, Or.inr ha⟩
  obtain ⟨r, hr, hrcov⟩ := (isLindelof_univ_iff.2 hL).elim_countable_subcover U hU hcov
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable hr
  obtain ⟨c, hbc⟩ := exists_gt b
  obtain ⟨a, har, ha⟩ := mem_iUnion₂.1 (hrcov (mem_univ (cutPoint c)))
  rcases ha with h | h
  · exact (range_ray_eq ▸ h) rfl
  · change 0 < (ambient (cutPoint c)).2 a at h
    rw [cutPoint_coord, ite_eq_right (not_le.2 ((hb har).trans_lt hbc))] at h
    exact lt_irrefl _ h

private def radius (x : ℝ≥0) : ℝ := 1 / ((x : ℝ) + 1)

private theorem radius_pos (x : ℝ≥0) : 0 < radius x := by unfold radius; positivity

private theorem radius_le_one (x : ℝ≥0) : radius x ≤ 1 := by
  unfold radius
  have hx : (0 : ℝ) ≤ x := x.property
  exact (div_le_iff₀ (by positivity)).2 (by linarith)

private theorem radius_tendsto {ι : Type*} {a : ι → ℝ≥0} {l : Filter ι} (ha : Tendsto a l atTop) :
    Tendsto (radius ∘ a) l (𝓝 0) := by
  apply Metric.tendsto_nhds.2
  intro ε hε
  let r : ℝ≥0 := ⟨1 / ε, by positivity⟩
  filter_upwards [ha.eventually (eventually_ge_atTop r)] with x hx
  change 1 / ε ≤ (a x : ℝ) at hx
  have h₁ := (div_le_iff₀ hε).1 hx
  rw [Function.comp_apply, Real.dist_0_eq_abs, abs_of_pos (radius_pos (a x))]
  unfold radius
  exact (div_lt_iff₀ (by positivity)).2 (by linarith [mul_add ε (a x : ℝ) 1])

private theorem shrink_inside_ray (A : Set Space) (hA : IsClosed A) (hAr : A ⊆ range ray) :
    ∃ U : Set Space, IsOpen U ∧ A ⊆ U ∧ closure U ⊆ range ray := by
  classical
  let V := ⋃ a ∈ ray ⁻¹' A, Metric.ball a (radius a)
  let U := ray '' V
  have hVo : IsOpen V := isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ Metric.isOpen_ball
  refine ⟨U, ray_openEmbedding.isOpenMap _ hVo, ?_, ?_⟩
  · intro p hp
    obtain ⟨t, rfl⟩ := hAr hp
    exact ⟨t, mem_iUnion₂.2 ⟨t, hp, Metric.mem_ball_self (radius_pos t)⟩, rfl⟩
  · intro p hp
    by_contra hpW
    let l := 𝓝[U] p
    let : NeBot l := mem_closure_iff_nhdsWithin_neBot.1 hp
    let t := Function.invFun ray
    have hR (x : U) : ray (t x.val) = x.val := by
      obtain ⟨y, _, hy⟩ := x.property
      exact Function.invFun_eq ⟨y, hy⟩
    have hC (x : U) : ∃ a : ℝ≥0, ray a ∈ A ∧ dist (t x.val) a < radius a := by
      obtain ⟨y, hy, hyx⟩ := x.property
      have hty := ray_embedding.injective ((hR x).trans hyx.symm)
      obtain ⟨a, ha, hya⟩ := mem_iUnion₂.1 hy
      exact ⟨a, ha, hty.symm ▸ hya⟩
    let a (x : Space) : ℝ≥0 := if h : x ∈ U then (hC ⟨x, h⟩).choose else 0
    have hEv : ∀ᶠ x in l, ray (t x) = x ∧ ray (a x) ∈ A ∧ dist (t x) (a x) < radius (a x) := by
      filter_upwards [self_mem_nhdsWithin (s := U) (a := p)] with x hx
      exact ⟨hR ⟨x, hx⟩, by simpa only [a, dite_eq_left hx] using (hC ⟨x, hx⟩).choose_spec⟩
    have hgt : Tendsto (graph ∘ t) l (𝓝 (ambient p)) :=
      ((ambient_continuous.tendsto p).mono_left nhdsWithin_le_nhds).congr'
        (hEv.mono fun x hx ↦ congrArg ambient hx.1.symm)
    have ht : Tendsto t l atTop := by
      rw [← cocompact_eq_atTop, ← coclosedCompact_eq_cocompact,
        ← OnePoint.comap_coe_nhds_infty, tendsto_comap_iff]
      exact remainder_fst hpW ▸ ((continuous_fst.tendsto (ambient p)).comp hgt)
    have ha : Tendsto a l atTop := by
      refine tendsto_atTop.2 fun r ↦ ?_
      filter_upwards [hEv, ht.eventually (eventually_ge_atTop (r + 1))] with x hx hxt
      have hdist := hx.2.2.trans_le (radius_le_one (a x))
      rw [NNReal.dist_eq] at hdist
      have hlt := (abs_lt.1 hdist).2
      have hr : (r : ℝ) + 1 ≤ t x := hxt
      change (r : ℝ) ≤ a x
      linarith
    have hdist : Tendsto (fun x ↦ dist (t x) (a x)) l (𝓝 0) :=
      squeeze_zero' (.of_forall fun _ ↦ dist_nonneg) (hEv.mono fun _ hx ↦ hx.2.2.le)
        (radius_tendsto ha)
    have hcoord (b : OmegaOne) : Tendsto (fun x ↦ ramp b (a x)) l (𝓝 ((ambient p).2 b)) := by
      have hct : Tendsto (fun x ↦ ramp b (t x)) l (𝓝 ((ambient p).2 b)) :=
        (((continuous_apply b).comp continuous_snd).tendsto (ambient p)).comp hgt
      apply hct.congr_dist
      apply squeeze_zero (fun _ ↦ dist_nonneg) _ hdist
      intro x
      simpa only [NNReal.coe_one, one_mul] using (lipschitz_ramp b).dist_le_mul (t x) (a x)
    have hga : Tendsto (graph ∘ a) l (𝓝 (ambient p)) := by
      have hp' : ambient p = (∞, (ambient p).2) := Prod.ext (remainder_fst hpW) rfl
      rw [hp']
      exact (tail_tendsto.comp ha).prodMk_nhds (tendsto_pi_nhds.2 hcoord)
    have hra : Tendsto (ray ∘ a) l (𝓝 p) := ambient_embedding.isInducing.tendsto_nhds_iff.2 hga
    exact hpW (hAr (hA.mem_of_tendsto hra (hEv.mono fun _ hx ↦ hx.2.1)))

private theorem unbounded_remainder_step {A : Set Space}
    (h : ∀ a : OmegaOne, ∃ p ∈ A \ range ray, (ambient p).2 a ≠ 1) (a : OmegaOne) :
    ∃ (b : OmegaOne) (p : Space), a < b ∧ p ∈ A \ range ray ∧
      (ambient p).2 a ≠ 1 ∧ (ambient p).2 b = 1 := by
  obtain ⟨p, hp, hpa⟩ := h a
  obtain ⟨c, hc⟩ := remainder_positive_coord hp.2
  obtain ⟨b, hb⟩ := exists_gt (max a c)
  refine ⟨b, p, (le_max_left _ _).trans_lt hb, hp, hpa, ?_⟩
  exact (ordered_remainder_coords hp.2 ((le_max_right _ _).trans_lt hb)).resolve_left hc.ne'

private theorem bounded_remainder (A B : Set Space) (hA : IsClosed A) (hB : IsClosed B)
    (hd : Disjoint A B) :
    (∃ a : OmegaOne, ∀ p ∈ A \ range ray, (ambient p).2 a = 1) ∨
      ∃ b : OmegaOne, ∀ p ∈ B \ range ray, (ambient p).2 b = 1 := by
  classical
  by_contra! h
  obtain ⟨hA', hB'⟩ := h
  let D (n : ℕ) := if Even n then A else B
  have hstep (n : ℕ) (a : OmegaOne) :
      ∃ (b : OmegaOne) (p : Space), a < b ∧ p ∈ D n \ range ray ∧
        (ambient p).2 a ≠ 1 ∧ (ambient p).2 b = 1 := by
    by_cases hn : Even n
    · simpa only [D, ite_eq_left hn] using unbounded_remainder_step hA' a
    · simpa only [D, ite_eq_right hn] using unbounded_remainder_step hB' a
  choose next pt hnext hpt hlow hhigh using hstep
  let b : ℕ → OmegaOne := Nat.rec ⊥ fun n a ↦ next n a
  let q (n : ℕ) := pt n (b n)
  have hmono : StrictMono b := strictMono_nat_of_lt_succ fun n ↦ hnext n (b n)
  have hq (n : ℕ) : q n ∈ D n \ range ray := hpt n (b n)
  have hbdd : BddAbove (range b) := OmegaOne.bddAbove_of_countable (countable_range b)
  let γ := ⨆ n, b n
  have hbLt (n : ℕ) : b n < γ :=
    (hmono (Nat.lt_succ_self n)).trans_le (le_ciSup hbdd (n + 1))
  have ht : Tendsto q atTop (𝓝 (cutPoint γ)) := by
    apply ambient_embedding.isInducing.tendsto_nhds_iff.2
    change Tendsto (ambient ∘ q) atTop (𝓝 (∞, cut γ))
    have hf : Tendsto (fun n ↦ (ambient (q n)).1) atTop (𝓝 ∞) :=
      tendsto_const_nhds.congr fun n ↦ (remainder_fst (hq n).2).symm
    refine hf.prodMk_nhds (tendsto_pi_nhds.2 fun a ↦ tendsto_const_nhds.congr' ?_)
    by_cases ha : γ ≤ a
    · simp only [cut, ite_eq_left ha]
      refine .of_forall fun n ↦ ?_
      have hn : (ambient (q n)).2 (b (n + 1)) = 1 := hhigh n (b n)
      have hn0 : (ambient (q n)).2 (b (n + 1)) ≠ 0 := by rw [hn]; exact one_ne_zero
      exact ((ordered_remainder_coords (hq n).2 ((hbLt (n + 1)).trans_le ha)).resolve_left hn0).symm
    · obtain ⟨N, hN⟩ := (lt_ciSup_iff hbdd).1 (lt_of_not_ge ha)
      simp only [cut, ite_eq_right ha]
      filter_upwards [eventually_ge_atTop N] with n hn
      have hna := hN.trans_le (hmono.monotone hn)
      exact ((ordered_remainder_coords (hq n).2 hna).resolve_right (hlow n (b n))).symm
  have hAγ : cutPoint γ ∈ A :=
    hA.mem_of_tendsto (ht.comp (StrictMono.tendsto_atTop (φ := fun n : ℕ ↦ 2 * n)
      (fun a b h ↦ by change 2 * a < 2 * b; omega))) (.of_forall fun n ↦ by
        simpa only [Function.comp_apply, D, even_two_mul, ite_eq_left]
          using (hq (2 * n)).1)
  have hBγ : cutPoint γ ∈ B :=
    hB.mem_of_tendsto (ht.comp (StrictMono.tendsto_atTop (φ := fun n : ℕ ↦ 2 * n + 1)
      (fun a b h ↦ by change 2 * a + 1 < 2 * b + 1; omega))) (.of_forall fun n ↦ by
        simpa [D, Nat.not_even_two_mul_add_one] using (hq (2 * n + 1)).1)
  exact Set.disjoint_left.1 hd hAγ hBγ

private theorem exists_compact_closed_of_coord_eq_one (a : OmegaOne) :
    ∃ K : Set Space, IsClosed K ∧ IsCompact K ∧ {p | (ambient p).2 a = 1} ⊆ interior K := by
  let T : Set Ambient := {p | (1 / 2 : ℝ) ≤ ((p.2 a : unitInterval) : ℝ)}
  have hcont : Continuous (fun p : Ambient ↦ ((p.2 a : unitInterval) : ℝ)) :=
    continuous_subtypeVal.comp ((continuous_apply a).comp continuous_snd)
  have hT : IsClosed T := isClosed_le continuous_const hcont
  let K := ambient ⁻¹' T
  refine ⟨K, hT.preimage ambient_continuous, ?_, ?_⟩
  · apply ambient_embedding.isInducing.isCompact_iff.2
    have he : ambient '' K = closure (range graph) ∩ T := by
      ext p
      constructor
      · rintro ⟨x, hx, rfl⟩
        exact ⟨x.val.property, hx⟩
      · rintro ⟨hp, hpT⟩
        have hn : p ≠ omitted := by
          rintro rfl
          change (1 / 2 : ℝ) ≤ (0 : unitInterval).val at hpT
          norm_num at hpT
        exact ⟨⟨⟨p, hp⟩, hn⟩, hpT, rfl⟩
    rw [he]
    exact (isClosed_closure.inter hT).isCompact
  · let U : Set Space := {p | (1 / 2 : ℝ) < (((ambient p).2 a : unitInterval) : ℝ)}
    have hU : IsOpen U := isOpen_lt continuous_const (hcont.comp ambient_continuous)
    have hUK : U ⊆ K := fun p hp ↦
      show (1 / 2 : ℝ) ≤ (((ambient p).2 a : unitInterval) : ℝ) from
        le_of_lt (show (1 / 2 : ℝ) < (((ambient p).2 a : unitInterval) : ℝ) from hp)
    apply (hU.subset_interior_iff.2 hUK).trans'
    intro p hp
    change (ambient p).2 a = 1 at hp
    change (1 / 2 : ℝ) < (((ambient p).2 a : unitInterval) : ℝ)
    rw [hp]
    norm_num

/-- The punctured compactification is normal. -/
theorem normalSpace : NormalSpace Space := by
  let : NormalSpace (range ray) := ray_embedding.toHomeomorph.normalSpace
  apply normalSpace_of_open_core open_range_ray shrink_inside_ray
  intro A B hA hB hd
  rcases bounded_remainder A B hA hB hd with ⟨a, ha⟩ | ⟨b, hb⟩
  · obtain ⟨K, hK, hKc, hKi⟩ := exists_compact_closed_of_coord_eq_one a
    exact ⟨K, hK, hKc, Or.inl fun p hp ↦ hKi (ha p hp)⟩
  · obtain ⟨K, hK, hKc, hKi⟩ := exists_compact_closed_of_coord_eq_one b
    exact ⟨K, hK, hKc, Or.inr fun p hp ↦ hKi (hb p hp)⟩

end TopologyByExample.RayCompactification
