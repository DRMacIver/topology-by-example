/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FixedPointPseudocircle
public import TopologyByExample.Spaces.CountableClosureRefinement

/-!
# A unital fixed-point space with nonzero first homology

Attach isolated points indexed by the countable ordinals to a closed point of
a space, for example a closed vertex of the pseudocircle.
Add a unit whose neighbourhoods contain tails of the isolated
points. The product of two isolated points chooses the smaller index.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology CategoryTheory


namespace TopologyByExample.UnitTips

variable {X : Type}

/-- A central space with a distinguished point, isolated tips and a unit. -/
inductive Space (p : X)
  /-- A point of the central copy. -/
  | base (a : X)
  /-- An isolated point. -/
  | tip (i : OmegaOne)
  /-- The unit. -/
  | e

open Space

variable {p : X}

instance : Nonempty (Space p) := ⟨e⟩

instance : Nontrivial (Space p) := ⟨e, base p, by simp⟩

variable [TopologicalSpace X]

instance : TopologicalSpace (Space p) where
  IsOpen U := IsOpen (base ⁻¹' U) ∧ (base p ∈ U → ∀ i, tip i ∈ U) ∧
    (∀ a, base a ∈ U → ∀ᶠ i in atTop, tip i ∈ U) ∧
    (e ∈ U → ∀ᶠ i in atTop, tip i ∈ U)
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ trivial, fun _ _ ↦ Eventually.of_forall fun _ ↦ trivial,
    fun _ ↦ Eventually.of_forall fun _ ↦ trivial⟩
  isOpen_inter _ _ h g := ⟨h.1.inter g.1, fun hx i ↦ ⟨h.2.1 hx.1 i, g.2.1 hx.2 i⟩,
    fun a hx ↦ (h.2.2.1 a hx.1).and (g.2.2.1 a hx.2),
    fun hx ↦ (h.2.2.2 hx.1).and (g.2.2.2 hx.2)⟩
  isOpen_sUnion S h := by
    refine ⟨?_, ?_, ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (h U hu).1
    · rintro ⟨U, hu, hx⟩ i
      exact mem_sUnion_of_mem ((h U hu).2.1 hx i) hu
    · rintro a ⟨U, hu, hx⟩
      exact ((h U hu).2.2.1 a hx).mono fun _ hi ↦ mem_sUnion_of_mem hi hu
    · rintro ⟨U, hu, hx⟩
      exact ((h U hu).2.2.2 hx).mono fun _ hi ↦ mem_sUnion_of_mem hi hu

private theorem open_tip (i : OmegaOne) : IsOpen {tip (p := p) i} :=
  ⟨by rw [show base ⁻¹' {tip (p := p) i} = ∅ by ext; simp]; exact isOpen_empty,
    by simp, by simp, by simp⟩

private theorem open_body : IsOpen ({e}ᶜ : Set (Space p)) :=
  ⟨by rw [show base ⁻¹' {e (p := p)}ᶜ = univ by ext; simp]; exact isOpen_univ, by simp,
    fun _ _ ↦ Eventually.of_forall fun _ ↦ by simp, by simp⟩

private theorem open_unit {U : Set (Space p)} (hU : ∀ᶠ i in atTop, tip i ∈ U) :
    IsOpen (insert e (U ∩ range tip)) := by
  refine ⟨?_, by simp, by simp, fun _ ↦ ?_⟩
  · rw [show base ⁻¹' insert e (U ∩ range tip) = ∅ by ext; simp]
    exact isOpen_empty
  exact hU.mono fun i hi ↦ Or.inr ⟨hi, mem_range_self i⟩

private def central (V : Set X) : Set (Space p) := base '' V ∪ range tip

private theorem open_central {V : Set X} (h : IsOpen V) : IsOpen (central (p := p) V) := by
  have hp : base ⁻¹' central (p := p) V = V := by ext; simp [central]
  refine ⟨hp.symm ▸ h, fun _ i ↦ Or.inr (mem_range_self i), fun _ _ ↦ ?_, ?_⟩
  · exact Eventually.of_forall fun i ↦ Or.inr (mem_range_self i)
  · simp [central]

private theorem specialises (i : OmegaOne) : tip (p := p) i ⤳ base p :=
  specializes_iff_forall_open.mpr fun _ h h₀ ↦ h.2.1 h₀ i

private theorem above_tip {x : Space p} {i : OmegaOne} (h : x ⤳ tip i) :
    x = tip i := h.mem_open (open_tip i) rfl

private def partners (i : OmegaOne) : Set (Space p) :=
  {x | x ≠ base p ∧ ∀ j, x = tip j → i ≤ j}

private theorem open_partners (hp : IsClosed {p}) (i : OmegaOne) :
    IsOpen (partners (p := p) i) := by
  have ht : ∀ᶠ j in atTop, tip j ∈ partners (p := p) i := by
    filter_upwards [eventually_ge_atTop i] with j hj
    simpa [partners] using hj
  refine ⟨?_, fun h ↦ (h.1 rfl).elim, fun _ _ ↦ ht, fun _ ↦ ht⟩
  rw [show base ⁻¹' partners (p := p) i = {p}ᶜ by ext; simp [partners]]
  exact hp.isOpen_compl

private theorem below_tip (hp : IsClosed {p}) {i : OmegaOne} {x : Space p} (h : tip i ⤳ x) :
    x = tip i ∨ x = base p := by
  obtain ⟨j, hj⟩ := exists_gt i
  have hn : x ∉ partners j := fun hx ↦ hj.not_ge ((h.mem_open (open_partners hp j) hx).2 i rfl)
  cases x with
  | e => exact (hn (by simp [partners])).elim
  | tip k => exact Or.inl (above_tip h).symm
  | base a => right; simpa [partners] using hn

private theorem base_spec {a b : X} (h : base (p := p) a ⤳ base b) : a ⤳ b := by
  refine specializes_iff_forall_open.mpr fun U hu hb ↦ ?_
  have hm := h.mem_open (open_central hu) (Or.inl (mem_image_of_mem _ hb))
  simpa [central] using hm

/-- With a T₁ centre, either the chosen point or a tip is fixed, or the
tips all map to a single closed point. -/
theorem fixedPoint [T1Space X] : FixedPointProperty (Space p) := by
  refine ⟨fun f hf ↦ ?_⟩
  by_contra hn
  have no_tip (i j) : f (tip i) ≠ tip j := by
    intro he
    have h := (specialises i).map hf
    rw [he] at h
    rcases below_tip isClosed_singleton h with ha | ha
    · have hj := (specialises j).map hf
      rw [ha] at hj
      exact hn ⟨tip j, above_tip hj⟩
    exact hn ⟨base p, ha⟩
  have hs (i) := (specialises i).map hf
  have hu := open_unit (U := (univ : Set (Space p))) (Eventually.of_forall fun _ ↦ trivial)
  cases he : f (base p) with
  | tip j =>
    have hj := hs j
    rw [he] at hj
    exact no_tip j j (above_tip hj)
  | e =>
    have heu : f e ∈ ({e}ᶜ : Set (Space p)) := fun he ↦ hn ⟨e, he⟩
    obtain ⟨i, hi⟩ := ((open_body.preimage hf).2.2.2 heu).exists
    have hj := hs i
    rw [he] at hj
    have hm := hj.mem_open hu (mem_insert ..)
    rcases hm with hh | ⟨_, j, hh⟩
    · exact hi hh
    exact no_tip i j hh.symm
  | base a =>
    have heq (i) : f (tip i) = base a := by
      have hj := hs i
      rw [he] at hj
      cases h : f (tip i) with
      | tip j => exact (no_tip i j h).elim
      | e => exact ((hj.mem_open open_body (by simp)) h).elim
      | base b =>
        rw [h] at hj
        exact congrArg base (base_spec hj).eq
    have hc : IsOpen ({base a}ᶜ : Set (Space p)) := by
      refine ⟨?_, fun _ _ ↦ by simp, fun _ _ ↦ Eventually.of_forall fun _ ↦ by simp,
        fun _ ↦ Eventually.of_forall fun _ ↦ by simp⟩
      rw [show base ⁻¹' {base (p := p) a}ᶜ = {a}ᶜ by ext; simp]
      exact isOpen_compl_singleton
    obtain ⟨i, hi⟩ := ((hc.preimage hf).2.2.1 a (fun h ↦ hn ⟨base a, h⟩)).exists
    exact hi (heq i)

open Classical in
/-- The product on the body is centred at the distinguished point, with tips
multiplying by taking the smaller ordinal. -/
def mul : Space p → Space p → Space p
  | e, y => y
  | x, e => x
  | tip i, tip j => tip (min i j)
  | base _, base _ => base p
  | base a, tip i | tip i, base a => if a = p then base p else tip i

omit [TopologicalSpace X] in
private theorem comm (x y : Space p) : mul x y = mul y x := by
  cases x <;> cases y <;> simp [mul, min_comm]

private def Box (U : Set (Space p)) (x y : Space p) : Prop :=
  ∃ V W, IsOpen V ∧ IsOpen W ∧ x ∈ V ∧ y ∈ W ∧ ∀ v ∈ V, ∀ w ∈ W, mul v w ∈ U

private theorem Box.flip {U : Set (Space p)} {x y} (h : Box U x y) : Box U y x := by
  obtain ⟨V, W, hv, hw, hx, hy, h⟩ := h
  exact ⟨W, V, hw, hv, hy, hx, fun w hw v hv ↦ comm v w ▸ h v hv w hw⟩

private theorem box_body {U : Set (Space p)} (ho : IsOpen U) (h : base p ∈ U)
    {x y} (hx : x ≠ e) (hy : y ≠ e) : Box U x y := by
  refine ⟨_, _, open_body, open_body, hx, hy, ?_⟩
  rintro (a | i | _) hv (b | j | _) hw <;>
    simp only [mem_compl_iff, mem_singleton_iff] at hv hw
  all_goals try contradiction
  · exact h
  · simp [mul, apply_ite (· ∈ U), ho.2.1 h, h]
  · simp [mul, apply_ite (· ∈ U), ho.2.1 h, h]
  exact ho.2.1 h _

private theorem box_tip (hp : IsClosed {p}) {U : Set (Space p)} {i} (hi : tip i ∈ U)
    {y} (hy : y ∈ partners i) : Box U (tip i) y := by
  refine ⟨_, _, open_tip i, open_partners hp i, rfl, hy, ?_⟩
  rintro _ rfl (a | j | _) hw
  · have ha : a ≠ p := fun h ↦ hw.1 (congrArg base h)
    simpa only [mul, ite_eq_right ha] using hi
  · simpa only [mul, min_eq_left (hw.2 j rfl)] using hi
  exact hi

private theorem box_unit {U : Set (Space p)} (ho : IsOpen U)
    (ht : ∀ᶠ i in atTop, tip i ∈ U) {x} (hx : x ∈ U) : Box U e x := by
  refine ⟨_, _, open_unit ht, ho, mem_insert .., hx, ?_⟩
  rintro _ (rfl | ⟨hi, i, rfl⟩) w hw
  · exact hw
  cases w with
  | e => exact hi
  | base a =>
    by_cases he : a = p
    · subst a; simpa [mul] using hw
    simpa only [mul, ite_eq_right he] using hi
  | tip j =>
    rcases le_total i j with h|h
    · simpa only [mul, min_eq_left h] using hi
    simpa only [mul, min_eq_right h] using hw

private theorem has_box (hp : IsClosed {p}) {U : Set (Space p)} (ho : IsOpen U)
    (x y : Space p) (h : mul x y ∈ U) : Box U x y := by
  cases x <;> cases y
  · exact box_body ho h (by simp) (by simp)
  · rename_i a i
    by_cases he : a = p
    · subst a; exact box_body ho (by simpa [mul] using h) (by simp) (by simp)
    rw [mul, ite_eq_right he] at h
    exact (box_tip hp h (by simp [partners, he])).flip
  · exact (box_unit ho (ho.2.2.1 _ h) h).flip
  · rename_i i a
    by_cases he : a = p
    · subst a; exact box_body ho (by simpa [mul] using h) (by simp) (by simp)
    rw [mul, ite_eq_right he] at h
    exact box_tip hp h (by simp [partners, he])
  · rename_i i j
    refine ⟨_, _, open_tip i, open_tip j, rfl, rfl, ?_⟩
    rintro _ rfl _ rfl
    exact h
  · exact box_tip hp h (by simp [partners])
  · exact box_unit ho (ho.2.2.1 _ h) h
  · exact (box_tip hp h (by simp [partners])).flip
  exact box_unit ho (ho.2.2.2 h) h

/-- Multiplication is jointly continuous. -/
theorem continuous_mul (hp : IsClosed {p}) : Continuous (uncurry (mul (p := p))) := by
  refine continuous_def.mpr fun U ho ↦ isOpen_prod_iff.mpr fun x y h ↦ ?_
  obtain ⟨V, W, hv, hw, hx, hy, h⟩ := has_box hp ho x y h
  exact ⟨_, _, hv, hw, hx, hy, fun z hz ↦ h _ hz.1 _ hz.2⟩

/-- Both unit laws hold strictly. -/
theorem hSpace (hp : IsClosed {p}) : AdmitsHSpaceStructure (Space p) := by
  refine ⟨⟨{
    hmul := ⟨uncurry mul, continuous_mul hp⟩
    e := e
    hmul_e_e := rfl
    eHmul := .refl _ _
    hmulE := ?_ }⟩⟩
  exact {
    toFun := Prod.snd
    continuous_toFun := continuous_snd
    map_zero_left := fun x ↦ (comm x e).symm
    map_one_left := fun _ ↦ rfl
    prop' := by rintro _ _ rfl; rfl }

open CocountableCopies CountableClosureRefinement

private def project : Space p → CocountableCopies X
  | base a => centre a
  | tip i => side (omegaOneEmbedding i) p
  | e => centre p

private theorem project_cont : Continuous (project (p := p)) := by
  refine continuous_def.mpr fun U h ↦ ?_
  have ht (a) (ha : centre a ∈ U) : ∀ᶠ i in atTop, project (p := p) (tip i) ∈ U := by
    obtain ⟨k, hk⟩ := OmegaOne.bddAbove_of_countable
      ((h.2.2.2 a ha).preimage omegaOneEmbedding.injective)
    exact (eventually_gt_atTop k).mono fun i hi ↦
      by_contra fun hn ↦ hi.not_ge (hk (show i ∈ omegaOneEmbedding ⁻¹'
        {j | ∃ b, side j b ∉ U} from ⟨p, hn⟩))
  exact ⟨h.1, fun ha _ ↦ h.2.2.1 p ha _, ht, ht p⟩

/-- The central inclusion remains injective on first homology, as witnessed
by its composite into the cocountable copies of the centre. -/
theorem trivialFirst_of_unitTips (h : TrivialFirstHomologySpace (Space p)) :
    TrivialFirstHomologySpace X := by
  let i : C(X, Space p) := ⟨base, continuous_def.mpr fun _ ho ↦ ho.1⟩
  let j : C(Space p, CocountableCopies X) := ⟨project, project_cont⟩
  have := h.out
  refine ⟨⟨fun x y ↦ ?_⟩⟩
  have he := congrArg (singularHomologyMap ℤ j 1)
    (Subsingleton.elim (singularHomologyMap ℤ i 1 x) (singularHomologyMap ℤ i 1 y))
  rw [← ConcreteCategory.comp_apply, ← ConcreteCategory.comp_apply,
    ← singularHomologyMap_comp] at he
  exact (CocountableCopies.homology ℤ 1).injective he


/-- The natural inclusion of the centre. -/
def inclusion (p : X) : C(X, Space p) :=
  ⟨base, continuous_def.mpr fun _ ho ↦ ho.1⟩

/-- The central copy injects on fundamental groups. -/
theorem fundamental (p x : X) : Injective (FundamentalGroup.map (inclusion p) x) := by
  let j : C(Space p, CocountableCopies X) := ⟨project, project_cont⟩
  rintro ⟨a⟩ ⟨b⟩
  refine Quotient.inductionOn₂ a b fun _ _ h ↦ ?_
  apply (CocountableCopies.fundamental x).injective
  exact congrArg (FundamentalGroup.map j (inclusion p x)) h

/-- Abelian fundamental groups pass back to the centre. -/
theorem abelian_of_unitTips (h : AbelianFundamentalGroupSpace (Space p)) :
    AbelianFundamentalGroupSpace X := by
  refine ⟨fun x a b ↦ ?_⟩
  apply fundamental p x
  rw [map_mul, map_mul]
  exact h.out _ _ _

/-- Torsion-freeness of fundamental groups passes back to the centre. -/
theorem torsionFree_of_unitTips (h : TorsionFreeFundamentalGroupSpace (Space p)) :
    TorsionFreeFundamentalGroupSpace X := by
  refine ⟨fun x a n hn he ↦ ?_⟩
  apply fundamental p x
  rw [map_one]
  exact h.out _ _ n hn (by rw [← map_pow, he, map_one])

/-- The unit is isolated in every path image containing it. -/
theorem not_pathConnected : ¬PathPreconnectedSpace (Space p) := by
  intro h
  obtain ⟨γ⟩ := h.joined e (base p)
  let A (i : OmegaOne) := γ ⁻¹' {tip i}
  let S := {i | (A i).Nonempty}
  have hd : S.PairwiseDisjoint A := by
    intro i _ j _ h
    exact Set.disjoint_left.mpr fun _ hi hj ↦
      h (tip.inj ((show γ _ = tip i from hi).symm.trans hj))
  have hs : S.Countable := hd.countable_of_isOpen (fun i _ ↦ (open_tip i).preimage γ.continuous)
    (fun _ h ↦ h)
  obtain ⟨j, hj⟩ := OmegaOne.bddAbove_of_countable hs
  have ht : ∀ᶠ i in atTop, tip i ∈ (range γ)ᶜ := by
    filter_upwards [eventually_gt_atTop j] with i hi
    rintro ⟨t, he⟩
    exact hi.not_ge (hj (show i ∈ S from ⟨t, he⟩))
  have ho : IsOpen (γ ⁻¹' {e}) := by
    have he : γ ⁻¹' {e} = γ ⁻¹' insert e ((range γ)ᶜ ∩ range tip) := by
      ext t
      simp
    rw [he]
    exact (open_unit ht).preimage γ.continuous
  have hc : IsClosed (γ ⁻¹' {e}) := isOpen_compl_iff.mp (open_body.preimage γ.continuous)
  have hu := IsClopen.eq_univ ⟨hc, ho⟩ ⟨0, γ.source⟩
  have he : γ 1 = e := show 1 ∈ γ ⁻¹' {e} by rw [hu]; trivial
  cases γ.target.symm.trans he

end TopologyByExample.UnitTips

namespace TopologyByExample.UnitPseudocircle

open UnitTips UnitTips.Space Pseudocircle

/-- The pseudocircle with tips over the first closed vertex and a unit. -/
abbrev Space := UnitTips.Space a₀

private theorem closed_vertex : IsClosed {a₀} := by
  rw [← isOpen_compl_iff, Pseudocircle.isOpen_iff]
  intro a b hab ha hb
  subst b
  exact ha ((le_def.mp hab).resolve_right fun hl ↦ hl.2 trivial)

private theorem below_base {a : Pseudocircle} {x : Space} (h : base a ⤳ x) :
    ∃ b ≤ a, x = base b := by
  cases x with
  | e =>
    have ho := open_unit (U := (univ : Set Space)) (Eventually.of_forall fun _ ↦ trivial)
    simpa using h.mem_open ho (mem_insert ..)
  | tip i => cases above_tip h
  | base b =>
    have ho := open_central (p := a₀) (Pseudocircle.isOpen_iff.mpr (IsUpperSet.Ici b))
    have hm := h.mem_open ho (Or.inl (mem_image_of_mem _ self_mem_Ici))
    exact ⟨b, by simpa [central] using hm, rfl⟩

private theorem descending {f : Space → Space} (hf : Continuous f) {a : Pseudocircle}
    (h : base a ⤳ f (base a)) : ∃ x, f x = x := by
  obtain ⟨b, hb, he⟩ := below_base h
  rcases le_def.mp hb with rfl | ⟨hb, _⟩
  · exact ⟨base b, he⟩
  have h' := h.map hf
  rw [he] at h'
  obtain ⟨c, hc, he'⟩ := below_base h'
  exact ⟨base b, he'.trans (congrArg base ((le_def.mp hc).resolve_right fun hl ↦ hl.2 hb))⟩

/-- The common tail forces a fixed point even after the addition of the unit. -/
theorem fixedPoint : FixedPointProperty Space := by
  refine ⟨fun f hf ↦ ?_⟩
  by_contra hn
  have no_tip (i j) : f (tip i) ≠ tip j := by
    intro he
    have h := (specialises i).map hf
    rw [he] at h
    rcases below_tip closed_vertex h with ha | ha
    · have hj := (specialises j).map hf
      rw [ha] at hj
      exact hn ⟨tip j, above_tip hj⟩
    exact hn ⟨base a₀, ha⟩
  have no_base (a) : ∀ᶠ i in atTop, f (tip i) ≠ base a := by
    have h : ¬base a ⤳ f (base a) := fun h ↦ hn (descending hf h)
    rw [specializes_iff_forall_open] at h
    push Not at h
    obtain ⟨V, hv, hx, hy⟩ := h
    exact ((hv.preimage hf).2.2.1 a hx).mono fun _ hi he ↦ hy (he ▸ (show f _ ∈ V from hi))
  have hu : f e ∈ ({e}ᶜ : Set Space) := fun he ↦ hn ⟨e, he⟩
  obtain ⟨i, hi, hi'⟩ := ((eventually_all.mpr no_base).and
    ((open_body.preimage hf).2.2.2 hu)).exists
  cases h : f (tip i) with
  | tip j => exact no_tip i j h
  | base a => exact hi a h
  | e => exact hi' h


/-- The first closed vertex allows a strict multiplication on the extension. -/
theorem hSpace : AdmitsHSpaceStructure Space := UnitTips.hSpace closed_vertex

/-- The pseudocircle contributes a nonzero first homology class. -/
theorem not_trivialFirst : ¬TrivialFirstHomologySpace Space :=
  fun h ↦ Pseudocircle.not_trivialFirst (trivialFirst_of_unitTips h)

/-- The unit is in a singleton path component. -/
theorem not_pathConnected : ¬PathPreconnectedSpace Space :=
  UnitTips.not_pathConnected

end TopologyByExample.UnitPseudocircle
