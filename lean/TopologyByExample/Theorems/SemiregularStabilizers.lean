/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CutStabilizers
public import TopologyByExample.Theorems.OrbitIntervals
import all TopologyByExample.Theorems.OrbitIntervals
import TopologyByExample.Theorems.DomainTheoryProperties
import Mathlib.Topology.Connected.LocallyPathConnected

/-!
# Semiregular neighbourhoods of moving cut points

Inside an interval with dense cut orbit, every connected set spanning two
translates has a saturation with nonempty interior. Locally path connected
spaces supply such a set by a path, forcing a compact neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.OrbitIntervals

variable {X : Type*} [TopologicalSpace X] {p : X} {L R E : Set X}
  {t : X ≃ₜ X} [PreconnectedSpace X]

private theorem Cut.near (c : Cut p L R) (hn : R.Nonempty) {V : Set X}
    (ho : IsOpen V) (hp : p ∈ V) : (V ∩ R).Nonempty := by
  obtain ⟨y, hy⟩ := hn
  obtain ⟨z, -, hz, hz'⟩ := isPreconnected_univ (V ∪ L) R (ho.union c.left) c.right
    (fun x _ ↦ by
      by_cases h : x = p
      · exact Or.inl (Or.inl (h ▸ hp))
      exact (c.alt h).imp_left Or.inr)
    ⟨p, trivial, Or.inl hp⟩ ⟨y, trivial, hy⟩
  exact ⟨z, hz.resolve_right fun h ↦ disjoint_left.mp c.disj h hz', hz'⟩

variable [AbelianHomeomorphismGroup X]

-- In a single gap the side occupied by one translate determines the side
-- occupied by the other relative to the first.
private theorem Cut.reverse (c : Cut p L R) {a b : X ≃ₜ X}
    (ha : a p ∈ gap L R t) (hb : b p ∈ gap L R t) :
    a.symm (b p) ∈ R ↔ b.symm (a p) ∈ L := by
  constructor
  · intro h
    have pos := c.pos_of_right (t := t) (h := b.trans a.symm) (x := a p) ha.2 h (by
      rw [commute (b.trans a.symm) a]
      simpa using hb.2)
    simpa [commute a b.symm] using pos.2
  intro h
  have pos := c.swap.pos_of_right (t := Homeomorph.refl X) (h := a.trans b.symm)
    (x := b p) hb.1 h (by
      rw [commute (a.trans b.symm) b]
      simpa using ha.1)
  simpa [commute b a.symm] using pos.2

private def MeetsOrbit (p : X) (E : Set X) : Prop :=
  ∀ V ⊆ E, IsOpen V → V.Nonempty → ∃ a : X ≃ₜ X, a p ∈ V

private theorem Cut.crosses (c : Cut p L R) (hs : E ⊆ gap L R t)
    (ho : IsOpen E) (hd : MeetsOrbit p E) {a b : X ≃ₜ X} (ha : a p ∈ E) (hb : b p ∈ E)
    {V : Set X} (hv : IsPreconnected V) (hva : a p ∈ V) (hvb : b p ∈ V) :
    E ∩ a.symm ⁻¹' R ∩ b.symm ⁻¹' L ⊆ interior (closure V) := by
  refine interior_maximal ?_ ((ho.inter (c.right.preimage a.symm.continuous)).inter
    (c.left.preimage b.symm.continuous))
  intro x hx
  refine mem_closure_iff.mpr fun U hu hxu ↦ ?_
  obtain ⟨q, ⟨hq, hqa⟩, hqb⟩ := hd (U ∩ E ∩ a.symm ⁻¹' R ∩ b.symm ⁻¹' L)
    (fun _ h ↦ h.1.1.2) (((hu.inter ho).inter
      (c.right.preimage a.symm.continuous)).inter (c.left.preimage b.symm.continuous))
    ⟨x, ⟨⟨hxu, hx.1.1⟩, hx.1.2⟩, hx.2⟩
  refine ⟨q p, hq.1, ?_⟩
  by_contra hmiss
  have hm : p ∉ q.symm '' V := by
    rintro ⟨y, hy, he⟩
    exact hmiss ((q.symm_apply_eq.mp he) ▸ hy)
  have l := (c.reverse (hs ha) (hs hq.2)).mp hqa
  have r := (c.reverse (hs hq.2) (hs hb)).mpr hqb
  exact disjoint_left.mp c.disj
    (c.stay (hv.image q.symm q.symm.continuous.continuousOn) hm
      (mem_image_of_mem q.symm hva) l (mem_image_of_mem q.symm hvb)) r

variable [LocallyPathConnectedSpace X] [SemiregularSpace X]

private theorem Cut.cross_saturation (c : Cut p L R) (hs : E ⊆ gap L R t)
    (ho : IsOpen E) (hd : MeetsOrbit p E) {a b : X ≃ₜ X} {K : Set X}
    (hk : IsPreconnected K) (he : K ⊆ E) (ha : a p ∈ K) (hb : b p ∈ K) :
    E ∩ a.symm ⁻¹' R ∩ b.symm ⁻¹' L ⊆ saturation K := by
  rintro x ⟨⟨hx, hxa⟩, hxb⟩
  refine mem_sInter.mpr ?_
  rintro U ⟨hu, hku⟩
  by_contra hn
  let good (V : Set X) := IsOpen V ∧ IsPreconnected V ∧ V ⊆ E ∧ interior (closure V) ⊆ U
  have local_good (y : X) (hy : y ∈ K) : ∃ V, good V ∧ y ∈ V := by
    obtain ⟨T, ht, hyt, hsub⟩ := SemiregularSpace.isTopologicalBasis.exists_subset_of_mem_open
      (show y ∈ E ∩ U from ⟨he hy, hku hy⟩) (ho.inter hu)
    have hto := SemiregularSpace.isTopologicalBasis.isOpen ht
    refine ⟨connectedComponentIn T y, ⟨hto.connectedComponentIn,
      isPreconnected_connectedComponentIn,
      (connectedComponentIn_subset _ _).trans (hsub.trans inter_subset_left), ?_⟩,
      mem_connectedComponentIn hyt⟩
    exact (interior_mono (closure_mono (connectedComponentIn_subset _ _))).trans
      ((show interior (closure T) = T from ht).subset.trans (hsub.trans inter_subset_right))
  have mono {V} (hv : good V) {d f : X ≃ₜ X} (hdv : d p ∈ V) (hfv : f p ∈ V)
      (hxd : d.symm x ∈ R) (hxf : f.symm x ∈ L) : False :=
    hn (hv.2.2.2 (c.crosses hs ho hd (hv.2.2.1 hdv) (hv.2.2.1 hfv) hv.2.1 hdv hfv
      ⟨⟨hx, hxd⟩, hxf⟩))
  let side (A : Set X) := {y | ∃ V, good V ∧ y ∈ V ∧ ∃ d : X ≃ₜ X, d p ∈ V ∧ d.symm x ∈ A}
  have op (A : Set X) : IsOpen (side A) := by
    refine isOpen_iff_forall_mem_open.mpr ?_
    rintro y ⟨V, hv, hy, h⟩
    exact ⟨V, fun _ hz ↦ ⟨V, hv, hz, h⟩, hv.1, hy⟩
  have colour {V} (hv : good V) {d : X ≃ₜ X} (h : d p ∈ V) :
      d.symm x ∈ L ∨ d.symm x ∈ R := by
    refine c.alt fun e ↦ hn (hv.2.2.2 ?_)
    rw [d.symm_apply_eq.mp e]
    exact interior_maximal subset_closure hv.1 h
  have cov : K ⊆ side R ∪ side L := by
    intro y hy
    obtain ⟨V, hv, hy'⟩ := local_good y hy
    obtain ⟨d, h⟩ := hd V hv.2.2.1 hv.1 ⟨y, hy'⟩
    exact (colour hv h).symm.imp (fun r ↦ ⟨V, hv, hy', d, h, r⟩) fun l ↦ ⟨V, hv, hy', d, h, l⟩
  obtain ⟨A, hA, hA'⟩ := local_good _ ha
  obtain ⟨B, hB, hB'⟩ := local_good _ hb
  obtain ⟨y, -, ⟨V, hv, hy, d, hdv, hxd⟩, W, hw, hy', f, hfw, hxf⟩ :=
    hk _ _ (op R) (op L) cov ⟨_, ha, A, hA, hA', a, hA', hxa⟩
      ⟨_, hb, B, hB, hB', b, hB', hxb⟩
  obtain ⟨q, hqv, hqw⟩ := hd (V ∩ W) (inter_subset_left.trans hv.2.2.1)
    (hv.1.inter hw.1) ⟨y, hy, hy'⟩
  exact (colour hv hqv).elim (mono hv hdv hqv hxd) fun h ↦ mono hw hqw hfw h hxf

variable [FinitelyManyOrbitsSpace X] [NowhereLocallyCompactSpace X]

/-- In a semiregular locally path connected space, a moving cut point forces
a compact neighbourhood when the homeomorphism group is abelian with finitely
many orbits. -/
theorem fixes_cut_of_semiregular (hp : ¬ IsPreconnected ({p}ᶜ : Set X))
    (g : X ≃ₜ X) : g p = p := by
  by_contra hg
  obtain ⟨_, D, ho, ⟨y, hy⟩, -, hd⟩ := exists_interval hp hg
  obtain ⟨_, hf, -, ⟨f, rfl⟩, -⟩ := mem_closure_iff.mp (hd hy) D ho hy
  obtain ⟨L, R, c, hl, hr⟩ := exists_cut hp
  obtain ⟨i, hi⟩ := c.meet g hg hl
  obtain ⟨j, hj⟩ := c.swap.meet g hg hr
  obtain ⟨t, ht⟩ := c.pos_of_meet hi hj
  let B := f ⁻¹' D ∩ gap L R t
  have bo := (ho.preimage f.continuous).inter (c.gap_open t)
  have bn : B.Nonempty := by
    obtain ⟨z, ⟨hz, hz'⟩, hz''⟩ := c.near hr
      ((ho.preimage f.continuous).inter (c.left.preimage t.symm.continuous)) ⟨hf, ht.2⟩
    exact ⟨z, hz, hz'', hz'⟩
  obtain ⟨z, hz⟩ := bn
  let E := pathComponentIn B z
  have oe : IsOpen E := bo.pathComponentIn _
  have es : E ⊆ B := pathComponentIn_subset
  have meet : MeetsOrbit p E := by
    rintro V hv vo ⟨u, hu⟩
    obtain ⟨w, ⟨v, hv', hfv⟩, -, ⟨q, he⟩, -⟩ :=
      mem_closure_iff.mp (hd (es (hv hu)).1) _ (f.isOpenMap V vo) (mem_image_of_mem f hu)
    exact ⟨q.trans f.symm, by simpa [he, ← hfv]⟩
  obtain ⟨a, ha⟩ := meet E Subset.rfl oe ⟨z, mem_pathComponentIn_self hz⟩
  have on := oe.inter (c.right.preimage a.symm.continuous)
  obtain ⟨u, hu, hu'⟩ := c.near hr (oe.preimage a.continuous) ha
  obtain ⟨b, hb⟩ := meet _ inter_subset_left on ⟨a u, hu, by simpa⟩
  obtain ⟨v, hv, hv'⟩ := c.swap.near hl (on.preimage b.continuous) hb
  obtain ⟨γ, hγ⟩ := (isPathConnected_pathComponentIn hz).joinedIn _ ha _ hb.1
  refine not_compact_open (on.inter (c.left.preimage b.symm.continuous))
    ⟨b v, hv, by simpa⟩ (IsCompact.saturation (isCompact_range γ.continuous)) ?_
  exact c.cross_saturation (es.trans inter_subset_right) oe meet
    (isPreconnected_range γ.continuous) (range_subset_iff.mpr hγ)
    γ.source_mem_range γ.target_mem_range

variable [HasCutPoint X]
omit [PreconnectedSpace X]

/-- A cut point supplies a common fixed point for all homeomorphisms. -/
theorem fixedPoint_of_semiregular : HomeomorphismFixedPointProperty X := by
  obtain ⟨p, hp⟩ := HasCutPoint.exists_point (X := X)
  exact ⟨fun g ↦ ⟨p, fixes_cut_of_semiregular hp g⟩⟩

/-- The fixed cut point ensures nontrivial stabilizers. -/
theorem stabilizers_of_semiregular :
    ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X := by
  obtain ⟨p, hp⟩ := HasCutPoint.exists_point (X := X)
  apply CutStabilizers.of_fixed _ hp (fixes_cut_of_semiregular hp)
  rintro ⟨x, hx⟩
  exact not_compact_open hx (singleton_nonempty x) isCompact_singleton Subset.rfl

end TopologyByExample.OrbitIntervals
