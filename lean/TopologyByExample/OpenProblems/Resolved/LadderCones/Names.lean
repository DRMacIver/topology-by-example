/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.LadderCones.Raise
public import Mathlib.Data.W.Cardinal
public import Mathlib.Order.Interval.Set.Infinite
public import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Every name is captured by a coordinate

A name for a set of tips is a monotone predicate on conditions and tips. There is a set of at
most `2 ^ ω₁` many good coordinates, closed under a function which extends conditions to decide
the name. Hence the name restricted to conditions with coordinates in this set is again
decided densely, and defines a new good coordinate.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.LadderCones

variable {Ω : Type} [Long Ω]

/-! ### Cardinalities -/

theorem infinite_of_nonempty [Nonempty Ω] : Infinite Ω := by
  have : NoMaxOrder Ω := ⟨exists_gt'⟩
  exact NoMaxOrder.infinite

section Card

variable [Nonempty Ω]

theorem card_fun_le {X Y : Type} (hX : #X ≤ #(Par Ω)) (hY : #Y ≤ #Ω) : #(Y → X) ≤ #(Par Ω) := by
  have := infinite_of_nonempty (Ω := Ω)
  rw [mk_arrow, lift_id, lift_id, mk_set] at *
  calc #X ^ #Y ≤ (2 ^ #Ω) ^ #Y := power_le_power_right hX
    _ ≤ (2 ^ #Ω) ^ #Ω := power_le_power_left (power_ne_zero _ two_ne_zero) hY
    _ = 2 ^ #Ω := by rw [← power_mul, mul_eq_self (aleph0_le_mk Ω)]

theorem aleph0_le_par : ℵ₀ ≤ #(Par Ω) := by
  have := infinite_of_nonempty (Ω := Ω)
  rw [mk_set]
  exact (aleph0_le_mk Ω).trans (cantor _).le

omit [Long Ω] [Nonempty Ω] in
theorem card_self_le : #Ω ≤ #(Par Ω) := by rw [mk_set]; exact (cantor _).le

theorem card_prod_le {X Y : Type} (hX : #X ≤ #(Par Ω)) (hY : #Y ≤ #(Par Ω)) :
    #(X × Y) ≤ #(Par Ω) := by
  rw [mk_prod, lift_id, lift_id]
  exact (mul_le_mul' hX hY).trans (mul_eq_self aleph0_le_par).le

theorem card_sum_le {X Y : Type} (hX : #X ≤ #(Par Ω)) (hY : #Y ≤ #(Par Ω)) :
    #(X ⊕ Y) ≤ #(Par Ω) := by
  rw [mk_sum, lift_id, lift_id]
  exact (add_le_add hX hY).trans (add_eq_self aleph0_le_par).le

theorem card_option_le {X : Type} (hX : #X ≤ #(Par Ω)) : #(Option X) ≤ #(Par Ω) := by
  rw [mk_option]
  exact (add_le_add hX (one_le_aleph0.trans aleph0_le_par)).trans
    (add_eq_self aleph0_le_par).le

theorem card_nat_le : #ℕ ≤ #Ω := by
  have := infinite_of_nonempty (Ω := Ω)
  rw [mk_nat]; exact aleph0_le_mk Ω

theorem card_lev_le : #(Lev Ω) ≤ #Ω := by
  have := infinite_of_nonempty (Ω := Ω)
  rw [mk_prod, lift_id, lift_id]
  exact (mul_le_mul' le_rfl card_nat_le).trans (mul_eq_self (aleph0_le_mk Ω)).le

theorem card_frame_le : #(Frame Ω) ≤ #(Par Ω) := by
  have := infinite_of_nonempty (Ω := Ω)
  refine card_fun_le (card_fun_le (card_option_le ?_) card_lev_le) le_rfl
  rw [mk_list_eq_mk]; exact card_self_le

theorem card_fn_le : #(Fn Ω) ≤ #(Par Ω) := by
  have h : #(Ω × (Lev Ω → Option Ω)) ≤ #(Par Ω) :=
    card_prod_le card_self_le (card_fun_le (card_option_le card_self_le) card_lev_le)
  refine (mk_le_of_injective (f := fun x : Fn Ω ↦ (x.h, x.f)) ?_).trans h
  rintro ⟨a, f⟩ ⟨b, g⟩ h
  cases h
  rfl

end Card

/-! ### Generated sets of coordinates -/

variable (Ω) in
/-- Labels for operations on sequences of coordinates. -/
abbrev Lab : Type :=
  Option ((Ω × Frame Ω × (ℕ → Option (Fn Ω)) × Ω × ℕ) ⊕ Par Ω)

/-- The arity of an operation. -/
abbrev Ar : Lab Ω → Type
  | none => Empty
  | some _ => ℕ

open Classical in
/-- Reassemble a condition from a sequence of coordinates and their values. -/
noncomputable def assemble (γ : Ω) (W : Frame Ω) (u : ℕ → Option (Fn Ω)) (cs : ℕ → Crd Ω) :
    Raw Ω (Crd Ω) :=
  ⟨γ, W, fun d ↦ if h : ∃ n, cs n = d then u h.choose else none⟩

/-- A component of a coordinate. -/
def comp (b : Par Ω) : Crd Ω → Crd Ω
  | .leaf => .leaf
  | .mk A _ => A b

/-- Evaluate a term. The function `F` enumerates the coordinates needed for a condition and
a tip. -/
noncomputable def ev (F : Raw Ω (Crd Ω) → Ω → ℕ → Crd Ω) : WType (Ar (Ω := Ω)) → Crd Ω
  | ⟨none, _⟩ => .leaf
  | ⟨some (.inl (γ, W, u, δ, k)), t⟩ => F (assemble γ W u fun n ↦ ev F (t n)) δ k
  | ⟨some (.inr b), t⟩ => comp b (ev F (t (0 : ℕ)))

theorem card_term_le [Nonempty Ω] : #(WType (Ar (Ω := Ω))) ≤ #(Par Ω) := by
  have hinf := infinite_of_nonempty (Ω := Ω)
  have hLab : #(Lab Ω) ≤ #(Par Ω) := by
    refine card_option_le (card_sum_le (card_prod_le card_self_le (card_prod_le card_frame_le
      (card_prod_le (card_fun_le (card_option_le card_fn_le) card_nat_le)
        (card_prod_le card_self_le ?_)))) le_rfl)
    exact card_nat_le.trans card_self_le
  have hpow : ∀ a : Lab Ω, #(Par Ω) ^ #(Ar a) ≤ #(Par Ω) := by
    rintro (_ | a)
    · simpa using one_le_aleph0.trans aleph0_le_par
    · have := card_fun_le (Ω := Ω) (X := Par Ω) (Y := ℕ) le_rfl card_nat_le
      rwa [mk_arrow, lift_id, lift_id] at this
  refine WType.cardinalMk_le_of_le' ?_
  simp only [lift_id]
  calc Cardinal.sum (fun a : Lab Ω ↦ #(Par Ω) ^ #(Ar a))
      ≤ Cardinal.sum (fun _ : Lab Ω ↦ #(Par Ω)) := sum_le_sum _ _ hpow
    _ = #(Lab Ω) * #(Par Ω) := by rw [sum_const, lift_id, lift_id]
    _ ≤ #(Par Ω) * #(Par Ω) := mul_le_mul' hLab le_rfl
    _ = #(Par Ω) := mul_eq_self aleph0_le_par

/-- A small closed set of good coordinates which is closed under a function on conditions. -/
theorem exists_closed_family [Nonempty Ω] (F : Raw Ω (Crd Ω) → Ω → Raw Ω (Crd Ω))
    (hF : ∀ r δ, Cond (F r δ) ∨ supp (F r δ) = ∅) :
    ∃ A : Par Ω → Crd Ω, Closed (range A) ∧ (∀ b, Good (A b)) ∧
      ∀ r, (supp r).Countable → supp r ⊆ range A → ∀ δ, supp (F r δ) ⊆ range A := by
  classical
  have hcount : ∀ r δ, (supp (F r δ)).Countable := fun r δ ↦ by
    rcases hF r δ with h | h
    · exact h.count
    · rw [h]; exact countable_empty
  choose e he he' using fun r δ ↦ exists_enum (hcount r δ)
  let G : Raw Ω (Crd Ω) → Ω → ℕ → Crd Ω := fun r δ k ↦ (e r δ k).getD .leaf
  have hG : ∀ r δ k, Good (G r δ k) := by
    intro r δ k
    cases h : e r δ k with
    | none => simp only [G, h, Option.getD_none]; exact .leaf
    | some c =>
      simp only [G, h, Option.getD_some]
      have hc := he' r δ k c h
      rcases hF r δ with h' | h'
      · exact h'.good c hc
      · rw [h'] at hc; exact hc.elim
  have hev : ∀ t, Good (ev G t) := by
    intro t
    induction t with
    | mk a t ih =>
      match a, t, ih with
      | none, t, _ => simp only [ev]; exact .leaf
      | some (.inl (γ, W, u, δ, k)), t, _ => simp only [ev]; exact hG _ _ _
      | some (.inr b), t, ih =>
        simp only [ev]
        have h := ih (0 : ℕ)
        cases hc : ev G (t (0 : ℕ)) with
        | leaf => exact .leaf
        | mk A N =>
          rw [hc] at h
          exact h.of_below _ (.base A N b)
  let t₀ : WType (Ar (Ω := Ω)) := ⟨none, Empty.elim⟩
  have : Nonempty (WType (Ar (Ω := Ω))) := ⟨t₀⟩
  obtain ⟨j, hj⟩ := (Cardinal.le_def _ _).1 (card_term_le (Ω := Ω))
  have hsurj := Function.invFun_surjective hj
  have hA : range (fun b ↦ ev G (Function.invFun j b)) = range (ev G) :=
    hsurj.range_comp (ev G)
  refine ⟨fun b ↦ ev G (Function.invFun j b), ?_, fun b ↦ hev _, ?_⟩ <;> rw [hA]
  · intro c hc d hd
    change Below d c at hd
    induction hd with
    | base A N b =>
      obtain ⟨t, ht⟩ := hc
      exact ⟨⟨some (.inr b), fun _ ↦ t⟩, by simp only [ev, ht, comp]⟩
    | step A N b d _ ih =>
      refine ih ?_
      obtain ⟨t, ht⟩ := hc
      exact ⟨⟨some (.inr b), fun _ ↦ t⟩, by simp only [ev, ht, comp]⟩
  · intro r hr hs δ c hc
    obtain ⟨k, hk⟩ := he r δ c hc
    obtain ⟨a, ha, ha'⟩ := exists_enum hr
    have hcs : ∀ n, ∃ t : WType (Ar (Ω := Ω)), ∀ d, a n = some d → ev G t = d := by
      intro n
      cases h : a n with
      | none => exact ⟨t₀, fun d hd ↦ by cases hd⟩
      | some d =>
        obtain ⟨t, ht⟩ := hs (ha' n d h)
        exact ⟨t, fun d' hd' ↦ by cases hd'; exact ht⟩
    choose cs hcs using hcs
    have hr' : assemble r.ht r.fr (fun n ↦ r.val (ev G (cs n))) (fun n ↦ ev G (cs n)) = r := by
      cases r with
      | mk γ W v =>
      simp only [assemble, Raw.mk.injEq, true_and]
      funext d
      by_cases hex : ∃ n, ev G (cs n) = d
      · simp only [hex, ↓reduceDIte]
        rw [hex.choose_spec]
      · simp only [hex, ↓reduceDIte]
        by_contra hne
        obtain ⟨n, hn⟩ := ha d (Ne.symm hne)
        exact hex ⟨n, hcs n d hn⟩
    refine ⟨⟨some (.inl (r.ht, r.fr, fun n ↦ r.val (ev G (cs n)), δ, k)), cs⟩, ?_⟩
    simp only [ev, hr', G, hk, Option.getD_some]

/-- Membership in the set named by `Q` is decided. -/
def Decides (Q : Raw Ω (Crd Ω) → Ω → Prop) (r : Raw Ω (Crd Ω)) (δ : Ω) : Bool → Prop
  | true => Q r δ
  | false => ∀ s, s ≤ r → Cond s → ¬ Q s δ

/-- Every name for a set of tips is captured by a good coordinate. -/
theorem exists_coordinate [Nonempty Ω] (Q : Raw Ω (Crd Ω) → Ω → Prop)
    (hQ : ∀ r s δ, Q r δ → s ≤ r → Q s δ) :
    ∃ c, Good c ∧ ∀ r δ v, Dec c r δ v → Decides Q r δ v := by
  classical
  have hF : ∀ (r : Raw Ω (Crd Ω)) (δ : Ω), ∃ s : Raw Ω (Crd Ω),
      (Cond s ∨ supp s = ∅) ∧ (Cond r → s ≤ r ∧ Cond s ∧ ∃ v, Decides Q s δ v) := by
    intro r δ
    by_cases hr : Cond r
    · by_cases h : ∃ s, s ≤ r ∧ Cond s ∧ Q s δ
      · obtain ⟨s, h₁, h₂, h₃⟩ := h
        exact ⟨s, Or.inl h₂, fun _ ↦ ⟨h₁, h₂, true, h₃⟩⟩
      · push Not at h
        exact ⟨r, Or.inl hr, fun _ ↦ ⟨le_rfl, hr, false, h⟩⟩
    · exact ⟨⟨r.ht, r.fr, fun _ ↦ none⟩, Or.inr (by simp [supp]), fun h ↦ (hr h).elim⟩
  choose F hF₁ hF₂ using hF
  obtain ⟨A, hA, hg, hcl⟩ := exists_closed_family F hF₁
  let N : Raw Ω (Par Ω) → Ω → Bool → Prop := fun ρ δ v ↦
    ∃ r, Cond r ∧ supp r ⊆ range A ∧ ρ ≤ r.pull A ∧ Decides Q r δ v
  have hbl : bl (.mk A N) = range A := by
    ext d
    constructor
    · intro hd
      change Below d _ at hd
      cases hd with
      | base _ _ b => exact ⟨b, rfl⟩
      | step _ _ b _ h => exact hA (A b) ⟨b, rfl⟩ h
    · rintro ⟨b, rfl⟩
      exact .base A N b
  refine ⟨.mk A N, .mk A N hg (fun r s h δ v ⟨p, h₁, h₂, h₃, h₄⟩ ↦
    ⟨p, h₁, h₂, h.trans h₃, h₄⟩) (fun r hr hs δ _ ↦ ?_), ?_⟩
  · rw [hbl] at hs ⊢
    have hr' : Cond r := ⟨hr, fun c hc ↦ by obtain ⟨b, rfl⟩ := hs hc; exact hg b⟩
    obtain ⟨h₁, h₂, v, h₃⟩ := hF₂ r δ hr'
    have h₄ := hcl r hr.count hs δ
    exact ⟨F r δ, h₁, h₂.toOK, h₄, v, F r δ, h₂, h₄, le_rfl, h₃⟩
  · rintro r δ v ⟨p, h₁, h₂, h₃, h₄⟩
    have hle : r ≤ p := by
      refine LadderCones.le_def.2 ⟨h₃.1, fun d ↦ ?_⟩
      by_cases hd : d ∈ supp p
      · obtain ⟨b, rfl⟩ := h₂ hd
        exact (LadderCones.le_def.1 h₃).2 b
      · have : p.val d = none := by by_contra h; exact hd h
        rw [this]; exact .none _
    cases v with
    | true => exact hQ p r δ h₄ hle
    | false => exact fun s hs hc ↦ h₄ s (hs.trans hle) hc

end TopologyByExample.LadderCones
