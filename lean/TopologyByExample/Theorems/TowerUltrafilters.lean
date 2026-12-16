/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Filter.Ultrafilter.Basic
public import TopologyByExample.Axioms.ConsolidatedPart01

/-!
# Tower-generated ultrafilters

If `𝔠 ≤ 𝔱` (that is, `𝔱 = 𝔠`) one can build, by a recursion of length `𝔱`, strictly almost
decreasing towers `A : towerLength.ToType → Set ℕ` that generate non-principal ultrafilters on `ℕ`
and satisfy requirements indexed by the continuum: each stage can decide a subset of `ℕ` and avoid
a prescribed bad set of conditions. Such an ultrafilter is a `P_𝔠`-point: any family of fewer than
`𝔱` members has a pseudo-intersection in the ultrafilter.

## Main definitions and results

* `TopologyByExample.TowerUltrafilter.exists_almostDecreasing`: the recursion. Given a step
  function that shrinks every infinite set to an infinite subset with infinite complement in it,
  there is a family `A` indexed by `towerLength.ToType`, strictly almost decreasing, with
  `A α` the step applied to a pseudo-intersection of the earlier members. (No hypothesis on `𝔱`.)
* `TopologyByExample.TowerUltrafilter.IsTowerGenerated q A`: the ultrafilter `q` on `ℕ` consists of
  the sets almost containing some member of the strictly almost decreasing family `A`.
* `TopologyByExample.TowerUltrafilter.IsTowerGenerated.exists_pseudoIntersection`: such an
  ultrafilter is a `P_𝔱`-point.
* `TopologyByExample.TowerUltrafilter.IsTowerGenerated.eq_of_forall_mem`: a non-principal
  ultrafilter containing every `A α` equals `q`, so the clopen sets determined by the `A α`
  meet only in `q` in the remainder.
* `TopologyByExample.TowerUltrafilter.exists_towerGenerated`: under `𝔠 ≤ 𝔱`, a tower-generated
  ultrafilter exists, with `A α` chosen among prescribed alternatives at every stage.
* `TopologyByExample.TowerUltrafilter.exists_pair`: under `𝔱 = 𝔠` there are tower-generated
  ultrafilters `p` and `q` such that `q` is not the image of `p` under any map `ℕ → ℕ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Cardinal Ordinal Order Filter

namespace TopologyByExample

namespace TowerUltrafilter

/-- The index type of the towers built here: the indices of a tower of length `𝔱`. -/
abbrev Idx : Type := towerLength.ToType

/-- A proper initial segment of the index type has fewer than `𝔱` elements. -/
theorem card_Iio_lt (i : Idx) : #(Iio i) < 𝔱 := by
  have h : Cardinal.ord #Idx = typeLT Idx := by
    rw [mk_toType_towerLength, ord_towerNumber]
    simp
  have := Cardinal.mk_Iio_lt i h
  rw [mk_toType_towerLength] at this
  exact this

/-- Fewer than `𝔱` indices are strictly bounded in `Idx`. -/
theorem exists_forall_lt_of_card_lt {s : Set Idx} (hs : #s < 𝔱) : ∃ γ : Idx, ∀ α ∈ s, α < γ := by
  rw [← not_isCofinal_iff]
  intro hcof
  exact absurd (towerNumber_le_mk (isTower_tower.comp_subtype hcof)) (not_le.2 hs)

/-- **The recursion.** Given a step function shrinking infinite sets to infinite subsets of
infinite co-size, there is a strictly almost decreasing family indexed by `Idx` each of whose
members is the step applied to a pseudo-intersection of the earlier members. -/
theorem exists_almostDecreasing (step : Idx → Set ℕ → Set ℕ)
    (hstep : ∀ α B, B.Infinite → step α B ⊆ B ∧ (step α B).Infinite ∧ (B \ step α B).Infinite) :
    ∃ A : Idx → Set ℕ, (∀ α, (A α).Infinite) ∧
      (∀ β α, β < α → A α ⊆* A β ∧ (A β \ A α).Infinite) ∧
      ∀ α, ∃ B, B.Infinite ∧ (∀ β < α, B ⊆* A β) ∧ A α = step α B := by
  classical
  let F : ∀ α : Idx, (∀ β : Idx, β < α → Set ℕ) → Set ℕ := fun α prev =>
    step α (if h : ∃ S : Set ℕ, S.Infinite ∧ ∀ β (hβ : β < α), S ⊆* prev β hβ then h.choose
      else univ)
  let A : Idx → Set ℕ := WellFounded.fix wellFounded_lt F
  have hA : ∀ α, A α = F α (fun β _ => A β) := fun α => WellFounded.fix_eq _ _ _
  -- the consequences of the stage-`γ` description
  have derive : ∀ γ, (∃ B, B.Infinite ∧ (∀ β < γ, B ⊆* A β) ∧ A γ = step γ B) →
      (A γ).Infinite ∧ ∀ β < γ, A γ ⊆* A β ∧ (A β \ A γ).Infinite := by
    rintro γ ⟨B, hB, hBA, hAγ⟩
    obtain ⟨hsub, hinf, hgap⟩ := hstep γ B hB
    rw [hAγ]
    refine ⟨hinf, fun β hβ => ⟨AlmostSubset.subset_trans hsub (hBA β hβ), ?_⟩⟩
    -- `(B \ step B) \ (B \ A β) ⊆ A β \ step B`
    have h1 : (B \ step γ B) \ (B \ A β) ⊆ A β \ step γ B := by
      rintro x ⟨⟨hxB, hxs⟩, hx⟩
      exact ⟨by by_contra h; exact hx ⟨hxB, h⟩, hxs⟩
    exact (hgap.sdiff (hBA β hβ)).mono h1
  have main : ∀ α, ∃ B, B.Infinite ∧ (∀ β < α, B ⊆* A β) ∧ A α = step α B := by
    intro α
    refine wellFounded_lt.induction (C := fun α => ∃ B, B.Infinite ∧ (∀ β < α, B ⊆* A β) ∧
      A α = step α B) α ?_
    intro α ih
    · classical
      have hex : ∃ S : Set ℕ, S.Infinite ∧ ∀ β (_ : β < α), S ⊆* A β := by
        by_contra hne
        have hT : IsTower (fun β : Iio α => A β) := by
          refine ⟨fun β => (derive β (ih β β.property)).1, ?_, ?_, ?_⟩
          · intro β γ hle
            rcases hle.eq_or_lt with h | h
            · rw [show β = γ from h]
            · exact ((derive γ (ih γ γ.property)).2 β h).1
          · intro β γ hlt
            exact ((derive γ (ih γ γ.property)).2 β hlt).2
          · intro S hS
            by_contra h
            push Not at h
            exact hne ⟨S, hS, fun β hβ => h ⟨β, hβ⟩⟩
        exact absurd (towerNumber_le_mk hT) (not_le.2 (card_Iio_lt α))
      refine ⟨hex.choose, hex.choose_spec.1, hex.choose_spec.2, ?_⟩
      rw [hA α]
      simp only [F]
      simp only [hex, ↓reduceDIte]
  exact ⟨A, fun α => (derive α (main α)).1, fun β α h => (derive α (main α)).2 β h, main⟩

/-- The ultrafilter `q` on `ℕ` is generated by the strictly almost decreasing family `A`: its
members are the sets almost containing some `A α`. -/
structure IsTowerGenerated (q : Ultrafilter ℕ) (A : Idx → Set ℕ) : Prop where
  /-- Every member of the tower is infinite. -/
  infinite (α : Idx) : (A α).Infinite
  /-- The tower is strictly almost decreasing. -/
  decreasing ⦃β α : Idx⦄ : β < α → A α ⊆* A β ∧ (A β \ A α).Infinite
  /-- The ultrafilter consists of the sets almost containing a member of the tower. -/
  mem_iff (S : Set ℕ) : S ∈ q ↔ ∃ α, A α ⊆* S

namespace IsTowerGenerated

variable {q : Ultrafilter ℕ} {A : Idx → Set ℕ}

/-- A tower-generated ultrafilter is non-principal: it contains every cofinite set. -/
theorem le_cofinite (h : IsTowerGenerated q A) : (q : Filter ℕ) ≤ cofinite := by
  intro S hS
  obtain ⟨α⟩ : Nonempty Idx := inferInstance
  refine (h.mem_iff S).2 ⟨α, ?_⟩
  exact (Set.Finite.subset (mem_cofinite.1 hS) fun x hx => hx.2 : (A α \ S).Finite)

/-- **`P_𝔱`-point.** Fewer than `𝔱` members of a tower-generated ultrafilter have a common
pseudo-intersection in the ultrafilter. -/
theorem exists_pseudoIntersection (h : IsTowerGenerated q A) {κ : Type} (S : κ → Set ℕ)
    (hκ : #κ < 𝔱) (hS : ∀ i, S i ∈ q) : ∃ R ∈ q, ∀ i, R ⊆* S i := by
  choose α hα using fun i => (h.mem_iff _).1 (hS i)
  obtain ⟨γ, hγ⟩ := exists_forall_lt_of_card_lt (s := range α)
    ((mk_range_le (f := α)).trans_lt hκ)
  exact ⟨A γ, (h.mem_iff _).2 ⟨γ, AlmostSubset.refl _⟩, fun i =>
    ((h.decreasing (hγ _ (mem_range_self i))).1).trans (hα i)⟩

/-- A non-principal ultrafilter containing every member of the tower is the tower-generated
ultrafilter. -/
theorem eq_of_forall_mem (h : IsTowerGenerated q A) {q' : Ultrafilter ℕ}
    (hq' : (q' : Filter ℕ) ≤ cofinite) (hA : ∀ α, A α ∈ q') : q' = q := by
  refine Ultrafilter.eq_of_le (fun S hS => ?_)
  obtain ⟨α, hα⟩ := (h.mem_iff S).1 hS
  have hfin : (A α \ S)ᶜ ∈ q' := hq' hα.compl_mem_cofinite
  refine mem_of_superset (inter_mem (hA α) hfin) fun x hx => ?_
  by_contra hxS
  exact hx.2 ⟨hx.1, hxS⟩

end IsTowerGenerated

/-- A set almost contained in two sets is almost contained in their intersection. -/
theorem almostSubset_inter {α : Type*} {s t u : Set α} (ht : s ⊆* t) (hu : s ⊆* u) :
    s ⊆* t ∩ u :=
  (ht.union hu).subset fun x hx => by
    by_cases hxt : x ∈ t
    · exact Or.inr ⟨hx.1, fun h => hx.2 ⟨hxt, h⟩⟩
    · exact Or.inl ⟨hx.1, hxt⟩

/-- An infinite set has two disjoint infinite subsets whose union is the set. -/
theorem exists_split {D : Set ℕ} (hD : D.Infinite) :
    ∃ t ⊆ D, t.Infinite ∧ (D \ t).Infinite :=
  exists_infinite_subset_infinite_sdiff hD

/-- **Existence of tower-generated ultrafilters.** If `𝔠 ≤ 𝔱`, then for any assignment `good` of a
collection of sets to each index such that, of any two disjoint sets, one is good, there is a
tower-generated ultrafilter whose `α`-th tower member is `good α`. -/
theorem exists_towerGenerated (hT : 𝔠 ≤ 𝔱) (good : Idx → Set (Set ℕ))
    (hgood : ∀ α D D', Disjoint D D' → D ∈ good α ∨ D' ∈ good α) :
    ∃ (q : Ultrafilter ℕ) (A : Idx → Set ℕ), IsTowerGenerated q A ∧ ∀ α, A α ∈ good α := by
  classical
  -- an enumeration of `Set ℕ` by `Idx`
  obtain ⟨X, hX⟩ : ∃ X : Idx → Set ℕ, Function.Surjective X := by
    have hle : #(Set ℕ) ≤ #Idx := by
      rw [mk_set, mk_nat, two_power_aleph0, mk_toType_towerLength]; exact hT
    obtain ⟨g⟩ := hle
    exact ⟨Function.invFun g, Function.invFun_surjective g.injective⟩
  -- the step: decide `X α`, split, and choose a good piece
  have hexists : ∀ α B, B.Infinite → ∃ R : Set ℕ, R ⊆ B ∧ R.Infinite ∧ (B \ R).Infinite ∧
      (R ⊆ X α ∨ R ⊆ (X α)ᶜ) ∧ R ∈ good α := by
    intro α B hB
    obtain ⟨D, hDB, hDinf, hDdec, hDmem⟩ : ∃ D, D ⊆ B ∧ D.Infinite ∧ (D ⊆ X α ∨ D ⊆ (X α)ᶜ) ∧
        True := by
      by_cases h : (B ∩ X α).Infinite
      · exact ⟨B ∩ X α, inter_subset_left, h, Or.inl inter_subset_right, trivial⟩
      · refine ⟨B \ X α, sdiff_subset, ?_, Or.inr fun x hx => hx.2, trivial⟩
        intro hfin
        refine hB ((Set.not_infinite.1 h).union hfin |>.subset ?_)
        intro x hx
        by_cases hxX : x ∈ X α
        · exact Or.inl ⟨hx, hxX⟩
        · exact Or.inr ⟨hx, hxX⟩
    obtain ⟨t, htD, htinf, hDt⟩ := exists_split hDinf
    have hdisj : Disjoint t (D \ t) := disjoint_sdiff_right
    rcases hgood α t (D \ t) hdisj with hg | hg
    · refine ⟨t, htD.trans hDB, htinf, ?_, ?_, hg⟩
      · exact Set.Infinite.mono (s := D \ t) (t := B \ t) (fun x hx => ⟨hDB hx.1, hx.2⟩) hDt
      · rcases hDdec with h | h
        · exact Or.inl (htD.trans h)
        · exact Or.inr (htD.trans h)
    · refine ⟨D \ t, sdiff_subset.trans hDB, hDt, ?_, ?_, hg⟩
      · exact Set.Infinite.mono (s := t) (t := B \ (D \ t))
          (fun x hx => ⟨hDB (htD hx), fun h => h.2 hx⟩) htinf
      · rcases hDdec with h | h
        · exact Or.inl (sdiff_subset.trans h)
        · exact Or.inr (sdiff_subset.trans h)
  choose! step hstepB hstepinf hstepco hstepdec hstepgood using hexists
  obtain ⟨A, hAinf, hAdec, hAstep⟩ := exists_almostDecreasing step
    (fun α B hB => ⟨hstepB α B hB, hstepinf α B hB, hstepco α B hB⟩)
  have hAgood : ∀ α, A α ∈ good α := fun α => by
    obtain ⟨B, hB, -, hAB⟩ := hAstep α
    rw [hAB]; exact hstepgood α B hB
  have hAdecide : ∀ α, A α ⊆ X α ∨ A α ⊆ (X α)ᶜ := fun α => by
    obtain ⟨B, hB, -, hAB⟩ := hAstep α
    rw [hAB]; exact hstepdec α B hB
  -- the filter
  have hle : ∀ {α β : Idx}, α ≤ β → A β ⊆* A α := fun {α β} h => by
    rcases h.eq_or_lt with rfl | h
    · exact AlmostSubset.refl _
    · exact (hAdec _ _ h).1
  let F : Filter ℕ :=
    { sets := {S | ∃ α, A α ⊆* S}
      univ_sets := by
        obtain ⟨α⟩ : Nonempty Idx := inferInstance
        exact ⟨α, (Set.finite_empty.subset fun x hx => hx.2 trivial)⟩
      sets_of_superset := fun ⟨α, hα⟩ hST => ⟨α, hα.trans_subset hST⟩
      inter_sets := by
        rintro S T ⟨α, hα⟩ ⟨β, hβ⟩
        rcases le_total α β with h | h
        · exact ⟨β, almostSubset_inter ((hle h).trans hα) hβ⟩
        · exact ⟨α, almostSubset_inter hα ((hle h).trans hβ)⟩ }
  have hFmem : ∀ S, S ∈ F ↔ ∃ α, A α ⊆* S := fun S => Iff.rfl
  have hFdec : ∀ S, Sᶜ ∉ F ↔ S ∈ F := by
    intro S
    constructor
    · intro hS
      obtain ⟨α, rfl⟩ := hX S
      rcases hAdecide α with h | h
      · exact (hFmem _).2 ⟨α, almostSubset_of_subset h⟩
      · exact absurd ((hFmem _).2 ⟨α, almostSubset_of_subset (by simpa using h)⟩) hS
    · rintro ⟨α, hα⟩ ⟨β, hβ⟩
      have key : ∀ γ, A γ ⊆* S → A γ ⊆* Sᶜ → False := fun γ h1 h2 => by
        have := almostSubset_inter h1 h2
        exact hAinf γ (by simpa [AlmostSubset] using this)
      rcases le_total α β with h | h
      · exact key β ((hle h).trans hα) hβ
      · exact key α hα ((hle h).trans hβ)
  refine ⟨Ultrafilter.ofComplNotMemIff F hFdec, A, ⟨hAinf, fun β α h => hAdec β α h, fun S => ?_⟩,
    hAgood⟩
  exact Iff.rfl


/-- **Two tower-generated ultrafilters, the second not an image of the first.** Under `𝔱 = 𝔠`
there are tower-generated ultrafilters `p` and `q` on `ℕ` such that `q` is not the image
`Ultrafilter.map f p` of `p` under any map `f : ℕ → ℕ`.

At stage `α` the construction of `q` splits the current set into two disjoint infinite pieces and
keeps one whose `f_α`-preimage is not in `p`, where `f_α` enumerates all maps `ℕ → ℕ`. -/
theorem exists_pair (hT : 𝔱 = 𝔠) :
    ∃ (p q : Ultrafilter ℕ) (A B : Idx → Set ℕ), IsTowerGenerated p A ∧ IsTowerGenerated q B ∧
      ∀ f : ℕ → ℕ, q ≠ Ultrafilter.map f p := by
  obtain ⟨p, A, hpA, -⟩ := exists_towerGenerated hT.ge (fun _ => univ)
    (fun _ _ _ _ => Or.inl trivial)
  obtain ⟨f, hf⟩ : ∃ f : Idx → ℕ → ℕ, Function.Surjective f := by
    have hle : #(ℕ → ℕ) ≤ #Idx := by
      rw [mk_toType_towerLength, hT]; simp
    obtain ⟨g⟩ := hle
    exact ⟨Function.invFun g, Function.invFun_surjective g.injective⟩
  obtain ⟨q, B, hqB, hgood⟩ := exists_towerGenerated hT.ge
    (fun α => {R | f α ⁻¹' R ∉ p}) (fun α D D' hDD' => by
      by_contra hcon
      simp only [mem_ofPred_eq, not_or, not_not] at hcon
      have h1 : f α ⁻¹' D ∩ f α ⁻¹' D' ∈ p := inter_mem hcon.1 hcon.2
      have h2 : f α ⁻¹' D ∩ f α ⁻¹' D' = ∅ := by
        rw [← preimage_inter]
        rw [Set.disjoint_iff_inter_eq_empty.1 hDD']
        rfl
      rw [h2] at h1
      exact p.empty_notMem h1)
  refine ⟨p, q, A, B, hpA, hqB, fun g hg => ?_⟩
  obtain ⟨α, rfl⟩ := hf g
  have hmem : B α ∈ q := (hqB.mem_iff _).2 ⟨α, AlmostSubset.refl _⟩
  rw [hg, Ultrafilter.mem_map] at hmem
  exact hgood α hmem

end TowerUltrafilter

end TopologyByExample
