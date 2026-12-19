/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CurveRankTest
import all TopologyByExample.Theorems.PeanoRecognitionFundamental
import TopologyByExample.Theorems.PeanoRecognitionPinch
import Mathlib.GroupTheory.Subgroup.Centralizer
import Mathlib.GroupTheory.FreeGroup.NielsenSchreier

/-!
# Commutation detects a unique circle

Choose nonzero loop classes on two injective circle images and join their
basepoints by a path. Any homotopy witnessing commutation lifts along with
these data to a compact Hausdorff test. There, distinct circles give two
windings on a figure eight which are incompatible with commutation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Function Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.CurveRank

universe u

variable {X : Type u} [TopologicalSpace X]

open CategoryTheory PolishSpaces

private theorem kernel_of_commute {G H : Type*} [Group G] [Group H] [IsFreeGroup H]
    (u : G →* H) (v : H →* Multiplicative ℤ) (a b : G) (hc : Commute a b)
    (ha : v (u a) ≠ 1) (hb : v (u b) = 1) : u b = 1 := by
  let K := Subgroup.closure ({a, b} : Set G)
  have : IsMulCommutative K := Subgroup.isMulCommutative_closure
    (Set.pairwise_pair.mpr fun _ ↦ ⟨hc, hc.symm⟩)
  let x : K := ⟨a, Subgroup.subset_closure (by simp)⟩
  let y : K := ⟨b, Subgroup.subset_closure (by simp)⟩
  exact free_image_kernel mul_comm' (u.comp K.subtype) v x y ha hb

private theorem conjugate_nontrivial {Y : Type*} [TopologicalSpace Y] (f : C(X, Y))
    {x y : X} (c : Path x y) (a : FundamentalGroup X x)
    (ha : FundamentalGroup.map f x a ≠ 1) :
    FundamentalGroup.map f y (FundamentalGroup.fundamentalGroupMulEquivOfPath c a) ≠ 1 := by
  let α : FundamentalGroupoid.mk x ≅ FundamentalGroupoid.mk y :=
    (CategoryTheory.Groupoid.isoEquivHom ..).symm ⟦c⟧
  let F := FundamentalGroupoid.map f
  intro he
  apply ha
  apply (F.mapIso α).conj.injective
  exact (congrArg CategoryTheory.End.of (F.map_conj α a)).symm.trans
    (he.trans (map_one (F.mapIso α).conj).symm)

private theorem obstruction (g : C(X, Bouquet Bool)) (e d : C(Circle, X))
    (c : Path (e 1) (d 1)) {a : FundamentalGroup Circle 1} (ha : a ≠ 1)
    (hc : Commute (FundamentalGroup.fundamentalGroupMulEquivOfPath c
      (FundamentalGroup.map e 1 a)) (FundamentalGroup.map d 1 a))
    (p q : C(Circle, Circle))
    (hp : ContinuousMap.Homotopic p (ContinuousMap.id Circle))
    (hq : ContinuousMap.Homotopic q (ContinuousMap.id Circle))
    (he : ∀ z, g (e z) = Bouquet.petalCircle false (p z))
    (hd : ∀ z, g (d z) = Bouquet.petalCircle true (q z)) : False := by
  let r (b : Bool) : C(Bouquet Bool, Circle) :=
    ⟨Bouquet.retractCircle b, Bouquet.continuous_retractCircle b⟩
  have hleft : ((r false).comp g).comp e = p := ContinuousMap.ext fun z ↦ by
    simp only [ContinuousMap.comp_apply, he, r]
    exact Bouquet.retractCircle_petalCircle_self _ _
  have hright : ((r true).comp g).comp d = q := ContinuousMap.ext fun z ↦ by
    simp only [ContinuousMap.comp_apply, hd, r]
    exact Bouquet.retractCircle_petalCircle_self _ _
  have hcross (z : Circle) : ((r false).comp g).comp d z = 1 := by
    simp only [ContinuousMap.comp_apply, hd, r]
    exact Bouquet.retractCircle_petalCircle_ne (by decide : true ≠ false) _
  rw [← hleft] at hp
  rw [← hright] at hq
  have hn := retract_nontrivial d _ hq ha
  have hl := conjugate_nontrivial _ c _ (retract_nontrivial e _ hp ha)
  have hr : FundamentalGroup.map ((r false).comp g) (d 1) (FundamentalGroup.map d 1 a) = 1 := by
    rw [← map_comp]
    exact map_constant _ _ (fun z ↦ (hcross z).trans (hcross 1).symm) _
  rw [map_comp] at hl hr hn
  have : IsFreeGroup (FundamentalGroup (Bouquet Bool) (g (d 1))) :=
    IsFreeGroup.ofMulEquiv (Bouquet.fundamentalGroupMulEquivAt _).symm
  obtain ⟨j⟩ := Circle.nonempty_fundamentalGroup_mulEquiv_int (r false (g (d 1)))
  have hz := kernel_of_commute (FundamentalGroup.map g (d 1))
    (j.toMonoidHom.comp (FundamentalGroup.map (r false) _)) _ _ hc
    (by simpa using hl) (by simp [hr])
  exact hn ((congrArg (FundamentalGroup.map (r true) _) hz).trans (map_one _))

private theorem equal_of_commute [CompactSpace X] [T2Space X] [DimAtMostOneSpace X]
    (e d : C(Circle, X)) (he : Injective e) (hd : Injective d)
    (c : Path (e 1) (d 1)) {a : FundamentalGroup Circle 1} (ha : a ≠ 1)
    (hc : Commute (FundamentalGroup.fundamentalGroupMulEquivOfPath c
      (FundamentalGroup.map e 1 a)) (FundamentalGroup.map d 1 a)) : range e = range d := by
  classical
  by_contra hn
  obtain ⟨x, hx, hxd⟩ := not_subset.mp (mt (eq_of_subset e d he hd) hn)
  obtain ⟨y, hy, hye⟩ := not_subset.mp (mt (eq_of_subset d e hd he) (Ne.symm hn))
  have he' := e.continuous.isClosedEmbedding he
  have hd' := d.continuous.isClosedEmbedding hd
  obtain ⟨U₀, V₀, hu₀, hv₀, hU, hV, hdis₀⟩ :=
    t2_separation (show x ≠ y from fun h ↦ hxd (h.symm ▸ hy))
  let U := U₀ \ range d
  let V := V₀ \ range e
  have hu : IsOpen U := hu₀.sdiff hd'.isClosed_range
  have hv : IsOpen V := hv₀.sdiff he'.isClosed_range
  have hdis : Disjoint U V := hdis₀.mono sdiff_subset sdiff_subset
  obtain ⟨p, hp, hpp⟩ := pinch (e ⁻¹' U) (hu.preimage e.continuous)
    (by obtain ⟨z, rfl⟩ := hx; exact ⟨z, hU, hxd⟩)
  obtain ⟨q, hq, hqq⟩ := pinch (d ⁻¹' V) (hv.preimage d.continuous)
    (by obtain ⟨z, rfl⟩ := hy; exact ⟨z, hV, hye⟩)
  obtain ⟨u, h₁, h₂⟩ := supported_degree he' hu p hpp
  obtain ⟨v, h₃, h₄⟩ := supported_degree hd' hv q hqq
  let g (x : X) := if x ∈ U then Bouquet.petalCircle false (u x) else Bouquet.petalCircle true (v x)
  have hle (x : X) (hx : x ∉ V) : g x = Bouquet.petalCircle false (u x) := by
    by_cases h : x ∈ U
    · simp [g, h]
    · simp [g, h, h₂ x h, h₄ x hx, petal_one]
  have hre (x : X) (hx : x ∉ U) : g x = Bouquet.petalCircle true (v x) := ite_eq_right hx
  have hcont : Continuous g := by
    rw [← continuousOn_univ, ← (show Vᶜ ∪ Uᶜ = univ by
      rw [← compl_inter, inter_comm, disjoint_iff_inter_eq_empty.mp hdis, compl_empty]),
      continuousOn_union_iff_of_isClosed hv.isClosed_compl hu.isClosed_compl]
    exact ⟨((Bouquet.continuous_petalCircle false).comp u.continuous).continuousOn.congr hle,
      ((Bouquet.continuous_petalCircle true).comp v.continuous).continuousOn.congr hre⟩
  refine obstruction ⟨g, hcont⟩ e d c ha hc p q hp hq (fun z ↦ ?_) (fun z ↦ ?_)
  · change g (e z) = _
    rw [hle _ (fun h ↦ h.2 (mem_range_self z)), h₁]
  · change g (d z) = _
    rw [hre _ (fun h ↦ h.2 (mem_range_self z)), h₃]

private theorem lift_trans {Y : Type*} [TopologicalSpace Y] {x y z : X} {a b c : Y}
    (i : C(Y, X)) (p : Path x y) (q : Path y z) (v : Path a b) (w : Path b c)
    (hp : ∀ t, i (v t) = p t) (hq : ∀ t, i (w t) = q t) (t : I) :
    i ((v.trans w) t) = (p.trans q) t := by
  rw [Path.trans_apply, Path.trans_apply]
  split
  · exact hp _
  · exact hq _

private theorem lift_homotopy {Y : Type*} [TopologicalSpace Y] {x y : X} {a b : Y}
    (i : C(Y, X)) (hi : Injective i) {p q : Path x y} {v w : Path a b}
    (hp : ∀ t, i (v t) = p t) (hq : ∀ t, i (w t) = q t)
    (H : p.Homotopy q) (F : C(I × I, Y)) (hF : ∀ u, i (F u) = H u) :
    v.Homotopic w := by
  exact ⟨{ toFun := F
           continuous_toFun := F.continuous
           map_zero_left := fun t ↦ hi ((hF _).trans ((H.apply_zero t).trans (hp t).symm))
           map_one_left := fun t ↦ hi ((hF _).trans ((H.apply_one t).trans (hq t).symm))
           prop' := fun t y hy ↦ hi ((hF _).trans ((H.prop' t y hy).trans (hp y).symm)) }⟩

/-- Nontrivial circle classes cannot commute after transport to a common
basepoint unless their injective circle images coincide. -/
theorem equal_of_commuting (ht : Test X) (e f : C(Circle, X)) (he : Injective e)
    (hf : Injective f) (c : Path (e 1) (f 1)) (a : FundamentalGroup Circle 1) (ha : a ≠ 1)
    (hc : Commute (FundamentalGroup.fundamentalGroupMulEquivOfPath c
      (FundamentalGroup.map e 1 a)) (FundamentalGroup.map f 1 a)) : range e = range f := by
  obtain ⟨l, hl⟩ := Path.Homotopic.Quotient.mk_surjective a.toPath
  have heq : FundamentalGroup.fromPath ⟦l⟧ = a := CategoryTheory.End.ext hl
  subst a
  let p := c.symm.trans ((l.map e.continuous).trans c)
  let q := l.map f.continuous
  have h : (q.trans p).Homotopic (p.trans q) :=
    Quotient.exact (congrArg CategoryTheory.End.asHom hc.eq)
  obtain ⟨H⟩ := h
  let D := (Circle ⊕ Circle) ⊕ (I ⊕ I × I)
  let F : C(D, X) := ⟨Sum.elim (Sum.elim e f) (Sum.elim c H),
    continuous_sum_dom.mpr ⟨continuous_sum_dom.mpr ⟨e.continuous, f.continuous⟩,
      continuous_sum_dom.mpr ⟨c.continuous, H.continuous⟩⟩⟩
  have : FirstCountableTopology (Circle ⊕ Circle) := DispersionCompact.firstCountable_sum
  have : FirstCountableTopology (I ⊕ I × I) := DispersionCompact.firstCountable_sum
  have : FirstCountableTopology D := DispersionCompact.firstCountable_sum
  obtain ⟨K, t, hk, h₂, hd, g, i, hi, hg⟩ := ht.factor F
  let u : C(Circle, K) := ⟨fun z ↦ g (.inl (.inl z)),
    g.continuous.comp (continuous_inl.comp continuous_inl)⟩
  let v : C(Circle, K) := ⟨fun z ↦ g (.inl (.inr z)),
    g.continuous.comp (continuous_inl.comp continuous_inr)⟩
  have hu (z : Circle) : i (u z) = e z := DFunLike.congr_fun hg (.inl (.inl z))
  have hv (z : Circle) : i (v z) = f z := DFunLike.congr_fun hg (.inl (.inr z))
  have hu' : Injective u := fun _ _ h ↦ he ((hu _).symm.trans ((congrArg i h).trans (hu _)))
  have hv' : Injective v := fun _ _ h ↦ hf ((hv _).symm.trans ((congrArg i h).trans (hv _)))
  have hw (s : I) : i (g (.inr (.inl s))) = c s := DFunLike.congr_fun hg (.inr (.inl s))
  let w : Path (u 1) (v 1) :=
    ⟨⟨fun s ↦ g (.inr (.inl s)), g.continuous.comp (continuous_inr.comp continuous_inl)⟩,
      hi ((hw 0).trans (c.source.trans (hu 1).symm)),
      hi ((hw 1).trans (c.target.trans (hv 1).symm))⟩
  let G : C(I × I, K) := ⟨fun z ↦ g (.inr (.inr z)),
    g.continuous.comp (continuous_inr.comp continuous_inr)⟩
  have hG (z : I × I) : i (G z) = H z := DFunLike.congr_fun hg (.inr (.inr z))
  let r := w.symm.trans ((l.map u.continuous).trans w)
  let s := l.map v.continuous
  have hr : ∀ z, i (r z) = p z :=
    lift_trans i _ _ _ _ (fun z ↦ hw (unitInterval.symm z))
      (lift_trans i _ _ _ _ (fun z ↦ hu (l z)) hw)
  have hs : ∀ z, i (s z) = q z := fun z ↦ hv (l z)
  have h' := lift_homotopy i hi (lift_trans i q p s r hs hr) (lift_trans i p q r s hr hs) H G hG
  have huv := equal_of_commute u v hu' hv' w ha
    (CategoryTheory.End.ext (Path.Homotopic.Quotient.eq.mpr h'))
  rw [← show i ∘ u = e from funext hu, ← show i ∘ v = f from funext hv,
    range_comp, range_comp, huv]

/-- Abelian fundamental groups allow at most one injective circle image in
each path component. -/
theorem equal_of_abelian (ht : Test X) [hab : AbelianFundamentalGroupSpace X]
    (e f : C(Circle, X)) (he : Injective e) (hf : Injective f) (hj : Joined (e 1) (f 1)) :
    range e = range f := by
  obtain ⟨i⟩ := Circle.nonempty_fundamentalGroup_mulEquiv_int 1
  have : Nontrivial (FundamentalGroup Circle 1) := i.toEquiv.nontrivial
  obtain ⟨a, ha⟩ := exists_ne (1 : FundamentalGroup Circle 1)
  exact equal_of_commuting ht e f he hf hj.somePath a ha (hab.out _ _ _)

end TopologyByExample.CurveRank
