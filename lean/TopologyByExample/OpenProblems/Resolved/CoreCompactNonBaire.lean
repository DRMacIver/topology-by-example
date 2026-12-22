/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Theorems.DomainTheoryCore

/-!
# Sequences in core-compact spaces that are not Baire

A core-compact space that is not a Baire space contains an injective sequence which converges to
each of its own terms. Consequently a core-compact space, in particular a locally compact one, is a
Baire space if sequential limits are unique, if it is sequentially discrete, or if it has no
injective convergent sequence.

For the proof take dense open sets `D n` whose intersection misses a nonempty open set, and
nonempty open sets `E n` in it with `E (n + 1)` way below `E n ∩ D n`. Choose a maximal family `I`
of open sets, closed under finite unions, no member of which contains any `E n`. Let `L` be the set
of points with no neighbourhood in `I`. Since `E (n + 1)` is way below `E n ∩ D n`, the latter
contains a point `x n` of `L`. If `V` is an open neighbourhood of a point of `L`, maximality gives
`W ∈ I` and `n` with `E n ⊆ W ∪ V`. As `L` misses `W`, the set `V` contains `x m` for all `m ≥ n`.
Thus the sequence converges to every point of `L`. No point is in every `E n`, so the sequence has
an injective subsequence.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.CoreCompactNonBaire

variable {X : Type*} [TopologicalSpace X]

/-- Families of open sets that are closed under binary unions and have no member containing a term
of the sequence `E`. -/
def Small (E : ℕ → Set X) (I : Set (Set X)) : Prop :=
  ∅ ∈ I ∧ (∀ A ∈ I, ∀ B ∈ I, A ∪ B ∈ I) ∧ (∀ A ∈ I, IsOpen A) ∧ ∀ A ∈ I, ∀ n, ¬ E n ⊆ A

/-- Every sequence of nonempty sets has a maximal small family. -/
theorem exists_maximal_small {E : ℕ → Set X} (hE : ∀ n, (E n).Nonempty) :
    ∃ I, Maximal (Small E) I := by
  have h₀ : Small E {∅} := by
    refine ⟨rfl, ?_, ?_, ?_⟩
    · rintro A rfl B rfl
      exact union_empty _
    · rintro A rfl
      exact isOpen_empty
    · rintro A rfl n h
      exact (hE n).ne_empty (subset_empty_iff.mp h)
  obtain ⟨I, -, hI⟩ := zorn_subset_nonempty {I | Small E I} (fun c hc hchain hne ↦ by
    refine ⟨⋃₀ c, ⟨?_, ?_, ?_, ?_⟩, fun s hs ↦ subset_sUnion_of_mem hs⟩
    · obtain ⟨J, hJ⟩ := hne
      exact ⟨J, hJ, (hc hJ).1⟩
    · rintro A ⟨J, hJ, hA⟩ B ⟨K, hK, hB⟩
      rcases hchain.total hJ hK with h | h
      · exact ⟨K, hK, (hc hK).2.1 A (h hA) B hB⟩
      · exact ⟨J, hJ, (hc hJ).2.1 A hA B (h hB)⟩
    · rintro A ⟨J, hJ, hA⟩
      exact (hc hJ).2.2.1 A hA
    · rintro A ⟨J, hJ, hA⟩
      exact (hc hJ).2.2.2 A hA) {∅} h₀
  exact ⟨I, hI⟩

/-- An open set outside a maximal small family covers some term of the sequence together with a
member of the family. -/
theorem exists_subset_union {E : ℕ → Set X} {I : Set (Set X)} (hI : Maximal (Small E) I)
    {V : Set X} (hV : IsOpen V) (hVI : V ∉ I) : ∃ W ∈ I, ∃ n, E n ⊆ W ∪ V := by
  by_contra! h
  obtain ⟨h₀, hU, hO, hS⟩ := hI.prop
  have hJ : Small E (I ∪ (fun W ↦ W ∪ V) '' I) := by
    refine ⟨Or.inl h₀, ?_, ?_, ?_⟩
    · rintro A (hA | ⟨A, hA, rfl⟩) B (hB | ⟨B, hB, rfl⟩)
      · exact Or.inl (hU A hA B hB)
      · exact Or.inr ⟨A ∪ B, hU A hA B hB, union_assoc A B V⟩
      · exact Or.inr ⟨A ∪ B, hU A hA B hB, union_right_comm A B V⟩
      · exact Or.inr ⟨A ∪ B, hU A hA B hB, union_union_distrib_right A B V⟩
    · rintro A (hA | ⟨A, hA, rfl⟩)
      · exact hO A hA
      · exact (hO A hA).union hV
    · rintro A (hA | ⟨A, hA, rfl⟩)
      · exact hS A hA
      · exact h A hA
  exact hVI (hI.le_of_ge hJ subset_union_left (Or.inr ⟨∅, h₀, empty_union V⟩))

/-- A small family is closed under finite unions. -/
theorem Small.sUnion_mem {E : ℕ → Set X} {I : Set (Set X)} (hI : Small E I) {F : Set (Set X)}
    (hF : F.Finite) (h : F ⊆ I) : ⋃₀ F ∈ I := by
  induction F, hF using Set.Finite.induction_on with
  | empty => simpa using hI.1
  | insert _ _ ih =>
    rw [sUnion_insert]
    exact hI.2.1 _ (h (mem_insert _ _)) _ (ih ((subset_insert _ _).trans h))

omit [TopologicalSpace X] in
/-- A sequence in which each value is eventually avoided has an injective subsequence. -/
theorem exists_strictMono_injective {x : ℕ → X} (h : ∀ m, ∀ᶠ n in atTop, x n ≠ x m) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ Function.Injective (x ∘ φ) := by
  have hs (N : ℕ) : ∃ M, N < M ∧ ∀ n ≥ M, ∀ m ≤ N, x n ≠ x m := by
    have he : ∀ᶠ n in atTop, ∀ m ∈ Iic N, x n ≠ x m :=
      (eventually_all_finite (finite_Iic N)).mpr fun m _ ↦ h m
    obtain ⟨M, hM⟩ := eventually_atTop.mp he
    exact ⟨max M (N + 1), by omega, fun n hn ↦ hM n (by omega)⟩
  choose g hg hg' using hs
  let φ : ℕ → ℕ := fun n ↦ g^[n] 0
  have hφ (n : ℕ) : φ (n + 1) = g (φ n) := Function.iterate_succ_apply' g n 0
  have hm : StrictMono φ := strictMono_nat_of_lt_succ fun n ↦ (hφ n).symm ▸ hg _
  have hne {i j : ℕ} (hij : i < j) : x (φ j) ≠ x (φ i) :=
    hg' (φ i) _ (hφ i ▸ hm.monotone hij) _ le_rfl
  refine ⟨φ, hm, fun i j hij ↦ ?_⟩
  rcases lt_trichotomy i j with h | h | h
  · exact (hne h hij.symm).elim
  · exact h
  · exact (hne h hij).elim

/-- A core-compact space that is not a Baire space contains an injective sequence converging to
each of its own terms. -/
theorem exists_injective_tendsto [CoreCompactSpace X] (hX : ¬ BaireSpace X) :
    ∃ f : ℕ → X, Function.Injective f ∧ ∀ m, Tendsto f atTop (𝓝 (f m)) := by
  obtain ⟨D, hDo, hDd, hD⟩ : ∃ D : ℕ → Set X,
      (∀ n, IsOpen (D n)) ∧ (∀ n, Dense (D n)) ∧ ¬ Dense (⋂ n, D n) := by
    by_contra! h
    exact hX ⟨h⟩
  obtain ⟨U, hU, hUn, hUD⟩ : ∃ U : Set X, IsOpen U ∧ U.Nonempty ∧ ¬ (U ∩ ⋂ n, D n).Nonempty := by
    by_contra! h
    exact hD (dense_iff_inter_open.mpr h)
  have hs (n : ℕ) (A : {A : Set X // IsOpen A ∧ A.Nonempty}) :
      ∃ B : {B : Set X // IsOpen B ∧ B.Nonempty}, WayBelowOpen B.val (A.val ∩ D n) := by
    obtain ⟨x, hx⟩ := (hDd n).inter_open_nonempty A.val A.property.1 A.property.2
    obtain ⟨V, hV, hxV, h⟩ := CoreCompactSpace.exists_wayBelowOpen _
      (A.property.1.inter (hDo n)) x hx
    exact ⟨⟨V, hV, x, hxV⟩, h⟩
  choose g hg using hs
  let E' : ℕ → {A : Set X // IsOpen A ∧ A.Nonempty} := fun n ↦ Nat.rec ⟨U, hU, hUn⟩ g n
  let E : ℕ → Set X := fun n ↦ (E' n).val
  have hE (n : ℕ) : WayBelowOpen (E (n + 1)) (E n ∩ D n) := hg n (E' n)
  have hanti : Antitone E := antitone_nat_of_succ_le fun n ↦ (hE n).1.trans inter_subset_left
  obtain ⟨I, hI⟩ := exists_maximal_small fun n ↦ (E' n).property.2
  have hex (n : ℕ) : ∃ x ∈ E n ∩ D n, ∀ V ∈ I, x ∉ V := by
    by_contra! h
    obtain ⟨F, hFI, hF, hc⟩ := (hE n).2 I hI.prop.2.2.1 h
    exact hI.prop.2.2.2 _ (hI.prop.sUnion_mem hF hFI) (n + 1) hc
  choose x hx hxI using hex
  have hlim (m : ℕ) : Tendsto x atTop (𝓝 (x m)) := by
    refine tendsto_nhds.mpr fun V hV hm ↦ ?_
    obtain ⟨W, hW, n, hn⟩ := exists_subset_union hI hV fun h ↦ hxI m V h hm
    filter_upwards [eventually_ge_atTop n] with k hk
    exact (hn (hanti hk (hx k).1)).resolve_left (hxI k W hW)
  have hne (m : ℕ) : ∀ᶠ n in atTop, x n ≠ x m := by
    by_contra hf
    have hf' : ∃ᶠ n in atTop, x n = x m := by simpa [Filter.Frequently] using hf
    refine hUD ⟨x m, ?_, mem_iInter.mpr fun k ↦ ?_⟩
    · obtain ⟨n, -, hn⟩ := (frequently_atTop.mp hf') 0
      exact hn ▸ hanti (Nat.zero_le n) (hx n).1
    · obtain ⟨n, hkn, hn⟩ := (frequently_atTop.mp hf') (k + 1)
      exact hn ▸ ((hE k).1 (hanti hkn (hx n).1)).2
  obtain ⟨φ, hφ, hinj⟩ := exists_strictMono_injective hne
  exact ⟨x ∘ φ, hinj, fun m ↦ (hlim (φ m)).comp hφ.tendsto_atTop⟩

/-- A core-compact space without an injective convergent sequence is a Baire space. -/
theorem baireSpace_of_not_hasNontrivialConvergentSequence [CoreCompactSpace X]
    (h : ¬ HasNontrivialConvergentSequence X) : BaireSpace X := by
  by_contra hX
  obtain ⟨f, hf, hl⟩ := exists_injective_tendsto hX
  exact h ⟨f, f 0, hf, hl 0⟩

/-- A core-compact space with unique sequential limits is a Baire space. -/
theorem baireSpace_of_uniqueSequentialLimitsSpace [CoreCompactSpace X]
    [UniqueSequentialLimitsSpace X] : BaireSpace X := by
  by_contra hX
  obtain ⟨f, hf, hl⟩ := exists_injective_tendsto hX
  exact Nat.zero_ne_one (hf (UniqueSequentialLimitsSpace.eq_of_tendsto (hl 0) (hl 1)))

/-- A core-compact sequentially discrete space is a Baire space. -/
theorem baireSpace_of_sequentiallyDiscreteSpace [CoreCompactSpace X]
    [SequentiallyDiscreteSpace X] : BaireSpace X := by
  by_contra hX
  obtain ⟨f, hf, hl⟩ := exists_injective_tendsto hX
  obtain ⟨n, hn⟩ := eventually_atTop.mp
    (SequentiallyDiscreteSpace.eventually_eq_of_tendsto f (f 0) (hl 0))
  exact Nat.succ_ne_zero n (hf (hn (n + 1) (Nat.le_succ n)))

/-- TBE-OP-9210: a locally compact sequentially discrete space is a Baire space. -/
theorem not_curated100Frontier9210 : ¬ FrontierMined.Curated100Frontier9210 :=
  fun ⟨X, _, _, _, h⟩ ↦
    have := coreCompactSpace_of_locallyCompactSpace (X := X)
    h baireSpace_of_sequentiallyDiscreteSpace

/-- TBE-OP-9575: a core-compact sequentially discrete space is a Baire space. -/
theorem not_curated100Frontier9575 : ¬ FrontierMined.Curated100Frontier9575 :=
  fun ⟨_, _, _, _, h⟩ ↦ h baireSpace_of_sequentiallyDiscreteSpace

/-- TBE-OP-10354: a core-compact space with unique sequential limits is a Baire space. -/
theorem not_curated100Frontier10354 : ¬ FrontierMined.Curated100Frontier10354 :=
  fun ⟨_, _, _, _, h⟩ ↦ h baireSpace_of_uniqueSequentialLimitsSpace

/-- TBE-OP-10355: a core-compact space with no injective convergent sequence is a Baire space. -/
theorem not_curated100Frontier10355 : ¬ FrontierMined.Curated100Frontier10355 :=
  fun ⟨_, _, _, h, hs⟩ ↦ h (baireSpace_of_not_hasNontrivialConvergentSequence hs)

/-- TBE-OP-10362: a locally compact space with no injective convergent sequence is a Baire
space. -/
theorem not_curated100Frontier10362 : ¬ FrontierMined.Curated100Frontier10362 :=
  fun ⟨X, _, _, h, hs⟩ ↦
    have := coreCompactSpace_of_locallyCompactSpace (X := X)
    h (baireSpace_of_not_hasNontrivialConvergentSequence hs)

/-- TBE-OP-10685: a locally compact space with unique sequential limits is a Baire space. -/
theorem not_curated100Frontier10685 : ¬ FrontierMined.Curated100Frontier10685 :=
  fun ⟨X, _, _, _, h⟩ ↦
    have := coreCompactSpace_of_locallyCompactSpace (X := X)
    h baireSpace_of_uniqueSequentialLimitsSpace

end TopologyByExample.OpenProblems.Solutions.CoreCompactNonBaire
