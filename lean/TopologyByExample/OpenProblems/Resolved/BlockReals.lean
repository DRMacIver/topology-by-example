/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.SelectionAndReals
public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.OpenProblems.Resolved.BlockCodes
import TopologyByExample.OpenProblems.Resolved.TauUnions
import TopologyByExample.OpenProblems.Resolved.TauPuncture

/-!
# Two sets of reals with the τ-cover property

Under the continuum hypothesis there are two sets of reals in which every open ω-cover contains two
disjoint τ-covers, but which have open τ-covers without γ-subcovers, and the union of which does
not satisfy `S_fin(Τ, Τ)` or `U_fin(𝒪, Τ)`. So under the continuum hypothesis the property that
open ω-covers contain τ-covers does not imply the property that they contain γ-covers, the
splitting property for ω-covers and τ-covers does not imply that for τ-covers and γ-covers, and the
properties `S_fin(Τ, Τ)` and `U_fin(𝒪, Τ)` are not preserved by unions of two sets of reals.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.BlockSequences

open SelectionPrinciples TauSelections

/-- The image of a set under an embedding is parametrized by the set. -/
theorem exists_code {e : (ℕ → Bool) → ℝ} (he : IsEmbedding e) (B : Set (ℕ → Bool)) :
    ∃ r : ↥(e '' B) → ℕ → Bool, IsInducing r ∧ (∀ z, r z ∈ B) ∧ ∀ x ∈ B, ∃ z, r z = x := by
  choose r hr using fun z : ↥(e '' B) ↦ z.property
  refine ⟨r, (he.isInducing.of_comp_iff).mp ?_, fun z ↦ (hr z).1, fun x hx ↦
    ⟨⟨e x, mem_image_of_mem e hx⟩, he.injective (hr _).2⟩⟩
  rw [show e ∘ r = Subtype.val from funext fun z ↦ (hr z).2]
  exact .subtypeVal

/-- Finite selections from covers by intervals: the statement for a space that contains two
towers. -/
theorem not_sfin_and_not_ufin {X : Type} [TopologicalSpace X] {r : X → ℕ → Bool}
    (hr : Continuous r) {T : Bool → Set (Set ℕ)} (hT : ∀ c, IsTower (T c))
    (hsep : ∀ W : Set (ℕ × ℕ), (∀ m, {p ∈ W | p.1 = m}.Finite) →
      (∃ c, ∃ t ∈ T c, {p ∈ W | Meets t p}.Finite) ∨
      ∃ t ∈ T true, ∃ t' ∈ T false, {p ∈ W | Meets t p ∧ ¬Meets t' p}.Infinite ∧
        {p ∈ W | Meets t' p ∧ ¬Meets t p}.Infinite)
    (hrT : ∀ x, ∃ c, supp (r x) ∈ T c) (hrs : ∀ c, ∀ t ∈ T c, ∃ x, supp (r x) = t) :
    ¬SelectionSfin (tauCovers X) (tauCovers X) ∧ ¬SelectionUfin (openCovers X) (tauCovers X) := by
  let U (m i : ℕ) : Set X := hit r (m, m + 1 + i)
  have hUmono (m) : Monotone (U m) := fun i j hij x ⟨n, hn, h1, h2⟩ ↦
    ⟨n, hn, h1, h2.trans_le (Nat.add_le_add_left hij _)⟩
  have hγ (m) : range (U m) ∈ gammaCovers X := by
    refine range_mem_gammaCovers_of_eventually _ (fun i ↦ isOpen_hit hr _)
      (fun i ↦ hit_ne_univ (hT true) (hrs true) _) fun x ↦ ?_
    obtain ⟨c, hc⟩ := hrT x
    obtain ⟨n, hn, hmn⟩ := ((hT c).infinite _ hc).exists_gt m
    filter_upwards [eventually_ge_atTop n] with i hi
    exact ⟨n, hn, hmn.le, show n < m + 1 + i by lia⟩
  have hinj := hit_injOn (hT true) (hrs true)
  have hsec {A : Set (Set X)} (hA : A.Finite) (m : ℕ) :
      {p : ℕ × ℕ | p.1 < p.2 ∧ p.1 = m ∧ hit r p ∈ A}.Finite := by
    refine Finite.of_finite_image (f := hit r) (hA.subset ?_) (hinj.mono fun p hp ↦ hp.1)
    rintro _ ⟨p, hp, rfl⟩
    exact hp.2.2
  constructor
  · intro h
    obtain ⟨ℱ, hℱ, hτ⟩ := h (fun m ↦ range (U m)) fun m ↦ gammaCovers_subset_tauCovers (hγ m)
    refine not_tauCover hT hsep hrs (W := {p | p.1 < p.2 ∧ hit r p ∈ ℱ p.1}) (fun p hp ↦ hp.1)
      (fun m ↦ (hsec (hℱ m).1 m).subset ?_) (fun u _ ↦ ?_) hτ
    · rintro p ⟨hp, rfl⟩
      exact ⟨hp.1, rfl, hp.2⟩
    · constructor
      · intro hu
        obtain ⟨m, hm⟩ := mem_iUnion.mp hu
        obtain ⟨i, rfl⟩ := (hℱ m).2 hm
        exact ⟨(m, m + 1 + i), ⟨show m < m + 1 + i by lia, hm⟩, rfl⟩
      · rintro ⟨p, hp, rfl⟩
        exact mem_iUnion.mpr ⟨p.1, hp.2⟩
  · intro h
    have hnf (m) : NoFiniteSubcover (range (U m)) := fun F hF hFu ↦ by
      rcases F.eq_empty_or_nonempty with rfl | hne
      · rw [Finset.coe_empty, sUnion_empty] at hFu
        obtain ⟨x⟩ := (hγ m).1.toIsCover.nonempty_type
        exact (hFu ▸ mem_univ x : x ∈ (∅ : Set X))
      · obtain ⟨u, hu, hmax⟩ := F.finite_toSet.exists_maximal hne
        obtain ⟨i, rfl⟩ := hF hu
        refine (hit_ne_univ (hT true) (hrs true) (m, m + 1 + i)) (univ_subset_iff.mp ?_)
        rw [← hFu]
        refine sUnion_subset fun v hv ↦ ?_
        obtain ⟨j, rfl⟩ := hF hv
        rcases le_total j i with hij | hij
        · exact hUmono m hij
        · exact hmax hv (hUmono m hij)
    obtain ⟨ℱ, hℱ, hτ⟩ := h (fun m ↦ range (U m)) fun m ↦ ⟨(hγ m).1, hnf m⟩
    have hmax (m) (hm : (ℱ m).Nonempty) : ∃ i, ⋃₀ ℱ m = U m i := by
      obtain ⟨u, hu, hmax⟩ := (hℱ m).1.exists_maximal hm
      obtain ⟨i, rfl⟩ := (hℱ m).2 hu
      refine ⟨i, (sUnion_subset fun v hv ↦ ?_).antisymm (subset_sUnion_of_mem hu)⟩
      obtain ⟨j, rfl⟩ := (hℱ m).2 hv
      rcases le_total j i with hij | hij
      · exact hUmono m hij
      · exact hmax hv (hUmono m hij)
    refine not_tauCover hT hsep hrs (W := {p | p.1 < p.2 ∧ hit r p = ⋃₀ ℱ p.1})
      (fun p hp ↦ hp.1) (fun m ↦ (hsec (finite_singleton (⋃₀ ℱ m)) m).subset ?_)
      (fun u hu ↦ ?_) hτ
    · rintro p ⟨hp, rfl⟩
      exact ⟨hp.1, rfl, hp.2⟩
    · constructor
      · rintro ⟨m, rfl⟩
        obtain ⟨x, v, hv, -⟩ := hu
        obtain ⟨i, hi⟩ := hmax m ⟨v, hv⟩
        exact ⟨(m, m + 1 + i), ⟨show m < m + 1 + i by lia, hi.symm⟩, hi.symm⟩
      · rintro ⟨p, hp, rfl⟩
        exact ⟨p.1, hp.2.symm⟩

/-- The two sets of reals. -/
theorem exists_two_sets (hCH : continuum.{0} = aleph 1) :
    ∃ X : Bool → Set ℝ,
      (∀ c, ∀ 𝒰 ∈ omegaCovers (X c), ∃ 𝒰₁ 𝒰₂ : Set (Set (X c)), Disjoint 𝒰₁ 𝒰₂ ∧ 𝒰₁ ∪ 𝒰₂ = 𝒰 ∧
        (∃ 𝒱₁ ⊆ 𝒰₁, 𝒱₁ ∈ tauCovers (X c)) ∧ ∃ 𝒱₂ ⊆ 𝒰₂, 𝒱₂ ∈ tauCovers (X c)) ∧
      (∀ c, ∃ 𝒰 ∈ tauCovers (X c), ∀ 𝒱 ⊆ 𝒰, 𝒱 ∉ gammaCovers (X c)) ∧
      ¬SelectionSfin (tauCovers ↥(X true ∪ X false)) (tauCovers ↥(X true ∪ X false)) ∧
      ¬SelectionUfin (openCovers ↥(X true ∪ X false)) (tauCovers ↥(X true ∪ X false)) := by
  obtain ⟨T, hT, hsep⟩ := exists_towers hCH
  obtain ⟨e, -, hec, hei⟩ := isClosed_univ.exists_nat_bool_injection_of_not_countable
    Cardinal.not_countable_real
  have he : IsEmbedding e := (hec.isClosedEmbedding hei).isEmbedding
  have hchar {t : Set ℕ} {S : Set (Set ℕ)} : t ∈ S → supp (char t) ∈ S := fun h ↦
    (supp_char t).symm ▸ h
  have hX (c) : ∃ r : ↥(e '' (char '' T c)) → ℕ → Bool, IsInducing r ∧
      (∀ z, supp (r z) ∈ T c) ∧ ∀ t ∈ T c, ∃ z, supp (r z) = t := by
    obtain ⟨r, hr, hrB, hrs⟩ := exists_code he (char '' T c)
    refine ⟨r, hr, fun z ↦ ?_, fun t ht ↦ ?_⟩
    · obtain ⟨t, ht, h⟩ := hrB z
      exact h ▸ hchar ht
    · obtain ⟨z, hz⟩ := hrs _ (mem_image_of_mem char ht)
      exact ⟨z, hz ▸ supp_char t⟩
  choose r hr hrT hrs using hX
  refine ⟨fun c ↦ e '' (char '' T c), fun c 𝒰 h𝒰 ↦ split_omega_tau (hr c) (hT c) (hrT c) (hrs c) h𝒰,
    fun c ↦ exists_tauCover_no_gamma (hr c).continuous (hT c) (hrT c) (hrs c), ?_⟩
  rw [← image_union]
  obtain ⟨r, hr, hrB, hrs⟩ := exists_code he (char '' T true ∪ char '' T false)
  refine not_sfin_and_not_ufin hr.continuous hT hsep (fun z ↦ ?_) fun c t ht ↦ ?_
  · rcases hrB z with ⟨t, ht, h⟩ | ⟨t, ht, h⟩
    · exact ⟨true, h ▸ hchar ht⟩
    · exact ⟨false, h ▸ hchar ht⟩
  · obtain ⟨z, hz⟩ := hrs (char t) <| by
      cases c
      · exact .inr (mem_image_of_mem _ ht)
      · exact .inl (mem_image_of_mem _ ht)
    exact ⟨z, hz ▸ supp_char t⟩

/-- Under the continuum hypothesis there is a set of reals in which every open ω-cover contains a
τ-cover, but not every open ω-cover contains a γ-cover. -/
theorem op2625 (hCH : continuum.{0} = aleph 1) : ¬SelectionAndReals.OmegaGammaEqualsOmegaTau := by
  intro h
  obtain ⟨X, hX, hγ, -⟩ := exists_two_sets hCH
  obtain ⟨𝒰, h𝒰, hn⟩ := hγ true
  obtain ⟨𝒱, h𝒱, h𝒱γ⟩ := (h (X true)).mpr (fun 𝒰 h𝒰 ↦ by
    obtain ⟨𝒰₁, 𝒰₂, -, hu, ⟨𝒱, h𝒱, hτ⟩, -⟩ := hX true 𝒰 h𝒰
    exact ⟨𝒱, h𝒱.trans (hu ▸ subset_union_left), hτ⟩) 𝒰 (tauCovers_subset_omegaCovers h𝒰)
  exact hn 𝒱 h𝒱 h𝒱γ

/-- Under the continuum hypothesis, `Split(Ω, Τ)` does not imply `Split(Τ, Γ)` for sets of
reals. -/
theorem op4805 (hCH : continuum.{0} = aleph 1) :
    ¬SelectionAndReals.SplitOmegaTauImpliesSplitTauGamma := by
  intro h
  obtain ⟨X, hX, hγ, -⟩ := exists_two_sets hCH
  obtain ⟨𝒰, h𝒰, hn⟩ := hγ true
  obtain ⟨𝒰₁, 𝒰₂, -, hu, ⟨𝒱, h𝒱, h𝒱γ⟩, -⟩ := h (X true) (hX true) 𝒰 h𝒰
  exact hn 𝒱 (h𝒱.trans (hu ▸ subset_union_left)) h𝒱γ

/-- The sets of reals satisfy `S_fin(Ω, Τ)`. -/
theorem sfin_of_split {X : Set ℝ} (hX : ∀ 𝒰 ∈ omegaCovers X, ∃ 𝒰₁ 𝒰₂ : Set (Set X),
    Disjoint 𝒰₁ 𝒰₂ ∧ 𝒰₁ ∪ 𝒰₂ = 𝒰 ∧ (∃ 𝒱₁ ⊆ 𝒰₁, 𝒱₁ ∈ tauCovers X) ∧
      ∃ 𝒱₂ ⊆ 𝒰₂, 𝒱₂ ∈ tauCovers X) : SelectionSfin (omegaCovers X) (tauCovers X) :=
  sfin_omegaTau fun 𝒰 h𝒰 ↦ by
    obtain ⟨𝒰₁, 𝒰₂, -, hu, ⟨𝒱, h𝒱, hτ⟩, -⟩ := hX 𝒰 h𝒰
    exact ⟨𝒱, h𝒱.trans (hu ▸ subset_union_left), hτ⟩

/-- Under the continuum hypothesis, `S_fin(Τ, Τ)` is not preserved by unions of two sets of
reals. -/
theorem op3741 (hCH : continuum.{0} = aleph 1) : ¬Opit2Ch01To17.TsabanSfinTauTauAdditive := by
  intro h
  obtain ⟨X, hX, -, hn, -⟩ := exists_two_sets hCH
  have h1 (c) : SelectionSfin (tauCovers (X c)) (tauCovers (X c)) := fun 𝒰 h𝒰 ↦
    sfin_of_split (hX c) 𝒰 fun n ↦ tauCovers_subset_omegaCovers (h𝒰 n)
  exact hn (h _ _ (h1 true) (h1 false))

/-- Under the continuum hypothesis, `U_fin(𝒪, Τ)` is not preserved by unions of two sets of
reals. -/
theorem op3432 (hCH : continuum.{0} = aleph 1) : ¬Opit2Ch01To17.TsabanUfinOpenTauAdditive := by
  intro h
  obtain ⟨X, hX, -, -, hn⟩ := exists_two_sets hCH
  have h1 (c) := ufin_of_sfin (sfin_of_split (hX c))
  exact hn (h _ _ (h1 true) (h1 false))

end TopologyByExample.OpenProblems.Resolved.BlockSequences
