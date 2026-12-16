/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BlockTrees
public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Spaces.BlockTrees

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
