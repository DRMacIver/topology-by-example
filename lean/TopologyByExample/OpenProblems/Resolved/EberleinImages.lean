/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.RetractionFibres
public import TopologyByExample.OpenProblems.Resolved.WeaklyEberlein

/-!
# Hausdorff continuous images of Eberlein compacta are Eberlein compact

Let `φ` be a continuous map of an Eberlein compact space `K` onto a Hausdorff space `L`. Then `L` is
Eberlein compact. This is a theorem of Y. Benyamini, M. E. Rudin and M. Wage (Continuous images of
weakly compact subsets of Banach spaces, Pacific J. Math. 70 (1977)). The proof uses chains of
retractions of `K` which map fibres of `φ` into fibres of `φ`, and builds a coloured family of
functions on `K` which are constant on the fibres of `φ`. It follows that Hausdorff continuous
images of weakly Eberlein compact spaces are weakly Eberlein compact, which answers Problem 8 of the
survey of V. V. Tkachuk in Questions and Answers in General Topology 35 (2017).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology Cardinal TopologyByExample.OpenProblems.QagtPartQ2

namespace TopologyByExample.OpenProblems.Resolved.Retractions

namespace System

variable {X Y : Type} [TopologicalSpace X] [CompactSpace X] [TopologicalSpace Y]

/-- A coloured family of functions which are constant on the fibres of `φ`, are determined by the
retraction for `A` and separate points of the closure of `A` in different fibres. -/
structure FibreFamily (𝒮 : System X) (φ : X → Y) (A : Set X) where
  /-- The index type. -/
  Γ : Type
  /-- The functions. -/
  f : Γ → X → ℝ
  continuous_f : ∀ γ, Continuous (f γ)
  abs_le : ∀ γ x, |f γ x| ≤ 1
  factor : ∀ γ x y, φ x = φ y → f γ x = f γ y
  f_ret : ∀ γ x, f γ (𝒮.ret A x) = f γ x
  separates : ∀ u ∈ closure A, ∀ v ∈ closure A, (∀ γ, f γ u = f γ v) → φ u = φ v
  finite : ∀ ε > 0, ∃ c : Γ → ℕ, ∀ x k, {γ | c γ = k ∧ ε ≤ |f γ x|}.Finite

variable {𝒮 : System X} {φ : X → Y} [T2Space Y] [NormalSpace Y] {A : Set X}

/-- The family for a countable set. -/
theorem FibreClosed.nonempty_family_of_countable (hA : 𝒮.FibreClosed φ A) (hφ : Continuous φ)
    (hc : A.Countable) : Nonempty (𝒮.FibreFamily φ A) := by
  let T' := {t | (𝒮.supp t : Set X) ⊆ A}
  have hTc : T'.Countable := by
    have h1 : T' ⊆ ⋃ P ∈ {P : Finset X | (P : Set X) ⊆ A}, {t | 𝒮.supp t ⊆ P} := fun t ht ↦
      mem_iUnion₂.2 ⟨𝒮.supp t, ht, Finset.Subset.refl _⟩
    refine Countable.mono h1 (Countable.biUnion ?_ fun P _ ↦ 𝒮.countable P)
    refine ((Set.countable_ofPred_finite_subset hc).preimage_of_injOn
      (f := fun E : Finset X ↦ (E : Set X)) Finset.coe_injective.injOn).mono fun E hE ↦ ?_
    exact ⟨E.finite_toSet, hE⟩
  have := hTc.to_subtype
  have : CompactSpace (closure A) := isCompact_iff_compactSpace.1 isClosed_closure.isCompact
  let e : closure A → (T' → ℝ) := fun y t ↦ 𝒮.fn t y
  have he : Continuous e := continuous_pi fun t ↦
    (𝒮.continuous_fn t).comp continuous_subtypeVal
  have hinj : Function.Injective e := fun y z h ↦ Subtype.ext
    (𝒮.separates A _ _ y.property z.property fun t ht ↦ congrFun h ⟨t, ht⟩)
  have : SecondCountableTopology (closure A) :=
    (he.isClosedEmbedding hinj).isEmbedding.secondCountableTopology
  have hφ' : Continuous fun x : closure A ↦ φ x := hφ.comp continuous_subtypeVal
  let U : C(Y, ℝ) → Set (closure A × closure A) := fun h ↦ {p | h (φ p.1) ≠ h (φ p.2)}
  have hU (h) : IsOpen (U h) := isOpen_ne_fun (h.continuous.comp (hφ'.comp continuous_fst))
    (h.continuous.comp (hφ'.comp continuous_snd))
  obtain ⟨N, hNc, hN⟩ := TopologicalSpace.isOpen_iUnion_countable U hU
  have := hNc.to_subtype
  obtain ⟨enc, henc⟩ := exists_injective_nat N
  refine ⟨{
    Γ := N
    f := fun h x ↦ squash (h.val (φ (𝒮.ret A x)))
    continuous_f := fun h ↦ continuous_squash.comp
      (h.val.continuous.comp (hφ.comp (continuous_ret hA.closed)))
    abs_le := fun h x ↦ abs_squash_le_one _
    factor := fun h x y hxy ↦ by rw [hA.map_ret hφ hxy]
    f_ret := fun h x ↦ by rw [ret_ret_of_subset hA.closed hA.closed Subset.rfl]
    separates := fun u hu v hv huv ↦ ?_
    finite := fun ε _ ↦ ⟨enc, fun x k ↦ Set.Subsingleton.finite fun a ha b hb ↦
      henc (ha.1.trans hb.1.symm)⟩ }⟩
  by_contra hne
  obtain ⟨h, h0, h1, -⟩ := exists_continuous_zero_one_of_isClosed
    (isClosed_singleton (x := φ u)) (isClosed_singleton (x := φ v)) (by simpa using hne)
  have h2 : ((⟨u, hu⟩, ⟨v, hv⟩) : closure A × closure A) ∈ ⋃ h, U h :=
    mem_iUnion.2 ⟨h, by simp [U, h0 rfl, h1 rfl]⟩
  rw [← hN] at h2
  obtain ⟨h', hh', h3⟩ := mem_iUnion₂.1 h2
  refine h3 (squash_injective ?_)
  have h4 := huv ⟨h', hh'⟩
  rwa [ret_of_mem hA.closed hu, ret_of_mem hA.closed hv] at h4

omit [NormalSpace Y] in
/-- The family for the union of a chain. -/
theorem Chain.nonempty_fibreFamily (C : 𝒮.Chain A) (hA : 𝒮.Closed A) (hφ : Continuous φ)
    (hL : ∀ β, 𝒮.FibreClosed φ (C.L β)) (F₀ : 𝒮.FibreFamily φ C.Z)
    (F : ∀ β, 𝒮.FibreFamily φ (C.R β))
    (H : ∀ ε > 0, ∃ d : (Σ β, (F β).Γ) → ℕ, ∀ x k,
      {β | ∃ γ, d ⟨β, γ⟩ = k ∧ ε ≤ |C.diff β ((F β).f γ) x|}.Finite) :
    Nonempty (𝒮.FibreFamily φ A) := by
  refine ⟨{
    Γ := F₀.Γ ⊕ (Σ β, (F β).Γ)
    f := Sum.elim F₀.f fun s ↦ C.diff s.1 ((F s.1).f s.2)
    continuous_f := ?_
    abs_le := ?_
    factor := ?_
    f_ret := ?_
    separates := ?_
    finite := ?_ }⟩
  · rintro (γ | ⟨β, γ⟩)
    · exact F₀.continuous_f γ
    · exact (((F β).continuous_f γ).sub
        (((F β).continuous_f γ).comp (continuous_ret (C.closed_L β)))).div_const 2
  · rintro (γ | ⟨β, γ⟩) x
    · exact F₀.abs_le γ x
    · have h1 := _root_.abs_le.1 ((F β).abs_le γ x)
      have h2 := _root_.abs_le.1 ((F β).abs_le γ (𝒮.ret (C.L β) x))
      change |((F β).f γ x - (F β).f γ (𝒮.ret (C.L β) x)) / 2| ≤ 1
      rw [_root_.abs_le]
      constructor <;> linarith
  · rintro (γ | ⟨β, γ⟩) x y hxy
    · exact F₀.factor γ x y hxy
    · change ((F β).f γ x - (F β).f γ (𝒮.ret (C.L β) x)) / 2 =
        ((F β).f γ y - (F β).f γ (𝒮.ret (C.L β) y)) / 2
      rw [(F β).factor γ x y hxy, (F β).factor γ _ _ ((hL β).map_ret hφ hxy)]
  · rintro (γ | ⟨β, γ⟩) x
    · change F₀.f γ (𝒮.ret A x) = F₀.f γ x
      rw [← F₀.f_ret γ (𝒮.ret A x), ret_ret_of_subset C.closed_Z hA C.Z_subset, F₀.f_ret]
    · change ((F β).f γ (𝒮.ret A x) - (F β).f γ (𝒮.ret (C.L β) (𝒮.ret A x))) / 2 =
        ((F β).f γ x - (F β).f γ (𝒮.ret (C.L β) x)) / 2
      rw [ret_ret_of_subset (C.closed_L β) hA (C.L_subset β), ← (F β).f_ret γ (𝒮.ret A x),
        ret_ret_of_subset (C.closed_R β) hA (C.R_subset β), (F β).f_ret]
  · intro u hu v hv h
    have h0 : φ (𝒮.ret C.Z u) = φ (𝒮.ret C.Z v) := by
      refine F₀.separates _ (ret_mem C.closed_Z u) _ (ret_mem C.closed_Z v) fun γ ↦ ?_
      rw [F₀.f_ret, F₀.f_ret]
      exact h (Sum.inl γ)
    have hR (β : C.I) : φ (𝒮.ret (C.R β) u) = φ (𝒮.ret (C.R β) v) := by
      induction β using WellFoundedLT.induction with
      | ind β ih =>
        have hLβ : φ (𝒮.ret (C.L β) u) = φ (𝒮.ret (C.L β) v) := by
          refine map_ret_eq_of_directed (C.closed_L β) hφ fun P hP ↦ ?_
          rcases C.subset_L β P hP with h1 | ⟨α, hα, h1⟩
          · exact ⟨_, C.closed_Z, h1, C.Z_subset_L β, h0⟩
          · exact ⟨_, C.closed_R α, h1, C.R_subset_L hα, ih α hα⟩
        refine (F β).separates _ (ret_mem (C.closed_R β) u) _ (ret_mem (C.closed_R β) v)
          fun γ ↦ ?_
        rw [(F β).f_ret, (F β).f_ret]
        have h1 : ((F β).f γ u - (F β).f γ (𝒮.ret (C.L β) u)) / 2 =
          ((F β).f γ v - (F β).f γ (𝒮.ret (C.L β) v)) / 2 := h (Sum.inr ⟨β, γ⟩)
        rw [(F β).factor γ _ _ hLβ] at h1
        linarith
    have h1 : φ (𝒮.ret A u) = φ (𝒮.ret A v) := by
      refine map_ret_eq_of_directed hA hφ fun P hP ↦ ?_
      rcases C.subset_A P hP with h1 | ⟨α, h1⟩
      · exact ⟨_, C.closed_Z, h1, C.Z_subset, h0⟩
      · exact ⟨_, C.closed_R α, h1, C.R_subset α, hR α⟩
    rwa [ret_of_mem hA hu, ret_of_mem hA hv] at h1
  · intro ε hε
    obtain ⟨d, hd⟩ := H ε hε
    obtain ⟨c₀, hc₀⟩ := F₀.finite ε hε
    choose c hc using fun β ↦ (F β).finite ε hε
    refine ⟨Sum.elim (fun γ ↦ Nat.pair 0 (c₀ γ))
      fun s ↦ Nat.pair 1 (Nat.pair (c s.1 s.2) (d s)), fun x k ↦ ?_⟩
    have h1 : (Sum.inl '' {γ | c₀ γ = (Nat.unpair k).2 ∧ ε ≤ |F₀.f γ x|} ∪ Sum.inr ''
        ⋃ β ∈ {β | ∃ γ, d ⟨β, γ⟩ = (Nat.unpair (Nat.unpair k).2).2 ∧
          ε ≤ |C.diff β ((F β).f γ) x|},
        (Sigma.mk β) '' ({γ | c β γ = (Nat.unpair (Nat.unpair k).2).1 ∧ ε ≤ |(F β).f γ x|} ∪
          {γ | c β γ = (Nat.unpair (Nat.unpair k).2).1 ∧
            ε ≤ |(F β).f γ (𝒮.ret (C.L β) x)|}) :
        Set (F₀.Γ ⊕ (Σ β, (F β).Γ))).Finite :=
      ((hc₀ x _).image _).union (((hd x _).biUnion fun β _ ↦
        ((hc β x _).union (hc β _ _)).image _).image _)
    refine h1.subset ?_
    rintro (γ | ⟨β, γ⟩) ⟨rfl, h⟩
    · exact Or.inl ⟨γ, ⟨by simp, h⟩, rfl⟩
    · right
      refine ⟨⟨β, γ⟩, mem_iUnion₂.2 ⟨β, ⟨γ, by simp, h⟩, γ, ?_, rfl⟩, rfl⟩
      by_cases hx : ε ≤ |(F β).f γ x|
      · exact Or.inl ⟨by simp, hx⟩
      · refine Or.inr ⟨by simp, ?_⟩
        by_contra hy
        have h2 : ε ≤ |((F β).f γ x - (F β).f γ (𝒮.ret (C.L β) x)) / 2| := h
        have h3 := abs_lt.1 (not_le.1 hx)
        have h4 := abs_lt.1 (not_le.1 hy)
        refine absurd h2 (not_le.2 (abs_lt.2 ⟨?_, ?_⟩)) <;> linarith

/-- Families for all closed sets, if the points of `X` are separated by a `c₀`-family. -/
theorem nonempty_fibreFamily (hφ : Continuous φ) (G : C0Family X)
    (hG : ∀ x y, (∀ γ, G.f γ x = G.f γ y) → x = y) :
    ∀ A, 𝒮.FibreClosed φ A → Nonempty (𝒮.FibreFamily φ A) := by
  suffices h : ∀ κ : Cardinal.{0}, ∀ A : Set X, #A = κ → 𝒮.FibreClosed φ A →
      Nonempty (𝒮.FibreFamily φ A) from fun A ↦ h _ A rfl
  intro κ
  induction κ using WellFoundedLT.induction with
  | ind κ ih =>
    rintro A rfl hA
    by_cases hu : ℵ₀ < #A
    swap
    · exact hA.nonempty_family_of_countable hφ (le_aleph0_iff_set_countable.1 (not_lt.1 hu))
    obtain ⟨C, hZ, hL, hR⟩ := hA.exists_chain hu
    obtain ⟨F₀⟩ := hZ.nonempty_family_of_countable hφ C.countable_Z
    have F' (β : C.I) : Nonempty (𝒮.FibreFamily φ (C.R β)) := ih _ (C.mk_R_lt β) _ rfl (hR β)
    let F (β : C.I) := (F' β).some
    refine C.nonempty_fibreFamily hA.closed hφ hL F₀ F fun ε hε ↦ ?_
    let g : (Σ β, (F β).Γ) → X → ℝ := fun s ↦ C.diff s.1 ((F s.1).f s.2)
    have hgR (s x) : g s (𝒮.ret (C.R s.1) x) = g s x := by
      simp only [g, Chain.diff]
      rw [(F s.1).f_ret, ret_ret_of_subset (C.closed_L _) (C.closed_R _) (C.L_subset_R _)]
    have hgL (s x) : g s (𝒮.ret (C.L s.1) x) = 0 := by
      simp only [g, Chain.diff]
      rw [ret_ret_of_subset (C.closed_L _) (C.closed_L _) Subset.rfl, sub_self, zero_div]
    have hgc (s) : Continuous (g s) :=
      (((F s.1).continuous_f s.2).sub (((F s.1).continuous_f s.2).comp
        (continuous_ret (C.closed_L _)))).div_const 2
    have hsep (β u) (hne : 𝒮.ret (C.L β) u ≠ u) : ∃ γ, G.f γ (𝒮.ret (C.L β) u) ≠ G.f γ u := by
      by_contra hcon
      push Not at hcon
      exact hne (hG _ _ hcon)
    have hex (s) : ∃ m k : ℕ, ∃ H : Fin k → G.Δ, ∀ β ≤ s.1, ∀ u, ε ≤ |g s u| →
        ∃ r, 1 / ((m : ℝ) + 1) < |G.f (H r) u - G.f (H r) (𝒮.ret (C.L β) u)| := by
      obtain ⟨m, H, hH⟩ := C.exists_finite_separators G.continuous_f hsep (hgc s) (hgL s) hε
      refine ⟨m, H.card, fun r ↦ (H.equivFin.symm r).val, fun β hβ u hu ↦ ?_⟩
      obtain ⟨γ, hγ, h1⟩ := hH β hβ u hu
      exact ⟨H.equivFin ⟨γ, hγ⟩, by simpa using h1⟩
    choose m k hmk using hex
    refine ⟨fun s ↦ Nat.pair (m s) (k s), fun x N ↦ ?_⟩
    let Γ' := {s // m s = (Nat.unpair N).1 ∧ k s = (Nat.unpair N).2}
    have hΓ (s : Γ') : ∃ H : Fin (Nat.unpair N).2 → G.Δ, ∀ β ≤ s.val.1, ∀ u, ε ≤ |g s.val u| →
        ∃ r, 1 / (((Nat.unpair N).1 : ℝ) + 1) <
          |G.f (H r) u - G.f (H r) (𝒮.ret (C.L β) u)| := by
      have h1 := hmk s.val
      rw [s.property.1, s.property.2] at h1
      exact h1
    choose H hH using hΓ
    refine (C.finite_steps_of_separators G.continuous_f G.finite (a := fun s : Γ' ↦ s.val.1)
      (g := fun s ↦ g s.val) (fun s ↦ hgR s.val) hH x).subset ?_
    rintro β ⟨γ, rfl, h1⟩
    exact ⟨⟨⟨β, γ⟩, by simp⟩, h1, rfl⟩

end System

/-- A Hausdorff continuous image of an Eberlein compact space is Eberlein compact. -/
theorem eberleinCompactSpace_of_surjective {K L : Type} [TopologicalSpace K] [TopologicalSpace L]
    [T2Space L] {φ : K → L} (h : EberleinCompactSpace K) (hφ : Continuous φ)
    (hs : Function.Surjective φ) : EberleinCompactSpace L := by
  obtain ⟨h1, h2, Γ, e, he, hfin⟩ := h.out
  have : CompactSpace L := hs.compactSpace hφ
  obtain ⟨K₀⟩ := nonempty_corsonCoordinates (CorsonGluing.corsonCompactSpace_of_splits
    (splitsC0_of_isWeaklySplittable (isWeaklyEberleinCompact_of_eberlein h).2.2).splits)
  let G : C0Family K := {
    Δ := Γ
    f := fun γ x ↦ e x γ
    continuous_f := fun γ ↦ (continuous_apply γ).comp he.continuous
    finite := hfin }
  obtain ⟨Φ⟩ := System.nonempty_fibreFamily (𝒮 := K₀.system) hφ G
    (fun x y hxy ↦ he.injective (funext hxy)) univ fun P _ ↦ subset_univ _
  have hq : IsQuotientMap φ := hφ.isClosedMap.isQuotientMap hφ hs
  choose σ hσ using hs
  have hfac (γ : Φ.Γ) (x : K) : Φ.f γ (σ (φ x)) = Φ.f γ x := Φ.factor γ _ _ (hσ (φ x))
  refine eberleinCompactSpace_of_family (f := fun γ l ↦ Φ.f γ (σ l)) (fun γ ↦ ?_)
    (fun γ l ↦ Φ.abs_le γ _) (fun l l' hl ↦ ?_) fun ε hε ↦ ?_
  · rw [hq.continuous_iff]
    exact (Φ.continuous_f γ).congr fun x ↦ (hfac γ x).symm
  · rw [← hσ l, ← hσ l']
    exact Φ.separates _ (by simp) _ (by simp) hl
  · obtain ⟨c, hc⟩ := Φ.finite ε hε
    exact ⟨c, fun l k ↦ hc (σ l) k⟩

/-- A Hausdorff continuous image of a weakly Eberlein compact space is weakly Eberlein compact. -/
theorem op3798 : TkachukContinuousImageWeaklyEberlein := fun K _ _ _ _ hK _ hf hs ↦
  isWeaklyEberleinCompact_of_eberlein (eberleinCompactSpace_of_surjective (op0792 K hK) hf hs)

end TopologyByExample.OpenProblems.Resolved.Retractions

end
