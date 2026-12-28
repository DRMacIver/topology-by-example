/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.FilterModelsSkeleton
public import TopologyByExample.Forcing.FilterMiller.Decide

/-!
# Pure decision for pairs with promises

Of two properties which are together dense, one holds for an extension with the same stem and a
larger promise. If the families of the two sides are both not wide, then one finite union
from the promise shows this for both, and this contradicts the splitting of big families.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

universe u

namespace TopologyByExample.OpenProblems.Resolved.AlmostDisjointness

open Forcing Forcing.FilterMiller Forcing.TransitiveModel

/-- The finite sets which contain a member of each of two families. -/
def meet (Z X : Set (Finset ℕ)) : Set (Finset ℕ) := {z | (∃ y ∈ Z, y ⊆ z) ∧ ∃ x ∈ X, x ⊆ z}

/-- If every member of a wide family contains a member of one of two families, then the family
stays wide for one of them. -/
theorem wide_split {𝒜 : Set (Set ℕ)} {Z X Y : Set (Finset ℕ)} (hw : Wide 𝒜 Z)
    (hne : ∀ z ∈ Z, z.Nonempty) (h : ∀ z ∈ Z, (∃ x ∈ X, x ⊆ z) ∨ ∃ y ∈ Y, y ⊆ z) :
    Wide 𝒜 (meet Z X) ∨ Wide 𝒜 (meet Z Y) := by
  classical
  have key (F : Set (Set ℕ)) (hF : F ⊆ 𝒜) (hf : F.Finite) :
      Pos (meet Z X) (⋃₀ F)ᶜ ∨ Pos (meet Z Y) (⋃₀ F)ᶜ := by
    let B := (⋃₀ F)ᶜ
    have hs := (hw F hF hf).split (X := {x ∈ X | ∀ a ∈ x, a ∈ B}) (Y := {x ∈ Y | ∀ a ∈ x, a ∈ B})
      (fun z hz ↦ hne z hz.1) fun z hz ↦ (h z hz.1).imp
        (fun ⟨x, hx, hxz⟩ ↦ ⟨x, ⟨hx, fun a ha ↦ hz.2 a (hxz ha)⟩, hxz⟩)
        fun ⟨x, hx, hxz⟩ ↦ ⟨x, ⟨hx, fun a ha ↦ hz.2 a (hxz ha)⟩, hxz⟩
    have hr (W : Set (Finset ℕ)) (hb : Big {z | (∃ y ∈ inside Z B, y ⊆ z) ∧
        ∃ x ∈ {x ∈ W | ∀ a ∈ x, a ∈ B}, x ⊆ z}) : Pos (meet Z W) B := by
      have hZ : Refine {z | (∃ y ∈ inside Z B, y ⊆ z) ∧ ∃ x ∈ {x ∈ W | ∀ a ∈ x, a ∈ B}, x ⊆ z}
          (inside (meet Z W) B) := fun z ⟨⟨y, hy, hyz⟩, x, hx, hxz⟩ ↦
        ⟨z.filter (· ∈ B), ⟨⟨⟨y, hy.1,
          fun a ha ↦ Finset.mem_filter.mpr ⟨hyz ha, hy.2 a ha⟩⟩, x, hx.1,
          fun a ha ↦ Finset.mem_filter.mpr ⟨hxz ha, hx.2 a ha⟩⟩,
          fun a ha ↦ (Finset.mem_filter.mp ha).2⟩, Finset.filter_subset _ _⟩
      refine Big.of_refine hb hZ fun z hz ↦ ?_
      obtain ⟨⟨y, hy, hyz⟩, -⟩ := hz.1
      exact (hne y hy).mono hyz
    exact hs.imp (hr X) (hr Y)
  by_contra hn
  push Not at hn
  obtain ⟨h1, h2⟩ := hn
  unfold Wide at h1 h2
  push Not at h1 h2
  obtain ⟨F, hF, hf, h1⟩ := h1
  obtain ⟨G, hG, hg, h2⟩ := h2
  rcases key (F ∪ G) (Set.union_subset hF hG) (hf.union hg) with h | h
  · exact h1 (h.mono (Set.compl_subset_compl.mpr (Set.sUnion_mono Set.subset_union_left)))
  · exact h2 (h.mono (Set.compl_subset_compl.mpr (Set.sUnion_mono Set.subset_union_right)))

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A B : ℕ → Pre → ZFSet.{u} → Prop} {p q r : Pre}
  {𝒜 ℬ : ZFSet.{u}} {o s t : Finset ℕ} {i : ℕ}

/-- A definable sequence of properties of pairs with promises which are inherited by extensions, and
which hold if they hold densely below. -/
structure Forced (V : Set ZFSet.{u}) [TransitiveModel V] (A : ℕ → Pre → ZFSet.{u} → Prop) :
    Prop where
  defn : DefinablePred V fun ρ ↦ A (de ℕ (ρ 0)) (dp (ρ 1)) (ρ 2)
  mono : ∀ ⦃i p q 𝒜 ℬ⦄, A i p 𝒜 → Good V q ℬ → Below' q p → 𝒜 ⊆ ℬ → A i q ℬ
  dense : ∀ ⦃i p 𝒜⦄, Good V p 𝒜 → (∀ r ℬ u, Good V r ℬ → Cond r u → Below' r p → 𝒜 ⊆ ℬ →
    ∃ d 𝒞 t, Good V d 𝒞 ∧ Cond d t ∧ Below' d r ∧ ℬ ⊆ 𝒞 ∧ A i d 𝒞) → A i p 𝒜

/-- Every pair with a promise has an extension with one of two properties. -/
def Total (V : Set ZFSet.{u}) (A B : ℕ → Pre → ZFSet.{u} → Prop) : Prop :=
  ∀ i p 𝒜 o, Good V p 𝒜 → Cond p o →
    ∃ d ℬ t, Good V d ℬ ∧ Cond d t ∧ Below' d p ∧ 𝒜 ⊆ ℬ ∧ (A i d ℬ ∨ B i d ℬ)

omit [TransitiveModel V] in
/-- The two properties can be interchanged. -/
theorem Total.symm (h : Total V A B) : Total V B A := fun i p 𝒜 o hp hpo ↦
  let ⟨d, ℬ, t, h1, h2, h3, h4, h5⟩ := h i p 𝒜 o hp hpo; ⟨d, ℬ, t, h1, h2, h3, h4, h5.symm⟩

private theorem exists_side (hA : Forced V A) (hq : Good V q 𝒜) (hqo : Cond q o)
    (hw : Wide (fam 𝒜) (meet q.Z (Steps (A i · 𝒜) q o))) :
    ∃ q', Good V q' 𝒜 ∧ Cond q' o ∧ Below' q' q ∧ A i q' 𝒜 := by
  have hmem {s x : Finset ℕ} (h : A i (above s q) 𝒜) (hx : Ext s x) : A i (above x q) 𝒜 :=
    hA.mono h (hq.above x) (above_anti hx q) fun _ h ↦ h
  let q' : Pre := ⟨meet q.Z (Steps (A i · 𝒜) q o), {s ∈ q.S | s = o ∨ A i (above s q) 𝒜}⟩
  have hle : Below' q' q := ⟨fun z hz ↦ hz.1, fun s hs ↦ hs.1⟩
  have hc : Cond q' o := by
    refine ⟨hw.big, ⟨hqo.stem, .inl rfl⟩, fun s hs ↦ hqo.ext s hs.1, fun s hs z hz hsz ↦ ?_⟩
    obtain ⟨⟨y, hy, hyz⟩, x, ⟨hx0, hxS, hxA⟩, hxz⟩ := hz
    by_cases h : s = o
    · subst h
      exact ⟨x, hxz, hx0, hxS, .inr hxA⟩
    · obtain ⟨x, hx, h0, hS⟩ := hqo.step s hs.1 y hy (hsz.mono hyz)
      exact ⟨x, hx.trans hyz, h0, hS, .inr (hmem (hs.2.resolve_left h)
        (hsz.mono (hx.trans hyz)).ext)⟩
  have hg : Good V q' 𝒜 := by
    refine ⟨?_, hq.rows, hw, fun z ⟨⟨y, hy, hyz⟩, _⟩ ↦ (hq.nonempty y hy).mono hyz⟩
    have h𝒜 := hq.rows.mem
    have h2 := app_nat_pre hA.defn (.const i) (p := fun ρ ↦ above (de (Finset ℕ) (ρ 0)) q)
      (.above (.ofDef (.var 0)) (.const hq.real)) (.const h𝒜)
    have h3 := app_nat_pre hA.defn (.const i) (p := fun ρ ↦ above (o ∪ de (Finset ℕ) (ρ 0)) q)
      (.above (.union (.const o) (.ofDef (.var 0))) (.const hq.real)) (.const h𝒜)
    refine PTerm.real (P := fun _ ↦ q') (ρ := fun _ ↦ ∅) ?_ fun _ ↦ empty_mem _
    have := hq.real.S
    have := hq.real.Z
    have h4 : STerm V (fun _ ↦ Steps (A i · 𝒜) q o) := .setOf (.and
      (Term.finNonempty (.ofDef (.var 0))) (.and (Term.mem (.union (.const o) (.ofDef (.var 0)))
        (.const hq.real.S)) h3))
    have h5 : STerm V (fun _ ↦ {s | A i (above s q) 𝒜}) := h2
    have h6 : PTerm V (fun _ ↦ (⟨{z | (∃ y ∈ q.Z, y ⊆ z) ∧ ∃ x ∈ Steps (A i · 𝒜) q o, x ⊆ z},
      {s | s ∈ q.S ∧ (s = o ∨ s ∈ {s | A i (above s q) 𝒜})}⟩ : Pre)) := by pdef [h4, h5]
    exact h6
  refine ⟨q', hg, hc, hle, hA.dense hg fun r ℬ u hr hru hrq hs ↦ ?_⟩
  obtain ⟨t, ht, a, hat, -, hao⟩ := hru.exists_longer 0
  have hto : t ≠ o := fun h ↦ hao ((hc.ext u (hrq.sub hru.stem)).1 (h ▸ hat))
  exact ⟨_, ℬ, t, hr.above t, hru.above ht, above_le t r, fun _ h ↦ h, hA.mono
    ((hrq.sub ht).2.resolve_left hto) (hr.above t) (above_mono (hrq.trans hle) t) hs⟩

/-- **Pure decision.** One of two properties which are together dense holds for an extension with
the same stem. -/
theorem exists_pure (hA : Forced V A) (hB : Forced V B) (hAB : Total V A B) (i : ℕ)
    (hp : Good V p 𝒜) (hpo : Cond p o) :
    ∃ q ℬ, Good V q ℬ ∧ Cond q o ∧ Below' q p ∧ 𝒜 ⊆ ℬ ∧ (A i q ℬ ∨ B i q ℬ) := by
  have hD : DefinablePred V fun ρ ↦ A i (dp (ρ 1)) (ρ 2) ∨ B i (dp (ρ 1)) (ρ 2) :=
    (app_nat_pre hA.defn (.const i) (.dp (.var 1)) (.var 2)).or
      (app_nat_pre hB.defn (.const i) (.dp (.var 1)) (.var 2))
  obtain ⟨q, ℰ, hq, hqo, hqp, hs, h⟩ := AlmostDisjointness.exists_skeleton (𝒳 := fun _ _ ↦ True)
    (R := fun _ d ℬ ↦ A i d ℬ ∨ B i d ℬ) (D := fun _ d ℬ ↦ A i d ℬ ∨ B i d ℬ) (.prop' _) hD hD
    (fun _ _ _ _ _ ↦ trivial) (fun _ _ _ _ _ _ _ _ _ _ _ ↦ trivial) (fun _ _ _ _ _ _ h ↦ h)
    (fun _ d ℬ t hd h _ ↦ h.imp (hA.mono · (hd.above t) (above_le t d) fun _ h ↦ h)
      (hB.mono · (hd.above t) (above_le t d) fun _ h ↦ h))
    hp trivial hpo fun q ℬ s _ hq _ hqs _ ↦ by
      obtain ⟨d, 𝒞, t, hd, hdt, hdq, hs, h⟩ := hAB i q ℬ s hq hqs
      exact ⟨d, 𝒞, t, hd, h, hs, hdt, hdq⟩
  have h' : ∀ s ∈ q.S, s ≠ o → A i (above s q) ℰ ∨ B i (above s q) ℰ := fun s hs hso ↦ by
    obtain ⟨d, 𝒞, -, hd, hs, -, hle⟩ := h s hs hso
    exact hd.imp (hA.mono · (hq.above s) hle hs) (hB.mono · (hq.above s) hle hs)
  have hw := wide_split (hq.wide.above o) (X := Steps (A i · ℰ) q o) (Y := Steps (B i · ℰ) q o)
    (fun z hz ↦ hqo.nonempty z hz.1) fun z hz ↦ by
      obtain ⟨x, hx, ⟨a, ha⟩, hS⟩ := hqo.step o hqo.stem z hz.1 hz.2
      have hne : o ∪ x ≠ o := fun he ↦ by
        have : a ∈ o := he ▸ Finset.mem_union_right _ ha
        exact lt_irrefl a (hz.2 a this a (hx ha))
      exact (h' _ hS hne).imp (fun h ↦ ⟨x, ⟨⟨a, ha⟩, hS, h⟩, hx⟩) fun h ↦ ⟨x, ⟨⟨a, ha⟩, hS, h⟩, hx⟩
  have hsub (X : Set (Finset ℕ)) (h : Wide (fam ℰ) (meet {z ∈ q.Z | Below o z} X)) :
      Wide (fam ℰ) (meet q.Z X) := fun F hF hf ↦ Big.mono (h F hF hf)
    fun z ⟨⟨⟨y, hy, h⟩, h'⟩, h''⟩ ↦ ⟨⟨⟨y, hy.1, h⟩, h'⟩, h''⟩
  rcases hw with hw | hw
  · obtain ⟨q', h1, h2, h3, h4⟩ := exists_side hA hq hqo (hsub _ hw)
    exact ⟨q', ℰ, h1, h2, h3.trans hqp, hs, .inl h4⟩
  · obtain ⟨q', h1, h2, h3, h4⟩ := exists_side hB hq hqo (hsub _ hw)
    exact ⟨q', ℰ, h1, h2, h3.trans hqp, hs, .inr h4⟩

end TopologyByExample.OpenProblems.Resolved.AlmostDisjointness
