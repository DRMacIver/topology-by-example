/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Constructible.Axioms

/-!
# Fleissner's Diamond for Stationary Systems in Constructible Models (`V = L`)

This file formalizes the internal principle `DiamondStatIn M` (Fleissner's `♢` for stationary
systems at every regular uncountable cardinal `κ ∈ M`), its closed first-order sentence
`diamondStatSentence : ZFFormula`, and proves that every transitive model of `ZFC + V = L`
(`Satisfies M axL.{u}`) satisfies `DiamondStatIn M`:

1. **Internal definitions**:
   * `IsClubInAt κ C` and `IsStationaryInAt M κ S`: club and stationary subsets of an ordinal `κ`.
   * `IsRegularUncountableIn M κ`: regular uncountable cardinals inside `M`.
   * `IsStationarySystemIn M κ S`, `DiamondStatInAt M κ`, and `DiamondStatIn M`.
2. **Closed first-order sentence**:
   * `diamondStatSentence : ZFFormula`, `isSentence_diamondStatSentence`, and
     `satisfies_diamondStatSentence_iff`.
3. **Jensen–Fleissner condensation proof in `L`**:
   * Uniform first-order definition `IsLOrderLt` of the constructible well-order `<_L` across
     limit stages `lStage γ`.
   * Construction of the `<_L`-minimal guessing sequence `g` by transfinite recursion along `κ`.
   * Skolem-hull club `E ⊆ κ` and Gödel condensation collapse `H ≃ lStage β` showing that any
     `<_L`-least counterexample `(f₀, C₀)` is guessed at some `α ∈ apply S f₀ ∩ C₀ ∩ E`.
   * `diamondStatIn_of_satisfies_axL`, `satisfies_diamondStatSentence_of_satisfies_axL`, and
     `exists_ctm_diamondStat`.

## References

* W. G. Fleissner, *Normal Moore spaces in the constructible universe*, Proc. Amer. Math. Soc. 46
  (1974), 294–298.
* R. B. Jensen, *The fine structure of the constructible hierarchy*, Ann. Math. Logic 4 (1972),
  229–308.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! ## Section 1: Internal Definitions for Regular Cardinals and Stationary Systems -/

/-- `C` is a closed unbounded (club) subset of an ordinal `κ`. -/
def IsClubInAt (κ C : ZFSet.{u}) : Prop :=
  C ⊆ κ ∧
  (∀ α ∈ κ, ∃ β ∈ C, α ∈ β) ∧
  (∀ α ∈ κ, α ≠ ∅ → (∀ β ∈ α, ∃ γ ∈ C, β ∈ γ ∧ γ ∈ α) → α ∈ C)

/-- `S` is a stationary subset of `κ` inside `M`. -/
def IsStationaryInAt (M : Set ZFSet.{u}) (κ S : ZFSet.{u}) : Prop :=
  S ⊆ κ ∧ ∀ C ∈ M, IsClubInAt κ C → ∃ α ∈ S, α ∈ C

/-- `κ` is a regular uncountable cardinal inside `M`. -/
def IsRegularUncountableIn (M : Set ZFSet.{u}) (κ : ZFSet.{u}) : Prop :=
  IsCardinalIn M κ ∧
  ZFSet.omega.{u} ∈ κ ∧
  ∀ δ ∈ κ, ∀ f ∈ M, ZFSet.IsFunc δ κ f → ∃ β ∈ κ, ∀ ξ ∈ δ, apply f ξ ∈ β

/-- The set of all functions `a → b` inside `M`. -/
def funsIn (M : Set ZFSet.{u}) [TransitiveModel M] (a b : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun f => ZFSet.IsFunc a b f) (TransitiveModel.powersetIn M (ZFSet.prod a b))

theorem funsIn_mem {a b : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M) : funsIn M a b ∈ M := by
  have hD := (PureDelta0.isFunc 1 2 0).toDefinable1 (M := M) [a, b] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl <;> assumption)
  exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
    (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem ha hb))

theorem mem_funsIn {a b f : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M) :
    f ∈ funsIn M a b ↔ f ∈ M ∧ ZFSet.IsFunc a b f := by
  unfold funsIn
  rw [ZFSet.mem_sep, TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem ha hb)]
  exact ⟨fun ⟨⟨hfM, _⟩, hfF⟩ => ⟨hfM, hfF⟩, fun ⟨hfM, hfF⟩ => ⟨⟨hfM, hfF.1⟩, hfF⟩⟩

/-- `S` is a stationary system on `κ` inside `M`: a function `(κ → κ)^M → 𝒫^M(κ)` whose values
are stationary in `κ` and whose membership at stage `α ∈ κ` depends only on `f ↾ α`. -/
def IsStationarySystemIn (M : Set ZFSet.{u}) [TransitiveModel M] (κ S : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc (funsIn M κ κ) (TransitiveModel.powersetIn M κ) S ∧
  (∀ f ∈ funsIn M κ κ, IsStationaryInAt M κ (apply S f)) ∧
  (∀ f ∈ funsIn M κ κ, ∀ g ∈ funsIn M κ κ, ∀ α ∈ κ,
    (∀ β ∈ α, apply f β = apply g β) → (α ∈ apply S f ↔ α ∈ apply S g))

/-- Fleissner's diamond for stationary systems at a cardinal `κ ∈ M`. -/
def DiamondStatInAt (M : Set ZFSet.{u}) [TransitiveModel M] (κ : ZFSet.{u}) : Prop :=
  ∀ S ∈ M, IsStationarySystemIn M κ S →
    ∃ g ∈ M,
      ZFSet.IsFunc κ (TransitiveModel.powersetIn M (ZFSet.prod κ κ)) g ∧
      (∀ α ∈ κ, ZFSet.IsFunc α κ (apply g α)) ∧
      ∀ f ∈ funsIn M κ κ,
        IsStationaryInAt M κ (ZFSet.sep (fun α => α ∈ apply S f ∧ restrict f α = apply g α) κ)

/-- Fleissner's diamond for stationary systems at all regular uncountable cardinals inside `M`. -/
def DiamondStatIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ κ ∈ M, IsRegularUncountableIn M κ → DiamondStatInAt M κ

/-! ### Basic PureDelta0 Helpers and Club Intersections -/

private theorem pureDelta0_isClubInAt (k c : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => IsClubInAt (ρ k) (ρ c)) :=
  ((PureDelta0.subset c k).and
    ((PureDelta0.ball k (PureDelta0.bex (c + 1) (PureDelta0.mem 1 0))).and
     (PureDelta0.ball k (((PureDelta0.isEmpty 0).not).imp
       ((PureDelta0.ball 0 (PureDelta0.bex (c + 2)
         ((PureDelta0.mem 1 0).and (PureDelta0.mem 0 2)))).imp
        (PureDelta0.mem 0 (c + 1))))))).of_iff fun _ => by
    simp only [IsClubInAt, envCons_zero, envCons_succ]

private theorem pureDelta0_isInjection_ds (a b f : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => IsInjection (ρ a) (ρ b) (ρ f)) :=
  ((PureDelta0.isFunc a b f).and
    (PureDelta0.ball a (PureDelta0.ball (a + 1) (PureDelta0.ball (b + 2)
      (((PureDelta0.pair_mem 2 0 (f + 3)).and (PureDelta0.pair_mem 1 0 (f + 3))).imp
        (PureDelta0.eq 2 1)))))).of_iff fun _ => by
    simp only [IsInjection, envCons_zero, envCons_succ, and_imp]

/-- `IsFunc α α h` implies `IsFunc α κ h` whenever `α ⊆ κ`. -/
private theorem isFunc_codomain_mono {α κ h : ZFSet.{u}} (hsub : α ⊆ κ)
    (hf : ZFSet.IsFunc α α h) : ZFSet.IsFunc α κ h :=
  ⟨fun p hp => by
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hp)
    exact ZFSet.pair_mem_prod.mpr ⟨hx, hsub hy⟩, hf.2⟩

/-- `sUnion` of a subset of ordinals bounded below `κ` lies in `κ`. -/
private theorem sUnion_ran_mem_of_bound {κ δ f β : ZFSet.{u}}
    (hκOrd : ZFSet.IsOrdinal κ) (hβκ : β ∈ κ)
    (hf : ZFSet.IsFunc δ κ f) (hbd : ∀ ξ ∈ δ, apply f ξ ∈ β) :
    ZFSet.sUnion (ran f) ∈ κ := by
  have hSub : ZFSet.sUnion (ran f) ⊆ β := fun x hx => by
    obtain ⟨y, hyran, hxy⟩ := ZFSet.mem_sUnion.mp hx
    obtain ⟨ξ, hξy⟩ := mem_ran.mp hyran
    have hξδ : ξ ∈ δ := (ZFSet.pair_mem_prod.mp (hf.1 hξy)).1
    have hyEq : y = apply f ξ := (apply_eq_of_mem (isFunction_of_isFunc hf) hξy).symm
    exact (hκOrd.mem hβκ).isTransitive _ (hyEq ▸ hbd ξ hξδ) hxy
  have hOrd : ZFSet.IsOrdinal (ZFSet.sUnion (ran f)) :=
    isOrdinal_sUnion fun y hy => by
      obtain ⟨ξ, hξy⟩ := mem_ran.mp hy
      exact hκOrd.mem (ZFSet.pair_mem_prod.mp (hf.1 hξy)).2
  rcases ZFSet.IsOrdinal.mem_trichotomous hOrd (hκOrd.mem hβκ) with hlt | heq | hgt
  · exact hκOrd.isTransitive _ hβκ hlt
  · exact heq ▸ hβκ
  · exact (ZFSet.mem_irrefl β (hSub hgt)).elim

/-- For a regular uncountable cardinal `κ ∈ M`, the intersection of two clubs in `κ` is club in
`κ`. -/
theorem isClubInAt_inter {κ C₁ C₂ : ZFSet.{u}} (hκM : κ ∈ M) (hReg : IsRegularUncountableIn M κ)
    (hC₁M : C₁ ∈ M) (hC₂M : C₂ ∈ M) (hC₁ : IsClubInAt κ C₁) (hC₂ : IsClubInAt κ C₂) :
    C₁ ∩ C₂ ∈ M ∧ IsClubInAt κ (C₁ ∩ C₂) := by
  have hκOrd : ZFSet.IsOrdinal κ := hReg.1.1
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hIntM : C₁ ∩ C₂ ∈ M := TransitiveModel.inter_mem hC₁M hC₂M
  refine ⟨hIntM, fun x hx => hC₁.1 (ZFSet.mem_inter.mp hx).1, fun α₀ hα₀ => ?_,
    fun α hα hne hUnb => ZFSet.mem_inter.mpr
      ⟨hC₁.2.2 α hα hne fun β hβ => let ⟨γ, hγ, h1, h2⟩ := hUnb β hβ
         ⟨γ, (ZFSet.mem_inter.mp hγ).1, h1, h2⟩,
       hC₂.2.2 α hα hne fun β hβ => let ⟨γ, hγ, h1, h2⟩ := hUnb β hβ
         ⟨γ, (ZFSet.mem_inter.mp hγ).2, h1, h2⟩⟩⟩
  -- `0=x, 1=n, 2=r, 3=C₁, 4=C₂, 5=α₀`
  have hStepRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (ρ 1 = ∅ ∧ ρ 0 ∈ ρ 5) ∨
      (∃ m ∈ ρ 1, ρ 1 = insert m m ∧ ∃ β ∈ ran (ρ 2), ZFSet.pair m β ∈ ρ 2 ∧
        ∃ δ ∈ ρ 3, β ∈ δ ∧ (∀ δ' ∈ ρ 3, β ∈ δ' → δ' ∉ δ) ∧
        ∃ γ ∈ ρ 4, δ ∈ γ ∧ (∀ γ' ∈ ρ 4, δ ∈ γ' → γ' ∉ γ) ∧ ρ 0 ∈ γ)) :=
    ((PureDelta0.isEmpty 1).and (PureDelta0.mem 0 5)).or
      (PureDelta0.bex 1 ((PureDelta0.isSucc 0 2).and
        (PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 1 0 4).and
          (PureDelta0.bex 5 ((PureDelta0.mem 1 0).and
            ((PureDelta0.ball 6 ((PureDelta0.mem 2 0).imp (PureDelta0.mem 0 1).not)).and
              (PureDelta0.bex 7 ((PureDelta0.mem 1 0).and
                ((PureDelta0.ball 8 ((PureDelta0.mem 2 0).imp (PureDelta0.mem 0 1).not)).and
                  (PureDelta0.mem 4 0)))))))))))
  let l := [C₁, C₂, α₀]
  have hl : ∀ z ∈ l, z ∈ M := fun z hz => by
    simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl <;> [exact hC₁M; exact hC₂M; exact TransitiveModel.trans hκM hα₀]
  obtain ⟨hGM, hGDef⟩ := sep_wfRec_mem_and_def hStepRaw hκM l hl
  let G (n r : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.sep (fun x =>
      (n = ∅ ∧ x ∈ α₀) ∨
      (∃ m ∈ n, n = insert m m ∧ ∃ β ∈ ran r, ZFSet.pair m β ∈ r ∧
        ∃ δ ∈ C₁, β ∈ δ ∧ (∀ δ' ∈ C₁, β ∈ δ' → δ' ∉ δ) ∧
        ∃ γ ∈ C₂, δ ∈ γ ∧ (∀ γ' ∈ C₂, δ ∈ γ' → γ' ∉ γ) ∧ x ∈ γ)) κ
  let seq := wfRecGraph G ZFSet.omega.{u}
  have hSeqM : seq ∈ M := wfRecGraph_mem hGM hGDef hW
  have hG0 : wfRec G (zfNat.{u} 0) = α₀ := by
    rw [wfRec_eq]; ext x; simp only [G, zfNat, ZFSet.mem_sep]
    exact ⟨fun ⟨_, h⟩ => h.elim (fun h1 => h1.2) (fun ⟨_, hm, _⟩ => (ZFSet.notMem_empty _ hm).elim),
      fun hx => ⟨hκOrd.isTransitive _ hα₀ hx, Or.inl ⟨trivial, hx⟩⟩⟩
  have hStep : ∀ k : ℕ, wfRec G (zfNat.{u} k) ∈ κ →
      ∃ δ ∈ C₁, wfRec G (zfNat.{u} k) ∈ δ ∧ δ ∈ wfRec G (zfNat.{u} (k + 1)) ∧
        wfRec G (zfNat.{u} (k + 1)) ∈ C₂ := by
    intro k hk
    obtain ⟨δ₀, hδ₀, hlt0⟩ := hC₁.2.1 _ hk
    let δ := ZFSet.mem_wf.min { δ | δ ∈ C₁ ∧ wfRec G (zfNat.{u} k) ∈ δ } ⟨δ₀, hδ₀, hlt0⟩
    obtain ⟨hδC₁, hltδ⟩ := ZFSet.mem_wf.min_mem
      { δ | δ ∈ C₁ ∧ wfRec G (zfNat.{u} k) ∈ δ } ⟨δ₀, hδ₀, hlt0⟩
    have hδMin : ∀ δ' ∈ C₁, wfRec G (zfNat.{u} k) ∈ δ' → δ' ∉ δ := fun δ' h1 h2 hlt =>
      ZFSet.mem_wf.not_lt_min { δ | δ ∈ C₁ ∧ wfRec G (zfNat.{u} k) ∈ δ } ⟨h1, h2⟩ hlt
    obtain ⟨γ₀, hγ₀, hlt1⟩ := hC₂.2.1 δ (hC₁.1 hδC₁)
    let γ := ZFSet.mem_wf.min { γ | γ ∈ C₂ ∧ δ ∈ γ } ⟨γ₀, hγ₀, hlt1⟩
    obtain ⟨hγC₂, hltγ⟩ := ZFSet.mem_wf.min_mem { γ | γ ∈ C₂ ∧ δ ∈ γ } ⟨γ₀, hγ₀, hlt1⟩
    have hγMin : ∀ γ' ∈ C₂, δ ∈ γ' → γ' ∉ γ := fun γ' h1 h2 hlt =>
      ZFSet.mem_wf.not_lt_min { γ | γ ∈ C₂ ∧ δ ∈ γ } ⟨h1, h2⟩ hlt
    have hEq : wfRec G (zfNat.{u} (k + 1)) = γ := by
      rw [wfRec_eq]; ext x; simp only [G, ZFSet.mem_sep]
      constructor
      · rintro ⟨_, ⟨h0, _⟩ | ⟨m, hmk, hsucc, β, _, hmβ, δ', hδ'C₁, hβδ', hδ'Min,
          γ', hγ'C₂, hδ'γ', hγ'Min, hxγ'⟩⟩
        · have h0' : insert (zfNat.{u} k) (zfNat.{u} k) = ∅ := h0
          exact (ZFSet.notMem_empty (zfNat.{u} k) (h0' ▸ ZFSet.mem_insert _ _)).elim
        · have hmEq : m = zfNat.{u} k := by
            have hmOrd := isOrdinal_omega.mem
              (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (k + 1)) hmk)
            have h1 : insert m m = insert (zfNat.{u} k) (zfNat.{u} k) := hsucc.symm
            rcases ZFSet.IsOrdinal.mem_trichotomous hmOrd (isOrdinal_zfNat k) with hlt | heq | hgt
            · have hkmem : zfNat.{u} k ∈ insert m m := h1 ▸ ZFSet.mem_insert _ _
              rcases ZFSet.mem_insert_iff.mp hkmem with rfl | hkm
              · exact (ZFSet.mem_irrefl _ hlt).elim
              · exact (ZFSet.mem_irrefl _ (hmOrd.isTransitive _ hkm hlt)).elim
            · exact heq
            · have hmmem : m ∈ insert (zfNat.{u} k) (zfNat.{u} k) := h1 ▸ ZFSet.mem_insert _ _
              rcases ZFSet.mem_insert_iff.mp hmmem with rfl | hmk'
              · exact (ZFSet.mem_irrefl _ hgt).elim
              · exact (ZFSet.mem_irrefl _ ((isOrdinal_zfNat k).isTransitive _ hmk' hgt)).elim
          subst hmEq
          obtain ⟨_, _, hp⟩ := mem_wfRecGraph.mp hmβ; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          have hδEq : δ' = δ := by
            rcases ZFSet.IsOrdinal.mem_trichotomous (hκOrd.mem (hC₁.1 hδ'C₁))
                (hκOrd.mem (hC₁.1 hδC₁)) with hlt | heq | hgt
            · exact (hδMin δ' hδ'C₁ hβδ' hlt).elim
            · exact heq
            · exact (hδ'Min δ hδC₁ hltδ hgt).elim
          subst hδEq
          have hγEq : γ' = γ := by
            rcases ZFSet.IsOrdinal.mem_trichotomous (hκOrd.mem (hC₂.1 hγ'C₂))
                (hκOrd.mem (hC₂.1 hγC₂)) with hlt | heq | hgt
            · exact (hγMin γ' hγ'C₂ hδ'γ' hlt).elim
            · exact heq
            · exact (hγ'Min γ hγC₂ hltγ hgt).elim
          exact hγEq ▸ hxγ'
      · intro hxγ
        refine ⟨hκOrd.isTransitive _ (hC₂.1 hγC₂) hxγ, Or.inr ⟨zfNat k, ZFSet.mem_insert _ _, rfl,
          wfRec G (zfNat k), mem_ran.mpr ⟨_, mem_wfRecGraph.mpr ⟨_, ZFSet.mem_insert _ _, rfl⟩⟩,
          mem_wfRecGraph.mpr ⟨_, ZFSet.mem_insert _ _, rfl⟩, δ, hδC₁, hltδ, hδMin,
          γ, hγC₂, hltγ, hγMin, hxγ⟩⟩
    exact ⟨δ, hδC₁, hltδ, hEq.symm ▸ hltγ, hEq.symm ▸ hγC₂⟩
  have hMem : ∀ k : ℕ, wfRec G (zfNat.{u} k) ∈ κ := by
    intro k; induction k with
    | zero => rw [hG0]; exact hα₀
    | succ k ih => exact hC₂.1 (hStep k ih).choose_spec.2.2.2
  have hSeqFunc : ZFSet.IsFunc ZFSet.omega.{u} κ seq := by
    refine ⟨fun p hp => ?_, fun n hn => ?_⟩
    · obtain ⟨n, hn, rfl⟩ := mem_wfRecGraph.mp hp
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
      exact ZFSet.pair_mem_prod.mpr ⟨hn, hMem k⟩
    · refine ⟨wfRec G n, mem_wfRecGraph.mpr ⟨n, hn, rfl⟩, fun y hy => ?_⟩
      obtain ⟨_, _, hp⟩ := mem_wfRecGraph.mp hy; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
  obtain ⟨βub, hβubκ, hbd⟩ := hReg.2.2 ZFSet.omega.{u} hReg.2.1 seq hSeqM hSeqFunc
  let α := ZFSet.sUnion (ran seq)
  have hακ : α ∈ κ := sUnion_ran_mem_of_bound hκOrd hβubκ hSeqFunc hbd
  have hSubα : ∀ k : ℕ, wfRec G (zfNat.{u} k) ⊆ α := fun k x hx =>
    ZFSet.mem_sUnion.mpr ⟨wfRec G (zfNat k),
      mem_ran.mpr ⟨_, mem_wfRecGraph.mpr ⟨_, zfNat_mem_omega k, rfl⟩⟩, hx⟩
  have hLtSucc : ∀ k : ℕ, wfRec G (zfNat.{u} k) ∈ wfRec G (zfNat.{u} (k + 1)) := fun k => by
    obtain ⟨δ, _, h1, h2, _⟩ := hStep k (hMem k)
    exact (hκOrd.mem (hMem (k + 1))).isTransitive _ h2 h1
  have hα₀α : α₀ ∈ α := by
    rw [← hG0]; exact hSubα 1 (hLtSucc 0)
  have hαne : α ≠ ∅ := fun h => ZFSet.notMem_empty α₀ (h ▸ hα₀α)
  have hInC₁ : α ∈ C₁ := hC₁.2.2 α hακ hαne fun β hβα => by
    obtain ⟨y, hyran, hβy⟩ := ZFSet.mem_sUnion.mp hβα
    obtain ⟨n, hny⟩ := mem_ran.mp hyran
    obtain ⟨n', hn'W, hp⟩ := mem_wfRecGraph.mp hny; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn'W
    obtain ⟨δ, hδC₁, h1, h2, _⟩ := hStep k (hMem k)
    exact ⟨δ, hδC₁, (hκOrd.mem (hC₁.1 hδC₁)).isTransitive _ h1 hβy, hSubα (k + 1) h2⟩
  have hInC₂ : α ∈ C₂ := hC₂.2.2 α hακ hαne fun β hβα => by
    obtain ⟨y, hyran, hβy⟩ := ZFSet.mem_sUnion.mp hβα
    obtain ⟨n, hny⟩ := mem_ran.mp hyran
    obtain ⟨n', hn'W, hp⟩ := mem_wfRecGraph.mp hny; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn'W
    obtain ⟨_, _, _, _, hC₂k⟩ := hStep k (hMem k)
    exact ⟨wfRec G (zfNat (k + 1)), hC₂k,
      (hκOrd.mem (hMem (k + 1))).isTransitive _ (hLtSucc k) hβy, hSubα (k + 2) (hLtSucc (k + 1))⟩
  exact ⟨α, ZFSet.mem_inter.mpr ⟨hInC₁, hInC₂⟩, hα₀α⟩

/-! ## Section 2: Closed First-Order Sentence `diamondStatSentence` -/

private theorem pureFormula_isRegularUncountable :
    PureFormula (fun T (ρ : ℕ → ZFSet.{u}) =>
      ZFSet.IsOrdinal (ρ 0) ∧
      (∀ β ∈ ρ 0, ∀ f ∈ T, ¬ IsInjection (ρ 0) β f) ∧
      (∃ w ∈ ρ 0, w = ZFSet.omega.{u}) ∧
      (∀ δ ∈ ρ 0, ∀ f ∈ T, ZFSet.IsFunc δ (ρ 0) f →
        ∃ β ∈ ρ 0, ∀ ξ ∈ δ, ∀ y ∈ ρ 0, ZFSet.pair ξ y ∈ f → y ∈ β)) := by
  have hCard : PureFormula (fun T (ρ : ℕ → ZFSet.{u}) =>
      ∀ β ∈ ρ 0, ∀ f ∈ T, ¬ IsInjection (ρ 0) β f) :=
    PureFormula.ball 0 (PureFormula.all (pureDelta0_isInjection_ds 2 1 0).not.toPureFormula)
  have hUnc : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ w ∈ ρ 0, w = ZFSet.omega.{u}) :=
    PureDelta0.bex 0 (PureDelta0.isOmega 0)
  have hReg : PureFormula (fun T (ρ : ℕ → ZFSet.{u}) =>
      ∀ δ ∈ ρ 0, ∀ f ∈ T, ZFSet.IsFunc δ (ρ 0) f →
        ∃ β ∈ ρ 0, ∀ ξ ∈ δ, ∀ y ∈ ρ 0, ZFSet.pair ξ y ∈ f → y ∈ β) :=
    PureFormula.ball 0 (PureFormula.all ((PureDelta0.isFunc 1 2 0).toPureFormula.imp
      (PureDelta0.bex 2 (PureDelta0.ball 2 (PureDelta0.ball 4
        ((PureDelta0.pair_mem 1 0 3).imp (PureDelta0.mem 0 2))))).toPureFormula))
  exact (PureDelta0.isOrdinal 0).toPureFormula.and (hCard.and (hUnc.toPureFormula.and hReg))

private theorem pureFormula_isStationaryInAt (k s : ℕ) :
    PureFormula (fun T (ρ : ℕ → ZFSet.{u}) => IsStationaryInAt T (ρ k) (ρ s)) :=
  ((PureDelta0.subset s k).toPureFormula.and
    (PureFormula.all ((pureDelta0_isClubInAt (k + 1) 0).toPureFormula.imp
      (PureDelta0.bex (s + 1) (PureDelta0.mem 0 1)).toPureFormula))).of_iff fun _ _ _ _ => by
    simp only [IsStationaryInAt, envCons_zero, envCons_succ]

private theorem pureFormula_isStationarySystemRaw :
    -- `0=S, 1=κ`
    PureFormula (fun T (ρ : ℕ → ZFSet.{u}) =>
      (∀ p ∈ ρ 0, ∃ f y, p = ZFSet.pair f y ∧ ZFSet.IsFunc (ρ 1) (ρ 1) f ∧ y ⊆ ρ 1) ∧
      (∀ f ∈ T, ZFSet.IsFunc (ρ 1) (ρ 1) f →
        ∃ y ∈ T, y ⊆ ρ 1 ∧ ZFSet.pair f y ∈ ρ 0 ∧ ∀ y' ∈ T, ZFSet.pair f y' ∈ ρ 0 → y' = y) ∧
      (∀ f ∈ T, ZFSet.IsFunc (ρ 1) (ρ 1) f →
        ∀ y ∈ T, ZFSet.pair f y ∈ ρ 0 → IsStationaryInAt T (ρ 1) y) ∧
      (∀ f ∈ T, ZFSet.IsFunc (ρ 1) (ρ 1) f → ∀ g ∈ T, ZFSet.IsFunc (ρ 1) (ρ 1) g →
        ∀ y₁ ∈ T, ZFSet.pair f y₁ ∈ ρ 0 → ∀ y₂ ∈ T, ZFSet.pair g y₂ ∈ ρ 0 →
        ∀ α ∈ ρ 1, (∀ β ∈ α, ∀ u ∈ ρ 1, ZFSet.pair β u ∈ f ↔ ZFSet.pair β u ∈ g) →
          (α ∈ y₁ ↔ α ∈ y₂))) := by
  have hDom : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ p ∈ ρ 0, ∃ f y, p = ZFSet.pair f y ∧ ZFSet.IsFunc (ρ 1) (ρ 1) f ∧ y ⊆ ρ 1) :=
    PureDelta0.ball 0 (PureDelta0.bex_pair 0
      ((PureDelta0.isFunc 4 4 1).and (PureDelta0.subset 0 4)))
  have hTot : PureFormula (fun T (ρ : ℕ → ZFSet.{u}) =>
      ∀ f ∈ T, ZFSet.IsFunc (ρ 1) (ρ 1) f →
        ∃ y ∈ T, y ⊆ ρ 1 ∧ ZFSet.pair f y ∈ ρ 0 ∧ ∀ y' ∈ T, ZFSet.pair f y' ∈ ρ 0 → y' = y) :=
    PureFormula.all ((PureDelta0.isFunc 2 2 0).toPureFormula.imp
      (PureFormula.ex ((PureDelta0.subset 0 3).toPureFormula.and
        ((PureDelta0.pair_mem 1 0 2).toPureFormula.and
          (PureFormula.all ((PureDelta0.pair_mem 2 0 3).toPureFormula.imp
            (PureDelta0.eq 0 1).toPureFormula))))))
  have hStat : PureFormula (fun T (ρ : ℕ → ZFSet.{u}) =>
      ∀ f ∈ T, ZFSet.IsFunc (ρ 1) (ρ 1) f →
        ∀ y ∈ T, ZFSet.pair f y ∈ ρ 0 → IsStationaryInAt T (ρ 1) y) :=
    PureFormula.all ((PureDelta0.isFunc 2 2 0).toPureFormula.imp
      (PureFormula.all ((PureDelta0.pair_mem 1 0 2).toPureFormula.imp
        (pureFormula_isStationaryInAt 3 0))))
  -- Inside `all f (+1), all g (+2), all y₁ (+3), all y₂ (+4), ball κ α (+5)`:
  -- `0=α, 1=y₂, 2=y₁, 3=g, 4=f, 5=S, 6=κ`
  have hAgree : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ β ∈ ρ 0, ∀ u ∈ ρ 6, ZFSet.pair β u ∈ ρ 4 ↔ ZFSet.pair β u ∈ ρ 3) :=
    PureDelta0.ball 0 (PureDelta0.ball 7
      ((PureDelta0.pair_mem 1 0 6).iff (PureDelta0.pair_mem 1 0 5)))
  have hCoh : PureFormula (fun T (ρ : ℕ → ZFSet.{u}) =>
      ∀ f ∈ T, ZFSet.IsFunc (ρ 1) (ρ 1) f → ∀ g ∈ T, ZFSet.IsFunc (ρ 1) (ρ 1) g →
        ∀ y₁ ∈ T, ZFSet.pair f y₁ ∈ ρ 0 → ∀ y₂ ∈ T, ZFSet.pair g y₂ ∈ ρ 0 →
        ∀ α ∈ ρ 1, (∀ β ∈ α, ∀ u ∈ ρ 1, ZFSet.pair β u ∈ f ↔ ZFSet.pair β u ∈ g) →
          (α ∈ y₁ ↔ α ∈ y₂)) := by
    have hInner := PureDelta0.ball 5
      (hAgree.imp ((PureDelta0.mem 0 2).iff (PureDelta0.mem 0 1)))
    exact PureFormula.all ((PureDelta0.isFunc 2 2 0).toPureFormula.imp
      (PureFormula.all ((PureDelta0.isFunc 3 3 0).toPureFormula.imp
        (PureFormula.all ((PureDelta0.pair_mem 2 0 3).toPureFormula.imp
          (PureFormula.all ((PureDelta0.pair_mem 2 0 4).toPureFormula.imp
            hInner.toPureFormula)))))))
  exact hDom.toPureFormula.and (hTot.and (hStat.and hCoh))

private theorem pureFormula_diamondStatGuessRaw :
    -- `0=g, 1=S, 2=κ`
    PureFormula (fun T (ρ : ℕ → ZFSet.{u}) =>
      (∀ p ∈ ρ 0, ∃ α h, p = ZFSet.pair α h ∧ α ∈ ρ 2 ∧ ZFSet.IsFunc α (ρ 2) h) ∧
      (∀ α ∈ ρ 2, ∃ h ∈ T, ZFSet.pair α h ∈ ρ 0 ∧ ∀ h' ∈ T, ZFSet.pair α h' ∈ ρ 0 → h' = h) ∧
      (∀ f ∈ T, ZFSet.IsFunc (ρ 2) (ρ 2) f → ∀ y ∈ T, ZFSet.pair f y ∈ ρ 1 →
        ∀ C ∈ T, IsClubInAt (ρ 2) C →
          ∃ α ∈ C, α ∈ y ∧ ∃ h ∈ T, ZFSet.pair α h ∈ ρ 0 ∧
            ∀ β ∈ α, ∀ u ∈ ρ 2, ZFSet.pair β u ∈ f ↔ ZFSet.pair β u ∈ h)) := by
  have hDom : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ p ∈ ρ 0, ∃ α h, p = ZFSet.pair α h ∧ α ∈ ρ 2 ∧ ZFSet.IsFunc α (ρ 2) h) :=
    PureDelta0.ball 0 (PureDelta0.bex_pair 0
      ((PureDelta0.mem 1 5).and (PureDelta0.isFunc 1 5 0)))
  have hTot : PureFormula (fun T (ρ : ℕ → ZFSet.{u}) =>
      ∀ α ∈ ρ 2, ∃ h ∈ T, ZFSet.pair α h ∈ ρ 0 ∧ ∀ h' ∈ T, ZFSet.pair α h' ∈ ρ 0 → h' = h) :=
    PureFormula.ball 2 (PureFormula.ex ((PureDelta0.pair_mem 1 0 2).toPureFormula.and
      (PureFormula.all ((PureDelta0.pair_mem 2 0 3).toPureFormula.imp
        (PureDelta0.eq 0 1).toPureFormula))))
  -- Inside `all f (+1), all y (+2), all C (+3), bex C α (+4), ex h (+5)`:
  -- `0=h, 1=α, 2=C, 3=y, 4=f, 5=g, 6=S, 7=κ`
  have hRestr : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ β ∈ ρ 1, ∀ u ∈ ρ 7, ZFSet.pair β u ∈ ρ 4 ↔ ZFSet.pair β u ∈ ρ 0) :=
    PureDelta0.ball 1 (PureDelta0.ball 8
      ((PureDelta0.pair_mem 1 0 6).iff (PureDelta0.pair_mem 1 0 2)))
  have hHit : PureFormula (fun T (ρ : ℕ → ZFSet.{u}) =>
      ∀ f ∈ T, ZFSet.IsFunc (ρ 2) (ρ 2) f → ∀ y ∈ T, ZFSet.pair f y ∈ ρ 1 →
        ∀ C ∈ T, IsClubInAt (ρ 2) C →
          ∃ α ∈ C, α ∈ y ∧ ∃ h ∈ T, ZFSet.pair α h ∈ ρ 0 ∧
            ∀ β ∈ α, ∀ u ∈ ρ 2, ZFSet.pair β u ∈ f ↔ ZFSet.pair β u ∈ h) :=
    PureFormula.all ((PureDelta0.isFunc 3 3 0).toPureFormula.imp
      (PureFormula.all ((PureDelta0.pair_mem 1 0 3).toPureFormula.imp
        (PureFormula.all ((pureDelta0_isClubInAt 5 0).toPureFormula.imp
          (PureFormula.bex 0 ((PureDelta0.mem 0 2).toPureFormula.and
            (PureFormula.ex ((PureDelta0.pair_mem 1 0 5).toPureFormula.and
              hRestr.toPureFormula)))))))))
  exact hDom.toPureFormula.and (hTot.and hHit)

theorem pureFormula_diamondStatSentence :
    PureFormula (fun T (_ : ℕ → ZFSet.{u}) =>
      ∀ κ ∈ T,
        (ZFSet.IsOrdinal κ ∧
          (∀ β ∈ κ, ∀ f ∈ T, ¬ IsInjection κ β f) ∧
          (∃ w ∈ κ, w = ZFSet.omega.{u}) ∧
          (∀ δ ∈ κ, ∀ f ∈ T, ZFSet.IsFunc δ κ f →
            ∃ β ∈ κ, ∀ ξ ∈ δ, ∀ y ∈ κ, ZFSet.pair ξ y ∈ f → y ∈ β)) →
        ∀ S ∈ T,
          ((∀ p ∈ S, ∃ f y, p = ZFSet.pair f y ∧ ZFSet.IsFunc κ κ f ∧ y ⊆ κ) ∧
           (∀ f ∈ T, ZFSet.IsFunc κ κ f →
             ∃ y ∈ T, y ⊆ κ ∧ ZFSet.pair f y ∈ S ∧ ∀ y' ∈ T, ZFSet.pair f y' ∈ S → y' = y) ∧
           (∀ f ∈ T, ZFSet.IsFunc κ κ f → ∀ y ∈ T, ZFSet.pair f y ∈ S → IsStationaryInAt T κ y) ∧
           (∀ f ∈ T, ZFSet.IsFunc κ κ f → ∀ g ∈ T, ZFSet.IsFunc κ κ g →
             ∀ y₁ ∈ T, ZFSet.pair f y₁ ∈ S → ∀ y₂ ∈ T, ZFSet.pair g y₂ ∈ S →
             ∀ α ∈ κ, (∀ β ∈ α, ∀ u ∈ κ, ZFSet.pair β u ∈ f ↔ ZFSet.pair β u ∈ g) →
               (α ∈ y₁ ↔ α ∈ y₂))) →
          ∃ g ∈ T,
            (∀ p ∈ g, ∃ α h, p = ZFSet.pair α h ∧ α ∈ κ ∧ ZFSet.IsFunc α κ h) ∧
            (∀ α ∈ κ, ∃ h ∈ T, ZFSet.pair α h ∈ g ∧ ∀ h' ∈ T, ZFSet.pair α h' ∈ g → h' = h) ∧
            (∀ f ∈ T, ZFSet.IsFunc κ κ f → ∀ y ∈ T, ZFSet.pair f y ∈ S →
              ∀ C ∈ T, IsClubInAt κ C →
                ∃ α ∈ C, α ∈ y ∧ ∃ h ∈ T, ZFSet.pair α h ∈ g ∧
                  ∀ β ∈ α, ∀ u ∈ κ, ZFSet.pair β u ∈ f ↔ ZFSet.pair β u ∈ h)) :=
  PureFormula.all (pureFormula_isRegularUncountable.imp
    (PureFormula.all (pureFormula_isStationarySystemRaw.imp
      (PureFormula.ex pureFormula_diamondStatGuessRaw))))

/-- The closed first-order sentence `diamondStatSentence : ZFFormula` expressing
`DiamondStatIn M`. -/
def diamondStatSentence.{v} : ZFFormula :=
  let φ := pureFormula_diamondStatSentence.{v}.exists_formula.choose
  closeAll φ.freeBound φ

theorem isSentence_diamondStatSentence : diamondStatSentence.{u}.IsSentence :=
  isSentence_closeAll _

/-- In any transitive model `M` of ZFC, `Satisfies M diamondStatSentence` holds iff
`DiamondStatIn M` holds. -/
theorem satisfies_diamondStatSentence_iff :
    Satisfies M diamondStatSentence.{u} ↔ DiamondStatIn M := by
  have hT := TransitiveModel.trans (M := M)
  have h0 : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  unfold Satisfies diamondStatSentence
  rw [realize_closeAll ⟨∅, h0⟩ _ _ _
    (fun ρ hρ => pureFormula_diamondStatSentence.{u}.exists_formula.choose_spec M hT ρ hρ)
    (fun _ => ∅) (fun _ => h0)]
  have hRegIff : ∀ κ ∈ M,
      (ZFSet.IsOrdinal κ ∧
        (∀ β ∈ κ, ∀ f ∈ M, ¬ IsInjection κ β f) ∧
        (∃ w ∈ κ, w = ZFSet.omega.{u}) ∧
        (∀ δ ∈ κ, ∀ f ∈ M, ZFSet.IsFunc δ κ f →
          ∃ β ∈ κ, ∀ ξ ∈ δ, ∀ y ∈ κ, ZFSet.pair ξ y ∈ f → y ∈ β)) ↔
      IsRegularUncountableIn M κ := fun κ hκM => by
    unfold IsRegularUncountableIn IsCardinalIn HasInjectionIn
    refine ⟨fun ⟨hOrd, hCard, ⟨_, hw, rfl⟩, hReg⟩ =>
      ⟨⟨hOrd, fun β hβ ⟨f, hfM, hfInj⟩ => hCard β hβ f hfM hfInj⟩, hw, fun δ hδ f hfM hfF => ?_⟩,
      fun ⟨⟨hOrd, hCard⟩, hw, hReg⟩ =>
      ⟨hOrd, fun β hβ f hfM hfInj => hCard β hβ ⟨f, hfM, hfInj⟩, ⟨_, hw, rfl⟩,
        fun δ hδ f hfM hfF => ?_⟩⟩
    · obtain ⟨β, hβκ, hbd⟩ := hReg δ hδ f hfM hfF
      refine ⟨β, hβκ, fun ξ hξ => hbd ξ hξ (apply f ξ) (apply_mem_codomain hfF hξ)
        (pair_apply_mem (isFunction_of_isFunc hfF) ((dom_eq_of_isFunc hfF).symm ▸ hξ))⟩
    · obtain ⟨β, hβκ, hbd⟩ := hReg δ hδ f hfM hfF
      refine ⟨β, hβκ, fun ξ hξ y _ hxy => ?_⟩
      have hyEq : y = apply f ξ := (apply_eq_of_mem (isFunction_of_isFunc hfF) hxy).symm
      exact hyEq ▸ hbd ξ hξ
  have hFuncAgree : ∀ {κ α f g : ZFSet.{u}}, α ⊆ κ →
      ZFSet.IsFunc κ κ f → ZFSet.IsFunc κ κ g →
      ((∀ β ∈ α, ∀ u ∈ κ, ZFSet.pair β u ∈ f ↔ ZFSet.pair β u ∈ g) ↔
        ∀ β ∈ α, apply f β = apply g β) := fun {κ α f g} hsub hf hg => by
    constructor
    · intro h β hβ
      have h1 := pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hsub hβ)
      have h2 := (h β hβ (apply f β) (apply_mem_codomain hf (hsub hβ))).mp h1
      exact (apply_eq_of_mem (isFunction_of_isFunc hg) h2).symm
    · intro h β hβ u _
      have h1 : ZFSet.pair β u ∈ f ↔ u = apply f β :=
        ⟨fun hp => (apply_eq_of_mem (isFunction_of_isFunc hf) hp).symm,
         fun heq => heq ▸ pair_apply_mem (isFunction_of_isFunc hf)
           ((dom_eq_of_isFunc hf).symm ▸ hsub hβ)⟩
      have h2 : ZFSet.pair β u ∈ g ↔ u = apply g β :=
        ⟨fun hp => (apply_eq_of_mem (isFunction_of_isFunc hg) hp).symm,
         fun heq => heq ▸ pair_apply_mem (isFunction_of_isFunc hg)
           ((dom_eq_of_isFunc hg).symm ▸ hsub hβ)⟩
      rw [h1, h2, h β hβ]
  have hRestrIff : ∀ {κ α f h : ZFSet.{u}}, α ⊆ κ →
      ZFSet.IsFunc κ κ f → ZFSet.IsFunc α κ h →
      ((∀ β ∈ α, ∀ u ∈ κ, ZFSet.pair β u ∈ f ↔ ZFSet.pair β u ∈ h) ↔
        restrict f α = h) := fun hsub hf hh => by
    constructor
    · intro heq; ext p; rw [mem_restrict]
      constructor
      · rintro ⟨hpf, x, hxα, y, rfl⟩
        exact (heq x hxα y (ZFSet.pair_mem_prod.mp (hf.1 hpf)).2).mp hpf
      · intro hph
        obtain ⟨x, hxα, y, hyκ, rfl⟩ := ZFSet.mem_prod.mp (hh.1 hph)
        exact ⟨(heq x hxα y hyκ).mpr hph, x, hxα, y, rfl⟩
    · intro heq β hβ u _
      rw [← heq, pair_mem_restrict]
      exact ⟨fun h1 => ⟨h1, hβ⟩, fun h1 => h1.1⟩
  refine forall_congr' fun κ => imp_congr_right fun hκM => ?_
  rw [hRegIff κ hκM]
  refine imp_congr_right fun hReg => forall_congr' fun S => imp_congr_right fun hSM => ?_
  have hκOrd : ZFSet.IsOrdinal κ := hReg.1.1
  have hFunsM : funsIn M κ κ ∈ M := funsIn_mem hκM hκM
  have hPowκM : TransitiveModel.powersetIn M κ ∈ M := TransitiveModel.powersetIn_mem hκM
  have hPowProdM : TransitiveModel.powersetIn M (ZFSet.prod κ κ) ∈ M :=
    TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hκM hκM)
  have hSysIff :
      ((∀ p ∈ S, ∃ f y, p = ZFSet.pair f y ∧ ZFSet.IsFunc κ κ f ∧ y ⊆ κ) ∧
       (∀ f ∈ M, ZFSet.IsFunc κ κ f →
         ∃ y ∈ M, y ⊆ κ ∧ ZFSet.pair f y ∈ S ∧ ∀ y' ∈ M, ZFSet.pair f y' ∈ S → y' = y) ∧
       (∀ f ∈ M, ZFSet.IsFunc κ κ f → ∀ y ∈ M, ZFSet.pair f y ∈ S → IsStationaryInAt M κ y) ∧
       (∀ f ∈ M, ZFSet.IsFunc κ κ f → ∀ g ∈ M, ZFSet.IsFunc κ κ g →
         ∀ y₁ ∈ M, ZFSet.pair f y₁ ∈ S → ∀ y₂ ∈ M, ZFSet.pair g y₂ ∈ S →
         ∀ α ∈ κ, (∀ β ∈ α, ∀ u ∈ κ, ZFSet.pair β u ∈ f ↔ ZFSet.pair β u ∈ g) →
           (α ∈ y₁ ↔ α ∈ y₂))) ↔
      IsStationarySystemIn M κ S := by
    unfold IsStationarySystemIn
    constructor
    · rintro ⟨hDom, hTot, hStat, hCoh⟩
      have hSFunc : ZFSet.IsFunc (funsIn M κ κ) (TransitiveModel.powersetIn M κ) S := by
        refine ⟨fun p hp => ?_, fun f hf => ?_⟩
        · obtain ⟨f, y, rfl, hfF, hySub⟩ := hDom p hp
          have hfM : f ∈ M :=
            hT (hT (hT hSM hp) (ZFSet.mem_insert _ _)) (ZFSet.mem_singleton.mpr rfl)
          have hyM : y ∈ M :=
            hT (hT (hT hSM hp) (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
              (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
          exact ZFSet.pair_mem_prod.mpr ⟨(mem_funsIn hκM hκM).mpr ⟨hfM, hfF⟩,
            (TransitiveModel.mem_powersetIn hκM).mpr ⟨hyM, hySub⟩⟩
        · obtain ⟨hfM, hfF⟩ := (mem_funsIn hκM hκM).mp hf
          obtain ⟨y, hyM, hySub, hfy, huniq⟩ := hTot f hfM hfF
          exact ⟨y, hfy, fun y' hy' => huniq y' (hT (hT (hT hSM hy') (ZFSet.mem_insert_of_mem _
            (ZFSet.mem_singleton.mpr rfl))) (ZFSet.mem_insert_of_mem _
            (ZFSet.mem_singleton.mpr rfl))) hy'⟩
      refine ⟨hSFunc, fun f hf => ?_, fun f hf g hg α hα hAg => ?_⟩
      · obtain ⟨hfM, hfF⟩ := (mem_funsIn hκM hκM).mp hf
        have hfy := pair_apply_mem (isFunction_of_isFunc hSFunc)
          ((dom_eq_of_isFunc hSFunc).symm ▸ hf)
        exact hStat f hfM hfF _ (apply_mem hSM hfM) hfy
      · obtain ⟨hfM, hfF⟩ := (mem_funsIn hκM hκM).mp hf
        obtain ⟨hgM, hgF⟩ := (mem_funsIn hκM hκM).mp hg
        have hfy := pair_apply_mem (isFunction_of_isFunc hSFunc)
          ((dom_eq_of_isFunc hSFunc).symm ▸ hf)
        have hgy := pair_apply_mem (isFunction_of_isFunc hSFunc)
          ((dom_eq_of_isFunc hSFunc).symm ▸ hg)
        exact hCoh f hfM hfF g hgM hgF _ (apply_mem hSM hfM) hfy _ (apply_mem hSM hgM) hgy
          α hα ((hFuncAgree (hκOrd.isTransitive _ hα) hfF hgF).mpr hAg)
    · rintro ⟨hSFunc, hStat, hCoh⟩
      refine ⟨fun p hp => ?_, fun f hfM hfF => ?_, fun f hfM hfF y _ hfy => ?_,
        fun f hfM hfF g hgM hgF y₁ _ hfy₁ y₂ _ hgy₂ α hα hAg => ?_⟩
      · obtain ⟨f, hf, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hSFunc.1 hp)
        exact ⟨f, y, rfl, ((mem_funsIn hκM hκM).mp hf).2,
          ((TransitiveModel.mem_powersetIn hκM).mp hy).2⟩
      · have hf : f ∈ funsIn M κ κ := (mem_funsIn hκM hκM).mpr ⟨hfM, hfF⟩
        obtain ⟨y, hfy, huniq⟩ := hSFunc.2 f hf
        have hyP := (ZFSet.pair_mem_prod.mp (hSFunc.1 hfy)).2
        obtain ⟨hyM, hySub⟩ := (TransitiveModel.mem_powersetIn hκM).mp hyP
        exact ⟨y, hyM, hySub, hfy, fun y' _ hy' => huniq y' hy'⟩
      · have hyEq : y = apply S f := (apply_eq_of_mem (isFunction_of_isFunc hSFunc) hfy).symm
        exact hyEq ▸ hStat f ((mem_funsIn hκM hκM).mpr ⟨hfM, hfF⟩)
      · have hy1Eq : y₁ = apply S f := (apply_eq_of_mem (isFunction_of_isFunc hSFunc) hfy₁).symm
        have hy2Eq : y₂ = apply S g := (apply_eq_of_mem (isFunction_of_isFunc hSFunc) hgy₂).symm
        rw [hy1Eq, hy2Eq]
        exact hCoh f ((mem_funsIn hκM hκM).mpr ⟨hfM, hfF⟩) g ((mem_funsIn hκM hκM).mpr ⟨hgM, hgF⟩)
          α hα ((hFuncAgree (hκOrd.isTransitive _ hα) hfF hgF).mp hAg)
  rw [hSysIff]
  refine imp_congr_right fun hSys => exists_congr fun g => and_congr_right fun hgM => ?_
  constructor
  · rintro ⟨hDom, hTot, hHit⟩
    have hgFunc : ZFSet.IsFunc κ (TransitiveModel.powersetIn M (ZFSet.prod κ κ)) g := by
      refine ⟨fun p hp => ?_, fun α hα => ?_⟩
      · obtain ⟨α, h, rfl, hακ, hhF⟩ := hDom p hp
        have hhM : h ∈ M := hT (hT (hT hgM hp) (ZFSet.mem_insert_of_mem _
          (ZFSet.mem_singleton.mpr rfl))) (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
        have hhSub : h ⊆ ZFSet.prod κ κ := fun q hq => by
          obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hhF.1 hq)
          exact ZFSet.pair_mem_prod.mpr ⟨hκOrd.isTransitive _ hακ ha, hb⟩
        exact ZFSet.pair_mem_prod.mpr ⟨hακ,
          (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hκM hκM)).mpr ⟨hhM, hhSub⟩⟩
      · obtain ⟨h, _, hαh, huniq⟩ := hTot α hα
        exact ⟨h, hαh, fun h' hh' => huniq h' (hT (hT (hT hgM hh') (ZFSet.mem_insert_of_mem _
          (ZFSet.mem_singleton.mpr rfl))) (ZFSet.mem_insert_of_mem _
          (ZFSet.mem_singleton.mpr rfl))) hh'⟩
    have hgApp : ∀ α ∈ κ, ZFSet.IsFunc α κ (apply g α) := fun α hα => by
      have hp := pair_apply_mem (isFunction_of_isFunc hgFunc) ((dom_eq_of_isFunc hgFunc).symm ▸ hα)
      obtain ⟨α', h, hEq, _, hhF⟩ := hDom _ hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; exact hhF
    refine ⟨hgFunc, hgApp, fun f hf => ⟨fun _ hx => (ZFSet.mem_sep.mp hx).1, fun C hCM hC => ?_⟩⟩
    obtain ⟨hfM, hfF⟩ := (mem_funsIn hκM hκM).mp hf
    have hfy := pair_apply_mem (isFunction_of_isFunc hSys.1) ((dom_eq_of_isFunc hSys.1).symm ▸ hf)
    obtain ⟨α, hαC, hαy, h, _, hαh, hAg⟩ :=
      hHit f hfM hfF (apply S f) (apply_mem hSM hfM) hfy C hCM hC
    have hhEq : h = apply g α := (apply_eq_of_mem (isFunction_of_isFunc hgFunc) hαh).symm
    exact ⟨α, ZFSet.mem_sep.mpr ⟨hC.1 hαC, hαy,
      (hRestrIff (hκOrd.isTransitive _ (hC.1 hαC)) hfF (hgApp α (hC.1 hαC))).mp
        (hhEq ▸ hAg)⟩, hαC⟩
  · rintro ⟨hgFunc, hgApp, hStat⟩
    refine ⟨fun p hp => ?_, fun α hα => ?_, fun f hfM hfF y _ hfy C hCM hC => ?_⟩
    · obtain ⟨α, hακ, h, _, rfl⟩ := ZFSet.mem_prod.mp (hgFunc.1 hp)
      have hhEq : h = apply g α := (apply_eq_of_mem (isFunction_of_isFunc hgFunc) hp).symm
      exact ⟨α, h, rfl, hακ, hhEq ▸ hgApp α hακ⟩
    · obtain ⟨h, hαh, huniq⟩ := hgFunc.2 α hα
      have hhM : h ∈ M := hT (hT (hT hgM hαh) (ZFSet.mem_insert_of_mem _
        (ZFSet.mem_singleton.mpr rfl))) (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
      exact ⟨h, hhM, hαh, fun h' _ hh' => huniq h' hh'⟩
    · have hf : f ∈ funsIn M κ κ := (mem_funsIn hκM hκM).mpr ⟨hfM, hfF⟩
      have hyEq : y = apply S f := (apply_eq_of_mem (isFunction_of_isFunc hSys.1) hfy).symm
      obtain ⟨α, hαSep, hαC⟩ := (hStat f hf).2 C hCM hC
      obtain ⟨hακ, hαS, hEq⟩ := ZFSet.mem_sep.mp hαSep
      refine ⟨α, hαC, hyEq ▸ hαS, apply g α, apply_mem hgM (hT hκM hακ),
        pair_apply_mem (isFunction_of_isFunc hgFunc) ((dom_eq_of_isFunc hgFunc).symm ▸ hακ),
        (hRestrIff (hκOrd.isTransitive _ hακ) hfF (hgApp α hακ)).mpr hEq⟩

/-! ## Section 3: Uniform Constructible Well-Order `IsLOrderLt` and Extensions -/

/-- Uniform first-order predicate expressing `x <_L y` inside any transitive model of `axL`. -/
def IsLOrderLt (T : Set ZFSet.{u}) (x y : ZFSet.{u}) : Prop :=
  ∃ w ∈ T, w = ZFSet.omega.{u} ∧
  ∃ C ∈ T, IsCodedFormulas T w C ∧
  ∃ D ∈ T, IsFormDepth w C D ∧
  ∃ O ∈ T, IsFormOrder w C D O ∧
  ∃ δ ∈ T, ZFSet.IsOrdinal δ ∧
  ∃ L ∈ T, IsLOrderSeq T w C O δ L ∧
    ∃ X Y, ZFSet.pair δ (ZFSet.pair X Y) ∈ L ∧ ZFSet.pair x y ∈ Y

private theorem pureFormula_isLOrderLt (x y : ℕ) :
    PureFormula (fun T (ρ : ℕ → ZFSet.{u}) => IsLOrderLt T (ρ x) (ρ y)) := by
  -- Inside `ex w (+1), ex C (+2), ex D (+3), ex O (+4), ex δ (+5), ex L (+6)`:
  -- `0=L, 1=δ, 2=O, 3=D, 4=C, 5=w, (x+6)=x, (y+6)=y`
  have hMemY : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ X Y, ZFSet.pair (ρ 1) (ZFSet.pair X Y) ∈ ρ 0 ∧ ZFSet.pair (ρ (x + 6)) (ρ (y + 6)) ∈ Y) :=
    (PureDelta0.bex_pair_mem 0
      ((PureDelta0.eq 1 3).and (PureDelta0.bex_pair 0
        (PureDelta0.pair_mem (x + 10) (y + 10) 0)))).of_iff fun ρ =>
      ⟨fun ⟨a, P, hP, ha, X, Y, hXY, hxy⟩ => by
        simp only [envCons_zero, envCons_succ] at ha hXY hxy
        rw [ha, hXY] at hP; exact ⟨X, Y, hP, hxy⟩,
       fun ⟨X, Y, hP, hxy⟩ => ⟨ρ 1, ZFSet.pair X Y, hP, rfl, X, Y, rfl, hxy⟩⟩
  refine (PureFormula.ex ((PureDelta0.isOmega 0).toPureFormula.and
    (PureFormula.ex ((pureFormula_isCodedFormulas 1 0).and
      (PureFormula.ex ((pureDelta0_isFormDepth 2 1 0).toPureFormula.and
        (PureFormula.ex ((pureDelta0_isFormOrder 3 2 1 0).toPureFormula.and
          (PureFormula.ex ((PureDelta0.isOrdinal 0).toPureFormula.and
            (PureFormula.ex ((pureFormula_isLOrderSeq 5 4 2 1 0).and
              hMemY.toPureFormula)))))))))))).of_iff fun _ _ _ _ => ?_
  simp only [IsLOrderLt, envCons_zero, envCons_succ]

/-- In any limit stage `lStage γ` (`γ > ω`), `IsLOrderLt` coincides with `lOrder γ`. -/
theorem isLOrderLt_lStage_iff {γ : Ordinal.{u}} (hLim : Order.IsSuccLimit γ)
    (hOm : Ordinal.omega0.{u} < γ) {x y : ZFSet.{u}} :
    IsLOrderLt { z : ZFSet.{u} | z ∈ lStage γ } x y ↔ ZFSet.pair x y ∈ lOrder γ := by
  have hTrans : IsTransitiveClass { z : ZFSet.{u} | z ∈ lStage γ } :=
    fun _ _ ha hb => isTransitive_lStage γ _ ha hb
  have h0 : (∅ : ZFSet.{u}) ∈ lStage γ := by
    rw [← Ordinal.toZFSet_zero]
    exact toZFSet_mem_lStage_of_lt (lt_trans Ordinal.omega0_pos hOm)
  have hSat : SatisfiesAxLProp { z : ZFSet.{u} | z ∈ lStage γ } :=
    (satisfies_axL_iff hTrans h0).mp (satisfies_axL_lStage_limit hOm
      (fun β h => hLim.isSuccPrelimit β (h ▸ Order.covBy_succ β)))
  have hPair' : ∀ a ∈ lStage γ, ∀ b ∈ lStage γ, ({a, b} : ZFSet.{u}) ∈ lStage γ := fun a ha b hb =>
    let ⟨u, hu, hEq⟩ := hSat.1 a ha b hb; hEq ▸ hu
  have hUn' : ∀ a ∈ lStage γ, ZFSet.sUnion a ∈ lStage γ := fun a ha =>
    let ⟨u, hu, hEq⟩ := hSat.2.1 a ha; hEq ▸ hu
  constructor
  · rintro ⟨w, hw, rfl, C, _, hC, D, _, hD, O, _, hO, δ, hδ, hδOrd, L, _, hL, X, Y, hXY, hxy⟩
    have hCEq : C = codedFormulas.{u} := (isCodedFormulas_iff hTrans hw hPair' hUn').mp hC
    subst hCEq
    have hDEq : D = formDepth.{u} := isFormDepth_iff.mp hD
    subst hDEq
    have hOEq : O = formOrder.{u} := isFormOrder_iff.mp hO
    subst hOEq
    rw [← hδOrd.toZFSet_rank_eq] at hL hXY
    have hLEq : L = lOrderSeq δ.rank := isLOrderSeq_eq hL
    subst hLEq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((pair_mem_lOrderSeq le_rfl).mp hXY)
    have hlt : δ.rank < γ := rank_lStage γ ▸ ZFSet.rank_lt_of_mem hδ
    exact (lOrder_end_extension hlt).1 _ hxy
  · intro hxy
    have hns : ∀ β, γ ≠ Order.succ β := fun β h => hLim.isSuccPrelimit β (h ▸ Order.covBy_succ β)
    rw [lOrder_limit (ne_of_gt (lt_trans Ordinal.omega0_pos hOm)) hns, ZFSet.mem_sUnion] at hxy
    obtain ⟨_, hmem, hxyδ⟩ := hxy
    obtain ⟨⟨δ', hδ'mem⟩, rfl⟩ := ZFSet.mem_range.mp hmem
    have hδ'Ord : ZFSet.IsOrdinal δ' := (ZFSet.isOrdinal_toZFSet γ).mem hδ'mem
    have hδlt : δ'.rank < γ := by
      rw [← Ordinal.toZFSet_mem_toZFSet_iff, hδ'Ord.toZFSet_rank_eq]; exact hδ'mem
    obtain ⟨_, _, w, hw, rfl, C, hC, hIsC, D, hD, hIsD, O, hO, hIsO,
      _, _, _, _, hSeqEx, _⟩ := hSat
    have hδL : δ'.rank.toZFSet ∈ lStage γ := toZFSet_mem_lStage_of_lt hδlt
    obtain ⟨L, hLL, hIsL⟩ := hSeqEx δ'.rank.toZFSet hδL (ZFSet.isOrdinal_toZFSet δ'.rank)
    have hCEq : C = codedFormulas.{u} := (isCodedFormulas_iff hTrans hw hPair' hUn').mp hIsC
    subst hCEq
    have hDEq : D = formDepth.{u} := isFormDepth_iff.mp hIsD
    subst hDEq
    have hOEq : O = formOrder.{u} := isFormOrder_iff.mp hIsO
    subst hOEq
    have hLEq : L = lOrderSeq δ'.rank := isLOrderSeq_eq hIsL
    exact ⟨ZFSet.omega, hw, rfl, codedFormulas, hC, hIsC, formDepth, hD, hIsD, formOrder, hO, hIsO,
      δ'.rank.toZFSet, hδL, ZFSet.isOrdinal_toZFSet δ'.rank, L, hLL, hIsL,
      lStage δ'.rank, lOrder δ'.rank, hLEq ▸ (pair_mem_lOrderSeq le_rfl).mpr rfl, hxyδ⟩

/-- Zero extension of a function `h : α → α` to `κ → κ` (putting `∅` on `κ \ α`). -/
def zeroExt (κ α h : ZFSet.{u}) : ZFSet.{u} :=
  h ∪ ZFSet.sep (fun p => ∃ ξ ∈ κ, ξ ∉ α ∧ p = ZFSet.pair ξ ∅) (ZFSet.prod κ κ)

/-- Constant-zero function `α → α` (`∅` when `α = ∅`). -/
def constZero (α : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p => ∃ ξ ∈ α, p = ZFSet.pair ξ ∅) (ZFSet.prod α α)

private theorem isFunc_constZero {α : ZFSet.{u}} (hαOrd : ZFSet.IsOrdinal α) :
    ZFSet.IsFunc α α (constZero α) := by
  refine ⟨fun p hp => (ZFSet.mem_sep.mp hp).1, fun ξ hξ => ?_⟩
  have h0α : (∅ : ZFSet.{u}) ∈ α := by
    have h0Ord : ZFSet.IsOrdinal (∅ : ZFSet.{u}) :=
      Ordinal.toZFSet_zero ▸ ZFSet.isOrdinal_toZFSet 0
    rcases ZFSet.IsOrdinal.mem_trichotomous h0Ord hαOrd with hlt | heq | hgt
    · exact hlt
    · exact (ZFSet.notMem_empty ξ (heq ▸ hξ)).elim
    · exact (ZFSet.notMem_empty _ hgt).elim
  refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, h0α⟩, ξ, hξ, rfl⟩, fun y hy => ?_⟩
  obtain ⟨_, _, _, hp⟩ := ZFSet.mem_sep.mp hy
  exact (ZFSet.pair_inj.mp hp).2

private theorem zeroExt_props {κ α h : ZFSet.{u}} (hκM : κ ∈ M)
    (hκOrd : ZFSet.IsOrdinal κ) (h0κ : (∅ : ZFSet.{u}) ∈ κ)
    (hακ : α ∈ κ) (hhM : h ∈ M) (hhF : ZFSet.IsFunc α α h) :
    zeroExt κ α h ∈ funsIn M κ κ ∧
    (∀ β ∈ α, apply (zeroExt κ α h) β = apply h β) ∧
    (∀ f : ZFSet.{u}, f = zeroExt κ α h ↔
      ZFSet.IsFunc κ κ f ∧ (∀ p ∈ h, p ∈ f) ∧
      (∀ p ∈ f, p ∈ h ∨ ∃ ξ ∈ κ, ξ ∉ α ∧ p = ZFSet.pair ξ ∅)) := by
  have hαM : α ∈ M := TransitiveModel.trans hκM hακ
  have hαSub : α ⊆ κ := hκOrd.isTransitive _ hακ
  have hRestM : ZFSet.sep (fun p => ∃ ξ ∈ κ, ξ ∉ α ∧ p = ZFSet.pair ξ ∅) (ZFSet.prod κ κ) ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ξ ∉ ρ 2 ∧ ∃ z ∈ ρ 1, z = ∅ ∧ ρ 0 = ZFSet.pair ξ z) :=
      PureDelta0.bex 1 ((PureDelta0.mem 0 3).not.and
        (PureDelta0.bex 2 ((PureDelta0.isEmpty 0).and (PureDelta0.isPair 1 0 2))))
    have hD1 := hRaw.toDefinable1 (M := M) [κ, α] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
      (TransitiveModel.prod_mem hκM hκM)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    exact ⟨fun ⟨ξ, hξ, hξn, _, _, rfl, hp⟩ => ⟨ξ, hξ, hξn, hp⟩,
      fun ⟨ξ, hξ, hξn, hp⟩ => ⟨ξ, hξ, hξn, ∅, h0κ, rfl, hp⟩⟩
  have hExtM : zeroExt κ α h ∈ M := TransitiveModel.union_mem hhM hRestM
  have hExtF : ZFSet.IsFunc κ κ (zeroExt κ α h) := by
    refine ⟨fun p hp => ?_, fun ξ hξ => ?_⟩
    · rcases ZFSet.mem_union.mp hp with hph | hpr
      · obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hhF.1 hph)
        exact ZFSet.pair_mem_prod.mpr ⟨hαSub hx, hαSub hy⟩
      · exact (ZFSet.mem_sep.mp hpr).1
    · by_cases hξα : ξ ∈ α
      · obtain ⟨y, hξy, huniq⟩ := hhF.2 ξ hξα
        refine ⟨y, ZFSet.mem_union.mpr (Or.inl hξy), fun y' hy' => ?_⟩
        rcases ZFSet.mem_union.mp hy' with h1 | h2
        · exact huniq y' h1
        · obtain ⟨_, ξ', _, hξ'n, hp⟩ := ZFSet.mem_sep.mp h2
          exact (hξ'n ((ZFSet.pair_inj.mp hp).1 ▸ hξα)).elim
      · refine ⟨∅, ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, h0κ⟩, ξ, hξ, hξα, rfl⟩)), fun y' hy' => ?_⟩
        rcases ZFSet.mem_union.mp hy' with h1 | h2
        · exact (hξα (ZFSet.pair_mem_prod.mp (hhF.1 h1)).1).elim
        · obtain ⟨_, _, _, _, hp⟩ := ZFSet.mem_sep.mp h2
          exact (ZFSet.pair_inj.mp hp).2
  refine ⟨(mem_funsIn hκM hκM).mpr ⟨hExtM, hExtF⟩, fun β hβ => ?_, fun f => ⟨?_, ?_⟩⟩
  · have h1 := pair_apply_mem (isFunction_of_isFunc hhF) ((dom_eq_of_isFunc hhF).symm ▸ hβ)
    exact apply_eq_of_mem (isFunction_of_isFunc hExtF) (ZFSet.mem_union.mpr (Or.inl h1))
  · rintro rfl
    refine ⟨hExtF, fun p hp => ZFSet.mem_union.mpr (Or.inl hp), fun p hp => ?_⟩
    rcases ZFSet.mem_union.mp hp with h1 | h2
    · exact Or.inl h1
    · exact Or.inr (ZFSet.mem_sep.mp h2).2
  · rintro ⟨hfF, hhf, hpf⟩
    ext p; constructor
    · intro hp
      rcases hpf p hp with h1 | ⟨ξ, hξκ, hξn, rfl⟩
      · exact ZFSet.mem_union.mpr (Or.inl h1)
      · exact ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hξκ, h0κ⟩, ξ, hξκ, hξn, rfl⟩))
    · intro hp
      rcases ZFSet.mem_union.mp hp with h1 | h2
      · exact hhf p h1
      · obtain ⟨_, ξ, hξκ, hξn, rfl⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨y, hξy, _⟩ := hfF.2 ξ hξκ
        rcases hpf _ hξy with h1 | ⟨ξ', _, _, hp'⟩
        · exact (hξn (ZFSet.pair_mem_prod.mp (hhF.1 h1)).1).elim
        · obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hp'; exact hξy

/-- Helper: every element of `M` (when `M ⊨ axL`) lies in `lStage θ` for a limit ordinal
`θ > ω` with `θ.toZFSet ∈ M`. -/
private theorem exists_limit_lStage_mem (hProp : SatisfiesAxLProp M) {a : ZFSet.{u}} (haM : a ∈ M) :
    ∃ θ : Ordinal.{u}, Order.IsSuccLimit θ ∧ Ordinal.omega0.{u} < θ ∧
      θ.toZFSet ∈ M ∧ lStage θ ∈ M ∧ lOrder θ ∈ M ∧ a ∈ lStage θ := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  obtain ⟨δ, hδM, haL⟩ := (condensation_class TransitiveModel.trans hProp).2.2.2.2.2 a |>.mp haM
  let z := ordAdd δ.toZFSet ZFSet.omega.{u}
  have hzM : z ∈ M := ordAdd_mem hδM hW
  have hzOrd : ZFSet.IsOrdinal z := isOrdinal_ordAdd (ZFSet.isOrdinal_toZFSet δ) isOrdinal_omega
  have hκM : cardSuccIn M z ∈ M := cardSuccIn_mem hzM
  have hκCard : IsCardinalIn M (cardSuccIn M z) := isCardinalIn_cardSuccIn hzM
  have hzMem : z ∈ cardSuccIn M z := mem_cardSuccIn_of_isOrdinal hzM hzOrd
  have hδLe : δ.toZFSet ⊆ z := by
    have h1 := ordAdd_eq_toZFSet (ZFSet.isOrdinal_toZFSet δ) isOrdinal_omega
    intro x hx
    have hxOrd := (ZFSet.isOrdinal_toZFSet δ).mem hx
    have hlt : x.rank < δ.toZFSet.rank + ZFSet.omega.{u}.rank := by
      have h2 : x.rank < δ.toZFSet.rank := by
        rw [← Ordinal.toZFSet_mem_toZFSet_iff, hxOrd.toZFSet_rank_eq,
          (ZFSet.isOrdinal_toZFSet δ).toZFSet_rank_eq]
        exact hx
      exact lt_of_lt_of_le h2 le_self_add
    rw [show z = (δ.toZFSet.rank + ZFSet.omega.{u}.rank).toZFSet from h1, ← hxOrd.toZFSet_rank_eq]
    exact Ordinal.toZFSet_mem_toZFSet_iff.mpr hlt
  have hWLe : ZFSet.omega.{u} ⊆ z := by
    have h1 := ordAdd_eq_toZFSet (ZFSet.isOrdinal_toZFSet δ) isOrdinal_omega
    intro x hx
    have hxOrd := isOrdinal_omega.mem hx
    have hlt : x.rank < δ.toZFSet.rank + ZFSet.omega.{u}.rank := by
      have h2 : x.rank < ZFSet.omega.{u}.rank := by
        rw [← Ordinal.toZFSet_mem_toZFSet_iff, hxOrd.toZFSet_rank_eq,
          isOrdinal_omega.toZFSet_rank_eq]
        exact hx
      exact lt_of_lt_of_le h2 (le_add_of_nonneg_left zero_le)
    rw [show z = (δ.toZFSet.rank + ZFSet.omega.{u}.rank).toZFSet from h1, ← hxOrd.toZFSet_rank_eq]
    exact Ordinal.toZFSet_mem_toZFSet_iff.mpr hlt
  have hWSub : ZFSet.omega.{u} ⊆ cardSuccIn M z := fun x hx =>
    hκCard.1.isTransitive _ hzMem (hWLe hx)
  have hLim : Order.IsSuccLimit (cardSuccIn M z).rank :=
    isSuccLimit_rank_of_isCardinalIn hκM hκCard hWSub
  have hOmLt : Ordinal.omega0.{u} < (cardSuccIn M z).rank := by
    rw [← Ordinal.toZFSet_mem_toZFSet_iff, omega0_toZFSet_eq_omega, hκCard.1.toZFSet_rank_eq]
    rcases ZFSet.IsOrdinal.mem_trichotomous isOrdinal_omega hzOrd with h1 | h2 | h3
    · exact hκCard.1.isTransitive _ hzMem h1
    · exact h2 ▸ hzMem
    · exact (ZFSet.mem_irrefl z (hWLe h3)).elim
  have hδLt : δ < (cardSuccIn M z).rank := by
    rw [← Ordinal.toZFSet_mem_toZFSet_iff, hκCard.1.toZFSet_rank_eq]
    rcases ZFSet.IsOrdinal.mem_trichotomous (ZFSet.isOrdinal_toZFSet δ) hzOrd with h1 | h2 | h3
    · exact hκCard.1.isTransitive _ hzMem h1
    · exact h2 ▸ hzMem
    · exact (ZFSet.mem_irrefl z (hδLe h3)).elim
  have hθM : (cardSuccIn M z).rank.toZFSet ∈ M := hκCard.1.toZFSet_rank_eq.symm ▸ hκM
  have hProps :=
    (condensation_class TransitiveModel.trans hProp).2.2.2.2.1 (cardSuccIn M z).rank hθM
  exact ⟨(cardSuccIn M z).rank, hLim, hOmLt, hθM, hProps.2.1, hProps.2.2,
    lStage_mono (le_of_lt hδLt) haL⟩

/-! ## Section 4: Construction of the `<_L`-Minimal Guessing Sequence `g` -/

/-- Candidate counterexample pair `q = (h, D)` at stage `α` relative to earlier guesses `r`:
`h : α → α`, `D ⊆ α` club, and `h ↾ β ≠ r(β)` for every `β ∈ D ∩ S(zeroExt κ α h)`. -/
def IsCandAt (κ S α r q : ZFSet.{u}) : Prop :=
  ∃ h D, q = ZFSet.pair h D ∧ ZFSet.IsFunc α α h ∧ IsClubInAt α D ∧
    ∀ β ∈ D, β ∈ apply S (zeroExt κ α h) → restrict h β ≠ apply r β

/-- `PureDelta0` version of `IsCandAt` using bounded parameters
`[κ, S, funsIn M κ κ, powersetIn M κ]`. -/
private theorem pureDelta0_isCandAt :
    -- `0=q, 1=α, 2=r, 3=κ, 4=S, 5=F, 6=P`
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ h D, ρ 0 = ZFSet.pair h D ∧ ZFSet.IsFunc (ρ 1) (ρ 1) h ∧ IsClubInAt (ρ 1) D ∧
        ∀ β ∈ D,
          (∃ f ∈ ρ 5, (∀ p ∈ h, p ∈ f) ∧
              (∀ p ∈ f, p ∈ h ∨ ∃ ξ ∈ ρ 3, ξ ∉ ρ 1 ∧ ∃ z ∈ ρ 3, z = ∅ ∧ p = ZFSet.pair ξ z) ∧
              ∃ y ∈ ρ 6, ZFSet.pair f y ∈ ρ 4 ∧ β ∈ y) →
          ∃ h' ∈ ran (ρ 2), ZFSet.pair β h' ∈ ρ 2 ∧
            ¬ ((∀ p ∈ h, (∃ ξ ∈ β, ∃ u ∈ ρ 1, p = ZFSet.pair ξ u) → p ∈ h') ∧
               (∀ p ∈ h', p ∈ h ∧ ∃ ξ ∈ β, ∃ u ∈ ρ 1, p = ZFSet.pair ξ u))) := by
  -- Inside `bex_pair 0` (+2: `0=D, 1=h, 2=q, 3=α, 4=r, 5=κ, 6=S, 7=F, 8=P`):
  -- Inside `ball 0` (`β ∈ D`, +1: `0=β, 1=D, 2=h, 3=q, 4=α, 5=r, 6=κ, 7=S, 8=F, 9=P`):
  have hZeroExtF : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=f, 1=β, 2=D, 3=h, 4=q, 5=α, 6=r, 7=κ, 8=S, 9=F, 10=P`
      (∀ p ∈ ρ 3, p ∈ ρ 0) ∧
      (∀ p ∈ ρ 0, p ∈ ρ 3 ∨
        ∃ ξ ∈ ρ 7, ξ ∉ ρ 5 ∧ ∃ z ∈ ρ 7, z = ∅ ∧ p = ZFSet.pair ξ z) ∧
      ∃ y ∈ ρ 10, ZFSet.pair (ρ 0) y ∈ ρ 8 ∧ ρ 1 ∈ y) :=
    (PureDelta0.ball 3 (PureDelta0.mem 0 1)).and
      ((PureDelta0.ball 0 ((PureDelta0.mem 0 4).or
        (PureDelta0.bex 8 ((PureDelta0.mem 0 7).not.and
          (PureDelta0.bex 9 ((PureDelta0.isEmpty 0).and (PureDelta0.isPair 1 0 2))))))).and
       (PureDelta0.bex 10 ((PureDelta0.pair_mem 1 0 9).and (PureDelta0.mem 2 0))))
  -- Inside `bex_ran 5` (`h' ∈ ran r`, +1: `0=h', 1=β, 2=D, 3=h, 4=q, 5=α, 6=r, 7=κ, ...`):
  have hRestrEq : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ p ∈ ρ 3, (∃ ξ ∈ ρ 1, ∃ u ∈ ρ 5, p = ZFSet.pair ξ u) → p ∈ ρ 0) ∧
      (∀ p ∈ ρ 0, p ∈ ρ 3 ∧ ∃ ξ ∈ ρ 1, ∃ u ∈ ρ 5, p = ZFSet.pair ξ u)) :=
    (PureDelta0.ball 3 ((PureDelta0.bex 2 (PureDelta0.bex 7 (PureDelta0.isPair 1 0 2))).imp
      (PureDelta0.mem 0 1))).and
      (PureDelta0.ball 0 ((PureDelta0.mem 0 4).and
        (PureDelta0.bex 2 (PureDelta0.bex 7 (PureDelta0.isPair 1 0 2)))))
  exact PureDelta0.bex_pair 0
    ((PureDelta0.isFunc 3 3 1).and ((pureDelta0_isClubInAt 3 0).and
      (PureDelta0.ball 0 ((PureDelta0.bex 8 hZeroExtF).imp
        (PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 1 0 6).and hRestrEq.not))))))

/-- Equivalence between `IsCandAt` and its bounded `PureDelta0` formulation when `r` is a function
with `α ⊆ dom r`. -/
private theorem isCandAt_iff_raw {κ S α r q : ZFSet.{u}}
    (hκM : κ ∈ M) (hκOrd : ZFSet.IsOrdinal κ) (h0κ : (∅ : ZFSet.{u}) ∈ κ)
    (hSys : IsStationarySystemIn M κ S) (hακ : α ∈ κ)
    (hrFunc : IsFunction r) (hrDom : α ⊆ dom r) (hqM : q ∈ M) :
    IsCandAt κ S α r q ↔
      ∃ h D, q = ZFSet.pair h D ∧ ZFSet.IsFunc α α h ∧ IsClubInAt α D ∧
        ∀ β ∈ D,
          (∃ f ∈ funsIn M κ κ, (∀ p ∈ h, p ∈ f) ∧
              (∀ p ∈ f, p ∈ h ∨ ∃ ξ ∈ κ, ξ ∉ α ∧ ∃ z ∈ κ, z = ∅ ∧ p = ZFSet.pair ξ z) ∧
              ∃ y ∈ TransitiveModel.powersetIn M κ, ZFSet.pair f y ∈ S ∧ β ∈ y) →
          ∃ h' ∈ ran r, ZFSet.pair β h' ∈ r ∧
            ¬ ((∀ p ∈ h, (∃ ξ ∈ β, ∃ u ∈ α, p = ZFSet.pair ξ u) → p ∈ h') ∧
               (∀ p ∈ h', p ∈ h ∧ ∃ ξ ∈ β, ∃ u ∈ α, p = ZFSet.pair ξ u)) := by
  have hT := TransitiveModel.trans (M := M)
  have hRestrChar : ∀ {h β h' : ZFSet.{u}}, ZFSet.IsFunc α α h → β ∈ α →
      (restrict h β = h' ↔
        (∀ p ∈ h, (∃ ξ ∈ β, ∃ u ∈ α, p = ZFSet.pair ξ u) → p ∈ h') ∧
        (∀ p ∈ h', p ∈ h ∧ ∃ ξ ∈ β, ∃ u ∈ α, p = ZFSet.pair ξ u)) := fun hhF _ => by
    constructor
    · rintro rfl
      refine ⟨fun p hp ⟨ξ, hξ, u, _, hpEq⟩ =>
          mem_restrict.mpr ⟨hp, ξ, hξ, u, hpEq⟩,
        fun p hp => ?_⟩
      obtain ⟨hph, ξ, hξ, u, rfl⟩ := mem_restrict.mp hp
      exact ⟨hph, ξ, hξ, u, (ZFSet.pair_mem_prod.mp (hhF.1 hph)).2, rfl⟩
    · rintro ⟨h1, h2⟩; ext p; rw [mem_restrict]
      constructor
      · rintro ⟨hph, ξ, hξ, u, rfl⟩
        exact h1 _ hph ⟨ξ, hξ, u, (ZFSet.pair_mem_prod.mp (hhF.1 hph)).2, rfl⟩
      · intro hph'
        obtain ⟨hph, ξ, hξ, u, _, rfl⟩ := h2 p hph'
        exact ⟨hph, ξ, hξ, u, rfl⟩
  have hExtChar : ∀ {h β : ZFSet.{u}}, h ∈ M → ZFSet.IsFunc α α h →
      (β ∈ apply S (zeroExt κ α h) ↔
        ∃ f ∈ funsIn M κ κ, (∀ p ∈ h, p ∈ f) ∧
          (∀ p ∈ f, p ∈ h ∨ ∃ ξ ∈ κ, ξ ∉ α ∧ ∃ z ∈ κ, z = ∅ ∧ p = ZFSet.pair ξ z) ∧
          ∃ y ∈ TransitiveModel.powersetIn M κ, ZFSet.pair f y ∈ S ∧ β ∈ y) := by
    intro h β hhM hhF
    obtain ⟨hExtFuns, _, hExtUniq⟩ := zeroExt_props hκM hκOrd h0κ hακ hhM hhF
    constructor
    · intro hβS
      have hpS := pair_apply_mem (isFunction_of_isFunc hSys.1)
        ((dom_eq_of_isFunc hSys.1).symm ▸ hExtFuns)
      have hyP := (ZFSet.pair_mem_prod.mp (hSys.1.1 hpS)).2
      obtain ⟨_, h1, h2⟩ := (hExtUniq (zeroExt κ α h)).mp rfl
      exact ⟨zeroExt κ α h, hExtFuns, h1, fun p hp => (h2 p hp).imp id fun ⟨ξ, hξ, hξn, hp'⟩ =>
        ⟨ξ, hξ, hξn, ∅, h0κ, rfl, hp'⟩, apply S (zeroExt κ α h), hyP, hpS, hβS⟩
    · rintro ⟨f, hfFuns, h1, h2, y, _, hfy, hβy⟩
      have hfEq : f = zeroExt κ α h := (hExtUniq f).mpr ⟨((mem_funsIn hκM hκM).mp hfFuns).2, h1,
        fun p hp => (h2 p hp).imp id fun ⟨ξ, hξ, hξn, _, _, rfl, hp'⟩ => ⟨ξ, hξ, hξn, hp'⟩⟩
      subst hfEq
      have hyEq : y = apply S (zeroExt κ α h) :=
        (apply_eq_of_mem (isFunction_of_isFunc hSys.1) hfy).symm
      exact hyEq ▸ hβy
  refine exists_congr fun h => exists_congr fun D => and_congr_right fun hqEq => ?_
  have hhM : h ∈ M := hT (hT (hqEq ▸ hqM) (ZFSet.mem_insert _ _)) (ZFSet.mem_singleton.mpr rfl)
  refine and_congr_right fun hhF => and_congr_right fun hDClub =>
    forall_congr' fun β => imp_congr_right fun hβD => ?_
  rw [hExtChar hhM hhF]
  refine imp_congr_right fun _ => ?_
  have hβdom : β ∈ dom r := hrDom (hDClub.1 hβD)
  have hβp : ZFSet.pair β (apply r β) ∈ r := pair_apply_mem hrFunc hβdom
  constructor
  · intro hne
    exact ⟨apply r β, mem_ran.mpr ⟨β, hβp⟩, hβp,
      fun heq => hne ((hRestrChar hhF (hDClub.1 hβD)).mpr heq)⟩
  · rintro ⟨h', _, hβh', hne⟩ heq
    have hh'Eq : h' = apply r β := (apply_eq_of_mem hrFunc hβh').symm
    exact hne ((hRestrChar hhF (hDClub.1 hβD)).mp (heq.trans hh'Eq.symm))

/-- `PureDelta0` predicate for the transfinite recursion step defining the guessing sequence `g`. -/
private theorem pureDelta0_guessStep :
    -- `0=p, 1=α, 2=r, 3=κ, 4=S, 5=F, 6=P, 7=Lθ, 8=Oθ`
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∃ q ∈ ρ 7,
        (∃ h D, q = ZFSet.pair h D ∧ ZFSet.IsFunc (ρ 1) (ρ 1) h ∧ IsClubInAt (ρ 1) D ∧
          ∀ β ∈ D,
            (∃ f ∈ ρ 5, (∀ p ∈ h, p ∈ f) ∧
                (∀ p ∈ f, p ∈ h ∨ ∃ ξ ∈ ρ 3, ξ ∉ ρ 1 ∧ ∃ z ∈ ρ 3, z = ∅ ∧ p = ZFSet.pair ξ z) ∧
                ∃ y ∈ ρ 6, ZFSet.pair f y ∈ ρ 4 ∧ β ∈ y) →
            ∃ h' ∈ ran (ρ 2), ZFSet.pair β h' ∈ ρ 2 ∧
              ¬ ((∀ p ∈ h, (∃ ξ ∈ β, ∃ u ∈ ρ 1, p = ZFSet.pair ξ u) → p ∈ h') ∧
                 (∀ p ∈ h', p ∈ h ∧ ∃ ξ ∈ β, ∃ u ∈ ρ 1, p = ZFSet.pair ξ u))) ∧
        (∀ q' ∈ ρ 7, ZFSet.pair q' q ∈ ρ 8 →
          ¬ (∃ h D, q' = ZFSet.pair h D ∧ ZFSet.IsFunc (ρ 1) (ρ 1) h ∧ IsClubInAt (ρ 1) D ∧
            ∀ β ∈ D,
              (∃ f ∈ ρ 5, (∀ p ∈ h, p ∈ f) ∧
                  (∀ p ∈ f, p ∈ h ∨ ∃ ξ ∈ ρ 3, ξ ∉ ρ 1 ∧ ∃ z ∈ ρ 3, z = ∅ ∧ p = ZFSet.pair ξ z) ∧
                  ∃ y ∈ ρ 6, ZFSet.pair f y ∈ ρ 4 ∧ β ∈ y) →
              ∃ h' ∈ ran (ρ 2), ZFSet.pair β h' ∈ ρ 2 ∧
                ¬ ((∀ p ∈ h, (∃ ξ ∈ β, ∃ u ∈ ρ 1, p = ZFSet.pair ξ u) → p ∈ h') ∧
                   (∀ p ∈ h', p ∈ h ∧ ∃ ξ ∈ β, ∃ u ∈ ρ 1, p = ZFSet.pair ξ u)))) ∧
        ∃ h D, q = ZFSet.pair h D ∧ ρ 0 ∈ h) ∨
      ((∀ q ∈ ρ 7,
        ¬ (∃ h D, q = ZFSet.pair h D ∧ ZFSet.IsFunc (ρ 1) (ρ 1) h ∧ IsClubInAt (ρ 1) D ∧
          ∀ β ∈ D,
            (∃ f ∈ ρ 5, (∀ p ∈ h, p ∈ f) ∧
                (∀ p ∈ f, p ∈ h ∨ ∃ ξ ∈ ρ 3, ξ ∉ ρ 1 ∧ ∃ z ∈ ρ 3, z = ∅ ∧ p = ZFSet.pair ξ z) ∧
                ∃ y ∈ ρ 6, ZFSet.pair f y ∈ ρ 4 ∧ β ∈ y) →
            ∃ h' ∈ ran (ρ 2), ZFSet.pair β h' ∈ ρ 2 ∧
              ¬ ((∀ p ∈ h, (∃ ξ ∈ β, ∃ u ∈ ρ 1, p = ZFSet.pair ξ u) → p ∈ h') ∧
                 (∀ p ∈ h', p ∈ h ∧ ∃ ξ ∈ β, ∃ u ∈ ρ 1, p = ZFSet.pair ξ u)))) ∧
       ∃ ξ ∈ ρ 1, ∃ z ∈ ρ 3, z = ∅ ∧ ρ 0 = ZFSet.pair ξ z)) := by
  let shCand : ℕ → ℕ
    | 0 => 0 | 1 => 2 | 2 => 3 | 3 => 4 | 4 => 5 | 5 => 6 | _ => 7
  let shCand' : ℕ → ℕ
    | 0 => 0 | 1 => 3 | 2 => 4 | 3 => 5 | 4 => 6 | 5 => 7 | _ => 8
  have hCandRaw := pureDelta0_isCandAt.reindex shCand
  have hCandRaw' := pureDelta0_isCandAt.reindex shCand'
  have hMinCand := PureDelta0.bex 7 (hCandRaw.and
    ((PureDelta0.ball 8 ((PureDelta0.pair_mem 0 1 10).imp hCandRaw'.not)).and
      (PureDelta0.bex_pair 0 (PureDelta0.mem 3 1))))
  have hNoCand := (PureDelta0.ball 7 hCandRaw.not).and
    (PureDelta0.bex 1 (PureDelta0.bex 4 ((PureDelta0.isEmpty 0).and (PureDelta0.isPair 1 0 2))))
  exact hMinCand.or hNoCand

/-- Existence of the `<_L`-minimal guessing sequence `g ∈ M` along `κ` using a stage `lStage θ₀`
containing `κ, S, funsIn M κ κ, powersetIn M κ, powersetIn M (prod κ κ)`. -/
private theorem diamondStat_guess_exists (hProp : SatisfiesAxLProp M)
    {κ S : ZFSet.{u}} (hκM : κ ∈ M) (hReg : IsRegularUncountableIn M κ)
    (hSM : S ∈ M) (hSys : IsStationarySystemIn M κ S) :
    ∃ (θ₀ : Ordinal.{u}) (g : ZFSet.{u}),
      Order.IsSuccLimit θ₀ ∧ Ordinal.omega0.{u} < θ₀ ∧
      θ₀.toZFSet ∈ M ∧ lStage θ₀ ∈ M ∧ lOrder θ₀ ∈ M ∧
      κ ∈ lStage θ₀ ∧ S ∈ lStage θ₀ ∧ funsIn M κ κ ∈ lStage θ₀ ∧
      TransitiveModel.powersetIn M κ ∈ lStage θ₀ ∧
      TransitiveModel.powersetIn M (ZFSet.prod κ κ) ∈ lStage θ₀ ∧
      g ∈ M ∧
      ZFSet.IsFunc κ (TransitiveModel.powersetIn M (ZFSet.prod κ κ)) g ∧
      (∀ α ∈ κ, ZFSet.IsFunc α α (apply g α)) ∧
      (∀ α ∈ κ, ∀ h D, ZFSet.pair h D ∈ lStage θ₀ →
        IsCandAt κ S α (restrict g α) (ZFSet.pair h D) →
        (∀ q' ∈ lStage θ₀, ZFSet.pair q' (ZFSet.pair h D) ∈ lOrder θ₀ →
          ¬ IsCandAt κ S α (restrict g α) q') →
        apply g α = h) := by
  have hT := TransitiveModel.trans (M := M)
  have hκOrd : ZFSet.IsOrdinal κ := hReg.1.1
  have h0κ : (∅ : ZFSet.{u}) ∈ κ := hκOrd.isTransitive _ hReg.2.1 ZFSet.omega_zero
  have hFunsM : funsIn M κ κ ∈ M := funsIn_mem hκM hκM
  have hPowκM : TransitiveModel.powersetIn M κ ∈ M := TransitiveModel.powersetIn_mem hκM
  have hProdM : ZFSet.prod κ κ ∈ M := TransitiveModel.prod_mem hκM hκM
  have hPowProdM : TransitiveModel.powersetIn M (ZFSet.prod κ κ) ∈ M :=
    TransitiveModel.powersetIn_mem hProdM
  let A₀ := insert κ (insert S (insert (funsIn M κ κ)
    (insert (TransitiveModel.powersetIn M κ)
      (insert (TransitiveModel.powersetIn M (ZFSet.prod κ κ)) (∅ : ZFSet.{u})))))
  have hA₀M : A₀ ∈ M := TransitiveModel.insert_mem hκM (TransitiveModel.insert_mem hSM
    (TransitiveModel.insert_mem hFunsM (TransitiveModel.insert_mem hPowκM
      (TransitiveModel.insert_mem hPowProdM (TransitiveModel.empty_mem M)))))
  obtain ⟨θ₀, hθ₀Lim, hθ₀Om, hθ₀M, hLθ₀M, hOθ₀M, hA₀L⟩ := exists_limit_lStage_mem hProp hA₀M
  have hTr := isTransitive_lStage θ₀
  have hκL : κ ∈ lStage θ₀ := hTr _ hA₀L (ZFSet.mem_insert _ _)
  have hSL : S ∈ lStage θ₀ := hTr _ hA₀L (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))
  have hFunsL : funsIn M κ κ ∈ lStage θ₀ := hTr _ hA₀L
    (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)))
  have hPowκL : TransitiveModel.powersetIn M κ ∈ lStage θ₀ := hTr _ hA₀L
    (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))))
  have hPowProdL : TransitiveModel.powersetIn M (ZFSet.prod κ κ) ∈ lStage θ₀ := hTr _ hA₀L
    (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)))))
  let l := [κ, S, funsIn M κ κ, TransitiveModel.powersetIn M κ, lStage θ₀, lOrder θ₀]
  have hl : ∀ z ∈ l, z ∈ M := fun z hz => by
    simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl | rfl | rfl | rfl <;> assumption
  obtain ⟨hGM, hGDef⟩ := sep_wfRec_mem_and_def pureDelta0_guessStep hProdM l hl
  let G (α r : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.sep (fun p =>
      (∃ q ∈ lStage θ₀,
        (∃ h D, q = ZFSet.pair h D ∧ ZFSet.IsFunc α α h ∧ IsClubInAt α D ∧
          ∀ β ∈ D,
            (∃ f ∈ funsIn M κ κ, (∀ p' ∈ h, p' ∈ f) ∧
                (∀ p' ∈ f, p' ∈ h ∨ ∃ ξ ∈ κ, ξ ∉ α ∧ ∃ z ∈ κ, z = ∅ ∧ p' = ZFSet.pair ξ z) ∧
                ∃ y ∈ TransitiveModel.powersetIn M κ, ZFSet.pair f y ∈ S ∧ β ∈ y) →
            ∃ h' ∈ ran r, ZFSet.pair β h' ∈ r ∧
              ¬ ((∀ p' ∈ h, (∃ ξ ∈ β, ∃ u ∈ α, p' = ZFSet.pair ξ u) → p' ∈ h') ∧
                 (∀ p' ∈ h', p' ∈ h ∧ ∃ ξ ∈ β, ∃ u ∈ α, p' = ZFSet.pair ξ u))) ∧
        (∀ q' ∈ lStage θ₀, ZFSet.pair q' q ∈ lOrder θ₀ →
          ¬ (∃ h D, q' = ZFSet.pair h D ∧ ZFSet.IsFunc α α h ∧ IsClubInAt α D ∧
            ∀ β ∈ D,
              (∃ f ∈ funsIn M κ κ, (∀ p' ∈ h, p' ∈ f) ∧
                  (∀ p' ∈ f, p' ∈ h ∨ ∃ ξ ∈ κ, ξ ∉ α ∧ ∃ z ∈ κ, z = ∅ ∧ p' = ZFSet.pair ξ z) ∧
                  ∃ y ∈ TransitiveModel.powersetIn M κ, ZFSet.pair f y ∈ S ∧ β ∈ y) →
              ∃ h' ∈ ran r, ZFSet.pair β h' ∈ r ∧
                ¬ ((∀ p' ∈ h, (∃ ξ ∈ β, ∃ u ∈ α, p' = ZFSet.pair ξ u) → p' ∈ h') ∧
                   (∀ p' ∈ h', p' ∈ h ∧ ∃ ξ ∈ β, ∃ u ∈ α, p' = ZFSet.pair ξ u)))) ∧
        ∃ h D, q = ZFSet.pair h D ∧ p ∈ h) ∨
      ((∀ q ∈ lStage θ₀,
        ¬ (∃ h D, q = ZFSet.pair h D ∧ ZFSet.IsFunc α α h ∧ IsClubInAt α D ∧
          ∀ β ∈ D,
            (∃ f ∈ funsIn M κ κ, (∀ p' ∈ h, p' ∈ f) ∧
                (∀ p' ∈ f, p' ∈ h ∨ ∃ ξ ∈ κ, ξ ∉ α ∧ ∃ z ∈ κ, z = ∅ ∧ p' = ZFSet.pair ξ z) ∧
                ∃ y ∈ TransitiveModel.powersetIn M κ, ZFSet.pair f y ∈ S ∧ β ∈ y) →
            ∃ h' ∈ ran r, ZFSet.pair β h' ∈ r ∧
              ¬ ((∀ p' ∈ h, (∃ ξ ∈ β, ∃ u ∈ α, p' = ZFSet.pair ξ u) → p' ∈ h') ∧
                 (∀ p' ∈ h', p' ∈ h ∧ ∃ ξ ∈ β, ∃ u ∈ α, p' = ZFSet.pair ξ u)))) ∧
       ∃ ξ ∈ α, ∃ z ∈ κ, z = ∅ ∧ p = ZFSet.pair ξ z)) (ZFSet.prod κ κ)
  let g := wfRecGraph G κ
  have hgM : g ∈ M := wfRecGraph_mem hGM hGDef hκM
  have hgFunc : ZFSet.IsFunc κ (TransitiveModel.powersetIn M (ZFSet.prod κ κ)) g := by
    refine ⟨fun p hp => ?_, fun α hα => ?_⟩
    · obtain ⟨α, hα, rfl⟩ := mem_wfRecGraph.mp hp
      have hValM : wfRec G α ∈ M := wfRec_mem hGM hGDef (hT hκM hα)
      have hValSub : wfRec G α ⊆ ZFSet.prod κ κ := by
        rw [wfRec_eq]; exact fun _ hx => (ZFSet.mem_sep.mp hx).1
      exact ZFSet.pair_mem_prod.mpr
        ⟨hα, (TransitiveModel.mem_powersetIn hProdM).mpr ⟨hValM, hValSub⟩⟩
    · refine ⟨wfRec G α, mem_wfRecGraph.mpr ⟨α, hα, rfl⟩, fun y hy => ?_⟩
      obtain ⟨_, _, hp⟩ := mem_wfRecGraph.mp hy; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
  have hgApp (α : ZFSet.{u}) (hα : α ∈ κ) : apply g α = wfRec G α :=
    apply_eq_of_mem (isFunction_of_isFunc hgFunc) (mem_wfRecGraph.mpr ⟨α, hα, rfl⟩)
  have hRestrEq (α : ZFSet.{u}) (hα : α ∈ κ) : restrict g α = wfRecGraph G α := by
    ext p
    constructor
    · intro hp
      obtain ⟨hpg, x, hxα, y, rfl⟩ := mem_restrict.mp hp
      obtain ⟨_, _, hpEq⟩ := mem_wfRecGraph.mp hpg
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpEq
      exact mem_wfRecGraph.mpr ⟨x, hxα, rfl⟩
    · intro hp
      obtain ⟨x, hxα, rfl⟩ := mem_wfRecGraph.mp hp
      exact mem_restrict.mpr
        ⟨mem_wfRecGraph.mpr ⟨x, hκOrd.isTransitive _ hα hxα, rfl⟩, x, hxα, wfRec G x, rfl⟩
  have hWO : IsStrictWellOrder (lStage θ₀) (lOrder θ₀) := isStrictWellOrder_lOrder θ₀
  have hGSpec : ∀ α ∈ κ,
      (∃ h D, ZFSet.pair h D ∈ lStage θ₀ ∧ IsCandAt κ S α (restrict g α) (ZFSet.pair h D) ∧
        (∀ q' ∈ lStage θ₀, ZFSet.pair q' (ZFSet.pair h D) ∈ lOrder θ₀ →
          ¬ IsCandAt κ S α (restrict g α) q') ∧
        apply g α = h) ∨
      ((∀ q ∈ lStage θ₀, ¬ IsCandAt κ S α (restrict g α) q) ∧ apply g α = constZero α) := by
    intro α hα
    have hrFunc : IsFunction (restrict g α) := isFunction_restrict (isFunction_of_isFunc hgFunc)
    have hrDom : α ⊆ dom (restrict g α) := by
      rw [dom_restrict, dom_eq_of_isFunc hgFunc]
      exact fun x hx => ZFSet.mem_inter.mpr ⟨hκOrd.isTransitive _ hα hx, hx⟩
    by_cases hex : ∃ q ∈ lStage θ₀, IsCandAt κ S α (restrict g α) q
    · -- Take the `lOrder θ₀`-least candidate `q₀ ∈ lStage θ₀`.
      let SSub : Set { x // x ∈ lStage θ₀ } := { x | IsCandAt κ S α (restrict g α) x.val }
      have hne : SSub.Nonempty := let ⟨q, h1, h2⟩ := hex; ⟨⟨q, h1⟩, h2⟩
      let q₀Sub := hWO.2.2.2.2.min SSub hne
      have hq₀L : q₀Sub.val ∈ lStage θ₀ := q₀Sub.property
      have hq₀C : IsCandAt κ S α (restrict g α) q₀Sub.val := hWO.2.2.2.2.min_mem SSub hne
      have hq₀Min : ∀ q' ∈ lStage θ₀, IsCandAt κ S α (restrict g α) q' →
          ZFSet.pair q' q₀Sub.val ∉ lOrder θ₀ := fun q' hq'L hq'C =>
        hWO.2.2.2.2.not_lt_min SSub (x := ⟨q', hq'L⟩) hq'C
      obtain ⟨h₀, D₀, hq₀Eq, hh₀F, hD₀C, hCand₀⟩ := hq₀C
      have hp₀L : ZFSet.pair h₀ D₀ ∈ lStage θ₀ := hq₀Eq ▸ hq₀L
      have hp₀Min : ∀ q' ∈ lStage θ₀, IsCandAt κ S α (restrict g α) q' →
          ZFSet.pair q' (ZFSet.pair h₀ D₀) ∉ lOrder θ₀ := fun q' hq'L hq'C =>
        hq₀Eq ▸ hq₀Min q' hq'L hq'C
      left
      refine ⟨h₀, D₀, hp₀L, ⟨h₀, D₀, rfl, hh₀F, hD₀C, hCand₀⟩,
        fun q' hq'L hlt hq'C => hp₀Min q' hq'L hq'C hlt, ?_⟩
      rw [hgApp α hα, wfRec_eq, ← hRestrEq α hα]
      ext p; simp only [G, ZFSet.mem_sep]
      constructor
      · rintro ⟨_, ⟨q, hqL, hqRaw, hqMinRaw, h, D, hqEq, hph⟩ | ⟨hNone, _⟩⟩
        · have hqC : IsCandAt κ S α (restrict g α) q :=
            (isCandAt_iff_raw hκM hκOrd h0κ hSys hα hrFunc hrDom (hT hLθ₀M hqL)).mpr hqRaw
          have hqEq0 : q = ZFSet.pair h₀ D₀ := by
            by_contra hne'
            rcases hWO.2.2.2.1 q hqL (ZFSet.pair h₀ D₀) hp₀L with hlt | heq | hgt
            · exact hp₀Min q hqL hqC hlt
            · exact hne' heq
            · exact hqMinRaw _ hp₀L hgt ((isCandAt_iff_raw hκM hκOrd h0κ hSys hα hrFunc hrDom
                (hT hLθ₀M hp₀L)).mp ⟨h₀, D₀, rfl, hh₀F, hD₀C, hCand₀⟩)
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hqEq.symm.trans hqEq0)
          exact hph
        · exact (hNone _ hp₀L ((isCandAt_iff_raw hκM hκOrd h0κ hSys hα hrFunc hrDom
            (hT hLθ₀M hp₀L)).mp ⟨h₀, D₀, rfl, hh₀F, hD₀C, hCand₀⟩)).elim
      · intro hph₀
        have hpProd : p ∈ ZFSet.prod κ κ := by
          obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hh₀F.1 hph₀)
          exact ZFSet.pair_mem_prod.mpr ⟨hκOrd.isTransitive _ hα ha, hκOrd.isTransitive _ hα hb⟩
        refine ⟨hpProd, Or.inl ⟨ZFSet.pair h₀ D₀, hp₀L,
          (isCandAt_iff_raw hκM hκOrd h0κ hSys hα hrFunc hrDom (hT hLθ₀M hp₀L)).mp
            ⟨h₀, D₀, rfl, hh₀F, hD₀C, hCand₀⟩,
          fun q' hq'L hlt hq'Raw => hp₀Min q' hq'L
            ((isCandAt_iff_raw hκM hκOrd h0κ hSys hα hrFunc hrDom (hT hLθ₀M hq'L)).mpr hq'Raw) hlt,
          h₀, D₀, rfl, hph₀⟩⟩
    · right
      have hNone : ∀ q ∈ lStage θ₀, ¬ IsCandAt κ S α (restrict g α) q := fun q hqL hqC =>
        hex ⟨q, hqL, hqC⟩
      refine ⟨hNone, ?_⟩
      rw [hgApp α hα, wfRec_eq, ← hRestrEq α hα]
      ext p; simp only [G, constZero, ZFSet.mem_sep]
      constructor
      · rintro ⟨_, ⟨q, hqL, hqRaw, _⟩ | ⟨_, ξ, hξα, _, _, rfl, rfl⟩⟩
        · exact (hNone q hqL ((isCandAt_iff_raw hκM hκOrd h0κ hSys hα hrFunc hrDom
            (hT hLθ₀M hqL)).mpr hqRaw)).elim
        · have h0α : (∅ : ZFSet.{u}) ∈ α := by
            have h0Ord : ZFSet.IsOrdinal (∅ : ZFSet.{u}) :=
              Ordinal.toZFSet_zero ▸ ZFSet.isOrdinal_toZFSet 0
            rcases ZFSet.IsOrdinal.mem_trichotomous h0Ord (hκOrd.mem hα) with hlt | heq | hgt
            · exact hlt
            · exact (ZFSet.notMem_empty ξ (heq ▸ hξα)).elim
            · exact (ZFSet.notMem_empty _ hgt).elim
          exact ⟨ZFSet.pair_mem_prod.mpr ⟨hξα, h0α⟩, ξ, hξα, rfl⟩
      · rintro ⟨_, ξ, hξα, rfl⟩
        exact ⟨ZFSet.pair_mem_prod.mpr ⟨hκOrd.isTransitive _ hα hξα, h0κ⟩,
          Or.inr ⟨fun q hqL hqRaw => hNone q hqL
            ((isCandAt_iff_raw hκM hκOrd h0κ hSys hα hrFunc hrDom (hT hLθ₀M hqL)).mpr hqRaw),
            ξ, hξα, ∅, h0κ, rfl, rfl⟩⟩
  refine ⟨θ₀, g, hθ₀Lim, hθ₀Om, hθ₀M, hLθ₀M, hOθ₀M, hκL, hSL, hFunsL, hPowκL, hPowProdL,
    hgM, hgFunc, fun α hα => ?_, fun α hα h D hqL hCand hMin => ?_⟩
  · rcases hGSpec α hα with ⟨h, D, _, ⟨h', D', hp, hhF, _⟩, _, hEq⟩ | ⟨_, hEq⟩
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact hEq ▸ hhF
    · exact hEq ▸ isFunc_constZero (hκOrd.mem hα)
  · rcases hGSpec α hα with ⟨h', D', hq'L, hCand', hMin', hEq⟩ | ⟨hNone, _⟩
    · have hqEq : ZFSet.pair h' D' = ZFSet.pair h D := by
        by_contra hne
        rcases hWO.2.2.2.1 _ hq'L _ hqL with hlt | heq | hgt
        · exact hMin _ hq'L hlt hCand'
        · exact hne heq
        · exact hMin' _ hqL hgt hCand
      exact hEq.trans (ZFSet.pair_inj.mp hqEq).1
    · exact (hNone _ hqL hCand).elim

/-! ## Section 5: Skolem-Hull Club `E ⊆ κ` for Regular Uncountable `κ` -/

private theorem pureDelta0_skolemStep_elem_ds :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ c ∈ ρ 6, ∃ s ∈ ρ 3, (∀ p ∈ s, ∃ k v, p = ZFSet.pair k v ∧ v ∈ ρ 5) ∧
        (∃ s' ∈ ρ 3, IsConsFinSeq (ρ 7) (ρ 1) (ρ 0) s s' ∧ ZFSet.pair c s' ∈ ρ 4) ∧
        (∀ x' ∈ ρ 1, ZFSet.pair x' (ρ 0) ∈ ρ 2 →
          ∀ s' ∈ ρ 3, IsConsFinSeq (ρ 7) (ρ 1) x' s s' → ZFSet.pair c s' ∉ ρ 4)) :=
  PureDelta0.bex 6 (PureDelta0.bex 4
    ((PureDelta0.ball 0 (PureDelta0.bex_pair 0 (PureDelta0.mem 0 10))).and
      ((PureDelta0.bex 5 ((pureDelta0_isConsFinSeq 10 4 3 1 0).and (PureDelta0.pair_mem 2 0 7))).and
       (PureDelta0.ball 3 ((PureDelta0.pair_mem 0 3 5).imp
        (PureDelta0.ball 6 ((pureDelta0_isConsFinSeq 11 5 1 2 0).imp
          (PureDelta0.pair_mem 3 0 8).not)))))))

private theorem pureDelta0_skolemRecStep_ds :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (ρ 1 = ∅ ∧ ρ 0 ∈ ρ 7) ∨
      (∃ m ∈ ρ 1, ρ 1 = insert m m ∧ ∃ Y ∈ ran (ρ 2), ZFSet.pair m Y ∈ ρ 2 ∧
        (ρ 0 ∈ Y ∨
         (∃ c ∈ ρ 8, ∃ s ∈ ρ 5, (∀ p ∈ s, ∃ j v, p = ZFSet.pair j v ∧ v ∈ Y) ∧
           (∃ s' ∈ ρ 5, IsConsFinSeq (ρ 9) (ρ 3) (ρ 0) s s' ∧ ZFSet.pair c s' ∈ ρ 6) ∧
           (∀ x' ∈ ρ 3, ZFSet.pair x' (ρ 0) ∈ ρ 4 →
             ∀ s' ∈ ρ 5, IsConsFinSeq (ρ 9) (ρ 3) x' s s' → ZFSet.pair c s' ∉ ρ 6))))) := by
  let shift : ℕ → ℕ
    | 0 => 2 | 1 => 5 | 2 => 6 | 3 => 7 | 4 => 8 | 5 => 0 | 6 => 10 | _ => 11
  exact ((PureDelta0.isEmpty 1).and (PureDelta0.mem 0 7)).or
    (PureDelta0.bex 1 ((PureDelta0.isSucc 0 2).and
      (PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 1 0 4).and
        ((PureDelta0.mem 2 0).or (pureDelta0_skolemStep_elem_ds.reindex shift))))))

/-- Definability of `skolemHull A R` as a binary relation `(Y, H)` in `M` for fixed `A, R ∈ M`. -/
private theorem definable2_skolemHull_ds (hAx : SatisfiesAxLProp M) {A R : ZFSet.{u}}
    (hAM : A ∈ M) (hRM : R ∈ M) :
    Definable2 M (fun Y H => Y ⊆ A ∧ H = skolemHull A R Y) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hC : codedFormulas.{u} ∈ M := (condensation_class TransitiveModel.trans hAx).2.1
  obtain ⟨hFM, hSM⟩ := finSeqs_and_satRel_mem hAx hAM
  have hPAM : TransitiveModel.powersetIn M A ∈ M := TransitiveModel.powersetIn_mem hAM
  have hBody : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ 1 ⊆ ρ 3 ∧ ZFSet.IsFunc (ρ 8) (ρ 9) (ρ 0) ∧ ZFSet.pair ∅ (ρ 1) ∈ ρ 0 ∧
      (∀ n ∈ ρ 8, ∀ Z ∈ ran (ρ 0), ZFSet.pair n Z ∈ ρ 0 →
        ∀ Z' ∈ ran (ρ 0), ZFSet.pair (insert n n) Z' ∈ ρ 0 →
          (∀ x ∈ Z', x ∈ ρ 3 ∧ (x ∈ Z ∨
            (∃ c ∈ ρ 7, ∃ s ∈ ρ 5, (∀ p ∈ s, ∃ k v, p = ZFSet.pair k v ∧ v ∈ Z) ∧
              (∃ s' ∈ ρ 5, IsConsFinSeq (ρ 8) (ρ 3) x s s' ∧ ZFSet.pair c s' ∈ ρ 6) ∧
              (∀ x' ∈ ρ 3, ZFSet.pair x' x ∈ ρ 4 →
                ∀ s' ∈ ρ 5, IsConsFinSeq (ρ 8) (ρ 3) x' s s' → ZFSet.pair c s' ∉ ρ 6)))) ∧
          (∀ x ∈ Z, x ∈ Z') ∧
          (∀ x ∈ ρ 3,
            (∃ c ∈ ρ 7, ∃ s ∈ ρ 5, (∀ p ∈ s, ∃ k v, p = ZFSet.pair k v ∧ v ∈ Z) ∧
              (∃ s' ∈ ρ 5, IsConsFinSeq (ρ 8) (ρ 3) x s s' ∧ ZFSet.pair c s' ∈ ρ 6) ∧
              (∀ x' ∈ ρ 3, ZFSet.pair x' x ∈ ρ 4 →
                ∀ s' ∈ ρ 5, IsConsFinSeq (ρ 8) (ρ 3) x' s s' → ZFSet.pair c s' ∉ ρ 6)) →
            x ∈ Z')) ∧
      (∀ x ∈ ρ 2, ∃ Z ∈ ran (ρ 0), x ∈ Z) ∧ (∀ Z ∈ ran (ρ 0), ∀ x ∈ Z, x ∈ ρ 2)) := by
    have hPair0 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ZFSet.pair ∅ (ρ 1) ∈ ρ 0) :=
      (PureDelta0.bex_pair_mem 0 ((PureDelta0.isEmpty 1).and (PureDelta0.eq 0 3))).of_iff fun ρ =>
        ⟨fun ⟨a, b, hab, ha, hb⟩ => by
          simp only [envCons_zero, envCons_succ] at ha hb; rw [ha, hb] at hab; exact hab,
         fun h => ⟨∅, ρ 1, h, rfl, rfl⟩⟩
    have hPairSucc : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ZFSet.pair (insert (ρ 2) (ρ 2)) (ρ 0) ∈ ρ 3) :=
      (PureDelta0.bex_pair_mem 3 ((PureDelta0.isSucc 4 1).and (PureDelta0.eq 0 2))).of_iff fun ρ =>
        ⟨fun ⟨a, b, hab, ha, hb⟩ => by
          simp only [envCons_zero, envCons_succ] at ha hb; rw [ha, hb] at hab; exact hab,
         fun h => ⟨insert (ρ 2) (ρ 2), ρ 0, h, rfl, rfl⟩⟩
    let shStep : ℕ → ℕ
      | 0 => 0 | 1 => 7 | 2 => 8 | 3 => 9 | 4 => 10 | 5 => 2 | 6 => 11 | _ => 12
    have hStepEq :=
      (PureDelta0.ball 0 ((PureDelta0.mem 0 7).and
        ((PureDelta0.mem 0 2).or (pureDelta0_skolemStep_elem_ds.reindex shStep)))).and
      ((PureDelta0.ball 1 (PureDelta0.mem 0 1)).and
       (PureDelta0.ball 6
         ((pureDelta0_skolemStep_elem_ds.reindex shStep).imp (PureDelta0.mem 0 1))))
    have hRec := PureDelta0.ball 8 (PureDelta0.ball_ran 1
      ((PureDelta0.pair_mem 1 0 2).imp (PureDelta0.ball_ran 2 (hPairSucc.imp hStepEq))))
    have hUnion := (PureDelta0.ball 2 (PureDelta0.bex_ran 1 (PureDelta0.mem 1 0))).and
      (PureDelta0.ball_ran 0 (PureDelta0.ball 0 (PureDelta0.mem 0 4)))
    exact (PureDelta0.subset 1 3).and ((PureDelta0.isFunc 8 9 0).and
      (hPair0.and (hRec.and hUnion)))
  let l := [A, R, finSeqs A, satRel A, codedFormulas, ZFSet.omega, TransitiveModel.powersetIn M A]
  have hl : ∀ z ∈ l, z ∈ M := fun z hz => by
    simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption
  refine (DefinablePred.ex (M := M) (hBody.toDefinable3 l hl)).of_iff fun ρ hρ => ?_
  simp only [l, envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
  constructor
  · rintro ⟨seq, _, hYA, hFunc, h0, hStep, hU1, hU2⟩
    have hAgree : ∀ n : ℕ, ZFSet.pair (zfNat.{u} n)
        (wfRec (skolemRecStep A R (finSeqs A) (satRel A) (ρ 0)) (zfNat.{u} n)) ∈ seq := by
      intro n; induction n with
      | zero => rw [skolemRecStep_wfRec_zero hYA]; exact h0
      | succ n ih =>
        obtain ⟨Z', hZ'mem, _⟩ := hFunc.2 (zfNat (n + 1)) (zfNat_mem_omega (n + 1))
        obtain ⟨h1, h2, h3⟩ := hStep (zfNat n) (zfNat_mem_omega n) _ (mem_ran.mpr ⟨_, ih⟩) ih
          Z' (mem_ran.mpr ⟨_, hZ'mem⟩) hZ'mem
        have hZ'Eq : Z' = wfRec (skolemRecStep A R (finSeqs A) (satRel A) (ρ 0))
            (zfNat.{u} (n + 1)) := by
          rw [skolemRecStep_wfRec_succ]; ext x
          simp only [skolemStep, ZFSet.mem_union, ZFSet.mem_sep]
          exact ⟨fun hx => (h1 x hx).2.imp id fun h => ⟨(h1 x hx).1, h⟩,
            fun h => h.elim (h2 x) fun ⟨hxA, hWit⟩ => h3 x hxA hWit⟩
        exact hZ'Eq ▸ hZ'mem
    refine ⟨hYA, ?_⟩
    ext x; rw [skolemHull_mem_iff]
    constructor
    · intro hx
      obtain ⟨Z, hZran, hxZ⟩ := hU1 x hx
      obtain ⟨k, hkZ⟩ := mem_ran.mp hZran
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hFunc.1 hkZ)).1
      have hZEq : Z = wfRec (skolemRecStep A R (finSeqs A) (satRel A) (ρ 0)) (zfNat.{u} n) :=
        (isFunction_of_isFunc hFunc).2 (zfNat n) Z _ hkZ (hAgree n)
      exact ⟨n, hZEq ▸ hxZ⟩
    · rintro ⟨n, hxn⟩
      exact hU2 _ (mem_ran.mpr ⟨_, hAgree n⟩) x hxn
  · rintro ⟨hYA, hHeq⟩
    rw [hHeq]
    let lRec := [A, R, finSeqs A, satRel A, ρ 0, codedFormulas, ZFSet.omega]
    have hlRec : ∀ z ∈ lRec, z ∈ M := fun z hz => by
      simp only [lRec, List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
        first | assumption | exact hρ 0
    obtain ⟨hGM, hGDef⟩ := sep_wfRec_mem_and_def pureDelta0_skolemRecStep_ds hAM lRec hlRec
    let seq := wfRecGraph (skolemRecStep A R (finSeqs A) (satRel A) (ρ 0)) ZFSet.omega.{u}
    have hSeqM : seq ∈ M := wfRecGraph_mem hGM hGDef hW
    have hFunc : ZFSet.IsFunc ZFSet.omega.{u} (TransitiveModel.powersetIn M A) seq := by
      refine ⟨fun p hp => ?_, fun k hk => ?_⟩
      · obtain ⟨k, hkW, rfl⟩ := mem_wfRecGraph.mp hp
        have hValM := wfRec_mem hGM hGDef (TransitiveModel.trans hW hkW)
        have hValSub : wfRec (skolemRecStep A R (finSeqs A) (satRel A) (ρ 0)) k ⊆ A := by
          rw [wfRec_eq]; exact fun _ hx => (ZFSet.mem_sep.mp hx).1
        exact ZFSet.pair_mem_prod.mpr
          ⟨hkW, (TransitiveModel.mem_powersetIn hAM).mpr ⟨hValM, hValSub⟩⟩
      · refine ⟨_, mem_wfRecGraph.mpr ⟨k, hk, rfl⟩, fun y hy => ?_⟩
        obtain ⟨_, _, hp⟩ := mem_wfRecGraph.mp hy; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
    refine ⟨seq, hSeqM, hYA, hFunc,
      mem_wfRecGraph.mpr ⟨∅, zfNat_mem_omega 0,
        congrArg (ZFSet.pair ∅) (skolemRecStep_wfRec_zero hYA).symm⟩,
      fun n hnW Z _ hnZ Z' _ hsnZ' => ?_,
      fun x hx => ZFSet.mem_sUnion.mp hx, fun Z hZ x hx => ZFSet.mem_sUnion.mpr ⟨Z, hZ, hx⟩⟩
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hnW
    obtain ⟨_, _, hp1⟩ := mem_wfRecGraph.mp hnZ; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
    obtain ⟨_, _, hp2⟩ := mem_wfRecGraph.mp hsnZ'; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    rw [show insert (zfNat.{u} m) (zfNat.{u} m) = zfNat.{u} (m + 1) from rfl,
      skolemRecStep_wfRec_succ]
    refine ⟨fun x hx => ?_, fun x hx => ZFSet.mem_union.mpr (Or.inl hx),
      fun x hxA hWit => ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sep.mpr ⟨hxA, hWit⟩))⟩
    rcases ZFSet.mem_union.mp hx with hxZ | hxSep
    · exact ⟨skolemHull_subset_ambient (skolemHull_mem_iff.mpr ⟨m, hxZ⟩), Or.inl hxZ⟩
    · obtain ⟨hxA, hWit⟩ := ZFSet.mem_sep.mp hxSep; exact ⟨hxA, Or.inr hWit⟩

/-- Helper: every infinite ordinal `α ∈ κ` injects into an infinite cardinal `μ ∈ κ` inside `M`. -/
private theorem exists_cardOf_mem {κ α : ZFSet.{u}} (hκM : κ ∈ M)
    (hκOrd : ZFSet.IsOrdinal κ) (hακ : α ∈ κ) (hWα : ZFSet.omega.{u} ⊆ α) :
    ∃ μ ∈ κ, μ ∈ M ∧ IsCardinalIn M μ ∧ ZFSet.omega.{u} ⊆ μ ∧ HasInjectionIn M α μ := by
  have hT := TransitiveModel.trans (M := M)
  have hαM : α ∈ M := hT hκM hακ
  have hne : { β : ZFSet.{u} | β ∈ κ ∧ HasInjectionIn M α β }.Nonempty :=
    ⟨α, hακ, hasInjectionIn_refl hαM⟩
  let μ := ZFSet.mem_wf.min _ hne
  obtain ⟨hμκ, hαμ⟩ := ZFSet.mem_wf.min_mem _ hne
  have hμM : μ ∈ M := hT hκM hμκ
  have hμOrd : ZFSet.IsOrdinal μ := hκOrd.mem hμκ
  have hμCard : IsCardinalIn M μ := ⟨hμOrd, fun β hβμ hμβ =>
    ZFSet.mem_wf.not_lt_min { β | β ∈ κ ∧ HasInjectionIn M α β }
      ⟨hκOrd.isTransitive _ hμκ hβμ, hasInjectionIn_trans hαM hμM (hT hμM hβμ) hαμ hμβ⟩ hβμ⟩
  have hWμ : ZFSet.omega.{u} ⊆ μ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous isOrdinal_omega hμOrd with hlt | heq | hgt
    · exact hμOrd.isTransitive _ hlt
    · exact heq ▸ fun _ h => h
    · have hWInj : HasInjectionIn M ZFSet.omega.{u} μ :=
        hasInjectionIn_trans TransitiveModel.omega_mem hαM hμM
          (hasInjectionIn_of_subset TransitiveModel.omega_mem hWα) hαμ
      exact ((isCardinalIn_alephNatIn 0).2 μ hgt hWInj).elim
  exact ⟨μ, hμκ, hμM, hμCard, hWμ, hαμ⟩

/-- Helper: adding 5 parameters to an infinite ordinal `α ∈ M` does not increase its cardinality
inside `M`. -/
private theorem hasInjectionIn_insert5 {x₁ x₂ x₃ x₄ x₅ α : ZFSet.{u}}
    (hx₁ : x₁ ∈ M) (hx₂ : x₂ ∈ M) (hx₃ : x₃ ∈ M) (hx₄ : x₄ ∈ M) (hx₅ : x₅ ∈ M)
    (hαM : α ∈ M) (hWα : ZFSet.omega.{u} ⊆ α) :
    HasInjectionIn M (insert x₁ (insert x₂ (insert x₃ (insert x₄ (insert x₅ α))))) α := by
  have h5M := TransitiveModel.insert_mem hx₅ hαM
  have h4M := TransitiveModel.insert_mem hx₄ h5M
  have h3M := TransitiveModel.insert_mem hx₃ h4M
  have h2M := TransitiveModel.insert_mem hx₂ h3M
  have h1M := TransitiveModel.insert_mem hx₁ h2M
  have h5 : HasInjectionIn M (insert x₅ α) α := hasInjectionIn_insert_card hαM hWα hx₅
  have h4 : HasInjectionIn M (insert x₄ (insert x₅ α)) (insert x₅ α) :=
    hasInjectionIn_insert_card h5M (fun z hz => ZFSet.mem_insert_of_mem _ (hWα hz)) hx₄
  have h3 : HasInjectionIn M (insert x₃ (insert x₄ (insert x₅ α))) (insert x₄ (insert x₅ α)) :=
    hasInjectionIn_insert_card h4M
      (fun z hz => ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ (hWα hz))) hx₃
  have h2 : HasInjectionIn M (insert x₂ (insert x₃ (insert x₄ (insert x₅ α))))
      (insert x₃ (insert x₄ (insert x₅ α))) :=
    hasInjectionIn_insert_card h3M
      (fun z hz => ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
        (ZFSet.mem_insert_of_mem _ (hWα hz)))) hx₂
  have h1 : HasInjectionIn M (insert x₁ (insert x₂ (insert x₃ (insert x₄ (insert x₅ α)))))
      (insert x₂ (insert x₃ (insert x₄ (insert x₅ α)))) :=
    hasInjectionIn_insert_card h2M
      (fun z hz => ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
        (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ (hWα hz))))) hx₁
  exact hasInjectionIn_trans h1M h2M hαM h1
    (hasInjectionIn_trans h2M h3M hαM h2
      (hasInjectionIn_trans h3M h4M hαM h3
        (hasInjectionIn_trans h4M h5M hαM h4 h5)))

/-- Helper: definability of `hull α = skolemHull (lStage lam) (lOrder lam) (insert5 α)` and
membership of the Skolem-hull club `E ⊆ κ` in `M`. -/
private theorem diamondStat_skolemClub_mem (hProp : SatisfiesAxLProp M)
    {lam : Ordinal.{u}} (hLamM : lam.toZFSet ∈ M)
    {κ x₁ x₂ x₃ x₄ x₅ : ZFSet.{u}} (hκM : κ ∈ M)
    (hx₁L : x₁ ∈ lStage lam) (hx₂L : x₂ ∈ lStage lam) (hx₃L : x₃ ∈ lStage lam)
    (hx₄L : x₄ ∈ lStage lam) (hx₅L : x₅ ∈ lStage lam) (hκL : κ ∈ lStage lam)
    (hκOrd : ZFSet.IsOrdinal κ) :
    let base (α : ZFSet.{u}) : ZFSet.{u} :=
      insert x₁ (insert x₂ (insert x₃ (insert x₄ (insert x₅ α))))
    let hull (α : ZFSet.{u}) : ZFSet.{u} := skolemHull (lStage lam) (lOrder lam) (base α)
    (∀ α ∈ κ, base α ⊆ lStage lam) ∧
    Definable2 M (fun α H => base α ⊆ lStage lam ∧ H = hull α) ∧
    ZFSet.sep (fun α => α ≠ ∅ ∧ ZFSet.omega.{u} ∈ α ∧
      ∀ ξ ∈ κ, ξ ∈ hull α ↔ ξ ∈ α) κ ∈ M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hStageM : lStage lam ∈ M :=
    ((condensation_class hT hProp).2.2.2.2.1 lam hLamM).2.1
  have hOrdM : lOrder lam ∈ M :=
    ((condensation_class hT hProp).2.2.2.2.1 lam hLamM).2.2
  have hx₁M : x₁ ∈ M := hT hStageM hx₁L
  have hx₂M : x₂ ∈ M := hT hStageM hx₂L
  have hx₃M : x₃ ∈ M := hT hStageM hx₃L
  have hx₄M : x₄ ∈ M := hT hStageM hx₄L
  have hx₅M : x₅ ∈ M := hT hStageM hx₅L
  let base (α : ZFSet.{u}) : ZFSet.{u} :=
    insert x₁ (insert x₂ (insert x₃ (insert x₄ (insert x₅ α))))
  let hull (α : ZFSet.{u}) : ZFSet.{u} := skolemHull (lStage lam) (lOrder lam) (base α)
  have hBaseSub : ∀ α ∈ κ, base α ⊆ lStage lam := fun α hα z hz => by
    simp only [base, ZFSet.mem_insert_iff] at hz
    rcases hz with rfl | rfl | rfl | rfl | rfl | hzα
    · exact hx₁L
    · exact hx₂L
    · exact hx₃L
    · exact hx₄L
    · exact hx₅L
    · exact isTransitive_lStage lam κ hκL (hκOrd.isTransitive _ hα hzα)
  have hInsDef : Definable2 M (fun α Y => Y = base α) := by
    -- `0=α, 1=Y, 2=x₁, 3=x₂, 4=x₃, 5=x₄, 6=x₅`
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∀ z ∈ ρ 1, z = ρ 2 ∨ z = ρ 3 ∨ z = ρ 4 ∨ z = ρ 5 ∨ z = ρ 6 ∨ z ∈ ρ 0) ∧
        ρ 2 ∈ ρ 1 ∧ ρ 3 ∈ ρ 1 ∧ ρ 4 ∈ ρ 1 ∧ ρ 5 ∈ ρ 1 ∧ ρ 6 ∈ ρ 1 ∧
        ∀ z ∈ ρ 0, z ∈ ρ 1) :=
      (PureDelta0.ball 1 ((PureDelta0.eq 0 3).or ((PureDelta0.eq 0 4).or ((PureDelta0.eq 0 5).or
        ((PureDelta0.eq 0 6).or ((PureDelta0.eq 0 7).or (PureDelta0.mem 0 1))))))).and
      ((PureDelta0.mem 2 1).and ((PureDelta0.mem 3 1).and ((PureDelta0.mem 4 1).and
        ((PureDelta0.mem 5 1).and ((PureDelta0.mem 6 1).and
          (PureDelta0.ball 0 (PureDelta0.mem 0 2)))))))
    refine (hRaw.toDefinable2 (M := M) [x₁, x₂, x₃, x₄, x₅] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)).of_iff fun ρ _ => ?_
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    constructor
    · rintro ⟨h1, h2, h3, h4, h5, h6, h7⟩; ext z; simp only [base, ZFSet.mem_insert_iff]
      exact ⟨fun hz => h1 z hz, fun h => by
        rcases h with rfl | rfl | rfl | rfl | rfl | hz <;>
          first | exact h2 | exact h3 | exact h4 | exact h5 | exact h6 | exact h7 z hz⟩
    · intro hEq; rw [hEq]
      exact ⟨fun z hz => by simpa only [base, ZFSet.mem_insert_iff] using hz,
        ZFSet.mem_insert _ _,
        ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _),
        ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)),
        ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
          (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))),
        ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
          (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)))),
        fun z hz => ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
          (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
            (ZFSet.mem_insert_of_mem _ hz))))⟩
  have hSkDef := definable2_skolemHull_ds hProp hStageM hOrdM
  have hHullDef : Definable2 M (fun α H => base α ⊆ lStage lam ∧ H = hull α) := by
    have hEx : DefinablePred M (fun ρ => ∃ Y ∈ M, Y = base (ρ 0) ∧
        (Y ⊆ lStage lam ∧ ρ 1 = skolemHull (lStage lam) (lOrder lam) Y)) :=
      DefinablePred.ex ((hInsDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
        (hSkDef.reindex (fun | 0 => 0 | 1 => 2 | n => n)))
    refine hEx.of_iff fun ρ hρ =>
      ⟨fun ⟨Y, _, hYeq, hSub, hHeq⟩ => by subst hYeq; exact ⟨hSub, hHeq⟩,
      fun ⟨hSub, hHeq⟩ => ⟨base (ρ 0), TransitiveModel.insert_mem hx₁M (TransitiveModel.insert_mem
        hx₂M (TransitiveModel.insert_mem hx₃M (TransitiveModel.insert_mem hx₄M
          (TransitiveModel.insert_mem hx₅M (hρ 0))))), rfl, hSub, hHeq⟩⟩
  have hEM : ZFSet.sep (fun α => α ≠ ∅ ∧ ZFSet.omega.{u} ∈ α ∧
      ∀ ξ ∈ κ, ξ ∈ hull α ↔ ξ ∈ α) κ ∈ M := by
    have hEqInt : Definable2 M (fun α H => ∀ ξ ∈ κ, ξ ∈ H ↔ ξ ∈ α) := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∀ ξ ∈ ρ 2, (ξ ∈ ρ 1 → ξ ∈ ρ 0) ∧ (ξ ∈ ρ 0 → ξ ∈ ρ 1)) :=
        PureDelta0.ball 2 (((PureDelta0.mem 0 2).imp (PureDelta0.mem 0 1)).and
          ((PureDelta0.mem 0 1).imp (PureDelta0.mem 0 2)))
      exact (hRaw.toDefinable2 (M := M) [κ] (by simp [hκM])).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, iff_def]
    have hCond1 : Definable1 M (fun α => α ≠ ∅ ∧ ZFSet.omega.{u} ∈ α) :=
      (((PureDelta0.isEmpty 0).not.and (PureDelta0.mem 1 0)).toDefinable1 (M := M) [ZFSet.omega]
        (by simp [hW])).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
    have hCond2 : Definable1 M (fun α => ∃ H ∈ M,
        (base α ⊆ lStage lam ∧ H = hull α) ∧ (∀ ξ ∈ κ, ξ ∈ H ↔ ξ ∈ α)) :=
      DefinablePred.ex ((hHullDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
        (hEqInt.reindex (fun | 0 => 1 | 1 => 0 | n => n)))
    have hEq : ZFSet.sep (fun α => α ≠ ∅ ∧ ZFSet.omega.{u} ∈ α ∧
          ∀ ξ ∈ κ, ξ ∈ hull α ↔ ξ ∈ α) κ =
        ZFSet.sep (fun α => (α ≠ ∅ ∧ ZFSet.omega.{u} ∈ α) ∧
          ∃ H ∈ M, (base α ⊆ lStage lam ∧ H = hull α) ∧ (∀ ξ ∈ κ, ξ ∈ H ↔ ξ ∈ α)) κ := by
      ext α; simp only [ZFSet.mem_sep]
      constructor
      · rintro ⟨hα, hne, hWα, hiff⟩
        have hYM : base α ∈ M := TransitiveModel.insert_mem hx₁M (TransitiveModel.insert_mem
          hx₂M (TransitiveModel.insert_mem hx₃M (TransitiveModel.insert_mem hx₄M
            (TransitiveModel.insert_mem hx₅M (hT hκM hα)))))
        exact ⟨hα, ⟨hne, hWα⟩, hull α, skolemHull_mem hProp hStageM hOrdM hYM,
          ⟨hBaseSub α hα, rfl⟩, hiff⟩
      · rintro ⟨hα, ⟨hne, hWα⟩, _, _, ⟨_, rfl⟩, hiff⟩
        exact ⟨hα, hne, hWα, hiff⟩
    rw [hEq]
    exact TransitiveModel.sep_mem_of_definable ((hCond1.and hCond2).of_iff fun _ _ => Iff.rfl) hκM
  exact ⟨hBaseSub, hHullDef, hEM⟩

/-- Helper: for regular uncountable `κ` and `β ∈ κ` with `ω ∈ β`, `hull β ∩ κ` is bounded in `κ`. -/
private theorem diamondStat_skolemClub_bound (hProp : SatisfiesAxLProp M)
    {lam : Ordinal.{u}} (hLamM : lam.toZFSet ∈ M)
    {κ x₁ x₂ x₃ x₄ x₅ : ZFSet.{u}} (hκM : κ ∈ M) (hReg : IsRegularUncountableIn M κ)
    (hx₁L : x₁ ∈ lStage lam) (hx₂L : x₂ ∈ lStage lam) (hx₃L : x₃ ∈ lStage lam)
    (hx₄L : x₄ ∈ lStage lam) (hx₅L : x₅ ∈ lStage lam)
    (hBaseSub : ∀ α ∈ κ,
      insert x₁ (insert x₂ (insert x₃ (insert x₄ (insert x₅ α)))) ⊆ lStage lam)
    {β : ZFSet.{u}} (hβκ : β ∈ κ) (hWβ : ZFSet.omega.{u} ∈ β) :
    ∃ γ ∈ κ, β ∈ γ ∧ ∀ ξ ∈ skolemHull (lStage lam) (lOrder lam)
      (insert x₁ (insert x₂ (insert x₃ (insert x₄ (insert x₅ β))))), ξ ∈ κ → ξ ∈ γ := by
  have hT := TransitiveModel.trans (M := M)
  have hκOrd : ZFSet.IsOrdinal κ := hReg.1.1
  have hStageM : lStage lam ∈ M := ((condensation_class hT hProp).2.2.2.2.1 lam hLamM).2.1
  have hOrdM : lOrder lam ∈ M := ((condensation_class hT hProp).2.2.2.2.1 lam hLamM).2.2
  have hWO : IsStrictWellOrder (lStage lam) (lOrder lam) := isStrictWellOrder_lOrder lam
  have hLimκ : IsLimitOrdinal κ :=
    isLimitOrdinal_of_isCardinalIn hκM hReg.1 (hκOrd.isTransitive _ hReg.2.1)
  let base (α : ZFSet.{u}) : ZFSet.{u} :=
    insert x₁ (insert x₂ (insert x₃ (insert x₄ (insert x₅ α))))
  let hull (α : ZFSet.{u}) : ZFSet.{u} := skolemHull (lStage lam) (lOrder lam) (base α)
  have hβM : β ∈ M := hT hκM hβκ
  have hWSub : ZFSet.omega.{u} ⊆ β := (hκOrd.mem hβκ).isTransitive _ hWβ
  obtain ⟨μ, hμκ, hμM, hμCard, hWμ, hβμ⟩ := exists_cardOf_mem hκM hκOrd hβκ hWSub
  have hBaseM : base β ∈ M := TransitiveModel.insert_mem (hT hStageM hx₁L)
    (TransitiveModel.insert_mem (hT hStageM hx₂L) (TransitiveModel.insert_mem (hT hStageM hx₃L)
      (TransitiveModel.insert_mem (hT hStageM hx₄L)
        (TransitiveModel.insert_mem (hT hStageM hx₅L) hβM))))
  have hBaseμ : HasInjectionIn M (base β) μ :=
    hasInjectionIn_trans hBaseM hβM hμM
      (hasInjectionIn_insert5 (hT hStageM hx₁L) (hT hStageM hx₂L) (hT hStageM hx₃L)
        (hT hStageM hx₄L) (hT hStageM hx₅L) hβM hWSub) hβμ
  have hHullM : hull β ∈ M := skolemHull_mem hProp hStageM hOrdM hBaseM
  have hHullμ : HasInjectionIn M (hull β) μ :=
    hasInjectionIn_skolemHull hProp hStageM hOrdM hBaseM (hBaseSub β hβκ) hWO
      hμM hμCard hWμ hBaseμ
  let Sβ := hull β ∩ κ
  have hSβM : Sβ ∈ M := TransitiveModel.inter_mem hHullM hκM
  have hSβμ : HasInjectionIn M Sβ μ :=
    hasInjectionIn_trans hSβM hHullM hμM
      (hasInjectionIn_of_subset hSβM fun _ h => (ZFSet.mem_inter.mp h).1) hHullμ
  have h0Sβ : (∅ : ZFSet.{u}) ∈ Sβ := ZFSet.mem_inter.mpr
    ⟨skolemHull_subset_base (hBaseSub β hβκ) (ZFSet.mem_insert_of_mem _
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
        (ZFSet.mem_insert_of_mem _ (hWSub ZFSet.omega_zero)))))),
     hκOrd.isTransitive _ hβκ (hWSub ZFSet.omega_zero)⟩
  obtain ⟨e, heM, heF, heSurj⟩ := hasSurjectionIn_of_hasInjectionIn hSβM hμM h0Sβ hSβμ
  have heFκ : ZFSet.IsFunc μ κ e :=
    ⟨fun p hp => by
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (heF.1 hp)
      exact ZFSet.pair_mem_prod.mpr ⟨ha, (ZFSet.mem_inter.mp hb).2⟩, heF.2⟩
  obtain ⟨γ₁, hγ₁κ, hbd⟩ := hReg.2.2 μ hμκ e heM heFκ
  have hγ₁β : γ₁ ∪ β ∈ κ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (hκOrd.mem hγ₁κ) (hκOrd.mem hβκ) with hlt | heq | hgt
    · have hEq : γ₁ ∪ β = β := by
        ext x; rw [ZFSet.mem_union]
        exact ⟨fun h => h.elim (fun hx => (hκOrd.mem hβκ).isTransitive _ hlt hx) id, Or.inr⟩
      rw [hEq]; exact hβκ
    · have hEq : γ₁ ∪ β = β := by ext x; simp only [heq, ZFSet.mem_union, or_self]
      rw [hEq]; exact hβκ
    · have hEq : γ₁ ∪ β = γ₁ := by
        ext x; rw [ZFSet.mem_union]
        exact ⟨fun h => h.elim id (fun hx => (hκOrd.mem hγ₁κ).isTransitive _ hgt hx), Or.inl⟩
      rw [hEq]; exact hγ₁κ
  refine ⟨insert (γ₁ ∪ β) (γ₁ ∪ β), hLimκ.2.2 _ hγ₁β, ?_, fun ξ hξH hξκ => ?_⟩
  · rcases ZFSet.IsOrdinal.mem_trichotomous (hκOrd.mem hβκ) (hκOrd.mem hγ₁β) with hlt | heq | hgt
    · exact ZFSet.mem_insert_of_mem _ hlt
    · exact heq ▸ ZFSet.mem_insert _ _
    · exact (ZFSet.mem_irrefl _ (ZFSet.mem_union.mpr (Or.inr hgt))).elim
  · obtain ⟨η, hημ, hηξ⟩ := heSurj ξ (ZFSet.mem_inter.mpr ⟨hξH, hξκ⟩)
    have hξEq : ξ = apply e η := (apply_eq_of_mem (isFunction_of_isFunc heFκ) hηξ).symm
    exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_union.mpr (Or.inl (hξEq ▸ hbd η hημ)))

/-- Helper: recursion step `G` (with membership and definability in `M`) for unboundedness of the
Skolem-hull club `E ⊆ κ`. -/
private theorem diamondStat_skolemClub_stepRec (hProp : SatisfiesAxLProp M)
    {lam : Ordinal.{u}} (hLamM : lam.toZFSet ∈ M)
    {κ x₁ x₂ x₃ x₄ x₅ β₀ : ZFSet.{u}} (hκM : κ ∈ M) (hκOrd : ZFSet.IsOrdinal κ)
    (hx₁L : x₁ ∈ lStage lam) (hx₂L : x₂ ∈ lStage lam) (hx₃L : x₃ ∈ lStage lam)
    (hx₄L : x₄ ∈ lStage lam) (hx₅L : x₅ ∈ lStage lam) (hβ₀M : β₀ ∈ M)
    (hBaseSub : ∀ α ∈ κ,
      insert x₁ (insert x₂ (insert x₃ (insert x₄ (insert x₅ α)))) ⊆ lStage lam)
    (hHullDef : Definable2 M (fun α H =>
      insert x₁ (insert x₂ (insert x₃ (insert x₄ (insert x₅ α)))) ⊆ lStage lam ∧
      H = skolemHull (lStage lam) (lOrder lam)
        (insert x₁ (insert x₂ (insert x₃ (insert x₄ (insert x₅ α))))))) :
    let base (α : ZFSet.{u}) : ZFSet.{u} :=
      insert x₁ (insert x₂ (insert x₃ (insert x₄ (insert x₅ α))))
    let hull (α : ZFSet.{u}) : ZFSet.{u} := skolemHull (lStage lam) (lOrder lam) (base α)
    let IsNext (β γ : ZFSet.{u}) : Prop :=
      γ ∈ κ ∧ (β ∈ γ ∧ ∀ ξ ∈ hull β, ξ ∈ κ → ξ ∈ γ) ∧
      ∀ γ' ∈ γ, ¬ (β ∈ γ' ∧ ∀ ξ ∈ hull β, ξ ∈ κ → ξ ∈ γ')
    ∃ G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u},
      (∀ n ∈ M, ∀ r ∈ M, G n r ∈ M) ∧
      Definable3 M (fun n r y => y = G n r) ∧
      G ∅ ∅ = β₀ ∧
      (∀ k : ℕ, ∀ r γ,
        (∀ β' ∈ ran r, ZFSet.pair (zfNat.{u} k) β' ∈ r → β' = apply r (zfNat.{u} k)) →
        ZFSet.pair (zfNat.{u} k) (apply r (zfNat.{u} k)) ∈ r →
        apply r (zfNat.{u} k) ∈ κ → IsNext (apply r (zfNat.{u} k)) γ →
        G (zfNat.{u} (k + 1)) r = γ) := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hStageM : lStage lam ∈ M := ((condensation_class hT hProp).2.2.2.2.1 lam hLamM).2.1
  have hOrdM : lOrder lam ∈ M := ((condensation_class hT hProp).2.2.2.2.1 lam hLamM).2.2
  let base (α : ZFSet.{u}) : ZFSet.{u} :=
    insert x₁ (insert x₂ (insert x₃ (insert x₄ (insert x₅ α))))
  let hull (α : ZFSet.{u}) : ZFSet.{u} := skolemHull (lStage lam) (lOrder lam) (base α)
  let IsNext (β γ : ZFSet.{u}) : Prop :=
    γ ∈ κ ∧ (β ∈ γ ∧ ∀ ξ ∈ hull β, ξ ∈ κ → ξ ∈ γ) ∧
    ∀ γ' ∈ γ, ¬ (β ∈ γ' ∧ ∀ ξ ∈ hull β, ξ ∈ κ → ξ ∈ γ')
  have hNextUniq : ∀ {β γ₁ γ₂ : ZFSet.{u}}, IsNext β γ₁ → IsNext β γ₂ → γ₁ = γ₂ :=
    fun ⟨h1κ, h1P, h1M⟩ ⟨h2κ, h2P, h2M⟩ => by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hκOrd.mem h1κ) (hκOrd.mem h2κ) with hlt | heq | hgt
      · exact (h2M _ hlt h1P).elim
      · exact heq
      · exact (h1M _ hgt h2P).elim
  have hIsNextDef : Definable2 M (fun β γ => β ∈ κ ∧ IsNext β γ) := by
    have hPropD : Definable3 M (fun β γ H =>
        β ∈ κ ∧ γ ∈ κ ∧ (β ∈ γ ∧ ∀ ξ ∈ H, ξ ∈ κ → ξ ∈ γ) ∧
        ∀ γ' ∈ γ, ¬ (β ∈ γ' ∧ ∀ ξ ∈ H, ξ ∈ κ → ξ ∈ γ')) := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ρ 0 ∈ ρ 3 ∧ ρ 1 ∈ ρ 3 ∧
          (ρ 0 ∈ ρ 1 ∧ ∀ ξ ∈ ρ 2, ξ ∈ ρ 3 → ξ ∈ ρ 1) ∧
          ∀ γ' ∈ ρ 1, ¬ (ρ 0 ∈ γ' ∧ ∀ ξ ∈ ρ 2, ξ ∈ ρ 3 → ξ ∈ γ')) :=
        (PureDelta0.mem 0 3).and ((PureDelta0.mem 1 3).and
          (((PureDelta0.mem 0 1).and (PureDelta0.ball 2 ((PureDelta0.mem 0 4).imp
            (PureDelta0.mem 0 2)))).and
           (PureDelta0.ball 1 (((PureDelta0.mem 1 0).and
             (PureDelta0.ball 3 ((PureDelta0.mem 0 5).imp (PureDelta0.mem 0 1)))).not))))
      exact (hRaw.toDefinable3 (M := M) [κ] (by simp [hκM])).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
    have hEx : Definable2 M (fun β γ => ∃ H ∈ M,
        (base β ⊆ lStage lam ∧ H = hull β) ∧
        (β ∈ κ ∧ γ ∈ κ ∧ (β ∈ γ ∧ ∀ ξ ∈ H, ξ ∈ κ → ξ ∈ γ) ∧
          ∀ γ' ∈ γ, ¬ (β ∈ γ' ∧ ∀ ξ ∈ H, ξ ∈ κ → ξ ∈ γ'))) :=
      DefinablePred.ex ((hHullDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
        (hPropD.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)))
    refine hEx.of_iff fun ρ _ => ⟨fun ⟨_, _, ⟨_, rfl⟩, hβκ, hN⟩ => ⟨hβκ, hN⟩, fun ⟨hβκ, hN⟩ => ?_⟩
    have hBaseM : base (ρ 0) ∈ M := TransitiveModel.insert_mem (hT hStageM hx₁L)
      (TransitiveModel.insert_mem (hT hStageM hx₂L) (TransitiveModel.insert_mem
        (hT hStageM hx₃L) (TransitiveModel.insert_mem (hT hStageM hx₄L)
          (TransitiveModel.insert_mem (hT hStageM hx₅L) (hT hκM hβκ)))))
    exact ⟨hull (ρ 0), skolemHull_mem hProp hStageM hOrdM hBaseM,
      ⟨hBaseSub _ hβκ, rfl⟩, hβκ, hN⟩
  let StepCond (n r y : ZFSet.{u}) : Prop :=
    n ∈ ZFSet.omega.{u} ∧ ∃ m ∈ n, n = insert m m ∧
      ∃ β ∈ ran r, ZFSet.pair m β ∈ r ∧ (∀ β' ∈ ran r, ZFSet.pair m β' ∈ r → β' = β) ∧
      β ∈ κ ∧ IsNext β y
  have hStepUniq : ∀ {n r y₁ y₂}, StepCond n r y₁ → StepCond n r y₂ → y₁ = y₂ := by
    rintro n r y₁ y₂ ⟨hnW, m₁, hm₁, hs₁, β₁, _, hmb₁, hUniq₁, _, hN₁⟩
      ⟨_, m₂, hm₂, hs₂, β₂, hβ₂r, hmb₂, _, _, hN₂⟩
    have hmEq : m₁ = m₂ := by
      have ho₁ := isOrdinal_omega.mem (isOrdinal_omega.isTransitive _ hnW hm₁)
      have ho₂ := isOrdinal_omega.mem (isOrdinal_omega.isTransitive _ hnW hm₂)
      have hIns : insert m₁ m₁ = insert m₂ m₂ := hs₁.symm.trans hs₂
      rcases ZFSet.IsOrdinal.mem_trichotomous ho₁ ho₂ with hlt | heq | hgt
      · have h1 : m₂ ∈ insert m₁ m₁ := hIns ▸ ZFSet.mem_insert m₂ m₂
        rcases ZFSet.mem_insert_iff.mp h1 with rfl | h2
        · exact rfl
        · exact (ZFSet.mem_irrefl m₁ (ho₁.isTransitive _ h2 hlt)).elim
      · exact heq
      · have h1 : m₁ ∈ insert m₂ m₂ := hIns.symm ▸ ZFSet.mem_insert m₁ m₁
        rcases ZFSet.mem_insert_iff.mp h1 with rfl | h2
        · exact rfl
        · exact (ZFSet.mem_irrefl m₂ (ho₂.isTransitive _ h2 hgt)).elim
    subst hmEq
    have hβEq : β₂ = β₁ := hUniq₁ β₂ hβ₂r hmb₂
    subst hβEq
    exact hNextUniq hN₁ hN₂
  classical
  let G (n r : ZFSet.{u}) : ZFSet.{u} :=
    if n = ∅ then β₀
    else if h : ∃ y, StepCond n r y then h.choose
    else ∅
  have hGM : ∀ n ∈ M, ∀ r ∈ M, G n r ∈ M := fun n _ r _ => by
    dsimp only [G]; split_ifs with h0 h1
    · exact hβ₀M
    · obtain ⟨_, _, _, _, _, _, _, _, _, hN⟩ := h1.choose_spec
      exact hT hκM hN.1
    · exact TransitiveModel.empty_mem M
  have hStepDef : Definable3 M StepCond := by
    have hInner : DefinablePred M (fun ρ =>
        ρ 0 ∈ ρ 1 ∧ ρ 1 = insert (ρ 0) (ρ 0) ∧
        ∃ β ∈ M, β ∈ ran (ρ 2) ∧ ZFSet.pair (ρ 0) β ∈ ρ 2 ∧
          (∀ β' ∈ ran (ρ 2), ZFSet.pair (ρ 0) β' ∈ ρ 2 → β' = β) ∧
          (β ∈ κ ∧ IsNext β (ρ 3))) := by
      have hP1 : DefinablePred M (fun ρ => ρ 0 ∈ ρ 1 ∧ ρ 1 = insert (ρ 0) (ρ 0)) :=
        (((PureDelta0.mem 0 1).and (PureDelta0.isSucc 0 1)).toDefinable2 (M := M) []
          (by simp)).of_iff fun _ _ => by simp only [envCons_zero, envCons_succ]
      have hP2 : DefinablePred M (fun ρ =>
          ρ 0 ∈ ran (ρ 3) ∧ ZFSet.pair (ρ 1) (ρ 0) ∈ ρ 3 ∧
          ∀ β' ∈ ran (ρ 3), ZFSet.pair (ρ 1) β' ∈ ρ 3 → β' = ρ 0) :=
        (((PureDelta0.pair_mem 1 0 2).and
          (PureDelta0.ball_ran 2
            ((PureDelta0.pair_mem 2 0 3).imp (PureDelta0.eq 0 1)))).toDefinable3
          (M := M) [] (by simp)).reindex (fun | 0 => 0 | 1 => 1 | 2 => 3 | n => n) |>.of_iff
          fun ρ _ => by
            simp only [Function.comp_apply, envCons_zero, envCons_succ]
            exact ⟨fun ⟨h1, h2⟩ => ⟨mem_ran.mpr ⟨_, h1⟩, h1, h2⟩, fun ⟨_, h1, h2⟩ => ⟨h1, h2⟩⟩
      exact (hP1.and (DefinablePred.ex (hP2.and
        (hIsNextDef.reindex (fun | 0 => 0 | 1 => 4 | n => n))))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ, and_assoc]
    have hMemW : Definable3 M (fun n _ _ => n ∈ ZFSet.omega.{u}) :=
      ((PureDelta0.mem 0 3).toDefinable3 (M := M) [ZFSet.omega] (by simp [hW])).of_iff
        fun _ _ => by simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
    exact (hMemW.and (DefinablePred.ex hInner)).of_iff fun ρ hρ => and_congr_right fun _ =>
      ⟨fun ⟨m, _, hm, hs, β, _, hβr, hmb, hU, hN⟩ => ⟨m, hm, hs, β, hβr, hmb, hU, hN⟩,
       fun ⟨m, hm, hs, β, hβr, hmb, hU, hN⟩ =>
         ⟨m, hT (hρ 0) hm, hm, hs, β, hT (ran_mem (hρ 1)) hβr, hβr, hmb, hU, hN⟩⟩
  have hGDef : Definable3 M (fun n r y => y = G n r) := by
    have h0D : Definable3 M (fun n _ y => n = ∅ ∧ y = β₀) :=
      (((PureDelta0.isEmpty 0).and (PureDelta0.eq 2 3)).toDefinable3 (M := M) [β₀]
        (by simp [hβ₀M])).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
    have hNe0 : Definable3 M (fun n _ _ => n ≠ ∅) :=
      ((PureDelta0.isEmpty 0).not.toDefinable3 (M := M) [] (by simp)).of_iff fun _ _ => by
        simp only [envCons_zero]
    have hExVal : Definable2 M (fun n r => ∃ y ∈ M, StepCond n r y) :=
      DefinablePred.ex (hStepDef.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n))
    have hElse : Definable3 M (fun n r y => n ≠ ∅ ∧ ¬ (∃ y' ∈ M, StepCond n r y') ∧ y = ∅) :=
      hNe0.and ((hExVal.not.reindex (fun | 0 => 0 | 1 => 1 | n => n)).and
        (((PureDelta0.isEmpty 2).toDefinable3 (M := M) [] (by simp)).of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ]))
    refine (h0D.or ((hNe0.and hStepDef).or hElse)).of_iff fun ρ _ => ?_
    dsimp only [G]
    by_cases h0 : ρ 0 = ∅
    · simp only [h0, ↓reduceIte, true_and, ne_eq, not_true_eq_false, false_and, or_false]
    · simp only [h0, ↓reduceIte, false_and, false_or, ne_eq, not_false_eq_true, true_and]
      by_cases h1 : ∃ y, StepCond (ρ 0) (ρ 1) y
      · have h1M : ∃ y' ∈ M, StepCond (ρ 0) (ρ 1) y' := by
          obtain ⟨y, hy⟩ := h1; exact ⟨y, hT hκM hy.2.choose_spec.2.2.choose_spec.2.2.2.2.1, hy⟩
        simp only [h1, ↓reduceDIte, h1M, not_true_eq_false, false_and, or_false]
        exact ⟨fun hy => hStepUniq hy h1.choose_spec, fun hy => hy ▸ h1.choose_spec⟩
      · have h1nM : ¬ ∃ y' ∈ M, StepCond (ρ 0) (ρ 1) y' := fun ⟨y, _, hy⟩ => h1 ⟨y, hy⟩
        simp only [h1, ↓reduceDIte, h1nM, not_false_eq_true, true_and]
        exact ⟨fun h => h.elim (fun hy => (h1 ⟨_, hy⟩).elim) id, Or.inr⟩
  refine ⟨G, hGM, hGDef, by simp only [↓reduceIte, G], fun k r γ hU hPair hκ hN => ?_⟩
  have hStep : StepCond (zfNat.{u} (k + 1)) r γ :=
    ⟨zfNat_mem_omega (k + 1), zfNat k, ZFSet.mem_insert _ _, rfl, apply r (zfNat k),
      mem_ran.mpr ⟨zfNat k, hPair⟩, hPair, hU, hκ, hN⟩
  have hne : zfNat.{u} (k + 1) ≠ ∅ :=
    fun h => ZFSet.notMem_empty (zfNat k) (h ▸ ZFSet.mem_insert _ _)
  dsimp only [G]; rw [ite_eq_right hne, dite_eq_left ⟨γ, hStep⟩]
  exact hStepUniq (Exists.choose_spec ⟨γ, hStep⟩) hStep

/-- Helper: unboundedness of the Skolem-hull club `E ⊆ κ`. -/
private theorem diamondStat_skolemClub_unbounded (hProp : SatisfiesAxLProp M)
    {lam : Ordinal.{u}} (hLamM : lam.toZFSet ∈ M)
    {κ x₁ x₂ x₃ x₄ x₅ : ZFSet.{u}} (hκM : κ ∈ M) (hReg : IsRegularUncountableIn M κ)
    (hx₁L : x₁ ∈ lStage lam) (hx₂L : x₂ ∈ lStage lam) (hx₃L : x₃ ∈ lStage lam)
    (hx₄L : x₄ ∈ lStage lam) (hx₅L : x₅ ∈ lStage lam)
    (hBaseSub : ∀ α ∈ κ,
      insert x₁ (insert x₂ (insert x₃ (insert x₄ (insert x₅ α)))) ⊆ lStage lam)
    (hHullDef : Definable2 M (fun α H =>
      insert x₁ (insert x₂ (insert x₃ (insert x₄ (insert x₅ α)))) ⊆ lStage lam ∧
      H = skolemHull (lStage lam) (lOrder lam)
        (insert x₁ (insert x₂ (insert x₃ (insert x₄ (insert x₅ α)))))))
    {α₀ : ZFSet.{u}} (hα₀ : α₀ ∈ κ) :
    let base (α : ZFSet.{u}) : ZFSet.{u} :=
      insert x₁ (insert x₂ (insert x₃ (insert x₄ (insert x₅ α))))
    let hull (α : ZFSet.{u}) : ZFSet.{u} := skolemHull (lStage lam) (lOrder lam) (base α)
    let E := ZFSet.sep (fun α => α ≠ ∅ ∧ ZFSet.omega.{u} ∈ α ∧
      ∀ ξ ∈ κ, ξ ∈ hull α ↔ ξ ∈ α) κ
    ∃ α ∈ E, α₀ ∈ α := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hκOrd : ZFSet.IsOrdinal κ := hReg.1.1
  have hLimκ : IsLimitOrdinal κ :=
    isLimitOrdinal_of_isCardinalIn hκM hReg.1 (hκOrd.isTransitive _ hReg.2.1)
  let base (α : ZFSet.{u}) : ZFSet.{u} :=
    insert x₁ (insert x₂ (insert x₃ (insert x₄ (insert x₅ α))))
  let hull (α : ZFSet.{u}) : ZFSet.{u} := skolemHull (lStage lam) (lOrder lam) (base α)
  have hα₀W : α₀ ∪ ZFSet.omega.{u} ∈ κ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (hκOrd.mem hα₀) isOrdinal_omega with hlt | heq | hgt
    · have hEq : α₀ ∪ ZFSet.omega.{u} = ZFSet.omega.{u} := by
        ext x; rw [ZFSet.mem_union]
        exact ⟨fun h => h.elim (fun hx => isOrdinal_omega.isTransitive _ hlt hx) id, Or.inr⟩
      rw [hEq]; exact hReg.2.1
    · have hEq : α₀ ∪ ZFSet.omega.{u} = ZFSet.omega.{u} := by ext x; simp [heq]
      rw [hEq]; exact hReg.2.1
    · have hEq : α₀ ∪ ZFSet.omega.{u} = α₀ := by
        ext x; rw [ZFSet.mem_union]
        exact ⟨fun h => h.elim id (fun hx => (hκOrd.mem hα₀).isTransitive _ hgt hx), Or.inl⟩
      rw [hEq]; exact hα₀
  let β₀ := insert (α₀ ∪ ZFSet.omega.{u}) (α₀ ∪ ZFSet.omega.{u})
  have hβ₀κ : β₀ ∈ κ := hLimκ.2.2 _ hα₀W
  have hβ₀M : β₀ ∈ M := hT hκM hβ₀κ
  have hα₀β₀ : α₀ ∈ β₀ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (hκOrd.mem hα₀) (hκOrd.mem hα₀W) with hlt | heq | hgt
    · exact ZFSet.mem_insert_of_mem _ hlt
    · exact heq ▸ ZFSet.mem_insert _ _
    · exact (ZFSet.mem_irrefl _ (ZFSet.mem_union.mpr (Or.inl hgt))).elim
  have hWβ₀ : ZFSet.omega.{u} ∈ β₀ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous isOrdinal_omega (hκOrd.mem hα₀W) with hlt | heq | hgt
    · exact ZFSet.mem_insert_of_mem _ hlt
    · exact heq ▸ ZFSet.mem_insert _ _
    · exact (ZFSet.mem_irrefl _ (ZFSet.mem_union.mpr (Or.inr hgt))).elim
  let IsNext (β γ : ZFSet.{u}) : Prop :=
    γ ∈ κ ∧ (β ∈ γ ∧ ∀ ξ ∈ hull β, ξ ∈ κ → ξ ∈ γ) ∧
    ∀ γ' ∈ γ, ¬ (β ∈ γ' ∧ ∀ ξ ∈ hull β, ξ ∈ κ → ξ ∈ γ')
  have hNextEx : ∀ β ∈ κ, ZFSet.omega.{u} ∈ β → ∃ γ, IsNext β γ := fun β hβ hWβ => by
    obtain ⟨γ₀, hγ₀κ, h1, h2⟩ := diamondStat_skolemClub_bound hProp hLamM hκM hReg
      hx₁L hx₂L hx₃L hx₄L hx₅L hBaseSub hβ hWβ
    let S := { γ : ZFSet.{u} | γ ∈ κ ∧ β ∈ γ ∧ ∀ ξ ∈ hull β, ξ ∈ κ → ξ ∈ γ }
    have hne : S.Nonempty := ⟨γ₀, hγ₀κ, h1, h2⟩
    refine ⟨ZFSet.mem_wf.min S hne, (ZFSet.mem_wf.min_mem S hne).1,
      (ZFSet.mem_wf.min_mem S hne).2, fun γ' hγ' ⟨h3, h4⟩ =>
        ZFSet.mem_wf.not_lt_min S
          ⟨hκOrd.isTransitive _ (ZFSet.mem_wf.min_mem S hne).1 hγ', h3, h4⟩ hγ'⟩
  obtain ⟨G, hGM, hGDef, hG0, hGSucc⟩ := diamondStat_skolemClub_stepRec hProp hLamM hκM hκOrd
    hx₁L hx₂L hx₃L hx₄L hx₅L hβ₀M hBaseSub hHullDef
  let seq := wfRecGraph G ZFSet.omega.{u}
  have hSeqM : seq ∈ M := wfRecGraph_mem hGM hGDef hW
  let f : ℕ → ZFSet.{u} := fun k => wfRec G (zfNat.{u} k)
  have hf0 : f 0 = β₀ := by
    change wfRec G ∅ = β₀; rw [wfRec_eq]
    have hEm : wfRecGraph G ∅ = ∅ := by
      ext p; simp only [mem_wfRecGraph, ZFSet.notMem_empty, false_and, exists_false]
    rw [hEm]; exact hG0
  have hfNext : ∀ k : ℕ, f k ∈ κ → ZFSet.omega.{u} ∈ f k → IsNext (f k) (f (k + 1)) := by
    intro k hfkκ hWfk
    obtain ⟨γ, hNγ⟩ := hNextEx (f k) hfkκ hWfk
    let r := wfRecGraph G (zfNat.{u} (k + 1))
    have hPairR : ZFSet.pair (zfNat.{u} k) (f k) ∈ r :=
      mem_wfRecGraph.mpr ⟨zfNat k, ZFSet.mem_insert _ _, rfl⟩
    have hrFunc : IsFunction r := by
      refine ⟨fun p hp => ?_, fun a b₁ b₂ h1 h2 => ?_⟩
      · obtain ⟨x, _, rfl⟩ := mem_wfRecGraph.mp hp; exact ⟨x, wfRec G x, rfl⟩
      · obtain ⟨_, _, hp1⟩ := mem_wfRecGraph.mp h1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
        obtain ⟨_, _, hp2⟩ := mem_wfRecGraph.mp h2; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
        rfl
    have hrApp : apply r (zfNat.{u} k) = f k := apply_eq_of_mem hrFunc hPairR
    have hEq : f (k + 1) = γ := by
      change wfRec G (zfNat.{u} (k + 1)) = γ; rw [wfRec_eq]
      exact hGSucc k r γ (fun β' _ hmem => hrFunc.2 (zfNat k) β' _ hmem (hrApp.symm ▸ hPairR))
        (hrApp.symm ▸ hPairR) (hrApp.symm ▸ hfkκ) (hrApp.symm ▸ hNγ)
    exact hEq ▸ hNγ
  have hfIn : ∀ k : ℕ, f k ∈ κ ∧ ZFSet.omega.{u} ∈ f k := by
    intro k; induction k with
    | zero => exact ⟨hf0 ▸ hβ₀κ, hf0 ▸ hWβ₀⟩
    | succ k ih =>
      have hN := hfNext k ih.1 ih.2
      exact ⟨hN.1, (hκOrd.mem hN.1).isTransitive _ hN.2.1.1 ih.2⟩
  have hfMono : ∀ {m n : ℕ}, m ≤ n → f m ⊆ f n := by
    intro m n hle
    induction hle with
    | refl => exact fun _ h => h
    | @step n _ ih =>
      have hN := hfNext n (hfIn n).1 (hfIn n).2
      exact fun x hx => (hκOrd.mem hN.1).isTransitive _ hN.2.1.1 (ih hx)
  have hSeqF : ZFSet.IsFunc ZFSet.omega.{u} κ seq := by
    refine ⟨fun p hp => ?_, fun k hk => ?_⟩
    · obtain ⟨k, hkW, rfl⟩ := mem_wfRecGraph.mp hp
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hkW
      exact ZFSet.pair_mem_prod.mpr ⟨hkW, (hfIn n).1⟩
    · refine ⟨_, mem_wfRecGraph.mpr ⟨k, hk, rfl⟩, fun y hy => ?_⟩
      obtain ⟨_, _, hp⟩ := mem_wfRecGraph.mp hy; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
  obtain ⟨δ, hδκ, hSeqBd⟩ := hReg.2.2 ZFSet.omega.{u} hReg.2.1 seq hSeqM hSeqF
  let α := ZFSet.sUnion (ran seq)
  have hMemα : ∀ x, x ∈ α ↔ ∃ k : ℕ, x ∈ f k := fun x => by
    simp only [α, ZFSet.mem_sUnion, mem_ran]
    constructor
    · rintro ⟨y, ⟨k, hk⟩, hxy⟩
      obtain ⟨k', hk'W, hp⟩ := mem_wfRecGraph.mp hk
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hk'W
      exact ⟨n, hxy⟩
    · rintro ⟨n, hxn⟩
      exact ⟨f n, ⟨zfNat n, mem_wfRecGraph.mpr ⟨zfNat n, zfNat_mem_omega n, rfl⟩⟩, hxn⟩
  have hακ : α ∈ κ := sUnion_ran_mem_of_bound hκOrd hδκ hSeqF hSeqBd
  have hα₀α : α₀ ∈ α := (hMemα α₀).mpr ⟨0, hf0 ▸ hα₀β₀⟩
  have hWα : ZFSet.omega.{u} ∈ α := (hMemα _).mpr ⟨0, hf0 ▸ hWβ₀⟩
  have hαne : α ≠ ∅ := fun h => ZFSet.notMem_empty _ (h ▸ hWα)
  refine ⟨α, ZFSet.mem_sep.mpr ⟨hακ, hαne, hWα, fun ξ hξκ => ⟨fun hξH => ?_, fun hξα =>
    skolemHull_subset_base (hBaseSub α hακ) (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ hξα)))))⟩⟩,
    hα₀α⟩
  have hDir : ∀ i j : ℕ, ∃ k : ℕ, base (f i) ⊆ base (f k) ∧ base (f j) ⊆ base (f k) := fun i j =>
    ⟨max i j, fun z hz => by
      simp only [base, ZFSet.mem_insert_iff] at hz ⊢
      rcases hz with rfl | rfl | rfl | rfl | rfl | hzi
      · exact Or.inl rfl
      · exact Or.inr (Or.inl rfl)
      · exact Or.inr (Or.inr (Or.inl rfl))
      · exact Or.inr (Or.inr (Or.inr (Or.inl rfl)))
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (hfMono (le_max_left i j) hzi))))),
     fun z hz => by
      simp only [base, ZFSet.mem_insert_iff] at hz ⊢
      rcases hz with rfl | rfl | rfl | rfl | rfl | hzj
      · exact Or.inl rfl
      · exact Or.inr (Or.inl rfl)
      · exact Or.inr (Or.inr (Or.inl rfl))
      · exact Or.inr (Or.inr (Or.inr (Or.inl rfl)))
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (hfMono (le_max_right i j) hzj)))))⟩
  have hUnion : ∀ z, z ∈ base α ↔ ∃ k : ℕ, z ∈ base (f k) := fun z => by
    simp only [base, ZFSet.mem_insert_iff]
    constructor
    · rintro (rfl | rfl | rfl | rfl | rfl | hzα)
      · exact ⟨0, Or.inl rfl⟩
      · exact ⟨0, Or.inr (Or.inl rfl)⟩
      · exact ⟨0, Or.inr (Or.inr (Or.inl rfl))⟩
      · exact ⟨0, Or.inr (Or.inr (Or.inr (Or.inl rfl)))⟩
      · exact ⟨0, Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))⟩
      · obtain ⟨k, hzk⟩ := (hMemα z).mp hzα
        exact ⟨k, Or.inr (Or.inr (Or.inr (Or.inr (Or.inr hzk))))⟩
    · rintro ⟨k, rfl | rfl | rfl | rfl | rfl | hzk⟩
      · exact Or.inl rfl
      · exact Or.inr (Or.inl rfl)
      · exact Or.inr (Or.inr (Or.inl rfl))
      · exact Or.inr (Or.inr (Or.inr (Or.inl rfl)))
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr ((hMemα z).mpr ⟨k, hzk⟩)))))
  obtain ⟨k, hξHk⟩ := (skolemHull_directed_union (fun k : ℕ => base (f k))
    (fun k => hBaseSub (f k) (hfIn k).1) hDir hUnion ξ).mp hξH
  exact (hMemα ξ).mpr ⟨k + 1, (hfNext k (hfIn k).1 (hfIn k).2).2.1.2 ξ hξHk hξκ⟩

/-- Helper: closedness of the Skolem-hull club `E ⊆ κ`. -/
private theorem diamondStat_skolemClub_closed
    {lam : Ordinal.{u}} {κ x₁ x₂ x₃ x₄ x₅ : ZFSet.{u}}
    (hκOrd : ZFSet.IsOrdinal κ)
    (hBaseSub : ∀ α ∈ κ,
      insert x₁ (insert x₂ (insert x₃ (insert x₄ (insert x₅ α)))) ⊆ lStage lam)
    {α : ZFSet.{u}} (hα : α ∈ κ) (hαne : α ≠ ∅)
    (hUnb : ∀ β ∈ α, ∃ γ ∈ ZFSet.sep (fun α => α ≠ ∅ ∧ ZFSet.omega.{u} ∈ α ∧
      ∀ ξ ∈ κ, ξ ∈ skolemHull (lStage lam) (lOrder lam)
        (insert x₁ (insert x₂ (insert x₃ (insert x₄ (insert x₅ α))))) ↔ ξ ∈ α) κ,
      β ∈ γ ∧ γ ∈ α) :
    α ∈ ZFSet.sep (fun α => α ≠ ∅ ∧ ZFSet.omega.{u} ∈ α ∧
      ∀ ξ ∈ κ, ξ ∈ skolemHull (lStage lam) (lOrder lam)
        (insert x₁ (insert x₂ (insert x₃ (insert x₄ (insert x₅ α))))) ↔ ξ ∈ α) κ := by
  let base (α : ZFSet.{u}) : ZFSet.{u} :=
    insert x₁ (insert x₂ (insert x₃ (insert x₄ (insert x₅ α))))
  let hull (α : ZFSet.{u}) : ZFSet.{u} := skolemHull (lStage lam) (lOrder lam) (base α)
  let E := ZFSet.sep (fun α => α ≠ ∅ ∧ ZFSet.omega.{u} ∈ α ∧ ∀ ξ ∈ κ, ξ ∈ hull α ↔ ξ ∈ α) κ
  have h0α : (∅ : ZFSet.{u}) ∈ α := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (Ordinal.toZFSet_zero ▸ ZFSet.isOrdinal_toZFSet 0)
        (hκOrd.mem hα) with hlt | heq | hgt
    · exact hlt
    · exact (hαne heq.symm).elim
    · exact (ZFSet.notMem_empty _ hgt).elim
  obtain ⟨γ₀, hγ₀E, _, hγ₀α⟩ := hUnb ∅ h0α
  have hWα : ZFSet.omega.{u} ∈ α :=
    (hκOrd.mem hα).isTransitive _ hγ₀α (ZFSet.mem_sep.mp hγ₀E).2.2.1
  refine ZFSet.mem_sep.mpr ⟨hα, hαne, hWα, fun ξ hξκ => ⟨fun hξH => ?_, fun hξα =>
    skolemHull_subset_base (hBaseSub α hα) (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ hξα)))))⟩⟩
  let I := { β : ZFSet.{u} // β ∈ E ∧ β ∈ α }
  have hIne : Nonempty I := ⟨⟨γ₀, hγ₀E, hγ₀α⟩⟩
  let Y : I → ZFSet.{u} := fun i => base i.val
  have hYSub : ∀ i : I, Y i ⊆ lStage lam := fun i =>
    hBaseSub i.val (ZFSet.mem_sep.mp i.property.1).1
  have hDir : ∀ i j : I, ∃ k : I, Y i ⊆ Y k ∧ Y j ⊆ Y k := fun i j => by
    have hiOrd := hκOrd.mem (ZFSet.mem_sep.mp i.property.1).1
    have hjOrd := hκOrd.mem (ZFSet.mem_sep.mp j.property.1).1
    rcases ZFSet.IsOrdinal.mem_trichotomous hiOrd hjOrd with hlt | heq | hgt
    · exact ⟨j, fun z hz => by
        simp only [Y, base, ZFSet.mem_insert_iff] at hz ⊢
        rcases hz with rfl | rfl | rfl | rfl | rfl | hzi
        · exact Or.inl rfl
        · exact Or.inr (Or.inl rfl)
        · exact Or.inr (Or.inr (Or.inl rfl))
        · exact Or.inr (Or.inr (Or.inr (Or.inl rfl)))
        · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))
        · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (hjOrd.isTransitive _ hlt hzi))))),
        fun _ h => h⟩
    · exact ⟨i, fun _ h => h, fun z hz => by
        have : j.val = i.val := heq.symm; simpa only [this, Y] using hz⟩
    · exact ⟨i, fun _ h => h, fun z hz => by
        simp only [Y, base, ZFSet.mem_insert_iff] at hz ⊢
        rcases hz with rfl | rfl | rfl | rfl | rfl | hzj
        · exact Or.inl rfl
        · exact Or.inr (Or.inl rfl)
        · exact Or.inr (Or.inr (Or.inl rfl))
        · exact Or.inr (Or.inr (Or.inr (Or.inl rfl)))
        · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))
        · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (hiOrd.isTransitive _ hgt hzj)))))⟩
  have hUnion : ∀ z, z ∈ base α ↔ ∃ i : I, z ∈ Y i := fun z => by
    simp only [Y, base, ZFSet.mem_insert_iff]
    constructor
    · rintro (rfl | rfl | rfl | rfl | rfl | hzα)
      · obtain ⟨i⟩ := hIne; exact ⟨i, Or.inl rfl⟩
      · obtain ⟨i⟩ := hIne; exact ⟨i, Or.inr (Or.inl rfl)⟩
      · obtain ⟨i⟩ := hIne; exact ⟨i, Or.inr (Or.inr (Or.inl rfl))⟩
      · obtain ⟨i⟩ := hIne; exact ⟨i, Or.inr (Or.inr (Or.inr (Or.inl rfl)))⟩
      · obtain ⟨i⟩ := hIne; exact ⟨i, Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))⟩
      · obtain ⟨γ, hγE, hzγ, hγα⟩ := hUnb z hzα
        exact ⟨⟨γ, hγE, hγα⟩, Or.inr (Or.inr (Or.inr (Or.inr (Or.inr hzγ))))⟩
    · rintro ⟨i, rfl | rfl | rfl | rfl | rfl | hzi⟩
      · exact Or.inl rfl
      · exact Or.inr (Or.inl rfl)
      · exact Or.inr (Or.inr (Or.inl rfl))
      · exact Or.inr (Or.inr (Or.inr (Or.inl rfl)))
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr
          ((hκOrd.mem hα).isTransitive _ i.property.2 hzi)))))
  obtain ⟨i, hξHi⟩ := (skolemHull_directed_union Y hYSub hDir hUnion ξ).mp hξH
  exact (hκOrd.mem hα).isTransitive _ i.property.2
    (((ZFSet.mem_sep.mp i.property.1).2.2.2 ξ hξκ).mp hξHi)

/-- Existence of the Skolem-hull club `E ⊆ κ` for any regular uncountable cardinal `κ ∈ M` and
5 parameters `x₁, ..., x₅ ∈ lStage lam`. -/
private theorem diamondStat_skolemClub_exists (hProp : SatisfiesAxLProp M)
    {lam : Ordinal.{u}} (hLamM : lam.toZFSet ∈ M)
    {κ x₁ x₂ x₃ x₄ x₅ : ZFSet.{u}} (hκM : κ ∈ M) (hReg : IsRegularUncountableIn M κ)
    (hx₁L : x₁ ∈ lStage lam) (hx₂L : x₂ ∈ lStage lam) (hx₃L : x₃ ∈ lStage lam)
    (hx₄L : x₄ ∈ lStage lam) (hx₅L : x₅ ∈ lStage lam) (hκL : κ ∈ lStage lam) :
    let base (α : ZFSet.{u}) : ZFSet.{u} :=
      insert x₁ (insert x₂ (insert x₃ (insert x₄ (insert x₅ α))))
    let hull (α : ZFSet.{u}) : ZFSet.{u} := skolemHull (lStage lam) (lOrder lam) (base α)
    let E := ZFSet.sep (fun α => α ≠ ∅ ∧ ZFSet.omega.{u} ∈ α ∧
      ∀ ξ ∈ κ, ξ ∈ hull α ↔ ξ ∈ α) κ
    E ∈ M ∧ IsClubInAt κ E := by
  obtain ⟨hBaseSub, hHullDef, hEM⟩ :=
    diamondStat_skolemClub_mem hProp hLamM hκM hx₁L hx₂L hx₃L hx₄L hx₅L hκL hReg.1.1
  exact ⟨hEM, fun _ h => (ZFSet.mem_sep.mp h).1,
    fun _ hα₀ => diamondStat_skolemClub_unbounded hProp hLamM hκM hReg
      hx₁L hx₂L hx₃L hx₄L hx₅L hBaseSub hHullDef hα₀,
    fun _ hα hαne hUnb => diamondStat_skolemClub_closed hReg.1.1 hBaseSub hα hαne hUnb⟩

/-! ## Section 6: Condensation Proof of `◇_stat(κ)` in `L` -/

/-- Helper: limit levels `lStage lam` are closed under Kuratowski ordered pairs. -/
private theorem pair_mem_lStage_of_limit {lam : Ordinal.{u}} (hLim : Order.IsSuccLimit lam)
    {a b : ZFSet.{u}} (ha : a ∈ lStage lam) (hb : b ∈ lStage lam) :
    ZFSet.pair a b ∈ lStage lam := by
  have h0 : lam ≠ 0 := hLim.ne_bot
  have hns : ∀ β, lam ≠ Order.succ β := fun β h => hLim.isSuccPrelimit β (h ▸ Order.covBy_succ β)
  obtain ⟨α₁, h₁, ha₁⟩ := (mem_lStage_limit h0 hns).mp ha
  obtain ⟨α₂, h₂, hb₂⟩ := (mem_lStage_limit h0 hns).mp hb
  have hmax : max α₁ α₂ < lam := max_lt h₁ h₂
  have hlt2 : Order.succ (Order.succ (max α₁ α₂)) < lam :=
    hLim.succ_lt (hLim.succ_lt hmax)
  exact (mem_lStage_limit h0 hns).mpr ⟨Order.succ (Order.succ (max α₁ α₂)), hlt2,
    pair_mem_lStage_add_two (lStage_mono (le_max_left α₁ α₂) ha₁)
      (lStage_mono (le_max_right α₁ α₂) hb₂)⟩

/-- Helper: an elementary Skolem hull `H ≺ lStage lam` (for limit `lam`) is closed under pairs. -/
private theorem skolemHull_pair_mem {lam : Ordinal.{u}} (hLim : Order.IsSuccLimit lam)
    {X a b : ZFSet.{u}} (ha : a ∈ skolemHull (lStage lam) (lOrder lam) X)
    (hb : b ∈ skolemHull (lStage lam) (lOrder lam) X) :
    ZFSet.pair a b ∈ skolemHull (lStage lam) (lOrder lam) X := by
  have hT : IsTransitiveClass { z : ZFSet.{u} | z ∈ lStage lam } :=
    fun _ _ hx hy => isTransitive_lStage lam _ hx hy
  have hWO : IsStrictWellOrder (lStage lam) (lOrder lam) := isStrictWellOrder_lOrder lam
  obtain ⟨φP, _, hφP⟩ := PureDelta0.isPair 1 2 0
  let ρ : ℕ → ZFSet.{u} := fun | 0 => a | _ => b
  have hρH : ∀ i, ρ i ∈ skolemHull (lStage lam) (lOrder lam) X := fun i => by
    cases i <;> assumption
  have hρL : ∀ i, ρ i ∈ lStage lam := fun i => skolemHull_subset_ambient (hρH i)
  have hL : Realize { z : ZFSet.{u} | z ∈ lStage lam } (ZFFormula.ex φP) ρ := by
    refine ⟨ZFSet.pair a b, pair_mem_lStage_of_limit hLim (hρL 0) (hρL 1), ?_⟩
    exact (hφP _ hT _ (fun i => by
      cases i with
      | zero => exact pair_mem_lStage_of_limit hLim (hρL 0) (hρL 1)
      | succ i => exact hρL i)).mpr rfl
  obtain ⟨p, hpH, hpReal⟩ := (skolemHull_realize_iff hWO (ZFFormula.ex φP) ρ hρH).mpr hL
  have hpRealL : Realize { z : ZFSet.{u} | z ∈ lStage lam } φP (envCons p ρ) :=
    (skolemHull_realize_iff hWO φP (envCons p ρ) (fun i => by
      cases i with | zero => exact hpH | succ i => exact hρH i)).mp hpReal
  have hpEq : p = ZFSet.pair a b :=
    (hφP _ hT _ (fun i => by
      cases i with
      | zero => exact skolemHull_subset_ambient hpH
      | succ i => exact hρL i)).mp hpRealL
  exact hpEq ▸ hpH

/-- Helper: if `ZFSet.pair a b ∈ skolemHull (lStage lam) (lOrder lam) X`, then `a, b ∈ H`. -/
private theorem skolemHull_pair_fst_snd_mem {lam : Ordinal.{u}} {X a b : ZFSet.{u}}
    (hp : ZFSet.pair a b ∈ skolemHull (lStage lam) (lOrder lam) X) :
    a ∈ skolemHull (lStage lam) (lOrder lam) X ∧
    b ∈ skolemHull (lStage lam) (lOrder lam) X := by
  have hT : IsTransitiveClass { z : ZFSet.{u} | z ∈ lStage lam } :=
    fun _ _ hx hy => isTransitive_lStage lam _ hx hy
  have hWO : IsStrictWellOrder (lStage lam) (lOrder lam) := isStrictWellOrder_lOrder lam
  have hpL : ZFSet.pair a b ∈ lStage lam := skolemHull_subset_ambient hp
  have haL : a ∈ lStage lam :=
    isTransitive_lStage lam _ (isTransitive_lStage lam _ hpL (ZFSet.mem_insert _ _))
      (ZFSet.mem_singleton.mpr rfl)
  have hbL : b ∈ lStage lam :=
    isTransitive_lStage lam _ (isTransitive_lStage lam _ hpL
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
  obtain ⟨φP, _, hφP⟩ := PureDelta0.isPair 1 0 2
  let ρ : ℕ → ZFSet.{u} := fun _ => ZFSet.pair a b
  have hρH : ∀ i, ρ i ∈ skolemHull (lStage lam) (lOrder lam) X := fun _ => hp
  have hL : Realize { z : ZFSet.{u} | z ∈ lStage lam } (ZFFormula.ex (ZFFormula.ex φP)) ρ :=
    ⟨a, haL, b, hbL, (hφP _ hT _ (fun i => by
      rcases i with _ | _ | i <;> [exact hbL; exact haL; exact hpL])).mpr rfl⟩
  obtain ⟨x, hxH, y, hyH, hxy⟩ :=
    (skolemHull_realize_iff hWO (ZFFormula.ex (ZFFormula.ex φP)) ρ hρH).mpr hL
  have hxyL := (skolemHull_realize_iff hWO φP (envCons y (envCons x ρ)) (fun i => by
    rcases i with _ | _ | i <;> [exact hyH; exact hxH; exact hp])).mp hxy
  have hEq : ZFSet.pair a b = ZFSet.pair x y :=
    (hφP _ hT _ (fun i => by
      rcases i with _ | _ | i <;>
        [exact skolemHull_subset_ambient hyH; exact skolemHull_subset_ambient hxH; exact hpL])).mp
      hxyL
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
  exact ⟨hxH, hyH⟩

/-- Helper: if `f ∈ H`, `a ∈ H`, `IsFunction f`, and `a ∈ dom f`, then `apply f a ∈ H`. -/
private theorem skolemHull_apply_mem {lam : Ordinal.{u}} {X f a : ZFSet.{u}}
    (hfH : f ∈ skolemHull (lStage lam) (lOrder lam) X)
    (haH : a ∈ skolemHull (lStage lam) (lOrder lam) X)
    (hfFunc : IsFunction f) (haDom : a ∈ dom f) :
    apply f a ∈ skolemHull (lStage lam) (lOrder lam) X := by
  have hT : IsTransitiveClass { z : ZFSet.{u} | z ∈ lStage lam } :=
    fun _ _ hx hy => isTransitive_lStage lam _ hx hy
  have hWO : IsStrictWellOrder (lStage lam) (lOrder lam) := isStrictWellOrder_lOrder lam
  have hfL : f ∈ lStage lam := skolemHull_subset_ambient hfH
  have haL : a ∈ lStage lam := skolemHull_subset_ambient haH
  have hpf : ZFSet.pair a (apply f a) ∈ f := pair_apply_mem hfFunc haDom
  have hyL : apply f a ∈ lStage lam :=
    isTransitive_lStage lam _ (isTransitive_lStage lam _ (isTransitive_lStage lam _ hfL hpf)
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
  obtain ⟨φP, _, hφP⟩ := PureDelta0.pair_mem 1 0 2
  let ρ : ℕ → ZFSet.{u} := fun | 0 => a | _ => f
  have hρH : ∀ i, ρ i ∈ skolemHull (lStage lam) (lOrder lam) X := fun i => by
    cases i <;> assumption
  have hL : Realize { z : ZFSet.{u} | z ∈ lStage lam } (ZFFormula.ex φP) ρ :=
    ⟨apply f a, hyL, (hφP _ hT _ (fun i => by
      cases i with
      | zero => exact hyL
      | succ i => cases i <;> assumption)).mpr hpf⟩
  obtain ⟨y, hyH, hyReal⟩ := (skolemHull_realize_iff hWO (ZFFormula.ex φP) ρ hρH).mpr hL
  have hyRealL := (skolemHull_realize_iff hWO φP (envCons y ρ) (fun i => by
    cases i with | zero => exact hyH | succ i => exact hρH i)).mp hyReal
  have hayf : ZFSet.pair a y ∈ f := (hφP _ hT _ (fun i => by
    cases i with
    | zero => exact skolemHull_subset_ambient hyH
    | succ i => cases i <;> assumption)).mp hyRealL
  have hyEq : y = apply f a := (apply_eq_of_mem hfFunc hayf).symm
  exact hyEq ▸ hyH

/-- Helper: Mostowski collapse of an elementary hull `H ≺ lStage lam` onto `lStage β` commutes
with ordered pairs. -/
private theorem mostowskiCollapse_pair {lam β : Ordinal.{u}} (hLim : Order.IsSuccLimit lam)
    {X a b : ZFSet.{u}}
    (hImg : mostowskiCollapse { z : ZFSet.{u} | z ∈ skolemHull (lStage lam) (lOrder lam) X } ''
      { z : ZFSet.{u} | z ∈ skolemHull (lStage lam) (lOrder lam) X } =
      { z : ZFSet.{u} | z ∈ lStage β })
    (ha : a ∈ skolemHull (lStage lam) (lOrder lam) X)
    (hb : b ∈ skolemHull (lStage lam) (lOrder lam) X) :
    mostowskiCollapse { z : ZFSet.{u} | z ∈ skolemHull (lStage lam) (lOrder lam) X }
      (ZFSet.pair a b) =
    ZFSet.pair
      (mostowskiCollapse { z : ZFSet.{u} | z ∈ skolemHull (lStage lam) (lOrder lam) X } a)
      (mostowskiCollapse { z : ZFSet.{u} | z ∈ skolemHull (lStage lam) (lOrder lam) X } b) := by
  let H := skolemHull (lStage lam) (lOrder lam) X
  let π := mostowskiCollapse { z : ZFSet.{u} | z ∈ H }
  have hWO : IsStrictWellOrder (lStage lam) (lOrder lam) := isStrictWellOrder_lOrder lam
  have hTL : IsTransitiveClass { z : ZFSet.{u} | z ∈ lStage lam } :=
    fun _ _ hx hy => isTransitive_lStage lam _ hx hy
  have hTβ : IsTransitiveClass { z : ZFSet.{u} | z ∈ lStage β } :=
    fun _ _ hx hy => isTransitive_lStage β _ hx hy
  have hHExt : IsExtensionalIn { z : ZFSet.{u} | z ∈ H } :=
    skolemHull_isExtensionalIn (isTransitive_lStage lam) hWO
  have hpH : ZFSet.pair a b ∈ H := skolemHull_pair_mem hLim ha hb
  obtain ⟨φP, _, hφP⟩ := PureDelta0.isPair 0 1 2
  let ρ : ℕ → ZFSet.{u} := fun | 0 => a | 1 => b | _ => ZFSet.pair a b
  have hρH : ∀ i, ρ i ∈ H := fun i => by rcases i with _ | _ | i <;> assumption
  have hL : Realize { z : ZFSet.{u} | z ∈ lStage lam } φP ρ :=
    (hφP _ hTL ρ (fun i => skolemHull_subset_ambient (hρH i))).mpr rfl
  have hH : Realize { z : ZFSet.{u} | z ∈ H } φP ρ :=
    (skolemHull_realize_iff hWO φP ρ hρH).mpr hL
  have hβ : Realize { z : ZFSet.{u} | z ∈ lStage β } φP (π ∘ ρ) := by
    rw [← hImg]
    exact (realize_mostowskiCollapse_image hHExt φP ρ hρH).mpr hH
  have hπρ : ∀ i, π (ρ i) ∈ lStage β := fun i => by
    have : π (ρ i) ∈ π '' { z : ZFSet.{u} | z ∈ H } := ⟨ρ i, hρH i, rfl⟩
    rwa [hImg] at this
  exact (hφP _ hTβ (π ∘ ρ) hπρ).mp hβ

/-- `PureFormula` expressing that no `q' <_L q` in `T` is a counterexample `(h, D)` for `(κ, S, g)`
(`0=κ, 1=S, 2=g, 3=q`). -/
private theorem pureFormula_noSmallerCounterex :
    PureFormula (fun T (ρ : ℕ → ZFSet.{u}) =>
      ∀ q' ∈ T, IsLOrderLt T q' (ρ 3) →
        ¬ (∃ h D, q' = ZFSet.pair h D ∧ ZFSet.IsFunc (ρ 0) (ρ 0) h ∧ IsClubInAt (ρ 0) D ∧
            ∀ ξ ∈ D, (∃ y ∈ T, ZFSet.pair h y ∈ ρ 1 ∧ ξ ∈ y) →
              ∃ h' ∈ T, ZFSet.pair ξ h' ∈ ρ 2 ∧
                ¬ ((∀ p ∈ h, (∃ a ∈ ξ, ∃ u ∈ ρ 0, p = ZFSet.pair a u) → p ∈ h') ∧
                   (∀ p ∈ h', p ∈ h ∧ ∃ a ∈ ξ, ∃ u ∈ ρ 0, p = ZFSet.pair a u)))) := by
  have hHitS : PureFormula (fun T (ρ : ℕ → ZFSet.{u}) =>
      ∃ y ∈ T, ZFSet.pair (ρ 2) y ∈ ρ 5 ∧ ρ 0 ∈ y) :=
    PureFormula.ex ((PureDelta0.pair_mem 3 0 6).and (PureDelta0.mem 1 0)).toPureFormula
  have hMissG : PureFormula (fun T (ρ : ℕ → ZFSet.{u}) =>
      ∃ h' ∈ T, ZFSet.pair (ρ 0) h' ∈ ρ 6 ∧
        ¬ ((∀ p ∈ ρ 2, (∃ a ∈ ρ 0, ∃ u ∈ ρ 4, p = ZFSet.pair a u) → p ∈ h') ∧
           (∀ p ∈ h', p ∈ ρ 2 ∧ ∃ a ∈ ρ 0, ∃ u ∈ ρ 4, p = ZFSet.pair a u))) := by
    have hEqR : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∀ p ∈ ρ 3, (∃ a ∈ ρ 1, ∃ u ∈ ρ 5, p = ZFSet.pair a u) → p ∈ ρ 0) ∧
        (∀ p ∈ ρ 0, p ∈ ρ 3 ∧ ∃ a ∈ ρ 1, ∃ u ∈ ρ 5, p = ZFSet.pair a u)) :=
      (PureDelta0.ball 3 ((PureDelta0.bex 2 (PureDelta0.bex 7 (PureDelta0.isPair 1 0 2))).imp
        (PureDelta0.mem 0 1))).and
        (PureDelta0.ball 0 ((PureDelta0.mem 0 4).and
          (PureDelta0.bex 2 (PureDelta0.bex 7 (PureDelta0.isPair 1 0 2)))))
    exact PureFormula.ex ((PureDelta0.pair_mem 1 0 7).and hEqR.not).toPureFormula
  have hBad : PureFormula (fun T (ρ : ℕ → ZFSet.{u}) =>
      ∃ h ∈ T, ∃ D ∈ T, ρ 0 = ZFSet.pair h D ∧ ZFSet.IsFunc (ρ 1) (ρ 1) h ∧ IsClubInAt (ρ 1) D ∧
        ∀ ξ ∈ D, (∃ y ∈ T, ZFSet.pair h y ∈ ρ 2 ∧ ξ ∈ y) →
          ∃ h' ∈ T, ZFSet.pair ξ h' ∈ ρ 3 ∧
            ¬ ((∀ p ∈ h, (∃ a ∈ ξ, ∃ u ∈ ρ 1, p = ZFSet.pair a u) → p ∈ h') ∧
               (∀ p ∈ h', p ∈ h ∧ ∃ a ∈ ξ, ∃ u ∈ ρ 1, p = ZFSet.pair a u))) :=
    PureFormula.ex (PureFormula.ex
      ((PureDelta0.isPair 1 0 2).toPureFormula.and
        ((PureDelta0.isFunc 3 3 1).toPureFormula.and
          ((pureDelta0_isClubInAt 3 0).toPureFormula.and
            (PureFormula.ball 0 (hHitS.imp hMissG))))))
  have hAll := PureFormula.all ((pureFormula_isLOrderLt 0 4).imp hBad.not)
  refine hAll.of_iff fun T hT ρ _ => forall_congr' fun q' => forall_congr' fun hq' =>
    imp_congr_right fun _ => not_congr ?_
  constructor
  · rintro ⟨h, _, D, _, hq'Eq, hRest⟩; exact ⟨h, D, hq'Eq, hRest⟩
  · rintro ⟨h, D, rfl, hRest⟩
    have hhT : h ∈ T := hT (hT hq' (ZFSet.mem_insert _ _)) (ZFSet.mem_singleton.mpr rfl)
    have hDT : D ∈ T := hT (hT hq' (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
    exact ⟨h, hhT, D, hDT, rfl, hRest⟩

/-- Helper: evaluate the Mostowski collapse `π : H ≃ lStage β` on `(κ, S, g, f₀, C₀)` at a point
`α ∈ C₀ ∩ E` of the Skolem-hull club. -/
private theorem diamondStat_collapse_eval {lam β : Ordinal.{u}}
    (hLamLim : Order.IsSuccLimit lam)
    {κ S g f₀ C₀ α : ZFSet.{u}}
    (hκM : κ ∈ M) (hκOrd : ZFSet.IsOrdinal κ) (h0κ : (∅ : ZFSet.{u}) ∈ κ)
    (hSys : IsStationarySystemIn M κ S)
    (hgFunc : ZFSet.IsFunc κ (TransitiveModel.powersetIn M (ZFSet.prod κ κ)) g)
    (hgSub : ∀ ξ ∈ κ, ZFSet.IsFunc ξ ξ (apply g ξ))
    (hf₀Func : ZFSet.IsFunc κ κ f₀) (hC₀Club : IsClubInAt κ C₀)
    (hακ : α ∈ κ)
    (hHullInt : ∀ ξ ∈ κ, ξ ∈ skolemHull (lStage lam) (lOrder lam)
      (insert κ (insert S (insert g (insert f₀ (insert C₀ α))))) ↔ ξ ∈ α)
    (hBaseH : insert κ (insert S (insert g (insert f₀ (insert C₀ α)))) ⊆
      skolemHull (lStage lam) (lOrder lam)
        (insert κ (insert S (insert g (insert f₀ (insert C₀ α))))))
    (hβM : lStage β ∈ M)
    (hπMem : ∀ x ∈ skolemHull (lStage lam) (lOrder lam)
        (insert κ (insert S (insert g (insert f₀ (insert C₀ α))))),
      ∀ y ∈ skolemHull (lStage lam) (lOrder lam)
        (insert κ (insert S (insert g (insert f₀ (insert C₀ α))))),
      x ∈ y ↔
        mostowskiCollapse { z : ZFSet.{u} | z ∈ skolemHull (lStage lam) (lOrder lam)
          (insert κ (insert S (insert g (insert f₀ (insert C₀ α))))) } x ∈
        mostowskiCollapse { z : ZFSet.{u} | z ∈ skolemHull (lStage lam) (lOrder lam)
          (insert κ (insert S (insert g (insert f₀ (insert C₀ α))))) } y)
    (hπSurj : ∀ z ∈ lStage β, ∃ x ∈ skolemHull (lStage lam) (lOrder lam)
        (insert κ (insert S (insert g (insert f₀ (insert C₀ α))))),
      mostowskiCollapse { z : ZFSet.{u} | z ∈ skolemHull (lStage lam) (lOrder lam)
        (insert κ (insert S (insert g (insert f₀ (insert C₀ α))))) } x = z)
    (hImg : mostowskiCollapse { z : ZFSet.{u} | z ∈ skolemHull (lStage lam) (lOrder lam)
        (insert κ (insert S (insert g (insert f₀ (insert C₀ α))))) } ''
      { z : ZFSet.{u} | z ∈ skolemHull (lStage lam) (lOrder lam)
        (insert κ (insert S (insert g (insert f₀ (insert C₀ α))))) } =
      { z : ZFSet.{u} | z ∈ lStage β }) :
    let H := skolemHull (lStage lam) (lOrder lam)
      (insert κ (insert S (insert g (insert f₀ (insert C₀ α)))))
    let π := mostowskiCollapse { z : ZFSet.{u} | z ∈ H }
    (∀ z ∈ α, π z = z) ∧
    π κ = α ∧ π f₀ = restrict f₀ α ∧ π C₀ = C₀ ∩ α ∧ π g = restrict g α ∧
    π (ZFSet.pair f₀ C₀) = ZFSet.pair (restrict f₀ α) (C₀ ∩ α) ∧
    ZFSet.IsFunc α α (restrict f₀ α) ∧ IsClubInAt α (C₀ ∩ α) ∧
    (∀ ξ ∈ α, apply g ξ ∈ lStage β) ∧
    (∀ h' ∈ lStage β, ZFSet.IsFunc α α h' → ∀ y ∈ lStage β, ZFSet.pair h' y ∈ π S →
      ∀ ξ ∈ α, ξ ∈ y → ξ ∈ apply S (zeroExt κ α h')) := by
  let H := skolemHull (lStage lam) (lOrder lam)
    (insert κ (insert S (insert g (insert f₀ (insert C₀ α)))))
  let π := mostowskiCollapse { z : ZFSet.{u} | z ∈ H }
  have hWO : IsStrictWellOrder (lStage lam) (lOrder lam) := isStrictWellOrder_lOrder lam
  have hTL : IsTransitiveClass { z : ZFSet.{u} | z ∈ lStage lam } :=
    fun _ _ hx hy => isTransitive_lStage lam _ hx hy
  have hTβ : IsTransitiveClass { z : ZFSet.{u} | z ∈ lStage β } :=
    fun _ _ hx hy => isTransitive_lStage β _ hx hy
  have hHExt : IsExtensionalIn { z : ZFSet.{u} | z ∈ H } :=
    skolemHull_isExtensionalIn (isTransitive_lStage lam) hWO
  have hπPairEq : ∀ {a b : ZFSet.{u}}, a ∈ H → b ∈ H →
      π (ZFSet.pair a b) = ZFSet.pair (π a) (π b) := fun ha hb =>
    mostowskiCollapse_pair hLamLim hImg ha hb
  have hκH : κ ∈ H := hBaseH (by simp only [ZFSet.mem_insert_iff, true_or])
  have hSH : S ∈ H := hBaseH (by simp only [ZFSet.mem_insert_iff, true_or, or_true])
  have hgH : g ∈ H := hBaseH (by simp only [ZFSet.mem_insert_iff, true_or, or_true])
  have hf₀H : f₀ ∈ H := hBaseH (by simp only [ZFSet.mem_insert_iff, true_or, or_true])
  have hC₀H : C₀ ∈ H := hBaseH (by simp only [ZFSet.mem_insert_iff, true_or, or_true])
  have hαH : α ⊆ H := fun z hz => hBaseH (by simp only [ZFSet.mem_insert_iff, hz, or_true])
  have hαOrd : ZFSet.IsOrdinal α := hκOrd.mem hακ
  have hFixα : ∀ z ∈ α, π z = z := mostowskiCollapse_eq_self_of_transitive hαH hαOrd.isTransitive
  have hπκ : π κ = α := by
    ext z; rw [mem_mostowskiCollapse]; simp only [Set.mem_ofPred_eq]
    exact ⟨fun ⟨w, hwH, hwκ, hwz⟩ => hwz ▸ by
        have hwα := (hHullInt w hwκ).mp hwH; change π w ∈ α; rwa [hFixα w hwα],
      fun hzα => ⟨z, hαH hzα, hκOrd.isTransitive _ hακ hzα, hFixα z hzα⟩⟩
  have hπC₀ : π C₀ = C₀ ∩ α := by
    ext z; rw [mem_mostowskiCollapse, ZFSet.mem_inter]; simp only [Set.mem_ofPred_eq]
    exact ⟨fun ⟨w, hwH, hwC, hwz⟩ => hwz ▸ by
        have hwα := (hHullInt w (hC₀Club.1 hwC)).mp hwH
        change π w ∈ C₀ ∧ π w ∈ α; rw [hFixα w hwα]; exact ⟨hwC, hwα⟩,
      fun ⟨hzC, hzα⟩ => ⟨z, hαH hzα, hzC, hFixα z hzα⟩⟩
  have hπf₀ : π f₀ = restrict f₀ α := by
    ext z; rw [mem_mostowskiCollapse, mem_restrict]; simp only [Set.mem_ofPred_eq]
    constructor
    · rintro ⟨p, hpH, hpf, rfl⟩
      obtain ⟨ξ, hξκ, u, huκ, rfl⟩ := ZFSet.mem_prod.mp (hf₀Func.1 hpf)
      obtain ⟨hξH, huH⟩ := skolemHull_pair_fst_snd_mem hpH
      have hξα : ξ ∈ α := (hHullInt ξ hξκ).mp hξH
      have huα : u ∈ α := (hHullInt u huκ).mp huH
      have hπp : π (ZFSet.pair ξ u) = ZFSet.pair ξ u := by
        rw [hπPairEq hξH huH, hFixα ξ hξα, hFixα u huα]
      change π (ZFSet.pair ξ u) ∈ f₀ ∧ ∃ a ∈ α, ∃ b, π (ZFSet.pair ξ u) = ZFSet.pair a b
      rw [hπp]; exact ⟨hpf, ξ, hξα, u, rfl⟩
    · rintro ⟨hzf, ξ, hξα, u, rfl⟩
      have hξκ : ξ ∈ κ := hκOrd.isTransitive _ hακ hξα
      have huEq : u = apply f₀ ξ := (apply_eq_of_mem (isFunction_of_isFunc hf₀Func) hzf).symm
      have huH : u ∈ H := huEq ▸ skolemHull_apply_mem hf₀H (hαH hξα)
        (isFunction_of_isFunc hf₀Func) ((dom_eq_of_isFunc hf₀Func).symm ▸ hξκ)
      have huα : u ∈ α := (hHullInt u (ZFSet.pair_mem_prod.mp (hf₀Func.1 hzf)).2).mp huH
      refine ⟨ZFSet.pair ξ u, skolemHull_pair_mem hLamLim (hαH hξα) huH, hzf, ?_⟩
      change π (ZFSet.pair ξ u) = ZFSet.pair ξ u
      rw [hπPairEq (hαH hξα) huH, hFixα ξ hξα, hFixα u huα]
  have hFixgVal : ∀ ξ ∈ α, apply g ξ ∈ H ∧ π (apply g ξ) = apply g ξ := by
    intro ξ hξα
    have hξκ : ξ ∈ κ := hκOrd.isTransitive _ hακ hξα
    have hgξH : apply g ξ ∈ H := skolemHull_apply_mem hgH (hαH hξα)
      (isFunction_of_isFunc hgFunc) ((dom_eq_of_isFunc hgFunc).symm ▸ hξκ)
    refine ⟨hgξH, ?_⟩
    have hgξF := hgSub ξ hξκ
    ext w; rw [mem_mostowskiCollapse]; simp only [Set.mem_ofPred_eq]
    constructor
    · rintro ⟨p, _, hpg, rfl⟩
      obtain ⟨a, haξ, b, hbξ, rfl⟩ := ZFSet.mem_prod.mp (hgξF.1 hpg)
      have haα : a ∈ α := hαOrd.isTransitive _ hξα haξ
      have hbα : b ∈ α := hαOrd.isTransitive _ hξα hbξ
      change π (ZFSet.pair a b) ∈ apply g ξ
      rw [hπPairEq (hαH haα) (hαH hbα), hFixα a haα, hFixα b hbα]
      exact hpg
    · intro hwg
      obtain ⟨a, haξ, b, hbξ, rfl⟩ := ZFSet.mem_prod.mp (hgξF.1 hwg)
      have haα : a ∈ α := hαOrd.isTransitive _ hξα haξ
      have hbα : b ∈ α := hαOrd.isTransitive _ hξα hbξ
      refine ⟨ZFSet.pair a b, skolemHull_pair_mem hLamLim (hαH haα) (hαH hbα), hwg, ?_⟩
      change π (ZFSet.pair a b) = ZFSet.pair a b
      rw [hπPairEq (hαH haα) (hαH hbα), hFixα a haα, hFixα b hbα]
  have hπg : π g = restrict g α := by
    ext z; rw [mem_mostowskiCollapse, mem_restrict]; simp only [Set.mem_ofPred_eq]
    constructor
    · rintro ⟨p, hpH, hpg, rfl⟩
      obtain ⟨ξ, hξκ, h, _, rfl⟩ := ZFSet.mem_prod.mp (hgFunc.1 hpg)
      obtain ⟨hξH, hhH⟩ := skolemHull_pair_fst_snd_mem hpH
      have hξα : ξ ∈ α := (hHullInt ξ hξκ).mp hξH
      have hhEq : h = apply g ξ := (apply_eq_of_mem (isFunction_of_isFunc hgFunc) hpg).symm
      change π (ZFSet.pair ξ h) ∈ g ∧ ∃ a ∈ α, ∃ b, π (ZFSet.pair ξ h) = ZFSet.pair a b
      rw [hπPairEq hξH hhH, hFixα ξ hξα, hhEq, (hFixgVal ξ hξα).2]
      exact ⟨hhEq ▸ hpg, ξ, hξα, apply g ξ, rfl⟩
    · rintro ⟨hzg, ξ, hξα, h, rfl⟩
      have hhEq : h = apply g ξ := (apply_eq_of_mem (isFunction_of_isFunc hgFunc) hzg).symm
      have hhH : h ∈ H := hhEq ▸ (hFixgVal ξ hξα).1
      refine ⟨ZFSet.pair ξ h, skolemHull_pair_mem hLamLim (hαH hξα) hhH, hzg, ?_⟩
      change π (ZFSet.pair ξ h) = ZFSet.pair ξ h
      rw [hπPairEq (hαH hξα) hhH, hFixα ξ hξα, hhEq, (hFixgVal ξ hξα).2]
  have hπPair : π (ZFSet.pair f₀ C₀) = ZFSet.pair (restrict f₀ α) (C₀ ∩ α) := by
    rw [hπPairEq hf₀H hC₀H, hπf₀, hπC₀]
  have hf₀rFunc : ZFSet.IsFunc α α (restrict f₀ α) := by
    refine ⟨fun p hp => ?_, fun ξ hξα => ?_⟩
    · obtain ⟨hpf, ξ, hξα, u, rfl⟩ := mem_restrict.mp hp
      have hξκ : ξ ∈ κ := hκOrd.isTransitive _ hακ hξα
      have huEq : u = apply f₀ ξ := (apply_eq_of_mem (isFunction_of_isFunc hf₀Func) hpf).symm
      have huH : u ∈ H := huEq ▸ skolemHull_apply_mem hf₀H (hαH hξα)
        (isFunction_of_isFunc hf₀Func) ((dom_eq_of_isFunc hf₀Func).symm ▸ hξκ)
      exact ZFSet.pair_mem_prod.mpr
        ⟨hξα, (hHullInt u (ZFSet.pair_mem_prod.mp (hf₀Func.1 hpf)).2).mp huH⟩
    · obtain ⟨u, hξu, hUniq⟩ := hf₀Func.2 ξ (hκOrd.isTransitive _ hακ hξα)
      exact ⟨u, mem_restrict.mpr ⟨hξu, ξ, hξα, u, rfl⟩,
        fun u' hu' => hUniq u' (mem_restrict.mp hu').1⟩
  have hC₀rClub : IsClubInAt α (C₀ ∩ α) := by
    obtain ⟨φC, _, hφC⟩ := pureDelta0_isClubInAt 0 1
    let ρ : ℕ → ZFSet.{u} := fun | 0 => κ | _ => C₀
    have hρH : ∀ i, ρ i ∈ H := fun i => by cases i <;> assumption
    have hL : Realize { z : ZFSet.{u} | z ∈ lStage lam } φC ρ :=
      (hφC _ hTL ρ (fun i => skolemHull_subset_ambient (hρH i))).mpr hC₀Club
    have hH : Realize { z : ZFSet.{u} | z ∈ H } φC ρ :=
      (skolemHull_realize_iff hWO φC ρ hρH).mpr hL
    have hβ : Realize { z : ZFSet.{u} | z ∈ lStage β } φC (π ∘ ρ) := by
      rw [← hImg]; exact (realize_mostowskiCollapse_image hHExt φC ρ hρH).mpr hH
    have hπρ : ∀ i, π (ρ i) ∈ lStage β := fun i => by
      have : π (ρ i) ∈ π '' { z : ZFSet.{u} | z ∈ H } := ⟨ρ i, hρH i, rfl⟩
      rwa [hImg] at this
    simpa only [Function.comp_apply, ρ, hπκ, hπC₀] using (hφC _ hTβ (π ∘ ρ) hπρ).mp hβ
  have hgValβ : ∀ ξ ∈ α, apply g ξ ∈ lStage β := fun ξ hξα => by
    have : π (apply g ξ) ∈ π '' { z : ZFSet.{u} | z ∈ H } := ⟨apply g ξ, (hFixgVal ξ hξα).1, rfl⟩
    rw [hImg, (hFixgVal ξ hξα).2] at this; exact this
  have hπSBack : ∀ h' ∈ lStage β, ZFSet.IsFunc α α h' → ∀ y ∈ lStage β,
      ZFSet.pair h' y ∈ π S → ∀ ξ ∈ α, ξ ∈ y → ξ ∈ apply S (zeroExt κ α h') := by
    intro h' hh'β hh'F y hyβ hpπS ξ hξα hξy
    obtain ⟨h, hhH, rfl⟩ := hπSurj h' hh'β
    obtain ⟨yH, hyH, rfl⟩ := hπSurj y hyβ
    have hpH : ZFSet.pair h yH ∈ H := skolemHull_pair_mem hLamLim hhH hyH
    have hpyS : ZFSet.pair h yH ∈ S := by
      have h1 : π (ZFSet.pair h yH) ∈ π S := by
        rw [hπPairEq hhH hyH]; exact hpπS
      exact (hπMem _ hpH _ hSH).mpr h1
    have hhFuns : h ∈ funsIn M κ κ := (ZFSet.pair_mem_prod.mp (hSys.1.1 hpyS)).1
    have hhF : ZFSet.IsFunc κ κ h := ((mem_funsIn hκM hκM).mp hhFuns).2
    have hyHEq : yH = apply S h := (apply_eq_of_mem (isFunction_of_isFunc hSys.1) hpyS).symm
    have hξyH : ξ ∈ yH := (hπMem _ (hαH hξα) _ hyH).mpr
      (by change π ξ ∈ π yH; rw [hFixα ξ hξα]; exact hξy)
    have hh'M : π h ∈ M := TransitiveModel.trans hβM hh'β
    obtain ⟨hExtFuns, hExtAg, _⟩ := zeroExt_props hκM hκOrd h0κ hακ hh'M hh'F
    have hAgree : ∀ δ ∈ ξ, apply h δ = apply (zeroExt κ α (π h)) δ := fun δ hδξ => by
      have hδα : δ ∈ α := hαOrd.isTransitive _ hξα hδξ
      have huα : apply (π h) δ ∈ α := apply_mem_codomain hh'F hδα
      have hpπh : ZFSet.pair δ (apply (π h) δ) ∈ π h :=
        pair_apply_mem (isFunction_of_isFunc hh'F) ((dom_eq_of_isFunc hh'F).symm ▸ hδα)
      have hph : ZFSet.pair δ (apply (π h) δ) ∈ h := by
        have h1 : π (ZFSet.pair δ (apply (π h) δ)) ∈ π h := by
          rw [hπPairEq (hαH hδα) (hαH huα), hFixα δ hδα, hFixα _ huα]; exact hpπh
        exact (hπMem _ (skolemHull_pair_mem hLamLim (hαH hδα) (hαH huα)) _ hhH).mpr h1
      rw [apply_eq_of_mem (isFunction_of_isFunc hhF) hph, hExtAg δ hδα]
    exact (hSys.2.2 h hhFuns (zeroExt κ α (π h)) hExtFuns ξ (hκOrd.isTransitive _ hακ hξα)
      hAgree).mp (hyHEq ▸ hξyH)
  exact ⟨hFixα, hπκ, hπf₀, hπC₀, hπg, hπPair, hf₀rFunc, hC₀rClub, hgValβ, hπSBack⟩

/-- Helper: transfer `NoSmallerCounterex` from `lStage lam` via `H ≺ lStage lam` and
`π : H ≃ lStage β`. -/
private theorem diamondStat_transfer_noSmall {θ₀ lam β : Ordinal.{u}}
    (hLamLim : Order.IsSuccLimit lam) (hLamOm : Ordinal.omega0.{u} < lam) (hθ₀LtLam : θ₀ < lam)
    {κ S g f₀ C₀ α : ZFSet.{u}}
    (hκM : κ ∈ M) (hStageM : lStage lam ∈ M)
    (hPowκLθ₀ : TransitiveModel.powersetIn M κ ∈ lStage θ₀)
    (hSys : IsStationarySystemIn M κ S)
    (hgFunc : ZFSet.IsFunc κ (TransitiveModel.powersetIn M (ZFSet.prod κ κ)) g)
    (hp₀Lθ₀ : ZFSet.pair f₀ C₀ ∈ lStage θ₀)
    (hp₀Min : ∀ q' ∈ lStage θ₀,
      (∃ f' C', q' = ZFSet.pair f' C' ∧ f' ∈ funsIn M κ κ ∧ C' ∈ M ∧ IsClubInAt κ C' ∧
        ∀ ξ ∈ C', ξ ∈ apply S f' → restrict f' ξ ≠ apply g ξ) →
      ZFSet.pair q' (ZFSet.pair f₀ C₀) ∉ lOrder θ₀)
    (hBaseH : insert κ (insert S (insert g (insert f₀ (insert C₀ α)))) ⊆
      skolemHull (lStage lam) (lOrder lam)
        (insert κ (insert S (insert g (insert f₀ (insert C₀ α))))))
    (hImg : mostowskiCollapse { z : ZFSet.{u} | z ∈ skolemHull (lStage lam) (lOrder lam)
        (insert κ (insert S (insert g (insert f₀ (insert C₀ α))))) } ''
      { z : ZFSet.{u} | z ∈ skolemHull (lStage lam) (lOrder lam)
        (insert κ (insert S (insert g (insert f₀ (insert C₀ α))))) } =
      { z : ZFSet.{u} | z ∈ lStage β })
    (hπκ : mostowskiCollapse { z : ZFSet.{u} | z ∈ skolemHull (lStage lam) (lOrder lam)
        (insert κ (insert S (insert g (insert f₀ (insert C₀ α))))) } κ = α)
    (hπg : mostowskiCollapse { z : ZFSet.{u} | z ∈ skolemHull (lStage lam) (lOrder lam)
        (insert κ (insert S (insert g (insert f₀ (insert C₀ α))))) } g = restrict g α)
    (hπPair0 : mostowskiCollapse { z : ZFSet.{u} | z ∈ skolemHull (lStage lam) (lOrder lam)
        (insert κ (insert S (insert g (insert f₀ (insert C₀ α))))) } (ZFSet.pair f₀ C₀) =
      ZFSet.pair (restrict f₀ α) (C₀ ∩ α)) :
    let H := skolemHull (lStage lam) (lOrder lam)
      (insert κ (insert S (insert g (insert f₀ (insert C₀ α)))))
    let π := mostowskiCollapse { z : ZFSet.{u} | z ∈ H }
    ∀ q' ∈ lStage β,
      IsLOrderLt { z : ZFSet.{u} | z ∈ lStage β } q' (ZFSet.pair (restrict f₀ α) (C₀ ∩ α)) →
      ¬ (∃ h D, q' = ZFSet.pair h D ∧ ZFSet.IsFunc α α h ∧ IsClubInAt α D ∧
          ∀ ξ ∈ D, (∃ y ∈ lStage β, ZFSet.pair h y ∈ π S ∧ ξ ∈ y) →
            ∃ h' ∈ lStage β, ZFSet.pair ξ h' ∈ restrict g α ∧
              ¬ ((∀ p ∈ h, (∃ a ∈ ξ, ∃ u ∈ α, p = ZFSet.pair a u) → p ∈ h') ∧
                 (∀ p ∈ h', p ∈ h ∧ ∃ a ∈ ξ, ∃ u ∈ α, p = ZFSet.pair a u))) := by
  let H := skolemHull (lStage lam) (lOrder lam)
    (insert κ (insert S (insert g (insert f₀ (insert C₀ α)))))
  let π := mostowskiCollapse { z : ZFSet.{u} | z ∈ H }
  have hT := TransitiveModel.trans (M := M)
  have hWOlam : IsStrictWellOrder (lStage lam) (lOrder lam) := isStrictWellOrder_lOrder lam
  have hTL : IsTransitiveClass { z : ZFSet.{u} | z ∈ lStage lam } :=
    fun _ _ hx hy => isTransitive_lStage lam _ hx hy
  have hTβ : IsTransitiveClass { z : ZFSet.{u} | z ∈ lStage β } :=
    fun _ _ hx hy => isTransitive_lStage β _ hx hy
  have hHExt : IsExtensionalIn { z : ZFSet.{u} | z ∈ H } :=
    skolemHull_isExtensionalIn (isTransitive_lStage lam) hWOlam
  obtain ⟨φNS, hφNS⟩ := pureFormula_noSmallerCounterex.{u}.exists_formula
  have hκH : κ ∈ H := hBaseH (ZFSet.mem_insert _ _)
  have hSH : S ∈ H := hBaseH (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))
  have hgH : g ∈ H := hBaseH (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
    (ZFSet.mem_insert _ _)))
  have hf₀H : f₀ ∈ H := hBaseH (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
    (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))))
  have hC₀H : C₀ ∈ H := hBaseH (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
    (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)))))
  let ρ : ℕ → ZFSet.{u} := fun | 0 => κ | 1 => S | 2 => g | _ => ZFSet.pair f₀ C₀
  have hρH : ∀ i, ρ i ∈ H := fun i => by
    rcases i with _ | _ | _ | i <;>
      first | exact skolemHull_pair_mem hLamLim hf₀H hC₀H | assumption
  have hHoldLam : Realize { z : ZFSet.{u} | z ∈ lStage lam } φNS ρ := by
    refine (hφNS _ hTL ρ (fun i => skolemHull_subset_ambient (hρH i))).mpr ?_
    rintro q' hq'L hLt ⟨h, D, rfl, hhF, hDC, hMiss⟩
    have hLtOrd : ZFSet.pair (ZFSet.pair h D) (ZFSet.pair f₀ C₀) ∈ lOrder lam :=
      (isLOrderLt_lStage_iff hLamLim hLamOm).mp hLt
    obtain ⟨hq'θ₀, hLtθ₀⟩ :=
      (lOrder_end_extension hθ₀LtLam).2 _ hq'L _ hp₀Lθ₀ hLtOrd
    have hhL : h ∈ lStage lam :=
      isTransitive_lStage lam _ (isTransitive_lStage lam _ hq'L (ZFSet.mem_insert _ _))
        (ZFSet.mem_singleton.mpr rfl)
    have hDL : D ∈ lStage lam :=
      isTransitive_lStage lam _ (isTransitive_lStage lam _ hq'L
        (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
        (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
    have hhFuns : h ∈ funsIn M κ κ := (mem_funsIn hκM hκM).mpr ⟨hT hStageM hhL, hhF⟩
    refine hp₀Min (ZFSet.pair h D) hq'θ₀ ⟨h, D, rfl, hhFuns, hT hStageM hDL, hDC,
      fun ξ hξD hξS hEq => ?_⟩ hLtθ₀
    have hpS : ZFSet.pair h (apply S h) ∈ S :=
      pair_apply_mem (isFunction_of_isFunc hSys.1) ((dom_eq_of_isFunc hSys.1).symm ▸ hhFuns)
    have hyL : apply S h ∈ lStage lam :=
      lStage_mono (le_of_lt hθ₀LtLam)
        (isTransitive_lStage θ₀ _ hPowκLθ₀ (ZFSet.pair_mem_prod.mp (hSys.1.1 hpS)).2)
    obtain ⟨h', _, hξh', hNeq⟩ := hMiss ξ hξD ⟨apply S h, hyL, hpS, hξS⟩
    have hh'Eq : h' = apply g ξ := (apply_eq_of_mem (isFunction_of_isFunc hgFunc) hξh').symm
    apply hNeq; rw [hh'Eq, ← hEq]
    refine ⟨fun p hp ⟨a, haξ, u, _, hpEq⟩ => mem_restrict.mpr ⟨hp, a, haξ, u, hpEq⟩,
      fun p hp => ?_⟩
    obtain ⟨hph, a, haξ, u, rfl⟩ := mem_restrict.mp hp
    exact ⟨hph, a, haξ, u, (ZFSet.pair_mem_prod.mp (hhF.1 hph)).2, rfl⟩
  have hHoldH : Realize { z : ZFSet.{u} | z ∈ H } φNS ρ :=
    (skolemHull_realize_iff hWOlam φNS ρ hρH).mpr hHoldLam
  have hHoldβ : Realize { z : ZFSet.{u} | z ∈ lStage β } φNS (π ∘ ρ) := by
    rw [← hImg]; exact (realize_mostowskiCollapse_image hHExt φNS ρ hρH).mpr hHoldH
  have hπρ : ∀ i, π (ρ i) ∈ lStage β := fun i => by
    have : π (ρ i) ∈ π '' { z : ZFSet.{u} | z ∈ H } := ⟨ρ i, hρH i, rfl⟩
    rwa [hImg] at this
  have hRes := (hφNS _ hTβ (π ∘ ρ) hπρ).mp hHoldβ
  have hπκ' : π κ = α := hπκ
  have hπg' : π g = restrict g α := hπg
  have hπP' : π (ZFSet.pair f₀ C₀) = ZFSet.pair (restrict f₀ α) (C₀ ∩ α) := hπPair0
  simpa only [Function.comp_apply, Set.mem_ofPred_eq, ρ, hπκ', hπg', hπP'] using hRes

/-- **Condensation step for `◇_stat(κ)` in `L`**: for every regular uncountable cardinal `κ ∈ M`
and every stationary system `S ∈ M` on `κ`, the `<_L`-minimal guessing sequence `g` guesses every
`f : κ → κ` on a stationary subset of `S(f)`. -/
theorem diamondStatInAt_of_satisfies_axL (hProp : SatisfiesAxLProp M)
    {κ : ZFSet.{u}} (hκM : κ ∈ M) (hReg : IsRegularUncountableIn M κ) :
    DiamondStatInAt M κ := by
  have hT := TransitiveModel.trans (M := M)
  have hκOrd : ZFSet.IsOrdinal κ := hReg.1.1
  have h0κ : (∅ : ZFSet.{u}) ∈ κ := hκOrd.isTransitive _ hReg.2.1 ZFSet.omega_zero
  intro S hSM hSys
  obtain ⟨θ₀, g, hθ₀Lim, _, _, hLθ₀M, _, _, _, hFunsLθ₀, hPowκLθ₀, hPowProdLθ₀,
    hgM, hgFunc, hgSub, hgMin⟩ := diamondStat_guess_exists hProp hκM hReg hSM hSys
  have hWOθ₀ : IsStrictWellOrder (lStage θ₀) (lOrder θ₀) := isStrictWellOrder_lOrder θ₀
  refine ⟨g, hgM, hgFunc, fun α hα => ⟨fun p hp => ?_, (hgSub α hα).2⟩, fun f hfFuns => ?_⟩
  · obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp ((hgSub α hα).1 hp)
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hκOrd.isTransitive _ hα hb⟩
  by_contra hNotStat
  have hGuessSub : ZFSet.sep (fun α => α ∈ apply S f ∧ restrict f α = apply g α) κ ⊆ κ :=
    fun _ h => (ZFSet.mem_sep.mp h).1
  simp only [IsStationaryInAt, hGuessSub, true_and, not_forall, not_exists, not_and] at hNotStat
  obtain ⟨C, hCM, hCClub, hCDisj⟩ := hNotStat
  have hPairInθ₀ : ∀ {f' C' : ZFSet.{u}}, f' ∈ funsIn M κ κ → C' ∈ M → IsClubInAt κ C' →
      ZFSet.pair f' C' ∈ lStage θ₀ := fun {f' C'} hf' hC'M hC'C =>
    pair_mem_lStage_of_limit hθ₀Lim
      (isTransitive_lStage θ₀ _ hFunsLθ₀ hf')
      (isTransitive_lStage θ₀ _ hPowκLθ₀ ((TransitiveModel.mem_powersetIn hκM).mpr ⟨hC'M, hC'C.1⟩))
  let IsBad (q : ZFSet.{u}) : Prop :=
    ∃ f' C', q = ZFSet.pair f' C' ∧ f' ∈ funsIn M κ κ ∧ C' ∈ M ∧ IsClubInAt κ C' ∧
      ∀ α ∈ C', α ∈ apply S f' → restrict f' α ≠ apply g α
  have hBad0 : IsBad (ZFSet.pair f C) :=
    ⟨f, C, rfl, hfFuns, hCM, hCClub, fun α hαC hαS hEq =>
      hCDisj α (ZFSet.mem_sep.mpr ⟨hCClub.1 hαC, hαS, hEq⟩) hαC⟩
  let BadSub : Set { x // x ∈ lStage θ₀ } := { x | IsBad x.val }
  have hBadNe : BadSub.Nonempty := ⟨⟨ZFSet.pair f C, hPairInθ₀ hfFuns hCM hCClub⟩, hBad0⟩
  let q₀Sub := hWOθ₀.2.2.2.2.min BadSub hBadNe
  have hq₀Lθ₀ : q₀Sub.val ∈ lStage θ₀ := q₀Sub.property
  obtain ⟨f₀, C₀, hq₀Eq, hf₀Funs, hC₀M, hC₀Club, hBadProp⟩ := hWOθ₀.2.2.2.2.min_mem BadSub hBadNe
  have hp₀Lθ₀ : ZFSet.pair f₀ C₀ ∈ lStage θ₀ := hq₀Eq ▸ hq₀Lθ₀
  have hp₀Min : ∀ q' ∈ lStage θ₀, IsBad q' → ZFSet.pair q' (ZFSet.pair f₀ C₀) ∉ lOrder θ₀ :=
    fun q' hq'L hq'B => hq₀Eq ▸ hWOθ₀.2.2.2.2.not_lt_min BadSub (x := ⟨q', hq'L⟩) hq'B
  have hf₀F : ZFSet.IsFunc κ κ f₀ := ((mem_funsIn hκM hκM).mp hf₀Funs).2
  have hf₀M : f₀ ∈ M := ((mem_funsIn hκM hκM).mp hf₀Funs).1
  let pack := ZFSet.pair (ZFSet.pair (ZFSet.pair κ S) (ZFSet.pair g f₀))
    (ZFSet.pair C₀ (lStage θ₀))
  have hPackM : pack ∈ M := TransitiveModel.pair_mem
    (TransitiveModel.pair_mem (TransitiveModel.pair_mem hκM hSM)
      (TransitiveModel.pair_mem hgM hf₀M))
    (TransitiveModel.pair_mem hC₀M hLθ₀M)
  obtain ⟨lam, hLamLim, hLamOm, hLamM, hStageM, _, hPackL⟩ :=
    exists_limit_lStage_mem hProp hPackM
  have hPairMem : ∀ {a b : ZFSet.{u}}, ZFSet.pair a b ∈ lStage lam →
      a ∈ lStage lam ∧ b ∈ lStage lam := fun hp =>
    ⟨isTransitive_lStage lam _ (isTransitive_lStage lam _ hp (ZFSet.mem_insert _ _))
      (ZFSet.mem_singleton.mpr rfl),
     isTransitive_lStage lam _ (isTransitive_lStage lam _ hp
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))⟩
  have hκL : κ ∈ lStage lam := (hPairMem (hPairMem (hPairMem hPackL).1).1).1
  have hSL : S ∈ lStage lam := (hPairMem (hPairMem (hPairMem hPackL).1).1).2
  have hgL : g ∈ lStage lam := (hPairMem (hPairMem (hPairMem hPackL).1).2).1
  have hf₀L : f₀ ∈ lStage lam := (hPairMem (hPairMem (hPairMem hPackL).1).2).2
  have hC₀L : C₀ ∈ lStage lam := (hPairMem (hPairMem hPackL).2).1
  have hLθ₀L : lStage θ₀ ∈ lStage lam := (hPairMem (hPairMem hPackL).2).2
  have hθ₀LtLam : θ₀ < lam := by
    have hRankLt : (lStage θ₀).rank < (lStage lam).rank := ZFSet.rank_lt_of_mem hLθ₀L
    rwa [rank_lStage, rank_lStage] at hRankLt
  obtain ⟨hEM, hEClub⟩ :=
    diamondStat_skolemClub_exists hProp hLamM hκM hReg hκL hSL hgL hf₀L hC₀L hκL
  obtain ⟨hCEM, hCEClub⟩ := isClubInAt_inter hκM hReg hC₀M hEM hC₀Club hEClub
  obtain ⟨α, hαS, hαCE⟩ := (hSys.2.1 f₀ hf₀Funs).2 _ hCEM hCEClub
  obtain ⟨hαC₀, hαE⟩ := ZFSet.mem_inter.mp hαCE
  obtain ⟨hακ, _, hWα, hHullInt⟩ := ZFSet.mem_sep.mp hαE
  let base := insert κ (insert S (insert g (insert f₀ (insert C₀ α))))
  let H := skolemHull (lStage lam) (lOrder lam) base
  let π := mostowskiCollapse { z : ZFSet.{u} | z ∈ H }
  have hαM : α ∈ M := hT hκM hακ
  have hαOrd : ZFSet.IsOrdinal α := hκOrd.mem hακ
  have hWSub : ZFSet.omega.{u} ⊆ α := hαOrd.isTransitive _ hWα
  obtain ⟨μ, _, hμM, hμCard, hWμ, hαμ⟩ := exists_cardOf_mem hκM hκOrd hακ hWSub
  have hBaseM : base ∈ M := TransitiveModel.insert_mem hκM (TransitiveModel.insert_mem hSM
    (TransitiveModel.insert_mem hgM (TransitiveModel.insert_mem hf₀M
      (TransitiveModel.insert_mem hC₀M hαM))))
  have hBaseSub : base ⊆ lStage lam := fun z hz => by
    simp only [base, ZFSet.mem_insert_iff] at hz
    rcases hz with rfl | rfl | rfl | rfl | rfl | hzα
    · exact hκL
    · exact hSL
    · exact hgL
    · exact hf₀L
    · exact hC₀L
    · exact isTransitive_lStage lam κ hκL (hκOrd.isTransitive _ hακ hzα)
  have hBaseμ : HasInjectionIn M base μ :=
    hasInjectionIn_trans hBaseM hαM hμM (hasInjectionIn_insert5 hκM hSM hgM hf₀M hC₀M hαM hWSub) hαμ
  obtain ⟨_, hBaseH, _, β, hβLim, hβOm, hLβM, _, _, _, hπFunc, hπPair, hπMem, _, hπSurj⟩ :=
    condensation_skolemHull hProp hLamLim hLamOm hLamM hμM hμCard hWμ hBaseM hBaseSub
      ⟨κ, ZFSet.mem_insert _ _⟩ hBaseμ
  have hImg : π '' { z : ZFSet.{u} | z ∈ H } = { z : ZFSet.{u} | z ∈ lStage β } := by
    ext z; simp only [Set.mem_image, Set.mem_ofPred_eq]
    exact ⟨fun ⟨x, hxH, h⟩ => h ▸ (ZFSet.pair_mem_prod.mp (hπFunc.1 (hπPair x hxH))).2, hπSurj z⟩
  obtain ⟨_, hπκ, _, _, hπg, hπPair0, hf₀rFunc, hC₀rClub, hgValβ, hπSBack⟩ :=
    diamondStat_collapse_eval hLamLim hκM hκOrd h0κ hSys hgFunc hgSub hf₀F hC₀Club hακ hHullInt
      hBaseH hLβM hπMem hπSurj hImg
  have hNoSmallβ := diamondStat_transfer_noSmall hLamLim hLamOm hθ₀LtLam hκM hStageM hPowκLθ₀
    hSys hgFunc hp₀Lθ₀ hp₀Min hBaseH hImg hπκ hπg hπPair0
  have hqαLθ₀ : ZFSet.pair (restrict f₀ α) (C₀ ∩ α) ∈ lStage θ₀ := by
    have hf₀rM : restrict f₀ α ∈ M := restrict_mem hf₀M hαM
    have hC₀rM : C₀ ∩ α ∈ M := TransitiveModel.inter_mem hC₀M hαM
    have hf₀rSub : restrict f₀ α ⊆ ZFSet.prod κ κ := fun p hp => hf₀F.1 (mem_restrict.mp hp).1
    have hC₀rSub : C₀ ∩ α ⊆ κ := fun x hx => hC₀Club.1 (ZFSet.mem_inter.mp hx).1
    exact pair_mem_lStage_of_limit hθ₀Lim
      (isTransitive_lStage θ₀ _ hPowProdLθ₀
        ((TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hκM hκM)).mpr ⟨hf₀rM, hf₀rSub⟩))
      (isTransitive_lStage θ₀ _ hPowκLθ₀
        ((TransitiveModel.mem_powersetIn hκM).mpr ⟨hC₀rM, hC₀rSub⟩))
  have hqαLβ : ZFSet.pair (restrict f₀ α) (C₀ ∩ α) ∈ lStage β := by
    have hf₀H : f₀ ∈ H := hBaseH (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))))
    have hC₀H : C₀ ∈ H := hBaseH (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)))))
    have hpH : ZFSet.pair f₀ C₀ ∈ H := skolemHull_pair_mem hLamLim hf₀H hC₀H
    have hmem : π (ZFSet.pair f₀ C₀) ∈ lStage β := by
      have : π (ZFSet.pair f₀ C₀) ∈ π '' { z : ZFSet.{u} | z ∈ H } := ⟨_, hpH, rfl⟩
      rwa [hImg] at this
    exact hπPair0 ▸ hmem
  have hqαCand : IsCandAt κ S α (restrict g α) (ZFSet.pair (restrict f₀ α) (C₀ ∩ α)) := by
    refine ⟨restrict f₀ α, C₀ ∩ α, rfl, hf₀rFunc, hC₀rClub, fun ξ hξC₀α hξSExt hEq => ?_⟩
    obtain ⟨hξC₀, hξα⟩ := ZFSet.mem_inter.mp hξC₀α
    obtain ⟨hExtFuns, hExtAg, _⟩ := zeroExt_props hκM hκOrd h0κ hακ (restrict_mem hf₀M hαM) hf₀rFunc
    have hAgree : ∀ δ ∈ ξ, apply f₀ δ = apply (zeroExt κ α (restrict f₀ α)) δ := fun δ hδξ => by
      have hδα : δ ∈ α := hαOrd.isTransitive _ hξα hδξ
      rw [hExtAg δ hδα]
      have hpf : ZFSet.pair δ (apply f₀ δ) ∈ restrict f₀ α := mem_restrict.mpr
        ⟨pair_apply_mem (isFunction_of_isFunc hf₀F)
          ((dom_eq_of_isFunc hf₀F).symm ▸ hκOrd.isTransitive _ hακ hδα),
          δ, hδα, apply f₀ δ, rfl⟩
      exact (apply_eq_of_mem (isFunction_of_isFunc hf₀rFunc) hpf).symm
    have hξSf₀ : ξ ∈ apply S f₀ :=
      (hSys.2.2 f₀ hf₀Funs _ hExtFuns ξ (hκOrd.isTransitive _ hακ hξα) hAgree).mpr hξSExt
    have hRestrEq : restrict (restrict f₀ α) ξ = restrict f₀ ξ := by
      ext p; simp only [mem_restrict]
      exact ⟨fun ⟨⟨hpf, _⟩, a, haξ, b, hp⟩ => ⟨hpf, a, haξ, b, hp⟩,
        fun ⟨hpf, a, haξ, b, hp⟩ => ⟨⟨hpf, a, hαOrd.isTransitive _ hξα haξ, b, hp⟩, a, haξ, b, hp⟩⟩
    have hgAppEq : apply (restrict g α) ξ = apply g ξ := by
      have hpg : ZFSet.pair ξ (apply g ξ) ∈ restrict g α := mem_restrict.mpr
        ⟨pair_apply_mem (isFunction_of_isFunc hgFunc)
          ((dom_eq_of_isFunc hgFunc).symm ▸ hκOrd.isTransitive _ hακ hξα),
          ξ, hξα, apply g ξ, rfl⟩
      exact apply_eq_of_mem (isFunction_restrict (isFunction_of_isFunc hgFunc)) hpg
    rw [hRestrEq, hgAppEq] at hEq
    exact hBadProp ξ hξC₀ hξSf₀ hEq
  have hqαMin : ∀ q' ∈ lStage θ₀,
      ZFSet.pair q' (ZFSet.pair (restrict f₀ α) (C₀ ∩ α)) ∈ lOrder θ₀ →
      ¬ IsCandAt κ S α (restrict g α) q' := by
    rintro q' hq'Lθ₀ hLtθ₀ ⟨h', D', rfl, hh'F, hD'C, hCand'⟩
    have ⟨hq'Lβ, hLtβ⟩ : ZFSet.pair h' D' ∈ lStage β ∧
        ZFSet.pair (ZFSet.pair h' D') (ZFSet.pair (restrict f₀ α) (C₀ ∩ α)) ∈ lOrder β := by
      rcases lt_trichotomy β θ₀ with hlt | rfl | hgt
      · exact (lOrder_end_extension hlt).2 _ hq'Lθ₀ _ hqαLβ hLtθ₀
      · exact ⟨hq'Lθ₀, hLtθ₀⟩
      · exact ⟨lStage_mono (le_of_lt hgt) hq'Lθ₀, (lOrder_end_extension hgt).1 _ hLtθ₀⟩
    have hLtPred : IsLOrderLt { z : ZFSet.{u} | z ∈ lStage β }
        (ZFSet.pair h' D') (ZFSet.pair (restrict f₀ α) (C₀ ∩ α)) :=
      (isLOrderLt_lStage_iff hβLim hβOm).mpr hLtβ
    refine hNoSmallβ _ hq'Lβ hLtPred ⟨h', D', rfl, hh'F, hD'C, fun ξ hξD' ⟨y, hyβ, hpπS, hξy⟩ => ?_⟩
    have hh'Lβ : h' ∈ lStage β :=
      isTransitive_lStage β _ (isTransitive_lStage β _ hq'Lβ (ZFSet.mem_insert _ _))
        (ZFSet.mem_singleton.mpr rfl)
    have hξα : ξ ∈ α := hD'C.1 hξD'
    have hNeq : restrict h' ξ ≠ apply (restrict g α) ξ :=
      hCand' ξ hξD' (hπSBack h' hh'Lβ hh'F y hyβ hpπS ξ hξα hξy)
    have hgAppEq : apply (restrict g α) ξ = apply g ξ := by
      have hpg : ZFSet.pair ξ (apply g ξ) ∈ restrict g α := mem_restrict.mpr
        ⟨pair_apply_mem (isFunction_of_isFunc hgFunc)
          ((dom_eq_of_isFunc hgFunc).symm ▸ hκOrd.isTransitive _ hακ hξα),
          ξ, hξα, apply g ξ, rfl⟩
      exact apply_eq_of_mem (isFunction_restrict (isFunction_of_isFunc hgFunc)) hpg
    refine ⟨apply g ξ, hgValβ ξ hξα, mem_restrict.mpr
      ⟨pair_apply_mem (isFunction_of_isFunc hgFunc)
        ((dom_eq_of_isFunc hgFunc).symm ▸ hκOrd.isTransitive _ hακ hξα),
        ξ, hξα, apply g ξ, rfl⟩, fun ⟨h1, h2⟩ => hNeq (hgAppEq.symm ▸ ?_)⟩
    ext p; rw [mem_restrict]
    constructor
    · rintro ⟨hph', a, haξ, u, rfl⟩
      exact h1 _ hph' ⟨a, haξ, u, (ZFSet.pair_mem_prod.mp (hh'F.1 hph')).2, rfl⟩
    · intro hpg
      obtain ⟨hph', a, haξ, u, _, rfl⟩ := h2 p hpg
      exact ⟨hph', a, haξ, u, rfl⟩
  have hGuessHit : apply g α = restrict f₀ α :=
    hgMin α hακ (restrict f₀ α) (C₀ ∩ α) hqαLθ₀ hqαCand hqαMin
  exact hBadProp α hαC₀ hαS hGuessHit.symm

/-! ## Section 7: `L ⊨ DiamondStatIn` and Model Existence -/

/-- **Diamond for stationary systems holds in `L`**: every transitive model `M` of `ZFC + V = L`
satisfies `DiamondStatIn M`. -/
theorem diamondStatIn_of_satisfies_axL (hAx : Satisfies M axL.{u}) : DiamondStatIn M := by
  have hProp : SatisfiesAxLProp M :=
    (satisfies_axL_iff TransitiveModel.trans (TransitiveModel.empty_mem M)).mp hAx
  intro κ hκM hReg
  exact diamondStatInAt_of_satisfies_axL hProp hκM hReg

/-- The closed first-order sentence `diamondStatSentence` holds in every transitive model of
`ZFC + V = L`. -/
theorem satisfies_diamondStatSentence_of_satisfies_axL (hAx : Satisfies M axL.{u}) :
    Satisfies M diamondStatSentence.{u} :=
  satisfies_diamondStatSentence_iff.mpr (diamondStatIn_of_satisfies_axL hAx)

/-- **Model 1 (`L`) realizes `DiamondStatIn` and `diamondStatSentence`**: there exists a countable
transitive model `M` of `ZFC + V = L` satisfying both `DiamondStatIn M.carrier` and
`Satisfies M.carrier diamondStatSentence`. -/
theorem exists_ctm_diamondStat :
    ∃ M : CTM.{u}, Satisfies M.carrier axL.{u} ∧
      DiamondStatIn M.carrier ∧ Satisfies M.carrier diamondStatSentence.{u} := by
  obtain ⟨M, hAx⟩ := exists_ctm_axL.{u}
  exact ⟨M, hAx, diamondStatIn_of_satisfies_axL hAx,
    satisfies_diamondStatSentence_of_satisfies_axL hAx⟩

end TopologyByExample.Forcing

