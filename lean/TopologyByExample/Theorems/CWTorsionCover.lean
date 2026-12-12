/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWTorsionLocal
public import Mathlib.Topology.Subpath
import Mathlib.Topology.Order.T5

/-!
# The universal covering by path classes

Paths out of a fixed point, modulo endpoint-preserving homotopy, form a covering
space when the base is path connected, locally path connected and semilocally
simply connected. Prepending loops gives its action by deck transformations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Filter
open scoped unitInterval
open Path.Homotopic.Quotient

namespace TopologyByExample.CWComplexes

variable {X : Type*} [TopologicalSpace X]

/-- The endpoints and homotopy classes of paths out of a fixed basepoint. -/
structure PathCover (x : X) where
  /-- The endpoint of the path. -/
  proj : X
  /-- The homotopy class with endpoints fixed. -/
  path : Path.Homotopic.Quotient x proj

namespace PathCover

variable {x : X}

/-- Append another path at the endpoint. -/
abbrev append (e : PathCover x) {y : X} (p : Path e.proj y) : PathCover x :=
  ⟨y, e.path.trans (.mk p)⟩

instance : TopologicalSpace (PathCover x) where
  IsOpen s := ∀ e ∈ s, ∃ U : Set X, IsOpen U ∧ e.proj ∈ U ∧
    ∀ {y : X} (p : Path e.proj y), (∀ t, p t ∈ U) → e.append p ∈ s
  isOpen_univ := fun _ _ ↦ ⟨univ, isOpen_univ, mem_univ _, fun _ _ ↦ mem_univ _⟩
  isOpen_inter := by
    intro s t hs ht e he
    obtain ⟨U, hu, heu, hU⟩ := hs e he.1
    obtain ⟨V, hv, hev, hV⟩ := ht e he.2
    exact ⟨U ∩ V, hu.inter hv, ⟨heu, hev⟩, fun p hp ↦
      ⟨hU p (fun t ↦ (hp t).1), hV p (fun t ↦ (hp t).2)⟩⟩
  isOpen_sUnion := by
    intro S h e he
    obtain ⟨s, hs, hes⟩ := mem_sUnion.mp he
    obtain ⟨U, hu, heu, hU⟩ := h s hs e hes
    exact ⟨U, hu, heu, fun p hp ↦ mem_sUnion.mpr ⟨s, hs, hU p hp⟩⟩

/-- The endpoint projection is continuous. -/
theorem continuous_proj : Continuous (proj (x := x)) := by
  rw [continuous_def]
  intro U hu e he
  exact ⟨U, hu, he, fun {y} p hp ↦ show y ∈ U from p.target ▸ hp 1⟩

/-- Local path connectivity makes the endpoint projection open. -/
theorem isOpenMap_proj [LocallyPathConnectedSpace X] : IsOpenMap (proj (x := x)) := by
  intro s hs
  rw [isOpen_iff_mem_nhds]
  rintro _ ⟨e, he, rfl⟩
  obtain ⟨U, hu, heu, hU⟩ := hs e he
  apply mem_of_superset (pathComponentIn_mem_nhds (hu.mem_nhds heu))
  rintro y ⟨p, hp⟩
  exact ⟨e.append p, hU p hp, rfl⟩

instance : MulAction (FundamentalGroup X x)ᵐᵒᵖ (PathCover x) where
  smul g e := ⟨e.proj, g.unop.toPath.trans e.path⟩
  one_smul e := congrArg (PathCover.mk e.proj) (refl_trans e.path)
  mul_smul g h e := congrArg (PathCover.mk e.proj) (trans_assoc g.unop.toPath h.unop.toPath e.path)

instance : ContinuousConstSMul (FundamentalGroup X x)ᵐᵒᵖ (PathCover x) where
  continuous_const_smul g := by
    rw [continuous_def]
    intro s hs e he
    obtain ⟨U, hu, heu, hU⟩ := hs (g • e) he
    refine ⟨U, hu, heu, ?_⟩
    intro y p hp
    have h : (g • e).append p = g • e.append p :=
      congrArg (PathCover.mk y) (trans_assoc g.unop.toPath e.path (.mk p))
    change g • e.append p ∈ s
    exact mem_of_eq_of_mem h.symm (hU p hp)

private lemma smul_free {g : (FundamentalGroup X x)ᵐᵒᵖ} (e : PathCover x) (h : g • e = e) :
    g = 1 := by
  have hh : g.unop.toPath.trans e.path = e.path := by
    change PathCover.mk e.proj _ = PathCover.mk e.proj _ at h
    exact eq_of_heq (PathCover.mk.inj h).2
  have h1 := congrArg (fun p ↦ Path.Homotopic.Quotient.trans p e.path.symm) hh
  rw [trans_assoc, trans_symm, trans_refl] at h1
  exact MulOpposite.unop_injective (congrArg FundamentalGroup.fromPath h1)

private def sheet (e : PathCover x) (U : Set X) : Set (PathCover x) :=
  {d | ∃ (p : Path e.proj d.proj), (∀ t, p t ∈ U) ∧ e.path.trans (.mk p) = d.path}

private lemma open_sheet (e : PathCover x) {U : Set X} (ho : IsOpen U) :
    IsOpen (e.sheet U) := by
  rintro d ⟨p, hp, hpd⟩
  refine ⟨U, ho, p.target ▸ hp 1, ?_⟩
  intro y q hq
  refine ⟨p.trans q, ?_, ?_⟩
  · intro t
    rw [Path.trans_apply]
    split
    · exact hp _
    · exact hq _
  · rw [mk_trans, ← trans_assoc, hpd]

/-- The endpoint projection is the quotient covering for the action by
prepending loops. The opposite group converts the composition convention
on the fundamental group to a left action. -/
theorem quotientCover [PathConnectedSpace X] [LocallyPathConnectedSpace X]
    (h : SemilocallySimple X) :
    IsQuotientCoveringMap (proj (x := x)) (FundamentalGroup X x)ᵐᵒᵖ where
  toIsQuotientMap := isOpenMap_proj.isQuotientMap continuous_proj
    fun y ↦ ⟨⟨y, .mk (PathConnectedSpace.somePath x y)⟩, rfl⟩
  apply_eq_iff_mem_orbit := by
    rintro ⟨y, p⟩ ⟨z, q⟩
    constructor
    · rintro (rfl : y = z)
      refine ⟨MulOpposite.op (FundamentalGroup.fromPath (p.trans q.symm)), ?_⟩
      change PathCover.mk y ((p.trans q.symm).trans q) = _
      rw [trans_assoc, symm_trans, trans_refl]
    · rintro ⟨g, he⟩
      exact (congrArg proj he).symm
  disjoint e := by
    obtain ⟨U, ho, he, hu⟩ := h e.proj
    have he' : e ∈ e.sheet U := ⟨Path.refl _, fun _ ↦ he, trans_refl _⟩
    refine ⟨e.sheet U, (open_sheet e ho).mem_nhds he', ?_⟩
    rintro g ⟨_, ⟨d, ⟨p, hp, hpd⟩, rfl⟩, q, hq, hqd⟩
    apply smul_free d
    have hq' : Path.Homotopic.Quotient.mk p = .mk q := Path.Homotopic.Quotient.eq.mpr
      (hu p q hp hq)
    exact congrArg (PathCover.mk d.proj)
      (hqd.symm.trans ((congrArg e.path.trans hq'.symm).trans hpd))

private lemma mk_cast_eq {y z : X} (q : Path.Homotopic.Quotient x y) (e : z = y) :
    PathCover.mk z (q.cast rfl e) = PathCover.mk y q := by
  subst z
  rw [cast_rfl_rfl]

private lemma trans_cast_eq {a b c d : X} (q : Path.Homotopic.Quotient x a) (p : Path a b)
    (hc : c = a) (hd : d = b) :
    (q.cast rfl hc).trans (.mk (p.cast hc hd)) = (q.trans (.mk p)).cast rfl hd := by
  subst c d
  simp

private lemma explicit_lift {a b : X} (q : Path.Homotopic.Quotient x a) (p : Path a b) :
    ∃ G : C(I, PathCover x), proj ∘ G = p ∧ G 0 = ⟨a, q⟩ ∧ G 1 = ⟨b, q.trans (.mk p)⟩ := by
  let F : I → PathCover x := fun t ↦
    ⟨p t, (q.cast rfl p.source).trans (.mk (p.subpath 0 t))⟩
  have hc : Continuous F := by
    rw [continuous_def]
    intro s hs
    rw [isOpen_iff_mem_nhds]
    intro t ht
    obtain ⟨U, ho, hU, h⟩ := hs (F t) ht
    have hN : ordConnectedComponent (p ⁻¹' U) t ∈ 𝓝 t :=
      ordConnectedComponent_mem_nhds.mpr ((ho.preimage p.continuous).mem_nhds hU)
    apply mem_of_superset hN
    intro u hu
    have hh : ∀ r, p.subpath t u r ∈ U := by
      intro r
      have hr : p.subpath t u r ∈ range (p.subpath t u) := ⟨r, rfl⟩
      rw [p.range_subpath] at hr
      exact image_subset_iff.mpr (mem_ordConnectedComponent.mp hu) hr
    have he : (F t).append (p.subpath t u) = F u := by
      simp only [append, F, trans_assoc, Path.Homotopic.mk_subpath_trans_mk_subpath]
    change F u ∈ s
    exact mem_of_eq_of_mem he.symm (h (p.subpath t u) hh)
  refine ⟨⟨F, hc⟩, rfl, ?_, ?_⟩
  · change F 0 = _
    unfold F
    rw [Path.subpath_self, mk_refl, trans_refl, mk_cast_eq]
  · change F 1 = _
    unfold F
    rw [Path.subpath_zero_one, trans_cast_eq, mk_cast_eq]

instance : PathConnectedSpace (PathCover x) where
  nonempty := ⟨⟨x, .refl x⟩⟩
  joined := by
    rintro ⟨a, p⟩ ⟨b, q⟩
    obtain ⟨r, hr⟩ := Path.Homotopic.Quotient.mk_surjective (p.symm.trans q)
    obtain ⟨G, _, h₀, h₁⟩ := explicit_lift p r
    rw [hr, ← trans_assoc, trans_symm, refl_trans] at h₁
    exact ⟨⟨G, h₀, h₁⟩⟩

private lemma monodromy_eq (hp : IsCoveringMap (proj (x := x))) {a b : X}
    (q : Path.Homotopic.Quotient x a) (p : Path.Homotopic.Quotient a b) :
    (hp.monodromy p ⟨⟨a, q⟩, rfl⟩).val = ⟨b, q.trans p⟩ := by
  obtain ⟨p, rfl⟩ := Path.Homotopic.Quotient.mk_surjective p
  obtain ⟨G, hG, h₀, h₁⟩ := explicit_lift q p
  exact (hp.monodromy_eq_apply_one hG h₀).trans h₁

/-- The space of based path classes is simply connected whenever its endpoint
projection is a covering map. -/
theorem simplyConnected (hp : IsCoveringMap (proj (x := x))) :
    SimplyConnectedSpace (PathCover x) := by
  rw [simply_connected_iff_paths_homotopic]
  refine ⟨inferInstance, ?_⟩
  rintro ⟨a, q⟩ ⟨b, r⟩
  refine ⟨fun p p' ↦ hp.injective_path_homotopic_map _ _ ?_⟩
  have h (p : Path.Homotopic.Quotient (PathCover.mk a q) (PathCover.mk b r)) :
      q.trans (p.map ⟨proj, hp.continuous⟩) = r := by
    have hh := congrArg Subtype.val (hp.monodromy_map p)
    have hq := (monodromy_eq hp q (p.map ⟨proj, hp.continuous⟩)).symm.trans hh
    exact eq_of_heq (PathCover.mk.inj hq).2
  have he := congrArg q.symm.trans ((h p).trans (h p').symm)
  rw [← trans_assoc, ← trans_assoc, symm_trans, refl_trans, refl_trans] at he
  exact he

end PathCover

end TopologyByExample.CWComplexes
