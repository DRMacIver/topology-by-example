/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Order.Filter.AtTopBot.Finset

/-!
# Traces and finite certificates

Let `r` be a relation on a set `O`, let `i γ` number the predecessors of each `γ`, and let `h γ` be
a set of numbers. A subset `W` of `O` *hits* `γ` if it contains predecessors of `γ` and the least of
their numbers belongs to `h γ`. A *trace* is a subset of `O` which contains every element of `O`
that it hits. The traces are the sets `{η | y ∈ miss x η}` for the points `y` of the space of a node
system and a fixed point `x`; the set `h γ` is given by the data at the nodes below `x`.

A set `Covers F T β` if each trace which contains `β` meets `F` or hits an element of `T`. This has
a finite certificate: a finite set `K` of which no subset looks like a counterexample
(`covers_iff_exists_finset`). So the notion is absolute between transitive models of set theory.

* `Hits`, `IsTrace`, `Covers`, `CoversOn`;
* `limitSet`, `isTrace_limitSet`: limits of traces along ultrafilters are traces;
* `covers_iff_exists_finset`: finite certificates;
* `Covers.exists_finset`: finitely many elements of `T` are enough.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Filter

namespace TopologyByExample.IndependentSplitting

variable {Ω ι : Type*} (O : Set Ω) (r : Ω → Ω → Prop) (i : Ω → Ω → ℕ) (h : Ω → ℕ → Prop)

/-- The set `W` contains a predecessor of `γ`, and the least number of such a predecessor is in
`h γ`. -/
def Hits (W : Set Ω) (γ : Ω) : Prop :=
  ∃ η ∈ W, r η γ ∧ h γ (i γ η) ∧ ∀ ζ ∈ W, r ζ γ → i γ η ≤ i γ ζ

/-- A subset of `O` which contains each element of `O` that it hits. -/
structure IsTrace (W : Set Ω) : Prop where
  /-- A trace is a subset of `O`. -/
  subset : W ⊆ O
  /-- A trace contains the elements which it hits. -/
  mem_of_hits : ∀ γ ∈ O, Hits r i h W γ → γ ∈ W

/-- Each trace which contains `β` meets `F` or hits an element of `T`. -/
def Covers (F T : Set Ω) (β : Ω) : Prop :=
  ∀ W, IsTrace O r i h W → β ∈ W → (∃ η ∈ F, η ∈ W) ∨ ∃ γ ∈ T, Hits r i h W γ

/-- A set `W` with `W ∩ K = A` hits `γ`, and this can be seen from `A` and `K`. -/
def HitsOn (K A : Set Ω) (γ : Ω) : Prop :=
  ∃ η ∈ A, r η γ ∧ h γ (i γ η) ∧ ∀ ζ ∈ O, r ζ γ → i γ ζ < i γ η → ζ ∈ K ∧ ζ ∉ A

/-- The finite form of `Covers`, where only the part of a trace in `K` is considered. -/
def CoversOn (K F T : Set Ω) (β : Ω) : Prop :=
  ∀ A ⊆ K, β ∈ A → (∀ γ ∈ K, HitsOn O r i h K A γ → γ ∈ A) →
    (∃ η ∈ F, η ∈ A) ∨ ∃ γ ∈ T, HitsOn O r i h K A γ

/-- Each element has only finitely many predecessors with a number below a given one. -/
def FiniteToOne : Prop :=
  ∀ γ ∈ O, ∀ η ∈ O, {ζ ∈ O | r ζ γ ∧ i γ ζ < i γ η}.Finite

variable {O r i h} {F F' T T' W K A : Set Ω} {β γ : Ω}

theorem Covers.mono (hc : Covers O r i h F T β) (hF : F ⊆ F') (hT : T ⊆ T') :
    Covers O r i h F' T' β := fun W hW hβ ↦
  (hc W hW hβ).imp (fun ⟨η, h1, h2⟩ ↦ ⟨η, hF h1, h2⟩) fun ⟨γ, h1, h2⟩ ↦ ⟨γ, hT h1, h2⟩

theorem HitsOn.hits (hA : HitsOn O r i h K (W ∩ K) γ) (hW : W ⊆ O) : Hits r i h W γ := by
  obtain ⟨η, hη, h1, h2, h3⟩ := hA
  refine ⟨η, hη.1, h1, h2, fun ζ hζ hr ↦ ?_⟩
  by_contra! hlt
  obtain ⟨h4, h5⟩ := h3 ζ (hW hζ) hr hlt
  exact h5 ⟨hζ, h4⟩

/-- A finite certificate shows that the traces are covered. -/
theorem CoversOn.covers (hc : CoversOn O r i h K F T β) (hβ : β ∈ K) (hK : K ⊆ O) :
    Covers O r i h F T β := by
  intro W hW hβW
  rcases hc (W ∩ K) Set.inter_subset_right ⟨hβW, hβ⟩ fun γ hγ hA ↦
    ⟨hW.mem_of_hits γ (hK hγ) (hA.hits hW.subset), hγ⟩ with ⟨η, h1, h2⟩ | ⟨γ, h1, h2⟩
  · exact .inl ⟨η, h1, h2.1⟩
  · exact .inr ⟨γ, h1, h2.hits hW.subset⟩

/-! ### Limits of traces -/

/-- The limit of a family of sets along an ultrafilter. -/
def limitSet (U : Ultrafilter ι) (V : ι → Set Ω) : Set Ω := {η | ∀ᶠ j in U, η ∈ V j}

theorem limitSet_subset {U : Ultrafilter ι} {V : ι → Set Ω} (hV : ∀ᶠ j in U, V j ⊆ O) :
    limitSet U V ⊆ O := fun _ hη ↦
  let ⟨_, h1, h2⟩ := (hV.and hη).exists
  h1 h2

/-- If the limit hits `γ`, then this is seen from finitely many elements in almost all sets of the
family. -/
theorem eventually_of_hits_limitSet (hfin : FiniteToOne O r i) {U : Ultrafilter ι}
    {V : ι → Set Ω} (hV : ∀ᶠ j in U, V j ⊆ O) (hγ : γ ∈ O) (hh : Hits r i h (limitSet U V) γ) :
    ∃ η ∈ O, r η γ ∧ h γ (i γ η) ∧ ∀ᶠ j in U, η ∈ V j ∧
      ∀ ζ ∈ O, r ζ γ → i γ ζ < i γ η → ζ ∉ V j := by
  obtain ⟨η, hη, h1, h2, h3⟩ := hh
  have hηO := limitSet_subset hV hη
  refine ⟨η, hηO, h1, h2, Eventually.and hη ?_⟩
  have h4 : ∀ ζ ∈ {ζ ∈ O | r ζ γ ∧ i γ ζ < i γ η}, ∀ᶠ j in U, ζ ∉ V j := by
    rintro ζ ⟨hζ, hr, hlt⟩
    refine Ultrafilter.eventually_not.mpr fun h ↦ ?_
    exact (h3 ζ h hr).not_gt hlt
  exact ((hfin γ hγ η hηO).eventually_all.mpr h4).mono fun j hj ζ hζ hr hlt ↦ hj ζ ⟨hζ, hr, hlt⟩

/-- If the limit of subsets of `O` hits `γ`, then almost all of them hit `γ`. -/
theorem eventually_hits_of_limitSet (hfin : FiniteToOne O r i) {U : Ultrafilter ι}
    {V : ι → Set Ω} (hV : ∀ᶠ j in U, V j ⊆ O) (hγ : γ ∈ O) (hh : Hits r i h (limitSet U V) γ) :
    ∀ᶠ j in U, Hits r i h (V j) γ := by
  obtain ⟨η, -, h1, h2, h3⟩ := eventually_of_hits_limitSet hfin hV hγ hh
  filter_upwards [h3, hV] with j ⟨h4, h5⟩ h6
  refine ⟨η, h4, h1, h2, fun ζ hζ hr ↦ ?_⟩
  by_contra! hlt
  exact h5 ζ (h6 hζ) hr hlt hζ

/-- Limits of traces are traces. -/
theorem isTrace_limitSet (hfin : FiniteToOne O r i) {U : Ultrafilter ι} {V : ι → Set Ω}
    (hV : ∀ᶠ j in U, IsTrace O r i h (V j)) : IsTrace O r i h (limitSet U V) := by
  have h1 : ∀ᶠ j in U, V j ⊆ O := hV.mono fun _ h ↦ h.subset
  refine ⟨limitSet_subset h1, fun γ hγ hh ↦ ?_⟩
  filter_upwards [hV, eventually_hits_of_limitSet hfin h1 hγ hh] with j h2 h3
  exact h2.mem_of_hits γ hγ h3

/-! ### Compactness -/

/-- If the traces are covered, there is a finite certificate. -/
theorem Covers.exists_coversOn (hfin : FiniteToOne O r i) (hc : Covers O r i h F T β)
    (hβ : β ∈ O) (hT : T ⊆ O) :
    ∃ K : Finset Ω, ↑K ⊆ O ∧ β ∈ K ∧ CoversOn O r i h K F T β := by
  classical
  by_contra! hno
  let e (K : Finset O) : Finset Ω := insert β (K.map (.subtype _))
  have he (K) : ↑(e K) ⊆ O := by
    intro x hx
    simp only [e, Finset.coe_insert, Finset.coe_map, Set.mem_insert_iff, Set.mem_image,
      Finset.mem_coe] at hx
    obtain rfl | ⟨x, -, rfl⟩ := hx
    exacts [hβ, x.property]
  have hbad (K : Finset O) := hno (e K) (he K) (Finset.mem_insert_self _ _)
  simp only [CoversOn, not_forall, not_or, exists_prop] at hbad
  choose A hAK hAβ hAt hAF hAT using hbad
  let U : Ultrafilter (Finset O) := .of atTop
  have hU : (U : Filter (Finset O)) ≤ atTop := Ultrafilter.of_le _
  have hAO : ∀ᶠ K in U, A K ⊆ O := .of_forall fun K ↦ (hAK K).trans (he K)
  have hmem {x : Ω} (hx : x ∈ O) : ∀ᶠ K in U, x ∈ e K := by
    refine hU ((eventually_ge_atTop {⟨x, hx⟩}).mono fun K hK ↦ ?_)
    exact Finset.mem_insert_of_mem (Finset.mem_map.mpr ⟨⟨x, hx⟩, hK (by simp), rfl⟩)
  have hon {γ : Ω} (hγ : γ ∈ O) (hh : Hits r i h (limitSet U A) γ) :
      ∀ᶠ K in U, HitsOn O r i h (e K) (A K) γ := by
    obtain ⟨η, hη, h1, h2, h3⟩ := eventually_of_hits_limitSet hfin hAO hγ hh
    have h4 := (hfin γ hγ η hη).eventually_all.mpr fun ζ hζ ↦ hmem hζ.1
    filter_upwards [h3, h4] with K h5 h6
    exact ⟨η, h5.1, h1, h2, fun ζ hζ hr hlt ↦ ⟨h6 ζ ⟨hζ, hr, hlt⟩, h5.2 ζ hζ hr hlt⟩⟩
  have hW : IsTrace O r i h (limitSet U A) := ⟨limitSet_subset hAO, fun γ hγ hh ↦ by
    filter_upwards [hon hγ hh, hmem hγ] with K h1 h2
    exact hAt K γ h2 h1⟩
  rcases hc _ hW (.of_forall hAβ) with ⟨η, h1, h2⟩ | ⟨γ, h1, h2⟩
  · obtain ⟨K, hK⟩ := h2.exists
    exact hAF K ⟨η, h1, hK⟩
  · obtain ⟨K, hK⟩ := (hon (hT h1) h2).exists
    exact hAT K ⟨γ, h1, hK⟩

/-- The traces are covered if and only if there is a finite certificate. -/
theorem covers_iff_exists_finset (hfin : FiniteToOne O r i) (hβ : β ∈ O) (hT : T ⊆ O) :
    Covers O r i h F T β ↔ ∃ K : Finset Ω, ↑K ⊆ O ∧ β ∈ K ∧ CoversOn O r i h K F T β :=
  ⟨fun hc ↦ hc.exists_coversOn hfin hβ hT, fun ⟨_, h1, h2, h3⟩ ↦ h3.covers h2 h1⟩

/-- Finitely many elements of `T` are enough to cover the traces. -/
theorem Covers.exists_finset (hfin : FiniteToOne O r i) (hc : Covers O r i h F T β)
    (hβ : β ∈ O) (hT : T ⊆ O) : ∃ T' : Finset Ω, ↑T' ⊆ T ∧ Covers O r i h F T' β := by
  classical
  obtain ⟨K, hK, hβK, hc⟩ := hc.exists_coversOn hfin hβ hT
  have h1 (A : Finset Ω) : ∃ T' : Finset Ω, ↑T' ⊆ T ∧ ((∃ γ ∈ T, HitsOn O r i h K A γ) →
      ∃ γ ∈ T', HitsOn O r i h K A γ) := by
    by_cases hA : ∃ γ ∈ T, HitsOn O r i h K A γ
    · obtain ⟨γ, h1, h2⟩ := hA
      exact ⟨{γ}, by simpa using h1, fun _ ↦ ⟨γ, by simp, h2⟩⟩
    · exact ⟨∅, by simp, fun h ↦ (hA h).elim⟩
  choose T' hT' hA using h1
  refine ⟨K.powerset.biUnion T', fun γ hγ ↦ ?_, CoversOn.covers (K := K) (fun A hAK hβA ht ↦ ?_)
    hβK hK⟩
  · obtain ⟨A, -, h1⟩ := Finset.mem_biUnion.mp hγ
    exact hT' A h1
  · have hfA : A.Finite := K.finite_toSet.subset hAK
    refine (hc A hAK hβA ht).imp_right fun h1 ↦ ?_
    have h2 := hA hfA.toFinset
    rw [hfA.coe_toFinset] at h2
    obtain ⟨γ, h3, h4⟩ := h2 h1
    exact ⟨γ, Finset.mem_biUnion.mpr ⟨_, Finset.mem_powerset.mpr
      (hfA.toFinset_subset.mpr hAK), h3⟩, h4⟩

end TopologyByExample.IndependentSplitting
