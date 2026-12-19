/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.SparseTwin004
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import Mathlib.Topology.GDelta.MetrizableSpace

/-!
# Adding a point at infinity to an embedded space

Let `j : Y → E` be an embedding of a space in a real normed space. The space `Ext j` is the
normalised image `NormInfinity.embed '' range j` together with the origin, the *point at infinity*:
a point of `Y` is near infinity when its image has large norm.

* `isGδ_extension`: adjoining infinity to a `G_δ` set gives a `G_δ` set, so `Ext j` is completely
  metrizable when `E` is complete and `range j` is `G_δ`.
* `punctured`: removing infinity gives back `Y`; `dense_insert_point_image`: a dense set of `Y`
  together with infinity is dense.
* `preconnectedSpace`: `Ext j` is connected when every nonempty clopen set of `Y` is unbounded
  under `j`; `hasDispersionPoint`: if moreover `Y` is totally disconnected, infinity is a
  dispersion point. A homeomorphism fixing infinity restricts to a homeomorphism of `Y` (`lift`);
  if every homeomorphism fixes infinity (as `fixes_dispersion_point` gives for a dispersion
  point), `Ext j` is not homogeneous and not countable dense homogeneous.
* `rigidSpace`, `abelianHomeomorphismGroup`: rigidity and commutativity pass from `Y` to `Ext j`.
* `exists_extend`: a homeomorphism of `Y` moving norms by a bounded amount extends to `Ext j`.
* `isClosedEmbedding_incl_comp`: a closed set of `Y` on which `j` is bounded stays closed.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Metric Function

namespace TopologyByExample.NormInfinityExtension

open NormInfinity

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Adjoining infinity to the normalised image of a `G_δ` set gives a `G_δ` set. -/
theorem isGδ_extension {s : Set E} (hs : IsGδ s) : IsGδ (extension s) := by
  obtain ⟨f, hfo, hsf⟩ := isGδ_iff_eq_iInter_nat.mp hs
  let F : ℕ → Set E := fun i ↦ closure s \ ⋂ k ∈ Iic i, f k
  have hF : ∀ i, IsClosed (F i) := fun i ↦
    isClosed_closure.sdiff ((finite_Iic i).isOpen_biInter fun k _ ↦ hfo k)
  let G : ℕ → Set (E × ℝ) := fun i ↦ (extension (F i))ᶜ ∪ ball 0 ((i : ℝ) + 1)⁻¹
  have hG : ∀ i, IsOpen (G i) := fun i ↦
    (isClosed_extension (hF i)).isOpen_compl.union isOpen_ball
  have heq : extension s = extension (closure s) ∩ ⋂ i, G i := by
    ext z
    constructor
    · rintro (rfl | ⟨x, hx, rfl⟩)
      · exact ⟨Or.inl rfl, mem_iInter.2 fun i ↦ Or.inr (mem_ball_self (by positivity))⟩
      · refine ⟨Or.inr ⟨x, subset_closure hx, rfl⟩, mem_iInter.2 fun i ↦ Or.inl ?_⟩
        rintro (h0 | ⟨y, hy, hxy⟩)
        · exact embed_ne_zero x h0
        · rw [embed_injective hxy] at hy
          rw [hsf] at hx
          exact hy.2 (mem_iInter₂.2 fun k _ ↦ mem_iInter.1 hx k)
    · rintro ⟨(rfl | ⟨x, hxc, rfl⟩), hGz⟩
      · exact Or.inl rfl
      · refine Or.inr ⟨x, ?_, rfl⟩
        rw [hsf]
        refine mem_iInter.2 fun n ↦ ?_
        obtain ⟨N, hN⟩ := exists_nat_one_div_lt (height_pos x)
        rcases mem_iInter.1 hGz (max n N) with h | h
        · by_contra hxn
          exact h (Or.inr ⟨x, ⟨hxc, fun hmem ↦ hxn (mem_iInter₂.1 hmem n (le_max_left n N))⟩,
            rfl⟩)
        · rw [mem_ball_zero_iff, norm_embed] at h
          have hle : (((max n N : ℕ) : ℝ) + 1)⁻¹ ≤ 1 / ((N : ℝ) + 1) := by
            rw [one_div]
            exact inv_anti₀ (by positivity)
              (add_le_add_left (by exact_mod_cast le_max_right n N) 1)
          linarith
  rw [heq]
  exact (isClosed_extension isClosed_closure).isGδ.inter (IsGδ.iInter_of_isOpen hG)

/-- Adjoining infinity to a separable set gives a separable set. -/
theorem isSeparable_extension {s : Set E} (hs : IsSeparable s) : IsSeparable (extension s) := by
  rw [extension, insert_eq]
  exact (countable_singleton _).isSeparable.union (hs.image continuous_embed)

variable {Y : Type*} (j : Y → E)

/-- The range of `j` together with a point at infinity. -/
abbrev Ext : Type _ := {z : E × ℝ // z ∈ extension (range j)}

/-- The point at infinity. -/
def point : Ext j := ⟨0, Or.inl rfl⟩

/-- The inclusion of `Y`. -/
def incl (y : Y) : Ext j := ⟨embed (j y), Or.inr ⟨j y, mem_range_self y, rfl⟩⟩

variable {j}

theorem incl_injective (hj : Injective j) : Injective (incl j) := fun _ _ h ↦
  hj (embed_injective (congrArg Subtype.val h))

theorem incl_ne_point (y : Y) : incl j y ≠ point j := fun h ↦
  embed_ne_zero _ (congrArg Subtype.val h)

theorem eq_point_or_incl (z : Ext j) : z = point j ∨ ∃ y, z = incl j y := by
  rcases z.property with hz | ⟨_, ⟨y, rfl⟩, he⟩
  · exact Or.inl (Subtype.ext hz)
  · exact Or.inr ⟨y, Subtype.ext he.symm⟩

theorem dist_incl_point (y : Y) : dist (incl j y) (point j) = height (j y) := by
  change dist (embed (j y)) 0 = _
  rw [dist_zero_right, norm_embed]

/-- A point of `Y` whose image has norm at least `r ≥ 0` is within `(1 + r)⁻¹` of infinity. -/
theorem dist_incl_point_le (y : Y) {r : ℝ} (hr : 0 ≤ r) (hry : r ≤ ‖j y‖) :
    dist (incl j y) (point j) ≤ (1 + r)⁻¹ := by
  rw [dist_incl_point, height]
  exact inv_anti₀ (by positivity) (by linarith)

theorem snd_ne_zero {z : Ext j} (hz : z ≠ point j) : z.val.2 ≠ 0 := by
  obtain h | ⟨y, rfl⟩ := eq_point_or_incl z
  · exact (hz h).elim
  · exact (height_pos (j y)).ne'

variable [TopologicalSpace Y]

theorem continuous_incl (hj : Continuous j) : Continuous (incl j) :=
  (continuous_embed.comp hj).subtype_mk _

/-- Recover the point of `range j` from a point other than infinity. -/
def pre (z : {z : Ext j // z ≠ point j}) : range j :=
  ⟨recover z.val.val, by
    obtain h | ⟨y, hy⟩ := eq_point_or_incl z.val
    · exact (z.property h).elim
    · rw [hy]; exact ⟨y, (recover_embed _).symm⟩⟩

omit [TopologicalSpace Y] in
theorem continuous_pre : Continuous (pre (j := j)) := by
  apply Continuous.subtype_mk
  apply continuous_iff_continuousAt.mpr
  intro z
  exact ((continuousAt_recover (snd_ne_zero z.property)).comp
    continuous_subtypeVal.continuousAt).comp continuous_subtypeVal.continuousAt

/-- Removing infinity gives back `Y`. -/
def punctured (hj : IsEmbedding j) : {z : Ext j // z ≠ point j} ≃ₜ Y where
  toFun z := hj.toHomeomorph.symm (pre z)
  invFun y := ⟨incl j y, incl_ne_point y⟩
  left_inv z := by
    have hjz : j (hj.toHomeomorph.symm (pre z)) = recover z.val.val := by
      have := congrArg Subtype.val (hj.toHomeomorph.apply_symm_apply (pre z))
      rwa [IsEmbedding.toHomeomorph_apply_coe] at this
    apply Subtype.ext
    apply Subtype.ext
    change embed (j (hj.toHomeomorph.symm (pre z))) = z.val.val
    rw [hjz]
    exact embed_recover (snd_ne_zero z.property) (norm_eq_of_mem_extension z.val.property)
  right_inv y := by
    apply hj.injective
    have := congrArg Subtype.val
      (hj.toHomeomorph.apply_symm_apply (pre ⟨incl j y, incl_ne_point y⟩))
    rw [IsEmbedding.toHomeomorph_apply_coe] at this
    rw [this]
    exact recover_embed _
  continuous_toFun := hj.toHomeomorph.symm.continuous.comp continuous_pre
  continuous_invFun := (continuous_incl hj.continuous).subtype_mk _

theorem punctured_symm_apply (hj : IsEmbedding j) (y : Y) :
    ((punctured hj).symm y).val = incl j y := rfl

theorem incl_punctured (hj : IsEmbedding j) (w : {z : Ext j // z ≠ point j}) :
    incl j (punctured hj w) = w.val := by
  rw [← punctured_symm_apply hj, Homeomorph.symm_apply_apply]

/-- The image of a dense set of `Y`, together with infinity, is dense. -/
theorem dense_insert_point_image (hj : Continuous j) {D : Set Y} (hD : Dense D) :
    Dense (insert (point j) (incl j '' D)) := by
  intro z
  obtain rfl | ⟨y, rfl⟩ := eq_point_or_incl z
  · exact subset_closure (mem_insert _ _)
  · exact closure_mono (subset_insert _ _)
      (image_closure_subset_closure_image (continuous_incl hj) ⟨y, hD y, rfl⟩)

/-! ### Connectedness and the dispersion point -/

/-- A clopen set of `Ext j` omitting infinity is empty, when nonempty clopen sets of `Y` are
unbounded. -/
theorem eq_empty_of_isClopen (hj : Continuous j)
    (hcl : ∀ U : Set Y, IsClopen U → U.Nonempty → ∀ R : ℝ, ∃ y ∈ U, R < ‖j y‖)
    {U : Set (Ext j)} (hU : IsClopen U) (hp : point j ∉ U) : U = ∅ := by
  apply eq_empty_of_forall_notMem
  intro z hz
  obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.mp hU.compl.isOpen (point j) hp
  obtain hzp | ⟨a, rfl⟩ := eq_point_or_incl z
  · exact hp (hzp ▸ hz)
  · obtain ⟨y, hy, hR⟩ := hcl (incl j ⁻¹' U) (hU.preimage (continuous_incl hj)) ⟨a, hz⟩ r⁻¹
    refine hball ?_ hy
    rw [mem_ball, dist_incl_point, height, inv_lt_comm₀ (by positivity) hr]
    linarith

theorem preconnectedSpace (hj : Continuous j)
    (hcl : ∀ U : Set Y, IsClopen U → U.Nonempty → ∀ R : ℝ, ∃ y ∈ U, R < ‖j y‖) :
    PreconnectedSpace (Ext j) := by
  apply preconnectedSpace_iff_clopen.mpr
  intro U hU
  by_cases hp : point j ∈ U
  · right
    have he := eq_empty_of_isClopen hj hcl hU.compl (by simpa using hp)
    exact compl_empty_iff.mp he
  · exact Or.inl (eq_empty_of_isClopen hj hcl hU hp)

/-- Removing infinity leaves a totally disconnected space. -/
theorem isTotallyDisconnected_compl_point (hj : IsEmbedding j) [TotallyDisconnectedSpace Y] :
    IsTotallyDisconnected ({point j}ᶜ : Set (Ext j)) := by
  apply totallyDisconnectedSpace_subtype_iff.mp
  constructor
  exact isTotallyDisconnected_of_image (punctured hj).continuous.continuousOn
    (punctured hj).injective (isTotallyDisconnected_of_totallyDisconnectedSpace _)

theorem hasDispersionPoint (hj : IsEmbedding j) [TotallyDisconnectedSpace Y]
    (hcl : ∀ U : Set Y, IsClopen U → U.Nonempty → ∀ R : ℝ, ∃ y ∈ U, R < ‖j y‖) :
    HasDispersionPoint (Ext j) :=
  { toPreconnectedSpace := preconnectedSpace hj.continuous hcl
    exists_point := ⟨point j, isTotallyDisconnected_compl_point hj⟩ }

omit [TopologicalSpace Y] in
theorem nontrivial [Nonempty Y] : Nontrivial (Ext j) :=
  ⟨⟨point j, incl j (Classical.arbitrary Y), (incl_ne_point _).symm⟩⟩

/-! ### Homeomorphisms -/

/-- The homeomorphism of `Y` induced by a homeomorphism fixing infinity. -/
def lift (hj : IsEmbedding j) (h : Ext j ≃ₜ Ext j) (hp : h (point j) = point j) : Y ≃ₜ Y :=
  (punctured hj).symm.trans
    ((h.subtype fun _ ↦ (h.injective.ne_iff' hp).symm).trans (punctured hj))

theorem incl_lift (hj : IsEmbedding j) (h : Ext j ≃ₜ Ext j) (hp : h (point j) = point j) (y : Y) :
    incl j (lift hj h hp y) = h (incl j y) :=
  incl_punctured hj _

theorem rigidSpace (hj : IsEmbedding j) (hfix : ∀ h : Ext j ≃ₜ Ext j, h (point j) = point j)
    (hY : RigidSpace Y) : RigidSpace (Ext j) := by
  refine ⟨fun h ↦ Homeomorph.ext fun z ↦ ?_⟩
  obtain rfl | ⟨y, rfl⟩ := eq_point_or_incl z
  · exact hfix h
  · rw [← incl_lift hj h (hfix h), hY.out (lift hj h (hfix h))]
    rfl

theorem abelianHomeomorphismGroup (hj : IsEmbedding j)
    (hfix : ∀ h : Ext j ≃ₜ Ext j, h (point j) = point j) (hY : AbelianHomeomorphismGroup Y) :
    AbelianHomeomorphismGroup (Ext j) := by
  refine ⟨fun f g ↦ Homeomorph.ext fun z ↦ ?_⟩
  obtain rfl | ⟨y, rfl⟩ := eq_point_or_incl z
  · change g (f (point j)) = f (g (point j))
    rw [hfix f, hfix g, hfix f]
  · change g (f (incl j y)) = f (g (incl j y))
    rw [← incl_lift hj f (hfix f), ← incl_lift hj g (hfix g), ← incl_lift hj g (hfix g),
      ← incl_lift hj f (hfix f)]
    have := congrArg (fun k : Y ≃ₜ Y ↦ k y) (hY.out (lift hj f (hfix f)) (lift hj g (hfix g)))
    exact congrArg (incl j) this

omit [TopologicalSpace Y] in
theorem homeomorphismFixedPointProperty (hfix : ∀ h : Ext j ≃ₜ Ext j, h (point j) = point j) :
    HomeomorphismFixedPointProperty (Ext j) :=
  ⟨fun h ↦ ⟨point j, hfix h⟩⟩

omit [TopologicalSpace Y] in
theorem not_homogeneousSpace [Nonempty Y] (hfix : ∀ h : Ext j ≃ₜ Ext j, h (point j) = point j) :
    ¬HomogeneousSpace (Ext j) := by
  intro hh
  obtain ⟨h, hh⟩ := hh.out (point j) (incl j (Classical.arbitrary Y))
  exact incl_ne_point _ ((hfix h).symm.trans hh).symm

omit [TopologicalSpace Y] in
theorem not_countableDenseHomogeneousSpace [SeparableSpace (Ext j)] [PreconnectedSpace (Ext j)]
    [Nontrivial (Ext j)] (hfix : ∀ h : Ext j ≃ₜ Ext j, h (point j) = point j) :
    ¬CountableDenseHomogeneousSpace (Ext j) := by
  intro hc
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense (Ext j)
  have hne : NeBot (𝓝[≠] point j) := by
    rw [← mem_closure_iff_nhdsWithin_neBot]
    by_contra hcl
    have hcl' : IsClopen ({point j} : Set (Ext j)) := by
      refine ⟨isClosed_singleton, ?_⟩
      have heq : closure ({point j}ᶜ : Set (Ext j)) = {point j}ᶜ :=
        Subset.antisymm (fun z hz hzp ↦ hcl (hzp ▸ hz)) subset_closure
      exact isClosed_compl_iff.mp (heq ▸ isClosed_closure)
    obtain ⟨a, b, hab⟩ := exists_pair_ne (Ext j)
    rcases isClopen_iff.mp hcl' with h | h
    · exact (singleton_nonempty _).ne_empty h
    · exact hab ((h ▸ mem_univ a : a ∈ ({point j} : Set (Ext j))).trans
        (h ▸ mem_univ b : b ∈ ({point j} : Set (Ext j))).symm)
  have hD₁ : Dense (D \ {point j}) := hDd.sdiff_singleton (point j)
  obtain ⟨h, hh⟩ := hc.out (D \ {point j}) (insert (point j) (D \ {point j}))
    (hDc.mono sdiff_subset) hD₁ ((hDc.mono sdiff_subset).insert _)
    (hD₁.mono (subset_insert _ _))
  obtain ⟨d, hd, hdp⟩ : point j ∈ h '' (D \ {point j}) := hh ▸ mem_insert _ _
  exact hd.2 (h.injective (hdp.trans (hfix h).symm))

open scoped Classical in
/-- A homeomorphism of `Y` changing norms by a bounded amount extends to `Ext j`. -/
def extendFun (hj : IsEmbedding j) (g : Y ≃ₜ Y) (z : Ext j) : Ext j :=
  if hz : z = point j then point j else incl j (g (punctured hj ⟨z, hz⟩))

theorem extendFun_point (hj : IsEmbedding j) (g : Y ≃ₜ Y) :
    extendFun hj g (point j) = point j := by
  unfold extendFun
  split_ifs with h
  · rfl
  · exact (h rfl).elim

theorem extendFun_incl (hj : IsEmbedding j) (g : Y ≃ₜ Y) (y : Y) :
    extendFun hj g (incl j y) = incl j (g y) := by
  unfold extendFun
  split_ifs with h
  · exact (incl_ne_point y h).elim
  · congr 2
    exact (punctured hj).apply_symm_apply y

theorem continuous_extendFun (hj : IsEmbedding j) (g : Y ≃ₜ Y)
    (hg : ∀ y, ‖j y‖ ≤ ‖j (g y)‖ + 1) : Continuous (extendFun hj g) := by
  apply continuous_iff_continuousAt.mpr
  intro z
  obtain rfl | ⟨y, rfl⟩ := eq_point_or_incl z
  · rw [Metric.continuousAt_iff]
    intro ε hε
    refine ⟨(2 + ε⁻¹)⁻¹, by positivity, fun {z'} hz' ↦ ?_⟩
    rw [extendFun_point]
    obtain rfl | ⟨y', rfl⟩ := eq_point_or_incl z'
    · rw [extendFun_point, dist_self]; exact hε
    · rw [extendFun_incl, dist_incl_point, height]
      rw [dist_incl_point, height, inv_lt_inv₀ (by positivity) (by positivity)] at hz'
      rw [inv_lt_comm₀ (by positivity) hε]
      linarith [hg y']
  · have hcont : ContinuousOn (extendFun hj g) ({point j}ᶜ : Set (Ext j)) := by
      rw [continuousOn_iff_continuous_domRestrict]
      have : ({point j}ᶜ : Set (Ext j)).domRestrict (extendFun hj g) =
          fun w ↦ incl j (g (punctured hj ⟨w.val, w.property⟩)) := by
        funext w
        change extendFun hj g w.val = _
        unfold extendFun
        split_ifs with h
        · exact (w.property h).elim
        · rfl
      rw [this]
      exact (continuous_incl hj.continuous).comp (g.continuous.comp
        ((punctured hj).continuous.comp (continuous_subtypeVal.subtype_mk _)))
    exact hcont.continuousAt (isOpen_compl_singleton.mem_nhds (incl_ne_point y))

theorem extendFun_symm (hj : IsEmbedding j) (g : Y ≃ₜ Y) (z : Ext j) :
    extendFun hj g.symm (extendFun hj g z) = z := by
  obtain rfl | ⟨y, rfl⟩ := eq_point_or_incl z
  · rw [extendFun_point, extendFun_point]
  · rw [extendFun_incl, extendFun_incl, Homeomorph.symm_apply_apply]

/-- The extension of a homeomorphism of `Y` changing norms by a bounded amount. -/
def extend (hj : IsEmbedding j) (g : Y ≃ₜ Y) (hg : ∀ y, ‖j y‖ ≤ ‖j (g y)‖ + 1)
    (hg' : ∀ y, ‖j y‖ ≤ ‖j (g.symm y)‖ + 1) : Ext j ≃ₜ Ext j where
  toFun := extendFun hj g
  invFun := extendFun hj g.symm
  left_inv := extendFun_symm hj g
  right_inv z := by simpa using extendFun_symm hj g.symm z
  continuous_toFun := continuous_extendFun hj g hg
  continuous_invFun := continuous_extendFun hj g.symm hg'

theorem extend_incl (hj : IsEmbedding j) (g : Y ≃ₜ Y) (hg : ∀ y, ‖j y‖ ≤ ‖j (g y)‖ + 1)
    (hg' : ∀ y, ‖j y‖ ≤ ‖j (g.symm y)‖ + 1) (y : Y) :
    extend hj g hg hg' (incl j y) = incl j (g y) :=
  extendFun_incl hj g y

/-! ### Closed subspaces -/

/-- A closed subspace of `Y` on which `j` is bounded is a closed subspace of `Ext j`. -/
theorem isClosedEmbedding_incl_comp (hj : IsEmbedding j) {Z : Type*} [TopologicalSpace Z]
    {f : Z → Y} (hf : IsClosedEmbedding f) {C : ℝ} (hC : ∀ z, ‖j (f z)‖ ≤ C) :
    IsClosedEmbedding (incl j ∘ f) := by
  refine ⟨IsEmbedding.subtypeVal.comp ((punctured hj).symm.isEmbedding.comp hf.isEmbedding), ?_⟩
  refine isClosed_of_closure_subset fun z hz ↦ ?_
  obtain rfl | ⟨y, rfl⟩ := eq_point_or_incl z
  · exfalso
    obtain ⟨_, ⟨w, rfl⟩, hb⟩ := Metric.mem_closure_iff.mp hz (2 + |C|)⁻¹ (by positivity)
    rw [dist_comm, comp_apply, dist_incl_point, height,
      inv_lt_inv₀ (by positivity) (by positivity)] at hb
    linarith [hC w, le_abs_self C]
  · have hc : ContinuousAt (fun z : Ext j ↦ recover z.val) (incl j y) :=
      (continuousAt_recover (snd_ne_zero (incl_ne_point y))).comp continuous_subtypeVal.continuousAt
    have h1 := mem_closure_image hc hz
    have himg : (fun z : Ext j ↦ recover z.val) '' range (incl j ∘ f) = j '' range f := by
      ext x
      simp only [mem_image, mem_range, comp_apply, exists_exists_eq_and]
      constructor
      · rintro ⟨w, rfl⟩; exact ⟨w, (recover_embed _).symm⟩
      · rintro ⟨w, rfl⟩; exact ⟨w, recover_embed _⟩
    rw [himg] at h1
    change recover (embed (j y)) ∈ _ at h1
    rw [recover_embed, ← mem_preimage, ← hj.closure_eq_preimage_closure_image,
      hf.isClosed_range.closure_eq] at h1
    obtain ⟨w, rfl⟩ := h1
    exact ⟨w, rfl⟩

end TopologyByExample.NormInfinityExtension
