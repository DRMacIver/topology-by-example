/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LambdaBranches

/-!
# Strict Fréchet selection from the λ′ condition

An ultrafilter concentrating on words of unbounded length picks an
infinite word by choosing one letter at every coordinate. A compact set
of branches missing that word can be excluded by finitely many coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LambdaBranches

open OpenProblems.Solutions.TbeOp0149
open LambdaPrimeFan (tests tests_spec)

private def matchesAt (i : ℕ) (e : Bool) : Set Point :=
  {s | ∃ h : i < s.len, s.bit ⟨i, h⟩ = e}

private theorem letter (p : Ultrafilter Point) (hp : (p : Filter Point) ≤ cofinite) (i : ℕ) :
    ∃ e, matchesAt i e ∈ p := by
  by_cases h : matchesAt i true ∈ p
  · exact ⟨true, h⟩
  refine ⟨false, ?_⟩
  have hn : ∀ᶠ s in (p : Filter Point), i < s.len := by
    filter_upwards [hp (finite_short i).compl_mem_cofinite] with s hs
    exact lt_of_not_ge hs
  filter_upwards [hn, Ultrafilter.compl_mem_iff_notMem.mpr h] with s hs h'
  exact ⟨hs, Bool.eq_false_iff.mpr fun e ↦ h' ⟨hs, e⟩⟩

private def avoid (x : Point) (K : Set Cantor) :=
  {s : Point | s = x ∨ ∀ b ∈ K, s ∉ path b}

private theorem centre {x : Point} (p : Ultrafilter Point) (hp : (p : Filter Point) ≤ 𝓝 x) :
    ∃ b : Cantor, ∀ K : Set Cantor, IsClosed K → b ∉ K → avoid x K ∈ p := by
  rcases p.le_cofinite_or_eq_pure with hf | ⟨y, rfl⟩
  · choose b hb using letter p hf
    refine ⟨b, fun K hc hk ↦ ?_⟩
    let U (i : ℕ) := {c : Cantor | c i ≠ b i}
    have ho (i) : IsOpen (U i) := isClosed_singleton.isOpen_compl.preimage (continuous_apply i)
    have hcov : K ⊆ ⋃ i, U i := fun c h ↦ mem_iUnion.mpr (Function.ne_iff.mp
      (show c ≠ b from fun e ↦ hk (e ▸ h)))
    obtain ⟨t, ht⟩ := hc.isCompact.elim_finite_subcover U ho hcov
    have hm : ∀ᶠ s in (p : Filter Point), ∀ i ∈ t, s ∈ matchesAt i (b i) :=
      (eventually_all_finset t).mpr fun i _ ↦ hb i
    filter_upwards [hm] with s hs
    refine .inr fun c h h' ↦ ?_
    obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.mp (ht h)
    obtain ⟨hl, he⟩ := hs i hi
    exact hi' ((h' ⟨i, hl⟩).trans he)
  have := t1
  have he : y = x := by
    by_contra h
    have h' : y ∈ ({y} : Set Point)ᶜ := hp
      (isClosed_singleton.isOpen_compl.mem_nhds (show x ≠ y from Ne.symm h))
    exact h' rfl
  exact ⟨fun _ ↦ false, fun _ _ _ ↦ Or.inl he⟩

private theorem choose_tests {p : ℕ → Ultrafilter Point} {A : ℕ → Set Point}
    (ha : ∀ n, A n ∈ p n) {S : Set (Set Point)} (hc : S.Countable)
    (hs : ∀ U ∈ S, ∀ n, U ∈ p n) :
    ∃ f : ℕ → Point, (∀ n, f n ∈ A n) ∧ ∀ U ∈ S, ∀ᶠ n in atTop, f n ∈ U := by
  obtain ⟨V, hv⟩ := (hc.insert univ).exists_eq_range (insert_nonempty _ _)
  have hm (i n : ℕ) : V i ∈ p n := by
    have h : V i ∈ insert univ S := hv.symm ▸ mem_range_self i
    rcases h with h | h
    · rw [h]
      exact univ_mem
    exact hs _ h n
  have he (n : ℕ) : ∃ y ∈ A n, ∀ i ≤ n, y ∈ V i := by
    have hd : ∀ᶠ y in (p n : Filter Point), ∀ i ∈ Iic n, y ∈ V i :=
      (eventually_all_finite (finite_Iic n)).mpr fun i _ ↦ hm i n
    exact (Eventually.and (show ∀ᶠ y in (p n : Filter Point), y ∈ A n from ha n) hd).exists
  choose f hf hg using he
  refine ⟨f, hf, fun U hu ↦ ?_⟩
  obtain ⟨i, rfl⟩ := (show U ∈ range V by rw [← hv]; exact Or.inr hu)
  exact (eventually_ge_atTop i).mono fun n hn ↦ hg n i hn

/-- The λ′ property reduces all paths to countably many tests for each
sequence of sets with a common closure point. -/
theorem strict : StrictlyFrechetUrysohn Point := by
  intro A x hx
  have := t1
  let (n : ℕ) : (𝓝[A n] x).NeBot := mem_closure_iff_nhdsWithin_neBot.mp (hx n)
  let p (n : ℕ) := Ultrafilter.of (𝓝[A n] x)
  have hp (n) : (p n : Filter Point) ≤ 𝓝 x := (Ultrafilter.of_le _).trans nhdsWithin_le_nhds
  have ha (n) : A n ∈ p n := Ultrafilter.of_le _ self_mem_nhdsWithin
  choose b hb using fun n ↦ centre (p n) (hp n)
  obtain ⟨K, hk, hd, hcov⟩ := tests_spec.1 (range b) (countable_range b)
  let R := {c ∈ range b | c ∈ tests ∧ x ∉ path c}
  let S := ((fun y ↦ ({y} : Set Point)ᶜ) '' {x}ᶜ) ∪ ((fun c ↦ (path c)ᶜ) '' R)
    ∪ range (fun j ↦ avoid x (K j))
  have hc : S.Countable :=
    (((to_countable _).image _).union (((countable_range b).mono
      (show R ⊆ range b from fun _ h ↦ h.1)).image _)).union (countable_range _)
  have hs : ∀ U ∈ S, ∀ n, U ∈ p n := by
    rintro _ ((⟨y, hy, rfl⟩ | ⟨c, hc, rfl⟩) | ⟨j, rfl⟩) n
    · exact hp n (isClosed_singleton.isOpen_compl.mem_nhds
        (show x ≠ y from (show y ≠ x from hy).symm))
    · exact hp n (((isClosed_path c).mpr hc.2.1).isOpen_compl.mem_nhds hc.2.2)
    exact hb n _ (hk j) fun h ↦ disjoint_left.mp (hd j) h (mem_range_self n)
  obtain ⟨f, hf, he⟩ := choose_tests ha hc hs
  refine ⟨f, hf, tendsto_nhds.mpr fun U ho hu ↦ ?_⟩
  obtain ⟨E, F, hF, hE, hfin, hn, ht⟩ := ho x hu
  have h₁ : ∀ᶠ n in atTop, ∀ y ∈ E, f n = y → y ∈ U := by
    refine (eventually_all_finite hE).mpr fun y _ ↦ ?_
    by_cases h : y ∈ U
    · exact Eventually.of_forall fun _ _ ↦ h
    filter_upwards [he _ (.inl (.inl ⟨y, (show y ≠ x from fun e ↦ h (e.symm ▸ hu)), rfl⟩))]
      with n h' h''
    exact (h' h'').elim
  have h₂ : ∀ᶠ n in atTop, ∀ c ∈ F, f n ∉ path c := by
    refine (eventually_all_finite hfin).mpr fun c h ↦ ?_
    by_cases hm : c ∈ range b
    · exact he _ (.inl (.inr ⟨c, ⟨hm, hF h, hn c h⟩, rfl⟩))
    obtain ⟨j, hj⟩ := hcov c (hF h) hm
    filter_upwards [he _ (.inr (mem_range_self j))] with n hn'
    rcases hn' with hh | hh
    · rw [hh]
      exact hn c h
    exact hh c hj
  filter_upwards [h₁, h₂] with n h k
  by_contra hh
  rcases ht _ hh with h' | ⟨c, hc, h'⟩
  · exact hh (h _ h' rfl)
  exact k c hc h'

end TopologyByExample.LambdaBranches
