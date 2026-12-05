import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_4.I1_4_17
open Set Topology Filter
namespace Engelking

/-- Local copy of the value of `f` on `ℕ₊`: it is `y₀`. -/
theorem frechet1618_map_of_mem {x : ℝ} (h : x ∈ posIntegers) : example1417Map x = none := by
  exact dite_eq_left h

/-- Local copy of the value of `f` off `ℕ₊`: it is the point `x` itself. -/
theorem frechet1618_map_of_not_mem {x : ℝ} (h : x ∉ posIntegers) :
    example1417Map x = some ⟨x, h⟩ := by
  exact dite_eq_right h

/-- The set of positive integers is closed in `ℝ`. -/
theorem frechet1618_isClosed_posIntegers : IsClosed posIntegers := by
  have : posIntegers = (Nat.cast : ℕ → ℝ) '' {n | 0 < n} := by
    ext x
    simp only [posIntegers, mem_ofPred_eq, mem_image]
    constructor
    · rintro ⟨n, hn, rfl⟩
      exact ⟨n, hn, rfl⟩
    · rintro ⟨n, hn, rfl⟩
      exact ⟨n, hn, rfl⟩
  rw [this]
  exact Nat.isClosedEmbedding_coe_real.isClosedMap _ (isClosed_discrete _)

/-- The map `f` of Example 1.4.17 is continuous (its topology is the coinduced one). -/
theorem continuous_example1417Map : Continuous example1417Map := continuous_coinduced_rng

/-- `f x = y₀` exactly when `x` is a positive integer. -/
theorem example1417Map_eq_none_iff (u : ℝ) : example1417Map u = none ↔ u ∈ posIntegers := by
  constructor
  · intro h
    by_contra hn
    rw [frechet1618_map_of_not_mem hn] at h
    simp at h
  · exact fun h => frechet1618_map_of_mem h

/-- If `O ⊆ ℝ` contains a positive integer `t` exactly when it contains some positive integer,
then `f⁻¹(f(O)) = O`. -/
theorem example1417_preimage_image (O : Set ℝ)
    (hN : ∀ t ∈ posIntegers, t ∈ O ↔ ∃ u ∈ O, u ∈ posIntegers) :
    example1417Map ⁻¹' (example1417Map '' O) = O := by
  ext t
  by_cases ht : t ∈ posIntegers
  · rw [hN t ht]
    simp only [mem_preimage, mem_image]
    constructor
    · rintro ⟨u, huO, hu⟩
      exact ⟨u, huO, (example1417Map_eq_none_iff u).1 (hu.trans (frechet1618_map_of_mem ht))⟩
    · rintro ⟨u, huO, huN⟩
      exact ⟨u, huO, (frechet1618_map_of_mem huN).trans (frechet1618_map_of_mem ht).symm⟩
  · rw [mem_preimage, mem_image, frechet1618_map_of_not_mem ht]
    constructor
    · rintro ⟨u, huO, hu⟩
      by_cases hun : u ∈ posIntegers
      · rw [frechet1618_map_of_mem hun] at hu
        simp at hu
      · rw [frechet1618_map_of_not_mem hun] at hu
        have hut : u = t := congrArg Subtype.val (Option.some.inj hu)
        rw [← hut]
        exact huO
    · intro htO
      exact ⟨t, htO, frechet1618_map_of_not_mem ht⟩

/-- Key step: if `x` lies in the closure of `A` in `Y`, then `x = f t` for some `t` lying in the
closure of `f⁻¹(A)` in `ℝ`. -/
theorem example1417_exists_preimage_closure (A : Set Example1417Space) (x : Example1417Space)
    (hx : x ∈ closure A) :
    ∃ t : ℝ, example1417Map t = x ∧ t ∈ closure (example1417Map ⁻¹' A) := by
  cases x with
  | none =>
    -- Book's argument: if no positive integer lies in the closure of `S = f⁻¹(A)`, then the
    -- complement `O` of that closure is an open set containing `ℕ₊` whose image is a
    -- neighbourhood of `y₀` missing `A`.
    by_contra hcon
    push Not at hcon
    have hO : IsOpen (closure (example1417Map ⁻¹' A))ᶜ := isClosed_closure.isOpen_compl
    have hOmem : ∀ t ∈ posIntegers, t ∈ (closure (example1417Map ⁻¹' A))ᶜ :=
      fun t ht => hcon t (frechet1618_map_of_mem ht)
    have hpre : example1417Map ⁻¹' (example1417Map '' (closure (example1417Map ⁻¹' A))ᶜ)
        = (closure (example1417Map ⁻¹' A))ᶜ := by
      apply example1417_preimage_image
      intro t ht
      exact ⟨fun _ => ⟨t, hOmem t ht, ht⟩, fun _ => hOmem t ht⟩
    have hVopen : IsOpen (example1417Map '' (closure (example1417Map ⁻¹' A))ᶜ) :=
      isOpen_coinduced.2 (by rw [hpre]; exact hO)
    have h1 : (1 : ℝ) ∈ posIntegers := ⟨1, Nat.one_pos, Nat.cast_one.symm⟩
    have hnone : (none : Example1417Space) ∈
        example1417Map '' (closure (example1417Map ⁻¹' A))ᶜ :=
      ⟨1, hOmem 1 h1, frechet1618_map_of_mem h1⟩
    obtain ⟨y, ⟨u, huO, rfl⟩, hyA⟩ := mem_closure_iff.1 hx _ hVopen hnone
    exact huO (subset_closure hyA)
  | some z =>
    obtain ⟨a, ha⟩ := z
    refine ⟨a, frechet1618_map_of_not_mem ha, ?_⟩
    rw [mem_closure_iff]
    intro U hU haU
    have hOopen : IsOpen (U ∩ (posIntegers)ᶜ) := hU.inter frechet1618_isClosed_posIntegers.isOpen_compl
    have hpre : example1417Map ⁻¹' (example1417Map '' (U ∩ (posIntegers)ᶜ))
        = U ∩ (posIntegers)ᶜ := by
      apply example1417_preimage_image
      intro t ht
      exact ⟨fun h => absurd ht h.2, fun h => by
        obtain ⟨u, huO, huN⟩ := h
        exact absurd huN huO.2⟩
    have hVopen : IsOpen (example1417Map '' (U ∩ (posIntegers)ᶜ)) :=
      isOpen_coinduced.2 (by rw [hpre]; exact hOopen)
    have haO : a ∈ U ∩ (posIntegers)ᶜ := ⟨haU, ha⟩
    obtain ⟨y, ⟨u, huO, rfl⟩, hyA⟩ :=
      mem_closure_iff.1 hx _ hVopen ⟨a, haO, frechet1618_map_of_not_mem ha⟩
    exact ⟨u, huO.1, hyA⟩

/-- Engelking 1.6.18. The space `Y` of Example 1.4.17 is a Fréchet space. -/
theorem isFrechetSpace_example1417Space : IsFrechetSpace Example1417Space := by
  refine isFrechetSpace_iff.2 ⟨fun A x hx => ?_⟩
  obtain ⟨t, hft, ht⟩ := example1417_exists_preimage_closure A x hx
  obtain ⟨p, hpS, hp⟩ := mem_closure_iff_seq_limit.1 ht
  have h := (continuous_example1417Map.tendsto t).comp hp
  rw [hft] at h
  exact ⟨fun n => example1417Map (p n), fun n => hpS n, h⟩

/-- Engelking 1.6.18. The space `Y` of Example 1.4.17 is not first-countable. -/
theorem not_firstCountable_example1417Space : ¬ FirstCountable Example1417Space :=
  fun h => not_lt.2 (h : character Example1417Space ≤ Cardinal.aleph0)
    aleph0_lt_character_example1417

end Engelking
