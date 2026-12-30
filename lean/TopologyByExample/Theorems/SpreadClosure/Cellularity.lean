/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SpreadClosure.Closure

/-!
# Cellularity of the modified layered topology

Over a space of countable π-weight the countable chain condition
is precisely the absence of uncountably many pairwise incompatible
labels, with compatibility meaning the existence of a common upper
bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SpreadClosure

open Cardinal hiding univ

open Sapirovskii CountableModification Cardinals

variable {X P : Type} [TopologicalSpace X] {ℓ : X → P}
variable [Spread ℓ] [T1Space X] [RegularSpace X] [PerfectSpace X]
  [CountablePiWeight X]

section Preorder

variable [Preorder P]

omit [CountablePiWeight X] in
/-- Disjointness of slices over a fixed open set forces incompatibility. -/
private theorem compatible_slices {b : Set X} (hb : IsOpen b) (hn : b.Nonempty)
    {p q r : P} (hp : p ≤ r) (hq : q ≤ r) :
    (slice ℓ p b ∩ slice ℓ q b).Nonempty := by
  obtain ⟨x,hx,he⟩ := Layered.exists_mem_layer (ℓ := ℓ) hb hn r
  exact ⟨tag ℓ x,⟨hx,hp.trans he.ge⟩,hx,hq.trans he.ge⟩

/-- The countable chain condition is equivalent to a chain condition on labels. -/
theorem ccc_iff [Nonempty X] :
    (∀ S : Set (Set (Modified ℓ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) ↔
    ∀ A : Set P, A.Pairwise (fun p q ↦ ∀ r, p ≤ r → ¬ q ≤ r) → A.Countable := by
  constructor
  · intro h A ha
    let f (p : P) := slice ℓ p univ
    have hon (p : P) : IsOpen (f p) ∧ (f p).Nonempty := by
      obtain ⟨x,-,he⟩ := Layered.exists_mem_layer (ℓ := ℓ) isOpen_univ univ_nonempty p
      exact ⟨slice_open isOpen_univ p,tag ℓ x,mem_univ _,he.ge⟩
    have hd : A.PairwiseDisjoint f := by
      intro p hp q hq hn
      exact disjoint_left.mpr fun _ h₁ h₂ ↦ ha hp hq hn _ h₁.2 h₂.2
    refine countable_of_injective_of_countable_image (f := f) ?_ (h (f '' A) ?_ ?_)
    · intro p hp q hq he
      obtain ⟨x,hx⟩ := (hon p).2
      exact hd.elim_set hp hq x hx (he ▸ hx)
    · rintro _ ⟨p,_,rfl⟩
      exact hon p
    rintro _ ⟨p,hp,rfl⟩ _ ⟨q,hq,rfl⟩ hn
    exact hd hp hq (fun e ↦ hn (congrArg f e))
  intro h S ho hd
  obtain ⟨B,hb,hc⟩ := CountablePiWeight.out (X := X)
  choose b hB p hs using fun s : S ↦
    refine_slice hb hc (ho _ s.property).1 (ho _ s.property).2
  have eq {s t : S} (he : b s = b t) {r : P} (h₁ : p s ≤ r) (h₂ : p t ≤ r) : s = t := by
    obtain ⟨hbo,hn⟩ := hb.1 _ (hB s)
    obtain ⟨x,hx,hy⟩ := compatible_slices (ℓ := ℓ) hbo hn h₁ h₂
    exact Subtype.ext (hd.elim_set s.property t.property x (hs s hx) (hs t (he ▸ hy)))
  have small (v : Set X) : {s : S | b s = v}.Countable := by
    refine countable_of_injective_of_countable_image (f := p) ?_ (h _ ?_)
    · exact fun _ hs _ ht e ↦ eq (hs.trans ht.symm) le_rfl e.ge
    rintro _ ⟨s,hs,rfl⟩ _ ⟨t,ht,rfl⟩ hn r h₁ h₂
    exact hn (congrArg p (eq (hs.trans ht.symm) h₁ h₂))
  have : (univ : Set S).Countable := (hc.biUnion fun v _ ↦ small v).mono
    fun s _ ↦ mem_iUnion₂.mpr ⟨b s,hB s,rfl⟩
  exact countable_coe_iff.mp (countable_univ_iff.mp this)

end Preorder

/-- Upward directed layers give the countable chain condition. -/
theorem ccc [SemilatticeSup P] [Nonempty X] :
    ∀ S : Set (Set (Modified ℓ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  refine ccc_iff.mpr fun A ha ↦ Set.Subsingleton.countable ?_
  exact fun p hp q hq ↦ by_contra fun hn ↦ ha hp hq hn (p ⊔ q) le_sup_left le_sup_right

end TopologyByExample.SpreadClosure
