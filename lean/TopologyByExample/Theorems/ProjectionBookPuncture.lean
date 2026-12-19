/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionBookFlow
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.HomologyPairs
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# Why every filling of a page boundary reaches the wall

For each interior point off the common radius, take the difference from that
point in disk coordinates, divided by the same difference on the common radius
at the same height. The ratio is one on the seam and has the prescribed point
as its only zero. On the boundary it is the identity. A compact filling of the
boundary must therefore contain all such points and hence the common radius.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter
open scoped unitInterval
noncomputable section
namespace TopologyByExample.IndependentProjection.Book

open Fan Fan.Space Bouquet LocalHomotopy
variable {X : Type} [TopologicalSpace X] (f : C(Circle, X))

private def difference (u : Circle) (t : I) (z : Circle) (r : I) : ℂ :=
  (((1 - r.val) * t.val : ℝ) : ℂ) * z - ((r.val * (1 - t.val) : ℝ) : ℂ) * u

private theorem difference_zero {u z : Circle} {r t : I} (ht : 0 < t.val)
    (ht' : t.val < 1) (h : difference u t z r = 0) : r = t ∧ z = u := by
  unfold difference at h
  have e := sub_eq_zero.mp h
  have en := congrArg norm e
  simp only [norm_mul, Complex.norm_real, Real.norm_eq_abs,
    abs_of_nonneg (sub_nonneg.mpr r.prop.2), abs_of_nonneg ht.le,
    abs_of_nonneg r.prop.1, abs_of_nonneg (sub_nonneg.mpr ht'.le),
    Circle.norm_coe, mul_one] at en
  have ert : r = t := Subtype.ext (by linarith)
  rw [en] at e
  subst r
  exact ⟨rfl, Circle.coe_injective (mul_left_cancel₀
    (Complex.ofReal_ne_zero.mpr (mul_pos ht (sub_pos.mpr ht')).ne') e)⟩

/-- Each page boundary has the same parametrisation by the circle. -/
def bottom (n : ℕ) : C(Circle, Space f) :=
  ⟨fun z ↦ page f (arm n z) 0, (continuous_page f).comp
    ((continuous_arm n).prodMk continuous_const)⟩

private theorem detector (n : ℕ) (u : Circle) (hu : u ≠ 1) (t : I)
    (ht : 0 < t.val) (ht' : t.val < 1) :
    ∃ F : C(Space f, ℂ), (∀ z, F (bottom f n z) = (z : ℂ)) ∧
      ∀ y, F y = 0 → y = page f (arm n u) t := by
  have dn (r : I) : difference u t 1 r ≠ 0 :=
    fun h ↦ hu (difference_zero ht ht' h).2.symm
  let D (p : E × I) := difference u t (retract n p.1) p.2 / difference u t 1 p.2
  have hd : Continuous D := by
    have hr := continuous_retract (P := univ) (o := (1 : Circle)) le_rfl n
    unfold D
    refine Continuous.div (f := fun p : E × I ↦ difference u t (retract n p.1) p.2)
      (g := fun p : E × I ↦ difference u t 1 p.2) ?_ ?_ (fun p ↦ dn p.2)
    · unfold difference
      have : Continuous (fun p : E × I ↦ ((retract n p.1 : Circle) : ℂ)) :=
        (continuous_subtypeVal : Continuous (fun z : Circle ↦ (z : ℂ))).comp
          (hr.comp continuous_fst)
      fun_prop
    · unfold difference
      fun_prop
  have hs (p : E × I) (hp : p ∈ seam) : D p = 1 := by
    unfold D
    apply (div_eq_one_iff_eq (dn p.2)).mpr
    rcases hp with h | h
    · rw [h]
      rfl
    · simp [difference, h]
  let F : C(Space f, ℂ) := ⟨Attach.paste (fun _ ↦ 1) D,
    Attach.continuous_paste hs continuous_const hd⟩
  have hF (p : E × I) : F (Attach.join _ _ p) = D p :=
    Attach.paste_join (f := fun _ ↦ (1 : ℂ)) hs p
  refine ⟨F, ?_, ?_⟩
  · intro z
    change F (Attach.join _ _ (arm n z, 0)) = _
    rw [hF, div_eq_iff (dn 0)]
    simp [difference, mul_comm]
  · apply Attach.cases
    · exact fun _ h ↦ (one_ne_zero h).elim
    · rintro ⟨e, r⟩ he
      rw [hF] at he
      have hz := (div_eq_zero_iff.mp he).resolve_right (dn r)
      obtain ⟨rfl, h⟩ := difference_zero ht ht' hz
      obtain ⟨m, z, rfl⟩ := covered e
      by_cases hnm : n = m
      · subst m
        rw [retract_arm] at h
        subst z
        rfl
      · rw [retract_other hnm] at h
        exact (hu h.symm).elim

private theorem essential_loop [PathConnectedSpace X] (hn : ¬ SimplyConnectedSpace X) :
    ∃ x : X, ∃ p : Path x x, ¬ p.Homotopic (Path.refl x) := by
  by_contra! h
  exact hn (simply_connected_iff_loops_nullhomotopic.mpr ⟨inferInstance, h⟩)

private theorem filling {U : Set X} (hs : SimplyConnectedSpace U) (i : C(Circle, X))
    (hi : ∀ z, i z ∈ U) : ∃ V ⊆ U, IsCompact V ∧
      ∀ F : C(X, ℂ), (∀ z, F (i z) = (z : ℂ)) → ∃ y ∈ V, F y = 0 := by
  obtain ⟨x, p, hp⟩ := essential_loop CWManifolds.circle_not_simplyConnected
  let g : C(Circle, U) := ⟨fun z ↦ ⟨i z, hi z⟩, i.continuous.subtype_mk _⟩
  obtain ⟨H⟩ := SimplyConnectedSpace.paths_homotopic (p.map g.continuous) (Path.refl (g x))
  let L (a : I × I) : X := (H a).val
  have hl : Continuous L := continuous_subtypeVal.comp H.continuous
  refine ⟨range L, range_subset_iff.mpr (fun a ↦ (H a).prop), isCompact_range hl, ?_⟩
  intro F hF
  by_contra! h
  have hn (a : I × I) : (‖F (L a)‖ : ℂ) ≠ 0 :=
    Complex.ofReal_ne_zero.mpr (norm_ne_zero_iff.mpr (h _ (mem_range_self a)))
  let G (a : I × I) : Circle := ⟨F (L a) / (‖F (L a)‖ : ℂ), by
    apply mem_sphere_zero_iff_norm.mpr
    rw [norm_div, Complex.norm_real, Real.norm_eq_abs,
      abs_of_nonneg (norm_nonneg _), div_self (norm_ne_zero_iff.mpr (h _ (mem_range_self a)))]⟩
  have hg (a : I × I) (z : Circle) (he : H a = g z) : G a = z := by
    apply Circle.coe_injective
    have hz : L a = i z := congrArg Subtype.val he
    change F (L a) / (‖F (L a)‖ : ℂ) = _
    simp [hz, hF]
  apply hp
  refine ⟨{
    toFun := G
    continuous_toFun := (((F.continuous.comp hl).div
      (F.continuous.comp hl).norm.ofReal hn)).subtype_mk _
    map_zero_left := fun t ↦ hg _ (p t) (H.apply_zero t)
    map_one_left := fun t ↦ hg _ x (H.apply_one t)
    prop' := fun t r hr ↦ hg _ (p r) (H.eq_fst t hr) }⟩

private theorem bottom_in {U : Set (Space f)} (h : U ∈ 𝓝 (wall f 1)) :
    ∃ n : ℕ, ∀ z, bottom f n z ∈ U := by
  obtain ⟨W, hw, ho, hc⟩ := mem_nhds_iff.mp h
  have hopen := ho.preimage ((continuous_page f).comp
    (continuous_id.prodMk (continuous_const (y := (0 : I)))))
  have hh : hub ∈ (fun e ↦ page f e 0) ⁻¹' W := by
    rw [mem_preimage, page_seam f (Or.inl rfl), circle_zero]
    exact hc
  obtain ⟨n, hn⟩ := (hopen.2 hh).2.exists
  exact ⟨n, fun z ↦ hw (hn (mem_univ z))⟩

private theorem wall_in [T2Space X] {U : Set (Space f)} (h : U ∈ 𝓝 (wall f 1))
    (hs : SimplyConnectedSpace U) (t : I) : wall f (unitToCircle t) ∈ U := by
  by_cases ht : t = 0
  · rw [ht, circle_zero]
    exact mem_of_mem_nhds h
  by_cases ht' : t = 1
  · rw [ht', circle_one]
    exact mem_of_mem_nhds h
  have hlo : 0 < t.val := lt_of_le_of_ne t.prop.1 fun he ↦ ht (Subtype.ext he.symm)
  have hhi : t.val < 1 := lt_of_le_of_ne t.prop.2 fun he ↦ ht' (Subtype.ext he)
  obtain ⟨n, hn⟩ := bottom_in f h
  obtain ⟨V, hv, hc, hf⟩ := filling hs (bottom f n) hn
  let k (z : Circle) := page f (arm n z) t
  have hk : Continuous k := (continuous_page f).comp ((continuous_arm n).prodMk continuous_const)
  have hmem (u : Circle) (hu : u ≠ 1) : k u ∈ V := by
    obtain ⟨F, hF, hz⟩ := detector f n u hu t hlo hhi
    obtain ⟨y, hy, he⟩ := hf F hF
    rw [hz y he] at hy
    exact hy
  suffices k 1 ∈ V by
    simpa only [k, arm_root, page_seam f (Or.inl rfl)] using hv this
  by_contra hm
  have he : k ⁻¹' Vᶜ = {1} := by
    ext z
    exact ⟨fun h ↦ by_contra fun hz ↦ h (hmem _ hz), by rintro rfl; exact hm⟩
  have hcl : IsClopen ({1} : Set Circle) :=
    ⟨isClosed_singleton, he ▸ hc.isClosed.isOpen_compl.preimage hk⟩
  have ha : (-1 : Circle) ≠ 1 := by
    intro h
    have := congrArg ((↑) : Circle → ℂ) h
    norm_num at this
  let a := (-1 : Circle)
  exact ha (show a ∈ ({1} : Set Circle) by
    rw [(isClopen_iff.mp hcl).resolve_left (singleton_nonempty _).ne_empty]
    trivial)

/-- An essential attaching loop obstructs every simply connected neighbourhood
of the foot of the wall. -/
theorem not_weak [T2Space X] {x : X} (p : Path x x) (hp : ¬ p.Homotopic (Path.refl x))
    (he : ∀ t, f (unitToCircle t) = p t) : ¬ WeakLocalSimple (Space f) := by
  intro hw
  obtain ⟨U, h, hs⟩ := hw (wall f 1)
  let y : U := ⟨wall f 1, mem_of_mem_nhds h⟩
  let q : Path y y := {
    toFun := fun t ↦ ⟨wall f (unitToCircle t), wall_in f h hs t⟩
    continuous_toFun := ((continuous_wall f).comp continuous_unitToCircle).subtype_mk _
    source' := Subtype.ext (congrArg (wall f) circle_zero)
    target' := Subtype.ext (congrArg (wall f) circle_one) }
  let g : C(U, X) := ⟨fun a ↦ project f a.val, (project f).continuous.comp continuous_subtypeVal⟩
  have hg (t : I) : g (q t) = p t := (project_wall f _).trans (he t)
  refine hp (LocalHomotopy.loop_map q p g ?_ (SimplyConnectedSpace.paths_homotopic _ _)
    (fun t ↦ (hg t).symm))
  rw [← q.source, hg, p.source]

/-- A book can be attached to every nonsimply connected path connected Hausdorff
space so as to destroy weak local simple connectivity. -/
theorem exists_not_weak [PathConnectedSpace X] [T2Space X] (hn : ¬ SimplyConnectedSpace X) :
    ∃ f : C(Circle, X), ¬ WeakLocalSimple (Space f) := by
  obtain ⟨x, p, hp⟩ := essential_loop hn
  obtain ⟨f, hf⟩ := LocalHomotopy.factor_loop p
  exact ⟨f, not_weak f p hp hf⟩

end TopologyByExample.IndependentProjection.Book
