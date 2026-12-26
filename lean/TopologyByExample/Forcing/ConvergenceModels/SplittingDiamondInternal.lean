/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Bridge.Basic
public import TopologyByExample.Forcing.OstaszewskiModels.Ground
public import TopologyByExample.Forcing.OstaszewskiModels.Runs
public import TopologyByExample.Forcing.ConvergenceModels.SplittingDiamond
public import TopologyByExample.Forcing.InternalForms.Alephs
public import TopologyByExample.Forcing.LindelofCones.Syntax
import TopologyByExample.Forcing.Internal.Naturals
import all TopologyByExample.Forcing.Bridge.AgreementInSyntax
import all TopologyByExample.Forcing.FillingAxiom.Consistent
import all TopologyByExample.Forcing.LindelofCones.Sentences
import all TopologyByExample.Forcing.OstaszewskiModels.Sentence

/-!
# The splitting diamond in a transitive model

The splitting diamond in its form with finite sets is stated for a transitive model of ZFC and
expressed by a closed sentence of set theory. In the universe of all sets the sentence is equivalent
to the splitting diamond.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set

namespace TopologyByExample.Forcing

open TransitiveModel Runs

/-- One of the finite sets which `C` assigns to `δ` and `n` is contained in `A` and in `δ`. Here `Φ`
is the set of all finite sets of countable ordinals. -/
@[expose] def ChosenAt (Φ C A δ n : ZFSet.{u}) : Prop :=
  ∃ s ∈ Φ, Tr C δ n s ∧ s ⊆ A ∧ s ⊆ δ

/-- If the set of the numbers chosen by `A` at `δ` is infinite, then all pieces of the partition
which `G` gives to `δ` meet it in an infinite set. -/
@[expose] def SplitsAt (w Φ C G A δ : ZFSet.{u}) : Prop :=
  (∀ m ∈ w, ∃ n ∈ w, m ∈ n ∧ ChosenAt Φ C A δ n) →
    ∀ l ∈ w, ∀ m ∈ w, ∃ n ∈ w, m ∈ n ∧ Tr G δ n l ∧ ChosenAt Φ C A δ n

/-- The set `G` gives to each member of `W` a function on the natural numbers. -/
@[expose] def IsColoring (w W G : ZFSet.{u}) : Prop :=
  ∀ δ ∈ W, ∀ n ∈ w, ∃ l ∈ w, Tr G δ n l ∧ ∀ l' ∈ w, Tr G δ n l' → l' = l

/-- The splitting diamond in the transitive model `M`. -/
@[expose] def SplittingDiamondIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ C ∈ M, ∃ G ∈ M, IsColoring ZFSet.omega (aleph1In M) G ∧
    ∀ A ∈ M, A ⊆ aleph1In M → ∀ E ∈ M, IsClubIn M E →
      ∃ δ ∈ E, SplitsAt ZFSet.omega (b3FinSubsetsIn M (aleph1In M)) C G A δ

/-! ### A sentence -/

section Syntax

private theorem chosen_def (Φ C A δ n : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    ChosenAt (ρ Φ) (ρ C) (ρ A) (ρ δ) (ρ n)) :=
  PureDelta0.bex Φ ((delta0_tr (C + 1) (δ + 1) (n + 1) 0).and
    ((PureDelta0.subset 0 (A + 1)).and (PureDelta0.subset 0 (δ + 1))))

private theorem splits_def (w Φ C G A δ : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    SplitsAt (ρ w) (ρ Φ) (ρ C) (ρ G) (ρ A) (ρ δ)) :=
  (PureDelta0.ball w (PureDelta0.bex (w + 1) ((PureDelta0.mem 1 0).and
    (chosen_def (Φ + 2) (C + 2) (A + 2) (δ + 2) 0)))).imp
  (PureDelta0.ball w (PureDelta0.ball (w + 1) (PureDelta0.bex (w + 2) ((PureDelta0.mem 1 0).and
    ((delta0_tr (G + 3) (δ + 3) 0 2).and (chosen_def (Φ + 3) (C + 3) (A + 3) (δ + 3) 0))))))

private theorem coloring_def (w W G : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    IsColoring (ρ w) (ρ W) (ρ G)) :=
  PureDelta0.ball W (PureDelta0.ball (w + 1) (PureDelta0.bex (w + 2)
    ((delta0_tr (G + 3) 2 1 0).and (PureDelta0.ball (w + 3) ((delta0_tr (G + 4) 3 2 0).imp
      (PureDelta0.eq 0 1))))))

private def DiamondAt (T : Set ZFSet.{u}) (w W : ZFSet.{u}) : Prop :=
  ∃ Φ ∈ T, FinsAt W Φ ∧ ∀ C ∈ T, ∃ G ∈ T, IsColoring w W G ∧
    ∀ A ∈ T, A ⊆ W → ∀ E ∈ T, PureDelta0.ClubAt W E → ∃ δ ∈ E, SplitsAt w Φ C G A δ

private theorem diamondAt_def (w W : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ DiamondAt T (ρ w) (ρ W)) :=
  .ex ((fins_def (W + 1) 0).toPureFormula.and (.all (.ex
    ((coloring_def (w + 3) (W + 3) 0).toPureFormula.and (.all
      ((PureDelta0.subset 0 (W + 4)).toPureFormula.imp (.all
        ((PureDelta0.clubAt (W + 5) 0).imp (PureDelta0.bex 0
          (splits_def (w + 6) 5 4 3 2 0))).toPureFormula)))))))

private def DiamondSentence (T : Set ZFSet.{u}) : Prop :=
  ∃ o ∈ T, o = ZFSet.omega ∧ ∃ w ∈ T, PureFormula.AlephAt T o w ∧ DiamondAt T o w

private theorem diamondSentence_def :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun _ ↦ DiamondSentence T) :=
  PureFormula.ex ((PureDelta0.isOmega 0).toPureFormula.and (PureFormula.ex
    ((PureFormula.alephAt 1 0).and (diamondAt_def 1 0))))

private theorem diamondAt_iff (M : Set ZFSet.{u}) [TransitiveModel M] :
    DiamondAt M ZFSet.omega (aleph1In M) ↔ SplittingDiamondIn M := by
  constructor
  · rintro ⟨Φ, -, hf, h⟩
    have hΦ : Φ = b3FinSubsetsIn M (aleph1In M) := ZFSet.ext fun y ↦
      ((finsAt_iff isOrdinal_aleph1In).mp hf y).trans (isFins_b3FinSubsetsIn aleph1In_mem y).symm
    subst hΦ
    exact h
  · exact fun h ↦ ⟨_, b3FinSubsetsIn_mem aleph1In_mem,
      (finsAt_iff isOrdinal_aleph1In).mpr (isFins_b3FinSubsetsIn aleph1In_mem), h⟩

private theorem diamondSentence_iff (M : Set ZFSet.{u}) [TransitiveModel M] :
    DiamondSentence M ↔ SplittingDiamondIn M := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  constructor
  · rintro ⟨_, _, rfl, κ, _, ⟨ho, hn, hm⟩, h⟩
    have ek : κ = aleph1In M := eq_cardSuccIn_of_char hw ho hn hm
    subst ek
    exact (diamondAt_iff M).mp h
  · intro h
    exact ⟨_, hw, rfl, _, aleph1In_mem, ⟨isOrdinal_cardSuccIn hw, not_hasInjectionIn_cardSuccIn hw,
      fun _ hb ↦ hasInjectionIn_of_mem_cardSuccIn hw hb⟩, (diamondAt_iff M).mpr h⟩

/-- A single closed sentence expresses the splitting diamond in every transitive model. -/
theorem SplittingDiamondIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M], (Satisfies M φ ↔ SplittingDiamondIn M) := by
  obtain ⟨φ, hφ⟩ := diamondSentence_def.{0}.exists_formula
  refine ⟨_, isSentence_closeAll φ, fun M _ ↦ ?_⟩
  exact (realize_closeAll (nonempty (M := M)) φ.freeBound φ (DiamondSentence M)
    (hφ M trans) (fun _ ↦ ∅) (fun _ ↦ empty_mem M)).trans (diamondSentence_iff M)

end Syntax

/-! ### The universe -/

section Bridge

open Filling

private abbrev U := (univ : Set ZFSet.{0})

/-- The set of von Neumann ordinals given by a set of countable ordinals. -/
private noncomputable def code (S : Set OmegaOne) : ZFSet.{0} :=
  ZFSet.sep (fun z ↦ ∃ a ∈ S, pt a = z) (aleph1In U)

private theorem mem_code {S : Set OmegaOne} {z : ZFSet.{0}} :
    z ∈ code S ↔ ∃ a ∈ S, pt a = z :=
  ZFSet.mem_sep.trans ⟨And.right, fun ⟨a, ha, h⟩ ↦ ⟨mem_aleph1.mpr ⟨a, h⟩, a, ha, h⟩⟩

private theorem pt_mem_code {S : Set OmegaOne} {a : OmegaOne} : pt a ∈ code S ↔ a ∈ S :=
  mem_code.trans ⟨fun ⟨_, hb, h⟩ ↦ pt_injective h ▸ hb, fun h ↦ ⟨a, h, rfl⟩⟩

private theorem code_preimage {A : ZFSet.{0}} (hA : A ⊆ aleph1In U) : code {a | pt a ∈ A} = A := by
  ext z
  rw [mem_code]
  constructor
  · rintro ⟨a, ha, rfl⟩
    exact ha
  · intro hz
    obtain ⟨a, rfl⟩ := mem_aleph1.mp (hA hz)
    exact ⟨a, hz, rfl⟩

private theorem exists_code {S : Set OmegaOne} {p : ZFSet.{0} → Prop} :
    (∃ z ∈ code S, p z) ↔ ∃ a ∈ S, p (pt a) := by
  simp only [mem_code]
  exact ⟨fun ⟨_, ⟨a, ha, rfl⟩, h⟩ ↦ ⟨a, ha, h⟩, fun ⟨a, ha, h⟩ ↦ ⟨_, ⟨a, ha, rfl⟩, h⟩⟩

private theorem forall_pt {a : OmegaOne} {p : ZFSet.{0} → Prop} :
    (∀ z ∈ pt a, p z) ↔ ∀ b < a, p (pt b) := by
  constructor
  · exact fun h b hb ↦ h _ (pt_mem_pt.mpr hb)
  · intro h z hz
    obtain ⟨b, rfl⟩ := mem_aleph1.mp ((isOrdinal_aleph1In (M := U)).isTransitive.mem_trans hz
      (mem_aleph1.mpr ⟨a, rfl⟩))
    exact h b (pt_mem_pt.mp hz)

private theorem isClubIn_code {S : Set OmegaOne} : IsClubIn U (code S) ↔ IsClub S := by
  have h₀ (a : OmegaOne) : pt a ≠ ∅ ↔ ∃ b, b < a := by
    rw [ne_eq, ZFSet.eq_empty, forall_pt (p := fun _ ↦ False) (a := a)]
    simp
  rw [IsClubIn, and_iff_right (show code S ⊆ aleph1In U from ZFSet.sep_subset), isClub_iff,
    dirSupClosed_iff_forall_isCofinal_Iio, and_comm]
  simp only [forall_aleph1, exists_code, forall_pt, pt_mem_pt, pt_mem_code, h₀]
  refine and_congr Iff.rfl ⟨fun h a ↦ ?_, fun h a ↦ ?_⟩
  · obtain ⟨b, hb, hab⟩ := h a
    exact ⟨b, hb, hab.le⟩
  · obtain ⟨b, hb, hab⟩ := h (Order.succ a)
    exact ⟨b, hb, (Order.lt_succ a).trans_le hab⟩

private theorem fs_subset_code {s : Finset OmegaOne} {S : Set OmegaOne} :
    fs s ⊆ code S ↔ ↑s ⊆ S :=
  ⟨fun h _ ha ↦ pt_mem_code.mp (h (pt_mem_fs.mpr ha)), fun h _ hz ↦
    have ⟨a, ha, he⟩ := mem_fs.mp hz
    mem_code.mpr ⟨a, h ha, he⟩⟩

private theorem fs_subset_pt {s : Finset OmegaOne} {δ : OmegaOne} : fs s ⊆ pt δ ↔ ↑s ⊆ Iio δ :=
  ⟨fun h _ ha ↦ pt_mem_pt.mp (h (pt_mem_fs.mpr ha)), fun h _ hz ↦
    have ⟨_, ha, he⟩ := mem_fs.mp hz
    he ▸ pt_mem_pt.mpr (h ha)⟩

private noncomputable abbrev Fins : ZFSet.{0} := b3FinSubsetsIn U (aleph1In U)

private theorem isFins : IsFins (aleph1In U) Fins := isFins_b3FinSubsetsIn aleph1In_mem

private theorem infinite_iff {P : ℕ → Prop} : {n | P n}.Infinite ↔ ∀ m, ∃ n, m < n ∧ P n :=
  ⟨fun h m ↦ (h.exists_gt m).imp fun _ h ↦ ⟨h.2, h.1⟩, fun h ↦ infinite_of_forall_exists_gt
    fun m ↦ (h m).imp fun _ h ↦ ⟨h.2, h.1⟩⟩

private theorem splitsAt_iff {C G : ZFSet.{0}} {D : OmegaOne → ℕ → Set (Finset OmegaOne)}
    {g : OmegaOne → ℕ → ℕ} (hC : ∀ δ n s, Tr C (pt δ) (zfNat n) (fs s) ↔ s ∈ D δ n)
    (hG : ∀ δ n l, Tr G (pt δ) (zfNat n) (zfNat l) ↔ g δ n = l) {S : Set OmegaOne} {δ : OmegaOne} :
    SplitsAt ZFSet.omega Fins C G (code S) (pt δ) ↔
      ({n | ∃ s ∈ D δ n, ↑s ⊆ S ∩ Iio δ}.Infinite →
        SplitsAll (g δ) {n | ∃ s ∈ D δ n, ↑s ⊆ S ∩ Iio δ}) := by
  have h (n : ℕ) : ChosenAt Fins C (code S) (pt δ) (zfNat n) ↔ ∃ s ∈ D δ n, ↑s ⊆ S ∩ Iio δ := by
    constructor
    · rintro ⟨y, hy, ht, h₁, h₂⟩
      obtain ⟨s, rfl⟩ := (mem_fins isFins).mp hy
      exact ⟨s, (hC _ _ _).mp ht, subset_inter (fs_subset_code.mp h₁) (fs_subset_pt.mp h₂)⟩
    · rintro ⟨s, hs, h⟩
      obtain ⟨h₁, h₂⟩ := subset_inter_iff.mp h
      exact ⟨_, fs_mem isFins s, (hC _ _ _).mpr hs, fs_subset_code.mpr h₁, fs_subset_pt.mpr h₂⟩
  simp only [SplitsAt, SplitsAll, forall_mem_omega, exists_mem_omega, zfNat_mem_iff, h, hG,
    infinite_iff, mem_ofPred_eq, and_comm]

/-- Every relation is coded by a set of triples. -/
private theorem exists_triples {α β γ : Type} {X Y Z : ZFSet.{0}} {a : α → ZFSet.{0}}
    {b : β → ZFSet.{0}} {c : γ → ZFSet.{0}} (ha : Function.Injective a) (hb : Function.Injective b)
    (hc : Function.Injective c) (haX : ∀ i, a i ∈ X) (hbY : ∀ i, b i ∈ Y) (hcZ : ∀ i, c i ∈ Z)
    (R : α → β → γ → Prop) : ∃ T, ∀ i j k, Tr T (a i) (b j) (c k) ↔ R i j k := by
  refine ⟨ZFSet.sep (fun z ↦ ∃ i j k, R i j k ∧ z = ZFSet.pair (a i) (ZFSet.pair (b j) (c k)))
    (ZFSet.prod X (ZFSet.prod Y Z)), fun i j k ↦ ZFSet.mem_sep.trans ⟨?_, fun h ↦ ?_⟩⟩
  · rintro ⟨-, i', j', k', h, he⟩
    obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp he
    obtain ⟨h₂, h₃⟩ := ZFSet.pair_inj.mp h₂
    rwa [ha h₁, hb h₂, hc h₃]
  · exact ⟨ZFSet.pair_mem_prod.mpr ⟨haX i, ZFSet.pair_mem_prod.mpr ⟨hbY j, hcZ k⟩⟩, i, j, k, h, rfl⟩

/-- **In the universe of all sets the internal principle is the splitting diamond.** -/
theorem splittingDiamondIn_univ_iff :
    SplittingDiamondIn (Set.univ : Set ZFSet.{0}) ↔ SplittingDiamond := by
  classical
  rw [splittingDiamond_iff_fin]
  have hpt (a : OmegaOne) : pt a ∈ aleph1In U := mem_aleph1.mpr ⟨a, rfl⟩
  constructor
  · intro h D
    obtain ⟨C, hC⟩ := exists_triples pt_injective zfNat_injective fs_injective hpt zfNat_mem_omega
      (fs_mem isFins) fun δ n s ↦ s ∈ D δ n
    obtain ⟨G, -, hG, hs⟩ := h C (mem_univ _)
    have h₁ (δ : OmegaOne) (n : ℕ) : ∃ l, ∀ l', Tr G (pt δ) (zfNat n) (zfNat l') ↔ l = l' := by
      obtain ⟨l, hl, ht, hu⟩ := hG _ (hpt δ) _ (zfNat_mem_omega n)
      obtain ⟨l, rfl⟩ := mem_omega_iff.mp hl
      exact ⟨l, fun l' ↦ ⟨fun h ↦ (zfNat_injective (hu _ (zfNat_mem_omega l') h)).symm,
        fun e ↦ e ▸ ht⟩⟩
    choose g hg using h₁
    refine ⟨g, fun S E hE ↦ ?_⟩
    obtain ⟨_, hδ, h⟩ := hs (code S) (mem_univ _) ZFSet.sep_subset (code E) (mem_univ _)
      (isClubIn_code.mpr hE)
    obtain ⟨δ, hδE, rfl⟩ := mem_code.mp hδ
    exact ⟨δ, (splitsAt_iff hC hg).mp h, hδE⟩
  · intro h C _
    obtain ⟨g, hg⟩ := h fun δ n ↦ {s | Tr C (pt δ) (zfNat n) (fs s)}
    obtain ⟨G, hG⟩ := exists_triples pt_injective zfNat_injective zfNat_injective hpt
      zfNat_mem_omega zfNat_mem_omega fun δ n l ↦ g δ n = l
    refine ⟨G, mem_univ _, fun δ hδ n hn ↦ ?_, fun A _ hA E _ hE ↦ ?_⟩
    · obtain ⟨δ, rfl⟩ := mem_aleph1.mp hδ
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      refine ⟨_, zfNat_mem_omega (g δ n), (hG _ _ _).mpr rfl, fun l hl h ↦ ?_⟩
      obtain ⟨l, rfl⟩ := mem_omega_iff.mp hl
      rw [(hG _ _ _).mp h]
    · obtain ⟨δ, hδ, hδE⟩ := hg {a | pt a ∈ A}
        (isClubIn_code.mp ((code_preimage hE.1).symm ▸ hE))
      refine ⟨pt δ, hδE, ?_⟩
      rw [← code_preimage hA]
      exact (splitsAt_iff (D := fun δ n ↦ {s | Tr C (pt δ) (zfNat n) (fs s)})
        (fun _ _ _ ↦ Iff.rfl) hG).mpr hδ

end Bridge

/-- A closed sentence expressing the splitting diamond. -/
noncomputable def splittingDiamondSentence : ZFFormula :=
  SplittingDiamondIn.exists_sentence.choose

theorem isSentence_splittingDiamondSentence : splittingDiamondSentence.IsSentence :=
  SplittingDiamondIn.exists_sentence.choose_spec.1

theorem satisfies_splittingDiamondSentence_iff (M : Set ZFSet.{0}) [TransitiveModel M] :
    Satisfies M splittingDiamondSentence ↔ SplittingDiamondIn M :=
  SplittingDiamondIn.exists_sentence.choose_spec.2 M

end TopologyByExample.Forcing
