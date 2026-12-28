/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CubeBeta.Layers.Limits
public import TopologyByExample.Spaces.CubeBeta.Layers.Sequences
public import TopologyByExample.Spaces.CubeBeta.Layers.Structure
public import TopologyByExample.Spaces.CubeBeta.Layers.OrbitBounds
public import TopologyByExample.Spaces.CubeBeta.Layers.Symmetries
import Mathlib.Order.Filter.AtTopBot.Archimedean
import Mathlib.Tactic.FinCases

/-!
# The intrinsic point types and the failure of coherence

In the crossing case, identify five invariant sets of points. Sufficient
symmetry gives exactly five orbits. A suitable pair of crossing limits
obstructs coherence.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CubeBeta.Layers

/-! ## Failure of coherence for the crossing construction

Choose nested small domains and a sequence of total assignments which
eventually agrees with the centre on every coordinate of the larger
domain but always disagrees somewhere on the smaller one. The restrictions
in a higher level converge to both lower points. No point specializes to
both, so the private leaves witness failure of coherence.
-/

section

open Set Filter Topology Function

namespace Core

open Piece

variable {P : Setup} {x y : Core P}

theorem extends_of_specializes (h : x ⤳ y) : y.piece ≤ x.piece := by
  have h' (b : P.B) (hb : b ∈ y.piece.dom) : x.piece.Match y.piece {b} :=
    h.mem_open (cyl_open _ _) (match_self (by simpa))
  exact ⟨fun b hb ↦ (h' b hb b (Finset.mem_singleton_self _)).1,
    fun b hb ↦ (h' b hb b (Finset.mem_singleton_self _)).2.2.symm⟩

theorem cross_eq (hs : P.style = .cross) (h : x ⤳ y) : x = y := by
  have he := extends_of_specializes h
  cases y with
  | tip t =>
    cases x with
    | tip u => exact congrArg tip (full_injective (full_maximal he))
    | node n _ => exact (lt_irrefl n (h.mem_open (above_open n) trivial)).elim
  | node n p =>
    obtain ⟨q, hq, rfl⟩ := cone_cross hs (h.mem_open (cone_open _ _) (self_cone n p))
      fun hn ↦ hn.symm.not_le he
    exact congrArg _ (le_antisymm hq he)

/-- Restrictions in the next level converge to the given joint. -/
private theorem next_convergence (hs : P.style = .cross) {D E : P.d.family}
    (hD : D.val ⊆ E.val) {t : P.T} {u : ℕ → P.T}
    (hc : ∀ i, (full (u i)).Clash (cut t D))
    (hm : ∀ F : Finset P.B, (F : Set P.B) ⊆ E.val →
      ∀ᶠ i in atTop, (full (u i)).Match (full t) F) :
    Tendsto (fun i ↦ node 1 (cut (u i) E)) atTop (𝓝 (node 0 (cut t D))) := by
  apply tendsto_row
  · refine Eventually.of_forall fun i ↦ .inr ⟨hs, show (0 : ℤ) < 1 by decide, ?_⟩
    obtain ⟨b, _, hb, hn⟩ := hc i
    exact ⟨b, hD hb, hb, fun he ↦ hn ((cut_val (u i) E (hD hb)).symm.trans he)⟩
  intro F hF
  have hf : (F : Set P.B) ⊆ E.val := hF.trans hD
  filter_upwards [hm F hf] with i hi
  exact ((match_of_le (cut_le (u i) E) hf).trans hi).trans (match_of_le (cut_le t D) hF).symm

theorem crossing_limits (hs : P.style = .cross)
    {D : P.d.family} {t : P.T}
    (h : ∀ F : Finset P.B, ∃ u : P.T,
      (full u).Match (full t) F ∧ (full u).Clash (cut t D)) :
    ¬CoherentSpace (Space P) := by
  have hd := P.d.small _ D.property
  obtain ⟨b, hb⟩ := P.outside hd
  obtain ⟨E', he', hs'⟩ := P.d.extend _ (hd.insert b)
  let E : P.d.family := ⟨E', he'⟩
  have hD : D.val ⊆ E.val := fun _ hx ↦ hs' (mem_insert_of_mem _ hx)
  have hn : node 0 (cut t D) ≠ node 0 (cut t E) := by
    intro he
    have he' : D.val = E.val := congrArg dom (node.inj he).2
    exact hb (he'.symm ▸ (show b ∈ E.val from hs' (mem_insert _ _)))
  obtain ⟨f, _, hf⟩ := exhaust (P.d.small _ E.property)
  choose u hu hc using fun i ↦ h (f i)
  have hm (F : Finset P.B) (hF : (F : Set P.B) ⊆ E.val) :
      ∀ᶠ i in atTop, (full (u i)).Match (full t) F :=
    (hf F hF).mono fun i hi ↦ (hu i).down hi
  let v (i : ℕ) : joints P := ⟨_, cut_joint 1 (u i) E⟩
  refine Leaves.separate_limits (u := v) ?_ (next_convergence hs hD hc hm)
    (next_convergence hs Subset.rfl (fun i ↦ ((hc i).symm.mono (cut_mono t hD)).symm) hm)
  rintro ⟨z, hz, hz'⟩
  exact hn ((cross_eq hs hz).symm.trans (cross_eq hs hz'))

end Core

end

/-! ## Intrinsic types in the crossing construction

An isolated point is either attached privately to a joint or specializes
to every nonisolated point. This distinguishes the hub and identifies
the joints. Of the other nonisolated points, precisely the upper points
admit convergent injective sequences.
-/

section

open Filter Set Topology Function Cardinal

section

variable {X : Type} [TopologicalSpace X]

/-- Specialization to every nonisolated point. -/
def universal (x : X) := ∀ y, ¬IsOpen {y} → x ⤳ y

/-- Existence of a private isolated point specializing to this point. -/
def attached (x : X) := ∃ y, IsOpen {y} ∧ ¬universal y ∧ y ⤳ x

/-- Being the limit of an injective sequence. -/
def approached (x : X) := ∃ u : ℕ → X, Injective u ∧ Tendsto u atTop (𝓝 x)

private theorem invariant_of_forward {p : X → Prop}
    (f : ∀ (e : X ≃ₜ X) x, p x → p (e x)) (e : X ≃ₜ X) (x : X) :
    p x ↔ p (e x) := ⟨f e x, fun h ↦ by simpa using f e.symm (e x) h⟩

private theorem universal_invariant (e : X ≃ₜ X) (x : X) : universal x ↔ universal (e x) := by
  apply invariant_of_forward _ e x
  intro e x h y hy
  obtain ⟨z, rfl⟩ := e.surjective y
  exact (h z (mt (iso_invariant e z).mp hy)).map e.continuous

private theorem attached_invariant (e : X ≃ₜ X) (x : X) : attached x ↔ attached (e x) := by
  apply invariant_of_forward _ e x
  rintro e x ⟨y, ho, hu, h⟩
  exact ⟨e y, (iso_invariant e y).mp ho, mt (universal_invariant e y).mpr hu, h.map e.continuous⟩

private theorem approached_invariant (e : X ≃ₜ X) (x : X) :
    approached x ↔ approached (e x) := by
  apply invariant_of_forward _ e x
  rintro e x ⟨u, hi, ht⟩
  exact ⟨_, e.injective.comp hi, (e.continuous.tendsto _).comp ht⟩

open Classical in
/-- Orbit invariant taking values zero through four. -/
def tag (x : X) : Fin 5 :=
  if IsOpen {x} then if universal x then 0 else 1
  else if attached x then 2 else if approached x then 3 else 4

theorem tag_invariant (e : X ≃ₜ X) (x : X) : tag x = tag (e x) := by
  by_cases h : IsOpen {x}
  · by_cases hu : universal x
    · simp [tag, h, hu, (iso_invariant e x).mp h, (universal_invariant e x).mp hu]
    simp [tag, h, hu, (iso_invariant e x).mp h, mt (universal_invariant e x).mpr hu]
  have h' := mt (iso_invariant e x).mpr h
  by_cases ha : attached x
  · simp [tag, h, h', ha, (attached_invariant e x).mp ha]
  have ha' := mt (attached_invariant e x).mpr ha
  by_cases ht : approached x
  · simp [tag, h, h', ha, ha', ht, (approached_invariant e x).mp ht]
  simp [tag, h, h', ha, ha', ht, mt (approached_invariant e x).mpr ht]

end

open Piece Core Leaves

variable {P : Setup}

private theorem not_isolated (x : Core P) : ¬IsOpen {(old x : Space P)} :=
  fun h ↦ added_open.mpr h _ rfl

private theorem universal_hub : universal (hub : Space P) := by
  rintro (_ | y | ⟨r, i⟩) h
  · exact (h open_hub).elim
  · exact hub_old y
  exact (h (open_leaf _ _)).elim

private theorem joint_eq (hs : P.style = .cross) {r : joints P} {i : Bool} {x : Core P}
    (h : leaf r i ⤳ old x) : r.val = x :=
  cross_eq hs (specializes_iff_forall_open.mpr fun _ ho hx ↦ h.mem_open (isOpen_grow ho) hx)

private theorem not_universal_leaf (hs : P.style = .cross) (r : joints P) (i : Bool) :
    ¬universal (leaf r i) := by
  obtain ⟨t, _⟩ := r.val.piece.choose_full
  intro h
  exact tip_not_joint t ((joint_eq hs (h _ (not_isolated (tip t)))) ▸ r.property)

private theorem attached_iff (hs : P.style = .cross) (x : Core P) :
    attached (old x : Space P) ↔ x ∈ joints P := by
  constructor
  · rintro ⟨(_ | y | ⟨r, i⟩), ho, hu, h⟩
    · exact (hu universal_hub).elim
    · exact (not_isolated _ ho).elim
    exact joint_eq hs h ▸ r.property
  intro hx
  let r : joints P := ⟨x, hx⟩
  exact ⟨leaf r false, open_leaf .., not_universal_leaf hs r false, leaf_old ..⟩

private theorem tip_approached (t : P.T) : approached (old (tip t) : Space P) := by
  have ht : Tendsto (fun n : ℕ ↦ (n : ℤ)) atTop atTop := tendsto_natCast_atTop_atTop
  refine ⟨_, ?_, (old_embedding.continuous.tendsto _).comp ((copies_tendsto t).comp ht)⟩
  intro i j h
  exact Int.ofNat_inj.mp (node.inj (old.inj h)).1

private theorem full_not_approached (hs : P.style = .cross) (n : ℤ) (t : P.T) :
    ¬approached (old (node n (full t)) : Space P) := by
  rintro ⟨u, hi, ht⟩
  let x := node n (full t)
  have hp := cross_full_constant hs ((project_tendsto x).comp ht)
  have hf : ({hub, old x} : Set (Space P)).Finite := (finite_singleton _).insert _
  have hc := (hf.preimage hi.injOn).compl_mem_cofinite
  rw [Nat.cofinite_eq_atTop] at hc
  obtain ⟨k, hk, hc⟩ := (hp.and hc).exists
  change project x (u k) = x at hk
  change u k ∉ ({hub, old x} : Set (Space P)) at hc
  generalize u k = z at hc hk
  cases z with
  | hub => exact hc (Or.inl rfl)
  | old y => exact hc (Or.inr (congrArg old hk))
  | leaf r i => exact full_not_joint n t ((show r.val = node n (full t) from hk) ▸ r.property)

theorem tag_hub : tag (hub : Space P) = 0 := by simp [tag, open_hub, universal_hub]

theorem tag_leaf (hs : P.style = .cross) (r : joints P) (i : Bool) :
    tag (leaf r i) = 1 := by simp [tag, open_leaf, not_universal_leaf hs]

theorem tag_cut (hs : P.style = .cross) (n : ℤ) (t : P.T) (D : P.d.family) :
    tag (old (node n (cut t D)) : Space P) = 2 := by
  simp [tag, not_isolated, attached_iff hs, cut_joint]

theorem tag_tip (hs : P.style = .cross) (t : P.T) :
    tag (old (tip t) : Space P) = 3 := by
  simp [tag, not_isolated, attached_iff hs, tip_not_joint, tip_approached]

theorem tag_full (hs : P.style = .cross) (n : ℤ) (t : P.T) :
    tag (old (node n (full t)) : Space P) = 4 := by
  simp [tag, not_isolated, attached_iff hs, full_not_joint, full_not_approached hs]

end

/-! ## Exactly five orbits

Assume that coordinate transformations act transitively on pairs consisting
of an upper point and a small domain. The intrinsic types are then precisely
the five homeomorphism orbits of the crossing construction.
-/

section

open Filter Set Topology Function Cardinal

open Piece Core Leaves

variable {P : Setup}

/-- Simultaneous transport of a small domain and a total assignment. -/
def Transitive (P : Setup) : Prop :=
  ∀ (t u : P.T) (D E : P.d.family), ∃ e : Motion P, e.f t = u ∧ e.b '' D.val = E.val

private def rep (t : P.T) (D : P.d.family) : Fin 5 → Space P
  | 0 => hub
  | 1 => leaf ⟨_, cut_joint 0 t D⟩ false
  | 2 => old (node 0 (cut t D))
  | 3 => old (tip t)
  | 4 => old (node 0 (full t))

private theorem tag_rep (hs : P.style = .cross) (t : P.T) (D : P.d.family) (i : Fin 5) :
    tag (rep t D i) = i := by
  fin_cases i
  · exact tag_hub
  · exact tag_leaf hs _ _
  · exact tag_cut hs _ _ _
  · exact tag_tip hs _
  exact tag_full hs _ _

private theorem move_rep (h : Transitive P) (t : P.T) (D : P.d.family) (x : Space P) :
    ∃ (i : Fin 5) (e : Space P ≃ₜ Space P), e x = rep t D i := by
  cases x with
  | hub => exact ⟨0, Homeomorph.refl _, rfl⟩
  | leaf r i =>
    obtain ⟨n, u, E, hr⟩ := joint_form r.property
    obtain ⟨e, he, hd⟩ := h u t E D
    refine ⟨1, e.lift (-n) (Equiv.swap i false), congrArg₂ leaf (Subtype.ext ?_)
      (Equiv.swap_apply_left ..)⟩
    change e.onCore (-n) r.val = node 0 (cut t D)
    rw [hr, Motion.onCore, add_neg_cancel, e.push_cut he hd]
  | old y =>
    cases y with
    | tip u =>
      obtain ⟨e, he, _⟩ := h u t D D
      exact ⟨3, e.lift 0 (Equiv.refl _), congrArg old (congrArg tip he)⟩
    | node n p =>
      rcases p.forms with ⟨u, E, rfl⟩ | ⟨u, rfl⟩
      · obtain ⟨e, he, hd⟩ := h u t E D
        refine ⟨2, e.lift (-n) (Equiv.refl _), congrArg old ?_⟩
        change node (n + -n) (e.push (cut u E)) = node 0 (cut t D)
        rw [add_neg_cancel, e.push_cut he hd]
      obtain ⟨e, he, _⟩ := h u t D D
      refine ⟨4, e.lift (-n) (Equiv.refl _), congrArg old ?_⟩
      change node (n + -n) (e.push (full u)) = node 0 (full t)
      rw [add_neg_cancel, e.push_full, he]

theorem orbit_bijection (hs : P.style = .cross) (h : Transitive P) (t : P.T) :
    Nonempty (Fin 5 ≃ Orbits (Space P)) := by
  obtain ⟨D, hd, _⟩ := P.d.extend _ countable_empty
  let r := rep t ⟨D, hd⟩
  let g := Quotient.mk (homeoOrbitSetoid (Space P)) ∘ r
  refine ⟨Equiv.ofBijective g ⟨?_, ?_⟩⟩
  · intro i j he
    obtain ⟨e, he⟩ : ∃ e : Space P ≃ₜ Space P, e (r i) = r j := Quotient.exact he
    have ht := tag_invariant e (r i)
    rw [he] at ht
    simpa only [r, tag_rep hs] using ht
  intro q
  obtain ⟨i, e, he⟩ := move_rep h t ⟨D, hd⟩ q.out
  refine ⟨i, Eq.trans (Quotient.sound ?_) q.out_eq⟩
  exact ⟨e.symm, e.symm_apply_eq.mpr he.symm⟩

theorem five_orbits (hs : P.style = .cross) (h : Transitive P) (t : P.T) :
    #(Orbits (Space P)) = 5 ∧ FinitelyManyOrbitsSpace (Space P) := by
  obtain ⟨e⟩ := orbit_bijection hs h t
  exact ⟨(mk_congr e.symm).trans (by simp), ⟨Finite.of_surjective _ e.surjective⟩⟩

end

end TopologyByExample.CubeBeta.Layers
