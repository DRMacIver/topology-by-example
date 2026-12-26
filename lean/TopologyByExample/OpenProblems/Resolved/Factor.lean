/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniversalClass
public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.ContinuousMap.Ordered
import Mathlib.Topology.UniformSpace.Real
import Mathlib.Topology.Order.Lattice

/-!
# A factorization theorem

Let `S` be a space and let `Q` and `M` be subsets of `S`. Assume that each finite cover of `S` by
cozero sets has a finite family of sets `W j` which covers `Q`, is of order at most `n + 1` at
the points of `M`, and is a refinement on `M`, where each `W j` is a union of `τ` cozero sets.
Then there are a compact Hausdorff space `T` of weight at most `τ` and a map of `S` onto a dense
subset of `T` through which `τ` given functions factor, such that the images of `Q` and `M` have
the same property for all finite open covers of `T`.

This is the method of Mardešić's factorization theorem. We close a set of functions under countably
many operations and under the choice of the functions which define the sets `W j`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace unitInterval
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.Factor

/-! ### Closing off under operations on lists -/

/-- The stages of the construction. -/
def stage {A : Type} (A₀ : Set A) (op : List A → Set A) : ℕ → Set A
  | 0 => A₀
  | n + 1 => stage A₀ op n ∪ ⋃ L : List (stage A₀ op n), op (L.map (↑))

theorem exists_closed {A : Type} {τ : Cardinal.{0}} (hτ : ℵ₀ ≤ τ) (A₀ : Set A) (h₀ : #A₀ ≤ τ)
    (op : List A → Set A) (h : ∀ L, #(op L) ≤ τ) :
    ∃ G : Set A, A₀ ⊆ G ∧ #G ≤ τ ∧ ∀ L : List A, (∀ a ∈ L, a ∈ G) → op L ⊆ G := by
  have hm : Monotone (stage A₀ op) := monotone_nat_of_le_succ fun _ ↦ subset_union_left
  have h1 : ∀ n, #(stage A₀ op n) ≤ τ := by
    intro n
    induction n with
    | zero => exact h₀
    | succ n ih =>
      refine (Cardinal.mk_union_le _ _).trans (Cardinal.add_le_of_le hτ ih ?_)
      refine (Cardinal.mk_iUnion_le _).trans ?_
      exact (mul_le_mul' ((Cardinal.mk_list_le_max _).trans (max_le hτ ih))
        (ciSup_le' fun L ↦ h _)).trans (Cardinal.mul_eq_self hτ).le
  refine ⟨⋃ n, stage A₀ op n, subset_iUnion (stage A₀ op) 0, ?_, fun L hL a ha ↦ ?_⟩
  · refine (Cardinal.mk_iUnion_le _).trans ((mul_le_mul' (?_ : _ ≤ τ)
      (ciSup_le' fun n ↦ h1 n)).trans (Cardinal.mul_eq_self hτ).le)
    rwa [Cardinal.mk_nat]
  · have key : ∀ L : List A, (∀ a ∈ L, a ∈ ⋃ n, stage A₀ op n) →
        ∃ n, ∀ a ∈ L, a ∈ stage A₀ op n := by
      intro L
      induction L with
      | nil => exact fun _ ↦ ⟨0, fun a ha ↦ by cases ha⟩
      | cons b L ih =>
        intro hL
        obtain ⟨n, hn⟩ := ih fun a ha ↦ hL a (List.mem_cons_of_mem b ha)
        obtain ⟨m, hm'⟩ := mem_iUnion.1 (hL b List.mem_cons_self)
        refine ⟨max n m, fun a ha ↦ ?_⟩
        rcases List.mem_cons.1 ha with rfl | ha
        · exact hm (le_max_right n m) hm'
        · exact hm (le_max_left n m) (hn a ha)
    obtain ⟨n, hn⟩ := key L hL
    lift L to List (stage A₀ op n) using hn
    exact mem_iUnion.2 ⟨n + 1, .inr (mem_iUnion.2 ⟨L, ha⟩)⟩

/-! ### Operations on functions -/

variable {S : Type} [TopologicalSpace S]

/-- The function `r f + s`, truncated to the unit interval. -/
noncomputable def aff (f : C(S, I)) (r s : ℚ) : C(S, I) :=
  ⟨fun x ↦ projIcc 0 1 zero_le_one (r * (f x : ℝ) + s), by fun_prop⟩

theorem aff_pos {f : C(S, I)} {r s : ℚ} {x : S} : 0 < aff f r s x ↔ 0 < r * (f x : ℝ) + s := by
  change (0 : I) < projIcc 0 1 zero_le_one _ ↔ _
  rw [← Subtype.coe_lt_coe, coe_projIcc]
  simp

/-- The basic operations. -/
noncomputable def pieces : List C(S, I) → Set C(S, I)
  | [] => {ContinuousMap.const S 1}
  | [f] => range fun p : ℚ × ℚ ↦ aff f p.1 p.2
  | [f, g] => {f ⊓ g}
  | _ => ∅

theorem countable_pieces (L : List C(S, I)) : (pieces L).Countable := by
  rcases L with _ | ⟨f, _ | ⟨g, _ | ⟨h, L⟩⟩⟩
  · exact countable_singleton _
  · exact countable_range _
  · exact countable_singleton _
  · exact countable_empty

/-! ### The factor -/

/-- The evaluation map. -/
def ev (G : Set C(S, I)) (x : S) : G → I := fun g ↦ (g : C(S, I)) x

/-- The compact space defined by a set of functions. -/
abbrev Fac (G : Set C(S, I)) : Type := closure (range (ev G))

/-- The canonical map to the compact space. -/
def toFac (G : Set C(S, I)) (x : S) : Fac G := ⟨ev G x, subset_closure ⟨x, rfl⟩⟩

/-- The function on the compact space. -/
def hat {G : Set C(S, I)} (g : G) (t : Fac G) : I := t.val g

variable {G : Set C(S, I)}

@[simp]
theorem hat_toFac (g : G) (x : S) : hat g (toFac G x) = (g : C(S, I)) x := rfl

theorem continuous_hat (g : G) : Continuous (hat g) :=
  (continuous_apply g).comp continuous_subtypeVal

theorem continuous_toFac : Continuous (toFac G) :=
  (continuous_pi fun g : G ↦ g.val.continuous).subtype_mk _

theorem denseRange_toFac : DenseRange (toFac G) := by
  rw [DenseRange, Subtype.dense_iff]
  rintro t ht
  refine closure_mono ?_ ht
  rintro _ ⟨x, rfl⟩
  exact ⟨_, ⟨x, rfl⟩, rfl⟩

/-- An identity between continuous functions holds on the factor if it holds on `S`. -/
theorem eq_of_toFac {f g : Fac G → I} (hf : Continuous f) (hg : Continuous g)
    (h : ∀ x, f (toFac G x) = g (toFac G x)) (t : Fac G) : f t = g t :=
  congrFun (denseRange_toFac.equalizer hf hg (funext h)) t

theorem exists_one (hG : ∀ L : List C(S, I), (∀ a ∈ L, a ∈ G) → pieces L ⊆ G) :
    ∃ g : G, ∀ t, hat g t = 1 := by
  refine ⟨⟨_, hG [] (fun _ h ↦ by cases h) (mem_singleton _)⟩, eq_of_toFac (continuous_hat _)
    continuous_const fun x ↦ rfl⟩

theorem exists_inf (hG : ∀ L : List C(S, I), (∀ a ∈ L, a ∈ G) → pieces L ⊆ G) (f g : G) :
    ∃ h : G, ∀ t, 0 < hat h t ↔ 0 < hat f t ∧ 0 < hat g t := by
  refine ⟨⟨_, hG [f, g] (fun a ha ↦ ?_) (mem_singleton _)⟩, fun t ↦ ?_⟩
  · rcases List.mem_cons.1 ha with rfl | ha
    · exact f.property
    · exact List.mem_singleton.1 ha ▸ g.property
  · rw [← lt_inf_iff]
    exact iff_of_eq (congrArg _ (eq_of_toFac (continuous_hat _)
      ((continuous_hat f).inf (continuous_hat g)) (fun x ↦ rfl) t))

theorem exists_aff (hG : ∀ L : List C(S, I), (∀ a ∈ L, a ∈ G) → pieces L ⊆ G) (f : G) (r s : ℚ) :
    ∃ h : G, ∀ t, 0 < hat h t ↔ 0 < r * (hat f t : ℝ) + s := by
  refine ⟨⟨_, hG [f] (fun a ha ↦ List.mem_singleton.1 ha ▸ f.property) ⟨(r, s), rfl⟩⟩, fun t ↦ ?_⟩
  have h1 : Continuous fun t ↦ projIcc (0 : ℝ) 1 zero_le_one (r * (hat f t : ℝ) + s) := by
    have := continuous_hat f
    fun_prop
  rw [eq_of_toFac (continuous_hat _) h1 (fun x ↦ rfl) t, ← Subtype.coe_lt_coe, coe_projIcc]
  simp

/-- The cozero sets of the functions of the closed set form a base. -/
theorem exists_hat (hG : ∀ L : List C(S, I), (∀ a ∈ L, a ∈ G) → pieces L ⊆ G) {O : Set (Fac G)}
    (hO : IsOpen O) {t : Fac G} (ht : t ∈ O) : ∃ g : G, 0 < hat g t ∧ {s | 0 < hat g s} ⊆ O := by
  classical
  obtain ⟨O', hO', rfl⟩ := isOpen_induced_iff.1 hO
  obtain ⟨F, u, hu, hF⟩ := isOpen_pi_iff.1 hO' _ ht
  have key : ∀ F : Finset G, (∀ a ∈ F, IsOpen (u a) ∧ t.val a ∈ u a) →
      ∃ g : G, 0 < hat g t ∧ ∀ s, 0 < hat g s → ∀ a ∈ F, s.val a ∈ u a := by
    intro F
    induction F using Finset.induction_on with
    | empty =>
      obtain ⟨g, hg⟩ := exists_one hG
      exact fun _ ↦ ⟨g, by rw [hg]; exact zero_lt_one, fun s _ a ha ↦ by simp at ha⟩
    | insert a F _ ih =>
      intro hF
      obtain ⟨g, hg, hg'⟩ := ih fun b hb ↦ hF b (Finset.mem_insert_of_mem hb)
      obtain ⟨h1, h2⟩ := hF a (Finset.mem_insert_self a F)
      obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 h1 _ h2
      obtain ⟨p, hp, hp'⟩ := exists_rat_btwn (sub_lt_self (t.val a : ℝ) hε)
      obtain ⟨q, hq, hq'⟩ := exists_rat_btwn (lt_add_of_pos_right (t.val a : ℝ) hε)
      obtain ⟨f1, hf1⟩ := exists_aff hG a 1 (-p)
      obtain ⟨f2, hf2⟩ := exists_aff hG a (-1) q
      obtain ⟨f3, hf3⟩ := exists_inf hG f1 f2
      obtain ⟨f, hf⟩ := exists_inf hG f3 g
      refine ⟨f, (hf t).2 ⟨(hf3 t).2 ⟨(hf1 t).2 ?_, (hf2 t).2 ?_⟩, hg⟩, fun s hs b hb ↦ ?_⟩
      · change (0 : ℝ) < _ * (t.val a : ℝ) + _
        push_cast
        linarith
      · change (0 : ℝ) < _ * (t.val a : ℝ) + _
        push_cast
        linarith
      · obtain ⟨h3, h4⟩ := (hf s).1 hs
        rcases Finset.mem_insert.1 hb with rfl | hb
        · obtain ⟨h5, h6⟩ := (hf3 s).1 h3
          have h5 := (hf1 s).1 h5
          have h6 := (hf2 s).1 h6
          change (0 : ℝ) < _ * (s.val b : ℝ) + _ at h5 h6
          push_cast at h5 h6
          refine hball ?_
          rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt]
          constructor <;> linarith
        · exact hg' s h4 b hb
  obtain ⟨g, hg, hg'⟩ := key F hu
  exact ⟨g, hg, fun s hs ↦ hF fun a ha ↦ hg' s hs a ha⟩

/-- The factorization theorem. -/
theorem exists_factor {J : Type} {τ : Cardinal.{0}} (hτ : ℵ₀ ≤ τ) (hJ : #J ≤ τ)
    (A₀ : Set C(S, I)) (h₀ : #A₀ ≤ τ) (n : ℕ) (Q M : Set S)
    (H : ∀ L : List C(S, I), (∀ x, ∃ f ∈ L, 0 < f x) → ∃ (m : ℕ) (g : Fin m → J → C(S, I)),
      (∀ j, ∃ f ∈ L, ∀ x ∈ M, ∀ γ, 0 < g j γ x → 0 < f x) ∧ (∀ x ∈ Q, ∃ j γ, 0 < g j γ x) ∧
      ∀ x ∈ M, {j | ∃ γ, 0 < g j γ x}.ncard ≤ n + 1) :
    ∃ (T : Type) (_ : TopologicalSpace T) (q : S → T), CompactSpace T ∧ T2Space T ∧
      topWeight T ≤ τ ∧ Continuous q ∧ DenseRange q ∧
      (∀ f ∈ A₀, ∃ f' : T → I, Continuous f' ∧ ∀ x, f' (q x) = f x) ∧
      ∀ (k : ℕ) (O : Fin k → Set T), (∀ i, IsOpen (O i)) → ⋃ i, O i = univ →
        ∃ (m : ℕ) (W : Fin m → Set T), (∀ j, IsOpen (W j) ∧ ∃ i, ∃ U : Set T, closure U ⊆ O i ∧
          ∀ x ∈ M, q x ∈ W j → q x ∈ U) ∧ (∀ x ∈ Q, ∃ j, q x ∈ W j) ∧
          ∀ x ∈ M, {j | q x ∈ W j}.ncard ≤ n + 1 := by
  classical
  choose! m g h1 h2 h3 using H
  obtain ⟨G, hG₀, hGc, hG⟩ := exists_closed hτ A₀ h₀
    (fun L ↦ pieces L ∪ range fun p : Fin (m L) × J ↦ g L p.1 p.2) fun L ↦ by
      refine (Cardinal.mk_union_le _ _).trans (Cardinal.add_le_of_le hτ
        ((Cardinal.le_aleph0_iff_set_countable.2 (countable_pieces L)).trans hτ)
        (Cardinal.mk_range_le.trans ?_))
      rw [Cardinal.mk_prod]
      simp only [Cardinal.lift_id]
      exact (mul_le_mul' ((Cardinal.lt_aleph0_of_finite _).le.trans hτ) hJ).trans
        (Cardinal.mul_eq_self hτ).le
  have hG1 : ∀ L : List C(S, I), (∀ a ∈ L, a ∈ G) → pieces L ⊆ G := fun L hL ↦
    subset_union_left.trans (hG L hL)
  have hcomp : CompactSpace (Fac G) := isCompact_iff_compactSpace.1 isClosed_closure.isCompact
  refine ⟨Fac G, inferInstance, toFac G, hcomp, inferInstance, ?_, continuous_toFac,
    denseRange_toFac, fun f hf ↦ ⟨hat ⟨f, hG₀ hf⟩, continuous_hat _, fun x ↦ rfl⟩,
    fun k O hO hOc ↦ ?_⟩
  · refine UniversalT0.topWeight_le_of_base hGc (B := fun g : G ↦ {s | 0 < hat g s})
      (fun g ↦ isOpen_lt continuous_const (continuous_hat g)) fun t U hU ht ↦ exists_hat hG1 hU ht
  · have hloc : ∀ t : Fac G, ∃ f : G, 0 < hat f t ∧ ∃ i, closure {s | 0 < hat f s} ⊆ O i := by
      intro t
      obtain ⟨i, hi⟩ := mem_iUnion.1 (hOc ▸ mem_univ t : t ∈ ⋃ i, O i)
      obtain ⟨V, hV, hVc, hVO⟩ := exists_mem_nhds_isClosed_subset ((hO i).mem_nhds hi)
      obtain ⟨V', hV', hV'o, ht⟩ := mem_nhds_iff.1 hV
      obtain ⟨f, hf, hf'⟩ := exists_hat hG1 hV'o ht
      exact ⟨f, hf, i, (closure_minimal (hf'.trans hV') hVc).trans hVO⟩
    choose f hf i hi using hloc
    obtain ⟨F, hF⟩ := isCompact_univ.elim_nhds_subcover (fun t ↦ {s | 0 < hat (f t) s})
      fun t _ ↦ (isOpen_lt continuous_const (continuous_hat _)).mem_nhds (hf t)
    let L : List C(S, I) := F.toList.map fun t ↦ (f t).val
    have hL : ∀ a ∈ L, a ∈ G := by
      intro a ha
      obtain ⟨t, -, rfl⟩ := List.mem_map.1 ha
      exact (f t).property
    have hLc : ∀ x, ∃ a ∈ L, 0 < a x := fun x ↦ by
      obtain ⟨t, ht, hx⟩ := mem_iUnion₂.1 (hF.2 (mem_univ (toFac G x)))
      exact ⟨_, List.mem_map.2 ⟨t, Finset.mem_toList.2 ht, rfl⟩, hx⟩
    have hg : ∀ j γ, g L j γ ∈ G := fun j γ ↦ hG L hL (.inr ⟨(j, γ), rfl⟩)
    refine ⟨m L, fun j ↦ ⋃ γ, {s | 0 < hat ⟨_, hg j γ⟩ s}, fun j ↦ ⟨isOpen_iUnion fun γ ↦
      isOpen_lt continuous_const (continuous_hat _), ?_⟩, fun x hx ↦ ?_, fun x hx ↦ ?_⟩
    · obtain ⟨a, ha, h⟩ := h1 L hLc j
      obtain ⟨t, -, rfl⟩ := List.mem_map.1 ha
      refine ⟨i t, _, hi t, fun x hx hxW ↦ ?_⟩
      obtain ⟨γ, hγ⟩ := mem_iUnion.1 hxW
      exact h x hx γ hγ
    · obtain ⟨j, γ, h⟩ := h2 L hLc x hx
      exact ⟨j, mem_iUnion.2 ⟨γ, h⟩⟩
    · exact (congrArg Set.ncard (Set.ext fun j ↦ mem_iUnion)).trans_le (h3 L hLc x hx)

end TopologyByExample.OpenProblems.Resolved.Factor
