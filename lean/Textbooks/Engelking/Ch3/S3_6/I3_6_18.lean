import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_6.I3_6_4
open Set Topology
namespace Engelking

/-! Helpers (all private). The idea: an almost disjoint family of `𝔠` infinite subsets of `ℕ` (indexed by
branches `ℕ → Bool`, using the codes of initial segments), and the closures of these subsets in `βℕ`, which are
clopen by a Stone–Čech extension of their indicator functions. -/

/-- Helper: the indicator of `A ⊆ ℕ` as a `Bool`-valued function. -/
private noncomputable def chi (A : Set ℕ) : ℕ → Bool := fun n => by
  classical exact decide (n ∈ A)

private theorem chi_eq_true {A : Set ℕ} {n : ℕ} : chi A n = true ↔ n ∈ A := by
  classical
  simp [chi]

private theorem chi_eq_false {A : Set ℕ} {n : ℕ} (h : n ∉ A) : chi A n = false := by
  classical
  simp [chi, h]

/-- Helper: the Stone–Čech extension of the indicator of `A` to `βℕ`. -/
private noncomputable def extChi (A : Set ℕ) : StoneCech ℕ → Bool :=
  stoneCechExtend (continuous_of_discreteTopology : Continuous (chi A))

private theorem extChi_coe (A : Set ℕ) (n : ℕ) : extChi A (stoneCechUnit n) = chi A n :=
  stoneCechExtend_stoneCechUnit _ n

private theorem continuous_extChi (A : Set ℕ) : Continuous (extChi A) :=
  continuous_stoneCechExtend _

/-- Helper: in `βℕ`, the closure of `c(A)` is the preimage of `{true}` under the extension of `χ_A`. -/
private theorem closure_image_eq_preimage (A : Set ℕ) :
    closure (stoneCechUnit '' A) = extChi A ⁻¹' {true} := by
  apply Set.Subset.antisymm
  · apply closure_minimal
    · rintro _ ⟨n, hn, rfl⟩
      show extChi A (stoneCechUnit n) = true
      rw [extChi_coe]
      exact chi_eq_true.2 hn
    · exact isClosed_singleton.preimage (continuous_extChi A)
  · intro p hp
    have hp' : extChi A p = true := Set.mem_singleton_iff.1 hp
    rw [mem_closure_iff]
    intro o ho hpo
    have hO : IsOpen (o ∩ extChi A ⁻¹' {true}) :=
      ho.inter ((isOpen_discrete ({true} : Set Bool)).preimage (continuous_extChi A))
    obtain ⟨n, hn⟩ := denseRange_stoneCechUnit.exists_mem_open hO ⟨p, hpo, hp⟩
    have hnA : n ∈ A := by
      have h2 : extChi A (stoneCechUnit n) = true := Set.mem_singleton_iff.1 hn.2
      rw [extChi_coe] at h2
      exact chi_eq_true.1 h2
    exact ⟨stoneCechUnit n, hn.1, n, hnA, rfl⟩

/-- Helper: closures of disjoint subsets of `ℕ` are disjoint in `βℕ`. -/
private theorem disjoint_closure_image_of_disjoint {A B : Set ℕ} (h : Disjoint A B) :
    Disjoint (closure (stoneCechUnit '' A)) (closure (stoneCechUnit '' B)) := by
  have hB : closure (stoneCechUnit '' B) ⊆ extChi A ⁻¹' {false} := by
    apply closure_minimal
    · rintro _ ⟨n, hn, rfl⟩
      show extChi A (stoneCechUnit n) = false
      rw [extChi_coe]
      exact chi_eq_false (Set.disjoint_right.1 h hn)
    · exact isClosed_singleton.preimage (continuous_extChi A)
  refine Set.disjoint_left.2 fun p hpA hpB => ?_
  have h1 : extChi A p = true := by
    rw [closure_image_eq_preimage A] at hpA
    exact Set.mem_singleton_iff.1 hpA
  have h2 : extChi A p = false := Set.mem_singleton_iff.1 (hB hpB)
  exact absurd (h1.symm.trans h2) (by decide)

/-- Helper: a branch `b : ℕ → Bool` gives the list of its first `n` values. -/
private def prefixList (b : ℕ → Bool) (n : ℕ) : List Bool :=
  List.ofFn (fun i : Fin n => b i)

/-- Helper: the set of natural numbers coding the initial segments of the branch `b`. -/
private def codeSet (b : ℕ → Bool) : Set ℕ :=
  Encodable.encode '' Set.range (prefixList b)

private theorem codeSet_infinite (b : ℕ → Bool) : (codeSet b).Infinite := by
  have hinj : Function.Injective (prefixList b) := fun n m h => by
    have hl := congrArg List.length h
    simpa [prefixList] using hl
  exact (Set.infinite_range_of_injective hinj).image Encodable.encode_injective.injOn

/-- Helper: two distinct branches give almost disjoint codes, i.e. finitely many common elements. -/
private theorem codeSet_inter_finite {b b' : ℕ → Bool} (hne : b ≠ b') :
    (codeSet b ∩ codeSet b').Finite := by
  obtain ⟨k, hk⟩ : ∃ k, b k ≠ b' k := by
    by_contra h
    exact hne (funext fun k => by_contra fun hk => h ⟨k, hk⟩)
  refine (((Set.finite_Iic k).image (prefixList b)).image Encodable.encode).subset ?_
  rintro x ⟨⟨l, ⟨n, rfl⟩, hxn⟩, ⟨l', ⟨m, rfl⟩, hxm⟩⟩
  have hEq : prefixList b n = prefixList b' m := Encodable.encode_injective (hxn.trans hxm.symm)
  have hnm : n = m := by
    have hl := congrArg List.length hEq
    simpa [prefixList] using hl
  subst hnm
  have hnk : n ≤ k := by
    by_contra h
    have h' : k < n := by omega
    have hf := congrFun (List.ofFn_inj.1 hEq) ⟨k, h'⟩
    exact hk (by simpa using hf)
  exact ⟨prefixList b n, ⟨n, Set.mem_Iic.2 hnk, rfl⟩, hxn⟩

/-- Helper: an infinite subset of `ℕ` has a closure in `βℕ` not contained in `ℕ`. -/
private theorem not_subset_range_of_infinite {A : Set ℕ} (hA : A.Infinite)
    (hemb : IsEmbedding (stoneCechUnit : ℕ → StoneCech ℕ)) :
    ¬ closure (stoneCechUnit '' A) ⊆ Set.range (stoneCechUnit : ℕ → StoneCech ℕ) := by
  intro h
  set C : Set ℕ := stoneCechUnit ⁻¹' closure (stoneCechUnit '' A) with hC
  have himg : stoneCechUnit '' C = closure (stoneCechUnit '' A) :=
    Set.image_preimage_eq_of_subset h
  have hcpt : IsCompact (stoneCechUnit '' C) := by
    rw [himg]
    exact isClosed_closure.isCompact
  have hCc : IsCompact C := hemb.isCompact_iff.2 hcpt
  have hfin : C.Finite := hCc.finite_of_discrete
  exact hA (hfin.subset fun a ha => subset_closure (Set.mem_image_of_mem _ ha))

/-- Helper: for `A, B ⊆ ℕ` with finite intersection, the closures of `c(A)` and `c(B)` in `βℕ` meet only in `c(ℕ)`. -/
private theorem closure_inter_subset_range {A B : Set ℕ} (hfin : (A ∩ B).Finite) :
    closure (stoneCechUnit '' A) ∩ closure (stoneCechUnit '' B) ⊆
      Set.range (stoneCechUnit : ℕ → StoneCech ℕ) := by
  have hsub : B ⊆ (A ∩ B) ∪ (B \ A) := fun n hn => by
    by_cases h : n ∈ A
    · exact Or.inl ⟨h, hn⟩
    · exact Or.inr ⟨hn, h⟩
  have hcl : closure (stoneCechUnit '' B) ⊆
      stoneCechUnit '' (A ∩ B) ∪ closure (stoneCechUnit '' (B \ A)) := by
    have h1 : stoneCechUnit '' B ⊆ stoneCechUnit '' (A ∩ B) ∪ stoneCechUnit '' (B \ A) := by
      rw [← Set.image_union]
      exact Set.image_mono hsub
    refine (closure_mono h1).trans ?_
    rw [closure_union, (hfin.image stoneCechUnit).isClosed.closure_eq]
  rintro p ⟨hpA, hpB⟩
  rcases hcl hpB with hp | hp
  · obtain ⟨n, -, rfl⟩ := hp
    exact ⟨n, rfl⟩
  · exact (Set.disjoint_left.1 (disjoint_closure_image_of_disjoint disjoint_sdiff_self_right) hpA hp).elim

/-- Helper: the closure of `c(A)` is open in `βℕ`. -/
private theorem isOpen_closure_image_aux (A : Set ℕ) : IsOpen (closure (stoneCechUnit '' A)) := by
  rw [closure_image_eq_preimage A]
  exact (isOpen_discrete ({true} : Set Bool)).preimage (continuous_extChi A)

/-- Engelking 3.6.18. The remainder `βℕ ∖ ℕ` of the Čech–Stone compactification of the discrete space `ℕ`
(taken as a subspace of `βℕ`, with `hN` the Tychonoff hypothesis on `ℕ` as in the sibling items) contains
a family, indexed by a set of cardinality the continuum `𝔠`, of pairwise disjoint nonempty open subsets
of the remainder. -/
theorem betaN_remainder_exists_continuum_family_pairwise_disjoint_open (hN : IsTychonoff ℕ) :
    ∃ (S : Type) (U : S → Set ↥(betaCompactification ℕ hN).remainder),
      Cardinal.mk S = Cardinal.continuum ∧
      (∀ s, IsOpen (U s)) ∧
      (∀ s, (U s).Nonempty) ∧
      Pairwise (fun s t => Disjoint (U s) (U t)) := by
  have hemb : IsEmbedding (stoneCechUnit : ℕ → StoneCech ℕ) := (betaCompactification ℕ hN).isEmbedding
  refine ⟨ℕ → Bool, fun b => Subtype.val ⁻¹' closure (stoneCechUnit '' codeSet b), ?_, ?_, ?_, ?_⟩
  · rw [Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_nat]
    simp only [Cardinal.lift_id]
    rfl
  · intro b
    exact (isOpen_closure_image_aux (codeSet b)).preimage continuous_subtype_val
  · intro b
    obtain ⟨p, hp, hpn⟩ := Set.not_subset.1 (not_subset_range_of_infinite (codeSet_infinite b) hemb)
    exact ⟨⟨p, hpn⟩, hp⟩
  · intro b b' hne
    refine Set.disjoint_left.2 fun p hp hp' => p.2 ?_
    exact closure_inter_subset_range (codeSet_inter_finite hne) ⟨hp, hp'⟩

end Engelking
