/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CurveRankTest
import TopologyByExample.Theorems.CutMore
import TopologyByExample.Theorems.DendriteLocal
import Mathlib.Topology.Subpath
import Mathlib.Topology.Order.Compact

/-!
# Bringing a loop onto the unique circle

For a loop based on a circle consider the closed set of times at which
it meets that circle. A segment between two such times which misses any
circle point is homotopic relative endpoints to a path along the punctured
circle. The two paths together omit that point, so their difference contracts.

The contact times at which the initial segment can be brought onto the circle
therefore form a relatively clopen set. They also propagate across every gap
of the contact set. Compactness gives the conclusion without any local
connectedness assumption on the ambient space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Function Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.CurveRank

universe u

variable {X : Type u} [TopologicalSpace X]

open Filter

/-- There is no other injective circle image in the path component of this one. -/
@[expose] def Alone (e : C(Circle, X)) : Prop :=
  ∀ f : C(Circle, X), Injective f → Joined (e 1) (f 1) → range e = range f

section Hausdorff


private theorem punctured (e : C(Circle, X)) (he : Injective e) (z : Circle)
    {x y : X} (hx : x ∈ range e) (hy : y ∈ range e) (ha : e z ≠ x) (hb : e z ≠ y) :
    ∃ q : Path x y, range q ⊆ range e ∧ e z ∉ range q := by
  obtain ⟨a, rfl⟩ := hx
  obtain ⟨b, rfl⟩ := hy
  have : LocallyPathConnectedSpace Circle := Circle.locallyPathConnectedSpace
  have ha' : a ∈ ({z}ᶜ : Set Circle) := fun h ↦ ha (congrArg e (Eq.symm h))
  have hb' : b ∈ ({z}ᶜ : Set Circle) := fun h ↦ hb (congrArg e (Eq.symm h))
  have hp : IsPathConnected ({z}ᶜ : Set Circle) :=
    isClosed_singleton.isOpen_compl.isConnected_iff_isPathConnected.mp
      ⟨⟨a, ha'⟩, CutMore.circle_puncture z⟩
  obtain ⟨p, h⟩ := hp.joinedIn a ha' b hb'
  refine ⟨p.map e.continuous, range_subset_iff.mpr fun t ↦ mem_range_self (p t), ?_⟩
  rintro ⟨t, ht⟩
  exact h t (he ht)

variable [T2Space X]

private theorem move_segment (e : C(Circle, X)) (he : Injective e) (hu : Alone e)
    {x y : X} (p : Path x y) (hx : x ∈ range e) (hy : y ∈ range e)
    (z : Circle) (hz : e z ∉ range p) :
    ∃ q : Path x y, range q ⊆ range e ∧ p.Homotopic q := by
  obtain ⟨q, hq, hz'⟩ := punctured e he z hx hy
    (fun h ↦ hz (h.symm ▸ p.source_mem_range)) (fun h ↦ hz (h.symm ▸ p.target_mem_range))
  let l := p.trans q.symm
  have hl : e z ∉ range l := by
    rw [show l = p.trans q.symm from rfl, Path.trans_range, Path.symm_range]
    exact fun h ↦ h.elim hz hz'
  have hn : NoSimpleClosedCurve (range l) := by
    intro f hf
    let d := (ContinuousMap.subtypeVal (range l)).comp f
    have hj : Joined (e 1) (d 1) := by
      obtain ⟨a, rfl⟩ := hx
      obtain ⟨t, ht⟩ := (f 1).property
      have h : Joined (e a) (d 1) :=
        ⟨(l.subpath 0 t).cast l.source.symm ht.symm⟩
      exact ((Circle.pathPreconnectedSpace.joined 1 a).map e.continuous).trans h
    obtain ⟨t, ht⟩ := (hu d (Subtype.val_injective.comp hf) hj).le (mem_range_self z)
    exact hl (ht ▸ (f t).property)
  have h := LocalHomotopy.loop_contracts_of_no_circle l hn
  refine ⟨q, hq, ?_⟩
  exact ((Path.Homotopic.trans_refl p).symm.trans
    ((Path.Homotopic.refl p).hcomp (Path.Homotopic.symm_trans q).symm)).trans
      ((Path.Homotopic.trans_assoc p q.symm q).symm.trans
        ((h.hcomp (Path.Homotopic.refl q)).trans (Path.Homotopic.refl_trans q)))

private theorem all_contacts (e : C(Circle, X)) (he : Injective e) (hu : Alone e)
    (p : Path (e 1) (e 1)) :
    ∃ q : Path (e 1) (e 1), range q ⊆ range e ∧ p.Homotopic q := by
  let T := p ⁻¹' range e
  have hT : IsClosed T := (isCompact_range e.continuous).isClosed.preimage p.continuous
  let P := {t : I | ∃ q : Path (p 0) (p t), range q ⊆ range e ∧ (p.subpath 0 t).Homotopic q}
  have hPT : P ⊆ T := by
    rintro t ⟨q, hq, _⟩
    exact hq q.target_mem_range
  have h0 : (0 : I) ∈ P := by
    refine ⟨Path.refl _, ?_, ?_⟩
    · rw [Path.refl_range, singleton_subset_iff, p.source]
      exact mem_range_self _
    · rw [Path.subpath_self]
  have step {a b : I} (ha : a ∈ P) (hb : b ∈ T) {z : Circle}
      (hz : e z ∉ p '' uIcc a b) : b ∈ P := by
    obtain ⟨q, hq, hpq⟩ := ha
    obtain ⟨r, hr, hpr⟩ := move_segment e he hu (p.subpath a b)
      (hq q.target_mem_range) hb z (by rwa [Path.range_subpath])
    exact ⟨q.trans r, by rw [Path.trans_range]; exact union_subset hq hr,
      (Path.Homotopic.subpath_trans_subpath p 0 a b).symm.trans (hpq.hcomp hpr)⟩
  have : Infinite Circle := Circle.infinite
  have miss (x y : X) : ∃ z, e z ∉ ({x, y} : Set X) := by
    by_contra! h
    exact infinite_range_of_injective he ((finite_singleton y).insert x |>.subset
      (range_subset_iff.mpr h))
  have near (t : I) : ∀ᶠ s in 𝓝 t, ∃ z, e z ∉ p '' uIcc t s := by
    obtain ⟨z, hz⟩ := miss (p t) (p t)
    have hm : p ⁻¹' {e z}ᶜ ∈ 𝓝 t := (isClosed_singleton.isOpen_compl.preimage p.continuous).mem_nhds
      (fun h ↦ hz (Or.inl (Eq.symm h)))
    filter_upwards [tendsto_smallSets_iff.mp (tendsto_const_nhds.uIcc tendsto_id) _ hm] with s hs
    exact ⟨z, fun ⟨b, hb, he⟩ ↦ hs hb he⟩
  have hP : IsClosed P := by
    refine isClosed_iff_frequently.mpr fun t ht ↦ ?_
    have h := isClosed_iff_frequently.mp hT t (ht.mono fun _ ha ↦ hPT ha)
    obtain ⟨s, hs, z, hz⟩ := (ht.and_eventually (near t)).exists
    rw [uIcc_comm] at hz
    exact step hs h hz
  have hF : IsClosed (T \ P) := by
    refine isClosed_iff_frequently.mpr fun t ht ↦ ⟨isClosed_iff_frequently.mp hT t
      (ht.mono fun _ ha ↦ ha.1), fun h ↦ ?_⟩
    obtain ⟨s, hs, z, hz⟩ := (ht.and_eventually (near t)).exists
    exact hs.2 (step h hs.1 hz)
  have h1 : (1 : I) ∈ P := by
    by_contra hn
    have ht : (1 : I) ∈ T := ⟨1, p.target.symm⟩
    obtain ⟨b, hb, hb'⟩ := hF.isCompact.exists_isLeast ⟨1, ht, hn⟩
    obtain ⟨a, ha, ha'⟩ := (hP.inter (isClosed_Iic (a := b))).isCompact.exists_isGreatest
      ⟨0, h0, show (0 : I) ≤ b from b.property.1⟩
    obtain ⟨z, hz⟩ := miss (p a) (p b)
    refine hb.2 (step ha.1 hb.1 (z := z) ?_)
    rw [uIcc_of_le (show a ≤ b from ha.2)]
    rintro ⟨t, ht, h⟩
    have ht' : t ∈ T := ⟨z, h.symm⟩
    by_cases htp : t ∈ P
    · have heq : t = a := le_antisymm (ha' ⟨htp, ht.2⟩) ht.1
      exact hz (Or.inl (h.symm.trans (congrArg p heq)))
    have heq : t = b := le_antisymm ht.2 (hb' ⟨ht', htp⟩)
    exact hz (Or.inr (h.symm.trans (congrArg p heq)))
  obtain ⟨q, hq, hp⟩ := h1
  rw [Path.subpath_zero_one] at hp
  exact ⟨q.cast p.source.symm p.target.symm, hq, hp.pathCast p.source.symm p.target.symm⟩

private theorem on_circle (e : C(Circle, X)) (he : Injective e) (hu : Alone e)
    (p : Path (e 1) (e 1)) :
    ∃ q : Path (1 : Circle) 1, p.Homotopic (q.map e.continuous) := by
  obtain ⟨r, hr, h⟩ := all_contacts e he hu p
  choose f hf using fun t ↦ hr (mem_range_self t)
  have hc : Continuous f := (e.continuous.isClosedEmbedding he).isInducing.continuous_iff.mpr
    ((show e ∘ f = r from funext hf).symm ▸ r.continuous)
  let q : Path (1 : Circle) 1 := ⟨⟨f, hc⟩, he ((hf _).trans r.source), he ((hf _).trans r.target)⟩
  exact ⟨q, (show r = q.map e.continuous by ext t; exact (hf t).symm) ▸ h⟩

end Hausdorff

/-- Every based loop at a point on the unique circle of its component
is homotopic relative endpoints to a loop on that circle. -/
theorem Alone.move (ht : Test X) {e : C(Circle, X)} (hu : Alone e) (he : Injective e)
    (p : Path (e 1) (e 1)) :
    ∃ q : Path (1 : Circle) 1, p.Homotopic (q.map e.continuous) := by
  let F : C(Circle ⊕ I, X) := ⟨Sum.elim e p, continuous_sum_dom.mpr ⟨e.continuous, p.continuous⟩⟩
  have : FirstCountableTopology (Circle ⊕ I) := DispersionCompact.firstCountable_sum
  obtain ⟨K, t, hk, h₂, hd, g, i, hi, hg⟩ := ht.factor F
  let u : C(Circle, K) := ⟨fun z ↦ g (.inl z), g.continuous.comp continuous_inl⟩
  have hv (z : Circle) : i (u z) = e z := DFunLike.congr_fun hg (.inl z)
  have hiu : Injective u := fun x y h ↦ he ((hv x).symm.trans ((congrArg i h).trans (hv y)))
  have hpu (s : I) : i (g (.inr s)) = p s := DFunLike.congr_fun hg (.inr s)
  let r : Path (u 1) (u 1) :=
    ⟨⟨fun s ↦ g (.inr s), g.continuous.comp continuous_inr⟩,
      hi ((hpu 0).trans (p.source.trans (hv 1).symm)),
      hi ((hpu 1).trans (p.target.trans (hv 1).symm))⟩
  have h : Alone u := by
    intro f hf hj
    have hc : Joined (e 1) (i (f 1)) := hv 1 ▸ hj.map i.continuous
    have hR := hu (i.comp f) (hi.comp hf) hc
    rw [← show i ∘ u = e from funext hv, ContinuousMap.coe_comp, range_comp, range_comp] at hR
    exact Set.image_injective.mpr hi hR
  obtain ⟨q, hq⟩ := on_circle u hiu h r
  refine ⟨q, ?_⟩
  have hr := (hq.map i).pathCast (hv 1).symm (hv 1).symm
  have h₁ : (r.map i.continuous).cast (hv 1).symm (hv 1).symm = p := by
    ext s
    exact hpu s
  have h₂ : ((q.map u.continuous).map i.continuous).cast (hv 1).symm (hv 1).symm =
      q.map e.continuous := by
    ext s
    exact hv (q s)
  rwa [h₁, h₂] at hr

/-- The unique circle of a path component generates its fundamental group. -/
theorem Alone.surjective (ht : Test X) {e : C(Circle, X)} (hu : Alone e) (he : Injective e) :
    Surjective (FundamentalGroup.map e 1) := by
  intro a
  obtain ⟨p, hp⟩ := Path.Homotopic.Quotient.mk_surjective a.toPath
  obtain ⟨q, hq⟩ := hu.move ht he p
  exact ⟨.of ⟦q⟧, CategoryTheory.End.ext ((Path.Homotopic.Quotient.eq.mpr hq).symm.trans hp)⟩

/-- Every injective circle map induces an injection on fundamental groups. -/
theorem injective_fundamental (ht : Test X) (e : C(Circle, X)) (he : Injective e) :
    Injective (FundamentalGroup.map e 1) := by
  intro a b hab
  obtain ⟨p, hp⟩ := Path.Homotopic.Quotient.mk_surjective a.toPath
  obtain ⟨q, hq⟩ := Path.Homotopic.Quotient.mk_surjective b.toPath
  have ha : FundamentalGroup.fromPath ⟦p⟧ = a := CategoryTheory.End.ext hp
  have hb : FundamentalGroup.fromPath ⟦q⟧ = b := CategoryTheory.End.ext hq
  subst a b
  have h : (p.map e.continuous).Homotopic (q.map e.continuous) :=
    Quotient.exact (congrArg CategoryTheory.End.asHom hab)
  obtain ⟨H⟩ := h
  let F : C(Circle ⊕ I × I, X) :=
    ⟨Sum.elim e H, continuous_sum_dom.mpr ⟨e.continuous, H.continuous⟩⟩
  have : FirstCountableTopology (Circle ⊕ I × I) := DispersionCompact.firstCountable_sum
  obtain ⟨K, t, hk, h₂, hd, g, i, hi, hg⟩ := ht.factor F
  let u : C(Circle, K) := ⟨fun z ↦ g (.inl z), g.continuous.comp continuous_inl⟩
  have hv (z : Circle) : i (u z) = e z := DFunLike.congr_fun hg (.inl z)
  have hiu : Injective u := fun x y h ↦ he ((hv x).symm.trans ((congrArg i h).trans (hv y)))
  obtain ⟨r, hr⟩ := PolishSpaces.circle_extension (u.continuous.isClosedEmbedding hiu)
    (ContinuousMap.id Circle)
  let G : C(I × I, K) := ⟨fun z ↦ g (.inr z), g.continuous.comp continuous_inr⟩
  have hG (z : I × I) : i (G z) = H z := DFunLike.congr_fun hg (.inr z)
  have leg (z : I × I) (w : Circle) (hz : H z = e w) : r (G z) = w :=
    (congrArg r (hi ((hG z).trans (hz.trans (hv w).symm)))).trans (hr w)
  apply CategoryTheory.End.ext
  apply Path.Homotopic.Quotient.eq.mpr
  exact ⟨{ toFun := r.comp G
           continuous_toFun := (r.comp G).continuous
           map_zero_left := fun t ↦ leg _ _ (H.apply_zero t)
           map_one_left := fun t ↦ leg _ _ (H.apply_one t)
           prop' := fun t s hs ↦ leg _ _ (H.prop' t s hs) }⟩

/-- If a path component contains exactly one injective circle image,
the circle parametrisation induces an isomorphism on fundamental groups. -/
theorem Alone.bijective (ht : Test X) {e : C(Circle, X)} (hu : Alone e) (he : Injective e) :
    Bijective (FundamentalGroup.map e 1) :=
  ⟨injective_fundamental ht e he, hu.surjective ht he⟩

end TopologyByExample.CurveRank
