/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.Forcing.Examples.CohenCardinals

/-!
# Functions, injections and countable sets in a transitive model

General facts about functions coded as `ZFSet`s and about a transitive model `M`, used in the
study of the small precaliber principle:

* `union_mem_aleph1In`: the countable ordinals of `M` are closed under binary unions;
* `subset_of_subset_of_subset_isFunction`, `eq_of_subset_of_dom_eq`: two functions contained in
  a common function are comparable, and equal when their domains agree;
* `exists_domFunction`: for a set in `M` of functions on countable ordinals, the set of domains
  and the function taking a member to its domain belong to `M`;
* `hasInjectionIn_of_isInjection_restrict`: restricting an injection of `M`;
* `exists_isCountableIn_image`: the image of a set countable in `M` under a function of `M` is
  countable in `M`.

The proof of `union_mem_aleph1In` follows an argument that appears inline in
`TopologyByExample.Forcing.Examples.MartinAxiom` (written by Gemini, Google's AI model, working
under the direction of David R. MacIver).

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The union of two countable ordinals of `M` is a countable ordinal of `M`. -/
theorem union_mem_aleph1In {α β : ZFSet.{u}} (hα : α ∈ aleph1In M) (hβ : β ∈ aleph1In M) :
    α ∪ β ∈ aleph1In M := by
  rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hα)
      (isOrdinal_aleph1In.mem hβ) with hlt | rfl | hgt
  · have hEq : α ∪ β = β := ZFSet.ext fun z => by
      rw [ZFSet.mem_union]
      exact ⟨fun h => h.elim (fun hz => (isOrdinal_aleph1In.mem hβ).isTransitive _ hlt hz) id,
        Or.inr⟩
    rw [hEq]; exact hβ
  · have hEq : α ∪ α = α := ZFSet.ext fun z => by
      rw [ZFSet.mem_union]; exact ⟨fun h => h.elim id id, Or.inl⟩
    rw [hEq]; exact hα
  · have hEq : α ∪ β = α := ZFSet.ext fun z => by
      rw [ZFSet.mem_union]
      exact ⟨fun h => h.elim id (fun hz => (isOrdinal_aleph1In.mem hα).isTransitive _ hgt hz),
        Or.inl⟩
    rw [hEq]; exact hα

/-- If two functions are contained in a common function, the one with the smaller domain is
contained in the other. -/
theorem subset_of_subset_of_subset_isFunction {α β c s t r : ZFSet.{u}}
    (hsF : ZFSet.IsFunc α c s) (htF : ZFSet.IsFunc β c t) (hr : IsFunction r) (hsr : s ⊆ r)
    (htr : t ⊆ r) (hαβ : α ⊆ β) : s ⊆ t := by
  intro z hz
  obtain ⟨γ, hγ, b, -, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hz)
  obtain ⟨b', hb', -⟩ := htF.2 γ (hαβ hγ)
  rwa [hr.2 γ b b' (hsr hz) (htr hb')]

/-- A function contained in a function with the same domain is equal to it. -/
theorem eq_of_subset_of_dom_eq {α β c s t : ZFSet.{u}} (hsF : ZFSet.IsFunc α c s)
    (htF : ZFSet.IsFunc β c t) (hst : s ⊆ t) (hdom : dom s = dom t) : s = t := by
  have hβα : β ⊆ α := by
    rw [← dom_eq_of_isFunc hsF, ← dom_eq_of_isFunc htF, hdom]
  have hts : t ⊆ s := subset_of_subset_of_subset_isFunction htF hsF (isFunction_of_isFunc htF)
    (fun _ h => h) hst hβα
  exact ZFSet.ext fun z => ⟨fun h => hst h, fun h => hts h⟩

/-- For a set `Z ∈ M` of functions on countable ordinals of `M`, the set of their domains and
the function sending a member of `Z` to its domain belong to `M`. -/
theorem exists_domFunction {T Z : ZFSet.{u}}
    (hT : ∀ t ∈ T, ∃ α ∈ aleph1In M, ZFSet.IsFunc α (zfNat.{u} 2) t) (hZM : Z ∈ M)
    (hZT : Z ⊆ T) :
    ∃ W ∈ M, W ⊆ aleph1In M ∧ (∀ α, α ∈ W ↔ ∃ t ∈ Z, dom t = α) ∧
      ∃ g ∈ M, ZFSet.IsFunc Z W g ∧ ∀ t α, ZFSet.pair t α ∈ g ↔ t ∈ Z ∧ dom t = α := by
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  let W := ZFSet.sep (fun α => ∃ t ∈ Z, dom t = α) (aleph1In M)
  have hWM : W ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ t ∈ ρ 1, (∀ x ∈ dom t, x ∈ ρ 0) ∧ (∀ x ∈ ρ 0, x ∈ dom t)) :=
      PureDelta0.bex 1 ((PureDelta0.ball_dom 0 (PureDelta0.mem 0 2)).and
        (PureDelta0.ball 1 (PureDelta0.mem_dom 0 1)))
    have hD1 := hRaw.toDefinable1 (M := M) [Z] (fun z hz => by
      simp only [List.mem_singleton] at hz; exact hz ▸ hZM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
      exact exists_congr fun t => and_congr_right fun _ =>
        ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun x => ⟨h1 x, h2 x⟩,
          fun h => ⟨fun x hx => h ▸ hx, fun x hx => h.symm ▸ hx⟩⟩) hω1M
  have hdom : ∀ t ∈ Z, dom t ∈ aleph1In M := fun t ht => by
    obtain ⟨α, hα, hF⟩ := hT t (hZT ht)
    rw [dom_eq_of_isFunc hF]; exact hα
  have hWiff : ∀ α, α ∈ W ↔ ∃ t ∈ Z, dom t = α := fun α =>
    ⟨fun h => (ZFSet.mem_sep.mp h).2, fun ⟨t, ht, h⟩ => ZFSet.mem_sep.mpr ⟨h ▸ hdom t ht, t, ht, h⟩⟩
  let g := ZFSet.sep (fun pr => ∃ t ∈ Z, ∃ α ∈ W, pr = ZFSet.pair t α ∧ dom t = α)
    (ZFSet.prod Z W)
  have hgM : g ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ t ∈ ρ 1, ∃ α ∈ ρ 2, ρ 0 = ZFSet.pair t α ∧
          (∀ x ∈ dom t, x ∈ α) ∧ (∀ x ∈ α, x ∈ dom t)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball_dom 1 (PureDelta0.mem 0 1)).and
          (PureDelta0.ball 0 (PureDelta0.mem_dom 0 2)))))
    have hD1 := hRaw.toDefinable1 (M := M) [Z, W] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl
      · exact hZM
      · exact hWM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]
      exact exists_congr fun t => and_congr_right fun _ => exists_congr fun α =>
        and_congr_right fun _ => and_congr_right fun _ =>
          ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun x => ⟨h1 x, h2 x⟩,
            fun h => ⟨fun x hx => h ▸ hx, fun x hx => h.symm ▸ hx⟩⟩)
      (TransitiveModel.prod_mem hZM hWM)
  have hgiff : ∀ t α, ZFSet.pair t α ∈ g ↔ t ∈ Z ∧ dom t = α := by
    intro t α
    constructor
    · intro h
      obtain ⟨-, t', ht', α', -, hpq, hd⟩ := ZFSet.mem_sep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      exact ⟨ht', hd⟩
    · rintro ⟨ht, hd⟩
      have hαW : α ∈ W := (hWiff α).mpr ⟨t, ht, hd⟩
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ht, hαW⟩, t, ht, α, hαW, rfl, hd⟩
  exact ⟨W, hWM, ZFSet.sep_subset, hWiff, g, hgM,
    ⟨ZFSet.sep_subset, fun t ht => ⟨dom t, (hgiff _ _).mpr ⟨ht, rfl⟩,
      fun w hw => ((hgiff _ _).mp hw).2.symm⟩⟩, hgiff⟩

/-- The restriction of an injection in `M` to a subset of its domain in `M`, with a codomain in
`M` containing the values, is an injection in `M`. -/
theorem hasInjectionIn_of_isInjection_restrict {a b a' b' f : ZFSet.{u}} (hfM : f ∈ M)
    (hf : IsInjection a b f) (ha' : a' ∈ M) (hsub : a' ⊆ a) (hb' : b' ∈ M) (hb'sub : b' ⊆ b)
    (hmaps : ∀ x ∈ a', ∃ y ∈ b', ZFSet.pair x y ∈ f) : HasInjectionIn M a' b' := by
  refine ⟨ZFSet.prod a' b' ∩ f, TransitiveModel.inter_mem (TransitiveModel.prod_mem ha' hb') hfM,
    ⟨fun z hz => (ZFSet.mem_inter.mp hz).1, fun x hx => ?_⟩, fun x₁ hx₁ x₂ hx₂ y hy h₁ h₂ => ?_⟩
  · obtain ⟨y, hy, hxy⟩ := hmaps x hx
    exact ⟨y, ZFSet.mem_inter.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩, hxy⟩, fun w hw =>
      (isFunction_of_isFunc hf.1).2 x w y (ZFSet.mem_inter.mp hw).2 hxy⟩
  · exact hf.2 x₁ (hsub hx₁) x₂ (hsub hx₂) y (hb'sub hy) (ZFSet.mem_inter.mp h₁).2
      (ZFSet.mem_inter.mp h₂).2

/-- The image under a function in `M` of a subset of its domain that is countable in `M` is
contained in a subset of the codomain that is countable in `M`. -/
theorem exists_isCountableIn_image {a b f Z : ZFSet.{u}} (hfM : f ∈ M)
    (hf : ZFSet.IsFunc a b f) (hbM : b ∈ M) (hZM : Z ∈ M) (hZa : Z ⊆ a)
    (hZc : IsCountableIn M Z) :
    ∃ W ∈ M, W ⊆ b ∧ IsCountableIn M W ∧ ∀ x ∈ Z, ∀ y, ZFSet.pair x y ∈ f → y ∈ W := by
  let W := ZFSet.sep (fun y => ∃ x ∈ Z, ZFSet.pair x y ∈ f) b
  have hWM : W ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ x ∈ ρ 1, ZFSet.pair x (ρ 0) ∈ ρ 2) :=
      PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 3)
    have hD1 := hRaw.toDefinable1 (M := M) [Z, f] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl
      · exact hZM
      · exact hfM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) hbM
  have hfn := isFunction_of_isFunc hf
  have hval : ∀ x ∈ Z, ∀ y, ZFSet.pair x y ∈ f → y ∈ W := fun x hx y hxy =>
    ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (hf.1 hxy)).2, x, hx, hxy⟩
  refine ⟨W, hWM, ZFSet.sep_subset, ?_, hval⟩
  refine isCountableIn_of_hasSurjectionIn hWM hZM ⟨ZFSet.prod Z W ∩ f,
    TransitiveModel.inter_mem (TransitiveModel.prod_mem hZM hWM) hfM,
    ⟨fun z hz => (ZFSet.mem_inter.mp hz).1, fun x hx => ?_⟩, fun y hy => ?_⟩ hZc
  · obtain ⟨y, hxy, -⟩ := hf.2 x (hZa hx)
    exact ⟨y, ZFSet.mem_inter.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hval x hx y hxy⟩, hxy⟩,
      fun w hw => hfn.2 x w y (ZFSet.mem_inter.mp hw).2 hxy⟩
  · obtain ⟨-, x, hx, hxy⟩ := ZFSet.mem_sep.mp hy
    exact ⟨x, hx, ZFSet.mem_inter.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩, hxy⟩⟩

end TopologyByExample.Forcing
