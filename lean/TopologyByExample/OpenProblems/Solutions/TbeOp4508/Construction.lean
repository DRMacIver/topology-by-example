/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Order
public import Mathlib.Algebra.Order.Field.Rat
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.Ring

/-!
# A family of pairwise complementary Alexandrov topologies indexed by `ℚ`

The carrier is `X = (ℚ × ℚ) ⊕ Set (Set (ℚ × ℚ))`, with the projection `proj : X → ℚ × ℚ` that is
the identity on the left summand and `0` on the right one. For `s : ℚ` let `φ s (u, v) = v - s * u`.
Each point gets a level in `{0, 1, 2}` from the sign of the first coordinate of its projection.
The preorder `rel s` relates `x` to `y` when `φ s` agrees on their projections and, if that common
value is `0`, the levels compare: a lower level is below a higher one, two points of level `0` or of
level `2` are related, and a point of level `1` is related only to itself among level-`1` points.
The topology `topS s` has as open sets the `rel s`-upper sets.

For `s ≠ r` the topologies `topS s` and `topS r` are complementary. In Mathlib's order on
topologies (finer is smaller), `topS s ⊓ topS r` is discrete: two distinct linear functionals of
the family agreeing on two points of `ℚ²` force the points to coincide. And `topS s ⊔ topS r` is
indiscrete: an `s`-step fixes `φ s` and moves `φ r` freely off the axis, and the axes feed into
the points over `0`. In the inclusion order on topologies these say that the join of the two
topologies is discrete and their meet is indiscrete.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4508

/-- The carrier: the rational plane together with a large set of extra points over the origin. -/
abbrev Carrier : Type := (ℚ × ℚ) ⊕ Set (Set (ℚ × ℚ))

/-- The projection of the carrier to the rational plane. -/
def proj : Carrier → ℚ × ℚ
  | Sum.inl p => p
  | Sum.inr _ => 0

/-- The linear functional `(u, v) ↦ v - s * u`. -/
def phi (s : ℚ) (p : ℚ × ℚ) : ℚ := p.2 - s * p.1

/-- The level of a point, from the sign of the first coordinate of its projection. -/
noncomputable def lev (x : Carrier) : ℕ :=
  if (proj x).1 < 0 then 0 else if 0 < (proj x).1 then 2 else 1

/-- The level relation used on an axis. -/
def LevRel (x y : Carrier) : Prop :=
  lev x < lev y ∨ (lev x = lev y ∧ lev x ≠ 1) ∨ x = y

/-- The preorder defining the topology `topS s`. -/
def rel (s : ℚ) (x y : Carrier) : Prop :=
  phi s (proj x) = phi s (proj y) ∧ (phi s (proj x) ≠ 0 ∨ LevRel x y)

/-- The Alexandrov topology of `rel s`: the open sets are the `rel s`-upper sets. -/
@[instance_reducible]
def topS (s : ℚ) : TopologicalSpace Carrier where
  IsOpen U := ∀ ⦃x y⦄, rel s x y → x ∈ U → y ∈ U
  isOpen_univ := fun _ _ _ _ => trivial
  isOpen_inter := fun _ _ hU hV _ _ h hx => ⟨hU h hx.1, hV h hx.2⟩
  isOpen_sUnion := fun _ hS _ _ h hx => by
    obtain ⟨U, hU, hxU⟩ := hx
    exact ⟨U, hU, hS U hU h hxU⟩

/-- The level relation is transitive. -/
theorem levRel_trans {x y z : Carrier} (h₁ : LevRel x y) (h₂ : LevRel y z) : LevRel x z := by
  unfold LevRel at *
  rcases h₁ with h₁ | ⟨h₁, h₁'⟩ | rfl
  · rcases h₂ with h₂ | ⟨h₂, -⟩ | rfl
    · exact Or.inl (h₁.trans h₂)
    · exact Or.inl (h₂ ▸ h₁)
    · exact Or.inl h₁
  · rcases h₂ with h₂ | ⟨h₂, -⟩ | rfl
    · exact Or.inl (h₁ ▸ h₂)
    · exact Or.inr (Or.inl ⟨h₁.trans h₂, h₁'⟩)
    · exact Or.inr (Or.inl ⟨h₁, h₁'⟩)
  · exact h₂

/-- The relation `rel s` is reflexive. -/
theorem rel_refl (s : ℚ) (x : Carrier) : rel s x x :=
  ⟨rfl, Or.inr (Or.inr (Or.inr rfl))⟩

/-- The relation `rel s` is transitive. -/
theorem rel_trans {s : ℚ} {x y z : Carrier} (h₁ : rel s x y) (h₂ : rel s y z) : rel s x z := by
  refine ⟨h₁.1.trans h₂.1, ?_⟩
  by_cases h : phi s (proj x) = 0
  · rcases h₁.2 with h₁' | h₁'
    · exact absurd h h₁'
    · rcases h₂.2 with h₂' | h₂'
      · exact absurd (h₁.1 ▸ h) h₂'
      · exact Or.inr (levRel_trans h₁' h₂')
  · exact Or.inl h

/-- The open sets of `topS s` are the `rel s`-upper sets. -/
theorem isOpen_topS_iff {s : ℚ} {U : Set Carrier} :
    IsOpen[topS s] U ↔ ∀ ⦃x y⦄, rel s x y → x ∈ U → y ∈ U :=
  Iff.rfl

/-- The upper cone of a point is open. -/
theorem isOpen_cone (s : ℚ) (x : Carrier) : IsOpen[topS s] {y | rel s x y} :=
  fun _ _ h hy => rel_trans hy h

/-- Points over the origin have level `1`. -/
theorem lev_of_proj_eq_zero {x : Carrier} (h : proj x = 0) : lev x = 1 := by
  simp [lev, h]

/-- Two distinct functionals of the family agreeing on two points force the points to coincide. -/
theorem proj_eq_of_phi_eq {s r : ℚ} (hsr : s ≠ r) {p q : ℚ × ℚ} (hs : phi s p = phi s q)
    (hr : phi r p = phi r q) : p = q := by
  unfold phi at hs hr
  have h1 : p.1 = q.1 := by
    have h : (r - s) * (p.1 - q.1) = 0 := by linear_combination hs - hr
    rcases mul_eq_zero.1 h with h | h
    · exact absurd (sub_eq_zero.1 h).symm hsr
    · exact sub_eq_zero.1 h
  have h2 : p.2 = q.2 := by linear_combination hs + s * h1
  exact Prod.ext h1 h2

/-- Two distinct preorders of the family relate a point only to itself. -/
theorem eq_of_rel_rel {s r : ℚ} (hsr : s ≠ r) {x y : Carrier} (hs : rel s x y) (hr : rel r x y) :
    x = y := by
  have hp : proj x = proj y := proj_eq_of_phi_eq hsr hs.1 hr.1
  by_cases h0 : proj x = 0
  · have hφ : phi s (proj x) = 0 := by simp [phi, h0]
    rcases hs.2 with h | h | h | h
    · exact absurd hφ h
    · rw [lev_of_proj_eq_zero h0, lev_of_proj_eq_zero (hp ▸ h0)] at h
      exact absurd h (lt_irrefl 1)
    · exact absurd (lev_of_proj_eq_zero h0) h.2
    · exact h
  · cases x with
    | inr _ => exact absurd rfl h0
    | inl p =>
      cases y with
      | inl q => exact congrArg Sum.inl hp
      | inr _ => exact absurd hp h0

/-- The meet of two distinct topologies of the family is discrete. -/
theorem topS_inf_eq_bot {s r : ℚ} (hsr : s ≠ r) : topS s ⊓ topS r = ⊥ := by
  refine eq_bot_of_singletons_open fun x => ?_
  have hs : {y | rel s x y} ∈ @nhds Carrier (topS s) x :=
    @IsOpen.mem_nhds _ (topS s) _ _ (isOpen_cone s x) (rel_refl s x)
  have hr : {y | rel r x y} ∈ @nhds Carrier (topS r) x :=
    @IsOpen.mem_nhds _ (topS r) _ _ (isOpen_cone r x) (rel_refl r x)
  have hmem : {x} ∈ @nhds Carrier (topS s ⊓ topS r) x := by
    rw [nhds_inf]
    refine Filter.mem_of_superset (Filter.inter_mem_inf hs hr) ?_
    rintro y ⟨h₁, h₂⟩
    exact (eq_of_rel_rel hsr h₁ h₂).symm
  rw [@isOpen_iff_mem_nhds _ (topS s ⊓ topS r)]
  rintro y rfl
  exact hmem

/-- The point with prescribed values `a = φ r` and `b = φ s`. -/
noncomputable def pt (s r a b : ℚ) : Carrier :=
  Sum.inl ((a - b) / (s - r), a + r * ((a - b) / (s - r)))

/-- The value of `phi r` at `pt s r a b` is `a`. -/
theorem phi_r_pt {s r : ℚ} (a b : ℚ) : phi r (proj (pt s r a b)) = a := by
  simp [pt, proj, phi]

/-- The value of `phi s` at `pt s r a b` is `b`. -/
theorem phi_s_pt {s r : ℚ} (hsr : s ≠ r) (a b : ℚ) : phi s (proj (pt s r a b)) = b := by
  have h : s - r ≠ 0 := sub_ne_zero.2 hsr
  simp only [pt, proj, phi]
  field_simp
  ring

/-- A point on both axes lies over the origin. -/
theorem proj_eq_zero_of_phi {s r : ℚ} (hsr : s ≠ r) {x : Carrier} (hs : phi s (proj x) = 0)
    (hr : phi r (proj x) = 0) : proj x = 0 :=
  proj_eq_of_phi_eq hsr (hs.trans (by simp [phi])) (hr.trans (by simp [phi]))

/-- A set that is upper for two distinct preorders and contains a point off both axes contains a
fixed point off both axes. -/
theorem pt_mem_of_mem {s r : ℚ} (hsr : s ≠ r) {U : Set Carrier} (hUs : IsOpen[topS s] U)
    (hUr : IsOpen[topS r] U) {x : Carrier} (hx : x ∈ U) : pt s r 1 1 ∈ U := by
  have key : ∀ y ∈ U, phi s (proj y) ≠ 0 ∨ phi r (proj y) ≠ 0 → pt s r 1 1 ∈ U := by
    intro y hy hy'
    rcases hy' with h | h
    · have h1 : pt s r 1 (phi s (proj y)) ∈ U :=
        hUs ⟨(phi_s_pt hsr _ _).symm, Or.inl h⟩ hy
      exact hUr ⟨by rw [phi_r_pt, phi_r_pt], Or.inl (by rw [phi_r_pt]; exact one_ne_zero)⟩ h1
    · have h1 : pt s r (phi r (proj y)) 1 ∈ U :=
        hUr ⟨(phi_r_pt _ _).symm, Or.inl h⟩ hy
      exact hUs ⟨by rw [phi_s_pt hsr, phi_s_pt hsr],
        Or.inl (by rw [phi_s_pt hsr]; exact one_ne_zero)⟩ h1
  by_cases h : phi s (proj x) ≠ 0 ∨ phi r (proj x) ≠ 0
  · exact key x hx h
  · rw [not_or, not_not, not_not] at h
    have h0 := proj_eq_zero_of_phi hsr h.1 h.2
    let w : Carrier := Sum.inl (1, s)
    have hw : w ∈ U := by
      refine hUs ⟨by rw [h.1]; simp [phi, w, proj], Or.inr (Or.inl ?_)⟩ hx
      rw [lev_of_proj_eq_zero h0]
      norm_num [lev, w, proj]
    refine key w hw (Or.inr ?_)
    simp only [phi, w, proj]
    intro h'
    exact hsr (by linear_combination h')

/-- The join of two distinct topologies of the family is indiscrete. -/
theorem topS_sup_eq_top {s r : ℚ} (hsr : s ≠ r) : topS s ⊔ topS r = ⊤ := by
  refine le_antisymm le_top (TopologicalSpace.le_def.2 fun U hU => ?_)
  have hU' : IsOpen[topS s ⊔ topS r] U := hU
  obtain ⟨hUs, hUr⟩ := isOpen_sup.1 hU'
  rw [TopologicalSpace.isOpen_top_iff]
  rcases U.eq_empty_or_nonempty with h | ⟨x, hx⟩
  · exact Or.inl h
  right
  have hp := pt_mem_of_mem hsr hUs hUr hx
  have key : ∀ z : Carrier, phi s (proj z) ≠ 0 ∨ phi r (proj z) ≠ 0 → z ∈ U := by
    intro z hz
    rcases hz with h | h
    · have h1 : pt s r 1 (phi s (proj z)) ∈ U :=
        hUr ⟨by rw [phi_r_pt, phi_r_pt], Or.inl (by rw [phi_r_pt]; exact one_ne_zero)⟩ hp
      exact hUs ⟨by rw [phi_s_pt hsr], Or.inl (by rw [phi_s_pt hsr]; exact h)⟩ h1
    · have h1 : pt s r (phi r (proj z)) 1 ∈ U :=
        hUs ⟨by rw [phi_s_pt hsr, phi_s_pt hsr],
          Or.inl (by rw [phi_s_pt hsr]; exact one_ne_zero)⟩ hp
      exact hUr ⟨by rw [phi_r_pt], Or.inl (by rw [phi_r_pt]; exact h)⟩ h1
  refine eq_univ_of_forall fun z => ?_
  by_cases h : phi s (proj z) ≠ 0 ∨ phi r (proj z) ≠ 0
  · exact key z h
  · rw [not_or, not_not, not_not] at h
    have h0 := proj_eq_zero_of_phi hsr h.1 h.2
    let c : Carrier := Sum.inl (-1, -s)
    have hc : c ∈ U := by
      refine key c (Or.inr ?_)
      simp only [phi, c, proj]
      intro h'
      exact hsr (by linear_combination -h')
    refine hUs ⟨by rw [h.1]; simp [phi, c, proj], Or.inr (Or.inl ?_)⟩ hc
    rw [lev_of_proj_eq_zero h0]
    norm_num [lev, c, proj]

/-- Distinct topologies of the family are complementary. -/
theorem topS_compl {s r : ℚ} (hsr : s ≠ r) : topS s ⊓ topS r = ⊥ ∧ topS s ⊔ topS r = ⊤ :=
  ⟨topS_inf_eq_bot hsr, topS_sup_eq_top hsr⟩

/-- The base point `(-1, 0)` of the plane. -/
def basePt : Carrier := Sum.inl (-1, 0)

/-- Every `topS 0`-open set containing the base point contains all the extra points. -/
theorem inr_mem_of_basePt_mem {U : Set Carrier} (hU : IsOpen[topS 0] U) (hb : basePt ∈ U)
    (k : Set (Set (ℚ × ℚ))) : Sum.inr k ∈ U :=
  hU ⟨by simp [phi, basePt, proj], Or.inr (Or.inl (by simp [lev, basePt, proj]))⟩ hb

end TopologyByExample.OpenProblems.Solutions.TbeOp4508
