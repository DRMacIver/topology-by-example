/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.FilterModelsPic

/-!
# The generic set of numbers

The union of the stems of the conditions in a generic filter is an infinite set of natural
numbers. It has a finite intersection with each member of the promises of the conditions in the
filter, because a big family which is wide for a promise can be restricted to the sets missing a
member of the promise. So no family contained in such a promise is a maximal almost disjoint
family in the extension.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

universe u

namespace TopologyByExample.OpenProblems.Resolved.AlmostDisjointness

open Forcing Forcing.FilterMiller Forcing.TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {p q r : Pre} {𝒜 ℬ a : ZFSet.{u}}
  {o s t : Finset ℕ}

/-- The union of the stems of the conditions in a filter. -/
def genericReal (G : Set ZFSet.{u}) : Set ℕ :=
  {a | ∃ x ∈ G, ∃ o, Cond (dp (left x)) o ∧ a ∈ o}

variable {G : Set ZFSet.{u}} (hG : IsGeneric (poset V) G)

omit [TransitiveModel V] in
private theorem dp_left (p : Pre) (𝒜 : ZFSet.{u}) : dp (left (code' p 𝒜)) = p := by
  rw [code', left_pair, dp_cd]

/-- Definable properties of pairs are definable properties of conditions. -/
private theorem definable_left {Q : Pre → Prop} (hQ : DefP V Q) :
    Definable1 V fun x ↦ Q (dp (left x)) := by
  have h : Definable1 V fun x ↦ Q (dp x) := hQ.of_iff fun _ _ ↦ Iff.rfl
  exact h.app (defTerm_left (.var 0))

include hG

/-- Every element of the generic set belongs to a node of each condition in the filter. -/
theorem genericReal_sub (hp : code' p 𝒜 ∈ G) {a : ℕ} (ha : a ∈ genericReal G) :
    ∃ s ∈ p.S, a ∈ s := by
  obtain ⟨x, hx, o, hqo, hao⟩ := ha
  obtain ⟨q, ℬ, rfl, -⟩ := mem_P.mp (hG.subset hx)
  rw [dp_left] at hqo
  obtain ⟨y, hy, h1, h2⟩ := hG.directed hp hx
  obtain ⟨r, ℰ, rfl, hr, -, hrp⟩ := le_code'_iff.mp h1
  obtain ⟨-, -, hrq⟩ := le_iff.mp h2
  obtain ⟨u, hru⟩ := hr.cond
  exact ⟨u, hrp.below.sub hru.stem, (hqo.ext u (hrq.below.sub hru.stem)).1 hao⟩

/-- The generic set is infinite. -/
theorem genericReal_infinite (m : ℕ) : ∃ a ∈ genericReal G, m ≤ a := by
  let Q (p : Pre) : Prop := ∃ o, Cond p o ∧ ∃ a ∈ o, m ≤ a
  have hQ : DefP V Q := by unfold DefP Q; pdef
  obtain ⟨x, hx, ⟨o, h, a, hao, hma⟩, -⟩ := hG.meets_definable_denseBelow hG.one_mem
    (definable_left hQ) fun x hx _ ↦ by
      obtain ⟨p, 𝒜, rfl, hp⟩ := mem_P.mp hx
      obtain ⟨o, hpo⟩ := id hp.cond
      obtain ⟨t, ht, a, hat, hma, -⟩ := hpo.exists_longer m
      refine ⟨code' (above t p) 𝒜, code'_mem_P.mpr (hp.above ht), le_iff.mpr ⟨hp.above ht, hp,
        stronger_of_subset (above_le t p) fun _ h ↦ h⟩, t, ?_, a, hat, hma⟩
      rw [dp_left]
      exact hpo.above ht
  exact ⟨a, ⟨x, hx, o, h, hao⟩, hma⟩

/-- The generic set is almost disjoint from the members of the promises in the filter. -/
theorem genericReal_almost_disjoint (hp : code' p 𝒜 ∈ G) (ha : a ∈ 𝒜) :
    ∃ m, ∀ n ∈ genericReal G, m ≤ n → en n ∉ a := by
  let A : Set ℕ := rd ℕ a
  have hpF : Full V p 𝒜 := code'_mem_P.mp (hG.subset hp)
  have hA : A ∈ fam 𝒜 := hpF.good.rows.rd_mem ha
  have hAV : Real V A := hpF.good.rows.real hA
  let Q (p : Pre) : Prop := ∃ o, Cond p o ∧ ∀ s ∈ p.S, ∀ a ∈ s, a ∉ o → a ∉ A
  have hQ : DefP V Q := by unfold DefP Q; pdef
  obtain ⟨x, hx, h, -⟩ := hG.meets_definable_denseBelow hp (definable_left hQ) fun x hx hxp ↦ by
    obtain ⟨r, ℬ, rfl, hr, -, hst⟩ := le_code'_iff.mp hxp
    obtain ⟨o, hro⟩ := id hr.cond
    have hJ := hr.combine hpF hst
    let q : Pre := ⟨inside r.Z Aᶜ, {s ∈ r.S | ∀ a ∈ s, a ∉ o → a ∉ A}⟩
    have hqr : Below' q r := ⟨.of_subset fun _ h ↦ h.1, fun _ h ↦ h.1⟩
    have hw : Wide (fam (ℬ ∪ 𝒜)) q.Z := by
      intro F hF hf
      have hA' : A ∈ fam (ℬ ∪ 𝒜) := fam_mono (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) hA
      refine Big.mono (hJ.good.wide (insert A F) (Set.insert_subset hA' hF) (hf.insert A))
        fun z hz ↦ ?_
      refine ⟨⟨hz.1, fun a ha h' ↦ hz.2 a ha ?_⟩, fun a ha h' ↦ hz.2 a ha ?_⟩
      · exact Set.mem_sUnion.mpr ⟨A, Set.mem_insert _ _, h'⟩
      · exact Set.sUnion_mono (Set.subset_insert _ _) h'
    have hqR : RealP V q := by
      refine PTerm.real (P := fun _ ↦ q) (ρ := fun _ ↦ ∅) ?_ fun _ ↦ empty_mem _
      have := hr.good.real.S
      have := hr.good.real.Z
      unfold q inside
      pdef
    have hqo : Cond q o := by
      refine ⟨hw.big, ⟨hro.stem, fun _ h h' ↦ (h' h).elim⟩, fun s hs ↦ hro.ext s hs.1,
        fun s hs z hz hsz ↦ ?_⟩
      obtain ⟨x, hx, h0, hS⟩ := hro.step s hs.1 z hz.1 hsz
      refine ⟨x, hx, h0, hS, fun a ha hao ↦ ?_⟩
      exact (Finset.mem_union.mp ha).elim (hs.2 a · hao) fun h ↦ hz.2 a (hx h)
    have hqF : Full V q (ℬ ∪ 𝒜) :=
      ⟨⟨hqR, hJ.good.rows, hw, fun z hz ↦ hr.good.nonempty z hz.1⟩, o, hqo⟩
    refine ⟨code' q (ℬ ∪ 𝒜), code'_mem_P.mpr hqF, le_iff.mpr ⟨hqF, hr,
      stronger_of_subset hqr fun _ h ↦ ZFSet.mem_union.mpr (.inl h)⟩, ?_⟩
    rw [dp_left]
    exact ⟨o, hqo, fun s hs ↦ hs.2⟩
  obtain ⟨q, ℬ, rfl, -⟩ := mem_P.mp (hG.subset hx)
  rw [dp_left] at h
  obtain ⟨o, -, h⟩ := h
  obtain ⟨m, hm⟩ := exists_bound o
  refine ⟨m, fun n hn hmn ↦ ?_⟩
  obtain ⟨s, hs, hns⟩ := genericReal_sub hG hx hn
  exact h s hs n hns fun hno ↦ absurd (hm n hno) (not_lt.mpr hmn)

omit hG [TransitiveModel V] V

/-- The generic set belongs to the generic extension. -/
theorem genericReal_mem {M : CTM.{u}} (hG : IsGeneric (poset M.carrier) G) :
    st (genericReal G) ∈ (M.extend _ hG).carrier := by
  have hGs : genericSet (poset M.carrier) G ∈ (M.extend _ hG).carrier :=
    genericSet_mem_genericExtension (poset M.carrier) hG.toIsFilter
  refine STerm.real (N := (M.extend _ hG).carrier) ?_
  have h1 : DefinablePred (M.extend _ hG).carrier (fun ρ ↦ ∃ o, Cond (dp (ρ 0)) o ∧
      de ℕ (ρ 1) ∈ o) := by pdef
  have h2 : DefinablePred (M.extend _ hG).carrier (fun ρ ↦ ∃ o, Cond (dp (left (ρ 0))) o ∧
      de ℕ (ρ 1) ∈ o) :=
    Definable2.app (P := fun x y ↦ ∃ o, Cond (dp x) o ∧ de ℕ y ∈ o) h1 (defTerm_left (.var 0))
      (.var 1)
  have h : DefinablePred (M.extend _ hG).carrier (fun ρ ↦ ∃ x ∈ genericSet (poset M.carrier) G,
      ∃ o, Cond (dp (left x)) o ∧ de ℕ (ρ 0) ∈ o) := .bex' (.const hGs) h2
  refine h.of_iff fun ρ _ ↦ exists_congr fun x ↦ and_congr_left fun _ ↦ ?_
  exact mem_genericSet hG.subset

end TopologyByExample.OpenProblems.Resolved.AlmostDisjointness
