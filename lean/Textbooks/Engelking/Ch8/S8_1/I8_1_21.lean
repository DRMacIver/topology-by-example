import Engelking.Glossary.Ch8
import Engelking.Ch8.S8_1.I8_1_10
open Set Topology
namespace Engelking

universe u

section Helpers

variable {X : Type u}

/-- The entourages `{(x,y) : ρ(x,y) < δ}` of a pseudometric are entourages of the diagonal. -/
private lemma isDiag_pseudoEntourage {ρ : X → X → ℝ} (hρ : IsPseudometric ρ) (i : ℕ) :
    IsDiagEntourage (pseudoEntourage ρ i) := by
  refine ⟨?_, ?_⟩
  · intro p hp
    have hab : p.1 = p.2 := hp
    show ρ p.1 p.2 < 1 / (2 : ℝ) ^ i
    rw [← hab, hρ.1 p.1]
    positivity
  · ext ⟨a, b⟩
    show ρ b a < 1 / (2 : ℝ) ^ i ↔ ρ a b < 1 / (2 : ℝ) ^ i
    rw [hρ.2.2.1 a b]

/-- Given `E` and `W` in a uniformity, there is a member `E'` of the uniformity with `E' ⊆ W` and
`E'`-triple composites inside `E`. -/
private lemma exists_small_step {U : Set (Set (X × X))} (hU : IsUniformity U)
    (E W : Set (X × X)) :
    ∃ E' : Set (X × X), E ∈ U → W ∈ U → E' ∈ U ∧ E' ⊆ W ∧ relPow E' 3 ⊆ E := by
  by_cases h : E ∈ U ∧ W ∈ U
  · obtain ⟨hE, hW⟩ := h
    obtain ⟨H, hH, hHH⟩ := hU.comp E hE
    obtain ⟨K, hK, hKK⟩ := hU.comp H hH
    refine ⟨K ∩ H ∩ W, fun _ _ => ⟨hU.inter _ (hU.inter _ hK _ hH) _ hW, inter_subset_right, ?_⟩⟩
    rintro ⟨p, q⟩ hpq
    change (p, q) ∈ SetRel.comp (SetRel.comp (K ∩ H ∩ W) (K ∩ H ∩ W)) (K ∩ H ∩ W) at hpq
    obtain ⟨b, ⟨c, h1, h2⟩, h3⟩ := hpq
    have hpb : (p, b) ∈ H := hKK ⟨c, h1.1.1, h2.1.1⟩
    exact hHH ⟨b, hpb, h3.1.2⟩
  · exact ⟨W, fun hE hW => absurd ⟨hE, hW⟩ h⟩

end Helpers

/-- Engelking 8.1.21. A uniformity `𝒰` on a set `X` is induced by a metric on `X` exactly when its
weight `w(𝒰)` is at most `ℵ₀`, i.e. when it has a countable base. -/
theorem isMetrizableUniformity_iff_uniformityWeight_le_aleph0 {X : Type u}
    {U : Set (Set (X × X))} (hU : IsUniformity U) :
    IsMetrizableUniformity U ↔ uniformityWeight U ≤ Cardinal.aleph0.{u} := by
  constructor
  · rintro ⟨ρ, ⟨hρ, -⟩, hmU⟩
    have hbase : IsBaseForUniformity U (Set.range fun n : ℕ => pseudoEntourage ρ (n + 1)) := by
      refine ⟨?_, ?_⟩
      · rintro _ ⟨n, rfl⟩
        rw [← hmU]
        exact ⟨isDiag_pseudoEntourage hρ _, ρ, Set.mem_singleton _, n + 1, by omega,
          isDiag_pseudoEntourage hρ _, subset_rfl⟩
      · intro V hV
        rw [← hmU] at hV
        obtain ⟨_, σ, hσ, i, hi, _, hsub⟩ := hV
        rw [Set.mem_singleton_iff] at hσ
        rw [hσ] at hsub
        obtain ⟨n, rfl⟩ : ∃ n, i = n + 1 := ⟨i - 1, by omega⟩
        exact ⟨pseudoEntourage ρ (n + 1), ⟨n, rfl⟩, hsub⟩
    have hcount : uniformityWeight U ≤ Cardinal.aleph0.{u} := by
      have hmem : Cardinal.mk (Set.range fun n : ℕ => pseudoEntourage ρ (n + 1)) ∈
          {κ : Cardinal.{u} | ∃ B : Set (Set (X × X)), IsBaseForUniformity U B ∧
            κ = Cardinal.mk B} :=
        ⟨_, hbase, rfl⟩
      unfold uniformityWeight
      exact le_trans (csInf_le' hmem)
        (Cardinal.mk_le_aleph0_iff.2 (Set.countable_coe_iff.2 (Set.countable_range _)))
    exact hcount
  · intro hcount
    obtain ⟨B, hB, hwB⟩ : ∃ B : Set (Set (X × X)), IsBaseForUniformity U B ∧
        uniformityWeight U = Cardinal.mk B := by
      have hne : {κ : Cardinal.{u} | ∃ B : Set (Set (X × X)), IsBaseForUniformity U B ∧
          κ = Cardinal.mk B}.Nonempty :=
        ⟨_, U, ⟨subset_rfl, fun V hV => ⟨V, hV, subset_rfl⟩⟩, rfl⟩
      unfold uniformityWeight
      obtain ⟨B, hB, hκ⟩ := csInf_mem hne
      exact ⟨B, hB, hκ⟩
    have hBle : Cardinal.mk B ≤ Cardinal.aleph0.{u} := by
      rw [← hwB]
      exact hcount
    have hBcount : Countable B := Cardinal.mk_le_aleph0_iff.1 hBle
    have hBne : Nonempty B := by
      obtain ⟨V, hV⟩ := hU.nonempty
      obtain ⟨W, hW, -⟩ := hB.2 V hV
      exact ⟨⟨W, hW⟩⟩
    obtain ⟨F, hFB, hFsurj⟩ : ∃ F : ℕ → Set (X × X), (∀ n, F n ∈ B) ∧
        ∀ W ∈ B, ∃ n, F n = W := by
      obtain ⟨f, hf⟩ := exists_surjective_nat B
      refine ⟨fun n => (f n : Set (X × X)), fun n => (f n).2, fun W hW => ?_⟩
      obtain ⟨n, hn⟩ := hf ⟨W, hW⟩
      exact ⟨n, congrArg Subtype.val hn⟩
    have hunivU : (univ : Set (X × X)) ∈ U := by
      obtain ⟨V₀, hV₀⟩ := hU.nonempty
      exact hU.up V₀ hV₀ univ ⟨subset_univ _, preimage_univ⟩ (subset_univ _)
    choose g hg using exists_small_step hU
    obtain ⟨V, hV0, hVs⟩ : ∃ V : ℕ → Set (X × X), V 0 = univ ∧
        ∀ n, V (n + 1) = g (V n) (F n) :=
      ⟨fun n => Nat.rec (motive := fun _ => Set (X × X)) univ (fun k E => g E (F k)) n,
        rfl, fun n => rfl⟩
    have hVU : ∀ n, V n ∈ U := by
      intro n
      induction n with
      | zero => rw [hV0]; exact hunivU
      | succ n ih =>
        rw [hVs n]
        exact (hg (V n) (F n) ih (hB.1 (hFB n))).1
    have hstep : ∀ i : ℕ, 1 ≤ i → relPow (V (i + 1)) 3 ⊆ V i := by
      intro i _
      rw [hVs i]
      exact (hg (V i) (F i) (hVU i) (hB.1 (hFB i))).2.2
    have hFsub : ∀ n, V (n + 1) ⊆ F n := by
      intro n
      rw [hVs n]
      exact (hg (V n) (F n) (hVU n) (hB.1 (hFB n))).2.1
    obtain ⟨ρ, hρ, hbd⟩ := exists_pseudometric_of_entourage_seq U hU V hVU hV0 hstep
    have hmet : ∀ x y, ρ x y = 0 → x = y := by
      intro x y hxy
      by_contra hne
      have hnot : (x, y) ∉ ⋂₀ U := by
        rw [hU.sInter_eq]
        intro h
        exact hne h
      rw [mem_sInter] at hnot
      push Not at hnot
      obtain ⟨E, hE, hxyE⟩ := hnot
      obtain ⟨W, hW, hWE⟩ := hB.2 E hE
      obtain ⟨n, rfl⟩ := hFsurj W hW
      have h1 : (x, y) ∈ V (n + 1) :=
        (hbd (n + 1) (by omega)).1 (show ρ x y < 1 / (2 : ℝ) ^ (n + 1) by rw [hxy]; positivity)
      exact hxyE (hWE (hFsub n h1))
    have hmetU : metricUniformity ρ = U := by
      ext V'
      constructor
      · rintro ⟨hdV, σ, hσ, i, hi, -, hsub⟩
        rw [Set.mem_singleton_iff] at hσ
        rw [hσ] at hsub
        have hVi : V (i + 1) ⊆ V' := by
          intro p hp
          apply hsub
          have h1 : ρ p.1 p.2 ≤ 1 / (2 : ℝ) ^ (i + 1) := (hbd (i + 1) (by omega)).2 hp
          have h2 : (1 : ℝ) / 2 ^ (i + 1) < 1 / 2 ^ i :=
            one_div_lt_one_div_of_lt (by positivity)
              (pow_lt_pow_right₀ (by norm_num) (by omega))
          show ρ p.1 p.2 < 1 / (2 : ℝ) ^ i
          linarith
        exact hU.up _ (hVU (i + 1)) V' hdV hVi
      · intro hV'
        obtain ⟨W, hW, hWV'⟩ := hB.2 V' hV'
        obtain ⟨n, rfl⟩ := hFsurj W hW
        refine ⟨hU.diag V' hV', ρ, Set.mem_singleton _, n + 1, by omega,
          isDiag_pseudoEntourage hρ _, ?_⟩
        intro p hp
        exact hWV' (hFsub n ((hbd (n + 1) (by omega)).1 hp))
    exact ⟨ρ, ⟨hρ, hmet⟩, hmetU⟩

end Engelking
