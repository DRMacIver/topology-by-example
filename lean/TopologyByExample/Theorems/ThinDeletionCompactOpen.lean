/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.ThinDeletionDense
public import TopologyByExample.Spaces.ThinDeletionDiscrete
public import TopologyByExample.Spaces.ThinDeletionHomogeneous
public import TopologyByExample.Spaces.ThinDeletionLift
public import TopologyByExample.Theorems.HomeomorphismGroupBoost
public import TopologyByExample.Theorems.PolishCutLine
public import TopologyByExample.Theorems.TinyBundle021
import Mathlib.Tactic.TypeStar

/-!
# Failure of the compact-open group property for bounded nowhere dense deletions

Every bounded nowhere dense deletion refinement of a crowded Hausdorff space is anticompact, so its
compact-open homeomorphism topology agrees with the topology of pointwise convergence. Whenever the
underlying space is strongly locally homogeneous and remains connected after removing any finite set
of points (in particular for the Euclidean plane `ℝ × ℝ` and the 2-torus `Circle × Circle`), finite
pointwise tests can be bypassed by lifted autohomeomorphisms, showing that composition fails to be
continuous at the identity.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function
open scoped unitInterval

namespace TopologyByExample.ThinDeletion

open Cardinal HomeoGroups IdealRefinement

section FiniteComplementHomogeneity

/-- On a connected `T₁` strongly locally homogeneous space whose finite complements remain
preconnected, autohomeomorphisms fixing a finite set `F` act transitively on `Fᶜ`. -/
theorem exists_homeomorph_fixing_finset {X : Type*} [TopologicalSpace X] [T1Space X]
    (hslh : StronglyLocallyHomogeneousSpace X)
    (hconn : ∀ F : Finset X, PreconnectedSpace ({p : X | p ∉ F} : Set X))
    (F : Finset X) {a b : X} (ha : a ∉ F) (hb : b ∉ F) :
    ∃ f : X ≃ₜ X, f a = b ∧ ∀ p ∈ F, f p = p := by
  let O : Set X := {p : X | p ∉ F}
  have hOo : IsOpen O := F.finite_toSet.isClosed.isOpen_compl
  let Rel (u v : O) : Prop := ∃ f : X ≃ₜ X, f u.val = v.val ∧ ∀ p ∈ F, f p = p
  have hrefl (u : O) : Rel u u := ⟨Homeomorph.refl X, rfl, fun _ _ ↦ rfl⟩
  have hsymm {u v : O} : Rel u v → Rel v u := fun ⟨f, hf, hfix⟩ ↦
    ⟨f.symm, f.symm_apply_eq.mpr hf.symm, fun p hp ↦ f.symm_apply_eq.mpr (hfix p hp).symm⟩
  have htrans {u v w : O} : Rel u v → Rel v w → Rel u w :=
    fun ⟨f, hf, hfixf⟩ ⟨g, hg, hfixg⟩ ↦
      ⟨f.trans g, by simp [hf, hg], fun p hp ↦ by simp [hfixf p hp, hfixg p hp]⟩
  have hopen (u : O) : IsOpen {v : O | Rel u v} := by
    refine isOpen_iff_forall_mem_open.mpr fun v hv ↦ ?_
    obtain ⟨U, hUo, hvU, hUO, hmove⟩ := hslh.out v.val O hOo v.property
    refine ⟨Subtype.val ⁻¹' U, fun w hw ↦ ?_, hUo.preimage continuous_subtypeVal, hvU⟩
    obtain ⟨g, hg, hfixU⟩ := hmove v.val hvU w.val hw
    refine htrans hv ⟨g, hg, fun p hp ↦ hfixU p fun hpU ↦ (hUO hpU) hp⟩
  let u₀ : O := ⟨a, ha⟩
  let v₀ : O := ⟨b, hb⟩
  have hclopen : IsClopen {v : O | Rel u₀ v} := by
    refine ⟨?_, hopen u₀⟩
    rw [← isOpen_compl_iff]
    refine isOpen_iff_forall_mem_open.mpr fun w hw ↦ ⟨{v : O | Rel w v}, fun z hz hn ↦ ?_,
      hopen w, hrefl w⟩
    exact hw (htrans hn (hsymm hz))
  have hne : ({v : O | Rel u₀ v}).Nonempty := ⟨u₀, hrefl u₀⟩
  have : PreconnectedSpace O := hconn F
  have huniv : {v : O | Rel u₀ v} = Set.univ := hclopen.eq_univ hne
  have hmem : v₀ ∈ ({v : O | Rel u₀ v} : Set O) := huniv.symm ▸ mem_univ v₀
  exact hmem

/-- General failure of the compact-open group property for nowhere dense deletion refinements. -/
theorem not_compactOpenHomeoGroup_of_slh_compl {X : Type} [TopologicalSpace X]
    [T2Space X] [PerfectSpace X] [Nonempty X] (hslh : StronglyLocallyHomogeneousSpace X)
    (hconn : ∀ F : Finset X, PreconnectedSpace ({p : X | p ∉ F} : Set X))
    (κ : Cardinal.{0}) : ¬CompactOpenHomeoGroup (Space X κ) := by
  classical
  have _ : AnticompactSpace (Space X κ) := anticompact
  have _ : T2Space (Space X κ) := ⟨fun a b hab ↦ by
    obtain ⟨U, V, hUo, hVo, ha, hb, hUV⟩ := t2_separation (toBase.injective.ne hab)
    exact ⟨toBase ⁻¹' U, toBase ⁻¹' V, hUo.preimage continuous_toBase,
      hVo.preimage continuous_toBase, ha, hb, hUV.preimage toBase⟩⟩
  let x₀ : X := Classical.arbitrary X
  have hinfX : Infinite X := by
    by_contra hfin
    rw [not_infinite_iff_finite] at hfin
    exact not_isOpen_singleton x₀ (discreteTopology_iff_isOpen_singleton.mp inferInstance x₀)
  obtain ⟨y₁, hy₁⟩ := exists_ne x₀
  obtain ⟨U₀, E₀, hU₀, hE₀, hx₀U₀, hy₁E₀, hUE⟩ := t2_separation hy₁.symm
  let x : Space X κ := toBase.symm x₀
  let U : Set (Space X κ) := toBase ⁻¹' U₀
  have hUo : IsOpen U := hU₀.preimage continuous_toBase
  have hxU : x ∈ U := by simpa [x, U] using hx₀U₀
  intro hcg
  let : TopologicalSpace (Space X κ ≃ₜ Space X κ) := compactOpenHomeoTopology (Space X κ)
  let B := Homeomorph.toContinuousMap ⁻¹' {f : C(Space X κ, Space X κ) | MapsTo f {x} U}
  have ho : IsOpen B :=
    (ContinuousMap.isOpen_setOfPred_mapsTo isCompact_singleton hUo).preimage continuous_induced_dom
  have hc := ho.preimage hcg.continuous_comp
  rw [isOpen_prod_iff] at hc
  obtain ⟨A, D, hA, hD, ha, hd', sub⟩ :=
    hc (Homeomorph.refl (Space X κ)) (Homeomorph.refl (Space X κ)) (by simp [B, MapsTo, hxU])
  obtain ⟨S, hs, he⟩ := isOpen_induced_iff.mp (hA.inter hD)
  have hi : Homeomorph.refl (Space X κ) ∈ A ∩ D := ⟨ha, hd'⟩
  rw [← he] at hi
  obtain ⟨K, V, hK, hV, hxV, test⟩ := compactOpenControl x hs hi
  have hKfin : K.Finite := AnticompactSpace.finite_of_isCompact K hK
  let P : Finset X := (hKfin.image toBase).toFinset
  have hx₀P : ∀ y ∈ K, toBase y = x₀ ∨ toBase y ∈ P.erase x₀ := fun y hy ↦ by
    by_cases hyx : toBase y = x₀
    · exact .inl hyx
    · exact .inr (Finset.mem_erase.mpr ⟨hyx,
        (hKfin.image toBase).mem_toFinset.mpr ⟨y, hy, rfl⟩⟩)
  obtain ⟨V₀, hV₀, hV₀ne, hV₀V⟩ := inside hV ⟨x, hxV⟩
  have hV₀inf : V₀.Infinite := by
    by_contra hfin
    rw [Set.not_infinite] at hfin
    obtain ⟨z₀, hz₀⟩ := hV₀ne
    have hiso : IsOpen ({z₀} : Set X) := by
      have hc' : IsClosed (V₀ \ {z₀}) := (hfin.subset sdiff_subset).isClosed
      have heq : ({z₀} : Set X) = V₀ \ (V₀ \ {z₀}) := by
        ext w
        refine ⟨fun hw ↦ ?_, fun ⟨hw1, hw2⟩ ↦ by_contra fun hne ↦ hw2 ⟨hw1, hne⟩⟩
        rw [mem_singleton_iff] at hw
        exact ⟨hw ▸ hz₀, fun ⟨_, hne⟩ ↦ hne hw⟩
      rw [heq]
      exact hV₀.sdiff hc'
    obtain ⟨w, hw1, hw2⟩ := (PerfectSpace.not_isolated z₀).nonempty_of_mem
      (inter_mem (nhdsWithin_le_nhds (hiso.mem_nhds rfl)) self_mem_nhdsWithin)
    exact hw2 hw1
  obtain ⟨y₀, hy₀V₀, hy₀_not⟩ :=
    (hV₀inf.sdiff (insert x₀ P : Finset X).finite_toSet).nonempty
  have hy₀x₀ : y₀ ≠ x₀ := fun h ↦ hy₀_not (by simp [h])
  have hy₀P : y₀ ∉ P := fun h ↦ hy₀_not (Finset.mem_insert_of_mem h)
  have hE₀inf : E₀.Infinite := by
    by_contra hfin
    rw [Set.not_infinite] at hfin
    have hc' : IsClosed (E₀ \ {y₁}) := (hfin.subset sdiff_subset).isClosed
    have heq : ({y₁} : Set X) = E₀ \ (E₀ \ {y₁}) := by
      ext w
      refine ⟨fun hw ↦ ?_, fun ⟨hw1, hw2⟩ ↦ by_contra fun hne ↦ hw2 ⟨hw1, hne⟩⟩
      rw [mem_singleton_iff] at hw
      exact ⟨hw ▸ hy₁E₀, fun ⟨_, hne⟩ ↦ hne hw⟩
    have hE₀' : IsOpen ({y₁} : Set X) := heq ▸ hE₀.sdiff hc'
    obtain ⟨w, hw1, hw2⟩ := (PerfectSpace.not_isolated y₁).nonempty_of_mem
      (inter_mem (nhdsWithin_le_nhds (hE₀'.mem_nhds rfl)) self_mem_nhdsWithin)
    exact hw2 hw1
  obtain ⟨w₀, hw₀E₀, hw₀P⟩ := (hE₀inf.sdiff P.finite_toSet).nonempty
  have hx₀Q : x₀ ∉ P.erase x₀ := Finset.notMem_erase x₀ P
  have hy₀Q : y₀ ∉ P.erase x₀ := fun h ↦ hy₀P (Finset.erase_subset x₀ P h)
  obtain ⟨f₀, hf₀x, hfixf₀⟩ :=
    exists_homeomorph_fixing_finset hslh hconn (P.erase x₀) hx₀Q hy₀Q
  obtain ⟨g₀, hg₀y, hfixg₀⟩ :=
    exists_homeomorph_fixing_finset hslh hconn P hy₀P hw₀P
  let f : Space X κ ≃ₜ Space X κ := lift κ f₀
  let g : Space X κ ≃ₜ Space X κ := lift κ g₀
  have hfA : f ∈ A ∩ D := by
    rw [← he]
    apply test
    intro y hyK
    rcases hx₀P y hyK with hyx | hyQ
    · have hy_eq : y = x := toBase.injective (by simpa [x] using hyx)
      subst hy_eq
      refine .inr ⟨hxV, hV₀V ?_⟩
      change f₀ (toBase x) ∈ V₀
      simpa [x, hf₀x] using hy₀V₀
    · refine .inl (toBase.injective ?_)
      change f₀ (toBase y) = toBase y
      exact hfixf₀ _ hyQ
  have hgD : g ∈ A ∩ D := by
    rw [← he]
    apply test
    intro y hyK
    refine .inl (toBase.injective ?_)
    change g₀ (toBase y) = toBase y
    exact hfixg₀ _ ((hKfin.image toBase).mem_toFinset.mpr ⟨y, hyK, rfl⟩)
  have hfg : (f.trans g).toContinuousMap ∈ {u : C(Space X κ, Space X κ) | MapsTo u {x} U} :=
    sub (show (f, g) ∈ A ×ˢ D from ⟨hfA.1, hgD.2⟩)
  have hmem : g (f x) ∈ U := hfg (mem_singleton x)
  change g₀ (f₀ (toBase x)) ∈ U₀ at hmem
  have hval : g₀ (f₀ (toBase x)) = w₀ := by
    change g₀ (f₀ x₀) = w₀
    rw [hf₀x, hg₀y]
  rw [hval] at hmem
  exact disjoint_left.mp hUE hmem hw₀E₀

end FiniteComplementHomogeneity

/-! ### Finite-complement connectedness for `ℝ × ℝ` and `Circle × Circle` -/

section PlaneAndTorus

private noncomputable def planeSlope (a p : ℝ × ℝ) : ℝ :=
  if p.1 = a.1 then 0 else (p.2 - a.2) / (p.1 - a.1)

private theorem planeLine_avoid (F : Finset (ℝ × ℝ)) (a : ℝ × ℝ) (ha : a ∉ F)
    (c : ℝ) (hc : c ∉ F.image (planeSlope a)) (t : ℝ) :
    (a.1 + t, a.2 + t * c) ∉ F := by
  intro hp
  by_cases ht : t = 0
  · subst ht
    exact ha (by simpa using hp)
  have hne : (a.1 + t) ≠ a.1 := fun h ↦ ht (by linarith)
  apply hc
  refine Finset.mem_image.mpr ⟨(a.1 + t, a.2 + t * c), hp, ?_⟩
  simp only [planeSlope, hne, ↓reduceIte]
  field_simp [sub_ne_zero.mpr hne]
  ring

/-- Removing finitely many points from `ℝ × ℝ` leaves a preconnected space. -/
theorem plane_compl_finset_preconnected (F : Finset (ℝ × ℝ)) :
    PreconnectedSpace ({p : ℝ × ℝ | p ∉ F} : Set (ℝ × ℝ)) := by
  classical
  let O : Set (ℝ × ℝ) := {p : ℝ × ℝ | p ∉ F}
  have hne : O.Nonempty := by
    obtain ⟨x, hx⟩ := Infinite.exists_notMem_finset (F.image Prod.fst)
    exact ⟨(x, 0), fun h ↦ hx (Finset.mem_image.mpr ⟨(x, 0), h, rfl⟩)⟩
  refine isPreconnected_iff_preconnectedSpace.mp ?_
  refine (IsPathConnected.isConnected ⟨hne.some, hne.some_mem, fun b hb ↦ ?_⟩).isPreconnected
  let a := hne.some
  have ha : a ∉ F := hne.some_mem
  have hbF : b ∉ F := hb
  obtain ⟨c₁, hc₁⟩ := Infinite.exists_notMem_finset (F.image (planeSlope a))
  obtain ⟨c₂, hc₂⟩ := Infinite.exists_notMem_finset (insert c₁ (F.image (planeSlope b)))
  have hc₂_ne : c₂ ≠ c₁ := fun h ↦ hc₂ (by simp [h])
  have hce : c₁ - c₂ ≠ 0 := sub_ne_zero.mpr hc₂_ne.symm
  let t : ℝ := ((b.2 - a.2) - (b.1 - a.1) * c₂) / (c₁ - c₂)
  let s : ℝ := t - (b.1 - a.1)
  have hw_eq : (a.1 + t, a.2 + t * c₁) = (b.1 + s, b.2 + s * c₂) := by
    apply Prod.ext
    · simp only [s]; ring
    · simp only [s, t]
      field_simp [hce]
      ring
  let w : ℝ × ℝ := (a.1 + t, a.2 + t * c₁)
  have hw : w ∈ O := planeLine_avoid F a ha c₁ hc₁ t
  have h1 : JoinedIn O a w := by
    let γ : I → ℝ × ℝ := fun u ↦ (a.1 + (u : ℝ) * t, a.2 + ((u : ℝ) * t) * c₁)
    refine ⟨⟨⟨γ, by fun_prop⟩, by simp [γ], by simp [γ, w]⟩, fun u ↦ ?_⟩
    exact planeLine_avoid F a ha c₁ hc₁ ((u : ℝ) * t)
  have h2 : JoinedIn O b w := by
    let γ : I → ℝ × ℝ := fun u ↦ (b.1 + (u : ℝ) * s, b.2 + ((u : ℝ) * s) * c₂)
    refine ⟨⟨⟨γ, by fun_prop⟩, by simp [γ], by simp [γ, hw_eq, w]⟩, fun u ↦ ?_⟩
    exact planeLine_avoid F b hbF c₂ (fun h ↦ hc₂ (Finset.mem_insert_of_mem h)) ((u : ℝ) * s)
  exact h1.trans h2.symm

/-- `ThinDeletion.Space (ℝ × ℝ) κ` does not have a compact-open topological homeomorphism group
for any threshold `κ`. -/
theorem plane_not_compactOpenHomeoGroup (κ : Cardinal.{0}) :
    ¬CompactOpenHomeoGroup (Space (ℝ × ℝ) κ) :=
  not_compactOpenHomeoGroup_of_slh_compl plane_slh plane_compl_finset_preconnected κ

private theorem torus_slh : StronglyLocallyHomogeneousSpace (Circle × Circle) := by
  have : CWComplexSpace (Circle × Circle) := CWManifolds.torus_cwComplexSpace
  have : FiniteDimensionalSpace (Circle × Circle) := CWComplexes.cw_compact_finiteDimensional
  have : HomogeneousSpace (Circle × Circle) :=
    CWManifolds.topologicalGroup_homogeneous (Circle × Circle)
  exact CWComplexes.cw_finiteDimensional_homogeneous_stronglyLocallyHomogeneous

private theorem circle_exists_escape (S : Finset Circle) (c : Circle) :
    ∃ δ : ℝ, 0 < δ ∧ δ ≤ 1 ∧ ∀ t ∈ Ioc (0 : ℝ) δ, c * Circle.exp t ∉ S := by
  classical
  let T : Set ℝ := {t : ℝ | t ∈ Ioc (0 : ℝ) 1 ∧ c * Circle.exp t ∈ S}
  have hTfin : T.Finite := by
    let T' : Set (Ioc (0 : ℝ) 1) := {t : Ioc (0 : ℝ) 1 | c * Circle.exp t.val ∈ S}
    have hinj : InjOn (fun t : Ioc (0 : ℝ) 1 ↦ c * Circle.exp t.val) T' := by
      intro x _ y _ hxy
      exact Subtype.ext (Circle.exp_injOn_Icc (by linarith [Real.two_le_pi])
        ⟨x.property.1.le, x.property.2⟩ ⟨y.property.1.le, y.property.2⟩ (mul_left_cancel hxy))
    have hT'fin : T'.Finite := S.finite_toSet.preimage hinj
    have hTeq : T = Subtype.val '' T' := by
      ext t
      refine ⟨fun ⟨ht1, ht2⟩ ↦ ⟨⟨t, ht1⟩, ht2, rfl⟩, ?_⟩
      rintro ⟨s, hs, rfl⟩
      exact ⟨s.property, hs⟩
    rw [hTeq]
    exact hT'fin.image Subtype.val
  let Fs : Finset ℝ := hTfin.toFinset
  by_cases hne : Fs.Nonempty
  · let m := Fs.min' hne
    have hm : 0 < m ∧ m ≤ 1 := by
      have hm' : m ∈ T := hTfin.mem_toFinset.mp (Fs.min'_mem hne)
      exact ⟨hm'.1.1, hm'.1.2⟩
    refine ⟨m / 2, half_pos hm.1, (half_lt_self hm.1).le.trans hm.2, fun t ht hs ↦ ?_⟩
    have htT : t ∈ Fs := hTfin.mem_toFinset.mpr
      ⟨⟨ht.1, ht.2.trans ((half_lt_self hm.1).le.trans hm.2)⟩, hs⟩
    linarith [Fs.min'_le t htT, ht.2]
  · refine ⟨1, zero_lt_one, le_rfl, fun t ht hs ↦ ?_⟩
    have htT : t ∈ Fs := hTfin.mem_toFinset.mpr ⟨ht, hs⟩
    exact hne ⟨t, htT⟩

/-- Removing finitely many points from `Circle × Circle` leaves a preconnected space. -/
theorem torus_compl_finset_preconnected (F : Finset (Circle × Circle)) :
    PreconnectedSpace ({p : Circle × Circle | p ∉ F} : Set (Circle × Circle)) := by
  classical
  have _ : Infinite Circle := Circle.infinite
  let O : Set (Circle × Circle) := {p : Circle × Circle | p ∉ F}
  obtain ⟨x₀, hx₀⟩ := Infinite.exists_notMem_finset (F.image Prod.fst)
  obtain ⟨y₀, hy₀⟩ := Infinite.exists_notMem_finset (F.image Prod.snd)
  have hxy₀ : (x₀, y₀) ∈ O := fun h ↦ hx₀ (Finset.mem_image.mpr ⟨(x₀, y₀), h, rfl⟩)
  refine isPreconnected_iff_preconnectedSpace.mp ?_
  refine (IsPathConnected.isConnected ⟨(x₀, y₀), hxy₀, fun a ha ↦ ?_⟩).isPreconnected
  obtain ⟨δ, hδ0, hδ1, hδ⟩ := circle_exists_escape (F.image Prod.fst) a.1
  let c₁ : Circle := a.1 * Circle.exp δ
  have hc₁ : c₁ ∉ F.image Prod.fst := hδ δ ⟨hδ0, le_rfl⟩
  have hstep1 : JoinedIn O (c₁, a.2) a := by
    let γ : I → Circle × Circle := fun u ↦ (a.1 * Circle.exp ((u : ℝ) * δ), a.2)
    have hcont : Continuous γ :=
      (continuous_const.mul (Circle.exp.continuous.comp
        (continuous_subtypeVal.mul continuous_const))).prodMk continuous_const
    refine (JoinedIn.symm ?_)
    refine ⟨⟨⟨γ, hcont⟩, by simp [γ], by simp [γ, c₁]⟩, fun u ↦ ?_⟩
    by_cases hu0 : (u : ℝ) = 0
    · simpa [γ, hu0, O] using ha
    · have hu_pos : 0 < (u : ℝ) := lt_of_le_of_ne u.property.1 (Ne.symm hu0)
      have hud : (u : ℝ) * δ ∈ Ioc (0 : ℝ) δ :=
        ⟨mul_pos hu_pos hδ0, mul_le_of_le_one_left hδ0.le u.property.2⟩
      intro hmem
      exact hδ ((u : ℝ) * δ) hud (Finset.mem_image.mpr ⟨_, hmem, rfl⟩)
  have hstep2 : JoinedIn O (x₀, y₀) (c₁, y₀) := by
    obtain ⟨p⟩ := Circle.pathPreconnectedSpace.joined x₀ c₁
    refine ⟨⟨⟨fun u ↦ (p u, y₀), p.continuous.prodMk continuous_const⟩,
      by simp, by simp⟩, fun u hmem ↦ hy₀ (Finset.mem_image.mpr ⟨_, hmem, rfl⟩)⟩
  have hstep3 : JoinedIn O (c₁, y₀) (c₁, a.2) := by
    obtain ⟨p⟩ := Circle.pathPreconnectedSpace.joined y₀ a.2
    refine ⟨⟨⟨fun u ↦ (c₁, p u), continuous_const.prodMk p.continuous⟩,
      by simp, by simp⟩, fun u hmem ↦ hc₁ (Finset.mem_image.mpr ⟨_, hmem, rfl⟩)⟩
  exact hstep2.trans (hstep3.trans hstep1)

/-- `ThinDeletion.Space (Circle × Circle) κ` does not have a compact-open topological homeomorphism
group for any threshold `κ`. -/
theorem torus_not_compactOpenHomeoGroup (κ : Cardinal.{0}) :
    ¬CompactOpenHomeoGroup (Space (Circle × Circle) κ) := by
  have _ : Infinite Circle := Circle.infinite
  have _ : Nontrivial (Circle × Circle) := inferInstance
  have _ : PreconnectedSpace Circle := Circle.pathPreconnectedSpace.preconnectedSpace
  have _ : PreconnectedSpace (Circle × Circle) :=
    ⟨by rw [← Set.univ_prod_univ]; exact isPreconnected_univ.prod isPreconnected_univ⟩
  have _ : ConnectedSpace (Circle × Circle) :=
    { toPreconnectedSpace := inferInstance, toNonempty := inferInstance }
  have _ : PerfectSpace (Circle × Circle) := inferInstance
  exact not_compactOpenHomeoGroup_of_slh_compl torus_slh torus_compl_finset_preconnected κ

/-- Bounded nowhere dense deletion refinements of connected Polish countable dense homogeneous
spaces are strongly 2-homogeneous. -/
theorem stronglyTwoHomogeneous_of_polish {X : Type} [TopologicalSpace X] [PolishSpace X]
    [PreconnectedSpace X] [CountableDenseHomogeneousSpace X] {κ : Cardinal.{0}} :
    StronglyTwoHomogeneousSpace (Space X κ) := by
  have : IsCompletelyMetrizableSpace X := inferInstance
  have : StronglyTwoHomogeneousSpace X := PolishSpaces.connected_polish_cdh_stronglyTwoHomogeneous
  exact stronglyTwoHomogeneous

end PlaneAndTorus

end TopologyByExample.ThinDeletion
