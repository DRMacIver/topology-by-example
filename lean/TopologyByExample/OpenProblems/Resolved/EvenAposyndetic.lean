/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.DoubleCover
public import TopologyByExample.OpenProblems.Resolved.EvenPaths
import TopologyByExample.Theorems.HahnMazurkiewicz
import Mathlib.Tactic

/-!
# The bundle of all halves is aposyndetic

Let `Y` be a Peano continuum without local cut points, and let `X` be the bundle of all halves over
`Y`. For different points `x`, `y` of `X` there is a map `h : Y → ℝ / ℤ` which is not a double such
that the images `e` and `f` of `x` and `y` in the double cover `E` of `h` are different. Take a
small closed neighbourhood `D₁` of `f` with a connected collar and connected complement `M`. The
translate of `D₁` by the deck transformation lies in `M`. Hence a map `u` of `Y` without turns along
the loops in `M` has a half on `E`. It follows that the turns along the loops in `M` are dense in
the group of the characters that vanish at `h`. So the closure of the part of `X` over `M` is a
continuum. It is a neighbourhood of `x` and it does not contain `y`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace unitInterval

universe u

namespace TopologyByExample.OpenProblems.Resolved.EvenCovers

variable {Y : Type u} [MetricSpace Y] {o : Y}

/-- The projection of the total space to a double cover. -/
def toCover (h : Based o) : C(Total o, Cover h.val) :=
  ⟨fun p ↦ ⟨(p.val.1, p.val.2 h), p.property.2 h⟩, by
    refine Continuous.subtype_mk ?_ _
    fun_prop⟩

theorem fst_toCover (h : Based o) (p : Total o) : Cover.fst h.val (toCover h p) = p.val.1 := rfl

theorem snd_toCover (h : Based o) (p : Total o) : Cover.snd h.val (toCover h p) = p.val.2 h := rfl

/-- A path in the double cover lifts to the total space. -/
theorem exists_lift_cover {h : Based o} {e e' : Cover h.val} (q : Path e e') {p : Total o}
    (hp : toCover h p = e) : ∃ p' : Total o, toCover h p' = e' ∧
      p'.val.2 = p.val.2 + ⇑(turnBased (o := o) (q.map (Cover.fst h.val).continuous)) ∧
      ∃ r : Path p p', ∀ t, toCover h (r t) = q t := by
  subst hp
  have hz : ((toCover h p).val.1, p.val.2) ∈ Total o := p.property
  obtain ⟨h1, r, hr⟩ := exists_lift (q.map (Cover.fst h.val).continuous) hz
  have h2 (t : I) : toCover h (r t) = q t := by
    refine Cover.ext' ?_ ?_
    · rw [fst_toCover, hr]
      rfl
    · rw [snd_toCover, hr]
      change p.val.2 h + half h.val (q.map (Cover.fst h.val).continuous) t = _
      rw [half_eq h.val _ (s := fun t ↦ Cover.snd h.val (q t)) (by fun_prop)
        fun t ↦ Cover.two_snd (q t), q.source, snd_toCover, add_sub_cancel]
  refine ⟨_, ?_, rfl, r, h2⟩
  have := h2 1
  rwa [r.target, q.target] at this

/-- The projection to the double cover of a map which is not a double is onto. -/
theorem toCover_surjective [PathConnectedSpace Y] [LocallyPathConnectedSpace Y] {h : Based o}
    (hh : ¬ ∃ v : Based o, h = 2 • v) : Function.Surjective (toCover h) := by
  intro e
  obtain ⟨z, hz⟩ := exists_mem_total (o := o) e.val.1
  by_cases h1 : z h = e.val.2
  · exact ⟨⟨_, hz⟩, Cover.ext' rfl h1⟩
  obtain ⟨p, hp⟩ : ∃ p : Path o o, turn h.val p ≠ 0 := by
    by_contra! hcon
    obtain ⟨s, hs⟩ := exists_half h.val o hcon
    refine hh ⟨toBased o s, Subtype.ext (ContinuousMap.ext fun y ↦ ?_)⟩
    change _ = 2 • (s y - s o)
    rw [smul_sub, hs, hs, h.property, sub_zero]
  refine ⟨⟨_, Total.add_mem hz (two_turnBased p)⟩, Cover.ext' rfl ?_⟩
  change z h + turn h.val p = e.val.2
  rw [eq_of_torsion (two_turn_loop h.val p) (b := e.val.2 - z h) ?_ hp ?_, add_sub_cancel]
  · rw [smul_sub, hz.2, e.property, sub_self]
  · exact fun h2 ↦ h1 (sub_eq_zero.1 h2).symm

variable [CompactSpace Y] [ConnectedSpace Y] [LocallyConnectedSpace Y]

/-- The main property of the complement of a small set in the double cover. -/
private theorem character_eq_zero [LocallyPathConnectedSpace Y] {h : Based o} {a : T}
    (ha : 2 • a = 0) {D D₁ : Set (Cover h.val)} (hD : IsOpen D) (hD₁ : IsClosed D₁)
    (hDD : D₁ ⊆ D) (hp : IsPreconnected (D \ D₁)) (hM : IsPathConnected D₁ᶜ)
    (hswap : ∀ e ∈ D, Cover.swap a ha e ∉ D) {p : Total o} (hpM : toCover h p ∈ D₁ᶜ) {u : Based o}
    (hu : ∀ q : Path (⟨_, hpM⟩ : ↥(D₁ᶜ)) ⟨_, hpM⟩, turn u.val
      ((q.map continuous_subtypeVal).map (Cover.fst h.val).continuous) = 0)
    {χ : Based o →+ T} (hχ : ∀ v, 2 • χ v = 0) (hχh : χ h = 0) : χ u = 0 := by
  classical
  have := isPathConnected_iff_pathConnectedSpace.1 hM
  have := hD₁.isOpen_compl.locallyPathConnectedSpace
  obtain ⟨s, hs⟩ := exists_half (Z := ↥(D₁ᶜ))
    (u.val.comp ((Cover.fst h.val).comp ⟨Subtype.val, continuous_subtypeVal⟩)) ⟨_, hpM⟩ hu
  have hsw (e : Cover h.val) (he : e ∈ D) : Cover.swap a ha e ∈ D₁ᶜ := fun h1 ↦ hswap e he (hDD h1)
  -- the two halves differ by a constant on the collar
  obtain ⟨k, hk, hk1⟩ : ∃ k : T, 2 • k = 0 ∧ ∀ e (he : e ∈ D) (he' : e ∈ D₁ᶜ),
      s ⟨e, he'⟩ = s ⟨_, hsw e he⟩ + k := by
    let b (e : ↥(D \ D₁)) : T := s ⟨e.val, e.property.2⟩ - s ⟨_, hsw e.val e.property.1⟩
    have hb : Continuous b := by
      have h1 : Continuous fun e : ↥(D \ D₁) ↦ (⟨e.val, e.property.2⟩ : ↥(D₁ᶜ)) := by fun_prop
      have h2 : Continuous fun e : ↥(D \ D₁) ↦
        (⟨_, hsw e.val e.property.1⟩ : ↥(D₁ᶜ)) := by fun_prop
      exact (s.continuous.comp h1).sub (s.continuous.comp h2)
    have hb2 (e : ↥(D \ D₁)) : 2 • b e = 0 := by
      change 2 • (s _ - s _) = 0
      rw [smul_sub, hs, hs]
      exact sub_self _
    by_cases hne : (D \ D₁).Nonempty
    · obtain ⟨e₀, he₀⟩ := hne
      have := isPreconnected_iff_preconnectedSpace.1 hp
      refine ⟨b ⟨e₀, he₀⟩, hb2 _, fun e he he' ↦ ?_⟩
      have h1 : b ⟨e, he, he'⟩ = b ⟨e₀, he₀⟩ :=
        eq_of_torsion_map isPreconnected_univ hb.continuousOn (fun e _ ↦ hb2 e) (mem_univ _)
          (mem_univ _)
      rw [← h1]
      exact (add_sub_cancel _ _).symm
    · exact ⟨0, smul_zero 2, fun e he he' ↦ absurd ⟨e, he, he'⟩ hne⟩
  -- a half on the double cover
  let S (e : Cover h.val) : T :=
    if he : e ∈ D₁ᶜ then s ⟨e, he⟩ else if he : e ∈ D then s ⟨_, hsw e he⟩ + k else 0
  have hSM (e : Cover h.val) (he : e ∈ D₁ᶜ) : S e = s ⟨e, he⟩ := dite_eq_left he
  have hSD (e : Cover h.val) (he : e ∈ D) : S e = s ⟨_, hsw e he⟩ + k := by
    by_cases he' : e ∈ D₁ᶜ
    · rw [hSM e he', hk1 e he he']
    · exact (dite_eq_right he').trans (dite_eq_left he)
  have hcov (e : Cover h.val) : e ∈ D₁ᶜ ∨ e ∈ D := (em (e ∈ D₁)).symm.imp_right fun h ↦ hDD h
  have hS : Continuous S := by
    rw [continuous_iff_continuousAt]
    intro e
    rcases hcov e with he | he
    · refine ContinuousOn.continuousAt (s := D₁ᶜ) ?_ (hD₁.isOpen_compl.mem_nhds he)
      rw [continuousOn_iff_continuous_domRestrict]
      exact s.continuous.congr fun e ↦ (hSM e.val e.property).symm
    · refine ContinuousOn.continuousAt (s := D) ?_ (hD.mem_nhds he)
      rw [continuousOn_iff_continuous_domRestrict]
      have h2 : Continuous fun e : D ↦ (⟨_, hsw e.val e.property⟩ : ↥(D₁ᶜ)) := by fun_prop
      exact ((s.continuous.comp h2).add continuous_const).congr fun e ↦
        (hSD e.val e.property).symm
  have hS2 (e : Cover h.val) : 2 • S e = u.val (Cover.fst h.val e) := by
    rcases hcov e with he | he
    · rw [hSM e he, hs]
      rfl
    · rw [hSD e he, smul_add, hk, add_zero, hs]
      rfl
  have := pathConnectedSpace_total o
  have h1 := eq_of_torsion_map (S := Total o) isPreconnected_univ
    (f := fun p ↦ p.val.2 u - S (toCover h p)) (by fun_prop)
    (fun p _ ↦ by rw [smul_sub, hS2, p.property.2, fst_toCover, sub_self])
    (mem_univ p) (mem_univ ⟨_, Total.add_mem p.property hχ⟩)
  have h2 : toCover h ⟨_, Total.add_mem p.property hχ⟩ = toCover h p :=
    Cover.ext' rfl (show p.val.2 h + χ h = p.val.2 h by rw [hχh, add_zero])
  dsimp only at h1
  rw [h2] at h1
  have h3 : p.val.2 u = p.val.2 u + χ u := sub_left_injective h1
  exact left_eq_add.1 h3

/-- The bundle of all halves is aposyndetic. -/
theorem exists_continuum (hY : NoLocalCut Y) (hdiv : ∃ h : Based o, ¬ ∃ v : Based o, h = 2 • v)
    {x y : Total o} (hxy : x ≠ y) :
    ∃ K : Set (Total o), IsCompact K ∧ IsConnected K ∧ y ∉ K ∧ x ∈ interior K := by
  have : LocallyPathConnectedSpace Y := by
    have := Peano.locallyInjectivelyPathConnectedSpace (X := Y)
    infer_instance
  have : PathConnectedSpace Y := PathConnectedSpace.of_locallyPathConnectedSpace
  have := pathConnectedSpace_total o
  -- a double cover that separates the points
  obtain ⟨h, hh, hne⟩ : ∃ h : Based o, (¬ ∃ v : Based o, h = 2 • v) ∧
      toCover h x ≠ toCover h y := by
    by_cases h1 : x.val.1 = y.val.1
    · obtain ⟨h, hh⟩ : ∃ h, x.val.2 h ≠ y.val.2 h := by
        by_contra! hcon
        exact hxy (Subtype.ext (Prod.ext h1 (funext hcon)))
      refine ⟨h, ?_, fun h2 ↦ hh (congrArg (Cover.snd h.val) h2)⟩
      rintro ⟨v, rfl⟩
      have h2 (p : Total o) : p.val.2 (2 • v) = v.val p.val.1 := by
        rw [← p.property.2 v]
        exact map_nsmul (Total.hom p.property) 2 v
      exact hh (by rw [h2, h2, h1])
    · obtain ⟨h, hh⟩ := hdiv
      exact ⟨h, hh, fun h2 ↦ h1 (congrArg (Cover.fst h.val) h2)⟩
  have hsurj := toCover_surjective hh
  let : MetricSpace (Cover h.val) := inferInstanceAs (MetricSpace (Subtype _))
  have : CompactSpace (Cover h.val) := hsurj.compactSpace (toCover h).continuous
  have : ConnectedSpace (Cover h.val) := hsurj.connectedSpace (toCover h).continuous
  have : Nontrivial (Cover h.val) := ⟨_, _, hne⟩
  obtain ⟨a, ha, ha0⟩ : ∃ a : T, 2 • a = 0 ∧ a ≠ 0 := by
    refine ⟨((1 / 2 : ℝ) : T), ?_, fun h1 ↦ ?_⟩
    · rw [← AddCircle.coe_nsmul]
      simp
    · have h2 := AddCircle.norm_half_period_eq (p := (1 : ℝ))
      rw [h1, norm_zero] at h2
      norm_num at h2
  obtain ⟨O, hO, hOa⟩ := Cover.exists_disjoint a ha ha0 (toCover h y)
  obtain ⟨D, D₁, hD, hD₁, hyD, hDD, hDO, hcol, hM⟩ := exists_collar (Cover.noLocalCut hY)
    (toCover h y) (Filter.inter_mem hO (isOpen_ne.mem_nhds hne.symm))
  have hxM : toCover h x ∈ D₁ᶜ := fun h1 ↦ (hDO (hDD h1)).2 rfl
  have hswap (e : Cover h.val) (he : e ∈ D) : Cover.swap a ha e ∉ D := fun h1 ↦
    hOa e (hDO he).1 (hDO h1).1
  let N : Set (Total o) := toCover h ⁻¹' D₁ᶜ
  have hN : IsOpen N := hD₁.isOpen_compl.preimage (toCover h).continuous
  -- the turns along the loops in the complement
  let loop (q : Path (⟨_, hxM⟩ : ↥(D₁ᶜ)) ⟨_, hxM⟩) : Path x.val.1 x.val.1 :=
    (q.map continuous_subtypeVal).map (Cover.fst h.val).continuous
  let R : AddSubgroup (Based o →+ T) :=
    { carrier := range fun q ↦ turnBased (loop q)
      add_mem' := by
        rintro _ _ ⟨q, rfl⟩ ⟨q', rfl⟩
        refine ⟨q.trans q', AddMonoidHom.ext fun u ↦ ?_⟩
        change turn u.val (loop (q.trans q')) = turn u.val (loop q) + turn u.val (loop q')
        rw [← turn_trans]
        congr 1
        change ((q.trans q').map _).map _ = _
        rw [Path.map_trans, Path.map_trans]
        rfl
      zero_mem' := ⟨Path.refl _, AddMonoidHom.ext fun u ↦ turn_refl u.val _⟩
      neg_mem' := by
        rintro _ ⟨q, rfl⟩
        exact ⟨q.symm, AddMonoidHom.ext fun u ↦ turn_symm u.val (loop q)⟩ }
  have hR (r : Based o →+ T) (hr : r ∈ R) (u : Based o) : 2 • r u = 0 := by
    obtain ⟨q, rfl⟩ := hr
    exact two_turnBased _ _
  -- the points which can be reached from `x`
  let K : Set (Total o) := {p | JoinedIn N x p}
  have hKN : K ⊆ N := fun p hp ↦ hp.target_mem
  have hKp : IsPreconnected K := by
    have hxN : x ∈ N := hxM
    exact (isPathConnected_pathComponentIn hxN).isConnected.isPreconnected
  have hNK : N ⊆ closure K := by
    intro p hp
    obtain ⟨q, hq⟩ := hM.joinedIn _ hxM _ hp
    obtain ⟨p', hp', hp2, r, hr⟩ := exists_lift_cover q rfl
    have h1 : p'.val.1 = p.val.1 := congrArg (Cover.fst h.val) hp'
    obtain ⟨χ, hχ, hχp⟩ := Total.exists_character (m := p.val.1) (z := p'.val.2)
      (h1 ▸ p'.property) p.property
    have hχh : χ h = 0 := by
      have h2 : p'.val.2 h = p.val.2 h := congrArg (Cover.snd h.val) hp'
      have h3 := congrFun hχp h
      rw [← h2] at h3
      exact left_eq_add.1 h3
    rw [isEmbedding_snd.isInducing.closure_eq_preimage_closure_image]
    refine mem_closure_of_finset fun S ↦ ?_
    obtain ⟨_, ⟨q₁, rfl⟩, hq₁⟩ := exists_eq_on_finset S R χ hR hχ fun u _ hu ↦
      character_eq_zero ha hD hD₁ hDD hcol hM hswap hxM (fun q ↦ hu _ ⟨q, rfl⟩) hχ hχh
    obtain ⟨p₁, hp₁, hp₁2, r₁, hr₁⟩ := exists_lift_cover (q₁.map continuous_subtypeVal) rfl
    obtain ⟨p₂, hp₂, hp₂2, r₂, hr₂⟩ := exists_lift_cover q hp₁
    refine ⟨_, ⟨p₂, JoinedIn.trans ⟨r₁, fun t ↦ ?_⟩ ⟨r₂, fun t ↦ ?_⟩, rfl⟩, fun s hs ↦ ?_⟩
    · change toCover h _ ∈ D₁ᶜ
      rw [hr₁]
      exact (q₁ t).property
    · change toCover h _ ∈ D₁ᶜ
      rw [hr₂]
      exact hq t
    · have h4 := hq₁ s hs
      change p₂.val.2 s = p.val.2 s
      rw [hp₂2, hp₁2, hχp, hp2, add_right_comm]
      exact congrArg (_ + ·) h4
  have hcl : closure N = closure K :=
    (closure_minimal hNK isClosed_closure).antisymm (closure_mono hKN)
  refine ⟨closure N, isClosed_closure.isCompact, ⟨⟨x, subset_closure hxM⟩, hcl ▸ hKp.closure⟩, ?_,
    interior_mono subset_closure (hN.interior_eq.symm ▸ hxM)⟩
  intro h1
  obtain ⟨p, hp, hpN⟩ := mem_closure_iff.1 h1 _
    (isOpen_interior.preimage (toCover h).continuous) (mem_interior_iff_mem_nhds.2 hyD)
  exact hpN (interior_subset hp)

end TopologyByExample.OpenProblems.Resolved.EvenCovers
