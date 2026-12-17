/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Spaces.OpcRationals
public import TopologyByExample.Spaces.RealsCocountablePoint
public import TopologyByExample.Spaces.SparseTwin005
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import Mathlib.Tactic.TypeStar

/-!
# Fixed points on long orders, one-point extensions and cubes

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

variable {X : Type*}

/-- A self-map of a connected sequentially compact ordered space has a fixed point. -/
theorem fixedPoint_of_order [LinearOrder X] [TopologicalSpace X] [OrderClosedTopology X]
    [Nonempty X] [PreconnectedSpace X] [SeqCompactSpace X] : FixedPointProperty X := by
  refine ⟨fun f hf ↦ ?_⟩
  obtain ⟨x⟩ := ‹Nonempty X›
  by_contra! hn
  have hc : IsClopen {y | y < f y} := by
    refine ⟨?_, isOpen_lt continuous_id hf⟩
    convert isClosed_le continuous_id hf using 1
    exact Set.ext fun y ↦ (lt_iff_le_not_ge (a := y) (b := f y)).trans
      ⟨And.left, fun h ↦ ⟨h, fun h' ↦ hn _ (le_antisymm h' h)⟩⟩
  let u : ℕ → X := fun n ↦ f^[n] x
  obtain ⟨y, φ, hφ, ht⟩ := SeqCompactSpace.tendsto_subseq u
  have ht' : Tendsto (u ∘ (fun n ↦ φ n + 1)) atTop (𝓝 (f y)) := by
    simpa only [Function.comp_def, u, Function.iterate_succ_apply'] using
      (hf.tendsto y).comp ht
  have ht'' := ht.comp (tendsto_add_atTop_nat 1)
  have hh (n : ℕ) : φ n + 1 ≤ φ (n + 1) := hφ (Nat.lt_succ_self n)
  rcases isClopen_iff.mp hc with h | h
  · have hanti : Antitone u := antitone_nat_of_succ_le fun n ↦ by
      change f^[n + 1] x ≤ _
      rw [Function.iterate_succ_apply']
      exact le_of_not_gt fun h' ↦ (show u n ∉ {a | a < f a} by rw [h]; simp) h'
    exact hn y (le_antisymm (le_of_tendsto_of_tendsto' ht' ht fun _ ↦ hanti (Nat.le_succ _))
      (le_of_tendsto_of_tendsto' ht'' ht' fun n ↦ hanti (hh n)))
  · have hmono : Monotone u := monotone_nat_of_le_succ fun n ↦ by
      change _ ≤ f^[n + 1] x
      rw [Function.iterate_succ_apply']
      exact (show u n < f (u n) from (show u n ∈ {a | a < f a} by rw [h]; trivial)).le
    exact hn y (le_antisymm (le_of_tendsto_of_tendsto' ht' ht'' fun n ↦ hmono (hh n))
      (le_of_tendsto_of_tendsto' ht ht' fun _ ↦ hmono (Nat.le_succ _)))

/-- A sequentially compact connected linearly orderable space with at least two points
has the fixed-point property. -/
theorem fixedPoint_of_linearlyOrderable [TopologicalSpace X] [PreconnectedSpace X]
    [SeqCompactSpace X] (hne : ¬Subsingleton X)
    (h : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) : FixedPointProperty X := by
  have : Nontrivial X := not_subsingleton_iff_nontrivial.mp hne
  obtain ⟨o, ho⟩ := h
  exact fixedPoint_of_order

/-- Every continuous self-map of the long ray has a fixed point. -/
theorem LongRay.fixedPointProperty : FixedPointProperty LongRay := fixedPoint_of_order

/-- Every continuous self-map of the long line has a fixed point. -/
theorem LongLine.fixedPointProperty : FixedPointProperty LongLine := by
  have : Nonempty LongLine := ⟨default⟩
  exact fixedPoint_of_order

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

private theorem constant_of_dense [T1Space Y] [T2Space Z] {e : Z → Y}
    (he : IsOpenEmbedding e) {q : Y} (hq : ∀ y, y ≠ q → y ∈ range e)
    {p : X} (hp : ∀ s ∈ 𝓝 p, Dense s) {f : X → Y} (hf : Continuous f)
    (hne : f p ≠ q) (x : X) : f x = f p := by
  have h (y : X) (hy : f y ≠ q) : f y = f p := by
    obtain ⟨a, ha⟩ := hq _ hy
    obtain ⟨b, hb⟩ := hq _ hne
    by_contra hne'
    obtain ⟨U, V, hu, hv, haU, hbV, hd⟩ := t2_separation
      (show a ≠ b from fun h ↦ hne' (ha.symm.trans ((congrArg e h).trans hb)))
    obtain ⟨w, ⟨u, hu', hu''⟩, v, hv', hv''⟩ :=
      (hp _ (((he.isOpenMap _ hv).preimage hf).mem_nhds
        (show p ∈ f ⁻¹' (e '' V) from ⟨b, hbV, hb⟩))).inter_open_nonempty _
        ((he.isOpenMap _ hu).preimage hf) ⟨y, a, haU, ha⟩
    exact Set.disjoint_left.mp hd hu' (he.injective (hv''.trans hu''.symm) ▸ hv')
  by_cases hx : f x ≠ q
  · exact h x hx
  obtain ⟨y, hy, hn⟩ := (hp _ ((isClosed_singleton.isOpen_compl.preimage hf).mem_nhds
    (show p ∈ f ⁻¹' {q}ᶜ from hne))).inter_open_nonempty _
    (isClosed_singleton.isOpen_compl.preimage hf) ⟨x, show f x ≠ f p by grind⟩
  exact absurd (h y hn) hy

open _root_.OnePoint

/-- Moving the point at infinity forces the map to be constant. -/
theorem OpcRationals.fixedPointProperty : FixedPointProperty (OnePoint ℚ) := by
  refine ⟨fun f hf ↦ ?_⟩
  by_cases h : f ∞ = ∞
  · exact ⟨∞, h⟩
  exact ⟨_, constant_of_dense OnePoint.isOpenEmbedding_coe
    (fun _ ↦ OnePoint.ne_infty_iff_exists.mp) (fun _ ↦ dense_of_mem_nhds_infty) hf h (f ∞)⟩

/-- Every self-map of the square has a fixed point. -/
theorem OpcRationals.fixedPointProperty_square :
    FixedPointProperty (OnePoint ℚ × OnePoint ℚ) := by
  refine ⟨fun f hf ↦ ?_⟩
  let p : OnePoint ℚ × OnePoint ℚ := (∞, ∞)
  have hd : ∀ s ∈ 𝓝 p, Dense s := by
    intro s hs
    obtain ⟨u, hu, v, hv, hsub⟩ := mem_nhds_prod_iff.mp hs
    exact ((dense_of_mem_nhds_infty hu).prod (dense_of_mem_nhds_infty hv)).mono hsub
  by_cases h : (f p).1 = ∞
  · by_cases h' : (f p).2 = ∞
    · exact ⟨p, Prod.ext h h'⟩
    obtain ⟨x, hx⟩ := fixedPointProperty.out (fun x ↦ (f (x, (f p).2)).1)
      (hf.comp (continuous_id.prodMk continuous_const)).fst
    exact ⟨(x, (f p).2), Prod.ext hx (constant_of_dense OnePoint.isOpenEmbedding_coe
      (fun _ ↦ OnePoint.ne_infty_iff_exists.mp) hd hf.snd h' _)⟩
  obtain ⟨x, hx⟩ := fixedPointProperty.out (fun x ↦ (f ((f p).1, x)).2)
    (hf.comp (continuous_const.prodMk continuous_id)).snd
  exact ⟨((f p).1, x), Prod.ext (constant_of_dense OnePoint.isOpenEmbedding_coe
    (fun _ ↦ OnePoint.ne_infty_iff_exists.mp) hd hf.fst h _) hx⟩

/-- The cocountable point either stays fixed or has a constant image map. -/
theorem RealsCocountablePoint.fixedPointProperty : FixedPointProperty RealsCocountablePoint := by
  refine ⟨fun f hf ↦ ?_⟩
  by_cases h : f infty = infty
  · exact ⟨infty, h⟩
  exact ⟨_, constant_of_dense isOpenEmbedding_ofReal
    (fun y hy ↦ by rcases eq_infty_or_exists y with he | ⟨x, hx⟩
                   · contradiction
                   · exact ⟨x, hx.symm⟩) (fun _ ↦ dense_of_mem_nhds_infty) hf h (f infty)⟩

/-- Finite coordinate projections have fixed points by Brouwer.
Compactness gives a simultaneous solution. -/
theorem fixedPoint_cube (ι : Type*) : FixedPointProperty (ι → unitInterval) := by
  classical
  refine ⟨fun f hf ↦ ?_⟩
  have hfin (s : Finset ι) : ∃ x : ι → unitInterval, ∀ i ∈ s, f x i = x i := by
    let e := Fintype.equivFin s
    let pad : (Fin (Fintype.card s) → unitInterval) → ι → unitInterval :=
      fun x i ↦ if h : i ∈ s then x (e ⟨i, h⟩) else 0
    have hp : Continuous pad := by
      refine continuous_pi fun i ↦ ?_
      by_cases h : i ∈ s
      · simpa only [pad, dite_eq_left h] using
          continuous_apply (A := fun _ ↦ unitInterval) (e ⟨i, h⟩)
      · simp only [pad, dite_eq_right h]
        exact continuous_const
    obtain ⟨y, hy⟩ := (PolishSpaces.fixedPointProperty_fin_unitInterval (Fintype.card s)).out
      (fun x j ↦ f (pad x) (e.symm j).val)
      (continuous_pi fun j ↦ (continuous_apply _).comp (hf.comp hp))
    refine ⟨pad y, fun i hi ↦ ?_⟩
    simpa only [e.symm_apply_apply, pad, dite_eq_left hi] using congrFun hy (e ⟨i, hi⟩)
  choose x hx using hfin
  obtain ⟨z, hz⟩ := exists_clusterPt_of_compactSpace (Filter.map x atTop)
  refine ⟨z, funext fun i ↦ ?_⟩
  have hc : IsClosed {y | f y i = y i} := isClosed_eq ((continuous_apply i).comp hf)
    (continuous_apply i)
  have he : ∀ᶠ s in atTop, x s ∈ {y | f y i = y i} :=
    (eventually_ge_atTop {i}).mono fun s hs ↦ hx s i (hs (Finset.mem_singleton_self _))
  have hm : z ∈ closure {y | f y i = y i} :=
    mem_closure_iff_clusterPt.mpr (hz.mono (le_principal_iff.mpr he))
  rwa [hc.closure_eq] at hm

/-- The continuum cube has the fixed-point property. -/
theorem ContinuumCube.fixedPointProperty : FixedPointProperty ContinuumCube := fixedPoint_cube _

namespace OverlappingInterval

private def radius (x : OverlappingInterval) : unitInterval :=
  ⟨|toReal x|, abs_nonneg _, abs_le.mpr (toReal_mem x)⟩

private theorem radius_mono {x y : OverlappingInterval} (h : x ⤳ y) :
    radius x ≤ radius y := by
  change |toReal x| ≤ |toReal y|
  by_contra! hn
  have hp := (abs_nonneg _).trans_lt hn
  have hu := (isOpen_lt hp).inter (isOpen_gt (neg_neg_of_pos hp))
  have hm := specializes_iff_forall_open.mp h _ hu
    (show toReal y < |toReal x| ∧ -|toReal x| < toReal y from
      ⟨(abs_lt.mp hn).2, (abs_lt.mp hn).1⟩)
  exact lt_irrefl |toReal x| (abs_lt.mpr ⟨hm.2, hm.1⟩)

private theorem scale_mono (e : OverlappingInterval) {s t : unitInterval} (h : s ≤ t) :
    scale s e ⤳ scale t e := by
  by_cases ht : (t : ℝ) = 0
  · have he : s = t := le_antisymm h (show (t : ℝ) ≤ s from ht ▸ s.property.1)
    rw [he]
  let u : unitInterval := ⟨s / (t : ℝ), div_nonneg s.property.1 t.property.1,
    div_le_one_of_le₀ h t.property.1⟩
  have he : scale u (scale t e) = scale s e := by
    apply toReal_injective
    simp only [toReal_scale, u, ← mul_assoc, div_mul_cancel₀ _ ht]
  rw [← he]
  exact specializes_iff_forall_open.mpr fun _ hu hx ↦ scale_mem hu hx u

/-- If zero moves, all images lie in the same branch and the radius map is monotone. -/
theorem fixedPointProperty : FixedPointProperty OverlappingInterval := by
  refine ⟨fun f hf ↦ ?_⟩
  have hs (x) : f zero ⤳ f x :=
    Specializes.map (specializes_iff_forall_open.mpr fun _ hu hx ↦
      zero_mem_of_isOpen hu ⟨x, hx⟩) hf
  suffices f zero = zero ∨ ∃ e, ∀ x, scale (radius (f x)) e = f x by
    rcases this with h | ⟨e, he⟩
    · exact ⟨zero, h⟩
    let g : unitInterval →o unitInterval :=
      ⟨fun t ↦ radius (f (scale t e)), fun _ _ h ↦ radius_mono ((scale_mono e h).map hf)⟩
    exact ⟨scale g.lfp e, (he _).symm.trans (congrArg (fun t ↦ scale t e) g.map_lfp)⟩
  rcases lt_trichotomy (toReal (f zero)) 0 with h | h | h
  · refine .inr ⟨negOne, fun x ↦ toReal_injective ?_⟩
    have hn : toReal (f x) ≤ toReal (f zero) := le_of_not_gt fun h' ↦
      lt_irrefl (toReal (f zero)) (specializes_iff_forall_open.mp (hs x) _ (isOpen_gt h) h')
    change |toReal (f x)| * (-1) = _
    rw [abs_of_neg (hn.trans_lt h)]
    ring
  · exact .inl (toReal_injective h)
  · refine .inr ⟨one, fun x ↦ toReal_injective ?_⟩
    have hn : toReal (f zero) ≤ toReal (f x) := le_of_not_gt fun h' ↦
      lt_irrefl (toReal (f zero)) (specializes_iff_forall_open.mp (hs x) _ (isOpen_lt h) h')
    change |toReal (f x)| * 1 = _
    rw [abs_of_pos (h.trans_le hn), mul_one]

end OverlappingInterval

namespace UltrafilterTopology

private theorem exists_coloring {A : Type*} {f : A → A} (hf : ∀ x, f x ≠ x) :
    ∃ c : A → Bool × Bool, ∀ x, c (f x) ≠ c x := by
  classical
  have hfin (s : Finset A) : ∃ c : A → Bool × Bool, ∀ x ∈ s, c (f x) ≠ c x := by
    induction s using Finset.strongInductionOn with
    | _ s ih =>
    rcases s.eq_empty_or_nonempty with h | h
    · exact ⟨fun _ ↦ (false, false), by simp [h]⟩
    have hex : ∃ x ∈ s, ∃ y, ∀ z ∈ s, f z = x → z = y := by
      by_cases hs : s ⊆ s.image f
      · have hi := Finset.card_image_iff.mp
          (le_antisymm Finset.card_image_le (Finset.card_le_card hs))
        obtain ⟨x, hx⟩ := h
        obtain ⟨y, hy, hxy⟩ := Finset.mem_image.mp (hs hx)
        exact ⟨x, hx, y, fun z hz he ↦ hi hz hy (he.trans hxy.symm)⟩
      obtain ⟨x, hx, hn⟩ := Finset.not_subset.mp hs
      exact ⟨x, hx, x, fun z hz he ↦ (hn (Finset.mem_image.mpr ⟨z, hz, he⟩)).elim⟩
    obtain ⟨x, hx, y, hy⟩ := hex
    obtain ⟨c, hc⟩ := ih _ (Finset.erase_ssubset hx)
    refine ⟨fun z ↦ if z = x then (!(c (f x)).1, !(c y).2) else c z, fun z hz ↦ ?_⟩
    by_cases hzx : z = x
    · subst z
      simp only [ite_eq_left, hf x, ne_eq]
      intro he
      simpa using congrArg Prod.fst he
    by_cases hfx : f z = x
    · simp only [ite_eq_left hfx, ite_eq_right hzx, ne_eq]
      intro he
      simpa [hy z hz hfx] using congrArg Prod.snd he
    simpa only [ite_eq_right hzx, ite_eq_right hfx] using hc z (Finset.mem_erase.mpr ⟨hzx, hz⟩)
  choose c hc using hfin
  obtain ⟨z, hz⟩ := exists_clusterPt_of_compactSpace (Filter.map c atTop)
  refine ⟨z, fun x ↦ ?_⟩
  have hu : IsClosed {y : A → Bool × Bool | y (f x) ≠ y x} :=
    (isClosed_discrete {p : (Bool × Bool) × (Bool × Bool) | p.1 ≠ p.2}).preimage
      (f := fun y : A → Bool × Bool ↦ (y (f x), y x))
      ((continuous_apply (f x)).prodMk (continuous_apply x))
  have he : ∀ᶠ s in atTop, c s ∈ {y | y (f x) ≠ y x} :=
    (eventually_ge_atTop {x}).mono fun s hs ↦ hc s x (hs (Finset.mem_singleton_self _))
  have hm : z ∈ closure {y | y (f x) ≠ y x} :=
    mem_closure_iff_clusterPt.mpr (hz.mono (le_principal_iff.mpr he))
  rwa [hu.closure_eq] at hm

/-- A fixed-point-free map has a finite coloring separating it from the identity.
One color class is large, and continuity forces a fixed point. -/
theorem fixedPointProperty {F : Ultrafilter ℕ} : FixedPointProperty (UltrafilterTopology F) := by
  refine ⟨fun f hf ↦ ?_⟩
  by_contra! h
  obtain ⟨c, hc⟩ := exists_coloring h
  obtain ⟨i, hi⟩ := (Ultrafilter.eventually_exists_iff (f := filter F)
    (P := fun i x ↦ c x = i)).mp (Eventually.of_forall fun x ↦ ⟨c x, rfl⟩)
  let U := {x | c x = i}
  have hu : U ∈ filter F := hi
  have hmiss (x) : f x ∉ U := by
    intro hx
    have hv := mem_filter_of_isOpen ((isOpen_iff.mpr (.inl hu)).preimage hf) ⟨x, hx⟩
    obtain ⟨y, hy, hy'⟩ := Filter.nonempty_of_mem (inter_mem hu hv)
    exact hc y (Eq.trans hy' (Eq.symm hy))
  have hb (x) : f ⁻¹' insert (f x) U ∈ filter F :=
    mem_filter_of_isOpen ((isOpen_iff.mpr
      (.inl (mem_of_superset hu (subset_insert _ _)))).preimage hf)
      ⟨x, mem_insert _ _⟩
  obtain ⟨x⟩ := (Filter.nonempty_of_mem hu).to_subtype
  obtain ⟨y, hy, hy'⟩ := Filter.nonempty_of_mem (inter_mem (hb x) (hb (f x)))
  exact h _ (((mem_insert_iff.mp hy').resolve_right (hmiss _)).symm.trans
    ((mem_insert_iff.mp hy).resolve_right (hmiss _)))

end UltrafilterTopology

end TopologyByExample
