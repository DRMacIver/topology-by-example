/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Solutions.TsabanDSpace.Prelim

/-!
# Tsaban's CH construction of a regular hereditarily Lindelöf non-D-space

This file formalizes Section 3 of Boaz Tsaban, *A consistent solution of the D-space Problem*
(arXiv:2609.08039, September 2026): assuming the Continuum Hypothesis (`𝔠 = ℵ₁`), we construct
a subspace `X ⊆ Cantor` that is regular, `T₁`, `T₂`, `T₃.₅` (indeed zero-dimensional),
hereditarily Lindelöf, and not a D-space.

This file was written by Gemini (Google's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TsabanDSpace

/-! ### Cofinal enumerations under CH -/

/-- Under CH, every countably-supported point of `Cantor` appears unboundedly often in an
enumeration `q : Ω → Cantor`. -/
theorem exists_cofinal_points_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ∃ q : Ω → Cantor, ∀ x : Cantor, (support x).Countable →
      ∀ γ : Ω, ∃ α : Ω, γ < α ∧ q α = x := by
  classical
  let C := {x : Cantor // (support x).Countable}
  have hC_le : #C ≤ ℵ₁ := by
    -- Every `x : C` lies in `PowBelow α` for some `α : Ω`.
    have hmap : ∀ x : C, ∃ α : Ω, x.val ∈ PowBelow α := by
      intro x
      obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable x.property
      refine ⟨Order.succ γ, fun i hi ↦ ?_⟩
      by_contra htrue
      have hmem : i ∈ support x.val := Bool.eq_true_of_not_eq_false htrue
      exact (lt_of_le_of_lt (hγ hmem) (Order.lt_succ γ)).not_ge hi
    choose αOf hαOf using hmap
    let f : C → Σ α : Ω, (Iio α → Bool) := fun x ↦ ⟨αOf x, fun i ↦ x.val i.val⟩
    have hf : Function.Injective f := by
      intro x y hEq
      have hα : αOf x = αOf y := congrArg Sigma.fst hEq
      apply Subtype.ext
      ext i
      by_cases hi : i < αOf x
      · have hfn : ∀ (α β : Ω) (h : α = β) (g₁ : Iio α → Bool) (g₂ : Iio β → Bool)
            (hhi : i < α), (⟨α, g₁⟩ : Σ γ, Iio γ → Bool) = ⟨β, g₂⟩ →
            g₁ ⟨i, hhi⟩ = g₂ ⟨i, h ▸ hhi⟩ := by
          rintro _ _ rfl g₁ g₂ hhi he
          exact congrFun (eq_of_heq (Sigma.ext_iff.mp he).2) ⟨i, hhi⟩
        exact hfn (αOf x) (αOf y) hα (fun j ↦ x.val j.val) (fun j ↦ y.val j.val) hi hEq
      · have hx0 := hαOf x i (le_of_not_gt hi)
        have hy0 := hαOf y i (hα ▸ le_of_not_gt hi)
        rw [hx0, hy0]
    calc #C ≤ #(Σ α : Ω, (Iio α → Bool)) := mk_le_of_injective hf
      _ = Cardinal.sum (fun α : Ω ↦ #(Iio α → Bool)) := mk_sigma _
      _ ≤ Cardinal.sum (fun _ : Ω ↦ ℵ₁) := by
          refine Cardinal.sum_le_sum _ _ fun α ↦ ?_
          rw [mk_arrow, mk_bool, lift_id, lift_id]
          have hIio : #(Iio α) ≤ ℵ₀ := le_aleph0_iff_set_countable.mpr (OmegaOne.countable_Iio α)
          calc (2 : Cardinal.{0}) ^ #(Iio α) ≤ 2 ^ ℵ₀ :=
                Cardinal.power_le_power_left (by norm_num) hIio
            _ = ℵ₁ := by rw [two_power_aleph0, hCH]
      _ = #Ω * ℵ₁ := by simp only [Cardinal.sum_const, lift_id]
      _ = ℵ₁ := by rw [card_Omega, mul_eq_self aleph0_lt_aleph_one.le]
  have hC_ne : Nonempty C := ⟨⟨fun _ ↦ false, by simp [support]⟩⟩
  have hC_prod_le : #(C × Ω) ≤ #Ω := by
    rw [mk_prod, lift_id, lift_id, card_Omega]
    calc #C * ℵ₁ ≤ ℵ₁ * ℵ₁ := mul_le_mul_left hC_le ℵ₁
      _ = ℵ₁ := mul_eq_self aleph0_lt_aleph_one.le
  have hC_prod_ge : #Ω ≤ #(C × Ω) := by
    refine mk_le_of_injective (f := fun α : Ω ↦ (Classical.arbitrary C, α)) ?_
    intro α β h; exact congrArg Prod.snd h
  obtain ⟨e⟩ := Cardinal.eq.mp (le_antisymm hC_prod_le hC_prod_ge).symm
  -- `e : Ω ≃ C × Ω`
  refine ⟨fun α ↦ (e α).1.val, fun x hx γ ↦ ?_⟩
  let S : Set Ω := {α : Ω | (e α).1 = ⟨x, hx⟩}
  have hS_unc : ¬ S.Countable := by
    intro hSc
    have hcard : ℵ₁ ≤ #S := by
      rw [← card_Omega]
      refine mk_le_of_injective (f := fun β : Ω ↦ ⟨e.symm (⟨x, hx⟩, β), by simp [S]⟩) ?_
      intro β₁ β₂ h
      have := congrArg Subtype.val h
      exact congrArg Prod.snd (e.symm.injective this)
    exact (aleph0_lt_aleph_one.trans_le hcard).not_ge (le_aleph0_iff_set_countable.mpr hSc)
  by_contra! hle
  exact hS_unc ((OmegaOne.countable_Iic γ).mono fun α hα ↦ by
    by_contra hgt
    exact hle α (lt_of_not_ge hgt) (congrArg Subtype.val hα))

/-- Under CH, every countable family of `m`-tuples in `Ω` appears unboundedly often in an
enumeration `F : Ω → Σ m : ℕ, Set (Fin m → Ω)`. -/
theorem exists_cofinal_families_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ∃ F : Ω → Σ m : ℕ, Set (Fin m → Ω),
      ∀ (m : ℕ) (B : Set (Fin m → Ω)), B.Countable →
        ∀ γ : Ω, ∃ α : Ω, γ < α ∧ F α = ⟨m, B⟩ := by
  classical
  let Fam := Σ m : ℕ, {B : Set (Fin m → Ω) // B.Countable}
  have hFam_le : #Fam ≤ ℵ₁ := by
    -- Each nonempty countable `B : Set (Fin m → Ω)` is `range f` for some `f : ℕ → Fin m → Iio α`.
    let Code := Unit ⊕ Σ (m : ℕ) (α : Ω), (ℕ → Fin m → Iio α)
    let decode : Code → Fam := fun c ↦ match c with
      | Sum.inl () => ⟨0, ⟨∅, countable_empty⟩⟩
      | Sum.inr ⟨m, α, f⟩ =>
          ⟨m, ⟨range (fun n i ↦ (f n i).val), countable_range _⟩⟩
    have hsurj : ∀ p : Fam, p.2.val.Nonempty → ∃ c : Code, decode c = p := by
      rintro ⟨m, ⟨B, hBcnt⟩⟩ hBne
      have : Countable B := hBcnt.to_subtype
      have : Nonempty B := hBne.to_subtype
      obtain ⟨g, hg⟩ := exists_surjective_nat B
      let coords : Set Ω := ⋃ n : ℕ, range (g n).val
      have hcoords_cnt : coords.Countable := countable_iUnion fun n ↦ countable_range _
      obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable hcoords_cnt
      let α := Order.succ γ
      let f : ℕ → Fin m → Iio α := fun n i ↦
        ⟨(g n).val i, lt_of_le_of_lt (hγ (mem_iUnion.mpr ⟨n, mem_range_self i⟩)) (Order.lt_succ γ)⟩
      refine ⟨Sum.inr ⟨m, α, f⟩, ?_⟩
      dsimp only [decode]
      congr 1
      apply Subtype.ext
      ext s
      simp only [mem_range, f]
      constructor
      · rintro ⟨n, rfl⟩; exact (g n).property
      · intro hs
        obtain ⟨n, hn⟩ := hg ⟨s, hs⟩
        exact ⟨n, congrArg Subtype.val hn⟩
    -- Separate empty families (only `ℕ` of them) from nonempty ones.
    let Fam' := ℕ ⊕ Code
    let decode' : Fam' → Fam := fun c ↦ match c with
      | Sum.inl m => ⟨m, ⟨∅, countable_empty⟩⟩
      | Sum.inr c => decode c
    have hsurj' : Function.Surjective decode' := by
      intro p
      by_cases hne : p.2.val.Nonempty
      · obtain ⟨c, hc⟩ := hsurj p hne
        exact ⟨Sum.inr c, hc⟩
      · rw [not_nonempty_iff_eq_empty] at hne
        refine ⟨Sum.inl p.1, ?_⟩
        rcases p with ⟨m, ⟨B, hB⟩⟩
        exact Sigma.ext rfl (heq_of_eq (Subtype.ext hne.symm))
    have hCode_le : #Code ≤ ℵ₁ := by
      rw [mk_sum, lift_id, lift_id, mk_punit]
      have h2 : #(Σ (m : ℕ) (α : Ω), (ℕ → Fin m → Iio α)) ≤ ℵ₁ := by
        rw [mk_sigma]
        calc Cardinal.sum (fun m : ℕ ↦ #(Σ α : Ω, (ℕ → Fin m → Iio α)))
            ≤ Cardinal.sum (fun _ : ℕ ↦ ℵ₁) := by
              refine Cardinal.sum_le_sum _ _ fun m ↦ ?_
              rw [mk_sigma]
              calc Cardinal.sum (fun α : Ω ↦ #(ℕ → Fin m → Iio α))
                  ≤ Cardinal.sum (fun _ : Ω ↦ ℵ₁) := by
                    refine Cardinal.sum_le_sum _ _ fun α ↦ ?_
                    have hIio : #(Iio α) ≤ ℵ₀ :=
                      le_aleph0_iff_set_countable.mpr (OmegaOne.countable_Iio α)
                    rw [mk_arrow, mk_arrow, mk_nat, mk_fin, lift_id, lift_id, lift_id, lift_id]
                    calc (#(Iio α) ^ (m : Cardinal.{0})) ^ ℵ₀
                        ≤ (ℵ₀ ^ (m : Cardinal.{0})) ^ ℵ₀ :=
                          Cardinal.power_le_power_right (Cardinal.power_le_power_right hIio)
                      _ ≤ (ℵ₀ ^ ℵ₀) ^ ℵ₀ := by
                          refine Cardinal.power_le_power_right ?_
                          exact Cardinal.power_le_power_left (by simp) natCast_lt_aleph0.le
                      _ = ℵ₀ ^ (ℵ₀ * ℵ₀) := by rw [← Cardinal.power_mul]
                      _ = ℵ₀ ^ ℵ₀ := by rw [mul_eq_self le_rfl]
                      _ = ℵ₁ := by rw [aleph0_power_aleph0, hCH]
                _ = #Ω * ℵ₁ := by simp only [Cardinal.sum_const, lift_id]
                _ = ℵ₁ := by rw [card_Omega, mul_eq_self aleph0_lt_aleph_one.le]
          _ = #ℕ * ℵ₁ := by simp only [Cardinal.sum_const, lift_id]
          _ = ℵ₁ := by
              rw [mk_nat]
              exact Cardinal.mul_eq_right aleph0_lt_aleph_one.le aleph0_lt_aleph_one.le (by simp)
      exact add_le_of_le aleph0_lt_aleph_one.le (one_le_aleph0.trans aleph0_lt_aleph_one.le) h2
    have hFam'_le : #Fam' ≤ ℵ₁ := by
      rw [mk_sum, lift_id, lift_id, mk_nat]
      exact add_le_of_le aleph0_lt_aleph_one.le aleph0_lt_aleph_one.le hCode_le
    exact (mk_le_of_surjective hsurj').trans hFam'_le
  have hFam_ne : Nonempty Fam := ⟨⟨0, ⟨∅, countable_empty⟩⟩⟩
  have hProd_le : #(Fam × Ω) ≤ #Ω := by
    rw [mk_prod, lift_id, lift_id, card_Omega]
    calc #Fam * ℵ₁ ≤ ℵ₁ * ℵ₁ := mul_le_mul_left hFam_le ℵ₁
      _ = ℵ₁ := mul_eq_self aleph0_lt_aleph_one.le
  have hProd_ge : #Ω ≤ #(Fam × Ω) := by
    refine mk_le_of_injective (f := fun α : Ω ↦ (Classical.arbitrary Fam, α)) ?_
    intro α β h; exact congrArg Prod.snd h
  obtain ⟨e⟩ := Cardinal.eq.mp (le_antisymm hProd_le hProd_ge).symm
  refine ⟨fun α ↦ ⟨(e α).1.1, (e α).1.2.val⟩, fun m B hB γ ↦ ?_⟩
  let p : Fam := ⟨m, ⟨B, hB⟩⟩
  let S : Set Ω := {α : Ω | (e α).1 = p}
  have hS_unc : ¬ S.Countable := by
    intro hSc
    have hcard : ℵ₁ ≤ #S := by
      rw [← card_Omega]
      refine mk_le_of_injective (f := fun β : Ω ↦ ⟨e.symm (p, β), by simp [S]⟩) ?_
      intro β₁ β₂ h
      exact congrArg Prod.snd (e.symm.injective (congrArg Subtype.val h))
    exact (aleph0_lt_aleph_one.trans_le hcard).not_ge (le_aleph0_iff_set_countable.mpr hSc)
  by_contra! hle
  exact hS_unc ((OmegaOne.countable_Iic γ).mono fun α hα ↦ by
    by_contra hgt
    have hEq : (⟨(e α).1.1, (e α).1.2.val⟩ : Σ m : ℕ, Set (Fin m → Ω)) = ⟨m, B⟩ := by
      rw [hα]
    exact hle α (lt_of_not_ge hgt) hEq)

/-! ### The transfinite construction (Section 3) -/

/-- The bundled data of Tsaban's CH construction: points `x : Ω → Cantor` and open sets
`O : Ω → Set Cantor`, together with the enumerations `q`, `m`, `F`. -/
structure ConstructionData where
  /-- Enumeration of countably-supported points of `Cantor`. -/
  q : Ω → Cantor
  hq : ∀ x : Cantor, (support x).Countable → ∀ γ : Ω, ∃ α : Ω, γ < α ∧ q α = x
  /-- Tuple length at stage `α`. -/
  m : Ω → ℕ
  /-- Countable family of `m α`-tuples below `α` enumerated at stage `α`. -/
  F : ∀ α : Ω, Set (Fin (m α) → Ω)
  hF_below : ∀ α, ∀ s ∈ F α, TupleBelow α s
  hF_cofinal : ∀ (k : ℕ) (B : Set (Fin k → Ω)), B.Countable →
    ∀ γ : Ω, (∀ s ∈ B, TupleBelow γ s) →
      ∃ α : Ω, γ ≤ α ∧ ∃ hm : m α = k, ∀ s : Fin k → Ω,
        (fun i ↦ s (Fin.cast hm i)) ∈ F α ↔ s ∈ B

/-- Construct `ConstructionData` from CH. -/
theorem exists_constructionData_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    Nonempty ConstructionData := by
  obtain ⟨q, hq⟩ := exists_cofinal_points_of_ch hCH
  obtain ⟨Fraw, hFraw⟩ := exists_cofinal_families_of_ch hCH
  refine ⟨⟨q, hq, fun α ↦ (Fraw α).1, fun α ↦ {s ∈ (Fraw α).2 | TupleBelow α s},
    fun _ _ hs ↦ hs.2, ?_⟩⟩
  intro k B hB γ hBbelow
  obtain ⟨α, hγα, hFα⟩ := hFraw k B hB γ
  have hm : (Fraw α).1 = k := congrArg Sigma.fst hFα
  refine ⟨α, hγα.le, hm, fun s ↦ ?_⟩
  have hmem_iff : ∀ (p : Σ m : ℕ, Set (Fin m → Ω)) (hp : p = ⟨k, B⟩),
      (fun i : Fin p.1 ↦ s (Fin.cast (congrArg Sigma.fst hp) i)) ∈ p.2 ↔ s ∈ B := by
    rintro _ rfl; rfl
  have hiff := hmem_iff (Fraw α) hFα
  constructor
  · rintro ⟨hs1, -⟩
    exact hiff.mp hs1
  · intro hsB
    exact ⟨hiff.mpr hsB, fun i ↦ lt_of_lt_of_le (hBbelow s hsB (Fin.cast hm i)) hγα.le⟩

namespace ConstructionData

variable (D : ConstructionData)

/-- State produced at stage `α`: a point `x α : Cantor` and an open set `O α : Set Cantor`. -/
abbrev StageVal := Cantor × Set Cantor

open Classical in
/-- The transfinite recursion defining `(x α, O α)` for `α : Ω`. -/
noncomputable def recStep (α : Ω) (prev : ∀ β : Ω, β < α → StageVal) : StageVal :=
  let Gprev : ∀ β : Ω, β ≤ α → Set Cantor := fun β hβα ↦
    ⋂ (γ : Ω) (hγ : γ < β), (prev γ (lt_of_lt_of_le hγ hβα)).2
  let Uα : Set Cantor := ⋃ (β : Ω) (hβα : β ≤ α), Gprev β hβα ∩ PowBelow β
  let xα : Cantor := if D.q α ∈ Uα then D.q α else fun _ ↦ false
  let act' : Prop :=
    0 < D.m α ∧
    (∀ s ∈ D.F α, StrictMono s) ∧
    PairwiseDisjointTuples (D.F α) ∧
    ∃ (s : ℕ → Fin (D.m α) → Ω) (hs : ∀ n, s n ∈ D.F α) (p : Fin (D.m α) → Cantor),
      Function.Injective s ∧
      (∀ i, p i ∈ Uα) ∧
      ∀ i, Tendsto (fun n ↦ (prev (s n i) (D.hF_below α (s n) (hs n) i)).1) atTop (𝓝 (p i))
  let Oα : Set Cantor := if act' then ⋂ b : Fin (D.m α) → Bool, cylUnion b (D.F α) else univ
  (xα, Oα)

/-- The sequence of pairs `(x α, O α)` defined by well-founded recursion on `Ω`. -/
noncomputable def stage : Ω → StageVal :=
  WellFoundedLT.fix D.recStep

/-- The `α`-th point `x α` of the space. -/
noncomputable def x (α : Ω) : Cantor := (D.stage α).1

/-- The `α`-th open set `O α`. -/
noncomputable def O (α : Ω) : Set Cantor := (D.stage α).2

/-- The intersection `G α = ⋂ β < α, O β`. -/
def G (α : Ω) : Set Cantor := ⋂ (β : Ω) (_ : β < α), D.O β

/-- The cumulative union `U α = ⋃ β ≤ α, G β ∩ PowBelow β`. -/
def U (α : Ω) : Set Cantor := ⋃ (β : Ω) (_ : β ≤ α), D.G β ∩ PowBelow β

/-- The active-stage condition at `α`. -/
def Active (α : Ω) : Prop :=
  0 < D.m α ∧
  (∀ s ∈ D.F α, StrictMono s) ∧
  PairwiseDisjointTuples (D.F α) ∧
  ∃ (s : ℕ → Fin (D.m α) → Ω) (_ : ∀ n, s n ∈ D.F α) (p : Fin (D.m α) → Cantor),
    Function.Injective s ∧
    (∀ i, p i ∈ D.U α) ∧
    ∀ i, Tendsto (fun n ↦ D.x (s n i)) atTop (𝓝 (p i))

open Classical in
theorem x_eq (α : Ω) :
    D.x α = if D.q α ∈ D.U α then D.q α else fun _ ↦ false := by
  change (WellFoundedLT.fix D.recStep α).1 = _
  rw [WellFoundedLT.fix_eq]
  rfl

open Classical in
theorem O_eq (α : Ω) :
    D.O α = if D.Active α then ⋂ b : Fin (D.m α) → Bool, cylUnion b (D.F α) else univ := by
  change (WellFoundedLT.fix D.recStep α).2 = _
  rw [WellFoundedLT.fix_eq]
  dsimp only [recStep]
  congr 1

/-- The constructed subspace `X = range D.x ⊆ Cantor`. -/
def X : Set Cantor := range D.x

theorem zero_mem_G_bot : (fun _ : Ω ↦ false) ∈ D.G ⊥ ∩ PowBelow ⊥ := by
  refine ⟨?_, fun _ _ ↦ rfl⟩
  simp only [G, mem_iInter]
  intro β hβ
  exact absurd hβ (not_lt_of_ge bot_le)

theorem x_mem_U (α : Ω) : D.x α ∈ D.U α := by
  rw [D.x_eq α]
  split_ifs with h
  · exact h
  · exact mem_iUnion₂.mpr ⟨⊥, bot_le, D.zero_mem_G_bot⟩

theorem x_mem_powBelow (α : Ω) : D.x α ∈ PowBelow α := by
  obtain ⟨β, hβα, -, hβ⟩ := mem_iUnion₂.mp (D.x_mem_U α)
  intro i hi
  exact hβ i (le_trans hβα hi)

theorem support_x_countable (α : Ω) : (support (D.x α)).Countable := by
  refine (OmegaOne.countable_Iio α).mono fun i hi ↦ ?_
  by_contra hge
  have hf := D.x_mem_powBelow α i (le_of_not_gt hge)
  rw [show D.x α i = true from hi] at hf
  exact Bool.noConfusion hf

/-- **Claim 3.1**: `X = ⋃ α : Ω, G α ∩ PowBelow α`. -/
theorem X_eq_iUnion : D.X = ⋃ α : Ω, D.G α ∩ PowBelow α := by
  classical
  ext y
  constructor
  · rintro ⟨α, rfl⟩
    obtain ⟨β, -, hβ⟩ := mem_iUnion₂.mp (D.x_mem_U α)
    exact mem_iUnion.mpr ⟨β, hβ⟩
  · intro hy
    obtain ⟨β, hyG, hyP⟩ := mem_iUnion.mp hy
    have hcnt : (support y).Countable := by
      refine (OmegaOne.countable_Iio β).mono fun i hi ↦ ?_
      by_contra hge
      have hf := hyP i (le_of_not_gt hge)
      rw [show y i = true from hi] at hf
      exact Bool.noConfusion hf
    obtain ⟨α, hβα, hqα⟩ := D.hq y hcnt β
    refine ⟨α, ?_⟩
    rw [D.x_eq α, hqα]
    have hyU : y ∈ D.U α := mem_iUnion₂.mpr ⟨β, hβα.le, hyG, hyP⟩
    rw [ite_eq_left_iff.mpr fun h ↦ absurd hyU h]

/-- **Claim 3.2**: for every `y ∈ X` and `γ : Ω`, `trunc γ y ∈ U γ`. -/
theorem trunc_mem_U {y : Cantor} (hy : y ∈ D.X) (γ : Ω) : trunc γ y ∈ D.U γ := by
  classical
  rw [D.X_eq_iUnion] at hy
  obtain ⟨α, hyG, hyP⟩ := mem_iUnion.mp hy
  by_cases hαγ : α ≤ γ
  · rw [trunc_eq_of_mem_powBelow (fun i hi ↦ hyP i (le_trans hαγ hi))]
    exact mem_iUnion₂.mpr ⟨α, hαγ, hyG, hyP⟩
  · have hγα : γ < α := lt_of_not_ge hαγ
    refine mem_iUnion₂.mpr ⟨γ, le_rfl, ?_, trunc_mem_powBelow γ y⟩
    simp only [G, mem_iInter]
    intro β hβγ
    have hyO : y ∈ D.O β := mem_iInter₂.mp hyG β (lt_trans hβγ hγα)
    rw [D.O_eq β] at hyO ⊢
    split_ifs with hact
    · rw [ite_eq_left_iff.mpr fun h ↦ absurd hact h] at hyO
      simp only [mem_iInter] at hyO ⊢
      intro b
      obtain ⟨s, hsF, hys⟩ := mem_iUnion₂.mp (hyO b)
      refine mem_biUnion hsF ?_
      exact (mem_cyl_trunc_iff (fun i ↦ lt_trans (D.hF_below β s hsF i) hβγ)).mpr hys
    · exact mem_univ _

/-- **Claim 3.3**: `D.X` is hereditarily Lindelöf. -/
theorem hereditarilyLindelof_X : HereditarilyLindelofSpace D.X := by
  refine hereditarilyLindelof_of_disjoint_families D.X fun k hk b B hBmono hBdisj ↦ ?_
  by_cases hBcnt : B.Countable
  · exact ⟨B, subset_rfl, hBcnt, inter_subset_right⟩
  -- `B` is uncountable: apply Approximation Proposition 2.3 at `α = ⊥`.
  obtain ⟨δ, -, hδ⟩ := exists_approx_ordinal hk B D.x D.support_x_countable ⊥
  -- Since `B` is uncountable, some `t ∈ B` is not strictly below `δ`.
  have hex_t : ∃ t ∈ B, ¬ TupleBelow δ t := by
    by_contra! hall
    have hsub : B ⊆ range (fun f : Fin k → Iio δ ↦ fun i ↦ (f i).val) := by
      intro t ht
      exact ⟨fun i ↦ ⟨t i, hall t ht i⟩, rfl⟩
    have : Countable (Iio δ) := (OmegaOne.countable_Iio δ).to_subtype
    exact hBcnt ((countable_range _).mono hsub)
  obtain ⟨t, htB, ht_not_below⟩ := hex_t
  obtain ⟨s, hs_inj, hs_prop, hs_tend⟩ := hδ t htB ht_not_below
  let B₀ : Set (Fin k → Ω) := range s
  have hB₀_sub : B₀ ⊆ B := by rintro _ ⟨n, rfl⟩; exact (hs_prop n).1
  have hB₀_cnt : B₀.Countable := countable_range s
  have hB₀_below : ∀ u ∈ B₀, TupleBelow δ u := by rintro _ ⟨n, rfl⟩; exact (hs_prop n).2
  obtain ⟨α, hδα, hmα, hFα⟩ := D.hF_cofinal k B₀ hB₀_cnt δ hB₀_below
  -- Show stage `α` is active!
  have hact : D.Active α := by
    subst hmα
    refine ⟨hk, fun u hu ↦ hBmono u (hB₀_sub ((hFα u).mp hu)),
      hBdisj.mono (fun u hu ↦ hB₀_sub ((hFα u).mp hu)),
      s, fun n ↦ (hFα (s n)).mpr (mem_range_self n),
      fun i ↦ trunc δ (D.x (t i)), hs_inj, ?_, hs_tend⟩
    intro i
    have hmemUδ : trunc δ (D.x (t i)) ∈ D.U δ := D.trunc_mem_U (mem_range_self (t i)) δ
    obtain ⟨β, hβδ, hβ⟩ := mem_iUnion₂.mp hmemUδ
    exact mem_iUnion₂.mpr ⟨β, le_trans hβδ hδα, hβ⟩
  -- Therefore `O α ⊆ cylUnion b B₀` (transported along `hmα`).
  have hOα_sub : D.O α ⊆ cylUnion b B₀ := by
    classical
    intro y hy
    rw [D.O_eq α, ite_eq_left_iff.mpr fun h ↦ absurd hact h] at hy
    subst hmα
    obtain ⟨u, huF, hyu⟩ := mem_iUnion₂.mp (mem_iInter.mp hy b)
    exact mem_biUnion ((hFα u).mp huF) hyu
  -- Every `y ∈ D.X \ D.O α` lies in `PowBelow α`.
  have hdiff_sub : D.X \ D.O α ⊆ PowBelow α := by
    rintro y ⟨hyX, hyO⟩
    rw [D.X_eq_iUnion] at hyX
    obtain ⟨β, hyG, hyP⟩ := mem_iUnion.mp hyX
    have hβα : β ≤ α := by
      by_contra hgt
      exact hyO (mem_iInter₂.mp hyG α (lt_of_not_ge hgt))
    intro i hi
    exact hyP i (le_trans hβα hi)
  -- `PowBelow α` is second-countable, hence hereditarily Lindelöf, so `PowBelow α ∩ cylUnion b B`
  -- is covered by countably many `[b, u]` with `u ∈ B`.
  have hLind : IsLindelof (PowBelow α ∩ cylUnion b B) := by
    let S : Set (PowBelow α) := (Subtype.val : PowBelow α → Cantor) ⁻¹' cylUnion b B
    have hSL : IsLindelof S := isLindelof_iff_lindelofSpace.mpr inferInstance
    have himg : Subtype.val '' S = PowBelow α ∩ cylUnion b B := by
      ext y; simp [S]
    rw [← himg]
    exact hSL.image continuous_subtypeVal
  obtain ⟨B₁, hB₁cnt, hB₁cov⟩ :=
    hLind.elim_countable_subcover (fun u : B ↦ cyl b u.val) (fun u ↦ isOpen_cyl b u.val)
      (fun y hy ↦ by
        obtain ⟨u, huB, hyu⟩ := mem_iUnion₂.mp hy.2
        exact mem_iUnion.mpr ⟨⟨u, huB⟩, hyu⟩)
  refine ⟨B₀ ∪ Subtype.val '' B₁, union_subset hB₀_sub (image_subset_iff.mpr fun u _ ↦ u.property),
    hB₀_cnt.union (hB₁cnt.image _), fun y ⟨hyX, hyB⟩ ↦ ?_⟩
  by_cases hyO : y ∈ D.O α
  · obtain ⟨u, huB₀, hyu⟩ := mem_iUnion₂.mp (hOα_sub hyO)
    exact mem_biUnion (Or.inl huB₀) hyu
  · have hyP : y ∈ PowBelow α := hdiff_sub ⟨hyX, hyO⟩
    obtain ⟨u, huB₁, hyu⟩ := mem_iUnion₂.mp (hB₁cov ⟨hyP, hyB⟩)
    exact mem_biUnion (Or.inr (mem_image_of_mem Subtype.val huB₁)) hyu

/-- **Claim 3.4**: `D.X` is not a D-space. -/
theorem not_isDSpace_X : ¬ IsDSpace D.X := by
  have hHL : HereditarilyLindelofSpace (range D.x) := D.hereditarilyLindelof_X
  have hLind : LindelofSpace (range D.x) := inferInstance
  refine not_isDSpace_of_contains_closed_discrete D.x D.x_mem_powBelow hLind ?_
  intro I hIcnt hIinj hIclosed hIdisc
  -- For every active stage `β`, infinitely many `u ∈ D.F β` are disjoint from `I`.
  have hact_inf : ∀ β : Ω, D.Active β → {u ∈ D.F β | Disjoint (range u) I}.Infinite := by
    intro β hact
    obtain ⟨hmβ, hmonoβ, hdisjβ, s, hsF, p, hs_inj, hpU, hp_tend⟩ := hact
    -- Show that for each `i : Fin (D.m β)`, `{n : ℕ | s n i ∈ I}` is finite.
    have hfin_i : ∀ i : Fin (D.m β), {n : ℕ | s n i ∈ I}.Finite := by
      intro i
      by_contra hinf
      have hinf' : {n : ℕ | s n i ∈ I}.Infinite := hinf
      -- `p i ∈ D.U β ⊆ D.X`, and `D.x (s n i) → p i` in `Cantor`, hence in `D.X`.
      have hpiX : p i ∈ D.X := by
        rw [D.X_eq_iUnion]
        obtain ⟨γ, -, hγ⟩ := mem_iUnion₂.mp (hpU i)
        exact mem_iUnion.mpr ⟨γ, hγ⟩
      let pX : range D.x := ⟨p i, hpiX⟩
      have htendX : Tendsto (fun n ↦ (⟨D.x (s n i), mem_range_self _⟩ : range D.x)) atTop (𝓝 pX) :=
        tendsto_subtype_rng.mpr (hp_tend i)
      -- Since `s n` are pairwise disjoint, `n ↦ s n i` is injective, so on `M = {n | s n i ∈ I}`
      -- the points `D.x (s n i)` are distinct elements of the closed discrete set `IX`.
      let IX : Set (range D.x) := (Subtype.val : range D.x → Cantor) ⁻¹' (D.x '' I)
      have hpi_mem : pX ∈ IX := by
        dsimp only [IX]
        rw [← hIclosed.closure_eq, mem_closure_iff]
        intro V hVo hpV
        obtain ⟨N, hN⟩ := eventually_atTop.mp (htendX.eventually (hVo.mem_nhds hpV))
        obtain ⟨n, hnM, hNn⟩ := hinf'.exists_gt N
        exact ⟨⟨D.x (s n i), mem_range_self _⟩, hN n hNn.le, mem_image_of_mem D.x hnM⟩
      rw [isDiscrete_iff_forall_mem_exists_isOpen] at hIdisc
      obtain ⟨V, hVo, hVeq⟩ := hIdisc pX hpi_mem
      have hpV : pX ∈ V := (Set.ext_iff.mp hVeq pX).mpr (mem_singleton pX) |>.1
      obtain ⟨N, hN⟩ := eventually_atTop.mp (htendX.eventually (hVo.mem_nhds hpV))
      obtain ⟨n₁, hn₁M, hNn₁⟩ := hinf'.exists_gt N
      obtain ⟨n₂, hn₂M, hn₁n₂⟩ := hinf'.exists_gt n₁
      have h1 : (⟨D.x (s n₁ i), mem_range_self _⟩ : range D.x) = pX := by
        have : (⟨D.x (s n₁ i), mem_range_self _⟩ : range D.x) ∈ V ∩ IX :=
          ⟨hN n₁ hNn₁.le, mem_image_of_mem D.x hn₁M⟩
        rw [hVeq] at this
        exact mem_singleton_iff.mp this
      have h2 : (⟨D.x (s n₂ i), mem_range_self _⟩ : range D.x) = pX := by
        have : (⟨D.x (s n₂ i), mem_range_self _⟩ : range D.x) ∈ V ∩ IX :=
          ⟨hN n₂ (hNn₁.le.trans hn₁n₂.le), mem_image_of_mem D.x hn₂M⟩
        rw [hVeq] at this
        exact mem_singleton_iff.mp this
      have hxEq : D.x (s n₁ i) = D.x (s n₂ i) := congrArg Subtype.val (h1.trans h2.symm)
      have hsEq : s n₁ i = s n₂ i := hIinj hn₁M hn₂M hxEq
      have hne_s : s n₁ ≠ s n₂ := fun h ↦ hn₁n₂.ne (hs_inj h)
      exact disjoint_left.mp (hdisjβ (hsF n₁) (hsF n₂) hne_s) (mem_range_self i)
        (hsEq ▸ mem_range_self i)
    have hbad_fin : {n : ℕ | ¬ Disjoint (range (s n)) I}.Finite := by
      have hsub : {n : ℕ | ¬ Disjoint (range (s n)) I} ⊆
          ⋃ i : Fin (D.m β), {n : ℕ | s n i ∈ I} := by
        intro n hn
        have hn' : ¬ Disjoint (range (s n)) I := hn
        rw [not_disjoint_iff] at hn'
        obtain ⟨_, ⟨i, rfl⟩, hiI⟩ := hn'
        exact mem_iUnion.mpr ⟨i, hiI⟩
      exact (finite_iUnion hfin_i).subset hsub
    have hgood_inf : {n : ℕ | Disjoint (range (s n)) I}.Infinite :=
      (infinite_univ.sdiff hbad_fin).mono fun n hn ↦ by simpa using hn.2
    exact (hgood_inf.image hs_inj.injOn).mono (by
      rintro _ ⟨n, hn, rfl⟩
      exact ⟨hsF n, hn⟩)
  -- Pick `α : Ω` strictly above `I`.
  obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable hIcnt
  let α : Ω := Order.succ γ
  have hIbelow : ∀ ξ ∈ I, ξ < α := fun ξ hξ ↦ lt_of_le_of_lt (hγ hξ) (Order.lt_succ γ)
  let ActBelow : Set Ω := {β : Ω | β < α ∧ D.Active β}
  by_cases hActEmpty : ActBelow = ∅
  · -- No active stages below `α`: `y = indicator I` lies in `G α ∩ PowBelow α ⊆ D.X`.
    classical
    let y : Cantor := fun ξ ↦ decide (ξ ∈ I)
    have hyG : y ∈ D.G α := by
      simp only [G, mem_iInter]
      intro β hβα
      have hnot : ¬ D.Active β := fun hact ↦ by
        have : β ∈ ActBelow := ⟨hβα, hact⟩
        rw [hActEmpty] at this
        exact this
      rw [D.O_eq β, ite_eq_right_iff.mpr fun h ↦ absurd h hnot]
      exact mem_univ _
    have hyP : y ∈ PowBelow α := fun ξ hξ ↦ by
      simp only [y, decide_eq_false_iff_not]
      exact fun hξI ↦ (hIbelow ξ hξI).not_ge hξ
    refine ⟨y, ?_, fun ξ hξ ↦ by simp [y, hξ]⟩
    change y ∈ D.X
    rw [D.X_eq_iUnion]
    exact mem_iUnion.mpr ⟨α, hyG, hyP⟩
  · -- Nonempty countable set of active stages below `α`: apply Selection Lemma 2.2!
    have hAct_ne : ActBelow.Nonempty := ne_empty_iff_nonempty.mp hActEmpty
    have hAct_cnt : ActBelow.Countable := (OmegaOne.countable_Iio α).mono fun _ h ↦ h.1
    have : Countable ActBelow := hAct_cnt.to_subtype
    have : Nonempty ActBelow := hAct_ne.to_subtype
    obtain ⟨enum, henum⟩ := exists_surjective_nat ActBelow
    obtain ⟨y, hyP, hyI, hyHit⟩ := exists_selection α I hIbelow
      (fun n ↦ D.m (enum n).val)
      (fun n ↦ D.F (enum n).val)
      (fun n ↦ (enum n).property.2.1)
      (fun n s hs ↦ ((enum n).property.2.2.1 s hs).injective)
      (fun n s hs i ↦ lt_trans (D.hF_below (enum n).val s hs i) (enum n).property.1)
      (fun n ↦ (enum n).property.2.2.2.1)
      (fun n ↦ hact_inf (enum n).val (enum n).property.2)
    have hyG : y ∈ D.G α := by
      simp only [G, mem_iInter]
      intro β hβα
      rw [D.O_eq β]
      split_ifs with hact
      · obtain ⟨n, hn⟩ := henum ⟨β, hβα, hact⟩
        have hβeq : (enum n).val = β := congrArg Subtype.val hn
        simp only [mem_iInter]
        intro b
        obtain ⟨u, huF, hyu⟩ := (hyHit n (hβeq.symm ▸ b)).nonempty
        cases hβeq
        exact mem_biUnion huF hyu
      · exact mem_univ _
    refine ⟨y, ?_, hyI⟩
    change y ∈ D.X
    rw [D.X_eq_iUnion]
    exact mem_iUnion.mpr ⟨α, hyG, hyP⟩

end ConstructionData

/-- **Tsaban's Main Theorem (Theorem 1.1 of arXiv:2609.08039)**: assuming CH, there exists a
subspace `X ⊆ Cantor` (hence regular, `T₁`, `T₂`, `T₃.₅`) that is hereditarily Lindelöf and not
a D-space. -/
theorem exists_hereditarilyLindelof_not_isDSpace_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ∃ X : Set Cantor, HereditarilyLindelofSpace X ∧ ¬ IsDSpace X := by
  obtain ⟨D⟩ := exists_constructionData_of_ch hCH
  exact ⟨D.X, D.hereditarilyLindelof_X, D.not_isDSpace_X⟩

end TopologyByExample.OpenProblems.Solutions.TsabanDSpace
