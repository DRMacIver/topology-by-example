/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilterMiller.Submodel

/-!
# Pure decision for the forcing with big families

If two properties of conditions depending on a number are together dense, then each condition has
an extension with the same stem which has one of them. A decreasing sequence of conditions with
one stem has a diagonal lower bound: its parts above the nodes far from the stem are below
the later members of the sequence.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.FilterMiller

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A B : ℕ → Pre → Prop} {p q r : Pre}
  {o s t : Finset ℕ} {i : ℕ}

/-- A relation between numbers and pairs can be evaluated at definable functions. -/
theorem DefNP.app_pre (h : DefNP V A) {a : (ℕ → ZFSet.{u}) → ℕ} {P : (ℕ → ZFSet.{u}) → Pre}
    (ha : Term V a) (hP : PTerm V P) : DefinablePred V (fun ρ ↦ A (a ρ) (P ρ)) := by
  have h1 : DefinablePred V (fun ρ ↦ A (a (fun n ↦ ρ (n + 1))) (dp (ρ 0))) := h.app ha.shift 0
  have h2 : DefinablePred V (fun ρ ↦ dp (ρ 0) = P (fun n ↦ ρ (n + 1))) := by pdef [hP]
  exact (ex_pre (P := fun p ρ ↦ p = P ρ ∧ A (a ρ) p) (h2.and h1)).of_iff fun ρ hρ ↦
    ⟨by rintro ⟨_, _, rfl, h⟩; exact h, fun h ↦ ⟨_, hP.real hρ, rfl, h⟩⟩

/-- A definable sequence of properties of conditions which are inherited by extensions, and which
hold for a condition if they hold densely below it. -/
structure Forced (V : Set ZFSet.{u}) [TransitiveModel V] (A : ℕ → Pre → Prop) : Prop where
  defn : DefNP V A
  mono : ∀ ⦃i p q⦄, A i p → Below' q p → A i q
  dense : ∀ ⦃i p⦄, (∀ r u, RealP V r → Cond r u → Below' r p →
    ∃ d t, RealP V d ∧ Cond d t ∧ Below' d r ∧ A i d) → A i p

/-- Every condition has an extension with one of two properties. -/
def Total (V : Set ZFSet.{u}) (A B : ℕ → Pre → Prop) : Prop :=
  ∀ i p o, RealP V p → Cond p o → ∃ d t, RealP V d ∧ Cond d t ∧ Below' d p ∧ (A i d ∨ B i d)

omit [TransitiveModel V] in
/-- The two properties can be interchanged. -/
theorem Total.symm (h : Total V A B) : Total V B A := fun i p o hp hpo ↦
  let ⟨d, t, h1, h2, h3, h4⟩ := h i p o hp hpo; ⟨d, t, h1, h2, h3, h4.symm⟩

/-- Each property in the sequence is definable. -/
theorem Forced.def_at (hA : Forced V A) (i : ℕ) : DefP V (A i) :=
  (hA.defn.app (.const i) 0).of_iff fun _ _ ↦ Iff.rfl

/-- The steps from the stem to nodes above which a property holds. -/
def Steps (A : Pre → Prop) (q : Pre) (o : Finset ℕ) : Set (Finset ℕ) :=
  {x | x.Nonempty ∧ o ∪ x ∈ q.S ∧ A (above (o ∪ x) q)}

private theorem exists_side (hA : Forced V A) (hq : RealP V q) (hqo : Cond q o)
    (hbig : Big {z | (∃ y ∈ q.Z, y ⊆ z) ∧ ∃ x ∈ Steps (A i) q o, x ⊆ z}) :
    ∃ q', RealP V q' ∧ Cond q' o ∧ Below' q' q ∧ A i q' := by
  have hmem {s x : Finset ℕ} (h : A i (above s q)) (hx : Ext s x) : A i (above x q) :=
    hA.mono h (above_anti hx q)
  let q' : Pre := ⟨{z | (∃ y ∈ q.Z, y ⊆ z) ∧ ∃ x ∈ Steps (A i) q o, x ⊆ z},
    {s ∈ q.S | s = o ∨ A i (above s q)}⟩
  have hle : Below' q' q := ⟨fun z hz ↦ hz.1, fun s hs ↦ hs.1⟩
  have hc : Cond q' o := by
    refine ⟨hbig, ⟨hqo.stem, .inl rfl⟩, fun s hs ↦ hqo.ext s hs.1, fun s hs z hz hsz ↦ ?_⟩
    obtain ⟨⟨y, hy, hyz⟩, x, ⟨hx0, hxS, hxA⟩, hxz⟩ := hz
    by_cases h : s = o
    · subst h
      exact ⟨x, hxz, hx0, hxS, .inr hxA⟩
    · obtain ⟨x, hx, h0, hS⟩ := hqo.step s hs.1 y hy (hsz.mono hyz)
      exact ⟨x, hx.trans hyz, h0, hS, .inr (hmem (hs.2.resolve_left h)
        (hsz.mono (hx.trans hyz)).ext)⟩
  refine ⟨q', ?_, hc, hle, hA.dense fun r u hr hru hrq ↦ ?_⟩
  · have h2 := hA.defn.app_pre (.const i) (P := fun ρ ↦ above (de (Finset ℕ) (ρ 0)) q)
      (.above (.ofDef (.var 0)) (.const hq))
    have h3 : DefinablePred V (fun ρ ↦ A i (above (o ∪ de (Finset ℕ) (ρ 0)) q)) :=
      hA.defn.app_pre (.const i) (.above (.union (.const o) (.ofDef (.var 0))) (.const hq))
    refine PTerm.real (P := fun _ ↦ q') (ρ := fun _ ↦ ∅) ?_ fun _ ↦ empty_mem _
    have := hq.S
    have := hq.Z
    have h4 : STerm V (fun _ ↦ Steps (A i) q o) := .setOf (.and
      (Term.finNonempty (.ofDef (.var 0))) (.and (Term.mem (.union (.const o) (.ofDef (.var 0)))
        (.const hq.S)) h3))
    have h5 : STerm V (fun _ ↦ {s | A i (above s q)}) := h2
    have h6 : PTerm V (fun _ ↦ (⟨{z | (∃ y ∈ q.Z, y ⊆ z) ∧ ∃ x ∈ Steps (A i) q o, x ⊆ z},
      {s | s ∈ q.S ∧ (s = o ∨ s ∈ {s | A i (above s q)})}⟩ : Pre)) := by pdef [h4, h5]
    exact h6
  · obtain ⟨t, ht, a, hat, -, hao⟩ := hru.exists_longer 0
    have hto : t ≠ o := fun h ↦ hao ((hc.ext u (hrq.sub hru.stem)).1 (h ▸ hat))
    exact ⟨_, t, hr.above t, hru.above ht, above_le t r, hA.mono
      ((hrq.sub ht).2.resolve_left hto) (above_mono (hrq.trans hle) t)⟩

/-- **Pure decision.** One of two properties which are together dense holds for an extension with
the same stem. -/
theorem exists_pure (hA : Forced V A) (hB : Forced V B) (hAB : Total V A B) (i : ℕ)
    (hp : RealP V p) (hpo : Cond p o) :
    ∃ q, RealP V q ∧ Cond q o ∧ Below' q p ∧ (A i q ∨ B i q) := by
  have hD : DefNP V (fun _ d ↦ A i d ∨ B i d) :=
    (hA.defn.app (.const i) 1).or (hB.defn.app (.const i) 1)
  obtain ⟨q, hq, hqo, hqp, h⟩ := exists_skeleton (𝒳 := fun _ ↦ True) (.prop' _) hD hD
    (fun _ _ _ _ ↦ trivial) (fun _ _ _ _ _ _ _ _ ↦ trivial) (fun _ _ _ _ _ h ↦ h)
    (fun _ d t _ hd _ ↦ hd.imp (hA.mono · (above_le t d)) (hB.mono · (above_le t d)))
    hp trivial hpo fun q s _ hq hqs _ ↦ by
      obtain ⟨d, t, hd, hdt, hdq, h⟩ := hAB i q s hq hqs
      exact ⟨d, t, hd, h, hdt, hdq⟩
  have h' : ∀ s ∈ q.S, s ≠ o → A i (above s q) ∨ B i (above s q) := fun s hs hso ↦ by
    obtain ⟨d, -, hd, -, hle⟩ := h s hs hso
    exact hd.imp (hA.mono · hle) (hB.mono · hle)
  have hs := (hqo.big.above o).split (X := Steps (A i) q o) (Y := Steps (B i) q o)
    (fun z hz ↦ hqo.nonempty z hz.1) fun z hz ↦ by
      obtain ⟨x, hx, ⟨a, ha⟩, hS⟩ := hqo.step o hqo.stem z hz.1 hz.2
      have hne : o ∪ x ≠ o := fun he ↦ by
        have : a ∈ o := he ▸ Finset.mem_union_right _ ha
        exact lt_irrefl a (hz.2 a this a (hx ha))
      exact (h' _ hS hne).imp (fun h ↦ ⟨x, ⟨⟨a, ha⟩, hS, h⟩, hx⟩) fun h ↦ ⟨x, ⟨⟨a, ha⟩, hS, h⟩, hx⟩
  have hsub (X : Set (Finset ℕ)) : {z | (∃ y ∈ {z ∈ q.Z | Below o z}, y ⊆ z) ∧ ∃ x ∈ X, x ⊆ z} ⊆
      {z | (∃ y ∈ q.Z, y ⊆ z) ∧ ∃ x ∈ X, x ⊆ z} := fun z ⟨⟨y, hy, h⟩, h'⟩ ↦ ⟨⟨y, hy.1, h⟩, h'⟩
  rcases hs with hs | hs
  · obtain ⟨q', h1, h2, h3, h4⟩ := exists_side hA hq hqo (hs.mono (hsub _))
    exact ⟨q', h1, h2, h3.trans hqp, .inl h4⟩
  · obtain ⟨q', h1, h2, h3, h4⟩ := exists_side hB hq hqo (hs.mono (hsub _))
    exact ⟨q', h1, h2, h3.trans hqp, .inr h4⟩

end TopologyByExample.Forcing.FilterMiller
