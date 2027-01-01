/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.Precaliber.Diagonal
import TopologyByExample.Forcing.Combinatorics.DeltaSystem

/-!
# Small ccc posets are `σ`-centred in models without ccc complexes

Let `M` be a transitive model without ccc complexes. Then every ccc poset of
`M` of size at most `ℵ₁` is a union of countably many centred sets (`exists_centred_cover`). For
the universe this is Corollary 2.7 of S. Todorčević and B. Veličković, *Martin's axiom and
partitions*, Compositio Math. 63 (1987), 391–408, credited there to D. H. Fremlin. The proof
follows their Theorem 2.5, with one enumeration of each countable ordinal in place of the
functions used there.

A condition `p` gets a label for each member `β` above its number: the place of the number of
`p` in the enumeration of `β`, together with an initial segment of the real `r β`. A finite set
`F` of countable ordinals is good if conditions with the same label, given by members of `F`,
have a common lower bound. The lengths of the segments used are the values of the enumeration
of `β` at smaller members of `F`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.CccPrecaliber

open Forcing Forcing.TransitiveModel Forcing.FilterMiller

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Finitely many properties of members of an uncountable family can be made to have common
lower bounds for any two members. -/
theorem exists_thin (hM : ¬ ExistsCccComplexIn M) (poset : ForcingPoset M) (hccc : HasCCC M poset)
    {𝒜 : ZFSet.{u}} (h𝒜 : 𝒜 ∈ M) (h𝒜u : ¬ IsCountableIn M 𝒜) {ι : Type}
    {V : ι → ZFSet.{u} → ZFSet.{u} → Prop}
    (hV : ∀ t, Definable2 M (V t)) (L : Finset ι)
    (hb : ∀ t ∈ L, ∀ F ∈ 𝒜, ∃ u ∈ poset.P, ∀ p ∈ poset.P, V t F p → poset.Le u p) :
    ∃ ℬ ∈ M, ℬ ⊆ 𝒜 ∧ ¬ IsCountableIn M ℬ ∧ ∀ t ∈ L, ∀ F ∈ ℬ, ∀ G ∈ ℬ, ∃ u ∈ poset.P,
      ∀ p ∈ poset.P, V t F p ∨ V t G p → poset.Le u p := by
  classical
  have hPM := poset.P_mem
  have hleM := poset.le_mem
  induction L using Finset.induction_on with
  | empty => exact ⟨𝒜, h𝒜, fun _ h ↦ h, h𝒜u, by simp⟩
  | insert t L _ ih =>
    obtain ⟨ℬ, hℬ, hℬ𝒜, hℬu, h⟩ := ih fun t ht ↦ hb t (Finset.mem_insert_of_mem ht)
    let B (F u : ZFSet.{u}) : Prop := ∀ p ∈ poset.P, V t F p → ZFSet.pair u p ∈ poset.le
    obtain ⟨𝒞, h𝒞, h𝒞ℬ, h𝒞u, h'⟩ := exists_centred hM poset hccc hℬ hℬu
      (B := B) (by zfdef [hV t]) fun F hF ↦ hb t (Finset.mem_insert_self t L) F (hℬ𝒜 hF)
    refine ⟨𝒞, h𝒞, fun F hF ↦ hℬ𝒜 (h𝒞ℬ hF), h𝒞u, fun s hs F hF G hG ↦ ?_⟩
    rcases Finset.mem_insert.mp hs with rfl | hs
    · obtain ⟨T, hT, hTm⟩ := exists_finite_mem hℬ {F, G} fun x hx ↦ by
        rcases Finset.mem_insert.mp hx with rfl | hx
        · exact h𝒞ℬ hF
        · exact Finset.mem_singleton.mp hx ▸ h𝒞ℬ hG
      obtain ⟨u, hu, hub⟩ := h' T hT fun x hx ↦ by
        rcases Finset.mem_insert.mp ((hTm x).mp hx) with rfl | hx
        · exact hF
        · exact Finset.mem_singleton.mp hx ▸ hG
      obtain ⟨a, -, ha, hua⟩ := hub F ((hTm F).mpr (by simp))
      obtain ⟨b, -, hb', hub⟩ := hub G ((hTm G).mpr (by simp))
      exact ⟨u, hu, fun p hp h ↦ h.elim (fun h ↦ poset.le_trans hua (ha p hp h))
        fun h ↦ poset.le_trans hub (hb' p hp h)⟩
    · exact h s hs F (h𝒞ℬ hF) G (h𝒞ℬ hG)

/-- The countable chain condition of the complex of labels: an uncountable family of good finite
sets of countable ordinals has two different members with good union. Here `g β j p` says
that `p` has the place `j` for `β`. -/
private theorem exists_good_union (hM : ¬ ExistsCccComplexIn M) (poset : ForcingPoset M)
    (hccc : HasCCC M poset) {ev : ZFSet.{u} → ZFSet.{u} → ℕ} {r : ZFSet.{u} → Set ℕ}
    (hev : Definable3 M (fun n x y ↦ de ℕ n = ev x y)) (hr : Definable2 M (fun x n ↦ de ℕ n ∈ r x))
    (hevi : ∀ β ∈ aleph1In M, ∀ α ∈ β, ∀ α' ∈ β, ev β α = ev β α' → α = α')
    (hri : ∀ β ∈ aleph1In M, ∀ γ ∈ aleph1In M, r β = r γ → β = γ)
    {g : ZFSet.{u} → ℕ → ZFSet.{u} → Prop} (hg : ∀ β j p q, g β j p → g β j q → p = q)
    (hgQ : ∀ β j p, g β j p → p ∈ poset.P)
    (hLab : ∀ t : ℕ × Finset ℕ × ℕ, Definable2 M (fun F p ↦
      p ∈ labelled (· ∈ ·) ev r g {x | x ∈ F} t.1 t.2.1 t.2.2))
    {𝒜 : ZFSet.{u}} (h𝒜 : 𝒜 ∈ M) (h𝒜E : 𝒜 ⊆ finSubsetsIn M (aleph1In M))
    (h𝒜g : ∀ F ∈ 𝒜, LabelGood (· ∈ ·) ev r g {p | p ∈ poset.P} poset.Le {x | x ∈ F})
    (h𝒜u : ¬ IsCountableIn M 𝒜) : ∃ F ∈ 𝒜, ∃ G ∈ 𝒜, F ≠ G ∧
      LabelGood (· ∈ ·) ev r g {p | p ∈ poset.P} poset.Le {x | x ∈ F ∪ G} := by
  classical
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hO := isOrdinal_aleph1In (M := M)
  -- one bound for the values of the enumerations and for the separation of the reals
  let Bd (F : ZFSet.{u}) (N : ℕ) : Prop := (∀ β ∈ F, ∀ α ∈ F, α ∈ β → ev β α ≤ N) ∧
    ∀ β ∈ F, ∀ γ ∈ F, (∀ m, m < N → (m ∈ r β ↔ m ∈ r γ)) → β = γ
  have hBd : Definable2 M (fun F N ↦ Bd F (de ℕ N)) := by
    zfdef [mixed (Q := fun x n ↦ n ∈ r x) hr, natFun₂ hev]
  obtain ⟨N, h𝒜₁, h𝒜₁u⟩ := exists_uncountable_piece h𝒜 h𝒜u hBd (by
    intro F hF
    have hFf := finite_of_mem_finSubsetsIn h1 (h𝒜E hF)
    have hF₁ := ((mem_finSubsetsIn h1).mp (h𝒜E hF)).2.1
    obtain ⟨k, hk⟩ := exists_separated (R := r) (fset F) fun β hβ γ hγ he ↦
      hri β (hF₁ ((mem_fset hFf).mp hβ)) γ (hF₁ ((mem_fset hFf).mp hγ)) he
    refine ⟨max k ((fset F ×ˢ fset F).sup fun x ↦ ev x.1 x.2), fun β hβ α hα _ ↦ ?_,
      fun β hβ γ hγ he ↦ ?_⟩
    · exact le_max_of_le_right (Finset.le_sup (f := fun x : ZFSet.{u} × ZFSet.{u} ↦ ev x.1 x.2)
        (b := (β, α)) (Finset.mem_product.mpr ⟨(mem_fset hFf).mpr hβ, (mem_fset hFf).mpr hα⟩))
    · by_contra hne
      obtain ⟨m, hm, h⟩ := hk β ((mem_fset hFf).mpr hβ) γ ((mem_fset hFf).mpr hγ) hne
      exact h (he m (hm.trans_le (le_max_left _ _))))
  obtain ⟨𝒜₂, h𝒜₂, h𝒜₂₁, h𝒜₂u, ρ, hρ, hroot⟩ := delta_system_lemma h𝒜₁ h𝒜₁u fun F hF ↦
    ((mem_finSubsetsIn h1).mp (h𝒜E (ZFSet.mem_sep.mp hF).1)).2.2
  have h𝒜₂𝒜 : 𝒜₂ ⊆ 𝒜 := fun F hF ↦ (ZFSet.mem_sep.mp (h𝒜₂₁ hF)).1
  have h𝒜₂E : 𝒜₂ ⊆ finSubsetsIn M (aleph1In M) := fun F hF ↦ h𝒜E (h𝒜₂𝒜 hF)
  let L : Finset (ℕ × Finset ℕ × ℕ) := ((Finset.range (N + 1)) ×ˢ
    ((Finset.range (N + 1)).powerset ×ˢ Finset.range (N + 1))).filter fun t ↦ t.2.2 ≤ t.1
  obtain ⟨𝒟, h𝒟, h𝒟₂, h𝒟u, hthin⟩ := exists_thin hM poset hccc h𝒜₂ h𝒜₂u
    (V := fun t F p ↦ p ∈ labelled (· ∈ ·) ev r g {x | x ∈ F} t.1 t.2.1 t.2.2) hLab L
    fun t ht F hF ↦ by
      obtain ⟨v, hv, hb⟩ := h𝒜g F (h𝒜₂𝒜 hF) t.1 t.2.1 t.2.2 (Finset.mem_filter.mp ht).2
      exact ⟨v, hv, fun p _ hp ↦ hb p hp⟩
  have h𝒟₁ {F x : ZFSet.{u}} (hF : F ∈ 𝒟) (hx : x ∈ F) : x ∈ aleph1In M :=
    ((mem_finSubsetsIn h1).mp (h𝒜₂E (h𝒟₂ hF))).2.1 hx
  have h𝒟N {F : ZFSet.{u}} (hF : F ∈ 𝒟) : Bd F N := (ZFSet.mem_sep.mp (h𝒜₂₁ (h𝒟₂ hF))).2
  -- infinitely many members bounded in `ω₁`, and one member above them
  obtain ⟨𝒟₀, h𝒟₀, h𝒟₀𝒟, h𝒟₀c, h𝒟₀i⟩ := exists_countable_infinite h𝒟 h𝒟u
  obtain ⟨δ, hδ, hδb⟩ := exists_bound_of_isCountableIn_aleph1 (sUnion_mem h𝒟₀)
    (fun x hx ↦ by
      obtain ⟨F, hF, hx⟩ := ZFSet.mem_sUnion.mp hx
      exact h𝒟₁ (h𝒟₀𝒟 hF) hx)
    (isCountableIn_sUnion_of_isCountableIn h𝒟₀ h𝒟₀c fun F hF ↦ by
      obtain ⟨h2, -, h3⟩ := (mem_finSubsetsIn h1).mp (h𝒜₂E (h𝒟₂ (h𝒟₀𝒟 hF)))
      exact isCountableIn_of_isFiniteIn h2 h3)
  have hδM := trans h1 hδ
  obtain ⟨G, hG, hG₀, hGδ⟩ : ∃ G ∈ 𝒟, G ∉ 𝒟₀ ∧ ∀ β ∈ G, β ∈ δ → β ∈ ρ := by
    by_contra! hno
    let W := ZFSet.sep (fun G ↦ ∃ β ∈ δ, β ∈ G ∧ β ∉ ρ) 𝒟
    have hW : W ∈ M := sep_mem_of_definable (by zfdef) h𝒟
    have hWc : IsCountableIn M W := by
      refine isCountableIn_of_injective (R := fun β G ↦ β ∈ G ∧ β ∉ ρ) hW hδM
        (isCountableIn_of_mem_aleph1In hδ) (by zfdef)
        (fun G hG ↦ (ZFSet.mem_sep.mp hG).2) fun β _ F hF G hG h2 h3 ↦ ?_
      by_contra hne
      refine h2.2 ?_
      rw [← hroot F (h𝒟₂ (ZFSet.mem_sep.mp hF).1) G (h𝒟₂ (ZFSet.mem_sep.mp hG).1) hne]
      exact ZFSet.mem_inter.mpr ⟨h2.1, h3.1⟩
    refine h𝒟u (isCountableIn_of_subset h𝒟 (union_mem h𝒟₀ hW) (fun G hG ↦ ?_)
      (isCountableIn_union h𝒟₀ hW h𝒟₀c hWc))
    by_cases h0 : G ∈ 𝒟₀
    · exact ZFSet.mem_union.mpr (.inl h0)
    · obtain ⟨β, hβ, hβδ, hβρ⟩ := hno G hG h0
      exact ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr ⟨hG, β, hβδ, hβ, hβρ⟩))
  -- the members in bad position with respect to `G`
  have hbad : {F | F ∈ 𝒟₀ ∧ ∃ β ∈ G, ∃ α ∈ F, α ∉ ρ ∧ α ∈ β ∧ ev β α ≤ N}.Finite := by
    have hGf := finite_of_mem_finSubsetsIn h1 (h𝒜₂E (h𝒟₂ hG))
    refine (hGf.biUnion (t := fun β ↦
      {F | F ∈ 𝒟₀ ∧ ∃ α ∈ F, α ∉ ρ ∧ α ∈ β ∧ ev β α ≤ N}) fun β hβ ↦ ?_).subset ?_
    · refine finite_of_relation (Set.finite_le_nat N)
        (fun n F ↦ F ∈ 𝒟₀ ∧ ∃ α ∈ F, α ∉ ρ ∧ α ∈ β ∧ ev β α = n) ?_ ?_
      · rintro n - F F' ⟨hF, α, hα, hαρ, hαβ, hn⟩ ⟨hF', α', hα', -, hαβ', hn'⟩
        obtain rfl := hevi β (h𝒟₁ hG hβ) α hαβ α' hαβ' (hn.trans hn'.symm)
        by_contra hne
        refine hαρ ?_
        rw [← hroot F (h𝒟₂ (h𝒟₀𝒟 hF)) F' (h𝒟₂ (h𝒟₀𝒟 hF')) hne]
        exact ZFSet.mem_inter.mpr ⟨hα, hα'⟩
      · rintro F ⟨hF, α, hα, hαρ, hαβ, hn⟩
        exact ⟨_, hn, hF, α, hα, hαρ, hαβ, rfl⟩
    · rintro F ⟨hF, β, hβ, h⟩
      exact Set.mem_biUnion hβ ⟨hF, h⟩
  obtain ⟨F, hF₀, hFb⟩ := (h𝒟₀i.sdiff hbad).nonempty
  have hF : F ∈ 𝒟 := h𝒟₀𝒟 hF₀
  have hne : F ≠ G := fun he ↦ hG₀ (he ▸ hF₀)
  have hρFG := hroot F (h𝒟₂ hF) G (h𝒟₂ hG) hne
  refine ⟨F, h𝒜₂𝒜 (h𝒟₂ hF), G, h𝒜₂𝒜 (h𝒟₂ hG), hne, ?_⟩
  have hset : {x | x ∈ F ∪ G} = ({x | x ∈ F} ∪ {x | x ∈ G} : Set ZFSet.{u}) :=
    Set.ext fun x ↦ ZFSet.mem_union
  rw [hset]
  refine LabelGood.union (N := N) hg hgQ ⟨_, poset.one_mem_P⟩ poset.le_refl
    (fun α hα β hβ h ↦ (h𝒟N hF).1 β hβ α hα h) (fun α hα β hβ h ↦ (h𝒟N hG).1 β hβ α hα h)
    (h𝒟N hG).2 ?_ ?_
  · intro α hα β hβ hαβ
    by_cases h2 : α ∈ F ∧ β ∈ F
    · exact .inl h2
    by_cases h3 : α ∈ G ∧ β ∈ G
    · exact .inr (.inl h3)
    refine .inr (.inr ?_)
    rcases hα with hα | hα
    · have hβG : β ∈ G := hβ.resolve_left fun h ↦ h2 ⟨hα, h⟩
      refine ⟨hβG, ?_⟩
      by_contra! hle
      refine hFb ⟨hF₀, β, hβG, α, hα, fun hαρ ↦ ?_, hαβ, hle⟩
      rw [← hρFG] at hαρ
      exact h3 ⟨(ZFSet.mem_inter.mp hαρ).2, hβG⟩
    · have hβF : β ∈ F := hβ.resolve_right fun h ↦ h3 ⟨hα, h⟩
      have hβδ : β ∈ δ := hδb β (ZFSet.mem_sUnion.mpr ⟨F, hF₀, hβF⟩)
      have hαρ := hGδ α hα ((hO.mem hδ).isTransitive _ hβδ hαβ)
      rw [← hρFG] at hαρ
      exact (h2 ⟨(ZFSet.mem_inter.mp hαρ).1, hβF⟩).elim
  · intro n hn s j hj hs
    obtain ⟨v, hv, hb⟩ := hthin (n, s, j) (Finset.mem_filter.mpr ⟨Finset.mem_product.mpr
      ⟨Finset.mem_range.mpr (by omega), Finset.mem_product.mpr
        ⟨Finset.mem_powerset.mpr fun m hm ↦ Finset.mem_range.mpr (by
          have := hs m hm
          omega), Finset.mem_range.mpr (Nat.lt_succ_of_le (hj.trans hn))⟩⟩, hj⟩) F hF G hG
    exact ⟨v, hv, fun p hp ↦ hb p (hp.elim (fun h ↦ (hgQ _ _ _ h.choose_spec.2.2.2))
      fun h ↦ (hgQ _ _ _ h.choose_spec.2.2.2)) hp⟩

/-- In a transitive model without ccc complexes a ccc poset of size at most `ℵ₁`
is covered by countably many centred sets closed under weaker conditions. -/
theorem exists_centred_cover (hM : ¬ ExistsCccComplexIn M) (poset : ForcingPoset M)
    (hccc : HasCCC M poset) (hPi : HasInjectionIn M poset.P (aleph1In M)) :
    ∃ C : ZFSet.{u} → ℕ → Prop, Definable2 M (fun p k ↦ C p (de ℕ k)) ∧
      (∀ p k, C p k → p ∈ poset.P) ∧ (∀ p ∈ poset.P, ∃ k, C p k) ∧
      (∀ p q k, C p k → poset.Le p q → C q k) ∧
      ∀ k, ∀ T : Finset ZFSet.{u}, (∀ p ∈ T, C p k) → ∃ u ∈ poset.P, ∀ p ∈ T, poset.Le u p := by
  classical
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hO := isOrdinal_aleph1In (M := M)
  have hPM := poset.P_mem
  have hleM := poset.le_mem
  obtain ⟨ev, r, hev, hr, hevi, hri⟩ := exists_coordinates (M := M)
  obtain ⟨h, hh, hhf, hhi⟩ := hPi
  have hhfn := isFunction_of_isFunc hhf
  let g (β : ZFSet.{u}) (j : ℕ) (p : ZFSet.{u}) : Prop :=
    p ∈ poset.P ∧ ∃ ξ ∈ β, ZFSet.pair p ξ ∈ h ∧ ev β ξ = j
  let Lab (F : ZFSet.{u}) (n : ℕ) (s : Finset ℕ) (j : ℕ) (p : ZFSet.{u}) : Prop :=
    ∃ β ∈ F, β ∈ aleph1In M ∧ (∃ α ∈ F, α ∈ β ∧ ev β α = n) ∧ (∀ m, m ∈ s ↔ m < n ∧ m ∈ r β) ∧
      g β j p
  let Good (F : ZFSet.{u}) : Prop := ∀ n, ∀ s : Finset ℕ, ∀ j, j ≤ n → ∃ v ∈ poset.P,
    ∀ p ∈ poset.P, Lab F n s j p → ZFSet.pair v p ∈ poset.le
  let g' (β : ZFSet.{u}) (j : ℕ) (p : ZFSet.{u}) : Prop := β ∈ aleph1In M ∧ g β j p
  let Q : Set ZFSet.{u} := {p | p ∈ poset.P}
  have hLab (t : ℕ × Finset ℕ × ℕ) : Definable2 M (fun F p ↦ Lab F t.1 t.2.1 t.2.2 p) := by
    zfdef [mixed (Q := fun x n ↦ n ∈ r x) hr, natFun₂ hev]
  have hGood : Definable1 M Good := by
    zfdef [mixed (Q := fun x n ↦ n ∈ r x) hr, natFun₂ hev]
  have lab_iff {F p : ZFSet.{u}} {n j : ℕ} {s : Finset ℕ} :
      Lab F n s j p ↔ p ∈ labelled (· ∈ ·) ev r g' {x | x ∈ F} n s j := by
    constructor
    · rintro ⟨β, hβ, hβ₁, h2, h3, h4⟩
      exact ⟨β, hβ, h2, h3, hβ₁, h4⟩
    · rintro ⟨β, hβ, h2, h3, hβ₁, h4⟩
      exact ⟨β, hβ, hβ₁, h2, h3, h4⟩
  have good_iff {F : ZFSet.{u}} : Good F ↔ LabelGood (· ∈ ·) ev r g' Q poset.Le {x | x ∈ F} :=
    forall_congr' fun n ↦ forall_congr' fun s ↦ forall_congr' fun j ↦ imp_congr_right fun _ ↦
      exists_congr fun v ↦ and_congr_right fun _ ↦
        ⟨fun h p hp ↦ h p (by obtain ⟨_, _, _, _, _, h, _⟩ := hp; exact h) (lab_iff.mpr hp),
          fun h p _ hp ↦ h p (lab_iff.mp hp)⟩
  have hg : ∀ β j p q, g' β j p → g' β j q → p = q := by
    rintro β j p q ⟨hβ, hp, ξ, hξ, hpξ, he⟩ ⟨-, hq, η, hη, hqη, he'⟩
    obtain rfl := hevi β hβ ξ hξ η hη (he.trans he'.symm)
    exact hhi _ hp _ hq _ (ZFSet.pair_mem_prod.mp (hhf.1 hpξ)).2 hpξ hqη
  have hgQ : ∀ β j p, g' β j p → p ∈ Q := fun β j p h ↦ h.2.1
  have hQ : Q.Nonempty := ⟨_, poset.one_mem_P⟩
  have hFin := finSubsetsIn_mem h1
  obtain ⟨X, hX, hX₁, hXu, hXg⟩ := exists_homogeneous hM h1 not_isCountableIn_aleph1In hGood
    (fun F hF G hG hFG h ↦ good_iff.mpr ((good_iff.mp h).mono fun x hx ↦ hFG hx))
    (fun x hx ↦ by
      rw [good_iff]
      have h := labelGood_singleton (lt := (· ∈ ·)) (e := ev) (r := r) (g := g') (le := poset.Le)
        hQ (fun x ↦ ZFSet.mem_irrefl x) x
      have hs : {y | y ∈ ({x} : ZFSet.{u})} = {x} := Set.ext fun y ↦ ZFSet.mem_singleton
      rwa [hs])
    (by
      intro 𝒜 h𝒜 h𝒜E h𝒜g h𝒜u
      obtain ⟨F, hF, G, hG, hne, h⟩ := exists_good_union hM poset hccc hev hr hevi hri hg hgQ
        (fun t ↦ (hLab t).of_iff fun _ _ ↦ lab_iff) h𝒜 h𝒜E 
        (fun F hF ↦ good_iff.mp (h𝒜g F hF)) h𝒜u
      exact ⟨F, hF, G, hG, hne, good_iff.mpr h⟩)
  -- the cover
  let C₀ (p : ZFSet.{u}) (k : ℕ) : Prop := ∃ n, ∃ s : Finset ℕ, ∃ j,
    k = Nat.pair n (Nat.pair (code s) j) ∧ j ≤ n ∧ Lab X n s j p
  have hC₀ : Definable2 M (fun p k ↦ C₀ p (de ℕ k)) := by
    zfdef [mixed (Q := fun x n ↦ n ∈ r x) hr, natFun₂ hev]
  refine ⟨fun p k ↦ p ∈ poset.P ∧ ∃ q ∈ poset.P, C₀ q k ∧ ZFSet.pair q p ∈ poset.le, ?_,
    fun p k h ↦ h.1, fun p hp ↦ ?_, ?_, ?_⟩
  · zfdef [mixed (Q := C₀) hC₀]
  · obtain ⟨X₀, hX₀, hX₀X, hX₀c, hX₀i⟩ := exists_countable_infinite hX hXu
    have hξ := apply_mem_codomain hhf hp
    have hpξ := pair_apply_mem hhfn ((dom_eq_of_isFunc hhf).symm ▸ hp)
    obtain ⟨β, hβ, hβb⟩ := exists_mem_above hX hXu hX₁ (insert_mem (trans h1 hξ) hX₀)
      (fun z hz ↦ (ZFSet.mem_insert_iff.mp hz).elim (fun h ↦ h ▸ hξ) fun h ↦ hX₁ (hX₀X h))
      (isCountableIn_insert (trans h1 hξ) hX₀ hX₀c)
    let j := ev β (apply h p)
    obtain ⟨α, hα, hαj⟩ : ∃ α ∈ X₀, j ≤ ev β α := by
      by_contra! hno
      refine hX₀i ((Set.finite_lt_nat j).of_injOn (f := ev β) (fun α hα ↦ hno α hα)
        fun α hα α' hα' he ↦ ?_)
      exact hevi β (hX₁ hβ) α (hβb α (ZFSet.mem_insert_iff.mpr (.inr hα))) α'
        (hβb α' (ZFSet.mem_insert_iff.mpr (.inr hα'))) he
    refine ⟨_, hp, p, hp, ⟨ev β α, (Finset.range (ev β α)).filter (· ∈ r β), j, rfl, hαj, β, hβ,
      hX₁ hβ, ⟨α, hX₀X hα, hβb α (ZFSet.mem_insert_iff.mpr (.inr hα)), rfl⟩, fun m ↦ ?_, hp, _,
      hβb _ (ZFSet.mem_insert_iff.mpr (.inl rfl)), hpξ, rfl⟩, poset.le_refl p hp⟩
    rw [Finset.mem_filter, Finset.mem_range]
  · rintro p q k ⟨hp, q', hq', h2, h3⟩ hpq
    exact ⟨hpq.mem_right, q', hq', h2, poset.le_trans h3 hpq⟩
  · intro k T hT
    by_cases hk : ∃ n, ∃ s : Finset ℕ, ∃ j, k = Nat.pair n (Nat.pair (code s) j) ∧ j ≤ n
    · obtain ⟨n, s, j, rfl, hj⟩ := hk
      choose q hq using fun p : T ↦ (hT p p.property).2
      obtain ⟨v, hv, hb⟩ := LabelGood.centred (X := {x | x ∈ X}) (lt := (· ∈ ·)) (e := ev) (r := r)
        (g := g') (Q := Q) (le := poset.Le) (fun F hF ↦ by
          obtain ⟨F', hF', hm⟩ := exists_finite_mem h1 F fun x hx ↦ hX₁ (hF hx)
          have h2 := good_iff.mp (hXg F' hF' fun x hx ↦ hF ((hm x).mp hx))
          convert h2 using 1
          exact Set.ext fun x ↦ (hm x).symm) hj (Finset.univ.image q) (s := s) (by
            intro x hx
            obtain ⟨p, -, rfl⟩ := Finset.mem_image.mp hx
            obtain ⟨n', s', j', he, -, h2⟩ := (hq p).2.1
            obtain ⟨rfl, he'⟩ := Nat.pair_eq_pair.mp he
            obtain ⟨hs, rfl⟩ := Nat.pair_eq_pair.mp he'
            have hs : s = s' := by rw [← fs_code s, hs, fs_code]
            exact hs ▸ lab_iff.mp h2)
      exact ⟨v, hv, fun p hp ↦ poset.le_trans (hb _ (Finset.mem_image_of_mem q
        (Finset.mem_univ ⟨p, hp⟩))) (hq ⟨p, hp⟩).2.2⟩
    · refine ⟨_, poset.one_mem_P, fun p hp ↦ ?_⟩
      obtain ⟨-, q, -, ⟨n, s, j, h2, h3, -⟩, -⟩ := hT p hp
      exact (hk ⟨n, s, j, h2, h3⟩).elim

end TopologyByExample.CccPrecaliber
