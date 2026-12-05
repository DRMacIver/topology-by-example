import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u v

/-- Auxiliary step for 3.10.22 (i)⇒(ii): on a Tychonoff space, a sequence of non-empty open sets that is locally
finite yields an unbounded-above continuous real function. Each set gets a bump function that grows with its index,
and the sum of the bumps is continuous because the family is locally finite. -/
private theorem exists_unbounded_of_seq {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    (B : ℕ → Set X) (hB : ∀ n, IsOpen (B n)) (hne : ∀ n, (B n).Nonempty)
    (hlf : LocallyFinite B) : ∃ g : X → ℝ, Continuous g ∧ ¬ BddAbove (range g) := by
  choose x hx using hne
  choose φ hφc hφx hφF using fun n => hX.2 (x n) (B n)ᶜ (hB n).isClosed_compl (by simpa using hx n)
  obtain ⟨G, hG⟩ : ∃ G : ℕ → X → ℝ, ∀ n y, G n y = ((n : ℝ) + 1) * (1 - ((φ n y : unitInterval) : ℝ)) :=
    ⟨_, fun _ _ => rfl⟩
  have hGc : ∀ n, Continuous (G n) := fun n => by
    have : G n = fun y => ((n : ℝ) + 1) * (1 - ((φ n y : unitInterval) : ℝ)) := funext (hG n)
    rw [this]
    exact continuous_const.mul (continuous_const.sub (continuous_subtype_val.comp (hφc n)))
  have hGnn : ∀ n y, 0 ≤ G n y := fun n y => by
    rw [hG]
    exact mul_nonneg (by positivity) (sub_nonneg.2 (φ n y).2.2)
  have hGz : ∀ n y, y ∉ B n → G n y = 0 := fun n y hy => by
    rw [hG, hφF n y hy]
    simp
  have hGx : ∀ n, G n (x n) = (n : ℝ) + 1 := fun n => by
    rw [hG, hφx n]
    simp
  have hsupp : LocallyFinite fun n => Function.support (G n) := by
    refine hlf.subset fun n => ?_
    intro y hy
    by_contra hB'
    exact Function.mem_support.1 hy (hGz n y hB')
  refine ⟨fun y => ∑ᶠ n, G n y, continuous_finsum hGc hsupp, ?_⟩
  rintro ⟨M, hM⟩
  obtain ⟨n, hn⟩ := exists_nat_gt M
  have hpf : (Function.support fun m => G m (x n)).Finite := by
    refine (hlf.point_finite (x n)).subset ?_
    intro m hm
    by_contra hB'
    exact Function.mem_support.1 hm (hGz m (x n) hB')
  have h1 : G n (x n) ≤ ∑ᶠ m, G m (x n) := single_le_finsum n hpf (fun m => hGnn m (x n))
  have h2 : ∑ᶠ m, G m (x n) ≤ M := hM ⟨x n, rfl⟩
  rw [hGx] at h1
  linarith

/-- Engelking 3.10.22. For a Tychonoff space `X` the following are equivalent: (i) `X` is pseudocompact;
(ii) every locally finite family of non-empty open subsets of `X` is finite; (iii) every locally finite open
cover of `X` by non-empty sets is finite; (iv) every locally finite open cover of `X` has a finite subcover.
Families are indexed (decision D1), so "finite" refers to the index set. Stated as a list of four propositions
in `List.TFAE` form. -/
theorem tfae_isPseudocompactSpace_locallyFinite {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X) :
    List.TFAE
      [ IsPseudocompactSpace X,
        ∀ (S : Type v) (A : S → Set X), (∀ s, IsOpen (A s)) → (∀ s, (A s).Nonempty) →
          LocallyFiniteFamily A → Finite S,
        ∀ (S : Type v) (A : S → Set X), IsOpenCover A → (∀ s, (A s).Nonempty) →
          LocallyFiniteFamily A → Finite S,
        ∀ (S : Type v) (A : S → Set X), IsOpenCover A → LocallyFiniteFamily A →
          ∃ T : Set S, T.Finite ∧ ⋃ s ∈ T, A s = univ ] := by
  tfae_have 1 → 2 := by
    intro hP S A hopen hne hlf
    obtain ⟨-, hbd⟩ := hP
    by_contra hfin
    have hinf : Infinite S := not_finite_iff_infinite.mp hfin
    obtain ⟨g, hgi⟩ : ∃ g : ℕ → S, Function.Injective g := ⟨_, (Infinite.natEmbedding S).injective⟩
    have hlf' : LocallyFinite fun n => A (g n) :=
      (locallyFiniteFamily_iff.mp hlf).comp_injective hgi
    obtain ⟨φ, hφc, hφb⟩ :=
      exists_unbounded_of_seq hX (fun n => A (g n)) (fun n => hopen (g n)) (fun n => hne (g n)) hlf'
    exact hφb (isBoundedFunction_iff.1 (hbd φ hφc)).1
  tfae_have 2 → 3 := by
    intro h S A hcov hne hlf
    exact h S A hcov.2 hne hlf
  tfae_have 3 → 4 := by
    intro h S A hcov hlf
    have hcov' : ⋃ s : {s // (A s).Nonempty}, A s.1 = univ := by
      apply eq_univ_of_forall
      intro x
      have hx : x ∈ ⋃ s, A s := by
        rw [hcov.1]
        exact mem_univ x
      obtain ⟨s, hs⟩ := mem_iUnion.1 hx
      exact mem_iUnion.2 ⟨⟨s, ⟨x, hs⟩⟩, hs⟩
    have hsub : LocallyFiniteFamily fun s : {s // (A s).Nonempty} => A s.1 := by
      intro x
      obtain ⟨U, hU, hfin⟩ := hlf x
      exact ⟨U, hU, (hfin.preimage Subtype.val_injective.injOn).subset fun s hs => hs⟩
    have hT := h {s // (A s).Nonempty} (fun s => A s.1) ⟨hcov', fun s => hcov.2 s.1⟩ (fun s => s.2) hsub
    refine ⟨{s | (A s).Nonempty}, Set.finite_coe_iff.mp hT, ?_⟩
    apply eq_univ_of_forall
    intro x
    have hx : x ∈ ⋃ s, A s := by
      rw [hcov.1]
      exact mem_univ x
    obtain ⟨s, hs⟩ := mem_iUnion.1 hx
    exact mem_iUnion₂.2 ⟨s, ⟨x, hs⟩, hs⟩
  tfae_have 4 → 1 := by
    intro h
    refine ⟨hX, fun f hf => ?_⟩
    have hopen : ∀ s : ULift.{v} ℤ, IsOpen (f ⁻¹' Set.Ioo ((s.down : ℝ) - 1) ((s.down : ℝ) + 1)) :=
      fun s => isOpen_Ioo.preimage hf
    have hcov : ⋃ s : ULift.{v} ℤ, f ⁻¹' Set.Ioo ((s.down : ℝ) - 1) ((s.down : ℝ) + 1) = univ := by
      apply eq_univ_of_forall
      intro x
      refine mem_iUnion.2 ⟨ULift.up ⌊f x⌋, ?_⟩
      show ((⌊f x⌋ : ℤ) : ℝ) - 1 < f x ∧ f x < ((⌊f x⌋ : ℤ) : ℝ) + 1
      exact ⟨by linarith [Int.floor_le (f x)], Int.lt_floor_add_one (f x)⟩
    have hlf : LocallyFiniteFamily fun s : ULift.{v} ℤ => f ⁻¹' Set.Ioo ((s.down : ℝ) - 1) ((s.down : ℝ) + 1) := by
      intro x
      refine ⟨f ⁻¹' Set.Ioo (f x - 1) (f x + 1), ⟨isOpen_Ioo.preimage hf, ?_⟩, ?_⟩
      · show f x ∈ Set.Ioo (f x - 1) (f x + 1)
        exact ⟨by linarith, by linarith⟩
      · refine ((Set.finite_Icc (⌊f x⌋ - 2) (⌊f x⌋ + 2)).image ULift.up).subset ?_
        rintro s ⟨y, ⟨a1, a2⟩, ⟨b1, b2⟩⟩
        have hk1 : ((s.down : ℤ) : ℝ) < ((⌊f x⌋ + 3 : ℤ) : ℝ) := by
          push_cast
          linarith [Int.lt_floor_add_one (f x)]
        have hk2 : ((⌊f x⌋ - 2 : ℤ) : ℝ) < ((s.down : ℤ) : ℝ) := by
          push_cast
          linarith [Int.floor_le (f x)]
        have hk1' := Int.cast_lt.1 hk1
        have hk2' := Int.cast_lt.1 hk2
        exact ⟨s.down, Set.mem_Icc.2 ⟨by omega, by omega⟩, rfl⟩
    obtain ⟨T, hTfin, hTcov⟩ :=
      h (ULift.{v} ℤ) (fun s : ULift.{v} ℤ => f ⁻¹' Set.Ioo ((s.down : ℝ) - 1) ((s.down : ℝ) + 1))
        ⟨hcov, hopen⟩ hlf
    obtain ⟨M, hM⟩ := (hTfin.image fun s : ULift.{v} ℤ => |((s.down : ℤ) : ℝ)|).bddAbove
    have key : ∀ x, |f x| ≤ M + 1 := by
      intro x
      have hx : x ∈ ⋃ s ∈ T, f ⁻¹' Set.Ioo ((s.down : ℝ) - 1) ((s.down : ℝ) + 1) := by
        rw [hTcov]
        exact mem_univ x
      obtain ⟨s, hs, hxs⟩ := mem_iUnion₂.1 hx
      obtain ⟨b1, b2⟩ := hxs
      have hM' : |((s.down : ℤ) : ℝ)| ≤ M := hM ⟨s, hs, rfl⟩
      have hs' := abs_le.1 hM'
      rw [abs_le]
      constructor <;> linarith [hs'.1, hs'.2]
    refine isBoundedFunction_iff.2 ⟨⟨M + 1, ?_⟩, ⟨-(M + 1), ?_⟩⟩
    · rintro _ ⟨x, rfl⟩
      exact (le_abs_self _).trans (key x)
    · rintro _ ⟨x, rfl⟩
      exact (neg_le_neg (key x)).trans (neg_abs_le _)
  tfae_finish

end Engelking
