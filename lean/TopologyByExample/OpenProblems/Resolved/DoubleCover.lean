/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Halves
import Mathlib.Topology.Metrizable.Basic
import Mathlib.Tactic

/-!
# Double covers and collars of points

Let `h : Y → ℝ / ℤ` be a map. The points `(m, w)` of `Y × ℝ / ℤ` with `2 w = h(m)` form a double
cover of `Y`. It is locally homeomorphic to `Y`.

We say that a point `y` is not a local cut point if each neighbourhood of `y` contains an open
neighbourhood `U` such that `U \ {y}` is connected. In a compact connected locally path connected
metric space such a point has small neighbourhoods `D₁ ⊆ D`, with `D₁` closed and `D` open, such
that `D \ D₁` and the complement of `D₁` are connected.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace unitInterval

namespace TopologyByExample.OpenProblems.Resolved.EvenCovers

/-- No point is a local cut point. -/
def NoLocalCut (Y : Type*) [TopologicalSpace Y] : Prop :=
  ∀ (y : Y), ∀ O ∈ 𝓝 y, ∃ U ⊆ O, IsOpen U ∧ y ∈ U ∧ IsPreconnected (U \ {y})

/-! ### The double cover -/

variable {Y : Type*} [TopologicalSpace Y]

/-- The double cover of a map to the circle. -/
def Cover (h : C(Y, T)) : Type _ := {e : Y × T // 2 • e.2 = h e.1}

namespace Cover

instance (h : C(Y, T)) : TopologicalSpace (Cover h) := instTopologicalSpaceSubtype

variable {h : C(Y, T)}

/-- The projection to the base. -/
def fst (h : C(Y, T)) : C(Cover h, Y) := ⟨fun e ↦ e.val.1, by fun_prop⟩

/-- The projection to the circle. -/
def snd (h : C(Y, T)) : C(Cover h, T) := ⟨fun e ↦ e.val.2, by fun_prop⟩

theorem two_snd (e : Cover h) : 2 • snd h e = h (fst h e) := e.property

theorem ext' {e e' : Cover h} (h1 : fst h e = fst h e') (h2 : snd h e = snd h e') : e = e' :=
  Subtype.ext (Prod.ext h1 h2)

/-- The deck transformation. -/
def swap (a : T) (ha : 2 • a = 0) : C(Cover h, Cover h) :=
  ⟨fun e ↦ ⟨(e.val.1, e.val.2 + a), by
    change 2 • (e.val.2 + a) = _
    rw [smul_add, ha, add_zero, e.property]⟩, by
    refine Continuous.subtype_mk ?_ _
    fun_prop⟩

theorem fst_swap (a : T) (ha : 2 • a = 0) (e : Cover h) : fst h (swap a ha e) = fst h e := rfl

theorem snd_swap (a : T) (ha : 2 • a = 0) (e : Cover h) : snd h (swap a ha e) = snd h e + a := rfl

/-- The double cover has local sections. -/
theorem exists_section (e : Cover h) : ∃ (V : Set Y) (g : V → Cover h), IsOpen V ∧
    IsOpenEmbedding g ∧ (∀ y, fst h (g y) = y) ∧ ∃ hV : fst h e ∈ V, g ⟨_, hV⟩ = e := by
  obtain ⟨δ, hδ, r, hr, hr0, h2⟩ := exists_root
  obtain ⟨ε, hε, hεt⟩ := exists_torsion_bound
  let V : Set Y := {y | h y - h (fst h e) ∈ Metric.ball (0 : T) δ}
  have hV : IsOpen V := Metric.isOpen_ball.preimage (by fun_prop)
  let s (y : V) : T := snd h e + r (h y - h (fst h e))
  have hs : Continuous s := continuous_const.add
    (hr.comp_continuous (f := fun y : V ↦ h y - h (fst h e)) (by fun_prop) fun y ↦ y.property)
  have h2s (y : V) : 2 • s y = h y := by
    change 2 • (snd h e + r (h y - h (fst h e))) = _
    rw [smul_add, two_snd, h2 _ y.property, add_sub_cancel]
  let g (y : V) : Cover h := ⟨(y, s y), h2s y⟩
  have hg : Continuous g := Continuous.subtype_mk (by fun_prop) _
  have hfg (y : V) : fst h (g y) = y := rfl
  have hemb : IsEmbedding g := by
    refine IsEmbedding.of_comp hg (fst h).continuous ?_
    exact IsEmbedding.subtypeVal
  refine ⟨V, g, hV, ⟨hemb, ?_⟩, hfg, ?_, ext' rfl ?_⟩
  · rw [isOpen_iff_forall_mem_open]
    rintro _ ⟨y, rfl⟩
    -- the points over `V` which are close to the section
    have hW : IsOpen (fst h ⁻¹' V) := hV.preimage (fst h).continuous
    let φ (e' : fst h ⁻¹' V) : T := snd h e'.val - s ⟨fst h e'.val, e'.property⟩
    have hφ : Continuous φ := by
      have h3 : Continuous fun e' : fst h ⁻¹' V ↦ (⟨fst h e'.val, e'.property⟩ : V) := by fun_prop
      exact ((snd h).continuous.comp continuous_subtypeVal).sub (hs.comp h3)
    refine ⟨Subtype.val '' {e' | ‖φ e'‖ < ε}, ?_,
      hW.isOpenMap_subtypeVal _ (isOpen_lt hφ.norm continuous_const),
      ⟨g y, y.property⟩, ?_, rfl⟩
    · rintro _ ⟨e', he', rfl⟩
      refine ⟨⟨fst h e'.val, e'.property⟩, ext' rfl ?_⟩
      refine (sub_eq_zero.1 (hεt (φ e') ?_ he')).symm
      change 2 • (snd h e'.val - s ⟨fst h e'.val, e'.property⟩) = 0
      rw [smul_sub, two_snd, h2s, sub_self]
    · change ‖s y - s y‖ < ε
      rwa [sub_self, norm_zero]
  · change h (fst h e) - h (fst h e) ∈ Metric.ball (0 : T) δ
    rw [sub_self]
    exact Metric.mem_ball_self hδ
  · change snd h e + r (h (fst h e) - h (fst h e)) = snd h e
    rw [sub_self, hr0, add_zero]

instance [LocallyPathConnectedSpace Y] : LocallyPathConnectedSpace (Cover h) := by
  refine ⟨fun e ↦ Filter.hasBasis_self.2 fun O hO ↦ ?_⟩
  obtain ⟨V, g, hV, hg, -, heV, hge⟩ := exists_section e
  have := hV.locallyPathConnectedSpace
  have h1 : g ⁻¹' O ∈ 𝓝 ⟨fst h e, heV⟩ :=
    hg.continuous.continuousAt.preimage_mem_nhds (by rwa [hge])
  obtain ⟨W, ⟨hW, hWp⟩, hWO⟩ := (path_connected_basis _).mem_iff.1 h1
  refine ⟨g '' W, ?_, hWp.image hg.continuous, image_subset_iff.2 hWO⟩
  rw [← hge]
  exact hg.isOpenMap.image_mem_nhds hW

theorem noLocalCut (hY : NoLocalCut Y) : NoLocalCut (Cover h) := by
  intro e O hO
  obtain ⟨V, g, hV, hg, hfg, heV, hge⟩ := exists_section e
  have h1 : Subtype.val '' (g ⁻¹' O) ∈ 𝓝 (fst h e) :=
    hV.isOpenMap_subtypeVal.image_mem_nhds
      (hg.continuous.continuousAt.preimage_mem_nhds (by rwa [hge]))
  obtain ⟨U, hUO, hU, heU, hUp⟩ := hY _ _ h1
  have hUV : U ⊆ V := fun y hy ↦ by
    obtain ⟨y', -, rfl⟩ := hUO hy
    exact y'.property
  refine ⟨g '' (Subtype.val ⁻¹' U), ?_, hg.isOpenMap _ (hU.preimage continuous_subtypeVal),
    ⟨_, heU, hge⟩, ?_⟩
  · rintro _ ⟨y, hy, rfl⟩
    obtain ⟨y', hy', h2⟩ := hUO hy
    rwa [← Subtype.ext h2]
  · have h2 : g '' (Subtype.val ⁻¹' U) \ {e} = g '' (Subtype.val ⁻¹' (U \ {fst h e})) := by
      ext e'
      constructor
      · rintro ⟨⟨y, hy, rfl⟩, hne⟩
        refine ⟨y, ⟨hy, fun h3 ↦ hne ?_⟩, rfl⟩
        rw [mem_singleton_iff, ← hge]
        congr 1
        exact Subtype.ext h3
      · rintro ⟨y, ⟨hy, hne⟩, rfl⟩
        refine ⟨⟨y, hy, rfl⟩, fun h3 ↦ hne ?_⟩
        rw [mem_singleton_iff, ← hfg, show g y = e from h3]
    rw [h2]
    refine IsPreconnected.image ?_ g hg.continuous.continuousOn
    refine IsInducing.subtypeVal.isPreconnected_image.1 ?_
    rwa [Subtype.image_preimage_coe, inter_eq_right.2 (sdiff_subset.trans hUV)]

/-- Points have neighbourhoods that are disjoint from their translates. -/
theorem exists_disjoint (a : T) (ha : 2 • a = 0) (ha0 : a ≠ 0) (e : Cover h) :
    ∃ O ∈ 𝓝 e, ∀ e' ∈ O, swap a ha e' ∉ O := by
  obtain ⟨V, g, hV, hg, hfg, heV, hge⟩ := exists_section e
  refine ⟨range g, hge ▸ hg.isOpen_range.mem_nhds (mem_range_self _), ?_⟩
  rintro _ ⟨y, rfl⟩ ⟨y', hy'⟩
  have h1 : y' = y := Subtype.ext (by rw [← hfg y', hy', fst_swap, hfg])
  rw [h1] at hy'
  have h2 := congrArg (snd h) hy'
  rw [snd_swap] at h2
  exact ha0 (left_eq_add.1 h2)

end Cover

/-! ### Collars -/

/-- A point which is not a local cut point has a small closed neighbourhood with connected
complement and a connected collar. -/
theorem exists_collar {Z : Type*} [MetricSpace Z] [CompactSpace Z] [ConnectedSpace Z]
    [LocallyPathConnectedSpace Z] [Nontrivial Z] (hZ : NoLocalCut Z) (f : Z) {O : Set Z}
    (hO : O ∈ 𝓝 f) : ∃ D D₁ : Set Z, IsOpen D ∧ IsClosed D₁ ∧ D₁ ∈ 𝓝 f ∧ D₁ ⊆ D ∧ D ⊆ O ∧
      IsPreconnected (D \ D₁) ∧ IsPathConnected D₁ᶜ := by
  obtain ⟨U, hUO, hU, hfU, hUp⟩ := hZ f O hO
  obtain ⟨x₀, hx₀⟩ : (U \ {f}).Nonempty := by
    by_contra h
    have h1 : U = {f} := (sdiff_eq_empty.1 (not_nonempty_iff_eq_empty.1 h)).antisymm
      (singleton_subset_iff.2 hfU)
    have h2 : IsClopen ({f} : Set Z) := ⟨isClosed_singleton, h1 ▸ hU⟩
    obtain ⟨y, hy⟩ := exists_ne f
    exact hy ((h2.eq_univ (singleton_nonempty f)).symm.subset (mem_univ y))
  have hGo : IsOpen (U \ {f}) := hU.sdiff isClosed_singleton
  have hGp : IsPathConnected (U \ {f}) := hGo.isConnected_iff_isPathConnected.1 ⟨⟨x₀, hx₀⟩, hUp⟩
  obtain ⟨D₀, ⟨hD₀, hD₀c⟩, hD₀U⟩ := (closed_nhds_basis f).mem_iff.1 (hU.mem_nhds hfU)
  have hfr : frontier D₀ ⊆ U \ {f} := fun x hx ↦ by
    refine ⟨hD₀U (hD₀c.frontier_subset hx), fun h ↦ hx.2 ?_⟩
    rw [show x = f from h]
    exact mem_interior_iff_mem_nhds.2 hD₀
  -- the connected collar
  let W (n : ℕ) : Set Z := U ∩ {z | 1 / ((n : ℝ) + 1) < dist z f}
  have hW (n : ℕ) : IsOpen (W n) := hU.inter (isOpen_lt continuous_const (by fun_prop))
  have hWmono : Monotone W := fun a b hab z hz ↦ by
    have h1 : 1 / ((b : ℝ) + 1) ≤ 1 / ((a : ℝ) + 1) := Nat.one_div_le_one_div hab
    exact ⟨hz.1, lt_of_le_of_lt h1 hz.2⟩
  have hcov : insert x₀ (frontier D₀) ⊆ ⋃ n, pathComponentIn (W n) x₀ := by
    intro x hx
    have hxG : x ∈ U \ {f} := by
      rcases hx with rfl | hx
      exacts [hx₀, hfr hx]
    obtain ⟨p, hp⟩ := hGp.joinedIn x₀ hx₀ x hxG
    obtain ⟨t, -, ht⟩ := isCompact_univ.exists_isMinOn univ_nonempty
      (f := fun t : I ↦ dist (p t) f) (by fun_prop)
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (dist_pos.2 (hp t).2)
    exact mem_iUnion.2 ⟨n, p, fun t' ↦ ⟨(hp t').1, hn.trans_le (ht (mem_univ t'))⟩⟩
  obtain ⟨n, hn⟩ := (isClosed_frontier.isCompact.insert x₀).elim_directed_cover
    (fun n ↦ pathComponentIn (W n) x₀) (fun n ↦ (hW n).pathComponentIn _) hcov
    (Monotone.directed_le fun a b hab ↦ pathComponentIn_mono (hWmono hab))
  let V : Set Z := pathComponentIn (W n) x₀
  have hVo : IsOpen V := (hW n).pathComponentIn _
  have hVW : V ⊆ W n := pathComponentIn_subset
  have hxV : x₀ ∈ V := hn (mem_insert _ _)
  have hVp : IsPreconnected V :=
    (isPathConnected_pathComponentIn (hVW hxV)).isConnected.isPreconnected
  have hfrV : frontier D₀ ⊆ V := (subset_insert _ _).trans hn
  have hint {x : Z} (hx : x ∈ D₀) (hxV : x ∉ V) : x ∈ interior D₀ := by
    by_contra h
    exact hxV (hfrV ⟨subset_closure hx, h⟩)
  have hD₁c : IsClosed (D₀ \ V) := hD₀c.sdiff hVo
  refine ⟨interior D₀ ∪ V, D₀ \ V, isOpen_interior.union hVo, hD₁c, ?_, ?_, ?_, ?_, ?_⟩
  · refine Filter.mem_of_superset (Filter.inter_mem hD₀
      (Metric.ball_mem_nhds f (show 0 < 1 / ((n : ℝ) + 1) by positivity))) fun x hx ↦
      ⟨hx.1, fun h ↦ ?_⟩
    exact lt_asymm (hVW h).2 (Metric.mem_ball.1 hx.2)
  · exact fun x hx ↦ Or.inl (hint hx.1 hx.2)
  · exact union_subset ((interior_subset.trans hD₀U).trans hUO)
      (hVW.trans (inter_subset_left.trans hUO))
  · convert hVp using 1
    ext x
    constructor
    · rintro ⟨h | h, h'⟩
      · by_contra hxV
        exact h' ⟨interior_subset h, hxV⟩
      · exact h
    · exact fun h ↦ ⟨Or.inr h, fun h' ↦ h'.2 h⟩
  · have hC : IsOpen (D₀ \ V)ᶜ := hD₁c.isOpen_compl
    have hVC : V ⊆ (D₀ \ V)ᶜ := fun x hx h ↦ h.2 hx
    refine hC.isConnected_iff_isPathConnected.1 ⟨⟨x₀, hVC hxV⟩, ?_⟩
    have key (x : Z) (hx : x ∈ (D₀ \ V)ᶜ) : x ∈ connectedComponentIn (D₀ \ V)ᶜ x₀ := by
      by_contra hcon
      let W' := connectedComponentIn (D₀ \ V)ᶜ x
      have h1 : Disjoint W' V := by
        refine disjoint_left.2 fun y hy hyV ↦ hcon ?_
        have h2 := hVp.subset_connectedComponentIn hxV hVC hyV
        rw [connectedComponentIn_eq h2, ← connectedComponentIn_eq hy]
        exact mem_connectedComponentIn hx
      have h3 : W' ⊆ D₀ᶜ := fun y hy hyD ↦
        connectedComponentIn_subset _ _ hy ⟨hyD, disjoint_left.1 h1 hy⟩
      have h4 : IsOpen W' := hC.connectedComponentIn
      have h5 : IsClosed W' := by
        refine isClosed_of_closure_subset fun y hy ↦ ?_
        have h6 : y ∈ (D₀ \ V)ᶜ := fun h ↦ by
          obtain ⟨y', hy', hy2⟩ := mem_closure_iff.1 hy _ isOpen_interior (hint h.1 h.2)
          exact h3 hy2 (interior_subset hy')
        obtain ⟨y', hy', hy2⟩ := mem_closure_iff.1 hy _ hC.connectedComponentIn
          (mem_connectedComponentIn h6)
        change y ∈ connectedComponentIn _ _
        rw [connectedComponentIn_eq hy2, ← connectedComponentIn_eq hy']
        exact mem_connectedComponentIn h6
      have h7 := (IsClopen.eq_univ ⟨h5, h4⟩ ⟨x, mem_connectedComponentIn hx⟩).symm.subset
        (mem_univ x₀)
      exact disjoint_left.1 h1 h7 hxV
    rw [show (D₀ \ V)ᶜ = connectedComponentIn (D₀ \ V)ᶜ x₀ from
      Subset.antisymm key (connectedComponentIn_subset _ _)]
    exact isPreconnected_connectedComponentIn

end TopologyByExample.OpenProblems.Resolved.EvenCovers
