/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.Substitution

/-!
# Consistency of choices under substitution

For each outer parameter and fresh vertex consider the problem of finding a
substitute among the constants. It must preserve any specified finite list of
conflicts and the previous answers on any finite set of arguments on which
this vertex was last. Two sets of requirements can be combined by union.
In particular the question whether an additional test holds of the substitute
again gives a rule of the same kind.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Capture

open TransitiveModel

namespace Trace

variable {S B A x y : ZFSet.{u}}
variable {V : Set ZFSet.{u}} {X D C a b t z w p q d v : ZFSet.{u}}
variable {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

namespace Frame

variable (F : Frame V S X B)
variable {v₀ : ZFSet.{u} → ZFSet.{u} → Prop} {k : ℕ}

/-- Conditions on a single substitute, for a given list of tests and conflicts. -/
def Keeps (D : ZFSet.{u}) (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (k : ℕ) (v₀ : ZFSet.{u} → ZFSet.{u} → Prop) (a y t z d : ZFSet.{u}) : Prop :=
  d ∈ D ∧ d ∉ F.supp z ∧ F.Persists R a y d t ∧
    ∀ u ∈ z, F.Last D a u y → F.Level D k a u → (v₀ a u ↔ v₀ a (F.swap y d u))

/-- An invariant on the choices up to a given number of free variables. -/
structure Ready (D : ZFSet.{u}) (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (k : ℕ) (v₀ : ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  /-- The choices are one binary test. -/
  test : Binary S B v₀
  /-- They are consistent on all arguments from the constants and parameter. -/
  base : Solves S R (F.Level D 0) v₀
  /-- Substitutes exist preserving both previous answers and arbitrary finite conflicts. -/
  keep : ∀ a ∈ S, ∀ y, F.free D a y → ∀ t, Small S t → Bad S R a t →
    ∀ z, Small S z → ∃ d, F.Keeps D R k v₀ a y t z d

/-- Substitution rule for the parameter `o = (a,y)`. -/
def Aux (D : ZFSet.{u}) (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (k : ℕ) (v₀ : ZFSet.{u} → ZFSet.{u} → Prop) (o p q : ZFSet.{u}) : Prop :=
  (∀ x ∈ p, x ∉ q) ∧ (F.free D (unpack o).1 (unpack o).2 →
    ∀ t, Small S t → Bad S R (unpack o).1 t → ∀ z, Small S z →
      ∃ d, F.Keeps D R k v₀ (unpack o).1 (unpack o).2 t z d ∧
        (∀ u ∈ p, v₀ (unpack o).1 (F.swap (unpack o).2 d u)) ∧
        ∀ u ∈ q, ¬ v₀ (unpack o).1 (F.swap (unpack o).2 d u))

/-- The base of the induction on substitutions. -/
theorem start_ready (hD : Constants V X B D) (hR : Rule S B R) (hp : F.Prepared D R) :
    ∃ v₀, F.Ready D R 0 v₀ := by
  obtain ⟨E, hE, hlist⟩ := F.list D hD
  obtain ⟨v, hv, hs⟩ := hR.choose_list F.alg F.naturals hE
  refine ⟨v, hv, ?_, ?_⟩
  · intro a ha p q hp hq hpos hneg
    exact hs a ha p q hp hq
      (fun x hx ↦ ⟨hlist a ha x (hp.2 hx) ((F.level_zero (hp.2 hx)).mp (hpos x hx).1),
        (hpos x hx).2⟩)
      (fun x hx ↦ ⟨hlist a ha x (hq.2 hx) ((F.level_zero (hq.2 hx)).mp (hneg x hx).1),
        (hneg x hx).2⟩)
  · intro a ha y hy t ht hb z hz
    obtain ⟨d, hd, hf, hh⟩ := hp a ha y hy t ht hb z (hz.mem F.alg.toDomain)
    refine ⟨d, hd, hf, hh, fun u hu hl h0 ↦ ?_⟩
    exact ((F.level_zero (hz.2 hu)).mp h0 y hl.1.1).elim
      (fun he ↦ (hy.2.1 he).elim) (fun he ↦ (hy.2.2 he).elim)

/-- Reducing the two finite lists preserves all the requirements. -/
theorem Keeps.weaken {F : Frame V S X B} {t' z' : ZFSet.{u}}
    (h : F.Keeps D R k v₀ a y t z d) (ht : t' ⊆ t) (hz : z' ⊆ z)
    (h₁ : Small S z) : F.Keeps D R k v₀ a y t' z' d := by
  refine ⟨h.1, fun he ↦ h.2.1 ?_, fun p hp q hq he ↦ h.2.2.1 p hp q hq (ht he),
    fun u hu ↦ h.2.2.2 u (hz hu)⟩
  obtain ⟨u, hu, hd⟩ := (F.members (h₁.subset hz) _).mp he
  exact (F.members h₁ _).mpr ⟨u, hz hu, hd⟩

private theorem extend_aux {o : ZFSet.{u}} (h : F.Aux D R k v₀ o p q) (x : ZFSet.{u}) :
    F.Aux D R k v₀ o (insert x p) q ∨ F.Aux D R k v₀ o p (insert x q) := by
  by_cases hp : x ∈ p
  · left
    have : insert x p = p := by
      ext u
      exact ZFSet.mem_insert_iff.trans (or_iff_right_of_imp fun e ↦ e.symm ▸ hp)
    rwa [this]
  by_cases hq : x ∈ q
  · right
    have : insert x q = q := by
      ext u
      exact ZFSet.mem_insert_iff.trans (or_iff_right_of_imp fun e ↦ e.symm ▸ hq)
    rwa [this]
  have h₁ : ∀ u ∈ insert x p, u ∉ q := fun _ hu ↦
    (ZFSet.mem_insert_iff.mp hu).elim (fun e ↦ e.symm ▸ hq) (fun e ↦ h.1 _ e)
  have h₂ : ∀ u ∈ p, u ∉ insert x q := fun _ hu he ↦
    (ZFSet.mem_insert_iff.mp he).elim (fun e ↦ hp (e ▸ hu)) (h.1 _ hu)
  by_contra! hne
  have hn := fun hh ↦ hne.1 ⟨h₁, hh⟩
  have hn' := fun hh ↦ hne.2 ⟨h₂, hh⟩
  change ¬ _ at hn hn'
  push Not at hn hn'
  obtain ⟨hy, t, ht, hb, z, hz, he⟩ := hn
  obtain ⟨-, t', ht', hb', z', hz', he'⟩ := hn'
  have hbad : Bad S R (unpack o).1 (t ∪ t') :=
    fun u hu ↦ (ZFSet.mem_union.mp hu).elim (hb u) (hb' u)
  obtain ⟨d, hd, hd₁, hd₂⟩ := h.2 hy _ (ht.union ht') hbad _ (hz.union hz')
  by_cases hh : v₀ (unpack o).1 (F.swap (unpack o).2 d x)
  · have hk : F.Keeps D R k v₀ (unpack o).1 (unpack o).2 t z d :=
      hd.weaken (fun _ h ↦ ZFSet.mem_union.mpr (.inl h))
        (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) (hz.union hz')
    obtain ⟨u, hu, hv⟩ := he d hk (fun u hu ↦ (ZFSet.mem_insert_iff.mp hu).elim
      (fun eq ↦ eq.symm ▸ hh) (hd₁ u))
    exact hd₂ u hu hv
  · have hk : F.Keeps D R k v₀ (unpack o).1 (unpack o).2 t' z' d :=
      hd.weaken (fun _ h ↦ ZFSet.mem_union.mpr (.inr h))
        (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) (hz.union hz')
    obtain ⟨u, hu, hv⟩ := he' d hk hd₁
    rcases ZFSet.mem_insert_iff.mp hu with rfl | hu
    · exact hh hv
    · exact hd₂ u hu hv

/-- The substitution problem satisfies the choice rule. -/
theorem aux_rule (hv : F.Ready D R k v₀) (ht : Ternary S B (F.Aux D R k v₀)) :
    Rule S B (F.Aux D R k v₀) where
  test := ht
  start := by
    intro o ho
    refine ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun hy t ht hb z hz ↦ ?_⟩
    obtain ⟨d, hd⟩ := hv.keep _ (F.alg.projections ho).1 _ hy t ht hb z hz
    exact ⟨d, hd, fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
      fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  separate := by intro _ _ _ _ _ _ hr; exact hr.1
  weaken := by
    intro a p q s t _ _ _ hr hs ht
    refine ⟨fun _ he he' ↦ hr.1 _ (hs he) (ht he'), fun hy m hm hb z hz ↦ ?_⟩
    obtain ⟨d, hd, h₁, h₂⟩ := hr.2 hy m hm hb z hz
    exact ⟨d, hd, fun _ he ↦ h₁ _ (hs he), fun _ he ↦ h₂ _ (ht he)⟩
  extend := by intro _ _ _ _ _ _ hr u _; exact F.extend_aux hr u

end Frame

end Trace

end TopologyByExample.Forcing.Capture
