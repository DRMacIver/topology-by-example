/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import Mathlib.GroupTheory.FreeGroup.Reduce
public import Mathlib.SetTheory.Cardinal.Free
public import Mathlib.SetTheory.Ordinal.Arithmetic
public import Mathlib.SetTheory.Ordinal.Exponential
public import Mathlib.Topology.Baire.CompleteMetrizable
public import TopologyByExample.Spaces.General.Bundle07
public import TopologyByExample.Spaces.General.Bundle08
public import TopologyByExample.Spaces.General.Bundle09
public import TopologyByExample.Spaces.General.Bundle24
import all TopologyByExample.Spaces.General.Bundle24
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle01
public import TopologyByExample.Spaces.SetTheoretic.Bundle05
public import TopologyByExample.Spaces.SetTheoretic.Bundle08
public import TopologyByExample.Theorems.Compactness.Bundle01
public import TopologyByExample.Theorems.Connectedness.Bundle04
public import TopologyByExample.Theorems.Connectedness.Bundle08
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.General.Bundle02
public import TopologyByExample.Theorems.General.Bundle07
public import TopologyByExample.Theorems.General.Bundle18
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.MetricAndDimension.Bundle01
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PiBase.Bundle01
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.Separation.Bundle02
public import TopologyByExample.Theorems.Separation.Bundle04

/-!
# `TopologyByExample.Spaces.OrderAndOrdinal.Bundle11`

Consolidated from 16 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.BlockTrees
section _Consolidated_001

/-!
# Trees of hyperconnected blocks

Use the free group to index stars with rigid topologies. A coordinate
projection is constant on every star except its own. This determines the
homeomorphisms, giving both rigid and uniquely homogeneous cut-point spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.BlockTrees

open FreeGroup
open FewMapsLimits (BlockOpen)

/-- Vertices of the tree. -/
abbrev G := FreeGroup ℕ

/-- The star rooted at g, with the centre at index zero. -/
def star (g : G) : ℕ → G
  | 0 => g
  | n+1 => g * of n

/-- Read the first positive step, returning zero if there is no first
step or it is negative. -/
def coord (j z : G) : ℕ :=
  match (j⁻¹ * z).toWord.head? with
  | some (n, true) => n+1
  | _ => 0

private theorem center (j : G) : coord j j = 0 := by simp [coord]

private theorem own (j : G) (n : ℕ) : coord j (star j n) = n := by
  cases n <;> simp [star, coord]

private theorem away {j g : G} (h : j ≠ g) (n : ℕ) :
    coord j (star g n) = coord j g := by
  cases n with
  | zero => rfl
  | succ n =>
    have he : (j⁻¹ * g).toWord ≠ [] := by simpa [toWord_eq_nil_iff, inv_mul_eq_one] using h
    unfold coord
    rw [star, ← mul_assoc, of, toWord_mul_mk_eq]
    cases hw : (j⁻¹ * g).toWord with
    | nil => exact (he hw).elim
    | cons a l =>
      cases l with
      | nil =>
        by_cases h' : a = (n, false)
        · simp [h']
        simp [h']
      | cons b l => split_ifs <;> simp

private theorem distinguish {z w : G} (h : ∀ j, coord j z = coord j w) : z = w := by
  have h0 : coord z w = 0 := (h z).symm.trans (center z)
  cases he : (z⁻¹ * w).toWord with
  | nil => simpa [toWord_eq_nil_iff, inv_mul_eq_one] using he
  | cons a l =>
    rcases a with ⟨n, _ | _⟩
    · let k := z * (of n)⁻¹
      have ek : z = star k (n+1) := by simp [k, star]
      have hm : coord k w = n+1 := (h k).symm.trans (by conv_lhs => rw [ek]; exact own k _)
      have hw : (k⁻¹ * w).toWord = l := by
        rw [show k⁻¹ * w = of n * (z⁻¹ * w) by simp [k, mul_assoc], of, toWord_mk_mul_eq]
        simp [he]
      have hr := isReduced_toWord (x := z⁻¹ * w)
      rw [he] at hr
      unfold coord at hm
      rw [hw] at hm
      cases l with
      | nil => simp at hm
      | cons a l =>
        rcases a with ⟨m, _ | _⟩
        · simp at hm
        simp at hm
        subst m
        simp [isReduced_cons_cons] at hr
    simp [coord, he] at h0

private theorem propagate (P : G → Prop)
    (step : ∀ g n, P g ↔ P (g * of n)) {x : G} (hx : P x) (z : G) : P z := by
  have aux (w : G) (g : G) : P g ↔ P (g*w) := by
    induction w using FreeGroup.induction_on generalizing g with
    | one => simp
    | of n => exact step _ _
    | inv_of n _ => simpa using (step (g * (of n)⁻¹) n).symm
    | mul u v hu hv => simpa [mul_assoc] using (hu g).trans (hv (g * u))
  simpa using (aux (x⁻¹ * z) x).mp hx

private theorem pair {j k : G} (hne : j ≠ k) (z : G) :
    coord j z = coord j k ∨ coord k z = coord k j := by
  refine propagate (fun w ↦ coord j w = coord j k ∨ coord k w = coord k j)
    ?_ (x := j) (.inr rfl) z
  intro g n
  by_cases hj : j = g
  · subst g
    have ha := away hne.symm (n+1)
    rw [star] at ha
    simp [ha]
  have ha := away hj (n+1)
  rw [star] at ha
  by_cases hk : k = g
  · simp [ha, hk]
  have hb := away hk (n+1)
  rw [star] at hb
  rw [ha, hb]

/-- The topology depends on the assignment c of block types. -/
def Tree (_c : G → ℕ) := G

/-- The bijection taking a word to the vertex it names. -/
def vertex (c : G → ℕ) : G ≃ Tree c := Equiv.refl _

/-- Include a star in the tree. -/
def arm (c : G → ℕ) (g : G) := vertex c ∘ star g

variable {c : G → ℕ}

instance : Countable (Tree c) := (vertex c).surjective.countable

instance : Infinite (Tree c) := Infinite.of_injective (vertex c ∘ of)
  ((vertex c).injective.comp of_injective)

instance : TopologicalSpace (Tree c) where
  IsOpen U := ∀ g, BlockOpen (c g) (arm c g ⁻¹' U)
  isOpen_univ := fun _ ↦
    ⟨fun _ _ ↦ Eventually.of_forall fun _ ↦ trivial,
      fun _ ↦ Eventually.of_forall fun _ ↦ Eventually.of_forall fun _ ↦ trivial⟩
  isOpen_inter _ _ hu hv := fun g ↦ (hu g).inter (hv g)
  isOpen_sUnion S hs := by
    intro g
    constructor
    · rintro x ⟨A, ha, hx⟩
      exact (hs _ ha g |>.inside x hx).mono fun _ h ↦ mem_sUnion_of_mem h ha
    rintro ⟨x, A, ha, hx⟩
    filter_upwards [(hs _ ha g).many ⟨x, hx⟩] with y hy
    exact hy.mono fun _ h ↦ mem_sUnion_of_mem h ha

private theorem op {U : Set (Tree c)} : IsOpen U ↔ ∀ g, BlockOpen (c g) (arm c g ⁻¹' U) := Iff.rfl

private theorem arm_inj (c : G → ℕ) (g : G) : Function.Injective (arm c g) :=
  (vertex c).injective.comp (Function.LeftInverse.injective (own g))

private theorem cofinite_open {i : ℕ} {V : Set ℕ} (h : Vᶜ.Finite) :
    BlockOpen i V := by
  have he (x) : FewMapsLimits.Large i V x :=
    (FewMapsLimits.avoid i x _ h).mono fun _ he ↦ not_not.mp he
  exact ⟨fun x _ ↦ he x, fun _ ↦ Eventually.of_forall he⟩

instance : T1Space (Tree c) := by
  constructor
  intro z
  refine isOpen_compl_iff.mp (op.mpr fun g ↦ cofinite_open ?_)
  rw [preimage_compl, compl_compl]
  exact (finite_singleton z).preimage (arm_inj c g).injOn

private theorem connected : PreconnectedSpace (Tree c) := by
  refine preconnectedSpace_iff_clopen.mpr fun S hs ↦ ?_
  rcases S.eq_empty_or_nonempty with h | ⟨z, hz⟩
  · exact .inl h
  obtain ⟨x, rfl⟩ := (vertex c).surjective z
  refine .inr (eq_univ_of_forall fun w ↦ ?_)
  obtain ⟨v, rfl⟩ := (vertex c).surjective w
  refine propagate (fun g ↦ vertex c g ∈ S) ?_ hz v
  intro g n
  have e (a b : ℕ) (ha : arm c g a ∈ S) (hb : arm c g b ∉ S) : False := by
    obtain ⟨_, hu, hv⟩ := FewMapsLimits.meet (op.mp hs.isOpen g)
      (op.mp hs.compl.isOpen g) ⟨a, ha⟩ ⟨b, hb⟩
    exact hv hu
  exact ⟨fun h ↦ by_contra (e 0 (n+1) h), fun h ↦ by_contra (e (n+1) 0 h)⟩

private theorem project_open (j : G) {V : Set ℕ} (hv : BlockOpen (c j) V) :
    IsOpen ((coord j ∘ (vertex c).symm) ⁻¹' V) := by
  apply op.mpr
  intro g
  by_cases h : j = g
  · subst g
    simpa [arm, preimage_preimage, Function.comp_def, own] using hv
  by_cases he : coord j g ∈ V
  · exact FewMapsLimits.opens_of_all (by simp [arm, away h, he])
  exact FewMapsLimits.opens_of_none (by simp [arm, away h, he])

/-- The two sides after deleting a vertex are distinguished by its own coordinate. -/
theorem cut : CutPointSpace (Tree c) := by
  have : ConnectedSpace (Tree c) := { connected with toNonempty := inferInstance }
  refine ⟨fun z ↦ ?_⟩
  obtain ⟨j, rfl⟩ := (vertex c).surjective z
  let U := (coord j ∘ (vertex c).symm) ⁻¹' {0}ᶜ
  let V := Uᶜ ∩ {vertex c j}ᶜ
  have hu : IsOpen U := project_open j (FewMapsLimits.singleton_compl _ _)
  have hv : IsOpen V := by
    apply op.mpr
    intro g
    by_cases he : j = g
    · subst g
      apply FewMapsLimits.opens_of_none
      rintro (_ | n)
      · simp [V, arm, star]
      simp [V, U, arm, own]
    by_cases hk : coord j g = 0
    · apply cofinite_open
      have ht : arm c g ⁻¹' V = arm c g ⁻¹' {vertex c j}ᶜ := by
        ext; simp [V, U, arm, away he, hk]
      rw [ht, preimage_compl, compl_compl]
      exact (finite_singleton _).preimage (arm_inj c g).injOn
    exact FewMapsLimits.opens_of_none (by simp [V, U, arm, away he, hk])
  have hm : arm c j 1 ∈ U := by simp [U, arm, own]
  have hj : vertex c j ∉ U := by simp [U, center]
  let k := j * (of 0)⁻¹
  have hne : j ≠ k := by simp [k]
  have hk : coord j k = 0 := by
    rw [← away hne 1, show star k 1 = j by simp [k, star], center]
  intro hc
  obtain ⟨_, _, h1, h2⟩ := hc U V hu hv (fun y hy ↦
    (em (y ∈ U)).imp_right fun h ↦ ⟨h, hy⟩)
    ⟨_, fun e ↦ hj ((show arm c j 1 = vertex c j from e) ▸ hm), hm⟩
    ⟨vertex c k, by simp [Ne.symm hne], by simp [V, U, hk, Ne.symm hne]⟩
  exact h2.1 h1

private theorem along_star (f : Tree c ≃ₜ Tree c) (g : G) :
    ∃ j, c g = c j ∧ ∀ n, f (arm c g n) = arm c j n := by
  let w (n : ℕ) := (vertex c).symm (f (arm c g n))
  have hc (k : G) : (∃ t, ∀ n, coord k (w n) = t) ∨
      (c g = c k ∧ (fun n ↦ coord k (w n)) = id) :=
    FewMapsLimits.classify_blocks (f := fun n ↦ coord k (w n)) fun V hv ↦
      op.mp ((project_open k hv).preimage f.continuous) g
  obtain ⟨j, hj⟩ : ∃ j, coord j (w 0) ≠ coord j (w 1) := by
    by_contra! he
    exact Nat.zero_ne_one ((arm_inj c g) (f.injective
      ((vertex c).symm.injective (distinguish he))))
  obtain ⟨he, hid⟩ := (hc j).resolve_left (by
    rintro ⟨t, ht⟩
    exact hj ((ht 0).trans (ht 1).symm))
  have h (n) : coord j (w n) = n := congrFun hid n
  refine ⟨j, he, fun n ↦ (vertex c).symm.injective (distinguish fun k ↦ ?_)⟩
  change coord k (w n) = coord k ((vertex c).symm (vertex c (star j n)))
  rw [Equiv.symm_apply_apply]
  by_cases hne : j = k
  · rw [← hne, h, own]
  rw [away (Ne.symm hne)]
  rcases hc k with ⟨t, ht⟩ | ⟨_, hi⟩
  · let m := coord j k + 1
    have e := (pair hne (w m)).resolve_left (by rw [h]; exact Nat.succ_ne_self _)
    exact (ht n).trans ((ht m).symm.trans e)
  let m := coord j k + coord k j + 1
  have e := pair hne (w m)
  have e' : coord k (w m) = m := congrFun hi m
  rw [h, e'] at e
  omega

/-- Homeomorphisms preserve the assigned block types and act by left translation. -/
theorem translations (f : Tree c ≃ₜ Tree c) (x y : G) :
    let a := (vertex c).symm (f (vertex c x))
    c x = c a ∧ f (vertex c y) = vertex c (a * x⁻¹ * y) := by
  let F (g : G) := (vertex c).symm (f (vertex c g))
  have h (g : G) : c g = c (F g) ∧ ∀ n, F (g * of n) = F g * of n := by
    obtain ⟨j, he, hj⟩ := along_star f g
    have hh : F g = j := by simpa [F, arm, star] using congrArg (vertex c).symm (hj 0)
    rw [hh]
    exact ⟨he, fun n ↦ by simpa [F, arm, star] using congrArg (vertex c).symm (hj (n+1))⟩
  refine ⟨(h x).1, (vertex c).symm.injective ?_⟩
  rw [Equiv.symm_apply_apply]
  apply propagate (fun g ↦ F g = F x * x⁻¹ * g) _ (x := x) (by simp)
  intro g n
  rw [(h g).2, ← mul_assoc, mul_left_inj]

/-- A distinct type at every vertex. -/
def different : G → ℕ := Kannan.reindex G ℕ

/-- Both trees have countably infinite underlying sets. -/
theorem countable_card {c : G → ℕ} : Cardinal.mk (Tree c) = Cardinal.aleph0 :=
  Cardinal.mk_eq_aleph0 _

/-- With distinct block types, every homeomorphism is trivial. -/
theorem rigid : RigidSpace (Tree different) := by
  constructor
  intro f
  refine Homeomorph.ext fun z ↦ ?_
  obtain ⟨g, rfl⟩ := (vertex different).surjective z
  have h := (translations f g g).1
  exact ((Kannan.reindex G ℕ).injective h |>.symm) |>.trans rfl

/-- The constant assignment using just the zeroth block. -/
def same : G → ℕ := fun _ ↦ 0

private theorem shift_cont (a : G) :
    Continuous (vertex same ∘ (a * ·) ∘ (vertex same).symm) := by
  refine continuous_def.mpr fun U hu ↦ op.mpr fun g ↦ ?_
  have he : (vertex same ∘ (a * ·) ∘ (vertex same).symm) ∘ arm same g =
      arm same (a*g) := by
    funext n
    cases n <;> simp [arm, star, mul_assoc]
  rw [← preimage_comp, he]
  exact op.mp hu (a*g)

private def shift (a : G) : Tree same ≃ₜ Tree same where
  toFun := vertex same ∘ (a * ·) ∘ (vertex same).symm
  invFun := vertex same ∘ (a⁻¹ * ·) ∘ (vertex same).symm
  left_inv := by intro x; simp
  right_inv := by intro x; simp
  continuous_toFun := shift_cont _
  continuous_invFun := shift_cont _

/-- The translations act simply transitively when all block types coincide. -/
theorem unique : UniquelyHomogeneousSpace (Tree same) := by
  constructor
  intro x y
  obtain ⟨g, rfl⟩ := (vertex same).surjective x
  obtain ⟨k, rfl⟩ := (vertex same).surjective y
  refine ⟨shift (k * g⁻¹), by simp [shift], fun f he ↦ ?_⟩
  refine Homeomorph.ext fun z ↦ ?_
  obtain ⟨w, rfl⟩ := (vertex same).surjective z
  simpa [he, shift] using (translations f g w).2

private theorem project_cont (j : G) :
    Continuous (FewMapsLimits.Space.b (c j) ∘ coord j ∘ (vertex c).symm) := by
  apply continuous_def.mpr
  exact fun _ hu ↦ project_open j ((FewMapsLimits.op.mp hu).block _)

/-- Each star contains only finitely many terms of a putative injective
convergent sequence. Its range minus the limit would therefore be closed. -/
theorem not_sequence : ¬ HasNontrivialConvergentSequence (Tree c) := by
  intro h
  obtain ⟨f, z, hi, ht⟩ := h.out
  have hf (j : G) : (arm c j ⁻¹' range f).Finite := by
    by_contra hn
    let e := (show (arm c j ⁻¹' range f).Infinite from hn).natEmbedding _
    let w (n : ℕ) := (e n).val
    have hw : Function.Injective w := Subtype.val_injective.comp e.injective
    choose t h using fun n ↦ show ∃ m, f m = arm c j (w n) from (e n).property
    have hti : Function.Injective t := fun _ _ he ↦ hw (arm_inj c j
      ((h _).symm.trans ((congrArg f he).trans (h _))))
    let g := FewMapsLimits.Space.b (c j) ∘ coord j ∘ (vertex c).symm
    apply FewMapsLimits.not_sequence
    refine ⟨FewMapsLimits.Space.b (c j) ∘ w, g z, (FewMapsLimits.b_inj _).comp hw, ?_⟩
    apply ((project_cont j).tendsto z |>.comp (ht.comp hti.nat_tendsto_atTop)).congr
    intro n
    change FewMapsLimits.Space.b (c j) (coord j ((vertex c).symm (f (t n)))) = _
    simp [h, arm, own]
  have ho : IsOpen (range f \ {z})ᶜ := by
    apply op.mpr
    intro j
    apply cofinite_open
    rw [preimage_compl, compl_compl]
    exact (hf j).subset (preimage_mono sdiff_subset)
  obtain ⟨n, hn⟩ := (ht.eventually (ho.mem_nhds (x := z) (by simp))).exists
  obtain ⟨m, hm, hmn⟩ := ((ht.eventually (ho.mem_nhds (x := z) (by simp))).and
    (eventually_gt_atTop n)).exists
  exact hmn.ne (hi ((show f n = z by simpa using hn).trans
    (show f m = z by simpa using hm).symm))

end TopologyByExample.BlockTrees

namespace TopologyByExample

/-- A compact preconnected subset in an anticompact T₁ space is finite and discrete. -/
theorem punctiform_of_anticompact_t1 {X : Type*} [TopologicalSpace X] [T1Space X]
    [h : AnticompactSpace X] : PunctiformSpace X :=
  ⟨fun K hk hc ↦ hc.isDiscrete_iff_subsingleton.mp (h.finite_of_isCompact K hk).isDiscrete⟩

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.CHBouquetOrdinalProfile
section _Consolidated_002

/-!
# Remaining Lipham-study properties of `CHBouquet.Ordinal`

Under the continuum hypothesis, we complete the 19-property Lipham-study profile of
`CHBouquet.Ordinal` (`metric-port-bouquet-ordinal`): it is non-separable, not first-countable,
Baire, not homogeneous, and admits a countable dispersion set (the shared ports).

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.CHBouquet.Ordinal

variable (hCH : continuum.{0} = aleph 1)

private abbrev Y := Conj5Complete.Space hCH
private abbrev P := Conj5Complete.ports hCH
private abbrev p0 : P hCH := CHBouquet.port hCH

private theorem isClosed_P : IsClosed (P hCH) :=
  Conj5Complete.isClosed_of_subset_ports hCH Subset.rfl

private theorem isOpen_P_compl : IsOpen (P hCH)ᶜ :=
  (isClosed_P hCH).isOpen_compl

/-- In `Conj5Complete.Space hCH`, every nonempty open set meets `Pᶜ` (since the space is connected
and nontrivial, while every subset of `P` is closed). -/
private theorem dense_P_compl : Dense (P hCH)ᶜ := by
  rw [dense_iff_inter_open]
  intro U hUo ⟨y, hyU⟩
  by_cases hyP : y ∈ P hCH
  · have hPsub : IsClosed (P hCH \ {y}) :=
      Conj5Complete.isClosed_of_subset_ports hCH sdiff_subset
    have hVopen : IsOpen (U \ (P hCH \ {y})) := hUo.sdiff hPsub
    have hyV : y ∈ U \ (P hCH \ {y}) := ⟨hyU, fun h ↦ h.2 rfl⟩
    have hnot_iso : ¬IsOpen ({y} : Set (Y hCH)) := by
      intro hyo
      have hclopen : IsClopen ({y} : Set (Y hCH)) := ⟨isClosed_singleton, hyo⟩
      have hconn : PreconnectedSpace (Y hCH) :=
        (Conj5Complete.biconnected_no_dispersion hCH).1.toPreconnectedSpace
      rcases isClopen_iff.mp hclopen with hemp | huniv
      · exact (singleton_nonempty y).ne_empty hemp
      · obtain ⟨a, b, hab⟩ := (inferInstance : Nontrivial (Y hCH))
        have ha : a = y := mem_singleton_iff.mp (huniv ▸ mem_univ a)
        have hb : b = y := mem_singleton_iff.mp (huniv ▸ mem_univ b)
        exact hab (ha.trans hb.symm)
    have hne : ((U \ (P hCH \ {y})) \ {y}).Nonempty := by
      by_contra h
      rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at h
      have heq : U \ (P hCH \ {y}) = {y} := Subset.antisymm h (singleton_subset_iff.mpr hyV)
      exact hnot_iso (heq ▸ hVopen)
    obtain ⟨z, ⟨hzU, hznot⟩, hzy⟩ := hne
    refine ⟨z, hzU, fun hzP ↦ hznot ⟨hzP, hzy⟩⟩
  · exact ⟨y, hyU, hyP⟩

/-- The inclusion of the bulk of copy `b` into `CHBouquet.Ordinal hCH`. -/
private def bulkEmb (b : OmegaOne) (y : ↥(P hCH)ᶜ) : Ordinal hCH :=
  PortAdjunction.bulk b y

private theorem bulkEmb_injective (b : OmegaOne) : Function.Injective (bulkEmb hCH b) :=
  fun _ _ h ↦ (PortAdjunction.bulk.inj h).2

private theorem copy_eq_bulk_iff (b b' : OmegaOne) (y : Y hCH) (z : ↥(P hCH)ᶜ) :
    PortBouquet.copy OmegaOne (p0 hCH) b' y = bulkEmb hCH b z ↔ b' = b ∧ y = z.val := by
  by_cases hyP : y ∈ P hCH
  · have hsp : PortBouquet.copy OmegaOne (p0 hCH) b' y =
        PortAdjunction.spine (PortBouquet.attach OmegaOne (p0 hCH) b' ⟨y, hyP⟩) := by
      simpa [PortBouquet.copy] using
        PortAdjunction.copy_port (attach := PortBouquet.attach OmegaOne (p0 hCH)) b' ⟨y, hyP⟩
    rw [hsp]
    constructor
    · intro h; cases h
    · rintro ⟨_, rfl⟩; exact False.elim (z.property hyP)
  · have hbk : PortBouquet.copy OmegaOne (p0 hCH) b' y = PortAdjunction.bulk b' ⟨y, hyP⟩ := by
      simpa [PortBouquet.copy] using
        PortAdjunction.copy_nonport (attach := PortBouquet.attach OmegaOne (p0 hCH)) b' ⟨y, hyP⟩
    rw [hbk, bulkEmb]
    constructor
    · intro h
      have hinj := PortAdjunction.bulk.inj h
      exact ⟨hinj.1, congrArg Subtype.val hinj.2⟩
    · rintro ⟨rfl, hyz⟩
      have hsub : (⟨y, hyP⟩ : ↥(P hCH)ᶜ) = z := Subtype.ext hyz
      rw [hsub]

private theorem isOpenEmbedding_bulkEmb (b : OmegaOne) :
    IsOpenEmbedding (bulkEmb hCH b) := by
  have hcont : Continuous (bulkEmb hCH b) := by
    have heq : bulkEmb hCH b = PortBouquet.copy OmegaOne (p0 hCH) b ∘ Subtype.val := by
      funext y
      exact (PortAdjunction.copy_nonport b y).symm
    rw [heq]
    exact (PortAdjunction.continuous_copy b).comp continuous_subtypeVal
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap hcont (bulkEmb_injective hCH b) ?_
  intro U hUo
  rw [PortAdjunction.isOpen_iff]
  constructor
  · have : PortAdjunction.spine ⁻¹' (bulkEmb hCH b '' U) = ∅ := by
      ext z; simp [bulkEmb]
    rw [this]; exact isOpen_empty
  · intro b'
    by_cases hbb : b' = b
    · subst hbb
      have hpre : PortBouquet.copy OmegaOne (p0 hCH) b' ⁻¹' (bulkEmb hCH b' '' U) =
          Subtype.val '' U := by
        ext y
        simp only [mem_preimage, mem_image]
        constructor
        · rintro ⟨z, hzU, hEq⟩
          exact ⟨z, hzU, ((copy_eq_bulk_iff hCH b' b' y z).mp hEq.symm).2.symm⟩
        · rintro ⟨z, hzU, rfl⟩
          exact ⟨z, hzU, ((copy_eq_bulk_iff hCH b' b' z.val z).mpr ⟨rfl, rfl⟩).symm⟩
      rw [hpre]
      exact (isOpen_P_compl hCH).isOpenEmbedding_subtypeVal.isOpenMap U hUo
    · have hpre : PortBouquet.copy OmegaOne (p0 hCH) b' ⁻¹' (bulkEmb hCH b '' U) = ∅ := by
        ext y
        simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists, not_and]
        intro z _ hEq
        exact hbb ((copy_eq_bulk_iff hCH b b' y z).mp hEq.symm).1
      rw [hpre]; exact isOpen_empty

private theorem isOpen_range_bulkEmb (b : OmegaOne) :
    IsOpen (range (bulkEmb hCH b)) :=
  (isOpenEmbedding_bulkEmb hCH b).isOpen_range

private theorem nonempty_P_compl : ((P hCH)ᶜ : Set (Y hCH)).Nonempty := by
  obtain ⟨z, -, hz⟩ := (dense_iff_inter_open.mp (dense_P_compl hCH)) univ isOpen_univ univ_nonempty
  exact ⟨z, hz⟩

/-- The bouquet over `ω₁` is not separable: the bulks of the `ω₁` copies form an uncountable
family of pairwise disjoint nonempty open sets. -/
theorem not_separableSpace : ¬SeparableSpace (Ordinal hCH) := by
  rintro ⟨D, hDcnt, hDden⟩
  obtain ⟨y₀, hy₀⟩ := nonempty_P_compl hCH
  have hmeet : ∀ b : OmegaOne, ∃ d ∈ D, d ∈ range (bulkEmb hCH b) := fun b ↦ by
    obtain ⟨d, hdR, hdD⟩ := (dense_iff_inter_open.mp hDden) (range (bulkEmb hCH b))
      (isOpen_range_bulkEmb hCH b) ⟨bulkEmb hCH b ⟨y₀, hy₀⟩, mem_range_self _⟩
    exact ⟨d, hdD, hdR⟩
  choose f hfD hfR using hmeet
  have hf_inj : Function.Injective f := fun b₁ b₂ hEq ↦ by
    obtain ⟨z₁, hz₁⟩ := hfR b₁
    obtain ⟨z₂, hz₂⟩ := hfR b₂
    have hbulkeq : PortAdjunction.bulk b₁ z₁ = PortAdjunction.bulk b₂ z₂ :=
      hz₁.trans (hEq.trans hz₂.symm)
    exact (PortAdjunction.bulk.inj hbulkeq).1
  have hcnt : Countable OmegaOne :=
    let _ : Countable D := hDcnt.to_subtype
    Function.Injective.countable (f := fun b ↦ (⟨f b, hfD b⟩ : D))
      fun b₁ b₂ h ↦ hf_inj (congrArg Subtype.val h)
  exact not_countable (α := OmegaOne) hcnt

private theorem exists_other_port : Nonempty (PortBouquet.Other (p0 hCH)) := by
  obtain ⟨y, hyP, hyne⟩ := (Conj5Complete.infinite_ports hCH).nontrivial.exists_ne (p0 hCH).val
  exact ⟨⟨⟨y, hyP⟩, fun h ↦ hyne (congrArg Subtype.val h)⟩⟩

private theorem not_isCountablyGenerated_nhds_shared (q : PortBouquet.Other (p0 hCH)) :
    ¬(𝓝 (PortBouquet.shared OmegaOne (p0 hCH) q)).IsCountablyGenerated := by
  intro hcg
  obtain ⟨V, hV⟩ := Filter.exists_antitone_basis (𝓝 (PortBouquet.shared OmegaOne (p0 hCH) q))
  let emb : ℕ ↪ OmegaOne := Infinite.natEmbedding OmegaOne
  have hpick : ∀ n : ℕ, ∃ z : ↥(P hCH)ᶜ, bulkEmb hCH (emb n) z ∈ V n := fun n ↦ by
    have hVn : V n ∈ 𝓝 (PortBouquet.shared OmegaOne (p0 hCH) q) := hV.mem n
    obtain ⟨U, hUV, hUo, hqU⟩ := mem_nhds_iff.mp hVn
    have hpre_open : IsOpen (PortBouquet.copy OmegaOne (p0 hCH) (emb n) ⁻¹' U) :=
      hUo.preimage (PortAdjunction.continuous_copy (emb n))
    have hq_mem : q.point.val ∈ PortBouquet.copy OmegaOne (p0 hCH) (emb n) ⁻¹' U := by
      change PortBouquet.copy OmegaOne (p0 hCH) (emb n) q.point.val ∈ U
      rw [PortBouquet.copy_shared]
      exact hqU
    obtain ⟨y, hypre, hyP⟩ := (dense_iff_inter_open.mp (dense_P_compl hCH)) _ hpre_open
      ⟨q.point.val, hq_mem⟩
    refine ⟨⟨y, hyP⟩, hUV ?_⟩
    have hcopy : PortBouquet.copy OmegaOne (p0 hCH) (emb n) y = bulkEmb hCH (emb n) ⟨y, hyP⟩ :=
      (copy_eq_bulk_iff hCH (emb n) (emb n) y ⟨y, hyP⟩).mpr ⟨rfl, rfl⟩
    exact hcopy ▸ hypre
  choose z hzV using hpick
  let S : Set (Ordinal hCH) := range (fun n ↦ bulkEmb hCH (emb n) (z n))
  have hSclosed : IsClosed S := by
    rw [PortAdjunction.isClosed_iff]
    constructor
    · have : PortAdjunction.spine ⁻¹' S = ∅ := by
        ext w; simp [S, bulkEmb]
      rw [this]; exact isClosed_empty
    · intro b
      by_cases hb : ∃ n, emb n = b
      · obtain ⟨n, rfl⟩ := hb
        have hpre : PortBouquet.copy OmegaOne (p0 hCH) (emb n) ⁻¹' S = {(z n).val} := by
          ext y
          simp only [mem_preimage, S, mem_range, mem_singleton_iff]
          constructor
          · rintro ⟨m, hEq⟩
            obtain ⟨hmn, hyz⟩ := (copy_eq_bulk_iff hCH (emb m) (emb n) y (z m)).mp hEq.symm
            have hnm : m = n := emb.injective hmn.symm
            subst hnm
            exact hyz
          · rintro rfl
            exact ⟨n, ((copy_eq_bulk_iff hCH (emb n) (emb n) (z n).val (z n)).mpr ⟨rfl, rfl⟩).symm⟩
        rw [hpre]; exact isClosed_singleton
      · have hpre : PortBouquet.copy OmegaOne (p0 hCH) b ⁻¹' S = ∅ := by
          ext y
          simp only [mem_preimage, S, mem_range, mem_empty_iff_false, iff_false, not_exists]
          intro m hEq
          exact hb ⟨m, ((copy_eq_bulk_iff hCH (emb m) b y (z m)).mp hEq.symm).1.symm⟩
        rw [hpre]; exact isClosed_empty
  have hqnotS : PortBouquet.shared OmegaOne (p0 hCH) q ∉ S := by
    rintro ⟨n, hEq⟩
    cases hEq
  have hnhd : Sᶜ ∈ 𝓝 (PortBouquet.shared OmegaOne (p0 hCH) q) :=
    hSclosed.isOpen_compl.mem_nhds hqnotS
  obtain ⟨n, hn⟩ := hV.mem_iff.mp hnhd
  exact hn (hzV n) ⟨n, rfl⟩

/-- The bouquet over `ω₁` is not first-countable: no shared port has a countable neighbourhood
base. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology (Ordinal hCH) := by
  intro hfc
  obtain ⟨q⟩ := exists_other_port hCH
  exact not_isCountablyGenerated_nhds_shared hCH q (hfc.nhds_generated_countable _)

/-- The bouquet over `ω₁` is not homogeneous: bulk points have a countable neighbourhood base
(coming from the metric model copy), whereas shared ports do not. -/
theorem not_homogeneousSpace : ¬HomogeneousSpace (Ordinal hCH) := by
  intro hhom
  obtain ⟨q⟩ := exists_other_port hCH
  obtain ⟨y₀, hy₀⟩ := nonempty_P_compl hCH
  let x₀ : Ordinal hCH := bulkEmb hCH ⊥ ⟨y₀, hy₀⟩
  obtain ⟨φ, hφ⟩ := hhom.out x₀ (PortBouquet.shared OmegaOne (p0 hCH) q)
  have hcg_bulk : (𝓝 x₀).IsCountablyGenerated := by
    have hmap : 𝓝 x₀ = Filter.map (bulkEmb hCH ⊥) (𝓝 (⟨y₀, hy₀⟩ : ↥(P hCH)ᶜ)) :=
      ((isOpenEmbedding_bulkEmb hCH ⊥).map_nhds_eq ⟨y₀, hy₀⟩).symm
    rw [hmap]
    infer_instance
  have hcg_q : (𝓝 (PortBouquet.shared OmegaOne (p0 hCH) q)).IsCountablyGenerated := by
    rw [← hφ, ← φ.map_nhds_eq x₀]
    infer_instance
  exact not_isCountablyGenerated_nhds_shared hCH q hcg_q

/-- The bouquet over `ω₁` is a Baire space: the union of the open bulks is dense, and each bulk
is homeomorphic to the open subset `Pᶜ` of the complete metric space `Conj5Complete.Space hCH`. -/
theorem baireSpace : BaireSpace (Ordinal hCH) := by
  refine ⟨fun U hUo hUd ↦ ?_⟩
  rw [dense_iff_inter_open]
  intro V hVo ⟨w, hwV⟩
  obtain ⟨b, y, rfl⟩ := PortBouquet.exists_copy OmegaOne (p0 hCH) w
  have hpre_open : IsOpen (PortBouquet.copy OmegaOne (p0 hCH) b ⁻¹' V) :=
    hVo.preimage (PortAdjunction.continuous_copy b)
  obtain ⟨z, hzV, hzP⟩ := (dense_iff_inter_open.mp (dense_P_compl hCH)) _ hpre_open ⟨y, hwV⟩
  have hVbulk_ne : (bulkEmb hCH b ⁻¹' V).Nonempty := by
    refine ⟨⟨z, hzP⟩, ?_⟩
    have hcopy : PortBouquet.copy OmegaOne (p0 hCH) b z = bulkEmb hCH b ⟨z, hzP⟩ :=
      (copy_eq_bulk_iff hCH b b z ⟨z, hzP⟩).mpr ⟨rfl, rfl⟩
    change bulkEmb hCH b ⟨z, hzP⟩ ∈ V
    exact hcopy ▸ hzV
  have hVbulk_open : IsOpen (bulkEmb hCH b ⁻¹' V) :=
    hVo.preimage (isOpenEmbedding_bulkEmb hCH b).continuous
  have hUbulk_open : ∀ n, IsOpen (bulkEmb hCH b ⁻¹' U n) := fun n ↦
    (hUo n).preimage (isOpenEmbedding_bulkEmb hCH b).continuous
  have hUbulk_dense : ∀ n, Dense (bulkEmb hCH b ⁻¹' U n) := fun n ↦ by
    rw [dense_iff_inter_open]
    intro G hGo ⟨g, hgG⟩
    obtain ⟨x, ⟨g', hg'G, rfl⟩, hxU⟩ := (dense_iff_inter_open.mp (hUd n)) (bulkEmb hCH b '' G)
      ((isOpenEmbedding_bulkEmb hCH b).isOpenMap G hGo) ⟨bulkEmb hCH b g, mem_image_of_mem _ hgG⟩
    exact ⟨g', hg'G, hxU⟩
  let _ : BaireSpace ↥(P hCH)ᶜ := (isOpen_P_compl hCH).baireSpace
  have hden := dense_iInter_of_isOpen hUbulk_open hUbulk_dense
  obtain ⟨g, hgV, hgU⟩ := (dense_iff_inter_open.mp hden) _ hVbulk_open hVbulk_ne
  refine ⟨bulkEmb hCH b g, hgV, ?_⟩
  simp only [mem_iInter] at hgU ⊢
  exact hgU

/-- Removing all ports except `p₀` from `Conj5Complete.Space hCH` leaves a totally disconnected
subspace (by the pasting lemma onto each totally disconnected piece `Piece hCH i`). -/
private theorem isTotallyDisconnected_model_sdiff_other :
    IsTotallyDisconnected (((P hCH \ {(p0 hCH).val})ᶜ) : Set (Y hCH)) := by
  intro C hCsub hCpc
  obtain ⟨k₀, hk₀⟩ : ∃ k₀ : Conj5Complete.Core,
      MetricAmalgam.core (Conj5Complete.port hCH) (Conj5Complete.isometry_port hCH) k₀ =
        (p0 hCH).val := (p0 hCH).property
  have hfixed : ∀ x ∈ C, x ≠ (p0 hCH).val → ∀ y ∈ C, y = x := by
    intro x hxC hxne y hyC
    obtain ⟨i, xi, rfl⟩ := MetricAmalgam.exists_piece (Conj5Complete.port hCH)
      (Conj5Complete.isometry_port hCH) x
    let f_i := MetricAmalgam.ofPiece (Conj5Complete.port hCH)
      (Conj5Complete.isometry_port hCH) i
    let e_i : Conj5Complete.Piece hCH i ≃ₜ range f_i :=
      (MetricAmalgam.isometry_ofPiece (Conj5Complete.port hCH)
        (Conj5Complete.isometry_port hCH) i).isEmbedding.toHomeomorph
    let p_i : Conj5Complete.Piece hCH i := Conj5Complete.port hCH i k₀
    have hp_eq : f_i p_i = (p0 hCH).val :=
      (MetricAmalgam.core_eq_ofPiece (Conj5Complete.port hCH)
        (Conj5Complete.isometry_port hCH) i k₀).symm.trans hk₀
    have hxi_ne : xi ≠ p_i := fun h ↦ hxne (by change f_i xi = (p0 hCH).val; rw [h, hp_eq])
    let W0 := ↥((P hCH \ {(p0 hCH).val})ᶜ : Set (Y hCH))
    classical
    let r : W0 → Conj5Complete.Piece hCH i := fun w ↦
      if hw : w.val ∈ range f_i then e_i.symm ⟨w.val, hw⟩ else p_i
    have hr_cont : Continuous r := by
      let F1 : Set W0 := Subtype.val ⁻¹' range f_i
      let F2 : Set W0 := Subtype.val ⁻¹' (range f_i \ P hCH)ᶜ
      have hF1_closed : IsClosed F1 :=
        (MetricAmalgam.isometry_ofPiece (Conj5Complete.port hCH)
          (Conj5Complete.isometry_port hCH) i).isClosedEmbedding.isClosed_range.preimage
          continuous_subtypeVal
      have hU_open : IsOpen (range f_i \ P hCH) := by
        rw [isOpen_iff_mem_nhds]
        rintro u ⟨⟨z, rfl⟩, huP⟩
        have hpos : 0 < Metric.infDist (f_i z) (P hCH) :=
          ((isClosed_P hCH).notMem_iff_infDist_pos
            (Conj5Complete.infinite_ports hCH).nonempty).mp huP
        refine Filter.mem_of_superset (Metric.ball_mem_nhds _ hpos) ?_
        intro v hv
        refine ⟨MetricAmalgam.ball_infDist_core_subset (Conj5Complete.port hCH)
          (Conj5Complete.isometry_port hCH) i z hv, fun hvP ↦ ?_⟩
        exact (Metric.mem_ball.mp hv).not_ge
          ((Metric.infDist_le_dist_of_mem hvP).trans_eq (dist_comm _ _))
      have hF2_closed : IsClosed F2 :=
        hU_open.isClosed_compl.preimage continuous_subtypeVal
      have hcov : F1 ∪ F2 = Set.univ := by
        ext w
        simp only [mem_union, F1, F2, mem_preimage, mem_compl_iff, mem_sdiff, mem_univ, iff_true]
        by_cases h1 : w.val ∈ range f_i
        · exact Or.inl h1
        · exact Or.inr fun h ↦ h1 h.1
      have hr1 : ContinuousOn r F1 := by
        rw [continuousOn_iff_continuous_domRestrict]
        have hEq : F1.domRestrict r =
            e_i.symm ∘ fun w : F1 ↦ (⟨w.val.val, w.property⟩ : range f_i) :=
          funext fun w ↦ by
            change (if hw : w.val.val ∈ range f_i then e_i.symm ⟨w.val.val, hw⟩ else p_i) = _
            split_ifs with hw
            · rfl
            · exact False.elim (hw w.property)
        rw [hEq]
        exact e_i.symm.continuous.comp
          ((continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _)
      have hr2 : ContinuousOn r F2 := by
        refine (continuousOn_const (c := p_i)).congr fun w hw ↦ ?_
        simp only [r]
        split_ifs with hwr
        · have hwP : w.val ∈ P hCH := by
            by_contra hnotP
            exact hw ⟨hwr, hnotP⟩
          have hwp0 : w.val = (p0 hCH).val := by
            by_contra hne
            exact w.property ⟨hwP, hne⟩
          apply e_i.injective
          simp only [Homeomorph.apply_symm_apply]
          ext
          exact hwp0.trans hp_eq.symm
        · rfl
      rw [← continuousOn_univ, ← hcov]
      exact hr1.union_of_isClosed hr2 hF1_closed hF2_closed
    let C0 : Set W0 := Subtype.val ⁻¹' C
    have hC0pc : IsPreconnected C0 :=
      (IsInducing.subtypeVal.isPreconnected_image (s := C0)).mp (by
        have himg : Subtype.val '' C0 = C :=
          Subtype.image_preimage_coe _ _ ▸ inter_eq_right.mpr hCsub
        rw [himg]; exact hCpc)
    have himg_sub : (r '' C0).Subsingleton :=
      TotallyDisconnectedSpace.isTotallyDisconnected_univ (r '' C0) (subset_univ _)
        (hC0pc.image r hr_cont.continuousOn)
    have hrx : r ⟨f_i xi, hCsub hxC⟩ = xi := by
      have hmem : f_i xi ∈ range f_i := mem_range_self xi
      change (if hw : f_i xi ∈ range f_i then e_i.symm ⟨f_i xi, hw⟩ else p_i) = xi
      split_ifs
      apply e_i.injective
      rw [e_i.apply_symm_apply]
      rfl
    have hry : r ⟨y, hCsub hyC⟩ = xi := by
      have heq := himg_sub (mem_image_of_mem r (show (⟨y, hCsub hyC⟩ : W0) ∈ C0 from hyC))
        (mem_image_of_mem r (show (⟨f_i xi, hCsub hxC⟩ : W0) ∈ C0 from hxC))
      exact heq.trans hrx
    by_cases hyr : y ∈ range f_i
    · have hry' : e_i.symm ⟨y, hyr⟩ = xi := by
        change (if hw : y ∈ range f_i then e_i.symm ⟨y, hw⟩ else p_i) = xi at hry
        split_ifs at hry
        exact hry
      have hval := congrArg (fun z ↦ (e_i z).val) hry'
      have hlhs : (e_i (e_i.symm ⟨y, hyr⟩)).val = y :=
        congrArg Subtype.val (e_i.apply_symm_apply ⟨y, hyr⟩)
      exact hlhs.symm.trans hval
    · have hry' : p_i = xi := by
        change (if hw : y ∈ range f_i then e_i.symm ⟨y, hw⟩ else p_i) = xi at hry
        split_ifs at hry
        exact hry
      exact False.elim (hxi_ne hry'.symm)
  intro a ha b hb
  by_cases ha0 : a = (p0 hCH).val
  · by_cases hb0 : b = (p0 hCH).val
    · exact ha0.trans hb0.symm
    · exact hfixed b hb hb0 a ha
  · exact (hfixed a ha ha0 b hb).symm

/-- The bouquet over `ω₁` admits a countable dispersion set: removing the countable set of
shared ports leaves a totally disconnected subspace. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet (Ordinal hCH) := by
  refine ⟨range (PortBouquet.shared OmegaOne (p0 hCH)), ?_, ?_⟩
  · have hcore_cnt : Countable Conj5Complete.Core :=
      let _ : Countable Conj5Carrier.core.points := Conj5Carrier.core.countable.to_subtype
      Function.Injective.countable MetricAmalgam.DiscreteCore.equiv.injective
    have hP_cnt : Countable (P hCH) :=
      (Set.countable_range (MetricAmalgam.core (Conj5Complete.port hCH)
        (Conj5Complete.isometry_port hCH))).to_subtype
    have hO_cnt : Countable (PortBouquet.Other (p0 hCH)) :=
      Function.Injective.countable (f := PortBouquet.Other.point) fun a b h ↦ by
        cases a; cases b; simp only at h; subst h; rfl
    exact Set.countable_range _
  · intro C hCsub hCpc
    have hproj_sub : PortBouquet.project OmegaOne (p0 hCH) '' C ⊆ (P hCH \ {(p0 hCH).val})ᶜ := by
      rintro _ ⟨x, hxC, rfl⟩ ⟨hP, hne⟩
      let hq : PortBouquet.Other (p0 hCH) :=
        ⟨⟨PortBouquet.project OmegaOne (p0 hCH) x, hP⟩, fun h ↦ hne (congrArg Subtype.val h)⟩
      have hxsh := PortBouquet.eq_shared_of_project_eq OmegaOne (p0 hCH) hq (x := x) rfl
      exact hCsub hxC ⟨hq, hxsh.symm⟩
    have hproj_subsing : (PortBouquet.project OmegaOne (p0 hCH) '' C).Subsingleton :=
      isTotallyDisconnected_model_sdiff_other hCH _ hproj_sub
        (hCpc.image _ (PortBouquet.continuous_project OmegaOne (p0 hCH)).continuousOn)
    intro a ha b hb
    have hpab : PortBouquet.project OmegaOne (p0 hCH) a =
        PortBouquet.project OmegaOne (p0 hCH) b :=
      hproj_subsing (mem_image_of_mem _ ha) (mem_image_of_mem _ hb)
    by_cases hap : PortBouquet.project OmegaOne (p0 hCH) a = (p0 hCH).val
    · have hbase_sub : C ⊆ range (PortBouquet.base OmegaOne (p0 hCH)) := by
        intro x hxC
        have hxp : PortBouquet.project OmegaOne (p0 hCH) x = (p0 hCH).val :=
          (hproj_subsing (mem_image_of_mem _ hxC) (mem_image_of_mem _ ha)).trans hap
        cases x with
        | spine z =>
          cases z with
          | inl b₀ => exact ⟨b₀, rfl⟩
          | inr q => exact False.elim (hCsub hxC ⟨q, rfl⟩)
        | bulk b₀ y =>
          change y.val = (p0 hCH).val at hxp
          exact False.elim (y.property (hxp ▸ (p0 hCH).property))
      let e := PortBouquet.isClosedEmbedding_base OmegaOne (p0 hCH)
        (fun s hs ↦ Conj5Complete.isClosed_of_subset_ports hCH hs)
      have hpre_pc : IsPreconnected (PortBouquet.base OmegaOne (p0 hCH) ⁻¹' C) :=
        (e.isInducing.isPreconnected_image).mp (by
          rw [image_preimage_eq_iff.mpr hbase_sub]; exact hCpc)
      have hpre_ss : (PortBouquet.base OmegaOne (p0 hCH) ⁻¹' C).Subsingleton :=
        TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _) hpre_pc
      obtain ⟨ba, rfl⟩ := hbase_sub ha
      obtain ⟨bb, rfl⟩ := hbase_sub hb
      exact congrArg (PortBouquet.base OmegaOne (p0 hCH)) (hpre_ss ha hb)
    · have hbulk_a : ∃ ba ya, a = bulkEmb hCH ba ya := by
        cases a with
        | spine z =>
          cases z with
          | inl _ => exact False.elim (hap rfl)
          | inr q => exact False.elim (hCsub ha ⟨q, rfl⟩)
        | bulk ba ya => exact ⟨ba, ya, rfl⟩
      have hbulk_b : ∃ bb yb, b = bulkEmb hCH bb yb := by
        cases b with
        | spine z =>
          cases z with
          | inl _ => exact False.elim (hap (hpab.trans rfl))
          | inr q => exact False.elim (hCsub hb ⟨q, rfl⟩)
        | bulk bb yb => exact ⟨bb, yb, rfl⟩
      obtain ⟨ba, ya, rfl⟩ := hbulk_a
      obtain ⟨bb, yb, rfl⟩ := hbulk_b
      have hya : ya = yb := Subtype.ext hpab
      subst hya
      suffices hba : ba = bb by rw [hba]
      by_contra hne
      let U : Set (Ordinal hCH) := range (bulkEmb hCH ba)
      let V : Set (Ordinal hCH) := ⋃ b' ≠ ba, range (bulkEmb hCH b')
      have hUo : IsOpen U := isOpen_range_bulkEmb hCH ba
      have hVo : IsOpen V :=
        isOpen_iUnion fun b' ↦ isOpen_iUnion fun _ ↦ isOpen_range_bulkEmb hCH b'
      have hCcov : C ⊆ U ∪ V := by
        intro x hxC
        have hxp : PortBouquet.project OmegaOne (p0 hCH) x = ya.val :=
          (hproj_subsing (mem_image_of_mem _ hxC) (mem_image_of_mem _ ha))
        cases x with
        | spine z =>
          cases z with
          | inl _ => exact False.elim (ya.property (hxp ▸ (p0 hCH).property))
          | inr q => exact False.elim (hCsub hxC ⟨q, rfl⟩)
        | bulk b' y' =>
          by_cases hb' : b' = ba
          · subst hb'; exact Or.inl ⟨y', rfl⟩
          · exact Or.inr (mem_iUnion₂.mpr ⟨b', hb', y', rfl⟩)
      have hCU : (C ∩ U).Nonempty := ⟨bulkEmb hCH ba ya, ha, mem_range_self _⟩
      have hCV : (C ∩ V).Nonempty :=
        ⟨bulkEmb hCH bb ya, hb, mem_iUnion₂.mpr ⟨bb, Ne.symm hne, mem_range_self _⟩⟩
      obtain ⟨w, -, ⟨y1, hy1⟩, hwV⟩ := hCpc U V hUo hVo hCcov hCU hCV
      simp only [V, mem_iUnion] at hwV
      obtain ⟨b', hb'ne, y2, hy2⟩ := hwV
      exact hb'ne (PortAdjunction.bulk.inj (hy2.trans hy1.symm)).1

end TopologyByExample.CHBouquet.Ordinal

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.ClopenDispersionTree
section _Consolidated_003

/-!
# A Polish dispersion-point space with no countable clopen pi-base in its puncture

The upper ports in the complete tree of compact-transversal seeds are
identified and the resulting set is given the shortcut metric. The collapsed
point is a dispersion point. Its puncture retains both the failure of a
countable clopen algebra pi-base and the Polish binary function group.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.ClopenDispersionTree

/-- Identify all upper ports in the complete tree and use the shortcut metric. -/
abbrev Space := ClosedSetMetricCollapse.Space collapseSet

instance : CompleteSpace Space :=
  ClosedSetMetricCollapse.completeSpace collapseSet collapseSet_nonempty

instance : PolishSpace Space :=
  ClosedSetMetricCollapse.polishSpace collapseSet collapseSet_nonempty

/-- The point representing every upper collapse port. -/
def point : Space := ClosedSetMetricCollapse.apex collapseSet collapseSet_nonempty

instance : Nonempty Space := ⟨point⟩

instance : Nontrivial Space := by
  refine ⟨⟨ClosedSetMetricCollapse.mk collapseSet (node []), point, ?_⟩⟩
  intro h
  exact node_notMem_collapseSet []
    ((ClosedSetMetricCollapse.mk_eq_apex_iff collapseSet isClosed_collapseSet
      collapseSet_nonempty (node [])).mp h)

instance : HasDispersionPoint Space :=
  ClosedSetMetricCollapse.hasDispersionPoint_of_transversal collapseSet isClosed_collapseSet
    collapseSet_nonempty (fun _ ↦ clopen_meets_collapseSet)

/-- Removing the identified point recovers the tree with its upper ports deleted. -/
def punctureHomeomorph : PuncturedTree ≃ₜ {z : Space // z ≠ point} :=
  ClosedSetMetricCollapse.punctureHomeomorph collapseSet isClosed_collapseSet collapseSet_nonempty

/-- The puncture of the actual Polish dispersion space has no countable clopen algebra pi-base. -/
theorem puncture_no_countable_clopen_pi_base
    (H : ℕ → Set {z : Space // z ≠ point}) (hH : ∀ n, IsClopen (H n))
    (hne : ∀ n, (H n).Nonempty) :
    ∃ U : Set {z : Space // z ≠ point}, IsClopen U ∧ U.Nonempty ∧ ∀ n, ¬H n ⊆ U := by
  let e := punctureHomeomorph
  obtain ⟨U, hU, hUne, havoid⟩ := punctured_no_countable_clopen_pi_base
    (fun n ↦ e ⁻¹' H n) (fun n ↦ (hH n).preimage e.continuous)
    (fun n ↦ e.surjective.nonempty_preimage.mpr (hne n))
  refine ⟨e.symm ⁻¹' U, hU.preimage e.symm.continuous,
    e.symm.surjective.nonempty_preimage.mpr hUne, ?_⟩
  intro n hsub
  apply havoid n
  intro x hx
  simpa using hsub hx

instance : PolishSpace C({z : Space // z ≠ point}, Bool) :=
  (punctureHomeomorph.symm.arrowCongr (Homeomorph.refl Bool)).isClosedEmbedding.polishSpace

/-- Despite its clopen pi-base obstruction, the puncture has a Polish binary function group. -/
theorem polish_binary_function_group_puncture :
    PolishSpace C({z : Space // z ≠ point}, Bool) ∧
      IsTopologicalAddGroup C({z : Space // z ≠ point}, Bool) :=
  ⟨inferInstance, inferInstance⟩

end TopologyByExample.ClopenDispersionTree

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.CorkscrewDispersionTreeIrregularLatticeRudin
section _Consolidated_004

/-!
# Tychonoff corkscrew dispersion tree over the irregular lattice and Rudin's Dowker space

Applying `TopologyByExample.CorkscrewDispersionTree` to the disjoint sum
`IrregularLattice ⊕ RudinDowker.Space` yields a ZFC example of a nontrivial, Urysohn, non-regular,
strongly connected space with a dispersion point that is not countably metacompact.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Topology TopologicalSpace

namespace TopologyByExample

/-- The Tychonoff corkscrew dispersion tree over `IrregularLattice ⊕ RudinDowker.Space`. -/
abbrev S1ClusterCUrysohnNonRegNonCM : Type :=
  CorkscrewDispersionTree (IrregularLattice ⊕ RudinDowker.Space)

namespace S1ClusterCUrysohnNonRegNonCM

/-- `S1ClusterCUrysohnNonRegNonCM` is nonempty. -/
theorem nonempty : Nonempty S1ClusterCUrysohnNonRegNonCM := inferInstance

/-- `S1ClusterCUrysohnNonRegNonCM` is nontrivial. -/
theorem nontrivial : Nontrivial S1ClusterCUrysohnNonRegNonCM := by
  have : Nonempty (IrregularLattice ⊕ RudinDowker.Space) := ⟨.inl .corner⟩
  exact inferInstance

/-- `S1ClusterCUrysohnNonRegNonCM` is not a subsingleton. -/
theorem not_subsingleton : ¬Subsingleton S1ClusterCUrysohnNonRegNonCM :=
  not_subsingleton_iff_nontrivial.mpr nontrivial

/-- `S1ClusterCUrysohnNonRegNonCM` is Urysohn. -/
theorem t25Space : T25Space S1ClusterCUrysohnNonRegNonCM := by
  have : T25Space (IrregularLattice ⊕ RudinDowker.Space) := S1ClusterCTree.t25Space_sum
  exact S1ClusterCTree.t25Space_of_t25Space

/-- `S1ClusterCUrysohnNonRegNonCM` is not regular, since `IrregularLattice` embeds into stage `0`
and is not semiregular. -/
theorem not_regularSpace : ¬RegularSpace S1ClusterCUrysohnNonRegNonCM := by
  refine S1ClusterCTree.not_regularSpace_of_not fun _ ↦ ?_
  have : RegularSpace IrregularLattice :=
    (IsOpenEmbedding.inl (X := IrregularLattice) (Y := RudinDowker.Space)).isInducing.regularSpace
  exact IrregularLattice.not_semiregularSpace inferInstance

/-- `S1ClusterCUrysohnNonRegNonCM` is strongly connected. -/
theorem stronglyConnectedSpace : StronglyConnectedSpace S1ClusterCUrysohnNonRegNonCM :=
  CorkscrewDispersionTree.stronglyConnectedSpace

/-- `S1ClusterCUrysohnNonRegNonCM` has `.apex` as a dispersion point. -/
theorem hasDispersionPoint : HasDispersionPoint S1ClusterCUrysohnNonRegNonCM := by
  have : TotallySeparatedSpace RudinDowker.Space := PSpace.totallySeparatedSpace
  have : TotallyDisconnectedSpace (IrregularLattice ⊕ RudinDowker.Space) :=
    S1ClusterCTree.totallyDisconnectedSpace_sum
  exact S1ClusterCTree.hasDispersionPoint_of_totallyDisconnected

/-- `S1ClusterCUrysohnNonRegNonCM` is not countably metacompact, since Rudin's Dowker space embeds
as a closed subspace. -/
theorem not_countablyMetacompactSpace :
    ¬CountablyMetacompactSpace S1ClusterCUrysohnNonRegNonCM := by
  refine CorkscrewDispersionTree.not_countablyMetacompactSpace_of_not fun _ ↦ ?_
  have : CountablyMetacompactSpace RudinDowker.Space :=
    (IsClosedEmbedding.inr (X := IrregularLattice)
      (Y := RudinDowker.Space)).countablyMetacompactSpace
  exact RudinDowker.not_countablyParacompactSpace
    countablyParacompactSpace_of_normal_countablyMetacompact

end S1ClusterCUrysohnNonRegNonCM

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.CorkscrewDispersionTreeNonUrysohn
section _Consolidated_005

/-!
# Tychonoff corkscrew dispersion tree over the countable non-Urysohn space

Applying `TopologyByExample.CorkscrewDispersionTree` to `TopologyByExample.NonUrysohn` yields a ZFC
example of a nontrivial, Hausdorff, non-Urysohn, strongly connected, countably metacompact space
with a dispersion point.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open TopologicalSpace

namespace TopologyByExample

/-- The Tychonoff corkscrew dispersion tree over `NonUrysohn`. -/
abbrev S1ClusterCT2NonUrysohnCM : Type := CorkscrewDispersionTree NonUrysohn

namespace S1ClusterCT2NonUrysohnCM

/-- `S1ClusterCT2NonUrysohnCM` is nonempty. -/
theorem nonempty : Nonempty S1ClusterCT2NonUrysohnCM := inferInstance

/-- `S1ClusterCT2NonUrysohnCM` is nontrivial. -/
theorem nontrivial : Nontrivial S1ClusterCT2NonUrysohnCM := by
  have : Nonempty NonUrysohn := ⟨.pole false⟩
  exact inferInstance

/-- `S1ClusterCT2NonUrysohnCM` is not a subsingleton. -/
theorem not_subsingleton : ¬Subsingleton S1ClusterCT2NonUrysohnCM :=
  not_subsingleton_iff_nontrivial.mpr nontrivial

/-- `S1ClusterCT2NonUrysohnCM` is Hausdorff. -/
theorem t2Space : T2Space S1ClusterCT2NonUrysohnCM :=
  S1ClusterCTree.t2Space_of_t2Space

/-- `S1ClusterCT2NonUrysohnCM` is not Urysohn, since `NonUrysohn` embeds into stage `0`. -/
theorem not_t25Space : ¬T25Space S1ClusterCT2NonUrysohnCM :=
  S1ClusterCTree.not_t25Space_of_not NonUrysohn.not_t25Space

/-- `S1ClusterCT2NonUrysohnCM` is strongly connected. -/
theorem stronglyConnectedSpace : StronglyConnectedSpace S1ClusterCT2NonUrysohnCM :=
  CorkscrewDispersionTree.stronglyConnectedSpace

/-- `S1ClusterCT2NonUrysohnCM` has `.apex` as a dispersion point. -/
theorem hasDispersionPoint : HasDispersionPoint S1ClusterCT2NonUrysohnCM :=
  S1ClusterCTree.hasDispersionPoint_of_totallyDisconnected

/-- `S1ClusterCT2NonUrysohnCM` is countably metacompact, since `NonUrysohn` is countable and T₁
(hence metacompact and countably metacompact). -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace S1ClusterCT2NonUrysohnCM := by
  have : MetacompactSpace NonUrysohn := metacompactSpace_of_countable_of_t1Space
  exact CorkscrewDispersionTree.countablyMetacompactSpace

end S1ClusterCT2NonUrysohnCM

end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.CorkscrewDispersionTreeNonUrysohnRudin
section _Consolidated_006

/-!
# Tychonoff corkscrew dispersion tree over the non-Urysohn space and Rudin's Dowker space

Applying `TopologyByExample.CorkscrewDispersionTree` to the disjoint sum
`NonUrysohn ⊕ RudinDowker.Space` yields a ZFC example of a nontrivial, Hausdorff, non-Urysohn,
strongly connected space with a dispersion point that is not countably metacompact.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Topology TopologicalSpace

namespace TopologyByExample

/-- The Tychonoff corkscrew dispersion tree over `NonUrysohn ⊕ RudinDowker.Space`. -/
abbrev S1ClusterCT2NonUrysohnNonCM : Type :=
  CorkscrewDispersionTree (NonUrysohn ⊕ RudinDowker.Space)

namespace S1ClusterCT2NonUrysohnNonCM

/-- `S1ClusterCT2NonUrysohnNonCM` is nonempty. -/
theorem nonempty : Nonempty S1ClusterCT2NonUrysohnNonCM := inferInstance

/-- `S1ClusterCT2NonUrysohnNonCM` is nontrivial. -/
theorem nontrivial : Nontrivial S1ClusterCT2NonUrysohnNonCM := by
  have : Nonempty (NonUrysohn ⊕ RudinDowker.Space) := ⟨.inl (.pole false)⟩
  exact inferInstance

/-- `S1ClusterCT2NonUrysohnNonCM` is not a subsingleton. -/
theorem not_subsingleton : ¬Subsingleton S1ClusterCT2NonUrysohnNonCM :=
  not_subsingleton_iff_nontrivial.mpr nontrivial

/-- `S1ClusterCT2NonUrysohnNonCM` is Hausdorff. -/
theorem t2Space : T2Space S1ClusterCT2NonUrysohnNonCM :=
  S1ClusterCTree.t2Space_of_t2Space

/-- `S1ClusterCT2NonUrysohnNonCM` is not Urysohn, since `NonUrysohn` embeds into stage `0`. -/
theorem not_t25Space : ¬T25Space S1ClusterCT2NonUrysohnNonCM := by
  refine S1ClusterCTree.not_t25Space_of_not fun _ ↦ ?_
  exact NonUrysohn.not_t25Space
    (S1ClusterCTree.t25Space_of_injective_continuous
      (f := (Sum.inl : NonUrysohn → NonUrysohn ⊕ RudinDowker.Space))
      Sum.inl_injective continuous_inl)

/-- `S1ClusterCT2NonUrysohnNonCM` is strongly connected. -/
theorem stronglyConnectedSpace : StronglyConnectedSpace S1ClusterCT2NonUrysohnNonCM :=
  CorkscrewDispersionTree.stronglyConnectedSpace

/-- `S1ClusterCT2NonUrysohnNonCM` has `.apex` as a dispersion point. -/
theorem hasDispersionPoint : HasDispersionPoint S1ClusterCT2NonUrysohnNonCM := by
  have : TotallySeparatedSpace RudinDowker.Space := PSpace.totallySeparatedSpace
  have : TotallyDisconnectedSpace (NonUrysohn ⊕ RudinDowker.Space) :=
    S1ClusterCTree.totallyDisconnectedSpace_sum
  exact S1ClusterCTree.hasDispersionPoint_of_totallyDisconnected

/-- `S1ClusterCT2NonUrysohnNonCM` is not countably metacompact, since Rudin's Dowker space embeds
as a closed subspace. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace S1ClusterCT2NonUrysohnNonCM := by
  refine CorkscrewDispersionTree.not_countablyMetacompactSpace_of_not fun _ ↦ ?_
  have : CountablyMetacompactSpace RudinDowker.Space :=
    (IsClosedEmbedding.inr (X := NonUrysohn) (Y := RudinDowker.Space)).countablyMetacompactSpace
  exact RudinDowker.not_countablyParacompactSpace
    countablyParacompactSpace_of_normal_countablyMetacompact

end S1ClusterCT2NonUrysohnNonCM

end TopologyByExample

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.CorkscrewDispersionTreeRudin
section _Consolidated_007

/-!
# The Tychonoff corkscrew dispersion tree over Rudin's Dowker space

Applying `TopologyByExample.CorkscrewDispersionTree` to Rudin's Dowker space
`TopologyByExample.RudinDowker.Space` produces a ZFC counterexample to Conjecture 4 that is not
countably metacompact: a nontrivial, regular, T₁ (hence Hausdorff and Urysohn), strongly connected
space with a dispersion point that fails countable metacompactness.

This file exports the complete 28-property profile for the space.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open TopologicalSpace

namespace TopologyByExample

/-- The Tychonoff corkscrew dispersion tree over Rudin's Dowker space. -/
abbrev CorkscrewDispersionTreeRudin : Type := CorkscrewDispersionTree RudinDowker.Space

namespace CorkscrewDispersionTreeRudin

/-- `CorkscrewDispersionTreeRudin` is nonempty. -/
theorem nonempty : Nonempty CorkscrewDispersionTreeRudin := inferInstance

/-- `CorkscrewDispersionTreeRudin` is nontrivial. -/
theorem nontrivial : Nontrivial CorkscrewDispersionTreeRudin := inferInstance

/-- `CorkscrewDispersionTreeRudin` is not a subsingleton. -/
theorem not_subsingleton : ¬Subsingleton CorkscrewDispersionTreeRudin :=
  CorkscrewDispersionTree.not_subsingleton

/-- `CorkscrewDispersionTreeRudin` is T₀. -/
theorem t0Space : T0Space CorkscrewDispersionTreeRudin :=
  CorkscrewDispersionTree.t0Space

/-- `CorkscrewDispersionTreeRudin` is T₁. -/
theorem t1Space : T1Space CorkscrewDispersionTreeRudin :=
  CorkscrewDispersionTree.t1Space

/-- `CorkscrewDispersionTreeRudin` is Hausdorff. -/
theorem t2Space : T2Space CorkscrewDispersionTreeRudin :=
  CorkscrewDispersionTree.t2Space

/-- `CorkscrewDispersionTreeRudin` is Urysohn. -/
theorem t25Space : T25Space CorkscrewDispersionTreeRudin :=
  CorkscrewDispersionTree.t25Space

/-- `CorkscrewDispersionTreeRudin` is not functionally Hausdorff. -/
theorem not_functionallyHausdorffSpace :
    ¬FunctionallyHausdorffSpace CorkscrewDispersionTreeRudin :=
  CorkscrewDispersionTree.not_functionallyHausdorffSpace

/-- `CorkscrewDispersionTreeRudin` is regular. -/
theorem regularSpace : RegularSpace CorkscrewDispersionTreeRudin :=
  CorkscrewDispersionTree.regularSpace

/-- `CorkscrewDispersionTreeRudin` is not completely regular. -/
theorem not_completelyRegularSpace : ¬CompletelyRegularSpace CorkscrewDispersionTreeRudin :=
  CorkscrewDispersionTree.not_completelyRegularSpace

/-- `CorkscrewDispersionTreeRudin` is not normal. -/
theorem not_normalSpace : ¬NormalSpace CorkscrewDispersionTreeRudin :=
  CorkscrewDispersionTree.not_normalSpace

/-- `CorkscrewDispersionTreeRudin` is not completely normal. -/
theorem not_completelyNormalSpace : ¬CompletelyNormalSpace CorkscrewDispersionTreeRudin :=
  CorkscrewDispersionTree.not_completelyNormalSpace

/-- `CorkscrewDispersionTreeRudin` is not perfectly normal. -/
theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace CorkscrewDispersionTreeRudin :=
  CorkscrewDispersionTree.not_perfectlyNormalSpace

/-- `CorkscrewDispersionTreeRudin` is connected. -/
theorem preconnectedSpace : PreconnectedSpace CorkscrewDispersionTreeRudin :=
  CorkscrewDispersionTree.preconnectedSpace

/-- `CorkscrewDispersionTreeRudin` is not path connected. -/
theorem not_pathPreconnectedSpace : ¬PathPreconnectedSpace CorkscrewDispersionTreeRudin := by
  have : TotallySeparatedSpace RudinDowker.Space := PSpace.totallySeparatedSpace
  exact CorkscrewDispersionTree.not_pathPreconnectedSpace

/-- `CorkscrewDispersionTreeRudin` is not arc connected. -/
theorem not_injectivelyPathConnectedSpace : ¬InjectivelyPathConnectedSpace
    CorkscrewDispersionTreeRudin := by
  have : TotallySeparatedSpace RudinDowker.Space := PSpace.totallySeparatedSpace
  exact CorkscrewDispersionTree.not_injectivelyPathConnectedSpace

/-- `CorkscrewDispersionTreeRudin` is not locally connected. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace CorkscrewDispersionTreeRudin := by
  have : TotallySeparatedSpace RudinDowker.Space := PSpace.totallySeparatedSpace
  exact CorkscrewDispersionTree.not_locallyConnectedSpace

/-- `CorkscrewDispersionTreeRudin` is not locally path connected. -/
theorem not_locallyPathConnectedSpace :
    ¬LocallyPathConnectedSpace CorkscrewDispersionTreeRudin := by
  have : TotallySeparatedSpace RudinDowker.Space := PSpace.totallySeparatedSpace
  exact CorkscrewDispersionTree.not_locallyPathConnectedSpace

/-- `CorkscrewDispersionTreeRudin` is not locally arc connected. -/
theorem not_locallyInjectivelyPathConnectedSpace :
    ¬LocallyInjectivelyPathConnectedSpace CorkscrewDispersionTreeRudin := by
  have : TotallySeparatedSpace RudinDowker.Space := PSpace.totallySeparatedSpace
  exact CorkscrewDispersionTree.not_locallyInjectivelyPathConnectedSpace

/-- `CorkscrewDispersionTreeRudin` is biconnected. -/
theorem biconnectedSpace : BiconnectedSpace CorkscrewDispersionTreeRudin := by
  have : TotallySeparatedSpace RudinDowker.Space := PSpace.totallySeparatedSpace
  exact CorkscrewDispersionTree.biconnectedSpace

/-- `CorkscrewDispersionTreeRudin` has a dispersion point. -/
theorem hasDispersionPoint : HasDispersionPoint CorkscrewDispersionTreeRudin := by
  have : TotallySeparatedSpace RudinDowker.Space := PSpace.totallySeparatedSpace
  exact CorkscrewDispersionTree.hasDispersionPoint

/-- `CorkscrewDispersionTreeRudin` is strongly connected. -/
theorem stronglyConnectedSpace : StronglyConnectedSpace CorkscrewDispersionTreeRudin :=
  CorkscrewDispersionTree.stronglyConnectedSpace

/-- `CorkscrewDispersionTreeRudin` is totally path disconnected. -/
theorem totallyPathDisconnectedSpace :
    TotallyPathDisconnectedSpace CorkscrewDispersionTreeRudin := by
  have : TotallySeparatedSpace RudinDowker.Space := PSpace.totallySeparatedSpace
  exact CorkscrewDispersionTree.totallyPathDisconnectedSpace

/-- `CorkscrewDispersionTreeRudin` is not totally disconnected. -/
theorem not_totallyDisconnectedSpace : ¬TotallyDisconnectedSpace CorkscrewDispersionTreeRudin :=
  CorkscrewDispersionTree.not_totallyDisconnectedSpace

/-- `CorkscrewDispersionTreeRudin` is not totally separated. -/
theorem not_totallySeparatedSpace : ¬TotallySeparatedSpace CorkscrewDispersionTreeRudin :=
  CorkscrewDispersionTree.not_totallySeparatedSpace

/-- `CorkscrewDispersionTreeRudin` is not zero-dimensional. -/
theorem not_zeroDimensionalSpace : ¬ZeroDimensionalSpace CorkscrewDispersionTreeRudin :=
  CorkscrewDispersionTree.not_zeroDimensionalSpace

/-- `CorkscrewDispersionTreeRudin` is not scattered. -/
theorem not_scatteredSpace : ¬ScatteredSpace CorkscrewDispersionTreeRudin :=
  CorkscrewDispersionTree.not_scatteredSpace

/-- `CorkscrewDispersionTreeRudin` is not discrete. -/
theorem not_discreteTopology : ¬DiscreteTopology CorkscrewDispersionTreeRudin :=
  CorkscrewDispersionTree.not_discreteTopology

/-- `CorkscrewDispersionTreeRudin` is not metrizable. -/
theorem not_metrizableSpace : ¬MetrizableSpace CorkscrewDispersionTreeRudin :=
  CorkscrewDispersionTree.not_metrizableSpace

/-- `CorkscrewDispersionTreeRudin` is not completely metrizable. -/
theorem not_isCompletelyMetrizableSpace :
    ¬IsCompletelyMetrizableSpace CorkscrewDispersionTreeRudin :=
  CorkscrewDispersionTree.not_isCompletelyMetrizableSpace

/-- `CorkscrewDispersionTreeRudin` is not countably metacompact, since Rudin's Dowker space embeds
as a closed subspace. -/
theorem not_countablyMetacompactSpace :
    ¬CountablyMetacompactSpace CorkscrewDispersionTreeRudin := by
  refine CorkscrewDispersionTree.not_countablyMetacompactSpace_of_not fun h ↦ ?_
  let := h
  exact RudinDowker.not_countablyParacompactSpace
    countablyParacompactSpace_of_normal_countablyMetacompact

end CorkscrewDispersionTreeRudin

end TopologyByExample

end

end _Consolidated_007

-- Source: TopologyByExample.Spaces.CorkscrewDispersionTreeTwoLimitRudin
section _Consolidated_008

/-!
# Tychonoff corkscrew dispersion tree over the two-limit sequence and Rudin's Dowker space

Applying `TopologyByExample.CorkscrewDispersionTree` to the disjoint sum
`TwoLimitSequence ⊕ RudinDowker.Space` yields a ZFC example of a nontrivial, T₁, non-Hausdorff,
strongly connected space with a dispersion point that is not countably metacompact.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Topology TopologicalSpace

namespace TopologyByExample

/-- The Tychonoff corkscrew dispersion tree over `TwoLimitSequence ⊕ RudinDowker.Space`. -/
abbrev S1ClusterCT1NonT2NonCM : Type :=
  CorkscrewDispersionTree (TwoLimitSequence ⊕ RudinDowker.Space)

namespace S1ClusterCT1NonT2NonCM

/-- `S1ClusterCT1NonT2NonCM` is nonempty. -/
theorem nonempty : Nonempty S1ClusterCT1NonT2NonCM := inferInstance

/-- `S1ClusterCT1NonT2NonCM` is nontrivial. -/
theorem nontrivial : Nontrivial S1ClusterCT1NonT2NonCM := by
  have : Nonempty (TwoLimitSequence ⊕ RudinDowker.Space) := ⟨.inl (.lim false)⟩
  exact inferInstance

/-- `S1ClusterCT1NonT2NonCM` is not a subsingleton. -/
theorem not_subsingleton : ¬Subsingleton S1ClusterCT1NonT2NonCM :=
  not_subsingleton_iff_nontrivial.mpr nontrivial

/-- `S1ClusterCT1NonT2NonCM` is T₁. -/
theorem t1Space : T1Space S1ClusterCT1NonT2NonCM :=
  CorkscrewDispersionTree.t1Space

/-- `S1ClusterCT1NonT2NonCM` is not Hausdorff, since `TwoLimitSequence` embeds into stage `0`. -/
theorem not_t2Space : ¬T2Space S1ClusterCT1NonT2NonCM := by
  refine S1ClusterCTree.not_t2Space_of_not fun _ ↦ ?_
  exact TwoLimitSequence.not_t2Space
    (T2Space.of_injective_continuous
      (f := (Sum.inl : TwoLimitSequence → TwoLimitSequence ⊕ RudinDowker.Space))
      Sum.inl_injective continuous_inl)

/-- `S1ClusterCT1NonT2NonCM` is strongly connected. -/
theorem stronglyConnectedSpace : StronglyConnectedSpace S1ClusterCT1NonT2NonCM :=
  CorkscrewDispersionTree.stronglyConnectedSpace

/-- `S1ClusterCT1NonT2NonCM` has `.apex` as a dispersion point. -/
theorem hasDispersionPoint : HasDispersionPoint S1ClusterCT1NonT2NonCM := by
  have : TotallySeparatedSpace RudinDowker.Space := PSpace.totallySeparatedSpace
  have : TotallyDisconnectedSpace (TwoLimitSequence ⊕ RudinDowker.Space) :=
    S1ClusterCTree.totallyDisconnectedSpace_sum
  exact S1ClusterCTree.hasDispersionPoint_of_totallyDisconnected

/-- `S1ClusterCT1NonT2NonCM` is not countably metacompact, since Rudin's Dowker space embeds as a
closed subspace. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace S1ClusterCT1NonT2NonCM := by
  refine CorkscrewDispersionTree.not_countablyMetacompactSpace_of_not fun _ ↦ ?_
  have : CountablyMetacompactSpace RudinDowker.Space :=
    (IsClosedEmbedding.inr (X := TwoLimitSequence)
      (Y := RudinDowker.Space)).countablyMetacompactSpace
  exact RudinDowker.not_countablyParacompactSpace
    countablyParacompactSpace_of_normal_countablyMetacompact

end S1ClusterCT1NonT2NonCM

end TopologyByExample

end

end _Consolidated_008

-- Source: TopologyByExample.Spaces.CorkscrewDispersionTreeUnit
section _Consolidated_009

/-!
# The Tychonoff corkscrew dispersion tree over a point

Applying `TopologyByExample.CorkscrewDispersionTree` to the one-point space `PUnit` produces a ZFC
counterexample to Conjecture 4: a nontrivial, regular, T₁ (hence Hausdorff and Urysohn), strongly
connected, countably metacompact space with a dispersion point.

This file exports the complete 28-property profile for the space.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open TopologicalSpace

namespace TopologyByExample

/-- The Tychonoff corkscrew dispersion tree over the one-point space `PUnit`. -/
abbrev CorkscrewDispersionTreeUnit : Type := CorkscrewDispersionTree PUnit

namespace CorkscrewDispersionTreeUnit

/-- `CorkscrewDispersionTreeUnit` is nonempty. -/
theorem nonempty : Nonempty CorkscrewDispersionTreeUnit := inferInstance

/-- `CorkscrewDispersionTreeUnit` is nontrivial. -/
theorem nontrivial : Nontrivial CorkscrewDispersionTreeUnit := inferInstance

/-- `CorkscrewDispersionTreeUnit` is not a subsingleton. -/
theorem not_subsingleton : ¬Subsingleton CorkscrewDispersionTreeUnit :=
  CorkscrewDispersionTree.not_subsingleton

/-- `CorkscrewDispersionTreeUnit` is T₀. -/
theorem t0Space : T0Space CorkscrewDispersionTreeUnit :=
  CorkscrewDispersionTree.t0Space

/-- `CorkscrewDispersionTreeUnit` is T₁. -/
theorem t1Space : T1Space CorkscrewDispersionTreeUnit :=
  CorkscrewDispersionTree.t1Space

/-- `CorkscrewDispersionTreeUnit` is Hausdorff. -/
theorem t2Space : T2Space CorkscrewDispersionTreeUnit :=
  CorkscrewDispersionTree.t2Space

/-- `CorkscrewDispersionTreeUnit` is Urysohn. -/
theorem t25Space : T25Space CorkscrewDispersionTreeUnit :=
  CorkscrewDispersionTree.t25Space

/-- `CorkscrewDispersionTreeUnit` is not functionally Hausdorff. -/
theorem not_functionallyHausdorffSpace :
    ¬FunctionallyHausdorffSpace CorkscrewDispersionTreeUnit :=
  CorkscrewDispersionTree.not_functionallyHausdorffSpace

/-- `CorkscrewDispersionTreeUnit` is regular. -/
theorem regularSpace : RegularSpace CorkscrewDispersionTreeUnit :=
  CorkscrewDispersionTree.regularSpace

/-- `CorkscrewDispersionTreeUnit` is not completely regular. -/
theorem not_completelyRegularSpace : ¬CompletelyRegularSpace CorkscrewDispersionTreeUnit :=
  CorkscrewDispersionTree.not_completelyRegularSpace

/-- `CorkscrewDispersionTreeUnit` is not normal. -/
theorem not_normalSpace : ¬NormalSpace CorkscrewDispersionTreeUnit :=
  CorkscrewDispersionTree.not_normalSpace

/-- `CorkscrewDispersionTreeUnit` is not completely normal. -/
theorem not_completelyNormalSpace : ¬CompletelyNormalSpace CorkscrewDispersionTreeUnit :=
  CorkscrewDispersionTree.not_completelyNormalSpace

/-- `CorkscrewDispersionTreeUnit` is not perfectly normal. -/
theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace CorkscrewDispersionTreeUnit :=
  CorkscrewDispersionTree.not_perfectlyNormalSpace

/-- `CorkscrewDispersionTreeUnit` is connected. -/
theorem preconnectedSpace : PreconnectedSpace CorkscrewDispersionTreeUnit :=
  CorkscrewDispersionTree.preconnectedSpace

/-- `CorkscrewDispersionTreeUnit` is not path connected. -/
theorem not_pathPreconnectedSpace : ¬PathPreconnectedSpace CorkscrewDispersionTreeUnit :=
  CorkscrewDispersionTree.not_pathPreconnectedSpace

/-- `CorkscrewDispersionTreeUnit` is not arc connected. -/
theorem not_injectivelyPathConnectedSpace : ¬InjectivelyPathConnectedSpace
    CorkscrewDispersionTreeUnit :=
  CorkscrewDispersionTree.not_injectivelyPathConnectedSpace

/-- `CorkscrewDispersionTreeUnit` is not locally connected. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace CorkscrewDispersionTreeUnit :=
  CorkscrewDispersionTree.not_locallyConnectedSpace

/-- `CorkscrewDispersionTreeUnit` is not locally path connected. -/
theorem not_locallyPathConnectedSpace : ¬LocallyPathConnectedSpace CorkscrewDispersionTreeUnit :=
  CorkscrewDispersionTree.not_locallyPathConnectedSpace

/-- `CorkscrewDispersionTreeUnit` is not locally arc connected. -/
theorem not_locallyInjectivelyPathConnectedSpace : ¬LocallyInjectivelyPathConnectedSpace
    CorkscrewDispersionTreeUnit :=
  CorkscrewDispersionTree.not_locallyInjectivelyPathConnectedSpace

/-- `CorkscrewDispersionTreeUnit` is biconnected. -/
theorem biconnectedSpace : BiconnectedSpace CorkscrewDispersionTreeUnit :=
  CorkscrewDispersionTree.biconnectedSpace

/-- `CorkscrewDispersionTreeUnit` has a dispersion point. -/
theorem hasDispersionPoint : HasDispersionPoint CorkscrewDispersionTreeUnit :=
  CorkscrewDispersionTree.hasDispersionPoint

/-- `CorkscrewDispersionTreeUnit` is strongly connected. -/
theorem stronglyConnectedSpace : StronglyConnectedSpace CorkscrewDispersionTreeUnit :=
  CorkscrewDispersionTree.stronglyConnectedSpace

/-- `CorkscrewDispersionTreeUnit` is totally path disconnected. -/
theorem totallyPathDisconnectedSpace :
    TotallyPathDisconnectedSpace CorkscrewDispersionTreeUnit :=
  CorkscrewDispersionTree.totallyPathDisconnectedSpace

/-- `CorkscrewDispersionTreeUnit` is not totally disconnected. -/
theorem not_totallyDisconnectedSpace : ¬TotallyDisconnectedSpace CorkscrewDispersionTreeUnit :=
  CorkscrewDispersionTree.not_totallyDisconnectedSpace

/-- `CorkscrewDispersionTreeUnit` is not totally separated. -/
theorem not_totallySeparatedSpace : ¬TotallySeparatedSpace CorkscrewDispersionTreeUnit :=
  CorkscrewDispersionTree.not_totallySeparatedSpace

/-- `CorkscrewDispersionTreeUnit` is not zero-dimensional. -/
theorem not_zeroDimensionalSpace : ¬ZeroDimensionalSpace CorkscrewDispersionTreeUnit :=
  CorkscrewDispersionTree.not_zeroDimensionalSpace

/-- `CorkscrewDispersionTreeUnit` is not scattered. -/
theorem not_scatteredSpace : ¬ScatteredSpace CorkscrewDispersionTreeUnit :=
  CorkscrewDispersionTree.not_scatteredSpace

/-- `CorkscrewDispersionTreeUnit` is not discrete. -/
theorem not_discreteTopology : ¬DiscreteTopology CorkscrewDispersionTreeUnit :=
  CorkscrewDispersionTree.not_discreteTopology

/-- `CorkscrewDispersionTreeUnit` is not metrizable. -/
theorem not_metrizableSpace : ¬MetrizableSpace CorkscrewDispersionTreeUnit :=
  CorkscrewDispersionTree.not_metrizableSpace

/-- `CorkscrewDispersionTreeUnit` is not completely metrizable. -/
theorem not_isCompletelyMetrizableSpace :
    ¬IsCompletelyMetrizableSpace CorkscrewDispersionTreeUnit :=
  CorkscrewDispersionTree.not_isCompletelyMetrizableSpace

/-- `CorkscrewDispersionTreeUnit` is countably metacompact. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace CorkscrewDispersionTreeUnit :=
  CorkscrewDispersionTree.countablyMetacompactSpace

end CorkscrewDispersionTreeUnit

end TopologyByExample

end

end _Consolidated_009

-- Source: TopologyByExample.Spaces.FanTree
section _Consolidated_010

/-!
# A uniquely homogeneous tree with convergent fans

Impose a family of convergences on the countable tree of identical
blocks. Each first-letter coordinate is eventually constant along
the new sequences. The rigidity argument for homeomorphisms therefore
still applies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.FanTree

open FreeGroup BlockTrees
open FewMapsLimits (BlockOpen)

/-- First step backwards along a generator. -/
def p (i : ℕ) : G := (of i)⁻¹

/-- Second step backwards. -/
def q (i : ℕ) : G := p i * p i

private theorem word_p (i : ℕ) : (p i).toWord = [(i, false)] := by
  simp [p, toWord_inv, invRev]

private theorem word_q (i : ℕ) : (q i).toWord = [(i, false), (i, false)] := by
  rw [show q i = (of i * of i)⁻¹ by simp [q, p], toWord_inv, of, toWord_mul_mk_eq]
  simp [invRev]

private theorem p_inj : Function.Injective p := by
  intro i j h
  simpa [word_p] using congrArg FreeGroup.toWord h

private theorem q_inj : Function.Injective q := by
  intro i j h
  simpa [word_q] using congrArg FreeGroup.toWord h

private theorem p_ne_q (i j : ℕ) : p i ≠ q j := by
  intro h
  simpa [word_p, word_q] using congrArg FreeGroup.toWord h

private theorem q_ne_one (i : ℕ) : q i ≠ 1 := by
  intro h
  simpa [word_q] using congrArg FreeGroup.toWord h

private theorem same_p (i : ℕ) : coord (p i) (q i) = 0 := by
  simp [q, coord, word_p]

private theorem at_one (i : ℕ) : coord (p i) 1 = i + 1 := by
  rw [show (1 : G) = star (p i) (i+1) by simp [p, BlockTrees.star], own]

private theorem step_p {j g : G} {i : ℕ} (h : j ≠ g * p i) :
    coord j (g * p i) = coord j g := by
  have he : star (g * p i) (i+1) = g := by simp [BlockTrees.star, p]
  exact (away h (i+1)).symm.trans (congrArg (coord j) he)

private theorem step_q {j g : G} {i : ℕ} (h : j ≠ g * q i) :
    coord j (g * q i) = coord j (g * p i) := by
  rw [q, ← mul_assoc] at h ⊢
  exact step_p h

private theorem other_p {i j : ℕ} (h : i ≠ j) : coord (p i) (p j) = i + 1 := by
  have he : p i ≠ 1 * p j := by simpa using p_inj.ne h
  simpa [at_one] using step_p he

private theorem other_q {i j : ℕ} (h : i ≠ j) : coord (p i) (q j) = i + 1 := by
  have he : p i ≠ 1 * q j := by simpa using p_ne_q i j
  simpa [other_p h] using step_q he

private theorem eventual_ne (f : ℕ → G) (hf : Function.Injective f) (g j : G) :
    ∀ᶠ i in (cofinite : Filter ℕ), j ≠ g * f i := by
  have hi : Function.Injective (fun i ↦ g * f i) := fun _ _ h ↦ hf (mul_left_cancel h)
  exact (hi.tendsto_cofinite.eventually (finite_singleton j).eventually_cofinite_notMem).mono
    fun _ h ↦ Ne.symm h

private theorem eventual_p (g j : G) :
    ∀ᶠ i in (cofinite : Filter ℕ), coord j (g * p i) = coord j g :=
  (eventual_ne p p_inj g j).mono fun _ h ↦ step_p h

private theorem eventual_q (g j : G) :
    ∀ᶠ i in (cofinite : Filter ℕ), coord j (g * q i) = coord j g := by
  filter_upwards [eventual_p g j, eventual_ne q q_inj g j] with i hi hi'
  exact (step_q hi').trans hi

private theorem along_row {P : ℕ → Prop} (n : ℕ) (h : ∀ᶠ i in cofinite, P i) :
    ∀ᶠ k in atTop, P (Nat.pair n k) := by
  have hi : Function.Injective (Nat.pair n) := by
    intro i j e
    simpa using congrArg Nat.unpair e
  rw [← Nat.cofinite_eq_atTop]
  exact hi.tendsto_cofinite.eventually h

/-- The vertices of the countable tree with extra convergent sequences. -/
def Space := G

/-- Identify words with points. -/
def pt : G ≃ Space := Equiv.refl _

/-- Parametrise one star. -/
def ray (g : G) := pt ∘ star g

/-- The kth point of row n, translated by g. -/
def row (g : G) (n k : ℕ) := pt (g * q (Nat.pair n k))

instance : TopologicalSpace Space where
  IsOpen U := (∀ g, BlockOpen 0 (ray g ⁻¹' U)) ∧
    ∀ g, pt g ∈ U → ∀ n, ∀ᶠ k in atTop, row g n k ∈ U
  isOpen_univ := ⟨fun _ ↦
    ⟨fun _ _ ↦ Eventually.of_forall fun _ ↦ trivial,
      fun _ ↦ Eventually.of_forall fun _ ↦ Eventually.of_forall fun _ ↦ trivial⟩,
    fun _ _ _ ↦ Eventually.of_forall fun _ ↦ trivial⟩
  isOpen_inter _ _ hu hv := ⟨fun g ↦ (hu.1 g).inter (hv.1 g),
    fun g h n ↦ (hu.2 g h.1 n).and (hv.2 g h.2 n)⟩
  isOpen_sUnion S hs := by
    constructor
    · intro g
      constructor
      · rintro x ⟨W, ha, hx⟩
        exact ((hs _ ha).1 g |>.inside x hx).mono fun _ h ↦ mem_sUnion_of_mem h ha
      rintro ⟨x, W, ha, hx⟩
      filter_upwards [((hs _ ha).1 g).many ⟨x, hx⟩] with y hy
      exact hy.mono fun _ h ↦ mem_sUnion_of_mem h ha
    rintro g ⟨W, ha, hx⟩ n
    exact ((hs W ha).2 g hx n).mono fun _ h ↦ mem_sUnion_of_mem h ha

instance : Infinite Space := Infinite.of_injective pt pt.injective
instance : Countable Space := pt.surjective.countable

/-- The countable alphabet gives countably many vertices. -/
theorem size : Cardinal.mk Space = Cardinal.aleph0 := Cardinal.mk_eq_aleph0 _

instance : T1Space Space := by
  constructor
  intro x
  obtain ⟨j, rfl⟩ := pt.surjective x
  apply isOpen_compl_iff.mp
  constructor
  · intro g
    apply cofinite_open
    rw [preimage_compl, compl_compl]
    exact (finite_singleton _).preimage (arm_inj same g).injOn
  intro g _ n
  filter_upwards [along_row n (eventual_ne q q_inj g j)] with k hk
  exact fun he ↦ hk (pt.injective he).symm

private theorem open_projection (j : G) {U : Set ℕ} (hu : BlockOpen 0 U) :
    IsOpen ((coord j ∘ pt.symm) ⁻¹' U) := by
  constructor
  · exact op.mp (project_open (c := same) j hu)
  intro g hg n
  refine along_row (P := fun i ↦ pt (g * q i) ∈ (coord j ∘ pt.symm) ⁻¹' U) n ?_
  filter_upwards [eventual_q g j] with i hi
  simpa [hi] using hg

private theorem ray_image (f : Space ≃ₜ Space) (g : G) :
    ∃ j, ∀ n, f (ray g n) = ray j n := by
  let w (n : ℕ) := pt.symm (f (ray g n))
  have hc (k : G) : (∃ t, ∀ n, coord k (w n) = t) ∨
      (fun n ↦ coord k (w n)) = id := by
    have hh := FewMapsLimits.classify_blocks (i := 0) (j := 0)
      (f := fun n ↦ coord k (w n)) fun V hv ↦
        ((open_projection k hv).preimage f.continuous).1 g
    exact hh.imp_right And.right
  obtain ⟨j, hj⟩ : ∃ j, coord j (w 0) ≠ coord j (w 1) := by
    by_contra! he
    exact Nat.zero_ne_one (arm_inj same g (f.injective (pt.symm.injective (distinguish he))))
  have hid := (hc j).resolve_left (by
    rintro ⟨t, ht⟩
    exact hj ((ht 0).trans (ht 1).symm))
  have h (n) : coord j (w n) = n := congrFun hid n
  refine ⟨j, fun n ↦ pt.symm.injective (distinguish fun k ↦ ?_)⟩
  change coord k (w n) = coord k (pt.symm (pt (BlockTrees.star j n)))
  rw [Equiv.symm_apply_apply]
  by_cases hne : j = k
  · rw [← hne, h, own]
  rw [away (Ne.symm hne)]
  rcases hc k with ⟨t, ht⟩ | hi
  · let m := coord j k + 1
    have e := (pair hne (w m)).resolve_left (by rw [h]; exact Nat.succ_ne_self _)
    exact (ht n).trans ((ht m).symm.trans e)
  let m := coord j k + coord k j + 1
  have e := pair hne (w m)
  have e' : coord k (w m) = m := congrFun hi m
  rw [h, e'] at e
  omega

/-- The new topology still determines the action on each star, hence on every word. -/
theorem translations (f : Space ≃ₜ Space) (x y : G) :
    f (pt y) = pt (pt.symm (f (pt x)) * x⁻¹ * y) := by
  let F (g : G) := pt.symm (f (pt g))
  have h (g : G) (n : ℕ) : F (g * of n) = F g * of n := by
    obtain ⟨j, hj⟩ := ray_image f g
    have hh : F g = j := by simpa [F, ray, BlockTrees.star] using congrArg pt.symm (hj 0)
    rw [hh]
    simpa [F, ray, BlockTrees.star] using congrArg pt.symm (hj (n+1))
  apply pt.symm.injective
  rw [Equiv.symm_apply_apply]
  apply propagate (fun g ↦ F g = F x * x⁻¹ * g) _ (x := x) (by simp)
  intro g n
  rw [h, ← mul_assoc, mul_left_inj]

private theorem continuous_shift (a : G) : Continuous (pt ∘ (a * ·) ∘ pt.symm) := by
  refine continuous_def.mpr fun W hu ↦ ?_
  constructor
  · intro g
    have he : (pt ∘ (a * ·) ∘ pt.symm) ∘ ray g = ray (a*g) := by
      funext n
      cases n <;> simp [ray, BlockTrees.star, mul_assoc]
    rw [← preimage_comp, he]
    exact hu.1 (a*g)
  intro g hg n
  have h : pt (a*g) ∈ W := by simpa using hg
  simpa [row, mul_assoc] using hu.2 _ h n

private def translate (a : G) : Space ≃ₜ Space where
  toFun := pt ∘ (a * ·) ∘ pt.symm
  invFun := pt ∘ (a⁻¹ * ·) ∘ pt.symm
  left_inv := by intro x; simp
  right_inv := by intro x; simp
  continuous_toFun := continuous_shift _
  continuous_invFun := continuous_shift _

/-- Left translations are all the homeomorphisms and act simply transitively. -/
theorem unique : UniquelyHomogeneousSpace Space := by
  constructor
  intro x y
  obtain ⟨g, rfl⟩ := pt.surjective x
  obtain ⟨k, rfl⟩ := pt.surjective y
  refine ⟨translate (k * g⁻¹), by simp [translate], fun f he ↦ ?_⟩
  refine Homeomorph.ext fun z ↦ ?_
  obtain ⟨w, rfl⟩ := pt.surjective z
  simpa [he, translate] using translations f g w

private theorem trace_single (r : ℕ → G)
    (hs : ∀ i, coord (p i) (r i) = 0)
    (ho : ∀ {i j}, i ≠ j → coord (p i) (r j) = i + 1)
    (g : G) (S : Set Space) (hsub : S ⊆ range (pt ∘ r)) : (ray g ⁻¹' S).Subsingleton := by
  intro x hx y hy
  obtain ⟨i, hi⟩ := hsub hx
  obtain ⟨j, hj⟩ := hsub hy
  have ei : r i = BlockTrees.star g x := pt.injective hi
  have ej : r j = BlockTrees.star g y := pt.injective hj
  have he {i j a b} (h : i ≠ j) (ha : r i = BlockTrees.star g a)
      (hb : r j = BlockTrees.star g b) : p i = g := by
    by_contra hn
    have hd := hs i
    have ht := ho h
    rw [ha, away hn] at hd
    rw [hb, away hn] at ht
    omega
  by_cases h : i = j
  · subst j
    exact arm_inj same g (hi.symm.trans hj)
  exact (h (p_inj ((he h ei ej).trans (he (Ne.symm h) ej ei).symm))).elim

private theorem avoid_elsewhere (r : ℕ → G)
    (h : ∀ j, ∀ᶠ i in cofinite, coord j (r i) = coord j 1)
    (g : G) (hg : g ≠ 1) : ∀ᶠ i in cofinite, g * q i ∉ range r := by
  obtain ⟨j, hj⟩ : ∃ j, coord j g ≠ coord j 1 := by
    by_contra! he
    exact hg (distinguish he)
  have hf : {k | coord j (r k) ≠ coord j 1}.Finite := mem_cofinite.mp (h j)
  have hi : Function.Injective (fun i ↦ g * q i) := fun _ _ e ↦ q_inj (mul_left_cancel e)
  filter_upwards [eventual_q g j, hi.tendsto_cofinite.eventually
    (hf.image r).eventually_cofinite_notMem] with i he hn
  rintro ⟨k, hk⟩
  exact hn ⟨k, fun e ↦ hj (he.symm.trans ((congrArg (coord j) hk.symm).trans e)), hk⟩

private theorem avoid_open (r : ℕ → G)
    (hs : ∀ i, coord (p i) (r i) = 0)
    (ho : ∀ {i j}, i ≠ j → coord (p i) (r j) = i + 1)
    (h : ∀ j, ∀ᶠ i in cofinite, coord j (r i) = coord j 1)
    (S : Set Space) (hsub : S ⊆ range (pt ∘ r))
    (havoid : ∀ n, ∀ᶠ k in atTop, row 1 n k ∉ S) : IsOpen Sᶜ := by
  constructor
  · intro g
    apply cofinite_open
    rw [preimage_compl, compl_compl]
    exact (trace_single r hs ho g S hsub).finite
  intro g _ n
  by_cases he : g = 1
  · subst g
    exact havoid n
  refine along_row (P := fun i ↦ pt (g * q i) ∉ S) n ?_
  filter_upwards [avoid_elsewhere r h g he] with i hi
  intro hz
  obtain ⟨j, hj⟩ := hsub hz
  exact hi ⟨j, pt.injective hj⟩

/-- Every row of the fan at g converges to g. -/
theorem tends (g : G) (n : ℕ) : Tendsto (row g n) atTop (𝓝 (pt g)) := by
  apply tendsto_nhds.mpr
  intro U hu hg
  exact hu.2 _ hg n

/-- Removing any one point per row at the identity leaves an open neighbourhood. -/
theorem diagonal (d : ℕ → ℕ) :
    IsOpen (range (fun i ↦ row 1 i (d i)))ᶜ ∧ pt 1 ∉ range (fun i ↦ row 1 i (d i)) := by
  constructor
  · refine avoid_open q same_p other_q (fun j ↦ by simpa using eventual_q 1 j) _ ?_ ?_
    · rintro _ ⟨i, rfl⟩
      exact ⟨Nat.pair i (d i), by simp [row]⟩
    intro n
    filter_upwards [eventually_gt_atTop (d n)] with k hk
    rintro ⟨i, hi⟩
    have he := q_inj (mul_left_cancel (pt.injective hi))
    have hf : (i, d i) = (n, k) := by simpa using congrArg Nat.unpair he
    obtain ⟨rfl, hh⟩ := Prod.mk.inj hf
    exact hk.ne hh
  rintro ⟨i, hi⟩
  exact q_ne_one _ (by simpa [row] using hi)

/-- The sequence of all rows at the identity witnesses failure of α₄. -/
theorem not_four : ¬ Alpha.Space .four Space := by
  apply Alpha.not_four_of_fan (pt 1) (row 1) _ (tends 1)
  · intro d
    exact ⟨_, (diagonal d).1.mem_nhds (diagonal d).2, fun n h ↦ h (mem_range_self n)⟩
  intro i j m n he
  have h := q_inj (mul_left_cancel (pt.injective he))
  simpa using congrArg Nat.unpair h

private def positive (j : G) := (coord j ∘ pt.symm) ⁻¹' {0}ᶜ
private def negative (j : G) := (positive j)ᶜ ∩ {pt j}ᶜ

private theorem positive_open (j : G) : IsOpen (positive j) :=
  open_projection _ (cofinite_open (by simp))

private theorem negative_open (j : G) : IsOpen (negative j) := by
  constructor
  · intro g
    by_cases he : j = g
    · subst g
      have ht : ∀ n, n ∉ ray j ⁻¹' negative j := by
        rintro (_ | n)
        · simp [negative, ray, BlockTrees.star]
        simp [negative, positive, ray, own]
      exact ⟨fun n hn ↦ (ht n hn).elim, fun ⟨n, hn⟩ ↦ (ht n hn).elim⟩
    by_cases hk : coord j g = 0
    · apply cofinite_open
      have ht : ray g ⁻¹' negative j = ray g ⁻¹' {pt j}ᶜ := by
        ext; simp [negative, positive, ray, away he, hk]
      rw [ht, preimage_compl, compl_compl]
      exact (finite_singleton _).preimage (arm_inj same g).injOn
    have ht : ∀ n, n ∉ ray g ⁻¹' negative j := by simp [negative, positive, ray, away he, hk]
    exact ⟨fun n hn ↦ (ht n hn).elim, fun ⟨n, hn⟩ ↦ (ht n hn).elim⟩
  intro g hg n
  refine along_row (P := fun i ↦ pt (g * q i) ∈ negative j) n ?_
  filter_upwards [eventual_q g j, eventual_ne q q_inj g j] with i hi hn
  exact ⟨by simpa [positive, hi] using hg.1, fun e ↦ hn (pt.injective e).symm⟩

/-- The first predecessor separates the identity from the second predecessor. -/
theorem not_locally_connected : ¬ LocallyConnectedSpace Space := by
  intro h
  have ho : IsOpen (range (pt ∘ p))ᶜ := by
    refine avoid_open p (fun i ↦ center _) other_p (fun j ↦ by simpa using eventual_p 1 j)
      _ Subset.rfl ?_
    intro n
    refine Eventually.of_forall fun k ↦ ?_
    rintro ⟨i, hi⟩
    exact p_ne_q i _ (by simpa [row] using hi)
  have hx : pt 1 ∈ (range (pt ∘ p))ᶜ := by
    rintro ⟨i, hi⟩
    have he : p i = 1 := pt.injective hi
    simp [p] at he
  obtain ⟨V, ⟨hv, hv', hc⟩, hs⟩ :=
    (LocallyConnectedSpace.open_connected_basis (pt 1)).mem_iff.mp (ho.mem_nhds hx)
  obtain ⟨k, hk⟩ := (hv.2 1 hv' 0).exists
  let i := Nat.pair 0 k
  have hm : pt (q i) ∈ V := by simpa [row, i] using hk
  have hy : pt 1 ∈ positive (p i) := by simp [positive, at_one]
  have hz : pt (q i) ∈ negative (p i) := by
    simp [negative, positive, same_p, Ne.symm (p_ne_q i i)]
  have hcov : V ⊆ positive (p i) ∪ negative (p i) := by
    intro z he
    refine (em (z ∈ positive (p i))).imp_right fun hh ↦ ⟨hh, ?_⟩
    intro h'
    exact hs he ⟨i, (show z = pt (p i) from h').symm⟩
  obtain ⟨_, _, h1, h2⟩ := hc.2 _ _ (positive_open _) (negative_open _) hcov
    ⟨_, hv', hy⟩ ⟨_, hm, hz⟩
  exact h2.1 h1

end TopologyByExample.FanTree

end

end _Consolidated_010

-- Source: TopologyByExample.Spaces.HeOrder
section _Consolidated_011

/-!
# The ordered space of valid codes

We retain the blocks satisfying the order and trace conditions of
Zhengmao He's *A locally compact dcpo is not Scott sober*. To prove directed
completeness we need only check the directed subsets within each block.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter
open Cardinal hiding univ
open scoped Ordinal

namespace TopologyByExample.He

/-- A set of letters bounds the marker of the given point at the indicated coordinate. -/
def Bounds (i : Coord) (S : Finset (Letter i.2.2)) (x : Raw) : Prop :=
  x.ht = i.1 → Γ x.rk i.2.1 i.2.2 ⊆ S

/-- The axioms imposed at a code. The last one suffices for directed
completeness by restricting to the part above an element of minimal rank. -/
structure Good (x : Raw) : Prop where
  refl : x ∈ x.up
  anti : ∀ y ∈ x.up, x ∈ y.up → x = y
  trans : ∀ y ∈ x.up, y.up ⊆ x.up
  rank : ∀ y ∈ x.up, y.rk ≤ x.rk
  height : ∀ y ∈ x.up, x.ht ≤ y.ht
  trace : ∀ i : Coord, ∃ S : Finset (Letter i.2.2),
    S.card ≤ width (u x.ht) (weight i) ∧ ∀ y ∈ x.up, Bounds i S y
  sup : ∀ D : Set Raw, D.Nonempty → (∀ y ∈ D, y ∈ x.up ∧ y.rk = x.rk) →
    DirectedOn (fun y z ↦ z ∈ y.up) D →
    ∃ z, (∀ y ∈ D, z ∈ y.up) ∧ (∀ w, (∀ y ∈ D, w ∈ y.up) → w ∈ z.up) ∧
      ∀ t < z.ht, ∃ y ∈ D, t < y.ht

/-- An admissible code and its upper bounds obey all the axioms. -/
def Safe (x : Raw) : Prop := Good x ∧ ∀ y ∈ x.up, Good y

theorem Safe.above {x y : Raw} (h : Safe x) (hy : y ∈ x.up) : Safe y :=
  ⟨h.2 y hy, fun _ hz ↦ h.2 _ (h.1.trans y hy hz)⟩

end TopologyByExample.He

namespace TopologyByExample

open He

/-- A point of the locally compact non-sober dcpo. -/
@[ext] structure HeDcpo where
  /-- Code in the hierarchy. -/
  raw : Raw
  /-- Validity is required throughout its upper cone. -/
  safe : Safe raw

namespace HeDcpo

/-- The rational height. -/
def ht (x : HeDcpo) := x.raw.ht

/-- The ordinal rank. -/
def rk (x : HeDcpo) := x.raw.rk

instance : PartialOrder HeDcpo where
  le x y := y.raw ∈ x.raw.up
  le_refl x := x.safe.1.refl
  le_antisymm x y h g := HeDcpo.ext (x.safe.1.anti y.raw h g)
  le_trans x y z h g := x.safe.1.trans y.raw h g

theorem rk_anti {x y : HeDcpo} (h : x ≤ y) : y.rk ≤ x.rk := x.safe.1.rank _ h

theorem ht_mono {x y : HeDcpo} (h : x ≤ y) : x.ht ≤ y.ht := x.safe.1.height _ h

/-- The trace bound on the whole upper cone. -/
theorem cone (x : HeDcpo) (i : Coord) : ∃ S : Finset (Letter i.2.2),
    S.card ≤ width (u x.ht) (weight i) ∧
    ∀ y ≥ x, y.ht = i.1 → Γ y.rk i.2.1 i.2.2 ⊆ S := by
  obtain ⟨S,hs,hb⟩ := x.safe.1.trace i
  exact ⟨S,hs,fun _ hy ↦ hb _ hy⟩

/-- Every directed subset has a supremum with height the supremum of the heights. -/
theorem complete (D : Set HeDcpo) (hne : D.Nonempty) (hd : DirectedOn (· ≤ ·) D) :
    ∃ z, IsLUB D z ∧ ∀ t < z.ht, ∃ y ∈ D, t < y.ht := by
  obtain ⟨_,⟨x,hx,rfl⟩,hm⟩ := wellFounded_lt.has_min (rk '' D) (hne.image rk)
  let E := D ∩ Ici x
  have cofinal (y) (hy : y ∈ D) : ∃ z ∈ E, y ≤ z := by
    obtain ⟨z,hz,hyz,hxz⟩ := hd y hy x hx
    exact ⟨z,⟨hz,hxz⟩,hyz⟩
  have hxe : x ∈ E := ⟨hx,le_refl x⟩
  have he : ∀ y ∈ raw '' E, y ∈ x.raw.up ∧ y.rk = x.raw.rk := by
    rintro _ ⟨y,hy,rfl⟩
    exact ⟨hy.2, (rk_anti hy.2).antisymm (le_of_not_gt (hm _ (mem_image_of_mem _ hy.1)))⟩
  have hh : DirectedOn (fun y z : Raw ↦ z ∈ y.up) (raw '' E) := by
    rintro _ ⟨y,hy,rfl⟩ _ ⟨z,hz,rfl⟩
    obtain ⟨w,hw,hyw,hzw⟩ := hd y hy.1 z hz.1
    exact ⟨_, mem_image_of_mem raw (show w ∈ E from ⟨hw,le_trans hy.2 hyw⟩), hyw, hzw⟩
  obtain ⟨z,hz,hu,ht⟩ := x.safe.1.sup _ ((show E.Nonempty from ⟨x,hxe⟩).image raw) he hh
  let p : HeDcpo := ⟨z, x.safe.above (hz _ (mem_image_of_mem _ hxe))⟩
  refine ⟨p,⟨?_,?_⟩,fun t h ↦ ?_⟩
  · intro y hy
    obtain ⟨w,hw,hyw⟩ := cofinal y hy
    exact hyw.trans (hz _ (mem_image_of_mem _ hw))
  · intro w hw
    exact hu w.raw (by rintro _ ⟨y,hy,rfl⟩; exact hw hy.1)
  · obtain ⟨_,⟨y,hy,rfl⟩,hh⟩ := ht t h
    exact ⟨y,hy.1,hh⟩

end HeDcpo

end TopologyByExample

end

end _Consolidated_011

-- Source: TopologyByExample.Spaces.HewittCondensedComb
section _Consolidated_012

/-!
# The Hewitt base condensation over the comb space

Applying `TopologyByExample.HewittBaseCondensation` to `TopologyByExample.CombSpace` produces a
ZFC example of a nontrivial regular Hausdorff, strongly connected, path-connected (hence
arc-connected), countably metacompact space that is not locally connected.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample

/-- The Hewitt base condensation over the comb space. -/
abbrev HewittCondensedComb : Type := HewittBaseCondensation CombSpace

namespace HewittCondensedComb

/-- `HewittCondensedComb` is nonempty. -/
theorem nonempty : Nonempty HewittCondensedComb := inferInstance

/-- `HewittCondensedComb` is nontrivial. -/
theorem nontrivial : Nontrivial HewittCondensedComb := inferInstance

/-- `HewittCondensedComb` is not a subsingleton. -/
theorem not_subsingleton : ¬Subsingleton HewittCondensedComb :=
  HewittBaseCondensation.not_subsingleton

/-- `HewittCondensedComb` is regular. -/
theorem regularSpace : RegularSpace HewittCondensedComb :=
  HewittBaseCondensation.regularSpace

/-- `HewittCondensedComb` is Hausdorff. -/
theorem t2Space : T2Space HewittCondensedComb :=
  HewittBaseCondensation.t2Space

/-- `HewittCondensedComb` is strongly connected. -/
theorem stronglyConnectedSpace : StronglyConnectedSpace HewittCondensedComb :=
  inferInstance

/-- `HewittCondensedComb` is path preconnected. -/
theorem pathPreconnectedSpace : PathPreconnectedSpace HewittCondensedComb :=
  inferInstance

/-- `HewittCondensedComb` is arc connected. -/
theorem injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace HewittCondensedComb :=
  HewittBaseCondensation.injectivelyPathConnectedSpace

/-- `HewittCondensedComb` is not locally connected. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace HewittCondensedComb :=
  HewittBaseCondensation.not_locallyConnectedSpace_of_not CombSpace.not_locallyConnectedSpace

/-- `HewittCondensedComb` is countably metacompact. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace HewittCondensedComb :=
  HewittBaseCondensation.countablyMetacompactSpace

end HewittCondensedComb

end TopologyByExample

end

end _Consolidated_012

-- Source: TopologyByExample.Spaces.JoinedLongRays
section _Consolidated_013

/-!
# Two open long rays joined at their long ends

Every point separates this space. At the common endpoint no countable
family of nonempty open sets can refine all neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample

/-- The junction and the points on the two branches. -/
inductive JoinedLongRays
  | junction
  | arm (b : Bool) (x : OpenLongRay)

namespace JoinedLongRays

instance : Nonempty JoinedLongRays := ⟨junction⟩

/-- Each arm is open. A neighbourhood of the junction contains a tail of each arm. -/
instance : TopologicalSpace JoinedLongRays where
  IsOpen U := (∀ b, IsOpen (arm b ⁻¹' U)) ∧
    (junction ∈ U → ∃ x, ∀ b y, x < y → arm b y ∈ U)
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, fun _ ↦ ⟨OpenLongRay.r 0, fun _ _ _ ↦ trivial⟩⟩
  isOpen_inter U V hu hv := by
    refine ⟨fun b ↦ (hu.1 b).inter (hv.1 b), fun h ↦ ?_⟩
    obtain ⟨x, hx⟩ := hu.2 h.1
    obtain ⟨y, hy⟩ := hv.2 h.2
    exact ⟨max x y, fun b z hz ↦ ⟨hx b z ((le_max_left _ _).trans_lt hz),
      hy b z ((le_max_right _ _).trans_lt hz)⟩⟩
  isOpen_sUnion S hs := by
    constructor
    · intro b
      rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs U hu).1 b
    · rintro ⟨U, hu, he⟩
      obtain ⟨x, hx⟩ := (hs _ hu).2 he
      exact ⟨x, fun b y hy ↦ mem_sUnion.mpr ⟨U, hu, hx b y hy⟩⟩

private theorem branch_open (b : Bool) : IsOpen (range (arm b)) := by
  refine ⟨fun c ↦ ?_, by rintro ⟨_, h⟩; cases h⟩
  by_cases he : c = b
  · simp [he]
  · have hn : arm c ⁻¹' range (arm b) = ∅ := by
      apply eq_empty_of_forall_notMem
      rintro _ ⟨_, h⟩
      exact he (arm.inj h).1.symm
    rw [hn]
    exact isOpen_empty

private theorem branch_preconnected (b : Bool) :
    IsPreconnected (insert junction (range (arm b))) := by
  have hc : Continuous (arm b) := continuous_def.mpr fun _ h ↦ h.1 b
  refine (isPreconnected_range hc).subset_closure (subset_insert _ _)
    (insert_subset ?_ subset_closure)
  refine mem_closure_iff.mpr fun U hu hx ↦ ?_
  obtain ⟨x, h⟩ := hu.2 hx
  obtain ⟨y, hy⟩ := exists_gt x
  exact ⟨_, h b y hy, mem_range_self _⟩

private theorem connected : ConnectedSpace JoinedLongRays := by
  refine {isPreconnected_univ := ?_, toNonempty := inferInstance}
  have he : insert junction (range (arm false)) ∪ insert junction (range (arm true)) =
      univ := by
    apply eq_univ_of_forall
    rintro (_ | ⟨b, x⟩)
    · exact Or.inl (mem_insert _ _)
    cases b
    · exact Or.inl (Or.inr (mem_range_self _))
    · exact Or.inr (Or.inr (mem_range_self _))
  rw [← he]
  exact (branch_preconnected false).union junction (mem_insert _ _) (mem_insert _ _)
    (branch_preconnected true)

private theorem cut_junction : ¬ IsPreconnected ({junction}ᶜ : Set JoinedLongRays) := by
  intro h
  have hsub : ({junction}ᶜ : Set JoinedLongRays) ⊆ range (arm false) ∪ range (arm true) := by
    rintro (_ | ⟨b, x⟩) hx
    · exact (hx rfl).elim
    cases b
    · exact Or.inl (mem_range_self _)
    · exact Or.inr (mem_range_self _)
  obtain ⟨_, _, ⟨x, rfl⟩, ⟨_, he⟩⟩ :=
    h _ _ (branch_open false) (branch_open true) hsub
      ⟨arm false (OpenLongRay.r 0), by simp, mem_range_self _⟩
      ⟨arm true (OpenLongRay.r 0), by simp, mem_range_self _⟩
  cases he

private def below (b : Bool) (x : OpenLongRay) : Set JoinedLongRays :=
  {z | match z with
    | junction => False
    | arm c y => c = b ∧ y < x}

private def above (b : Bool) (x : OpenLongRay) : Set JoinedLongRays :=
  {z | match z with
    | junction => True
    | arm c y => c ≠ b ∨ x < y}

private theorem below_open (b : Bool) (x : OpenLongRay) : IsOpen (below b x) := by
  refine ⟨fun c ↦ ?_, fun h ↦ False.elim h⟩
  change IsOpen {y : OpenLongRay | c = b ∧ y < x}
  by_cases he : c = b
  · simp only [he, true_and]
    exact isOpen_Iio (a := x)
  · simp [he]

private theorem above_open (b : Bool) (x : OpenLongRay) : IsOpen (above b x) := by
  refine ⟨fun c ↦ ?_, fun _ ↦ ⟨x, fun _ _ hy ↦ Or.inr hy⟩⟩
  change IsOpen {y : OpenLongRay | c ≠ b ∨ x < y}
  by_cases he : c = b
  · simp only [he, ne_eq, not_true_eq_false, false_or]
    exact isOpen_Ioi (a := x)
  · simp [he]

private theorem sides_disjoint (b : Bool) (x : OpenLongRay) :
    Disjoint (below b x) (above b x) := by
  rw [Set.disjoint_left]
  intro z hz hz'
  cases z with
  | junction => exact hz
  | arm c y => exact hz'.elim (fun h ↦ h hz.1) (not_lt_of_ge hz.2.le)

/-- Any two points can be separated by cutting strictly between them. -/
theorem hausdorff : T2Space JoinedLongRays := by
  constructor
  intro p q hpq
  cases p with
  | junction =>
    cases q with
    | junction => exact (hpq rfl).elim
    | arm b x =>
      obtain ⟨y, hy⟩ := exists_gt x
      exact ⟨_, _, above_open b y, below_open b y, trivial, ⟨rfl, hy⟩,
        (sides_disjoint b y).symm⟩
  | arm b x =>
    cases q with
    | junction =>
      obtain ⟨y, hy⟩ := exists_gt x
      exact ⟨_, _, below_open b y, above_open b y, ⟨rfl, hy⟩, trivial, sides_disjoint b y⟩
    | arm c y =>
      by_cases he : c = b
      · subst c
        have hne : x ≠ y := fun h ↦ hpq (congrArg (arm b) h)
        rcases hne.lt_or_gt with h | h
        · obtain ⟨z, hx, hy⟩ := exists_between h
          exact ⟨_, _, below_open b z, above_open b z, ⟨rfl, hx⟩, Or.inr hy, sides_disjoint b z⟩
        · obtain ⟨z, hy, hx⟩ := exists_between h
          exact ⟨_, _, above_open b z, below_open b z, Or.inr hx, ⟨rfl, hy⟩,
            (sides_disjoint b z).symm⟩
      · obtain ⟨z, hz⟩ := exists_gt x
        exact ⟨_, _, below_open b z, above_open b z, ⟨rfl, hz⟩, Or.inl he, sides_disjoint b z⟩

private theorem cut_arm (b : Bool) (x : OpenLongRay) :
    ¬ IsPreconnected ({arm b x}ᶜ : Set JoinedLongRays) := by
  intro h
  have hsub : ({arm b x}ᶜ : Set JoinedLongRays) ⊆ below b x ∪ above b x := by
    rintro (_ | ⟨c, y⟩) hy
    · exact Or.inr trivial
    by_cases he : c = b
    · subst c
      have hn : y ≠ x := fun h ↦ hy (congrArg (arm b) h)
      exact hn.lt_or_gt.imp (fun h ↦ ⟨rfl, h⟩) Or.inr
    · exact Or.inr (Or.inl he)
  obtain ⟨n, hn⟩ := OpenLongRay.exists_r_lt x
  obtain ⟨z, _, hz, hz'⟩ :=
    h _ _ (below_open b x) (above_open b x) hsub
      ⟨arm b (OpenLongRay.r n), by simpa using hn.ne, rfl, hn⟩
      ⟨junction, by simp, trivial⟩
  exact Set.disjoint_left.mp (sides_disjoint b x) hz hz'

/-- Deleting any point separates the joined rays. -/
theorem cutPointSpace : CutPointSpace JoinedLongRays where
  toConnectedSpace := connected
  cut
    | junction => cut_junction
    | arm b x => cut_arm b x

private def tails (x : OpenLongRay) : Set JoinedLongRays :=
  {z | match z with
    | junction => True
    | arm _ y => x < y}

private theorem tails_open (x : OpenLongRay) : IsOpen (tails x) :=
  ⟨fun _ ↦ isOpen_Ioi, fun _ ↦ ⟨x, fun _ _ h ↦ h⟩⟩

/-- Countably many nonempty open sets cannot refine all neighbourhoods of the junction. -/
theorem not_piCharacter : ¬ CountablePiCharacter JoinedLongRays := by
  intro h
  obtain ⟨B, ⟨hb, hr⟩, hn⟩ := h.out junction
  have : Countable B := hn.to_subtype
  have hex (U : B) : ∃ x b, arm b x ∈ U.val := by
    obtain ⟨hu, z, hz⟩ := hb _ U.property
    cases z with
    | arm b x => exact ⟨x, b, hz⟩
    | junction =>
      obtain ⟨x, hx⟩ := hu.2 hz
      obtain ⟨y, hy⟩ := exists_gt x
      exact ⟨y, false, hx false y hy⟩
  choose x b hx using hex
  obtain ⟨a, ha⟩ := OpenLongRay.bddAbove_of_countable (countable_range x)
  obtain ⟨U, hu, hsub⟩ := hr _ (tails_open a) trivial
  have he : x ⟨U, hu⟩ ≤ a := ha (mem_range_self _)
  exact not_lt_of_ge he (hsub (hx ⟨U, hu⟩))

end JoinedLongRays

end TopologyByExample

end

end _Consolidated_013

-- Source: TopologyByExample.Spaces.OmegaOneDoubledLimits
section _Consolidated_014

/-!
# `ω₁` with every countable limit ordinal `ω`-fold doubled

`TopologyByExample.OmegaOneDoubledLimits` is the first uncountable ordinal `ω₁` with `ℕ`-many
additional copies `λ⁽ᵏ⁾` (`k : ℕ`) attached at each nonzero countable limit ordinal `λ < ω₁`.
A set `s` is open if and only if its trace on `ω₁` is open in the order topology and, for every
doubled point `λ⁽ᵏ⁾ ∈ s`, there is `α < λ` such that `(α, λ) ⊆ s`.

Each point of `ω₁` lies in the open metrizable countable neighbourhood `[0, a]`, and each doubled
point `λ⁽ᵏ⁾` lies in the open neighbourhood `{λ⁽ᵏ⁾} ∪ [0, λ)`, which is homeomorphic to `[0, λ]`.
Hence the space is locally countable and locally metrizable (so T₁), and it is scattered. It is
not Hausdorff (`λ` and `λ⁽⁰⁾` have no disjoint neighbourhoods), not countably metacompact (by a
pressing-down argument on the decreasing closed discrete sets `F_n = {λ⁽ᵏ⁾ : k ≥ n}`), and does
not have finitely many homeomorphism orbits (the Cantor–Bendixson rank of `ω^n` in `ω₁` is `n`).

## Main results

* `OmegaOneDoubledLimits.locallyCountableSpace`
* `OmegaOneDoubledLimits.locallyMetrizableSpace`
* `OmegaOneDoubledLimits.scatteredSpace`
* `OmegaOneDoubledLimits.not_t2Space`
* `OmegaOneDoubledLimits.not_collectionwiseHausdorffSpace`
* `OmegaOneDoubledLimits.not_countablyMetacompactSpace`
* `OmegaOneDoubledLimits.not_finitelyManyOrbitsSpace`

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Order
open scoped Ordinal

namespace TopologyByExample

/-- The first uncountable ordinal `ω₁` with every countable limit ordinal `ω`-fold doubled. -/
inductive OmegaOneDoubledLimits : Type
  /-- An ordinal point `a < ω₁`. -/
  | ord : OmegaOne → OmegaOneDoubledLimits
  /-- The `k`-th doubled copy of a nonzero countable limit ordinal `l`. -/
  | dbl : {μ : OmegaOne // IsSuccLimit μ} → ℕ → OmegaOneDoubledLimits

namespace OmegaOneDoubledLimits

instance instTopologicalSpace : TopologicalSpace OmegaOneDoubledLimits where
  IsOpen s :=
    IsOpen {a : OmegaOne | ord a ∈ s} ∧
    ∀ (l : {μ : OmegaOne // IsSuccLimit μ}) (k : ℕ),
      dbl l k ∈ s → ∃ α < l.val, ∀ β, α < β → β < l.val → ord β ∈ s
  isOpen_univ := ⟨isOpen_univ, fun l _ _ ↦ ⟨⊥, bot_lt_iff_ne_bot.2 (fun h ↦
    l.property.not_isMin (h ▸ isMin_bot)), fun _ _ _ ↦ trivial⟩⟩
  isOpen_inter s t hs ht := by
    refine ⟨hs.1.inter ht.1, fun l k h ↦ ?_⟩
    obtain ⟨α₁, hα₁, h₁⟩ := hs.2 l k h.1
    obtain ⟨α₂, hα₂, h₂⟩ := ht.2 l k h.2
    exact ⟨max α₁ α₂, max_lt hα₁ hα₂, fun β hβ₁ hβ₂ ↦
      ⟨h₁ β ((le_max_left _ _).trans_lt hβ₁) hβ₂,
       h₂ β ((le_max_right _ _).trans_lt hβ₁) hβ₂⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun l k h ↦ ?_⟩
    · have : {a : OmegaOne | ord a ∈ ⋃₀ S} = ⋃ s ∈ S, {a : OmegaOne | ord a ∈ s} := by
        ext a; simp
      rw [this]
      exact isOpen_biUnion fun s hs ↦ (hS s hs).1
    · obtain ⟨s, hs, hmem⟩ := mem_sUnion.1 h
      obtain ⟨α, hα, hsub⟩ := (hS s hs).2 l k hmem
      exact ⟨α, hα, fun β hβ₁ hβ₂ ↦ mem_sUnion.2 ⟨s, hs, hsub β hβ₁ hβ₂⟩⟩

theorem isOpen_iff {s : Set OmegaOneDoubledLimits} :
    IsOpen s ↔ IsOpen {a : OmegaOne | ord a ∈ s} ∧
      ∀ (l : {μ : OmegaOne // IsSuccLimit μ}) (k : ℕ),
        dbl l k ∈ s → ∃ α < l.val, ∀ β, α < β → β < l.val → ord β ∈ s :=
  Iff.rfl

instance : Nonempty OmegaOneDoubledLimits := ⟨ord ⊥⟩

instance : Nontrivial OmegaOneDoubledLimits :=
  ⟨⟨ord ⊥, ord (Order.succ ⊥), fun h ↦ by
    injection h with hEq
    exact (ne_of_lt (Order.lt_succ ⊥)) hEq⟩⟩

/-! ### Open embeddings of `ω₁` and of initial segments `[0, μ]` -/

theorem continuous_ord : Continuous ord :=
  continuous_def.2 fun _ hs ↦ hs.1

theorem isOpen_image_ord {V : Set OmegaOne} (hV : IsOpen V) : IsOpen (ord '' V) := by
  refine ⟨?_, fun l k h ↦ by rcases h with ⟨_, -, h⟩; simp at h⟩
  have : {a : OmegaOne | ord a ∈ ord '' V} = V := by ext a; simp
  rw [this]; exact hV

theorem isOpenEmbedding_ord : IsOpenEmbedding ord :=
  IsOpenEmbedding.of_continuous_injective_isOpenMap continuous_ord
    (fun _ _ h ↦ by injection h) (fun _ hV ↦ isOpen_image_ord hV)

/-- The chart identifying `[0, l]` with `{dbl l k} ∪ [0, l)`. -/
def chart (l : {μ : OmegaOne // IsSuccLimit μ}) (k : ℕ) (x : Iic l.val) :
    OmegaOneDoubledLimits :=
  if x.val = l.val then dbl l k else ord x.val

theorem chart_injective (l : {μ : OmegaOne // IsSuccLimit μ}) (k : ℕ) :
    Function.Injective (chart l k) := by
  intro ⟨a, ha⟩ ⟨b, hb⟩ h
  simp only [chart] at h
  by_cases ha' : a = l.val <;> by_cases hb' : b = l.val
  · exact Subtype.ext (ha'.trans hb'.symm)
  · simp [ha', hb'] at h
  · simp [ha', hb'] at h
  · simp only [ha', hb', ↓reduceIte] at h
    injection h with hab
    exact Subtype.ext hab

theorem continuous_chart (l : {μ : OmegaOne // IsSuccLimit μ}) (k : ℕ) :
    Continuous (chart l k) := by
  rw [continuous_iff_continuousAt]
  intro ⟨a, ha⟩
  rw [ContinuousAt, tendsto_nhds]
  intro s hs hmem
  rw [mem_nhds_iff]
  by_cases hal : a = l.val
  · subst hal
    simp only [chart, ↓reduceIte] at hmem
    obtain ⟨α, hα, hsub⟩ := hs.2 l k hmem
    refine ⟨Subtype.val ⁻¹' Ioi α, ?_, isOpen_Ioi.preimage continuous_subtypeVal, hα⟩
    rintro ⟨b, hb⟩ hαb
    simp only [mem_preimage, chart]
    by_cases hbl : b = l.val
    · simpa [hbl] using hmem
    · simp only [hbl, ↓reduceIte]
      exact hsub b (mem_Ioi.1 hαb) (lt_of_le_of_ne (mem_Iic.1 hb) hbl)
  · simp only [chart, hal, ↓reduceIte] at hmem
    refine ⟨Subtype.val ⁻¹' ({b : OmegaOne | ord b ∈ s} ∩ Iio l.val), ?_,
      (hs.1.inter isOpen_Iio).preimage continuous_subtypeVal,
      ⟨hmem, lt_of_le_of_ne (mem_Iic.1 ha) hal⟩⟩
    rintro ⟨b, hb⟩ ⟨hbs, hbl⟩
    have hbl' : b < l.val := mem_Iio.1 hbl
    simp only [mem_preimage, chart, ne_of_lt hbl', ↓reduceIte]
    exact hbs

theorem isOpen_image_chart (l : {μ : OmegaOne // IsSuccLimit μ}) (k : ℕ)
    {V : Set (Iic l.val)} (hV : IsOpen V) : IsOpen (chart l k '' V) := by
  rw [isOpen_induced_iff] at hV
  obtain ⟨W, hWo, rfl⟩ := hV
  refine ⟨?_, fun l' k' hmem ↦ ?_⟩
  · have hEq : {a : OmegaOne | ord a ∈ chart l k '' (Subtype.val ⁻¹' W)} = W ∩ Iio l.val := by
      ext a
      constructor
      · rintro ⟨⟨b, hb⟩, hbW, hEq⟩
        simp only [chart] at hEq
        by_cases hbl : b = l.val
        · simp [hbl] at hEq
        · simp only [hbl, ↓reduceIte] at hEq
          injection hEq with hba
          subst hba
          exact ⟨hbW, lt_of_le_of_ne (mem_Iic.1 hb) hbl⟩
      · rintro ⟨haW, hal⟩
        have hal' : a < l.val := mem_Iio.1 hal
        exact ⟨⟨a, mem_Iic.2 (le_of_lt hal')⟩, haW, by simp [chart, ne_of_lt hal']⟩
    rw [hEq]
    exact hWo.inter isOpen_Iio
  · rcases hmem with ⟨⟨b, hb⟩, hbW, hEq⟩
    simp only [chart] at hEq
    by_cases hbl : b = l.val
    · simp only [hbl, ↓reduceIte] at hEq
      injection hEq with hll hkk
      subst hll; subst hkk; subst hbl
      have hnhds : W ∈ 𝓝 l.val := hWo.mem_nhds hbW
      have hlt_l : ∃ a, a < l.val :=
        ⟨⊥, bot_lt_iff_ne_bot.2 fun h ↦ l.property.not_isMin (h ▸ isMin_bot)⟩
      obtain ⟨α, γ, ⟨hαl, hlγ⟩, hIoo⟩ :=
        (mem_nhds_iff_exists_Ioo_subset' hlt_l (exists_gt l.val)).1 hnhds
      refine ⟨α, hαl, fun β hαβ hβl ↦ ?_⟩
      exact ⟨⟨β, mem_Iic.2 (le_of_lt hβl)⟩, hIoo ⟨hαβ, hβl.trans hlγ⟩,
        by simp [chart, ne_of_lt hβl]⟩
    · simp [hbl] at hEq

theorem isOpenEmbedding_chart (l : {μ : OmegaOne // IsSuccLimit μ}) (k : ℕ) :
    IsOpenEmbedding (chart l k) :=
  IsOpenEmbedding.of_continuous_injective_isOpenMap (continuous_chart l k)
    (chart_injective l k) (fun _ hV ↦ isOpen_image_chart l k hV)

theorem isOpen_range_chart (l : {μ : OmegaOne // IsSuccLimit μ}) (k : ℕ) :
    IsOpen (range (chart l k)) :=
  (isOpenEmbedding_chart l k).isOpen_range

/-! ### Local countability, local metrizability, and scatteredness -/

theorem metrizableSpace_Iic (a : OmegaOne) : MetrizableSpace (Iic a : Set OmegaOne) := by
  have : Countable (Iic a : Set OmegaOne) := (OmegaOne.countable_Iic a).to_subtype
  have : SecondCountableTopology (Iic a : Set OmegaOne) := inferInstance
  have : T3Space (Iic a : Set OmegaOne) := inferInstance
  infer_instance

/-- The space is locally countable. -/
theorem locallyCountableSpace : LocallyCountableSpace OmegaOneDoubledLimits := by
  refine ⟨fun x ↦ ?_⟩
  cases x with
  | ord a =>
    exact ⟨ord '' Iic a,
      (isOpen_image_ord (OmegaOne.isOpen_Iic a)).mem_nhds ⟨a, mem_Iic.2 le_rfl, rfl⟩,
      (OmegaOne.countable_Iic a).image ord⟩
  | dbl l k =>
    refine ⟨range (chart l k),
      (isOpen_range_chart l k).mem_nhds ⟨⟨l.val, mem_Iic.2 le_rfl⟩, by simp [chart]⟩, ?_⟩
    have : Countable (Iic l.val : Set OmegaOne) := (OmegaOne.countable_Iic l.val).to_subtype
    exact countable_range (chart l k)

/-- The space is locally metrizable. -/
theorem locallyMetrizableSpace : LocallyMetrizableSpace OmegaOneDoubledLimits := by
  refine ⟨fun x ↦ ?_⟩
  cases x with
  | ord a =>
    let e : (Iic a : Set OmegaOne) ≃ₜ (ord '' Iic a : Set OmegaOneDoubledLimits) :=
      isOpenEmbedding_ord.homeomorphImage (Iic a)
    have : MetrizableSpace (Iic a : Set OmegaOne) := metrizableSpace_Iic a
    exact ⟨ord '' Iic a,
      (isOpen_image_ord (OmegaOne.isOpen_Iic a)).mem_nhds ⟨a, mem_Iic.2 le_rfl, rfl⟩,
      e.symm.isEmbedding.metrizableSpace⟩
  | dbl l k =>
    let e : (Iic l.val : Set OmegaOne) ≃ₜ (range (chart l k) : Set OmegaOneDoubledLimits) :=
      (isOpenEmbedding_chart l k).toHomeomorph
    have : MetrizableSpace (Iic l.val : Set OmegaOne) := metrizableSpace_Iic l.val
    exact ⟨range (chart l k),
      (isOpen_range_chart l k).mem_nhds ⟨⟨l.val, mem_Iic.2 le_rfl⟩, by simp [chart]⟩,
      e.symm.isEmbedding.metrizableSpace⟩

/-- The space is scattered. -/
theorem scatteredSpace : ScatteredSpace OmegaOneDoubledLimits := by
  refine ⟨fun s hs ↦ ?_⟩
  by_contra hne
  replace hne : s.Nonempty := Set.ne_empty_iff_nonempty.1 hne
  by_cases hord : ∃ a : OmegaOne, ord a ∈ s
  · obtain ⟨a, ha⟩ := hord
    let T : Set OmegaOne := {b | ord b ∈ s}
    have hTne : T.Nonempty := ⟨a, ha⟩
    let a₀ : OmegaOne := WellFounded.min wellFounded_lt T hTne
    have ha₀_mem : ord a₀ ∈ s := WellFounded.min_mem wellFounded_lt T hTne
    have hcl := hs (ord a₀) ha₀_mem
    rw [accPt_iff_nhds] at hcl
    obtain ⟨y, ⟨hyU, hyS⟩, hne_y⟩ := hcl (ord '' Iic a₀)
      ((isOpen_image_ord (OmegaOne.isOpen_Iic a₀)).mem_nhds ⟨a₀, mem_Iic.2 le_rfl, rfl⟩)
    rcases hyU with ⟨b, hb, rfl⟩
    have hlt : b < a₀ := lt_of_le_of_ne (mem_Iic.1 hb) fun h ↦ hne_y (congrArg ord h)
    exact WellFounded.not_lt_min wellFounded_lt T hyS hlt
  · push Not at hord
    obtain ⟨x, hx⟩ := hne
    cases x with
    | ord a => exact absurd hx (hord a)
    | dbl l k =>
      have hcl := hs (dbl l k) hx
      rw [accPt_iff_nhds] at hcl
      obtain ⟨y, ⟨hyU, hyS⟩, hne_y⟩ := hcl (range (chart l k))
        ((isOpen_range_chart l k).mem_nhds ⟨⟨l.val, mem_Iic.2 le_rfl⟩, by simp [chart]⟩)
      rcases hyU with ⟨⟨b, hb⟩, rfl⟩
      simp only [chart] at hyS hne_y
      by_cases hbl : b = l.val
      · simp [hbl] at hne_y
      · simp only [hbl, ↓reduceIte] at hyS
        exact hord b hyS

/-! ### Failure of Hausdorffness -/

theorem omega0_lt_omega_one : (ω : Ordinal.{0}) < ω₁ := by
  rw [← Ordinal.omega_zero]
  exact Ordinal.omega_lt_omega.2 zero_lt_one

@[simp]
theorem toOrd_bot : OmegaOne.toOrd (⊥ : OmegaOne) = 0 :=
  OmegaOne.toOrd_mk ⟨0, Ordinal.omega_pos 1⟩

/-- The countable limit ordinal `ω` inside `OmegaOne`. -/
def omegaPt : OmegaOne :=
  OmegaOne.mk ⟨ω, omega0_lt_omega_one⟩

theorem isSuccLimit_omegaPt : IsSuccLimit omegaPt := by
  have h1 : IsSuccLimit (ω : Ordinal.{0}) := Ordinal.isSuccLimit_omega0
  rw [isSuccLimit_iff, not_isMin_iff, isSuccPrelimit_iff_succ_lt]
  refine ⟨⟨⊥, OmegaOne.toOrd_lt_toOrd.1 (by simp [omegaPt])⟩,
    fun b hlt ↦ ?_⟩
  have hlt' : OmegaOne.toOrd b < ω := by simpa [omegaPt] using OmegaOne.toOrd_lt_toOrd.2 hlt
  have hsucc_lt : Order.succ (OmegaOne.toOrd b) < ω := h1.succ_lt hlt'
  have hord_succ : OmegaOne.toOrd (Order.succ b) = Order.succ (OmegaOne.toOrd b) := by
    have hlt_s : Order.succ (OmegaOne.toOrd b) < ω₁ := hsucc_lt.trans omega0_lt_omega_one
    refine le_antisymm ?_ ?_
    · have hb_lt : b < OmegaOne.mk ⟨Order.succ (OmegaOne.toOrd b), hlt_s⟩ :=
        OmegaOne.toOrd_lt_toOrd.1 (by simp)
      simpa using OmegaOne.toOrd_le_toOrd.2 (Order.succ_le_of_lt hb_lt)
    · exact Order.succ_le_of_lt (OmegaOne.toOrd_lt_toOrd.2 (Order.lt_succ b))
  exact OmegaOne.toOrd_lt_toOrd.1 (by simpa [omegaPt, hord_succ] using hsucc_lt)

/-- Any two open neighbourhoods of `ord ω` and `dbl ω 0` meet. -/
theorem not_disjoint_nhds_omegaPt {U V : Set OmegaOneDoubledLimits}
    (hUo : IsOpen U) (hVo : IsOpen V)
    (h1 : ord omegaPt ∈ U)
    (h2 : dbl ⟨omegaPt, isSuccLimit_omegaPt⟩ 0 ∈ V) :
    ¬ Disjoint U V := by
  intro hdisj
  let l : {μ : OmegaOne // IsSuccLimit μ} := ⟨omegaPt, isSuccLimit_omegaPt⟩
  have hlt_l : ∃ a, a < l.val :=
    ⟨⊥, bot_lt_iff_ne_bot.2 fun h0 ↦ l.property.not_isMin (h0 ▸ isMin_bot)⟩
  obtain ⟨α₁, γ₁, ⟨hα₁, hlγ₁⟩, hIoo⟩ :=
    (mem_nhds_iff_exists_Ioo_subset' hlt_l (exists_gt l.val)).1 (hUo.1.mem_nhds h1)
  obtain ⟨α₂, hα₂, hVsub⟩ := hVo.2 l 0 h2
  have hmax : max α₁ α₂ < l.val := max_lt hα₁ hα₂
  have hβ₁ : max α₁ α₂ < Order.succ (max α₁ α₂) := Order.lt_succ _
  have hβ₂ : Order.succ (max α₁ α₂) < l.val := l.property.succ_lt hmax
  have hβU : ord (Order.succ (max α₁ α₂)) ∈ U :=
    hIoo ⟨(le_max_left _ _).trans_lt hβ₁, hβ₂.trans hlγ₁⟩
  have hβV : ord (Order.succ (max α₁ α₂)) ∈ V :=
    hVsub _ ((le_max_right _ _).trans_lt hβ₁) hβ₂
  exact disjoint_left.1 hdisj hβU hβV

/-- The space is not Hausdorff: `ord ω` and `dbl ω 0` have no disjoint neighbourhoods. -/
theorem not_t2Space : ¬ T2Space OmegaOneDoubledLimits := by
  intro h
  let l : {μ : OmegaOne // IsSuccLimit μ} := ⟨omegaPt, isSuccLimit_omegaPt⟩
  obtain ⟨U, V, hUo, hVo, h1, h2, hdisj⟩ :=
    t2_separation (show ord l.val ≠ dbl l 0 by simp)
  exact not_disjoint_nhds_omegaPt hUo hVo h1 h2 hdisj

/-- The space is not collectionwise Hausdorff: `{ord ω, dbl ω 0}` is closed and discrete, yet
its two points have no disjoint neighbourhoods. -/
theorem not_collectionwiseHausdorffSpace :
    ¬ CollectionwiseHausdorffSpace OmegaOneDoubledLimits := by
  intro h
  let l : {μ : OmegaOne // IsSuccLimit μ} := ⟨omegaPt, isSuccLimit_omegaPt⟩
  let D : Set OmegaOneDoubledLimits := {ord l.val, dbl l 0}
  have hT1 : T1Space OmegaOneDoubledLimits := by
    refine ⟨fun x ↦ ?_⟩
    rw [← isOpen_compl_iff]
    cases x with
    | ord a =>
      refine ⟨by
        have : {b : OmegaOne | ord b ∈ ({ord a} : Set OmegaOneDoubledLimits)ᶜ} =
            ({a} : Set OmegaOne)ᶜ := by
          ext b; simp
        rw [this]; exact isClosed_singleton.isOpen_compl, fun m k _ ↦ ?_⟩
      by_cases ham : a < m.val
      · exact ⟨a, ham, fun β hβ _ hEq ↦ by injection hEq with h; exact (ne_of_gt hβ) h⟩
      · exact ⟨⊥, bot_lt_iff_ne_bot.2 (fun h0 ↦ m.property.not_isMin (h0 ▸ isMin_bot)),
          fun β _ hβm hEq ↦ by injection hEq with h; exact ham (h ▸ hβm)⟩
    | dbl m k =>
      refine ⟨by
        have : {a : OmegaOne | ord a ∈ ({dbl m k} : Set OmegaOneDoubledLimits)ᶜ} = univ := by
          ext a; simp
        rw [this]; exact isOpen_univ,
        fun m' k' _ ↦ ⟨⊥, bot_lt_iff_ne_bot.2 (fun h0 ↦ m'.property.not_isMin (h0 ▸ isMin_bot)),
          fun β _ _ hEq ↦ by simp at hEq⟩⟩
  have hDclosed : IsClosed D := (Set.toFinite D).isClosed
  have hDdisc : IsDiscrete D := by
    rw [isDiscrete_iff_discreteTopology]
    have : Finite D := (Set.toFinite D).to_subtype
    infer_instance
  obtain ⟨U, hUo, hUmem, hUpair⟩ := h.expand D hDclosed hDdisc
  let i₁ : D := ⟨ord l.val, by simp [D]⟩
  let i₂ : D := ⟨dbl l 0, by simp [D]⟩
  have hne : i₁ ≠ i₂ := fun hEq ↦ by
    have := congrArg Subtype.val hEq
    simp [i₁, i₂] at this
  exact not_disjoint_nhds_omegaPt (hUo i₁) (hUo i₂) (hUmem i₁) (hUmem i₂) (hUpair hne)

/-! ### Failure of countable metacompactness (pressing-down argument) -/

/-- Pressing-down lemma on nonzero countable limit ordinals in `OmegaOne`. -/
theorem exists_unbounded_le_of_regressive
    (f : {μ : OmegaOne // IsSuccLimit μ} → OmegaOne)
    (hf : ∀ l, f l < l.val) :
    ∃ γ : OmegaOne, ∀ β : OmegaOne, ∃ l : {μ : OmegaOne // IsSuccLimit μ},
      β < l.val ∧ f l ≤ γ := by
  by_contra h
  push Not at h
  choose b hb using h
  let hfn : OmegaOne → OmegaOne := fun γ ↦ max γ (b γ)
  let c : ℕ → OmegaOne := Nat.rec ⊥ (fun _ x ↦ Order.succ (hfn x))
  have hc_lt : ∀ j, c j < c (j + 1) := fun j ↦
    lt_of_le_of_lt (le_max_left _ _) (Order.lt_succ (hfn (c j)))
  have hbdd : BddAbove (range c) := OmegaOne.bddAbove_of_countable (countable_range c)
  let lam : OmegaOne := ⨆ j, c j
  have hle_lam : ∀ j, c j ≤ lam := fun j ↦ le_ciSup hbdd j
  have hlt_lam : ∀ j, c j < lam := fun j ↦ lt_of_lt_of_le (hc_lt j) (hle_lam (j + 1))
  have hlam_lim : IsSuccLimit lam := by
    rw [isSuccLimit_iff, not_isMin_iff, isSuccPrelimit_iff_succ_lt]
    refine ⟨⟨c 0, hlt_lam 0⟩, fun α hα ↦ ?_⟩
    have hex : ∃ j, α < c j := by
      by_contra hle
      push Not at hle
      exact not_le.2 hα (ciSup_le hle)
    obtain ⟨j, hj⟩ := hex
    exact lt_of_le_of_lt (Order.succ_le_of_lt hj) (hlt_lam j)
  let l : {μ : OmegaOne // IsSuccLimit μ} := ⟨lam, hlam_lim⟩
  have hfl_lt : f l < lam := hf l
  have hex : ∃ j, f l < c j := by
    by_contra hle
    push Not at hle
    exact not_le.2 hfl_lt (ciSup_le hle)
  obtain ⟨j, hj⟩ := hex
  have hle_b : lam ≤ b (c j) :=
    le_of_not_gt fun hgt ↦ not_lt_of_ge (le_of_lt hj) (hb (c j) l hgt)
  have hle_hfn : lam ≤ hfn (c j) := hle_b.trans (le_max_right _ _)
  have hlt_next : lam < c (j + 1) := lt_of_le_of_lt hle_hfn (Order.lt_succ (hfn (c j)))
  exact not_lt_of_ge (hle_lam (j + 1)) hlt_next

/-- The space is not countably metacompact. -/
theorem not_countablyMetacompactSpace : ¬ CountablyMetacompactSpace OmegaOneDoubledLimits := by
  intro h
  let F : ℕ → Set OmegaOneDoubledLimits := fun n ↦
    {x | ∃ l k, n ≤ k ∧ x = dbl l k}
  have hFc : ∀ n, IsClosed (F n) := by
    intro n
    rw [← isOpen_compl_iff]
    refine ⟨?_, fun l k _ ↦ ⟨⊥, bot_lt_iff_ne_bot.2 (fun h0 ↦
      l.property.not_isMin (h0 ▸ isMin_bot)),
      fun β _ _ hF ↦ by rcases hF with ⟨_, _, _, hEq⟩; simp at hEq⟩⟩
    have : {a : OmegaOne | ord a ∈ (F n)ᶜ} = univ := by
      ext a; simp [F]
    rw [this]; exact isOpen_univ
  have hFm : Antitone F := by
    intro m n hmn x ⟨l, k, hnk, hEq⟩
    exact ⟨l, k, hmn.trans hnk, hEq⟩
  have hFempty : ⋂ n, F n = ∅ := by
    refine eq_empty_iff_forall_notMem.2 fun x hx ↦ ?_
    obtain ⟨l, k, -, rfl⟩ := mem_iInter.1 hx 0
    obtain ⟨l', k', hk', hEq⟩ := mem_iInter.1 hx (k + 1)
    injection hEq with _ hkk
    omega
  obtain ⟨G, hGo, hFG, hGempty⟩ :=
    exists_open_supersets_of_countablyMetacompactSpace F hFc hFm hFempty
  have hstep : ∀ n : ℕ, ∃ γ : OmegaOne, ∀ β : OmegaOne, γ < β → ord β ∈ G n := by
    intro n
    have hreg : ∀ l : {μ : OmegaOne // IsSuccLimit μ},
        ∃ α < l.val, ∀ β, α < β → β < l.val → ord β ∈ G n := fun l ↦
      (hGo n).2 l n (hFG n ⟨l, n, le_rfl, rfl⟩)
    choose f hf_lt hf_mem using hreg
    obtain ⟨γ, hγ⟩ := exists_unbounded_le_of_regressive f hf_lt
    refine ⟨γ, fun β hγβ ↦ ?_⟩
    obtain ⟨l, hβl, hfl⟩ := hγ β
    exact hf_mem l β (lt_of_le_of_lt hfl hγβ) hβl
  choose γ hγ using hstep
  obtain ⟨γ₀, hγ₀⟩ := OmegaOne.bddAbove_of_countable (countable_range γ)
  obtain ⟨β, hγ₀β⟩ := exists_gt γ₀
  have hmem : ord β ∈ ⋂ n, G n :=
    mem_iInter.2 fun n ↦ hγ n β (lt_of_le_of_lt (hγ₀ ⟨n, rfl⟩) hγ₀β)
  rw [hGempty] at hmem
  exact hmem

/-! ### Infinitely many homeomorphism orbits (Cantor–Bendixson rank) -/

/-- The `n`-th iterated derived set of a subset `s` in a topological space. -/
def cbIter {X : Type*} [TopologicalSpace X] : ℕ → Set X → Set X
  | 0, s => s
  | n + 1, s => {x | AccPt x (𝓟 (cbIter n s))}

theorem homeomorph_image_cbIter {X : Type*} [TopologicalSpace X] (e : X ≃ₜ X)
    (n : ℕ) (s : Set X) : e '' cbIter n s = cbIter n (e '' s) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    ext y
    constructor
    · rintro ⟨x, hx, rfl⟩
      rw [cbIter, mem_ofPred_eq, accPt_iff_nhds] at hx ⊢
      intro U hU
      obtain ⟨z, ⟨hzU, hzs⟩, hzx⟩ := hx (e ⁻¹' U) (e.continuous.continuousAt.preimage_mem_nhds hU)
      exact ⟨e z, ⟨hzU, ih ▸ mem_image_of_mem e hzs⟩, fun h ↦ hzx (e.injective h)⟩
    · intro hy
      refine ⟨e.symm y, ?_, e.apply_symm_apply y⟩
      rw [cbIter, mem_ofPred_eq, accPt_iff_nhds] at hy ⊢
      intro U hU
      have hU' : e.symm ⁻¹' U ∈ 𝓝 y := e.symm.continuous.continuousAt.preimage_mem_nhds hU
      obtain ⟨z, ⟨hzU, hzs⟩, hzy⟩ := hy (e.symm ⁻¹' U) hU'
      rw [← ih] at hzs
      rcases hzs with ⟨w, hw, rfl⟩
      refine ⟨w, ⟨?_, hw⟩, fun h ↦ hzy (by rw [h, e.apply_symm_apply])⟩
      simpa using hzU

theorem homeomorph_mem_cbIter_univ {X : Type*} [TopologicalSpace X] (e : X ≃ₜ X)
    (n : ℕ) (x : X) : x ∈ cbIter n univ ↔ e x ∈ cbIter n univ := by
  have h := homeomorph_image_cbIter e n univ
  rw [image_univ, e.surjective.range_eq] at h
  constructor
  · intro hx
    rw [← h]
    exact ⟨x, hx, rfl⟩
  · intro hx
    rw [← h] at hx
    rcases hx with ⟨y, hy, hxy⟩
    exact e.injective hxy ▸ hy

theorem ord_mem_cbIter_iff (n : ℕ) (a : OmegaOne) :
    ord a ∈ cbIter n (univ : Set OmegaOneDoubledLimits) ↔
      a ∈ cbIter n (univ : Set OmegaOne) := by
  induction n generalizing a with
  | zero => simp [cbIter]
  | succ n ih =>
    simp only [cbIter, mem_ofPred_eq, accPt_iff_nhds]
    constructor
    · intro h U hU
      have hU' : ord '' U ∈ 𝓝 (ord a) := isOpenEmbedding_ord.isOpenMap.image_mem_nhds hU
      obtain ⟨y, ⟨⟨b, hbU, rfl⟩, hy⟩, hne⟩ := h (ord '' U) hU'
      exact ⟨b, ⟨hbU, (ih b).1 hy⟩, fun hba ↦ hne (congrArg ord hba)⟩
    · intro h U hU
      have hU' : ord ⁻¹' U ∈ 𝓝 a := continuous_ord.continuousAt.preimage_mem_nhds hU
      obtain ⟨b, ⟨hbU, hb⟩, hne⟩ := h (ord ⁻¹' U) hU'
      exact ⟨ord b, ⟨hbU, (ih b).2 hb⟩, fun hba ↦ hne (by injection hba)⟩

theorem omega_pow_lt_omega1 (n : ℕ) : (ω : Ordinal.{0}) ^ (n : Ordinal.{0}) < ω₁ := by
  induction n with
  | zero =>
    simpa using Ordinal.one_lt_omega0.trans omega0_lt_omega_one
  | succ n ih =>
    rw [Nat.cast_succ, Ordinal.opow_add_one]
    have hlt_iff : ∀ x : Ordinal.{0}, x < ω₁ ↔ x.card < Cardinal.aleph 1 := fun x ↦ by
      rw [← Cardinal.ord_aleph, Cardinal.lt_ord]
    rw [hlt_iff] at ih ⊢
    rw [Ordinal.card_mul]
    have h1 : (ω : Ordinal.{0}).card < Cardinal.aleph 1 :=
      (hlt_iff ω).1 omega0_lt_omega_one
    exact Cardinal.mul_lt_of_lt (Cardinal.aleph0_le_aleph 1) ih h1

/-- If an ordinal `o` is not a left multiple of `ω ^ (n + 1)`, then some `c < o` separates `o` from
all smaller left multiples of `ω ^ n`. -/
theorem exists_gap_of_mod_ne_zero (n : ℕ) {o : Ordinal.{0}}
    (hr_ne : o % ((ω : Ordinal.{0}) ^ ((n + 1 : ℕ) : Ordinal.{0})) ≠ 0) :
    ∃ c : Ordinal.{0}, c < o ∧ ∀ x : Ordinal.{0}, c < x → x < o →
      ¬ ∃ t : Ordinal.{0}, x = (ω : Ordinal.{0}) ^ (n : Ordinal.{0}) * t := by
  set p : Ordinal.{0} := (ω : Ordinal.{0}) ^ (n : Ordinal.{0})
  set p1 : Ordinal.{0} := (ω : Ordinal.{0}) ^ ((n + 1 : ℕ) : Ordinal.{0})
  have hp_pos : 0 < p := Ordinal.opow_pos _ Ordinal.omega0_pos
  have hp1_eq : p1 = p * ω := by
    dsimp only [p1, p]
    rw [Nat.cast_succ, Ordinal.opow_add_one]
  have hp1_pos : 0 < p1 := Ordinal.opow_pos _ Ordinal.omega0_pos
  let q := o / p1
  let r := o % p1
  have hdiv : p1 * q + r = o := Ordinal.div_add_mod o p1
  have hr_lt : r < p1 := Ordinal.mod_lt o (ne_of_gt hp1_pos)
  let k := r / p
  let s := r % p
  have hrdiv : p * k + s = r := Ordinal.div_add_mod r p
  have hs_lt : s < p := Ordinal.mod_lt r (ne_of_gt hp_pos)
  have hk_lt_omega : k < ω := by
    by_contra hge
    have h1 : p * ω ≤ p * k := mul_le_mul_right (le_of_not_gt hge) p
    have h2 : p1 ≤ r := by
      rw [hp1_eq, ← hrdiv]
      exact h1.trans (le_add_right le_rfl)
    exact not_lt_of_ge h2 hr_lt
  obtain ⟨m, hkm⟩ := Ordinal.lt_omega0.1 hk_lt_omega
  by_cases hs0 : s = 0
  · have hm_pos : 0 < m := by
      by_contra hm0
      have hm0' : m = 0 := Nat.eq_zero_of_le_zero (le_of_not_gt hm0)
      have : r = 0 := by rw [← hrdiv, hkm, hm0', hs0]; simp
      exact hr_ne this
    refine ⟨p1 * q + p * ((m - 1 : ℕ) : Ordinal.{0}), ?_, ?_⟩
    · rw [← hdiv, ← hrdiv, hkm, hs0, add_zero]
      exact add_lt_add_right
        ((mul_lt_mul_iff_right₀ hp_pos).2 (Nat.cast_lt.2 (Nat.sub_lt hm_pos Nat.one_pos))) _
    · rintro x hx1 hx2 ⟨t, rfl⟩
      rw [← hdiv, ← hrdiv, hkm, hs0, add_zero, hp1_eq, mul_assoc, ← mul_add] at hx2
      rw [hp1_eq, mul_assoc, ← mul_add] at hx1
      have ht1 : ω * q + ((m - 1 : ℕ) : Ordinal.{0}) < t :=
        (mul_lt_mul_iff_right₀ hp_pos).1 hx1
      have ht2 : t < ω * q + (m : Ordinal.{0}) :=
        (mul_lt_mul_iff_right₀ hp_pos).1 hx2
      have hsucc : Order.succ (ω * q + ((m - 1 : ℕ) : Ordinal.{0})) =
          ω * q + (m : Ordinal.{0}) := by
        rw [Order.succ_eq_add_one, add_assoc]
        congr 1
        rw [← Nat.cast_add_one, Nat.sub_add_cancel hm_pos]
      exact not_lt_of_ge (hsucc ▸ Order.succ_le_of_lt ht1) ht2
  · refine ⟨p1 * q + p * k, ?_, ?_⟩
    · rw [← hdiv, ← hrdiv]
      exact add_lt_add_right
        (lt_add_of_pos_right _ (pos_iff_ne_zero.2 hs0)) _
    · rintro x hx1 hx2 ⟨t, rfl⟩
      rw [hp1_eq, mul_assoc, ← mul_add] at hx1
      have ht1 : ω * q + k < t := (mul_lt_mul_iff_right₀ hp_pos).1 hx1
      have ht_ge : ω * q + k + 1 ≤ t := by
        rw [← Order.succ_eq_add_one]
        exact Order.succ_le_of_lt ht1
      have hx_ge : p * (ω * q + k) + p ≤ p * t := by
        have := mul_le_mul_right ht_ge p
        rwa [mul_add, mul_one] at this
      have ho_lt : o < p * (ω * q + k) + p := by
        rw [← hdiv, ← hrdiv, hp1_eq, mul_assoc, ← add_assoc, ← mul_add]
        exact add_lt_add_right hs_lt _
      exact not_lt_of_ge (hx_ge.trans (le_of_lt hx2)) ho_lt

theorem mem_cbIter_omegaOne_iff (n : ℕ) (a : OmegaOne) :
    a ∈ cbIter n (univ : Set OmegaOne) ↔
      (n = 0 ∨ a ≠ ⊥) ∧
        ∃ q : Ordinal.{0}, OmegaOne.toOrd a = (ω : Ordinal.{0}) ^ (n : Ordinal.{0}) * q := by
  induction n generalizing a with
  | zero =>
    simp [cbIter]
  | succ n ih =>
    constructor
    · intro ha
      have ha_ne : a ≠ ⊥ := by
        intro hbot
        subst hbot
        rw [cbIter, mem_ofPred_eq, accPt_iff_nhds] at ha
        obtain ⟨b, ⟨hb, -⟩, hne⟩ :=
          ha (Iic ⊥) ((OmegaOne.isOpen_Iic ⊥).mem_nhds (mem_Iic.2 le_rfl))
        exact hne (le_bot_iff.1 (mem_Iic.1 hb))
      refine ⟨Or.inr ha_ne, ?_⟩
      set o : Ordinal.{0} := OmegaOne.toOrd a
      set p1 : Ordinal.{0} := (ω : Ordinal.{0}) ^ ((n + 1 : ℕ) : Ordinal.{0})
      have hdiv : p1 * (o / p1) + o % p1 = o := Ordinal.div_add_mod o p1
      suffices hr0 : o % p1 = 0 by
        exact ⟨o / p1, by simpa [hr0] using hdiv.symm⟩
      by_contra hr_ne
      obtain ⟨c, hco, hno⟩ := exists_gap_of_mod_ne_zero n hr_ne
      let cPt : OmegaOne := OmegaOne.mk ⟨c, hco.trans (OmegaOne.toOrd_lt_omega_one a)⟩
      have hcPt_lt : cPt < a := OmegaOne.toOrd_lt_toOrd.1 (by simpa [cPt] using hco)
      rw [cbIter, mem_ofPred_eq, accPt_iff_nhds] at ha
      obtain ⟨b, ⟨hbU, hb_cb⟩, hb_ne⟩ := ha (Ioc cPt a)
        ((isOpen_Ioi.inter (OmegaOne.isOpen_Iic a)).mem_nhds ⟨hcPt_lt, mem_Iic.2 le_rfl⟩)
      have hb_lt : b < a := lt_of_le_of_ne hbU.2 hb_ne
      obtain ⟨-, t, ht⟩ := (ih b).1 hb_cb
      exact hno (OmegaOne.toOrd b) (by simpa [cPt] using OmegaOne.toOrd_lt_toOrd.2 hbU.1)
        (OmegaOne.toOrd_lt_toOrd.2 hb_lt) ⟨t, ht⟩
    · rintro ⟨h0ne, q, hq⟩
      have ha_ne : a ≠ ⊥ := h0ne.resolve_left (Nat.succ_ne_zero n)
      have ho_pos : 0 < OmegaOne.toOrd a := by
        rw [pos_iff_ne_zero]
        intro h0
        apply ha_ne
        exact OmegaOne.toOrd_injective (by rw [h0, toOrd_bot])
      have hq_pos : 0 < q := by
        rw [pos_iff_ne_zero]
        intro hq0
        rw [hq0, mul_zero] at hq
        exact (ne_of_gt ho_pos) hq
      rw [cbIter, mem_ofPred_eq, accPt_iff_nhds]
      intro U hU
      have hlt_a : ∃ x, x < a := ⟨⊥, bot_lt_iff_ne_bot.2 ha_ne⟩
      obtain ⟨α, γ, ⟨hαa, haγ⟩, hIoo⟩ :=
        (mem_nhds_iff_exists_Ioo_subset' hlt_a (exists_gt a)).1 hU
      have hα_lt : OmegaOne.toOrd α < OmegaOne.toOrd a := OmegaOne.toOrd_lt_toOrd.2 hαa
      set p : Ordinal.{0} := (ω : Ordinal.{0}) ^ (n : Ordinal.{0})
      have hp_pos : 0 < p := Ordinal.opow_pos _ Ordinal.omega0_pos
      have hp1_eq : (ω : Ordinal.{0}) ^ ((n + 1 : ℕ) : Ordinal.{0}) = p * ω := by
        dsimp only [p]
        rw [Nat.cast_succ, Ordinal.opow_add_one]
      have hex : ∃ x : Ordinal.{0}, OmegaOne.toOrd α < x ∧ x < OmegaOne.toOrd a ∧
          0 < x ∧ ∃ t : Ordinal.{0}, x = p * t := by
        by_cases hlim : IsSuccLimit q
        · have hsup : ∃ q' < q,
              OmegaOne.toOrd α < (ω : Ordinal.{0}) ^ ((n + 1 : ℕ) : Ordinal.{0}) * q' := by
            by_contra hle
            push Not at hle
            have hle' :
                (ω : Ordinal.{0}) ^ ((n + 1 : ℕ) : Ordinal.{0}) * q ≤ OmegaOne.toOrd α := by
              rw [← hlim.sSup_Iio, Ordinal.mul_sSup]
              refine csSup_le ?_ ?_
              · exact ⟨_, ⟨0, hq_pos, rfl⟩⟩
              · rintro _ ⟨q', hq', rfl⟩
                exact hle q' hq'
            exact not_lt_of_ge (hq.symm ▸ hle') hα_lt
          obtain ⟨q', hq'q, hαq'⟩ := hsup
          let q'' := max q' 1
          have hq''_lt : q'' < q := max_lt hq'q (by
            have := hlim.succ_lt hq_pos
            simpa [Order.succ_eq_add_one] using this)
          refine ⟨(ω : Ordinal.{0}) ^ ((n + 1 : ℕ) : Ordinal.{0}) * q'', ?_, ?_, ?_, ?_⟩
          · exact lt_of_lt_of_le hαq' (mul_le_mul_right (le_max_left _ _) _)
          · rw [hq]
            exact (mul_lt_mul_iff_right₀ (Ordinal.opow_pos _ Ordinal.omega0_pos)).2 hq''_lt
          · exact mul_pos (Ordinal.opow_pos _ Ordinal.omega0_pos)
              (lt_of_lt_of_le zero_lt_one (le_max_right _ _))
          · exact ⟨ω * q'', by rw [hp1_eq, mul_assoc]⟩
        · have hnotpre : ¬ IsSuccPrelimit q := fun hpre ↦
            hlim ((isSuccLimit_iff q).2 ⟨not_isMin_iff.2 ⟨0, hq_pos⟩, hpre⟩)
          rw [isSuccPrelimit_iff_succ_lt] at hnotpre
          push Not at hnotpre
          obtain ⟨q₀, hq₀_lt, hq₀_ge⟩ := hnotpre
          have hq₀ : q = Order.succ q₀ := le_antisymm hq₀_ge (Order.succ_le_of_lt hq₀_lt)
          have hsup : ∃ m : ℕ, OmegaOne.toOrd α <
              (ω : Ordinal.{0}) ^ ((n + 1 : ℕ) : Ordinal.{0}) * q₀ +
                p * ((m + 1 : ℕ) : Ordinal.{0}) := by
            by_contra hle
            push Not at hle
            have hle_sum :
                (ω : Ordinal.{0}) ^ ((n + 1 : ℕ) : Ordinal.{0}) * q ≤ OmegaOne.toOrd α := by
              rw [hq₀, Ordinal.mul_succ, hp1_eq]
              have hω : ω = ⨆ m : ℕ, ((m + 1 : ℕ) : Ordinal.{0}) := by
                have hbdd : BddAbove (range fun m : ℕ ↦ ((m + 1 : ℕ) : Ordinal.{0})) :=
                  ⟨ω, by rintro _ ⟨m, rfl⟩; exact le_of_lt (Ordinal.natCast_lt_omega0 (m + 1))⟩
                refine le_antisymm ?_
                  (ciSup_le fun m ↦ le_of_lt (Ordinal.natCast_lt_omega0 (m + 1)))
                rw [Ordinal.omega0_le]
                intro k
                exact le_trans (Nat.cast_le.2 (Nat.le_succ k)) (le_ciSup hbdd k)
              have hmul : p * ω = ⨆ m : ℕ, p * ((m + 1 : ℕ) : Ordinal.{0}) := by
                rw [hω]
                exact Ordinal.mul_iSup p _
              have hadd : p * ω * q₀ + p * ω =
                  ⨆ m : ℕ, (p * ω * q₀ + p * ((m + 1 : ℕ) : Ordinal.{0})) := by
                rw [hmul, Ordinal.add_iSup]
              rw [hadd]
              exact ciSup_le fun m ↦ by simpa [hp1_eq, p] using hle m
            exact not_lt_of_ge (hq.symm ▸ hle_sum) hα_lt
          obtain ⟨m, hm⟩ := hsup
          refine ⟨(ω : Ordinal.{0}) ^ ((n + 1 : ℕ) : Ordinal.{0}) * q₀ +
              p * ((m + 1 : ℕ) : Ordinal.{0}), hm, ?_, ?_, ?_⟩
          · rw [hq, hq₀, Ordinal.mul_succ, hp1_eq]
            exact add_lt_add_right
              ((mul_lt_mul_iff_right₀ hp_pos).2 (Ordinal.natCast_lt_omega0 (m + 1))) _
          · have hm_pos : (0 : Ordinal.{0}) < ((m + 1 : ℕ) : Ordinal.{0}) := by
              rw [Nat.cast_succ]
              exact lt_of_le_of_lt zero_le (lt_add_of_pos_right _ zero_lt_one)
            exact lt_of_le_of_lt zero_le
              (lt_add_of_pos_right _ (mul_pos hp_pos hm_pos))
          · exact ⟨ω * q₀ + ((m + 1 : ℕ) : Ordinal.{0}), by rw [hp1_eq, mul_assoc, mul_add]⟩
      obtain ⟨x, hαx, hxa, hxpos, t, hxt⟩ := hex
      let b : OmegaOne := OmegaOne.mk ⟨x, hxa.trans (OmegaOne.toOrd_lt_omega_one a)⟩
      have hαb : α < b := OmegaOne.toOrd_lt_toOrd.1 (by simpa [b] using hαx)
      have hba : b < a := OmegaOne.toOrd_lt_toOrd.1 (by simpa [b] using hxa)
      have hb_ne_bot : b ≠ ⊥ := by
        intro hbot
        have : x = 0 := by
          have := congrArg OmegaOne.toOrd hbot
          simpa [b] using this
        exact (ne_of_gt hxpos) this
      refine ⟨b, ⟨hIoo ⟨hαb, hba.trans haγ⟩, ?_⟩, ne_of_lt hba⟩
      exact (ih b).2 ⟨Or.inr hb_ne_bot, t, by simpa [b] using hxt⟩

/-- The space does not have finitely many homeomorphism orbits: the points `ord (ω ^ n)` lie in
pairwise distinct orbits by Cantor–Bendixson rank. -/
theorem not_finitelyManyOrbitsSpace : ¬ FinitelyManyOrbitsSpace OmegaOneDoubledLimits := by
  intro h
  have : Finite (Quotient (homeoOrbitSetoid OmegaOneDoubledLimits)) := h.out
  let seq : ℕ → Quotient (homeoOrbitSetoid OmegaOneDoubledLimits) := fun n ↦
    Quotient.mk (homeoOrbitSetoid OmegaOneDoubledLimits)
      (ord (OmegaOne.mk ⟨(ω : Ordinal.{0}) ^ (n : Ordinal.{0}), omega_pow_lt_omega1 n⟩))
  have hinj : Function.Injective seq := by
    intro m n hmn
    obtain ⟨e, he⟩ := Quotient.exact hmn
    have hmem : ∀ k : ℕ,
        ord (OmegaOne.mk ⟨(ω : Ordinal.{0}) ^ (k : Ordinal.{0}), omega_pow_lt_omega1 k⟩) ∈
          cbIter k (univ : Set OmegaOneDoubledLimits) := by
      intro k
      rw [ord_mem_cbIter_iff, mem_cbIter_omegaOne_iff]
      refine ⟨Or.inr (fun hbot ↦ ?_), 1, by simp⟩
      have h0 : (ω : Ordinal.{0}) ^ (k : Ordinal.{0}) = 0 := by
        have := congrArg OmegaOne.toOrd hbot
        simp at this
      exact (ne_of_gt (Ordinal.opow_pos _ Ordinal.omega0_pos)) h0
    have hnotmem : ∀ k j : ℕ, k < j →
        ord (OmegaOne.mk ⟨(ω : Ordinal.{0}) ^ (k : Ordinal.{0}), omega_pow_lt_omega1 k⟩) ∉
          cbIter j (univ : Set OmegaOneDoubledLimits) := by
      intro k j hkj hmem'
      rw [ord_mem_cbIter_iff, mem_cbIter_omegaOne_iff] at hmem'
      obtain ⟨-, q, hq⟩ := hmem'
      simp only [OmegaOne.toOrd_mk] at hq
      have hq_pos : 0 < q := by
        rw [pos_iff_ne_zero]
        intro hq0
        rw [hq0, mul_zero] at hq
        exact (ne_of_gt (Ordinal.opow_pos _ Ordinal.omega0_pos)) hq
      have hle : (ω : Ordinal.{0}) ^ (j : Ordinal.{0}) ≤
          (ω : Ordinal.{0}) ^ (k : Ordinal.{0}) := by
        rw [hq]
        exact Ordinal.le_mul_left _ hq_pos
      have hlt : (ω : Ordinal.{0}) ^ (k : Ordinal.{0}) <
          (ω : Ordinal.{0}) ^ (j : Ordinal.{0}) := by
        have hstep : ∀ d : ℕ, (ω : Ordinal.{0}) ^ (d : Ordinal.{0}) <
            (ω : Ordinal.{0}) ^ ((d + 1 : ℕ) : Ordinal.{0}) := fun d ↦ by
          rw [Nat.cast_succ, Ordinal.opow_add_one]
          have := (mul_lt_mul_iff_right₀ (Ordinal.opow_pos (d : Ordinal.{0}) Ordinal.omega0_pos)).2
            Ordinal.one_lt_omega0
          simpa only [mul_one] using this
        exact strictMono_nat_of_lt_succ hstep hkj
      exact not_lt_of_ge hle hlt
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have h1 := (homeomorph_mem_cbIter_univ e n _).2 (he ▸ hmem n)
      exact hnotmem m n hlt h1
    · have h1 := (homeomorph_mem_cbIter_univ e m _).1 (hmem m)
      rw [he] at h1
      exact hnotmem n m hgt h1
  have : Finite ℕ := Finite.of_injective seq hinj
  exact not_finite ℕ

end OmegaOneDoubledLimits

end TopologyByExample

end

end _Consolidated_014

-- Source: TopologyByExample.Spaces.RudinTree
section _Consolidated_015

/-!
# Rudin's cyclic monotonically normal space

M. E. Rudin, *A cyclic monotonically normal space which is not `K₀`*, Proc. Amer. Math. Soc. 119
(1993), 303-307, built a monotonically normal space on the full ternary tree of height `ω + 1`
in which every monotone neighbourhood operator has a cycle of three points, and which is not a
`K₀`-space. This file formalizes a presentation of her example and proves these three facts.
No novelty is claimed.

## The space

A point of `RudinTree` is a pair of a branch `y : ℕ → Fin 3` and a height in `ℕ∞`. The points of
height `⊤` are the branches of the ternary tree. A point `(w, m)` of finite height stands for the
node `w ↾ m` of the tree. Two such points with the same restriction are different points of the
space, but no neighbourhood below distinguishes them. So the space is Rudin's space with every
node replaced by a discrete set of copies. This avoids finite sequences altogether and changes
nothing in the argument.

The points of finite height are isolated. The basic neighbourhood `nbhd n y` of a branch `y`
consists of `y`, the nodes of `y` of height greater than `n`, and, for every `k > n`, everything
passing through the node `(y ↾ k) ⌢ (y k - 1)`. So at each level above `n` exactly one of the two
siblings of the branch is included together with its cone, and the choice of sibling rotates
with the value of the branch. Rudin includes the sibling `y k + 1` instead; the mirror image is
used here because it matches the direction of the cycles in the definition of acyclic monotone
normality.

## Main results

* `RudinTree.instMonotonicallyNormalSpace`: the operator sending a branch `y` and an open set `U`
  to the union of the basic neighbourhoods of `y` inside `U` witnesses monotone normality. If `y`
  and `y'` first differ at level `k` and `y k = y' k + 1`, then `y'` lies in `nbhd n y` for all
  `n < k`, while for `n ≥ k` the set `nbhd n y` misses every basic neighbourhood of `y'`.
* `RudinTree.not_acyclicallyMonotonicallyNormal`: let `G` be a monotone neighbourhood
  operator, and choose `f y` with `nbhd (f y) y ⊆ G y (nbhd 0 y)`. A diagonal argument
  (`RudinTree.exists_node_of_levels`) gives a node `w ↾ m` and branches `y₀`, `y₁`, `y₂` through
  its three children with `f (yᵢ) < m`. Then `yᵢ₊₁ ∉ nbhd 0 yᵢ`, so by monotonicity the node lies
  in `G yᵢ {yᵢ₊₁}ᶜ` for all three `i`. This is a cycle of length three.
* `RudinTree.not_kZeroSpace`: let `F` be the closed set of branches and let `κ` be an operator
  for `F`. Write `U y n` for the trace on `F` of `nbhd n y`; then `κ (U y n)` contains
  `nbhd (G y n) y` for some level `G y n`. A category argument on the ternary tree
  (`RudinTree.exists_dense_node`), applied twice, gives a node `w ↾ m` and finitely many branches
  `yᵢ` (through the three children of `w ↾ m`) and `z k` (through the siblings
  `(w ↾ k) ⌢ (w k + 1)`, `n < k < m`) such that the isolated point `⟨w, m⟩` lies in `κ` of each
  of the traces `U yᵢ n` and `U (z k) 0`. As `κ` preserves finite intersections, it lies in `κ`
  of their intersection, which is empty; this contradicts `κ ∅ = ∅`. The argument was written
  for this presentation and has not been compared with the one in Rudin's paper.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function

namespace TopologyByExample

/-- The underlying set of Rudin's cyclic monotonically normal space. A point of height `⊤` is a
branch of the full ternary tree. A point `⟨w, m⟩` of finite height `m` represents the node
`w ↾ m`. -/
@[ext]
structure RudinTree : Type where
  /-- A branch through the point. Only the values below the height matter. -/
  branch : ℕ → Fin 3
  /-- The height of the point: `⊤` for a branch, finite for a node. -/
  height : ℕ∞

namespace RudinTree

/-- No element of `Fin 3` is its own successor. -/
lemma fin_three_ne_add_one (a : Fin 3) : a ≠ a + 1 := by decide +revert

/-- No element of `Fin 3` is its own second successor. -/
lemma fin_three_ne_add_two (a : Fin 3) : a ≠ a + 1 + 1 := by decide +revert

/-- Of two distinct elements of `Fin 3` one is the successor of the other. -/
lemma fin_three_eq_add_one_or (a b : Fin 3) (h : a ≠ b) : a = b + 1 ∨ b = a + 1 := by
  decide +revert

/-- The basic neighbourhood of the branch `y` at level `n`. It consists of the points on `y` of
height greater than `n`, and of the points of height greater than `k` which leave `y` at some
level `k > n` through the sibling `y k - 1`. -/
def nbhd (n : ℕ) (y : ℕ → Fin 3) : Set RudinTree :=
  {p | ((n : ℕ∞) < p.height ∧ ∀ i : ℕ, (i : ℕ∞) < p.height → p.branch i = y i) ∨
    ∃ k : ℕ, n < k ∧ (k : ℕ∞) < p.height ∧ (∀ i < k, p.branch i = y i) ∧
      y k = p.branch k + 1}

/-- A branch lies in each of its basic neighbourhoods. -/
lemma top_mem_nbhd (n : ℕ) (y : ℕ → Fin 3) : (⟨y, ⊤⟩ : RudinTree) ∈ nbhd n y :=
  Or.inl ⟨ENat.natCast_lt_top n, fun _ _ => rfl⟩

/-- The basic neighbourhoods of a branch decrease with the level. -/
lemma nbhd_anti {n n' : ℕ} (h : n ≤ n') (y : ℕ → Fin 3) : nbhd n' y ⊆ nbhd n y := by
  rintro p (⟨hn, hp⟩ | ⟨k, hk, hkp, hp, hs⟩)
  · exact Or.inl ⟨lt_of_le_of_lt (Nat.cast_le.2 h) hn, hp⟩
  · exact Or.inr ⟨k, lt_of_le_of_lt h hk, hkp, hp, hs⟩

/-- Every point of `nbhd n y` has height greater than `n` and agrees with `y` up to level `n`
inclusive. -/
lemma lt_height_and_eq_of_mem_nbhd {n : ℕ} {y : ℕ → Fin 3} {p : RudinTree}
    (hp : p ∈ nbhd n y) : (n : ℕ∞) < p.height ∧ ∀ i ≤ n, p.branch i = y i := by
  rcases hp with ⟨hn, hp⟩ | ⟨k, hk, hkp, hp, -⟩
  · exact ⟨hn, fun i hi => hp i (lt_of_le_of_lt (Nat.cast_le.2 hi) hn)⟩
  · exact ⟨lt_trans (Nat.cast_lt.2 hk) hkp, fun i hi => hp i (lt_of_le_of_lt hi hk)⟩

/-- Rudin's topology: a set is open if it contains a basic neighbourhood of each of its
branches. The points of finite height are isolated. -/
instance : TopologicalSpace RudinTree where
  IsOpen U := ∀ y : ℕ → Fin 3, (⟨y, ⊤⟩ : RudinTree) ∈ U → ∃ n, nbhd n y ⊆ U
  isOpen_univ := fun _ _ => ⟨0, subset_univ _⟩
  isOpen_inter := by
    intro U V hU hV y hy
    obtain ⟨n, hn⟩ := hU y hy.1
    obtain ⟨m, hm⟩ := hV y hy.2
    exact ⟨max n m, subset_inter ((nbhd_anti (le_max_left n m) y).trans hn)
      ((nbhd_anti (le_max_right n m) y).trans hm)⟩
  isOpen_sUnion := by
    intro S hS y hy
    obtain ⟨U, hUS, hyU⟩ := hy
    obtain ⟨n, hn⟩ := hS U hUS y hyU
    exact ⟨n, hn.trans (subset_sUnion_of_mem hUS)⟩

/-- The definition of the open sets of `RudinTree`. -/
lemma isOpen_iff {U : Set RudinTree} :
    IsOpen U ↔ ∀ y : ℕ → Fin 3, (⟨y, ⊤⟩ : RudinTree) ∈ U → ∃ n, nbhd n y ⊆ U := Iff.rfl

/-- The basic neighbourhoods are open. -/
lemma isOpen_nbhd (n : ℕ) (y : ℕ → Fin 3) : IsOpen (nbhd n y) := by
  rw [isOpen_iff]
  rintro y' (⟨-, hy'⟩ | ⟨k, hk, -, hy', hs⟩)
  · have hyy' : y' = y := funext fun i => hy' i (ENat.natCast_lt_top i)
    exact ⟨n, hyy' ▸ Subset.rfl⟩
  · refine ⟨k, fun p hp => ?_⟩
    obtain ⟨hkp, hpk⟩ := lt_height_and_eq_of_mem_nbhd hp
    have hs' : y k = y' k + 1 := hs
    exact Or.inr ⟨k, hk, hkp, fun i hi => (hpk i hi.le).trans (hy' i hi),
      by rw [hpk k le_rfl]; exact hs'⟩

/-- Rudin's space is `T₁`. -/
instance instT1Space : T1Space RudinTree := by
  refine ⟨fun p => isOpen_compl_iff.1 ?_⟩
  rw [isOpen_iff]
  intro y hy
  by_cases hb : p.branch = y
  · have hne : p.height ≠ ⊤ := fun h => hy (RudinTree.ext hb.symm h.symm)
    obtain ⟨m, hm⟩ := ENat.ne_top_iff_exists.1 hne
    refine ⟨m, fun q hq hqp => ?_⟩
    have hlt : (m : ℕ∞) < q.height := (lt_height_and_eq_of_mem_nbhd hq).1
    rw [mem_singleton_iff.1 hqp, ← hm] at hlt
    exact lt_irrefl _ hlt
  · obtain ⟨k, hk⟩ := Function.ne_iff.1 hb
    refine ⟨k, fun q hq hqp => ?_⟩
    have heq : q.branch k = y k := (lt_height_and_eq_of_mem_nbhd hq).2 k le_rfl
    rw [mem_singleton_iff.1 hqp] at heq
    exact hk heq

/-- If the branches `y` and `y'` agree below level `k` and `y k = y' k + 1`, then any two basic
neighbourhoods `nbhd n y` and `nbhd n' y'` which meet have `y' ∈ nbhd n y`. -/
lemma top_mem_nbhd_of_mem_of_mem {y y' : ℕ → Fin 3} {k n n' : ℕ} {q : RudinTree}
    (hagree : ∀ i < k, y i = y' i) (hk : y k = y' k + 1)
    (hq : q ∈ nbhd n y) (hq' : q ∈ nbhd n' y') : (⟨y', ⊤⟩ : RudinTree) ∈ nbhd n y := by
  by_cases hnk : n < k
  · exact Or.inr ⟨k, hnk, ENat.natCast_lt_top k, fun i hi => (hagree i hi).symm, hk⟩
  · exfalso
    have hkn : k ≤ n := not_lt.1 hnk
    obtain ⟨hnq, hqy⟩ := lt_height_and_eq_of_mem_nbhd hq
    have hkq : (k : ℕ∞) < q.height := lt_of_le_of_lt (Nat.cast_le.2 hkn) hnq
    have hqk : q.branch k = y k := hqy k hkn
    rcases hq' with ⟨-, hb⟩ | ⟨j, -, hjq, hb, hs⟩
    · have h1 : q.branch k = y' k := hb k hkq
      rw [hqk, hk] at h1
      exact fin_three_ne_add_one _ h1.symm
    · rcases lt_trichotomy j k with hjk | rfl | hjk
      · have h1 : q.branch j = y' j := (hqy j (hjk.le.trans hkn)).trans (hagree j hjk)
        rw [h1] at hs
        exact fin_three_ne_add_one _ hs
      · rw [hqk, hk] at hs
        exact fin_three_ne_add_two _ hs
      · have h1 : q.branch k = y' k := hb k hjk
        rw [hqk, hk] at h1
        exact fin_three_ne_add_one _ h1.symm

/-- If basic neighbourhoods of two branches meet, then one of the branches lies in the given
neighbourhood of the other. -/
lemma top_mem_nbhd_or_of_mem_of_mem {y y' : ℕ → Fin 3} {n n' : ℕ} {q : RudinTree}
    (hq : q ∈ nbhd n y) (hq' : q ∈ nbhd n' y') :
    (⟨y, ⊤⟩ : RudinTree) ∈ nbhd n' y' ∨ (⟨y', ⊤⟩ : RudinTree) ∈ nbhd n y := by
  by_cases h : y = y'
  · subst h
    exact Or.inl (top_mem_nbhd n' y)
  · have hex : ∃ k, y k ≠ y' k := Function.ne_iff.1 h
    classical
    have hmin : ∀ i < Nat.find hex, y i = y' i := fun i hi =>
      not_not.1 (Nat.find_min hex hi)
    rcases fin_three_eq_add_one_or _ _ (Nat.find_spec hex) with h1 | h1
    · exact Or.inr (top_mem_nbhd_of_mem_of_mem hmin h1 hq hq')
    · exact Or.inl (top_mem_nbhd_of_mem_of_mem (fun i hi => (hmin i hi).symm) h1 hq' hq)

/-- The monotone normality operator of Rudin's space. For a branch it is the union of the basic
neighbourhoods of the branch contained in `U`. For a point of finite height it is the
singleton. -/
def mnOp (p : RudinTree) (U : Set RudinTree) : Set RudinTree :=
  {q | (p.height = ⊤ ∧ ∃ n, nbhd n p.branch ⊆ U ∧ q ∈ nbhd n p.branch) ∨
    (p.height ≠ ⊤ ∧ q = p)}

/-- The operator `mnOp` stays inside the given set. -/
lemma mnOp_subset {p : RudinTree} {U : Set RudinTree} (hp : p ∈ U) : mnOp p U ⊆ U := by
  rintro q (⟨-, n, hn, hq⟩ | ⟨-, hqp⟩)
  · exact hn hq
  · exact hqp ▸ hp

/-- The values of `mnOp` are open. -/
lemma isOpen_mnOp (p : RudinTree) (U : Set RudinTree) : IsOpen (mnOp p U) := by
  rw [isOpen_iff]
  rintro y (⟨hp, n, hn, hy⟩ | ⟨hp, hy⟩)
  · obtain ⟨n', hn'⟩ := isOpen_iff.1 (isOpen_nbhd n p.branch) y hy
    exact ⟨n', fun q hq => Or.inl ⟨hp, n, hn, hn' hq⟩⟩
  · exact absurd (congrArg height hy).symm hp

/-- A point of an open set lies in the value of `mnOp` there. -/
lemma mem_mnOp {p : RudinTree} {U : Set RudinTree} (hU : IsOpen U) (hp : p ∈ U) :
    p ∈ mnOp p U := by
  obtain ⟨y, h⟩ := p
  by_cases hh : h = ⊤
  · subst hh
    obtain ⟨n, hn⟩ := isOpen_iff.1 hU y hp
    exact Or.inl ⟨rfl, n, hn, top_mem_nbhd n y⟩
  · exact Or.inr ⟨hh, rfl⟩

/-- Rudin's space is monotonically normal. -/
instance instMonotonicallyNormalSpace : MonotonicallyNormalSpace RudinTree := by
  refine { operator := ⟨mnOp, fun p U hU hp => ⟨isOpen_mnOp p U, mem_mnOp hU hp⟩, ?_⟩ }
  rintro p U hU hp p' V hV hp' ⟨q, hq, hq'⟩
  rcases hq with ⟨hpt, n, hn, hqn⟩ | ⟨-, hqp⟩
  · rcases hq' with ⟨hpt', n', hn', hqn'⟩ | ⟨-, hqp'⟩
    · obtain ⟨y, h⟩ := p
      obtain ⟨y', h'⟩ := p'
      have hh : h = ⊤ := hpt
      have hh' : h' = ⊤ := hpt'
      subst hh hh'
      rcases top_mem_nbhd_or_of_mem_of_mem hqn hqn' with hmem | hmem
      · exact Or.inl (hn' hmem)
      · exact Or.inr (hn hmem)
    · exact Or.inr (hqp' ▸ hn hqn)
  · exact Or.inl (hqp ▸ mnOp_subset hp' hq')

/-- The diagonal step. For every assignment `f` of levels to branches there are a node `w ↾ m`
and branches through each of its three children whose levels are below `m`. -/
lemma exists_node_of_levels (f : (ℕ → Fin 3) → ℕ) :
    ∃ (w : ℕ → Fin 3) (m : ℕ), ∀ i : Fin 3, ∃ y : ℕ → Fin 3,
      (∀ j < m, y j = w j) ∧ y m = i ∧ f y < m := by
  by_contra hcon
  push Not at hcon
  choose c hc using hcon
  let W : ℕ → ℕ → Fin 3 := fun m =>
    Nat.rec (fun _ => 0) (fun m w => Function.update w m (c w m)) m
  have hW : ∀ m, W (m + 1) = Function.update (W m) m (c (W m) m) := fun _ => rfl
  have hstab : ∀ m m', m ≤ m' → ∀ j < m, W m' j = W m j := by
    intro m m' hmm'
    induction m', hmm' using Nat.le_induction with
    | base => exact fun j _ => rfl
    | succ m' hm' ih =>
      intro j hj
      rw [hW, Function.update_of_ne (by omega), ih j hj]
  let y : ℕ → Fin 3 := fun j => W (j + 1) j
  have hy : ∀ m, ∀ j < m, y j = W m j := fun m j hj =>
    (hstab (j + 1) m hj j (Nat.lt_succ_self j)).symm
  have hym : ∀ m, y m = c (W m) m := fun m => by
    change W (m + 1) m = c (W m) m
    rw [hW, Function.update_self]
  have hle : f y + 1 ≤ f y := hc (W (f y + 1)) (f y + 1) y (hy _) (hym _)
  omega

/-- If `y` and `y'` pass through the same node of height `m` and `y' m = y m + 1`, then `y'` is
not in the largest basic neighbourhood of `y`. -/
lemma top_notMem_nbhd_zero {w y y' : ℕ → Fin 3} {m : ℕ} (hy : ∀ j < m, y j = w j)
    (hy' : ∀ j < m, y' j = w j) (hm : y' m = y m + 1) :
    (⟨y', ⊤⟩ : RudinTree) ∉ nbhd 0 y := by
  rintro (⟨-, hb⟩ | ⟨k, -, -, hb, hs⟩)
  · have h1 : y' m = y m := hb m (ENat.natCast_lt_top m)
    rw [hm] at h1
    exact fin_three_ne_add_one _ h1.symm
  · have hs' : y k = y' k + 1 := hs
    rcases lt_trichotomy k m with hkm | rfl | hkm
    · rw [hy k hkm, hy' k hkm] at hs'
      exact fin_three_ne_add_one _ hs'
    · rw [hm] at hs'
      exact fin_three_ne_add_two _ hs'
    · have h1 : y' m = y m := hb m hkm
      rw [hm] at h1
      exact fin_three_ne_add_one _ h1.symm

/-- Rudin's space is not acyclically monotonically normal: every monotone neighbourhood operator
on it has a cycle of three branches. -/
theorem not_acyclicallyMonotonicallyNormal :
    ¬ AcyclicallyMonotonicallyNormal RudinTree := by
  rintro ⟨-, G, hG, hmono, -, hcyc⟩
  have hf : ∀ y : ℕ → Fin 3, ∃ n, nbhd n y ⊆ G ⟨y, ⊤⟩ (nbhd 0 y) := fun y =>
    isOpen_iff.1 (hG ⟨y, ⊤⟩ (nbhd 0 y) (isOpen_nbhd 0 y) (top_mem_nbhd 0 y)).1 y
      (hG ⟨y, ⊤⟩ (nbhd 0 y) (isOpen_nbhd 0 y) (top_mem_nbhd 0 y)).2.1
  choose f hf using hf
  obtain ⟨w, m, hw⟩ := exists_node_of_levels f
  choose ys hys hysm hfys using hw
  let x : Fin (1 + 2) → RudinTree := fun i => ⟨ys i, ⊤⟩
  have hinj : Injective x := by
    intro i j hij
    have hij' : ys i = ys j := congrArg branch hij
    rw [← hysm i, ← hysm j, hij']
  have hempty := hcyc 1 x hinj
  have hmem : (⟨w, m⟩ : RudinTree) ∈ ⋂ i : Fin (1 + 2),
      G (x i) {x ⟨(i.val + 1) % (1 + 2), Nat.mod_lt _ (Nat.succ_pos _)⟩}ᶜ := by
    refine mem_iInter.2 fun i => ?_
    have hi : (⟨(i.val + 1) % (1 + 2), Nat.mod_lt _ (Nat.succ_pos _)⟩ : Fin (1 + 2)) = i + 1 :=
      rfl
    rw [hi]
    refine hmono (x i) (nbhd 0 (ys i)) _ (isOpen_nbhd 0 _) isOpen_compl_singleton
      (top_mem_nbhd 0 _) ?_ (hf (ys i) ?_)
    · intro q hq hqx
      have hqx' : q = ⟨ys (i + 1), ⊤⟩ := hqx
      subst hqx'
      exact top_notMem_nbhd_zero (hys i) (hys (i + 1)) (by rw [hysm, hysm]) hq
    · exact Or.inl ⟨Nat.cast_lt.2 (hfys i), fun j hj => (hys i j (Nat.cast_lt.1 hj)).symm⟩
  rw [hempty] at hmem
  exact hmem


/-- Every element of `Fin 3` is its own third successor. -/
lemma fin_three_eq_add_three (a : Fin 3) : a = a + 1 + 1 + 1 := by decide +revert

/-- The category step. For every assignment `f` of levels to branches and every node `w ↾ m`
there are a bound `j` and a node `w' ↾ m'` extending `w ↾ m` such that every node `w'' ↾ m''`
with `w''` through `w' ↾ m'` has a branch `y` through it with `f y ≤ j`. -/
lemma exists_dense_node (f : (ℕ → Fin 3) → ℕ) (w : ℕ → Fin 3) (m : ℕ) :
    ∃ (j : ℕ) (w' : ℕ → Fin 3) (m' : ℕ), m ≤ m' ∧ (∀ i < m, w' i = w i) ∧
      ∀ (w'' : ℕ → Fin 3) (m'' : ℕ), (∀ i < m', w'' i = w' i) →
        ∃ y : ℕ → Fin 3, (∀ i < m'', y i = w'' i) ∧ f y ≤ j := by
  by_contra hcon
  push Not at hcon
  choose! c d hc using hcon
  let S : ℕ → (ℕ → Fin 3) × ℕ := fun k =>
    Nat.rec (w, m) (fun j s => (c j s.1 s.2, max (d j s.1 s.2) (s.2 + 1))) k
  have hS : ∀ j, S (j + 1) =
      (c j (S j).1 (S j).2, max (d j (S j).1 (S j).2) ((S j).2 + 1)) := fun _ => rfl
  have hinv : ∀ j, m ≤ (S j).2 ∧ ∀ i < m, (S j).1 i = w i := by
    intro j
    induction j with
    | zero => exact ⟨le_rfl, fun _ _ => rfl⟩
    | succ j ih =>
      rw [hS]
      exact ⟨le_max_of_le_right (Nat.le_succ_of_le ih.1), fun i hi =>
        ((hc j _ _ ih.1 ih.2).1 i (lt_of_lt_of_le hi ih.1)).trans (ih.2 i hi)⟩
  have hmono : StrictMono fun j => (S j).2 := strictMono_nat_of_lt_succ fun j => by
    rw [hS]
    exact lt_of_lt_of_le (Nat.lt_succ_self _) (le_max_right _ _)
  have hstab : ∀ k k', k ≤ k' → ∀ i < (S k).2, (S k').1 i = (S k).1 i := by
    intro k k' hkk'
    induction k', hkk' using Nat.le_induction with
    | base => exact fun _ _ => rfl
    | succ k' hk' ih =>
      intro i hi
      rw [hS]
      exact ((hc k' _ _ (hinv k').1 (hinv k').2).1 i
        (lt_of_lt_of_le hi (hmono.monotone hk'))).trans (ih i hi)
  let y : ℕ → Fin 3 := fun i => (S (i + 1)).1 i
  have hy : ∀ k, ∀ i < (S k).2, y i = (S k).1 i := by
    intro k i hi
    rcases le_total (i + 1) k with h | h
    · exact (hstab (i + 1) k h i (hmono.le_apply (x := i + 1))).symm
    · exact hstab k (i + 1) h i hi
  have hlt : f y < f y := (hc (f y) _ _ (hinv (f y)).1 (hinv (f y)).2).2 y fun i hi =>
    hy (f y + 1) i (lt_of_lt_of_le hi (le_max_left _ _))
  exact lt_irrefl _ hlt

/-- The branches of Rudin's space form a closed set. -/
lemma isClosed_setOf_height_eq_top : IsClosed {p : RudinTree | p.height = ⊤} := by
  refine isOpen_compl_iff.1 (isOpen_iff.2 fun y hy => ?_)
  exact absurd rfl hy

/-- Rudin's space is not a `K₀`-space: the closed set of branches has no extension operator
for open sets which preserves the empty set and finite intersections. -/
theorem not_kZeroSpace : ¬ KZeroSpace RudinTree := by
  intro hK
  obtain ⟨κ, hκ, hκe, hκi⟩ := hK _ isClosed_setOf_height_eq_top
  -- the traces of the basic neighbourhoods on the set of branches
  let U : (ℕ → Fin 3) → ℕ → Set ↥{p : RudinTree | p.height = ⊤} := fun y n =>
    Subtype.val ⁻¹' nbhd n y
  have hU : ∀ y n, IsOpen (U y n) := fun y n =>
    (isOpen_nbhd n y).preimage continuous_subtypeVal
  have hstar : ∀ y n, ∃ j, nbhd j y ⊆ κ (U y n) := by
    intro y n
    refine isOpen_iff.1 (hκ _ (hU y n)).1 y ?_
    have hmem : (⟨⟨y, ⊤⟩, rfl⟩ : ↥{p : RudinTree | p.height = ⊤}) ∈
        Subtype.val ⁻¹' κ (U y n) := by
      rw [(hκ _ (hU y n)).2]
      exact top_mem_nbhd n y
    exact hmem
  choose G hG using hstar
  -- the first node: each of its extensions has a branch `z` with `G z 0 < n`
  obtain ⟨j₀, w₀, m₀, -, -, hP₀⟩ := exists_dense_node (fun z => G z 0) (fun _ => 0) 0
  obtain ⟨n, hn⟩ : ∃ n, n = max m₀ (j₀ + 1) := ⟨_, rfl⟩
  have hm₀n : m₀ ≤ n := hn ▸ le_max_left _ _
  have hj₀n : j₀ < n := hn ▸ lt_of_lt_of_le (Nat.lt_succ_self _) (le_max_right _ _)
  -- the second node: each of its extensions has a branch `y` with `G y n < m`
  obtain ⟨j₁, w₁, m₁, -, hw₁, hP₁⟩ := exists_dense_node (fun y => G y n) w₀ n
  obtain ⟨m, hm⟩ : ∃ m, m = max m₁ (j₁ + 1) := ⟨_, rfl⟩
  have hm₁m : m₁ ≤ m := hm ▸ le_max_left _ _
  have hj₁m : j₁ < m := hm ▸ lt_of_lt_of_le (Nat.lt_succ_self _) (le_max_right _ _)
  -- branches through the three children of `w₁ ↾ m`
  have hys : ∀ i : Fin 3, ∃ y : ℕ → Fin 3, (∀ j < m, y j = w₁ j) ∧ y m = i ∧ G y n < m := by
    intro i
    obtain ⟨y, hy, hfy⟩ := hP₁ (update w₁ m i) (m + 1) fun j hj =>
      update_of_ne (by omega) _ _
    refine ⟨y, fun j hj => ?_, ?_, lt_of_le_of_lt hfy hj₁m⟩
    · rw [hy j (by omega), update_of_ne (by omega)]
    · rw [hy m (by omega), update_self]
  choose ys hysw hysm hysG using hys
  -- branches through the siblings `(w₁ ↾ k) ⌢ (w₁ k + 1)` for `k > n`
  have hz : ∀ k, ∃ z : ℕ → Fin 3, n < k →
      (∀ j < k, z j = w₁ j) ∧ z k = w₁ k + 1 ∧ G z 0 < k := by
    intro k
    by_cases hk : n < k
    · obtain ⟨z, hzk, hfz⟩ := hP₀ (update w₁ k (w₁ k + 1)) (k + 1) fun j hj => by
        rw [update_of_ne (by omega)]
        exact hw₁ j (by omega)
      refine ⟨z, fun _ => ⟨fun j hj => ?_, ?_, by omega⟩⟩
      · rw [hzk j (by omega), update_of_ne (by omega)]
      · rw [hzk k (by omega), update_self]
    · exact ⟨w₁, fun h => absurd h hk⟩
  choose z hz using hz
  -- the isolated point `⟨w₁, m⟩` lies in the value of `κ` at each of these traces
  have hpy : ∀ i, (⟨w₁, (m : ℕ∞)⟩ : RudinTree) ∈ κ (U (ys i) n) := fun i =>
    hG (ys i) n (Or.inl ⟨Nat.cast_lt.2 (hysG i), fun j hj =>
      (hysw i j (Nat.cast_lt.1 hj)).symm⟩)
  have hpz : ∀ k, n < k → k < m → (⟨w₁, (m : ℕ∞)⟩ : RudinTree) ∈ κ (U (z k) 0) :=
    fun k hnk hkm => hG (z k) 0 (Or.inr ⟨k, (hz k hnk).2.2, Nat.cast_lt.2 hkm,
      fun j hj => ((hz k hnk).1 j hj).symm, (hz k hnk).2.1⟩)
  -- hence in the value of `κ` at a finite intersection of them
  have hfin : ∀ l, ∃ V : Set ↥{p : RudinTree | p.height = ⊤}, IsOpen V ∧
      (⟨w₁, (m : ℕ∞)⟩ : RudinTree) ∈ κ V ∧ (∀ q ∈ V, ∀ i, q.val ∈ nbhd n (ys i)) ∧
      ∀ q ∈ V, ∀ k, n < k → k < l → k < m → q.val ∈ nbhd 0 (z k) := by
    intro l
    induction l with
    | zero =>
      refine ⟨U (ys 0) n ∩ U (ys 1) n ∩ U (ys 2) n,
        ((hU _ _).inter (hU _ _)).inter (hU _ _), ?_, ?_, fun _ _ k _ hk => absurd hk (by omega)⟩
      · rw [hκi _ _ ((hU _ _).inter (hU _ _)) (hU _ _), hκi _ _ (hU _ _) (hU _ _)]
        exact ⟨⟨hpy 0, hpy 1⟩, hpy 2⟩
      · intro q hq i
        fin_cases i
        · exact hq.1.1
        · exact hq.1.2
        · exact hq.2
    | succ l ih =>
      obtain ⟨V, hVo, hpV, hVy, hVz⟩ := ih
      by_cases hl : n < l ∧ l < m
      · refine ⟨V ∩ U (z l) 0, hVo.inter (hU _ _), ?_, fun q hq => hVy q hq.1, ?_⟩
        · rw [hκi _ _ hVo (hU _ _)]
          exact ⟨hpV, hpz l hl.1 hl.2⟩
        · intro q hq k hnk hkl hkm
          rcases Nat.lt_succ_iff_lt_or_eq.1 hkl with h | rfl
          · exact hVz q hq.1 k hnk h hkm
          · exact hq.2
      · refine ⟨V, hVo, hpV, hVy, fun q hq k hnk hkl hkm => ?_⟩
        rcases Nat.lt_succ_iff_lt_or_eq.1 hkl with h | rfl
        · exact hVz q hq k hnk h hkm
        · exact absurd ⟨hnk, hkm⟩ hl
  obtain ⟨V, hVo, hpV, hVy, hVz⟩ := hfin m
  -- but that intersection is empty
  have hVe : V = ∅ := by
    refine eq_empty_iff_forall_notMem.2 fun q hq => ?_
    obtain ⟨⟨x, h⟩, hqF⟩ := q
    have hh : h = ⊤ := hqF
    subst hh
    have hxy : ∀ i, (⟨x, ⊤⟩ : RudinTree) ∈ nbhd n (ys i) := hVy _ hq
    have hxz : ∀ k, n < k → k < m → (⟨x, ⊤⟩ : RudinTree) ∈ nbhd 0 (z k) := fun k hnk hkm =>
      hVz _ hq k hnk hkm hkm
    by_cases hxw : ∀ j < m, x j = w₁ j
    · refine top_notMem_nbhd_zero (hysw (x m + 1 + 1)) hxw ?_
        (nbhd_anti (Nat.zero_le n) _ (hxy (x m + 1 + 1)))
      rw [hysm]
      exact fin_three_eq_add_three _
    · push Not at hxw
      have hex : ∃ k, k < m ∧ x k ≠ w₁ k := hxw
      classical
      have hkm : Nat.find hex < m := (Nat.find_spec hex).1
      have hne : x (Nat.find hex) ≠ w₁ (Nat.find hex) := (Nat.find_spec hex).2
      have hmin : ∀ j < Nat.find hex, x j = w₁ j := fun j hj =>
        not_not.1 fun hjne => Nat.find_min hex hj ⟨hj.trans hkm, hjne⟩
      have hnk : n < Nat.find hex := by
        by_contra hle
        have h1 : x (Nat.find hex) = ys 0 (Nat.find hex) :=
          (lt_height_and_eq_of_mem_nbhd (hxy 0)).2 _ (not_lt.1 hle)
        exact hne (h1.trans (hysw 0 _ hkm))
      rcases fin_three_eq_add_one_or _ _ hne with h1 | h1
      · refine top_notMem_nbhd_zero (fun j hj => hysw 0 j (hj.trans hkm)) hmin ?_
          (nbhd_anti (Nat.zero_le n) _ (hxy 0))
        rw [hysw 0 _ hkm]
        exact h1
      · refine top_notMem_nbhd_zero (hz _ hnk).1 hmin ?_ (hxz _ hnk hkm)
        rw [(hz _ hnk).2.1, h1]
        exact fin_three_eq_add_three _
  rw [hVe, hκe] at hpV
  exact hpV

end RudinTree

end TopologyByExample

end

end _Consolidated_015

-- Source: TopologyByExample.Spaces.SymmetricFan
section _Consolidated_016

/-!
# A symmetrizable fan failing the fourth diagonal selection property

Each row converges to infinitely many intermediate points and these points
converge to the apex. Every open neighbourhood of the apex therefore contains
a tail of each row, although it may omit one point from every row.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter

namespace TopologyByExample.SymmetricFan

/-- The apex, intermediate points and isolated row points. -/
inductive Point
  | apex
  | bridge (i j : ℕ)
  | row (i k : ℕ)


open Point

instance : Countable Point := by
  let f : Point → Option (Bool × ℕ × ℕ)
    | apex => none
    | bridge i j => some (false, i, j)
    | row i k => some (true, i, k)
  have hi : Function.Injective f := by
    intro x y h
    cases x <;> cases y <;> simp_all [f]
  exact hi.countable

instance : Nontrivial Point := ⟨apex, row 0 0, by simp⟩

/-- A link at level $n$ either meets the apex or joins two points in the same row. -/
def Link (n : ℕ) : Point → Point → Prop
  | apex, bridge _ j | bridge _ j, apex => n ≤ j
  | bridge i _, row l k | row l k, bridge i _ => i = l ∧ n ≤ k
  | _, _ => False

/-- The diagonal together with all neighbours linked at this level. -/
def ball (n : ℕ) (x : Point) := {y | x = y ∨ Link n x y}

private theorem mono (x : Point) : Antitone fun n ↦ ball n x := by
  intro n m h y hy
  rcases hy with rfl | hy
  · exact Or.inl rfl
  right
  cases x <;> cases y <;> simp only [Link] at * <;> grind

instance : TopologicalSpace Point where
  IsOpen U := ∀ x ∈ U, ∃ n, ball n x ⊆ U
  isOpen_univ _ _ := ⟨0, subset_univ _⟩
  isOpen_inter _ _ h g x hx := by
    obtain ⟨n, hn⟩ := h x hx.1
    obtain ⟨m, hm⟩ := g x hx.2
    exact ⟨max n m, subset_inter ((mono x (le_max_left _ _)).trans hn)
      ((mono x (le_max_right _ _)).trans hm)⟩
  isOpen_sUnion _ h x hx := by
    obtain ⟨U, hu, hx⟩ := hx
    obtain ⟨n, hn⟩ := h U hu x hx
    exact ⟨n, hn.trans (subset_sUnion_of_mem hu)⟩

/-- These balls are symmetric, decreasing and separate points. -/
theorem symmetrizable : Develop.Symmetrizable Point := by
  refine ⟨ball, fun _ _ ↦ Or.inl rfl, ?_, mono, ?_, fun _ ↦ Iff.rfl⟩
  · intro n x y h
    rcases h with rfl | h
    · exact Or.inl rfl
    right
    cases x <;> cases y <;> exact h
  · intro x y h
    by_contra he
    have hs (n) : Link n x y := (h n).resolve_left he
    let index : Point → ℕ
      | apex => 0
      | bridge _ j | row _ j => j
    specialize hs (max (index x) (index y) + 1)
    cases x <;> cases y <;> simp only [Link, index] at hs <;> omega

private theorem tendsto (i : ℕ) : Tendsto (row i) atTop (𝓝 apex) := by
  rw [tendsto_def]
  intro U hu
  obtain ⟨V, hVU, ho, ha⟩ := mem_nhds_iff.mp hu
  obtain ⟨n, hn⟩ := ho apex ha
  obtain ⟨m, hm⟩ := ho (bridge i n) (hn (Or.inr (le_refl n)))
  exact eventually_atTop.2 ⟨m, fun _ hk ↦ hVU (hm (Or.inr ⟨rfl, hk⟩))⟩

private def avoid (d : ℕ → ℕ) : Set Point := {x | ∀ i, x ≠ row i (d i)}

private theorem open_avoid (d : ℕ → ℕ) : IsOpen (avoid d) := by
  intro x hx
  cases x with
  | apex =>
    refine ⟨0, fun y hy i he ↦ ?_⟩
    subst y
    simp [ball, Link] at hy
  | bridge i j =>
    refine ⟨d i + 1, fun y hy l he ↦ ?_⟩
    subst y
    simp only [ball, mem_ofPred_eq, Link] at hy
    grind
  | row i k =>
    refine ⟨k+1, fun y hy l he ↦ ?_⟩
    subst y
    exact hx l (hy.resolve_right (by simp [Link]))

/-- No set meeting infinitely many rows converges to the apex. -/
theorem not_alphaFour : ¬Alpha.Space .four Point := by
  refine Alpha.not_four_of_fan apex row (fun _ _ _ _ h ↦ by simpa using h)
    tendsto fun d ↦ ?_
  exact ⟨_, (open_avoid d).mem_nhds (show apex ∈ avoid d from fun i ↦ by simp),
    fun n h ↦ h n rfl⟩

end TopologyByExample.SymmetricFan

end

end _Consolidated_016
