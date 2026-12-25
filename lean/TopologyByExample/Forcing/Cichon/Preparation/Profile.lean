/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Preparation.Decoder
public import Mathlib.SetTheory.Cardinal.Regular

/-!
# Uniformity at a regular cardinal

A small iterand has few labels up to forced equivalence. The other iterands
are grouped by a countable coloring, or by Boolean-valued lower bounds on
their intersection numbers. At each root of a finite-support family we
will make the corresponding data uniform.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

open Cardinal

namespace TopologyByExample.Forcing.Preparation

variable {L M B : Type u} [Zero L] [Zero M] [CompleteBooleanAlgebra B]
variable {κ κ' : Cardinal.{u}}

private theorem countable_key (hu : ℵ₀ < κ) (f : L → ℕ) :
    ∃ c : L → L, #(Set.range c) < κ ∧ ∀ a b, c a = c b → f a = f b := by
  let : Nonempty L := ⟨0⟩
  let g := Function.invFun f
  have hg (a : L) : f (g (f a)) = f a := Function.invFun_eq (Set.mem_range_self a)
  refine ⟨g ∘ f, ?_, fun a b h => (hg a).symm.trans ((congrArg f h).trans (hg b))⟩
  exact lt_of_le_of_lt (mk_le_aleph0_iff.mpr
    ((Set.countable_range g).mono (Set.range_comp_subset_range _ _)).to_subtype) hu

namespace Step

/-- Few labels modulo forced equivalence. -/
def Few (S : Step L B) (κ : Cardinal.{u}) : Prop :=
  ∃ c : L → L, #(Set.range c) < κ ∧ ∀ a b, c a = c b → S.rel a b = ⊤

variable {S : Step L B}

theorem Few.mono (h : S.Few κ) (hle : κ ≤ κ') : S.Few κ' := by
  obtain ⟨c, hc, he⟩ := h
  exact ⟨c, hc.trans_le hle, he⟩

theorem few_decoder (d : Decoder M L) (S : Step L B) (h : #L < κ) :
    (d.step S).Few κ := by
  refine ⟨d.code ∘ d.read, ?_, fun a b hab => ?_⟩
  · exact lt_of_le_of_lt
      ((mk_le_mk_of_subset (Set.range_comp_subset_range _ _)).trans mk_range_le) h
  · have he : d.read a = d.read b := by
      simpa only [Function.comp_apply, d.read_code] using congrArg d.read hab
    change S.rel (d.read a) (d.read b) = ⊤
    rw [he, S.refl]

/-- Conditions allowing projection of finite intersections, with or without
loss according to the relation being preserved. -/
def Preserves (S : Step L B) (κ : Cardinal.{u}) (strict : Bool) : Prop :=
  S.Few κ ∨ S.Centered ∨ strict = false ∧ S.Average

/-- Conditions admitting Boolean ultralimits on the homogeneous parts. -/
def Converges (S : Step L B) (κ : Cardinal.{u}) : Prop :=
  S.Few κ ∨ S.Limits

/-- The loss allowed at a stage. -/
def factor (strict : Bool) (n : ℕ) : ℕ := if strict then 1 else n + 1

theorem factor_ge (strict : Bool) (n : ℕ) : 1 ≤ factor strict n := by
  cases strict <;> simp [factor]

/-- Information used to choose one color on a root, followed by a common
strengthening for some of the selected labels. -/
structure Profile (S : Step L B) (κ : Cardinal.{u}) (strict : Bool) where
  /-- Ground color. -/
  key : L → L
  /-- Few possible ground colors. -/
  few : #(Set.range key) < κ
  /-- The event in the preceding algebra that a label has the given rate. -/
  weight : L → ℕ → B
  /-- Every label receives some rate. -/
  total : ∀ a, (⨆ n, weight a n) = ⊤
  /-- Common extensions after losing at most the specified factor. -/
  gather : ∀ {ι : Type u} (r : Finset ι) (a : ι → L) (n : ℕ),
    (∀ i ∈ r, ∀ j ∈ r, key (a i) = key (a j)) →
    (⨅ i ∈ r, weight (a i) n) ≤
      ⨆ t : Finset ι, ⨆ _ : t ⊆ r, ⨆ _ : r.card ≤ factor strict n * t.card,
        ⨆ c, ⨅ i ∈ t, S.rel c (a i)

private theorem profile_of_common {strict : Bool} (key : L → L)
    (h : #(Set.range key) < κ) (hc : ∀ {ι : Type u} (r : Finset ι) (a : ι → L),
      (∀ i ∈ r, ∀ j ∈ r, key (a i) = key (a j)) → (⨆ c, ⨅ i ∈ r, S.rel c (a i)) = ⊤) :
    Nonempty (S.Profile κ strict) := by
  refine ⟨key, h, fun _ _ => ⊤, fun _ => iSup_const, ?_⟩
  intro ι r a n hkey
  have hr : r.card ≤ factor strict n * r.card :=
    Nat.le_mul_of_pos_left _ (factor_ge strict n)
  refine le_iSup_of_le r (le_iSup₂_of_le (Finset.Subset.refl r) hr ?_)
  rw [hc r a hkey]
  exact le_top

theorem Preserves.profile {strict : Bool} (h : S.Preserves κ strict) (hu : ℵ₀ < κ) :
    Nonempty (S.Profile κ strict) := by
  rcases h with ⟨key, hkey, h⟩ | ⟨f, hf⟩ | ⟨rfl, w, hw, hg⟩
  · refine profile_of_common key hkey fun r a ha => ?_
    by_cases hr : r.Nonempty
    · obtain ⟨i, hi⟩ := hr
      exact top_unique (le_iSup_of_le (a i)
        (le_iInf₂ fun j hj => (h _ _ (ha i hi j hj)).ge))
    · exact top_unique (le_iSup_of_le 0
        (le_iInf₂ fun j hj => (hr ⟨j, hj⟩).elim))
  · obtain ⟨key, hkey, h⟩ := countable_key hu f
    refine profile_of_common key hkey fun r a ha => ?_
    exact hf r a fun i hi j hj => h _ _ (ha i hi j hj)
  · obtain ⟨key, hkey, _⟩ := countable_key (L := L) hu (fun _ => 0)
    exact ⟨key, hkey, w, hw, fun r a n _ => hg r a n⟩

theorem Converges.color (h : S.Converges κ) (hu : ℵ₀ < κ) :
    ∃ key : L → L, #(Set.range key) < κ ∧
      ∀ (T : BoundedLatticeHom (ℕ → B) B), (∀ b, T (fun _ => b) = b) →
      ∀ a : ℕ → L, (∀ i j, key (a i) = key (a j)) →
      ∃ l, ∀ b, S.rel b l ≤ T (fun n => ⨆ c, S.rel c b ⊓ S.rel c (a n)) := by
  rcases h with ⟨key, hkey, he⟩ | ⟨f, hf⟩
  · refine ⟨key, hkey, fun T hT a ha => ⟨a 0, fun b => ?_⟩⟩
    refine (hT _).ge.trans (OrderHomClass.mono T fun n => le_iSup_of_le b ?_)
    rw [S.refl, top_inf_eq]
    have hh := S.trans b (a 0) (a n)
    rwa [he _ _ (ha 0 n), inf_top_eq] at hh
  · obtain ⟨key, hkey, he⟩ := countable_key hu f
    exact ⟨key, hkey, fun T hT a ha => hf T hT a fun i j => he _ _ (ha i j)⟩

end Step

end TopologyByExample.Forcing.Preparation
