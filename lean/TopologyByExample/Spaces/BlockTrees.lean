/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FewMapsLimits
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.CutPoints
public import Mathlib.GroupTheory.FreeGroup.Reduce
public import Mathlib.SetTheory.Cardinal.Free
import all TopologyByExample.Spaces.FewMapsLimits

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
