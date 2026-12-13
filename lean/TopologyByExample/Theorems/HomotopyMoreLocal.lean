/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomotopyMoreLong
public import TopologyByExample.Theorems.PolishSpacesAtlasV3
public import TopologyByExample.Spaces.AlexandroffPlank
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.RealsCocountablePoint
public import TopologyByExample.Spaces.NestedRectangles
public import TopologyByExample.Spaces.Brooms
public import TopologyByExample.Spaces.CocountableReals
public import TopologyByExample.Spaces.SimpleProducts
import all TopologyByExample.Theorems.PolishSpacesAtlasV3
import all TopologyByExample.Theorems.LocalHomotopy
import Mathlib.Topology.Subpath
/-!
# Semilocal simple connectedness and the Warsaw circle

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology Set Filter TopologicalSpace Function
open scoped unitInterval

namespace TopologyByExample.HomotopyMore

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

attribute [local instance] UnitInterval.pathConnectedSpace

private theorem scalar {x : X} (p : Path x x) {f : range p → ℝ}
    (hc : Continuous f) (hi : Injective f) : p.Homotopic (.refl x) := by
  have : CompactSpace (range p) := isCompact_iff_compactSpace.mp (isCompact_range p.continuous)
  have : PathConnectedSpace (range p) := isPathConnected_iff_pathConnectedSpace.mp
    (isPathConnected_range p.continuous)
  have h := (hc.isClosedEmbedding hi).isEmbedding.toHomeomorph
  exact inside (s := range p) p (h.contractibleSpace_iff.mpr
    ((isPreconnected_range hc).convex.contractibleSpace (range_nonempty _))) mem_range_self

private theorem project {x : X} (p : Path x x) {f : X → ℝ}
    (hc : Continuous f) (hi : ∀ s t, f (p s) = f (p t) → p s = p t) :
    p.Homotopic (.refl x) := by
  apply scalar p (hc.comp continuous_subtypeVal)
  rintro ⟨_, ⟨s, rfl⟩⟩ ⟨_, ⟨t, rfl⟩⟩ he
  exact Subtype.ext (hi s t he)

private theorem joinedAt {x : X} (p : Path x x) (t : I) : Joined x (p t) := by
  simpa only [p.source] using (PathConnectedSpace.joined (0 : I) t).map p.continuous

private theorem constant {x : X} (p : Path x x) (h : ∀ t, p t = x) :
    p.Homotopic (.refl x) := by
  have he : p = .refl x := Path.ext (funext h)
  rw [he]

open LocalHomotopy

/-- The compact first projection of a loop is finite and connected. -/
theorem cocountable : SemiSimple (CocountableTopology ℝ × WithTopology Bool ⊤) := by
  intro x
  refine ⟨univ, univ_mem, fun p _ ↦ ?_⟩
  let S : Set (CocountableTopology ℝ × WithTopology Bool ⊤) := {x.1} ×ˢ univ
  have ht := CocountableTopology.isCompact_iff_finite.mp (isCompact_range p.continuous.fst)
  have he : ∀ t, (p t).1 = x.1 := by
    let T := {t : I | (p t).1 = x.1}
    have hc : IsClopen T := by
      refine ⟨isClosed_singleton.preimage p.continuous.fst, isClosed_compl_iff.mp ?_⟩
      have h : Tᶜ = (fun t ↦ (p t).1) ⁻¹' (range (fun t ↦ (p t).1) \ {x.1}) :=
        Set.ext fun t ↦ ⟨fun h ↦ ⟨mem_range_self t, h⟩, fun h ↦ h.2⟩
      rw [h]
      exact (ht.sdiff (t := {x.1})).isClosed.preimage p.continuous.fst
    exact fun t ↦ (show t ∈ T from (hc.eq_univ ⟨0, by simp [T]⟩).symm ▸ mem_univ t)
  have hh : HasFocalPoint S := by
    refine ⟨⟨⟨x, rfl, mem_univ _⟩, fun y ↦ IsInducing.subtypeVal.specializes_iff.mp ?_⟩⟩
    have hu : y.val.1 = x.1 := y.property.1
    have hi : IndiscreteTopology (WithTopology Bool ⊤) := inferInstance
    exact (show y.val.1 ⤳ x.1 by rw [hu]).prod
      (show y.val.2 ⤳ x.2 from specializes_iff_forall_open.mpr (by
        intro U ho hx
        rcases (IndiscreteTopology.isOpen_iff _).mp ho with rfl | rfl
        · exact hx.elim
        exact mem_univ _))
  refine inside (s := S) p HasFocalPoint.contractible fun t ↦ ⟨?_, mem_univ _⟩
  exact he t

/-- A closed upper ray in a single sheet is a contractible neighbourhood. -/
theorem rightProduct : SemiSimple (WithUpper ℝ × WithDiscreteTopology ℝ) := by
  intro x
  obtain ⟨a, ha⟩ : ∃ a : WithUpper ℝ, a < x.1 := exists_lt (show ℝ from x.1)
  let S := Ici a ×ˢ ({x.2} : Set (WithDiscreteTopology ℝ))
  have h : HasFocalPoint S := by
    refine ⟨⟨⟨(a,x.2), self_mem_Ici, rfl⟩, fun y ↦ IsInducing.subtypeVal.specializes_iff.mp ?_⟩⟩
    exact (IsUpper.specializes_iff.mpr (show a ≤ y.val.1 from y.property.1)).prod
      (show y.val.2 ⤳ x.2 by rw [show y.val.2 = x.2 from y.property.2])
  refine ⟨S, ?_, fun p hp ↦ inside (s := S) p HasFocalPoint.contractible hp⟩
  exact prod_mem_nhds (mem_of_superset (isOpen_Ioi.mem_nhds ha) Ioi_subset_Ici_self)
    ((isOpen_discrete _).mem_nhds rfl)

open AlexandroffPlank in
/-- A loop stays over one ordinal, where its second coordinate separates points. -/
theorem plank : SemiSimple AlexandroffPlank := by
  intro x
  refine ⟨univ, univ_mem, fun p _ ↦ ?_⟩
  have := totallyDisconnectedSpace_onePoint
  have h := isTotallyDisconnected_of_totallyDisconnectedSpace _
    _ (Subset.refl _) (isPreconnected_range (continuous_toP.comp p.continuous).fst)
  apply project p (continuous_subtypeVal.comp continuous_toP.snd)
  intro s t he
  exact (show Injective toP from fun _ _ h ↦ h) (Prod.ext
    (h (mem_range_self s) (mem_range_self t)) (Subtype.ext he))

open RealsCocountablePoint in
/-- The added point is separated from the open real subspace by paths. -/
theorem added : SemiSimple RealsCocountablePoint := by
  intro x
  refine ⟨univ, univ_mem, fun p _ ↦ ?_⟩
  rcases eq_infty_or_exists x with rfl | ⟨r, rfl⟩
  · apply constant p
    intro t
    rcases eq_infty_or_exists (p t) with h | ⟨r, h⟩
    · exact h
    exact (infty_notMem_range (Joined.mem_of_isOpen_of_isSeqClosed isOpen_range_ofReal
      isSeqClosed_range_ofReal (joinedAt p t).symm ⟨r,h.symm⟩)).elim
  · exact inside (s := range ofReal) p
      (isOpenEmbedding_ofReal.isEmbedding.toHomeomorph.contractibleSpace_iff.mp inferInstance)
      fun t ↦ Joined.mem_of_isOpen_of_isSeqClosed isOpen_range_ofReal isSeqClosed_range_ofReal
        (joinedAt p t) (mem_range_self r)

open SineCurves in
private theorem sineLoop {S : Set (ℝ × ℝ)} {x : S} (p : Path x x)
    (hz : ∀ y ∈ S, 0 ≤ y.1) (hg : ∀ y ∈ S, 0 < y.1 → y ∈ SineCurves.graph)
    (hj : ∀ y : S, Joined x y → (x.val.1 = 0 ↔ y.val.1 = 0)) :
    p.Homotopic (.refl x) := by
  by_cases h : x.val.1 = 0
  · apply project p continuous_subtypeVal.snd
    intro s t he
    exact Subtype.ext (Prod.ext (((hj _ (joinedAt p s)).mp h).trans
      ((hj _ (joinedAt p t)).mp h).symm) he)
  have he (t) := (of_mem_graph (hg _ (p t).property (lt_of_le_of_ne
    (hz _ (p t).property) (fun e ↦ h ((hj _ (joinedAt p t)).mpr e.symm))))).2
  apply project p continuous_subtypeVal.fst
  intro s t hx
  change (p s).val.1 = (p t).val.1 at hx
  exact Subtype.ext (Prod.ext hx (by rw [he, he, hx]))

open TopologistsSineCurve in
/-- A loop lies in the graph or at the origin. -/
theorem sine : SemiSimple TopologistsSineCurve := fun x ↦ ⟨univ, univ_mem,
  fun p _ ↦ sineLoop p (fun _ ↦ fst_nonneg) (fun _ ↦ mem_graph_of_pos)
    (fun y ↦ (joined_iff x y).mp)⟩

open ClosedTopologistsSineCurve in
/-- A loop lies in the graph or on the limit segment. -/
theorem closedSine : SemiSimple ClosedTopologistsSineCurve := fun x ↦ ⟨univ, univ_mem,
  fun p _ ↦ sineLoop p (fun _ ↦ fst_nonneg) (fun _ ↦ mem_graph_of_pos)
    (fun y ↦ (joined_iff x y).mp)⟩

open AlexandroffDuplicate in
/-- The isolated outer points cannot occur in a loop on the inner circle. -/
theorem concentric : SemiSimple ConcentricCircles := by
  intro x
  induction x using AlexandroffDuplicate.induction with
  | outer z =>
    exact ⟨_, (isOpen_singleton_outer z).mem_nhds rfl, fun p hp ↦ constant p hp⟩
  | inner z =>
    obtain ⟨e⟩ := Circle.nonempty_onePoint_real_homeomorph
    let g : ℝ → Circle := ((Homeomorph.mulLeft (z / e (0 : ℝ))) ∘ e) ∘ OnePoint.some
    have hg : IsOpenEmbedding g := ((Homeomorph.mulLeft _).isOpenEmbedding.comp
      e.isOpenEmbedding).comp OnePoint.isOpenEmbedding_coe
    have hi : IsEmbedding (inner : Circle → ConcentricCircles) :=
      IsEmbedding.of_comp continuous_inner AlexandroffDuplicate.continuous_fst IsEmbedding.id
    have hz : z ∈ range g := ⟨0, by simp [g]⟩
    refine ⟨_, (isOpen_fst_preimage hg.isOpen_range).mem_nhds (show fst (inner z) ∈ _ from hz),
      fun p hp ↦ inside (s := range (inner ∘ g)) p
        ((hi.comp hg.isEmbedding).toHomeomorph.contractibleSpace_iff.mp inferInstance)
        (fun t ↦ ?_)⟩
    have ht := hp t
    change fst (p t) ∈ range g at ht
    obtain ⟨r, hr⟩ := ht
    refine ⟨r, ?_⟩
    simp only [comp_apply, hr]
    generalize he : p t = q
    induction q using AlexandroffDuplicate.induction with
    | inner => rfl
    | outer w =>
      have hc := ((isClopen_singleton_outer w).preimage p.continuous).eq_univ ⟨t, he⟩
      have h : p 0 = outer w := (show 0 ∈ p ⁻¹' {outer w} from hc.symm ▸ mem_univ _)
      exact (inner_ne_outer _ _ (p.source.symm.trans h)).elim

open Broom in
/-- Near the origin use the star of bristles. Elsewhere the slope of
a path stays constant. -/
theorem broom : SemiSimple InfiniteBroom := by
  intro x
  by_cases h : x.val.1 < 1/2
  · have hs : StarConvex ℝ (0 : ℝ × ℝ) bristles := by
      intro y hy a b ha hb hab
      obtain ⟨n, ⟨h1,h2⟩, h3⟩ := mem_bristles.mp hy
      rw [smul_zero, zero_add]
      exact mem_bristles.mpr ⟨n, ⟨mul_nonneg hb h1, (mul_le_of_le_one_right hb h2).trans
        (by linarith)⟩, by simp [h3, mul_assoc]⟩
    let S := (Subtype.val : InfiniteBroom → ℝ × ℝ) ⁻¹' bristles
    have he : Subtype.val '' S = bristles := by
      exact Subset.antisymm (image_preimage_subset _ _) fun y hy ↦
        ⟨⟨y, .inl hy⟩, hy, rfl⟩
    have hc : ContractibleSpace S :=
      (IsEmbedding.subtypeVal.homeomorphImage S).contractibleSpace_iff.mpr
        (he.symm ▸ hs.contractibleSpace ⟨_, zero_mem_bristles⟩)
    refine ⟨S, mem_of_superset ((isOpen_lt (continuous_subtypeVal.fst)
      continuous_const).mem_nhds h) ?_, fun p hp ↦ inside p hc hp⟩
    intro y hy
    exact y.property.resolve_right fun h' ↦ (show y.val.1 < 1/2 from hy).not_ge h'.1.1.le
  · refine ⟨_, (isOpen_lt continuous_const continuous_subtypeVal.fst).mem_nhds
      (show 0 < x.val.1 by linarith), fun p hp ↦ ?_⟩
    have ho (t) : 0 < (p t).val.1 := hp t
    let s (t) := (p t).val.2 / (p t).val.1
    have hs : Continuous s := (continuous_subtypeVal.comp p.continuous).snd.div
      (continuous_subtypeVal.comp p.continuous).fst (fun t ↦ (ho t).ne')
    have ht : (range s).Countable := by
      refine ((countable_range (fun n : ℕ ↦ 1 / ((n : ℝ) + 1))).insert 0).mono ?_
      rintro _ ⟨t, rfl⟩
      rcases (p t).property with h | h
      · obtain ⟨n, _, he⟩ := mem_bristles.mp h
        exact .inr ⟨n, by simp [s, he, (ho t).ne']⟩
      exact .inl (by simp [s, show (p t).val.2 = 0 from h.2])
    have he := ht.isTotallyDisconnected _ (Subset.refl _) (isPreconnected_range hs)
    apply project p continuous_subtypeVal.fst
    intro a b h
    change (p a).val.1 = (p b).val.1 at h
    have hz := he (mem_range_self a) (mem_range_self b)
    unfold s at hz
    rw [h] at hz
    exact Subtype.ext (Prod.ext h ((div_left_inj₀ (ho b).ne').mp hz))

open NestedRectangles

private noncomputable def level (p : NestedRectangles) : ℝ :=
  max |p.val.1| (|p.val.2| / (|p.val.2| + 1))

private theorem cont_level : Continuous level :=
  continuous_subtypeVal.fst.abs.max (continuous_subtypeVal.snd.abs.div
    (continuous_subtypeVal.snd.abs.add continuous_const) fun _ ↦ by positivity)

private theorem levels (p : NestedRectangles) : level p ∈ widths := by
  have hp := (Set.ext_iff.mp nestedRectangles_eq p.val).mp p.property
  simp only [mem_union, mem_ofPred_eq] at hp
  rcases hp with ⟨hx, hy⟩ | ⟨⟨n, hn⟩, hy⟩
  · unfold level
    rw [max_eq_left ((div_le_iff₀ (show 0 < |p.val.2|+1 by positivity)).mpr (by nlinarith))]
    exact hx
  · unfold level
    rw [max_eq_right ((le_div_iff₀ (show 0 < |p.val.2|+1 by positivity)).mpr hy), ← hn]
    exact .inr ⟨n, by unfold halfWidth; ring⟩

private theorem corner {a b c d r : ℝ} (hab : max |a| |b| = r) (hcd : max |c| |d| = r)
    (ha : -r < a) (hb : -r < b) (hc : -r < c) (hd : -r < d) (he : a - b = c - d) :
    a = c ∧ b = d := by
  have h (x y : ℝ) (hx : -r < x) (hy : -r < y) (hz : max |x| |y| = r) :
      max x y = r := by
    rw [abs_eq_max_neg, abs_eq_max_neg] at hz
    exact le_antisymm (max_le ((le_max_left x (-x)).trans ((le_max_left _ _).trans hz.le))
      ((le_max_left y (-y)).trans ((le_max_right _ _).trans hz.le)))
      (le_of_not_gt (fun h ↦ by
        have := max_lt (max_lt (max_lt_iff.mp h).1 (by linarith : -x < r))
          (max_lt (max_lt_iff.mp h).2 (by linarith : -y < r))
        exact this.ne hz))
  have h₁ := h a b ha hb hab
  have h₂ := h c d hc hd hcd
  rcases max_choice a b with h₃ | h₃ <;> rcases max_choice c d with h₄ | h₄ <;>
    constructor <;> linarith [le_max_left a b, le_max_right a b, le_max_left c d, le_max_right c d]

/-- Compress the vertical coordinate to make the rectangles squares.
A loop in a small neighbourhood sees just two adjacent sides of one square. -/
theorem nested : SemiSimple NestedRectangles := by
  intro x
  let y (t : ℝ) := t / (|t| + 1)
  have hy : Continuous y := continuous_id.div (continuous_abs.add continuous_const)
    (fun t ↦ by positivity)
  have he (t : ℝ) : |y t| = |t| / (|t|+1) := by
    rw [show y t = _ from rfl, abs_div, abs_of_pos (show 0 < |t| + 1 by positivity)]
  have hi : Injective y := by
    intro a b h
    have h' := congrArg abs h
    rw [he, he] at h'
    have heq : |a| = |b| := by
      have := (div_eq_div_iff (by positivity) (by positivity)).mp h'
      nlinarith
    unfold y at h
    rw [heq] at h
    exact (div_left_inj₀ (by positivity)).mp h
  have hp : 0 < level x := by
    rcases levels x with h | ⟨n, h⟩
    · exact h.symm ▸ one_pos
    exact h ▸ halfWidth_pos n
  have flip (a : ℝ) : ∃ b : ℝ, |b| = 1 ∧ 0 ≤ b*a := by
    rcases le_total 0 a with h | h
    · exact ⟨1, by simp, by simpa⟩
    exact ⟨-1, by simp, by simpa⟩
  obtain ⟨s, hs, hs'⟩ := flip x.val.1
  obtain ⟨t, ht, ht'⟩ := flip (y x.val.2)
  let A (z : NestedRectangles) := s * z.val.1
  let B (z : NestedRectangles) := t * y z.val.2
  have ha : Continuous A := continuous_const.mul continuous_subtypeVal.fst
  have hb : Continuous B := continuous_const.mul (hy.comp continuous_subtypeVal.snd)
  refine ⟨_, ((isOpen_lt cont_level.neg ha).inter (isOpen_lt cont_level.neg hb)).mem_nhds
    (show -level x < A x ∧ -level x < B x from ⟨by exact (neg_lt_zero.mpr hp).trans_le hs',
      (neg_lt_zero.mpr hp).trans_le ht'⟩), fun p h ↦ ?_⟩
  have hl := countable_widths.isTotallyDisconnected _ (range_subset_iff.mpr
    fun u ↦ levels (p u)) (isPreconnected_range (cont_level.comp p.continuous))
  have hm (u) : max |A (p u)| |B (p u)| = level (p u) := by
    simp [A,B,abs_mul,hs,ht,he,level]
  apply project p (ha.sub hb)
  intro u v huv
  have h' : level (p v) = level (p u) := hl (mem_range_self _) (mem_range_self _)
  have hv : -level (p u) < A (p v) ∧ -level (p u) < B (p v) := by rw [← h']; exact h v
  obtain ⟨h₁,h₂⟩ := corner (hm u) ((hm v).trans h') (h u).1 (h u).2 hv.1 hv.2 huv
  exact Subtype.ext (Prod.ext (mul_left_cancel₀ (show s ≠ 0 by intro h; simp [h] at hs) h₁)
    (hi (mul_left_cancel₀ (show t ≠ 0 by intro h; simp [h] at ht) h₂)))

open SineCurves

private def number (p : ℝ × ℝ) : ℝ := 2*p.1 + (2*p.1 - 1)*(p.2+2)

private theorem number_inj : InjOn number warsawArc := by
  rintro ⟨x,y⟩ hx ⟨u,v⟩ hu h
  simp only [warsawArc, mem_union, mem_prod, mem_singleton_iff, mem_Icc] at hx hu
  simp only [number] at h
  rcases hx with (⟨rfl,_,_⟩ | ⟨⟨_,_⟩,rfl⟩) | ⟨rfl,_,_⟩ <;>
    rcases hu with (⟨rfl,_,_⟩ | ⟨⟨_,_⟩,rfl⟩) | ⟨rfl,_,_⟩ <;>
    apply Prod.ext <;> dsimp <;> linarith

private theorem number_le {p : ℝ × ℝ} (h : p ∈ warsawArc) :
    number p ≤ 4 + Real.sin 1 := by
  obtain ⟨x,y⟩ := p
  simp only [warsawArc, mem_union, mem_prod, mem_singleton_iff, mem_Icc] at h
  rcases h with (⟨rfl,_,_⟩ | ⟨⟨_,_⟩,rfl⟩) | ⟨rfl,_,_⟩ <;>
    simp only [number] <;> linarith [Real.neg_one_le_sin 1]

private theorem number_agree {p : ℝ × ℝ} (ha : p ∈ warsawArc)
    (hg : p ∈ SineCurves.graph) : number p = 5 + Real.sin 1 - p.1 := by
  obtain ⟨⟨hx,_⟩, hy⟩ := of_mem_graph hg
  simp only [warsawArc, mem_union, mem_prod, mem_singleton_iff, mem_Icc] at ha
  have := Real.neg_one_le_sin p.1⁻¹
  rcases ha with (⟨h, _⟩ | ⟨_, h⟩) | ⟨h,_⟩
  · linarith
  · linarith
  simp only [number, hy, h, inv_one]
  ring

/-- Every loop misses a tail of the graph, so its image embeds in
the real line by parametrizing the remaining arc. -/
theorem warsaw : SimplyConnectedSpace WarsawCircle := by
  classical
  refine simply_connected_iff_loops_nullhomotopic.mpr ⟨inferInstance, fun x p ↦ ?_⟩
  obtain ⟨d, hd, _, ht⟩ := PolishSpaces.warsawCircle_path_misses_tail p.toContinuousMap
  let z (q : range p) := q.val.val
  have hz : Continuous z := continuous_subtypeVal.comp continuous_subtypeVal
  have hi : Injective z := Subtype.val_injective.comp Subtype.val_injective
  let A := z ⁻¹' warsawArc
  let B := z ⁻¹' closedSineCurve ∩ {q | d ≤ (z q).1}
  have ha : IsClosed A := (((isClosed_singleton.prod isClosed_Icc).union
    (isClosed_Icc.prod isClosed_singleton)).union
      (isClosed_singleton.prod isClosed_Icc)).preimage hz
  have hb : IsClosed B := (isClosed_closedSineCurve.preimage hz).inter
    (isClosed_le continuous_const hz.fst)
  have hg (q : range p) (h : q ∈ B) : z q ∈ SineCurves.graph := by
    refine h.1.resolve_right fun ht ↦ ?_
    exact (hd.trans_le h.2).ne' ht.1
  have he : A ∪ B = univ := by
    apply eq_univ_of_forall
    rintro ⟨_, ⟨t,rfl⟩⟩
    rcases (Set.ext_iff.mp WarsawCircle.warsawCircle_eq (p t).val).mp (p t).property with h | h
    · obtain ⟨⟨h₁,_⟩, h₂⟩ := of_mem_graph h
      have hh : -3/2 < (p t).val.2 := by rw [h₂]; linarith [Real.neg_one_le_sin (p t).val.1⁻¹]
      exact .inr ⟨.inl h, le_of_not_gt fun k ↦ ht t ⟨h₁,k,hh⟩⟩
    exact .inl h
  let f (q : range p) := if q ∈ A then number (z q) else 5 + Real.sin 1 - (z q).1
  have hb' (q) (h : q ∈ B) : f q = 5 + Real.sin 1 - (z q).1 := by
    unfold f
    split
    · exact number_agree (by assumption) (hg _ h)
    rfl
  have hf : Continuous f := by
    rw [← continuousOn_univ, ← he, continuousOn_union_iff_of_isClosed ha hb]
    exact ⟨(show Continuous fun q ↦ number (z q) by unfold number; fun_prop).continuousOn.congr
      (fun _ h ↦ ite_eq_left h), (continuous_const.sub hz.fst).continuousOn.congr hb'⟩
  have hlt (q) (h : q ∉ A) : 4 + Real.sin 1 < f q := by
    have h' := (show q ∈ A ∪ B from he.symm ▸ mem_univ _).resolve_left h
    obtain ⟨⟨_, hx⟩,hy⟩ := of_mem_graph (hg _ h')
    rw [hb' q h']
    rcases hx.lt_or_eq with hx | hx
    · linarith
    rw [hx, inv_one] at hy
    exact (h (.inr ⟨hx, by rw [hy]; exact ⟨by linarith [Real.neg_one_le_sin 1], le_rfl⟩⟩)).elim
  apply scalar p hf
  intro q r h
  by_cases hq : q ∈ A
  · rw [show f q = number (z q) from ite_eq_left hq] at h
    by_cases hr : r ∈ A
    · rw [show f r = number (z r) from ite_eq_left hr] at h
      exact hi (number_inj hq hr h)
    exact ((hlt _ hr).not_ge (h ▸ number_le hq)).elim
  by_cases hr : r ∈ A
  · rw [show f r = number (z r) from ite_eq_left hr] at h
    exact ((hlt _ hq).not_ge (h.symm ▸ number_le hr)).elim
  obtain ⟨_, h₁⟩ := of_mem_graph (hg q ((show q ∈ A ∪ B from he.symm ▸ mem_univ _).resolve_left hq))
  obtain ⟨_, h₂⟩ := of_mem_graph (hg r ((show r ∈ A ∪ B from he.symm ▸ mem_univ _).resolve_left hr))
  simp only [f, ite_eq_right hq, ite_eq_right hr, sub_right_inj] at h
  exact hi (Prod.ext h (by rw [h₁,h₂,h]))

end TopologyByExample.HomotopyMore
