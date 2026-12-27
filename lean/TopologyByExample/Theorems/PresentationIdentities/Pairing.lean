/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.GroupTheory.FreeGroup.Basic
public import Mathlib.SetTheory.Cardinal.NatCard

/-!
# Free cancellation and induced pairings

A free reduction provides a matching on occurrences of letters. For
conjugating words along the sides of relator faces and for the deletion
of opposite faces we also need pairings induced by alternating paths.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PresentationHomology.Identities

/-! ## Inducing pairings along alternating paths

One involution pairs all points. A second involution fixes the external
points, pairing up the internal points. Alternating these pairings induces
an involution on the external points. Labels constant on the induced pairs
extend to labels constant on both original pairings.
-/

section

open Set Function

universe u v

/-- Pairings before and after suppressing some edges. -/
structure Relay (X : Type u) (U : X → Prop) where
  /-- First pairing on all points. -/
  A : X → X
  /-- Second pairing on the internal points. -/
  B : X → X
  left : Involutive A
  right : Involutive B
  fixed : ∀ x, U x → B x = x

namespace Relay

variable {X : Type u} {U : X → Prop} (R : Relay X U)

/-- An alternating path, starting and ending with a step of the first
pairing and stopping at the first external point reached. -/
inductive Pass : X → X → Prop
  | stop (x : X) (h : U (R.A x)) : Pass x (R.A x)
  | step (x : X) (h : ¬ U (R.A x)) {y : X} (p : Pass (R.B (R.A x)) y) : Pass x y

theorem outside (x : X) : U (R.B x) ↔ U x := by
  refine ⟨fun h ↦ ?_, fun h ↦ by rwa [R.fixed x h]⟩
  rwa [← R.right x, R.fixed _ h]

namespace Pass

variable {R} {x y z : X}

theorem end_mem (p : R.Pass x y) : U y := by
  induction p with
  | stop _ h => exact h
  | step _ _ _ ih => exact ih

theorem unique (p : R.Pass x y) (q : R.Pass x z) : y = z := by
  induction p with
  | stop _ h =>
    cases q with
    | stop => rfl
    | step _ g => exact (g h).elim
  | step _ h _ ih =>
    cases q with
    | stop _ g => exact (h g).elim
    | step _ _ q => exact ih q

theorem pull (p : R.Pass x y) (q : R.Pass (R.A x) z) : R.Pass y z := by
  induction p with
  | stop => exact q
  | step x h _ ih =>
    apply ih
    apply step
    · rwa [R.left _, R.outside]
    rwa [R.left _, R.right _]

theorem symm (p : R.Pass x y) (h : U x) : R.Pass y x := by
  apply p.pull
  simpa only [R.left _] using stop (R.A x) (by rwa [R.left _]) (R := R)

/-- Orientations reverse under an induced pairing if they reverse at
each step of the alternating path. -/
theorem orient (p : R.Pass x y) {T : Type v} (c : X → T) (σ : T → T)
    (hσ : Involutive σ) (ha : ∀ x, c (R.A x) = σ (c x))
    (hb : ∀ x, ¬ U x → c (R.B x) = σ (c x)) : c y = σ (c x) := by
  induction p with
  | stop => exact ha _
  | step x h _ ih => rwa [hb _ h, ha, hσ _] at ih

end Pass

/-- Points from which no external point can be reached in the forward
direction form a permutation domain, disjoint from all external points. -/
theorem exists_pass [Finite X] (x : X) (h : U x) : ∃ y, R.Pass x y := by
  by_contra hx
  let F : {x // ¬∃ y, R.Pass x y} → {x // ¬∃ y, R.Pass x y} :=
    fun z ↦ ⟨R.B (R.A z.val), by
      rintro ⟨y, p⟩
      exact z.property ⟨_, .step z.val (fun he ↦ z.property ⟨_, .stop z.val he⟩) p⟩⟩
  have hf : Injective F :=
    fun _ _ h ↦ Subtype.ext (R.left.injective (R.right.injective (congrArg Subtype.val h)))
  obtain ⟨z, hz⟩ := Finite.surjective_of_injective hf ⟨x, hx⟩
  have he : R.B (R.A z.val) = x := congrArg Subtype.val hz
  apply z.property
  refine ⟨_, .stop z.val ?_⟩
  exact (R.outside _).mp (he.symm ▸ h)

variable [Finite X]

/-- The next external point reached on following the alternating path. -/
def mate (x : Subtype U) : Subtype U :=
  ⟨(R.exists_pass _ x.property).choose, (R.exists_pass _ x.property).choose_spec.end_mem⟩

theorem pass_mate (x : Subtype U) : R.Pass x.val (R.mate x).val :=
  (R.exists_pass _ x.property).choose_spec

theorem twice : Involutive R.mate := fun x ↦
  Subtype.ext ((R.pass_mate (R.mate x)).unique ((R.pass_mate x).symm x.property))

section Extend

variable {T : Type v} (z : T) (m : Subtype U → T)

open scoped Classical in
/-- Extend an edge label to all points. Components not meeting the external
set receive the default value. -/
def extend (x : X) : T :=
  if h : ∃ y, R.Pass x y then m ⟨h.choose, h.choose_spec.end_mem⟩ else z

omit [Finite X] in
theorem extend_pass {x y : X} (p : R.Pass x y) :
    R.extend z m x = m ⟨y, p.end_mem⟩ := by
  unfold extend
  split_ifs with h
  · exact congrArg m (Subtype.ext (h.choose_spec.unique p))
  · exact (h ⟨_, p⟩).elim

variable (hm : ∀ x, m (R.mate x) = m x)

include hm

theorem extend_eq (x : Subtype U) : R.extend z m x.val = m x :=
  (R.extend_pass z m (R.pass_mate x)).trans (hm x)

theorem extend_step (x : X) : R.extend z m (R.B (R.A x)) = R.extend z m x := by
  by_cases h : U (R.A x)
  · rw [R.fixed _ h, R.extend_pass z m (.stop x h)]
    exact R.extend_eq z m hm ⟨_, h⟩
  by_cases hp : ∃ y, R.Pass (R.B (R.A x)) y
  · obtain ⟨y, p⟩ := hp
    rw [R.extend_pass z m p, R.extend_pass z m (.step _ h p)]
  have hx : ¬ ∃ y, R.Pass x y := by
    rintro ⟨y, p⟩
    cases p with
    | stop _ g => exact h g
    | step _ _ p => exact hp ⟨_, p⟩
  unfold extend
  rw [dite_eq_right hp, dite_eq_right hx]

theorem extend_rev {x y : X} (p : R.Pass x y) :
    R.extend z m (R.B x) = R.extend z m x := by
  have aux (x : X) : R.extend z m (R.B (R.B (R.A x))) = R.extend z m (R.B x) := by
    rw [R.right _, ← R.extend_step z m hm (R.A x), R.left _]
  induction p with
  | stop x h =>
    rw [← aux x, ← R.extend_step z m hm x, R.fixed _ h, R.fixed _ h]
  | step x _ _ ih => rwa [aux, R.extend_step z m hm x] at ih

theorem extend_right (x : X) : R.extend z m (R.B x) = R.extend z m x := by
  by_cases h : ∃ y, R.Pass x y
  · exact R.extend_rev z m hm h.choose_spec
  by_cases g : ∃ y, R.Pass (R.B x) y
  · have e := R.extend_rev z m hm g.choose_spec
    rw [R.right _] at e
    exact e.symm
  unfold extend
  rw [dite_eq_right h, dite_eq_right g]

theorem extend_left (x : X) : R.extend z m (R.A x) = R.extend z m x := by
  rw [← R.extend_right z m hm (R.A x), R.extend_step z m hm x]

end Extend

section Reindex

variable {Y : Type v} (e : Y ≃ Subtype U)

/-- The induced pairing indexed by any parametrization of the external set. -/
def pairing (y : Y) : Y := e.symm (R.mate (e y))

theorem pairing_twice : Involutive (R.pairing e) := by
  intro y
  simp only [pairing, Equiv.apply_symm_apply, R.twice _, Equiv.symm_apply_apply]

theorem passage (y : Y) : R.Pass (e y).val (e (R.pairing e y)).val := by
  rw [pairing, Equiv.apply_symm_apply]
  exact R.pass_mate _

theorem extension {T : Type*} (z : T) {m : Y → T} (hm : ∀ y, m (R.pairing e y) = m y) :
    ∃ l : X → T, (∀ x, l (R.A x) = l x) ∧ (∀ x, l (R.B x) = l x) ∧
      ∀ y, l (e y).val = m y := by
  have h (x : Subtype U) : (m ∘ e.symm) (R.mate x) = (m ∘ e.symm) x := by
    simpa only [pairing, Equiv.apply_symm_apply, comp_apply] using hm (e.symm x)
  refine ⟨_, R.extend_left z _ h, R.extend_right z _ h, fun y ↦ ?_⟩
  rw [R.extend_eq _ _ h, comp_apply, Equiv.symm_apply_apply]

end Reindex

end Relay

end

/-! ## Pairing the letters of a freely trivial word

Give each letter occurrence its own name. A free reduction to the empty
word pairs opposite occurrences. When the occurrences form a walk in
any set and paired letters retrace one another whenever they meet,
both endpoints of each pair coincide in the reverse order.
-/

section

open Set Function

variable {I X V : Type}

/-- Reverse a signed generator. -/
def flip (x : I × Bool) : I × Bool := (x.1, !x.2)

theorem flip_twice : Involutive (flip (I := I)) := by
  rintro ⟨i, _ | _⟩ <;> rfl

theorem flip_ne (x : I × Bool) : flip x ≠ x := by
  rcases x with ⟨i, _ | _⟩ <;> simp [flip]

/-- Endpoints fit together in order on a list. -/
def Walk (s t : X → V) (p : V) : List X → V → Prop
  | [], q => p = q
  | x :: L, q => s x = p ∧ Walk s t (t x) L q

namespace Walk

variable {s t : X → V} {p q r : V} {L M : List X}

theorem append (h : Walk s t p L q) (k : Walk s t q M r) : Walk s t p (L ++ M) r := by
  induction L generalizing p with
  | nil => exact (show p = q from h).symm ▸ k
  | cons x L ih => exact ⟨h.1, ih h.2⟩

theorem split (h : Walk s t p (L ++ M) q) : ∃ r, Walk s t p L r ∧ Walk s t r M q := by
  induction L generalizing p with
  | nil => exact ⟨p, rfl, h⟩
  | cons x L ih =>
    obtain ⟨r, hL, hM⟩ := ih h.2
    exact ⟨r, ⟨h.1, hL⟩, hM⟩

theorem reverse (h : Walk s t p L q) : Walk t s q L.reverse p := by
  induction L generalizing p with
  | nil => exact Eq.symm (show p = q from h)
  | cons x L ih =>
    rw [List.reverse_cons]
    exact (ih h.2).append ⟨rfl, h.1⟩

end Walk

/-- A free cancellation matching on the listed occurrences. -/
structure Cancels (l : X → I × Bool) (L : List X) (A : X → X) : Prop where
  mem : ∀ x ∈ L, A x ∈ L
  twice : ∀ x ∈ L, A (A x) = x
  opposite : ∀ x ∈ L, l (A x) = flip (l x)
  fits : ∀ {V : Type} (s t : X → V), (∀ x ∈ L, t x = s (A x) → t (A x) = s x) →
    ∀ {p q}, Walk s t p L q → ∀ x ∈ L, s (A x) = t x

namespace Cancels

variable {l : X → I × Bool} {A : X → X} {L M : List X} {a b : X}

private theorem restore (h : Cancels l (L ++ M) A) (hab : l b = flip (l a))
    (hne : a ≠ b) (ha : a ∉ L ++ M) (hb : b ∉ L ++ M) :
    ∃ B, Cancels l (L ++ a :: b :: M) B := by
  classical
  let B := fun x ↦ if x = a then b else if x = b then a else A x
  have ea : B a = b := ite_eq_left rfl
  have eb : B b = a := by simp [B, hne.symm]
  have e (x : X) (hx : x ∈ L ++ M) : B x = A x := by
    unfold B
    rw [ite_eq_right (show x ≠ a from fun q ↦ ha (q ▸ hx)),
      ite_eq_right (show x ≠ b from fun q ↦ hb (q ▸ hx))]
  have mem (x : X) : x ∈ L ++ a :: b :: M ↔ x = a ∨ x = b ∨ x ∈ L ++ M := by
    simp only [List.mem_append, List.mem_cons]
    tauto
  refine ⟨B, ?_, ?_, ?_, ?_⟩
  · intro x hx
    rw [mem] at hx ⊢
    rcases hx with rfl | rfl | hx
    · exact .inr (.inl ea)
    · exact .inl eb
    exact .inr (.inr ((e x hx).symm ▸ h.mem x hx))
  · intro x hx
    rcases (mem x).mp hx with rfl | rfl | hx
    · rw [ea, eb]
    · rw [eb, ea]
    rw [e _ hx, e _ (h.mem x hx), h.twice x hx]
  · intro x hx
    rcases (mem x).mp hx with rfl | rfl | hx
    · rw [ea, hab]
    · rw [eb, hab, flip_twice _]
    rw [e _ hx, h.opposite _ hx]
  · intro V s t k p q w
    obtain ⟨u, hu, hv⟩ := w.split
    obtain ⟨hw, hst, h'⟩ := hv
    have he := k a ((mem a).mpr (.inl rfl))
    rw [ea] at he
    have ht := he hst.symm
    have w' : Walk s t p (L ++ M) q := hu.append (by rwa [ht, hw] at h')
    have k' (x : X) (hx : x ∈ L ++ M) : t x = s (A x) → t (A x) = s x := by
      have g := k x ((mem x).mpr (.inr (.inr hx)))
      rwa [e _ hx] at g
    intro x hx
    rcases (mem x).mp hx with rfl | rfl | hx
    · rw [ea, hst]
    · rw [eb, ht]
    rw [e _ hx, h.fits _ _ k' w' _ hx]

/-- A free reduction lifts to a cancellation matching on occurrences. -/
theorem of_reduction (l : X → I × Bool) (L : List X) (h : L.Nodup)
    (r : FreeGroup.Red (L.map l) []) : ∃ A, Cancels l L A := by
  generalize he : L.map l = w at r
  induction r using Relation.ReflTransGen.head_induction_on generalizing L with
  | refl =>
    have hl : L = [] := List.map_eq_nil_iff.mp he
    subst L
    exact ⟨id, by constructor <;> simp⟩
  | head hstep _ ih =>
    cases hstep with
    | not =>
      obtain ⟨P, R, rfl, hp, hr⟩ := List.map_eq_append_iff.mp he
      obtain ⟨a, R, rfl, ha, hr⟩ := List.map_eq_cons_iff.mp hr
      obtain ⟨b, Q, rfl, hb, hq⟩ := List.map_eq_cons_iff.mp hr
      obtain ⟨hP, hh, dis⟩ := List.nodup_append.mp h
      obtain ⟨ha', hb', hQ⟩ := (List.nodup_cons.trans (and_congr_right fun _ ↦
        List.nodup_cons)).mp hh
      have hd : (P ++ Q).Nodup :=
        List.nodup_append.mpr ⟨hP, hQ, fun x hx y hy ↦ dis x hx y (by simp [hy])⟩
      obtain ⟨A, hA⟩ := ih (P ++ Q) hd (by rw [List.map_append, hp, hq])
      refine restore hA (by rw [ha, hb]; rfl) (fun e ↦ ha' (List.mem_cons.mpr (.inl e))) ?_ ?_
      · rw [List.mem_append]
        exact not_or.mpr ⟨fun h ↦ dis a h a (by simp) rfl, fun h ↦ ha' (List.mem_cons_of_mem _ h)⟩
      · rw [List.mem_append]
        exact not_or.mpr ⟨fun h ↦ dis b h b (by simp) rfl, hb'⟩

/-- Every freely trivial word admits such a matching. -/
theorem exists_of_trivial (l : X → I × Bool) (L : List X) (h : L.Nodup)
    (r : FreeGroup.mk (L.map l) = 1) : ∃ A, Cancels l L A := by
  obtain ⟨w, hw, hw'⟩ := FreeGroup.Red.exact.mp r
  have : w = [] := FreeGroup.Red.nil_iff.mp hw'
  exact of_reduction l L h (this ▸ hw)

end Cancels

end

end TopologyByExample.PresentationHomology.Identities
