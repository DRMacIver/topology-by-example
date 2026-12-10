/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.Spaces.OmegaOne

/-!
# TBE-OP-0884: A topological group condensing onto a compactum need not be paracompact

Problem TBE-OP-0884 (`QagtPartQ3.ArhangelskiiBuzyakovaGroupOntoCompactIsParacompact`, from
Arhangel'skii and Buzyakova, *Better subtopologies*, QAGT 44(2) (2026), Question 2.8) asks
whether every Hausdorff topological group `G` admitting a continuous bijection onto a compact
Hausdorff space must itself be paracompact. The answer is no, in ZFC.

## The proof

Let `D := ℕ → ℤˣ` (the Cantor abelian group `(ℤ/2ℤ)^ℕ` of cardinality `𝔠`), let `κ := Set D`
(so `#D < #κ` by Cantor's theorem), and let `G := κ → D` with pointwise multiplication.

1. Equip `G` with the **countable-box topology** `τ`, where `W ⊆ G` is open iff for every `g ∈ W`
   there is a countable `C ⊆ κ` such that `{h : G | ∀ α ∈ C, h α = g α} ⊆ W`. This makes `(G, τ)`
   a Hausdorff topological group.
2. Equip the same underlying type `K := κ → (ℕ → ℤˣ)` with the Tychonoff product topology `σ`
   (with `ℤˣ` discrete and finite). Then `(K, σ)` is compact Hausdorff and `id : (G, τ) → (K, σ)`
   is a continuous bijection.
3. The sets `A₀` (functions injective off `d0 := 1`) and `A₁` (functions injective off
   `d1 := fun _ ↦ -1`) are closed in `(G, τ)`, disjoint (by Cantor's theorem `#D < #κ`), and
   cannot be separated by disjoint `τ`-open sets `U, V`, proved by a transfinite recursion along
   `OmegaOne` using an injection `OmegaOne × ℕ ↪ {d : D // d ≠ d0 ∧ d ≠ d1}` and regularity of
   `ω₁`. Hence `(G, τ)` is not normal, and therefore not paracompact.

This file was written by Antigravity (Google's AI model) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section

open Set Function Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0884

/-- The Cantor abelian group `D = (ℤˣ)^ℕ` of cardinality `𝔠`. -/
private abbrev D : Type := ℕ → ℤˣ

/-- The index type `κ = Set D`, which satisfies `#D < #κ` by Cantor's theorem. -/
private abbrev KIdx : Type := Set D

/-- The underlying abelian group `G = κ → D`. -/
private abbrev G : Type := KIdx → D

private def d0 : D := 1

private def d1 : D := fun _ ↦ -1

private lemma d0_ne_d1 : d0 ≠ d1 := by
  intro h
  have h0 : (1 : ℤˣ) = -1 := congr_fun h 0
  exact (by decide : (1 : ℤˣ) ≠ -1) h0

/-- The basic countable-box neighborhood of `g` determined by a coordinate set `C`. -/
private def basicNbhd (g : G) (C : Set KIdx) : Set G :=
  {h : G | ∀ α ∈ C, h α = g α}

private lemma mem_basicNbhd_self (g : G) (C : Set KIdx) : g ∈ basicNbhd g C :=
  fun _ _ ↦ rfl

/-- The countable-box topology on `G = κ → D`. -/
@[instance_reducible]
private def countableBoxTop : TopologicalSpace G where
  IsOpen W := ∀ g ∈ W, ∃ C : Set KIdx, C.Countable ∧ basicNbhd g C ⊆ W
  isOpen_univ _ _ := ⟨∅, countable_empty, fun _ _ ↦ trivial⟩
  isOpen_inter W₁ W₂ h₁ h₂ g hg := by
    obtain ⟨C₁, hC₁, hsub₁⟩ := h₁ g hg.1
    obtain ⟨C₂, hC₂, hsub₂⟩ := h₂ g hg.2
    exact ⟨C₁ ∪ C₂, hC₁.union hC₂, fun h hh ↦
      ⟨hsub₁ fun α hα ↦ hh α (Or.inl hα), hsub₂ fun α hα ↦ hh α (Or.inr hα)⟩⟩
  isOpen_sUnion 𝒮 h𝒮 g hg := by
    obtain ⟨W, hW, hgW⟩ := hg
    obtain ⟨C, hC, hsub⟩ := h𝒮 W hW g hgW
    exact ⟨C, hC, fun h hh ↦ ⟨W, hW, hsub hh⟩⟩

private lemma isOpen_basicNbhd (g : G) {C : Set KIdx} (hC : C.Countable) :
    @IsOpen G countableBoxTop (basicNbhd g C) := by
  intro h hh
  refine ⟨C, hC, fun x hx α hα ↦ ?_⟩
  exact (hx α hα).trans (hh α hα)

private lemma isTopologicalGroup_countableBox :
    @IsTopologicalGroup G countableBoxTop _ := by
  let _ : TopologicalSpace G := countableBoxTop
  have hmul : Continuous fun p : G × G ↦ p.1 * p.2 := by
    rw [continuous_def]
    intro W hW
    rw [isOpen_iff_forall_mem_open]
    intro p hp
    obtain ⟨C, hC, hsub⟩ := hW (p.1 * p.2) hp
    refine ⟨basicNbhd p.1 C ×ˢ basicNbhd p.2 C, ?_,
      (isOpen_basicNbhd p.1 hC).prod (isOpen_basicNbhd p.2 hC),
      ⟨mem_basicNbhd_self p.1 C, mem_basicNbhd_self p.2 C⟩⟩
    intro q hq
    apply hsub
    intro α hα
    change q.1 α * q.2 α = p.1 α * p.2 α
    rw [hq.1 α hα, hq.2 α hα]
  have hinv : Continuous fun g : G ↦ g⁻¹ := by
    rw [continuous_def]
    intro W hW g hg
    obtain ⟨C, hC, hsub⟩ := hW g⁻¹ hg
    refine ⟨C, hC, fun h hh ↦ hsub fun α hα ↦ ?_⟩
    change (h α)⁻¹ = (g α)⁻¹
    rw [hh α hα]
  exact { continuous_mul := hmul, continuous_inv := hinv }

private lemma t2Space_countableBox : @T2Space G countableBoxTop := by
  let _ : TopologicalSpace G := countableBoxTop
  refine ⟨fun f g hfg ↦ ?_⟩
  have hex : ∃ α : KIdx, f α ≠ g α := by
    by_contra h
    push Not at h
    exact hfg (funext h)
  obtain ⟨α, hα⟩ := hex
  refine ⟨basicNbhd f {α}, basicNbhd g {α},
    isOpen_basicNbhd f (countable_singleton α),
    isOpen_basicNbhd g (countable_singleton α),
    mem_basicNbhd_self f {α}, mem_basicNbhd_self g {α}, ?_⟩
  rw [Set.disjoint_left]
  intro h hhf hhg
  exact hα ((hhf α rfl).symm.trans (hhg α rfl))

private lemma exists_compact_condensation :
    ∃ (K : Type) (_ : TopologicalSpace K) (f : G → K),
      CompactSpace K ∧ T2Space K ∧ @Continuous G K countableBoxTop _ f ∧ Bijective f := by
  let _ : TopologicalSpace ℤˣ := ⊥
  have _ : DiscreteTopology ℤˣ := ⟨rfl⟩
  let σD : TopologicalSpace D := Pi.topologicalSpace
  let σG : TopologicalSpace G := @Pi.topologicalSpace KIdx (fun _ ↦ D) (fun _ ↦ σD)
  refine ⟨G, σG, id, ?_, ?_, ?_, bijective_id⟩
  · let _ : TopologicalSpace D := σD
    exact Pi.compactSpace
  · let _ : TopologicalSpace D := σD
    exact Pi.t2Space
  · let _ : TopologicalSpace G := countableBoxTop
    change @Continuous G G countableBoxTop σG id
    rw [continuous_pi_iff]
    intro α
    rw [continuous_pi_iff]
    intro n
    rw [continuous_def]
    intro S _ g hg
    refine ⟨{α}, countable_singleton α, fun h hh ↦ ?_⟩
    have hα : h α = g α := hh α rfl
    change h α n ∈ S
    rw [hα]
    exact hg

/-- Functions injective on all coordinates taking values other than `d0`. -/
private def A0 : Set G :=
  {f : G | ∀ d : D, d ≠ d0 → ∀ α β : KIdx, f α = d → f β = d → α = β}

/-- Functions injective on all coordinates taking values other than `d1`. -/
private def A1 : Set G :=
  {f : G | ∀ d : D, d ≠ d1 → ∀ α β : KIdx, f α = d → f β = d → α = β}

private lemma isClosed_A0 : @IsClosed G countableBoxTop A0 := by
  let _ : TopologicalSpace G := countableBoxTop
  rw [← isOpen_compl_iff]
  intro f hf
  simp only [mem_compl_iff, A0, mem_ofPred_eq, not_forall] at hf
  obtain ⟨d, hd, α, β, hα, hβ, hne⟩ := hf
  refine ⟨{α, β}, (countable_singleton β).insert α, fun g hg ↦ ?_⟩
  simp only [mem_compl_iff, A0, mem_ofPred_eq, not_forall]
  refine ⟨d, hd, α, β, ?_, ?_, hne⟩
  · exact (hg α (Or.inl rfl)).trans hα
  · exact (hg β (Or.inr rfl)).trans hβ

private lemma isClosed_A1 : @IsClosed G countableBoxTop A1 := by
  let _ : TopologicalSpace G := countableBoxTop
  rw [← isOpen_compl_iff]
  intro f hf
  simp only [mem_compl_iff, A1, mem_ofPred_eq, not_forall] at hf
  obtain ⟨d, hd, α, β, hα, hβ, hne⟩ := hf
  refine ⟨{α, β}, (countable_singleton β).insert α, fun g hg ↦ ?_⟩
  simp only [mem_compl_iff, A1, mem_ofPred_eq, not_forall]
  refine ⟨d, hd, α, β, ?_, ?_, hne⟩
  · exact (hg α (Or.inl rfl)).trans hα
  · exact (hg β (Or.inr rfl)).trans hβ

private lemma disjoint_A0_A1 : Disjoint A0 A1 := by
  rw [Set.disjoint_left]
  intro f hf0 hf1
  have hinj : Injective f := by
    intro α β hab
    by_cases h0 : f α = d0
    · exact hf1 d0 d0_ne_d1 α β h0 (hab.symm.trans h0)
    · exact hf0 (f α) h0 α β rfl hab.symm
  have hle : #KIdx ≤ #D := Cardinal.mk_le_of_injective hinj
  exact not_le_of_gt (Cardinal.cantor #D) (by simpa [KIdx] using hle)

/-- Explicit injection from `ℕ → Bool` into `{d : D // d ≠ d0 ∧ d ≠ d1}`. -/
private def boolSeqToD (b : ℕ → Bool) : {d : D // d ≠ d0 ∧ d ≠ d1} :=
  ⟨fun n ↦ match n with
    | 0 => 1
    | 1 => -1
    | n + 2 => if b n then 1 else -1,
    by
      constructor
      · intro h
        have h1 : (-1 : ℤˣ) = 1 := congr_fun h 1
        exact (by decide : (-1 : ℤˣ) ≠ 1) h1
      · intro h
        have h0 : (1 : ℤˣ) = -1 := congr_fun h 0
        exact (by decide : (1 : ℤˣ) ≠ -1) h0⟩

private lemma boolSeqToD_injective : Injective boolSeqToD := by
  intro b₁ b₂ h
  funext n
  have hval : (boolSeqToD b₁).val (n + 2) = (boolSeqToD b₂).val (n + 2) :=
    congr_fun (congr_arg Subtype.val h) (n + 2)
  simp only [boolSeqToD] at hval
  cases hb₁ : b₁ n <;> cases hb₂ : b₂ n <;> simp_all

/-- Existence of an injection `OmegaOne × ℕ → {d : D // d ≠ d0 ∧ d ≠ d1}`. -/
private lemma exists_inj_omegaOne_nat :
    ∃ ψ : OmegaOne × ℕ → {d : D // d ≠ d0 ∧ d ≠ d1}, Injective ψ := by
  have hmkO : #OmegaOne = ℵ₁ := by
    change #(Ordinal.omega 1).ToType = ℵ₁
    rw [Cardinal.mk_toType, Ordinal.card_omega]
  have hle : #(OmegaOne × ℕ) ≤ #(ℕ → Bool) := by
    rw [Cardinal.mk_prod, hmkO, Cardinal.mk_nat, Cardinal.lift_id, Cardinal.lift_id,
      Cardinal.mul_eq_left (Cardinal.aleph0_le_aleph 1) (Cardinal.aleph0_le_aleph 1)
        Cardinal.aleph0_ne_zero]
    have hcont : #(ℕ → Bool) = 𝔠 := by
      rw [Cardinal.mk_pi, Cardinal.prod_const, Cardinal.lift_id, Cardinal.mk_bool,
        Cardinal.mk_nat, Cardinal.lift_id, Cardinal.two_power_aleph0]
    rw [hcont]
    exact Cardinal.aleph_one_le_continuum
  obtain ⟨e⟩ := (Cardinal.le_def _ _).1 hle
  exact ⟨boolSeqToD ∘ e, boolSeqToD_injective.comp e.injective⟩

open Classical in
/-- Total choice of a natural-number coding on a countable subset `S ⊆ KIdx`. -/
private noncomputable def chooseNatCode (S : Set KIdx) (α : KIdx) : ℕ :=
  if hS : S.Countable then
    if hα : α ∈ S then
      letI : Countable S := hS.to_subtype
      Classical.choose (exists_injective_nat S) ⟨α, hα⟩
    else 0
  else 0

private lemma chooseNatCode_inj {S : Set KIdx} (hS : S.Countable)
    {α β : KIdx} (hα : α ∈ S) (hβ : β ∈ S) (heq : chooseNatCode S α = chooseNatCode S β) :
    α = β := by
  classical
  have _ : Countable S := hS.to_subtype
  simp only [chooseNatCode, hS, ↓reduceDIte, hα, hβ] at heq
  have hinj := Classical.choose_spec (exists_injective_nat S)
  exact congr_arg Subtype.val (hinj heq)

open Classical in
/-- Total choice of a countable neighborhood witness `E` for `f ∈ U`. -/
private noncomputable def chooseE (U : Set G) (f : G) : Set KIdx :=
  if h : ∃ E : Set KIdx, E.Countable ∧ basicNbhd f E ⊆ U then Classical.choose h else ∅

private lemma chooseE_spec {U : Set G} (hU : @IsOpen G countableBoxTop U) {f : G} (hf : f ∈ U) :
    (chooseE U f).Countable ∧ basicNbhd f (chooseE U f) ⊆ U := by
  classical
  have hex : ∃ E : Set KIdx, E.Countable ∧ basicNbhd f E ⊆ U := hU f hf
  simpa only [chooseE, hex, ↓reduceDIte] using Classical.choose_spec hex

/-- Raw triple `(C_ξ, f_ξ, E_ξ)` built at each stage `ξ : OmegaOne`. -/
private structure RawStage where
  C : Set KIdx
  f : G
  E : Set KIdx

open Classical in
/-- Transfinite recursion along `OmegaOne` producing `(C_ξ, f_ξ, E_ξ)`. -/
private noncomputable def stage (U : Set G)
    (ψ : OmegaOne × ℕ → {d : D // d ≠ d0 ∧ d ≠ d1}) : OmegaOne → RawStage :=
  WellFoundedLT.fix fun ξ prev ↦
    let BaseC : Set KIdx := ⋃ η : {η : OmegaOne // η < ξ}, (prev η.val η.property).C
    let Cξ : Set KIdx :=
      ⋃ η : {η : OmegaOne // η < ξ}, ((prev η.val η.property).C ∪ (prev η.val η.property).E)
    let fξ : G := fun α ↦
      if h1 : α ∈ BaseC then
        let η := Classical.choose (mem_iUnion.mp h1)
        (prev η.val η.property).f α
      else if α ∈ Cξ then
        (ψ (ξ, chooseNatCode (Cξ \ BaseC) α)).val
      else
        d0
    ⟨Cξ, fξ, chooseE U fξ⟩

open Classical in
private lemma stage_eq (U : Set G) (ψ : OmegaOne × ℕ → {d : D // d ≠ d0 ∧ d ≠ d1})
    (ξ : OmegaOne) :
    stage U ψ ξ =
      let BaseC : Set KIdx := ⋃ η : {η : OmegaOne // η < ξ}, (stage U ψ η.val).C
      let Cξ : Set KIdx :=
        ⋃ η : {η : OmegaOne // η < ξ}, ((stage U ψ η.val).C ∪ (stage U ψ η.val).E)
      let fξ : G := fun α ↦
        if h1 : α ∈ BaseC then
          let η := Classical.choose (mem_iUnion.mp h1)
          (stage U ψ η.val).f α
        else if α ∈ Cξ then
          (ψ (ξ, chooseNatCode (Cξ \ BaseC) α)).val
        else
          d0
      ⟨Cξ, fξ, chooseE U fξ⟩ := by
  simpa only [stage] using WellFoundedLT.fix_eq _ ξ

private lemma not_normal_countableBox : ¬ @NormalSpace G countableBoxTop := by
  classical
  let _ : TopologicalSpace G := countableBoxTop
  intro hnorm
  obtain ⟨U, V, hU, hV, hA0U, hA1V, hUV⟩ :=
    normal_separation isClosed_A0 isClosed_A1 disjoint_A0_A1
  obtain ⟨ψ, hψ⟩ := exists_inj_omegaOne_nat
  let C : OmegaOne → Set KIdx := fun ξ ↦ (stage U ψ ξ).C
  let f : OmegaOne → G := fun ξ ↦ (stage U ψ ξ).f
  let E : OmegaOne → Set KIdx := fun ξ ↦ (stage U ψ ξ).E
  let BaseC : OmegaOne → Set KIdx := fun ξ ↦ ⋃ η : {η : OmegaOne // η < ξ}, C η.val
  have hC_eq : ∀ ξ, C ξ = ⋃ η : {η : OmegaOne // η < ξ}, (C η.val ∪ E η.val) := fun ξ ↦
    congr_arg RawStage.C (stage_eq U ψ ξ)
  have hf_eq : ∀ ξ α, f ξ α =
      if h1 : α ∈ BaseC ξ then
        f (Classical.choose (mem_iUnion.mp h1)).val α
      else if α ∈ C ξ then
        (ψ (ξ, chooseNatCode (C ξ \ BaseC ξ) α)).val
      else
        d0 := fun ξ α ↦ by
    have h := congr_fun (congr_arg RawStage.f (stage_eq U ψ ξ)) α
    dsimp only at h
    change f ξ α = _ at h
    rw [← hC_eq ξ] at h
    exact h
  have hE_eq : ∀ ξ, E ξ = chooseE U (f ξ) := fun ξ ↦ by
    have h1 := congr_arg RawStage.E (stage_eq U ψ ξ)
    have h2 := congr_arg RawStage.f (stage_eq U ψ ξ)
    dsimp only at h1 h2
    exact h1.trans (congr_arg (chooseE U) h2.symm)
  have hBase_sub : ∀ ξ, BaseC ξ ⊆ C ξ := by
    intro ξ α hα
    rw [hC_eq]
    obtain ⟨η, hη⟩ := mem_iUnion.mp hα
    exact mem_iUnion.mpr ⟨η, Or.inl hη⟩
  have hE_sub_succ : ∀ ξ, E ξ ⊆ C (Order.succ ξ) := by
    intro ξ α hα
    rw [hC_eq]
    exact mem_iUnion.mpr ⟨⟨ξ, Order.lt_succ ξ⟩, Or.inr hα⟩
  -- Prove all stage invariants simultaneously by well-founded induction on `OmegaOne`.
  have hInv : ∀ ξ : OmegaOne,
      (C ξ).Countable ∧
      (∀ α, α ∉ C ξ → f ξ α = d0) ∧
      (∀ α ∈ C ξ, ∃ ζ ≤ ξ, ∃ n : ℕ, f ξ α = (ψ (ζ, n)).val) ∧
      (∀ α ∈ C ξ, ∀ β ∈ C ξ, f ξ α = f ξ β → α = β) ∧
      (∀ η ≤ ξ, C η ⊆ C ξ ∧ ∀ α ∈ C η, f ξ α = f η α) ∧
      ((E ξ).Countable ∧ basicNbhd (f ξ) (E ξ) ⊆ U) := by
    intro ξ
    induction ξ using WellFoundedLT.induction with
    | ind ξ ih =>
      have hIio : Countable {η : OmegaOne // η < ξ} := (OmegaOne.countable_Iio ξ).to_subtype
      have hC_count : (C ξ).Countable := by
        rw [hC_eq]
        exact countable_iUnion fun η ↦
          (ih η.val η.property).1.union (ih η.val η.property).2.2.2.2.2.1
      have hf_zero : ∀ α, α ∉ C ξ → f ξ α = d0 := by
        intro α hα
        have hnotBase : α ∉ BaseC ξ := fun h ↦ hα (hBase_sub ξ h)
        rw [hf_eq, dite_eq_right hnotBase, ite_eq_right hα]
      have hcoh : ∀ η ≤ ξ, C η ⊆ C ξ ∧ ∀ α ∈ C η, f ξ α = f η α := by
        intro η hηξ
        rcases eq_or_lt_of_le hηξ with rfl | hlt
        · exact ⟨Subset.rfl, fun _ _ ↦ rfl⟩
        · refine ⟨fun α hα ↦ hBase_sub ξ (mem_iUnion.mpr ⟨⟨η, hlt⟩, hα⟩), fun α hα ↦ ?_⟩
          have hmem : α ∈ BaseC ξ := mem_iUnion.mpr ⟨⟨η, hlt⟩, hα⟩
          rw [hf_eq, dite_eq_left hmem]
          set η' := Classical.choose (mem_iUnion.mp hmem)
          have hα' : α ∈ C η'.val := Classical.choose_spec (mem_iUnion.mp hmem)
          rcases le_total η η'.val with hle | hle
          · exact ((ih η'.val η'.property).2.2.2.2.1 η hle).2 α hα
          · exact (((ih η hlt).2.2.2.2.1 η'.val hle).2 α hα').symm
      have hf_range : ∀ α ∈ C ξ, ∃ ζ ≤ ξ, ∃ n : ℕ, f ξ α = (ψ (ζ, n)).val := by
        intro α hα
        by_cases hbase : α ∈ BaseC ξ
        · obtain ⟨η, hη⟩ := mem_iUnion.mp hbase
          rw [(hcoh η.val (le_of_lt η.property)).2 α hη]
          obtain ⟨ζ, hζη, n, hn⟩ := (ih η.val η.property).2.2.1 α hη
          exact ⟨ζ, hζη.trans (le_of_lt η.property), n, hn⟩
        · rw [hf_eq, dite_eq_right hbase, ite_eq_left hα]
          exact ⟨ξ, le_rfl, chooseNatCode (C ξ \ BaseC ξ) α, rfl⟩
      have hf_inj : ∀ α ∈ C ξ, ∀ β ∈ C ξ, f ξ α = f ξ β → α = β := by
        intro α hα β hβ hab
        by_cases hαb : α ∈ BaseC ξ <;> by_cases hβb : β ∈ BaseC ξ
        · obtain ⟨η₁, hη₁⟩ := mem_iUnion.mp hαb
          obtain ⟨η₂, hη₂⟩ := mem_iUnion.mp hβb
          let η := max η₁.val η₂.val
          have hηlt : η < ξ := max_lt η₁.property η₂.property
          have hαη : α ∈ C η := ((ih η hηlt).2.2.2.2.1 η₁.val (le_max_left _ _)).1 hη₁
          have hβη : β ∈ C η := ((ih η hηlt).2.2.2.2.1 η₂.val (le_max_right _ _)).1 hη₂
          have hfa : f η α = f ξ α := ((hcoh η (le_of_lt hηlt)).2 α hαη).symm
          have hfb : f η β = f ξ β := ((hcoh η (le_of_lt hηlt)).2 β hβη).symm
          exact (ih η hηlt).2.2.2.1 α hαη β hβη (hfa.trans (hab.trans hfb.symm))
        · exfalso
          obtain ⟨η, hη⟩ := mem_iUnion.mp hαb
          rw [(hcoh η.val (le_of_lt η.property)).2 α hη,
            hf_eq ξ β, dite_eq_right hβb, ite_eq_left hβ] at hab
          obtain ⟨ζ, hζη, n, hn⟩ := (ih η.val η.property).2.2.1 α hη
          rw [hn] at hab
          have hpair := hψ (Subtype.ext hab)
          have hζξ : ζ = ξ := congr_arg Prod.fst hpair
          exact ne_of_lt (hζη.trans_lt η.property) hζξ
        · exfalso
          obtain ⟨η, hη⟩ := mem_iUnion.mp hβb
          rw [(hcoh η.val (le_of_lt η.property)).2 β hη,
            hf_eq ξ α, dite_eq_right hαb, ite_eq_left hα] at hab
          obtain ⟨ζ, hζη, n, hn⟩ := (ih η.val η.property).2.2.1 β hη
          rw [hn] at hab
          have hpair := hψ (Subtype.ext hab.symm)
          have hζξ : ζ = ξ := congr_arg Prod.fst hpair
          exact ne_of_lt (hζη.trans_lt η.property) hζξ
        · rw [hf_eq ξ α, dite_eq_right hαb, ite_eq_left hα,
            hf_eq ξ β, dite_eq_right hβb, ite_eq_left hβ] at hab
          have hpair := hψ (Subtype.ext hab)
          have hcode : chooseNatCode (C ξ \ BaseC ξ) α = chooseNatCode (C ξ \ BaseC ξ) β :=
            congr_arg Prod.snd hpair
          exact chooseNatCode_inj (hC_count.mono sdiff_subset) ⟨hα, hαb⟩ ⟨hβ, hβb⟩ hcode
      have hf_A0 : f ξ ∈ A0 := by
        intro d hd α β hα hβ
        have hαC : α ∈ C ξ := by
          by_contra hnot
          exact hd (hα.symm.trans (hf_zero α hnot))
        have hβC : β ∈ C ξ := by
          by_contra hnot
          exact hd (hβ.symm.trans (hf_zero β hnot))
        exact hf_inj α hαC β hβC (hα.trans hβ.symm)
      have hE_ok : (E ξ).Countable ∧ basicNbhd (f ξ) (E ξ) ⊆ U := by
        rw [hE_eq]
        exact chooseE_spec hU (hA0U hf_A0)
      exact ⟨hC_count, hf_zero, hf_range, hf_inj, hcoh, hE_ok⟩
  -- Assemble the limit function `y ∈ A₁`.
  let Call : Set KIdx := ⋃ ξ : OmegaOne, C ξ
  let y : G := fun α ↦
    if h : α ∈ Call then f (Classical.choose (mem_iUnion.mp h)) α else d1
  have hy_eq : ∀ ξ : OmegaOne, ∀ α ∈ C ξ, y α = f ξ α := by
    intro ξ α hα
    have hmem : α ∈ Call := mem_iUnion.mpr ⟨ξ, hα⟩
    simp only [y, hmem, ↓reduceDIte]
    set η := Classical.choose (mem_iUnion.mp hmem)
    have hαη : α ∈ C η := Classical.choose_spec (mem_iUnion.mp hmem)
    rcases le_total ξ η with hle | hle
    · exact ((hInv η).2.2.2.2.1 ξ hle).2 α hα
    · exact (((hInv ξ).2.2.2.2.1 η hle).2 α hαη).symm
  have hy_A1 : y ∈ A1 := by
    intro d hd α β hα hβ
    have hαC : α ∈ Call := by
      by_contra hnot
      exact hd (hα.symm.trans (by simp [y, hnot]))
    have hβC : β ∈ Call := by
      by_contra hnot
      exact hd (hβ.symm.trans (by simp [y, hnot]))
    obtain ⟨ξ₁, hξ₁⟩ := mem_iUnion.mp hαC
    obtain ⟨ξ₂, hξ₂⟩ := mem_iUnion.mp hβC
    let ξ := max ξ₁ ξ₂
    have hαξ : α ∈ C ξ := ((hInv ξ).2.2.2.2.1 ξ₁ (le_max_left _ _)).1 hξ₁
    have hβξ : β ∈ C ξ := ((hInv ξ).2.2.2.2.1 ξ₂ (le_max_right _ _)).1 hξ₂
    have hfa : f ξ α = d := (hy_eq ξ α hαξ).symm.trans hα
    have hfb : f ξ β = d := (hy_eq ξ β hβξ).symm.trans hβ
    exact (hInv ξ).2.2.2.1 α hαξ β hβξ (hfa.trans hfb.symm)
  -- Pick a countable neighborhood `basicNbhd y F ⊆ V`.
  obtain ⟨F, hF_count, hF_sub⟩ := hV y (hA1V hy_A1)
  -- Bound the birth stages of `F ∩ Call` by some `ξ* : OmegaOne`.
  let stageOf : ↥(F ∩ Call) → OmegaOne := fun x ↦ Classical.choose (mem_iUnion.mp x.property.2)
  have hFC_count : Countable ↥(F ∩ Call) := (hF_count.mono inter_subset_left).to_subtype
  have hrange_count : (range stageOf).Countable := countable_range stageOf
  obtain ⟨ξstar, hξstar⟩ := OmegaOne.bddAbove_of_countable hrange_count
  have hFC_sub : F ∩ Call ⊆ C ξstar := by
    intro α ⟨hαF, hαC⟩
    have hle : stageOf ⟨α, hαF, hαC⟩ ≤ ξstar := hξstar (mem_range_self _)
    have hmem : α ∈ C (stageOf ⟨α, hαF, hαC⟩) := Classical.choose_spec (mem_iUnion.mp hαC)
    exact ((hInv ξstar).2.2.2.2.1 _ hle).1 hmem
  -- Construct `g ∈ U ∩ V`.
  let g : G := fun α ↦ if α ∈ E ξstar then f ξstar α else y α
  have hgU : g ∈ U := (hInv ξstar).2.2.2.2.2.2 fun α hα ↦ by simp [g, hα]
  have hgV : g ∈ V := by
    apply hF_sub
    intro α hαF
    by_cases hαE : α ∈ E ξstar
    · have hαCall : α ∈ Call := mem_iUnion.mpr ⟨Order.succ ξstar, hE_sub_succ ξstar hαE⟩
      have hαC : α ∈ C ξstar := hFC_sub ⟨hαF, hαCall⟩
      simp only [g, hαE, ↓reduceIte]
      exact (hy_eq ξstar α hαC).symm
    · simp only [g, hαE, ↓reduceIte]
  exact Set.disjoint_left.mp hUV hgU hgV

/-- Disproof of `QagtPartQ3.ArhangelskiiBuzyakovaGroupOntoCompactIsParacompact` (TBE-OP-0884):
the countable-box Boolean group `G = (Set (ℕ → ℤˣ)) → (ℕ → ℤˣ)` is a Hausdorff topological group
condensing onto a compact Hausdorff group via `id`, yet is not normal and hence not paracompact. -/
theorem disproved : ¬ QagtPartQ3.ArhangelskiiBuzyakovaGroupOntoCompactIsParacompact := by
  intro h
  have hpara : @ParacompactSpace G countableBoxTop :=
    @h G _ countableBoxTop isTopologicalGroup_countableBox t2Space_countableBox
      exists_compact_condensation
  let _ : TopologicalSpace G := countableBoxTop
  have _ : T2Space G := t2Space_countableBox
  have _ : ParacompactSpace G := hpara
  exact not_normal_countableBox inferInstance

end TopologyByExample.OpenProblems.Solutions.TbeOp0884
