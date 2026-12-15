/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07

/-!
# A biconnected space of size `𝔠` and weight above `𝔠` (TBE-OP-10556)

For an ultrafilter `u` on a set `X`, the members of `u` together with `∅` form a topology. Any two
nonempty open sets meet, so the space is connected; a set outside `u` is a discrete subspace
(each of its points is cut out by an open set built from its complement), so in a partition of `X`
into two connected sets the part outside `u` has at most one point: the space is biconnected.

A basis determines the topology and hence the ultrafilter, and there are at most
`(2 ^ 𝔠) ^ 𝔠 = 2 ^ 𝔠` families of at most `𝔠` subsets of a set of size `𝔠`. On the set
`X = Finset ℝ × Finset (Finset ℝ)` of size `𝔠`, the sets `A S = {(F, H) | S ∩ F ∈ H}` for
`S ⊆ ℝ` form an independent family, so each `φ : Set (Set ℝ)` gives an ultrafilter containing
`A S` for `S ∈ φ` and the complements of the others; these `2 ^ (2 ^ 𝔠)` ultrafilters are
distinct. Hence one of them gives a topology of weight above `𝔠`.

This follows the witness proposed with the claim.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10556

/-- The carrier: pairs of a finite set of reals and a finite family of finite sets of reals. -/
abbrev Carrier : Type := Finset ℝ × Finset (Finset ℝ)

open Classical in
/-- The trace of `S` on a finite set `F`. -/
noncomputable def trace (S : Set ℝ) (F : Finset ℝ) : Finset ℝ := F.filter (· ∈ S)

/-- The independent sets `A S = {(F, H) | S ∩ F ∈ H}`. -/
def test (S : Set ℝ) : Set Carrier := {x | trace S x.1 ∈ x.2}

open Classical in
/-- The set prescribed for `S` by `φ`: `A S` if `S ∈ φ`, its complement otherwise. -/
noncomputable def gen (φ : Set (Set ℝ)) (S : Set ℝ) : Set Carrier :=
  if S ∈ φ then test S else (test S)ᶜ

/-- Finitely many distinct sets of reals have distinct traces on some finite set. -/
theorem exists_separating (P : Finset (Set ℝ)) :
    ∃ F : Finset ℝ, ∀ S ∈ P, ∀ T ∈ P, trace S F = trace T F → S = T := by
  have hd : ∀ S T : Set ℝ, S ≠ T → ∃ i, ¬ (i ∈ S ↔ i ∈ T) := fun S T h => by
    by_contra h'
    push Not at h'
    exact h (Set.ext h')
  choose! d hd using hd
  refine ⟨(P ×ˢ P).image fun p => d p.1 p.2, fun S hS T hT h => ?_⟩
  by_contra hne
  have hi : d S T ∈ (P ×ˢ P).image fun p => d p.1 p.2 :=
    Finset.mem_image.2 ⟨(S, T), Finset.mem_product.2 ⟨hS, hT⟩, rfl⟩
  apply hd S T hne
  have := congrArg (d S T ∈ ·) h
  simp only [trace, Finset.mem_filter, hi, true_and] at this
  exact this.to_iff

/-- The prescribed sets have the finite intersection property. -/
theorem neBot (φ : Set (Set ℝ)) : (generate (range (gen φ))).NeBot := by
  classical
  rw [generate_neBot_iff]
  intro t ht htf
  rw [← image_univ] at ht
  obtain ⟨P, -, hPf, hP⟩ := (exists_subset_image_finite_and (f := gen φ) (s := univ)
    (p := fun t' => t' = t)).1 ⟨t, ht, htf, rfl⟩
  subst hP
  obtain ⟨F, hF⟩ := exists_separating hPf.toFinset
  refine ⟨(F, (hPf.toFinset.filter (· ∈ φ)).image (trace · F)), ?_⟩
  rw [sInter_image]
  refine mem_iInter₂.2 fun S hS => ?_
  unfold gen
  split_ifs with hSφ
  · exact Finset.mem_image.2 ⟨S, Finset.mem_filter.2 ⟨hPf.mem_toFinset.2 hS, hSφ⟩, rfl⟩
  · intro h
    obtain ⟨T, hT, hTS⟩ := Finset.mem_image.1 h
    obtain ⟨hTP, hTφ⟩ := Finset.mem_filter.1 hT
    exact hSφ (hF T hTP S (hPf.mem_toFinset.2 hS) hTS ▸ hTφ)

/-- The ultrafilter attached to `φ`. -/
noncomputable def ultra (φ : Set (Set ℝ)) : Ultrafilter Carrier :=
  have := neBot φ
  Ultrafilter.of (generate (range (gen φ)))

/-- The ultrafilter attached to `φ` contains the prescribed sets. -/
theorem gen_mem (φ : Set (Set ℝ)) (S : Set ℝ) : gen φ S ∈ ultra φ := by
  have := neBot φ
  exact Ultrafilter.of_le (generate (range (gen φ))) (mem_generate_of_mem ⟨S, rfl⟩)

/-- Distinct `φ` give distinct ultrafilters. -/
theorem ultra_injective : Function.Injective ultra := by
  have key : ∀ φ ψ : Set (Set ℝ), ∀ S, S ∈ φ → S ∉ ψ → ultra φ ≠ ultra ψ := by
    intro φ ψ S hφ hψ h
    have h1 := gen_mem φ S
    have h2 := gen_mem ψ S
    simp only [gen, hφ, hψ, ite_true, ite_false] at h1 h2
    rw [h] at h1
    exact Ultrafilter.compl_mem_iff_notMem.1 h2 h1
  intro φ ψ h
  by_contra hne
  obtain ⟨S, hS⟩ := (Set.ext_iff.not.1 hne : ¬ ∀ S, S ∈ φ ↔ S ∈ ψ) |> not_forall.1
  by_cases hSφ : S ∈ φ
  · exact key φ ψ S hSφ (fun h' => hS ⟨fun _ => h', fun _ => hSφ⟩) h
  · exact key ψ φ S (by tauto) hSφ h.symm

/-- The topology whose nonempty open sets are the members of an ultrafilter. -/
@[instance_reducible]
def ultraTop (u : Ultrafilter Carrier) : TopologicalSpace Carrier where
  IsOpen s := s ∈ u ∨ s = ∅
  isOpen_univ := Or.inl univ_mem
  isOpen_inter s t hs ht := by
    rcases hs with hs | rfl
    · rcases ht with ht | rfl
      · exact Or.inl (inter_mem hs ht)
      · exact Or.inr (inter_empty _)
    · exact Or.inr (empty_inter _)
  isOpen_sUnion S hS := by
    by_cases h : ∃ s ∈ S, s ∈ u
    · obtain ⟨s, hs, hsu⟩ := h
      exact Or.inl (mem_of_superset hsu (subset_sUnion_of_mem hs))
    · exact Or.inr (sUnion_eq_empty.2 fun s hs => (hS s hs).resolve_left fun h' => h ⟨s, hs, h'⟩)

/-- The ultrafilter topology is biconnected. -/
theorem biconnectedSpace (u : Ultrafilter Carrier) :
    @BiconnectedSpace Carrier (ultraTop u) := by
  let := ultraTop u
  have hopen : ∀ s : Set Carrier, IsOpen s → s.Nonempty → s ∈ u := fun s hs hne =>
    hs.resolve_right hne.ne_empty
  have key : ∀ s : Set Carrier, IsPreconnected s → s ∉ u → s.Subsingleton := by
    intro s hs hsu a ha b hb
    by_contra hab
    have hc : sᶜ ∈ u := Ultrafilter.compl_mem_iff_notMem.2 hsu
    obtain ⟨x, hxs, hxU, hxV⟩ := hs ({a} ∪ sᶜ) {a}ᶜ
      (Or.inl (mem_of_superset hc subset_union_right))
      (Or.inl (mem_of_superset hc (compl_subset_compl.2 (singleton_subset_iff.2 ha))))
      (fun x _ => by by_cases hx : x = a <;> simp [hx])
      ⟨a, ha, Or.inl rfl⟩ ⟨b, hb, fun h => hab (h.symm ▸ rfl)⟩
    rcases hxU with h | h
    · exact hxV h
    · exact h hxs
  refine { isPreconnected_univ := ?_, partition_subsingleton := ?_ }
  · rintro U V hU hV - ⟨x, -, hx⟩ ⟨y, -, hy⟩
    have := (inter_mem (hopen U hU ⟨x, hx⟩) (hopen V hV ⟨y, hy⟩))
    obtain ⟨z, hz⟩ := u.nonempty_of_mem this
    exact ⟨z, mem_univ z, hz⟩
  · intro s t hs ht hst hcov
    by_cases hsu : s ∈ u
    · refine Or.inr (key t ht fun htu => ?_)
      obtain ⟨z, hz⟩ := u.nonempty_of_mem (inter_mem hsu htu)
      exact hst.ne_of_mem hz.1 hz.2 rfl
    · exact Or.inl (key s hs hsu)

/-- The carrier has the cardinality of the continuum. -/
theorem mk_carrier : #Carrier = 𝔠 := by
  simp only [Carrier, mk_prod, lift_id, mk_finset_of_infinite, mk_real]
  exact mul_eq_self aleph0_le_continuum

/-- Some `φ` gives an ultrafilter topology with no basis of at most `𝔠` sets. -/
theorem exists_not_weightAtMostContinuum :
    ∃ φ : Set (Set ℝ), ¬ @WeightAtMostContinuum Carrier (ultraTop (ultra φ)) := by
  by_contra h
  push Not at h
  have hB : ∀ φ, ∃ B : Set (Set Carrier),
      @IsTopologicalBasis Carrier (ultraTop (ultra φ)) B ∧ #B ≤ 𝔠 := fun φ => (h φ).out
  choose B hB hBc using hB
  let f : Set (Set ℝ) → {t : Set (Set Carrier) // #t ≤ 𝔠} := fun φ => ⟨B φ, hBc φ⟩
  have hf : Function.Injective f := by
    intro φ ψ hfe
    have hBe : B φ = B ψ := congrArg Subtype.val hfe
    have htop : ultraTop (ultra φ) = ultraTop (ultra ψ) := by
      rw [@IsTopologicalBasis.eq_generateFrom _ (ultraTop (ultra φ)) _ (hB φ),
        @IsTopologicalBasis.eq_generateFrom _ (ultraTop (ultra ψ)) _ (hB ψ), hBe]
    apply ultra_injective
    have key : ∀ (u : Ultrafilter Carrier) (s : Set Carrier),
        s ∈ u ↔ IsOpen[ultraTop u] s ∧ s.Nonempty := fun u s =>
      ⟨fun h => ⟨Or.inl h, u.nonempty_of_mem h⟩, fun ⟨h1, h2⟩ => h1.resolve_right h2.ne_empty⟩
    ext s
    rw [key, key, htop]
  have h1 := mk_le_of_injective hf
  have h2 := mk_bounded_set_le (Set Carrier) 𝔠
  rw [mk_set, mk_carrier,
    max_eq_left (aleph0_le_continuum.trans (cantor 𝔠).le), ← power_mul,
    mul_eq_self aleph0_le_continuum] at h2
  have h3 : #(Set (Set ℝ)) = (2 : Cardinal) ^ ((2 : Cardinal) ^ 𝔠) := by
    rw [mk_set, mk_set, mk_real]
  rw [h3] at h1
  exact absurd (h1.trans h2) (not_le.2 (cantor _))

/-- `TBE-OP-10556` has a positive answer. -/
theorem curated100Frontier10556 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10556 := by
  obtain ⟨φ, hφ⟩ := exists_not_weightAtMostContinuum
  exact ⟨Carrier, ultraTop (ultra φ), biconnectedSpace _, mk_carrier, hφ⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10556
