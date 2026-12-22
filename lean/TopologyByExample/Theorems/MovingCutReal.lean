/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CutStabilizers
public import TopologyByExample.Theorems.GridProperties
import all TopologyByExample.Theorems.CutStabilizers
import all TopologyByExample.Theorems.OrbitIntervals
import all TopologyByExample.Theorems.OrbitCutPoint
import Mathlib.Topology.Piecewise
import Mathlib.Topology.UrysohnsLemma

/-!
# Real functions separating translates of a cut point

When the homeomorphism group is abelian, fixing a moving cut point forces
preservation of both its sides. If there are finitely many orbits and no
isolated points, intervals between translates can then be subdivided.
Applying the Urysohn construction just to such intervals gives a real function
that distinguishes two translates, without any local connectedness hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.OrbitIntervals

variable {X : Type*} [TopologicalSpace X] {p : X} {L R : Set X}

private theorem Cut.front (c : Cut p L R) : frontier L ⊆ {p} := by
  rw [c.left.frontier_eq]
  exact fun _ hx ↦ (c.cl hx.1).resolve_right hx.2

variable [PreconnectedSpace X]

-- A side missing the orbit of p misses each translate moving p.
private theorem Cut.misses (c : Cut p L R) (miss : ∀ e : X ≃ₜ X, e p ∉ L)
    (g : X ≃ₜ X) (hg : g p ≠ p) (x : X) (hx : x ∈ L) : g x ∉ L := by
  have hi : g.symm p ∈ R :=
    (c.alt fun h ↦ hg (g.symm_apply_eq.mp h).symm).resolve_left (miss g.symm)
  have ho := (c.alt hg).resolve_left (miss g)
  exact fun h ↦ disjoint_left.mp c.disj h (c.move g hi c.swap ho (mem_insert_of_mem p hx))

variable [AbelianHomeomorphismGroup X] {g h t : X ≃ₜ X}

-- If h fixes p, the points crossing from left to right form a side D
-- missing the orbit. Swap D and hD to contradict commutativity.
private theorem Cut.maps_left (c : Cut p L R) (hg : g p ≠ p) (hh : h p = p) :
    MapsTo h L L := by
  classical
  let D := L ∩ h ⁻¹' R
  let E := h.symm ⁻¹' D
  have d : Cut p D (R ∪ h ⁻¹' L) := by
    refine ⟨c.left.inter (c.right.preimage h.continuous),
      c.right.union (c.left.preimage h.continuous), ?_, ?_⟩
    · exact disjoint_left.mpr fun _ hz w ↦ w.elim
        (disjoint_left.mp c.disj hz.1) (fun hv ↦ disjoint_left.mp c.disj hv hz.2)
    ext z
    constructor
    · rintro (⟨hz, -⟩ | hz | hz)
      · exact c.ne hz
      · exact c.swap.ne hz
      · exact fun e ↦ c.ne hz ((congrArg h e).trans hh)
    intro hz
    have hn : h z ≠ p := fun e ↦ hz (h.injective (e.trans hh.symm))
    exact (c.alt hz).elim (fun hL ↦ (c.alt hn).elim
      (fun hu ↦ Or.inr (Or.inr hu)) (fun hu ↦ Or.inl ⟨hL, hu⟩))
      (fun hR ↦ Or.inr (Or.inl hR))
  have miss (e : X ≃ₜ X) : e p ∉ D := by
    rintro ⟨hl, hr⟩
    change h (e p) ∈ R at hr
    rw [commute, hh] at hr
    exact disjoint_left.mp c.disj hl hr
  have hi : h.symm p = p := h.symm_apply_eq.mpr hh.symm
  have fe : frontier E ⊆ {p} := CutStabilizers.front_pre d.front _ hi
  have hd (x : X) (hx : x ∈ E) : x ∉ D := by
    have hr : h (h.symm x) ∈ R := hx.2
    rw [h.apply_symm_apply] at hr
    exact fun hx' ↦ disjoint_left.mp c.disj hx'.1 hr
  let f := D.piecewise h (E.piecewise h.symm id)
  have hf : Continuous f := by
    refine h.continuous.piecewise ?_ (h.symm.continuous.piecewise ?_ continuous_id)
    · intro z hz
      rw [show z = p from d.front hz, hh]
      exact (piecewise_eq_of_notMem E h.symm id (show p ∉ E by
        change h.symm p ∉ D
        rw [hi]
        exact miss (Homeomorph.refl X))).symm
    · intro z hz
      rw [show z = p from fe hz, hi, id]
  have left (z : X) (hz : z ∈ D) : f z = h z := piecewise_eq_of_mem _ _ _ hz
  have right (z : X) (hz : z ∈ E) : f z = h.symm z :=
    (piecewise_eq_of_notMem _ _ _ (hd z hz)).trans (piecewise_eq_of_mem _ _ _ hz)
  have rest (z : X) (hz : z ∉ D) (he : z ∉ E) : f z = z :=
    (piecewise_eq_of_notMem _ _ _ hz).trans (piecewise_eq_of_notMem _ _ _ he)
  have inv : Function.Involutive f := by
    intro z
    by_cases hz : z ∈ D
    · rw [left z hz, right (h z) (by simpa only [E, mem_preimage, h.symm_apply_apply]),
        h.symm_apply_apply]
    by_cases he : z ∈ E
    · rw [right z he, left (h.symm z) he, h.apply_symm_apply]
    rw [rest z hz he, rest z hz he]
  let k : X ≃ₜ X := ⟨⟨f, f, inv, inv⟩, hf, hf⟩
  intro y hy
  by_contra hm
  have hy' : y ∈ D :=
    ⟨hy, (c.alt fun e ↦ c.ne hy (h.injective (e.trans hh.symm))).resolve_left hm⟩
  have gy : k (g y) = g y := rest _ (d.misses miss g hg _ hy')
    (d.misses miss (g.trans h.symm) (fun e ↦ hg ((h.symm_apply_eq.mp e).trans hh)) _ hy')
  have ky : k y = h y := left y hy'
  have eq := commute k g y
  rw [gy, ky] at eq
  exact hm ((g.injective eq) ▸ hy)

private theorem Cut.keeps (c : Cut p L R) (hg : g p ≠ p) (hh : h p = p)
    (x : X) : h x ∈ L ↔ x ∈ L := by
  refine ⟨fun hx ↦ ?_, fun hx ↦ c.maps_left hg hh hx⟩
  have hi : h.symm p = p := h.symm_apply_eq.mpr hh.symm
  simpa only [h.symm_apply_apply] using c.maps_left hg hi hx

private theorem Cut.stationary (c : Cut p L R) (ht : Pos p L R t)
    (hh : h p = p) {x : X} (hx : x ∈ gap L R t) : h x = x := by
  have hn := c.swap.ne ht.1
  refine patch_fixed h t ?_ ?_ ?_ x hx
  · intro y
    change (h y ∈ R ∧ t.symm (h y) ∈ L) ↔ y ∈ R ∧ t.symm y ∈ L
    rw [commute t.symm h, c.swap.keeps hn hh, c.keeps hn hh]
  · intro y hy
    rw [(c.gap_open t).frontier_eq] at hy
    rcases c.gap_cl t hy.1 with rfl | rfl | e
    · exact hh
    · rw [commute, hh]
    exact (hy.2 e).elim
  · intro y hy hmem
    have h' : t.symm (t y) ∈ L := hmem.2
    rw [t.symm_apply_apply] at h'
    exact disjoint_left.mp c.disj h' hy.1

variable [FinitelyManyOrbitsSpace X]

private theorem Cut.hit (c : Cut p L R) (hi : ¬ HasIsolatedPoint X) (hg : g p ≠ p)
    (hl : L.Nonempty) : ∃ k : X ≃ₜ X, k p ∈ L := by
  by_contra! miss
  refine hi (OrbitCutPoint.isolated_of_open c.left hl ?_)
  intro x hx y hy eq
  obtain ⟨e, rfl⟩ := Quotient.exact eq
  have he : e p = p := by_contra fun hn ↦ c.misses miss e hn x hx hy
  exact (patch_fixed e g (c.keeps hg he)
    (fun z hz ↦ by rw [show z = p from c.front hz, he]) (c.misses miss g hg) _ hx).symm

private theorem Cut.split_gap (c : Cut p L R) (hi : ¬ HasIsolatedPoint X)
    (ht : Pos p L R t) : ∃ a : X ≃ₜ X, Pos p L R a ∧ Pos p L R (t.trans a.symm) := by
  suffices ∃ a : X ≃ₜ X, a p ∈ gap L R t by
    obtain ⟨a, ha⟩ := this
    obtain ⟨hpos, hr, -⟩ := c.inner ht ha
    exact ⟨a, hpos, hr, ha.2⟩
  have sub (a : X ≃ₜ X) {x : X} (hx : x ∈ gap L R t) (hy : a x ∈ gap L R t)
      (ha : a p ∈ R) : a p ∈ gap L R t := by
    let k := a.trans t.symm
    have hl : k x ∈ L := hy.2
    have hn : k p ≠ p := fun e ↦
      disjoint_left.mp c.disj hl ((c.swap.keeps (c.swap.ne ht.1) e _).mpr hx.1)
    refine ⟨ha, (c.alt hn).resolve_right fun hr ↦ ?_⟩
    have hk := c.pos_of_right hx.2 hr (c.backward ht (mem_insert_of_mem p hl))
    exact disjoint_left.mp c.disj hl (c.forward hk (mem_insert_of_mem p hx.1))
  by_contra! miss
  refine hi (OrbitCutPoint.isolated_of_open (c.gap_open t) (c.gap_nonempty ht) ?_)
  intro x hx y hy eq
  obtain ⟨a, rfl⟩ := Quotient.exact eq
  by_contra hne
  have hn : a p ≠ p := fun e ↦ hne (c.stationary ht e hx).symm
  have hl := (c.alt hn).resolve_right fun hr ↦ miss a (sub a hx hy hr)
  have hr := (c.alt (x := a.symm p) fun e ↦ hn (a.symm_apply_eq.mp e).symm).resolve_left
    fun he ↦ disjoint_left.mp c.disj (c.swap.move a he c hl (mem_insert_of_mem p hx.1)) hy.1
  exact miss a.symm (sub a.symm hy (by rwa [a.symm_apply_apply]) hr)

-- The Urysohn interpolation step only requires nested translates.
omit [AbelianHomeomorphismGroup X] [FinitelyManyOrbitsSpace X] in
private theorem Cut.nested (c : Cut p L R) {a b : X ≃ₜ X}
    (hab : Pos p L R (b.trans a.symm)) :
    a.symm ⁻¹' insert p L ⊆ b.symm ⁻¹' L := by
  intro x hx
  have h : b.symm (a (a.symm x)) ∈ L := c.backward hab hx
  rwa [a.apply_symm_apply] at h

private theorem Cut.real (c : Cut p L R) (hi : ¬ HasIsolatedPoint X)
    (ht : Pos p L R t) : ∃ f : C(X, ℝ), f p = 0 ∧ f (t p) = 1 := by
  let P (C U : Set X) := ∃ a b : X ≃ₜ X, Pos p L R (b.trans a.symm) ∧
    C ⊆ a.symm ⁻¹' insert p L ∧ b.symm ⁻¹' L ⊆ U
  have start : P {p} (t.symm ⁻¹' L) :=
    ⟨Homeomorph.refl X, t, ht, singleton_subset_iff.mpr (mem_insert _ _), Subset.rfl⟩
  have hc : IsClosed ({p} : Set X) :=
    isOpen_compl_iff.mp (c.cover ▸ c.left.union c.right)
  have hP : ∀ {C U : Set X}, IsClosed C → P C U → IsOpen U → C ⊆ U →
      ∃ V : Set X, IsOpen V ∧ C ⊆ V ∧ closure V ⊆ U ∧ P C V ∧ P (closure V) U := by
    rintro C U _ ⟨a, b, hab, hC, hU⟩ _ _
    obtain ⟨d, hd, hd'⟩ := c.split_gap hi hab
    let m := d.trans a
    have h₁ : Pos p L R (m.trans a.symm) := by
      simpa only [Pos, m, Homeomorph.trans_apply, Homeomorph.symm_trans_apply,
        Homeomorph.symm_symm, a.symm_apply_apply] using hd
    have h₂ : Pos p L R (b.trans m.symm) := hd'
    have hcl : closure (m.symm ⁻¹' L) ⊆ m.symm ⁻¹' insert p L :=
      (closure_minimal (preimage_mono subset_closure)
        (isClosed_closure.preimage m.symm.continuous)).trans (preimage_mono c.cl)
    exact ⟨m.symm ⁻¹' L, c.left.preimage m.symm.continuous, hC.trans (c.nested h₁),
      hcl.trans ((c.nested h₂).trans hU), ⟨a, m, h₁, hC, Subset.rfl⟩,
      ⟨m, b, h₂, hcl, hU⟩⟩
  let d : Urysohns.CU P := ⟨{p}, t.symm ⁻¹' L, start, hc, c.left.preimage t.symm.continuous,
    singleton_subset_iff.mpr ht.2, hP⟩
  refine ⟨⟨d.lim, d.continuous_lim⟩, d.lim_of_mem_C p rfl, d.lim_of_notMem_U (t p) ?_⟩
  change t.symm (t p) ∉ L
  rw [t.symm_apply_apply]
  exact fun h ↦ c.ne h rfl

/-- If a cut point moves in a space without isolated points whose homeomorphism
group is abelian with finitely many orbits, a continuous real function separates
the point from one of its translates. -/
theorem exists_real_of_moved (hi : ¬ HasIsolatedPoint X)
    (hp : ¬ IsPreconnected ({p}ᶜ : Set X)) (hg : g p ≠ p) :
    ∃ (t : X ≃ₜ X) (f : C(X, ℝ)), f p = 0 ∧ f (t p) = 1 := by
  obtain ⟨L, R, hl, hr, hn, hn', hc, hd⟩ := CutStabilizers.sides hi hp
  have c : Cut p L R := ⟨hl, hr, hd, hc⟩
  obtain ⟨a, ha⟩ := c.hit hi hg hn
  obtain ⟨b, hb⟩ := c.swap.hit hi hg hn'
  obtain ⟨t, ht⟩ := c.pos_of_meet ha hb
  exact ⟨t, c.real hi ht⟩

variable [StronglyConnectedSpace X]

/-- Under strong connectedness every cut point is fixed by all homeomorphisms. -/
theorem fixes_cut_of_stronglyConnected (hi : ¬ HasIsolatedPoint X)
    (hp : ¬ IsPreconnected ({p}ᶜ : Set X)) (g : X ≃ₜ X) : g p = p := by
  by_contra hg
  obtain ⟨t, f, h₀, h₁⟩ := exists_real_of_moved hi hp hg
  exact zero_ne_one (h₀.symm.trans ((StronglyConnectedSpace.apply_eq_apply f p (t p)).trans h₁))

variable [HasCutPoint X]
omit [PreconnectedSpace X]

/-- Every homeomorphism has a fixed point, namely any cut point. -/
theorem fixedPoint_of_stronglyConnected (hi : ¬ HasIsolatedPoint X) :
    HomeomorphismFixedPointProperty X := by
  obtain ⟨p, hp⟩ := HasCutPoint.exists_point (X := X)
  exact ⟨fun g ↦ ⟨p, fixes_cut_of_stronglyConnected hi hp g⟩⟩

/-- The fixed cut point forces a nontrivial stabilizer at each point. -/
theorem stabilizers_of_stronglyConnected (hi : ¬ HasIsolatedPoint X) :
    ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X := by
  obtain ⟨p, hp⟩ := HasCutPoint.exists_point (X := X)
  exact CutStabilizers.of_fixed hi hp (fixes_cut_of_stronglyConnected hi hp)

end TopologyByExample.OrbitIntervals
