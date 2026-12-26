/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Connected.LocallyPathConnected
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Topology.Algebra.Affine
import Mathlib.Analysis.Normed.Module.Convex

/-!
# Spaces of levels over the plane

Remove a set `M` of points from the product of the plane and the real line, and call the last
coordinate of a point its level. A neighbourhood of a point `p` contains, up to finitely many
points, all points of level less than some `s` above the level of `p` over a neighbourhood of the
base point of `p`. This is a T₁ topology.

Suppose that every vertical line `{a} × ℝ` of the plane has at most one missing point over it, and
that no point over a horizontal line with rational height is missing. Then two points of a basic
open set are joined in it by a path that descends to very low levels, moves there vertically,
horizontally and vertically, and climbs up to the end point.

A compact set `D` in the plane has the following property. If a family of open sets contains over
every point of `D` a point of level at least `s`, then finitely many of the open sets contain all
but finitely many of the points over `D` of level at most `s`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster.
-/

public section

open Set Filter Topology unitInterval

namespace TopologyByExample.OpenProblems.Resolved.LevelSpaces

/-- The points over the plane that are not in `M`. -/
structure Level (M : Set ((ℝ × ℝ) × ℝ)) : Type where
  /-- The position and the level. -/
  val : (ℝ × ℝ) × ℝ
  /-- The point is not missing. -/
  property : val ∉ M

variable {M : Set ((ℝ × ℝ) × ℝ)}

/-- The point of the plane below a point. -/
@[expose] def base (p : Level M) : ℝ × ℝ := p.val.1

/-- The level of a point. -/
@[expose] def lev (p : Level M) : ℝ := p.val.2

theorem Level.ext' {p q : Level M} (h : base p = base q) (h' : lev p = lev q) : p = q := by
  obtain ⟨⟨a, b⟩, hp⟩ := p
  obtain ⟨⟨c, d⟩, hq⟩ := q
  obtain rfl : a = c := h
  obtain rfl : b = d := h'
  rfl

/-- The points of level less than `s` over a ball, except the points of `F`. -/
@[expose] def box (z : ℝ × ℝ) (ε s : ℝ) (F : Set (Level M)) : Set (Level M) :=
  {q | dist (base q) z < ε ∧ lev q < s ∧ q ∉ F}

instance : TopologicalSpace (Level M) where
  IsOpen U := ∀ p ∈ U, ∃ ε > 0, ∃ s > lev p, ∃ F : Set (Level M), F.Finite ∧
    box (base p) ε s F ⊆ U
  isOpen_univ p _ := ⟨1, one_pos, lev p + 1, lt_add_one _, ∅, finite_empty, subset_univ _⟩
  isOpen_inter U V hU hV p hp := by
    obtain ⟨ε, hε, s, hs, F, hF, h⟩ := hU p hp.1
    obtain ⟨ε', hε', s', hs', F', hF', h'⟩ := hV p hp.2
    refine ⟨min ε ε', lt_min hε hε', min s s', lt_min hs hs', F ∪ F', hF.union hF', ?_⟩
    exact fun q hq ↦ ⟨h ⟨hq.1.trans_le (min_le_left _ _), hq.2.1.trans_le (min_le_left _ _),
      fun hqF ↦ hq.2.2 (.inl hqF)⟩, h' ⟨hq.1.trans_le (min_le_right _ _),
      hq.2.1.trans_le (min_le_right _ _), fun hqF ↦ hq.2.2 (.inr hqF)⟩⟩
  isOpen_sUnion S hS p hp := by
    obtain ⟨U, hU, hpU⟩ := hp
    obtain ⟨ε, hε, s, hs, F, hF, h⟩ := hS U hU p hpU
    exact ⟨ε, hε, s, hs, F, hF, h.trans (subset_sUnion_of_mem hU)⟩

private theorem isOpen_iff {U : Set (Level M)} : IsOpen U ↔ ∀ p ∈ U, ∃ ε > 0, ∃ s > lev p,
    ∃ F : Set (Level M), F.Finite ∧ box (base p) ε s F ⊆ U := Iff.rfl

theorem isOpen_box (z : ℝ × ℝ) (ε s : ℝ) {F : Set (Level M)} (hF : F.Finite) :
    IsOpen (box z ε s F) := by
  refine isOpen_iff.2 fun p hp ↦ ⟨ε - dist (base p) z, sub_pos.2 hp.1, s, hp.2.1, F, hF, ?_⟩
  refine fun q hq ↦ ⟨?_, hq.2⟩
  have := dist_triangle (base q) (base p) z
  linarith [hq.1]

theorem exists_box {U : Set (Level M)} (hU : IsOpen U) {p : Level M} (hp : p ∈ U) :
    ∃ ε > 0, ∃ s > lev p, ∃ F : Set (Level M), F.Finite ∧ p ∉ F ∧ box (base p) ε s F ⊆ U := by
  obtain ⟨ε, hε, s, hs, F, hF, h⟩ := isOpen_iff.1 hU p hp
  refine ⟨ε, hε, s, hs, F \ {p}, hF.sdiff, fun h' ↦ h'.2 rfl, fun q hq ↦ ?_⟩
  by_cases hqp : q = p
  · exact hqp ▸ hp
  · exact h ⟨hq.1, hq.2.1, fun h' ↦ hq.2.2 ⟨h', hqp⟩⟩

theorem mem_box {p : Level M} {ε s : ℝ} (hε : 0 < ε) (hs : lev p < s) {F : Set (Level M)}
    (hp : p ∉ F) : p ∈ box (base p) ε s F := ⟨by simpa using hε, hs, hp⟩

instance : T1Space (Level M) := ⟨fun p ↦
  ⟨isOpen_iff.2 fun q _ ↦ ⟨1, one_pos, lev q + 1, lt_add_one _, {p}, finite_singleton p,
    fun _ hr ↦ hr.2.2⟩⟩⟩

theorem isOpen_lev_lt (s : ℝ) : IsOpen {p : Level M | lev p < s} :=
  isOpen_iff.2 fun _ hp ↦ ⟨1, one_pos, s, hp, ∅, finite_empty, fun _ hq ↦ hq.2.1⟩

theorem continuous_base : Continuous (base : Level M → ℝ × ℝ) := by
  refine continuous_def.2 fun W hW ↦ isOpen_iff.2 fun p hp ↦ ?_
  obtain ⟨ε, hε, h⟩ := Metric.isOpen_iff.1 hW _ hp
  exact ⟨ε, hε, lev p + 1, lt_add_one _, ∅, finite_empty, fun q hq ↦ h hq.1⟩

/-! ### Finite covers -/

/-- If a family of open sets contains over every point of a compact set `D` a point of level at
least `s`, then finitely many of them cover a given set of points over `D` of level at most `s`,
provided that the whole family does. -/
theorem finite_cover {D : Set (ℝ × ℝ)} (hD : IsCompact D) {s : ℝ} {ι : Type*}
    {O : ι → Set (Level M)} (hO : ∀ i, IsOpen (O i))
    (h : ∀ z ∈ D, ∃ i, ∃ p ∈ O i, base p = z ∧ s ≤ lev p) {V : Set (Level M)}
    (hV : ∀ p ∈ V, base p ∈ D ∧ lev p ≤ s) (hVO : V ⊆ ⋃ i, O i) :
    ∃ T : Finset ι, V ⊆ ⋃ i ∈ T, O i := by
  classical
  rcases V.eq_empty_or_nonempty with rfl | ⟨v, hv⟩
  · exact ⟨∅, empty_subset _⟩
  have : Nonempty ι := ⟨(h _ (hV v hv).1).choose⟩
  have h₁ : ∀ z ∈ D, ∃ i, ∃ ε > 0, ∃ F : Set (Level M), F.Finite ∧
      ∀ q, dist (base q) z < ε → lev q ≤ s → q ∉ F → q ∈ O i := by
    intro z hz
    obtain ⟨i, p, hp, rfl, hs⟩ := h z hz
    obtain ⟨ε, hε, s', hs', F, hF, -, hb⟩ := exists_box (hO i) hp
    exact ⟨i, ε, hε, F, hF, fun q h₁ h₂ h₃ ↦ hb ⟨h₁, h₂.trans_lt (hs.trans_lt hs'), h₃⟩⟩
  choose! i ε hε F hF hb using h₁
  obtain ⟨T, hT, hDT⟩ := hD.elim_nhds_subcover (fun z ↦ Metric.ball z (ε z))
    fun z hz ↦ Metric.ball_mem_nhds z (hε z hz)
  choose! j hj using fun p (hp : p ∈ V) ↦ mem_iUnion.1 (hVO hp)
  have hR : (⋃ z ∈ T, F z).Finite := T.finite_toSet.biUnion fun z hz ↦ hF z (hT z hz)
  refine ⟨T.image i ∪ hR.toFinset.image j, fun p hp ↦ ?_⟩
  obtain ⟨z, hz, hpz⟩ := mem_iUnion₂.1 (hDT (hV p hp).1)
  by_cases hpF : p ∈ F z
  · exact mem_iUnion₂.2 ⟨j p, Finset.mem_union_right _ (Finset.mem_image_of_mem _
      (hR.mem_toFinset.2 (mem_iUnion₂.2 ⟨z, hz, hpF⟩))), hj p hp⟩
  · exact mem_iUnion₂.2 ⟨i z, Finset.mem_union_left _ (Finset.mem_image_of_mem _ hz),
      hb z (hT z hz) p hpz (hV p hp).2 hpF⟩

/-! ### Paths -/

private theorem step {z z' z₀ : ℝ × ℝ} {ε s c : ℝ} {F : Set (Level M)}
    (hc : ∀ u : I, ∀ t < c, (AffineMap.lineMap z z' (u : ℝ), t) ∉ M) (hcF : ∀ q ∈ F, c ≤ lev q)
    (hcs : c ≤ s) {p q : Level M} (hp : p ∈ box z₀ ε s F) (hq : q ∈ box z₀ ε s F)
    (hpz : base p = z) (hqz : base q = z') (hcp : c ≤ lev p) (hcq : c ≤ lev q) :
    JoinedIn (box z₀ ε s F) p q := by
  classical
  subst hpz hqz
  let τ (u : I) : ℝ := if u = 0 then lev p else if u = 1 then lev q else c - 1 - u
  have hτ0 : τ 0 = lev p := ite_eq_left rfl
  have hτ1 : τ 1 = lev q := by simp [τ]
  have hτ (u : I) (h₀ : u ≠ 0) (h₁ : u ≠ 1) : τ u = c - 1 - u := by simp [τ, h₀, h₁]
  have hτc (u : I) : c - 1 - (u : ℝ) < c := by linarith [u.property.1]
  let f (u : I) : Level M := ⟨(AffineMap.lineMap (base p) (base q) (u : ℝ), τ u), by
    by_cases h₀ : u = 0
    · subst h₀
      rw [hτ0]
      simpa [base, lev] using p.property
    by_cases h₁ : u = 1
    · subst h₁
      rw [hτ1]
      simpa [base, lev] using q.property
    rw [hτ u h₀ h₁]
    exact hc u _ (hτc u)⟩
  have hbf : Continuous fun u ↦ base (f u) :=
    AffineMap.lineMap_continuous.comp continuous_subtypeVal
  have hf0 : f 0 = p := Level.ext' (by simp [f, base]) hτ0
  have hf1 : f 1 = q := Level.ext' (by simp [f, base]) hτ1
  have hfin (x : Level M) : (f ⁻¹' {x}).Finite := by
    refine ((toFinite {(0 : I), 1}).union (Subsingleton.finite
      (s := {u : I | c - 1 - (u : ℝ) = lev x}) fun u hu v hv ↦ Subtype.ext ?_)).subset
      fun u hu ↦ ?_
    · have h₁ : c - 1 - (u : ℝ) = lev x := hu
      have h₂ : c - 1 - (v : ℝ) = lev x := hv
      linarith
    · by_cases h₀ : u = 0
      · exact .inl (.inl h₀)
      by_cases h₁ : u = 1
      · exact .inl (.inr h₁)
      exact .inr ((hτ u h₀ h₁).symm.trans (congrArg lev hu))
  have hf : Continuous f := by
    refine continuous_def.2 fun U hU ↦ isOpen_iff_mem_nhds.2 fun u₀ hu₀ ↦ ?_
    obtain ⟨δ, hδ, r, hr, G, hG, huG, hb⟩ := exists_box hU hu₀
    have h₁ : ∀ᶠ u in 𝓝 u₀, dist (base (f u)) (base (f u₀)) < δ :=
      hbf.continuousAt.eventually (Metric.ball_mem_nhds _ hδ)
    have h₂ : ∀ᶠ u in 𝓝 u₀, f u ∉ G := by
      have h : (f ⁻¹' G).Finite := by
        rw [← biUnion_of_singleton G, preimage_iUnion₂]
        exact hG.biUnion fun x _ ↦ hfin x
      exact h.isClosed.isOpen_compl.mem_nhds huG
    have h₃ : ∀ᶠ u in 𝓝 u₀, u = u₀ ∨ u ≠ 0 ∧ u ≠ 1 := by
      have h : (({(0 : I), 1} : Set I) \ {u₀}).Finite := toFinite _
      filter_upwards [h.isClosed.isOpen_compl.mem_nhds fun h' ↦ h'.2 rfl] with u hu
      by_cases h' : u = u₀
      · exact .inl h'
      · exact .inr ⟨fun h₀ ↦ hu ⟨.inl h₀, h'⟩, fun h₁ ↦ hu ⟨.inr h₁, h'⟩⟩
    have hr' : τ u₀ < r := hr
    have h₄ : ∀ᶠ u : I in 𝓝 u₀, c - 1 - (u : ℝ) < r := by
      by_cases h₀ : u₀ = 0
      · exact Eventually.of_forall fun u ↦ (hτc u).trans (by
          rw [h₀, hτ0] at hr'
          exact hcp.trans_lt hr')
      by_cases h₁ : u₀ = 1
      · exact Eventually.of_forall fun u ↦ (hτc u).trans (by
          rw [h₁, hτ1] at hr'
          exact hcq.trans_lt hr')
      rw [hτ u₀ h₀ h₁] at hr'
      exact (continuous_const.sub continuous_subtypeVal).continuousAt.eventually_lt_const hr'
    filter_upwards [h₁, h₂, h₃, h₄] with u h₁ h₂ h₃ h₄
    refine hb ⟨h₁, ?_, h₂⟩
    rcases h₃ with rfl | ⟨h₅, h₆⟩
    · exact hr
    · exact (hτ u h₅ h₆).trans_lt h₄
  refine ⟨⟨⟨f, hf⟩, hf0, hf1⟩, fun u ↦ ?_⟩
  change f u ∈ _
  by_cases h₀ : u = 0
  · exact h₀ ▸ hf0.symm ▸ hp
  by_cases h₁ : u = 1
  · exact h₁ ▸ hf1.symm ▸ hq
  refine ⟨?_, (hτ u h₀ h₁).trans_lt ((hτc u).trans_le hcs), fun hF ↦ ?_⟩
  · exact (convex_ball z₀ ε).lineMap_mem hp.1 hq.1 u.property
  · exact ((hτ u h₀ h₁).trans_lt (hτc u)).not_ge (hcF _ hF)

/-- There is at most one missing point over each vertical line, and none over a horizontal line of
rational height. -/
structure Sparse (M : Set ((ℝ × ℝ) × ℝ)) : Prop where
  /-- At most one missing point over a vertical line. -/
  eq_of_fst : ∀ p ∈ M, ∀ q ∈ M, p.1.1 = q.1.1 → p = q
  /-- No missing point over a horizontal line of rational height. -/
  irrational : ∀ p ∈ M, Irrational p.1.2

private theorem Sparse.exists_low (hM : Sparse M) (a : ℝ) :
    ∃ c, ∀ b, ∀ t < c, ((a, b), t) ∉ M := by
  by_cases h : ∃ b t, ((a, b), t) ∈ M
  · obtain ⟨b, t, h⟩ := h
    refine ⟨t, fun b' t' ht h' ↦ ht.ne ?_⟩
    exact congrArg Prod.snd (hM.eq_of_fst _ h' _ h rfl)
  · exact ⟨0, fun b t _ h' ↦ h ⟨b, t, h'⟩⟩

theorem Sparse.joinedIn (hM : Sparse M) {z₀ : ℝ × ℝ} {ε s : ℝ} {F : Set (Level M)}
    (hF : F.Finite) {p q : Level M} (hp : p ∈ box z₀ ε s F) (hq : q ∈ box z₀ ε s F) :
    JoinedIn (box z₀ ε s F) p q := by
  obtain ⟨c₁, hc₁⟩ := hM.exists_low (base p).1
  obtain ⟨c₂, hc₂⟩ := hM.exists_low (base q).1
  obtain ⟨c₃, hc₃⟩ := (hF.image lev).bddBelow
  have hε : 0 < ε := dist_nonneg.trans_lt hp.1
  obtain ⟨b, hb₁, hb₂⟩ := exists_rat_btwn (show z₀.2 - ε < z₀.2 + ε by linarith)
  have hb : dist (b : ℝ) z₀.2 < ε := by
    rw [Real.dist_eq, abs_lt]
    constructor <;> linarith
  obtain ⟨c, h₁, h₂, h₃, h₄, h₅, h₆⟩ : ∃ c, c ≤ c₁ ∧ c ≤ c₂ ∧ c ≤ c₃ ∧ c ≤ s ∧ c ≤ lev p ∧
      c ≤ lev q := by
    refine ⟨min c₁ (min c₂ (min c₃ (min s (min (lev p) (lev q))))), ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
      simp
  have hcF (x) (hx : x ∈ F) : c ≤ lev x := h₃.trans (hc₃ (mem_image_of_mem _ hx))
  have hrat (a t : ℝ) : ((a, (b : ℝ)), t) ∉ M := fun h ↦ hM.irrational _ h ⟨b, rfl⟩
  let m₁ : Level M := ⟨(((base p).1, b), c - 1), hrat _ _⟩
  let m₂ : Level M := ⟨(((base q).1, b), c - 1), hrat _ _⟩
  have hm (x : Level M) (hx : lev x = c - 1) (hxd : dist (base x) z₀ < ε) :
      x ∈ box z₀ ε s F := ⟨hxd, by rw [hx]; linarith, fun h ↦ by
    have := hcF x h
    linarith⟩
  have hm₁ : m₁ ∈ box z₀ ε s F :=
    hm m₁ rfl (max_lt ((le_max_left _ _).trans_lt hp.1) hb)
  have hm₂ : m₂ ∈ box z₀ ε s F :=
    hm m₂ rfl (max_lt ((le_max_left _ _).trans_lt hq.1) hb)
  have hl (x y : ℝ × ℝ) (u : ℝ) : AffineMap.lineMap x y u =
      (AffineMap.lineMap x.1 y.1 u, AffineMap.lineMap x.2 y.2 u) := by
    ext <;> simp [AffineMap.lineMap_apply]
  have hcF' (x) (hx : x ∈ F) : c - 1 ≤ lev x := by linarith [hcF x hx]
  have hv (x : ℝ × ℝ) (d : ℝ) (hd : ∀ b, ∀ t < d, ((x.1, b), t) ∉ M) (hcd : c ≤ d) (y y' : ℝ)
      (u : I) (t : ℝ) (ht : t < c - 1) :
      (AffineMap.lineMap (x.1, y) (x.1, y') (u : ℝ), t) ∉ M := by
    rw [hl]
    simpa using hd _ t (by linarith)
  refine ((step (z := base p) (z' := (_, _)) (c := c - 1) (hv (base p) c₁ hc₁ h₁ _ _) hcF'
    (by linarith) hp hm₁ rfl rfl (by linarith) le_rfl).trans
    (step (z := (_, _)) (z' := (_, _)) (c := c - 1) (fun u t _ ↦ ?_) hcF' (by linarith) hm₁ hm₂
      rfl rfl le_rfl le_rfl)).trans
    (step (z := (_, _)) (z' := base q) (c := c - 1) (hv (base q) c₂ hc₂ h₂ _ _) hcF'
      (by linarith) hm₂ hq rfl rfl le_rfl (by linarith))
  rw [hl]
  simpa using hrat _ t

/-- The basic open sets are path connected. -/
theorem Sparse.isPathConnected (hM : Sparse M) {z₀ : ℝ × ℝ} {ε s : ℝ} {F : Set (Level M)}
    (hF : F.Finite) {p : Level M} (hp : p ∈ box z₀ ε s F) : IsPathConnected (box z₀ ε s F) :=
  ⟨p, hp, fun _ hq ↦ hM.joinedIn hF hp hq⟩

/-- The space is path connected. -/
theorem Sparse.pathConnectedSpace (hM : Sparse M) : PathConnectedSpace (Level M) where
  nonempty := ⟨⟨((0, 0), 0), fun h ↦ hM.irrational _ h ⟨0, by simp⟩⟩⟩
  joined p q := by
    refine (hM.joinedIn (z₀ := 0) (ε := max (dist (base p) 0) (dist (base q) 0) + 1)
      (s := max (lev p) (lev q) + 1) finite_empty (p := p) (q := q) ⟨?_, ?_, notMem_empty _⟩
      ⟨?_, ?_, notMem_empty _⟩).joined
    · exact (le_max_left _ _).trans_lt (lt_add_one _)
    · exact (le_max_left _ _).trans_lt (lt_add_one _)
    · exact (le_max_right _ _).trans_lt (lt_add_one _)
    · exact (le_max_right _ _).trans_lt (lt_add_one _)

/-- There are points of arbitrarily low level over each point of the plane. -/
theorem Sparse.exists_over (hM : Sparse M) (z : ℝ × ℝ) (s : ℝ) {F : Set (Level M)}
    (hF : F.Finite) : ∃ q : Level M, base q = z ∧ lev q < s ∧ q ∉ F := by
  obtain ⟨c, hc⟩ := hM.exists_low z.1
  obtain ⟨d, hd⟩ := (hF.image lev).bddBelow
  let t := min (min c d) s - 1
  have h₁ : t < min (min c d) s := sub_one_lt _
  let q : Level M := ⟨(z, t), hc _ t (h₁.trans_le ((min_le_left _ _).trans (min_le_left _ _)))⟩
  refine ⟨q, rfl, h₁.trans_le (min_le_right _ _), fun hqF ↦ ?_⟩
  exact (h₁.trans_le ((min_le_left _ _).trans (min_le_right _ _))).not_ge
    (hd (mem_image_of_mem _ hqF))

/-- Every nonempty open set contains points of arbitrarily low level. -/
theorem Sparse.exists_lev_lt (hM : Sparse M) {U : Set (Level M)} (hU : IsOpen U) {p : Level M}
    (hp : p ∈ U) (s : ℝ) : ∃ q ∈ U, lev q < s := by
  obtain ⟨ε, hε, r, hr, F, hF, -, h⟩ := exists_box hU hp
  obtain ⟨q, hq, hqs, hqF⟩ := hM.exists_over (base p) (min r s) hF
  exact ⟨q, h ⟨by simpa [hq] using hε, hqs.trans_le (min_le_left _ _), hqF⟩,
    hqs.trans_le (min_le_right _ _)⟩

end TopologyByExample.OpenProblems.Resolved.LevelSpaces
