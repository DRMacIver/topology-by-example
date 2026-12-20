/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalOrderCover
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.DimensionSheets
public import TopologyByExample.Theorems.SparseTwin029
import all TopologyByExample.Theorems.LocalOrderCover
import all TopologyByExample.Theorems.PairLoops

/-!
# Asphericity in refined path components

Opening the path components of open sets preserves continuity of maps
from locally path connected spaces. This applies both to cubes and to
homotopies of cubes. Thus asphericity passes to each refined component.
Torsion-freeness of the fundamental groups passes back to the whole space.

A choice of return path through each local path component provides
equivariant labels on the universal path cover over the original space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open scoped unitInterval

namespace TopologyByExample.LocalOrderCover

variable {X : Type*} [TopologicalSpace X]

/-- Refining the topology leaves the point underlying a lift unique. -/
theorem down_injective (x : X) : Injective (down x) := fun _ _ h ↦ ext h

/-- Homotopies of projected paths lift to the refined component. -/
theorem layer_homotopic {x : X} {a b : Layer x} {p q : Path a b}
    (h : (p.map (down x).continuous).Homotopic (q.map (down x).continuous)) :
    p.Homotopic q := liftHomotopy h

instance (x : X) [AsphericalSpace X] : AsphericalSpace (Layer x) := by
  refine ⟨fun a n hn ↦ ?_⟩
  have : PathConnectedSpace I := isPathConnected_iff_pathConnectedSpace.mp
    ((convex_Icc (0 : ℝ) 1).isPathConnected (Set.nonempty_Icc.mpr zero_le_one))
  have : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  let project (p : GenLoop (Fin n) (Layer x) a) : GenLoop (Fin n) X (down x a) :=
    ⟨(down x).comp p.val, fun t ht ↦ congrArg (down x) (p.property t ht)⟩
  refine ⟨fun u v ↦ Quotient.inductionOn₂ u v fun p q ↦ Quotient.sound ?_⟩
  have hh : GenLoop.Homotopic (project p) (project q) :=
    Quotient.exact ((AsphericalSpace.out (down x a) n hn).elim ⟦project p⟧ ⟦project q⟧)
  obtain ⟨H⟩ := hh
  have hm (z : I × (Fin n → I)) : Joined x (H z) := by
    have h0 : Joined x (H (0, 0)) := by
      rw [H.apply_zero]
      exact (p.val 0).joined
    exact h0.trans ((PathConnectedSpace.joined _ z).map H.continuous)
  change p.val.HomotopicRel q.val (Cube.boundary (Fin n))
  exact ⟨{
    toFun z := ⟨H z, hm z⟩
    continuous_toFun := continuous_iff.mpr H.continuous
    map_zero_left := fun t ↦ ext (H.apply_zero t)
    map_one_left := fun t ↦ ext (H.apply_one t)
    prop' := fun s t ht ↦ ext (H.prop' s t ht)
  }⟩

/-- Torsion-freeness may be tested on the refined path components. -/
theorem torsionFree_of_layers (h : ∀ x : X, TorsionFreeFundamentalGroupSpace (Layer x)) :
    TorsionFreeFundamentalGroupSpace X := by
  refine ⟨fun x g n hn hg ↦ ?_⟩
  let e : FundamentalGroup X x ≃* FundamentalGroup (Layer x) (root x) :=
    (MulEquiv.ofBijective _ (fundamental x)).symm
  exact e.injective (((h x).out (root x) (e g) n hn
    (by rw [← map_pow, hg, map_one])).trans (map_one _).symm)

end TopologyByExample.LocalOrderCover

end

/-! ## Neighbourhoods contracting loops at all their basepoints -/

public section

open Set Topology

namespace TopologyByExample.CWComplexes.SemilocallySimple

open LocalHomotopy Path.Homotopic.Quotient

variable {X : Type*} [TopologicalSpace X]

private theorem of_loops (h : ∀ x : X, ∃ S ∈ 𝓝 x,
    ∀ a ∈ S, ∀ p : Path a a, (∀ t, p t ∈ S) → p.Homotopic (Path.refl a)) :
    SemilocallySimple X := by
  intro x
  obtain ⟨S, hs, hl⟩ := h x
  refine ⟨interior S, isOpen_interior, mem_interior_iff_mem_nhds.mpr hs, ?_⟩
  intro a b p q hp hq
  have ha : a ∈ S := p.source ▸ interior_subset (hp 0)
  have he : (mk p).trans (mk q).symm = .refl a := by
    rw [← mk_symm, ← mk_trans, ← mk_refl]
    apply Path.Homotopic.Quotient.eq.mpr
    apply hl a ha
    intro t
    rw [Path.trans_apply]
    split
    · exact interior_subset (hp _)
    exact interior_subset (hq _)
  have he' := congrArg (fun r ↦ r.trans (mk q)) he
  rw [trans_assoc, symm_trans, trans_refl, refl_trans] at he'
  exact Path.Homotopic.Quotient.eq.mp he'

/-- A nullhomotopic neighbourhood inclusion contracts loops at every basepoint. -/
theorem of_semiContractible (h : SemiContractible X) : SemilocallySimple X := by
  apply of_loops
  intro x
  obtain ⟨S, hs, y, ⟨H⟩⟩ := h x
  refine ⟨S, hs, fun a ha p hp ↦ ?_⟩
  exact cancel_path p (H.evalAt ⟨a, ha⟩)
    (Path.Homotopic.map_trans_evalAt H (liftLoop p ha hp))

/-- A simply connected neighbourhood contracts loops at every basepoint. -/
theorem of_weak (h : WeakLocalSimple X) : SemilocallySimple X := by
  apply of_loops
  intro x
  obtain ⟨S, hs, hc⟩ := h x
  refine ⟨S, hs, fun a ha p hp ↦ ?_⟩
  exact loop_map (liftLoop p ha hp) p ⟨Subtype.val, continuous_subtypeVal⟩ rfl
    (SimplyConnectedSpace.paths_homotopic _ _) (fun _ ↦ rfl)

end TopologyByExample.CWComplexes.SemilocallySimple

end

/-! ## Equivariant labels over a refined path component -/

public section

open Set Topology Filter Path.Homotopic.Quotient

namespace TopologyByExample.CWComplexes.PathCover

universe u

variable {Y : Type u} [TopologicalSpace Y] [PathConnectedSpace Y]

private theorem routes (x : Y) (V : Set Y)
    (ht : ∀ {a b : Y} (p q : Path a b), (∀ t, p t ∈ V) → (∀ t, q t ∈ V) → p.Homotopic q) :
    ∃ R : ∀ y : Y, Path.Homotopic.Quotient y x,
      ∀ {a b : Y} (p : Path a b), (∀ t, p t ∈ V) →
        (Path.Homotopic.Quotient.mk p).trans (R b) = R a := by
  classical
  let point (S : Set Y) := if h : S.Nonempty then h.choose else x
  let r (a : Y) := point (pathComponentIn V a)
  have hr (a : Y) (ha : a ∈ V) : JoinedIn V a (r a) := by
    have h := pathComponentIn_nonempty_iff.mpr ha
    change r a ∈ pathComponentIn V a
    simp only [r, point, dite_eq_left h]
    exact h.choose_spec
  let f (a b : Y) := if h : JoinedIn V a b then h.somePath else PathConnectedSpace.somePath a b
  have hf {a b : Y} (h : JoinedIn V a b) : ∀ t, f a b t ∈ V := by
    simp only [f, dite_eq_left h]
    exact h.somePath_mem
  refine ⟨fun a ↦ (Path.Homotopic.Quotient.mk (f a (r a))).trans
    (Path.Homotopic.Quotient.mk (PathConnectedSpace.somePath (r a) x)), ?_⟩
  intro a b p hp
  have hab : JoinedIn V a b := ⟨p, hp⟩
  have he : r b = r a := congrArg point (pathComponentIn_congr hab)
  dsimp only
  rw [he, ← trans_assoc, ← mk_trans]
  apply congrArg (fun q ↦ Path.Homotopic.Quotient.trans q
    (Path.Homotopic.Quotient.mk (PathConnectedSpace.somePath (r a) x)))
  refine Path.Homotopic.Quotient.eq.mpr (ht _ _ ?_ (hf (hr _ hab.source_mem)))
  intro t
  rw [Path.trans_apply]
  split
  · exact hp _
  · exact hf (he ▸ hr b hab.target_mem) _

private theorem local_coords (x : Y) {V : Set Y} (ho : IsOpen V)
    (ht : ∀ {a b : Y} (p q : Path a b), (∀ t, p t ∈ V) → (∀ t, q t ∈ V) → p.Homotopic q) :
    ∃ c : PathCover x → (FundamentalGroup Y x)ᵐᵒᵖ,
      (∀ e : PathCover x, e.proj ∈ V → ∀ᶠ d in 𝓝 e, c d = c e) ∧
      ∀ e, e.proj ∈ V → ∀ g : (FundamentalGroup Y x)ᵐᵒᵖ, c (g • e) = g * c e := by
  obtain ⟨R, hR⟩ := routes x V ht
  let loop (e : PathCover x) := e.path.trans (R e.proj)
  let c (e : PathCover x) := MulOpposite.op (FundamentalGroup.fromPath (loop e))
  refine ⟨c, ?_, ?_⟩
  · intro e he
    let S : Set (PathCover x) := {d | d.proj ∈ V ∧ c d = c e}
    have hS : IsOpen S := by
      intro d hd
      refine ⟨V, ho, hd.1, ?_⟩
      intro z p hp
      have hj : JoinedIn V d.proj z := ⟨p, hp⟩
      refine ⟨hj.target_mem, Eq.trans ?_ hd.2⟩
      have hl : loop (d.append p) = loop d := by
        change (d.path.trans (Path.Homotopic.Quotient.mk p)).trans (R z) = d.path.trans (R d.proj)
        rw [trans_assoc, hR p hp]
      exact congrArg (fun a ↦ MulOpposite.op (FundamentalGroup.fromPath a)) hl
    exact mem_of_superset (hS.mem_nhds (show e ∈ S from ⟨he, rfl⟩)) fun _ h ↦ h.2
  · intro e _ g
    exact congrArg (fun a ↦ MulOpposite.op (FundamentalGroup.fromPath a))
      (trans_assoc g.unop.toPath e.path (R e.proj))

open LocalOrderCover

variable {X : Type u} [TopologicalSpace X]

/-- The path cover of each refined component has local labels over the
original space, including on opens meeting several path components. -/
theorem labels (h : SemilocallySimple X) {x : X} (y : Layer x) :
    CoverSheetColour.LocalLabels (down x ∘ proj (x := y)) (FundamentalGroup (Layer x) y)ᵐᵒᵖ := by
  refine ⟨(down x).continuous.comp continuous_proj, fun _ _ ↦ rfl, ?_⟩
  intro z
  obtain ⟨U, ho, hz, ht⟩ := h z
  have hV := ho.preimage (down x).continuous
  obtain ⟨c, hl, he⟩ := local_coords y hV (fun p q hp hq ↦
    layer_homotopic (ht _ _ hp hq))
  exact ⟨U, c, ho, hz, hl, he⟩

end TopologyByExample.CWComplexes.PathCover
