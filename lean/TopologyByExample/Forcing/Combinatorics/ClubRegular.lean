/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Countable

/-!
# Clubs and stationary systems on a regular cardinal

Clubs and stationary sets in a regular uncountable cardinal `κ` of a transitive model, stationary
systems, and Fleissner's version of `♢` for stationary systems. The intersection of two clubs in `κ`
is a club.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! ### Clubs, stationary systems and `♢` -/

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

/-! ### Intersections of clubs -/

theorem pureDelta0_isClubInAt (k c : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => IsClubInAt (ρ k) (ρ c)) :=
  ((PureDelta0.subset c k).and
    ((PureDelta0.ball k (PureDelta0.bex (c + 1) (PureDelta0.mem 1 0))).and
     (PureDelta0.ball k (((PureDelta0.isEmpty 0).not).imp
       ((PureDelta0.ball 0 (PureDelta0.bex (c + 2)
         ((PureDelta0.mem 1 0).and (PureDelta0.mem 0 2)))).imp
        (PureDelta0.mem 0 (c + 1))))))).of_iff fun _ => by
    simp only [IsClubInAt, envCons_zero, envCons_succ]

/-- `IsFunc α α h` implies `IsFunc α κ h` whenever `α ⊆ κ`. -/
private theorem isFunc_codomain_mono {α κ h : ZFSet.{u}} (hsub : α ⊆ κ)
    (hf : ZFSet.IsFunc α α h) : ZFSet.IsFunc α κ h :=
  ⟨fun p hp => by
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hp)
    exact ZFSet.pair_mem_prod.mpr ⟨hx, hsub hy⟩, hf.2⟩

/-- `sUnion` of a subset of ordinals bounded below `κ` lies in `κ`. -/
theorem sUnion_ran_mem_of_bound {κ δ f β : ZFSet.{u}}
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

end TopologyByExample.Forcing
