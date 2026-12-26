/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.Axioms.SetTheoryFoundation
import Mathlib.Topology.ClopenBox
import Mathlib.Topology.Instances.ENat
import TopologyByExample.Axioms.LeafBundle001
import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242
import TopologyByExample.OpenProblems.Resolved.MultiCatLayer036
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.OpenProblems.Resolved.QSetCoding

/-!
# An action of an `ω`-narrow group with a non-dyadic space and countable orbit space

Let `A` be an uncountable Q-set of real numbers. For each `n` the integer parts of `2 ^ n * x`
divide `A` into finitely many classes. Let `C₂` be the group of two elements. The space `X`
consists of the pairs `(p, b)` with `p ≤ ∞` a natural number or infinity and `b : A → C₂`, where
`b` is constant on the classes of `p` if `p` is finite. It is a closed subset of
`ℕ∞ × (A → C₂)`, and the points with finite first coordinate form a countable dense open set.

The group `G` consists of the families of eventually constant sequences `s x` in `C₂`, `x` in `A`,
such that `s x n` depends only on the class of `x` for `n`. It is a subgroup of a power of a
countable discrete group, so it is `ω`-narrow, and it acts on `X` by
`s • (p, b) = (p, fun x ↦ s x p * b x)`. As `A` is a Q-set, the orbits are the fibres of the
projection to `ℕ∞`. So the orbit space is compact and metrizable.

If `X` were a continuous image of a Cantor cube, the preimage of the countable dense open set would
depend on countably many coordinates. So the Cantor set could be mapped onto `X` and onto
`A → C₂`. This is impossible, since the Cantor set has only countably many clopen subsets.

Uncountable Q-sets exist under `MA(ℵ₁)`. So Martin's axiom gives a negative answer to the questions
in Open Problem 10.3.3 of A. Arhangel'skii and M. Tkachenko, *Topological Groups and Related
Structures*.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.QSetAction

open ArhangelskiiTkachenkoGroups2

/-! ### The group -/

/-- The eventually constant sequences with their limits. -/
private def evSub : Subgroup (ℕ∞ → ℤˣ) where
  carrier := {t | ∀ᶠ n : ℕ in atTop, t n = t ⊤}
  one_mem' := Eventually.of_forall fun _ ↦ rfl
  mul_mem' h h' := by
    filter_upwards [h, h'] with n h1 h2
    simp only [Pi.mul_apply, h1, h2]
  inv_mem' h := by
    filter_upwards [h] with n h1
    simp only [Pi.inv_apply, h1]

/-- The discrete group of the eventually constant sequences. -/
private def Ev : Type := evSub

private instance : Group Ev := inferInstanceAs (Group evSub)

private instance : TopologicalSpace Ev := ⊥

private instance : DiscreteTopology Ev := ⟨rfl⟩

private theorem continuous_val (t : Ev) : Continuous t.val := by
  refine continuous_iff_continuousAt.2 fun p ↦ ?_
  by_cases hp : p = ⊤
  · subst hp
    obtain ⟨N, hN⟩ := eventually_atTop.1 t.property
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [Ioi_mem_nhds (ENat.natCast_lt_top N)] with q hq
    induction q using ENat.recTopCoe with
    | top => rfl
    | coe n => exact (hN n (by exact_mod_cast (mem_Ioi.1 hq).le)).symm
  · exact (tendsto_pure_nhds _ _).mono_left (ENat.nhds_eq_pure hp).le

private instance : Countable Ev := by
  let F (N : ℕ) : Set Ev := {t | ∀ n ≥ N, t.val (n : ℕ) = t.val ⊤}
  have h1 : (⋃ N, F N) = univ := eq_univ_of_forall fun t ↦ by
    obtain ⟨N, hN⟩ := eventually_atTop.1 t.property
    exact mem_iUnion.2 ⟨N, hN⟩
  refine countable_univ_iff.1 (h1 ▸ countable_iUnion fun N ↦ ?_)
  let g : Ev → (Fin N → ℤˣ) × ℤˣ := fun t ↦ (fun i ↦ t.val (i.val : ℕ), t.val ⊤)
  refine Set.countable_of_injective_of_countable_image (f := g) ?_ (to_countable _)
  intro t ht u hu h
  have h2 : t.val ⊤ = u.val ⊤ := congrArg Prod.snd h
  refine Subtype.ext (funext fun p ↦ ?_)
  induction p using ENat.recTopCoe with
  | top => exact h2
  | coe n =>
    rcases lt_or_ge n N with hn | hn
    · exact congrFun (congrArg Prod.fst h) ⟨n, hn⟩
    · rw [ht n hn, hu n hn, h2]

variable {A : Set ℝ}

variable (A) in
/-- The families of eventually constant sequences that are constant on the classes. -/
private def G : Subgroup (A → Ev) where
  carrier := {s | ∀ (n : ℕ) (x y : A), code n x = code n y → (s x).val n = (s y).val n}
  one_mem' _ _ _ _ := rfl
  mul_mem' h h' n x y hxy := congrArg₂ (· * ·) (h n x y hxy) (h' n x y hxy)
  inv_mem' h n x y hxy := congrArg (·⁻¹) (h n x y hxy)

private theorem narrow : IsOmegaNarrowGroup (G A) := by
  refine ⟨inferInstance, fun U hU h1 ↦ ?_⟩
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hU
  obtain ⟨S, W, hW, hs⟩ := isOpen_pi_iff.1 hV _ h1
  let q : G A → (S → Ev) := fun s x ↦ s.val x.val
  have : Countable (range q) := (to_countable _).to_subtype
  refine ⟨range fun y : range q ↦ y.property.choose, countable_range _,
    eq_univ_of_forall fun g ↦ ?_⟩
  let y : range q := ⟨q g, mem_range_self g⟩
  have hy : q y.property.choose = q g := y.property.choose_spec
  refine mem_iUnion₂.2 ⟨_, mem_range_self y, y.property.choose⁻¹ * g, hs fun x hx ↦ ?_,
    mul_inv_cancel_left _ _⟩
  have h2 : y.property.choose.val x = g.val x := congrFun hy ⟨x, hx⟩
  have h3 : (y.property.choose⁻¹ * g).val x = 1 := by
    change (y.property.choose.val x)⁻¹ * g.val x = 1
    rw [h2, inv_mul_cancel]
  rw [h3]
  exact (hW x hx).2

/-! ### The space and the action -/

variable (A) in
/-- The space. -/
private def X : Set (ℕ∞ × (A → ℤˣ)) :=
  {p | ∀ (n : ℕ) (x y : A), code n x = code n y → p.1 = n → p.2 x = p.2 y}

private theorem isClosed_X : IsClosed (X A) := by
  simp only [X, ofPred_forall]
  refine isClosed_iInter fun n ↦ isClosed_iInter fun x ↦ isClosed_iInter fun y ↦
    isClosed_iInter fun _ ↦ ?_
  have h1 : {p : ℕ∞ × (A → ℤˣ) | p.1 = n → p.2 x = p.2 y} =
      (Prod.fst ⁻¹' {(n : ℕ∞)})ᶜ ∪
        {p : ℕ∞ × (A → ℤˣ) | p.2 x = p.2 y} := by
    ext p
    exact imp_iff_not_or
  rw [h1]
  exact ((ENat.isOpen_singleton (ENat.natCast_ne_top n)).preimage
    continuous_fst).isClosed_compl.union (isClosed_eq (by fun_prop) (by fun_prop))

/-- The action. -/
private def act (s : G A) (p : X A) : X A :=
  ⟨(p.val.1, fun x ↦ (s.val x).val p.val.1 * p.val.2 x), fun n x y hxy hn ↦ by
    change (s.val x).val p.val.1 * p.val.2 x = (s.val y).val p.val.1 * p.val.2 y
    have h1 : p.val.1 = n := hn
    rw [p.property n x y hxy h1, h1, s.property n x y hxy]⟩

private theorem isGAction_act : IsGAction (act (A := A)) := by
  refine ⟨?_, fun p ↦ ?_, fun g h p ↦ ?_⟩
  · have h1 : Continuous fun z : Ev × ℕ∞ ↦ z.1.val z.2 :=
      continuous_prod_of_discrete_left.2 continuous_val
    refine (Continuous.prodMk (by fun_prop) (continuous_pi fun x ↦ ?_)).subtype_mk _
    have h2 : Continuous fun z : G A × X A ↦ (z.1.val x, z.2.val.1) :=
      ((continuous_apply x).comp (continuous_subtypeVal.comp continuous_fst)).prodMk
        (continuous_fst.comp (continuous_subtypeVal.comp continuous_snd))
    exact (h1.comp h2).mul (by fun_prop)
  · exact Subtype.ext (Prod.ext rfl (funext fun x ↦ one_mul _))
  · exact Subtype.ext (Prod.ext rfl (funext fun x ↦ mul_assoc _ _ _))

/-- The orbit map. -/
private def orb (p : X A) : ℕ∞ := p.val.1

private theorem isQuotientMap_orb : IsQuotientMap (orb (A := A)) := by
  have : CompactSpace (X A) := isCompact_iff_compactSpace.1 isClosed_X.isCompact
  have hc : Continuous (orb (A := A)) := by unfold orb; fun_prop
  exact hc.isClosedMap.isQuotientMap hc fun p ↦ ⟨⟨(p, 1), fun _ _ _ _ _ ↦ rfl⟩, rfl⟩

private theorem orb_eq_iff (hA : IsRealQSet A) (p p' : X A) :
    orb p = orb p' ↔ ∃ s : G A, act s p = p' := by
  classical
  constructor
  · obtain ⟨⟨q, b⟩, hp⟩ := p
    obtain ⟨⟨q', b'⟩, hp'⟩ := p'
    intro h
    obtain rfl : q = q' := h
    have key (u v : ℤˣ) : v * u⁻¹ * u = v := inv_mul_cancel_right v u
    induction q using ENat.recTopCoe with
    | top =>
      obtain ⟨v, hv, hva⟩ := exists_uniformization hA fun x ↦
        if h : x ∈ A then b' ⟨x, h⟩ * (b ⟨x, h⟩)⁻¹ else 1
      let t (x : A) : ℕ∞ → ℤˣ := ENat.recTopCoe (b' x * (b x)⁻¹) fun n ↦ v n x
      refine ⟨⟨fun x ↦ ⟨t x, ?_⟩, fun n x y hxy ↦ hv n x y hxy⟩,
        Subtype.ext (Prod.ext rfl (funext fun x ↦ key _ _))⟩
      filter_upwards [hva x x.property] with n hn
      change v n x = b' x * (b x)⁻¹
      rw [hn, dite_eq_left x.property]
    | coe n =>
      let t (x : A) : ℕ∞ → ℤˣ := fun q ↦ if q = n then b' x * (b x)⁻¹ else 1
      have ht (x : A) : t x n = b' x * (b x)⁻¹ := ite_eq_left rfl
      refine ⟨⟨fun x ↦ ⟨t x, ?_⟩, fun m x y hxy ↦ ?_⟩,
        Subtype.ext (Prod.ext rfl (funext fun x ↦ ?_))⟩
      · filter_upwards [eventually_gt_atTop n] with m hm
        have h1 : (m : ℕ∞) ≠ n := by exact_mod_cast hm.ne'
        exact (ite_eq_right h1).trans (ite_eq_right (ENat.top_ne_natCast n)).symm
      · change t x m = t y m
        by_cases hm : m = n
        · subst hm
          rw [ht, ht]
          have h1 : b x = b y := hp m x y hxy rfl
          have h2 : b' x = b' y := hp' m x y hxy rfl
          rw [h1, h2]
        · have h1 : (m : ℕ∞) ≠ n := by exact_mod_cast hm
          exact (ite_eq_right h1).trans (ite_eq_right h1).symm
      · change t x n * b x = b' x
        rw [ht]
        exact key _ _
  · rintro ⟨s, rfl⟩
    rfl

/-! ### The space is not dyadic -/

private theorem units_ext {u v : ℤˣ} (h : u = 1 ↔ v = 1) : u = v := by
  rcases Int.units_eq_one_or u with rfl | rfl <;> rcases Int.units_eq_one_or v with rfl | rfl <;>
    simp_all

/-- A clopen subset of a Cantor cube depends on finitely many coordinates. -/
private theorem exists_finset {κ : Type} {K : Set (κ → Bool)} (hK : IsClopen K) :
    ∃ F : Finset κ, ∀ z w : κ → Bool, (∀ i ∈ F, z i = w i) → (z ∈ K ↔ w ∈ K) := by
  classical
  have h1 (z : K) : ∃ I : Finset κ, ∀ w : κ → Bool, (∀ i ∈ I, w i = z.val i) → w ∈ K := by
    obtain ⟨I, W, hW, hs⟩ := isOpen_pi_iff.1 hK.isOpen z.val z.property
    exact ⟨I, fun w hw ↦ hs fun i hi ↦ by rw [hw i hi]; exact (hW i hi).2⟩
  choose I hI using h1
  let U (z : K) : Set (κ → Bool) := {w | ∀ i ∈ I z, w i = z.val i}
  have hU (z : K) : IsOpen (U z) := by
    have : U z = ⋂ i ∈ I z, {w | w i = z.val i} := by ext w; simp [U]
    rw [this]
    exact isOpen_biInter_finset fun i _ ↦
      (isOpen_discrete {z.val i}).preimage (continuous_apply (A := fun _ ↦ Bool) i)
  obtain ⟨T, hT⟩ := hK.isClosed.isCompact.elim_finite_subcover U hU
    fun z hz ↦ mem_iUnion.2 ⟨⟨z, hz⟩, fun _ _ ↦ rfl⟩
  have key (z w : κ → Bool) (h : ∀ i ∈ T.biUnion I, z i = w i) (hz : z ∈ K) : w ∈ K := by
    obtain ⟨y, hy, hzy⟩ := mem_iUnion₂.1 (hT hz)
    exact hI y w fun i hi ↦ (h i (Finset.mem_biUnion.2 ⟨y, hy, hi⟩)).symm.trans (hzy i hi)
  exact ⟨T.biUnion I, fun z w h ↦ ⟨key z w h, key w z fun i hi ↦ (h i hi).symm⟩⟩

/-- The points with finite first coordinate are dense. -/
private theorem dense_finite : Dense {p : X A | p.val.1 ≠ ⊤} := by
  classical
  refine dense_iff_inter_open.2 fun U hU ⟨⟨⟨q, b⟩, hp⟩, hpU⟩ ↦ ?_
  by_cases hq : q = ⊤
  swap
  · exact ⟨_, hpU, hq⟩
  subst hq
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hU
  obtain ⟨V₁, V₂, hV₁, hV₂, h1, h2, hs⟩ := isOpen_prod_iff.1 hV _ _ hpU
  obtain ⟨S, W, hW, hWs⟩ := isOpen_pi_iff.1 hV₂ _ h2
  have h3 : ∀ᶠ n : ℕ in atTop, (n : ℕ∞) ∈ V₁ :=
    ENat.tendsto_natCast_nhds_top.eventually (hV₁.mem_nhds h1)
  have h4 : ∀ᶠ n : ℕ in atTop, ∀ x ∈ S, ∀ y ∈ S, x ≠ y → code n y.val ≠ code n x.val := by
    refine (Finset.eventually_all _).2 fun x _ ↦ (Finset.eventually_all _).2 fun y _ ↦ ?_
    by_cases hxy : x = y
    · exact Eventually.of_forall fun _ h ↦ (h hxy).elim
    · filter_upwards [eventually_ne (isClosed_singleton (x := y.val))
        (x := x.val) fun h ↦ hxy (Subtype.ext h)] with n hn _
      exact hn _ rfl
  obtain ⟨n, hn1, hn2⟩ := (h3.and h4).exists
  let c (x : A) : ℤˣ := if h : ∃ y ∈ S, code n y.val = code n x.val then b h.choose else 1
  have hc (x : A) (hx : x ∈ S) : c x = b x := by
    have h : ∃ y ∈ S, code n y.val = code n x.val := ⟨x, hx, rfl⟩
    have h5 : h.choose = x := by
      by_contra hne
      exact hn2 x hx _ h.choose_spec.1 (Ne.symm hne) h.choose_spec.2
    change (if h : ∃ y ∈ S, code n y.val = code n x.val then b h.choose else 1) = _
    rw [dite_eq_left h, h5]
  refine ⟨⟨(n, c), fun m x y hxy hm ↦ ?_⟩, hs ⟨hn1, hWs fun x hx ↦ ?_⟩, ENat.natCast_ne_top n⟩
  · have hm' : (n : ℕ∞) = m := hm
    obtain rfl : n = m := by exact_mod_cast hm'
    simp only [c, hxy]
  · have h5 := (hW x hx).2
    rw [← hc x hx] at h5
    exact h5

private theorem countable_of_dyadic {κ : Type} {f : (κ → Bool) → X A} (hf : Continuous f)
    (hs : Surjective f) : Countable A := by
  classical
  have hf1 : Continuous fun z ↦ (f z).val.1 := by fun_prop
  have hf2 (x : A) : Continuous fun z ↦ (f z).val.2 x := by fun_prop
  have hK (n : ℕ) : IsClopen {z | (f z).val.1 = n} :=
    ⟨isClosed_eq hf1 continuous_const,
      (ENat.isOpen_singleton (ENat.natCast_ne_top n)).preimage hf1⟩
  have hL (x : A) : IsClopen {z | (f z).val.2 x = 1} :=
    (isClopen_discrete {(1 : ℤˣ)}).preimage (hf2 x)
  choose F hF using fun n ↦ exists_finset (hK n)
  choose F' hF' using fun x ↦ exists_finset (hL x)
  -- representatives of the classes
  let I : Type := Σ n : ℕ, Option (Ioo (-(4 : ℤ) ^ n) (4 ^ n))
  let R (i : I) : Finset κ := if h : ∃ x : A, code i.1 x = i.2 then F' h.choose else ∅
  let C : Set κ := (⋃ n, (F n : Set κ)) ∪ ⋃ i, (R i : Set κ)
  have hC : C.Countable := (countable_iUnion fun n ↦ (F n).countable_toSet).union
    (countable_iUnion fun i ↦ (R i).countable_toSet)
  let j (y : C → Bool) (i : κ) : Bool := if h : i ∈ C then y ⟨i, h⟩ else false
  have hj : Continuous j := by
    refine continuous_pi fun i ↦ ?_
    by_cases h : i ∈ C
    · simp only [j, dite_eq_left h]
      exact continuous_apply _
    · simp only [j, dite_eq_right h]
      exact continuous_const
  let r (z : κ → Bool) : κ → Bool := j fun i ↦ z i.val
  have hr : Continuous r := by
    have h : Continuous fun (z : κ → Bool) (i : C) ↦ z i.val :=
      continuous_pi fun i ↦ continuous_apply i.val
    exact hj.comp h
  have hrz (z : κ → Bool) {i : κ} (hi : i ∈ C) : z i = r z i := by
    change z i = if h : i ∈ C then z i else false
    rw [dite_eq_left hi]
  have h1 (z : κ → Bool) (hz : (f z).val.1 ≠ ⊤) : f (r z) = f z := by
    obtain ⟨n, hn⟩ := ENat.ne_top_iff_exists.1 hz
    have h2 : (f (r z)).val.1 = n :=
      (hF n z (r z) fun i hi ↦ hrz z (Or.inl (mem_iUnion.2 ⟨n, hi⟩))).1 hn.symm
    refine Subtype.ext (Prod.ext (h2.trans hn) (funext fun x ↦ ?_))
    have h3 : ∃ y : A, code n y = code n x := ⟨x, rfl⟩
    let i : I := ⟨n, code n x⟩
    have h4 : R i = F' h3.choose := dite_eq_left h3
    have h5 := hF' h3.choose z (r z) fun k hk ↦
      hrz z (Or.inr (mem_iUnion.2 ⟨i, by rw [h4]; exact hk⟩))
    rw [← (f z).property n _ x h3.choose_spec hn.symm,
      ← (f (r z)).property n _ x h3.choose_spec h2]
    exact (units_ext h5).symm
  have h2 (z : κ → Bool) (hz : z ∈ closure {z | (f z).val.1 ≠ ⊤}) : f (r z) = f z :=
    closure_minimal (t := {z | f (r z) = f z}) (fun z hz ↦ h1 z hz)
      (isClosed_eq (hf.comp hr) hf) hz
  have h3 (p : X A) : ∃ y : C → Bool, f (j y) = p := by
    have h4 : closure (f '' {z | (f z).val.1 ≠ ⊤}) = univ := by
      have : f '' {z | (f z).val.1 ≠ ⊤} = {p : X A | p.val.1 ≠ ⊤} :=
        image_preimage_eq {p : X A | p.val.1 ≠ ⊤} hs
      rw [this]
      exact dense_finite.closure_eq
    have h5 : p ∈ f '' closure {z | (f z).val.1 ≠ ⊤} :=
      closure_minimal (image_mono subset_closure)
        (isClosed_closure.isCompact.image hf).isClosed (h4 ▸ mem_univ p)
    obtain ⟨z, hz, rfl⟩ := h5
    exact ⟨fun i ↦ z i.val, h2 z hz⟩
  have := hC.to_subtype
  have : Countable (Clopens (C → Bool)) := Clopens.countable_iff_secondCountable.2 inferInstance
  let g (x : A) : Clopens (C → Bool) := ⟨{y | (f (j y)).val.2 x = 1}, (hL x).preimage hj⟩
  refine Injective.countable (f := g) fun x y hxy ↦ ?_
  by_contra hne
  let b : A → ℤˣ := fun w ↦ if w = x then -1 else 1
  obtain ⟨w, hw⟩ := h3 ⟨(⊤, b), fun n _ _ _ hn ↦ (ENat.top_ne_natCast n hn).elim⟩
  have h6 : w ∈ g y := by
    change (f (j w)).val.2 y = 1
    rw [hw]
    exact ite_eq_right (Ne.symm hne)
  rw [← hxy] at h6
  have h7 : (f (j w)).val.2 x = 1 := h6
  rw [hw] at h7
  have h8 : b x = -1 := ite_eq_left rfl
  exact absurd (h8.symm.trans h7) (by decide)

private theorem not_dyadic (hA : ¬A.Countable) : ¬DyadicSpace (X A) := by
  rintro ⟨-, -, h | ⟨κ, f, hf, hs⟩⟩
  · exact h.false ⟨(⊤, 1), fun _ _ _ _ _ ↦ rfl⟩
  · exact hA (countable_coe_iff.1 (countable_of_dyadic hf hs))

/-! ### The space is not a Dugundji compactum -/

private theorem cozero_cube (κ : Type) : CozeroCoveringDimLe 0 (κ → Bool) := by
  have hi : IsEmbedding (stoneCechUnit : (κ → Bool) → StoneCech (κ → Bool)) :=
    isInducing_stoneCechUnit.isEmbedding
  have hs : Surjective (stoneCechUnit : (κ → Bool) → StoneCech (κ → Bool)) := by
    rw [← range_eq_univ, ← (isCompact_range continuous_stoneCechUnit).isClosed.closure_eq]
    exact denseRange_stoneCechUnit.closure_range
  let e := hi.toHomeomorphOfSurjective hs
  have : TotallyDisconnectedSpace (StoneCech (κ → Bool)) := e.totallyDisconnectedSpace
  have : ZeroDimensionalSpace (StoneCech (κ → Bool)) :=
    .of_isTopologicalBasis (fun _ h ↦ h) isTopologicalBasis_isClopen
  exact Solutions.TbeOp1242.coveringDimLe_of_coveringDimLe_shrink
    PolishSpaces.zeroDimensional_lindelof_coveringDimLe_zero

private theorem not_dugundji (hA : ¬A.Countable) : ¬IsDugundjiCompact (X A) := by
  classical
  rintro ⟨h1, h2, h | h⟩
  · exact h.false ⟨(⊤, 1), fun _ _ _ _ _ ↦ rfl⟩
  let e (p : X A) : ℕ ⊕ A → Bool :=
    Sum.elim (fun n ↦ decide (p.val.1 = n)) fun x ↦ decide (p.val.2 x = 1)
  have he : Continuous e := by
    refine continuous_pi fun i ↦ ?_
    rcases i with n | x
    · have h3 : IsClopen {q : ℕ∞ | q = n} :=
        ⟨isClosed_singleton, ENat.isOpen_singleton (ENat.natCast_ne_top n)⟩
      have h4 : Continuous fun q : ℕ∞ ↦ decide (q = n) := (continuous_bool_rng true).2 (by
        convert h3 using 1
        ext q
        simp)
      exact h4.comp (show Continuous fun p : X A ↦ p.val.1 by fun_prop)
    · exact (continuous_of_discreteTopology (f := fun u : ℤˣ ↦ decide (u = 1))).comp
        (show Continuous fun p : X A ↦ p.val.2 x by fun_prop)
  have hi : Injective e := fun p p' hpp ↦ by
    have h3 (n : ℕ) : p.val.1 = n ↔ p'.val.1 = n := decide_eq_decide.1 (congrFun hpp (.inl n))
    have h4 (x : A) : p.val.2 x = 1 ↔ p'.val.2 x = 1 :=
      decide_eq_decide.1 (congrFun hpp (.inr x))
    refine Subtype.ext (Prod.ext ?_ (funext fun x ↦ units_ext (h4 x)))
    by_cases hp : p.val.1 = ⊤
    · by_cases hp' : p'.val.1 = ⊤
      · rw [hp, hp']
      · obtain ⟨n, hn⟩ := ENat.ne_top_iff_exists.1 hp'
        exact ((h3 n).2 hn.symm).trans hn
    · obtain ⟨n, hn⟩ := ENat.ne_top_iff_exists.1 hp
      exact hn.symm.trans ((h3 n).1 hn.symm).symm
  have hc := he.isClosedEmbedding hi
  let e' := hc.isEmbedding.toHomeomorph
  obtain ⟨g, hg, hge⟩ := h (ℕ ⊕ A → Bool) inferInstance inferInstance (cozero_cube _) (range e)
    hc.isClosed_range e'.symm e'.symm.continuous
  refine not_dyadic hA ⟨h1, h2, Or.inr ⟨_, g, hg, fun p ↦ ⟨e p, ?_⟩⟩⟩
  exact (hge ⟨e p, mem_range_self p⟩).trans (e'.symm_apply_apply p)

/-! ### The theorems -/

private theorem exists_example (h : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1) ∧
    Cardinal.continuum.{0} = Cardinal.aleph 2) : ∃ A : Set ℝ, IsRealQSet A ∧ ¬A.Countable := by
  obtain ⟨hfull, hnCH⟩ := Forcing.martinsAxiom_and_not_ch_of_maAleph1_continuumEqAleph2 h
  obtain ⟨A, hA, hc⟩ := Solutions.NiemytzkiQSet.exists_isRealQSet_mk_eq_aleph_one
    (SetTheory.martinsAxiomSigmaCentred_of_martinsAxiom hfull) hnCH
  refine ⟨A, hA, fun h1 ↦ ?_⟩
  have h2 := Cardinal.mk_le_aleph0_iff.2 h1.to_subtype
  rw [hc] at h2
  exact h2.not_gt Cardinal.aleph0_lt_aleph_one

/-- Under `MA(ℵ₁)` and `𝔠 = ℵ₂` there is an `ω`-narrow Hausdorff group acting on a compact
Hausdorff space that is not a Dugundji compactum, with a compact metrizable orbit space. -/
public theorem op1523_of_ma (h : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1) ∧
    Cardinal.continuum.{0} = Cardinal.aleph 2) :
    ¬OmegaNarrowGroupActionCompactSecondCountableOrbitsDugundji := by
  intro H
  obtain ⟨A, hA, hc⟩ := exists_example h
  exact not_dugundji hc (H (G A) (X A) ℕ∞ act orb narrow inferInstance
    (isCompact_iff_compactSpace.1 isClosed_X.isCompact) inferInstance isGAction_act
    isQuotientMap_orb (orb_eq_iff hA) inferInstance inferInstance)

/-- Under `MA(ℵ₁)` and `𝔠 = ℵ₂` there is an `ω`-narrow Hausdorff group acting on a compact
Hausdorff space that is not dyadic, with a compact metrizable orbit space. -/
public theorem op1950_of_ma (h : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1) ∧
    Cardinal.continuum.{0} = Cardinal.aleph 2) :
    ¬OmegaNarrowGroupActionCompactSecondCountableOrbitsDyadic := by
  intro H
  obtain ⟨A, hA, hc⟩ := exists_example h
  exact not_dyadic hc (H (G A) (X A) ℕ∞ act orb narrow inferInstance
    (isCompact_iff_compactSpace.1 isClosed_X.isCompact) inferInstance isGAction_act
    isQuotientMap_orb (orb_eq_iff hA) inferInstance inferInstance)

end TopologyByExample.OpenProblems.Resolved.QSetAction
