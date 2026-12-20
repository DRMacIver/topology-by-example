/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.BridgeHomology
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Slices.Dispersion.BridgeTransport
import TopologyByExample.Theorems.SparseTwin011
import TopologyByExample.Theorems.CWCompact1D
import all TopologyByExample.Slices.Dispersion.BridgeHomology
import all TopologyByExample.Slices.Dispersion.BridgeCollars

/-!
# Torsion in the fundamental groups of an interval bridge

Based at the midpoint, transport into the free product records the classes
of successive pieces of the path in the two open arms. The homomorphism
back from the free product recovers the path class up to conjugacy. Loops
outside this path component lie entirely in one open arm.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open CategoryTheory Set Topology Function
open scoped unitInterval

namespace TopologyByExample.PilotBridge

open WedgeAt CWComplexes ContinuousMap

variable {W X Y : Type} [TopologicalSpace W] [TopologicalSpace X] [TopologicalSpace Y]

namespace Torsion

variable {o x y z : W} (R : ∀ u, Joined o u → Path o u)

/-- The fundamental groupoid arrow represented by a path. -/
private abbrev arrow (p : Path x y) : FundamentalGroupoid.mk x ⟶ FundamentalGroupoid.mk y :=
  FundamentalGroupoid.fromPath ⟦p⟧

/-- The fundamental group element represented by a loop. -/
private abbrev loop (p : Path x x) : FundamentalGroup W x :=
  FundamentalGroup.fromPath ⟦p⟧

/-- Close a path by the chosen routes, using the identity in other components. -/
private def close (p : Path x y) : FundamentalGroup W o := by
  classical
  exact if h : Joined o x then loop ((R x h).trans (p.trans (R y (h.trans ⟨p⟩)).symm)) else 1

/-- The class of a closed path in the component of the chosen base point. -/
private theorem close_eq (p : Path x y) (h : Joined o x) :
    close R p = End.of (arrow (R x h) ≫ arrow p ≫ inv (arrow (R y (h.trans ⟨p⟩)))) := by
  rw [close, dite_eq_left h, ← Groupoid.inv_eq_inv]
  rfl

/-- Closing a constant path gives the identity. -/
private theorem close_refl (x : W) : close R (Path.refl x) = 1 := by
  by_cases h : Joined o x
  · rw [close_eq _ _ h]
    apply End.ext
    change _ ≫ 𝟙 _ ≫ inv (arrow (R x h)) = 𝟙 _
    rw [Category.id_comp, IsIso.hom_inv_id]
  rw [close, dite_eq_right h]

/-- The two intermediate routes in a concatenation cancel. -/
private theorem close_mul (p : Path x y) (q : Path y z) :
    close R (p.trans q) = close R q * close R p := by
  by_cases h : Joined o x
  · rw [close_eq _ _ h, close_eq _ q (h.trans ⟨p⟩), close_eq _ p h]
    apply End.ext
    rw [End.mul_asHom]
    change arrow (R x h) ≫ (arrow p ≫ arrow q) ≫ inv _ = _
    simp
  have hy : ¬ Joined o y := fun hy ↦ h (hy.trans ⟨p.symm⟩)
  simp only [close, dite_eq_right h, dite_eq_right hy, one_mul]

/-- Closing respects homotopies relative to the endpoints. -/
private theorem close_hom {p q : Path x y} (h : p.Homotopic q) : close R p = close R q := by
  by_cases hx : Joined o x
  · have he : arrow p = arrow q := Quotient.sound h
    rw [close_eq _ _ hx, close_eq _ _ hx, he]
  simp only [close, dite_eq_right hx]

/-- Closing depends only on the pointwise values of the path. -/
private theorem close_congr {a b : W} {p : Path x y} {q : Path a b} (he : ∀ t, p t = q t) :
    close R p = close R q := by
  obtain rfl : x = a := p.source.symm.trans ((he 0).trans q.source)
  obtain rfl : y = b := p.target.symm.trans ((he 1).trans q.target)
  exact congrArg (close R) (Path.ext (funext he))

/-- On loops at the base point, closing is conjugation. -/
private theorem close_one (p : Path o o) (h : close R p = 1) : loop p = 1 := by
  rw [close_eq _ _ (Joined.refl o)] at h
  let a := loop (R o (Joined.refl o))
  have he : a⁻¹ * (loop p * a) = 1 := by
    rw [← Groupoid.inv_eq_inv, ← Category.assoc] at h
    exact h
  exact mul_right_cancel (b := a) ((inv_mul_eq_one.mp he).symm.trans (one_mul a).symm)

/-- A compatible route system closes each chart path inside that chart. -/
private theorem close_in {A : Set W} (hr : ∀ u (h : Joined o u), u ∈ A → range (R u h) ⊆ A)
    (ho : o ∈ A) (p : Path x y) (hp : range p ⊆ A) :
    ∃ q : Path o o, range q ⊆ A ∧ close R p = loop q := by
  by_cases h : Joined o x
  · refine ⟨(R x h).trans (p.trans (R y (h.trans ⟨p⟩)).symm), ?_, by rw [close, dite_eq_left h]⟩
    rw [Path.trans_range, Path.trans_range, Path.symm_range]
    exact union_subset (hr _ _ (hp ⟨0, p.source⟩)) (union_subset hp (hr _ _ (hp ⟨1, p.target⟩)))
  refine ⟨Path.refl o, ?_, ?_⟩
  · rintro _ ⟨_, rfl⟩
    exact ho
  rw [close, dite_eq_right h]
  rfl

/-- Closed subpaths multiply in composition order. -/
private theorem close_subpath (p : Path x y) (s t : I) :
    close R (p.subpath 0 t) = close R (p.subpath s t) * close R (p.subpath 0 s) :=
  (close_hom R (Path.Homotopic.subpath_trans_subpath p 0 s t)).symm.trans
    (close_mul R _ _)

variable {A B : Set W}

/-- Index the cover by two truth values. -/
private def pair (A B : Set W) : Bool → Set W := fun i ↦ bif i then B else A

omit [TopologicalSpace W] in
/-- The indexed cover has the same union. -/
private theorem cover (h : A ∪ B = univ) : (⋃ i, pair A B i) = univ := by
  ext x
  rw [mem_iUnion, ← h]
  constructor
  · rintro ⟨(_ | _), hx⟩
    · exact Or.inl hx
    · exact Or.inr hx
  rintro (hx | hx)
  · exact ⟨false, hx⟩
  exact ⟨true, hx⟩

/-- Index the two groups by the same truth values as the cover. -/
private def groups (H K : Type) : Bool → Type := fun i ↦ bif i then K else H

/-- Group structure in each fibre of the two-element family. -/
private instance groupsGroup {H K : Type} [instH : Group H] [instK : Group K] (i : Bool) :
    Group (groups H K i) :=
  Bool.rec (motive := fun j ↦ Group (groups H K j)) instH instK i

/-- Transport into the free product detects torsion at a common base point. -/
private theorem torsion_at {H K : Type} [Group H] [Group K]
    [IsMulTorsionFree H] [IsMulTorsionFree K]
    (ha : IsOpen A) (hb : IsOpen B) (hc : A ∪ B = univ) (ho : o ∈ A ∩ B)
    (hr : ∀ u (h : Joined o u), (u ∈ A → range (R u h) ⊆ A) ∧
      (u ∈ B → range (R u h) ⊆ B))
    (f : FundamentalGroup W o →* H) (g : FundamentalGroup W o →* K)
    (l : H →* FundamentalGroup W o) (r : K →* FundamentalGroup W o)
    (hl : ∀ p : Path o o, range p ⊆ A → l (f (loop p)) = loop p ∧ g (loop p) = 1)
    (hk : ∀ p : Path o o, range p ⊆ B → r (g (loop p)) = loop p ∧ f (loop p) = 1)
    (p : Path o o) (n : ℕ) (hn : n ≠ 0) (hp : loop p ^ n = 1) :
    loop p = 1 := by
  let F := groups H K
  have : ∀ i, IsMulTorsionFree (F i) := by
    rintro (_ | _)
    · exact inferInstanceAs (IsMulTorsionFree H)
    · exact inferInstanceAs (IsMulTorsionFree K)
  let φ : ∀ i, Unit →* F i := fun _ ↦ 1
  let G := Monoid.PushoutI φ
  have : IsMulTorsionFree G :=
    GroupTheory.PushoutI.isMulTorsionFree (fun _ ↦ injective_of_subsingleton _)
  let il : H →* G := Monoid.PushoutI.of (φ := φ) false
  let ir : K →* G := Monoid.PushoutI.of (φ := φ) true
  let ψ : ∀ i, F i →* FundamentalGroup W o := fun i ↦
    Bool.rec (motive := fun j ↦ F j →* FundamentalGroup W o) l r i
  have hψ : ∀ i, (ψ i).comp (φ i) = 1 := fun i ↦
    MonoidHom.ext fun t ↦ by rw [Subsingleton.elim t 1, map_one, map_one]
  let q : G →* FundamentalGroup W o := Monoid.PushoutI.lift (φ := φ) ψ 1 hψ
  have ql (z : H) : q (il z) = l z := Monoid.PushoutI.lift_of (φ := φ) ψ 1 hψ (i := false) z
  have qr (z : K) : q (ir z) = r z := Monoid.PushoutI.lift_of (φ := φ) ψ 1 hψ (i := true) z
  have left {a b : W} (γ : Path a b) (h : range γ ⊆ A) :
      l (f (close R γ)) = close R γ ∧ g (close R γ) = 1 := by
    obtain ⟨δ, hδ, he⟩ := close_in R (fun u hu ↦ (hr u hu).1) ho.1 γ h
    rw [he]
    exact hl δ hδ
  have right {a b : W} (γ : Path a b) (h : range γ ⊆ B) :
      r (g (close R γ)) = close R γ ∧ f (close R γ) = 1 := by
    obtain ⟨δ, hδ, he⟩ := close_in R (fun u hu ↦ (hr u hu).2) ho.2 γ h
    rw [he]
    exact hk δ hδ
  let D : PathLabel (pair A B) G :=
    { chart := by rintro (_ | _) <;> assumption
      cover := cover hc
      val := fun γ ↦ il (f (close R γ)) * ir (g (close R γ))
      unit := fun x ↦ by rw [close_refl]; simp
      hom := fun h ↦ by rw [close_hom R h]
      mul := by
        intro a b c γ δ i hγ hδ
        rw [close_mul, map_mul, map_mul, map_mul, map_mul]
        cases i
        · simp only [(left γ hγ).2, (left δ hδ).2, map_one, mul_one]
        · simp only [(right γ hγ).2, (right δ hδ).2, map_one, one_mul] }
  have ht : D.transport p = 1 := by
    rw [← D.loopHom_apply]
    exact (pow_eq_one_iff_left hn).mp (by rw [← map_pow, hp, map_one])
  apply close_one R
  have hq : q (D.transport p) = close R p := by
    apply D.transport_map q (fun γ ↦ close R γ) (close_refl R) (close_congr R) (close_subpath R)
    intro a b γ i hi
    change q (il (f (close R γ)) * ir (g (close R γ))) = _
    rw [map_mul]
    rw [ql, qr]
    cases i
    · rw [(left γ hi).1, (left γ hi).2, map_one, mul_one]
    · rw [(right γ hi).1, (right γ hi).2, map_one, one_mul]
  rw [← hq, ht, map_one]

/-- Translate the pointwise condition to the group-theoretic one. -/
private theorem no_torsion (h : TorsionFreeFundamentalGroupSpace X) (a : X) :
    IsMulTorsionFree (FundamentalGroup X a) := by
  rw [isMulTorsionFree_iff_not_isOfFinOrder]
  intro g hg hfin
  obtain ⟨n, hn, hp⟩ := isOfFinOrder_iff_pow_eq_one.mp hfin
  exact hg (h.out a g n hn.ne' hp)

/-- The inverse isomorphism of a chart followed by inclusion recovers its loops. -/
private theorem undo (f : C(W, X)) (e : A ≃ₕ X) (he : ∀ u : A, e u = f u)
    (ho : o ∈ A) :
    ∃ l : FundamentalGroup X (f o) →* FundamentalGroup W o, ∀ p : Path o o,
      range p ⊆ A → l (FundamentalGroup.map f o (loop p)) = loop p := by
  let u : A := ⟨o, ho⟩
  let incl : C(A, W) := ⟨Subtype.val, continuous_subtypeVal⟩
  let g : FundamentalGroup A u →* FundamentalGroup X (f o) :=
    FundamentalGroup.mapOfEq e.toFun (he u)
  have hg : Bijective g := by
    have aux (w : X) (hw : e u = w) : Bijective (FundamentalGroup.mapOfEq e.toFun hw) := by
      subst w
      exact (homotopyEquivFundamentalGroupMulEquiv e u).bijective
    exact aux _ _
  let m := MulEquiv.ofBijective g hg
  refine ⟨(FundamentalGroup.map incl u).comp m.symm.toMonoidHom, ?_⟩
  intro p hp
  let q : Path u u :=
    { toFun := fun t ↦ ⟨p t, hp ⟨t, rfl⟩⟩
      continuous_toFun := p.continuous.subtype_mk _
      source' := Subtype.ext p.source
      target' := Subtype.ext p.target }
  have hq : FundamentalGroup.map f o (loop p) = m (loop q) := by
    change _ = FundamentalGroup.mapOfEq e.toFun (he u) (loop q)
    rw [FundamentalGroup.mapOfEq_apply]
    apply End.ext
    change Path.Homotopic.Quotient.mk (p.map f.continuous) =
      (Path.Homotopic.Quotient.mk (q.map e.toFun.continuous)).cast _ _
    rw [← Path.Homotopic.Quotient.mk_cast]
    apply congrArg Path.Homotopic.Quotient.mk
    exact Path.ext (funext fun t ↦ (he (q t)).symm)
  rw [hq, MonoidHom.comp_apply, MulEquiv.coe_toMonoidHom, MulEquiv.symm_apply_apply]
  rfl

/-- The opposite projection kills all loops in the chart. -/
private theorem const_loop (f : C(W, X)) (a : X) (h : ∀ z ∈ A, f z = a)
    (p : Path o o) (hp : range p ⊆ A) :
    FundamentalGroup.map f o (loop p) = 1 := by
  have he : p.map f.continuous = Path.refl (f o) :=
    Path.ext (funext fun t ↦ (h _ (hp ⟨t, rfl⟩)).trans (h o (hp ⟨0, p.source⟩)).symm)
  exact congrArg loop he

/-- A global route between chart points can be replaced by one in the chart. -/
private theorem reach (f : C(W, X)) (e : A ≃ₕ X) (he : ∀ u : A, e u = f u)
    (ho : o ∈ A) (hx : x ∈ A) (h : Joined o x) : JoinedIn A o x := by
  rw [joinedIn_iff_joined ho hx]
  obtain ⟨H⟩ := e.left_inv
  have hf : Joined (e (⟨o, ho⟩ : A)) (e (⟨x, hx⟩ : A)) := by
    rw [he, he]
    exact h.map f.continuous
  exact (Joined.symm ⟨H.evalAt ⟨o, ho⟩⟩).trans
    ((hf.map e.invFun.continuous).trans ⟨H.evalAt ⟨x, hx⟩⟩)

/-- Loops in other components cannot meet both charts. -/
private theorem outside (ha : IsOpen A) (hb : IsOpen B) (hc : A ∪ B = univ)
    (ho : o ∈ A ∩ B) (hi : IsPathConnected (A ∩ B)) (hu : ¬Joined o x)
    (p : Path x x) : range p ⊆ A ∨ range p ⊆ B := by
  have hsub : range p ⊆ A ∪ B := hc.symm ▸ subset_univ _
  by_contra! h
  obtain ⟨a, ha', hna⟩ := not_subset.mp h.1
  obtain ⟨b, hb', hnb⟩ := not_subset.mp h.2
  obtain ⟨_, ⟨t, rfl⟩, ht⟩ := isPreconnected_range p.continuous A B ha hb hsub
    ⟨b, hb', (hsub hb').resolve_right hnb⟩ ⟨a, ha', (hsub ha').resolve_left hna⟩
  apply hu
  obtain ⟨γ, _⟩ := hi.joinedIn o ho (p t) ht
  exact Joined.trans ⟨γ⟩ (by simpa only [p.source] using (show Joined (p t) (p 0) from
    ⟨p.subpath t 0⟩))

/-- A torsion loop contained in a chart is already trivial. -/
private theorem torsion_local (f : C(W, X)) (e : A ≃ₕ X) (he : ∀ u : A, e u = f u)
    (h : TorsionFreeFundamentalGroupSpace X) (p : Path x x) (hp : range p ⊆ A)
    (n : ℕ) (hn : n ≠ 0) (hg : loop p ^ n = 1) : loop p = 1 := by
  obtain ⟨l, hl⟩ := undo f e he (hp ⟨0, p.source⟩)
  have h₁ : FundamentalGroup.map f x (loop p) = 1 :=
    h.out _ _ n hn (by rw [← map_pow, hg, map_one])
  exact (hl p hp).symm.trans (by rw [h₁, map_one])

/-- Represent a fundamental group element by a loop. -/
private theorem represent (g : FundamentalGroup W o) : ∃ p : Path o o, loop p = g := by
  obtain ⟨p, hp⟩ := Quotient.exists_rep g.toPath
  exact ⟨p, congrArg FundamentalGroup.fromPath hp⟩

/-- A cover by two open sets with path-connected intersection preserves
torsion-freeness when each projection restricts to an equivalence on one
member and is constant on the other. -/
theorem of_cover (ha : IsOpen A) (hb : IsOpen B) (hc : A ∪ B = univ)
    (ho : o ∈ A ∩ B) (hi : IsPathConnected (A ∩ B))
    (f : C(W, X)) (g : C(W, Y)) (e : A ≃ₕ X) (d : B ≃ₕ Y)
    (he : ∀ u : A, e u = f u) (hd : ∀ u : B, d u = g u)
    (a : X) (b : Y) (hf : ∀ z ∈ B, f z = a) (hg : ∀ z ∈ A, g z = b)
    (hl : TorsionFreeFundamentalGroupSpace X) (hr : TorsionFreeFundamentalGroupSpace Y) :
    TorsionFreeFundamentalGroupSpace W := by
  have routes (u : W) (h : Joined o u) :
      ∃ p : Path o u, (u ∈ A → range p ⊆ A) ∧ (u ∈ B → range p ⊆ B) := by
    by_cases hu : u ∈ A
    · by_cases hv : u ∈ B
      · obtain ⟨p, hp⟩ := hi.joinedIn o ho u ⟨hu, hv⟩
        exact ⟨p, fun _ ↦ range_subset_iff.mpr fun t ↦ (hp t).1,
          fun _ ↦ range_subset_iff.mpr fun t ↦ (hp t).2⟩
      obtain ⟨p, hp⟩ := reach f e he ho.1 hu h
      exact ⟨p, fun _ ↦ range_subset_iff.mpr hp, fun h' ↦ (hv h').elim⟩
    have hv : u ∈ B := (hc.symm.subset (mem_univ u)).resolve_left hu
    obtain ⟨p, hp⟩ := reach g d hd ho.2 hv h
    exact ⟨p, fun h' ↦ (hu h').elim, fun _ ↦ range_subset_iff.mpr hp⟩
  choose R hR using routes
  obtain ⟨l, hl'⟩ := undo f e he ho.1
  obtain ⟨r, hr'⟩ := undo g d hd ho.2
  have := no_torsion hl (f o)
  have := no_torsion hr (g o)
  constructor
  intro x t n hn ht
  by_cases hx : Joined o x
  · let m := FundamentalGroup.fundamentalGroupMulEquivOfPath hx.somePath.symm
    apply m.injective
    rw [map_one]
    obtain ⟨p, hp⟩ := represent (m t)
    rw [← hp]
    exact torsion_at R ha hb hc ho hR (FundamentalGroup.map f o) (FundamentalGroup.map g o) l r
      (fun γ hγ ↦ ⟨hl' γ hγ, const_loop g b hg γ hγ⟩)
      (fun γ hγ ↦ ⟨hr' γ hγ, const_loop f a hf γ hγ⟩) p n hn
      (by rw [hp, ← map_pow, ht, map_one])
  obtain ⟨p, rfl⟩ := represent t
  rcases outside ha hb hc ho hi hx p with h | h
  · exact torsion_local f e he hl p h n hn ht
  · exact torsion_local g d hd hr p h n hn ht

end Torsion

omit [TopologicalSpace X] in
/-- The projection to an end is constant on the open interval collar. -/
private theorem collar_constant {a : X} {z : Arm a} (hz : z ∈ collar a) : retractLeft z = a := by
  obtain ⟨t, rfl⟩ := (WedgeAt.range_inl_union_range_inr.symm.subset (mem_univ z)).resolve_left hz
  exact retractLeft_inr _

/-- Joining arbitrary spaces by an interval preserves and reflects torsion-freeness
of the fundamental group at every base point. -/
theorem torsionFree_iff (a : X) (b : Y) :
    TorsionFreeFundamentalGroupSpace (Space a b) ↔
      TorsionFreeFundamentalGroupSpace X ∧ TorsionFreeFundamentalGroupSpace Y := by
  refine ⟨fun _ ↦ torsionFree_of_bridge a b, ?_⟩
  rintro ⟨hl, hr⟩
  have := overlap_contractible a b
  exact Torsion.of_cover (open_left a b) (open_right a b) (open_cover a b) (midpoint_mem a b)
    (isPathConnected_iff_pathConnectedSpace.mpr inferInstance)
    (projectLeft a b) (projectRight a b) (leftEquiv a b) (rightEquiv a b)
    (fun _ ↦ rfl) (fun _ ↦ rfl) a b (fun _ h ↦ collar_constant h.1)
    (fun _ h ↦ collar_constant h.2) hl hr

assert_standard_axioms torsionFree_iff

end TopologyByExample.PilotBridge
