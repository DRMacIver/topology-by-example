import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_2.I3_2_20
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.2.21 (Stone-Weierstrass). Let `X` be a compact space and `P ⊂ ℝ^X` a ring of
continuous real-valued functions on `X` that contains all constant functions, separates points, and
is closed in `ℝ^X` with the topology of uniform convergence. Then `P` is the whole ring of
continuous real-valued functions on `X`. -/
theorem eq_continuous_of_isRingOfFunctions_const_separates_isClosed {X : Type u} [TopologicalSpace X]
    (hX : IsCompactSpace X) {P : Set (X → ℝ)} (hP : IsRingOfFunctions P)
    (hconst : ∀ c : ℝ, (fun _ : X => c) ∈ P) (hsep : Set.SeparatesPoints P)
    (hclosed : IsClosed[uniformTopologyFun X] P) :
    P = {f : X → ℝ | Continuous f} := by
  have : CompactSpace X := hX.2
  -- `P` is closed under uniform limits of sequences from `P`.
  have hcl : ∀ (fi : ℕ → X → ℝ) (h : X → ℝ), (∀ i, fi i ∈ P) → IsUniformLimit fi h → h ∈ P := by
    intro fi h hfi hlim
    have hmem : h ∈ uniformClosureFun P := ⟨fi, hfi, hlim⟩
    rw [isClosed_uniformTopologyFun_iff.1 hclosed] at hmem
    exact hmem
  -- Continuous functions on a compact space are bounded.
  have hbdd : ∀ φ ∈ P, IsBoundedFunction φ := by
    intro φ hφ
    have hc : Continuous φ := hP.continuous hφ
    have hK : IsCompact (φ '' univ) := isCompact_univ.image hc
    rw [Set.image_univ] at hK
    exact isBoundedFunction_iff.2 ⟨hK.bddAbove, hK.bddBelow⟩
  -- Pointwise lattice operations stay in `P`.
  have hmeet : ∀ u ∈ P, ∀ v ∈ P, u ⊓ v ∈ P := by
    intro u hu v hv
    have h := min_mem_of_isRingOfFunctions_bounded_const_closed hP hbdd hconst hcl hu hv
    exact h
  have hjoin : ∀ u ∈ P, ∀ v ∈ P, u ⊔ v ∈ P := by
    intro u hu v hv
    have h := max_mem_of_isRingOfFunctions_bounded_const_closed hP hbdd hconst hcl hu hv
    exact h
  ext f
  show f ∈ P ↔ Continuous f
  constructor
  · intro hfP
    exact hP.continuous hfP
  intro hfc
  -- For `a, b` there is `k ∈ P` with `k a = f a` and `k b = f b`.
  have hpair : ∀ a b : X, ∃ k ∈ P, k a = f a ∧ k b = f b := by
    intro a b
    by_cases hab : a = b
    · subst hab
      exact ⟨fun _ => f a, hconst (f a), rfl, rfl⟩
    · obtain ⟨h, hhP, hne⟩ := hsep hab
      have hd : h b - h a ≠ 0 := sub_ne_zero.2 (Ne.symm hne)
      refine ⟨fun x => (f b - f a) * ((h b - h a)⁻¹ * (h x - h a)) + f a, ?_, ?_, ?_⟩
      · exact hP.add_mem (hP.mul_mem (hconst _) (hP.mul_mem (hconst _) (hP.sub_mem hhP (hconst _))))
          (hconst _)
      · simp
      · show (f b - f a) * ((h b - h a)⁻¹ * (h b - h a)) + f a = f b
        rw [inv_mul_cancel₀ hd]
        ring
  choose K hKP hKa hKb using hpair
  -- Approximation with error `ε`.
  have hkey : ∀ ε : ℝ, 0 < ε → ∃ g ∈ P, ∀ x, |f x - g x| < ε := by
    intro ε hε
    rcases isEmpty_or_nonempty X with hXe | hXne
    · exact ⟨fun _ => 0, hconst 0, fun x => isEmptyElim x⟩
    -- Step one: for each `b`, a function `g_b ∈ P` below `f + ε` everywhere and above `f - ε`
    -- on a neighbourhood `V` of `b`.
    have hb : ∀ b : X, ∃ g ∈ P, ∃ V : Set X, IsOpen V ∧ b ∈ V ∧ (∀ x, g x < f x + ε) ∧
        ∀ x ∈ V, f x - ε < g x := by
      intro b
      have hUmem : ∀ a ∈ (univ : Set X), {x | K a b x < f x + ε} ∈ 𝓝 a := fun a _ =>
        (isOpen_lt (hP.continuous (hKP a b)) (hfc.add continuous_const)).mem_nhds
          (by simp [hKa a b, hε])
      obtain ⟨T, -, hcover⟩ := isCompact_univ.elim_nhds_subcover _ hUmem
      obtain ⟨x0⟩ := hXne
      obtain ⟨a0, ha0, -⟩ := mem_iUnion₂.1 (hcover (mem_univ x0))
      have hTne : T.Nonempty := ⟨a0, ha0⟩
      obtain ⟨V, hVdef⟩ : ∃ V : Set X, V = ⋂ a ∈ T, {x | f x - ε < K a b x} := ⟨_, rfl⟩
      have hVopen : IsOpen V := by
        rw [hVdef]
        exact isOpen_biInter_finset fun a _ =>
          isOpen_lt (hfc.sub continuous_const) (hP.continuous (hKP a b))
      have hbV : b ∈ V := by
        rw [hVdef]
        simp only [mem_iInter, Set.mem_ofPred_eq]
        intro a _
        simp [hKb a b, hε]
      refine ⟨T.inf' hTne (fun a => K a b), ?_, V, hVopen, hbV, ?_, ?_⟩
      · exact Finset.inf'_mem P hmeet T hTne (fun a => K a b) (fun a _ => hKP a b)
      · intro x
        obtain ⟨a, ha, hlt⟩ := mem_iUnion₂.1 (hcover (mem_univ x))
        have hle : (T.inf' hTne (fun a => K a b)) x ≤ K a b x := by
          rw [Finset.inf'_apply]
          exact Finset.inf'_le (fun a => K a b x) ha
        exact lt_of_le_of_lt hle hlt
      · intro x hx
        rw [hVdef] at hx
        simp only [mem_iInter, Set.mem_ofPred_eq] at hx
        rw [Finset.inf'_apply, Finset.lt_inf'_iff]
        intro a ha
        exact hx a ha
    -- Step two: a finite subcover of the open cover `{V b}` gives the approximating function,
    -- as the pointwise maximum of finitely many `g_b`.
    choose G hGP V hVopen hbV hGup hGlow using hb
    obtain ⟨S, -, hScover⟩ :=
      isCompact_univ.elim_nhds_subcover V (fun b _ => (hVopen b).mem_nhds (hbV b))
    obtain ⟨x0⟩ := hXne
    obtain ⟨b0, hb0, -⟩ := mem_iUnion₂.1 (hScover (mem_univ x0))
    have hSne : S.Nonempty := ⟨b0, hb0⟩
    refine ⟨S.sup' hSne G, Finset.sup'_mem P hjoin S hSne G (fun b _ => hGP b), ?_⟩
    intro x
    obtain ⟨b, hb', hxb⟩ := mem_iUnion₂.1 (hScover (mem_univ x))
    have h1 : f x - ε < (S.sup' hSne G) x := by
      rw [Finset.sup'_apply]
      exact lt_of_lt_of_le (hGlow b x hxb) (Finset.le_sup' (fun b => G b x) hb')
    have h2 : (S.sup' hSne G) x < f x + ε := by
      rw [Finset.sup'_apply, Finset.sup'_lt_iff hSne]
      intro b' _
      exact hGup b' x
    rw [abs_sub_lt_iff]
    constructor <;> linarith
  have hmem : f ∈ uniformClosureFun P := mem_uniformClosureFun_iff.2 hkey
  rw [isClosed_uniformTopologyFun_iff.1 hclosed] at hmem
  exact hmem

end Engelking
