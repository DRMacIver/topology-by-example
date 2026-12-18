/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinPart01
public import TopologyByExample.Theorems.TinyBundle043
public import TopologyByExample.Theorems.EngelkingIntegration
import Mathlib.Tactic.TypeStar

/-!
# Homeomorphisms of Rudin's box-product spaces

Rudin's Dowker space `X` and its realcompactification `Y` are both spaces of coordinate
functions `x` with `x(n) ≤ ω_{n+1}` (indexing from `0`), every coordinate of uncountable
cofinality, topologised by half-open boxes `(a, b]`. Their homeomorphism groups are not
topological groups in the compact-open topology.

Let `x⋆` be the point with `x⋆(0) = ω₁` and `x⋆(n) = ω₂` for `n ≥ 1`. Given a basic
neighbourhood `(a, x⋆]`, put `β = a(1) + ω₁`. The clopen box `U` of points with `z(n) > β`
for `n ≥ 1` and `z ≤ x⋆`, and the clopen box `W` of points `w ≤ x⋆` with `a(1) < w(1) ≤ β` and
`w(n) > β` for `n ≥ 2`, are disjoint. Since `β` is the only ordinal of uncountable cofinality in
`(a(1), β]`, every point of `W` has `w(1) = β`; so shifting the coordinates `n ≥ 1` up by one
and inserting `β` in coordinate `1` maps `U` homeomorphically onto `W`. Swapping `U` and `W`
moves `x⋆` to a point of `(a, x⋆]` different from `x⋆`. Thus `x⋆` is an accumulation point of
its own orbit, and the spaces are `T₁` P-spaces, so their compact sets are finite.

The construction is carried out once for any space of such coordinate functions that contains
every function whose coordinates have uncountable cofinality and are at most `ω₂`
(`RudinBox.Model`), and then applied to both spaces.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

noncomputable section
open Set Topology TopologicalSpace
open scoped Cardinal Ordinal
open TopologyByExample.RudinDowker

namespace TopologyByExample.RudinBox

/-! ### Ordinal bookkeeping -/

/-- The largest value used in each coordinate: `ω₁` in coordinate `0`, `ω₂` elsewhere. -/
def cap (m : ℕ) : Ordinal.{0} := if m = 0 then ω₁ else ω_ 2

/-- The cap of a coordinate lies in that coordinate's range. -/
theorem cap_le_omega (m : ℕ) : cap m ≤ ω_ (m + 1) := by
  rcases m with _ | m
  · simp [cap]
  · simp only [cap, Nat.add_one_ne_zero, ite_false]
    exact Ordinal.omega_le_omega.2 (by norm_cast; omega)

/-- Every cap is at most `ω₂`. -/
theorem cap_le_two (m : ℕ) : cap m ≤ ω_ 2 := by
  unfold cap
  split_ifs
  · exact Ordinal.omega_le_omega.2 (by norm_num)
  · exact le_rfl

/-- The cofinality of `ω₂` is `ℵ₂`. -/
theorem cof_omega_two : (ω_ 2 : Ordinal.{0}).cof = ℵ_ 2 := by
  simpa only [one_add_one_eq_two] using Cardinal.cof_omega_add_one (1 : Ordinal.{0})

/-- Every cap has uncountable cofinality. -/
theorem aleph0_lt_cof_cap (m : ℕ) : ℵ₀ < (cap m).cof := by
  unfold cap
  split_ifs
  · rw [Cardinal.cof_omega_one]
    exact Cardinal.aleph0_lt_aleph_one
  · rw [cof_omega_two]
    exact Cardinal.aleph0_lt_aleph.2 (by norm_num)

/-- A coordinate value clamped to `cap m`. -/
def clamp (m : ℕ) (v : Ordinal.{0}) : Coordinate m :=
  coordinate m (min v (cap m)) ((min_le_right _ _).trans (cap_le_omega m))

/-- The ordinal of a clamped value. -/
@[simp]
theorem ordinal_clamp (m : ℕ) (v : Ordinal.{0}) : ordinal (clamp m v) = min v (cap m) := by
  simp [clamp]

/-- Clamping a value of uncountable cofinality gives a value of uncountable cofinality at
most `ω₂`. -/
theorem clamp_admissible (m : ℕ) {v : Ordinal.{0}} (hv : ℵ₀ < v.cof) :
    ℵ₀ < (ordinal (clamp m v)).cof ∧ ordinal (clamp m v) ≤ ω_ 2 := by
  rw [ordinal_clamp]
  refine ⟨?_, (min_le_right _ _).trans (cap_le_two m)⟩
  rcases min_choice v (cap m) with h | h <;> rw [h]
  · exact hv
  · exact aleph0_lt_cof_cap m

/-- A coordinate value clamped to the coordinate's own range. -/
def toCoord (m : ℕ) (v : Ordinal.{0}) : Coordinate m :=
  coordinate m (min v (ω_ (m + 1))) (min_le_right _ _)

/-- A value below some coordinate is unchanged by `toCoord`. -/
theorem ordinal_toCoord_of_lt {m : ℕ} {v : Ordinal.{0}} {z : Coordinate m}
    (h : v < ordinal z) : ordinal (toCoord m v) = v := by
  simp only [toCoord, ordinal_coordinate]
  exact min_eq_left (h.le.trans (ordinal_le z))

/-- `β` is the only ordinal of uncountable cofinality in `(a, β]` when `β = a + ω₁`. -/
theorem eq_add_omegaOne {a z : Ordinal.{0}} (h₁ : a < z) (h₂ : z ≤ a + ω₁)
    (hc : ℵ₀ < z.cof) : z = a + ω₁ :=
  le_antisymm h₂ (add_omegaOne_le_of_uncountable_cofinality h₁ hc)

/-! ### Coordinate shifts -/

/-- The distinguished point: `ω₁` in coordinate `0` and `ω₂` elsewhere. -/
def star : Ambient := fun m ↦ coordinate m (cap m) (cap_le_omega m)

/-- The ordinal coordinates of the distinguished point are the caps. -/
@[simp]
theorem ordinal_star (m : ℕ) : ordinal (star m) = cap m := by
  simp [star]

/-- Shift the coordinates `n ≥ 1` up by one and insert `β` in coordinate `1`. -/
def shiftIn (β : Ordinal.{0}) (z : Ambient) : Ambient
  | 0 => clamp 0 (ordinal (z 0))
  | 1 => clamp 1 β
  | m + 2 => clamp (m + 2) (ordinal (z (m + 1)))

/-- Drop coordinate `1` and shift the coordinates `n ≥ 2` down by one. -/
def shiftOut (w : Ambient) : Ambient
  | 0 => clamp 0 (ordinal (w 0))
  | n + 1 => clamp (n + 1) (ordinal (w (n + 2)))

/-! ### Spaces of coordinate functions -/

/-- A space of Rudin's coordinate functions with the half-open box topology, containing every
coordinate function whose coordinates have uncountable cofinality and are at most `ω₂`. -/
structure Model (S : Type*) [TopologicalSpace S] where
  /-- The coordinate function of a point. -/
  coord : S → Ambient
  /-- Points are determined by their coordinates. -/
  injective : Function.Injective coord
  /-- Half-open boxes are clopen. -/
  isClopen_box : ∀ l u : Ambient, IsClopen {s | ∀ n, l n < coord s n ∧ coord s n ≤ u n}
  /-- Every open neighbourhood contains a box with the point as its upper bound. -/
  exists_box : ∀ {s : S} {V : Set S}, IsOpen V → s ∈ V → ∃ l : Ambient,
    (∀ n, l n < coord s n) ∧ {t | ∀ n, l n < coord t n ∧ coord t n ≤ coord s n} ⊆ V
  /-- Every coordinate of a point has uncountable cofinality. -/
  uncountable_cof : ∀ s n, ℵ₀ < (ordinal (coord s n)).cof
  /-- Coordinate functions with small coordinates of uncountable cofinality are points. -/
  realize : ∀ a : Ambient, (∀ n, ℵ₀ < (ordinal (a n)).cof ∧ ordinal (a n) ≤ ω_ 2) →
    ∃ s, coord s = a

namespace Model

variable {S : Type*} [TopologicalSpace S] (B : Model S)

/-- The half-open box of a model. -/
def box (l u : Ambient) : Set S := {s | ∀ n, l n < B.coord s n ∧ B.coord s n ≤ u n}

/-- Lift a map of coordinate functions with admissible values to a map of points. -/
def lift (F : Ambient → Ambient)
    (hF : ∀ s n, ℵ₀ < (ordinal (F (B.coord s) n)).cof ∧ ordinal (F (B.coord s) n) ≤ ω_ 2) :
    S → S :=
  fun s ↦ (B.realize _ (hF s)).choose

/-- The coordinates of a lifted point are the image coordinates. -/
theorem coord_lift (F : Ambient → Ambient) (hF) (s : S) :
    B.coord (B.lift F hF s) = F (B.coord s) :=
  (B.realize _ (hF s)).choose_spec

/-- A monotone map of coordinate functions whose lower bounds can be pulled back lifts to a
continuous map. -/
theorem continuous_lift (F : Ambient → Ambient) (hF)
    (hmono : ∀ z w : Ambient, (∀ n, w n ≤ z n) → ∀ n, F w n ≤ F z n)
    (hlow : ∀ s : S, ∀ l : Ambient, (∀ n, l n < F (B.coord s) n) → ∃ l' : Ambient,
      (∀ n, l' n < B.coord s n) ∧
        ∀ w : Ambient, (∀ n, l' n < w n) → (∀ n, w n ≤ B.coord s n) → ∀ n, l n < F w n) :
    Continuous (B.lift F hF) := by
  refine continuous_def.2 fun O hO ↦ isOpen_iff_mem_nhds.2 fun s hs ↦ ?_
  obtain ⟨l, hl, hlO⟩ := B.exists_box hO hs
  rw [B.coord_lift] at hl hlO
  obtain ⟨l', hl', hw⟩ := hlow s l hl
  refine Filter.mem_of_superset ((B.isClopen_box l' (B.coord s)).isOpen.mem_nhds
    fun n ↦ ⟨hl' n, le_rfl⟩) fun t ht ↦ ?_
  apply hlO
  intro n
  rw [B.coord_lift]
  exact ⟨hw _ (fun n ↦ (ht n).1) (fun n ↦ (ht n).2) n,
    hmono _ _ (fun n ↦ (ht n).2) n⟩

/-- `shiftIn` produces admissible coordinate functions. -/
theorem shiftIn_admissible {β : Ordinal.{0}} (hβ : ℵ₀ < β.cof) (s : S) (n : ℕ) :
    ℵ₀ < (ordinal (shiftIn β (B.coord s) n)).cof ∧
      ordinal (shiftIn β (B.coord s) n) ≤ ω_ 2 := by
  rcases n with _ | _ | n
  · exact clamp_admissible 0 (B.uncountable_cof s 0)
  · exact clamp_admissible 1 hβ
  · exact clamp_admissible _ (B.uncountable_cof s _)

/-- `shiftOut` produces admissible coordinate functions. -/
theorem shiftOut_admissible (s : S) (n : ℕ) :
    ℵ₀ < (ordinal (shiftOut (B.coord s) n)).cof ∧
      ordinal (shiftOut (B.coord s) n) ≤ ω_ 2 := by
  rcases n with _ | n
  · exact clamp_admissible 0 (B.uncountable_cof s 0)
  · exact clamp_admissible _ (B.uncountable_cof s _)

/-- Clamping is monotone. -/
theorem clamp_mono (m : ℕ) {a b : Ordinal.{0}} (h : a ≤ b) : clamp m a ≤ clamp m b := by
  rw [← ordinal_le_ordinal, ordinal_clamp, ordinal_clamp]
  exact min_le_min_right _ h

/-- If `l < clamp m z` and `l < w`, then `l < clamp m w`. -/
theorem lt_clamp {m : ℕ} {l : Coordinate m} {z w : Ordinal.{0}}
    (hz : l < clamp m z) (hw : ordinal l < w) : l < clamp m w := by
  rw [← ordinal_lt_ordinal, ordinal_clamp] at hz ⊢
  exact lt_min hw (hz.trans_le (min_le_right _ _))

/-- A strict lower bound of a clamped value is a strict lower bound of the value. -/
theorem lt_of_lt_clamp {m : ℕ} {l : Coordinate m} {z : Ordinal.{0}}
    (hz : l < clamp m z) : ordinal l < z := by
  rw [← ordinal_lt_ordinal, ordinal_clamp] at hz
  exact hz.trans_le (min_le_left _ _)

/-- The lift of `shiftIn` is continuous. -/
theorem continuous_shiftIn {β : Ordinal.{0}} (hβ : ℵ₀ < β.cof) :
    Continuous (B.lift (shiftIn β) (B.shiftIn_admissible hβ)) := by
  refine B.continuous_lift _ _ ?_ ?_
  · intro z w h n
    rcases n with _ | _ | n
    · exact clamp_mono 0 (ordinal_le_ordinal.2 (h 0))
    · exact le_rfl
    · exact clamp_mono _ (ordinal_le_ordinal.2 (h _))
  · intro s l hl
    let l' : Ambient := fun
      | 0 => l 0
      | n + 1 => toCoord (n + 1) (ordinal (l (n + 2)))
    have h0 : ordinal (l 0) < ordinal (B.coord s 0) := lt_of_lt_clamp (hl 0)
    have hs (n : ℕ) : ordinal (l (n + 2)) < ordinal (B.coord s (n + 1)) :=
      lt_of_lt_clamp (hl (n + 2))
    refine ⟨l', ?_, ?_⟩
    · intro n
      rcases n with _ | n
      · exact ordinal_lt_ordinal.1 h0
      · apply ordinal_lt_ordinal.1
        simp only [l', ordinal_toCoord_of_lt (hs n)]
        exact hs n
    · intro w hw _ n
      rcases n with _ | _ | n
      · exact lt_clamp (hl 0) (ordinal_lt_ordinal.2 (hw 0))
      · exact hl 1
      · refine lt_clamp (hl (n + 2)) ?_
        have := ordinal_lt_ordinal.2 (hw (n + 1))
        simpa only [l', ordinal_toCoord_of_lt (hs n)] using this

/-- The lift of `shiftOut` is continuous. -/
theorem continuous_shiftOut : Continuous (B.lift shiftOut B.shiftOut_admissible) := by
  refine B.continuous_lift _ _ ?_ ?_
  · intro z w h n
    rcases n with _ | n
    · exact clamp_mono 0 (ordinal_le_ordinal.2 (h 0))
    · exact clamp_mono _ (ordinal_le_ordinal.2 (h _))
  · intro s l hl
    let l' : Ambient := fun
      | 0 => l 0
      | 1 => zero 1
      | n + 2 => toCoord (n + 2) (ordinal (l (n + 1)))
    have h0 : ordinal (l 0) < ordinal (B.coord s 0) := lt_of_lt_clamp (hl 0)
    have hs (n : ℕ) : ordinal (l (n + 1)) < ordinal (B.coord s (n + 2)) :=
      lt_of_lt_clamp (hl (n + 1))
    refine ⟨l', ?_, ?_⟩
    · intro n
      rcases n with _ | _ | n
      · exact ordinal_lt_ordinal.1 h0
      · apply ordinal_lt_ordinal.1
        simp only [l', zero, ordinal_coordinate]
        exact pos_iff_ne_zero.2 fun h ↦ by
          have := B.uncountable_cof s 1
          rw [h, Ordinal.cof_zero] at this
          exact not_lt_zero this
      · apply ordinal_lt_ordinal.1
        simp only [l', ordinal_toCoord_of_lt (hs n)]
        exact hs n
    · intro w hw _ n
      rcases n with _ | n
      · exact lt_clamp (hl 0) (ordinal_lt_ordinal.2 (hw 0))
      · refine lt_clamp (hl (n + 1)) ?_
        have := ordinal_lt_ordinal.2 (hw (n + 2))
        simpa only [l', ordinal_toCoord_of_lt (hs n)] using this

end Model

/-- A coordinate at most `cap m` is unchanged by clamping. -/
theorem clamp_ordinal {m : ℕ} {v : Coordinate m} (h : ordinal v ≤ cap m) :
    clamp m (ordinal v) = v :=
  ordinal_injective (by simp [h])

/-- Clamped values are at most the distinguished point. -/
theorem clamp_le_star (m : ℕ) (v : Ordinal.{0}) : clamp m v ≤ star m := by
  rw [← ordinal_le_ordinal, ordinal_clamp, ordinal_star]
  exact min_le_right _ _

/-- Clamping a value at most `ω₂` to a coordinate `m ≥ 1` does not change it. -/
theorem ordinal_clamp_succ {m : ℕ} {v : Ordinal.{0}} (h : v ≤ ω_ 2) :
    ordinal (clamp (m + 1) v) = v := by
  simp [cap, h]

/-- Coordinate bounds by the distinguished point, as ordinals. -/
theorem ordinal_le_cap_of_le_star {m : ℕ} {v : Coordinate m} (h : v ≤ star m) :
    ordinal v ≤ cap m := by
  simpa using ordinal_le_ordinal.2 h

namespace Model

variable {S : Type*} [TopologicalSpace S] (B : Model S)

/-- In a model, the distinguished point is an accumulation point of its own orbit under the
homeomorphism group. -/
theorem exists_homeomorph_near (x : S) (hx : B.coord x = star) (V : Set S) (hV : IsOpen V)
    (hxV : x ∈ V) : ∃ y ∈ V, y ≠ x ∧ ∃ e : S ≃ₜ S, e x = y := by
  obtain ⟨a, ha, haV⟩ := B.exists_box hV hxV
  rw [hx] at ha haV
  set β : Ordinal.{0} := ordinal (a 1) + ω₁ with hβdef
  have ha1 : ordinal (a 1) < ω_ 2 := by
    simpa [cap] using ordinal_lt_ordinal.2 (ha 1)
  have hβ2 : β < ω_ 2 :=
    Ordinal.isPrincipal_add_omega 2 ha1 (Ordinal.omega_lt_omega.2 (by norm_num))
  have hβc : ℵ₀ < β.cof := by
    rw [hβdef, Ordinal.cof_add _ (Ordinal.omega_pos 1).ne', Cardinal.cof_omega_one]
    exact Cardinal.aleph0_lt_aleph_one
  have hβ1 : ordinal (clamp 1 β) = β := ordinal_clamp_succ hβ2.le
  have ha1β : ordinal (a 1) < β := lt_add_of_pos_right _ (Ordinal.omega_pos 1)
  let c : Ambient := fun
    | 0 => zero 0
    | n + 1 => clamp (n + 1) β
  let b : Ambient := fun
    | 0 => zero 0
    | 1 => a 1
    | n + 2 => clamp (n + 2) β
  let U := B.box c star
  let W := B.box b (shiftIn β star)
  let f := B.lift (shiftIn β) (B.shiftIn_admissible hβc)
  let g := B.lift shiftOut B.shiftOut_admissible
  have hcf (z : S) : B.coord (f z) = shiftIn β (B.coord z) := B.coord_lift _ _ z
  have hcg (z : S) : B.coord (g z) = shiftOut (B.coord z) := B.coord_lift _ _ z
  have hc (n : ℕ) : ordinal (c (n + 1)) = β := ordinal_clamp_succ hβ2.le
  have hb (n : ℕ) : ordinal (b (n + 2)) = β := ordinal_clamp_succ hβ2.le
  have hpos (z : S) (n : ℕ) : zero n < B.coord z n := by
    rw [← ordinal_lt_ordinal, zero, ordinal_coordinate]
    exact pos_iff_ne_zero.2 fun h ↦ by
      have := B.uncountable_cof z n
      rw [h, Ordinal.cof_zero] at this
      exact not_lt_zero this
  -- Points of `W` have `β` in coordinate `1`.
  have hW1 : ∀ w ∈ W, ordinal (B.coord w 1) = β := by
    intro w hw
    have h₁ := ordinal_lt_ordinal.2 (hw 1).1
    have h₂ := ordinal_le_ordinal.2 (hw 1).2
    simp only [b, shiftIn, hβ1] at h₁ h₂
    exact eq_add_omegaOne h₁ h₂ (B.uncountable_cof w 1)
  have hWle : ∀ w ∈ W, ∀ n, B.coord w n ≤ star n := fun w hw n ↦ by
    have := (hw n).2
    rcases n with _ | _ | n
    · exact this.trans (clamp_le_star _ _)
    · exact this.trans (clamp_le_star _ _)
    · exact this.trans (clamp_le_star _ _)
  have hmapsf : MapsTo f U W := by
    intro z hz n
    rw [hcf]
    rcases n with _ | _ | n
    · refine ⟨?_, clamp_mono 0 (ordinal_le_ordinal.2 (hz 0).2)⟩
      rw [show shiftIn β (B.coord z) 0 = B.coord z 0 from
        clamp_ordinal (ordinal_le_cap_of_le_star (hz 0).2)]
      exact (hz 0).1
    · exact ⟨ordinal_lt_ordinal.1 (by simpa [shiftIn, hβ1] using ha1β), le_rfl⟩
    · refine ⟨?_, clamp_mono _ (ordinal_le_ordinal.2 (hz _).2)⟩
      apply ordinal_lt_ordinal.1
      have h₁ := ordinal_lt_ordinal.2 (hz (n + 1)).1
      rw [hc] at h₁
      simp only [shiftIn, hb, ordinal_clamp_succ ((ordinal_le_cap_of_le_star (hz (n + 1)).2).trans
        (cap_le_two _))]
      exact h₁
  have hmapsg : MapsTo g W U := by
    intro w hw n
    rw [hcg]
    rcases n with _ | n
    · refine ⟨?_, clamp_le_star _ _⟩
      rw [show shiftOut (B.coord w) 0 = B.coord w 0 from
        clamp_ordinal (ordinal_le_cap_of_le_star (hWle w hw 0))]
      exact (hw 0).1
    · refine ⟨?_, clamp_le_star _ _⟩
      apply ordinal_lt_ordinal.1
      have h₁ := ordinal_lt_ordinal.2 (hw (n + 2)).1
      rw [hb] at h₁
      simp only [shiftOut, hc, ordinal_clamp_succ ((ordinal_le_cap_of_le_star
        (hWle w hw (n + 2))).trans (cap_le_two _))]
      exact h₁
  have hgf : ∀ z ∈ U, g (f z) = z := by
    intro z hz
    apply B.injective
    rw [hcg, hcf]
    funext n
    apply ordinal_injective
    rcases n with _ | n
    · simp only [shiftOut, shiftIn, ordinal_clamp, min_assoc, min_self]
      exact min_eq_left (ordinal_le_cap_of_le_star (hz 0).2)
    · have h := (ordinal_le_cap_of_le_star (hz (n + 1)).2).trans (cap_le_two _)
      simp only [shiftOut, shiftIn, ordinal_clamp_succ h]
  have hfg : ∀ w ∈ W, f (g w) = w := by
    intro w hw
    apply B.injective
    rw [hcf, hcg]
    funext n
    apply ordinal_injective
    rcases n with _ | _ | n
    · simp only [shiftOut, shiftIn, ordinal_clamp, min_assoc, min_self]
      exact min_eq_left (ordinal_le_cap_of_le_star (hWle w hw 0))
    · simp only [shiftIn, hβ1, hW1 w hw]
    · have h := (ordinal_le_cap_of_le_star (hWle w hw (n + 2))).trans (cap_le_two _)
      simp only [shiftOut, shiftIn, ordinal_clamp_succ h]
  have hdisj : Disjoint U W := by
    refine disjoint_left.2 fun z hzU hzW ↦ ?_
    have h₁ := ordinal_lt_ordinal.2 (hzU 1).1
    rw [hc, hW1 z hzW] at h₁
    exact h₁.false
  have hxU : x ∈ U := by
    intro n
    rw [hx]
    refine ⟨?_, le_rfl⟩
    rcases n with _ | n
    · exact hpos x 0 |>.trans_le (by rw [hx])
    · apply ordinal_lt_ordinal.1
      rw [hc, ordinal_star]
      simpa [cap] using hβ2
  obtain ⟨σ, hσ⟩ := HomeoGroups.exists_homeomorph_swap (B.isClopen_box _ _) (B.isClopen_box _ _)
    hdisj (B.continuous_shiftIn hβc).continuousOn B.continuous_shiftOut.continuousOn hmapsf
    hmapsg hgf hfg
  refine ⟨f x, haV fun n ↦ ?_, fun h ↦ ?_, σ, hσ x hxU⟩
  · rw [hcf, hx]
    rcases n with _ | _ | n
    · simpa only [shiftIn, clamp_ordinal (le_of_eq (ordinal_star 0))] using
        ⟨ha 0, le_rfl⟩
    · refine ⟨ordinal_lt_ordinal.1 (by simpa [shiftIn, hβ1] using ha1β), clamp_le_star _ _⟩
    · have hs : clamp (n + 2) (ordinal (star (n + 1))) = star (n + 2) :=
        ordinal_injective (by simp [cap])
      simp only [shiftIn, hs]
      exact ⟨ha (n + 2), le_rfl⟩
  · have h1 := congrArg (fun z : S ↦ ordinal (B.coord z 1)) h
    simp only [hcf, hx, shiftIn, hβ1, ordinal_star] at h1
    exact hβ2.ne (by simpa [cap] using h1)

end Model

/-! ### Rudin's Dowker space and its realcompactification -/

/-- The cofinality of an ordinal at most `ω₂` is below `ℵ₃`. -/
theorem cof_lt_aleph_three {v : Ordinal.{0}} (h : v ≤ ω_ 2) : v.cof < ℵ_ 3 := by
  refine (Ordinal.cof_le_card v).trans_lt ?_
  refine (Ordinal.card_le_card h).trans_lt ?_
  rw [Ordinal.card_omega]
  exact Cardinal.aleph_lt_aleph.2 (by exact_mod_cast (by norm_num : (2 : ℕ) < 3))

/-- Rudin's Dowker space as a model. -/
def dowkerModel : Model RudinDowker.Space where
  coord := RudinDowker.Space.coord
  injective _ _ h := RudinDowker.Space.ext h
  isClopen_box := RudinDowker.isClopen_box
  exists_box hV hx :=
    let ⟨l, hl, hs⟩ := RudinDowker.exists_box_self_subset hV hx
    ⟨l, fun n ↦ (hl n).1, hs⟩
  uncountable_cof := RudinDowker.uncountable_cofinality
  realize a ha := ⟨⟨a, 3, fun n ↦ ⟨(ha n).1, cof_lt_aleph_three (ha n).2⟩⟩, rfl⟩

/-- Rudin's realcompactification as a model. -/
def realcompactificationModel : Model RudinRealcompactification.Space where
  coord := RudinRealcompactification.Space.coord
  injective _ _ h := RudinRealcompactification.Space.ext h
  isClopen_box := RudinRealcompactification.isClopen_box
  exists_box hV hx :=
    let ⟨l, hl, hs⟩ := RudinRealcompactification.exists_box_self_subset hV hx
    ⟨l, fun n ↦ (hl n).1, hs⟩
  uncountable_cof := RudinRealcompactification.Space.cofinalities
  realize a ha := ⟨⟨a, fun n ↦ (ha n).1⟩, rfl⟩

end TopologyByExample.RudinBox

namespace TopologyByExample.RudinDowker

open RudinBox

/-- The point of Rudin's Dowker space with `ω₁` in coordinate `0` and `ω₂` elsewhere. -/
def starPoint : Space :=
  ⟨star, 3, fun n ↦ ⟨by simpa using aleph0_lt_cof_cap n,
    cof_lt_aleph_three (by simpa using cap_le_two n)⟩⟩

/-- Compact subsets are finite, since the space is a `T₁` P-space. -/
instance : AnticompactSpace Space := anticompactSpace_of_pSpace_of_t1Space

/-- The homeomorphism group of Rudin's Dowker space is not a topological group in the
compact-open topology. -/
theorem not_compactOpenHomeoGroup : ¬ CompactOpenHomeoGroup Space :=
  HomeoGroups.not_compactOpenHomeoGroup_of_anticompact_accPt_orbit starPoint
    (dowkerModel.exists_homeomorph_near starPoint rfl)

end TopologyByExample.RudinDowker

namespace TopologyByExample.RudinRealcompactification

open RudinBox

/-- The point of Rudin's realcompactification with `ω₁` in coordinate `0` and `ω₂` elsewhere. -/
def starPoint : Space :=
  ⟨star, fun n ↦ by simpa using aleph0_lt_cof_cap n⟩

/-- Compact subsets are finite, since the space is a `T₁` P-space. -/
instance : AnticompactSpace Space := anticompactSpace_of_pSpace_of_t1Space

/-- The homeomorphism group of Rudin's realcompactification is not a topological group in the
compact-open topology. -/
theorem not_compactOpenHomeoGroup : ¬ CompactOpenHomeoGroup Space :=
  HomeoGroups.not_compactOpenHomeoGroup_of_anticompact_accPt_orbit starPoint
    (realcompactificationModel.exists_homeomorph_near starPoint rfl)

end TopologyByExample.RudinRealcompactification
